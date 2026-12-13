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

    wire [11:0] _1611;
    wire _1608;
    wire _1609;
    wire [11:0] _1610;
    wire _1612;
    wire [11:0] _1613;
    wire [11:0] _1614;
    wire [11:0] _1600;
    wire [11:0] _1438;
    wire [11:0] _1435;
    wire [12:0] _1432;
    wire [9:0] _1429;
    wire [12:0] _1430;
    wire [12:0] _1431;
    wire [2:0] _1425;
    reg [2:0] _1405;
    wire [2:0] _1;
    reg [2:0] _1426;
    wire [12:0] _1427;
    wire [12:0] _1412;
    wire [12:0] _1411;
    wire [15:0] _1406;
    wire _1410;
    wire [12:0] _1413;
    wire [12:0] _2;
    reg [12:0] _1422;
    wire _1428;
    wire [12:0] _1433;
    wire [12:0] _1419;
    wire _1434;
    wire [11:0] _1437;
    wire _1417;
    wire [15:0] _1414;
    wire _1415;
    wire _3;
    reg _1418;
    wire [11:0] _1439;
    wire [11:0] _4;
    reg [11:0] _1601;
    wire [11:0] _1442;
    reg [1:0] _1408;
    reg [15:0] _1409;
    wire [15:0] _1440;
    wire _1441;
    wire [11:0] _1444;
    wire [11:0] _5;
    reg [11:0] _1598;
    wire _1602;
    wire _1603;
    wire [11:0] _1604;
    wire [11:0] _1595;
    wire _1605;
    wire [11:0] _1606;
    wire [7:0] _1593;
    wire _1594;
    wire [11:0] _1607;
    wire [7:0] _1591;
    wire [7:0] _1590;
    wire [1:0] _1585;
    wire [1:0] _1584;
    wire _1573;
    wire _1565;
    wire _1574;
    wire _6;
    reg _1583;
    wire [1:0] _1586;
    wire [6:0] _1580;
    wire [8:0] _1587;
    wire [7:0] _1578;
    wire [8:0] _1579;
    wire [8:0] _1588;
    wire _1589;
    wire [7:0] _1592;
    wire [31:0] _1615;
    wire [31:0] _8;
    wire [31:0] _1616;
    wire _1629;
    wire _1627;
    wire _1622;
    wire _1620;
    wire _1619;
    wire _1621;
    wire _1623;
    wire f_host_cov_we;
    wire _1631;
    wire _1630;
    wire _1632;
    wire [7:0] _12;
    reg [7:0] _1636;
    wire [7:0] _14;
    wire [7:0] _1633;
    wire [7:0] _1637;
    wire [127:0] _17;
    wire [7:0] _2379;
    wire [3:0] _2377;
    wire [3:0] _2376;
    wire _2378;
    wire [7:0] _2380;
    wire [7:0] _2374;
    wire [3:0] _2372;
    wire [3:0] _2371;
    wire _2373;
    wire [7:0] _2375;
    wire [7:0] _2369;
    wire [3:0] _2367;
    wire [3:0] _2366;
    wire _2368;
    wire [7:0] _2370;
    wire [7:0] _2364;
    wire [3:0] _2362;
    wire [3:0] _2361;
    wire _2363;
    wire [7:0] _2365;
    wire [7:0] _2359;
    wire [3:0] _2357;
    wire [3:0] _2356;
    wire _2358;
    wire [7:0] _2360;
    wire [7:0] _2354;
    wire [3:0] _2352;
    wire [3:0] _2351;
    wire _2353;
    wire [7:0] _2355;
    wire [7:0] _2349;
    wire [3:0] _2347;
    wire [3:0] _2346;
    wire _2348;
    wire [7:0] _2350;
    wire [7:0] _2344;
    wire [3:0] _2342;
    wire [3:0] _2341;
    wire _2343;
    wire [7:0] _2345;
    wire [7:0] _2339;
    wire [3:0] _2337;
    wire [3:0] _2336;
    wire _2338;
    wire [7:0] _2340;
    wire [7:0] _2334;
    wire [3:0] _2332;
    wire [3:0] _2331;
    wire _2333;
    wire [7:0] _2335;
    wire [7:0] _2329;
    wire [3:0] _2327;
    wire [3:0] _2326;
    wire _2328;
    wire [7:0] _2330;
    wire [7:0] _2324;
    wire [3:0] _2322;
    wire [3:0] _2321;
    wire _2323;
    wire [7:0] _2325;
    wire [7:0] _2319;
    wire [3:0] _2317;
    wire [3:0] _2316;
    wire _2318;
    wire [7:0] _2320;
    wire [7:0] _2314;
    wire [3:0] _2312;
    wire [3:0] _2311;
    wire _2313;
    wire [7:0] _2315;
    wire [7:0] _2309;
    wire [3:0] _2307;
    wire [3:0] _2306;
    wire _2308;
    wire [7:0] _2310;
    wire [7:0] _19;
    wire [7:0] _1655;
    wire [7:0] _20;
    reg [7:0] _1654;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _1993;
    wire [7:0] _22;
    reg [7:0] f_pkt_wd1;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _2289;
    wire [7:0] _24;
    reg [7:0] f_pkt_wd0;
    reg [7:0] _2304;
    wire [7:0] _2303;
    wire [3:0] _2301;
    wire [3:0] _2300;
    wire _2302;
    wire [7:0] _2305;
    wire [127:0] _2381;
    wire [127:0] _2382;
    wire _2383;
    wire _2437;
    wire _2448;
    wire _2384;
    wire _2449;
    wire _2464;
    wire [1:0] _2483;
    wire [1:0] _2482;
    wire [1:0] f_beat;
    wire [7:0] _2485;
    wire [7:0] _2480;
    wire [7:0] _29;
    wire [1:0] _2473;
    wire [7:0] _2474;
    wire [7:0] _2472;
    wire [7:0] _2475;
    wire [7:0] _2476;
    wire [7:0] _2481;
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
    wire _2868;
    wire _2830;
    wire _2864;
    wire _2869;
    wire _2871;
    wire _49;
    reg _2867;
    wire [1:0] _2875;
    wire [2:0] _2936;
    wire [2:0] _2938;
    wire [2:0] _54;
    reg [2:0] _2935;
    wire _2931;
    wire [2:0] _2921;
    wire [2:0] _2917;
    wire [2:0] _2918;
    wire [2:0] _2922;
    wire [2:0] _2913;
    wire [2:0] _2912;
    wire [2:0] _2914;
    wire [2:0] _2911;
    wire [2:0] _2915;
    wire [2:0] _2923;
    wire _2906;
    wire _2902;
    wire _2903;
    wire _2904;
    wire _2905;
    wire _2907;
    wire _2908;
    wire _2897;
    wire _2898;
    wire _2899;
    wire _2889;
    wire _2890;
    wire [1:0] _57;
    wire _2887;
    wire _2888;
    wire _2891;
    wire _2900;
    wire _58;
    reg _1577;
    wire _2883;
    wire _2882;
    wire _2884;
    wire _2880;
    wire _60;
    wire _62;
    wire _2879;
    wire _2881;
    wire _2885;
    wire _2877;
    wire _2876;
    wire _2878;
    wire _2886;
    wire _2901;
    wire _2909;
    wire [2:0] _2924;
    wire _2926;
    wire _2927;
    wire _2932;
    wire _2940;
    wire _64;
    wire _2942;
    wire _65;
    reg _2930;
    wire [7:0] _67;
    reg [7:0] _1572;
    wire [7:0] _1569;
    wire _2800;
    wire _2801;
    wire _2943;
    wire _2944;
    wire _68;
    reg _1564;
    wire _70;
    wire _1561;
    wire _2799;
    wire _2802;
    wire _2951;
    wire _2953;
    wire _71;
    reg _2949;
    wire _2786;
    wire _2958;
    wire _2960;
    wire _73;
    reg _2956;
    wire _2961;
    wire f_pkt_drop1;
    wire _75;
    wire _2963;
    wire f_pkt_drop0;
    wire _76;
    wire _2970;
    wire _2968;
    wire _2768;
    wire _2761;
    wire _2769;
    wire _2685;
    wire _2681;
    wire _2686;
    wire _2965;
    wire _77;
    wire _2966;
    wire _2967;
    wire _2969;
    wire _2971;
    wire _2976;
    wire _2978;
    wire _78;
    reg _2974;
    wire _2983;
    wire _2982;
    wire _2984;
    wire _2985;
    wire _2990;
    wire _82;
    wire _2992;
    wire _2994;
    wire _83;
    reg _2988;
    wire _3023;
    wire _3025;
    wire _3021;
    wire _3027;
    wire _3028;
    wire _3029;
    wire _2996;
    wire _3030;
    wire _3032;
    wire _84;
    reg _2981;
    wire _3047;
    wire [4:0] _86;
    wire [5:0] _3040;
    wire _3041;
    wire _3042;
    wire _88;
    wire _3043;
    wire [4:0] _3035;
    wire [4:0] _3033;
    wire [4:0] _90;
    wire _3034;
    wire [4:0] _3036;
    wire [5:0] _3037;
    wire _3038;
    wire _3039;
    wire _3044;
    wire _3048;
    wire _3049;
    wire _3050;
    wire [31:0] _93;
    wire [31:0] _3053;
    wire _3051;
    wire _3052;
    wire [31:0] _3054;
    wire _3602;
    wire _3603;
    wire [47:0] _3600;
    reg [47:0] _3604;
    wire _3596;
    wire _3597;
    reg [47:0] _3598;
    wire _3590;
    wire _3591;
    reg [47:0] _3592;
    wire _3584;
    wire _3585;
    reg [47:0] _3586;
    wire _3578;
    wire _3579;
    reg [47:0] _3580;
    wire _3572;
    wire _3573;
    reg [47:0] _3574;
    wire _3566;
    wire _3567;
    reg [47:0] _3568;
    wire [2:0] _3061;
    wire [2:0] _3062;
    wire [2:0] _96;
    reg [2:0] _3059;
    wire _3560;
    wire _3561;
    wire [2:0] _3530;
    wire [28:0] _3070;
    wire [28:0] _3072;
    wire [28:0] _3073;
    wire [2:0] _3066;
    wire _3068;
    wire [28:0] _3074;
    wire [28:0] _97;
    reg [28:0] ts_hi_m1_n;
    wire [28:0] ts_hi_m1;
    wire [28:0] _3527;
    wire [2:0] _3092;
    wire _3088;
    wire _3089;
    wire _3086;
    wire _3090;
    wire [2:0] _3093;
    wire _3083;
    wire _3084;
    wire _3081;
    wire _3080;
    wire _3082;
    wire _3085;
    wire [2:0] _3095;
    wire _3076;
    wire [2:0] _3096;
    wire [2:0] _98;
    reg [2:0] _3079;
    wire _3518;
    wire [2:0] _3520;
    wire [2:0] _3113;
    wire _3109;
    wire _3110;
    wire _3107;
    wire _3111;
    wire [2:0] _3114;
    wire _3104;
    wire _3105;
    wire _3102;
    wire _3101;
    wire _3103;
    wire _3106;
    wire [2:0] _3116;
    wire _3097;
    wire [2:0] _3117;
    wire [2:0] _99;
    reg [2:0] _3100;
    wire _3515;
    wire [2:0] _3517;
    wire [2:0] _3521;
    wire [2:0] _3134;
    wire _3130;
    wire _3131;
    wire _3128;
    wire _3132;
    wire [2:0] _3135;
    wire _3125;
    wire _3126;
    wire _3123;
    wire _3122;
    wire _3124;
    wire _3127;
    wire [2:0] _3137;
    wire _3118;
    wire [2:0] _3138;
    wire [2:0] _100;
    reg [2:0] _3121;
    wire _3511;
    wire [2:0] _3513;
    wire [2:0] _3155;
    wire _3151;
    wire _3152;
    wire _3149;
    wire _3153;
    wire [2:0] _3156;
    wire _3146;
    wire _3147;
    wire _3144;
    wire _3143;
    wire _3145;
    wire _3148;
    wire [2:0] _3158;
    wire _3139;
    wire [2:0] _3159;
    wire [2:0] _101;
    reg [2:0] _3142;
    wire _3508;
    wire [2:0] _3510;
    wire [2:0] _3514;
    wire [2:0] _3522;
    wire [2:0] _3176;
    wire _3172;
    wire _3173;
    wire _3170;
    wire _3174;
    wire [2:0] _3177;
    wire _3167;
    wire _3168;
    wire _3165;
    wire _3164;
    wire _3166;
    wire _3169;
    wire [2:0] _3179;
    wire _3160;
    wire [2:0] _3180;
    wire [2:0] _102;
    reg [2:0] _3163;
    wire _3503;
    wire [2:0] _3505;
    wire [2:0] _3197;
    wire _3193;
    wire _3194;
    wire _3191;
    wire _3195;
    wire [2:0] _3198;
    wire _3188;
    wire _3189;
    wire _3186;
    wire _3185;
    wire _3187;
    wire _3190;
    wire [2:0] _3200;
    wire _3181;
    wire [2:0] _3201;
    wire [2:0] _103;
    reg [2:0] _3184;
    wire _3500;
    wire [2:0] _3502;
    wire [2:0] _3506;
    wire [2:0] _3218;
    wire _3214;
    wire _3215;
    wire _3212;
    wire _3216;
    wire [2:0] _3219;
    wire _3209;
    wire _3210;
    wire _3207;
    wire _3206;
    wire _3208;
    wire _3211;
    wire [2:0] _3221;
    wire _3202;
    wire [2:0] _3222;
    wire [2:0] _104;
    reg [2:0] _3205;
    wire _3496;
    wire [2:0] _3498;
    wire [2:0] _3239;
    wire _3235;
    wire _3236;
    wire _3233;
    wire _3237;
    wire [2:0] _3240;
    wire _3230;
    wire _3231;
    wire _3228;
    wire _3227;
    wire _3229;
    wire _3232;
    wire [2:0] _3242;
    wire _3223;
    wire [2:0] _3243;
    wire [2:0] _105;
    reg [2:0] _3226;
    wire _3493;
    wire [2:0] _3495;
    wire [2:0] _3499;
    wire [2:0] _3507;
    wire [2:0] _3523;
    wire _3488;
    wire _3487;
    wire _3489;
    wire _3485;
    wire _3484;
    wire _3486;
    wire _3490;
    wire _3481;
    wire _3480;
    wire _3482;
    wire _3478;
    wire _3477;
    wire _3479;
    wire _3483;
    wire _3491;
    wire [2:0] _3524;
    wire [2:0] _3261;
    wire _3257;
    wire _3258;
    wire _3255;
    wire _3259;
    wire [2:0] _3262;
    wire _3252;
    wire _3253;
    wire _3251;
    wire _3254;
    wire [2:0] _3264;
    wire _3245;
    wire [2:0] _3250;
    wire _3244;
    wire [2:0] _3265;
    wire [2:0] _106;
    reg [2:0] _3248;
    wire _3466;
    wire _3465;
    wire _3467;
    wire [2:0] _3469;
    wire [2:0] _3283;
    wire _3279;
    wire _3280;
    wire _3277;
    wire _3281;
    wire [2:0] _3284;
    wire _3274;
    wire _3275;
    wire _3273;
    wire _3276;
    wire [2:0] _3286;
    wire _3267;
    wire [2:0] _3272;
    wire _3266;
    wire [2:0] _3287;
    wire [2:0] _107;
    reg [2:0] _3270;
    wire _3461;
    wire _3460;
    wire _3462;
    wire [2:0] _3464;
    wire _3470;
    wire [2:0] _3471;
    wire [2:0] _3305;
    wire _3301;
    wire _3302;
    wire _3299;
    wire _3303;
    wire [2:0] _3306;
    wire _3296;
    wire _3297;
    wire _3295;
    wire _3298;
    wire [2:0] _3308;
    wire _3289;
    wire [2:0] _3294;
    wire _3288;
    wire [2:0] _3309;
    wire [2:0] _108;
    reg [2:0] _3292;
    wire _3454;
    wire _3453;
    wire _3455;
    wire [2:0] _3457;
    wire [2:0] _3327;
    wire _3323;
    wire _3324;
    wire _3321;
    wire _3325;
    wire [2:0] _3328;
    wire _3318;
    wire _3319;
    wire _3317;
    wire _3320;
    wire [2:0] _3330;
    wire _3311;
    wire [2:0] _3316;
    wire _3310;
    wire [2:0] _3331;
    wire [2:0] _109;
    reg [2:0] _3314;
    wire _3449;
    wire _3448;
    wire _3450;
    wire [2:0] _3452;
    wire _3458;
    wire [2:0] _3459;
    wire _3472;
    wire [2:0] _3473;
    wire [2:0] _3349;
    wire _3345;
    wire _3346;
    wire _3343;
    wire _3347;
    wire [2:0] _3350;
    wire _3340;
    wire _3341;
    wire _3339;
    wire _3342;
    wire [2:0] _3352;
    wire _3333;
    wire [2:0] _3338;
    wire _3332;
    wire [2:0] _3353;
    wire [2:0] _110;
    reg [2:0] _3336;
    wire _3440;
    wire _3439;
    wire _3441;
    wire [2:0] _3443;
    wire [2:0] _3371;
    wire _3367;
    wire _3368;
    wire _3365;
    wire _3369;
    wire [2:0] _3372;
    wire _3362;
    wire _3363;
    wire _3361;
    wire _3364;
    wire [2:0] _3374;
    wire _3355;
    wire [2:0] _3360;
    wire _3354;
    wire [2:0] _3375;
    wire [2:0] _111;
    reg [2:0] _3358;
    wire _3435;
    wire _3434;
    wire _3436;
    wire [2:0] _3438;
    wire _3444;
    wire [2:0] _3445;
    wire [2:0] _3393;
    wire _3389;
    wire _3390;
    wire _3387;
    wire _3391;
    wire [2:0] _3394;
    wire _3384;
    wire _3385;
    wire _3383;
    wire _3386;
    wire [2:0] _3396;
    wire _3377;
    wire [2:0] _3382;
    wire _3376;
    wire [2:0] _3397;
    wire [2:0] _112;
    reg [2:0] _3380;
    wire _3428;
    wire _3427;
    wire _3429;
    wire [2:0] _3431;
    wire [2:0] _3415;
    wire _3411;
    wire _3412;
    wire _3409;
    wire _3413;
    wire [2:0] _3416;
    wire _3406;
    wire _3407;
    wire _3405;
    wire _3408;
    wire [2:0] _3418;
    wire _3399;
    wire [2:0] _3404;
    wire _3398;
    wire [2:0] _3419;
    wire [2:0] _113;
    reg [2:0] _3402;
    wire _3423;
    wire _3422;
    wire _3424;
    wire [2:0] _3426;
    wire _3432;
    wire [2:0] _3433;
    wire _3446;
    wire [2:0] _3447;
    wire _3474;
    wire [2:0] _3475;
    wire [2:0] _3476;
    wire [2:0] _3525;
    wire [2:0] _3420;
    wire _3526;
    wire [28:0] _3529;
    wire [31:0] _3531;
    wire [47:0] _3535;
    reg [47:0] _3538;
    wire [47:0] _114;
    reg [47:0] _3562;
    wire [2:0] _3555;
    wire [3:0] _3545;
    wire [3:0] _3543;
    wire [3:0] _3546;
    wire _2785;
    wire _3055;
    wire _3056;
    wire _3541;
    wire [3:0] _3547;
    reg [3:0] _3550;
    wire [3:0] _115;
    wire _3046;
    wire _3539;
    wire _117;
    wire _3540;
    wire [2:0] _3556;
    wire [2:0] _118;
    reg [2:0] _3553;
    reg [47:0] _3605;
    wire [4:0] _3817;
    wire _3818;
    wire _3819;
    reg [7:0] _3820;
    wire [4:0] _3811;
    wire _3812;
    wire _3813;
    reg [7:0] _3814;
    wire [4:0] _3805;
    wire _3806;
    wire _3807;
    reg [7:0] _3808;
    wire [4:0] _3799;
    wire _3800;
    wire _3801;
    reg [7:0] _3802;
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
    wire _3638;
    wire _3639;
    reg [7:0] _3640;
    wire [4:0] _3618;
    wire [4:0] _3619;
    wire [4:0] _3613;
    wire [4:0] _3614;
    wire [4:0] _3620;
    reg [4:0] _3623;
    wire [4:0] _121;
    wire _3632;
    wire _3633;
    reg [7:0] _3634;
    wire [4:0] _3627;
    wire [4:0] _3628;
    wire [4:0] _122;
    reg [4:0] _3617;
    reg [7:0] _3821;
    wire [31:0] _3822;
    wire [31:0] _3823;
    wire [31:0] _126;
    reg [31:0] ts_reg;
    wire [1:0] _3825;
    wire [1:0] _3532;
    wire [1:0] _3534;
    reg [1:0] _3826;
    reg _3829;
    reg [1:0] _3832;
    reg _3835;
    wire _3836;
    wire _3837;
    wire _3838;
    wire [7:0] _3989;
    wire [7:0] _3990;
    wire [7:0] _3863;
    wire [7:0] _3862;
    wire [7:0] _3864;
    wire [7:0] _3860;
    wire [7:0] _3859;
    wire [7:0] _3858;
    wire [7:0] _3857;
    reg [7:0] _3861;
    wire [7:0] _3865;
    wire [7:0] _3866;
    wire [7:0] _3855;
    wire [7:0] _3856;
    wire [7:0] _3867;
    wire [7:0] _3907;
    wire [7:0] _3908;
    wire [7:0] _3910;
    wire [7:0] _3912;
    wire [7:0] _136;
    reg [7:0] f_poe;
    wire [7:0] _3991;
    wire [7:0] _139;
    wire [7:0] _6393;
    wire _3986;
    wire _3985;
    wire _3983;
    wire _3984;
    wire _3982;
    wire _3981;
    wire _3980;
    wire [2:0] _3979;
    reg _3987;
    wire _3977;
    wire _3976;
    wire _3974;
    wire _3975;
    wire _3973;
    wire _3972;
    wire _3971;
    wire [2:0] _3970;
    reg _3978;
    wire _3968;
    wire _3967;
    wire _3965;
    wire _3966;
    wire _3964;
    wire _3963;
    wire _3962;
    wire [2:0] _3961;
    reg _3969;
    wire _3959;
    wire _3958;
    wire _3956;
    wire _3957;
    wire _3955;
    wire _3954;
    wire _3953;
    wire [2:0] _3952;
    reg _3960;
    wire _3950;
    wire _3949;
    wire _3947;
    wire _3948;
    wire _3946;
    wire _3945;
    wire _3944;
    wire [2:0] _3943;
    reg _3951;
    wire _3941;
    wire _3940;
    wire _3938;
    wire _3939;
    wire _3937;
    wire _3936;
    wire _3935;
    wire [2:0] _3934;
    reg _3942;
    wire _3932;
    wire _3931;
    wire _3929;
    wire _3930;
    wire _3928;
    wire _3927;
    wire _3926;
    wire [2:0] _3925;
    reg _3933;
    wire _3923;
    wire _3922;
    wire _3920;
    wire _3921;
    wire _3919;
    wire _3918;
    wire [3:0] _6384;
    wire [7:0] _6386;
    wire [5:0] _6380;
    wire [7:0] _6382;
    wire [6:0] _6376;
    wire [7:0] _6378;
    wire _6375;
    wire [7:0] _6379;
    wire _6374;
    wire [7:0] _6383;
    wire _6373;
    wire [7:0] _6387;
    wire [7:0] _6388;
    wire [3:0] _3902;
    wire [7:0] _3904;
    wire [5:0] _3898;
    wire [7:0] _3900;
    wire [6:0] _3894;
    wire [7:0] _3896;
    wire [7:0] _3891;
    wire [7:0] _3890;
    reg [7:0] _3893;
    wire _3883;
    wire [7:0] _3897;
    wire _3882;
    wire [7:0] _3901;
    wire _3881;
    wire [7:0] _3905;
    wire _3868;
    wire f_a_tx_en;
    wire [7:0] _3906;
    wire [7:0] _6371;
    wire [7:0] _6366;
    wire [7:0] _6365;
    wire [7:0] _6367;
    wire [7:0] _6363;
    wire [7:0] _6362;
    wire [7:0] _6361;
    wire [7:0] _6360;
    reg [7:0] _6364;
    wire [7:0] _6368;
    wire [7:0] _6369;
    wire [7:0] _3852;
    wire [7:0] _3851;
    wire [7:0] _3853;
    wire [7:0] _3849;
    wire [7:0] _3848;
    wire [7:0] _3847;
    wire [7:0] _3846;
    reg [7:0] _3850;
    wire [7:0] f_a_mask;
    wire [7:0] _6358;
    wire [7:0] _6359;
    wire [7:0] _6370;
    wire [7:0] _6372;
    wire [7:0] _6389;
    wire _3840;
    wire f_drive;
    wire _3842;
    wire [7:0] _6390;
    wire [6:0] _2894;
    wire _2895;
    wire [6:0] _2892;
    wire _2893;
    wire _2896;
    wire [31:0] _141;
    wire [31:0] _6351;
    wire [31:0] _4103;
    wire [30:0] _4101;
    wire [31:0] _4102;
    wire [31:0] _4104;
    wire [30:0] _4098;
    wire [31:0] _4099;
    wire [30:0] _4091;
    wire [31:0] _4092;
    wire [31:0] _4094;
    wire [30:0] _4088;
    wire [31:0] _4089;
    wire [30:0] _4081;
    wire [31:0] _4082;
    wire [31:0] _4084;
    wire [30:0] _4078;
    wire [31:0] _4079;
    wire [30:0] _4071;
    wire [31:0] _4072;
    wire [31:0] _4074;
    wire [30:0] _4068;
    wire [31:0] _4069;
    wire [30:0] _4061;
    wire [31:0] _4062;
    wire [31:0] _4064;
    wire [30:0] _4058;
    wire [31:0] _4059;
    wire [30:0] _4051;
    wire [31:0] _4052;
    wire [31:0] _4054;
    wire [30:0] _4048;
    wire [31:0] _4049;
    wire [30:0] _4041;
    wire [31:0] _4042;
    wire [31:0] _4044;
    wire [30:0] _4038;
    wire [31:0] _4039;
    wire [30:0] _4031;
    wire [31:0] _4032;
    wire [31:0] _4034;
    wire [30:0] _4028;
    wire [31:0] _4029;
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
    wire [7:0] _4007;
    wire [3:0] _4004;
    wire [3:0] _4006;
    reg [7:0] _4023;
    wire [23:0] _4003;
    wire [31:0] _4024;
    wire _4001;
    wire _4002;
    wire [31:0] _4106;
    wire [31:0] _3999;
    wire [31:0] _4107;
    wire [31:0] _142;
    reg [31:0] _3997;
    wire [31:0] _4025;
    wire _4026;
    wire [31:0] _4035;
    wire _4036;
    wire [31:0] _4045;
    wire _4046;
    wire [31:0] _4055;
    wire _4056;
    wire [31:0] _4065;
    wire _4066;
    wire [31:0] _4075;
    wire _4076;
    wire [31:0] _4085;
    wire _4086;
    wire [31:0] _4095;
    wire _4096;
    wire [31:0] _4105;
    wire [31:0] _6352;
    wire f_sw_match;
    wire _6354;
    wire _6356;
    wire _6345;
    wire _6346;
    wire _6348;
    wire _6350;
    wire [12:0] _4110;
    wire [12:0] _4111;
    wire [12:0] _4109;
    wire [12:0] _4112;
    wire [12:0] _143;
    reg [12:0] f_sw_cnt;
    wire f_sw_last;
    wire _6341;
    wire _145;
    wire _6335;
    wire _6336;
    wire _6337;
    wire _6338;
    wire _6343;
    wire _3993;
    wire [1:0] _6327;
    wire [1:0] _6323;
    wire [1:0] _3022;
    wire _6314;
    wire [1:0] _6316;
    wire _6313;
    wire [1:0] _6318;
    wire _6312;
    wire [1:0] _6320;
    wire [1:0] _6321;
    wire [7:0] _1555;
    wire _1557;
    wire _1548;
    wire [15:0] _1543;
    wire _1544;
    wire _1545;
    wire _1542;
    wire _1546;
    wire _1549;
    wire [3:0] _1539;
    wire _1541;
    wire _1550;
    wire _1537;
    wire _1533;
    wire _1534;
    wire _1531;
    wire _1535;
    wire _1538;
    wire _1529;
    wire [15:0] _1524;
    wire _1525;
    wire _1522;
    wire _1526;
    wire _1520;
    wire _1527;
    wire _1530;
    wire [1:0] _1519;
    reg _1551;
    wire _1518;
    wire _1552;
    wire [15:0] _1503;
    wire _1505;
    wire [16:0] _1498;
    wire [15:0] _1493;
    wire [15:0] _1491;
    wire [15:0] _1490;
    wire _1488;
    wire _1489;
    wire [15:0] _1492;
    wire [15:0] _1494;
    wire [16:0] _1495;
    wire [16:0] _1496;
    reg [16:0] _1499;
    wire _1500;
    wire _1501;
    wire [15:0] _1483;
    wire _1485;
    wire [13:0] _1475;
    wire [16:0] _1476;
    wire [15:0] _1472;
    wire [15:0] _1470;
    wire [15:0] _1469;
    wire _1467;
    wire _1468;
    wire [15:0] _1471;
    wire [15:0] _1473;
    wire [16:0] _1474;
    wire [16:0] _1477;
    reg [16:0] _1480;
    wire [16:0] _1465;
    wire _1481;
    wire _1482;
    wire _1486;
    wire _1502;
    wire [1:0] _1407;
    reg [15:0] _1462;
    wire _1464;
    wire _1506;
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
    wire _1507;
    wire _1517;
    wire _1553;
    wire _1554;
    wire _1558;
    wire f_fire3;
    wire [7:0] _973;
    wire _975;
    wire _961;
    wire _957;
    wire _958;
    wire _955;
    wire _959;
    wire _962;
    wire [3:0] _952;
    wire _954;
    wire _963;
    wire _947;
    wire _943;
    wire _944;
    wire _941;
    wire _945;
    wire _948;
    wire _939;
    wire [15:0] _934;
    wire _935;
    wire _929;
    wire _936;
    wire _927;
    wire _937;
    wire _940;
    wire [1:0] _926;
    reg _964;
    wire _925;
    wire _965;
    wire [15:0] _832;
    wire _834;
    wire [15:0] _822;
    wire [15:0] _820;
    wire [15:0] _819;
    wire _817;
    wire _818;
    wire [15:0] _821;
    wire [15:0] _823;
    wire [16:0] _824;
    wire [16:0] _825;
    reg [16:0] _828;
    wire _829;
    wire _830;
    wire [15:0] _812;
    wire _814;
    wire [16:0] _805;
    wire [15:0] _557;
    wire [15:0] _552;
    wire [15:0] _551;
    wire _549;
    wire _550;
    wire [15:0] _553;
    wire [15:0] _558;
    wire [16:0] _559;
    wire [16:0] _806;
    reg [16:0] _809;
    wire [16:0] _539;
    wire _810;
    wire _811;
    wire _815;
    wire _831;
    wire [1:0] _525;
    reg [15:0] _535;
    wire _537;
    wire _835;
    wire [7:0] _519;
    wire _521;
    wire _522;
    wire _505;
    wire _523;
    wire [7:0] _498;
    wire [7:0] _496;
    wire [7:0] _497;
    wire [7:0] _499;
    wire _501;
    wire [127:0] _476;
    wire _6302;
    wire [127:0] _6303;
    wire [2:0] _6294;
    wire [2:0] _6296;
    wire [2:0] _6290;
    wire _6285;
    wire [2:0] _6287;
    wire [7:0] _3013;
    wire _3015;
    wire _3016;
    wire _3011;
    wire _3012;
    wire f_unexp_now;
    wire _4116;
    wire _4117;
    wire _4119;
    wire _4120;
    wire _4115;
    wire _4113;
    wire _4121;
    wire _146;
    reg _3008;
    wire _3009;
    wire [15:0] _6279;
    wire [15:0] _6275;
    wire [15:0] _6276;
    wire _6272;
    wire _6273;
    wire _6274;
    wire [15:0] _6277;
    wire _6269;
    wire _2725;
    wire _2726;
    wire _2723;
    wire _2727;
    wire _1950;
    wire [5:0] _1948;
    wire [5:0] _4170;
    wire [5:0] _147;
    reg [5:0] f_pf_loc;
    wire [5:0] _4162;
    wire [5:0] _4161;
    wire [5:0] _4163;
    wire _4159;
    wire _4158;
    wire _4160;
    wire [5:0] _4164;
    wire [5:0] _4155;
    wire [5:0] _4154;
    wire [5:0] _4156;
    wire _4152;
    wire _4151;
    wire _4153;
    wire [5:0] _4157;
    wire _1511;
    wire _1510;
    wire _1512;
    wire _1513;
    wire _1514;
    wire [3:0] _1508;
    reg _1515;
    wire _1516;
    wire _4149;
    wire _4147;
    wire _4145;
    wire _840;
    wire _839;
    wire _841;
    wire _845;
    wire _846;
    wire [3:0] _837;
    reg _917;
    wire _918;
    wire _4144;
    wire _4146;
    wire _4148;
    wire _4150;
    wire [5:0] _4165;
    wire _4166;
    wire _4167;
    wire _4143;
    wire _4168;
    wire _4138;
    wire _4139;
    wire _4140;
    wire _4133;
    wire _4134;
    wire _4135;
    wire _4128;
    wire _4129;
    wire _4130;
    wire [5:0] _149;
    wire [5:0] _4137;
    wire [5:0] _4132;
    wire [5:0] _4127;
    wire [7:0] _1337;
    wire _1339;
    wire _1330;
    wire _1326;
    wire _1327;
    wire _1324;
    wire _1328;
    wire _1331;
    wire [3:0] _1321;
    wire _1323;
    wire _1332;
    wire _1319;
    wire _1315;
    wire _1316;
    wire _1313;
    wire _1317;
    wire _1320;
    wire _1311;
    wire [15:0] _1306;
    wire _1307;
    wire _1301;
    wire _1308;
    wire _1299;
    wire _1309;
    wire _1312;
    wire [1:0] _1298;
    reg _1333;
    wire _1297;
    wire _1334;
    wire _1290;
    wire _1289;
    wire _1291;
    wire _1292;
    wire _1293;
    wire [3:0] _1287;
    reg _1294;
    wire _1295;
    wire [15:0] _1282;
    wire _1284;
    wire [15:0] _1272;
    wire [15:0] _1270;
    wire [15:0] _1269;
    wire _1267;
    wire _1268;
    wire [15:0] _1271;
    wire [15:0] _1273;
    wire [16:0] _1274;
    wire [16:0] _1275;
    reg [16:0] _1278;
    wire _1279;
    wire _1280;
    wire [15:0] _1262;
    wire _1264;
    wire [16:0] _1255;
    wire [15:0] _1205;
    wire [15:0] _1200;
    wire [15:0] _1199;
    wire _1197;
    wire _1198;
    wire [15:0] _1201;
    wire [15:0] _1206;
    wire [16:0] _1207;
    wire [16:0] _1256;
    reg [16:0] _1259;
    wire [16:0] _1195;
    wire _1260;
    wire _1261;
    wire _1265;
    wire _1281;
    wire [1:0] _1191;
    reg [15:0] _1192;
    wire _1194;
    wire _1285;
    wire [7:0] _1185;
    wire _1187;
    wire _1188;
    wire _1184;
    wire _1189;
    wire [7:0] _1178;
    wire [7:0] _1176;
    wire [7:0] _1177;
    wire [7:0] _1179;
    wire _1181;
    wire _1182;
    wire _1190;
    wire _1286;
    wire _1296;
    wire _1335;
    wire _1336;
    wire _1340;
    wire f_fire2;
    wire [1:0] _1344;
    wire _1007;
    wire f_valid3;
    wire [7:0] _997;
    wire f_valid2;
    wire [7:0] _991;
    wire [7:0] _985;
    wire [7:0] _979;
    wire [7:0] _980;
    wire [7:0] _986;
    wire [7:0] _992;
    wire [7:0] f_relevant;
    wire [7:0] _999;
    wire _1001;
    wire _1002;
    wire f_amb_now;
    wire _1004;
    wire _1008;
    wire [7:0] _971;
    wire [7:0] _4175;
    wire [7:0] _4176;
    wire _4172;
    wire [7:0] _4174;
    wire _4171;
    wire [7:0] _4177;
    wire [7:0] _4179;
    wire [7:0] _150;
    reg [7:0] _970;
    wire [7:0] f_multi_eff;
    wire [7:0] _1171;
    wire _1173;
    wire _1164;
    wire _1160;
    wire _1161;
    wire _1158;
    wire _1162;
    wire _1165;
    wire [15:0] _950;
    wire _4184;
    wire _4183;
    wire _4185;
    wire _4182;
    wire _4186;
    wire _4181;
    wire _4187;
    wire [14:0] _4180;
    wire [15:0] _4188;
    wire [15:0] _151;
    reg [15:0] _951;
    wire [3:0] _1155;
    wire _1157;
    wire _1166;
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
    reg _1167;
    wire [1:0] _153;
    wire [1:0] _4189;
    wire [1:0] _154;
    reg [1:0] _922;
    wire _924;
    wire _1131;
    wire _1168;
    wire _4193;
    wire _4191;
    wire _4194;
    wire _4196;
    wire _4198;
    wire _155;
    reg _916;
    wire [7:0] _4696;
    wire _4697;
    wire [7:0] _4662;
    wire [7:0] _4663;
    wire [15:0] _4664;
    wire [15:0] _4658;
    wire [14:0] _4656;
    wire [15:0] _4657;
    wire [15:0] _4659;
    wire [14:0] _4653;
    wire [15:0] _4654;
    wire [14:0] _4646;
    wire [15:0] _4647;
    wire [15:0] _4649;
    wire [14:0] _4643;
    wire [15:0] _4644;
    wire [14:0] _4636;
    wire [15:0] _4637;
    wire [15:0] _4639;
    wire [14:0] _4633;
    wire [15:0] _4634;
    wire [14:0] _4626;
    wire [15:0] _4627;
    wire [15:0] _4629;
    wire [14:0] _4623;
    wire [15:0] _4624;
    wire [14:0] _4616;
    wire [15:0] _4617;
    wire [15:0] _4619;
    wire [14:0] _4613;
    wire [15:0] _4614;
    wire [14:0] _4606;
    wire [15:0] _4607;
    wire [15:0] _4609;
    wire [14:0] _4603;
    wire [15:0] _4604;
    wire [14:0] _4596;
    wire [15:0] _4597;
    wire [15:0] _4599;
    wire [14:0] _4593;
    wire [15:0] _4594;
    wire [14:0] _4586;
    wire [15:0] _4587;
    wire [15:0] _4589;
    wire [14:0] _4583;
    wire [15:0] _4584;
    wire [15:0] _4579;
    wire [15:0] _4580;
    wire _4581;
    wire [15:0] _4590;
    wire _4591;
    wire [15:0] _4600;
    wire _4601;
    wire [15:0] _4610;
    wire _4611;
    wire [15:0] _4620;
    wire _4621;
    wire [15:0] _4630;
    wire _4631;
    wire [15:0] _4640;
    wire _4641;
    wire [15:0] _4650;
    wire _4651;
    wire [15:0] _4660;
    wire [7:0] _4574;
    wire [6:0] _4571;
    wire [7:0] _4573;
    wire [7:0] _4575;
    wire [6:0] _4568;
    wire [7:0] _4570;
    wire [6:0] _4561;
    wire [7:0] _4563;
    wire [7:0] _4565;
    wire [6:0] _4558;
    wire [7:0] _4560;
    wire [6:0] _4551;
    wire [7:0] _4553;
    wire [7:0] _4555;
    wire [6:0] _4548;
    wire [7:0] _4550;
    wire [6:0] _4541;
    wire [7:0] _4543;
    wire [7:0] _4545;
    wire [6:0] _4538;
    wire [7:0] _4540;
    wire [6:0] _4531;
    wire [7:0] _4533;
    wire [7:0] _4535;
    wire [6:0] _4528;
    wire [7:0] _4530;
    wire [6:0] _4521;
    wire [7:0] _4523;
    wire [7:0] _4525;
    wire [6:0] _4518;
    wire [7:0] _4520;
    wire [6:0] _4511;
    wire [7:0] _4513;
    wire [7:0] _4515;
    wire [6:0] _4508;
    wire [7:0] _4510;
    wire [6:0] _4501;
    wire [7:0] _4503;
    wire [7:0] _4505;
    wire [6:0] _4498;
    wire [7:0] _4500;
    reg [7:0] _4494;
    wire _4220;
    wire [7:0] _4495;
    wire [7:0] _4219;
    wire [7:0] _4496;
    wire _4497;
    wire [7:0] _4506;
    wire _4507;
    wire [7:0] _4516;
    wire _4517;
    wire [7:0] _4526;
    wire _4527;
    wire [7:0] _4536;
    wire _4537;
    wire [7:0] _4546;
    wire _4547;
    wire [7:0] _4556;
    wire _4557;
    wire [7:0] _4566;
    wire _4567;
    wire [7:0] _4576;
    wire [15:0] _4577;
    wire _4213;
    wire [15:0] _4216;
    wire _4668;
    wire [15:0] _4670;
    wire [15:0] _4666;
    wire [15:0] _4671;
    wire [15:0] _156;
    reg [15:0] _2489;
    wire _4687;
    wire _4683;
    wire _4681;
    wire _4682;
    wire _4684;
    wire _4679;
    wire _4685;
    wire _4689;
    wire _4691;
    wire _157;
    reg _4211;
    wire [15:0] _4217;
    reg [15:0] _4665;
    wire _4695;
    wire _4693;
    wire _4698;
    wire _4204;
    reg _4207;
    wire _4203;
    wire _4208;
    wire _4699;
    wire [1:0] _4199;
    wire _4201;
    wire _4202;
    wire _4701;
    wire _158;
    reg _912;
    wire [15:0] _4708;
    wire [15:0] _4709;
    wire _4711;
    wire _4702;
    wire _4712;
    wire _4714;
    wire _4715;
    wire _4716;
    wire _4717;
    wire _4719;
    wire _4721;
    wire _159;
    reg _909;
    wire [2:0] _161;
    wire [1:0] _903;
    wire _905;
    wire _906;
    wire _913;
    wire [15:0] _163;
    wire [15:0] _165;
    wire [15:0] _4759;
    wire [15:0] _4760;
    wire [15:0] _4761;
    wire _4763;
    wire _4734;
    wire _4735;
    wire _4737;
    wire _4738;
    wire _4739;
    wire _4740;
    wire _4742;
    wire _166;
    reg g_crc_bad;
    wire _4736;
    wire _4753;
    wire [5:0] _4751;
    wire _4752;
    wire _4754;
    wire _4755;
    wire _4756;
    wire _4757;
    wire _4758;
    wire _4746;
    wire _4744;
    wire _4743;
    wire _4745;
    wire _4747;
    wire _167;
    reg g_resid_chk;
    wire _4764;
    wire _4766;
    wire _4768;
    wire _168;
    reg _902;
    wire _4772;
    wire _4770;
    wire _4773;
    wire _4775;
    wire _4777;
    wire _169;
    reg _894;
    wire [15:0] _4784;
    wire [15:0] _4785;
    wire _4787;
    wire _4778;
    wire _4788;
    wire _4790;
    wire _4791;
    wire _4792;
    wire _4793;
    wire _4795;
    wire _4797;
    wire _170;
    reg _891;
    wire [15:0] _172;
    wire [15:0] _174;
    wire [15:0] _4835;
    wire [15:0] _4836;
    wire [15:0] _4837;
    wire _4839;
    wire _4810;
    wire _4811;
    wire _4813;
    wire _4814;
    wire _4815;
    wire _4816;
    wire _4818;
    wire _175;
    reg g_crc_bad_0;
    wire _4812;
    wire _4829;
    wire _4828;
    wire _4830;
    wire _4831;
    wire _4832;
    wire _4833;
    wire _4834;
    wire _4822;
    wire _4820;
    wire _4819;
    wire _4821;
    wire _4823;
    wire _176;
    reg g_resid_chk_0;
    wire _4840;
    wire _4842;
    wire _4844;
    wire _177;
    reg _888;
    wire [6:0] _179;
    wire [6:0] _879;
    wire _880;
    wire _877;
    wire _875;
    wire _873;
    wire _871;
    wire _869;
    wire _867;
    wire _865;
    wire _864;
    wire _866;
    wire _868;
    wire _870;
    wire _872;
    wire _874;
    wire _876;
    wire f_flag6;
    wire [5:0] _862;
    wire [5:0] _4882;
    wire [5:0] _4880;
    wire [5:0] _4883;
    wire [5:0] _4876;
    wire [5:0] _4877;
    wire _4872;
    wire _4866;
    wire _4867;
    wire _4855;
    wire _4854;
    wire _4856;
    wire _4849;
    wire _4850;
    wire _4857;
    wire _4846;
    wire _4845;
    wire _4847;
    wire _4848;
    wire _4859;
    wire _180;
    reg _4853;
    wire _4868;
    wire _4865;
    wire _4869;
    wire _4862;
    wire _4863;
    wire _4674;
    wire _4672;
    wire _4673;
    wire _4675;
    reg _4678;
    wire _4860;
    wire _4861;
    wire _4864;
    wire _4870;
    wire _181;
    wire _4873;
    wire _4871;
    wire _4874;
    wire [5:0] _4885;
    reg [5:0] _4888;
    wire [5:0] f_rx_rc;
    wire _3607;
    wire _3624;
    wire _184;
    wire _3625;
    wire _3610;
    wire _3608;
    wire _4895;
    wire _4891;
    wire _4889;
    wire _4890;
    wire _4892;
    wire _4896;
    wire f_rx_push;
    wire _3609;
    wire _3611;
    wire _4878;
    wire [5:0] _4884;
    wire [5:0] _4897;
    reg [5:0] _4900;
    wire [5:0] f_rx_used;
    wire _863;
    wire _859;
    wire [6:0] _4920;
    wire [7:0] _4921;
    wire [3:0] _4916;
    wire [7:0] _4917;
    wire [5:0] _4913;
    wire [7:0] _4914;
    wire [6:0] _4910;
    wire [7:0] _4911;
    wire [1:0] _3887;
    wire _3885;
    wire [1:0] _3888;
    reg [7:0] _4919;
    wire [7:0] _4922;
    wire _4908;
    wire _4907;
    wire _4906;
    wire _4905;
    wire _4904;
    wire _4903;
    wire _4902;
    wire _4901;
    wire [7:0] _4909;
    wire [7:0] _4491;
    reg [7:0] _4923;
    wire [7:0] _4924;
    wire [7:0] _187;
    reg [7:0] f_tx_sr;
    wire _855;
    wire [7:0] _189;
    wire [7:0] _4937;
    wire [7:0] _191;
    wire _193;
    wire [7:0] _4938;
    wire [7:0] _4935;
    wire [1:0] _4931;
    wire [1:0] _4930;
    wire [1:0] _4932;
    wire [1:0] _4928;
    wire [1:0] _4927;
    wire [1:0] _4926;
    wire [1:0] _4925;
    reg [1:0] _4929;
    wire [1:0] _4933;
    reg [7:0] _4939;
    wire [7:0] _4940;
    wire [7:0] _194;
    reg [7:0] _849;
    wire _851;
    wire f_tx_head_mark;
    wire _4947;
    wire _4949;
    wire _4944;
    wire _4942;
    wire _4945;
    wire _4946;
    wire _4950;
    wire _195;
    reg f_tx_last;
    wire _1124;
    wire _1123;
    wire _1125;
    wire _1126;
    wire _1127;
    wire [3:0] _1121;
    reg _1128;
    wire _1129;
    wire [15:0] _1116;
    wire _1118;
    wire [15:0] _1106;
    wire [15:0] _1104;
    wire [15:0] _1103;
    wire _1101;
    wire _1102;
    wire [15:0] _1105;
    wire [15:0] _1107;
    wire [16:0] _1108;
    wire [16:0] _1109;
    reg [16:0] _1112;
    wire _1113;
    wire _1114;
    wire [15:0] _1096;
    wire _1098;
    wire [16:0] _1089;
    wire [15:0] _1039;
    wire [15:0] _1034;
    wire [15:0] _1033;
    wire _1031;
    wire _1032;
    wire [15:0] _1035;
    wire [15:0] _1040;
    wire [16:0] _1041;
    wire [16:0] _1090;
    reg [16:0] _1093;
    wire [16:0] _1029;
    wire _1094;
    wire _1095;
    wire _1099;
    wire _1115;
    wire [15:0] _4973;
    wire [15:0] _4967;
    wire _4963;
    wire _4964;
    wire _4965;
    wire [15:0] _4968;
    wire _4960;
    wire _4961;
    wire [15:0] _4974;
    wire [15:0] _4976;
    wire [15:0] _196;
    reg [15:0] _534;
    wire _1393;
    wire [2:0] _1395;
    wire _1390;
    wire [2:0] _1392;
    wire _1396;
    wire [2:0] _1397;
    wire _1385;
    wire [2:0] _1387;
    wire _1382;
    wire [2:0] _1384;
    wire _1388;
    wire [2:0] _1389;
    wire _1398;
    wire [2:0] _1399;
    wire _1375;
    wire [2:0] _1377;
    wire _1372;
    wire [2:0] _1374;
    wire _1378;
    wire [2:0] _1379;
    wire _1367;
    wire [2:0] _1369;
    wire [1:0] _4977;
    wire _4979;
    wire _4980;
    wire [127:0] _4981;
    wire [127:0] _197;
    reg [127:0] f_shadow3;
    wire [127:0] _1361;
    wire [7:0] _1362;
    wire [7:0] _1353;
    wire [7:0] _1352;
    wire _1350;
    wire _1351;
    wire [7:0] _1354;
    wire [7:0] _1363;
    wire _1364;
    wire [2:0] _1366;
    wire _1370;
    wire [2:0] _1371;
    wire _1380;
    wire [2:0] _1381;
    wire _1400;
    wire [2:0] _1401;
    reg [2:0] f_adjage3;
    wire _1246;
    wire [2:0] _1248;
    wire _1243;
    wire [2:0] _1245;
    wire _1249;
    wire [2:0] _1250;
    wire _1238;
    wire [2:0] _1240;
    wire _1235;
    wire [2:0] _1237;
    wire _1241;
    wire [2:0] _1242;
    wire _1251;
    wire [2:0] _1252;
    wire _1228;
    wire [2:0] _1230;
    wire _1225;
    wire [2:0] _1227;
    wire _1231;
    wire [2:0] _1232;
    wire _1220;
    wire [2:0] _1222;
    wire [7:0] _1215;
    wire [7:0] _1213;
    wire [1:0] _4982;
    wire _4984;
    wire _4985;
    wire [127:0] _4986;
    wire [127:0] _198;
    reg [127:0] f_shadow2;
    wire _4989;
    wire [127:0] _4990;
    wire [127:0] _4991;
    wire _4987;
    wire [127:0] _4992;
    wire [127:0] _199;
    reg [127:0] _480;
    wire [7:0] _1212;
    wire _1210;
    wire _1211;
    wire [7:0] _1214;
    wire [7:0] _1216;
    wire _1217;
    wire [2:0] _1219;
    wire _1223;
    wire [2:0] _1224;
    wire _1233;
    wire [2:0] _1234;
    wire _1253;
    wire [2:0] _1254;
    reg [2:0] f_adjage2;
    wire _1080;
    wire [2:0] _1082;
    wire _1077;
    wire [2:0] _1079;
    wire _1083;
    wire [2:0] _1084;
    wire _1072;
    wire [2:0] _1074;
    wire _1069;
    wire [2:0] _1071;
    wire _1075;
    wire [2:0] _1076;
    wire _1085;
    wire [2:0] _1086;
    wire _1062;
    wire [2:0] _1064;
    wire _1059;
    wire [2:0] _1061;
    wire _1065;
    wire [2:0] _1066;
    wire _1054;
    wire [2:0] _1056;
    wire [7:0] _1049;
    wire [7:0] _1047;
    wire [1:0] _4993;
    wire _4995;
    wire _4996;
    wire [127:0] _4997;
    wire [127:0] _200;
    reg [127:0] f_shadow1;
    wire _5000;
    wire [127:0] _5001;
    wire [127:0] _5002;
    wire _4998;
    wire [127:0] _5003;
    wire [127:0] _201;
    reg [127:0] _483;
    wire [7:0] _1046;
    wire _1044;
    wire _1045;
    wire [7:0] _1048;
    wire [7:0] _1050;
    wire _1051;
    wire [2:0] _1053;
    wire _1057;
    wire [2:0] _1058;
    wire _1067;
    wire [2:0] _1068;
    wire _1087;
    wire [2:0] _1088;
    reg [2:0] f_adjage1;
    wire [2:0] _795;
    wire [2:0] _792;
    wire _5005;
    wire [2:0] _5007;
    wire _5004;
    wire [2:0] _5008;
    wire [2:0] _202;
    reg [2:0] f_tage0;
    wire _787;
    wire _788;
    wire _782;
    wire _789;
    wire _790;
    wire [2:0] _793;
    wire _779;
    wire _780;
    wire _778;
    wire _781;
    wire [2:0] _796;
    wire _775;
    wire _776;
    wire [2:0] _797;
    wire _773;
    wire [2:0] _798;
    wire [2:0] _769;
    wire [2:0] _766;
    wire _5010;
    wire [2:0] _5012;
    wire _5009;
    wire [2:0] _5013;
    wire [2:0] _203;
    reg [2:0] f_tage1;
    wire _761;
    wire _762;
    wire _756;
    wire _763;
    wire _764;
    wire [2:0] _767;
    wire _753;
    wire _754;
    wire _752;
    wire _755;
    wire [2:0] _770;
    wire _749;
    wire _750;
    wire [2:0] _771;
    wire _747;
    wire [2:0] _772;
    wire _799;
    wire [2:0] _800;
    wire [2:0] _741;
    wire [2:0] _738;
    wire _5015;
    wire [2:0] _5017;
    wire _5014;
    wire [2:0] _5018;
    wire [2:0] _204;
    reg [2:0] f_tage2;
    wire _733;
    wire _734;
    wire _728;
    wire _735;
    wire _736;
    wire [2:0] _739;
    wire _725;
    wire _726;
    wire _724;
    wire _727;
    wire [2:0] _742;
    wire _721;
    wire _722;
    wire [2:0] _743;
    wire _719;
    wire [2:0] _744;
    wire [2:0] _715;
    wire [2:0] _712;
    wire _5020;
    wire [2:0] _5022;
    wire _5019;
    wire [2:0] _5023;
    wire [2:0] _205;
    reg [2:0] f_tage3;
    wire _707;
    wire _708;
    wire _702;
    wire _709;
    wire _710;
    wire [2:0] _713;
    wire _699;
    wire _700;
    wire _698;
    wire _701;
    wire [2:0] _716;
    wire _695;
    wire _696;
    wire [2:0] _717;
    wire _693;
    wire [2:0] _718;
    wire _745;
    wire [2:0] _746;
    wire _801;
    wire [2:0] _802;
    wire [2:0] _685;
    wire [2:0] _682;
    wire _5025;
    wire [2:0] _5027;
    wire _5024;
    wire [2:0] _5028;
    wire [2:0] _206;
    reg [2:0] f_tage4;
    wire _677;
    wire _678;
    wire _672;
    wire _679;
    wire _680;
    wire [2:0] _683;
    wire _669;
    wire _670;
    wire _668;
    wire _671;
    wire [2:0] _686;
    wire _665;
    wire _666;
    wire [2:0] _687;
    wire _663;
    wire [2:0] _688;
    wire [2:0] _659;
    wire [2:0] _656;
    wire _5030;
    wire [2:0] _5032;
    wire _5029;
    wire [2:0] _5033;
    wire [2:0] _207;
    reg [2:0] f_tage5;
    wire _651;
    wire _652;
    wire _646;
    wire _653;
    wire _654;
    wire [2:0] _657;
    wire _643;
    wire _644;
    wire _642;
    wire _645;
    wire [2:0] _660;
    wire _639;
    wire _640;
    wire [2:0] _661;
    wire _637;
    wire [2:0] _662;
    wire _689;
    wire [2:0] _690;
    wire [2:0] _631;
    wire [2:0] _628;
    wire _5035;
    wire [2:0] _5037;
    wire _5034;
    wire [2:0] _5038;
    wire [2:0] _208;
    reg [2:0] f_tage6;
    wire _623;
    wire _624;
    wire _618;
    wire _625;
    wire _626;
    wire [2:0] _629;
    wire _615;
    wire _616;
    wire _614;
    wire _617;
    wire [2:0] _632;
    wire _611;
    wire _612;
    wire [2:0] _633;
    wire _609;
    wire [2:0] _634;
    wire [2:0] _605;
    wire [2:0] _602;
    wire _5040;
    wire [2:0] _5042;
    wire _5039;
    wire [2:0] _5043;
    wire [2:0] _209;
    reg [2:0] f_tage7;
    wire _583;
    wire _584;
    wire _578;
    wire _585;
    wire _600;
    wire [2:0] _603;
    wire _575;
    wire _576;
    wire _574;
    wire _577;
    wire [2:0] _606;
    wire _571;
    wire _572;
    wire [2:0] _607;
    wire [7:0] _567;
    wire [7:0] _565;
    wire [63:0] _5050;
    wire [63:0] _5049;
    wire [63:0] _5051;
    wire [63:0] _5048;
    wire [127:0] _5052;
    wire _5046;
    wire [127:0] _5047;
    wire [127:0] _5053;
    wire _5044;
    wire [127:0] _5054;
    wire [127:0] _210;
    reg [127:0] _486;
    wire [7:0] _564;
    wire _562;
    wire _563;
    wire [7:0] _566;
    wire [7:0] _568;
    wire _569;
    wire [2:0] _608;
    wire _635;
    wire [2:0] _636;
    wire _691;
    wire [2:0] _692;
    wire _803;
    wire [2:0] _804;
    reg [2:0] f_adjage0;
    reg [2:0] _4970;
    wire [2:0] _4972;
    wire [15:0] _6223;
    wire [15:0] _6220;
    wire _6216;
    wire _6217;
    wire [8:0] _597;
    wire _598;
    wire [5:0] _595;
    wire [5:0] _594;
    wire _596;
    wire [8:0] _589;
    wire [8:0] _5055;
    wire [8:0] _5056;
    wire [8:0] _5058;
    wire [8:0] _211;
    reg [8:0] _590;
    wire [2:0] _591;
    wire _593;
    wire [1:0] _587;
    reg f_tick;
    wire _6218;
    wire [15:0] _6221;
    wire [2:0] _5064;
    wire [2:0] _5065;
    wire [2:0] _5067;
    wire [2:0] _5068;
    wire [2:0] _212;
    reg [2:0] f_pf_got;
    wire [1:0] _6208;
    wire _6210;
    wire _6197;
    wire _2461;
    wire _2462;
    wire _2456;
    wire _2453;
    wire _2454;
    wire _2450;
    wire _2451;
    wire _6193;
    wire _6191;
    wire _2404;
    wire _2399;
    wire _6173;
    wire _6174;
    wire _6175;
    wire [1:0] _6178;
    wire _6166;
    wire _6167;
    wire _6168;
    wire _6169;
    wire [1:0] _6171;
    wire [2:0] _6152;
    wire [2:0] _6149;
    wire _6145;
    wire _6143;
    wire _6144;
    wire _6146;
    wire [2:0] _6150;
    wire _6141;
    wire [2:0] _6153;
    wire _6154;
    wire [2:0] _6135;
    wire _6131;
    wire _6129;
    wire _6130;
    wire _6132;
    wire [2:0] _6136;
    wire _6127;
    wire [2:0] _6138;
    wire _6139;
    wire _6155;
    wire _6156;
    wire _6157;
    wire _6123;
    wire _6121;
    wire _6124;
    wire [15:0] _6116;
    wire _6117;
    wire _6114;
    wire _6118;
    wire _6112;
    wire _6113;
    wire _6119;
    wire _6125;
    wire _6158;
    wire [1:0] _6160;
    wire [1:0] _6162;
    wire [1:0] _6108;
    wire _6102;
    wire [1:0] _6104;
    wire [1:0] _6106;
    wire [1:0] _6109;
    wire _5099;
    wire _5100;
    wire _213;
    reg _5071;
    wire _5112;
    wire _5110;
    wire _5111;
    reg _5113;
    wire _5114;
    wire _5115;
    wire _5107;
    wire _5104;
    wire _5101;
    wire _5102;
    wire _5105;
    wire _5106;
    wire _5108;
    wire _5116;
    wire _5118;
    wire _5120;
    wire _5122;
    wire _5124;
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
    wire [1:0] _6111;
    wire _2150;
    wire _2147;
    wire [13:0] _2138;
    wire [15:0] _2139;
    wire [14:0] _2135;
    wire [15:0] _2136;
    wire [15:0] _2140;
    wire [14:0] _2132;
    wire [15:0] _2133;
    wire _2130;
    wire [15:0] _2141;
    reg [15:0] _2144;
    wire _2145;
    wire _2129;
    wire _2146;
    wire _2121;
    wire [17:0] _2098;
    wire [18:0] _2094;
    wire [18:0] _2092;
    reg [18:0] _2095;
    wire _2096;
    wire _2097;
    wire [18:0] _2099;
    wire [17:0] _2090;
    wire _2088;
    wire _2089;
    wire [18:0] _2091;
    wire _2100;
    wire [17:0] _2085;
    wire _2080;
    wire _2079;
    wire _2081;
    wire [16:0] _2075;
    wire _2068;
    wire [1:0] _2069;
    wire [3:0] _2070;
    wire [7:0] _2071;
    wire [15:0] _2072;
    wire [16:0] _2073;
    wire [16:0] _2066;
    wire [16:0] _2074;
    wire _2059;
    wire _6098;
    wire _6095;
    wire _6096;
    wire _6097;
    wire _2124;
    wire _2125;
    wire [15:0] _2065;
    wire [15:0] _6081;
    wire [15:0] _6082;
    wire [15:0] _6083;
    wire [15:0] _6085;
    wire [15:0] _6087;
    wire _5156;
    wire [16:0] _5148;
    reg [16:0] _5151;
    wire [16:0] _5143;
    wire [16:0] _5142;
    wire [16:0] _5144;
    reg [16:0] _5147;
    wire [7:0] _218;
    wire [8:0] _5160;
    wire [7:0] _5162;
    wire [7:0] _5163;
    wire [7:0] _5164;
    wire [7:0] _5166;
    wire [7:0] _219;
    reg [7:0] _5133;
    wire [8:0] _5159;
    wire [8:0] _5161;
    wire _5167;
    wire _5168;
    wire _5169;
    wire _5171;
    wire _220;
    reg g_extra;
    wire [16:0] _5152;
    wire [16:0] _5138;
    wire _5153;
    wire _5136;
    wire _5135;
    wire _5137;
    wire _5154;
    wire _5157;
    wire _5134;
    wire _5158;
    wire [15:0] _6089;
    wire _5129;
    wire _6078;
    wire _6071;
    wire _2841;
    wire _2834;
    wire [2:0] _222;
    wire [2:0] _6060;
    wire [2:0] _6061;
    wire [2:0] _6056;
    wire _6052;
    wire _6050;
    wire _6051;
    wire _6053;
    wire [2:0] _6057;
    wire _6048;
    wire [2:0] _6062;
    wire [2:0] _6063;
    wire [2:0] _6042;
    wire [2:0] _6043;
    wire [2:0] _6038;
    wire _6034;
    wire _6032;
    wire _6033;
    wire _6035;
    wire [2:0] _6039;
    wire _6030;
    wire [2:0] _6044;
    wire [7:0] _5187;
    wire [7:0] _5188;
    wire [7:0] _223;
    reg [7:0] g_lim;
    wire [15:0] _2194;
    wire [15:0] _225;
    wire [14:0] _4782;
    wire [15:0] _4783;
    wire [15:0] _5189;
    wire [15:0] _5190;
    wire [15:0] _5191;
    wire [15:0] _5193;
    wire [15:0] _226;
    reg [15:0] g_sr;
    wire [3:0] _5179;
    wire [3:0] _228;
    wire _5180;
    wire [3:0] _5181;
    wire [7:0] _5183;
    wire [7:0] _5177;
    wire [7:0] _5184;
    wire [15:0] _5185;
    wire _5186;
    wire _5214;
    wire [5:0] _5200;
    wire _5201;
    wire [9:0] _5196;
    wire _5198;
    wire _5194;
    wire _230;
    wire _5195;
    wire _5199;
    wire _5202;
    wire _5204;
    wire _5205;
    wire _5206;
    wire _5207;
    wire _5208;
    wire _5210;
    wire _5212;
    wire _231;
    reg g_len_cap;
    wire _5215;
    wire _5217;
    wire _232;
    reg g_len_known;
    wire [15:0] _2195;
    wire [15:0] _6022;
    wire [15:0] _6023;
    wire [15:0] _6024;
    wire _5997;
    wire _5095;
    wire _5094;
    wire _5093;
    wire _5092;
    wire _5091;
    wire _5090;
    wire _5089;
    wire _5085;
    wire _5084;
    wire _5083;
    wire _5082;
    wire _5081;
    wire _5080;
    wire _5079;
    wire _5226;
    wire _5228;
    wire _5230;
    wire _233;
    reg _2403;
    wire [7:0] _5234;
    wire [7:0] _234;
    reg [7:0] _5233;
    wire [7:0] _235;
    wire _5072;
    wire _5073;
    wire [7:0] _5074;
    wire _236;
    wire _2839;
    wire [5:0] _5898;
    wire [5:0] _5896;
    wire [5:0] _5899;
    wire _2647;
    wire _4293;
    wire _4290;
    wire _238;
    wire _4291;
    wire _5892;
    wire _2678;
    wire _2679;
    wire _1920;
    wire [2:0] _1914;
    wire _1909;
    wire g_tx_bit;
    wire _1910;
    wire _1911;
    wire _1912;
    wire [2:0] _1915;
    wire _1917;
    wire _1918;
    wire _1883;
    wire _1919;
    wire _1921;
    reg _1924;
    wire _1876;
    wire [5:0] _1867;
    wire _1868;
    wire _1869;
    wire [9:0] _1863;
    wire _1865;
    wire _1866;
    wire _1870;
    wire _5880;
    wire _5881;
    wire _5882;
    wire [1:0] _5885;
    wire _5873;
    wire _5874;
    wire _5875;
    wire _5876;
    wire [1:0] _5878;
    wire [2:0] _5859;
    wire [2:0] _5856;
    wire _5852;
    wire _5850;
    wire _5851;
    wire _5853;
    wire [2:0] _5857;
    wire _5848;
    wire [2:0] _5860;
    wire _5861;
    wire [2:0] _5842;
    wire _5838;
    wire _5836;
    wire _5837;
    wire _5839;
    wire [2:0] _5843;
    wire _5834;
    wire [2:0] _5845;
    wire _5846;
    wire _5862;
    wire _5863;
    wire _5864;
    wire _5830;
    wire _5828;
    wire _5831;
    wire [15:0] _5823;
    wire _5824;
    wire _5821;
    wire _5825;
    wire _5819;
    wire _5820;
    wire _5826;
    wire _5832;
    wire _5865;
    wire [1:0] _5867;
    wire [1:0] _5869;
    wire [1:0] _5815;
    wire _5809;
    wire [1:0] _5811;
    wire [1:0] _5813;
    wire [1:0] _5816;
    wire _5265;
    wire _5266;
    wire _239;
    reg _5237;
    wire _5278;
    wire _5276;
    wire _5277;
    reg _5279;
    wire _5280;
    wire _5281;
    wire _5273;
    wire _5270;
    wire _5267;
    wire _5268;
    wire _5271;
    wire _5272;
    wire _5274;
    wire _5282;
    wire _5284;
    wire _5286;
    wire _5288;
    wire _5290;
    wire _240;
    reg f_lane1_out;
    wire _2596;
    wire _2597;
    wire _1815;
    wire _1812;
    wire [13:0] _1803;
    wire [15:0] _1804;
    wire [14:0] _1800;
    wire [15:0] _1801;
    wire [15:0] _1805;
    wire [14:0] _1797;
    wire [15:0] _1798;
    wire _1795;
    wire [15:0] _1806;
    reg [15:0] _1809;
    wire _1810;
    wire _1794;
    wire _1811;
    wire _1786;
    wire [17:0] _1763;
    wire [18:0] _1757;
    reg [18:0] _1760;
    wire _1761;
    wire _1762;
    wire [18:0] _1764;
    wire [17:0] _1755;
    wire _1753;
    wire _1754;
    wire [18:0] _1756;
    wire _1765;
    wire [17:0] _1750;
    wire _1745;
    wire _1744;
    wire _1746;
    wire [16:0] _1740;
    wire _1733;
    wire [1:0] _1734;
    wire [3:0] _1735;
    wire [7:0] _1736;
    wire [15:0] _1737;
    wire [16:0] _1738;
    wire [16:0] _1731;
    wire [16:0] _1739;
    wire _1724;
    wire _5805;
    wire _5802;
    wire _5803;
    wire _5804;
    wire _1789;
    wire _1790;
    wire [15:0] _1730;
    wire [15:0] _5788;
    wire [15:0] _5789;
    wire [15:0] _5790;
    wire [15:0] _5792;
    wire [15:0] _5794;
    wire _5322;
    wire [16:0] _5314;
    reg [16:0] _5317;
    wire [16:0] _5308;
    wire [16:0] _5310;
    reg [16:0] _5313;
    wire [7:0] _242;
    wire [8:0] _5326;
    wire [7:0] _5328;
    wire [7:0] _5329;
    wire [7:0] _5330;
    wire [7:0] _5332;
    wire [7:0] _243;
    reg [7:0] _5299;
    wire [8:0] _5325;
    wire [8:0] _5327;
    wire _5333;
    wire _5334;
    wire _5335;
    wire _5337;
    wire _244;
    reg g_extra_0;
    wire [16:0] _5318;
    wire [16:0] _5304;
    wire _5319;
    wire _5302;
    wire _5301;
    wire _5303;
    wire _5320;
    wire _5323;
    wire _5300;
    wire _5324;
    wire [15:0] _5796;
    wire _5295;
    wire _5785;
    wire _5778;
    wire _2857;
    wire _2850;
    wire [2:0] _246;
    wire [2:0] _5767;
    wire [2:0] _5768;
    wire [2:0] _5763;
    wire _5759;
    wire _5757;
    wire _5758;
    wire _5760;
    wire [2:0] _5764;
    wire _5755;
    wire [2:0] _5769;
    wire [2:0] _5770;
    wire [2:0] _5749;
    wire [2:0] _5750;
    wire [2:0] _5745;
    wire _5741;
    wire _5739;
    wire _5740;
    wire _5742;
    wire [2:0] _5746;
    wire _5737;
    wire [2:0] _5751;
    wire [7:0] _5353;
    wire [7:0] _5354;
    wire [7:0] _247;
    reg [7:0] g_lim_0;
    wire [15:0] _1859;
    wire [15:0] _249;
    wire [14:0] _4706;
    wire [15:0] _4707;
    wire [15:0] _5355;
    wire [15:0] _5356;
    wire [15:0] _5357;
    wire [15:0] _5359;
    wire [15:0] _250;
    reg [15:0] g_sr_0;
    wire [3:0] _5345;
    wire [3:0] _252;
    wire _5346;
    wire [3:0] _5347;
    wire [7:0] _5349;
    wire [5:0] _254;
    wire [7:0] _5343;
    wire [7:0] _5350;
    wire [15:0] _5351;
    wire _5352;
    wire _5380;
    wire [5:0] _5366;
    wire _5367;
    wire [9:0] _5362;
    wire _5364;
    wire _5360;
    wire _256;
    wire _5361;
    wire _5365;
    wire _5368;
    wire _5370;
    wire _5371;
    wire _5372;
    wire _5373;
    wire _5374;
    wire _5376;
    wire _5378;
    wire _257;
    reg g_len_cap_0;
    wire _5381;
    wire _5383;
    wire _258;
    reg g_len_known_0;
    wire [15:0] _1860;
    wire [15:0] _5729;
    wire [15:0] _5730;
    wire [15:0] _5731;
    wire _5704;
    wire _5261;
    wire _5260;
    wire _5259;
    wire _5258;
    wire _5257;
    wire _5256;
    wire _5255;
    wire _5251;
    wire _5250;
    wire _5249;
    wire _5248;
    wire _5247;
    wire _5246;
    wire _5245;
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
    reg [11:0] _2299;
    wire [11:0] _2468;
    wire [11:0] _5384;
    wire [11:0] _5385;
    wire [11:0] _261;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _2469;
    wire [11:0] _2465;
    wire [11:0] _5386;
    wire [11:0] _5387;
    wire [11:0] _262;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _2466;
    wire _1650;
    wire [11:0] _264;
    wire [12:0] _1638;
    wire _1644;
    wire _1645;
    wire _5391;
    wire _5392;
    wire _265;
    reg _2493;
    wire _5398;
    wire _5399;
    wire _267;
    wire _5393;
    wire _268;
    reg _5390;
    wire _5395;
    wire _2441;
    wire _2442;
    wire _2438;
    wire _2439;
    wire _2440;
    wire _2443;
    wire f_pkt_gh;
    wire _5396;
    wire _5400;
    wire _5402;
    wire _5404;
    wire _5406;
    wire _269;
    reg _2446;
    wire _5407;
    wire _270;
    wire _1646;
    wire _1647;
    wire _1648;
    wire _272;
    wire _1649;
    wire _1651;
    wire [11:0] _5408;
    wire [11:0] _273;
    reg [11:0] _2298;
    wire [11:0] _2467;
    wire [11:0] _2470;
    wire [11:0] _2471;
    wire [3:0] _5409;
    wire [3:0] _274;
    reg [3:0] _2499;
    reg [7:0] _2516;
    wire _2433;
    wire _2434;
    wire _1986;
    wire _1987;
    wire [12:0] _1981;
    wire [11:0] _276;
    wire [12:0] _1980;
    wire [12:0] f_pkt_addr1;
    wire _1983;
    wire _1984;
    wire [11:0] _278;
    wire [11:0] _5422;
    wire [11:0] _5423;
    wire [11:0] _5420;
    wire _5418;
    wire [11:0] _5421;
    wire _1972;
    wire f_pkt_wr1;
    wire _5411;
    wire _5413;
    wire _5415;
    wire _279;
    reg f_pkt_wv1;
    wire _1931;
    wire _1974;
    wire _1926;
    wire f_pkt_push1;
    wire _1975;
    wire f_pkt_acc1;
    wire [11:0] _5424;
    wire [11:0] _5426;
    wire [11:0] _280;
    reg [11:0] _1978;
    wire _1979;
    wire _1985;
    wire _1988;
    wire _2430;
    wire _2425;
    wire _2420;
    wire _5434;
    wire _5436;
    wire _281;
    reg _2418;
    wire _2414;
    wire _2415;
    wire _2419;
    wire _2421;
    wire _2426;
    wire _2431;
    wire f_pkt_tx_req1;
    wire _2435;
    wire _5460;
    wire [6:0] _1640;
    wire _5440;
    wire [6:0] _283;
    wire _5438;
    wire _5441;
    wire [6:0] _5443;
    wire [6:0] _5444;
    wire [6:0] _284;
    reg [6:0] _1641;
    wire [12:0] _1643;
    wire _2282;
    wire _2283;
    wire [12:0] _2277;
    wire [11:0] _286;
    wire [12:0] _2276;
    wire [12:0] f_pkt_addr0;
    wire _2279;
    wire _2280;
    wire [11:0] _288;
    wire [11:0] _5450;
    wire [11:0] _5447;
    wire _5445;
    wire [11:0] _5448;
    wire [11:0] _5451;
    wire [11:0] _5453;
    wire [11:0] _289;
    reg [11:0] _2274;
    wire _2275;
    wire _2281;
    wire _2284;
    wire [1:0] _5456;
    wire [1:0] _5458;
    wire [1:0] _290;
    reg [1:0] _1970;
    wire _2268;
    wire _1966;
    wire f_rmw_go;
    wire f_pkt_wr0;
    wire _2266;
    wire _2270;
    wire _2261;
    wire f_pkt_push0;
    wire _2271;
    wire f_pkt_acc0;
    wire _5462;
    wire _5464;
    wire _291;
    reg f_pkt_wv0;
    wire _2407;
    wire _2408;
    wire _2411;
    wire _2412;
    wire _2413;
    wire f_pkt_g1;
    wire _5465;
    wire _5467;
    wire _5469;
    wire _292;
    reg _2429;
    wire [7:0] _5473;
    wire [7:0] _293;
    reg [7:0] _5472;
    wire [7:0] _294;
    wire _4485;
    wire _4486;
    reg [8:0] _4487;
    wire _4479;
    wire _4480;
    reg [8:0] _4481;
    wire _4473;
    wire _4474;
    reg [8:0] _4475;
    wire _4467;
    wire _4468;
    reg [8:0] _4469;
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
    wire [4:0] _5475;
    wire [4:0] _5476;
    wire [4:0] _295;
    reg [4:0] _4297;
    wire _4299;
    wire _4300;
    wire _5483;
    wire [7:0] _5484;
    wire [7:0] _5482;
    wire [7:0] _5485;
    wire [7:0] _296;
    reg [7:0] _5481;
    wire [7:0] _5601;
    wire [7:0] _5493;
    wire [7:0] _5491;
    wire [7:0] _5494;
    wire [7:0] _5495;
    wire [7:0] _297;
    reg [7:0] _5490;
    wire _4273;
    wire [7:0] _4275;
    wire _4271;
    wire [7:0] _4272;
    wire [7:0] _4276;
    wire [1:0] _4266;
    wire [7:0] _4268;
    wire [1:0] _4264;
    wire [7:0] _4265;
    wire [7:0] _4269;
    wire [2:0] _4259;
    wire [7:0] _4261;
    wire [2:0] _4257;
    wire [7:0] _4258;
    wire [7:0] _4262;
    wire [3:0] _4252;
    wire [7:0] _4254;
    wire [3:0] _4250;
    wire [7:0] _4251;
    wire [7:0] _4255;
    wire [4:0] _4245;
    wire [7:0] _4247;
    wire [4:0] _4243;
    wire [7:0] _4244;
    wire [7:0] _4248;
    wire [5:0] _4238;
    wire [7:0] _4240;
    wire [5:0] _4236;
    wire [7:0] _4237;
    wire [7:0] _4241;
    wire [6:0] _4231;
    wire [7:0] _4233;
    wire [6:0] _4229;
    wire [7:0] _4230;
    wire [7:0] _4234;
    wire _5499;
    wire _5501;
    wire _5497;
    wire _5503;
    wire _5504;
    wire _298;
    reg f_rx_msb;
    wire [7:0] _4227;
    wire [2:0] _4222;
    wire [2:0] _4223;
    reg [7:0] _4277;
    wire [3:0] _5563;
    wire [3:0] _5562;
    wire [7:0] _5564;
    wire [1:0] _5560;
    wire [5:0] _5559;
    wire [7:0] _5561;
    wire _5557;
    wire [6:0] _5556;
    wire [7:0] _5558;
    reg [7:0] _5565;
    wire [3:0] _5553;
    wire [3:0] _5552;
    wire [7:0] _5554;
    wire [5:0] _5550;
    wire [1:0] _5549;
    wire [7:0] _5551;
    wire [6:0] _5547;
    reg [7:0] _5544;
    wire [3:0] _5537;
    wire [7:0] _5538;
    wire [5:0] _5533;
    wire [7:0] _5534;
    wire [6:0] _5529;
    wire [7:0] _5530;
    wire _5527;
    wire [7:0] _5531;
    wire _5526;
    wire [7:0] _5535;
    wire _5525;
    wire [7:0] _5539;
    wire [7:0] _5545;
    wire _5546;
    wire [7:0] _5548;
    reg [7:0] _5555;
    reg [7:0] _5566;
    wire [7:0] _5567;
    wire [7:0] _299;
    reg [7:0] f_rx_sr;
    wire [7:0] _4278;
    reg [7:0] f_eng_d;
    wire _5492;
    wire _5596;
    wire _5486;
    wire _5487;
    wire _5594;
    wire [3:0] _5583;
    wire [1:0] _5522;
    wire [4:0] _301;
    wire [2:0] _5519;
    wire [2:0] _5518;
    wire _5520;
    wire [1:0] _5523;
    wire [4:0] _5512;
    wire [4:0] _5511;
    wire [4:0] _5510;
    wire [4:0] _5509;
    wire [4:0] _5508;
    wire [4:0] _5507;
    wire [4:0] _5506;
    wire [39:0] _303;
    wire [4:0] _5505;
    reg [4:0] _5513;
    wire [1:0] _5514;
    wire _5516;
    wire _5517;
    wire [1:0] _5524;
    reg [4:0] _5580;
    wire [4:0] _5575;
    wire [4:0] _5581;
    wire _5582;
    wire [3:0] _5585;
    wire _5571;
    wire [3:0] _5573;
    wire _5569;
    wire [3:0] _5586;
    wire _5568;
    wire [3:0] _5587;
    wire [3:0] _5588;
    wire [3:0] _304;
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
    wire _5597;
    wire _306;
    reg _5591;
    wire _307;
    wire _5592;
    wire _308;
    wire _5599;
    wire _309;
    reg f_eng_wait;
    wire [7:0] _5600;
    wire [7:0] _5602;
    wire [7:0] _5603;
    wire [7:0] _310;
    wire [7:0] _311;
    wire [8:0] _4286;
    wire [7:0] _313;
    wire _315;
    wire [8:0] _4285;
    wire [8:0] _4287;
    reg [8:0] _4301;
    wire [4:0] _5609;
    wire _5606;
    wire _2859;
    wire _2860;
    wire _2861;
    wire _2862;
    wire _2843;
    wire _2844;
    wire _2845;
    wire _2846;
    wire _2863;
    wire _2828;
    wire [1:0] _2822;
    wire [1:0] _2821;
    wire [1:0] _2823;
    wire [1:0] _2819;
    wire [1:0] _2818;
    wire [1:0] _2817;
    wire [1:0] _2816;
    reg [1:0] _2820;
    wire [1:0] f_a_tx_op;
    wire _2826;
    wire _2829;
    wire _5604;
    wire _5605;
    wire _316;
    wire _5607;
    wire [4:0] _5610;
    wire [4:0] _317;
    reg [4:0] _4284;
    reg [8:0] _4488;
    wire [7:0] _4489;
    wire _5238;
    wire _5239;
    wire [7:0] _5240;
    wire _318;
    wire _2855;
    wire _2853;
    wire _2854;
    wire _2856;
    wire [7:0] _5242;
    wire [6:0] _5617;
    wire [7:0] _5618;
    wire [6:0] _5615;
    wire [7:0] _5616;
    wire [7:0] _5619;
    wire [7:0] _5620;
    wire [7:0] _5621;
    wire [7:0] _5622;
    wire [7:0] _5623;
    wire [7:0] _5611;
    wire [7:0] _5612;
    wire [7:0] _5613;
    wire [7:0] _5614;
    wire [7:0] _5624;
    wire [7:0] _319;
    reg [7:0] g_byte;
    wire [7:0] _5243;
    wire _5244;
    wire [7:0] _5252;
    wire _321;
    wire [7:0] _5253;
    wire _5254;
    wire [2:0] _5632;
    wire [2:0] _5633;
    wire [2:0] _5634;
    wire [2:0] _5635;
    wire [2:0] _5636;
    wire [2:0] _5626;
    wire [2:0] _5627;
    wire [2:0] _5628;
    wire [2:0] _5629;
    wire [2:0] _5630;
    wire [2:0] _5637;
    wire [2:0] _5639;
    wire [2:0] _322;
    reg [2:0] g_bitpos;
    reg _5262;
    wire _324;
    wire [31:0] _326;
    wire [30:0] _5692;
    wire [31:0] _5694;
    wire _5685;
    wire _5686;
    wire [31:0] _5688;
    wire [30:0] _5682;
    wire [31:0] _5684;
    wire [31:0] _5689;
    wire [5:0] _328;
    wire [5:0] _5678;
    wire _5679;
    wire _5680;
    wire [9:0] _5673;
    wire _5675;
    wire _5676;
    wire _330;
    wire _5672;
    wire _5677;
    wire _5681;
    wire [31:0] _5690;
    wire [31:0] _5691;
    wire [5:0] _332;
    wire [5:0] _5649;
    wire [5:0] _5650;
    wire [5:0] _5651;
    wire [5:0] _5652;
    wire [5:0] _5643;
    wire [5:0] _5644;
    wire [5:0] _5645;
    wire [5:0] _5646;
    wire [5:0] _5647;
    wire [5:0] _5653;
    wire [5:0] _5654;
    wire [5:0] _5656;
    wire [5:0] _333;
    reg [5:0] g_left;
    wire _1905;
    wire _1906;
    wire _4726;
    wire _4725;
    wire _4727;
    wire _4728;
    wire [31:0] _5695;
    wire _1847;
    wire [31:0] _5696;
    wire [31:0] _5697;
    wire [31:0] _335;
    wire _5663;
    wire _5664;
    wire [31:0] _5666;
    wire [30:0] _5660;
    wire [31:0] _5662;
    wire [31:0] _5667;
    wire [30:0] _5657;
    wire [31:0] _5659;
    wire [31:0] _5668;
    wire [31:0] _5669;
    wire [31:0] _5670;
    wire [31:0] _5671;
    wire [31:0] _5698;
    wire [31:0] _5699;
    wire [31:0] _5701;
    wire [31:0] _336;
    reg [31:0] g_crc;
    wire _4732;
    wire _4733;
    wire _5263;
    wire _5264;
    wire _5702;
    wire _5703;
    wire _5705;
    wire _5707;
    wire _337;
    reg g_last;
    wire _2628;
    wire _2625;
    wire _2629;
    wire _5709;
    wire _5710;
    wire _5711;
    wire _5713;
    wire _338;
    reg g_prev;
    wire _2622;
    wire _5714;
    wire _5715;
    wire _339;
    reg _2618;
    wire _2614;
    wire _5717;
    wire _5719;
    wire _5721;
    wire _340;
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
    wire [15:0] _5732;
    wire [15:0] _5723;
    wire [15:0] _5724;
    wire [15:0] _5725;
    wire [15:0] _5726;
    wire [15:0] _5727;
    wire [15:0] _5733;
    wire [15:0] _5735;
    wire [15:0] _341;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _1900;
    wire _1907;
    wire [2:0] _5752;
    wire [2:0] _5753;
    wire [2:0] _5771;
    wire [2:0] _5773;
    wire [2:0] _342;
    reg [2:0] g_run;
    wire _1845;
    wire [1:0] _344;
    wire _1840;
    wire _1841;
    wire _1846;
    wire _2847;
    wire _2848;
    wire _2851;
    wire _1834;
    wire _1835;
    reg _1831;
    wire _1832;
    wire _1824;
    wire _1823;
    wire _1822;
    wire _1821;
    wire _1820;
    wire _1819;
    wire _1818;
    wire _1817;
    wire [2:0] _346;
    reg _1825;
    reg _1828;
    wire _1833;
    wire _348;
    wire _1836;
    wire _1895;
    wire _1792;
    wire _1793;
    wire _1892;
    wire _1891;
    wire _1893;
    wire _1896;
    wire _1897;
    wire _1898;
    wire _1889;
    wire _1888;
    wire _1890;
    wire _1899;
    wire _2852;
    wire _2858;
    wire _5774;
    wire _5775;
    wire _5776;
    wire _5780;
    wire _5417;
    wire _5782;
    wire _5430;
    wire _5428;
    wire _5431;
    wire _5432;
    wire _5784;
    wire _349;
    reg _2424;
    wire _5786;
    wire _350;
    wire _1884;
    wire _352;
    wire _1885;
    wire _1886;
    wire _1887;
    wire _5292;
    wire _5291;
    wire _5293;
    wire _5294;
    wire _5296;
    wire [15:0] _5797;
    wire [15:0] _5799;
    wire [15:0] _353;
    reg [15:0] g_ph;
    wire _1788;
    wire _1718;
    wire _1717;
    wire _1716;
    wire _1715;
    wire _1714;
    wire _1713;
    wire _1712;
    wire _1711;
    reg _1719;
    reg _1722;
    wire _1723;
    wire _1742;
    wire _1743;
    wire _1791;
    wire [17:0] _1782;
    wire _1780;
    wire _1781;
    wire [18:0] _1783;
    wire [17:0] _1778;
    wire [14:0] _1769;
    wire [15:0] _1770;
    reg [15:0] _1773;
    wire [18:0] _1775;
    wire _1776;
    wire _1777;
    wire [18:0] _1779;
    wire _1784;
    wire _5800;
    wire _5801;
    wire _5806;
    wire _5808;
    wire _354;
    reg g_hoff;
    wire _1725;
    wire [16:0] _1741;
    wire [18:0] _1747;
    wire _1748;
    wire _1749;
    wire [18:0] _1751;
    wire [17:0] _1703;
    wire [18:0] _1696;
    wire [15:0] _356;
    wire [14:0] _1692;
    wire [18:0] _1694;
    wire [18:0] _1697;
    reg [18:0] _1700;
    wire _1701;
    wire _1702;
    wire [18:0] _1704;
    wire _1752;
    wire _1766;
    wire _899;
    wire _1689;
    wire _1688;
    wire _1690;
    wire _1767;
    wire _1785;
    wire _1787;
    wire _1813;
    wire _1684;
    wire _1685;
    wire _1682;
    wire _1686;
    wire _1679;
    reg _1676;
    wire _1669;
    wire _1668;
    wire _1667;
    wire _1666;
    wire _1665;
    wire _1664;
    wire _1663;
    wire _1662;
    wire [2:0] _358;
    reg _1670;
    reg _1673;
    wire _1677;
    wire _1678;
    wire _1680;
    wire _1687;
    wire _1816;
    wire _1837;
    wire [1:0] _360;
    wire _2590;
    wire _2591;
    wire _362;
    wire _2587;
    wire _364;
    wire _366;
    wire _2584;
    wire _2585;
    wire _2586;
    wire _2588;
    wire _2592;
    wire _2593;
    wire _2598;
    wire [1:0] _5818;
    wire [1:0] _5870;
    wire _1882;
    wire [1:0] _5872;
    wire _5641;
    wire [1:0] _5879;
    wire _2583;
    wire [1:0] _5886;
    wire _2580;
    wire _2581;
    wire [1:0] _5888;
    wire [1:0] _367;
    reg [1:0] g_mode;
    wire _1660;
    wire _1661;
    wire _1838;
    wire _1848;
    wire _1862;
    wire _1871;
    wire g_rx_push;
    reg g_push_r;
    wire _1925;
    wire _2680;
    wire _5477;
    wire _5478;
    wire _5890;
    wire _5893;
    wire _368;
    reg _2677;
    wire _2683;
    wire _2682;
    wire _2684;
    wire _2643;
    wire _2644;
    wire _2255;
    wire [2:0] _2249;
    wire _2244;
    wire g_tx_bit_0;
    wire _2245;
    wire _2246;
    wire _2247;
    wire [2:0] _2250;
    wire _2252;
    wire _2253;
    wire _2218;
    wire _2254;
    wire _2256;
    reg _2259;
    wire _2211;
    wire g_rx_push_0;
    reg g_push_r_0;
    wire _2260;
    wire _2645;
    wire _4893;
    wire _370;
    wire _4894;
    wire _371;
    wire _4292;
    wire _4294;
    wire _5894;
    wire [5:0] _5900;
    reg [5:0] _5903;
    wire [5:0] _372;
    wire f_tx_empty;
    wire _2837;
    wire _2838;
    wire _2840;
    wire [7:0] _5076;
    wire [6:0] _5910;
    wire [7:0] _5911;
    wire [6:0] _5908;
    wire [7:0] _5909;
    wire [7:0] _5912;
    wire [7:0] _5913;
    wire [7:0] _5914;
    wire [7:0] _5915;
    wire [7:0] _5916;
    wire [7:0] _5904;
    wire [7:0] _5905;
    wire [7:0] _5906;
    wire [7:0] _5907;
    wire [7:0] _5917;
    wire [7:0] _373;
    reg [7:0] g_byte_0;
    wire [7:0] _5077;
    wire _5078;
    wire [7:0] _5086;
    wire _375;
    wire [7:0] _5087;
    wire _5088;
    wire [2:0] _5925;
    wire [5:0] _377;
    wire [5:0] _2202;
    wire _2203;
    wire _2204;
    wire [9:0] _2198;
    wire _2200;
    wire _2201;
    wire _2205;
    wire _2206;
    wire [2:0] _5926;
    wire [2:0] _5927;
    wire [2:0] _5928;
    wire [2:0] _5929;
    wire [2:0] _5919;
    wire [2:0] _5920;
    wire [2:0] _5921;
    wire [2:0] _5922;
    wire [2:0] _5923;
    wire [2:0] _5930;
    wire [2:0] _5932;
    wire [2:0] _378;
    reg [2:0] g_bitpos_0;
    reg _5096;
    wire _380;
    wire [31:0] _382;
    wire [30:0] _5985;
    wire [31:0] _5987;
    wire _5978;
    wire _5979;
    wire [31:0] _5981;
    wire [30:0] _5975;
    wire [31:0] _5977;
    wire [31:0] _5982;
    wire [5:0] _384;
    wire [5:0] _5971;
    wire _5972;
    wire _5973;
    wire [9:0] _5966;
    wire _5968;
    wire _5969;
    wire _386;
    wire _5965;
    wire _5970;
    wire _5974;
    wire [31:0] _5983;
    wire _2183;
    wire _2197;
    wire [31:0] _5984;
    wire [5:0] _388;
    wire [5:0] _5942;
    wire [5:0] _5943;
    wire [5:0] _5944;
    wire [5:0] _5945;
    wire [5:0] _5936;
    wire [5:0] _5937;
    wire [5:0] _5938;
    wire [5:0] _5939;
    wire [5:0] _5940;
    wire [5:0] _5946;
    wire [5:0] _5947;
    wire [5:0] _5949;
    wire [5:0] _389;
    reg [5:0] g_left_0;
    wire _2240;
    wire _2241;
    wire _4802;
    wire _4801;
    wire _4803;
    wire _4804;
    wire [31:0] _5988;
    wire _2182;
    wire [31:0] _5989;
    wire [31:0] _5990;
    wire [31:0] _391;
    wire _5956;
    wire _5957;
    wire [31:0] _5959;
    wire [30:0] _5953;
    wire [31:0] _5955;
    wire [31:0] _5960;
    wire [30:0] _5950;
    wire [31:0] _5952;
    wire [31:0] _5961;
    wire [31:0] _5962;
    wire [31:0] _5963;
    wire [31:0] _5964;
    wire [31:0] _5991;
    wire [31:0] _5992;
    wire [31:0] _5994;
    wire [31:0] _392;
    reg [31:0] g_crc_0;
    wire _4808;
    wire _4809;
    wire _5097;
    wire _5098;
    wire _5995;
    wire _5996;
    wire _5998;
    wire _6000;
    wire _393;
    reg g_last_0;
    wire _2567;
    wire _2564;
    wire _2568;
    wire _6002;
    wire _6003;
    wire _6004;
    wire _6006;
    wire _394;
    reg g_prev_0;
    wire _2561;
    wire _6007;
    wire _6008;
    wire _395;
    reg _2557;
    wire _2553;
    wire _6010;
    wire _6012;
    wire _6014;
    wire _396;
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
    wire [15:0] _6025;
    wire [15:0] _6016;
    wire [15:0] _6017;
    wire [15:0] _6018;
    wire [15:0] _6019;
    wire [15:0] _6020;
    wire [15:0] _6026;
    wire [15:0] _6028;
    wire [15:0] _397;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _2235;
    wire _2242;
    wire [2:0] _6045;
    wire [2:0] _6046;
    wire [2:0] _6064;
    wire [2:0] _6066;
    wire [2:0] _398;
    reg [2:0] g_run_0;
    wire _2180;
    wire [1:0] _400;
    wire _2175;
    wire _2176;
    wire _2181;
    wire _2831;
    wire _2832;
    wire _2835;
    wire _2169;
    wire _2170;
    reg _2166;
    wire _2167;
    wire _2159;
    wire _2158;
    wire _2157;
    wire _2156;
    wire _2155;
    wire _2154;
    wire _2153;
    wire _2152;
    wire [2:0] _402;
    reg _2160;
    reg _2163;
    wire _2168;
    wire _404;
    wire _2171;
    wire _2230;
    wire _2127;
    wire _2128;
    wire _2227;
    wire _2226;
    wire _2228;
    wire _2231;
    wire _2232;
    wire _2233;
    wire _2224;
    wire _2223;
    wire _2225;
    wire _2234;
    wire _2836;
    wire _2842;
    wire _6067;
    wire _6068;
    wire _6069;
    wire _6073;
    wire _6075;
    wire _6077;
    wire _405;
    reg _2398;
    wire _6079;
    wire _406;
    wire _2219;
    wire _2220;
    wire _2221;
    wire _2222;
    wire _5126;
    wire _5125;
    wire _5127;
    wire _5128;
    wire _5130;
    wire [15:0] _6090;
    wire [15:0] _6092;
    wire [15:0] _407;
    reg [15:0] g_ph_0;
    wire _2123;
    wire _2053;
    wire _2052;
    wire _2051;
    wire _2050;
    wire _2049;
    wire _2048;
    wire _2047;
    wire [7:0] _409;
    reg [7:0] _1710;
    wire _2046;
    reg _2054;
    reg _2057;
    wire _2058;
    wire _2077;
    wire _2078;
    wire _2126;
    wire [17:0] _2117;
    wire _2115;
    wire _2116;
    wire [18:0] _2118;
    wire [17:0] _2113;
    wire [14:0] _2104;
    wire [15:0] _2105;
    reg [15:0] _2108;
    wire gnd;
    wire [18:0] _2110;
    wire _2111;
    wire _2112;
    wire [18:0] _2114;
    wire _2119;
    wire _6093;
    wire _6094;
    wire _6099;
    wire _6101;
    wire _410;
    reg g_hoff_0;
    wire _2060;
    wire [16:0] _2076;
    wire [18:0] _2082;
    wire _2083;
    wire _2084;
    wire [18:0] _2086;
    wire [17:0] _2041;
    wire [18:0] _2034;
    wire [15:0] _412;
    wire [14:0] _2030;
    wire [18:0] _2032;
    wire [18:0] _2035;
    reg [18:0] _2038;
    wire _2039;
    wire _2040;
    wire [18:0] _2042;
    wire _2087;
    wire _2101;
    wire _885;
    wire _2027;
    wire _2026;
    wire _2028;
    wire _2102;
    wire _2120;
    wire _2122;
    wire _2148;
    wire [1:0] _414;
    wire _2022;
    wire _2023;
    wire _2024;
    wire _2017;
    reg _2014;
    wire _2007;
    wire _2006;
    wire _2005;
    wire _2004;
    wire _2003;
    wire _2002;
    wire _2001;
    wire _2000;
    wire [2:0] _416;
    reg _2008;
    reg _2011;
    wire _2015;
    wire _2016;
    wire _2018;
    wire _2025;
    wire _2151;
    wire _418;
    wire _2172;
    wire _1998;
    wire _1999;
    wire _2173;
    wire [1:0] _6163;
    wire _2217;
    wire [1:0] _6165;
    wire _5934;
    wire [1:0] _6172;
    wire _2522;
    wire [1:0] _6179;
    wire _2519;
    wire _2520;
    wire [1:0] _6181;
    wire [1:0] _419;
    reg [1:0] g_mode_0;
    wire _2020;
    wire _2394;
    wire _5225;
    wire _6187;
    wire _5221;
    wire [2:0] _3879;
    wire [2:0] _3878;
    wire [2:0] _3877;
    wire [2:0] _3876;
    reg [2:0] f_w_tx_pin;
    wire _3872;
    wire _3871;
    wire _3870;
    wire _3869;
    reg _3873;
    wire _6182;
    wire _6183;
    wire [2:0] _6185;
    wire [2:0] _420;
    wire _5219;
    wire _5222;
    wire _5223;
    wire _6189;
    wire _421;
    reg _2392;
    wire _423;
    wire _2388;
    wire _425;
    wire _2389;
    wire _2393;
    wire _2395;
    wire _2400;
    wire _2405;
    wire f_pkt_tx_req0;
    wire _2409;
    wire f_pkt_g0;
    wire _6190;
    wire _6192;
    wire _6194;
    wire _427;
    wire f_spec_we;
    wire _6196;
    wire _428;
    reg _1934;
    wire _2386;
    wire _1963;
    wire _430;
    wire _1962;
    wire f_store_we;
    wire [2:0] _6200;
    wire [2:0] _6201;
    wire [2:0] _6203;
    wire [2:0] _6204;
    wire [2:0] _431;
    reg [2:0] f_pf_n;
    wire _1957;
    wire _1958;
    wire _1953;
    wire _1959;
    wire f_fetch_rd;
    wire _1961;
    wire _1965;
    wire _2385;
    wire _2387;
    wire _2452;
    wire _2455;
    wire _2457;
    wire _2458;
    wire _2459;
    wire _2460;
    wire _2463;
    wire _6198;
    wire _6206;
    wire _6207;
    wire _432;
    reg f_pf_infl;
    wire _6211;
    wire [127:0] _6212;
    wire [127:0] _433;
    reg [127:0] f_shadow0;
    wire [2:0] _4957;
    wire [2:0] _4956;
    wire [2:0] _4958;
    wire [2:0] _4954;
    wire [2:0] _4953;
    wire [2:0] _4952;
    wire [2:0] _4951;
    reg [2:0] _4955;
    wire [2:0] f_a_rst;
    wire _6213;
    wire _6214;
    wire [15:0] _6224;
    wire [15:0] _6226;
    wire [15:0] _434;
    reg [15:0] _531;
    wire [1:0] _1025;
    reg [15:0] _1026;
    wire _1028;
    wire _1119;
    wire [1:0] _514;
    wire [3:0] _515;
    wire [7:0] _516;
    wire [111:0] _993;
    wire [7:0] f_chgmask3;
    wire [111:0] _987;
    wire [7:0] f_chgmask2;
    wire [7:0] f_chgmask0;
    reg [7:0] _6232;
    wire [7:0] _6233;
    wire [7:0] _6234;
    wire [7:0] f_watch;
    wire [7:0] _6229;
    wire [7:0] _6230;
    wire [7:0] _6235;
    wire _436;
    wire _6227;
    wire [7:0] _6236;
    reg [7:0] _6239;
    wire [7:0] f_kept;
    wire [7:0] _517;
    reg [7:0] _511;
    wire [7:0] f_chg_now;
    wire _6241;
    wire [7:0] _6243;
    wire _6240;
    wire [7:0] _6244;
    wire [7:0] _6246;
    wire [7:0] _438;
    reg [7:0] f_changed;
    wire [7:0] _513;
    wire [7:0] f_changed_all;
    wire [7:0] _1019;
    wire _1021;
    wire _1022;
    wire [7:0] f_chgmask1;
    wire _1018;
    wire _1023;
    wire [7:0] _1012;
    wire [7:0] _1010;
    wire [7:0] _440;
    reg [7:0] _492;
    reg [7:0] f_pins_s;
    wire [7:0] _1011;
    wire [7:0] _1013;
    wire _1015;
    wire [111:0] _981;
    wire f_valid1;
    wire _1016;
    wire _1024;
    wire _1120;
    wire _1130;
    wire _1169;
    wire _1170;
    wire _1174;
    wire f_fire1;
    wire [1:0] _1346;
    wire [1:0] f_winner;
    reg [5:0] _6256;
    wire _6257;
    wire _6258;
    wire [5:0] _6259;
    wire [5:0] _442;
    wire [5:0] _6250;
    wire [5:0] _443;
    reg [5:0] _6249;
    wire [1:0] f_policy;
    wire _6253;
    wire [5:0] _6254;
    wire [5:0] _6255;
    wire [5:0] _6260;
    wire _6251;
    wire [5:0] _6261;
    wire [5:0] _6262;
    wire [5:0] _444;
    reg [5:0] _1568;
    wire [5:0] _4123;
    wire _4124;
    wire _4125;
    wire _4126;
    wire _4131;
    wire _4136;
    wire _4141;
    wire _4122;
    wire _4142;
    wire _4169;
    wire _6264;
    wire _5060;
    wire _5061;
    wire _5059;
    wire _5062;
    wire _6266;
    wire _445;
    reg f_pf_on;
    wire vdd;
    wire _447;
    wire _449;
    wire _6267;
    wire _6268;
    wire _450;
    reg _1940;
    wire _452;
    wire _1941;
    wire _1936;
    wire _1937;
    wire _1942;
    wire _1946;
    wire _1951;
    wire _2728;
    wire _2718;
    wire _2719;
    wire f_entry_now;
    wire f_act_en;
    wire _6270;
    wire [15:0] _6280;
    wire [15:0] _6282;
    wire [15:0] _453;
    reg [15:0] f_clk0;
    wire [1:0] _3002;
    reg [15:0] _3003;
    wire [15:0] _3001;
    wire _3004;
    wire [63:0] _586;
    wire _2999;
    wire _2997;
    wire _2998;
    wire _3000;
    wire _3005;
    wire _3010;
    wire _3018;
    wire f_viol_now;
    wire [2:0] _6288;
    wire [2:0] _6291;
    wire _6284;
    wire [2:0] _6292;
    wire _6283;
    wire [2:0] _6297;
    wire [2:0] _6299;
    wire [2:0] _454;
    reg [2:0] f_beat_r;
    wire _546;
    wire f_in_fetch;
    wire _547;
    wire [127:0] _6304;
    wire _6300;
    wire [127:0] _6305;
    wire [127:0] _455;
    reg [127:0] _477;
    wire [511:0] f_rec;
    wire [111:0] _488;
    wire f_valid0;
    wire _502;
    wire _524;
    wire _836;
    wire _919;
    wire _966;
    wire f_in_eval;
    wire _967;
    wire _976;
    wire f_fire0;
    wire _1445;
    wire _1446;
    wire _1560;
    wire [1:0] _6324;
    wire _6309;
    wire [1:0] _6311;
    wire _6307;
    wire [1:0] _6325;
    wire _6306;
    wire [1:0] _6328;
    wire _457;
    wire [1:0] _6330;
    wire [1:0] _6332;
    wire [1:0] _458;
    reg [1:0] _472;
    wire _1618;
    wire _460;
    wire _3992;
    wire _3994;
    wire _6334;
    wire _6344;
    wire _461;
    reg f_sweeping;
    wire _6357;
    wire _462;
    reg f_image_valid;
    wire _464;
    wire _2945;
    wire _2946;
    wire [7:0] _6392;
    wire [7:0] _465;
    reg [7:0] f_pout;
    wire _3917;
    wire [23:0] _467;
    wire [2:0] _3913;
    reg _3924;
    wire [7:0] _3988;
    wire [7:0] _6394;
    assign _1611 = _93[11:0];
    assign _1608 = _1601 < _1598;
    assign _1609 = _1583 & _1608;
    assign _1610 = _1609 ? _1598 : _1601;
    assign _1612 = _1610 < _1611;
    assign _1613 = _1612 ? _1611 : _1610;
    assign _1614 = _1594 ? _1610 : _1613;
    assign _1600 = 12'b000000000000;
    assign _1438 = 12'b111111111111;
    assign _1435 = _1433[11:0];
    assign _1432 = 13'b0000000000000;
    assign _1429 = 10'b0000000000;
    assign _1430 = { _1429,
                     _1426 };
    assign _1431 = _1422 - _1430;
    assign _1425 = 3'b000;
    always @* begin
        case (f_winner)
        0:
            _1405 = f_adjage0;
        1:
            _1405 = f_adjage1;
        2:
            _1405 = f_adjage2;
        default:
            _1405 = f_adjage3;
        endcase
    end
    assign _1 = _1405;
    always @(posedge _449) begin
        if (_447)
            _1426 <= _1425;
        else
            _1426 <= _1;
    end
    assign _1427 = { _1429,
                     _1426 };
    assign _1412 = 13'b1111111111111;
    assign _1411 = _1409[12:0];
    assign _1406 = 16'b0001111111111111;
    assign _1410 = _1406 < _1409;
    assign _1413 = _1410 ? _1412 : _1411;
    assign _2 = _1413;
    always @(posedge _449) begin
        if (_447)
            _1422 <= _1432;
        else
            _1422 <= _2;
    end
    assign _1428 = _1422 < _1427;
    assign _1433 = _1428 ? _1432 : _1431;
    assign _1419 = 13'b0111111111111;
    assign _1434 = _1419 < _1433;
    assign _1437 = _1434 ? _1438 : _1435;
    assign _1417 = 1'b0;
    assign _1414 = 16'b1111111111111111;
    assign _1415 = _1409 == _1414;
    assign _3 = _1415;
    always @(posedge _449) begin
        if (_447)
            _1418 <= _1417;
        else
            _1418 <= _3;
    end
    assign _1439 = _1418 ? _1438 : _1437;
    assign _4 = _1439;
    always @(posedge _449) begin
        if (_447)
            _1601 <= _1600;
        else
            _1601 <= _4;
    end
    assign _1442 = _1409[11:0];
    always @* begin
        case (f_winner)
        0:
            _1408 = _525;
        1:
            _1408 = _1025;
        2:
            _1408 = _1191;
        default:
            _1408 = _1407;
        endcase
    end
    always @* begin
        case (_1408)
        0:
            _1409 = f_clk0;
        1:
            _1409 = _531;
        2:
            _1409 = _534;
        default:
            _1409 = _534;
        endcase
    end
    assign _1440 = 16'b0000111111111111;
    assign _1441 = _1440 < _1409;
    assign _1444 = _1441 ? _1438 : _1442;
    assign _5 = _1444;
    always @(posedge _449) begin
        if (_447)
            _1598 <= _1600;
        else
            _1598 <= _5;
    end
    assign _1602 = _1598 < _1601;
    assign _1603 = _1583 & _1602;
    assign _1604 = _1603 ? _1598 : _1601;
    assign _1595 = _93[23:12];
    assign _1605 = _1595 < _1604;
    assign _1606 = _1605 ? _1595 : _1604;
    assign _1593 = 8'b00000000;
    assign _1594 = _1578 == _1593;
    assign _1607 = _1594 ? _1604 : _1606;
    assign _1591 = 8'b11111111;
    assign _1590 = _1588[7:0];
    assign _1585 = 2'b10;
    assign _1584 = 2'b01;
    assign _1573 = _1569 == _1572;
    assign _1565 = _1561 & _1564;
    assign _1574 = _1565 & _1573;
    assign _6 = _1574;
    always @(posedge _449) begin
        if (_447)
            _1583 <= _1417;
        else
            _1583 <= _6;
    end
    assign _1586 = _1583 ? _1585 : _1584;
    assign _1580 = 7'b0000000;
    assign _1587 = { _1580,
                     _1586 };
    assign _1578 = _93[31:24];
    assign _1579 = { gnd,
                     _1578 };
    assign _1588 = _1579 + _1587;
    assign _1589 = _1588[8:8];
    assign _1592 = _1589 ? _1591 : _1590;
    assign _1615 = { _1592,
                     _1607,
                     _1614 };
    assign _8 = host_cov_wdata;
    assign _1616 = _1577 ? _1615 : _8;
    assign _1629 = _1577 | f_host_cov_we;
    assign _1627 = ~ f_sweeping;
    assign _1622 = ~ _1564;
    assign _1620 = ~ _1577;
    assign _1619 = _62 & _1618;
    assign _1621 = _1619 & _1620;
    assign _1623 = _1621 & _1622;
    assign f_host_cov_we = _1623 & _1627;
    assign _1631 = ~ f_host_cov_we;
    assign _1630 = ~ _1577;
    assign _1632 = _1630 & _1631;
    assign _12 = _1572;
    always @(posedge _449) begin
        if (_447)
            _1636 <= _1593;
        else
            _1636 <= _12;
    end
    assign _14 = host_cov_addr;
    assign _1633 = _1564 ? _1572 : _14;
    assign _1637 = _1577 ? _1636 : _1633;
    assign _17 = host_rec_wdata;
    assign _2379 = _260[7:0];
    assign _2377 = 4'b0000;
    assign _2376 = _2299[3:0];
    assign _2378 = _2376 == _2377;
    assign _2380 = _2378 ? _2304 : _2379;
    assign _2374 = _260[15:8];
    assign _2372 = 4'b0001;
    assign _2371 = _2299[3:0];
    assign _2373 = _2371 == _2372;
    assign _2375 = _2373 ? _2304 : _2374;
    assign _2369 = _260[23:16];
    assign _2367 = 4'b0010;
    assign _2366 = _2299[3:0];
    assign _2368 = _2366 == _2367;
    assign _2370 = _2368 ? _2304 : _2369;
    assign _2364 = _260[31:24];
    assign _2362 = 4'b0011;
    assign _2361 = _2299[3:0];
    assign _2363 = _2361 == _2362;
    assign _2365 = _2363 ? _2304 : _2364;
    assign _2359 = _260[39:32];
    assign _2357 = 4'b0100;
    assign _2356 = _2299[3:0];
    assign _2358 = _2356 == _2357;
    assign _2360 = _2358 ? _2304 : _2359;
    assign _2354 = _260[47:40];
    assign _2352 = 4'b0101;
    assign _2351 = _2299[3:0];
    assign _2353 = _2351 == _2352;
    assign _2355 = _2353 ? _2304 : _2354;
    assign _2349 = _260[55:48];
    assign _2347 = 4'b0110;
    assign _2346 = _2299[3:0];
    assign _2348 = _2346 == _2347;
    assign _2350 = _2348 ? _2304 : _2349;
    assign _2344 = _260[63:56];
    assign _2342 = 4'b0111;
    assign _2341 = _2299[3:0];
    assign _2343 = _2341 == _2342;
    assign _2345 = _2343 ? _2304 : _2344;
    assign _2339 = _260[71:64];
    assign _2337 = 4'b1000;
    assign _2336 = _2299[3:0];
    assign _2338 = _2336 == _2337;
    assign _2340 = _2338 ? _2304 : _2339;
    assign _2334 = _260[79:72];
    assign _2332 = 4'b1001;
    assign _2331 = _2299[3:0];
    assign _2333 = _2331 == _2332;
    assign _2335 = _2333 ? _2304 : _2334;
    assign _2329 = _260[87:80];
    assign _2327 = 4'b1010;
    assign _2326 = _2299[3:0];
    assign _2328 = _2326 == _2327;
    assign _2330 = _2328 ? _2304 : _2329;
    assign _2324 = _260[95:88];
    assign _2322 = 4'b1011;
    assign _2321 = _2299[3:0];
    assign _2323 = _2321 == _2322;
    assign _2325 = _2323 ? _2304 : _2324;
    assign _2319 = _260[103:96];
    assign _2317 = 4'b1100;
    assign _2316 = _2299[3:0];
    assign _2318 = _2316 == _2317;
    assign _2320 = _2318 ? _2304 : _2319;
    assign _2314 = _260[111:104];
    assign _2312 = 4'b1101;
    assign _2311 = _2299[3:0];
    assign _2313 = _2311 == _2312;
    assign _2315 = _2313 ? _2304 : _2314;
    assign _2309 = _260[119:112];
    assign _2307 = 4'b1110;
    assign _2306 = _2299[3:0];
    assign _2308 = _2306 == _2307;
    assign _2310 = _2308 ? _2304 : _2309;
    assign _19 = host_pkt_wdata;
    assign _1655 = _1651 ? _19 : _1654;
    assign _20 = _1655;
    always @(posedge _449) begin
        if (_447)
            _1654 <= _1593;
        else
            _1654 <= _20;
    end
    assign f_pkt_pd1 = g_byte;
    assign _1993 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _22 = _1993;
    always @(posedge _449) begin
        if (_447)
            f_pkt_wd1 <= _1593;
        else
            f_pkt_wd1 <= _22;
    end
    assign f_pkt_pd0 = g_byte_0;
    assign _2289 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _24 = _2289;
    always @(posedge _449) begin
        if (_447)
            f_pkt_wd0 <= _1593;
        else
            f_pkt_wd0 <= _24;
    end
    always @* begin
        case (_1970)
        0:
            _2304 = f_pkt_wd0;
        1:
            _2304 = f_pkt_wd1;
        2:
            _2304 = _1654;
        default:
            _2304 = _1654;
        endcase
    end
    assign _2303 = _260[127:120];
    assign _2301 = 4'b1111;
    assign _2300 = _2299[3:0];
    assign _2302 = _2300 == _2301;
    assign _2305 = _2302 ? _2304 : _2303;
    assign _2381 = { _2305,
                     _2310,
                     _2315,
                     _2320,
                     _2325,
                     _2330,
                     _2335,
                     _2340,
                     _2345,
                     _2350,
                     _2355,
                     _2360,
                     _2365,
                     _2370,
                     _2375,
                     _2380 };
    assign _2382 = f_store_we ? _17 : _2381;
    assign _2383 = f_store_we | f_rmw_go;
    assign _2437 = f_pkt_g0 | f_pkt_g1;
    assign _2448 = _2437 | f_pkt_gh;
    assign _2384 = f_fetch_rd | f_sweeping;
    assign _2449 = _2384 | _2448;
    assign _2464 = _2449 | _2463;
    assign _2483 = f_pf_n[1:0];
    assign _2482 = f_beat_r[1:0];
    assign f_beat = _1951 ? _2483 : _2482;
    assign _2485 = { _1568,
                     f_beat };
    assign _2480 = f_sw_cnt[11:4];
    assign _29 = host_rec_waddr;
    assign _2473 = f_pf_n[1:0];
    assign _2474 = { f_pf_loc,
                     _2473 };
    assign _2472 = _2471[11:4];
    assign _2475 = _2463 ? _2474 : _2472;
    assign _2476 = f_store_we ? _29 : _2475;
    assign _2481 = f_sweeping ? _2480 : _2476;
    assign _2486 = f_fetch_rd ? _2485 : _2481;
    assign _2490 = { _1978,
                     _2274 };
    assign _2517 = _2493 ? _2516 : _2496;
    assign _35 = _2517;
    always @(posedge _449) begin
        if (_447)
            _2496 <= _1593;
        else
            _2496 <= _35;
    end
    assign _2572 = 3'b001;
    assign _2573 = _2571 ? _2572 : _2544;
    assign _2542 = 3'b100;
    assign _2541 = 3'b010;
    assign _2543 = f_lane0_out ? _2542 : _2541;
    assign _2544 = _2537 ? _2543 : _2540;
    assign _2574 = _2173 ? _2573 : _2544;
    assign _2576 = _2522 ? _1425 : _2574;
    assign _2578 = _2520 ? _1425 : _2576;
    assign _38 = _2578;
    always @(posedge _449) begin
        if (_447)
            _2540 <= _1425;
        else
            _2540 <= _38;
    end
    assign _2641 = { _885,
                     _888,
                     _891,
                     _894,
                     gnd,
                     _2540 };
    assign _2634 = _2632 ? _2572 : _2605;
    assign _2604 = f_lane1_out ? _2542 : _2541;
    assign _2605 = _2598 ? _2604 : _2601;
    assign _2635 = _1838 ? _2634 : _2605;
    assign _2637 = _2583 ? _1425 : _2635;
    assign _2639 = _2581 ? _1425 : _2637;
    assign _39 = _2639;
    always @(posedge _449) begin
        if (_447)
            _2601 <= _1425;
        else
            _2601 <= _39;
    end
    assign _2640 = { _899,
                     _902,
                     _909,
                     _916,
                     gnd,
                     _2601 };
    assign _2642 = { _2640,
                     _2641 };
    assign _2670 = 8'b00000001;
    assign _2671 = _2665 + _2670;
    assign _2667 = _2665 == _1591;
    assign _2668 = ~ _2667;
    assign _2659 = ~ g_rx_push_0;
    assign _2656 = _2250 == _1425;
    assign _2657 = ~ _2656;
    assign _2653 = _1998 | _885;
    assign _2650 = ~ _2217;
    assign _2651 = _2520 & _2650;
    assign _2652 = _2651 & _423;
    assign _2654 = _2652 & _2653;
    assign _2658 = _2654 & _2657;
    assign _2660 = _2658 & _2659;
    assign _2649 = _2645 & _2648;
    assign _2661 = _2649 | _2660;
    assign _2662 = _2661 | _76;
    assign _2669 = _2662 & _2668;
    assign _2672 = _2669 ? _2671 : _2665;
    assign _2674 = _46 ? _1593 : _2672;
    assign _41 = _2674;
    always @(posedge _449) begin
        if (_447)
            _2665 <= _1593;
        else
            _2665 <= _41;
    end
    assign _2710 = _2704 + _2670;
    assign _2706 = _2704 == _1591;
    assign _2707 = ~ _2706;
    assign _2698 = ~ g_rx_push;
    assign _2695 = _1915 == _1425;
    assign _2696 = ~ _2695;
    assign _2692 = _1660 | _899;
    assign _2689 = ~ _1882;
    assign _2690 = _2581 & _2689;
    assign _2691 = _2690 & _366;
    assign _2693 = _2691 & _2692;
    assign _2697 = _2693 & _2696;
    assign _2699 = _2697 & _2698;
    assign _2648 = _370 ? _2647 : _863;
    assign _2687 = _2684 & _2648;
    assign _2688 = _2686 | _2687;
    assign _2700 = _2688 | _2699;
    assign _2701 = _2700 | _75;
    assign _2708 = _2701 & _2707;
    assign _2711 = _2708 ? _2710 : _2704;
    assign _2713 = _46 ? _1593 : _2711;
    assign _42 = _2713;
    always @(posedge _449) begin
        if (_447)
            _2704 <= _1593;
        else
            _2704 <= _42;
    end
    assign _2780 = _2774 + _2670;
    assign _2776 = _2774 == _1591;
    assign _2777 = ~ _2776;
    assign _2770 = _2767 & _863;
    assign _2771 = _2769 | _2770;
    assign _2778 = _2771 & _2777;
    assign _2781 = _2778 ? _2780 : _2774;
    assign _2783 = _46 ? _1593 : _2781;
    assign _43 = _2783;
    always @(posedge _449) begin
        if (_447)
            _2774 <= _1593;
        else
            _2774 <= _43;
    end
    assign _2795 = _2789 + _2670;
    assign _2791 = _2789 == _1591;
    assign _2792 = ~ _2791;
    assign _2793 = _2786 & _2792;
    assign _2796 = _2793 ? _2795 : _2789;
    assign _2798 = _46 ? _1593 : _2796;
    assign _44 = _2798;
    always @(posedge _449) begin
        if (_447)
            _2789 <= _1593;
        else
            _2789 <= _44;
    end
    assign _2811 = _2805 + _2670;
    assign _2807 = _2805 == _1591;
    assign _2808 = ~ _2807;
    assign _2809 = _2802 & _2808;
    assign _2812 = _2809 ? _2811 : _2805;
    assign _46 = host_drop_clear;
    assign _2814 = _46 ? _1593 : _2812;
    assign _47 = _2814;
    always @(posedge _449) begin
        if (_447)
            _2805 <= _1593;
        else
            _2805 <= _47;
    end
    assign _2815 = { _2805,
                     _2789,
                     _2774,
                     _2704,
                     _2665 };
    assign _2868 = 1'b1;
    assign _2830 = f_act_en & _2829;
    assign _2864 = _2830 & _2863;
    assign _2869 = _2864 ? _2868 : _2867;
    assign _2871 = _64 ? _1417 : _2869;
    assign _49 = _2871;
    always @(posedge _449) begin
        if (_447)
            _2867 <= _1417;
        else
            _2867 <= _49;
    end
    assign _2875 = { _2420,
                     _2394 };
    assign _2936 = _2932 ? _2924 : _2935;
    assign _2938 = _64 ? _1425 : _2936;
    assign _54 = _2938;
    always @(posedge _449) begin
        if (_447)
            _2935 <= _1425;
        else
            _2935 <= _54;
    end
    assign _2931 = ~ _2930;
    assign _2921 = _2878 ? _2572 : _2541;
    assign _2917 = 3'b011;
    assign _2918 = _2891 ? _2917 : _2542;
    assign _2922 = _2886 ? _2921 : _2918;
    assign _2913 = 3'b101;
    assign _2912 = 3'b110;
    assign _2914 = _2905 ? _2913 : _2912;
    assign _2911 = 3'b111;
    assign _2915 = _2907 ? _2914 : _2911;
    assign _2923 = _2901 ? _2922 : _2915;
    assign _2906 = _238 & _370;
    assign _2902 = _430 | _62;
    assign _2903 = _2902 | _60;
    assign _2904 = _2903 | _272;
    assign _2905 = f_sweeping & _2904;
    assign _2907 = _2905 | _2906;
    assign _2908 = _2907 | _1647;
    assign _2897 = f_image_valid & _2896;
    assign _2898 = ~ _2897;
    assign _2899 = _464 & _2898;
    assign _2889 = _57[1:1];
    assign _2890 = _2889 & _2420;
    assign _57 = host_lane_we;
    assign _2887 = _57[0:0];
    assign _2888 = _2887 & _2394;
    assign _2891 = _2888 | _2890;
    assign _2900 = _2891 | _2899;
    assign _58 = _1564;
    always @(posedge _449) begin
        if (_447)
            _1577 <= _1417;
        else
            _1577 <= _58;
    end
    assign _2883 = _1564 | _1577;
    assign _2882 = _62 & _1618;
    assign _2884 = _2882 & _2883;
    assign _2880 = ~ _1618;
    assign _60 = host_cov_re;
    assign _62 = host_cov_we;
    assign _2879 = _62 | _60;
    assign _2881 = _2879 & _2880;
    assign _2885 = _2881 | _2884;
    assign _2877 = ~ _1618;
    assign _2876 = _430 | _427;
    assign _2878 = _2876 & _2877;
    assign _2886 = _2878 | _2885;
    assign _2901 = _2886 | _2900;
    assign _2909 = _2901 | _2908;
    assign _2924 = _2909 ? _2923 : _1425;
    assign _2926 = _2924 == _1425;
    assign _2927 = ~ _2926;
    assign _2932 = _2927 & _2931;
    assign _2940 = _2932 ? _2868 : _2930;
    assign _64 = host_err_clear;
    assign _2942 = _64 ? _1417 : _2940;
    assign _65 = _2942;
    always @(posedge _449) begin
        if (_447)
            _2930 <= _1417;
        else
            _2930 <= _65;
    end
    assign _67 = _1569;
    always @(posedge _449) begin
        if (_447)
            _1572 <= _1593;
        else
            _1572 <= _67;
    end
    assign _1569 = { _1568,
                     f_winner };
    assign _2800 = _1569 == _1572;
    assign _2801 = ~ _2800;
    assign _2943 = ~ _1564;
    assign _2944 = _1561 & _2943;
    assign _68 = _2944;
    always @(posedge _449) begin
        if (_447)
            _1564 <= _1417;
        else
            _1564 <= _68;
    end
    assign _70 = host_cover_en;
    assign _1561 = _1560 & _70;
    assign _2799 = _1561 & _1564;
    assign _2802 = _2799 & _2801;
    assign _2951 = _2802 ? _2868 : _2949;
    assign _2953 = _2946 ? _1417 : _2951;
    assign _71 = _2953;
    always @(posedge _449) begin
        if (_447)
            _2949 <= _1417;
        else
            _2949 <= _71;
    end
    assign _2786 = _307 & _2785;
    assign _2958 = _2786 ? _2868 : _2956;
    assign _2960 = _2946 ? _1417 : _2958;
    assign _73 = _2960;
    always @(posedge _449) begin
        if (_447)
            _2956 <= _1417;
        else
            _2956 <= _73;
    end
    assign _2961 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _2961;
    assign _75 = f_pkt_drop1;
    assign _2963 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _2963;
    assign _76 = f_pkt_drop0;
    assign _2970 = _76 | _75;
    assign _2968 = _371 & _2647;
    assign _2768 = ~ _2767;
    assign _2761 = f_eng_wait & f_eng_push;
    assign _2769 = _2761 & _2768;
    assign _2685 = ~ _2684;
    assign _2681 = _2677 & _2680;
    assign _2686 = _2681 & _2685;
    assign _2965 = _2686 | _2769;
    assign _77 = _2965;
    assign _2966 = f_rx_push & _863;
    assign _2967 = _2966 | _77;
    assign _2969 = _2967 | _2968;
    assign _2971 = _2969 | _2970;
    assign _2976 = _2971 ? _2868 : _2974;
    assign _2978 = _2946 ? _1417 : _2976;
    assign _78 = _2978;
    always @(posedge _449) begin
        if (_447)
            _2974 <= _1417;
        else
            _2974 <= _78;
    end
    assign _2983 = f_shadow0[61:61];
    assign _2982 = _586[61:61];
    assign _2984 = _1951 ? _2983 : _2982;
    assign _2985 = f_entry_now & _2984;
    assign _2990 = _2985 ? _2868 : _2988;
    assign _82 = host_irq_ack;
    assign _2992 = _82 ? _1417 : _2990;
    assign _2994 = _2946 ? _1417 : _2992;
    assign _83 = _2994;
    always @(posedge _449) begin
        if (_447)
            _2988 <= _1417;
        else
            _2988 <= _83;
    end
    assign _3023 = f_policy == _3022;
    assign _3025 = _3023 ? _2868 : _2981;
    assign _3021 = f_policy == _3825;
    assign _3027 = _3021 ? _2868 : _3025;
    assign _3028 = f_viol_now ? _3027 : _2981;
    assign _3029 = _1560 ? _2981 : _3028;
    assign _2996 = _472 == _1585;
    assign _3030 = _2996 ? _3029 : _2981;
    assign _3032 = _2946 ? _1417 : _3030;
    assign _84 = _3032;
    always @(posedge _449) begin
        if (_447)
            _2981 <= _1417;
        else
            _2981 <= _84;
    end
    assign _3047 = ~ _3046;
    assign _86 = host_tx_wm;
    assign _3040 = { gnd,
                     _86 };
    assign _3041 = _3040 < _372;
    assign _3042 = ~ _3041;
    assign _88 = host_tx_wm_en;
    assign _3043 = _88 & _3042;
    assign _3035 = 5'b00001;
    assign _3033 = 5'b00000;
    assign _90 = host_rx_wm;
    assign _3034 = _90 == _3033;
    assign _3036 = _3034 ? _3035 : _90;
    assign _3037 = { gnd,
                     _3036 };
    assign _3038 = f_rx_rc < _3037;
    assign _3039 = ~ _3038;
    assign _3044 = _3039 | _3043;
    assign _3048 = _3044 | _3047;
    assign _3049 = _3048 | _2981;
    assign _3050 = _3049 | _2988;
    assign _93 = ram_cov_rdata;
    assign _3053 = 32'b00000000000000000000000000000000;
    assign _3051 = ~ f_sweeping;
    assign _3052 = _1618 & _3051;
    assign _3054 = _3052 ? _93 : _3053;
    assign _3602 = _3059 == _2911;
    assign _3603 = _3056 & _3602;
    assign _3600 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _449) begin
        if (_447)
            _3604 <= _3600;
        else
            if (_3603)
                _3604 <= _114;
    end
    assign _3596 = _3059 == _2912;
    assign _3597 = _3056 & _3596;
    always @(posedge _449) begin
        if (_447)
            _3598 <= _3600;
        else
            if (_3597)
                _3598 <= _114;
    end
    assign _3590 = _3059 == _2913;
    assign _3591 = _3056 & _3590;
    always @(posedge _449) begin
        if (_447)
            _3592 <= _3600;
        else
            if (_3591)
                _3592 <= _114;
    end
    assign _3584 = _3059 == _2542;
    assign _3585 = _3056 & _3584;
    always @(posedge _449) begin
        if (_447)
            _3586 <= _3600;
        else
            if (_3585)
                _3586 <= _114;
    end
    assign _3578 = _3059 == _2917;
    assign _3579 = _3056 & _3578;
    always @(posedge _449) begin
        if (_447)
            _3580 <= _3600;
        else
            if (_3579)
                _3580 <= _114;
    end
    assign _3572 = _3059 == _2541;
    assign _3573 = _3056 & _3572;
    always @(posedge _449) begin
        if (_447)
            _3574 <= _3600;
        else
            if (_3573)
                _3574 <= _114;
    end
    assign _3566 = _3059 == _2572;
    assign _3567 = _3056 & _3566;
    always @(posedge _449) begin
        if (_447)
            _3568 <= _3600;
        else
            if (_3567)
                _3568 <= _114;
    end
    assign _3061 = _3059 + _2572;
    assign _3062 = _3056 ? _3061 : _3059;
    assign _96 = _3062;
    always @(posedge _449) begin
        if (_447)
            _3059 <= _1425;
        else
            _3059 <= _96;
    end
    assign _3560 = _3059 == _1425;
    assign _3561 = _3056 & _3560;
    assign _3530 = _3420 - _3525;
    assign _3070 = 29'b00000000000000000000000000000;
    assign _3072 = 29'b00000000000000000000000000001;
    assign _3073 = ts_hi_m1_n - _3072;
    assign _3066 = ts_reg[2:0];
    assign _3068 = _3066 == _2911;
    assign _3074 = _3068 ? _3073 : ts_hi_m1_n;
    assign _97 = _3074;
    always @(posedge _449) begin
        if (_447)
            ts_hi_m1_n <= _3070;
        else
            ts_hi_m1_n <= _97;
    end
    assign ts_hi_m1 = ~ ts_hi_m1_n;
    assign _3527 = ts_reg[31:3];
    assign _3092 = _3079 + _2572;
    assign _3088 = _3079 == _2911;
    assign _3089 = ~ _3088;
    assign _3086 = _970[0:0];
    assign _3090 = _3086 & _3089;
    assign _3093 = _3090 ? _3092 : _3079;
    assign _3083 = _970[0:0];
    assign _3084 = ~ _3083;
    assign _3081 = f_changed[0:0];
    assign _3080 = f_chg_now[0:0];
    assign _3082 = _3080 & _3081;
    assign _3085 = _3082 & _3084;
    assign _3095 = _3085 ? _2572 : _3093;
    assign _3076 = _472 == _1584;
    assign _3096 = _3076 ? _3095 : _3079;
    assign _98 = _3096;
    always @(posedge _449) begin
        if (_447)
            _3079 <= _1425;
        else
            _3079 <= _98;
    end
    assign _3518 = _970[0:0];
    assign _3520 = _3518 ? _3079 : _1425;
    assign _3113 = _3100 + _2572;
    assign _3109 = _3100 == _2911;
    assign _3110 = ~ _3109;
    assign _3107 = _970[1:1];
    assign _3111 = _3107 & _3110;
    assign _3114 = _3111 ? _3113 : _3100;
    assign _3104 = _970[1:1];
    assign _3105 = ~ _3104;
    assign _3102 = f_changed[1:1];
    assign _3101 = f_chg_now[1:1];
    assign _3103 = _3101 & _3102;
    assign _3106 = _3103 & _3105;
    assign _3116 = _3106 ? _2572 : _3114;
    assign _3097 = _472 == _1584;
    assign _3117 = _3097 ? _3116 : _3100;
    assign _99 = _3117;
    always @(posedge _449) begin
        if (_447)
            _3100 <= _1425;
        else
            _3100 <= _99;
    end
    assign _3515 = _970[1:1];
    assign _3517 = _3515 ? _3100 : _1425;
    assign _3521 = _3477 ? _3520 : _3517;
    assign _3134 = _3121 + _2572;
    assign _3130 = _3121 == _2911;
    assign _3131 = ~ _3130;
    assign _3128 = _970[2:2];
    assign _3132 = _3128 & _3131;
    assign _3135 = _3132 ? _3134 : _3121;
    assign _3125 = _970[2:2];
    assign _3126 = ~ _3125;
    assign _3123 = f_changed[2:2];
    assign _3122 = f_chg_now[2:2];
    assign _3124 = _3122 & _3123;
    assign _3127 = _3124 & _3126;
    assign _3137 = _3127 ? _2572 : _3135;
    assign _3118 = _472 == _1584;
    assign _3138 = _3118 ? _3137 : _3121;
    assign _100 = _3138;
    always @(posedge _449) begin
        if (_447)
            _3121 <= _1425;
        else
            _3121 <= _100;
    end
    assign _3511 = _970[2:2];
    assign _3513 = _3511 ? _3121 : _1425;
    assign _3155 = _3142 + _2572;
    assign _3151 = _3142 == _2911;
    assign _3152 = ~ _3151;
    assign _3149 = _970[3:3];
    assign _3153 = _3149 & _3152;
    assign _3156 = _3153 ? _3155 : _3142;
    assign _3146 = _970[3:3];
    assign _3147 = ~ _3146;
    assign _3144 = f_changed[3:3];
    assign _3143 = f_chg_now[3:3];
    assign _3145 = _3143 & _3144;
    assign _3148 = _3145 & _3147;
    assign _3158 = _3148 ? _2572 : _3156;
    assign _3139 = _472 == _1584;
    assign _3159 = _3139 ? _3158 : _3142;
    assign _101 = _3159;
    always @(posedge _449) begin
        if (_447)
            _3142 <= _1425;
        else
            _3142 <= _101;
    end
    assign _3508 = _970[3:3];
    assign _3510 = _3508 ? _3142 : _1425;
    assign _3514 = _3480 ? _3513 : _3510;
    assign _3522 = _3479 ? _3521 : _3514;
    assign _3176 = _3163 + _2572;
    assign _3172 = _3163 == _2911;
    assign _3173 = ~ _3172;
    assign _3170 = _970[4:4];
    assign _3174 = _3170 & _3173;
    assign _3177 = _3174 ? _3176 : _3163;
    assign _3167 = _970[4:4];
    assign _3168 = ~ _3167;
    assign _3165 = f_changed[4:4];
    assign _3164 = f_chg_now[4:4];
    assign _3166 = _3164 & _3165;
    assign _3169 = _3166 & _3168;
    assign _3179 = _3169 ? _2572 : _3177;
    assign _3160 = _472 == _1584;
    assign _3180 = _3160 ? _3179 : _3163;
    assign _102 = _3180;
    always @(posedge _449) begin
        if (_447)
            _3163 <= _1425;
        else
            _3163 <= _102;
    end
    assign _3503 = _970[4:4];
    assign _3505 = _3503 ? _3163 : _1425;
    assign _3197 = _3184 + _2572;
    assign _3193 = _3184 == _2911;
    assign _3194 = ~ _3193;
    assign _3191 = _970[5:5];
    assign _3195 = _3191 & _3194;
    assign _3198 = _3195 ? _3197 : _3184;
    assign _3188 = _970[5:5];
    assign _3189 = ~ _3188;
    assign _3186 = f_changed[5:5];
    assign _3185 = f_chg_now[5:5];
    assign _3187 = _3185 & _3186;
    assign _3190 = _3187 & _3189;
    assign _3200 = _3190 ? _2572 : _3198;
    assign _3181 = _472 == _1584;
    assign _3201 = _3181 ? _3200 : _3184;
    assign _103 = _3201;
    always @(posedge _449) begin
        if (_447)
            _3184 <= _1425;
        else
            _3184 <= _103;
    end
    assign _3500 = _970[5:5];
    assign _3502 = _3500 ? _3184 : _1425;
    assign _3506 = _3484 ? _3505 : _3502;
    assign _3218 = _3205 + _2572;
    assign _3214 = _3205 == _2911;
    assign _3215 = ~ _3214;
    assign _3212 = _970[6:6];
    assign _3216 = _3212 & _3215;
    assign _3219 = _3216 ? _3218 : _3205;
    assign _3209 = _970[6:6];
    assign _3210 = ~ _3209;
    assign _3207 = f_changed[6:6];
    assign _3206 = f_chg_now[6:6];
    assign _3208 = _3206 & _3207;
    assign _3211 = _3208 & _3210;
    assign _3221 = _3211 ? _2572 : _3219;
    assign _3202 = _472 == _1584;
    assign _3222 = _3202 ? _3221 : _3205;
    assign _104 = _3222;
    always @(posedge _449) begin
        if (_447)
            _3205 <= _1425;
        else
            _3205 <= _104;
    end
    assign _3496 = _970[6:6];
    assign _3498 = _3496 ? _3205 : _1425;
    assign _3239 = _3226 + _2572;
    assign _3235 = _3226 == _2911;
    assign _3236 = ~ _3235;
    assign _3233 = _970[7:7];
    assign _3237 = _3233 & _3236;
    assign _3240 = _3237 ? _3239 : _3226;
    assign _3230 = _970[7:7];
    assign _3231 = ~ _3230;
    assign _3228 = f_changed[7:7];
    assign _3227 = f_chg_now[7:7];
    assign _3229 = _3227 & _3228;
    assign _3232 = _3229 & _3231;
    assign _3242 = _3232 ? _2572 : _3240;
    assign _3223 = _472 == _1584;
    assign _3243 = _3223 ? _3242 : _3226;
    assign _105 = _3243;
    always @(posedge _449) begin
        if (_447)
            _3226 <= _1425;
        else
            _3226 <= _105;
    end
    assign _3493 = _970[7:7];
    assign _3495 = _3493 ? _3226 : _1425;
    assign _3499 = _3487 ? _3498 : _3495;
    assign _3507 = _3486 ? _3506 : _3499;
    assign _3523 = _3483 ? _3522 : _3507;
    assign _3488 = _999[7:7];
    assign _3487 = _999[6:6];
    assign _3489 = _3487 | _3488;
    assign _3485 = _999[5:5];
    assign _3484 = _999[4:4];
    assign _3486 = _3484 | _3485;
    assign _3490 = _3486 | _3489;
    assign _3481 = _999[3:3];
    assign _3480 = _999[2:2];
    assign _3482 = _3480 | _3481;
    assign _3478 = _999[1:1];
    assign _3477 = _999[0:0];
    assign _3479 = _3477 | _3478;
    assign _3483 = _3479 | _3482;
    assign _3491 = _3483 | _3490;
    assign _3524 = _3491 ? _3523 : _1425;
    assign _3261 = _3248 + _2572;
    assign _3257 = _3248 == _2911;
    assign _3258 = ~ _3257;
    assign _3255 = f_changed[0:0];
    assign _3259 = _3255 & _3258;
    assign _3262 = _3259 ? _3261 : _3248;
    assign _3252 = f_changed[0:0];
    assign _3253 = ~ _3252;
    assign _3251 = f_chg_now[0:0];
    assign _3254 = _3251 & _3253;
    assign _3264 = _3254 ? _2572 : _3262;
    assign _3245 = _472 == _1585;
    assign _3250 = _3245 ? _1425 : _3248;
    assign _3244 = _472 == _1584;
    assign _3265 = _3244 ? _3264 : _3250;
    assign _106 = _3265;
    always @(posedge _449) begin
        if (_447)
            _3248 <= _1425;
        else
            _3248 <= _106;
    end
    assign _3466 = f_watch[0:0];
    assign _3465 = f_changed[0:0];
    assign _3467 = _3465 & _3466;
    assign _3469 = _3467 ? _3248 : _1425;
    assign _3283 = _3270 + _2572;
    assign _3279 = _3270 == _2911;
    assign _3280 = ~ _3279;
    assign _3277 = f_changed[1:1];
    assign _3281 = _3277 & _3280;
    assign _3284 = _3281 ? _3283 : _3270;
    assign _3274 = f_changed[1:1];
    assign _3275 = ~ _3274;
    assign _3273 = f_chg_now[1:1];
    assign _3276 = _3273 & _3275;
    assign _3286 = _3276 ? _2572 : _3284;
    assign _3267 = _472 == _1585;
    assign _3272 = _3267 ? _1425 : _3270;
    assign _3266 = _472 == _1584;
    assign _3287 = _3266 ? _3286 : _3272;
    assign _107 = _3287;
    always @(posedge _449) begin
        if (_447)
            _3270 <= _1425;
        else
            _3270 <= _107;
    end
    assign _3461 = f_watch[1:1];
    assign _3460 = f_changed[1:1];
    assign _3462 = _3460 & _3461;
    assign _3464 = _3462 ? _3270 : _1425;
    assign _3470 = _3464 < _3469;
    assign _3471 = _3470 ? _3469 : _3464;
    assign _3305 = _3292 + _2572;
    assign _3301 = _3292 == _2911;
    assign _3302 = ~ _3301;
    assign _3299 = f_changed[2:2];
    assign _3303 = _3299 & _3302;
    assign _3306 = _3303 ? _3305 : _3292;
    assign _3296 = f_changed[2:2];
    assign _3297 = ~ _3296;
    assign _3295 = f_chg_now[2:2];
    assign _3298 = _3295 & _3297;
    assign _3308 = _3298 ? _2572 : _3306;
    assign _3289 = _472 == _1585;
    assign _3294 = _3289 ? _1425 : _3292;
    assign _3288 = _472 == _1584;
    assign _3309 = _3288 ? _3308 : _3294;
    assign _108 = _3309;
    always @(posedge _449) begin
        if (_447)
            _3292 <= _1425;
        else
            _3292 <= _108;
    end
    assign _3454 = f_watch[2:2];
    assign _3453 = f_changed[2:2];
    assign _3455 = _3453 & _3454;
    assign _3457 = _3455 ? _3292 : _1425;
    assign _3327 = _3314 + _2572;
    assign _3323 = _3314 == _2911;
    assign _3324 = ~ _3323;
    assign _3321 = f_changed[3:3];
    assign _3325 = _3321 & _3324;
    assign _3328 = _3325 ? _3327 : _3314;
    assign _3318 = f_changed[3:3];
    assign _3319 = ~ _3318;
    assign _3317 = f_chg_now[3:3];
    assign _3320 = _3317 & _3319;
    assign _3330 = _3320 ? _2572 : _3328;
    assign _3311 = _472 == _1585;
    assign _3316 = _3311 ? _1425 : _3314;
    assign _3310 = _472 == _1584;
    assign _3331 = _3310 ? _3330 : _3316;
    assign _109 = _3331;
    always @(posedge _449) begin
        if (_447)
            _3314 <= _1425;
        else
            _3314 <= _109;
    end
    assign _3449 = f_watch[3:3];
    assign _3448 = f_changed[3:3];
    assign _3450 = _3448 & _3449;
    assign _3452 = _3450 ? _3314 : _1425;
    assign _3458 = _3452 < _3457;
    assign _3459 = _3458 ? _3457 : _3452;
    assign _3472 = _3459 < _3471;
    assign _3473 = _3472 ? _3471 : _3459;
    assign _3349 = _3336 + _2572;
    assign _3345 = _3336 == _2911;
    assign _3346 = ~ _3345;
    assign _3343 = f_changed[4:4];
    assign _3347 = _3343 & _3346;
    assign _3350 = _3347 ? _3349 : _3336;
    assign _3340 = f_changed[4:4];
    assign _3341 = ~ _3340;
    assign _3339 = f_chg_now[4:4];
    assign _3342 = _3339 & _3341;
    assign _3352 = _3342 ? _2572 : _3350;
    assign _3333 = _472 == _1585;
    assign _3338 = _3333 ? _1425 : _3336;
    assign _3332 = _472 == _1584;
    assign _3353 = _3332 ? _3352 : _3338;
    assign _110 = _3353;
    always @(posedge _449) begin
        if (_447)
            _3336 <= _1425;
        else
            _3336 <= _110;
    end
    assign _3440 = f_watch[4:4];
    assign _3439 = f_changed[4:4];
    assign _3441 = _3439 & _3440;
    assign _3443 = _3441 ? _3336 : _1425;
    assign _3371 = _3358 + _2572;
    assign _3367 = _3358 == _2911;
    assign _3368 = ~ _3367;
    assign _3365 = f_changed[5:5];
    assign _3369 = _3365 & _3368;
    assign _3372 = _3369 ? _3371 : _3358;
    assign _3362 = f_changed[5:5];
    assign _3363 = ~ _3362;
    assign _3361 = f_chg_now[5:5];
    assign _3364 = _3361 & _3363;
    assign _3374 = _3364 ? _2572 : _3372;
    assign _3355 = _472 == _1585;
    assign _3360 = _3355 ? _1425 : _3358;
    assign _3354 = _472 == _1584;
    assign _3375 = _3354 ? _3374 : _3360;
    assign _111 = _3375;
    always @(posedge _449) begin
        if (_447)
            _3358 <= _1425;
        else
            _3358 <= _111;
    end
    assign _3435 = f_watch[5:5];
    assign _3434 = f_changed[5:5];
    assign _3436 = _3434 & _3435;
    assign _3438 = _3436 ? _3358 : _1425;
    assign _3444 = _3438 < _3443;
    assign _3445 = _3444 ? _3443 : _3438;
    assign _3393 = _3380 + _2572;
    assign _3389 = _3380 == _2911;
    assign _3390 = ~ _3389;
    assign _3387 = f_changed[6:6];
    assign _3391 = _3387 & _3390;
    assign _3394 = _3391 ? _3393 : _3380;
    assign _3384 = f_changed[6:6];
    assign _3385 = ~ _3384;
    assign _3383 = f_chg_now[6:6];
    assign _3386 = _3383 & _3385;
    assign _3396 = _3386 ? _2572 : _3394;
    assign _3377 = _472 == _1585;
    assign _3382 = _3377 ? _1425 : _3380;
    assign _3376 = _472 == _1584;
    assign _3397 = _3376 ? _3396 : _3382;
    assign _112 = _3397;
    always @(posedge _449) begin
        if (_447)
            _3380 <= _1425;
        else
            _3380 <= _112;
    end
    assign _3428 = f_watch[6:6];
    assign _3427 = f_changed[6:6];
    assign _3429 = _3427 & _3428;
    assign _3431 = _3429 ? _3380 : _1425;
    assign _3415 = _3402 + _2572;
    assign _3411 = _3402 == _2911;
    assign _3412 = ~ _3411;
    assign _3409 = f_changed[7:7];
    assign _3413 = _3409 & _3412;
    assign _3416 = _3413 ? _3415 : _3402;
    assign _3406 = f_changed[7:7];
    assign _3407 = ~ _3406;
    assign _3405 = f_chg_now[7:7];
    assign _3408 = _3405 & _3407;
    assign _3418 = _3408 ? _2572 : _3416;
    assign _3399 = _472 == _1585;
    assign _3404 = _3399 ? _1425 : _3402;
    assign _3398 = _472 == _1584;
    assign _3419 = _3398 ? _3418 : _3404;
    assign _113 = _3419;
    always @(posedge _449) begin
        if (_447)
            _3402 <= _1425;
        else
            _3402 <= _113;
    end
    assign _3423 = f_watch[7:7];
    assign _3422 = f_changed[7:7];
    assign _3424 = _3422 & _3423;
    assign _3426 = _3424 ? _3402 : _1425;
    assign _3432 = _3426 < _3431;
    assign _3433 = _3432 ? _3431 : _3426;
    assign _3446 = _3433 < _3445;
    assign _3447 = _3446 ? _3445 : _3433;
    assign _3474 = _3447 < _3473;
    assign _3475 = _3474 ? _3473 : _3447;
    assign _3476 = f_unexp_now ? _3475 : _1425;
    assign _3525 = f_amb_now ? _3524 : _3476;
    assign _3420 = ts_reg[2:0];
    assign _3526 = _3420 < _3525;
    assign _3529 = _3526 ? ts_hi_m1 : _3527;
    assign _3531 = { _3529,
                     _3530 };
    assign _3535 = { _3531,
                     _1568,
                     _3534,
                     f_pins_s };
    always @(posedge _449) begin
        if (_447)
            _3538 <= _3600;
        else
            _3538 <= _3535;
    end
    assign _114 = _3538;
    always @(posedge _449) begin
        if (_447)
            _3562 <= _3600;
        else
            if (_3561)
                _3562 <= _114;
    end
    assign _3555 = _3553 + _2572;
    assign _3545 = _115 + _2372;
    assign _3543 = _115 - _2372;
    assign _3546 = _3056 ? _3545 : _3543;
    assign _2785 = _115 == _2337;
    assign _3055 = ~ _2785;
    assign _3056 = _307 & _3055;
    assign _3541 = _3056 ^ _3540;
    assign _3547 = _3541 ? _3546 : _115;
    always @(posedge _449) begin
        if (_447)
            _3550 <= _2377;
        else
            _3550 <= _3547;
    end
    assign _115 = _3550;
    assign _3046 = _115 == _2377;
    assign _3539 = ~ _3046;
    assign _117 = host_vlog_pop;
    assign _3540 = _117 & _3539;
    assign _3556 = _3540 ? _3555 : _3553;
    assign _118 = _3556;
    always @(posedge _449) begin
        if (_447)
            _3553 <= _1425;
        else
            _3553 <= _118;
    end
    always @* begin
        case (_3553)
        0:
            _3605 = _3562;
        1:
            _3605 = _3568;
        2:
            _3605 = _3574;
        3:
            _3605 = _3580;
        4:
            _3605 = _3586;
        5:
            _3605 = _3592;
        6:
            _3605 = _3598;
        default:
            _3605 = _3604;
        endcase
    end
    assign _3817 = 5'b11111;
    assign _3818 = _121 == _3817;
    assign _3819 = _3611 & _3818;
    always @(posedge _449) begin
        if (_447)
            _3820 <= _1593;
        else
            if (_3819)
                _3820 <= _310;
    end
    assign _3811 = 5'b11110;
    assign _3812 = _121 == _3811;
    assign _3813 = _3611 & _3812;
    always @(posedge _449) begin
        if (_447)
            _3814 <= _1593;
        else
            if (_3813)
                _3814 <= _310;
    end
    assign _3805 = 5'b11101;
    assign _3806 = _121 == _3805;
    assign _3807 = _3611 & _3806;
    always @(posedge _449) begin
        if (_447)
            _3808 <= _1593;
        else
            if (_3807)
                _3808 <= _310;
    end
    assign _3799 = 5'b11100;
    assign _3800 = _121 == _3799;
    assign _3801 = _3611 & _3800;
    always @(posedge _449) begin
        if (_447)
            _3802 <= _1593;
        else
            if (_3801)
                _3802 <= _310;
    end
    assign _3793 = 5'b11011;
    assign _3794 = _121 == _3793;
    assign _3795 = _3611 & _3794;
    always @(posedge _449) begin
        if (_447)
            _3796 <= _1593;
        else
            if (_3795)
                _3796 <= _310;
    end
    assign _3787 = 5'b11010;
    assign _3788 = _121 == _3787;
    assign _3789 = _3611 & _3788;
    always @(posedge _449) begin
        if (_447)
            _3790 <= _1593;
        else
            if (_3789)
                _3790 <= _310;
    end
    assign _3781 = 5'b11001;
    assign _3782 = _121 == _3781;
    assign _3783 = _3611 & _3782;
    always @(posedge _449) begin
        if (_447)
            _3784 <= _1593;
        else
            if (_3783)
                _3784 <= _310;
    end
    assign _3775 = 5'b11000;
    assign _3776 = _121 == _3775;
    assign _3777 = _3611 & _3776;
    always @(posedge _449) begin
        if (_447)
            _3778 <= _1593;
        else
            if (_3777)
                _3778 <= _310;
    end
    assign _3769 = 5'b10111;
    assign _3770 = _121 == _3769;
    assign _3771 = _3611 & _3770;
    always @(posedge _449) begin
        if (_447)
            _3772 <= _1593;
        else
            if (_3771)
                _3772 <= _310;
    end
    assign _3763 = 5'b10110;
    assign _3764 = _121 == _3763;
    assign _3765 = _3611 & _3764;
    always @(posedge _449) begin
        if (_447)
            _3766 <= _1593;
        else
            if (_3765)
                _3766 <= _310;
    end
    assign _3757 = 5'b10101;
    assign _3758 = _121 == _3757;
    assign _3759 = _3611 & _3758;
    always @(posedge _449) begin
        if (_447)
            _3760 <= _1593;
        else
            if (_3759)
                _3760 <= _310;
    end
    assign _3751 = 5'b10100;
    assign _3752 = _121 == _3751;
    assign _3753 = _3611 & _3752;
    always @(posedge _449) begin
        if (_447)
            _3754 <= _1593;
        else
            if (_3753)
                _3754 <= _310;
    end
    assign _3745 = 5'b10011;
    assign _3746 = _121 == _3745;
    assign _3747 = _3611 & _3746;
    always @(posedge _449) begin
        if (_447)
            _3748 <= _1593;
        else
            if (_3747)
                _3748 <= _310;
    end
    assign _3739 = 5'b10010;
    assign _3740 = _121 == _3739;
    assign _3741 = _3611 & _3740;
    always @(posedge _449) begin
        if (_447)
            _3742 <= _1593;
        else
            if (_3741)
                _3742 <= _310;
    end
    assign _3733 = 5'b10001;
    assign _3734 = _121 == _3733;
    assign _3735 = _3611 & _3734;
    always @(posedge _449) begin
        if (_447)
            _3736 <= _1593;
        else
            if (_3735)
                _3736 <= _310;
    end
    assign _3727 = 5'b10000;
    assign _3728 = _121 == _3727;
    assign _3729 = _3611 & _3728;
    always @(posedge _449) begin
        if (_447)
            _3730 <= _1593;
        else
            if (_3729)
                _3730 <= _310;
    end
    assign _3721 = 5'b01111;
    assign _3722 = _121 == _3721;
    assign _3723 = _3611 & _3722;
    always @(posedge _449) begin
        if (_447)
            _3724 <= _1593;
        else
            if (_3723)
                _3724 <= _310;
    end
    assign _3715 = 5'b01110;
    assign _3716 = _121 == _3715;
    assign _3717 = _3611 & _3716;
    always @(posedge _449) begin
        if (_447)
            _3718 <= _1593;
        else
            if (_3717)
                _3718 <= _310;
    end
    assign _3709 = 5'b01101;
    assign _3710 = _121 == _3709;
    assign _3711 = _3611 & _3710;
    always @(posedge _449) begin
        if (_447)
            _3712 <= _1593;
        else
            if (_3711)
                _3712 <= _310;
    end
    assign _3703 = 5'b01100;
    assign _3704 = _121 == _3703;
    assign _3705 = _3611 & _3704;
    always @(posedge _449) begin
        if (_447)
            _3706 <= _1593;
        else
            if (_3705)
                _3706 <= _310;
    end
    assign _3697 = 5'b01011;
    assign _3698 = _121 == _3697;
    assign _3699 = _3611 & _3698;
    always @(posedge _449) begin
        if (_447)
            _3700 <= _1593;
        else
            if (_3699)
                _3700 <= _310;
    end
    assign _3691 = 5'b01010;
    assign _3692 = _121 == _3691;
    assign _3693 = _3611 & _3692;
    always @(posedge _449) begin
        if (_447)
            _3694 <= _1593;
        else
            if (_3693)
                _3694 <= _310;
    end
    assign _3685 = 5'b01001;
    assign _3686 = _121 == _3685;
    assign _3687 = _3611 & _3686;
    always @(posedge _449) begin
        if (_447)
            _3688 <= _1593;
        else
            if (_3687)
                _3688 <= _310;
    end
    assign _3679 = 5'b01000;
    assign _3680 = _121 == _3679;
    assign _3681 = _3611 & _3680;
    always @(posedge _449) begin
        if (_447)
            _3682 <= _1593;
        else
            if (_3681)
                _3682 <= _310;
    end
    assign _3673 = 5'b00111;
    assign _3674 = _121 == _3673;
    assign _3675 = _3611 & _3674;
    always @(posedge _449) begin
        if (_447)
            _3676 <= _1593;
        else
            if (_3675)
                _3676 <= _310;
    end
    assign _3667 = 5'b00110;
    assign _3668 = _121 == _3667;
    assign _3669 = _3611 & _3668;
    always @(posedge _449) begin
        if (_447)
            _3670 <= _1593;
        else
            if (_3669)
                _3670 <= _310;
    end
    assign _3661 = 5'b00101;
    assign _3662 = _121 == _3661;
    assign _3663 = _3611 & _3662;
    always @(posedge _449) begin
        if (_447)
            _3664 <= _1593;
        else
            if (_3663)
                _3664 <= _310;
    end
    assign _3655 = 5'b00100;
    assign _3656 = _121 == _3655;
    assign _3657 = _3611 & _3656;
    always @(posedge _449) begin
        if (_447)
            _3658 <= _1593;
        else
            if (_3657)
                _3658 <= _310;
    end
    assign _3649 = 5'b00011;
    assign _3650 = _121 == _3649;
    assign _3651 = _3611 & _3650;
    always @(posedge _449) begin
        if (_447)
            _3652 <= _1593;
        else
            if (_3651)
                _3652 <= _310;
    end
    assign _3643 = 5'b00010;
    assign _3644 = _121 == _3643;
    assign _3645 = _3611 & _3644;
    always @(posedge _449) begin
        if (_447)
            _3646 <= _1593;
        else
            if (_3645)
                _3646 <= _310;
    end
    assign _3638 = _121 == _3035;
    assign _3639 = _3611 & _3638;
    always @(posedge _449) begin
        if (_447)
            _3640 <= _1593;
        else
            if (_3639)
                _3640 <= _310;
    end
    assign _3618 = f_rx_rc[4:0];
    assign _3619 = _3617 + _3618;
    assign _3613 = _121 + _3035;
    assign _3614 = _3611 ? _3613 : _121;
    assign _3620 = _308 ? _3619 : _3614;
    always @(posedge _449) begin
        if (_447)
            _3623 <= _3033;
        else
            _3623 <= _3620;
    end
    assign _121 = _3623;
    assign _3632 = _121 == _3033;
    assign _3633 = _3611 & _3632;
    always @(posedge _449) begin
        if (_447)
            _3634 <= _1593;
        else
            if (_3633)
                _3634 <= _310;
    end
    assign _3627 = _3617 + _3035;
    assign _3628 = _3625 ? _3627 : _3617;
    assign _122 = _3628;
    always @(posedge _449) begin
        if (_447)
            _3617 <= _3033;
        else
            _3617 <= _122;
    end
    always @* begin
        case (_3617)
        0:
            _3821 = _3634;
        1:
            _3821 = _3640;
        2:
            _3821 = _3646;
        3:
            _3821 = _3652;
        4:
            _3821 = _3658;
        5:
            _3821 = _3664;
        6:
            _3821 = _3670;
        7:
            _3821 = _3676;
        8:
            _3821 = _3682;
        9:
            _3821 = _3688;
        10:
            _3821 = _3694;
        11:
            _3821 = _3700;
        12:
            _3821 = _3706;
        13:
            _3821 = _3712;
        14:
            _3821 = _3718;
        15:
            _3821 = _3724;
        16:
            _3821 = _3730;
        17:
            _3821 = _3736;
        18:
            _3821 = _3742;
        19:
            _3821 = _3748;
        20:
            _3821 = _3754;
        21:
            _3821 = _3760;
        22:
            _3821 = _3766;
        23:
            _3821 = _3772;
        24:
            _3821 = _3778;
        25:
            _3821 = _3784;
        26:
            _3821 = _3790;
        27:
            _3821 = _3796;
        28:
            _3821 = _3802;
        29:
            _3821 = _3808;
        30:
            _3821 = _3814;
        default:
            _3821 = _3820;
        endcase
    end
    assign _3822 = 32'b00000000000000000000000000000001;
    assign _3823 = ts_reg + _3822;
    assign _126 = _3823;
    always @(posedge _449) begin
        if (_447)
            ts_reg <= _3053;
        else
            ts_reg <= _126;
    end
    assign _3825 = 2'b00;
    assign _3532 = { _3010,
                     f_unexp_now };
    assign _3534 = f_amb_now ? _3825 : _3532;
    always @(posedge _449) begin
        if (_447)
            _3826 <= _3825;
        else
            _3826 <= _3534;
    end
    always @(posedge _449) begin
        if (_447)
            _3829 <= _1417;
        else
            _3829 <= f_viol_now;
    end
    always @(posedge _449) begin
        if (_447)
            _3832 <= _3825;
        else
            _3832 <= f_winner;
    end
    always @(posedge _449) begin
        if (_447)
            _3835 <= _1417;
        else
            _3835 <= _1560;
    end
    assign _3836 = _586[60:60];
    assign _3837 = f_in_eval & _3836;
    assign _3838 = ~ _1618;
    assign _3989 = _139 & _3988;
    assign _3990 = ~ _3989;
    assign _3863 = f_shadow0[23:16];
    assign _3862 = _586[23:16];
    assign _3864 = _1951 ? _3863 : _3862;
    assign _3860 = _993[86:79];
    assign _3859 = _987[86:79];
    assign _3858 = _981[86:79];
    assign _3857 = _488[86:79];
    always @* begin
        case (f_winner)
        0:
            _3861 = _3857;
        1:
            _3861 = _3858;
        2:
            _3861 = _3859;
        default:
            _3861 = _3860;
        endcase
    end
    assign _3865 = f_entry_now ? _3864 : _3861;
    assign _3866 = _3865 & f_a_mask;
    assign _3855 = ~ f_a_mask;
    assign _3856 = f_poe & _3855;
    assign _3867 = _3856 | _3866;
    assign _3907 = _3867 | _3906;
    assign _3908 = _3842 ? _3907 : f_poe;
    assign _3910 = _457 ? _1593 : _3908;
    assign _3912 = _2946 ? _1593 : _3910;
    assign _136 = _3912;
    always @(posedge _449) begin
        if (_447)
            f_poe <= _1593;
        else
            f_poe <= _136;
    end
    assign _3991 = f_poe & _3990;
    assign _139 = host_open_drain;
    assign _6393 = ~ _139;
    assign _3986 = f_lane1_out & _3980;
    assign _3985 = ~ f_lane1_out;
    assign _3983 = ~ f_lane0_out;
    assign _3984 = _3983 & _3980;
    assign _3982 = f_lane0_out & _3980;
    assign _3981 = ~ f_lane0_out;
    assign _3980 = f_pout[0:0];
    assign _3979 = _467[2:0];
    always @* begin
        case (_3979)
        0:
            _3987 = _3980;
        1:
            _3987 = f_lane0_out;
        2:
            _3987 = _3981;
        3:
            _3987 = _3982;
        4:
            _3987 = _3984;
        5:
            _3987 = f_lane1_out;
        6:
            _3987 = _3985;
        default:
            _3987 = _3986;
        endcase
    end
    assign _3977 = f_lane1_out & _3971;
    assign _3976 = ~ f_lane1_out;
    assign _3974 = ~ f_lane0_out;
    assign _3975 = _3974 & _3971;
    assign _3973 = f_lane0_out & _3971;
    assign _3972 = ~ f_lane0_out;
    assign _3971 = f_pout[1:1];
    assign _3970 = _467[5:3];
    always @* begin
        case (_3970)
        0:
            _3978 = _3971;
        1:
            _3978 = f_lane0_out;
        2:
            _3978 = _3972;
        3:
            _3978 = _3973;
        4:
            _3978 = _3975;
        5:
            _3978 = f_lane1_out;
        6:
            _3978 = _3976;
        default:
            _3978 = _3977;
        endcase
    end
    assign _3968 = f_lane1_out & _3962;
    assign _3967 = ~ f_lane1_out;
    assign _3965 = ~ f_lane0_out;
    assign _3966 = _3965 & _3962;
    assign _3964 = f_lane0_out & _3962;
    assign _3963 = ~ f_lane0_out;
    assign _3962 = f_pout[2:2];
    assign _3961 = _467[8:6];
    always @* begin
        case (_3961)
        0:
            _3969 = _3962;
        1:
            _3969 = f_lane0_out;
        2:
            _3969 = _3963;
        3:
            _3969 = _3964;
        4:
            _3969 = _3966;
        5:
            _3969 = f_lane1_out;
        6:
            _3969 = _3967;
        default:
            _3969 = _3968;
        endcase
    end
    assign _3959 = f_lane1_out & _3953;
    assign _3958 = ~ f_lane1_out;
    assign _3956 = ~ f_lane0_out;
    assign _3957 = _3956 & _3953;
    assign _3955 = f_lane0_out & _3953;
    assign _3954 = ~ f_lane0_out;
    assign _3953 = f_pout[3:3];
    assign _3952 = _467[11:9];
    always @* begin
        case (_3952)
        0:
            _3960 = _3953;
        1:
            _3960 = f_lane0_out;
        2:
            _3960 = _3954;
        3:
            _3960 = _3955;
        4:
            _3960 = _3957;
        5:
            _3960 = f_lane1_out;
        6:
            _3960 = _3958;
        default:
            _3960 = _3959;
        endcase
    end
    assign _3950 = f_lane1_out & _3944;
    assign _3949 = ~ f_lane1_out;
    assign _3947 = ~ f_lane0_out;
    assign _3948 = _3947 & _3944;
    assign _3946 = f_lane0_out & _3944;
    assign _3945 = ~ f_lane0_out;
    assign _3944 = f_pout[4:4];
    assign _3943 = _467[14:12];
    always @* begin
        case (_3943)
        0:
            _3951 = _3944;
        1:
            _3951 = f_lane0_out;
        2:
            _3951 = _3945;
        3:
            _3951 = _3946;
        4:
            _3951 = _3948;
        5:
            _3951 = f_lane1_out;
        6:
            _3951 = _3949;
        default:
            _3951 = _3950;
        endcase
    end
    assign _3941 = f_lane1_out & _3935;
    assign _3940 = ~ f_lane1_out;
    assign _3938 = ~ f_lane0_out;
    assign _3939 = _3938 & _3935;
    assign _3937 = f_lane0_out & _3935;
    assign _3936 = ~ f_lane0_out;
    assign _3935 = f_pout[5:5];
    assign _3934 = _467[17:15];
    always @* begin
        case (_3934)
        0:
            _3942 = _3935;
        1:
            _3942 = f_lane0_out;
        2:
            _3942 = _3936;
        3:
            _3942 = _3937;
        4:
            _3942 = _3939;
        5:
            _3942 = f_lane1_out;
        6:
            _3942 = _3940;
        default:
            _3942 = _3941;
        endcase
    end
    assign _3932 = f_lane1_out & _3926;
    assign _3931 = ~ f_lane1_out;
    assign _3929 = ~ f_lane0_out;
    assign _3930 = _3929 & _3926;
    assign _3928 = f_lane0_out & _3926;
    assign _3927 = ~ f_lane0_out;
    assign _3926 = f_pout[6:6];
    assign _3925 = _467[20:18];
    always @* begin
        case (_3925)
        0:
            _3933 = _3926;
        1:
            _3933 = f_lane0_out;
        2:
            _3933 = _3927;
        3:
            _3933 = _3928;
        4:
            _3933 = _3930;
        5:
            _3933 = f_lane1_out;
        6:
            _3933 = _3931;
        default:
            _3933 = _3932;
        endcase
    end
    assign _3923 = f_lane1_out & _3917;
    assign _3922 = ~ f_lane1_out;
    assign _3920 = ~ f_lane0_out;
    assign _3921 = _3920 & _3917;
    assign _3919 = f_lane0_out & _3917;
    assign _3918 = ~ f_lane0_out;
    assign _6384 = _6383[3:0];
    assign _6386 = { _6384,
                     _2377 };
    assign _6380 = _6379[5:0];
    assign _6382 = { _6380,
                     _3825 };
    assign _6376 = f_tx_sr[6:0];
    assign _6378 = { _6376,
                     _1417 };
    assign _6375 = f_w_tx_pin[0:0];
    assign _6379 = _6375 ? _6378 : f_tx_sr;
    assign _6374 = f_w_tx_pin[1:1];
    assign _6383 = _6374 ? _6382 : _6379;
    assign _6373 = f_w_tx_pin[2:2];
    assign _6387 = _6373 ? _6386 : _6383;
    assign _6388 = _6387 & _3906;
    assign _3902 = _3901[3:0];
    assign _3904 = { _3902,
                     _2377 };
    assign _3898 = _3897[5:0];
    assign _3900 = { _3898,
                     _3825 };
    assign _3894 = _3893[6:0];
    assign _3896 = { _3894,
                     _1417 };
    assign _3891 = 8'b00001111;
    assign _3890 = 8'b00000011;
    always @* begin
        case (_3888)
        0:
            _3893 = _2670;
        1:
            _3893 = _3890;
        2:
            _3893 = _3891;
        default:
            _3893 = _1591;
        endcase
    end
    assign _3883 = f_w_tx_pin[0:0];
    assign _3897 = _3883 ? _3896 : _3893;
    assign _3882 = f_w_tx_pin[1:1];
    assign _3901 = _3882 ? _3900 : _3897;
    assign _3881 = f_w_tx_pin[2:2];
    assign _3905 = _3881 ? _3904 : _3901;
    assign _3868 = ~ f_entry_now;
    assign f_a_tx_en = _3868 & _3873;
    assign _3906 = f_a_tx_en ? _3905 : _1593;
    assign _6371 = ~ _3906;
    assign _6366 = f_shadow0[15:8];
    assign _6365 = _586[15:8];
    assign _6367 = _1951 ? _6366 : _6365;
    assign _6363 = _993[78:71];
    assign _6362 = _987[78:71];
    assign _6361 = _981[78:71];
    assign _6360 = _488[78:71];
    always @* begin
        case (f_winner)
        0:
            _6364 = _6360;
        1:
            _6364 = _6361;
        2:
            _6364 = _6362;
        default:
            _6364 = _6363;
        endcase
    end
    assign _6368 = f_entry_now ? _6367 : _6364;
    assign _6369 = _6368 & f_a_mask;
    assign _3852 = f_shadow0[7:0];
    assign _3851 = _586[7:0];
    assign _3853 = _1951 ? _3852 : _3851;
    assign _3849 = _993[70:63];
    assign _3848 = _987[70:63];
    assign _3847 = _981[70:63];
    assign _3846 = _488[70:63];
    always @* begin
        case (f_winner)
        0:
            _3850 = _3846;
        1:
            _3850 = _3847;
        2:
            _3850 = _3848;
        default:
            _3850 = _3849;
        endcase
    end
    assign f_a_mask = f_entry_now ? _3853 : _3850;
    assign _6358 = ~ f_a_mask;
    assign _6359 = f_pout & _6358;
    assign _6370 = _6359 | _6369;
    assign _6372 = _6370 & _6371;
    assign _6389 = _6372 | _6388;
    assign _3840 = _922 == _3825;
    assign f_drive = _3840 | _924;
    assign _3842 = f_act_en & f_drive;
    assign _6390 = _3842 ? _6389 : f_pout;
    assign _2894 = { gnd,
                     _442 };
    assign _2895 = _2894 < _1641;
    assign _2892 = { gnd,
                     _149 };
    assign _2893 = _2892 < _1641;
    assign _2896 = _2893 & _2895;
    assign _141 = host_crc_expect;
    assign _6351 = 32'b11111111111111111111111111111111;
    assign _4103 = 32'b11101101101110001000001100100000;
    assign _4101 = _4095[31:1];
    assign _4102 = { _1417,
                     _4101 };
    assign _4104 = _4102 ^ _4103;
    assign _4098 = _4095[31:1];
    assign _4099 = { _1417,
                     _4098 };
    assign _4091 = _4085[31:1];
    assign _4092 = { _1417,
                     _4091 };
    assign _4094 = _4092 ^ _4103;
    assign _4088 = _4085[31:1];
    assign _4089 = { _1417,
                     _4088 };
    assign _4081 = _4075[31:1];
    assign _4082 = { _1417,
                     _4081 };
    assign _4084 = _4082 ^ _4103;
    assign _4078 = _4075[31:1];
    assign _4079 = { _1417,
                     _4078 };
    assign _4071 = _4065[31:1];
    assign _4072 = { _1417,
                     _4071 };
    assign _4074 = _4072 ^ _4103;
    assign _4068 = _4065[31:1];
    assign _4069 = { _1417,
                     _4068 };
    assign _4061 = _4055[31:1];
    assign _4062 = { _1417,
                     _4061 };
    assign _4064 = _4062 ^ _4103;
    assign _4058 = _4055[31:1];
    assign _4059 = { _1417,
                     _4058 };
    assign _4051 = _4045[31:1];
    assign _4052 = { _1417,
                     _4051 };
    assign _4054 = _4052 ^ _4103;
    assign _4048 = _4045[31:1];
    assign _4049 = { _1417,
                     _4048 };
    assign _4041 = _4035[31:1];
    assign _4042 = { _1417,
                     _4041 };
    assign _4044 = _4042 ^ _4103;
    assign _4038 = _4035[31:1];
    assign _4039 = { _1417,
                     _4038 };
    assign _4031 = _4025[31:1];
    assign _4032 = { _1417,
                     _4031 };
    assign _4034 = _4032 ^ _4103;
    assign _4028 = _4025[31:1];
    assign _4029 = { _1417,
                     _4028 };
    assign _4022 = _260[127:120];
    assign _4021 = _260[119:112];
    assign _4020 = _260[111:104];
    assign _4019 = _260[103:96];
    assign _4018 = _260[95:88];
    assign _4017 = _260[87:80];
    assign _4016 = _260[79:72];
    assign _4015 = _260[71:64];
    assign _4014 = _260[63:56];
    assign _4013 = _260[55:48];
    assign _4012 = _260[47:40];
    assign _4011 = _260[39:32];
    assign _4010 = _260[31:24];
    assign _4009 = _260[23:16];
    assign _4008 = _260[15:8];
    assign _4007 = _260[7:0];
    assign _4004 = f_sw_cnt[3:0];
    assign _4006 = _4004 - _2372;
    always @* begin
        case (_4006)
        0:
            _4023 = _4007;
        1:
            _4023 = _4008;
        2:
            _4023 = _4009;
        3:
            _4023 = _4010;
        4:
            _4023 = _4011;
        5:
            _4023 = _4012;
        6:
            _4023 = _4013;
        7:
            _4023 = _4014;
        8:
            _4023 = _4015;
        9:
            _4023 = _4016;
        10:
            _4023 = _4017;
        11:
            _4023 = _4018;
        12:
            _4023 = _4019;
        13:
            _4023 = _4020;
        14:
            _4023 = _4021;
        default:
            _4023 = _4022;
        endcase
    end
    assign _4003 = 24'b000000000000000000000000;
    assign _4024 = { _4003,
                     _4023 };
    assign _4001 = f_sw_cnt == _1432;
    assign _4002 = ~ _4001;
    assign _4106 = _4002 ? _4105 : _3999;
    assign _3999 = _3994 ? _6351 : _3997;
    assign _4107 = f_sweeping ? _4106 : _3999;
    assign _142 = _4107;
    always @(posedge _449) begin
        if (_447)
            _3997 <= _6351;
        else
            _3997 <= _142;
    end
    assign _4025 = _3997 ^ _4024;
    assign _4026 = _4025[0:0];
    assign _4035 = _4026 ? _4034 : _4029;
    assign _4036 = _4035[0:0];
    assign _4045 = _4036 ? _4044 : _4039;
    assign _4046 = _4045[0:0];
    assign _4055 = _4046 ? _4054 : _4049;
    assign _4056 = _4055[0:0];
    assign _4065 = _4056 ? _4064 : _4059;
    assign _4066 = _4065[0:0];
    assign _4075 = _4066 ? _4074 : _4069;
    assign _4076 = _4075[0:0];
    assign _4085 = _4076 ? _4084 : _4079;
    assign _4086 = _4085[0:0];
    assign _4095 = _4086 ? _4094 : _4089;
    assign _4096 = _4095[0:0];
    assign _4105 = _4096 ? _4104 : _4099;
    assign _6352 = _4105 ^ _6351;
    assign f_sw_match = _6352 == _141;
    assign _6354 = f_sw_last ? f_sw_match : _6350;
    assign _6356 = _6338 ? _1417 : _6354;
    assign _6345 = f_store_we | _145;
    assign _6346 = _6345 | f_spec_we;
    assign _6348 = _6346 ? _1417 : f_image_valid;
    assign _6350 = _3994 ? _1417 : _6348;
    assign _4110 = 13'b0000000000001;
    assign _4111 = f_sw_cnt + _4110;
    assign _4109 = _3994 ? _1432 : f_sw_cnt;
    assign _4112 = f_sweeping ? _4111 : _4109;
    assign _143 = _4112;
    always @(posedge _449) begin
        if (_447)
            f_sw_cnt <= _1432;
        else
            f_sw_cnt <= _143;
    end
    assign f_sw_last = f_sw_cnt == _1643;
    assign _6341 = f_sw_last ? _1417 : _6334;
    assign _145 = host_crc_expect_we;
    assign _6335 = _464 | _430;
    assign _6336 = _6335 | _145;
    assign _6337 = _6336 | f_spec_we;
    assign _6338 = f_sweeping & _6337;
    assign _6343 = _6338 ? _1417 : _6341;
    assign _3993 = ~ f_sweeping;
    assign _6327 = f_entry_now ? _1585 : _472;
    assign _6323 = _6258 ? _1584 : _472;
    assign _3022 = 2'b11;
    assign _6314 = f_policy == _3022;
    assign _6316 = _6314 ? _3825 : _472;
    assign _6313 = f_policy == _1585;
    assign _6318 = _6313 ? _1584 : _6316;
    assign _6312 = f_policy == _3825;
    assign _6320 = _6312 ? _3825 : _6318;
    assign _6321 = f_viol_now ? _6320 : _472;
    assign _1555 = f_chgmask3 & f_multi_eff;
    assign _1557 = _1555 == _1593;
    assign _1548 = _1503 == _1414;
    assign _1543 = 16'b0000000000000000;
    assign _1544 = _1503 == _1543;
    assign _1545 = _1544 & _1525;
    assign _1542 = _1465 == _1499;
    assign _1546 = _1542 | _1545;
    assign _1549 = _1464 ? _1548 : _1546;
    assign _1539 = _951[3:0];
    assign _1541 = _1539 == _2377;
    assign _1550 = _1541 | _1549;
    assign _1537 = _1503 == _1414;
    assign _1533 = _1503 == _1543;
    assign _1534 = _1533 & _1525;
    assign _1531 = _1465 == _1499;
    assign _1535 = _1531 | _1534;
    assign _1538 = _1464 ? _1537 : _1535;
    assign _1529 = _1483 == _1414;
    assign _1524 = { _1432,
                     f_adjage3 };
    assign _1525 = _1462 < _1524;
    assign _1522 = _1483 == _1543;
    assign _1526 = _1522 & _1525;
    assign _1520 = _1465 == _1480;
    assign _1527 = _1520 | _1526;
    assign _1530 = _1464 ? _1529 : _1527;
    assign _1519 = _993[104:103];
    always @* begin
        case (_1519)
        0:
            _1551 = vdd;
        1:
            _1551 = _1530;
        2:
            _1551 = _1538;
        default:
            _1551 = _1550;
        endcase
    end
    assign _1518 = ~ _924;
    assign _1552 = _1518 | _1551;
    assign _1503 = _993[57:42];
    assign _1505 = _1503 == _1414;
    assign _1498 = 17'b00000000000000000;
    assign _1493 = _1361[73:58];
    assign _1491 = _260[73:58];
    assign _1490 = _477[73:58];
    assign _1488 = f_beat_r == _2542;
    assign _1489 = f_in_fetch & _1488;
    assign _1492 = _1489 ? _1491 : _1490;
    assign _1494 = _547 ? _1493 : _1492;
    assign _1495 = { gnd,
                     _1494 };
    assign _1496 = _1495 + _1476;
    always @(posedge _449) begin
        if (_447)
            _1499 <= _1498;
        else
            _1499 <= _1496;
    end
    assign _1500 = _1499 < _1465;
    assign _1501 = ~ _1500;
    assign _1483 = _993[41:26];
    assign _1485 = _1483 == _1543;
    assign _1475 = 14'b00000000000000;
    assign _1476 = { _1475,
                     _1401 };
    assign _1472 = _1361[57:42];
    assign _1470 = _260[57:42];
    assign _1469 = _477[57:42];
    assign _1467 = f_beat_r == _2542;
    assign _1468 = f_in_fetch & _1467;
    assign _1471 = _1468 ? _1470 : _1469;
    assign _1473 = _547 ? _1472 : _1471;
    assign _1474 = { gnd,
                     _1473 };
    assign _1477 = _1474 + _1476;
    always @(posedge _449) begin
        if (_447)
            _1480 <= _1498;
        else
            _1480 <= _1477;
    end
    assign _1465 = { gnd,
                     _1462 };
    assign _1481 = _1465 < _1480;
    assign _1482 = ~ _1481;
    assign _1486 = _1482 | _1485;
    assign _1502 = _1486 & _1501;
    assign _1407 = _993[25:24];
    always @* begin
        case (_1407)
        0:
            _1462 = f_clk0;
        1:
            _1462 = _531;
        2:
            _1462 = _534;
        default:
            _1462 = _534;
        endcase
    end
    assign _1464 = _1462 == _1414;
    assign _1506 = _1464 ? _1505 : _1502;
    assign _1456 = f_changed_all & f_chgmask3;
    assign _1458 = _1456 == _1593;
    assign _1459 = ~ _1458;
    assign _1455 = f_chgmask3 == _1593;
    assign _1460 = _1455 | _1459;
    assign _1449 = _993[7:0];
    assign _1447 = _993[15:8];
    assign _1448 = f_pins_s ^ _1447;
    assign _1450 = _1448 & _1449;
    assign _1452 = _1450 == _1593;
    assign _1453 = f_valid3 & _1452;
    assign _1461 = _1453 & _1460;
    assign _1507 = _1461 & _1506;
    assign _1517 = _1507 & _1516;
    assign _1553 = _1517 & _1552;
    assign _1554 = f_in_eval & _1553;
    assign _1558 = _1554 & _1557;
    assign f_fire3 = _1558 & _1008;
    assign _973 = f_chgmask0 & f_multi_eff;
    assign _975 = _973 == _1593;
    assign _961 = _832 == _1414;
    assign _957 = _832 == _1543;
    assign _958 = _957 & _935;
    assign _955 = _539 == _828;
    assign _959 = _955 | _958;
    assign _962 = _537 ? _961 : _959;
    assign _952 = _951[3:0];
    assign _954 = _952 == _2377;
    assign _963 = _954 | _962;
    assign _947 = _832 == _1414;
    assign _943 = _832 == _1543;
    assign _944 = _943 & _935;
    assign _941 = _539 == _828;
    assign _945 = _941 | _944;
    assign _948 = _537 ? _947 : _945;
    assign _939 = _812 == _1414;
    assign _934 = { _1432,
                    f_adjage0 };
    assign _935 = _535 < _934;
    assign _929 = _812 == _1543;
    assign _936 = _929 & _935;
    assign _927 = _539 == _809;
    assign _937 = _927 | _936;
    assign _940 = _537 ? _939 : _937;
    assign _926 = _488[104:103];
    always @* begin
        case (_926)
        0:
            _964 = vdd;
        1:
            _964 = _940;
        2:
            _964 = _948;
        default:
            _964 = _963;
        endcase
    end
    assign _925 = ~ _924;
    assign _965 = _925 | _964;
    assign _832 = _488[57:42];
    assign _834 = _832 == _1414;
    assign _822 = f_shadow0[121:106];
    assign _820 = _260[121:106];
    assign _819 = _486[121:106];
    assign _817 = f_beat_r == _2572;
    assign _818 = f_in_fetch & _817;
    assign _821 = _818 ? _820 : _819;
    assign _823 = _547 ? _822 : _821;
    assign _824 = { gnd,
                    _823 };
    assign _825 = _824 + _805;
    always @(posedge _449) begin
        if (_447)
            _828 <= _1498;
        else
            _828 <= _825;
    end
    assign _829 = _828 < _539;
    assign _830 = ~ _829;
    assign _812 = _488[41:26];
    assign _814 = _812 == _1543;
    assign _805 = { _1475,
                    _804 };
    assign _557 = f_shadow0[105:90];
    assign _552 = _260[105:90];
    assign _551 = _486[105:90];
    assign _549 = f_beat_r == _2572;
    assign _550 = f_in_fetch & _549;
    assign _553 = _550 ? _552 : _551;
    assign _558 = _547 ? _557 : _553;
    assign _559 = { gnd,
                    _558 };
    assign _806 = _559 + _805;
    always @(posedge _449) begin
        if (_447)
            _809 <= _1498;
        else
            _809 <= _806;
    end
    assign _539 = { gnd,
                    _535 };
    assign _810 = _539 < _809;
    assign _811 = ~ _810;
    assign _815 = _811 | _814;
    assign _831 = _815 & _830;
    assign _525 = _488[25:24];
    always @* begin
        case (_525)
        0:
            _535 = f_clk0;
        1:
            _535 = _531;
        2:
            _535 = _534;
        default:
            _535 = _534;
        endcase
    end
    assign _537 = _535 == _1414;
    assign _835 = _537 ? _834 : _831;
    assign _519 = f_changed_all & f_chgmask0;
    assign _521 = _519 == _1593;
    assign _522 = ~ _521;
    assign _505 = f_chgmask0 == _1593;
    assign _523 = _505 | _522;
    assign _498 = _488[7:0];
    assign _496 = _488[15:8];
    assign _497 = f_pins_s ^ _496;
    assign _499 = _497 & _498;
    assign _501 = _499 == _1593;
    assign _476 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    assign _6302 = f_beat_r == _2542;
    assign _6303 = _6302 ? _260 : _477;
    assign _6294 = f_beat_r + _2572;
    assign _6296 = _1951 ? _1425 : _6294;
    assign _6290 = _6258 ? _1425 : f_beat_r;
    assign _6285 = f_policy == _1585;
    assign _6287 = _6285 ? _1425 : f_beat_r;
    assign _3013 = f_changed_all & f_watch;
    assign _3015 = _3013 == _1593;
    assign _3016 = ~ _3015;
    assign _3011 = ~ _1560;
    assign _3012 = f_in_eval & _3011;
    assign f_unexp_now = _3012 & _3016;
    assign _4116 = ~ f_amb_now;
    assign _4117 = _3010 & _4116;
    assign _4119 = _4117 ? _2868 : _4115;
    assign _4120 = _1560 ? _4115 : _4119;
    assign _4115 = f_act_en ? _1417 : _3008;
    assign _4113 = _472 == _1585;
    assign _4121 = _4113 ? _4120 : _4115;
    assign _146 = _4121;
    always @(posedge _449) begin
        if (_447)
            _3008 <= _1417;
        else
            _3008 <= _146;
    end
    assign _3009 = ~ _3008;
    assign _6279 = { _1432,
                     _4972 };
    assign _6275 = 16'b0000000000000001;
    assign _6276 = f_clk0 + _6275;
    assign _6272 = f_clk0 == _1414;
    assign _6273 = ~ _6272;
    assign _6274 = f_tick & _6273;
    assign _6277 = _6274 ? _6276 : f_clk0;
    assign _6269 = f_a_rst[0:0];
    assign _2725 = f_pf_got == _2917;
    assign _2726 = _2725 & f_pf_infl;
    assign _2723 = f_pf_got[2:2];
    assign _2727 = _2723 | _2726;
    assign _1950 = f_pf_loc == _1568;
    assign _1948 = 6'b000000;
    assign _4170 = _4169 ? _4165 : f_pf_loc;
    assign _147 = _4170;
    always @(posedge _449) begin
        if (_447)
            f_pf_loc <= _1948;
        else
            f_pf_loc <= _147;
    end
    assign _4162 = _4144 ? _4123 : _4127;
    assign _4161 = _4147 ? _4132 : _4137;
    assign _4163 = _4158 ? _4162 : _4161;
    assign _4159 = _4147 | _4149;
    assign _4158 = _4144 | _4145;
    assign _4160 = _4158 | _4159;
    assign _4164 = _4160 ? _4163 : _4137;
    assign _4155 = _4126 ? _4123 : _4127;
    assign _4154 = _4135 ? _4132 : _4137;
    assign _4156 = _4151 ? _4155 : _4154;
    assign _4152 = _4135 | _4140;
    assign _4151 = _4126 | _4130;
    assign _4153 = _4151 | _4152;
    assign _4157 = _4153 ? _4156 : _4137;
    assign _1511 = _993[62:62];
    assign _1510 = _1508 == _2377;
    assign _1512 = _1510 & _1511;
    assign _1513 = _1512 & f_tx_last;
    assign _1514 = ~ _1513;
    assign _1508 = _993[61:58];
    always @* begin
        case (_1508)
        0:
            _1515 = _1514;
        1:
            _1515 = _851;
        2:
            _1515 = _855;
        3:
            _1515 = _859;
        4:
            _1515 = f_tx_empty;
        5:
            _1515 = _863;
        6:
            _1515 = f_flag6;
        7:
            _1515 = _880;
        8:
            _1515 = _885;
        9:
            _1515 = _888;
        10:
            _1515 = _891;
        11:
            _1515 = _894;
        12:
            _1515 = _899;
        13:
            _1515 = _902;
        14:
            _1515 = _913;
        default:
            _1515 = _916;
        endcase
    end
    assign _1516 = _1515 ^ _1511;
    assign _4149 = _4140 & _1516;
    assign _4147 = _4135 & _1295;
    assign _4145 = _4130 & _1129;
    assign _840 = _488[62:62];
    assign _839 = _837 == _2377;
    assign _841 = _839 & _840;
    assign _845 = _841 & f_tx_last;
    assign _846 = ~ _845;
    assign _837 = _488[61:58];
    always @* begin
        case (_837)
        0:
            _917 = _846;
        1:
            _917 = _851;
        2:
            _917 = _855;
        3:
            _917 = _859;
        4:
            _917 = f_tx_empty;
        5:
            _917 = _863;
        6:
            _917 = f_flag6;
        7:
            _917 = _880;
        8:
            _917 = _885;
        9:
            _917 = _888;
        10:
            _917 = _891;
        11:
            _917 = _894;
        12:
            _917 = _899;
        13:
            _917 = _902;
        14:
            _917 = _913;
        default:
            _917 = _916;
        endcase
    end
    assign _918 = _917 ^ _840;
    assign _4144 = _4126 & _918;
    assign _4146 = _4144 | _4145;
    assign _4148 = _4146 | _4147;
    assign _4150 = _4148 | _4149;
    assign _4165 = _4150 ? _4164 : _4157;
    assign _4166 = _4165 == f_pf_loc;
    assign _4167 = ~ _4166;
    assign _4143 = ~ f_pf_on;
    assign _4168 = _4143 | _4167;
    assign _4138 = _4137 == _1568;
    assign _4139 = ~ _4138;
    assign _4140 = f_valid3 & _4139;
    assign _4133 = _4132 == _1568;
    assign _4134 = ~ _4133;
    assign _4135 = f_valid2 & _4134;
    assign _4128 = _4127 == _1568;
    assign _4129 = ~ _4128;
    assign _4130 = f_valid1 & _4129;
    assign _149 = host_start_loc;
    assign _4137 = _993[110:105];
    assign _4132 = _987[110:105];
    assign _4127 = _981[110:105];
    assign _1337 = f_chgmask2 & f_multi_eff;
    assign _1339 = _1337 == _1593;
    assign _1330 = _1282 == _1414;
    assign _1326 = _1282 == _1543;
    assign _1327 = _1326 & _1307;
    assign _1324 = _1195 == _1278;
    assign _1328 = _1324 | _1327;
    assign _1331 = _1194 ? _1330 : _1328;
    assign _1321 = _951[3:0];
    assign _1323 = _1321 == _2377;
    assign _1332 = _1323 | _1331;
    assign _1319 = _1282 == _1414;
    assign _1315 = _1282 == _1543;
    assign _1316 = _1315 & _1307;
    assign _1313 = _1195 == _1278;
    assign _1317 = _1313 | _1316;
    assign _1320 = _1194 ? _1319 : _1317;
    assign _1311 = _1262 == _1414;
    assign _1306 = { _1432,
                     f_adjage2 };
    assign _1307 = _1192 < _1306;
    assign _1301 = _1262 == _1543;
    assign _1308 = _1301 & _1307;
    assign _1299 = _1195 == _1259;
    assign _1309 = _1299 | _1308;
    assign _1312 = _1194 ? _1311 : _1309;
    assign _1298 = _987[104:103];
    always @* begin
        case (_1298)
        0:
            _1333 = vdd;
        1:
            _1333 = _1312;
        2:
            _1333 = _1320;
        default:
            _1333 = _1332;
        endcase
    end
    assign _1297 = ~ _924;
    assign _1334 = _1297 | _1333;
    assign _1290 = _987[62:62];
    assign _1289 = _1287 == _2377;
    assign _1291 = _1289 & _1290;
    assign _1292 = _1291 & f_tx_last;
    assign _1293 = ~ _1292;
    assign _1287 = _987[61:58];
    always @* begin
        case (_1287)
        0:
            _1294 = _1293;
        1:
            _1294 = _851;
        2:
            _1294 = _855;
        3:
            _1294 = _859;
        4:
            _1294 = f_tx_empty;
        5:
            _1294 = _863;
        6:
            _1294 = f_flag6;
        7:
            _1294 = _880;
        8:
            _1294 = _885;
        9:
            _1294 = _888;
        10:
            _1294 = _891;
        11:
            _1294 = _894;
        12:
            _1294 = _899;
        13:
            _1294 = _902;
        14:
            _1294 = _913;
        default:
            _1294 = _916;
        endcase
    end
    assign _1295 = _1294 ^ _1290;
    assign _1282 = _987[57:42];
    assign _1284 = _1282 == _1414;
    assign _1272 = f_shadow2[89:74];
    assign _1270 = _260[89:74];
    assign _1269 = _480[89:74];
    assign _1267 = f_beat_r == _2917;
    assign _1268 = f_in_fetch & _1267;
    assign _1271 = _1268 ? _1270 : _1269;
    assign _1273 = _547 ? _1272 : _1271;
    assign _1274 = { gnd,
                     _1273 };
    assign _1275 = _1274 + _1255;
    always @(posedge _449) begin
        if (_447)
            _1278 <= _1498;
        else
            _1278 <= _1275;
    end
    assign _1279 = _1278 < _1195;
    assign _1280 = ~ _1279;
    assign _1262 = _987[41:26];
    assign _1264 = _1262 == _1543;
    assign _1255 = { _1475,
                     _1254 };
    assign _1205 = f_shadow2[73:58];
    assign _1200 = _260[73:58];
    assign _1199 = _480[73:58];
    assign _1197 = f_beat_r == _2917;
    assign _1198 = f_in_fetch & _1197;
    assign _1201 = _1198 ? _1200 : _1199;
    assign _1206 = _547 ? _1205 : _1201;
    assign _1207 = { gnd,
                     _1206 };
    assign _1256 = _1207 + _1255;
    always @(posedge _449) begin
        if (_447)
            _1259 <= _1498;
        else
            _1259 <= _1256;
    end
    assign _1195 = { gnd,
                     _1192 };
    assign _1260 = _1195 < _1259;
    assign _1261 = ~ _1260;
    assign _1265 = _1261 | _1264;
    assign _1281 = _1265 & _1280;
    assign _1191 = _987[25:24];
    always @* begin
        case (_1191)
        0:
            _1192 = f_clk0;
        1:
            _1192 = _531;
        2:
            _1192 = _534;
        default:
            _1192 = _534;
        endcase
    end
    assign _1194 = _1192 == _1414;
    assign _1285 = _1194 ? _1284 : _1281;
    assign _1185 = f_changed_all & f_chgmask2;
    assign _1187 = _1185 == _1593;
    assign _1188 = ~ _1187;
    assign _1184 = f_chgmask2 == _1593;
    assign _1189 = _1184 | _1188;
    assign _1178 = _987[7:0];
    assign _1176 = _987[15:8];
    assign _1177 = f_pins_s ^ _1176;
    assign _1179 = _1177 & _1178;
    assign _1181 = _1179 == _1593;
    assign _1182 = f_valid2 & _1181;
    assign _1190 = _1182 & _1189;
    assign _1286 = _1190 & _1285;
    assign _1296 = _1286 & _1295;
    assign _1335 = _1296 & _1334;
    assign _1336 = f_in_eval & _1335;
    assign _1340 = _1336 & _1339;
    assign f_fire2 = _1340 & _1008;
    assign _1344 = f_fire2 ? _1585 : _3022;
    assign _1007 = f_policy == _1584;
    assign f_valid3 = _993[111:111];
    assign _997 = f_valid3 ? f_chgmask3 : _1593;
    assign f_valid2 = _987[111:111];
    assign _991 = f_valid2 ? f_chgmask2 : _1593;
    assign _985 = f_valid1 ? f_chgmask1 : _1593;
    assign _979 = f_valid0 ? f_chgmask0 : _1593;
    assign _980 = f_watch | _979;
    assign _986 = _980 | _985;
    assign _992 = _986 | _991;
    assign f_relevant = _992 | _997;
    assign _999 = f_multi_eff & f_relevant;
    assign _1001 = _999 == _1593;
    assign _1002 = ~ _1001;
    assign f_amb_now = f_in_eval & _1002;
    assign _1004 = ~ f_amb_now;
    assign _1008 = _1004 | _1007;
    assign _971 = f_changed & f_chg_now;
    assign _4175 = f_changed & f_chg_now;
    assign _4176 = _970 | _4175;
    assign _4172 = _472 == _1585;
    assign _4174 = _4172 ? _1593 : _970;
    assign _4171 = _472 == _1584;
    assign _4177 = _4171 ? _4176 : _4174;
    assign _4179 = _2946 ? _1593 : _4177;
    assign _150 = _4179;
    always @(posedge _449) begin
        if (_447)
            _970 <= _1593;
        else
            _970 <= _150;
    end
    assign f_multi_eff = _970 | _971;
    assign _1171 = f_chgmask1 & f_multi_eff;
    assign _1173 = _1171 == _1593;
    assign _1164 = _1116 == _1414;
    assign _1160 = _1116 == _1543;
    assign _1161 = _1160 & _1141;
    assign _1158 = _1029 == _1112;
    assign _1162 = _1158 | _1161;
    assign _1165 = _1028 ? _1164 : _1162;
    assign _950 = 16'b1010110011100001;
    assign _4184 = _951[10:10];
    assign _4183 = _951[12:12];
    assign _4185 = _4183 ^ _4184;
    assign _4182 = _951[13:13];
    assign _4186 = _4182 ^ _4185;
    assign _4181 = _951[15:15];
    assign _4187 = _4181 ^ _4186;
    assign _4180 = _951[14:0];
    assign _4188 = { _4180,
                     _4187 };
    assign _151 = _4188;
    always @(posedge _449) begin
        if (_447)
            _951 <= _950;
        else
            _951 <= _151;
    end
    assign _1155 = _951[3:0];
    assign _1157 = _1155 == _2377;
    assign _1166 = _1157 | _1165;
    assign _1153 = _1116 == _1414;
    assign _1149 = _1116 == _1543;
    assign _1150 = _1149 & _1141;
    assign _1147 = _1029 == _1112;
    assign _1151 = _1147 | _1150;
    assign _1154 = _1028 ? _1153 : _1151;
    assign _1145 = _1096 == _1414;
    assign _1140 = { _1432,
                     f_adjage1 };
    assign _1141 = _1026 < _1140;
    assign _1135 = _1096 == _1543;
    assign _1142 = _1135 & _1141;
    assign _1133 = _1029 == _1093;
    assign _1143 = _1133 | _1142;
    assign _1146 = _1028 ? _1145 : _1143;
    assign _1132 = _981[104:103];
    always @* begin
        case (_1132)
        0:
            _1167 = vdd;
        1:
            _1167 = _1146;
        2:
            _1167 = _1154;
        default:
            _1167 = _1166;
        endcase
    end
    assign _153 = host_role;
    assign _4189 = _2946 ? _153 : _922;
    assign _154 = _4189;
    always @(posedge _449) begin
        if (_447)
            _922 <= _3825;
        else
            _922 <= _154;
    end
    assign _924 = _922 == _1585;
    assign _1131 = ~ _924;
    assign _1168 = _1131 | _1167;
    assign _4193 = _2632 ? _2868 : _4191;
    assign _4191 = _2598 ? _2868 : _916;
    assign _4194 = _1838 ? _4193 : _4191;
    assign _4196 = _2583 ? _1417 : _4194;
    assign _4198 = _2581 ? _1417 : _4196;
    assign _155 = _4198;
    always @(posedge _449) begin
        if (_447)
            _916 <= _1417;
        else
            _916 <= _155;
    end
    assign _4696 = _4217[7:0];
    assign _4697 = _4696 == _4495;
    assign _4662 = _4217[7:0];
    assign _4663 = _4662 + _4495;
    assign _4664 = { _1593,
                     _4663 };
    assign _4658 = 16'b1010000000000001;
    assign _4656 = _4650[15:1];
    assign _4657 = { _1417,
                     _4656 };
    assign _4659 = _4657 ^ _4658;
    assign _4653 = _4650[15:1];
    assign _4654 = { _1417,
                     _4653 };
    assign _4646 = _4640[15:1];
    assign _4647 = { _1417,
                     _4646 };
    assign _4649 = _4647 ^ _4658;
    assign _4643 = _4640[15:1];
    assign _4644 = { _1417,
                     _4643 };
    assign _4636 = _4630[15:1];
    assign _4637 = { _1417,
                     _4636 };
    assign _4639 = _4637 ^ _4658;
    assign _4633 = _4630[15:1];
    assign _4634 = { _1417,
                     _4633 };
    assign _4626 = _4620[15:1];
    assign _4627 = { _1417,
                     _4626 };
    assign _4629 = _4627 ^ _4658;
    assign _4623 = _4620[15:1];
    assign _4624 = { _1417,
                     _4623 };
    assign _4616 = _4610[15:1];
    assign _4617 = { _1417,
                     _4616 };
    assign _4619 = _4617 ^ _4658;
    assign _4613 = _4610[15:1];
    assign _4614 = { _1417,
                     _4613 };
    assign _4606 = _4600[15:1];
    assign _4607 = { _1417,
                     _4606 };
    assign _4609 = _4607 ^ _4658;
    assign _4603 = _4600[15:1];
    assign _4604 = { _1417,
                     _4603 };
    assign _4596 = _4590[15:1];
    assign _4597 = { _1417,
                     _4596 };
    assign _4599 = _4597 ^ _4658;
    assign _4593 = _4590[15:1];
    assign _4594 = { _1417,
                     _4593 };
    assign _4586 = _4580[15:1];
    assign _4587 = { _1417,
                     _4586 };
    assign _4589 = _4587 ^ _4658;
    assign _4583 = _4580[15:1];
    assign _4584 = { _1417,
                     _4583 };
    assign _4579 = { _1593,
                     _4495 };
    assign _4580 = _4217 ^ _4579;
    assign _4581 = _4580[0:0];
    assign _4590 = _4581 ? _4589 : _4584;
    assign _4591 = _4590[0:0];
    assign _4600 = _4591 ? _4599 : _4594;
    assign _4601 = _4600[0:0];
    assign _4610 = _4601 ? _4609 : _4604;
    assign _4611 = _4610[0:0];
    assign _4620 = _4611 ? _4619 : _4614;
    assign _4621 = _4620[0:0];
    assign _4630 = _4621 ? _4629 : _4624;
    assign _4631 = _4630[0:0];
    assign _4640 = _4631 ? _4639 : _4634;
    assign _4641 = _4640[0:0];
    assign _4650 = _4641 ? _4649 : _4644;
    assign _4651 = _4650[0:0];
    assign _4660 = _4651 ? _4659 : _4654;
    assign _4574 = 8'b00000111;
    assign _4571 = _4566[6:0];
    assign _4573 = { _4571,
                     _1417 };
    assign _4575 = _4573 ^ _4574;
    assign _4568 = _4566[6:0];
    assign _4570 = { _4568,
                     _1417 };
    assign _4561 = _4556[6:0];
    assign _4563 = { _4561,
                     _1417 };
    assign _4565 = _4563 ^ _4574;
    assign _4558 = _4556[6:0];
    assign _4560 = { _4558,
                     _1417 };
    assign _4551 = _4546[6:0];
    assign _4553 = { _4551,
                     _1417 };
    assign _4555 = _4553 ^ _4574;
    assign _4548 = _4546[6:0];
    assign _4550 = { _4548,
                     _1417 };
    assign _4541 = _4536[6:0];
    assign _4543 = { _4541,
                     _1417 };
    assign _4545 = _4543 ^ _4574;
    assign _4538 = _4536[6:0];
    assign _4540 = { _4538,
                     _1417 };
    assign _4531 = _4526[6:0];
    assign _4533 = { _4531,
                     _1417 };
    assign _4535 = _4533 ^ _4574;
    assign _4528 = _4526[6:0];
    assign _4530 = { _4528,
                     _1417 };
    assign _4521 = _4516[6:0];
    assign _4523 = { _4521,
                     _1417 };
    assign _4525 = _4523 ^ _4574;
    assign _4518 = _4516[6:0];
    assign _4520 = { _4518,
                     _1417 };
    assign _4511 = _4506[6:0];
    assign _4513 = { _4511,
                     _1417 };
    assign _4515 = _4513 ^ _4574;
    assign _4508 = _4506[6:0];
    assign _4510 = { _4508,
                     _1417 };
    assign _4501 = _4496[6:0];
    assign _4503 = { _4501,
                     _1417 };
    assign _4505 = _4503 ^ _4574;
    assign _4498 = _4496[6:0];
    assign _4500 = { _4498,
                     _1417 };
    always @(posedge _449) begin
        if (_447)
            _4494 <= _1593;
        else
            _4494 <= _4491;
    end
    assign _4220 = _161[2:2];
    assign _4495 = _4220 ? _4494 : f_eng_d;
    assign _4219 = _4217[7:0];
    assign _4496 = _4219 ^ _4495;
    assign _4497 = _4496[7:7];
    assign _4506 = _4497 ? _4505 : _4500;
    assign _4507 = _4506[7:7];
    assign _4516 = _4507 ? _4515 : _4510;
    assign _4517 = _4516[7:7];
    assign _4526 = _4517 ? _4525 : _4520;
    assign _4527 = _4526[7:7];
    assign _4536 = _4527 ? _4535 : _4530;
    assign _4537 = _4536[7:7];
    assign _4546 = _4537 ? _4545 : _4540;
    assign _4547 = _4546[7:7];
    assign _4556 = _4547 ? _4555 : _4550;
    assign _4557 = _4556[7:7];
    assign _4566 = _4557 ? _4565 : _4560;
    assign _4567 = _4566[7:7];
    assign _4576 = _4567 ? _4575 : _4570;
    assign _4577 = { _1593,
                     _4576 };
    assign _4213 = _4199 == _1585;
    assign _4216 = _4213 ? _1414 : _1543;
    assign _4668 = _4199 == _3825;
    assign _4670 = _4668 ? _1543 : _4216;
    assign _4666 = _4208 ? _4665 : _2489;
    assign _4671 = _4202 ? _4670 : _4666;
    assign _156 = _4671;
    always @(posedge _449) begin
        if (_447)
            _2489 <= _1543;
        else
            _2489 <= _156;
    end
    assign _4687 = _4208 ? _1417 : _4211;
    assign _4683 = f_w_rx_pin[2:2];
    assign _4681 = f_w_rx_op == _3825;
    assign _4682 = _1560 & _4681;
    assign _4684 = _4682 & _4683;
    assign _4679 = _4678 | _308;
    assign _4685 = _4679 | _4684;
    assign _4689 = _4685 ? _2868 : _4687;
    assign _4691 = _4202 ? _1417 : _4689;
    assign _157 = _4691;
    always @(posedge _449) begin
        if (_447)
            _4211 <= _1417;
        else
            _4211 <= _157;
    end
    assign _4217 = _4211 ? _4216 : _2489;
    always @* begin
        case (_4199)
        0:
            _4665 = _4217;
        1:
            _4665 = _4577;
        2:
            _4665 = _4660;
        default:
            _4665 = _4664;
        endcase
    end
    assign _4695 = _4665 == _1543;
    assign _4693 = _4199 == _3022;
    assign _4698 = _4693 ? _4697 : _4695;
    assign _4204 = f_act_en & _2829;
    always @(posedge _449) begin
        if (_447)
            _4207 <= _1417;
        else
            _4207 <= _4204;
    end
    assign _4203 = _161[2:2];
    assign _4208 = _4203 ? _4207 : f_eng_push;
    assign _4699 = _4208 ? _4698 : _912;
    assign _4199 = _161[1:0];
    assign _4201 = _4199 == _3825;
    assign _4202 = _2946 | _4201;
    assign _4701 = _4202 ? _1417 : _4699;
    assign _158 = _4701;
    always @(posedge _449) begin
        if (_447)
            _912 <= _1417;
        else
            _912 <= _158;
    end
    assign _4708 = _4707 ^ _165;
    assign _4709 = _4708 & _163;
    assign _4711 = _4709 == _1543;
    assign _4702 = ~ _330;
    assign _4712 = _4702 & _4711;
    assign _4714 = _4712 ? _2868 : _909;
    assign _4715 = _1847 ? _4714 : _909;
    assign _4716 = _2632 ? _909 : _4715;
    assign _4717 = _1838 ? _4716 : _909;
    assign _4719 = _2583 ? _1417 : _4717;
    assign _4721 = _2581 ? _1417 : _4719;
    assign _159 = _4721;
    always @(posedge _449) begin
        if (_447)
            _909 <= _1417;
        else
            _909 <= _159;
    end
    assign _161 = host_crc_cfg;
    assign _903 = _161[1:0];
    assign _905 = _903 == _3825;
    assign _906 = ~ _905;
    assign _913 = _906 ? _912 : _909;
    assign _163 = host_lane1_sync_mask;
    assign _165 = host_lane1_sync;
    assign _4759 = g_crc[31:16];
    assign _4760 = _4759 ^ _165;
    assign _4761 = _4760 & _163;
    assign _4763 = _4761 == _1543;
    assign _4734 = _2623 == _4733;
    assign _4735 = ~ _4734;
    assign _4737 = _4728 ? _4736 : g_crc_bad;
    assign _4738 = _1847 ? _4737 : g_crc_bad;
    assign _4739 = _2632 ? g_crc_bad : _4738;
    assign _4740 = _1838 ? _4739 : g_crc_bad;
    assign _4742 = _2583 ? _1417 : _4740;
    assign _166 = _4742;
    always @(posedge _449) begin
        if (_447)
            g_crc_bad <= _1417;
        else
            g_crc_bad <= _166;
    end
    assign _4736 = g_crc_bad | _4735;
    assign _4753 = ~ _4736;
    assign _4751 = 6'b000001;
    assign _4752 = g_left == _4751;
    assign _4754 = _4752 ? _4753 : _902;
    assign _4755 = _4728 ? _4754 : _902;
    assign _4756 = _1847 ? _4755 : _902;
    assign _4757 = _2632 ? _902 : _4756;
    assign _4758 = _1838 ? _4757 : _902;
    assign _4746 = ~ _2581;
    assign _4744 = ~ _2583;
    assign _4743 = g_rx_push & _330;
    assign _4745 = _4743 & _4744;
    assign _4747 = _4745 & _4746;
    assign _167 = _4747;
    always @(posedge _449) begin
        if (_447)
            g_resid_chk <= _1417;
        else
            g_resid_chk <= _167;
    end
    assign _4764 = g_resid_chk ? _4763 : _4758;
    assign _4766 = _2583 ? _1417 : _4764;
    assign _4768 = _2581 ? _1417 : _4766;
    assign _168 = _4768;
    always @(posedge _449) begin
        if (_447)
            _902 <= _1417;
        else
            _902 <= _168;
    end
    assign _4772 = _2571 ? _2868 : _4770;
    assign _4770 = _2537 ? _2868 : _894;
    assign _4773 = _2173 ? _4772 : _4770;
    assign _4775 = _2522 ? _1417 : _4773;
    assign _4777 = _2520 ? _1417 : _4775;
    assign _169 = _4777;
    always @(posedge _449) begin
        if (_447)
            _894 <= _1417;
        else
            _894 <= _169;
    end
    assign _4784 = _4783 ^ _174;
    assign _4785 = _4784 & _172;
    assign _4787 = _4785 == _1543;
    assign _4778 = ~ _386;
    assign _4788 = _4778 & _4787;
    assign _4790 = _4788 ? _2868 : _891;
    assign _4791 = _2182 ? _4790 : _891;
    assign _4792 = _2571 ? _891 : _4791;
    assign _4793 = _2173 ? _4792 : _891;
    assign _4795 = _2522 ? _1417 : _4793;
    assign _4797 = _2520 ? _1417 : _4795;
    assign _170 = _4797;
    always @(posedge _449) begin
        if (_447)
            _891 <= _1417;
        else
            _891 <= _170;
    end
    assign _172 = host_lane0_sync_mask;
    assign _174 = host_lane0_sync;
    assign _4835 = g_crc_0[31:16];
    assign _4836 = _4835 ^ _174;
    assign _4837 = _4836 & _172;
    assign _4839 = _4837 == _1543;
    assign _4810 = _2562 == _4809;
    assign _4811 = ~ _4810;
    assign _4813 = _4804 ? _4812 : g_crc_bad_0;
    assign _4814 = _2182 ? _4813 : g_crc_bad_0;
    assign _4815 = _2571 ? g_crc_bad_0 : _4814;
    assign _4816 = _2173 ? _4815 : g_crc_bad_0;
    assign _4818 = _2522 ? _1417 : _4816;
    assign _175 = _4818;
    always @(posedge _449) begin
        if (_447)
            g_crc_bad_0 <= _1417;
        else
            g_crc_bad_0 <= _175;
    end
    assign _4812 = g_crc_bad_0 | _4811;
    assign _4829 = ~ _4812;
    assign _4828 = g_left_0 == _4751;
    assign _4830 = _4828 ? _4829 : _888;
    assign _4831 = _4804 ? _4830 : _888;
    assign _4832 = _2182 ? _4831 : _888;
    assign _4833 = _2571 ? _888 : _4832;
    assign _4834 = _2173 ? _4833 : _888;
    assign _4822 = ~ _2520;
    assign _4820 = ~ _2522;
    assign _4819 = g_rx_push_0 & _386;
    assign _4821 = _4819 & _4820;
    assign _4823 = _4821 & _4822;
    assign _176 = _4823;
    always @(posedge _449) begin
        if (_447)
            g_resid_chk_0 <= _1417;
        else
            g_resid_chk_0 <= _176;
    end
    assign _4840 = g_resid_chk_0 ? _4839 : _4834;
    assign _4842 = _2522 ? _1417 : _4840;
    assign _4844 = _2520 ? _1417 : _4842;
    assign _177 = _4844;
    always @(posedge _449) begin
        if (_447)
            _888 <= _1417;
        else
            _888 <= _177;
    end
    assign _179 = host_match_addr;
    assign _879 = f_rx_sr[7:1];
    assign _880 = _879 == _179;
    assign _877 = f_rx_sr[7:7];
    assign _875 = f_rx_sr[6:6];
    assign _873 = f_rx_sr[5:5];
    assign _871 = f_rx_sr[4:4];
    assign _869 = f_rx_sr[3:3];
    assign _867 = f_rx_sr[2:2];
    assign _865 = f_rx_sr[1:1];
    assign _864 = f_rx_sr[0:0];
    assign _866 = _864 ^ _865;
    assign _868 = _866 ^ _867;
    assign _870 = _868 ^ _869;
    assign _872 = _870 ^ _871;
    assign _874 = _872 ^ _873;
    assign _876 = _874 ^ _875;
    assign f_flag6 = _876 ^ _877;
    assign _862 = 6'b100000;
    assign _4882 = f_rx_used + _4751;
    assign _4880 = f_rx_used - _4751;
    assign _4883 = _3611 ? _4882 : _4880;
    assign _4876 = f_rx_rc - _4751;
    assign _4877 = _3625 ? _4876 : f_rx_rc;
    assign _4872 = ~ _308;
    assign _4866 = ~ f_eng_push;
    assign _4867 = _4678 & _4866;
    assign _4855 = _4678 & f_eng_push;
    assign _4854 = _4853 | _4678;
    assign _4856 = _2767 ? _4855 : _4854;
    assign _4849 = ~ _2767;
    assign _4850 = _4849 & _4678;
    assign _4857 = f_eng_wait ? _4856 : _4850;
    assign _4846 = ~ f_eng_push;
    assign _4845 = ~ f_eng_wait;
    assign _4847 = _4845 & _4846;
    assign _4848 = _308 | _4847;
    assign _4859 = _4848 ? _1417 : _4857;
    assign _180 = _4859;
    always @(posedge _449) begin
        if (_447)
            _4853 <= _1417;
        else
            _4853 <= _180;
    end
    assign _4868 = _4853 | _4867;
    assign _4865 = f_eng_wait & _2767;
    assign _4869 = _4865 & _4868;
    assign _4862 = ~ f_eng_push;
    assign _4863 = _4862 | _2767;
    assign _4674 = f_w_rx_pin[1:1];
    assign _4672 = ~ f_entry_now;
    assign _4673 = _2740 & _4672;
    assign _4675 = _4673 & _4674;
    always @(posedge _449) begin
        if (_447)
            _4678 <= _1417;
        else
            _4678 <= _4675;
    end
    assign _4860 = ~ f_eng_wait;
    assign _4861 = _4860 & _4678;
    assign _4864 = _4861 & _4863;
    assign _4870 = _4864 | _4869;
    assign _181 = _4870;
    assign _4873 = _181 & _4872;
    assign _4871 = ~ _306;
    assign _4874 = _4871 | _4873;
    assign _4885 = _4874 ? _4884 : _4877;
    always @(posedge _449) begin
        if (_447)
            _4888 <= _1948;
        else
            _4888 <= _4885;
    end
    assign f_rx_rc = _4888;
    assign _3607 = f_rx_rc == _1948;
    assign _3624 = ~ _3607;
    assign _184 = host_rx_pop;
    assign _3625 = _184 & _3624;
    assign _3610 = ~ _308;
    assign _3608 = ~ _863;
    assign _4895 = ~ _4894;
    assign _4891 = f_eng_wait | f_eng_push;
    assign _4889 = _2677 | _2680;
    assign _4890 = _2645 | _4889;
    assign _4892 = _4890 | _4891;
    assign _4896 = _4892 & _4895;
    assign f_rx_push = _4896;
    assign _3609 = f_rx_push & _3608;
    assign _3611 = _3609 & _3610;
    assign _4878 = _3611 ^ _3625;
    assign _4884 = _4878 ? _4883 : f_rx_used;
    assign _4897 = _308 ? _4877 : _4884;
    always @(posedge _449) begin
        if (_447)
            _4900 <= _1948;
        else
            _4900 <= _4897;
    end
    assign f_rx_used = _4900;
    assign _863 = f_rx_used == _862;
    assign _859 = f_rx_sr[0:0];
    assign _4920 = f_tx_sr[7:1];
    assign _4921 = { vdd,
                     _4920 };
    assign _4916 = f_tx_sr[7:4];
    assign _4917 = { _2301,
                     _4916 };
    assign _4913 = f_tx_sr[7:2];
    assign _4914 = { _3022,
                     _4913 };
    assign _4910 = f_tx_sr[7:1];
    assign _4911 = { vdd,
                     _4910 };
    assign _3887 = f_w_rx_pin[1:0];
    assign _3885 = f_w_rx_op == _3825;
    assign _3888 = _3885 ? _3887 : _3825;
    always @* begin
        case (_3888)
        0:
            _4919 = _4911;
        1:
            _4919 = _4914;
        2:
            _4919 = _4917;
        default:
            _4919 = _1591;
        endcase
    end
    assign _4922 = f_entry_now ? _4921 : _4919;
    assign _4908 = _4491[7:7];
    assign _4907 = _4491[6:6];
    assign _4906 = _4491[5:5];
    assign _4905 = _4491[4:4];
    assign _4904 = _4491[3:3];
    assign _4903 = _4491[2:2];
    assign _4902 = _4491[1:1];
    assign _4901 = _4491[0:0];
    assign _4909 = { _4901,
                     _4902,
                     _4903,
                     _4904,
                     _4905,
                     _4906,
                     _4907,
                     _4908 };
    assign _4491 = f_tx_empty ? _1591 : _4489;
    always @* begin
        case (f_a_tx_op)
        0:
            _4923 = f_tx_sr;
        1:
            _4923 = _4491;
        2:
            _4923 = _4909;
        default:
            _4923 = _4922;
        endcase
    end
    assign _4924 = f_act_en ? _4923 : f_tx_sr;
    assign _187 = _4924;
    always @(posedge _449) begin
        if (_447)
            f_tx_sr <= _1593;
        else
            f_tx_sr <= _187;
    end
    assign _855 = f_tx_sr[0:0];
    assign _189 = host_cnt_b;
    assign _4937 = _849 + _2670;
    assign _191 = host_cnt_a;
    assign _193 = host_cnt_updown;
    assign _4938 = _193 ? _4937 : _191;
    assign _4935 = _849 - _2670;
    assign _4931 = f_shadow0[30:29];
    assign _4930 = _586[30:29];
    assign _4932 = _1951 ? _4931 : _4930;
    assign _4928 = _993[99:98];
    assign _4927 = _987[99:98];
    assign _4926 = _981[99:98];
    assign _4925 = _488[99:98];
    always @* begin
        case (f_winner)
        0:
            _4929 = _4925;
        1:
            _4929 = _4926;
        2:
            _4929 = _4927;
        default:
            _4929 = _4928;
        endcase
    end
    assign _4933 = f_entry_now ? _4932 : _4929;
    always @* begin
        case (_4933)
        0:
            _4939 = _849;
        1:
            _4939 = _4935;
        2:
            _4939 = _4938;
        default:
            _4939 = _189;
        endcase
    end
    assign _4940 = f_act_en ? _4939 : _849;
    assign _194 = _4940;
    always @(posedge _449) begin
        if (_447)
            _849 <= _1593;
        else
            _849 <= _194;
    end
    assign _851 = _849 == _1593;
    assign f_tx_head_mark = _4488[8:8];
    assign _4947 = ~ f_tx_empty;
    assign _4949 = _4947 & f_tx_head_mark;
    assign _4944 = f_a_tx_op == _1585;
    assign _4942 = f_a_tx_op == _1584;
    assign _4945 = _4942 | _4944;
    assign _4946 = f_act_en & _4945;
    assign _4950 = _4946 ? _4949 : f_tx_last;
    assign _195 = _4950;
    always @(posedge _449) begin
        if (_447)
            f_tx_last <= _1417;
        else
            f_tx_last <= _195;
    end
    assign _1124 = _981[62:62];
    assign _1123 = _1121 == _2377;
    assign _1125 = _1123 & _1124;
    assign _1126 = _1125 & f_tx_last;
    assign _1127 = ~ _1126;
    assign _1121 = _981[61:58];
    always @* begin
        case (_1121)
        0:
            _1128 = _1127;
        1:
            _1128 = _851;
        2:
            _1128 = _855;
        3:
            _1128 = _859;
        4:
            _1128 = f_tx_empty;
        5:
            _1128 = _863;
        6:
            _1128 = f_flag6;
        7:
            _1128 = _880;
        8:
            _1128 = _885;
        9:
            _1128 = _888;
        10:
            _1128 = _891;
        11:
            _1128 = _894;
        12:
            _1128 = _899;
        13:
            _1128 = _902;
        14:
            _1128 = _913;
        default:
            _1128 = _916;
        endcase
    end
    assign _1129 = _1128 ^ _1124;
    assign _1116 = _981[57:42];
    assign _1118 = _1116 == _1414;
    assign _1106 = f_shadow1[105:90];
    assign _1104 = _260[105:90];
    assign _1103 = _483[105:90];
    assign _1101 = f_beat_r == _2541;
    assign _1102 = f_in_fetch & _1101;
    assign _1105 = _1102 ? _1104 : _1103;
    assign _1107 = _547 ? _1106 : _1105;
    assign _1108 = { gnd,
                     _1107 };
    assign _1109 = _1108 + _1089;
    always @(posedge _449) begin
        if (_447)
            _1112 <= _1498;
        else
            _1112 <= _1109;
    end
    assign _1113 = _1112 < _1029;
    assign _1114 = ~ _1113;
    assign _1096 = _981[41:26];
    assign _1098 = _1096 == _1543;
    assign _1089 = { _1475,
                     _1088 };
    assign _1039 = f_shadow1[89:74];
    assign _1034 = _260[89:74];
    assign _1033 = _483[89:74];
    assign _1031 = f_beat_r == _2541;
    assign _1032 = f_in_fetch & _1031;
    assign _1035 = _1032 ? _1034 : _1033;
    assign _1040 = _547 ? _1039 : _1035;
    assign _1041 = { gnd,
                     _1040 };
    assign _1090 = _1041 + _1089;
    always @(posedge _449) begin
        if (_447)
            _1093 <= _1498;
        else
            _1093 <= _1090;
    end
    assign _1029 = { gnd,
                     _1026 };
    assign _1094 = _1029 < _1093;
    assign _1095 = ~ _1094;
    assign _1099 = _1095 | _1098;
    assign _1115 = _1099 & _1114;
    assign _4973 = { _1432,
                     _4972 };
    assign _4967 = _534 + _6275;
    assign _4963 = _534 == _1414;
    assign _4964 = ~ _4963;
    assign _4965 = f_tick & _4964;
    assign _4968 = _4965 ? _4967 : _534;
    assign _4960 = f_a_rst[2:2];
    assign _4961 = f_act_en & _4960;
    assign _4974 = _4961 ? _4973 : _4968;
    assign _4976 = _2946 ? _1543 : _4974;
    assign _196 = _4976;
    always @(posedge _449) begin
        if (_447)
            _534 <= _1543;
        else
            _534 <= _196;
    end
    assign _1393 = _1363[0:0];
    assign _1395 = _1393 ? _797 : _1425;
    assign _1390 = _1363[1:1];
    assign _1392 = _1390 ? _771 : _1425;
    assign _1396 = _1392 < _1395;
    assign _1397 = _1396 ? _1395 : _1392;
    assign _1385 = _1363[2:2];
    assign _1387 = _1385 ? _743 : _1425;
    assign _1382 = _1363[3:3];
    assign _1384 = _1382 ? _717 : _1425;
    assign _1388 = _1384 < _1387;
    assign _1389 = _1388 ? _1387 : _1384;
    assign _1398 = _1389 < _1397;
    assign _1399 = _1398 ? _1397 : _1389;
    assign _1375 = _1363[4:4];
    assign _1377 = _1375 ? _687 : _1425;
    assign _1372 = _1363[5:5];
    assign _1374 = _1372 ? _661 : _1425;
    assign _1378 = _1374 < _1377;
    assign _1379 = _1378 ? _1377 : _1374;
    assign _1367 = _1363[6:6];
    assign _1369 = _1367 ? _633 : _1425;
    assign _4977 = f_pf_got[1:0];
    assign _4979 = _4977 == _3022;
    assign _4980 = f_pf_infl & _4979;
    assign _4981 = _4980 ? _260 : f_shadow3;
    assign _197 = _4981;
    always @(posedge _449) begin
        if (_447)
            f_shadow3 <= _476;
        else
            f_shadow3 <= _197;
    end
    assign _1361 = f_pf_infl ? _260 : f_shadow3;
    assign _1362 = _1361[39:32];
    assign _1353 = _260[39:32];
    assign _1352 = _477[39:32];
    assign _1350 = f_beat_r == _2542;
    assign _1351 = f_in_fetch & _1350;
    assign _1354 = _1351 ? _1353 : _1352;
    assign _1363 = _547 ? _1362 : _1354;
    assign _1364 = _1363[7:7];
    assign _1366 = _1364 ? _607 : _1425;
    assign _1370 = _1366 < _1369;
    assign _1371 = _1370 ? _1369 : _1366;
    assign _1380 = _1371 < _1379;
    assign _1381 = _1380 ? _1379 : _1371;
    assign _1400 = _1381 < _1399;
    assign _1401 = _1400 ? _1399 : _1381;
    always @(posedge _449) begin
        if (_447)
            f_adjage3 <= _1425;
        else
            f_adjage3 <= _1401;
    end
    assign _1246 = _1216[0:0];
    assign _1248 = _1246 ? _797 : _1425;
    assign _1243 = _1216[1:1];
    assign _1245 = _1243 ? _771 : _1425;
    assign _1249 = _1245 < _1248;
    assign _1250 = _1249 ? _1248 : _1245;
    assign _1238 = _1216[2:2];
    assign _1240 = _1238 ? _743 : _1425;
    assign _1235 = _1216[3:3];
    assign _1237 = _1235 ? _717 : _1425;
    assign _1241 = _1237 < _1240;
    assign _1242 = _1241 ? _1240 : _1237;
    assign _1251 = _1242 < _1250;
    assign _1252 = _1251 ? _1250 : _1242;
    assign _1228 = _1216[4:4];
    assign _1230 = _1228 ? _687 : _1425;
    assign _1225 = _1216[5:5];
    assign _1227 = _1225 ? _661 : _1425;
    assign _1231 = _1227 < _1230;
    assign _1232 = _1231 ? _1230 : _1227;
    assign _1220 = _1216[6:6];
    assign _1222 = _1220 ? _633 : _1425;
    assign _1215 = f_shadow2[55:48];
    assign _1213 = _260[55:48];
    assign _4982 = f_pf_got[1:0];
    assign _4984 = _4982 == _1585;
    assign _4985 = f_pf_infl & _4984;
    assign _4986 = _4985 ? _260 : f_shadow2;
    assign _198 = _4986;
    always @(posedge _449) begin
        if (_447)
            f_shadow2 <= _476;
        else
            f_shadow2 <= _198;
    end
    assign _4989 = f_beat_r == _2917;
    assign _4990 = _4989 ? _260 : _480;
    assign _4991 = _547 ? f_shadow2 : _4990;
    assign _4987 = _472 == _1584;
    assign _4992 = _4987 ? _4991 : _480;
    assign _199 = _4992;
    always @(posedge _449) begin
        if (_447)
            _480 <= _476;
        else
            _480 <= _199;
    end
    assign _1212 = _480[55:48];
    assign _1210 = f_beat_r == _2917;
    assign _1211 = f_in_fetch & _1210;
    assign _1214 = _1211 ? _1213 : _1212;
    assign _1216 = _547 ? _1215 : _1214;
    assign _1217 = _1216[7:7];
    assign _1219 = _1217 ? _607 : _1425;
    assign _1223 = _1219 < _1222;
    assign _1224 = _1223 ? _1222 : _1219;
    assign _1233 = _1224 < _1232;
    assign _1234 = _1233 ? _1232 : _1224;
    assign _1253 = _1234 < _1252;
    assign _1254 = _1253 ? _1252 : _1234;
    always @(posedge _449) begin
        if (_447)
            f_adjage2 <= _1425;
        else
            f_adjage2 <= _1254;
    end
    assign _1080 = _1050[0:0];
    assign _1082 = _1080 ? _797 : _1425;
    assign _1077 = _1050[1:1];
    assign _1079 = _1077 ? _771 : _1425;
    assign _1083 = _1079 < _1082;
    assign _1084 = _1083 ? _1082 : _1079;
    assign _1072 = _1050[2:2];
    assign _1074 = _1072 ? _743 : _1425;
    assign _1069 = _1050[3:3];
    assign _1071 = _1069 ? _717 : _1425;
    assign _1075 = _1071 < _1074;
    assign _1076 = _1075 ? _1074 : _1071;
    assign _1085 = _1076 < _1084;
    assign _1086 = _1085 ? _1084 : _1076;
    assign _1062 = _1050[4:4];
    assign _1064 = _1062 ? _687 : _1425;
    assign _1059 = _1050[5:5];
    assign _1061 = _1059 ? _661 : _1425;
    assign _1065 = _1061 < _1064;
    assign _1066 = _1065 ? _1064 : _1061;
    assign _1054 = _1050[6:6];
    assign _1056 = _1054 ? _633 : _1425;
    assign _1049 = f_shadow1[71:64];
    assign _1047 = _260[71:64];
    assign _4993 = f_pf_got[1:0];
    assign _4995 = _4993 == _1584;
    assign _4996 = f_pf_infl & _4995;
    assign _4997 = _4996 ? _260 : f_shadow1;
    assign _200 = _4997;
    always @(posedge _449) begin
        if (_447)
            f_shadow1 <= _476;
        else
            f_shadow1 <= _200;
    end
    assign _5000 = f_beat_r == _2541;
    assign _5001 = _5000 ? _260 : _483;
    assign _5002 = _547 ? f_shadow1 : _5001;
    assign _4998 = _472 == _1584;
    assign _5003 = _4998 ? _5002 : _483;
    assign _201 = _5003;
    always @(posedge _449) begin
        if (_447)
            _483 <= _476;
        else
            _483 <= _201;
    end
    assign _1046 = _483[71:64];
    assign _1044 = f_beat_r == _2541;
    assign _1045 = f_in_fetch & _1044;
    assign _1048 = _1045 ? _1047 : _1046;
    assign _1050 = _547 ? _1049 : _1048;
    assign _1051 = _1050[7:7];
    assign _1053 = _1051 ? _607 : _1425;
    assign _1057 = _1053 < _1056;
    assign _1058 = _1057 ? _1056 : _1053;
    assign _1067 = _1058 < _1066;
    assign _1068 = _1067 ? _1066 : _1058;
    assign _1087 = _1068 < _1086;
    assign _1088 = _1087 ? _1086 : _1068;
    always @(posedge _449) begin
        if (_447)
            f_adjage1 <= _1425;
        else
            f_adjage1 <= _1088;
    end
    assign _795 = { _3825,
                    f_tick };
    assign _792 = f_tage0 + _2572;
    assign _5005 = _472 == _1585;
    assign _5007 = _5005 ? _1425 : f_tage0;
    assign _5004 = _472 == _1584;
    assign _5008 = _5004 ? _796 : _5007;
    assign _202 = _5008;
    always @(posedge _449) begin
        if (_447)
            f_tage0 <= _1425;
        else
            f_tage0 <= _202;
    end
    assign _787 = f_tage0 == _2911;
    assign _788 = ~ _787;
    assign _782 = f_changed[0:0];
    assign _789 = _782 & _788;
    assign _790 = _789 & f_tick;
    assign _793 = _790 ? _792 : f_tage0;
    assign _779 = f_changed[0:0];
    assign _780 = ~ _779;
    assign _778 = f_chg_now[0:0];
    assign _781 = _778 & _780;
    assign _796 = _781 ? _795 : _793;
    assign _775 = f_changed_all[0:0];
    assign _776 = f_in_fetch & _775;
    assign _797 = _776 ? _796 : _1425;
    assign _773 = _568[0:0];
    assign _798 = _773 ? _797 : _1425;
    assign _769 = { _3825,
                    f_tick };
    assign _766 = f_tage1 + _2572;
    assign _5010 = _472 == _1585;
    assign _5012 = _5010 ? _1425 : f_tage1;
    assign _5009 = _472 == _1584;
    assign _5013 = _5009 ? _770 : _5012;
    assign _203 = _5013;
    always @(posedge _449) begin
        if (_447)
            f_tage1 <= _1425;
        else
            f_tage1 <= _203;
    end
    assign _761 = f_tage1 == _2911;
    assign _762 = ~ _761;
    assign _756 = f_changed[1:1];
    assign _763 = _756 & _762;
    assign _764 = _763 & f_tick;
    assign _767 = _764 ? _766 : f_tage1;
    assign _753 = f_changed[1:1];
    assign _754 = ~ _753;
    assign _752 = f_chg_now[1:1];
    assign _755 = _752 & _754;
    assign _770 = _755 ? _769 : _767;
    assign _749 = f_changed_all[1:1];
    assign _750 = f_in_fetch & _749;
    assign _771 = _750 ? _770 : _1425;
    assign _747 = _568[1:1];
    assign _772 = _747 ? _771 : _1425;
    assign _799 = _772 < _798;
    assign _800 = _799 ? _798 : _772;
    assign _741 = { _3825,
                    f_tick };
    assign _738 = f_tage2 + _2572;
    assign _5015 = _472 == _1585;
    assign _5017 = _5015 ? _1425 : f_tage2;
    assign _5014 = _472 == _1584;
    assign _5018 = _5014 ? _742 : _5017;
    assign _204 = _5018;
    always @(posedge _449) begin
        if (_447)
            f_tage2 <= _1425;
        else
            f_tage2 <= _204;
    end
    assign _733 = f_tage2 == _2911;
    assign _734 = ~ _733;
    assign _728 = f_changed[2:2];
    assign _735 = _728 & _734;
    assign _736 = _735 & f_tick;
    assign _739 = _736 ? _738 : f_tage2;
    assign _725 = f_changed[2:2];
    assign _726 = ~ _725;
    assign _724 = f_chg_now[2:2];
    assign _727 = _724 & _726;
    assign _742 = _727 ? _741 : _739;
    assign _721 = f_changed_all[2:2];
    assign _722 = f_in_fetch & _721;
    assign _743 = _722 ? _742 : _1425;
    assign _719 = _568[2:2];
    assign _744 = _719 ? _743 : _1425;
    assign _715 = { _3825,
                    f_tick };
    assign _712 = f_tage3 + _2572;
    assign _5020 = _472 == _1585;
    assign _5022 = _5020 ? _1425 : f_tage3;
    assign _5019 = _472 == _1584;
    assign _5023 = _5019 ? _716 : _5022;
    assign _205 = _5023;
    always @(posedge _449) begin
        if (_447)
            f_tage3 <= _1425;
        else
            f_tage3 <= _205;
    end
    assign _707 = f_tage3 == _2911;
    assign _708 = ~ _707;
    assign _702 = f_changed[3:3];
    assign _709 = _702 & _708;
    assign _710 = _709 & f_tick;
    assign _713 = _710 ? _712 : f_tage3;
    assign _699 = f_changed[3:3];
    assign _700 = ~ _699;
    assign _698 = f_chg_now[3:3];
    assign _701 = _698 & _700;
    assign _716 = _701 ? _715 : _713;
    assign _695 = f_changed_all[3:3];
    assign _696 = f_in_fetch & _695;
    assign _717 = _696 ? _716 : _1425;
    assign _693 = _568[3:3];
    assign _718 = _693 ? _717 : _1425;
    assign _745 = _718 < _744;
    assign _746 = _745 ? _744 : _718;
    assign _801 = _746 < _800;
    assign _802 = _801 ? _800 : _746;
    assign _685 = { _3825,
                    f_tick };
    assign _682 = f_tage4 + _2572;
    assign _5025 = _472 == _1585;
    assign _5027 = _5025 ? _1425 : f_tage4;
    assign _5024 = _472 == _1584;
    assign _5028 = _5024 ? _686 : _5027;
    assign _206 = _5028;
    always @(posedge _449) begin
        if (_447)
            f_tage4 <= _1425;
        else
            f_tage4 <= _206;
    end
    assign _677 = f_tage4 == _2911;
    assign _678 = ~ _677;
    assign _672 = f_changed[4:4];
    assign _679 = _672 & _678;
    assign _680 = _679 & f_tick;
    assign _683 = _680 ? _682 : f_tage4;
    assign _669 = f_changed[4:4];
    assign _670 = ~ _669;
    assign _668 = f_chg_now[4:4];
    assign _671 = _668 & _670;
    assign _686 = _671 ? _685 : _683;
    assign _665 = f_changed_all[4:4];
    assign _666 = f_in_fetch & _665;
    assign _687 = _666 ? _686 : _1425;
    assign _663 = _568[4:4];
    assign _688 = _663 ? _687 : _1425;
    assign _659 = { _3825,
                    f_tick };
    assign _656 = f_tage5 + _2572;
    assign _5030 = _472 == _1585;
    assign _5032 = _5030 ? _1425 : f_tage5;
    assign _5029 = _472 == _1584;
    assign _5033 = _5029 ? _660 : _5032;
    assign _207 = _5033;
    always @(posedge _449) begin
        if (_447)
            f_tage5 <= _1425;
        else
            f_tage5 <= _207;
    end
    assign _651 = f_tage5 == _2911;
    assign _652 = ~ _651;
    assign _646 = f_changed[5:5];
    assign _653 = _646 & _652;
    assign _654 = _653 & f_tick;
    assign _657 = _654 ? _656 : f_tage5;
    assign _643 = f_changed[5:5];
    assign _644 = ~ _643;
    assign _642 = f_chg_now[5:5];
    assign _645 = _642 & _644;
    assign _660 = _645 ? _659 : _657;
    assign _639 = f_changed_all[5:5];
    assign _640 = f_in_fetch & _639;
    assign _661 = _640 ? _660 : _1425;
    assign _637 = _568[5:5];
    assign _662 = _637 ? _661 : _1425;
    assign _689 = _662 < _688;
    assign _690 = _689 ? _688 : _662;
    assign _631 = { _3825,
                    f_tick };
    assign _628 = f_tage6 + _2572;
    assign _5035 = _472 == _1585;
    assign _5037 = _5035 ? _1425 : f_tage6;
    assign _5034 = _472 == _1584;
    assign _5038 = _5034 ? _632 : _5037;
    assign _208 = _5038;
    always @(posedge _449) begin
        if (_447)
            f_tage6 <= _1425;
        else
            f_tage6 <= _208;
    end
    assign _623 = f_tage6 == _2911;
    assign _624 = ~ _623;
    assign _618 = f_changed[6:6];
    assign _625 = _618 & _624;
    assign _626 = _625 & f_tick;
    assign _629 = _626 ? _628 : f_tage6;
    assign _615 = f_changed[6:6];
    assign _616 = ~ _615;
    assign _614 = f_chg_now[6:6];
    assign _617 = _614 & _616;
    assign _632 = _617 ? _631 : _629;
    assign _611 = f_changed_all[6:6];
    assign _612 = f_in_fetch & _611;
    assign _633 = _612 ? _632 : _1425;
    assign _609 = _568[6:6];
    assign _634 = _609 ? _633 : _1425;
    assign _605 = { _3825,
                    f_tick };
    assign _602 = f_tage7 + _2572;
    assign _5040 = _472 == _1585;
    assign _5042 = _5040 ? _1425 : f_tage7;
    assign _5039 = _472 == _1584;
    assign _5043 = _5039 ? _606 : _5042;
    assign _209 = _5043;
    always @(posedge _449) begin
        if (_447)
            f_tage7 <= _1425;
        else
            f_tage7 <= _209;
    end
    assign _583 = f_tage7 == _2911;
    assign _584 = ~ _583;
    assign _578 = f_changed[7:7];
    assign _585 = _578 & _584;
    assign _600 = _585 & f_tick;
    assign _603 = _600 ? _602 : f_tage7;
    assign _575 = f_changed[7:7];
    assign _576 = ~ _575;
    assign _574 = f_chg_now[7:7];
    assign _577 = _574 & _576;
    assign _606 = _577 ? _605 : _603;
    assign _571 = f_changed_all[7:7];
    assign _572 = f_in_fetch & _571;
    assign _607 = _572 ? _606 : _1425;
    assign _567 = f_shadow0[87:80];
    assign _565 = _260[87:80];
    assign _5050 = f_shadow0[63:0];
    assign _5049 = _486[63:0];
    assign _5051 = _2728 ? _5050 : _5049;
    assign _5048 = f_shadow0[127:64];
    assign _5052 = { _5048,
                     _5051 };
    assign _5046 = f_beat_r == _2572;
    assign _5047 = _5046 ? _260 : _486;
    assign _5053 = _547 ? _5052 : _5047;
    assign _5044 = _472 == _1584;
    assign _5054 = _5044 ? _5053 : _486;
    assign _210 = _5054;
    always @(posedge _449) begin
        if (_447)
            _486 <= _476;
        else
            _486 <= _210;
    end
    assign _564 = _486[87:80];
    assign _562 = f_beat_r == _2572;
    assign _563 = f_in_fetch & _562;
    assign _566 = _563 ? _565 : _564;
    assign _568 = _547 ? _567 : _566;
    assign _569 = _568[7:7];
    assign _608 = _569 ? _607 : _1425;
    assign _635 = _608 < _634;
    assign _636 = _635 ? _634 : _608;
    assign _691 = _636 < _690;
    assign _692 = _691 ? _690 : _636;
    assign _803 = _692 < _802;
    assign _804 = _803 ? _802 : _692;
    always @(posedge _449) begin
        if (_447)
            f_adjage0 <= _1425;
        else
            f_adjage0 <= _804;
    end
    always @* begin
        case (f_winner)
        0:
            _4970 = f_adjage0;
        1:
            _4970 = f_adjage1;
        2:
            _4970 = f_adjage2;
        default:
            _4970 = f_adjage3;
        endcase
    end
    assign _4972 = f_entry_now ? _1425 : _4970;
    assign _6223 = { _1432,
                     _4972 };
    assign _6220 = _531 + _6275;
    assign _6216 = _531 == _1414;
    assign _6217 = ~ _6216;
    assign _597 = 9'b111111111;
    assign _598 = _590 == _597;
    assign _595 = 6'b111111;
    assign _594 = _590[5:0];
    assign _596 = _594 == _595;
    assign _589 = 9'b000000000;
    assign _5055 = 9'b000000001;
    assign _5056 = _590 + _5055;
    assign _5058 = _2946 ? _589 : _5056;
    assign _211 = _5058;
    always @(posedge _449) begin
        if (_447)
            _590 <= _589;
        else
            _590 <= _211;
    end
    assign _591 = _590[2:0];
    assign _593 = _591 == _2911;
    assign _587 = _586[63:62];
    always @* begin
        case (_587)
        0:
            f_tick = vdd;
        1:
            f_tick = _593;
        2:
            f_tick = _596;
        default:
            f_tick = _598;
        endcase
    end
    assign _6218 = f_tick & _6217;
    assign _6221 = _6218 ? _6220 : _531;
    assign _5064 = f_pf_got + _2572;
    assign _5065 = f_pf_infl ? _5064 : f_pf_got;
    assign _5067 = _4169 ? _1425 : _5065;
    assign _5068 = _5062 ? _1425 : _5067;
    assign _212 = _5068;
    always @(posedge _449) begin
        if (_447)
            f_pf_got <= _1425;
        else
            f_pf_got <= _212;
    end
    assign _6208 = f_pf_got[1:0];
    assign _6210 = _6208 == _3825;
    assign _6197 = _1951 & f_fetch_rd;
    assign _2461 = f_pf_n[2:2];
    assign _2462 = ~ _2461;
    assign _2456 = ~ _2446;
    assign _2453 = f_pkt_tx_req1 | _2434;
    assign _2454 = ~ _2453;
    assign _2450 = f_pkt_tx_req0 | _2408;
    assign _2451 = ~ _2450;
    assign _6193 = f_pkt_gh & _5390;
    assign _6191 = f_pkt_g1 & _2434;
    assign _2404 = ~ _2403;
    assign _2399 = ~ _2398;
    assign _6173 = ~ _418;
    assign _6174 = _423 & _6173;
    assign _6175 = _6174 | _2220;
    assign _6178 = _6175 ? _1584 : _1585;
    assign _6166 = ~ _2242;
    assign _6167 = _2234 & _6166;
    assign _6168 = _885 | _6167;
    assign _6169 = _6168 | _6158;
    assign _6171 = _6169 ? _1585 : _6165;
    assign _6152 = g_run_0 + _2572;
    assign _6149 = g_run_0 + _2572;
    assign _6145 = vdd == g_last_0;
    assign _6143 = g_run_0 == _1425;
    assign _6144 = ~ _6143;
    assign _6146 = _6144 & _6145;
    assign _6150 = _6146 ? _6149 : _2572;
    assign _6141 = _400 == _1585;
    assign _6153 = _6141 ? _6152 : _6150;
    assign _6154 = _6153 == _222;
    assign _6135 = g_run_0 + _2572;
    assign _6131 = gnd == g_last_0;
    assign _6129 = g_run_0 == _1425;
    assign _6130 = ~ _6129;
    assign _6132 = _6130 & _6131;
    assign _6136 = _6132 ? _6135 : _2572;
    assign _6127 = _400 == _1585;
    assign _6138 = _6127 ? _1425 : _6136;
    assign _6139 = _6138 == _222;
    assign _6155 = _2562 ? _6154 : _6139;
    assign _6156 = _2176 & _6155;
    assign _6157 = ~ _6156;
    assign _6123 = g_left_0 == _4751;
    assign _6121 = g_left_0 == _1948;
    assign _6124 = _4804 ? _6123 : _6121;
    assign _6116 = g_cnt_0 + _6275;
    assign _6117 = _6116 == _2195;
    assign _6114 = g_cnt_0 == _2195;
    assign _6118 = _2197 ? _6117 : _6114;
    assign _6112 = ~ _2571;
    assign _6113 = _2173 & _6112;
    assign _6119 = _6113 & _6118;
    assign _6125 = _6119 & _6124;
    assign _6158 = _6125 & _6157;
    assign _6160 = _6158 ? _3022 : _6111;
    assign _6162 = _2571 ? _3825 : _6160;
    assign _6108 = _2242 ? _6106 : _3022;
    assign _6102 = _2020 & _2018;
    assign _6104 = _6102 ? _1585 : g_mode_0;
    assign _6106 = _2222 ? _1585 : _6104;
    assign _6109 = _2234 ? _6108 : _6106;
    assign _5099 = _2242 ? _5098 : _5071;
    assign _5100 = _2234 ? _5099 : _5071;
    assign _213 = _5100;
    always @(posedge _449) begin
        if (_447)
            _5071 <= _1417;
        else
            _5071 <= _213;
    end
    assign _5112 = ~ _5098;
    assign _5110 = ~ f_lane0_out;
    assign _5111 = _5098 ? f_lane0_out : _5110;
    always @* begin
        case (_414)
        0:
            _5113 = _5098;
        1:
            _5113 = _5111;
        2:
            _5113 = _5112;
        default:
            _5113 = _5098;
        endcase
    end
    assign _5114 = _2242 ? _5113 : _2868;
    assign _5115 = _2234 ? _5114 : f_lane0_out;
    assign _5107 = ~ _2233;
    assign _5104 = _414 == _1585;
    assign _5101 = ~ _423;
    assign _5102 = _1998 & _5101;
    assign _5105 = _5102 & _5104;
    assign _5106 = _5105 & _2172;
    assign _5108 = _5106 & _5107;
    assign _5116 = _5108 ? _5071 : _5115;
    assign _5118 = _2537 ? _2868 : _5116;
    assign _5120 = _2217 ? _2868 : _5118;
    assign _5122 = _2522 ? _2868 : _5120;
    assign _5124 = _2520 ? _2868 : _5122;
    assign _214 = _5124;
    always @(posedge _449) begin
        if (_447)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _214;
    end
    assign _2535 = _2011 == f_lane0_out;
    assign _2536 = ~ _2535;
    assign _2529 = _414 == _1585;
    assign _2530 = ~ _2529;
    assign _2526 = ~ _418;
    assign _216 = host_lane0_readback;
    assign _2523 = ~ _423;
    assign _2524 = _1998 & _2523;
    assign _2525 = _2524 & _216;
    assign _2527 = _2525 & _2526;
    assign _2531 = _2527 & _2530;
    assign _2532 = _2531 & _2172;
    assign _2537 = _2532 & _2536;
    assign _6111 = _2537 ? _3825 : _6109;
    assign _2150 = _2144 == _1543;
    assign _2147 = _2065 == _2144;
    assign _2138 = _412[15:2];
    assign _2139 = { _3825,
                     _2138 };
    assign _2135 = _412[15:1];
    assign _2136 = { _1417,
                     _2135 };
    assign _2140 = _2136 + _2139;
    assign _2132 = _412[15:1];
    assign _2133 = { _1417,
                     _2132 };
    assign _2130 = _423 & _2022;
    assign _2141 = _2130 ? _2140 : _2133;
    always @(posedge _449) begin
        if (_447)
            _2144 <= _1543;
        else
            _2144 <= _2141;
    end
    assign _2145 = g_ph_0 == _2144;
    assign _2129 = ~ _2128;
    assign _2146 = _2129 & _2145;
    assign _2121 = ~ g_hoff_0;
    assign _2098 = _2095[17:0];
    assign _2094 = 19'b0000000000000000000;
    assign _2092 = _2032 + _2034;
    always @(posedge _449) begin
        if (_447)
            _2095 <= _2094;
        else
            _2095 <= _2092;
    end
    assign _2096 = _2095[18:18];
    assign _2097 = ~ _2096;
    assign _2099 = { _2097,
                     _2098 };
    assign _2090 = _2082[17:0];
    assign _2088 = _2082[18:18];
    assign _2089 = ~ _2088;
    assign _2091 = { _2089,
                     _2090 };
    assign _2100 = _2091 < _2099;
    assign _2085 = _2082[17:0];
    assign _2080 = ~ _2060;
    assign _2079 = ~ _2078;
    assign _2081 = _2079 & _2080;
    assign _2075 = { gnd,
                     g_ph_0 };
    assign _2068 = g_ph_0 == _1543;
    assign _2069 = { _2068,
                     _2068 };
    assign _2070 = { _2069,
                     _2069 };
    assign _2071 = { _2070,
                     _2070 };
    assign _2072 = { _2071,
                     _2071 };
    assign _2073 = { _2072,
                     _2068 };
    assign _2066 = { gnd,
                     _2065 };
    assign _2074 = _2066 | _2073;
    assign _2059 = ~ _2058;
    assign _6098 = ~ g_hoff_0;
    assign _6095 = _2020 & _2018;
    assign _6096 = _6095 & _2022;
    assign _6097 = _6096 ? _2058 : g_hoff_0;
    assign _2124 = _2108 < g_ph_0;
    assign _2125 = ~ _2124;
    assign _2065 = g_ph_0 - _6275;
    assign _6081 = g_ph_0 + _6275;
    assign _6082 = _2128 ? _6081 : g_ph_0;
    assign _6083 = _2122 ? _2065 : _6082;
    assign _6085 = _2025 ? _1543 : _6083;
    assign _6087 = _6085 + _6275;
    assign _5156 = _5152 == _1498;
    assign _5148 = { gnd,
                     _412 };
    always @(posedge _449) begin
        if (_447)
            _5151 <= _1498;
        else
            _5151 <= _5148;
    end
    assign _5143 = 17'b00000000000000001;
    assign _5142 = { gnd,
                     _412 };
    assign _5144 = _5142 - _5143;
    always @(posedge _449) begin
        if (_447)
            _5147 <= _1498;
        else
            _5147 <= _5144;
    end
    assign _218 = host_lane0_div_frac;
    assign _5160 = { gnd,
                     _218 };
    assign _5162 = _5161[7:0];
    assign _5163 = _5158 ? _5162 : _5133;
    assign _5164 = _5130 ? _5163 : _5133;
    assign _5166 = _2522 ? _1593 : _5164;
    assign _219 = _5166;
    always @(posedge _449) begin
        if (_447)
            _5133 <= _1593;
        else
            _5133 <= _219;
    end
    assign _5159 = { gnd,
                     _5133 };
    assign _5161 = _5159 + _5160;
    assign _5167 = _5161[8:8];
    assign _5168 = _5158 ? _5167 : g_extra;
    assign _5169 = _5130 ? _5168 : g_extra;
    assign _5171 = _2522 ? _1417 : _5169;
    assign _220 = _5171;
    always @(posedge _449) begin
        if (_447)
            g_extra <= _1417;
        else
            g_extra <= _220;
    end
    assign _5152 = g_extra ? _5151 : _5147;
    assign _5138 = { gnd,
                     g_ph_0 };
    assign _5153 = _5138 == _5152;
    assign _5136 = ~ _2128;
    assign _5135 = ~ _2122;
    assign _5137 = _5135 & _5136;
    assign _5154 = _5137 & _5153;
    assign _5157 = _2025 ? _5156 : _5154;
    assign _5134 = ~ _418;
    assign _5158 = _5134 & _5157;
    assign _6089 = _5158 ? _1543 : _6087;
    assign _5129 = ~ _418;
    assign _6078 = ~ _2284;
    assign _6071 = _2403 ? _2868 : _2398;
    assign _2841 = ~ _2840;
    assign _2834 = g_bitpos_0 == _1425;
    assign _222 = host_lane0_stuff_len;
    assign _6060 = g_run_0 + _2572;
    assign _6061 = _2562 ? _6060 : _1425;
    assign _6056 = g_run_0 + _2572;
    assign _6052 = _2562 == g_last_0;
    assign _6050 = g_run_0 == _1425;
    assign _6051 = ~ _6050;
    assign _6053 = _6051 & _6052;
    assign _6057 = _6053 ? _6056 : _2572;
    assign _6048 = _400 == _1585;
    assign _6062 = _6048 ? _6061 : _6057;
    assign _6063 = _2571 ? _6046 : _6062;
    assign _6042 = g_run_0 + _2572;
    assign _6043 = _5098 ? _6042 : _1425;
    assign _6038 = g_run_0 + _2572;
    assign _6034 = _5098 == g_last_0;
    assign _6032 = g_run_0 == _1425;
    assign _6033 = ~ _6032;
    assign _6035 = _6033 & _6034;
    assign _6039 = _6035 ? _6038 : _2572;
    assign _6030 = _400 == _1585;
    assign _6044 = _6030 ? _6043 : _6039;
    assign _5187 = _5186 ? _5184 : g_lim;
    assign _5188 = g_len_cap ? _5187 : g_lim;
    assign _223 = _5188;
    always @(posedge _449) begin
        if (_447)
            g_lim <= _1593;
        else
            g_lim <= _223;
    end
    assign _2194 = { _1593,
                     g_lim };
    assign _225 = host_lane0_frame_bits;
    assign _4782 = g_sr[14:0];
    assign _4783 = { _4782,
                     _2562 };
    assign _5189 = _2182 ? _4783 : g_sr;
    assign _5190 = _2571 ? g_sr : _5189;
    assign _5191 = _2173 ? _5190 : g_sr;
    assign _5193 = _2522 ? _1543 : _5191;
    assign _226 = _5193;
    always @(posedge _449) begin
        if (_447)
            g_sr <= _1543;
        else
            g_sr <= _226;
    end
    assign _5179 = g_sr[3:0];
    assign _228 = host_lane0_len_max;
    assign _5180 = _228 < _5179;
    assign _5181 = _5180 ? _228 : _5179;
    assign _5183 = { _1417,
                     _5181,
                     _1425 };
    assign _5177 = { _3825,
                     _377 };
    assign _5184 = _5177 + _5183;
    assign _5185 = { _1593,
                     _5184 };
    assign _5186 = _5185 < _225;
    assign _5214 = _5186 ? _2868 : g_len_known;
    assign _5200 = g_cnt_0[5:0];
    assign _5201 = _5200 == _384;
    assign _5196 = g_cnt_0[15:6];
    assign _5198 = _5196 == _1429;
    assign _5194 = ~ _386;
    assign _230 = host_lane0_len_en;
    assign _5195 = _230 & _5194;
    assign _5199 = _5195 & _5198;
    assign _5202 = _5199 & _5201;
    assign _5204 = _5202 ? _2868 : g_len_cap;
    assign _5205 = _2197 ? _5204 : g_len_cap;
    assign _5206 = _2182 ? _5205 : g_len_cap;
    assign _5207 = _2571 ? g_len_cap : _5206;
    assign _5208 = _2173 ? _5207 : g_len_cap;
    assign _5210 = g_len_cap ? _1417 : _5208;
    assign _5212 = _2522 ? _1417 : _5210;
    assign _231 = _5212;
    always @(posedge _449) begin
        if (_447)
            g_len_cap <= _1417;
        else
            g_len_cap <= _231;
    end
    assign _5215 = g_len_cap ? _5214 : g_len_known;
    assign _5217 = _2522 ? _1417 : _5215;
    assign _232 = _5217;
    always @(posedge _449) begin
        if (_447)
            g_len_known <= _1417;
        else
            g_len_known <= _232;
    end
    assign _2195 = g_len_known ? _2194 : _225;
    assign _6022 = g_cnt_0 + _6275;
    assign _6023 = _2197 ? _6022 : _6020;
    assign _6024 = _2182 ? _6023 : _6020;
    assign _5997 = _2571 ? _5996 : _2562;
    assign _5095 = _5087[7:7];
    assign _5094 = _5087[6:6];
    assign _5093 = _5087[5:5];
    assign _5092 = _5087[4:4];
    assign _5091 = _5087[3:3];
    assign _5090 = _5087[2:2];
    assign _5089 = _5087[1:1];
    assign _5085 = _5077[7:7];
    assign _5084 = _5077[6:6];
    assign _5083 = _5077[5:5];
    assign _5082 = _5077[4:4];
    assign _5081 = _5077[3:3];
    assign _5080 = _5077[2:2];
    assign _5079 = _5077[1:1];
    assign _5226 = f_pkt_g0 & f_pkt_tx_req0;
    assign _5228 = _5225 ? _1417 : _5226;
    assign _5230 = _5223 ? _1417 : _5228;
    assign _233 = _5230;
    always @(posedge _449) begin
        if (_447)
            _2403 <= _1417;
        else
            _2403 <= _233;
    end
    assign _5234 = _2403 ? _2516 : _5233;
    assign _234 = _5234;
    always @(posedge _449) begin
        if (_447)
            _5233 <= _1593;
        else
            _5233 <= _234;
    end
    assign _235 = _5233;
    assign _5072 = ~ _423;
    assign _5073 = _425 & _5072;
    assign _5074 = _5073 ? _235 : _4489;
    assign _236 = _2398;
    assign _2839 = ~ _236;
    assign _5898 = _372 + _4751;
    assign _5896 = _372 - _4751;
    assign _5899 = _4294 ? _5898 : _5896;
    assign _2647 = _372 == _862;
    assign _4293 = ~ _2647;
    assign _4290 = ~ _370;
    assign _238 = host_tx_push;
    assign _4291 = _238 & _4290;
    assign _5892 = _5483 ? _2677 : _1417;
    assign _2678 = _352 & _366;
    assign _2679 = ~ _2678;
    assign _1920 = ~ g_rx_push;
    assign _1914 = g_bitpos + _2572;
    assign _1909 = ~ _1846;
    assign g_tx_bit = _1899 & _1907;
    assign _1910 = g_tx_bit & _1909;
    assign _1911 = _1910 & g_data_left;
    assign _1912 = _1871 | _1911;
    assign _1915 = _1912 ? _1914 : g_bitpos;
    assign _1917 = _1915 == _1425;
    assign _1918 = ~ _1917;
    assign _1883 = _1882 & _366;
    assign _1919 = _1883 & _1918;
    assign _1921 = _1919 & _1920;
    always @(posedge _449) begin
        if (_447)
            _1924 <= _1417;
        else
            _1924 <= _1921;
    end
    assign _1876 = g_bitpos == _2911;
    assign _1867 = g_cnt[5:0];
    assign _1868 = _1867 < _254;
    assign _1869 = ~ _1868;
    assign _1863 = g_cnt[15:6];
    assign _1865 = _1863 == _1429;
    assign _1866 = ~ _1865;
    assign _1870 = _1866 | _1869;
    assign _5880 = ~ _362;
    assign _5881 = _366 & _5880;
    assign _5882 = _5881 | _1885;
    assign _5885 = _5882 ? _1584 : _1585;
    assign _5873 = ~ _1907;
    assign _5874 = _1899 & _5873;
    assign _5875 = _899 | _5874;
    assign _5876 = _5875 | _5865;
    assign _5878 = _5876 ? _1585 : _5872;
    assign _5859 = g_run + _2572;
    assign _5856 = g_run + _2572;
    assign _5852 = vdd == g_last;
    assign _5850 = g_run == _1425;
    assign _5851 = ~ _5850;
    assign _5853 = _5851 & _5852;
    assign _5857 = _5853 ? _5856 : _2572;
    assign _5848 = _344 == _1585;
    assign _5860 = _5848 ? _5859 : _5857;
    assign _5861 = _5860 == _246;
    assign _5842 = g_run + _2572;
    assign _5838 = gnd == g_last;
    assign _5836 = g_run == _1425;
    assign _5837 = ~ _5836;
    assign _5839 = _5837 & _5838;
    assign _5843 = _5839 ? _5842 : _2572;
    assign _5834 = _344 == _1585;
    assign _5845 = _5834 ? _1425 : _5843;
    assign _5846 = _5845 == _246;
    assign _5862 = _2623 ? _5861 : _5846;
    assign _5863 = _1841 & _5862;
    assign _5864 = ~ _5863;
    assign _5830 = g_left == _4751;
    assign _5828 = g_left == _1948;
    assign _5831 = _4728 ? _5830 : _5828;
    assign _5823 = g_cnt + _6275;
    assign _5824 = _5823 == _1860;
    assign _5821 = g_cnt == _1860;
    assign _5825 = _1862 ? _5824 : _5821;
    assign _5819 = ~ _2632;
    assign _5820 = _1838 & _5819;
    assign _5826 = _5820 & _5825;
    assign _5832 = _5826 & _5831;
    assign _5865 = _5832 & _5864;
    assign _5867 = _5865 ? _3022 : _5818;
    assign _5869 = _2632 ? _3825 : _5867;
    assign _5815 = _1907 ? _5813 : _3022;
    assign _5809 = _1682 & _1680;
    assign _5811 = _5809 ? _1585 : g_mode;
    assign _5813 = _1887 ? _1585 : _5811;
    assign _5816 = _1899 ? _5815 : _5813;
    assign _5265 = _1907 ? _5264 : _5237;
    assign _5266 = _1899 ? _5265 : _5237;
    assign _239 = _5266;
    always @(posedge _449) begin
        if (_447)
            _5237 <= _1417;
        else
            _5237 <= _239;
    end
    assign _5278 = ~ _5264;
    assign _5276 = ~ f_lane1_out;
    assign _5277 = _5264 ? f_lane1_out : _5276;
    always @* begin
        case (_360)
        0:
            _5279 = _5264;
        1:
            _5279 = _5277;
        2:
            _5279 = _5278;
        default:
            _5279 = _5264;
        endcase
    end
    assign _5280 = _1907 ? _5279 : _2868;
    assign _5281 = _1899 ? _5280 : f_lane1_out;
    assign _5273 = ~ _1898;
    assign _5270 = _360 == _1585;
    assign _5267 = ~ _366;
    assign _5268 = _1660 & _5267;
    assign _5271 = _5268 & _5270;
    assign _5272 = _5271 & _1837;
    assign _5274 = _5272 & _5273;
    assign _5282 = _5274 ? _5237 : _5281;
    assign _5284 = _2598 ? _2868 : _5282;
    assign _5286 = _1882 ? _2868 : _5284;
    assign _5288 = _2583 ? _2868 : _5286;
    assign _5290 = _2581 ? _2868 : _5288;
    assign _240 = _5290;
    always @(posedge _449) begin
        if (_447)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _240;
    end
    assign _2596 = _1673 == f_lane1_out;
    assign _2597 = ~ _2596;
    assign _1815 = _1809 == _1543;
    assign _1812 = _1730 == _1809;
    assign _1803 = _356[15:2];
    assign _1804 = { _3825,
                     _1803 };
    assign _1800 = _356[15:1];
    assign _1801 = { _1417,
                     _1800 };
    assign _1805 = _1801 + _1804;
    assign _1797 = _356[15:1];
    assign _1798 = { _1417,
                     _1797 };
    assign _1795 = _366 & _1684;
    assign _1806 = _1795 ? _1805 : _1798;
    always @(posedge _449) begin
        if (_447)
            _1809 <= _1543;
        else
            _1809 <= _1806;
    end
    assign _1810 = g_ph == _1809;
    assign _1794 = ~ _1793;
    assign _1811 = _1794 & _1810;
    assign _1786 = ~ g_hoff;
    assign _1763 = _1760[17:0];
    assign _1757 = _1694 + _1696;
    always @(posedge _449) begin
        if (_447)
            _1760 <= _2094;
        else
            _1760 <= _1757;
    end
    assign _1761 = _1760[18:18];
    assign _1762 = ~ _1761;
    assign _1764 = { _1762,
                     _1763 };
    assign _1755 = _1747[17:0];
    assign _1753 = _1747[18:18];
    assign _1754 = ~ _1753;
    assign _1756 = { _1754,
                     _1755 };
    assign _1765 = _1756 < _1764;
    assign _1750 = _1747[17:0];
    assign _1745 = ~ _1725;
    assign _1744 = ~ _1743;
    assign _1746 = _1744 & _1745;
    assign _1740 = { gnd,
                     g_ph };
    assign _1733 = g_ph == _1543;
    assign _1734 = { _1733,
                     _1733 };
    assign _1735 = { _1734,
                     _1734 };
    assign _1736 = { _1735,
                     _1735 };
    assign _1737 = { _1736,
                     _1736 };
    assign _1738 = { _1737,
                     _1733 };
    assign _1731 = { gnd,
                     _1730 };
    assign _1739 = _1731 | _1738;
    assign _1724 = ~ _1723;
    assign _5805 = ~ g_hoff;
    assign _5802 = _1682 & _1680;
    assign _5803 = _5802 & _1684;
    assign _5804 = _5803 ? _1723 : g_hoff;
    assign _1789 = _1773 < g_ph;
    assign _1790 = ~ _1789;
    assign _1730 = g_ph - _6275;
    assign _5788 = g_ph + _6275;
    assign _5789 = _1793 ? _5788 : g_ph;
    assign _5790 = _1787 ? _1730 : _5789;
    assign _5792 = _1687 ? _1543 : _5790;
    assign _5794 = _5792 + _6275;
    assign _5322 = _5318 == _1498;
    assign _5314 = { gnd,
                     _356 };
    always @(posedge _449) begin
        if (_447)
            _5317 <= _1498;
        else
            _5317 <= _5314;
    end
    assign _5308 = { gnd,
                     _356 };
    assign _5310 = _5308 - _5143;
    always @(posedge _449) begin
        if (_447)
            _5313 <= _1498;
        else
            _5313 <= _5310;
    end
    assign _242 = host_lane1_div_frac;
    assign _5326 = { gnd,
                     _242 };
    assign _5328 = _5327[7:0];
    assign _5329 = _5324 ? _5328 : _5299;
    assign _5330 = _5296 ? _5329 : _5299;
    assign _5332 = _2583 ? _1593 : _5330;
    assign _243 = _5332;
    always @(posedge _449) begin
        if (_447)
            _5299 <= _1593;
        else
            _5299 <= _243;
    end
    assign _5325 = { gnd,
                     _5299 };
    assign _5327 = _5325 + _5326;
    assign _5333 = _5327[8:8];
    assign _5334 = _5324 ? _5333 : g_extra_0;
    assign _5335 = _5296 ? _5334 : g_extra_0;
    assign _5337 = _2583 ? _1417 : _5335;
    assign _244 = _5337;
    always @(posedge _449) begin
        if (_447)
            g_extra_0 <= _1417;
        else
            g_extra_0 <= _244;
    end
    assign _5318 = g_extra_0 ? _5317 : _5313;
    assign _5304 = { gnd,
                     g_ph };
    assign _5319 = _5304 == _5318;
    assign _5302 = ~ _1793;
    assign _5301 = ~ _1787;
    assign _5303 = _5301 & _5302;
    assign _5320 = _5303 & _5319;
    assign _5323 = _1687 ? _5322 : _5320;
    assign _5300 = ~ _362;
    assign _5324 = _5300 & _5323;
    assign _5796 = _5324 ? _1543 : _5794;
    assign _5295 = ~ _362;
    assign _5785 = ~ _1988;
    assign _5778 = _2429 ? _2868 : _2424;
    assign _2857 = ~ _2856;
    assign _2850 = g_bitpos == _1425;
    assign _246 = host_lane1_stuff_len;
    assign _5767 = g_run + _2572;
    assign _5768 = _2623 ? _5767 : _1425;
    assign _5763 = g_run + _2572;
    assign _5759 = _2623 == g_last;
    assign _5757 = g_run == _1425;
    assign _5758 = ~ _5757;
    assign _5760 = _5758 & _5759;
    assign _5764 = _5760 ? _5763 : _2572;
    assign _5755 = _344 == _1585;
    assign _5769 = _5755 ? _5768 : _5764;
    assign _5770 = _2632 ? _5753 : _5769;
    assign _5749 = g_run + _2572;
    assign _5750 = _5264 ? _5749 : _1425;
    assign _5745 = g_run + _2572;
    assign _5741 = _5264 == g_last;
    assign _5739 = g_run == _1425;
    assign _5740 = ~ _5739;
    assign _5742 = _5740 & _5741;
    assign _5746 = _5742 ? _5745 : _2572;
    assign _5737 = _344 == _1585;
    assign _5751 = _5737 ? _5750 : _5746;
    assign _5353 = _5352 ? _5350 : g_lim_0;
    assign _5354 = g_len_cap_0 ? _5353 : g_lim_0;
    assign _247 = _5354;
    always @(posedge _449) begin
        if (_447)
            g_lim_0 <= _1593;
        else
            g_lim_0 <= _247;
    end
    assign _1859 = { _1593,
                     g_lim_0 };
    assign _249 = host_lane1_frame_bits;
    assign _4706 = g_sr_0[14:0];
    assign _4707 = { _4706,
                     _2623 };
    assign _5355 = _1847 ? _4707 : g_sr_0;
    assign _5356 = _2632 ? g_sr_0 : _5355;
    assign _5357 = _1838 ? _5356 : g_sr_0;
    assign _5359 = _2583 ? _1543 : _5357;
    assign _250 = _5359;
    always @(posedge _449) begin
        if (_447)
            g_sr_0 <= _1543;
        else
            g_sr_0 <= _250;
    end
    assign _5345 = g_sr_0[3:0];
    assign _252 = host_lane1_len_max;
    assign _5346 = _252 < _5345;
    assign _5347 = _5346 ? _252 : _5345;
    assign _5349 = { _1417,
                     _5347,
                     _1425 };
    assign _254 = host_lane1_skip;
    assign _5343 = { _3825,
                     _254 };
    assign _5350 = _5343 + _5349;
    assign _5351 = { _1593,
                     _5350 };
    assign _5352 = _5351 < _249;
    assign _5380 = _5352 ? _2868 : g_len_known_0;
    assign _5366 = g_cnt[5:0];
    assign _5367 = _5366 == _328;
    assign _5362 = g_cnt[15:6];
    assign _5364 = _5362 == _1429;
    assign _5360 = ~ _330;
    assign _256 = host_lane1_len_en;
    assign _5361 = _256 & _5360;
    assign _5365 = _5361 & _5364;
    assign _5368 = _5365 & _5367;
    assign _5370 = _5368 ? _2868 : g_len_cap_0;
    assign _5371 = _1862 ? _5370 : g_len_cap_0;
    assign _5372 = _1847 ? _5371 : g_len_cap_0;
    assign _5373 = _2632 ? g_len_cap_0 : _5372;
    assign _5374 = _1838 ? _5373 : g_len_cap_0;
    assign _5376 = g_len_cap_0 ? _1417 : _5374;
    assign _5378 = _2583 ? _1417 : _5376;
    assign _257 = _5378;
    always @(posedge _449) begin
        if (_447)
            g_len_cap_0 <= _1417;
        else
            g_len_cap_0 <= _257;
    end
    assign _5381 = g_len_cap_0 ? _5380 : g_len_known_0;
    assign _5383 = _2583 ? _1417 : _5381;
    assign _258 = _5383;
    always @(posedge _449) begin
        if (_447)
            g_len_known_0 <= _1417;
        else
            g_len_known_0 <= _258;
    end
    assign _1860 = g_len_known_0 ? _1859 : _249;
    assign _5729 = g_cnt + _6275;
    assign _5730 = _1862 ? _5729 : _5727;
    assign _5731 = _1847 ? _5730 : _5727;
    assign _5704 = _2632 ? _5703 : _2623;
    assign _5261 = _5253[7:7];
    assign _5260 = _5253[6:6];
    assign _5259 = _5253[5:5];
    assign _5258 = _5253[4:4];
    assign _5257 = _5253[3:3];
    assign _5256 = _5253[2:2];
    assign _5255 = _5253[1:1];
    assign _5251 = _5243[7:7];
    assign _5250 = _5243[6:6];
    assign _5249 = _5243[5:5];
    assign _5248 = _5243[4:4];
    assign _5247 = _5243[3:3];
    assign _5246 = _5243[2:2];
    assign _5245 = _5243[1:1];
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
        case (_1970)
        0:
            _2299 = f_pkt_wa0;
        1:
            _2299 = f_pkt_wa1;
        2:
            _2299 = _2298;
        default:
            _2299 = _2298;
        endcase
    end
    assign _2468 = f_pkt_addr0[11:0];
    assign _5384 = f_pkt_addr0[11:0];
    assign _5385 = f_pkt_acc0 ? _5384 : f_pkt_wa0;
    assign _261 = _5385;
    always @(posedge _449) begin
        if (_447)
            f_pkt_wa0 <= _1600;
        else
            f_pkt_wa0 <= _261;
    end
    assign _2469 = f_pkt_tx_req0 ? _2468 : f_pkt_wa0;
    assign _2465 = f_pkt_addr1[11:0];
    assign _5386 = f_pkt_addr1[11:0];
    assign _5387 = f_pkt_acc1 ? _5386 : f_pkt_wa1;
    assign _262 = _5387;
    always @(posedge _449) begin
        if (_447)
            f_pkt_wa1 <= _1600;
        else
            f_pkt_wa1 <= _262;
    end
    assign _2466 = f_pkt_tx_req1 ? _2465 : f_pkt_wa1;
    assign _1650 = ~ f_sweeping;
    assign _264 = host_pkt_addr;
    assign _1638 = { gnd,
                     _264 };
    assign _1644 = _1638 < _1643;
    assign _1645 = _267 & _1644;
    assign _5391 = ~ _5390;
    assign _5392 = f_pkt_gh & _5391;
    assign _265 = _5392;
    always @(posedge _449) begin
        if (_447)
            _2493 <= _1417;
        else
            _2493 <= _265;
    end
    assign _5398 = _1970 == _1585;
    assign _5399 = f_rmw_go & _5398;
    assign _267 = host_pkt_we;
    assign _5393 = _1651 ? _267 : _5390;
    assign _268 = _5393;
    always @(posedge _449) begin
        if (_447)
            _5390 <= _1417;
        else
            _5390 <= _268;
    end
    assign _5395 = ~ _5390;
    assign _2441 = f_pkt_tx_req1 | _2434;
    assign _2442 = ~ _2441;
    assign _2438 = f_pkt_tx_req0 | _2408;
    assign _2439 = ~ _2438;
    assign _2440 = _2387 & _2439;
    assign _2443 = _2440 & _2442;
    assign f_pkt_gh = _2443 & _2446;
    assign _5396 = f_pkt_gh & _5395;
    assign _5400 = _5396 | _5399;
    assign _5402 = _5400 ? _1417 : _2446;
    assign _5404 = _1651 ? _2868 : _5402;
    assign _5406 = f_spec_we ? _1417 : _5404;
    assign _269 = _5406;
    always @(posedge _449) begin
        if (_447)
            _2446 <= _1417;
        else
            _2446 <= _269;
    end
    assign _5407 = _2446 | _2493;
    assign _270 = _5407;
    assign _1646 = _270 | _1645;
    assign _1647 = _272 & _1646;
    assign _1648 = ~ _1647;
    assign _272 = host_pkt_req;
    assign _1649 = _272 & _1648;
    assign _1651 = _1649 & _1650;
    assign _5408 = _1651 ? _264 : _2298;
    assign _273 = _5408;
    always @(posedge _449) begin
        if (_447)
            _2298 <= _1600;
        else
            _2298 <= _273;
    end
    assign _2467 = f_pkt_g1 ? _2466 : _2298;
    assign _2470 = f_pkt_g0 ? _2469 : _2467;
    assign _2471 = f_rmw_go ? _2299 : _2470;
    assign _5409 = _2471[3:0];
    assign _274 = _5409;
    always @(posedge _449) begin
        if (_447)
            _2499 <= _2377;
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
    assign _2433 = _352 & _366;
    assign _2434 = _2433 & f_pkt_wv1;
    assign _1986 = f_pkt_addr1 < _1643;
    assign _1987 = ~ _1986;
    assign _1981 = { gnd,
                     _1978 };
    assign _276 = host_pkt1_start;
    assign _1980 = { gnd,
                     _276 };
    assign f_pkt_addr1 = _1980 + _1981;
    assign _1983 = f_pkt_addr1[12:12];
    assign _1984 = ~ _1983;
    assign _278 = host_pkt1_len;
    assign _5422 = 12'b000000000001;
    assign _5423 = _1978 + _5422;
    assign _5420 = _1978 + _5422;
    assign _5418 = f_pkt_g1 & f_pkt_tx_req1;
    assign _5421 = _5418 ? _5420 : _1978;
    assign _1972 = _1970 == _1584;
    assign f_pkt_wr1 = f_rmw_go & _1972;
    assign _5411 = f_pkt_wr1 ? _1417 : f_pkt_wv1;
    assign _5413 = f_pkt_acc1 ? _2868 : _5411;
    assign _5415 = f_spec_we ? _1417 : _5413;
    assign _279 = _5415;
    always @(posedge _449) begin
        if (_447)
            f_pkt_wv1 <= _1417;
        else
            f_pkt_wv1 <= _279;
    end
    assign _1931 = ~ f_pkt_wv1;
    assign _1974 = _1931 | f_pkt_wr1;
    assign _1926 = _352 & _366;
    assign f_pkt_push1 = _1925 & _1926;
    assign _1975 = f_pkt_push1 & _1974;
    assign f_pkt_acc1 = _1975 & _1988;
    assign _5424 = f_pkt_acc1 ? _5423 : _5421;
    assign _5426 = _5417 ? _1600 : _5424;
    assign _280 = _5426;
    always @(posedge _449) begin
        if (_447)
            _1978 <= _1600;
        else
            _1978 <= _280;
    end
    assign _1979 = _1978 < _278;
    assign _1985 = _1979 & _1984;
    assign _1988 = _1985 & _1987;
    assign _2430 = ~ _2429;
    assign _2425 = ~ _2424;
    assign _2420 = _1682 | _1660;
    assign _5434 = _5417 ? _2868 : _2418;
    assign _5436 = _5432 ? _1417 : _5434;
    assign _281 = _5436;
    always @(posedge _449) begin
        if (_447)
            _2418 <= _1417;
        else
            _2418 <= _281;
    end
    assign _2414 = ~ _366;
    assign _2415 = _352 & _2414;
    assign _2419 = _2415 & _2418;
    assign _2421 = _2419 & _2420;
    assign _2426 = _2421 & _2425;
    assign _2431 = _2426 & _2430;
    assign f_pkt_tx_req1 = _2431 & _1988;
    assign _2435 = f_pkt_tx_req1 | _2434;
    assign _5460 = f_pkt_wr0 ? _1417 : f_pkt_wv0;
    assign _1640 = 7'b1000000;
    assign _5440 = _1640 < _283;
    assign _283 = host_spec_locs;
    assign _5438 = _283 == _1580;
    assign _5441 = _5438 | _5440;
    assign _5443 = _5441 ? _1640 : _283;
    assign _5444 = f_spec_we ? _5443 : _1641;
    assign _284 = _5444;
    always @(posedge _449) begin
        if (_447)
            _1641 <= _1640;
        else
            _1641 <= _284;
    end
    assign _1643 = { _1641,
                     _1948 };
    assign _2282 = f_pkt_addr0 < _1643;
    assign _2283 = ~ _2282;
    assign _2277 = { gnd,
                     _2274 };
    assign _286 = host_pkt0_start;
    assign _2276 = { gnd,
                     _286 };
    assign f_pkt_addr0 = _2276 + _2277;
    assign _2279 = f_pkt_addr0[12:12];
    assign _2280 = ~ _2279;
    assign _288 = host_pkt0_len;
    assign _5450 = _2274 + _5422;
    assign _5447 = _2274 + _5422;
    assign _5445 = f_pkt_g0 & f_pkt_tx_req0;
    assign _5448 = _5445 ? _5447 : _2274;
    assign _5451 = f_pkt_acc0 ? _5450 : _5448;
    assign _5453 = _5225 ? _1600 : _5451;
    assign _289 = _5453;
    always @(posedge _449) begin
        if (_447)
            _2274 <= _1600;
        else
            _2274 <= _289;
    end
    assign _2275 = _2274 < _288;
    assign _2281 = _2275 & _2280;
    assign _2284 = _2281 & _2283;
    assign _5456 = f_pkt_g1 ? _1584 : _1585;
    assign _5458 = f_pkt_g0 ? _3825 : _5456;
    assign _290 = _5458;
    always @(posedge _449) begin
        if (_447)
            _1970 <= _3825;
        else
            _1970 <= _290;
    end
    assign _2268 = _1970 == _3825;
    assign _1966 = ~ _1965;
    assign f_rmw_go = _1934 & _1966;
    assign f_pkt_wr0 = f_rmw_go & _2268;
    assign _2266 = ~ f_pkt_wv0;
    assign _2270 = _2266 | f_pkt_wr0;
    assign _2261 = _425 & _423;
    assign f_pkt_push0 = _2260 & _2261;
    assign _2271 = f_pkt_push0 & _2270;
    assign f_pkt_acc0 = _2271 & _2284;
    assign _5462 = f_pkt_acc0 ? _2868 : _5460;
    assign _5464 = f_spec_we ? _1417 : _5462;
    assign _291 = _5464;
    always @(posedge _449) begin
        if (_447)
            f_pkt_wv0 <= _1417;
        else
            f_pkt_wv0 <= _291;
    end
    assign _2407 = _425 & _423;
    assign _2408 = _2407 & f_pkt_wv0;
    assign _2411 = f_pkt_tx_req0 | _2408;
    assign _2412 = ~ _2411;
    assign _2413 = _2387 & _2412;
    assign f_pkt_g1 = _2413 & _2435;
    assign _5465 = f_pkt_g1 & f_pkt_tx_req1;
    assign _5467 = _5417 ? _1417 : _5465;
    assign _5469 = _5432 ? _1417 : _5467;
    assign _292 = _5469;
    always @(posedge _449) begin
        if (_447)
            _2429 <= _1417;
        else
            _2429 <= _292;
    end
    assign _5473 = _2429 ? _2516 : _5472;
    assign _293 = _5473;
    always @(posedge _449) begin
        if (_447)
            _5472 <= _1593;
        else
            _5472 <= _293;
    end
    assign _294 = _5472;
    assign _4485 = _4297 == _3817;
    assign _4486 = _4294 & _4485;
    always @(posedge _449) begin
        if (_447)
            _4487 <= _589;
        else
            if (_4486)
                _4487 <= _4287;
    end
    assign _4479 = _4297 == _3811;
    assign _4480 = _4294 & _4479;
    always @(posedge _449) begin
        if (_447)
            _4481 <= _589;
        else
            if (_4480)
                _4481 <= _4287;
    end
    assign _4473 = _4297 == _3805;
    assign _4474 = _4294 & _4473;
    always @(posedge _449) begin
        if (_447)
            _4475 <= _589;
        else
            if (_4474)
                _4475 <= _4287;
    end
    assign _4467 = _4297 == _3799;
    assign _4468 = _4294 & _4467;
    always @(posedge _449) begin
        if (_447)
            _4469 <= _589;
        else
            if (_4468)
                _4469 <= _4287;
    end
    assign _4461 = _4297 == _3793;
    assign _4462 = _4294 & _4461;
    always @(posedge _449) begin
        if (_447)
            _4463 <= _589;
        else
            if (_4462)
                _4463 <= _4287;
    end
    assign _4455 = _4297 == _3787;
    assign _4456 = _4294 & _4455;
    always @(posedge _449) begin
        if (_447)
            _4457 <= _589;
        else
            if (_4456)
                _4457 <= _4287;
    end
    assign _4449 = _4297 == _3781;
    assign _4450 = _4294 & _4449;
    always @(posedge _449) begin
        if (_447)
            _4451 <= _589;
        else
            if (_4450)
                _4451 <= _4287;
    end
    assign _4443 = _4297 == _3775;
    assign _4444 = _4294 & _4443;
    always @(posedge _449) begin
        if (_447)
            _4445 <= _589;
        else
            if (_4444)
                _4445 <= _4287;
    end
    assign _4437 = _4297 == _3769;
    assign _4438 = _4294 & _4437;
    always @(posedge _449) begin
        if (_447)
            _4439 <= _589;
        else
            if (_4438)
                _4439 <= _4287;
    end
    assign _4431 = _4297 == _3763;
    assign _4432 = _4294 & _4431;
    always @(posedge _449) begin
        if (_447)
            _4433 <= _589;
        else
            if (_4432)
                _4433 <= _4287;
    end
    assign _4425 = _4297 == _3757;
    assign _4426 = _4294 & _4425;
    always @(posedge _449) begin
        if (_447)
            _4427 <= _589;
        else
            if (_4426)
                _4427 <= _4287;
    end
    assign _4419 = _4297 == _3751;
    assign _4420 = _4294 & _4419;
    always @(posedge _449) begin
        if (_447)
            _4421 <= _589;
        else
            if (_4420)
                _4421 <= _4287;
    end
    assign _4413 = _4297 == _3745;
    assign _4414 = _4294 & _4413;
    always @(posedge _449) begin
        if (_447)
            _4415 <= _589;
        else
            if (_4414)
                _4415 <= _4287;
    end
    assign _4407 = _4297 == _3739;
    assign _4408 = _4294 & _4407;
    always @(posedge _449) begin
        if (_447)
            _4409 <= _589;
        else
            if (_4408)
                _4409 <= _4287;
    end
    assign _4401 = _4297 == _3733;
    assign _4402 = _4294 & _4401;
    always @(posedge _449) begin
        if (_447)
            _4403 <= _589;
        else
            if (_4402)
                _4403 <= _4287;
    end
    assign _4395 = _4297 == _3727;
    assign _4396 = _4294 & _4395;
    always @(posedge _449) begin
        if (_447)
            _4397 <= _589;
        else
            if (_4396)
                _4397 <= _4287;
    end
    assign _4389 = _4297 == _3721;
    assign _4390 = _4294 & _4389;
    always @(posedge _449) begin
        if (_447)
            _4391 <= _589;
        else
            if (_4390)
                _4391 <= _4287;
    end
    assign _4383 = _4297 == _3715;
    assign _4384 = _4294 & _4383;
    always @(posedge _449) begin
        if (_447)
            _4385 <= _589;
        else
            if (_4384)
                _4385 <= _4287;
    end
    assign _4377 = _4297 == _3709;
    assign _4378 = _4294 & _4377;
    always @(posedge _449) begin
        if (_447)
            _4379 <= _589;
        else
            if (_4378)
                _4379 <= _4287;
    end
    assign _4371 = _4297 == _3703;
    assign _4372 = _4294 & _4371;
    always @(posedge _449) begin
        if (_447)
            _4373 <= _589;
        else
            if (_4372)
                _4373 <= _4287;
    end
    assign _4365 = _4297 == _3697;
    assign _4366 = _4294 & _4365;
    always @(posedge _449) begin
        if (_447)
            _4367 <= _589;
        else
            if (_4366)
                _4367 <= _4287;
    end
    assign _4359 = _4297 == _3691;
    assign _4360 = _4294 & _4359;
    always @(posedge _449) begin
        if (_447)
            _4361 <= _589;
        else
            if (_4360)
                _4361 <= _4287;
    end
    assign _4353 = _4297 == _3685;
    assign _4354 = _4294 & _4353;
    always @(posedge _449) begin
        if (_447)
            _4355 <= _589;
        else
            if (_4354)
                _4355 <= _4287;
    end
    assign _4347 = _4297 == _3679;
    assign _4348 = _4294 & _4347;
    always @(posedge _449) begin
        if (_447)
            _4349 <= _589;
        else
            if (_4348)
                _4349 <= _4287;
    end
    assign _4341 = _4297 == _3673;
    assign _4342 = _4294 & _4341;
    always @(posedge _449) begin
        if (_447)
            _4343 <= _589;
        else
            if (_4342)
                _4343 <= _4287;
    end
    assign _4335 = _4297 == _3667;
    assign _4336 = _4294 & _4335;
    always @(posedge _449) begin
        if (_447)
            _4337 <= _589;
        else
            if (_4336)
                _4337 <= _4287;
    end
    assign _4329 = _4297 == _3661;
    assign _4330 = _4294 & _4329;
    always @(posedge _449) begin
        if (_447)
            _4331 <= _589;
        else
            if (_4330)
                _4331 <= _4287;
    end
    assign _4323 = _4297 == _3655;
    assign _4324 = _4294 & _4323;
    always @(posedge _449) begin
        if (_447)
            _4325 <= _589;
        else
            if (_4324)
                _4325 <= _4287;
    end
    assign _4317 = _4297 == _3649;
    assign _4318 = _4294 & _4317;
    always @(posedge _449) begin
        if (_447)
            _4319 <= _589;
        else
            if (_4318)
                _4319 <= _4287;
    end
    assign _4311 = _4297 == _3643;
    assign _4312 = _4294 & _4311;
    always @(posedge _449) begin
        if (_447)
            _4313 <= _589;
        else
            if (_4312)
                _4313 <= _4287;
    end
    assign _4305 = _4297 == _3035;
    assign _4306 = _4294 & _4305;
    always @(posedge _449) begin
        if (_447)
            _4307 <= _589;
        else
            if (_4306)
                _4307 <= _4287;
    end
    assign _5475 = _4297 + _3035;
    assign _5476 = _4294 ? _5475 : _4297;
    assign _295 = _5476;
    always @(posedge _449) begin
        if (_447)
            _4297 <= _3033;
        else
            _4297 <= _295;
    end
    assign _4299 = _4297 == _3033;
    assign _4300 = _4294 & _4299;
    assign _5483 = _2677 & _2680;
    assign _5484 = _5483 ? g_byte : _5481;
    assign _5482 = _5478 ? g_byte : _5481;
    assign _5485 = _2684 ? _5484 : _5482;
    assign _296 = _5485;
    always @(posedge _449) begin
        if (_447)
            _5481 <= _1593;
        else
            _5481 <= _296;
    end
    assign _5601 = _2677 ? _5481 : g_byte;
    assign _5493 = _5492 ? f_eng_d : _5490;
    assign _5491 = _5487 ? f_eng_d : _5490;
    assign _5494 = _2767 ? _5493 : _5491;
    assign _5495 = _308 ? _5490 : _5494;
    assign _297 = _5495;
    always @(posedge _449) begin
        if (_447)
            _5490 <= _1593;
        else
            _5490 <= _297;
    end
    assign _4273 = f_rx_sr[0:0];
    assign _4275 = { _4273,
                     _1580 };
    assign _4271 = f_rx_sr[7:7];
    assign _4272 = { _1580,
                     _4271 };
    assign _4276 = f_rx_msb ? _4275 : _4272;
    assign _4266 = f_rx_sr[1:0];
    assign _4268 = { _4266,
                     _1948 };
    assign _4264 = f_rx_sr[7:6];
    assign _4265 = { _1948,
                     _4264 };
    assign _4269 = f_rx_msb ? _4268 : _4265;
    assign _4259 = f_rx_sr[2:0];
    assign _4261 = { _4259,
                     _3033 };
    assign _4257 = f_rx_sr[7:5];
    assign _4258 = { _3033,
                     _4257 };
    assign _4262 = f_rx_msb ? _4261 : _4258;
    assign _4252 = f_rx_sr[3:0];
    assign _4254 = { _4252,
                     _2377 };
    assign _4250 = f_rx_sr[7:4];
    assign _4251 = { _2377,
                     _4250 };
    assign _4255 = f_rx_msb ? _4254 : _4251;
    assign _4245 = f_rx_sr[4:0];
    assign _4247 = { _4245,
                     _1425 };
    assign _4243 = f_rx_sr[7:3];
    assign _4244 = { _1425,
                     _4243 };
    assign _4248 = f_rx_msb ? _4247 : _4244;
    assign _4238 = f_rx_sr[5:0];
    assign _4240 = { _4238,
                     _3825 };
    assign _4236 = f_rx_sr[7:2];
    assign _4237 = { _3825,
                     _4236 };
    assign _4241 = f_rx_msb ? _4240 : _4237;
    assign _4231 = f_rx_sr[6:0];
    assign _4233 = { _4231,
                     _1417 };
    assign _4229 = f_rx_sr[7:1];
    assign _4230 = { _1417,
                     _4229 };
    assign _4234 = f_rx_msb ? _4233 : _4230;
    assign _5499 = f_a_rx_op == _1585;
    assign _5501 = _5499 ? _2868 : f_rx_msb;
    assign _5497 = f_a_rx_op == _1584;
    assign _5503 = _5497 ? _1417 : _5501;
    assign _5504 = f_act_en ? _5503 : f_rx_msb;
    assign _298 = _5504;
    always @(posedge _449) begin
        if (_447)
            f_rx_msb <= _1417;
        else
            f_rx_msb <= _298;
    end
    assign _4227 = f_rx_msb ? f_rx_sr : f_rx_sr;
    assign _4222 = f_rx_n[2:0];
    assign _4223 = _1425 - _4222;
    always @* begin
        case (_4223)
        0:
            _4277 = _4227;
        1:
            _4277 = _4234;
        2:
            _4277 = _4241;
        3:
            _4277 = _4248;
        4:
            _4277 = _4255;
        5:
            _4277 = _4262;
        6:
            _4277 = _4269;
        default:
            _4277 = _4276;
        endcase
    end
    assign _5563 = _5545[3:0];
    assign _5562 = f_rx_sr[3:0];
    assign _5564 = { _5562,
                     _5563 };
    assign _5560 = _5545[1:0];
    assign _5559 = f_rx_sr[5:0];
    assign _5561 = { _5559,
                     _5560 };
    assign _5557 = _5545[0:0];
    assign _5556 = f_rx_sr[6:0];
    assign _5558 = { _5556,
                     _5557 };
    always @* begin
        case (_5524)
        0:
            _5565 = _5558;
        1:
            _5565 = _5561;
        2:
            _5565 = _5564;
        default:
            _5565 = _5545;
        endcase
    end
    assign _5553 = f_rx_sr[7:4];
    assign _5552 = _5545[3:0];
    assign _5554 = { _5552,
                     _5553 };
    assign _5550 = f_rx_sr[7:2];
    assign _5549 = _5545[1:0];
    assign _5551 = { _5549,
                     _5550 };
    assign _5547 = f_rx_sr[7:1];
    always @* begin
        case (_5524)
        0:
            _5544 = _2670;
        1:
            _5544 = _3890;
        2:
            _5544 = _3891;
        default:
            _5544 = _1591;
        endcase
    end
    assign _5537 = _5535[7:4];
    assign _5538 = { _2377,
                     _5537 };
    assign _5533 = _5531[7:2];
    assign _5534 = { _3825,
                     _5533 };
    assign _5529 = f_pins_s[7:1];
    assign _5530 = { _1417,
                     _5529 };
    assign _5527 = _5518[0:0];
    assign _5531 = _5527 ? _5530 : f_pins_s;
    assign _5526 = _5518[1:1];
    assign _5535 = _5526 ? _5534 : _5531;
    assign _5525 = _5518[2:2];
    assign _5539 = _5525 ? _5538 : _5535;
    assign _5545 = _5539 & _5544;
    assign _5546 = _5545[0:0];
    assign _5548 = { _5546,
                     _5547 };
    always @* begin
        case (_5524)
        0:
            _5555 = _5548;
        1:
            _5555 = _5551;
        2:
            _5555 = _5554;
        default:
            _5555 = _5545;
        endcase
    end
    always @* begin
        case (f_a_rx_op)
        0:
            _5566 = f_rx_sr;
        1:
            _5566 = _5555;
        2:
            _5566 = _5565;
        default:
            _5566 = f_rx_sr;
        endcase
    end
    assign _5567 = f_act_en ? _5566 : f_rx_sr;
    assign _299 = _5567;
    always @(posedge _449) begin
        if (_447)
            f_rx_sr <= _1593;
        else
            f_rx_sr <= _299;
    end
    assign _4278 = f_partial ? _4277 : f_rx_sr;
    always @(posedge _449) begin
        if (_447)
            f_eng_d <= _1593;
        else
            f_eng_d <= _4278;
    end
    assign _5492 = f_eng_wait & f_eng_push;
    assign _5596 = _5492 ? f_eng_wait : _1417;
    assign _5486 = ~ f_eng_wait;
    assign _5487 = _5486 & f_eng_push;
    assign _5594 = _5487 ? _2868 : f_eng_wait;
    assign _5583 = _5581[3:0];
    assign _5522 = _301[4:3];
    assign _301 = host_rx_group;
    assign _5519 = _301[2:0];
    assign _5518 = _5513[2:0];
    assign _5520 = _5518 == _5519;
    assign _5523 = _5520 ? _5522 : _3825;
    assign _5512 = _303[39:35];
    assign _5511 = _303[34:30];
    assign _5510 = _303[29:25];
    assign _5509 = _303[24:20];
    assign _5508 = _303[19:15];
    assign _5507 = _303[14:10];
    assign _5506 = _303[9:5];
    assign _303 = host_rx_map;
    assign _5505 = _303[4:0];
    always @* begin
        case (f_w_rx_pin)
        0:
            _5513 = _5505;
        1:
            _5513 = _5506;
        2:
            _5513 = _5507;
        3:
            _5513 = _5508;
        4:
            _5513 = _5509;
        5:
            _5513 = _5510;
        6:
            _5513 = _5511;
        default:
            _5513 = _5512;
        endcase
    end
    assign _5514 = _5513[4:3];
    assign _5516 = _5514 == _3825;
    assign _5517 = ~ _5516;
    assign _5524 = _5517 ? _5514 : _5523;
    always @* begin
        case (_5524)
        0:
            _5580 = _3035;
        1:
            _5580 = _3643;
        2:
            _5580 = _3655;
        default:
            _5580 = _3679;
        endcase
    end
    assign _5575 = { gnd,
                     f_rx_n };
    assign _5581 = _5575 + _5580;
    assign _5582 = _3679 < _5581;
    assign _5585 = _5582 ? _2337 : _5583;
    assign _5571 = f_a_rx_op == _3022;
    assign _5573 = _5571 ? _2377 : f_rx_n;
    assign _5569 = f_a_rx_op == _1585;
    assign _5586 = _5569 ? _5585 : _5573;
    assign _5568 = f_a_rx_op == _1584;
    assign _5587 = _5568 ? _5585 : _5586;
    assign _5588 = f_act_en ? _5587 : f_rx_n;
    assign _304 = _5588;
    always @(posedge _449) begin
        if (_447)
            f_rx_n <= _2377;
        else
            f_rx_n <= _304;
    end
    assign _2754 = f_rx_n == _2377;
    assign _2755 = ~ _2754;
    assign _2745 = _993[102:100];
    assign _2744 = _987[102:100];
    assign _2743 = _981[102:100];
    assign _2742 = _488[102:100];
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
    assign _2734 = _993[97:96];
    assign _2733 = _987[97:96];
    assign _2732 = _981[97:96];
    assign _2731 = _488[97:96];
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
    assign f_a_rx_op = f_entry_now ? _3825 : f_w_rx_op;
    assign _2739 = f_a_rx_op == _3022;
    assign _2740 = f_act_en & _2739;
    assign _2757 = _2740 & _2756;
    always @(posedge _449) begin
        if (_447)
            f_eng_push <= _1417;
        else
            f_eng_push <= _2757;
    end
    assign _2766 = f_eng_wait | f_eng_push;
    assign _2763 = _2677 | _2680;
    assign _2764 = ~ _2763;
    assign _2762 = ~ _2645;
    assign _2765 = _2762 & _2764;
    assign _2767 = _2765 & _2766;
    assign _5597 = _2767 ? _5596 : _5594;
    assign _306 = host_rx_commit;
    always @(posedge _449) begin
        if (_447)
            _5591 <= _1417;
        else
            _5591 <= f_viol_now;
    end
    assign _307 = _5591;
    assign _5592 = _307 & _306;
    assign _308 = _5592;
    assign _5599 = _308 ? _1417 : _5597;
    assign _309 = _5599;
    always @(posedge _449) begin
        if (_447)
            f_eng_wait <= _1417;
        else
            f_eng_wait <= _309;
    end
    assign _5600 = f_eng_wait ? _5490 : f_eng_d;
    assign _5602 = _2684 ? _5601 : _5600;
    assign _5603 = _2645 ? g_byte_0 : _5602;
    assign _310 = _5603;
    assign _311 = _310;
    assign _4286 = { gnd,
                     _311 };
    assign _313 = host_tx_data;
    assign _315 = host_tx_mark;
    assign _4285 = { _315,
                     _313 };
    assign _4287 = _371 ? _4286 : _4285;
    always @(posedge _449) begin
        if (_447)
            _4301 <= _589;
        else
            if (_4300)
                _4301 <= _4287;
    end
    assign _5609 = _4284 + _3035;
    assign _5606 = ~ f_tx_empty;
    assign _2859 = ~ _366;
    assign _2860 = _352 & _2859;
    assign _2861 = ~ _2860;
    assign _2862 = _2858 & _2861;
    assign _2843 = ~ _423;
    assign _2844 = _425 & _2843;
    assign _2845 = ~ _2844;
    assign _2846 = _2842 & _2845;
    assign _2863 = _2846 | _2862;
    assign _2828 = f_a_tx_op == _1585;
    assign _2822 = f_shadow0[28:27];
    assign _2821 = _586[28:27];
    assign _2823 = _1951 ? _2822 : _2821;
    assign _2819 = _993[95:94];
    assign _2818 = _987[95:94];
    assign _2817 = _981[95:94];
    assign _2816 = _488[95:94];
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
    assign f_a_tx_op = f_entry_now ? _2823 : _2820;
    assign _2826 = f_a_tx_op == _1584;
    assign _2829 = _2826 | _2828;
    assign _5604 = f_act_en & _2829;
    assign _5605 = _5604 | _2863;
    assign _316 = _5605;
    assign _5607 = _316 & _5606;
    assign _5610 = _5607 ? _5609 : _4284;
    assign _317 = _5610;
    always @(posedge _449) begin
        if (_447)
            _4284 <= _3033;
        else
            _4284 <= _317;
    end
    always @* begin
        case (_4284)
        0:
            _4488 = _4301;
        1:
            _4488 = _4307;
        2:
            _4488 = _4313;
        3:
            _4488 = _4319;
        4:
            _4488 = _4325;
        5:
            _4488 = _4331;
        6:
            _4488 = _4337;
        7:
            _4488 = _4343;
        8:
            _4488 = _4349;
        9:
            _4488 = _4355;
        10:
            _4488 = _4361;
        11:
            _4488 = _4367;
        12:
            _4488 = _4373;
        13:
            _4488 = _4379;
        14:
            _4488 = _4385;
        15:
            _4488 = _4391;
        16:
            _4488 = _4397;
        17:
            _4488 = _4403;
        18:
            _4488 = _4409;
        19:
            _4488 = _4415;
        20:
            _4488 = _4421;
        21:
            _4488 = _4427;
        22:
            _4488 = _4433;
        23:
            _4488 = _4439;
        24:
            _4488 = _4445;
        25:
            _4488 = _4451;
        26:
            _4488 = _4457;
        27:
            _4488 = _4463;
        28:
            _4488 = _4469;
        29:
            _4488 = _4475;
        30:
            _4488 = _4481;
        default:
            _4488 = _4487;
        endcase
    end
    assign _4489 = _4488[7:0];
    assign _5238 = ~ _366;
    assign _5239 = _352 & _5238;
    assign _5240 = _5239 ? _294 : _4489;
    assign _318 = _2424;
    assign _2855 = ~ _318;
    assign _2853 = ~ _366;
    assign _2854 = _352 & _2853;
    assign _2856 = _2854 ? _2855 : f_tx_empty;
    assign _5242 = _2856 ? _1591 : _5240;
    assign _5617 = g_byte[7:1];
    assign _5618 = { _2623,
                     _5617 };
    assign _5615 = g_byte[6:0];
    assign _5616 = { _5615,
                     _2623 };
    assign _5619 = _321 ? _5618 : _5616;
    assign _5620 = _1871 ? _5619 : _5614;
    assign _5621 = _1862 ? _5620 : _5614;
    assign _5622 = _1847 ? _5621 : _5614;
    assign _5623 = _2632 ? _5614 : _5622;
    assign _5611 = g_data_left ? _5243 : g_byte;
    assign _5612 = _1846 ? g_byte : _5611;
    assign _5613 = _1907 ? _5612 : g_byte;
    assign _5614 = _1899 ? _5613 : g_byte;
    assign _5624 = _1838 ? _5623 : _5614;
    assign _319 = _5624;
    always @(posedge _449) begin
        if (_447)
            g_byte <= _1593;
        else
            g_byte <= _319;
    end
    assign _5243 = _2851 ? _5242 : g_byte;
    assign _5244 = _5243[0:0];
    assign _5252 = { _5244,
                     _5245,
                     _5246,
                     _5247,
                     _5248,
                     _5249,
                     _5250,
                     _5251 };
    assign _321 = host_lane1_lsb_first;
    assign _5253 = _321 ? _5243 : _5252;
    assign _5254 = _5253[0:0];
    assign _5632 = g_bitpos + _2572;
    assign _5633 = _1871 ? _5632 : _5630;
    assign _5634 = _1862 ? _5633 : _5630;
    assign _5635 = _1847 ? _5634 : _5630;
    assign _5636 = _2632 ? _5630 : _5635;
    assign _5626 = g_bitpos + _2572;
    assign _5627 = g_data_left ? _5626 : g_bitpos;
    assign _5628 = _1846 ? g_bitpos : _5627;
    assign _5629 = _1907 ? _5628 : g_bitpos;
    assign _5630 = _1899 ? _5629 : g_bitpos;
    assign _5637 = _1838 ? _5636 : _5630;
    assign _5639 = _2583 ? _1425 : _5637;
    assign _322 = _5639;
    always @(posedge _449) begin
        if (_447)
            g_bitpos <= _1425;
        else
            g_bitpos <= _322;
    end
    always @* begin
        case (g_bitpos)
        0:
            _5262 = _5254;
        1:
            _5262 = _5255;
        2:
            _5262 = _5256;
        3:
            _5262 = _5257;
        4:
            _5262 = _5258;
        5:
            _5262 = _5259;
        6:
            _5262 = _5260;
        default:
            _5262 = _5261;
        endcase
    end
    assign _324 = host_lane1_crc_inv;
    assign _326 = host_lane1_init;
    assign _5692 = g_crc[30:0];
    assign _5694 = { _5692,
                     _1417 };
    assign _5685 = g_crc[31:31];
    assign _5686 = _2623 ^ _5685;
    assign _5688 = _5686 ? _335 : _3053;
    assign _5682 = g_crc[30:0];
    assign _5684 = { _5682,
                     _1417 };
    assign _5689 = _5684 ^ _5688;
    assign _328 = host_lane1_len_pos;
    assign _5678 = g_cnt[5:0];
    assign _5679 = _5678 < _328;
    assign _5680 = ~ _5679;
    assign _5673 = g_cnt[15:6];
    assign _5675 = _5673 == _1429;
    assign _5676 = ~ _5675;
    assign _330 = host_lane1_crc_resid;
    assign _5672 = ~ _330;
    assign _5677 = _5672 | _5676;
    assign _5681 = _5677 | _5680;
    assign _5690 = _5681 ? _5689 : _5671;
    assign _5691 = _1862 ? _5690 : _5671;
    assign _332 = host_lane1_crc_width;
    assign _5649 = g_left - _4751;
    assign _5650 = _4728 ? _5649 : _5647;
    assign _5651 = _1847 ? _5650 : _5647;
    assign _5652 = _2632 ? _5647 : _5651;
    assign _5643 = g_left - _4751;
    assign _5644 = g_data_left ? g_left : _5643;
    assign _5645 = _1846 ? g_left : _5644;
    assign _5646 = _1907 ? _5645 : g_left;
    assign _5647 = _1899 ? _5646 : g_left;
    assign _5653 = _1838 ? _5652 : _5647;
    assign _5654 = _5641 ? _332 : _5653;
    assign _5656 = _2583 ? _1948 : _5654;
    assign _333 = _5656;
    always @(posedge _449) begin
        if (_447)
            g_left <= _1948;
        else
            g_left <= _333;
    end
    assign _1905 = g_left == _1948;
    assign _1906 = ~ _1905;
    assign _4726 = ~ g_data_left;
    assign _4725 = _1838 & _1847;
    assign _4727 = _4725 & _4726;
    assign _4728 = _4727 & _1906;
    assign _5695 = _4728 ? _5694 : _5691;
    assign _1847 = ~ _1846;
    assign _5696 = _1847 ? _5695 : _5671;
    assign _5697 = _2632 ? _5671 : _5696;
    assign _335 = host_lane1_poly;
    assign _5663 = g_crc[31:31];
    assign _5664 = _5264 ^ _5663;
    assign _5666 = _5664 ? _335 : _3053;
    assign _5660 = g_crc[30:0];
    assign _5662 = { _5660,
                     _1417 };
    assign _5667 = _5662 ^ _5666;
    assign _5657 = g_crc[30:0];
    assign _5659 = { _5657,
                     _1417 };
    assign _5668 = g_data_left ? _5667 : _5659;
    assign _5669 = _1846 ? g_crc : _5668;
    assign _5670 = _1907 ? _5669 : g_crc;
    assign _5671 = _1899 ? _5670 : g_crc;
    assign _5698 = _1838 ? _5697 : _5671;
    assign _5699 = _2583 ? _326 : _5698;
    assign _5701 = _2581 ? _3053 : _5699;
    assign _336 = _5701;
    always @(posedge _449) begin
        if (_447)
            g_crc <= _3053;
        else
            g_crc <= _336;
    end
    assign _4732 = g_crc[31:31];
    assign _4733 = _4732 ^ _324;
    assign _5263 = g_data_left ? _5262 : _4733;
    assign _5264 = _1846 ? _2629 : _5263;
    assign _5702 = _1907 ? _5264 : g_last;
    assign _5703 = _1899 ? _5702 : g_last;
    assign _5705 = _1838 ? _5704 : _5703;
    assign _5707 = _2583 ? _2868 : _5705;
    assign _337 = _5707;
    always @(posedge _449) begin
        if (_447)
            g_last <= vdd;
        else
            g_last <= _337;
    end
    assign _2628 = ~ g_last;
    assign _2625 = _344 == _1584;
    assign _2629 = _2625 ? _2628 : gnd;
    assign _5709 = _360 == _1584;
    assign _5710 = _5709 ? _1673 : g_prev;
    assign _5711 = _1838 ? _5710 : g_prev;
    assign _5713 = _2583 ? _2868 : _5711;
    assign _338 = _5713;
    always @(posedge _449) begin
        if (_447)
            g_prev <= vdd;
        else
            g_prev <= _338;
    end
    assign _2622 = _1673 == g_prev;
    assign _5714 = _1767 ? _1673 : _2618;
    assign _5715 = _1838 ? _2618 : _5714;
    assign _339 = _5715;
    always @(posedge _449) begin
        if (_447)
            _2618 <= _1417;
        else
            _2618 <= _339;
    end
    assign _2614 = ~ _1767;
    assign _5717 = _1767 ? _2868 : _2612;
    assign _5719 = _1838 ? _1417 : _5717;
    assign _5721 = _2583 ? _1417 : _5719;
    assign _340 = _5721;
    always @(posedge _449) begin
        if (_447)
            _2612 <= _1417;
        else
            _2612 <= _340;
    end
    assign _2608 = ~ _362;
    assign _2609 = _1684 & _2608;
    assign _2613 = _2609 & _2612;
    assign _2615 = _2613 & _2614;
    assign _2619 = _2615 ? _2618 : _1673;
    assign _2607 = _360 == _1584;
    assign _2623 = _2607 ? _2622 : _2619;
    assign _2630 = _2623 == _2629;
    assign _2631 = ~ _2630;
    assign _2632 = _1846 & _2631;
    assign _5732 = _2632 ? _5727 : _5731;
    assign _5723 = g_cnt + _6275;
    assign _5724 = g_data_left ? _5723 : g_cnt;
    assign _5725 = _1846 ? g_cnt : _5724;
    assign _5726 = _1907 ? _5725 : g_cnt;
    assign _5727 = _1899 ? _5726 : g_cnt;
    assign _5733 = _1838 ? _5732 : _5727;
    assign _5735 = _2583 ? _1543 : _5733;
    assign _341 = _5735;
    always @(posedge _449) begin
        if (_447)
            g_cnt <= _1543;
        else
            g_cnt <= _341;
    end
    assign g_data_left = g_cnt < _1860;
    assign _1900 = _1846 | g_data_left;
    assign _1907 = _1900 | _1906;
    assign _5752 = _1907 ? _5751 : g_run;
    assign _5753 = _1899 ? _5752 : g_run;
    assign _5771 = _1838 ? _5770 : _5753;
    assign _5773 = _2583 ? _1425 : _5771;
    assign _342 = _5773;
    always @(posedge _449) begin
        if (_447)
            g_run <= _1425;
        else
            g_run <= _342;
    end
    assign _1845 = g_run == _246;
    assign _344 = host_lane1_stuff;
    assign _1840 = _344 == _3825;
    assign _1841 = ~ _1840;
    assign _1846 = _1841 & _1845;
    assign _2847 = ~ _1846;
    assign _2848 = _2847 & g_data_left;
    assign _2851 = _2848 & _2850;
    assign _1834 = ~ _1828;
    assign _1835 = _1831 & _1834;
    always @(posedge _449) begin
        if (_447)
            _1831 <= _1417;
        else
            _1831 <= _1828;
    end
    assign _1832 = ~ _1831;
    assign _1824 = _492[7:7];
    assign _1823 = _492[6:6];
    assign _1822 = _492[5:5];
    assign _1821 = _492[4:4];
    assign _1820 = _492[3:3];
    assign _1819 = _492[2:2];
    assign _1818 = _492[1:1];
    assign _1817 = _492[0:0];
    assign _346 = host_lane1_clk_pin;
    always @* begin
        case (_346)
        0:
            _1825 = _1817;
        1:
            _1825 = _1818;
        2:
            _1825 = _1819;
        3:
            _1825 = _1820;
        4:
            _1825 = _1821;
        5:
            _1825 = _1822;
        6:
            _1825 = _1823;
        default:
            _1825 = _1824;
        endcase
    end
    always @(posedge _449) begin
        if (_447)
            _1828 <= _1417;
        else
            _1828 <= _1825;
    end
    assign _1833 = _1828 & _1832;
    assign _348 = host_lane1_clk_edge;
    assign _1836 = _348 ? _1835 : _1833;
    assign _1895 = g_ph == _1543;
    assign _1792 = _1767 & _1791;
    assign _1793 = _1792 & g_hoff;
    assign _1892 = ~ _1793;
    assign _1891 = ~ _1787;
    assign _1893 = _1891 & _1892;
    assign _1896 = _1893 & _1895;
    assign _1897 = _1687 ? vdd : _1896;
    assign _1898 = _362 ? _1836 : _1897;
    assign _1889 = ~ _366;
    assign _1888 = _1660 | _1887;
    assign _1890 = _1888 & _1889;
    assign _1899 = _1890 & _1898;
    assign _2852 = _1899 & _2851;
    assign _2858 = _2852 & _2857;
    assign _5774 = ~ _366;
    assign _5775 = _352 & _5774;
    assign _5776 = _5775 & _2858;
    assign _5780 = _5776 ? _1417 : _5778;
    assign _5417 = _420 == _2913;
    assign _5782 = _5417 ? _1417 : _5780;
    assign _5430 = _420 == _2542;
    assign _5428 = _420 == _2912;
    assign _5431 = _5428 | _5430;
    assign _5432 = _5431 | _457;
    assign _5784 = _5432 ? _1417 : _5782;
    assign _349 = _5784;
    always @(posedge _449) begin
        if (_447)
            _2424 <= _1417;
        else
            _2424 <= _349;
    end
    assign _5786 = _2424 | _5785;
    assign _350 = _5786;
    assign _1884 = ~ _366;
    assign _352 = host_pkt1_en;
    assign _1885 = _352 & _1884;
    assign _1886 = _1682 & _1885;
    assign _1887 = _1886 & _350;
    assign _5292 = _1682 & _1680;
    assign _5291 = _1660 | _899;
    assign _5293 = _5291 | _5292;
    assign _5294 = _5293 | _1887;
    assign _5296 = _5294 & _5295;
    assign _5797 = _5296 ? _5796 : g_ph;
    assign _5799 = _2583 ? _1543 : _5797;
    assign _353 = _5799;
    always @(posedge _449) begin
        if (_447)
            g_ph <= _1543;
        else
            g_ph <= _353;
    end
    assign _1788 = g_ph < _1773;
    assign _1718 = _1710[7:7];
    assign _1717 = _1710[6:6];
    assign _1716 = _1710[5:5];
    assign _1715 = _1710[4:4];
    assign _1714 = _1710[3:3];
    assign _1713 = _1710[2:2];
    assign _1712 = _1710[1:1];
    assign _1711 = _1710[0:0];
    always @* begin
        case (_358)
        0:
            _1719 = _1711;
        1:
            _1719 = _1712;
        2:
            _1719 = _1713;
        3:
            _1719 = _1714;
        4:
            _1719 = _1715;
        5:
            _1719 = _1716;
        6:
            _1719 = _1717;
        default:
            _1719 = _1718;
        endcase
    end
    always @(posedge _449) begin
        if (_447)
            _1722 <= _1417;
        else
            _1722 <= _1719;
    end
    assign _1723 = _1722 == _1673;
    assign _1742 = ~ g_hoff;
    assign _1743 = _1742 & _1723;
    assign _1791 = _1743 ? _1790 : _1788;
    assign _1782 = _1747[17:0];
    assign _1780 = _1747[18:18];
    assign _1781 = ~ _1780;
    assign _1783 = { _1781,
                     _1782 };
    assign _1778 = _1775[17:0];
    assign _1769 = _356[15:1];
    assign _1770 = { _1417,
                     _1769 };
    always @(posedge _449) begin
        if (_447)
            _1773 <= _1543;
        else
            _1773 <= _1770;
    end
    assign _1775 = { gnd,
                     _1773,
                     _1584 };
    assign _1776 = _1775[18:18];
    assign _1777 = ~ _1776;
    assign _1779 = { _1777,
                     _1778 };
    assign _1784 = _1779 < _1783;
    assign _5800 = _1784 | _1791;
    assign _5801 = _1767 & _5800;
    assign _5806 = _5801 ? _5805 : _5804;
    assign _5808 = _2583 ? _1417 : _5806;
    assign _354 = _5808;
    always @(posedge _449) begin
        if (_447)
            g_hoff <= _1417;
        else
            g_hoff <= _354;
    end
    assign _1725 = g_hoff & _1724;
    assign _1741 = _1725 ? _1740 : _1739;
    assign _1747 = { _1741,
                     _1746,
                     vdd };
    assign _1748 = _1747[18:18];
    assign _1749 = ~ _1748;
    assign _1751 = { _1749,
                     _1750 };
    assign _1703 = _1700[17:0];
    assign _1696 = { _1425,
                     _356 };
    assign _356 = host_lane1_div_int;
    assign _1692 = _356[15:1];
    assign _1694 = { _3825,
                     _1692,
                     _3825 };
    assign _1697 = _1694 - _1696;
    always @(posedge _449) begin
        if (_447)
            _1700 <= _2094;
        else
            _1700 <= _1697;
    end
    assign _1701 = _1700[18:18];
    assign _1702 = ~ _1701;
    assign _1704 = { _1702,
                     _1703 };
    assign _1752 = _1704 < _1751;
    assign _1766 = _1752 & _1765;
    assign _899 = g_mode == _3022;
    assign _1689 = _1660 | _899;
    assign _1688 = _1680 & _1684;
    assign _1690 = _1688 & _1689;
    assign _1767 = _1690 & _1766;
    assign _1785 = _1767 & _1784;
    assign _1787 = _1785 & _1786;
    assign _1813 = _1787 ? _1812 : _1811;
    assign _1684 = _360 == _1585;
    assign _1685 = ~ _1684;
    assign _1682 = g_mode == _1584;
    assign _1686 = _1682 | _1685;
    assign _1679 = ~ _362;
    always @(posedge _449) begin
        if (_447)
            _1676 <= _1417;
        else
            _1676 <= _1673;
    end
    assign _1669 = _492[7:7];
    assign _1668 = _492[6:6];
    assign _1667 = _492[5:5];
    assign _1666 = _492[4:4];
    assign _1665 = _492[3:3];
    assign _1664 = _492[2:2];
    assign _1663 = _492[1:1];
    assign _1662 = _492[0:0];
    assign _358 = host_lane1_data_pin;
    always @* begin
        case (_358)
        0:
            _1670 = _1662;
        1:
            _1670 = _1663;
        2:
            _1670 = _1664;
        3:
            _1670 = _1665;
        4:
            _1670 = _1666;
        5:
            _1670 = _1667;
        6:
            _1670 = _1668;
        default:
            _1670 = _1669;
        endcase
    end
    always @(posedge _449) begin
        if (_447)
            _1673 <= _1417;
        else
            _1673 <= _1670;
    end
    assign _1677 = _1673 ^ _1676;
    assign _1678 = _366 & _1677;
    assign _1680 = _1678 & _1679;
    assign _1687 = _1680 & _1686;
    assign _1816 = _1687 ? _1815 : _1813;
    assign _1837 = _362 ? _1836 : _1816;
    assign _360 = host_lane1_code;
    assign _2590 = _360 == _1585;
    assign _2591 = ~ _2590;
    assign _362 = host_lane1_clk_pin_en;
    assign _2587 = ~ _362;
    assign _364 = host_lane1_readback;
    assign _366 = host_lane1_dir;
    assign _2584 = ~ _366;
    assign _2585 = _1660 & _2584;
    assign _2586 = _2585 & _364;
    assign _2588 = _2586 & _2587;
    assign _2592 = _2588 & _2591;
    assign _2593 = _2592 & _1837;
    assign _2598 = _2593 & _2597;
    assign _5818 = _2598 ? _3825 : _5816;
    assign _5870 = _1838 ? _5869 : _5818;
    assign _1882 = _420 == _2912;
    assign _5872 = _1882 ? _3825 : _5870;
    assign _5641 = _420 == _2911;
    assign _5879 = _5641 ? _5878 : _5872;
    assign _2583 = _420 == _2913;
    assign _5886 = _2583 ? _5885 : _5879;
    assign _2580 = _420 == _2542;
    assign _2581 = _2580 | _457;
    assign _5888 = _2581 ? _3825 : _5886;
    assign _367 = _5888;
    always @(posedge _449) begin
        if (_447)
            g_mode <= _3825;
        else
            g_mode <= _367;
    end
    assign _1660 = g_mode == _1585;
    assign _1661 = _1660 & _366;
    assign _1838 = _1661 & _1837;
    assign _1848 = _1838 & _1847;
    assign _1862 = _1848 & g_data_left;
    assign _1871 = _1862 & _1870;
    assign g_rx_push = _1871 & _1876;
    always @(posedge _449) begin
        if (_447)
            g_push_r <= _1417;
        else
            g_push_r <= g_rx_push;
    end
    assign _1925 = g_push_r | _1924;
    assign _2680 = _1925 & _2679;
    assign _5477 = ~ _2677;
    assign _5478 = _5477 & _2680;
    assign _5890 = _5478 ? _2868 : _2677;
    assign _5893 = _2684 ? _5892 : _5890;
    assign _368 = _5893;
    always @(posedge _449) begin
        if (_447)
            _2677 <= _1417;
        else
            _2677 <= _368;
    end
    assign _2683 = _2677 | _2680;
    assign _2682 = ~ _2645;
    assign _2684 = _2682 & _2683;
    assign _2643 = _425 & _423;
    assign _2644 = ~ _2643;
    assign _2255 = ~ g_rx_push_0;
    assign _2249 = g_bitpos_0 + _2572;
    assign _2244 = ~ _2181;
    assign g_tx_bit_0 = _2234 & _2242;
    assign _2245 = g_tx_bit_0 & _2244;
    assign _2246 = _2245 & g_data_left_0;
    assign _2247 = _2206 | _2246;
    assign _2250 = _2247 ? _2249 : g_bitpos_0;
    assign _2252 = _2250 == _1425;
    assign _2253 = ~ _2252;
    assign _2218 = _2217 & _423;
    assign _2254 = _2218 & _2253;
    assign _2256 = _2254 & _2255;
    always @(posedge _449) begin
        if (_447)
            _2259 <= _1417;
        else
            _2259 <= _2256;
    end
    assign _2211 = g_bitpos_0 == _2911;
    assign g_rx_push_0 = _2206 & _2211;
    always @(posedge _449) begin
        if (_447)
            g_push_r_0 <= _1417;
        else
            g_push_r_0 <= g_rx_push_0;
    end
    assign _2260 = g_push_r_0 | _2259;
    assign _2645 = _2260 & _2644;
    assign _4893 = _2645 | _2684;
    assign _370 = host_rx_to_tx;
    assign _4894 = _370 & _4893;
    assign _371 = _4894;
    assign _4292 = _371 | _4291;
    assign _4294 = _4292 & _4293;
    assign _5894 = _4294 ^ _5607;
    assign _5900 = _5894 ? _5899 : _372;
    always @(posedge _449) begin
        if (_447)
            _5903 <= _1948;
        else
            _5903 <= _5900;
    end
    assign _372 = _5903;
    assign f_tx_empty = _372 == _1948;
    assign _2837 = ~ _423;
    assign _2838 = _425 & _2837;
    assign _2840 = _2838 ? _2839 : f_tx_empty;
    assign _5076 = _2840 ? _1591 : _5074;
    assign _5910 = g_byte_0[7:1];
    assign _5911 = { _2562,
                     _5910 };
    assign _5908 = g_byte_0[6:0];
    assign _5909 = { _5908,
                     _2562 };
    assign _5912 = _375 ? _5911 : _5909;
    assign _5913 = _2206 ? _5912 : _5907;
    assign _5914 = _2197 ? _5913 : _5907;
    assign _5915 = _2182 ? _5914 : _5907;
    assign _5916 = _2571 ? _5907 : _5915;
    assign _5904 = g_data_left_0 ? _5077 : g_byte_0;
    assign _5905 = _2181 ? g_byte_0 : _5904;
    assign _5906 = _2242 ? _5905 : g_byte_0;
    assign _5907 = _2234 ? _5906 : g_byte_0;
    assign _5917 = _2173 ? _5916 : _5907;
    assign _373 = _5917;
    always @(posedge _449) begin
        if (_447)
            g_byte_0 <= _1593;
        else
            g_byte_0 <= _373;
    end
    assign _5077 = _2835 ? _5076 : g_byte_0;
    assign _5078 = _5077[0:0];
    assign _5086 = { _5078,
                     _5079,
                     _5080,
                     _5081,
                     _5082,
                     _5083,
                     _5084,
                     _5085 };
    assign _375 = host_lane0_lsb_first;
    assign _5087 = _375 ? _5077 : _5086;
    assign _5088 = _5087[0:0];
    assign _5925 = g_bitpos_0 + _2572;
    assign _377 = host_lane0_skip;
    assign _2202 = g_cnt_0[5:0];
    assign _2203 = _2202 < _377;
    assign _2204 = ~ _2203;
    assign _2198 = g_cnt_0[15:6];
    assign _2200 = _2198 == _1429;
    assign _2201 = ~ _2200;
    assign _2205 = _2201 | _2204;
    assign _2206 = _2197 & _2205;
    assign _5926 = _2206 ? _5925 : _5923;
    assign _5927 = _2197 ? _5926 : _5923;
    assign _5928 = _2182 ? _5927 : _5923;
    assign _5929 = _2571 ? _5923 : _5928;
    assign _5919 = g_bitpos_0 + _2572;
    assign _5920 = g_data_left_0 ? _5919 : g_bitpos_0;
    assign _5921 = _2181 ? g_bitpos_0 : _5920;
    assign _5922 = _2242 ? _5921 : g_bitpos_0;
    assign _5923 = _2234 ? _5922 : g_bitpos_0;
    assign _5930 = _2173 ? _5929 : _5923;
    assign _5932 = _2522 ? _1425 : _5930;
    assign _378 = _5932;
    always @(posedge _449) begin
        if (_447)
            g_bitpos_0 <= _1425;
        else
            g_bitpos_0 <= _378;
    end
    always @* begin
        case (g_bitpos_0)
        0:
            _5096 = _5088;
        1:
            _5096 = _5089;
        2:
            _5096 = _5090;
        3:
            _5096 = _5091;
        4:
            _5096 = _5092;
        5:
            _5096 = _5093;
        6:
            _5096 = _5094;
        default:
            _5096 = _5095;
        endcase
    end
    assign _380 = host_lane0_crc_inv;
    assign _382 = host_lane0_init;
    assign _5985 = g_crc_0[30:0];
    assign _5987 = { _5985,
                     _1417 };
    assign _5978 = g_crc_0[31:31];
    assign _5979 = _2562 ^ _5978;
    assign _5981 = _5979 ? _391 : _3053;
    assign _5975 = g_crc_0[30:0];
    assign _5977 = { _5975,
                     _1417 };
    assign _5982 = _5977 ^ _5981;
    assign _384 = host_lane0_len_pos;
    assign _5971 = g_cnt_0[5:0];
    assign _5972 = _5971 < _384;
    assign _5973 = ~ _5972;
    assign _5966 = g_cnt_0[15:6];
    assign _5968 = _5966 == _1429;
    assign _5969 = ~ _5968;
    assign _386 = host_lane0_crc_resid;
    assign _5965 = ~ _386;
    assign _5970 = _5965 | _5969;
    assign _5974 = _5970 | _5973;
    assign _5983 = _5974 ? _5982 : _5964;
    assign _2183 = _2173 & _2182;
    assign _2197 = _2183 & g_data_left_0;
    assign _5984 = _2197 ? _5983 : _5964;
    assign _388 = host_lane0_crc_width;
    assign _5942 = g_left_0 - _4751;
    assign _5943 = _4804 ? _5942 : _5940;
    assign _5944 = _2182 ? _5943 : _5940;
    assign _5945 = _2571 ? _5940 : _5944;
    assign _5936 = g_left_0 - _4751;
    assign _5937 = g_data_left_0 ? g_left_0 : _5936;
    assign _5938 = _2181 ? g_left_0 : _5937;
    assign _5939 = _2242 ? _5938 : g_left_0;
    assign _5940 = _2234 ? _5939 : g_left_0;
    assign _5946 = _2173 ? _5945 : _5940;
    assign _5947 = _5934 ? _388 : _5946;
    assign _5949 = _2522 ? _1948 : _5947;
    assign _389 = _5949;
    always @(posedge _449) begin
        if (_447)
            g_left_0 <= _1948;
        else
            g_left_0 <= _389;
    end
    assign _2240 = g_left_0 == _1948;
    assign _2241 = ~ _2240;
    assign _4802 = ~ g_data_left_0;
    assign _4801 = _2173 & _2182;
    assign _4803 = _4801 & _4802;
    assign _4804 = _4803 & _2241;
    assign _5988 = _4804 ? _5987 : _5984;
    assign _2182 = ~ _2181;
    assign _5989 = _2182 ? _5988 : _5964;
    assign _5990 = _2571 ? _5964 : _5989;
    assign _391 = host_lane0_poly;
    assign _5956 = g_crc_0[31:31];
    assign _5957 = _5098 ^ _5956;
    assign _5959 = _5957 ? _391 : _3053;
    assign _5953 = g_crc_0[30:0];
    assign _5955 = { _5953,
                     _1417 };
    assign _5960 = _5955 ^ _5959;
    assign _5950 = g_crc_0[30:0];
    assign _5952 = { _5950,
                     _1417 };
    assign _5961 = g_data_left_0 ? _5960 : _5952;
    assign _5962 = _2181 ? g_crc_0 : _5961;
    assign _5963 = _2242 ? _5962 : g_crc_0;
    assign _5964 = _2234 ? _5963 : g_crc_0;
    assign _5991 = _2173 ? _5990 : _5964;
    assign _5992 = _2522 ? _382 : _5991;
    assign _5994 = _2520 ? _3053 : _5992;
    assign _392 = _5994;
    always @(posedge _449) begin
        if (_447)
            g_crc_0 <= _3053;
        else
            g_crc_0 <= _392;
    end
    assign _4808 = g_crc_0[31:31];
    assign _4809 = _4808 ^ _380;
    assign _5097 = g_data_left_0 ? _5096 : _4809;
    assign _5098 = _2181 ? _2568 : _5097;
    assign _5995 = _2242 ? _5098 : g_last_0;
    assign _5996 = _2234 ? _5995 : g_last_0;
    assign _5998 = _2173 ? _5997 : _5996;
    assign _6000 = _2522 ? _2868 : _5998;
    assign _393 = _6000;
    always @(posedge _449) begin
        if (_447)
            g_last_0 <= vdd;
        else
            g_last_0 <= _393;
    end
    assign _2567 = ~ g_last_0;
    assign _2564 = _400 == _1584;
    assign _2568 = _2564 ? _2567 : gnd;
    assign _6002 = _414 == _1584;
    assign _6003 = _6002 ? _2011 : g_prev_0;
    assign _6004 = _2173 ? _6003 : g_prev_0;
    assign _6006 = _2522 ? _2868 : _6004;
    assign _394 = _6006;
    always @(posedge _449) begin
        if (_447)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _394;
    end
    assign _2561 = _2011 == g_prev_0;
    assign _6007 = _2102 ? _2011 : _2557;
    assign _6008 = _2173 ? _2557 : _6007;
    assign _395 = _6008;
    always @(posedge _449) begin
        if (_447)
            _2557 <= _1417;
        else
            _2557 <= _395;
    end
    assign _2553 = ~ _2102;
    assign _6010 = _2102 ? _2868 : _2551;
    assign _6012 = _2173 ? _1417 : _6010;
    assign _6014 = _2522 ? _1417 : _6012;
    assign _396 = _6014;
    always @(posedge _449) begin
        if (_447)
            _2551 <= _1417;
        else
            _2551 <= _396;
    end
    assign _2547 = ~ _418;
    assign _2548 = _2022 & _2547;
    assign _2552 = _2548 & _2551;
    assign _2554 = _2552 & _2553;
    assign _2558 = _2554 ? _2557 : _2011;
    assign _2546 = _414 == _1584;
    assign _2562 = _2546 ? _2561 : _2558;
    assign _2569 = _2562 == _2568;
    assign _2570 = ~ _2569;
    assign _2571 = _2181 & _2570;
    assign _6025 = _2571 ? _6020 : _6024;
    assign _6016 = g_cnt_0 + _6275;
    assign _6017 = g_data_left_0 ? _6016 : g_cnt_0;
    assign _6018 = _2181 ? g_cnt_0 : _6017;
    assign _6019 = _2242 ? _6018 : g_cnt_0;
    assign _6020 = _2234 ? _6019 : g_cnt_0;
    assign _6026 = _2173 ? _6025 : _6020;
    assign _6028 = _2522 ? _1543 : _6026;
    assign _397 = _6028;
    always @(posedge _449) begin
        if (_447)
            g_cnt_0 <= _1543;
        else
            g_cnt_0 <= _397;
    end
    assign g_data_left_0 = g_cnt_0 < _2195;
    assign _2235 = _2181 | g_data_left_0;
    assign _2242 = _2235 | _2241;
    assign _6045 = _2242 ? _6044 : g_run_0;
    assign _6046 = _2234 ? _6045 : g_run_0;
    assign _6064 = _2173 ? _6063 : _6046;
    assign _6066 = _2522 ? _1425 : _6064;
    assign _398 = _6066;
    always @(posedge _449) begin
        if (_447)
            g_run_0 <= _1425;
        else
            g_run_0 <= _398;
    end
    assign _2180 = g_run_0 == _222;
    assign _400 = host_lane0_stuff;
    assign _2175 = _400 == _3825;
    assign _2176 = ~ _2175;
    assign _2181 = _2176 & _2180;
    assign _2831 = ~ _2181;
    assign _2832 = _2831 & g_data_left_0;
    assign _2835 = _2832 & _2834;
    assign _2169 = ~ _2163;
    assign _2170 = _2166 & _2169;
    always @(posedge _449) begin
        if (_447)
            _2166 <= _1417;
        else
            _2166 <= _2163;
    end
    assign _2167 = ~ _2166;
    assign _2159 = _492[7:7];
    assign _2158 = _492[6:6];
    assign _2157 = _492[5:5];
    assign _2156 = _492[4:4];
    assign _2155 = _492[3:3];
    assign _2154 = _492[2:2];
    assign _2153 = _492[1:1];
    assign _2152 = _492[0:0];
    assign _402 = host_lane0_clk_pin;
    always @* begin
        case (_402)
        0:
            _2160 = _2152;
        1:
            _2160 = _2153;
        2:
            _2160 = _2154;
        3:
            _2160 = _2155;
        4:
            _2160 = _2156;
        5:
            _2160 = _2157;
        6:
            _2160 = _2158;
        default:
            _2160 = _2159;
        endcase
    end
    always @(posedge _449) begin
        if (_447)
            _2163 <= _1417;
        else
            _2163 <= _2160;
    end
    assign _2168 = _2163 & _2167;
    assign _404 = host_lane0_clk_edge;
    assign _2171 = _404 ? _2170 : _2168;
    assign _2230 = g_ph_0 == _1543;
    assign _2127 = _2102 & _2126;
    assign _2128 = _2127 & g_hoff_0;
    assign _2227 = ~ _2128;
    assign _2226 = ~ _2122;
    assign _2228 = _2226 & _2227;
    assign _2231 = _2228 & _2230;
    assign _2232 = _2025 ? vdd : _2231;
    assign _2233 = _418 ? _2171 : _2232;
    assign _2224 = ~ _423;
    assign _2223 = _1998 | _2222;
    assign _2225 = _2223 & _2224;
    assign _2234 = _2225 & _2233;
    assign _2836 = _2234 & _2835;
    assign _2842 = _2836 & _2841;
    assign _6067 = ~ _423;
    assign _6068 = _425 & _6067;
    assign _6069 = _6068 & _2842;
    assign _6073 = _6069 ? _1417 : _6071;
    assign _6075 = _5225 ? _1417 : _6073;
    assign _6077 = _5223 ? _1417 : _6075;
    assign _405 = _6077;
    always @(posedge _449) begin
        if (_447)
            _2398 <= _1417;
        else
            _2398 <= _405;
    end
    assign _6079 = _2398 | _6078;
    assign _406 = _6079;
    assign _2219 = ~ _423;
    assign _2220 = _425 & _2219;
    assign _2221 = _2020 & _2220;
    assign _2222 = _2221 & _406;
    assign _5126 = _2020 & _2018;
    assign _5125 = _1998 | _885;
    assign _5127 = _5125 | _5126;
    assign _5128 = _5127 | _2222;
    assign _5130 = _5128 & _5129;
    assign _6090 = _5130 ? _6089 : g_ph_0;
    assign _6092 = _2522 ? _1543 : _6090;
    assign _407 = _6092;
    always @(posedge _449) begin
        if (_447)
            g_ph_0 <= _1543;
        else
            g_ph_0 <= _407;
    end
    assign _2123 = g_ph_0 < _2108;
    assign _2053 = _1710[7:7];
    assign _2052 = _1710[6:6];
    assign _2051 = _1710[5:5];
    assign _2050 = _1710[4:4];
    assign _2049 = _1710[3:3];
    assign _2048 = _1710[2:2];
    assign _2047 = _1710[1:1];
    assign _409 = pins_hn;
    always @(posedge _449) begin
        if (_447)
            _1710 <= _1593;
        else
            _1710 <= _409;
    end
    assign _2046 = _1710[0:0];
    always @* begin
        case (_416)
        0:
            _2054 = _2046;
        1:
            _2054 = _2047;
        2:
            _2054 = _2048;
        3:
            _2054 = _2049;
        4:
            _2054 = _2050;
        5:
            _2054 = _2051;
        6:
            _2054 = _2052;
        default:
            _2054 = _2053;
        endcase
    end
    always @(posedge _449) begin
        if (_447)
            _2057 <= _1417;
        else
            _2057 <= _2054;
    end
    assign _2058 = _2057 == _2011;
    assign _2077 = ~ g_hoff_0;
    assign _2078 = _2077 & _2058;
    assign _2126 = _2078 ? _2125 : _2123;
    assign _2117 = _2082[17:0];
    assign _2115 = _2082[18:18];
    assign _2116 = ~ _2115;
    assign _2118 = { _2116,
                     _2117 };
    assign _2113 = _2110[17:0];
    assign _2104 = _412[15:1];
    assign _2105 = { _1417,
                     _2104 };
    always @(posedge _449) begin
        if (_447)
            _2108 <= _1543;
        else
            _2108 <= _2105;
    end
    assign gnd = 1'b0;
    assign _2110 = { gnd,
                     _2108,
                     _1584 };
    assign _2111 = _2110[18:18];
    assign _2112 = ~ _2111;
    assign _2114 = { _2112,
                     _2113 };
    assign _2119 = _2114 < _2118;
    assign _6093 = _2119 | _2126;
    assign _6094 = _2102 & _6093;
    assign _6099 = _6094 ? _6098 : _6097;
    assign _6101 = _2522 ? _1417 : _6099;
    assign _410 = _6101;
    always @(posedge _449) begin
        if (_447)
            g_hoff_0 <= _1417;
        else
            g_hoff_0 <= _410;
    end
    assign _2060 = g_hoff_0 & _2059;
    assign _2076 = _2060 ? _2075 : _2074;
    assign _2082 = { _2076,
                     _2081,
                     vdd };
    assign _2083 = _2082[18:18];
    assign _2084 = ~ _2083;
    assign _2086 = { _2084,
                     _2085 };
    assign _2041 = _2038[17:0];
    assign _2034 = { _1425,
                     _412 };
    assign _412 = host_lane0_div_int;
    assign _2030 = _412[15:1];
    assign _2032 = { _3825,
                     _2030,
                     _3825 };
    assign _2035 = _2032 - _2034;
    always @(posedge _449) begin
        if (_447)
            _2038 <= _2094;
        else
            _2038 <= _2035;
    end
    assign _2039 = _2038[18:18];
    assign _2040 = ~ _2039;
    assign _2042 = { _2040,
                     _2041 };
    assign _2087 = _2042 < _2086;
    assign _2101 = _2087 & _2100;
    assign _885 = g_mode_0 == _3022;
    assign _2027 = _1998 | _885;
    assign _2026 = _2018 & _2022;
    assign _2028 = _2026 & _2027;
    assign _2102 = _2028 & _2101;
    assign _2120 = _2102 & _2119;
    assign _2122 = _2120 & _2121;
    assign _2148 = _2122 ? _2147 : _2146;
    assign _414 = host_lane0_code;
    assign _2022 = _414 == _1585;
    assign _2023 = ~ _2022;
    assign _2024 = _2020 | _2023;
    assign _2017 = ~ _418;
    always @(posedge _449) begin
        if (_447)
            _2014 <= _1417;
        else
            _2014 <= _2011;
    end
    assign _2007 = _492[7:7];
    assign _2006 = _492[6:6];
    assign _2005 = _492[5:5];
    assign _2004 = _492[4:4];
    assign _2003 = _492[3:3];
    assign _2002 = _492[2:2];
    assign _2001 = _492[1:1];
    assign _2000 = _492[0:0];
    assign _416 = host_lane0_data_pin;
    always @* begin
        case (_416)
        0:
            _2008 = _2000;
        1:
            _2008 = _2001;
        2:
            _2008 = _2002;
        3:
            _2008 = _2003;
        4:
            _2008 = _2004;
        5:
            _2008 = _2005;
        6:
            _2008 = _2006;
        default:
            _2008 = _2007;
        endcase
    end
    always @(posedge _449) begin
        if (_447)
            _2011 <= _1417;
        else
            _2011 <= _2008;
    end
    assign _2015 = _2011 ^ _2014;
    assign _2016 = _423 & _2015;
    assign _2018 = _2016 & _2017;
    assign _2025 = _2018 & _2024;
    assign _2151 = _2025 ? _2150 : _2148;
    assign _418 = host_lane0_clk_pin_en;
    assign _2172 = _418 ? _2171 : _2151;
    assign _1998 = g_mode_0 == _1585;
    assign _1999 = _1998 & _423;
    assign _2173 = _1999 & _2172;
    assign _6163 = _2173 ? _6162 : _6111;
    assign _2217 = _420 == _2541;
    assign _6165 = _2217 ? _3825 : _6163;
    assign _5934 = _420 == _2917;
    assign _6172 = _5934 ? _6171 : _6165;
    assign _2522 = _420 == _2572;
    assign _6179 = _2522 ? _6178 : _6172;
    assign _2519 = _420 == _2542;
    assign _2520 = _2519 | _457;
    assign _6181 = _2520 ? _3825 : _6179;
    assign _419 = _6181;
    always @(posedge _449) begin
        if (_447)
            g_mode_0 <= _3825;
        else
            g_mode_0 <= _419;
    end
    assign _2020 = g_mode_0 == _1584;
    assign _2394 = _2020 | _1998;
    assign _5225 = _420 == _2572;
    assign _6187 = _5225 ? _2868 : _2392;
    assign _5221 = _420 == _2542;
    assign _3879 = _993[90:88];
    assign _3878 = _987[90:88];
    assign _3877 = _981[90:88];
    assign _3876 = _488[90:88];
    always @* begin
        case (f_winner)
        0:
            f_w_tx_pin = _3876;
        1:
            f_w_tx_pin = _3877;
        2:
            f_w_tx_pin = _3878;
        default:
            f_w_tx_pin = _3879;
        endcase
    end
    assign _3872 = _993[87:87];
    assign _3871 = _987[87:87];
    assign _3870 = _981[87:87];
    assign _3869 = _488[87:87];
    always @* begin
        case (f_winner)
        0:
            _3873 = _3869;
        1:
            _3873 = _3870;
        2:
            _3873 = _3871;
        default:
            _3873 = _3872;
        endcase
    end
    assign _6182 = ~ _3873;
    assign _6183 = _1560 & _6182;
    assign _6185 = _6183 ? f_w_tx_pin : _1425;
    assign _420 = _6185;
    assign _5219 = _420 == _2541;
    assign _5222 = _5219 | _5221;
    assign _5223 = _5222 | _457;
    assign _6189 = _5223 ? _1417 : _6187;
    assign _421 = _6189;
    always @(posedge _449) begin
        if (_447)
            _2392 <= _1417;
        else
            _2392 <= _421;
    end
    assign _423 = host_lane0_dir;
    assign _2388 = ~ _423;
    assign _425 = host_pkt0_en;
    assign _2389 = _425 & _2388;
    assign _2393 = _2389 & _2392;
    assign _2395 = _2393 & _2394;
    assign _2400 = _2395 & _2399;
    assign _2405 = _2400 & _2404;
    assign f_pkt_tx_req0 = _2405 & _2284;
    assign _2409 = f_pkt_tx_req0 | _2408;
    assign f_pkt_g0 = _2387 & _2409;
    assign _6190 = f_pkt_g0 & _2408;
    assign _6192 = _6190 | _6191;
    assign _6194 = _6192 | _6193;
    assign _427 = host_spec_locs_we;
    assign f_spec_we = _427 & _1618;
    assign _6196 = f_spec_we ? _1417 : _6194;
    assign _428 = _6196;
    always @(posedge _449) begin
        if (_447)
            _1934 <= _1417;
        else
            _1934 <= _428;
    end
    assign _2386 = ~ _1934;
    assign _1963 = ~ f_sweeping;
    assign _430 = host_rec_we;
    assign _1962 = _430 & _1618;
    assign f_store_we = _1962 & _1963;
    assign _6200 = f_pf_n + _2572;
    assign _6201 = _6198 ? _6200 : f_pf_n;
    assign _6203 = _4169 ? _1425 : _6201;
    assign _6204 = _5062 ? _1425 : _6203;
    assign _431 = _6204;
    always @(posedge _449) begin
        if (_447)
            f_pf_n <= _1425;
        else
            f_pf_n <= _431;
    end
    assign _1957 = f_pf_n[2:2];
    assign _1958 = ~ _1957;
    assign _1953 = f_beat_r < _2542;
    assign _1959 = _1951 ? _1958 : _1953;
    assign f_fetch_rd = f_in_fetch & _1959;
    assign _1961 = f_fetch_rd | f_sweeping;
    assign _1965 = _1961 | f_store_we;
    assign _2385 = ~ _1965;
    assign _2387 = _2385 & _2386;
    assign _2452 = _2387 & _2451;
    assign _2455 = _2452 & _2454;
    assign _2457 = _2455 & _2456;
    assign _2458 = _2457 & f_in_eval;
    assign _2459 = _2458 & _452;
    assign _2460 = _2459 & f_pf_on;
    assign _2463 = _2460 & _2462;
    assign _6198 = _2463 | _6197;
    assign _6206 = _4169 ? _1417 : _6198;
    assign _6207 = _5062 ? _1417 : _6206;
    assign _432 = _6207;
    always @(posedge _449) begin
        if (_447)
            f_pf_infl <= _1417;
        else
            f_pf_infl <= _432;
    end
    assign _6211 = f_pf_infl & _6210;
    assign _6212 = _6211 ? _260 : f_shadow0;
    assign _433 = _6212;
    always @(posedge _449) begin
        if (_447)
            f_shadow0 <= _476;
        else
            f_shadow0 <= _433;
    end
    assign _4957 = f_shadow0[26:24];
    assign _4956 = _586[26:24];
    assign _4958 = _1951 ? _4957 : _4956;
    assign _4954 = _993[93:91];
    assign _4953 = _987[93:91];
    assign _4952 = _981[93:91];
    assign _4951 = _488[93:91];
    always @* begin
        case (f_winner)
        0:
            _4955 = _4951;
        1:
            _4955 = _4952;
        2:
            _4955 = _4953;
        default:
            _4955 = _4954;
        endcase
    end
    assign f_a_rst = f_entry_now ? _4958 : _4955;
    assign _6213 = f_a_rst[1:1];
    assign _6214 = f_act_en & _6213;
    assign _6224 = _6214 ? _6223 : _6221;
    assign _6226 = _2946 ? _1543 : _6224;
    assign _434 = _6226;
    always @(posedge _449) begin
        if (_447)
            _531 <= _1543;
        else
            _531 <= _434;
    end
    assign _1025 = _981[25:24];
    always @* begin
        case (_1025)
        0:
            _1026 = f_clk0;
        1:
            _1026 = _531;
        2:
            _1026 = _534;
        default:
            _1026 = _534;
        endcase
    end
    assign _1028 = _1026 == _1414;
    assign _1119 = _1028 ? _1118 : _1115;
    assign _514 = { f_in_eval,
                    f_in_eval };
    assign _515 = { _514,
                    _514 };
    assign _516 = { _515,
                    _515 };
    assign _993 = f_rec[511:400];
    assign f_chgmask3 = _993[23:16];
    assign _987 = f_rec[399:288];
    assign f_chgmask2 = _987[23:16];
    assign f_chgmask0 = _488[23:16];
    always @* begin
        case (f_winner)
        0:
            _6232 = f_chgmask0;
        1:
            _6232 = f_chgmask1;
        2:
            _6232 = f_chgmask2;
        default:
            _6232 = f_chgmask3;
        endcase
    end
    assign _6233 = _1560 ? _6232 : _1593;
    assign _6234 = ~ _6233;
    assign f_watch = _586[57:50];
    assign _6229 = ~ f_watch;
    assign _6230 = f_changed_all & _6229;
    assign _6235 = _6230 & _6234;
    assign _436 = host_keep_chg;
    assign _6227 = f_in_eval & _436;
    assign _6236 = _6227 ? _6235 : _1593;
    always @(posedge _449) begin
        if (_447)
            _6239 <= _1593;
        else
            _6239 <= _6236;
    end
    assign f_kept = _6239;
    assign _517 = f_kept & _516;
    always @(posedge _449) begin
        if (_447)
            _511 <= _1593;
        else
            _511 <= f_pins_s;
    end
    assign f_chg_now = f_pins_s ^ _511;
    assign _6241 = _472 == _1585;
    assign _6243 = _6241 ? _1593 : f_changed;
    assign _6240 = _472 == _1584;
    assign _6244 = _6240 ? f_changed_all : _6243;
    assign _6246 = _2946 ? _1593 : _6244;
    assign _438 = _6246;
    always @(posedge _449) begin
        if (_447)
            f_changed <= _1593;
        else
            f_changed <= _438;
    end
    assign _513 = f_changed | f_chg_now;
    assign f_changed_all = _513 | _517;
    assign _1019 = f_changed_all & f_chgmask1;
    assign _1021 = _1019 == _1593;
    assign _1022 = ~ _1021;
    assign f_chgmask1 = _981[23:16];
    assign _1018 = f_chgmask1 == _1593;
    assign _1023 = _1018 | _1022;
    assign _1012 = _981[7:0];
    assign _1010 = _981[15:8];
    assign _440 = pins_in;
    always @(posedge _449) begin
        if (_447)
            _492 <= _1593;
        else
            _492 <= _440;
    end
    always @(posedge _449) begin
        if (_447)
            f_pins_s <= _1593;
        else
            f_pins_s <= _492;
    end
    assign _1011 = f_pins_s ^ _1010;
    assign _1013 = _1011 & _1012;
    assign _1015 = _1013 == _1593;
    assign _981 = f_rec[287:176];
    assign f_valid1 = _981[111:111];
    assign _1016 = f_valid1 & _1015;
    assign _1024 = _1016 & _1023;
    assign _1120 = _1024 & _1119;
    assign _1130 = _1120 & _1129;
    assign _1169 = _1130 & _1168;
    assign _1170 = f_in_eval & _1169;
    assign _1174 = _1170 & _1173;
    assign f_fire1 = _1174 & _1008;
    assign _1346 = f_fire1 ? _1584 : _1344;
    assign f_winner = f_fire0 ? _3825 : _1346;
    always @* begin
        case (f_winner)
        0:
            _6256 = _4123;
        1:
            _6256 = _4127;
        2:
            _6256 = _4132;
        default:
            _6256 = _4137;
        endcase
    end
    assign _6257 = _6256 == _1568;
    assign _6258 = ~ _6257;
    assign _6259 = _6258 ? _6256 : _1568;
    assign _442 = host_recover_loc;
    assign _6250 = _2946 ? _442 : _6249;
    assign _443 = _6250;
    always @(posedge _449) begin
        if (_447)
            _6249 <= _1948;
        else
            _6249 <= _443;
    end
    assign f_policy = _586[59:58];
    assign _6253 = f_policy == _1585;
    assign _6254 = _6253 ? _6249 : _1568;
    assign _6255 = f_viol_now ? _6254 : _1568;
    assign _6260 = _1560 ? _6259 : _6255;
    assign _6251 = _472 == _1585;
    assign _6261 = _6251 ? _6260 : _1568;
    assign _6262 = _2946 ? _149 : _6261;
    assign _444 = _6262;
    always @(posedge _449) begin
        if (_447)
            _1568 <= _1948;
        else
            _1568 <= _444;
    end
    assign _4123 = _488[110:105];
    assign _4124 = _4123 == _1568;
    assign _4125 = ~ _4124;
    assign _4126 = f_valid0 & _4125;
    assign _4131 = _4126 | _4130;
    assign _4136 = _4131 | _4135;
    assign _4141 = _4136 | _4140;
    assign _4122 = f_in_eval & _452;
    assign _4142 = _4122 & _4141;
    assign _4169 = _4142 & _4168;
    assign _6264 = _4169 ? _2868 : f_pf_on;
    assign _5060 = ~ _1951;
    assign _5061 = f_in_fetch & _5060;
    assign _5059 = _2946 | _2728;
    assign _5062 = _5059 | _5061;
    assign _6266 = _5062 ? _1417 : _6264;
    assign _445 = _6266;
    always @(posedge _449) begin
        if (_447)
            f_pf_on <= _1417;
        else
            f_pf_on <= _445;
    end
    assign vdd = 1'b1;
    assign _447 = clear;
    assign _449 = clock;
    assign _6267 = ~ _2728;
    assign _6268 = _1951 & _6267;
    assign _450 = _6268;
    always @(posedge _449) begin
        if (_447)
            _1940 <= _1417;
        else
            _1940 <= _450;
    end
    assign _452 = host_fetch_ahead;
    assign _1941 = _452 | _1940;
    assign _1936 = f_beat_r == _1425;
    assign _1937 = f_in_fetch & _1936;
    assign _1942 = _1937 & _1941;
    assign _1946 = _1942 & f_pf_on;
    assign _1951 = _1946 & _1950;
    assign _2728 = _1951 & _2727;
    assign _2718 = f_beat_r == _2542;
    assign _2719 = f_in_fetch & _2718;
    assign f_entry_now = _2719 | _2728;
    assign f_act_en = f_entry_now | _1560;
    assign _6270 = f_act_en & _6269;
    assign _6280 = _6270 ? _6279 : _6277;
    assign _6282 = _2946 ? _1543 : _6280;
    assign _453 = _6282;
    always @(posedge _449) begin
        if (_447)
            f_clk0 <= _1543;
        else
            f_clk0 <= _453;
    end
    assign _3002 = _586[33:32];
    always @* begin
        case (_3002)
        0:
            _3003 = f_clk0;
        1:
            _3003 = _531;
        2:
            _3003 = _534;
        default:
            _3003 = _534;
        endcase
    end
    assign _3001 = _586[49:34];
    assign _3004 = _3001 < _3003;
    assign _586 = f_rec[63:0];
    assign _2999 = _586[31:31];
    assign _2997 = ~ _1560;
    assign _2998 = f_in_eval & _2997;
    assign _3000 = _2998 & _2999;
    assign _3005 = _3000 & _3004;
    assign _3010 = _3005 & _3009;
    assign _3018 = _3010 | f_unexp_now;
    assign f_viol_now = _3018 | f_amb_now;
    assign _6288 = f_viol_now ? _6287 : f_beat_r;
    assign _6291 = _1560 ? _6290 : _6288;
    assign _6284 = _472 == _1585;
    assign _6292 = _6284 ? _6291 : f_beat_r;
    assign _6283 = _472 == _1584;
    assign _6297 = _6283 ? _6296 : _6292;
    assign _6299 = _2946 ? _1425 : _6297;
    assign _454 = _6299;
    always @(posedge _449) begin
        if (_447)
            f_beat_r <= _1425;
        else
            f_beat_r <= _454;
    end
    assign _546 = f_beat_r == _1425;
    assign f_in_fetch = _472 == _1584;
    assign _547 = f_in_fetch & _546;
    assign _6304 = _547 ? _1361 : _6303;
    assign _6300 = _472 == _1584;
    assign _6305 = _6300 ? _6304 : _477;
    assign _455 = _6305;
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
    assign f_valid0 = _488[111:111];
    assign _502 = f_valid0 & _501;
    assign _524 = _502 & _523;
    assign _836 = _524 & _835;
    assign _919 = _836 & _918;
    assign _966 = _919 & _965;
    assign f_in_eval = _472 == _1585;
    assign _967 = f_in_eval & _966;
    assign _976 = _967 & _975;
    assign f_fire0 = _976 & _1008;
    assign _1445 = f_fire0 | f_fire1;
    assign _1446 = _1445 | f_fire2;
    assign _1560 = _1446 | f_fire3;
    assign _6324 = _1560 ? _6323 : _6321;
    assign _6309 = _472 == _3022;
    assign _6311 = _6309 ? _3825 : _472;
    assign _6307 = _472 == _1585;
    assign _6325 = _6307 ? _6324 : _6311;
    assign _6306 = _472 == _1584;
    assign _6328 = _6306 ? _6327 : _6325;
    assign _457 = host_stop;
    assign _6330 = _457 ? _3825 : _6328;
    assign _6332 = _2946 ? _1584 : _6330;
    assign _458 = _6332;
    always @(posedge _449) begin
        if (_447)
            _472 <= _3825;
        else
            _472 <= _458;
    end
    assign _1618 = _472 == _3825;
    assign _460 = host_verify;
    assign _3992 = _460 & _1618;
    assign _3994 = _3992 & _3993;
    assign _6334 = _3994 ? _2868 : f_sweeping;
    assign _6344 = f_sweeping ? _6343 : _6334;
    assign _461 = _6344;
    always @(posedge _449) begin
        if (_447)
            f_sweeping <= _1417;
        else
            f_sweeping <= _461;
    end
    assign _6357 = f_sweeping ? _6356 : _6350;
    assign _462 = _6357;
    always @(posedge _449) begin
        if (_447)
            f_image_valid <= _1417;
        else
            f_image_valid <= _462;
    end
    assign _464 = host_start;
    assign _2945 = _464 & f_image_valid;
    assign _2946 = _2945 & _2896;
    assign _6392 = _2946 ? _1593 : _6390;
    assign _465 = _6392;
    always @(posedge _449) begin
        if (_447)
            f_pout <= _1593;
        else
            f_pout <= _465;
    end
    assign _3917 = f_pout[7:7];
    assign _467 = host_pin_src;
    assign _3913 = _467[23:21];
    always @* begin
        case (_3913)
        0:
            _3924 = _3917;
        1:
            _3924 = f_lane0_out;
        2:
            _3924 = _3918;
        3:
            _3924 = _3919;
        4:
            _3924 = _3921;
        5:
            _3924 = f_lane1_out;
        6:
            _3924 = _3922;
        default:
            _3924 = _3923;
        endcase
    end
    assign _3988 = { _3924,
                     _3933,
                     _3942,
                     _3951,
                     _3960,
                     _3969,
                     _3978,
                     _3987 };
    assign _6394 = _3988 & _6393;
    assign pins_out = _6394;
    assign pins_oe = _3991;
    assign st_running = _3838;
    assign st_in_entry = f_in_fetch;
    assign st_cur_loc = _1568;
    assign st_accepting = _3837;
    assign st_taken = _3835;
    assign st_taken_edge = _3832;
    assign st_viol = _3829;
    assign st_viol_kind = _3826;
    assign st_timestamp = ts_reg;
    assign st_tx_full = _2647;
    assign st_tx_empty = f_tx_empty;
    assign st_rx_data = _3821;
    assign st_rx_empty = _3607;
    assign st_vlog_data = _3605;
    assign st_vlog_empty = _3046;
    assign st_cov_rdata = _3054;
    assign st_irq = _3050;
    assign st_halted_viol = _2981;
    assign st_rx_overflow = _2974;
    assign st_vlog_overflow = _2956;
    assign st_cov_overrun = _2949;
    assign st_host_err = _2930;
    assign st_host_err_cause = _2935;
    assign st_lane_active = _2875;
    assign st_image_valid = f_image_valid;
    assign st_verify_busy = f_sweeping;
    assign st_tx_collision = _2867;
    assign st_drops = _2815;
    assign st_lane_status = _2642;
    assign st_pkt_busy = _270;
    assign st_pkt_rdata = _2496;
    assign st_pkt_cnt = _2490;
    assign st_cnt = _849;
    assign st_crc = _2489;
    assign st_spec_locs = _1641;
    assign ram_rec_addr = _2486;
    assign ram_rec_re = _2464;
    assign ram_rec_we = _2383;
    assign ram_rec_wdata = _2382;
    assign ram_cov_addr = _1637;
    assign ram_cov_re = _1632;
    assign ram_cov_we = _1629;
    assign ram_cov_wdata = _1616;

endmodule
