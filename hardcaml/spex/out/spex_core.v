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
    input [8:0] host_cov_addr;
    input [127:0] host_rec_wdata;
    input [7:0] host_pkt_wdata;
    input [8:0] host_rec_waddr;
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
    input [6:0] host_start_loc;
    input [1:0] host_role;
    input [2:0] host_crc_cfg;
    input [15:0] host_lane1_sync_mask;
    input [15:0] host_lane1_sync;
    input [15:0] host_lane0_sync_mask;
    input [15:0] host_lane0_sync;
    input [7:0] host_match_addr;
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
    input [12:0] host_pkt_addr;
    input host_pkt_we;
    input host_pkt_req;
    input [12:0] host_pkt1_start;
    input [12:0] host_pkt1_len;
    input [7:0] host_spec_locs;
    input [12:0] host_pkt0_start;
    input [12:0] host_pkt0_len;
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
    input [6:0] host_recover_loc;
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
    output [6:0] st_cur_loc;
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
    output [55:0] st_vlog_data;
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
    output [25:0] st_pkt_cnt;
    output [7:0] st_cnt;
    output [15:0] st_crc;
    output [7:0] st_spec_locs;
    output [8:0] ram_rec_addr;
    output ram_rec_re;
    output ram_rec_we;
    output [127:0] ram_rec_wdata;
    output [8:0] ram_cov_addr;
    output ram_cov_re;
    output ram_cov_we;
    output [31:0] ram_cov_wdata;

    wire [11:0] _1581;
    wire _1578;
    wire _1579;
    wire [11:0] _1580;
    wire _1582;
    wire [11:0] _1583;
    wire [11:0] _1584;
    wire [11:0] _1570;
    wire [11:0] _1419;
    wire [11:0] _1416;
    wire [12:0] _1413;
    wire [9:0] _1410;
    wire [12:0] _1411;
    wire [12:0] _1412;
    wire [2:0] _1406;
    reg [2:0] _1386;
    wire [2:0] _1;
    reg [2:0] _1407;
    wire [12:0] _1408;
    wire [12:0] _1393;
    wire [12:0] _1392;
    wire [15:0] _1387;
    wire _1391;
    wire [12:0] _1394;
    wire [12:0] _2;
    reg [12:0] _1403;
    wire _1409;
    wire [12:0] _1414;
    wire [12:0] _1400;
    wire _1415;
    wire [11:0] _1418;
    wire _1398;
    wire [15:0] _1395;
    wire _1396;
    wire _3;
    reg _1399;
    wire [11:0] _1420;
    wire [11:0] _4;
    reg [11:0] _1571;
    wire [11:0] _1423;
    reg [1:0] _1389;
    reg [15:0] _1390;
    wire [15:0] _1421;
    wire _1422;
    wire [11:0] _1425;
    wire [11:0] _5;
    reg [11:0] _1568;
    wire _1572;
    wire _1573;
    wire [11:0] _1574;
    wire [11:0] _1565;
    wire _1575;
    wire [11:0] _1576;
    wire [7:0] _1563;
    wire _1564;
    wire [11:0] _1577;
    wire [7:0] _1561;
    wire [7:0] _1560;
    wire [1:0] _1555;
    wire [1:0] _1554;
    wire _1543;
    wire _1535;
    wire _1544;
    wire _6;
    reg _1553;
    wire [1:0] _1556;
    wire [6:0] _1550;
    wire [8:0] _1557;
    wire [7:0] _1548;
    wire [8:0] _1549;
    wire [8:0] _1558;
    wire _1559;
    wire [7:0] _1562;
    wire [31:0] _1585;
    wire [31:0] _8;
    wire [31:0] _1586;
    wire _1599;
    wire _1597;
    wire _1592;
    wire _1590;
    wire _1589;
    wire _1591;
    wire _1593;
    wire f_host_cov_we;
    wire _1601;
    wire _1600;
    wire _1602;
    wire [8:0] _1605;
    wire [8:0] _12;
    reg [8:0] _1606;
    wire [8:0] _14;
    wire [8:0] _1603;
    wire [8:0] _1607;
    wire [127:0] _17;
    wire [7:0] _2357;
    wire [3:0] _2355;
    wire [3:0] _2354;
    wire _2356;
    wire [7:0] _2358;
    wire [7:0] _2352;
    wire [3:0] _2350;
    wire [3:0] _2349;
    wire _2351;
    wire [7:0] _2353;
    wire [7:0] _2347;
    wire [3:0] _2345;
    wire [3:0] _2344;
    wire _2346;
    wire [7:0] _2348;
    wire [7:0] _2342;
    wire [3:0] _2340;
    wire [3:0] _2339;
    wire _2341;
    wire [7:0] _2343;
    wire [7:0] _2337;
    wire [3:0] _2335;
    wire [3:0] _2334;
    wire _2336;
    wire [7:0] _2338;
    wire [7:0] _2332;
    wire [3:0] _2330;
    wire [3:0] _2329;
    wire _2331;
    wire [7:0] _2333;
    wire [7:0] _2327;
    wire [3:0] _2325;
    wire [3:0] _2324;
    wire _2326;
    wire [7:0] _2328;
    wire [7:0] _2322;
    wire [3:0] _2320;
    wire [3:0] _2319;
    wire _2321;
    wire [7:0] _2323;
    wire [7:0] _2317;
    wire [3:0] _2315;
    wire [3:0] _2314;
    wire _2316;
    wire [7:0] _2318;
    wire [7:0] _2312;
    wire [3:0] _2310;
    wire [3:0] _2309;
    wire _2311;
    wire [7:0] _2313;
    wire [7:0] _2307;
    wire [3:0] _2305;
    wire [3:0] _2304;
    wire _2306;
    wire [7:0] _2308;
    wire [7:0] _2302;
    wire [3:0] _2300;
    wire [3:0] _2299;
    wire _2301;
    wire [7:0] _2303;
    wire [7:0] _2297;
    wire [3:0] _2295;
    wire [3:0] _2294;
    wire _2296;
    wire [7:0] _2298;
    wire [7:0] _2292;
    wire [3:0] _2290;
    wire [3:0] _2289;
    wire _2291;
    wire [7:0] _2293;
    wire [7:0] _2287;
    wire [3:0] _2285;
    wire [3:0] _2284;
    wire _2286;
    wire [7:0] _2288;
    wire [7:0] _19;
    wire [7:0] _1625;
    wire [7:0] _20;
    reg [7:0] _1624;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _1967;
    wire [7:0] _22;
    reg [7:0] f_pkt_wd1;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _2267;
    wire [7:0] _24;
    reg [7:0] f_pkt_wd0;
    reg [7:0] _2282;
    wire [7:0] _2281;
    wire [3:0] _2279;
    wire [3:0] _2278;
    wire _2280;
    wire [7:0] _2283;
    wire [127:0] _2359;
    wire [127:0] _2360;
    wire _2361;
    wire _2415;
    wire _2426;
    wire _2362;
    wire _2427;
    wire _2442;
    wire [1:0] _2461;
    wire [1:0] _2460;
    wire [1:0] _2462;
    wire [2:0] f_beat;
    wire [1:0] _2464;
    wire [8:0] _2465;
    wire [8:0] _2458;
    wire [8:0] _29;
    wire [1:0] _2451;
    wire [8:0] _2452;
    wire [8:0] _2450;
    wire [8:0] _2453;
    wire [8:0] _2454;
    wire [8:0] _2459;
    wire [8:0] _2466;
    wire [25:0] _2470;
    wire [7:0] _2497;
    wire [7:0] _35;
    reg [7:0] _2476;
    wire [2:0] _2552;
    wire [2:0] _2553;
    wire [2:0] _2522;
    wire [2:0] _2521;
    wire [2:0] _2523;
    wire [2:0] _2524;
    wire [2:0] _2554;
    wire [2:0] _2556;
    wire [2:0] _2558;
    wire [2:0] _38;
    reg [2:0] _2520;
    wire [7:0] _2621;
    wire [2:0] _2614;
    wire [2:0] _2584;
    wire [2:0] _2585;
    wire [2:0] _2615;
    wire [2:0] _2617;
    wire [2:0] _2619;
    wire [2:0] _39;
    reg [2:0] _2581;
    wire [7:0] _2620;
    wire [15:0] _2622;
    wire [7:0] _2650;
    wire [7:0] _2651;
    wire _2647;
    wire _2648;
    wire _2639;
    wire _2636;
    wire _2637;
    wire _2633;
    wire _2630;
    wire _2631;
    wire _2632;
    wire _2634;
    wire _2638;
    wire _2640;
    wire _2629;
    wire _2641;
    wire _2642;
    wire _2649;
    wire [7:0] _2652;
    wire [7:0] _2654;
    wire [7:0] _41;
    reg [7:0] _2645;
    wire [7:0] _2690;
    wire _2686;
    wire _2687;
    wire _2678;
    wire _2675;
    wire _2676;
    wire _2672;
    wire _2669;
    wire _2670;
    wire _2671;
    wire _2673;
    wire _2677;
    wire _2679;
    wire _2628;
    wire _2667;
    wire _2668;
    wire _2680;
    wire _2681;
    wire _2688;
    wire [7:0] _2691;
    wire [7:0] _2693;
    wire [7:0] _42;
    reg [7:0] _2684;
    wire [7:0] _2760;
    wire _2756;
    wire _2757;
    wire _2750;
    wire _2751;
    wire _2758;
    wire [7:0] _2761;
    wire [7:0] _2763;
    wire [7:0] _43;
    reg [7:0] _2754;
    wire [7:0] _2775;
    wire _2771;
    wire _2772;
    wire _2773;
    wire [7:0] _2776;
    wire [7:0] _2778;
    wire [7:0] _44;
    reg [7:0] _2769;
    wire [7:0] _2791;
    wire _2787;
    wire _2788;
    wire _2789;
    wire [7:0] _2792;
    wire _46;
    wire [7:0] _2794;
    wire [7:0] _47;
    reg [7:0] _2785;
    wire [39:0] _2795;
    wire _2849;
    wire _2811;
    wire _2845;
    wire _2850;
    wire _2852;
    wire _49;
    reg _2848;
    wire [1:0] _2856;
    wire [2:0] _2917;
    wire [2:0] _2919;
    wire [2:0] _54;
    reg [2:0] _2916;
    wire _2912;
    wire [2:0] _2902;
    wire [2:0] _2898;
    wire [2:0] _2899;
    wire [2:0] _2903;
    wire [2:0] _2894;
    wire [2:0] _2893;
    wire [2:0] _2895;
    wire [2:0] _2892;
    wire [2:0] _2896;
    wire [2:0] _2904;
    wire _2887;
    wire _2883;
    wire _2884;
    wire _2885;
    wire _2886;
    wire _2888;
    wire _2889;
    wire _2878;
    wire _2879;
    wire _2880;
    wire _2870;
    wire _2871;
    wire [1:0] _57;
    wire _2868;
    wire _2869;
    wire _2872;
    wire _2881;
    wire _58;
    reg _1547;
    wire _2864;
    wire _2863;
    wire _2865;
    wire _2861;
    wire _60;
    wire _62;
    wire _2860;
    wire _2862;
    wire _2866;
    wire _2858;
    wire _2857;
    wire _2859;
    wire _2867;
    wire _2882;
    wire _2890;
    wire [2:0] _2905;
    wire _2907;
    wire _2908;
    wire _2913;
    wire _2921;
    wire _64;
    wire _2923;
    wire _65;
    reg _2911;
    wire [8:0] _67;
    reg [8:0] _1542;
    wire [8:0] _1539;
    wire _2780;
    wire _2781;
    wire _2924;
    wire _2925;
    wire _68;
    reg _1534;
    wire _70;
    wire _1531;
    wire _2779;
    wire _2782;
    wire _2932;
    wire _2934;
    wire _71;
    reg _2930;
    wire _2766;
    wire _2939;
    wire _2941;
    wire _73;
    reg _2937;
    wire _2942;
    wire f_pkt_drop1;
    wire _75;
    wire _2944;
    wire f_pkt_drop0;
    wire _76;
    wire _2951;
    wire _2949;
    wire _2748;
    wire _2741;
    wire _2749;
    wire _2665;
    wire _2661;
    wire _2666;
    wire _2946;
    wire _77;
    wire _2947;
    wire _2948;
    wire _2950;
    wire _2952;
    wire _2957;
    wire _2959;
    wire _78;
    reg _2955;
    wire _2964;
    wire _2963;
    wire _2965;
    wire _2966;
    wire _2971;
    wire _82;
    wire _2973;
    wire _2975;
    wire _83;
    reg _2969;
    wire _3004;
    wire _3006;
    wire _3002;
    wire _3008;
    wire _3009;
    wire _3010;
    wire _2977;
    wire _3011;
    wire _3013;
    wire _84;
    reg _2962;
    wire _3028;
    wire [4:0] _86;
    wire [5:0] _3021;
    wire _3022;
    wire _3023;
    wire _88;
    wire _3024;
    wire [4:0] _3016;
    wire [4:0] _3014;
    wire [4:0] _90;
    wire _3015;
    wire [4:0] _3017;
    wire [5:0] _3018;
    wire _3019;
    wire _3020;
    wire _3025;
    wire _3029;
    wire _3030;
    wire _3031;
    wire [31:0] _93;
    wire [31:0] _3034;
    wire _3032;
    wire _3033;
    wire [31:0] _3035;
    wire _3585;
    wire _3586;
    wire [55:0] _3583;
    reg [55:0] _3587;
    wire _3579;
    wire _3580;
    reg [55:0] _3581;
    wire _3573;
    wire _3574;
    reg [55:0] _3575;
    wire _3567;
    wire _3568;
    reg [55:0] _3569;
    wire _3561;
    wire _3562;
    reg [55:0] _3563;
    wire _3555;
    wire _3556;
    reg [55:0] _3557;
    wire _3549;
    wire _3550;
    reg [55:0] _3551;
    wire [2:0] _3042;
    wire [2:0] _3043;
    wire [2:0] _96;
    reg [2:0] _3040;
    wire _3543;
    wire _3544;
    wire [5:0] _3514;
    wire [2:0] _3512;
    wire [28:0] _3051;
    wire [28:0] _3050;
    wire [28:0] _3053;
    wire [28:0] _3054;
    wire [2:0] _3047;
    wire _3049;
    wire [28:0] _3055;
    wire [28:0] _97;
    reg [28:0] ts_hi_m1;
    wire [28:0] _3510;
    wire [2:0] _3073;
    wire _3069;
    wire _3070;
    wire _3067;
    wire _3071;
    wire [2:0] _3074;
    wire _3064;
    wire _3065;
    wire _3062;
    wire _3061;
    wire _3063;
    wire _3066;
    wire [2:0] _3076;
    wire _3057;
    wire [2:0] _3077;
    wire [2:0] _98;
    reg [2:0] _3060;
    wire _3501;
    wire [2:0] _3503;
    wire [2:0] _3094;
    wire _3090;
    wire _3091;
    wire _3088;
    wire _3092;
    wire [2:0] _3095;
    wire _3085;
    wire _3086;
    wire _3083;
    wire _3082;
    wire _3084;
    wire _3087;
    wire [2:0] _3097;
    wire _3078;
    wire [2:0] _3098;
    wire [2:0] _99;
    reg [2:0] _3081;
    wire _3498;
    wire [2:0] _3500;
    wire [2:0] _3504;
    wire [2:0] _3115;
    wire _3111;
    wire _3112;
    wire _3109;
    wire _3113;
    wire [2:0] _3116;
    wire _3106;
    wire _3107;
    wire _3104;
    wire _3103;
    wire _3105;
    wire _3108;
    wire [2:0] _3118;
    wire _3099;
    wire [2:0] _3119;
    wire [2:0] _100;
    reg [2:0] _3102;
    wire _3494;
    wire [2:0] _3496;
    wire [2:0] _3136;
    wire _3132;
    wire _3133;
    wire _3130;
    wire _3134;
    wire [2:0] _3137;
    wire _3127;
    wire _3128;
    wire _3125;
    wire _3124;
    wire _3126;
    wire _3129;
    wire [2:0] _3139;
    wire _3120;
    wire [2:0] _3140;
    wire [2:0] _101;
    reg [2:0] _3123;
    wire _3491;
    wire [2:0] _3493;
    wire [2:0] _3497;
    wire [2:0] _3505;
    wire [2:0] _3157;
    wire _3153;
    wire _3154;
    wire _3151;
    wire _3155;
    wire [2:0] _3158;
    wire _3148;
    wire _3149;
    wire _3146;
    wire _3145;
    wire _3147;
    wire _3150;
    wire [2:0] _3160;
    wire _3141;
    wire [2:0] _3161;
    wire [2:0] _102;
    reg [2:0] _3144;
    wire _3486;
    wire [2:0] _3488;
    wire [2:0] _3178;
    wire _3174;
    wire _3175;
    wire _3172;
    wire _3176;
    wire [2:0] _3179;
    wire _3169;
    wire _3170;
    wire _3167;
    wire _3166;
    wire _3168;
    wire _3171;
    wire [2:0] _3181;
    wire _3162;
    wire [2:0] _3182;
    wire [2:0] _103;
    reg [2:0] _3165;
    wire _3483;
    wire [2:0] _3485;
    wire [2:0] _3489;
    wire [2:0] _3199;
    wire _3195;
    wire _3196;
    wire _3193;
    wire _3197;
    wire [2:0] _3200;
    wire _3190;
    wire _3191;
    wire _3188;
    wire _3187;
    wire _3189;
    wire _3192;
    wire [2:0] _3202;
    wire _3183;
    wire [2:0] _3203;
    wire [2:0] _104;
    reg [2:0] _3186;
    wire _3479;
    wire [2:0] _3481;
    wire [2:0] _3220;
    wire _3216;
    wire _3217;
    wire _3214;
    wire _3218;
    wire [2:0] _3221;
    wire _3211;
    wire _3212;
    wire _3209;
    wire _3208;
    wire _3210;
    wire _3213;
    wire [2:0] _3223;
    wire _3204;
    wire [2:0] _3224;
    wire [2:0] _105;
    reg [2:0] _3207;
    wire _3476;
    wire [2:0] _3478;
    wire [2:0] _3482;
    wire [2:0] _3490;
    wire [2:0] _3506;
    wire _3471;
    wire _3470;
    wire _3472;
    wire _3468;
    wire _3467;
    wire _3469;
    wire _3473;
    wire _3464;
    wire _3463;
    wire _3465;
    wire _3461;
    wire _3460;
    wire _3462;
    wire _3466;
    wire _3474;
    wire [2:0] _3507;
    wire [2:0] _3242;
    wire _3238;
    wire _3239;
    wire _3236;
    wire _3240;
    wire [2:0] _3243;
    wire _3233;
    wire _3234;
    wire _3232;
    wire _3235;
    wire [2:0] _3245;
    wire _3226;
    wire [2:0] _3231;
    wire _3225;
    wire [2:0] _3246;
    wire [2:0] _106;
    reg [2:0] _3229;
    wire _3449;
    wire _3448;
    wire _3450;
    wire [2:0] _3452;
    wire [2:0] _3264;
    wire _3260;
    wire _3261;
    wire _3258;
    wire _3262;
    wire [2:0] _3265;
    wire _3255;
    wire _3256;
    wire _3254;
    wire _3257;
    wire [2:0] _3267;
    wire _3248;
    wire [2:0] _3253;
    wire _3247;
    wire [2:0] _3268;
    wire [2:0] _107;
    reg [2:0] _3251;
    wire _3444;
    wire _3443;
    wire _3445;
    wire [2:0] _3447;
    wire _3453;
    wire [2:0] _3454;
    wire [2:0] _3286;
    wire _3282;
    wire _3283;
    wire _3280;
    wire _3284;
    wire [2:0] _3287;
    wire _3277;
    wire _3278;
    wire _3276;
    wire _3279;
    wire [2:0] _3289;
    wire _3270;
    wire [2:0] _3275;
    wire _3269;
    wire [2:0] _3290;
    wire [2:0] _108;
    reg [2:0] _3273;
    wire _3437;
    wire _3436;
    wire _3438;
    wire [2:0] _3440;
    wire [2:0] _3308;
    wire _3304;
    wire _3305;
    wire _3302;
    wire _3306;
    wire [2:0] _3309;
    wire _3299;
    wire _3300;
    wire _3298;
    wire _3301;
    wire [2:0] _3311;
    wire _3292;
    wire [2:0] _3297;
    wire _3291;
    wire [2:0] _3312;
    wire [2:0] _109;
    reg [2:0] _3295;
    wire _3432;
    wire _3431;
    wire _3433;
    wire [2:0] _3435;
    wire _3441;
    wire [2:0] _3442;
    wire _3455;
    wire [2:0] _3456;
    wire [2:0] _3330;
    wire _3326;
    wire _3327;
    wire _3324;
    wire _3328;
    wire [2:0] _3331;
    wire _3321;
    wire _3322;
    wire _3320;
    wire _3323;
    wire [2:0] _3333;
    wire _3314;
    wire [2:0] _3319;
    wire _3313;
    wire [2:0] _3334;
    wire [2:0] _110;
    reg [2:0] _3317;
    wire _3423;
    wire _3422;
    wire _3424;
    wire [2:0] _3426;
    wire [2:0] _3352;
    wire _3348;
    wire _3349;
    wire _3346;
    wire _3350;
    wire [2:0] _3353;
    wire _3343;
    wire _3344;
    wire _3342;
    wire _3345;
    wire [2:0] _3355;
    wire _3336;
    wire [2:0] _3341;
    wire _3335;
    wire [2:0] _3356;
    wire [2:0] _111;
    reg [2:0] _3339;
    wire _3418;
    wire _3417;
    wire _3419;
    wire [2:0] _3421;
    wire _3427;
    wire [2:0] _3428;
    wire [2:0] _3374;
    wire _3370;
    wire _3371;
    wire _3368;
    wire _3372;
    wire [2:0] _3375;
    wire _3365;
    wire _3366;
    wire _3364;
    wire _3367;
    wire [2:0] _3377;
    wire _3358;
    wire [2:0] _3363;
    wire _3357;
    wire [2:0] _3378;
    wire [2:0] _112;
    reg [2:0] _3361;
    wire _3411;
    wire _3410;
    wire _3412;
    wire [2:0] _3414;
    wire [2:0] _3396;
    wire _3392;
    wire _3393;
    wire _3390;
    wire _3394;
    wire [2:0] _3397;
    wire _3387;
    wire _3388;
    wire _3386;
    wire _3389;
    wire [2:0] _3399;
    wire _3380;
    wire [2:0] _3385;
    wire _3379;
    wire [2:0] _3400;
    wire [2:0] _113;
    reg [2:0] _3383;
    wire _3406;
    wire _3405;
    wire _3407;
    wire [2:0] _3409;
    wire _3415;
    wire [2:0] _3416;
    wire _3429;
    wire [2:0] _3430;
    wire _3457;
    wire [2:0] _3458;
    wire [2:0] _3459;
    wire [2:0] _3508;
    wire [2:0] _3403;
    wire _3509;
    wire [28:0] _3511;
    wire [31:0] _3513;
    wire _3402;
    wire [55:0] _3518;
    reg [55:0] _3521;
    wire [55:0] _114;
    reg [55:0] _3545;
    wire [2:0] _3538;
    wire [3:0] _3528;
    wire [3:0] _3526;
    wire [3:0] _3529;
    wire _2765;
    wire _3036;
    wire _3037;
    wire _3524;
    wire [3:0] _3530;
    reg [3:0] _3533;
    wire [3:0] _115;
    wire _3027;
    wire _3522;
    wire _117;
    wire _3523;
    wire [2:0] _3539;
    wire [2:0] _118;
    reg [2:0] _3536;
    reg [55:0] _3588;
    wire [4:0] _3800;
    wire _3801;
    wire _3802;
    reg [7:0] _3803;
    wire [4:0] _3794;
    wire _3795;
    wire _3796;
    reg [7:0] _3797;
    wire [4:0] _3788;
    wire _3789;
    wire _3790;
    reg [7:0] _3791;
    wire [4:0] _3782;
    wire _3783;
    wire _3784;
    reg [7:0] _3785;
    wire [4:0] _3776;
    wire _3777;
    wire _3778;
    reg [7:0] _3779;
    wire [4:0] _3770;
    wire _3771;
    wire _3772;
    reg [7:0] _3773;
    wire [4:0] _3764;
    wire _3765;
    wire _3766;
    reg [7:0] _3767;
    wire [4:0] _3758;
    wire _3759;
    wire _3760;
    reg [7:0] _3761;
    wire [4:0] _3752;
    wire _3753;
    wire _3754;
    reg [7:0] _3755;
    wire [4:0] _3746;
    wire _3747;
    wire _3748;
    reg [7:0] _3749;
    wire [4:0] _3740;
    wire _3741;
    wire _3742;
    reg [7:0] _3743;
    wire [4:0] _3734;
    wire _3735;
    wire _3736;
    reg [7:0] _3737;
    wire [4:0] _3728;
    wire _3729;
    wire _3730;
    reg [7:0] _3731;
    wire [4:0] _3722;
    wire _3723;
    wire _3724;
    reg [7:0] _3725;
    wire [4:0] _3716;
    wire _3717;
    wire _3718;
    reg [7:0] _3719;
    wire [4:0] _3710;
    wire _3711;
    wire _3712;
    reg [7:0] _3713;
    wire [4:0] _3704;
    wire _3705;
    wire _3706;
    reg [7:0] _3707;
    wire [4:0] _3698;
    wire _3699;
    wire _3700;
    reg [7:0] _3701;
    wire [4:0] _3692;
    wire _3693;
    wire _3694;
    reg [7:0] _3695;
    wire [4:0] _3686;
    wire _3687;
    wire _3688;
    reg [7:0] _3689;
    wire [4:0] _3680;
    wire _3681;
    wire _3682;
    reg [7:0] _3683;
    wire [4:0] _3674;
    wire _3675;
    wire _3676;
    reg [7:0] _3677;
    wire [4:0] _3668;
    wire _3669;
    wire _3670;
    reg [7:0] _3671;
    wire [4:0] _3662;
    wire _3663;
    wire _3664;
    reg [7:0] _3665;
    wire [4:0] _3656;
    wire _3657;
    wire _3658;
    reg [7:0] _3659;
    wire [4:0] _3650;
    wire _3651;
    wire _3652;
    reg [7:0] _3653;
    wire [4:0] _3644;
    wire _3645;
    wire _3646;
    reg [7:0] _3647;
    wire [4:0] _3638;
    wire _3639;
    wire _3640;
    reg [7:0] _3641;
    wire [4:0] _3632;
    wire _3633;
    wire _3634;
    reg [7:0] _3635;
    wire [4:0] _3626;
    wire _3627;
    wire _3628;
    reg [7:0] _3629;
    wire _3621;
    wire _3622;
    reg [7:0] _3623;
    wire [4:0] _3601;
    wire [4:0] _3602;
    wire [4:0] _3596;
    wire [4:0] _3597;
    wire [4:0] _3603;
    reg [4:0] _3606;
    wire [4:0] _121;
    wire _3615;
    wire _3616;
    reg [7:0] _3617;
    wire [4:0] _3610;
    wire [4:0] _3611;
    wire [4:0] _122;
    reg [4:0] _3600;
    reg [7:0] _3804;
    wire [31:0] _3805;
    wire [31:0] _3806;
    wire [31:0] _126;
    reg [31:0] ts_reg;
    wire [1:0] _3808;
    wire [1:0] _3515;
    wire [1:0] _3517;
    reg [1:0] _3809;
    reg _3812;
    reg [1:0] _3815;
    reg _3818;
    wire _3819;
    wire _3820;
    wire _3821;
    wire [7:0] _3972;
    wire [7:0] _3973;
    wire [7:0] _3846;
    wire [7:0] _3845;
    wire [7:0] _3847;
    wire [7:0] _3843;
    wire [7:0] _3842;
    wire [7:0] _3841;
    wire [7:0] _3840;
    reg [7:0] _3844;
    wire [7:0] _3848;
    wire [7:0] _3849;
    wire [7:0] _3838;
    wire [7:0] _3839;
    wire [7:0] _3850;
    wire [7:0] _3890;
    wire [7:0] _3891;
    wire [7:0] _3893;
    wire [7:0] _3895;
    wire [7:0] _136;
    reg [7:0] f_poe;
    wire [7:0] _3974;
    wire [7:0] _139;
    wire [7:0] _6384;
    wire _3969;
    wire _3968;
    wire _3966;
    wire _3967;
    wire _3965;
    wire _3964;
    wire _3963;
    wire [2:0] _3962;
    reg _3970;
    wire _3960;
    wire _3959;
    wire _3957;
    wire _3958;
    wire _3956;
    wire _3955;
    wire _3954;
    wire [2:0] _3953;
    reg _3961;
    wire _3951;
    wire _3950;
    wire _3948;
    wire _3949;
    wire _3947;
    wire _3946;
    wire _3945;
    wire [2:0] _3944;
    reg _3952;
    wire _3942;
    wire _3941;
    wire _3939;
    wire _3940;
    wire _3938;
    wire _3937;
    wire _3936;
    wire [2:0] _3935;
    reg _3943;
    wire _3933;
    wire _3932;
    wire _3930;
    wire _3931;
    wire _3929;
    wire _3928;
    wire _3927;
    wire [2:0] _3926;
    reg _3934;
    wire _3924;
    wire _3923;
    wire _3921;
    wire _3922;
    wire _3920;
    wire _3919;
    wire _3918;
    wire [2:0] _3917;
    reg _3925;
    wire _3915;
    wire _3914;
    wire _3912;
    wire _3913;
    wire _3911;
    wire _3910;
    wire _3909;
    wire [2:0] _3908;
    reg _3916;
    wire _3906;
    wire _3905;
    wire _3903;
    wire _3904;
    wire _3902;
    wire _3901;
    wire [3:0] _6375;
    wire [7:0] _6377;
    wire [5:0] _6371;
    wire [7:0] _6373;
    wire [6:0] _6367;
    wire [7:0] _6369;
    wire _6366;
    wire [7:0] _6370;
    wire _6365;
    wire [7:0] _6374;
    wire _6364;
    wire [7:0] _6378;
    wire [7:0] _6379;
    wire [3:0] _3885;
    wire [7:0] _3887;
    wire [5:0] _3881;
    wire [7:0] _3883;
    wire [6:0] _3877;
    wire [7:0] _3879;
    wire [7:0] _3874;
    wire [7:0] _3873;
    reg [7:0] _3876;
    wire _3866;
    wire [7:0] _3880;
    wire _3865;
    wire [7:0] _3884;
    wire _3864;
    wire [7:0] _3888;
    wire _3851;
    wire f_a_tx_en;
    wire [7:0] _3889;
    wire [7:0] _6362;
    wire [7:0] _6357;
    wire [7:0] _6356;
    wire [7:0] _6358;
    wire [7:0] _6354;
    wire [7:0] _6353;
    wire [7:0] _6352;
    wire [7:0] _6351;
    reg [7:0] _6355;
    wire [7:0] _6359;
    wire [7:0] _6360;
    wire [7:0] _3835;
    wire [7:0] _3834;
    wire [7:0] _3836;
    wire [7:0] _3832;
    wire [7:0] _3831;
    wire [7:0] _3830;
    wire [7:0] _3829;
    reg [7:0] _3833;
    wire [7:0] f_a_mask;
    wire [7:0] _6349;
    wire [7:0] _6350;
    wire [7:0] _6361;
    wire [7:0] _6363;
    wire [7:0] _6380;
    wire _3823;
    wire f_drive;
    wire _3825;
    wire [7:0] _6381;
    wire [7:0] _2875;
    wire _2876;
    wire [7:0] _2873;
    wire _2874;
    wire _2877;
    wire [31:0] _141;
    wire [31:0] _6342;
    wire [31:0] _4086;
    wire [30:0] _4084;
    wire [31:0] _4085;
    wire [31:0] _4087;
    wire [30:0] _4081;
    wire [31:0] _4082;
    wire [30:0] _4074;
    wire [31:0] _4075;
    wire [31:0] _4077;
    wire [30:0] _4071;
    wire [31:0] _4072;
    wire [30:0] _4064;
    wire [31:0] _4065;
    wire [31:0] _4067;
    wire [30:0] _4061;
    wire [31:0] _4062;
    wire [30:0] _4054;
    wire [31:0] _4055;
    wire [31:0] _4057;
    wire [30:0] _4051;
    wire [31:0] _4052;
    wire [30:0] _4044;
    wire [31:0] _4045;
    wire [31:0] _4047;
    wire [30:0] _4041;
    wire [31:0] _4042;
    wire [30:0] _4034;
    wire [31:0] _4035;
    wire [31:0] _4037;
    wire [30:0] _4031;
    wire [31:0] _4032;
    wire [30:0] _4024;
    wire [31:0] _4025;
    wire [31:0] _4027;
    wire [30:0] _4021;
    wire [31:0] _4022;
    wire [30:0] _4014;
    wire [31:0] _4015;
    wire [31:0] _4017;
    wire [30:0] _4011;
    wire [31:0] _4012;
    wire [7:0] _4005;
    wire [7:0] _4004;
    wire [7:0] _4003;
    wire [7:0] _4002;
    wire [7:0] _4001;
    wire [7:0] _4000;
    wire [7:0] _3999;
    wire [7:0] _3998;
    wire [7:0] _3997;
    wire [7:0] _3996;
    wire [7:0] _3995;
    wire [7:0] _3994;
    wire [7:0] _3993;
    wire [7:0] _3992;
    wire [7:0] _3991;
    wire [7:0] _3990;
    wire [13:0] _3987;
    wire [13:0] _3988;
    wire [3:0] _3989;
    reg [7:0] _4006;
    wire [23:0] _3986;
    wire [31:0] _4007;
    wire [13:0] _3983;
    wire _3984;
    wire _3985;
    wire [31:0] _4089;
    wire [31:0] _3982;
    wire [31:0] _4090;
    wire [31:0] _142;
    reg [31:0] _3980;
    wire [31:0] _4008;
    wire _4009;
    wire [31:0] _4018;
    wire _4019;
    wire [31:0] _4028;
    wire _4029;
    wire [31:0] _4038;
    wire _4039;
    wire [31:0] _4048;
    wire _4049;
    wire [31:0] _4058;
    wire _4059;
    wire [31:0] _4068;
    wire _4069;
    wire [31:0] _4078;
    wire _4079;
    wire [31:0] _4088;
    wire [31:0] _6343;
    wire f_sw_match;
    wire _6345;
    wire _6347;
    wire _6336;
    wire _6337;
    wire _6339;
    wire _6341;
    wire [13:0] _4094;
    wire [13:0] _4092;
    wire [13:0] _4095;
    wire [13:0] _143;
    reg [13:0] f_sw_cnt;
    wire f_sw_last;
    wire _6332;
    wire _145;
    wire _6326;
    wire _6327;
    wire _6328;
    wire _6329;
    wire _6334;
    wire _3976;
    wire [1:0] _6318;
    wire [1:0] _6314;
    wire [1:0] _3003;
    wire _6305;
    wire [1:0] _6307;
    wire _6304;
    wire [1:0] _6309;
    wire _6303;
    wire [1:0] _6311;
    wire [1:0] _6312;
    wire [7:0] _1525;
    wire _1527;
    wire _1518;
    wire [15:0] _1513;
    wire _1514;
    wire _1515;
    wire _1512;
    wire _1516;
    wire _1519;
    wire [3:0] _1509;
    wire _1511;
    wire _1520;
    wire _1507;
    wire _1503;
    wire _1504;
    wire _1501;
    wire _1505;
    wire _1508;
    wire _1499;
    wire [15:0] _1494;
    wire _1495;
    wire _1492;
    wire _1496;
    wire _1490;
    wire _1497;
    wire _1500;
    wire [1:0] _1489;
    reg _1521;
    wire _1488;
    wire _1522;
    wire [15:0] _1473;
    wire _1475;
    wire [16:0] _1468;
    wire [15:0] _1464;
    wire [16:0] _1465;
    wire [16:0] _1466;
    reg [16:0] _1469;
    wire _1470;
    wire _1471;
    wire [15:0] _1460;
    wire _1462;
    wire [16:0] _1453;
    wire [15:0] _1450;
    wire [16:0] _1451;
    wire [16:0] _1454;
    reg [16:0] _1457;
    wire [16:0] _1449;
    wire _1458;
    wire _1459;
    wire _1463;
    wire _1472;
    wire [1:0] _1388;
    reg [15:0] _1446;
    wire _1448;
    wire _1476;
    wire [7:0] _1440;
    wire _1442;
    wire _1443;
    wire _1439;
    wire _1444;
    wire [7:0] _1433;
    wire [7:0] _1431;
    wire [7:0] _1432;
    wire [7:0] _1434;
    wire _1436;
    wire [6:0] _1428;
    wire _1429;
    wire _1430;
    wire _1437;
    wire _1445;
    wire _1477;
    wire _1487;
    wire _1523;
    wire _1524;
    wire _1528;
    wire f_fire3;
    wire [7:0] _992;
    wire _994;
    wire _980;
    wire _976;
    wire _977;
    wire _974;
    wire _978;
    wire _981;
    wire [3:0] _971;
    wire _973;
    wire _982;
    wire _966;
    wire _962;
    wire _963;
    wire _960;
    wire _964;
    wire _967;
    wire _958;
    wire [15:0] _953;
    wire _954;
    wire _948;
    wire _955;
    wire _946;
    wire _956;
    wire _959;
    wire [1:0] _945;
    reg _983;
    wire _944;
    wire _984;
    wire [15:0] _850;
    wire _852;
    wire [15:0] _841;
    wire [16:0] _842;
    wire [16:0] _843;
    reg [16:0] _846;
    wire _847;
    wire _848;
    wire [15:0] _837;
    wire _839;
    wire [16:0] _830;
    wire [15:0] _590;
    wire [16:0] _591;
    wire [16:0] _831;
    reg [16:0] _834;
    wire [16:0] _543;
    wire _835;
    wire _836;
    wire _840;
    wire _849;
    wire [1:0] _529;
    reg [15:0] _539;
    wire _541;
    wire _853;
    wire [7:0] _523;
    wire _525;
    wire _526;
    wire _509;
    wire _527;
    wire [7:0] _502;
    wire [7:0] _500;
    wire [7:0] _501;
    wire [7:0] _503;
    wire _505;
    wire [127:0] _476;
    wire _6293;
    wire [127:0] _6294;
    wire [2:0] _6285;
    wire [2:0] _6287;
    wire [2:0] _6281;
    wire _6276;
    wire [2:0] _6278;
    wire [7:0] _2994;
    wire _2996;
    wire _2997;
    wire _2992;
    wire _2993;
    wire f_unexp_now;
    wire _4099;
    wire _4100;
    wire _4102;
    wire _4103;
    wire _4098;
    wire _4096;
    wire _4104;
    wire _146;
    reg _2989;
    wire _2990;
    wire [15:0] _6270;
    wire [15:0] _6266;
    wire [15:0] _6267;
    wire _6263;
    wire _6264;
    wire _6265;
    wire [15:0] _6268;
    wire _6260;
    wire _2705;
    wire _2706;
    wire _2703;
    wire _2707;
    wire _1924;
    wire [6:0] _4161;
    wire [6:0] _147;
    reg [6:0] f_pf_loc;
    wire [6:0] _4153;
    wire [6:0] _4152;
    wire [6:0] _4154;
    wire _4150;
    wire _4149;
    wire _4151;
    wire [6:0] _4155;
    wire [6:0] _4146;
    wire [6:0] _4145;
    wire [6:0] _4147;
    wire _4143;
    wire _4142;
    wire _4144;
    wire [6:0] _4148;
    wire _1481;
    wire _1480;
    wire _1482;
    wire _1483;
    wire _1484;
    wire [3:0] _1478;
    reg _1485;
    wire _1486;
    wire _4140;
    wire _4138;
    wire _4136;
    wire _858;
    wire _857;
    wire _859;
    wire _863;
    wire _864;
    wire [3:0] _855;
    reg _936;
    wire _937;
    wire _4135;
    wire _4137;
    wire _4139;
    wire _4141;
    wire [6:0] _4156;
    wire _4157;
    wire _4158;
    wire _4134;
    wire _4159;
    wire _4129;
    wire _4130;
    wire _4127;
    wire _4128;
    wire _4131;
    wire _4122;
    wire _4123;
    wire _4120;
    wire _4121;
    wire _4124;
    wire _4115;
    wire _4116;
    wire _4113;
    wire _4114;
    wire _4117;
    wire [6:0] _149;
    wire [7:0] _1331;
    wire _1333;
    wire _1324;
    wire _1320;
    wire _1321;
    wire _1318;
    wire _1322;
    wire _1325;
    wire [3:0] _1315;
    wire _1317;
    wire _1326;
    wire _1313;
    wire _1309;
    wire _1310;
    wire _1307;
    wire _1311;
    wire _1314;
    wire _1305;
    wire [15:0] _1300;
    wire _1301;
    wire _1295;
    wire _1302;
    wire _1293;
    wire _1303;
    wire _1306;
    wire [1:0] _1292;
    reg _1327;
    wire _1291;
    wire _1328;
    wire _1284;
    wire _1283;
    wire _1285;
    wire _1286;
    wire _1287;
    wire [3:0] _1281;
    reg _1288;
    wire _1289;
    wire [15:0] _1276;
    wire _1278;
    wire [15:0] _1267;
    wire [16:0] _1268;
    wire [16:0] _1269;
    reg [16:0] _1272;
    wire _1273;
    wire _1274;
    wire [15:0] _1263;
    wire _1265;
    wire [16:0] _1256;
    wire [15:0] _1214;
    wire [16:0] _1215;
    wire [16:0] _1257;
    reg [16:0] _1260;
    wire [16:0] _1212;
    wire _1261;
    wire _1262;
    wire _1266;
    wire _1275;
    wire [1:0] _1208;
    reg [15:0] _1209;
    wire _1211;
    wire _1279;
    wire [7:0] _1202;
    wire _1204;
    wire _1205;
    wire _1201;
    wire _1206;
    wire [7:0] _1195;
    wire [7:0] _1193;
    wire [7:0] _1194;
    wire [7:0] _1196;
    wire _1198;
    wire _1191;
    wire _1192;
    wire _1199;
    wire _1207;
    wire _1280;
    wire _1290;
    wire _1329;
    wire _1330;
    wire _1334;
    wire f_fire2;
    wire [1:0] _1338;
    wire _1041;
    wire [6:0] _1024;
    wire [6:0] _1025;
    wire _1027;
    wire f_valid3;
    wire [7:0] _1031;
    wire [6:0] _1014;
    wire [6:0] _1015;
    wire _1017;
    wire f_valid2;
    wire [7:0] _1021;
    wire _1007;
    wire f_valid1;
    wire [7:0] _1011;
    wire _998;
    wire f_valid0;
    wire [7:0] _1001;
    wire [7:0] _1002;
    wire [7:0] _1012;
    wire [7:0] _1022;
    wire [7:0] f_relevant;
    wire [7:0] _1033;
    wire _1035;
    wire _1036;
    wire f_amb_now;
    wire _1038;
    wire _1042;
    wire [7:0] _990;
    wire [7:0] _4166;
    wire [7:0] _4167;
    wire _4163;
    wire [7:0] _4165;
    wire _4162;
    wire [7:0] _4168;
    wire [7:0] _4170;
    wire [7:0] _150;
    reg [7:0] _989;
    wire [7:0] f_multi_eff;
    wire [7:0] _1185;
    wire _1187;
    wire _1178;
    wire _1174;
    wire _1175;
    wire _1172;
    wire _1176;
    wire _1179;
    wire [15:0] _969;
    wire _4175;
    wire _4174;
    wire _4176;
    wire _4173;
    wire _4177;
    wire _4172;
    wire _4178;
    wire [14:0] _4171;
    wire [15:0] _4179;
    wire [15:0] _151;
    reg [15:0] _970;
    wire [3:0] _1169;
    wire _1171;
    wire _1180;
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
    reg _1181;
    wire [1:0] _153;
    wire [1:0] _4180;
    wire [1:0] _154;
    reg [1:0] _941;
    wire _943;
    wire _1145;
    wire _1182;
    wire _4184;
    wire _4182;
    wire _4185;
    wire _4187;
    wire _4189;
    wire _155;
    reg _935;
    wire [7:0] _4687;
    wire _4688;
    wire [7:0] _4653;
    wire [7:0] _4654;
    wire [15:0] _4655;
    wire [15:0] _4649;
    wire [14:0] _4647;
    wire [15:0] _4648;
    wire [15:0] _4650;
    wire [14:0] _4644;
    wire [15:0] _4645;
    wire [14:0] _4637;
    wire [15:0] _4638;
    wire [15:0] _4640;
    wire [14:0] _4634;
    wire [15:0] _4635;
    wire [14:0] _4627;
    wire [15:0] _4628;
    wire [15:0] _4630;
    wire [14:0] _4624;
    wire [15:0] _4625;
    wire [14:0] _4617;
    wire [15:0] _4618;
    wire [15:0] _4620;
    wire [14:0] _4614;
    wire [15:0] _4615;
    wire [14:0] _4607;
    wire [15:0] _4608;
    wire [15:0] _4610;
    wire [14:0] _4604;
    wire [15:0] _4605;
    wire [14:0] _4597;
    wire [15:0] _4598;
    wire [15:0] _4600;
    wire [14:0] _4594;
    wire [15:0] _4595;
    wire [14:0] _4587;
    wire [15:0] _4588;
    wire [15:0] _4590;
    wire [14:0] _4584;
    wire [15:0] _4585;
    wire [14:0] _4577;
    wire [15:0] _4578;
    wire [15:0] _4580;
    wire [14:0] _4574;
    wire [15:0] _4575;
    wire [15:0] _4570;
    wire [15:0] _4571;
    wire _4572;
    wire [15:0] _4581;
    wire _4582;
    wire [15:0] _4591;
    wire _4592;
    wire [15:0] _4601;
    wire _4602;
    wire [15:0] _4611;
    wire _4612;
    wire [15:0] _4621;
    wire _4622;
    wire [15:0] _4631;
    wire _4632;
    wire [15:0] _4641;
    wire _4642;
    wire [15:0] _4651;
    wire [7:0] _4565;
    wire [6:0] _4562;
    wire [7:0] _4564;
    wire [7:0] _4566;
    wire [6:0] _4559;
    wire [7:0] _4561;
    wire [6:0] _4552;
    wire [7:0] _4554;
    wire [7:0] _4556;
    wire [6:0] _4549;
    wire [7:0] _4551;
    wire [6:0] _4542;
    wire [7:0] _4544;
    wire [7:0] _4546;
    wire [6:0] _4539;
    wire [7:0] _4541;
    wire [6:0] _4532;
    wire [7:0] _4534;
    wire [7:0] _4536;
    wire [6:0] _4529;
    wire [7:0] _4531;
    wire [6:0] _4522;
    wire [7:0] _4524;
    wire [7:0] _4526;
    wire [6:0] _4519;
    wire [7:0] _4521;
    wire [6:0] _4512;
    wire [7:0] _4514;
    wire [7:0] _4516;
    wire [6:0] _4509;
    wire [7:0] _4511;
    wire [6:0] _4502;
    wire [7:0] _4504;
    wire [7:0] _4506;
    wire [6:0] _4499;
    wire [7:0] _4501;
    wire [6:0] _4492;
    wire [7:0] _4494;
    wire [7:0] _4496;
    wire [6:0] _4489;
    wire [7:0] _4491;
    reg [7:0] _4485;
    wire _4211;
    wire [7:0] _4486;
    wire [7:0] _4210;
    wire [7:0] _4487;
    wire _4488;
    wire [7:0] _4497;
    wire _4498;
    wire [7:0] _4507;
    wire _4508;
    wire [7:0] _4517;
    wire _4518;
    wire [7:0] _4527;
    wire _4528;
    wire [7:0] _4537;
    wire _4538;
    wire [7:0] _4547;
    wire _4548;
    wire [7:0] _4557;
    wire _4558;
    wire [7:0] _4567;
    wire [15:0] _4568;
    wire _4204;
    wire [15:0] _4207;
    wire _4659;
    wire [15:0] _4661;
    wire [15:0] _4657;
    wire [15:0] _4662;
    wire [15:0] _156;
    reg [15:0] _2469;
    wire _4678;
    wire _4674;
    wire _4672;
    wire _4673;
    wire _4675;
    wire _4670;
    wire _4676;
    wire _4680;
    wire _4682;
    wire _157;
    reg _4202;
    wire [15:0] _4208;
    reg [15:0] _4656;
    wire _4686;
    wire _4684;
    wire _4689;
    wire _4195;
    reg _4198;
    wire _4194;
    wire _4199;
    wire _4690;
    wire [1:0] _4190;
    wire _4192;
    wire _4193;
    wire _4692;
    wire _158;
    reg _931;
    wire [15:0] _4699;
    wire [15:0] _4700;
    wire _4702;
    wire _4693;
    wire _4703;
    wire _4705;
    wire _4706;
    wire _4707;
    wire _4708;
    wire _4710;
    wire _4712;
    wire _159;
    reg _928;
    wire [2:0] _161;
    wire [1:0] _922;
    wire _924;
    wire _925;
    wire _932;
    wire [15:0] _163;
    wire [15:0] _165;
    wire [15:0] _4750;
    wire [15:0] _4751;
    wire [15:0] _4752;
    wire _4754;
    wire _4725;
    wire _4726;
    wire _4728;
    wire _4729;
    wire _4730;
    wire _4731;
    wire _4733;
    wire _166;
    reg g_crc_bad;
    wire _4727;
    wire _4744;
    wire [5:0] _4742;
    wire _4743;
    wire _4745;
    wire _4746;
    wire _4747;
    wire _4748;
    wire _4749;
    wire _4737;
    wire _4735;
    wire _4734;
    wire _4736;
    wire _4738;
    wire _167;
    reg g_resid_chk;
    wire _4755;
    wire _4757;
    wire _4759;
    wire _168;
    reg _921;
    wire _4763;
    wire _4761;
    wire _4764;
    wire _4766;
    wire _4768;
    wire _169;
    reg _913;
    wire [15:0] _4775;
    wire [15:0] _4776;
    wire _4778;
    wire _4769;
    wire _4779;
    wire _4781;
    wire _4782;
    wire _4783;
    wire _4784;
    wire _4786;
    wire _4788;
    wire _170;
    reg _910;
    wire [15:0] _172;
    wire [15:0] _174;
    wire [15:0] _4826;
    wire [15:0] _4827;
    wire [15:0] _4828;
    wire _4830;
    wire _4801;
    wire _4802;
    wire _4804;
    wire _4805;
    wire _4806;
    wire _4807;
    wire _4809;
    wire _175;
    reg g_crc_bad_0;
    wire _4803;
    wire _4820;
    wire _4819;
    wire _4821;
    wire _4822;
    wire _4823;
    wire _4824;
    wire _4825;
    wire _4813;
    wire _4811;
    wire _4810;
    wire _4812;
    wire _4814;
    wire _176;
    reg g_resid_chk_0;
    wire _4831;
    wire _4833;
    wire _4835;
    wire _177;
    reg _907;
    wire [7:0] _179;
    wire [6:0] _898;
    wire [6:0] _897;
    wire _899;
    wire _895;
    wire _893;
    wire _891;
    wire _889;
    wire _887;
    wire _885;
    wire _883;
    wire _882;
    wire _884;
    wire _886;
    wire _888;
    wire _890;
    wire _892;
    wire _894;
    wire f_flag6;
    wire [5:0] _880;
    wire [5:0] _4890;
    wire [5:0] _4873;
    wire [5:0] _4871;
    wire [5:0] _4874;
    wire [5:0] _4867;
    wire [5:0] _4868;
    wire _4863;
    wire _4857;
    wire _4858;
    wire _4846;
    wire _4845;
    wire _4847;
    wire _4840;
    wire _4841;
    wire _4848;
    wire _4837;
    wire _4836;
    wire _4838;
    wire _4839;
    wire _4850;
    wire _180;
    reg _4844;
    wire _4859;
    wire _4856;
    wire _4860;
    wire _4853;
    wire _4854;
    wire _4665;
    wire _4663;
    wire _4664;
    wire _4666;
    reg _4669;
    wire _4851;
    wire _4852;
    wire _4855;
    wire _4861;
    wire _181;
    wire _4864;
    wire _4862;
    wire _4865;
    wire [5:0] _4876;
    reg [5:0] _4879;
    wire [5:0] f_rx_rc;
    wire _3590;
    wire _3607;
    wire _184;
    wire _3608;
    wire _3593;
    wire _3591;
    wire _4886;
    wire _4882;
    wire _4880;
    wire _4881;
    wire _4883;
    wire _4887;
    wire f_rx_push;
    wire _3592;
    wire _3594;
    wire _4869;
    wire [5:0] _4875;
    wire [5:0] _4888;
    reg [5:0] _4891;
    wire [5:0] f_rx_used;
    wire _881;
    wire _877;
    wire [6:0] _4911;
    wire [7:0] _4912;
    wire [3:0] _4907;
    wire [7:0] _4908;
    wire [5:0] _4904;
    wire [7:0] _4905;
    wire [6:0] _4901;
    wire [7:0] _4902;
    wire [1:0] _3870;
    wire _3868;
    wire [1:0] _3871;
    reg [7:0] _4910;
    wire [7:0] _4913;
    wire _4899;
    wire _4898;
    wire _4897;
    wire _4896;
    wire _4895;
    wire _4894;
    wire _4893;
    wire _4892;
    wire [7:0] _4900;
    wire [7:0] _4482;
    reg [7:0] _4914;
    wire [7:0] _4915;
    wire [7:0] _187;
    reg [7:0] f_tx_sr;
    wire _873;
    wire [7:0] _189;
    wire [7:0] _4928;
    wire [7:0] _191;
    wire _193;
    wire [7:0] _4929;
    wire [7:0] _4926;
    wire [1:0] _4922;
    wire [1:0] _4921;
    wire [1:0] _4923;
    wire [1:0] _4919;
    wire [1:0] _4918;
    wire [1:0] _4917;
    wire [1:0] _4916;
    reg [1:0] _4920;
    wire [1:0] _4924;
    reg [7:0] _4930;
    wire [7:0] _4931;
    wire [7:0] _194;
    reg [7:0] _867;
    wire _869;
    wire f_tx_head_mark;
    wire _4938;
    wire _4940;
    wire _4935;
    wire _4933;
    wire _4936;
    wire _4937;
    wire _4941;
    wire _195;
    reg f_tx_last;
    wire _1138;
    wire _1137;
    wire _1139;
    wire _1140;
    wire _1141;
    wire [3:0] _1135;
    reg _1142;
    wire _1143;
    wire [15:0] _1130;
    wire _1132;
    wire [15:0] _1121;
    wire [16:0] _1122;
    wire [16:0] _1123;
    reg [16:0] _1126;
    wire _1127;
    wire _1128;
    wire [15:0] _1117;
    wire _1119;
    wire [16:0] _1110;
    wire [15:0] _1068;
    wire [16:0] _1069;
    wire [16:0] _1111;
    reg [16:0] _1114;
    wire [16:0] _1066;
    wire _1115;
    wire _1116;
    wire _1120;
    wire _1129;
    wire [15:0] _4964;
    wire [15:0] _4958;
    wire _4954;
    wire _4955;
    wire _4956;
    wire [15:0] _4959;
    wire _4951;
    wire _4952;
    wire [15:0] _4965;
    wire [15:0] _4967;
    wire [15:0] _196;
    reg [15:0] _538;
    wire _1374;
    wire [2:0] _1376;
    wire _1371;
    wire [2:0] _1373;
    wire _1377;
    wire [2:0] _1378;
    wire _1366;
    wire [2:0] _1368;
    wire _1363;
    wire [2:0] _1365;
    wire _1369;
    wire [2:0] _1370;
    wire _1379;
    wire [2:0] _1380;
    wire _1356;
    wire [2:0] _1358;
    wire _1353;
    wire [2:0] _1355;
    wire _1359;
    wire [2:0] _1360;
    wire _1348;
    wire [2:0] _1350;
    wire [111:0] _1343;
    wire [7:0] _1344;
    wire _1345;
    wire [2:0] _1347;
    wire _1351;
    wire [2:0] _1352;
    wire _1361;
    wire [2:0] _1362;
    wire _1381;
    wire [2:0] _1382;
    reg [2:0] f_adjage3;
    wire _1247;
    wire [2:0] _1249;
    wire _1244;
    wire [2:0] _1246;
    wire _1250;
    wire [2:0] _1251;
    wire _1239;
    wire [2:0] _1241;
    wire _1236;
    wire [2:0] _1238;
    wire _1242;
    wire [2:0] _1243;
    wire _1252;
    wire [2:0] _1253;
    wire _1229;
    wire [2:0] _1231;
    wire _1226;
    wire [2:0] _1228;
    wire _1232;
    wire [2:0] _1233;
    wire _1221;
    wire [2:0] _1223;
    wire [111:0] _1213;
    wire [7:0] _1217;
    wire _1218;
    wire [2:0] _1220;
    wire _1224;
    wire [2:0] _1225;
    wire _1234;
    wire [2:0] _1235;
    wire _1254;
    wire [2:0] _1255;
    reg [2:0] f_adjage2;
    wire _1101;
    wire [2:0] _1103;
    wire _1098;
    wire [2:0] _1100;
    wire _1104;
    wire [2:0] _1105;
    wire _1093;
    wire [2:0] _1095;
    wire _1090;
    wire [2:0] _1092;
    wire _1096;
    wire [2:0] _1097;
    wire _1106;
    wire [2:0] _1107;
    wire _1083;
    wire [2:0] _1085;
    wire _1080;
    wire [2:0] _1082;
    wire _1086;
    wire [2:0] _1087;
    wire _1075;
    wire [2:0] _1077;
    wire [111:0] _1067;
    wire [7:0] _1071;
    wire _1072;
    wire [2:0] _1074;
    wire _1078;
    wire [2:0] _1079;
    wire _1088;
    wire [2:0] _1089;
    wire _1108;
    wire [2:0] _1109;
    reg [2:0] f_adjage1;
    wire [2:0] _820;
    wire [2:0] _817;
    wire _4969;
    wire [2:0] _4971;
    wire _4968;
    wire [2:0] _4972;
    wire [2:0] _197;
    reg [2:0] f_tage0;
    wire _812;
    wire _813;
    wire _807;
    wire _814;
    wire _815;
    wire [2:0] _818;
    wire _804;
    wire _805;
    wire _803;
    wire _806;
    wire [2:0] _821;
    wire _800;
    wire _801;
    wire [2:0] _822;
    wire _798;
    wire [2:0] _823;
    wire [2:0] _794;
    wire [2:0] _791;
    wire _4974;
    wire [2:0] _4976;
    wire _4973;
    wire [2:0] _4977;
    wire [2:0] _198;
    reg [2:0] f_tage1;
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
    wire _824;
    wire [2:0] _825;
    wire [2:0] _766;
    wire [2:0] _763;
    wire _4979;
    wire [2:0] _4981;
    wire _4978;
    wire [2:0] _4982;
    wire [2:0] _199;
    reg [2:0] f_tage2;
    wire _758;
    wire _759;
    wire _753;
    wire _760;
    wire _761;
    wire [2:0] _764;
    wire _750;
    wire _751;
    wire _749;
    wire _752;
    wire [2:0] _767;
    wire _746;
    wire _747;
    wire [2:0] _768;
    wire _744;
    wire [2:0] _769;
    wire [2:0] _740;
    wire [2:0] _737;
    wire _4984;
    wire [2:0] _4986;
    wire _4983;
    wire [2:0] _4987;
    wire [2:0] _200;
    reg [2:0] f_tage3;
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
    wire _770;
    wire [2:0] _771;
    wire _826;
    wire [2:0] _827;
    wire [2:0] _710;
    wire [2:0] _707;
    wire _4989;
    wire [2:0] _4991;
    wire _4988;
    wire [2:0] _4992;
    wire [2:0] _201;
    reg [2:0] f_tage4;
    wire _702;
    wire _703;
    wire _697;
    wire _704;
    wire _705;
    wire [2:0] _708;
    wire _694;
    wire _695;
    wire _693;
    wire _696;
    wire [2:0] _711;
    wire _690;
    wire _691;
    wire [2:0] _712;
    wire _688;
    wire [2:0] _713;
    wire [2:0] _684;
    wire [2:0] _681;
    wire _4994;
    wire [2:0] _4996;
    wire _4993;
    wire [2:0] _4997;
    wire [2:0] _202;
    reg [2:0] f_tage5;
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
    wire _714;
    wire [2:0] _715;
    wire [2:0] _656;
    wire [2:0] _653;
    wire _4999;
    wire [2:0] _5001;
    wire _4998;
    wire [2:0] _5002;
    wire [2:0] _203;
    reg [2:0] f_tage6;
    wire _648;
    wire _649;
    wire _643;
    wire _650;
    wire _651;
    wire [2:0] _654;
    wire _640;
    wire _641;
    wire _639;
    wire _642;
    wire [2:0] _657;
    wire _636;
    wire _637;
    wire [2:0] _658;
    wire _634;
    wire [2:0] _659;
    wire [2:0] _630;
    wire [2:0] _627;
    wire _5004;
    wire [2:0] _5006;
    wire _5003;
    wire [2:0] _5007;
    wire [2:0] _204;
    reg [2:0] f_tage7;
    wire _608;
    wire _609;
    wire _603;
    wire _610;
    wire _625;
    wire [2:0] _628;
    wire _600;
    wire _601;
    wire _599;
    wire _602;
    wire [2:0] _631;
    wire _596;
    wire _597;
    wire [2:0] _632;
    wire [63:0] _5014;
    wire [63:0] _5013;
    wire [63:0] _5015;
    wire [63:0] _5012;
    wire [127:0] _5016;
    wire _5010;
    wire [127:0] _5011;
    wire [127:0] _5017;
    wire _5008;
    wire [127:0] _5018;
    wire [127:0] _205;
    reg [127:0] _486;
    wire _581;
    wire _582;
    wire [127:0] _583;
    wire [127:0] _587;
    wire [1:0] _5019;
    wire _5021;
    wire _5022;
    wire [127:0] _5023;
    wire [127:0] _206;
    reg [127:0] f_shadow1;
    wire _5026;
    wire [127:0] _5027;
    wire [127:0] _5028;
    wire _5024;
    wire [127:0] _5029;
    wire [127:0] _207;
    reg [127:0] _483;
    wire _573;
    wire _574;
    wire [127:0] _575;
    wire [127:0] _579;
    wire [1:0] _5030;
    wire _5032;
    wire _5033;
    wire [127:0] _5034;
    wire [127:0] _208;
    reg [127:0] f_shadow2;
    wire _5037;
    wire [127:0] _5038;
    wire [127:0] _5039;
    wire _5035;
    wire [127:0] _5040;
    wire [127:0] _209;
    reg [127:0] _480;
    wire _565;
    wire _566;
    wire [127:0] _567;
    wire [127:0] _571;
    wire [1:0] _5041;
    wire _5043;
    wire _5044;
    wire [127:0] _5045;
    wire [127:0] _210;
    reg [127:0] f_shadow3;
    wire [127:0] _562;
    wire _553;
    wire _554;
    wire [127:0] _555;
    wire [127:0] _563;
    wire [511:0] _588;
    wire [111:0] _589;
    wire [7:0] _593;
    wire _594;
    wire [2:0] _633;
    wire _660;
    wire [2:0] _661;
    wire _716;
    wire [2:0] _717;
    wire _828;
    wire [2:0] _829;
    reg [2:0] f_adjage0;
    reg [2:0] _4961;
    wire [2:0] _4963;
    wire [15:0] _6214;
    wire [15:0] _6211;
    wire _6207;
    wire _6208;
    wire [8:0] _622;
    wire _623;
    wire [5:0] _620;
    wire [5:0] _619;
    wire _621;
    wire [8:0] _5046;
    wire [8:0] _5047;
    wire [8:0] _5049;
    wire [8:0] _211;
    reg [8:0] _615;
    wire [2:0] _616;
    wire _618;
    wire [1:0] _612;
    reg f_tick;
    wire _6209;
    wire [15:0] _6212;
    wire [2:0] _5055;
    wire [2:0] _5056;
    wire [2:0] _5058;
    wire [2:0] _5059;
    wire [2:0] _212;
    reg [2:0] f_pf_got;
    wire [1:0] _6199;
    wire _6201;
    wire _6188;
    wire _2439;
    wire _2440;
    wire _2434;
    wire _2431;
    wire _2432;
    wire _2428;
    wire _2429;
    wire _6184;
    wire _6182;
    wire _2382;
    wire _2377;
    wire _6164;
    wire _6165;
    wire _6166;
    wire [1:0] _6169;
    wire _6157;
    wire _6158;
    wire _6159;
    wire _6160;
    wire [1:0] _6162;
    wire [2:0] _6143;
    wire [2:0] _6140;
    wire _6136;
    wire _6134;
    wire _6135;
    wire _6137;
    wire [2:0] _6141;
    wire _6132;
    wire [2:0] _6144;
    wire _6145;
    wire [2:0] _6126;
    wire _6122;
    wire _6120;
    wire _6121;
    wire _6123;
    wire [2:0] _6127;
    wire _6118;
    wire [2:0] _6129;
    wire _6130;
    wire _6146;
    wire _6147;
    wire _6148;
    wire _6114;
    wire _6112;
    wire _6115;
    wire [15:0] _6107;
    wire _6108;
    wire _6105;
    wire _6109;
    wire _6103;
    wire _6104;
    wire _6110;
    wire _6116;
    wire _6149;
    wire [1:0] _6151;
    wire [1:0] _6153;
    wire [1:0] _6099;
    wire _6093;
    wire [1:0] _6095;
    wire [1:0] _6097;
    wire [1:0] _6100;
    wire _5090;
    wire _5091;
    wire _213;
    reg _5062;
    wire _5103;
    wire _5101;
    wire _5102;
    reg _5104;
    wire _5105;
    wire _5106;
    wire _5098;
    wire _5095;
    wire _5092;
    wire _5093;
    wire _5096;
    wire _5097;
    wire _5099;
    wire _5107;
    wire _5109;
    wire _5111;
    wire _5113;
    wire _5115;
    wire _214;
    reg f_lane0_out;
    wire _2515;
    wire _2516;
    wire _2509;
    wire _2510;
    wire _2506;
    wire _216;
    wire _2503;
    wire _2504;
    wire _2505;
    wire _2507;
    wire _2511;
    wire _2512;
    wire _2517;
    wire [1:0] _6102;
    wire _2128;
    wire _2125;
    wire [13:0] _2116;
    wire [15:0] _2117;
    wire [14:0] _2113;
    wire [15:0] _2114;
    wire [15:0] _2118;
    wire [14:0] _2110;
    wire [15:0] _2111;
    wire _2108;
    wire [15:0] _2119;
    reg [15:0] _2122;
    wire _2123;
    wire _2107;
    wire _2124;
    wire _2099;
    wire [17:0] _2076;
    wire [18:0] _2072;
    wire [18:0] _2070;
    reg [18:0] _2073;
    wire _2074;
    wire _2075;
    wire [18:0] _2077;
    wire [17:0] _2068;
    wire _2066;
    wire _2067;
    wire [18:0] _2069;
    wire _2078;
    wire [17:0] _2063;
    wire _2058;
    wire _2057;
    wire _2059;
    wire [16:0] _2053;
    wire _2046;
    wire [1:0] _2047;
    wire [3:0] _2048;
    wire [7:0] _2049;
    wire [15:0] _2050;
    wire [16:0] _2051;
    wire [16:0] _2044;
    wire [16:0] _2052;
    wire _2037;
    wire _6089;
    wire _6086;
    wire _6087;
    wire _6088;
    wire _2102;
    wire _2103;
    wire [15:0] _2043;
    wire [15:0] _6072;
    wire [15:0] _6073;
    wire [15:0] _6074;
    wire [15:0] _6076;
    wire [15:0] _6078;
    wire _5147;
    wire [16:0] _5139;
    reg [16:0] _5142;
    wire [16:0] _5134;
    wire [16:0] _5133;
    wire [16:0] _5135;
    reg [16:0] _5138;
    wire [7:0] _218;
    wire [8:0] _5151;
    wire [7:0] _5153;
    wire [7:0] _5154;
    wire [7:0] _5155;
    wire [7:0] _5157;
    wire [7:0] _219;
    reg [7:0] _5124;
    wire [8:0] _5150;
    wire [8:0] _5152;
    wire _5158;
    wire _5159;
    wire _5160;
    wire _5162;
    wire _220;
    reg g_extra;
    wire [16:0] _5143;
    wire [16:0] _5129;
    wire _5144;
    wire _5127;
    wire _5126;
    wire _5128;
    wire _5145;
    wire _5148;
    wire _5125;
    wire _5149;
    wire [15:0] _6080;
    wire _5120;
    wire _6069;
    wire _6062;
    wire _2822;
    wire _2815;
    wire [2:0] _222;
    wire [2:0] _6051;
    wire [2:0] _6052;
    wire [2:0] _6047;
    wire _6043;
    wire _6041;
    wire _6042;
    wire _6044;
    wire [2:0] _6048;
    wire _6039;
    wire [2:0] _6053;
    wire [2:0] _6054;
    wire [2:0] _6033;
    wire [2:0] _6034;
    wire [2:0] _6029;
    wire _6025;
    wire _6023;
    wire _6024;
    wire _6026;
    wire [2:0] _6030;
    wire _6021;
    wire [2:0] _6035;
    wire [7:0] _5178;
    wire [7:0] _5179;
    wire [7:0] _223;
    reg [7:0] g_lim;
    wire [15:0] _2172;
    wire [15:0] _225;
    wire [14:0] _4773;
    wire [15:0] _4774;
    wire [15:0] _5180;
    wire [15:0] _5181;
    wire [15:0] _5182;
    wire [15:0] _5184;
    wire [15:0] _226;
    reg [15:0] g_sr;
    wire [3:0] _5170;
    wire [3:0] _228;
    wire _5171;
    wire [3:0] _5172;
    wire [7:0] _5174;
    wire [7:0] _5168;
    wire [7:0] _5175;
    wire [15:0] _5176;
    wire _5177;
    wire _5205;
    wire [5:0] _5191;
    wire _5192;
    wire [9:0] _5187;
    wire _5189;
    wire _5185;
    wire _230;
    wire _5186;
    wire _5190;
    wire _5193;
    wire _5195;
    wire _5196;
    wire _5197;
    wire _5198;
    wire _5199;
    wire _5201;
    wire _5203;
    wire _231;
    reg g_len_cap;
    wire _5206;
    wire _5208;
    wire _232;
    reg g_len_known;
    wire [15:0] _2173;
    wire [15:0] _6013;
    wire [15:0] _6014;
    wire [15:0] _6015;
    wire _5988;
    wire _5086;
    wire _5085;
    wire _5084;
    wire _5083;
    wire _5082;
    wire _5081;
    wire _5080;
    wire _5076;
    wire _5075;
    wire _5074;
    wire _5073;
    wire _5072;
    wire _5071;
    wire _5070;
    wire _5217;
    wire _5219;
    wire _5221;
    wire _233;
    reg _2381;
    wire [7:0] _5225;
    wire [7:0] _234;
    reg [7:0] _5224;
    wire [7:0] _235;
    wire _5063;
    wire _5064;
    wire [7:0] _5065;
    wire _236;
    wire _2820;
    wire [5:0] _5889;
    wire [5:0] _5887;
    wire [5:0] _5890;
    wire _2627;
    wire _4284;
    wire _4281;
    wire _238;
    wire _4282;
    wire _5883;
    wire _2658;
    wire _2659;
    wire _1894;
    wire [2:0] _1888;
    wire _1883;
    wire g_tx_bit;
    wire _1884;
    wire _1885;
    wire _1886;
    wire [2:0] _1889;
    wire _1891;
    wire _1892;
    wire _1857;
    wire _1893;
    wire _1895;
    reg _1898;
    wire _1850;
    wire [5:0] _1841;
    wire _1842;
    wire _1843;
    wire [9:0] _1837;
    wire _1839;
    wire _1840;
    wire _1844;
    wire _5871;
    wire _5872;
    wire _5873;
    wire [1:0] _5876;
    wire _5864;
    wire _5865;
    wire _5866;
    wire _5867;
    wire [1:0] _5869;
    wire [2:0] _5850;
    wire [2:0] _5847;
    wire _5843;
    wire _5841;
    wire _5842;
    wire _5844;
    wire [2:0] _5848;
    wire _5839;
    wire [2:0] _5851;
    wire _5852;
    wire [2:0] _5833;
    wire _5829;
    wire _5827;
    wire _5828;
    wire _5830;
    wire [2:0] _5834;
    wire _5825;
    wire [2:0] _5836;
    wire _5837;
    wire _5853;
    wire _5854;
    wire _5855;
    wire _5821;
    wire _5819;
    wire _5822;
    wire [15:0] _5814;
    wire _5815;
    wire _5812;
    wire _5816;
    wire _5810;
    wire _5811;
    wire _5817;
    wire _5823;
    wire _5856;
    wire [1:0] _5858;
    wire [1:0] _5860;
    wire [1:0] _5806;
    wire _5800;
    wire [1:0] _5802;
    wire [1:0] _5804;
    wire [1:0] _5807;
    wire _5256;
    wire _5257;
    wire _239;
    reg _5228;
    wire _5269;
    wire _5267;
    wire _5268;
    reg _5270;
    wire _5271;
    wire _5272;
    wire _5264;
    wire _5261;
    wire _5258;
    wire _5259;
    wire _5262;
    wire _5263;
    wire _5265;
    wire _5273;
    wire _5275;
    wire _5277;
    wire _5279;
    wire _5281;
    wire _240;
    reg f_lane1_out;
    wire _2576;
    wire _2577;
    wire _1789;
    wire _1786;
    wire [13:0] _1777;
    wire [15:0] _1778;
    wire [14:0] _1774;
    wire [15:0] _1775;
    wire [15:0] _1779;
    wire [14:0] _1771;
    wire [15:0] _1772;
    wire _1769;
    wire [15:0] _1780;
    reg [15:0] _1783;
    wire _1784;
    wire _1768;
    wire _1785;
    wire _1760;
    wire [17:0] _1737;
    wire [18:0] _1731;
    reg [18:0] _1734;
    wire _1735;
    wire _1736;
    wire [18:0] _1738;
    wire [17:0] _1729;
    wire _1727;
    wire _1728;
    wire [18:0] _1730;
    wire _1739;
    wire [17:0] _1724;
    wire _1719;
    wire _1718;
    wire _1720;
    wire [16:0] _1714;
    wire _1707;
    wire [1:0] _1708;
    wire [3:0] _1709;
    wire [7:0] _1710;
    wire [15:0] _1711;
    wire [16:0] _1712;
    wire [16:0] _1705;
    wire [16:0] _1713;
    wire _1698;
    wire _5796;
    wire _5793;
    wire _5794;
    wire _5795;
    wire _1763;
    wire _1764;
    wire [15:0] _1704;
    wire [15:0] _5779;
    wire [15:0] _5780;
    wire [15:0] _5781;
    wire [15:0] _5783;
    wire [15:0] _5785;
    wire _5313;
    wire [16:0] _5305;
    reg [16:0] _5308;
    wire [16:0] _5299;
    wire [16:0] _5301;
    reg [16:0] _5304;
    wire [7:0] _242;
    wire [8:0] _5317;
    wire [7:0] _5319;
    wire [7:0] _5320;
    wire [7:0] _5321;
    wire [7:0] _5323;
    wire [7:0] _243;
    reg [7:0] _5290;
    wire [8:0] _5316;
    wire [8:0] _5318;
    wire _5324;
    wire _5325;
    wire _5326;
    wire _5328;
    wire _244;
    reg g_extra_0;
    wire [16:0] _5309;
    wire [16:0] _5295;
    wire _5310;
    wire _5293;
    wire _5292;
    wire _5294;
    wire _5311;
    wire _5314;
    wire _5291;
    wire _5315;
    wire [15:0] _5787;
    wire _5286;
    wire _5776;
    wire _5769;
    wire _2838;
    wire _2831;
    wire [2:0] _246;
    wire [2:0] _5758;
    wire [2:0] _5759;
    wire [2:0] _5754;
    wire _5750;
    wire _5748;
    wire _5749;
    wire _5751;
    wire [2:0] _5755;
    wire _5746;
    wire [2:0] _5760;
    wire [2:0] _5761;
    wire [2:0] _5740;
    wire [2:0] _5741;
    wire [2:0] _5736;
    wire _5732;
    wire _5730;
    wire _5731;
    wire _5733;
    wire [2:0] _5737;
    wire _5728;
    wire [2:0] _5742;
    wire [7:0] _5344;
    wire [7:0] _5345;
    wire [7:0] _247;
    reg [7:0] g_lim_0;
    wire [15:0] _1833;
    wire [15:0] _249;
    wire [14:0] _4697;
    wire [15:0] _4698;
    wire [15:0] _5346;
    wire [15:0] _5347;
    wire [15:0] _5348;
    wire [15:0] _5350;
    wire [15:0] _250;
    reg [15:0] g_sr_0;
    wire [3:0] _5336;
    wire [3:0] _252;
    wire _5337;
    wire [3:0] _5338;
    wire [7:0] _5340;
    wire [5:0] _254;
    wire [7:0] _5334;
    wire [7:0] _5341;
    wire [15:0] _5342;
    wire _5343;
    wire _5371;
    wire [5:0] _5357;
    wire _5358;
    wire [9:0] _5353;
    wire _5355;
    wire _5351;
    wire _256;
    wire _5352;
    wire _5356;
    wire _5359;
    wire _5361;
    wire _5362;
    wire _5363;
    wire _5364;
    wire _5365;
    wire _5367;
    wire _5369;
    wire _257;
    reg g_len_cap_0;
    wire _5372;
    wire _5374;
    wire _258;
    reg g_len_known_0;
    wire [15:0] _1834;
    wire [15:0] _5720;
    wire [15:0] _5721;
    wire [15:0] _5722;
    wire _5695;
    wire _5252;
    wire _5251;
    wire _5250;
    wire _5249;
    wire _5248;
    wire _5247;
    wire _5246;
    wire _5242;
    wire _5241;
    wire _5240;
    wire _5239;
    wire _5238;
    wire _5237;
    wire _5236;
    wire [7:0] _2495;
    wire [7:0] _2494;
    wire [7:0] _2493;
    wire [7:0] _2492;
    wire [7:0] _2491;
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
    wire [127:0] _260;
    wire [7:0] _2480;
    reg [12:0] _2277;
    wire [12:0] _2446;
    wire [12:0] _5375;
    wire [12:0] _5376;
    wire [12:0] _261;
    reg [12:0] f_pkt_wa0;
    wire [12:0] _2447;
    wire [12:0] _2443;
    wire [12:0] _5377;
    wire [12:0] _5378;
    wire [12:0] _262;
    reg [12:0] f_pkt_wa1;
    wire [12:0] _2444;
    wire _1620;
    wire [12:0] _264;
    wire [13:0] _1608;
    wire _1614;
    wire _1615;
    wire _5382;
    wire _5383;
    wire _265;
    reg _2473;
    wire _5389;
    wire _5390;
    wire _267;
    wire _5384;
    wire _268;
    reg _5381;
    wire _5386;
    wire _2419;
    wire _2420;
    wire _2416;
    wire _2417;
    wire _2418;
    wire _2421;
    wire f_pkt_gh;
    wire _5387;
    wire _5391;
    wire _5393;
    wire _5395;
    wire _5397;
    wire _269;
    reg _2424;
    wire _5398;
    wire _270;
    wire _1616;
    wire _1617;
    wire _1618;
    wire _272;
    wire _1619;
    wire _1621;
    wire [12:0] _5399;
    wire [12:0] _273;
    reg [12:0] _2276;
    wire [12:0] _2445;
    wire [12:0] _2448;
    wire [12:0] _2449;
    wire [3:0] _5400;
    wire [3:0] _274;
    reg [3:0] _2479;
    reg [7:0] _2496;
    wire _2411;
    wire _2412;
    wire _1960;
    wire _1961;
    wire [13:0] _1955;
    wire [12:0] _276;
    wire [13:0] _1954;
    wire [13:0] f_pkt_addr1;
    wire _1957;
    wire _1958;
    wire [12:0] _278;
    wire [12:0] _5413;
    wire [12:0] _5414;
    wire [12:0] _5411;
    wire _5409;
    wire [12:0] _5412;
    wire _1946;
    wire f_pkt_wr1;
    wire _5402;
    wire _5404;
    wire _5406;
    wire _279;
    reg f_pkt_wv1;
    wire _1905;
    wire _1948;
    wire _1900;
    wire f_pkt_push1;
    wire _1949;
    wire f_pkt_acc1;
    wire [12:0] _5415;
    wire [12:0] _5417;
    wire [12:0] _280;
    reg [12:0] _1952;
    wire _1953;
    wire _1959;
    wire _1962;
    wire _2408;
    wire _2403;
    wire _2398;
    wire _5425;
    wire _5427;
    wire _281;
    reg _2396;
    wire _2392;
    wire _2393;
    wire _2397;
    wire _2399;
    wire _2404;
    wire _2409;
    wire f_pkt_tx_req1;
    wire _2413;
    wire _5451;
    wire [7:0] _1610;
    wire _5431;
    wire [7:0] _283;
    wire _5429;
    wire _5432;
    wire [7:0] _5434;
    wire [7:0] _5435;
    wire [7:0] _284;
    reg [7:0] _1611;
    wire [13:0] _1613;
    wire _2260;
    wire _2261;
    wire [13:0] _2255;
    wire [12:0] _286;
    wire [13:0] _2254;
    wire [13:0] f_pkt_addr0;
    wire _2257;
    wire _2258;
    wire [12:0] _288;
    wire [12:0] _5441;
    wire [12:0] _5438;
    wire _5436;
    wire [12:0] _5439;
    wire [12:0] _5442;
    wire [12:0] _5444;
    wire [12:0] _289;
    reg [12:0] _2252;
    wire _2253;
    wire _2259;
    wire _2262;
    wire [1:0] _5447;
    wire [1:0] _5449;
    wire [1:0] _290;
    reg [1:0] _1944;
    wire _2246;
    wire _1940;
    wire f_rmw_go;
    wire f_pkt_wr0;
    wire _2244;
    wire _2248;
    wire _2239;
    wire f_pkt_push0;
    wire _2249;
    wire f_pkt_acc0;
    wire _5453;
    wire _5455;
    wire _291;
    reg f_pkt_wv0;
    wire _2385;
    wire _2386;
    wire _2389;
    wire _2390;
    wire _2391;
    wire f_pkt_g1;
    wire _5456;
    wire _5458;
    wire _5460;
    wire _292;
    reg _2407;
    wire [7:0] _5464;
    wire [7:0] _293;
    reg [7:0] _5463;
    wire [7:0] _294;
    wire _4476;
    wire _4477;
    reg [8:0] _4478;
    wire _4470;
    wire _4471;
    reg [8:0] _4472;
    wire _4464;
    wire _4465;
    reg [8:0] _4466;
    wire _4458;
    wire _4459;
    reg [8:0] _4460;
    wire _4452;
    wire _4453;
    reg [8:0] _4454;
    wire _4446;
    wire _4447;
    reg [8:0] _4448;
    wire _4440;
    wire _4441;
    reg [8:0] _4442;
    wire _4434;
    wire _4435;
    reg [8:0] _4436;
    wire _4428;
    wire _4429;
    reg [8:0] _4430;
    wire _4422;
    wire _4423;
    reg [8:0] _4424;
    wire _4416;
    wire _4417;
    reg [8:0] _4418;
    wire _4410;
    wire _4411;
    reg [8:0] _4412;
    wire _4404;
    wire _4405;
    reg [8:0] _4406;
    wire _4398;
    wire _4399;
    reg [8:0] _4400;
    wire _4392;
    wire _4393;
    reg [8:0] _4394;
    wire _4386;
    wire _4387;
    reg [8:0] _4388;
    wire _4380;
    wire _4381;
    reg [8:0] _4382;
    wire _4374;
    wire _4375;
    reg [8:0] _4376;
    wire _4368;
    wire _4369;
    reg [8:0] _4370;
    wire _4362;
    wire _4363;
    reg [8:0] _4364;
    wire _4356;
    wire _4357;
    reg [8:0] _4358;
    wire _4350;
    wire _4351;
    reg [8:0] _4352;
    wire _4344;
    wire _4345;
    reg [8:0] _4346;
    wire _4338;
    wire _4339;
    reg [8:0] _4340;
    wire _4332;
    wire _4333;
    reg [8:0] _4334;
    wire _4326;
    wire _4327;
    reg [8:0] _4328;
    wire _4320;
    wire _4321;
    reg [8:0] _4322;
    wire _4314;
    wire _4315;
    reg [8:0] _4316;
    wire _4308;
    wire _4309;
    reg [8:0] _4310;
    wire _4302;
    wire _4303;
    reg [8:0] _4304;
    wire _4296;
    wire _4297;
    reg [8:0] _4298;
    wire [4:0] _5466;
    wire [4:0] _5467;
    wire [4:0] _295;
    reg [4:0] _4288;
    wire _4290;
    wire _4291;
    wire _5474;
    wire [7:0] _5475;
    wire [7:0] _5473;
    wire [7:0] _5476;
    wire [7:0] _296;
    reg [7:0] _5472;
    wire [7:0] _5592;
    wire [7:0] _5484;
    wire [7:0] _5482;
    wire [7:0] _5485;
    wire [7:0] _5486;
    wire [7:0] _297;
    reg [7:0] _5481;
    wire _4264;
    wire [7:0] _4266;
    wire _4262;
    wire [7:0] _4263;
    wire [7:0] _4267;
    wire [1:0] _4257;
    wire [7:0] _4259;
    wire [1:0] _4255;
    wire [7:0] _4256;
    wire [7:0] _4260;
    wire [2:0] _4250;
    wire [7:0] _4252;
    wire [2:0] _4248;
    wire [7:0] _4249;
    wire [7:0] _4253;
    wire [3:0] _4243;
    wire [7:0] _4245;
    wire [3:0] _4241;
    wire [7:0] _4242;
    wire [7:0] _4246;
    wire [4:0] _4236;
    wire [7:0] _4238;
    wire [4:0] _4234;
    wire [7:0] _4235;
    wire [7:0] _4239;
    wire [5:0] _4229;
    wire [7:0] _4231;
    wire [5:0] _4227;
    wire [7:0] _4228;
    wire [7:0] _4232;
    wire [6:0] _4222;
    wire [7:0] _4224;
    wire [6:0] _4220;
    wire [7:0] _4221;
    wire [7:0] _4225;
    wire _5490;
    wire _5492;
    wire _5488;
    wire _5494;
    wire _5495;
    wire _298;
    reg f_rx_msb;
    wire [7:0] _4218;
    wire [3:0] _4213;
    wire [2:0] _4214;
    reg [7:0] _4268;
    wire [3:0] _5554;
    wire [3:0] _5553;
    wire [7:0] _5555;
    wire [1:0] _5551;
    wire [5:0] _5550;
    wire [7:0] _5552;
    wire _5548;
    wire [6:0] _5547;
    wire [7:0] _5549;
    reg [7:0] _5556;
    wire [3:0] _5544;
    wire [3:0] _5543;
    wire [7:0] _5545;
    wire [5:0] _5541;
    wire [1:0] _5540;
    wire [7:0] _5542;
    wire [6:0] _5538;
    reg [7:0] _5535;
    wire [3:0] _5528;
    wire [7:0] _5529;
    wire [5:0] _5524;
    wire [7:0] _5525;
    wire [6:0] _5520;
    wire [7:0] _5521;
    wire _5518;
    wire [7:0] _5522;
    wire _5517;
    wire [7:0] _5526;
    wire _5516;
    wire [7:0] _5530;
    wire [7:0] _5536;
    wire _5537;
    wire [7:0] _5539;
    reg [7:0] _5546;
    reg [7:0] _5557;
    wire [7:0] _5558;
    wire [7:0] _299;
    reg [7:0] f_rx_sr;
    wire [7:0] _4269;
    reg [7:0] f_eng_d;
    wire _5483;
    wire _5587;
    wire _5477;
    wire _5478;
    wire _5585;
    wire [3:0] _5574;
    wire [1:0] _5513;
    wire [4:0] _301;
    wire [2:0] _5510;
    wire [2:0] _5509;
    wire _5511;
    wire [1:0] _5514;
    wire [4:0] _5503;
    wire [4:0] _5502;
    wire [4:0] _5501;
    wire [4:0] _5500;
    wire [4:0] _5499;
    wire [4:0] _5498;
    wire [4:0] _5497;
    wire [39:0] _303;
    wire [4:0] _5496;
    reg [4:0] _5504;
    wire [1:0] _5505;
    wire _5507;
    wire _5508;
    wire [1:0] _5515;
    reg [4:0] _5571;
    wire [4:0] _5566;
    wire [4:0] _5572;
    wire _5573;
    wire [3:0] _5576;
    wire _5562;
    wire [3:0] _5564;
    wire _5560;
    wire [3:0] _5577;
    wire _5559;
    wire [3:0] _5578;
    wire [3:0] _5579;
    wire [3:0] _304;
    reg [3:0] f_rx_n;
    wire _2734;
    wire _2735;
    wire [2:0] _2725;
    wire [2:0] _2724;
    wire [2:0] _2723;
    wire [2:0] _2722;
    reg [2:0] f_w_rx_pin;
    wire _2727;
    wire _2721;
    wire f_partial;
    wire _2729;
    wire _2736;
    wire [1:0] _2714;
    wire [1:0] _2713;
    wire [1:0] _2712;
    wire [1:0] _2711;
    reg [1:0] f_w_rx_op;
    wire [1:0] f_a_rx_op;
    wire _2719;
    wire _2720;
    wire _2737;
    reg f_eng_push;
    wire _2746;
    wire _2743;
    wire _2744;
    wire _2742;
    wire _2745;
    wire _2747;
    wire _5588;
    wire _306;
    reg _5582;
    wire _307;
    wire _5583;
    wire _308;
    wire _5590;
    wire _309;
    reg f_eng_wait;
    wire [7:0] _5591;
    wire [7:0] _5593;
    wire [7:0] _5594;
    wire [7:0] _310;
    wire [7:0] _311;
    wire [8:0] _4277;
    wire [7:0] _313;
    wire _315;
    wire [8:0] _4276;
    wire [8:0] _4278;
    reg [8:0] _4292;
    wire [4:0] _5600;
    wire _5597;
    wire _2840;
    wire _2841;
    wire _2842;
    wire _2843;
    wire _2824;
    wire _2825;
    wire _2826;
    wire _2827;
    wire _2844;
    wire _2809;
    wire [1:0] _2803;
    wire [1:0] _2801;
    wire [1:0] _2804;
    wire [1:0] _2799;
    wire [1:0] _2798;
    wire [1:0] _2797;
    wire [1:0] _2796;
    reg [1:0] _2800;
    wire [1:0] f_a_tx_op;
    wire _2807;
    wire _2810;
    wire _5595;
    wire _5596;
    wire _316;
    wire _5598;
    wire [4:0] _5601;
    wire [4:0] _317;
    reg [4:0] _4275;
    reg [8:0] _4479;
    wire [7:0] _4480;
    wire _5229;
    wire _5230;
    wire [7:0] _5231;
    wire _318;
    wire _2836;
    wire _2834;
    wire _2835;
    wire _2837;
    wire [7:0] _5233;
    wire [6:0] _5608;
    wire [7:0] _5609;
    wire [6:0] _5606;
    wire [7:0] _5607;
    wire [7:0] _5610;
    wire [7:0] _5611;
    wire [7:0] _5612;
    wire [7:0] _5613;
    wire [7:0] _5614;
    wire [7:0] _5602;
    wire [7:0] _5603;
    wire [7:0] _5604;
    wire [7:0] _5605;
    wire [7:0] _5615;
    wire [7:0] _319;
    reg [7:0] g_byte;
    wire [7:0] _5234;
    wire _5235;
    wire [7:0] _5243;
    wire _321;
    wire [7:0] _5244;
    wire _5245;
    wire [2:0] _5623;
    wire [2:0] _5624;
    wire [2:0] _5625;
    wire [2:0] _5626;
    wire [2:0] _5627;
    wire [2:0] _5617;
    wire [2:0] _5618;
    wire [2:0] _5619;
    wire [2:0] _5620;
    wire [2:0] _5621;
    wire [2:0] _5628;
    wire [2:0] _5630;
    wire [2:0] _322;
    reg [2:0] g_bitpos;
    reg _5253;
    wire _324;
    wire [31:0] _326;
    wire [30:0] _5683;
    wire [31:0] _5685;
    wire _5676;
    wire _5677;
    wire [31:0] _5679;
    wire [30:0] _5673;
    wire [31:0] _5675;
    wire [31:0] _5680;
    wire [5:0] _328;
    wire [5:0] _5669;
    wire _5670;
    wire _5671;
    wire [9:0] _5664;
    wire _5666;
    wire _5667;
    wire _330;
    wire _5663;
    wire _5668;
    wire _5672;
    wire [31:0] _5681;
    wire [31:0] _5682;
    wire [5:0] _332;
    wire [5:0] _5640;
    wire [5:0] _5641;
    wire [5:0] _5642;
    wire [5:0] _5643;
    wire [5:0] _5634;
    wire [5:0] _5635;
    wire [5:0] _5636;
    wire [5:0] _5637;
    wire [5:0] _5638;
    wire [5:0] _5644;
    wire [5:0] _5645;
    wire [5:0] _5647;
    wire [5:0] _333;
    reg [5:0] g_left;
    wire _1879;
    wire _1880;
    wire _4717;
    wire _4716;
    wire _4718;
    wire _4719;
    wire [31:0] _5686;
    wire _1821;
    wire [31:0] _5687;
    wire [31:0] _5688;
    wire [31:0] _335;
    wire _5654;
    wire _5655;
    wire [31:0] _5657;
    wire [30:0] _5651;
    wire [31:0] _5653;
    wire [31:0] _5658;
    wire [30:0] _5648;
    wire [31:0] _5650;
    wire [31:0] _5659;
    wire [31:0] _5660;
    wire [31:0] _5661;
    wire [31:0] _5662;
    wire [31:0] _5689;
    wire [31:0] _5690;
    wire [31:0] _5692;
    wire [31:0] _336;
    reg [31:0] g_crc;
    wire _4723;
    wire _4724;
    wire _5254;
    wire _5255;
    wire _5693;
    wire _5694;
    wire _5696;
    wire _5698;
    wire _337;
    reg g_last;
    wire _2608;
    wire _2605;
    wire _2609;
    wire _5700;
    wire _5701;
    wire _5702;
    wire _5704;
    wire _338;
    reg g_prev;
    wire _2602;
    wire _5705;
    wire _5706;
    wire _339;
    reg _2598;
    wire _2594;
    wire _5708;
    wire _5710;
    wire _5712;
    wire _340;
    reg _2592;
    wire _2588;
    wire _2589;
    wire _2593;
    wire _2595;
    wire _2599;
    wire _2587;
    wire _2603;
    wire _2610;
    wire _2611;
    wire _2612;
    wire [15:0] _5723;
    wire [15:0] _5714;
    wire [15:0] _5715;
    wire [15:0] _5716;
    wire [15:0] _5717;
    wire [15:0] _5718;
    wire [15:0] _5724;
    wire [15:0] _5726;
    wire [15:0] _341;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _1874;
    wire _1881;
    wire [2:0] _5743;
    wire [2:0] _5744;
    wire [2:0] _5762;
    wire [2:0] _5764;
    wire [2:0] _342;
    reg [2:0] g_run;
    wire _1819;
    wire [1:0] _344;
    wire _1814;
    wire _1815;
    wire _1820;
    wire _2828;
    wire _2829;
    wire _2832;
    wire _1808;
    wire _1809;
    reg _1805;
    wire _1806;
    wire _1798;
    wire _1797;
    wire _1796;
    wire _1795;
    wire _1794;
    wire _1793;
    wire _1792;
    wire _1791;
    wire [2:0] _346;
    reg _1799;
    reg _1802;
    wire _1807;
    wire _348;
    wire _1810;
    wire _1869;
    wire _1766;
    wire _1767;
    wire _1866;
    wire _1865;
    wire _1867;
    wire _1870;
    wire _1871;
    wire _1872;
    wire _1863;
    wire _1862;
    wire _1864;
    wire _1873;
    wire _2833;
    wire _2839;
    wire _5765;
    wire _5766;
    wire _5767;
    wire _5771;
    wire _5408;
    wire _5773;
    wire _5421;
    wire _5419;
    wire _5422;
    wire _5423;
    wire _5775;
    wire _349;
    reg _2402;
    wire _5777;
    wire _350;
    wire _1858;
    wire _352;
    wire _1859;
    wire _1860;
    wire _1861;
    wire _5283;
    wire _5282;
    wire _5284;
    wire _5285;
    wire _5287;
    wire [15:0] _5788;
    wire [15:0] _5790;
    wire [15:0] _353;
    reg [15:0] g_ph;
    wire _1762;
    wire _1692;
    wire _1691;
    wire _1690;
    wire _1689;
    wire _1688;
    wire _1687;
    wire _1686;
    wire _1685;
    reg _1693;
    reg _1696;
    wire _1697;
    wire _1716;
    wire _1717;
    wire _1765;
    wire [17:0] _1756;
    wire _1754;
    wire _1755;
    wire [18:0] _1757;
    wire [17:0] _1752;
    wire [14:0] _1743;
    wire [15:0] _1744;
    reg [15:0] _1747;
    wire [18:0] _1749;
    wire _1750;
    wire _1751;
    wire [18:0] _1753;
    wire _1758;
    wire _5791;
    wire _5792;
    wire _5797;
    wire _5799;
    wire _354;
    reg g_hoff;
    wire _1699;
    wire [16:0] _1715;
    wire [18:0] _1721;
    wire _1722;
    wire _1723;
    wire [18:0] _1725;
    wire [17:0] _1677;
    wire [18:0] _1670;
    wire [15:0] _356;
    wire [14:0] _1663;
    wire [15:0] _1664;
    wire [18:0] _1665;
    wire [16:0] _1666;
    wire [18:0] _1668;
    wire [18:0] _1671;
    reg [18:0] _1674;
    wire _1675;
    wire _1676;
    wire [18:0] _1678;
    wire _1726;
    wire _1740;
    wire _918;
    wire _1659;
    wire _1658;
    wire _1660;
    wire _1741;
    wire _1759;
    wire _1761;
    wire _1787;
    wire _1654;
    wire _1655;
    wire _1652;
    wire _1656;
    wire _1649;
    reg _1646;
    wire _1639;
    wire _1638;
    wire _1637;
    wire _1636;
    wire _1635;
    wire _1634;
    wire _1633;
    wire _1632;
    wire [2:0] _358;
    reg _1640;
    reg _1643;
    wire _1647;
    wire _1648;
    wire _1650;
    wire _1657;
    wire _1790;
    wire _1811;
    wire [1:0] _360;
    wire _2570;
    wire _2571;
    wire _362;
    wire _2567;
    wire _364;
    wire _366;
    wire _2564;
    wire _2565;
    wire _2566;
    wire _2568;
    wire _2572;
    wire _2573;
    wire _2578;
    wire [1:0] _5809;
    wire [1:0] _5861;
    wire _1856;
    wire [1:0] _5863;
    wire _5632;
    wire [1:0] _5870;
    wire _2563;
    wire [1:0] _5877;
    wire _2560;
    wire _2561;
    wire [1:0] _5879;
    wire [1:0] _367;
    reg [1:0] g_mode;
    wire _1630;
    wire _1631;
    wire _1812;
    wire _1822;
    wire _1836;
    wire _1845;
    wire g_rx_push;
    reg g_push_r;
    wire _1899;
    wire _2660;
    wire _5468;
    wire _5469;
    wire _5881;
    wire _5884;
    wire _368;
    reg _2657;
    wire _2663;
    wire _2662;
    wire _2664;
    wire _2623;
    wire _2624;
    wire _2233;
    wire [2:0] _2227;
    wire _2222;
    wire g_tx_bit_0;
    wire _2223;
    wire _2224;
    wire _2225;
    wire [2:0] _2228;
    wire _2230;
    wire _2231;
    wire _2196;
    wire _2232;
    wire _2234;
    reg _2237;
    wire _2189;
    wire g_rx_push_0;
    reg g_push_r_0;
    wire _2238;
    wire _2625;
    wire _4884;
    wire _370;
    wire _4885;
    wire _371;
    wire _4283;
    wire _4285;
    wire _5885;
    wire [5:0] _5891;
    reg [5:0] _5894;
    wire [5:0] _372;
    wire f_tx_empty;
    wire _2818;
    wire _2819;
    wire _2821;
    wire [7:0] _5067;
    wire [6:0] _5901;
    wire [7:0] _5902;
    wire [6:0] _5899;
    wire [7:0] _5900;
    wire [7:0] _5903;
    wire [7:0] _5904;
    wire [7:0] _5905;
    wire [7:0] _5906;
    wire [7:0] _5907;
    wire [7:0] _5895;
    wire [7:0] _5896;
    wire [7:0] _5897;
    wire [7:0] _5898;
    wire [7:0] _5908;
    wire [7:0] _373;
    reg [7:0] g_byte_0;
    wire [7:0] _5068;
    wire _5069;
    wire [7:0] _5077;
    wire _375;
    wire [7:0] _5078;
    wire _5079;
    wire [2:0] _5916;
    wire [5:0] _377;
    wire [5:0] _2180;
    wire _2181;
    wire _2182;
    wire [9:0] _2176;
    wire _2178;
    wire _2179;
    wire _2183;
    wire _2184;
    wire [2:0] _5917;
    wire [2:0] _5918;
    wire [2:0] _5919;
    wire [2:0] _5920;
    wire [2:0] _5910;
    wire [2:0] _5911;
    wire [2:0] _5912;
    wire [2:0] _5913;
    wire [2:0] _5914;
    wire [2:0] _5921;
    wire [2:0] _5923;
    wire [2:0] _378;
    reg [2:0] g_bitpos_0;
    reg _5087;
    wire _380;
    wire [31:0] _382;
    wire [30:0] _5976;
    wire [31:0] _5978;
    wire _5969;
    wire _5970;
    wire [31:0] _5972;
    wire [30:0] _5966;
    wire [31:0] _5968;
    wire [31:0] _5973;
    wire [5:0] _384;
    wire [5:0] _5962;
    wire _5963;
    wire _5964;
    wire [9:0] _5957;
    wire _5959;
    wire _5960;
    wire _386;
    wire _5956;
    wire _5961;
    wire _5965;
    wire [31:0] _5974;
    wire _2161;
    wire _2175;
    wire [31:0] _5975;
    wire [5:0] _388;
    wire [5:0] _5933;
    wire [5:0] _5934;
    wire [5:0] _5935;
    wire [5:0] _5936;
    wire [5:0] _5927;
    wire [5:0] _5928;
    wire [5:0] _5929;
    wire [5:0] _5930;
    wire [5:0] _5931;
    wire [5:0] _5937;
    wire [5:0] _5938;
    wire [5:0] _5940;
    wire [5:0] _389;
    reg [5:0] g_left_0;
    wire _2218;
    wire _2219;
    wire _4793;
    wire _4792;
    wire _4794;
    wire _4795;
    wire [31:0] _5979;
    wire _2160;
    wire [31:0] _5980;
    wire [31:0] _5981;
    wire [31:0] _391;
    wire _5947;
    wire _5948;
    wire [31:0] _5950;
    wire [30:0] _5944;
    wire [31:0] _5946;
    wire [31:0] _5951;
    wire [30:0] _5941;
    wire [31:0] _5943;
    wire [31:0] _5952;
    wire [31:0] _5953;
    wire [31:0] _5954;
    wire [31:0] _5955;
    wire [31:0] _5982;
    wire [31:0] _5983;
    wire [31:0] _5985;
    wire [31:0] _392;
    reg [31:0] g_crc_0;
    wire _4799;
    wire _4800;
    wire _5088;
    wire _5089;
    wire _5986;
    wire _5987;
    wire _5989;
    wire _5991;
    wire _393;
    reg g_last_0;
    wire _2547;
    wire _2544;
    wire _2548;
    wire _5993;
    wire _5994;
    wire _5995;
    wire _5997;
    wire _394;
    reg g_prev_0;
    wire _2541;
    wire _5998;
    wire _5999;
    wire _395;
    reg _2537;
    wire _2533;
    wire _6001;
    wire _6003;
    wire _6005;
    wire _396;
    reg _2531;
    wire _2527;
    wire _2528;
    wire _2532;
    wire _2534;
    wire _2538;
    wire _2526;
    wire _2542;
    wire _2549;
    wire _2550;
    wire _2551;
    wire [15:0] _6016;
    wire [15:0] _6007;
    wire [15:0] _6008;
    wire [15:0] _6009;
    wire [15:0] _6010;
    wire [15:0] _6011;
    wire [15:0] _6017;
    wire [15:0] _6019;
    wire [15:0] _397;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _2213;
    wire _2220;
    wire [2:0] _6036;
    wire [2:0] _6037;
    wire [2:0] _6055;
    wire [2:0] _6057;
    wire [2:0] _398;
    reg [2:0] g_run_0;
    wire _2158;
    wire [1:0] _400;
    wire _2153;
    wire _2154;
    wire _2159;
    wire _2812;
    wire _2813;
    wire _2816;
    wire _2147;
    wire _2148;
    reg _2144;
    wire _2145;
    wire _2137;
    wire _2136;
    wire _2135;
    wire _2134;
    wire _2133;
    wire _2132;
    wire _2131;
    wire _2130;
    wire [2:0] _402;
    reg _2138;
    reg _2141;
    wire _2146;
    wire _404;
    wire _2149;
    wire _2208;
    wire _2105;
    wire _2106;
    wire _2205;
    wire _2204;
    wire _2206;
    wire _2209;
    wire _2210;
    wire _2211;
    wire _2202;
    wire _2201;
    wire _2203;
    wire _2212;
    wire _2817;
    wire _2823;
    wire _6058;
    wire _6059;
    wire _6060;
    wire _6064;
    wire _6066;
    wire _6068;
    wire _405;
    reg _2376;
    wire _6070;
    wire _406;
    wire _2197;
    wire _2198;
    wire _2199;
    wire _2200;
    wire _5117;
    wire _5116;
    wire _5118;
    wire _5119;
    wire _5121;
    wire [15:0] _6081;
    wire [15:0] _6083;
    wire [15:0] _407;
    reg [15:0] g_ph_0;
    wire _2101;
    wire _2031;
    wire _2030;
    wire _2029;
    wire _2028;
    wire _2027;
    wire _2026;
    wire _2025;
    wire [7:0] _409;
    reg [7:0] _1684;
    wire _2024;
    reg _2032;
    reg _2035;
    wire _2036;
    wire _2055;
    wire _2056;
    wire _2104;
    wire [17:0] _2095;
    wire _2093;
    wire _2094;
    wire [18:0] _2096;
    wire [17:0] _2091;
    wire [14:0] _2082;
    wire [15:0] _2083;
    reg [15:0] _2086;
    wire gnd;
    wire [18:0] _2088;
    wire _2089;
    wire _2090;
    wire [18:0] _2092;
    wire _2097;
    wire _6084;
    wire _6085;
    wire _6090;
    wire _6092;
    wire _410;
    reg g_hoff_0;
    wire _2038;
    wire [16:0] _2054;
    wire [18:0] _2060;
    wire _2061;
    wire _2062;
    wire [18:0] _2064;
    wire [17:0] _2019;
    wire [18:0] _2012;
    wire [15:0] _412;
    wire [14:0] _2005;
    wire [15:0] _2006;
    wire [18:0] _2007;
    wire [16:0] _2008;
    wire [18:0] _2010;
    wire [18:0] _2013;
    reg [18:0] _2016;
    wire _2017;
    wire _2018;
    wire [18:0] _2020;
    wire _2065;
    wire _2079;
    wire _904;
    wire _2001;
    wire _2000;
    wire _2002;
    wire _2080;
    wire _2098;
    wire _2100;
    wire _2126;
    wire [1:0] _414;
    wire _1996;
    wire _1997;
    wire _1998;
    wire _1991;
    reg _1988;
    wire _1981;
    wire _1980;
    wire _1979;
    wire _1978;
    wire _1977;
    wire _1976;
    wire _1975;
    wire _1974;
    wire [2:0] _416;
    reg _1982;
    reg _1985;
    wire _1989;
    wire _1990;
    wire _1992;
    wire _1999;
    wire _2129;
    wire _418;
    wire _2150;
    wire _1972;
    wire _1973;
    wire _2151;
    wire [1:0] _6154;
    wire _2195;
    wire [1:0] _6156;
    wire _5925;
    wire [1:0] _6163;
    wire _2502;
    wire [1:0] _6170;
    wire _2499;
    wire _2500;
    wire [1:0] _6172;
    wire [1:0] _419;
    reg [1:0] g_mode_0;
    wire _1994;
    wire _2372;
    wire _5216;
    wire _6178;
    wire _5212;
    wire [2:0] _3862;
    wire [2:0] _3861;
    wire [2:0] _3860;
    wire [2:0] _3859;
    reg [2:0] f_w_tx_pin;
    wire _3855;
    wire _3854;
    wire _3853;
    wire _3852;
    reg _3856;
    wire _6173;
    wire _6174;
    wire [2:0] _6176;
    wire [2:0] _420;
    wire _5210;
    wire _5213;
    wire _5214;
    wire _6180;
    wire _421;
    reg _2370;
    wire _423;
    wire _2366;
    wire _425;
    wire _2367;
    wire _2371;
    wire _2373;
    wire _2378;
    wire _2383;
    wire f_pkt_tx_req0;
    wire _2387;
    wire f_pkt_g0;
    wire _6181;
    wire _6183;
    wire _6185;
    wire _427;
    wire f_spec_we;
    wire _6187;
    wire _428;
    reg _1908;
    wire _2364;
    wire _1937;
    wire _430;
    wire _1936;
    wire f_store_we;
    wire [2:0] _6191;
    wire [2:0] _6192;
    wire [2:0] _6194;
    wire [2:0] _6195;
    wire [2:0] _431;
    reg [2:0] f_pf_n;
    wire _1931;
    wire _1932;
    wire _1927;
    wire _1933;
    wire f_fetch_rd;
    wire _1935;
    wire _1939;
    wire _2363;
    wire _2365;
    wire _2430;
    wire _2433;
    wire _2435;
    wire _2436;
    wire _2437;
    wire _2438;
    wire _2441;
    wire _6189;
    wire _6197;
    wire _6198;
    wire _432;
    reg f_pf_infl;
    wire _6202;
    wire [127:0] _6203;
    wire [127:0] _433;
    reg [127:0] f_shadow0;
    wire [63:0] _2802;
    wire [2:0] _4948;
    wire [2:0] _4947;
    wire [2:0] _4949;
    wire [2:0] _4945;
    wire [2:0] _4944;
    wire [2:0] _4943;
    wire [2:0] _4942;
    reg [2:0] _4946;
    wire [2:0] f_a_rst;
    wire _6204;
    wire _6205;
    wire [15:0] _6215;
    wire [15:0] _6217;
    wire [15:0] _434;
    reg [15:0] _535;
    wire [1:0] _1062;
    reg [15:0] _1063;
    wire _1065;
    wire _1133;
    wire [1:0] _518;
    wire [3:0] _519;
    wire [7:0] _520;
    wire [111:0] _1023;
    wire [7:0] f_chgmask3;
    wire [111:0] _1013;
    wire [7:0] f_chgmask2;
    wire [7:0] f_chgmask0;
    reg [7:0] _6223;
    wire [7:0] _6224;
    wire [7:0] _6225;
    wire [7:0] f_watch;
    wire [7:0] _6220;
    wire [7:0] _6221;
    wire [7:0] _6226;
    wire _436;
    wire _6218;
    wire [7:0] _6227;
    reg [7:0] _6230;
    wire [7:0] f_kept;
    wire [7:0] _521;
    reg [7:0] _515;
    wire [7:0] f_chg_now;
    wire _6232;
    wire [7:0] _6234;
    wire _6231;
    wire [7:0] _6235;
    wire [7:0] _6237;
    wire [7:0] _438;
    reg [7:0] f_changed;
    wire [7:0] _517;
    wire [7:0] f_changed_all;
    wire [7:0] _1056;
    wire _1058;
    wire _1059;
    wire [7:0] f_chgmask1;
    wire _1055;
    wire _1060;
    wire [7:0] _1049;
    wire [7:0] _1047;
    wire [7:0] _440;
    reg [7:0] _496;
    reg [7:0] f_pins_s;
    wire [7:0] _1048;
    wire [7:0] _1050;
    wire _1052;
    wire [111:0] _1003;
    wire [6:0] _1004;
    wire [6:0] _1005;
    wire _1045;
    wire _1046;
    wire _1053;
    wire _1061;
    wire _1134;
    wire _1144;
    wire _1183;
    wire _1184;
    wire _1188;
    wire f_fire1;
    wire [1:0] _1340;
    wire [1:0] f_winner;
    reg [6:0] _6247;
    wire _6248;
    wire _6249;
    wire [6:0] _6250;
    wire [6:0] _442;
    wire [6:0] _6241;
    wire [6:0] _443;
    reg [6:0] _6240;
    wire [1:0] f_policy;
    wire _6244;
    wire [6:0] _6245;
    wire [6:0] _6246;
    wire [6:0] _6251;
    wire _6242;
    wire [6:0] _6252;
    wire [6:0] _6253;
    wire [6:0] _444;
    reg [6:0] _1538;
    wire _4109;
    wire _4110;
    wire _4107;
    wire _4108;
    wire _4111;
    wire _4118;
    wire _4125;
    wire _4132;
    wire _4105;
    wire _4133;
    wire _4160;
    wire _6255;
    wire _5051;
    wire _5052;
    wire _5050;
    wire _5053;
    wire _6257;
    wire _445;
    reg f_pf_on;
    wire vdd;
    wire _447;
    wire _449;
    wire _6258;
    wire _6259;
    wire _450;
    reg _1914;
    wire _452;
    wire _1915;
    wire _1910;
    wire _1911;
    wire _1916;
    wire _1920;
    wire _1925;
    wire _2708;
    wire _2698;
    wire _2699;
    wire f_entry_now;
    wire f_act_en;
    wire _6261;
    wire [15:0] _6271;
    wire [15:0] _6273;
    wire [15:0] _453;
    reg [15:0] f_clk0;
    wire [1:0] _2983;
    reg [15:0] _2984;
    wire [15:0] _2982;
    wire _2985;
    wire [63:0] _611;
    wire _2980;
    wire _2978;
    wire _2979;
    wire _2981;
    wire _2986;
    wire _2991;
    wire _2999;
    wire f_viol_now;
    wire [2:0] _6279;
    wire [2:0] _6282;
    wire _6275;
    wire [2:0] _6283;
    wire _6274;
    wire [2:0] _6288;
    wire [2:0] _6290;
    wire [2:0] _454;
    reg [2:0] f_beat_r;
    wire _550;
    wire f_in_fetch;
    wire _551;
    wire [127:0] _6295;
    wire _6291;
    wire [127:0] _6296;
    wire [127:0] _455;
    reg [127:0] _477;
    wire [511:0] f_rec;
    wire [111:0] _488;
    wire [6:0] _489;
    wire [6:0] _490;
    wire _492;
    wire _493;
    wire _506;
    wire _528;
    wire _854;
    wire _938;
    wire _985;
    wire f_in_eval;
    wire _986;
    wire _995;
    wire f_fire0;
    wire _1426;
    wire _1427;
    wire _1530;
    wire [1:0] _6315;
    wire _6300;
    wire [1:0] _6302;
    wire _6298;
    wire [1:0] _6316;
    wire _6297;
    wire [1:0] _6319;
    wire _457;
    wire [1:0] _6321;
    wire [1:0] _6323;
    wire [1:0] _458;
    reg [1:0] _472;
    wire _1588;
    wire _460;
    wire _3975;
    wire _3977;
    wire _6325;
    wire _6335;
    wire _461;
    reg f_sweeping;
    wire _6348;
    wire _462;
    reg f_image_valid;
    wire _464;
    wire _2926;
    wire _2927;
    wire [7:0] _6383;
    wire [7:0] _465;
    reg [7:0] f_pout;
    wire _3900;
    wire [23:0] _467;
    wire [2:0] _3896;
    reg _3907;
    wire [7:0] _3971;
    wire [7:0] _6385;
    assign _1581 = _93[11:0];
    assign _1578 = _1571 < _1568;
    assign _1579 = _1553 & _1578;
    assign _1580 = _1579 ? _1568 : _1571;
    assign _1582 = _1580 < _1581;
    assign _1583 = _1582 ? _1581 : _1580;
    assign _1584 = _1564 ? _1580 : _1583;
    assign _1570 = 12'b000000000000;
    assign _1419 = 12'b111111111111;
    assign _1416 = _1414[11:0];
    assign _1413 = 13'b0000000000000;
    assign _1410 = 10'b0000000000;
    assign _1411 = { _1410,
                     _1407 };
    assign _1412 = _1403 - _1411;
    assign _1406 = 3'b000;
    always @* begin
        case (f_winner)
        0:
            _1386 <= f_adjage0;
        1:
            _1386 <= f_adjage1;
        2:
            _1386 <= f_adjage2;
        default:
            _1386 <= f_adjage3;
        endcase
    end
    assign _1 = _1386;
    always @(posedge _449) begin
        if (_447)
            _1407 <= _1406;
        else
            _1407 <= _1;
    end
    assign _1408 = { _1410,
                     _1407 };
    assign _1393 = 13'b1111111111111;
    assign _1392 = _1390[12:0];
    assign _1387 = 16'b0001111111111111;
    assign _1391 = _1387 < _1390;
    assign _1394 = _1391 ? _1393 : _1392;
    assign _2 = _1394;
    always @(posedge _449) begin
        if (_447)
            _1403 <= _1413;
        else
            _1403 <= _2;
    end
    assign _1409 = _1403 < _1408;
    assign _1414 = _1409 ? _1413 : _1412;
    assign _1400 = 13'b0111111111111;
    assign _1415 = _1400 < _1414;
    assign _1418 = _1415 ? _1419 : _1416;
    assign _1398 = 1'b0;
    assign _1395 = 16'b1111111111111111;
    assign _1396 = _1390 == _1395;
    assign _3 = _1396;
    always @(posedge _449) begin
        if (_447)
            _1399 <= _1398;
        else
            _1399 <= _3;
    end
    assign _1420 = _1399 ? _1419 : _1418;
    assign _4 = _1420;
    always @(posedge _449) begin
        if (_447)
            _1571 <= _1570;
        else
            _1571 <= _4;
    end
    assign _1423 = _1390[11:0];
    always @* begin
        case (f_winner)
        0:
            _1389 <= _529;
        1:
            _1389 <= _1062;
        2:
            _1389 <= _1208;
        default:
            _1389 <= _1388;
        endcase
    end
    always @* begin
        case (_1389)
        0:
            _1390 <= f_clk0;
        1:
            _1390 <= _535;
        2:
            _1390 <= _538;
        default:
            _1390 <= _538;
        endcase
    end
    assign _1421 = 16'b0000111111111111;
    assign _1422 = _1421 < _1390;
    assign _1425 = _1422 ? _1419 : _1423;
    assign _5 = _1425;
    always @(posedge _449) begin
        if (_447)
            _1568 <= _1570;
        else
            _1568 <= _5;
    end
    assign _1572 = _1568 < _1571;
    assign _1573 = _1553 & _1572;
    assign _1574 = _1573 ? _1568 : _1571;
    assign _1565 = _93[23:12];
    assign _1575 = _1565 < _1574;
    assign _1576 = _1575 ? _1565 : _1574;
    assign _1563 = 8'b00000000;
    assign _1564 = _1548 == _1563;
    assign _1577 = _1564 ? _1574 : _1576;
    assign _1561 = 8'b11111111;
    assign _1560 = _1558[7:0];
    assign _1555 = 2'b10;
    assign _1554 = 2'b01;
    assign _1543 = _1539 == _1542;
    assign _1535 = _1531 & _1534;
    assign _1544 = _1535 & _1543;
    assign _6 = _1544;
    always @(posedge _449) begin
        if (_447)
            _1553 <= _1398;
        else
            _1553 <= _6;
    end
    assign _1556 = _1553 ? _1555 : _1554;
    assign _1550 = 7'b0000000;
    assign _1557 = { _1550,
                     _1556 };
    assign _1548 = _93[31:24];
    assign _1549 = { gnd,
                     _1548 };
    assign _1558 = _1549 + _1557;
    assign _1559 = _1558[8:8];
    assign _1562 = _1559 ? _1561 : _1560;
    assign _1585 = { _1562,
                     _1577,
                     _1584 };
    assign _8 = host_cov_wdata;
    assign _1586 = _1547 ? _1585 : _8;
    assign _1599 = _1547 | f_host_cov_we;
    assign _1597 = ~ f_sweeping;
    assign _1592 = ~ _1534;
    assign _1590 = ~ _1547;
    assign _1589 = _62 & _1588;
    assign _1591 = _1589 & _1590;
    assign _1593 = _1591 & _1592;
    assign f_host_cov_we = _1593 & _1597;
    assign _1601 = ~ f_host_cov_we;
    assign _1600 = ~ _1547;
    assign _1602 = _1600 & _1601;
    assign _1605 = 9'b000000000;
    assign _12 = _1542;
    always @(posedge _449) begin
        if (_447)
            _1606 <= _1605;
        else
            _1606 <= _12;
    end
    assign _14 = host_cov_addr;
    assign _1603 = _1534 ? _1542 : _14;
    assign _1607 = _1547 ? _1606 : _1603;
    assign _17 = host_rec_wdata;
    assign _2357 = _260[7:0];
    assign _2355 = 4'b0000;
    assign _2354 = _2277[3:0];
    assign _2356 = _2354 == _2355;
    assign _2358 = _2356 ? _2282 : _2357;
    assign _2352 = _260[15:8];
    assign _2350 = 4'b0001;
    assign _2349 = _2277[3:0];
    assign _2351 = _2349 == _2350;
    assign _2353 = _2351 ? _2282 : _2352;
    assign _2347 = _260[23:16];
    assign _2345 = 4'b0010;
    assign _2344 = _2277[3:0];
    assign _2346 = _2344 == _2345;
    assign _2348 = _2346 ? _2282 : _2347;
    assign _2342 = _260[31:24];
    assign _2340 = 4'b0011;
    assign _2339 = _2277[3:0];
    assign _2341 = _2339 == _2340;
    assign _2343 = _2341 ? _2282 : _2342;
    assign _2337 = _260[39:32];
    assign _2335 = 4'b0100;
    assign _2334 = _2277[3:0];
    assign _2336 = _2334 == _2335;
    assign _2338 = _2336 ? _2282 : _2337;
    assign _2332 = _260[47:40];
    assign _2330 = 4'b0101;
    assign _2329 = _2277[3:0];
    assign _2331 = _2329 == _2330;
    assign _2333 = _2331 ? _2282 : _2332;
    assign _2327 = _260[55:48];
    assign _2325 = 4'b0110;
    assign _2324 = _2277[3:0];
    assign _2326 = _2324 == _2325;
    assign _2328 = _2326 ? _2282 : _2327;
    assign _2322 = _260[63:56];
    assign _2320 = 4'b0111;
    assign _2319 = _2277[3:0];
    assign _2321 = _2319 == _2320;
    assign _2323 = _2321 ? _2282 : _2322;
    assign _2317 = _260[71:64];
    assign _2315 = 4'b1000;
    assign _2314 = _2277[3:0];
    assign _2316 = _2314 == _2315;
    assign _2318 = _2316 ? _2282 : _2317;
    assign _2312 = _260[79:72];
    assign _2310 = 4'b1001;
    assign _2309 = _2277[3:0];
    assign _2311 = _2309 == _2310;
    assign _2313 = _2311 ? _2282 : _2312;
    assign _2307 = _260[87:80];
    assign _2305 = 4'b1010;
    assign _2304 = _2277[3:0];
    assign _2306 = _2304 == _2305;
    assign _2308 = _2306 ? _2282 : _2307;
    assign _2302 = _260[95:88];
    assign _2300 = 4'b1011;
    assign _2299 = _2277[3:0];
    assign _2301 = _2299 == _2300;
    assign _2303 = _2301 ? _2282 : _2302;
    assign _2297 = _260[103:96];
    assign _2295 = 4'b1100;
    assign _2294 = _2277[3:0];
    assign _2296 = _2294 == _2295;
    assign _2298 = _2296 ? _2282 : _2297;
    assign _2292 = _260[111:104];
    assign _2290 = 4'b1101;
    assign _2289 = _2277[3:0];
    assign _2291 = _2289 == _2290;
    assign _2293 = _2291 ? _2282 : _2292;
    assign _2287 = _260[119:112];
    assign _2285 = 4'b1110;
    assign _2284 = _2277[3:0];
    assign _2286 = _2284 == _2285;
    assign _2288 = _2286 ? _2282 : _2287;
    assign _19 = host_pkt_wdata;
    assign _1625 = _1621 ? _19 : _1624;
    assign _20 = _1625;
    always @(posedge _449) begin
        if (_447)
            _1624 <= _1563;
        else
            _1624 <= _20;
    end
    assign f_pkt_pd1 = g_byte;
    assign _1967 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _22 = _1967;
    always @(posedge _449) begin
        if (_447)
            f_pkt_wd1 <= _1563;
        else
            f_pkt_wd1 <= _22;
    end
    assign f_pkt_pd0 = g_byte_0;
    assign _2267 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _24 = _2267;
    always @(posedge _449) begin
        if (_447)
            f_pkt_wd0 <= _1563;
        else
            f_pkt_wd0 <= _24;
    end
    always @* begin
        case (_1944)
        0:
            _2282 <= f_pkt_wd0;
        1:
            _2282 <= f_pkt_wd1;
        2:
            _2282 <= _1624;
        default:
            _2282 <= _1624;
        endcase
    end
    assign _2281 = _260[127:120];
    assign _2279 = 4'b1111;
    assign _2278 = _2277[3:0];
    assign _2280 = _2278 == _2279;
    assign _2283 = _2280 ? _2282 : _2281;
    assign _2359 = { _2283,
                     _2288,
                     _2293,
                     _2298,
                     _2303,
                     _2308,
                     _2313,
                     _2318,
                     _2323,
                     _2328,
                     _2333,
                     _2338,
                     _2343,
                     _2348,
                     _2353,
                     _2358 };
    assign _2360 = f_store_we ? _17 : _2359;
    assign _2361 = f_store_we | f_rmw_go;
    assign _2415 = f_pkt_g0 | f_pkt_g1;
    assign _2426 = _2415 | f_pkt_gh;
    assign _2362 = f_fetch_rd | f_sweeping;
    assign _2427 = _2362 | _2426;
    assign _2442 = _2427 | _2441;
    assign _2461 = f_pf_n[1:0];
    assign _2460 = f_beat_r[1:0];
    assign _2462 = _1925 ? _2461 : _2460;
    assign f_beat = { gnd,
                      _2462 };
    assign _2464 = f_beat[1:0];
    assign _2465 = { _1538,
                     _2464 };
    assign _2458 = f_sw_cnt[12:4];
    assign _29 = host_rec_waddr;
    assign _2451 = f_pf_n[1:0];
    assign _2452 = { f_pf_loc,
                     _2451 };
    assign _2450 = _2449[12:4];
    assign _2453 = _2441 ? _2452 : _2450;
    assign _2454 = f_store_we ? _29 : _2453;
    assign _2459 = f_sweeping ? _2458 : _2454;
    assign _2466 = f_fetch_rd ? _2465 : _2459;
    assign _2470 = { _1952,
                     _2252 };
    assign _2497 = _2473 ? _2496 : _2476;
    assign _35 = _2497;
    always @(posedge _449) begin
        if (_447)
            _2476 <= _1563;
        else
            _2476 <= _35;
    end
    assign _2552 = 3'b001;
    assign _2553 = _2551 ? _2552 : _2524;
    assign _2522 = 3'b100;
    assign _2521 = 3'b010;
    assign _2523 = f_lane0_out ? _2522 : _2521;
    assign _2524 = _2517 ? _2523 : _2520;
    assign _2554 = _2151 ? _2553 : _2524;
    assign _2556 = _2502 ? _1406 : _2554;
    assign _2558 = _2500 ? _1406 : _2556;
    assign _38 = _2558;
    always @(posedge _449) begin
        if (_447)
            _2520 <= _1406;
        else
            _2520 <= _38;
    end
    assign _2621 = { _904,
                     _907,
                     _910,
                     _913,
                     gnd,
                     _2520 };
    assign _2614 = _2612 ? _2552 : _2585;
    assign _2584 = f_lane1_out ? _2522 : _2521;
    assign _2585 = _2578 ? _2584 : _2581;
    assign _2615 = _1812 ? _2614 : _2585;
    assign _2617 = _2563 ? _1406 : _2615;
    assign _2619 = _2561 ? _1406 : _2617;
    assign _39 = _2619;
    always @(posedge _449) begin
        if (_447)
            _2581 <= _1406;
        else
            _2581 <= _39;
    end
    assign _2620 = { _918,
                     _921,
                     _928,
                     _935,
                     gnd,
                     _2581 };
    assign _2622 = { _2620,
                     _2621 };
    assign _2650 = 8'b00000001;
    assign _2651 = _2645 + _2650;
    assign _2647 = _2645 == _1561;
    assign _2648 = ~ _2647;
    assign _2639 = ~ g_rx_push_0;
    assign _2636 = _2228 == _1406;
    assign _2637 = ~ _2636;
    assign _2633 = _1972 | _904;
    assign _2630 = ~ _2195;
    assign _2631 = _2500 & _2630;
    assign _2632 = _2631 & _423;
    assign _2634 = _2632 & _2633;
    assign _2638 = _2634 & _2637;
    assign _2640 = _2638 & _2639;
    assign _2629 = _2625 & _2628;
    assign _2641 = _2629 | _2640;
    assign _2642 = _2641 | _76;
    assign _2649 = _2642 & _2648;
    assign _2652 = _2649 ? _2651 : _2645;
    assign _2654 = _46 ? _1563 : _2652;
    assign _41 = _2654;
    always @(posedge _449) begin
        if (_447)
            _2645 <= _1563;
        else
            _2645 <= _41;
    end
    assign _2690 = _2684 + _2650;
    assign _2686 = _2684 == _1561;
    assign _2687 = ~ _2686;
    assign _2678 = ~ g_rx_push;
    assign _2675 = _1889 == _1406;
    assign _2676 = ~ _2675;
    assign _2672 = _1630 | _918;
    assign _2669 = ~ _1856;
    assign _2670 = _2561 & _2669;
    assign _2671 = _2670 & _366;
    assign _2673 = _2671 & _2672;
    assign _2677 = _2673 & _2676;
    assign _2679 = _2677 & _2678;
    assign _2628 = _370 ? _2627 : _881;
    assign _2667 = _2664 & _2628;
    assign _2668 = _2666 | _2667;
    assign _2680 = _2668 | _2679;
    assign _2681 = _2680 | _75;
    assign _2688 = _2681 & _2687;
    assign _2691 = _2688 ? _2690 : _2684;
    assign _2693 = _46 ? _1563 : _2691;
    assign _42 = _2693;
    always @(posedge _449) begin
        if (_447)
            _2684 <= _1563;
        else
            _2684 <= _42;
    end
    assign _2760 = _2754 + _2650;
    assign _2756 = _2754 == _1561;
    assign _2757 = ~ _2756;
    assign _2750 = _2747 & _881;
    assign _2751 = _2749 | _2750;
    assign _2758 = _2751 & _2757;
    assign _2761 = _2758 ? _2760 : _2754;
    assign _2763 = _46 ? _1563 : _2761;
    assign _43 = _2763;
    always @(posedge _449) begin
        if (_447)
            _2754 <= _1563;
        else
            _2754 <= _43;
    end
    assign _2775 = _2769 + _2650;
    assign _2771 = _2769 == _1561;
    assign _2772 = ~ _2771;
    assign _2773 = _2766 & _2772;
    assign _2776 = _2773 ? _2775 : _2769;
    assign _2778 = _46 ? _1563 : _2776;
    assign _44 = _2778;
    always @(posedge _449) begin
        if (_447)
            _2769 <= _1563;
        else
            _2769 <= _44;
    end
    assign _2791 = _2785 + _2650;
    assign _2787 = _2785 == _1561;
    assign _2788 = ~ _2787;
    assign _2789 = _2782 & _2788;
    assign _2792 = _2789 ? _2791 : _2785;
    assign _46 = host_drop_clear;
    assign _2794 = _46 ? _1563 : _2792;
    assign _47 = _2794;
    always @(posedge _449) begin
        if (_447)
            _2785 <= _1563;
        else
            _2785 <= _47;
    end
    assign _2795 = { _2785,
                     _2769,
                     _2754,
                     _2684,
                     _2645 };
    assign _2849 = 1'b1;
    assign _2811 = f_act_en & _2810;
    assign _2845 = _2811 & _2844;
    assign _2850 = _2845 ? _2849 : _2848;
    assign _2852 = _64 ? _1398 : _2850;
    assign _49 = _2852;
    always @(posedge _449) begin
        if (_447)
            _2848 <= _1398;
        else
            _2848 <= _49;
    end
    assign _2856 = { _2398,
                     _2372 };
    assign _2917 = _2913 ? _2905 : _2916;
    assign _2919 = _64 ? _1406 : _2917;
    assign _54 = _2919;
    always @(posedge _449) begin
        if (_447)
            _2916 <= _1406;
        else
            _2916 <= _54;
    end
    assign _2912 = ~ _2911;
    assign _2902 = _2859 ? _2552 : _2521;
    assign _2898 = 3'b011;
    assign _2899 = _2872 ? _2898 : _2522;
    assign _2903 = _2867 ? _2902 : _2899;
    assign _2894 = 3'b101;
    assign _2893 = 3'b110;
    assign _2895 = _2886 ? _2894 : _2893;
    assign _2892 = 3'b111;
    assign _2896 = _2888 ? _2895 : _2892;
    assign _2904 = _2882 ? _2903 : _2896;
    assign _2887 = _238 & _370;
    assign _2883 = _430 | _62;
    assign _2884 = _2883 | _60;
    assign _2885 = _2884 | _272;
    assign _2886 = f_sweeping & _2885;
    assign _2888 = _2886 | _2887;
    assign _2889 = _2888 | _1617;
    assign _2878 = f_image_valid & _2877;
    assign _2879 = ~ _2878;
    assign _2880 = _464 & _2879;
    assign _2870 = _57[1:1];
    assign _2871 = _2870 & _2398;
    assign _57 = host_lane_we;
    assign _2868 = _57[0:0];
    assign _2869 = _2868 & _2372;
    assign _2872 = _2869 | _2871;
    assign _2881 = _2872 | _2880;
    assign _58 = _1534;
    always @(posedge _449) begin
        if (_447)
            _1547 <= _1398;
        else
            _1547 <= _58;
    end
    assign _2864 = _1534 | _1547;
    assign _2863 = _62 & _1588;
    assign _2865 = _2863 & _2864;
    assign _2861 = ~ _1588;
    assign _60 = host_cov_re;
    assign _62 = host_cov_we;
    assign _2860 = _62 | _60;
    assign _2862 = _2860 & _2861;
    assign _2866 = _2862 | _2865;
    assign _2858 = ~ _1588;
    assign _2857 = _430 | _427;
    assign _2859 = _2857 & _2858;
    assign _2867 = _2859 | _2866;
    assign _2882 = _2867 | _2881;
    assign _2890 = _2882 | _2889;
    assign _2905 = _2890 ? _2904 : _1406;
    assign _2907 = _2905 == _1406;
    assign _2908 = ~ _2907;
    assign _2913 = _2908 & _2912;
    assign _2921 = _2913 ? _2849 : _2911;
    assign _64 = host_err_clear;
    assign _2923 = _64 ? _1398 : _2921;
    assign _65 = _2923;
    always @(posedge _449) begin
        if (_447)
            _2911 <= _1398;
        else
            _2911 <= _65;
    end
    assign _67 = _1539;
    always @(posedge _449) begin
        if (_447)
            _1542 <= _1605;
        else
            _1542 <= _67;
    end
    assign _1539 = { _1538,
                     f_winner };
    assign _2780 = _1539 == _1542;
    assign _2781 = ~ _2780;
    assign _2924 = ~ _1534;
    assign _2925 = _1531 & _2924;
    assign _68 = _2925;
    always @(posedge _449) begin
        if (_447)
            _1534 <= _1398;
        else
            _1534 <= _68;
    end
    assign _70 = host_cover_en;
    assign _1531 = _1530 & _70;
    assign _2779 = _1531 & _1534;
    assign _2782 = _2779 & _2781;
    assign _2932 = _2782 ? _2849 : _2930;
    assign _2934 = _2927 ? _1398 : _2932;
    assign _71 = _2934;
    always @(posedge _449) begin
        if (_447)
            _2930 <= _1398;
        else
            _2930 <= _71;
    end
    assign _2766 = _307 & _2765;
    assign _2939 = _2766 ? _2849 : _2937;
    assign _2941 = _2927 ? _1398 : _2939;
    assign _73 = _2941;
    always @(posedge _449) begin
        if (_447)
            _2937 <= _1398;
        else
            _2937 <= _73;
    end
    assign _2942 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _2942;
    assign _75 = f_pkt_drop1;
    assign _2944 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _2944;
    assign _76 = f_pkt_drop0;
    assign _2951 = _76 | _75;
    assign _2949 = _371 & _2627;
    assign _2748 = ~ _2747;
    assign _2741 = f_eng_wait & f_eng_push;
    assign _2749 = _2741 & _2748;
    assign _2665 = ~ _2664;
    assign _2661 = _2657 & _2660;
    assign _2666 = _2661 & _2665;
    assign _2946 = _2666 | _2749;
    assign _77 = _2946;
    assign _2947 = f_rx_push & _881;
    assign _2948 = _2947 | _77;
    assign _2950 = _2948 | _2949;
    assign _2952 = _2950 | _2951;
    assign _2957 = _2952 ? _2849 : _2955;
    assign _2959 = _2927 ? _1398 : _2957;
    assign _78 = _2959;
    always @(posedge _449) begin
        if (_447)
            _2955 <= _1398;
        else
            _2955 <= _78;
    end
    assign _2964 = _2802[61:61];
    assign _2963 = _611[61:61];
    assign _2965 = _1925 ? _2964 : _2963;
    assign _2966 = f_entry_now & _2965;
    assign _2971 = _2966 ? _2849 : _2969;
    assign _82 = host_irq_ack;
    assign _2973 = _82 ? _1398 : _2971;
    assign _2975 = _2927 ? _1398 : _2973;
    assign _83 = _2975;
    always @(posedge _449) begin
        if (_447)
            _2969 <= _1398;
        else
            _2969 <= _83;
    end
    assign _3004 = f_policy == _3003;
    assign _3006 = _3004 ? _2849 : _2962;
    assign _3002 = f_policy == _3808;
    assign _3008 = _3002 ? _2849 : _3006;
    assign _3009 = f_viol_now ? _3008 : _2962;
    assign _3010 = _1530 ? _2962 : _3009;
    assign _2977 = _472 == _1555;
    assign _3011 = _2977 ? _3010 : _2962;
    assign _3013 = _2927 ? _1398 : _3011;
    assign _84 = _3013;
    always @(posedge _449) begin
        if (_447)
            _2962 <= _1398;
        else
            _2962 <= _84;
    end
    assign _3028 = ~ _3027;
    assign _86 = host_tx_wm;
    assign _3021 = { gnd,
                     _86 };
    assign _3022 = _3021 < _372;
    assign _3023 = ~ _3022;
    assign _88 = host_tx_wm_en;
    assign _3024 = _88 & _3023;
    assign _3016 = 5'b00001;
    assign _3014 = 5'b00000;
    assign _90 = host_rx_wm;
    assign _3015 = _90 == _3014;
    assign _3017 = _3015 ? _3016 : _90;
    assign _3018 = { gnd,
                     _3017 };
    assign _3019 = f_rx_rc < _3018;
    assign _3020 = ~ _3019;
    assign _3025 = _3020 | _3024;
    assign _3029 = _3025 | _3028;
    assign _3030 = _3029 | _2962;
    assign _3031 = _3030 | _2969;
    assign _93 = ram_cov_rdata;
    assign _3034 = 32'b00000000000000000000000000000000;
    assign _3032 = ~ f_sweeping;
    assign _3033 = _1588 & _3032;
    assign _3035 = _3033 ? _93 : _3034;
    assign _3585 = _3040 == _2892;
    assign _3586 = _3037 & _3585;
    assign _3583 = 56'b00000000000000000000000000000000000000000000000000000000;
    always @(posedge _449) begin
        if (_447)
            _3587 <= _3583;
        else
            if (_3586)
                _3587 <= _114;
    end
    assign _3579 = _3040 == _2893;
    assign _3580 = _3037 & _3579;
    always @(posedge _449) begin
        if (_447)
            _3581 <= _3583;
        else
            if (_3580)
                _3581 <= _114;
    end
    assign _3573 = _3040 == _2894;
    assign _3574 = _3037 & _3573;
    always @(posedge _449) begin
        if (_447)
            _3575 <= _3583;
        else
            if (_3574)
                _3575 <= _114;
    end
    assign _3567 = _3040 == _2522;
    assign _3568 = _3037 & _3567;
    always @(posedge _449) begin
        if (_447)
            _3569 <= _3583;
        else
            if (_3568)
                _3569 <= _114;
    end
    assign _3561 = _3040 == _2898;
    assign _3562 = _3037 & _3561;
    always @(posedge _449) begin
        if (_447)
            _3563 <= _3583;
        else
            if (_3562)
                _3563 <= _114;
    end
    assign _3555 = _3040 == _2521;
    assign _3556 = _3037 & _3555;
    always @(posedge _449) begin
        if (_447)
            _3557 <= _3583;
        else
            if (_3556)
                _3557 <= _114;
    end
    assign _3549 = _3040 == _2552;
    assign _3550 = _3037 & _3549;
    always @(posedge _449) begin
        if (_447)
            _3551 <= _3583;
        else
            if (_3550)
                _3551 <= _114;
    end
    assign _3042 = _3040 + _2552;
    assign _3043 = _3037 ? _3042 : _3040;
    assign _96 = _3043;
    always @(posedge _449) begin
        if (_447)
            _3040 <= _1406;
        else
            _3040 <= _96;
    end
    assign _3543 = _3040 == _1406;
    assign _3544 = _3037 & _3543;
    assign _3514 = _1538[5:0];
    assign _3512 = _3403 - _3508;
    assign _3051 = 29'b11111111111111111111111111111;
    assign _3050 = 29'b00000000000000000000000000000;
    assign _3053 = 29'b00000000000000000000000000001;
    assign _3054 = ts_hi_m1 + _3053;
    assign _3047 = ts_reg[2:0];
    assign _3049 = _3047 == _2892;
    assign _3055 = _3049 ? _3054 : ts_hi_m1;
    assign _97 = _3055;
    always @(posedge _449) begin
        if (_447)
            ts_hi_m1 <= _3051;
        else
            ts_hi_m1 <= _97;
    end
    assign _3510 = ts_reg[31:3];
    assign _3073 = _3060 + _2552;
    assign _3069 = _3060 == _2892;
    assign _3070 = ~ _3069;
    assign _3067 = _989[0:0];
    assign _3071 = _3067 & _3070;
    assign _3074 = _3071 ? _3073 : _3060;
    assign _3064 = _989[0:0];
    assign _3065 = ~ _3064;
    assign _3062 = f_changed[0:0];
    assign _3061 = f_chg_now[0:0];
    assign _3063 = _3061 & _3062;
    assign _3066 = _3063 & _3065;
    assign _3076 = _3066 ? _2552 : _3074;
    assign _3057 = _472 == _1554;
    assign _3077 = _3057 ? _3076 : _3060;
    assign _98 = _3077;
    always @(posedge _449) begin
        if (_447)
            _3060 <= _1406;
        else
            _3060 <= _98;
    end
    assign _3501 = _989[0:0];
    assign _3503 = _3501 ? _3060 : _1406;
    assign _3094 = _3081 + _2552;
    assign _3090 = _3081 == _2892;
    assign _3091 = ~ _3090;
    assign _3088 = _989[1:1];
    assign _3092 = _3088 & _3091;
    assign _3095 = _3092 ? _3094 : _3081;
    assign _3085 = _989[1:1];
    assign _3086 = ~ _3085;
    assign _3083 = f_changed[1:1];
    assign _3082 = f_chg_now[1:1];
    assign _3084 = _3082 & _3083;
    assign _3087 = _3084 & _3086;
    assign _3097 = _3087 ? _2552 : _3095;
    assign _3078 = _472 == _1554;
    assign _3098 = _3078 ? _3097 : _3081;
    assign _99 = _3098;
    always @(posedge _449) begin
        if (_447)
            _3081 <= _1406;
        else
            _3081 <= _99;
    end
    assign _3498 = _989[1:1];
    assign _3500 = _3498 ? _3081 : _1406;
    assign _3504 = _3460 ? _3503 : _3500;
    assign _3115 = _3102 + _2552;
    assign _3111 = _3102 == _2892;
    assign _3112 = ~ _3111;
    assign _3109 = _989[2:2];
    assign _3113 = _3109 & _3112;
    assign _3116 = _3113 ? _3115 : _3102;
    assign _3106 = _989[2:2];
    assign _3107 = ~ _3106;
    assign _3104 = f_changed[2:2];
    assign _3103 = f_chg_now[2:2];
    assign _3105 = _3103 & _3104;
    assign _3108 = _3105 & _3107;
    assign _3118 = _3108 ? _2552 : _3116;
    assign _3099 = _472 == _1554;
    assign _3119 = _3099 ? _3118 : _3102;
    assign _100 = _3119;
    always @(posedge _449) begin
        if (_447)
            _3102 <= _1406;
        else
            _3102 <= _100;
    end
    assign _3494 = _989[2:2];
    assign _3496 = _3494 ? _3102 : _1406;
    assign _3136 = _3123 + _2552;
    assign _3132 = _3123 == _2892;
    assign _3133 = ~ _3132;
    assign _3130 = _989[3:3];
    assign _3134 = _3130 & _3133;
    assign _3137 = _3134 ? _3136 : _3123;
    assign _3127 = _989[3:3];
    assign _3128 = ~ _3127;
    assign _3125 = f_changed[3:3];
    assign _3124 = f_chg_now[3:3];
    assign _3126 = _3124 & _3125;
    assign _3129 = _3126 & _3128;
    assign _3139 = _3129 ? _2552 : _3137;
    assign _3120 = _472 == _1554;
    assign _3140 = _3120 ? _3139 : _3123;
    assign _101 = _3140;
    always @(posedge _449) begin
        if (_447)
            _3123 <= _1406;
        else
            _3123 <= _101;
    end
    assign _3491 = _989[3:3];
    assign _3493 = _3491 ? _3123 : _1406;
    assign _3497 = _3463 ? _3496 : _3493;
    assign _3505 = _3462 ? _3504 : _3497;
    assign _3157 = _3144 + _2552;
    assign _3153 = _3144 == _2892;
    assign _3154 = ~ _3153;
    assign _3151 = _989[4:4];
    assign _3155 = _3151 & _3154;
    assign _3158 = _3155 ? _3157 : _3144;
    assign _3148 = _989[4:4];
    assign _3149 = ~ _3148;
    assign _3146 = f_changed[4:4];
    assign _3145 = f_chg_now[4:4];
    assign _3147 = _3145 & _3146;
    assign _3150 = _3147 & _3149;
    assign _3160 = _3150 ? _2552 : _3158;
    assign _3141 = _472 == _1554;
    assign _3161 = _3141 ? _3160 : _3144;
    assign _102 = _3161;
    always @(posedge _449) begin
        if (_447)
            _3144 <= _1406;
        else
            _3144 <= _102;
    end
    assign _3486 = _989[4:4];
    assign _3488 = _3486 ? _3144 : _1406;
    assign _3178 = _3165 + _2552;
    assign _3174 = _3165 == _2892;
    assign _3175 = ~ _3174;
    assign _3172 = _989[5:5];
    assign _3176 = _3172 & _3175;
    assign _3179 = _3176 ? _3178 : _3165;
    assign _3169 = _989[5:5];
    assign _3170 = ~ _3169;
    assign _3167 = f_changed[5:5];
    assign _3166 = f_chg_now[5:5];
    assign _3168 = _3166 & _3167;
    assign _3171 = _3168 & _3170;
    assign _3181 = _3171 ? _2552 : _3179;
    assign _3162 = _472 == _1554;
    assign _3182 = _3162 ? _3181 : _3165;
    assign _103 = _3182;
    always @(posedge _449) begin
        if (_447)
            _3165 <= _1406;
        else
            _3165 <= _103;
    end
    assign _3483 = _989[5:5];
    assign _3485 = _3483 ? _3165 : _1406;
    assign _3489 = _3467 ? _3488 : _3485;
    assign _3199 = _3186 + _2552;
    assign _3195 = _3186 == _2892;
    assign _3196 = ~ _3195;
    assign _3193 = _989[6:6];
    assign _3197 = _3193 & _3196;
    assign _3200 = _3197 ? _3199 : _3186;
    assign _3190 = _989[6:6];
    assign _3191 = ~ _3190;
    assign _3188 = f_changed[6:6];
    assign _3187 = f_chg_now[6:6];
    assign _3189 = _3187 & _3188;
    assign _3192 = _3189 & _3191;
    assign _3202 = _3192 ? _2552 : _3200;
    assign _3183 = _472 == _1554;
    assign _3203 = _3183 ? _3202 : _3186;
    assign _104 = _3203;
    always @(posedge _449) begin
        if (_447)
            _3186 <= _1406;
        else
            _3186 <= _104;
    end
    assign _3479 = _989[6:6];
    assign _3481 = _3479 ? _3186 : _1406;
    assign _3220 = _3207 + _2552;
    assign _3216 = _3207 == _2892;
    assign _3217 = ~ _3216;
    assign _3214 = _989[7:7];
    assign _3218 = _3214 & _3217;
    assign _3221 = _3218 ? _3220 : _3207;
    assign _3211 = _989[7:7];
    assign _3212 = ~ _3211;
    assign _3209 = f_changed[7:7];
    assign _3208 = f_chg_now[7:7];
    assign _3210 = _3208 & _3209;
    assign _3213 = _3210 & _3212;
    assign _3223 = _3213 ? _2552 : _3221;
    assign _3204 = _472 == _1554;
    assign _3224 = _3204 ? _3223 : _3207;
    assign _105 = _3224;
    always @(posedge _449) begin
        if (_447)
            _3207 <= _1406;
        else
            _3207 <= _105;
    end
    assign _3476 = _989[7:7];
    assign _3478 = _3476 ? _3207 : _1406;
    assign _3482 = _3470 ? _3481 : _3478;
    assign _3490 = _3469 ? _3489 : _3482;
    assign _3506 = _3466 ? _3505 : _3490;
    assign _3471 = _1033[7:7];
    assign _3470 = _1033[6:6];
    assign _3472 = _3470 | _3471;
    assign _3468 = _1033[5:5];
    assign _3467 = _1033[4:4];
    assign _3469 = _3467 | _3468;
    assign _3473 = _3469 | _3472;
    assign _3464 = _1033[3:3];
    assign _3463 = _1033[2:2];
    assign _3465 = _3463 | _3464;
    assign _3461 = _1033[1:1];
    assign _3460 = _1033[0:0];
    assign _3462 = _3460 | _3461;
    assign _3466 = _3462 | _3465;
    assign _3474 = _3466 | _3473;
    assign _3507 = _3474 ? _3506 : _1406;
    assign _3242 = _3229 + _2552;
    assign _3238 = _3229 == _2892;
    assign _3239 = ~ _3238;
    assign _3236 = f_changed[0:0];
    assign _3240 = _3236 & _3239;
    assign _3243 = _3240 ? _3242 : _3229;
    assign _3233 = f_changed[0:0];
    assign _3234 = ~ _3233;
    assign _3232 = f_chg_now[0:0];
    assign _3235 = _3232 & _3234;
    assign _3245 = _3235 ? _2552 : _3243;
    assign _3226 = _472 == _1555;
    assign _3231 = _3226 ? _1406 : _3229;
    assign _3225 = _472 == _1554;
    assign _3246 = _3225 ? _3245 : _3231;
    assign _106 = _3246;
    always @(posedge _449) begin
        if (_447)
            _3229 <= _1406;
        else
            _3229 <= _106;
    end
    assign _3449 = f_watch[0:0];
    assign _3448 = f_changed[0:0];
    assign _3450 = _3448 & _3449;
    assign _3452 = _3450 ? _3229 : _1406;
    assign _3264 = _3251 + _2552;
    assign _3260 = _3251 == _2892;
    assign _3261 = ~ _3260;
    assign _3258 = f_changed[1:1];
    assign _3262 = _3258 & _3261;
    assign _3265 = _3262 ? _3264 : _3251;
    assign _3255 = f_changed[1:1];
    assign _3256 = ~ _3255;
    assign _3254 = f_chg_now[1:1];
    assign _3257 = _3254 & _3256;
    assign _3267 = _3257 ? _2552 : _3265;
    assign _3248 = _472 == _1555;
    assign _3253 = _3248 ? _1406 : _3251;
    assign _3247 = _472 == _1554;
    assign _3268 = _3247 ? _3267 : _3253;
    assign _107 = _3268;
    always @(posedge _449) begin
        if (_447)
            _3251 <= _1406;
        else
            _3251 <= _107;
    end
    assign _3444 = f_watch[1:1];
    assign _3443 = f_changed[1:1];
    assign _3445 = _3443 & _3444;
    assign _3447 = _3445 ? _3251 : _1406;
    assign _3453 = _3447 < _3452;
    assign _3454 = _3453 ? _3452 : _3447;
    assign _3286 = _3273 + _2552;
    assign _3282 = _3273 == _2892;
    assign _3283 = ~ _3282;
    assign _3280 = f_changed[2:2];
    assign _3284 = _3280 & _3283;
    assign _3287 = _3284 ? _3286 : _3273;
    assign _3277 = f_changed[2:2];
    assign _3278 = ~ _3277;
    assign _3276 = f_chg_now[2:2];
    assign _3279 = _3276 & _3278;
    assign _3289 = _3279 ? _2552 : _3287;
    assign _3270 = _472 == _1555;
    assign _3275 = _3270 ? _1406 : _3273;
    assign _3269 = _472 == _1554;
    assign _3290 = _3269 ? _3289 : _3275;
    assign _108 = _3290;
    always @(posedge _449) begin
        if (_447)
            _3273 <= _1406;
        else
            _3273 <= _108;
    end
    assign _3437 = f_watch[2:2];
    assign _3436 = f_changed[2:2];
    assign _3438 = _3436 & _3437;
    assign _3440 = _3438 ? _3273 : _1406;
    assign _3308 = _3295 + _2552;
    assign _3304 = _3295 == _2892;
    assign _3305 = ~ _3304;
    assign _3302 = f_changed[3:3];
    assign _3306 = _3302 & _3305;
    assign _3309 = _3306 ? _3308 : _3295;
    assign _3299 = f_changed[3:3];
    assign _3300 = ~ _3299;
    assign _3298 = f_chg_now[3:3];
    assign _3301 = _3298 & _3300;
    assign _3311 = _3301 ? _2552 : _3309;
    assign _3292 = _472 == _1555;
    assign _3297 = _3292 ? _1406 : _3295;
    assign _3291 = _472 == _1554;
    assign _3312 = _3291 ? _3311 : _3297;
    assign _109 = _3312;
    always @(posedge _449) begin
        if (_447)
            _3295 <= _1406;
        else
            _3295 <= _109;
    end
    assign _3432 = f_watch[3:3];
    assign _3431 = f_changed[3:3];
    assign _3433 = _3431 & _3432;
    assign _3435 = _3433 ? _3295 : _1406;
    assign _3441 = _3435 < _3440;
    assign _3442 = _3441 ? _3440 : _3435;
    assign _3455 = _3442 < _3454;
    assign _3456 = _3455 ? _3454 : _3442;
    assign _3330 = _3317 + _2552;
    assign _3326 = _3317 == _2892;
    assign _3327 = ~ _3326;
    assign _3324 = f_changed[4:4];
    assign _3328 = _3324 & _3327;
    assign _3331 = _3328 ? _3330 : _3317;
    assign _3321 = f_changed[4:4];
    assign _3322 = ~ _3321;
    assign _3320 = f_chg_now[4:4];
    assign _3323 = _3320 & _3322;
    assign _3333 = _3323 ? _2552 : _3331;
    assign _3314 = _472 == _1555;
    assign _3319 = _3314 ? _1406 : _3317;
    assign _3313 = _472 == _1554;
    assign _3334 = _3313 ? _3333 : _3319;
    assign _110 = _3334;
    always @(posedge _449) begin
        if (_447)
            _3317 <= _1406;
        else
            _3317 <= _110;
    end
    assign _3423 = f_watch[4:4];
    assign _3422 = f_changed[4:4];
    assign _3424 = _3422 & _3423;
    assign _3426 = _3424 ? _3317 : _1406;
    assign _3352 = _3339 + _2552;
    assign _3348 = _3339 == _2892;
    assign _3349 = ~ _3348;
    assign _3346 = f_changed[5:5];
    assign _3350 = _3346 & _3349;
    assign _3353 = _3350 ? _3352 : _3339;
    assign _3343 = f_changed[5:5];
    assign _3344 = ~ _3343;
    assign _3342 = f_chg_now[5:5];
    assign _3345 = _3342 & _3344;
    assign _3355 = _3345 ? _2552 : _3353;
    assign _3336 = _472 == _1555;
    assign _3341 = _3336 ? _1406 : _3339;
    assign _3335 = _472 == _1554;
    assign _3356 = _3335 ? _3355 : _3341;
    assign _111 = _3356;
    always @(posedge _449) begin
        if (_447)
            _3339 <= _1406;
        else
            _3339 <= _111;
    end
    assign _3418 = f_watch[5:5];
    assign _3417 = f_changed[5:5];
    assign _3419 = _3417 & _3418;
    assign _3421 = _3419 ? _3339 : _1406;
    assign _3427 = _3421 < _3426;
    assign _3428 = _3427 ? _3426 : _3421;
    assign _3374 = _3361 + _2552;
    assign _3370 = _3361 == _2892;
    assign _3371 = ~ _3370;
    assign _3368 = f_changed[6:6];
    assign _3372 = _3368 & _3371;
    assign _3375 = _3372 ? _3374 : _3361;
    assign _3365 = f_changed[6:6];
    assign _3366 = ~ _3365;
    assign _3364 = f_chg_now[6:6];
    assign _3367 = _3364 & _3366;
    assign _3377 = _3367 ? _2552 : _3375;
    assign _3358 = _472 == _1555;
    assign _3363 = _3358 ? _1406 : _3361;
    assign _3357 = _472 == _1554;
    assign _3378 = _3357 ? _3377 : _3363;
    assign _112 = _3378;
    always @(posedge _449) begin
        if (_447)
            _3361 <= _1406;
        else
            _3361 <= _112;
    end
    assign _3411 = f_watch[6:6];
    assign _3410 = f_changed[6:6];
    assign _3412 = _3410 & _3411;
    assign _3414 = _3412 ? _3361 : _1406;
    assign _3396 = _3383 + _2552;
    assign _3392 = _3383 == _2892;
    assign _3393 = ~ _3392;
    assign _3390 = f_changed[7:7];
    assign _3394 = _3390 & _3393;
    assign _3397 = _3394 ? _3396 : _3383;
    assign _3387 = f_changed[7:7];
    assign _3388 = ~ _3387;
    assign _3386 = f_chg_now[7:7];
    assign _3389 = _3386 & _3388;
    assign _3399 = _3389 ? _2552 : _3397;
    assign _3380 = _472 == _1555;
    assign _3385 = _3380 ? _1406 : _3383;
    assign _3379 = _472 == _1554;
    assign _3400 = _3379 ? _3399 : _3385;
    assign _113 = _3400;
    always @(posedge _449) begin
        if (_447)
            _3383 <= _1406;
        else
            _3383 <= _113;
    end
    assign _3406 = f_watch[7:7];
    assign _3405 = f_changed[7:7];
    assign _3407 = _3405 & _3406;
    assign _3409 = _3407 ? _3383 : _1406;
    assign _3415 = _3409 < _3414;
    assign _3416 = _3415 ? _3414 : _3409;
    assign _3429 = _3416 < _3428;
    assign _3430 = _3429 ? _3428 : _3416;
    assign _3457 = _3430 < _3456;
    assign _3458 = _3457 ? _3456 : _3430;
    assign _3459 = f_unexp_now ? _3458 : _1406;
    assign _3508 = f_amb_now ? _3507 : _3459;
    assign _3403 = ts_reg[2:0];
    assign _3509 = _3403 < _3508;
    assign _3511 = _3509 ? ts_hi_m1 : _3510;
    assign _3513 = { _3511,
                     _3512 };
    assign _3402 = _1538[6:6];
    assign _3518 = { _1550,
                     _3402,
                     _3513,
                     _3514,
                     _3517,
                     f_pins_s };
    always @(posedge _449) begin
        if (_447)
            _3521 <= _3583;
        else
            _3521 <= _3518;
    end
    assign _114 = _3521;
    always @(posedge _449) begin
        if (_447)
            _3545 <= _3583;
        else
            if (_3544)
                _3545 <= _114;
    end
    assign _3538 = _3536 + _2552;
    assign _3528 = _115 + _2350;
    assign _3526 = _115 - _2350;
    assign _3529 = _3037 ? _3528 : _3526;
    assign _2765 = _115 == _2315;
    assign _3036 = ~ _2765;
    assign _3037 = _307 & _3036;
    assign _3524 = _3037 ^ _3523;
    assign _3530 = _3524 ? _3529 : _115;
    always @(posedge _449) begin
        if (_447)
            _3533 <= _2355;
        else
            _3533 <= _3530;
    end
    assign _115 = _3533;
    assign _3027 = _115 == _2355;
    assign _3522 = ~ _3027;
    assign _117 = host_vlog_pop;
    assign _3523 = _117 & _3522;
    assign _3539 = _3523 ? _3538 : _3536;
    assign _118 = _3539;
    always @(posedge _449) begin
        if (_447)
            _3536 <= _1406;
        else
            _3536 <= _118;
    end
    always @* begin
        case (_3536)
        0:
            _3588 <= _3545;
        1:
            _3588 <= _3551;
        2:
            _3588 <= _3557;
        3:
            _3588 <= _3563;
        4:
            _3588 <= _3569;
        5:
            _3588 <= _3575;
        6:
            _3588 <= _3581;
        default:
            _3588 <= _3587;
        endcase
    end
    assign _3800 = 5'b11111;
    assign _3801 = _121 == _3800;
    assign _3802 = _3594 & _3801;
    always @(posedge _449) begin
        if (_447)
            _3803 <= _1563;
        else
            if (_3802)
                _3803 <= _310;
    end
    assign _3794 = 5'b11110;
    assign _3795 = _121 == _3794;
    assign _3796 = _3594 & _3795;
    always @(posedge _449) begin
        if (_447)
            _3797 <= _1563;
        else
            if (_3796)
                _3797 <= _310;
    end
    assign _3788 = 5'b11101;
    assign _3789 = _121 == _3788;
    assign _3790 = _3594 & _3789;
    always @(posedge _449) begin
        if (_447)
            _3791 <= _1563;
        else
            if (_3790)
                _3791 <= _310;
    end
    assign _3782 = 5'b11100;
    assign _3783 = _121 == _3782;
    assign _3784 = _3594 & _3783;
    always @(posedge _449) begin
        if (_447)
            _3785 <= _1563;
        else
            if (_3784)
                _3785 <= _310;
    end
    assign _3776 = 5'b11011;
    assign _3777 = _121 == _3776;
    assign _3778 = _3594 & _3777;
    always @(posedge _449) begin
        if (_447)
            _3779 <= _1563;
        else
            if (_3778)
                _3779 <= _310;
    end
    assign _3770 = 5'b11010;
    assign _3771 = _121 == _3770;
    assign _3772 = _3594 & _3771;
    always @(posedge _449) begin
        if (_447)
            _3773 <= _1563;
        else
            if (_3772)
                _3773 <= _310;
    end
    assign _3764 = 5'b11001;
    assign _3765 = _121 == _3764;
    assign _3766 = _3594 & _3765;
    always @(posedge _449) begin
        if (_447)
            _3767 <= _1563;
        else
            if (_3766)
                _3767 <= _310;
    end
    assign _3758 = 5'b11000;
    assign _3759 = _121 == _3758;
    assign _3760 = _3594 & _3759;
    always @(posedge _449) begin
        if (_447)
            _3761 <= _1563;
        else
            if (_3760)
                _3761 <= _310;
    end
    assign _3752 = 5'b10111;
    assign _3753 = _121 == _3752;
    assign _3754 = _3594 & _3753;
    always @(posedge _449) begin
        if (_447)
            _3755 <= _1563;
        else
            if (_3754)
                _3755 <= _310;
    end
    assign _3746 = 5'b10110;
    assign _3747 = _121 == _3746;
    assign _3748 = _3594 & _3747;
    always @(posedge _449) begin
        if (_447)
            _3749 <= _1563;
        else
            if (_3748)
                _3749 <= _310;
    end
    assign _3740 = 5'b10101;
    assign _3741 = _121 == _3740;
    assign _3742 = _3594 & _3741;
    always @(posedge _449) begin
        if (_447)
            _3743 <= _1563;
        else
            if (_3742)
                _3743 <= _310;
    end
    assign _3734 = 5'b10100;
    assign _3735 = _121 == _3734;
    assign _3736 = _3594 & _3735;
    always @(posedge _449) begin
        if (_447)
            _3737 <= _1563;
        else
            if (_3736)
                _3737 <= _310;
    end
    assign _3728 = 5'b10011;
    assign _3729 = _121 == _3728;
    assign _3730 = _3594 & _3729;
    always @(posedge _449) begin
        if (_447)
            _3731 <= _1563;
        else
            if (_3730)
                _3731 <= _310;
    end
    assign _3722 = 5'b10010;
    assign _3723 = _121 == _3722;
    assign _3724 = _3594 & _3723;
    always @(posedge _449) begin
        if (_447)
            _3725 <= _1563;
        else
            if (_3724)
                _3725 <= _310;
    end
    assign _3716 = 5'b10001;
    assign _3717 = _121 == _3716;
    assign _3718 = _3594 & _3717;
    always @(posedge _449) begin
        if (_447)
            _3719 <= _1563;
        else
            if (_3718)
                _3719 <= _310;
    end
    assign _3710 = 5'b10000;
    assign _3711 = _121 == _3710;
    assign _3712 = _3594 & _3711;
    always @(posedge _449) begin
        if (_447)
            _3713 <= _1563;
        else
            if (_3712)
                _3713 <= _310;
    end
    assign _3704 = 5'b01111;
    assign _3705 = _121 == _3704;
    assign _3706 = _3594 & _3705;
    always @(posedge _449) begin
        if (_447)
            _3707 <= _1563;
        else
            if (_3706)
                _3707 <= _310;
    end
    assign _3698 = 5'b01110;
    assign _3699 = _121 == _3698;
    assign _3700 = _3594 & _3699;
    always @(posedge _449) begin
        if (_447)
            _3701 <= _1563;
        else
            if (_3700)
                _3701 <= _310;
    end
    assign _3692 = 5'b01101;
    assign _3693 = _121 == _3692;
    assign _3694 = _3594 & _3693;
    always @(posedge _449) begin
        if (_447)
            _3695 <= _1563;
        else
            if (_3694)
                _3695 <= _310;
    end
    assign _3686 = 5'b01100;
    assign _3687 = _121 == _3686;
    assign _3688 = _3594 & _3687;
    always @(posedge _449) begin
        if (_447)
            _3689 <= _1563;
        else
            if (_3688)
                _3689 <= _310;
    end
    assign _3680 = 5'b01011;
    assign _3681 = _121 == _3680;
    assign _3682 = _3594 & _3681;
    always @(posedge _449) begin
        if (_447)
            _3683 <= _1563;
        else
            if (_3682)
                _3683 <= _310;
    end
    assign _3674 = 5'b01010;
    assign _3675 = _121 == _3674;
    assign _3676 = _3594 & _3675;
    always @(posedge _449) begin
        if (_447)
            _3677 <= _1563;
        else
            if (_3676)
                _3677 <= _310;
    end
    assign _3668 = 5'b01001;
    assign _3669 = _121 == _3668;
    assign _3670 = _3594 & _3669;
    always @(posedge _449) begin
        if (_447)
            _3671 <= _1563;
        else
            if (_3670)
                _3671 <= _310;
    end
    assign _3662 = 5'b01000;
    assign _3663 = _121 == _3662;
    assign _3664 = _3594 & _3663;
    always @(posedge _449) begin
        if (_447)
            _3665 <= _1563;
        else
            if (_3664)
                _3665 <= _310;
    end
    assign _3656 = 5'b00111;
    assign _3657 = _121 == _3656;
    assign _3658 = _3594 & _3657;
    always @(posedge _449) begin
        if (_447)
            _3659 <= _1563;
        else
            if (_3658)
                _3659 <= _310;
    end
    assign _3650 = 5'b00110;
    assign _3651 = _121 == _3650;
    assign _3652 = _3594 & _3651;
    always @(posedge _449) begin
        if (_447)
            _3653 <= _1563;
        else
            if (_3652)
                _3653 <= _310;
    end
    assign _3644 = 5'b00101;
    assign _3645 = _121 == _3644;
    assign _3646 = _3594 & _3645;
    always @(posedge _449) begin
        if (_447)
            _3647 <= _1563;
        else
            if (_3646)
                _3647 <= _310;
    end
    assign _3638 = 5'b00100;
    assign _3639 = _121 == _3638;
    assign _3640 = _3594 & _3639;
    always @(posedge _449) begin
        if (_447)
            _3641 <= _1563;
        else
            if (_3640)
                _3641 <= _310;
    end
    assign _3632 = 5'b00011;
    assign _3633 = _121 == _3632;
    assign _3634 = _3594 & _3633;
    always @(posedge _449) begin
        if (_447)
            _3635 <= _1563;
        else
            if (_3634)
                _3635 <= _310;
    end
    assign _3626 = 5'b00010;
    assign _3627 = _121 == _3626;
    assign _3628 = _3594 & _3627;
    always @(posedge _449) begin
        if (_447)
            _3629 <= _1563;
        else
            if (_3628)
                _3629 <= _310;
    end
    assign _3621 = _121 == _3016;
    assign _3622 = _3594 & _3621;
    always @(posedge _449) begin
        if (_447)
            _3623 <= _1563;
        else
            if (_3622)
                _3623 <= _310;
    end
    assign _3601 = f_rx_rc[4:0];
    assign _3602 = _3600 + _3601;
    assign _3596 = _121 + _3016;
    assign _3597 = _3594 ? _3596 : _121;
    assign _3603 = _308 ? _3602 : _3597;
    always @(posedge _449) begin
        if (_447)
            _3606 <= _3014;
        else
            _3606 <= _3603;
    end
    assign _121 = _3606;
    assign _3615 = _121 == _3014;
    assign _3616 = _3594 & _3615;
    always @(posedge _449) begin
        if (_447)
            _3617 <= _1563;
        else
            if (_3616)
                _3617 <= _310;
    end
    assign _3610 = _3600 + _3016;
    assign _3611 = _3608 ? _3610 : _3600;
    assign _122 = _3611;
    always @(posedge _449) begin
        if (_447)
            _3600 <= _3014;
        else
            _3600 <= _122;
    end
    always @* begin
        case (_3600)
        0:
            _3804 <= _3617;
        1:
            _3804 <= _3623;
        2:
            _3804 <= _3629;
        3:
            _3804 <= _3635;
        4:
            _3804 <= _3641;
        5:
            _3804 <= _3647;
        6:
            _3804 <= _3653;
        7:
            _3804 <= _3659;
        8:
            _3804 <= _3665;
        9:
            _3804 <= _3671;
        10:
            _3804 <= _3677;
        11:
            _3804 <= _3683;
        12:
            _3804 <= _3689;
        13:
            _3804 <= _3695;
        14:
            _3804 <= _3701;
        15:
            _3804 <= _3707;
        16:
            _3804 <= _3713;
        17:
            _3804 <= _3719;
        18:
            _3804 <= _3725;
        19:
            _3804 <= _3731;
        20:
            _3804 <= _3737;
        21:
            _3804 <= _3743;
        22:
            _3804 <= _3749;
        23:
            _3804 <= _3755;
        24:
            _3804 <= _3761;
        25:
            _3804 <= _3767;
        26:
            _3804 <= _3773;
        27:
            _3804 <= _3779;
        28:
            _3804 <= _3785;
        29:
            _3804 <= _3791;
        30:
            _3804 <= _3797;
        default:
            _3804 <= _3803;
        endcase
    end
    assign _3805 = 32'b00000000000000000000000000000001;
    assign _3806 = ts_reg + _3805;
    assign _126 = _3806;
    always @(posedge _449) begin
        if (_447)
            ts_reg <= _3034;
        else
            ts_reg <= _126;
    end
    assign _3808 = 2'b00;
    assign _3515 = { _2991,
                     f_unexp_now };
    assign _3517 = f_amb_now ? _3808 : _3515;
    always @(posedge _449) begin
        if (_447)
            _3809 <= _3808;
        else
            _3809 <= _3517;
    end
    always @(posedge _449) begin
        if (_447)
            _3812 <= _1398;
        else
            _3812 <= f_viol_now;
    end
    always @(posedge _449) begin
        if (_447)
            _3815 <= _3808;
        else
            _3815 <= f_winner;
    end
    always @(posedge _449) begin
        if (_447)
            _3818 <= _1398;
        else
            _3818 <= _1530;
    end
    assign _3819 = _611[60:60];
    assign _3820 = f_in_eval & _3819;
    assign _3821 = ~ _1588;
    assign _3972 = _139 & _3971;
    assign _3973 = ~ _3972;
    assign _3846 = _2802[23:16];
    assign _3845 = _611[23:16];
    assign _3847 = _1925 ? _3846 : _3845;
    assign _3843 = _1023[86:79];
    assign _3842 = _1013[86:79];
    assign _3841 = _1003[86:79];
    assign _3840 = _488[86:79];
    always @* begin
        case (f_winner)
        0:
            _3844 <= _3840;
        1:
            _3844 <= _3841;
        2:
            _3844 <= _3842;
        default:
            _3844 <= _3843;
        endcase
    end
    assign _3848 = f_entry_now ? _3847 : _3844;
    assign _3849 = _3848 & f_a_mask;
    assign _3838 = ~ f_a_mask;
    assign _3839 = f_poe & _3838;
    assign _3850 = _3839 | _3849;
    assign _3890 = _3850 | _3889;
    assign _3891 = _3825 ? _3890 : f_poe;
    assign _3893 = _457 ? _1563 : _3891;
    assign _3895 = _2927 ? _1563 : _3893;
    assign _136 = _3895;
    always @(posedge _449) begin
        if (_447)
            f_poe <= _1563;
        else
            f_poe <= _136;
    end
    assign _3974 = f_poe & _3973;
    assign _139 = host_open_drain;
    assign _6384 = ~ _139;
    assign _3969 = f_lane1_out & _3963;
    assign _3968 = ~ f_lane1_out;
    assign _3966 = ~ f_lane0_out;
    assign _3967 = _3966 & _3963;
    assign _3965 = f_lane0_out & _3963;
    assign _3964 = ~ f_lane0_out;
    assign _3963 = f_pout[0:0];
    assign _3962 = _467[2:0];
    always @* begin
        case (_3962)
        0:
            _3970 <= _3963;
        1:
            _3970 <= f_lane0_out;
        2:
            _3970 <= _3964;
        3:
            _3970 <= _3965;
        4:
            _3970 <= _3967;
        5:
            _3970 <= f_lane1_out;
        6:
            _3970 <= _3968;
        default:
            _3970 <= _3969;
        endcase
    end
    assign _3960 = f_lane1_out & _3954;
    assign _3959 = ~ f_lane1_out;
    assign _3957 = ~ f_lane0_out;
    assign _3958 = _3957 & _3954;
    assign _3956 = f_lane0_out & _3954;
    assign _3955 = ~ f_lane0_out;
    assign _3954 = f_pout[1:1];
    assign _3953 = _467[5:3];
    always @* begin
        case (_3953)
        0:
            _3961 <= _3954;
        1:
            _3961 <= f_lane0_out;
        2:
            _3961 <= _3955;
        3:
            _3961 <= _3956;
        4:
            _3961 <= _3958;
        5:
            _3961 <= f_lane1_out;
        6:
            _3961 <= _3959;
        default:
            _3961 <= _3960;
        endcase
    end
    assign _3951 = f_lane1_out & _3945;
    assign _3950 = ~ f_lane1_out;
    assign _3948 = ~ f_lane0_out;
    assign _3949 = _3948 & _3945;
    assign _3947 = f_lane0_out & _3945;
    assign _3946 = ~ f_lane0_out;
    assign _3945 = f_pout[2:2];
    assign _3944 = _467[8:6];
    always @* begin
        case (_3944)
        0:
            _3952 <= _3945;
        1:
            _3952 <= f_lane0_out;
        2:
            _3952 <= _3946;
        3:
            _3952 <= _3947;
        4:
            _3952 <= _3949;
        5:
            _3952 <= f_lane1_out;
        6:
            _3952 <= _3950;
        default:
            _3952 <= _3951;
        endcase
    end
    assign _3942 = f_lane1_out & _3936;
    assign _3941 = ~ f_lane1_out;
    assign _3939 = ~ f_lane0_out;
    assign _3940 = _3939 & _3936;
    assign _3938 = f_lane0_out & _3936;
    assign _3937 = ~ f_lane0_out;
    assign _3936 = f_pout[3:3];
    assign _3935 = _467[11:9];
    always @* begin
        case (_3935)
        0:
            _3943 <= _3936;
        1:
            _3943 <= f_lane0_out;
        2:
            _3943 <= _3937;
        3:
            _3943 <= _3938;
        4:
            _3943 <= _3940;
        5:
            _3943 <= f_lane1_out;
        6:
            _3943 <= _3941;
        default:
            _3943 <= _3942;
        endcase
    end
    assign _3933 = f_lane1_out & _3927;
    assign _3932 = ~ f_lane1_out;
    assign _3930 = ~ f_lane0_out;
    assign _3931 = _3930 & _3927;
    assign _3929 = f_lane0_out & _3927;
    assign _3928 = ~ f_lane0_out;
    assign _3927 = f_pout[4:4];
    assign _3926 = _467[14:12];
    always @* begin
        case (_3926)
        0:
            _3934 <= _3927;
        1:
            _3934 <= f_lane0_out;
        2:
            _3934 <= _3928;
        3:
            _3934 <= _3929;
        4:
            _3934 <= _3931;
        5:
            _3934 <= f_lane1_out;
        6:
            _3934 <= _3932;
        default:
            _3934 <= _3933;
        endcase
    end
    assign _3924 = f_lane1_out & _3918;
    assign _3923 = ~ f_lane1_out;
    assign _3921 = ~ f_lane0_out;
    assign _3922 = _3921 & _3918;
    assign _3920 = f_lane0_out & _3918;
    assign _3919 = ~ f_lane0_out;
    assign _3918 = f_pout[5:5];
    assign _3917 = _467[17:15];
    always @* begin
        case (_3917)
        0:
            _3925 <= _3918;
        1:
            _3925 <= f_lane0_out;
        2:
            _3925 <= _3919;
        3:
            _3925 <= _3920;
        4:
            _3925 <= _3922;
        5:
            _3925 <= f_lane1_out;
        6:
            _3925 <= _3923;
        default:
            _3925 <= _3924;
        endcase
    end
    assign _3915 = f_lane1_out & _3909;
    assign _3914 = ~ f_lane1_out;
    assign _3912 = ~ f_lane0_out;
    assign _3913 = _3912 & _3909;
    assign _3911 = f_lane0_out & _3909;
    assign _3910 = ~ f_lane0_out;
    assign _3909 = f_pout[6:6];
    assign _3908 = _467[20:18];
    always @* begin
        case (_3908)
        0:
            _3916 <= _3909;
        1:
            _3916 <= f_lane0_out;
        2:
            _3916 <= _3910;
        3:
            _3916 <= _3911;
        4:
            _3916 <= _3913;
        5:
            _3916 <= f_lane1_out;
        6:
            _3916 <= _3914;
        default:
            _3916 <= _3915;
        endcase
    end
    assign _3906 = f_lane1_out & _3900;
    assign _3905 = ~ f_lane1_out;
    assign _3903 = ~ f_lane0_out;
    assign _3904 = _3903 & _3900;
    assign _3902 = f_lane0_out & _3900;
    assign _3901 = ~ f_lane0_out;
    assign _6375 = _6374[3:0];
    assign _6377 = { _6375,
                     _2355 };
    assign _6371 = _6370[5:0];
    assign _6373 = { _6371,
                     _3808 };
    assign _6367 = f_tx_sr[6:0];
    assign _6369 = { _6367,
                     _1398 };
    assign _6366 = f_w_tx_pin[0:0];
    assign _6370 = _6366 ? _6369 : f_tx_sr;
    assign _6365 = f_w_tx_pin[1:1];
    assign _6374 = _6365 ? _6373 : _6370;
    assign _6364 = f_w_tx_pin[2:2];
    assign _6378 = _6364 ? _6377 : _6374;
    assign _6379 = _6378 & _3889;
    assign _3885 = _3884[3:0];
    assign _3887 = { _3885,
                     _2355 };
    assign _3881 = _3880[5:0];
    assign _3883 = { _3881,
                     _3808 };
    assign _3877 = _3876[6:0];
    assign _3879 = { _3877,
                     _1398 };
    assign _3874 = 8'b00001111;
    assign _3873 = 8'b00000011;
    always @* begin
        case (_3871)
        0:
            _3876 <= _2650;
        1:
            _3876 <= _3873;
        2:
            _3876 <= _3874;
        default:
            _3876 <= _1561;
        endcase
    end
    assign _3866 = f_w_tx_pin[0:0];
    assign _3880 = _3866 ? _3879 : _3876;
    assign _3865 = f_w_tx_pin[1:1];
    assign _3884 = _3865 ? _3883 : _3880;
    assign _3864 = f_w_tx_pin[2:2];
    assign _3888 = _3864 ? _3887 : _3884;
    assign _3851 = ~ f_entry_now;
    assign f_a_tx_en = _3851 & _3856;
    assign _3889 = f_a_tx_en ? _3888 : _1563;
    assign _6362 = ~ _3889;
    assign _6357 = _2802[15:8];
    assign _6356 = _611[15:8];
    assign _6358 = _1925 ? _6357 : _6356;
    assign _6354 = _1023[78:71];
    assign _6353 = _1013[78:71];
    assign _6352 = _1003[78:71];
    assign _6351 = _488[78:71];
    always @* begin
        case (f_winner)
        0:
            _6355 <= _6351;
        1:
            _6355 <= _6352;
        2:
            _6355 <= _6353;
        default:
            _6355 <= _6354;
        endcase
    end
    assign _6359 = f_entry_now ? _6358 : _6355;
    assign _6360 = _6359 & f_a_mask;
    assign _3835 = _2802[7:0];
    assign _3834 = _611[7:0];
    assign _3836 = _1925 ? _3835 : _3834;
    assign _3832 = _1023[70:63];
    assign _3831 = _1013[70:63];
    assign _3830 = _1003[70:63];
    assign _3829 = _488[70:63];
    always @* begin
        case (f_winner)
        0:
            _3833 <= _3829;
        1:
            _3833 <= _3830;
        2:
            _3833 <= _3831;
        default:
            _3833 <= _3832;
        endcase
    end
    assign f_a_mask = f_entry_now ? _3836 : _3833;
    assign _6349 = ~ f_a_mask;
    assign _6350 = f_pout & _6349;
    assign _6361 = _6350 | _6360;
    assign _6363 = _6361 & _6362;
    assign _6380 = _6363 | _6379;
    assign _3823 = _941 == _3808;
    assign f_drive = _3823 | _943;
    assign _3825 = f_act_en & f_drive;
    assign _6381 = _3825 ? _6380 : f_pout;
    assign _2875 = { gnd,
                     _442 };
    assign _2876 = _2875 < _1611;
    assign _2873 = { gnd,
                     _149 };
    assign _2874 = _2873 < _1611;
    assign _2877 = _2874 & _2876;
    assign _141 = host_crc_expect;
    assign _6342 = 32'b11111111111111111111111111111111;
    assign _4086 = 32'b11101101101110001000001100100000;
    assign _4084 = _4078[31:1];
    assign _4085 = { _1398,
                     _4084 };
    assign _4087 = _4085 ^ _4086;
    assign _4081 = _4078[31:1];
    assign _4082 = { _1398,
                     _4081 };
    assign _4074 = _4068[31:1];
    assign _4075 = { _1398,
                     _4074 };
    assign _4077 = _4075 ^ _4086;
    assign _4071 = _4068[31:1];
    assign _4072 = { _1398,
                     _4071 };
    assign _4064 = _4058[31:1];
    assign _4065 = { _1398,
                     _4064 };
    assign _4067 = _4065 ^ _4086;
    assign _4061 = _4058[31:1];
    assign _4062 = { _1398,
                     _4061 };
    assign _4054 = _4048[31:1];
    assign _4055 = { _1398,
                     _4054 };
    assign _4057 = _4055 ^ _4086;
    assign _4051 = _4048[31:1];
    assign _4052 = { _1398,
                     _4051 };
    assign _4044 = _4038[31:1];
    assign _4045 = { _1398,
                     _4044 };
    assign _4047 = _4045 ^ _4086;
    assign _4041 = _4038[31:1];
    assign _4042 = { _1398,
                     _4041 };
    assign _4034 = _4028[31:1];
    assign _4035 = { _1398,
                     _4034 };
    assign _4037 = _4035 ^ _4086;
    assign _4031 = _4028[31:1];
    assign _4032 = { _1398,
                     _4031 };
    assign _4024 = _4018[31:1];
    assign _4025 = { _1398,
                     _4024 };
    assign _4027 = _4025 ^ _4086;
    assign _4021 = _4018[31:1];
    assign _4022 = { _1398,
                     _4021 };
    assign _4014 = _4008[31:1];
    assign _4015 = { _1398,
                     _4014 };
    assign _4017 = _4015 ^ _4086;
    assign _4011 = _4008[31:1];
    assign _4012 = { _1398,
                     _4011 };
    assign _4005 = _260[127:120];
    assign _4004 = _260[119:112];
    assign _4003 = _260[111:104];
    assign _4002 = _260[103:96];
    assign _4001 = _260[95:88];
    assign _4000 = _260[87:80];
    assign _3999 = _260[79:72];
    assign _3998 = _260[71:64];
    assign _3997 = _260[63:56];
    assign _3996 = _260[55:48];
    assign _3995 = _260[47:40];
    assign _3994 = _260[39:32];
    assign _3993 = _260[31:24];
    assign _3992 = _260[23:16];
    assign _3991 = _260[15:8];
    assign _3990 = _260[7:0];
    assign _3987 = 14'b00000000000001;
    assign _3988 = f_sw_cnt - _3987;
    assign _3989 = _3988[3:0];
    always @* begin
        case (_3989)
        0:
            _4006 <= _3990;
        1:
            _4006 <= _3991;
        2:
            _4006 <= _3992;
        3:
            _4006 <= _3993;
        4:
            _4006 <= _3994;
        5:
            _4006 <= _3995;
        6:
            _4006 <= _3996;
        7:
            _4006 <= _3997;
        8:
            _4006 <= _3998;
        9:
            _4006 <= _3999;
        10:
            _4006 <= _4000;
        11:
            _4006 <= _4001;
        12:
            _4006 <= _4002;
        13:
            _4006 <= _4003;
        14:
            _4006 <= _4004;
        default:
            _4006 <= _4005;
        endcase
    end
    assign _3986 = 24'b000000000000000000000000;
    assign _4007 = { _3986,
                     _4006 };
    assign _3983 = 14'b00000000000000;
    assign _3984 = f_sw_cnt == _3983;
    assign _3985 = ~ _3984;
    assign _4089 = _3985 ? _4088 : _3982;
    assign _3982 = _3977 ? _6342 : _3980;
    assign _4090 = f_sweeping ? _4089 : _3982;
    assign _142 = _4090;
    always @(posedge _449) begin
        if (_447)
            _3980 <= _6342;
        else
            _3980 <= _142;
    end
    assign _4008 = _3980 ^ _4007;
    assign _4009 = _4008[0:0];
    assign _4018 = _4009 ? _4017 : _4012;
    assign _4019 = _4018[0:0];
    assign _4028 = _4019 ? _4027 : _4022;
    assign _4029 = _4028[0:0];
    assign _4038 = _4029 ? _4037 : _4032;
    assign _4039 = _4038[0:0];
    assign _4048 = _4039 ? _4047 : _4042;
    assign _4049 = _4048[0:0];
    assign _4058 = _4049 ? _4057 : _4052;
    assign _4059 = _4058[0:0];
    assign _4068 = _4059 ? _4067 : _4062;
    assign _4069 = _4068[0:0];
    assign _4078 = _4069 ? _4077 : _4072;
    assign _4079 = _4078[0:0];
    assign _4088 = _4079 ? _4087 : _4082;
    assign _6343 = _4088 ^ _6342;
    assign f_sw_match = _6343 == _141;
    assign _6345 = f_sw_last ? f_sw_match : _6341;
    assign _6347 = _6329 ? _1398 : _6345;
    assign _6336 = f_store_we | _145;
    assign _6337 = _6336 | f_spec_we;
    assign _6339 = _6337 ? _1398 : f_image_valid;
    assign _6341 = _3977 ? _1398 : _6339;
    assign _4094 = f_sw_cnt + _3987;
    assign _4092 = _3977 ? _3983 : f_sw_cnt;
    assign _4095 = f_sweeping ? _4094 : _4092;
    assign _143 = _4095;
    always @(posedge _449) begin
        if (_447)
            f_sw_cnt <= _3983;
        else
            f_sw_cnt <= _143;
    end
    assign f_sw_last = f_sw_cnt == _1613;
    assign _6332 = f_sw_last ? _1398 : _6325;
    assign _145 = host_crc_expect_we;
    assign _6326 = _464 | _430;
    assign _6327 = _6326 | _145;
    assign _6328 = _6327 | f_spec_we;
    assign _6329 = f_sweeping & _6328;
    assign _6334 = _6329 ? _1398 : _6332;
    assign _3976 = ~ f_sweeping;
    assign _6318 = f_entry_now ? _1555 : _472;
    assign _6314 = _6249 ? _1554 : _472;
    assign _3003 = 2'b11;
    assign _6305 = f_policy == _3003;
    assign _6307 = _6305 ? _3808 : _472;
    assign _6304 = f_policy == _1555;
    assign _6309 = _6304 ? _1554 : _6307;
    assign _6303 = f_policy == _3808;
    assign _6311 = _6303 ? _3808 : _6309;
    assign _6312 = f_viol_now ? _6311 : _472;
    assign _1525 = f_chgmask3 & f_multi_eff;
    assign _1527 = _1525 == _1563;
    assign _1518 = _1473 == _1395;
    assign _1513 = 16'b0000000000000000;
    assign _1514 = _1473 == _1513;
    assign _1515 = _1514 & _1495;
    assign _1512 = _1449 == _1469;
    assign _1516 = _1512 | _1515;
    assign _1519 = _1448 ? _1518 : _1516;
    assign _1509 = _970[3:0];
    assign _1511 = _1509 == _2355;
    assign _1520 = _1511 | _1519;
    assign _1507 = _1473 == _1395;
    assign _1503 = _1473 == _1513;
    assign _1504 = _1503 & _1495;
    assign _1501 = _1449 == _1469;
    assign _1505 = _1501 | _1504;
    assign _1508 = _1448 ? _1507 : _1505;
    assign _1499 = _1460 == _1395;
    assign _1494 = { _1413,
                     f_adjage3 };
    assign _1495 = _1446 < _1494;
    assign _1492 = _1460 == _1513;
    assign _1496 = _1492 & _1495;
    assign _1490 = _1449 == _1457;
    assign _1497 = _1490 | _1496;
    assign _1500 = _1448 ? _1499 : _1497;
    assign _1489 = _1023[104:103];
    always @* begin
        case (_1489)
        0:
            _1521 <= vdd;
        1:
            _1521 <= _1500;
        2:
            _1521 <= _1508;
        default:
            _1521 <= _1520;
        endcase
    end
    assign _1488 = ~ _943;
    assign _1522 = _1488 | _1521;
    assign _1473 = _1023[57:42];
    assign _1475 = _1473 == _1395;
    assign _1468 = 17'b00000000000000000;
    assign _1464 = _1343[57:42];
    assign _1465 = { gnd,
                     _1464 };
    assign _1466 = _1465 + _1453;
    always @(posedge _449) begin
        if (_447)
            _1469 <= _1468;
        else
            _1469 <= _1466;
    end
    assign _1470 = _1469 < _1449;
    assign _1471 = ~ _1470;
    assign _1460 = _1023[41:26];
    assign _1462 = _1460 == _1513;
    assign _1453 = { _3983,
                     _1382 };
    assign _1450 = _1343[41:26];
    assign _1451 = { gnd,
                     _1450 };
    assign _1454 = _1451 + _1453;
    always @(posedge _449) begin
        if (_447)
            _1457 <= _1468;
        else
            _1457 <= _1454;
    end
    assign _1449 = { gnd,
                     _1446 };
    assign _1458 = _1449 < _1457;
    assign _1459 = ~ _1458;
    assign _1463 = _1459 | _1462;
    assign _1472 = _1463 & _1471;
    assign _1388 = _1023[25:24];
    always @* begin
        case (_1388)
        0:
            _1446 <= f_clk0;
        1:
            _1446 <= _535;
        2:
            _1446 <= _538;
        default:
            _1446 <= _538;
        endcase
    end
    assign _1448 = _1446 == _1395;
    assign _1476 = _1448 ? _1475 : _1472;
    assign _1440 = f_changed_all & f_chgmask3;
    assign _1442 = _1440 == _1563;
    assign _1443 = ~ _1442;
    assign _1439 = f_chgmask3 == _1563;
    assign _1444 = _1439 | _1443;
    assign _1433 = _1023[7:0];
    assign _1431 = _1023[15:8];
    assign _1432 = f_pins_s ^ _1431;
    assign _1434 = _1432 & _1433;
    assign _1436 = _1434 == _1563;
    assign _1428 = 7'b1111111;
    assign _1429 = _1025 == _1428;
    assign _1430 = ~ _1429;
    assign _1437 = _1430 & _1436;
    assign _1445 = _1437 & _1444;
    assign _1477 = _1445 & _1476;
    assign _1487 = _1477 & _1486;
    assign _1523 = _1487 & _1522;
    assign _1524 = f_in_eval & _1523;
    assign _1528 = _1524 & _1527;
    assign f_fire3 = _1528 & _1042;
    assign _992 = f_chgmask0 & f_multi_eff;
    assign _994 = _992 == _1563;
    assign _980 = _850 == _1395;
    assign _976 = _850 == _1513;
    assign _977 = _976 & _954;
    assign _974 = _543 == _846;
    assign _978 = _974 | _977;
    assign _981 = _541 ? _980 : _978;
    assign _971 = _970[3:0];
    assign _973 = _971 == _2355;
    assign _982 = _973 | _981;
    assign _966 = _850 == _1395;
    assign _962 = _850 == _1513;
    assign _963 = _962 & _954;
    assign _960 = _543 == _846;
    assign _964 = _960 | _963;
    assign _967 = _541 ? _966 : _964;
    assign _958 = _837 == _1395;
    assign _953 = { _1413,
                    f_adjage0 };
    assign _954 = _539 < _953;
    assign _948 = _837 == _1513;
    assign _955 = _948 & _954;
    assign _946 = _543 == _834;
    assign _956 = _946 | _955;
    assign _959 = _541 ? _958 : _956;
    assign _945 = _488[104:103];
    always @* begin
        case (_945)
        0:
            _983 <= vdd;
        1:
            _983 <= _959;
        2:
            _983 <= _967;
        default:
            _983 <= _982;
        endcase
    end
    assign _944 = ~ _943;
    assign _984 = _944 | _983;
    assign _850 = _488[57:42];
    assign _852 = _850 == _1395;
    assign _841 = _589[57:42];
    assign _842 = { gnd,
                    _841 };
    assign _843 = _842 + _830;
    always @(posedge _449) begin
        if (_447)
            _846 <= _1468;
        else
            _846 <= _843;
    end
    assign _847 = _846 < _543;
    assign _848 = ~ _847;
    assign _837 = _488[41:26];
    assign _839 = _837 == _1513;
    assign _830 = { _3983,
                    _829 };
    assign _590 = _589[41:26];
    assign _591 = { gnd,
                    _590 };
    assign _831 = _591 + _830;
    always @(posedge _449) begin
        if (_447)
            _834 <= _1468;
        else
            _834 <= _831;
    end
    assign _543 = { gnd,
                    _539 };
    assign _835 = _543 < _834;
    assign _836 = ~ _835;
    assign _840 = _836 | _839;
    assign _849 = _840 & _848;
    assign _529 = _488[25:24];
    always @* begin
        case (_529)
        0:
            _539 <= f_clk0;
        1:
            _539 <= _535;
        2:
            _539 <= _538;
        default:
            _539 <= _538;
        endcase
    end
    assign _541 = _539 == _1395;
    assign _853 = _541 ? _852 : _849;
    assign _523 = f_changed_all & f_chgmask0;
    assign _525 = _523 == _1563;
    assign _526 = ~ _525;
    assign _509 = f_chgmask0 == _1563;
    assign _527 = _509 | _526;
    assign _502 = _488[7:0];
    assign _500 = _488[15:8];
    assign _501 = f_pins_s ^ _500;
    assign _503 = _501 & _502;
    assign _505 = _503 == _1563;
    assign _476 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    assign _6293 = f_beat_r == _2522;
    assign _6294 = _6293 ? _260 : _477;
    assign _6285 = f_beat_r + _2552;
    assign _6287 = _1925 ? _1406 : _6285;
    assign _6281 = _6249 ? _1406 : f_beat_r;
    assign _6276 = f_policy == _1555;
    assign _6278 = _6276 ? _1406 : f_beat_r;
    assign _2994 = f_changed_all & f_watch;
    assign _2996 = _2994 == _1563;
    assign _2997 = ~ _2996;
    assign _2992 = ~ _1530;
    assign _2993 = f_in_eval & _2992;
    assign f_unexp_now = _2993 & _2997;
    assign _4099 = ~ f_amb_now;
    assign _4100 = _2991 & _4099;
    assign _4102 = _4100 ? _2849 : _4098;
    assign _4103 = _1530 ? _4098 : _4102;
    assign _4098 = f_act_en ? _1398 : _2989;
    assign _4096 = _472 == _1555;
    assign _4104 = _4096 ? _4103 : _4098;
    assign _146 = _4104;
    always @(posedge _449) begin
        if (_447)
            _2989 <= _1398;
        else
            _2989 <= _146;
    end
    assign _2990 = ~ _2989;
    assign _6270 = { _1413,
                     _4963 };
    assign _6266 = 16'b0000000000000001;
    assign _6267 = f_clk0 + _6266;
    assign _6263 = f_clk0 == _1395;
    assign _6264 = ~ _6263;
    assign _6265 = f_tick & _6264;
    assign _6268 = _6265 ? _6267 : f_clk0;
    assign _6260 = f_a_rst[0:0];
    assign _2705 = f_pf_got == _2898;
    assign _2706 = _2705 & f_pf_infl;
    assign _2703 = f_pf_got[2:2];
    assign _2707 = _2703 | _2706;
    assign _1924 = f_pf_loc == _1538;
    assign _4161 = _4160 ? _4156 : f_pf_loc;
    assign _147 = _4161;
    always @(posedge _449) begin
        if (_447)
            f_pf_loc <= _1550;
        else
            f_pf_loc <= _147;
    end
    assign _4153 = _4135 ? _490 : _1005;
    assign _4152 = _4138 ? _1015 : _1025;
    assign _4154 = _4149 ? _4153 : _4152;
    assign _4150 = _4138 | _4140;
    assign _4149 = _4135 | _4136;
    assign _4151 = _4149 | _4150;
    assign _4155 = _4151 ? _4154 : _1025;
    assign _4146 = _4111 ? _490 : _1005;
    assign _4145 = _4124 ? _1015 : _1025;
    assign _4147 = _4142 ? _4146 : _4145;
    assign _4143 = _4124 | _4131;
    assign _4142 = _4111 | _4117;
    assign _4144 = _4142 | _4143;
    assign _4148 = _4144 ? _4147 : _1025;
    assign _1481 = _1023[62:62];
    assign _1480 = _1478 == _2355;
    assign _1482 = _1480 & _1481;
    assign _1483 = _1482 & f_tx_last;
    assign _1484 = ~ _1483;
    assign _1478 = _1023[61:58];
    always @* begin
        case (_1478)
        0:
            _1485 <= _1484;
        1:
            _1485 <= _869;
        2:
            _1485 <= _873;
        3:
            _1485 <= _877;
        4:
            _1485 <= f_tx_empty;
        5:
            _1485 <= _881;
        6:
            _1485 <= f_flag6;
        7:
            _1485 <= _899;
        8:
            _1485 <= _904;
        9:
            _1485 <= _907;
        10:
            _1485 <= _910;
        11:
            _1485 <= _913;
        12:
            _1485 <= _918;
        13:
            _1485 <= _921;
        14:
            _1485 <= _932;
        default:
            _1485 <= _935;
        endcase
    end
    assign _1486 = _1485 ^ _1481;
    assign _4140 = _4131 & _1486;
    assign _4138 = _4124 & _1289;
    assign _4136 = _4117 & _1143;
    assign _858 = _488[62:62];
    assign _857 = _855 == _2355;
    assign _859 = _857 & _858;
    assign _863 = _859 & f_tx_last;
    assign _864 = ~ _863;
    assign _855 = _488[61:58];
    always @* begin
        case (_855)
        0:
            _936 <= _864;
        1:
            _936 <= _869;
        2:
            _936 <= _873;
        3:
            _936 <= _877;
        4:
            _936 <= f_tx_empty;
        5:
            _936 <= _881;
        6:
            _936 <= f_flag6;
        7:
            _936 <= _899;
        8:
            _936 <= _904;
        9:
            _936 <= _907;
        10:
            _936 <= _910;
        11:
            _936 <= _913;
        12:
            _936 <= _918;
        13:
            _936 <= _921;
        14:
            _936 <= _932;
        default:
            _936 <= _935;
        endcase
    end
    assign _937 = _936 ^ _858;
    assign _4135 = _4111 & _937;
    assign _4137 = _4135 | _4136;
    assign _4139 = _4137 | _4138;
    assign _4141 = _4139 | _4140;
    assign _4156 = _4141 ? _4155 : _4148;
    assign _4157 = _4156 == f_pf_loc;
    assign _4158 = ~ _4157;
    assign _4134 = ~ f_pf_on;
    assign _4159 = _4134 | _4158;
    assign _4129 = _1025 == _1538;
    assign _4130 = ~ _4129;
    assign _4127 = _1025 == _1428;
    assign _4128 = ~ _4127;
    assign _4131 = _4128 & _4130;
    assign _4122 = _1015 == _1538;
    assign _4123 = ~ _4122;
    assign _4120 = _1015 == _1428;
    assign _4121 = ~ _4120;
    assign _4124 = _4121 & _4123;
    assign _4115 = _1005 == _1538;
    assign _4116 = ~ _4115;
    assign _4113 = _1005 == _1428;
    assign _4114 = ~ _4113;
    assign _4117 = _4114 & _4116;
    assign _149 = host_start_loc;
    assign _1331 = f_chgmask2 & f_multi_eff;
    assign _1333 = _1331 == _1563;
    assign _1324 = _1276 == _1395;
    assign _1320 = _1276 == _1513;
    assign _1321 = _1320 & _1301;
    assign _1318 = _1212 == _1272;
    assign _1322 = _1318 | _1321;
    assign _1325 = _1211 ? _1324 : _1322;
    assign _1315 = _970[3:0];
    assign _1317 = _1315 == _2355;
    assign _1326 = _1317 | _1325;
    assign _1313 = _1276 == _1395;
    assign _1309 = _1276 == _1513;
    assign _1310 = _1309 & _1301;
    assign _1307 = _1212 == _1272;
    assign _1311 = _1307 | _1310;
    assign _1314 = _1211 ? _1313 : _1311;
    assign _1305 = _1263 == _1395;
    assign _1300 = { _1413,
                     f_adjage2 };
    assign _1301 = _1209 < _1300;
    assign _1295 = _1263 == _1513;
    assign _1302 = _1295 & _1301;
    assign _1293 = _1212 == _1260;
    assign _1303 = _1293 | _1302;
    assign _1306 = _1211 ? _1305 : _1303;
    assign _1292 = _1013[104:103];
    always @* begin
        case (_1292)
        0:
            _1327 <= vdd;
        1:
            _1327 <= _1306;
        2:
            _1327 <= _1314;
        default:
            _1327 <= _1326;
        endcase
    end
    assign _1291 = ~ _943;
    assign _1328 = _1291 | _1327;
    assign _1284 = _1013[62:62];
    assign _1283 = _1281 == _2355;
    assign _1285 = _1283 & _1284;
    assign _1286 = _1285 & f_tx_last;
    assign _1287 = ~ _1286;
    assign _1281 = _1013[61:58];
    always @* begin
        case (_1281)
        0:
            _1288 <= _1287;
        1:
            _1288 <= _869;
        2:
            _1288 <= _873;
        3:
            _1288 <= _877;
        4:
            _1288 <= f_tx_empty;
        5:
            _1288 <= _881;
        6:
            _1288 <= f_flag6;
        7:
            _1288 <= _899;
        8:
            _1288 <= _904;
        9:
            _1288 <= _907;
        10:
            _1288 <= _910;
        11:
            _1288 <= _913;
        12:
            _1288 <= _918;
        13:
            _1288 <= _921;
        14:
            _1288 <= _932;
        default:
            _1288 <= _935;
        endcase
    end
    assign _1289 = _1288 ^ _1284;
    assign _1276 = _1013[57:42];
    assign _1278 = _1276 == _1395;
    assign _1267 = _1213[57:42];
    assign _1268 = { gnd,
                     _1267 };
    assign _1269 = _1268 + _1256;
    always @(posedge _449) begin
        if (_447)
            _1272 <= _1468;
        else
            _1272 <= _1269;
    end
    assign _1273 = _1272 < _1212;
    assign _1274 = ~ _1273;
    assign _1263 = _1013[41:26];
    assign _1265 = _1263 == _1513;
    assign _1256 = { _3983,
                     _1255 };
    assign _1214 = _1213[41:26];
    assign _1215 = { gnd,
                     _1214 };
    assign _1257 = _1215 + _1256;
    always @(posedge _449) begin
        if (_447)
            _1260 <= _1468;
        else
            _1260 <= _1257;
    end
    assign _1212 = { gnd,
                     _1209 };
    assign _1261 = _1212 < _1260;
    assign _1262 = ~ _1261;
    assign _1266 = _1262 | _1265;
    assign _1275 = _1266 & _1274;
    assign _1208 = _1013[25:24];
    always @* begin
        case (_1208)
        0:
            _1209 <= f_clk0;
        1:
            _1209 <= _535;
        2:
            _1209 <= _538;
        default:
            _1209 <= _538;
        endcase
    end
    assign _1211 = _1209 == _1395;
    assign _1279 = _1211 ? _1278 : _1275;
    assign _1202 = f_changed_all & f_chgmask2;
    assign _1204 = _1202 == _1563;
    assign _1205 = ~ _1204;
    assign _1201 = f_chgmask2 == _1563;
    assign _1206 = _1201 | _1205;
    assign _1195 = _1013[7:0];
    assign _1193 = _1013[15:8];
    assign _1194 = f_pins_s ^ _1193;
    assign _1196 = _1194 & _1195;
    assign _1198 = _1196 == _1563;
    assign _1191 = _1015 == _1428;
    assign _1192 = ~ _1191;
    assign _1199 = _1192 & _1198;
    assign _1207 = _1199 & _1206;
    assign _1280 = _1207 & _1279;
    assign _1290 = _1280 & _1289;
    assign _1329 = _1290 & _1328;
    assign _1330 = f_in_eval & _1329;
    assign _1334 = _1330 & _1333;
    assign f_fire2 = _1334 & _1042;
    assign _1338 = f_fire2 ? _1555 : _3003;
    assign _1041 = f_policy == _1554;
    assign _1024 = _1023[111:105];
    assign _1025 = ~ _1024;
    assign _1027 = _1025 == _1428;
    assign f_valid3 = ~ _1027;
    assign _1031 = f_valid3 ? f_chgmask3 : _1563;
    assign _1014 = _1013[111:105];
    assign _1015 = ~ _1014;
    assign _1017 = _1015 == _1428;
    assign f_valid2 = ~ _1017;
    assign _1021 = f_valid2 ? f_chgmask2 : _1563;
    assign _1007 = _1005 == _1428;
    assign f_valid1 = ~ _1007;
    assign _1011 = f_valid1 ? f_chgmask1 : _1563;
    assign _998 = _490 == _1428;
    assign f_valid0 = ~ _998;
    assign _1001 = f_valid0 ? f_chgmask0 : _1563;
    assign _1002 = f_watch | _1001;
    assign _1012 = _1002 | _1011;
    assign _1022 = _1012 | _1021;
    assign f_relevant = _1022 | _1031;
    assign _1033 = f_multi_eff & f_relevant;
    assign _1035 = _1033 == _1563;
    assign _1036 = ~ _1035;
    assign f_amb_now = f_in_eval & _1036;
    assign _1038 = ~ f_amb_now;
    assign _1042 = _1038 | _1041;
    assign _990 = f_changed & f_chg_now;
    assign _4166 = f_changed & f_chg_now;
    assign _4167 = _989 | _4166;
    assign _4163 = _472 == _1555;
    assign _4165 = _4163 ? _1563 : _989;
    assign _4162 = _472 == _1554;
    assign _4168 = _4162 ? _4167 : _4165;
    assign _4170 = _2927 ? _1563 : _4168;
    assign _150 = _4170;
    always @(posedge _449) begin
        if (_447)
            _989 <= _1563;
        else
            _989 <= _150;
    end
    assign f_multi_eff = _989 | _990;
    assign _1185 = f_chgmask1 & f_multi_eff;
    assign _1187 = _1185 == _1563;
    assign _1178 = _1130 == _1395;
    assign _1174 = _1130 == _1513;
    assign _1175 = _1174 & _1155;
    assign _1172 = _1066 == _1126;
    assign _1176 = _1172 | _1175;
    assign _1179 = _1065 ? _1178 : _1176;
    assign _969 = 16'b1010110011100001;
    assign _4175 = _970[10:10];
    assign _4174 = _970[12:12];
    assign _4176 = _4174 ^ _4175;
    assign _4173 = _970[13:13];
    assign _4177 = _4173 ^ _4176;
    assign _4172 = _970[15:15];
    assign _4178 = _4172 ^ _4177;
    assign _4171 = _970[14:0];
    assign _4179 = { _4171,
                     _4178 };
    assign _151 = _4179;
    always @(posedge _449) begin
        if (_447)
            _970 <= _969;
        else
            _970 <= _151;
    end
    assign _1169 = _970[3:0];
    assign _1171 = _1169 == _2355;
    assign _1180 = _1171 | _1179;
    assign _1167 = _1130 == _1395;
    assign _1163 = _1130 == _1513;
    assign _1164 = _1163 & _1155;
    assign _1161 = _1066 == _1126;
    assign _1165 = _1161 | _1164;
    assign _1168 = _1065 ? _1167 : _1165;
    assign _1159 = _1117 == _1395;
    assign _1154 = { _1413,
                     f_adjage1 };
    assign _1155 = _1063 < _1154;
    assign _1149 = _1117 == _1513;
    assign _1156 = _1149 & _1155;
    assign _1147 = _1066 == _1114;
    assign _1157 = _1147 | _1156;
    assign _1160 = _1065 ? _1159 : _1157;
    assign _1146 = _1003[104:103];
    always @* begin
        case (_1146)
        0:
            _1181 <= vdd;
        1:
            _1181 <= _1160;
        2:
            _1181 <= _1168;
        default:
            _1181 <= _1180;
        endcase
    end
    assign _153 = host_role;
    assign _4180 = _2927 ? _153 : _941;
    assign _154 = _4180;
    always @(posedge _449) begin
        if (_447)
            _941 <= _3808;
        else
            _941 <= _154;
    end
    assign _943 = _941 == _1555;
    assign _1145 = ~ _943;
    assign _1182 = _1145 | _1181;
    assign _4184 = _2612 ? _2849 : _4182;
    assign _4182 = _2578 ? _2849 : _935;
    assign _4185 = _1812 ? _4184 : _4182;
    assign _4187 = _2563 ? _1398 : _4185;
    assign _4189 = _2561 ? _1398 : _4187;
    assign _155 = _4189;
    always @(posedge _449) begin
        if (_447)
            _935 <= _1398;
        else
            _935 <= _155;
    end
    assign _4687 = _4208[7:0];
    assign _4688 = _4687 == _4486;
    assign _4653 = _4208[7:0];
    assign _4654 = _4653 + _4486;
    assign _4655 = { _1563,
                     _4654 };
    assign _4649 = 16'b1010000000000001;
    assign _4647 = _4641[15:1];
    assign _4648 = { _1398,
                     _4647 };
    assign _4650 = _4648 ^ _4649;
    assign _4644 = _4641[15:1];
    assign _4645 = { _1398,
                     _4644 };
    assign _4637 = _4631[15:1];
    assign _4638 = { _1398,
                     _4637 };
    assign _4640 = _4638 ^ _4649;
    assign _4634 = _4631[15:1];
    assign _4635 = { _1398,
                     _4634 };
    assign _4627 = _4621[15:1];
    assign _4628 = { _1398,
                     _4627 };
    assign _4630 = _4628 ^ _4649;
    assign _4624 = _4621[15:1];
    assign _4625 = { _1398,
                     _4624 };
    assign _4617 = _4611[15:1];
    assign _4618 = { _1398,
                     _4617 };
    assign _4620 = _4618 ^ _4649;
    assign _4614 = _4611[15:1];
    assign _4615 = { _1398,
                     _4614 };
    assign _4607 = _4601[15:1];
    assign _4608 = { _1398,
                     _4607 };
    assign _4610 = _4608 ^ _4649;
    assign _4604 = _4601[15:1];
    assign _4605 = { _1398,
                     _4604 };
    assign _4597 = _4591[15:1];
    assign _4598 = { _1398,
                     _4597 };
    assign _4600 = _4598 ^ _4649;
    assign _4594 = _4591[15:1];
    assign _4595 = { _1398,
                     _4594 };
    assign _4587 = _4581[15:1];
    assign _4588 = { _1398,
                     _4587 };
    assign _4590 = _4588 ^ _4649;
    assign _4584 = _4581[15:1];
    assign _4585 = { _1398,
                     _4584 };
    assign _4577 = _4571[15:1];
    assign _4578 = { _1398,
                     _4577 };
    assign _4580 = _4578 ^ _4649;
    assign _4574 = _4571[15:1];
    assign _4575 = { _1398,
                     _4574 };
    assign _4570 = { _1563,
                     _4486 };
    assign _4571 = _4208 ^ _4570;
    assign _4572 = _4571[0:0];
    assign _4581 = _4572 ? _4580 : _4575;
    assign _4582 = _4581[0:0];
    assign _4591 = _4582 ? _4590 : _4585;
    assign _4592 = _4591[0:0];
    assign _4601 = _4592 ? _4600 : _4595;
    assign _4602 = _4601[0:0];
    assign _4611 = _4602 ? _4610 : _4605;
    assign _4612 = _4611[0:0];
    assign _4621 = _4612 ? _4620 : _4615;
    assign _4622 = _4621[0:0];
    assign _4631 = _4622 ? _4630 : _4625;
    assign _4632 = _4631[0:0];
    assign _4641 = _4632 ? _4640 : _4635;
    assign _4642 = _4641[0:0];
    assign _4651 = _4642 ? _4650 : _4645;
    assign _4565 = 8'b00000111;
    assign _4562 = _4557[6:0];
    assign _4564 = { _4562,
                     _1398 };
    assign _4566 = _4564 ^ _4565;
    assign _4559 = _4557[6:0];
    assign _4561 = { _4559,
                     _1398 };
    assign _4552 = _4547[6:0];
    assign _4554 = { _4552,
                     _1398 };
    assign _4556 = _4554 ^ _4565;
    assign _4549 = _4547[6:0];
    assign _4551 = { _4549,
                     _1398 };
    assign _4542 = _4537[6:0];
    assign _4544 = { _4542,
                     _1398 };
    assign _4546 = _4544 ^ _4565;
    assign _4539 = _4537[6:0];
    assign _4541 = { _4539,
                     _1398 };
    assign _4532 = _4527[6:0];
    assign _4534 = { _4532,
                     _1398 };
    assign _4536 = _4534 ^ _4565;
    assign _4529 = _4527[6:0];
    assign _4531 = { _4529,
                     _1398 };
    assign _4522 = _4517[6:0];
    assign _4524 = { _4522,
                     _1398 };
    assign _4526 = _4524 ^ _4565;
    assign _4519 = _4517[6:0];
    assign _4521 = { _4519,
                     _1398 };
    assign _4512 = _4507[6:0];
    assign _4514 = { _4512,
                     _1398 };
    assign _4516 = _4514 ^ _4565;
    assign _4509 = _4507[6:0];
    assign _4511 = { _4509,
                     _1398 };
    assign _4502 = _4497[6:0];
    assign _4504 = { _4502,
                     _1398 };
    assign _4506 = _4504 ^ _4565;
    assign _4499 = _4497[6:0];
    assign _4501 = { _4499,
                     _1398 };
    assign _4492 = _4487[6:0];
    assign _4494 = { _4492,
                     _1398 };
    assign _4496 = _4494 ^ _4565;
    assign _4489 = _4487[6:0];
    assign _4491 = { _4489,
                     _1398 };
    always @(posedge _449) begin
        if (_447)
            _4485 <= _1563;
        else
            _4485 <= _4482;
    end
    assign _4211 = _161[2:2];
    assign _4486 = _4211 ? _4485 : f_eng_d;
    assign _4210 = _4208[7:0];
    assign _4487 = _4210 ^ _4486;
    assign _4488 = _4487[7:7];
    assign _4497 = _4488 ? _4496 : _4491;
    assign _4498 = _4497[7:7];
    assign _4507 = _4498 ? _4506 : _4501;
    assign _4508 = _4507[7:7];
    assign _4517 = _4508 ? _4516 : _4511;
    assign _4518 = _4517[7:7];
    assign _4527 = _4518 ? _4526 : _4521;
    assign _4528 = _4527[7:7];
    assign _4537 = _4528 ? _4536 : _4531;
    assign _4538 = _4537[7:7];
    assign _4547 = _4538 ? _4546 : _4541;
    assign _4548 = _4547[7:7];
    assign _4557 = _4548 ? _4556 : _4551;
    assign _4558 = _4557[7:7];
    assign _4567 = _4558 ? _4566 : _4561;
    assign _4568 = { _1563,
                     _4567 };
    assign _4204 = _4190 == _1555;
    assign _4207 = _4204 ? _1395 : _1513;
    assign _4659 = _4190 == _3808;
    assign _4661 = _4659 ? _1513 : _4207;
    assign _4657 = _4199 ? _4656 : _2469;
    assign _4662 = _4193 ? _4661 : _4657;
    assign _156 = _4662;
    always @(posedge _449) begin
        if (_447)
            _2469 <= _1513;
        else
            _2469 <= _156;
    end
    assign _4678 = _4199 ? _1398 : _4202;
    assign _4674 = f_w_rx_pin[2:2];
    assign _4672 = f_w_rx_op == _3808;
    assign _4673 = _1530 & _4672;
    assign _4675 = _4673 & _4674;
    assign _4670 = _4669 | _308;
    assign _4676 = _4670 | _4675;
    assign _4680 = _4676 ? _2849 : _4678;
    assign _4682 = _4193 ? _1398 : _4680;
    assign _157 = _4682;
    always @(posedge _449) begin
        if (_447)
            _4202 <= _1398;
        else
            _4202 <= _157;
    end
    assign _4208 = _4202 ? _4207 : _2469;
    always @* begin
        case (_4190)
        0:
            _4656 <= _4208;
        1:
            _4656 <= _4568;
        2:
            _4656 <= _4651;
        default:
            _4656 <= _4655;
        endcase
    end
    assign _4686 = _4656 == _1513;
    assign _4684 = _4190 == _3003;
    assign _4689 = _4684 ? _4688 : _4686;
    assign _4195 = f_act_en & _2810;
    always @(posedge _449) begin
        if (_447)
            _4198 <= _1398;
        else
            _4198 <= _4195;
    end
    assign _4194 = _161[2:2];
    assign _4199 = _4194 ? _4198 : f_eng_push;
    assign _4690 = _4199 ? _4689 : _931;
    assign _4190 = _161[1:0];
    assign _4192 = _4190 == _3808;
    assign _4193 = _2927 | _4192;
    assign _4692 = _4193 ? _1398 : _4690;
    assign _158 = _4692;
    always @(posedge _449) begin
        if (_447)
            _931 <= _1398;
        else
            _931 <= _158;
    end
    assign _4699 = _4698 ^ _165;
    assign _4700 = _4699 & _163;
    assign _4702 = _4700 == _1513;
    assign _4693 = ~ _330;
    assign _4703 = _4693 & _4702;
    assign _4705 = _4703 ? _2849 : _928;
    assign _4706 = _1821 ? _4705 : _928;
    assign _4707 = _2612 ? _928 : _4706;
    assign _4708 = _1812 ? _4707 : _928;
    assign _4710 = _2563 ? _1398 : _4708;
    assign _4712 = _2561 ? _1398 : _4710;
    assign _159 = _4712;
    always @(posedge _449) begin
        if (_447)
            _928 <= _1398;
        else
            _928 <= _159;
    end
    assign _161 = host_crc_cfg;
    assign _922 = _161[1:0];
    assign _924 = _922 == _3808;
    assign _925 = ~ _924;
    assign _932 = _925 ? _931 : _928;
    assign _163 = host_lane1_sync_mask;
    assign _165 = host_lane1_sync;
    assign _4750 = g_crc[31:16];
    assign _4751 = _4750 ^ _165;
    assign _4752 = _4751 & _163;
    assign _4754 = _4752 == _1513;
    assign _4725 = _2603 == _4724;
    assign _4726 = ~ _4725;
    assign _4728 = _4719 ? _4727 : g_crc_bad;
    assign _4729 = _1821 ? _4728 : g_crc_bad;
    assign _4730 = _2612 ? g_crc_bad : _4729;
    assign _4731 = _1812 ? _4730 : g_crc_bad;
    assign _4733 = _2563 ? _1398 : _4731;
    assign _166 = _4733;
    always @(posedge _449) begin
        if (_447)
            g_crc_bad <= _1398;
        else
            g_crc_bad <= _166;
    end
    assign _4727 = g_crc_bad | _4726;
    assign _4744 = ~ _4727;
    assign _4742 = 6'b000001;
    assign _4743 = g_left == _4742;
    assign _4745 = _4743 ? _4744 : _921;
    assign _4746 = _4719 ? _4745 : _921;
    assign _4747 = _1821 ? _4746 : _921;
    assign _4748 = _2612 ? _921 : _4747;
    assign _4749 = _1812 ? _4748 : _921;
    assign _4737 = ~ _2561;
    assign _4735 = ~ _2563;
    assign _4734 = g_rx_push & _330;
    assign _4736 = _4734 & _4735;
    assign _4738 = _4736 & _4737;
    assign _167 = _4738;
    always @(posedge _449) begin
        if (_447)
            g_resid_chk <= _1398;
        else
            g_resid_chk <= _167;
    end
    assign _4755 = g_resid_chk ? _4754 : _4749;
    assign _4757 = _2563 ? _1398 : _4755;
    assign _4759 = _2561 ? _1398 : _4757;
    assign _168 = _4759;
    always @(posedge _449) begin
        if (_447)
            _921 <= _1398;
        else
            _921 <= _168;
    end
    assign _4763 = _2551 ? _2849 : _4761;
    assign _4761 = _2517 ? _2849 : _913;
    assign _4764 = _2151 ? _4763 : _4761;
    assign _4766 = _2502 ? _1398 : _4764;
    assign _4768 = _2500 ? _1398 : _4766;
    assign _169 = _4768;
    always @(posedge _449) begin
        if (_447)
            _913 <= _1398;
        else
            _913 <= _169;
    end
    assign _4775 = _4774 ^ _174;
    assign _4776 = _4775 & _172;
    assign _4778 = _4776 == _1513;
    assign _4769 = ~ _386;
    assign _4779 = _4769 & _4778;
    assign _4781 = _4779 ? _2849 : _910;
    assign _4782 = _2160 ? _4781 : _910;
    assign _4783 = _2551 ? _910 : _4782;
    assign _4784 = _2151 ? _4783 : _910;
    assign _4786 = _2502 ? _1398 : _4784;
    assign _4788 = _2500 ? _1398 : _4786;
    assign _170 = _4788;
    always @(posedge _449) begin
        if (_447)
            _910 <= _1398;
        else
            _910 <= _170;
    end
    assign _172 = host_lane0_sync_mask;
    assign _174 = host_lane0_sync;
    assign _4826 = g_crc_0[31:16];
    assign _4827 = _4826 ^ _174;
    assign _4828 = _4827 & _172;
    assign _4830 = _4828 == _1513;
    assign _4801 = _2542 == _4800;
    assign _4802 = ~ _4801;
    assign _4804 = _4795 ? _4803 : g_crc_bad_0;
    assign _4805 = _2160 ? _4804 : g_crc_bad_0;
    assign _4806 = _2551 ? g_crc_bad_0 : _4805;
    assign _4807 = _2151 ? _4806 : g_crc_bad_0;
    assign _4809 = _2502 ? _1398 : _4807;
    assign _175 = _4809;
    always @(posedge _449) begin
        if (_447)
            g_crc_bad_0 <= _1398;
        else
            g_crc_bad_0 <= _175;
    end
    assign _4803 = g_crc_bad_0 | _4802;
    assign _4820 = ~ _4803;
    assign _4819 = g_left_0 == _4742;
    assign _4821 = _4819 ? _4820 : _907;
    assign _4822 = _4795 ? _4821 : _907;
    assign _4823 = _2160 ? _4822 : _907;
    assign _4824 = _2551 ? _907 : _4823;
    assign _4825 = _2151 ? _4824 : _907;
    assign _4813 = ~ _2500;
    assign _4811 = ~ _2502;
    assign _4810 = g_rx_push_0 & _386;
    assign _4812 = _4810 & _4811;
    assign _4814 = _4812 & _4813;
    assign _176 = _4814;
    always @(posedge _449) begin
        if (_447)
            g_resid_chk_0 <= _1398;
        else
            g_resid_chk_0 <= _176;
    end
    assign _4831 = g_resid_chk_0 ? _4830 : _4825;
    assign _4833 = _2502 ? _1398 : _4831;
    assign _4835 = _2500 ? _1398 : _4833;
    assign _177 = _4835;
    always @(posedge _449) begin
        if (_447)
            _907 <= _1398;
        else
            _907 <= _177;
    end
    assign _179 = host_match_addr;
    assign _898 = _179[6:0];
    assign _897 = f_rx_sr[7:1];
    assign _899 = _897 == _898;
    assign _895 = f_rx_sr[7:7];
    assign _893 = f_rx_sr[6:6];
    assign _891 = f_rx_sr[5:5];
    assign _889 = f_rx_sr[4:4];
    assign _887 = f_rx_sr[3:3];
    assign _885 = f_rx_sr[2:2];
    assign _883 = f_rx_sr[1:1];
    assign _882 = f_rx_sr[0:0];
    assign _884 = _882 ^ _883;
    assign _886 = _884 ^ _885;
    assign _888 = _886 ^ _887;
    assign _890 = _888 ^ _889;
    assign _892 = _890 ^ _891;
    assign _894 = _892 ^ _893;
    assign f_flag6 = _894 ^ _895;
    assign _880 = 6'b100000;
    assign _4890 = 6'b000000;
    assign _4873 = f_rx_used + _4742;
    assign _4871 = f_rx_used - _4742;
    assign _4874 = _3594 ? _4873 : _4871;
    assign _4867 = f_rx_rc - _4742;
    assign _4868 = _3608 ? _4867 : f_rx_rc;
    assign _4863 = ~ _308;
    assign _4857 = ~ f_eng_push;
    assign _4858 = _4669 & _4857;
    assign _4846 = _4669 & f_eng_push;
    assign _4845 = _4844 | _4669;
    assign _4847 = _2747 ? _4846 : _4845;
    assign _4840 = ~ _2747;
    assign _4841 = _4840 & _4669;
    assign _4848 = f_eng_wait ? _4847 : _4841;
    assign _4837 = ~ f_eng_push;
    assign _4836 = ~ f_eng_wait;
    assign _4838 = _4836 & _4837;
    assign _4839 = _308 | _4838;
    assign _4850 = _4839 ? _1398 : _4848;
    assign _180 = _4850;
    always @(posedge _449) begin
        if (_447)
            _4844 <= _1398;
        else
            _4844 <= _180;
    end
    assign _4859 = _4844 | _4858;
    assign _4856 = f_eng_wait & _2747;
    assign _4860 = _4856 & _4859;
    assign _4853 = ~ f_eng_push;
    assign _4854 = _4853 | _2747;
    assign _4665 = f_w_rx_pin[1:1];
    assign _4663 = ~ f_entry_now;
    assign _4664 = _2720 & _4663;
    assign _4666 = _4664 & _4665;
    always @(posedge _449) begin
        if (_447)
            _4669 <= _1398;
        else
            _4669 <= _4666;
    end
    assign _4851 = ~ f_eng_wait;
    assign _4852 = _4851 & _4669;
    assign _4855 = _4852 & _4854;
    assign _4861 = _4855 | _4860;
    assign _181 = _4861;
    assign _4864 = _181 & _4863;
    assign _4862 = ~ _306;
    assign _4865 = _4862 | _4864;
    assign _4876 = _4865 ? _4875 : _4868;
    always @(posedge _449) begin
        if (_447)
            _4879 <= _4890;
        else
            _4879 <= _4876;
    end
    assign f_rx_rc = _4879;
    assign _3590 = f_rx_rc == _4890;
    assign _3607 = ~ _3590;
    assign _184 = host_rx_pop;
    assign _3608 = _184 & _3607;
    assign _3593 = ~ _308;
    assign _3591 = ~ _881;
    assign _4886 = ~ _4885;
    assign _4882 = f_eng_wait | f_eng_push;
    assign _4880 = _2657 | _2660;
    assign _4881 = _2625 | _4880;
    assign _4883 = _4881 | _4882;
    assign _4887 = _4883 & _4886;
    assign f_rx_push = _4887;
    assign _3592 = f_rx_push & _3591;
    assign _3594 = _3592 & _3593;
    assign _4869 = _3594 ^ _3608;
    assign _4875 = _4869 ? _4874 : f_rx_used;
    assign _4888 = _308 ? _4868 : _4875;
    always @(posedge _449) begin
        if (_447)
            _4891 <= _4890;
        else
            _4891 <= _4888;
    end
    assign f_rx_used = _4891;
    assign _881 = f_rx_used == _880;
    assign _877 = f_rx_sr[0:0];
    assign _4911 = f_tx_sr[7:1];
    assign _4912 = { vdd,
                     _4911 };
    assign _4907 = f_tx_sr[7:4];
    assign _4908 = { _2279,
                     _4907 };
    assign _4904 = f_tx_sr[7:2];
    assign _4905 = { _3003,
                     _4904 };
    assign _4901 = f_tx_sr[7:1];
    assign _4902 = { vdd,
                     _4901 };
    assign _3870 = f_w_rx_pin[1:0];
    assign _3868 = f_w_rx_op == _3808;
    assign _3871 = _3868 ? _3870 : _3808;
    always @* begin
        case (_3871)
        0:
            _4910 <= _4902;
        1:
            _4910 <= _4905;
        2:
            _4910 <= _4908;
        default:
            _4910 <= _1561;
        endcase
    end
    assign _4913 = f_entry_now ? _4912 : _4910;
    assign _4899 = _4482[7:7];
    assign _4898 = _4482[6:6];
    assign _4897 = _4482[5:5];
    assign _4896 = _4482[4:4];
    assign _4895 = _4482[3:3];
    assign _4894 = _4482[2:2];
    assign _4893 = _4482[1:1];
    assign _4892 = _4482[0:0];
    assign _4900 = { _4892,
                     _4893,
                     _4894,
                     _4895,
                     _4896,
                     _4897,
                     _4898,
                     _4899 };
    assign _4482 = f_tx_empty ? _1561 : _4480;
    always @* begin
        case (f_a_tx_op)
        0:
            _4914 <= f_tx_sr;
        1:
            _4914 <= _4482;
        2:
            _4914 <= _4900;
        default:
            _4914 <= _4913;
        endcase
    end
    assign _4915 = f_act_en ? _4914 : f_tx_sr;
    assign _187 = _4915;
    always @(posedge _449) begin
        if (_447)
            f_tx_sr <= _1563;
        else
            f_tx_sr <= _187;
    end
    assign _873 = f_tx_sr[0:0];
    assign _189 = host_cnt_b;
    assign _4928 = _867 + _2650;
    assign _191 = host_cnt_a;
    assign _193 = host_cnt_updown;
    assign _4929 = _193 ? _4928 : _191;
    assign _4926 = _867 - _2650;
    assign _4922 = _2802[30:29];
    assign _4921 = _611[30:29];
    assign _4923 = _1925 ? _4922 : _4921;
    assign _4919 = _1023[99:98];
    assign _4918 = _1013[99:98];
    assign _4917 = _1003[99:98];
    assign _4916 = _488[99:98];
    always @* begin
        case (f_winner)
        0:
            _4920 <= _4916;
        1:
            _4920 <= _4917;
        2:
            _4920 <= _4918;
        default:
            _4920 <= _4919;
        endcase
    end
    assign _4924 = f_entry_now ? _4923 : _4920;
    always @* begin
        case (_4924)
        0:
            _4930 <= _867;
        1:
            _4930 <= _4926;
        2:
            _4930 <= _4929;
        default:
            _4930 <= _189;
        endcase
    end
    assign _4931 = f_act_en ? _4930 : _867;
    assign _194 = _4931;
    always @(posedge _449) begin
        if (_447)
            _867 <= _1563;
        else
            _867 <= _194;
    end
    assign _869 = _867 == _1563;
    assign f_tx_head_mark = _4479[8:8];
    assign _4938 = ~ f_tx_empty;
    assign _4940 = _4938 & f_tx_head_mark;
    assign _4935 = f_a_tx_op == _1555;
    assign _4933 = f_a_tx_op == _1554;
    assign _4936 = _4933 | _4935;
    assign _4937 = f_act_en & _4936;
    assign _4941 = _4937 ? _4940 : f_tx_last;
    assign _195 = _4941;
    always @(posedge _449) begin
        if (_447)
            f_tx_last <= _1398;
        else
            f_tx_last <= _195;
    end
    assign _1138 = _1003[62:62];
    assign _1137 = _1135 == _2355;
    assign _1139 = _1137 & _1138;
    assign _1140 = _1139 & f_tx_last;
    assign _1141 = ~ _1140;
    assign _1135 = _1003[61:58];
    always @* begin
        case (_1135)
        0:
            _1142 <= _1141;
        1:
            _1142 <= _869;
        2:
            _1142 <= _873;
        3:
            _1142 <= _877;
        4:
            _1142 <= f_tx_empty;
        5:
            _1142 <= _881;
        6:
            _1142 <= f_flag6;
        7:
            _1142 <= _899;
        8:
            _1142 <= _904;
        9:
            _1142 <= _907;
        10:
            _1142 <= _910;
        11:
            _1142 <= _913;
        12:
            _1142 <= _918;
        13:
            _1142 <= _921;
        14:
            _1142 <= _932;
        default:
            _1142 <= _935;
        endcase
    end
    assign _1143 = _1142 ^ _1138;
    assign _1130 = _1003[57:42];
    assign _1132 = _1130 == _1395;
    assign _1121 = _1067[57:42];
    assign _1122 = { gnd,
                     _1121 };
    assign _1123 = _1122 + _1110;
    always @(posedge _449) begin
        if (_447)
            _1126 <= _1468;
        else
            _1126 <= _1123;
    end
    assign _1127 = _1126 < _1066;
    assign _1128 = ~ _1127;
    assign _1117 = _1003[41:26];
    assign _1119 = _1117 == _1513;
    assign _1110 = { _3983,
                     _1109 };
    assign _1068 = _1067[41:26];
    assign _1069 = { gnd,
                     _1068 };
    assign _1111 = _1069 + _1110;
    always @(posedge _449) begin
        if (_447)
            _1114 <= _1468;
        else
            _1114 <= _1111;
    end
    assign _1066 = { gnd,
                     _1063 };
    assign _1115 = _1066 < _1114;
    assign _1116 = ~ _1115;
    assign _1120 = _1116 | _1119;
    assign _1129 = _1120 & _1128;
    assign _4964 = { _1413,
                     _4963 };
    assign _4958 = _538 + _6266;
    assign _4954 = _538 == _1395;
    assign _4955 = ~ _4954;
    assign _4956 = f_tick & _4955;
    assign _4959 = _4956 ? _4958 : _538;
    assign _4951 = f_a_rst[2:2];
    assign _4952 = f_act_en & _4951;
    assign _4965 = _4952 ? _4964 : _4959;
    assign _4967 = _2927 ? _1513 : _4965;
    assign _196 = _4967;
    always @(posedge _449) begin
        if (_447)
            _538 <= _1513;
        else
            _538 <= _196;
    end
    assign _1374 = _1344[0:0];
    assign _1376 = _1374 ? _822 : _1406;
    assign _1371 = _1344[1:1];
    assign _1373 = _1371 ? _796 : _1406;
    assign _1377 = _1373 < _1376;
    assign _1378 = _1377 ? _1376 : _1373;
    assign _1366 = _1344[2:2];
    assign _1368 = _1366 ? _768 : _1406;
    assign _1363 = _1344[3:3];
    assign _1365 = _1363 ? _742 : _1406;
    assign _1369 = _1365 < _1368;
    assign _1370 = _1369 ? _1368 : _1365;
    assign _1379 = _1370 < _1378;
    assign _1380 = _1379 ? _1378 : _1370;
    assign _1356 = _1344[4:4];
    assign _1358 = _1356 ? _712 : _1406;
    assign _1353 = _1344[5:5];
    assign _1355 = _1353 ? _686 : _1406;
    assign _1359 = _1355 < _1358;
    assign _1360 = _1359 ? _1358 : _1355;
    assign _1348 = _1344[6:6];
    assign _1350 = _1348 ? _658 : _1406;
    assign _1343 = _588[511:400];
    assign _1344 = _1343[23:16];
    assign _1345 = _1344[7:7];
    assign _1347 = _1345 ? _632 : _1406;
    assign _1351 = _1347 < _1350;
    assign _1352 = _1351 ? _1350 : _1347;
    assign _1361 = _1352 < _1360;
    assign _1362 = _1361 ? _1360 : _1352;
    assign _1381 = _1362 < _1380;
    assign _1382 = _1381 ? _1380 : _1362;
    always @(posedge _449) begin
        if (_447)
            f_adjage3 <= _1406;
        else
            f_adjage3 <= _1382;
    end
    assign _1247 = _1217[0:0];
    assign _1249 = _1247 ? _822 : _1406;
    assign _1244 = _1217[1:1];
    assign _1246 = _1244 ? _796 : _1406;
    assign _1250 = _1246 < _1249;
    assign _1251 = _1250 ? _1249 : _1246;
    assign _1239 = _1217[2:2];
    assign _1241 = _1239 ? _768 : _1406;
    assign _1236 = _1217[3:3];
    assign _1238 = _1236 ? _742 : _1406;
    assign _1242 = _1238 < _1241;
    assign _1243 = _1242 ? _1241 : _1238;
    assign _1252 = _1243 < _1251;
    assign _1253 = _1252 ? _1251 : _1243;
    assign _1229 = _1217[4:4];
    assign _1231 = _1229 ? _712 : _1406;
    assign _1226 = _1217[5:5];
    assign _1228 = _1226 ? _686 : _1406;
    assign _1232 = _1228 < _1231;
    assign _1233 = _1232 ? _1231 : _1228;
    assign _1221 = _1217[6:6];
    assign _1223 = _1221 ? _658 : _1406;
    assign _1213 = _588[399:288];
    assign _1217 = _1213[23:16];
    assign _1218 = _1217[7:7];
    assign _1220 = _1218 ? _632 : _1406;
    assign _1224 = _1220 < _1223;
    assign _1225 = _1224 ? _1223 : _1220;
    assign _1234 = _1225 < _1233;
    assign _1235 = _1234 ? _1233 : _1225;
    assign _1254 = _1235 < _1253;
    assign _1255 = _1254 ? _1253 : _1235;
    always @(posedge _449) begin
        if (_447)
            f_adjage2 <= _1406;
        else
            f_adjage2 <= _1255;
    end
    assign _1101 = _1071[0:0];
    assign _1103 = _1101 ? _822 : _1406;
    assign _1098 = _1071[1:1];
    assign _1100 = _1098 ? _796 : _1406;
    assign _1104 = _1100 < _1103;
    assign _1105 = _1104 ? _1103 : _1100;
    assign _1093 = _1071[2:2];
    assign _1095 = _1093 ? _768 : _1406;
    assign _1090 = _1071[3:3];
    assign _1092 = _1090 ? _742 : _1406;
    assign _1096 = _1092 < _1095;
    assign _1097 = _1096 ? _1095 : _1092;
    assign _1106 = _1097 < _1105;
    assign _1107 = _1106 ? _1105 : _1097;
    assign _1083 = _1071[4:4];
    assign _1085 = _1083 ? _712 : _1406;
    assign _1080 = _1071[5:5];
    assign _1082 = _1080 ? _686 : _1406;
    assign _1086 = _1082 < _1085;
    assign _1087 = _1086 ? _1085 : _1082;
    assign _1075 = _1071[6:6];
    assign _1077 = _1075 ? _658 : _1406;
    assign _1067 = _588[287:176];
    assign _1071 = _1067[23:16];
    assign _1072 = _1071[7:7];
    assign _1074 = _1072 ? _632 : _1406;
    assign _1078 = _1074 < _1077;
    assign _1079 = _1078 ? _1077 : _1074;
    assign _1088 = _1079 < _1087;
    assign _1089 = _1088 ? _1087 : _1079;
    assign _1108 = _1089 < _1107;
    assign _1109 = _1108 ? _1107 : _1089;
    always @(posedge _449) begin
        if (_447)
            f_adjage1 <= _1406;
        else
            f_adjage1 <= _1109;
    end
    assign _820 = { _3808,
                    f_tick };
    assign _817 = f_tage0 + _2552;
    assign _4969 = _472 == _1555;
    assign _4971 = _4969 ? _1406 : f_tage0;
    assign _4968 = _472 == _1554;
    assign _4972 = _4968 ? _821 : _4971;
    assign _197 = _4972;
    always @(posedge _449) begin
        if (_447)
            f_tage0 <= _1406;
        else
            f_tage0 <= _197;
    end
    assign _812 = f_tage0 == _2892;
    assign _813 = ~ _812;
    assign _807 = f_changed[0:0];
    assign _814 = _807 & _813;
    assign _815 = _814 & f_tick;
    assign _818 = _815 ? _817 : f_tage0;
    assign _804 = f_changed[0:0];
    assign _805 = ~ _804;
    assign _803 = f_chg_now[0:0];
    assign _806 = _803 & _805;
    assign _821 = _806 ? _820 : _818;
    assign _800 = f_changed_all[0:0];
    assign _801 = f_in_fetch & _800;
    assign _822 = _801 ? _821 : _1406;
    assign _798 = _593[0:0];
    assign _823 = _798 ? _822 : _1406;
    assign _794 = { _3808,
                    f_tick };
    assign _791 = f_tage1 + _2552;
    assign _4974 = _472 == _1555;
    assign _4976 = _4974 ? _1406 : f_tage1;
    assign _4973 = _472 == _1554;
    assign _4977 = _4973 ? _795 : _4976;
    assign _198 = _4977;
    always @(posedge _449) begin
        if (_447)
            f_tage1 <= _1406;
        else
            f_tage1 <= _198;
    end
    assign _786 = f_tage1 == _2892;
    assign _787 = ~ _786;
    assign _781 = f_changed[1:1];
    assign _788 = _781 & _787;
    assign _789 = _788 & f_tick;
    assign _792 = _789 ? _791 : f_tage1;
    assign _778 = f_changed[1:1];
    assign _779 = ~ _778;
    assign _777 = f_chg_now[1:1];
    assign _780 = _777 & _779;
    assign _795 = _780 ? _794 : _792;
    assign _774 = f_changed_all[1:1];
    assign _775 = f_in_fetch & _774;
    assign _796 = _775 ? _795 : _1406;
    assign _772 = _593[1:1];
    assign _797 = _772 ? _796 : _1406;
    assign _824 = _797 < _823;
    assign _825 = _824 ? _823 : _797;
    assign _766 = { _3808,
                    f_tick };
    assign _763 = f_tage2 + _2552;
    assign _4979 = _472 == _1555;
    assign _4981 = _4979 ? _1406 : f_tage2;
    assign _4978 = _472 == _1554;
    assign _4982 = _4978 ? _767 : _4981;
    assign _199 = _4982;
    always @(posedge _449) begin
        if (_447)
            f_tage2 <= _1406;
        else
            f_tage2 <= _199;
    end
    assign _758 = f_tage2 == _2892;
    assign _759 = ~ _758;
    assign _753 = f_changed[2:2];
    assign _760 = _753 & _759;
    assign _761 = _760 & f_tick;
    assign _764 = _761 ? _763 : f_tage2;
    assign _750 = f_changed[2:2];
    assign _751 = ~ _750;
    assign _749 = f_chg_now[2:2];
    assign _752 = _749 & _751;
    assign _767 = _752 ? _766 : _764;
    assign _746 = f_changed_all[2:2];
    assign _747 = f_in_fetch & _746;
    assign _768 = _747 ? _767 : _1406;
    assign _744 = _593[2:2];
    assign _769 = _744 ? _768 : _1406;
    assign _740 = { _3808,
                    f_tick };
    assign _737 = f_tage3 + _2552;
    assign _4984 = _472 == _1555;
    assign _4986 = _4984 ? _1406 : f_tage3;
    assign _4983 = _472 == _1554;
    assign _4987 = _4983 ? _741 : _4986;
    assign _200 = _4987;
    always @(posedge _449) begin
        if (_447)
            f_tage3 <= _1406;
        else
            f_tage3 <= _200;
    end
    assign _732 = f_tage3 == _2892;
    assign _733 = ~ _732;
    assign _727 = f_changed[3:3];
    assign _734 = _727 & _733;
    assign _735 = _734 & f_tick;
    assign _738 = _735 ? _737 : f_tage3;
    assign _724 = f_changed[3:3];
    assign _725 = ~ _724;
    assign _723 = f_chg_now[3:3];
    assign _726 = _723 & _725;
    assign _741 = _726 ? _740 : _738;
    assign _720 = f_changed_all[3:3];
    assign _721 = f_in_fetch & _720;
    assign _742 = _721 ? _741 : _1406;
    assign _718 = _593[3:3];
    assign _743 = _718 ? _742 : _1406;
    assign _770 = _743 < _769;
    assign _771 = _770 ? _769 : _743;
    assign _826 = _771 < _825;
    assign _827 = _826 ? _825 : _771;
    assign _710 = { _3808,
                    f_tick };
    assign _707 = f_tage4 + _2552;
    assign _4989 = _472 == _1555;
    assign _4991 = _4989 ? _1406 : f_tage4;
    assign _4988 = _472 == _1554;
    assign _4992 = _4988 ? _711 : _4991;
    assign _201 = _4992;
    always @(posedge _449) begin
        if (_447)
            f_tage4 <= _1406;
        else
            f_tage4 <= _201;
    end
    assign _702 = f_tage4 == _2892;
    assign _703 = ~ _702;
    assign _697 = f_changed[4:4];
    assign _704 = _697 & _703;
    assign _705 = _704 & f_tick;
    assign _708 = _705 ? _707 : f_tage4;
    assign _694 = f_changed[4:4];
    assign _695 = ~ _694;
    assign _693 = f_chg_now[4:4];
    assign _696 = _693 & _695;
    assign _711 = _696 ? _710 : _708;
    assign _690 = f_changed_all[4:4];
    assign _691 = f_in_fetch & _690;
    assign _712 = _691 ? _711 : _1406;
    assign _688 = _593[4:4];
    assign _713 = _688 ? _712 : _1406;
    assign _684 = { _3808,
                    f_tick };
    assign _681 = f_tage5 + _2552;
    assign _4994 = _472 == _1555;
    assign _4996 = _4994 ? _1406 : f_tage5;
    assign _4993 = _472 == _1554;
    assign _4997 = _4993 ? _685 : _4996;
    assign _202 = _4997;
    always @(posedge _449) begin
        if (_447)
            f_tage5 <= _1406;
        else
            f_tage5 <= _202;
    end
    assign _676 = f_tage5 == _2892;
    assign _677 = ~ _676;
    assign _671 = f_changed[5:5];
    assign _678 = _671 & _677;
    assign _679 = _678 & f_tick;
    assign _682 = _679 ? _681 : f_tage5;
    assign _668 = f_changed[5:5];
    assign _669 = ~ _668;
    assign _667 = f_chg_now[5:5];
    assign _670 = _667 & _669;
    assign _685 = _670 ? _684 : _682;
    assign _664 = f_changed_all[5:5];
    assign _665 = f_in_fetch & _664;
    assign _686 = _665 ? _685 : _1406;
    assign _662 = _593[5:5];
    assign _687 = _662 ? _686 : _1406;
    assign _714 = _687 < _713;
    assign _715 = _714 ? _713 : _687;
    assign _656 = { _3808,
                    f_tick };
    assign _653 = f_tage6 + _2552;
    assign _4999 = _472 == _1555;
    assign _5001 = _4999 ? _1406 : f_tage6;
    assign _4998 = _472 == _1554;
    assign _5002 = _4998 ? _657 : _5001;
    assign _203 = _5002;
    always @(posedge _449) begin
        if (_447)
            f_tage6 <= _1406;
        else
            f_tage6 <= _203;
    end
    assign _648 = f_tage6 == _2892;
    assign _649 = ~ _648;
    assign _643 = f_changed[6:6];
    assign _650 = _643 & _649;
    assign _651 = _650 & f_tick;
    assign _654 = _651 ? _653 : f_tage6;
    assign _640 = f_changed[6:6];
    assign _641 = ~ _640;
    assign _639 = f_chg_now[6:6];
    assign _642 = _639 & _641;
    assign _657 = _642 ? _656 : _654;
    assign _636 = f_changed_all[6:6];
    assign _637 = f_in_fetch & _636;
    assign _658 = _637 ? _657 : _1406;
    assign _634 = _593[6:6];
    assign _659 = _634 ? _658 : _1406;
    assign _630 = { _3808,
                    f_tick };
    assign _627 = f_tage7 + _2552;
    assign _5004 = _472 == _1555;
    assign _5006 = _5004 ? _1406 : f_tage7;
    assign _5003 = _472 == _1554;
    assign _5007 = _5003 ? _631 : _5006;
    assign _204 = _5007;
    always @(posedge _449) begin
        if (_447)
            f_tage7 <= _1406;
        else
            f_tage7 <= _204;
    end
    assign _608 = f_tage7 == _2892;
    assign _609 = ~ _608;
    assign _603 = f_changed[7:7];
    assign _610 = _603 & _609;
    assign _625 = _610 & f_tick;
    assign _628 = _625 ? _627 : f_tage7;
    assign _600 = f_changed[7:7];
    assign _601 = ~ _600;
    assign _599 = f_chg_now[7:7];
    assign _602 = _599 & _601;
    assign _631 = _602 ? _630 : _628;
    assign _596 = f_changed_all[7:7];
    assign _597 = f_in_fetch & _596;
    assign _632 = _597 ? _631 : _1406;
    assign _5014 = f_shadow0[63:0];
    assign _5013 = _486[63:0];
    assign _5015 = _2708 ? _5014 : _5013;
    assign _5012 = f_shadow0[127:64];
    assign _5016 = { _5012,
                     _5015 };
    assign _5010 = f_beat_r == _2552;
    assign _5011 = _5010 ? _260 : _486;
    assign _5017 = _551 ? _5016 : _5011;
    assign _5008 = _472 == _1554;
    assign _5018 = _5008 ? _5017 : _486;
    assign _205 = _5018;
    always @(posedge _449) begin
        if (_447)
            _486 <= _476;
        else
            _486 <= _205;
    end
    assign _581 = f_beat_r == _2552;
    assign _582 = f_in_fetch & _581;
    assign _583 = _582 ? _260 : _486;
    assign _587 = _551 ? f_shadow0 : _583;
    assign _5019 = f_pf_got[1:0];
    assign _5021 = _5019 == _1554;
    assign _5022 = f_pf_infl & _5021;
    assign _5023 = _5022 ? _260 : f_shadow1;
    assign _206 = _5023;
    always @(posedge _449) begin
        if (_447)
            f_shadow1 <= _476;
        else
            f_shadow1 <= _206;
    end
    assign _5026 = f_beat_r == _2521;
    assign _5027 = _5026 ? _260 : _483;
    assign _5028 = _551 ? f_shadow1 : _5027;
    assign _5024 = _472 == _1554;
    assign _5029 = _5024 ? _5028 : _483;
    assign _207 = _5029;
    always @(posedge _449) begin
        if (_447)
            _483 <= _476;
        else
            _483 <= _207;
    end
    assign _573 = f_beat_r == _2521;
    assign _574 = f_in_fetch & _573;
    assign _575 = _574 ? _260 : _483;
    assign _579 = _551 ? f_shadow1 : _575;
    assign _5030 = f_pf_got[1:0];
    assign _5032 = _5030 == _1555;
    assign _5033 = f_pf_infl & _5032;
    assign _5034 = _5033 ? _260 : f_shadow2;
    assign _208 = _5034;
    always @(posedge _449) begin
        if (_447)
            f_shadow2 <= _476;
        else
            f_shadow2 <= _208;
    end
    assign _5037 = f_beat_r == _2898;
    assign _5038 = _5037 ? _260 : _480;
    assign _5039 = _551 ? f_shadow2 : _5038;
    assign _5035 = _472 == _1554;
    assign _5040 = _5035 ? _5039 : _480;
    assign _209 = _5040;
    always @(posedge _449) begin
        if (_447)
            _480 <= _476;
        else
            _480 <= _209;
    end
    assign _565 = f_beat_r == _2898;
    assign _566 = f_in_fetch & _565;
    assign _567 = _566 ? _260 : _480;
    assign _571 = _551 ? f_shadow2 : _567;
    assign _5041 = f_pf_got[1:0];
    assign _5043 = _5041 == _3003;
    assign _5044 = f_pf_infl & _5043;
    assign _5045 = _5044 ? _260 : f_shadow3;
    assign _210 = _5045;
    always @(posedge _449) begin
        if (_447)
            f_shadow3 <= _476;
        else
            f_shadow3 <= _210;
    end
    assign _562 = f_pf_infl ? _260 : f_shadow3;
    assign _553 = f_beat_r == _2522;
    assign _554 = f_in_fetch & _553;
    assign _555 = _554 ? _260 : _477;
    assign _563 = _551 ? _562 : _555;
    assign _588 = { _563,
                    _571,
                    _579,
                    _587 };
    assign _589 = _588[175:64];
    assign _593 = _589[23:16];
    assign _594 = _593[7:7];
    assign _633 = _594 ? _632 : _1406;
    assign _660 = _633 < _659;
    assign _661 = _660 ? _659 : _633;
    assign _716 = _661 < _715;
    assign _717 = _716 ? _715 : _661;
    assign _828 = _717 < _827;
    assign _829 = _828 ? _827 : _717;
    always @(posedge _449) begin
        if (_447)
            f_adjage0 <= _1406;
        else
            f_adjage0 <= _829;
    end
    always @* begin
        case (f_winner)
        0:
            _4961 <= f_adjage0;
        1:
            _4961 <= f_adjage1;
        2:
            _4961 <= f_adjage2;
        default:
            _4961 <= f_adjage3;
        endcase
    end
    assign _4963 = f_entry_now ? _1406 : _4961;
    assign _6214 = { _1413,
                     _4963 };
    assign _6211 = _535 + _6266;
    assign _6207 = _535 == _1395;
    assign _6208 = ~ _6207;
    assign _622 = 9'b111111111;
    assign _623 = _615 == _622;
    assign _620 = 6'b111111;
    assign _619 = _615[5:0];
    assign _621 = _619 == _620;
    assign _5046 = 9'b000000001;
    assign _5047 = _615 + _5046;
    assign _5049 = _2927 ? _1605 : _5047;
    assign _211 = _5049;
    always @(posedge _449) begin
        if (_447)
            _615 <= _1605;
        else
            _615 <= _211;
    end
    assign _616 = _615[2:0];
    assign _618 = _616 == _2892;
    assign _612 = _611[63:62];
    always @* begin
        case (_612)
        0:
            f_tick <= vdd;
        1:
            f_tick <= _618;
        2:
            f_tick <= _621;
        default:
            f_tick <= _623;
        endcase
    end
    assign _6209 = f_tick & _6208;
    assign _6212 = _6209 ? _6211 : _535;
    assign _5055 = f_pf_got + _2552;
    assign _5056 = f_pf_infl ? _5055 : f_pf_got;
    assign _5058 = _4160 ? _1406 : _5056;
    assign _5059 = _5053 ? _1406 : _5058;
    assign _212 = _5059;
    always @(posedge _449) begin
        if (_447)
            f_pf_got <= _1406;
        else
            f_pf_got <= _212;
    end
    assign _6199 = f_pf_got[1:0];
    assign _6201 = _6199 == _3808;
    assign _6188 = _1925 & f_fetch_rd;
    assign _2439 = f_pf_n[2:2];
    assign _2440 = ~ _2439;
    assign _2434 = ~ _2424;
    assign _2431 = f_pkt_tx_req1 | _2412;
    assign _2432 = ~ _2431;
    assign _2428 = f_pkt_tx_req0 | _2386;
    assign _2429 = ~ _2428;
    assign _6184 = f_pkt_gh & _5381;
    assign _6182 = f_pkt_g1 & _2412;
    assign _2382 = ~ _2381;
    assign _2377 = ~ _2376;
    assign _6164 = ~ _418;
    assign _6165 = _423 & _6164;
    assign _6166 = _6165 | _2198;
    assign _6169 = _6166 ? _1554 : _1555;
    assign _6157 = ~ _2220;
    assign _6158 = _2212 & _6157;
    assign _6159 = _904 | _6158;
    assign _6160 = _6159 | _6149;
    assign _6162 = _6160 ? _1555 : _6156;
    assign _6143 = g_run_0 + _2552;
    assign _6140 = g_run_0 + _2552;
    assign _6136 = vdd == g_last_0;
    assign _6134 = g_run_0 == _1406;
    assign _6135 = ~ _6134;
    assign _6137 = _6135 & _6136;
    assign _6141 = _6137 ? _6140 : _2552;
    assign _6132 = _400 == _1555;
    assign _6144 = _6132 ? _6143 : _6141;
    assign _6145 = _6144 == _222;
    assign _6126 = g_run_0 + _2552;
    assign _6122 = gnd == g_last_0;
    assign _6120 = g_run_0 == _1406;
    assign _6121 = ~ _6120;
    assign _6123 = _6121 & _6122;
    assign _6127 = _6123 ? _6126 : _2552;
    assign _6118 = _400 == _1555;
    assign _6129 = _6118 ? _1406 : _6127;
    assign _6130 = _6129 == _222;
    assign _6146 = _2542 ? _6145 : _6130;
    assign _6147 = _2154 & _6146;
    assign _6148 = ~ _6147;
    assign _6114 = g_left_0 == _4742;
    assign _6112 = g_left_0 == _4890;
    assign _6115 = _4795 ? _6114 : _6112;
    assign _6107 = g_cnt_0 + _6266;
    assign _6108 = _6107 == _2173;
    assign _6105 = g_cnt_0 == _2173;
    assign _6109 = _2175 ? _6108 : _6105;
    assign _6103 = ~ _2551;
    assign _6104 = _2151 & _6103;
    assign _6110 = _6104 & _6109;
    assign _6116 = _6110 & _6115;
    assign _6149 = _6116 & _6148;
    assign _6151 = _6149 ? _3003 : _6102;
    assign _6153 = _2551 ? _3808 : _6151;
    assign _6099 = _2220 ? _6097 : _3003;
    assign _6093 = _1994 & _1992;
    assign _6095 = _6093 ? _1555 : g_mode_0;
    assign _6097 = _2200 ? _1555 : _6095;
    assign _6100 = _2212 ? _6099 : _6097;
    assign _5090 = _2220 ? _5089 : _5062;
    assign _5091 = _2212 ? _5090 : _5062;
    assign _213 = _5091;
    always @(posedge _449) begin
        if (_447)
            _5062 <= _1398;
        else
            _5062 <= _213;
    end
    assign _5103 = ~ _5089;
    assign _5101 = ~ f_lane0_out;
    assign _5102 = _5089 ? f_lane0_out : _5101;
    always @* begin
        case (_414)
        0:
            _5104 <= _5089;
        1:
            _5104 <= _5102;
        2:
            _5104 <= _5103;
        default:
            _5104 <= _5089;
        endcase
    end
    assign _5105 = _2220 ? _5104 : _2849;
    assign _5106 = _2212 ? _5105 : f_lane0_out;
    assign _5098 = ~ _2211;
    assign _5095 = _414 == _1555;
    assign _5092 = ~ _423;
    assign _5093 = _1972 & _5092;
    assign _5096 = _5093 & _5095;
    assign _5097 = _5096 & _2150;
    assign _5099 = _5097 & _5098;
    assign _5107 = _5099 ? _5062 : _5106;
    assign _5109 = _2517 ? _2849 : _5107;
    assign _5111 = _2195 ? _2849 : _5109;
    assign _5113 = _2502 ? _2849 : _5111;
    assign _5115 = _2500 ? _2849 : _5113;
    assign _214 = _5115;
    always @(posedge _449) begin
        if (_447)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _214;
    end
    assign _2515 = _1985 == f_lane0_out;
    assign _2516 = ~ _2515;
    assign _2509 = _414 == _1555;
    assign _2510 = ~ _2509;
    assign _2506 = ~ _418;
    assign _216 = host_lane0_readback;
    assign _2503 = ~ _423;
    assign _2504 = _1972 & _2503;
    assign _2505 = _2504 & _216;
    assign _2507 = _2505 & _2506;
    assign _2511 = _2507 & _2510;
    assign _2512 = _2511 & _2150;
    assign _2517 = _2512 & _2516;
    assign _6102 = _2517 ? _3808 : _6100;
    assign _2128 = _2122 == _1513;
    assign _2125 = _2043 == _2122;
    assign _2116 = _412[15:2];
    assign _2117 = { _3808,
                     _2116 };
    assign _2113 = _412[15:1];
    assign _2114 = { _1398,
                     _2113 };
    assign _2118 = _2114 + _2117;
    assign _2110 = _412[15:1];
    assign _2111 = { _1398,
                     _2110 };
    assign _2108 = _423 & _1996;
    assign _2119 = _2108 ? _2118 : _2111;
    always @(posedge _449) begin
        if (_447)
            _2122 <= _1513;
        else
            _2122 <= _2119;
    end
    assign _2123 = g_ph_0 == _2122;
    assign _2107 = ~ _2106;
    assign _2124 = _2107 & _2123;
    assign _2099 = ~ g_hoff_0;
    assign _2076 = _2073[17:0];
    assign _2072 = 19'b0000000000000000000;
    assign _2070 = _2010 + _2012;
    always @(posedge _449) begin
        if (_447)
            _2073 <= _2072;
        else
            _2073 <= _2070;
    end
    assign _2074 = _2073[18:18];
    assign _2075 = ~ _2074;
    assign _2077 = { _2075,
                     _2076 };
    assign _2068 = _2060[17:0];
    assign _2066 = _2060[18:18];
    assign _2067 = ~ _2066;
    assign _2069 = { _2067,
                     _2068 };
    assign _2078 = _2069 < _2077;
    assign _2063 = _2060[17:0];
    assign _2058 = ~ _2038;
    assign _2057 = ~ _2056;
    assign _2059 = _2057 & _2058;
    assign _2053 = { gnd,
                     g_ph_0 };
    assign _2046 = g_ph_0 == _1513;
    assign _2047 = { _2046,
                     _2046 };
    assign _2048 = { _2047,
                     _2047 };
    assign _2049 = { _2048,
                     _2048 };
    assign _2050 = { _2049,
                     _2049 };
    assign _2051 = { _2050,
                     _2046 };
    assign _2044 = { gnd,
                     _2043 };
    assign _2052 = _2044 | _2051;
    assign _2037 = ~ _2036;
    assign _6089 = ~ g_hoff_0;
    assign _6086 = _1994 & _1992;
    assign _6087 = _6086 & _1996;
    assign _6088 = _6087 ? _2036 : g_hoff_0;
    assign _2102 = _2086 < g_ph_0;
    assign _2103 = ~ _2102;
    assign _2043 = g_ph_0 - _6266;
    assign _6072 = g_ph_0 + _6266;
    assign _6073 = _2106 ? _6072 : g_ph_0;
    assign _6074 = _2100 ? _2043 : _6073;
    assign _6076 = _1999 ? _1513 : _6074;
    assign _6078 = _6076 + _6266;
    assign _5147 = _5143 == _1468;
    assign _5139 = { gnd,
                     _412 };
    always @(posedge _449) begin
        if (_447)
            _5142 <= _1468;
        else
            _5142 <= _5139;
    end
    assign _5134 = 17'b00000000000000001;
    assign _5133 = { gnd,
                     _412 };
    assign _5135 = _5133 - _5134;
    always @(posedge _449) begin
        if (_447)
            _5138 <= _1468;
        else
            _5138 <= _5135;
    end
    assign _218 = host_lane0_div_frac;
    assign _5151 = { gnd,
                     _218 };
    assign _5153 = _5152[7:0];
    assign _5154 = _5149 ? _5153 : _5124;
    assign _5155 = _5121 ? _5154 : _5124;
    assign _5157 = _2502 ? _1563 : _5155;
    assign _219 = _5157;
    always @(posedge _449) begin
        if (_447)
            _5124 <= _1563;
        else
            _5124 <= _219;
    end
    assign _5150 = { gnd,
                     _5124 };
    assign _5152 = _5150 + _5151;
    assign _5158 = _5152[8:8];
    assign _5159 = _5149 ? _5158 : g_extra;
    assign _5160 = _5121 ? _5159 : g_extra;
    assign _5162 = _2502 ? _1398 : _5160;
    assign _220 = _5162;
    always @(posedge _449) begin
        if (_447)
            g_extra <= _1398;
        else
            g_extra <= _220;
    end
    assign _5143 = g_extra ? _5142 : _5138;
    assign _5129 = { gnd,
                     g_ph_0 };
    assign _5144 = _5129 == _5143;
    assign _5127 = ~ _2106;
    assign _5126 = ~ _2100;
    assign _5128 = _5126 & _5127;
    assign _5145 = _5128 & _5144;
    assign _5148 = _1999 ? _5147 : _5145;
    assign _5125 = ~ _418;
    assign _5149 = _5125 & _5148;
    assign _6080 = _5149 ? _1513 : _6078;
    assign _5120 = ~ _418;
    assign _6069 = ~ _2262;
    assign _6062 = _2381 ? _2849 : _2376;
    assign _2822 = ~ _2821;
    assign _2815 = g_bitpos_0 == _1406;
    assign _222 = host_lane0_stuff_len;
    assign _6051 = g_run_0 + _2552;
    assign _6052 = _2542 ? _6051 : _1406;
    assign _6047 = g_run_0 + _2552;
    assign _6043 = _2542 == g_last_0;
    assign _6041 = g_run_0 == _1406;
    assign _6042 = ~ _6041;
    assign _6044 = _6042 & _6043;
    assign _6048 = _6044 ? _6047 : _2552;
    assign _6039 = _400 == _1555;
    assign _6053 = _6039 ? _6052 : _6048;
    assign _6054 = _2551 ? _6037 : _6053;
    assign _6033 = g_run_0 + _2552;
    assign _6034 = _5089 ? _6033 : _1406;
    assign _6029 = g_run_0 + _2552;
    assign _6025 = _5089 == g_last_0;
    assign _6023 = g_run_0 == _1406;
    assign _6024 = ~ _6023;
    assign _6026 = _6024 & _6025;
    assign _6030 = _6026 ? _6029 : _2552;
    assign _6021 = _400 == _1555;
    assign _6035 = _6021 ? _6034 : _6030;
    assign _5178 = _5177 ? _5175 : g_lim;
    assign _5179 = g_len_cap ? _5178 : g_lim;
    assign _223 = _5179;
    always @(posedge _449) begin
        if (_447)
            g_lim <= _1563;
        else
            g_lim <= _223;
    end
    assign _2172 = { _1563,
                     g_lim };
    assign _225 = host_lane0_frame_bits;
    assign _4773 = g_sr[14:0];
    assign _4774 = { _4773,
                     _2542 };
    assign _5180 = _2160 ? _4774 : g_sr;
    assign _5181 = _2551 ? g_sr : _5180;
    assign _5182 = _2151 ? _5181 : g_sr;
    assign _5184 = _2502 ? _1513 : _5182;
    assign _226 = _5184;
    always @(posedge _449) begin
        if (_447)
            g_sr <= _1513;
        else
            g_sr <= _226;
    end
    assign _5170 = g_sr[3:0];
    assign _228 = host_lane0_len_max;
    assign _5171 = _228 < _5170;
    assign _5172 = _5171 ? _228 : _5170;
    assign _5174 = { _1398,
                     _5172,
                     _1406 };
    assign _5168 = { _3808,
                     _377 };
    assign _5175 = _5168 + _5174;
    assign _5176 = { _1563,
                     _5175 };
    assign _5177 = _5176 < _225;
    assign _5205 = _5177 ? _2849 : g_len_known;
    assign _5191 = g_cnt_0[5:0];
    assign _5192 = _5191 == _384;
    assign _5187 = g_cnt_0[15:6];
    assign _5189 = _5187 == _1410;
    assign _5185 = ~ _386;
    assign _230 = host_lane0_len_en;
    assign _5186 = _230 & _5185;
    assign _5190 = _5186 & _5189;
    assign _5193 = _5190 & _5192;
    assign _5195 = _5193 ? _2849 : g_len_cap;
    assign _5196 = _2175 ? _5195 : g_len_cap;
    assign _5197 = _2160 ? _5196 : g_len_cap;
    assign _5198 = _2551 ? g_len_cap : _5197;
    assign _5199 = _2151 ? _5198 : g_len_cap;
    assign _5201 = g_len_cap ? _1398 : _5199;
    assign _5203 = _2502 ? _1398 : _5201;
    assign _231 = _5203;
    always @(posedge _449) begin
        if (_447)
            g_len_cap <= _1398;
        else
            g_len_cap <= _231;
    end
    assign _5206 = g_len_cap ? _5205 : g_len_known;
    assign _5208 = _2502 ? _1398 : _5206;
    assign _232 = _5208;
    always @(posedge _449) begin
        if (_447)
            g_len_known <= _1398;
        else
            g_len_known <= _232;
    end
    assign _2173 = g_len_known ? _2172 : _225;
    assign _6013 = g_cnt_0 + _6266;
    assign _6014 = _2175 ? _6013 : _6011;
    assign _6015 = _2160 ? _6014 : _6011;
    assign _5988 = _2551 ? _5987 : _2542;
    assign _5086 = _5078[7:7];
    assign _5085 = _5078[6:6];
    assign _5084 = _5078[5:5];
    assign _5083 = _5078[4:4];
    assign _5082 = _5078[3:3];
    assign _5081 = _5078[2:2];
    assign _5080 = _5078[1:1];
    assign _5076 = _5068[7:7];
    assign _5075 = _5068[6:6];
    assign _5074 = _5068[5:5];
    assign _5073 = _5068[4:4];
    assign _5072 = _5068[3:3];
    assign _5071 = _5068[2:2];
    assign _5070 = _5068[1:1];
    assign _5217 = f_pkt_g0 & f_pkt_tx_req0;
    assign _5219 = _5216 ? _1398 : _5217;
    assign _5221 = _5214 ? _1398 : _5219;
    assign _233 = _5221;
    always @(posedge _449) begin
        if (_447)
            _2381 <= _1398;
        else
            _2381 <= _233;
    end
    assign _5225 = _2381 ? _2496 : _5224;
    assign _234 = _5225;
    always @(posedge _449) begin
        if (_447)
            _5224 <= _1563;
        else
            _5224 <= _234;
    end
    assign _235 = _5224;
    assign _5063 = ~ _423;
    assign _5064 = _425 & _5063;
    assign _5065 = _5064 ? _235 : _4480;
    assign _236 = _2376;
    assign _2820 = ~ _236;
    assign _5889 = _372 + _4742;
    assign _5887 = _372 - _4742;
    assign _5890 = _4285 ? _5889 : _5887;
    assign _2627 = _372 == _880;
    assign _4284 = ~ _2627;
    assign _4281 = ~ _370;
    assign _238 = host_tx_push;
    assign _4282 = _238 & _4281;
    assign _5883 = _5474 ? _2657 : _1398;
    assign _2658 = _352 & _366;
    assign _2659 = ~ _2658;
    assign _1894 = ~ g_rx_push;
    assign _1888 = g_bitpos + _2552;
    assign _1883 = ~ _1820;
    assign g_tx_bit = _1873 & _1881;
    assign _1884 = g_tx_bit & _1883;
    assign _1885 = _1884 & g_data_left;
    assign _1886 = _1845 | _1885;
    assign _1889 = _1886 ? _1888 : g_bitpos;
    assign _1891 = _1889 == _1406;
    assign _1892 = ~ _1891;
    assign _1857 = _1856 & _366;
    assign _1893 = _1857 & _1892;
    assign _1895 = _1893 & _1894;
    always @(posedge _449) begin
        if (_447)
            _1898 <= _1398;
        else
            _1898 <= _1895;
    end
    assign _1850 = g_bitpos == _2892;
    assign _1841 = g_cnt[5:0];
    assign _1842 = _1841 < _254;
    assign _1843 = ~ _1842;
    assign _1837 = g_cnt[15:6];
    assign _1839 = _1837 == _1410;
    assign _1840 = ~ _1839;
    assign _1844 = _1840 | _1843;
    assign _5871 = ~ _362;
    assign _5872 = _366 & _5871;
    assign _5873 = _5872 | _1859;
    assign _5876 = _5873 ? _1554 : _1555;
    assign _5864 = ~ _1881;
    assign _5865 = _1873 & _5864;
    assign _5866 = _918 | _5865;
    assign _5867 = _5866 | _5856;
    assign _5869 = _5867 ? _1555 : _5863;
    assign _5850 = g_run + _2552;
    assign _5847 = g_run + _2552;
    assign _5843 = vdd == g_last;
    assign _5841 = g_run == _1406;
    assign _5842 = ~ _5841;
    assign _5844 = _5842 & _5843;
    assign _5848 = _5844 ? _5847 : _2552;
    assign _5839 = _344 == _1555;
    assign _5851 = _5839 ? _5850 : _5848;
    assign _5852 = _5851 == _246;
    assign _5833 = g_run + _2552;
    assign _5829 = gnd == g_last;
    assign _5827 = g_run == _1406;
    assign _5828 = ~ _5827;
    assign _5830 = _5828 & _5829;
    assign _5834 = _5830 ? _5833 : _2552;
    assign _5825 = _344 == _1555;
    assign _5836 = _5825 ? _1406 : _5834;
    assign _5837 = _5836 == _246;
    assign _5853 = _2603 ? _5852 : _5837;
    assign _5854 = _1815 & _5853;
    assign _5855 = ~ _5854;
    assign _5821 = g_left == _4742;
    assign _5819 = g_left == _4890;
    assign _5822 = _4719 ? _5821 : _5819;
    assign _5814 = g_cnt + _6266;
    assign _5815 = _5814 == _1834;
    assign _5812 = g_cnt == _1834;
    assign _5816 = _1836 ? _5815 : _5812;
    assign _5810 = ~ _2612;
    assign _5811 = _1812 & _5810;
    assign _5817 = _5811 & _5816;
    assign _5823 = _5817 & _5822;
    assign _5856 = _5823 & _5855;
    assign _5858 = _5856 ? _3003 : _5809;
    assign _5860 = _2612 ? _3808 : _5858;
    assign _5806 = _1881 ? _5804 : _3003;
    assign _5800 = _1652 & _1650;
    assign _5802 = _5800 ? _1555 : g_mode;
    assign _5804 = _1861 ? _1555 : _5802;
    assign _5807 = _1873 ? _5806 : _5804;
    assign _5256 = _1881 ? _5255 : _5228;
    assign _5257 = _1873 ? _5256 : _5228;
    assign _239 = _5257;
    always @(posedge _449) begin
        if (_447)
            _5228 <= _1398;
        else
            _5228 <= _239;
    end
    assign _5269 = ~ _5255;
    assign _5267 = ~ f_lane1_out;
    assign _5268 = _5255 ? f_lane1_out : _5267;
    always @* begin
        case (_360)
        0:
            _5270 <= _5255;
        1:
            _5270 <= _5268;
        2:
            _5270 <= _5269;
        default:
            _5270 <= _5255;
        endcase
    end
    assign _5271 = _1881 ? _5270 : _2849;
    assign _5272 = _1873 ? _5271 : f_lane1_out;
    assign _5264 = ~ _1872;
    assign _5261 = _360 == _1555;
    assign _5258 = ~ _366;
    assign _5259 = _1630 & _5258;
    assign _5262 = _5259 & _5261;
    assign _5263 = _5262 & _1811;
    assign _5265 = _5263 & _5264;
    assign _5273 = _5265 ? _5228 : _5272;
    assign _5275 = _2578 ? _2849 : _5273;
    assign _5277 = _1856 ? _2849 : _5275;
    assign _5279 = _2563 ? _2849 : _5277;
    assign _5281 = _2561 ? _2849 : _5279;
    assign _240 = _5281;
    always @(posedge _449) begin
        if (_447)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _240;
    end
    assign _2576 = _1643 == f_lane1_out;
    assign _2577 = ~ _2576;
    assign _1789 = _1783 == _1513;
    assign _1786 = _1704 == _1783;
    assign _1777 = _356[15:2];
    assign _1778 = { _3808,
                     _1777 };
    assign _1774 = _356[15:1];
    assign _1775 = { _1398,
                     _1774 };
    assign _1779 = _1775 + _1778;
    assign _1771 = _356[15:1];
    assign _1772 = { _1398,
                     _1771 };
    assign _1769 = _366 & _1654;
    assign _1780 = _1769 ? _1779 : _1772;
    always @(posedge _449) begin
        if (_447)
            _1783 <= _1513;
        else
            _1783 <= _1780;
    end
    assign _1784 = g_ph == _1783;
    assign _1768 = ~ _1767;
    assign _1785 = _1768 & _1784;
    assign _1760 = ~ g_hoff;
    assign _1737 = _1734[17:0];
    assign _1731 = _1668 + _1670;
    always @(posedge _449) begin
        if (_447)
            _1734 <= _2072;
        else
            _1734 <= _1731;
    end
    assign _1735 = _1734[18:18];
    assign _1736 = ~ _1735;
    assign _1738 = { _1736,
                     _1737 };
    assign _1729 = _1721[17:0];
    assign _1727 = _1721[18:18];
    assign _1728 = ~ _1727;
    assign _1730 = { _1728,
                     _1729 };
    assign _1739 = _1730 < _1738;
    assign _1724 = _1721[17:0];
    assign _1719 = ~ _1699;
    assign _1718 = ~ _1717;
    assign _1720 = _1718 & _1719;
    assign _1714 = { gnd,
                     g_ph };
    assign _1707 = g_ph == _1513;
    assign _1708 = { _1707,
                     _1707 };
    assign _1709 = { _1708,
                     _1708 };
    assign _1710 = { _1709,
                     _1709 };
    assign _1711 = { _1710,
                     _1710 };
    assign _1712 = { _1711,
                     _1707 };
    assign _1705 = { gnd,
                     _1704 };
    assign _1713 = _1705 | _1712;
    assign _1698 = ~ _1697;
    assign _5796 = ~ g_hoff;
    assign _5793 = _1652 & _1650;
    assign _5794 = _5793 & _1654;
    assign _5795 = _5794 ? _1697 : g_hoff;
    assign _1763 = _1747 < g_ph;
    assign _1764 = ~ _1763;
    assign _1704 = g_ph - _6266;
    assign _5779 = g_ph + _6266;
    assign _5780 = _1767 ? _5779 : g_ph;
    assign _5781 = _1761 ? _1704 : _5780;
    assign _5783 = _1657 ? _1513 : _5781;
    assign _5785 = _5783 + _6266;
    assign _5313 = _5309 == _1468;
    assign _5305 = { gnd,
                     _356 };
    always @(posedge _449) begin
        if (_447)
            _5308 <= _1468;
        else
            _5308 <= _5305;
    end
    assign _5299 = { gnd,
                     _356 };
    assign _5301 = _5299 - _5134;
    always @(posedge _449) begin
        if (_447)
            _5304 <= _1468;
        else
            _5304 <= _5301;
    end
    assign _242 = host_lane1_div_frac;
    assign _5317 = { gnd,
                     _242 };
    assign _5319 = _5318[7:0];
    assign _5320 = _5315 ? _5319 : _5290;
    assign _5321 = _5287 ? _5320 : _5290;
    assign _5323 = _2563 ? _1563 : _5321;
    assign _243 = _5323;
    always @(posedge _449) begin
        if (_447)
            _5290 <= _1563;
        else
            _5290 <= _243;
    end
    assign _5316 = { gnd,
                     _5290 };
    assign _5318 = _5316 + _5317;
    assign _5324 = _5318[8:8];
    assign _5325 = _5315 ? _5324 : g_extra_0;
    assign _5326 = _5287 ? _5325 : g_extra_0;
    assign _5328 = _2563 ? _1398 : _5326;
    assign _244 = _5328;
    always @(posedge _449) begin
        if (_447)
            g_extra_0 <= _1398;
        else
            g_extra_0 <= _244;
    end
    assign _5309 = g_extra_0 ? _5308 : _5304;
    assign _5295 = { gnd,
                     g_ph };
    assign _5310 = _5295 == _5309;
    assign _5293 = ~ _1767;
    assign _5292 = ~ _1761;
    assign _5294 = _5292 & _5293;
    assign _5311 = _5294 & _5310;
    assign _5314 = _1657 ? _5313 : _5311;
    assign _5291 = ~ _362;
    assign _5315 = _5291 & _5314;
    assign _5787 = _5315 ? _1513 : _5785;
    assign _5286 = ~ _362;
    assign _5776 = ~ _1962;
    assign _5769 = _2407 ? _2849 : _2402;
    assign _2838 = ~ _2837;
    assign _2831 = g_bitpos == _1406;
    assign _246 = host_lane1_stuff_len;
    assign _5758 = g_run + _2552;
    assign _5759 = _2603 ? _5758 : _1406;
    assign _5754 = g_run + _2552;
    assign _5750 = _2603 == g_last;
    assign _5748 = g_run == _1406;
    assign _5749 = ~ _5748;
    assign _5751 = _5749 & _5750;
    assign _5755 = _5751 ? _5754 : _2552;
    assign _5746 = _344 == _1555;
    assign _5760 = _5746 ? _5759 : _5755;
    assign _5761 = _2612 ? _5744 : _5760;
    assign _5740 = g_run + _2552;
    assign _5741 = _5255 ? _5740 : _1406;
    assign _5736 = g_run + _2552;
    assign _5732 = _5255 == g_last;
    assign _5730 = g_run == _1406;
    assign _5731 = ~ _5730;
    assign _5733 = _5731 & _5732;
    assign _5737 = _5733 ? _5736 : _2552;
    assign _5728 = _344 == _1555;
    assign _5742 = _5728 ? _5741 : _5737;
    assign _5344 = _5343 ? _5341 : g_lim_0;
    assign _5345 = g_len_cap_0 ? _5344 : g_lim_0;
    assign _247 = _5345;
    always @(posedge _449) begin
        if (_447)
            g_lim_0 <= _1563;
        else
            g_lim_0 <= _247;
    end
    assign _1833 = { _1563,
                     g_lim_0 };
    assign _249 = host_lane1_frame_bits;
    assign _4697 = g_sr_0[14:0];
    assign _4698 = { _4697,
                     _2603 };
    assign _5346 = _1821 ? _4698 : g_sr_0;
    assign _5347 = _2612 ? g_sr_0 : _5346;
    assign _5348 = _1812 ? _5347 : g_sr_0;
    assign _5350 = _2563 ? _1513 : _5348;
    assign _250 = _5350;
    always @(posedge _449) begin
        if (_447)
            g_sr_0 <= _1513;
        else
            g_sr_0 <= _250;
    end
    assign _5336 = g_sr_0[3:0];
    assign _252 = host_lane1_len_max;
    assign _5337 = _252 < _5336;
    assign _5338 = _5337 ? _252 : _5336;
    assign _5340 = { _1398,
                     _5338,
                     _1406 };
    assign _254 = host_lane1_skip;
    assign _5334 = { _3808,
                     _254 };
    assign _5341 = _5334 + _5340;
    assign _5342 = { _1563,
                     _5341 };
    assign _5343 = _5342 < _249;
    assign _5371 = _5343 ? _2849 : g_len_known_0;
    assign _5357 = g_cnt[5:0];
    assign _5358 = _5357 == _328;
    assign _5353 = g_cnt[15:6];
    assign _5355 = _5353 == _1410;
    assign _5351 = ~ _330;
    assign _256 = host_lane1_len_en;
    assign _5352 = _256 & _5351;
    assign _5356 = _5352 & _5355;
    assign _5359 = _5356 & _5358;
    assign _5361 = _5359 ? _2849 : g_len_cap_0;
    assign _5362 = _1836 ? _5361 : g_len_cap_0;
    assign _5363 = _1821 ? _5362 : g_len_cap_0;
    assign _5364 = _2612 ? g_len_cap_0 : _5363;
    assign _5365 = _1812 ? _5364 : g_len_cap_0;
    assign _5367 = g_len_cap_0 ? _1398 : _5365;
    assign _5369 = _2563 ? _1398 : _5367;
    assign _257 = _5369;
    always @(posedge _449) begin
        if (_447)
            g_len_cap_0 <= _1398;
        else
            g_len_cap_0 <= _257;
    end
    assign _5372 = g_len_cap_0 ? _5371 : g_len_known_0;
    assign _5374 = _2563 ? _1398 : _5372;
    assign _258 = _5374;
    always @(posedge _449) begin
        if (_447)
            g_len_known_0 <= _1398;
        else
            g_len_known_0 <= _258;
    end
    assign _1834 = g_len_known_0 ? _1833 : _249;
    assign _5720 = g_cnt + _6266;
    assign _5721 = _1836 ? _5720 : _5718;
    assign _5722 = _1821 ? _5721 : _5718;
    assign _5695 = _2612 ? _5694 : _2603;
    assign _5252 = _5244[7:7];
    assign _5251 = _5244[6:6];
    assign _5250 = _5244[5:5];
    assign _5249 = _5244[4:4];
    assign _5248 = _5244[3:3];
    assign _5247 = _5244[2:2];
    assign _5246 = _5244[1:1];
    assign _5242 = _5234[7:7];
    assign _5241 = _5234[6:6];
    assign _5240 = _5234[5:5];
    assign _5239 = _5234[4:4];
    assign _5238 = _5234[3:3];
    assign _5237 = _5234[2:2];
    assign _5236 = _5234[1:1];
    assign _2495 = _260[127:120];
    assign _2494 = _260[119:112];
    assign _2493 = _260[111:104];
    assign _2492 = _260[103:96];
    assign _2491 = _260[95:88];
    assign _2490 = _260[87:80];
    assign _2489 = _260[79:72];
    assign _2488 = _260[71:64];
    assign _2487 = _260[63:56];
    assign _2486 = _260[55:48];
    assign _2485 = _260[47:40];
    assign _2484 = _260[39:32];
    assign _2483 = _260[31:24];
    assign _2482 = _260[23:16];
    assign _2481 = _260[15:8];
    assign _260 = ram_rec_rdata;
    assign _2480 = _260[7:0];
    always @* begin
        case (_1944)
        0:
            _2277 <= f_pkt_wa0;
        1:
            _2277 <= f_pkt_wa1;
        2:
            _2277 <= _2276;
        default:
            _2277 <= _2276;
        endcase
    end
    assign _2446 = f_pkt_addr0[12:0];
    assign _5375 = f_pkt_addr0[12:0];
    assign _5376 = f_pkt_acc0 ? _5375 : f_pkt_wa0;
    assign _261 = _5376;
    always @(posedge _449) begin
        if (_447)
            f_pkt_wa0 <= _1413;
        else
            f_pkt_wa0 <= _261;
    end
    assign _2447 = f_pkt_tx_req0 ? _2446 : f_pkt_wa0;
    assign _2443 = f_pkt_addr1[12:0];
    assign _5377 = f_pkt_addr1[12:0];
    assign _5378 = f_pkt_acc1 ? _5377 : f_pkt_wa1;
    assign _262 = _5378;
    always @(posedge _449) begin
        if (_447)
            f_pkt_wa1 <= _1413;
        else
            f_pkt_wa1 <= _262;
    end
    assign _2444 = f_pkt_tx_req1 ? _2443 : f_pkt_wa1;
    assign _1620 = ~ f_sweeping;
    assign _264 = host_pkt_addr;
    assign _1608 = { gnd,
                     _264 };
    assign _1614 = _1608 < _1613;
    assign _1615 = _267 & _1614;
    assign _5382 = ~ _5381;
    assign _5383 = f_pkt_gh & _5382;
    assign _265 = _5383;
    always @(posedge _449) begin
        if (_447)
            _2473 <= _1398;
        else
            _2473 <= _265;
    end
    assign _5389 = _1944 == _1555;
    assign _5390 = f_rmw_go & _5389;
    assign _267 = host_pkt_we;
    assign _5384 = _1621 ? _267 : _5381;
    assign _268 = _5384;
    always @(posedge _449) begin
        if (_447)
            _5381 <= _1398;
        else
            _5381 <= _268;
    end
    assign _5386 = ~ _5381;
    assign _2419 = f_pkt_tx_req1 | _2412;
    assign _2420 = ~ _2419;
    assign _2416 = f_pkt_tx_req0 | _2386;
    assign _2417 = ~ _2416;
    assign _2418 = _2365 & _2417;
    assign _2421 = _2418 & _2420;
    assign f_pkt_gh = _2421 & _2424;
    assign _5387 = f_pkt_gh & _5386;
    assign _5391 = _5387 | _5390;
    assign _5393 = _5391 ? _1398 : _2424;
    assign _5395 = _1621 ? _2849 : _5393;
    assign _5397 = f_spec_we ? _1398 : _5395;
    assign _269 = _5397;
    always @(posedge _449) begin
        if (_447)
            _2424 <= _1398;
        else
            _2424 <= _269;
    end
    assign _5398 = _2424 | _2473;
    assign _270 = _5398;
    assign _1616 = _270 | _1615;
    assign _1617 = _272 & _1616;
    assign _1618 = ~ _1617;
    assign _272 = host_pkt_req;
    assign _1619 = _272 & _1618;
    assign _1621 = _1619 & _1620;
    assign _5399 = _1621 ? _264 : _2276;
    assign _273 = _5399;
    always @(posedge _449) begin
        if (_447)
            _2276 <= _1413;
        else
            _2276 <= _273;
    end
    assign _2445 = f_pkt_g1 ? _2444 : _2276;
    assign _2448 = f_pkt_g0 ? _2447 : _2445;
    assign _2449 = f_rmw_go ? _2277 : _2448;
    assign _5400 = _2449[3:0];
    assign _274 = _5400;
    always @(posedge _449) begin
        if (_447)
            _2479 <= _2355;
        else
            _2479 <= _274;
    end
    always @* begin
        case (_2479)
        0:
            _2496 <= _2480;
        1:
            _2496 <= _2481;
        2:
            _2496 <= _2482;
        3:
            _2496 <= _2483;
        4:
            _2496 <= _2484;
        5:
            _2496 <= _2485;
        6:
            _2496 <= _2486;
        7:
            _2496 <= _2487;
        8:
            _2496 <= _2488;
        9:
            _2496 <= _2489;
        10:
            _2496 <= _2490;
        11:
            _2496 <= _2491;
        12:
            _2496 <= _2492;
        13:
            _2496 <= _2493;
        14:
            _2496 <= _2494;
        default:
            _2496 <= _2495;
        endcase
    end
    assign _2411 = _352 & _366;
    assign _2412 = _2411 & f_pkt_wv1;
    assign _1960 = f_pkt_addr1 < _1613;
    assign _1961 = ~ _1960;
    assign _1955 = { gnd,
                     _1952 };
    assign _276 = host_pkt1_start;
    assign _1954 = { gnd,
                     _276 };
    assign f_pkt_addr1 = _1954 + _1955;
    assign _1957 = f_pkt_addr1[13:13];
    assign _1958 = ~ _1957;
    assign _278 = host_pkt1_len;
    assign _5413 = 13'b0000000000001;
    assign _5414 = _1952 + _5413;
    assign _5411 = _1952 + _5413;
    assign _5409 = f_pkt_g1 & f_pkt_tx_req1;
    assign _5412 = _5409 ? _5411 : _1952;
    assign _1946 = _1944 == _1554;
    assign f_pkt_wr1 = f_rmw_go & _1946;
    assign _5402 = f_pkt_wr1 ? _1398 : f_pkt_wv1;
    assign _5404 = f_pkt_acc1 ? _2849 : _5402;
    assign _5406 = f_spec_we ? _1398 : _5404;
    assign _279 = _5406;
    always @(posedge _449) begin
        if (_447)
            f_pkt_wv1 <= _1398;
        else
            f_pkt_wv1 <= _279;
    end
    assign _1905 = ~ f_pkt_wv1;
    assign _1948 = _1905 | f_pkt_wr1;
    assign _1900 = _352 & _366;
    assign f_pkt_push1 = _1899 & _1900;
    assign _1949 = f_pkt_push1 & _1948;
    assign f_pkt_acc1 = _1949 & _1962;
    assign _5415 = f_pkt_acc1 ? _5414 : _5412;
    assign _5417 = _5408 ? _1413 : _5415;
    assign _280 = _5417;
    always @(posedge _449) begin
        if (_447)
            _1952 <= _1413;
        else
            _1952 <= _280;
    end
    assign _1953 = _1952 < _278;
    assign _1959 = _1953 & _1958;
    assign _1962 = _1959 & _1961;
    assign _2408 = ~ _2407;
    assign _2403 = ~ _2402;
    assign _2398 = _1652 | _1630;
    assign _5425 = _5408 ? _2849 : _2396;
    assign _5427 = _5423 ? _1398 : _5425;
    assign _281 = _5427;
    always @(posedge _449) begin
        if (_447)
            _2396 <= _1398;
        else
            _2396 <= _281;
    end
    assign _2392 = ~ _366;
    assign _2393 = _352 & _2392;
    assign _2397 = _2393 & _2396;
    assign _2399 = _2397 & _2398;
    assign _2404 = _2399 & _2403;
    assign _2409 = _2404 & _2408;
    assign f_pkt_tx_req1 = _2409 & _1962;
    assign _2413 = f_pkt_tx_req1 | _2412;
    assign _5451 = f_pkt_wr0 ? _1398 : f_pkt_wv0;
    assign _1610 = 8'b10000000;
    assign _5431 = _1610 < _283;
    assign _283 = host_spec_locs;
    assign _5429 = _283 == _1563;
    assign _5432 = _5429 | _5431;
    assign _5434 = _5432 ? _1610 : _283;
    assign _5435 = f_spec_we ? _5434 : _1611;
    assign _284 = _5435;
    always @(posedge _449) begin
        if (_447)
            _1611 <= _1610;
        else
            _1611 <= _284;
    end
    assign _1613 = { _1611,
                     _4890 };
    assign _2260 = f_pkt_addr0 < _1613;
    assign _2261 = ~ _2260;
    assign _2255 = { gnd,
                     _2252 };
    assign _286 = host_pkt0_start;
    assign _2254 = { gnd,
                     _286 };
    assign f_pkt_addr0 = _2254 + _2255;
    assign _2257 = f_pkt_addr0[13:13];
    assign _2258 = ~ _2257;
    assign _288 = host_pkt0_len;
    assign _5441 = _2252 + _5413;
    assign _5438 = _2252 + _5413;
    assign _5436 = f_pkt_g0 & f_pkt_tx_req0;
    assign _5439 = _5436 ? _5438 : _2252;
    assign _5442 = f_pkt_acc0 ? _5441 : _5439;
    assign _5444 = _5216 ? _1413 : _5442;
    assign _289 = _5444;
    always @(posedge _449) begin
        if (_447)
            _2252 <= _1413;
        else
            _2252 <= _289;
    end
    assign _2253 = _2252 < _288;
    assign _2259 = _2253 & _2258;
    assign _2262 = _2259 & _2261;
    assign _5447 = f_pkt_g1 ? _1554 : _1555;
    assign _5449 = f_pkt_g0 ? _3808 : _5447;
    assign _290 = _5449;
    always @(posedge _449) begin
        if (_447)
            _1944 <= _3808;
        else
            _1944 <= _290;
    end
    assign _2246 = _1944 == _3808;
    assign _1940 = ~ _1939;
    assign f_rmw_go = _1908 & _1940;
    assign f_pkt_wr0 = f_rmw_go & _2246;
    assign _2244 = ~ f_pkt_wv0;
    assign _2248 = _2244 | f_pkt_wr0;
    assign _2239 = _425 & _423;
    assign f_pkt_push0 = _2238 & _2239;
    assign _2249 = f_pkt_push0 & _2248;
    assign f_pkt_acc0 = _2249 & _2262;
    assign _5453 = f_pkt_acc0 ? _2849 : _5451;
    assign _5455 = f_spec_we ? _1398 : _5453;
    assign _291 = _5455;
    always @(posedge _449) begin
        if (_447)
            f_pkt_wv0 <= _1398;
        else
            f_pkt_wv0 <= _291;
    end
    assign _2385 = _425 & _423;
    assign _2386 = _2385 & f_pkt_wv0;
    assign _2389 = f_pkt_tx_req0 | _2386;
    assign _2390 = ~ _2389;
    assign _2391 = _2365 & _2390;
    assign f_pkt_g1 = _2391 & _2413;
    assign _5456 = f_pkt_g1 & f_pkt_tx_req1;
    assign _5458 = _5408 ? _1398 : _5456;
    assign _5460 = _5423 ? _1398 : _5458;
    assign _292 = _5460;
    always @(posedge _449) begin
        if (_447)
            _2407 <= _1398;
        else
            _2407 <= _292;
    end
    assign _5464 = _2407 ? _2496 : _5463;
    assign _293 = _5464;
    always @(posedge _449) begin
        if (_447)
            _5463 <= _1563;
        else
            _5463 <= _293;
    end
    assign _294 = _5463;
    assign _4476 = _4288 == _3800;
    assign _4477 = _4285 & _4476;
    always @(posedge _449) begin
        if (_447)
            _4478 <= _1605;
        else
            if (_4477)
                _4478 <= _4278;
    end
    assign _4470 = _4288 == _3794;
    assign _4471 = _4285 & _4470;
    always @(posedge _449) begin
        if (_447)
            _4472 <= _1605;
        else
            if (_4471)
                _4472 <= _4278;
    end
    assign _4464 = _4288 == _3788;
    assign _4465 = _4285 & _4464;
    always @(posedge _449) begin
        if (_447)
            _4466 <= _1605;
        else
            if (_4465)
                _4466 <= _4278;
    end
    assign _4458 = _4288 == _3782;
    assign _4459 = _4285 & _4458;
    always @(posedge _449) begin
        if (_447)
            _4460 <= _1605;
        else
            if (_4459)
                _4460 <= _4278;
    end
    assign _4452 = _4288 == _3776;
    assign _4453 = _4285 & _4452;
    always @(posedge _449) begin
        if (_447)
            _4454 <= _1605;
        else
            if (_4453)
                _4454 <= _4278;
    end
    assign _4446 = _4288 == _3770;
    assign _4447 = _4285 & _4446;
    always @(posedge _449) begin
        if (_447)
            _4448 <= _1605;
        else
            if (_4447)
                _4448 <= _4278;
    end
    assign _4440 = _4288 == _3764;
    assign _4441 = _4285 & _4440;
    always @(posedge _449) begin
        if (_447)
            _4442 <= _1605;
        else
            if (_4441)
                _4442 <= _4278;
    end
    assign _4434 = _4288 == _3758;
    assign _4435 = _4285 & _4434;
    always @(posedge _449) begin
        if (_447)
            _4436 <= _1605;
        else
            if (_4435)
                _4436 <= _4278;
    end
    assign _4428 = _4288 == _3752;
    assign _4429 = _4285 & _4428;
    always @(posedge _449) begin
        if (_447)
            _4430 <= _1605;
        else
            if (_4429)
                _4430 <= _4278;
    end
    assign _4422 = _4288 == _3746;
    assign _4423 = _4285 & _4422;
    always @(posedge _449) begin
        if (_447)
            _4424 <= _1605;
        else
            if (_4423)
                _4424 <= _4278;
    end
    assign _4416 = _4288 == _3740;
    assign _4417 = _4285 & _4416;
    always @(posedge _449) begin
        if (_447)
            _4418 <= _1605;
        else
            if (_4417)
                _4418 <= _4278;
    end
    assign _4410 = _4288 == _3734;
    assign _4411 = _4285 & _4410;
    always @(posedge _449) begin
        if (_447)
            _4412 <= _1605;
        else
            if (_4411)
                _4412 <= _4278;
    end
    assign _4404 = _4288 == _3728;
    assign _4405 = _4285 & _4404;
    always @(posedge _449) begin
        if (_447)
            _4406 <= _1605;
        else
            if (_4405)
                _4406 <= _4278;
    end
    assign _4398 = _4288 == _3722;
    assign _4399 = _4285 & _4398;
    always @(posedge _449) begin
        if (_447)
            _4400 <= _1605;
        else
            if (_4399)
                _4400 <= _4278;
    end
    assign _4392 = _4288 == _3716;
    assign _4393 = _4285 & _4392;
    always @(posedge _449) begin
        if (_447)
            _4394 <= _1605;
        else
            if (_4393)
                _4394 <= _4278;
    end
    assign _4386 = _4288 == _3710;
    assign _4387 = _4285 & _4386;
    always @(posedge _449) begin
        if (_447)
            _4388 <= _1605;
        else
            if (_4387)
                _4388 <= _4278;
    end
    assign _4380 = _4288 == _3704;
    assign _4381 = _4285 & _4380;
    always @(posedge _449) begin
        if (_447)
            _4382 <= _1605;
        else
            if (_4381)
                _4382 <= _4278;
    end
    assign _4374 = _4288 == _3698;
    assign _4375 = _4285 & _4374;
    always @(posedge _449) begin
        if (_447)
            _4376 <= _1605;
        else
            if (_4375)
                _4376 <= _4278;
    end
    assign _4368 = _4288 == _3692;
    assign _4369 = _4285 & _4368;
    always @(posedge _449) begin
        if (_447)
            _4370 <= _1605;
        else
            if (_4369)
                _4370 <= _4278;
    end
    assign _4362 = _4288 == _3686;
    assign _4363 = _4285 & _4362;
    always @(posedge _449) begin
        if (_447)
            _4364 <= _1605;
        else
            if (_4363)
                _4364 <= _4278;
    end
    assign _4356 = _4288 == _3680;
    assign _4357 = _4285 & _4356;
    always @(posedge _449) begin
        if (_447)
            _4358 <= _1605;
        else
            if (_4357)
                _4358 <= _4278;
    end
    assign _4350 = _4288 == _3674;
    assign _4351 = _4285 & _4350;
    always @(posedge _449) begin
        if (_447)
            _4352 <= _1605;
        else
            if (_4351)
                _4352 <= _4278;
    end
    assign _4344 = _4288 == _3668;
    assign _4345 = _4285 & _4344;
    always @(posedge _449) begin
        if (_447)
            _4346 <= _1605;
        else
            if (_4345)
                _4346 <= _4278;
    end
    assign _4338 = _4288 == _3662;
    assign _4339 = _4285 & _4338;
    always @(posedge _449) begin
        if (_447)
            _4340 <= _1605;
        else
            if (_4339)
                _4340 <= _4278;
    end
    assign _4332 = _4288 == _3656;
    assign _4333 = _4285 & _4332;
    always @(posedge _449) begin
        if (_447)
            _4334 <= _1605;
        else
            if (_4333)
                _4334 <= _4278;
    end
    assign _4326 = _4288 == _3650;
    assign _4327 = _4285 & _4326;
    always @(posedge _449) begin
        if (_447)
            _4328 <= _1605;
        else
            if (_4327)
                _4328 <= _4278;
    end
    assign _4320 = _4288 == _3644;
    assign _4321 = _4285 & _4320;
    always @(posedge _449) begin
        if (_447)
            _4322 <= _1605;
        else
            if (_4321)
                _4322 <= _4278;
    end
    assign _4314 = _4288 == _3638;
    assign _4315 = _4285 & _4314;
    always @(posedge _449) begin
        if (_447)
            _4316 <= _1605;
        else
            if (_4315)
                _4316 <= _4278;
    end
    assign _4308 = _4288 == _3632;
    assign _4309 = _4285 & _4308;
    always @(posedge _449) begin
        if (_447)
            _4310 <= _1605;
        else
            if (_4309)
                _4310 <= _4278;
    end
    assign _4302 = _4288 == _3626;
    assign _4303 = _4285 & _4302;
    always @(posedge _449) begin
        if (_447)
            _4304 <= _1605;
        else
            if (_4303)
                _4304 <= _4278;
    end
    assign _4296 = _4288 == _3016;
    assign _4297 = _4285 & _4296;
    always @(posedge _449) begin
        if (_447)
            _4298 <= _1605;
        else
            if (_4297)
                _4298 <= _4278;
    end
    assign _5466 = _4288 + _3016;
    assign _5467 = _4285 ? _5466 : _4288;
    assign _295 = _5467;
    always @(posedge _449) begin
        if (_447)
            _4288 <= _3014;
        else
            _4288 <= _295;
    end
    assign _4290 = _4288 == _3014;
    assign _4291 = _4285 & _4290;
    assign _5474 = _2657 & _2660;
    assign _5475 = _5474 ? g_byte : _5472;
    assign _5473 = _5469 ? g_byte : _5472;
    assign _5476 = _2664 ? _5475 : _5473;
    assign _296 = _5476;
    always @(posedge _449) begin
        if (_447)
            _5472 <= _1563;
        else
            _5472 <= _296;
    end
    assign _5592 = _2657 ? _5472 : g_byte;
    assign _5484 = _5483 ? f_eng_d : _5481;
    assign _5482 = _5478 ? f_eng_d : _5481;
    assign _5485 = _2747 ? _5484 : _5482;
    assign _5486 = _308 ? _5481 : _5485;
    assign _297 = _5486;
    always @(posedge _449) begin
        if (_447)
            _5481 <= _1563;
        else
            _5481 <= _297;
    end
    assign _4264 = f_rx_sr[0:0];
    assign _4266 = { _4264,
                     _1550 };
    assign _4262 = f_rx_sr[7:7];
    assign _4263 = { _1550,
                     _4262 };
    assign _4267 = f_rx_msb ? _4266 : _4263;
    assign _4257 = f_rx_sr[1:0];
    assign _4259 = { _4257,
                     _4890 };
    assign _4255 = f_rx_sr[7:6];
    assign _4256 = { _4890,
                     _4255 };
    assign _4260 = f_rx_msb ? _4259 : _4256;
    assign _4250 = f_rx_sr[2:0];
    assign _4252 = { _4250,
                     _3014 };
    assign _4248 = f_rx_sr[7:5];
    assign _4249 = { _3014,
                     _4248 };
    assign _4253 = f_rx_msb ? _4252 : _4249;
    assign _4243 = f_rx_sr[3:0];
    assign _4245 = { _4243,
                     _2355 };
    assign _4241 = f_rx_sr[7:4];
    assign _4242 = { _2355,
                     _4241 };
    assign _4246 = f_rx_msb ? _4245 : _4242;
    assign _4236 = f_rx_sr[4:0];
    assign _4238 = { _4236,
                     _1406 };
    assign _4234 = f_rx_sr[7:3];
    assign _4235 = { _1406,
                     _4234 };
    assign _4239 = f_rx_msb ? _4238 : _4235;
    assign _4229 = f_rx_sr[5:0];
    assign _4231 = { _4229,
                     _3808 };
    assign _4227 = f_rx_sr[7:2];
    assign _4228 = { _3808,
                     _4227 };
    assign _4232 = f_rx_msb ? _4231 : _4228;
    assign _4222 = f_rx_sr[6:0];
    assign _4224 = { _4222,
                     _1398 };
    assign _4220 = f_rx_sr[7:1];
    assign _4221 = { _1398,
                     _4220 };
    assign _4225 = f_rx_msb ? _4224 : _4221;
    assign _5490 = f_a_rx_op == _1555;
    assign _5492 = _5490 ? _2849 : f_rx_msb;
    assign _5488 = f_a_rx_op == _1554;
    assign _5494 = _5488 ? _1398 : _5492;
    assign _5495 = f_act_en ? _5494 : f_rx_msb;
    assign _298 = _5495;
    always @(posedge _449) begin
        if (_447)
            f_rx_msb <= _1398;
        else
            f_rx_msb <= _298;
    end
    assign _4218 = f_rx_msb ? f_rx_sr : f_rx_sr;
    assign _4213 = _2315 - f_rx_n;
    assign _4214 = _4213[2:0];
    always @* begin
        case (_4214)
        0:
            _4268 <= _4218;
        1:
            _4268 <= _4225;
        2:
            _4268 <= _4232;
        3:
            _4268 <= _4239;
        4:
            _4268 <= _4246;
        5:
            _4268 <= _4253;
        6:
            _4268 <= _4260;
        default:
            _4268 <= _4267;
        endcase
    end
    assign _5554 = _5536[3:0];
    assign _5553 = f_rx_sr[3:0];
    assign _5555 = { _5553,
                     _5554 };
    assign _5551 = _5536[1:0];
    assign _5550 = f_rx_sr[5:0];
    assign _5552 = { _5550,
                     _5551 };
    assign _5548 = _5536[0:0];
    assign _5547 = f_rx_sr[6:0];
    assign _5549 = { _5547,
                     _5548 };
    always @* begin
        case (_5515)
        0:
            _5556 <= _5549;
        1:
            _5556 <= _5552;
        2:
            _5556 <= _5555;
        default:
            _5556 <= _5536;
        endcase
    end
    assign _5544 = f_rx_sr[7:4];
    assign _5543 = _5536[3:0];
    assign _5545 = { _5543,
                     _5544 };
    assign _5541 = f_rx_sr[7:2];
    assign _5540 = _5536[1:0];
    assign _5542 = { _5540,
                     _5541 };
    assign _5538 = f_rx_sr[7:1];
    always @* begin
        case (_5515)
        0:
            _5535 <= _2650;
        1:
            _5535 <= _3873;
        2:
            _5535 <= _3874;
        default:
            _5535 <= _1561;
        endcase
    end
    assign _5528 = _5526[7:4];
    assign _5529 = { _2355,
                     _5528 };
    assign _5524 = _5522[7:2];
    assign _5525 = { _3808,
                     _5524 };
    assign _5520 = f_pins_s[7:1];
    assign _5521 = { _1398,
                     _5520 };
    assign _5518 = _5509[0:0];
    assign _5522 = _5518 ? _5521 : f_pins_s;
    assign _5517 = _5509[1:1];
    assign _5526 = _5517 ? _5525 : _5522;
    assign _5516 = _5509[2:2];
    assign _5530 = _5516 ? _5529 : _5526;
    assign _5536 = _5530 & _5535;
    assign _5537 = _5536[0:0];
    assign _5539 = { _5537,
                     _5538 };
    always @* begin
        case (_5515)
        0:
            _5546 <= _5539;
        1:
            _5546 <= _5542;
        2:
            _5546 <= _5545;
        default:
            _5546 <= _5536;
        endcase
    end
    always @* begin
        case (f_a_rx_op)
        0:
            _5557 <= f_rx_sr;
        1:
            _5557 <= _5546;
        2:
            _5557 <= _5556;
        default:
            _5557 <= f_rx_sr;
        endcase
    end
    assign _5558 = f_act_en ? _5557 : f_rx_sr;
    assign _299 = _5558;
    always @(posedge _449) begin
        if (_447)
            f_rx_sr <= _1563;
        else
            f_rx_sr <= _299;
    end
    assign _4269 = f_partial ? _4268 : f_rx_sr;
    always @(posedge _449) begin
        if (_447)
            f_eng_d <= _1563;
        else
            f_eng_d <= _4269;
    end
    assign _5483 = f_eng_wait & f_eng_push;
    assign _5587 = _5483 ? f_eng_wait : _1398;
    assign _5477 = ~ f_eng_wait;
    assign _5478 = _5477 & f_eng_push;
    assign _5585 = _5478 ? _2849 : f_eng_wait;
    assign _5574 = _5572[3:0];
    assign _5513 = _301[4:3];
    assign _301 = host_rx_group;
    assign _5510 = _301[2:0];
    assign _5509 = _5504[2:0];
    assign _5511 = _5509 == _5510;
    assign _5514 = _5511 ? _5513 : _3808;
    assign _5503 = _303[39:35];
    assign _5502 = _303[34:30];
    assign _5501 = _303[29:25];
    assign _5500 = _303[24:20];
    assign _5499 = _303[19:15];
    assign _5498 = _303[14:10];
    assign _5497 = _303[9:5];
    assign _303 = host_rx_map;
    assign _5496 = _303[4:0];
    always @* begin
        case (f_w_rx_pin)
        0:
            _5504 <= _5496;
        1:
            _5504 <= _5497;
        2:
            _5504 <= _5498;
        3:
            _5504 <= _5499;
        4:
            _5504 <= _5500;
        5:
            _5504 <= _5501;
        6:
            _5504 <= _5502;
        default:
            _5504 <= _5503;
        endcase
    end
    assign _5505 = _5504[4:3];
    assign _5507 = _5505 == _3808;
    assign _5508 = ~ _5507;
    assign _5515 = _5508 ? _5505 : _5514;
    always @* begin
        case (_5515)
        0:
            _5571 <= _3016;
        1:
            _5571 <= _3626;
        2:
            _5571 <= _3638;
        default:
            _5571 <= _3662;
        endcase
    end
    assign _5566 = { gnd,
                     f_rx_n };
    assign _5572 = _5566 + _5571;
    assign _5573 = _3662 < _5572;
    assign _5576 = _5573 ? _2315 : _5574;
    assign _5562 = f_a_rx_op == _3003;
    assign _5564 = _5562 ? _2355 : f_rx_n;
    assign _5560 = f_a_rx_op == _1555;
    assign _5577 = _5560 ? _5576 : _5564;
    assign _5559 = f_a_rx_op == _1554;
    assign _5578 = _5559 ? _5576 : _5577;
    assign _5579 = f_act_en ? _5578 : f_rx_n;
    assign _304 = _5579;
    always @(posedge _449) begin
        if (_447)
            f_rx_n <= _2355;
        else
            f_rx_n <= _304;
    end
    assign _2734 = f_rx_n == _2355;
    assign _2735 = ~ _2734;
    assign _2725 = _1023[102:100];
    assign _2724 = _1013[102:100];
    assign _2723 = _1003[102:100];
    assign _2722 = _488[102:100];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_pin <= _2722;
        1:
            f_w_rx_pin <= _2723;
        2:
            f_w_rx_pin <= _2724;
        default:
            f_w_rx_pin <= _2725;
        endcase
    end
    assign _2727 = f_w_rx_pin[0:0];
    assign _2721 = ~ f_entry_now;
    assign f_partial = _2721 & _2727;
    assign _2729 = ~ f_partial;
    assign _2736 = _2729 | _2735;
    assign _2714 = _1023[97:96];
    assign _2713 = _1013[97:96];
    assign _2712 = _1003[97:96];
    assign _2711 = _488[97:96];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_op <= _2711;
        1:
            f_w_rx_op <= _2712;
        2:
            f_w_rx_op <= _2713;
        default:
            f_w_rx_op <= _2714;
        endcase
    end
    assign f_a_rx_op = f_entry_now ? _3808 : f_w_rx_op;
    assign _2719 = f_a_rx_op == _3003;
    assign _2720 = f_act_en & _2719;
    assign _2737 = _2720 & _2736;
    always @(posedge _449) begin
        if (_447)
            f_eng_push <= _1398;
        else
            f_eng_push <= _2737;
    end
    assign _2746 = f_eng_wait | f_eng_push;
    assign _2743 = _2657 | _2660;
    assign _2744 = ~ _2743;
    assign _2742 = ~ _2625;
    assign _2745 = _2742 & _2744;
    assign _2747 = _2745 & _2746;
    assign _5588 = _2747 ? _5587 : _5585;
    assign _306 = host_rx_commit;
    always @(posedge _449) begin
        if (_447)
            _5582 <= _1398;
        else
            _5582 <= f_viol_now;
    end
    assign _307 = _5582;
    assign _5583 = _307 & _306;
    assign _308 = _5583;
    assign _5590 = _308 ? _1398 : _5588;
    assign _309 = _5590;
    always @(posedge _449) begin
        if (_447)
            f_eng_wait <= _1398;
        else
            f_eng_wait <= _309;
    end
    assign _5591 = f_eng_wait ? _5481 : f_eng_d;
    assign _5593 = _2664 ? _5592 : _5591;
    assign _5594 = _2625 ? g_byte_0 : _5593;
    assign _310 = _5594;
    assign _311 = _310;
    assign _4277 = { gnd,
                     _311 };
    assign _313 = host_tx_data;
    assign _315 = host_tx_mark;
    assign _4276 = { _315,
                     _313 };
    assign _4278 = _371 ? _4277 : _4276;
    always @(posedge _449) begin
        if (_447)
            _4292 <= _1605;
        else
            if (_4291)
                _4292 <= _4278;
    end
    assign _5600 = _4275 + _3016;
    assign _5597 = ~ f_tx_empty;
    assign _2840 = ~ _366;
    assign _2841 = _352 & _2840;
    assign _2842 = ~ _2841;
    assign _2843 = _2839 & _2842;
    assign _2824 = ~ _423;
    assign _2825 = _425 & _2824;
    assign _2826 = ~ _2825;
    assign _2827 = _2823 & _2826;
    assign _2844 = _2827 | _2843;
    assign _2809 = f_a_tx_op == _1555;
    assign _2803 = _2802[28:27];
    assign _2801 = _611[28:27];
    assign _2804 = _1925 ? _2803 : _2801;
    assign _2799 = _1023[95:94];
    assign _2798 = _1013[95:94];
    assign _2797 = _1003[95:94];
    assign _2796 = _488[95:94];
    always @* begin
        case (f_winner)
        0:
            _2800 <= _2796;
        1:
            _2800 <= _2797;
        2:
            _2800 <= _2798;
        default:
            _2800 <= _2799;
        endcase
    end
    assign f_a_tx_op = f_entry_now ? _2804 : _2800;
    assign _2807 = f_a_tx_op == _1554;
    assign _2810 = _2807 | _2809;
    assign _5595 = f_act_en & _2810;
    assign _5596 = _5595 | _2844;
    assign _316 = _5596;
    assign _5598 = _316 & _5597;
    assign _5601 = _5598 ? _5600 : _4275;
    assign _317 = _5601;
    always @(posedge _449) begin
        if (_447)
            _4275 <= _3014;
        else
            _4275 <= _317;
    end
    always @* begin
        case (_4275)
        0:
            _4479 <= _4292;
        1:
            _4479 <= _4298;
        2:
            _4479 <= _4304;
        3:
            _4479 <= _4310;
        4:
            _4479 <= _4316;
        5:
            _4479 <= _4322;
        6:
            _4479 <= _4328;
        7:
            _4479 <= _4334;
        8:
            _4479 <= _4340;
        9:
            _4479 <= _4346;
        10:
            _4479 <= _4352;
        11:
            _4479 <= _4358;
        12:
            _4479 <= _4364;
        13:
            _4479 <= _4370;
        14:
            _4479 <= _4376;
        15:
            _4479 <= _4382;
        16:
            _4479 <= _4388;
        17:
            _4479 <= _4394;
        18:
            _4479 <= _4400;
        19:
            _4479 <= _4406;
        20:
            _4479 <= _4412;
        21:
            _4479 <= _4418;
        22:
            _4479 <= _4424;
        23:
            _4479 <= _4430;
        24:
            _4479 <= _4436;
        25:
            _4479 <= _4442;
        26:
            _4479 <= _4448;
        27:
            _4479 <= _4454;
        28:
            _4479 <= _4460;
        29:
            _4479 <= _4466;
        30:
            _4479 <= _4472;
        default:
            _4479 <= _4478;
        endcase
    end
    assign _4480 = _4479[7:0];
    assign _5229 = ~ _366;
    assign _5230 = _352 & _5229;
    assign _5231 = _5230 ? _294 : _4480;
    assign _318 = _2402;
    assign _2836 = ~ _318;
    assign _2834 = ~ _366;
    assign _2835 = _352 & _2834;
    assign _2837 = _2835 ? _2836 : f_tx_empty;
    assign _5233 = _2837 ? _1561 : _5231;
    assign _5608 = g_byte[7:1];
    assign _5609 = { _2603,
                     _5608 };
    assign _5606 = g_byte[6:0];
    assign _5607 = { _5606,
                     _2603 };
    assign _5610 = _321 ? _5609 : _5607;
    assign _5611 = _1845 ? _5610 : _5605;
    assign _5612 = _1836 ? _5611 : _5605;
    assign _5613 = _1821 ? _5612 : _5605;
    assign _5614 = _2612 ? _5605 : _5613;
    assign _5602 = g_data_left ? _5234 : g_byte;
    assign _5603 = _1820 ? g_byte : _5602;
    assign _5604 = _1881 ? _5603 : g_byte;
    assign _5605 = _1873 ? _5604 : g_byte;
    assign _5615 = _1812 ? _5614 : _5605;
    assign _319 = _5615;
    always @(posedge _449) begin
        if (_447)
            g_byte <= _1563;
        else
            g_byte <= _319;
    end
    assign _5234 = _2832 ? _5233 : g_byte;
    assign _5235 = _5234[0:0];
    assign _5243 = { _5235,
                     _5236,
                     _5237,
                     _5238,
                     _5239,
                     _5240,
                     _5241,
                     _5242 };
    assign _321 = host_lane1_lsb_first;
    assign _5244 = _321 ? _5234 : _5243;
    assign _5245 = _5244[0:0];
    assign _5623 = g_bitpos + _2552;
    assign _5624 = _1845 ? _5623 : _5621;
    assign _5625 = _1836 ? _5624 : _5621;
    assign _5626 = _1821 ? _5625 : _5621;
    assign _5627 = _2612 ? _5621 : _5626;
    assign _5617 = g_bitpos + _2552;
    assign _5618 = g_data_left ? _5617 : g_bitpos;
    assign _5619 = _1820 ? g_bitpos : _5618;
    assign _5620 = _1881 ? _5619 : g_bitpos;
    assign _5621 = _1873 ? _5620 : g_bitpos;
    assign _5628 = _1812 ? _5627 : _5621;
    assign _5630 = _2563 ? _1406 : _5628;
    assign _322 = _5630;
    always @(posedge _449) begin
        if (_447)
            g_bitpos <= _1406;
        else
            g_bitpos <= _322;
    end
    always @* begin
        case (g_bitpos)
        0:
            _5253 <= _5245;
        1:
            _5253 <= _5246;
        2:
            _5253 <= _5247;
        3:
            _5253 <= _5248;
        4:
            _5253 <= _5249;
        5:
            _5253 <= _5250;
        6:
            _5253 <= _5251;
        default:
            _5253 <= _5252;
        endcase
    end
    assign _324 = host_lane1_crc_inv;
    assign _326 = host_lane1_init;
    assign _5683 = g_crc[30:0];
    assign _5685 = { _5683,
                     _1398 };
    assign _5676 = g_crc[31:31];
    assign _5677 = _2603 ^ _5676;
    assign _5679 = _5677 ? _335 : _3034;
    assign _5673 = g_crc[30:0];
    assign _5675 = { _5673,
                     _1398 };
    assign _5680 = _5675 ^ _5679;
    assign _328 = host_lane1_len_pos;
    assign _5669 = g_cnt[5:0];
    assign _5670 = _5669 < _328;
    assign _5671 = ~ _5670;
    assign _5664 = g_cnt[15:6];
    assign _5666 = _5664 == _1410;
    assign _5667 = ~ _5666;
    assign _330 = host_lane1_crc_resid;
    assign _5663 = ~ _330;
    assign _5668 = _5663 | _5667;
    assign _5672 = _5668 | _5671;
    assign _5681 = _5672 ? _5680 : _5662;
    assign _5682 = _1836 ? _5681 : _5662;
    assign _332 = host_lane1_crc_width;
    assign _5640 = g_left - _4742;
    assign _5641 = _4719 ? _5640 : _5638;
    assign _5642 = _1821 ? _5641 : _5638;
    assign _5643 = _2612 ? _5638 : _5642;
    assign _5634 = g_left - _4742;
    assign _5635 = g_data_left ? g_left : _5634;
    assign _5636 = _1820 ? g_left : _5635;
    assign _5637 = _1881 ? _5636 : g_left;
    assign _5638 = _1873 ? _5637 : g_left;
    assign _5644 = _1812 ? _5643 : _5638;
    assign _5645 = _5632 ? _332 : _5644;
    assign _5647 = _2563 ? _4890 : _5645;
    assign _333 = _5647;
    always @(posedge _449) begin
        if (_447)
            g_left <= _4890;
        else
            g_left <= _333;
    end
    assign _1879 = g_left == _4890;
    assign _1880 = ~ _1879;
    assign _4717 = ~ g_data_left;
    assign _4716 = _1812 & _1821;
    assign _4718 = _4716 & _4717;
    assign _4719 = _4718 & _1880;
    assign _5686 = _4719 ? _5685 : _5682;
    assign _1821 = ~ _1820;
    assign _5687 = _1821 ? _5686 : _5662;
    assign _5688 = _2612 ? _5662 : _5687;
    assign _335 = host_lane1_poly;
    assign _5654 = g_crc[31:31];
    assign _5655 = _5255 ^ _5654;
    assign _5657 = _5655 ? _335 : _3034;
    assign _5651 = g_crc[30:0];
    assign _5653 = { _5651,
                     _1398 };
    assign _5658 = _5653 ^ _5657;
    assign _5648 = g_crc[30:0];
    assign _5650 = { _5648,
                     _1398 };
    assign _5659 = g_data_left ? _5658 : _5650;
    assign _5660 = _1820 ? g_crc : _5659;
    assign _5661 = _1881 ? _5660 : g_crc;
    assign _5662 = _1873 ? _5661 : g_crc;
    assign _5689 = _1812 ? _5688 : _5662;
    assign _5690 = _2563 ? _326 : _5689;
    assign _5692 = _2561 ? _3034 : _5690;
    assign _336 = _5692;
    always @(posedge _449) begin
        if (_447)
            g_crc <= _3034;
        else
            g_crc <= _336;
    end
    assign _4723 = g_crc[31:31];
    assign _4724 = _4723 ^ _324;
    assign _5254 = g_data_left ? _5253 : _4724;
    assign _5255 = _1820 ? _2609 : _5254;
    assign _5693 = _1881 ? _5255 : g_last;
    assign _5694 = _1873 ? _5693 : g_last;
    assign _5696 = _1812 ? _5695 : _5694;
    assign _5698 = _2563 ? _2849 : _5696;
    assign _337 = _5698;
    always @(posedge _449) begin
        if (_447)
            g_last <= vdd;
        else
            g_last <= _337;
    end
    assign _2608 = ~ g_last;
    assign _2605 = _344 == _1554;
    assign _2609 = _2605 ? _2608 : gnd;
    assign _5700 = _360 == _1554;
    assign _5701 = _5700 ? _1643 : g_prev;
    assign _5702 = _1812 ? _5701 : g_prev;
    assign _5704 = _2563 ? _2849 : _5702;
    assign _338 = _5704;
    always @(posedge _449) begin
        if (_447)
            g_prev <= vdd;
        else
            g_prev <= _338;
    end
    assign _2602 = _1643 == g_prev;
    assign _5705 = _1741 ? _1643 : _2598;
    assign _5706 = _1812 ? _2598 : _5705;
    assign _339 = _5706;
    always @(posedge _449) begin
        if (_447)
            _2598 <= _1398;
        else
            _2598 <= _339;
    end
    assign _2594 = ~ _1741;
    assign _5708 = _1741 ? _2849 : _2592;
    assign _5710 = _1812 ? _1398 : _5708;
    assign _5712 = _2563 ? _1398 : _5710;
    assign _340 = _5712;
    always @(posedge _449) begin
        if (_447)
            _2592 <= _1398;
        else
            _2592 <= _340;
    end
    assign _2588 = ~ _362;
    assign _2589 = _1654 & _2588;
    assign _2593 = _2589 & _2592;
    assign _2595 = _2593 & _2594;
    assign _2599 = _2595 ? _2598 : _1643;
    assign _2587 = _360 == _1554;
    assign _2603 = _2587 ? _2602 : _2599;
    assign _2610 = _2603 == _2609;
    assign _2611 = ~ _2610;
    assign _2612 = _1820 & _2611;
    assign _5723 = _2612 ? _5718 : _5722;
    assign _5714 = g_cnt + _6266;
    assign _5715 = g_data_left ? _5714 : g_cnt;
    assign _5716 = _1820 ? g_cnt : _5715;
    assign _5717 = _1881 ? _5716 : g_cnt;
    assign _5718 = _1873 ? _5717 : g_cnt;
    assign _5724 = _1812 ? _5723 : _5718;
    assign _5726 = _2563 ? _1513 : _5724;
    assign _341 = _5726;
    always @(posedge _449) begin
        if (_447)
            g_cnt <= _1513;
        else
            g_cnt <= _341;
    end
    assign g_data_left = g_cnt < _1834;
    assign _1874 = _1820 | g_data_left;
    assign _1881 = _1874 | _1880;
    assign _5743 = _1881 ? _5742 : g_run;
    assign _5744 = _1873 ? _5743 : g_run;
    assign _5762 = _1812 ? _5761 : _5744;
    assign _5764 = _2563 ? _1406 : _5762;
    assign _342 = _5764;
    always @(posedge _449) begin
        if (_447)
            g_run <= _1406;
        else
            g_run <= _342;
    end
    assign _1819 = g_run == _246;
    assign _344 = host_lane1_stuff;
    assign _1814 = _344 == _3808;
    assign _1815 = ~ _1814;
    assign _1820 = _1815 & _1819;
    assign _2828 = ~ _1820;
    assign _2829 = _2828 & g_data_left;
    assign _2832 = _2829 & _2831;
    assign _1808 = ~ _1802;
    assign _1809 = _1805 & _1808;
    always @(posedge _449) begin
        if (_447)
            _1805 <= _1398;
        else
            _1805 <= _1802;
    end
    assign _1806 = ~ _1805;
    assign _1798 = _496[7:7];
    assign _1797 = _496[6:6];
    assign _1796 = _496[5:5];
    assign _1795 = _496[4:4];
    assign _1794 = _496[3:3];
    assign _1793 = _496[2:2];
    assign _1792 = _496[1:1];
    assign _1791 = _496[0:0];
    assign _346 = host_lane1_clk_pin;
    always @* begin
        case (_346)
        0:
            _1799 <= _1791;
        1:
            _1799 <= _1792;
        2:
            _1799 <= _1793;
        3:
            _1799 <= _1794;
        4:
            _1799 <= _1795;
        5:
            _1799 <= _1796;
        6:
            _1799 <= _1797;
        default:
            _1799 <= _1798;
        endcase
    end
    always @(posedge _449) begin
        if (_447)
            _1802 <= _1398;
        else
            _1802 <= _1799;
    end
    assign _1807 = _1802 & _1806;
    assign _348 = host_lane1_clk_edge;
    assign _1810 = _348 ? _1809 : _1807;
    assign _1869 = g_ph == _1513;
    assign _1766 = _1741 & _1765;
    assign _1767 = _1766 & g_hoff;
    assign _1866 = ~ _1767;
    assign _1865 = ~ _1761;
    assign _1867 = _1865 & _1866;
    assign _1870 = _1867 & _1869;
    assign _1871 = _1657 ? vdd : _1870;
    assign _1872 = _362 ? _1810 : _1871;
    assign _1863 = ~ _366;
    assign _1862 = _1630 | _1861;
    assign _1864 = _1862 & _1863;
    assign _1873 = _1864 & _1872;
    assign _2833 = _1873 & _2832;
    assign _2839 = _2833 & _2838;
    assign _5765 = ~ _366;
    assign _5766 = _352 & _5765;
    assign _5767 = _5766 & _2839;
    assign _5771 = _5767 ? _1398 : _5769;
    assign _5408 = _420 == _2894;
    assign _5773 = _5408 ? _1398 : _5771;
    assign _5421 = _420 == _2522;
    assign _5419 = _420 == _2893;
    assign _5422 = _5419 | _5421;
    assign _5423 = _5422 | _457;
    assign _5775 = _5423 ? _1398 : _5773;
    assign _349 = _5775;
    always @(posedge _449) begin
        if (_447)
            _2402 <= _1398;
        else
            _2402 <= _349;
    end
    assign _5777 = _2402 | _5776;
    assign _350 = _5777;
    assign _1858 = ~ _366;
    assign _352 = host_pkt1_en;
    assign _1859 = _352 & _1858;
    assign _1860 = _1652 & _1859;
    assign _1861 = _1860 & _350;
    assign _5283 = _1652 & _1650;
    assign _5282 = _1630 | _918;
    assign _5284 = _5282 | _5283;
    assign _5285 = _5284 | _1861;
    assign _5287 = _5285 & _5286;
    assign _5788 = _5287 ? _5787 : g_ph;
    assign _5790 = _2563 ? _1513 : _5788;
    assign _353 = _5790;
    always @(posedge _449) begin
        if (_447)
            g_ph <= _1513;
        else
            g_ph <= _353;
    end
    assign _1762 = g_ph < _1747;
    assign _1692 = _1684[7:7];
    assign _1691 = _1684[6:6];
    assign _1690 = _1684[5:5];
    assign _1689 = _1684[4:4];
    assign _1688 = _1684[3:3];
    assign _1687 = _1684[2:2];
    assign _1686 = _1684[1:1];
    assign _1685 = _1684[0:0];
    always @* begin
        case (_358)
        0:
            _1693 <= _1685;
        1:
            _1693 <= _1686;
        2:
            _1693 <= _1687;
        3:
            _1693 <= _1688;
        4:
            _1693 <= _1689;
        5:
            _1693 <= _1690;
        6:
            _1693 <= _1691;
        default:
            _1693 <= _1692;
        endcase
    end
    always @(posedge _449) begin
        if (_447)
            _1696 <= _1398;
        else
            _1696 <= _1693;
    end
    assign _1697 = _1696 == _1643;
    assign _1716 = ~ g_hoff;
    assign _1717 = _1716 & _1697;
    assign _1765 = _1717 ? _1764 : _1762;
    assign _1756 = _1721[17:0];
    assign _1754 = _1721[18:18];
    assign _1755 = ~ _1754;
    assign _1757 = { _1755,
                     _1756 };
    assign _1752 = _1749[17:0];
    assign _1743 = _356[15:1];
    assign _1744 = { _1398,
                     _1743 };
    always @(posedge _449) begin
        if (_447)
            _1747 <= _1513;
        else
            _1747 <= _1744;
    end
    assign _1749 = { gnd,
                     _1747,
                     _1554 };
    assign _1750 = _1749[18:18];
    assign _1751 = ~ _1750;
    assign _1753 = { _1751,
                     _1752 };
    assign _1758 = _1753 < _1757;
    assign _5791 = _1758 | _1765;
    assign _5792 = _1741 & _5791;
    assign _5797 = _5792 ? _5796 : _5795;
    assign _5799 = _2563 ? _1398 : _5797;
    assign _354 = _5799;
    always @(posedge _449) begin
        if (_447)
            g_hoff <= _1398;
        else
            g_hoff <= _354;
    end
    assign _1699 = g_hoff & _1698;
    assign _1715 = _1699 ? _1714 : _1713;
    assign _1721 = { _1715,
                     _1720,
                     vdd };
    assign _1722 = _1721[18:18];
    assign _1723 = ~ _1722;
    assign _1725 = { _1723,
                     _1724 };
    assign _1677 = _1674[17:0];
    assign _1670 = { _1406,
                     _356 };
    assign _356 = host_lane1_div_int;
    assign _1663 = _356[15:1];
    assign _1664 = { _1398,
                     _1663 };
    assign _1665 = { _1406,
                     _1664 };
    assign _1666 = _1665[16:0];
    assign _1668 = { _1666,
                     _3808 };
    assign _1671 = _1668 - _1670;
    always @(posedge _449) begin
        if (_447)
            _1674 <= _2072;
        else
            _1674 <= _1671;
    end
    assign _1675 = _1674[18:18];
    assign _1676 = ~ _1675;
    assign _1678 = { _1676,
                     _1677 };
    assign _1726 = _1678 < _1725;
    assign _1740 = _1726 & _1739;
    assign _918 = g_mode == _3003;
    assign _1659 = _1630 | _918;
    assign _1658 = _1650 & _1654;
    assign _1660 = _1658 & _1659;
    assign _1741 = _1660 & _1740;
    assign _1759 = _1741 & _1758;
    assign _1761 = _1759 & _1760;
    assign _1787 = _1761 ? _1786 : _1785;
    assign _1654 = _360 == _1555;
    assign _1655 = ~ _1654;
    assign _1652 = g_mode == _1554;
    assign _1656 = _1652 | _1655;
    assign _1649 = ~ _362;
    always @(posedge _449) begin
        if (_447)
            _1646 <= _1398;
        else
            _1646 <= _1643;
    end
    assign _1639 = _496[7:7];
    assign _1638 = _496[6:6];
    assign _1637 = _496[5:5];
    assign _1636 = _496[4:4];
    assign _1635 = _496[3:3];
    assign _1634 = _496[2:2];
    assign _1633 = _496[1:1];
    assign _1632 = _496[0:0];
    assign _358 = host_lane1_data_pin;
    always @* begin
        case (_358)
        0:
            _1640 <= _1632;
        1:
            _1640 <= _1633;
        2:
            _1640 <= _1634;
        3:
            _1640 <= _1635;
        4:
            _1640 <= _1636;
        5:
            _1640 <= _1637;
        6:
            _1640 <= _1638;
        default:
            _1640 <= _1639;
        endcase
    end
    always @(posedge _449) begin
        if (_447)
            _1643 <= _1398;
        else
            _1643 <= _1640;
    end
    assign _1647 = _1643 ^ _1646;
    assign _1648 = _366 & _1647;
    assign _1650 = _1648 & _1649;
    assign _1657 = _1650 & _1656;
    assign _1790 = _1657 ? _1789 : _1787;
    assign _1811 = _362 ? _1810 : _1790;
    assign _360 = host_lane1_code;
    assign _2570 = _360 == _1555;
    assign _2571 = ~ _2570;
    assign _362 = host_lane1_clk_pin_en;
    assign _2567 = ~ _362;
    assign _364 = host_lane1_readback;
    assign _366 = host_lane1_dir;
    assign _2564 = ~ _366;
    assign _2565 = _1630 & _2564;
    assign _2566 = _2565 & _364;
    assign _2568 = _2566 & _2567;
    assign _2572 = _2568 & _2571;
    assign _2573 = _2572 & _1811;
    assign _2578 = _2573 & _2577;
    assign _5809 = _2578 ? _3808 : _5807;
    assign _5861 = _1812 ? _5860 : _5809;
    assign _1856 = _420 == _2893;
    assign _5863 = _1856 ? _3808 : _5861;
    assign _5632 = _420 == _2892;
    assign _5870 = _5632 ? _5869 : _5863;
    assign _2563 = _420 == _2894;
    assign _5877 = _2563 ? _5876 : _5870;
    assign _2560 = _420 == _2522;
    assign _2561 = _2560 | _457;
    assign _5879 = _2561 ? _3808 : _5877;
    assign _367 = _5879;
    always @(posedge _449) begin
        if (_447)
            g_mode <= _3808;
        else
            g_mode <= _367;
    end
    assign _1630 = g_mode == _1555;
    assign _1631 = _1630 & _366;
    assign _1812 = _1631 & _1811;
    assign _1822 = _1812 & _1821;
    assign _1836 = _1822 & g_data_left;
    assign _1845 = _1836 & _1844;
    assign g_rx_push = _1845 & _1850;
    always @(posedge _449) begin
        if (_447)
            g_push_r <= _1398;
        else
            g_push_r <= g_rx_push;
    end
    assign _1899 = g_push_r | _1898;
    assign _2660 = _1899 & _2659;
    assign _5468 = ~ _2657;
    assign _5469 = _5468 & _2660;
    assign _5881 = _5469 ? _2849 : _2657;
    assign _5884 = _2664 ? _5883 : _5881;
    assign _368 = _5884;
    always @(posedge _449) begin
        if (_447)
            _2657 <= _1398;
        else
            _2657 <= _368;
    end
    assign _2663 = _2657 | _2660;
    assign _2662 = ~ _2625;
    assign _2664 = _2662 & _2663;
    assign _2623 = _425 & _423;
    assign _2624 = ~ _2623;
    assign _2233 = ~ g_rx_push_0;
    assign _2227 = g_bitpos_0 + _2552;
    assign _2222 = ~ _2159;
    assign g_tx_bit_0 = _2212 & _2220;
    assign _2223 = g_tx_bit_0 & _2222;
    assign _2224 = _2223 & g_data_left_0;
    assign _2225 = _2184 | _2224;
    assign _2228 = _2225 ? _2227 : g_bitpos_0;
    assign _2230 = _2228 == _1406;
    assign _2231 = ~ _2230;
    assign _2196 = _2195 & _423;
    assign _2232 = _2196 & _2231;
    assign _2234 = _2232 & _2233;
    always @(posedge _449) begin
        if (_447)
            _2237 <= _1398;
        else
            _2237 <= _2234;
    end
    assign _2189 = g_bitpos_0 == _2892;
    assign g_rx_push_0 = _2184 & _2189;
    always @(posedge _449) begin
        if (_447)
            g_push_r_0 <= _1398;
        else
            g_push_r_0 <= g_rx_push_0;
    end
    assign _2238 = g_push_r_0 | _2237;
    assign _2625 = _2238 & _2624;
    assign _4884 = _2625 | _2664;
    assign _370 = host_rx_to_tx;
    assign _4885 = _370 & _4884;
    assign _371 = _4885;
    assign _4283 = _371 | _4282;
    assign _4285 = _4283 & _4284;
    assign _5885 = _4285 ^ _5598;
    assign _5891 = _5885 ? _5890 : _372;
    always @(posedge _449) begin
        if (_447)
            _5894 <= _4890;
        else
            _5894 <= _5891;
    end
    assign _372 = _5894;
    assign f_tx_empty = _372 == _4890;
    assign _2818 = ~ _423;
    assign _2819 = _425 & _2818;
    assign _2821 = _2819 ? _2820 : f_tx_empty;
    assign _5067 = _2821 ? _1561 : _5065;
    assign _5901 = g_byte_0[7:1];
    assign _5902 = { _2542,
                     _5901 };
    assign _5899 = g_byte_0[6:0];
    assign _5900 = { _5899,
                     _2542 };
    assign _5903 = _375 ? _5902 : _5900;
    assign _5904 = _2184 ? _5903 : _5898;
    assign _5905 = _2175 ? _5904 : _5898;
    assign _5906 = _2160 ? _5905 : _5898;
    assign _5907 = _2551 ? _5898 : _5906;
    assign _5895 = g_data_left_0 ? _5068 : g_byte_0;
    assign _5896 = _2159 ? g_byte_0 : _5895;
    assign _5897 = _2220 ? _5896 : g_byte_0;
    assign _5898 = _2212 ? _5897 : g_byte_0;
    assign _5908 = _2151 ? _5907 : _5898;
    assign _373 = _5908;
    always @(posedge _449) begin
        if (_447)
            g_byte_0 <= _1563;
        else
            g_byte_0 <= _373;
    end
    assign _5068 = _2816 ? _5067 : g_byte_0;
    assign _5069 = _5068[0:0];
    assign _5077 = { _5069,
                     _5070,
                     _5071,
                     _5072,
                     _5073,
                     _5074,
                     _5075,
                     _5076 };
    assign _375 = host_lane0_lsb_first;
    assign _5078 = _375 ? _5068 : _5077;
    assign _5079 = _5078[0:0];
    assign _5916 = g_bitpos_0 + _2552;
    assign _377 = host_lane0_skip;
    assign _2180 = g_cnt_0[5:0];
    assign _2181 = _2180 < _377;
    assign _2182 = ~ _2181;
    assign _2176 = g_cnt_0[15:6];
    assign _2178 = _2176 == _1410;
    assign _2179 = ~ _2178;
    assign _2183 = _2179 | _2182;
    assign _2184 = _2175 & _2183;
    assign _5917 = _2184 ? _5916 : _5914;
    assign _5918 = _2175 ? _5917 : _5914;
    assign _5919 = _2160 ? _5918 : _5914;
    assign _5920 = _2551 ? _5914 : _5919;
    assign _5910 = g_bitpos_0 + _2552;
    assign _5911 = g_data_left_0 ? _5910 : g_bitpos_0;
    assign _5912 = _2159 ? g_bitpos_0 : _5911;
    assign _5913 = _2220 ? _5912 : g_bitpos_0;
    assign _5914 = _2212 ? _5913 : g_bitpos_0;
    assign _5921 = _2151 ? _5920 : _5914;
    assign _5923 = _2502 ? _1406 : _5921;
    assign _378 = _5923;
    always @(posedge _449) begin
        if (_447)
            g_bitpos_0 <= _1406;
        else
            g_bitpos_0 <= _378;
    end
    always @* begin
        case (g_bitpos_0)
        0:
            _5087 <= _5079;
        1:
            _5087 <= _5080;
        2:
            _5087 <= _5081;
        3:
            _5087 <= _5082;
        4:
            _5087 <= _5083;
        5:
            _5087 <= _5084;
        6:
            _5087 <= _5085;
        default:
            _5087 <= _5086;
        endcase
    end
    assign _380 = host_lane0_crc_inv;
    assign _382 = host_lane0_init;
    assign _5976 = g_crc_0[30:0];
    assign _5978 = { _5976,
                     _1398 };
    assign _5969 = g_crc_0[31:31];
    assign _5970 = _2542 ^ _5969;
    assign _5972 = _5970 ? _391 : _3034;
    assign _5966 = g_crc_0[30:0];
    assign _5968 = { _5966,
                     _1398 };
    assign _5973 = _5968 ^ _5972;
    assign _384 = host_lane0_len_pos;
    assign _5962 = g_cnt_0[5:0];
    assign _5963 = _5962 < _384;
    assign _5964 = ~ _5963;
    assign _5957 = g_cnt_0[15:6];
    assign _5959 = _5957 == _1410;
    assign _5960 = ~ _5959;
    assign _386 = host_lane0_crc_resid;
    assign _5956 = ~ _386;
    assign _5961 = _5956 | _5960;
    assign _5965 = _5961 | _5964;
    assign _5974 = _5965 ? _5973 : _5955;
    assign _2161 = _2151 & _2160;
    assign _2175 = _2161 & g_data_left_0;
    assign _5975 = _2175 ? _5974 : _5955;
    assign _388 = host_lane0_crc_width;
    assign _5933 = g_left_0 - _4742;
    assign _5934 = _4795 ? _5933 : _5931;
    assign _5935 = _2160 ? _5934 : _5931;
    assign _5936 = _2551 ? _5931 : _5935;
    assign _5927 = g_left_0 - _4742;
    assign _5928 = g_data_left_0 ? g_left_0 : _5927;
    assign _5929 = _2159 ? g_left_0 : _5928;
    assign _5930 = _2220 ? _5929 : g_left_0;
    assign _5931 = _2212 ? _5930 : g_left_0;
    assign _5937 = _2151 ? _5936 : _5931;
    assign _5938 = _5925 ? _388 : _5937;
    assign _5940 = _2502 ? _4890 : _5938;
    assign _389 = _5940;
    always @(posedge _449) begin
        if (_447)
            g_left_0 <= _4890;
        else
            g_left_0 <= _389;
    end
    assign _2218 = g_left_0 == _4890;
    assign _2219 = ~ _2218;
    assign _4793 = ~ g_data_left_0;
    assign _4792 = _2151 & _2160;
    assign _4794 = _4792 & _4793;
    assign _4795 = _4794 & _2219;
    assign _5979 = _4795 ? _5978 : _5975;
    assign _2160 = ~ _2159;
    assign _5980 = _2160 ? _5979 : _5955;
    assign _5981 = _2551 ? _5955 : _5980;
    assign _391 = host_lane0_poly;
    assign _5947 = g_crc_0[31:31];
    assign _5948 = _5089 ^ _5947;
    assign _5950 = _5948 ? _391 : _3034;
    assign _5944 = g_crc_0[30:0];
    assign _5946 = { _5944,
                     _1398 };
    assign _5951 = _5946 ^ _5950;
    assign _5941 = g_crc_0[30:0];
    assign _5943 = { _5941,
                     _1398 };
    assign _5952 = g_data_left_0 ? _5951 : _5943;
    assign _5953 = _2159 ? g_crc_0 : _5952;
    assign _5954 = _2220 ? _5953 : g_crc_0;
    assign _5955 = _2212 ? _5954 : g_crc_0;
    assign _5982 = _2151 ? _5981 : _5955;
    assign _5983 = _2502 ? _382 : _5982;
    assign _5985 = _2500 ? _3034 : _5983;
    assign _392 = _5985;
    always @(posedge _449) begin
        if (_447)
            g_crc_0 <= _3034;
        else
            g_crc_0 <= _392;
    end
    assign _4799 = g_crc_0[31:31];
    assign _4800 = _4799 ^ _380;
    assign _5088 = g_data_left_0 ? _5087 : _4800;
    assign _5089 = _2159 ? _2548 : _5088;
    assign _5986 = _2220 ? _5089 : g_last_0;
    assign _5987 = _2212 ? _5986 : g_last_0;
    assign _5989 = _2151 ? _5988 : _5987;
    assign _5991 = _2502 ? _2849 : _5989;
    assign _393 = _5991;
    always @(posedge _449) begin
        if (_447)
            g_last_0 <= vdd;
        else
            g_last_0 <= _393;
    end
    assign _2547 = ~ g_last_0;
    assign _2544 = _400 == _1554;
    assign _2548 = _2544 ? _2547 : gnd;
    assign _5993 = _414 == _1554;
    assign _5994 = _5993 ? _1985 : g_prev_0;
    assign _5995 = _2151 ? _5994 : g_prev_0;
    assign _5997 = _2502 ? _2849 : _5995;
    assign _394 = _5997;
    always @(posedge _449) begin
        if (_447)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _394;
    end
    assign _2541 = _1985 == g_prev_0;
    assign _5998 = _2080 ? _1985 : _2537;
    assign _5999 = _2151 ? _2537 : _5998;
    assign _395 = _5999;
    always @(posedge _449) begin
        if (_447)
            _2537 <= _1398;
        else
            _2537 <= _395;
    end
    assign _2533 = ~ _2080;
    assign _6001 = _2080 ? _2849 : _2531;
    assign _6003 = _2151 ? _1398 : _6001;
    assign _6005 = _2502 ? _1398 : _6003;
    assign _396 = _6005;
    always @(posedge _449) begin
        if (_447)
            _2531 <= _1398;
        else
            _2531 <= _396;
    end
    assign _2527 = ~ _418;
    assign _2528 = _1996 & _2527;
    assign _2532 = _2528 & _2531;
    assign _2534 = _2532 & _2533;
    assign _2538 = _2534 ? _2537 : _1985;
    assign _2526 = _414 == _1554;
    assign _2542 = _2526 ? _2541 : _2538;
    assign _2549 = _2542 == _2548;
    assign _2550 = ~ _2549;
    assign _2551 = _2159 & _2550;
    assign _6016 = _2551 ? _6011 : _6015;
    assign _6007 = g_cnt_0 + _6266;
    assign _6008 = g_data_left_0 ? _6007 : g_cnt_0;
    assign _6009 = _2159 ? g_cnt_0 : _6008;
    assign _6010 = _2220 ? _6009 : g_cnt_0;
    assign _6011 = _2212 ? _6010 : g_cnt_0;
    assign _6017 = _2151 ? _6016 : _6011;
    assign _6019 = _2502 ? _1513 : _6017;
    assign _397 = _6019;
    always @(posedge _449) begin
        if (_447)
            g_cnt_0 <= _1513;
        else
            g_cnt_0 <= _397;
    end
    assign g_data_left_0 = g_cnt_0 < _2173;
    assign _2213 = _2159 | g_data_left_0;
    assign _2220 = _2213 | _2219;
    assign _6036 = _2220 ? _6035 : g_run_0;
    assign _6037 = _2212 ? _6036 : g_run_0;
    assign _6055 = _2151 ? _6054 : _6037;
    assign _6057 = _2502 ? _1406 : _6055;
    assign _398 = _6057;
    always @(posedge _449) begin
        if (_447)
            g_run_0 <= _1406;
        else
            g_run_0 <= _398;
    end
    assign _2158 = g_run_0 == _222;
    assign _400 = host_lane0_stuff;
    assign _2153 = _400 == _3808;
    assign _2154 = ~ _2153;
    assign _2159 = _2154 & _2158;
    assign _2812 = ~ _2159;
    assign _2813 = _2812 & g_data_left_0;
    assign _2816 = _2813 & _2815;
    assign _2147 = ~ _2141;
    assign _2148 = _2144 & _2147;
    always @(posedge _449) begin
        if (_447)
            _2144 <= _1398;
        else
            _2144 <= _2141;
    end
    assign _2145 = ~ _2144;
    assign _2137 = _496[7:7];
    assign _2136 = _496[6:6];
    assign _2135 = _496[5:5];
    assign _2134 = _496[4:4];
    assign _2133 = _496[3:3];
    assign _2132 = _496[2:2];
    assign _2131 = _496[1:1];
    assign _2130 = _496[0:0];
    assign _402 = host_lane0_clk_pin;
    always @* begin
        case (_402)
        0:
            _2138 <= _2130;
        1:
            _2138 <= _2131;
        2:
            _2138 <= _2132;
        3:
            _2138 <= _2133;
        4:
            _2138 <= _2134;
        5:
            _2138 <= _2135;
        6:
            _2138 <= _2136;
        default:
            _2138 <= _2137;
        endcase
    end
    always @(posedge _449) begin
        if (_447)
            _2141 <= _1398;
        else
            _2141 <= _2138;
    end
    assign _2146 = _2141 & _2145;
    assign _404 = host_lane0_clk_edge;
    assign _2149 = _404 ? _2148 : _2146;
    assign _2208 = g_ph_0 == _1513;
    assign _2105 = _2080 & _2104;
    assign _2106 = _2105 & g_hoff_0;
    assign _2205 = ~ _2106;
    assign _2204 = ~ _2100;
    assign _2206 = _2204 & _2205;
    assign _2209 = _2206 & _2208;
    assign _2210 = _1999 ? vdd : _2209;
    assign _2211 = _418 ? _2149 : _2210;
    assign _2202 = ~ _423;
    assign _2201 = _1972 | _2200;
    assign _2203 = _2201 & _2202;
    assign _2212 = _2203 & _2211;
    assign _2817 = _2212 & _2816;
    assign _2823 = _2817 & _2822;
    assign _6058 = ~ _423;
    assign _6059 = _425 & _6058;
    assign _6060 = _6059 & _2823;
    assign _6064 = _6060 ? _1398 : _6062;
    assign _6066 = _5216 ? _1398 : _6064;
    assign _6068 = _5214 ? _1398 : _6066;
    assign _405 = _6068;
    always @(posedge _449) begin
        if (_447)
            _2376 <= _1398;
        else
            _2376 <= _405;
    end
    assign _6070 = _2376 | _6069;
    assign _406 = _6070;
    assign _2197 = ~ _423;
    assign _2198 = _425 & _2197;
    assign _2199 = _1994 & _2198;
    assign _2200 = _2199 & _406;
    assign _5117 = _1994 & _1992;
    assign _5116 = _1972 | _904;
    assign _5118 = _5116 | _5117;
    assign _5119 = _5118 | _2200;
    assign _5121 = _5119 & _5120;
    assign _6081 = _5121 ? _6080 : g_ph_0;
    assign _6083 = _2502 ? _1513 : _6081;
    assign _407 = _6083;
    always @(posedge _449) begin
        if (_447)
            g_ph_0 <= _1513;
        else
            g_ph_0 <= _407;
    end
    assign _2101 = g_ph_0 < _2086;
    assign _2031 = _1684[7:7];
    assign _2030 = _1684[6:6];
    assign _2029 = _1684[5:5];
    assign _2028 = _1684[4:4];
    assign _2027 = _1684[3:3];
    assign _2026 = _1684[2:2];
    assign _2025 = _1684[1:1];
    assign _409 = pins_hn;
    always @(posedge _449) begin
        if (_447)
            _1684 <= _1563;
        else
            _1684 <= _409;
    end
    assign _2024 = _1684[0:0];
    always @* begin
        case (_416)
        0:
            _2032 <= _2024;
        1:
            _2032 <= _2025;
        2:
            _2032 <= _2026;
        3:
            _2032 <= _2027;
        4:
            _2032 <= _2028;
        5:
            _2032 <= _2029;
        6:
            _2032 <= _2030;
        default:
            _2032 <= _2031;
        endcase
    end
    always @(posedge _449) begin
        if (_447)
            _2035 <= _1398;
        else
            _2035 <= _2032;
    end
    assign _2036 = _2035 == _1985;
    assign _2055 = ~ g_hoff_0;
    assign _2056 = _2055 & _2036;
    assign _2104 = _2056 ? _2103 : _2101;
    assign _2095 = _2060[17:0];
    assign _2093 = _2060[18:18];
    assign _2094 = ~ _2093;
    assign _2096 = { _2094,
                     _2095 };
    assign _2091 = _2088[17:0];
    assign _2082 = _412[15:1];
    assign _2083 = { _1398,
                     _2082 };
    always @(posedge _449) begin
        if (_447)
            _2086 <= _1513;
        else
            _2086 <= _2083;
    end
    assign gnd = 1'b0;
    assign _2088 = { gnd,
                     _2086,
                     _1554 };
    assign _2089 = _2088[18:18];
    assign _2090 = ~ _2089;
    assign _2092 = { _2090,
                     _2091 };
    assign _2097 = _2092 < _2096;
    assign _6084 = _2097 | _2104;
    assign _6085 = _2080 & _6084;
    assign _6090 = _6085 ? _6089 : _6088;
    assign _6092 = _2502 ? _1398 : _6090;
    assign _410 = _6092;
    always @(posedge _449) begin
        if (_447)
            g_hoff_0 <= _1398;
        else
            g_hoff_0 <= _410;
    end
    assign _2038 = g_hoff_0 & _2037;
    assign _2054 = _2038 ? _2053 : _2052;
    assign _2060 = { _2054,
                     _2059,
                     vdd };
    assign _2061 = _2060[18:18];
    assign _2062 = ~ _2061;
    assign _2064 = { _2062,
                     _2063 };
    assign _2019 = _2016[17:0];
    assign _2012 = { _1406,
                     _412 };
    assign _412 = host_lane0_div_int;
    assign _2005 = _412[15:1];
    assign _2006 = { _1398,
                     _2005 };
    assign _2007 = { _1406,
                     _2006 };
    assign _2008 = _2007[16:0];
    assign _2010 = { _2008,
                     _3808 };
    assign _2013 = _2010 - _2012;
    always @(posedge _449) begin
        if (_447)
            _2016 <= _2072;
        else
            _2016 <= _2013;
    end
    assign _2017 = _2016[18:18];
    assign _2018 = ~ _2017;
    assign _2020 = { _2018,
                     _2019 };
    assign _2065 = _2020 < _2064;
    assign _2079 = _2065 & _2078;
    assign _904 = g_mode_0 == _3003;
    assign _2001 = _1972 | _904;
    assign _2000 = _1992 & _1996;
    assign _2002 = _2000 & _2001;
    assign _2080 = _2002 & _2079;
    assign _2098 = _2080 & _2097;
    assign _2100 = _2098 & _2099;
    assign _2126 = _2100 ? _2125 : _2124;
    assign _414 = host_lane0_code;
    assign _1996 = _414 == _1555;
    assign _1997 = ~ _1996;
    assign _1998 = _1994 | _1997;
    assign _1991 = ~ _418;
    always @(posedge _449) begin
        if (_447)
            _1988 <= _1398;
        else
            _1988 <= _1985;
    end
    assign _1981 = _496[7:7];
    assign _1980 = _496[6:6];
    assign _1979 = _496[5:5];
    assign _1978 = _496[4:4];
    assign _1977 = _496[3:3];
    assign _1976 = _496[2:2];
    assign _1975 = _496[1:1];
    assign _1974 = _496[0:0];
    assign _416 = host_lane0_data_pin;
    always @* begin
        case (_416)
        0:
            _1982 <= _1974;
        1:
            _1982 <= _1975;
        2:
            _1982 <= _1976;
        3:
            _1982 <= _1977;
        4:
            _1982 <= _1978;
        5:
            _1982 <= _1979;
        6:
            _1982 <= _1980;
        default:
            _1982 <= _1981;
        endcase
    end
    always @(posedge _449) begin
        if (_447)
            _1985 <= _1398;
        else
            _1985 <= _1982;
    end
    assign _1989 = _1985 ^ _1988;
    assign _1990 = _423 & _1989;
    assign _1992 = _1990 & _1991;
    assign _1999 = _1992 & _1998;
    assign _2129 = _1999 ? _2128 : _2126;
    assign _418 = host_lane0_clk_pin_en;
    assign _2150 = _418 ? _2149 : _2129;
    assign _1972 = g_mode_0 == _1555;
    assign _1973 = _1972 & _423;
    assign _2151 = _1973 & _2150;
    assign _6154 = _2151 ? _6153 : _6102;
    assign _2195 = _420 == _2521;
    assign _6156 = _2195 ? _3808 : _6154;
    assign _5925 = _420 == _2898;
    assign _6163 = _5925 ? _6162 : _6156;
    assign _2502 = _420 == _2552;
    assign _6170 = _2502 ? _6169 : _6163;
    assign _2499 = _420 == _2522;
    assign _2500 = _2499 | _457;
    assign _6172 = _2500 ? _3808 : _6170;
    assign _419 = _6172;
    always @(posedge _449) begin
        if (_447)
            g_mode_0 <= _3808;
        else
            g_mode_0 <= _419;
    end
    assign _1994 = g_mode_0 == _1554;
    assign _2372 = _1994 | _1972;
    assign _5216 = _420 == _2552;
    assign _6178 = _5216 ? _2849 : _2370;
    assign _5212 = _420 == _2522;
    assign _3862 = _1023[90:88];
    assign _3861 = _1013[90:88];
    assign _3860 = _1003[90:88];
    assign _3859 = _488[90:88];
    always @* begin
        case (f_winner)
        0:
            f_w_tx_pin <= _3859;
        1:
            f_w_tx_pin <= _3860;
        2:
            f_w_tx_pin <= _3861;
        default:
            f_w_tx_pin <= _3862;
        endcase
    end
    assign _3855 = _1023[87:87];
    assign _3854 = _1013[87:87];
    assign _3853 = _1003[87:87];
    assign _3852 = _488[87:87];
    always @* begin
        case (f_winner)
        0:
            _3856 <= _3852;
        1:
            _3856 <= _3853;
        2:
            _3856 <= _3854;
        default:
            _3856 <= _3855;
        endcase
    end
    assign _6173 = ~ _3856;
    assign _6174 = _1530 & _6173;
    assign _6176 = _6174 ? f_w_tx_pin : _1406;
    assign _420 = _6176;
    assign _5210 = _420 == _2521;
    assign _5213 = _5210 | _5212;
    assign _5214 = _5213 | _457;
    assign _6180 = _5214 ? _1398 : _6178;
    assign _421 = _6180;
    always @(posedge _449) begin
        if (_447)
            _2370 <= _1398;
        else
            _2370 <= _421;
    end
    assign _423 = host_lane0_dir;
    assign _2366 = ~ _423;
    assign _425 = host_pkt0_en;
    assign _2367 = _425 & _2366;
    assign _2371 = _2367 & _2370;
    assign _2373 = _2371 & _2372;
    assign _2378 = _2373 & _2377;
    assign _2383 = _2378 & _2382;
    assign f_pkt_tx_req0 = _2383 & _2262;
    assign _2387 = f_pkt_tx_req0 | _2386;
    assign f_pkt_g0 = _2365 & _2387;
    assign _6181 = f_pkt_g0 & _2386;
    assign _6183 = _6181 | _6182;
    assign _6185 = _6183 | _6184;
    assign _427 = host_spec_locs_we;
    assign f_spec_we = _427 & _1588;
    assign _6187 = f_spec_we ? _1398 : _6185;
    assign _428 = _6187;
    always @(posedge _449) begin
        if (_447)
            _1908 <= _1398;
        else
            _1908 <= _428;
    end
    assign _2364 = ~ _1908;
    assign _1937 = ~ f_sweeping;
    assign _430 = host_rec_we;
    assign _1936 = _430 & _1588;
    assign f_store_we = _1936 & _1937;
    assign _6191 = f_pf_n + _2552;
    assign _6192 = _6189 ? _6191 : f_pf_n;
    assign _6194 = _4160 ? _1406 : _6192;
    assign _6195 = _5053 ? _1406 : _6194;
    assign _431 = _6195;
    always @(posedge _449) begin
        if (_447)
            f_pf_n <= _1406;
        else
            f_pf_n <= _431;
    end
    assign _1931 = f_pf_n[2:2];
    assign _1932 = ~ _1931;
    assign _1927 = f_beat_r < _2522;
    assign _1933 = _1925 ? _1932 : _1927;
    assign f_fetch_rd = f_in_fetch & _1933;
    assign _1935 = f_fetch_rd | f_sweeping;
    assign _1939 = _1935 | f_store_we;
    assign _2363 = ~ _1939;
    assign _2365 = _2363 & _2364;
    assign _2430 = _2365 & _2429;
    assign _2433 = _2430 & _2432;
    assign _2435 = _2433 & _2434;
    assign _2436 = _2435 & f_in_eval;
    assign _2437 = _2436 & _452;
    assign _2438 = _2437 & f_pf_on;
    assign _2441 = _2438 & _2440;
    assign _6189 = _2441 | _6188;
    assign _6197 = _4160 ? _1398 : _6189;
    assign _6198 = _5053 ? _1398 : _6197;
    assign _432 = _6198;
    always @(posedge _449) begin
        if (_447)
            f_pf_infl <= _1398;
        else
            f_pf_infl <= _432;
    end
    assign _6202 = f_pf_infl & _6201;
    assign _6203 = _6202 ? _260 : f_shadow0;
    assign _433 = _6203;
    always @(posedge _449) begin
        if (_447)
            f_shadow0 <= _476;
        else
            f_shadow0 <= _433;
    end
    assign _2802 = f_shadow0[63:0];
    assign _4948 = _2802[26:24];
    assign _4947 = _611[26:24];
    assign _4949 = _1925 ? _4948 : _4947;
    assign _4945 = _1023[93:91];
    assign _4944 = _1013[93:91];
    assign _4943 = _1003[93:91];
    assign _4942 = _488[93:91];
    always @* begin
        case (f_winner)
        0:
            _4946 <= _4942;
        1:
            _4946 <= _4943;
        2:
            _4946 <= _4944;
        default:
            _4946 <= _4945;
        endcase
    end
    assign f_a_rst = f_entry_now ? _4949 : _4946;
    assign _6204 = f_a_rst[1:1];
    assign _6205 = f_act_en & _6204;
    assign _6215 = _6205 ? _6214 : _6212;
    assign _6217 = _2927 ? _1513 : _6215;
    assign _434 = _6217;
    always @(posedge _449) begin
        if (_447)
            _535 <= _1513;
        else
            _535 <= _434;
    end
    assign _1062 = _1003[25:24];
    always @* begin
        case (_1062)
        0:
            _1063 <= f_clk0;
        1:
            _1063 <= _535;
        2:
            _1063 <= _538;
        default:
            _1063 <= _538;
        endcase
    end
    assign _1065 = _1063 == _1395;
    assign _1133 = _1065 ? _1132 : _1129;
    assign _518 = { f_in_eval,
                    f_in_eval };
    assign _519 = { _518,
                    _518 };
    assign _520 = { _519,
                    _519 };
    assign _1023 = f_rec[511:400];
    assign f_chgmask3 = _1023[23:16];
    assign _1013 = f_rec[399:288];
    assign f_chgmask2 = _1013[23:16];
    assign f_chgmask0 = _488[23:16];
    always @* begin
        case (f_winner)
        0:
            _6223 <= f_chgmask0;
        1:
            _6223 <= f_chgmask1;
        2:
            _6223 <= f_chgmask2;
        default:
            _6223 <= f_chgmask3;
        endcase
    end
    assign _6224 = _1530 ? _6223 : _1563;
    assign _6225 = ~ _6224;
    assign f_watch = _611[57:50];
    assign _6220 = ~ f_watch;
    assign _6221 = f_changed_all & _6220;
    assign _6226 = _6221 & _6225;
    assign _436 = host_keep_chg;
    assign _6218 = f_in_eval & _436;
    assign _6227 = _6218 ? _6226 : _1563;
    always @(posedge _449) begin
        if (_447)
            _6230 <= _1563;
        else
            _6230 <= _6227;
    end
    assign f_kept = _6230;
    assign _521 = f_kept & _520;
    always @(posedge _449) begin
        if (_447)
            _515 <= _1563;
        else
            _515 <= f_pins_s;
    end
    assign f_chg_now = f_pins_s ^ _515;
    assign _6232 = _472 == _1555;
    assign _6234 = _6232 ? _1563 : f_changed;
    assign _6231 = _472 == _1554;
    assign _6235 = _6231 ? f_changed_all : _6234;
    assign _6237 = _2927 ? _1563 : _6235;
    assign _438 = _6237;
    always @(posedge _449) begin
        if (_447)
            f_changed <= _1563;
        else
            f_changed <= _438;
    end
    assign _517 = f_changed | f_chg_now;
    assign f_changed_all = _517 | _521;
    assign _1056 = f_changed_all & f_chgmask1;
    assign _1058 = _1056 == _1563;
    assign _1059 = ~ _1058;
    assign f_chgmask1 = _1003[23:16];
    assign _1055 = f_chgmask1 == _1563;
    assign _1060 = _1055 | _1059;
    assign _1049 = _1003[7:0];
    assign _1047 = _1003[15:8];
    assign _440 = pins_in;
    always @(posedge _449) begin
        if (_447)
            _496 <= _1563;
        else
            _496 <= _440;
    end
    always @(posedge _449) begin
        if (_447)
            f_pins_s <= _1563;
        else
            f_pins_s <= _496;
    end
    assign _1048 = f_pins_s ^ _1047;
    assign _1050 = _1048 & _1049;
    assign _1052 = _1050 == _1563;
    assign _1003 = f_rec[287:176];
    assign _1004 = _1003[111:105];
    assign _1005 = ~ _1004;
    assign _1045 = _1005 == _1428;
    assign _1046 = ~ _1045;
    assign _1053 = _1046 & _1052;
    assign _1061 = _1053 & _1060;
    assign _1134 = _1061 & _1133;
    assign _1144 = _1134 & _1143;
    assign _1183 = _1144 & _1182;
    assign _1184 = f_in_eval & _1183;
    assign _1188 = _1184 & _1187;
    assign f_fire1 = _1188 & _1042;
    assign _1340 = f_fire1 ? _1554 : _1338;
    assign f_winner = f_fire0 ? _3808 : _1340;
    always @* begin
        case (f_winner)
        0:
            _6247 <= _490;
        1:
            _6247 <= _1005;
        2:
            _6247 <= _1015;
        default:
            _6247 <= _1025;
        endcase
    end
    assign _6248 = _6247 == _1538;
    assign _6249 = ~ _6248;
    assign _6250 = _6249 ? _6247 : _1538;
    assign _442 = host_recover_loc;
    assign _6241 = _2927 ? _442 : _6240;
    assign _443 = _6241;
    always @(posedge _449) begin
        if (_447)
            _6240 <= _1550;
        else
            _6240 <= _443;
    end
    assign f_policy = _611[59:58];
    assign _6244 = f_policy == _1555;
    assign _6245 = _6244 ? _6240 : _1538;
    assign _6246 = f_viol_now ? _6245 : _1538;
    assign _6251 = _1530 ? _6250 : _6246;
    assign _6242 = _472 == _1555;
    assign _6252 = _6242 ? _6251 : _1538;
    assign _6253 = _2927 ? _149 : _6252;
    assign _444 = _6253;
    always @(posedge _449) begin
        if (_447)
            _1538 <= _1550;
        else
            _1538 <= _444;
    end
    assign _4109 = _490 == _1538;
    assign _4110 = ~ _4109;
    assign _4107 = _490 == _1428;
    assign _4108 = ~ _4107;
    assign _4111 = _4108 & _4110;
    assign _4118 = _4111 | _4117;
    assign _4125 = _4118 | _4124;
    assign _4132 = _4125 | _4131;
    assign _4105 = f_in_eval & _452;
    assign _4133 = _4105 & _4132;
    assign _4160 = _4133 & _4159;
    assign _6255 = _4160 ? _2849 : f_pf_on;
    assign _5051 = ~ _1925;
    assign _5052 = f_in_fetch & _5051;
    assign _5050 = _2927 | _2708;
    assign _5053 = _5050 | _5052;
    assign _6257 = _5053 ? _1398 : _6255;
    assign _445 = _6257;
    always @(posedge _449) begin
        if (_447)
            f_pf_on <= _1398;
        else
            f_pf_on <= _445;
    end
    assign vdd = 1'b1;
    assign _447 = clear;
    assign _449 = clock;
    assign _6258 = ~ _2708;
    assign _6259 = _1925 & _6258;
    assign _450 = _6259;
    always @(posedge _449) begin
        if (_447)
            _1914 <= _1398;
        else
            _1914 <= _450;
    end
    assign _452 = host_fetch_ahead;
    assign _1915 = _452 | _1914;
    assign _1910 = f_beat_r == _1406;
    assign _1911 = f_in_fetch & _1910;
    assign _1916 = _1911 & _1915;
    assign _1920 = _1916 & f_pf_on;
    assign _1925 = _1920 & _1924;
    assign _2708 = _1925 & _2707;
    assign _2698 = f_beat_r == _2522;
    assign _2699 = f_in_fetch & _2698;
    assign f_entry_now = _2699 | _2708;
    assign f_act_en = f_entry_now | _1530;
    assign _6261 = f_act_en & _6260;
    assign _6271 = _6261 ? _6270 : _6268;
    assign _6273 = _2927 ? _1513 : _6271;
    assign _453 = _6273;
    always @(posedge _449) begin
        if (_447)
            f_clk0 <= _1513;
        else
            f_clk0 <= _453;
    end
    assign _2983 = _611[33:32];
    always @* begin
        case (_2983)
        0:
            _2984 <= f_clk0;
        1:
            _2984 <= _535;
        2:
            _2984 <= _538;
        default:
            _2984 <= _538;
        endcase
    end
    assign _2982 = _611[49:34];
    assign _2985 = _2982 < _2984;
    assign _611 = f_rec[63:0];
    assign _2980 = _611[31:31];
    assign _2978 = ~ _1530;
    assign _2979 = f_in_eval & _2978;
    assign _2981 = _2979 & _2980;
    assign _2986 = _2981 & _2985;
    assign _2991 = _2986 & _2990;
    assign _2999 = _2991 | f_unexp_now;
    assign f_viol_now = _2999 | f_amb_now;
    assign _6279 = f_viol_now ? _6278 : f_beat_r;
    assign _6282 = _1530 ? _6281 : _6279;
    assign _6275 = _472 == _1555;
    assign _6283 = _6275 ? _6282 : f_beat_r;
    assign _6274 = _472 == _1554;
    assign _6288 = _6274 ? _6287 : _6283;
    assign _6290 = _2927 ? _1406 : _6288;
    assign _454 = _6290;
    always @(posedge _449) begin
        if (_447)
            f_beat_r <= _1406;
        else
            f_beat_r <= _454;
    end
    assign _550 = f_beat_r == _1406;
    assign f_in_fetch = _472 == _1554;
    assign _551 = f_in_fetch & _550;
    assign _6295 = _551 ? _562 : _6294;
    assign _6291 = _472 == _1554;
    assign _6296 = _6291 ? _6295 : _477;
    assign _455 = _6296;
    always @(posedge _449) begin
        if (_447)
            _477 <= _476;
        else
            _477 <= _455;
    end
    assign f_rec = { _477,
                     _480,
                     _483,
                     _486 };
    assign _488 = f_rec[175:64];
    assign _489 = _488[111:105];
    assign _490 = ~ _489;
    assign _492 = _490 == _1428;
    assign _493 = ~ _492;
    assign _506 = _493 & _505;
    assign _528 = _506 & _527;
    assign _854 = _528 & _853;
    assign _938 = _854 & _937;
    assign _985 = _938 & _984;
    assign f_in_eval = _472 == _1555;
    assign _986 = f_in_eval & _985;
    assign _995 = _986 & _994;
    assign f_fire0 = _995 & _1042;
    assign _1426 = f_fire0 | f_fire1;
    assign _1427 = _1426 | f_fire2;
    assign _1530 = _1427 | f_fire3;
    assign _6315 = _1530 ? _6314 : _6312;
    assign _6300 = _472 == _3003;
    assign _6302 = _6300 ? _3808 : _472;
    assign _6298 = _472 == _1555;
    assign _6316 = _6298 ? _6315 : _6302;
    assign _6297 = _472 == _1554;
    assign _6319 = _6297 ? _6318 : _6316;
    assign _457 = host_stop;
    assign _6321 = _457 ? _3808 : _6319;
    assign _6323 = _2927 ? _1554 : _6321;
    assign _458 = _6323;
    always @(posedge _449) begin
        if (_447)
            _472 <= _3808;
        else
            _472 <= _458;
    end
    assign _1588 = _472 == _3808;
    assign _460 = host_verify;
    assign _3975 = _460 & _1588;
    assign _3977 = _3975 & _3976;
    assign _6325 = _3977 ? _2849 : f_sweeping;
    assign _6335 = f_sweeping ? _6334 : _6325;
    assign _461 = _6335;
    always @(posedge _449) begin
        if (_447)
            f_sweeping <= _1398;
        else
            f_sweeping <= _461;
    end
    assign _6348 = f_sweeping ? _6347 : _6341;
    assign _462 = _6348;
    always @(posedge _449) begin
        if (_447)
            f_image_valid <= _1398;
        else
            f_image_valid <= _462;
    end
    assign _464 = host_start;
    assign _2926 = _464 & f_image_valid;
    assign _2927 = _2926 & _2877;
    assign _6383 = _2927 ? _1563 : _6381;
    assign _465 = _6383;
    always @(posedge _449) begin
        if (_447)
            f_pout <= _1563;
        else
            f_pout <= _465;
    end
    assign _3900 = f_pout[7:7];
    assign _467 = host_pin_src;
    assign _3896 = _467[23:21];
    always @* begin
        case (_3896)
        0:
            _3907 <= _3900;
        1:
            _3907 <= f_lane0_out;
        2:
            _3907 <= _3901;
        3:
            _3907 <= _3902;
        4:
            _3907 <= _3904;
        5:
            _3907 <= f_lane1_out;
        6:
            _3907 <= _3905;
        default:
            _3907 <= _3906;
        endcase
    end
    assign _3971 = { _3907,
                     _3916,
                     _3925,
                     _3934,
                     _3943,
                     _3952,
                     _3961,
                     _3970 };
    assign _6385 = _3971 & _6384;
    assign pins_out = _6385;
    assign pins_oe = _3974;
    assign st_running = _3821;
    assign st_in_entry = f_in_fetch;
    assign st_cur_loc = _1538;
    assign st_accepting = _3820;
    assign st_taken = _3818;
    assign st_taken_edge = _3815;
    assign st_viol = _3812;
    assign st_viol_kind = _3809;
    assign st_timestamp = ts_reg;
    assign st_tx_full = _2627;
    assign st_tx_empty = f_tx_empty;
    assign st_rx_data = _3804;
    assign st_rx_empty = _3590;
    assign st_vlog_data = _3588;
    assign st_vlog_empty = _3027;
    assign st_cov_rdata = _3035;
    assign st_irq = _3031;
    assign st_halted_viol = _2962;
    assign st_rx_overflow = _2955;
    assign st_vlog_overflow = _2937;
    assign st_cov_overrun = _2930;
    assign st_host_err = _2911;
    assign st_host_err_cause = _2916;
    assign st_lane_active = _2856;
    assign st_image_valid = f_image_valid;
    assign st_verify_busy = f_sweeping;
    assign st_tx_collision = _2848;
    assign st_drops = _2795;
    assign st_lane_status = _2622;
    assign st_pkt_busy = _270;
    assign st_pkt_rdata = _2476;
    assign st_pkt_cnt = _2470;
    assign st_cnt = _867;
    assign st_crc = _2469;
    assign st_spec_locs = _1611;
    assign ram_rec_addr = _2466;
    assign ram_rec_re = _2442;
    assign ram_rec_we = _2361;
    assign ram_rec_wdata = _2360;
    assign ram_cov_addr = _1607;
    assign ram_cov_re = _1602;
    assign ram_cov_we = _1599;
    assign ram_cov_wdata = _1586;

endmodule
