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
    host_rx_pop,
    host_cnt_b,
    host_cnt_a,
    host_cnt_updown,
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
    host_rx_group,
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
    ram_rec_bm,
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
    input host_rx_pop;
    input [7:0] host_cnt_b;
    input [7:0] host_cnt_a;
    input host_cnt_updown;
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
    input [4:0] host_rx_group;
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
    output [15:0] ram_rec_bm;
    output [7:0] ram_cov_addr;
    output ram_cov_re;
    output ram_cov_we;
    output [31:0] ram_cov_wdata;

    wire [11:0] _1610;
    wire _1607;
    wire _1608;
    wire [11:0] _1609;
    wire _1611;
    wire [11:0] _1612;
    wire [11:0] _1613;
    wire [11:0] _1599;
    wire [11:0] _1437;
    wire [11:0] _1434;
    wire [12:0] _1431;
    wire [9:0] _1428;
    wire [12:0] _1429;
    wire [12:0] _1430;
    wire [2:0] _1424;
    reg [2:0] _1404;
    wire [2:0] _1;
    reg [2:0] _1425;
    wire [12:0] _1426;
    wire [12:0] _1411;
    wire [12:0] _1410;
    wire [15:0] _1405;
    wire _1409;
    wire [12:0] _1412;
    wire [12:0] _2;
    reg [12:0] _1421;
    wire _1427;
    wire [12:0] _1432;
    wire [12:0] _1418;
    wire _1433;
    wire [11:0] _1436;
    wire _1416;
    wire [15:0] _1413;
    wire _1414;
    wire _3;
    reg _1417;
    wire [11:0] _1438;
    wire [11:0] _4;
    reg [11:0] _1600;
    wire [11:0] _1441;
    reg [1:0] _1407;
    reg [15:0] _1408;
    wire [15:0] _1439;
    wire _1440;
    wire [11:0] _1443;
    wire [11:0] _5;
    reg [11:0] _1597;
    wire _1601;
    wire _1602;
    wire [11:0] _1603;
    wire [11:0] _1594;
    wire _1604;
    wire [11:0] _1605;
    wire [7:0] _1592;
    wire _1593;
    wire [11:0] _1606;
    wire [7:0] _1590;
    wire [7:0] _1589;
    wire [1:0] _1584;
    wire [1:0] _1583;
    wire _1572;
    wire _1564;
    wire _1573;
    wire _6;
    reg _1582;
    wire [1:0] _1585;
    wire [6:0] _1579;
    wire [8:0] _1586;
    wire [7:0] _1577;
    wire [8:0] _1578;
    wire [8:0] _1587;
    wire _1588;
    wire [7:0] _1591;
    wire [31:0] _1614;
    wire [31:0] _8;
    wire [31:0] _1615;
    wire _1628;
    wire _1626;
    wire _1621;
    wire _1619;
    wire _1618;
    wire _1620;
    wire _1622;
    wire f_host_cov_we;
    wire _1630;
    wire _1629;
    wire _1631;
    wire [7:0] _12;
    reg [7:0] _1635;
    wire [7:0] _14;
    wire [7:0] _1632;
    wire [7:0] _1636;
    wire [3:0] _1699;
    wire [3:0] _1698;
    wire _1700;
    wire [3:0] _1696;
    wire [3:0] _1695;
    wire _1697;
    wire [3:0] _1693;
    wire [3:0] _1692;
    wire _1694;
    wire [3:0] _1690;
    wire [3:0] _1689;
    wire _1691;
    wire [3:0] _1687;
    wire [3:0] _1686;
    wire _1688;
    wire [3:0] _1684;
    wire [3:0] _1683;
    wire _1685;
    wire [3:0] _1681;
    wire [3:0] _1680;
    wire _1682;
    wire [3:0] _1678;
    wire [3:0] _1677;
    wire _1679;
    wire [3:0] _1675;
    wire [3:0] _1674;
    wire _1676;
    wire [3:0] _1672;
    wire [3:0] _1671;
    wire _1673;
    wire [3:0] _1669;
    wire [3:0] _1668;
    wire _1670;
    wire [3:0] _1666;
    wire [3:0] _1665;
    wire _1667;
    wire [3:0] _1663;
    wire [3:0] _1662;
    wire _1664;
    wire [3:0] _1660;
    wire [3:0] _1659;
    wire _1661;
    wire [3:0] _1657;
    wire [3:0] _1656;
    wire _1658;
    wire [3:0] _1654;
    wire [3:0] _1653;
    wire _1655;
    wire [15:0] _1701;
    wire [15:0] _1703;
    wire [127:0] _18;
    wire [7:0] _20;
    wire [7:0] _1721;
    wire [7:0] _21;
    reg [7:0] _1720;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _2053;
    wire [7:0] _23;
    reg [7:0] f_pkt_wd1;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _2349;
    wire [7:0] _25;
    reg [7:0] f_pkt_wd0;
    reg [7:0] _2350;
    wire [15:0] _2351;
    wire [31:0] _2352;
    wire [63:0] _2353;
    wire [127:0] _2354;
    wire [127:0] _2355;
    wire _2356;
    wire _2410;
    wire _2421;
    wire _2357;
    wire _2422;
    wire _2437;
    wire [1:0] _2456;
    wire [1:0] _2455;
    wire [1:0] _2457;
    wire [2:0] f_beat;
    wire [1:0] _2459;
    wire [7:0] _2460;
    wire [7:0] _2453;
    wire [7:0] _30;
    wire [1:0] _2446;
    wire [7:0] _2447;
    wire [7:0] _2445;
    wire [7:0] _2448;
    wire [7:0] _2449;
    wire [7:0] _2454;
    wire [7:0] _2461;
    wire [23:0] _2465;
    wire [7:0] _2492;
    wire [7:0] _36;
    reg [7:0] _2471;
    wire [2:0] _2547;
    wire [2:0] _2548;
    wire [2:0] _2517;
    wire [2:0] _2516;
    wire [2:0] _2518;
    wire [2:0] _2519;
    wire [2:0] _2549;
    wire [2:0] _2551;
    wire [2:0] _2553;
    wire [2:0] _39;
    reg [2:0] _2515;
    wire [7:0] _2616;
    wire [2:0] _2609;
    wire [2:0] _2579;
    wire [2:0] _2580;
    wire [2:0] _2610;
    wire [2:0] _2612;
    wire [2:0] _2614;
    wire [2:0] _40;
    reg [2:0] _2576;
    wire [7:0] _2615;
    wire [15:0] _2617;
    wire [7:0] _2645;
    wire [7:0] _2646;
    wire _2642;
    wire _2643;
    wire _2634;
    wire _2631;
    wire _2632;
    wire _2628;
    wire _2625;
    wire _2626;
    wire _2627;
    wire _2629;
    wire _2633;
    wire _2635;
    wire _2624;
    wire _2636;
    wire _2637;
    wire _2644;
    wire [7:0] _2647;
    wire [7:0] _2649;
    wire [7:0] _42;
    reg [7:0] _2640;
    wire [7:0] _2685;
    wire _2681;
    wire _2682;
    wire _2673;
    wire _2670;
    wire _2671;
    wire _2667;
    wire _2664;
    wire _2665;
    wire _2666;
    wire _2668;
    wire _2672;
    wire _2674;
    wire _2623;
    wire _2662;
    wire _2663;
    wire _2675;
    wire _2676;
    wire _2683;
    wire [7:0] _2686;
    wire [7:0] _2688;
    wire [7:0] _43;
    reg [7:0] _2679;
    wire [7:0] _2755;
    wire _2751;
    wire _2752;
    wire _2745;
    wire _2746;
    wire _2753;
    wire [7:0] _2756;
    wire [7:0] _2758;
    wire [7:0] _44;
    reg [7:0] _2749;
    wire [7:0] _2770;
    wire _2766;
    wire _2767;
    wire _2768;
    wire [7:0] _2771;
    wire [7:0] _2773;
    wire [7:0] _45;
    reg [7:0] _2764;
    wire [7:0] _2786;
    wire _2782;
    wire _2783;
    wire _2784;
    wire [7:0] _2787;
    wire _47;
    wire [7:0] _2789;
    wire [7:0] _48;
    reg [7:0] _2780;
    wire [39:0] _2790;
    wire _2844;
    wire _2806;
    wire _2840;
    wire _2845;
    wire _2847;
    wire _50;
    reg _2843;
    wire [1:0] _2851;
    wire [2:0] _2912;
    wire [2:0] _2914;
    wire [2:0] _55;
    reg [2:0] _2911;
    wire _2907;
    wire [2:0] _2897;
    wire [2:0] _2893;
    wire [2:0] _2894;
    wire [2:0] _2898;
    wire [2:0] _2889;
    wire [2:0] _2888;
    wire [2:0] _2890;
    wire [2:0] _2887;
    wire [2:0] _2891;
    wire [2:0] _2899;
    wire _2882;
    wire _2878;
    wire _2879;
    wire _2880;
    wire _2881;
    wire _2883;
    wire _2884;
    wire _2873;
    wire _2874;
    wire _2875;
    wire _2865;
    wire _2866;
    wire [1:0] _58;
    wire _2863;
    wire _2864;
    wire _2867;
    wire _2876;
    wire _59;
    reg _1576;
    wire _2859;
    wire _2858;
    wire _2860;
    wire _2856;
    wire _61;
    wire _63;
    wire _2855;
    wire _2857;
    wire _2861;
    wire _2853;
    wire _2852;
    wire _2854;
    wire _2862;
    wire _2877;
    wire _2885;
    wire [2:0] _2900;
    wire _2902;
    wire _2903;
    wire _2908;
    wire _2916;
    wire _65;
    wire _2918;
    wire _66;
    reg _2906;
    wire [7:0] _68;
    reg [7:0] _1571;
    wire [7:0] _1568;
    wire _2775;
    wire _2776;
    wire _2919;
    wire _2920;
    wire _69;
    reg _1563;
    wire _71;
    wire _1560;
    wire _2774;
    wire _2777;
    wire _2927;
    wire _2929;
    wire _72;
    reg _2925;
    wire _2761;
    wire _2934;
    wire _2936;
    wire _74;
    reg _2932;
    wire _2937;
    wire f_pkt_drop1;
    wire _76;
    wire _2939;
    wire f_pkt_drop0;
    wire _77;
    wire _2946;
    wire _2944;
    wire _2743;
    wire _2736;
    wire _2744;
    wire _2660;
    wire _2656;
    wire _2661;
    wire _2941;
    wire _78;
    wire _2942;
    wire _2943;
    wire _2945;
    wire _2947;
    wire _2952;
    wire _2954;
    wire _79;
    reg _2950;
    wire _2959;
    wire _2958;
    wire _2960;
    wire _2961;
    wire _2966;
    wire _83;
    wire _2968;
    wire _2970;
    wire _84;
    reg _2964;
    wire _2999;
    wire _3001;
    wire _2997;
    wire _3003;
    wire _3004;
    wire _3005;
    wire _2972;
    wire _3006;
    wire _3008;
    wire _85;
    reg _2957;
    wire _3023;
    wire [4:0] _87;
    wire [5:0] _3016;
    wire _3017;
    wire _3018;
    wire _89;
    wire _3019;
    wire [4:0] _3011;
    wire [4:0] _3009;
    wire [4:0] _91;
    wire _3010;
    wire [4:0] _3012;
    wire [5:0] _3013;
    wire _3014;
    wire _3015;
    wire _3020;
    wire _3024;
    wire _3025;
    wire _3026;
    wire [31:0] _94;
    wire [31:0] _3029;
    wire _3027;
    wire _3028;
    wire [31:0] _3030;
    wire _3578;
    wire _3579;
    wire [47:0] _3576;
    reg [47:0] _3580;
    wire _3572;
    wire _3573;
    reg [47:0] _3574;
    wire _3566;
    wire _3567;
    reg [47:0] _3568;
    wire _3560;
    wire _3561;
    reg [47:0] _3562;
    wire _3554;
    wire _3555;
    reg [47:0] _3556;
    wire _3548;
    wire _3549;
    reg [47:0] _3550;
    wire _3542;
    wire _3543;
    reg [47:0] _3544;
    wire [2:0] _3037;
    wire [2:0] _3038;
    wire [2:0] _97;
    reg [2:0] _3035;
    wire _3536;
    wire _3537;
    wire [2:0] _3506;
    wire [28:0] _3046;
    wire [28:0] _3048;
    wire [28:0] _3049;
    wire [2:0] _3042;
    wire _3044;
    wire [28:0] _3050;
    wire [28:0] _98;
    reg [28:0] ts_hi_m1_n;
    wire [28:0] ts_hi_m1;
    wire [28:0] _3503;
    wire [2:0] _3068;
    wire _3064;
    wire _3065;
    wire _3062;
    wire _3066;
    wire [2:0] _3069;
    wire _3059;
    wire _3060;
    wire _3057;
    wire _3056;
    wire _3058;
    wire _3061;
    wire [2:0] _3071;
    wire _3052;
    wire [2:0] _3072;
    wire [2:0] _99;
    reg [2:0] _3055;
    wire _3494;
    wire [2:0] _3496;
    wire [2:0] _3089;
    wire _3085;
    wire _3086;
    wire _3083;
    wire _3087;
    wire [2:0] _3090;
    wire _3080;
    wire _3081;
    wire _3078;
    wire _3077;
    wire _3079;
    wire _3082;
    wire [2:0] _3092;
    wire _3073;
    wire [2:0] _3093;
    wire [2:0] _100;
    reg [2:0] _3076;
    wire _3491;
    wire [2:0] _3493;
    wire [2:0] _3497;
    wire [2:0] _3110;
    wire _3106;
    wire _3107;
    wire _3104;
    wire _3108;
    wire [2:0] _3111;
    wire _3101;
    wire _3102;
    wire _3099;
    wire _3098;
    wire _3100;
    wire _3103;
    wire [2:0] _3113;
    wire _3094;
    wire [2:0] _3114;
    wire [2:0] _101;
    reg [2:0] _3097;
    wire _3487;
    wire [2:0] _3489;
    wire [2:0] _3131;
    wire _3127;
    wire _3128;
    wire _3125;
    wire _3129;
    wire [2:0] _3132;
    wire _3122;
    wire _3123;
    wire _3120;
    wire _3119;
    wire _3121;
    wire _3124;
    wire [2:0] _3134;
    wire _3115;
    wire [2:0] _3135;
    wire [2:0] _102;
    reg [2:0] _3118;
    wire _3484;
    wire [2:0] _3486;
    wire [2:0] _3490;
    wire [2:0] _3498;
    wire [2:0] _3152;
    wire _3148;
    wire _3149;
    wire _3146;
    wire _3150;
    wire [2:0] _3153;
    wire _3143;
    wire _3144;
    wire _3141;
    wire _3140;
    wire _3142;
    wire _3145;
    wire [2:0] _3155;
    wire _3136;
    wire [2:0] _3156;
    wire [2:0] _103;
    reg [2:0] _3139;
    wire _3479;
    wire [2:0] _3481;
    wire [2:0] _3173;
    wire _3169;
    wire _3170;
    wire _3167;
    wire _3171;
    wire [2:0] _3174;
    wire _3164;
    wire _3165;
    wire _3162;
    wire _3161;
    wire _3163;
    wire _3166;
    wire [2:0] _3176;
    wire _3157;
    wire [2:0] _3177;
    wire [2:0] _104;
    reg [2:0] _3160;
    wire _3476;
    wire [2:0] _3478;
    wire [2:0] _3482;
    wire [2:0] _3194;
    wire _3190;
    wire _3191;
    wire _3188;
    wire _3192;
    wire [2:0] _3195;
    wire _3185;
    wire _3186;
    wire _3183;
    wire _3182;
    wire _3184;
    wire _3187;
    wire [2:0] _3197;
    wire _3178;
    wire [2:0] _3198;
    wire [2:0] _105;
    reg [2:0] _3181;
    wire _3472;
    wire [2:0] _3474;
    wire [2:0] _3215;
    wire _3211;
    wire _3212;
    wire _3209;
    wire _3213;
    wire [2:0] _3216;
    wire _3206;
    wire _3207;
    wire _3204;
    wire _3203;
    wire _3205;
    wire _3208;
    wire [2:0] _3218;
    wire _3199;
    wire [2:0] _3219;
    wire [2:0] _106;
    reg [2:0] _3202;
    wire _3469;
    wire [2:0] _3471;
    wire [2:0] _3475;
    wire [2:0] _3483;
    wire [2:0] _3499;
    wire _3464;
    wire _3463;
    wire _3465;
    wire _3461;
    wire _3460;
    wire _3462;
    wire _3466;
    wire _3457;
    wire _3456;
    wire _3458;
    wire _3454;
    wire _3453;
    wire _3455;
    wire _3459;
    wire _3467;
    wire [2:0] _3500;
    wire [2:0] _3237;
    wire _3233;
    wire _3234;
    wire _3231;
    wire _3235;
    wire [2:0] _3238;
    wire _3228;
    wire _3229;
    wire _3227;
    wire _3230;
    wire [2:0] _3240;
    wire _3221;
    wire [2:0] _3226;
    wire _3220;
    wire [2:0] _3241;
    wire [2:0] _107;
    reg [2:0] _3224;
    wire _3442;
    wire _3441;
    wire _3443;
    wire [2:0] _3445;
    wire [2:0] _3259;
    wire _3255;
    wire _3256;
    wire _3253;
    wire _3257;
    wire [2:0] _3260;
    wire _3250;
    wire _3251;
    wire _3249;
    wire _3252;
    wire [2:0] _3262;
    wire _3243;
    wire [2:0] _3248;
    wire _3242;
    wire [2:0] _3263;
    wire [2:0] _108;
    reg [2:0] _3246;
    wire _3437;
    wire _3436;
    wire _3438;
    wire [2:0] _3440;
    wire _3446;
    wire [2:0] _3447;
    wire [2:0] _3281;
    wire _3277;
    wire _3278;
    wire _3275;
    wire _3279;
    wire [2:0] _3282;
    wire _3272;
    wire _3273;
    wire _3271;
    wire _3274;
    wire [2:0] _3284;
    wire _3265;
    wire [2:0] _3270;
    wire _3264;
    wire [2:0] _3285;
    wire [2:0] _109;
    reg [2:0] _3268;
    wire _3430;
    wire _3429;
    wire _3431;
    wire [2:0] _3433;
    wire [2:0] _3303;
    wire _3299;
    wire _3300;
    wire _3297;
    wire _3301;
    wire [2:0] _3304;
    wire _3294;
    wire _3295;
    wire _3293;
    wire _3296;
    wire [2:0] _3306;
    wire _3287;
    wire [2:0] _3292;
    wire _3286;
    wire [2:0] _3307;
    wire [2:0] _110;
    reg [2:0] _3290;
    wire _3425;
    wire _3424;
    wire _3426;
    wire [2:0] _3428;
    wire _3434;
    wire [2:0] _3435;
    wire _3448;
    wire [2:0] _3449;
    wire [2:0] _3325;
    wire _3321;
    wire _3322;
    wire _3319;
    wire _3323;
    wire [2:0] _3326;
    wire _3316;
    wire _3317;
    wire _3315;
    wire _3318;
    wire [2:0] _3328;
    wire _3309;
    wire [2:0] _3314;
    wire _3308;
    wire [2:0] _3329;
    wire [2:0] _111;
    reg [2:0] _3312;
    wire _3416;
    wire _3415;
    wire _3417;
    wire [2:0] _3419;
    wire [2:0] _3347;
    wire _3343;
    wire _3344;
    wire _3341;
    wire _3345;
    wire [2:0] _3348;
    wire _3338;
    wire _3339;
    wire _3337;
    wire _3340;
    wire [2:0] _3350;
    wire _3331;
    wire [2:0] _3336;
    wire _3330;
    wire [2:0] _3351;
    wire [2:0] _112;
    reg [2:0] _3334;
    wire _3411;
    wire _3410;
    wire _3412;
    wire [2:0] _3414;
    wire _3420;
    wire [2:0] _3421;
    wire [2:0] _3369;
    wire _3365;
    wire _3366;
    wire _3363;
    wire _3367;
    wire [2:0] _3370;
    wire _3360;
    wire _3361;
    wire _3359;
    wire _3362;
    wire [2:0] _3372;
    wire _3353;
    wire [2:0] _3358;
    wire _3352;
    wire [2:0] _3373;
    wire [2:0] _113;
    reg [2:0] _3356;
    wire _3404;
    wire _3403;
    wire _3405;
    wire [2:0] _3407;
    wire [2:0] _3391;
    wire _3387;
    wire _3388;
    wire _3385;
    wire _3389;
    wire [2:0] _3392;
    wire _3382;
    wire _3383;
    wire _3381;
    wire _3384;
    wire [2:0] _3394;
    wire _3375;
    wire [2:0] _3380;
    wire _3374;
    wire [2:0] _3395;
    wire [2:0] _114;
    reg [2:0] _3378;
    wire _3399;
    wire _3398;
    wire _3400;
    wire [2:0] _3402;
    wire _3408;
    wire [2:0] _3409;
    wire _3422;
    wire [2:0] _3423;
    wire _3450;
    wire [2:0] _3451;
    wire [2:0] _3452;
    wire [2:0] _3501;
    wire [2:0] _3396;
    wire _3502;
    wire [28:0] _3505;
    wire [31:0] _3507;
    wire [47:0] _3511;
    reg [47:0] _3514;
    wire [47:0] _115;
    reg [47:0] _3538;
    wire [2:0] _3531;
    wire [3:0] _3521;
    wire [3:0] _3519;
    wire [3:0] _3522;
    wire _2760;
    wire _3031;
    wire _3032;
    wire _3517;
    wire [3:0] _3523;
    reg [3:0] _3526;
    wire [3:0] _116;
    wire _3022;
    wire _3515;
    wire _118;
    wire _3516;
    wire [2:0] _3532;
    wire [2:0] _119;
    reg [2:0] _3529;
    reg [47:0] _3581;
    wire [4:0] _3793;
    wire _3794;
    wire _3795;
    reg [7:0] _3796;
    wire [4:0] _3787;
    wire _3788;
    wire _3789;
    reg [7:0] _3790;
    wire [4:0] _3781;
    wire _3782;
    wire _3783;
    reg [7:0] _3784;
    wire [4:0] _3775;
    wire _3776;
    wire _3777;
    reg [7:0] _3778;
    wire [4:0] _3769;
    wire _3770;
    wire _3771;
    reg [7:0] _3772;
    wire [4:0] _3763;
    wire _3764;
    wire _3765;
    reg [7:0] _3766;
    wire [4:0] _3757;
    wire _3758;
    wire _3759;
    reg [7:0] _3760;
    wire [4:0] _3751;
    wire _3752;
    wire _3753;
    reg [7:0] _3754;
    wire [4:0] _3745;
    wire _3746;
    wire _3747;
    reg [7:0] _3748;
    wire [4:0] _3739;
    wire _3740;
    wire _3741;
    reg [7:0] _3742;
    wire [4:0] _3733;
    wire _3734;
    wire _3735;
    reg [7:0] _3736;
    wire [4:0] _3727;
    wire _3728;
    wire _3729;
    reg [7:0] _3730;
    wire [4:0] _3721;
    wire _3722;
    wire _3723;
    reg [7:0] _3724;
    wire [4:0] _3715;
    wire _3716;
    wire _3717;
    reg [7:0] _3718;
    wire [4:0] _3709;
    wire _3710;
    wire _3711;
    reg [7:0] _3712;
    wire [4:0] _3703;
    wire _3704;
    wire _3705;
    reg [7:0] _3706;
    wire [4:0] _3697;
    wire _3698;
    wire _3699;
    reg [7:0] _3700;
    wire [4:0] _3691;
    wire _3692;
    wire _3693;
    reg [7:0] _3694;
    wire [4:0] _3685;
    wire _3686;
    wire _3687;
    reg [7:0] _3688;
    wire [4:0] _3679;
    wire _3680;
    wire _3681;
    reg [7:0] _3682;
    wire [4:0] _3673;
    wire _3674;
    wire _3675;
    reg [7:0] _3676;
    wire [4:0] _3667;
    wire _3668;
    wire _3669;
    reg [7:0] _3670;
    wire [4:0] _3661;
    wire _3662;
    wire _3663;
    reg [7:0] _3664;
    wire [4:0] _3655;
    wire _3656;
    wire _3657;
    reg [7:0] _3658;
    wire [4:0] _3649;
    wire _3650;
    wire _3651;
    reg [7:0] _3652;
    wire [4:0] _3643;
    wire _3644;
    wire _3645;
    reg [7:0] _3646;
    wire [4:0] _3637;
    wire _3638;
    wire _3639;
    reg [7:0] _3640;
    wire [4:0] _3631;
    wire _3632;
    wire _3633;
    reg [7:0] _3634;
    wire [4:0] _3625;
    wire _3626;
    wire _3627;
    reg [7:0] _3628;
    wire [4:0] _3619;
    wire _3620;
    wire _3621;
    reg [7:0] _3622;
    wire _3614;
    wire _3615;
    reg [7:0] _3616;
    wire [4:0] _3594;
    wire [4:0] _3595;
    wire [4:0] _3589;
    wire [4:0] _3590;
    wire [4:0] _3596;
    reg [4:0] _3599;
    wire [4:0] _122;
    wire _3608;
    wire _3609;
    reg [7:0] _3610;
    wire [4:0] _3603;
    wire [4:0] _3604;
    wire [4:0] _123;
    reg [4:0] _3593;
    reg [7:0] _3797;
    wire [31:0] _3798;
    wire [31:0] _3799;
    wire [31:0] _127;
    reg [31:0] ts_reg;
    wire [1:0] _3801;
    wire [1:0] _3508;
    wire [1:0] _3510;
    reg [1:0] _3802;
    reg _3805;
    reg [1:0] _3808;
    reg _3811;
    wire _3812;
    wire _3813;
    wire _3814;
    wire [7:0] _3965;
    wire [7:0] _3966;
    wire [7:0] _3839;
    wire [7:0] _3838;
    wire [7:0] _3840;
    wire [7:0] _3836;
    wire [7:0] _3835;
    wire [7:0] _3834;
    wire [7:0] _3833;
    reg [7:0] _3837;
    wire [7:0] _3841;
    wire [7:0] _3842;
    wire [7:0] _3831;
    wire [7:0] _3832;
    wire [7:0] _3843;
    wire [7:0] _3883;
    wire [7:0] _3884;
    wire [7:0] _3886;
    wire [7:0] _3888;
    wire [7:0] _137;
    reg [7:0] f_poe;
    wire [7:0] _3967;
    wire [7:0] _140;
    wire [7:0] _6354;
    wire _3962;
    wire _3961;
    wire _3959;
    wire _3960;
    wire _3958;
    wire _3957;
    wire _3956;
    wire [2:0] _3955;
    reg _3963;
    wire _3953;
    wire _3952;
    wire _3950;
    wire _3951;
    wire _3949;
    wire _3948;
    wire _3947;
    wire [2:0] _3946;
    reg _3954;
    wire _3944;
    wire _3943;
    wire _3941;
    wire _3942;
    wire _3940;
    wire _3939;
    wire _3938;
    wire [2:0] _3937;
    reg _3945;
    wire _3935;
    wire _3934;
    wire _3932;
    wire _3933;
    wire _3931;
    wire _3930;
    wire _3929;
    wire [2:0] _3928;
    reg _3936;
    wire _3926;
    wire _3925;
    wire _3923;
    wire _3924;
    wire _3922;
    wire _3921;
    wire _3920;
    wire [2:0] _3919;
    reg _3927;
    wire _3917;
    wire _3916;
    wire _3914;
    wire _3915;
    wire _3913;
    wire _3912;
    wire _3911;
    wire [2:0] _3910;
    reg _3918;
    wire _3908;
    wire _3907;
    wire _3905;
    wire _3906;
    wire _3904;
    wire _3903;
    wire _3902;
    wire [2:0] _3901;
    reg _3909;
    wire _3899;
    wire _3898;
    wire _3896;
    wire _3897;
    wire _3895;
    wire _3894;
    wire [3:0] _6345;
    wire [7:0] _6347;
    wire [5:0] _6341;
    wire [7:0] _6343;
    wire [6:0] _6337;
    wire [7:0] _6339;
    wire _6336;
    wire [7:0] _6340;
    wire _6335;
    wire [7:0] _6344;
    wire _6334;
    wire [7:0] _6348;
    wire [7:0] _6349;
    wire [3:0] _3878;
    wire [7:0] _3880;
    wire [5:0] _3874;
    wire [7:0] _3876;
    wire [6:0] _3870;
    wire [7:0] _3872;
    wire [7:0] _3867;
    wire [7:0] _3866;
    reg [7:0] _3869;
    wire _3859;
    wire [7:0] _3873;
    wire _3858;
    wire [7:0] _3877;
    wire _3857;
    wire [7:0] _3881;
    wire _3844;
    wire f_a_tx_en;
    wire [7:0] _3882;
    wire [7:0] _6332;
    wire [7:0] _6327;
    wire [7:0] _6326;
    wire [7:0] _6328;
    wire [7:0] _6324;
    wire [7:0] _6323;
    wire [7:0] _6322;
    wire [7:0] _6321;
    reg [7:0] _6325;
    wire [7:0] _6329;
    wire [7:0] _6330;
    wire [7:0] _3828;
    wire [7:0] _3827;
    wire [7:0] _3829;
    wire [7:0] _3825;
    wire [7:0] _3824;
    wire [7:0] _3823;
    wire [7:0] _3822;
    reg [7:0] _3826;
    wire [7:0] f_a_mask;
    wire [7:0] _6319;
    wire [7:0] _6320;
    wire [7:0] _6331;
    wire [7:0] _6333;
    wire [7:0] _6350;
    wire _3816;
    wire f_drive;
    wire _3818;
    wire [7:0] _6351;
    wire [6:0] _2870;
    wire _2871;
    wire [6:0] _2868;
    wire _2869;
    wire _2872;
    wire [31:0] _142;
    wire [31:0] _6312;
    wire [31:0] _4079;
    wire [30:0] _4077;
    wire [31:0] _4078;
    wire [31:0] _4080;
    wire [30:0] _4074;
    wire [31:0] _4075;
    wire [30:0] _4067;
    wire [31:0] _4068;
    wire [31:0] _4070;
    wire [30:0] _4064;
    wire [31:0] _4065;
    wire [30:0] _4057;
    wire [31:0] _4058;
    wire [31:0] _4060;
    wire [30:0] _4054;
    wire [31:0] _4055;
    wire [30:0] _4047;
    wire [31:0] _4048;
    wire [31:0] _4050;
    wire [30:0] _4044;
    wire [31:0] _4045;
    wire [30:0] _4037;
    wire [31:0] _4038;
    wire [31:0] _4040;
    wire [30:0] _4034;
    wire [31:0] _4035;
    wire [30:0] _4027;
    wire [31:0] _4028;
    wire [31:0] _4030;
    wire [30:0] _4024;
    wire [31:0] _4025;
    wire [30:0] _4017;
    wire [31:0] _4018;
    wire [31:0] _4020;
    wire [30:0] _4014;
    wire [31:0] _4015;
    wire [30:0] _4007;
    wire [31:0] _4008;
    wire [31:0] _4010;
    wire [30:0] _4004;
    wire [31:0] _4005;
    wire [7:0] _3998;
    wire [7:0] _3997;
    wire [7:0] _3996;
    wire [7:0] _3995;
    wire [7:0] _3994;
    wire [7:0] _3993;
    wire [7:0] _3992;
    wire [7:0] _3991;
    wire [7:0] _3990;
    wire [7:0] _3989;
    wire [7:0] _3988;
    wire [7:0] _3987;
    wire [7:0] _3986;
    wire [7:0] _3985;
    wire [7:0] _3984;
    wire [7:0] _3983;
    wire [3:0] _3980;
    wire [3:0] _3982;
    reg [7:0] _3999;
    wire [23:0] _3979;
    wire [31:0] _4000;
    wire _3977;
    wire _3978;
    wire [31:0] _4082;
    wire [31:0] _3975;
    wire [31:0] _4083;
    wire [31:0] _143;
    reg [31:0] _3973;
    wire [31:0] _4001;
    wire _4002;
    wire [31:0] _4011;
    wire _4012;
    wire [31:0] _4021;
    wire _4022;
    wire [31:0] _4031;
    wire _4032;
    wire [31:0] _4041;
    wire _4042;
    wire [31:0] _4051;
    wire _4052;
    wire [31:0] _4061;
    wire _4062;
    wire [31:0] _4071;
    wire _4072;
    wire [31:0] _4081;
    wire [31:0] _6313;
    wire f_sw_match;
    wire _6315;
    wire _6317;
    wire _6306;
    wire _6307;
    wire _6309;
    wire _6311;
    wire [12:0] _4086;
    wire [12:0] _4087;
    wire [12:0] _4085;
    wire [12:0] _4088;
    wire [12:0] _144;
    reg [12:0] f_sw_cnt;
    wire f_sw_last;
    wire _6302;
    wire _146;
    wire _6296;
    wire _6297;
    wire _6298;
    wire _6299;
    wire _6304;
    wire _3969;
    wire [1:0] _6288;
    wire [1:0] _6284;
    wire [1:0] _2998;
    wire _6275;
    wire [1:0] _6277;
    wire _6274;
    wire [1:0] _6279;
    wire _6273;
    wire [1:0] _6281;
    wire [1:0] _6282;
    wire [7:0] _1554;
    wire _1556;
    wire _1547;
    wire [15:0] _1542;
    wire _1543;
    wire _1544;
    wire _1541;
    wire _1545;
    wire _1548;
    wire [3:0] _1538;
    wire _1540;
    wire _1549;
    wire _1536;
    wire _1532;
    wire _1533;
    wire _1530;
    wire _1534;
    wire _1537;
    wire _1528;
    wire [15:0] _1523;
    wire _1524;
    wire _1521;
    wire _1525;
    wire _1519;
    wire _1526;
    wire _1529;
    wire [1:0] _1518;
    reg _1550;
    wire _1517;
    wire _1551;
    wire [15:0] _1502;
    wire _1504;
    wire [16:0] _1497;
    wire [15:0] _1492;
    wire [15:0] _1490;
    wire [15:0] _1489;
    wire _1487;
    wire _1488;
    wire [15:0] _1491;
    wire [15:0] _1493;
    wire [16:0] _1494;
    wire [16:0] _1495;
    reg [16:0] _1498;
    wire _1499;
    wire _1500;
    wire [15:0] _1482;
    wire _1484;
    wire [13:0] _1474;
    wire [16:0] _1475;
    wire [15:0] _1471;
    wire [15:0] _1469;
    wire [15:0] _1468;
    wire _1466;
    wire _1467;
    wire [15:0] _1470;
    wire [15:0] _1472;
    wire [16:0] _1473;
    wire [16:0] _1476;
    reg [16:0] _1479;
    wire [16:0] _1464;
    wire _1480;
    wire _1481;
    wire _1485;
    wire _1501;
    wire [1:0] _1406;
    reg [15:0] _1461;
    wire _1463;
    wire _1505;
    wire [7:0] _1455;
    wire _1457;
    wire _1458;
    wire _1454;
    wire _1459;
    wire [7:0] _1448;
    wire [7:0] _1446;
    wire [7:0] _1447;
    wire [7:0] _1449;
    wire _1451;
    wire _1452;
    wire _1460;
    wire _1506;
    wire _1516;
    wire _1552;
    wire _1553;
    wire _1557;
    wire f_fire3;
    wire [7:0] _972;
    wire _974;
    wire _960;
    wire _956;
    wire _957;
    wire _954;
    wire _958;
    wire _961;
    wire [3:0] _951;
    wire _953;
    wire _962;
    wire _946;
    wire _942;
    wire _943;
    wire _940;
    wire _944;
    wire _947;
    wire _938;
    wire [15:0] _933;
    wire _934;
    wire _928;
    wire _935;
    wire _926;
    wire _936;
    wire _939;
    wire [1:0] _925;
    reg _963;
    wire _924;
    wire _964;
    wire [15:0] _831;
    wire _833;
    wire [15:0] _821;
    wire [15:0] _819;
    wire [15:0] _818;
    wire _816;
    wire _817;
    wire [15:0] _820;
    wire [15:0] _822;
    wire [16:0] _823;
    wire [16:0] _824;
    reg [16:0] _827;
    wire _828;
    wire _829;
    wire [15:0] _811;
    wire _813;
    wire [16:0] _804;
    wire [15:0] _556;
    wire [15:0] _551;
    wire [15:0] _550;
    wire _548;
    wire _549;
    wire [15:0] _552;
    wire [15:0] _557;
    wire [16:0] _558;
    wire [16:0] _805;
    reg [16:0] _808;
    wire [16:0] _538;
    wire _809;
    wire _810;
    wire _814;
    wire _830;
    wire [1:0] _524;
    reg [15:0] _534;
    wire _536;
    wire _834;
    wire [7:0] _518;
    wire _520;
    wire _521;
    wire _504;
    wire _522;
    wire [7:0] _497;
    wire [7:0] _495;
    wire [7:0] _496;
    wire [7:0] _498;
    wire _500;
    wire [127:0] _475;
    wire _6263;
    wire [127:0] _6264;
    wire [2:0] _6255;
    wire [2:0] _6257;
    wire [2:0] _6251;
    wire _6246;
    wire [2:0] _6248;
    wire [7:0] _2989;
    wire _2991;
    wire _2992;
    wire _2987;
    wire _2988;
    wire f_unexp_now;
    wire _4092;
    wire _4093;
    wire _4095;
    wire _4096;
    wire _4091;
    wire _4089;
    wire _4097;
    wire _147;
    reg _2984;
    wire _2985;
    wire [15:0] _6240;
    wire [15:0] _6236;
    wire [15:0] _6237;
    wire _6233;
    wire _6234;
    wire _6235;
    wire [15:0] _6238;
    wire _6230;
    wire _2700;
    wire _2701;
    wire _2698;
    wire _2702;
    wire _2016;
    wire [5:0] _2014;
    wire [5:0] _4146;
    wire [5:0] _148;
    reg [5:0] f_pf_loc;
    wire [5:0] _4138;
    wire [5:0] _4137;
    wire [5:0] _4139;
    wire _4135;
    wire _4134;
    wire _4136;
    wire [5:0] _4140;
    wire [5:0] _4131;
    wire [5:0] _4130;
    wire [5:0] _4132;
    wire _4128;
    wire _4127;
    wire _4129;
    wire [5:0] _4133;
    wire _1510;
    wire _1509;
    wire _1511;
    wire _1512;
    wire _1513;
    wire [3:0] _1507;
    reg _1514;
    wire _1515;
    wire _4125;
    wire _4123;
    wire _4121;
    wire _839;
    wire _838;
    wire _840;
    wire _844;
    wire _845;
    wire [3:0] _836;
    reg _916;
    wire _917;
    wire _4120;
    wire _4122;
    wire _4124;
    wire _4126;
    wire [5:0] _4141;
    wire _4142;
    wire _4143;
    wire _4119;
    wire _4144;
    wire _4114;
    wire _4115;
    wire _4116;
    wire _4109;
    wire _4110;
    wire _4111;
    wire _4104;
    wire _4105;
    wire _4106;
    wire [5:0] _150;
    wire [5:0] _4113;
    wire [5:0] _4108;
    wire [5:0] _4103;
    wire [7:0] _1336;
    wire _1338;
    wire _1329;
    wire _1325;
    wire _1326;
    wire _1323;
    wire _1327;
    wire _1330;
    wire [3:0] _1320;
    wire _1322;
    wire _1331;
    wire _1318;
    wire _1314;
    wire _1315;
    wire _1312;
    wire _1316;
    wire _1319;
    wire _1310;
    wire [15:0] _1305;
    wire _1306;
    wire _1300;
    wire _1307;
    wire _1298;
    wire _1308;
    wire _1311;
    wire [1:0] _1297;
    reg _1332;
    wire _1296;
    wire _1333;
    wire _1289;
    wire _1288;
    wire _1290;
    wire _1291;
    wire _1292;
    wire [3:0] _1286;
    reg _1293;
    wire _1294;
    wire [15:0] _1281;
    wire _1283;
    wire [15:0] _1271;
    wire [15:0] _1269;
    wire [15:0] _1268;
    wire _1266;
    wire _1267;
    wire [15:0] _1270;
    wire [15:0] _1272;
    wire [16:0] _1273;
    wire [16:0] _1274;
    reg [16:0] _1277;
    wire _1278;
    wire _1279;
    wire [15:0] _1261;
    wire _1263;
    wire [16:0] _1254;
    wire [15:0] _1204;
    wire [15:0] _1199;
    wire [15:0] _1198;
    wire _1196;
    wire _1197;
    wire [15:0] _1200;
    wire [15:0] _1205;
    wire [16:0] _1206;
    wire [16:0] _1255;
    reg [16:0] _1258;
    wire [16:0] _1194;
    wire _1259;
    wire _1260;
    wire _1264;
    wire _1280;
    wire [1:0] _1190;
    reg [15:0] _1191;
    wire _1193;
    wire _1284;
    wire [7:0] _1184;
    wire _1186;
    wire _1187;
    wire _1183;
    wire _1188;
    wire [7:0] _1177;
    wire [7:0] _1175;
    wire [7:0] _1176;
    wire [7:0] _1178;
    wire _1180;
    wire _1181;
    wire _1189;
    wire _1285;
    wire _1295;
    wire _1334;
    wire _1335;
    wire _1339;
    wire f_fire2;
    wire [1:0] _1343;
    wire _1006;
    wire f_valid3;
    wire [7:0] _996;
    wire f_valid2;
    wire [7:0] _990;
    wire [7:0] _984;
    wire [7:0] _978;
    wire [7:0] _979;
    wire [7:0] _985;
    wire [7:0] _991;
    wire [7:0] f_relevant;
    wire [7:0] _998;
    wire _1000;
    wire _1001;
    wire f_amb_now;
    wire _1003;
    wire _1007;
    wire [7:0] _970;
    wire [7:0] _4151;
    wire [7:0] _4152;
    wire _4148;
    wire [7:0] _4150;
    wire _4147;
    wire [7:0] _4153;
    wire [7:0] _4155;
    wire [7:0] _151;
    reg [7:0] _969;
    wire [7:0] f_multi_eff;
    wire [7:0] _1170;
    wire _1172;
    wire _1163;
    wire _1159;
    wire _1160;
    wire _1157;
    wire _1161;
    wire _1164;
    wire [15:0] _948;
    wire _4160;
    wire _4159;
    wire _4161;
    wire _4158;
    wire _4162;
    wire _4157;
    wire _4163;
    wire [14:0] _4156;
    wire [15:0] _4164;
    wire [15:0] _152;
    reg [15:0] _950;
    wire [3:0] _1154;
    wire _1156;
    wire _1165;
    wire _1152;
    wire _1148;
    wire _1149;
    wire _1146;
    wire _1150;
    wire _1153;
    wire _1144;
    wire [15:0] _1139;
    wire _1140;
    wire _1134;
    wire _1141;
    wire _1132;
    wire _1142;
    wire _1145;
    wire [1:0] _1131;
    reg _1166;
    wire [1:0] _154;
    wire [1:0] _4165;
    wire [1:0] _155;
    reg [1:0] _921;
    wire _923;
    wire _1130;
    wire _1167;
    wire _4169;
    wire _4167;
    wire _4170;
    wire _4172;
    wire _4174;
    wire _156;
    reg _915;
    wire [7:0] _4672;
    wire _4673;
    wire [7:0] _4638;
    wire [7:0] _4639;
    wire [15:0] _4640;
    wire [15:0] _4634;
    wire [14:0] _4632;
    wire [15:0] _4633;
    wire [15:0] _4635;
    wire [14:0] _4629;
    wire [15:0] _4630;
    wire [14:0] _4622;
    wire [15:0] _4623;
    wire [15:0] _4625;
    wire [14:0] _4619;
    wire [15:0] _4620;
    wire [14:0] _4612;
    wire [15:0] _4613;
    wire [15:0] _4615;
    wire [14:0] _4609;
    wire [15:0] _4610;
    wire [14:0] _4602;
    wire [15:0] _4603;
    wire [15:0] _4605;
    wire [14:0] _4599;
    wire [15:0] _4600;
    wire [14:0] _4592;
    wire [15:0] _4593;
    wire [15:0] _4595;
    wire [14:0] _4589;
    wire [15:0] _4590;
    wire [14:0] _4582;
    wire [15:0] _4583;
    wire [15:0] _4585;
    wire [14:0] _4579;
    wire [15:0] _4580;
    wire [14:0] _4572;
    wire [15:0] _4573;
    wire [15:0] _4575;
    wire [14:0] _4569;
    wire [15:0] _4570;
    wire [14:0] _4562;
    wire [15:0] _4563;
    wire [15:0] _4565;
    wire [14:0] _4559;
    wire [15:0] _4560;
    wire [15:0] _4555;
    wire [15:0] _4556;
    wire _4557;
    wire [15:0] _4566;
    wire _4567;
    wire [15:0] _4576;
    wire _4577;
    wire [15:0] _4586;
    wire _4587;
    wire [15:0] _4596;
    wire _4597;
    wire [15:0] _4606;
    wire _4607;
    wire [15:0] _4616;
    wire _4617;
    wire [15:0] _4626;
    wire _4627;
    wire [15:0] _4636;
    wire [7:0] _4550;
    wire [6:0] _4547;
    wire [7:0] _4549;
    wire [7:0] _4551;
    wire [6:0] _4544;
    wire [7:0] _4546;
    wire [6:0] _4537;
    wire [7:0] _4539;
    wire [7:0] _4541;
    wire [6:0] _4534;
    wire [7:0] _4536;
    wire [6:0] _4527;
    wire [7:0] _4529;
    wire [7:0] _4531;
    wire [6:0] _4524;
    wire [7:0] _4526;
    wire [6:0] _4517;
    wire [7:0] _4519;
    wire [7:0] _4521;
    wire [6:0] _4514;
    wire [7:0] _4516;
    wire [6:0] _4507;
    wire [7:0] _4509;
    wire [7:0] _4511;
    wire [6:0] _4504;
    wire [7:0] _4506;
    wire [6:0] _4497;
    wire [7:0] _4499;
    wire [7:0] _4501;
    wire [6:0] _4494;
    wire [7:0] _4496;
    wire [6:0] _4487;
    wire [7:0] _4489;
    wire [7:0] _4491;
    wire [6:0] _4484;
    wire [7:0] _4486;
    wire [6:0] _4477;
    wire [7:0] _4479;
    wire [7:0] _4481;
    wire [6:0] _4474;
    wire [7:0] _4476;
    reg [7:0] _4470;
    wire _4196;
    wire [7:0] _4471;
    wire [7:0] _4195;
    wire [7:0] _4472;
    wire _4473;
    wire [7:0] _4482;
    wire _4483;
    wire [7:0] _4492;
    wire _4493;
    wire [7:0] _4502;
    wire _4503;
    wire [7:0] _4512;
    wire _4513;
    wire [7:0] _4522;
    wire _4523;
    wire [7:0] _4532;
    wire _4533;
    wire [7:0] _4542;
    wire _4543;
    wire [7:0] _4552;
    wire [15:0] _4553;
    wire _4189;
    wire [15:0] _4192;
    wire _4644;
    wire [15:0] _4646;
    wire [15:0] _4642;
    wire [15:0] _4647;
    wire [15:0] _157;
    reg [15:0] _2464;
    wire _4663;
    wire _4659;
    wire _4657;
    wire _4658;
    wire _4660;
    wire _4655;
    wire _4661;
    wire _4665;
    wire _4667;
    wire _158;
    reg _4187;
    wire [15:0] _4193;
    reg [15:0] _4641;
    wire _4671;
    wire _4669;
    wire _4674;
    wire _4180;
    reg _4183;
    wire _4179;
    wire _4184;
    wire _4675;
    wire [1:0] _4175;
    wire _4177;
    wire _4178;
    wire _4677;
    wire _159;
    reg _911;
    wire [15:0] _4684;
    wire [15:0] _4685;
    wire _4687;
    wire _4678;
    wire _4688;
    wire _4690;
    wire _4691;
    wire _4692;
    wire _4693;
    wire _4695;
    wire _4697;
    wire _160;
    reg _908;
    wire [2:0] _162;
    wire [1:0] _902;
    wire _904;
    wire _905;
    wire _912;
    wire [15:0] _164;
    wire [15:0] _166;
    wire [15:0] _4735;
    wire [15:0] _4736;
    wire [15:0] _4737;
    wire _4739;
    wire _4710;
    wire _4711;
    wire _4713;
    wire _4714;
    wire _4715;
    wire _4716;
    wire _4718;
    wire _167;
    reg g_crc_bad;
    wire _4712;
    wire _4729;
    wire [5:0] _4727;
    wire _4728;
    wire _4730;
    wire _4731;
    wire _4732;
    wire _4733;
    wire _4734;
    wire _4722;
    wire _4720;
    wire _4719;
    wire _4721;
    wire _4723;
    wire _168;
    reg g_resid_chk;
    wire _4740;
    wire _4742;
    wire _4744;
    wire _169;
    reg _901;
    wire _4748;
    wire _4746;
    wire _4749;
    wire _4751;
    wire _4753;
    wire _170;
    reg _893;
    wire [15:0] _4760;
    wire [15:0] _4761;
    wire _4763;
    wire _4754;
    wire _4764;
    wire _4766;
    wire _4767;
    wire _4768;
    wire _4769;
    wire _4771;
    wire _4773;
    wire _171;
    reg _890;
    wire [15:0] _173;
    wire [15:0] _175;
    wire [15:0] _4811;
    wire [15:0] _4812;
    wire [15:0] _4813;
    wire _4815;
    wire _4786;
    wire _4787;
    wire _4789;
    wire _4790;
    wire _4791;
    wire _4792;
    wire _4794;
    wire _176;
    reg g_crc_bad_0;
    wire _4788;
    wire _4805;
    wire _4804;
    wire _4806;
    wire _4807;
    wire _4808;
    wire _4809;
    wire _4810;
    wire _4798;
    wire _4796;
    wire _4795;
    wire _4797;
    wire _4799;
    wire _177;
    reg g_resid_chk_0;
    wire _4816;
    wire _4818;
    wire _4820;
    wire _178;
    reg _887;
    wire [6:0] _180;
    wire [6:0] _878;
    wire _879;
    wire _876;
    wire _874;
    wire _872;
    wire _870;
    wire _868;
    wire _866;
    wire _864;
    wire _863;
    wire _865;
    wire _867;
    wire _869;
    wire _871;
    wire _873;
    wire _875;
    wire f_flag6;
    wire [5:0] _861;
    wire [5:0] _4858;
    wire [5:0] _4856;
    wire [5:0] _4859;
    wire [5:0] _4852;
    wire [5:0] _4853;
    wire _4848;
    wire _4842;
    wire _4843;
    wire _4831;
    wire _4830;
    wire _4832;
    wire _4825;
    wire _4826;
    wire _4833;
    wire _4822;
    wire _4821;
    wire _4823;
    wire _4824;
    wire _4835;
    wire _181;
    reg _4829;
    wire _4844;
    wire _4841;
    wire _4845;
    wire _4838;
    wire _4839;
    wire _4650;
    wire _4648;
    wire _4649;
    wire _4651;
    reg _4654;
    wire _4836;
    wire _4837;
    wire _4840;
    wire _4846;
    wire _182;
    wire _4849;
    wire _4847;
    wire _4850;
    wire [5:0] _4861;
    reg [5:0] _4864;
    wire [5:0] f_rx_rc;
    wire _3583;
    wire _3600;
    wire _185;
    wire _3601;
    wire _3586;
    wire _3584;
    wire _4871;
    wire _4867;
    wire _4865;
    wire _4866;
    wire _4868;
    wire _4872;
    wire f_rx_push;
    wire _3585;
    wire _3587;
    wire _4854;
    wire [5:0] _4860;
    wire [5:0] _4873;
    reg [5:0] _4876;
    wire [5:0] f_rx_used;
    wire _862;
    wire _858;
    wire [6:0] _4896;
    wire [7:0] _4897;
    wire [3:0] _4892;
    wire [7:0] _4893;
    wire [5:0] _4889;
    wire [7:0] _4890;
    wire [6:0] _4886;
    wire [7:0] _4887;
    wire [1:0] _3863;
    wire _3861;
    wire [1:0] _3864;
    reg [7:0] _4895;
    wire [7:0] _4898;
    wire _4884;
    wire _4883;
    wire _4882;
    wire _4881;
    wire _4880;
    wire _4879;
    wire _4878;
    wire _4877;
    wire [7:0] _4885;
    wire [7:0] _4467;
    reg [7:0] _4899;
    wire [7:0] _4900;
    wire [7:0] _188;
    reg [7:0] f_tx_sr;
    wire _854;
    wire [7:0] _190;
    wire [7:0] _4913;
    wire [7:0] _192;
    wire _194;
    wire [7:0] _4914;
    wire [7:0] _4911;
    wire [1:0] _4907;
    wire [1:0] _4906;
    wire [1:0] _4908;
    wire [1:0] _4904;
    wire [1:0] _4903;
    wire [1:0] _4902;
    wire [1:0] _4901;
    reg [1:0] _4905;
    wire [1:0] _4909;
    reg [7:0] _4915;
    wire [7:0] _4916;
    wire [7:0] _195;
    reg [7:0] _848;
    wire _850;
    wire f_tx_head_mark;
    wire _4923;
    wire _4925;
    wire _4920;
    wire _4918;
    wire _4921;
    wire _4922;
    wire _4926;
    wire _196;
    reg f_tx_last;
    wire _1123;
    wire _1122;
    wire _1124;
    wire _1125;
    wire _1126;
    wire [3:0] _1120;
    reg _1127;
    wire _1128;
    wire [15:0] _1115;
    wire _1117;
    wire [15:0] _1105;
    wire [15:0] _1103;
    wire [15:0] _1102;
    wire _1100;
    wire _1101;
    wire [15:0] _1104;
    wire [15:0] _1106;
    wire [16:0] _1107;
    wire [16:0] _1108;
    reg [16:0] _1111;
    wire _1112;
    wire _1113;
    wire [15:0] _1095;
    wire _1097;
    wire [16:0] _1088;
    wire [15:0] _1038;
    wire [15:0] _1033;
    wire [15:0] _1032;
    wire _1030;
    wire _1031;
    wire [15:0] _1034;
    wire [15:0] _1039;
    wire [16:0] _1040;
    wire [16:0] _1089;
    reg [16:0] _1092;
    wire [16:0] _1028;
    wire _1093;
    wire _1094;
    wire _1098;
    wire _1114;
    wire [15:0] _4949;
    wire [15:0] _4943;
    wire _4939;
    wire _4940;
    wire _4941;
    wire [15:0] _4944;
    wire _4936;
    wire _4937;
    wire [15:0] _4950;
    wire [15:0] _4952;
    wire [15:0] _197;
    reg [15:0] _533;
    wire _1392;
    wire [2:0] _1394;
    wire _1389;
    wire [2:0] _1391;
    wire _1395;
    wire [2:0] _1396;
    wire _1384;
    wire [2:0] _1386;
    wire _1381;
    wire [2:0] _1383;
    wire _1387;
    wire [2:0] _1388;
    wire _1397;
    wire [2:0] _1398;
    wire _1374;
    wire [2:0] _1376;
    wire _1371;
    wire [2:0] _1373;
    wire _1377;
    wire [2:0] _1378;
    wire _1366;
    wire [2:0] _1368;
    wire [1:0] _4953;
    wire _4955;
    wire _4956;
    wire [127:0] _4957;
    wire [127:0] _198;
    reg [127:0] f_shadow3;
    wire [127:0] _1360;
    wire [7:0] _1361;
    wire [7:0] _1352;
    wire [7:0] _1351;
    wire _1349;
    wire _1350;
    wire [7:0] _1353;
    wire [7:0] _1362;
    wire _1363;
    wire [2:0] _1365;
    wire _1369;
    wire [2:0] _1370;
    wire _1379;
    wire [2:0] _1380;
    wire _1399;
    wire [2:0] _1400;
    reg [2:0] f_adjage3;
    wire _1245;
    wire [2:0] _1247;
    wire _1242;
    wire [2:0] _1244;
    wire _1248;
    wire [2:0] _1249;
    wire _1237;
    wire [2:0] _1239;
    wire _1234;
    wire [2:0] _1236;
    wire _1240;
    wire [2:0] _1241;
    wire _1250;
    wire [2:0] _1251;
    wire _1227;
    wire [2:0] _1229;
    wire _1224;
    wire [2:0] _1226;
    wire _1230;
    wire [2:0] _1231;
    wire _1219;
    wire [2:0] _1221;
    wire [7:0] _1214;
    wire [7:0] _1212;
    wire [1:0] _4958;
    wire _4960;
    wire _4961;
    wire [127:0] _4962;
    wire [127:0] _199;
    reg [127:0] f_shadow2;
    wire _4965;
    wire [127:0] _4966;
    wire [127:0] _4967;
    wire _4963;
    wire [127:0] _4968;
    wire [127:0] _200;
    reg [127:0] _479;
    wire [7:0] _1211;
    wire _1209;
    wire _1210;
    wire [7:0] _1213;
    wire [7:0] _1215;
    wire _1216;
    wire [2:0] _1218;
    wire _1222;
    wire [2:0] _1223;
    wire _1232;
    wire [2:0] _1233;
    wire _1252;
    wire [2:0] _1253;
    reg [2:0] f_adjage2;
    wire _1079;
    wire [2:0] _1081;
    wire _1076;
    wire [2:0] _1078;
    wire _1082;
    wire [2:0] _1083;
    wire _1071;
    wire [2:0] _1073;
    wire _1068;
    wire [2:0] _1070;
    wire _1074;
    wire [2:0] _1075;
    wire _1084;
    wire [2:0] _1085;
    wire _1061;
    wire [2:0] _1063;
    wire _1058;
    wire [2:0] _1060;
    wire _1064;
    wire [2:0] _1065;
    wire _1053;
    wire [2:0] _1055;
    wire [7:0] _1048;
    wire [7:0] _1046;
    wire [1:0] _4969;
    wire _4971;
    wire _4972;
    wire [127:0] _4973;
    wire [127:0] _201;
    reg [127:0] f_shadow1;
    wire _4976;
    wire [127:0] _4977;
    wire [127:0] _4978;
    wire _4974;
    wire [127:0] _4979;
    wire [127:0] _202;
    reg [127:0] _482;
    wire [7:0] _1045;
    wire _1043;
    wire _1044;
    wire [7:0] _1047;
    wire [7:0] _1049;
    wire _1050;
    wire [2:0] _1052;
    wire _1056;
    wire [2:0] _1057;
    wire _1066;
    wire [2:0] _1067;
    wire _1086;
    wire [2:0] _1087;
    reg [2:0] f_adjage1;
    wire [2:0] _794;
    wire [2:0] _791;
    wire _4981;
    wire [2:0] _4983;
    wire _4980;
    wire [2:0] _4984;
    wire [2:0] _203;
    reg [2:0] f_tage0;
    wire _786;
    wire _787;
    wire _781;
    wire _788;
    wire _789;
    wire [2:0] _792;
    wire _778;
    wire _779;
    wire _777;
    wire _780;
    wire [2:0] _795;
    wire _774;
    wire _775;
    wire [2:0] _796;
    wire _772;
    wire [2:0] _797;
    wire [2:0] _768;
    wire [2:0] _765;
    wire _4986;
    wire [2:0] _4988;
    wire _4985;
    wire [2:0] _4989;
    wire [2:0] _204;
    reg [2:0] f_tage1;
    wire _760;
    wire _761;
    wire _755;
    wire _762;
    wire _763;
    wire [2:0] _766;
    wire _752;
    wire _753;
    wire _751;
    wire _754;
    wire [2:0] _769;
    wire _748;
    wire _749;
    wire [2:0] _770;
    wire _746;
    wire [2:0] _771;
    wire _798;
    wire [2:0] _799;
    wire [2:0] _740;
    wire [2:0] _737;
    wire _4991;
    wire [2:0] _4993;
    wire _4990;
    wire [2:0] _4994;
    wire [2:0] _205;
    reg [2:0] f_tage2;
    wire _732;
    wire _733;
    wire _727;
    wire _734;
    wire _735;
    wire [2:0] _738;
    wire _724;
    wire _725;
    wire _723;
    wire _726;
    wire [2:0] _741;
    wire _720;
    wire _721;
    wire [2:0] _742;
    wire _718;
    wire [2:0] _743;
    wire [2:0] _714;
    wire [2:0] _711;
    wire _4996;
    wire [2:0] _4998;
    wire _4995;
    wire [2:0] _4999;
    wire [2:0] _206;
    reg [2:0] f_tage3;
    wire _706;
    wire _707;
    wire _701;
    wire _708;
    wire _709;
    wire [2:0] _712;
    wire _698;
    wire _699;
    wire _697;
    wire _700;
    wire [2:0] _715;
    wire _694;
    wire _695;
    wire [2:0] _716;
    wire _692;
    wire [2:0] _717;
    wire _744;
    wire [2:0] _745;
    wire _800;
    wire [2:0] _801;
    wire [2:0] _684;
    wire [2:0] _681;
    wire _5001;
    wire [2:0] _5003;
    wire _5000;
    wire [2:0] _5004;
    wire [2:0] _207;
    reg [2:0] f_tage4;
    wire _676;
    wire _677;
    wire _671;
    wire _678;
    wire _679;
    wire [2:0] _682;
    wire _668;
    wire _669;
    wire _667;
    wire _670;
    wire [2:0] _685;
    wire _664;
    wire _665;
    wire [2:0] _686;
    wire _662;
    wire [2:0] _687;
    wire [2:0] _658;
    wire [2:0] _655;
    wire _5006;
    wire [2:0] _5008;
    wire _5005;
    wire [2:0] _5009;
    wire [2:0] _208;
    reg [2:0] f_tage5;
    wire _650;
    wire _651;
    wire _645;
    wire _652;
    wire _653;
    wire [2:0] _656;
    wire _642;
    wire _643;
    wire _641;
    wire _644;
    wire [2:0] _659;
    wire _638;
    wire _639;
    wire [2:0] _660;
    wire _636;
    wire [2:0] _661;
    wire _688;
    wire [2:0] _689;
    wire [2:0] _630;
    wire [2:0] _627;
    wire _5011;
    wire [2:0] _5013;
    wire _5010;
    wire [2:0] _5014;
    wire [2:0] _209;
    reg [2:0] f_tage6;
    wire _622;
    wire _623;
    wire _617;
    wire _624;
    wire _625;
    wire [2:0] _628;
    wire _614;
    wire _615;
    wire _613;
    wire _616;
    wire [2:0] _631;
    wire _610;
    wire _611;
    wire [2:0] _632;
    wire _608;
    wire [2:0] _633;
    wire [2:0] _604;
    wire [2:0] _601;
    wire _5016;
    wire [2:0] _5018;
    wire _5015;
    wire [2:0] _5019;
    wire [2:0] _210;
    reg [2:0] f_tage7;
    wire _582;
    wire _583;
    wire _577;
    wire _584;
    wire _599;
    wire [2:0] _602;
    wire _574;
    wire _575;
    wire _573;
    wire _576;
    wire [2:0] _605;
    wire _570;
    wire _571;
    wire [2:0] _606;
    wire [7:0] _566;
    wire [7:0] _564;
    wire [63:0] _5026;
    wire [63:0] _5025;
    wire [63:0] _5027;
    wire [63:0] _5024;
    wire [127:0] _5028;
    wire _5022;
    wire [127:0] _5023;
    wire [127:0] _5029;
    wire _5020;
    wire [127:0] _5030;
    wire [127:0] _211;
    reg [127:0] _485;
    wire [7:0] _563;
    wire _561;
    wire _562;
    wire [7:0] _565;
    wire [7:0] _567;
    wire _568;
    wire [2:0] _607;
    wire _634;
    wire [2:0] _635;
    wire _690;
    wire [2:0] _691;
    wire _802;
    wire [2:0] _803;
    reg [2:0] f_adjage0;
    reg [2:0] _4946;
    wire [2:0] _4948;
    wire [15:0] _6184;
    wire [15:0] _6181;
    wire _6177;
    wire _6178;
    wire [8:0] _596;
    wire _597;
    wire [5:0] _594;
    wire [5:0] _593;
    wire _595;
    wire [8:0] _588;
    wire [8:0] _5031;
    wire [8:0] _5032;
    wire [8:0] _5034;
    wire [8:0] _212;
    reg [8:0] _589;
    wire [2:0] _590;
    wire _592;
    wire [1:0] _586;
    reg f_tick;
    wire _6179;
    wire [15:0] _6182;
    wire [2:0] _5040;
    wire [2:0] _5041;
    wire [2:0] _5043;
    wire [2:0] _5044;
    wire [2:0] _213;
    reg [2:0] f_pf_got;
    wire [1:0] _6169;
    wire _6171;
    wire _6158;
    wire _2434;
    wire _2435;
    wire _2429;
    wire _2426;
    wire _2427;
    wire _2423;
    wire _2424;
    wire _6154;
    wire _6152;
    wire _2377;
    wire _2372;
    wire _6134;
    wire _6135;
    wire _6136;
    wire [1:0] _6139;
    wire _6127;
    wire _6128;
    wire _6129;
    wire _6130;
    wire [1:0] _6132;
    wire [2:0] _6113;
    wire [2:0] _6110;
    wire _6106;
    wire _6104;
    wire _6105;
    wire _6107;
    wire [2:0] _6111;
    wire _6102;
    wire [2:0] _6114;
    wire _6115;
    wire [2:0] _6096;
    wire _6092;
    wire _6090;
    wire _6091;
    wire _6093;
    wire [2:0] _6097;
    wire _6088;
    wire [2:0] _6099;
    wire _6100;
    wire _6116;
    wire _6117;
    wire _6118;
    wire _6084;
    wire _6082;
    wire _6085;
    wire [15:0] _6077;
    wire _6078;
    wire _6075;
    wire _6079;
    wire _6073;
    wire _6074;
    wire _6080;
    wire _6086;
    wire _6119;
    wire [1:0] _6121;
    wire [1:0] _6123;
    wire [1:0] _6069;
    wire _6063;
    wire [1:0] _6065;
    wire [1:0] _6067;
    wire [1:0] _6070;
    wire _5075;
    wire _5076;
    wire _214;
    reg _5047;
    wire _5088;
    wire _5086;
    wire _5087;
    reg _5089;
    wire _5090;
    wire _5091;
    wire _5083;
    wire _5080;
    wire _5077;
    wire _5078;
    wire _5081;
    wire _5082;
    wire _5084;
    wire _5092;
    wire _5094;
    wire _5096;
    wire _5098;
    wire _5100;
    wire _215;
    reg f_lane0_out;
    wire _2510;
    wire _2511;
    wire _2504;
    wire _2505;
    wire _2501;
    wire _217;
    wire _2498;
    wire _2499;
    wire _2500;
    wire _2502;
    wire _2506;
    wire _2507;
    wire _2512;
    wire [1:0] _6072;
    wire _2210;
    wire _2207;
    wire [13:0] _2198;
    wire [15:0] _2199;
    wire [14:0] _2195;
    wire [15:0] _2196;
    wire [15:0] _2200;
    wire [14:0] _2192;
    wire [15:0] _2193;
    wire _2190;
    wire [15:0] _2201;
    reg [15:0] _2204;
    wire _2205;
    wire _2189;
    wire _2206;
    wire _2181;
    wire [17:0] _2158;
    wire [18:0] _2154;
    wire [18:0] _2152;
    reg [18:0] _2155;
    wire _2156;
    wire _2157;
    wire [18:0] _2159;
    wire [17:0] _2150;
    wire _2148;
    wire _2149;
    wire [18:0] _2151;
    wire _2160;
    wire [17:0] _2145;
    wire _2140;
    wire _2139;
    wire _2141;
    wire [16:0] _2135;
    wire _2128;
    wire [1:0] _2129;
    wire [3:0] _2130;
    wire [7:0] _2131;
    wire [15:0] _2132;
    wire [16:0] _2133;
    wire [16:0] _2126;
    wire [16:0] _2134;
    wire _2119;
    wire _6059;
    wire _6056;
    wire _6057;
    wire _6058;
    wire _2184;
    wire _2185;
    wire [15:0] _2125;
    wire [15:0] _6042;
    wire [15:0] _6043;
    wire [15:0] _6044;
    wire [15:0] _6046;
    wire [15:0] _6048;
    wire _5132;
    wire [16:0] _5124;
    reg [16:0] _5127;
    wire [16:0] _5119;
    wire [16:0] _5118;
    wire [16:0] _5120;
    reg [16:0] _5123;
    wire [7:0] _219;
    wire [8:0] _5136;
    wire [7:0] _5138;
    wire [7:0] _5139;
    wire [7:0] _5140;
    wire [7:0] _5142;
    wire [7:0] _220;
    reg [7:0] _5109;
    wire [8:0] _5135;
    wire [8:0] _5137;
    wire _5143;
    wire _5144;
    wire _5145;
    wire _5147;
    wire _221;
    reg g_extra;
    wire [16:0] _5128;
    wire [16:0] _5114;
    wire _5129;
    wire _5112;
    wire _5111;
    wire _5113;
    wire _5130;
    wire _5133;
    wire _5110;
    wire _5134;
    wire [15:0] _6050;
    wire _5105;
    wire _6039;
    wire _6032;
    wire _2817;
    wire _2810;
    wire [2:0] _223;
    wire [2:0] _6021;
    wire [2:0] _6022;
    wire [2:0] _6017;
    wire _6013;
    wire _6011;
    wire _6012;
    wire _6014;
    wire [2:0] _6018;
    wire _6009;
    wire [2:0] _6023;
    wire [2:0] _6024;
    wire [2:0] _6003;
    wire [2:0] _6004;
    wire [2:0] _5999;
    wire _5995;
    wire _5993;
    wire _5994;
    wire _5996;
    wire [2:0] _6000;
    wire _5991;
    wire [2:0] _6005;
    wire [7:0] _5163;
    wire [7:0] _5164;
    wire [7:0] _224;
    reg [7:0] g_lim;
    wire [15:0] _2254;
    wire [15:0] _226;
    wire [14:0] _4758;
    wire [15:0] _4759;
    wire [15:0] _5165;
    wire [15:0] _5166;
    wire [15:0] _5167;
    wire [15:0] _5169;
    wire [15:0] _227;
    reg [15:0] g_sr;
    wire [3:0] _5155;
    wire [3:0] _229;
    wire _5156;
    wire [3:0] _5157;
    wire [7:0] _5159;
    wire [7:0] _5153;
    wire [7:0] _5160;
    wire [15:0] _5161;
    wire _5162;
    wire _5190;
    wire [5:0] _5176;
    wire _5177;
    wire [9:0] _5172;
    wire _5174;
    wire _5170;
    wire _231;
    wire _5171;
    wire _5175;
    wire _5178;
    wire _5180;
    wire _5181;
    wire _5182;
    wire _5183;
    wire _5184;
    wire _5186;
    wire _5188;
    wire _232;
    reg g_len_cap;
    wire _5191;
    wire _5193;
    wire _233;
    reg g_len_known;
    wire [15:0] _2255;
    wire [15:0] _5983;
    wire [15:0] _5984;
    wire [15:0] _5985;
    wire _5958;
    wire _5071;
    wire _5070;
    wire _5069;
    wire _5068;
    wire _5067;
    wire _5066;
    wire _5065;
    wire _5061;
    wire _5060;
    wire _5059;
    wire _5058;
    wire _5057;
    wire _5056;
    wire _5055;
    wire _5202;
    wire _5204;
    wire _5206;
    wire _234;
    reg _2376;
    wire [7:0] _5210;
    wire [7:0] _235;
    reg [7:0] _5209;
    wire [7:0] _236;
    wire _5048;
    wire _5049;
    wire [7:0] _5050;
    wire _237;
    wire _2815;
    wire [5:0] _5859;
    wire [5:0] _5857;
    wire [5:0] _5860;
    wire _2622;
    wire _4269;
    wire _4266;
    wire _239;
    wire _4267;
    wire _5853;
    wire _2653;
    wire _2654;
    wire _1986;
    wire [2:0] _1980;
    wire _1975;
    wire g_tx_bit;
    wire _1976;
    wire _1977;
    wire _1978;
    wire [2:0] _1981;
    wire _1983;
    wire _1984;
    wire _1949;
    wire _1985;
    wire _1987;
    reg _1990;
    wire _1942;
    wire [5:0] _1933;
    wire _1934;
    wire _1935;
    wire [9:0] _1929;
    wire _1931;
    wire _1932;
    wire _1936;
    wire _5841;
    wire _5842;
    wire _5843;
    wire [1:0] _5846;
    wire _5834;
    wire _5835;
    wire _5836;
    wire _5837;
    wire [1:0] _5839;
    wire [2:0] _5820;
    wire [2:0] _5817;
    wire _5813;
    wire _5811;
    wire _5812;
    wire _5814;
    wire [2:0] _5818;
    wire _5809;
    wire [2:0] _5821;
    wire _5822;
    wire [2:0] _5803;
    wire _5799;
    wire _5797;
    wire _5798;
    wire _5800;
    wire [2:0] _5804;
    wire _5795;
    wire [2:0] _5806;
    wire _5807;
    wire _5823;
    wire _5824;
    wire _5825;
    wire _5791;
    wire _5789;
    wire _5792;
    wire [15:0] _5784;
    wire _5785;
    wire _5782;
    wire _5786;
    wire _5780;
    wire _5781;
    wire _5787;
    wire _5793;
    wire _5826;
    wire [1:0] _5828;
    wire [1:0] _5830;
    wire [1:0] _5776;
    wire _5770;
    wire [1:0] _5772;
    wire [1:0] _5774;
    wire [1:0] _5777;
    wire _5241;
    wire _5242;
    wire _240;
    reg _5213;
    wire _5254;
    wire _5252;
    wire _5253;
    reg _5255;
    wire _5256;
    wire _5257;
    wire _5249;
    wire _5246;
    wire _5243;
    wire _5244;
    wire _5247;
    wire _5248;
    wire _5250;
    wire _5258;
    wire _5260;
    wire _5262;
    wire _5264;
    wire _5266;
    wire _241;
    reg f_lane1_out;
    wire _2571;
    wire _2572;
    wire _1881;
    wire _1878;
    wire [13:0] _1869;
    wire [15:0] _1870;
    wire [14:0] _1866;
    wire [15:0] _1867;
    wire [15:0] _1871;
    wire [14:0] _1863;
    wire [15:0] _1864;
    wire _1861;
    wire [15:0] _1872;
    reg [15:0] _1875;
    wire _1876;
    wire _1860;
    wire _1877;
    wire _1852;
    wire [17:0] _1829;
    wire [18:0] _1823;
    reg [18:0] _1826;
    wire _1827;
    wire _1828;
    wire [18:0] _1830;
    wire [17:0] _1821;
    wire _1819;
    wire _1820;
    wire [18:0] _1822;
    wire _1831;
    wire [17:0] _1816;
    wire _1811;
    wire _1810;
    wire _1812;
    wire [16:0] _1806;
    wire _1799;
    wire [1:0] _1800;
    wire [3:0] _1801;
    wire [7:0] _1802;
    wire [15:0] _1803;
    wire [16:0] _1804;
    wire [16:0] _1797;
    wire [16:0] _1805;
    wire _1790;
    wire _5766;
    wire _5763;
    wire _5764;
    wire _5765;
    wire _1855;
    wire _1856;
    wire [15:0] _1796;
    wire [15:0] _5749;
    wire [15:0] _5750;
    wire [15:0] _5751;
    wire [15:0] _5753;
    wire [15:0] _5755;
    wire _5298;
    wire [16:0] _5290;
    reg [16:0] _5293;
    wire [16:0] _5284;
    wire [16:0] _5286;
    reg [16:0] _5289;
    wire [7:0] _243;
    wire [8:0] _5302;
    wire [7:0] _5304;
    wire [7:0] _5305;
    wire [7:0] _5306;
    wire [7:0] _5308;
    wire [7:0] _244;
    reg [7:0] _5275;
    wire [8:0] _5301;
    wire [8:0] _5303;
    wire _5309;
    wire _5310;
    wire _5311;
    wire _5313;
    wire _245;
    reg g_extra_0;
    wire [16:0] _5294;
    wire [16:0] _5280;
    wire _5295;
    wire _5278;
    wire _5277;
    wire _5279;
    wire _5296;
    wire _5299;
    wire _5276;
    wire _5300;
    wire [15:0] _5757;
    wire _5271;
    wire _5746;
    wire _5739;
    wire _2833;
    wire _2826;
    wire [2:0] _247;
    wire [2:0] _5728;
    wire [2:0] _5729;
    wire [2:0] _5724;
    wire _5720;
    wire _5718;
    wire _5719;
    wire _5721;
    wire [2:0] _5725;
    wire _5716;
    wire [2:0] _5730;
    wire [2:0] _5731;
    wire [2:0] _5710;
    wire [2:0] _5711;
    wire [2:0] _5706;
    wire _5702;
    wire _5700;
    wire _5701;
    wire _5703;
    wire [2:0] _5707;
    wire _5698;
    wire [2:0] _5712;
    wire [7:0] _5329;
    wire [7:0] _5330;
    wire [7:0] _248;
    reg [7:0] g_lim_0;
    wire [15:0] _1925;
    wire [15:0] _250;
    wire [14:0] _4682;
    wire [15:0] _4683;
    wire [15:0] _5331;
    wire [15:0] _5332;
    wire [15:0] _5333;
    wire [15:0] _5335;
    wire [15:0] _251;
    reg [15:0] g_sr_0;
    wire [3:0] _5321;
    wire [3:0] _253;
    wire _5322;
    wire [3:0] _5323;
    wire [7:0] _5325;
    wire [5:0] _255;
    wire [7:0] _5319;
    wire [7:0] _5326;
    wire [15:0] _5327;
    wire _5328;
    wire _5356;
    wire [5:0] _5342;
    wire _5343;
    wire [9:0] _5338;
    wire _5340;
    wire _5336;
    wire _257;
    wire _5337;
    wire _5341;
    wire _5344;
    wire _5346;
    wire _5347;
    wire _5348;
    wire _5349;
    wire _5350;
    wire _5352;
    wire _5354;
    wire _258;
    reg g_len_cap_0;
    wire _5357;
    wire _5359;
    wire _259;
    reg g_len_known_0;
    wire [15:0] _1926;
    wire [15:0] _5690;
    wire [15:0] _5691;
    wire [15:0] _5692;
    wire _5665;
    wire _5237;
    wire _5236;
    wire _5235;
    wire _5234;
    wire _5233;
    wire _5232;
    wire _5231;
    wire _5227;
    wire _5226;
    wire _5225;
    wire _5224;
    wire _5223;
    wire _5222;
    wire _5221;
    wire [7:0] _2490;
    wire [7:0] _2489;
    wire [7:0] _2488;
    wire [7:0] _2487;
    wire [7:0] _2486;
    wire [7:0] _2485;
    wire [7:0] _2484;
    wire [7:0] _2483;
    wire [7:0] _2482;
    wire [7:0] _2481;
    wire [7:0] _2480;
    wire [7:0] _2479;
    wire [7:0] _2478;
    wire [7:0] _2477;
    wire [7:0] _2476;
    wire [127:0] _261;
    wire [7:0] _2475;
    reg [11:0] _1652;
    wire [11:0] _2441;
    wire [11:0] _5360;
    wire [11:0] _5361;
    wire [11:0] _262;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _2442;
    wire [11:0] _2438;
    wire [11:0] _5362;
    wire [11:0] _5363;
    wire [11:0] _263;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _2439;
    wire _1716;
    wire [11:0] _265;
    wire [12:0] _1704;
    wire _1710;
    wire _1711;
    wire _5367;
    wire _5368;
    wire _266;
    reg _2468;
    wire _5374;
    wire _5375;
    wire _268;
    wire _5369;
    wire _269;
    reg _5366;
    wire _5371;
    wire _2414;
    wire _2415;
    wire _2411;
    wire _2412;
    wire _2413;
    wire _2416;
    wire f_pkt_gh;
    wire _5372;
    wire _5376;
    wire _5378;
    wire _5380;
    wire _5382;
    wire _270;
    reg _2419;
    wire _5383;
    wire _271;
    wire _1712;
    wire _1713;
    wire _1714;
    wire _273;
    wire _1715;
    wire _1717;
    wire [11:0] _5384;
    wire [11:0] _274;
    reg [11:0] _1651;
    wire [11:0] _2440;
    wire [11:0] _2443;
    wire [11:0] _2444;
    wire [3:0] _5385;
    wire [3:0] _275;
    reg [3:0] _2474;
    reg [7:0] _2491;
    wire _2406;
    wire _2407;
    wire _2046;
    wire _2047;
    wire [12:0] _2041;
    wire [11:0] _277;
    wire [12:0] _2040;
    wire [12:0] f_pkt_addr1;
    wire _2043;
    wire _2044;
    wire [11:0] _279;
    wire [11:0] _5398;
    wire [11:0] _5399;
    wire [11:0] _5396;
    wire _5394;
    wire [11:0] _5397;
    wire _2032;
    wire f_pkt_wr1;
    wire _5387;
    wire _5389;
    wire _5391;
    wire _280;
    reg f_pkt_wv1;
    wire _1997;
    wire _2034;
    wire _1992;
    wire f_pkt_push1;
    wire _2035;
    wire f_pkt_acc1;
    wire [11:0] _5400;
    wire [11:0] _5402;
    wire [11:0] _281;
    reg [11:0] _2038;
    wire _2039;
    wire _2045;
    wire _2048;
    wire _2403;
    wire _2398;
    wire _2393;
    wire _5410;
    wire _5412;
    wire _282;
    reg _2391;
    wire _2387;
    wire _2388;
    wire _2392;
    wire _2394;
    wire _2399;
    wire _2404;
    wire f_pkt_tx_req1;
    wire _2408;
    wire _5436;
    wire [6:0] _1705;
    wire _5416;
    wire [6:0] _284;
    wire _5414;
    wire _5417;
    wire [6:0] _5419;
    wire [6:0] _5420;
    wire [6:0] _285;
    reg [6:0] _1707;
    wire [12:0] _1709;
    wire _2342;
    wire _2343;
    wire [12:0] _2337;
    wire [11:0] _287;
    wire [12:0] _2336;
    wire [12:0] f_pkt_addr0;
    wire _2339;
    wire _2340;
    wire [11:0] _289;
    wire [11:0] _5426;
    wire [11:0] _5423;
    wire _5421;
    wire [11:0] _5424;
    wire [11:0] _5427;
    wire [11:0] _5429;
    wire [11:0] _290;
    reg [11:0] _2334;
    wire _2335;
    wire _2341;
    wire _2344;
    wire [1:0] _5432;
    wire [1:0] _5434;
    wire [1:0] _291;
    reg [1:0] _1642;
    wire _2328;
    wire _2029;
    wire f_rmw_go;
    wire f_pkt_wr0;
    wire _2326;
    wire _2330;
    wire _2321;
    wire f_pkt_push0;
    wire _2331;
    wire f_pkt_acc0;
    wire _5438;
    wire _5440;
    wire _292;
    reg f_pkt_wv0;
    wire _2380;
    wire _2381;
    wire _2384;
    wire _2385;
    wire _2386;
    wire f_pkt_g1;
    wire _5441;
    wire _5443;
    wire _5445;
    wire _293;
    reg _2402;
    wire [7:0] _5449;
    wire [7:0] _294;
    reg [7:0] _5448;
    wire [7:0] _295;
    wire _4461;
    wire _4462;
    reg [8:0] _4463;
    wire _4455;
    wire _4456;
    reg [8:0] _4457;
    wire _4449;
    wire _4450;
    reg [8:0] _4451;
    wire _4443;
    wire _4444;
    reg [8:0] _4445;
    wire _4437;
    wire _4438;
    reg [8:0] _4439;
    wire _4431;
    wire _4432;
    reg [8:0] _4433;
    wire _4425;
    wire _4426;
    reg [8:0] _4427;
    wire _4419;
    wire _4420;
    reg [8:0] _4421;
    wire _4413;
    wire _4414;
    reg [8:0] _4415;
    wire _4407;
    wire _4408;
    reg [8:0] _4409;
    wire _4401;
    wire _4402;
    reg [8:0] _4403;
    wire _4395;
    wire _4396;
    reg [8:0] _4397;
    wire _4389;
    wire _4390;
    reg [8:0] _4391;
    wire _4383;
    wire _4384;
    reg [8:0] _4385;
    wire _4377;
    wire _4378;
    reg [8:0] _4379;
    wire _4371;
    wire _4372;
    reg [8:0] _4373;
    wire _4365;
    wire _4366;
    reg [8:0] _4367;
    wire _4359;
    wire _4360;
    reg [8:0] _4361;
    wire _4353;
    wire _4354;
    reg [8:0] _4355;
    wire _4347;
    wire _4348;
    reg [8:0] _4349;
    wire _4341;
    wire _4342;
    reg [8:0] _4343;
    wire _4335;
    wire _4336;
    reg [8:0] _4337;
    wire _4329;
    wire _4330;
    reg [8:0] _4331;
    wire _4323;
    wire _4324;
    reg [8:0] _4325;
    wire _4317;
    wire _4318;
    reg [8:0] _4319;
    wire _4311;
    wire _4312;
    reg [8:0] _4313;
    wire _4305;
    wire _4306;
    reg [8:0] _4307;
    wire _4299;
    wire _4300;
    reg [8:0] _4301;
    wire _4293;
    wire _4294;
    reg [8:0] _4295;
    wire _4287;
    wire _4288;
    reg [8:0] _4289;
    wire _4281;
    wire _4282;
    reg [8:0] _4283;
    wire [4:0] _5451;
    wire [4:0] _5452;
    wire [4:0] _296;
    reg [4:0] _4273;
    wire _4275;
    wire _4276;
    wire _5459;
    wire [7:0] _5460;
    wire [7:0] _5458;
    wire [7:0] _5461;
    wire [7:0] _297;
    reg [7:0] _5457;
    wire [7:0] _5562;
    wire [7:0] _5469;
    wire [7:0] _5467;
    wire [7:0] _5470;
    wire [7:0] _5471;
    wire [7:0] _298;
    reg [7:0] _5466;
    wire _4249;
    wire [7:0] _4251;
    wire _4247;
    wire [7:0] _4248;
    wire [7:0] _4252;
    wire [1:0] _4242;
    wire [7:0] _4244;
    wire [1:0] _4240;
    wire [7:0] _4241;
    wire [7:0] _4245;
    wire [2:0] _4235;
    wire [7:0] _4237;
    wire [2:0] _4233;
    wire [7:0] _4234;
    wire [7:0] _4238;
    wire [3:0] _4228;
    wire [7:0] _4230;
    wire [3:0] _4226;
    wire [7:0] _4227;
    wire [7:0] _4231;
    wire [4:0] _4221;
    wire [7:0] _4223;
    wire [4:0] _4219;
    wire [7:0] _4220;
    wire [7:0] _4224;
    wire [5:0] _4214;
    wire [7:0] _4216;
    wire [5:0] _4212;
    wire [7:0] _4213;
    wire [7:0] _4217;
    wire [6:0] _4207;
    wire [7:0] _4209;
    wire [6:0] _4205;
    wire [7:0] _4206;
    wire [7:0] _4210;
    wire _5475;
    wire _5477;
    wire _5473;
    wire _5479;
    wire _5480;
    wire _299;
    reg f_rx_msb;
    wire [7:0] _4203;
    wire [2:0] _4198;
    wire [2:0] _4199;
    reg [7:0] _4253;
    wire [3:0] _5524;
    wire [3:0] _5523;
    wire [7:0] _5525;
    wire [1:0] _5521;
    wire [5:0] _5520;
    wire [7:0] _5522;
    wire _5518;
    wire [6:0] _5517;
    wire [7:0] _5519;
    reg [7:0] _5526;
    wire [3:0] _5514;
    wire [3:0] _5513;
    wire [7:0] _5515;
    wire [5:0] _5511;
    wire [1:0] _5510;
    wire [7:0] _5512;
    wire [6:0] _5508;
    reg [7:0] _5505;
    wire [3:0] _5498;
    wire [7:0] _5499;
    wire [5:0] _5494;
    wire [7:0] _5495;
    wire [6:0] _5490;
    wire [7:0] _5491;
    wire _5488;
    wire [7:0] _5492;
    wire _5487;
    wire [7:0] _5496;
    wire _5486;
    wire [7:0] _5500;
    wire [7:0] _5506;
    wire _5507;
    wire [7:0] _5509;
    reg [7:0] _5516;
    reg [7:0] _5527;
    wire [7:0] _5528;
    wire [7:0] _300;
    reg [7:0] f_rx_sr;
    wire [7:0] _4254;
    reg [7:0] f_eng_d;
    wire _5468;
    wire _5557;
    wire _5462;
    wire _5463;
    wire _5555;
    wire [3:0] _5544;
    wire [1:0] _5484;
    wire [4:0] _302;
    wire [2:0] _5481;
    wire _5482;
    wire [1:0] _5485;
    reg [4:0] _5541;
    wire [4:0] _5536;
    wire [4:0] _5542;
    wire _5543;
    wire [3:0] _5546;
    wire _5532;
    wire [3:0] _5534;
    wire _5530;
    wire [3:0] _5547;
    wire _5529;
    wire [3:0] _5548;
    wire [3:0] _5549;
    wire [3:0] _303;
    reg [3:0] f_rx_n;
    wire _2729;
    wire _2730;
    wire [2:0] _2720;
    wire [2:0] _2719;
    wire [2:0] _2718;
    wire [2:0] _2717;
    reg [2:0] f_w_rx_pin;
    wire _2722;
    wire _2716;
    wire f_partial;
    wire _2724;
    wire _2731;
    wire [1:0] _2709;
    wire [1:0] _2708;
    wire [1:0] _2707;
    wire [1:0] _2706;
    reg [1:0] f_w_rx_op;
    wire [1:0] f_a_rx_op;
    wire _2714;
    wire _2715;
    wire _2732;
    reg f_eng_push;
    wire _2741;
    wire _2738;
    wire _2739;
    wire _2737;
    wire _2740;
    wire _2742;
    wire _5558;
    wire _305;
    reg _5552;
    wire _306;
    wire _5553;
    wire _307;
    wire _5560;
    wire _308;
    reg f_eng_wait;
    wire [7:0] _5561;
    wire [7:0] _5563;
    wire [7:0] _5564;
    wire [7:0] _309;
    wire [7:0] _310;
    wire [8:0] _4262;
    wire [7:0] _312;
    wire _314;
    wire [8:0] _4261;
    wire [8:0] _4263;
    reg [8:0] _4277;
    wire [4:0] _5570;
    wire _5567;
    wire _2835;
    wire _2836;
    wire _2837;
    wire _2838;
    wire _2819;
    wire _2820;
    wire _2821;
    wire _2822;
    wire _2839;
    wire _2804;
    wire [1:0] _2798;
    wire [1:0] _2796;
    wire [1:0] _2799;
    wire [1:0] _2794;
    wire [1:0] _2793;
    wire [1:0] _2792;
    wire [1:0] _2791;
    reg [1:0] _2795;
    wire [1:0] f_a_tx_op;
    wire _2802;
    wire _2805;
    wire _5565;
    wire _5566;
    wire _315;
    wire _5568;
    wire [4:0] _5571;
    wire [4:0] _316;
    reg [4:0] _4260;
    reg [8:0] _4464;
    wire [7:0] _4465;
    wire _5214;
    wire _5215;
    wire [7:0] _5216;
    wire _317;
    wire _2831;
    wire _2829;
    wire _2830;
    wire _2832;
    wire [7:0] _5218;
    wire [6:0] _5578;
    wire [7:0] _5579;
    wire [6:0] _5576;
    wire [7:0] _5577;
    wire [7:0] _5580;
    wire [7:0] _5581;
    wire [7:0] _5582;
    wire [7:0] _5583;
    wire [7:0] _5584;
    wire [7:0] _5572;
    wire [7:0] _5573;
    wire [7:0] _5574;
    wire [7:0] _5575;
    wire [7:0] _5585;
    wire [7:0] _318;
    reg [7:0] g_byte;
    wire [7:0] _5219;
    wire _5220;
    wire [7:0] _5228;
    wire _320;
    wire [7:0] _5229;
    wire _5230;
    wire [2:0] _5593;
    wire [2:0] _5594;
    wire [2:0] _5595;
    wire [2:0] _5596;
    wire [2:0] _5597;
    wire [2:0] _5587;
    wire [2:0] _5588;
    wire [2:0] _5589;
    wire [2:0] _5590;
    wire [2:0] _5591;
    wire [2:0] _5598;
    wire [2:0] _5600;
    wire [2:0] _321;
    reg [2:0] g_bitpos;
    reg _5238;
    wire _323;
    wire [31:0] _325;
    wire [30:0] _5653;
    wire [31:0] _5655;
    wire _5646;
    wire _5647;
    wire [31:0] _5649;
    wire [30:0] _5643;
    wire [31:0] _5645;
    wire [31:0] _5650;
    wire [5:0] _327;
    wire [5:0] _5639;
    wire _5640;
    wire _5641;
    wire [9:0] _5634;
    wire _5636;
    wire _5637;
    wire _329;
    wire _5633;
    wire _5638;
    wire _5642;
    wire [31:0] _5651;
    wire [31:0] _5652;
    wire [5:0] _331;
    wire [5:0] _5610;
    wire [5:0] _5611;
    wire [5:0] _5612;
    wire [5:0] _5613;
    wire [5:0] _5604;
    wire [5:0] _5605;
    wire [5:0] _5606;
    wire [5:0] _5607;
    wire [5:0] _5608;
    wire [5:0] _5614;
    wire [5:0] _5615;
    wire [5:0] _5617;
    wire [5:0] _332;
    reg [5:0] g_left;
    wire _1971;
    wire _1972;
    wire _4702;
    wire _4701;
    wire _4703;
    wire _4704;
    wire [31:0] _5656;
    wire _1913;
    wire [31:0] _5657;
    wire [31:0] _5658;
    wire [31:0] _334;
    wire _5624;
    wire _5625;
    wire [31:0] _5627;
    wire [30:0] _5621;
    wire [31:0] _5623;
    wire [31:0] _5628;
    wire [30:0] _5618;
    wire [31:0] _5620;
    wire [31:0] _5629;
    wire [31:0] _5630;
    wire [31:0] _5631;
    wire [31:0] _5632;
    wire [31:0] _5659;
    wire [31:0] _5660;
    wire [31:0] _5662;
    wire [31:0] _335;
    reg [31:0] g_crc;
    wire _4708;
    wire _4709;
    wire _5239;
    wire _5240;
    wire _5663;
    wire _5664;
    wire _5666;
    wire _5668;
    wire _336;
    reg g_last;
    wire _2603;
    wire _2600;
    wire _2604;
    wire _5670;
    wire _5671;
    wire _5672;
    wire _5674;
    wire _337;
    reg g_prev;
    wire _2597;
    wire _5675;
    wire _5676;
    wire _338;
    reg _2593;
    wire _2589;
    wire _5678;
    wire _5680;
    wire _5682;
    wire _339;
    reg _2587;
    wire _2583;
    wire _2584;
    wire _2588;
    wire _2590;
    wire _2594;
    wire _2582;
    wire _2598;
    wire _2605;
    wire _2606;
    wire _2607;
    wire [15:0] _5693;
    wire [15:0] _5684;
    wire [15:0] _5685;
    wire [15:0] _5686;
    wire [15:0] _5687;
    wire [15:0] _5688;
    wire [15:0] _5694;
    wire [15:0] _5696;
    wire [15:0] _340;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _1966;
    wire _1973;
    wire [2:0] _5713;
    wire [2:0] _5714;
    wire [2:0] _5732;
    wire [2:0] _5734;
    wire [2:0] _341;
    reg [2:0] g_run;
    wire _1911;
    wire [1:0] _343;
    wire _1906;
    wire _1907;
    wire _1912;
    wire _2823;
    wire _2824;
    wire _2827;
    wire _1900;
    wire _1901;
    reg _1897;
    wire _1898;
    wire _1890;
    wire _1889;
    wire _1888;
    wire _1887;
    wire _1886;
    wire _1885;
    wire _1884;
    wire _1883;
    wire [2:0] _345;
    reg _1891;
    reg _1894;
    wire _1899;
    wire _347;
    wire _1902;
    wire _1961;
    wire _1858;
    wire _1859;
    wire _1958;
    wire _1957;
    wire _1959;
    wire _1962;
    wire _1963;
    wire _1964;
    wire _1955;
    wire _1954;
    wire _1956;
    wire _1965;
    wire _2828;
    wire _2834;
    wire _5735;
    wire _5736;
    wire _5737;
    wire _5741;
    wire _5393;
    wire _5743;
    wire _5406;
    wire _5404;
    wire _5407;
    wire _5408;
    wire _5745;
    wire _348;
    reg _2397;
    wire _5747;
    wire _349;
    wire _1950;
    wire _351;
    wire _1951;
    wire _1952;
    wire _1953;
    wire _5268;
    wire _5267;
    wire _5269;
    wire _5270;
    wire _5272;
    wire [15:0] _5758;
    wire [15:0] _5760;
    wire [15:0] _352;
    reg [15:0] g_ph;
    wire _1854;
    wire _1784;
    wire _1783;
    wire _1782;
    wire _1781;
    wire _1780;
    wire _1779;
    wire _1778;
    wire _1777;
    reg _1785;
    reg _1788;
    wire _1789;
    wire _1808;
    wire _1809;
    wire _1857;
    wire [17:0] _1848;
    wire _1846;
    wire _1847;
    wire [18:0] _1849;
    wire [17:0] _1844;
    wire [14:0] _1835;
    wire [15:0] _1836;
    reg [15:0] _1839;
    wire [18:0] _1841;
    wire _1842;
    wire _1843;
    wire [18:0] _1845;
    wire _1850;
    wire _5761;
    wire _5762;
    wire _5767;
    wire _5769;
    wire _353;
    reg g_hoff;
    wire _1791;
    wire [16:0] _1807;
    wire [18:0] _1813;
    wire _1814;
    wire _1815;
    wire [18:0] _1817;
    wire [17:0] _1769;
    wire [18:0] _1762;
    wire [15:0] _355;
    wire [14:0] _1758;
    wire [18:0] _1760;
    wire [18:0] _1763;
    reg [18:0] _1766;
    wire _1767;
    wire _1768;
    wire [18:0] _1770;
    wire _1818;
    wire _1832;
    wire _898;
    wire _1755;
    wire _1754;
    wire _1756;
    wire _1833;
    wire _1851;
    wire _1853;
    wire _1879;
    wire _1750;
    wire _1751;
    wire _1748;
    wire _1752;
    wire _1745;
    reg _1742;
    wire _1735;
    wire _1734;
    wire _1733;
    wire _1732;
    wire _1731;
    wire _1730;
    wire _1729;
    wire _1728;
    wire [2:0] _357;
    reg _1736;
    reg _1739;
    wire _1743;
    wire _1744;
    wire _1746;
    wire _1753;
    wire _1882;
    wire _1903;
    wire [1:0] _359;
    wire _2565;
    wire _2566;
    wire _361;
    wire _2562;
    wire _363;
    wire _365;
    wire _2559;
    wire _2560;
    wire _2561;
    wire _2563;
    wire _2567;
    wire _2568;
    wire _2573;
    wire [1:0] _5779;
    wire [1:0] _5831;
    wire _1948;
    wire [1:0] _5833;
    wire _5602;
    wire [1:0] _5840;
    wire _2558;
    wire [1:0] _5847;
    wire _2555;
    wire _2556;
    wire [1:0] _5849;
    wire [1:0] _366;
    reg [1:0] g_mode;
    wire _1726;
    wire _1727;
    wire _1904;
    wire _1914;
    wire _1928;
    wire _1937;
    wire g_rx_push;
    reg g_push_r;
    wire _1991;
    wire _2655;
    wire _5453;
    wire _5454;
    wire _5851;
    wire _5854;
    wire _367;
    reg _2652;
    wire _2658;
    wire _2657;
    wire _2659;
    wire _2618;
    wire _2619;
    wire _2315;
    wire [2:0] _2309;
    wire _2304;
    wire g_tx_bit_0;
    wire _2305;
    wire _2306;
    wire _2307;
    wire [2:0] _2310;
    wire _2312;
    wire _2313;
    wire _2278;
    wire _2314;
    wire _2316;
    reg _2319;
    wire _2271;
    wire g_rx_push_0;
    reg g_push_r_0;
    wire _2320;
    wire _2620;
    wire _4869;
    wire _369;
    wire _4870;
    wire _370;
    wire _4268;
    wire _4270;
    wire _5855;
    wire [5:0] _5861;
    reg [5:0] _5864;
    wire [5:0] _371;
    wire f_tx_empty;
    wire _2813;
    wire _2814;
    wire _2816;
    wire [7:0] _5052;
    wire [6:0] _5871;
    wire [7:0] _5872;
    wire [6:0] _5869;
    wire [7:0] _5870;
    wire [7:0] _5873;
    wire [7:0] _5874;
    wire [7:0] _5875;
    wire [7:0] _5876;
    wire [7:0] _5877;
    wire [7:0] _5865;
    wire [7:0] _5866;
    wire [7:0] _5867;
    wire [7:0] _5868;
    wire [7:0] _5878;
    wire [7:0] _372;
    reg [7:0] g_byte_0;
    wire [7:0] _5053;
    wire _5054;
    wire [7:0] _5062;
    wire _374;
    wire [7:0] _5063;
    wire _5064;
    wire [2:0] _5886;
    wire [5:0] _376;
    wire [5:0] _2262;
    wire _2263;
    wire _2264;
    wire [9:0] _2258;
    wire _2260;
    wire _2261;
    wire _2265;
    wire _2266;
    wire [2:0] _5887;
    wire [2:0] _5888;
    wire [2:0] _5889;
    wire [2:0] _5890;
    wire [2:0] _5880;
    wire [2:0] _5881;
    wire [2:0] _5882;
    wire [2:0] _5883;
    wire [2:0] _5884;
    wire [2:0] _5891;
    wire [2:0] _5893;
    wire [2:0] _377;
    reg [2:0] g_bitpos_0;
    reg _5072;
    wire _379;
    wire [31:0] _381;
    wire [30:0] _5946;
    wire [31:0] _5948;
    wire _5939;
    wire _5940;
    wire [31:0] _5942;
    wire [30:0] _5936;
    wire [31:0] _5938;
    wire [31:0] _5943;
    wire [5:0] _383;
    wire [5:0] _5932;
    wire _5933;
    wire _5934;
    wire [9:0] _5927;
    wire _5929;
    wire _5930;
    wire _385;
    wire _5926;
    wire _5931;
    wire _5935;
    wire [31:0] _5944;
    wire _2243;
    wire _2257;
    wire [31:0] _5945;
    wire [5:0] _387;
    wire [5:0] _5903;
    wire [5:0] _5904;
    wire [5:0] _5905;
    wire [5:0] _5906;
    wire [5:0] _5897;
    wire [5:0] _5898;
    wire [5:0] _5899;
    wire [5:0] _5900;
    wire [5:0] _5901;
    wire [5:0] _5907;
    wire [5:0] _5908;
    wire [5:0] _5910;
    wire [5:0] _388;
    reg [5:0] g_left_0;
    wire _2300;
    wire _2301;
    wire _4778;
    wire _4777;
    wire _4779;
    wire _4780;
    wire [31:0] _5949;
    wire _2242;
    wire [31:0] _5950;
    wire [31:0] _5951;
    wire [31:0] _390;
    wire _5917;
    wire _5918;
    wire [31:0] _5920;
    wire [30:0] _5914;
    wire [31:0] _5916;
    wire [31:0] _5921;
    wire [30:0] _5911;
    wire [31:0] _5913;
    wire [31:0] _5922;
    wire [31:0] _5923;
    wire [31:0] _5924;
    wire [31:0] _5925;
    wire [31:0] _5952;
    wire [31:0] _5953;
    wire [31:0] _5955;
    wire [31:0] _391;
    reg [31:0] g_crc_0;
    wire _4784;
    wire _4785;
    wire _5073;
    wire _5074;
    wire _5956;
    wire _5957;
    wire _5959;
    wire _5961;
    wire _392;
    reg g_last_0;
    wire _2542;
    wire _2539;
    wire _2543;
    wire _5963;
    wire _5964;
    wire _5965;
    wire _5967;
    wire _393;
    reg g_prev_0;
    wire _2536;
    wire _5968;
    wire _5969;
    wire _394;
    reg _2532;
    wire _2528;
    wire _5971;
    wire _5973;
    wire _5975;
    wire _395;
    reg _2526;
    wire _2522;
    wire _2523;
    wire _2527;
    wire _2529;
    wire _2533;
    wire _2521;
    wire _2537;
    wire _2544;
    wire _2545;
    wire _2546;
    wire [15:0] _5986;
    wire [15:0] _5977;
    wire [15:0] _5978;
    wire [15:0] _5979;
    wire [15:0] _5980;
    wire [15:0] _5981;
    wire [15:0] _5987;
    wire [15:0] _5989;
    wire [15:0] _396;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _2295;
    wire _2302;
    wire [2:0] _6006;
    wire [2:0] _6007;
    wire [2:0] _6025;
    wire [2:0] _6027;
    wire [2:0] _397;
    reg [2:0] g_run_0;
    wire _2240;
    wire [1:0] _399;
    wire _2235;
    wire _2236;
    wire _2241;
    wire _2807;
    wire _2808;
    wire _2811;
    wire _2229;
    wire _2230;
    reg _2226;
    wire _2227;
    wire _2219;
    wire _2218;
    wire _2217;
    wire _2216;
    wire _2215;
    wire _2214;
    wire _2213;
    wire _2212;
    wire [2:0] _401;
    reg _2220;
    reg _2223;
    wire _2228;
    wire _403;
    wire _2231;
    wire _2290;
    wire _2187;
    wire _2188;
    wire _2287;
    wire _2286;
    wire _2288;
    wire _2291;
    wire _2292;
    wire _2293;
    wire _2284;
    wire _2283;
    wire _2285;
    wire _2294;
    wire _2812;
    wire _2818;
    wire _6028;
    wire _6029;
    wire _6030;
    wire _6034;
    wire _6036;
    wire _6038;
    wire _404;
    reg _2371;
    wire _6040;
    wire _405;
    wire _2279;
    wire _2280;
    wire _2281;
    wire _2282;
    wire _5102;
    wire _5101;
    wire _5103;
    wire _5104;
    wire _5106;
    wire [15:0] _6051;
    wire [15:0] _6053;
    wire [15:0] _406;
    reg [15:0] g_ph_0;
    wire _2183;
    wire _2113;
    wire _2112;
    wire _2111;
    wire _2110;
    wire _2109;
    wire _2108;
    wire _2107;
    wire [7:0] _408;
    reg [7:0] _1776;
    wire _2106;
    reg _2114;
    reg _2117;
    wire _2118;
    wire _2137;
    wire _2138;
    wire _2186;
    wire [17:0] _2177;
    wire _2175;
    wire _2176;
    wire [18:0] _2178;
    wire [17:0] _2173;
    wire [14:0] _2164;
    wire [15:0] _2165;
    reg [15:0] _2168;
    wire gnd;
    wire [18:0] _2170;
    wire _2171;
    wire _2172;
    wire [18:0] _2174;
    wire _2179;
    wire _6054;
    wire _6055;
    wire _6060;
    wire _6062;
    wire _409;
    reg g_hoff_0;
    wire _2120;
    wire [16:0] _2136;
    wire [18:0] _2142;
    wire _2143;
    wire _2144;
    wire [18:0] _2146;
    wire [17:0] _2101;
    wire [18:0] _2094;
    wire [15:0] _411;
    wire [14:0] _2090;
    wire [18:0] _2092;
    wire [18:0] _2095;
    reg [18:0] _2098;
    wire _2099;
    wire _2100;
    wire [18:0] _2102;
    wire _2147;
    wire _2161;
    wire _884;
    wire _2087;
    wire _2086;
    wire _2088;
    wire _2162;
    wire _2180;
    wire _2182;
    wire _2208;
    wire [1:0] _413;
    wire _2082;
    wire _2083;
    wire _2084;
    wire _2077;
    reg _2074;
    wire _2067;
    wire _2066;
    wire _2065;
    wire _2064;
    wire _2063;
    wire _2062;
    wire _2061;
    wire _2060;
    wire [2:0] _415;
    reg _2068;
    reg _2071;
    wire _2075;
    wire _2076;
    wire _2078;
    wire _2085;
    wire _2211;
    wire _417;
    wire _2232;
    wire _2058;
    wire _2059;
    wire _2233;
    wire [1:0] _6124;
    wire _2277;
    wire [1:0] _6126;
    wire _5895;
    wire [1:0] _6133;
    wire _2497;
    wire [1:0] _6140;
    wire _2494;
    wire _2495;
    wire [1:0] _6142;
    wire [1:0] _418;
    reg [1:0] g_mode_0;
    wire _2080;
    wire _2367;
    wire _5201;
    wire _6148;
    wire _5197;
    wire [2:0] _3855;
    wire [2:0] _3854;
    wire [2:0] _3853;
    wire [2:0] _3852;
    reg [2:0] f_w_tx_pin;
    wire _3848;
    wire _3847;
    wire _3846;
    wire _3845;
    reg _3849;
    wire _6143;
    wire _6144;
    wire [2:0] _6146;
    wire [2:0] _419;
    wire _5195;
    wire _5198;
    wire _5199;
    wire _6150;
    wire _420;
    reg _2365;
    wire _422;
    wire _2361;
    wire _424;
    wire _2362;
    wire _2366;
    wire _2368;
    wire _2373;
    wire _2378;
    wire f_pkt_tx_req0;
    wire _2382;
    wire f_pkt_g0;
    wire _6151;
    wire _6153;
    wire _6155;
    wire _426;
    wire f_spec_we;
    wire _6157;
    wire _427;
    reg _2000;
    wire _2359;
    wire _1638;
    wire _429;
    wire _1637;
    wire f_store_we;
    wire [2:0] _6161;
    wire [2:0] _6162;
    wire [2:0] _6164;
    wire [2:0] _6165;
    wire [2:0] _430;
    reg [2:0] f_pf_n;
    wire _2023;
    wire _2024;
    wire _2019;
    wire _2025;
    wire f_fetch_rd;
    wire _2027;
    wire _2028;
    wire _2358;
    wire _2360;
    wire _2425;
    wire _2428;
    wire _2430;
    wire _2431;
    wire _2432;
    wire _2433;
    wire _2436;
    wire _6159;
    wire _6167;
    wire _6168;
    wire _431;
    reg f_pf_infl;
    wire _6172;
    wire [127:0] _6173;
    wire [127:0] _432;
    reg [127:0] f_shadow0;
    wire [63:0] _2797;
    wire [2:0] _4933;
    wire [2:0] _4932;
    wire [2:0] _4934;
    wire [2:0] _4930;
    wire [2:0] _4929;
    wire [2:0] _4928;
    wire [2:0] _4927;
    reg [2:0] _4931;
    wire [2:0] f_a_rst;
    wire _6174;
    wire _6175;
    wire [15:0] _6185;
    wire [15:0] _6187;
    wire [15:0] _433;
    reg [15:0] _530;
    wire [1:0] _1024;
    reg [15:0] _1025;
    wire _1027;
    wire _1118;
    wire [1:0] _513;
    wire [3:0] _514;
    wire [7:0] _515;
    wire [111:0] _992;
    wire [7:0] f_chgmask3;
    wire [111:0] _986;
    wire [7:0] f_chgmask2;
    wire [7:0] f_chgmask0;
    reg [7:0] _6193;
    wire [7:0] _6194;
    wire [7:0] _6195;
    wire [7:0] f_watch;
    wire [7:0] _6190;
    wire [7:0] _6191;
    wire [7:0] _6196;
    wire _435;
    wire _6188;
    wire [7:0] _6197;
    reg [7:0] _6200;
    wire [7:0] f_kept;
    wire [7:0] _516;
    reg [7:0] _510;
    wire [7:0] f_chg_now;
    wire _6202;
    wire [7:0] _6204;
    wire _6201;
    wire [7:0] _6205;
    wire [7:0] _6207;
    wire [7:0] _437;
    reg [7:0] f_changed;
    wire [7:0] _512;
    wire [7:0] f_changed_all;
    wire [7:0] _1018;
    wire _1020;
    wire _1021;
    wire [7:0] f_chgmask1;
    wire _1017;
    wire _1022;
    wire [7:0] _1011;
    wire [7:0] _1009;
    wire [7:0] _439;
    reg [7:0] _491;
    reg [7:0] _494;
    wire [7:0] _1010;
    wire [7:0] _1012;
    wire _1014;
    wire [111:0] _980;
    wire f_valid1;
    wire _1015;
    wire _1023;
    wire _1119;
    wire _1129;
    wire _1168;
    wire _1169;
    wire _1173;
    wire f_fire1;
    wire [1:0] _1345;
    wire [1:0] f_winner;
    reg [5:0] _6217;
    wire _6218;
    wire _6219;
    wire [5:0] _6220;
    wire [5:0] _441;
    wire [5:0] _6211;
    wire [5:0] _442;
    reg [5:0] _6210;
    wire [1:0] f_policy;
    wire _6214;
    wire [5:0] _6215;
    wire [5:0] _6216;
    wire [5:0] _6221;
    wire _6212;
    wire [5:0] _6222;
    wire [5:0] _6223;
    wire [5:0] _443;
    reg [5:0] _1567;
    wire [5:0] _4099;
    wire _4100;
    wire _4101;
    wire _4102;
    wire _4107;
    wire _4112;
    wire _4117;
    wire _4098;
    wire _4118;
    wire _4145;
    wire _6225;
    wire _5036;
    wire _5037;
    wire _5035;
    wire _5038;
    wire _6227;
    wire _444;
    reg f_pf_on;
    wire vdd;
    wire _446;
    wire _448;
    wire _6228;
    wire _6229;
    wire _449;
    reg _2006;
    wire _451;
    wire _2007;
    wire _2002;
    wire _2003;
    wire _2008;
    wire _2012;
    wire _2017;
    wire _2703;
    wire _2693;
    wire _2694;
    wire f_entry_now;
    wire f_act_en;
    wire _6231;
    wire [15:0] _6241;
    wire [15:0] _6243;
    wire [15:0] _452;
    reg [15:0] f_clk0;
    wire [1:0] _2978;
    reg [15:0] _2979;
    wire [15:0] _2977;
    wire _2980;
    wire [63:0] _585;
    wire _2975;
    wire _2973;
    wire _2974;
    wire _2976;
    wire _2981;
    wire _2986;
    wire _2994;
    wire f_viol_now;
    wire [2:0] _6249;
    wire [2:0] _6252;
    wire _6245;
    wire [2:0] _6253;
    wire _6244;
    wire [2:0] _6258;
    wire [2:0] _6260;
    wire [2:0] _453;
    reg [2:0] f_beat_r;
    wire _545;
    wire f_in_fetch;
    wire _546;
    wire [127:0] _6265;
    wire _6261;
    wire [127:0] _6266;
    wire [127:0] _454;
    reg [127:0] _476;
    wire [511:0] f_rec;
    wire [111:0] _487;
    wire f_valid0;
    wire _501;
    wire _523;
    wire _835;
    wire _918;
    wire _965;
    wire f_in_eval;
    wire _966;
    wire _975;
    wire f_fire0;
    wire _1444;
    wire _1445;
    wire _1559;
    wire [1:0] _6285;
    wire _6270;
    wire [1:0] _6272;
    wire _6268;
    wire [1:0] _6286;
    wire _6267;
    wire [1:0] _6289;
    wire _456;
    wire [1:0] _6291;
    wire [1:0] _6293;
    wire [1:0] _457;
    reg [1:0] _471;
    wire _1617;
    wire _459;
    wire _3968;
    wire _3970;
    wire _6295;
    wire _6305;
    wire _460;
    reg f_sweeping;
    wire _6318;
    wire _461;
    reg f_image_valid;
    wire _463;
    wire _2921;
    wire _2922;
    wire [7:0] _6353;
    wire [7:0] _464;
    reg [7:0] f_pout;
    wire _3893;
    wire [23:0] _466;
    wire [2:0] _3889;
    reg _3900;
    wire [7:0] _3964;
    wire [7:0] _6355;
    assign _1610 = _94[11:0];
    assign _1607 = _1600 < _1597;
    assign _1608 = _1582 & _1607;
    assign _1609 = _1608 ? _1597 : _1600;
    assign _1611 = _1609 < _1610;
    assign _1612 = _1611 ? _1610 : _1609;
    assign _1613 = _1593 ? _1609 : _1612;
    assign _1599 = 12'b000000000000;
    assign _1437 = 12'b111111111111;
    assign _1434 = _1432[11:0];
    assign _1431 = 13'b0000000000000;
    assign _1428 = 10'b0000000000;
    assign _1429 = { _1428,
                     _1425 };
    assign _1430 = _1421 - _1429;
    assign _1424 = 3'b000;
    always @* begin
        case (f_winner)
        0:
            _1404 = f_adjage0;
        1:
            _1404 = f_adjage1;
        2:
            _1404 = f_adjage2;
        default:
            _1404 = f_adjage3;
        endcase
    end
    assign _1 = _1404;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _1425 <= _1424;
        else
            _1425 <= _1;
    end
    assign _1426 = { _1428,
                     _1425 };
    assign _1411 = 13'b1111111111111;
    assign _1410 = _1408[12:0];
    assign _1405 = 16'b0001111111111111;
    assign _1409 = _1405 < _1408;
    assign _1412 = _1409 ? _1411 : _1410;
    assign _2 = _1412;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _1421 <= _1431;
        else
            _1421 <= _2;
    end
    assign _1427 = _1421 < _1426;
    assign _1432 = _1427 ? _1431 : _1430;
    assign _1418 = 13'b0111111111111;
    assign _1433 = _1418 < _1432;
    assign _1436 = _1433 ? _1437 : _1434;
    assign _1416 = 1'b0;
    assign _1413 = 16'b1111111111111111;
    assign _1414 = _1408 == _1413;
    assign _3 = _1414;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _1417 <= _1416;
        else
            _1417 <= _3;
    end
    assign _1438 = _1417 ? _1437 : _1436;
    assign _4 = _1438;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _1600 <= _1599;
        else
            _1600 <= _4;
    end
    assign _1441 = _1408[11:0];
    always @* begin
        case (f_winner)
        0:
            _1407 = _524;
        1:
            _1407 = _1024;
        2:
            _1407 = _1190;
        default:
            _1407 = _1406;
        endcase
    end
    always @* begin
        case (_1407)
        0:
            _1408 = f_clk0;
        1:
            _1408 = _530;
        2:
            _1408 = _533;
        default:
            _1408 = _533;
        endcase
    end
    assign _1439 = 16'b0000111111111111;
    assign _1440 = _1439 < _1408;
    assign _1443 = _1440 ? _1437 : _1441;
    assign _5 = _1443;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _1597 <= _1599;
        else
            _1597 <= _5;
    end
    assign _1601 = _1597 < _1600;
    assign _1602 = _1582 & _1601;
    assign _1603 = _1602 ? _1597 : _1600;
    assign _1594 = _94[23:12];
    assign _1604 = _1594 < _1603;
    assign _1605 = _1604 ? _1594 : _1603;
    assign _1592 = 8'b00000000;
    assign _1593 = _1577 == _1592;
    assign _1606 = _1593 ? _1603 : _1605;
    assign _1590 = 8'b11111111;
    assign _1589 = _1587[7:0];
    assign _1584 = 2'b10;
    assign _1583 = 2'b01;
    assign _1572 = _1568 == _1571;
    assign _1564 = _1560 & _1563;
    assign _1573 = _1564 & _1572;
    assign _6 = _1573;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _1582 <= _1416;
        else
            _1582 <= _6;
    end
    assign _1585 = _1582 ? _1584 : _1583;
    assign _1579 = 7'b0000000;
    assign _1586 = { _1579,
                     _1585 };
    assign _1577 = _94[31:24];
    assign _1578 = { gnd,
                     _1577 };
    assign _1587 = _1578 + _1586;
    assign _1588 = _1587[8:8];
    assign _1591 = _1588 ? _1590 : _1589;
    assign _1614 = { _1591,
                     _1606,
                     _1613 };
    assign _8 = host_cov_wdata;
    assign _1615 = _1576 ? _1614 : _8;
    assign _1628 = _1576 | f_host_cov_we;
    assign _1626 = ~ f_sweeping;
    assign _1621 = ~ _1563;
    assign _1619 = ~ _1576;
    assign _1618 = _63 & _1617;
    assign _1620 = _1618 & _1619;
    assign _1622 = _1620 & _1621;
    assign f_host_cov_we = _1622 & _1626;
    assign _1630 = ~ f_host_cov_we;
    assign _1629 = ~ _1576;
    assign _1631 = _1629 & _1630;
    assign _12 = _1571;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _1635 <= _1592;
        else
            _1635 <= _12;
    end
    assign _14 = host_cov_addr;
    assign _1632 = _1563 ? _1571 : _14;
    assign _1636 = _1576 ? _1635 : _1632;
    assign _1699 = 4'b0000;
    assign _1698 = _1652[3:0];
    assign _1700 = _1698 == _1699;
    assign _1696 = 4'b0001;
    assign _1695 = _1652[3:0];
    assign _1697 = _1695 == _1696;
    assign _1693 = 4'b0010;
    assign _1692 = _1652[3:0];
    assign _1694 = _1692 == _1693;
    assign _1690 = 4'b0011;
    assign _1689 = _1652[3:0];
    assign _1691 = _1689 == _1690;
    assign _1687 = 4'b0100;
    assign _1686 = _1652[3:0];
    assign _1688 = _1686 == _1687;
    assign _1684 = 4'b0101;
    assign _1683 = _1652[3:0];
    assign _1685 = _1683 == _1684;
    assign _1681 = 4'b0110;
    assign _1680 = _1652[3:0];
    assign _1682 = _1680 == _1681;
    assign _1678 = 4'b0111;
    assign _1677 = _1652[3:0];
    assign _1679 = _1677 == _1678;
    assign _1675 = 4'b1000;
    assign _1674 = _1652[3:0];
    assign _1676 = _1674 == _1675;
    assign _1672 = 4'b1001;
    assign _1671 = _1652[3:0];
    assign _1673 = _1671 == _1672;
    assign _1669 = 4'b1010;
    assign _1668 = _1652[3:0];
    assign _1670 = _1668 == _1669;
    assign _1666 = 4'b1011;
    assign _1665 = _1652[3:0];
    assign _1667 = _1665 == _1666;
    assign _1663 = 4'b1100;
    assign _1662 = _1652[3:0];
    assign _1664 = _1662 == _1663;
    assign _1660 = 4'b1101;
    assign _1659 = _1652[3:0];
    assign _1661 = _1659 == _1660;
    assign _1657 = 4'b1110;
    assign _1656 = _1652[3:0];
    assign _1658 = _1656 == _1657;
    assign _1654 = 4'b1111;
    assign _1653 = _1652[3:0];
    assign _1655 = _1653 == _1654;
    assign _1701 = { _1655,
                     _1658,
                     _1661,
                     _1664,
                     _1667,
                     _1670,
                     _1673,
                     _1676,
                     _1679,
                     _1682,
                     _1685,
                     _1688,
                     _1691,
                     _1694,
                     _1697,
                     _1700 };
    assign _1703 = f_store_we ? _1413 : _1701;
    assign _18 = host_rec_wdata;
    assign _20 = host_pkt_wdata;
    assign _1721 = _1717 ? _20 : _1720;
    assign _21 = _1721;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _1720 <= _1592;
        else
            _1720 <= _21;
    end
    assign f_pkt_pd1 = g_byte;
    assign _2053 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _23 = _2053;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            f_pkt_wd1 <= _1592;
        else
            f_pkt_wd1 <= _23;
    end
    assign f_pkt_pd0 = g_byte_0;
    assign _2349 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _25 = _2349;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            f_pkt_wd0 <= _1592;
        else
            f_pkt_wd0 <= _25;
    end
    always @* begin
        case (_1642)
        0:
            _2350 = f_pkt_wd0;
        1:
            _2350 = f_pkt_wd1;
        2:
            _2350 = _1720;
        default:
            _2350 = _1720;
        endcase
    end
    assign _2351 = { _2350,
                     _2350 };
    assign _2352 = { _2351,
                     _2351 };
    assign _2353 = { _2352,
                     _2352 };
    assign _2354 = { _2353,
                     _2353 };
    assign _2355 = f_store_we ? _18 : _2354;
    assign _2356 = f_store_we | f_rmw_go;
    assign _2410 = f_pkt_g0 | f_pkt_g1;
    assign _2421 = _2410 | f_pkt_gh;
    assign _2357 = f_fetch_rd | f_sweeping;
    assign _2422 = _2357 | _2421;
    assign _2437 = _2422 | _2436;
    assign _2456 = f_pf_n[1:0];
    assign _2455 = f_beat_r[1:0];
    assign _2457 = _2017 ? _2456 : _2455;
    assign f_beat = { gnd,
                      _2457 };
    assign _2459 = f_beat[1:0];
    assign _2460 = { _1567,
                     _2459 };
    assign _2453 = f_sw_cnt[11:4];
    assign _30 = host_rec_waddr;
    assign _2446 = f_pf_n[1:0];
    assign _2447 = { f_pf_loc,
                     _2446 };
    assign _2445 = _2444[11:4];
    assign _2448 = _2436 ? _2447 : _2445;
    assign _2449 = f_store_we ? _30 : _2448;
    assign _2454 = f_sweeping ? _2453 : _2449;
    assign _2461 = f_fetch_rd ? _2460 : _2454;
    assign _2465 = { _2038,
                     _2334 };
    assign _2492 = _2468 ? _2491 : _2471;
    assign _36 = _2492;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _2471 <= _1592;
        else
            _2471 <= _36;
    end
    assign _2547 = 3'b001;
    assign _2548 = _2546 ? _2547 : _2519;
    assign _2517 = 3'b100;
    assign _2516 = 3'b010;
    assign _2518 = f_lane0_out ? _2517 : _2516;
    assign _2519 = _2512 ? _2518 : _2515;
    assign _2549 = _2233 ? _2548 : _2519;
    assign _2551 = _2497 ? _1424 : _2549;
    assign _2553 = _2495 ? _1424 : _2551;
    assign _39 = _2553;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _2515 <= _1424;
        else
            _2515 <= _39;
    end
    assign _2616 = { _884,
                     _887,
                     _890,
                     _893,
                     gnd,
                     _2515 };
    assign _2609 = _2607 ? _2547 : _2580;
    assign _2579 = f_lane1_out ? _2517 : _2516;
    assign _2580 = _2573 ? _2579 : _2576;
    assign _2610 = _1904 ? _2609 : _2580;
    assign _2612 = _2558 ? _1424 : _2610;
    assign _2614 = _2556 ? _1424 : _2612;
    assign _40 = _2614;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _2576 <= _1424;
        else
            _2576 <= _40;
    end
    assign _2615 = { _898,
                     _901,
                     _908,
                     _915,
                     gnd,
                     _2576 };
    assign _2617 = { _2615,
                     _2616 };
    assign _2645 = 8'b00000001;
    assign _2646 = _2640 + _2645;
    assign _2642 = _2640 == _1590;
    assign _2643 = ~ _2642;
    assign _2634 = ~ g_rx_push_0;
    assign _2631 = _2310 == _1424;
    assign _2632 = ~ _2631;
    assign _2628 = _2058 | _884;
    assign _2625 = ~ _2277;
    assign _2626 = _2495 & _2625;
    assign _2627 = _2626 & _422;
    assign _2629 = _2627 & _2628;
    assign _2633 = _2629 & _2632;
    assign _2635 = _2633 & _2634;
    assign _2624 = _2620 & _2623;
    assign _2636 = _2624 | _2635;
    assign _2637 = _2636 | _77;
    assign _2644 = _2637 & _2643;
    assign _2647 = _2644 ? _2646 : _2640;
    assign _2649 = _47 ? _1592 : _2647;
    assign _42 = _2649;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _2640 <= _1592;
        else
            _2640 <= _42;
    end
    assign _2685 = _2679 + _2645;
    assign _2681 = _2679 == _1590;
    assign _2682 = ~ _2681;
    assign _2673 = ~ g_rx_push;
    assign _2670 = _1981 == _1424;
    assign _2671 = ~ _2670;
    assign _2667 = _1726 | _898;
    assign _2664 = ~ _1948;
    assign _2665 = _2556 & _2664;
    assign _2666 = _2665 & _365;
    assign _2668 = _2666 & _2667;
    assign _2672 = _2668 & _2671;
    assign _2674 = _2672 & _2673;
    assign _2623 = _369 ? _2622 : _862;
    assign _2662 = _2659 & _2623;
    assign _2663 = _2661 | _2662;
    assign _2675 = _2663 | _2674;
    assign _2676 = _2675 | _76;
    assign _2683 = _2676 & _2682;
    assign _2686 = _2683 ? _2685 : _2679;
    assign _2688 = _47 ? _1592 : _2686;
    assign _43 = _2688;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _2679 <= _1592;
        else
            _2679 <= _43;
    end
    assign _2755 = _2749 + _2645;
    assign _2751 = _2749 == _1590;
    assign _2752 = ~ _2751;
    assign _2745 = _2742 & _862;
    assign _2746 = _2744 | _2745;
    assign _2753 = _2746 & _2752;
    assign _2756 = _2753 ? _2755 : _2749;
    assign _2758 = _47 ? _1592 : _2756;
    assign _44 = _2758;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _2749 <= _1592;
        else
            _2749 <= _44;
    end
    assign _2770 = _2764 + _2645;
    assign _2766 = _2764 == _1590;
    assign _2767 = ~ _2766;
    assign _2768 = _2761 & _2767;
    assign _2771 = _2768 ? _2770 : _2764;
    assign _2773 = _47 ? _1592 : _2771;
    assign _45 = _2773;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _2764 <= _1592;
        else
            _2764 <= _45;
    end
    assign _2786 = _2780 + _2645;
    assign _2782 = _2780 == _1590;
    assign _2783 = ~ _2782;
    assign _2784 = _2777 & _2783;
    assign _2787 = _2784 ? _2786 : _2780;
    assign _47 = host_drop_clear;
    assign _2789 = _47 ? _1592 : _2787;
    assign _48 = _2789;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _2780 <= _1592;
        else
            _2780 <= _48;
    end
    assign _2790 = { _2780,
                     _2764,
                     _2749,
                     _2679,
                     _2640 };
    assign _2844 = 1'b1;
    assign _2806 = f_act_en & _2805;
    assign _2840 = _2806 & _2839;
    assign _2845 = _2840 ? _2844 : _2843;
    assign _2847 = _65 ? _1416 : _2845;
    assign _50 = _2847;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _2843 <= _1416;
        else
            _2843 <= _50;
    end
    assign _2851 = { _2393,
                     _2367 };
    assign _2912 = _2908 ? _2900 : _2911;
    assign _2914 = _65 ? _1424 : _2912;
    assign _55 = _2914;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _2911 <= _1424;
        else
            _2911 <= _55;
    end
    assign _2907 = ~ _2906;
    assign _2897 = _2854 ? _2547 : _2516;
    assign _2893 = 3'b011;
    assign _2894 = _2867 ? _2893 : _2517;
    assign _2898 = _2862 ? _2897 : _2894;
    assign _2889 = 3'b101;
    assign _2888 = 3'b110;
    assign _2890 = _2881 ? _2889 : _2888;
    assign _2887 = 3'b111;
    assign _2891 = _2883 ? _2890 : _2887;
    assign _2899 = _2877 ? _2898 : _2891;
    assign _2882 = _239 & _369;
    assign _2878 = _429 | _63;
    assign _2879 = _2878 | _61;
    assign _2880 = _2879 | _273;
    assign _2881 = f_sweeping & _2880;
    assign _2883 = _2881 | _2882;
    assign _2884 = _2883 | _1713;
    assign _2873 = f_image_valid & _2872;
    assign _2874 = ~ _2873;
    assign _2875 = _463 & _2874;
    assign _2865 = _58[1:1];
    assign _2866 = _2865 & _2393;
    assign _58 = host_lane_we;
    assign _2863 = _58[0:0];
    assign _2864 = _2863 & _2367;
    assign _2867 = _2864 | _2866;
    assign _2876 = _2867 | _2875;
    assign _59 = _1563;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _1576 <= _1416;
        else
            _1576 <= _59;
    end
    assign _2859 = _1563 | _1576;
    assign _2858 = _63 & _1617;
    assign _2860 = _2858 & _2859;
    assign _2856 = ~ _1617;
    assign _61 = host_cov_re;
    assign _63 = host_cov_we;
    assign _2855 = _63 | _61;
    assign _2857 = _2855 & _2856;
    assign _2861 = _2857 | _2860;
    assign _2853 = ~ _1617;
    assign _2852 = _429 | _426;
    assign _2854 = _2852 & _2853;
    assign _2862 = _2854 | _2861;
    assign _2877 = _2862 | _2876;
    assign _2885 = _2877 | _2884;
    assign _2900 = _2885 ? _2899 : _1424;
    assign _2902 = _2900 == _1424;
    assign _2903 = ~ _2902;
    assign _2908 = _2903 & _2907;
    assign _2916 = _2908 ? _2844 : _2906;
    assign _65 = host_err_clear;
    assign _2918 = _65 ? _1416 : _2916;
    assign _66 = _2918;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _2906 <= _1416;
        else
            _2906 <= _66;
    end
    assign _68 = _1568;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _1571 <= _1592;
        else
            _1571 <= _68;
    end
    assign _1568 = { _1567,
                     f_winner };
    assign _2775 = _1568 == _1571;
    assign _2776 = ~ _2775;
    assign _2919 = ~ _1563;
    assign _2920 = _1560 & _2919;
    assign _69 = _2920;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _1563 <= _1416;
        else
            _1563 <= _69;
    end
    assign _71 = host_cover_en;
    assign _1560 = _1559 & _71;
    assign _2774 = _1560 & _1563;
    assign _2777 = _2774 & _2776;
    assign _2927 = _2777 ? _2844 : _2925;
    assign _2929 = _2922 ? _1416 : _2927;
    assign _72 = _2929;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _2925 <= _1416;
        else
            _2925 <= _72;
    end
    assign _2761 = _306 & _2760;
    assign _2934 = _2761 ? _2844 : _2932;
    assign _2936 = _2922 ? _1416 : _2934;
    assign _74 = _2936;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _2932 <= _1416;
        else
            _2932 <= _74;
    end
    assign _2937 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _2937;
    assign _76 = f_pkt_drop1;
    assign _2939 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _2939;
    assign _77 = f_pkt_drop0;
    assign _2946 = _77 | _76;
    assign _2944 = _370 & _2622;
    assign _2743 = ~ _2742;
    assign _2736 = f_eng_wait & f_eng_push;
    assign _2744 = _2736 & _2743;
    assign _2660 = ~ _2659;
    assign _2656 = _2652 & _2655;
    assign _2661 = _2656 & _2660;
    assign _2941 = _2661 | _2744;
    assign _78 = _2941;
    assign _2942 = f_rx_push & _862;
    assign _2943 = _2942 | _78;
    assign _2945 = _2943 | _2944;
    assign _2947 = _2945 | _2946;
    assign _2952 = _2947 ? _2844 : _2950;
    assign _2954 = _2922 ? _1416 : _2952;
    assign _79 = _2954;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _2950 <= _1416;
        else
            _2950 <= _79;
    end
    assign _2959 = _2797[61:61];
    assign _2958 = _585[61:61];
    assign _2960 = _2017 ? _2959 : _2958;
    assign _2961 = f_entry_now & _2960;
    assign _2966 = _2961 ? _2844 : _2964;
    assign _83 = host_irq_ack;
    assign _2968 = _83 ? _1416 : _2966;
    assign _2970 = _2922 ? _1416 : _2968;
    assign _84 = _2970;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _2964 <= _1416;
        else
            _2964 <= _84;
    end
    assign _2999 = f_policy == _2998;
    assign _3001 = _2999 ? _2844 : _2957;
    assign _2997 = f_policy == _3801;
    assign _3003 = _2997 ? _2844 : _3001;
    assign _3004 = f_viol_now ? _3003 : _2957;
    assign _3005 = _1559 ? _2957 : _3004;
    assign _2972 = _471 == _1584;
    assign _3006 = _2972 ? _3005 : _2957;
    assign _3008 = _2922 ? _1416 : _3006;
    assign _85 = _3008;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _2957 <= _1416;
        else
            _2957 <= _85;
    end
    assign _3023 = ~ _3022;
    assign _87 = host_tx_wm;
    assign _3016 = { gnd,
                     _87 };
    assign _3017 = _3016 < _371;
    assign _3018 = ~ _3017;
    assign _89 = host_tx_wm_en;
    assign _3019 = _89 & _3018;
    assign _3011 = 5'b00001;
    assign _3009 = 5'b00000;
    assign _91 = host_rx_wm;
    assign _3010 = _91 == _3009;
    assign _3012 = _3010 ? _3011 : _91;
    assign _3013 = { gnd,
                     _3012 };
    assign _3014 = f_rx_rc < _3013;
    assign _3015 = ~ _3014;
    assign _3020 = _3015 | _3019;
    assign _3024 = _3020 | _3023;
    assign _3025 = _3024 | _2957;
    assign _3026 = _3025 | _2964;
    assign _94 = ram_cov_rdata;
    assign _3029 = 32'b00000000000000000000000000000000;
    assign _3027 = ~ f_sweeping;
    assign _3028 = _1617 & _3027;
    assign _3030 = _3028 ? _94 : _3029;
    assign _3578 = _3035 == _2887;
    assign _3579 = _3032 & _3578;
    assign _3576 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _3580 <= _3576;
        else
            if (_3579)
                _3580 <= _115;
    end
    assign _3572 = _3035 == _2888;
    assign _3573 = _3032 & _3572;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _3574 <= _3576;
        else
            if (_3573)
                _3574 <= _115;
    end
    assign _3566 = _3035 == _2889;
    assign _3567 = _3032 & _3566;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _3568 <= _3576;
        else
            if (_3567)
                _3568 <= _115;
    end
    assign _3560 = _3035 == _2517;
    assign _3561 = _3032 & _3560;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _3562 <= _3576;
        else
            if (_3561)
                _3562 <= _115;
    end
    assign _3554 = _3035 == _2893;
    assign _3555 = _3032 & _3554;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _3556 <= _3576;
        else
            if (_3555)
                _3556 <= _115;
    end
    assign _3548 = _3035 == _2516;
    assign _3549 = _3032 & _3548;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _3550 <= _3576;
        else
            if (_3549)
                _3550 <= _115;
    end
    assign _3542 = _3035 == _2547;
    assign _3543 = _3032 & _3542;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _3544 <= _3576;
        else
            if (_3543)
                _3544 <= _115;
    end
    assign _3037 = _3035 + _2547;
    assign _3038 = _3032 ? _3037 : _3035;
    assign _97 = _3038;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _3035 <= _1424;
        else
            _3035 <= _97;
    end
    assign _3536 = _3035 == _1424;
    assign _3537 = _3032 & _3536;
    assign _3506 = _3396 - _3501;
    assign _3046 = 29'b00000000000000000000000000000;
    assign _3048 = 29'b00000000000000000000000000001;
    assign _3049 = ts_hi_m1_n - _3048;
    assign _3042 = ts_reg[2:0];
    assign _3044 = _3042 == _2887;
    assign _3050 = _3044 ? _3049 : ts_hi_m1_n;
    assign _98 = _3050;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            ts_hi_m1_n <= _3046;
        else
            ts_hi_m1_n <= _98;
    end
    assign ts_hi_m1 = ~ ts_hi_m1_n;
    assign _3503 = ts_reg[31:3];
    assign _3068 = _3055 + _2547;
    assign _3064 = _3055 == _2887;
    assign _3065 = ~ _3064;
    assign _3062 = _969[0:0];
    assign _3066 = _3062 & _3065;
    assign _3069 = _3066 ? _3068 : _3055;
    assign _3059 = _969[0:0];
    assign _3060 = ~ _3059;
    assign _3057 = f_changed[0:0];
    assign _3056 = f_chg_now[0:0];
    assign _3058 = _3056 & _3057;
    assign _3061 = _3058 & _3060;
    assign _3071 = _3061 ? _2547 : _3069;
    assign _3052 = _471 == _1583;
    assign _3072 = _3052 ? _3071 : _3055;
    assign _99 = _3072;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _3055 <= _1424;
        else
            _3055 <= _99;
    end
    assign _3494 = _969[0:0];
    assign _3496 = _3494 ? _3055 : _1424;
    assign _3089 = _3076 + _2547;
    assign _3085 = _3076 == _2887;
    assign _3086 = ~ _3085;
    assign _3083 = _969[1:1];
    assign _3087 = _3083 & _3086;
    assign _3090 = _3087 ? _3089 : _3076;
    assign _3080 = _969[1:1];
    assign _3081 = ~ _3080;
    assign _3078 = f_changed[1:1];
    assign _3077 = f_chg_now[1:1];
    assign _3079 = _3077 & _3078;
    assign _3082 = _3079 & _3081;
    assign _3092 = _3082 ? _2547 : _3090;
    assign _3073 = _471 == _1583;
    assign _3093 = _3073 ? _3092 : _3076;
    assign _100 = _3093;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _3076 <= _1424;
        else
            _3076 <= _100;
    end
    assign _3491 = _969[1:1];
    assign _3493 = _3491 ? _3076 : _1424;
    assign _3497 = _3453 ? _3496 : _3493;
    assign _3110 = _3097 + _2547;
    assign _3106 = _3097 == _2887;
    assign _3107 = ~ _3106;
    assign _3104 = _969[2:2];
    assign _3108 = _3104 & _3107;
    assign _3111 = _3108 ? _3110 : _3097;
    assign _3101 = _969[2:2];
    assign _3102 = ~ _3101;
    assign _3099 = f_changed[2:2];
    assign _3098 = f_chg_now[2:2];
    assign _3100 = _3098 & _3099;
    assign _3103 = _3100 & _3102;
    assign _3113 = _3103 ? _2547 : _3111;
    assign _3094 = _471 == _1583;
    assign _3114 = _3094 ? _3113 : _3097;
    assign _101 = _3114;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _3097 <= _1424;
        else
            _3097 <= _101;
    end
    assign _3487 = _969[2:2];
    assign _3489 = _3487 ? _3097 : _1424;
    assign _3131 = _3118 + _2547;
    assign _3127 = _3118 == _2887;
    assign _3128 = ~ _3127;
    assign _3125 = _969[3:3];
    assign _3129 = _3125 & _3128;
    assign _3132 = _3129 ? _3131 : _3118;
    assign _3122 = _969[3:3];
    assign _3123 = ~ _3122;
    assign _3120 = f_changed[3:3];
    assign _3119 = f_chg_now[3:3];
    assign _3121 = _3119 & _3120;
    assign _3124 = _3121 & _3123;
    assign _3134 = _3124 ? _2547 : _3132;
    assign _3115 = _471 == _1583;
    assign _3135 = _3115 ? _3134 : _3118;
    assign _102 = _3135;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _3118 <= _1424;
        else
            _3118 <= _102;
    end
    assign _3484 = _969[3:3];
    assign _3486 = _3484 ? _3118 : _1424;
    assign _3490 = _3456 ? _3489 : _3486;
    assign _3498 = _3455 ? _3497 : _3490;
    assign _3152 = _3139 + _2547;
    assign _3148 = _3139 == _2887;
    assign _3149 = ~ _3148;
    assign _3146 = _969[4:4];
    assign _3150 = _3146 & _3149;
    assign _3153 = _3150 ? _3152 : _3139;
    assign _3143 = _969[4:4];
    assign _3144 = ~ _3143;
    assign _3141 = f_changed[4:4];
    assign _3140 = f_chg_now[4:4];
    assign _3142 = _3140 & _3141;
    assign _3145 = _3142 & _3144;
    assign _3155 = _3145 ? _2547 : _3153;
    assign _3136 = _471 == _1583;
    assign _3156 = _3136 ? _3155 : _3139;
    assign _103 = _3156;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _3139 <= _1424;
        else
            _3139 <= _103;
    end
    assign _3479 = _969[4:4];
    assign _3481 = _3479 ? _3139 : _1424;
    assign _3173 = _3160 + _2547;
    assign _3169 = _3160 == _2887;
    assign _3170 = ~ _3169;
    assign _3167 = _969[5:5];
    assign _3171 = _3167 & _3170;
    assign _3174 = _3171 ? _3173 : _3160;
    assign _3164 = _969[5:5];
    assign _3165 = ~ _3164;
    assign _3162 = f_changed[5:5];
    assign _3161 = f_chg_now[5:5];
    assign _3163 = _3161 & _3162;
    assign _3166 = _3163 & _3165;
    assign _3176 = _3166 ? _2547 : _3174;
    assign _3157 = _471 == _1583;
    assign _3177 = _3157 ? _3176 : _3160;
    assign _104 = _3177;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _3160 <= _1424;
        else
            _3160 <= _104;
    end
    assign _3476 = _969[5:5];
    assign _3478 = _3476 ? _3160 : _1424;
    assign _3482 = _3460 ? _3481 : _3478;
    assign _3194 = _3181 + _2547;
    assign _3190 = _3181 == _2887;
    assign _3191 = ~ _3190;
    assign _3188 = _969[6:6];
    assign _3192 = _3188 & _3191;
    assign _3195 = _3192 ? _3194 : _3181;
    assign _3185 = _969[6:6];
    assign _3186 = ~ _3185;
    assign _3183 = f_changed[6:6];
    assign _3182 = f_chg_now[6:6];
    assign _3184 = _3182 & _3183;
    assign _3187 = _3184 & _3186;
    assign _3197 = _3187 ? _2547 : _3195;
    assign _3178 = _471 == _1583;
    assign _3198 = _3178 ? _3197 : _3181;
    assign _105 = _3198;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _3181 <= _1424;
        else
            _3181 <= _105;
    end
    assign _3472 = _969[6:6];
    assign _3474 = _3472 ? _3181 : _1424;
    assign _3215 = _3202 + _2547;
    assign _3211 = _3202 == _2887;
    assign _3212 = ~ _3211;
    assign _3209 = _969[7:7];
    assign _3213 = _3209 & _3212;
    assign _3216 = _3213 ? _3215 : _3202;
    assign _3206 = _969[7:7];
    assign _3207 = ~ _3206;
    assign _3204 = f_changed[7:7];
    assign _3203 = f_chg_now[7:7];
    assign _3205 = _3203 & _3204;
    assign _3208 = _3205 & _3207;
    assign _3218 = _3208 ? _2547 : _3216;
    assign _3199 = _471 == _1583;
    assign _3219 = _3199 ? _3218 : _3202;
    assign _106 = _3219;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _3202 <= _1424;
        else
            _3202 <= _106;
    end
    assign _3469 = _969[7:7];
    assign _3471 = _3469 ? _3202 : _1424;
    assign _3475 = _3463 ? _3474 : _3471;
    assign _3483 = _3462 ? _3482 : _3475;
    assign _3499 = _3459 ? _3498 : _3483;
    assign _3464 = _998[7:7];
    assign _3463 = _998[6:6];
    assign _3465 = _3463 | _3464;
    assign _3461 = _998[5:5];
    assign _3460 = _998[4:4];
    assign _3462 = _3460 | _3461;
    assign _3466 = _3462 | _3465;
    assign _3457 = _998[3:3];
    assign _3456 = _998[2:2];
    assign _3458 = _3456 | _3457;
    assign _3454 = _998[1:1];
    assign _3453 = _998[0:0];
    assign _3455 = _3453 | _3454;
    assign _3459 = _3455 | _3458;
    assign _3467 = _3459 | _3466;
    assign _3500 = _3467 ? _3499 : _1424;
    assign _3237 = _3224 + _2547;
    assign _3233 = _3224 == _2887;
    assign _3234 = ~ _3233;
    assign _3231 = f_changed[0:0];
    assign _3235 = _3231 & _3234;
    assign _3238 = _3235 ? _3237 : _3224;
    assign _3228 = f_changed[0:0];
    assign _3229 = ~ _3228;
    assign _3227 = f_chg_now[0:0];
    assign _3230 = _3227 & _3229;
    assign _3240 = _3230 ? _2547 : _3238;
    assign _3221 = _471 == _1584;
    assign _3226 = _3221 ? _1424 : _3224;
    assign _3220 = _471 == _1583;
    assign _3241 = _3220 ? _3240 : _3226;
    assign _107 = _3241;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _3224 <= _1424;
        else
            _3224 <= _107;
    end
    assign _3442 = f_watch[0:0];
    assign _3441 = f_changed[0:0];
    assign _3443 = _3441 & _3442;
    assign _3445 = _3443 ? _3224 : _1424;
    assign _3259 = _3246 + _2547;
    assign _3255 = _3246 == _2887;
    assign _3256 = ~ _3255;
    assign _3253 = f_changed[1:1];
    assign _3257 = _3253 & _3256;
    assign _3260 = _3257 ? _3259 : _3246;
    assign _3250 = f_changed[1:1];
    assign _3251 = ~ _3250;
    assign _3249 = f_chg_now[1:1];
    assign _3252 = _3249 & _3251;
    assign _3262 = _3252 ? _2547 : _3260;
    assign _3243 = _471 == _1584;
    assign _3248 = _3243 ? _1424 : _3246;
    assign _3242 = _471 == _1583;
    assign _3263 = _3242 ? _3262 : _3248;
    assign _108 = _3263;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _3246 <= _1424;
        else
            _3246 <= _108;
    end
    assign _3437 = f_watch[1:1];
    assign _3436 = f_changed[1:1];
    assign _3438 = _3436 & _3437;
    assign _3440 = _3438 ? _3246 : _1424;
    assign _3446 = _3440 < _3445;
    assign _3447 = _3446 ? _3445 : _3440;
    assign _3281 = _3268 + _2547;
    assign _3277 = _3268 == _2887;
    assign _3278 = ~ _3277;
    assign _3275 = f_changed[2:2];
    assign _3279 = _3275 & _3278;
    assign _3282 = _3279 ? _3281 : _3268;
    assign _3272 = f_changed[2:2];
    assign _3273 = ~ _3272;
    assign _3271 = f_chg_now[2:2];
    assign _3274 = _3271 & _3273;
    assign _3284 = _3274 ? _2547 : _3282;
    assign _3265 = _471 == _1584;
    assign _3270 = _3265 ? _1424 : _3268;
    assign _3264 = _471 == _1583;
    assign _3285 = _3264 ? _3284 : _3270;
    assign _109 = _3285;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _3268 <= _1424;
        else
            _3268 <= _109;
    end
    assign _3430 = f_watch[2:2];
    assign _3429 = f_changed[2:2];
    assign _3431 = _3429 & _3430;
    assign _3433 = _3431 ? _3268 : _1424;
    assign _3303 = _3290 + _2547;
    assign _3299 = _3290 == _2887;
    assign _3300 = ~ _3299;
    assign _3297 = f_changed[3:3];
    assign _3301 = _3297 & _3300;
    assign _3304 = _3301 ? _3303 : _3290;
    assign _3294 = f_changed[3:3];
    assign _3295 = ~ _3294;
    assign _3293 = f_chg_now[3:3];
    assign _3296 = _3293 & _3295;
    assign _3306 = _3296 ? _2547 : _3304;
    assign _3287 = _471 == _1584;
    assign _3292 = _3287 ? _1424 : _3290;
    assign _3286 = _471 == _1583;
    assign _3307 = _3286 ? _3306 : _3292;
    assign _110 = _3307;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _3290 <= _1424;
        else
            _3290 <= _110;
    end
    assign _3425 = f_watch[3:3];
    assign _3424 = f_changed[3:3];
    assign _3426 = _3424 & _3425;
    assign _3428 = _3426 ? _3290 : _1424;
    assign _3434 = _3428 < _3433;
    assign _3435 = _3434 ? _3433 : _3428;
    assign _3448 = _3435 < _3447;
    assign _3449 = _3448 ? _3447 : _3435;
    assign _3325 = _3312 + _2547;
    assign _3321 = _3312 == _2887;
    assign _3322 = ~ _3321;
    assign _3319 = f_changed[4:4];
    assign _3323 = _3319 & _3322;
    assign _3326 = _3323 ? _3325 : _3312;
    assign _3316 = f_changed[4:4];
    assign _3317 = ~ _3316;
    assign _3315 = f_chg_now[4:4];
    assign _3318 = _3315 & _3317;
    assign _3328 = _3318 ? _2547 : _3326;
    assign _3309 = _471 == _1584;
    assign _3314 = _3309 ? _1424 : _3312;
    assign _3308 = _471 == _1583;
    assign _3329 = _3308 ? _3328 : _3314;
    assign _111 = _3329;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _3312 <= _1424;
        else
            _3312 <= _111;
    end
    assign _3416 = f_watch[4:4];
    assign _3415 = f_changed[4:4];
    assign _3417 = _3415 & _3416;
    assign _3419 = _3417 ? _3312 : _1424;
    assign _3347 = _3334 + _2547;
    assign _3343 = _3334 == _2887;
    assign _3344 = ~ _3343;
    assign _3341 = f_changed[5:5];
    assign _3345 = _3341 & _3344;
    assign _3348 = _3345 ? _3347 : _3334;
    assign _3338 = f_changed[5:5];
    assign _3339 = ~ _3338;
    assign _3337 = f_chg_now[5:5];
    assign _3340 = _3337 & _3339;
    assign _3350 = _3340 ? _2547 : _3348;
    assign _3331 = _471 == _1584;
    assign _3336 = _3331 ? _1424 : _3334;
    assign _3330 = _471 == _1583;
    assign _3351 = _3330 ? _3350 : _3336;
    assign _112 = _3351;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _3334 <= _1424;
        else
            _3334 <= _112;
    end
    assign _3411 = f_watch[5:5];
    assign _3410 = f_changed[5:5];
    assign _3412 = _3410 & _3411;
    assign _3414 = _3412 ? _3334 : _1424;
    assign _3420 = _3414 < _3419;
    assign _3421 = _3420 ? _3419 : _3414;
    assign _3369 = _3356 + _2547;
    assign _3365 = _3356 == _2887;
    assign _3366 = ~ _3365;
    assign _3363 = f_changed[6:6];
    assign _3367 = _3363 & _3366;
    assign _3370 = _3367 ? _3369 : _3356;
    assign _3360 = f_changed[6:6];
    assign _3361 = ~ _3360;
    assign _3359 = f_chg_now[6:6];
    assign _3362 = _3359 & _3361;
    assign _3372 = _3362 ? _2547 : _3370;
    assign _3353 = _471 == _1584;
    assign _3358 = _3353 ? _1424 : _3356;
    assign _3352 = _471 == _1583;
    assign _3373 = _3352 ? _3372 : _3358;
    assign _113 = _3373;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _3356 <= _1424;
        else
            _3356 <= _113;
    end
    assign _3404 = f_watch[6:6];
    assign _3403 = f_changed[6:6];
    assign _3405 = _3403 & _3404;
    assign _3407 = _3405 ? _3356 : _1424;
    assign _3391 = _3378 + _2547;
    assign _3387 = _3378 == _2887;
    assign _3388 = ~ _3387;
    assign _3385 = f_changed[7:7];
    assign _3389 = _3385 & _3388;
    assign _3392 = _3389 ? _3391 : _3378;
    assign _3382 = f_changed[7:7];
    assign _3383 = ~ _3382;
    assign _3381 = f_chg_now[7:7];
    assign _3384 = _3381 & _3383;
    assign _3394 = _3384 ? _2547 : _3392;
    assign _3375 = _471 == _1584;
    assign _3380 = _3375 ? _1424 : _3378;
    assign _3374 = _471 == _1583;
    assign _3395 = _3374 ? _3394 : _3380;
    assign _114 = _3395;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _3378 <= _1424;
        else
            _3378 <= _114;
    end
    assign _3399 = f_watch[7:7];
    assign _3398 = f_changed[7:7];
    assign _3400 = _3398 & _3399;
    assign _3402 = _3400 ? _3378 : _1424;
    assign _3408 = _3402 < _3407;
    assign _3409 = _3408 ? _3407 : _3402;
    assign _3422 = _3409 < _3421;
    assign _3423 = _3422 ? _3421 : _3409;
    assign _3450 = _3423 < _3449;
    assign _3451 = _3450 ? _3449 : _3423;
    assign _3452 = f_unexp_now ? _3451 : _1424;
    assign _3501 = f_amb_now ? _3500 : _3452;
    assign _3396 = ts_reg[2:0];
    assign _3502 = _3396 < _3501;
    assign _3505 = _3502 ? ts_hi_m1 : _3503;
    assign _3507 = { _3505,
                     _3506 };
    assign _3511 = { _3507,
                     _1567,
                     _3510,
                     _494 };
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _3514 <= _3576;
        else
            _3514 <= _3511;
    end
    assign _115 = _3514;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _3538 <= _3576;
        else
            if (_3537)
                _3538 <= _115;
    end
    assign _3531 = _3529 + _2547;
    assign _3521 = _116 + _1696;
    assign _3519 = _116 - _1696;
    assign _3522 = _3032 ? _3521 : _3519;
    assign _2760 = _116 == _1675;
    assign _3031 = ~ _2760;
    assign _3032 = _306 & _3031;
    assign _3517 = _3032 ^ _3516;
    assign _3523 = _3517 ? _3522 : _116;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _3526 <= _1699;
        else
            _3526 <= _3523;
    end
    assign _116 = _3526;
    assign _3022 = _116 == _1699;
    assign _3515 = ~ _3022;
    assign _118 = host_vlog_pop;
    assign _3516 = _118 & _3515;
    assign _3532 = _3516 ? _3531 : _3529;
    assign _119 = _3532;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _3529 <= _1424;
        else
            _3529 <= _119;
    end
    always @* begin
        case (_3529)
        0:
            _3581 = _3538;
        1:
            _3581 = _3544;
        2:
            _3581 = _3550;
        3:
            _3581 = _3556;
        4:
            _3581 = _3562;
        5:
            _3581 = _3568;
        6:
            _3581 = _3574;
        default:
            _3581 = _3580;
        endcase
    end
    assign _3793 = 5'b11111;
    assign _3794 = _122 == _3793;
    assign _3795 = _3587 & _3794;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _3796 <= _1592;
        else
            if (_3795)
                _3796 <= _309;
    end
    assign _3787 = 5'b11110;
    assign _3788 = _122 == _3787;
    assign _3789 = _3587 & _3788;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _3790 <= _1592;
        else
            if (_3789)
                _3790 <= _309;
    end
    assign _3781 = 5'b11101;
    assign _3782 = _122 == _3781;
    assign _3783 = _3587 & _3782;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _3784 <= _1592;
        else
            if (_3783)
                _3784 <= _309;
    end
    assign _3775 = 5'b11100;
    assign _3776 = _122 == _3775;
    assign _3777 = _3587 & _3776;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _3778 <= _1592;
        else
            if (_3777)
                _3778 <= _309;
    end
    assign _3769 = 5'b11011;
    assign _3770 = _122 == _3769;
    assign _3771 = _3587 & _3770;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _3772 <= _1592;
        else
            if (_3771)
                _3772 <= _309;
    end
    assign _3763 = 5'b11010;
    assign _3764 = _122 == _3763;
    assign _3765 = _3587 & _3764;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _3766 <= _1592;
        else
            if (_3765)
                _3766 <= _309;
    end
    assign _3757 = 5'b11001;
    assign _3758 = _122 == _3757;
    assign _3759 = _3587 & _3758;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _3760 <= _1592;
        else
            if (_3759)
                _3760 <= _309;
    end
    assign _3751 = 5'b11000;
    assign _3752 = _122 == _3751;
    assign _3753 = _3587 & _3752;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _3754 <= _1592;
        else
            if (_3753)
                _3754 <= _309;
    end
    assign _3745 = 5'b10111;
    assign _3746 = _122 == _3745;
    assign _3747 = _3587 & _3746;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _3748 <= _1592;
        else
            if (_3747)
                _3748 <= _309;
    end
    assign _3739 = 5'b10110;
    assign _3740 = _122 == _3739;
    assign _3741 = _3587 & _3740;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _3742 <= _1592;
        else
            if (_3741)
                _3742 <= _309;
    end
    assign _3733 = 5'b10101;
    assign _3734 = _122 == _3733;
    assign _3735 = _3587 & _3734;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _3736 <= _1592;
        else
            if (_3735)
                _3736 <= _309;
    end
    assign _3727 = 5'b10100;
    assign _3728 = _122 == _3727;
    assign _3729 = _3587 & _3728;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _3730 <= _1592;
        else
            if (_3729)
                _3730 <= _309;
    end
    assign _3721 = 5'b10011;
    assign _3722 = _122 == _3721;
    assign _3723 = _3587 & _3722;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _3724 <= _1592;
        else
            if (_3723)
                _3724 <= _309;
    end
    assign _3715 = 5'b10010;
    assign _3716 = _122 == _3715;
    assign _3717 = _3587 & _3716;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _3718 <= _1592;
        else
            if (_3717)
                _3718 <= _309;
    end
    assign _3709 = 5'b10001;
    assign _3710 = _122 == _3709;
    assign _3711 = _3587 & _3710;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _3712 <= _1592;
        else
            if (_3711)
                _3712 <= _309;
    end
    assign _3703 = 5'b10000;
    assign _3704 = _122 == _3703;
    assign _3705 = _3587 & _3704;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _3706 <= _1592;
        else
            if (_3705)
                _3706 <= _309;
    end
    assign _3697 = 5'b01111;
    assign _3698 = _122 == _3697;
    assign _3699 = _3587 & _3698;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _3700 <= _1592;
        else
            if (_3699)
                _3700 <= _309;
    end
    assign _3691 = 5'b01110;
    assign _3692 = _122 == _3691;
    assign _3693 = _3587 & _3692;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _3694 <= _1592;
        else
            if (_3693)
                _3694 <= _309;
    end
    assign _3685 = 5'b01101;
    assign _3686 = _122 == _3685;
    assign _3687 = _3587 & _3686;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _3688 <= _1592;
        else
            if (_3687)
                _3688 <= _309;
    end
    assign _3679 = 5'b01100;
    assign _3680 = _122 == _3679;
    assign _3681 = _3587 & _3680;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _3682 <= _1592;
        else
            if (_3681)
                _3682 <= _309;
    end
    assign _3673 = 5'b01011;
    assign _3674 = _122 == _3673;
    assign _3675 = _3587 & _3674;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _3676 <= _1592;
        else
            if (_3675)
                _3676 <= _309;
    end
    assign _3667 = 5'b01010;
    assign _3668 = _122 == _3667;
    assign _3669 = _3587 & _3668;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _3670 <= _1592;
        else
            if (_3669)
                _3670 <= _309;
    end
    assign _3661 = 5'b01001;
    assign _3662 = _122 == _3661;
    assign _3663 = _3587 & _3662;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _3664 <= _1592;
        else
            if (_3663)
                _3664 <= _309;
    end
    assign _3655 = 5'b01000;
    assign _3656 = _122 == _3655;
    assign _3657 = _3587 & _3656;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _3658 <= _1592;
        else
            if (_3657)
                _3658 <= _309;
    end
    assign _3649 = 5'b00111;
    assign _3650 = _122 == _3649;
    assign _3651 = _3587 & _3650;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _3652 <= _1592;
        else
            if (_3651)
                _3652 <= _309;
    end
    assign _3643 = 5'b00110;
    assign _3644 = _122 == _3643;
    assign _3645 = _3587 & _3644;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _3646 <= _1592;
        else
            if (_3645)
                _3646 <= _309;
    end
    assign _3637 = 5'b00101;
    assign _3638 = _122 == _3637;
    assign _3639 = _3587 & _3638;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _3640 <= _1592;
        else
            if (_3639)
                _3640 <= _309;
    end
    assign _3631 = 5'b00100;
    assign _3632 = _122 == _3631;
    assign _3633 = _3587 & _3632;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _3634 <= _1592;
        else
            if (_3633)
                _3634 <= _309;
    end
    assign _3625 = 5'b00011;
    assign _3626 = _122 == _3625;
    assign _3627 = _3587 & _3626;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _3628 <= _1592;
        else
            if (_3627)
                _3628 <= _309;
    end
    assign _3619 = 5'b00010;
    assign _3620 = _122 == _3619;
    assign _3621 = _3587 & _3620;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _3622 <= _1592;
        else
            if (_3621)
                _3622 <= _309;
    end
    assign _3614 = _122 == _3011;
    assign _3615 = _3587 & _3614;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _3616 <= _1592;
        else
            if (_3615)
                _3616 <= _309;
    end
    assign _3594 = f_rx_rc[4:0];
    assign _3595 = _3593 + _3594;
    assign _3589 = _122 + _3011;
    assign _3590 = _3587 ? _3589 : _122;
    assign _3596 = _307 ? _3595 : _3590;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _3599 <= _3009;
        else
            _3599 <= _3596;
    end
    assign _122 = _3599;
    assign _3608 = _122 == _3009;
    assign _3609 = _3587 & _3608;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _3610 <= _1592;
        else
            if (_3609)
                _3610 <= _309;
    end
    assign _3603 = _3593 + _3011;
    assign _3604 = _3601 ? _3603 : _3593;
    assign _123 = _3604;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _3593 <= _3009;
        else
            _3593 <= _123;
    end
    always @* begin
        case (_3593)
        0:
            _3797 = _3610;
        1:
            _3797 = _3616;
        2:
            _3797 = _3622;
        3:
            _3797 = _3628;
        4:
            _3797 = _3634;
        5:
            _3797 = _3640;
        6:
            _3797 = _3646;
        7:
            _3797 = _3652;
        8:
            _3797 = _3658;
        9:
            _3797 = _3664;
        10:
            _3797 = _3670;
        11:
            _3797 = _3676;
        12:
            _3797 = _3682;
        13:
            _3797 = _3688;
        14:
            _3797 = _3694;
        15:
            _3797 = _3700;
        16:
            _3797 = _3706;
        17:
            _3797 = _3712;
        18:
            _3797 = _3718;
        19:
            _3797 = _3724;
        20:
            _3797 = _3730;
        21:
            _3797 = _3736;
        22:
            _3797 = _3742;
        23:
            _3797 = _3748;
        24:
            _3797 = _3754;
        25:
            _3797 = _3760;
        26:
            _3797 = _3766;
        27:
            _3797 = _3772;
        28:
            _3797 = _3778;
        29:
            _3797 = _3784;
        30:
            _3797 = _3790;
        default:
            _3797 = _3796;
        endcase
    end
    assign _3798 = 32'b00000000000000000000000000000001;
    assign _3799 = ts_reg + _3798;
    assign _127 = _3799;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            ts_reg <= _3029;
        else
            ts_reg <= _127;
    end
    assign _3801 = 2'b00;
    assign _3508 = { _2986,
                     f_unexp_now };
    assign _3510 = f_amb_now ? _3801 : _3508;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _3802 <= _3801;
        else
            _3802 <= _3510;
    end
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _3805 <= _1416;
        else
            _3805 <= f_viol_now;
    end
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _3808 <= _3801;
        else
            _3808 <= f_winner;
    end
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _3811 <= _1416;
        else
            _3811 <= _1559;
    end
    assign _3812 = _585[60:60];
    assign _3813 = f_in_eval & _3812;
    assign _3814 = ~ _1617;
    assign _3965 = _140 & _3964;
    assign _3966 = ~ _3965;
    assign _3839 = _2797[23:16];
    assign _3838 = _585[23:16];
    assign _3840 = _2017 ? _3839 : _3838;
    assign _3836 = _992[86:79];
    assign _3835 = _986[86:79];
    assign _3834 = _980[86:79];
    assign _3833 = _487[86:79];
    always @* begin
        case (f_winner)
        0:
            _3837 = _3833;
        1:
            _3837 = _3834;
        2:
            _3837 = _3835;
        default:
            _3837 = _3836;
        endcase
    end
    assign _3841 = f_entry_now ? _3840 : _3837;
    assign _3842 = _3841 & f_a_mask;
    assign _3831 = ~ f_a_mask;
    assign _3832 = f_poe & _3831;
    assign _3843 = _3832 | _3842;
    assign _3883 = _3843 | _3882;
    assign _3884 = _3818 ? _3883 : f_poe;
    assign _3886 = _456 ? _1592 : _3884;
    assign _3888 = _2922 ? _1592 : _3886;
    assign _137 = _3888;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            f_poe <= _1592;
        else
            f_poe <= _137;
    end
    assign _3967 = f_poe & _3966;
    assign _140 = host_open_drain;
    assign _6354 = ~ _140;
    assign _3962 = f_lane1_out & _3956;
    assign _3961 = ~ f_lane1_out;
    assign _3959 = ~ f_lane0_out;
    assign _3960 = _3959 & _3956;
    assign _3958 = f_lane0_out & _3956;
    assign _3957 = ~ f_lane0_out;
    assign _3956 = f_pout[0:0];
    assign _3955 = _466[2:0];
    always @* begin
        case (_3955)
        0:
            _3963 = _3956;
        1:
            _3963 = f_lane0_out;
        2:
            _3963 = _3957;
        3:
            _3963 = _3958;
        4:
            _3963 = _3960;
        5:
            _3963 = f_lane1_out;
        6:
            _3963 = _3961;
        default:
            _3963 = _3962;
        endcase
    end
    assign _3953 = f_lane1_out & _3947;
    assign _3952 = ~ f_lane1_out;
    assign _3950 = ~ f_lane0_out;
    assign _3951 = _3950 & _3947;
    assign _3949 = f_lane0_out & _3947;
    assign _3948 = ~ f_lane0_out;
    assign _3947 = f_pout[1:1];
    assign _3946 = _466[5:3];
    always @* begin
        case (_3946)
        0:
            _3954 = _3947;
        1:
            _3954 = f_lane0_out;
        2:
            _3954 = _3948;
        3:
            _3954 = _3949;
        4:
            _3954 = _3951;
        5:
            _3954 = f_lane1_out;
        6:
            _3954 = _3952;
        default:
            _3954 = _3953;
        endcase
    end
    assign _3944 = f_lane1_out & _3938;
    assign _3943 = ~ f_lane1_out;
    assign _3941 = ~ f_lane0_out;
    assign _3942 = _3941 & _3938;
    assign _3940 = f_lane0_out & _3938;
    assign _3939 = ~ f_lane0_out;
    assign _3938 = f_pout[2:2];
    assign _3937 = _466[8:6];
    always @* begin
        case (_3937)
        0:
            _3945 = _3938;
        1:
            _3945 = f_lane0_out;
        2:
            _3945 = _3939;
        3:
            _3945 = _3940;
        4:
            _3945 = _3942;
        5:
            _3945 = f_lane1_out;
        6:
            _3945 = _3943;
        default:
            _3945 = _3944;
        endcase
    end
    assign _3935 = f_lane1_out & _3929;
    assign _3934 = ~ f_lane1_out;
    assign _3932 = ~ f_lane0_out;
    assign _3933 = _3932 & _3929;
    assign _3931 = f_lane0_out & _3929;
    assign _3930 = ~ f_lane0_out;
    assign _3929 = f_pout[3:3];
    assign _3928 = _466[11:9];
    always @* begin
        case (_3928)
        0:
            _3936 = _3929;
        1:
            _3936 = f_lane0_out;
        2:
            _3936 = _3930;
        3:
            _3936 = _3931;
        4:
            _3936 = _3933;
        5:
            _3936 = f_lane1_out;
        6:
            _3936 = _3934;
        default:
            _3936 = _3935;
        endcase
    end
    assign _3926 = f_lane1_out & _3920;
    assign _3925 = ~ f_lane1_out;
    assign _3923 = ~ f_lane0_out;
    assign _3924 = _3923 & _3920;
    assign _3922 = f_lane0_out & _3920;
    assign _3921 = ~ f_lane0_out;
    assign _3920 = f_pout[4:4];
    assign _3919 = _466[14:12];
    always @* begin
        case (_3919)
        0:
            _3927 = _3920;
        1:
            _3927 = f_lane0_out;
        2:
            _3927 = _3921;
        3:
            _3927 = _3922;
        4:
            _3927 = _3924;
        5:
            _3927 = f_lane1_out;
        6:
            _3927 = _3925;
        default:
            _3927 = _3926;
        endcase
    end
    assign _3917 = f_lane1_out & _3911;
    assign _3916 = ~ f_lane1_out;
    assign _3914 = ~ f_lane0_out;
    assign _3915 = _3914 & _3911;
    assign _3913 = f_lane0_out & _3911;
    assign _3912 = ~ f_lane0_out;
    assign _3911 = f_pout[5:5];
    assign _3910 = _466[17:15];
    always @* begin
        case (_3910)
        0:
            _3918 = _3911;
        1:
            _3918 = f_lane0_out;
        2:
            _3918 = _3912;
        3:
            _3918 = _3913;
        4:
            _3918 = _3915;
        5:
            _3918 = f_lane1_out;
        6:
            _3918 = _3916;
        default:
            _3918 = _3917;
        endcase
    end
    assign _3908 = f_lane1_out & _3902;
    assign _3907 = ~ f_lane1_out;
    assign _3905 = ~ f_lane0_out;
    assign _3906 = _3905 & _3902;
    assign _3904 = f_lane0_out & _3902;
    assign _3903 = ~ f_lane0_out;
    assign _3902 = f_pout[6:6];
    assign _3901 = _466[20:18];
    always @* begin
        case (_3901)
        0:
            _3909 = _3902;
        1:
            _3909 = f_lane0_out;
        2:
            _3909 = _3903;
        3:
            _3909 = _3904;
        4:
            _3909 = _3906;
        5:
            _3909 = f_lane1_out;
        6:
            _3909 = _3907;
        default:
            _3909 = _3908;
        endcase
    end
    assign _3899 = f_lane1_out & _3893;
    assign _3898 = ~ f_lane1_out;
    assign _3896 = ~ f_lane0_out;
    assign _3897 = _3896 & _3893;
    assign _3895 = f_lane0_out & _3893;
    assign _3894 = ~ f_lane0_out;
    assign _6345 = _6344[3:0];
    assign _6347 = { _6345,
                     _1699 };
    assign _6341 = _6340[5:0];
    assign _6343 = { _6341,
                     _3801 };
    assign _6337 = f_tx_sr[6:0];
    assign _6339 = { _6337,
                     _1416 };
    assign _6336 = f_w_tx_pin[0:0];
    assign _6340 = _6336 ? _6339 : f_tx_sr;
    assign _6335 = f_w_tx_pin[1:1];
    assign _6344 = _6335 ? _6343 : _6340;
    assign _6334 = f_w_tx_pin[2:2];
    assign _6348 = _6334 ? _6347 : _6344;
    assign _6349 = _6348 & _3882;
    assign _3878 = _3877[3:0];
    assign _3880 = { _3878,
                     _1699 };
    assign _3874 = _3873[5:0];
    assign _3876 = { _3874,
                     _3801 };
    assign _3870 = _3869[6:0];
    assign _3872 = { _3870,
                     _1416 };
    assign _3867 = 8'b00001111;
    assign _3866 = 8'b00000011;
    always @* begin
        case (_3864)
        0:
            _3869 = _2645;
        1:
            _3869 = _3866;
        2:
            _3869 = _3867;
        default:
            _3869 = _1590;
        endcase
    end
    assign _3859 = f_w_tx_pin[0:0];
    assign _3873 = _3859 ? _3872 : _3869;
    assign _3858 = f_w_tx_pin[1:1];
    assign _3877 = _3858 ? _3876 : _3873;
    assign _3857 = f_w_tx_pin[2:2];
    assign _3881 = _3857 ? _3880 : _3877;
    assign _3844 = ~ f_entry_now;
    assign f_a_tx_en = _3844 & _3849;
    assign _3882 = f_a_tx_en ? _3881 : _1592;
    assign _6332 = ~ _3882;
    assign _6327 = _2797[15:8];
    assign _6326 = _585[15:8];
    assign _6328 = _2017 ? _6327 : _6326;
    assign _6324 = _992[78:71];
    assign _6323 = _986[78:71];
    assign _6322 = _980[78:71];
    assign _6321 = _487[78:71];
    always @* begin
        case (f_winner)
        0:
            _6325 = _6321;
        1:
            _6325 = _6322;
        2:
            _6325 = _6323;
        default:
            _6325 = _6324;
        endcase
    end
    assign _6329 = f_entry_now ? _6328 : _6325;
    assign _6330 = _6329 & f_a_mask;
    assign _3828 = _2797[7:0];
    assign _3827 = _585[7:0];
    assign _3829 = _2017 ? _3828 : _3827;
    assign _3825 = _992[70:63];
    assign _3824 = _986[70:63];
    assign _3823 = _980[70:63];
    assign _3822 = _487[70:63];
    always @* begin
        case (f_winner)
        0:
            _3826 = _3822;
        1:
            _3826 = _3823;
        2:
            _3826 = _3824;
        default:
            _3826 = _3825;
        endcase
    end
    assign f_a_mask = f_entry_now ? _3829 : _3826;
    assign _6319 = ~ f_a_mask;
    assign _6320 = f_pout & _6319;
    assign _6331 = _6320 | _6330;
    assign _6333 = _6331 & _6332;
    assign _6350 = _6333 | _6349;
    assign _3816 = _921 == _3801;
    assign f_drive = _3816 | _923;
    assign _3818 = f_act_en & f_drive;
    assign _6351 = _3818 ? _6350 : f_pout;
    assign _2870 = { gnd,
                     _441 };
    assign _2871 = _2870 < _1707;
    assign _2868 = { gnd,
                     _150 };
    assign _2869 = _2868 < _1707;
    assign _2872 = _2869 & _2871;
    assign _142 = host_crc_expect;
    assign _6312 = 32'b11111111111111111111111111111111;
    assign _4079 = 32'b11101101101110001000001100100000;
    assign _4077 = _4071[31:1];
    assign _4078 = { _1416,
                     _4077 };
    assign _4080 = _4078 ^ _4079;
    assign _4074 = _4071[31:1];
    assign _4075 = { _1416,
                     _4074 };
    assign _4067 = _4061[31:1];
    assign _4068 = { _1416,
                     _4067 };
    assign _4070 = _4068 ^ _4079;
    assign _4064 = _4061[31:1];
    assign _4065 = { _1416,
                     _4064 };
    assign _4057 = _4051[31:1];
    assign _4058 = { _1416,
                     _4057 };
    assign _4060 = _4058 ^ _4079;
    assign _4054 = _4051[31:1];
    assign _4055 = { _1416,
                     _4054 };
    assign _4047 = _4041[31:1];
    assign _4048 = { _1416,
                     _4047 };
    assign _4050 = _4048 ^ _4079;
    assign _4044 = _4041[31:1];
    assign _4045 = { _1416,
                     _4044 };
    assign _4037 = _4031[31:1];
    assign _4038 = { _1416,
                     _4037 };
    assign _4040 = _4038 ^ _4079;
    assign _4034 = _4031[31:1];
    assign _4035 = { _1416,
                     _4034 };
    assign _4027 = _4021[31:1];
    assign _4028 = { _1416,
                     _4027 };
    assign _4030 = _4028 ^ _4079;
    assign _4024 = _4021[31:1];
    assign _4025 = { _1416,
                     _4024 };
    assign _4017 = _4011[31:1];
    assign _4018 = { _1416,
                     _4017 };
    assign _4020 = _4018 ^ _4079;
    assign _4014 = _4011[31:1];
    assign _4015 = { _1416,
                     _4014 };
    assign _4007 = _4001[31:1];
    assign _4008 = { _1416,
                     _4007 };
    assign _4010 = _4008 ^ _4079;
    assign _4004 = _4001[31:1];
    assign _4005 = { _1416,
                     _4004 };
    assign _3998 = _261[127:120];
    assign _3997 = _261[119:112];
    assign _3996 = _261[111:104];
    assign _3995 = _261[103:96];
    assign _3994 = _261[95:88];
    assign _3993 = _261[87:80];
    assign _3992 = _261[79:72];
    assign _3991 = _261[71:64];
    assign _3990 = _261[63:56];
    assign _3989 = _261[55:48];
    assign _3988 = _261[47:40];
    assign _3987 = _261[39:32];
    assign _3986 = _261[31:24];
    assign _3985 = _261[23:16];
    assign _3984 = _261[15:8];
    assign _3983 = _261[7:0];
    assign _3980 = f_sw_cnt[3:0];
    assign _3982 = _3980 - _1696;
    always @* begin
        case (_3982)
        0:
            _3999 = _3983;
        1:
            _3999 = _3984;
        2:
            _3999 = _3985;
        3:
            _3999 = _3986;
        4:
            _3999 = _3987;
        5:
            _3999 = _3988;
        6:
            _3999 = _3989;
        7:
            _3999 = _3990;
        8:
            _3999 = _3991;
        9:
            _3999 = _3992;
        10:
            _3999 = _3993;
        11:
            _3999 = _3994;
        12:
            _3999 = _3995;
        13:
            _3999 = _3996;
        14:
            _3999 = _3997;
        default:
            _3999 = _3998;
        endcase
    end
    assign _3979 = 24'b000000000000000000000000;
    assign _4000 = { _3979,
                     _3999 };
    assign _3977 = f_sw_cnt == _1431;
    assign _3978 = ~ _3977;
    assign _4082 = _3978 ? _4081 : _3975;
    assign _3975 = _3970 ? _6312 : _3973;
    assign _4083 = f_sweeping ? _4082 : _3975;
    assign _143 = _4083;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _3973 <= _6312;
        else
            _3973 <= _143;
    end
    assign _4001 = _3973 ^ _4000;
    assign _4002 = _4001[0:0];
    assign _4011 = _4002 ? _4010 : _4005;
    assign _4012 = _4011[0:0];
    assign _4021 = _4012 ? _4020 : _4015;
    assign _4022 = _4021[0:0];
    assign _4031 = _4022 ? _4030 : _4025;
    assign _4032 = _4031[0:0];
    assign _4041 = _4032 ? _4040 : _4035;
    assign _4042 = _4041[0:0];
    assign _4051 = _4042 ? _4050 : _4045;
    assign _4052 = _4051[0:0];
    assign _4061 = _4052 ? _4060 : _4055;
    assign _4062 = _4061[0:0];
    assign _4071 = _4062 ? _4070 : _4065;
    assign _4072 = _4071[0:0];
    assign _4081 = _4072 ? _4080 : _4075;
    assign _6313 = _4081 ^ _6312;
    assign f_sw_match = _6313 == _142;
    assign _6315 = f_sw_last ? f_sw_match : _6311;
    assign _6317 = _6299 ? _1416 : _6315;
    assign _6306 = f_store_we | _146;
    assign _6307 = _6306 | f_spec_we;
    assign _6309 = _6307 ? _1416 : f_image_valid;
    assign _6311 = _3970 ? _1416 : _6309;
    assign _4086 = 13'b0000000000001;
    assign _4087 = f_sw_cnt + _4086;
    assign _4085 = _3970 ? _1431 : f_sw_cnt;
    assign _4088 = f_sweeping ? _4087 : _4085;
    assign _144 = _4088;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            f_sw_cnt <= _1431;
        else
            f_sw_cnt <= _144;
    end
    assign f_sw_last = f_sw_cnt == _1709;
    assign _6302 = f_sw_last ? _1416 : _6295;
    assign _146 = host_crc_expect_we;
    assign _6296 = _463 | _429;
    assign _6297 = _6296 | _146;
    assign _6298 = _6297 | f_spec_we;
    assign _6299 = f_sweeping & _6298;
    assign _6304 = _6299 ? _1416 : _6302;
    assign _3969 = ~ f_sweeping;
    assign _6288 = f_entry_now ? _1584 : _471;
    assign _6284 = _6219 ? _1583 : _471;
    assign _2998 = 2'b11;
    assign _6275 = f_policy == _2998;
    assign _6277 = _6275 ? _3801 : _471;
    assign _6274 = f_policy == _1584;
    assign _6279 = _6274 ? _1583 : _6277;
    assign _6273 = f_policy == _3801;
    assign _6281 = _6273 ? _3801 : _6279;
    assign _6282 = f_viol_now ? _6281 : _471;
    assign _1554 = f_chgmask3 & f_multi_eff;
    assign _1556 = _1554 == _1592;
    assign _1547 = _1502 == _1413;
    assign _1542 = 16'b0000000000000000;
    assign _1543 = _1502 == _1542;
    assign _1544 = _1543 & _1524;
    assign _1541 = _1464 == _1498;
    assign _1545 = _1541 | _1544;
    assign _1548 = _1463 ? _1547 : _1545;
    assign _1538 = _950[3:0];
    assign _1540 = _1538 == _1699;
    assign _1549 = _1540 | _1548;
    assign _1536 = _1502 == _1413;
    assign _1532 = _1502 == _1542;
    assign _1533 = _1532 & _1524;
    assign _1530 = _1464 == _1498;
    assign _1534 = _1530 | _1533;
    assign _1537 = _1463 ? _1536 : _1534;
    assign _1528 = _1482 == _1413;
    assign _1523 = { _1431,
                     f_adjage3 };
    assign _1524 = _1461 < _1523;
    assign _1521 = _1482 == _1542;
    assign _1525 = _1521 & _1524;
    assign _1519 = _1464 == _1479;
    assign _1526 = _1519 | _1525;
    assign _1529 = _1463 ? _1528 : _1526;
    assign _1518 = _992[104:103];
    always @* begin
        case (_1518)
        0:
            _1550 = vdd;
        1:
            _1550 = _1529;
        2:
            _1550 = _1537;
        default:
            _1550 = _1549;
        endcase
    end
    assign _1517 = ~ _923;
    assign _1551 = _1517 | _1550;
    assign _1502 = _992[57:42];
    assign _1504 = _1502 == _1413;
    assign _1497 = 17'b00000000000000000;
    assign _1492 = _1360[73:58];
    assign _1490 = _261[73:58];
    assign _1489 = _476[73:58];
    assign _1487 = f_beat_r == _2517;
    assign _1488 = f_in_fetch & _1487;
    assign _1491 = _1488 ? _1490 : _1489;
    assign _1493 = _546 ? _1492 : _1491;
    assign _1494 = { gnd,
                     _1493 };
    assign _1495 = _1494 + _1475;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _1498 <= _1497;
        else
            _1498 <= _1495;
    end
    assign _1499 = _1498 < _1464;
    assign _1500 = ~ _1499;
    assign _1482 = _992[41:26];
    assign _1484 = _1482 == _1542;
    assign _1474 = 14'b00000000000000;
    assign _1475 = { _1474,
                     _1400 };
    assign _1471 = _1360[57:42];
    assign _1469 = _261[57:42];
    assign _1468 = _476[57:42];
    assign _1466 = f_beat_r == _2517;
    assign _1467 = f_in_fetch & _1466;
    assign _1470 = _1467 ? _1469 : _1468;
    assign _1472 = _546 ? _1471 : _1470;
    assign _1473 = { gnd,
                     _1472 };
    assign _1476 = _1473 + _1475;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _1479 <= _1497;
        else
            _1479 <= _1476;
    end
    assign _1464 = { gnd,
                     _1461 };
    assign _1480 = _1464 < _1479;
    assign _1481 = ~ _1480;
    assign _1485 = _1481 | _1484;
    assign _1501 = _1485 & _1500;
    assign _1406 = _992[25:24];
    always @* begin
        case (_1406)
        0:
            _1461 = f_clk0;
        1:
            _1461 = _530;
        2:
            _1461 = _533;
        default:
            _1461 = _533;
        endcase
    end
    assign _1463 = _1461 == _1413;
    assign _1505 = _1463 ? _1504 : _1501;
    assign _1455 = f_changed_all & f_chgmask3;
    assign _1457 = _1455 == _1592;
    assign _1458 = ~ _1457;
    assign _1454 = f_chgmask3 == _1592;
    assign _1459 = _1454 | _1458;
    assign _1448 = _992[7:0];
    assign _1446 = _992[15:8];
    assign _1447 = _494 ^ _1446;
    assign _1449 = _1447 & _1448;
    assign _1451 = _1449 == _1592;
    assign _1452 = f_valid3 & _1451;
    assign _1460 = _1452 & _1459;
    assign _1506 = _1460 & _1505;
    assign _1516 = _1506 & _1515;
    assign _1552 = _1516 & _1551;
    assign _1553 = f_in_eval & _1552;
    assign _1557 = _1553 & _1556;
    assign f_fire3 = _1557 & _1007;
    assign _972 = f_chgmask0 & f_multi_eff;
    assign _974 = _972 == _1592;
    assign _960 = _831 == _1413;
    assign _956 = _831 == _1542;
    assign _957 = _956 & _934;
    assign _954 = _538 == _827;
    assign _958 = _954 | _957;
    assign _961 = _536 ? _960 : _958;
    assign _951 = _950[3:0];
    assign _953 = _951 == _1699;
    assign _962 = _953 | _961;
    assign _946 = _831 == _1413;
    assign _942 = _831 == _1542;
    assign _943 = _942 & _934;
    assign _940 = _538 == _827;
    assign _944 = _940 | _943;
    assign _947 = _536 ? _946 : _944;
    assign _938 = _811 == _1413;
    assign _933 = { _1431,
                    f_adjage0 };
    assign _934 = _534 < _933;
    assign _928 = _811 == _1542;
    assign _935 = _928 & _934;
    assign _926 = _538 == _808;
    assign _936 = _926 | _935;
    assign _939 = _536 ? _938 : _936;
    assign _925 = _487[104:103];
    always @* begin
        case (_925)
        0:
            _963 = vdd;
        1:
            _963 = _939;
        2:
            _963 = _947;
        default:
            _963 = _962;
        endcase
    end
    assign _924 = ~ _923;
    assign _964 = _924 | _963;
    assign _831 = _487[57:42];
    assign _833 = _831 == _1413;
    assign _821 = f_shadow0[121:106];
    assign _819 = _261[121:106];
    assign _818 = _485[121:106];
    assign _816 = f_beat_r == _2547;
    assign _817 = f_in_fetch & _816;
    assign _820 = _817 ? _819 : _818;
    assign _822 = _546 ? _821 : _820;
    assign _823 = { gnd,
                    _822 };
    assign _824 = _823 + _804;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _827 <= _1497;
        else
            _827 <= _824;
    end
    assign _828 = _827 < _538;
    assign _829 = ~ _828;
    assign _811 = _487[41:26];
    assign _813 = _811 == _1542;
    assign _804 = { _1474,
                    _803 };
    assign _556 = f_shadow0[105:90];
    assign _551 = _261[105:90];
    assign _550 = _485[105:90];
    assign _548 = f_beat_r == _2547;
    assign _549 = f_in_fetch & _548;
    assign _552 = _549 ? _551 : _550;
    assign _557 = _546 ? _556 : _552;
    assign _558 = { gnd,
                    _557 };
    assign _805 = _558 + _804;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _808 <= _1497;
        else
            _808 <= _805;
    end
    assign _538 = { gnd,
                    _534 };
    assign _809 = _538 < _808;
    assign _810 = ~ _809;
    assign _814 = _810 | _813;
    assign _830 = _814 & _829;
    assign _524 = _487[25:24];
    always @* begin
        case (_524)
        0:
            _534 = f_clk0;
        1:
            _534 = _530;
        2:
            _534 = _533;
        default:
            _534 = _533;
        endcase
    end
    assign _536 = _534 == _1413;
    assign _834 = _536 ? _833 : _830;
    assign _518 = f_changed_all & f_chgmask0;
    assign _520 = _518 == _1592;
    assign _521 = ~ _520;
    assign _504 = f_chgmask0 == _1592;
    assign _522 = _504 | _521;
    assign _497 = _487[7:0];
    assign _495 = _487[15:8];
    assign _496 = _494 ^ _495;
    assign _498 = _496 & _497;
    assign _500 = _498 == _1592;
    assign _475 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    assign _6263 = f_beat_r == _2517;
    assign _6264 = _6263 ? _261 : _476;
    assign _6255 = f_beat_r + _2547;
    assign _6257 = _2017 ? _1424 : _6255;
    assign _6251 = _6219 ? _1424 : f_beat_r;
    assign _6246 = f_policy == _1584;
    assign _6248 = _6246 ? _1424 : f_beat_r;
    assign _2989 = f_changed_all & f_watch;
    assign _2991 = _2989 == _1592;
    assign _2992 = ~ _2991;
    assign _2987 = ~ _1559;
    assign _2988 = f_in_eval & _2987;
    assign f_unexp_now = _2988 & _2992;
    assign _4092 = ~ f_amb_now;
    assign _4093 = _2986 & _4092;
    assign _4095 = _4093 ? _2844 : _4091;
    assign _4096 = _1559 ? _4091 : _4095;
    assign _4091 = f_act_en ? _1416 : _2984;
    assign _4089 = _471 == _1584;
    assign _4097 = _4089 ? _4096 : _4091;
    assign _147 = _4097;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _2984 <= _1416;
        else
            _2984 <= _147;
    end
    assign _2985 = ~ _2984;
    assign _6240 = { _1431,
                     _4948 };
    assign _6236 = 16'b0000000000000001;
    assign _6237 = f_clk0 + _6236;
    assign _6233 = f_clk0 == _1413;
    assign _6234 = ~ _6233;
    assign _6235 = f_tick & _6234;
    assign _6238 = _6235 ? _6237 : f_clk0;
    assign _6230 = f_a_rst[0:0];
    assign _2700 = f_pf_got == _2893;
    assign _2701 = _2700 & f_pf_infl;
    assign _2698 = f_pf_got[2:2];
    assign _2702 = _2698 | _2701;
    assign _2016 = f_pf_loc == _1567;
    assign _2014 = 6'b000000;
    assign _4146 = _4145 ? _4141 : f_pf_loc;
    assign _148 = _4146;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            f_pf_loc <= _2014;
        else
            f_pf_loc <= _148;
    end
    assign _4138 = _4120 ? _4099 : _4103;
    assign _4137 = _4123 ? _4108 : _4113;
    assign _4139 = _4134 ? _4138 : _4137;
    assign _4135 = _4123 | _4125;
    assign _4134 = _4120 | _4121;
    assign _4136 = _4134 | _4135;
    assign _4140 = _4136 ? _4139 : _4113;
    assign _4131 = _4102 ? _4099 : _4103;
    assign _4130 = _4111 ? _4108 : _4113;
    assign _4132 = _4127 ? _4131 : _4130;
    assign _4128 = _4111 | _4116;
    assign _4127 = _4102 | _4106;
    assign _4129 = _4127 | _4128;
    assign _4133 = _4129 ? _4132 : _4113;
    assign _1510 = _992[62:62];
    assign _1509 = _1507 == _1699;
    assign _1511 = _1509 & _1510;
    assign _1512 = _1511 & f_tx_last;
    assign _1513 = ~ _1512;
    assign _1507 = _992[61:58];
    always @* begin
        case (_1507)
        0:
            _1514 = _1513;
        1:
            _1514 = _850;
        2:
            _1514 = _854;
        3:
            _1514 = _858;
        4:
            _1514 = f_tx_empty;
        5:
            _1514 = _862;
        6:
            _1514 = f_flag6;
        7:
            _1514 = _879;
        8:
            _1514 = _884;
        9:
            _1514 = _887;
        10:
            _1514 = _890;
        11:
            _1514 = _893;
        12:
            _1514 = _898;
        13:
            _1514 = _901;
        14:
            _1514 = _912;
        default:
            _1514 = _915;
        endcase
    end
    assign _1515 = _1514 ^ _1510;
    assign _4125 = _4116 & _1515;
    assign _4123 = _4111 & _1294;
    assign _4121 = _4106 & _1128;
    assign _839 = _487[62:62];
    assign _838 = _836 == _1699;
    assign _840 = _838 & _839;
    assign _844 = _840 & f_tx_last;
    assign _845 = ~ _844;
    assign _836 = _487[61:58];
    always @* begin
        case (_836)
        0:
            _916 = _845;
        1:
            _916 = _850;
        2:
            _916 = _854;
        3:
            _916 = _858;
        4:
            _916 = f_tx_empty;
        5:
            _916 = _862;
        6:
            _916 = f_flag6;
        7:
            _916 = _879;
        8:
            _916 = _884;
        9:
            _916 = _887;
        10:
            _916 = _890;
        11:
            _916 = _893;
        12:
            _916 = _898;
        13:
            _916 = _901;
        14:
            _916 = _912;
        default:
            _916 = _915;
        endcase
    end
    assign _917 = _916 ^ _839;
    assign _4120 = _4102 & _917;
    assign _4122 = _4120 | _4121;
    assign _4124 = _4122 | _4123;
    assign _4126 = _4124 | _4125;
    assign _4141 = _4126 ? _4140 : _4133;
    assign _4142 = _4141 == f_pf_loc;
    assign _4143 = ~ _4142;
    assign _4119 = ~ f_pf_on;
    assign _4144 = _4119 | _4143;
    assign _4114 = _4113 == _1567;
    assign _4115 = ~ _4114;
    assign _4116 = f_valid3 & _4115;
    assign _4109 = _4108 == _1567;
    assign _4110 = ~ _4109;
    assign _4111 = f_valid2 & _4110;
    assign _4104 = _4103 == _1567;
    assign _4105 = ~ _4104;
    assign _4106 = f_valid1 & _4105;
    assign _150 = host_start_loc;
    assign _4113 = _992[110:105];
    assign _4108 = _986[110:105];
    assign _4103 = _980[110:105];
    assign _1336 = f_chgmask2 & f_multi_eff;
    assign _1338 = _1336 == _1592;
    assign _1329 = _1281 == _1413;
    assign _1325 = _1281 == _1542;
    assign _1326 = _1325 & _1306;
    assign _1323 = _1194 == _1277;
    assign _1327 = _1323 | _1326;
    assign _1330 = _1193 ? _1329 : _1327;
    assign _1320 = _950[3:0];
    assign _1322 = _1320 == _1699;
    assign _1331 = _1322 | _1330;
    assign _1318 = _1281 == _1413;
    assign _1314 = _1281 == _1542;
    assign _1315 = _1314 & _1306;
    assign _1312 = _1194 == _1277;
    assign _1316 = _1312 | _1315;
    assign _1319 = _1193 ? _1318 : _1316;
    assign _1310 = _1261 == _1413;
    assign _1305 = { _1431,
                     f_adjage2 };
    assign _1306 = _1191 < _1305;
    assign _1300 = _1261 == _1542;
    assign _1307 = _1300 & _1306;
    assign _1298 = _1194 == _1258;
    assign _1308 = _1298 | _1307;
    assign _1311 = _1193 ? _1310 : _1308;
    assign _1297 = _986[104:103];
    always @* begin
        case (_1297)
        0:
            _1332 = vdd;
        1:
            _1332 = _1311;
        2:
            _1332 = _1319;
        default:
            _1332 = _1331;
        endcase
    end
    assign _1296 = ~ _923;
    assign _1333 = _1296 | _1332;
    assign _1289 = _986[62:62];
    assign _1288 = _1286 == _1699;
    assign _1290 = _1288 & _1289;
    assign _1291 = _1290 & f_tx_last;
    assign _1292 = ~ _1291;
    assign _1286 = _986[61:58];
    always @* begin
        case (_1286)
        0:
            _1293 = _1292;
        1:
            _1293 = _850;
        2:
            _1293 = _854;
        3:
            _1293 = _858;
        4:
            _1293 = f_tx_empty;
        5:
            _1293 = _862;
        6:
            _1293 = f_flag6;
        7:
            _1293 = _879;
        8:
            _1293 = _884;
        9:
            _1293 = _887;
        10:
            _1293 = _890;
        11:
            _1293 = _893;
        12:
            _1293 = _898;
        13:
            _1293 = _901;
        14:
            _1293 = _912;
        default:
            _1293 = _915;
        endcase
    end
    assign _1294 = _1293 ^ _1289;
    assign _1281 = _986[57:42];
    assign _1283 = _1281 == _1413;
    assign _1271 = f_shadow2[89:74];
    assign _1269 = _261[89:74];
    assign _1268 = _479[89:74];
    assign _1266 = f_beat_r == _2893;
    assign _1267 = f_in_fetch & _1266;
    assign _1270 = _1267 ? _1269 : _1268;
    assign _1272 = _546 ? _1271 : _1270;
    assign _1273 = { gnd,
                     _1272 };
    assign _1274 = _1273 + _1254;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _1277 <= _1497;
        else
            _1277 <= _1274;
    end
    assign _1278 = _1277 < _1194;
    assign _1279 = ~ _1278;
    assign _1261 = _986[41:26];
    assign _1263 = _1261 == _1542;
    assign _1254 = { _1474,
                     _1253 };
    assign _1204 = f_shadow2[73:58];
    assign _1199 = _261[73:58];
    assign _1198 = _479[73:58];
    assign _1196 = f_beat_r == _2893;
    assign _1197 = f_in_fetch & _1196;
    assign _1200 = _1197 ? _1199 : _1198;
    assign _1205 = _546 ? _1204 : _1200;
    assign _1206 = { gnd,
                     _1205 };
    assign _1255 = _1206 + _1254;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _1258 <= _1497;
        else
            _1258 <= _1255;
    end
    assign _1194 = { gnd,
                     _1191 };
    assign _1259 = _1194 < _1258;
    assign _1260 = ~ _1259;
    assign _1264 = _1260 | _1263;
    assign _1280 = _1264 & _1279;
    assign _1190 = _986[25:24];
    always @* begin
        case (_1190)
        0:
            _1191 = f_clk0;
        1:
            _1191 = _530;
        2:
            _1191 = _533;
        default:
            _1191 = _533;
        endcase
    end
    assign _1193 = _1191 == _1413;
    assign _1284 = _1193 ? _1283 : _1280;
    assign _1184 = f_changed_all & f_chgmask2;
    assign _1186 = _1184 == _1592;
    assign _1187 = ~ _1186;
    assign _1183 = f_chgmask2 == _1592;
    assign _1188 = _1183 | _1187;
    assign _1177 = _986[7:0];
    assign _1175 = _986[15:8];
    assign _1176 = _494 ^ _1175;
    assign _1178 = _1176 & _1177;
    assign _1180 = _1178 == _1592;
    assign _1181 = f_valid2 & _1180;
    assign _1189 = _1181 & _1188;
    assign _1285 = _1189 & _1284;
    assign _1295 = _1285 & _1294;
    assign _1334 = _1295 & _1333;
    assign _1335 = f_in_eval & _1334;
    assign _1339 = _1335 & _1338;
    assign f_fire2 = _1339 & _1007;
    assign _1343 = f_fire2 ? _1584 : _2998;
    assign _1006 = f_policy == _1583;
    assign f_valid3 = _992[111:111];
    assign _996 = f_valid3 ? f_chgmask3 : _1592;
    assign f_valid2 = _986[111:111];
    assign _990 = f_valid2 ? f_chgmask2 : _1592;
    assign _984 = f_valid1 ? f_chgmask1 : _1592;
    assign _978 = f_valid0 ? f_chgmask0 : _1592;
    assign _979 = f_watch | _978;
    assign _985 = _979 | _984;
    assign _991 = _985 | _990;
    assign f_relevant = _991 | _996;
    assign _998 = f_multi_eff & f_relevant;
    assign _1000 = _998 == _1592;
    assign _1001 = ~ _1000;
    assign f_amb_now = f_in_eval & _1001;
    assign _1003 = ~ f_amb_now;
    assign _1007 = _1003 | _1006;
    assign _970 = f_changed & f_chg_now;
    assign _4151 = f_changed & f_chg_now;
    assign _4152 = _969 | _4151;
    assign _4148 = _471 == _1584;
    assign _4150 = _4148 ? _1592 : _969;
    assign _4147 = _471 == _1583;
    assign _4153 = _4147 ? _4152 : _4150;
    assign _4155 = _2922 ? _1592 : _4153;
    assign _151 = _4155;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _969 <= _1592;
        else
            _969 <= _151;
    end
    assign f_multi_eff = _969 | _970;
    assign _1170 = f_chgmask1 & f_multi_eff;
    assign _1172 = _1170 == _1592;
    assign _1163 = _1115 == _1413;
    assign _1159 = _1115 == _1542;
    assign _1160 = _1159 & _1140;
    assign _1157 = _1028 == _1111;
    assign _1161 = _1157 | _1160;
    assign _1164 = _1027 ? _1163 : _1161;
    assign _948 = 16'b1010110011100001;
    assign _4160 = _950[10:10];
    assign _4159 = _950[12:12];
    assign _4161 = _4159 ^ _4160;
    assign _4158 = _950[13:13];
    assign _4162 = _4158 ^ _4161;
    assign _4157 = _950[15:15];
    assign _4163 = _4157 ^ _4162;
    assign _4156 = _950[14:0];
    assign _4164 = { _4156,
                     _4163 };
    assign _152 = _4164;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _950 <= _948;
        else
            _950 <= _152;
    end
    assign _1154 = _950[3:0];
    assign _1156 = _1154 == _1699;
    assign _1165 = _1156 | _1164;
    assign _1152 = _1115 == _1413;
    assign _1148 = _1115 == _1542;
    assign _1149 = _1148 & _1140;
    assign _1146 = _1028 == _1111;
    assign _1150 = _1146 | _1149;
    assign _1153 = _1027 ? _1152 : _1150;
    assign _1144 = _1095 == _1413;
    assign _1139 = { _1431,
                     f_adjage1 };
    assign _1140 = _1025 < _1139;
    assign _1134 = _1095 == _1542;
    assign _1141 = _1134 & _1140;
    assign _1132 = _1028 == _1092;
    assign _1142 = _1132 | _1141;
    assign _1145 = _1027 ? _1144 : _1142;
    assign _1131 = _980[104:103];
    always @* begin
        case (_1131)
        0:
            _1166 = vdd;
        1:
            _1166 = _1145;
        2:
            _1166 = _1153;
        default:
            _1166 = _1165;
        endcase
    end
    assign _154 = host_role;
    assign _4165 = _2922 ? _154 : _921;
    assign _155 = _4165;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _921 <= _3801;
        else
            _921 <= _155;
    end
    assign _923 = _921 == _1584;
    assign _1130 = ~ _923;
    assign _1167 = _1130 | _1166;
    assign _4169 = _2607 ? _2844 : _4167;
    assign _4167 = _2573 ? _2844 : _915;
    assign _4170 = _1904 ? _4169 : _4167;
    assign _4172 = _2558 ? _1416 : _4170;
    assign _4174 = _2556 ? _1416 : _4172;
    assign _156 = _4174;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _915 <= _1416;
        else
            _915 <= _156;
    end
    assign _4672 = _4193[7:0];
    assign _4673 = _4672 == _4471;
    assign _4638 = _4193[7:0];
    assign _4639 = _4638 + _4471;
    assign _4640 = { _1592,
                     _4639 };
    assign _4634 = 16'b1010000000000001;
    assign _4632 = _4626[15:1];
    assign _4633 = { _1416,
                     _4632 };
    assign _4635 = _4633 ^ _4634;
    assign _4629 = _4626[15:1];
    assign _4630 = { _1416,
                     _4629 };
    assign _4622 = _4616[15:1];
    assign _4623 = { _1416,
                     _4622 };
    assign _4625 = _4623 ^ _4634;
    assign _4619 = _4616[15:1];
    assign _4620 = { _1416,
                     _4619 };
    assign _4612 = _4606[15:1];
    assign _4613 = { _1416,
                     _4612 };
    assign _4615 = _4613 ^ _4634;
    assign _4609 = _4606[15:1];
    assign _4610 = { _1416,
                     _4609 };
    assign _4602 = _4596[15:1];
    assign _4603 = { _1416,
                     _4602 };
    assign _4605 = _4603 ^ _4634;
    assign _4599 = _4596[15:1];
    assign _4600 = { _1416,
                     _4599 };
    assign _4592 = _4586[15:1];
    assign _4593 = { _1416,
                     _4592 };
    assign _4595 = _4593 ^ _4634;
    assign _4589 = _4586[15:1];
    assign _4590 = { _1416,
                     _4589 };
    assign _4582 = _4576[15:1];
    assign _4583 = { _1416,
                     _4582 };
    assign _4585 = _4583 ^ _4634;
    assign _4579 = _4576[15:1];
    assign _4580 = { _1416,
                     _4579 };
    assign _4572 = _4566[15:1];
    assign _4573 = { _1416,
                     _4572 };
    assign _4575 = _4573 ^ _4634;
    assign _4569 = _4566[15:1];
    assign _4570 = { _1416,
                     _4569 };
    assign _4562 = _4556[15:1];
    assign _4563 = { _1416,
                     _4562 };
    assign _4565 = _4563 ^ _4634;
    assign _4559 = _4556[15:1];
    assign _4560 = { _1416,
                     _4559 };
    assign _4555 = { _1592,
                     _4471 };
    assign _4556 = _4193 ^ _4555;
    assign _4557 = _4556[0:0];
    assign _4566 = _4557 ? _4565 : _4560;
    assign _4567 = _4566[0:0];
    assign _4576 = _4567 ? _4575 : _4570;
    assign _4577 = _4576[0:0];
    assign _4586 = _4577 ? _4585 : _4580;
    assign _4587 = _4586[0:0];
    assign _4596 = _4587 ? _4595 : _4590;
    assign _4597 = _4596[0:0];
    assign _4606 = _4597 ? _4605 : _4600;
    assign _4607 = _4606[0:0];
    assign _4616 = _4607 ? _4615 : _4610;
    assign _4617 = _4616[0:0];
    assign _4626 = _4617 ? _4625 : _4620;
    assign _4627 = _4626[0:0];
    assign _4636 = _4627 ? _4635 : _4630;
    assign _4550 = 8'b00000111;
    assign _4547 = _4542[6:0];
    assign _4549 = { _4547,
                     _1416 };
    assign _4551 = _4549 ^ _4550;
    assign _4544 = _4542[6:0];
    assign _4546 = { _4544,
                     _1416 };
    assign _4537 = _4532[6:0];
    assign _4539 = { _4537,
                     _1416 };
    assign _4541 = _4539 ^ _4550;
    assign _4534 = _4532[6:0];
    assign _4536 = { _4534,
                     _1416 };
    assign _4527 = _4522[6:0];
    assign _4529 = { _4527,
                     _1416 };
    assign _4531 = _4529 ^ _4550;
    assign _4524 = _4522[6:0];
    assign _4526 = { _4524,
                     _1416 };
    assign _4517 = _4512[6:0];
    assign _4519 = { _4517,
                     _1416 };
    assign _4521 = _4519 ^ _4550;
    assign _4514 = _4512[6:0];
    assign _4516 = { _4514,
                     _1416 };
    assign _4507 = _4502[6:0];
    assign _4509 = { _4507,
                     _1416 };
    assign _4511 = _4509 ^ _4550;
    assign _4504 = _4502[6:0];
    assign _4506 = { _4504,
                     _1416 };
    assign _4497 = _4492[6:0];
    assign _4499 = { _4497,
                     _1416 };
    assign _4501 = _4499 ^ _4550;
    assign _4494 = _4492[6:0];
    assign _4496 = { _4494,
                     _1416 };
    assign _4487 = _4482[6:0];
    assign _4489 = { _4487,
                     _1416 };
    assign _4491 = _4489 ^ _4550;
    assign _4484 = _4482[6:0];
    assign _4486 = { _4484,
                     _1416 };
    assign _4477 = _4472[6:0];
    assign _4479 = { _4477,
                     _1416 };
    assign _4481 = _4479 ^ _4550;
    assign _4474 = _4472[6:0];
    assign _4476 = { _4474,
                     _1416 };
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _4470 <= _1592;
        else
            _4470 <= _4467;
    end
    assign _4196 = _162[2:2];
    assign _4471 = _4196 ? _4470 : f_eng_d;
    assign _4195 = _4193[7:0];
    assign _4472 = _4195 ^ _4471;
    assign _4473 = _4472[7:7];
    assign _4482 = _4473 ? _4481 : _4476;
    assign _4483 = _4482[7:7];
    assign _4492 = _4483 ? _4491 : _4486;
    assign _4493 = _4492[7:7];
    assign _4502 = _4493 ? _4501 : _4496;
    assign _4503 = _4502[7:7];
    assign _4512 = _4503 ? _4511 : _4506;
    assign _4513 = _4512[7:7];
    assign _4522 = _4513 ? _4521 : _4516;
    assign _4523 = _4522[7:7];
    assign _4532 = _4523 ? _4531 : _4526;
    assign _4533 = _4532[7:7];
    assign _4542 = _4533 ? _4541 : _4536;
    assign _4543 = _4542[7:7];
    assign _4552 = _4543 ? _4551 : _4546;
    assign _4553 = { _1592,
                     _4552 };
    assign _4189 = _4175 == _1584;
    assign _4192 = _4189 ? _1413 : _1542;
    assign _4644 = _4175 == _3801;
    assign _4646 = _4644 ? _1542 : _4192;
    assign _4642 = _4184 ? _4641 : _2464;
    assign _4647 = _4178 ? _4646 : _4642;
    assign _157 = _4647;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _2464 <= _1542;
        else
            _2464 <= _157;
    end
    assign _4663 = _4184 ? _1416 : _4187;
    assign _4659 = f_w_rx_pin[2:2];
    assign _4657 = f_w_rx_op == _3801;
    assign _4658 = _1559 & _4657;
    assign _4660 = _4658 & _4659;
    assign _4655 = _4654 | _307;
    assign _4661 = _4655 | _4660;
    assign _4665 = _4661 ? _2844 : _4663;
    assign _4667 = _4178 ? _1416 : _4665;
    assign _158 = _4667;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _4187 <= _1416;
        else
            _4187 <= _158;
    end
    assign _4193 = _4187 ? _4192 : _2464;
    always @* begin
        case (_4175)
        0:
            _4641 = _4193;
        1:
            _4641 = _4553;
        2:
            _4641 = _4636;
        default:
            _4641 = _4640;
        endcase
    end
    assign _4671 = _4641 == _1542;
    assign _4669 = _4175 == _2998;
    assign _4674 = _4669 ? _4673 : _4671;
    assign _4180 = f_act_en & _2805;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _4183 <= _1416;
        else
            _4183 <= _4180;
    end
    assign _4179 = _162[2:2];
    assign _4184 = _4179 ? _4183 : f_eng_push;
    assign _4675 = _4184 ? _4674 : _911;
    assign _4175 = _162[1:0];
    assign _4177 = _4175 == _3801;
    assign _4178 = _2922 | _4177;
    assign _4677 = _4178 ? _1416 : _4675;
    assign _159 = _4677;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _911 <= _1416;
        else
            _911 <= _159;
    end
    assign _4684 = _4683 ^ _166;
    assign _4685 = _4684 & _164;
    assign _4687 = _4685 == _1542;
    assign _4678 = ~ _329;
    assign _4688 = _4678 & _4687;
    assign _4690 = _4688 ? _2844 : _908;
    assign _4691 = _1913 ? _4690 : _908;
    assign _4692 = _2607 ? _908 : _4691;
    assign _4693 = _1904 ? _4692 : _908;
    assign _4695 = _2558 ? _1416 : _4693;
    assign _4697 = _2556 ? _1416 : _4695;
    assign _160 = _4697;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _908 <= _1416;
        else
            _908 <= _160;
    end
    assign _162 = host_crc_cfg;
    assign _902 = _162[1:0];
    assign _904 = _902 == _3801;
    assign _905 = ~ _904;
    assign _912 = _905 ? _911 : _908;
    assign _164 = host_lane1_sync_mask;
    assign _166 = host_lane1_sync;
    assign _4735 = g_crc[31:16];
    assign _4736 = _4735 ^ _166;
    assign _4737 = _4736 & _164;
    assign _4739 = _4737 == _1542;
    assign _4710 = _2598 == _4709;
    assign _4711 = ~ _4710;
    assign _4713 = _4704 ? _4712 : g_crc_bad;
    assign _4714 = _1913 ? _4713 : g_crc_bad;
    assign _4715 = _2607 ? g_crc_bad : _4714;
    assign _4716 = _1904 ? _4715 : g_crc_bad;
    assign _4718 = _2558 ? _1416 : _4716;
    assign _167 = _4718;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            g_crc_bad <= _1416;
        else
            g_crc_bad <= _167;
    end
    assign _4712 = g_crc_bad | _4711;
    assign _4729 = ~ _4712;
    assign _4727 = 6'b000001;
    assign _4728 = g_left == _4727;
    assign _4730 = _4728 ? _4729 : _901;
    assign _4731 = _4704 ? _4730 : _901;
    assign _4732 = _1913 ? _4731 : _901;
    assign _4733 = _2607 ? _901 : _4732;
    assign _4734 = _1904 ? _4733 : _901;
    assign _4722 = ~ _2556;
    assign _4720 = ~ _2558;
    assign _4719 = g_rx_push & _329;
    assign _4721 = _4719 & _4720;
    assign _4723 = _4721 & _4722;
    assign _168 = _4723;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            g_resid_chk <= _1416;
        else
            g_resid_chk <= _168;
    end
    assign _4740 = g_resid_chk ? _4739 : _4734;
    assign _4742 = _2558 ? _1416 : _4740;
    assign _4744 = _2556 ? _1416 : _4742;
    assign _169 = _4744;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _901 <= _1416;
        else
            _901 <= _169;
    end
    assign _4748 = _2546 ? _2844 : _4746;
    assign _4746 = _2512 ? _2844 : _893;
    assign _4749 = _2233 ? _4748 : _4746;
    assign _4751 = _2497 ? _1416 : _4749;
    assign _4753 = _2495 ? _1416 : _4751;
    assign _170 = _4753;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _893 <= _1416;
        else
            _893 <= _170;
    end
    assign _4760 = _4759 ^ _175;
    assign _4761 = _4760 & _173;
    assign _4763 = _4761 == _1542;
    assign _4754 = ~ _385;
    assign _4764 = _4754 & _4763;
    assign _4766 = _4764 ? _2844 : _890;
    assign _4767 = _2242 ? _4766 : _890;
    assign _4768 = _2546 ? _890 : _4767;
    assign _4769 = _2233 ? _4768 : _890;
    assign _4771 = _2497 ? _1416 : _4769;
    assign _4773 = _2495 ? _1416 : _4771;
    assign _171 = _4773;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _890 <= _1416;
        else
            _890 <= _171;
    end
    assign _173 = host_lane0_sync_mask;
    assign _175 = host_lane0_sync;
    assign _4811 = g_crc_0[31:16];
    assign _4812 = _4811 ^ _175;
    assign _4813 = _4812 & _173;
    assign _4815 = _4813 == _1542;
    assign _4786 = _2537 == _4785;
    assign _4787 = ~ _4786;
    assign _4789 = _4780 ? _4788 : g_crc_bad_0;
    assign _4790 = _2242 ? _4789 : g_crc_bad_0;
    assign _4791 = _2546 ? g_crc_bad_0 : _4790;
    assign _4792 = _2233 ? _4791 : g_crc_bad_0;
    assign _4794 = _2497 ? _1416 : _4792;
    assign _176 = _4794;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            g_crc_bad_0 <= _1416;
        else
            g_crc_bad_0 <= _176;
    end
    assign _4788 = g_crc_bad_0 | _4787;
    assign _4805 = ~ _4788;
    assign _4804 = g_left_0 == _4727;
    assign _4806 = _4804 ? _4805 : _887;
    assign _4807 = _4780 ? _4806 : _887;
    assign _4808 = _2242 ? _4807 : _887;
    assign _4809 = _2546 ? _887 : _4808;
    assign _4810 = _2233 ? _4809 : _887;
    assign _4798 = ~ _2495;
    assign _4796 = ~ _2497;
    assign _4795 = g_rx_push_0 & _385;
    assign _4797 = _4795 & _4796;
    assign _4799 = _4797 & _4798;
    assign _177 = _4799;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            g_resid_chk_0 <= _1416;
        else
            g_resid_chk_0 <= _177;
    end
    assign _4816 = g_resid_chk_0 ? _4815 : _4810;
    assign _4818 = _2497 ? _1416 : _4816;
    assign _4820 = _2495 ? _1416 : _4818;
    assign _178 = _4820;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _887 <= _1416;
        else
            _887 <= _178;
    end
    assign _180 = host_match_addr;
    assign _878 = f_rx_sr[7:1];
    assign _879 = _878 == _180;
    assign _876 = f_rx_sr[7:7];
    assign _874 = f_rx_sr[6:6];
    assign _872 = f_rx_sr[5:5];
    assign _870 = f_rx_sr[4:4];
    assign _868 = f_rx_sr[3:3];
    assign _866 = f_rx_sr[2:2];
    assign _864 = f_rx_sr[1:1];
    assign _863 = f_rx_sr[0:0];
    assign _865 = _863 ^ _864;
    assign _867 = _865 ^ _866;
    assign _869 = _867 ^ _868;
    assign _871 = _869 ^ _870;
    assign _873 = _871 ^ _872;
    assign _875 = _873 ^ _874;
    assign f_flag6 = _875 ^ _876;
    assign _861 = 6'b100000;
    assign _4858 = f_rx_used + _4727;
    assign _4856 = f_rx_used - _4727;
    assign _4859 = _3587 ? _4858 : _4856;
    assign _4852 = f_rx_rc - _4727;
    assign _4853 = _3601 ? _4852 : f_rx_rc;
    assign _4848 = ~ _307;
    assign _4842 = ~ f_eng_push;
    assign _4843 = _4654 & _4842;
    assign _4831 = _4654 & f_eng_push;
    assign _4830 = _4829 | _4654;
    assign _4832 = _2742 ? _4831 : _4830;
    assign _4825 = ~ _2742;
    assign _4826 = _4825 & _4654;
    assign _4833 = f_eng_wait ? _4832 : _4826;
    assign _4822 = ~ f_eng_push;
    assign _4821 = ~ f_eng_wait;
    assign _4823 = _4821 & _4822;
    assign _4824 = _307 | _4823;
    assign _4835 = _4824 ? _1416 : _4833;
    assign _181 = _4835;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _4829 <= _1416;
        else
            _4829 <= _181;
    end
    assign _4844 = _4829 | _4843;
    assign _4841 = f_eng_wait & _2742;
    assign _4845 = _4841 & _4844;
    assign _4838 = ~ f_eng_push;
    assign _4839 = _4838 | _2742;
    assign _4650 = f_w_rx_pin[1:1];
    assign _4648 = ~ f_entry_now;
    assign _4649 = _2715 & _4648;
    assign _4651 = _4649 & _4650;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _4654 <= _1416;
        else
            _4654 <= _4651;
    end
    assign _4836 = ~ f_eng_wait;
    assign _4837 = _4836 & _4654;
    assign _4840 = _4837 & _4839;
    assign _4846 = _4840 | _4845;
    assign _182 = _4846;
    assign _4849 = _182 & _4848;
    assign _4847 = ~ _305;
    assign _4850 = _4847 | _4849;
    assign _4861 = _4850 ? _4860 : _4853;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _4864 <= _2014;
        else
            _4864 <= _4861;
    end
    assign f_rx_rc = _4864;
    assign _3583 = f_rx_rc == _2014;
    assign _3600 = ~ _3583;
    assign _185 = host_rx_pop;
    assign _3601 = _185 & _3600;
    assign _3586 = ~ _307;
    assign _3584 = ~ _862;
    assign _4871 = ~ _4870;
    assign _4867 = f_eng_wait | f_eng_push;
    assign _4865 = _2652 | _2655;
    assign _4866 = _2620 | _4865;
    assign _4868 = _4866 | _4867;
    assign _4872 = _4868 & _4871;
    assign f_rx_push = _4872;
    assign _3585 = f_rx_push & _3584;
    assign _3587 = _3585 & _3586;
    assign _4854 = _3587 ^ _3601;
    assign _4860 = _4854 ? _4859 : f_rx_used;
    assign _4873 = _307 ? _4853 : _4860;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _4876 <= _2014;
        else
            _4876 <= _4873;
    end
    assign f_rx_used = _4876;
    assign _862 = f_rx_used == _861;
    assign _858 = f_rx_sr[0:0];
    assign _4896 = f_tx_sr[7:1];
    assign _4897 = { vdd,
                     _4896 };
    assign _4892 = f_tx_sr[7:4];
    assign _4893 = { _1654,
                     _4892 };
    assign _4889 = f_tx_sr[7:2];
    assign _4890 = { _2998,
                     _4889 };
    assign _4886 = f_tx_sr[7:1];
    assign _4887 = { vdd,
                     _4886 };
    assign _3863 = f_w_rx_pin[1:0];
    assign _3861 = f_w_rx_op == _3801;
    assign _3864 = _3861 ? _3863 : _3801;
    always @* begin
        case (_3864)
        0:
            _4895 = _4887;
        1:
            _4895 = _4890;
        2:
            _4895 = _4893;
        default:
            _4895 = _1590;
        endcase
    end
    assign _4898 = f_entry_now ? _4897 : _4895;
    assign _4884 = _4467[7:7];
    assign _4883 = _4467[6:6];
    assign _4882 = _4467[5:5];
    assign _4881 = _4467[4:4];
    assign _4880 = _4467[3:3];
    assign _4879 = _4467[2:2];
    assign _4878 = _4467[1:1];
    assign _4877 = _4467[0:0];
    assign _4885 = { _4877,
                     _4878,
                     _4879,
                     _4880,
                     _4881,
                     _4882,
                     _4883,
                     _4884 };
    assign _4467 = f_tx_empty ? _1590 : _4465;
    always @* begin
        case (f_a_tx_op)
        0:
            _4899 = f_tx_sr;
        1:
            _4899 = _4467;
        2:
            _4899 = _4885;
        default:
            _4899 = _4898;
        endcase
    end
    assign _4900 = f_act_en ? _4899 : f_tx_sr;
    assign _188 = _4900;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            f_tx_sr <= _1592;
        else
            f_tx_sr <= _188;
    end
    assign _854 = f_tx_sr[0:0];
    assign _190 = host_cnt_b;
    assign _4913 = _848 + _2645;
    assign _192 = host_cnt_a;
    assign _194 = host_cnt_updown;
    assign _4914 = _194 ? _4913 : _192;
    assign _4911 = _848 - _2645;
    assign _4907 = _2797[30:29];
    assign _4906 = _585[30:29];
    assign _4908 = _2017 ? _4907 : _4906;
    assign _4904 = _992[99:98];
    assign _4903 = _986[99:98];
    assign _4902 = _980[99:98];
    assign _4901 = _487[99:98];
    always @* begin
        case (f_winner)
        0:
            _4905 = _4901;
        1:
            _4905 = _4902;
        2:
            _4905 = _4903;
        default:
            _4905 = _4904;
        endcase
    end
    assign _4909 = f_entry_now ? _4908 : _4905;
    always @* begin
        case (_4909)
        0:
            _4915 = _848;
        1:
            _4915 = _4911;
        2:
            _4915 = _4914;
        default:
            _4915 = _190;
        endcase
    end
    assign _4916 = f_act_en ? _4915 : _848;
    assign _195 = _4916;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _848 <= _1592;
        else
            _848 <= _195;
    end
    assign _850 = _848 == _1592;
    assign f_tx_head_mark = _4464[8:8];
    assign _4923 = ~ f_tx_empty;
    assign _4925 = _4923 & f_tx_head_mark;
    assign _4920 = f_a_tx_op == _1584;
    assign _4918 = f_a_tx_op == _1583;
    assign _4921 = _4918 | _4920;
    assign _4922 = f_act_en & _4921;
    assign _4926 = _4922 ? _4925 : f_tx_last;
    assign _196 = _4926;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            f_tx_last <= _1416;
        else
            f_tx_last <= _196;
    end
    assign _1123 = _980[62:62];
    assign _1122 = _1120 == _1699;
    assign _1124 = _1122 & _1123;
    assign _1125 = _1124 & f_tx_last;
    assign _1126 = ~ _1125;
    assign _1120 = _980[61:58];
    always @* begin
        case (_1120)
        0:
            _1127 = _1126;
        1:
            _1127 = _850;
        2:
            _1127 = _854;
        3:
            _1127 = _858;
        4:
            _1127 = f_tx_empty;
        5:
            _1127 = _862;
        6:
            _1127 = f_flag6;
        7:
            _1127 = _879;
        8:
            _1127 = _884;
        9:
            _1127 = _887;
        10:
            _1127 = _890;
        11:
            _1127 = _893;
        12:
            _1127 = _898;
        13:
            _1127 = _901;
        14:
            _1127 = _912;
        default:
            _1127 = _915;
        endcase
    end
    assign _1128 = _1127 ^ _1123;
    assign _1115 = _980[57:42];
    assign _1117 = _1115 == _1413;
    assign _1105 = f_shadow1[105:90];
    assign _1103 = _261[105:90];
    assign _1102 = _482[105:90];
    assign _1100 = f_beat_r == _2516;
    assign _1101 = f_in_fetch & _1100;
    assign _1104 = _1101 ? _1103 : _1102;
    assign _1106 = _546 ? _1105 : _1104;
    assign _1107 = { gnd,
                     _1106 };
    assign _1108 = _1107 + _1088;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _1111 <= _1497;
        else
            _1111 <= _1108;
    end
    assign _1112 = _1111 < _1028;
    assign _1113 = ~ _1112;
    assign _1095 = _980[41:26];
    assign _1097 = _1095 == _1542;
    assign _1088 = { _1474,
                     _1087 };
    assign _1038 = f_shadow1[89:74];
    assign _1033 = _261[89:74];
    assign _1032 = _482[89:74];
    assign _1030 = f_beat_r == _2516;
    assign _1031 = f_in_fetch & _1030;
    assign _1034 = _1031 ? _1033 : _1032;
    assign _1039 = _546 ? _1038 : _1034;
    assign _1040 = { gnd,
                     _1039 };
    assign _1089 = _1040 + _1088;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _1092 <= _1497;
        else
            _1092 <= _1089;
    end
    assign _1028 = { gnd,
                     _1025 };
    assign _1093 = _1028 < _1092;
    assign _1094 = ~ _1093;
    assign _1098 = _1094 | _1097;
    assign _1114 = _1098 & _1113;
    assign _4949 = { _1431,
                     _4948 };
    assign _4943 = _533 + _6236;
    assign _4939 = _533 == _1413;
    assign _4940 = ~ _4939;
    assign _4941 = f_tick & _4940;
    assign _4944 = _4941 ? _4943 : _533;
    assign _4936 = f_a_rst[2:2];
    assign _4937 = f_act_en & _4936;
    assign _4950 = _4937 ? _4949 : _4944;
    assign _4952 = _2922 ? _1542 : _4950;
    assign _197 = _4952;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _533 <= _1542;
        else
            _533 <= _197;
    end
    assign _1392 = _1362[0:0];
    assign _1394 = _1392 ? _796 : _1424;
    assign _1389 = _1362[1:1];
    assign _1391 = _1389 ? _770 : _1424;
    assign _1395 = _1391 < _1394;
    assign _1396 = _1395 ? _1394 : _1391;
    assign _1384 = _1362[2:2];
    assign _1386 = _1384 ? _742 : _1424;
    assign _1381 = _1362[3:3];
    assign _1383 = _1381 ? _716 : _1424;
    assign _1387 = _1383 < _1386;
    assign _1388 = _1387 ? _1386 : _1383;
    assign _1397 = _1388 < _1396;
    assign _1398 = _1397 ? _1396 : _1388;
    assign _1374 = _1362[4:4];
    assign _1376 = _1374 ? _686 : _1424;
    assign _1371 = _1362[5:5];
    assign _1373 = _1371 ? _660 : _1424;
    assign _1377 = _1373 < _1376;
    assign _1378 = _1377 ? _1376 : _1373;
    assign _1366 = _1362[6:6];
    assign _1368 = _1366 ? _632 : _1424;
    assign _4953 = f_pf_got[1:0];
    assign _4955 = _4953 == _2998;
    assign _4956 = f_pf_infl & _4955;
    assign _4957 = _4956 ? _261 : f_shadow3;
    assign _198 = _4957;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            f_shadow3 <= _475;
        else
            f_shadow3 <= _198;
    end
    assign _1360 = f_pf_infl ? _261 : f_shadow3;
    assign _1361 = _1360[39:32];
    assign _1352 = _261[39:32];
    assign _1351 = _476[39:32];
    assign _1349 = f_beat_r == _2517;
    assign _1350 = f_in_fetch & _1349;
    assign _1353 = _1350 ? _1352 : _1351;
    assign _1362 = _546 ? _1361 : _1353;
    assign _1363 = _1362[7:7];
    assign _1365 = _1363 ? _606 : _1424;
    assign _1369 = _1365 < _1368;
    assign _1370 = _1369 ? _1368 : _1365;
    assign _1379 = _1370 < _1378;
    assign _1380 = _1379 ? _1378 : _1370;
    assign _1399 = _1380 < _1398;
    assign _1400 = _1399 ? _1398 : _1380;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            f_adjage3 <= _1424;
        else
            f_adjage3 <= _1400;
    end
    assign _1245 = _1215[0:0];
    assign _1247 = _1245 ? _796 : _1424;
    assign _1242 = _1215[1:1];
    assign _1244 = _1242 ? _770 : _1424;
    assign _1248 = _1244 < _1247;
    assign _1249 = _1248 ? _1247 : _1244;
    assign _1237 = _1215[2:2];
    assign _1239 = _1237 ? _742 : _1424;
    assign _1234 = _1215[3:3];
    assign _1236 = _1234 ? _716 : _1424;
    assign _1240 = _1236 < _1239;
    assign _1241 = _1240 ? _1239 : _1236;
    assign _1250 = _1241 < _1249;
    assign _1251 = _1250 ? _1249 : _1241;
    assign _1227 = _1215[4:4];
    assign _1229 = _1227 ? _686 : _1424;
    assign _1224 = _1215[5:5];
    assign _1226 = _1224 ? _660 : _1424;
    assign _1230 = _1226 < _1229;
    assign _1231 = _1230 ? _1229 : _1226;
    assign _1219 = _1215[6:6];
    assign _1221 = _1219 ? _632 : _1424;
    assign _1214 = f_shadow2[55:48];
    assign _1212 = _261[55:48];
    assign _4958 = f_pf_got[1:0];
    assign _4960 = _4958 == _1584;
    assign _4961 = f_pf_infl & _4960;
    assign _4962 = _4961 ? _261 : f_shadow2;
    assign _199 = _4962;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            f_shadow2 <= _475;
        else
            f_shadow2 <= _199;
    end
    assign _4965 = f_beat_r == _2893;
    assign _4966 = _4965 ? _261 : _479;
    assign _4967 = _546 ? f_shadow2 : _4966;
    assign _4963 = _471 == _1583;
    assign _4968 = _4963 ? _4967 : _479;
    assign _200 = _4968;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _479 <= _475;
        else
            _479 <= _200;
    end
    assign _1211 = _479[55:48];
    assign _1209 = f_beat_r == _2893;
    assign _1210 = f_in_fetch & _1209;
    assign _1213 = _1210 ? _1212 : _1211;
    assign _1215 = _546 ? _1214 : _1213;
    assign _1216 = _1215[7:7];
    assign _1218 = _1216 ? _606 : _1424;
    assign _1222 = _1218 < _1221;
    assign _1223 = _1222 ? _1221 : _1218;
    assign _1232 = _1223 < _1231;
    assign _1233 = _1232 ? _1231 : _1223;
    assign _1252 = _1233 < _1251;
    assign _1253 = _1252 ? _1251 : _1233;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            f_adjage2 <= _1424;
        else
            f_adjage2 <= _1253;
    end
    assign _1079 = _1049[0:0];
    assign _1081 = _1079 ? _796 : _1424;
    assign _1076 = _1049[1:1];
    assign _1078 = _1076 ? _770 : _1424;
    assign _1082 = _1078 < _1081;
    assign _1083 = _1082 ? _1081 : _1078;
    assign _1071 = _1049[2:2];
    assign _1073 = _1071 ? _742 : _1424;
    assign _1068 = _1049[3:3];
    assign _1070 = _1068 ? _716 : _1424;
    assign _1074 = _1070 < _1073;
    assign _1075 = _1074 ? _1073 : _1070;
    assign _1084 = _1075 < _1083;
    assign _1085 = _1084 ? _1083 : _1075;
    assign _1061 = _1049[4:4];
    assign _1063 = _1061 ? _686 : _1424;
    assign _1058 = _1049[5:5];
    assign _1060 = _1058 ? _660 : _1424;
    assign _1064 = _1060 < _1063;
    assign _1065 = _1064 ? _1063 : _1060;
    assign _1053 = _1049[6:6];
    assign _1055 = _1053 ? _632 : _1424;
    assign _1048 = f_shadow1[71:64];
    assign _1046 = _261[71:64];
    assign _4969 = f_pf_got[1:0];
    assign _4971 = _4969 == _1583;
    assign _4972 = f_pf_infl & _4971;
    assign _4973 = _4972 ? _261 : f_shadow1;
    assign _201 = _4973;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            f_shadow1 <= _475;
        else
            f_shadow1 <= _201;
    end
    assign _4976 = f_beat_r == _2516;
    assign _4977 = _4976 ? _261 : _482;
    assign _4978 = _546 ? f_shadow1 : _4977;
    assign _4974 = _471 == _1583;
    assign _4979 = _4974 ? _4978 : _482;
    assign _202 = _4979;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _482 <= _475;
        else
            _482 <= _202;
    end
    assign _1045 = _482[71:64];
    assign _1043 = f_beat_r == _2516;
    assign _1044 = f_in_fetch & _1043;
    assign _1047 = _1044 ? _1046 : _1045;
    assign _1049 = _546 ? _1048 : _1047;
    assign _1050 = _1049[7:7];
    assign _1052 = _1050 ? _606 : _1424;
    assign _1056 = _1052 < _1055;
    assign _1057 = _1056 ? _1055 : _1052;
    assign _1066 = _1057 < _1065;
    assign _1067 = _1066 ? _1065 : _1057;
    assign _1086 = _1067 < _1085;
    assign _1087 = _1086 ? _1085 : _1067;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            f_adjage1 <= _1424;
        else
            f_adjage1 <= _1087;
    end
    assign _794 = { _3801,
                    f_tick };
    assign _791 = f_tage0 + _2547;
    assign _4981 = _471 == _1584;
    assign _4983 = _4981 ? _1424 : f_tage0;
    assign _4980 = _471 == _1583;
    assign _4984 = _4980 ? _795 : _4983;
    assign _203 = _4984;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            f_tage0 <= _1424;
        else
            f_tage0 <= _203;
    end
    assign _786 = f_tage0 == _2887;
    assign _787 = ~ _786;
    assign _781 = f_changed[0:0];
    assign _788 = _781 & _787;
    assign _789 = _788 & f_tick;
    assign _792 = _789 ? _791 : f_tage0;
    assign _778 = f_changed[0:0];
    assign _779 = ~ _778;
    assign _777 = f_chg_now[0:0];
    assign _780 = _777 & _779;
    assign _795 = _780 ? _794 : _792;
    assign _774 = f_changed_all[0:0];
    assign _775 = f_in_fetch & _774;
    assign _796 = _775 ? _795 : _1424;
    assign _772 = _567[0:0];
    assign _797 = _772 ? _796 : _1424;
    assign _768 = { _3801,
                    f_tick };
    assign _765 = f_tage1 + _2547;
    assign _4986 = _471 == _1584;
    assign _4988 = _4986 ? _1424 : f_tage1;
    assign _4985 = _471 == _1583;
    assign _4989 = _4985 ? _769 : _4988;
    assign _204 = _4989;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            f_tage1 <= _1424;
        else
            f_tage1 <= _204;
    end
    assign _760 = f_tage1 == _2887;
    assign _761 = ~ _760;
    assign _755 = f_changed[1:1];
    assign _762 = _755 & _761;
    assign _763 = _762 & f_tick;
    assign _766 = _763 ? _765 : f_tage1;
    assign _752 = f_changed[1:1];
    assign _753 = ~ _752;
    assign _751 = f_chg_now[1:1];
    assign _754 = _751 & _753;
    assign _769 = _754 ? _768 : _766;
    assign _748 = f_changed_all[1:1];
    assign _749 = f_in_fetch & _748;
    assign _770 = _749 ? _769 : _1424;
    assign _746 = _567[1:1];
    assign _771 = _746 ? _770 : _1424;
    assign _798 = _771 < _797;
    assign _799 = _798 ? _797 : _771;
    assign _740 = { _3801,
                    f_tick };
    assign _737 = f_tage2 + _2547;
    assign _4991 = _471 == _1584;
    assign _4993 = _4991 ? _1424 : f_tage2;
    assign _4990 = _471 == _1583;
    assign _4994 = _4990 ? _741 : _4993;
    assign _205 = _4994;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            f_tage2 <= _1424;
        else
            f_tage2 <= _205;
    end
    assign _732 = f_tage2 == _2887;
    assign _733 = ~ _732;
    assign _727 = f_changed[2:2];
    assign _734 = _727 & _733;
    assign _735 = _734 & f_tick;
    assign _738 = _735 ? _737 : f_tage2;
    assign _724 = f_changed[2:2];
    assign _725 = ~ _724;
    assign _723 = f_chg_now[2:2];
    assign _726 = _723 & _725;
    assign _741 = _726 ? _740 : _738;
    assign _720 = f_changed_all[2:2];
    assign _721 = f_in_fetch & _720;
    assign _742 = _721 ? _741 : _1424;
    assign _718 = _567[2:2];
    assign _743 = _718 ? _742 : _1424;
    assign _714 = { _3801,
                    f_tick };
    assign _711 = f_tage3 + _2547;
    assign _4996 = _471 == _1584;
    assign _4998 = _4996 ? _1424 : f_tage3;
    assign _4995 = _471 == _1583;
    assign _4999 = _4995 ? _715 : _4998;
    assign _206 = _4999;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            f_tage3 <= _1424;
        else
            f_tage3 <= _206;
    end
    assign _706 = f_tage3 == _2887;
    assign _707 = ~ _706;
    assign _701 = f_changed[3:3];
    assign _708 = _701 & _707;
    assign _709 = _708 & f_tick;
    assign _712 = _709 ? _711 : f_tage3;
    assign _698 = f_changed[3:3];
    assign _699 = ~ _698;
    assign _697 = f_chg_now[3:3];
    assign _700 = _697 & _699;
    assign _715 = _700 ? _714 : _712;
    assign _694 = f_changed_all[3:3];
    assign _695 = f_in_fetch & _694;
    assign _716 = _695 ? _715 : _1424;
    assign _692 = _567[3:3];
    assign _717 = _692 ? _716 : _1424;
    assign _744 = _717 < _743;
    assign _745 = _744 ? _743 : _717;
    assign _800 = _745 < _799;
    assign _801 = _800 ? _799 : _745;
    assign _684 = { _3801,
                    f_tick };
    assign _681 = f_tage4 + _2547;
    assign _5001 = _471 == _1584;
    assign _5003 = _5001 ? _1424 : f_tage4;
    assign _5000 = _471 == _1583;
    assign _5004 = _5000 ? _685 : _5003;
    assign _207 = _5004;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            f_tage4 <= _1424;
        else
            f_tage4 <= _207;
    end
    assign _676 = f_tage4 == _2887;
    assign _677 = ~ _676;
    assign _671 = f_changed[4:4];
    assign _678 = _671 & _677;
    assign _679 = _678 & f_tick;
    assign _682 = _679 ? _681 : f_tage4;
    assign _668 = f_changed[4:4];
    assign _669 = ~ _668;
    assign _667 = f_chg_now[4:4];
    assign _670 = _667 & _669;
    assign _685 = _670 ? _684 : _682;
    assign _664 = f_changed_all[4:4];
    assign _665 = f_in_fetch & _664;
    assign _686 = _665 ? _685 : _1424;
    assign _662 = _567[4:4];
    assign _687 = _662 ? _686 : _1424;
    assign _658 = { _3801,
                    f_tick };
    assign _655 = f_tage5 + _2547;
    assign _5006 = _471 == _1584;
    assign _5008 = _5006 ? _1424 : f_tage5;
    assign _5005 = _471 == _1583;
    assign _5009 = _5005 ? _659 : _5008;
    assign _208 = _5009;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            f_tage5 <= _1424;
        else
            f_tage5 <= _208;
    end
    assign _650 = f_tage5 == _2887;
    assign _651 = ~ _650;
    assign _645 = f_changed[5:5];
    assign _652 = _645 & _651;
    assign _653 = _652 & f_tick;
    assign _656 = _653 ? _655 : f_tage5;
    assign _642 = f_changed[5:5];
    assign _643 = ~ _642;
    assign _641 = f_chg_now[5:5];
    assign _644 = _641 & _643;
    assign _659 = _644 ? _658 : _656;
    assign _638 = f_changed_all[5:5];
    assign _639 = f_in_fetch & _638;
    assign _660 = _639 ? _659 : _1424;
    assign _636 = _567[5:5];
    assign _661 = _636 ? _660 : _1424;
    assign _688 = _661 < _687;
    assign _689 = _688 ? _687 : _661;
    assign _630 = { _3801,
                    f_tick };
    assign _627 = f_tage6 + _2547;
    assign _5011 = _471 == _1584;
    assign _5013 = _5011 ? _1424 : f_tage6;
    assign _5010 = _471 == _1583;
    assign _5014 = _5010 ? _631 : _5013;
    assign _209 = _5014;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            f_tage6 <= _1424;
        else
            f_tage6 <= _209;
    end
    assign _622 = f_tage6 == _2887;
    assign _623 = ~ _622;
    assign _617 = f_changed[6:6];
    assign _624 = _617 & _623;
    assign _625 = _624 & f_tick;
    assign _628 = _625 ? _627 : f_tage6;
    assign _614 = f_changed[6:6];
    assign _615 = ~ _614;
    assign _613 = f_chg_now[6:6];
    assign _616 = _613 & _615;
    assign _631 = _616 ? _630 : _628;
    assign _610 = f_changed_all[6:6];
    assign _611 = f_in_fetch & _610;
    assign _632 = _611 ? _631 : _1424;
    assign _608 = _567[6:6];
    assign _633 = _608 ? _632 : _1424;
    assign _604 = { _3801,
                    f_tick };
    assign _601 = f_tage7 + _2547;
    assign _5016 = _471 == _1584;
    assign _5018 = _5016 ? _1424 : f_tage7;
    assign _5015 = _471 == _1583;
    assign _5019 = _5015 ? _605 : _5018;
    assign _210 = _5019;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            f_tage7 <= _1424;
        else
            f_tage7 <= _210;
    end
    assign _582 = f_tage7 == _2887;
    assign _583 = ~ _582;
    assign _577 = f_changed[7:7];
    assign _584 = _577 & _583;
    assign _599 = _584 & f_tick;
    assign _602 = _599 ? _601 : f_tage7;
    assign _574 = f_changed[7:7];
    assign _575 = ~ _574;
    assign _573 = f_chg_now[7:7];
    assign _576 = _573 & _575;
    assign _605 = _576 ? _604 : _602;
    assign _570 = f_changed_all[7:7];
    assign _571 = f_in_fetch & _570;
    assign _606 = _571 ? _605 : _1424;
    assign _566 = f_shadow0[87:80];
    assign _564 = _261[87:80];
    assign _5026 = f_shadow0[63:0];
    assign _5025 = _485[63:0];
    assign _5027 = _2703 ? _5026 : _5025;
    assign _5024 = f_shadow0[127:64];
    assign _5028 = { _5024,
                     _5027 };
    assign _5022 = f_beat_r == _2547;
    assign _5023 = _5022 ? _261 : _485;
    assign _5029 = _546 ? _5028 : _5023;
    assign _5020 = _471 == _1583;
    assign _5030 = _5020 ? _5029 : _485;
    assign _211 = _5030;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _485 <= _475;
        else
            _485 <= _211;
    end
    assign _563 = _485[87:80];
    assign _561 = f_beat_r == _2547;
    assign _562 = f_in_fetch & _561;
    assign _565 = _562 ? _564 : _563;
    assign _567 = _546 ? _566 : _565;
    assign _568 = _567[7:7];
    assign _607 = _568 ? _606 : _1424;
    assign _634 = _607 < _633;
    assign _635 = _634 ? _633 : _607;
    assign _690 = _635 < _689;
    assign _691 = _690 ? _689 : _635;
    assign _802 = _691 < _801;
    assign _803 = _802 ? _801 : _691;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            f_adjage0 <= _1424;
        else
            f_adjage0 <= _803;
    end
    always @* begin
        case (f_winner)
        0:
            _4946 = f_adjage0;
        1:
            _4946 = f_adjage1;
        2:
            _4946 = f_adjage2;
        default:
            _4946 = f_adjage3;
        endcase
    end
    assign _4948 = f_entry_now ? _1424 : _4946;
    assign _6184 = { _1431,
                     _4948 };
    assign _6181 = _530 + _6236;
    assign _6177 = _530 == _1413;
    assign _6178 = ~ _6177;
    assign _596 = 9'b111111111;
    assign _597 = _589 == _596;
    assign _594 = 6'b111111;
    assign _593 = _589[5:0];
    assign _595 = _593 == _594;
    assign _588 = 9'b000000000;
    assign _5031 = 9'b000000001;
    assign _5032 = _589 + _5031;
    assign _5034 = _2922 ? _588 : _5032;
    assign _212 = _5034;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _589 <= _588;
        else
            _589 <= _212;
    end
    assign _590 = _589[2:0];
    assign _592 = _590 == _2887;
    assign _586 = _585[63:62];
    always @* begin
        case (_586)
        0:
            f_tick = vdd;
        1:
            f_tick = _592;
        2:
            f_tick = _595;
        default:
            f_tick = _597;
        endcase
    end
    assign _6179 = f_tick & _6178;
    assign _6182 = _6179 ? _6181 : _530;
    assign _5040 = f_pf_got + _2547;
    assign _5041 = f_pf_infl ? _5040 : f_pf_got;
    assign _5043 = _4145 ? _1424 : _5041;
    assign _5044 = _5038 ? _1424 : _5043;
    assign _213 = _5044;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            f_pf_got <= _1424;
        else
            f_pf_got <= _213;
    end
    assign _6169 = f_pf_got[1:0];
    assign _6171 = _6169 == _3801;
    assign _6158 = _2017 & f_fetch_rd;
    assign _2434 = f_pf_n[2:2];
    assign _2435 = ~ _2434;
    assign _2429 = ~ _2419;
    assign _2426 = f_pkt_tx_req1 | _2407;
    assign _2427 = ~ _2426;
    assign _2423 = f_pkt_tx_req0 | _2381;
    assign _2424 = ~ _2423;
    assign _6154 = f_pkt_gh & _5366;
    assign _6152 = f_pkt_g1 & _2407;
    assign _2377 = ~ _2376;
    assign _2372 = ~ _2371;
    assign _6134 = ~ _417;
    assign _6135 = _422 & _6134;
    assign _6136 = _6135 | _2280;
    assign _6139 = _6136 ? _1583 : _1584;
    assign _6127 = ~ _2302;
    assign _6128 = _2294 & _6127;
    assign _6129 = _884 | _6128;
    assign _6130 = _6129 | _6119;
    assign _6132 = _6130 ? _1584 : _6126;
    assign _6113 = g_run_0 + _2547;
    assign _6110 = g_run_0 + _2547;
    assign _6106 = vdd == g_last_0;
    assign _6104 = g_run_0 == _1424;
    assign _6105 = ~ _6104;
    assign _6107 = _6105 & _6106;
    assign _6111 = _6107 ? _6110 : _2547;
    assign _6102 = _399 == _1584;
    assign _6114 = _6102 ? _6113 : _6111;
    assign _6115 = _6114 == _223;
    assign _6096 = g_run_0 + _2547;
    assign _6092 = gnd == g_last_0;
    assign _6090 = g_run_0 == _1424;
    assign _6091 = ~ _6090;
    assign _6093 = _6091 & _6092;
    assign _6097 = _6093 ? _6096 : _2547;
    assign _6088 = _399 == _1584;
    assign _6099 = _6088 ? _1424 : _6097;
    assign _6100 = _6099 == _223;
    assign _6116 = _2537 ? _6115 : _6100;
    assign _6117 = _2236 & _6116;
    assign _6118 = ~ _6117;
    assign _6084 = g_left_0 == _4727;
    assign _6082 = g_left_0 == _2014;
    assign _6085 = _4780 ? _6084 : _6082;
    assign _6077 = g_cnt_0 + _6236;
    assign _6078 = _6077 == _2255;
    assign _6075 = g_cnt_0 == _2255;
    assign _6079 = _2257 ? _6078 : _6075;
    assign _6073 = ~ _2546;
    assign _6074 = _2233 & _6073;
    assign _6080 = _6074 & _6079;
    assign _6086 = _6080 & _6085;
    assign _6119 = _6086 & _6118;
    assign _6121 = _6119 ? _2998 : _6072;
    assign _6123 = _2546 ? _3801 : _6121;
    assign _6069 = _2302 ? _6067 : _2998;
    assign _6063 = _2080 & _2078;
    assign _6065 = _6063 ? _1584 : g_mode_0;
    assign _6067 = _2282 ? _1584 : _6065;
    assign _6070 = _2294 ? _6069 : _6067;
    assign _5075 = _2302 ? _5074 : _5047;
    assign _5076 = _2294 ? _5075 : _5047;
    assign _214 = _5076;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _5047 <= _1416;
        else
            _5047 <= _214;
    end
    assign _5088 = ~ _5074;
    assign _5086 = ~ f_lane0_out;
    assign _5087 = _5074 ? f_lane0_out : _5086;
    always @* begin
        case (_413)
        0:
            _5089 = _5074;
        1:
            _5089 = _5087;
        2:
            _5089 = _5088;
        default:
            _5089 = _5074;
        endcase
    end
    assign _5090 = _2302 ? _5089 : _2844;
    assign _5091 = _2294 ? _5090 : f_lane0_out;
    assign _5083 = ~ _2293;
    assign _5080 = _413 == _1584;
    assign _5077 = ~ _422;
    assign _5078 = _2058 & _5077;
    assign _5081 = _5078 & _5080;
    assign _5082 = _5081 & _2232;
    assign _5084 = _5082 & _5083;
    assign _5092 = _5084 ? _5047 : _5091;
    assign _5094 = _2512 ? _2844 : _5092;
    assign _5096 = _2277 ? _2844 : _5094;
    assign _5098 = _2497 ? _2844 : _5096;
    assign _5100 = _2495 ? _2844 : _5098;
    assign _215 = _5100;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _215;
    end
    assign _2510 = _2071 == f_lane0_out;
    assign _2511 = ~ _2510;
    assign _2504 = _413 == _1584;
    assign _2505 = ~ _2504;
    assign _2501 = ~ _417;
    assign _217 = host_lane0_readback;
    assign _2498 = ~ _422;
    assign _2499 = _2058 & _2498;
    assign _2500 = _2499 & _217;
    assign _2502 = _2500 & _2501;
    assign _2506 = _2502 & _2505;
    assign _2507 = _2506 & _2232;
    assign _2512 = _2507 & _2511;
    assign _6072 = _2512 ? _3801 : _6070;
    assign _2210 = _2204 == _1542;
    assign _2207 = _2125 == _2204;
    assign _2198 = _411[15:2];
    assign _2199 = { _3801,
                     _2198 };
    assign _2195 = _411[15:1];
    assign _2196 = { _1416,
                     _2195 };
    assign _2200 = _2196 + _2199;
    assign _2192 = _411[15:1];
    assign _2193 = { _1416,
                     _2192 };
    assign _2190 = _422 & _2082;
    assign _2201 = _2190 ? _2200 : _2193;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _2204 <= _1542;
        else
            _2204 <= _2201;
    end
    assign _2205 = g_ph_0 == _2204;
    assign _2189 = ~ _2188;
    assign _2206 = _2189 & _2205;
    assign _2181 = ~ g_hoff_0;
    assign _2158 = _2155[17:0];
    assign _2154 = 19'b0000000000000000000;
    assign _2152 = _2092 + _2094;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _2155 <= _2154;
        else
            _2155 <= _2152;
    end
    assign _2156 = _2155[18:18];
    assign _2157 = ~ _2156;
    assign _2159 = { _2157,
                     _2158 };
    assign _2150 = _2142[17:0];
    assign _2148 = _2142[18:18];
    assign _2149 = ~ _2148;
    assign _2151 = { _2149,
                     _2150 };
    assign _2160 = _2151 < _2159;
    assign _2145 = _2142[17:0];
    assign _2140 = ~ _2120;
    assign _2139 = ~ _2138;
    assign _2141 = _2139 & _2140;
    assign _2135 = { gnd,
                     g_ph_0 };
    assign _2128 = g_ph_0 == _1542;
    assign _2129 = { _2128,
                     _2128 };
    assign _2130 = { _2129,
                     _2129 };
    assign _2131 = { _2130,
                     _2130 };
    assign _2132 = { _2131,
                     _2131 };
    assign _2133 = { _2132,
                     _2128 };
    assign _2126 = { gnd,
                     _2125 };
    assign _2134 = _2126 | _2133;
    assign _2119 = ~ _2118;
    assign _6059 = ~ g_hoff_0;
    assign _6056 = _2080 & _2078;
    assign _6057 = _6056 & _2082;
    assign _6058 = _6057 ? _2118 : g_hoff_0;
    assign _2184 = _2168 < g_ph_0;
    assign _2185 = ~ _2184;
    assign _2125 = g_ph_0 - _6236;
    assign _6042 = g_ph_0 + _6236;
    assign _6043 = _2188 ? _6042 : g_ph_0;
    assign _6044 = _2182 ? _2125 : _6043;
    assign _6046 = _2085 ? _1542 : _6044;
    assign _6048 = _6046 + _6236;
    assign _5132 = _5128 == _1497;
    assign _5124 = { gnd,
                     _411 };
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _5127 <= _1497;
        else
            _5127 <= _5124;
    end
    assign _5119 = 17'b00000000000000001;
    assign _5118 = { gnd,
                     _411 };
    assign _5120 = _5118 - _5119;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _5123 <= _1497;
        else
            _5123 <= _5120;
    end
    assign _219 = host_lane0_div_frac;
    assign _5136 = { gnd,
                     _219 };
    assign _5138 = _5137[7:0];
    assign _5139 = _5134 ? _5138 : _5109;
    assign _5140 = _5106 ? _5139 : _5109;
    assign _5142 = _2497 ? _1592 : _5140;
    assign _220 = _5142;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _5109 <= _1592;
        else
            _5109 <= _220;
    end
    assign _5135 = { gnd,
                     _5109 };
    assign _5137 = _5135 + _5136;
    assign _5143 = _5137[8:8];
    assign _5144 = _5134 ? _5143 : g_extra;
    assign _5145 = _5106 ? _5144 : g_extra;
    assign _5147 = _2497 ? _1416 : _5145;
    assign _221 = _5147;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            g_extra <= _1416;
        else
            g_extra <= _221;
    end
    assign _5128 = g_extra ? _5127 : _5123;
    assign _5114 = { gnd,
                     g_ph_0 };
    assign _5129 = _5114 == _5128;
    assign _5112 = ~ _2188;
    assign _5111 = ~ _2182;
    assign _5113 = _5111 & _5112;
    assign _5130 = _5113 & _5129;
    assign _5133 = _2085 ? _5132 : _5130;
    assign _5110 = ~ _417;
    assign _5134 = _5110 & _5133;
    assign _6050 = _5134 ? _1542 : _6048;
    assign _5105 = ~ _417;
    assign _6039 = ~ _2344;
    assign _6032 = _2376 ? _2844 : _2371;
    assign _2817 = ~ _2816;
    assign _2810 = g_bitpos_0 == _1424;
    assign _223 = host_lane0_stuff_len;
    assign _6021 = g_run_0 + _2547;
    assign _6022 = _2537 ? _6021 : _1424;
    assign _6017 = g_run_0 + _2547;
    assign _6013 = _2537 == g_last_0;
    assign _6011 = g_run_0 == _1424;
    assign _6012 = ~ _6011;
    assign _6014 = _6012 & _6013;
    assign _6018 = _6014 ? _6017 : _2547;
    assign _6009 = _399 == _1584;
    assign _6023 = _6009 ? _6022 : _6018;
    assign _6024 = _2546 ? _6007 : _6023;
    assign _6003 = g_run_0 + _2547;
    assign _6004 = _5074 ? _6003 : _1424;
    assign _5999 = g_run_0 + _2547;
    assign _5995 = _5074 == g_last_0;
    assign _5993 = g_run_0 == _1424;
    assign _5994 = ~ _5993;
    assign _5996 = _5994 & _5995;
    assign _6000 = _5996 ? _5999 : _2547;
    assign _5991 = _399 == _1584;
    assign _6005 = _5991 ? _6004 : _6000;
    assign _5163 = _5162 ? _5160 : g_lim;
    assign _5164 = g_len_cap ? _5163 : g_lim;
    assign _224 = _5164;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            g_lim <= _1592;
        else
            g_lim <= _224;
    end
    assign _2254 = { _1592,
                     g_lim };
    assign _226 = host_lane0_frame_bits;
    assign _4758 = g_sr[14:0];
    assign _4759 = { _4758,
                     _2537 };
    assign _5165 = _2242 ? _4759 : g_sr;
    assign _5166 = _2546 ? g_sr : _5165;
    assign _5167 = _2233 ? _5166 : g_sr;
    assign _5169 = _2497 ? _1542 : _5167;
    assign _227 = _5169;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            g_sr <= _1542;
        else
            g_sr <= _227;
    end
    assign _5155 = g_sr[3:0];
    assign _229 = host_lane0_len_max;
    assign _5156 = _229 < _5155;
    assign _5157 = _5156 ? _229 : _5155;
    assign _5159 = { _1416,
                     _5157,
                     _1424 };
    assign _5153 = { _3801,
                     _376 };
    assign _5160 = _5153 + _5159;
    assign _5161 = { _1592,
                     _5160 };
    assign _5162 = _5161 < _226;
    assign _5190 = _5162 ? _2844 : g_len_known;
    assign _5176 = g_cnt_0[5:0];
    assign _5177 = _5176 == _383;
    assign _5172 = g_cnt_0[15:6];
    assign _5174 = _5172 == _1428;
    assign _5170 = ~ _385;
    assign _231 = host_lane0_len_en;
    assign _5171 = _231 & _5170;
    assign _5175 = _5171 & _5174;
    assign _5178 = _5175 & _5177;
    assign _5180 = _5178 ? _2844 : g_len_cap;
    assign _5181 = _2257 ? _5180 : g_len_cap;
    assign _5182 = _2242 ? _5181 : g_len_cap;
    assign _5183 = _2546 ? g_len_cap : _5182;
    assign _5184 = _2233 ? _5183 : g_len_cap;
    assign _5186 = g_len_cap ? _1416 : _5184;
    assign _5188 = _2497 ? _1416 : _5186;
    assign _232 = _5188;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            g_len_cap <= _1416;
        else
            g_len_cap <= _232;
    end
    assign _5191 = g_len_cap ? _5190 : g_len_known;
    assign _5193 = _2497 ? _1416 : _5191;
    assign _233 = _5193;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            g_len_known <= _1416;
        else
            g_len_known <= _233;
    end
    assign _2255 = g_len_known ? _2254 : _226;
    assign _5983 = g_cnt_0 + _6236;
    assign _5984 = _2257 ? _5983 : _5981;
    assign _5985 = _2242 ? _5984 : _5981;
    assign _5958 = _2546 ? _5957 : _2537;
    assign _5071 = _5063[7:7];
    assign _5070 = _5063[6:6];
    assign _5069 = _5063[5:5];
    assign _5068 = _5063[4:4];
    assign _5067 = _5063[3:3];
    assign _5066 = _5063[2:2];
    assign _5065 = _5063[1:1];
    assign _5061 = _5053[7:7];
    assign _5060 = _5053[6:6];
    assign _5059 = _5053[5:5];
    assign _5058 = _5053[4:4];
    assign _5057 = _5053[3:3];
    assign _5056 = _5053[2:2];
    assign _5055 = _5053[1:1];
    assign _5202 = f_pkt_g0 & f_pkt_tx_req0;
    assign _5204 = _5201 ? _1416 : _5202;
    assign _5206 = _5199 ? _1416 : _5204;
    assign _234 = _5206;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _2376 <= _1416;
        else
            _2376 <= _234;
    end
    assign _5210 = _2376 ? _2491 : _5209;
    assign _235 = _5210;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _5209 <= _1592;
        else
            _5209 <= _235;
    end
    assign _236 = _5209;
    assign _5048 = ~ _422;
    assign _5049 = _424 & _5048;
    assign _5050 = _5049 ? _236 : _4465;
    assign _237 = _2371;
    assign _2815 = ~ _237;
    assign _5859 = _371 + _4727;
    assign _5857 = _371 - _4727;
    assign _5860 = _4270 ? _5859 : _5857;
    assign _2622 = _371 == _861;
    assign _4269 = ~ _2622;
    assign _4266 = ~ _369;
    assign _239 = host_tx_push;
    assign _4267 = _239 & _4266;
    assign _5853 = _5459 ? _2652 : _1416;
    assign _2653 = _351 & _365;
    assign _2654 = ~ _2653;
    assign _1986 = ~ g_rx_push;
    assign _1980 = g_bitpos + _2547;
    assign _1975 = ~ _1912;
    assign g_tx_bit = _1965 & _1973;
    assign _1976 = g_tx_bit & _1975;
    assign _1977 = _1976 & g_data_left;
    assign _1978 = _1937 | _1977;
    assign _1981 = _1978 ? _1980 : g_bitpos;
    assign _1983 = _1981 == _1424;
    assign _1984 = ~ _1983;
    assign _1949 = _1948 & _365;
    assign _1985 = _1949 & _1984;
    assign _1987 = _1985 & _1986;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _1990 <= _1416;
        else
            _1990 <= _1987;
    end
    assign _1942 = g_bitpos == _2887;
    assign _1933 = g_cnt[5:0];
    assign _1934 = _1933 < _255;
    assign _1935 = ~ _1934;
    assign _1929 = g_cnt[15:6];
    assign _1931 = _1929 == _1428;
    assign _1932 = ~ _1931;
    assign _1936 = _1932 | _1935;
    assign _5841 = ~ _361;
    assign _5842 = _365 & _5841;
    assign _5843 = _5842 | _1951;
    assign _5846 = _5843 ? _1583 : _1584;
    assign _5834 = ~ _1973;
    assign _5835 = _1965 & _5834;
    assign _5836 = _898 | _5835;
    assign _5837 = _5836 | _5826;
    assign _5839 = _5837 ? _1584 : _5833;
    assign _5820 = g_run + _2547;
    assign _5817 = g_run + _2547;
    assign _5813 = vdd == g_last;
    assign _5811 = g_run == _1424;
    assign _5812 = ~ _5811;
    assign _5814 = _5812 & _5813;
    assign _5818 = _5814 ? _5817 : _2547;
    assign _5809 = _343 == _1584;
    assign _5821 = _5809 ? _5820 : _5818;
    assign _5822 = _5821 == _247;
    assign _5803 = g_run + _2547;
    assign _5799 = gnd == g_last;
    assign _5797 = g_run == _1424;
    assign _5798 = ~ _5797;
    assign _5800 = _5798 & _5799;
    assign _5804 = _5800 ? _5803 : _2547;
    assign _5795 = _343 == _1584;
    assign _5806 = _5795 ? _1424 : _5804;
    assign _5807 = _5806 == _247;
    assign _5823 = _2598 ? _5822 : _5807;
    assign _5824 = _1907 & _5823;
    assign _5825 = ~ _5824;
    assign _5791 = g_left == _4727;
    assign _5789 = g_left == _2014;
    assign _5792 = _4704 ? _5791 : _5789;
    assign _5784 = g_cnt + _6236;
    assign _5785 = _5784 == _1926;
    assign _5782 = g_cnt == _1926;
    assign _5786 = _1928 ? _5785 : _5782;
    assign _5780 = ~ _2607;
    assign _5781 = _1904 & _5780;
    assign _5787 = _5781 & _5786;
    assign _5793 = _5787 & _5792;
    assign _5826 = _5793 & _5825;
    assign _5828 = _5826 ? _2998 : _5779;
    assign _5830 = _2607 ? _3801 : _5828;
    assign _5776 = _1973 ? _5774 : _2998;
    assign _5770 = _1748 & _1746;
    assign _5772 = _5770 ? _1584 : g_mode;
    assign _5774 = _1953 ? _1584 : _5772;
    assign _5777 = _1965 ? _5776 : _5774;
    assign _5241 = _1973 ? _5240 : _5213;
    assign _5242 = _1965 ? _5241 : _5213;
    assign _240 = _5242;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _5213 <= _1416;
        else
            _5213 <= _240;
    end
    assign _5254 = ~ _5240;
    assign _5252 = ~ f_lane1_out;
    assign _5253 = _5240 ? f_lane1_out : _5252;
    always @* begin
        case (_359)
        0:
            _5255 = _5240;
        1:
            _5255 = _5253;
        2:
            _5255 = _5254;
        default:
            _5255 = _5240;
        endcase
    end
    assign _5256 = _1973 ? _5255 : _2844;
    assign _5257 = _1965 ? _5256 : f_lane1_out;
    assign _5249 = ~ _1964;
    assign _5246 = _359 == _1584;
    assign _5243 = ~ _365;
    assign _5244 = _1726 & _5243;
    assign _5247 = _5244 & _5246;
    assign _5248 = _5247 & _1903;
    assign _5250 = _5248 & _5249;
    assign _5258 = _5250 ? _5213 : _5257;
    assign _5260 = _2573 ? _2844 : _5258;
    assign _5262 = _1948 ? _2844 : _5260;
    assign _5264 = _2558 ? _2844 : _5262;
    assign _5266 = _2556 ? _2844 : _5264;
    assign _241 = _5266;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _241;
    end
    assign _2571 = _1739 == f_lane1_out;
    assign _2572 = ~ _2571;
    assign _1881 = _1875 == _1542;
    assign _1878 = _1796 == _1875;
    assign _1869 = _355[15:2];
    assign _1870 = { _3801,
                     _1869 };
    assign _1866 = _355[15:1];
    assign _1867 = { _1416,
                     _1866 };
    assign _1871 = _1867 + _1870;
    assign _1863 = _355[15:1];
    assign _1864 = { _1416,
                     _1863 };
    assign _1861 = _365 & _1750;
    assign _1872 = _1861 ? _1871 : _1864;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _1875 <= _1542;
        else
            _1875 <= _1872;
    end
    assign _1876 = g_ph == _1875;
    assign _1860 = ~ _1859;
    assign _1877 = _1860 & _1876;
    assign _1852 = ~ g_hoff;
    assign _1829 = _1826[17:0];
    assign _1823 = _1760 + _1762;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _1826 <= _2154;
        else
            _1826 <= _1823;
    end
    assign _1827 = _1826[18:18];
    assign _1828 = ~ _1827;
    assign _1830 = { _1828,
                     _1829 };
    assign _1821 = _1813[17:0];
    assign _1819 = _1813[18:18];
    assign _1820 = ~ _1819;
    assign _1822 = { _1820,
                     _1821 };
    assign _1831 = _1822 < _1830;
    assign _1816 = _1813[17:0];
    assign _1811 = ~ _1791;
    assign _1810 = ~ _1809;
    assign _1812 = _1810 & _1811;
    assign _1806 = { gnd,
                     g_ph };
    assign _1799 = g_ph == _1542;
    assign _1800 = { _1799,
                     _1799 };
    assign _1801 = { _1800,
                     _1800 };
    assign _1802 = { _1801,
                     _1801 };
    assign _1803 = { _1802,
                     _1802 };
    assign _1804 = { _1803,
                     _1799 };
    assign _1797 = { gnd,
                     _1796 };
    assign _1805 = _1797 | _1804;
    assign _1790 = ~ _1789;
    assign _5766 = ~ g_hoff;
    assign _5763 = _1748 & _1746;
    assign _5764 = _5763 & _1750;
    assign _5765 = _5764 ? _1789 : g_hoff;
    assign _1855 = _1839 < g_ph;
    assign _1856 = ~ _1855;
    assign _1796 = g_ph - _6236;
    assign _5749 = g_ph + _6236;
    assign _5750 = _1859 ? _5749 : g_ph;
    assign _5751 = _1853 ? _1796 : _5750;
    assign _5753 = _1753 ? _1542 : _5751;
    assign _5755 = _5753 + _6236;
    assign _5298 = _5294 == _1497;
    assign _5290 = { gnd,
                     _355 };
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _5293 <= _1497;
        else
            _5293 <= _5290;
    end
    assign _5284 = { gnd,
                     _355 };
    assign _5286 = _5284 - _5119;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _5289 <= _1497;
        else
            _5289 <= _5286;
    end
    assign _243 = host_lane1_div_frac;
    assign _5302 = { gnd,
                     _243 };
    assign _5304 = _5303[7:0];
    assign _5305 = _5300 ? _5304 : _5275;
    assign _5306 = _5272 ? _5305 : _5275;
    assign _5308 = _2558 ? _1592 : _5306;
    assign _244 = _5308;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _5275 <= _1592;
        else
            _5275 <= _244;
    end
    assign _5301 = { gnd,
                     _5275 };
    assign _5303 = _5301 + _5302;
    assign _5309 = _5303[8:8];
    assign _5310 = _5300 ? _5309 : g_extra_0;
    assign _5311 = _5272 ? _5310 : g_extra_0;
    assign _5313 = _2558 ? _1416 : _5311;
    assign _245 = _5313;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            g_extra_0 <= _1416;
        else
            g_extra_0 <= _245;
    end
    assign _5294 = g_extra_0 ? _5293 : _5289;
    assign _5280 = { gnd,
                     g_ph };
    assign _5295 = _5280 == _5294;
    assign _5278 = ~ _1859;
    assign _5277 = ~ _1853;
    assign _5279 = _5277 & _5278;
    assign _5296 = _5279 & _5295;
    assign _5299 = _1753 ? _5298 : _5296;
    assign _5276 = ~ _361;
    assign _5300 = _5276 & _5299;
    assign _5757 = _5300 ? _1542 : _5755;
    assign _5271 = ~ _361;
    assign _5746 = ~ _2048;
    assign _5739 = _2402 ? _2844 : _2397;
    assign _2833 = ~ _2832;
    assign _2826 = g_bitpos == _1424;
    assign _247 = host_lane1_stuff_len;
    assign _5728 = g_run + _2547;
    assign _5729 = _2598 ? _5728 : _1424;
    assign _5724 = g_run + _2547;
    assign _5720 = _2598 == g_last;
    assign _5718 = g_run == _1424;
    assign _5719 = ~ _5718;
    assign _5721 = _5719 & _5720;
    assign _5725 = _5721 ? _5724 : _2547;
    assign _5716 = _343 == _1584;
    assign _5730 = _5716 ? _5729 : _5725;
    assign _5731 = _2607 ? _5714 : _5730;
    assign _5710 = g_run + _2547;
    assign _5711 = _5240 ? _5710 : _1424;
    assign _5706 = g_run + _2547;
    assign _5702 = _5240 == g_last;
    assign _5700 = g_run == _1424;
    assign _5701 = ~ _5700;
    assign _5703 = _5701 & _5702;
    assign _5707 = _5703 ? _5706 : _2547;
    assign _5698 = _343 == _1584;
    assign _5712 = _5698 ? _5711 : _5707;
    assign _5329 = _5328 ? _5326 : g_lim_0;
    assign _5330 = g_len_cap_0 ? _5329 : g_lim_0;
    assign _248 = _5330;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            g_lim_0 <= _1592;
        else
            g_lim_0 <= _248;
    end
    assign _1925 = { _1592,
                     g_lim_0 };
    assign _250 = host_lane1_frame_bits;
    assign _4682 = g_sr_0[14:0];
    assign _4683 = { _4682,
                     _2598 };
    assign _5331 = _1913 ? _4683 : g_sr_0;
    assign _5332 = _2607 ? g_sr_0 : _5331;
    assign _5333 = _1904 ? _5332 : g_sr_0;
    assign _5335 = _2558 ? _1542 : _5333;
    assign _251 = _5335;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            g_sr_0 <= _1542;
        else
            g_sr_0 <= _251;
    end
    assign _5321 = g_sr_0[3:0];
    assign _253 = host_lane1_len_max;
    assign _5322 = _253 < _5321;
    assign _5323 = _5322 ? _253 : _5321;
    assign _5325 = { _1416,
                     _5323,
                     _1424 };
    assign _255 = host_lane1_skip;
    assign _5319 = { _3801,
                     _255 };
    assign _5326 = _5319 + _5325;
    assign _5327 = { _1592,
                     _5326 };
    assign _5328 = _5327 < _250;
    assign _5356 = _5328 ? _2844 : g_len_known_0;
    assign _5342 = g_cnt[5:0];
    assign _5343 = _5342 == _327;
    assign _5338 = g_cnt[15:6];
    assign _5340 = _5338 == _1428;
    assign _5336 = ~ _329;
    assign _257 = host_lane1_len_en;
    assign _5337 = _257 & _5336;
    assign _5341 = _5337 & _5340;
    assign _5344 = _5341 & _5343;
    assign _5346 = _5344 ? _2844 : g_len_cap_0;
    assign _5347 = _1928 ? _5346 : g_len_cap_0;
    assign _5348 = _1913 ? _5347 : g_len_cap_0;
    assign _5349 = _2607 ? g_len_cap_0 : _5348;
    assign _5350 = _1904 ? _5349 : g_len_cap_0;
    assign _5352 = g_len_cap_0 ? _1416 : _5350;
    assign _5354 = _2558 ? _1416 : _5352;
    assign _258 = _5354;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            g_len_cap_0 <= _1416;
        else
            g_len_cap_0 <= _258;
    end
    assign _5357 = g_len_cap_0 ? _5356 : g_len_known_0;
    assign _5359 = _2558 ? _1416 : _5357;
    assign _259 = _5359;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            g_len_known_0 <= _1416;
        else
            g_len_known_0 <= _259;
    end
    assign _1926 = g_len_known_0 ? _1925 : _250;
    assign _5690 = g_cnt + _6236;
    assign _5691 = _1928 ? _5690 : _5688;
    assign _5692 = _1913 ? _5691 : _5688;
    assign _5665 = _2607 ? _5664 : _2598;
    assign _5237 = _5229[7:7];
    assign _5236 = _5229[6:6];
    assign _5235 = _5229[5:5];
    assign _5234 = _5229[4:4];
    assign _5233 = _5229[3:3];
    assign _5232 = _5229[2:2];
    assign _5231 = _5229[1:1];
    assign _5227 = _5219[7:7];
    assign _5226 = _5219[6:6];
    assign _5225 = _5219[5:5];
    assign _5224 = _5219[4:4];
    assign _5223 = _5219[3:3];
    assign _5222 = _5219[2:2];
    assign _5221 = _5219[1:1];
    assign _2490 = _261[127:120];
    assign _2489 = _261[119:112];
    assign _2488 = _261[111:104];
    assign _2487 = _261[103:96];
    assign _2486 = _261[95:88];
    assign _2485 = _261[87:80];
    assign _2484 = _261[79:72];
    assign _2483 = _261[71:64];
    assign _2482 = _261[63:56];
    assign _2481 = _261[55:48];
    assign _2480 = _261[47:40];
    assign _2479 = _261[39:32];
    assign _2478 = _261[31:24];
    assign _2477 = _261[23:16];
    assign _2476 = _261[15:8];
    assign _261 = ram_rec_rdata;
    assign _2475 = _261[7:0];
    always @* begin
        case (_1642)
        0:
            _1652 = f_pkt_wa0;
        1:
            _1652 = f_pkt_wa1;
        2:
            _1652 = _1651;
        default:
            _1652 = _1651;
        endcase
    end
    assign _2441 = f_pkt_addr0[11:0];
    assign _5360 = f_pkt_addr0[11:0];
    assign _5361 = f_pkt_acc0 ? _5360 : f_pkt_wa0;
    assign _262 = _5361;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            f_pkt_wa0 <= _1599;
        else
            f_pkt_wa0 <= _262;
    end
    assign _2442 = f_pkt_tx_req0 ? _2441 : f_pkt_wa0;
    assign _2438 = f_pkt_addr1[11:0];
    assign _5362 = f_pkt_addr1[11:0];
    assign _5363 = f_pkt_acc1 ? _5362 : f_pkt_wa1;
    assign _263 = _5363;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            f_pkt_wa1 <= _1599;
        else
            f_pkt_wa1 <= _263;
    end
    assign _2439 = f_pkt_tx_req1 ? _2438 : f_pkt_wa1;
    assign _1716 = ~ f_sweeping;
    assign _265 = host_pkt_addr;
    assign _1704 = { gnd,
                     _265 };
    assign _1710 = _1704 < _1709;
    assign _1711 = _268 & _1710;
    assign _5367 = ~ _5366;
    assign _5368 = f_pkt_gh & _5367;
    assign _266 = _5368;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _2468 <= _1416;
        else
            _2468 <= _266;
    end
    assign _5374 = _1642 == _1584;
    assign _5375 = f_rmw_go & _5374;
    assign _268 = host_pkt_we;
    assign _5369 = _1717 ? _268 : _5366;
    assign _269 = _5369;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _5366 <= _1416;
        else
            _5366 <= _269;
    end
    assign _5371 = ~ _5366;
    assign _2414 = f_pkt_tx_req1 | _2407;
    assign _2415 = ~ _2414;
    assign _2411 = f_pkt_tx_req0 | _2381;
    assign _2412 = ~ _2411;
    assign _2413 = _2360 & _2412;
    assign _2416 = _2413 & _2415;
    assign f_pkt_gh = _2416 & _2419;
    assign _5372 = f_pkt_gh & _5371;
    assign _5376 = _5372 | _5375;
    assign _5378 = _5376 ? _1416 : _2419;
    assign _5380 = _1717 ? _2844 : _5378;
    assign _5382 = f_spec_we ? _1416 : _5380;
    assign _270 = _5382;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _2419 <= _1416;
        else
            _2419 <= _270;
    end
    assign _5383 = _2419 | _2468;
    assign _271 = _5383;
    assign _1712 = _271 | _1711;
    assign _1713 = _273 & _1712;
    assign _1714 = ~ _1713;
    assign _273 = host_pkt_req;
    assign _1715 = _273 & _1714;
    assign _1717 = _1715 & _1716;
    assign _5384 = _1717 ? _265 : _1651;
    assign _274 = _5384;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _1651 <= _1599;
        else
            _1651 <= _274;
    end
    assign _2440 = f_pkt_g1 ? _2439 : _1651;
    assign _2443 = f_pkt_g0 ? _2442 : _2440;
    assign _2444 = f_rmw_go ? _1652 : _2443;
    assign _5385 = _2444[3:0];
    assign _275 = _5385;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _2474 <= _1699;
        else
            _2474 <= _275;
    end
    always @* begin
        case (_2474)
        0:
            _2491 = _2475;
        1:
            _2491 = _2476;
        2:
            _2491 = _2477;
        3:
            _2491 = _2478;
        4:
            _2491 = _2479;
        5:
            _2491 = _2480;
        6:
            _2491 = _2481;
        7:
            _2491 = _2482;
        8:
            _2491 = _2483;
        9:
            _2491 = _2484;
        10:
            _2491 = _2485;
        11:
            _2491 = _2486;
        12:
            _2491 = _2487;
        13:
            _2491 = _2488;
        14:
            _2491 = _2489;
        default:
            _2491 = _2490;
        endcase
    end
    assign _2406 = _351 & _365;
    assign _2407 = _2406 & f_pkt_wv1;
    assign _2046 = f_pkt_addr1 < _1709;
    assign _2047 = ~ _2046;
    assign _2041 = { gnd,
                     _2038 };
    assign _277 = host_pkt1_start;
    assign _2040 = { gnd,
                     _277 };
    assign f_pkt_addr1 = _2040 + _2041;
    assign _2043 = f_pkt_addr1[12:12];
    assign _2044 = ~ _2043;
    assign _279 = host_pkt1_len;
    assign _5398 = 12'b000000000001;
    assign _5399 = _2038 + _5398;
    assign _5396 = _2038 + _5398;
    assign _5394 = f_pkt_g1 & f_pkt_tx_req1;
    assign _5397 = _5394 ? _5396 : _2038;
    assign _2032 = _1642 == _1583;
    assign f_pkt_wr1 = f_rmw_go & _2032;
    assign _5387 = f_pkt_wr1 ? _1416 : f_pkt_wv1;
    assign _5389 = f_pkt_acc1 ? _2844 : _5387;
    assign _5391 = f_spec_we ? _1416 : _5389;
    assign _280 = _5391;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            f_pkt_wv1 <= _1416;
        else
            f_pkt_wv1 <= _280;
    end
    assign _1997 = ~ f_pkt_wv1;
    assign _2034 = _1997 | f_pkt_wr1;
    assign _1992 = _351 & _365;
    assign f_pkt_push1 = _1991 & _1992;
    assign _2035 = f_pkt_push1 & _2034;
    assign f_pkt_acc1 = _2035 & _2048;
    assign _5400 = f_pkt_acc1 ? _5399 : _5397;
    assign _5402 = _5393 ? _1599 : _5400;
    assign _281 = _5402;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _2038 <= _1599;
        else
            _2038 <= _281;
    end
    assign _2039 = _2038 < _279;
    assign _2045 = _2039 & _2044;
    assign _2048 = _2045 & _2047;
    assign _2403 = ~ _2402;
    assign _2398 = ~ _2397;
    assign _2393 = _1748 | _1726;
    assign _5410 = _5393 ? _2844 : _2391;
    assign _5412 = _5408 ? _1416 : _5410;
    assign _282 = _5412;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _2391 <= _1416;
        else
            _2391 <= _282;
    end
    assign _2387 = ~ _365;
    assign _2388 = _351 & _2387;
    assign _2392 = _2388 & _2391;
    assign _2394 = _2392 & _2393;
    assign _2399 = _2394 & _2398;
    assign _2404 = _2399 & _2403;
    assign f_pkt_tx_req1 = _2404 & _2048;
    assign _2408 = f_pkt_tx_req1 | _2407;
    assign _5436 = f_pkt_wr0 ? _1416 : f_pkt_wv0;
    assign _1705 = 7'b1000000;
    assign _5416 = _1705 < _284;
    assign _284 = host_spec_locs;
    assign _5414 = _284 == _1579;
    assign _5417 = _5414 | _5416;
    assign _5419 = _5417 ? _1705 : _284;
    assign _5420 = f_spec_we ? _5419 : _1707;
    assign _285 = _5420;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _1707 <= _1705;
        else
            _1707 <= _285;
    end
    assign _1709 = { _1707,
                     _2014 };
    assign _2342 = f_pkt_addr0 < _1709;
    assign _2343 = ~ _2342;
    assign _2337 = { gnd,
                     _2334 };
    assign _287 = host_pkt0_start;
    assign _2336 = { gnd,
                     _287 };
    assign f_pkt_addr0 = _2336 + _2337;
    assign _2339 = f_pkt_addr0[12:12];
    assign _2340 = ~ _2339;
    assign _289 = host_pkt0_len;
    assign _5426 = _2334 + _5398;
    assign _5423 = _2334 + _5398;
    assign _5421 = f_pkt_g0 & f_pkt_tx_req0;
    assign _5424 = _5421 ? _5423 : _2334;
    assign _5427 = f_pkt_acc0 ? _5426 : _5424;
    assign _5429 = _5201 ? _1599 : _5427;
    assign _290 = _5429;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _2334 <= _1599;
        else
            _2334 <= _290;
    end
    assign _2335 = _2334 < _289;
    assign _2341 = _2335 & _2340;
    assign _2344 = _2341 & _2343;
    assign _5432 = f_pkt_g1 ? _1583 : _1584;
    assign _5434 = f_pkt_g0 ? _3801 : _5432;
    assign _291 = _5434;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _1642 <= _3801;
        else
            _1642 <= _291;
    end
    assign _2328 = _1642 == _3801;
    assign _2029 = ~ _2028;
    assign f_rmw_go = _2000 & _2029;
    assign f_pkt_wr0 = f_rmw_go & _2328;
    assign _2326 = ~ f_pkt_wv0;
    assign _2330 = _2326 | f_pkt_wr0;
    assign _2321 = _424 & _422;
    assign f_pkt_push0 = _2320 & _2321;
    assign _2331 = f_pkt_push0 & _2330;
    assign f_pkt_acc0 = _2331 & _2344;
    assign _5438 = f_pkt_acc0 ? _2844 : _5436;
    assign _5440 = f_spec_we ? _1416 : _5438;
    assign _292 = _5440;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            f_pkt_wv0 <= _1416;
        else
            f_pkt_wv0 <= _292;
    end
    assign _2380 = _424 & _422;
    assign _2381 = _2380 & f_pkt_wv0;
    assign _2384 = f_pkt_tx_req0 | _2381;
    assign _2385 = ~ _2384;
    assign _2386 = _2360 & _2385;
    assign f_pkt_g1 = _2386 & _2408;
    assign _5441 = f_pkt_g1 & f_pkt_tx_req1;
    assign _5443 = _5393 ? _1416 : _5441;
    assign _5445 = _5408 ? _1416 : _5443;
    assign _293 = _5445;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _2402 <= _1416;
        else
            _2402 <= _293;
    end
    assign _5449 = _2402 ? _2491 : _5448;
    assign _294 = _5449;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _5448 <= _1592;
        else
            _5448 <= _294;
    end
    assign _295 = _5448;
    assign _4461 = _4273 == _3793;
    assign _4462 = _4270 & _4461;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _4463 <= _588;
        else
            if (_4462)
                _4463 <= _4263;
    end
    assign _4455 = _4273 == _3787;
    assign _4456 = _4270 & _4455;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _4457 <= _588;
        else
            if (_4456)
                _4457 <= _4263;
    end
    assign _4449 = _4273 == _3781;
    assign _4450 = _4270 & _4449;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _4451 <= _588;
        else
            if (_4450)
                _4451 <= _4263;
    end
    assign _4443 = _4273 == _3775;
    assign _4444 = _4270 & _4443;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _4445 <= _588;
        else
            if (_4444)
                _4445 <= _4263;
    end
    assign _4437 = _4273 == _3769;
    assign _4438 = _4270 & _4437;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _4439 <= _588;
        else
            if (_4438)
                _4439 <= _4263;
    end
    assign _4431 = _4273 == _3763;
    assign _4432 = _4270 & _4431;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _4433 <= _588;
        else
            if (_4432)
                _4433 <= _4263;
    end
    assign _4425 = _4273 == _3757;
    assign _4426 = _4270 & _4425;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _4427 <= _588;
        else
            if (_4426)
                _4427 <= _4263;
    end
    assign _4419 = _4273 == _3751;
    assign _4420 = _4270 & _4419;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _4421 <= _588;
        else
            if (_4420)
                _4421 <= _4263;
    end
    assign _4413 = _4273 == _3745;
    assign _4414 = _4270 & _4413;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _4415 <= _588;
        else
            if (_4414)
                _4415 <= _4263;
    end
    assign _4407 = _4273 == _3739;
    assign _4408 = _4270 & _4407;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _4409 <= _588;
        else
            if (_4408)
                _4409 <= _4263;
    end
    assign _4401 = _4273 == _3733;
    assign _4402 = _4270 & _4401;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _4403 <= _588;
        else
            if (_4402)
                _4403 <= _4263;
    end
    assign _4395 = _4273 == _3727;
    assign _4396 = _4270 & _4395;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _4397 <= _588;
        else
            if (_4396)
                _4397 <= _4263;
    end
    assign _4389 = _4273 == _3721;
    assign _4390 = _4270 & _4389;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _4391 <= _588;
        else
            if (_4390)
                _4391 <= _4263;
    end
    assign _4383 = _4273 == _3715;
    assign _4384 = _4270 & _4383;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _4385 <= _588;
        else
            if (_4384)
                _4385 <= _4263;
    end
    assign _4377 = _4273 == _3709;
    assign _4378 = _4270 & _4377;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _4379 <= _588;
        else
            if (_4378)
                _4379 <= _4263;
    end
    assign _4371 = _4273 == _3703;
    assign _4372 = _4270 & _4371;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _4373 <= _588;
        else
            if (_4372)
                _4373 <= _4263;
    end
    assign _4365 = _4273 == _3697;
    assign _4366 = _4270 & _4365;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _4367 <= _588;
        else
            if (_4366)
                _4367 <= _4263;
    end
    assign _4359 = _4273 == _3691;
    assign _4360 = _4270 & _4359;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _4361 <= _588;
        else
            if (_4360)
                _4361 <= _4263;
    end
    assign _4353 = _4273 == _3685;
    assign _4354 = _4270 & _4353;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _4355 <= _588;
        else
            if (_4354)
                _4355 <= _4263;
    end
    assign _4347 = _4273 == _3679;
    assign _4348 = _4270 & _4347;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _4349 <= _588;
        else
            if (_4348)
                _4349 <= _4263;
    end
    assign _4341 = _4273 == _3673;
    assign _4342 = _4270 & _4341;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _4343 <= _588;
        else
            if (_4342)
                _4343 <= _4263;
    end
    assign _4335 = _4273 == _3667;
    assign _4336 = _4270 & _4335;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _4337 <= _588;
        else
            if (_4336)
                _4337 <= _4263;
    end
    assign _4329 = _4273 == _3661;
    assign _4330 = _4270 & _4329;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _4331 <= _588;
        else
            if (_4330)
                _4331 <= _4263;
    end
    assign _4323 = _4273 == _3655;
    assign _4324 = _4270 & _4323;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _4325 <= _588;
        else
            if (_4324)
                _4325 <= _4263;
    end
    assign _4317 = _4273 == _3649;
    assign _4318 = _4270 & _4317;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _4319 <= _588;
        else
            if (_4318)
                _4319 <= _4263;
    end
    assign _4311 = _4273 == _3643;
    assign _4312 = _4270 & _4311;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _4313 <= _588;
        else
            if (_4312)
                _4313 <= _4263;
    end
    assign _4305 = _4273 == _3637;
    assign _4306 = _4270 & _4305;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _4307 <= _588;
        else
            if (_4306)
                _4307 <= _4263;
    end
    assign _4299 = _4273 == _3631;
    assign _4300 = _4270 & _4299;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _4301 <= _588;
        else
            if (_4300)
                _4301 <= _4263;
    end
    assign _4293 = _4273 == _3625;
    assign _4294 = _4270 & _4293;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _4295 <= _588;
        else
            if (_4294)
                _4295 <= _4263;
    end
    assign _4287 = _4273 == _3619;
    assign _4288 = _4270 & _4287;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _4289 <= _588;
        else
            if (_4288)
                _4289 <= _4263;
    end
    assign _4281 = _4273 == _3011;
    assign _4282 = _4270 & _4281;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _4283 <= _588;
        else
            if (_4282)
                _4283 <= _4263;
    end
    assign _5451 = _4273 + _3011;
    assign _5452 = _4270 ? _5451 : _4273;
    assign _296 = _5452;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _4273 <= _3009;
        else
            _4273 <= _296;
    end
    assign _4275 = _4273 == _3009;
    assign _4276 = _4270 & _4275;
    assign _5459 = _2652 & _2655;
    assign _5460 = _5459 ? g_byte : _5457;
    assign _5458 = _5454 ? g_byte : _5457;
    assign _5461 = _2659 ? _5460 : _5458;
    assign _297 = _5461;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _5457 <= _1592;
        else
            _5457 <= _297;
    end
    assign _5562 = _2652 ? _5457 : g_byte;
    assign _5469 = _5468 ? f_eng_d : _5466;
    assign _5467 = _5463 ? f_eng_d : _5466;
    assign _5470 = _2742 ? _5469 : _5467;
    assign _5471 = _307 ? _5466 : _5470;
    assign _298 = _5471;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _5466 <= _1592;
        else
            _5466 <= _298;
    end
    assign _4249 = f_rx_sr[0:0];
    assign _4251 = { _4249,
                     _1579 };
    assign _4247 = f_rx_sr[7:7];
    assign _4248 = { _1579,
                     _4247 };
    assign _4252 = f_rx_msb ? _4251 : _4248;
    assign _4242 = f_rx_sr[1:0];
    assign _4244 = { _4242,
                     _2014 };
    assign _4240 = f_rx_sr[7:6];
    assign _4241 = { _2014,
                     _4240 };
    assign _4245 = f_rx_msb ? _4244 : _4241;
    assign _4235 = f_rx_sr[2:0];
    assign _4237 = { _4235,
                     _3009 };
    assign _4233 = f_rx_sr[7:5];
    assign _4234 = { _3009,
                     _4233 };
    assign _4238 = f_rx_msb ? _4237 : _4234;
    assign _4228 = f_rx_sr[3:0];
    assign _4230 = { _4228,
                     _1699 };
    assign _4226 = f_rx_sr[7:4];
    assign _4227 = { _1699,
                     _4226 };
    assign _4231 = f_rx_msb ? _4230 : _4227;
    assign _4221 = f_rx_sr[4:0];
    assign _4223 = { _4221,
                     _1424 };
    assign _4219 = f_rx_sr[7:3];
    assign _4220 = { _1424,
                     _4219 };
    assign _4224 = f_rx_msb ? _4223 : _4220;
    assign _4214 = f_rx_sr[5:0];
    assign _4216 = { _4214,
                     _3801 };
    assign _4212 = f_rx_sr[7:2];
    assign _4213 = { _3801,
                     _4212 };
    assign _4217 = f_rx_msb ? _4216 : _4213;
    assign _4207 = f_rx_sr[6:0];
    assign _4209 = { _4207,
                     _1416 };
    assign _4205 = f_rx_sr[7:1];
    assign _4206 = { _1416,
                     _4205 };
    assign _4210 = f_rx_msb ? _4209 : _4206;
    assign _5475 = f_a_rx_op == _1584;
    assign _5477 = _5475 ? _2844 : f_rx_msb;
    assign _5473 = f_a_rx_op == _1583;
    assign _5479 = _5473 ? _1416 : _5477;
    assign _5480 = f_act_en ? _5479 : f_rx_msb;
    assign _299 = _5480;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            f_rx_msb <= _1416;
        else
            f_rx_msb <= _299;
    end
    assign _4203 = f_rx_msb ? f_rx_sr : f_rx_sr;
    assign _4198 = f_rx_n[2:0];
    assign _4199 = _1424 - _4198;
    always @* begin
        case (_4199)
        0:
            _4253 = _4203;
        1:
            _4253 = _4210;
        2:
            _4253 = _4217;
        3:
            _4253 = _4224;
        4:
            _4253 = _4231;
        5:
            _4253 = _4238;
        6:
            _4253 = _4245;
        default:
            _4253 = _4252;
        endcase
    end
    assign _5524 = _5506[3:0];
    assign _5523 = f_rx_sr[3:0];
    assign _5525 = { _5523,
                     _5524 };
    assign _5521 = _5506[1:0];
    assign _5520 = f_rx_sr[5:0];
    assign _5522 = { _5520,
                     _5521 };
    assign _5518 = _5506[0:0];
    assign _5517 = f_rx_sr[6:0];
    assign _5519 = { _5517,
                     _5518 };
    always @* begin
        case (_5485)
        0:
            _5526 = _5519;
        1:
            _5526 = _5522;
        2:
            _5526 = _5525;
        default:
            _5526 = _5506;
        endcase
    end
    assign _5514 = f_rx_sr[7:4];
    assign _5513 = _5506[3:0];
    assign _5515 = { _5513,
                     _5514 };
    assign _5511 = f_rx_sr[7:2];
    assign _5510 = _5506[1:0];
    assign _5512 = { _5510,
                     _5511 };
    assign _5508 = f_rx_sr[7:1];
    always @* begin
        case (_5485)
        0:
            _5505 = _2645;
        1:
            _5505 = _3866;
        2:
            _5505 = _3867;
        default:
            _5505 = _1590;
        endcase
    end
    assign _5498 = _5496[7:4];
    assign _5499 = { _1699,
                     _5498 };
    assign _5494 = _5492[7:2];
    assign _5495 = { _3801,
                     _5494 };
    assign _5490 = _494[7:1];
    assign _5491 = { _1416,
                     _5490 };
    assign _5488 = f_w_rx_pin[0:0];
    assign _5492 = _5488 ? _5491 : _494;
    assign _5487 = f_w_rx_pin[1:1];
    assign _5496 = _5487 ? _5495 : _5492;
    assign _5486 = f_w_rx_pin[2:2];
    assign _5500 = _5486 ? _5499 : _5496;
    assign _5506 = _5500 & _5505;
    assign _5507 = _5506[0:0];
    assign _5509 = { _5507,
                     _5508 };
    always @* begin
        case (_5485)
        0:
            _5516 = _5509;
        1:
            _5516 = _5512;
        2:
            _5516 = _5515;
        default:
            _5516 = _5506;
        endcase
    end
    always @* begin
        case (f_a_rx_op)
        0:
            _5527 = f_rx_sr;
        1:
            _5527 = _5516;
        2:
            _5527 = _5526;
        default:
            _5527 = f_rx_sr;
        endcase
    end
    assign _5528 = f_act_en ? _5527 : f_rx_sr;
    assign _300 = _5528;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            f_rx_sr <= _1592;
        else
            f_rx_sr <= _300;
    end
    assign _4254 = f_partial ? _4253 : f_rx_sr;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            f_eng_d <= _1592;
        else
            f_eng_d <= _4254;
    end
    assign _5468 = f_eng_wait & f_eng_push;
    assign _5557 = _5468 ? f_eng_wait : _1416;
    assign _5462 = ~ f_eng_wait;
    assign _5463 = _5462 & f_eng_push;
    assign _5555 = _5463 ? _2844 : f_eng_wait;
    assign _5544 = _5542[3:0];
    assign _5484 = _302[4:3];
    assign _302 = host_rx_group;
    assign _5481 = _302[2:0];
    assign _5482 = f_w_rx_pin == _5481;
    assign _5485 = _5482 ? _5484 : _3801;
    always @* begin
        case (_5485)
        0:
            _5541 = _3011;
        1:
            _5541 = _3619;
        2:
            _5541 = _3631;
        default:
            _5541 = _3655;
        endcase
    end
    assign _5536 = { gnd,
                     f_rx_n };
    assign _5542 = _5536 + _5541;
    assign _5543 = _3655 < _5542;
    assign _5546 = _5543 ? _1675 : _5544;
    assign _5532 = f_a_rx_op == _2998;
    assign _5534 = _5532 ? _1699 : f_rx_n;
    assign _5530 = f_a_rx_op == _1584;
    assign _5547 = _5530 ? _5546 : _5534;
    assign _5529 = f_a_rx_op == _1583;
    assign _5548 = _5529 ? _5546 : _5547;
    assign _5549 = f_act_en ? _5548 : f_rx_n;
    assign _303 = _5549;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            f_rx_n <= _1699;
        else
            f_rx_n <= _303;
    end
    assign _2729 = f_rx_n == _1699;
    assign _2730 = ~ _2729;
    assign _2720 = _992[102:100];
    assign _2719 = _986[102:100];
    assign _2718 = _980[102:100];
    assign _2717 = _487[102:100];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_pin = _2717;
        1:
            f_w_rx_pin = _2718;
        2:
            f_w_rx_pin = _2719;
        default:
            f_w_rx_pin = _2720;
        endcase
    end
    assign _2722 = f_w_rx_pin[0:0];
    assign _2716 = ~ f_entry_now;
    assign f_partial = _2716 & _2722;
    assign _2724 = ~ f_partial;
    assign _2731 = _2724 | _2730;
    assign _2709 = _992[97:96];
    assign _2708 = _986[97:96];
    assign _2707 = _980[97:96];
    assign _2706 = _487[97:96];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_op = _2706;
        1:
            f_w_rx_op = _2707;
        2:
            f_w_rx_op = _2708;
        default:
            f_w_rx_op = _2709;
        endcase
    end
    assign f_a_rx_op = f_entry_now ? _3801 : f_w_rx_op;
    assign _2714 = f_a_rx_op == _2998;
    assign _2715 = f_act_en & _2714;
    assign _2732 = _2715 & _2731;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            f_eng_push <= _1416;
        else
            f_eng_push <= _2732;
    end
    assign _2741 = f_eng_wait | f_eng_push;
    assign _2738 = _2652 | _2655;
    assign _2739 = ~ _2738;
    assign _2737 = ~ _2620;
    assign _2740 = _2737 & _2739;
    assign _2742 = _2740 & _2741;
    assign _5558 = _2742 ? _5557 : _5555;
    assign _305 = host_rx_commit;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _5552 <= _1416;
        else
            _5552 <= f_viol_now;
    end
    assign _306 = _5552;
    assign _5553 = _306 & _305;
    assign _307 = _5553;
    assign _5560 = _307 ? _1416 : _5558;
    assign _308 = _5560;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            f_eng_wait <= _1416;
        else
            f_eng_wait <= _308;
    end
    assign _5561 = f_eng_wait ? _5466 : f_eng_d;
    assign _5563 = _2659 ? _5562 : _5561;
    assign _5564 = _2620 ? g_byte_0 : _5563;
    assign _309 = _5564;
    assign _310 = _309;
    assign _4262 = { gnd,
                     _310 };
    assign _312 = host_tx_data;
    assign _314 = host_tx_mark;
    assign _4261 = { _314,
                     _312 };
    assign _4263 = _370 ? _4262 : _4261;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _4277 <= _588;
        else
            if (_4276)
                _4277 <= _4263;
    end
    assign _5570 = _4260 + _3011;
    assign _5567 = ~ f_tx_empty;
    assign _2835 = ~ _365;
    assign _2836 = _351 & _2835;
    assign _2837 = ~ _2836;
    assign _2838 = _2834 & _2837;
    assign _2819 = ~ _422;
    assign _2820 = _424 & _2819;
    assign _2821 = ~ _2820;
    assign _2822 = _2818 & _2821;
    assign _2839 = _2822 | _2838;
    assign _2804 = f_a_tx_op == _1584;
    assign _2798 = _2797[28:27];
    assign _2796 = _585[28:27];
    assign _2799 = _2017 ? _2798 : _2796;
    assign _2794 = _992[95:94];
    assign _2793 = _986[95:94];
    assign _2792 = _980[95:94];
    assign _2791 = _487[95:94];
    always @* begin
        case (f_winner)
        0:
            _2795 = _2791;
        1:
            _2795 = _2792;
        2:
            _2795 = _2793;
        default:
            _2795 = _2794;
        endcase
    end
    assign f_a_tx_op = f_entry_now ? _2799 : _2795;
    assign _2802 = f_a_tx_op == _1583;
    assign _2805 = _2802 | _2804;
    assign _5565 = f_act_en & _2805;
    assign _5566 = _5565 | _2839;
    assign _315 = _5566;
    assign _5568 = _315 & _5567;
    assign _5571 = _5568 ? _5570 : _4260;
    assign _316 = _5571;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _4260 <= _3009;
        else
            _4260 <= _316;
    end
    always @* begin
        case (_4260)
        0:
            _4464 = _4277;
        1:
            _4464 = _4283;
        2:
            _4464 = _4289;
        3:
            _4464 = _4295;
        4:
            _4464 = _4301;
        5:
            _4464 = _4307;
        6:
            _4464 = _4313;
        7:
            _4464 = _4319;
        8:
            _4464 = _4325;
        9:
            _4464 = _4331;
        10:
            _4464 = _4337;
        11:
            _4464 = _4343;
        12:
            _4464 = _4349;
        13:
            _4464 = _4355;
        14:
            _4464 = _4361;
        15:
            _4464 = _4367;
        16:
            _4464 = _4373;
        17:
            _4464 = _4379;
        18:
            _4464 = _4385;
        19:
            _4464 = _4391;
        20:
            _4464 = _4397;
        21:
            _4464 = _4403;
        22:
            _4464 = _4409;
        23:
            _4464 = _4415;
        24:
            _4464 = _4421;
        25:
            _4464 = _4427;
        26:
            _4464 = _4433;
        27:
            _4464 = _4439;
        28:
            _4464 = _4445;
        29:
            _4464 = _4451;
        30:
            _4464 = _4457;
        default:
            _4464 = _4463;
        endcase
    end
    assign _4465 = _4464[7:0];
    assign _5214 = ~ _365;
    assign _5215 = _351 & _5214;
    assign _5216 = _5215 ? _295 : _4465;
    assign _317 = _2397;
    assign _2831 = ~ _317;
    assign _2829 = ~ _365;
    assign _2830 = _351 & _2829;
    assign _2832 = _2830 ? _2831 : f_tx_empty;
    assign _5218 = _2832 ? _1590 : _5216;
    assign _5578 = g_byte[7:1];
    assign _5579 = { _2598,
                     _5578 };
    assign _5576 = g_byte[6:0];
    assign _5577 = { _5576,
                     _2598 };
    assign _5580 = _320 ? _5579 : _5577;
    assign _5581 = _1937 ? _5580 : _5575;
    assign _5582 = _1928 ? _5581 : _5575;
    assign _5583 = _1913 ? _5582 : _5575;
    assign _5584 = _2607 ? _5575 : _5583;
    assign _5572 = g_data_left ? _5219 : g_byte;
    assign _5573 = _1912 ? g_byte : _5572;
    assign _5574 = _1973 ? _5573 : g_byte;
    assign _5575 = _1965 ? _5574 : g_byte;
    assign _5585 = _1904 ? _5584 : _5575;
    assign _318 = _5585;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            g_byte <= _1592;
        else
            g_byte <= _318;
    end
    assign _5219 = _2827 ? _5218 : g_byte;
    assign _5220 = _5219[0:0];
    assign _5228 = { _5220,
                     _5221,
                     _5222,
                     _5223,
                     _5224,
                     _5225,
                     _5226,
                     _5227 };
    assign _320 = host_lane1_lsb_first;
    assign _5229 = _320 ? _5219 : _5228;
    assign _5230 = _5229[0:0];
    assign _5593 = g_bitpos + _2547;
    assign _5594 = _1937 ? _5593 : _5591;
    assign _5595 = _1928 ? _5594 : _5591;
    assign _5596 = _1913 ? _5595 : _5591;
    assign _5597 = _2607 ? _5591 : _5596;
    assign _5587 = g_bitpos + _2547;
    assign _5588 = g_data_left ? _5587 : g_bitpos;
    assign _5589 = _1912 ? g_bitpos : _5588;
    assign _5590 = _1973 ? _5589 : g_bitpos;
    assign _5591 = _1965 ? _5590 : g_bitpos;
    assign _5598 = _1904 ? _5597 : _5591;
    assign _5600 = _2558 ? _1424 : _5598;
    assign _321 = _5600;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            g_bitpos <= _1424;
        else
            g_bitpos <= _321;
    end
    always @* begin
        case (g_bitpos)
        0:
            _5238 = _5230;
        1:
            _5238 = _5231;
        2:
            _5238 = _5232;
        3:
            _5238 = _5233;
        4:
            _5238 = _5234;
        5:
            _5238 = _5235;
        6:
            _5238 = _5236;
        default:
            _5238 = _5237;
        endcase
    end
    assign _323 = host_lane1_crc_inv;
    assign _325 = host_lane1_init;
    assign _5653 = g_crc[30:0];
    assign _5655 = { _5653,
                     _1416 };
    assign _5646 = g_crc[31:31];
    assign _5647 = _2598 ^ _5646;
    assign _5649 = _5647 ? _334 : _3029;
    assign _5643 = g_crc[30:0];
    assign _5645 = { _5643,
                     _1416 };
    assign _5650 = _5645 ^ _5649;
    assign _327 = host_lane1_len_pos;
    assign _5639 = g_cnt[5:0];
    assign _5640 = _5639 < _327;
    assign _5641 = ~ _5640;
    assign _5634 = g_cnt[15:6];
    assign _5636 = _5634 == _1428;
    assign _5637 = ~ _5636;
    assign _329 = host_lane1_crc_resid;
    assign _5633 = ~ _329;
    assign _5638 = _5633 | _5637;
    assign _5642 = _5638 | _5641;
    assign _5651 = _5642 ? _5650 : _5632;
    assign _5652 = _1928 ? _5651 : _5632;
    assign _331 = host_lane1_crc_width;
    assign _5610 = g_left - _4727;
    assign _5611 = _4704 ? _5610 : _5608;
    assign _5612 = _1913 ? _5611 : _5608;
    assign _5613 = _2607 ? _5608 : _5612;
    assign _5604 = g_left - _4727;
    assign _5605 = g_data_left ? g_left : _5604;
    assign _5606 = _1912 ? g_left : _5605;
    assign _5607 = _1973 ? _5606 : g_left;
    assign _5608 = _1965 ? _5607 : g_left;
    assign _5614 = _1904 ? _5613 : _5608;
    assign _5615 = _5602 ? _331 : _5614;
    assign _5617 = _2558 ? _2014 : _5615;
    assign _332 = _5617;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            g_left <= _2014;
        else
            g_left <= _332;
    end
    assign _1971 = g_left == _2014;
    assign _1972 = ~ _1971;
    assign _4702 = ~ g_data_left;
    assign _4701 = _1904 & _1913;
    assign _4703 = _4701 & _4702;
    assign _4704 = _4703 & _1972;
    assign _5656 = _4704 ? _5655 : _5652;
    assign _1913 = ~ _1912;
    assign _5657 = _1913 ? _5656 : _5632;
    assign _5658 = _2607 ? _5632 : _5657;
    assign _334 = host_lane1_poly;
    assign _5624 = g_crc[31:31];
    assign _5625 = _5240 ^ _5624;
    assign _5627 = _5625 ? _334 : _3029;
    assign _5621 = g_crc[30:0];
    assign _5623 = { _5621,
                     _1416 };
    assign _5628 = _5623 ^ _5627;
    assign _5618 = g_crc[30:0];
    assign _5620 = { _5618,
                     _1416 };
    assign _5629 = g_data_left ? _5628 : _5620;
    assign _5630 = _1912 ? g_crc : _5629;
    assign _5631 = _1973 ? _5630 : g_crc;
    assign _5632 = _1965 ? _5631 : g_crc;
    assign _5659 = _1904 ? _5658 : _5632;
    assign _5660 = _2558 ? _325 : _5659;
    assign _5662 = _2556 ? _3029 : _5660;
    assign _335 = _5662;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            g_crc <= _3029;
        else
            g_crc <= _335;
    end
    assign _4708 = g_crc[31:31];
    assign _4709 = _4708 ^ _323;
    assign _5239 = g_data_left ? _5238 : _4709;
    assign _5240 = _1912 ? _2604 : _5239;
    assign _5663 = _1973 ? _5240 : g_last;
    assign _5664 = _1965 ? _5663 : g_last;
    assign _5666 = _1904 ? _5665 : _5664;
    assign _5668 = _2558 ? _2844 : _5666;
    assign _336 = _5668;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            g_last <= vdd;
        else
            g_last <= _336;
    end
    assign _2603 = ~ g_last;
    assign _2600 = _343 == _1583;
    assign _2604 = _2600 ? _2603 : gnd;
    assign _5670 = _359 == _1583;
    assign _5671 = _5670 ? _1739 : g_prev;
    assign _5672 = _1904 ? _5671 : g_prev;
    assign _5674 = _2558 ? _2844 : _5672;
    assign _337 = _5674;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            g_prev <= vdd;
        else
            g_prev <= _337;
    end
    assign _2597 = _1739 == g_prev;
    assign _5675 = _1833 ? _1739 : _2593;
    assign _5676 = _1904 ? _2593 : _5675;
    assign _338 = _5676;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _2593 <= _1416;
        else
            _2593 <= _338;
    end
    assign _2589 = ~ _1833;
    assign _5678 = _1833 ? _2844 : _2587;
    assign _5680 = _1904 ? _1416 : _5678;
    assign _5682 = _2558 ? _1416 : _5680;
    assign _339 = _5682;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _2587 <= _1416;
        else
            _2587 <= _339;
    end
    assign _2583 = ~ _361;
    assign _2584 = _1750 & _2583;
    assign _2588 = _2584 & _2587;
    assign _2590 = _2588 & _2589;
    assign _2594 = _2590 ? _2593 : _1739;
    assign _2582 = _359 == _1583;
    assign _2598 = _2582 ? _2597 : _2594;
    assign _2605 = _2598 == _2604;
    assign _2606 = ~ _2605;
    assign _2607 = _1912 & _2606;
    assign _5693 = _2607 ? _5688 : _5692;
    assign _5684 = g_cnt + _6236;
    assign _5685 = g_data_left ? _5684 : g_cnt;
    assign _5686 = _1912 ? g_cnt : _5685;
    assign _5687 = _1973 ? _5686 : g_cnt;
    assign _5688 = _1965 ? _5687 : g_cnt;
    assign _5694 = _1904 ? _5693 : _5688;
    assign _5696 = _2558 ? _1542 : _5694;
    assign _340 = _5696;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            g_cnt <= _1542;
        else
            g_cnt <= _340;
    end
    assign g_data_left = g_cnt < _1926;
    assign _1966 = _1912 | g_data_left;
    assign _1973 = _1966 | _1972;
    assign _5713 = _1973 ? _5712 : g_run;
    assign _5714 = _1965 ? _5713 : g_run;
    assign _5732 = _1904 ? _5731 : _5714;
    assign _5734 = _2558 ? _1424 : _5732;
    assign _341 = _5734;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            g_run <= _1424;
        else
            g_run <= _341;
    end
    assign _1911 = g_run == _247;
    assign _343 = host_lane1_stuff;
    assign _1906 = _343 == _3801;
    assign _1907 = ~ _1906;
    assign _1912 = _1907 & _1911;
    assign _2823 = ~ _1912;
    assign _2824 = _2823 & g_data_left;
    assign _2827 = _2824 & _2826;
    assign _1900 = ~ _1894;
    assign _1901 = _1897 & _1900;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _1897 <= _1416;
        else
            _1897 <= _1894;
    end
    assign _1898 = ~ _1897;
    assign _1890 = _491[7:7];
    assign _1889 = _491[6:6];
    assign _1888 = _491[5:5];
    assign _1887 = _491[4:4];
    assign _1886 = _491[3:3];
    assign _1885 = _491[2:2];
    assign _1884 = _491[1:1];
    assign _1883 = _491[0:0];
    assign _345 = host_lane1_clk_pin;
    always @* begin
        case (_345)
        0:
            _1891 = _1883;
        1:
            _1891 = _1884;
        2:
            _1891 = _1885;
        3:
            _1891 = _1886;
        4:
            _1891 = _1887;
        5:
            _1891 = _1888;
        6:
            _1891 = _1889;
        default:
            _1891 = _1890;
        endcase
    end
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _1894 <= _1416;
        else
            _1894 <= _1891;
    end
    assign _1899 = _1894 & _1898;
    assign _347 = host_lane1_clk_edge;
    assign _1902 = _347 ? _1901 : _1899;
    assign _1961 = g_ph == _1542;
    assign _1858 = _1833 & _1857;
    assign _1859 = _1858 & g_hoff;
    assign _1958 = ~ _1859;
    assign _1957 = ~ _1853;
    assign _1959 = _1957 & _1958;
    assign _1962 = _1959 & _1961;
    assign _1963 = _1753 ? vdd : _1962;
    assign _1964 = _361 ? _1902 : _1963;
    assign _1955 = ~ _365;
    assign _1954 = _1726 | _1953;
    assign _1956 = _1954 & _1955;
    assign _1965 = _1956 & _1964;
    assign _2828 = _1965 & _2827;
    assign _2834 = _2828 & _2833;
    assign _5735 = ~ _365;
    assign _5736 = _351 & _5735;
    assign _5737 = _5736 & _2834;
    assign _5741 = _5737 ? _1416 : _5739;
    assign _5393 = _419 == _2889;
    assign _5743 = _5393 ? _1416 : _5741;
    assign _5406 = _419 == _2517;
    assign _5404 = _419 == _2888;
    assign _5407 = _5404 | _5406;
    assign _5408 = _5407 | _456;
    assign _5745 = _5408 ? _1416 : _5743;
    assign _348 = _5745;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _2397 <= _1416;
        else
            _2397 <= _348;
    end
    assign _5747 = _2397 | _5746;
    assign _349 = _5747;
    assign _1950 = ~ _365;
    assign _351 = host_pkt1_en;
    assign _1951 = _351 & _1950;
    assign _1952 = _1748 & _1951;
    assign _1953 = _1952 & _349;
    assign _5268 = _1748 & _1746;
    assign _5267 = _1726 | _898;
    assign _5269 = _5267 | _5268;
    assign _5270 = _5269 | _1953;
    assign _5272 = _5270 & _5271;
    assign _5758 = _5272 ? _5757 : g_ph;
    assign _5760 = _2558 ? _1542 : _5758;
    assign _352 = _5760;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            g_ph <= _1542;
        else
            g_ph <= _352;
    end
    assign _1854 = g_ph < _1839;
    assign _1784 = _1776[7:7];
    assign _1783 = _1776[6:6];
    assign _1782 = _1776[5:5];
    assign _1781 = _1776[4:4];
    assign _1780 = _1776[3:3];
    assign _1779 = _1776[2:2];
    assign _1778 = _1776[1:1];
    assign _1777 = _1776[0:0];
    always @* begin
        case (_357)
        0:
            _1785 = _1777;
        1:
            _1785 = _1778;
        2:
            _1785 = _1779;
        3:
            _1785 = _1780;
        4:
            _1785 = _1781;
        5:
            _1785 = _1782;
        6:
            _1785 = _1783;
        default:
            _1785 = _1784;
        endcase
    end
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _1788 <= _1416;
        else
            _1788 <= _1785;
    end
    assign _1789 = _1788 == _1739;
    assign _1808 = ~ g_hoff;
    assign _1809 = _1808 & _1789;
    assign _1857 = _1809 ? _1856 : _1854;
    assign _1848 = _1813[17:0];
    assign _1846 = _1813[18:18];
    assign _1847 = ~ _1846;
    assign _1849 = { _1847,
                     _1848 };
    assign _1844 = _1841[17:0];
    assign _1835 = _355[15:1];
    assign _1836 = { _1416,
                     _1835 };
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _1839 <= _1542;
        else
            _1839 <= _1836;
    end
    assign _1841 = { gnd,
                     _1839,
                     _1583 };
    assign _1842 = _1841[18:18];
    assign _1843 = ~ _1842;
    assign _1845 = { _1843,
                     _1844 };
    assign _1850 = _1845 < _1849;
    assign _5761 = _1850 | _1857;
    assign _5762 = _1833 & _5761;
    assign _5767 = _5762 ? _5766 : _5765;
    assign _5769 = _2558 ? _1416 : _5767;
    assign _353 = _5769;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            g_hoff <= _1416;
        else
            g_hoff <= _353;
    end
    assign _1791 = g_hoff & _1790;
    assign _1807 = _1791 ? _1806 : _1805;
    assign _1813 = { _1807,
                     _1812,
                     vdd };
    assign _1814 = _1813[18:18];
    assign _1815 = ~ _1814;
    assign _1817 = { _1815,
                     _1816 };
    assign _1769 = _1766[17:0];
    assign _1762 = { _1424,
                     _355 };
    assign _355 = host_lane1_div_int;
    assign _1758 = _355[15:1];
    assign _1760 = { _3801,
                     _1758,
                     _3801 };
    assign _1763 = _1760 - _1762;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _1766 <= _2154;
        else
            _1766 <= _1763;
    end
    assign _1767 = _1766[18:18];
    assign _1768 = ~ _1767;
    assign _1770 = { _1768,
                     _1769 };
    assign _1818 = _1770 < _1817;
    assign _1832 = _1818 & _1831;
    assign _898 = g_mode == _2998;
    assign _1755 = _1726 | _898;
    assign _1754 = _1746 & _1750;
    assign _1756 = _1754 & _1755;
    assign _1833 = _1756 & _1832;
    assign _1851 = _1833 & _1850;
    assign _1853 = _1851 & _1852;
    assign _1879 = _1853 ? _1878 : _1877;
    assign _1750 = _359 == _1584;
    assign _1751 = ~ _1750;
    assign _1748 = g_mode == _1583;
    assign _1752 = _1748 | _1751;
    assign _1745 = ~ _361;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _1742 <= _1416;
        else
            _1742 <= _1739;
    end
    assign _1735 = _491[7:7];
    assign _1734 = _491[6:6];
    assign _1733 = _491[5:5];
    assign _1732 = _491[4:4];
    assign _1731 = _491[3:3];
    assign _1730 = _491[2:2];
    assign _1729 = _491[1:1];
    assign _1728 = _491[0:0];
    assign _357 = host_lane1_data_pin;
    always @* begin
        case (_357)
        0:
            _1736 = _1728;
        1:
            _1736 = _1729;
        2:
            _1736 = _1730;
        3:
            _1736 = _1731;
        4:
            _1736 = _1732;
        5:
            _1736 = _1733;
        6:
            _1736 = _1734;
        default:
            _1736 = _1735;
        endcase
    end
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _1739 <= _1416;
        else
            _1739 <= _1736;
    end
    assign _1743 = _1739 ^ _1742;
    assign _1744 = _365 & _1743;
    assign _1746 = _1744 & _1745;
    assign _1753 = _1746 & _1752;
    assign _1882 = _1753 ? _1881 : _1879;
    assign _1903 = _361 ? _1902 : _1882;
    assign _359 = host_lane1_code;
    assign _2565 = _359 == _1584;
    assign _2566 = ~ _2565;
    assign _361 = host_lane1_clk_pin_en;
    assign _2562 = ~ _361;
    assign _363 = host_lane1_readback;
    assign _365 = host_lane1_dir;
    assign _2559 = ~ _365;
    assign _2560 = _1726 & _2559;
    assign _2561 = _2560 & _363;
    assign _2563 = _2561 & _2562;
    assign _2567 = _2563 & _2566;
    assign _2568 = _2567 & _1903;
    assign _2573 = _2568 & _2572;
    assign _5779 = _2573 ? _3801 : _5777;
    assign _5831 = _1904 ? _5830 : _5779;
    assign _1948 = _419 == _2888;
    assign _5833 = _1948 ? _3801 : _5831;
    assign _5602 = _419 == _2887;
    assign _5840 = _5602 ? _5839 : _5833;
    assign _2558 = _419 == _2889;
    assign _5847 = _2558 ? _5846 : _5840;
    assign _2555 = _419 == _2517;
    assign _2556 = _2555 | _456;
    assign _5849 = _2556 ? _3801 : _5847;
    assign _366 = _5849;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            g_mode <= _3801;
        else
            g_mode <= _366;
    end
    assign _1726 = g_mode == _1584;
    assign _1727 = _1726 & _365;
    assign _1904 = _1727 & _1903;
    assign _1914 = _1904 & _1913;
    assign _1928 = _1914 & g_data_left;
    assign _1937 = _1928 & _1936;
    assign g_rx_push = _1937 & _1942;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            g_push_r <= _1416;
        else
            g_push_r <= g_rx_push;
    end
    assign _1991 = g_push_r | _1990;
    assign _2655 = _1991 & _2654;
    assign _5453 = ~ _2652;
    assign _5454 = _5453 & _2655;
    assign _5851 = _5454 ? _2844 : _2652;
    assign _5854 = _2659 ? _5853 : _5851;
    assign _367 = _5854;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _2652 <= _1416;
        else
            _2652 <= _367;
    end
    assign _2658 = _2652 | _2655;
    assign _2657 = ~ _2620;
    assign _2659 = _2657 & _2658;
    assign _2618 = _424 & _422;
    assign _2619 = ~ _2618;
    assign _2315 = ~ g_rx_push_0;
    assign _2309 = g_bitpos_0 + _2547;
    assign _2304 = ~ _2241;
    assign g_tx_bit_0 = _2294 & _2302;
    assign _2305 = g_tx_bit_0 & _2304;
    assign _2306 = _2305 & g_data_left_0;
    assign _2307 = _2266 | _2306;
    assign _2310 = _2307 ? _2309 : g_bitpos_0;
    assign _2312 = _2310 == _1424;
    assign _2313 = ~ _2312;
    assign _2278 = _2277 & _422;
    assign _2314 = _2278 & _2313;
    assign _2316 = _2314 & _2315;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _2319 <= _1416;
        else
            _2319 <= _2316;
    end
    assign _2271 = g_bitpos_0 == _2887;
    assign g_rx_push_0 = _2266 & _2271;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            g_push_r_0 <= _1416;
        else
            g_push_r_0 <= g_rx_push_0;
    end
    assign _2320 = g_push_r_0 | _2319;
    assign _2620 = _2320 & _2619;
    assign _4869 = _2620 | _2659;
    assign _369 = host_rx_to_tx;
    assign _4870 = _369 & _4869;
    assign _370 = _4870;
    assign _4268 = _370 | _4267;
    assign _4270 = _4268 & _4269;
    assign _5855 = _4270 ^ _5568;
    assign _5861 = _5855 ? _5860 : _371;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _5864 <= _2014;
        else
            _5864 <= _5861;
    end
    assign _371 = _5864;
    assign f_tx_empty = _371 == _2014;
    assign _2813 = ~ _422;
    assign _2814 = _424 & _2813;
    assign _2816 = _2814 ? _2815 : f_tx_empty;
    assign _5052 = _2816 ? _1590 : _5050;
    assign _5871 = g_byte_0[7:1];
    assign _5872 = { _2537,
                     _5871 };
    assign _5869 = g_byte_0[6:0];
    assign _5870 = { _5869,
                     _2537 };
    assign _5873 = _374 ? _5872 : _5870;
    assign _5874 = _2266 ? _5873 : _5868;
    assign _5875 = _2257 ? _5874 : _5868;
    assign _5876 = _2242 ? _5875 : _5868;
    assign _5877 = _2546 ? _5868 : _5876;
    assign _5865 = g_data_left_0 ? _5053 : g_byte_0;
    assign _5866 = _2241 ? g_byte_0 : _5865;
    assign _5867 = _2302 ? _5866 : g_byte_0;
    assign _5868 = _2294 ? _5867 : g_byte_0;
    assign _5878 = _2233 ? _5877 : _5868;
    assign _372 = _5878;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            g_byte_0 <= _1592;
        else
            g_byte_0 <= _372;
    end
    assign _5053 = _2811 ? _5052 : g_byte_0;
    assign _5054 = _5053[0:0];
    assign _5062 = { _5054,
                     _5055,
                     _5056,
                     _5057,
                     _5058,
                     _5059,
                     _5060,
                     _5061 };
    assign _374 = host_lane0_lsb_first;
    assign _5063 = _374 ? _5053 : _5062;
    assign _5064 = _5063[0:0];
    assign _5886 = g_bitpos_0 + _2547;
    assign _376 = host_lane0_skip;
    assign _2262 = g_cnt_0[5:0];
    assign _2263 = _2262 < _376;
    assign _2264 = ~ _2263;
    assign _2258 = g_cnt_0[15:6];
    assign _2260 = _2258 == _1428;
    assign _2261 = ~ _2260;
    assign _2265 = _2261 | _2264;
    assign _2266 = _2257 & _2265;
    assign _5887 = _2266 ? _5886 : _5884;
    assign _5888 = _2257 ? _5887 : _5884;
    assign _5889 = _2242 ? _5888 : _5884;
    assign _5890 = _2546 ? _5884 : _5889;
    assign _5880 = g_bitpos_0 + _2547;
    assign _5881 = g_data_left_0 ? _5880 : g_bitpos_0;
    assign _5882 = _2241 ? g_bitpos_0 : _5881;
    assign _5883 = _2302 ? _5882 : g_bitpos_0;
    assign _5884 = _2294 ? _5883 : g_bitpos_0;
    assign _5891 = _2233 ? _5890 : _5884;
    assign _5893 = _2497 ? _1424 : _5891;
    assign _377 = _5893;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            g_bitpos_0 <= _1424;
        else
            g_bitpos_0 <= _377;
    end
    always @* begin
        case (g_bitpos_0)
        0:
            _5072 = _5064;
        1:
            _5072 = _5065;
        2:
            _5072 = _5066;
        3:
            _5072 = _5067;
        4:
            _5072 = _5068;
        5:
            _5072 = _5069;
        6:
            _5072 = _5070;
        default:
            _5072 = _5071;
        endcase
    end
    assign _379 = host_lane0_crc_inv;
    assign _381 = host_lane0_init;
    assign _5946 = g_crc_0[30:0];
    assign _5948 = { _5946,
                     _1416 };
    assign _5939 = g_crc_0[31:31];
    assign _5940 = _2537 ^ _5939;
    assign _5942 = _5940 ? _390 : _3029;
    assign _5936 = g_crc_0[30:0];
    assign _5938 = { _5936,
                     _1416 };
    assign _5943 = _5938 ^ _5942;
    assign _383 = host_lane0_len_pos;
    assign _5932 = g_cnt_0[5:0];
    assign _5933 = _5932 < _383;
    assign _5934 = ~ _5933;
    assign _5927 = g_cnt_0[15:6];
    assign _5929 = _5927 == _1428;
    assign _5930 = ~ _5929;
    assign _385 = host_lane0_crc_resid;
    assign _5926 = ~ _385;
    assign _5931 = _5926 | _5930;
    assign _5935 = _5931 | _5934;
    assign _5944 = _5935 ? _5943 : _5925;
    assign _2243 = _2233 & _2242;
    assign _2257 = _2243 & g_data_left_0;
    assign _5945 = _2257 ? _5944 : _5925;
    assign _387 = host_lane0_crc_width;
    assign _5903 = g_left_0 - _4727;
    assign _5904 = _4780 ? _5903 : _5901;
    assign _5905 = _2242 ? _5904 : _5901;
    assign _5906 = _2546 ? _5901 : _5905;
    assign _5897 = g_left_0 - _4727;
    assign _5898 = g_data_left_0 ? g_left_0 : _5897;
    assign _5899 = _2241 ? g_left_0 : _5898;
    assign _5900 = _2302 ? _5899 : g_left_0;
    assign _5901 = _2294 ? _5900 : g_left_0;
    assign _5907 = _2233 ? _5906 : _5901;
    assign _5908 = _5895 ? _387 : _5907;
    assign _5910 = _2497 ? _2014 : _5908;
    assign _388 = _5910;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            g_left_0 <= _2014;
        else
            g_left_0 <= _388;
    end
    assign _2300 = g_left_0 == _2014;
    assign _2301 = ~ _2300;
    assign _4778 = ~ g_data_left_0;
    assign _4777 = _2233 & _2242;
    assign _4779 = _4777 & _4778;
    assign _4780 = _4779 & _2301;
    assign _5949 = _4780 ? _5948 : _5945;
    assign _2242 = ~ _2241;
    assign _5950 = _2242 ? _5949 : _5925;
    assign _5951 = _2546 ? _5925 : _5950;
    assign _390 = host_lane0_poly;
    assign _5917 = g_crc_0[31:31];
    assign _5918 = _5074 ^ _5917;
    assign _5920 = _5918 ? _390 : _3029;
    assign _5914 = g_crc_0[30:0];
    assign _5916 = { _5914,
                     _1416 };
    assign _5921 = _5916 ^ _5920;
    assign _5911 = g_crc_0[30:0];
    assign _5913 = { _5911,
                     _1416 };
    assign _5922 = g_data_left_0 ? _5921 : _5913;
    assign _5923 = _2241 ? g_crc_0 : _5922;
    assign _5924 = _2302 ? _5923 : g_crc_0;
    assign _5925 = _2294 ? _5924 : g_crc_0;
    assign _5952 = _2233 ? _5951 : _5925;
    assign _5953 = _2497 ? _381 : _5952;
    assign _5955 = _2495 ? _3029 : _5953;
    assign _391 = _5955;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            g_crc_0 <= _3029;
        else
            g_crc_0 <= _391;
    end
    assign _4784 = g_crc_0[31:31];
    assign _4785 = _4784 ^ _379;
    assign _5073 = g_data_left_0 ? _5072 : _4785;
    assign _5074 = _2241 ? _2543 : _5073;
    assign _5956 = _2302 ? _5074 : g_last_0;
    assign _5957 = _2294 ? _5956 : g_last_0;
    assign _5959 = _2233 ? _5958 : _5957;
    assign _5961 = _2497 ? _2844 : _5959;
    assign _392 = _5961;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            g_last_0 <= vdd;
        else
            g_last_0 <= _392;
    end
    assign _2542 = ~ g_last_0;
    assign _2539 = _399 == _1583;
    assign _2543 = _2539 ? _2542 : gnd;
    assign _5963 = _413 == _1583;
    assign _5964 = _5963 ? _2071 : g_prev_0;
    assign _5965 = _2233 ? _5964 : g_prev_0;
    assign _5967 = _2497 ? _2844 : _5965;
    assign _393 = _5967;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _393;
    end
    assign _2536 = _2071 == g_prev_0;
    assign _5968 = _2162 ? _2071 : _2532;
    assign _5969 = _2233 ? _2532 : _5968;
    assign _394 = _5969;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _2532 <= _1416;
        else
            _2532 <= _394;
    end
    assign _2528 = ~ _2162;
    assign _5971 = _2162 ? _2844 : _2526;
    assign _5973 = _2233 ? _1416 : _5971;
    assign _5975 = _2497 ? _1416 : _5973;
    assign _395 = _5975;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _2526 <= _1416;
        else
            _2526 <= _395;
    end
    assign _2522 = ~ _417;
    assign _2523 = _2082 & _2522;
    assign _2527 = _2523 & _2526;
    assign _2529 = _2527 & _2528;
    assign _2533 = _2529 ? _2532 : _2071;
    assign _2521 = _413 == _1583;
    assign _2537 = _2521 ? _2536 : _2533;
    assign _2544 = _2537 == _2543;
    assign _2545 = ~ _2544;
    assign _2546 = _2241 & _2545;
    assign _5986 = _2546 ? _5981 : _5985;
    assign _5977 = g_cnt_0 + _6236;
    assign _5978 = g_data_left_0 ? _5977 : g_cnt_0;
    assign _5979 = _2241 ? g_cnt_0 : _5978;
    assign _5980 = _2302 ? _5979 : g_cnt_0;
    assign _5981 = _2294 ? _5980 : g_cnt_0;
    assign _5987 = _2233 ? _5986 : _5981;
    assign _5989 = _2497 ? _1542 : _5987;
    assign _396 = _5989;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            g_cnt_0 <= _1542;
        else
            g_cnt_0 <= _396;
    end
    assign g_data_left_0 = g_cnt_0 < _2255;
    assign _2295 = _2241 | g_data_left_0;
    assign _2302 = _2295 | _2301;
    assign _6006 = _2302 ? _6005 : g_run_0;
    assign _6007 = _2294 ? _6006 : g_run_0;
    assign _6025 = _2233 ? _6024 : _6007;
    assign _6027 = _2497 ? _1424 : _6025;
    assign _397 = _6027;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            g_run_0 <= _1424;
        else
            g_run_0 <= _397;
    end
    assign _2240 = g_run_0 == _223;
    assign _399 = host_lane0_stuff;
    assign _2235 = _399 == _3801;
    assign _2236 = ~ _2235;
    assign _2241 = _2236 & _2240;
    assign _2807 = ~ _2241;
    assign _2808 = _2807 & g_data_left_0;
    assign _2811 = _2808 & _2810;
    assign _2229 = ~ _2223;
    assign _2230 = _2226 & _2229;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _2226 <= _1416;
        else
            _2226 <= _2223;
    end
    assign _2227 = ~ _2226;
    assign _2219 = _491[7:7];
    assign _2218 = _491[6:6];
    assign _2217 = _491[5:5];
    assign _2216 = _491[4:4];
    assign _2215 = _491[3:3];
    assign _2214 = _491[2:2];
    assign _2213 = _491[1:1];
    assign _2212 = _491[0:0];
    assign _401 = host_lane0_clk_pin;
    always @* begin
        case (_401)
        0:
            _2220 = _2212;
        1:
            _2220 = _2213;
        2:
            _2220 = _2214;
        3:
            _2220 = _2215;
        4:
            _2220 = _2216;
        5:
            _2220 = _2217;
        6:
            _2220 = _2218;
        default:
            _2220 = _2219;
        endcase
    end
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _2223 <= _1416;
        else
            _2223 <= _2220;
    end
    assign _2228 = _2223 & _2227;
    assign _403 = host_lane0_clk_edge;
    assign _2231 = _403 ? _2230 : _2228;
    assign _2290 = g_ph_0 == _1542;
    assign _2187 = _2162 & _2186;
    assign _2188 = _2187 & g_hoff_0;
    assign _2287 = ~ _2188;
    assign _2286 = ~ _2182;
    assign _2288 = _2286 & _2287;
    assign _2291 = _2288 & _2290;
    assign _2292 = _2085 ? vdd : _2291;
    assign _2293 = _417 ? _2231 : _2292;
    assign _2284 = ~ _422;
    assign _2283 = _2058 | _2282;
    assign _2285 = _2283 & _2284;
    assign _2294 = _2285 & _2293;
    assign _2812 = _2294 & _2811;
    assign _2818 = _2812 & _2817;
    assign _6028 = ~ _422;
    assign _6029 = _424 & _6028;
    assign _6030 = _6029 & _2818;
    assign _6034 = _6030 ? _1416 : _6032;
    assign _6036 = _5201 ? _1416 : _6034;
    assign _6038 = _5199 ? _1416 : _6036;
    assign _404 = _6038;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _2371 <= _1416;
        else
            _2371 <= _404;
    end
    assign _6040 = _2371 | _6039;
    assign _405 = _6040;
    assign _2279 = ~ _422;
    assign _2280 = _424 & _2279;
    assign _2281 = _2080 & _2280;
    assign _2282 = _2281 & _405;
    assign _5102 = _2080 & _2078;
    assign _5101 = _2058 | _884;
    assign _5103 = _5101 | _5102;
    assign _5104 = _5103 | _2282;
    assign _5106 = _5104 & _5105;
    assign _6051 = _5106 ? _6050 : g_ph_0;
    assign _6053 = _2497 ? _1542 : _6051;
    assign _406 = _6053;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            g_ph_0 <= _1542;
        else
            g_ph_0 <= _406;
    end
    assign _2183 = g_ph_0 < _2168;
    assign _2113 = _1776[7:7];
    assign _2112 = _1776[6:6];
    assign _2111 = _1776[5:5];
    assign _2110 = _1776[4:4];
    assign _2109 = _1776[3:3];
    assign _2108 = _1776[2:2];
    assign _2107 = _1776[1:1];
    assign _408 = pins_hn;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _1776 <= _1592;
        else
            _1776 <= _408;
    end
    assign _2106 = _1776[0:0];
    always @* begin
        case (_415)
        0:
            _2114 = _2106;
        1:
            _2114 = _2107;
        2:
            _2114 = _2108;
        3:
            _2114 = _2109;
        4:
            _2114 = _2110;
        5:
            _2114 = _2111;
        6:
            _2114 = _2112;
        default:
            _2114 = _2113;
        endcase
    end
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _2117 <= _1416;
        else
            _2117 <= _2114;
    end
    assign _2118 = _2117 == _2071;
    assign _2137 = ~ g_hoff_0;
    assign _2138 = _2137 & _2118;
    assign _2186 = _2138 ? _2185 : _2183;
    assign _2177 = _2142[17:0];
    assign _2175 = _2142[18:18];
    assign _2176 = ~ _2175;
    assign _2178 = { _2176,
                     _2177 };
    assign _2173 = _2170[17:0];
    assign _2164 = _411[15:1];
    assign _2165 = { _1416,
                     _2164 };
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _2168 <= _1542;
        else
            _2168 <= _2165;
    end
    assign gnd = 1'b0;
    assign _2170 = { gnd,
                     _2168,
                     _1583 };
    assign _2171 = _2170[18:18];
    assign _2172 = ~ _2171;
    assign _2174 = { _2172,
                     _2173 };
    assign _2179 = _2174 < _2178;
    assign _6054 = _2179 | _2186;
    assign _6055 = _2162 & _6054;
    assign _6060 = _6055 ? _6059 : _6058;
    assign _6062 = _2497 ? _1416 : _6060;
    assign _409 = _6062;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            g_hoff_0 <= _1416;
        else
            g_hoff_0 <= _409;
    end
    assign _2120 = g_hoff_0 & _2119;
    assign _2136 = _2120 ? _2135 : _2134;
    assign _2142 = { _2136,
                     _2141,
                     vdd };
    assign _2143 = _2142[18:18];
    assign _2144 = ~ _2143;
    assign _2146 = { _2144,
                     _2145 };
    assign _2101 = _2098[17:0];
    assign _2094 = { _1424,
                     _411 };
    assign _411 = host_lane0_div_int;
    assign _2090 = _411[15:1];
    assign _2092 = { _3801,
                     _2090,
                     _3801 };
    assign _2095 = _2092 - _2094;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _2098 <= _2154;
        else
            _2098 <= _2095;
    end
    assign _2099 = _2098[18:18];
    assign _2100 = ~ _2099;
    assign _2102 = { _2100,
                     _2101 };
    assign _2147 = _2102 < _2146;
    assign _2161 = _2147 & _2160;
    assign _884 = g_mode_0 == _2998;
    assign _2087 = _2058 | _884;
    assign _2086 = _2078 & _2082;
    assign _2088 = _2086 & _2087;
    assign _2162 = _2088 & _2161;
    assign _2180 = _2162 & _2179;
    assign _2182 = _2180 & _2181;
    assign _2208 = _2182 ? _2207 : _2206;
    assign _413 = host_lane0_code;
    assign _2082 = _413 == _1584;
    assign _2083 = ~ _2082;
    assign _2084 = _2080 | _2083;
    assign _2077 = ~ _417;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _2074 <= _1416;
        else
            _2074 <= _2071;
    end
    assign _2067 = _491[7:7];
    assign _2066 = _491[6:6];
    assign _2065 = _491[5:5];
    assign _2064 = _491[4:4];
    assign _2063 = _491[3:3];
    assign _2062 = _491[2:2];
    assign _2061 = _491[1:1];
    assign _2060 = _491[0:0];
    assign _415 = host_lane0_data_pin;
    always @* begin
        case (_415)
        0:
            _2068 = _2060;
        1:
            _2068 = _2061;
        2:
            _2068 = _2062;
        3:
            _2068 = _2063;
        4:
            _2068 = _2064;
        5:
            _2068 = _2065;
        6:
            _2068 = _2066;
        default:
            _2068 = _2067;
        endcase
    end
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _2071 <= _1416;
        else
            _2071 <= _2068;
    end
    assign _2075 = _2071 ^ _2074;
    assign _2076 = _422 & _2075;
    assign _2078 = _2076 & _2077;
    assign _2085 = _2078 & _2084;
    assign _2211 = _2085 ? _2210 : _2208;
    assign _417 = host_lane0_clk_pin_en;
    assign _2232 = _417 ? _2231 : _2211;
    assign _2058 = g_mode_0 == _1584;
    assign _2059 = _2058 & _422;
    assign _2233 = _2059 & _2232;
    assign _6124 = _2233 ? _6123 : _6072;
    assign _2277 = _419 == _2516;
    assign _6126 = _2277 ? _3801 : _6124;
    assign _5895 = _419 == _2893;
    assign _6133 = _5895 ? _6132 : _6126;
    assign _2497 = _419 == _2547;
    assign _6140 = _2497 ? _6139 : _6133;
    assign _2494 = _419 == _2517;
    assign _2495 = _2494 | _456;
    assign _6142 = _2495 ? _3801 : _6140;
    assign _418 = _6142;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            g_mode_0 <= _3801;
        else
            g_mode_0 <= _418;
    end
    assign _2080 = g_mode_0 == _1583;
    assign _2367 = _2080 | _2058;
    assign _5201 = _419 == _2547;
    assign _6148 = _5201 ? _2844 : _2365;
    assign _5197 = _419 == _2517;
    assign _3855 = _992[90:88];
    assign _3854 = _986[90:88];
    assign _3853 = _980[90:88];
    assign _3852 = _487[90:88];
    always @* begin
        case (f_winner)
        0:
            f_w_tx_pin = _3852;
        1:
            f_w_tx_pin = _3853;
        2:
            f_w_tx_pin = _3854;
        default:
            f_w_tx_pin = _3855;
        endcase
    end
    assign _3848 = _992[87:87];
    assign _3847 = _986[87:87];
    assign _3846 = _980[87:87];
    assign _3845 = _487[87:87];
    always @* begin
        case (f_winner)
        0:
            _3849 = _3845;
        1:
            _3849 = _3846;
        2:
            _3849 = _3847;
        default:
            _3849 = _3848;
        endcase
    end
    assign _6143 = ~ _3849;
    assign _6144 = _1559 & _6143;
    assign _6146 = _6144 ? f_w_tx_pin : _1424;
    assign _419 = _6146;
    assign _5195 = _419 == _2516;
    assign _5198 = _5195 | _5197;
    assign _5199 = _5198 | _456;
    assign _6150 = _5199 ? _1416 : _6148;
    assign _420 = _6150;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _2365 <= _1416;
        else
            _2365 <= _420;
    end
    assign _422 = host_lane0_dir;
    assign _2361 = ~ _422;
    assign _424 = host_pkt0_en;
    assign _2362 = _424 & _2361;
    assign _2366 = _2362 & _2365;
    assign _2368 = _2366 & _2367;
    assign _2373 = _2368 & _2372;
    assign _2378 = _2373 & _2377;
    assign f_pkt_tx_req0 = _2378 & _2344;
    assign _2382 = f_pkt_tx_req0 | _2381;
    assign f_pkt_g0 = _2360 & _2382;
    assign _6151 = f_pkt_g0 & _2381;
    assign _6153 = _6151 | _6152;
    assign _6155 = _6153 | _6154;
    assign _426 = host_spec_locs_we;
    assign f_spec_we = _426 & _1617;
    assign _6157 = f_spec_we ? _1416 : _6155;
    assign _427 = _6157;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _2000 <= _1416;
        else
            _2000 <= _427;
    end
    assign _2359 = ~ _2000;
    assign _1638 = ~ f_sweeping;
    assign _429 = host_rec_we;
    assign _1637 = _429 & _1617;
    assign f_store_we = _1637 & _1638;
    assign _6161 = f_pf_n + _2547;
    assign _6162 = _6159 ? _6161 : f_pf_n;
    assign _6164 = _4145 ? _1424 : _6162;
    assign _6165 = _5038 ? _1424 : _6164;
    assign _430 = _6165;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            f_pf_n <= _1424;
        else
            f_pf_n <= _430;
    end
    assign _2023 = f_pf_n[2:2];
    assign _2024 = ~ _2023;
    assign _2019 = f_beat_r < _2517;
    assign _2025 = _2017 ? _2024 : _2019;
    assign f_fetch_rd = f_in_fetch & _2025;
    assign _2027 = f_fetch_rd | f_sweeping;
    assign _2028 = _2027 | f_store_we;
    assign _2358 = ~ _2028;
    assign _2360 = _2358 & _2359;
    assign _2425 = _2360 & _2424;
    assign _2428 = _2425 & _2427;
    assign _2430 = _2428 & _2429;
    assign _2431 = _2430 & f_in_eval;
    assign _2432 = _2431 & _451;
    assign _2433 = _2432 & f_pf_on;
    assign _2436 = _2433 & _2435;
    assign _6159 = _2436 | _6158;
    assign _6167 = _4145 ? _1416 : _6159;
    assign _6168 = _5038 ? _1416 : _6167;
    assign _431 = _6168;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            f_pf_infl <= _1416;
        else
            f_pf_infl <= _431;
    end
    assign _6172 = f_pf_infl & _6171;
    assign _6173 = _6172 ? _261 : f_shadow0;
    assign _432 = _6173;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            f_shadow0 <= _475;
        else
            f_shadow0 <= _432;
    end
    assign _2797 = f_shadow0[63:0];
    assign _4933 = _2797[26:24];
    assign _4932 = _585[26:24];
    assign _4934 = _2017 ? _4933 : _4932;
    assign _4930 = _992[93:91];
    assign _4929 = _986[93:91];
    assign _4928 = _980[93:91];
    assign _4927 = _487[93:91];
    always @* begin
        case (f_winner)
        0:
            _4931 = _4927;
        1:
            _4931 = _4928;
        2:
            _4931 = _4929;
        default:
            _4931 = _4930;
        endcase
    end
    assign f_a_rst = f_entry_now ? _4934 : _4931;
    assign _6174 = f_a_rst[1:1];
    assign _6175 = f_act_en & _6174;
    assign _6185 = _6175 ? _6184 : _6182;
    assign _6187 = _2922 ? _1542 : _6185;
    assign _433 = _6187;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _530 <= _1542;
        else
            _530 <= _433;
    end
    assign _1024 = _980[25:24];
    always @* begin
        case (_1024)
        0:
            _1025 = f_clk0;
        1:
            _1025 = _530;
        2:
            _1025 = _533;
        default:
            _1025 = _533;
        endcase
    end
    assign _1027 = _1025 == _1413;
    assign _1118 = _1027 ? _1117 : _1114;
    assign _513 = { f_in_eval,
                    f_in_eval };
    assign _514 = { _513,
                    _513 };
    assign _515 = { _514,
                    _514 };
    assign _992 = f_rec[511:400];
    assign f_chgmask3 = _992[23:16];
    assign _986 = f_rec[399:288];
    assign f_chgmask2 = _986[23:16];
    assign f_chgmask0 = _487[23:16];
    always @* begin
        case (f_winner)
        0:
            _6193 = f_chgmask0;
        1:
            _6193 = f_chgmask1;
        2:
            _6193 = f_chgmask2;
        default:
            _6193 = f_chgmask3;
        endcase
    end
    assign _6194 = _1559 ? _6193 : _1592;
    assign _6195 = ~ _6194;
    assign f_watch = _585[57:50];
    assign _6190 = ~ f_watch;
    assign _6191 = f_changed_all & _6190;
    assign _6196 = _6191 & _6195;
    assign _435 = host_keep_chg;
    assign _6188 = f_in_eval & _435;
    assign _6197 = _6188 ? _6196 : _1592;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _6200 <= _1592;
        else
            _6200 <= _6197;
    end
    assign f_kept = _6200;
    assign _516 = f_kept & _515;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _510 <= _1592;
        else
            _510 <= _494;
    end
    assign f_chg_now = _494 ^ _510;
    assign _6202 = _471 == _1584;
    assign _6204 = _6202 ? _1592 : f_changed;
    assign _6201 = _471 == _1583;
    assign _6205 = _6201 ? f_changed_all : _6204;
    assign _6207 = _2922 ? _1592 : _6205;
    assign _437 = _6207;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            f_changed <= _1592;
        else
            f_changed <= _437;
    end
    assign _512 = f_changed | f_chg_now;
    assign f_changed_all = _512 | _516;
    assign _1018 = f_changed_all & f_chgmask1;
    assign _1020 = _1018 == _1592;
    assign _1021 = ~ _1020;
    assign f_chgmask1 = _980[23:16];
    assign _1017 = f_chgmask1 == _1592;
    assign _1022 = _1017 | _1021;
    assign _1011 = _980[7:0];
    assign _1009 = _980[15:8];
    assign _439 = pins_in;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _491 <= _1592;
        else
            _491 <= _439;
    end
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _494 <= _1592;
        else
            _494 <= _491;
    end
    assign _1010 = _494 ^ _1009;
    assign _1012 = _1010 & _1011;
    assign _1014 = _1012 == _1592;
    assign _980 = f_rec[287:176];
    assign f_valid1 = _980[111:111];
    assign _1015 = f_valid1 & _1014;
    assign _1023 = _1015 & _1022;
    assign _1119 = _1023 & _1118;
    assign _1129 = _1119 & _1128;
    assign _1168 = _1129 & _1167;
    assign _1169 = f_in_eval & _1168;
    assign _1173 = _1169 & _1172;
    assign f_fire1 = _1173 & _1007;
    assign _1345 = f_fire1 ? _1583 : _1343;
    assign f_winner = f_fire0 ? _3801 : _1345;
    always @* begin
        case (f_winner)
        0:
            _6217 = _4099;
        1:
            _6217 = _4103;
        2:
            _6217 = _4108;
        default:
            _6217 = _4113;
        endcase
    end
    assign _6218 = _6217 == _1567;
    assign _6219 = ~ _6218;
    assign _6220 = _6219 ? _6217 : _1567;
    assign _441 = host_recover_loc;
    assign _6211 = _2922 ? _441 : _6210;
    assign _442 = _6211;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _6210 <= _2014;
        else
            _6210 <= _442;
    end
    assign f_policy = _585[59:58];
    assign _6214 = f_policy == _1584;
    assign _6215 = _6214 ? _6210 : _1567;
    assign _6216 = f_viol_now ? _6215 : _1567;
    assign _6221 = _1559 ? _6220 : _6216;
    assign _6212 = _471 == _1584;
    assign _6222 = _6212 ? _6221 : _1567;
    assign _6223 = _2922 ? _150 : _6222;
    assign _443 = _6223;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _1567 <= _2014;
        else
            _1567 <= _443;
    end
    assign _4099 = _487[110:105];
    assign _4100 = _4099 == _1567;
    assign _4101 = ~ _4100;
    assign _4102 = f_valid0 & _4101;
    assign _4107 = _4102 | _4106;
    assign _4112 = _4107 | _4111;
    assign _4117 = _4112 | _4116;
    assign _4098 = f_in_eval & _451;
    assign _4118 = _4098 & _4117;
    assign _4145 = _4118 & _4144;
    assign _6225 = _4145 ? _2844 : f_pf_on;
    assign _5036 = ~ _2017;
    assign _5037 = f_in_fetch & _5036;
    assign _5035 = _2922 | _2703;
    assign _5038 = _5035 | _5037;
    assign _6227 = _5038 ? _1416 : _6225;
    assign _444 = _6227;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            f_pf_on <= _1416;
        else
            f_pf_on <= _444;
    end
    assign vdd = 1'b1;
    assign _446 = clear;
    assign _448 = clock;
    assign _6228 = ~ _2703;
    assign _6229 = _2017 & _6228;
    assign _449 = _6229;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _2006 <= _1416;
        else
            _2006 <= _449;
    end
    assign _451 = host_fetch_ahead;
    assign _2007 = _451 | _2006;
    assign _2002 = f_beat_r == _1424;
    assign _2003 = f_in_fetch & _2002;
    assign _2008 = _2003 & _2007;
    assign _2012 = _2008 & f_pf_on;
    assign _2017 = _2012 & _2016;
    assign _2703 = _2017 & _2702;
    assign _2693 = f_beat_r == _2517;
    assign _2694 = f_in_fetch & _2693;
    assign f_entry_now = _2694 | _2703;
    assign f_act_en = f_entry_now | _1559;
    assign _6231 = f_act_en & _6230;
    assign _6241 = _6231 ? _6240 : _6238;
    assign _6243 = _2922 ? _1542 : _6241;
    assign _452 = _6243;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            f_clk0 <= _1542;
        else
            f_clk0 <= _452;
    end
    assign _2978 = _585[33:32];
    always @* begin
        case (_2978)
        0:
            _2979 = f_clk0;
        1:
            _2979 = _530;
        2:
            _2979 = _533;
        default:
            _2979 = _533;
        endcase
    end
    assign _2977 = _585[49:34];
    assign _2980 = _2977 < _2979;
    assign _585 = f_rec[63:0];
    assign _2975 = _585[31:31];
    assign _2973 = ~ _1559;
    assign _2974 = f_in_eval & _2973;
    assign _2976 = _2974 & _2975;
    assign _2981 = _2976 & _2980;
    assign _2986 = _2981 & _2985;
    assign _2994 = _2986 | f_unexp_now;
    assign f_viol_now = _2994 | f_amb_now;
    assign _6249 = f_viol_now ? _6248 : f_beat_r;
    assign _6252 = _1559 ? _6251 : _6249;
    assign _6245 = _471 == _1584;
    assign _6253 = _6245 ? _6252 : f_beat_r;
    assign _6244 = _471 == _1583;
    assign _6258 = _6244 ? _6257 : _6253;
    assign _6260 = _2922 ? _1424 : _6258;
    assign _453 = _6260;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            f_beat_r <= _1424;
        else
            f_beat_r <= _453;
    end
    assign _545 = f_beat_r == _1424;
    assign f_in_fetch = _471 == _1583;
    assign _546 = f_in_fetch & _545;
    assign _6265 = _546 ? _1360 : _6264;
    assign _6261 = _471 == _1583;
    assign _6266 = _6261 ? _6265 : _476;
    assign _454 = _6266;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _476 <= _475;
        else
            _476 <= _454;
    end
    assign f_rec = { _476,
                     _479,
                     _482,
                     _485 };
    assign _487 = f_rec[175:64];
    assign f_valid0 = _487[111:111];
    assign _501 = f_valid0 & _500;
    assign _523 = _501 & _522;
    assign _835 = _523 & _834;
    assign _918 = _835 & _917;
    assign _965 = _918 & _964;
    assign f_in_eval = _471 == _1584;
    assign _966 = f_in_eval & _965;
    assign _975 = _966 & _974;
    assign f_fire0 = _975 & _1007;
    assign _1444 = f_fire0 | f_fire1;
    assign _1445 = _1444 | f_fire2;
    assign _1559 = _1445 | f_fire3;
    assign _6285 = _1559 ? _6284 : _6282;
    assign _6270 = _471 == _2998;
    assign _6272 = _6270 ? _3801 : _471;
    assign _6268 = _471 == _1584;
    assign _6286 = _6268 ? _6285 : _6272;
    assign _6267 = _471 == _1583;
    assign _6289 = _6267 ? _6288 : _6286;
    assign _456 = host_stop;
    assign _6291 = _456 ? _3801 : _6289;
    assign _6293 = _2922 ? _1583 : _6291;
    assign _457 = _6293;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            _471 <= _3801;
        else
            _471 <= _457;
    end
    assign _1617 = _471 == _3801;
    assign _459 = host_verify;
    assign _3968 = _459 & _1617;
    assign _3970 = _3968 & _3969;
    assign _6295 = _3970 ? _2844 : f_sweeping;
    assign _6305 = f_sweeping ? _6304 : _6295;
    assign _460 = _6305;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            f_sweeping <= _1416;
        else
            f_sweeping <= _460;
    end
    assign _6318 = f_sweeping ? _6317 : _6311;
    assign _461 = _6318;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            f_image_valid <= _1416;
        else
            f_image_valid <= _461;
    end
    assign _463 = host_start;
    assign _2921 = _463 & f_image_valid;
    assign _2922 = _2921 & _2872;
    assign _6353 = _2922 ? _1592 : _6351;
    assign _464 = _6353;
    always @(posedge _448 or posedge _446) begin
        if (_446)
            f_pout <= _1592;
        else
            f_pout <= _464;
    end
    assign _3893 = f_pout[7:7];
    assign _466 = host_pin_src;
    assign _3889 = _466[23:21];
    always @* begin
        case (_3889)
        0:
            _3900 = _3893;
        1:
            _3900 = f_lane0_out;
        2:
            _3900 = _3894;
        3:
            _3900 = _3895;
        4:
            _3900 = _3897;
        5:
            _3900 = f_lane1_out;
        6:
            _3900 = _3898;
        default:
            _3900 = _3899;
        endcase
    end
    assign _3964 = { _3900,
                     _3909,
                     _3918,
                     _3927,
                     _3936,
                     _3945,
                     _3954,
                     _3963 };
    assign _6355 = _3964 & _6354;
    assign pins_out = _6355;
    assign pins_oe = _3967;
    assign st_running = _3814;
    assign st_in_entry = f_in_fetch;
    assign st_cur_loc = _1567;
    assign st_accepting = _3813;
    assign st_taken = _3811;
    assign st_taken_edge = _3808;
    assign st_viol = _3805;
    assign st_viol_kind = _3802;
    assign st_timestamp = ts_reg;
    assign st_tx_full = _2622;
    assign st_tx_empty = f_tx_empty;
    assign st_rx_data = _3797;
    assign st_rx_empty = _3583;
    assign st_vlog_data = _3581;
    assign st_vlog_empty = _3022;
    assign st_cov_rdata = _3030;
    assign st_irq = _3026;
    assign st_halted_viol = _2957;
    assign st_rx_overflow = _2950;
    assign st_vlog_overflow = _2932;
    assign st_cov_overrun = _2925;
    assign st_host_err = _2906;
    assign st_host_err_cause = _2911;
    assign st_lane_active = _2851;
    assign st_image_valid = f_image_valid;
    assign st_verify_busy = f_sweeping;
    assign st_tx_collision = _2843;
    assign st_drops = _2790;
    assign st_lane_status = _2617;
    assign st_pkt_busy = _271;
    assign st_pkt_rdata = _2471;
    assign st_pkt_cnt = _2465;
    assign st_cnt = _848;
    assign st_crc = _2464;
    assign st_spec_locs = _1707;
    assign ram_rec_addr = _2461;
    assign ram_rec_re = _2437;
    assign ram_rec_we = _2356;
    assign ram_rec_wdata = _2355;
    assign ram_rec_bm = _1703;
    assign ram_cov_addr = _1636;
    assign ram_cov_re = _1631;
    assign ram_cov_we = _1628;
    assign ram_cov_wdata = _1615;

endmodule
