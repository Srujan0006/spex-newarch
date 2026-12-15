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
    output [7:0] ram_cov_addr;
    output ram_cov_re;
    output ram_cov_we;
    output [31:0] ram_cov_wdata;

    wire [11:0] _1609;
    wire _1606;
    wire _1607;
    wire [11:0] _1608;
    wire _1610;
    wire [11:0] _1611;
    wire [11:0] _1612;
    wire [11:0] _1598;
    wire [11:0] _1436;
    wire [11:0] _1433;
    wire [12:0] _1430;
    wire [9:0] _1427;
    wire [12:0] _1428;
    wire [12:0] _1429;
    wire [2:0] _1423;
    reg [2:0] _1403;
    wire [2:0] _1;
    reg [2:0] _1424;
    wire [12:0] _1425;
    wire [12:0] _1410;
    wire [12:0] _1409;
    wire [15:0] _1404;
    wire _1408;
    wire [12:0] _1411;
    wire [12:0] _2;
    reg [12:0] _1420;
    wire _1426;
    wire [12:0] _1431;
    wire [12:0] _1417;
    wire _1432;
    wire [11:0] _1435;
    wire _1415;
    wire [15:0] _1412;
    wire _1413;
    wire _3;
    reg _1416;
    wire [11:0] _1437;
    wire [11:0] _4;
    reg [11:0] _1599;
    wire [11:0] _1440;
    reg [1:0] _1406;
    reg [15:0] _1407;
    wire [15:0] _1438;
    wire _1439;
    wire [11:0] _1442;
    wire [11:0] _5;
    reg [11:0] _1596;
    wire _1600;
    wire _1601;
    wire [11:0] _1602;
    wire [11:0] _1593;
    wire _1603;
    wire [11:0] _1604;
    wire [7:0] _1591;
    wire _1592;
    wire [11:0] _1605;
    wire [7:0] _1589;
    wire [7:0] _1588;
    wire [1:0] _1583;
    wire [1:0] _1582;
    wire _1571;
    wire _1563;
    wire _1572;
    wire _6;
    reg _1581;
    wire [1:0] _1584;
    wire [6:0] _1578;
    wire [8:0] _1585;
    wire [7:0] _1576;
    wire [8:0] _1577;
    wire [8:0] _1586;
    wire _1587;
    wire [7:0] _1590;
    wire [31:0] _1613;
    wire [31:0] _8;
    wire [31:0] _1614;
    wire _1627;
    wire _1625;
    wire _1620;
    wire _1618;
    wire _1617;
    wire _1619;
    wire _1621;
    wire f_host_cov_we;
    wire _1629;
    wire _1628;
    wire _1630;
    wire [7:0] _12;
    reg [7:0] _1634;
    wire [7:0] _14;
    wire [7:0] _1631;
    wire [7:0] _1635;
    wire [127:0] _17;
    wire [7:0] _2377;
    wire [3:0] _2375;
    wire [3:0] _2374;
    wire _2376;
    wire [7:0] _2378;
    wire [7:0] _2372;
    wire [3:0] _2370;
    wire [3:0] _2369;
    wire _2371;
    wire [7:0] _2373;
    wire [7:0] _2367;
    wire [3:0] _2365;
    wire [3:0] _2364;
    wire _2366;
    wire [7:0] _2368;
    wire [7:0] _2362;
    wire [3:0] _2360;
    wire [3:0] _2359;
    wire _2361;
    wire [7:0] _2363;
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
    wire [7:0] _19;
    wire [7:0] _1653;
    wire [7:0] _20;
    reg [7:0] _1652;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _1991;
    wire [7:0] _22;
    reg [7:0] f_pkt_wd1;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _2287;
    wire [7:0] _24;
    reg [7:0] f_pkt_wd0;
    reg [7:0] _2302;
    wire [7:0] _2301;
    wire [3:0] _2299;
    wire [3:0] _2298;
    wire _2300;
    wire [7:0] _2303;
    wire [127:0] _2379;
    wire [127:0] _2380;
    wire _2381;
    wire _2435;
    wire _2446;
    wire _2382;
    wire _2447;
    wire _2462;
    wire [1:0] _2481;
    wire [1:0] _2480;
    wire [1:0] _2482;
    wire [2:0] f_beat;
    wire [1:0] _2484;
    wire [7:0] _2485;
    wire [7:0] _2478;
    wire [7:0] _29;
    wire [1:0] _2471;
    wire [7:0] _2472;
    wire [7:0] _2470;
    wire [7:0] _2473;
    wire [7:0] _2474;
    wire [7:0] _2479;
    wire [7:0] _2486;
    wire [23:0] _2490;
    wire [7:0] _2517;
    wire [7:0] _35;
    reg [7:0] _2496;
    wire [2:0] _2572;
    wire [2:0] _2573;
    wire [2:0] _2542;
    wire [2:0] _2541;
    wire [2:0] _2543;
    wire [2:0] _2544;
    wire [2:0] _2574;
    wire [2:0] _2576;
    wire [2:0] _2578;
    wire [2:0] _38;
    reg [2:0] _2540;
    wire [7:0] _2641;
    wire [2:0] _2634;
    wire [2:0] _2604;
    wire [2:0] _2605;
    wire [2:0] _2635;
    wire [2:0] _2637;
    wire [2:0] _2639;
    wire [2:0] _39;
    reg [2:0] _2601;
    wire [7:0] _2640;
    wire [15:0] _2642;
    wire [7:0] _2670;
    wire [7:0] _2671;
    wire _2667;
    wire _2668;
    wire _2659;
    wire _2656;
    wire _2657;
    wire _2653;
    wire _2650;
    wire _2651;
    wire _2652;
    wire _2654;
    wire _2658;
    wire _2660;
    wire _2649;
    wire _2661;
    wire _2662;
    wire _2669;
    wire [7:0] _2672;
    wire [7:0] _2674;
    wire [7:0] _41;
    reg [7:0] _2665;
    wire [7:0] _2710;
    wire _2706;
    wire _2707;
    wire _2698;
    wire _2695;
    wire _2696;
    wire _2692;
    wire _2689;
    wire _2690;
    wire _2691;
    wire _2693;
    wire _2697;
    wire _2699;
    wire _2648;
    wire _2687;
    wire _2688;
    wire _2700;
    wire _2701;
    wire _2708;
    wire [7:0] _2711;
    wire [7:0] _2713;
    wire [7:0] _42;
    reg [7:0] _2704;
    wire [7:0] _2780;
    wire _2776;
    wire _2777;
    wire _2770;
    wire _2771;
    wire _2778;
    wire [7:0] _2781;
    wire [7:0] _2783;
    wire [7:0] _43;
    reg [7:0] _2774;
    wire [7:0] _2795;
    wire _2791;
    wire _2792;
    wire _2793;
    wire [7:0] _2796;
    wire [7:0] _2798;
    wire [7:0] _44;
    reg [7:0] _2789;
    wire [7:0] _2811;
    wire _2807;
    wire _2808;
    wire _2809;
    wire [7:0] _2812;
    wire _46;
    wire [7:0] _2814;
    wire [7:0] _47;
    reg [7:0] _2805;
    wire [39:0] _2815;
    wire _2869;
    wire _2831;
    wire _2865;
    wire _2870;
    wire _2872;
    wire _49;
    reg _2868;
    wire [1:0] _2876;
    wire [2:0] _2937;
    wire [2:0] _2939;
    wire [2:0] _54;
    reg [2:0] _2936;
    wire _2932;
    wire [2:0] _2922;
    wire [2:0] _2918;
    wire [2:0] _2919;
    wire [2:0] _2923;
    wire [2:0] _2914;
    wire [2:0] _2913;
    wire [2:0] _2915;
    wire [2:0] _2912;
    wire [2:0] _2916;
    wire [2:0] _2924;
    wire _2907;
    wire _2903;
    wire _2904;
    wire _2905;
    wire _2906;
    wire _2908;
    wire _2909;
    wire _2898;
    wire _2899;
    wire _2900;
    wire _2890;
    wire _2891;
    wire [1:0] _57;
    wire _2888;
    wire _2889;
    wire _2892;
    wire _2901;
    wire _58;
    reg _1575;
    wire _2884;
    wire _2883;
    wire _2885;
    wire _2881;
    wire _60;
    wire _62;
    wire _2880;
    wire _2882;
    wire _2886;
    wire _2878;
    wire _2877;
    wire _2879;
    wire _2887;
    wire _2902;
    wire _2910;
    wire [2:0] _2925;
    wire _2927;
    wire _2928;
    wire _2933;
    wire _2941;
    wire _64;
    wire _2943;
    wire _65;
    reg _2931;
    wire [7:0] _67;
    reg [7:0] _1570;
    wire [7:0] _1567;
    wire _2800;
    wire _2801;
    wire _2944;
    wire _2945;
    wire _68;
    reg _1562;
    wire _70;
    wire _1559;
    wire _2799;
    wire _2802;
    wire _2952;
    wire _2954;
    wire _71;
    reg _2950;
    wire _2786;
    wire _2959;
    wire _2961;
    wire _73;
    reg _2957;
    wire _2962;
    wire f_pkt_drop1;
    wire _75;
    wire _2964;
    wire f_pkt_drop0;
    wire _76;
    wire _2971;
    wire _2969;
    wire _2768;
    wire _2761;
    wire _2769;
    wire _2685;
    wire _2681;
    wire _2686;
    wire _2966;
    wire _77;
    wire _2967;
    wire _2968;
    wire _2970;
    wire _2972;
    wire _2977;
    wire _2979;
    wire _78;
    reg _2975;
    wire _2984;
    wire _2983;
    wire _2985;
    wire _2986;
    wire _2991;
    wire _82;
    wire _2993;
    wire _2995;
    wire _83;
    reg _2989;
    wire _3024;
    wire _3026;
    wire _3022;
    wire _3028;
    wire _3029;
    wire _3030;
    wire _2997;
    wire _3031;
    wire _3033;
    wire _84;
    reg _2982;
    wire _3048;
    wire [4:0] _86;
    wire [5:0] _3041;
    wire _3042;
    wire _3043;
    wire _88;
    wire _3044;
    wire [4:0] _3036;
    wire [4:0] _3034;
    wire [4:0] _90;
    wire _3035;
    wire [4:0] _3037;
    wire [5:0] _3038;
    wire _3039;
    wire _3040;
    wire _3045;
    wire _3049;
    wire _3050;
    wire _3051;
    wire [31:0] _93;
    wire [31:0] _3054;
    wire _3052;
    wire _3053;
    wire [31:0] _3055;
    wire _3603;
    wire _3604;
    wire [47:0] _3601;
    reg [47:0] _3605;
    wire _3597;
    wire _3598;
    reg [47:0] _3599;
    wire _3591;
    wire _3592;
    reg [47:0] _3593;
    wire _3585;
    wire _3586;
    reg [47:0] _3587;
    wire _3579;
    wire _3580;
    reg [47:0] _3581;
    wire _3573;
    wire _3574;
    reg [47:0] _3575;
    wire _3567;
    wire _3568;
    reg [47:0] _3569;
    wire [2:0] _3062;
    wire [2:0] _3063;
    wire [2:0] _96;
    reg [2:0] _3060;
    wire _3561;
    wire _3562;
    wire [2:0] _3531;
    wire [28:0] _3071;
    wire [28:0] _3073;
    wire [28:0] _3074;
    wire [2:0] _3067;
    wire _3069;
    wire [28:0] _3075;
    wire [28:0] _97;
    reg [28:0] ts_hi_m1_n;
    wire [28:0] ts_hi_m1;
    wire [28:0] _3528;
    wire [2:0] _3093;
    wire _3089;
    wire _3090;
    wire _3087;
    wire _3091;
    wire [2:0] _3094;
    wire _3084;
    wire _3085;
    wire _3082;
    wire _3081;
    wire _3083;
    wire _3086;
    wire [2:0] _3096;
    wire _3077;
    wire [2:0] _3097;
    wire [2:0] _98;
    reg [2:0] _3080;
    wire _3519;
    wire [2:0] _3521;
    wire [2:0] _3114;
    wire _3110;
    wire _3111;
    wire _3108;
    wire _3112;
    wire [2:0] _3115;
    wire _3105;
    wire _3106;
    wire _3103;
    wire _3102;
    wire _3104;
    wire _3107;
    wire [2:0] _3117;
    wire _3098;
    wire [2:0] _3118;
    wire [2:0] _99;
    reg [2:0] _3101;
    wire _3516;
    wire [2:0] _3518;
    wire [2:0] _3522;
    wire [2:0] _3135;
    wire _3131;
    wire _3132;
    wire _3129;
    wire _3133;
    wire [2:0] _3136;
    wire _3126;
    wire _3127;
    wire _3124;
    wire _3123;
    wire _3125;
    wire _3128;
    wire [2:0] _3138;
    wire _3119;
    wire [2:0] _3139;
    wire [2:0] _100;
    reg [2:0] _3122;
    wire _3512;
    wire [2:0] _3514;
    wire [2:0] _3156;
    wire _3152;
    wire _3153;
    wire _3150;
    wire _3154;
    wire [2:0] _3157;
    wire _3147;
    wire _3148;
    wire _3145;
    wire _3144;
    wire _3146;
    wire _3149;
    wire [2:0] _3159;
    wire _3140;
    wire [2:0] _3160;
    wire [2:0] _101;
    reg [2:0] _3143;
    wire _3509;
    wire [2:0] _3511;
    wire [2:0] _3515;
    wire [2:0] _3523;
    wire [2:0] _3177;
    wire _3173;
    wire _3174;
    wire _3171;
    wire _3175;
    wire [2:0] _3178;
    wire _3168;
    wire _3169;
    wire _3166;
    wire _3165;
    wire _3167;
    wire _3170;
    wire [2:0] _3180;
    wire _3161;
    wire [2:0] _3181;
    wire [2:0] _102;
    reg [2:0] _3164;
    wire _3504;
    wire [2:0] _3506;
    wire [2:0] _3198;
    wire _3194;
    wire _3195;
    wire _3192;
    wire _3196;
    wire [2:0] _3199;
    wire _3189;
    wire _3190;
    wire _3187;
    wire _3186;
    wire _3188;
    wire _3191;
    wire [2:0] _3201;
    wire _3182;
    wire [2:0] _3202;
    wire [2:0] _103;
    reg [2:0] _3185;
    wire _3501;
    wire [2:0] _3503;
    wire [2:0] _3507;
    wire [2:0] _3219;
    wire _3215;
    wire _3216;
    wire _3213;
    wire _3217;
    wire [2:0] _3220;
    wire _3210;
    wire _3211;
    wire _3208;
    wire _3207;
    wire _3209;
    wire _3212;
    wire [2:0] _3222;
    wire _3203;
    wire [2:0] _3223;
    wire [2:0] _104;
    reg [2:0] _3206;
    wire _3497;
    wire [2:0] _3499;
    wire [2:0] _3240;
    wire _3236;
    wire _3237;
    wire _3234;
    wire _3238;
    wire [2:0] _3241;
    wire _3231;
    wire _3232;
    wire _3229;
    wire _3228;
    wire _3230;
    wire _3233;
    wire [2:0] _3243;
    wire _3224;
    wire [2:0] _3244;
    wire [2:0] _105;
    reg [2:0] _3227;
    wire _3494;
    wire [2:0] _3496;
    wire [2:0] _3500;
    wire [2:0] _3508;
    wire [2:0] _3524;
    wire _3489;
    wire _3488;
    wire _3490;
    wire _3486;
    wire _3485;
    wire _3487;
    wire _3491;
    wire _3482;
    wire _3481;
    wire _3483;
    wire _3479;
    wire _3478;
    wire _3480;
    wire _3484;
    wire _3492;
    wire [2:0] _3525;
    wire [2:0] _3262;
    wire _3258;
    wire _3259;
    wire _3256;
    wire _3260;
    wire [2:0] _3263;
    wire _3253;
    wire _3254;
    wire _3252;
    wire _3255;
    wire [2:0] _3265;
    wire _3246;
    wire [2:0] _3251;
    wire _3245;
    wire [2:0] _3266;
    wire [2:0] _106;
    reg [2:0] _3249;
    wire _3467;
    wire _3466;
    wire _3468;
    wire [2:0] _3470;
    wire [2:0] _3284;
    wire _3280;
    wire _3281;
    wire _3278;
    wire _3282;
    wire [2:0] _3285;
    wire _3275;
    wire _3276;
    wire _3274;
    wire _3277;
    wire [2:0] _3287;
    wire _3268;
    wire [2:0] _3273;
    wire _3267;
    wire [2:0] _3288;
    wire [2:0] _107;
    reg [2:0] _3271;
    wire _3462;
    wire _3461;
    wire _3463;
    wire [2:0] _3465;
    wire _3471;
    wire [2:0] _3472;
    wire [2:0] _3306;
    wire _3302;
    wire _3303;
    wire _3300;
    wire _3304;
    wire [2:0] _3307;
    wire _3297;
    wire _3298;
    wire _3296;
    wire _3299;
    wire [2:0] _3309;
    wire _3290;
    wire [2:0] _3295;
    wire _3289;
    wire [2:0] _3310;
    wire [2:0] _108;
    reg [2:0] _3293;
    wire _3455;
    wire _3454;
    wire _3456;
    wire [2:0] _3458;
    wire [2:0] _3328;
    wire _3324;
    wire _3325;
    wire _3322;
    wire _3326;
    wire [2:0] _3329;
    wire _3319;
    wire _3320;
    wire _3318;
    wire _3321;
    wire [2:0] _3331;
    wire _3312;
    wire [2:0] _3317;
    wire _3311;
    wire [2:0] _3332;
    wire [2:0] _109;
    reg [2:0] _3315;
    wire _3450;
    wire _3449;
    wire _3451;
    wire [2:0] _3453;
    wire _3459;
    wire [2:0] _3460;
    wire _3473;
    wire [2:0] _3474;
    wire [2:0] _3350;
    wire _3346;
    wire _3347;
    wire _3344;
    wire _3348;
    wire [2:0] _3351;
    wire _3341;
    wire _3342;
    wire _3340;
    wire _3343;
    wire [2:0] _3353;
    wire _3334;
    wire [2:0] _3339;
    wire _3333;
    wire [2:0] _3354;
    wire [2:0] _110;
    reg [2:0] _3337;
    wire _3441;
    wire _3440;
    wire _3442;
    wire [2:0] _3444;
    wire [2:0] _3372;
    wire _3368;
    wire _3369;
    wire _3366;
    wire _3370;
    wire [2:0] _3373;
    wire _3363;
    wire _3364;
    wire _3362;
    wire _3365;
    wire [2:0] _3375;
    wire _3356;
    wire [2:0] _3361;
    wire _3355;
    wire [2:0] _3376;
    wire [2:0] _111;
    reg [2:0] _3359;
    wire _3436;
    wire _3435;
    wire _3437;
    wire [2:0] _3439;
    wire _3445;
    wire [2:0] _3446;
    wire [2:0] _3394;
    wire _3390;
    wire _3391;
    wire _3388;
    wire _3392;
    wire [2:0] _3395;
    wire _3385;
    wire _3386;
    wire _3384;
    wire _3387;
    wire [2:0] _3397;
    wire _3378;
    wire [2:0] _3383;
    wire _3377;
    wire [2:0] _3398;
    wire [2:0] _112;
    reg [2:0] _3381;
    wire _3429;
    wire _3428;
    wire _3430;
    wire [2:0] _3432;
    wire [2:0] _3416;
    wire _3412;
    wire _3413;
    wire _3410;
    wire _3414;
    wire [2:0] _3417;
    wire _3407;
    wire _3408;
    wire _3406;
    wire _3409;
    wire [2:0] _3419;
    wire _3400;
    wire [2:0] _3405;
    wire _3399;
    wire [2:0] _3420;
    wire [2:0] _113;
    reg [2:0] _3403;
    wire _3424;
    wire _3423;
    wire _3425;
    wire [2:0] _3427;
    wire _3433;
    wire [2:0] _3434;
    wire _3447;
    wire [2:0] _3448;
    wire _3475;
    wire [2:0] _3476;
    wire [2:0] _3477;
    wire [2:0] _3526;
    wire [2:0] _3421;
    wire _3527;
    wire [28:0] _3530;
    wire [31:0] _3532;
    wire [47:0] _3536;
    reg [47:0] _3539;
    wire [47:0] _114;
    reg [47:0] _3563;
    wire [2:0] _3556;
    wire [3:0] _3546;
    wire [3:0] _3544;
    wire [3:0] _3547;
    wire _2785;
    wire _3056;
    wire _3057;
    wire _3542;
    wire [3:0] _3548;
    reg [3:0] _3551;
    wire [3:0] _115;
    wire _3047;
    wire _3540;
    wire _117;
    wire _3541;
    wire [2:0] _3557;
    wire [2:0] _118;
    reg [2:0] _3554;
    reg [47:0] _3606;
    wire [4:0] _3818;
    wire _3819;
    wire _3820;
    reg [7:0] _3821;
    wire [4:0] _3812;
    wire _3813;
    wire _3814;
    reg [7:0] _3815;
    wire [4:0] _3806;
    wire _3807;
    wire _3808;
    reg [7:0] _3809;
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
    wire _3639;
    wire _3640;
    reg [7:0] _3641;
    wire [4:0] _3619;
    wire [4:0] _3620;
    wire [4:0] _3614;
    wire [4:0] _3615;
    wire [4:0] _3621;
    reg [4:0] _3624;
    wire [4:0] _121;
    wire _3633;
    wire _3634;
    reg [7:0] _3635;
    wire [4:0] _3628;
    wire [4:0] _3629;
    wire [4:0] _122;
    reg [4:0] _3618;
    reg [7:0] _3822;
    wire [31:0] _3823;
    wire [31:0] _3824;
    wire [31:0] _126;
    reg [31:0] ts_reg;
    wire [1:0] _3826;
    wire [1:0] _3533;
    wire [1:0] _3535;
    reg [1:0] _3827;
    reg _3830;
    reg [1:0] _3833;
    reg _3836;
    wire _3837;
    wire _3838;
    wire _3839;
    wire [7:0] _3990;
    wire [7:0] _3991;
    wire [7:0] _3864;
    wire [7:0] _3863;
    wire [7:0] _3865;
    wire [7:0] _3861;
    wire [7:0] _3860;
    wire [7:0] _3859;
    wire [7:0] _3858;
    reg [7:0] _3862;
    wire [7:0] _3866;
    wire [7:0] _3867;
    wire [7:0] _3856;
    wire [7:0] _3857;
    wire [7:0] _3868;
    wire [7:0] _3908;
    wire [7:0] _3909;
    wire [7:0] _3911;
    wire [7:0] _3913;
    wire [7:0] _136;
    reg [7:0] f_poe;
    wire [7:0] _3992;
    wire [7:0] _139;
    wire [7:0] _6379;
    wire _3987;
    wire _3986;
    wire _3984;
    wire _3985;
    wire _3983;
    wire _3982;
    wire _3981;
    wire [2:0] _3980;
    reg _3988;
    wire _3978;
    wire _3977;
    wire _3975;
    wire _3976;
    wire _3974;
    wire _3973;
    wire _3972;
    wire [2:0] _3971;
    reg _3979;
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
    wire [3:0] _6370;
    wire [7:0] _6372;
    wire [5:0] _6366;
    wire [7:0] _6368;
    wire [6:0] _6362;
    wire [7:0] _6364;
    wire _6361;
    wire [7:0] _6365;
    wire _6360;
    wire [7:0] _6369;
    wire _6359;
    wire [7:0] _6373;
    wire [7:0] _6374;
    wire [3:0] _3903;
    wire [7:0] _3905;
    wire [5:0] _3899;
    wire [7:0] _3901;
    wire [6:0] _3895;
    wire [7:0] _3897;
    wire [7:0] _3892;
    wire [7:0] _3891;
    reg [7:0] _3894;
    wire _3884;
    wire [7:0] _3898;
    wire _3883;
    wire [7:0] _3902;
    wire _3882;
    wire [7:0] _3906;
    wire _3869;
    wire f_a_tx_en;
    wire [7:0] _3907;
    wire [7:0] _6357;
    wire [7:0] _6352;
    wire [7:0] _6351;
    wire [7:0] _6353;
    wire [7:0] _6349;
    wire [7:0] _6348;
    wire [7:0] _6347;
    wire [7:0] _6346;
    reg [7:0] _6350;
    wire [7:0] _6354;
    wire [7:0] _6355;
    wire [7:0] _3853;
    wire [7:0] _3852;
    wire [7:0] _3854;
    wire [7:0] _3850;
    wire [7:0] _3849;
    wire [7:0] _3848;
    wire [7:0] _3847;
    reg [7:0] _3851;
    wire [7:0] f_a_mask;
    wire [7:0] _6344;
    wire [7:0] _6345;
    wire [7:0] _6356;
    wire [7:0] _6358;
    wire [7:0] _6375;
    wire _3841;
    wire f_drive;
    wire _3843;
    wire [7:0] _6376;
    wire [6:0] _2895;
    wire _2896;
    wire [6:0] _2893;
    wire _2894;
    wire _2897;
    wire [31:0] _141;
    wire [31:0] _6337;
    wire [31:0] _4104;
    wire [30:0] _4102;
    wire [31:0] _4103;
    wire [31:0] _4105;
    wire [30:0] _4099;
    wire [31:0] _4100;
    wire [30:0] _4092;
    wire [31:0] _4093;
    wire [31:0] _4095;
    wire [30:0] _4089;
    wire [31:0] _4090;
    wire [30:0] _4082;
    wire [31:0] _4083;
    wire [31:0] _4085;
    wire [30:0] _4079;
    wire [31:0] _4080;
    wire [30:0] _4072;
    wire [31:0] _4073;
    wire [31:0] _4075;
    wire [30:0] _4069;
    wire [31:0] _4070;
    wire [30:0] _4062;
    wire [31:0] _4063;
    wire [31:0] _4065;
    wire [30:0] _4059;
    wire [31:0] _4060;
    wire [30:0] _4052;
    wire [31:0] _4053;
    wire [31:0] _4055;
    wire [30:0] _4049;
    wire [31:0] _4050;
    wire [30:0] _4042;
    wire [31:0] _4043;
    wire [31:0] _4045;
    wire [30:0] _4039;
    wire [31:0] _4040;
    wire [30:0] _4032;
    wire [31:0] _4033;
    wire [31:0] _4035;
    wire [30:0] _4029;
    wire [31:0] _4030;
    wire [7:0] _4023;
    wire [7:0] _4022;
    wire [7:0] _4021;
    wire [7:0] _4020;
    wire [7:0] _4019;
    wire [7:0] _4018;
    wire [7:0] _4017;
    wire [7:0] _4016;
    wire [7:0] _4015;
    wire [7:0] _4014;
    wire [7:0] _4013;
    wire [7:0] _4012;
    wire [7:0] _4011;
    wire [7:0] _4010;
    wire [7:0] _4009;
    wire [7:0] _4008;
    wire [3:0] _4005;
    wire [3:0] _4007;
    reg [7:0] _4024;
    wire [23:0] _4004;
    wire [31:0] _4025;
    wire _4002;
    wire _4003;
    wire [31:0] _4107;
    wire [31:0] _4000;
    wire [31:0] _4108;
    wire [31:0] _142;
    reg [31:0] _3998;
    wire [31:0] _4026;
    wire _4027;
    wire [31:0] _4036;
    wire _4037;
    wire [31:0] _4046;
    wire _4047;
    wire [31:0] _4056;
    wire _4057;
    wire [31:0] _4066;
    wire _4067;
    wire [31:0] _4076;
    wire _4077;
    wire [31:0] _4086;
    wire _4087;
    wire [31:0] _4096;
    wire _4097;
    wire [31:0] _4106;
    wire [31:0] _6338;
    wire f_sw_match;
    wire _6340;
    wire _6342;
    wire _6331;
    wire _6332;
    wire _6334;
    wire _6336;
    wire [12:0] _4111;
    wire [12:0] _4112;
    wire [12:0] _4110;
    wire [12:0] _4113;
    wire [12:0] _143;
    reg [12:0] f_sw_cnt;
    wire f_sw_last;
    wire _6327;
    wire _145;
    wire _6321;
    wire _6322;
    wire _6323;
    wire _6324;
    wire _6329;
    wire _3994;
    wire [1:0] _6313;
    wire [1:0] _6309;
    wire [1:0] _3023;
    wire _6300;
    wire [1:0] _6302;
    wire _6299;
    wire [1:0] _6304;
    wire _6298;
    wire [1:0] _6306;
    wire [1:0] _6307;
    wire [7:0] _1553;
    wire _1555;
    wire _1546;
    wire [15:0] _1541;
    wire _1542;
    wire _1543;
    wire _1540;
    wire _1544;
    wire _1547;
    wire [3:0] _1537;
    wire _1539;
    wire _1548;
    wire _1535;
    wire _1531;
    wire _1532;
    wire _1529;
    wire _1533;
    wire _1536;
    wire _1527;
    wire [15:0] _1522;
    wire _1523;
    wire _1520;
    wire _1524;
    wire _1518;
    wire _1525;
    wire _1528;
    wire [1:0] _1517;
    reg _1549;
    wire _1516;
    wire _1550;
    wire [15:0] _1501;
    wire _1503;
    wire [16:0] _1496;
    wire [15:0] _1491;
    wire [15:0] _1489;
    wire [15:0] _1488;
    wire _1486;
    wire _1487;
    wire [15:0] _1490;
    wire [15:0] _1492;
    wire [16:0] _1493;
    wire [16:0] _1494;
    reg [16:0] _1497;
    wire _1498;
    wire _1499;
    wire [15:0] _1481;
    wire _1483;
    wire [13:0] _1473;
    wire [16:0] _1474;
    wire [15:0] _1470;
    wire [15:0] _1468;
    wire [15:0] _1467;
    wire _1465;
    wire _1466;
    wire [15:0] _1469;
    wire [15:0] _1471;
    wire [16:0] _1472;
    wire [16:0] _1475;
    reg [16:0] _1478;
    wire [16:0] _1463;
    wire _1479;
    wire _1480;
    wire _1484;
    wire _1500;
    wire [1:0] _1405;
    reg [15:0] _1460;
    wire _1462;
    wire _1504;
    wire [7:0] _1454;
    wire _1456;
    wire _1457;
    wire _1453;
    wire _1458;
    wire [7:0] _1447;
    wire [7:0] _1445;
    wire [7:0] _1446;
    wire [7:0] _1448;
    wire _1450;
    wire _1451;
    wire _1459;
    wire _1505;
    wire _1515;
    wire _1551;
    wire _1552;
    wire _1556;
    wire f_fire3;
    wire [7:0] _971;
    wire _973;
    wire _959;
    wire _955;
    wire _956;
    wire _953;
    wire _957;
    wire _960;
    wire [3:0] _950;
    wire _952;
    wire _961;
    wire _945;
    wire _941;
    wire _942;
    wire _939;
    wire _943;
    wire _946;
    wire _937;
    wire [15:0] _932;
    wire _933;
    wire _927;
    wire _934;
    wire _925;
    wire _935;
    wire _938;
    wire [1:0] _924;
    reg _962;
    wire _923;
    wire _963;
    wire [15:0] _830;
    wire _832;
    wire [15:0] _820;
    wire [15:0] _818;
    wire [15:0] _817;
    wire _815;
    wire _816;
    wire [15:0] _819;
    wire [15:0] _821;
    wire [16:0] _822;
    wire [16:0] _823;
    reg [16:0] _826;
    wire _827;
    wire _828;
    wire [15:0] _810;
    wire _812;
    wire [16:0] _803;
    wire [15:0] _555;
    wire [15:0] _550;
    wire [15:0] _549;
    wire _547;
    wire _548;
    wire [15:0] _551;
    wire [15:0] _556;
    wire [16:0] _557;
    wire [16:0] _804;
    reg [16:0] _807;
    wire [16:0] _537;
    wire _808;
    wire _809;
    wire _813;
    wire _829;
    wire [1:0] _523;
    reg [15:0] _533;
    wire _535;
    wire _833;
    wire [7:0] _517;
    wire _519;
    wire _520;
    wire _503;
    wire _521;
    wire [7:0] _496;
    wire [7:0] _494;
    wire [7:0] _495;
    wire [7:0] _497;
    wire _499;
    wire [127:0] _474;
    wire _6288;
    wire [127:0] _6289;
    wire [2:0] _6280;
    wire [2:0] _6282;
    wire [2:0] _6276;
    wire _6271;
    wire [2:0] _6273;
    wire [7:0] _3014;
    wire _3016;
    wire _3017;
    wire _3012;
    wire _3013;
    wire f_unexp_now;
    wire _4117;
    wire _4118;
    wire _4120;
    wire _4121;
    wire _4116;
    wire _4114;
    wire _4122;
    wire _146;
    reg _3009;
    wire _3010;
    wire [15:0] _6265;
    wire [15:0] _6261;
    wire [15:0] _6262;
    wire _6258;
    wire _6259;
    wire _6260;
    wire [15:0] _6263;
    wire _6255;
    wire _2725;
    wire _2726;
    wire _2723;
    wire _2727;
    wire _1948;
    wire [5:0] _1946;
    wire [5:0] _4171;
    wire [5:0] _147;
    reg [5:0] f_pf_loc;
    wire [5:0] _4163;
    wire [5:0] _4162;
    wire [5:0] _4164;
    wire _4160;
    wire _4159;
    wire _4161;
    wire [5:0] _4165;
    wire [5:0] _4156;
    wire [5:0] _4155;
    wire [5:0] _4157;
    wire _4153;
    wire _4152;
    wire _4154;
    wire [5:0] _4158;
    wire _1509;
    wire _1508;
    wire _1510;
    wire _1511;
    wire _1512;
    wire [3:0] _1506;
    reg _1513;
    wire _1514;
    wire _4150;
    wire _4148;
    wire _4146;
    wire _838;
    wire _837;
    wire _839;
    wire _843;
    wire _844;
    wire [3:0] _835;
    reg _915;
    wire _916;
    wire _4145;
    wire _4147;
    wire _4149;
    wire _4151;
    wire [5:0] _4166;
    wire _4167;
    wire _4168;
    wire _4144;
    wire _4169;
    wire _4139;
    wire _4140;
    wire _4141;
    wire _4134;
    wire _4135;
    wire _4136;
    wire _4129;
    wire _4130;
    wire _4131;
    wire [5:0] _149;
    wire [5:0] _4138;
    wire [5:0] _4133;
    wire [5:0] _4128;
    wire [7:0] _1335;
    wire _1337;
    wire _1328;
    wire _1324;
    wire _1325;
    wire _1322;
    wire _1326;
    wire _1329;
    wire [3:0] _1319;
    wire _1321;
    wire _1330;
    wire _1317;
    wire _1313;
    wire _1314;
    wire _1311;
    wire _1315;
    wire _1318;
    wire _1309;
    wire [15:0] _1304;
    wire _1305;
    wire _1299;
    wire _1306;
    wire _1297;
    wire _1307;
    wire _1310;
    wire [1:0] _1296;
    reg _1331;
    wire _1295;
    wire _1332;
    wire _1288;
    wire _1287;
    wire _1289;
    wire _1290;
    wire _1291;
    wire [3:0] _1285;
    reg _1292;
    wire _1293;
    wire [15:0] _1280;
    wire _1282;
    wire [15:0] _1270;
    wire [15:0] _1268;
    wire [15:0] _1267;
    wire _1265;
    wire _1266;
    wire [15:0] _1269;
    wire [15:0] _1271;
    wire [16:0] _1272;
    wire [16:0] _1273;
    reg [16:0] _1276;
    wire _1277;
    wire _1278;
    wire [15:0] _1260;
    wire _1262;
    wire [16:0] _1253;
    wire [15:0] _1203;
    wire [15:0] _1198;
    wire [15:0] _1197;
    wire _1195;
    wire _1196;
    wire [15:0] _1199;
    wire [15:0] _1204;
    wire [16:0] _1205;
    wire [16:0] _1254;
    reg [16:0] _1257;
    wire [16:0] _1193;
    wire _1258;
    wire _1259;
    wire _1263;
    wire _1279;
    wire [1:0] _1189;
    reg [15:0] _1190;
    wire _1192;
    wire _1283;
    wire [7:0] _1183;
    wire _1185;
    wire _1186;
    wire _1182;
    wire _1187;
    wire [7:0] _1176;
    wire [7:0] _1174;
    wire [7:0] _1175;
    wire [7:0] _1177;
    wire _1179;
    wire _1180;
    wire _1188;
    wire _1284;
    wire _1294;
    wire _1333;
    wire _1334;
    wire _1338;
    wire f_fire2;
    wire [1:0] _1342;
    wire _1005;
    wire f_valid3;
    wire [7:0] _995;
    wire f_valid2;
    wire [7:0] _989;
    wire [7:0] _983;
    wire [7:0] _977;
    wire [7:0] _978;
    wire [7:0] _984;
    wire [7:0] _990;
    wire [7:0] f_relevant;
    wire [7:0] _997;
    wire _999;
    wire _1000;
    wire f_amb_now;
    wire _1002;
    wire _1006;
    wire [7:0] _969;
    wire [7:0] _4176;
    wire [7:0] _4177;
    wire _4173;
    wire [7:0] _4175;
    wire _4172;
    wire [7:0] _4178;
    wire [7:0] _4180;
    wire [7:0] _150;
    reg [7:0] _968;
    wire [7:0] f_multi_eff;
    wire [7:0] _1169;
    wire _1171;
    wire _1162;
    wire _1158;
    wire _1159;
    wire _1156;
    wire _1160;
    wire _1163;
    wire [15:0] _947;
    wire _4185;
    wire _4184;
    wire _4186;
    wire _4183;
    wire _4187;
    wire _4182;
    wire _4188;
    wire [14:0] _4181;
    wire [15:0] _4189;
    wire [15:0] _151;
    reg [15:0] _949;
    wire [3:0] _1153;
    wire _1155;
    wire _1164;
    wire _1151;
    wire _1147;
    wire _1148;
    wire _1145;
    wire _1149;
    wire _1152;
    wire _1143;
    wire [15:0] _1138;
    wire _1139;
    wire _1133;
    wire _1140;
    wire _1131;
    wire _1141;
    wire _1144;
    wire [1:0] _1130;
    reg _1165;
    wire [1:0] _153;
    wire [1:0] _4190;
    wire [1:0] _154;
    reg [1:0] _920;
    wire _922;
    wire _1129;
    wire _1166;
    wire _4194;
    wire _4192;
    wire _4195;
    wire _4197;
    wire _4199;
    wire _155;
    reg _914;
    wire [7:0] _4697;
    wire _4698;
    wire [7:0] _4663;
    wire [7:0] _4664;
    wire [15:0] _4665;
    wire [15:0] _4659;
    wire [14:0] _4657;
    wire [15:0] _4658;
    wire [15:0] _4660;
    wire [14:0] _4654;
    wire [15:0] _4655;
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
    wire [15:0] _4580;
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
    wire _4652;
    wire [15:0] _4661;
    wire [7:0] _4575;
    wire [6:0] _4572;
    wire [7:0] _4574;
    wire [7:0] _4576;
    wire [6:0] _4569;
    wire [7:0] _4571;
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
    reg [7:0] _4495;
    wire _4221;
    wire [7:0] _4496;
    wire [7:0] _4220;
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
    wire _4568;
    wire [7:0] _4577;
    wire [15:0] _4578;
    wire _4214;
    wire [15:0] _4217;
    wire _4669;
    wire [15:0] _4671;
    wire [15:0] _4667;
    wire [15:0] _4672;
    wire [15:0] _156;
    reg [15:0] _2489;
    wire _4688;
    wire _4684;
    wire _4682;
    wire _4683;
    wire _4685;
    wire _4680;
    wire _4686;
    wire _4690;
    wire _4692;
    wire _157;
    reg _4212;
    wire [15:0] _4218;
    reg [15:0] _4666;
    wire _4696;
    wire _4694;
    wire _4699;
    wire _4205;
    reg _4208;
    wire _4204;
    wire _4209;
    wire _4700;
    wire [1:0] _4200;
    wire _4202;
    wire _4203;
    wire _4702;
    wire _158;
    reg _910;
    wire [15:0] _4709;
    wire [15:0] _4710;
    wire _4712;
    wire _4703;
    wire _4713;
    wire _4715;
    wire _4716;
    wire _4717;
    wire _4718;
    wire _4720;
    wire _4722;
    wire _159;
    reg _907;
    wire [2:0] _161;
    wire [1:0] _901;
    wire _903;
    wire _904;
    wire _911;
    wire [15:0] _163;
    wire [15:0] _165;
    wire [15:0] _4760;
    wire [15:0] _4761;
    wire [15:0] _4762;
    wire _4764;
    wire _4735;
    wire _4736;
    wire _4738;
    wire _4739;
    wire _4740;
    wire _4741;
    wire _4743;
    wire _166;
    reg g_crc_bad;
    wire _4737;
    wire _4754;
    wire [5:0] _4752;
    wire _4753;
    wire _4755;
    wire _4756;
    wire _4757;
    wire _4758;
    wire _4759;
    wire _4747;
    wire _4745;
    wire _4744;
    wire _4746;
    wire _4748;
    wire _167;
    reg g_resid_chk;
    wire _4765;
    wire _4767;
    wire _4769;
    wire _168;
    reg _900;
    wire _4773;
    wire _4771;
    wire _4774;
    wire _4776;
    wire _4778;
    wire _169;
    reg _892;
    wire [15:0] _4785;
    wire [15:0] _4786;
    wire _4788;
    wire _4779;
    wire _4789;
    wire _4791;
    wire _4792;
    wire _4793;
    wire _4794;
    wire _4796;
    wire _4798;
    wire _170;
    reg _889;
    wire [15:0] _172;
    wire [15:0] _174;
    wire [15:0] _4836;
    wire [15:0] _4837;
    wire [15:0] _4838;
    wire _4840;
    wire _4811;
    wire _4812;
    wire _4814;
    wire _4815;
    wire _4816;
    wire _4817;
    wire _4819;
    wire _175;
    reg g_crc_bad_0;
    wire _4813;
    wire _4830;
    wire _4829;
    wire _4831;
    wire _4832;
    wire _4833;
    wire _4834;
    wire _4835;
    wire _4823;
    wire _4821;
    wire _4820;
    wire _4822;
    wire _4824;
    wire _176;
    reg g_resid_chk_0;
    wire _4841;
    wire _4843;
    wire _4845;
    wire _177;
    reg _886;
    wire [6:0] _179;
    wire [6:0] _877;
    wire _878;
    wire _875;
    wire _873;
    wire _871;
    wire _869;
    wire _867;
    wire _865;
    wire _863;
    wire _862;
    wire _864;
    wire _866;
    wire _868;
    wire _870;
    wire _872;
    wire _874;
    wire f_flag6;
    wire [5:0] _860;
    wire [5:0] _4883;
    wire [5:0] _4881;
    wire [5:0] _4884;
    wire [5:0] _4877;
    wire [5:0] _4878;
    wire _4873;
    wire _4867;
    wire _4868;
    wire _4856;
    wire _4855;
    wire _4857;
    wire _4850;
    wire _4851;
    wire _4858;
    wire _4847;
    wire _4846;
    wire _4848;
    wire _4849;
    wire _4860;
    wire _180;
    reg _4854;
    wire _4869;
    wire _4866;
    wire _4870;
    wire _4863;
    wire _4864;
    wire _4675;
    wire _4673;
    wire _4674;
    wire _4676;
    reg _4679;
    wire _4861;
    wire _4862;
    wire _4865;
    wire _4871;
    wire _181;
    wire _4874;
    wire _4872;
    wire _4875;
    wire [5:0] _4886;
    reg [5:0] _4889;
    wire [5:0] f_rx_rc;
    wire _3608;
    wire _3625;
    wire _184;
    wire _3626;
    wire _3611;
    wire _3609;
    wire _4896;
    wire _4892;
    wire _4890;
    wire _4891;
    wire _4893;
    wire _4897;
    wire f_rx_push;
    wire _3610;
    wire _3612;
    wire _4879;
    wire [5:0] _4885;
    wire [5:0] _4898;
    reg [5:0] _4901;
    wire [5:0] f_rx_used;
    wire _861;
    wire _857;
    wire [6:0] _4921;
    wire [7:0] _4922;
    wire [3:0] _4917;
    wire [7:0] _4918;
    wire [5:0] _4914;
    wire [7:0] _4915;
    wire [6:0] _4911;
    wire [7:0] _4912;
    wire [1:0] _3888;
    wire _3886;
    wire [1:0] _3889;
    reg [7:0] _4920;
    wire [7:0] _4923;
    wire _4909;
    wire _4908;
    wire _4907;
    wire _4906;
    wire _4905;
    wire _4904;
    wire _4903;
    wire _4902;
    wire [7:0] _4910;
    wire [7:0] _4492;
    reg [7:0] _4924;
    wire [7:0] _4925;
    wire [7:0] _187;
    reg [7:0] f_tx_sr;
    wire _853;
    wire [7:0] _189;
    wire [7:0] _4938;
    wire [7:0] _191;
    wire _193;
    wire [7:0] _4939;
    wire [7:0] _4936;
    wire [1:0] _4932;
    wire [1:0] _4931;
    wire [1:0] _4933;
    wire [1:0] _4929;
    wire [1:0] _4928;
    wire [1:0] _4927;
    wire [1:0] _4926;
    reg [1:0] _4930;
    wire [1:0] _4934;
    reg [7:0] _4940;
    wire [7:0] _4941;
    wire [7:0] _194;
    reg [7:0] _847;
    wire _849;
    wire f_tx_head_mark;
    wire _4948;
    wire _4950;
    wire _4945;
    wire _4943;
    wire _4946;
    wire _4947;
    wire _4951;
    wire _195;
    reg f_tx_last;
    wire _1122;
    wire _1121;
    wire _1123;
    wire _1124;
    wire _1125;
    wire [3:0] _1119;
    reg _1126;
    wire _1127;
    wire [15:0] _1114;
    wire _1116;
    wire [15:0] _1104;
    wire [15:0] _1102;
    wire [15:0] _1101;
    wire _1099;
    wire _1100;
    wire [15:0] _1103;
    wire [15:0] _1105;
    wire [16:0] _1106;
    wire [16:0] _1107;
    reg [16:0] _1110;
    wire _1111;
    wire _1112;
    wire [15:0] _1094;
    wire _1096;
    wire [16:0] _1087;
    wire [15:0] _1037;
    wire [15:0] _1032;
    wire [15:0] _1031;
    wire _1029;
    wire _1030;
    wire [15:0] _1033;
    wire [15:0] _1038;
    wire [16:0] _1039;
    wire [16:0] _1088;
    reg [16:0] _1091;
    wire [16:0] _1027;
    wire _1092;
    wire _1093;
    wire _1097;
    wire _1113;
    wire [15:0] _4974;
    wire [15:0] _4968;
    wire _4964;
    wire _4965;
    wire _4966;
    wire [15:0] _4969;
    wire _4961;
    wire _4962;
    wire [15:0] _4975;
    wire [15:0] _4977;
    wire [15:0] _196;
    reg [15:0] _532;
    wire _1391;
    wire [2:0] _1393;
    wire _1388;
    wire [2:0] _1390;
    wire _1394;
    wire [2:0] _1395;
    wire _1383;
    wire [2:0] _1385;
    wire _1380;
    wire [2:0] _1382;
    wire _1386;
    wire [2:0] _1387;
    wire _1396;
    wire [2:0] _1397;
    wire _1373;
    wire [2:0] _1375;
    wire _1370;
    wire [2:0] _1372;
    wire _1376;
    wire [2:0] _1377;
    wire _1365;
    wire [2:0] _1367;
    wire [1:0] _4978;
    wire _4980;
    wire _4981;
    wire [127:0] _4982;
    wire [127:0] _197;
    reg [127:0] f_shadow3;
    wire [127:0] _1359;
    wire [7:0] _1360;
    wire [7:0] _1351;
    wire [7:0] _1350;
    wire _1348;
    wire _1349;
    wire [7:0] _1352;
    wire [7:0] _1361;
    wire _1362;
    wire [2:0] _1364;
    wire _1368;
    wire [2:0] _1369;
    wire _1378;
    wire [2:0] _1379;
    wire _1398;
    wire [2:0] _1399;
    reg [2:0] f_adjage3;
    wire _1244;
    wire [2:0] _1246;
    wire _1241;
    wire [2:0] _1243;
    wire _1247;
    wire [2:0] _1248;
    wire _1236;
    wire [2:0] _1238;
    wire _1233;
    wire [2:0] _1235;
    wire _1239;
    wire [2:0] _1240;
    wire _1249;
    wire [2:0] _1250;
    wire _1226;
    wire [2:0] _1228;
    wire _1223;
    wire [2:0] _1225;
    wire _1229;
    wire [2:0] _1230;
    wire _1218;
    wire [2:0] _1220;
    wire [7:0] _1213;
    wire [7:0] _1211;
    wire [1:0] _4983;
    wire _4985;
    wire _4986;
    wire [127:0] _4987;
    wire [127:0] _198;
    reg [127:0] f_shadow2;
    wire _4990;
    wire [127:0] _4991;
    wire [127:0] _4992;
    wire _4988;
    wire [127:0] _4993;
    wire [127:0] _199;
    reg [127:0] _478;
    wire [7:0] _1210;
    wire _1208;
    wire _1209;
    wire [7:0] _1212;
    wire [7:0] _1214;
    wire _1215;
    wire [2:0] _1217;
    wire _1221;
    wire [2:0] _1222;
    wire _1231;
    wire [2:0] _1232;
    wire _1251;
    wire [2:0] _1252;
    reg [2:0] f_adjage2;
    wire _1078;
    wire [2:0] _1080;
    wire _1075;
    wire [2:0] _1077;
    wire _1081;
    wire [2:0] _1082;
    wire _1070;
    wire [2:0] _1072;
    wire _1067;
    wire [2:0] _1069;
    wire _1073;
    wire [2:0] _1074;
    wire _1083;
    wire [2:0] _1084;
    wire _1060;
    wire [2:0] _1062;
    wire _1057;
    wire [2:0] _1059;
    wire _1063;
    wire [2:0] _1064;
    wire _1052;
    wire [2:0] _1054;
    wire [7:0] _1047;
    wire [7:0] _1045;
    wire [1:0] _4994;
    wire _4996;
    wire _4997;
    wire [127:0] _4998;
    wire [127:0] _200;
    reg [127:0] f_shadow1;
    wire _5001;
    wire [127:0] _5002;
    wire [127:0] _5003;
    wire _4999;
    wire [127:0] _5004;
    wire [127:0] _201;
    reg [127:0] _481;
    wire [7:0] _1044;
    wire _1042;
    wire _1043;
    wire [7:0] _1046;
    wire [7:0] _1048;
    wire _1049;
    wire [2:0] _1051;
    wire _1055;
    wire [2:0] _1056;
    wire _1065;
    wire [2:0] _1066;
    wire _1085;
    wire [2:0] _1086;
    reg [2:0] f_adjage1;
    wire [2:0] _793;
    wire [2:0] _790;
    wire _5006;
    wire [2:0] _5008;
    wire _5005;
    wire [2:0] _5009;
    wire [2:0] _202;
    reg [2:0] f_tage0;
    wire _785;
    wire _786;
    wire _780;
    wire _787;
    wire _788;
    wire [2:0] _791;
    wire _777;
    wire _778;
    wire _776;
    wire _779;
    wire [2:0] _794;
    wire _773;
    wire _774;
    wire [2:0] _795;
    wire _771;
    wire [2:0] _796;
    wire [2:0] _767;
    wire [2:0] _764;
    wire _5011;
    wire [2:0] _5013;
    wire _5010;
    wire [2:0] _5014;
    wire [2:0] _203;
    reg [2:0] f_tage1;
    wire _759;
    wire _760;
    wire _754;
    wire _761;
    wire _762;
    wire [2:0] _765;
    wire _751;
    wire _752;
    wire _750;
    wire _753;
    wire [2:0] _768;
    wire _747;
    wire _748;
    wire [2:0] _769;
    wire _745;
    wire [2:0] _770;
    wire _797;
    wire [2:0] _798;
    wire [2:0] _739;
    wire [2:0] _736;
    wire _5016;
    wire [2:0] _5018;
    wire _5015;
    wire [2:0] _5019;
    wire [2:0] _204;
    reg [2:0] f_tage2;
    wire _731;
    wire _732;
    wire _726;
    wire _733;
    wire _734;
    wire [2:0] _737;
    wire _723;
    wire _724;
    wire _722;
    wire _725;
    wire [2:0] _740;
    wire _719;
    wire _720;
    wire [2:0] _741;
    wire _717;
    wire [2:0] _742;
    wire [2:0] _713;
    wire [2:0] _710;
    wire _5021;
    wire [2:0] _5023;
    wire _5020;
    wire [2:0] _5024;
    wire [2:0] _205;
    reg [2:0] f_tage3;
    wire _705;
    wire _706;
    wire _700;
    wire _707;
    wire _708;
    wire [2:0] _711;
    wire _697;
    wire _698;
    wire _696;
    wire _699;
    wire [2:0] _714;
    wire _693;
    wire _694;
    wire [2:0] _715;
    wire _691;
    wire [2:0] _716;
    wire _743;
    wire [2:0] _744;
    wire _799;
    wire [2:0] _800;
    wire [2:0] _683;
    wire [2:0] _680;
    wire _5026;
    wire [2:0] _5028;
    wire _5025;
    wire [2:0] _5029;
    wire [2:0] _206;
    reg [2:0] f_tage4;
    wire _675;
    wire _676;
    wire _670;
    wire _677;
    wire _678;
    wire [2:0] _681;
    wire _667;
    wire _668;
    wire _666;
    wire _669;
    wire [2:0] _684;
    wire _663;
    wire _664;
    wire [2:0] _685;
    wire _661;
    wire [2:0] _686;
    wire [2:0] _657;
    wire [2:0] _654;
    wire _5031;
    wire [2:0] _5033;
    wire _5030;
    wire [2:0] _5034;
    wire [2:0] _207;
    reg [2:0] f_tage5;
    wire _649;
    wire _650;
    wire _644;
    wire _651;
    wire _652;
    wire [2:0] _655;
    wire _641;
    wire _642;
    wire _640;
    wire _643;
    wire [2:0] _658;
    wire _637;
    wire _638;
    wire [2:0] _659;
    wire _635;
    wire [2:0] _660;
    wire _687;
    wire [2:0] _688;
    wire [2:0] _629;
    wire [2:0] _626;
    wire _5036;
    wire [2:0] _5038;
    wire _5035;
    wire [2:0] _5039;
    wire [2:0] _208;
    reg [2:0] f_tage6;
    wire _621;
    wire _622;
    wire _616;
    wire _623;
    wire _624;
    wire [2:0] _627;
    wire _613;
    wire _614;
    wire _612;
    wire _615;
    wire [2:0] _630;
    wire _609;
    wire _610;
    wire [2:0] _631;
    wire _607;
    wire [2:0] _632;
    wire [2:0] _603;
    wire [2:0] _600;
    wire _5041;
    wire [2:0] _5043;
    wire _5040;
    wire [2:0] _5044;
    wire [2:0] _209;
    reg [2:0] f_tage7;
    wire _581;
    wire _582;
    wire _576;
    wire _583;
    wire _598;
    wire [2:0] _601;
    wire _573;
    wire _574;
    wire _572;
    wire _575;
    wire [2:0] _604;
    wire _569;
    wire _570;
    wire [2:0] _605;
    wire [7:0] _565;
    wire [7:0] _563;
    wire [63:0] _5051;
    wire [63:0] _5050;
    wire [63:0] _5052;
    wire [63:0] _5049;
    wire [127:0] _5053;
    wire _5047;
    wire [127:0] _5048;
    wire [127:0] _5054;
    wire _5045;
    wire [127:0] _5055;
    wire [127:0] _210;
    reg [127:0] _484;
    wire [7:0] _562;
    wire _560;
    wire _561;
    wire [7:0] _564;
    wire [7:0] _566;
    wire _567;
    wire [2:0] _606;
    wire _633;
    wire [2:0] _634;
    wire _689;
    wire [2:0] _690;
    wire _801;
    wire [2:0] _802;
    reg [2:0] f_adjage0;
    reg [2:0] _4971;
    wire [2:0] _4973;
    wire [15:0] _6209;
    wire [15:0] _6206;
    wire _6202;
    wire _6203;
    wire [8:0] _595;
    wire _596;
    wire [5:0] _593;
    wire [5:0] _592;
    wire _594;
    wire [8:0] _587;
    wire [8:0] _5056;
    wire [8:0] _5057;
    wire [8:0] _5059;
    wire [8:0] _211;
    reg [8:0] _588;
    wire [2:0] _589;
    wire _591;
    wire [1:0] _585;
    reg f_tick;
    wire _6204;
    wire [15:0] _6207;
    wire [2:0] _5065;
    wire [2:0] _5066;
    wire [2:0] _5068;
    wire [2:0] _5069;
    wire [2:0] _212;
    reg [2:0] f_pf_got;
    wire [1:0] _6194;
    wire _6196;
    wire _6183;
    wire _2459;
    wire _2460;
    wire _2454;
    wire _2451;
    wire _2452;
    wire _2448;
    wire _2449;
    wire _6179;
    wire _6177;
    wire _2402;
    wire _2397;
    wire _6159;
    wire _6160;
    wire _6161;
    wire [1:0] _6164;
    wire _6152;
    wire _6153;
    wire _6154;
    wire _6155;
    wire [1:0] _6157;
    wire [2:0] _6138;
    wire [2:0] _6135;
    wire _6131;
    wire _6129;
    wire _6130;
    wire _6132;
    wire [2:0] _6136;
    wire _6127;
    wire [2:0] _6139;
    wire _6140;
    wire [2:0] _6121;
    wire _6117;
    wire _6115;
    wire _6116;
    wire _6118;
    wire [2:0] _6122;
    wire _6113;
    wire [2:0] _6124;
    wire _6125;
    wire _6141;
    wire _6142;
    wire _6143;
    wire _6109;
    wire _6107;
    wire _6110;
    wire [15:0] _6102;
    wire _6103;
    wire _6100;
    wire _6104;
    wire _6098;
    wire _6099;
    wire _6105;
    wire _6111;
    wire _6144;
    wire [1:0] _6146;
    wire [1:0] _6148;
    wire [1:0] _6094;
    wire _6088;
    wire [1:0] _6090;
    wire [1:0] _6092;
    wire [1:0] _6095;
    wire _5100;
    wire _5101;
    wire _213;
    reg _5072;
    wire _5113;
    wire _5111;
    wire _5112;
    reg _5114;
    wire _5115;
    wire _5116;
    wire _5108;
    wire _5105;
    wire _5102;
    wire _5103;
    wire _5106;
    wire _5107;
    wire _5109;
    wire _5117;
    wire _5119;
    wire _5121;
    wire _5123;
    wire _5125;
    wire _214;
    reg f_lane0_out;
    wire _2535;
    wire _2536;
    wire _2529;
    wire _2530;
    wire _2526;
    wire _216;
    wire _2523;
    wire _2524;
    wire _2525;
    wire _2527;
    wire _2531;
    wire _2532;
    wire _2537;
    wire [1:0] _6097;
    wire _2148;
    wire _2145;
    wire [13:0] _2136;
    wire [15:0] _2137;
    wire [14:0] _2133;
    wire [15:0] _2134;
    wire [15:0] _2138;
    wire [14:0] _2130;
    wire [15:0] _2131;
    wire _2128;
    wire [15:0] _2139;
    reg [15:0] _2142;
    wire _2143;
    wire _2127;
    wire _2144;
    wire _2119;
    wire [17:0] _2096;
    wire [18:0] _2092;
    wire [18:0] _2090;
    reg [18:0] _2093;
    wire _2094;
    wire _2095;
    wire [18:0] _2097;
    wire [17:0] _2088;
    wire _2086;
    wire _2087;
    wire [18:0] _2089;
    wire _2098;
    wire [17:0] _2083;
    wire _2078;
    wire _2077;
    wire _2079;
    wire [16:0] _2073;
    wire _2066;
    wire [1:0] _2067;
    wire [3:0] _2068;
    wire [7:0] _2069;
    wire [15:0] _2070;
    wire [16:0] _2071;
    wire [16:0] _2064;
    wire [16:0] _2072;
    wire _2057;
    wire _6084;
    wire _6081;
    wire _6082;
    wire _6083;
    wire _2122;
    wire _2123;
    wire [15:0] _2063;
    wire [15:0] _6067;
    wire [15:0] _6068;
    wire [15:0] _6069;
    wire [15:0] _6071;
    wire [15:0] _6073;
    wire _5157;
    wire [16:0] _5149;
    reg [16:0] _5152;
    wire [16:0] _5144;
    wire [16:0] _5143;
    wire [16:0] _5145;
    reg [16:0] _5148;
    wire [7:0] _218;
    wire [8:0] _5161;
    wire [7:0] _5163;
    wire [7:0] _5164;
    wire [7:0] _5165;
    wire [7:0] _5167;
    wire [7:0] _219;
    reg [7:0] _5134;
    wire [8:0] _5160;
    wire [8:0] _5162;
    wire _5168;
    wire _5169;
    wire _5170;
    wire _5172;
    wire _220;
    reg g_extra;
    wire [16:0] _5153;
    wire [16:0] _5139;
    wire _5154;
    wire _5137;
    wire _5136;
    wire _5138;
    wire _5155;
    wire _5158;
    wire _5135;
    wire _5159;
    wire [15:0] _6075;
    wire _5130;
    wire _6064;
    wire _6057;
    wire _2842;
    wire _2835;
    wire [2:0] _222;
    wire [2:0] _6046;
    wire [2:0] _6047;
    wire [2:0] _6042;
    wire _6038;
    wire _6036;
    wire _6037;
    wire _6039;
    wire [2:0] _6043;
    wire _6034;
    wire [2:0] _6048;
    wire [2:0] _6049;
    wire [2:0] _6028;
    wire [2:0] _6029;
    wire [2:0] _6024;
    wire _6020;
    wire _6018;
    wire _6019;
    wire _6021;
    wire [2:0] _6025;
    wire _6016;
    wire [2:0] _6030;
    wire [7:0] _5188;
    wire [7:0] _5189;
    wire [7:0] _223;
    reg [7:0] g_lim;
    wire [15:0] _2192;
    wire [15:0] _225;
    wire [14:0] _4783;
    wire [15:0] _4784;
    wire [15:0] _5190;
    wire [15:0] _5191;
    wire [15:0] _5192;
    wire [15:0] _5194;
    wire [15:0] _226;
    reg [15:0] g_sr;
    wire [3:0] _5180;
    wire [3:0] _228;
    wire _5181;
    wire [3:0] _5182;
    wire [7:0] _5184;
    wire [7:0] _5178;
    wire [7:0] _5185;
    wire [15:0] _5186;
    wire _5187;
    wire _5215;
    wire [5:0] _5201;
    wire _5202;
    wire [9:0] _5197;
    wire _5199;
    wire _5195;
    wire _230;
    wire _5196;
    wire _5200;
    wire _5203;
    wire _5205;
    wire _5206;
    wire _5207;
    wire _5208;
    wire _5209;
    wire _5211;
    wire _5213;
    wire _231;
    reg g_len_cap;
    wire _5216;
    wire _5218;
    wire _232;
    reg g_len_known;
    wire [15:0] _2193;
    wire [15:0] _6008;
    wire [15:0] _6009;
    wire [15:0] _6010;
    wire _5983;
    wire _5096;
    wire _5095;
    wire _5094;
    wire _5093;
    wire _5092;
    wire _5091;
    wire _5090;
    wire _5086;
    wire _5085;
    wire _5084;
    wire _5083;
    wire _5082;
    wire _5081;
    wire _5080;
    wire _5227;
    wire _5229;
    wire _5231;
    wire _233;
    reg _2401;
    wire [7:0] _5235;
    wire [7:0] _234;
    reg [7:0] _5234;
    wire [7:0] _235;
    wire _5073;
    wire _5074;
    wire [7:0] _5075;
    wire _236;
    wire _2840;
    wire [5:0] _5884;
    wire [5:0] _5882;
    wire [5:0] _5885;
    wire _2647;
    wire _4294;
    wire _4291;
    wire _238;
    wire _4292;
    wire _5878;
    wire _2678;
    wire _2679;
    wire _1918;
    wire [2:0] _1912;
    wire _1907;
    wire g_tx_bit;
    wire _1908;
    wire _1909;
    wire _1910;
    wire [2:0] _1913;
    wire _1915;
    wire _1916;
    wire _1881;
    wire _1917;
    wire _1919;
    reg _1922;
    wire _1874;
    wire [5:0] _1865;
    wire _1866;
    wire _1867;
    wire [9:0] _1861;
    wire _1863;
    wire _1864;
    wire _1868;
    wire _5866;
    wire _5867;
    wire _5868;
    wire [1:0] _5871;
    wire _5859;
    wire _5860;
    wire _5861;
    wire _5862;
    wire [1:0] _5864;
    wire [2:0] _5845;
    wire [2:0] _5842;
    wire _5838;
    wire _5836;
    wire _5837;
    wire _5839;
    wire [2:0] _5843;
    wire _5834;
    wire [2:0] _5846;
    wire _5847;
    wire [2:0] _5828;
    wire _5824;
    wire _5822;
    wire _5823;
    wire _5825;
    wire [2:0] _5829;
    wire _5820;
    wire [2:0] _5831;
    wire _5832;
    wire _5848;
    wire _5849;
    wire _5850;
    wire _5816;
    wire _5814;
    wire _5817;
    wire [15:0] _5809;
    wire _5810;
    wire _5807;
    wire _5811;
    wire _5805;
    wire _5806;
    wire _5812;
    wire _5818;
    wire _5851;
    wire [1:0] _5853;
    wire [1:0] _5855;
    wire [1:0] _5801;
    wire _5795;
    wire [1:0] _5797;
    wire [1:0] _5799;
    wire [1:0] _5802;
    wire _5266;
    wire _5267;
    wire _239;
    reg _5238;
    wire _5279;
    wire _5277;
    wire _5278;
    reg _5280;
    wire _5281;
    wire _5282;
    wire _5274;
    wire _5271;
    wire _5268;
    wire _5269;
    wire _5272;
    wire _5273;
    wire _5275;
    wire _5283;
    wire _5285;
    wire _5287;
    wire _5289;
    wire _5291;
    wire _240;
    reg f_lane1_out;
    wire _2596;
    wire _2597;
    wire _1813;
    wire _1810;
    wire [13:0] _1801;
    wire [15:0] _1802;
    wire [14:0] _1798;
    wire [15:0] _1799;
    wire [15:0] _1803;
    wire [14:0] _1795;
    wire [15:0] _1796;
    wire _1793;
    wire [15:0] _1804;
    reg [15:0] _1807;
    wire _1808;
    wire _1792;
    wire _1809;
    wire _1784;
    wire [17:0] _1761;
    wire [18:0] _1755;
    reg [18:0] _1758;
    wire _1759;
    wire _1760;
    wire [18:0] _1762;
    wire [17:0] _1753;
    wire _1751;
    wire _1752;
    wire [18:0] _1754;
    wire _1763;
    wire [17:0] _1748;
    wire _1743;
    wire _1742;
    wire _1744;
    wire [16:0] _1738;
    wire _1731;
    wire [1:0] _1732;
    wire [3:0] _1733;
    wire [7:0] _1734;
    wire [15:0] _1735;
    wire [16:0] _1736;
    wire [16:0] _1729;
    wire [16:0] _1737;
    wire _1722;
    wire _5791;
    wire _5788;
    wire _5789;
    wire _5790;
    wire _1787;
    wire _1788;
    wire [15:0] _1728;
    wire [15:0] _5774;
    wire [15:0] _5775;
    wire [15:0] _5776;
    wire [15:0] _5778;
    wire [15:0] _5780;
    wire _5323;
    wire [16:0] _5315;
    reg [16:0] _5318;
    wire [16:0] _5309;
    wire [16:0] _5311;
    reg [16:0] _5314;
    wire [7:0] _242;
    wire [8:0] _5327;
    wire [7:0] _5329;
    wire [7:0] _5330;
    wire [7:0] _5331;
    wire [7:0] _5333;
    wire [7:0] _243;
    reg [7:0] _5300;
    wire [8:0] _5326;
    wire [8:0] _5328;
    wire _5334;
    wire _5335;
    wire _5336;
    wire _5338;
    wire _244;
    reg g_extra_0;
    wire [16:0] _5319;
    wire [16:0] _5305;
    wire _5320;
    wire _5303;
    wire _5302;
    wire _5304;
    wire _5321;
    wire _5324;
    wire _5301;
    wire _5325;
    wire [15:0] _5782;
    wire _5296;
    wire _5771;
    wire _5764;
    wire _2858;
    wire _2851;
    wire [2:0] _246;
    wire [2:0] _5753;
    wire [2:0] _5754;
    wire [2:0] _5749;
    wire _5745;
    wire _5743;
    wire _5744;
    wire _5746;
    wire [2:0] _5750;
    wire _5741;
    wire [2:0] _5755;
    wire [2:0] _5756;
    wire [2:0] _5735;
    wire [2:0] _5736;
    wire [2:0] _5731;
    wire _5727;
    wire _5725;
    wire _5726;
    wire _5728;
    wire [2:0] _5732;
    wire _5723;
    wire [2:0] _5737;
    wire [7:0] _5354;
    wire [7:0] _5355;
    wire [7:0] _247;
    reg [7:0] g_lim_0;
    wire [15:0] _1857;
    wire [15:0] _249;
    wire [14:0] _4707;
    wire [15:0] _4708;
    wire [15:0] _5356;
    wire [15:0] _5357;
    wire [15:0] _5358;
    wire [15:0] _5360;
    wire [15:0] _250;
    reg [15:0] g_sr_0;
    wire [3:0] _5346;
    wire [3:0] _252;
    wire _5347;
    wire [3:0] _5348;
    wire [7:0] _5350;
    wire [5:0] _254;
    wire [7:0] _5344;
    wire [7:0] _5351;
    wire [15:0] _5352;
    wire _5353;
    wire _5381;
    wire [5:0] _5367;
    wire _5368;
    wire [9:0] _5363;
    wire _5365;
    wire _5361;
    wire _256;
    wire _5362;
    wire _5366;
    wire _5369;
    wire _5371;
    wire _5372;
    wire _5373;
    wire _5374;
    wire _5375;
    wire _5377;
    wire _5379;
    wire _257;
    reg g_len_cap_0;
    wire _5382;
    wire _5384;
    wire _258;
    reg g_len_known_0;
    wire [15:0] _1858;
    wire [15:0] _5715;
    wire [15:0] _5716;
    wire [15:0] _5717;
    wire _5690;
    wire _5262;
    wire _5261;
    wire _5260;
    wire _5259;
    wire _5258;
    wire _5257;
    wire _5256;
    wire _5252;
    wire _5251;
    wire _5250;
    wire _5249;
    wire _5248;
    wire _5247;
    wire _5246;
    wire [7:0] _2515;
    wire [7:0] _2514;
    wire [7:0] _2513;
    wire [7:0] _2512;
    wire [7:0] _2511;
    wire [7:0] _2510;
    wire [7:0] _2509;
    wire [7:0] _2508;
    wire [7:0] _2507;
    wire [7:0] _2506;
    wire [7:0] _2505;
    wire [7:0] _2504;
    wire [7:0] _2503;
    wire [7:0] _2502;
    wire [7:0] _2501;
    wire [127:0] _260;
    wire [7:0] _2500;
    reg [11:0] _2297;
    wire [11:0] _2466;
    wire [11:0] _5385;
    wire [11:0] _5386;
    wire [11:0] _261;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _2467;
    wire [11:0] _2463;
    wire [11:0] _5387;
    wire [11:0] _5388;
    wire [11:0] _262;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _2464;
    wire _1648;
    wire [11:0] _264;
    wire [12:0] _1636;
    wire _1642;
    wire _1643;
    wire _5392;
    wire _5393;
    wire _265;
    reg _2493;
    wire _5399;
    wire _5400;
    wire _267;
    wire _5394;
    wire _268;
    reg _5391;
    wire _5396;
    wire _2439;
    wire _2440;
    wire _2436;
    wire _2437;
    wire _2438;
    wire _2441;
    wire f_pkt_gh;
    wire _5397;
    wire _5401;
    wire _5403;
    wire _5405;
    wire _5407;
    wire _269;
    reg _2444;
    wire _5408;
    wire _270;
    wire _1644;
    wire _1645;
    wire _1646;
    wire _272;
    wire _1647;
    wire _1649;
    wire [11:0] _5409;
    wire [11:0] _273;
    reg [11:0] _2296;
    wire [11:0] _2465;
    wire [11:0] _2468;
    wire [11:0] _2469;
    wire [3:0] _5410;
    wire [3:0] _274;
    reg [3:0] _2499;
    reg [7:0] _2516;
    wire _2431;
    wire _2432;
    wire _1984;
    wire _1985;
    wire [12:0] _1979;
    wire [11:0] _276;
    wire [12:0] _1978;
    wire [12:0] f_pkt_addr1;
    wire _1981;
    wire _1982;
    wire [11:0] _278;
    wire [11:0] _5423;
    wire [11:0] _5424;
    wire [11:0] _5421;
    wire _5419;
    wire [11:0] _5422;
    wire _1970;
    wire f_pkt_wr1;
    wire _5412;
    wire _5414;
    wire _5416;
    wire _279;
    reg f_pkt_wv1;
    wire _1929;
    wire _1972;
    wire _1924;
    wire f_pkt_push1;
    wire _1973;
    wire f_pkt_acc1;
    wire [11:0] _5425;
    wire [11:0] _5427;
    wire [11:0] _280;
    reg [11:0] _1976;
    wire _1977;
    wire _1983;
    wire _1986;
    wire _2428;
    wire _2423;
    wire _2418;
    wire _5435;
    wire _5437;
    wire _281;
    reg _2416;
    wire _2412;
    wire _2413;
    wire _2417;
    wire _2419;
    wire _2424;
    wire _2429;
    wire f_pkt_tx_req1;
    wire _2433;
    wire _5461;
    wire [6:0] _1637;
    wire _5441;
    wire [6:0] _283;
    wire _5439;
    wire _5442;
    wire [6:0] _5444;
    wire [6:0] _5445;
    wire [6:0] _284;
    reg [6:0] _1639;
    wire [12:0] _1641;
    wire _2280;
    wire _2281;
    wire [12:0] _2275;
    wire [11:0] _286;
    wire [12:0] _2274;
    wire [12:0] f_pkt_addr0;
    wire _2277;
    wire _2278;
    wire [11:0] _288;
    wire [11:0] _5451;
    wire [11:0] _5448;
    wire _5446;
    wire [11:0] _5449;
    wire [11:0] _5452;
    wire [11:0] _5454;
    wire [11:0] _289;
    reg [11:0] _2272;
    wire _2273;
    wire _2279;
    wire _2282;
    wire [1:0] _5457;
    wire [1:0] _5459;
    wire [1:0] _290;
    reg [1:0] _1968;
    wire _2266;
    wire _1964;
    wire f_rmw_go;
    wire f_pkt_wr0;
    wire _2264;
    wire _2268;
    wire _2259;
    wire f_pkt_push0;
    wire _2269;
    wire f_pkt_acc0;
    wire _5463;
    wire _5465;
    wire _291;
    reg f_pkt_wv0;
    wire _2405;
    wire _2406;
    wire _2409;
    wire _2410;
    wire _2411;
    wire f_pkt_g1;
    wire _5466;
    wire _5468;
    wire _5470;
    wire _292;
    reg _2427;
    wire [7:0] _5474;
    wire [7:0] _293;
    reg [7:0] _5473;
    wire [7:0] _294;
    wire _4486;
    wire _4487;
    reg [8:0] _4488;
    wire _4480;
    wire _4481;
    reg [8:0] _4482;
    wire _4474;
    wire _4475;
    reg [8:0] _4476;
    wire _4468;
    wire _4469;
    reg [8:0] _4470;
    wire _4462;
    wire _4463;
    reg [8:0] _4464;
    wire _4456;
    wire _4457;
    reg [8:0] _4458;
    wire _4450;
    wire _4451;
    reg [8:0] _4452;
    wire _4444;
    wire _4445;
    reg [8:0] _4446;
    wire _4438;
    wire _4439;
    reg [8:0] _4440;
    wire _4432;
    wire _4433;
    reg [8:0] _4434;
    wire _4426;
    wire _4427;
    reg [8:0] _4428;
    wire _4420;
    wire _4421;
    reg [8:0] _4422;
    wire _4414;
    wire _4415;
    reg [8:0] _4416;
    wire _4408;
    wire _4409;
    reg [8:0] _4410;
    wire _4402;
    wire _4403;
    reg [8:0] _4404;
    wire _4396;
    wire _4397;
    reg [8:0] _4398;
    wire _4390;
    wire _4391;
    reg [8:0] _4392;
    wire _4384;
    wire _4385;
    reg [8:0] _4386;
    wire _4378;
    wire _4379;
    reg [8:0] _4380;
    wire _4372;
    wire _4373;
    reg [8:0] _4374;
    wire _4366;
    wire _4367;
    reg [8:0] _4368;
    wire _4360;
    wire _4361;
    reg [8:0] _4362;
    wire _4354;
    wire _4355;
    reg [8:0] _4356;
    wire _4348;
    wire _4349;
    reg [8:0] _4350;
    wire _4342;
    wire _4343;
    reg [8:0] _4344;
    wire _4336;
    wire _4337;
    reg [8:0] _4338;
    wire _4330;
    wire _4331;
    reg [8:0] _4332;
    wire _4324;
    wire _4325;
    reg [8:0] _4326;
    wire _4318;
    wire _4319;
    reg [8:0] _4320;
    wire _4312;
    wire _4313;
    reg [8:0] _4314;
    wire _4306;
    wire _4307;
    reg [8:0] _4308;
    wire [4:0] _5476;
    wire [4:0] _5477;
    wire [4:0] _295;
    reg [4:0] _4298;
    wire _4300;
    wire _4301;
    wire _5484;
    wire [7:0] _5485;
    wire [7:0] _5483;
    wire [7:0] _5486;
    wire [7:0] _296;
    reg [7:0] _5482;
    wire [7:0] _5587;
    wire [7:0] _5494;
    wire [7:0] _5492;
    wire [7:0] _5495;
    wire [7:0] _5496;
    wire [7:0] _297;
    reg [7:0] _5491;
    wire _4274;
    wire [7:0] _4276;
    wire _4272;
    wire [7:0] _4273;
    wire [7:0] _4277;
    wire [1:0] _4267;
    wire [7:0] _4269;
    wire [1:0] _4265;
    wire [7:0] _4266;
    wire [7:0] _4270;
    wire [2:0] _4260;
    wire [7:0] _4262;
    wire [2:0] _4258;
    wire [7:0] _4259;
    wire [7:0] _4263;
    wire [3:0] _4253;
    wire [7:0] _4255;
    wire [3:0] _4251;
    wire [7:0] _4252;
    wire [7:0] _4256;
    wire [4:0] _4246;
    wire [7:0] _4248;
    wire [4:0] _4244;
    wire [7:0] _4245;
    wire [7:0] _4249;
    wire [5:0] _4239;
    wire [7:0] _4241;
    wire [5:0] _4237;
    wire [7:0] _4238;
    wire [7:0] _4242;
    wire [6:0] _4232;
    wire [7:0] _4234;
    wire [6:0] _4230;
    wire [7:0] _4231;
    wire [7:0] _4235;
    wire _5500;
    wire _5502;
    wire _5498;
    wire _5504;
    wire _5505;
    wire _298;
    reg f_rx_msb;
    wire [7:0] _4228;
    wire [2:0] _4223;
    wire [2:0] _4224;
    reg [7:0] _4278;
    wire [3:0] _5549;
    wire [3:0] _5548;
    wire [7:0] _5550;
    wire [1:0] _5546;
    wire [5:0] _5545;
    wire [7:0] _5547;
    wire _5543;
    wire [6:0] _5542;
    wire [7:0] _5544;
    reg [7:0] _5551;
    wire [3:0] _5539;
    wire [3:0] _5538;
    wire [7:0] _5540;
    wire [5:0] _5536;
    wire [1:0] _5535;
    wire [7:0] _5537;
    wire [6:0] _5533;
    reg [7:0] _5530;
    wire [3:0] _5523;
    wire [7:0] _5524;
    wire [5:0] _5519;
    wire [7:0] _5520;
    wire [6:0] _5515;
    wire [7:0] _5516;
    wire _5513;
    wire [7:0] _5517;
    wire _5512;
    wire [7:0] _5521;
    wire _5511;
    wire [7:0] _5525;
    wire [7:0] _5531;
    wire _5532;
    wire [7:0] _5534;
    reg [7:0] _5541;
    reg [7:0] _5552;
    wire [7:0] _5553;
    wire [7:0] _299;
    reg [7:0] f_rx_sr;
    wire [7:0] _4279;
    reg [7:0] f_eng_d;
    wire _5493;
    wire _5582;
    wire _5487;
    wire _5488;
    wire _5580;
    wire [3:0] _5569;
    wire [1:0] _5509;
    wire [4:0] _301;
    wire [2:0] _5506;
    wire _5507;
    wire [1:0] _5510;
    reg [4:0] _5566;
    wire [4:0] _5561;
    wire [4:0] _5567;
    wire _5568;
    wire [3:0] _5571;
    wire _5557;
    wire [3:0] _5559;
    wire _5555;
    wire [3:0] _5572;
    wire _5554;
    wire [3:0] _5573;
    wire [3:0] _5574;
    wire [3:0] _302;
    reg [3:0] f_rx_n;
    wire _2754;
    wire _2755;
    wire [2:0] _2745;
    wire [2:0] _2744;
    wire [2:0] _2743;
    wire [2:0] _2742;
    reg [2:0] f_w_rx_pin;
    wire _2747;
    wire _2741;
    wire f_partial;
    wire _2749;
    wire _2756;
    wire [1:0] _2734;
    wire [1:0] _2733;
    wire [1:0] _2732;
    wire [1:0] _2731;
    reg [1:0] f_w_rx_op;
    wire [1:0] f_a_rx_op;
    wire _2739;
    wire _2740;
    wire _2757;
    reg f_eng_push;
    wire _2766;
    wire _2763;
    wire _2764;
    wire _2762;
    wire _2765;
    wire _2767;
    wire _5583;
    wire _304;
    reg _5577;
    wire _305;
    wire _5578;
    wire _306;
    wire _5585;
    wire _307;
    reg f_eng_wait;
    wire [7:0] _5586;
    wire [7:0] _5588;
    wire [7:0] _5589;
    wire [7:0] _308;
    wire [7:0] _309;
    wire [8:0] _4287;
    wire [7:0] _311;
    wire _313;
    wire [8:0] _4286;
    wire [8:0] _4288;
    reg [8:0] _4302;
    wire [4:0] _5595;
    wire _5592;
    wire _2860;
    wire _2861;
    wire _2862;
    wire _2863;
    wire _2844;
    wire _2845;
    wire _2846;
    wire _2847;
    wire _2864;
    wire _2829;
    wire [1:0] _2823;
    wire [1:0] _2821;
    wire [1:0] _2824;
    wire [1:0] _2819;
    wire [1:0] _2818;
    wire [1:0] _2817;
    wire [1:0] _2816;
    reg [1:0] _2820;
    wire [1:0] f_a_tx_op;
    wire _2827;
    wire _2830;
    wire _5590;
    wire _5591;
    wire _314;
    wire _5593;
    wire [4:0] _5596;
    wire [4:0] _315;
    reg [4:0] _4285;
    reg [8:0] _4489;
    wire [7:0] _4490;
    wire _5239;
    wire _5240;
    wire [7:0] _5241;
    wire _316;
    wire _2856;
    wire _2854;
    wire _2855;
    wire _2857;
    wire [7:0] _5243;
    wire [6:0] _5603;
    wire [7:0] _5604;
    wire [6:0] _5601;
    wire [7:0] _5602;
    wire [7:0] _5605;
    wire [7:0] _5606;
    wire [7:0] _5607;
    wire [7:0] _5608;
    wire [7:0] _5609;
    wire [7:0] _5597;
    wire [7:0] _5598;
    wire [7:0] _5599;
    wire [7:0] _5600;
    wire [7:0] _5610;
    wire [7:0] _317;
    reg [7:0] g_byte;
    wire [7:0] _5244;
    wire _5245;
    wire [7:0] _5253;
    wire _319;
    wire [7:0] _5254;
    wire _5255;
    wire [2:0] _5618;
    wire [2:0] _5619;
    wire [2:0] _5620;
    wire [2:0] _5621;
    wire [2:0] _5622;
    wire [2:0] _5612;
    wire [2:0] _5613;
    wire [2:0] _5614;
    wire [2:0] _5615;
    wire [2:0] _5616;
    wire [2:0] _5623;
    wire [2:0] _5625;
    wire [2:0] _320;
    reg [2:0] g_bitpos;
    reg _5263;
    wire _322;
    wire [31:0] _324;
    wire [30:0] _5678;
    wire [31:0] _5680;
    wire _5671;
    wire _5672;
    wire [31:0] _5674;
    wire [30:0] _5668;
    wire [31:0] _5670;
    wire [31:0] _5675;
    wire [5:0] _326;
    wire [5:0] _5664;
    wire _5665;
    wire _5666;
    wire [9:0] _5659;
    wire _5661;
    wire _5662;
    wire _328;
    wire _5658;
    wire _5663;
    wire _5667;
    wire [31:0] _5676;
    wire [31:0] _5677;
    wire [5:0] _330;
    wire [5:0] _5635;
    wire [5:0] _5636;
    wire [5:0] _5637;
    wire [5:0] _5638;
    wire [5:0] _5629;
    wire [5:0] _5630;
    wire [5:0] _5631;
    wire [5:0] _5632;
    wire [5:0] _5633;
    wire [5:0] _5639;
    wire [5:0] _5640;
    wire [5:0] _5642;
    wire [5:0] _331;
    reg [5:0] g_left;
    wire _1903;
    wire _1904;
    wire _4727;
    wire _4726;
    wire _4728;
    wire _4729;
    wire [31:0] _5681;
    wire _1845;
    wire [31:0] _5682;
    wire [31:0] _5683;
    wire [31:0] _333;
    wire _5649;
    wire _5650;
    wire [31:0] _5652;
    wire [30:0] _5646;
    wire [31:0] _5648;
    wire [31:0] _5653;
    wire [30:0] _5643;
    wire [31:0] _5645;
    wire [31:0] _5654;
    wire [31:0] _5655;
    wire [31:0] _5656;
    wire [31:0] _5657;
    wire [31:0] _5684;
    wire [31:0] _5685;
    wire [31:0] _5687;
    wire [31:0] _334;
    reg [31:0] g_crc;
    wire _4733;
    wire _4734;
    wire _5264;
    wire _5265;
    wire _5688;
    wire _5689;
    wire _5691;
    wire _5693;
    wire _335;
    reg g_last;
    wire _2628;
    wire _2625;
    wire _2629;
    wire _5695;
    wire _5696;
    wire _5697;
    wire _5699;
    wire _336;
    reg g_prev;
    wire _2622;
    wire _5700;
    wire _5701;
    wire _337;
    reg _2618;
    wire _2614;
    wire _5703;
    wire _5705;
    wire _5707;
    wire _338;
    reg _2612;
    wire _2608;
    wire _2609;
    wire _2613;
    wire _2615;
    wire _2619;
    wire _2607;
    wire _2623;
    wire _2630;
    wire _2631;
    wire _2632;
    wire [15:0] _5718;
    wire [15:0] _5709;
    wire [15:0] _5710;
    wire [15:0] _5711;
    wire [15:0] _5712;
    wire [15:0] _5713;
    wire [15:0] _5719;
    wire [15:0] _5721;
    wire [15:0] _339;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _1898;
    wire _1905;
    wire [2:0] _5738;
    wire [2:0] _5739;
    wire [2:0] _5757;
    wire [2:0] _5759;
    wire [2:0] _340;
    reg [2:0] g_run;
    wire _1843;
    wire [1:0] _342;
    wire _1838;
    wire _1839;
    wire _1844;
    wire _2848;
    wire _2849;
    wire _2852;
    wire _1832;
    wire _1833;
    reg _1829;
    wire _1830;
    wire _1822;
    wire _1821;
    wire _1820;
    wire _1819;
    wire _1818;
    wire _1817;
    wire _1816;
    wire _1815;
    wire [2:0] _344;
    reg _1823;
    reg _1826;
    wire _1831;
    wire _346;
    wire _1834;
    wire _1893;
    wire _1790;
    wire _1791;
    wire _1890;
    wire _1889;
    wire _1891;
    wire _1894;
    wire _1895;
    wire _1896;
    wire _1887;
    wire _1886;
    wire _1888;
    wire _1897;
    wire _2853;
    wire _2859;
    wire _5760;
    wire _5761;
    wire _5762;
    wire _5766;
    wire _5418;
    wire _5768;
    wire _5431;
    wire _5429;
    wire _5432;
    wire _5433;
    wire _5770;
    wire _347;
    reg _2422;
    wire _5772;
    wire _348;
    wire _1882;
    wire _350;
    wire _1883;
    wire _1884;
    wire _1885;
    wire _5293;
    wire _5292;
    wire _5294;
    wire _5295;
    wire _5297;
    wire [15:0] _5783;
    wire [15:0] _5785;
    wire [15:0] _351;
    reg [15:0] g_ph;
    wire _1786;
    wire _1716;
    wire _1715;
    wire _1714;
    wire _1713;
    wire _1712;
    wire _1711;
    wire _1710;
    wire _1709;
    reg _1717;
    reg _1720;
    wire _1721;
    wire _1740;
    wire _1741;
    wire _1789;
    wire [17:0] _1780;
    wire _1778;
    wire _1779;
    wire [18:0] _1781;
    wire [17:0] _1776;
    wire [14:0] _1767;
    wire [15:0] _1768;
    reg [15:0] _1771;
    wire [18:0] _1773;
    wire _1774;
    wire _1775;
    wire [18:0] _1777;
    wire _1782;
    wire _5786;
    wire _5787;
    wire _5792;
    wire _5794;
    wire _352;
    reg g_hoff;
    wire _1723;
    wire [16:0] _1739;
    wire [18:0] _1745;
    wire _1746;
    wire _1747;
    wire [18:0] _1749;
    wire [17:0] _1701;
    wire [18:0] _1694;
    wire [15:0] _354;
    wire [14:0] _1690;
    wire [18:0] _1692;
    wire [18:0] _1695;
    reg [18:0] _1698;
    wire _1699;
    wire _1700;
    wire [18:0] _1702;
    wire _1750;
    wire _1764;
    wire _897;
    wire _1687;
    wire _1686;
    wire _1688;
    wire _1765;
    wire _1783;
    wire _1785;
    wire _1811;
    wire _1682;
    wire _1683;
    wire _1680;
    wire _1684;
    wire _1677;
    reg _1674;
    wire _1667;
    wire _1666;
    wire _1665;
    wire _1664;
    wire _1663;
    wire _1662;
    wire _1661;
    wire _1660;
    wire [2:0] _356;
    reg _1668;
    reg _1671;
    wire _1675;
    wire _1676;
    wire _1678;
    wire _1685;
    wire _1814;
    wire _1835;
    wire [1:0] _358;
    wire _2590;
    wire _2591;
    wire _360;
    wire _2587;
    wire _362;
    wire _364;
    wire _2584;
    wire _2585;
    wire _2586;
    wire _2588;
    wire _2592;
    wire _2593;
    wire _2598;
    wire [1:0] _5804;
    wire [1:0] _5856;
    wire _1880;
    wire [1:0] _5858;
    wire _5627;
    wire [1:0] _5865;
    wire _2583;
    wire [1:0] _5872;
    wire _2580;
    wire _2581;
    wire [1:0] _5874;
    wire [1:0] _365;
    reg [1:0] g_mode;
    wire _1658;
    wire _1659;
    wire _1836;
    wire _1846;
    wire _1860;
    wire _1869;
    wire g_rx_push;
    reg g_push_r;
    wire _1923;
    wire _2680;
    wire _5478;
    wire _5479;
    wire _5876;
    wire _5879;
    wire _366;
    reg _2677;
    wire _2683;
    wire _2682;
    wire _2684;
    wire _2643;
    wire _2644;
    wire _2253;
    wire [2:0] _2247;
    wire _2242;
    wire g_tx_bit_0;
    wire _2243;
    wire _2244;
    wire _2245;
    wire [2:0] _2248;
    wire _2250;
    wire _2251;
    wire _2216;
    wire _2252;
    wire _2254;
    reg _2257;
    wire _2209;
    wire g_rx_push_0;
    reg g_push_r_0;
    wire _2258;
    wire _2645;
    wire _4894;
    wire _368;
    wire _4895;
    wire _369;
    wire _4293;
    wire _4295;
    wire _5880;
    wire [5:0] _5886;
    reg [5:0] _5889;
    wire [5:0] _370;
    wire f_tx_empty;
    wire _2838;
    wire _2839;
    wire _2841;
    wire [7:0] _5077;
    wire [6:0] _5896;
    wire [7:0] _5897;
    wire [6:0] _5894;
    wire [7:0] _5895;
    wire [7:0] _5898;
    wire [7:0] _5899;
    wire [7:0] _5900;
    wire [7:0] _5901;
    wire [7:0] _5902;
    wire [7:0] _5890;
    wire [7:0] _5891;
    wire [7:0] _5892;
    wire [7:0] _5893;
    wire [7:0] _5903;
    wire [7:0] _371;
    reg [7:0] g_byte_0;
    wire [7:0] _5078;
    wire _5079;
    wire [7:0] _5087;
    wire _373;
    wire [7:0] _5088;
    wire _5089;
    wire [2:0] _5911;
    wire [5:0] _375;
    wire [5:0] _2200;
    wire _2201;
    wire _2202;
    wire [9:0] _2196;
    wire _2198;
    wire _2199;
    wire _2203;
    wire _2204;
    wire [2:0] _5912;
    wire [2:0] _5913;
    wire [2:0] _5914;
    wire [2:0] _5915;
    wire [2:0] _5905;
    wire [2:0] _5906;
    wire [2:0] _5907;
    wire [2:0] _5908;
    wire [2:0] _5909;
    wire [2:0] _5916;
    wire [2:0] _5918;
    wire [2:0] _376;
    reg [2:0] g_bitpos_0;
    reg _5097;
    wire _378;
    wire [31:0] _380;
    wire [30:0] _5971;
    wire [31:0] _5973;
    wire _5964;
    wire _5965;
    wire [31:0] _5967;
    wire [30:0] _5961;
    wire [31:0] _5963;
    wire [31:0] _5968;
    wire [5:0] _382;
    wire [5:0] _5957;
    wire _5958;
    wire _5959;
    wire [9:0] _5952;
    wire _5954;
    wire _5955;
    wire _384;
    wire _5951;
    wire _5956;
    wire _5960;
    wire [31:0] _5969;
    wire _2181;
    wire _2195;
    wire [31:0] _5970;
    wire [5:0] _386;
    wire [5:0] _5928;
    wire [5:0] _5929;
    wire [5:0] _5930;
    wire [5:0] _5931;
    wire [5:0] _5922;
    wire [5:0] _5923;
    wire [5:0] _5924;
    wire [5:0] _5925;
    wire [5:0] _5926;
    wire [5:0] _5932;
    wire [5:0] _5933;
    wire [5:0] _5935;
    wire [5:0] _387;
    reg [5:0] g_left_0;
    wire _2238;
    wire _2239;
    wire _4803;
    wire _4802;
    wire _4804;
    wire _4805;
    wire [31:0] _5974;
    wire _2180;
    wire [31:0] _5975;
    wire [31:0] _5976;
    wire [31:0] _389;
    wire _5942;
    wire _5943;
    wire [31:0] _5945;
    wire [30:0] _5939;
    wire [31:0] _5941;
    wire [31:0] _5946;
    wire [30:0] _5936;
    wire [31:0] _5938;
    wire [31:0] _5947;
    wire [31:0] _5948;
    wire [31:0] _5949;
    wire [31:0] _5950;
    wire [31:0] _5977;
    wire [31:0] _5978;
    wire [31:0] _5980;
    wire [31:0] _390;
    reg [31:0] g_crc_0;
    wire _4809;
    wire _4810;
    wire _5098;
    wire _5099;
    wire _5981;
    wire _5982;
    wire _5984;
    wire _5986;
    wire _391;
    reg g_last_0;
    wire _2567;
    wire _2564;
    wire _2568;
    wire _5988;
    wire _5989;
    wire _5990;
    wire _5992;
    wire _392;
    reg g_prev_0;
    wire _2561;
    wire _5993;
    wire _5994;
    wire _393;
    reg _2557;
    wire _2553;
    wire _5996;
    wire _5998;
    wire _6000;
    wire _394;
    reg _2551;
    wire _2547;
    wire _2548;
    wire _2552;
    wire _2554;
    wire _2558;
    wire _2546;
    wire _2562;
    wire _2569;
    wire _2570;
    wire _2571;
    wire [15:0] _6011;
    wire [15:0] _6002;
    wire [15:0] _6003;
    wire [15:0] _6004;
    wire [15:0] _6005;
    wire [15:0] _6006;
    wire [15:0] _6012;
    wire [15:0] _6014;
    wire [15:0] _395;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _2233;
    wire _2240;
    wire [2:0] _6031;
    wire [2:0] _6032;
    wire [2:0] _6050;
    wire [2:0] _6052;
    wire [2:0] _396;
    reg [2:0] g_run_0;
    wire _2178;
    wire [1:0] _398;
    wire _2173;
    wire _2174;
    wire _2179;
    wire _2832;
    wire _2833;
    wire _2836;
    wire _2167;
    wire _2168;
    reg _2164;
    wire _2165;
    wire _2157;
    wire _2156;
    wire _2155;
    wire _2154;
    wire _2153;
    wire _2152;
    wire _2151;
    wire _2150;
    wire [2:0] _400;
    reg _2158;
    reg _2161;
    wire _2166;
    wire _402;
    wire _2169;
    wire _2228;
    wire _2125;
    wire _2126;
    wire _2225;
    wire _2224;
    wire _2226;
    wire _2229;
    wire _2230;
    wire _2231;
    wire _2222;
    wire _2221;
    wire _2223;
    wire _2232;
    wire _2837;
    wire _2843;
    wire _6053;
    wire _6054;
    wire _6055;
    wire _6059;
    wire _6061;
    wire _6063;
    wire _403;
    reg _2396;
    wire _6065;
    wire _404;
    wire _2217;
    wire _2218;
    wire _2219;
    wire _2220;
    wire _5127;
    wire _5126;
    wire _5128;
    wire _5129;
    wire _5131;
    wire [15:0] _6076;
    wire [15:0] _6078;
    wire [15:0] _405;
    reg [15:0] g_ph_0;
    wire _2121;
    wire _2051;
    wire _2050;
    wire _2049;
    wire _2048;
    wire _2047;
    wire _2046;
    wire _2045;
    wire [7:0] _407;
    reg [7:0] _1708;
    wire _2044;
    reg _2052;
    reg _2055;
    wire _2056;
    wire _2075;
    wire _2076;
    wire _2124;
    wire [17:0] _2115;
    wire _2113;
    wire _2114;
    wire [18:0] _2116;
    wire [17:0] _2111;
    wire [14:0] _2102;
    wire [15:0] _2103;
    reg [15:0] _2106;
    wire gnd;
    wire [18:0] _2108;
    wire _2109;
    wire _2110;
    wire [18:0] _2112;
    wire _2117;
    wire _6079;
    wire _6080;
    wire _6085;
    wire _6087;
    wire _408;
    reg g_hoff_0;
    wire _2058;
    wire [16:0] _2074;
    wire [18:0] _2080;
    wire _2081;
    wire _2082;
    wire [18:0] _2084;
    wire [17:0] _2039;
    wire [18:0] _2032;
    wire [15:0] _410;
    wire [14:0] _2028;
    wire [18:0] _2030;
    wire [18:0] _2033;
    reg [18:0] _2036;
    wire _2037;
    wire _2038;
    wire [18:0] _2040;
    wire _2085;
    wire _2099;
    wire _883;
    wire _2025;
    wire _2024;
    wire _2026;
    wire _2100;
    wire _2118;
    wire _2120;
    wire _2146;
    wire [1:0] _412;
    wire _2020;
    wire _2021;
    wire _2022;
    wire _2015;
    reg _2012;
    wire _2005;
    wire _2004;
    wire _2003;
    wire _2002;
    wire _2001;
    wire _2000;
    wire _1999;
    wire _1998;
    wire [2:0] _414;
    reg _2006;
    reg _2009;
    wire _2013;
    wire _2014;
    wire _2016;
    wire _2023;
    wire _2149;
    wire _416;
    wire _2170;
    wire _1996;
    wire _1997;
    wire _2171;
    wire [1:0] _6149;
    wire _2215;
    wire [1:0] _6151;
    wire _5920;
    wire [1:0] _6158;
    wire _2522;
    wire [1:0] _6165;
    wire _2519;
    wire _2520;
    wire [1:0] _6167;
    wire [1:0] _417;
    reg [1:0] g_mode_0;
    wire _2018;
    wire _2392;
    wire _5226;
    wire _6173;
    wire _5222;
    wire [2:0] _3880;
    wire [2:0] _3879;
    wire [2:0] _3878;
    wire [2:0] _3877;
    reg [2:0] f_w_tx_pin;
    wire _3873;
    wire _3872;
    wire _3871;
    wire _3870;
    reg _3874;
    wire _6168;
    wire _6169;
    wire [2:0] _6171;
    wire [2:0] _418;
    wire _5220;
    wire _5223;
    wire _5224;
    wire _6175;
    wire _419;
    reg _2390;
    wire _421;
    wire _2386;
    wire _423;
    wire _2387;
    wire _2391;
    wire _2393;
    wire _2398;
    wire _2403;
    wire f_pkt_tx_req0;
    wire _2407;
    wire f_pkt_g0;
    wire _6176;
    wire _6178;
    wire _6180;
    wire _425;
    wire f_spec_we;
    wire _6182;
    wire _426;
    reg _1932;
    wire _2384;
    wire _1961;
    wire _428;
    wire _1960;
    wire f_store_we;
    wire [2:0] _6186;
    wire [2:0] _6187;
    wire [2:0] _6189;
    wire [2:0] _6190;
    wire [2:0] _429;
    reg [2:0] f_pf_n;
    wire _1955;
    wire _1956;
    wire _1951;
    wire _1957;
    wire f_fetch_rd;
    wire _1959;
    wire _1963;
    wire _2383;
    wire _2385;
    wire _2450;
    wire _2453;
    wire _2455;
    wire _2456;
    wire _2457;
    wire _2458;
    wire _2461;
    wire _6184;
    wire _6192;
    wire _6193;
    wire _430;
    reg f_pf_infl;
    wire _6197;
    wire [127:0] _6198;
    wire [127:0] _431;
    reg [127:0] f_shadow0;
    wire [63:0] _2822;
    wire [2:0] _4958;
    wire [2:0] _4957;
    wire [2:0] _4959;
    wire [2:0] _4955;
    wire [2:0] _4954;
    wire [2:0] _4953;
    wire [2:0] _4952;
    reg [2:0] _4956;
    wire [2:0] f_a_rst;
    wire _6199;
    wire _6200;
    wire [15:0] _6210;
    wire [15:0] _6212;
    wire [15:0] _432;
    reg [15:0] _529;
    wire [1:0] _1023;
    reg [15:0] _1024;
    wire _1026;
    wire _1117;
    wire [1:0] _512;
    wire [3:0] _513;
    wire [7:0] _514;
    wire [111:0] _991;
    wire [7:0] f_chgmask3;
    wire [111:0] _985;
    wire [7:0] f_chgmask2;
    wire [7:0] f_chgmask0;
    reg [7:0] _6218;
    wire [7:0] _6219;
    wire [7:0] _6220;
    wire [7:0] f_watch;
    wire [7:0] _6215;
    wire [7:0] _6216;
    wire [7:0] _6221;
    wire _434;
    wire _6213;
    wire [7:0] _6222;
    reg [7:0] _6225;
    wire [7:0] f_kept;
    wire [7:0] _515;
    reg [7:0] _509;
    wire [7:0] f_chg_now;
    wire _6227;
    wire [7:0] _6229;
    wire _6226;
    wire [7:0] _6230;
    wire [7:0] _6232;
    wire [7:0] _436;
    reg [7:0] f_changed;
    wire [7:0] _511;
    wire [7:0] f_changed_all;
    wire [7:0] _1017;
    wire _1019;
    wire _1020;
    wire [7:0] f_chgmask1;
    wire _1016;
    wire _1021;
    wire [7:0] _1010;
    wire [7:0] _1008;
    wire [7:0] _438;
    reg [7:0] _490;
    reg [7:0] _493;
    wire [7:0] _1009;
    wire [7:0] _1011;
    wire _1013;
    wire [111:0] _979;
    wire f_valid1;
    wire _1014;
    wire _1022;
    wire _1118;
    wire _1128;
    wire _1167;
    wire _1168;
    wire _1172;
    wire f_fire1;
    wire [1:0] _1344;
    wire [1:0] f_winner;
    reg [5:0] _6242;
    wire _6243;
    wire _6244;
    wire [5:0] _6245;
    wire [5:0] _440;
    wire [5:0] _6236;
    wire [5:0] _441;
    reg [5:0] _6235;
    wire [1:0] f_policy;
    wire _6239;
    wire [5:0] _6240;
    wire [5:0] _6241;
    wire [5:0] _6246;
    wire _6237;
    wire [5:0] _6247;
    wire [5:0] _6248;
    wire [5:0] _442;
    reg [5:0] _1566;
    wire [5:0] _4124;
    wire _4125;
    wire _4126;
    wire _4127;
    wire _4132;
    wire _4137;
    wire _4142;
    wire _4123;
    wire _4143;
    wire _4170;
    wire _6250;
    wire _5061;
    wire _5062;
    wire _5060;
    wire _5063;
    wire _6252;
    wire _443;
    reg f_pf_on;
    wire vdd;
    wire _445;
    wire _447;
    wire _6253;
    wire _6254;
    wire _448;
    reg _1938;
    wire _450;
    wire _1939;
    wire _1934;
    wire _1935;
    wire _1940;
    wire _1944;
    wire _1949;
    wire _2728;
    wire _2718;
    wire _2719;
    wire f_entry_now;
    wire f_act_en;
    wire _6256;
    wire [15:0] _6266;
    wire [15:0] _6268;
    wire [15:0] _451;
    reg [15:0] f_clk0;
    wire [1:0] _3003;
    reg [15:0] _3004;
    wire [15:0] _3002;
    wire _3005;
    wire [63:0] _584;
    wire _3000;
    wire _2998;
    wire _2999;
    wire _3001;
    wire _3006;
    wire _3011;
    wire _3019;
    wire f_viol_now;
    wire [2:0] _6274;
    wire [2:0] _6277;
    wire _6270;
    wire [2:0] _6278;
    wire _6269;
    wire [2:0] _6283;
    wire [2:0] _6285;
    wire [2:0] _452;
    reg [2:0] f_beat_r;
    wire _544;
    wire f_in_fetch;
    wire _545;
    wire [127:0] _6290;
    wire _6286;
    wire [127:0] _6291;
    wire [127:0] _453;
    reg [127:0] _475;
    wire [511:0] f_rec;
    wire [111:0] _486;
    wire f_valid0;
    wire _500;
    wire _522;
    wire _834;
    wire _917;
    wire _964;
    wire f_in_eval;
    wire _965;
    wire _974;
    wire f_fire0;
    wire _1443;
    wire _1444;
    wire _1558;
    wire [1:0] _6310;
    wire _6295;
    wire [1:0] _6297;
    wire _6293;
    wire [1:0] _6311;
    wire _6292;
    wire [1:0] _6314;
    wire _455;
    wire [1:0] _6316;
    wire [1:0] _6318;
    wire [1:0] _456;
    reg [1:0] _470;
    wire _1616;
    wire _458;
    wire _3993;
    wire _3995;
    wire _6320;
    wire _6330;
    wire _459;
    reg f_sweeping;
    wire _6343;
    wire _460;
    reg f_image_valid;
    wire _462;
    wire _2946;
    wire _2947;
    wire [7:0] _6378;
    wire [7:0] _463;
    reg [7:0] f_pout;
    wire _3918;
    wire [23:0] _465;
    wire [2:0] _3914;
    reg _3925;
    wire [7:0] _3989;
    wire [7:0] _6380;
    assign _1609 = _93[11:0];
    assign _1606 = _1599 < _1596;
    assign _1607 = _1581 & _1606;
    assign _1608 = _1607 ? _1596 : _1599;
    assign _1610 = _1608 < _1609;
    assign _1611 = _1610 ? _1609 : _1608;
    assign _1612 = _1592 ? _1608 : _1611;
    assign _1598 = 12'b000000000000;
    assign _1436 = 12'b111111111111;
    assign _1433 = _1431[11:0];
    assign _1430 = 13'b0000000000000;
    assign _1427 = 10'b0000000000;
    assign _1428 = { _1427,
                     _1424 };
    assign _1429 = _1420 - _1428;
    assign _1423 = 3'b000;
    always @* begin
        case (f_winner)
        0:
            _1403 = f_adjage0;
        1:
            _1403 = f_adjage1;
        2:
            _1403 = f_adjage2;
        default:
            _1403 = f_adjage3;
        endcase
    end
    assign _1 = _1403;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _1424 <= _1423;
        else
            _1424 <= _1;
    end
    assign _1425 = { _1427,
                     _1424 };
    assign _1410 = 13'b1111111111111;
    assign _1409 = _1407[12:0];
    assign _1404 = 16'b0001111111111111;
    assign _1408 = _1404 < _1407;
    assign _1411 = _1408 ? _1410 : _1409;
    assign _2 = _1411;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _1420 <= _1430;
        else
            _1420 <= _2;
    end
    assign _1426 = _1420 < _1425;
    assign _1431 = _1426 ? _1430 : _1429;
    assign _1417 = 13'b0111111111111;
    assign _1432 = _1417 < _1431;
    assign _1435 = _1432 ? _1436 : _1433;
    assign _1415 = 1'b0;
    assign _1412 = 16'b1111111111111111;
    assign _1413 = _1407 == _1412;
    assign _3 = _1413;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _1416 <= _1415;
        else
            _1416 <= _3;
    end
    assign _1437 = _1416 ? _1436 : _1435;
    assign _4 = _1437;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _1599 <= _1598;
        else
            _1599 <= _4;
    end
    assign _1440 = _1407[11:0];
    always @* begin
        case (f_winner)
        0:
            _1406 = _523;
        1:
            _1406 = _1023;
        2:
            _1406 = _1189;
        default:
            _1406 = _1405;
        endcase
    end
    always @* begin
        case (_1406)
        0:
            _1407 = f_clk0;
        1:
            _1407 = _529;
        2:
            _1407 = _532;
        default:
            _1407 = _532;
        endcase
    end
    assign _1438 = 16'b0000111111111111;
    assign _1439 = _1438 < _1407;
    assign _1442 = _1439 ? _1436 : _1440;
    assign _5 = _1442;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _1596 <= _1598;
        else
            _1596 <= _5;
    end
    assign _1600 = _1596 < _1599;
    assign _1601 = _1581 & _1600;
    assign _1602 = _1601 ? _1596 : _1599;
    assign _1593 = _93[23:12];
    assign _1603 = _1593 < _1602;
    assign _1604 = _1603 ? _1593 : _1602;
    assign _1591 = 8'b00000000;
    assign _1592 = _1576 == _1591;
    assign _1605 = _1592 ? _1602 : _1604;
    assign _1589 = 8'b11111111;
    assign _1588 = _1586[7:0];
    assign _1583 = 2'b10;
    assign _1582 = 2'b01;
    assign _1571 = _1567 == _1570;
    assign _1563 = _1559 & _1562;
    assign _1572 = _1563 & _1571;
    assign _6 = _1572;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _1581 <= _1415;
        else
            _1581 <= _6;
    end
    assign _1584 = _1581 ? _1583 : _1582;
    assign _1578 = 7'b0000000;
    assign _1585 = { _1578,
                     _1584 };
    assign _1576 = _93[31:24];
    assign _1577 = { gnd,
                     _1576 };
    assign _1586 = _1577 + _1585;
    assign _1587 = _1586[8:8];
    assign _1590 = _1587 ? _1589 : _1588;
    assign _1613 = { _1590,
                     _1605,
                     _1612 };
    assign _8 = host_cov_wdata;
    assign _1614 = _1575 ? _1613 : _8;
    assign _1627 = _1575 | f_host_cov_we;
    assign _1625 = ~ f_sweeping;
    assign _1620 = ~ _1562;
    assign _1618 = ~ _1575;
    assign _1617 = _62 & _1616;
    assign _1619 = _1617 & _1618;
    assign _1621 = _1619 & _1620;
    assign f_host_cov_we = _1621 & _1625;
    assign _1629 = ~ f_host_cov_we;
    assign _1628 = ~ _1575;
    assign _1630 = _1628 & _1629;
    assign _12 = _1570;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _1634 <= _1591;
        else
            _1634 <= _12;
    end
    assign _14 = host_cov_addr;
    assign _1631 = _1562 ? _1570 : _14;
    assign _1635 = _1575 ? _1634 : _1631;
    assign _17 = host_rec_wdata;
    assign _2377 = _260[7:0];
    assign _2375 = 4'b0000;
    assign _2374 = _2297[3:0];
    assign _2376 = _2374 == _2375;
    assign _2378 = _2376 ? _2302 : _2377;
    assign _2372 = _260[15:8];
    assign _2370 = 4'b0001;
    assign _2369 = _2297[3:0];
    assign _2371 = _2369 == _2370;
    assign _2373 = _2371 ? _2302 : _2372;
    assign _2367 = _260[23:16];
    assign _2365 = 4'b0010;
    assign _2364 = _2297[3:0];
    assign _2366 = _2364 == _2365;
    assign _2368 = _2366 ? _2302 : _2367;
    assign _2362 = _260[31:24];
    assign _2360 = 4'b0011;
    assign _2359 = _2297[3:0];
    assign _2361 = _2359 == _2360;
    assign _2363 = _2361 ? _2302 : _2362;
    assign _2357 = _260[39:32];
    assign _2355 = 4'b0100;
    assign _2354 = _2297[3:0];
    assign _2356 = _2354 == _2355;
    assign _2358 = _2356 ? _2302 : _2357;
    assign _2352 = _260[47:40];
    assign _2350 = 4'b0101;
    assign _2349 = _2297[3:0];
    assign _2351 = _2349 == _2350;
    assign _2353 = _2351 ? _2302 : _2352;
    assign _2347 = _260[55:48];
    assign _2345 = 4'b0110;
    assign _2344 = _2297[3:0];
    assign _2346 = _2344 == _2345;
    assign _2348 = _2346 ? _2302 : _2347;
    assign _2342 = _260[63:56];
    assign _2340 = 4'b0111;
    assign _2339 = _2297[3:0];
    assign _2341 = _2339 == _2340;
    assign _2343 = _2341 ? _2302 : _2342;
    assign _2337 = _260[71:64];
    assign _2335 = 4'b1000;
    assign _2334 = _2297[3:0];
    assign _2336 = _2334 == _2335;
    assign _2338 = _2336 ? _2302 : _2337;
    assign _2332 = _260[79:72];
    assign _2330 = 4'b1001;
    assign _2329 = _2297[3:0];
    assign _2331 = _2329 == _2330;
    assign _2333 = _2331 ? _2302 : _2332;
    assign _2327 = _260[87:80];
    assign _2325 = 4'b1010;
    assign _2324 = _2297[3:0];
    assign _2326 = _2324 == _2325;
    assign _2328 = _2326 ? _2302 : _2327;
    assign _2322 = _260[95:88];
    assign _2320 = 4'b1011;
    assign _2319 = _2297[3:0];
    assign _2321 = _2319 == _2320;
    assign _2323 = _2321 ? _2302 : _2322;
    assign _2317 = _260[103:96];
    assign _2315 = 4'b1100;
    assign _2314 = _2297[3:0];
    assign _2316 = _2314 == _2315;
    assign _2318 = _2316 ? _2302 : _2317;
    assign _2312 = _260[111:104];
    assign _2310 = 4'b1101;
    assign _2309 = _2297[3:0];
    assign _2311 = _2309 == _2310;
    assign _2313 = _2311 ? _2302 : _2312;
    assign _2307 = _260[119:112];
    assign _2305 = 4'b1110;
    assign _2304 = _2297[3:0];
    assign _2306 = _2304 == _2305;
    assign _2308 = _2306 ? _2302 : _2307;
    assign _19 = host_pkt_wdata;
    assign _1653 = _1649 ? _19 : _1652;
    assign _20 = _1653;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _1652 <= _1591;
        else
            _1652 <= _20;
    end
    assign f_pkt_pd1 = g_byte;
    assign _1991 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _22 = _1991;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            f_pkt_wd1 <= _1591;
        else
            f_pkt_wd1 <= _22;
    end
    assign f_pkt_pd0 = g_byte_0;
    assign _2287 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _24 = _2287;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            f_pkt_wd0 <= _1591;
        else
            f_pkt_wd0 <= _24;
    end
    always @* begin
        case (_1968)
        0:
            _2302 = f_pkt_wd0;
        1:
            _2302 = f_pkt_wd1;
        2:
            _2302 = _1652;
        default:
            _2302 = _1652;
        endcase
    end
    assign _2301 = _260[127:120];
    assign _2299 = 4'b1111;
    assign _2298 = _2297[3:0];
    assign _2300 = _2298 == _2299;
    assign _2303 = _2300 ? _2302 : _2301;
    assign _2379 = { _2303,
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
                     _2358,
                     _2363,
                     _2368,
                     _2373,
                     _2378 };
    assign _2380 = f_store_we ? _17 : _2379;
    assign _2381 = f_store_we | f_rmw_go;
    assign _2435 = f_pkt_g0 | f_pkt_g1;
    assign _2446 = _2435 | f_pkt_gh;
    assign _2382 = f_fetch_rd | f_sweeping;
    assign _2447 = _2382 | _2446;
    assign _2462 = _2447 | _2461;
    assign _2481 = f_pf_n[1:0];
    assign _2480 = f_beat_r[1:0];
    assign _2482 = _1949 ? _2481 : _2480;
    assign f_beat = { gnd,
                      _2482 };
    assign _2484 = f_beat[1:0];
    assign _2485 = { _1566,
                     _2484 };
    assign _2478 = f_sw_cnt[11:4];
    assign _29 = host_rec_waddr;
    assign _2471 = f_pf_n[1:0];
    assign _2472 = { f_pf_loc,
                     _2471 };
    assign _2470 = _2469[11:4];
    assign _2473 = _2461 ? _2472 : _2470;
    assign _2474 = f_store_we ? _29 : _2473;
    assign _2479 = f_sweeping ? _2478 : _2474;
    assign _2486 = f_fetch_rd ? _2485 : _2479;
    assign _2490 = { _1976,
                     _2272 };
    assign _2517 = _2493 ? _2516 : _2496;
    assign _35 = _2517;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _2496 <= _1591;
        else
            _2496 <= _35;
    end
    assign _2572 = 3'b001;
    assign _2573 = _2571 ? _2572 : _2544;
    assign _2542 = 3'b100;
    assign _2541 = 3'b010;
    assign _2543 = f_lane0_out ? _2542 : _2541;
    assign _2544 = _2537 ? _2543 : _2540;
    assign _2574 = _2171 ? _2573 : _2544;
    assign _2576 = _2522 ? _1423 : _2574;
    assign _2578 = _2520 ? _1423 : _2576;
    assign _38 = _2578;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _2540 <= _1423;
        else
            _2540 <= _38;
    end
    assign _2641 = { _883,
                     _886,
                     _889,
                     _892,
                     gnd,
                     _2540 };
    assign _2634 = _2632 ? _2572 : _2605;
    assign _2604 = f_lane1_out ? _2542 : _2541;
    assign _2605 = _2598 ? _2604 : _2601;
    assign _2635 = _1836 ? _2634 : _2605;
    assign _2637 = _2583 ? _1423 : _2635;
    assign _2639 = _2581 ? _1423 : _2637;
    assign _39 = _2639;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _2601 <= _1423;
        else
            _2601 <= _39;
    end
    assign _2640 = { _897,
                     _900,
                     _907,
                     _914,
                     gnd,
                     _2601 };
    assign _2642 = { _2640,
                     _2641 };
    assign _2670 = 8'b00000001;
    assign _2671 = _2665 + _2670;
    assign _2667 = _2665 == _1589;
    assign _2668 = ~ _2667;
    assign _2659 = ~ g_rx_push_0;
    assign _2656 = _2248 == _1423;
    assign _2657 = ~ _2656;
    assign _2653 = _1996 | _883;
    assign _2650 = ~ _2215;
    assign _2651 = _2520 & _2650;
    assign _2652 = _2651 & _421;
    assign _2654 = _2652 & _2653;
    assign _2658 = _2654 & _2657;
    assign _2660 = _2658 & _2659;
    assign _2649 = _2645 & _2648;
    assign _2661 = _2649 | _2660;
    assign _2662 = _2661 | _76;
    assign _2669 = _2662 & _2668;
    assign _2672 = _2669 ? _2671 : _2665;
    assign _2674 = _46 ? _1591 : _2672;
    assign _41 = _2674;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _2665 <= _1591;
        else
            _2665 <= _41;
    end
    assign _2710 = _2704 + _2670;
    assign _2706 = _2704 == _1589;
    assign _2707 = ~ _2706;
    assign _2698 = ~ g_rx_push;
    assign _2695 = _1913 == _1423;
    assign _2696 = ~ _2695;
    assign _2692 = _1658 | _897;
    assign _2689 = ~ _1880;
    assign _2690 = _2581 & _2689;
    assign _2691 = _2690 & _364;
    assign _2693 = _2691 & _2692;
    assign _2697 = _2693 & _2696;
    assign _2699 = _2697 & _2698;
    assign _2648 = _368 ? _2647 : _861;
    assign _2687 = _2684 & _2648;
    assign _2688 = _2686 | _2687;
    assign _2700 = _2688 | _2699;
    assign _2701 = _2700 | _75;
    assign _2708 = _2701 & _2707;
    assign _2711 = _2708 ? _2710 : _2704;
    assign _2713 = _46 ? _1591 : _2711;
    assign _42 = _2713;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _2704 <= _1591;
        else
            _2704 <= _42;
    end
    assign _2780 = _2774 + _2670;
    assign _2776 = _2774 == _1589;
    assign _2777 = ~ _2776;
    assign _2770 = _2767 & _861;
    assign _2771 = _2769 | _2770;
    assign _2778 = _2771 & _2777;
    assign _2781 = _2778 ? _2780 : _2774;
    assign _2783 = _46 ? _1591 : _2781;
    assign _43 = _2783;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _2774 <= _1591;
        else
            _2774 <= _43;
    end
    assign _2795 = _2789 + _2670;
    assign _2791 = _2789 == _1589;
    assign _2792 = ~ _2791;
    assign _2793 = _2786 & _2792;
    assign _2796 = _2793 ? _2795 : _2789;
    assign _2798 = _46 ? _1591 : _2796;
    assign _44 = _2798;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _2789 <= _1591;
        else
            _2789 <= _44;
    end
    assign _2811 = _2805 + _2670;
    assign _2807 = _2805 == _1589;
    assign _2808 = ~ _2807;
    assign _2809 = _2802 & _2808;
    assign _2812 = _2809 ? _2811 : _2805;
    assign _46 = host_drop_clear;
    assign _2814 = _46 ? _1591 : _2812;
    assign _47 = _2814;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _2805 <= _1591;
        else
            _2805 <= _47;
    end
    assign _2815 = { _2805,
                     _2789,
                     _2774,
                     _2704,
                     _2665 };
    assign _2869 = 1'b1;
    assign _2831 = f_act_en & _2830;
    assign _2865 = _2831 & _2864;
    assign _2870 = _2865 ? _2869 : _2868;
    assign _2872 = _64 ? _1415 : _2870;
    assign _49 = _2872;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _2868 <= _1415;
        else
            _2868 <= _49;
    end
    assign _2876 = { _2418,
                     _2392 };
    assign _2937 = _2933 ? _2925 : _2936;
    assign _2939 = _64 ? _1423 : _2937;
    assign _54 = _2939;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _2936 <= _1423;
        else
            _2936 <= _54;
    end
    assign _2932 = ~ _2931;
    assign _2922 = _2879 ? _2572 : _2541;
    assign _2918 = 3'b011;
    assign _2919 = _2892 ? _2918 : _2542;
    assign _2923 = _2887 ? _2922 : _2919;
    assign _2914 = 3'b101;
    assign _2913 = 3'b110;
    assign _2915 = _2906 ? _2914 : _2913;
    assign _2912 = 3'b111;
    assign _2916 = _2908 ? _2915 : _2912;
    assign _2924 = _2902 ? _2923 : _2916;
    assign _2907 = _238 & _368;
    assign _2903 = _428 | _62;
    assign _2904 = _2903 | _60;
    assign _2905 = _2904 | _272;
    assign _2906 = f_sweeping & _2905;
    assign _2908 = _2906 | _2907;
    assign _2909 = _2908 | _1645;
    assign _2898 = f_image_valid & _2897;
    assign _2899 = ~ _2898;
    assign _2900 = _462 & _2899;
    assign _2890 = _57[1:1];
    assign _2891 = _2890 & _2418;
    assign _57 = host_lane_we;
    assign _2888 = _57[0:0];
    assign _2889 = _2888 & _2392;
    assign _2892 = _2889 | _2891;
    assign _2901 = _2892 | _2900;
    assign _58 = _1562;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _1575 <= _1415;
        else
            _1575 <= _58;
    end
    assign _2884 = _1562 | _1575;
    assign _2883 = _62 & _1616;
    assign _2885 = _2883 & _2884;
    assign _2881 = ~ _1616;
    assign _60 = host_cov_re;
    assign _62 = host_cov_we;
    assign _2880 = _62 | _60;
    assign _2882 = _2880 & _2881;
    assign _2886 = _2882 | _2885;
    assign _2878 = ~ _1616;
    assign _2877 = _428 | _425;
    assign _2879 = _2877 & _2878;
    assign _2887 = _2879 | _2886;
    assign _2902 = _2887 | _2901;
    assign _2910 = _2902 | _2909;
    assign _2925 = _2910 ? _2924 : _1423;
    assign _2927 = _2925 == _1423;
    assign _2928 = ~ _2927;
    assign _2933 = _2928 & _2932;
    assign _2941 = _2933 ? _2869 : _2931;
    assign _64 = host_err_clear;
    assign _2943 = _64 ? _1415 : _2941;
    assign _65 = _2943;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _2931 <= _1415;
        else
            _2931 <= _65;
    end
    assign _67 = _1567;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _1570 <= _1591;
        else
            _1570 <= _67;
    end
    assign _1567 = { _1566,
                     f_winner };
    assign _2800 = _1567 == _1570;
    assign _2801 = ~ _2800;
    assign _2944 = ~ _1562;
    assign _2945 = _1559 & _2944;
    assign _68 = _2945;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _1562 <= _1415;
        else
            _1562 <= _68;
    end
    assign _70 = host_cover_en;
    assign _1559 = _1558 & _70;
    assign _2799 = _1559 & _1562;
    assign _2802 = _2799 & _2801;
    assign _2952 = _2802 ? _2869 : _2950;
    assign _2954 = _2947 ? _1415 : _2952;
    assign _71 = _2954;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _2950 <= _1415;
        else
            _2950 <= _71;
    end
    assign _2786 = _305 & _2785;
    assign _2959 = _2786 ? _2869 : _2957;
    assign _2961 = _2947 ? _1415 : _2959;
    assign _73 = _2961;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _2957 <= _1415;
        else
            _2957 <= _73;
    end
    assign _2962 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _2962;
    assign _75 = f_pkt_drop1;
    assign _2964 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _2964;
    assign _76 = f_pkt_drop0;
    assign _2971 = _76 | _75;
    assign _2969 = _369 & _2647;
    assign _2768 = ~ _2767;
    assign _2761 = f_eng_wait & f_eng_push;
    assign _2769 = _2761 & _2768;
    assign _2685 = ~ _2684;
    assign _2681 = _2677 & _2680;
    assign _2686 = _2681 & _2685;
    assign _2966 = _2686 | _2769;
    assign _77 = _2966;
    assign _2967 = f_rx_push & _861;
    assign _2968 = _2967 | _77;
    assign _2970 = _2968 | _2969;
    assign _2972 = _2970 | _2971;
    assign _2977 = _2972 ? _2869 : _2975;
    assign _2979 = _2947 ? _1415 : _2977;
    assign _78 = _2979;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _2975 <= _1415;
        else
            _2975 <= _78;
    end
    assign _2984 = _2822[61:61];
    assign _2983 = _584[61:61];
    assign _2985 = _1949 ? _2984 : _2983;
    assign _2986 = f_entry_now & _2985;
    assign _2991 = _2986 ? _2869 : _2989;
    assign _82 = host_irq_ack;
    assign _2993 = _82 ? _1415 : _2991;
    assign _2995 = _2947 ? _1415 : _2993;
    assign _83 = _2995;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _2989 <= _1415;
        else
            _2989 <= _83;
    end
    assign _3024 = f_policy == _3023;
    assign _3026 = _3024 ? _2869 : _2982;
    assign _3022 = f_policy == _3826;
    assign _3028 = _3022 ? _2869 : _3026;
    assign _3029 = f_viol_now ? _3028 : _2982;
    assign _3030 = _1558 ? _2982 : _3029;
    assign _2997 = _470 == _1583;
    assign _3031 = _2997 ? _3030 : _2982;
    assign _3033 = _2947 ? _1415 : _3031;
    assign _84 = _3033;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _2982 <= _1415;
        else
            _2982 <= _84;
    end
    assign _3048 = ~ _3047;
    assign _86 = host_tx_wm;
    assign _3041 = { gnd,
                     _86 };
    assign _3042 = _3041 < _370;
    assign _3043 = ~ _3042;
    assign _88 = host_tx_wm_en;
    assign _3044 = _88 & _3043;
    assign _3036 = 5'b00001;
    assign _3034 = 5'b00000;
    assign _90 = host_rx_wm;
    assign _3035 = _90 == _3034;
    assign _3037 = _3035 ? _3036 : _90;
    assign _3038 = { gnd,
                     _3037 };
    assign _3039 = f_rx_rc < _3038;
    assign _3040 = ~ _3039;
    assign _3045 = _3040 | _3044;
    assign _3049 = _3045 | _3048;
    assign _3050 = _3049 | _2982;
    assign _3051 = _3050 | _2989;
    assign _93 = ram_cov_rdata;
    assign _3054 = 32'b00000000000000000000000000000000;
    assign _3052 = ~ f_sweeping;
    assign _3053 = _1616 & _3052;
    assign _3055 = _3053 ? _93 : _3054;
    assign _3603 = _3060 == _2912;
    assign _3604 = _3057 & _3603;
    assign _3601 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _3605 <= _3601;
        else
            if (_3604)
                _3605 <= _114;
    end
    assign _3597 = _3060 == _2913;
    assign _3598 = _3057 & _3597;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _3599 <= _3601;
        else
            if (_3598)
                _3599 <= _114;
    end
    assign _3591 = _3060 == _2914;
    assign _3592 = _3057 & _3591;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _3593 <= _3601;
        else
            if (_3592)
                _3593 <= _114;
    end
    assign _3585 = _3060 == _2542;
    assign _3586 = _3057 & _3585;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _3587 <= _3601;
        else
            if (_3586)
                _3587 <= _114;
    end
    assign _3579 = _3060 == _2918;
    assign _3580 = _3057 & _3579;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _3581 <= _3601;
        else
            if (_3580)
                _3581 <= _114;
    end
    assign _3573 = _3060 == _2541;
    assign _3574 = _3057 & _3573;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _3575 <= _3601;
        else
            if (_3574)
                _3575 <= _114;
    end
    assign _3567 = _3060 == _2572;
    assign _3568 = _3057 & _3567;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _3569 <= _3601;
        else
            if (_3568)
                _3569 <= _114;
    end
    assign _3062 = _3060 + _2572;
    assign _3063 = _3057 ? _3062 : _3060;
    assign _96 = _3063;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _3060 <= _1423;
        else
            _3060 <= _96;
    end
    assign _3561 = _3060 == _1423;
    assign _3562 = _3057 & _3561;
    assign _3531 = _3421 - _3526;
    assign _3071 = 29'b00000000000000000000000000000;
    assign _3073 = 29'b00000000000000000000000000001;
    assign _3074 = ts_hi_m1_n - _3073;
    assign _3067 = ts_reg[2:0];
    assign _3069 = _3067 == _2912;
    assign _3075 = _3069 ? _3074 : ts_hi_m1_n;
    assign _97 = _3075;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            ts_hi_m1_n <= _3071;
        else
            ts_hi_m1_n <= _97;
    end
    assign ts_hi_m1 = ~ ts_hi_m1_n;
    assign _3528 = ts_reg[31:3];
    assign _3093 = _3080 + _2572;
    assign _3089 = _3080 == _2912;
    assign _3090 = ~ _3089;
    assign _3087 = _968[0:0];
    assign _3091 = _3087 & _3090;
    assign _3094 = _3091 ? _3093 : _3080;
    assign _3084 = _968[0:0];
    assign _3085 = ~ _3084;
    assign _3082 = f_changed[0:0];
    assign _3081 = f_chg_now[0:0];
    assign _3083 = _3081 & _3082;
    assign _3086 = _3083 & _3085;
    assign _3096 = _3086 ? _2572 : _3094;
    assign _3077 = _470 == _1582;
    assign _3097 = _3077 ? _3096 : _3080;
    assign _98 = _3097;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _3080 <= _1423;
        else
            _3080 <= _98;
    end
    assign _3519 = _968[0:0];
    assign _3521 = _3519 ? _3080 : _1423;
    assign _3114 = _3101 + _2572;
    assign _3110 = _3101 == _2912;
    assign _3111 = ~ _3110;
    assign _3108 = _968[1:1];
    assign _3112 = _3108 & _3111;
    assign _3115 = _3112 ? _3114 : _3101;
    assign _3105 = _968[1:1];
    assign _3106 = ~ _3105;
    assign _3103 = f_changed[1:1];
    assign _3102 = f_chg_now[1:1];
    assign _3104 = _3102 & _3103;
    assign _3107 = _3104 & _3106;
    assign _3117 = _3107 ? _2572 : _3115;
    assign _3098 = _470 == _1582;
    assign _3118 = _3098 ? _3117 : _3101;
    assign _99 = _3118;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _3101 <= _1423;
        else
            _3101 <= _99;
    end
    assign _3516 = _968[1:1];
    assign _3518 = _3516 ? _3101 : _1423;
    assign _3522 = _3478 ? _3521 : _3518;
    assign _3135 = _3122 + _2572;
    assign _3131 = _3122 == _2912;
    assign _3132 = ~ _3131;
    assign _3129 = _968[2:2];
    assign _3133 = _3129 & _3132;
    assign _3136 = _3133 ? _3135 : _3122;
    assign _3126 = _968[2:2];
    assign _3127 = ~ _3126;
    assign _3124 = f_changed[2:2];
    assign _3123 = f_chg_now[2:2];
    assign _3125 = _3123 & _3124;
    assign _3128 = _3125 & _3127;
    assign _3138 = _3128 ? _2572 : _3136;
    assign _3119 = _470 == _1582;
    assign _3139 = _3119 ? _3138 : _3122;
    assign _100 = _3139;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _3122 <= _1423;
        else
            _3122 <= _100;
    end
    assign _3512 = _968[2:2];
    assign _3514 = _3512 ? _3122 : _1423;
    assign _3156 = _3143 + _2572;
    assign _3152 = _3143 == _2912;
    assign _3153 = ~ _3152;
    assign _3150 = _968[3:3];
    assign _3154 = _3150 & _3153;
    assign _3157 = _3154 ? _3156 : _3143;
    assign _3147 = _968[3:3];
    assign _3148 = ~ _3147;
    assign _3145 = f_changed[3:3];
    assign _3144 = f_chg_now[3:3];
    assign _3146 = _3144 & _3145;
    assign _3149 = _3146 & _3148;
    assign _3159 = _3149 ? _2572 : _3157;
    assign _3140 = _470 == _1582;
    assign _3160 = _3140 ? _3159 : _3143;
    assign _101 = _3160;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _3143 <= _1423;
        else
            _3143 <= _101;
    end
    assign _3509 = _968[3:3];
    assign _3511 = _3509 ? _3143 : _1423;
    assign _3515 = _3481 ? _3514 : _3511;
    assign _3523 = _3480 ? _3522 : _3515;
    assign _3177 = _3164 + _2572;
    assign _3173 = _3164 == _2912;
    assign _3174 = ~ _3173;
    assign _3171 = _968[4:4];
    assign _3175 = _3171 & _3174;
    assign _3178 = _3175 ? _3177 : _3164;
    assign _3168 = _968[4:4];
    assign _3169 = ~ _3168;
    assign _3166 = f_changed[4:4];
    assign _3165 = f_chg_now[4:4];
    assign _3167 = _3165 & _3166;
    assign _3170 = _3167 & _3169;
    assign _3180 = _3170 ? _2572 : _3178;
    assign _3161 = _470 == _1582;
    assign _3181 = _3161 ? _3180 : _3164;
    assign _102 = _3181;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _3164 <= _1423;
        else
            _3164 <= _102;
    end
    assign _3504 = _968[4:4];
    assign _3506 = _3504 ? _3164 : _1423;
    assign _3198 = _3185 + _2572;
    assign _3194 = _3185 == _2912;
    assign _3195 = ~ _3194;
    assign _3192 = _968[5:5];
    assign _3196 = _3192 & _3195;
    assign _3199 = _3196 ? _3198 : _3185;
    assign _3189 = _968[5:5];
    assign _3190 = ~ _3189;
    assign _3187 = f_changed[5:5];
    assign _3186 = f_chg_now[5:5];
    assign _3188 = _3186 & _3187;
    assign _3191 = _3188 & _3190;
    assign _3201 = _3191 ? _2572 : _3199;
    assign _3182 = _470 == _1582;
    assign _3202 = _3182 ? _3201 : _3185;
    assign _103 = _3202;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _3185 <= _1423;
        else
            _3185 <= _103;
    end
    assign _3501 = _968[5:5];
    assign _3503 = _3501 ? _3185 : _1423;
    assign _3507 = _3485 ? _3506 : _3503;
    assign _3219 = _3206 + _2572;
    assign _3215 = _3206 == _2912;
    assign _3216 = ~ _3215;
    assign _3213 = _968[6:6];
    assign _3217 = _3213 & _3216;
    assign _3220 = _3217 ? _3219 : _3206;
    assign _3210 = _968[6:6];
    assign _3211 = ~ _3210;
    assign _3208 = f_changed[6:6];
    assign _3207 = f_chg_now[6:6];
    assign _3209 = _3207 & _3208;
    assign _3212 = _3209 & _3211;
    assign _3222 = _3212 ? _2572 : _3220;
    assign _3203 = _470 == _1582;
    assign _3223 = _3203 ? _3222 : _3206;
    assign _104 = _3223;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _3206 <= _1423;
        else
            _3206 <= _104;
    end
    assign _3497 = _968[6:6];
    assign _3499 = _3497 ? _3206 : _1423;
    assign _3240 = _3227 + _2572;
    assign _3236 = _3227 == _2912;
    assign _3237 = ~ _3236;
    assign _3234 = _968[7:7];
    assign _3238 = _3234 & _3237;
    assign _3241 = _3238 ? _3240 : _3227;
    assign _3231 = _968[7:7];
    assign _3232 = ~ _3231;
    assign _3229 = f_changed[7:7];
    assign _3228 = f_chg_now[7:7];
    assign _3230 = _3228 & _3229;
    assign _3233 = _3230 & _3232;
    assign _3243 = _3233 ? _2572 : _3241;
    assign _3224 = _470 == _1582;
    assign _3244 = _3224 ? _3243 : _3227;
    assign _105 = _3244;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _3227 <= _1423;
        else
            _3227 <= _105;
    end
    assign _3494 = _968[7:7];
    assign _3496 = _3494 ? _3227 : _1423;
    assign _3500 = _3488 ? _3499 : _3496;
    assign _3508 = _3487 ? _3507 : _3500;
    assign _3524 = _3484 ? _3523 : _3508;
    assign _3489 = _997[7:7];
    assign _3488 = _997[6:6];
    assign _3490 = _3488 | _3489;
    assign _3486 = _997[5:5];
    assign _3485 = _997[4:4];
    assign _3487 = _3485 | _3486;
    assign _3491 = _3487 | _3490;
    assign _3482 = _997[3:3];
    assign _3481 = _997[2:2];
    assign _3483 = _3481 | _3482;
    assign _3479 = _997[1:1];
    assign _3478 = _997[0:0];
    assign _3480 = _3478 | _3479;
    assign _3484 = _3480 | _3483;
    assign _3492 = _3484 | _3491;
    assign _3525 = _3492 ? _3524 : _1423;
    assign _3262 = _3249 + _2572;
    assign _3258 = _3249 == _2912;
    assign _3259 = ~ _3258;
    assign _3256 = f_changed[0:0];
    assign _3260 = _3256 & _3259;
    assign _3263 = _3260 ? _3262 : _3249;
    assign _3253 = f_changed[0:0];
    assign _3254 = ~ _3253;
    assign _3252 = f_chg_now[0:0];
    assign _3255 = _3252 & _3254;
    assign _3265 = _3255 ? _2572 : _3263;
    assign _3246 = _470 == _1583;
    assign _3251 = _3246 ? _1423 : _3249;
    assign _3245 = _470 == _1582;
    assign _3266 = _3245 ? _3265 : _3251;
    assign _106 = _3266;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _3249 <= _1423;
        else
            _3249 <= _106;
    end
    assign _3467 = f_watch[0:0];
    assign _3466 = f_changed[0:0];
    assign _3468 = _3466 & _3467;
    assign _3470 = _3468 ? _3249 : _1423;
    assign _3284 = _3271 + _2572;
    assign _3280 = _3271 == _2912;
    assign _3281 = ~ _3280;
    assign _3278 = f_changed[1:1];
    assign _3282 = _3278 & _3281;
    assign _3285 = _3282 ? _3284 : _3271;
    assign _3275 = f_changed[1:1];
    assign _3276 = ~ _3275;
    assign _3274 = f_chg_now[1:1];
    assign _3277 = _3274 & _3276;
    assign _3287 = _3277 ? _2572 : _3285;
    assign _3268 = _470 == _1583;
    assign _3273 = _3268 ? _1423 : _3271;
    assign _3267 = _470 == _1582;
    assign _3288 = _3267 ? _3287 : _3273;
    assign _107 = _3288;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _3271 <= _1423;
        else
            _3271 <= _107;
    end
    assign _3462 = f_watch[1:1];
    assign _3461 = f_changed[1:1];
    assign _3463 = _3461 & _3462;
    assign _3465 = _3463 ? _3271 : _1423;
    assign _3471 = _3465 < _3470;
    assign _3472 = _3471 ? _3470 : _3465;
    assign _3306 = _3293 + _2572;
    assign _3302 = _3293 == _2912;
    assign _3303 = ~ _3302;
    assign _3300 = f_changed[2:2];
    assign _3304 = _3300 & _3303;
    assign _3307 = _3304 ? _3306 : _3293;
    assign _3297 = f_changed[2:2];
    assign _3298 = ~ _3297;
    assign _3296 = f_chg_now[2:2];
    assign _3299 = _3296 & _3298;
    assign _3309 = _3299 ? _2572 : _3307;
    assign _3290 = _470 == _1583;
    assign _3295 = _3290 ? _1423 : _3293;
    assign _3289 = _470 == _1582;
    assign _3310 = _3289 ? _3309 : _3295;
    assign _108 = _3310;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _3293 <= _1423;
        else
            _3293 <= _108;
    end
    assign _3455 = f_watch[2:2];
    assign _3454 = f_changed[2:2];
    assign _3456 = _3454 & _3455;
    assign _3458 = _3456 ? _3293 : _1423;
    assign _3328 = _3315 + _2572;
    assign _3324 = _3315 == _2912;
    assign _3325 = ~ _3324;
    assign _3322 = f_changed[3:3];
    assign _3326 = _3322 & _3325;
    assign _3329 = _3326 ? _3328 : _3315;
    assign _3319 = f_changed[3:3];
    assign _3320 = ~ _3319;
    assign _3318 = f_chg_now[3:3];
    assign _3321 = _3318 & _3320;
    assign _3331 = _3321 ? _2572 : _3329;
    assign _3312 = _470 == _1583;
    assign _3317 = _3312 ? _1423 : _3315;
    assign _3311 = _470 == _1582;
    assign _3332 = _3311 ? _3331 : _3317;
    assign _109 = _3332;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _3315 <= _1423;
        else
            _3315 <= _109;
    end
    assign _3450 = f_watch[3:3];
    assign _3449 = f_changed[3:3];
    assign _3451 = _3449 & _3450;
    assign _3453 = _3451 ? _3315 : _1423;
    assign _3459 = _3453 < _3458;
    assign _3460 = _3459 ? _3458 : _3453;
    assign _3473 = _3460 < _3472;
    assign _3474 = _3473 ? _3472 : _3460;
    assign _3350 = _3337 + _2572;
    assign _3346 = _3337 == _2912;
    assign _3347 = ~ _3346;
    assign _3344 = f_changed[4:4];
    assign _3348 = _3344 & _3347;
    assign _3351 = _3348 ? _3350 : _3337;
    assign _3341 = f_changed[4:4];
    assign _3342 = ~ _3341;
    assign _3340 = f_chg_now[4:4];
    assign _3343 = _3340 & _3342;
    assign _3353 = _3343 ? _2572 : _3351;
    assign _3334 = _470 == _1583;
    assign _3339 = _3334 ? _1423 : _3337;
    assign _3333 = _470 == _1582;
    assign _3354 = _3333 ? _3353 : _3339;
    assign _110 = _3354;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _3337 <= _1423;
        else
            _3337 <= _110;
    end
    assign _3441 = f_watch[4:4];
    assign _3440 = f_changed[4:4];
    assign _3442 = _3440 & _3441;
    assign _3444 = _3442 ? _3337 : _1423;
    assign _3372 = _3359 + _2572;
    assign _3368 = _3359 == _2912;
    assign _3369 = ~ _3368;
    assign _3366 = f_changed[5:5];
    assign _3370 = _3366 & _3369;
    assign _3373 = _3370 ? _3372 : _3359;
    assign _3363 = f_changed[5:5];
    assign _3364 = ~ _3363;
    assign _3362 = f_chg_now[5:5];
    assign _3365 = _3362 & _3364;
    assign _3375 = _3365 ? _2572 : _3373;
    assign _3356 = _470 == _1583;
    assign _3361 = _3356 ? _1423 : _3359;
    assign _3355 = _470 == _1582;
    assign _3376 = _3355 ? _3375 : _3361;
    assign _111 = _3376;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _3359 <= _1423;
        else
            _3359 <= _111;
    end
    assign _3436 = f_watch[5:5];
    assign _3435 = f_changed[5:5];
    assign _3437 = _3435 & _3436;
    assign _3439 = _3437 ? _3359 : _1423;
    assign _3445 = _3439 < _3444;
    assign _3446 = _3445 ? _3444 : _3439;
    assign _3394 = _3381 + _2572;
    assign _3390 = _3381 == _2912;
    assign _3391 = ~ _3390;
    assign _3388 = f_changed[6:6];
    assign _3392 = _3388 & _3391;
    assign _3395 = _3392 ? _3394 : _3381;
    assign _3385 = f_changed[6:6];
    assign _3386 = ~ _3385;
    assign _3384 = f_chg_now[6:6];
    assign _3387 = _3384 & _3386;
    assign _3397 = _3387 ? _2572 : _3395;
    assign _3378 = _470 == _1583;
    assign _3383 = _3378 ? _1423 : _3381;
    assign _3377 = _470 == _1582;
    assign _3398 = _3377 ? _3397 : _3383;
    assign _112 = _3398;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _3381 <= _1423;
        else
            _3381 <= _112;
    end
    assign _3429 = f_watch[6:6];
    assign _3428 = f_changed[6:6];
    assign _3430 = _3428 & _3429;
    assign _3432 = _3430 ? _3381 : _1423;
    assign _3416 = _3403 + _2572;
    assign _3412 = _3403 == _2912;
    assign _3413 = ~ _3412;
    assign _3410 = f_changed[7:7];
    assign _3414 = _3410 & _3413;
    assign _3417 = _3414 ? _3416 : _3403;
    assign _3407 = f_changed[7:7];
    assign _3408 = ~ _3407;
    assign _3406 = f_chg_now[7:7];
    assign _3409 = _3406 & _3408;
    assign _3419 = _3409 ? _2572 : _3417;
    assign _3400 = _470 == _1583;
    assign _3405 = _3400 ? _1423 : _3403;
    assign _3399 = _470 == _1582;
    assign _3420 = _3399 ? _3419 : _3405;
    assign _113 = _3420;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _3403 <= _1423;
        else
            _3403 <= _113;
    end
    assign _3424 = f_watch[7:7];
    assign _3423 = f_changed[7:7];
    assign _3425 = _3423 & _3424;
    assign _3427 = _3425 ? _3403 : _1423;
    assign _3433 = _3427 < _3432;
    assign _3434 = _3433 ? _3432 : _3427;
    assign _3447 = _3434 < _3446;
    assign _3448 = _3447 ? _3446 : _3434;
    assign _3475 = _3448 < _3474;
    assign _3476 = _3475 ? _3474 : _3448;
    assign _3477 = f_unexp_now ? _3476 : _1423;
    assign _3526 = f_amb_now ? _3525 : _3477;
    assign _3421 = ts_reg[2:0];
    assign _3527 = _3421 < _3526;
    assign _3530 = _3527 ? ts_hi_m1 : _3528;
    assign _3532 = { _3530,
                     _3531 };
    assign _3536 = { _3532,
                     _1566,
                     _3535,
                     _493 };
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _3539 <= _3601;
        else
            _3539 <= _3536;
    end
    assign _114 = _3539;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _3563 <= _3601;
        else
            if (_3562)
                _3563 <= _114;
    end
    assign _3556 = _3554 + _2572;
    assign _3546 = _115 + _2370;
    assign _3544 = _115 - _2370;
    assign _3547 = _3057 ? _3546 : _3544;
    assign _2785 = _115 == _2335;
    assign _3056 = ~ _2785;
    assign _3057 = _305 & _3056;
    assign _3542 = _3057 ^ _3541;
    assign _3548 = _3542 ? _3547 : _115;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _3551 <= _2375;
        else
            _3551 <= _3548;
    end
    assign _115 = _3551;
    assign _3047 = _115 == _2375;
    assign _3540 = ~ _3047;
    assign _117 = host_vlog_pop;
    assign _3541 = _117 & _3540;
    assign _3557 = _3541 ? _3556 : _3554;
    assign _118 = _3557;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _3554 <= _1423;
        else
            _3554 <= _118;
    end
    always @* begin
        case (_3554)
        0:
            _3606 = _3563;
        1:
            _3606 = _3569;
        2:
            _3606 = _3575;
        3:
            _3606 = _3581;
        4:
            _3606 = _3587;
        5:
            _3606 = _3593;
        6:
            _3606 = _3599;
        default:
            _3606 = _3605;
        endcase
    end
    assign _3818 = 5'b11111;
    assign _3819 = _121 == _3818;
    assign _3820 = _3612 & _3819;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _3821 <= _1591;
        else
            if (_3820)
                _3821 <= _308;
    end
    assign _3812 = 5'b11110;
    assign _3813 = _121 == _3812;
    assign _3814 = _3612 & _3813;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _3815 <= _1591;
        else
            if (_3814)
                _3815 <= _308;
    end
    assign _3806 = 5'b11101;
    assign _3807 = _121 == _3806;
    assign _3808 = _3612 & _3807;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _3809 <= _1591;
        else
            if (_3808)
                _3809 <= _308;
    end
    assign _3800 = 5'b11100;
    assign _3801 = _121 == _3800;
    assign _3802 = _3612 & _3801;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _3803 <= _1591;
        else
            if (_3802)
                _3803 <= _308;
    end
    assign _3794 = 5'b11011;
    assign _3795 = _121 == _3794;
    assign _3796 = _3612 & _3795;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _3797 <= _1591;
        else
            if (_3796)
                _3797 <= _308;
    end
    assign _3788 = 5'b11010;
    assign _3789 = _121 == _3788;
    assign _3790 = _3612 & _3789;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _3791 <= _1591;
        else
            if (_3790)
                _3791 <= _308;
    end
    assign _3782 = 5'b11001;
    assign _3783 = _121 == _3782;
    assign _3784 = _3612 & _3783;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _3785 <= _1591;
        else
            if (_3784)
                _3785 <= _308;
    end
    assign _3776 = 5'b11000;
    assign _3777 = _121 == _3776;
    assign _3778 = _3612 & _3777;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _3779 <= _1591;
        else
            if (_3778)
                _3779 <= _308;
    end
    assign _3770 = 5'b10111;
    assign _3771 = _121 == _3770;
    assign _3772 = _3612 & _3771;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _3773 <= _1591;
        else
            if (_3772)
                _3773 <= _308;
    end
    assign _3764 = 5'b10110;
    assign _3765 = _121 == _3764;
    assign _3766 = _3612 & _3765;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _3767 <= _1591;
        else
            if (_3766)
                _3767 <= _308;
    end
    assign _3758 = 5'b10101;
    assign _3759 = _121 == _3758;
    assign _3760 = _3612 & _3759;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _3761 <= _1591;
        else
            if (_3760)
                _3761 <= _308;
    end
    assign _3752 = 5'b10100;
    assign _3753 = _121 == _3752;
    assign _3754 = _3612 & _3753;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _3755 <= _1591;
        else
            if (_3754)
                _3755 <= _308;
    end
    assign _3746 = 5'b10011;
    assign _3747 = _121 == _3746;
    assign _3748 = _3612 & _3747;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _3749 <= _1591;
        else
            if (_3748)
                _3749 <= _308;
    end
    assign _3740 = 5'b10010;
    assign _3741 = _121 == _3740;
    assign _3742 = _3612 & _3741;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _3743 <= _1591;
        else
            if (_3742)
                _3743 <= _308;
    end
    assign _3734 = 5'b10001;
    assign _3735 = _121 == _3734;
    assign _3736 = _3612 & _3735;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _3737 <= _1591;
        else
            if (_3736)
                _3737 <= _308;
    end
    assign _3728 = 5'b10000;
    assign _3729 = _121 == _3728;
    assign _3730 = _3612 & _3729;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _3731 <= _1591;
        else
            if (_3730)
                _3731 <= _308;
    end
    assign _3722 = 5'b01111;
    assign _3723 = _121 == _3722;
    assign _3724 = _3612 & _3723;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _3725 <= _1591;
        else
            if (_3724)
                _3725 <= _308;
    end
    assign _3716 = 5'b01110;
    assign _3717 = _121 == _3716;
    assign _3718 = _3612 & _3717;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _3719 <= _1591;
        else
            if (_3718)
                _3719 <= _308;
    end
    assign _3710 = 5'b01101;
    assign _3711 = _121 == _3710;
    assign _3712 = _3612 & _3711;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _3713 <= _1591;
        else
            if (_3712)
                _3713 <= _308;
    end
    assign _3704 = 5'b01100;
    assign _3705 = _121 == _3704;
    assign _3706 = _3612 & _3705;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _3707 <= _1591;
        else
            if (_3706)
                _3707 <= _308;
    end
    assign _3698 = 5'b01011;
    assign _3699 = _121 == _3698;
    assign _3700 = _3612 & _3699;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _3701 <= _1591;
        else
            if (_3700)
                _3701 <= _308;
    end
    assign _3692 = 5'b01010;
    assign _3693 = _121 == _3692;
    assign _3694 = _3612 & _3693;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _3695 <= _1591;
        else
            if (_3694)
                _3695 <= _308;
    end
    assign _3686 = 5'b01001;
    assign _3687 = _121 == _3686;
    assign _3688 = _3612 & _3687;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _3689 <= _1591;
        else
            if (_3688)
                _3689 <= _308;
    end
    assign _3680 = 5'b01000;
    assign _3681 = _121 == _3680;
    assign _3682 = _3612 & _3681;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _3683 <= _1591;
        else
            if (_3682)
                _3683 <= _308;
    end
    assign _3674 = 5'b00111;
    assign _3675 = _121 == _3674;
    assign _3676 = _3612 & _3675;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _3677 <= _1591;
        else
            if (_3676)
                _3677 <= _308;
    end
    assign _3668 = 5'b00110;
    assign _3669 = _121 == _3668;
    assign _3670 = _3612 & _3669;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _3671 <= _1591;
        else
            if (_3670)
                _3671 <= _308;
    end
    assign _3662 = 5'b00101;
    assign _3663 = _121 == _3662;
    assign _3664 = _3612 & _3663;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _3665 <= _1591;
        else
            if (_3664)
                _3665 <= _308;
    end
    assign _3656 = 5'b00100;
    assign _3657 = _121 == _3656;
    assign _3658 = _3612 & _3657;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _3659 <= _1591;
        else
            if (_3658)
                _3659 <= _308;
    end
    assign _3650 = 5'b00011;
    assign _3651 = _121 == _3650;
    assign _3652 = _3612 & _3651;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _3653 <= _1591;
        else
            if (_3652)
                _3653 <= _308;
    end
    assign _3644 = 5'b00010;
    assign _3645 = _121 == _3644;
    assign _3646 = _3612 & _3645;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _3647 <= _1591;
        else
            if (_3646)
                _3647 <= _308;
    end
    assign _3639 = _121 == _3036;
    assign _3640 = _3612 & _3639;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _3641 <= _1591;
        else
            if (_3640)
                _3641 <= _308;
    end
    assign _3619 = f_rx_rc[4:0];
    assign _3620 = _3618 + _3619;
    assign _3614 = _121 + _3036;
    assign _3615 = _3612 ? _3614 : _121;
    assign _3621 = _306 ? _3620 : _3615;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _3624 <= _3034;
        else
            _3624 <= _3621;
    end
    assign _121 = _3624;
    assign _3633 = _121 == _3034;
    assign _3634 = _3612 & _3633;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _3635 <= _1591;
        else
            if (_3634)
                _3635 <= _308;
    end
    assign _3628 = _3618 + _3036;
    assign _3629 = _3626 ? _3628 : _3618;
    assign _122 = _3629;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _3618 <= _3034;
        else
            _3618 <= _122;
    end
    always @* begin
        case (_3618)
        0:
            _3822 = _3635;
        1:
            _3822 = _3641;
        2:
            _3822 = _3647;
        3:
            _3822 = _3653;
        4:
            _3822 = _3659;
        5:
            _3822 = _3665;
        6:
            _3822 = _3671;
        7:
            _3822 = _3677;
        8:
            _3822 = _3683;
        9:
            _3822 = _3689;
        10:
            _3822 = _3695;
        11:
            _3822 = _3701;
        12:
            _3822 = _3707;
        13:
            _3822 = _3713;
        14:
            _3822 = _3719;
        15:
            _3822 = _3725;
        16:
            _3822 = _3731;
        17:
            _3822 = _3737;
        18:
            _3822 = _3743;
        19:
            _3822 = _3749;
        20:
            _3822 = _3755;
        21:
            _3822 = _3761;
        22:
            _3822 = _3767;
        23:
            _3822 = _3773;
        24:
            _3822 = _3779;
        25:
            _3822 = _3785;
        26:
            _3822 = _3791;
        27:
            _3822 = _3797;
        28:
            _3822 = _3803;
        29:
            _3822 = _3809;
        30:
            _3822 = _3815;
        default:
            _3822 = _3821;
        endcase
    end
    assign _3823 = 32'b00000000000000000000000000000001;
    assign _3824 = ts_reg + _3823;
    assign _126 = _3824;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            ts_reg <= _3054;
        else
            ts_reg <= _126;
    end
    assign _3826 = 2'b00;
    assign _3533 = { _3011,
                     f_unexp_now };
    assign _3535 = f_amb_now ? _3826 : _3533;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _3827 <= _3826;
        else
            _3827 <= _3535;
    end
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _3830 <= _1415;
        else
            _3830 <= f_viol_now;
    end
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _3833 <= _3826;
        else
            _3833 <= f_winner;
    end
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _3836 <= _1415;
        else
            _3836 <= _1558;
    end
    assign _3837 = _584[60:60];
    assign _3838 = f_in_eval & _3837;
    assign _3839 = ~ _1616;
    assign _3990 = _139 & _3989;
    assign _3991 = ~ _3990;
    assign _3864 = _2822[23:16];
    assign _3863 = _584[23:16];
    assign _3865 = _1949 ? _3864 : _3863;
    assign _3861 = _991[86:79];
    assign _3860 = _985[86:79];
    assign _3859 = _979[86:79];
    assign _3858 = _486[86:79];
    always @* begin
        case (f_winner)
        0:
            _3862 = _3858;
        1:
            _3862 = _3859;
        2:
            _3862 = _3860;
        default:
            _3862 = _3861;
        endcase
    end
    assign _3866 = f_entry_now ? _3865 : _3862;
    assign _3867 = _3866 & f_a_mask;
    assign _3856 = ~ f_a_mask;
    assign _3857 = f_poe & _3856;
    assign _3868 = _3857 | _3867;
    assign _3908 = _3868 | _3907;
    assign _3909 = _3843 ? _3908 : f_poe;
    assign _3911 = _455 ? _1591 : _3909;
    assign _3913 = _2947 ? _1591 : _3911;
    assign _136 = _3913;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            f_poe <= _1591;
        else
            f_poe <= _136;
    end
    assign _3992 = f_poe & _3991;
    assign _139 = host_open_drain;
    assign _6379 = ~ _139;
    assign _3987 = f_lane1_out & _3981;
    assign _3986 = ~ f_lane1_out;
    assign _3984 = ~ f_lane0_out;
    assign _3985 = _3984 & _3981;
    assign _3983 = f_lane0_out & _3981;
    assign _3982 = ~ f_lane0_out;
    assign _3981 = f_pout[0:0];
    assign _3980 = _465[2:0];
    always @* begin
        case (_3980)
        0:
            _3988 = _3981;
        1:
            _3988 = f_lane0_out;
        2:
            _3988 = _3982;
        3:
            _3988 = _3983;
        4:
            _3988 = _3985;
        5:
            _3988 = f_lane1_out;
        6:
            _3988 = _3986;
        default:
            _3988 = _3987;
        endcase
    end
    assign _3978 = f_lane1_out & _3972;
    assign _3977 = ~ f_lane1_out;
    assign _3975 = ~ f_lane0_out;
    assign _3976 = _3975 & _3972;
    assign _3974 = f_lane0_out & _3972;
    assign _3973 = ~ f_lane0_out;
    assign _3972 = f_pout[1:1];
    assign _3971 = _465[5:3];
    always @* begin
        case (_3971)
        0:
            _3979 = _3972;
        1:
            _3979 = f_lane0_out;
        2:
            _3979 = _3973;
        3:
            _3979 = _3974;
        4:
            _3979 = _3976;
        5:
            _3979 = f_lane1_out;
        6:
            _3979 = _3977;
        default:
            _3979 = _3978;
        endcase
    end
    assign _3969 = f_lane1_out & _3963;
    assign _3968 = ~ f_lane1_out;
    assign _3966 = ~ f_lane0_out;
    assign _3967 = _3966 & _3963;
    assign _3965 = f_lane0_out & _3963;
    assign _3964 = ~ f_lane0_out;
    assign _3963 = f_pout[2:2];
    assign _3962 = _465[8:6];
    always @* begin
        case (_3962)
        0:
            _3970 = _3963;
        1:
            _3970 = f_lane0_out;
        2:
            _3970 = _3964;
        3:
            _3970 = _3965;
        4:
            _3970 = _3967;
        5:
            _3970 = f_lane1_out;
        6:
            _3970 = _3968;
        default:
            _3970 = _3969;
        endcase
    end
    assign _3960 = f_lane1_out & _3954;
    assign _3959 = ~ f_lane1_out;
    assign _3957 = ~ f_lane0_out;
    assign _3958 = _3957 & _3954;
    assign _3956 = f_lane0_out & _3954;
    assign _3955 = ~ f_lane0_out;
    assign _3954 = f_pout[3:3];
    assign _3953 = _465[11:9];
    always @* begin
        case (_3953)
        0:
            _3961 = _3954;
        1:
            _3961 = f_lane0_out;
        2:
            _3961 = _3955;
        3:
            _3961 = _3956;
        4:
            _3961 = _3958;
        5:
            _3961 = f_lane1_out;
        6:
            _3961 = _3959;
        default:
            _3961 = _3960;
        endcase
    end
    assign _3951 = f_lane1_out & _3945;
    assign _3950 = ~ f_lane1_out;
    assign _3948 = ~ f_lane0_out;
    assign _3949 = _3948 & _3945;
    assign _3947 = f_lane0_out & _3945;
    assign _3946 = ~ f_lane0_out;
    assign _3945 = f_pout[4:4];
    assign _3944 = _465[14:12];
    always @* begin
        case (_3944)
        0:
            _3952 = _3945;
        1:
            _3952 = f_lane0_out;
        2:
            _3952 = _3946;
        3:
            _3952 = _3947;
        4:
            _3952 = _3949;
        5:
            _3952 = f_lane1_out;
        6:
            _3952 = _3950;
        default:
            _3952 = _3951;
        endcase
    end
    assign _3942 = f_lane1_out & _3936;
    assign _3941 = ~ f_lane1_out;
    assign _3939 = ~ f_lane0_out;
    assign _3940 = _3939 & _3936;
    assign _3938 = f_lane0_out & _3936;
    assign _3937 = ~ f_lane0_out;
    assign _3936 = f_pout[5:5];
    assign _3935 = _465[17:15];
    always @* begin
        case (_3935)
        0:
            _3943 = _3936;
        1:
            _3943 = f_lane0_out;
        2:
            _3943 = _3937;
        3:
            _3943 = _3938;
        4:
            _3943 = _3940;
        5:
            _3943 = f_lane1_out;
        6:
            _3943 = _3941;
        default:
            _3943 = _3942;
        endcase
    end
    assign _3933 = f_lane1_out & _3927;
    assign _3932 = ~ f_lane1_out;
    assign _3930 = ~ f_lane0_out;
    assign _3931 = _3930 & _3927;
    assign _3929 = f_lane0_out & _3927;
    assign _3928 = ~ f_lane0_out;
    assign _3927 = f_pout[6:6];
    assign _3926 = _465[20:18];
    always @* begin
        case (_3926)
        0:
            _3934 = _3927;
        1:
            _3934 = f_lane0_out;
        2:
            _3934 = _3928;
        3:
            _3934 = _3929;
        4:
            _3934 = _3931;
        5:
            _3934 = f_lane1_out;
        6:
            _3934 = _3932;
        default:
            _3934 = _3933;
        endcase
    end
    assign _3924 = f_lane1_out & _3918;
    assign _3923 = ~ f_lane1_out;
    assign _3921 = ~ f_lane0_out;
    assign _3922 = _3921 & _3918;
    assign _3920 = f_lane0_out & _3918;
    assign _3919 = ~ f_lane0_out;
    assign _6370 = _6369[3:0];
    assign _6372 = { _6370,
                     _2375 };
    assign _6366 = _6365[5:0];
    assign _6368 = { _6366,
                     _3826 };
    assign _6362 = f_tx_sr[6:0];
    assign _6364 = { _6362,
                     _1415 };
    assign _6361 = f_w_tx_pin[0:0];
    assign _6365 = _6361 ? _6364 : f_tx_sr;
    assign _6360 = f_w_tx_pin[1:1];
    assign _6369 = _6360 ? _6368 : _6365;
    assign _6359 = f_w_tx_pin[2:2];
    assign _6373 = _6359 ? _6372 : _6369;
    assign _6374 = _6373 & _3907;
    assign _3903 = _3902[3:0];
    assign _3905 = { _3903,
                     _2375 };
    assign _3899 = _3898[5:0];
    assign _3901 = { _3899,
                     _3826 };
    assign _3895 = _3894[6:0];
    assign _3897 = { _3895,
                     _1415 };
    assign _3892 = 8'b00001111;
    assign _3891 = 8'b00000011;
    always @* begin
        case (_3889)
        0:
            _3894 = _2670;
        1:
            _3894 = _3891;
        2:
            _3894 = _3892;
        default:
            _3894 = _1589;
        endcase
    end
    assign _3884 = f_w_tx_pin[0:0];
    assign _3898 = _3884 ? _3897 : _3894;
    assign _3883 = f_w_tx_pin[1:1];
    assign _3902 = _3883 ? _3901 : _3898;
    assign _3882 = f_w_tx_pin[2:2];
    assign _3906 = _3882 ? _3905 : _3902;
    assign _3869 = ~ f_entry_now;
    assign f_a_tx_en = _3869 & _3874;
    assign _3907 = f_a_tx_en ? _3906 : _1591;
    assign _6357 = ~ _3907;
    assign _6352 = _2822[15:8];
    assign _6351 = _584[15:8];
    assign _6353 = _1949 ? _6352 : _6351;
    assign _6349 = _991[78:71];
    assign _6348 = _985[78:71];
    assign _6347 = _979[78:71];
    assign _6346 = _486[78:71];
    always @* begin
        case (f_winner)
        0:
            _6350 = _6346;
        1:
            _6350 = _6347;
        2:
            _6350 = _6348;
        default:
            _6350 = _6349;
        endcase
    end
    assign _6354 = f_entry_now ? _6353 : _6350;
    assign _6355 = _6354 & f_a_mask;
    assign _3853 = _2822[7:0];
    assign _3852 = _584[7:0];
    assign _3854 = _1949 ? _3853 : _3852;
    assign _3850 = _991[70:63];
    assign _3849 = _985[70:63];
    assign _3848 = _979[70:63];
    assign _3847 = _486[70:63];
    always @* begin
        case (f_winner)
        0:
            _3851 = _3847;
        1:
            _3851 = _3848;
        2:
            _3851 = _3849;
        default:
            _3851 = _3850;
        endcase
    end
    assign f_a_mask = f_entry_now ? _3854 : _3851;
    assign _6344 = ~ f_a_mask;
    assign _6345 = f_pout & _6344;
    assign _6356 = _6345 | _6355;
    assign _6358 = _6356 & _6357;
    assign _6375 = _6358 | _6374;
    assign _3841 = _920 == _3826;
    assign f_drive = _3841 | _922;
    assign _3843 = f_act_en & f_drive;
    assign _6376 = _3843 ? _6375 : f_pout;
    assign _2895 = { gnd,
                     _440 };
    assign _2896 = _2895 < _1639;
    assign _2893 = { gnd,
                     _149 };
    assign _2894 = _2893 < _1639;
    assign _2897 = _2894 & _2896;
    assign _141 = host_crc_expect;
    assign _6337 = 32'b11111111111111111111111111111111;
    assign _4104 = 32'b11101101101110001000001100100000;
    assign _4102 = _4096[31:1];
    assign _4103 = { _1415,
                     _4102 };
    assign _4105 = _4103 ^ _4104;
    assign _4099 = _4096[31:1];
    assign _4100 = { _1415,
                     _4099 };
    assign _4092 = _4086[31:1];
    assign _4093 = { _1415,
                     _4092 };
    assign _4095 = _4093 ^ _4104;
    assign _4089 = _4086[31:1];
    assign _4090 = { _1415,
                     _4089 };
    assign _4082 = _4076[31:1];
    assign _4083 = { _1415,
                     _4082 };
    assign _4085 = _4083 ^ _4104;
    assign _4079 = _4076[31:1];
    assign _4080 = { _1415,
                     _4079 };
    assign _4072 = _4066[31:1];
    assign _4073 = { _1415,
                     _4072 };
    assign _4075 = _4073 ^ _4104;
    assign _4069 = _4066[31:1];
    assign _4070 = { _1415,
                     _4069 };
    assign _4062 = _4056[31:1];
    assign _4063 = { _1415,
                     _4062 };
    assign _4065 = _4063 ^ _4104;
    assign _4059 = _4056[31:1];
    assign _4060 = { _1415,
                     _4059 };
    assign _4052 = _4046[31:1];
    assign _4053 = { _1415,
                     _4052 };
    assign _4055 = _4053 ^ _4104;
    assign _4049 = _4046[31:1];
    assign _4050 = { _1415,
                     _4049 };
    assign _4042 = _4036[31:1];
    assign _4043 = { _1415,
                     _4042 };
    assign _4045 = _4043 ^ _4104;
    assign _4039 = _4036[31:1];
    assign _4040 = { _1415,
                     _4039 };
    assign _4032 = _4026[31:1];
    assign _4033 = { _1415,
                     _4032 };
    assign _4035 = _4033 ^ _4104;
    assign _4029 = _4026[31:1];
    assign _4030 = { _1415,
                     _4029 };
    assign _4023 = _260[127:120];
    assign _4022 = _260[119:112];
    assign _4021 = _260[111:104];
    assign _4020 = _260[103:96];
    assign _4019 = _260[95:88];
    assign _4018 = _260[87:80];
    assign _4017 = _260[79:72];
    assign _4016 = _260[71:64];
    assign _4015 = _260[63:56];
    assign _4014 = _260[55:48];
    assign _4013 = _260[47:40];
    assign _4012 = _260[39:32];
    assign _4011 = _260[31:24];
    assign _4010 = _260[23:16];
    assign _4009 = _260[15:8];
    assign _4008 = _260[7:0];
    assign _4005 = f_sw_cnt[3:0];
    assign _4007 = _4005 - _2370;
    always @* begin
        case (_4007)
        0:
            _4024 = _4008;
        1:
            _4024 = _4009;
        2:
            _4024 = _4010;
        3:
            _4024 = _4011;
        4:
            _4024 = _4012;
        5:
            _4024 = _4013;
        6:
            _4024 = _4014;
        7:
            _4024 = _4015;
        8:
            _4024 = _4016;
        9:
            _4024 = _4017;
        10:
            _4024 = _4018;
        11:
            _4024 = _4019;
        12:
            _4024 = _4020;
        13:
            _4024 = _4021;
        14:
            _4024 = _4022;
        default:
            _4024 = _4023;
        endcase
    end
    assign _4004 = 24'b000000000000000000000000;
    assign _4025 = { _4004,
                     _4024 };
    assign _4002 = f_sw_cnt == _1430;
    assign _4003 = ~ _4002;
    assign _4107 = _4003 ? _4106 : _4000;
    assign _4000 = _3995 ? _6337 : _3998;
    assign _4108 = f_sweeping ? _4107 : _4000;
    assign _142 = _4108;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _3998 <= _6337;
        else
            _3998 <= _142;
    end
    assign _4026 = _3998 ^ _4025;
    assign _4027 = _4026[0:0];
    assign _4036 = _4027 ? _4035 : _4030;
    assign _4037 = _4036[0:0];
    assign _4046 = _4037 ? _4045 : _4040;
    assign _4047 = _4046[0:0];
    assign _4056 = _4047 ? _4055 : _4050;
    assign _4057 = _4056[0:0];
    assign _4066 = _4057 ? _4065 : _4060;
    assign _4067 = _4066[0:0];
    assign _4076 = _4067 ? _4075 : _4070;
    assign _4077 = _4076[0:0];
    assign _4086 = _4077 ? _4085 : _4080;
    assign _4087 = _4086[0:0];
    assign _4096 = _4087 ? _4095 : _4090;
    assign _4097 = _4096[0:0];
    assign _4106 = _4097 ? _4105 : _4100;
    assign _6338 = _4106 ^ _6337;
    assign f_sw_match = _6338 == _141;
    assign _6340 = f_sw_last ? f_sw_match : _6336;
    assign _6342 = _6324 ? _1415 : _6340;
    assign _6331 = f_store_we | _145;
    assign _6332 = _6331 | f_spec_we;
    assign _6334 = _6332 ? _1415 : f_image_valid;
    assign _6336 = _3995 ? _1415 : _6334;
    assign _4111 = 13'b0000000000001;
    assign _4112 = f_sw_cnt + _4111;
    assign _4110 = _3995 ? _1430 : f_sw_cnt;
    assign _4113 = f_sweeping ? _4112 : _4110;
    assign _143 = _4113;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            f_sw_cnt <= _1430;
        else
            f_sw_cnt <= _143;
    end
    assign f_sw_last = f_sw_cnt == _1641;
    assign _6327 = f_sw_last ? _1415 : _6320;
    assign _145 = host_crc_expect_we;
    assign _6321 = _462 | _428;
    assign _6322 = _6321 | _145;
    assign _6323 = _6322 | f_spec_we;
    assign _6324 = f_sweeping & _6323;
    assign _6329 = _6324 ? _1415 : _6327;
    assign _3994 = ~ f_sweeping;
    assign _6313 = f_entry_now ? _1583 : _470;
    assign _6309 = _6244 ? _1582 : _470;
    assign _3023 = 2'b11;
    assign _6300 = f_policy == _3023;
    assign _6302 = _6300 ? _3826 : _470;
    assign _6299 = f_policy == _1583;
    assign _6304 = _6299 ? _1582 : _6302;
    assign _6298 = f_policy == _3826;
    assign _6306 = _6298 ? _3826 : _6304;
    assign _6307 = f_viol_now ? _6306 : _470;
    assign _1553 = f_chgmask3 & f_multi_eff;
    assign _1555 = _1553 == _1591;
    assign _1546 = _1501 == _1412;
    assign _1541 = 16'b0000000000000000;
    assign _1542 = _1501 == _1541;
    assign _1543 = _1542 & _1523;
    assign _1540 = _1463 == _1497;
    assign _1544 = _1540 | _1543;
    assign _1547 = _1462 ? _1546 : _1544;
    assign _1537 = _949[3:0];
    assign _1539 = _1537 == _2375;
    assign _1548 = _1539 | _1547;
    assign _1535 = _1501 == _1412;
    assign _1531 = _1501 == _1541;
    assign _1532 = _1531 & _1523;
    assign _1529 = _1463 == _1497;
    assign _1533 = _1529 | _1532;
    assign _1536 = _1462 ? _1535 : _1533;
    assign _1527 = _1481 == _1412;
    assign _1522 = { _1430,
                     f_adjage3 };
    assign _1523 = _1460 < _1522;
    assign _1520 = _1481 == _1541;
    assign _1524 = _1520 & _1523;
    assign _1518 = _1463 == _1478;
    assign _1525 = _1518 | _1524;
    assign _1528 = _1462 ? _1527 : _1525;
    assign _1517 = _991[104:103];
    always @* begin
        case (_1517)
        0:
            _1549 = vdd;
        1:
            _1549 = _1528;
        2:
            _1549 = _1536;
        default:
            _1549 = _1548;
        endcase
    end
    assign _1516 = ~ _922;
    assign _1550 = _1516 | _1549;
    assign _1501 = _991[57:42];
    assign _1503 = _1501 == _1412;
    assign _1496 = 17'b00000000000000000;
    assign _1491 = _1359[73:58];
    assign _1489 = _260[73:58];
    assign _1488 = _475[73:58];
    assign _1486 = f_beat_r == _2542;
    assign _1487 = f_in_fetch & _1486;
    assign _1490 = _1487 ? _1489 : _1488;
    assign _1492 = _545 ? _1491 : _1490;
    assign _1493 = { gnd,
                     _1492 };
    assign _1494 = _1493 + _1474;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _1497 <= _1496;
        else
            _1497 <= _1494;
    end
    assign _1498 = _1497 < _1463;
    assign _1499 = ~ _1498;
    assign _1481 = _991[41:26];
    assign _1483 = _1481 == _1541;
    assign _1473 = 14'b00000000000000;
    assign _1474 = { _1473,
                     _1399 };
    assign _1470 = _1359[57:42];
    assign _1468 = _260[57:42];
    assign _1467 = _475[57:42];
    assign _1465 = f_beat_r == _2542;
    assign _1466 = f_in_fetch & _1465;
    assign _1469 = _1466 ? _1468 : _1467;
    assign _1471 = _545 ? _1470 : _1469;
    assign _1472 = { gnd,
                     _1471 };
    assign _1475 = _1472 + _1474;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _1478 <= _1496;
        else
            _1478 <= _1475;
    end
    assign _1463 = { gnd,
                     _1460 };
    assign _1479 = _1463 < _1478;
    assign _1480 = ~ _1479;
    assign _1484 = _1480 | _1483;
    assign _1500 = _1484 & _1499;
    assign _1405 = _991[25:24];
    always @* begin
        case (_1405)
        0:
            _1460 = f_clk0;
        1:
            _1460 = _529;
        2:
            _1460 = _532;
        default:
            _1460 = _532;
        endcase
    end
    assign _1462 = _1460 == _1412;
    assign _1504 = _1462 ? _1503 : _1500;
    assign _1454 = f_changed_all & f_chgmask3;
    assign _1456 = _1454 == _1591;
    assign _1457 = ~ _1456;
    assign _1453 = f_chgmask3 == _1591;
    assign _1458 = _1453 | _1457;
    assign _1447 = _991[7:0];
    assign _1445 = _991[15:8];
    assign _1446 = _493 ^ _1445;
    assign _1448 = _1446 & _1447;
    assign _1450 = _1448 == _1591;
    assign _1451 = f_valid3 & _1450;
    assign _1459 = _1451 & _1458;
    assign _1505 = _1459 & _1504;
    assign _1515 = _1505 & _1514;
    assign _1551 = _1515 & _1550;
    assign _1552 = f_in_eval & _1551;
    assign _1556 = _1552 & _1555;
    assign f_fire3 = _1556 & _1006;
    assign _971 = f_chgmask0 & f_multi_eff;
    assign _973 = _971 == _1591;
    assign _959 = _830 == _1412;
    assign _955 = _830 == _1541;
    assign _956 = _955 & _933;
    assign _953 = _537 == _826;
    assign _957 = _953 | _956;
    assign _960 = _535 ? _959 : _957;
    assign _950 = _949[3:0];
    assign _952 = _950 == _2375;
    assign _961 = _952 | _960;
    assign _945 = _830 == _1412;
    assign _941 = _830 == _1541;
    assign _942 = _941 & _933;
    assign _939 = _537 == _826;
    assign _943 = _939 | _942;
    assign _946 = _535 ? _945 : _943;
    assign _937 = _810 == _1412;
    assign _932 = { _1430,
                    f_adjage0 };
    assign _933 = _533 < _932;
    assign _927 = _810 == _1541;
    assign _934 = _927 & _933;
    assign _925 = _537 == _807;
    assign _935 = _925 | _934;
    assign _938 = _535 ? _937 : _935;
    assign _924 = _486[104:103];
    always @* begin
        case (_924)
        0:
            _962 = vdd;
        1:
            _962 = _938;
        2:
            _962 = _946;
        default:
            _962 = _961;
        endcase
    end
    assign _923 = ~ _922;
    assign _963 = _923 | _962;
    assign _830 = _486[57:42];
    assign _832 = _830 == _1412;
    assign _820 = f_shadow0[121:106];
    assign _818 = _260[121:106];
    assign _817 = _484[121:106];
    assign _815 = f_beat_r == _2572;
    assign _816 = f_in_fetch & _815;
    assign _819 = _816 ? _818 : _817;
    assign _821 = _545 ? _820 : _819;
    assign _822 = { gnd,
                    _821 };
    assign _823 = _822 + _803;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _826 <= _1496;
        else
            _826 <= _823;
    end
    assign _827 = _826 < _537;
    assign _828 = ~ _827;
    assign _810 = _486[41:26];
    assign _812 = _810 == _1541;
    assign _803 = { _1473,
                    _802 };
    assign _555 = f_shadow0[105:90];
    assign _550 = _260[105:90];
    assign _549 = _484[105:90];
    assign _547 = f_beat_r == _2572;
    assign _548 = f_in_fetch & _547;
    assign _551 = _548 ? _550 : _549;
    assign _556 = _545 ? _555 : _551;
    assign _557 = { gnd,
                    _556 };
    assign _804 = _557 + _803;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _807 <= _1496;
        else
            _807 <= _804;
    end
    assign _537 = { gnd,
                    _533 };
    assign _808 = _537 < _807;
    assign _809 = ~ _808;
    assign _813 = _809 | _812;
    assign _829 = _813 & _828;
    assign _523 = _486[25:24];
    always @* begin
        case (_523)
        0:
            _533 = f_clk0;
        1:
            _533 = _529;
        2:
            _533 = _532;
        default:
            _533 = _532;
        endcase
    end
    assign _535 = _533 == _1412;
    assign _833 = _535 ? _832 : _829;
    assign _517 = f_changed_all & f_chgmask0;
    assign _519 = _517 == _1591;
    assign _520 = ~ _519;
    assign _503 = f_chgmask0 == _1591;
    assign _521 = _503 | _520;
    assign _496 = _486[7:0];
    assign _494 = _486[15:8];
    assign _495 = _493 ^ _494;
    assign _497 = _495 & _496;
    assign _499 = _497 == _1591;
    assign _474 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    assign _6288 = f_beat_r == _2542;
    assign _6289 = _6288 ? _260 : _475;
    assign _6280 = f_beat_r + _2572;
    assign _6282 = _1949 ? _1423 : _6280;
    assign _6276 = _6244 ? _1423 : f_beat_r;
    assign _6271 = f_policy == _1583;
    assign _6273 = _6271 ? _1423 : f_beat_r;
    assign _3014 = f_changed_all & f_watch;
    assign _3016 = _3014 == _1591;
    assign _3017 = ~ _3016;
    assign _3012 = ~ _1558;
    assign _3013 = f_in_eval & _3012;
    assign f_unexp_now = _3013 & _3017;
    assign _4117 = ~ f_amb_now;
    assign _4118 = _3011 & _4117;
    assign _4120 = _4118 ? _2869 : _4116;
    assign _4121 = _1558 ? _4116 : _4120;
    assign _4116 = f_act_en ? _1415 : _3009;
    assign _4114 = _470 == _1583;
    assign _4122 = _4114 ? _4121 : _4116;
    assign _146 = _4122;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _3009 <= _1415;
        else
            _3009 <= _146;
    end
    assign _3010 = ~ _3009;
    assign _6265 = { _1430,
                     _4973 };
    assign _6261 = 16'b0000000000000001;
    assign _6262 = f_clk0 + _6261;
    assign _6258 = f_clk0 == _1412;
    assign _6259 = ~ _6258;
    assign _6260 = f_tick & _6259;
    assign _6263 = _6260 ? _6262 : f_clk0;
    assign _6255 = f_a_rst[0:0];
    assign _2725 = f_pf_got == _2918;
    assign _2726 = _2725 & f_pf_infl;
    assign _2723 = f_pf_got[2:2];
    assign _2727 = _2723 | _2726;
    assign _1948 = f_pf_loc == _1566;
    assign _1946 = 6'b000000;
    assign _4171 = _4170 ? _4166 : f_pf_loc;
    assign _147 = _4171;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            f_pf_loc <= _1946;
        else
            f_pf_loc <= _147;
    end
    assign _4163 = _4145 ? _4124 : _4128;
    assign _4162 = _4148 ? _4133 : _4138;
    assign _4164 = _4159 ? _4163 : _4162;
    assign _4160 = _4148 | _4150;
    assign _4159 = _4145 | _4146;
    assign _4161 = _4159 | _4160;
    assign _4165 = _4161 ? _4164 : _4138;
    assign _4156 = _4127 ? _4124 : _4128;
    assign _4155 = _4136 ? _4133 : _4138;
    assign _4157 = _4152 ? _4156 : _4155;
    assign _4153 = _4136 | _4141;
    assign _4152 = _4127 | _4131;
    assign _4154 = _4152 | _4153;
    assign _4158 = _4154 ? _4157 : _4138;
    assign _1509 = _991[62:62];
    assign _1508 = _1506 == _2375;
    assign _1510 = _1508 & _1509;
    assign _1511 = _1510 & f_tx_last;
    assign _1512 = ~ _1511;
    assign _1506 = _991[61:58];
    always @* begin
        case (_1506)
        0:
            _1513 = _1512;
        1:
            _1513 = _849;
        2:
            _1513 = _853;
        3:
            _1513 = _857;
        4:
            _1513 = f_tx_empty;
        5:
            _1513 = _861;
        6:
            _1513 = f_flag6;
        7:
            _1513 = _878;
        8:
            _1513 = _883;
        9:
            _1513 = _886;
        10:
            _1513 = _889;
        11:
            _1513 = _892;
        12:
            _1513 = _897;
        13:
            _1513 = _900;
        14:
            _1513 = _911;
        default:
            _1513 = _914;
        endcase
    end
    assign _1514 = _1513 ^ _1509;
    assign _4150 = _4141 & _1514;
    assign _4148 = _4136 & _1293;
    assign _4146 = _4131 & _1127;
    assign _838 = _486[62:62];
    assign _837 = _835 == _2375;
    assign _839 = _837 & _838;
    assign _843 = _839 & f_tx_last;
    assign _844 = ~ _843;
    assign _835 = _486[61:58];
    always @* begin
        case (_835)
        0:
            _915 = _844;
        1:
            _915 = _849;
        2:
            _915 = _853;
        3:
            _915 = _857;
        4:
            _915 = f_tx_empty;
        5:
            _915 = _861;
        6:
            _915 = f_flag6;
        7:
            _915 = _878;
        8:
            _915 = _883;
        9:
            _915 = _886;
        10:
            _915 = _889;
        11:
            _915 = _892;
        12:
            _915 = _897;
        13:
            _915 = _900;
        14:
            _915 = _911;
        default:
            _915 = _914;
        endcase
    end
    assign _916 = _915 ^ _838;
    assign _4145 = _4127 & _916;
    assign _4147 = _4145 | _4146;
    assign _4149 = _4147 | _4148;
    assign _4151 = _4149 | _4150;
    assign _4166 = _4151 ? _4165 : _4158;
    assign _4167 = _4166 == f_pf_loc;
    assign _4168 = ~ _4167;
    assign _4144 = ~ f_pf_on;
    assign _4169 = _4144 | _4168;
    assign _4139 = _4138 == _1566;
    assign _4140 = ~ _4139;
    assign _4141 = f_valid3 & _4140;
    assign _4134 = _4133 == _1566;
    assign _4135 = ~ _4134;
    assign _4136 = f_valid2 & _4135;
    assign _4129 = _4128 == _1566;
    assign _4130 = ~ _4129;
    assign _4131 = f_valid1 & _4130;
    assign _149 = host_start_loc;
    assign _4138 = _991[110:105];
    assign _4133 = _985[110:105];
    assign _4128 = _979[110:105];
    assign _1335 = f_chgmask2 & f_multi_eff;
    assign _1337 = _1335 == _1591;
    assign _1328 = _1280 == _1412;
    assign _1324 = _1280 == _1541;
    assign _1325 = _1324 & _1305;
    assign _1322 = _1193 == _1276;
    assign _1326 = _1322 | _1325;
    assign _1329 = _1192 ? _1328 : _1326;
    assign _1319 = _949[3:0];
    assign _1321 = _1319 == _2375;
    assign _1330 = _1321 | _1329;
    assign _1317 = _1280 == _1412;
    assign _1313 = _1280 == _1541;
    assign _1314 = _1313 & _1305;
    assign _1311 = _1193 == _1276;
    assign _1315 = _1311 | _1314;
    assign _1318 = _1192 ? _1317 : _1315;
    assign _1309 = _1260 == _1412;
    assign _1304 = { _1430,
                     f_adjage2 };
    assign _1305 = _1190 < _1304;
    assign _1299 = _1260 == _1541;
    assign _1306 = _1299 & _1305;
    assign _1297 = _1193 == _1257;
    assign _1307 = _1297 | _1306;
    assign _1310 = _1192 ? _1309 : _1307;
    assign _1296 = _985[104:103];
    always @* begin
        case (_1296)
        0:
            _1331 = vdd;
        1:
            _1331 = _1310;
        2:
            _1331 = _1318;
        default:
            _1331 = _1330;
        endcase
    end
    assign _1295 = ~ _922;
    assign _1332 = _1295 | _1331;
    assign _1288 = _985[62:62];
    assign _1287 = _1285 == _2375;
    assign _1289 = _1287 & _1288;
    assign _1290 = _1289 & f_tx_last;
    assign _1291 = ~ _1290;
    assign _1285 = _985[61:58];
    always @* begin
        case (_1285)
        0:
            _1292 = _1291;
        1:
            _1292 = _849;
        2:
            _1292 = _853;
        3:
            _1292 = _857;
        4:
            _1292 = f_tx_empty;
        5:
            _1292 = _861;
        6:
            _1292 = f_flag6;
        7:
            _1292 = _878;
        8:
            _1292 = _883;
        9:
            _1292 = _886;
        10:
            _1292 = _889;
        11:
            _1292 = _892;
        12:
            _1292 = _897;
        13:
            _1292 = _900;
        14:
            _1292 = _911;
        default:
            _1292 = _914;
        endcase
    end
    assign _1293 = _1292 ^ _1288;
    assign _1280 = _985[57:42];
    assign _1282 = _1280 == _1412;
    assign _1270 = f_shadow2[89:74];
    assign _1268 = _260[89:74];
    assign _1267 = _478[89:74];
    assign _1265 = f_beat_r == _2918;
    assign _1266 = f_in_fetch & _1265;
    assign _1269 = _1266 ? _1268 : _1267;
    assign _1271 = _545 ? _1270 : _1269;
    assign _1272 = { gnd,
                     _1271 };
    assign _1273 = _1272 + _1253;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _1276 <= _1496;
        else
            _1276 <= _1273;
    end
    assign _1277 = _1276 < _1193;
    assign _1278 = ~ _1277;
    assign _1260 = _985[41:26];
    assign _1262 = _1260 == _1541;
    assign _1253 = { _1473,
                     _1252 };
    assign _1203 = f_shadow2[73:58];
    assign _1198 = _260[73:58];
    assign _1197 = _478[73:58];
    assign _1195 = f_beat_r == _2918;
    assign _1196 = f_in_fetch & _1195;
    assign _1199 = _1196 ? _1198 : _1197;
    assign _1204 = _545 ? _1203 : _1199;
    assign _1205 = { gnd,
                     _1204 };
    assign _1254 = _1205 + _1253;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _1257 <= _1496;
        else
            _1257 <= _1254;
    end
    assign _1193 = { gnd,
                     _1190 };
    assign _1258 = _1193 < _1257;
    assign _1259 = ~ _1258;
    assign _1263 = _1259 | _1262;
    assign _1279 = _1263 & _1278;
    assign _1189 = _985[25:24];
    always @* begin
        case (_1189)
        0:
            _1190 = f_clk0;
        1:
            _1190 = _529;
        2:
            _1190 = _532;
        default:
            _1190 = _532;
        endcase
    end
    assign _1192 = _1190 == _1412;
    assign _1283 = _1192 ? _1282 : _1279;
    assign _1183 = f_changed_all & f_chgmask2;
    assign _1185 = _1183 == _1591;
    assign _1186 = ~ _1185;
    assign _1182 = f_chgmask2 == _1591;
    assign _1187 = _1182 | _1186;
    assign _1176 = _985[7:0];
    assign _1174 = _985[15:8];
    assign _1175 = _493 ^ _1174;
    assign _1177 = _1175 & _1176;
    assign _1179 = _1177 == _1591;
    assign _1180 = f_valid2 & _1179;
    assign _1188 = _1180 & _1187;
    assign _1284 = _1188 & _1283;
    assign _1294 = _1284 & _1293;
    assign _1333 = _1294 & _1332;
    assign _1334 = f_in_eval & _1333;
    assign _1338 = _1334 & _1337;
    assign f_fire2 = _1338 & _1006;
    assign _1342 = f_fire2 ? _1583 : _3023;
    assign _1005 = f_policy == _1582;
    assign f_valid3 = _991[111:111];
    assign _995 = f_valid3 ? f_chgmask3 : _1591;
    assign f_valid2 = _985[111:111];
    assign _989 = f_valid2 ? f_chgmask2 : _1591;
    assign _983 = f_valid1 ? f_chgmask1 : _1591;
    assign _977 = f_valid0 ? f_chgmask0 : _1591;
    assign _978 = f_watch | _977;
    assign _984 = _978 | _983;
    assign _990 = _984 | _989;
    assign f_relevant = _990 | _995;
    assign _997 = f_multi_eff & f_relevant;
    assign _999 = _997 == _1591;
    assign _1000 = ~ _999;
    assign f_amb_now = f_in_eval & _1000;
    assign _1002 = ~ f_amb_now;
    assign _1006 = _1002 | _1005;
    assign _969 = f_changed & f_chg_now;
    assign _4176 = f_changed & f_chg_now;
    assign _4177 = _968 | _4176;
    assign _4173 = _470 == _1583;
    assign _4175 = _4173 ? _1591 : _968;
    assign _4172 = _470 == _1582;
    assign _4178 = _4172 ? _4177 : _4175;
    assign _4180 = _2947 ? _1591 : _4178;
    assign _150 = _4180;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _968 <= _1591;
        else
            _968 <= _150;
    end
    assign f_multi_eff = _968 | _969;
    assign _1169 = f_chgmask1 & f_multi_eff;
    assign _1171 = _1169 == _1591;
    assign _1162 = _1114 == _1412;
    assign _1158 = _1114 == _1541;
    assign _1159 = _1158 & _1139;
    assign _1156 = _1027 == _1110;
    assign _1160 = _1156 | _1159;
    assign _1163 = _1026 ? _1162 : _1160;
    assign _947 = 16'b1010110011100001;
    assign _4185 = _949[10:10];
    assign _4184 = _949[12:12];
    assign _4186 = _4184 ^ _4185;
    assign _4183 = _949[13:13];
    assign _4187 = _4183 ^ _4186;
    assign _4182 = _949[15:15];
    assign _4188 = _4182 ^ _4187;
    assign _4181 = _949[14:0];
    assign _4189 = { _4181,
                     _4188 };
    assign _151 = _4189;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _949 <= _947;
        else
            _949 <= _151;
    end
    assign _1153 = _949[3:0];
    assign _1155 = _1153 == _2375;
    assign _1164 = _1155 | _1163;
    assign _1151 = _1114 == _1412;
    assign _1147 = _1114 == _1541;
    assign _1148 = _1147 & _1139;
    assign _1145 = _1027 == _1110;
    assign _1149 = _1145 | _1148;
    assign _1152 = _1026 ? _1151 : _1149;
    assign _1143 = _1094 == _1412;
    assign _1138 = { _1430,
                     f_adjage1 };
    assign _1139 = _1024 < _1138;
    assign _1133 = _1094 == _1541;
    assign _1140 = _1133 & _1139;
    assign _1131 = _1027 == _1091;
    assign _1141 = _1131 | _1140;
    assign _1144 = _1026 ? _1143 : _1141;
    assign _1130 = _979[104:103];
    always @* begin
        case (_1130)
        0:
            _1165 = vdd;
        1:
            _1165 = _1144;
        2:
            _1165 = _1152;
        default:
            _1165 = _1164;
        endcase
    end
    assign _153 = host_role;
    assign _4190 = _2947 ? _153 : _920;
    assign _154 = _4190;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _920 <= _3826;
        else
            _920 <= _154;
    end
    assign _922 = _920 == _1583;
    assign _1129 = ~ _922;
    assign _1166 = _1129 | _1165;
    assign _4194 = _2632 ? _2869 : _4192;
    assign _4192 = _2598 ? _2869 : _914;
    assign _4195 = _1836 ? _4194 : _4192;
    assign _4197 = _2583 ? _1415 : _4195;
    assign _4199 = _2581 ? _1415 : _4197;
    assign _155 = _4199;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _914 <= _1415;
        else
            _914 <= _155;
    end
    assign _4697 = _4218[7:0];
    assign _4698 = _4697 == _4496;
    assign _4663 = _4218[7:0];
    assign _4664 = _4663 + _4496;
    assign _4665 = { _1591,
                     _4664 };
    assign _4659 = 16'b1010000000000001;
    assign _4657 = _4651[15:1];
    assign _4658 = { _1415,
                     _4657 };
    assign _4660 = _4658 ^ _4659;
    assign _4654 = _4651[15:1];
    assign _4655 = { _1415,
                     _4654 };
    assign _4647 = _4641[15:1];
    assign _4648 = { _1415,
                     _4647 };
    assign _4650 = _4648 ^ _4659;
    assign _4644 = _4641[15:1];
    assign _4645 = { _1415,
                     _4644 };
    assign _4637 = _4631[15:1];
    assign _4638 = { _1415,
                     _4637 };
    assign _4640 = _4638 ^ _4659;
    assign _4634 = _4631[15:1];
    assign _4635 = { _1415,
                     _4634 };
    assign _4627 = _4621[15:1];
    assign _4628 = { _1415,
                     _4627 };
    assign _4630 = _4628 ^ _4659;
    assign _4624 = _4621[15:1];
    assign _4625 = { _1415,
                     _4624 };
    assign _4617 = _4611[15:1];
    assign _4618 = { _1415,
                     _4617 };
    assign _4620 = _4618 ^ _4659;
    assign _4614 = _4611[15:1];
    assign _4615 = { _1415,
                     _4614 };
    assign _4607 = _4601[15:1];
    assign _4608 = { _1415,
                     _4607 };
    assign _4610 = _4608 ^ _4659;
    assign _4604 = _4601[15:1];
    assign _4605 = { _1415,
                     _4604 };
    assign _4597 = _4591[15:1];
    assign _4598 = { _1415,
                     _4597 };
    assign _4600 = _4598 ^ _4659;
    assign _4594 = _4591[15:1];
    assign _4595 = { _1415,
                     _4594 };
    assign _4587 = _4581[15:1];
    assign _4588 = { _1415,
                     _4587 };
    assign _4590 = _4588 ^ _4659;
    assign _4584 = _4581[15:1];
    assign _4585 = { _1415,
                     _4584 };
    assign _4580 = { _1591,
                     _4496 };
    assign _4581 = _4218 ^ _4580;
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
    assign _4652 = _4651[0:0];
    assign _4661 = _4652 ? _4660 : _4655;
    assign _4575 = 8'b00000111;
    assign _4572 = _4567[6:0];
    assign _4574 = { _4572,
                     _1415 };
    assign _4576 = _4574 ^ _4575;
    assign _4569 = _4567[6:0];
    assign _4571 = { _4569,
                     _1415 };
    assign _4562 = _4557[6:0];
    assign _4564 = { _4562,
                     _1415 };
    assign _4566 = _4564 ^ _4575;
    assign _4559 = _4557[6:0];
    assign _4561 = { _4559,
                     _1415 };
    assign _4552 = _4547[6:0];
    assign _4554 = { _4552,
                     _1415 };
    assign _4556 = _4554 ^ _4575;
    assign _4549 = _4547[6:0];
    assign _4551 = { _4549,
                     _1415 };
    assign _4542 = _4537[6:0];
    assign _4544 = { _4542,
                     _1415 };
    assign _4546 = _4544 ^ _4575;
    assign _4539 = _4537[6:0];
    assign _4541 = { _4539,
                     _1415 };
    assign _4532 = _4527[6:0];
    assign _4534 = { _4532,
                     _1415 };
    assign _4536 = _4534 ^ _4575;
    assign _4529 = _4527[6:0];
    assign _4531 = { _4529,
                     _1415 };
    assign _4522 = _4517[6:0];
    assign _4524 = { _4522,
                     _1415 };
    assign _4526 = _4524 ^ _4575;
    assign _4519 = _4517[6:0];
    assign _4521 = { _4519,
                     _1415 };
    assign _4512 = _4507[6:0];
    assign _4514 = { _4512,
                     _1415 };
    assign _4516 = _4514 ^ _4575;
    assign _4509 = _4507[6:0];
    assign _4511 = { _4509,
                     _1415 };
    assign _4502 = _4497[6:0];
    assign _4504 = { _4502,
                     _1415 };
    assign _4506 = _4504 ^ _4575;
    assign _4499 = _4497[6:0];
    assign _4501 = { _4499,
                     _1415 };
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _4495 <= _1591;
        else
            _4495 <= _4492;
    end
    assign _4221 = _161[2:2];
    assign _4496 = _4221 ? _4495 : f_eng_d;
    assign _4220 = _4218[7:0];
    assign _4497 = _4220 ^ _4496;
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
    assign _4568 = _4567[7:7];
    assign _4577 = _4568 ? _4576 : _4571;
    assign _4578 = { _1591,
                     _4577 };
    assign _4214 = _4200 == _1583;
    assign _4217 = _4214 ? _1412 : _1541;
    assign _4669 = _4200 == _3826;
    assign _4671 = _4669 ? _1541 : _4217;
    assign _4667 = _4209 ? _4666 : _2489;
    assign _4672 = _4203 ? _4671 : _4667;
    assign _156 = _4672;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _2489 <= _1541;
        else
            _2489 <= _156;
    end
    assign _4688 = _4209 ? _1415 : _4212;
    assign _4684 = f_w_rx_pin[2:2];
    assign _4682 = f_w_rx_op == _3826;
    assign _4683 = _1558 & _4682;
    assign _4685 = _4683 & _4684;
    assign _4680 = _4679 | _306;
    assign _4686 = _4680 | _4685;
    assign _4690 = _4686 ? _2869 : _4688;
    assign _4692 = _4203 ? _1415 : _4690;
    assign _157 = _4692;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _4212 <= _1415;
        else
            _4212 <= _157;
    end
    assign _4218 = _4212 ? _4217 : _2489;
    always @* begin
        case (_4200)
        0:
            _4666 = _4218;
        1:
            _4666 = _4578;
        2:
            _4666 = _4661;
        default:
            _4666 = _4665;
        endcase
    end
    assign _4696 = _4666 == _1541;
    assign _4694 = _4200 == _3023;
    assign _4699 = _4694 ? _4698 : _4696;
    assign _4205 = f_act_en & _2830;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _4208 <= _1415;
        else
            _4208 <= _4205;
    end
    assign _4204 = _161[2:2];
    assign _4209 = _4204 ? _4208 : f_eng_push;
    assign _4700 = _4209 ? _4699 : _910;
    assign _4200 = _161[1:0];
    assign _4202 = _4200 == _3826;
    assign _4203 = _2947 | _4202;
    assign _4702 = _4203 ? _1415 : _4700;
    assign _158 = _4702;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _910 <= _1415;
        else
            _910 <= _158;
    end
    assign _4709 = _4708 ^ _165;
    assign _4710 = _4709 & _163;
    assign _4712 = _4710 == _1541;
    assign _4703 = ~ _328;
    assign _4713 = _4703 & _4712;
    assign _4715 = _4713 ? _2869 : _907;
    assign _4716 = _1845 ? _4715 : _907;
    assign _4717 = _2632 ? _907 : _4716;
    assign _4718 = _1836 ? _4717 : _907;
    assign _4720 = _2583 ? _1415 : _4718;
    assign _4722 = _2581 ? _1415 : _4720;
    assign _159 = _4722;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _907 <= _1415;
        else
            _907 <= _159;
    end
    assign _161 = host_crc_cfg;
    assign _901 = _161[1:0];
    assign _903 = _901 == _3826;
    assign _904 = ~ _903;
    assign _911 = _904 ? _910 : _907;
    assign _163 = host_lane1_sync_mask;
    assign _165 = host_lane1_sync;
    assign _4760 = g_crc[31:16];
    assign _4761 = _4760 ^ _165;
    assign _4762 = _4761 & _163;
    assign _4764 = _4762 == _1541;
    assign _4735 = _2623 == _4734;
    assign _4736 = ~ _4735;
    assign _4738 = _4729 ? _4737 : g_crc_bad;
    assign _4739 = _1845 ? _4738 : g_crc_bad;
    assign _4740 = _2632 ? g_crc_bad : _4739;
    assign _4741 = _1836 ? _4740 : g_crc_bad;
    assign _4743 = _2583 ? _1415 : _4741;
    assign _166 = _4743;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            g_crc_bad <= _1415;
        else
            g_crc_bad <= _166;
    end
    assign _4737 = g_crc_bad | _4736;
    assign _4754 = ~ _4737;
    assign _4752 = 6'b000001;
    assign _4753 = g_left == _4752;
    assign _4755 = _4753 ? _4754 : _900;
    assign _4756 = _4729 ? _4755 : _900;
    assign _4757 = _1845 ? _4756 : _900;
    assign _4758 = _2632 ? _900 : _4757;
    assign _4759 = _1836 ? _4758 : _900;
    assign _4747 = ~ _2581;
    assign _4745 = ~ _2583;
    assign _4744 = g_rx_push & _328;
    assign _4746 = _4744 & _4745;
    assign _4748 = _4746 & _4747;
    assign _167 = _4748;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            g_resid_chk <= _1415;
        else
            g_resid_chk <= _167;
    end
    assign _4765 = g_resid_chk ? _4764 : _4759;
    assign _4767 = _2583 ? _1415 : _4765;
    assign _4769 = _2581 ? _1415 : _4767;
    assign _168 = _4769;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _900 <= _1415;
        else
            _900 <= _168;
    end
    assign _4773 = _2571 ? _2869 : _4771;
    assign _4771 = _2537 ? _2869 : _892;
    assign _4774 = _2171 ? _4773 : _4771;
    assign _4776 = _2522 ? _1415 : _4774;
    assign _4778 = _2520 ? _1415 : _4776;
    assign _169 = _4778;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _892 <= _1415;
        else
            _892 <= _169;
    end
    assign _4785 = _4784 ^ _174;
    assign _4786 = _4785 & _172;
    assign _4788 = _4786 == _1541;
    assign _4779 = ~ _384;
    assign _4789 = _4779 & _4788;
    assign _4791 = _4789 ? _2869 : _889;
    assign _4792 = _2180 ? _4791 : _889;
    assign _4793 = _2571 ? _889 : _4792;
    assign _4794 = _2171 ? _4793 : _889;
    assign _4796 = _2522 ? _1415 : _4794;
    assign _4798 = _2520 ? _1415 : _4796;
    assign _170 = _4798;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _889 <= _1415;
        else
            _889 <= _170;
    end
    assign _172 = host_lane0_sync_mask;
    assign _174 = host_lane0_sync;
    assign _4836 = g_crc_0[31:16];
    assign _4837 = _4836 ^ _174;
    assign _4838 = _4837 & _172;
    assign _4840 = _4838 == _1541;
    assign _4811 = _2562 == _4810;
    assign _4812 = ~ _4811;
    assign _4814 = _4805 ? _4813 : g_crc_bad_0;
    assign _4815 = _2180 ? _4814 : g_crc_bad_0;
    assign _4816 = _2571 ? g_crc_bad_0 : _4815;
    assign _4817 = _2171 ? _4816 : g_crc_bad_0;
    assign _4819 = _2522 ? _1415 : _4817;
    assign _175 = _4819;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            g_crc_bad_0 <= _1415;
        else
            g_crc_bad_0 <= _175;
    end
    assign _4813 = g_crc_bad_0 | _4812;
    assign _4830 = ~ _4813;
    assign _4829 = g_left_0 == _4752;
    assign _4831 = _4829 ? _4830 : _886;
    assign _4832 = _4805 ? _4831 : _886;
    assign _4833 = _2180 ? _4832 : _886;
    assign _4834 = _2571 ? _886 : _4833;
    assign _4835 = _2171 ? _4834 : _886;
    assign _4823 = ~ _2520;
    assign _4821 = ~ _2522;
    assign _4820 = g_rx_push_0 & _384;
    assign _4822 = _4820 & _4821;
    assign _4824 = _4822 & _4823;
    assign _176 = _4824;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            g_resid_chk_0 <= _1415;
        else
            g_resid_chk_0 <= _176;
    end
    assign _4841 = g_resid_chk_0 ? _4840 : _4835;
    assign _4843 = _2522 ? _1415 : _4841;
    assign _4845 = _2520 ? _1415 : _4843;
    assign _177 = _4845;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _886 <= _1415;
        else
            _886 <= _177;
    end
    assign _179 = host_match_addr;
    assign _877 = f_rx_sr[7:1];
    assign _878 = _877 == _179;
    assign _875 = f_rx_sr[7:7];
    assign _873 = f_rx_sr[6:6];
    assign _871 = f_rx_sr[5:5];
    assign _869 = f_rx_sr[4:4];
    assign _867 = f_rx_sr[3:3];
    assign _865 = f_rx_sr[2:2];
    assign _863 = f_rx_sr[1:1];
    assign _862 = f_rx_sr[0:0];
    assign _864 = _862 ^ _863;
    assign _866 = _864 ^ _865;
    assign _868 = _866 ^ _867;
    assign _870 = _868 ^ _869;
    assign _872 = _870 ^ _871;
    assign _874 = _872 ^ _873;
    assign f_flag6 = _874 ^ _875;
    assign _860 = 6'b100000;
    assign _4883 = f_rx_used + _4752;
    assign _4881 = f_rx_used - _4752;
    assign _4884 = _3612 ? _4883 : _4881;
    assign _4877 = f_rx_rc - _4752;
    assign _4878 = _3626 ? _4877 : f_rx_rc;
    assign _4873 = ~ _306;
    assign _4867 = ~ f_eng_push;
    assign _4868 = _4679 & _4867;
    assign _4856 = _4679 & f_eng_push;
    assign _4855 = _4854 | _4679;
    assign _4857 = _2767 ? _4856 : _4855;
    assign _4850 = ~ _2767;
    assign _4851 = _4850 & _4679;
    assign _4858 = f_eng_wait ? _4857 : _4851;
    assign _4847 = ~ f_eng_push;
    assign _4846 = ~ f_eng_wait;
    assign _4848 = _4846 & _4847;
    assign _4849 = _306 | _4848;
    assign _4860 = _4849 ? _1415 : _4858;
    assign _180 = _4860;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _4854 <= _1415;
        else
            _4854 <= _180;
    end
    assign _4869 = _4854 | _4868;
    assign _4866 = f_eng_wait & _2767;
    assign _4870 = _4866 & _4869;
    assign _4863 = ~ f_eng_push;
    assign _4864 = _4863 | _2767;
    assign _4675 = f_w_rx_pin[1:1];
    assign _4673 = ~ f_entry_now;
    assign _4674 = _2740 & _4673;
    assign _4676 = _4674 & _4675;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _4679 <= _1415;
        else
            _4679 <= _4676;
    end
    assign _4861 = ~ f_eng_wait;
    assign _4862 = _4861 & _4679;
    assign _4865 = _4862 & _4864;
    assign _4871 = _4865 | _4870;
    assign _181 = _4871;
    assign _4874 = _181 & _4873;
    assign _4872 = ~ _304;
    assign _4875 = _4872 | _4874;
    assign _4886 = _4875 ? _4885 : _4878;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _4889 <= _1946;
        else
            _4889 <= _4886;
    end
    assign f_rx_rc = _4889;
    assign _3608 = f_rx_rc == _1946;
    assign _3625 = ~ _3608;
    assign _184 = host_rx_pop;
    assign _3626 = _184 & _3625;
    assign _3611 = ~ _306;
    assign _3609 = ~ _861;
    assign _4896 = ~ _4895;
    assign _4892 = f_eng_wait | f_eng_push;
    assign _4890 = _2677 | _2680;
    assign _4891 = _2645 | _4890;
    assign _4893 = _4891 | _4892;
    assign _4897 = _4893 & _4896;
    assign f_rx_push = _4897;
    assign _3610 = f_rx_push & _3609;
    assign _3612 = _3610 & _3611;
    assign _4879 = _3612 ^ _3626;
    assign _4885 = _4879 ? _4884 : f_rx_used;
    assign _4898 = _306 ? _4878 : _4885;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _4901 <= _1946;
        else
            _4901 <= _4898;
    end
    assign f_rx_used = _4901;
    assign _861 = f_rx_used == _860;
    assign _857 = f_rx_sr[0:0];
    assign _4921 = f_tx_sr[7:1];
    assign _4922 = { vdd,
                     _4921 };
    assign _4917 = f_tx_sr[7:4];
    assign _4918 = { _2299,
                     _4917 };
    assign _4914 = f_tx_sr[7:2];
    assign _4915 = { _3023,
                     _4914 };
    assign _4911 = f_tx_sr[7:1];
    assign _4912 = { vdd,
                     _4911 };
    assign _3888 = f_w_rx_pin[1:0];
    assign _3886 = f_w_rx_op == _3826;
    assign _3889 = _3886 ? _3888 : _3826;
    always @* begin
        case (_3889)
        0:
            _4920 = _4912;
        1:
            _4920 = _4915;
        2:
            _4920 = _4918;
        default:
            _4920 = _1589;
        endcase
    end
    assign _4923 = f_entry_now ? _4922 : _4920;
    assign _4909 = _4492[7:7];
    assign _4908 = _4492[6:6];
    assign _4907 = _4492[5:5];
    assign _4906 = _4492[4:4];
    assign _4905 = _4492[3:3];
    assign _4904 = _4492[2:2];
    assign _4903 = _4492[1:1];
    assign _4902 = _4492[0:0];
    assign _4910 = { _4902,
                     _4903,
                     _4904,
                     _4905,
                     _4906,
                     _4907,
                     _4908,
                     _4909 };
    assign _4492 = f_tx_empty ? _1589 : _4490;
    always @* begin
        case (f_a_tx_op)
        0:
            _4924 = f_tx_sr;
        1:
            _4924 = _4492;
        2:
            _4924 = _4910;
        default:
            _4924 = _4923;
        endcase
    end
    assign _4925 = f_act_en ? _4924 : f_tx_sr;
    assign _187 = _4925;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            f_tx_sr <= _1591;
        else
            f_tx_sr <= _187;
    end
    assign _853 = f_tx_sr[0:0];
    assign _189 = host_cnt_b;
    assign _4938 = _847 + _2670;
    assign _191 = host_cnt_a;
    assign _193 = host_cnt_updown;
    assign _4939 = _193 ? _4938 : _191;
    assign _4936 = _847 - _2670;
    assign _4932 = _2822[30:29];
    assign _4931 = _584[30:29];
    assign _4933 = _1949 ? _4932 : _4931;
    assign _4929 = _991[99:98];
    assign _4928 = _985[99:98];
    assign _4927 = _979[99:98];
    assign _4926 = _486[99:98];
    always @* begin
        case (f_winner)
        0:
            _4930 = _4926;
        1:
            _4930 = _4927;
        2:
            _4930 = _4928;
        default:
            _4930 = _4929;
        endcase
    end
    assign _4934 = f_entry_now ? _4933 : _4930;
    always @* begin
        case (_4934)
        0:
            _4940 = _847;
        1:
            _4940 = _4936;
        2:
            _4940 = _4939;
        default:
            _4940 = _189;
        endcase
    end
    assign _4941 = f_act_en ? _4940 : _847;
    assign _194 = _4941;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _847 <= _1591;
        else
            _847 <= _194;
    end
    assign _849 = _847 == _1591;
    assign f_tx_head_mark = _4489[8:8];
    assign _4948 = ~ f_tx_empty;
    assign _4950 = _4948 & f_tx_head_mark;
    assign _4945 = f_a_tx_op == _1583;
    assign _4943 = f_a_tx_op == _1582;
    assign _4946 = _4943 | _4945;
    assign _4947 = f_act_en & _4946;
    assign _4951 = _4947 ? _4950 : f_tx_last;
    assign _195 = _4951;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            f_tx_last <= _1415;
        else
            f_tx_last <= _195;
    end
    assign _1122 = _979[62:62];
    assign _1121 = _1119 == _2375;
    assign _1123 = _1121 & _1122;
    assign _1124 = _1123 & f_tx_last;
    assign _1125 = ~ _1124;
    assign _1119 = _979[61:58];
    always @* begin
        case (_1119)
        0:
            _1126 = _1125;
        1:
            _1126 = _849;
        2:
            _1126 = _853;
        3:
            _1126 = _857;
        4:
            _1126 = f_tx_empty;
        5:
            _1126 = _861;
        6:
            _1126 = f_flag6;
        7:
            _1126 = _878;
        8:
            _1126 = _883;
        9:
            _1126 = _886;
        10:
            _1126 = _889;
        11:
            _1126 = _892;
        12:
            _1126 = _897;
        13:
            _1126 = _900;
        14:
            _1126 = _911;
        default:
            _1126 = _914;
        endcase
    end
    assign _1127 = _1126 ^ _1122;
    assign _1114 = _979[57:42];
    assign _1116 = _1114 == _1412;
    assign _1104 = f_shadow1[105:90];
    assign _1102 = _260[105:90];
    assign _1101 = _481[105:90];
    assign _1099 = f_beat_r == _2541;
    assign _1100 = f_in_fetch & _1099;
    assign _1103 = _1100 ? _1102 : _1101;
    assign _1105 = _545 ? _1104 : _1103;
    assign _1106 = { gnd,
                     _1105 };
    assign _1107 = _1106 + _1087;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _1110 <= _1496;
        else
            _1110 <= _1107;
    end
    assign _1111 = _1110 < _1027;
    assign _1112 = ~ _1111;
    assign _1094 = _979[41:26];
    assign _1096 = _1094 == _1541;
    assign _1087 = { _1473,
                     _1086 };
    assign _1037 = f_shadow1[89:74];
    assign _1032 = _260[89:74];
    assign _1031 = _481[89:74];
    assign _1029 = f_beat_r == _2541;
    assign _1030 = f_in_fetch & _1029;
    assign _1033 = _1030 ? _1032 : _1031;
    assign _1038 = _545 ? _1037 : _1033;
    assign _1039 = { gnd,
                     _1038 };
    assign _1088 = _1039 + _1087;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _1091 <= _1496;
        else
            _1091 <= _1088;
    end
    assign _1027 = { gnd,
                     _1024 };
    assign _1092 = _1027 < _1091;
    assign _1093 = ~ _1092;
    assign _1097 = _1093 | _1096;
    assign _1113 = _1097 & _1112;
    assign _4974 = { _1430,
                     _4973 };
    assign _4968 = _532 + _6261;
    assign _4964 = _532 == _1412;
    assign _4965 = ~ _4964;
    assign _4966 = f_tick & _4965;
    assign _4969 = _4966 ? _4968 : _532;
    assign _4961 = f_a_rst[2:2];
    assign _4962 = f_act_en & _4961;
    assign _4975 = _4962 ? _4974 : _4969;
    assign _4977 = _2947 ? _1541 : _4975;
    assign _196 = _4977;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _532 <= _1541;
        else
            _532 <= _196;
    end
    assign _1391 = _1361[0:0];
    assign _1393 = _1391 ? _795 : _1423;
    assign _1388 = _1361[1:1];
    assign _1390 = _1388 ? _769 : _1423;
    assign _1394 = _1390 < _1393;
    assign _1395 = _1394 ? _1393 : _1390;
    assign _1383 = _1361[2:2];
    assign _1385 = _1383 ? _741 : _1423;
    assign _1380 = _1361[3:3];
    assign _1382 = _1380 ? _715 : _1423;
    assign _1386 = _1382 < _1385;
    assign _1387 = _1386 ? _1385 : _1382;
    assign _1396 = _1387 < _1395;
    assign _1397 = _1396 ? _1395 : _1387;
    assign _1373 = _1361[4:4];
    assign _1375 = _1373 ? _685 : _1423;
    assign _1370 = _1361[5:5];
    assign _1372 = _1370 ? _659 : _1423;
    assign _1376 = _1372 < _1375;
    assign _1377 = _1376 ? _1375 : _1372;
    assign _1365 = _1361[6:6];
    assign _1367 = _1365 ? _631 : _1423;
    assign _4978 = f_pf_got[1:0];
    assign _4980 = _4978 == _3023;
    assign _4981 = f_pf_infl & _4980;
    assign _4982 = _4981 ? _260 : f_shadow3;
    assign _197 = _4982;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            f_shadow3 <= _474;
        else
            f_shadow3 <= _197;
    end
    assign _1359 = f_pf_infl ? _260 : f_shadow3;
    assign _1360 = _1359[39:32];
    assign _1351 = _260[39:32];
    assign _1350 = _475[39:32];
    assign _1348 = f_beat_r == _2542;
    assign _1349 = f_in_fetch & _1348;
    assign _1352 = _1349 ? _1351 : _1350;
    assign _1361 = _545 ? _1360 : _1352;
    assign _1362 = _1361[7:7];
    assign _1364 = _1362 ? _605 : _1423;
    assign _1368 = _1364 < _1367;
    assign _1369 = _1368 ? _1367 : _1364;
    assign _1378 = _1369 < _1377;
    assign _1379 = _1378 ? _1377 : _1369;
    assign _1398 = _1379 < _1397;
    assign _1399 = _1398 ? _1397 : _1379;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            f_adjage3 <= _1423;
        else
            f_adjage3 <= _1399;
    end
    assign _1244 = _1214[0:0];
    assign _1246 = _1244 ? _795 : _1423;
    assign _1241 = _1214[1:1];
    assign _1243 = _1241 ? _769 : _1423;
    assign _1247 = _1243 < _1246;
    assign _1248 = _1247 ? _1246 : _1243;
    assign _1236 = _1214[2:2];
    assign _1238 = _1236 ? _741 : _1423;
    assign _1233 = _1214[3:3];
    assign _1235 = _1233 ? _715 : _1423;
    assign _1239 = _1235 < _1238;
    assign _1240 = _1239 ? _1238 : _1235;
    assign _1249 = _1240 < _1248;
    assign _1250 = _1249 ? _1248 : _1240;
    assign _1226 = _1214[4:4];
    assign _1228 = _1226 ? _685 : _1423;
    assign _1223 = _1214[5:5];
    assign _1225 = _1223 ? _659 : _1423;
    assign _1229 = _1225 < _1228;
    assign _1230 = _1229 ? _1228 : _1225;
    assign _1218 = _1214[6:6];
    assign _1220 = _1218 ? _631 : _1423;
    assign _1213 = f_shadow2[55:48];
    assign _1211 = _260[55:48];
    assign _4983 = f_pf_got[1:0];
    assign _4985 = _4983 == _1583;
    assign _4986 = f_pf_infl & _4985;
    assign _4987 = _4986 ? _260 : f_shadow2;
    assign _198 = _4987;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            f_shadow2 <= _474;
        else
            f_shadow2 <= _198;
    end
    assign _4990 = f_beat_r == _2918;
    assign _4991 = _4990 ? _260 : _478;
    assign _4992 = _545 ? f_shadow2 : _4991;
    assign _4988 = _470 == _1582;
    assign _4993 = _4988 ? _4992 : _478;
    assign _199 = _4993;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _478 <= _474;
        else
            _478 <= _199;
    end
    assign _1210 = _478[55:48];
    assign _1208 = f_beat_r == _2918;
    assign _1209 = f_in_fetch & _1208;
    assign _1212 = _1209 ? _1211 : _1210;
    assign _1214 = _545 ? _1213 : _1212;
    assign _1215 = _1214[7:7];
    assign _1217 = _1215 ? _605 : _1423;
    assign _1221 = _1217 < _1220;
    assign _1222 = _1221 ? _1220 : _1217;
    assign _1231 = _1222 < _1230;
    assign _1232 = _1231 ? _1230 : _1222;
    assign _1251 = _1232 < _1250;
    assign _1252 = _1251 ? _1250 : _1232;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            f_adjage2 <= _1423;
        else
            f_adjage2 <= _1252;
    end
    assign _1078 = _1048[0:0];
    assign _1080 = _1078 ? _795 : _1423;
    assign _1075 = _1048[1:1];
    assign _1077 = _1075 ? _769 : _1423;
    assign _1081 = _1077 < _1080;
    assign _1082 = _1081 ? _1080 : _1077;
    assign _1070 = _1048[2:2];
    assign _1072 = _1070 ? _741 : _1423;
    assign _1067 = _1048[3:3];
    assign _1069 = _1067 ? _715 : _1423;
    assign _1073 = _1069 < _1072;
    assign _1074 = _1073 ? _1072 : _1069;
    assign _1083 = _1074 < _1082;
    assign _1084 = _1083 ? _1082 : _1074;
    assign _1060 = _1048[4:4];
    assign _1062 = _1060 ? _685 : _1423;
    assign _1057 = _1048[5:5];
    assign _1059 = _1057 ? _659 : _1423;
    assign _1063 = _1059 < _1062;
    assign _1064 = _1063 ? _1062 : _1059;
    assign _1052 = _1048[6:6];
    assign _1054 = _1052 ? _631 : _1423;
    assign _1047 = f_shadow1[71:64];
    assign _1045 = _260[71:64];
    assign _4994 = f_pf_got[1:0];
    assign _4996 = _4994 == _1582;
    assign _4997 = f_pf_infl & _4996;
    assign _4998 = _4997 ? _260 : f_shadow1;
    assign _200 = _4998;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            f_shadow1 <= _474;
        else
            f_shadow1 <= _200;
    end
    assign _5001 = f_beat_r == _2541;
    assign _5002 = _5001 ? _260 : _481;
    assign _5003 = _545 ? f_shadow1 : _5002;
    assign _4999 = _470 == _1582;
    assign _5004 = _4999 ? _5003 : _481;
    assign _201 = _5004;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _481 <= _474;
        else
            _481 <= _201;
    end
    assign _1044 = _481[71:64];
    assign _1042 = f_beat_r == _2541;
    assign _1043 = f_in_fetch & _1042;
    assign _1046 = _1043 ? _1045 : _1044;
    assign _1048 = _545 ? _1047 : _1046;
    assign _1049 = _1048[7:7];
    assign _1051 = _1049 ? _605 : _1423;
    assign _1055 = _1051 < _1054;
    assign _1056 = _1055 ? _1054 : _1051;
    assign _1065 = _1056 < _1064;
    assign _1066 = _1065 ? _1064 : _1056;
    assign _1085 = _1066 < _1084;
    assign _1086 = _1085 ? _1084 : _1066;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            f_adjage1 <= _1423;
        else
            f_adjage1 <= _1086;
    end
    assign _793 = { _3826,
                    f_tick };
    assign _790 = f_tage0 + _2572;
    assign _5006 = _470 == _1583;
    assign _5008 = _5006 ? _1423 : f_tage0;
    assign _5005 = _470 == _1582;
    assign _5009 = _5005 ? _794 : _5008;
    assign _202 = _5009;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            f_tage0 <= _1423;
        else
            f_tage0 <= _202;
    end
    assign _785 = f_tage0 == _2912;
    assign _786 = ~ _785;
    assign _780 = f_changed[0:0];
    assign _787 = _780 & _786;
    assign _788 = _787 & f_tick;
    assign _791 = _788 ? _790 : f_tage0;
    assign _777 = f_changed[0:0];
    assign _778 = ~ _777;
    assign _776 = f_chg_now[0:0];
    assign _779 = _776 & _778;
    assign _794 = _779 ? _793 : _791;
    assign _773 = f_changed_all[0:0];
    assign _774 = f_in_fetch & _773;
    assign _795 = _774 ? _794 : _1423;
    assign _771 = _566[0:0];
    assign _796 = _771 ? _795 : _1423;
    assign _767 = { _3826,
                    f_tick };
    assign _764 = f_tage1 + _2572;
    assign _5011 = _470 == _1583;
    assign _5013 = _5011 ? _1423 : f_tage1;
    assign _5010 = _470 == _1582;
    assign _5014 = _5010 ? _768 : _5013;
    assign _203 = _5014;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            f_tage1 <= _1423;
        else
            f_tage1 <= _203;
    end
    assign _759 = f_tage1 == _2912;
    assign _760 = ~ _759;
    assign _754 = f_changed[1:1];
    assign _761 = _754 & _760;
    assign _762 = _761 & f_tick;
    assign _765 = _762 ? _764 : f_tage1;
    assign _751 = f_changed[1:1];
    assign _752 = ~ _751;
    assign _750 = f_chg_now[1:1];
    assign _753 = _750 & _752;
    assign _768 = _753 ? _767 : _765;
    assign _747 = f_changed_all[1:1];
    assign _748 = f_in_fetch & _747;
    assign _769 = _748 ? _768 : _1423;
    assign _745 = _566[1:1];
    assign _770 = _745 ? _769 : _1423;
    assign _797 = _770 < _796;
    assign _798 = _797 ? _796 : _770;
    assign _739 = { _3826,
                    f_tick };
    assign _736 = f_tage2 + _2572;
    assign _5016 = _470 == _1583;
    assign _5018 = _5016 ? _1423 : f_tage2;
    assign _5015 = _470 == _1582;
    assign _5019 = _5015 ? _740 : _5018;
    assign _204 = _5019;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            f_tage2 <= _1423;
        else
            f_tage2 <= _204;
    end
    assign _731 = f_tage2 == _2912;
    assign _732 = ~ _731;
    assign _726 = f_changed[2:2];
    assign _733 = _726 & _732;
    assign _734 = _733 & f_tick;
    assign _737 = _734 ? _736 : f_tage2;
    assign _723 = f_changed[2:2];
    assign _724 = ~ _723;
    assign _722 = f_chg_now[2:2];
    assign _725 = _722 & _724;
    assign _740 = _725 ? _739 : _737;
    assign _719 = f_changed_all[2:2];
    assign _720 = f_in_fetch & _719;
    assign _741 = _720 ? _740 : _1423;
    assign _717 = _566[2:2];
    assign _742 = _717 ? _741 : _1423;
    assign _713 = { _3826,
                    f_tick };
    assign _710 = f_tage3 + _2572;
    assign _5021 = _470 == _1583;
    assign _5023 = _5021 ? _1423 : f_tage3;
    assign _5020 = _470 == _1582;
    assign _5024 = _5020 ? _714 : _5023;
    assign _205 = _5024;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            f_tage3 <= _1423;
        else
            f_tage3 <= _205;
    end
    assign _705 = f_tage3 == _2912;
    assign _706 = ~ _705;
    assign _700 = f_changed[3:3];
    assign _707 = _700 & _706;
    assign _708 = _707 & f_tick;
    assign _711 = _708 ? _710 : f_tage3;
    assign _697 = f_changed[3:3];
    assign _698 = ~ _697;
    assign _696 = f_chg_now[3:3];
    assign _699 = _696 & _698;
    assign _714 = _699 ? _713 : _711;
    assign _693 = f_changed_all[3:3];
    assign _694 = f_in_fetch & _693;
    assign _715 = _694 ? _714 : _1423;
    assign _691 = _566[3:3];
    assign _716 = _691 ? _715 : _1423;
    assign _743 = _716 < _742;
    assign _744 = _743 ? _742 : _716;
    assign _799 = _744 < _798;
    assign _800 = _799 ? _798 : _744;
    assign _683 = { _3826,
                    f_tick };
    assign _680 = f_tage4 + _2572;
    assign _5026 = _470 == _1583;
    assign _5028 = _5026 ? _1423 : f_tage4;
    assign _5025 = _470 == _1582;
    assign _5029 = _5025 ? _684 : _5028;
    assign _206 = _5029;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            f_tage4 <= _1423;
        else
            f_tage4 <= _206;
    end
    assign _675 = f_tage4 == _2912;
    assign _676 = ~ _675;
    assign _670 = f_changed[4:4];
    assign _677 = _670 & _676;
    assign _678 = _677 & f_tick;
    assign _681 = _678 ? _680 : f_tage4;
    assign _667 = f_changed[4:4];
    assign _668 = ~ _667;
    assign _666 = f_chg_now[4:4];
    assign _669 = _666 & _668;
    assign _684 = _669 ? _683 : _681;
    assign _663 = f_changed_all[4:4];
    assign _664 = f_in_fetch & _663;
    assign _685 = _664 ? _684 : _1423;
    assign _661 = _566[4:4];
    assign _686 = _661 ? _685 : _1423;
    assign _657 = { _3826,
                    f_tick };
    assign _654 = f_tage5 + _2572;
    assign _5031 = _470 == _1583;
    assign _5033 = _5031 ? _1423 : f_tage5;
    assign _5030 = _470 == _1582;
    assign _5034 = _5030 ? _658 : _5033;
    assign _207 = _5034;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            f_tage5 <= _1423;
        else
            f_tage5 <= _207;
    end
    assign _649 = f_tage5 == _2912;
    assign _650 = ~ _649;
    assign _644 = f_changed[5:5];
    assign _651 = _644 & _650;
    assign _652 = _651 & f_tick;
    assign _655 = _652 ? _654 : f_tage5;
    assign _641 = f_changed[5:5];
    assign _642 = ~ _641;
    assign _640 = f_chg_now[5:5];
    assign _643 = _640 & _642;
    assign _658 = _643 ? _657 : _655;
    assign _637 = f_changed_all[5:5];
    assign _638 = f_in_fetch & _637;
    assign _659 = _638 ? _658 : _1423;
    assign _635 = _566[5:5];
    assign _660 = _635 ? _659 : _1423;
    assign _687 = _660 < _686;
    assign _688 = _687 ? _686 : _660;
    assign _629 = { _3826,
                    f_tick };
    assign _626 = f_tage6 + _2572;
    assign _5036 = _470 == _1583;
    assign _5038 = _5036 ? _1423 : f_tage6;
    assign _5035 = _470 == _1582;
    assign _5039 = _5035 ? _630 : _5038;
    assign _208 = _5039;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            f_tage6 <= _1423;
        else
            f_tage6 <= _208;
    end
    assign _621 = f_tage6 == _2912;
    assign _622 = ~ _621;
    assign _616 = f_changed[6:6];
    assign _623 = _616 & _622;
    assign _624 = _623 & f_tick;
    assign _627 = _624 ? _626 : f_tage6;
    assign _613 = f_changed[6:6];
    assign _614 = ~ _613;
    assign _612 = f_chg_now[6:6];
    assign _615 = _612 & _614;
    assign _630 = _615 ? _629 : _627;
    assign _609 = f_changed_all[6:6];
    assign _610 = f_in_fetch & _609;
    assign _631 = _610 ? _630 : _1423;
    assign _607 = _566[6:6];
    assign _632 = _607 ? _631 : _1423;
    assign _603 = { _3826,
                    f_tick };
    assign _600 = f_tage7 + _2572;
    assign _5041 = _470 == _1583;
    assign _5043 = _5041 ? _1423 : f_tage7;
    assign _5040 = _470 == _1582;
    assign _5044 = _5040 ? _604 : _5043;
    assign _209 = _5044;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            f_tage7 <= _1423;
        else
            f_tage7 <= _209;
    end
    assign _581 = f_tage7 == _2912;
    assign _582 = ~ _581;
    assign _576 = f_changed[7:7];
    assign _583 = _576 & _582;
    assign _598 = _583 & f_tick;
    assign _601 = _598 ? _600 : f_tage7;
    assign _573 = f_changed[7:7];
    assign _574 = ~ _573;
    assign _572 = f_chg_now[7:7];
    assign _575 = _572 & _574;
    assign _604 = _575 ? _603 : _601;
    assign _569 = f_changed_all[7:7];
    assign _570 = f_in_fetch & _569;
    assign _605 = _570 ? _604 : _1423;
    assign _565 = f_shadow0[87:80];
    assign _563 = _260[87:80];
    assign _5051 = f_shadow0[63:0];
    assign _5050 = _484[63:0];
    assign _5052 = _2728 ? _5051 : _5050;
    assign _5049 = f_shadow0[127:64];
    assign _5053 = { _5049,
                     _5052 };
    assign _5047 = f_beat_r == _2572;
    assign _5048 = _5047 ? _260 : _484;
    assign _5054 = _545 ? _5053 : _5048;
    assign _5045 = _470 == _1582;
    assign _5055 = _5045 ? _5054 : _484;
    assign _210 = _5055;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _484 <= _474;
        else
            _484 <= _210;
    end
    assign _562 = _484[87:80];
    assign _560 = f_beat_r == _2572;
    assign _561 = f_in_fetch & _560;
    assign _564 = _561 ? _563 : _562;
    assign _566 = _545 ? _565 : _564;
    assign _567 = _566[7:7];
    assign _606 = _567 ? _605 : _1423;
    assign _633 = _606 < _632;
    assign _634 = _633 ? _632 : _606;
    assign _689 = _634 < _688;
    assign _690 = _689 ? _688 : _634;
    assign _801 = _690 < _800;
    assign _802 = _801 ? _800 : _690;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            f_adjage0 <= _1423;
        else
            f_adjage0 <= _802;
    end
    always @* begin
        case (f_winner)
        0:
            _4971 = f_adjage0;
        1:
            _4971 = f_adjage1;
        2:
            _4971 = f_adjage2;
        default:
            _4971 = f_adjage3;
        endcase
    end
    assign _4973 = f_entry_now ? _1423 : _4971;
    assign _6209 = { _1430,
                     _4973 };
    assign _6206 = _529 + _6261;
    assign _6202 = _529 == _1412;
    assign _6203 = ~ _6202;
    assign _595 = 9'b111111111;
    assign _596 = _588 == _595;
    assign _593 = 6'b111111;
    assign _592 = _588[5:0];
    assign _594 = _592 == _593;
    assign _587 = 9'b000000000;
    assign _5056 = 9'b000000001;
    assign _5057 = _588 + _5056;
    assign _5059 = _2947 ? _587 : _5057;
    assign _211 = _5059;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _588 <= _587;
        else
            _588 <= _211;
    end
    assign _589 = _588[2:0];
    assign _591 = _589 == _2912;
    assign _585 = _584[63:62];
    always @* begin
        case (_585)
        0:
            f_tick = vdd;
        1:
            f_tick = _591;
        2:
            f_tick = _594;
        default:
            f_tick = _596;
        endcase
    end
    assign _6204 = f_tick & _6203;
    assign _6207 = _6204 ? _6206 : _529;
    assign _5065 = f_pf_got + _2572;
    assign _5066 = f_pf_infl ? _5065 : f_pf_got;
    assign _5068 = _4170 ? _1423 : _5066;
    assign _5069 = _5063 ? _1423 : _5068;
    assign _212 = _5069;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            f_pf_got <= _1423;
        else
            f_pf_got <= _212;
    end
    assign _6194 = f_pf_got[1:0];
    assign _6196 = _6194 == _3826;
    assign _6183 = _1949 & f_fetch_rd;
    assign _2459 = f_pf_n[2:2];
    assign _2460 = ~ _2459;
    assign _2454 = ~ _2444;
    assign _2451 = f_pkt_tx_req1 | _2432;
    assign _2452 = ~ _2451;
    assign _2448 = f_pkt_tx_req0 | _2406;
    assign _2449 = ~ _2448;
    assign _6179 = f_pkt_gh & _5391;
    assign _6177 = f_pkt_g1 & _2432;
    assign _2402 = ~ _2401;
    assign _2397 = ~ _2396;
    assign _6159 = ~ _416;
    assign _6160 = _421 & _6159;
    assign _6161 = _6160 | _2218;
    assign _6164 = _6161 ? _1582 : _1583;
    assign _6152 = ~ _2240;
    assign _6153 = _2232 & _6152;
    assign _6154 = _883 | _6153;
    assign _6155 = _6154 | _6144;
    assign _6157 = _6155 ? _1583 : _6151;
    assign _6138 = g_run_0 + _2572;
    assign _6135 = g_run_0 + _2572;
    assign _6131 = vdd == g_last_0;
    assign _6129 = g_run_0 == _1423;
    assign _6130 = ~ _6129;
    assign _6132 = _6130 & _6131;
    assign _6136 = _6132 ? _6135 : _2572;
    assign _6127 = _398 == _1583;
    assign _6139 = _6127 ? _6138 : _6136;
    assign _6140 = _6139 == _222;
    assign _6121 = g_run_0 + _2572;
    assign _6117 = gnd == g_last_0;
    assign _6115 = g_run_0 == _1423;
    assign _6116 = ~ _6115;
    assign _6118 = _6116 & _6117;
    assign _6122 = _6118 ? _6121 : _2572;
    assign _6113 = _398 == _1583;
    assign _6124 = _6113 ? _1423 : _6122;
    assign _6125 = _6124 == _222;
    assign _6141 = _2562 ? _6140 : _6125;
    assign _6142 = _2174 & _6141;
    assign _6143 = ~ _6142;
    assign _6109 = g_left_0 == _4752;
    assign _6107 = g_left_0 == _1946;
    assign _6110 = _4805 ? _6109 : _6107;
    assign _6102 = g_cnt_0 + _6261;
    assign _6103 = _6102 == _2193;
    assign _6100 = g_cnt_0 == _2193;
    assign _6104 = _2195 ? _6103 : _6100;
    assign _6098 = ~ _2571;
    assign _6099 = _2171 & _6098;
    assign _6105 = _6099 & _6104;
    assign _6111 = _6105 & _6110;
    assign _6144 = _6111 & _6143;
    assign _6146 = _6144 ? _3023 : _6097;
    assign _6148 = _2571 ? _3826 : _6146;
    assign _6094 = _2240 ? _6092 : _3023;
    assign _6088 = _2018 & _2016;
    assign _6090 = _6088 ? _1583 : g_mode_0;
    assign _6092 = _2220 ? _1583 : _6090;
    assign _6095 = _2232 ? _6094 : _6092;
    assign _5100 = _2240 ? _5099 : _5072;
    assign _5101 = _2232 ? _5100 : _5072;
    assign _213 = _5101;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _5072 <= _1415;
        else
            _5072 <= _213;
    end
    assign _5113 = ~ _5099;
    assign _5111 = ~ f_lane0_out;
    assign _5112 = _5099 ? f_lane0_out : _5111;
    always @* begin
        case (_412)
        0:
            _5114 = _5099;
        1:
            _5114 = _5112;
        2:
            _5114 = _5113;
        default:
            _5114 = _5099;
        endcase
    end
    assign _5115 = _2240 ? _5114 : _2869;
    assign _5116 = _2232 ? _5115 : f_lane0_out;
    assign _5108 = ~ _2231;
    assign _5105 = _412 == _1583;
    assign _5102 = ~ _421;
    assign _5103 = _1996 & _5102;
    assign _5106 = _5103 & _5105;
    assign _5107 = _5106 & _2170;
    assign _5109 = _5107 & _5108;
    assign _5117 = _5109 ? _5072 : _5116;
    assign _5119 = _2537 ? _2869 : _5117;
    assign _5121 = _2215 ? _2869 : _5119;
    assign _5123 = _2522 ? _2869 : _5121;
    assign _5125 = _2520 ? _2869 : _5123;
    assign _214 = _5125;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _214;
    end
    assign _2535 = _2009 == f_lane0_out;
    assign _2536 = ~ _2535;
    assign _2529 = _412 == _1583;
    assign _2530 = ~ _2529;
    assign _2526 = ~ _416;
    assign _216 = host_lane0_readback;
    assign _2523 = ~ _421;
    assign _2524 = _1996 & _2523;
    assign _2525 = _2524 & _216;
    assign _2527 = _2525 & _2526;
    assign _2531 = _2527 & _2530;
    assign _2532 = _2531 & _2170;
    assign _2537 = _2532 & _2536;
    assign _6097 = _2537 ? _3826 : _6095;
    assign _2148 = _2142 == _1541;
    assign _2145 = _2063 == _2142;
    assign _2136 = _410[15:2];
    assign _2137 = { _3826,
                     _2136 };
    assign _2133 = _410[15:1];
    assign _2134 = { _1415,
                     _2133 };
    assign _2138 = _2134 + _2137;
    assign _2130 = _410[15:1];
    assign _2131 = { _1415,
                     _2130 };
    assign _2128 = _421 & _2020;
    assign _2139 = _2128 ? _2138 : _2131;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _2142 <= _1541;
        else
            _2142 <= _2139;
    end
    assign _2143 = g_ph_0 == _2142;
    assign _2127 = ~ _2126;
    assign _2144 = _2127 & _2143;
    assign _2119 = ~ g_hoff_0;
    assign _2096 = _2093[17:0];
    assign _2092 = 19'b0000000000000000000;
    assign _2090 = _2030 + _2032;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _2093 <= _2092;
        else
            _2093 <= _2090;
    end
    assign _2094 = _2093[18:18];
    assign _2095 = ~ _2094;
    assign _2097 = { _2095,
                     _2096 };
    assign _2088 = _2080[17:0];
    assign _2086 = _2080[18:18];
    assign _2087 = ~ _2086;
    assign _2089 = { _2087,
                     _2088 };
    assign _2098 = _2089 < _2097;
    assign _2083 = _2080[17:0];
    assign _2078 = ~ _2058;
    assign _2077 = ~ _2076;
    assign _2079 = _2077 & _2078;
    assign _2073 = { gnd,
                     g_ph_0 };
    assign _2066 = g_ph_0 == _1541;
    assign _2067 = { _2066,
                     _2066 };
    assign _2068 = { _2067,
                     _2067 };
    assign _2069 = { _2068,
                     _2068 };
    assign _2070 = { _2069,
                     _2069 };
    assign _2071 = { _2070,
                     _2066 };
    assign _2064 = { gnd,
                     _2063 };
    assign _2072 = _2064 | _2071;
    assign _2057 = ~ _2056;
    assign _6084 = ~ g_hoff_0;
    assign _6081 = _2018 & _2016;
    assign _6082 = _6081 & _2020;
    assign _6083 = _6082 ? _2056 : g_hoff_0;
    assign _2122 = _2106 < g_ph_0;
    assign _2123 = ~ _2122;
    assign _2063 = g_ph_0 - _6261;
    assign _6067 = g_ph_0 + _6261;
    assign _6068 = _2126 ? _6067 : g_ph_0;
    assign _6069 = _2120 ? _2063 : _6068;
    assign _6071 = _2023 ? _1541 : _6069;
    assign _6073 = _6071 + _6261;
    assign _5157 = _5153 == _1496;
    assign _5149 = { gnd,
                     _410 };
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _5152 <= _1496;
        else
            _5152 <= _5149;
    end
    assign _5144 = 17'b00000000000000001;
    assign _5143 = { gnd,
                     _410 };
    assign _5145 = _5143 - _5144;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _5148 <= _1496;
        else
            _5148 <= _5145;
    end
    assign _218 = host_lane0_div_frac;
    assign _5161 = { gnd,
                     _218 };
    assign _5163 = _5162[7:0];
    assign _5164 = _5159 ? _5163 : _5134;
    assign _5165 = _5131 ? _5164 : _5134;
    assign _5167 = _2522 ? _1591 : _5165;
    assign _219 = _5167;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _5134 <= _1591;
        else
            _5134 <= _219;
    end
    assign _5160 = { gnd,
                     _5134 };
    assign _5162 = _5160 + _5161;
    assign _5168 = _5162[8:8];
    assign _5169 = _5159 ? _5168 : g_extra;
    assign _5170 = _5131 ? _5169 : g_extra;
    assign _5172 = _2522 ? _1415 : _5170;
    assign _220 = _5172;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            g_extra <= _1415;
        else
            g_extra <= _220;
    end
    assign _5153 = g_extra ? _5152 : _5148;
    assign _5139 = { gnd,
                     g_ph_0 };
    assign _5154 = _5139 == _5153;
    assign _5137 = ~ _2126;
    assign _5136 = ~ _2120;
    assign _5138 = _5136 & _5137;
    assign _5155 = _5138 & _5154;
    assign _5158 = _2023 ? _5157 : _5155;
    assign _5135 = ~ _416;
    assign _5159 = _5135 & _5158;
    assign _6075 = _5159 ? _1541 : _6073;
    assign _5130 = ~ _416;
    assign _6064 = ~ _2282;
    assign _6057 = _2401 ? _2869 : _2396;
    assign _2842 = ~ _2841;
    assign _2835 = g_bitpos_0 == _1423;
    assign _222 = host_lane0_stuff_len;
    assign _6046 = g_run_0 + _2572;
    assign _6047 = _2562 ? _6046 : _1423;
    assign _6042 = g_run_0 + _2572;
    assign _6038 = _2562 == g_last_0;
    assign _6036 = g_run_0 == _1423;
    assign _6037 = ~ _6036;
    assign _6039 = _6037 & _6038;
    assign _6043 = _6039 ? _6042 : _2572;
    assign _6034 = _398 == _1583;
    assign _6048 = _6034 ? _6047 : _6043;
    assign _6049 = _2571 ? _6032 : _6048;
    assign _6028 = g_run_0 + _2572;
    assign _6029 = _5099 ? _6028 : _1423;
    assign _6024 = g_run_0 + _2572;
    assign _6020 = _5099 == g_last_0;
    assign _6018 = g_run_0 == _1423;
    assign _6019 = ~ _6018;
    assign _6021 = _6019 & _6020;
    assign _6025 = _6021 ? _6024 : _2572;
    assign _6016 = _398 == _1583;
    assign _6030 = _6016 ? _6029 : _6025;
    assign _5188 = _5187 ? _5185 : g_lim;
    assign _5189 = g_len_cap ? _5188 : g_lim;
    assign _223 = _5189;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            g_lim <= _1591;
        else
            g_lim <= _223;
    end
    assign _2192 = { _1591,
                     g_lim };
    assign _225 = host_lane0_frame_bits;
    assign _4783 = g_sr[14:0];
    assign _4784 = { _4783,
                     _2562 };
    assign _5190 = _2180 ? _4784 : g_sr;
    assign _5191 = _2571 ? g_sr : _5190;
    assign _5192 = _2171 ? _5191 : g_sr;
    assign _5194 = _2522 ? _1541 : _5192;
    assign _226 = _5194;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            g_sr <= _1541;
        else
            g_sr <= _226;
    end
    assign _5180 = g_sr[3:0];
    assign _228 = host_lane0_len_max;
    assign _5181 = _228 < _5180;
    assign _5182 = _5181 ? _228 : _5180;
    assign _5184 = { _1415,
                     _5182,
                     _1423 };
    assign _5178 = { _3826,
                     _375 };
    assign _5185 = _5178 + _5184;
    assign _5186 = { _1591,
                     _5185 };
    assign _5187 = _5186 < _225;
    assign _5215 = _5187 ? _2869 : g_len_known;
    assign _5201 = g_cnt_0[5:0];
    assign _5202 = _5201 == _382;
    assign _5197 = g_cnt_0[15:6];
    assign _5199 = _5197 == _1427;
    assign _5195 = ~ _384;
    assign _230 = host_lane0_len_en;
    assign _5196 = _230 & _5195;
    assign _5200 = _5196 & _5199;
    assign _5203 = _5200 & _5202;
    assign _5205 = _5203 ? _2869 : g_len_cap;
    assign _5206 = _2195 ? _5205 : g_len_cap;
    assign _5207 = _2180 ? _5206 : g_len_cap;
    assign _5208 = _2571 ? g_len_cap : _5207;
    assign _5209 = _2171 ? _5208 : g_len_cap;
    assign _5211 = g_len_cap ? _1415 : _5209;
    assign _5213 = _2522 ? _1415 : _5211;
    assign _231 = _5213;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            g_len_cap <= _1415;
        else
            g_len_cap <= _231;
    end
    assign _5216 = g_len_cap ? _5215 : g_len_known;
    assign _5218 = _2522 ? _1415 : _5216;
    assign _232 = _5218;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            g_len_known <= _1415;
        else
            g_len_known <= _232;
    end
    assign _2193 = g_len_known ? _2192 : _225;
    assign _6008 = g_cnt_0 + _6261;
    assign _6009 = _2195 ? _6008 : _6006;
    assign _6010 = _2180 ? _6009 : _6006;
    assign _5983 = _2571 ? _5982 : _2562;
    assign _5096 = _5088[7:7];
    assign _5095 = _5088[6:6];
    assign _5094 = _5088[5:5];
    assign _5093 = _5088[4:4];
    assign _5092 = _5088[3:3];
    assign _5091 = _5088[2:2];
    assign _5090 = _5088[1:1];
    assign _5086 = _5078[7:7];
    assign _5085 = _5078[6:6];
    assign _5084 = _5078[5:5];
    assign _5083 = _5078[4:4];
    assign _5082 = _5078[3:3];
    assign _5081 = _5078[2:2];
    assign _5080 = _5078[1:1];
    assign _5227 = f_pkt_g0 & f_pkt_tx_req0;
    assign _5229 = _5226 ? _1415 : _5227;
    assign _5231 = _5224 ? _1415 : _5229;
    assign _233 = _5231;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _2401 <= _1415;
        else
            _2401 <= _233;
    end
    assign _5235 = _2401 ? _2516 : _5234;
    assign _234 = _5235;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _5234 <= _1591;
        else
            _5234 <= _234;
    end
    assign _235 = _5234;
    assign _5073 = ~ _421;
    assign _5074 = _423 & _5073;
    assign _5075 = _5074 ? _235 : _4490;
    assign _236 = _2396;
    assign _2840 = ~ _236;
    assign _5884 = _370 + _4752;
    assign _5882 = _370 - _4752;
    assign _5885 = _4295 ? _5884 : _5882;
    assign _2647 = _370 == _860;
    assign _4294 = ~ _2647;
    assign _4291 = ~ _368;
    assign _238 = host_tx_push;
    assign _4292 = _238 & _4291;
    assign _5878 = _5484 ? _2677 : _1415;
    assign _2678 = _350 & _364;
    assign _2679 = ~ _2678;
    assign _1918 = ~ g_rx_push;
    assign _1912 = g_bitpos + _2572;
    assign _1907 = ~ _1844;
    assign g_tx_bit = _1897 & _1905;
    assign _1908 = g_tx_bit & _1907;
    assign _1909 = _1908 & g_data_left;
    assign _1910 = _1869 | _1909;
    assign _1913 = _1910 ? _1912 : g_bitpos;
    assign _1915 = _1913 == _1423;
    assign _1916 = ~ _1915;
    assign _1881 = _1880 & _364;
    assign _1917 = _1881 & _1916;
    assign _1919 = _1917 & _1918;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _1922 <= _1415;
        else
            _1922 <= _1919;
    end
    assign _1874 = g_bitpos == _2912;
    assign _1865 = g_cnt[5:0];
    assign _1866 = _1865 < _254;
    assign _1867 = ~ _1866;
    assign _1861 = g_cnt[15:6];
    assign _1863 = _1861 == _1427;
    assign _1864 = ~ _1863;
    assign _1868 = _1864 | _1867;
    assign _5866 = ~ _360;
    assign _5867 = _364 & _5866;
    assign _5868 = _5867 | _1883;
    assign _5871 = _5868 ? _1582 : _1583;
    assign _5859 = ~ _1905;
    assign _5860 = _1897 & _5859;
    assign _5861 = _897 | _5860;
    assign _5862 = _5861 | _5851;
    assign _5864 = _5862 ? _1583 : _5858;
    assign _5845 = g_run + _2572;
    assign _5842 = g_run + _2572;
    assign _5838 = vdd == g_last;
    assign _5836 = g_run == _1423;
    assign _5837 = ~ _5836;
    assign _5839 = _5837 & _5838;
    assign _5843 = _5839 ? _5842 : _2572;
    assign _5834 = _342 == _1583;
    assign _5846 = _5834 ? _5845 : _5843;
    assign _5847 = _5846 == _246;
    assign _5828 = g_run + _2572;
    assign _5824 = gnd == g_last;
    assign _5822 = g_run == _1423;
    assign _5823 = ~ _5822;
    assign _5825 = _5823 & _5824;
    assign _5829 = _5825 ? _5828 : _2572;
    assign _5820 = _342 == _1583;
    assign _5831 = _5820 ? _1423 : _5829;
    assign _5832 = _5831 == _246;
    assign _5848 = _2623 ? _5847 : _5832;
    assign _5849 = _1839 & _5848;
    assign _5850 = ~ _5849;
    assign _5816 = g_left == _4752;
    assign _5814 = g_left == _1946;
    assign _5817 = _4729 ? _5816 : _5814;
    assign _5809 = g_cnt + _6261;
    assign _5810 = _5809 == _1858;
    assign _5807 = g_cnt == _1858;
    assign _5811 = _1860 ? _5810 : _5807;
    assign _5805 = ~ _2632;
    assign _5806 = _1836 & _5805;
    assign _5812 = _5806 & _5811;
    assign _5818 = _5812 & _5817;
    assign _5851 = _5818 & _5850;
    assign _5853 = _5851 ? _3023 : _5804;
    assign _5855 = _2632 ? _3826 : _5853;
    assign _5801 = _1905 ? _5799 : _3023;
    assign _5795 = _1680 & _1678;
    assign _5797 = _5795 ? _1583 : g_mode;
    assign _5799 = _1885 ? _1583 : _5797;
    assign _5802 = _1897 ? _5801 : _5799;
    assign _5266 = _1905 ? _5265 : _5238;
    assign _5267 = _1897 ? _5266 : _5238;
    assign _239 = _5267;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _5238 <= _1415;
        else
            _5238 <= _239;
    end
    assign _5279 = ~ _5265;
    assign _5277 = ~ f_lane1_out;
    assign _5278 = _5265 ? f_lane1_out : _5277;
    always @* begin
        case (_358)
        0:
            _5280 = _5265;
        1:
            _5280 = _5278;
        2:
            _5280 = _5279;
        default:
            _5280 = _5265;
        endcase
    end
    assign _5281 = _1905 ? _5280 : _2869;
    assign _5282 = _1897 ? _5281 : f_lane1_out;
    assign _5274 = ~ _1896;
    assign _5271 = _358 == _1583;
    assign _5268 = ~ _364;
    assign _5269 = _1658 & _5268;
    assign _5272 = _5269 & _5271;
    assign _5273 = _5272 & _1835;
    assign _5275 = _5273 & _5274;
    assign _5283 = _5275 ? _5238 : _5282;
    assign _5285 = _2598 ? _2869 : _5283;
    assign _5287 = _1880 ? _2869 : _5285;
    assign _5289 = _2583 ? _2869 : _5287;
    assign _5291 = _2581 ? _2869 : _5289;
    assign _240 = _5291;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _240;
    end
    assign _2596 = _1671 == f_lane1_out;
    assign _2597 = ~ _2596;
    assign _1813 = _1807 == _1541;
    assign _1810 = _1728 == _1807;
    assign _1801 = _354[15:2];
    assign _1802 = { _3826,
                     _1801 };
    assign _1798 = _354[15:1];
    assign _1799 = { _1415,
                     _1798 };
    assign _1803 = _1799 + _1802;
    assign _1795 = _354[15:1];
    assign _1796 = { _1415,
                     _1795 };
    assign _1793 = _364 & _1682;
    assign _1804 = _1793 ? _1803 : _1796;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _1807 <= _1541;
        else
            _1807 <= _1804;
    end
    assign _1808 = g_ph == _1807;
    assign _1792 = ~ _1791;
    assign _1809 = _1792 & _1808;
    assign _1784 = ~ g_hoff;
    assign _1761 = _1758[17:0];
    assign _1755 = _1692 + _1694;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _1758 <= _2092;
        else
            _1758 <= _1755;
    end
    assign _1759 = _1758[18:18];
    assign _1760 = ~ _1759;
    assign _1762 = { _1760,
                     _1761 };
    assign _1753 = _1745[17:0];
    assign _1751 = _1745[18:18];
    assign _1752 = ~ _1751;
    assign _1754 = { _1752,
                     _1753 };
    assign _1763 = _1754 < _1762;
    assign _1748 = _1745[17:0];
    assign _1743 = ~ _1723;
    assign _1742 = ~ _1741;
    assign _1744 = _1742 & _1743;
    assign _1738 = { gnd,
                     g_ph };
    assign _1731 = g_ph == _1541;
    assign _1732 = { _1731,
                     _1731 };
    assign _1733 = { _1732,
                     _1732 };
    assign _1734 = { _1733,
                     _1733 };
    assign _1735 = { _1734,
                     _1734 };
    assign _1736 = { _1735,
                     _1731 };
    assign _1729 = { gnd,
                     _1728 };
    assign _1737 = _1729 | _1736;
    assign _1722 = ~ _1721;
    assign _5791 = ~ g_hoff;
    assign _5788 = _1680 & _1678;
    assign _5789 = _5788 & _1682;
    assign _5790 = _5789 ? _1721 : g_hoff;
    assign _1787 = _1771 < g_ph;
    assign _1788 = ~ _1787;
    assign _1728 = g_ph - _6261;
    assign _5774 = g_ph + _6261;
    assign _5775 = _1791 ? _5774 : g_ph;
    assign _5776 = _1785 ? _1728 : _5775;
    assign _5778 = _1685 ? _1541 : _5776;
    assign _5780 = _5778 + _6261;
    assign _5323 = _5319 == _1496;
    assign _5315 = { gnd,
                     _354 };
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _5318 <= _1496;
        else
            _5318 <= _5315;
    end
    assign _5309 = { gnd,
                     _354 };
    assign _5311 = _5309 - _5144;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _5314 <= _1496;
        else
            _5314 <= _5311;
    end
    assign _242 = host_lane1_div_frac;
    assign _5327 = { gnd,
                     _242 };
    assign _5329 = _5328[7:0];
    assign _5330 = _5325 ? _5329 : _5300;
    assign _5331 = _5297 ? _5330 : _5300;
    assign _5333 = _2583 ? _1591 : _5331;
    assign _243 = _5333;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _5300 <= _1591;
        else
            _5300 <= _243;
    end
    assign _5326 = { gnd,
                     _5300 };
    assign _5328 = _5326 + _5327;
    assign _5334 = _5328[8:8];
    assign _5335 = _5325 ? _5334 : g_extra_0;
    assign _5336 = _5297 ? _5335 : g_extra_0;
    assign _5338 = _2583 ? _1415 : _5336;
    assign _244 = _5338;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            g_extra_0 <= _1415;
        else
            g_extra_0 <= _244;
    end
    assign _5319 = g_extra_0 ? _5318 : _5314;
    assign _5305 = { gnd,
                     g_ph };
    assign _5320 = _5305 == _5319;
    assign _5303 = ~ _1791;
    assign _5302 = ~ _1785;
    assign _5304 = _5302 & _5303;
    assign _5321 = _5304 & _5320;
    assign _5324 = _1685 ? _5323 : _5321;
    assign _5301 = ~ _360;
    assign _5325 = _5301 & _5324;
    assign _5782 = _5325 ? _1541 : _5780;
    assign _5296 = ~ _360;
    assign _5771 = ~ _1986;
    assign _5764 = _2427 ? _2869 : _2422;
    assign _2858 = ~ _2857;
    assign _2851 = g_bitpos == _1423;
    assign _246 = host_lane1_stuff_len;
    assign _5753 = g_run + _2572;
    assign _5754 = _2623 ? _5753 : _1423;
    assign _5749 = g_run + _2572;
    assign _5745 = _2623 == g_last;
    assign _5743 = g_run == _1423;
    assign _5744 = ~ _5743;
    assign _5746 = _5744 & _5745;
    assign _5750 = _5746 ? _5749 : _2572;
    assign _5741 = _342 == _1583;
    assign _5755 = _5741 ? _5754 : _5750;
    assign _5756 = _2632 ? _5739 : _5755;
    assign _5735 = g_run + _2572;
    assign _5736 = _5265 ? _5735 : _1423;
    assign _5731 = g_run + _2572;
    assign _5727 = _5265 == g_last;
    assign _5725 = g_run == _1423;
    assign _5726 = ~ _5725;
    assign _5728 = _5726 & _5727;
    assign _5732 = _5728 ? _5731 : _2572;
    assign _5723 = _342 == _1583;
    assign _5737 = _5723 ? _5736 : _5732;
    assign _5354 = _5353 ? _5351 : g_lim_0;
    assign _5355 = g_len_cap_0 ? _5354 : g_lim_0;
    assign _247 = _5355;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            g_lim_0 <= _1591;
        else
            g_lim_0 <= _247;
    end
    assign _1857 = { _1591,
                     g_lim_0 };
    assign _249 = host_lane1_frame_bits;
    assign _4707 = g_sr_0[14:0];
    assign _4708 = { _4707,
                     _2623 };
    assign _5356 = _1845 ? _4708 : g_sr_0;
    assign _5357 = _2632 ? g_sr_0 : _5356;
    assign _5358 = _1836 ? _5357 : g_sr_0;
    assign _5360 = _2583 ? _1541 : _5358;
    assign _250 = _5360;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            g_sr_0 <= _1541;
        else
            g_sr_0 <= _250;
    end
    assign _5346 = g_sr_0[3:0];
    assign _252 = host_lane1_len_max;
    assign _5347 = _252 < _5346;
    assign _5348 = _5347 ? _252 : _5346;
    assign _5350 = { _1415,
                     _5348,
                     _1423 };
    assign _254 = host_lane1_skip;
    assign _5344 = { _3826,
                     _254 };
    assign _5351 = _5344 + _5350;
    assign _5352 = { _1591,
                     _5351 };
    assign _5353 = _5352 < _249;
    assign _5381 = _5353 ? _2869 : g_len_known_0;
    assign _5367 = g_cnt[5:0];
    assign _5368 = _5367 == _326;
    assign _5363 = g_cnt[15:6];
    assign _5365 = _5363 == _1427;
    assign _5361 = ~ _328;
    assign _256 = host_lane1_len_en;
    assign _5362 = _256 & _5361;
    assign _5366 = _5362 & _5365;
    assign _5369 = _5366 & _5368;
    assign _5371 = _5369 ? _2869 : g_len_cap_0;
    assign _5372 = _1860 ? _5371 : g_len_cap_0;
    assign _5373 = _1845 ? _5372 : g_len_cap_0;
    assign _5374 = _2632 ? g_len_cap_0 : _5373;
    assign _5375 = _1836 ? _5374 : g_len_cap_0;
    assign _5377 = g_len_cap_0 ? _1415 : _5375;
    assign _5379 = _2583 ? _1415 : _5377;
    assign _257 = _5379;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            g_len_cap_0 <= _1415;
        else
            g_len_cap_0 <= _257;
    end
    assign _5382 = g_len_cap_0 ? _5381 : g_len_known_0;
    assign _5384 = _2583 ? _1415 : _5382;
    assign _258 = _5384;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            g_len_known_0 <= _1415;
        else
            g_len_known_0 <= _258;
    end
    assign _1858 = g_len_known_0 ? _1857 : _249;
    assign _5715 = g_cnt + _6261;
    assign _5716 = _1860 ? _5715 : _5713;
    assign _5717 = _1845 ? _5716 : _5713;
    assign _5690 = _2632 ? _5689 : _2623;
    assign _5262 = _5254[7:7];
    assign _5261 = _5254[6:6];
    assign _5260 = _5254[5:5];
    assign _5259 = _5254[4:4];
    assign _5258 = _5254[3:3];
    assign _5257 = _5254[2:2];
    assign _5256 = _5254[1:1];
    assign _5252 = _5244[7:7];
    assign _5251 = _5244[6:6];
    assign _5250 = _5244[5:5];
    assign _5249 = _5244[4:4];
    assign _5248 = _5244[3:3];
    assign _5247 = _5244[2:2];
    assign _5246 = _5244[1:1];
    assign _2515 = _260[127:120];
    assign _2514 = _260[119:112];
    assign _2513 = _260[111:104];
    assign _2512 = _260[103:96];
    assign _2511 = _260[95:88];
    assign _2510 = _260[87:80];
    assign _2509 = _260[79:72];
    assign _2508 = _260[71:64];
    assign _2507 = _260[63:56];
    assign _2506 = _260[55:48];
    assign _2505 = _260[47:40];
    assign _2504 = _260[39:32];
    assign _2503 = _260[31:24];
    assign _2502 = _260[23:16];
    assign _2501 = _260[15:8];
    assign _260 = ram_rec_rdata;
    assign _2500 = _260[7:0];
    always @* begin
        case (_1968)
        0:
            _2297 = f_pkt_wa0;
        1:
            _2297 = f_pkt_wa1;
        2:
            _2297 = _2296;
        default:
            _2297 = _2296;
        endcase
    end
    assign _2466 = f_pkt_addr0[11:0];
    assign _5385 = f_pkt_addr0[11:0];
    assign _5386 = f_pkt_acc0 ? _5385 : f_pkt_wa0;
    assign _261 = _5386;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            f_pkt_wa0 <= _1598;
        else
            f_pkt_wa0 <= _261;
    end
    assign _2467 = f_pkt_tx_req0 ? _2466 : f_pkt_wa0;
    assign _2463 = f_pkt_addr1[11:0];
    assign _5387 = f_pkt_addr1[11:0];
    assign _5388 = f_pkt_acc1 ? _5387 : f_pkt_wa1;
    assign _262 = _5388;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            f_pkt_wa1 <= _1598;
        else
            f_pkt_wa1 <= _262;
    end
    assign _2464 = f_pkt_tx_req1 ? _2463 : f_pkt_wa1;
    assign _1648 = ~ f_sweeping;
    assign _264 = host_pkt_addr;
    assign _1636 = { gnd,
                     _264 };
    assign _1642 = _1636 < _1641;
    assign _1643 = _267 & _1642;
    assign _5392 = ~ _5391;
    assign _5393 = f_pkt_gh & _5392;
    assign _265 = _5393;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _2493 <= _1415;
        else
            _2493 <= _265;
    end
    assign _5399 = _1968 == _1583;
    assign _5400 = f_rmw_go & _5399;
    assign _267 = host_pkt_we;
    assign _5394 = _1649 ? _267 : _5391;
    assign _268 = _5394;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _5391 <= _1415;
        else
            _5391 <= _268;
    end
    assign _5396 = ~ _5391;
    assign _2439 = f_pkt_tx_req1 | _2432;
    assign _2440 = ~ _2439;
    assign _2436 = f_pkt_tx_req0 | _2406;
    assign _2437 = ~ _2436;
    assign _2438 = _2385 & _2437;
    assign _2441 = _2438 & _2440;
    assign f_pkt_gh = _2441 & _2444;
    assign _5397 = f_pkt_gh & _5396;
    assign _5401 = _5397 | _5400;
    assign _5403 = _5401 ? _1415 : _2444;
    assign _5405 = _1649 ? _2869 : _5403;
    assign _5407 = f_spec_we ? _1415 : _5405;
    assign _269 = _5407;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _2444 <= _1415;
        else
            _2444 <= _269;
    end
    assign _5408 = _2444 | _2493;
    assign _270 = _5408;
    assign _1644 = _270 | _1643;
    assign _1645 = _272 & _1644;
    assign _1646 = ~ _1645;
    assign _272 = host_pkt_req;
    assign _1647 = _272 & _1646;
    assign _1649 = _1647 & _1648;
    assign _5409 = _1649 ? _264 : _2296;
    assign _273 = _5409;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _2296 <= _1598;
        else
            _2296 <= _273;
    end
    assign _2465 = f_pkt_g1 ? _2464 : _2296;
    assign _2468 = f_pkt_g0 ? _2467 : _2465;
    assign _2469 = f_rmw_go ? _2297 : _2468;
    assign _5410 = _2469[3:0];
    assign _274 = _5410;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _2499 <= _2375;
        else
            _2499 <= _274;
    end
    always @* begin
        case (_2499)
        0:
            _2516 = _2500;
        1:
            _2516 = _2501;
        2:
            _2516 = _2502;
        3:
            _2516 = _2503;
        4:
            _2516 = _2504;
        5:
            _2516 = _2505;
        6:
            _2516 = _2506;
        7:
            _2516 = _2507;
        8:
            _2516 = _2508;
        9:
            _2516 = _2509;
        10:
            _2516 = _2510;
        11:
            _2516 = _2511;
        12:
            _2516 = _2512;
        13:
            _2516 = _2513;
        14:
            _2516 = _2514;
        default:
            _2516 = _2515;
        endcase
    end
    assign _2431 = _350 & _364;
    assign _2432 = _2431 & f_pkt_wv1;
    assign _1984 = f_pkt_addr1 < _1641;
    assign _1985 = ~ _1984;
    assign _1979 = { gnd,
                     _1976 };
    assign _276 = host_pkt1_start;
    assign _1978 = { gnd,
                     _276 };
    assign f_pkt_addr1 = _1978 + _1979;
    assign _1981 = f_pkt_addr1[12:12];
    assign _1982 = ~ _1981;
    assign _278 = host_pkt1_len;
    assign _5423 = 12'b000000000001;
    assign _5424 = _1976 + _5423;
    assign _5421 = _1976 + _5423;
    assign _5419 = f_pkt_g1 & f_pkt_tx_req1;
    assign _5422 = _5419 ? _5421 : _1976;
    assign _1970 = _1968 == _1582;
    assign f_pkt_wr1 = f_rmw_go & _1970;
    assign _5412 = f_pkt_wr1 ? _1415 : f_pkt_wv1;
    assign _5414 = f_pkt_acc1 ? _2869 : _5412;
    assign _5416 = f_spec_we ? _1415 : _5414;
    assign _279 = _5416;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            f_pkt_wv1 <= _1415;
        else
            f_pkt_wv1 <= _279;
    end
    assign _1929 = ~ f_pkt_wv1;
    assign _1972 = _1929 | f_pkt_wr1;
    assign _1924 = _350 & _364;
    assign f_pkt_push1 = _1923 & _1924;
    assign _1973 = f_pkt_push1 & _1972;
    assign f_pkt_acc1 = _1973 & _1986;
    assign _5425 = f_pkt_acc1 ? _5424 : _5422;
    assign _5427 = _5418 ? _1598 : _5425;
    assign _280 = _5427;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _1976 <= _1598;
        else
            _1976 <= _280;
    end
    assign _1977 = _1976 < _278;
    assign _1983 = _1977 & _1982;
    assign _1986 = _1983 & _1985;
    assign _2428 = ~ _2427;
    assign _2423 = ~ _2422;
    assign _2418 = _1680 | _1658;
    assign _5435 = _5418 ? _2869 : _2416;
    assign _5437 = _5433 ? _1415 : _5435;
    assign _281 = _5437;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _2416 <= _1415;
        else
            _2416 <= _281;
    end
    assign _2412 = ~ _364;
    assign _2413 = _350 & _2412;
    assign _2417 = _2413 & _2416;
    assign _2419 = _2417 & _2418;
    assign _2424 = _2419 & _2423;
    assign _2429 = _2424 & _2428;
    assign f_pkt_tx_req1 = _2429 & _1986;
    assign _2433 = f_pkt_tx_req1 | _2432;
    assign _5461 = f_pkt_wr0 ? _1415 : f_pkt_wv0;
    assign _1637 = 7'b1000000;
    assign _5441 = _1637 < _283;
    assign _283 = host_spec_locs;
    assign _5439 = _283 == _1578;
    assign _5442 = _5439 | _5441;
    assign _5444 = _5442 ? _1637 : _283;
    assign _5445 = f_spec_we ? _5444 : _1639;
    assign _284 = _5445;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _1639 <= _1637;
        else
            _1639 <= _284;
    end
    assign _1641 = { _1639,
                     _1946 };
    assign _2280 = f_pkt_addr0 < _1641;
    assign _2281 = ~ _2280;
    assign _2275 = { gnd,
                     _2272 };
    assign _286 = host_pkt0_start;
    assign _2274 = { gnd,
                     _286 };
    assign f_pkt_addr0 = _2274 + _2275;
    assign _2277 = f_pkt_addr0[12:12];
    assign _2278 = ~ _2277;
    assign _288 = host_pkt0_len;
    assign _5451 = _2272 + _5423;
    assign _5448 = _2272 + _5423;
    assign _5446 = f_pkt_g0 & f_pkt_tx_req0;
    assign _5449 = _5446 ? _5448 : _2272;
    assign _5452 = f_pkt_acc0 ? _5451 : _5449;
    assign _5454 = _5226 ? _1598 : _5452;
    assign _289 = _5454;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _2272 <= _1598;
        else
            _2272 <= _289;
    end
    assign _2273 = _2272 < _288;
    assign _2279 = _2273 & _2278;
    assign _2282 = _2279 & _2281;
    assign _5457 = f_pkt_g1 ? _1582 : _1583;
    assign _5459 = f_pkt_g0 ? _3826 : _5457;
    assign _290 = _5459;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _1968 <= _3826;
        else
            _1968 <= _290;
    end
    assign _2266 = _1968 == _3826;
    assign _1964 = ~ _1963;
    assign f_rmw_go = _1932 & _1964;
    assign f_pkt_wr0 = f_rmw_go & _2266;
    assign _2264 = ~ f_pkt_wv0;
    assign _2268 = _2264 | f_pkt_wr0;
    assign _2259 = _423 & _421;
    assign f_pkt_push0 = _2258 & _2259;
    assign _2269 = f_pkt_push0 & _2268;
    assign f_pkt_acc0 = _2269 & _2282;
    assign _5463 = f_pkt_acc0 ? _2869 : _5461;
    assign _5465 = f_spec_we ? _1415 : _5463;
    assign _291 = _5465;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            f_pkt_wv0 <= _1415;
        else
            f_pkt_wv0 <= _291;
    end
    assign _2405 = _423 & _421;
    assign _2406 = _2405 & f_pkt_wv0;
    assign _2409 = f_pkt_tx_req0 | _2406;
    assign _2410 = ~ _2409;
    assign _2411 = _2385 & _2410;
    assign f_pkt_g1 = _2411 & _2433;
    assign _5466 = f_pkt_g1 & f_pkt_tx_req1;
    assign _5468 = _5418 ? _1415 : _5466;
    assign _5470 = _5433 ? _1415 : _5468;
    assign _292 = _5470;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _2427 <= _1415;
        else
            _2427 <= _292;
    end
    assign _5474 = _2427 ? _2516 : _5473;
    assign _293 = _5474;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _5473 <= _1591;
        else
            _5473 <= _293;
    end
    assign _294 = _5473;
    assign _4486 = _4298 == _3818;
    assign _4487 = _4295 & _4486;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _4488 <= _587;
        else
            if (_4487)
                _4488 <= _4288;
    end
    assign _4480 = _4298 == _3812;
    assign _4481 = _4295 & _4480;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _4482 <= _587;
        else
            if (_4481)
                _4482 <= _4288;
    end
    assign _4474 = _4298 == _3806;
    assign _4475 = _4295 & _4474;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _4476 <= _587;
        else
            if (_4475)
                _4476 <= _4288;
    end
    assign _4468 = _4298 == _3800;
    assign _4469 = _4295 & _4468;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _4470 <= _587;
        else
            if (_4469)
                _4470 <= _4288;
    end
    assign _4462 = _4298 == _3794;
    assign _4463 = _4295 & _4462;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _4464 <= _587;
        else
            if (_4463)
                _4464 <= _4288;
    end
    assign _4456 = _4298 == _3788;
    assign _4457 = _4295 & _4456;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _4458 <= _587;
        else
            if (_4457)
                _4458 <= _4288;
    end
    assign _4450 = _4298 == _3782;
    assign _4451 = _4295 & _4450;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _4452 <= _587;
        else
            if (_4451)
                _4452 <= _4288;
    end
    assign _4444 = _4298 == _3776;
    assign _4445 = _4295 & _4444;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _4446 <= _587;
        else
            if (_4445)
                _4446 <= _4288;
    end
    assign _4438 = _4298 == _3770;
    assign _4439 = _4295 & _4438;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _4440 <= _587;
        else
            if (_4439)
                _4440 <= _4288;
    end
    assign _4432 = _4298 == _3764;
    assign _4433 = _4295 & _4432;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _4434 <= _587;
        else
            if (_4433)
                _4434 <= _4288;
    end
    assign _4426 = _4298 == _3758;
    assign _4427 = _4295 & _4426;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _4428 <= _587;
        else
            if (_4427)
                _4428 <= _4288;
    end
    assign _4420 = _4298 == _3752;
    assign _4421 = _4295 & _4420;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _4422 <= _587;
        else
            if (_4421)
                _4422 <= _4288;
    end
    assign _4414 = _4298 == _3746;
    assign _4415 = _4295 & _4414;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _4416 <= _587;
        else
            if (_4415)
                _4416 <= _4288;
    end
    assign _4408 = _4298 == _3740;
    assign _4409 = _4295 & _4408;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _4410 <= _587;
        else
            if (_4409)
                _4410 <= _4288;
    end
    assign _4402 = _4298 == _3734;
    assign _4403 = _4295 & _4402;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _4404 <= _587;
        else
            if (_4403)
                _4404 <= _4288;
    end
    assign _4396 = _4298 == _3728;
    assign _4397 = _4295 & _4396;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _4398 <= _587;
        else
            if (_4397)
                _4398 <= _4288;
    end
    assign _4390 = _4298 == _3722;
    assign _4391 = _4295 & _4390;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _4392 <= _587;
        else
            if (_4391)
                _4392 <= _4288;
    end
    assign _4384 = _4298 == _3716;
    assign _4385 = _4295 & _4384;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _4386 <= _587;
        else
            if (_4385)
                _4386 <= _4288;
    end
    assign _4378 = _4298 == _3710;
    assign _4379 = _4295 & _4378;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _4380 <= _587;
        else
            if (_4379)
                _4380 <= _4288;
    end
    assign _4372 = _4298 == _3704;
    assign _4373 = _4295 & _4372;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _4374 <= _587;
        else
            if (_4373)
                _4374 <= _4288;
    end
    assign _4366 = _4298 == _3698;
    assign _4367 = _4295 & _4366;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _4368 <= _587;
        else
            if (_4367)
                _4368 <= _4288;
    end
    assign _4360 = _4298 == _3692;
    assign _4361 = _4295 & _4360;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _4362 <= _587;
        else
            if (_4361)
                _4362 <= _4288;
    end
    assign _4354 = _4298 == _3686;
    assign _4355 = _4295 & _4354;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _4356 <= _587;
        else
            if (_4355)
                _4356 <= _4288;
    end
    assign _4348 = _4298 == _3680;
    assign _4349 = _4295 & _4348;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _4350 <= _587;
        else
            if (_4349)
                _4350 <= _4288;
    end
    assign _4342 = _4298 == _3674;
    assign _4343 = _4295 & _4342;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _4344 <= _587;
        else
            if (_4343)
                _4344 <= _4288;
    end
    assign _4336 = _4298 == _3668;
    assign _4337 = _4295 & _4336;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _4338 <= _587;
        else
            if (_4337)
                _4338 <= _4288;
    end
    assign _4330 = _4298 == _3662;
    assign _4331 = _4295 & _4330;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _4332 <= _587;
        else
            if (_4331)
                _4332 <= _4288;
    end
    assign _4324 = _4298 == _3656;
    assign _4325 = _4295 & _4324;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _4326 <= _587;
        else
            if (_4325)
                _4326 <= _4288;
    end
    assign _4318 = _4298 == _3650;
    assign _4319 = _4295 & _4318;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _4320 <= _587;
        else
            if (_4319)
                _4320 <= _4288;
    end
    assign _4312 = _4298 == _3644;
    assign _4313 = _4295 & _4312;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _4314 <= _587;
        else
            if (_4313)
                _4314 <= _4288;
    end
    assign _4306 = _4298 == _3036;
    assign _4307 = _4295 & _4306;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _4308 <= _587;
        else
            if (_4307)
                _4308 <= _4288;
    end
    assign _5476 = _4298 + _3036;
    assign _5477 = _4295 ? _5476 : _4298;
    assign _295 = _5477;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _4298 <= _3034;
        else
            _4298 <= _295;
    end
    assign _4300 = _4298 == _3034;
    assign _4301 = _4295 & _4300;
    assign _5484 = _2677 & _2680;
    assign _5485 = _5484 ? g_byte : _5482;
    assign _5483 = _5479 ? g_byte : _5482;
    assign _5486 = _2684 ? _5485 : _5483;
    assign _296 = _5486;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _5482 <= _1591;
        else
            _5482 <= _296;
    end
    assign _5587 = _2677 ? _5482 : g_byte;
    assign _5494 = _5493 ? f_eng_d : _5491;
    assign _5492 = _5488 ? f_eng_d : _5491;
    assign _5495 = _2767 ? _5494 : _5492;
    assign _5496 = _306 ? _5491 : _5495;
    assign _297 = _5496;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _5491 <= _1591;
        else
            _5491 <= _297;
    end
    assign _4274 = f_rx_sr[0:0];
    assign _4276 = { _4274,
                     _1578 };
    assign _4272 = f_rx_sr[7:7];
    assign _4273 = { _1578,
                     _4272 };
    assign _4277 = f_rx_msb ? _4276 : _4273;
    assign _4267 = f_rx_sr[1:0];
    assign _4269 = { _4267,
                     _1946 };
    assign _4265 = f_rx_sr[7:6];
    assign _4266 = { _1946,
                     _4265 };
    assign _4270 = f_rx_msb ? _4269 : _4266;
    assign _4260 = f_rx_sr[2:0];
    assign _4262 = { _4260,
                     _3034 };
    assign _4258 = f_rx_sr[7:5];
    assign _4259 = { _3034,
                     _4258 };
    assign _4263 = f_rx_msb ? _4262 : _4259;
    assign _4253 = f_rx_sr[3:0];
    assign _4255 = { _4253,
                     _2375 };
    assign _4251 = f_rx_sr[7:4];
    assign _4252 = { _2375,
                     _4251 };
    assign _4256 = f_rx_msb ? _4255 : _4252;
    assign _4246 = f_rx_sr[4:0];
    assign _4248 = { _4246,
                     _1423 };
    assign _4244 = f_rx_sr[7:3];
    assign _4245 = { _1423,
                     _4244 };
    assign _4249 = f_rx_msb ? _4248 : _4245;
    assign _4239 = f_rx_sr[5:0];
    assign _4241 = { _4239,
                     _3826 };
    assign _4237 = f_rx_sr[7:2];
    assign _4238 = { _3826,
                     _4237 };
    assign _4242 = f_rx_msb ? _4241 : _4238;
    assign _4232 = f_rx_sr[6:0];
    assign _4234 = { _4232,
                     _1415 };
    assign _4230 = f_rx_sr[7:1];
    assign _4231 = { _1415,
                     _4230 };
    assign _4235 = f_rx_msb ? _4234 : _4231;
    assign _5500 = f_a_rx_op == _1583;
    assign _5502 = _5500 ? _2869 : f_rx_msb;
    assign _5498 = f_a_rx_op == _1582;
    assign _5504 = _5498 ? _1415 : _5502;
    assign _5505 = f_act_en ? _5504 : f_rx_msb;
    assign _298 = _5505;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            f_rx_msb <= _1415;
        else
            f_rx_msb <= _298;
    end
    assign _4228 = f_rx_msb ? f_rx_sr : f_rx_sr;
    assign _4223 = f_rx_n[2:0];
    assign _4224 = _1423 - _4223;
    always @* begin
        case (_4224)
        0:
            _4278 = _4228;
        1:
            _4278 = _4235;
        2:
            _4278 = _4242;
        3:
            _4278 = _4249;
        4:
            _4278 = _4256;
        5:
            _4278 = _4263;
        6:
            _4278 = _4270;
        default:
            _4278 = _4277;
        endcase
    end
    assign _5549 = _5531[3:0];
    assign _5548 = f_rx_sr[3:0];
    assign _5550 = { _5548,
                     _5549 };
    assign _5546 = _5531[1:0];
    assign _5545 = f_rx_sr[5:0];
    assign _5547 = { _5545,
                     _5546 };
    assign _5543 = _5531[0:0];
    assign _5542 = f_rx_sr[6:0];
    assign _5544 = { _5542,
                     _5543 };
    always @* begin
        case (_5510)
        0:
            _5551 = _5544;
        1:
            _5551 = _5547;
        2:
            _5551 = _5550;
        default:
            _5551 = _5531;
        endcase
    end
    assign _5539 = f_rx_sr[7:4];
    assign _5538 = _5531[3:0];
    assign _5540 = { _5538,
                     _5539 };
    assign _5536 = f_rx_sr[7:2];
    assign _5535 = _5531[1:0];
    assign _5537 = { _5535,
                     _5536 };
    assign _5533 = f_rx_sr[7:1];
    always @* begin
        case (_5510)
        0:
            _5530 = _2670;
        1:
            _5530 = _3891;
        2:
            _5530 = _3892;
        default:
            _5530 = _1589;
        endcase
    end
    assign _5523 = _5521[7:4];
    assign _5524 = { _2375,
                     _5523 };
    assign _5519 = _5517[7:2];
    assign _5520 = { _3826,
                     _5519 };
    assign _5515 = _493[7:1];
    assign _5516 = { _1415,
                     _5515 };
    assign _5513 = f_w_rx_pin[0:0];
    assign _5517 = _5513 ? _5516 : _493;
    assign _5512 = f_w_rx_pin[1:1];
    assign _5521 = _5512 ? _5520 : _5517;
    assign _5511 = f_w_rx_pin[2:2];
    assign _5525 = _5511 ? _5524 : _5521;
    assign _5531 = _5525 & _5530;
    assign _5532 = _5531[0:0];
    assign _5534 = { _5532,
                     _5533 };
    always @* begin
        case (_5510)
        0:
            _5541 = _5534;
        1:
            _5541 = _5537;
        2:
            _5541 = _5540;
        default:
            _5541 = _5531;
        endcase
    end
    always @* begin
        case (f_a_rx_op)
        0:
            _5552 = f_rx_sr;
        1:
            _5552 = _5541;
        2:
            _5552 = _5551;
        default:
            _5552 = f_rx_sr;
        endcase
    end
    assign _5553 = f_act_en ? _5552 : f_rx_sr;
    assign _299 = _5553;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            f_rx_sr <= _1591;
        else
            f_rx_sr <= _299;
    end
    assign _4279 = f_partial ? _4278 : f_rx_sr;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            f_eng_d <= _1591;
        else
            f_eng_d <= _4279;
    end
    assign _5493 = f_eng_wait & f_eng_push;
    assign _5582 = _5493 ? f_eng_wait : _1415;
    assign _5487 = ~ f_eng_wait;
    assign _5488 = _5487 & f_eng_push;
    assign _5580 = _5488 ? _2869 : f_eng_wait;
    assign _5569 = _5567[3:0];
    assign _5509 = _301[4:3];
    assign _301 = host_rx_group;
    assign _5506 = _301[2:0];
    assign _5507 = f_w_rx_pin == _5506;
    assign _5510 = _5507 ? _5509 : _3826;
    always @* begin
        case (_5510)
        0:
            _5566 = _3036;
        1:
            _5566 = _3644;
        2:
            _5566 = _3656;
        default:
            _5566 = _3680;
        endcase
    end
    assign _5561 = { gnd,
                     f_rx_n };
    assign _5567 = _5561 + _5566;
    assign _5568 = _3680 < _5567;
    assign _5571 = _5568 ? _2335 : _5569;
    assign _5557 = f_a_rx_op == _3023;
    assign _5559 = _5557 ? _2375 : f_rx_n;
    assign _5555 = f_a_rx_op == _1583;
    assign _5572 = _5555 ? _5571 : _5559;
    assign _5554 = f_a_rx_op == _1582;
    assign _5573 = _5554 ? _5571 : _5572;
    assign _5574 = f_act_en ? _5573 : f_rx_n;
    assign _302 = _5574;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            f_rx_n <= _2375;
        else
            f_rx_n <= _302;
    end
    assign _2754 = f_rx_n == _2375;
    assign _2755 = ~ _2754;
    assign _2745 = _991[102:100];
    assign _2744 = _985[102:100];
    assign _2743 = _979[102:100];
    assign _2742 = _486[102:100];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_pin = _2742;
        1:
            f_w_rx_pin = _2743;
        2:
            f_w_rx_pin = _2744;
        default:
            f_w_rx_pin = _2745;
        endcase
    end
    assign _2747 = f_w_rx_pin[0:0];
    assign _2741 = ~ f_entry_now;
    assign f_partial = _2741 & _2747;
    assign _2749 = ~ f_partial;
    assign _2756 = _2749 | _2755;
    assign _2734 = _991[97:96];
    assign _2733 = _985[97:96];
    assign _2732 = _979[97:96];
    assign _2731 = _486[97:96];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_op = _2731;
        1:
            f_w_rx_op = _2732;
        2:
            f_w_rx_op = _2733;
        default:
            f_w_rx_op = _2734;
        endcase
    end
    assign f_a_rx_op = f_entry_now ? _3826 : f_w_rx_op;
    assign _2739 = f_a_rx_op == _3023;
    assign _2740 = f_act_en & _2739;
    assign _2757 = _2740 & _2756;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            f_eng_push <= _1415;
        else
            f_eng_push <= _2757;
    end
    assign _2766 = f_eng_wait | f_eng_push;
    assign _2763 = _2677 | _2680;
    assign _2764 = ~ _2763;
    assign _2762 = ~ _2645;
    assign _2765 = _2762 & _2764;
    assign _2767 = _2765 & _2766;
    assign _5583 = _2767 ? _5582 : _5580;
    assign _304 = host_rx_commit;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _5577 <= _1415;
        else
            _5577 <= f_viol_now;
    end
    assign _305 = _5577;
    assign _5578 = _305 & _304;
    assign _306 = _5578;
    assign _5585 = _306 ? _1415 : _5583;
    assign _307 = _5585;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            f_eng_wait <= _1415;
        else
            f_eng_wait <= _307;
    end
    assign _5586 = f_eng_wait ? _5491 : f_eng_d;
    assign _5588 = _2684 ? _5587 : _5586;
    assign _5589 = _2645 ? g_byte_0 : _5588;
    assign _308 = _5589;
    assign _309 = _308;
    assign _4287 = { gnd,
                     _309 };
    assign _311 = host_tx_data;
    assign _313 = host_tx_mark;
    assign _4286 = { _313,
                     _311 };
    assign _4288 = _369 ? _4287 : _4286;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _4302 <= _587;
        else
            if (_4301)
                _4302 <= _4288;
    end
    assign _5595 = _4285 + _3036;
    assign _5592 = ~ f_tx_empty;
    assign _2860 = ~ _364;
    assign _2861 = _350 & _2860;
    assign _2862 = ~ _2861;
    assign _2863 = _2859 & _2862;
    assign _2844 = ~ _421;
    assign _2845 = _423 & _2844;
    assign _2846 = ~ _2845;
    assign _2847 = _2843 & _2846;
    assign _2864 = _2847 | _2863;
    assign _2829 = f_a_tx_op == _1583;
    assign _2823 = _2822[28:27];
    assign _2821 = _584[28:27];
    assign _2824 = _1949 ? _2823 : _2821;
    assign _2819 = _991[95:94];
    assign _2818 = _985[95:94];
    assign _2817 = _979[95:94];
    assign _2816 = _486[95:94];
    always @* begin
        case (f_winner)
        0:
            _2820 = _2816;
        1:
            _2820 = _2817;
        2:
            _2820 = _2818;
        default:
            _2820 = _2819;
        endcase
    end
    assign f_a_tx_op = f_entry_now ? _2824 : _2820;
    assign _2827 = f_a_tx_op == _1582;
    assign _2830 = _2827 | _2829;
    assign _5590 = f_act_en & _2830;
    assign _5591 = _5590 | _2864;
    assign _314 = _5591;
    assign _5593 = _314 & _5592;
    assign _5596 = _5593 ? _5595 : _4285;
    assign _315 = _5596;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _4285 <= _3034;
        else
            _4285 <= _315;
    end
    always @* begin
        case (_4285)
        0:
            _4489 = _4302;
        1:
            _4489 = _4308;
        2:
            _4489 = _4314;
        3:
            _4489 = _4320;
        4:
            _4489 = _4326;
        5:
            _4489 = _4332;
        6:
            _4489 = _4338;
        7:
            _4489 = _4344;
        8:
            _4489 = _4350;
        9:
            _4489 = _4356;
        10:
            _4489 = _4362;
        11:
            _4489 = _4368;
        12:
            _4489 = _4374;
        13:
            _4489 = _4380;
        14:
            _4489 = _4386;
        15:
            _4489 = _4392;
        16:
            _4489 = _4398;
        17:
            _4489 = _4404;
        18:
            _4489 = _4410;
        19:
            _4489 = _4416;
        20:
            _4489 = _4422;
        21:
            _4489 = _4428;
        22:
            _4489 = _4434;
        23:
            _4489 = _4440;
        24:
            _4489 = _4446;
        25:
            _4489 = _4452;
        26:
            _4489 = _4458;
        27:
            _4489 = _4464;
        28:
            _4489 = _4470;
        29:
            _4489 = _4476;
        30:
            _4489 = _4482;
        default:
            _4489 = _4488;
        endcase
    end
    assign _4490 = _4489[7:0];
    assign _5239 = ~ _364;
    assign _5240 = _350 & _5239;
    assign _5241 = _5240 ? _294 : _4490;
    assign _316 = _2422;
    assign _2856 = ~ _316;
    assign _2854 = ~ _364;
    assign _2855 = _350 & _2854;
    assign _2857 = _2855 ? _2856 : f_tx_empty;
    assign _5243 = _2857 ? _1589 : _5241;
    assign _5603 = g_byte[7:1];
    assign _5604 = { _2623,
                     _5603 };
    assign _5601 = g_byte[6:0];
    assign _5602 = { _5601,
                     _2623 };
    assign _5605 = _319 ? _5604 : _5602;
    assign _5606 = _1869 ? _5605 : _5600;
    assign _5607 = _1860 ? _5606 : _5600;
    assign _5608 = _1845 ? _5607 : _5600;
    assign _5609 = _2632 ? _5600 : _5608;
    assign _5597 = g_data_left ? _5244 : g_byte;
    assign _5598 = _1844 ? g_byte : _5597;
    assign _5599 = _1905 ? _5598 : g_byte;
    assign _5600 = _1897 ? _5599 : g_byte;
    assign _5610 = _1836 ? _5609 : _5600;
    assign _317 = _5610;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            g_byte <= _1591;
        else
            g_byte <= _317;
    end
    assign _5244 = _2852 ? _5243 : g_byte;
    assign _5245 = _5244[0:0];
    assign _5253 = { _5245,
                     _5246,
                     _5247,
                     _5248,
                     _5249,
                     _5250,
                     _5251,
                     _5252 };
    assign _319 = host_lane1_lsb_first;
    assign _5254 = _319 ? _5244 : _5253;
    assign _5255 = _5254[0:0];
    assign _5618 = g_bitpos + _2572;
    assign _5619 = _1869 ? _5618 : _5616;
    assign _5620 = _1860 ? _5619 : _5616;
    assign _5621 = _1845 ? _5620 : _5616;
    assign _5622 = _2632 ? _5616 : _5621;
    assign _5612 = g_bitpos + _2572;
    assign _5613 = g_data_left ? _5612 : g_bitpos;
    assign _5614 = _1844 ? g_bitpos : _5613;
    assign _5615 = _1905 ? _5614 : g_bitpos;
    assign _5616 = _1897 ? _5615 : g_bitpos;
    assign _5623 = _1836 ? _5622 : _5616;
    assign _5625 = _2583 ? _1423 : _5623;
    assign _320 = _5625;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            g_bitpos <= _1423;
        else
            g_bitpos <= _320;
    end
    always @* begin
        case (g_bitpos)
        0:
            _5263 = _5255;
        1:
            _5263 = _5256;
        2:
            _5263 = _5257;
        3:
            _5263 = _5258;
        4:
            _5263 = _5259;
        5:
            _5263 = _5260;
        6:
            _5263 = _5261;
        default:
            _5263 = _5262;
        endcase
    end
    assign _322 = host_lane1_crc_inv;
    assign _324 = host_lane1_init;
    assign _5678 = g_crc[30:0];
    assign _5680 = { _5678,
                     _1415 };
    assign _5671 = g_crc[31:31];
    assign _5672 = _2623 ^ _5671;
    assign _5674 = _5672 ? _333 : _3054;
    assign _5668 = g_crc[30:0];
    assign _5670 = { _5668,
                     _1415 };
    assign _5675 = _5670 ^ _5674;
    assign _326 = host_lane1_len_pos;
    assign _5664 = g_cnt[5:0];
    assign _5665 = _5664 < _326;
    assign _5666 = ~ _5665;
    assign _5659 = g_cnt[15:6];
    assign _5661 = _5659 == _1427;
    assign _5662 = ~ _5661;
    assign _328 = host_lane1_crc_resid;
    assign _5658 = ~ _328;
    assign _5663 = _5658 | _5662;
    assign _5667 = _5663 | _5666;
    assign _5676 = _5667 ? _5675 : _5657;
    assign _5677 = _1860 ? _5676 : _5657;
    assign _330 = host_lane1_crc_width;
    assign _5635 = g_left - _4752;
    assign _5636 = _4729 ? _5635 : _5633;
    assign _5637 = _1845 ? _5636 : _5633;
    assign _5638 = _2632 ? _5633 : _5637;
    assign _5629 = g_left - _4752;
    assign _5630 = g_data_left ? g_left : _5629;
    assign _5631 = _1844 ? g_left : _5630;
    assign _5632 = _1905 ? _5631 : g_left;
    assign _5633 = _1897 ? _5632 : g_left;
    assign _5639 = _1836 ? _5638 : _5633;
    assign _5640 = _5627 ? _330 : _5639;
    assign _5642 = _2583 ? _1946 : _5640;
    assign _331 = _5642;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            g_left <= _1946;
        else
            g_left <= _331;
    end
    assign _1903 = g_left == _1946;
    assign _1904 = ~ _1903;
    assign _4727 = ~ g_data_left;
    assign _4726 = _1836 & _1845;
    assign _4728 = _4726 & _4727;
    assign _4729 = _4728 & _1904;
    assign _5681 = _4729 ? _5680 : _5677;
    assign _1845 = ~ _1844;
    assign _5682 = _1845 ? _5681 : _5657;
    assign _5683 = _2632 ? _5657 : _5682;
    assign _333 = host_lane1_poly;
    assign _5649 = g_crc[31:31];
    assign _5650 = _5265 ^ _5649;
    assign _5652 = _5650 ? _333 : _3054;
    assign _5646 = g_crc[30:0];
    assign _5648 = { _5646,
                     _1415 };
    assign _5653 = _5648 ^ _5652;
    assign _5643 = g_crc[30:0];
    assign _5645 = { _5643,
                     _1415 };
    assign _5654 = g_data_left ? _5653 : _5645;
    assign _5655 = _1844 ? g_crc : _5654;
    assign _5656 = _1905 ? _5655 : g_crc;
    assign _5657 = _1897 ? _5656 : g_crc;
    assign _5684 = _1836 ? _5683 : _5657;
    assign _5685 = _2583 ? _324 : _5684;
    assign _5687 = _2581 ? _3054 : _5685;
    assign _334 = _5687;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            g_crc <= _3054;
        else
            g_crc <= _334;
    end
    assign _4733 = g_crc[31:31];
    assign _4734 = _4733 ^ _322;
    assign _5264 = g_data_left ? _5263 : _4734;
    assign _5265 = _1844 ? _2629 : _5264;
    assign _5688 = _1905 ? _5265 : g_last;
    assign _5689 = _1897 ? _5688 : g_last;
    assign _5691 = _1836 ? _5690 : _5689;
    assign _5693 = _2583 ? _2869 : _5691;
    assign _335 = _5693;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            g_last <= vdd;
        else
            g_last <= _335;
    end
    assign _2628 = ~ g_last;
    assign _2625 = _342 == _1582;
    assign _2629 = _2625 ? _2628 : gnd;
    assign _5695 = _358 == _1582;
    assign _5696 = _5695 ? _1671 : g_prev;
    assign _5697 = _1836 ? _5696 : g_prev;
    assign _5699 = _2583 ? _2869 : _5697;
    assign _336 = _5699;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            g_prev <= vdd;
        else
            g_prev <= _336;
    end
    assign _2622 = _1671 == g_prev;
    assign _5700 = _1765 ? _1671 : _2618;
    assign _5701 = _1836 ? _2618 : _5700;
    assign _337 = _5701;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _2618 <= _1415;
        else
            _2618 <= _337;
    end
    assign _2614 = ~ _1765;
    assign _5703 = _1765 ? _2869 : _2612;
    assign _5705 = _1836 ? _1415 : _5703;
    assign _5707 = _2583 ? _1415 : _5705;
    assign _338 = _5707;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _2612 <= _1415;
        else
            _2612 <= _338;
    end
    assign _2608 = ~ _360;
    assign _2609 = _1682 & _2608;
    assign _2613 = _2609 & _2612;
    assign _2615 = _2613 & _2614;
    assign _2619 = _2615 ? _2618 : _1671;
    assign _2607 = _358 == _1582;
    assign _2623 = _2607 ? _2622 : _2619;
    assign _2630 = _2623 == _2629;
    assign _2631 = ~ _2630;
    assign _2632 = _1844 & _2631;
    assign _5718 = _2632 ? _5713 : _5717;
    assign _5709 = g_cnt + _6261;
    assign _5710 = g_data_left ? _5709 : g_cnt;
    assign _5711 = _1844 ? g_cnt : _5710;
    assign _5712 = _1905 ? _5711 : g_cnt;
    assign _5713 = _1897 ? _5712 : g_cnt;
    assign _5719 = _1836 ? _5718 : _5713;
    assign _5721 = _2583 ? _1541 : _5719;
    assign _339 = _5721;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            g_cnt <= _1541;
        else
            g_cnt <= _339;
    end
    assign g_data_left = g_cnt < _1858;
    assign _1898 = _1844 | g_data_left;
    assign _1905 = _1898 | _1904;
    assign _5738 = _1905 ? _5737 : g_run;
    assign _5739 = _1897 ? _5738 : g_run;
    assign _5757 = _1836 ? _5756 : _5739;
    assign _5759 = _2583 ? _1423 : _5757;
    assign _340 = _5759;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            g_run <= _1423;
        else
            g_run <= _340;
    end
    assign _1843 = g_run == _246;
    assign _342 = host_lane1_stuff;
    assign _1838 = _342 == _3826;
    assign _1839 = ~ _1838;
    assign _1844 = _1839 & _1843;
    assign _2848 = ~ _1844;
    assign _2849 = _2848 & g_data_left;
    assign _2852 = _2849 & _2851;
    assign _1832 = ~ _1826;
    assign _1833 = _1829 & _1832;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _1829 <= _1415;
        else
            _1829 <= _1826;
    end
    assign _1830 = ~ _1829;
    assign _1822 = _490[7:7];
    assign _1821 = _490[6:6];
    assign _1820 = _490[5:5];
    assign _1819 = _490[4:4];
    assign _1818 = _490[3:3];
    assign _1817 = _490[2:2];
    assign _1816 = _490[1:1];
    assign _1815 = _490[0:0];
    assign _344 = host_lane1_clk_pin;
    always @* begin
        case (_344)
        0:
            _1823 = _1815;
        1:
            _1823 = _1816;
        2:
            _1823 = _1817;
        3:
            _1823 = _1818;
        4:
            _1823 = _1819;
        5:
            _1823 = _1820;
        6:
            _1823 = _1821;
        default:
            _1823 = _1822;
        endcase
    end
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _1826 <= _1415;
        else
            _1826 <= _1823;
    end
    assign _1831 = _1826 & _1830;
    assign _346 = host_lane1_clk_edge;
    assign _1834 = _346 ? _1833 : _1831;
    assign _1893 = g_ph == _1541;
    assign _1790 = _1765 & _1789;
    assign _1791 = _1790 & g_hoff;
    assign _1890 = ~ _1791;
    assign _1889 = ~ _1785;
    assign _1891 = _1889 & _1890;
    assign _1894 = _1891 & _1893;
    assign _1895 = _1685 ? vdd : _1894;
    assign _1896 = _360 ? _1834 : _1895;
    assign _1887 = ~ _364;
    assign _1886 = _1658 | _1885;
    assign _1888 = _1886 & _1887;
    assign _1897 = _1888 & _1896;
    assign _2853 = _1897 & _2852;
    assign _2859 = _2853 & _2858;
    assign _5760 = ~ _364;
    assign _5761 = _350 & _5760;
    assign _5762 = _5761 & _2859;
    assign _5766 = _5762 ? _1415 : _5764;
    assign _5418 = _418 == _2914;
    assign _5768 = _5418 ? _1415 : _5766;
    assign _5431 = _418 == _2542;
    assign _5429 = _418 == _2913;
    assign _5432 = _5429 | _5431;
    assign _5433 = _5432 | _455;
    assign _5770 = _5433 ? _1415 : _5768;
    assign _347 = _5770;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _2422 <= _1415;
        else
            _2422 <= _347;
    end
    assign _5772 = _2422 | _5771;
    assign _348 = _5772;
    assign _1882 = ~ _364;
    assign _350 = host_pkt1_en;
    assign _1883 = _350 & _1882;
    assign _1884 = _1680 & _1883;
    assign _1885 = _1884 & _348;
    assign _5293 = _1680 & _1678;
    assign _5292 = _1658 | _897;
    assign _5294 = _5292 | _5293;
    assign _5295 = _5294 | _1885;
    assign _5297 = _5295 & _5296;
    assign _5783 = _5297 ? _5782 : g_ph;
    assign _5785 = _2583 ? _1541 : _5783;
    assign _351 = _5785;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            g_ph <= _1541;
        else
            g_ph <= _351;
    end
    assign _1786 = g_ph < _1771;
    assign _1716 = _1708[7:7];
    assign _1715 = _1708[6:6];
    assign _1714 = _1708[5:5];
    assign _1713 = _1708[4:4];
    assign _1712 = _1708[3:3];
    assign _1711 = _1708[2:2];
    assign _1710 = _1708[1:1];
    assign _1709 = _1708[0:0];
    always @* begin
        case (_356)
        0:
            _1717 = _1709;
        1:
            _1717 = _1710;
        2:
            _1717 = _1711;
        3:
            _1717 = _1712;
        4:
            _1717 = _1713;
        5:
            _1717 = _1714;
        6:
            _1717 = _1715;
        default:
            _1717 = _1716;
        endcase
    end
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _1720 <= _1415;
        else
            _1720 <= _1717;
    end
    assign _1721 = _1720 == _1671;
    assign _1740 = ~ g_hoff;
    assign _1741 = _1740 & _1721;
    assign _1789 = _1741 ? _1788 : _1786;
    assign _1780 = _1745[17:0];
    assign _1778 = _1745[18:18];
    assign _1779 = ~ _1778;
    assign _1781 = { _1779,
                     _1780 };
    assign _1776 = _1773[17:0];
    assign _1767 = _354[15:1];
    assign _1768 = { _1415,
                     _1767 };
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _1771 <= _1541;
        else
            _1771 <= _1768;
    end
    assign _1773 = { gnd,
                     _1771,
                     _1582 };
    assign _1774 = _1773[18:18];
    assign _1775 = ~ _1774;
    assign _1777 = { _1775,
                     _1776 };
    assign _1782 = _1777 < _1781;
    assign _5786 = _1782 | _1789;
    assign _5787 = _1765 & _5786;
    assign _5792 = _5787 ? _5791 : _5790;
    assign _5794 = _2583 ? _1415 : _5792;
    assign _352 = _5794;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            g_hoff <= _1415;
        else
            g_hoff <= _352;
    end
    assign _1723 = g_hoff & _1722;
    assign _1739 = _1723 ? _1738 : _1737;
    assign _1745 = { _1739,
                     _1744,
                     vdd };
    assign _1746 = _1745[18:18];
    assign _1747 = ~ _1746;
    assign _1749 = { _1747,
                     _1748 };
    assign _1701 = _1698[17:0];
    assign _1694 = { _1423,
                     _354 };
    assign _354 = host_lane1_div_int;
    assign _1690 = _354[15:1];
    assign _1692 = { _3826,
                     _1690,
                     _3826 };
    assign _1695 = _1692 - _1694;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _1698 <= _2092;
        else
            _1698 <= _1695;
    end
    assign _1699 = _1698[18:18];
    assign _1700 = ~ _1699;
    assign _1702 = { _1700,
                     _1701 };
    assign _1750 = _1702 < _1749;
    assign _1764 = _1750 & _1763;
    assign _897 = g_mode == _3023;
    assign _1687 = _1658 | _897;
    assign _1686 = _1678 & _1682;
    assign _1688 = _1686 & _1687;
    assign _1765 = _1688 & _1764;
    assign _1783 = _1765 & _1782;
    assign _1785 = _1783 & _1784;
    assign _1811 = _1785 ? _1810 : _1809;
    assign _1682 = _358 == _1583;
    assign _1683 = ~ _1682;
    assign _1680 = g_mode == _1582;
    assign _1684 = _1680 | _1683;
    assign _1677 = ~ _360;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _1674 <= _1415;
        else
            _1674 <= _1671;
    end
    assign _1667 = _490[7:7];
    assign _1666 = _490[6:6];
    assign _1665 = _490[5:5];
    assign _1664 = _490[4:4];
    assign _1663 = _490[3:3];
    assign _1662 = _490[2:2];
    assign _1661 = _490[1:1];
    assign _1660 = _490[0:0];
    assign _356 = host_lane1_data_pin;
    always @* begin
        case (_356)
        0:
            _1668 = _1660;
        1:
            _1668 = _1661;
        2:
            _1668 = _1662;
        3:
            _1668 = _1663;
        4:
            _1668 = _1664;
        5:
            _1668 = _1665;
        6:
            _1668 = _1666;
        default:
            _1668 = _1667;
        endcase
    end
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _1671 <= _1415;
        else
            _1671 <= _1668;
    end
    assign _1675 = _1671 ^ _1674;
    assign _1676 = _364 & _1675;
    assign _1678 = _1676 & _1677;
    assign _1685 = _1678 & _1684;
    assign _1814 = _1685 ? _1813 : _1811;
    assign _1835 = _360 ? _1834 : _1814;
    assign _358 = host_lane1_code;
    assign _2590 = _358 == _1583;
    assign _2591 = ~ _2590;
    assign _360 = host_lane1_clk_pin_en;
    assign _2587 = ~ _360;
    assign _362 = host_lane1_readback;
    assign _364 = host_lane1_dir;
    assign _2584 = ~ _364;
    assign _2585 = _1658 & _2584;
    assign _2586 = _2585 & _362;
    assign _2588 = _2586 & _2587;
    assign _2592 = _2588 & _2591;
    assign _2593 = _2592 & _1835;
    assign _2598 = _2593 & _2597;
    assign _5804 = _2598 ? _3826 : _5802;
    assign _5856 = _1836 ? _5855 : _5804;
    assign _1880 = _418 == _2913;
    assign _5858 = _1880 ? _3826 : _5856;
    assign _5627 = _418 == _2912;
    assign _5865 = _5627 ? _5864 : _5858;
    assign _2583 = _418 == _2914;
    assign _5872 = _2583 ? _5871 : _5865;
    assign _2580 = _418 == _2542;
    assign _2581 = _2580 | _455;
    assign _5874 = _2581 ? _3826 : _5872;
    assign _365 = _5874;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            g_mode <= _3826;
        else
            g_mode <= _365;
    end
    assign _1658 = g_mode == _1583;
    assign _1659 = _1658 & _364;
    assign _1836 = _1659 & _1835;
    assign _1846 = _1836 & _1845;
    assign _1860 = _1846 & g_data_left;
    assign _1869 = _1860 & _1868;
    assign g_rx_push = _1869 & _1874;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            g_push_r <= _1415;
        else
            g_push_r <= g_rx_push;
    end
    assign _1923 = g_push_r | _1922;
    assign _2680 = _1923 & _2679;
    assign _5478 = ~ _2677;
    assign _5479 = _5478 & _2680;
    assign _5876 = _5479 ? _2869 : _2677;
    assign _5879 = _2684 ? _5878 : _5876;
    assign _366 = _5879;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _2677 <= _1415;
        else
            _2677 <= _366;
    end
    assign _2683 = _2677 | _2680;
    assign _2682 = ~ _2645;
    assign _2684 = _2682 & _2683;
    assign _2643 = _423 & _421;
    assign _2644 = ~ _2643;
    assign _2253 = ~ g_rx_push_0;
    assign _2247 = g_bitpos_0 + _2572;
    assign _2242 = ~ _2179;
    assign g_tx_bit_0 = _2232 & _2240;
    assign _2243 = g_tx_bit_0 & _2242;
    assign _2244 = _2243 & g_data_left_0;
    assign _2245 = _2204 | _2244;
    assign _2248 = _2245 ? _2247 : g_bitpos_0;
    assign _2250 = _2248 == _1423;
    assign _2251 = ~ _2250;
    assign _2216 = _2215 & _421;
    assign _2252 = _2216 & _2251;
    assign _2254 = _2252 & _2253;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _2257 <= _1415;
        else
            _2257 <= _2254;
    end
    assign _2209 = g_bitpos_0 == _2912;
    assign g_rx_push_0 = _2204 & _2209;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            g_push_r_0 <= _1415;
        else
            g_push_r_0 <= g_rx_push_0;
    end
    assign _2258 = g_push_r_0 | _2257;
    assign _2645 = _2258 & _2644;
    assign _4894 = _2645 | _2684;
    assign _368 = host_rx_to_tx;
    assign _4895 = _368 & _4894;
    assign _369 = _4895;
    assign _4293 = _369 | _4292;
    assign _4295 = _4293 & _4294;
    assign _5880 = _4295 ^ _5593;
    assign _5886 = _5880 ? _5885 : _370;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _5889 <= _1946;
        else
            _5889 <= _5886;
    end
    assign _370 = _5889;
    assign f_tx_empty = _370 == _1946;
    assign _2838 = ~ _421;
    assign _2839 = _423 & _2838;
    assign _2841 = _2839 ? _2840 : f_tx_empty;
    assign _5077 = _2841 ? _1589 : _5075;
    assign _5896 = g_byte_0[7:1];
    assign _5897 = { _2562,
                     _5896 };
    assign _5894 = g_byte_0[6:0];
    assign _5895 = { _5894,
                     _2562 };
    assign _5898 = _373 ? _5897 : _5895;
    assign _5899 = _2204 ? _5898 : _5893;
    assign _5900 = _2195 ? _5899 : _5893;
    assign _5901 = _2180 ? _5900 : _5893;
    assign _5902 = _2571 ? _5893 : _5901;
    assign _5890 = g_data_left_0 ? _5078 : g_byte_0;
    assign _5891 = _2179 ? g_byte_0 : _5890;
    assign _5892 = _2240 ? _5891 : g_byte_0;
    assign _5893 = _2232 ? _5892 : g_byte_0;
    assign _5903 = _2171 ? _5902 : _5893;
    assign _371 = _5903;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            g_byte_0 <= _1591;
        else
            g_byte_0 <= _371;
    end
    assign _5078 = _2836 ? _5077 : g_byte_0;
    assign _5079 = _5078[0:0];
    assign _5087 = { _5079,
                     _5080,
                     _5081,
                     _5082,
                     _5083,
                     _5084,
                     _5085,
                     _5086 };
    assign _373 = host_lane0_lsb_first;
    assign _5088 = _373 ? _5078 : _5087;
    assign _5089 = _5088[0:0];
    assign _5911 = g_bitpos_0 + _2572;
    assign _375 = host_lane0_skip;
    assign _2200 = g_cnt_0[5:0];
    assign _2201 = _2200 < _375;
    assign _2202 = ~ _2201;
    assign _2196 = g_cnt_0[15:6];
    assign _2198 = _2196 == _1427;
    assign _2199 = ~ _2198;
    assign _2203 = _2199 | _2202;
    assign _2204 = _2195 & _2203;
    assign _5912 = _2204 ? _5911 : _5909;
    assign _5913 = _2195 ? _5912 : _5909;
    assign _5914 = _2180 ? _5913 : _5909;
    assign _5915 = _2571 ? _5909 : _5914;
    assign _5905 = g_bitpos_0 + _2572;
    assign _5906 = g_data_left_0 ? _5905 : g_bitpos_0;
    assign _5907 = _2179 ? g_bitpos_0 : _5906;
    assign _5908 = _2240 ? _5907 : g_bitpos_0;
    assign _5909 = _2232 ? _5908 : g_bitpos_0;
    assign _5916 = _2171 ? _5915 : _5909;
    assign _5918 = _2522 ? _1423 : _5916;
    assign _376 = _5918;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            g_bitpos_0 <= _1423;
        else
            g_bitpos_0 <= _376;
    end
    always @* begin
        case (g_bitpos_0)
        0:
            _5097 = _5089;
        1:
            _5097 = _5090;
        2:
            _5097 = _5091;
        3:
            _5097 = _5092;
        4:
            _5097 = _5093;
        5:
            _5097 = _5094;
        6:
            _5097 = _5095;
        default:
            _5097 = _5096;
        endcase
    end
    assign _378 = host_lane0_crc_inv;
    assign _380 = host_lane0_init;
    assign _5971 = g_crc_0[30:0];
    assign _5973 = { _5971,
                     _1415 };
    assign _5964 = g_crc_0[31:31];
    assign _5965 = _2562 ^ _5964;
    assign _5967 = _5965 ? _389 : _3054;
    assign _5961 = g_crc_0[30:0];
    assign _5963 = { _5961,
                     _1415 };
    assign _5968 = _5963 ^ _5967;
    assign _382 = host_lane0_len_pos;
    assign _5957 = g_cnt_0[5:0];
    assign _5958 = _5957 < _382;
    assign _5959 = ~ _5958;
    assign _5952 = g_cnt_0[15:6];
    assign _5954 = _5952 == _1427;
    assign _5955 = ~ _5954;
    assign _384 = host_lane0_crc_resid;
    assign _5951 = ~ _384;
    assign _5956 = _5951 | _5955;
    assign _5960 = _5956 | _5959;
    assign _5969 = _5960 ? _5968 : _5950;
    assign _2181 = _2171 & _2180;
    assign _2195 = _2181 & g_data_left_0;
    assign _5970 = _2195 ? _5969 : _5950;
    assign _386 = host_lane0_crc_width;
    assign _5928 = g_left_0 - _4752;
    assign _5929 = _4805 ? _5928 : _5926;
    assign _5930 = _2180 ? _5929 : _5926;
    assign _5931 = _2571 ? _5926 : _5930;
    assign _5922 = g_left_0 - _4752;
    assign _5923 = g_data_left_0 ? g_left_0 : _5922;
    assign _5924 = _2179 ? g_left_0 : _5923;
    assign _5925 = _2240 ? _5924 : g_left_0;
    assign _5926 = _2232 ? _5925 : g_left_0;
    assign _5932 = _2171 ? _5931 : _5926;
    assign _5933 = _5920 ? _386 : _5932;
    assign _5935 = _2522 ? _1946 : _5933;
    assign _387 = _5935;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            g_left_0 <= _1946;
        else
            g_left_0 <= _387;
    end
    assign _2238 = g_left_0 == _1946;
    assign _2239 = ~ _2238;
    assign _4803 = ~ g_data_left_0;
    assign _4802 = _2171 & _2180;
    assign _4804 = _4802 & _4803;
    assign _4805 = _4804 & _2239;
    assign _5974 = _4805 ? _5973 : _5970;
    assign _2180 = ~ _2179;
    assign _5975 = _2180 ? _5974 : _5950;
    assign _5976 = _2571 ? _5950 : _5975;
    assign _389 = host_lane0_poly;
    assign _5942 = g_crc_0[31:31];
    assign _5943 = _5099 ^ _5942;
    assign _5945 = _5943 ? _389 : _3054;
    assign _5939 = g_crc_0[30:0];
    assign _5941 = { _5939,
                     _1415 };
    assign _5946 = _5941 ^ _5945;
    assign _5936 = g_crc_0[30:0];
    assign _5938 = { _5936,
                     _1415 };
    assign _5947 = g_data_left_0 ? _5946 : _5938;
    assign _5948 = _2179 ? g_crc_0 : _5947;
    assign _5949 = _2240 ? _5948 : g_crc_0;
    assign _5950 = _2232 ? _5949 : g_crc_0;
    assign _5977 = _2171 ? _5976 : _5950;
    assign _5978 = _2522 ? _380 : _5977;
    assign _5980 = _2520 ? _3054 : _5978;
    assign _390 = _5980;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            g_crc_0 <= _3054;
        else
            g_crc_0 <= _390;
    end
    assign _4809 = g_crc_0[31:31];
    assign _4810 = _4809 ^ _378;
    assign _5098 = g_data_left_0 ? _5097 : _4810;
    assign _5099 = _2179 ? _2568 : _5098;
    assign _5981 = _2240 ? _5099 : g_last_0;
    assign _5982 = _2232 ? _5981 : g_last_0;
    assign _5984 = _2171 ? _5983 : _5982;
    assign _5986 = _2522 ? _2869 : _5984;
    assign _391 = _5986;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            g_last_0 <= vdd;
        else
            g_last_0 <= _391;
    end
    assign _2567 = ~ g_last_0;
    assign _2564 = _398 == _1582;
    assign _2568 = _2564 ? _2567 : gnd;
    assign _5988 = _412 == _1582;
    assign _5989 = _5988 ? _2009 : g_prev_0;
    assign _5990 = _2171 ? _5989 : g_prev_0;
    assign _5992 = _2522 ? _2869 : _5990;
    assign _392 = _5992;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _392;
    end
    assign _2561 = _2009 == g_prev_0;
    assign _5993 = _2100 ? _2009 : _2557;
    assign _5994 = _2171 ? _2557 : _5993;
    assign _393 = _5994;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _2557 <= _1415;
        else
            _2557 <= _393;
    end
    assign _2553 = ~ _2100;
    assign _5996 = _2100 ? _2869 : _2551;
    assign _5998 = _2171 ? _1415 : _5996;
    assign _6000 = _2522 ? _1415 : _5998;
    assign _394 = _6000;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _2551 <= _1415;
        else
            _2551 <= _394;
    end
    assign _2547 = ~ _416;
    assign _2548 = _2020 & _2547;
    assign _2552 = _2548 & _2551;
    assign _2554 = _2552 & _2553;
    assign _2558 = _2554 ? _2557 : _2009;
    assign _2546 = _412 == _1582;
    assign _2562 = _2546 ? _2561 : _2558;
    assign _2569 = _2562 == _2568;
    assign _2570 = ~ _2569;
    assign _2571 = _2179 & _2570;
    assign _6011 = _2571 ? _6006 : _6010;
    assign _6002 = g_cnt_0 + _6261;
    assign _6003 = g_data_left_0 ? _6002 : g_cnt_0;
    assign _6004 = _2179 ? g_cnt_0 : _6003;
    assign _6005 = _2240 ? _6004 : g_cnt_0;
    assign _6006 = _2232 ? _6005 : g_cnt_0;
    assign _6012 = _2171 ? _6011 : _6006;
    assign _6014 = _2522 ? _1541 : _6012;
    assign _395 = _6014;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            g_cnt_0 <= _1541;
        else
            g_cnt_0 <= _395;
    end
    assign g_data_left_0 = g_cnt_0 < _2193;
    assign _2233 = _2179 | g_data_left_0;
    assign _2240 = _2233 | _2239;
    assign _6031 = _2240 ? _6030 : g_run_0;
    assign _6032 = _2232 ? _6031 : g_run_0;
    assign _6050 = _2171 ? _6049 : _6032;
    assign _6052 = _2522 ? _1423 : _6050;
    assign _396 = _6052;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            g_run_0 <= _1423;
        else
            g_run_0 <= _396;
    end
    assign _2178 = g_run_0 == _222;
    assign _398 = host_lane0_stuff;
    assign _2173 = _398 == _3826;
    assign _2174 = ~ _2173;
    assign _2179 = _2174 & _2178;
    assign _2832 = ~ _2179;
    assign _2833 = _2832 & g_data_left_0;
    assign _2836 = _2833 & _2835;
    assign _2167 = ~ _2161;
    assign _2168 = _2164 & _2167;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _2164 <= _1415;
        else
            _2164 <= _2161;
    end
    assign _2165 = ~ _2164;
    assign _2157 = _490[7:7];
    assign _2156 = _490[6:6];
    assign _2155 = _490[5:5];
    assign _2154 = _490[4:4];
    assign _2153 = _490[3:3];
    assign _2152 = _490[2:2];
    assign _2151 = _490[1:1];
    assign _2150 = _490[0:0];
    assign _400 = host_lane0_clk_pin;
    always @* begin
        case (_400)
        0:
            _2158 = _2150;
        1:
            _2158 = _2151;
        2:
            _2158 = _2152;
        3:
            _2158 = _2153;
        4:
            _2158 = _2154;
        5:
            _2158 = _2155;
        6:
            _2158 = _2156;
        default:
            _2158 = _2157;
        endcase
    end
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _2161 <= _1415;
        else
            _2161 <= _2158;
    end
    assign _2166 = _2161 & _2165;
    assign _402 = host_lane0_clk_edge;
    assign _2169 = _402 ? _2168 : _2166;
    assign _2228 = g_ph_0 == _1541;
    assign _2125 = _2100 & _2124;
    assign _2126 = _2125 & g_hoff_0;
    assign _2225 = ~ _2126;
    assign _2224 = ~ _2120;
    assign _2226 = _2224 & _2225;
    assign _2229 = _2226 & _2228;
    assign _2230 = _2023 ? vdd : _2229;
    assign _2231 = _416 ? _2169 : _2230;
    assign _2222 = ~ _421;
    assign _2221 = _1996 | _2220;
    assign _2223 = _2221 & _2222;
    assign _2232 = _2223 & _2231;
    assign _2837 = _2232 & _2836;
    assign _2843 = _2837 & _2842;
    assign _6053 = ~ _421;
    assign _6054 = _423 & _6053;
    assign _6055 = _6054 & _2843;
    assign _6059 = _6055 ? _1415 : _6057;
    assign _6061 = _5226 ? _1415 : _6059;
    assign _6063 = _5224 ? _1415 : _6061;
    assign _403 = _6063;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _2396 <= _1415;
        else
            _2396 <= _403;
    end
    assign _6065 = _2396 | _6064;
    assign _404 = _6065;
    assign _2217 = ~ _421;
    assign _2218 = _423 & _2217;
    assign _2219 = _2018 & _2218;
    assign _2220 = _2219 & _404;
    assign _5127 = _2018 & _2016;
    assign _5126 = _1996 | _883;
    assign _5128 = _5126 | _5127;
    assign _5129 = _5128 | _2220;
    assign _5131 = _5129 & _5130;
    assign _6076 = _5131 ? _6075 : g_ph_0;
    assign _6078 = _2522 ? _1541 : _6076;
    assign _405 = _6078;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            g_ph_0 <= _1541;
        else
            g_ph_0 <= _405;
    end
    assign _2121 = g_ph_0 < _2106;
    assign _2051 = _1708[7:7];
    assign _2050 = _1708[6:6];
    assign _2049 = _1708[5:5];
    assign _2048 = _1708[4:4];
    assign _2047 = _1708[3:3];
    assign _2046 = _1708[2:2];
    assign _2045 = _1708[1:1];
    assign _407 = pins_hn;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _1708 <= _1591;
        else
            _1708 <= _407;
    end
    assign _2044 = _1708[0:0];
    always @* begin
        case (_414)
        0:
            _2052 = _2044;
        1:
            _2052 = _2045;
        2:
            _2052 = _2046;
        3:
            _2052 = _2047;
        4:
            _2052 = _2048;
        5:
            _2052 = _2049;
        6:
            _2052 = _2050;
        default:
            _2052 = _2051;
        endcase
    end
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _2055 <= _1415;
        else
            _2055 <= _2052;
    end
    assign _2056 = _2055 == _2009;
    assign _2075 = ~ g_hoff_0;
    assign _2076 = _2075 & _2056;
    assign _2124 = _2076 ? _2123 : _2121;
    assign _2115 = _2080[17:0];
    assign _2113 = _2080[18:18];
    assign _2114 = ~ _2113;
    assign _2116 = { _2114,
                     _2115 };
    assign _2111 = _2108[17:0];
    assign _2102 = _410[15:1];
    assign _2103 = { _1415,
                     _2102 };
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _2106 <= _1541;
        else
            _2106 <= _2103;
    end
    assign gnd = 1'b0;
    assign _2108 = { gnd,
                     _2106,
                     _1582 };
    assign _2109 = _2108[18:18];
    assign _2110 = ~ _2109;
    assign _2112 = { _2110,
                     _2111 };
    assign _2117 = _2112 < _2116;
    assign _6079 = _2117 | _2124;
    assign _6080 = _2100 & _6079;
    assign _6085 = _6080 ? _6084 : _6083;
    assign _6087 = _2522 ? _1415 : _6085;
    assign _408 = _6087;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            g_hoff_0 <= _1415;
        else
            g_hoff_0 <= _408;
    end
    assign _2058 = g_hoff_0 & _2057;
    assign _2074 = _2058 ? _2073 : _2072;
    assign _2080 = { _2074,
                     _2079,
                     vdd };
    assign _2081 = _2080[18:18];
    assign _2082 = ~ _2081;
    assign _2084 = { _2082,
                     _2083 };
    assign _2039 = _2036[17:0];
    assign _2032 = { _1423,
                     _410 };
    assign _410 = host_lane0_div_int;
    assign _2028 = _410[15:1];
    assign _2030 = { _3826,
                     _2028,
                     _3826 };
    assign _2033 = _2030 - _2032;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _2036 <= _2092;
        else
            _2036 <= _2033;
    end
    assign _2037 = _2036[18:18];
    assign _2038 = ~ _2037;
    assign _2040 = { _2038,
                     _2039 };
    assign _2085 = _2040 < _2084;
    assign _2099 = _2085 & _2098;
    assign _883 = g_mode_0 == _3023;
    assign _2025 = _1996 | _883;
    assign _2024 = _2016 & _2020;
    assign _2026 = _2024 & _2025;
    assign _2100 = _2026 & _2099;
    assign _2118 = _2100 & _2117;
    assign _2120 = _2118 & _2119;
    assign _2146 = _2120 ? _2145 : _2144;
    assign _412 = host_lane0_code;
    assign _2020 = _412 == _1583;
    assign _2021 = ~ _2020;
    assign _2022 = _2018 | _2021;
    assign _2015 = ~ _416;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _2012 <= _1415;
        else
            _2012 <= _2009;
    end
    assign _2005 = _490[7:7];
    assign _2004 = _490[6:6];
    assign _2003 = _490[5:5];
    assign _2002 = _490[4:4];
    assign _2001 = _490[3:3];
    assign _2000 = _490[2:2];
    assign _1999 = _490[1:1];
    assign _1998 = _490[0:0];
    assign _414 = host_lane0_data_pin;
    always @* begin
        case (_414)
        0:
            _2006 = _1998;
        1:
            _2006 = _1999;
        2:
            _2006 = _2000;
        3:
            _2006 = _2001;
        4:
            _2006 = _2002;
        5:
            _2006 = _2003;
        6:
            _2006 = _2004;
        default:
            _2006 = _2005;
        endcase
    end
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _2009 <= _1415;
        else
            _2009 <= _2006;
    end
    assign _2013 = _2009 ^ _2012;
    assign _2014 = _421 & _2013;
    assign _2016 = _2014 & _2015;
    assign _2023 = _2016 & _2022;
    assign _2149 = _2023 ? _2148 : _2146;
    assign _416 = host_lane0_clk_pin_en;
    assign _2170 = _416 ? _2169 : _2149;
    assign _1996 = g_mode_0 == _1583;
    assign _1997 = _1996 & _421;
    assign _2171 = _1997 & _2170;
    assign _6149 = _2171 ? _6148 : _6097;
    assign _2215 = _418 == _2541;
    assign _6151 = _2215 ? _3826 : _6149;
    assign _5920 = _418 == _2918;
    assign _6158 = _5920 ? _6157 : _6151;
    assign _2522 = _418 == _2572;
    assign _6165 = _2522 ? _6164 : _6158;
    assign _2519 = _418 == _2542;
    assign _2520 = _2519 | _455;
    assign _6167 = _2520 ? _3826 : _6165;
    assign _417 = _6167;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            g_mode_0 <= _3826;
        else
            g_mode_0 <= _417;
    end
    assign _2018 = g_mode_0 == _1582;
    assign _2392 = _2018 | _1996;
    assign _5226 = _418 == _2572;
    assign _6173 = _5226 ? _2869 : _2390;
    assign _5222 = _418 == _2542;
    assign _3880 = _991[90:88];
    assign _3879 = _985[90:88];
    assign _3878 = _979[90:88];
    assign _3877 = _486[90:88];
    always @* begin
        case (f_winner)
        0:
            f_w_tx_pin = _3877;
        1:
            f_w_tx_pin = _3878;
        2:
            f_w_tx_pin = _3879;
        default:
            f_w_tx_pin = _3880;
        endcase
    end
    assign _3873 = _991[87:87];
    assign _3872 = _985[87:87];
    assign _3871 = _979[87:87];
    assign _3870 = _486[87:87];
    always @* begin
        case (f_winner)
        0:
            _3874 = _3870;
        1:
            _3874 = _3871;
        2:
            _3874 = _3872;
        default:
            _3874 = _3873;
        endcase
    end
    assign _6168 = ~ _3874;
    assign _6169 = _1558 & _6168;
    assign _6171 = _6169 ? f_w_tx_pin : _1423;
    assign _418 = _6171;
    assign _5220 = _418 == _2541;
    assign _5223 = _5220 | _5222;
    assign _5224 = _5223 | _455;
    assign _6175 = _5224 ? _1415 : _6173;
    assign _419 = _6175;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _2390 <= _1415;
        else
            _2390 <= _419;
    end
    assign _421 = host_lane0_dir;
    assign _2386 = ~ _421;
    assign _423 = host_pkt0_en;
    assign _2387 = _423 & _2386;
    assign _2391 = _2387 & _2390;
    assign _2393 = _2391 & _2392;
    assign _2398 = _2393 & _2397;
    assign _2403 = _2398 & _2402;
    assign f_pkt_tx_req0 = _2403 & _2282;
    assign _2407 = f_pkt_tx_req0 | _2406;
    assign f_pkt_g0 = _2385 & _2407;
    assign _6176 = f_pkt_g0 & _2406;
    assign _6178 = _6176 | _6177;
    assign _6180 = _6178 | _6179;
    assign _425 = host_spec_locs_we;
    assign f_spec_we = _425 & _1616;
    assign _6182 = f_spec_we ? _1415 : _6180;
    assign _426 = _6182;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _1932 <= _1415;
        else
            _1932 <= _426;
    end
    assign _2384 = ~ _1932;
    assign _1961 = ~ f_sweeping;
    assign _428 = host_rec_we;
    assign _1960 = _428 & _1616;
    assign f_store_we = _1960 & _1961;
    assign _6186 = f_pf_n + _2572;
    assign _6187 = _6184 ? _6186 : f_pf_n;
    assign _6189 = _4170 ? _1423 : _6187;
    assign _6190 = _5063 ? _1423 : _6189;
    assign _429 = _6190;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            f_pf_n <= _1423;
        else
            f_pf_n <= _429;
    end
    assign _1955 = f_pf_n[2:2];
    assign _1956 = ~ _1955;
    assign _1951 = f_beat_r < _2542;
    assign _1957 = _1949 ? _1956 : _1951;
    assign f_fetch_rd = f_in_fetch & _1957;
    assign _1959 = f_fetch_rd | f_sweeping;
    assign _1963 = _1959 | f_store_we;
    assign _2383 = ~ _1963;
    assign _2385 = _2383 & _2384;
    assign _2450 = _2385 & _2449;
    assign _2453 = _2450 & _2452;
    assign _2455 = _2453 & _2454;
    assign _2456 = _2455 & f_in_eval;
    assign _2457 = _2456 & _450;
    assign _2458 = _2457 & f_pf_on;
    assign _2461 = _2458 & _2460;
    assign _6184 = _2461 | _6183;
    assign _6192 = _4170 ? _1415 : _6184;
    assign _6193 = _5063 ? _1415 : _6192;
    assign _430 = _6193;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            f_pf_infl <= _1415;
        else
            f_pf_infl <= _430;
    end
    assign _6197 = f_pf_infl & _6196;
    assign _6198 = _6197 ? _260 : f_shadow0;
    assign _431 = _6198;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            f_shadow0 <= _474;
        else
            f_shadow0 <= _431;
    end
    assign _2822 = f_shadow0[63:0];
    assign _4958 = _2822[26:24];
    assign _4957 = _584[26:24];
    assign _4959 = _1949 ? _4958 : _4957;
    assign _4955 = _991[93:91];
    assign _4954 = _985[93:91];
    assign _4953 = _979[93:91];
    assign _4952 = _486[93:91];
    always @* begin
        case (f_winner)
        0:
            _4956 = _4952;
        1:
            _4956 = _4953;
        2:
            _4956 = _4954;
        default:
            _4956 = _4955;
        endcase
    end
    assign f_a_rst = f_entry_now ? _4959 : _4956;
    assign _6199 = f_a_rst[1:1];
    assign _6200 = f_act_en & _6199;
    assign _6210 = _6200 ? _6209 : _6207;
    assign _6212 = _2947 ? _1541 : _6210;
    assign _432 = _6212;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _529 <= _1541;
        else
            _529 <= _432;
    end
    assign _1023 = _979[25:24];
    always @* begin
        case (_1023)
        0:
            _1024 = f_clk0;
        1:
            _1024 = _529;
        2:
            _1024 = _532;
        default:
            _1024 = _532;
        endcase
    end
    assign _1026 = _1024 == _1412;
    assign _1117 = _1026 ? _1116 : _1113;
    assign _512 = { f_in_eval,
                    f_in_eval };
    assign _513 = { _512,
                    _512 };
    assign _514 = { _513,
                    _513 };
    assign _991 = f_rec[511:400];
    assign f_chgmask3 = _991[23:16];
    assign _985 = f_rec[399:288];
    assign f_chgmask2 = _985[23:16];
    assign f_chgmask0 = _486[23:16];
    always @* begin
        case (f_winner)
        0:
            _6218 = f_chgmask0;
        1:
            _6218 = f_chgmask1;
        2:
            _6218 = f_chgmask2;
        default:
            _6218 = f_chgmask3;
        endcase
    end
    assign _6219 = _1558 ? _6218 : _1591;
    assign _6220 = ~ _6219;
    assign f_watch = _584[57:50];
    assign _6215 = ~ f_watch;
    assign _6216 = f_changed_all & _6215;
    assign _6221 = _6216 & _6220;
    assign _434 = host_keep_chg;
    assign _6213 = f_in_eval & _434;
    assign _6222 = _6213 ? _6221 : _1591;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _6225 <= _1591;
        else
            _6225 <= _6222;
    end
    assign f_kept = _6225;
    assign _515 = f_kept & _514;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _509 <= _1591;
        else
            _509 <= _493;
    end
    assign f_chg_now = _493 ^ _509;
    assign _6227 = _470 == _1583;
    assign _6229 = _6227 ? _1591 : f_changed;
    assign _6226 = _470 == _1582;
    assign _6230 = _6226 ? f_changed_all : _6229;
    assign _6232 = _2947 ? _1591 : _6230;
    assign _436 = _6232;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            f_changed <= _1591;
        else
            f_changed <= _436;
    end
    assign _511 = f_changed | f_chg_now;
    assign f_changed_all = _511 | _515;
    assign _1017 = f_changed_all & f_chgmask1;
    assign _1019 = _1017 == _1591;
    assign _1020 = ~ _1019;
    assign f_chgmask1 = _979[23:16];
    assign _1016 = f_chgmask1 == _1591;
    assign _1021 = _1016 | _1020;
    assign _1010 = _979[7:0];
    assign _1008 = _979[15:8];
    assign _438 = pins_in;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _490 <= _1591;
        else
            _490 <= _438;
    end
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _493 <= _1591;
        else
            _493 <= _490;
    end
    assign _1009 = _493 ^ _1008;
    assign _1011 = _1009 & _1010;
    assign _1013 = _1011 == _1591;
    assign _979 = f_rec[287:176];
    assign f_valid1 = _979[111:111];
    assign _1014 = f_valid1 & _1013;
    assign _1022 = _1014 & _1021;
    assign _1118 = _1022 & _1117;
    assign _1128 = _1118 & _1127;
    assign _1167 = _1128 & _1166;
    assign _1168 = f_in_eval & _1167;
    assign _1172 = _1168 & _1171;
    assign f_fire1 = _1172 & _1006;
    assign _1344 = f_fire1 ? _1582 : _1342;
    assign f_winner = f_fire0 ? _3826 : _1344;
    always @* begin
        case (f_winner)
        0:
            _6242 = _4124;
        1:
            _6242 = _4128;
        2:
            _6242 = _4133;
        default:
            _6242 = _4138;
        endcase
    end
    assign _6243 = _6242 == _1566;
    assign _6244 = ~ _6243;
    assign _6245 = _6244 ? _6242 : _1566;
    assign _440 = host_recover_loc;
    assign _6236 = _2947 ? _440 : _6235;
    assign _441 = _6236;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _6235 <= _1946;
        else
            _6235 <= _441;
    end
    assign f_policy = _584[59:58];
    assign _6239 = f_policy == _1583;
    assign _6240 = _6239 ? _6235 : _1566;
    assign _6241 = f_viol_now ? _6240 : _1566;
    assign _6246 = _1558 ? _6245 : _6241;
    assign _6237 = _470 == _1583;
    assign _6247 = _6237 ? _6246 : _1566;
    assign _6248 = _2947 ? _149 : _6247;
    assign _442 = _6248;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _1566 <= _1946;
        else
            _1566 <= _442;
    end
    assign _4124 = _486[110:105];
    assign _4125 = _4124 == _1566;
    assign _4126 = ~ _4125;
    assign _4127 = f_valid0 & _4126;
    assign _4132 = _4127 | _4131;
    assign _4137 = _4132 | _4136;
    assign _4142 = _4137 | _4141;
    assign _4123 = f_in_eval & _450;
    assign _4143 = _4123 & _4142;
    assign _4170 = _4143 & _4169;
    assign _6250 = _4170 ? _2869 : f_pf_on;
    assign _5061 = ~ _1949;
    assign _5062 = f_in_fetch & _5061;
    assign _5060 = _2947 | _2728;
    assign _5063 = _5060 | _5062;
    assign _6252 = _5063 ? _1415 : _6250;
    assign _443 = _6252;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            f_pf_on <= _1415;
        else
            f_pf_on <= _443;
    end
    assign vdd = 1'b1;
    assign _445 = clear;
    assign _447 = clock;
    assign _6253 = ~ _2728;
    assign _6254 = _1949 & _6253;
    assign _448 = _6254;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _1938 <= _1415;
        else
            _1938 <= _448;
    end
    assign _450 = host_fetch_ahead;
    assign _1939 = _450 | _1938;
    assign _1934 = f_beat_r == _1423;
    assign _1935 = f_in_fetch & _1934;
    assign _1940 = _1935 & _1939;
    assign _1944 = _1940 & f_pf_on;
    assign _1949 = _1944 & _1948;
    assign _2728 = _1949 & _2727;
    assign _2718 = f_beat_r == _2542;
    assign _2719 = f_in_fetch & _2718;
    assign f_entry_now = _2719 | _2728;
    assign f_act_en = f_entry_now | _1558;
    assign _6256 = f_act_en & _6255;
    assign _6266 = _6256 ? _6265 : _6263;
    assign _6268 = _2947 ? _1541 : _6266;
    assign _451 = _6268;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            f_clk0 <= _1541;
        else
            f_clk0 <= _451;
    end
    assign _3003 = _584[33:32];
    always @* begin
        case (_3003)
        0:
            _3004 = f_clk0;
        1:
            _3004 = _529;
        2:
            _3004 = _532;
        default:
            _3004 = _532;
        endcase
    end
    assign _3002 = _584[49:34];
    assign _3005 = _3002 < _3004;
    assign _584 = f_rec[63:0];
    assign _3000 = _584[31:31];
    assign _2998 = ~ _1558;
    assign _2999 = f_in_eval & _2998;
    assign _3001 = _2999 & _3000;
    assign _3006 = _3001 & _3005;
    assign _3011 = _3006 & _3010;
    assign _3019 = _3011 | f_unexp_now;
    assign f_viol_now = _3019 | f_amb_now;
    assign _6274 = f_viol_now ? _6273 : f_beat_r;
    assign _6277 = _1558 ? _6276 : _6274;
    assign _6270 = _470 == _1583;
    assign _6278 = _6270 ? _6277 : f_beat_r;
    assign _6269 = _470 == _1582;
    assign _6283 = _6269 ? _6282 : _6278;
    assign _6285 = _2947 ? _1423 : _6283;
    assign _452 = _6285;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            f_beat_r <= _1423;
        else
            f_beat_r <= _452;
    end
    assign _544 = f_beat_r == _1423;
    assign f_in_fetch = _470 == _1582;
    assign _545 = f_in_fetch & _544;
    assign _6290 = _545 ? _1359 : _6289;
    assign _6286 = _470 == _1582;
    assign _6291 = _6286 ? _6290 : _475;
    assign _453 = _6291;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _475 <= _474;
        else
            _475 <= _453;
    end
    assign f_rec = { _475,
                     _478,
                     _481,
                     _484 };
    assign _486 = f_rec[175:64];
    assign f_valid0 = _486[111:111];
    assign _500 = f_valid0 & _499;
    assign _522 = _500 & _521;
    assign _834 = _522 & _833;
    assign _917 = _834 & _916;
    assign _964 = _917 & _963;
    assign f_in_eval = _470 == _1583;
    assign _965 = f_in_eval & _964;
    assign _974 = _965 & _973;
    assign f_fire0 = _974 & _1006;
    assign _1443 = f_fire0 | f_fire1;
    assign _1444 = _1443 | f_fire2;
    assign _1558 = _1444 | f_fire3;
    assign _6310 = _1558 ? _6309 : _6307;
    assign _6295 = _470 == _3023;
    assign _6297 = _6295 ? _3826 : _470;
    assign _6293 = _470 == _1583;
    assign _6311 = _6293 ? _6310 : _6297;
    assign _6292 = _470 == _1582;
    assign _6314 = _6292 ? _6313 : _6311;
    assign _455 = host_stop;
    assign _6316 = _455 ? _3826 : _6314;
    assign _6318 = _2947 ? _1582 : _6316;
    assign _456 = _6318;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            _470 <= _3826;
        else
            _470 <= _456;
    end
    assign _1616 = _470 == _3826;
    assign _458 = host_verify;
    assign _3993 = _458 & _1616;
    assign _3995 = _3993 & _3994;
    assign _6320 = _3995 ? _2869 : f_sweeping;
    assign _6330 = f_sweeping ? _6329 : _6320;
    assign _459 = _6330;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            f_sweeping <= _1415;
        else
            f_sweeping <= _459;
    end
    assign _6343 = f_sweeping ? _6342 : _6336;
    assign _460 = _6343;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            f_image_valid <= _1415;
        else
            f_image_valid <= _460;
    end
    assign _462 = host_start;
    assign _2946 = _462 & f_image_valid;
    assign _2947 = _2946 & _2897;
    assign _6378 = _2947 ? _1591 : _6376;
    assign _463 = _6378;
    always @(posedge _447 or posedge _445) begin
        if (_445)
            f_pout <= _1591;
        else
            f_pout <= _463;
    end
    assign _3918 = f_pout[7:7];
    assign _465 = host_pin_src;
    assign _3914 = _465[23:21];
    always @* begin
        case (_3914)
        0:
            _3925 = _3918;
        1:
            _3925 = f_lane0_out;
        2:
            _3925 = _3919;
        3:
            _3925 = _3920;
        4:
            _3925 = _3922;
        5:
            _3925 = f_lane1_out;
        6:
            _3925 = _3923;
        default:
            _3925 = _3924;
        endcase
    end
    assign _3989 = { _3925,
                     _3934,
                     _3943,
                     _3952,
                     _3961,
                     _3970,
                     _3979,
                     _3988 };
    assign _6380 = _3989 & _6379;
    assign pins_out = _6380;
    assign pins_oe = _3992;
    assign st_running = _3839;
    assign st_in_entry = f_in_fetch;
    assign st_cur_loc = _1566;
    assign st_accepting = _3838;
    assign st_taken = _3836;
    assign st_taken_edge = _3833;
    assign st_viol = _3830;
    assign st_viol_kind = _3827;
    assign st_timestamp = ts_reg;
    assign st_tx_full = _2647;
    assign st_tx_empty = f_tx_empty;
    assign st_rx_data = _3822;
    assign st_rx_empty = _3608;
    assign st_vlog_data = _3606;
    assign st_vlog_empty = _3047;
    assign st_cov_rdata = _3055;
    assign st_irq = _3051;
    assign st_halted_viol = _2982;
    assign st_rx_overflow = _2975;
    assign st_vlog_overflow = _2957;
    assign st_cov_overrun = _2950;
    assign st_host_err = _2931;
    assign st_host_err_cause = _2936;
    assign st_lane_active = _2876;
    assign st_image_valid = f_image_valid;
    assign st_verify_busy = f_sweeping;
    assign st_tx_collision = _2868;
    assign st_drops = _2815;
    assign st_lane_status = _2642;
    assign st_pkt_busy = _270;
    assign st_pkt_rdata = _2496;
    assign st_pkt_cnt = _2490;
    assign st_cnt = _847;
    assign st_crc = _2489;
    assign st_spec_locs = _1639;
    assign ram_rec_addr = _2486;
    assign ram_rec_re = _2462;
    assign ram_rec_we = _2381;
    assign ram_rec_wdata = _2380;
    assign ram_cov_addr = _1635;
    assign ram_cov_re = _1630;
    assign ram_cov_we = _1627;
    assign ram_cov_wdata = _1614;

endmodule
