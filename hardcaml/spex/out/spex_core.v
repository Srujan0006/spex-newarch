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
    host_recover_loc,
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
    host_tx_push,
    host_lane0_div_frac,
    host_lane0_stuff_len,
    host_lane0_frame_bits,
    host_lane0_len_max,
    host_lane0_skip,
    host_lane0_len_en,
    host_rx_group,
    host_rx_commit,
    host_tx_data,
    host_tx_mark,
    host_lane1_readback,
    host_lane1_clk_pin,
    host_lane1_clk_edge,
    host_lane1_div_frac,
    host_lane1_stuff_len,
    host_lane1_frame_bits,
    host_lane1_len_max,
    host_lane1_skip,
    host_lane1_len_en,
    host_pkt_addr,
    host_pkt_we,
    host_pkt1_start,
    host_pkt1_len,
    host_pkt_req,
    host_lane1_lsb_first,
    host_lane1_crc_inv,
    host_lane1_init,
    host_lane1_len_pos,
    host_lane1_crc_resid,
    host_lane1_crc_width,
    host_lane1_poly,
    host_lane1_stuff,
    host_spec_locs,
    host_pkt0_start,
    host_pkt0_len,
    host_spec_locs_we,
    host_rec_we,
    host_pkt1_en,
    host_lane1_div_int,
    host_lane1_code,
    host_lane1_data_pin,
    host_lane1_clk_pin_en,
    host_lane1_dir,
    host_lane0_lsb_first,
    host_lane0_crc_inv,
    host_lane0_init,
    host_lane0_len_pos,
    host_lane0_crc_resid,
    host_lane0_crc_width,
    host_lane0_poly,
    host_lane0_stuff,
    host_lane0_clk_pin,
    host_lane0_clk_edge,
    host_pkt0_en,
    pins_hn,
    host_lane0_div_int,
    host_lane0_data_pin,
    host_lane0_code,
    host_lane0_clk_pin_en,
    host_lane0_readback,
    host_lane0_dir,
    host_rx_to_tx,
    ram_rec_rdata,
    host_keep_chg,
    clear,
    clock,
    pins_in,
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
    input [5:0] host_recover_loc;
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
    input host_tx_push;
    input [7:0] host_lane0_div_frac;
    input [2:0] host_lane0_stuff_len;
    input [15:0] host_lane0_frame_bits;
    input [3:0] host_lane0_len_max;
    input [5:0] host_lane0_skip;
    input host_lane0_len_en;
    input [4:0] host_rx_group;
    input host_rx_commit;
    input [7:0] host_tx_data;
    input host_tx_mark;
    input host_lane1_readback;
    input [2:0] host_lane1_clk_pin;
    input host_lane1_clk_edge;
    input [7:0] host_lane1_div_frac;
    input [2:0] host_lane1_stuff_len;
    input [15:0] host_lane1_frame_bits;
    input [3:0] host_lane1_len_max;
    input [5:0] host_lane1_skip;
    input host_lane1_len_en;
    input [11:0] host_pkt_addr;
    input host_pkt_we;
    input [11:0] host_pkt1_start;
    input [11:0] host_pkt1_len;
    input host_pkt_req;
    input host_lane1_lsb_first;
    input host_lane1_crc_inv;
    input [31:0] host_lane1_init;
    input [5:0] host_lane1_len_pos;
    input host_lane1_crc_resid;
    input [5:0] host_lane1_crc_width;
    input [31:0] host_lane1_poly;
    input [1:0] host_lane1_stuff;
    input [6:0] host_spec_locs;
    input [11:0] host_pkt0_start;
    input [11:0] host_pkt0_len;
    input host_spec_locs_we;
    input host_rec_we;
    input host_pkt1_en;
    input [15:0] host_lane1_div_int;
    input [1:0] host_lane1_code;
    input [2:0] host_lane1_data_pin;
    input host_lane1_clk_pin_en;
    input host_lane1_dir;
    input host_lane0_lsb_first;
    input host_lane0_crc_inv;
    input [31:0] host_lane0_init;
    input [5:0] host_lane0_len_pos;
    input host_lane0_crc_resid;
    input [5:0] host_lane0_crc_width;
    input [31:0] host_lane0_poly;
    input [1:0] host_lane0_stuff;
    input [2:0] host_lane0_clk_pin;
    input host_lane0_clk_edge;
    input host_pkt0_en;
    input [7:0] pins_hn;
    input [15:0] host_lane0_div_int;
    input [2:0] host_lane0_data_pin;
    input [1:0] host_lane0_code;
    input host_lane0_clk_pin_en;
    input host_lane0_readback;
    input host_lane0_dir;
    input host_rx_to_tx;
    input [127:0] ram_rec_rdata;
    input host_keep_chg;
    input clear;
    input clock;
    input [7:0] pins_in;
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

    wire [11:0] _1554;
    wire _1551;
    wire _1552;
    wire [11:0] _1553;
    wire _1555;
    wire [11:0] _1556;
    wire [11:0] _1557;
    wire [11:0] _1543;
    wire [11:0] _1385;
    wire [11:0] _1382;
    wire [12:0] _1379;
    wire [9:0] _1376;
    wire [12:0] _1377;
    wire [12:0] _1378;
    wire [2:0] _1372;
    reg [2:0] _1352;
    wire [2:0] _1;
    reg [2:0] _1373;
    wire [12:0] _1374;
    wire [12:0] _1359;
    wire [12:0] _1358;
    wire [15:0] _1353;
    wire _1357;
    wire [12:0] _1360;
    wire [12:0] _2;
    reg [12:0] _1369;
    wire _1375;
    wire [12:0] _1380;
    wire [12:0] _1366;
    wire _1381;
    wire [11:0] _1384;
    wire _1364;
    wire [15:0] _1361;
    wire _1362;
    wire _3;
    reg _1365;
    wire [11:0] _1386;
    wire [11:0] _4;
    reg [11:0] _1544;
    wire [11:0] _1389;
    reg [1:0] _1355;
    reg [15:0] _1356;
    wire [15:0] _1387;
    wire _1388;
    wire [11:0] _1391;
    wire [11:0] _5;
    reg [11:0] _1541;
    wire _1545;
    wire _1546;
    wire [11:0] _1547;
    wire [11:0] _1538;
    wire _1548;
    wire [11:0] _1549;
    wire [7:0] _1536;
    wire _1537;
    wire [11:0] _1550;
    wire [7:0] _1534;
    wire [7:0] _1533;
    wire [1:0] _1528;
    wire [1:0] _1527;
    wire _1516;
    wire _1508;
    wire _1517;
    wire _6;
    reg _1526;
    wire [1:0] _1529;
    wire [6:0] _1523;
    wire [8:0] _1530;
    wire [7:0] _1521;
    wire [8:0] _1522;
    wire [8:0] _1531;
    wire _1532;
    wire [7:0] _1535;
    wire [31:0] _1558;
    wire [31:0] _8;
    wire [31:0] _1559;
    wire _1572;
    wire _1570;
    wire _1565;
    wire _1563;
    wire _1562;
    wire _1564;
    wire _1566;
    wire f_host_cov_we;
    wire _1574;
    wire _1573;
    wire _1575;
    wire [7:0] _12;
    reg [7:0] _1579;
    wire [7:0] _14;
    wire [7:0] _1576;
    wire [7:0] _1580;
    wire [127:0] _17;
    wire [7:0] _2299;
    wire [3:0] _2297;
    wire [3:0] _2296;
    wire _2298;
    wire [7:0] _2300;
    wire [7:0] _2294;
    wire [3:0] _2292;
    wire [3:0] _2291;
    wire _2293;
    wire [7:0] _2295;
    wire [7:0] _2289;
    wire [3:0] _2287;
    wire [3:0] _2286;
    wire _2288;
    wire [7:0] _2290;
    wire [7:0] _2284;
    wire [3:0] _2282;
    wire [3:0] _2281;
    wire _2283;
    wire [7:0] _2285;
    wire [7:0] _2279;
    wire [3:0] _2277;
    wire [3:0] _2276;
    wire _2278;
    wire [7:0] _2280;
    wire [7:0] _2274;
    wire [3:0] _2272;
    wire [3:0] _2271;
    wire _2273;
    wire [7:0] _2275;
    wire [7:0] _2269;
    wire [3:0] _2267;
    wire [3:0] _2266;
    wire _2268;
    wire [7:0] _2270;
    wire [7:0] _2264;
    wire [3:0] _2262;
    wire [3:0] _2261;
    wire _2263;
    wire [7:0] _2265;
    wire [7:0] _2259;
    wire [3:0] _2257;
    wire [3:0] _2256;
    wire _2258;
    wire [7:0] _2260;
    wire [7:0] _2254;
    wire [3:0] _2252;
    wire [3:0] _2251;
    wire _2253;
    wire [7:0] _2255;
    wire [7:0] _2249;
    wire [3:0] _2247;
    wire [3:0] _2246;
    wire _2248;
    wire [7:0] _2250;
    wire [7:0] _2244;
    wire [3:0] _2242;
    wire [3:0] _2241;
    wire _2243;
    wire [7:0] _2245;
    wire [7:0] _2239;
    wire [3:0] _2237;
    wire [3:0] _2236;
    wire _2238;
    wire [7:0] _2240;
    wire [7:0] _2234;
    wire [3:0] _2232;
    wire [3:0] _2231;
    wire _2233;
    wire [7:0] _2235;
    wire [7:0] _2229;
    wire [3:0] _2227;
    wire [3:0] _2226;
    wire _2228;
    wire [7:0] _2230;
    wire [7:0] _19;
    wire [7:0] _1598;
    wire [7:0] _20;
    reg [7:0] _1597;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _1913;
    wire [7:0] _22;
    reg [7:0] f_pkt_wd1;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _2209;
    wire [7:0] _24;
    reg [7:0] f_pkt_wd0;
    reg [7:0] _2224;
    wire [7:0] _2223;
    wire [3:0] _2221;
    wire [3:0] _2220;
    wire _2222;
    wire [7:0] _2225;
    wire [127:0] _2301;
    wire [127:0] _2302;
    wire _2303;
    wire _2357;
    wire _2368;
    wire _2304;
    wire _2369;
    wire [1:0] _2384;
    wire [7:0] _2385;
    wire [7:0] _2382;
    wire [7:0] _29;
    wire [7:0] _2377;
    wire [7:0] _2378;
    wire [7:0] _2383;
    wire [7:0] _2386;
    wire [23:0] _2390;
    wire [7:0] _2417;
    wire [7:0] _35;
    reg [7:0] _2396;
    wire [2:0] _2472;
    wire [2:0] _2473;
    wire [2:0] _2442;
    wire [2:0] _2441;
    wire [2:0] _2443;
    wire [2:0] _2444;
    wire [2:0] _2474;
    wire [2:0] _2476;
    wire [2:0] _2478;
    wire [2:0] _38;
    reg [2:0] _2440;
    wire [7:0] _2541;
    wire [2:0] _2534;
    wire [2:0] _2504;
    wire [2:0] _2505;
    wire [2:0] _2535;
    wire [2:0] _2537;
    wire [2:0] _2539;
    wire [2:0] _39;
    reg [2:0] _2501;
    wire [7:0] _2540;
    wire [15:0] _2542;
    wire [7:0] _2570;
    wire [7:0] _2571;
    wire _2567;
    wire _2568;
    wire _2559;
    wire _2556;
    wire _2557;
    wire _2553;
    wire _2550;
    wire _2551;
    wire _2552;
    wire _2554;
    wire _2558;
    wire _2560;
    wire _2549;
    wire _2561;
    wire _2562;
    wire _2569;
    wire [7:0] _2572;
    wire [7:0] _2574;
    wire [7:0] _41;
    reg [7:0] _2565;
    wire [7:0] _2610;
    wire _2606;
    wire _2607;
    wire _2598;
    wire _2595;
    wire _2596;
    wire _2592;
    wire _2589;
    wire _2590;
    wire _2591;
    wire _2593;
    wire _2597;
    wire _2599;
    wire _2548;
    wire _2587;
    wire _2588;
    wire _2600;
    wire _2601;
    wire _2608;
    wire [7:0] _2611;
    wire [7:0] _2613;
    wire [7:0] _42;
    reg [7:0] _2604;
    wire [7:0] _2670;
    wire _2666;
    wire _2667;
    wire _2660;
    wire _2661;
    wire _2668;
    wire [7:0] _2671;
    wire [7:0] _2673;
    wire [7:0] _43;
    reg [7:0] _2664;
    wire [7:0] _2685;
    wire _2681;
    wire _2682;
    wire _2683;
    wire [7:0] _2686;
    wire [7:0] _2688;
    wire [7:0] _44;
    reg [7:0] _2679;
    wire [7:0] _2701;
    wire _2697;
    wire _2698;
    wire _2699;
    wire [7:0] _2702;
    wire _46;
    wire [7:0] _2704;
    wire [7:0] _47;
    reg [7:0] _2695;
    wire [39:0] _2705;
    wire _2756;
    wire _2718;
    wire _2752;
    wire _2757;
    wire _2759;
    wire _49;
    reg _2755;
    wire [1:0] _2763;
    wire [2:0] _2824;
    wire [2:0] _2826;
    wire [2:0] _54;
    reg [2:0] _2823;
    wire _2819;
    wire [2:0] _2809;
    wire [2:0] _2805;
    wire [2:0] _2806;
    wire [2:0] _2810;
    wire [2:0] _2801;
    wire [2:0] _2800;
    wire [2:0] _2802;
    wire [2:0] _2799;
    wire [2:0] _2803;
    wire [2:0] _2811;
    wire _2794;
    wire _2790;
    wire _2791;
    wire _2792;
    wire _2793;
    wire _2795;
    wire _2796;
    wire _2785;
    wire _2786;
    wire _2787;
    wire _2777;
    wire _2778;
    wire [1:0] _57;
    wire _2775;
    wire _2776;
    wire _2779;
    wire _2788;
    wire _58;
    reg _1520;
    wire _2771;
    wire _2770;
    wire _2772;
    wire _2768;
    wire _60;
    wire _62;
    wire _2767;
    wire _2769;
    wire _2773;
    wire _2765;
    wire _2764;
    wire _2766;
    wire _2774;
    wire _2789;
    wire _2797;
    wire [2:0] _2812;
    wire _2814;
    wire _2815;
    wire _2820;
    wire _2828;
    wire _64;
    wire _2830;
    wire _65;
    reg _2818;
    wire [7:0] _67;
    reg [7:0] _1515;
    wire [7:0] _1512;
    wire _2690;
    wire _2691;
    wire _2831;
    wire _2832;
    wire _68;
    reg _1507;
    wire _70;
    wire _1504;
    wire _2689;
    wire _2692;
    wire _2839;
    wire _2841;
    wire _71;
    reg _2837;
    wire _2676;
    wire _2846;
    wire _2848;
    wire _73;
    reg _2844;
    wire _2849;
    wire f_pkt_drop1;
    wire _75;
    wire _2851;
    wire f_pkt_drop0;
    wire _76;
    wire _2858;
    wire _2856;
    wire _2658;
    wire _2651;
    wire _2659;
    wire _2585;
    wire _2581;
    wire _2586;
    wire _2853;
    wire _77;
    wire _2854;
    wire _2855;
    wire _2857;
    wire _2859;
    wire _2864;
    wire _2866;
    wire _78;
    reg _2862;
    wire _2870;
    wire _2871;
    wire _2876;
    wire _82;
    wire _2878;
    wire _2880;
    wire _83;
    reg _2874;
    wire _2909;
    wire _2911;
    wire _2907;
    wire _2913;
    wire _2914;
    wire _2915;
    wire _2882;
    wire _2916;
    wire _2918;
    wire _84;
    reg _2869;
    wire _2933;
    wire [4:0] _86;
    wire [5:0] _2926;
    wire _2927;
    wire _2928;
    wire _88;
    wire _2929;
    wire [4:0] _2921;
    wire [4:0] _2919;
    wire [4:0] _90;
    wire _2920;
    wire [4:0] _2922;
    wire [5:0] _2923;
    wire _2924;
    wire _2925;
    wire _2930;
    wire _2934;
    wire _2935;
    wire _2936;
    wire [31:0] _93;
    wire [31:0] _2939;
    wire _2937;
    wire _2938;
    wire [31:0] _2940;
    wire _3488;
    wire _3489;
    wire [47:0] _3486;
    reg [47:0] _3490;
    wire _3482;
    wire _3483;
    reg [47:0] _3484;
    wire _3476;
    wire _3477;
    reg [47:0] _3478;
    wire _3470;
    wire _3471;
    reg [47:0] _3472;
    wire _3464;
    wire _3465;
    reg [47:0] _3466;
    wire _3458;
    wire _3459;
    reg [47:0] _3460;
    wire _3452;
    wire _3453;
    reg [47:0] _3454;
    wire [2:0] _2947;
    wire [2:0] _2948;
    wire [2:0] _96;
    reg [2:0] _2945;
    wire _3446;
    wire _3447;
    wire [2:0] _3416;
    wire [28:0] _2956;
    wire [28:0] _2958;
    wire [28:0] _2959;
    wire [2:0] _2952;
    wire _2954;
    wire [28:0] _2960;
    wire [28:0] _97;
    reg [28:0] ts_hi_m1_n;
    wire [28:0] ts_hi_m1;
    wire [28:0] _3413;
    wire [2:0] _2978;
    wire _2974;
    wire _2975;
    wire _2972;
    wire _2976;
    wire [2:0] _2979;
    wire _2969;
    wire _2970;
    wire _2967;
    wire _2966;
    wire _2968;
    wire _2971;
    wire [2:0] _2981;
    wire _2962;
    wire [2:0] _2982;
    wire [2:0] _98;
    reg [2:0] _2965;
    wire _3404;
    wire [2:0] _3406;
    wire [2:0] _2999;
    wire _2995;
    wire _2996;
    wire _2993;
    wire _2997;
    wire [2:0] _3000;
    wire _2990;
    wire _2991;
    wire _2988;
    wire _2987;
    wire _2989;
    wire _2992;
    wire [2:0] _3002;
    wire _2983;
    wire [2:0] _3003;
    wire [2:0] _99;
    reg [2:0] _2986;
    wire _3401;
    wire [2:0] _3403;
    wire [2:0] _3407;
    wire [2:0] _3020;
    wire _3016;
    wire _3017;
    wire _3014;
    wire _3018;
    wire [2:0] _3021;
    wire _3011;
    wire _3012;
    wire _3009;
    wire _3008;
    wire _3010;
    wire _3013;
    wire [2:0] _3023;
    wire _3004;
    wire [2:0] _3024;
    wire [2:0] _100;
    reg [2:0] _3007;
    wire _3397;
    wire [2:0] _3399;
    wire [2:0] _3041;
    wire _3037;
    wire _3038;
    wire _3035;
    wire _3039;
    wire [2:0] _3042;
    wire _3032;
    wire _3033;
    wire _3030;
    wire _3029;
    wire _3031;
    wire _3034;
    wire [2:0] _3044;
    wire _3025;
    wire [2:0] _3045;
    wire [2:0] _101;
    reg [2:0] _3028;
    wire _3394;
    wire [2:0] _3396;
    wire [2:0] _3400;
    wire [2:0] _3408;
    wire [2:0] _3062;
    wire _3058;
    wire _3059;
    wire _3056;
    wire _3060;
    wire [2:0] _3063;
    wire _3053;
    wire _3054;
    wire _3051;
    wire _3050;
    wire _3052;
    wire _3055;
    wire [2:0] _3065;
    wire _3046;
    wire [2:0] _3066;
    wire [2:0] _102;
    reg [2:0] _3049;
    wire _3389;
    wire [2:0] _3391;
    wire [2:0] _3083;
    wire _3079;
    wire _3080;
    wire _3077;
    wire _3081;
    wire [2:0] _3084;
    wire _3074;
    wire _3075;
    wire _3072;
    wire _3071;
    wire _3073;
    wire _3076;
    wire [2:0] _3086;
    wire _3067;
    wire [2:0] _3087;
    wire [2:0] _103;
    reg [2:0] _3070;
    wire _3386;
    wire [2:0] _3388;
    wire [2:0] _3392;
    wire [2:0] _3104;
    wire _3100;
    wire _3101;
    wire _3098;
    wire _3102;
    wire [2:0] _3105;
    wire _3095;
    wire _3096;
    wire _3093;
    wire _3092;
    wire _3094;
    wire _3097;
    wire [2:0] _3107;
    wire _3088;
    wire [2:0] _3108;
    wire [2:0] _104;
    reg [2:0] _3091;
    wire _3382;
    wire [2:0] _3384;
    wire [2:0] _3125;
    wire _3121;
    wire _3122;
    wire _3119;
    wire _3123;
    wire [2:0] _3126;
    wire _3116;
    wire _3117;
    wire _3114;
    wire _3113;
    wire _3115;
    wire _3118;
    wire [2:0] _3128;
    wire _3109;
    wire [2:0] _3129;
    wire [2:0] _105;
    reg [2:0] _3112;
    wire _3379;
    wire [2:0] _3381;
    wire [2:0] _3385;
    wire [2:0] _3393;
    wire [2:0] _3409;
    wire _3374;
    wire _3373;
    wire _3375;
    wire _3371;
    wire _3370;
    wire _3372;
    wire _3376;
    wire _3367;
    wire _3366;
    wire _3368;
    wire _3364;
    wire _3363;
    wire _3365;
    wire _3369;
    wire _3377;
    wire [2:0] _3410;
    wire [2:0] _3147;
    wire _3143;
    wire _3144;
    wire _3141;
    wire _3145;
    wire [2:0] _3148;
    wire _3138;
    wire _3139;
    wire _3137;
    wire _3140;
    wire [2:0] _3150;
    wire _3131;
    wire [2:0] _3136;
    wire _3130;
    wire [2:0] _3151;
    wire [2:0] _106;
    reg [2:0] _3134;
    wire _3352;
    wire _3351;
    wire _3353;
    wire [2:0] _3355;
    wire [2:0] _3169;
    wire _3165;
    wire _3166;
    wire _3163;
    wire _3167;
    wire [2:0] _3170;
    wire _3160;
    wire _3161;
    wire _3159;
    wire _3162;
    wire [2:0] _3172;
    wire _3153;
    wire [2:0] _3158;
    wire _3152;
    wire [2:0] _3173;
    wire [2:0] _107;
    reg [2:0] _3156;
    wire _3347;
    wire _3346;
    wire _3348;
    wire [2:0] _3350;
    wire _3356;
    wire [2:0] _3357;
    wire [2:0] _3191;
    wire _3187;
    wire _3188;
    wire _3185;
    wire _3189;
    wire [2:0] _3192;
    wire _3182;
    wire _3183;
    wire _3181;
    wire _3184;
    wire [2:0] _3194;
    wire _3175;
    wire [2:0] _3180;
    wire _3174;
    wire [2:0] _3195;
    wire [2:0] _108;
    reg [2:0] _3178;
    wire _3340;
    wire _3339;
    wire _3341;
    wire [2:0] _3343;
    wire [2:0] _3213;
    wire _3209;
    wire _3210;
    wire _3207;
    wire _3211;
    wire [2:0] _3214;
    wire _3204;
    wire _3205;
    wire _3203;
    wire _3206;
    wire [2:0] _3216;
    wire _3197;
    wire [2:0] _3202;
    wire _3196;
    wire [2:0] _3217;
    wire [2:0] _109;
    reg [2:0] _3200;
    wire _3335;
    wire _3334;
    wire _3336;
    wire [2:0] _3338;
    wire _3344;
    wire [2:0] _3345;
    wire _3358;
    wire [2:0] _3359;
    wire [2:0] _3235;
    wire _3231;
    wire _3232;
    wire _3229;
    wire _3233;
    wire [2:0] _3236;
    wire _3226;
    wire _3227;
    wire _3225;
    wire _3228;
    wire [2:0] _3238;
    wire _3219;
    wire [2:0] _3224;
    wire _3218;
    wire [2:0] _3239;
    wire [2:0] _110;
    reg [2:0] _3222;
    wire _3326;
    wire _3325;
    wire _3327;
    wire [2:0] _3329;
    wire [2:0] _3257;
    wire _3253;
    wire _3254;
    wire _3251;
    wire _3255;
    wire [2:0] _3258;
    wire _3248;
    wire _3249;
    wire _3247;
    wire _3250;
    wire [2:0] _3260;
    wire _3241;
    wire [2:0] _3246;
    wire _3240;
    wire [2:0] _3261;
    wire [2:0] _111;
    reg [2:0] _3244;
    wire _3321;
    wire _3320;
    wire _3322;
    wire [2:0] _3324;
    wire _3330;
    wire [2:0] _3331;
    wire [2:0] _3279;
    wire _3275;
    wire _3276;
    wire _3273;
    wire _3277;
    wire [2:0] _3280;
    wire _3270;
    wire _3271;
    wire _3269;
    wire _3272;
    wire [2:0] _3282;
    wire _3263;
    wire [2:0] _3268;
    wire _3262;
    wire [2:0] _3283;
    wire [2:0] _112;
    reg [2:0] _3266;
    wire _3314;
    wire _3313;
    wire _3315;
    wire [2:0] _3317;
    wire [2:0] _3301;
    wire _3297;
    wire _3298;
    wire _3295;
    wire _3299;
    wire [2:0] _3302;
    wire _3292;
    wire _3293;
    wire _3291;
    wire _3294;
    wire [2:0] _3304;
    wire _3285;
    wire [2:0] _3290;
    wire _3284;
    wire [2:0] _3305;
    wire [2:0] _113;
    reg [2:0] _3288;
    wire _3309;
    wire _3308;
    wire _3310;
    wire [2:0] _3312;
    wire _3318;
    wire [2:0] _3319;
    wire _3332;
    wire [2:0] _3333;
    wire _3360;
    wire [2:0] _3361;
    wire [2:0] _3362;
    wire [2:0] _3411;
    wire [2:0] _3306;
    wire _3412;
    wire [28:0] _3415;
    wire [31:0] _3417;
    wire [47:0] _3421;
    reg [47:0] _3424;
    wire [47:0] _114;
    reg [47:0] _3448;
    wire [2:0] _3441;
    wire [3:0] _3431;
    wire [3:0] _3429;
    wire [3:0] _3432;
    wire _2675;
    wire _2941;
    wire _2942;
    wire _3427;
    wire [3:0] _3433;
    reg [3:0] _3436;
    wire [3:0] _115;
    wire _2932;
    wire _3425;
    wire _117;
    wire _3426;
    wire [2:0] _3442;
    wire [2:0] _118;
    reg [2:0] _3439;
    reg [47:0] _3491;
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
    wire [4:0] _3613;
    wire _3614;
    wire _3615;
    reg [7:0] _3616;
    wire [4:0] _3607;
    wire _3608;
    wire _3609;
    reg [7:0] _3610;
    wire [4:0] _3601;
    wire _3602;
    wire _3603;
    reg [7:0] _3604;
    wire [4:0] _3595;
    wire _3596;
    wire _3597;
    reg [7:0] _3598;
    wire [4:0] _3589;
    wire _3590;
    wire _3591;
    reg [7:0] _3592;
    wire [4:0] _3583;
    wire _3584;
    wire _3585;
    reg [7:0] _3586;
    wire [4:0] _3577;
    wire _3578;
    wire _3579;
    reg [7:0] _3580;
    wire [4:0] _3571;
    wire _3572;
    wire _3573;
    reg [7:0] _3574;
    wire [4:0] _3565;
    wire _3566;
    wire _3567;
    reg [7:0] _3568;
    wire [4:0] _3559;
    wire _3560;
    wire _3561;
    reg [7:0] _3562;
    wire [4:0] _3553;
    wire _3554;
    wire _3555;
    reg [7:0] _3556;
    wire [4:0] _3547;
    wire _3548;
    wire _3549;
    reg [7:0] _3550;
    wire [4:0] _3541;
    wire _3542;
    wire _3543;
    reg [7:0] _3544;
    wire [4:0] _3535;
    wire _3536;
    wire _3537;
    reg [7:0] _3538;
    wire [4:0] _3529;
    wire _3530;
    wire _3531;
    reg [7:0] _3532;
    wire _3524;
    wire _3525;
    reg [7:0] _3526;
    wire [4:0] _3504;
    wire [4:0] _3505;
    wire [4:0] _3499;
    wire [4:0] _3500;
    wire [4:0] _3506;
    reg [4:0] _3509;
    wire [4:0] _121;
    wire _3518;
    wire _3519;
    reg [7:0] _3520;
    wire [4:0] _3513;
    wire [4:0] _3514;
    wire [4:0] _122;
    reg [4:0] _3503;
    reg [7:0] _3707;
    wire [31:0] _3708;
    wire [31:0] _3709;
    wire [31:0] _126;
    reg [31:0] ts_reg;
    wire [1:0] _3711;
    wire [1:0] _3418;
    wire [1:0] _3420;
    reg [1:0] _3712;
    reg _3715;
    reg [1:0] _3718;
    reg _3721;
    wire _3722;
    wire _3723;
    wire _3724;
    wire [7:0] _3871;
    wire [7:0] _3872;
    wire [7:0] _3746;
    wire [7:0] _3744;
    wire [7:0] _3743;
    wire [7:0] _3742;
    wire [7:0] _3741;
    reg [7:0] _3745;
    wire [7:0] _3747;
    wire [7:0] _3748;
    wire [7:0] _3739;
    wire [7:0] _3740;
    wire [7:0] _3749;
    wire [7:0] _3789;
    wire [7:0] _3790;
    wire [7:0] _3792;
    wire [7:0] _3794;
    wire [7:0] _136;
    reg [7:0] f_poe;
    wire [7:0] _3873;
    wire [7:0] _139;
    wire [7:0] _6151;
    wire _3868;
    wire _3867;
    wire _3865;
    wire _3866;
    wire _3864;
    wire _3863;
    wire _3862;
    wire [2:0] _3861;
    reg _3869;
    wire _3859;
    wire _3858;
    wire _3856;
    wire _3857;
    wire _3855;
    wire _3854;
    wire _3853;
    wire [2:0] _3852;
    reg _3860;
    wire _3850;
    wire _3849;
    wire _3847;
    wire _3848;
    wire _3846;
    wire _3845;
    wire _3844;
    wire [2:0] _3843;
    reg _3851;
    wire _3841;
    wire _3840;
    wire _3838;
    wire _3839;
    wire _3837;
    wire _3836;
    wire _3835;
    wire [2:0] _3834;
    reg _3842;
    wire _3832;
    wire _3831;
    wire _3829;
    wire _3830;
    wire _3828;
    wire _3827;
    wire _3826;
    wire [2:0] _3825;
    reg _3833;
    wire _3823;
    wire _3822;
    wire _3820;
    wire _3821;
    wire _3819;
    wire _3818;
    wire _3817;
    wire [2:0] _3816;
    reg _3824;
    wire _3814;
    wire _3813;
    wire _3811;
    wire _3812;
    wire _3810;
    wire _3809;
    wire _3808;
    wire [2:0] _3807;
    reg _3815;
    wire _3805;
    wire _3804;
    wire _3802;
    wire _3803;
    wire _3801;
    wire _3800;
    wire [3:0] _6142;
    wire [7:0] _6144;
    wire [5:0] _6138;
    wire [7:0] _6140;
    wire [6:0] _6134;
    wire [7:0] _6136;
    wire _6133;
    wire [7:0] _6137;
    wire _6132;
    wire [7:0] _6141;
    wire _6131;
    wire [7:0] _6145;
    wire [7:0] _6146;
    wire [3:0] _3784;
    wire [7:0] _3786;
    wire [5:0] _3780;
    wire [7:0] _3782;
    wire [6:0] _3776;
    wire [7:0] _3778;
    wire [7:0] _3773;
    wire [7:0] _3772;
    reg [7:0] _3775;
    wire _3765;
    wire [7:0] _3779;
    wire _3764;
    wire [7:0] _3783;
    wire _3763;
    wire [7:0] _3787;
    wire _3750;
    wire f_a_tx_en;
    wire [7:0] _3788;
    wire [7:0] _6129;
    wire [7:0] _6125;
    wire [7:0] _6123;
    wire [7:0] _6122;
    wire [7:0] _6121;
    wire [7:0] _6120;
    reg [7:0] _6124;
    wire [7:0] _6126;
    wire [7:0] _6127;
    wire [7:0] _3737;
    wire [7:0] _3735;
    wire [7:0] _3734;
    wire [7:0] _3733;
    wire [7:0] _3732;
    reg [7:0] _3736;
    wire [7:0] f_a_mask;
    wire [7:0] _6118;
    wire [7:0] _6119;
    wire [7:0] _6128;
    wire [7:0] _6130;
    wire [7:0] _6147;
    wire _3726;
    wire f_drive;
    wire _3728;
    wire [7:0] _6148;
    wire [6:0] _2782;
    wire _2783;
    wire [6:0] _2780;
    wire _2781;
    wire _2784;
    wire [31:0] _141;
    wire [31:0] _6111;
    wire [31:0] _3985;
    wire [30:0] _3983;
    wire [31:0] _3984;
    wire [31:0] _3986;
    wire [30:0] _3980;
    wire [31:0] _3981;
    wire [30:0] _3973;
    wire [31:0] _3974;
    wire [31:0] _3976;
    wire [30:0] _3970;
    wire [31:0] _3971;
    wire [30:0] _3963;
    wire [31:0] _3964;
    wire [31:0] _3966;
    wire [30:0] _3960;
    wire [31:0] _3961;
    wire [30:0] _3953;
    wire [31:0] _3954;
    wire [31:0] _3956;
    wire [30:0] _3950;
    wire [31:0] _3951;
    wire [30:0] _3943;
    wire [31:0] _3944;
    wire [31:0] _3946;
    wire [30:0] _3940;
    wire [31:0] _3941;
    wire [30:0] _3933;
    wire [31:0] _3934;
    wire [31:0] _3936;
    wire [30:0] _3930;
    wire [31:0] _3931;
    wire [30:0] _3923;
    wire [31:0] _3924;
    wire [31:0] _3926;
    wire [30:0] _3920;
    wire [31:0] _3921;
    wire [30:0] _3913;
    wire [31:0] _3914;
    wire [31:0] _3916;
    wire [30:0] _3910;
    wire [31:0] _3911;
    wire [7:0] _3904;
    wire [7:0] _3903;
    wire [7:0] _3902;
    wire [7:0] _3901;
    wire [7:0] _3900;
    wire [7:0] _3899;
    wire [7:0] _3898;
    wire [7:0] _3897;
    wire [7:0] _3896;
    wire [7:0] _3895;
    wire [7:0] _3894;
    wire [7:0] _3893;
    wire [7:0] _3892;
    wire [7:0] _3891;
    wire [7:0] _3890;
    wire [7:0] _3889;
    wire [3:0] _3886;
    wire [3:0] _3888;
    reg [7:0] _3905;
    wire [23:0] _3885;
    wire [31:0] _3906;
    wire _3883;
    wire _3884;
    wire [31:0] _3988;
    wire [31:0] _3881;
    wire [31:0] _3989;
    wire [31:0] _142;
    reg [31:0] _3879;
    wire [31:0] _3907;
    wire _3908;
    wire [31:0] _3917;
    wire _3918;
    wire [31:0] _3927;
    wire _3928;
    wire [31:0] _3937;
    wire _3938;
    wire [31:0] _3947;
    wire _3948;
    wire [31:0] _3957;
    wire _3958;
    wire [31:0] _3967;
    wire _3968;
    wire [31:0] _3977;
    wire _3978;
    wire [31:0] _3987;
    wire [31:0] _6112;
    wire f_sw_match;
    wire _6114;
    wire _6116;
    wire _6105;
    wire _6106;
    wire _6108;
    wire _6110;
    wire [12:0] _3992;
    wire [12:0] _3993;
    wire [12:0] _3991;
    wire [12:0] _3994;
    wire [12:0] _143;
    reg [12:0] f_sw_cnt;
    wire f_sw_last;
    wire _6101;
    wire _145;
    wire _6095;
    wire _6096;
    wire _6097;
    wire _6098;
    wire _6103;
    wire _3875;
    wire [1:0] _6087;
    wire [1:0] _6083;
    wire [1:0] _2908;
    wire _6074;
    wire [1:0] _6076;
    wire _6073;
    wire [1:0] _6078;
    wire _6072;
    wire [1:0] _6080;
    wire [1:0] _6081;
    wire [7:0] _1498;
    wire _1500;
    wire _1491;
    wire [15:0] _1486;
    wire _1487;
    wire _1488;
    wire _1485;
    wire _1489;
    wire _1492;
    wire [3:0] _1482;
    wire _1484;
    wire _1493;
    wire _1480;
    wire _1476;
    wire _1477;
    wire _1474;
    wire _1478;
    wire _1481;
    wire _1472;
    wire [15:0] _1467;
    wire _1468;
    wire _1465;
    wire _1469;
    wire _1463;
    wire _1470;
    wire _1473;
    wire [1:0] _1462;
    reg _1494;
    wire _1461;
    wire _1495;
    wire _1454;
    wire _1453;
    wire _1455;
    wire _1456;
    wire _1457;
    wire [3:0] _1451;
    reg _1458;
    wire _1459;
    wire [15:0] _1446;
    wire _1448;
    wire [16:0] _1441;
    wire [15:0] _1436;
    wire [15:0] _1435;
    wire _1433;
    wire _1434;
    wire [15:0] _1437;
    wire [16:0] _1438;
    wire [16:0] _1439;
    reg [16:0] _1442;
    wire _1443;
    wire _1444;
    wire [15:0] _1428;
    wire _1430;
    wire [13:0] _1420;
    wire [16:0] _1421;
    wire [15:0] _1417;
    wire [15:0] _1416;
    wire _1414;
    wire _1415;
    wire [15:0] _1418;
    wire [16:0] _1419;
    wire [16:0] _1422;
    reg [16:0] _1425;
    wire [16:0] _1412;
    wire _1426;
    wire _1427;
    wire _1431;
    wire _1445;
    wire [1:0] _1354;
    reg [15:0] _1409;
    wire _1411;
    wire _1449;
    wire [7:0] _1403;
    wire _1405;
    wire _1406;
    wire _1402;
    wire _1407;
    wire [7:0] _1396;
    wire [7:0] _1394;
    wire [7:0] _1395;
    wire [7:0] _1397;
    wire _1399;
    wire _1400;
    wire _1408;
    wire _1450;
    wire _1460;
    wire _1496;
    wire _1497;
    wire _1501;
    wire f_fire3;
    wire [7:0] _947;
    wire _949;
    wire _935;
    wire _931;
    wire _932;
    wire _929;
    wire _933;
    wire _936;
    wire [3:0] _926;
    wire _928;
    wire _937;
    wire _921;
    wire _917;
    wire _918;
    wire _915;
    wire _919;
    wire _922;
    wire _913;
    wire [15:0] _908;
    wire _909;
    wire _903;
    wire _910;
    wire _901;
    wire _911;
    wire _914;
    wire [1:0] _900;
    reg _938;
    wire _899;
    wire _939;
    wire _814;
    wire _813;
    wire _815;
    wire _819;
    wire _820;
    wire [3:0] _811;
    reg _891;
    wire _892;
    wire [15:0] _806;
    wire _808;
    wire [15:0] _796;
    wire [15:0] _795;
    wire _793;
    wire _794;
    wire [15:0] _797;
    wire [16:0] _798;
    wire [16:0] _799;
    reg [16:0] _802;
    wire _803;
    wire _804;
    wire [15:0] _788;
    wire _790;
    wire [16:0] _781;
    wire [15:0] _535;
    wire [15:0] _534;
    wire _532;
    wire _533;
    wire [15:0] _536;
    wire [16:0] _537;
    wire [16:0] _782;
    reg [16:0] _785;
    wire [16:0] _525;
    wire _786;
    wire _787;
    wire _791;
    wire _805;
    wire [1:0] _511;
    reg [15:0] _521;
    wire _523;
    wire _809;
    wire [7:0] _505;
    wire _507;
    wire _508;
    wire _491;
    wire _509;
    wire [7:0] _484;
    wire [7:0] _482;
    wire [7:0] _483;
    wire [7:0] _485;
    wire _487;
    wire [127:0] _462;
    wire [2:0] _6057;
    wire [5:0] _1510;
    wire [5:0] _147;
    wire [5:0] _4011;
    wire [5:0] _149;
    wire [5:0] _3998;
    wire [5:0] _150;
    reg [5:0] _3997;
    wire _4001;
    wire [5:0] _4002;
    wire [5:0] _4003;
    wire [5:0] _4012;
    wire _3999;
    wire [5:0] _4013;
    wire [5:0] _4014;
    wire [5:0] _151;
    reg [5:0] _1511;
    wire [5:0] _4007;
    wire [5:0] _4006;
    wire [5:0] _4005;
    wire [5:0] _4004;
    reg [5:0] _4008;
    wire _4009;
    wire _4010;
    wire [2:0] _6053;
    wire _6048;
    wire [2:0] _6050;
    wire [7:0] _2899;
    wire _2901;
    wire _2902;
    wire _2897;
    wire _2898;
    wire f_unexp_now;
    wire _4018;
    wire _4019;
    wire _4021;
    wire _4022;
    wire _4017;
    wire _4015;
    wire _4023;
    wire _152;
    reg _2894;
    wire _2895;
    wire [15:0] _6042;
    wire [15:0] _6038;
    wire [15:0] _6039;
    wire _6035;
    wire _6036;
    wire _6037;
    wire [15:0] _6040;
    wire [2:0] _5920;
    wire [2:0] _5918;
    wire [2:0] _5917;
    wire [2:0] _5916;
    wire [2:0] _5915;
    wire [7:0] _1293;
    wire _1295;
    wire _1286;
    wire _1282;
    wire _1283;
    wire _1280;
    wire _1284;
    wire _1287;
    wire [3:0] _1277;
    wire _1279;
    wire _1288;
    wire _1275;
    wire _1271;
    wire _1272;
    wire _1269;
    wire _1273;
    wire _1276;
    wire _1267;
    wire [15:0] _1262;
    wire _1263;
    wire _1257;
    wire _1264;
    wire _1255;
    wire _1265;
    wire _1268;
    wire [1:0] _1254;
    reg _1289;
    wire _1253;
    wire _1290;
    wire _1246;
    wire _1245;
    wire _1247;
    wire _1248;
    wire _1249;
    wire [3:0] _1243;
    reg _1250;
    wire _1251;
    wire [15:0] _1238;
    wire _1240;
    wire [15:0] _1228;
    wire [15:0] _1227;
    wire _1225;
    wire _1226;
    wire [15:0] _1229;
    wire [16:0] _1230;
    wire [16:0] _1231;
    reg [16:0] _1234;
    wire _1235;
    wire _1236;
    wire [15:0] _1220;
    wire _1222;
    wire [16:0] _1213;
    wire [15:0] _1165;
    wire [15:0] _1164;
    wire _1162;
    wire _1163;
    wire [15:0] _1166;
    wire [16:0] _1167;
    wire [16:0] _1214;
    reg [16:0] _1217;
    wire [16:0] _1160;
    wire _1218;
    wire _1219;
    wire _1223;
    wire _1237;
    wire [1:0] _1156;
    reg [15:0] _1157;
    wire _1159;
    wire _1241;
    wire [7:0] _1150;
    wire _1152;
    wire _1153;
    wire _1149;
    wire _1154;
    wire [7:0] _1143;
    wire [7:0] _1141;
    wire [7:0] _1142;
    wire [7:0] _1144;
    wire _1146;
    wire _1147;
    wire _1155;
    wire _1242;
    wire _1252;
    wire _1291;
    wire _1292;
    wire _1296;
    wire f_fire2;
    wire [1:0] _1300;
    wire [1:0] f_policy;
    wire _981;
    wire f_valid3;
    wire [7:0] _971;
    wire f_valid2;
    wire [7:0] _965;
    wire [7:0] _959;
    wire [7:0] _953;
    wire [7:0] _954;
    wire [7:0] _960;
    wire [7:0] _966;
    wire [7:0] f_relevant;
    wire [7:0] _973;
    wire _975;
    wire _976;
    wire f_amb_now;
    wire _978;
    wire _982;
    wire [7:0] _945;
    wire [7:0] _4028;
    wire [7:0] _4029;
    wire _4025;
    wire [7:0] _4027;
    wire _4024;
    wire [7:0] _4030;
    wire [7:0] _4032;
    wire [7:0] _153;
    reg [7:0] _944;
    wire [7:0] f_multi_eff;
    wire [7:0] _1136;
    wire _1138;
    wire _1129;
    wire _1125;
    wire _1126;
    wire _1123;
    wire _1127;
    wire _1130;
    wire [15:0] _923;
    wire _4037;
    wire _4036;
    wire _4038;
    wire _4035;
    wire _4039;
    wire _4034;
    wire _4040;
    wire [14:0] _4033;
    wire [15:0] _4041;
    wire [15:0] _154;
    reg [15:0] _925;
    wire [3:0] _1120;
    wire _1122;
    wire _1131;
    wire _1118;
    wire _1114;
    wire _1115;
    wire _1112;
    wire _1116;
    wire _1119;
    wire _1110;
    wire [15:0] _1105;
    wire _1106;
    wire _1100;
    wire _1107;
    wire _1098;
    wire _1108;
    wire _1111;
    wire [1:0] _1097;
    reg _1132;
    wire [1:0] _156;
    wire [1:0] _4042;
    wire [1:0] _157;
    reg [1:0] _896;
    wire _898;
    wire _1096;
    wire _1133;
    wire _4046;
    wire _4044;
    wire _4047;
    wire _4049;
    wire _4051;
    wire _158;
    reg _890;
    wire [7:0] _4549;
    wire _4550;
    wire [7:0] _4515;
    wire [7:0] _4516;
    wire [15:0] _4517;
    wire [15:0] _4511;
    wire [14:0] _4509;
    wire [15:0] _4510;
    wire [15:0] _4512;
    wire [14:0] _4506;
    wire [15:0] _4507;
    wire [14:0] _4499;
    wire [15:0] _4500;
    wire [15:0] _4502;
    wire [14:0] _4496;
    wire [15:0] _4497;
    wire [14:0] _4489;
    wire [15:0] _4490;
    wire [15:0] _4492;
    wire [14:0] _4486;
    wire [15:0] _4487;
    wire [14:0] _4479;
    wire [15:0] _4480;
    wire [15:0] _4482;
    wire [14:0] _4476;
    wire [15:0] _4477;
    wire [14:0] _4469;
    wire [15:0] _4470;
    wire [15:0] _4472;
    wire [14:0] _4466;
    wire [15:0] _4467;
    wire [14:0] _4459;
    wire [15:0] _4460;
    wire [15:0] _4462;
    wire [14:0] _4456;
    wire [15:0] _4457;
    wire [14:0] _4449;
    wire [15:0] _4450;
    wire [15:0] _4452;
    wire [14:0] _4446;
    wire [15:0] _4447;
    wire [14:0] _4439;
    wire [15:0] _4440;
    wire [15:0] _4442;
    wire [14:0] _4436;
    wire [15:0] _4437;
    wire [15:0] _4432;
    wire [15:0] _4433;
    wire _4434;
    wire [15:0] _4443;
    wire _4444;
    wire [15:0] _4453;
    wire _4454;
    wire [15:0] _4463;
    wire _4464;
    wire [15:0] _4473;
    wire _4474;
    wire [15:0] _4483;
    wire _4484;
    wire [15:0] _4493;
    wire _4494;
    wire [15:0] _4503;
    wire _4504;
    wire [15:0] _4513;
    wire [7:0] _4427;
    wire [6:0] _4424;
    wire [7:0] _4426;
    wire [7:0] _4428;
    wire [6:0] _4421;
    wire [7:0] _4423;
    wire [6:0] _4414;
    wire [7:0] _4416;
    wire [7:0] _4418;
    wire [6:0] _4411;
    wire [7:0] _4413;
    wire [6:0] _4404;
    wire [7:0] _4406;
    wire [7:0] _4408;
    wire [6:0] _4401;
    wire [7:0] _4403;
    wire [6:0] _4394;
    wire [7:0] _4396;
    wire [7:0] _4398;
    wire [6:0] _4391;
    wire [7:0] _4393;
    wire [6:0] _4384;
    wire [7:0] _4386;
    wire [7:0] _4388;
    wire [6:0] _4381;
    wire [7:0] _4383;
    wire [6:0] _4374;
    wire [7:0] _4376;
    wire [7:0] _4378;
    wire [6:0] _4371;
    wire [7:0] _4373;
    wire [6:0] _4364;
    wire [7:0] _4366;
    wire [7:0] _4368;
    wire [6:0] _4361;
    wire [7:0] _4363;
    wire [6:0] _4354;
    wire [7:0] _4356;
    wire [7:0] _4358;
    wire [6:0] _4351;
    wire [7:0] _4353;
    reg [7:0] _4347;
    wire _4073;
    wire [7:0] _4348;
    wire [7:0] _4072;
    wire [7:0] _4349;
    wire _4350;
    wire [7:0] _4359;
    wire _4360;
    wire [7:0] _4369;
    wire _4370;
    wire [7:0] _4379;
    wire _4380;
    wire [7:0] _4389;
    wire _4390;
    wire [7:0] _4399;
    wire _4400;
    wire [7:0] _4409;
    wire _4410;
    wire [7:0] _4419;
    wire _4420;
    wire [7:0] _4429;
    wire [15:0] _4430;
    wire _4066;
    wire [15:0] _4069;
    wire _4521;
    wire [15:0] _4523;
    wire [15:0] _4519;
    wire [15:0] _4524;
    wire [15:0] _159;
    reg [15:0] _2389;
    wire _4540;
    wire _4536;
    wire _4534;
    wire _4535;
    wire _4537;
    wire _4532;
    wire _4538;
    wire _4542;
    wire _4544;
    wire _160;
    reg _4064;
    wire [15:0] _4070;
    reg [15:0] _4518;
    wire _4548;
    wire _4546;
    wire _4551;
    wire _4057;
    reg _4060;
    wire _4056;
    wire _4061;
    wire _4552;
    wire [1:0] _4052;
    wire _4054;
    wire _4055;
    wire _4554;
    wire _161;
    reg _886;
    wire [15:0] _4561;
    wire [15:0] _4562;
    wire _4564;
    wire _4555;
    wire _4565;
    wire _4567;
    wire _4568;
    wire _4569;
    wire _4570;
    wire _4572;
    wire _4574;
    wire _162;
    reg _883;
    wire [2:0] _164;
    wire [1:0] _877;
    wire _879;
    wire _880;
    wire _887;
    wire [15:0] _166;
    wire [15:0] _168;
    wire [15:0] _4612;
    wire [15:0] _4613;
    wire [15:0] _4614;
    wire _4616;
    wire _4587;
    wire _4588;
    wire _4590;
    wire _4591;
    wire _4592;
    wire _4593;
    wire _4595;
    wire _169;
    reg g_crc_bad;
    wire _4589;
    wire _4606;
    wire [5:0] _4604;
    wire _4605;
    wire _4607;
    wire _4608;
    wire _4609;
    wire _4610;
    wire _4611;
    wire _4599;
    wire _4597;
    wire _4596;
    wire _4598;
    wire _4600;
    wire _170;
    reg g_resid_chk;
    wire _4617;
    wire _4619;
    wire _4621;
    wire _171;
    reg _876;
    wire _4625;
    wire _4623;
    wire _4626;
    wire _4628;
    wire _4630;
    wire _172;
    reg _868;
    wire [15:0] _4637;
    wire [15:0] _4638;
    wire _4640;
    wire _4631;
    wire _4641;
    wire _4643;
    wire _4644;
    wire _4645;
    wire _4646;
    wire _4648;
    wire _4650;
    wire _173;
    reg _865;
    wire [15:0] _175;
    wire [15:0] _177;
    wire [15:0] _4688;
    wire [15:0] _4689;
    wire [15:0] _4690;
    wire _4692;
    wire _4663;
    wire _4664;
    wire _4666;
    wire _4667;
    wire _4668;
    wire _4669;
    wire _4671;
    wire _178;
    reg g_crc_bad_0;
    wire _4665;
    wire _4682;
    wire _4681;
    wire _4683;
    wire _4684;
    wire _4685;
    wire _4686;
    wire _4687;
    wire _4675;
    wire _4673;
    wire _4672;
    wire _4674;
    wire _4676;
    wire _179;
    reg g_resid_chk_0;
    wire _4693;
    wire _4695;
    wire _4697;
    wire _180;
    reg _862;
    wire [6:0] _182;
    wire [6:0] _853;
    wire _854;
    wire _851;
    wire _849;
    wire _847;
    wire _845;
    wire _843;
    wire _841;
    wire _839;
    wire _838;
    wire _840;
    wire _842;
    wire _844;
    wire _846;
    wire _848;
    wire _850;
    wire f_flag6;
    wire [5:0] _836;
    wire [5:0] _4735;
    wire [5:0] _4733;
    wire [5:0] _4736;
    wire [5:0] _4729;
    wire [5:0] _4730;
    wire _4725;
    wire _4719;
    wire _4720;
    wire _4708;
    wire _4707;
    wire _4709;
    wire _4702;
    wire _4703;
    wire _4710;
    wire _4699;
    wire _4698;
    wire _4700;
    wire _4701;
    wire _4712;
    wire _183;
    reg _4706;
    wire _4721;
    wire _4718;
    wire _4722;
    wire _4715;
    wire _4716;
    wire _4527;
    wire _4525;
    wire _4526;
    wire _4528;
    reg _4531;
    wire _4713;
    wire _4714;
    wire _4717;
    wire _4723;
    wire _184;
    wire _4726;
    wire _4724;
    wire _4727;
    wire [5:0] _4738;
    reg [5:0] _4741;
    wire [5:0] f_rx_rc;
    wire _3493;
    wire _3510;
    wire _187;
    wire _3511;
    wire _3496;
    wire _3494;
    wire _4748;
    wire _4744;
    wire _4742;
    wire _4743;
    wire _4745;
    wire _4749;
    wire f_rx_push;
    wire _3495;
    wire _3497;
    wire _4731;
    wire [5:0] _4737;
    wire [5:0] _4750;
    reg [5:0] _4753;
    wire [5:0] f_rx_used;
    wire _837;
    wire _833;
    wire [6:0] _4773;
    wire [7:0] _4774;
    wire [3:0] _4769;
    wire [7:0] _4770;
    wire [5:0] _4766;
    wire [7:0] _4767;
    wire [6:0] _4763;
    wire [7:0] _4764;
    wire [1:0] _3769;
    wire _3767;
    wire [1:0] _3770;
    reg [7:0] _4772;
    wire [7:0] _4775;
    wire _4761;
    wire _4760;
    wire _4759;
    wire _4758;
    wire _4757;
    wire _4756;
    wire _4755;
    wire _4754;
    wire [7:0] _4762;
    wire [7:0] _4344;
    reg [7:0] _4776;
    wire [7:0] _4777;
    wire [7:0] _190;
    reg [7:0] f_tx_sr;
    wire _829;
    wire [7:0] _192;
    wire [7:0] _4788;
    wire [7:0] _194;
    wire _196;
    wire [7:0] _4789;
    wire [7:0] _4786;
    wire [1:0] _4783;
    wire [1:0] _4781;
    wire [1:0] _4780;
    wire [1:0] _4779;
    wire [1:0] _4778;
    reg [1:0] _4782;
    wire [1:0] _4784;
    reg [7:0] _4790;
    wire [7:0] _4791;
    wire [7:0] _197;
    reg [7:0] _823;
    wire _825;
    wire f_tx_head_mark;
    wire [5:0] _5899;
    wire [5:0] _5897;
    wire [5:0] _5900;
    wire _2547;
    wire _4146;
    wire _4143;
    wire _199;
    wire _4144;
    wire _2543;
    wire _2544;
    wire _2175;
    wire [2:0] _2169;
    wire _2164;
    wire g_tx_bit;
    wire _2165;
    wire _2166;
    wire _2167;
    wire [2:0] _2170;
    wire _2172;
    wire _2173;
    wire _2138;
    wire _2174;
    wire _2176;
    reg _2179;
    wire _2131;
    wire [5:0] _2122;
    wire _2123;
    wire _2124;
    wire [9:0] _2118;
    wire _2120;
    wire _2121;
    wire _2125;
    wire _5886;
    wire _5887;
    wire _5888;
    wire [1:0] _5891;
    wire _5879;
    wire _5880;
    wire _5881;
    wire _5882;
    wire [1:0] _5884;
    wire [2:0] _5865;
    wire [2:0] _5862;
    wire _5858;
    wire _5856;
    wire _5857;
    wire _5859;
    wire [2:0] _5863;
    wire _5854;
    wire [2:0] _5866;
    wire _5867;
    wire [2:0] _5848;
    wire _5844;
    wire _5842;
    wire _5843;
    wire _5845;
    wire [2:0] _5849;
    wire _5840;
    wire [2:0] _5851;
    wire _5852;
    wire _5868;
    wire _5869;
    wire _5870;
    wire _5836;
    wire _5834;
    wire _5837;
    wire [15:0] _5829;
    wire _5830;
    wire _5827;
    wire _5831;
    wire _5825;
    wire _5826;
    wire _5832;
    wire _5838;
    wire _5871;
    wire [1:0] _5873;
    wire [1:0] _5875;
    wire [1:0] _5821;
    wire _5815;
    wire [1:0] _5817;
    wire [1:0] _5819;
    wire [1:0] _5822;
    wire _4822;
    wire _4823;
    wire _200;
    reg _4794;
    wire _4835;
    wire _4833;
    wire _4834;
    reg _4836;
    wire _4837;
    wire _4838;
    wire _4830;
    wire _4827;
    wire _4824;
    wire _4825;
    wire _4828;
    wire _4829;
    wire _4831;
    wire _4839;
    wire _4841;
    wire _4843;
    wire _4845;
    wire _4847;
    wire _201;
    reg f_lane0_out;
    wire _2435;
    wire _2436;
    wire _2070;
    wire _2067;
    wire [13:0] _2058;
    wire [15:0] _2059;
    wire [14:0] _2055;
    wire [15:0] _2056;
    wire [15:0] _2060;
    wire [14:0] _2052;
    wire [15:0] _2053;
    wire _2050;
    wire [15:0] _2061;
    reg [15:0] _2064;
    wire _2065;
    wire _2049;
    wire _2066;
    wire _2041;
    wire [17:0] _2018;
    wire [18:0] _2014;
    wire [18:0] _2012;
    reg [18:0] _2015;
    wire _2016;
    wire _2017;
    wire [18:0] _2019;
    wire [17:0] _2010;
    wire _2008;
    wire _2009;
    wire [18:0] _2011;
    wire _2020;
    wire [17:0] _2005;
    wire _2000;
    wire _1999;
    wire _2001;
    wire [16:0] _1995;
    wire _1988;
    wire [1:0] _1989;
    wire [3:0] _1990;
    wire [7:0] _1991;
    wire [15:0] _1992;
    wire [16:0] _1993;
    wire [16:0] _1986;
    wire [16:0] _1994;
    wire _1979;
    wire _5807;
    wire _5804;
    wire _5805;
    wire _5806;
    wire _2044;
    wire _2045;
    wire [15:0] _1985;
    wire [15:0] _5790;
    wire [15:0] _5791;
    wire [15:0] _5792;
    wire [15:0] _5794;
    wire [15:0] _5796;
    wire _4879;
    wire [16:0] _4871;
    reg [16:0] _4874;
    wire [16:0] _4866;
    wire [16:0] _4865;
    wire [16:0] _4867;
    reg [16:0] _4870;
    wire [7:0] _203;
    wire [8:0] _4883;
    wire [7:0] _4885;
    wire [7:0] _4886;
    wire [7:0] _4887;
    wire [7:0] _4889;
    wire [7:0] _204;
    reg [7:0] _4856;
    wire [8:0] _4882;
    wire [8:0] _4884;
    wire _4890;
    wire _4891;
    wire _4892;
    wire _4894;
    wire _205;
    reg g_extra;
    wire [16:0] _4875;
    wire [16:0] _4861;
    wire _4876;
    wire _4859;
    wire _4858;
    wire _4860;
    wire _4877;
    wire _4880;
    wire _4857;
    wire _4881;
    wire [15:0] _5798;
    wire _4852;
    wire _5787;
    wire _5780;
    wire _2729;
    wire _2722;
    wire [2:0] _207;
    wire [2:0] _5769;
    wire [2:0] _5770;
    wire [2:0] _5765;
    wire _5761;
    wire _5759;
    wire _5760;
    wire _5762;
    wire [2:0] _5766;
    wire _5757;
    wire [2:0] _5771;
    wire [2:0] _5772;
    wire [2:0] _5751;
    wire [2:0] _5752;
    wire [2:0] _5747;
    wire _5743;
    wire _5741;
    wire _5742;
    wire _5744;
    wire [2:0] _5748;
    wire _5739;
    wire [2:0] _5753;
    wire [7:0] _4910;
    wire [7:0] _4911;
    wire [7:0] _208;
    reg [7:0] g_lim;
    wire [15:0] _2114;
    wire [15:0] _210;
    wire [14:0] _4635;
    wire [15:0] _4636;
    wire [15:0] _4912;
    wire [15:0] _4913;
    wire [15:0] _4914;
    wire [15:0] _4916;
    wire [15:0] _211;
    reg [15:0] g_sr;
    wire [3:0] _4902;
    wire [3:0] _213;
    wire _4903;
    wire [3:0] _4904;
    wire [7:0] _4906;
    wire [5:0] _215;
    wire [7:0] _4900;
    wire [7:0] _4907;
    wire [15:0] _4908;
    wire _4909;
    wire _4937;
    wire [5:0] _4923;
    wire _4924;
    wire [9:0] _4919;
    wire _4921;
    wire _4917;
    wire _217;
    wire _4918;
    wire _4922;
    wire _4925;
    wire _4927;
    wire _4928;
    wire _4929;
    wire _4930;
    wire _4931;
    wire _4933;
    wire _4935;
    wire _218;
    reg g_len_cap;
    wire _4938;
    wire _4940;
    wire _219;
    reg g_len_known;
    wire [15:0] _2115;
    wire [15:0] _5731;
    wire [15:0] _5732;
    wire [15:0] _5733;
    wire _5706;
    wire _4818;
    wire _4817;
    wire _4816;
    wire _4815;
    wire _4814;
    wire _4813;
    wire _4812;
    wire _4808;
    wire _4807;
    wire _4806;
    wire _4805;
    wire _4804;
    wire _4803;
    wire _4802;
    wire [7:0] _4944;
    wire [7:0] _220;
    reg [7:0] _4943;
    wire [7:0] _221;
    wire _4338;
    wire _4339;
    wire [8:0] _4336;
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
    wire _4290;
    wire _4291;
    reg [8:0] _4292;
    wire _4284;
    wire _4285;
    reg [8:0] _4286;
    wire _4278;
    wire _4279;
    reg [8:0] _4280;
    wire _4272;
    wire _4273;
    reg [8:0] _4274;
    wire _4266;
    wire _4267;
    reg [8:0] _4268;
    wire _4260;
    wire _4261;
    reg [8:0] _4262;
    wire _4254;
    wire _4255;
    reg [8:0] _4256;
    wire _4248;
    wire _4249;
    reg [8:0] _4250;
    wire _4242;
    wire _4243;
    reg [8:0] _4244;
    wire _4236;
    wire _4237;
    reg [8:0] _4238;
    wire _4230;
    wire _4231;
    reg [8:0] _4232;
    wire _4224;
    wire _4225;
    reg [8:0] _4226;
    wire _4218;
    wire _4219;
    reg [8:0] _4220;
    wire _4212;
    wire _4213;
    reg [8:0] _4214;
    wire _4206;
    wire _4207;
    reg [8:0] _4208;
    wire _4200;
    wire _4201;
    reg [8:0] _4202;
    wire _4194;
    wire _4195;
    reg [8:0] _4196;
    wire _4188;
    wire _4189;
    reg [8:0] _4190;
    wire _4182;
    wire _4183;
    reg [8:0] _4184;
    wire _4176;
    wire _4177;
    reg [8:0] _4178;
    wire _4170;
    wire _4171;
    reg [8:0] _4172;
    wire _4164;
    wire _4165;
    reg [8:0] _4166;
    wire _4158;
    wire _4159;
    reg [8:0] _4160;
    wire [4:0] _4946;
    wire [4:0] _4947;
    wire [4:0] _222;
    reg [4:0] _4150;
    wire _4152;
    wire _4153;
    wire [7:0] _4955;
    wire [7:0] _4953;
    wire [7:0] _4956;
    wire [7:0] _223;
    reg [7:0] _4952;
    wire [7:0] _5062;
    wire [7:0] _4964;
    wire [7:0] _4962;
    wire [7:0] _4965;
    wire [7:0] _4966;
    wire [7:0] _224;
    reg [7:0] _4961;
    wire _4126;
    wire [7:0] _4128;
    wire _4124;
    wire [7:0] _4125;
    wire [7:0] _4129;
    wire [1:0] _4119;
    wire [7:0] _4121;
    wire [1:0] _4117;
    wire [7:0] _4118;
    wire [7:0] _4122;
    wire [2:0] _4112;
    wire [7:0] _4114;
    wire [2:0] _4110;
    wire [7:0] _4111;
    wire [7:0] _4115;
    wire [3:0] _4105;
    wire [7:0] _4107;
    wire [3:0] _4103;
    wire [7:0] _4104;
    wire [7:0] _4108;
    wire [4:0] _4098;
    wire [7:0] _4100;
    wire [4:0] _4096;
    wire [7:0] _4097;
    wire [7:0] _4101;
    wire [5:0] _4091;
    wire [7:0] _4093;
    wire [5:0] _4089;
    wire [7:0] _4090;
    wire [7:0] _4094;
    wire [6:0] _4084;
    wire [7:0] _4086;
    wire [6:0] _4082;
    wire [7:0] _4083;
    wire [7:0] _4087;
    wire _4970;
    wire _4972;
    wire _4968;
    wire _4974;
    wire _4975;
    wire _225;
    reg f_rx_msb;
    wire [7:0] _4080;
    wire [2:0] _4075;
    wire [2:0] _4076;
    reg [7:0] _4130;
    wire [3:0] _5019;
    wire [3:0] _5018;
    wire [7:0] _5020;
    wire [1:0] _5016;
    wire [5:0] _5015;
    wire [7:0] _5017;
    wire _5013;
    wire [6:0] _5012;
    wire [7:0] _5014;
    reg [7:0] _5021;
    wire [3:0] _5009;
    wire [3:0] _5008;
    wire [7:0] _5010;
    wire [5:0] _5006;
    wire [1:0] _5005;
    wire [7:0] _5007;
    wire [6:0] _5003;
    reg [7:0] _5000;
    wire [3:0] _4993;
    wire [7:0] _4994;
    wire [5:0] _4989;
    wire [7:0] _4990;
    wire [6:0] _4985;
    wire [7:0] _4986;
    wire _4983;
    wire [7:0] _4987;
    wire _4982;
    wire [7:0] _4991;
    wire _4981;
    wire [7:0] _4995;
    wire [7:0] _5001;
    wire _5002;
    wire [7:0] _5004;
    reg [7:0] _5011;
    reg [7:0] _5022;
    wire [7:0] _5023;
    wire [7:0] _226;
    reg [7:0] f_rx_sr;
    wire [7:0] _4131;
    reg [7:0] f_eng_d;
    wire _4963;
    wire _5052;
    wire _4957;
    wire _4958;
    wire _5050;
    wire [3:0] _5039;
    wire [1:0] _4979;
    wire [4:0] _228;
    wire [2:0] _4976;
    wire _4977;
    wire [1:0] _4980;
    reg [4:0] _5036;
    wire [4:0] _5031;
    wire [4:0] _5037;
    wire _5038;
    wire [3:0] _5041;
    wire _5027;
    wire [3:0] _5029;
    wire _5025;
    wire [3:0] _5042;
    wire _5024;
    wire [3:0] _5043;
    wire [3:0] _5044;
    wire [3:0] _229;
    reg [3:0] f_rx_n;
    wire _2644;
    wire _2645;
    wire [2:0] _2635;
    wire [2:0] _2634;
    wire [2:0] _2633;
    wire [2:0] _2632;
    reg [2:0] f_w_rx_pin;
    wire _2637;
    wire _2631;
    wire f_partial;
    wire _2639;
    wire _2646;
    wire [1:0] _2624;
    wire [1:0] _2623;
    wire [1:0] _2622;
    wire [1:0] _2621;
    reg [1:0] f_w_rx_op;
    wire [1:0] f_a_rx_op;
    wire _2629;
    wire _2630;
    wire _2647;
    reg f_eng_push;
    wire _2656;
    wire _2653;
    wire _2654;
    wire _2652;
    wire _2655;
    wire _2657;
    wire _5053;
    wire _231;
    reg _5047;
    wire _232;
    wire _5048;
    wire _233;
    wire _5055;
    wire _234;
    reg f_eng_wait;
    wire [7:0] _5061;
    wire _4954;
    wire _5059;
    wire _2578;
    wire _2579;
    wire _2580;
    wire _4948;
    wire _4949;
    wire _5057;
    wire _5060;
    wire _235;
    reg _2577;
    wire _2583;
    wire _2582;
    wire _2584;
    wire [7:0] _5063;
    wire [7:0] _5064;
    wire [7:0] _236;
    wire [7:0] _237;
    wire [8:0] _4139;
    wire [7:0] _239;
    wire _241;
    wire [8:0] _4138;
    wire [8:0] _4140;
    reg [8:0] _4154;
    wire [4:0] _5611;
    wire _5608;
    wire _2747;
    wire _2748;
    wire _2749;
    wire _2745;
    wire _1832;
    wire _5597;
    wire _5598;
    wire _5599;
    wire [1:0] _5602;
    wire _5590;
    wire _5591;
    wire _5592;
    wire _5593;
    wire [1:0] _5595;
    wire [2:0] _5576;
    wire [2:0] _5573;
    wire _5569;
    wire _5567;
    wire _5568;
    wire _5570;
    wire [2:0] _5574;
    wire _5565;
    wire [2:0] _5577;
    wire _5578;
    wire [2:0] _5559;
    wire _5555;
    wire _5553;
    wire _5554;
    wire _5556;
    wire [2:0] _5560;
    wire _5551;
    wire [2:0] _5562;
    wire _5563;
    wire _5579;
    wire _5580;
    wire _5581;
    wire _5547;
    wire _5545;
    wire _5548;
    wire [15:0] _5540;
    wire _5541;
    wire _5538;
    wire _5542;
    wire _5536;
    wire _5537;
    wire _5543;
    wire _5549;
    wire _5582;
    wire [1:0] _5584;
    wire [1:0] _5586;
    wire [1:0] _5532;
    wire _5526;
    wire [1:0] _5528;
    wire [1:0] _5530;
    wire [1:0] _5533;
    wire _5095;
    wire _5096;
    wire _242;
    reg _5067;
    wire _5108;
    wire _5106;
    wire _5107;
    reg _5109;
    wire _5110;
    wire _5111;
    wire _1838;
    wire _1835;
    wire _1834;
    wire _1836;
    wire _1839;
    wire _1840;
    wire _1841;
    wire _5103;
    wire _5100;
    wire _5097;
    wire _5098;
    wire _5101;
    wire _5102;
    wire _5104;
    wire _5112;
    wire _5114;
    wire _5116;
    wire _5118;
    wire _5120;
    wire _243;
    reg f_lane1_out;
    wire _2496;
    wire _2497;
    wire _2490;
    wire _2491;
    wire _2487;
    wire _245;
    wire _2484;
    wire _2485;
    wire _2486;
    wire _2488;
    wire _2492;
    wire _2493;
    wire _2498;
    wire [1:0] _5535;
    wire _1777;
    wire _1778;
    reg _1774;
    wire _1775;
    wire _1767;
    wire _1766;
    wire _1765;
    wire _1764;
    wire _1763;
    wire _1762;
    wire _1761;
    wire _1760;
    wire [2:0] _247;
    reg _1768;
    reg _1771;
    wire _1776;
    wire _249;
    wire _1779;
    wire _1758;
    wire _1755;
    wire [13:0] _1746;
    wire [15:0] _1747;
    wire [14:0] _1743;
    wire [15:0] _1744;
    wire [15:0] _1748;
    wire [14:0] _1740;
    wire [15:0] _1741;
    wire _1738;
    wire [15:0] _1749;
    reg [15:0] _1752;
    wire _1753;
    wire _1737;
    wire _1754;
    wire _1729;
    wire [17:0] _1706;
    wire [18:0] _1700;
    reg [18:0] _1703;
    wire _1704;
    wire _1705;
    wire [18:0] _1707;
    wire [17:0] _1698;
    wire _1696;
    wire _1697;
    wire [18:0] _1699;
    wire _1708;
    wire [17:0] _1693;
    wire _1688;
    wire _1687;
    wire _1689;
    wire [16:0] _1683;
    wire _1676;
    wire [1:0] _1677;
    wire [3:0] _1678;
    wire [7:0] _1679;
    wire [15:0] _1680;
    wire [16:0] _1681;
    wire [16:0] _1674;
    wire [16:0] _1682;
    wire _1667;
    wire _5522;
    wire _5519;
    wire _5520;
    wire _5521;
    wire _1732;
    wire _1733;
    wire [15:0] _1673;
    wire [15:0] _5505;
    wire [15:0] _5506;
    wire [15:0] _5507;
    wire [15:0] _5509;
    wire [15:0] _5511;
    wire _5152;
    wire [16:0] _5144;
    reg [16:0] _5147;
    wire [16:0] _5138;
    wire [16:0] _5140;
    reg [16:0] _5143;
    wire [7:0] _251;
    wire [8:0] _5156;
    wire [7:0] _5158;
    wire [7:0] _5159;
    wire [7:0] _5160;
    wire [7:0] _5162;
    wire [7:0] _252;
    reg [7:0] _5129;
    wire [8:0] _5155;
    wire [8:0] _5157;
    wire _5163;
    wire _5164;
    wire _5165;
    wire _5167;
    wire _253;
    reg g_extra_0;
    wire [16:0] _5148;
    wire [16:0] _5134;
    wire _5149;
    wire _1735;
    wire _1736;
    wire _5132;
    wire _5131;
    wire _5133;
    wire _5150;
    wire _5153;
    wire _5130;
    wire _5154;
    wire [15:0] _5513;
    wire _5125;
    wire _5502;
    wire _2355;
    wire _2331;
    wire _2332;
    wire _5482;
    wire _5429;
    wire _1892;
    wire f_pkt_wr1;
    wire _1874;
    wire _1894;
    wire _1869;
    wire _1863;
    wire [2:0] _1857;
    wire _1852;
    wire g_tx_bit_0;
    wire _1853;
    wire _1854;
    wire _1855;
    wire [2:0] _1858;
    wire _1860;
    wire _1861;
    wire _1826;
    wire _1862;
    wire _1864;
    reg _1867;
    wire _1819;
    wire [5:0] _1810;
    wire _1811;
    wire _1812;
    wire [9:0] _1806;
    wire _1808;
    wire _1809;
    wire _1813;
    wire [2:0] _255;
    wire [2:0] _5421;
    wire [2:0] _5422;
    wire [2:0] _5417;
    wire _5413;
    wire _5411;
    wire _5412;
    wire _5414;
    wire [2:0] _5418;
    wire _5409;
    wire [2:0] _5423;
    wire [2:0] _5424;
    wire [2:0] _5403;
    wire [2:0] _5404;
    wire [2:0] _5399;
    wire _5395;
    wire _5393;
    wire _5394;
    wire _5396;
    wire [2:0] _5400;
    wire _5391;
    wire [2:0] _5405;
    wire [7:0] _5183;
    wire [7:0] _5184;
    wire [7:0] _256;
    reg [7:0] g_lim_0;
    wire [15:0] _1802;
    wire [15:0] _258;
    wire [14:0] _4559;
    wire [15:0] _4560;
    wire [15:0] _5185;
    wire [15:0] _5186;
    wire [15:0] _5187;
    wire [15:0] _5189;
    wire [15:0] _259;
    reg [15:0] g_sr_0;
    wire [3:0] _5175;
    wire [3:0] _261;
    wire _5176;
    wire [3:0] _5177;
    wire [7:0] _5179;
    wire [5:0] _263;
    wire [7:0] _5173;
    wire [7:0] _5180;
    wire [15:0] _5181;
    wire _5182;
    wire _5210;
    wire [5:0] _5196;
    wire _5197;
    wire [9:0] _5192;
    wire _5194;
    wire _5190;
    wire _265;
    wire _5191;
    wire _5195;
    wire _5198;
    wire _5200;
    wire _5201;
    wire _5202;
    wire _5203;
    wire _5204;
    wire _5206;
    wire _5208;
    wire _266;
    reg g_len_cap_0;
    wire _5211;
    wire _5213;
    wire _267;
    reg g_len_known_0;
    wire [15:0] _1803;
    wire [15:0] _5383;
    wire [15:0] _5384;
    wire [15:0] _5385;
    wire _5358;
    wire _5091;
    wire _5090;
    wire _5089;
    wire _5088;
    wire _5087;
    wire _5086;
    wire _5085;
    wire _5081;
    wire _5080;
    wire _5079;
    wire _5078;
    wire _5077;
    wire _5076;
    wire _5075;
    wire [7:0] _2415;
    wire [7:0] _2414;
    wire [7:0] _2413;
    wire [7:0] _2412;
    wire [7:0] _2411;
    wire [7:0] _2410;
    wire [7:0] _2409;
    wire [7:0] _2408;
    wire [7:0] _2407;
    wire [7:0] _2406;
    wire [7:0] _2405;
    wire [7:0] _2404;
    wire [7:0] _2403;
    wire [7:0] _2402;
    wire [7:0] _2401;
    wire [7:0] _2400;
    reg [11:0] _2219;
    wire [11:0] _2373;
    wire [11:0] _5214;
    wire [11:0] _5215;
    wire [11:0] _268;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _2374;
    wire [11:0] _2370;
    wire [11:0] _5216;
    wire [11:0] _5217;
    wire [11:0] _269;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _2371;
    wire _1593;
    wire [11:0] _271;
    wire [12:0] _1581;
    wire _1587;
    wire _1588;
    wire _5221;
    wire _5222;
    wire _272;
    reg _2393;
    wire _5249;
    wire _5250;
    wire _274;
    wire _5223;
    wire _275;
    reg _5220;
    wire _5246;
    wire _1906;
    wire _1907;
    wire [12:0] _1901;
    wire [11:0] _277;
    wire [12:0] _1900;
    wire [12:0] f_pkt_addr1;
    wire _1903;
    wire _1904;
    wire [11:0] _279;
    wire [11:0] _5230;
    wire [11:0] _5231;
    wire [11:0] _5228;
    wire _5226;
    wire [11:0] _5229;
    wire [11:0] _5232;
    wire [11:0] _5234;
    wire [11:0] _280;
    reg [11:0] _1898;
    wire _1899;
    wire _1905;
    wire _1908;
    wire _2350;
    wire _2345;
    wire _2340;
    wire _5242;
    wire _5244;
    wire _281;
    reg _2338;
    wire _2334;
    wire _2335;
    wire _2339;
    wire _2341;
    wire _2346;
    wire _2351;
    wire f_pkt_tx_req1;
    wire _2361;
    wire _2362;
    wire _2358;
    wire _2359;
    wire _2360;
    wire _2363;
    wire f_pkt_gh;
    wire _5247;
    wire _5251;
    wire _5253;
    wire _5255;
    wire _5257;
    wire _282;
    reg _2366;
    wire _5258;
    wire _283;
    wire _1589;
    wire _1590;
    wire _1591;
    wire _285;
    wire _1592;
    wire _1594;
    wire [11:0] _5259;
    wire [11:0] _286;
    reg [11:0] _2218;
    wire [11:0] _2372;
    wire [11:0] _2375;
    wire [11:0] _2376;
    wire [3:0] _5260;
    wire [3:0] _287;
    reg [3:0] _2399;
    reg [7:0] _2416;
    wire [7:0] _5264;
    wire [7:0] _288;
    reg [7:0] _5263;
    wire [7:0] _289;
    wire _5068;
    wire _5069;
    wire [7:0] _5070;
    wire _290;
    wire _2743;
    wire _2741;
    wire _2742;
    wire _2744;
    wire [7:0] _5072;
    wire [6:0] _5271;
    wire [7:0] _5272;
    wire [6:0] _5269;
    wire [7:0] _5270;
    wire [7:0] _5273;
    wire [7:0] _5274;
    wire [7:0] _5275;
    wire [7:0] _5276;
    wire [7:0] _5277;
    wire [7:0] _5265;
    wire [7:0] _5266;
    wire [7:0] _5267;
    wire [7:0] _5268;
    wire [7:0] _5278;
    wire [7:0] _291;
    reg [7:0] g_byte;
    wire _2738;
    wire _2735;
    wire _2736;
    wire _2739;
    wire [7:0] _5073;
    wire _5074;
    wire [7:0] _5082;
    wire _293;
    wire [7:0] _5083;
    wire _5084;
    wire [2:0] _5286;
    wire [2:0] _5287;
    wire [2:0] _5288;
    wire [2:0] _5289;
    wire [2:0] _5290;
    wire [2:0] _5280;
    wire [2:0] _5281;
    wire [2:0] _5282;
    wire [2:0] _5283;
    wire [2:0] _5284;
    wire [2:0] _5291;
    wire [2:0] _5293;
    wire [2:0] _294;
    reg [2:0] g_bitpos;
    reg _5092;
    wire _296;
    wire [31:0] _298;
    wire [30:0] _5346;
    wire [31:0] _5348;
    wire _5339;
    wire _5340;
    wire [31:0] _5342;
    wire [30:0] _5336;
    wire [31:0] _5338;
    wire [31:0] _5343;
    wire [5:0] _300;
    wire [5:0] _5332;
    wire _5333;
    wire _5334;
    wire [9:0] _5327;
    wire _5329;
    wire _5330;
    wire _302;
    wire _5326;
    wire _5331;
    wire _5335;
    wire [31:0] _5344;
    wire [31:0] _5345;
    wire [5:0] _304;
    wire [5:0] _5303;
    wire [5:0] _5304;
    wire [5:0] _5305;
    wire [5:0] _5306;
    wire [5:0] _5297;
    wire [5:0] _5298;
    wire [5:0] _5299;
    wire [5:0] _5300;
    wire [5:0] _5301;
    wire [5:0] _5307;
    wire [5:0] _5308;
    wire [5:0] _5310;
    wire [5:0] _305;
    reg [5:0] g_left;
    wire _1848;
    wire _1849;
    wire _4579;
    wire _4578;
    wire _4580;
    wire _4581;
    wire [31:0] _5349;
    wire [31:0] _5350;
    wire [31:0] _5351;
    wire [31:0] _307;
    wire _5317;
    wire _5318;
    wire [31:0] _5320;
    wire [30:0] _5314;
    wire [31:0] _5316;
    wire [31:0] _5321;
    wire [30:0] _5311;
    wire [31:0] _5313;
    wire [31:0] _5322;
    wire [31:0] _5323;
    wire [31:0] _5324;
    wire [31:0] _5325;
    wire [31:0] _5352;
    wire [31:0] _5353;
    wire [31:0] _5355;
    wire [31:0] _308;
    reg [31:0] g_crc;
    wire _4585;
    wire _4586;
    wire _5093;
    wire _5094;
    wire _5356;
    wire _5357;
    wire _5359;
    wire _5361;
    wire _309;
    reg g_last;
    wire _2528;
    wire _2525;
    wire _2529;
    wire _5363;
    wire _5364;
    wire _5365;
    wire _5367;
    wire _310;
    reg g_prev;
    wire _2522;
    wire _5368;
    wire _5369;
    wire _311;
    reg _2518;
    wire _2514;
    wire _5371;
    wire _5373;
    wire _5375;
    wire _312;
    reg _2512;
    wire _2508;
    wire _2509;
    wire _2513;
    wire _2515;
    wire _2519;
    wire _2507;
    wire _2523;
    wire _2530;
    wire _2531;
    wire _2532;
    wire [15:0] _5386;
    wire [15:0] _5377;
    wire [15:0] _5378;
    wire [15:0] _5379;
    wire [15:0] _5380;
    wire [15:0] _5381;
    wire [15:0] _5387;
    wire [15:0] _5389;
    wire [15:0] _313;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _1843;
    wire _1850;
    wire [2:0] _5406;
    wire [2:0] _5407;
    wire [2:0] _5425;
    wire [2:0] _5427;
    wire [2:0] _314;
    reg [2:0] g_run;
    wire _1788;
    wire [1:0] _316;
    wire _1783;
    wire _1784;
    wire _1789;
    wire _1790;
    wire _1791;
    wire _1805;
    wire _1814;
    wire g_rx_push;
    reg g_push_r;
    wire _1868;
    wire f_pkt_push1;
    wire _1895;
    wire f_pkt_acc1;
    wire _5431;
    wire _5433;
    wire _317;
    reg f_pkt_wv1;
    wire _2353;
    wire _2354;
    wire _5480;
    wire _2327;
    wire _2328;
    wire [6:0] _1582;
    wire _5437;
    wire [6:0] _319;
    wire _5435;
    wire _5438;
    wire [6:0] _5440;
    wire [6:0] _5441;
    wire [6:0] _320;
    reg [6:0] _1584;
    wire [12:0] _1586;
    wire _2202;
    wire _2203;
    wire [12:0] _2197;
    wire [11:0] _322;
    wire [12:0] _2196;
    wire [12:0] f_pkt_addr0;
    wire _2199;
    wire _2200;
    wire [11:0] _324;
    wire [11:0] _5460;
    wire [11:0] _5457;
    wire _5455;
    wire [11:0] _5458;
    wire [1:0] _5444;
    wire [1:0] _5446;
    wire [1:0] _325;
    reg [1:0] _1890;
    wire _2188;
    wire _1886;
    wire f_rmw_go;
    wire f_pkt_wr0;
    wire _5448;
    wire _5450;
    wire _5452;
    wire _326;
    reg f_pkt_wv0;
    wire _2186;
    wire _2190;
    wire _2181;
    wire f_pkt_push0;
    wire _2191;
    wire f_pkt_acc0;
    wire [11:0] _5461;
    wire [11:0] _5463;
    wire [11:0] _327;
    reg [11:0] _2194;
    wire _2195;
    wire _2201;
    wire _2204;
    wire _5470;
    wire _5472;
    wire _5474;
    wire _328;
    reg _2323;
    wire _2324;
    wire _2319;
    wire _2314;
    wire _5476;
    wire _5478;
    wire _329;
    reg _2312;
    wire _2308;
    wire _2309;
    wire _2313;
    wire _2315;
    wire _2320;
    wire _2325;
    wire f_pkt_tx_req0;
    wire _2329;
    wire f_pkt_g0;
    wire _5479;
    wire _5481;
    wire _5483;
    wire _331;
    wire f_spec_we;
    wire _5485;
    wire _332;
    reg _1877;
    wire _2306;
    wire _1883;
    wire _334;
    wire _1882;
    wire f_store_we;
    wire _1879;
    wire f_fetch_rd;
    wire _1881;
    wire _1885;
    wire _2305;
    wire _2307;
    wire _2333;
    wire f_pkt_g1;
    wire _5486;
    wire _5488;
    wire _5490;
    wire _335;
    reg _2349;
    wire _5495;
    wire _5491;
    wire _5492;
    wire _5493;
    wire _5497;
    wire _5225;
    wire _5499;
    wire _5238;
    wire _5236;
    wire _5239;
    wire _5240;
    wire _5501;
    wire _336;
    reg _2344;
    wire _5503;
    wire _337;
    wire _1827;
    wire _339;
    wire _1828;
    wire _1829;
    wire _1830;
    wire _5122;
    wire _5121;
    wire _5123;
    wire _5124;
    wire _5126;
    wire [15:0] _5514;
    wire [15:0] _5516;
    wire [15:0] _340;
    reg [15:0] g_ph;
    wire _1731;
    wire _1661;
    wire _1660;
    wire _1659;
    wire _1658;
    wire _1657;
    wire _1656;
    wire _1655;
    wire _1654;
    reg _1662;
    reg _1665;
    wire _1666;
    wire _1685;
    wire _1686;
    wire _1734;
    wire [17:0] _1725;
    wire _1723;
    wire _1724;
    wire [18:0] _1726;
    wire [17:0] _1721;
    wire [14:0] _1712;
    wire [15:0] _1713;
    reg [15:0] _1716;
    wire [18:0] _1718;
    wire _1719;
    wire _1720;
    wire [18:0] _1722;
    wire _1727;
    wire _5517;
    wire _5518;
    wire _5523;
    wire _5525;
    wire _341;
    reg g_hoff;
    wire _1668;
    wire [16:0] _1684;
    wire [18:0] _1690;
    wire _1691;
    wire _1692;
    wire [18:0] _1694;
    wire [17:0] _1646;
    wire [18:0] _1639;
    wire [15:0] _343;
    wire [14:0] _1635;
    wire [18:0] _1637;
    wire [18:0] _1640;
    reg [18:0] _1643;
    wire _1644;
    wire _1645;
    wire [18:0] _1647;
    wire _1695;
    wire _1709;
    wire _873;
    wire _1632;
    wire _1631;
    wire _1633;
    wire _1710;
    wire _1728;
    wire _1730;
    wire _1756;
    wire [1:0] _345;
    wire _1627;
    wire _1628;
    wire _1625;
    wire _1629;
    wire _1622;
    reg _1619;
    wire _1612;
    wire _1611;
    wire _1610;
    wire _1609;
    wire _1608;
    wire _1607;
    wire _1606;
    wire _1605;
    wire [2:0] _347;
    reg _1613;
    reg _1616;
    wire _1620;
    wire _1621;
    wire _1623;
    wire _1630;
    wire _1759;
    wire _349;
    wire _1780;
    wire _351;
    wire _1604;
    wire _1781;
    wire [1:0] _5587;
    wire _1825;
    wire [1:0] _5589;
    wire _5295;
    wire [1:0] _5596;
    wire _2483;
    wire [1:0] _5603;
    wire _2480;
    wire _2481;
    wire [1:0] _5605;
    wire [1:0] _352;
    reg [1:0] g_mode;
    wire _1603;
    wire _1831;
    wire _1833;
    wire _1842;
    wire _2740;
    wire _2746;
    wire _2750;
    wire _2731;
    wire _2732;
    wire _2733;
    wire _2734;
    wire _2751;
    wire _2716;
    wire _2714;
    wire _2717;
    wire _5606;
    wire _5607;
    wire _353;
    wire _5609;
    wire [4:0] _5612;
    wire [4:0] _354;
    reg [4:0] _4137;
    reg [8:0] _4341;
    wire [7:0] _4342;
    wire _4795;
    wire _4796;
    wire [7:0] _4797;
    wire _355;
    wire _2727;
    wire _2725;
    wire _2726;
    wire _2728;
    wire [7:0] _4799;
    wire [6:0] _5619;
    wire [7:0] _5620;
    wire [6:0] _5617;
    wire [7:0] _5618;
    wire [7:0] _5621;
    wire [7:0] _5622;
    wire [7:0] _5623;
    wire [7:0] _5624;
    wire [7:0] _5625;
    wire [7:0] _5613;
    wire [7:0] _5614;
    wire [7:0] _5615;
    wire [7:0] _5616;
    wire [7:0] _5626;
    wire [7:0] _356;
    reg [7:0] g_byte_0;
    wire [7:0] _4800;
    wire _4801;
    wire [7:0] _4809;
    wire _358;
    wire [7:0] _4810;
    wire _4811;
    wire [2:0] _5634;
    wire [2:0] _5635;
    wire [2:0] _5636;
    wire [2:0] _5637;
    wire [2:0] _5638;
    wire [2:0] _5628;
    wire [2:0] _5629;
    wire [2:0] _5630;
    wire [2:0] _5631;
    wire [2:0] _5632;
    wire [2:0] _5639;
    wire [2:0] _5641;
    wire [2:0] _359;
    reg [2:0] g_bitpos_0;
    reg _4819;
    wire _361;
    wire [31:0] _363;
    wire [30:0] _5694;
    wire [31:0] _5696;
    wire _5687;
    wire _5688;
    wire [31:0] _5690;
    wire [30:0] _5684;
    wire [31:0] _5686;
    wire [31:0] _5691;
    wire [5:0] _365;
    wire [5:0] _5680;
    wire _5681;
    wire _5682;
    wire [9:0] _5675;
    wire _5677;
    wire _5678;
    wire _367;
    wire _5674;
    wire _5679;
    wire _5683;
    wire [31:0] _5692;
    wire [31:0] _5693;
    wire [5:0] _369;
    wire [5:0] _5651;
    wire [5:0] _5652;
    wire [5:0] _5653;
    wire [5:0] _5654;
    wire [5:0] _5645;
    wire [5:0] _5646;
    wire [5:0] _5647;
    wire [5:0] _5648;
    wire [5:0] _5649;
    wire [5:0] _5655;
    wire [5:0] _5656;
    wire [5:0] _5658;
    wire [5:0] _370;
    reg [5:0] g_left_0;
    wire _2160;
    wire _2161;
    wire _4655;
    wire _4654;
    wire _4656;
    wire _4657;
    wire [31:0] _5697;
    wire _2102;
    wire [31:0] _5698;
    wire [31:0] _5699;
    wire [31:0] _372;
    wire _5665;
    wire _5666;
    wire [31:0] _5668;
    wire [30:0] _5662;
    wire [31:0] _5664;
    wire [31:0] _5669;
    wire [30:0] _5659;
    wire [31:0] _5661;
    wire [31:0] _5670;
    wire [31:0] _5671;
    wire [31:0] _5672;
    wire [31:0] _5673;
    wire [31:0] _5700;
    wire [31:0] _5701;
    wire [31:0] _5703;
    wire [31:0] _373;
    reg [31:0] g_crc_0;
    wire _4661;
    wire _4662;
    wire _4820;
    wire _4821;
    wire _5704;
    wire _5705;
    wire _5707;
    wire _5709;
    wire _374;
    reg g_last_0;
    wire _2467;
    wire _2464;
    wire _2468;
    wire _5711;
    wire _5712;
    wire _5713;
    wire _5715;
    wire _375;
    reg g_prev_0;
    wire _2461;
    wire _5716;
    wire _5717;
    wire _376;
    reg _2457;
    wire _2453;
    wire _5719;
    wire _5721;
    wire _5723;
    wire _377;
    reg _2451;
    wire _2447;
    wire _2448;
    wire _2452;
    wire _2454;
    wire _2458;
    wire _2446;
    wire _2462;
    wire _2469;
    wire _2470;
    wire _2471;
    wire [15:0] _5734;
    wire [15:0] _5725;
    wire [15:0] _5726;
    wire [15:0] _5727;
    wire [15:0] _5728;
    wire [15:0] _5729;
    wire [15:0] _5735;
    wire [15:0] _5737;
    wire [15:0] _378;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _2155;
    wire _2162;
    wire [2:0] _5754;
    wire [2:0] _5755;
    wire [2:0] _5773;
    wire [2:0] _5775;
    wire [2:0] _379;
    reg [2:0] g_run_0;
    wire _2100;
    wire [1:0] _381;
    wire _2095;
    wire _2096;
    wire _2101;
    wire _2719;
    wire _2720;
    wire _2723;
    wire _2089;
    wire _2090;
    reg _2086;
    wire _2087;
    wire _2079;
    wire _2078;
    wire _2077;
    wire _2076;
    wire _2075;
    wire _2074;
    wire _2073;
    wire _2072;
    wire [2:0] _383;
    reg _2080;
    reg _2083;
    wire _2088;
    wire _385;
    wire _2091;
    wire _2150;
    wire _2047;
    wire _2048;
    wire _2147;
    wire _2146;
    wire _2148;
    wire _2151;
    wire _2152;
    wire _2153;
    wire _2144;
    wire _2143;
    wire _2145;
    wire _2154;
    wire _2724;
    wire _2730;
    wire _5776;
    wire _5777;
    wire _5778;
    wire _5782;
    wire _5454;
    wire _5784;
    wire _5467;
    wire _5465;
    wire _5468;
    wire _5469;
    wire _5786;
    wire _386;
    reg _2318;
    wire _5788;
    wire _387;
    wire _2139;
    wire _389;
    wire _2140;
    wire _2141;
    wire _2142;
    wire _4849;
    wire _4848;
    wire _4850;
    wire _4851;
    wire _4853;
    wire [15:0] _5799;
    wire [15:0] _5801;
    wire [15:0] _390;
    reg [15:0] g_ph_0;
    wire _2043;
    wire _1973;
    wire _1972;
    wire _1971;
    wire _1970;
    wire _1969;
    wire _1968;
    wire _1967;
    wire [7:0] _392;
    reg [7:0] _1653;
    wire _1966;
    reg _1974;
    reg _1977;
    wire _1978;
    wire _1997;
    wire _1998;
    wire _2046;
    wire [17:0] _2037;
    wire _2035;
    wire _2036;
    wire [18:0] _2038;
    wire [17:0] _2033;
    wire [14:0] _2024;
    wire [15:0] _2025;
    reg [15:0] _2028;
    wire [18:0] _2030;
    wire _2031;
    wire _2032;
    wire [18:0] _2034;
    wire _2039;
    wire _5802;
    wire _5803;
    wire _5808;
    wire _5810;
    wire _393;
    reg g_hoff_0;
    wire _1980;
    wire [16:0] _1996;
    wire [18:0] _2002;
    wire _2003;
    wire _2004;
    wire [18:0] _2006;
    wire [17:0] _1961;
    wire [18:0] _1954;
    wire [15:0] _395;
    wire [14:0] _1950;
    wire [18:0] _1952;
    wire [18:0] _1955;
    reg [18:0] _1958;
    wire _1959;
    wire _1960;
    wire [18:0] _1962;
    wire _2007;
    wire _2021;
    wire _859;
    wire _1947;
    wire _1946;
    wire _1948;
    wire _2022;
    wire _2040;
    wire _2042;
    wire _2068;
    wire _1942;
    wire _1943;
    wire _1940;
    wire _1944;
    wire _1937;
    reg _1934;
    wire _1927;
    wire _1926;
    wire _1925;
    wire _1924;
    wire _1923;
    wire _1922;
    wire _1921;
    wire _1920;
    wire [2:0] _397;
    reg _1928;
    reg _1931;
    wire _1935;
    wire _1936;
    wire _1938;
    wire _1945;
    wire _2071;
    wire _2092;
    wire [1:0] _399;
    wire _2429;
    wire _2430;
    wire _401;
    wire _2426;
    wire _403;
    wire _405;
    wire _2423;
    wire _2424;
    wire _2425;
    wire _2427;
    wire _2431;
    wire _2432;
    wire _2437;
    wire [1:0] _5824;
    wire [1:0] _5876;
    wire _2137;
    wire [1:0] _5878;
    wire _5643;
    wire [1:0] _5885;
    wire _2422;
    wire [1:0] _5892;
    wire [2:0] _3761;
    wire [2:0] _3760;
    wire [2:0] _3759;
    wire [2:0] _3758;
    reg [2:0] f_w_tx_pin;
    wire _3754;
    wire _3753;
    wire _3752;
    wire _3751;
    reg _3755;
    wire _5811;
    wire _5812;
    wire [2:0] _5814;
    wire [2:0] _406;
    wire _2419;
    wire _2420;
    wire [1:0] _5894;
    wire [1:0] _407;
    reg [1:0] g_mode_0;
    wire _1918;
    wire _1919;
    wire _2093;
    wire _2103;
    wire _2117;
    wire _2126;
    wire g_rx_push_0;
    reg g_push_r_0;
    wire _2180;
    wire _2545;
    wire _4746;
    wire _409;
    wire _4747;
    wire _410;
    wire _4145;
    wire _4147;
    wire _5895;
    wire [5:0] _5901;
    reg [5:0] _5904;
    wire [5:0] _411;
    wire f_tx_empty;
    wire _5911;
    wire _5913;
    wire _5908;
    wire [1:0] _2711;
    wire [1:0] _2709;
    wire [1:0] _2708;
    wire [1:0] _2707;
    wire [1:0] _2706;
    reg [1:0] _2710;
    wire [1:0] f_a_tx_op;
    wire _5906;
    wire _5909;
    wire _5910;
    wire _5914;
    wire _412;
    reg f_tx_last;
    wire _1089;
    wire _1088;
    wire _1090;
    wire _1091;
    wire _1092;
    wire [3:0] _1086;
    reg _1093;
    wire _1094;
    wire [15:0] _1081;
    wire _1083;
    wire [15:0] _1071;
    wire [15:0] _1070;
    wire _1068;
    wire _1069;
    wire [15:0] _1072;
    wire [16:0] _1073;
    wire [16:0] _1074;
    reg [16:0] _1077;
    wire _1078;
    wire _1079;
    wire [15:0] _1063;
    wire _1065;
    wire [16:0] _1056;
    wire [15:0] _1008;
    wire [15:0] _1007;
    wire _1005;
    wire _1006;
    wire [15:0] _1009;
    wire [16:0] _1010;
    wire [16:0] _1057;
    reg [16:0] _1060;
    wire gnd;
    wire [16:0] _1003;
    wire _1061;
    wire _1062;
    wire _1066;
    wire _1080;
    wire [15:0] _5935;
    wire [15:0] _5929;
    wire _5925;
    wire _5926;
    wire _5927;
    wire [15:0] _5930;
    wire _5922;
    wire _5923;
    wire [15:0] _5936;
    wire [15:0] _5938;
    wire [15:0] _413;
    reg [15:0] _520;
    wire _1340;
    wire [2:0] _1342;
    wire _1337;
    wire [2:0] _1339;
    wire _1343;
    wire [2:0] _1344;
    wire _1332;
    wire [2:0] _1334;
    wire _1329;
    wire [2:0] _1331;
    wire _1335;
    wire [2:0] _1336;
    wire _1345;
    wire [2:0] _1346;
    wire _1322;
    wire [2:0] _1324;
    wire _1319;
    wire [2:0] _1321;
    wire _1325;
    wire [2:0] _1326;
    wire _1314;
    wire [2:0] _1316;
    wire [7:0] _1309;
    wire [7:0] _1308;
    wire _1306;
    wire _1307;
    wire [7:0] _1310;
    wire _1311;
    wire [2:0] _1313;
    wire _1317;
    wire [2:0] _1318;
    wire _1327;
    wire [2:0] _1328;
    wire _1347;
    wire [2:0] _1348;
    reg [2:0] f_adjage3;
    wire _1204;
    wire [2:0] _1206;
    wire _1201;
    wire [2:0] _1203;
    wire _1207;
    wire [2:0] _1208;
    wire _1196;
    wire [2:0] _1198;
    wire _1193;
    wire [2:0] _1195;
    wire _1199;
    wire [2:0] _1200;
    wire _1209;
    wire [2:0] _1210;
    wire _1186;
    wire [2:0] _1188;
    wire _1183;
    wire [2:0] _1185;
    wire _1189;
    wire [2:0] _1190;
    wire _1178;
    wire [2:0] _1180;
    wire [7:0] _1173;
    wire _5941;
    wire [127:0] _5942;
    wire _5939;
    wire [127:0] _5943;
    wire [127:0] _414;
    reg [127:0] _466;
    wire [7:0] _1172;
    wire _1170;
    wire _1171;
    wire [7:0] _1174;
    wire _1175;
    wire [2:0] _1177;
    wire _1181;
    wire [2:0] _1182;
    wire _1191;
    wire [2:0] _1192;
    wire _1211;
    wire [2:0] _1212;
    reg [2:0] f_adjage2;
    wire _1047;
    wire [2:0] _1049;
    wire _1044;
    wire [2:0] _1046;
    wire _1050;
    wire [2:0] _1051;
    wire _1039;
    wire [2:0] _1041;
    wire _1036;
    wire [2:0] _1038;
    wire _1042;
    wire [2:0] _1043;
    wire _1052;
    wire [2:0] _1053;
    wire _1029;
    wire [2:0] _1031;
    wire _1026;
    wire [2:0] _1028;
    wire _1032;
    wire [2:0] _1033;
    wire _1021;
    wire [2:0] _1023;
    wire [7:0] _1016;
    wire _5946;
    wire [127:0] _5947;
    wire _5944;
    wire [127:0] _5948;
    wire [127:0] _415;
    reg [127:0] _469;
    wire [7:0] _1015;
    wire _1013;
    wire _1014;
    wire [7:0] _1017;
    wire _1018;
    wire [2:0] _1020;
    wire _1024;
    wire [2:0] _1025;
    wire _1034;
    wire [2:0] _1035;
    wire _1054;
    wire [2:0] _1055;
    reg [2:0] f_adjage1;
    wire [2:0] _771;
    wire [2:0] _768;
    wire _5950;
    wire [2:0] _5952;
    wire _5949;
    wire [2:0] _5953;
    wire [2:0] _416;
    reg [2:0] f_tage0;
    wire _763;
    wire _764;
    wire _758;
    wire _765;
    wire _766;
    wire [2:0] _769;
    wire _755;
    wire _756;
    wire _754;
    wire _757;
    wire [2:0] _772;
    wire _751;
    wire _752;
    wire [2:0] _773;
    wire _749;
    wire [2:0] _774;
    wire [2:0] _745;
    wire [2:0] _742;
    wire _5955;
    wire [2:0] _5957;
    wire _5954;
    wire [2:0] _5958;
    wire [2:0] _417;
    reg [2:0] f_tage1;
    wire _737;
    wire _738;
    wire _732;
    wire _739;
    wire _740;
    wire [2:0] _743;
    wire _729;
    wire _730;
    wire _728;
    wire _731;
    wire [2:0] _746;
    wire _725;
    wire _726;
    wire [2:0] _747;
    wire _723;
    wire [2:0] _748;
    wire _775;
    wire [2:0] _776;
    wire [2:0] _717;
    wire [2:0] _714;
    wire _5960;
    wire [2:0] _5962;
    wire _5959;
    wire [2:0] _5963;
    wire [2:0] _418;
    reg [2:0] f_tage2;
    wire _709;
    wire _710;
    wire _704;
    wire _711;
    wire _712;
    wire [2:0] _715;
    wire _701;
    wire _702;
    wire _700;
    wire _703;
    wire [2:0] _718;
    wire _697;
    wire _698;
    wire [2:0] _719;
    wire _695;
    wire [2:0] _720;
    wire [2:0] _691;
    wire [2:0] _688;
    wire _5965;
    wire [2:0] _5967;
    wire _5964;
    wire [2:0] _5968;
    wire [2:0] _419;
    reg [2:0] f_tage3;
    wire _683;
    wire _684;
    wire _678;
    wire _685;
    wire _686;
    wire [2:0] _689;
    wire _675;
    wire _676;
    wire _674;
    wire _677;
    wire [2:0] _692;
    wire _671;
    wire _672;
    wire [2:0] _693;
    wire _669;
    wire [2:0] _694;
    wire _721;
    wire [2:0] _722;
    wire _777;
    wire [2:0] _778;
    wire [2:0] _661;
    wire [2:0] _658;
    wire _5970;
    wire [2:0] _5972;
    wire _5969;
    wire [2:0] _5973;
    wire [2:0] _420;
    reg [2:0] f_tage4;
    wire _653;
    wire _654;
    wire _648;
    wire _655;
    wire _656;
    wire [2:0] _659;
    wire _645;
    wire _646;
    wire _644;
    wire _647;
    wire [2:0] _662;
    wire _641;
    wire _642;
    wire [2:0] _663;
    wire _639;
    wire [2:0] _664;
    wire [2:0] _635;
    wire [2:0] _632;
    wire _5975;
    wire [2:0] _5977;
    wire _5974;
    wire [2:0] _5978;
    wire [2:0] _421;
    reg [2:0] f_tage5;
    wire _627;
    wire _628;
    wire _622;
    wire _629;
    wire _630;
    wire [2:0] _633;
    wire _619;
    wire _620;
    wire _618;
    wire _621;
    wire [2:0] _636;
    wire _615;
    wire _616;
    wire [2:0] _637;
    wire _613;
    wire [2:0] _638;
    wire _665;
    wire [2:0] _666;
    wire [2:0] _607;
    wire [2:0] _604;
    wire _5980;
    wire [2:0] _5982;
    wire _5979;
    wire [2:0] _5983;
    wire [2:0] _422;
    reg [2:0] f_tage6;
    wire _599;
    wire _600;
    wire _594;
    wire _601;
    wire _602;
    wire [2:0] _605;
    wire _591;
    wire _592;
    wire _590;
    wire _593;
    wire [2:0] _608;
    wire _587;
    wire _588;
    wire [2:0] _609;
    wire _585;
    wire [2:0] _610;
    wire [2:0] _581;
    wire [2:0] _578;
    wire _5985;
    wire [2:0] _5987;
    wire _5984;
    wire [2:0] _5988;
    wire [2:0] _423;
    reg [2:0] f_tage7;
    wire _559;
    wire _560;
    wire _554;
    wire _561;
    wire _576;
    wire [2:0] _579;
    wire _551;
    wire _552;
    wire _550;
    wire _553;
    wire [2:0] _582;
    wire _547;
    wire _548;
    wire [2:0] _583;
    wire [7:0] _543;
    wire [127:0] _425;
    wire _5991;
    wire [127:0] _5992;
    wire _5989;
    wire [127:0] _5993;
    wire [127:0] _426;
    reg [127:0] _472;
    wire [7:0] _542;
    wire _540;
    wire _541;
    wire [7:0] _544;
    wire _545;
    wire [2:0] _584;
    wire _611;
    wire [2:0] _612;
    wire _667;
    wire [2:0] _668;
    wire _779;
    wire [2:0] _780;
    reg [2:0] f_adjage0;
    reg [2:0] _5932;
    wire [2:0] _5934;
    wire [15:0] _6008;
    wire [15:0] _6005;
    wire _6001;
    wire _6002;
    wire [8:0] _573;
    wire _574;
    wire [5:0] _571;
    wire [5:0] _570;
    wire _572;
    wire [8:0] _5994;
    wire [8:0] _5995;
    wire [8:0] _5997;
    wire [8:0] _427;
    reg [8:0] _566;
    wire [2:0] _567;
    wire _569;
    wire [1:0] _563;
    reg f_tick;
    wire _6003;
    wire [15:0] _6006;
    wire _5998;
    wire _5999;
    wire [15:0] _6009;
    wire [15:0] _6011;
    wire [15:0] _428;
    reg [15:0] _517;
    wire [1:0] _999;
    reg [15:0] _1000;
    wire _1002;
    wire _1084;
    wire [1:0] _500;
    wire [3:0] _501;
    wire [7:0] _502;
    wire [111:0] _967;
    wire [7:0] f_chgmask3;
    wire [111:0] _961;
    wire [7:0] f_chgmask2;
    wire [7:0] f_chgmask0;
    reg [7:0] _6017;
    wire [7:0] _6018;
    wire [7:0] _6019;
    wire [7:0] f_watch;
    wire [7:0] _6014;
    wire [7:0] _6015;
    wire [7:0] _6020;
    wire _430;
    wire _6012;
    wire [7:0] _6021;
    reg [7:0] _6024;
    wire [7:0] f_kept;
    wire [7:0] _503;
    reg [7:0] _497;
    wire [7:0] f_chg_now;
    wire _6026;
    wire [7:0] _6028;
    wire _6025;
    wire [7:0] _6029;
    wire [7:0] _6031;
    wire [7:0] _432;
    reg [7:0] f_changed;
    wire [7:0] _499;
    wire [7:0] f_changed_all;
    wire [7:0] _993;
    wire _995;
    wire _996;
    wire [7:0] f_chgmask1;
    wire _992;
    wire _997;
    wire [7:0] _986;
    wire [7:0] _984;
    wire vdd;
    wire _434;
    wire _436;
    wire [7:0] _438;
    reg [7:0] _478;
    reg [7:0] _481;
    wire [7:0] _985;
    wire [7:0] _987;
    wire _989;
    wire [111:0] _955;
    wire f_valid1;
    wire _990;
    wire _998;
    wire _1085;
    wire _1095;
    wire _1134;
    wire _1135;
    wire _1139;
    wire f_fire1;
    wire [1:0] _1302;
    wire [1:0] f_winner;
    reg [2:0] _5919;
    wire [2:0] f_a_rst;
    wire _6032;
    wire _2618;
    wire f_in_fetch;
    wire f_entry_now;
    wire f_act_en;
    wire _6033;
    wire [15:0] _6043;
    wire [15:0] _6045;
    wire [15:0] _439;
    reg [15:0] f_clk0;
    wire [1:0] _2888;
    reg [15:0] _2889;
    wire [15:0] _2887;
    wire _2890;
    wire [63:0] _562;
    wire _2885;
    wire _2883;
    wire _2884;
    wire _2886;
    wire _2891;
    wire _2896;
    wire _2904;
    wire f_viol_now;
    wire [2:0] _6051;
    wire [2:0] _6054;
    wire _6047;
    wire [2:0] _6055;
    wire _6046;
    wire [2:0] _6058;
    wire [2:0] _6060;
    wire [2:0] _440;
    reg [2:0] f_beat;
    wire _6063;
    wire [127:0] _6064;
    wire _6061;
    wire [127:0] _6065;
    wire [127:0] _441;
    reg [127:0] _463;
    wire [511:0] _473;
    wire [111:0] _474;
    wire f_valid0;
    wire _488;
    wire _510;
    wire _810;
    wire _893;
    wire _940;
    wire f_in_eval;
    wire _941;
    wire _950;
    wire f_fire0;
    wire _1392;
    wire _1393;
    wire _1503;
    wire [1:0] _6084;
    wire _6069;
    wire [1:0] _6071;
    wire _6067;
    wire [1:0] _6085;
    wire _6066;
    wire [1:0] _6088;
    wire _443;
    wire [1:0] _6090;
    wire [1:0] _6092;
    wire [1:0] _444;
    reg [1:0] _458;
    wire _1561;
    wire _446;
    wire _3874;
    wire _3876;
    wire _6094;
    wire _6104;
    wire _447;
    reg f_sweeping;
    wire _6117;
    wire _448;
    reg f_image_valid;
    wire _450;
    wire _2833;
    wire _2834;
    wire [7:0] _6150;
    wire [7:0] _451;
    reg [7:0] f_pout;
    wire _3799;
    wire [23:0] _453;
    wire [2:0] _3795;
    reg _3806;
    wire [7:0] _3870;
    wire [7:0] _6152;
    assign _1554 = _93[11:0];
    assign _1551 = _1544 < _1541;
    assign _1552 = _1526 & _1551;
    assign _1553 = _1552 ? _1541 : _1544;
    assign _1555 = _1553 < _1554;
    assign _1556 = _1555 ? _1554 : _1553;
    assign _1557 = _1537 ? _1553 : _1556;
    assign _1543 = 12'b000000000000;
    assign _1385 = 12'b111111111111;
    assign _1382 = _1380[11:0];
    assign _1379 = 13'b0000000000000;
    assign _1376 = 10'b0000000000;
    assign _1377 = { _1376,
                     _1373 };
    assign _1378 = _1369 - _1377;
    assign _1372 = 3'b000;
    always @* begin
        case (f_winner)
        0:
            _1352 = f_adjage0;
        1:
            _1352 = f_adjage1;
        2:
            _1352 = f_adjage2;
        default:
            _1352 = f_adjage3;
        endcase
    end
    assign _1 = _1352;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _1373 <= _1372;
        else
            _1373 <= _1;
    end
    assign _1374 = { _1376,
                     _1373 };
    assign _1359 = 13'b1111111111111;
    assign _1358 = _1356[12:0];
    assign _1353 = 16'b0001111111111111;
    assign _1357 = _1353 < _1356;
    assign _1360 = _1357 ? _1359 : _1358;
    assign _2 = _1360;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _1369 <= _1379;
        else
            _1369 <= _2;
    end
    assign _1375 = _1369 < _1374;
    assign _1380 = _1375 ? _1379 : _1378;
    assign _1366 = 13'b0111111111111;
    assign _1381 = _1366 < _1380;
    assign _1384 = _1381 ? _1385 : _1382;
    assign _1364 = 1'b0;
    assign _1361 = 16'b1111111111111111;
    assign _1362 = _1356 == _1361;
    assign _3 = _1362;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _1365 <= _1364;
        else
            _1365 <= _3;
    end
    assign _1386 = _1365 ? _1385 : _1384;
    assign _4 = _1386;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _1544 <= _1543;
        else
            _1544 <= _4;
    end
    assign _1389 = _1356[11:0];
    always @* begin
        case (f_winner)
        0:
            _1355 = _511;
        1:
            _1355 = _999;
        2:
            _1355 = _1156;
        default:
            _1355 = _1354;
        endcase
    end
    always @* begin
        case (_1355)
        0:
            _1356 = f_clk0;
        1:
            _1356 = _517;
        2:
            _1356 = _520;
        default:
            _1356 = _520;
        endcase
    end
    assign _1387 = 16'b0000111111111111;
    assign _1388 = _1387 < _1356;
    assign _1391 = _1388 ? _1385 : _1389;
    assign _5 = _1391;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _1541 <= _1543;
        else
            _1541 <= _5;
    end
    assign _1545 = _1541 < _1544;
    assign _1546 = _1526 & _1545;
    assign _1547 = _1546 ? _1541 : _1544;
    assign _1538 = _93[23:12];
    assign _1548 = _1538 < _1547;
    assign _1549 = _1548 ? _1538 : _1547;
    assign _1536 = 8'b00000000;
    assign _1537 = _1521 == _1536;
    assign _1550 = _1537 ? _1547 : _1549;
    assign _1534 = 8'b11111111;
    assign _1533 = _1531[7:0];
    assign _1528 = 2'b10;
    assign _1527 = 2'b01;
    assign _1516 = _1512 == _1515;
    assign _1508 = _1504 & _1507;
    assign _1517 = _1508 & _1516;
    assign _6 = _1517;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _1526 <= _1364;
        else
            _1526 <= _6;
    end
    assign _1529 = _1526 ? _1528 : _1527;
    assign _1523 = 7'b0000000;
    assign _1530 = { _1523,
                     _1529 };
    assign _1521 = _93[31:24];
    assign _1522 = { gnd,
                     _1521 };
    assign _1531 = _1522 + _1530;
    assign _1532 = _1531[8:8];
    assign _1535 = _1532 ? _1534 : _1533;
    assign _1558 = { _1535,
                     _1550,
                     _1557 };
    assign _8 = host_cov_wdata;
    assign _1559 = _1520 ? _1558 : _8;
    assign _1572 = _1520 | f_host_cov_we;
    assign _1570 = ~ f_sweeping;
    assign _1565 = ~ _1507;
    assign _1563 = ~ _1520;
    assign _1562 = _62 & _1561;
    assign _1564 = _1562 & _1563;
    assign _1566 = _1564 & _1565;
    assign f_host_cov_we = _1566 & _1570;
    assign _1574 = ~ f_host_cov_we;
    assign _1573 = ~ _1520;
    assign _1575 = _1573 & _1574;
    assign _12 = _1515;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _1579 <= _1536;
        else
            _1579 <= _12;
    end
    assign _14 = host_cov_addr;
    assign _1576 = _1507 ? _1515 : _14;
    assign _1580 = _1520 ? _1579 : _1576;
    assign _17 = host_rec_wdata;
    assign _2299 = _425[7:0];
    assign _2297 = 4'b0000;
    assign _2296 = _2219[3:0];
    assign _2298 = _2296 == _2297;
    assign _2300 = _2298 ? _2224 : _2299;
    assign _2294 = _425[15:8];
    assign _2292 = 4'b0001;
    assign _2291 = _2219[3:0];
    assign _2293 = _2291 == _2292;
    assign _2295 = _2293 ? _2224 : _2294;
    assign _2289 = _425[23:16];
    assign _2287 = 4'b0010;
    assign _2286 = _2219[3:0];
    assign _2288 = _2286 == _2287;
    assign _2290 = _2288 ? _2224 : _2289;
    assign _2284 = _425[31:24];
    assign _2282 = 4'b0011;
    assign _2281 = _2219[3:0];
    assign _2283 = _2281 == _2282;
    assign _2285 = _2283 ? _2224 : _2284;
    assign _2279 = _425[39:32];
    assign _2277 = 4'b0100;
    assign _2276 = _2219[3:0];
    assign _2278 = _2276 == _2277;
    assign _2280 = _2278 ? _2224 : _2279;
    assign _2274 = _425[47:40];
    assign _2272 = 4'b0101;
    assign _2271 = _2219[3:0];
    assign _2273 = _2271 == _2272;
    assign _2275 = _2273 ? _2224 : _2274;
    assign _2269 = _425[55:48];
    assign _2267 = 4'b0110;
    assign _2266 = _2219[3:0];
    assign _2268 = _2266 == _2267;
    assign _2270 = _2268 ? _2224 : _2269;
    assign _2264 = _425[63:56];
    assign _2262 = 4'b0111;
    assign _2261 = _2219[3:0];
    assign _2263 = _2261 == _2262;
    assign _2265 = _2263 ? _2224 : _2264;
    assign _2259 = _425[71:64];
    assign _2257 = 4'b1000;
    assign _2256 = _2219[3:0];
    assign _2258 = _2256 == _2257;
    assign _2260 = _2258 ? _2224 : _2259;
    assign _2254 = _425[79:72];
    assign _2252 = 4'b1001;
    assign _2251 = _2219[3:0];
    assign _2253 = _2251 == _2252;
    assign _2255 = _2253 ? _2224 : _2254;
    assign _2249 = _425[87:80];
    assign _2247 = 4'b1010;
    assign _2246 = _2219[3:0];
    assign _2248 = _2246 == _2247;
    assign _2250 = _2248 ? _2224 : _2249;
    assign _2244 = _425[95:88];
    assign _2242 = 4'b1011;
    assign _2241 = _2219[3:0];
    assign _2243 = _2241 == _2242;
    assign _2245 = _2243 ? _2224 : _2244;
    assign _2239 = _425[103:96];
    assign _2237 = 4'b1100;
    assign _2236 = _2219[3:0];
    assign _2238 = _2236 == _2237;
    assign _2240 = _2238 ? _2224 : _2239;
    assign _2234 = _425[111:104];
    assign _2232 = 4'b1101;
    assign _2231 = _2219[3:0];
    assign _2233 = _2231 == _2232;
    assign _2235 = _2233 ? _2224 : _2234;
    assign _2229 = _425[119:112];
    assign _2227 = 4'b1110;
    assign _2226 = _2219[3:0];
    assign _2228 = _2226 == _2227;
    assign _2230 = _2228 ? _2224 : _2229;
    assign _19 = host_pkt_wdata;
    assign _1598 = _1594 ? _19 : _1597;
    assign _20 = _1598;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _1597 <= _1536;
        else
            _1597 <= _20;
    end
    assign f_pkt_pd1 = g_byte;
    assign _1913 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _22 = _1913;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            f_pkt_wd1 <= _1536;
        else
            f_pkt_wd1 <= _22;
    end
    assign f_pkt_pd0 = g_byte_0;
    assign _2209 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _24 = _2209;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            f_pkt_wd0 <= _1536;
        else
            f_pkt_wd0 <= _24;
    end
    always @* begin
        case (_1890)
        0:
            _2224 = f_pkt_wd0;
        1:
            _2224 = f_pkt_wd1;
        2:
            _2224 = _1597;
        default:
            _2224 = _1597;
        endcase
    end
    assign _2223 = _425[127:120];
    assign _2221 = 4'b1111;
    assign _2220 = _2219[3:0];
    assign _2222 = _2220 == _2221;
    assign _2225 = _2222 ? _2224 : _2223;
    assign _2301 = { _2225,
                     _2230,
                     _2235,
                     _2240,
                     _2245,
                     _2250,
                     _2255,
                     _2260,
                     _2265,
                     _2270,
                     _2275,
                     _2280,
                     _2285,
                     _2290,
                     _2295,
                     _2300 };
    assign _2302 = f_store_we ? _17 : _2301;
    assign _2303 = f_store_we | f_rmw_go;
    assign _2357 = f_pkt_g0 | f_pkt_g1;
    assign _2368 = _2357 | f_pkt_gh;
    assign _2304 = f_fetch_rd | f_sweeping;
    assign _2369 = _2304 | _2368;
    assign _2384 = f_beat[1:0];
    assign _2385 = { _1511,
                     _2384 };
    assign _2382 = f_sw_cnt[11:4];
    assign _29 = host_rec_waddr;
    assign _2377 = _2376[11:4];
    assign _2378 = f_store_we ? _29 : _2377;
    assign _2383 = f_sweeping ? _2382 : _2378;
    assign _2386 = f_fetch_rd ? _2385 : _2383;
    assign _2390 = { _1898,
                     _2194 };
    assign _2417 = _2393 ? _2416 : _2396;
    assign _35 = _2417;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _2396 <= _1536;
        else
            _2396 <= _35;
    end
    assign _2472 = 3'b001;
    assign _2473 = _2471 ? _2472 : _2444;
    assign _2442 = 3'b100;
    assign _2441 = 3'b010;
    assign _2443 = f_lane0_out ? _2442 : _2441;
    assign _2444 = _2437 ? _2443 : _2440;
    assign _2474 = _2093 ? _2473 : _2444;
    assign _2476 = _2422 ? _1372 : _2474;
    assign _2478 = _2420 ? _1372 : _2476;
    assign _38 = _2478;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _2440 <= _1372;
        else
            _2440 <= _38;
    end
    assign _2541 = { _859,
                     _862,
                     _865,
                     _868,
                     gnd,
                     _2440 };
    assign _2534 = _2532 ? _2472 : _2505;
    assign _2504 = f_lane1_out ? _2442 : _2441;
    assign _2505 = _2498 ? _2504 : _2501;
    assign _2535 = _1781 ? _2534 : _2505;
    assign _2537 = _2483 ? _1372 : _2535;
    assign _2539 = _2481 ? _1372 : _2537;
    assign _39 = _2539;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _2501 <= _1372;
        else
            _2501 <= _39;
    end
    assign _2540 = { _873,
                     _876,
                     _883,
                     _890,
                     gnd,
                     _2501 };
    assign _2542 = { _2540,
                     _2541 };
    assign _2570 = 8'b00000001;
    assign _2571 = _2565 + _2570;
    assign _2567 = _2565 == _1534;
    assign _2568 = ~ _2567;
    assign _2559 = ~ g_rx_push_0;
    assign _2556 = _2170 == _1372;
    assign _2557 = ~ _2556;
    assign _2553 = _1918 | _859;
    assign _2550 = ~ _2137;
    assign _2551 = _2420 & _2550;
    assign _2552 = _2551 & _405;
    assign _2554 = _2552 & _2553;
    assign _2558 = _2554 & _2557;
    assign _2560 = _2558 & _2559;
    assign _2549 = _2545 & _2548;
    assign _2561 = _2549 | _2560;
    assign _2562 = _2561 | _76;
    assign _2569 = _2562 & _2568;
    assign _2572 = _2569 ? _2571 : _2565;
    assign _2574 = _46 ? _1536 : _2572;
    assign _41 = _2574;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _2565 <= _1536;
        else
            _2565 <= _41;
    end
    assign _2610 = _2604 + _2570;
    assign _2606 = _2604 == _1534;
    assign _2607 = ~ _2606;
    assign _2598 = ~ g_rx_push;
    assign _2595 = _1858 == _1372;
    assign _2596 = ~ _2595;
    assign _2592 = _1603 | _873;
    assign _2589 = ~ _1825;
    assign _2590 = _2481 & _2589;
    assign _2591 = _2590 & _351;
    assign _2593 = _2591 & _2592;
    assign _2597 = _2593 & _2596;
    assign _2599 = _2597 & _2598;
    assign _2548 = _409 ? _2547 : _837;
    assign _2587 = _2584 & _2548;
    assign _2588 = _2586 | _2587;
    assign _2600 = _2588 | _2599;
    assign _2601 = _2600 | _75;
    assign _2608 = _2601 & _2607;
    assign _2611 = _2608 ? _2610 : _2604;
    assign _2613 = _46 ? _1536 : _2611;
    assign _42 = _2613;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _2604 <= _1536;
        else
            _2604 <= _42;
    end
    assign _2670 = _2664 + _2570;
    assign _2666 = _2664 == _1534;
    assign _2667 = ~ _2666;
    assign _2660 = _2657 & _837;
    assign _2661 = _2659 | _2660;
    assign _2668 = _2661 & _2667;
    assign _2671 = _2668 ? _2670 : _2664;
    assign _2673 = _46 ? _1536 : _2671;
    assign _43 = _2673;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _2664 <= _1536;
        else
            _2664 <= _43;
    end
    assign _2685 = _2679 + _2570;
    assign _2681 = _2679 == _1534;
    assign _2682 = ~ _2681;
    assign _2683 = _2676 & _2682;
    assign _2686 = _2683 ? _2685 : _2679;
    assign _2688 = _46 ? _1536 : _2686;
    assign _44 = _2688;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _2679 <= _1536;
        else
            _2679 <= _44;
    end
    assign _2701 = _2695 + _2570;
    assign _2697 = _2695 == _1534;
    assign _2698 = ~ _2697;
    assign _2699 = _2692 & _2698;
    assign _2702 = _2699 ? _2701 : _2695;
    assign _46 = host_drop_clear;
    assign _2704 = _46 ? _1536 : _2702;
    assign _47 = _2704;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _2695 <= _1536;
        else
            _2695 <= _47;
    end
    assign _2705 = { _2695,
                     _2679,
                     _2664,
                     _2604,
                     _2565 };
    assign _2756 = 1'b1;
    assign _2718 = f_act_en & _2717;
    assign _2752 = _2718 & _2751;
    assign _2757 = _2752 ? _2756 : _2755;
    assign _2759 = _64 ? _1364 : _2757;
    assign _49 = _2759;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _2755 <= _1364;
        else
            _2755 <= _49;
    end
    assign _2763 = { _2340,
                     _2314 };
    assign _2824 = _2820 ? _2812 : _2823;
    assign _2826 = _64 ? _1372 : _2824;
    assign _54 = _2826;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _2823 <= _1372;
        else
            _2823 <= _54;
    end
    assign _2819 = ~ _2818;
    assign _2809 = _2766 ? _2472 : _2441;
    assign _2805 = 3'b011;
    assign _2806 = _2779 ? _2805 : _2442;
    assign _2810 = _2774 ? _2809 : _2806;
    assign _2801 = 3'b101;
    assign _2800 = 3'b110;
    assign _2802 = _2793 ? _2801 : _2800;
    assign _2799 = 3'b111;
    assign _2803 = _2795 ? _2802 : _2799;
    assign _2811 = _2789 ? _2810 : _2803;
    assign _2794 = _199 & _409;
    assign _2790 = _334 | _62;
    assign _2791 = _2790 | _60;
    assign _2792 = _2791 | _285;
    assign _2793 = f_sweeping & _2792;
    assign _2795 = _2793 | _2794;
    assign _2796 = _2795 | _1590;
    assign _2785 = f_image_valid & _2784;
    assign _2786 = ~ _2785;
    assign _2787 = _450 & _2786;
    assign _2777 = _57[1:1];
    assign _2778 = _2777 & _2340;
    assign _57 = host_lane_we;
    assign _2775 = _57[0:0];
    assign _2776 = _2775 & _2314;
    assign _2779 = _2776 | _2778;
    assign _2788 = _2779 | _2787;
    assign _58 = _1507;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _1520 <= _1364;
        else
            _1520 <= _58;
    end
    assign _2771 = _1507 | _1520;
    assign _2770 = _62 & _1561;
    assign _2772 = _2770 & _2771;
    assign _2768 = ~ _1561;
    assign _60 = host_cov_re;
    assign _62 = host_cov_we;
    assign _2767 = _62 | _60;
    assign _2769 = _2767 & _2768;
    assign _2773 = _2769 | _2772;
    assign _2765 = ~ _1561;
    assign _2764 = _334 | _331;
    assign _2766 = _2764 & _2765;
    assign _2774 = _2766 | _2773;
    assign _2789 = _2774 | _2788;
    assign _2797 = _2789 | _2796;
    assign _2812 = _2797 ? _2811 : _1372;
    assign _2814 = _2812 == _1372;
    assign _2815 = ~ _2814;
    assign _2820 = _2815 & _2819;
    assign _2828 = _2820 ? _2756 : _2818;
    assign _64 = host_err_clear;
    assign _2830 = _64 ? _1364 : _2828;
    assign _65 = _2830;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _2818 <= _1364;
        else
            _2818 <= _65;
    end
    assign _67 = _1512;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _1515 <= _1536;
        else
            _1515 <= _67;
    end
    assign _1512 = { _1511,
                     f_winner };
    assign _2690 = _1512 == _1515;
    assign _2691 = ~ _2690;
    assign _2831 = ~ _1507;
    assign _2832 = _1504 & _2831;
    assign _68 = _2832;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _1507 <= _1364;
        else
            _1507 <= _68;
    end
    assign _70 = host_cover_en;
    assign _1504 = _1503 & _70;
    assign _2689 = _1504 & _1507;
    assign _2692 = _2689 & _2691;
    assign _2839 = _2692 ? _2756 : _2837;
    assign _2841 = _2834 ? _1364 : _2839;
    assign _71 = _2841;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _2837 <= _1364;
        else
            _2837 <= _71;
    end
    assign _2676 = _232 & _2675;
    assign _2846 = _2676 ? _2756 : _2844;
    assign _2848 = _2834 ? _1364 : _2846;
    assign _73 = _2848;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _2844 <= _1364;
        else
            _2844 <= _73;
    end
    assign _2849 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _2849;
    assign _75 = f_pkt_drop1;
    assign _2851 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _2851;
    assign _76 = f_pkt_drop0;
    assign _2858 = _76 | _75;
    assign _2856 = _410 & _2547;
    assign _2658 = ~ _2657;
    assign _2651 = f_eng_wait & f_eng_push;
    assign _2659 = _2651 & _2658;
    assign _2585 = ~ _2584;
    assign _2581 = _2577 & _2580;
    assign _2586 = _2581 & _2585;
    assign _2853 = _2586 | _2659;
    assign _77 = _2853;
    assign _2854 = f_rx_push & _837;
    assign _2855 = _2854 | _77;
    assign _2857 = _2855 | _2856;
    assign _2859 = _2857 | _2858;
    assign _2864 = _2859 ? _2756 : _2862;
    assign _2866 = _2834 ? _1364 : _2864;
    assign _78 = _2866;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _2862 <= _1364;
        else
            _2862 <= _78;
    end
    assign _2870 = _562[61:61];
    assign _2871 = f_entry_now & _2870;
    assign _2876 = _2871 ? _2756 : _2874;
    assign _82 = host_irq_ack;
    assign _2878 = _82 ? _1364 : _2876;
    assign _2880 = _2834 ? _1364 : _2878;
    assign _83 = _2880;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _2874 <= _1364;
        else
            _2874 <= _83;
    end
    assign _2909 = f_policy == _2908;
    assign _2911 = _2909 ? _2756 : _2869;
    assign _2907 = f_policy == _3711;
    assign _2913 = _2907 ? _2756 : _2911;
    assign _2914 = f_viol_now ? _2913 : _2869;
    assign _2915 = _1503 ? _2869 : _2914;
    assign _2882 = _458 == _1528;
    assign _2916 = _2882 ? _2915 : _2869;
    assign _2918 = _2834 ? _1364 : _2916;
    assign _84 = _2918;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _2869 <= _1364;
        else
            _2869 <= _84;
    end
    assign _2933 = ~ _2932;
    assign _86 = host_tx_wm;
    assign _2926 = { gnd,
                     _86 };
    assign _2927 = _2926 < _411;
    assign _2928 = ~ _2927;
    assign _88 = host_tx_wm_en;
    assign _2929 = _88 & _2928;
    assign _2921 = 5'b00001;
    assign _2919 = 5'b00000;
    assign _90 = host_rx_wm;
    assign _2920 = _90 == _2919;
    assign _2922 = _2920 ? _2921 : _90;
    assign _2923 = { gnd,
                     _2922 };
    assign _2924 = f_rx_rc < _2923;
    assign _2925 = ~ _2924;
    assign _2930 = _2925 | _2929;
    assign _2934 = _2930 | _2933;
    assign _2935 = _2934 | _2869;
    assign _2936 = _2935 | _2874;
    assign _93 = ram_cov_rdata;
    assign _2939 = 32'b00000000000000000000000000000000;
    assign _2937 = ~ f_sweeping;
    assign _2938 = _1561 & _2937;
    assign _2940 = _2938 ? _93 : _2939;
    assign _3488 = _2945 == _2799;
    assign _3489 = _2942 & _3488;
    assign _3486 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _3490 <= _3486;
        else
            if (_3489)
                _3490 <= _114;
    end
    assign _3482 = _2945 == _2800;
    assign _3483 = _2942 & _3482;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _3484 <= _3486;
        else
            if (_3483)
                _3484 <= _114;
    end
    assign _3476 = _2945 == _2801;
    assign _3477 = _2942 & _3476;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _3478 <= _3486;
        else
            if (_3477)
                _3478 <= _114;
    end
    assign _3470 = _2945 == _2442;
    assign _3471 = _2942 & _3470;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _3472 <= _3486;
        else
            if (_3471)
                _3472 <= _114;
    end
    assign _3464 = _2945 == _2805;
    assign _3465 = _2942 & _3464;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _3466 <= _3486;
        else
            if (_3465)
                _3466 <= _114;
    end
    assign _3458 = _2945 == _2441;
    assign _3459 = _2942 & _3458;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _3460 <= _3486;
        else
            if (_3459)
                _3460 <= _114;
    end
    assign _3452 = _2945 == _2472;
    assign _3453 = _2942 & _3452;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _3454 <= _3486;
        else
            if (_3453)
                _3454 <= _114;
    end
    assign _2947 = _2945 + _2472;
    assign _2948 = _2942 ? _2947 : _2945;
    assign _96 = _2948;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _2945 <= _1372;
        else
            _2945 <= _96;
    end
    assign _3446 = _2945 == _1372;
    assign _3447 = _2942 & _3446;
    assign _3416 = _3306 - _3411;
    assign _2956 = 29'b00000000000000000000000000000;
    assign _2958 = 29'b00000000000000000000000000001;
    assign _2959 = ts_hi_m1_n - _2958;
    assign _2952 = ts_reg[2:0];
    assign _2954 = _2952 == _2799;
    assign _2960 = _2954 ? _2959 : ts_hi_m1_n;
    assign _97 = _2960;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            ts_hi_m1_n <= _2956;
        else
            ts_hi_m1_n <= _97;
    end
    assign ts_hi_m1 = ~ ts_hi_m1_n;
    assign _3413 = ts_reg[31:3];
    assign _2978 = _2965 + _2472;
    assign _2974 = _2965 == _2799;
    assign _2975 = ~ _2974;
    assign _2972 = _944[0:0];
    assign _2976 = _2972 & _2975;
    assign _2979 = _2976 ? _2978 : _2965;
    assign _2969 = _944[0:0];
    assign _2970 = ~ _2969;
    assign _2967 = f_changed[0:0];
    assign _2966 = f_chg_now[0:0];
    assign _2968 = _2966 & _2967;
    assign _2971 = _2968 & _2970;
    assign _2981 = _2971 ? _2472 : _2979;
    assign _2962 = _458 == _1527;
    assign _2982 = _2962 ? _2981 : _2965;
    assign _98 = _2982;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _2965 <= _1372;
        else
            _2965 <= _98;
    end
    assign _3404 = _944[0:0];
    assign _3406 = _3404 ? _2965 : _1372;
    assign _2999 = _2986 + _2472;
    assign _2995 = _2986 == _2799;
    assign _2996 = ~ _2995;
    assign _2993 = _944[1:1];
    assign _2997 = _2993 & _2996;
    assign _3000 = _2997 ? _2999 : _2986;
    assign _2990 = _944[1:1];
    assign _2991 = ~ _2990;
    assign _2988 = f_changed[1:1];
    assign _2987 = f_chg_now[1:1];
    assign _2989 = _2987 & _2988;
    assign _2992 = _2989 & _2991;
    assign _3002 = _2992 ? _2472 : _3000;
    assign _2983 = _458 == _1527;
    assign _3003 = _2983 ? _3002 : _2986;
    assign _99 = _3003;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _2986 <= _1372;
        else
            _2986 <= _99;
    end
    assign _3401 = _944[1:1];
    assign _3403 = _3401 ? _2986 : _1372;
    assign _3407 = _3363 ? _3406 : _3403;
    assign _3020 = _3007 + _2472;
    assign _3016 = _3007 == _2799;
    assign _3017 = ~ _3016;
    assign _3014 = _944[2:2];
    assign _3018 = _3014 & _3017;
    assign _3021 = _3018 ? _3020 : _3007;
    assign _3011 = _944[2:2];
    assign _3012 = ~ _3011;
    assign _3009 = f_changed[2:2];
    assign _3008 = f_chg_now[2:2];
    assign _3010 = _3008 & _3009;
    assign _3013 = _3010 & _3012;
    assign _3023 = _3013 ? _2472 : _3021;
    assign _3004 = _458 == _1527;
    assign _3024 = _3004 ? _3023 : _3007;
    assign _100 = _3024;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _3007 <= _1372;
        else
            _3007 <= _100;
    end
    assign _3397 = _944[2:2];
    assign _3399 = _3397 ? _3007 : _1372;
    assign _3041 = _3028 + _2472;
    assign _3037 = _3028 == _2799;
    assign _3038 = ~ _3037;
    assign _3035 = _944[3:3];
    assign _3039 = _3035 & _3038;
    assign _3042 = _3039 ? _3041 : _3028;
    assign _3032 = _944[3:3];
    assign _3033 = ~ _3032;
    assign _3030 = f_changed[3:3];
    assign _3029 = f_chg_now[3:3];
    assign _3031 = _3029 & _3030;
    assign _3034 = _3031 & _3033;
    assign _3044 = _3034 ? _2472 : _3042;
    assign _3025 = _458 == _1527;
    assign _3045 = _3025 ? _3044 : _3028;
    assign _101 = _3045;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _3028 <= _1372;
        else
            _3028 <= _101;
    end
    assign _3394 = _944[3:3];
    assign _3396 = _3394 ? _3028 : _1372;
    assign _3400 = _3366 ? _3399 : _3396;
    assign _3408 = _3365 ? _3407 : _3400;
    assign _3062 = _3049 + _2472;
    assign _3058 = _3049 == _2799;
    assign _3059 = ~ _3058;
    assign _3056 = _944[4:4];
    assign _3060 = _3056 & _3059;
    assign _3063 = _3060 ? _3062 : _3049;
    assign _3053 = _944[4:4];
    assign _3054 = ~ _3053;
    assign _3051 = f_changed[4:4];
    assign _3050 = f_chg_now[4:4];
    assign _3052 = _3050 & _3051;
    assign _3055 = _3052 & _3054;
    assign _3065 = _3055 ? _2472 : _3063;
    assign _3046 = _458 == _1527;
    assign _3066 = _3046 ? _3065 : _3049;
    assign _102 = _3066;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _3049 <= _1372;
        else
            _3049 <= _102;
    end
    assign _3389 = _944[4:4];
    assign _3391 = _3389 ? _3049 : _1372;
    assign _3083 = _3070 + _2472;
    assign _3079 = _3070 == _2799;
    assign _3080 = ~ _3079;
    assign _3077 = _944[5:5];
    assign _3081 = _3077 & _3080;
    assign _3084 = _3081 ? _3083 : _3070;
    assign _3074 = _944[5:5];
    assign _3075 = ~ _3074;
    assign _3072 = f_changed[5:5];
    assign _3071 = f_chg_now[5:5];
    assign _3073 = _3071 & _3072;
    assign _3076 = _3073 & _3075;
    assign _3086 = _3076 ? _2472 : _3084;
    assign _3067 = _458 == _1527;
    assign _3087 = _3067 ? _3086 : _3070;
    assign _103 = _3087;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _3070 <= _1372;
        else
            _3070 <= _103;
    end
    assign _3386 = _944[5:5];
    assign _3388 = _3386 ? _3070 : _1372;
    assign _3392 = _3370 ? _3391 : _3388;
    assign _3104 = _3091 + _2472;
    assign _3100 = _3091 == _2799;
    assign _3101 = ~ _3100;
    assign _3098 = _944[6:6];
    assign _3102 = _3098 & _3101;
    assign _3105 = _3102 ? _3104 : _3091;
    assign _3095 = _944[6:6];
    assign _3096 = ~ _3095;
    assign _3093 = f_changed[6:6];
    assign _3092 = f_chg_now[6:6];
    assign _3094 = _3092 & _3093;
    assign _3097 = _3094 & _3096;
    assign _3107 = _3097 ? _2472 : _3105;
    assign _3088 = _458 == _1527;
    assign _3108 = _3088 ? _3107 : _3091;
    assign _104 = _3108;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _3091 <= _1372;
        else
            _3091 <= _104;
    end
    assign _3382 = _944[6:6];
    assign _3384 = _3382 ? _3091 : _1372;
    assign _3125 = _3112 + _2472;
    assign _3121 = _3112 == _2799;
    assign _3122 = ~ _3121;
    assign _3119 = _944[7:7];
    assign _3123 = _3119 & _3122;
    assign _3126 = _3123 ? _3125 : _3112;
    assign _3116 = _944[7:7];
    assign _3117 = ~ _3116;
    assign _3114 = f_changed[7:7];
    assign _3113 = f_chg_now[7:7];
    assign _3115 = _3113 & _3114;
    assign _3118 = _3115 & _3117;
    assign _3128 = _3118 ? _2472 : _3126;
    assign _3109 = _458 == _1527;
    assign _3129 = _3109 ? _3128 : _3112;
    assign _105 = _3129;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _3112 <= _1372;
        else
            _3112 <= _105;
    end
    assign _3379 = _944[7:7];
    assign _3381 = _3379 ? _3112 : _1372;
    assign _3385 = _3373 ? _3384 : _3381;
    assign _3393 = _3372 ? _3392 : _3385;
    assign _3409 = _3369 ? _3408 : _3393;
    assign _3374 = _973[7:7];
    assign _3373 = _973[6:6];
    assign _3375 = _3373 | _3374;
    assign _3371 = _973[5:5];
    assign _3370 = _973[4:4];
    assign _3372 = _3370 | _3371;
    assign _3376 = _3372 | _3375;
    assign _3367 = _973[3:3];
    assign _3366 = _973[2:2];
    assign _3368 = _3366 | _3367;
    assign _3364 = _973[1:1];
    assign _3363 = _973[0:0];
    assign _3365 = _3363 | _3364;
    assign _3369 = _3365 | _3368;
    assign _3377 = _3369 | _3376;
    assign _3410 = _3377 ? _3409 : _1372;
    assign _3147 = _3134 + _2472;
    assign _3143 = _3134 == _2799;
    assign _3144 = ~ _3143;
    assign _3141 = f_changed[0:0];
    assign _3145 = _3141 & _3144;
    assign _3148 = _3145 ? _3147 : _3134;
    assign _3138 = f_changed[0:0];
    assign _3139 = ~ _3138;
    assign _3137 = f_chg_now[0:0];
    assign _3140 = _3137 & _3139;
    assign _3150 = _3140 ? _2472 : _3148;
    assign _3131 = _458 == _1528;
    assign _3136 = _3131 ? _1372 : _3134;
    assign _3130 = _458 == _1527;
    assign _3151 = _3130 ? _3150 : _3136;
    assign _106 = _3151;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _3134 <= _1372;
        else
            _3134 <= _106;
    end
    assign _3352 = f_watch[0:0];
    assign _3351 = f_changed[0:0];
    assign _3353 = _3351 & _3352;
    assign _3355 = _3353 ? _3134 : _1372;
    assign _3169 = _3156 + _2472;
    assign _3165 = _3156 == _2799;
    assign _3166 = ~ _3165;
    assign _3163 = f_changed[1:1];
    assign _3167 = _3163 & _3166;
    assign _3170 = _3167 ? _3169 : _3156;
    assign _3160 = f_changed[1:1];
    assign _3161 = ~ _3160;
    assign _3159 = f_chg_now[1:1];
    assign _3162 = _3159 & _3161;
    assign _3172 = _3162 ? _2472 : _3170;
    assign _3153 = _458 == _1528;
    assign _3158 = _3153 ? _1372 : _3156;
    assign _3152 = _458 == _1527;
    assign _3173 = _3152 ? _3172 : _3158;
    assign _107 = _3173;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _3156 <= _1372;
        else
            _3156 <= _107;
    end
    assign _3347 = f_watch[1:1];
    assign _3346 = f_changed[1:1];
    assign _3348 = _3346 & _3347;
    assign _3350 = _3348 ? _3156 : _1372;
    assign _3356 = _3350 < _3355;
    assign _3357 = _3356 ? _3355 : _3350;
    assign _3191 = _3178 + _2472;
    assign _3187 = _3178 == _2799;
    assign _3188 = ~ _3187;
    assign _3185 = f_changed[2:2];
    assign _3189 = _3185 & _3188;
    assign _3192 = _3189 ? _3191 : _3178;
    assign _3182 = f_changed[2:2];
    assign _3183 = ~ _3182;
    assign _3181 = f_chg_now[2:2];
    assign _3184 = _3181 & _3183;
    assign _3194 = _3184 ? _2472 : _3192;
    assign _3175 = _458 == _1528;
    assign _3180 = _3175 ? _1372 : _3178;
    assign _3174 = _458 == _1527;
    assign _3195 = _3174 ? _3194 : _3180;
    assign _108 = _3195;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _3178 <= _1372;
        else
            _3178 <= _108;
    end
    assign _3340 = f_watch[2:2];
    assign _3339 = f_changed[2:2];
    assign _3341 = _3339 & _3340;
    assign _3343 = _3341 ? _3178 : _1372;
    assign _3213 = _3200 + _2472;
    assign _3209 = _3200 == _2799;
    assign _3210 = ~ _3209;
    assign _3207 = f_changed[3:3];
    assign _3211 = _3207 & _3210;
    assign _3214 = _3211 ? _3213 : _3200;
    assign _3204 = f_changed[3:3];
    assign _3205 = ~ _3204;
    assign _3203 = f_chg_now[3:3];
    assign _3206 = _3203 & _3205;
    assign _3216 = _3206 ? _2472 : _3214;
    assign _3197 = _458 == _1528;
    assign _3202 = _3197 ? _1372 : _3200;
    assign _3196 = _458 == _1527;
    assign _3217 = _3196 ? _3216 : _3202;
    assign _109 = _3217;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _3200 <= _1372;
        else
            _3200 <= _109;
    end
    assign _3335 = f_watch[3:3];
    assign _3334 = f_changed[3:3];
    assign _3336 = _3334 & _3335;
    assign _3338 = _3336 ? _3200 : _1372;
    assign _3344 = _3338 < _3343;
    assign _3345 = _3344 ? _3343 : _3338;
    assign _3358 = _3345 < _3357;
    assign _3359 = _3358 ? _3357 : _3345;
    assign _3235 = _3222 + _2472;
    assign _3231 = _3222 == _2799;
    assign _3232 = ~ _3231;
    assign _3229 = f_changed[4:4];
    assign _3233 = _3229 & _3232;
    assign _3236 = _3233 ? _3235 : _3222;
    assign _3226 = f_changed[4:4];
    assign _3227 = ~ _3226;
    assign _3225 = f_chg_now[4:4];
    assign _3228 = _3225 & _3227;
    assign _3238 = _3228 ? _2472 : _3236;
    assign _3219 = _458 == _1528;
    assign _3224 = _3219 ? _1372 : _3222;
    assign _3218 = _458 == _1527;
    assign _3239 = _3218 ? _3238 : _3224;
    assign _110 = _3239;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _3222 <= _1372;
        else
            _3222 <= _110;
    end
    assign _3326 = f_watch[4:4];
    assign _3325 = f_changed[4:4];
    assign _3327 = _3325 & _3326;
    assign _3329 = _3327 ? _3222 : _1372;
    assign _3257 = _3244 + _2472;
    assign _3253 = _3244 == _2799;
    assign _3254 = ~ _3253;
    assign _3251 = f_changed[5:5];
    assign _3255 = _3251 & _3254;
    assign _3258 = _3255 ? _3257 : _3244;
    assign _3248 = f_changed[5:5];
    assign _3249 = ~ _3248;
    assign _3247 = f_chg_now[5:5];
    assign _3250 = _3247 & _3249;
    assign _3260 = _3250 ? _2472 : _3258;
    assign _3241 = _458 == _1528;
    assign _3246 = _3241 ? _1372 : _3244;
    assign _3240 = _458 == _1527;
    assign _3261 = _3240 ? _3260 : _3246;
    assign _111 = _3261;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _3244 <= _1372;
        else
            _3244 <= _111;
    end
    assign _3321 = f_watch[5:5];
    assign _3320 = f_changed[5:5];
    assign _3322 = _3320 & _3321;
    assign _3324 = _3322 ? _3244 : _1372;
    assign _3330 = _3324 < _3329;
    assign _3331 = _3330 ? _3329 : _3324;
    assign _3279 = _3266 + _2472;
    assign _3275 = _3266 == _2799;
    assign _3276 = ~ _3275;
    assign _3273 = f_changed[6:6];
    assign _3277 = _3273 & _3276;
    assign _3280 = _3277 ? _3279 : _3266;
    assign _3270 = f_changed[6:6];
    assign _3271 = ~ _3270;
    assign _3269 = f_chg_now[6:6];
    assign _3272 = _3269 & _3271;
    assign _3282 = _3272 ? _2472 : _3280;
    assign _3263 = _458 == _1528;
    assign _3268 = _3263 ? _1372 : _3266;
    assign _3262 = _458 == _1527;
    assign _3283 = _3262 ? _3282 : _3268;
    assign _112 = _3283;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _3266 <= _1372;
        else
            _3266 <= _112;
    end
    assign _3314 = f_watch[6:6];
    assign _3313 = f_changed[6:6];
    assign _3315 = _3313 & _3314;
    assign _3317 = _3315 ? _3266 : _1372;
    assign _3301 = _3288 + _2472;
    assign _3297 = _3288 == _2799;
    assign _3298 = ~ _3297;
    assign _3295 = f_changed[7:7];
    assign _3299 = _3295 & _3298;
    assign _3302 = _3299 ? _3301 : _3288;
    assign _3292 = f_changed[7:7];
    assign _3293 = ~ _3292;
    assign _3291 = f_chg_now[7:7];
    assign _3294 = _3291 & _3293;
    assign _3304 = _3294 ? _2472 : _3302;
    assign _3285 = _458 == _1528;
    assign _3290 = _3285 ? _1372 : _3288;
    assign _3284 = _458 == _1527;
    assign _3305 = _3284 ? _3304 : _3290;
    assign _113 = _3305;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _3288 <= _1372;
        else
            _3288 <= _113;
    end
    assign _3309 = f_watch[7:7];
    assign _3308 = f_changed[7:7];
    assign _3310 = _3308 & _3309;
    assign _3312 = _3310 ? _3288 : _1372;
    assign _3318 = _3312 < _3317;
    assign _3319 = _3318 ? _3317 : _3312;
    assign _3332 = _3319 < _3331;
    assign _3333 = _3332 ? _3331 : _3319;
    assign _3360 = _3333 < _3359;
    assign _3361 = _3360 ? _3359 : _3333;
    assign _3362 = f_unexp_now ? _3361 : _1372;
    assign _3411 = f_amb_now ? _3410 : _3362;
    assign _3306 = ts_reg[2:0];
    assign _3412 = _3306 < _3411;
    assign _3415 = _3412 ? ts_hi_m1 : _3413;
    assign _3417 = { _3415,
                     _3416 };
    assign _3421 = { _3417,
                     _1511,
                     _3420,
                     _481 };
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _3424 <= _3486;
        else
            _3424 <= _3421;
    end
    assign _114 = _3424;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _3448 <= _3486;
        else
            if (_3447)
                _3448 <= _114;
    end
    assign _3441 = _3439 + _2472;
    assign _3431 = _115 + _2292;
    assign _3429 = _115 - _2292;
    assign _3432 = _2942 ? _3431 : _3429;
    assign _2675 = _115 == _2257;
    assign _2941 = ~ _2675;
    assign _2942 = _232 & _2941;
    assign _3427 = _2942 ^ _3426;
    assign _3433 = _3427 ? _3432 : _115;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _3436 <= _2297;
        else
            _3436 <= _3433;
    end
    assign _115 = _3436;
    assign _2932 = _115 == _2297;
    assign _3425 = ~ _2932;
    assign _117 = host_vlog_pop;
    assign _3426 = _117 & _3425;
    assign _3442 = _3426 ? _3441 : _3439;
    assign _118 = _3442;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _3439 <= _1372;
        else
            _3439 <= _118;
    end
    always @* begin
        case (_3439)
        0:
            _3491 = _3448;
        1:
            _3491 = _3454;
        2:
            _3491 = _3460;
        3:
            _3491 = _3466;
        4:
            _3491 = _3472;
        5:
            _3491 = _3478;
        6:
            _3491 = _3484;
        default:
            _3491 = _3490;
        endcase
    end
    assign _3703 = 5'b11111;
    assign _3704 = _121 == _3703;
    assign _3705 = _3497 & _3704;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _3706 <= _1536;
        else
            if (_3705)
                _3706 <= _236;
    end
    assign _3697 = 5'b11110;
    assign _3698 = _121 == _3697;
    assign _3699 = _3497 & _3698;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _3700 <= _1536;
        else
            if (_3699)
                _3700 <= _236;
    end
    assign _3691 = 5'b11101;
    assign _3692 = _121 == _3691;
    assign _3693 = _3497 & _3692;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _3694 <= _1536;
        else
            if (_3693)
                _3694 <= _236;
    end
    assign _3685 = 5'b11100;
    assign _3686 = _121 == _3685;
    assign _3687 = _3497 & _3686;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _3688 <= _1536;
        else
            if (_3687)
                _3688 <= _236;
    end
    assign _3679 = 5'b11011;
    assign _3680 = _121 == _3679;
    assign _3681 = _3497 & _3680;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _3682 <= _1536;
        else
            if (_3681)
                _3682 <= _236;
    end
    assign _3673 = 5'b11010;
    assign _3674 = _121 == _3673;
    assign _3675 = _3497 & _3674;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _3676 <= _1536;
        else
            if (_3675)
                _3676 <= _236;
    end
    assign _3667 = 5'b11001;
    assign _3668 = _121 == _3667;
    assign _3669 = _3497 & _3668;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _3670 <= _1536;
        else
            if (_3669)
                _3670 <= _236;
    end
    assign _3661 = 5'b11000;
    assign _3662 = _121 == _3661;
    assign _3663 = _3497 & _3662;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _3664 <= _1536;
        else
            if (_3663)
                _3664 <= _236;
    end
    assign _3655 = 5'b10111;
    assign _3656 = _121 == _3655;
    assign _3657 = _3497 & _3656;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _3658 <= _1536;
        else
            if (_3657)
                _3658 <= _236;
    end
    assign _3649 = 5'b10110;
    assign _3650 = _121 == _3649;
    assign _3651 = _3497 & _3650;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _3652 <= _1536;
        else
            if (_3651)
                _3652 <= _236;
    end
    assign _3643 = 5'b10101;
    assign _3644 = _121 == _3643;
    assign _3645 = _3497 & _3644;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _3646 <= _1536;
        else
            if (_3645)
                _3646 <= _236;
    end
    assign _3637 = 5'b10100;
    assign _3638 = _121 == _3637;
    assign _3639 = _3497 & _3638;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _3640 <= _1536;
        else
            if (_3639)
                _3640 <= _236;
    end
    assign _3631 = 5'b10011;
    assign _3632 = _121 == _3631;
    assign _3633 = _3497 & _3632;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _3634 <= _1536;
        else
            if (_3633)
                _3634 <= _236;
    end
    assign _3625 = 5'b10010;
    assign _3626 = _121 == _3625;
    assign _3627 = _3497 & _3626;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _3628 <= _1536;
        else
            if (_3627)
                _3628 <= _236;
    end
    assign _3619 = 5'b10001;
    assign _3620 = _121 == _3619;
    assign _3621 = _3497 & _3620;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _3622 <= _1536;
        else
            if (_3621)
                _3622 <= _236;
    end
    assign _3613 = 5'b10000;
    assign _3614 = _121 == _3613;
    assign _3615 = _3497 & _3614;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _3616 <= _1536;
        else
            if (_3615)
                _3616 <= _236;
    end
    assign _3607 = 5'b01111;
    assign _3608 = _121 == _3607;
    assign _3609 = _3497 & _3608;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _3610 <= _1536;
        else
            if (_3609)
                _3610 <= _236;
    end
    assign _3601 = 5'b01110;
    assign _3602 = _121 == _3601;
    assign _3603 = _3497 & _3602;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _3604 <= _1536;
        else
            if (_3603)
                _3604 <= _236;
    end
    assign _3595 = 5'b01101;
    assign _3596 = _121 == _3595;
    assign _3597 = _3497 & _3596;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _3598 <= _1536;
        else
            if (_3597)
                _3598 <= _236;
    end
    assign _3589 = 5'b01100;
    assign _3590 = _121 == _3589;
    assign _3591 = _3497 & _3590;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _3592 <= _1536;
        else
            if (_3591)
                _3592 <= _236;
    end
    assign _3583 = 5'b01011;
    assign _3584 = _121 == _3583;
    assign _3585 = _3497 & _3584;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _3586 <= _1536;
        else
            if (_3585)
                _3586 <= _236;
    end
    assign _3577 = 5'b01010;
    assign _3578 = _121 == _3577;
    assign _3579 = _3497 & _3578;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _3580 <= _1536;
        else
            if (_3579)
                _3580 <= _236;
    end
    assign _3571 = 5'b01001;
    assign _3572 = _121 == _3571;
    assign _3573 = _3497 & _3572;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _3574 <= _1536;
        else
            if (_3573)
                _3574 <= _236;
    end
    assign _3565 = 5'b01000;
    assign _3566 = _121 == _3565;
    assign _3567 = _3497 & _3566;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _3568 <= _1536;
        else
            if (_3567)
                _3568 <= _236;
    end
    assign _3559 = 5'b00111;
    assign _3560 = _121 == _3559;
    assign _3561 = _3497 & _3560;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _3562 <= _1536;
        else
            if (_3561)
                _3562 <= _236;
    end
    assign _3553 = 5'b00110;
    assign _3554 = _121 == _3553;
    assign _3555 = _3497 & _3554;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _3556 <= _1536;
        else
            if (_3555)
                _3556 <= _236;
    end
    assign _3547 = 5'b00101;
    assign _3548 = _121 == _3547;
    assign _3549 = _3497 & _3548;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _3550 <= _1536;
        else
            if (_3549)
                _3550 <= _236;
    end
    assign _3541 = 5'b00100;
    assign _3542 = _121 == _3541;
    assign _3543 = _3497 & _3542;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _3544 <= _1536;
        else
            if (_3543)
                _3544 <= _236;
    end
    assign _3535 = 5'b00011;
    assign _3536 = _121 == _3535;
    assign _3537 = _3497 & _3536;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _3538 <= _1536;
        else
            if (_3537)
                _3538 <= _236;
    end
    assign _3529 = 5'b00010;
    assign _3530 = _121 == _3529;
    assign _3531 = _3497 & _3530;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _3532 <= _1536;
        else
            if (_3531)
                _3532 <= _236;
    end
    assign _3524 = _121 == _2921;
    assign _3525 = _3497 & _3524;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _3526 <= _1536;
        else
            if (_3525)
                _3526 <= _236;
    end
    assign _3504 = f_rx_rc[4:0];
    assign _3505 = _3503 + _3504;
    assign _3499 = _121 + _2921;
    assign _3500 = _3497 ? _3499 : _121;
    assign _3506 = _233 ? _3505 : _3500;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _3509 <= _2919;
        else
            _3509 <= _3506;
    end
    assign _121 = _3509;
    assign _3518 = _121 == _2919;
    assign _3519 = _3497 & _3518;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _3520 <= _1536;
        else
            if (_3519)
                _3520 <= _236;
    end
    assign _3513 = _3503 + _2921;
    assign _3514 = _3511 ? _3513 : _3503;
    assign _122 = _3514;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _3503 <= _2919;
        else
            _3503 <= _122;
    end
    always @* begin
        case (_3503)
        0:
            _3707 = _3520;
        1:
            _3707 = _3526;
        2:
            _3707 = _3532;
        3:
            _3707 = _3538;
        4:
            _3707 = _3544;
        5:
            _3707 = _3550;
        6:
            _3707 = _3556;
        7:
            _3707 = _3562;
        8:
            _3707 = _3568;
        9:
            _3707 = _3574;
        10:
            _3707 = _3580;
        11:
            _3707 = _3586;
        12:
            _3707 = _3592;
        13:
            _3707 = _3598;
        14:
            _3707 = _3604;
        15:
            _3707 = _3610;
        16:
            _3707 = _3616;
        17:
            _3707 = _3622;
        18:
            _3707 = _3628;
        19:
            _3707 = _3634;
        20:
            _3707 = _3640;
        21:
            _3707 = _3646;
        22:
            _3707 = _3652;
        23:
            _3707 = _3658;
        24:
            _3707 = _3664;
        25:
            _3707 = _3670;
        26:
            _3707 = _3676;
        27:
            _3707 = _3682;
        28:
            _3707 = _3688;
        29:
            _3707 = _3694;
        30:
            _3707 = _3700;
        default:
            _3707 = _3706;
        endcase
    end
    assign _3708 = 32'b00000000000000000000000000000001;
    assign _3709 = ts_reg + _3708;
    assign _126 = _3709;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            ts_reg <= _2939;
        else
            ts_reg <= _126;
    end
    assign _3711 = 2'b00;
    assign _3418 = { _2896,
                     f_unexp_now };
    assign _3420 = f_amb_now ? _3711 : _3418;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _3712 <= _3711;
        else
            _3712 <= _3420;
    end
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _3715 <= _1364;
        else
            _3715 <= f_viol_now;
    end
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _3718 <= _3711;
        else
            _3718 <= f_winner;
    end
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _3721 <= _1364;
        else
            _3721 <= _1503;
    end
    assign _3722 = _562[60:60];
    assign _3723 = f_in_eval & _3722;
    assign _3724 = ~ _1561;
    assign _3871 = _139 & _3870;
    assign _3872 = ~ _3871;
    assign _3746 = _562[23:16];
    assign _3744 = _967[86:79];
    assign _3743 = _961[86:79];
    assign _3742 = _955[86:79];
    assign _3741 = _474[86:79];
    always @* begin
        case (f_winner)
        0:
            _3745 = _3741;
        1:
            _3745 = _3742;
        2:
            _3745 = _3743;
        default:
            _3745 = _3744;
        endcase
    end
    assign _3747 = f_entry_now ? _3746 : _3745;
    assign _3748 = _3747 & f_a_mask;
    assign _3739 = ~ f_a_mask;
    assign _3740 = f_poe & _3739;
    assign _3749 = _3740 | _3748;
    assign _3789 = _3749 | _3788;
    assign _3790 = _3728 ? _3789 : f_poe;
    assign _3792 = _443 ? _1536 : _3790;
    assign _3794 = _2834 ? _1536 : _3792;
    assign _136 = _3794;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            f_poe <= _1536;
        else
            f_poe <= _136;
    end
    assign _3873 = f_poe & _3872;
    assign _139 = host_open_drain;
    assign _6151 = ~ _139;
    assign _3868 = f_lane1_out & _3862;
    assign _3867 = ~ f_lane1_out;
    assign _3865 = ~ f_lane0_out;
    assign _3866 = _3865 & _3862;
    assign _3864 = f_lane0_out & _3862;
    assign _3863 = ~ f_lane0_out;
    assign _3862 = f_pout[0:0];
    assign _3861 = _453[2:0];
    always @* begin
        case (_3861)
        0:
            _3869 = _3862;
        1:
            _3869 = f_lane0_out;
        2:
            _3869 = _3863;
        3:
            _3869 = _3864;
        4:
            _3869 = _3866;
        5:
            _3869 = f_lane1_out;
        6:
            _3869 = _3867;
        default:
            _3869 = _3868;
        endcase
    end
    assign _3859 = f_lane1_out & _3853;
    assign _3858 = ~ f_lane1_out;
    assign _3856 = ~ f_lane0_out;
    assign _3857 = _3856 & _3853;
    assign _3855 = f_lane0_out & _3853;
    assign _3854 = ~ f_lane0_out;
    assign _3853 = f_pout[1:1];
    assign _3852 = _453[5:3];
    always @* begin
        case (_3852)
        0:
            _3860 = _3853;
        1:
            _3860 = f_lane0_out;
        2:
            _3860 = _3854;
        3:
            _3860 = _3855;
        4:
            _3860 = _3857;
        5:
            _3860 = f_lane1_out;
        6:
            _3860 = _3858;
        default:
            _3860 = _3859;
        endcase
    end
    assign _3850 = f_lane1_out & _3844;
    assign _3849 = ~ f_lane1_out;
    assign _3847 = ~ f_lane0_out;
    assign _3848 = _3847 & _3844;
    assign _3846 = f_lane0_out & _3844;
    assign _3845 = ~ f_lane0_out;
    assign _3844 = f_pout[2:2];
    assign _3843 = _453[8:6];
    always @* begin
        case (_3843)
        0:
            _3851 = _3844;
        1:
            _3851 = f_lane0_out;
        2:
            _3851 = _3845;
        3:
            _3851 = _3846;
        4:
            _3851 = _3848;
        5:
            _3851 = f_lane1_out;
        6:
            _3851 = _3849;
        default:
            _3851 = _3850;
        endcase
    end
    assign _3841 = f_lane1_out & _3835;
    assign _3840 = ~ f_lane1_out;
    assign _3838 = ~ f_lane0_out;
    assign _3839 = _3838 & _3835;
    assign _3837 = f_lane0_out & _3835;
    assign _3836 = ~ f_lane0_out;
    assign _3835 = f_pout[3:3];
    assign _3834 = _453[11:9];
    always @* begin
        case (_3834)
        0:
            _3842 = _3835;
        1:
            _3842 = f_lane0_out;
        2:
            _3842 = _3836;
        3:
            _3842 = _3837;
        4:
            _3842 = _3839;
        5:
            _3842 = f_lane1_out;
        6:
            _3842 = _3840;
        default:
            _3842 = _3841;
        endcase
    end
    assign _3832 = f_lane1_out & _3826;
    assign _3831 = ~ f_lane1_out;
    assign _3829 = ~ f_lane0_out;
    assign _3830 = _3829 & _3826;
    assign _3828 = f_lane0_out & _3826;
    assign _3827 = ~ f_lane0_out;
    assign _3826 = f_pout[4:4];
    assign _3825 = _453[14:12];
    always @* begin
        case (_3825)
        0:
            _3833 = _3826;
        1:
            _3833 = f_lane0_out;
        2:
            _3833 = _3827;
        3:
            _3833 = _3828;
        4:
            _3833 = _3830;
        5:
            _3833 = f_lane1_out;
        6:
            _3833 = _3831;
        default:
            _3833 = _3832;
        endcase
    end
    assign _3823 = f_lane1_out & _3817;
    assign _3822 = ~ f_lane1_out;
    assign _3820 = ~ f_lane0_out;
    assign _3821 = _3820 & _3817;
    assign _3819 = f_lane0_out & _3817;
    assign _3818 = ~ f_lane0_out;
    assign _3817 = f_pout[5:5];
    assign _3816 = _453[17:15];
    always @* begin
        case (_3816)
        0:
            _3824 = _3817;
        1:
            _3824 = f_lane0_out;
        2:
            _3824 = _3818;
        3:
            _3824 = _3819;
        4:
            _3824 = _3821;
        5:
            _3824 = f_lane1_out;
        6:
            _3824 = _3822;
        default:
            _3824 = _3823;
        endcase
    end
    assign _3814 = f_lane1_out & _3808;
    assign _3813 = ~ f_lane1_out;
    assign _3811 = ~ f_lane0_out;
    assign _3812 = _3811 & _3808;
    assign _3810 = f_lane0_out & _3808;
    assign _3809 = ~ f_lane0_out;
    assign _3808 = f_pout[6:6];
    assign _3807 = _453[20:18];
    always @* begin
        case (_3807)
        0:
            _3815 = _3808;
        1:
            _3815 = f_lane0_out;
        2:
            _3815 = _3809;
        3:
            _3815 = _3810;
        4:
            _3815 = _3812;
        5:
            _3815 = f_lane1_out;
        6:
            _3815 = _3813;
        default:
            _3815 = _3814;
        endcase
    end
    assign _3805 = f_lane1_out & _3799;
    assign _3804 = ~ f_lane1_out;
    assign _3802 = ~ f_lane0_out;
    assign _3803 = _3802 & _3799;
    assign _3801 = f_lane0_out & _3799;
    assign _3800 = ~ f_lane0_out;
    assign _6142 = _6141[3:0];
    assign _6144 = { _6142,
                     _2297 };
    assign _6138 = _6137[5:0];
    assign _6140 = { _6138,
                     _3711 };
    assign _6134 = f_tx_sr[6:0];
    assign _6136 = { _6134,
                     _1364 };
    assign _6133 = f_w_tx_pin[0:0];
    assign _6137 = _6133 ? _6136 : f_tx_sr;
    assign _6132 = f_w_tx_pin[1:1];
    assign _6141 = _6132 ? _6140 : _6137;
    assign _6131 = f_w_tx_pin[2:2];
    assign _6145 = _6131 ? _6144 : _6141;
    assign _6146 = _6145 & _3788;
    assign _3784 = _3783[3:0];
    assign _3786 = { _3784,
                     _2297 };
    assign _3780 = _3779[5:0];
    assign _3782 = { _3780,
                     _3711 };
    assign _3776 = _3775[6:0];
    assign _3778 = { _3776,
                     _1364 };
    assign _3773 = 8'b00001111;
    assign _3772 = 8'b00000011;
    always @* begin
        case (_3770)
        0:
            _3775 = _2570;
        1:
            _3775 = _3772;
        2:
            _3775 = _3773;
        default:
            _3775 = _1534;
        endcase
    end
    assign _3765 = f_w_tx_pin[0:0];
    assign _3779 = _3765 ? _3778 : _3775;
    assign _3764 = f_w_tx_pin[1:1];
    assign _3783 = _3764 ? _3782 : _3779;
    assign _3763 = f_w_tx_pin[2:2];
    assign _3787 = _3763 ? _3786 : _3783;
    assign _3750 = ~ f_entry_now;
    assign f_a_tx_en = _3750 & _3755;
    assign _3788 = f_a_tx_en ? _3787 : _1536;
    assign _6129 = ~ _3788;
    assign _6125 = _562[15:8];
    assign _6123 = _967[78:71];
    assign _6122 = _961[78:71];
    assign _6121 = _955[78:71];
    assign _6120 = _474[78:71];
    always @* begin
        case (f_winner)
        0:
            _6124 = _6120;
        1:
            _6124 = _6121;
        2:
            _6124 = _6122;
        default:
            _6124 = _6123;
        endcase
    end
    assign _6126 = f_entry_now ? _6125 : _6124;
    assign _6127 = _6126 & f_a_mask;
    assign _3737 = _562[7:0];
    assign _3735 = _967[70:63];
    assign _3734 = _961[70:63];
    assign _3733 = _955[70:63];
    assign _3732 = _474[70:63];
    always @* begin
        case (f_winner)
        0:
            _3736 = _3732;
        1:
            _3736 = _3733;
        2:
            _3736 = _3734;
        default:
            _3736 = _3735;
        endcase
    end
    assign f_a_mask = f_entry_now ? _3737 : _3736;
    assign _6118 = ~ f_a_mask;
    assign _6119 = f_pout & _6118;
    assign _6128 = _6119 | _6127;
    assign _6130 = _6128 & _6129;
    assign _6147 = _6130 | _6146;
    assign _3726 = _896 == _3711;
    assign f_drive = _3726 | _898;
    assign _3728 = f_act_en & f_drive;
    assign _6148 = _3728 ? _6147 : f_pout;
    assign _2782 = { gnd,
                     _149 };
    assign _2783 = _2782 < _1584;
    assign _2780 = { gnd,
                     _147 };
    assign _2781 = _2780 < _1584;
    assign _2784 = _2781 & _2783;
    assign _141 = host_crc_expect;
    assign _6111 = 32'b11111111111111111111111111111111;
    assign _3985 = 32'b11101101101110001000001100100000;
    assign _3983 = _3977[31:1];
    assign _3984 = { _1364,
                     _3983 };
    assign _3986 = _3984 ^ _3985;
    assign _3980 = _3977[31:1];
    assign _3981 = { _1364,
                     _3980 };
    assign _3973 = _3967[31:1];
    assign _3974 = { _1364,
                     _3973 };
    assign _3976 = _3974 ^ _3985;
    assign _3970 = _3967[31:1];
    assign _3971 = { _1364,
                     _3970 };
    assign _3963 = _3957[31:1];
    assign _3964 = { _1364,
                     _3963 };
    assign _3966 = _3964 ^ _3985;
    assign _3960 = _3957[31:1];
    assign _3961 = { _1364,
                     _3960 };
    assign _3953 = _3947[31:1];
    assign _3954 = { _1364,
                     _3953 };
    assign _3956 = _3954 ^ _3985;
    assign _3950 = _3947[31:1];
    assign _3951 = { _1364,
                     _3950 };
    assign _3943 = _3937[31:1];
    assign _3944 = { _1364,
                     _3943 };
    assign _3946 = _3944 ^ _3985;
    assign _3940 = _3937[31:1];
    assign _3941 = { _1364,
                     _3940 };
    assign _3933 = _3927[31:1];
    assign _3934 = { _1364,
                     _3933 };
    assign _3936 = _3934 ^ _3985;
    assign _3930 = _3927[31:1];
    assign _3931 = { _1364,
                     _3930 };
    assign _3923 = _3917[31:1];
    assign _3924 = { _1364,
                     _3923 };
    assign _3926 = _3924 ^ _3985;
    assign _3920 = _3917[31:1];
    assign _3921 = { _1364,
                     _3920 };
    assign _3913 = _3907[31:1];
    assign _3914 = { _1364,
                     _3913 };
    assign _3916 = _3914 ^ _3985;
    assign _3910 = _3907[31:1];
    assign _3911 = { _1364,
                     _3910 };
    assign _3904 = _425[127:120];
    assign _3903 = _425[119:112];
    assign _3902 = _425[111:104];
    assign _3901 = _425[103:96];
    assign _3900 = _425[95:88];
    assign _3899 = _425[87:80];
    assign _3898 = _425[79:72];
    assign _3897 = _425[71:64];
    assign _3896 = _425[63:56];
    assign _3895 = _425[55:48];
    assign _3894 = _425[47:40];
    assign _3893 = _425[39:32];
    assign _3892 = _425[31:24];
    assign _3891 = _425[23:16];
    assign _3890 = _425[15:8];
    assign _3889 = _425[7:0];
    assign _3886 = f_sw_cnt[3:0];
    assign _3888 = _3886 - _2292;
    always @* begin
        case (_3888)
        0:
            _3905 = _3889;
        1:
            _3905 = _3890;
        2:
            _3905 = _3891;
        3:
            _3905 = _3892;
        4:
            _3905 = _3893;
        5:
            _3905 = _3894;
        6:
            _3905 = _3895;
        7:
            _3905 = _3896;
        8:
            _3905 = _3897;
        9:
            _3905 = _3898;
        10:
            _3905 = _3899;
        11:
            _3905 = _3900;
        12:
            _3905 = _3901;
        13:
            _3905 = _3902;
        14:
            _3905 = _3903;
        default:
            _3905 = _3904;
        endcase
    end
    assign _3885 = 24'b000000000000000000000000;
    assign _3906 = { _3885,
                     _3905 };
    assign _3883 = f_sw_cnt == _1379;
    assign _3884 = ~ _3883;
    assign _3988 = _3884 ? _3987 : _3881;
    assign _3881 = _3876 ? _6111 : _3879;
    assign _3989 = f_sweeping ? _3988 : _3881;
    assign _142 = _3989;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _3879 <= _6111;
        else
            _3879 <= _142;
    end
    assign _3907 = _3879 ^ _3906;
    assign _3908 = _3907[0:0];
    assign _3917 = _3908 ? _3916 : _3911;
    assign _3918 = _3917[0:0];
    assign _3927 = _3918 ? _3926 : _3921;
    assign _3928 = _3927[0:0];
    assign _3937 = _3928 ? _3936 : _3931;
    assign _3938 = _3937[0:0];
    assign _3947 = _3938 ? _3946 : _3941;
    assign _3948 = _3947[0:0];
    assign _3957 = _3948 ? _3956 : _3951;
    assign _3958 = _3957[0:0];
    assign _3967 = _3958 ? _3966 : _3961;
    assign _3968 = _3967[0:0];
    assign _3977 = _3968 ? _3976 : _3971;
    assign _3978 = _3977[0:0];
    assign _3987 = _3978 ? _3986 : _3981;
    assign _6112 = _3987 ^ _6111;
    assign f_sw_match = _6112 == _141;
    assign _6114 = f_sw_last ? f_sw_match : _6110;
    assign _6116 = _6098 ? _1364 : _6114;
    assign _6105 = f_store_we | _145;
    assign _6106 = _6105 | f_spec_we;
    assign _6108 = _6106 ? _1364 : f_image_valid;
    assign _6110 = _3876 ? _1364 : _6108;
    assign _3992 = 13'b0000000000001;
    assign _3993 = f_sw_cnt + _3992;
    assign _3991 = _3876 ? _1379 : f_sw_cnt;
    assign _3994 = f_sweeping ? _3993 : _3991;
    assign _143 = _3994;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            f_sw_cnt <= _1379;
        else
            f_sw_cnt <= _143;
    end
    assign f_sw_last = f_sw_cnt == _1586;
    assign _6101 = f_sw_last ? _1364 : _6094;
    assign _145 = host_crc_expect_we;
    assign _6095 = _450 | _334;
    assign _6096 = _6095 | _145;
    assign _6097 = _6096 | f_spec_we;
    assign _6098 = f_sweeping & _6097;
    assign _6103 = _6098 ? _1364 : _6101;
    assign _3875 = ~ f_sweeping;
    assign _6087 = f_entry_now ? _1528 : _458;
    assign _6083 = _4010 ? _1527 : _458;
    assign _2908 = 2'b11;
    assign _6074 = f_policy == _2908;
    assign _6076 = _6074 ? _3711 : _458;
    assign _6073 = f_policy == _1528;
    assign _6078 = _6073 ? _1527 : _6076;
    assign _6072 = f_policy == _3711;
    assign _6080 = _6072 ? _3711 : _6078;
    assign _6081 = f_viol_now ? _6080 : _458;
    assign _1498 = f_chgmask3 & f_multi_eff;
    assign _1500 = _1498 == _1536;
    assign _1491 = _1446 == _1361;
    assign _1486 = 16'b0000000000000000;
    assign _1487 = _1446 == _1486;
    assign _1488 = _1487 & _1468;
    assign _1485 = _1412 == _1442;
    assign _1489 = _1485 | _1488;
    assign _1492 = _1411 ? _1491 : _1489;
    assign _1482 = _925[3:0];
    assign _1484 = _1482 == _2297;
    assign _1493 = _1484 | _1492;
    assign _1480 = _1446 == _1361;
    assign _1476 = _1446 == _1486;
    assign _1477 = _1476 & _1468;
    assign _1474 = _1412 == _1442;
    assign _1478 = _1474 | _1477;
    assign _1481 = _1411 ? _1480 : _1478;
    assign _1472 = _1428 == _1361;
    assign _1467 = { _1379,
                     f_adjage3 };
    assign _1468 = _1409 < _1467;
    assign _1465 = _1428 == _1486;
    assign _1469 = _1465 & _1468;
    assign _1463 = _1412 == _1425;
    assign _1470 = _1463 | _1469;
    assign _1473 = _1411 ? _1472 : _1470;
    assign _1462 = _967[104:103];
    always @* begin
        case (_1462)
        0:
            _1494 = vdd;
        1:
            _1494 = _1473;
        2:
            _1494 = _1481;
        default:
            _1494 = _1493;
        endcase
    end
    assign _1461 = ~ _898;
    assign _1495 = _1461 | _1494;
    assign _1454 = _967[62:62];
    assign _1453 = _1451 == _2297;
    assign _1455 = _1453 & _1454;
    assign _1456 = _1455 & f_tx_last;
    assign _1457 = ~ _1456;
    assign _1451 = _967[61:58];
    always @* begin
        case (_1451)
        0:
            _1458 = _1457;
        1:
            _1458 = _825;
        2:
            _1458 = _829;
        3:
            _1458 = _833;
        4:
            _1458 = f_tx_empty;
        5:
            _1458 = _837;
        6:
            _1458 = f_flag6;
        7:
            _1458 = _854;
        8:
            _1458 = _859;
        9:
            _1458 = _862;
        10:
            _1458 = _865;
        11:
            _1458 = _868;
        12:
            _1458 = _873;
        13:
            _1458 = _876;
        14:
            _1458 = _887;
        default:
            _1458 = _890;
        endcase
    end
    assign _1459 = _1458 ^ _1454;
    assign _1446 = _967[57:42];
    assign _1448 = _1446 == _1361;
    assign _1441 = 17'b00000000000000000;
    assign _1436 = _425[73:58];
    assign _1435 = _463[73:58];
    assign _1433 = f_beat == _2442;
    assign _1434 = f_in_fetch & _1433;
    assign _1437 = _1434 ? _1436 : _1435;
    assign _1438 = { gnd,
                     _1437 };
    assign _1439 = _1438 + _1421;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _1442 <= _1441;
        else
            _1442 <= _1439;
    end
    assign _1443 = _1442 < _1412;
    assign _1444 = ~ _1443;
    assign _1428 = _967[41:26];
    assign _1430 = _1428 == _1486;
    assign _1420 = 14'b00000000000000;
    assign _1421 = { _1420,
                     _1348 };
    assign _1417 = _425[57:42];
    assign _1416 = _463[57:42];
    assign _1414 = f_beat == _2442;
    assign _1415 = f_in_fetch & _1414;
    assign _1418 = _1415 ? _1417 : _1416;
    assign _1419 = { gnd,
                     _1418 };
    assign _1422 = _1419 + _1421;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _1425 <= _1441;
        else
            _1425 <= _1422;
    end
    assign _1412 = { gnd,
                     _1409 };
    assign _1426 = _1412 < _1425;
    assign _1427 = ~ _1426;
    assign _1431 = _1427 | _1430;
    assign _1445 = _1431 & _1444;
    assign _1354 = _967[25:24];
    always @* begin
        case (_1354)
        0:
            _1409 = f_clk0;
        1:
            _1409 = _517;
        2:
            _1409 = _520;
        default:
            _1409 = _520;
        endcase
    end
    assign _1411 = _1409 == _1361;
    assign _1449 = _1411 ? _1448 : _1445;
    assign _1403 = f_changed_all & f_chgmask3;
    assign _1405 = _1403 == _1536;
    assign _1406 = ~ _1405;
    assign _1402 = f_chgmask3 == _1536;
    assign _1407 = _1402 | _1406;
    assign _1396 = _967[7:0];
    assign _1394 = _967[15:8];
    assign _1395 = _481 ^ _1394;
    assign _1397 = _1395 & _1396;
    assign _1399 = _1397 == _1536;
    assign _1400 = f_valid3 & _1399;
    assign _1408 = _1400 & _1407;
    assign _1450 = _1408 & _1449;
    assign _1460 = _1450 & _1459;
    assign _1496 = _1460 & _1495;
    assign _1497 = f_in_eval & _1496;
    assign _1501 = _1497 & _1500;
    assign f_fire3 = _1501 & _982;
    assign _947 = f_chgmask0 & f_multi_eff;
    assign _949 = _947 == _1536;
    assign _935 = _806 == _1361;
    assign _931 = _806 == _1486;
    assign _932 = _931 & _909;
    assign _929 = _525 == _802;
    assign _933 = _929 | _932;
    assign _936 = _523 ? _935 : _933;
    assign _926 = _925[3:0];
    assign _928 = _926 == _2297;
    assign _937 = _928 | _936;
    assign _921 = _806 == _1361;
    assign _917 = _806 == _1486;
    assign _918 = _917 & _909;
    assign _915 = _525 == _802;
    assign _919 = _915 | _918;
    assign _922 = _523 ? _921 : _919;
    assign _913 = _788 == _1361;
    assign _908 = { _1379,
                    f_adjage0 };
    assign _909 = _521 < _908;
    assign _903 = _788 == _1486;
    assign _910 = _903 & _909;
    assign _901 = _525 == _785;
    assign _911 = _901 | _910;
    assign _914 = _523 ? _913 : _911;
    assign _900 = _474[104:103];
    always @* begin
        case (_900)
        0:
            _938 = vdd;
        1:
            _938 = _914;
        2:
            _938 = _922;
        default:
            _938 = _937;
        endcase
    end
    assign _899 = ~ _898;
    assign _939 = _899 | _938;
    assign _814 = _474[62:62];
    assign _813 = _811 == _2297;
    assign _815 = _813 & _814;
    assign _819 = _815 & f_tx_last;
    assign _820 = ~ _819;
    assign _811 = _474[61:58];
    always @* begin
        case (_811)
        0:
            _891 = _820;
        1:
            _891 = _825;
        2:
            _891 = _829;
        3:
            _891 = _833;
        4:
            _891 = f_tx_empty;
        5:
            _891 = _837;
        6:
            _891 = f_flag6;
        7:
            _891 = _854;
        8:
            _891 = _859;
        9:
            _891 = _862;
        10:
            _891 = _865;
        11:
            _891 = _868;
        12:
            _891 = _873;
        13:
            _891 = _876;
        14:
            _891 = _887;
        default:
            _891 = _890;
        endcase
    end
    assign _892 = _891 ^ _814;
    assign _806 = _474[57:42];
    assign _808 = _806 == _1361;
    assign _796 = _425[121:106];
    assign _795 = _472[121:106];
    assign _793 = f_beat == _2472;
    assign _794 = f_in_fetch & _793;
    assign _797 = _794 ? _796 : _795;
    assign _798 = { gnd,
                    _797 };
    assign _799 = _798 + _781;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _802 <= _1441;
        else
            _802 <= _799;
    end
    assign _803 = _802 < _525;
    assign _804 = ~ _803;
    assign _788 = _474[41:26];
    assign _790 = _788 == _1486;
    assign _781 = { _1420,
                    _780 };
    assign _535 = _425[105:90];
    assign _534 = _472[105:90];
    assign _532 = f_beat == _2472;
    assign _533 = f_in_fetch & _532;
    assign _536 = _533 ? _535 : _534;
    assign _537 = { gnd,
                    _536 };
    assign _782 = _537 + _781;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _785 <= _1441;
        else
            _785 <= _782;
    end
    assign _525 = { gnd,
                    _521 };
    assign _786 = _525 < _785;
    assign _787 = ~ _786;
    assign _791 = _787 | _790;
    assign _805 = _791 & _804;
    assign _511 = _474[25:24];
    always @* begin
        case (_511)
        0:
            _521 = f_clk0;
        1:
            _521 = _517;
        2:
            _521 = _520;
        default:
            _521 = _520;
        endcase
    end
    assign _523 = _521 == _1361;
    assign _809 = _523 ? _808 : _805;
    assign _505 = f_changed_all & f_chgmask0;
    assign _507 = _505 == _1536;
    assign _508 = ~ _507;
    assign _491 = f_chgmask0 == _1536;
    assign _509 = _491 | _508;
    assign _484 = _474[7:0];
    assign _482 = _474[15:8];
    assign _483 = _481 ^ _482;
    assign _485 = _483 & _484;
    assign _487 = _485 == _1536;
    assign _462 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    assign _6057 = f_beat + _2472;
    assign _1510 = 6'b000000;
    assign _147 = host_start_loc;
    assign _4011 = _4010 ? _4008 : _1511;
    assign _149 = host_recover_loc;
    assign _3998 = _2834 ? _149 : _3997;
    assign _150 = _3998;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _3997 <= _1510;
        else
            _3997 <= _150;
    end
    assign _4001 = f_policy == _1528;
    assign _4002 = _4001 ? _3997 : _1511;
    assign _4003 = f_viol_now ? _4002 : _1511;
    assign _4012 = _1503 ? _4011 : _4003;
    assign _3999 = _458 == _1528;
    assign _4013 = _3999 ? _4012 : _1511;
    assign _4014 = _2834 ? _147 : _4013;
    assign _151 = _4014;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _1511 <= _1510;
        else
            _1511 <= _151;
    end
    assign _4007 = _967[110:105];
    assign _4006 = _961[110:105];
    assign _4005 = _955[110:105];
    assign _4004 = _474[110:105];
    always @* begin
        case (f_winner)
        0:
            _4008 = _4004;
        1:
            _4008 = _4005;
        2:
            _4008 = _4006;
        default:
            _4008 = _4007;
        endcase
    end
    assign _4009 = _4008 == _1511;
    assign _4010 = ~ _4009;
    assign _6053 = _4010 ? _1372 : f_beat;
    assign _6048 = f_policy == _1528;
    assign _6050 = _6048 ? _1372 : f_beat;
    assign _2899 = f_changed_all & f_watch;
    assign _2901 = _2899 == _1536;
    assign _2902 = ~ _2901;
    assign _2897 = ~ _1503;
    assign _2898 = f_in_eval & _2897;
    assign f_unexp_now = _2898 & _2902;
    assign _4018 = ~ f_amb_now;
    assign _4019 = _2896 & _4018;
    assign _4021 = _4019 ? _2756 : _4017;
    assign _4022 = _1503 ? _4017 : _4021;
    assign _4017 = f_act_en ? _1364 : _2894;
    assign _4015 = _458 == _1528;
    assign _4023 = _4015 ? _4022 : _4017;
    assign _152 = _4023;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _2894 <= _1364;
        else
            _2894 <= _152;
    end
    assign _2895 = ~ _2894;
    assign _6042 = { _1379,
                     _5934 };
    assign _6038 = 16'b0000000000000001;
    assign _6039 = f_clk0 + _6038;
    assign _6035 = f_clk0 == _1361;
    assign _6036 = ~ _6035;
    assign _6037 = f_tick & _6036;
    assign _6040 = _6037 ? _6039 : f_clk0;
    assign _5920 = _562[26:24];
    assign _5918 = _967[93:91];
    assign _5917 = _961[93:91];
    assign _5916 = _955[93:91];
    assign _5915 = _474[93:91];
    assign _1293 = f_chgmask2 & f_multi_eff;
    assign _1295 = _1293 == _1536;
    assign _1286 = _1238 == _1361;
    assign _1282 = _1238 == _1486;
    assign _1283 = _1282 & _1263;
    assign _1280 = _1160 == _1234;
    assign _1284 = _1280 | _1283;
    assign _1287 = _1159 ? _1286 : _1284;
    assign _1277 = _925[3:0];
    assign _1279 = _1277 == _2297;
    assign _1288 = _1279 | _1287;
    assign _1275 = _1238 == _1361;
    assign _1271 = _1238 == _1486;
    assign _1272 = _1271 & _1263;
    assign _1269 = _1160 == _1234;
    assign _1273 = _1269 | _1272;
    assign _1276 = _1159 ? _1275 : _1273;
    assign _1267 = _1220 == _1361;
    assign _1262 = { _1379,
                     f_adjage2 };
    assign _1263 = _1157 < _1262;
    assign _1257 = _1220 == _1486;
    assign _1264 = _1257 & _1263;
    assign _1255 = _1160 == _1217;
    assign _1265 = _1255 | _1264;
    assign _1268 = _1159 ? _1267 : _1265;
    assign _1254 = _961[104:103];
    always @* begin
        case (_1254)
        0:
            _1289 = vdd;
        1:
            _1289 = _1268;
        2:
            _1289 = _1276;
        default:
            _1289 = _1288;
        endcase
    end
    assign _1253 = ~ _898;
    assign _1290 = _1253 | _1289;
    assign _1246 = _961[62:62];
    assign _1245 = _1243 == _2297;
    assign _1247 = _1245 & _1246;
    assign _1248 = _1247 & f_tx_last;
    assign _1249 = ~ _1248;
    assign _1243 = _961[61:58];
    always @* begin
        case (_1243)
        0:
            _1250 = _1249;
        1:
            _1250 = _825;
        2:
            _1250 = _829;
        3:
            _1250 = _833;
        4:
            _1250 = f_tx_empty;
        5:
            _1250 = _837;
        6:
            _1250 = f_flag6;
        7:
            _1250 = _854;
        8:
            _1250 = _859;
        9:
            _1250 = _862;
        10:
            _1250 = _865;
        11:
            _1250 = _868;
        12:
            _1250 = _873;
        13:
            _1250 = _876;
        14:
            _1250 = _887;
        default:
            _1250 = _890;
        endcase
    end
    assign _1251 = _1250 ^ _1246;
    assign _1238 = _961[57:42];
    assign _1240 = _1238 == _1361;
    assign _1228 = _425[89:74];
    assign _1227 = _466[89:74];
    assign _1225 = f_beat == _2805;
    assign _1226 = f_in_fetch & _1225;
    assign _1229 = _1226 ? _1228 : _1227;
    assign _1230 = { gnd,
                     _1229 };
    assign _1231 = _1230 + _1213;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _1234 <= _1441;
        else
            _1234 <= _1231;
    end
    assign _1235 = _1234 < _1160;
    assign _1236 = ~ _1235;
    assign _1220 = _961[41:26];
    assign _1222 = _1220 == _1486;
    assign _1213 = { _1420,
                     _1212 };
    assign _1165 = _425[73:58];
    assign _1164 = _466[73:58];
    assign _1162 = f_beat == _2805;
    assign _1163 = f_in_fetch & _1162;
    assign _1166 = _1163 ? _1165 : _1164;
    assign _1167 = { gnd,
                     _1166 };
    assign _1214 = _1167 + _1213;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _1217 <= _1441;
        else
            _1217 <= _1214;
    end
    assign _1160 = { gnd,
                     _1157 };
    assign _1218 = _1160 < _1217;
    assign _1219 = ~ _1218;
    assign _1223 = _1219 | _1222;
    assign _1237 = _1223 & _1236;
    assign _1156 = _961[25:24];
    always @* begin
        case (_1156)
        0:
            _1157 = f_clk0;
        1:
            _1157 = _517;
        2:
            _1157 = _520;
        default:
            _1157 = _520;
        endcase
    end
    assign _1159 = _1157 == _1361;
    assign _1241 = _1159 ? _1240 : _1237;
    assign _1150 = f_changed_all & f_chgmask2;
    assign _1152 = _1150 == _1536;
    assign _1153 = ~ _1152;
    assign _1149 = f_chgmask2 == _1536;
    assign _1154 = _1149 | _1153;
    assign _1143 = _961[7:0];
    assign _1141 = _961[15:8];
    assign _1142 = _481 ^ _1141;
    assign _1144 = _1142 & _1143;
    assign _1146 = _1144 == _1536;
    assign _1147 = f_valid2 & _1146;
    assign _1155 = _1147 & _1154;
    assign _1242 = _1155 & _1241;
    assign _1252 = _1242 & _1251;
    assign _1291 = _1252 & _1290;
    assign _1292 = f_in_eval & _1291;
    assign _1296 = _1292 & _1295;
    assign f_fire2 = _1296 & _982;
    assign _1300 = f_fire2 ? _1528 : _2908;
    assign f_policy = _562[59:58];
    assign _981 = f_policy == _1527;
    assign f_valid3 = _967[111:111];
    assign _971 = f_valid3 ? f_chgmask3 : _1536;
    assign f_valid2 = _961[111:111];
    assign _965 = f_valid2 ? f_chgmask2 : _1536;
    assign _959 = f_valid1 ? f_chgmask1 : _1536;
    assign _953 = f_valid0 ? f_chgmask0 : _1536;
    assign _954 = f_watch | _953;
    assign _960 = _954 | _959;
    assign _966 = _960 | _965;
    assign f_relevant = _966 | _971;
    assign _973 = f_multi_eff & f_relevant;
    assign _975 = _973 == _1536;
    assign _976 = ~ _975;
    assign f_amb_now = f_in_eval & _976;
    assign _978 = ~ f_amb_now;
    assign _982 = _978 | _981;
    assign _945 = f_changed & f_chg_now;
    assign _4028 = f_changed & f_chg_now;
    assign _4029 = _944 | _4028;
    assign _4025 = _458 == _1528;
    assign _4027 = _4025 ? _1536 : _944;
    assign _4024 = _458 == _1527;
    assign _4030 = _4024 ? _4029 : _4027;
    assign _4032 = _2834 ? _1536 : _4030;
    assign _153 = _4032;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _944 <= _1536;
        else
            _944 <= _153;
    end
    assign f_multi_eff = _944 | _945;
    assign _1136 = f_chgmask1 & f_multi_eff;
    assign _1138 = _1136 == _1536;
    assign _1129 = _1081 == _1361;
    assign _1125 = _1081 == _1486;
    assign _1126 = _1125 & _1106;
    assign _1123 = _1003 == _1077;
    assign _1127 = _1123 | _1126;
    assign _1130 = _1002 ? _1129 : _1127;
    assign _923 = 16'b1010110011100001;
    assign _4037 = _925[10:10];
    assign _4036 = _925[12:12];
    assign _4038 = _4036 ^ _4037;
    assign _4035 = _925[13:13];
    assign _4039 = _4035 ^ _4038;
    assign _4034 = _925[15:15];
    assign _4040 = _4034 ^ _4039;
    assign _4033 = _925[14:0];
    assign _4041 = { _4033,
                     _4040 };
    assign _154 = _4041;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _925 <= _923;
        else
            _925 <= _154;
    end
    assign _1120 = _925[3:0];
    assign _1122 = _1120 == _2297;
    assign _1131 = _1122 | _1130;
    assign _1118 = _1081 == _1361;
    assign _1114 = _1081 == _1486;
    assign _1115 = _1114 & _1106;
    assign _1112 = _1003 == _1077;
    assign _1116 = _1112 | _1115;
    assign _1119 = _1002 ? _1118 : _1116;
    assign _1110 = _1063 == _1361;
    assign _1105 = { _1379,
                     f_adjage1 };
    assign _1106 = _1000 < _1105;
    assign _1100 = _1063 == _1486;
    assign _1107 = _1100 & _1106;
    assign _1098 = _1003 == _1060;
    assign _1108 = _1098 | _1107;
    assign _1111 = _1002 ? _1110 : _1108;
    assign _1097 = _955[104:103];
    always @* begin
        case (_1097)
        0:
            _1132 = vdd;
        1:
            _1132 = _1111;
        2:
            _1132 = _1119;
        default:
            _1132 = _1131;
        endcase
    end
    assign _156 = host_role;
    assign _4042 = _2834 ? _156 : _896;
    assign _157 = _4042;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _896 <= _3711;
        else
            _896 <= _157;
    end
    assign _898 = _896 == _1528;
    assign _1096 = ~ _898;
    assign _1133 = _1096 | _1132;
    assign _4046 = _2532 ? _2756 : _4044;
    assign _4044 = _2498 ? _2756 : _890;
    assign _4047 = _1781 ? _4046 : _4044;
    assign _4049 = _2483 ? _1364 : _4047;
    assign _4051 = _2481 ? _1364 : _4049;
    assign _158 = _4051;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _890 <= _1364;
        else
            _890 <= _158;
    end
    assign _4549 = _4070[7:0];
    assign _4550 = _4549 == _4348;
    assign _4515 = _4070[7:0];
    assign _4516 = _4515 + _4348;
    assign _4517 = { _1536,
                     _4516 };
    assign _4511 = 16'b1010000000000001;
    assign _4509 = _4503[15:1];
    assign _4510 = { _1364,
                     _4509 };
    assign _4512 = _4510 ^ _4511;
    assign _4506 = _4503[15:1];
    assign _4507 = { _1364,
                     _4506 };
    assign _4499 = _4493[15:1];
    assign _4500 = { _1364,
                     _4499 };
    assign _4502 = _4500 ^ _4511;
    assign _4496 = _4493[15:1];
    assign _4497 = { _1364,
                     _4496 };
    assign _4489 = _4483[15:1];
    assign _4490 = { _1364,
                     _4489 };
    assign _4492 = _4490 ^ _4511;
    assign _4486 = _4483[15:1];
    assign _4487 = { _1364,
                     _4486 };
    assign _4479 = _4473[15:1];
    assign _4480 = { _1364,
                     _4479 };
    assign _4482 = _4480 ^ _4511;
    assign _4476 = _4473[15:1];
    assign _4477 = { _1364,
                     _4476 };
    assign _4469 = _4463[15:1];
    assign _4470 = { _1364,
                     _4469 };
    assign _4472 = _4470 ^ _4511;
    assign _4466 = _4463[15:1];
    assign _4467 = { _1364,
                     _4466 };
    assign _4459 = _4453[15:1];
    assign _4460 = { _1364,
                     _4459 };
    assign _4462 = _4460 ^ _4511;
    assign _4456 = _4453[15:1];
    assign _4457 = { _1364,
                     _4456 };
    assign _4449 = _4443[15:1];
    assign _4450 = { _1364,
                     _4449 };
    assign _4452 = _4450 ^ _4511;
    assign _4446 = _4443[15:1];
    assign _4447 = { _1364,
                     _4446 };
    assign _4439 = _4433[15:1];
    assign _4440 = { _1364,
                     _4439 };
    assign _4442 = _4440 ^ _4511;
    assign _4436 = _4433[15:1];
    assign _4437 = { _1364,
                     _4436 };
    assign _4432 = { _1536,
                     _4348 };
    assign _4433 = _4070 ^ _4432;
    assign _4434 = _4433[0:0];
    assign _4443 = _4434 ? _4442 : _4437;
    assign _4444 = _4443[0:0];
    assign _4453 = _4444 ? _4452 : _4447;
    assign _4454 = _4453[0:0];
    assign _4463 = _4454 ? _4462 : _4457;
    assign _4464 = _4463[0:0];
    assign _4473 = _4464 ? _4472 : _4467;
    assign _4474 = _4473[0:0];
    assign _4483 = _4474 ? _4482 : _4477;
    assign _4484 = _4483[0:0];
    assign _4493 = _4484 ? _4492 : _4487;
    assign _4494 = _4493[0:0];
    assign _4503 = _4494 ? _4502 : _4497;
    assign _4504 = _4503[0:0];
    assign _4513 = _4504 ? _4512 : _4507;
    assign _4427 = 8'b00000111;
    assign _4424 = _4419[6:0];
    assign _4426 = { _4424,
                     _1364 };
    assign _4428 = _4426 ^ _4427;
    assign _4421 = _4419[6:0];
    assign _4423 = { _4421,
                     _1364 };
    assign _4414 = _4409[6:0];
    assign _4416 = { _4414,
                     _1364 };
    assign _4418 = _4416 ^ _4427;
    assign _4411 = _4409[6:0];
    assign _4413 = { _4411,
                     _1364 };
    assign _4404 = _4399[6:0];
    assign _4406 = { _4404,
                     _1364 };
    assign _4408 = _4406 ^ _4427;
    assign _4401 = _4399[6:0];
    assign _4403 = { _4401,
                     _1364 };
    assign _4394 = _4389[6:0];
    assign _4396 = { _4394,
                     _1364 };
    assign _4398 = _4396 ^ _4427;
    assign _4391 = _4389[6:0];
    assign _4393 = { _4391,
                     _1364 };
    assign _4384 = _4379[6:0];
    assign _4386 = { _4384,
                     _1364 };
    assign _4388 = _4386 ^ _4427;
    assign _4381 = _4379[6:0];
    assign _4383 = { _4381,
                     _1364 };
    assign _4374 = _4369[6:0];
    assign _4376 = { _4374,
                     _1364 };
    assign _4378 = _4376 ^ _4427;
    assign _4371 = _4369[6:0];
    assign _4373 = { _4371,
                     _1364 };
    assign _4364 = _4359[6:0];
    assign _4366 = { _4364,
                     _1364 };
    assign _4368 = _4366 ^ _4427;
    assign _4361 = _4359[6:0];
    assign _4363 = { _4361,
                     _1364 };
    assign _4354 = _4349[6:0];
    assign _4356 = { _4354,
                     _1364 };
    assign _4358 = _4356 ^ _4427;
    assign _4351 = _4349[6:0];
    assign _4353 = { _4351,
                     _1364 };
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _4347 <= _1536;
        else
            _4347 <= _4344;
    end
    assign _4073 = _164[2:2];
    assign _4348 = _4073 ? _4347 : f_eng_d;
    assign _4072 = _4070[7:0];
    assign _4349 = _4072 ^ _4348;
    assign _4350 = _4349[7:7];
    assign _4359 = _4350 ? _4358 : _4353;
    assign _4360 = _4359[7:7];
    assign _4369 = _4360 ? _4368 : _4363;
    assign _4370 = _4369[7:7];
    assign _4379 = _4370 ? _4378 : _4373;
    assign _4380 = _4379[7:7];
    assign _4389 = _4380 ? _4388 : _4383;
    assign _4390 = _4389[7:7];
    assign _4399 = _4390 ? _4398 : _4393;
    assign _4400 = _4399[7:7];
    assign _4409 = _4400 ? _4408 : _4403;
    assign _4410 = _4409[7:7];
    assign _4419 = _4410 ? _4418 : _4413;
    assign _4420 = _4419[7:7];
    assign _4429 = _4420 ? _4428 : _4423;
    assign _4430 = { _1536,
                     _4429 };
    assign _4066 = _4052 == _1528;
    assign _4069 = _4066 ? _1361 : _1486;
    assign _4521 = _4052 == _3711;
    assign _4523 = _4521 ? _1486 : _4069;
    assign _4519 = _4061 ? _4518 : _2389;
    assign _4524 = _4055 ? _4523 : _4519;
    assign _159 = _4524;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _2389 <= _1486;
        else
            _2389 <= _159;
    end
    assign _4540 = _4061 ? _1364 : _4064;
    assign _4536 = f_w_rx_pin[2:2];
    assign _4534 = f_w_rx_op == _3711;
    assign _4535 = _1503 & _4534;
    assign _4537 = _4535 & _4536;
    assign _4532 = _4531 | _233;
    assign _4538 = _4532 | _4537;
    assign _4542 = _4538 ? _2756 : _4540;
    assign _4544 = _4055 ? _1364 : _4542;
    assign _160 = _4544;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _4064 <= _1364;
        else
            _4064 <= _160;
    end
    assign _4070 = _4064 ? _4069 : _2389;
    always @* begin
        case (_4052)
        0:
            _4518 = _4070;
        1:
            _4518 = _4430;
        2:
            _4518 = _4513;
        default:
            _4518 = _4517;
        endcase
    end
    assign _4548 = _4518 == _1486;
    assign _4546 = _4052 == _2908;
    assign _4551 = _4546 ? _4550 : _4548;
    assign _4057 = f_act_en & _2717;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _4060 <= _1364;
        else
            _4060 <= _4057;
    end
    assign _4056 = _164[2:2];
    assign _4061 = _4056 ? _4060 : f_eng_push;
    assign _4552 = _4061 ? _4551 : _886;
    assign _4052 = _164[1:0];
    assign _4054 = _4052 == _3711;
    assign _4055 = _2834 | _4054;
    assign _4554 = _4055 ? _1364 : _4552;
    assign _161 = _4554;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _886 <= _1364;
        else
            _886 <= _161;
    end
    assign _4561 = _4560 ^ _168;
    assign _4562 = _4561 & _166;
    assign _4564 = _4562 == _1486;
    assign _4555 = ~ _302;
    assign _4565 = _4555 & _4564;
    assign _4567 = _4565 ? _2756 : _883;
    assign _4568 = _1790 ? _4567 : _883;
    assign _4569 = _2532 ? _883 : _4568;
    assign _4570 = _1781 ? _4569 : _883;
    assign _4572 = _2483 ? _1364 : _4570;
    assign _4574 = _2481 ? _1364 : _4572;
    assign _162 = _4574;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _883 <= _1364;
        else
            _883 <= _162;
    end
    assign _164 = host_crc_cfg;
    assign _877 = _164[1:0];
    assign _879 = _877 == _3711;
    assign _880 = ~ _879;
    assign _887 = _880 ? _886 : _883;
    assign _166 = host_lane1_sync_mask;
    assign _168 = host_lane1_sync;
    assign _4612 = g_crc[31:16];
    assign _4613 = _4612 ^ _168;
    assign _4614 = _4613 & _166;
    assign _4616 = _4614 == _1486;
    assign _4587 = _2523 == _4586;
    assign _4588 = ~ _4587;
    assign _4590 = _4581 ? _4589 : g_crc_bad;
    assign _4591 = _1790 ? _4590 : g_crc_bad;
    assign _4592 = _2532 ? g_crc_bad : _4591;
    assign _4593 = _1781 ? _4592 : g_crc_bad;
    assign _4595 = _2483 ? _1364 : _4593;
    assign _169 = _4595;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            g_crc_bad <= _1364;
        else
            g_crc_bad <= _169;
    end
    assign _4589 = g_crc_bad | _4588;
    assign _4606 = ~ _4589;
    assign _4604 = 6'b000001;
    assign _4605 = g_left == _4604;
    assign _4607 = _4605 ? _4606 : _876;
    assign _4608 = _4581 ? _4607 : _876;
    assign _4609 = _1790 ? _4608 : _876;
    assign _4610 = _2532 ? _876 : _4609;
    assign _4611 = _1781 ? _4610 : _876;
    assign _4599 = ~ _2481;
    assign _4597 = ~ _2483;
    assign _4596 = g_rx_push & _302;
    assign _4598 = _4596 & _4597;
    assign _4600 = _4598 & _4599;
    assign _170 = _4600;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            g_resid_chk <= _1364;
        else
            g_resid_chk <= _170;
    end
    assign _4617 = g_resid_chk ? _4616 : _4611;
    assign _4619 = _2483 ? _1364 : _4617;
    assign _4621 = _2481 ? _1364 : _4619;
    assign _171 = _4621;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _876 <= _1364;
        else
            _876 <= _171;
    end
    assign _4625 = _2471 ? _2756 : _4623;
    assign _4623 = _2437 ? _2756 : _868;
    assign _4626 = _2093 ? _4625 : _4623;
    assign _4628 = _2422 ? _1364 : _4626;
    assign _4630 = _2420 ? _1364 : _4628;
    assign _172 = _4630;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _868 <= _1364;
        else
            _868 <= _172;
    end
    assign _4637 = _4636 ^ _177;
    assign _4638 = _4637 & _175;
    assign _4640 = _4638 == _1486;
    assign _4631 = ~ _367;
    assign _4641 = _4631 & _4640;
    assign _4643 = _4641 ? _2756 : _865;
    assign _4644 = _2102 ? _4643 : _865;
    assign _4645 = _2471 ? _865 : _4644;
    assign _4646 = _2093 ? _4645 : _865;
    assign _4648 = _2422 ? _1364 : _4646;
    assign _4650 = _2420 ? _1364 : _4648;
    assign _173 = _4650;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _865 <= _1364;
        else
            _865 <= _173;
    end
    assign _175 = host_lane0_sync_mask;
    assign _177 = host_lane0_sync;
    assign _4688 = g_crc_0[31:16];
    assign _4689 = _4688 ^ _177;
    assign _4690 = _4689 & _175;
    assign _4692 = _4690 == _1486;
    assign _4663 = _2462 == _4662;
    assign _4664 = ~ _4663;
    assign _4666 = _4657 ? _4665 : g_crc_bad_0;
    assign _4667 = _2102 ? _4666 : g_crc_bad_0;
    assign _4668 = _2471 ? g_crc_bad_0 : _4667;
    assign _4669 = _2093 ? _4668 : g_crc_bad_0;
    assign _4671 = _2422 ? _1364 : _4669;
    assign _178 = _4671;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            g_crc_bad_0 <= _1364;
        else
            g_crc_bad_0 <= _178;
    end
    assign _4665 = g_crc_bad_0 | _4664;
    assign _4682 = ~ _4665;
    assign _4681 = g_left_0 == _4604;
    assign _4683 = _4681 ? _4682 : _862;
    assign _4684 = _4657 ? _4683 : _862;
    assign _4685 = _2102 ? _4684 : _862;
    assign _4686 = _2471 ? _862 : _4685;
    assign _4687 = _2093 ? _4686 : _862;
    assign _4675 = ~ _2420;
    assign _4673 = ~ _2422;
    assign _4672 = g_rx_push_0 & _367;
    assign _4674 = _4672 & _4673;
    assign _4676 = _4674 & _4675;
    assign _179 = _4676;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            g_resid_chk_0 <= _1364;
        else
            g_resid_chk_0 <= _179;
    end
    assign _4693 = g_resid_chk_0 ? _4692 : _4687;
    assign _4695 = _2422 ? _1364 : _4693;
    assign _4697 = _2420 ? _1364 : _4695;
    assign _180 = _4697;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _862 <= _1364;
        else
            _862 <= _180;
    end
    assign _182 = host_match_addr;
    assign _853 = f_rx_sr[7:1];
    assign _854 = _853 == _182;
    assign _851 = f_rx_sr[7:7];
    assign _849 = f_rx_sr[6:6];
    assign _847 = f_rx_sr[5:5];
    assign _845 = f_rx_sr[4:4];
    assign _843 = f_rx_sr[3:3];
    assign _841 = f_rx_sr[2:2];
    assign _839 = f_rx_sr[1:1];
    assign _838 = f_rx_sr[0:0];
    assign _840 = _838 ^ _839;
    assign _842 = _840 ^ _841;
    assign _844 = _842 ^ _843;
    assign _846 = _844 ^ _845;
    assign _848 = _846 ^ _847;
    assign _850 = _848 ^ _849;
    assign f_flag6 = _850 ^ _851;
    assign _836 = 6'b100000;
    assign _4735 = f_rx_used + _4604;
    assign _4733 = f_rx_used - _4604;
    assign _4736 = _3497 ? _4735 : _4733;
    assign _4729 = f_rx_rc - _4604;
    assign _4730 = _3511 ? _4729 : f_rx_rc;
    assign _4725 = ~ _233;
    assign _4719 = ~ f_eng_push;
    assign _4720 = _4531 & _4719;
    assign _4708 = _4531 & f_eng_push;
    assign _4707 = _4706 | _4531;
    assign _4709 = _2657 ? _4708 : _4707;
    assign _4702 = ~ _2657;
    assign _4703 = _4702 & _4531;
    assign _4710 = f_eng_wait ? _4709 : _4703;
    assign _4699 = ~ f_eng_push;
    assign _4698 = ~ f_eng_wait;
    assign _4700 = _4698 & _4699;
    assign _4701 = _233 | _4700;
    assign _4712 = _4701 ? _1364 : _4710;
    assign _183 = _4712;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _4706 <= _1364;
        else
            _4706 <= _183;
    end
    assign _4721 = _4706 | _4720;
    assign _4718 = f_eng_wait & _2657;
    assign _4722 = _4718 & _4721;
    assign _4715 = ~ f_eng_push;
    assign _4716 = _4715 | _2657;
    assign _4527 = f_w_rx_pin[1:1];
    assign _4525 = ~ f_entry_now;
    assign _4526 = _2630 & _4525;
    assign _4528 = _4526 & _4527;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _4531 <= _1364;
        else
            _4531 <= _4528;
    end
    assign _4713 = ~ f_eng_wait;
    assign _4714 = _4713 & _4531;
    assign _4717 = _4714 & _4716;
    assign _4723 = _4717 | _4722;
    assign _184 = _4723;
    assign _4726 = _184 & _4725;
    assign _4724 = ~ _231;
    assign _4727 = _4724 | _4726;
    assign _4738 = _4727 ? _4737 : _4730;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _4741 <= _1510;
        else
            _4741 <= _4738;
    end
    assign f_rx_rc = _4741;
    assign _3493 = f_rx_rc == _1510;
    assign _3510 = ~ _3493;
    assign _187 = host_rx_pop;
    assign _3511 = _187 & _3510;
    assign _3496 = ~ _233;
    assign _3494 = ~ _837;
    assign _4748 = ~ _4747;
    assign _4744 = f_eng_wait | f_eng_push;
    assign _4742 = _2577 | _2580;
    assign _4743 = _2545 | _4742;
    assign _4745 = _4743 | _4744;
    assign _4749 = _4745 & _4748;
    assign f_rx_push = _4749;
    assign _3495 = f_rx_push & _3494;
    assign _3497 = _3495 & _3496;
    assign _4731 = _3497 ^ _3511;
    assign _4737 = _4731 ? _4736 : f_rx_used;
    assign _4750 = _233 ? _4730 : _4737;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _4753 <= _1510;
        else
            _4753 <= _4750;
    end
    assign f_rx_used = _4753;
    assign _837 = f_rx_used == _836;
    assign _833 = f_rx_sr[0:0];
    assign _4773 = f_tx_sr[7:1];
    assign _4774 = { vdd,
                     _4773 };
    assign _4769 = f_tx_sr[7:4];
    assign _4770 = { _2221,
                     _4769 };
    assign _4766 = f_tx_sr[7:2];
    assign _4767 = { _2908,
                     _4766 };
    assign _4763 = f_tx_sr[7:1];
    assign _4764 = { vdd,
                     _4763 };
    assign _3769 = f_w_rx_pin[1:0];
    assign _3767 = f_w_rx_op == _3711;
    assign _3770 = _3767 ? _3769 : _3711;
    always @* begin
        case (_3770)
        0:
            _4772 = _4764;
        1:
            _4772 = _4767;
        2:
            _4772 = _4770;
        default:
            _4772 = _1534;
        endcase
    end
    assign _4775 = f_entry_now ? _4774 : _4772;
    assign _4761 = _4344[7:7];
    assign _4760 = _4344[6:6];
    assign _4759 = _4344[5:5];
    assign _4758 = _4344[4:4];
    assign _4757 = _4344[3:3];
    assign _4756 = _4344[2:2];
    assign _4755 = _4344[1:1];
    assign _4754 = _4344[0:0];
    assign _4762 = { _4754,
                     _4755,
                     _4756,
                     _4757,
                     _4758,
                     _4759,
                     _4760,
                     _4761 };
    assign _4344 = f_tx_empty ? _1534 : _4342;
    always @* begin
        case (f_a_tx_op)
        0:
            _4776 = f_tx_sr;
        1:
            _4776 = _4344;
        2:
            _4776 = _4762;
        default:
            _4776 = _4775;
        endcase
    end
    assign _4777 = f_act_en ? _4776 : f_tx_sr;
    assign _190 = _4777;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            f_tx_sr <= _1536;
        else
            f_tx_sr <= _190;
    end
    assign _829 = f_tx_sr[0:0];
    assign _192 = host_cnt_b;
    assign _4788 = _823 + _2570;
    assign _194 = host_cnt_a;
    assign _196 = host_cnt_updown;
    assign _4789 = _196 ? _4788 : _194;
    assign _4786 = _823 - _2570;
    assign _4783 = _562[30:29];
    assign _4781 = _967[99:98];
    assign _4780 = _961[99:98];
    assign _4779 = _955[99:98];
    assign _4778 = _474[99:98];
    always @* begin
        case (f_winner)
        0:
            _4782 = _4778;
        1:
            _4782 = _4779;
        2:
            _4782 = _4780;
        default:
            _4782 = _4781;
        endcase
    end
    assign _4784 = f_entry_now ? _4783 : _4782;
    always @* begin
        case (_4784)
        0:
            _4790 = _823;
        1:
            _4790 = _4786;
        2:
            _4790 = _4789;
        default:
            _4790 = _192;
        endcase
    end
    assign _4791 = f_act_en ? _4790 : _823;
    assign _197 = _4791;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _823 <= _1536;
        else
            _823 <= _197;
    end
    assign _825 = _823 == _1536;
    assign f_tx_head_mark = _4341[8:8];
    assign _5899 = _411 + _4604;
    assign _5897 = _411 - _4604;
    assign _5900 = _4147 ? _5899 : _5897;
    assign _2547 = _411 == _836;
    assign _4146 = ~ _2547;
    assign _4143 = ~ _409;
    assign _199 = host_tx_push;
    assign _4144 = _199 & _4143;
    assign _2543 = _389 & _405;
    assign _2544 = ~ _2543;
    assign _2175 = ~ g_rx_push_0;
    assign _2169 = g_bitpos_0 + _2472;
    assign _2164 = ~ _2101;
    assign g_tx_bit = _2154 & _2162;
    assign _2165 = g_tx_bit & _2164;
    assign _2166 = _2165 & g_data_left_0;
    assign _2167 = _2126 | _2166;
    assign _2170 = _2167 ? _2169 : g_bitpos_0;
    assign _2172 = _2170 == _1372;
    assign _2173 = ~ _2172;
    assign _2138 = _2137 & _405;
    assign _2174 = _2138 & _2173;
    assign _2176 = _2174 & _2175;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _2179 <= _1364;
        else
            _2179 <= _2176;
    end
    assign _2131 = g_bitpos_0 == _2799;
    assign _2122 = g_cnt_0[5:0];
    assign _2123 = _2122 < _215;
    assign _2124 = ~ _2123;
    assign _2118 = g_cnt_0[15:6];
    assign _2120 = _2118 == _1376;
    assign _2121 = ~ _2120;
    assign _2125 = _2121 | _2124;
    assign _5886 = ~ _401;
    assign _5887 = _405 & _5886;
    assign _5888 = _5887 | _2140;
    assign _5891 = _5888 ? _1527 : _1528;
    assign _5879 = ~ _2162;
    assign _5880 = _2154 & _5879;
    assign _5881 = _859 | _5880;
    assign _5882 = _5881 | _5871;
    assign _5884 = _5882 ? _1528 : _5878;
    assign _5865 = g_run_0 + _2472;
    assign _5862 = g_run_0 + _2472;
    assign _5858 = vdd == g_last_0;
    assign _5856 = g_run_0 == _1372;
    assign _5857 = ~ _5856;
    assign _5859 = _5857 & _5858;
    assign _5863 = _5859 ? _5862 : _2472;
    assign _5854 = _381 == _1528;
    assign _5866 = _5854 ? _5865 : _5863;
    assign _5867 = _5866 == _207;
    assign _5848 = g_run_0 + _2472;
    assign _5844 = gnd == g_last_0;
    assign _5842 = g_run_0 == _1372;
    assign _5843 = ~ _5842;
    assign _5845 = _5843 & _5844;
    assign _5849 = _5845 ? _5848 : _2472;
    assign _5840 = _381 == _1528;
    assign _5851 = _5840 ? _1372 : _5849;
    assign _5852 = _5851 == _207;
    assign _5868 = _2462 ? _5867 : _5852;
    assign _5869 = _2096 & _5868;
    assign _5870 = ~ _5869;
    assign _5836 = g_left_0 == _4604;
    assign _5834 = g_left_0 == _1510;
    assign _5837 = _4657 ? _5836 : _5834;
    assign _5829 = g_cnt_0 + _6038;
    assign _5830 = _5829 == _2115;
    assign _5827 = g_cnt_0 == _2115;
    assign _5831 = _2117 ? _5830 : _5827;
    assign _5825 = ~ _2471;
    assign _5826 = _2093 & _5825;
    assign _5832 = _5826 & _5831;
    assign _5838 = _5832 & _5837;
    assign _5871 = _5838 & _5870;
    assign _5873 = _5871 ? _2908 : _5824;
    assign _5875 = _2471 ? _3711 : _5873;
    assign _5821 = _2162 ? _5819 : _2908;
    assign _5815 = _1940 & _1938;
    assign _5817 = _5815 ? _1528 : g_mode_0;
    assign _5819 = _2142 ? _1528 : _5817;
    assign _5822 = _2154 ? _5821 : _5819;
    assign _4822 = _2162 ? _4821 : _4794;
    assign _4823 = _2154 ? _4822 : _4794;
    assign _200 = _4823;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _4794 <= _1364;
        else
            _4794 <= _200;
    end
    assign _4835 = ~ _4821;
    assign _4833 = ~ f_lane0_out;
    assign _4834 = _4821 ? f_lane0_out : _4833;
    always @* begin
        case (_399)
        0:
            _4836 = _4821;
        1:
            _4836 = _4834;
        2:
            _4836 = _4835;
        default:
            _4836 = _4821;
        endcase
    end
    assign _4837 = _2162 ? _4836 : _2756;
    assign _4838 = _2154 ? _4837 : f_lane0_out;
    assign _4830 = ~ _2153;
    assign _4827 = _399 == _1528;
    assign _4824 = ~ _405;
    assign _4825 = _1918 & _4824;
    assign _4828 = _4825 & _4827;
    assign _4829 = _4828 & _2092;
    assign _4831 = _4829 & _4830;
    assign _4839 = _4831 ? _4794 : _4838;
    assign _4841 = _2437 ? _2756 : _4839;
    assign _4843 = _2137 ? _2756 : _4841;
    assign _4845 = _2422 ? _2756 : _4843;
    assign _4847 = _2420 ? _2756 : _4845;
    assign _201 = _4847;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _201;
    end
    assign _2435 = _1931 == f_lane0_out;
    assign _2436 = ~ _2435;
    assign _2070 = _2064 == _1486;
    assign _2067 = _1985 == _2064;
    assign _2058 = _395[15:2];
    assign _2059 = { _3711,
                     _2058 };
    assign _2055 = _395[15:1];
    assign _2056 = { _1364,
                     _2055 };
    assign _2060 = _2056 + _2059;
    assign _2052 = _395[15:1];
    assign _2053 = { _1364,
                     _2052 };
    assign _2050 = _405 & _1942;
    assign _2061 = _2050 ? _2060 : _2053;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _2064 <= _1486;
        else
            _2064 <= _2061;
    end
    assign _2065 = g_ph_0 == _2064;
    assign _2049 = ~ _2048;
    assign _2066 = _2049 & _2065;
    assign _2041 = ~ g_hoff_0;
    assign _2018 = _2015[17:0];
    assign _2014 = 19'b0000000000000000000;
    assign _2012 = _1952 + _1954;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _2015 <= _2014;
        else
            _2015 <= _2012;
    end
    assign _2016 = _2015[18:18];
    assign _2017 = ~ _2016;
    assign _2019 = { _2017,
                     _2018 };
    assign _2010 = _2002[17:0];
    assign _2008 = _2002[18:18];
    assign _2009 = ~ _2008;
    assign _2011 = { _2009,
                     _2010 };
    assign _2020 = _2011 < _2019;
    assign _2005 = _2002[17:0];
    assign _2000 = ~ _1980;
    assign _1999 = ~ _1998;
    assign _2001 = _1999 & _2000;
    assign _1995 = { gnd,
                     g_ph_0 };
    assign _1988 = g_ph_0 == _1486;
    assign _1989 = { _1988,
                     _1988 };
    assign _1990 = { _1989,
                     _1989 };
    assign _1991 = { _1990,
                     _1990 };
    assign _1992 = { _1991,
                     _1991 };
    assign _1993 = { _1992,
                     _1988 };
    assign _1986 = { gnd,
                     _1985 };
    assign _1994 = _1986 | _1993;
    assign _1979 = ~ _1978;
    assign _5807 = ~ g_hoff_0;
    assign _5804 = _1940 & _1938;
    assign _5805 = _5804 & _1942;
    assign _5806 = _5805 ? _1978 : g_hoff_0;
    assign _2044 = _2028 < g_ph_0;
    assign _2045 = ~ _2044;
    assign _1985 = g_ph_0 - _6038;
    assign _5790 = g_ph_0 + _6038;
    assign _5791 = _2048 ? _5790 : g_ph_0;
    assign _5792 = _2042 ? _1985 : _5791;
    assign _5794 = _1945 ? _1486 : _5792;
    assign _5796 = _5794 + _6038;
    assign _4879 = _4875 == _1441;
    assign _4871 = { gnd,
                     _395 };
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _4874 <= _1441;
        else
            _4874 <= _4871;
    end
    assign _4866 = 17'b00000000000000001;
    assign _4865 = { gnd,
                     _395 };
    assign _4867 = _4865 - _4866;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _4870 <= _1441;
        else
            _4870 <= _4867;
    end
    assign _203 = host_lane0_div_frac;
    assign _4883 = { gnd,
                     _203 };
    assign _4885 = _4884[7:0];
    assign _4886 = _4881 ? _4885 : _4856;
    assign _4887 = _4853 ? _4886 : _4856;
    assign _4889 = _2422 ? _1536 : _4887;
    assign _204 = _4889;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _4856 <= _1536;
        else
            _4856 <= _204;
    end
    assign _4882 = { gnd,
                     _4856 };
    assign _4884 = _4882 + _4883;
    assign _4890 = _4884[8:8];
    assign _4891 = _4881 ? _4890 : g_extra;
    assign _4892 = _4853 ? _4891 : g_extra;
    assign _4894 = _2422 ? _1364 : _4892;
    assign _205 = _4894;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            g_extra <= _1364;
        else
            g_extra <= _205;
    end
    assign _4875 = g_extra ? _4874 : _4870;
    assign _4861 = { gnd,
                     g_ph_0 };
    assign _4876 = _4861 == _4875;
    assign _4859 = ~ _2048;
    assign _4858 = ~ _2042;
    assign _4860 = _4858 & _4859;
    assign _4877 = _4860 & _4876;
    assign _4880 = _1945 ? _4879 : _4877;
    assign _4857 = ~ _401;
    assign _4881 = _4857 & _4880;
    assign _5798 = _4881 ? _1486 : _5796;
    assign _4852 = ~ _401;
    assign _5787 = ~ _2204;
    assign _5780 = _2323 ? _2756 : _2318;
    assign _2729 = ~ _2728;
    assign _2722 = g_bitpos_0 == _1372;
    assign _207 = host_lane0_stuff_len;
    assign _5769 = g_run_0 + _2472;
    assign _5770 = _2462 ? _5769 : _1372;
    assign _5765 = g_run_0 + _2472;
    assign _5761 = _2462 == g_last_0;
    assign _5759 = g_run_0 == _1372;
    assign _5760 = ~ _5759;
    assign _5762 = _5760 & _5761;
    assign _5766 = _5762 ? _5765 : _2472;
    assign _5757 = _381 == _1528;
    assign _5771 = _5757 ? _5770 : _5766;
    assign _5772 = _2471 ? _5755 : _5771;
    assign _5751 = g_run_0 + _2472;
    assign _5752 = _4821 ? _5751 : _1372;
    assign _5747 = g_run_0 + _2472;
    assign _5743 = _4821 == g_last_0;
    assign _5741 = g_run_0 == _1372;
    assign _5742 = ~ _5741;
    assign _5744 = _5742 & _5743;
    assign _5748 = _5744 ? _5747 : _2472;
    assign _5739 = _381 == _1528;
    assign _5753 = _5739 ? _5752 : _5748;
    assign _4910 = _4909 ? _4907 : g_lim;
    assign _4911 = g_len_cap ? _4910 : g_lim;
    assign _208 = _4911;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            g_lim <= _1536;
        else
            g_lim <= _208;
    end
    assign _2114 = { _1536,
                     g_lim };
    assign _210 = host_lane0_frame_bits;
    assign _4635 = g_sr[14:0];
    assign _4636 = { _4635,
                     _2462 };
    assign _4912 = _2102 ? _4636 : g_sr;
    assign _4913 = _2471 ? g_sr : _4912;
    assign _4914 = _2093 ? _4913 : g_sr;
    assign _4916 = _2422 ? _1486 : _4914;
    assign _211 = _4916;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            g_sr <= _1486;
        else
            g_sr <= _211;
    end
    assign _4902 = g_sr[3:0];
    assign _213 = host_lane0_len_max;
    assign _4903 = _213 < _4902;
    assign _4904 = _4903 ? _213 : _4902;
    assign _4906 = { _1364,
                     _4904,
                     _1372 };
    assign _215 = host_lane0_skip;
    assign _4900 = { _3711,
                     _215 };
    assign _4907 = _4900 + _4906;
    assign _4908 = { _1536,
                     _4907 };
    assign _4909 = _4908 < _210;
    assign _4937 = _4909 ? _2756 : g_len_known;
    assign _4923 = g_cnt_0[5:0];
    assign _4924 = _4923 == _365;
    assign _4919 = g_cnt_0[15:6];
    assign _4921 = _4919 == _1376;
    assign _4917 = ~ _367;
    assign _217 = host_lane0_len_en;
    assign _4918 = _217 & _4917;
    assign _4922 = _4918 & _4921;
    assign _4925 = _4922 & _4924;
    assign _4927 = _4925 ? _2756 : g_len_cap;
    assign _4928 = _2117 ? _4927 : g_len_cap;
    assign _4929 = _2102 ? _4928 : g_len_cap;
    assign _4930 = _2471 ? g_len_cap : _4929;
    assign _4931 = _2093 ? _4930 : g_len_cap;
    assign _4933 = g_len_cap ? _1364 : _4931;
    assign _4935 = _2422 ? _1364 : _4933;
    assign _218 = _4935;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            g_len_cap <= _1364;
        else
            g_len_cap <= _218;
    end
    assign _4938 = g_len_cap ? _4937 : g_len_known;
    assign _4940 = _2422 ? _1364 : _4938;
    assign _219 = _4940;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            g_len_known <= _1364;
        else
            g_len_known <= _219;
    end
    assign _2115 = g_len_known ? _2114 : _210;
    assign _5731 = g_cnt_0 + _6038;
    assign _5732 = _2117 ? _5731 : _5729;
    assign _5733 = _2102 ? _5732 : _5729;
    assign _5706 = _2471 ? _5705 : _2462;
    assign _4818 = _4810[7:7];
    assign _4817 = _4810[6:6];
    assign _4816 = _4810[5:5];
    assign _4815 = _4810[4:4];
    assign _4814 = _4810[3:3];
    assign _4813 = _4810[2:2];
    assign _4812 = _4810[1:1];
    assign _4808 = _4800[7:7];
    assign _4807 = _4800[6:6];
    assign _4806 = _4800[5:5];
    assign _4805 = _4800[4:4];
    assign _4804 = _4800[3:3];
    assign _4803 = _4800[2:2];
    assign _4802 = _4800[1:1];
    assign _4944 = _2323 ? _2416 : _4943;
    assign _220 = _4944;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _4943 <= _1536;
        else
            _4943 <= _220;
    end
    assign _221 = _4943;
    assign _4338 = _4150 == _3703;
    assign _4339 = _4147 & _4338;
    assign _4336 = 9'b000000000;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _4340 <= _4336;
        else
            if (_4339)
                _4340 <= _4140;
    end
    assign _4332 = _4150 == _3697;
    assign _4333 = _4147 & _4332;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _4334 <= _4336;
        else
            if (_4333)
                _4334 <= _4140;
    end
    assign _4326 = _4150 == _3691;
    assign _4327 = _4147 & _4326;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _4328 <= _4336;
        else
            if (_4327)
                _4328 <= _4140;
    end
    assign _4320 = _4150 == _3685;
    assign _4321 = _4147 & _4320;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _4322 <= _4336;
        else
            if (_4321)
                _4322 <= _4140;
    end
    assign _4314 = _4150 == _3679;
    assign _4315 = _4147 & _4314;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _4316 <= _4336;
        else
            if (_4315)
                _4316 <= _4140;
    end
    assign _4308 = _4150 == _3673;
    assign _4309 = _4147 & _4308;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _4310 <= _4336;
        else
            if (_4309)
                _4310 <= _4140;
    end
    assign _4302 = _4150 == _3667;
    assign _4303 = _4147 & _4302;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _4304 <= _4336;
        else
            if (_4303)
                _4304 <= _4140;
    end
    assign _4296 = _4150 == _3661;
    assign _4297 = _4147 & _4296;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _4298 <= _4336;
        else
            if (_4297)
                _4298 <= _4140;
    end
    assign _4290 = _4150 == _3655;
    assign _4291 = _4147 & _4290;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _4292 <= _4336;
        else
            if (_4291)
                _4292 <= _4140;
    end
    assign _4284 = _4150 == _3649;
    assign _4285 = _4147 & _4284;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _4286 <= _4336;
        else
            if (_4285)
                _4286 <= _4140;
    end
    assign _4278 = _4150 == _3643;
    assign _4279 = _4147 & _4278;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _4280 <= _4336;
        else
            if (_4279)
                _4280 <= _4140;
    end
    assign _4272 = _4150 == _3637;
    assign _4273 = _4147 & _4272;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _4274 <= _4336;
        else
            if (_4273)
                _4274 <= _4140;
    end
    assign _4266 = _4150 == _3631;
    assign _4267 = _4147 & _4266;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _4268 <= _4336;
        else
            if (_4267)
                _4268 <= _4140;
    end
    assign _4260 = _4150 == _3625;
    assign _4261 = _4147 & _4260;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _4262 <= _4336;
        else
            if (_4261)
                _4262 <= _4140;
    end
    assign _4254 = _4150 == _3619;
    assign _4255 = _4147 & _4254;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _4256 <= _4336;
        else
            if (_4255)
                _4256 <= _4140;
    end
    assign _4248 = _4150 == _3613;
    assign _4249 = _4147 & _4248;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _4250 <= _4336;
        else
            if (_4249)
                _4250 <= _4140;
    end
    assign _4242 = _4150 == _3607;
    assign _4243 = _4147 & _4242;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _4244 <= _4336;
        else
            if (_4243)
                _4244 <= _4140;
    end
    assign _4236 = _4150 == _3601;
    assign _4237 = _4147 & _4236;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _4238 <= _4336;
        else
            if (_4237)
                _4238 <= _4140;
    end
    assign _4230 = _4150 == _3595;
    assign _4231 = _4147 & _4230;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _4232 <= _4336;
        else
            if (_4231)
                _4232 <= _4140;
    end
    assign _4224 = _4150 == _3589;
    assign _4225 = _4147 & _4224;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _4226 <= _4336;
        else
            if (_4225)
                _4226 <= _4140;
    end
    assign _4218 = _4150 == _3583;
    assign _4219 = _4147 & _4218;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _4220 <= _4336;
        else
            if (_4219)
                _4220 <= _4140;
    end
    assign _4212 = _4150 == _3577;
    assign _4213 = _4147 & _4212;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _4214 <= _4336;
        else
            if (_4213)
                _4214 <= _4140;
    end
    assign _4206 = _4150 == _3571;
    assign _4207 = _4147 & _4206;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _4208 <= _4336;
        else
            if (_4207)
                _4208 <= _4140;
    end
    assign _4200 = _4150 == _3565;
    assign _4201 = _4147 & _4200;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _4202 <= _4336;
        else
            if (_4201)
                _4202 <= _4140;
    end
    assign _4194 = _4150 == _3559;
    assign _4195 = _4147 & _4194;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _4196 <= _4336;
        else
            if (_4195)
                _4196 <= _4140;
    end
    assign _4188 = _4150 == _3553;
    assign _4189 = _4147 & _4188;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _4190 <= _4336;
        else
            if (_4189)
                _4190 <= _4140;
    end
    assign _4182 = _4150 == _3547;
    assign _4183 = _4147 & _4182;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _4184 <= _4336;
        else
            if (_4183)
                _4184 <= _4140;
    end
    assign _4176 = _4150 == _3541;
    assign _4177 = _4147 & _4176;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _4178 <= _4336;
        else
            if (_4177)
                _4178 <= _4140;
    end
    assign _4170 = _4150 == _3535;
    assign _4171 = _4147 & _4170;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _4172 <= _4336;
        else
            if (_4171)
                _4172 <= _4140;
    end
    assign _4164 = _4150 == _3529;
    assign _4165 = _4147 & _4164;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _4166 <= _4336;
        else
            if (_4165)
                _4166 <= _4140;
    end
    assign _4158 = _4150 == _2921;
    assign _4159 = _4147 & _4158;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _4160 <= _4336;
        else
            if (_4159)
                _4160 <= _4140;
    end
    assign _4946 = _4150 + _2921;
    assign _4947 = _4147 ? _4946 : _4150;
    assign _222 = _4947;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _4150 <= _2919;
        else
            _4150 <= _222;
    end
    assign _4152 = _4150 == _2919;
    assign _4153 = _4147 & _4152;
    assign _4955 = _4954 ? g_byte : _4952;
    assign _4953 = _4949 ? g_byte : _4952;
    assign _4956 = _2584 ? _4955 : _4953;
    assign _223 = _4956;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _4952 <= _1536;
        else
            _4952 <= _223;
    end
    assign _5062 = _2577 ? _4952 : g_byte;
    assign _4964 = _4963 ? f_eng_d : _4961;
    assign _4962 = _4958 ? f_eng_d : _4961;
    assign _4965 = _2657 ? _4964 : _4962;
    assign _4966 = _233 ? _4961 : _4965;
    assign _224 = _4966;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _4961 <= _1536;
        else
            _4961 <= _224;
    end
    assign _4126 = f_rx_sr[0:0];
    assign _4128 = { _4126,
                     _1523 };
    assign _4124 = f_rx_sr[7:7];
    assign _4125 = { _1523,
                     _4124 };
    assign _4129 = f_rx_msb ? _4128 : _4125;
    assign _4119 = f_rx_sr[1:0];
    assign _4121 = { _4119,
                     _1510 };
    assign _4117 = f_rx_sr[7:6];
    assign _4118 = { _1510,
                     _4117 };
    assign _4122 = f_rx_msb ? _4121 : _4118;
    assign _4112 = f_rx_sr[2:0];
    assign _4114 = { _4112,
                     _2919 };
    assign _4110 = f_rx_sr[7:5];
    assign _4111 = { _2919,
                     _4110 };
    assign _4115 = f_rx_msb ? _4114 : _4111;
    assign _4105 = f_rx_sr[3:0];
    assign _4107 = { _4105,
                     _2297 };
    assign _4103 = f_rx_sr[7:4];
    assign _4104 = { _2297,
                     _4103 };
    assign _4108 = f_rx_msb ? _4107 : _4104;
    assign _4098 = f_rx_sr[4:0];
    assign _4100 = { _4098,
                     _1372 };
    assign _4096 = f_rx_sr[7:3];
    assign _4097 = { _1372,
                     _4096 };
    assign _4101 = f_rx_msb ? _4100 : _4097;
    assign _4091 = f_rx_sr[5:0];
    assign _4093 = { _4091,
                     _3711 };
    assign _4089 = f_rx_sr[7:2];
    assign _4090 = { _3711,
                     _4089 };
    assign _4094 = f_rx_msb ? _4093 : _4090;
    assign _4084 = f_rx_sr[6:0];
    assign _4086 = { _4084,
                     _1364 };
    assign _4082 = f_rx_sr[7:1];
    assign _4083 = { _1364,
                     _4082 };
    assign _4087 = f_rx_msb ? _4086 : _4083;
    assign _4970 = f_a_rx_op == _1528;
    assign _4972 = _4970 ? _2756 : f_rx_msb;
    assign _4968 = f_a_rx_op == _1527;
    assign _4974 = _4968 ? _1364 : _4972;
    assign _4975 = f_act_en ? _4974 : f_rx_msb;
    assign _225 = _4975;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            f_rx_msb <= _1364;
        else
            f_rx_msb <= _225;
    end
    assign _4080 = f_rx_msb ? f_rx_sr : f_rx_sr;
    assign _4075 = f_rx_n[2:0];
    assign _4076 = _1372 - _4075;
    always @* begin
        case (_4076)
        0:
            _4130 = _4080;
        1:
            _4130 = _4087;
        2:
            _4130 = _4094;
        3:
            _4130 = _4101;
        4:
            _4130 = _4108;
        5:
            _4130 = _4115;
        6:
            _4130 = _4122;
        default:
            _4130 = _4129;
        endcase
    end
    assign _5019 = _5001[3:0];
    assign _5018 = f_rx_sr[3:0];
    assign _5020 = { _5018,
                     _5019 };
    assign _5016 = _5001[1:0];
    assign _5015 = f_rx_sr[5:0];
    assign _5017 = { _5015,
                     _5016 };
    assign _5013 = _5001[0:0];
    assign _5012 = f_rx_sr[6:0];
    assign _5014 = { _5012,
                     _5013 };
    always @* begin
        case (_4980)
        0:
            _5021 = _5014;
        1:
            _5021 = _5017;
        2:
            _5021 = _5020;
        default:
            _5021 = _5001;
        endcase
    end
    assign _5009 = f_rx_sr[7:4];
    assign _5008 = _5001[3:0];
    assign _5010 = { _5008,
                     _5009 };
    assign _5006 = f_rx_sr[7:2];
    assign _5005 = _5001[1:0];
    assign _5007 = { _5005,
                     _5006 };
    assign _5003 = f_rx_sr[7:1];
    always @* begin
        case (_4980)
        0:
            _5000 = _2570;
        1:
            _5000 = _3772;
        2:
            _5000 = _3773;
        default:
            _5000 = _1534;
        endcase
    end
    assign _4993 = _4991[7:4];
    assign _4994 = { _2297,
                     _4993 };
    assign _4989 = _4987[7:2];
    assign _4990 = { _3711,
                     _4989 };
    assign _4985 = _481[7:1];
    assign _4986 = { _1364,
                     _4985 };
    assign _4983 = f_w_rx_pin[0:0];
    assign _4987 = _4983 ? _4986 : _481;
    assign _4982 = f_w_rx_pin[1:1];
    assign _4991 = _4982 ? _4990 : _4987;
    assign _4981 = f_w_rx_pin[2:2];
    assign _4995 = _4981 ? _4994 : _4991;
    assign _5001 = _4995 & _5000;
    assign _5002 = _5001[0:0];
    assign _5004 = { _5002,
                     _5003 };
    always @* begin
        case (_4980)
        0:
            _5011 = _5004;
        1:
            _5011 = _5007;
        2:
            _5011 = _5010;
        default:
            _5011 = _5001;
        endcase
    end
    always @* begin
        case (f_a_rx_op)
        0:
            _5022 = f_rx_sr;
        1:
            _5022 = _5011;
        2:
            _5022 = _5021;
        default:
            _5022 = f_rx_sr;
        endcase
    end
    assign _5023 = f_act_en ? _5022 : f_rx_sr;
    assign _226 = _5023;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            f_rx_sr <= _1536;
        else
            f_rx_sr <= _226;
    end
    assign _4131 = f_partial ? _4130 : f_rx_sr;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            f_eng_d <= _1536;
        else
            f_eng_d <= _4131;
    end
    assign _4963 = f_eng_wait & f_eng_push;
    assign _5052 = _4963 ? f_eng_wait : _1364;
    assign _4957 = ~ f_eng_wait;
    assign _4958 = _4957 & f_eng_push;
    assign _5050 = _4958 ? _2756 : f_eng_wait;
    assign _5039 = _5037[3:0];
    assign _4979 = _228[4:3];
    assign _228 = host_rx_group;
    assign _4976 = _228[2:0];
    assign _4977 = f_w_rx_pin == _4976;
    assign _4980 = _4977 ? _4979 : _3711;
    always @* begin
        case (_4980)
        0:
            _5036 = _2921;
        1:
            _5036 = _3529;
        2:
            _5036 = _3541;
        default:
            _5036 = _3565;
        endcase
    end
    assign _5031 = { gnd,
                     f_rx_n };
    assign _5037 = _5031 + _5036;
    assign _5038 = _3565 < _5037;
    assign _5041 = _5038 ? _2257 : _5039;
    assign _5027 = f_a_rx_op == _2908;
    assign _5029 = _5027 ? _2297 : f_rx_n;
    assign _5025 = f_a_rx_op == _1528;
    assign _5042 = _5025 ? _5041 : _5029;
    assign _5024 = f_a_rx_op == _1527;
    assign _5043 = _5024 ? _5041 : _5042;
    assign _5044 = f_act_en ? _5043 : f_rx_n;
    assign _229 = _5044;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            f_rx_n <= _2297;
        else
            f_rx_n <= _229;
    end
    assign _2644 = f_rx_n == _2297;
    assign _2645 = ~ _2644;
    assign _2635 = _967[102:100];
    assign _2634 = _961[102:100];
    assign _2633 = _955[102:100];
    assign _2632 = _474[102:100];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_pin = _2632;
        1:
            f_w_rx_pin = _2633;
        2:
            f_w_rx_pin = _2634;
        default:
            f_w_rx_pin = _2635;
        endcase
    end
    assign _2637 = f_w_rx_pin[0:0];
    assign _2631 = ~ f_entry_now;
    assign f_partial = _2631 & _2637;
    assign _2639 = ~ f_partial;
    assign _2646 = _2639 | _2645;
    assign _2624 = _967[97:96];
    assign _2623 = _961[97:96];
    assign _2622 = _955[97:96];
    assign _2621 = _474[97:96];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_op = _2621;
        1:
            f_w_rx_op = _2622;
        2:
            f_w_rx_op = _2623;
        default:
            f_w_rx_op = _2624;
        endcase
    end
    assign f_a_rx_op = f_entry_now ? _3711 : f_w_rx_op;
    assign _2629 = f_a_rx_op == _2908;
    assign _2630 = f_act_en & _2629;
    assign _2647 = _2630 & _2646;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            f_eng_push <= _1364;
        else
            f_eng_push <= _2647;
    end
    assign _2656 = f_eng_wait | f_eng_push;
    assign _2653 = _2577 | _2580;
    assign _2654 = ~ _2653;
    assign _2652 = ~ _2545;
    assign _2655 = _2652 & _2654;
    assign _2657 = _2655 & _2656;
    assign _5053 = _2657 ? _5052 : _5050;
    assign _231 = host_rx_commit;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _5047 <= _1364;
        else
            _5047 <= f_viol_now;
    end
    assign _232 = _5047;
    assign _5048 = _232 & _231;
    assign _233 = _5048;
    assign _5055 = _233 ? _1364 : _5053;
    assign _234 = _5055;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            f_eng_wait <= _1364;
        else
            f_eng_wait <= _234;
    end
    assign _5061 = f_eng_wait ? _4961 : f_eng_d;
    assign _4954 = _2577 & _2580;
    assign _5059 = _4954 ? _2577 : _1364;
    assign _2578 = _339 & _351;
    assign _2579 = ~ _2578;
    assign _2580 = _1868 & _2579;
    assign _4948 = ~ _2577;
    assign _4949 = _4948 & _2580;
    assign _5057 = _4949 ? _2756 : _2577;
    assign _5060 = _2584 ? _5059 : _5057;
    assign _235 = _5060;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _2577 <= _1364;
        else
            _2577 <= _235;
    end
    assign _2583 = _2577 | _2580;
    assign _2582 = ~ _2545;
    assign _2584 = _2582 & _2583;
    assign _5063 = _2584 ? _5062 : _5061;
    assign _5064 = _2545 ? g_byte_0 : _5063;
    assign _236 = _5064;
    assign _237 = _236;
    assign _4139 = { gnd,
                     _237 };
    assign _239 = host_tx_data;
    assign _241 = host_tx_mark;
    assign _4138 = { _241,
                     _239 };
    assign _4140 = _410 ? _4139 : _4138;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _4154 <= _4336;
        else
            if (_4153)
                _4154 <= _4140;
    end
    assign _5611 = _4137 + _2921;
    assign _5608 = ~ f_tx_empty;
    assign _2747 = ~ _351;
    assign _2748 = _339 & _2747;
    assign _2749 = ~ _2748;
    assign _2745 = ~ _2744;
    assign _1832 = ~ _351;
    assign _5597 = ~ _349;
    assign _5598 = _351 & _5597;
    assign _5599 = _5598 | _1828;
    assign _5602 = _5599 ? _1527 : _1528;
    assign _5590 = ~ _1850;
    assign _5591 = _1842 & _5590;
    assign _5592 = _873 | _5591;
    assign _5593 = _5592 | _5582;
    assign _5595 = _5593 ? _1528 : _5589;
    assign _5576 = g_run + _2472;
    assign _5573 = g_run + _2472;
    assign _5569 = vdd == g_last;
    assign _5567 = g_run == _1372;
    assign _5568 = ~ _5567;
    assign _5570 = _5568 & _5569;
    assign _5574 = _5570 ? _5573 : _2472;
    assign _5565 = _316 == _1528;
    assign _5577 = _5565 ? _5576 : _5574;
    assign _5578 = _5577 == _255;
    assign _5559 = g_run + _2472;
    assign _5555 = gnd == g_last;
    assign _5553 = g_run == _1372;
    assign _5554 = ~ _5553;
    assign _5556 = _5554 & _5555;
    assign _5560 = _5556 ? _5559 : _2472;
    assign _5551 = _316 == _1528;
    assign _5562 = _5551 ? _1372 : _5560;
    assign _5563 = _5562 == _255;
    assign _5579 = _2523 ? _5578 : _5563;
    assign _5580 = _1784 & _5579;
    assign _5581 = ~ _5580;
    assign _5547 = g_left == _4604;
    assign _5545 = g_left == _1510;
    assign _5548 = _4581 ? _5547 : _5545;
    assign _5540 = g_cnt + _6038;
    assign _5541 = _5540 == _1803;
    assign _5538 = g_cnt == _1803;
    assign _5542 = _1805 ? _5541 : _5538;
    assign _5536 = ~ _2532;
    assign _5537 = _1781 & _5536;
    assign _5543 = _5537 & _5542;
    assign _5549 = _5543 & _5548;
    assign _5582 = _5549 & _5581;
    assign _5584 = _5582 ? _2908 : _5535;
    assign _5586 = _2532 ? _3711 : _5584;
    assign _5532 = _1850 ? _5530 : _2908;
    assign _5526 = _1625 & _1623;
    assign _5528 = _5526 ? _1528 : g_mode;
    assign _5530 = _1830 ? _1528 : _5528;
    assign _5533 = _1842 ? _5532 : _5530;
    assign _5095 = _1850 ? _5094 : _5067;
    assign _5096 = _1842 ? _5095 : _5067;
    assign _242 = _5096;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _5067 <= _1364;
        else
            _5067 <= _242;
    end
    assign _5108 = ~ _5094;
    assign _5106 = ~ f_lane1_out;
    assign _5107 = _5094 ? f_lane1_out : _5106;
    always @* begin
        case (_345)
        0:
            _5109 = _5094;
        1:
            _5109 = _5107;
        2:
            _5109 = _5108;
        default:
            _5109 = _5094;
        endcase
    end
    assign _5110 = _1850 ? _5109 : _2756;
    assign _5111 = _1842 ? _5110 : f_lane1_out;
    assign _1838 = g_ph == _1486;
    assign _1835 = ~ _1736;
    assign _1834 = ~ _1730;
    assign _1836 = _1834 & _1835;
    assign _1839 = _1836 & _1838;
    assign _1840 = _1630 ? vdd : _1839;
    assign _1841 = _349 ? _1779 : _1840;
    assign _5103 = ~ _1841;
    assign _5100 = _345 == _1528;
    assign _5097 = ~ _351;
    assign _5098 = _1603 & _5097;
    assign _5101 = _5098 & _5100;
    assign _5102 = _5101 & _1780;
    assign _5104 = _5102 & _5103;
    assign _5112 = _5104 ? _5067 : _5111;
    assign _5114 = _2498 ? _2756 : _5112;
    assign _5116 = _1825 ? _2756 : _5114;
    assign _5118 = _2483 ? _2756 : _5116;
    assign _5120 = _2481 ? _2756 : _5118;
    assign _243 = _5120;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _243;
    end
    assign _2496 = _1616 == f_lane1_out;
    assign _2497 = ~ _2496;
    assign _2490 = _345 == _1528;
    assign _2491 = ~ _2490;
    assign _2487 = ~ _349;
    assign _245 = host_lane1_readback;
    assign _2484 = ~ _351;
    assign _2485 = _1603 & _2484;
    assign _2486 = _2485 & _245;
    assign _2488 = _2486 & _2487;
    assign _2492 = _2488 & _2491;
    assign _2493 = _2492 & _1780;
    assign _2498 = _2493 & _2497;
    assign _5535 = _2498 ? _3711 : _5533;
    assign _1777 = ~ _1771;
    assign _1778 = _1774 & _1777;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _1774 <= _1364;
        else
            _1774 <= _1771;
    end
    assign _1775 = ~ _1774;
    assign _1767 = _478[7:7];
    assign _1766 = _478[6:6];
    assign _1765 = _478[5:5];
    assign _1764 = _478[4:4];
    assign _1763 = _478[3:3];
    assign _1762 = _478[2:2];
    assign _1761 = _478[1:1];
    assign _1760 = _478[0:0];
    assign _247 = host_lane1_clk_pin;
    always @* begin
        case (_247)
        0:
            _1768 = _1760;
        1:
            _1768 = _1761;
        2:
            _1768 = _1762;
        3:
            _1768 = _1763;
        4:
            _1768 = _1764;
        5:
            _1768 = _1765;
        6:
            _1768 = _1766;
        default:
            _1768 = _1767;
        endcase
    end
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _1771 <= _1364;
        else
            _1771 <= _1768;
    end
    assign _1776 = _1771 & _1775;
    assign _249 = host_lane1_clk_edge;
    assign _1779 = _249 ? _1778 : _1776;
    assign _1758 = _1752 == _1486;
    assign _1755 = _1673 == _1752;
    assign _1746 = _343[15:2];
    assign _1747 = { _3711,
                     _1746 };
    assign _1743 = _343[15:1];
    assign _1744 = { _1364,
                     _1743 };
    assign _1748 = _1744 + _1747;
    assign _1740 = _343[15:1];
    assign _1741 = { _1364,
                     _1740 };
    assign _1738 = _351 & _1627;
    assign _1749 = _1738 ? _1748 : _1741;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _1752 <= _1486;
        else
            _1752 <= _1749;
    end
    assign _1753 = g_ph == _1752;
    assign _1737 = ~ _1736;
    assign _1754 = _1737 & _1753;
    assign _1729 = ~ g_hoff;
    assign _1706 = _1703[17:0];
    assign _1700 = _1637 + _1639;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _1703 <= _2014;
        else
            _1703 <= _1700;
    end
    assign _1704 = _1703[18:18];
    assign _1705 = ~ _1704;
    assign _1707 = { _1705,
                     _1706 };
    assign _1698 = _1690[17:0];
    assign _1696 = _1690[18:18];
    assign _1697 = ~ _1696;
    assign _1699 = { _1697,
                     _1698 };
    assign _1708 = _1699 < _1707;
    assign _1693 = _1690[17:0];
    assign _1688 = ~ _1668;
    assign _1687 = ~ _1686;
    assign _1689 = _1687 & _1688;
    assign _1683 = { gnd,
                     g_ph };
    assign _1676 = g_ph == _1486;
    assign _1677 = { _1676,
                     _1676 };
    assign _1678 = { _1677,
                     _1677 };
    assign _1679 = { _1678,
                     _1678 };
    assign _1680 = { _1679,
                     _1679 };
    assign _1681 = { _1680,
                     _1676 };
    assign _1674 = { gnd,
                     _1673 };
    assign _1682 = _1674 | _1681;
    assign _1667 = ~ _1666;
    assign _5522 = ~ g_hoff;
    assign _5519 = _1625 & _1623;
    assign _5520 = _5519 & _1627;
    assign _5521 = _5520 ? _1666 : g_hoff;
    assign _1732 = _1716 < g_ph;
    assign _1733 = ~ _1732;
    assign _1673 = g_ph - _6038;
    assign _5505 = g_ph + _6038;
    assign _5506 = _1736 ? _5505 : g_ph;
    assign _5507 = _1730 ? _1673 : _5506;
    assign _5509 = _1630 ? _1486 : _5507;
    assign _5511 = _5509 + _6038;
    assign _5152 = _5148 == _1441;
    assign _5144 = { gnd,
                     _343 };
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _5147 <= _1441;
        else
            _5147 <= _5144;
    end
    assign _5138 = { gnd,
                     _343 };
    assign _5140 = _5138 - _4866;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _5143 <= _1441;
        else
            _5143 <= _5140;
    end
    assign _251 = host_lane1_div_frac;
    assign _5156 = { gnd,
                     _251 };
    assign _5158 = _5157[7:0];
    assign _5159 = _5154 ? _5158 : _5129;
    assign _5160 = _5126 ? _5159 : _5129;
    assign _5162 = _2483 ? _1536 : _5160;
    assign _252 = _5162;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _5129 <= _1536;
        else
            _5129 <= _252;
    end
    assign _5155 = { gnd,
                     _5129 };
    assign _5157 = _5155 + _5156;
    assign _5163 = _5157[8:8];
    assign _5164 = _5154 ? _5163 : g_extra_0;
    assign _5165 = _5126 ? _5164 : g_extra_0;
    assign _5167 = _2483 ? _1364 : _5165;
    assign _253 = _5167;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            g_extra_0 <= _1364;
        else
            g_extra_0 <= _253;
    end
    assign _5148 = g_extra_0 ? _5147 : _5143;
    assign _5134 = { gnd,
                     g_ph };
    assign _5149 = _5134 == _5148;
    assign _1735 = _1710 & _1734;
    assign _1736 = _1735 & g_hoff;
    assign _5132 = ~ _1736;
    assign _5131 = ~ _1730;
    assign _5133 = _5131 & _5132;
    assign _5150 = _5133 & _5149;
    assign _5153 = _1630 ? _5152 : _5150;
    assign _5130 = ~ _349;
    assign _5154 = _5130 & _5153;
    assign _5513 = _5154 ? _1486 : _5511;
    assign _5125 = ~ _349;
    assign _5502 = ~ _1908;
    assign _2355 = f_pkt_tx_req1 | _2354;
    assign _2331 = f_pkt_tx_req0 | _2328;
    assign _2332 = ~ _2331;
    assign _5482 = f_pkt_gh & _5220;
    assign _5429 = f_pkt_wr1 ? _1364 : f_pkt_wv1;
    assign _1892 = _1890 == _1527;
    assign f_pkt_wr1 = f_rmw_go & _1892;
    assign _1874 = ~ f_pkt_wv1;
    assign _1894 = _1874 | f_pkt_wr1;
    assign _1869 = _339 & _351;
    assign _1863 = ~ g_rx_push;
    assign _1857 = g_bitpos + _2472;
    assign _1852 = ~ _1789;
    assign g_tx_bit_0 = _1842 & _1850;
    assign _1853 = g_tx_bit_0 & _1852;
    assign _1854 = _1853 & g_data_left;
    assign _1855 = _1814 | _1854;
    assign _1858 = _1855 ? _1857 : g_bitpos;
    assign _1860 = _1858 == _1372;
    assign _1861 = ~ _1860;
    assign _1826 = _1825 & _351;
    assign _1862 = _1826 & _1861;
    assign _1864 = _1862 & _1863;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _1867 <= _1364;
        else
            _1867 <= _1864;
    end
    assign _1819 = g_bitpos == _2799;
    assign _1810 = g_cnt[5:0];
    assign _1811 = _1810 < _263;
    assign _1812 = ~ _1811;
    assign _1806 = g_cnt[15:6];
    assign _1808 = _1806 == _1376;
    assign _1809 = ~ _1808;
    assign _1813 = _1809 | _1812;
    assign _255 = host_lane1_stuff_len;
    assign _5421 = g_run + _2472;
    assign _5422 = _2523 ? _5421 : _1372;
    assign _5417 = g_run + _2472;
    assign _5413 = _2523 == g_last;
    assign _5411 = g_run == _1372;
    assign _5412 = ~ _5411;
    assign _5414 = _5412 & _5413;
    assign _5418 = _5414 ? _5417 : _2472;
    assign _5409 = _316 == _1528;
    assign _5423 = _5409 ? _5422 : _5418;
    assign _5424 = _2532 ? _5407 : _5423;
    assign _5403 = g_run + _2472;
    assign _5404 = _5094 ? _5403 : _1372;
    assign _5399 = g_run + _2472;
    assign _5395 = _5094 == g_last;
    assign _5393 = g_run == _1372;
    assign _5394 = ~ _5393;
    assign _5396 = _5394 & _5395;
    assign _5400 = _5396 ? _5399 : _2472;
    assign _5391 = _316 == _1528;
    assign _5405 = _5391 ? _5404 : _5400;
    assign _5183 = _5182 ? _5180 : g_lim_0;
    assign _5184 = g_len_cap_0 ? _5183 : g_lim_0;
    assign _256 = _5184;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            g_lim_0 <= _1536;
        else
            g_lim_0 <= _256;
    end
    assign _1802 = { _1536,
                     g_lim_0 };
    assign _258 = host_lane1_frame_bits;
    assign _4559 = g_sr_0[14:0];
    assign _4560 = { _4559,
                     _2523 };
    assign _5185 = _1790 ? _4560 : g_sr_0;
    assign _5186 = _2532 ? g_sr_0 : _5185;
    assign _5187 = _1781 ? _5186 : g_sr_0;
    assign _5189 = _2483 ? _1486 : _5187;
    assign _259 = _5189;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            g_sr_0 <= _1486;
        else
            g_sr_0 <= _259;
    end
    assign _5175 = g_sr_0[3:0];
    assign _261 = host_lane1_len_max;
    assign _5176 = _261 < _5175;
    assign _5177 = _5176 ? _261 : _5175;
    assign _5179 = { _1364,
                     _5177,
                     _1372 };
    assign _263 = host_lane1_skip;
    assign _5173 = { _3711,
                     _263 };
    assign _5180 = _5173 + _5179;
    assign _5181 = { _1536,
                     _5180 };
    assign _5182 = _5181 < _258;
    assign _5210 = _5182 ? _2756 : g_len_known_0;
    assign _5196 = g_cnt[5:0];
    assign _5197 = _5196 == _300;
    assign _5192 = g_cnt[15:6];
    assign _5194 = _5192 == _1376;
    assign _5190 = ~ _302;
    assign _265 = host_lane1_len_en;
    assign _5191 = _265 & _5190;
    assign _5195 = _5191 & _5194;
    assign _5198 = _5195 & _5197;
    assign _5200 = _5198 ? _2756 : g_len_cap_0;
    assign _5201 = _1805 ? _5200 : g_len_cap_0;
    assign _5202 = _1790 ? _5201 : g_len_cap_0;
    assign _5203 = _2532 ? g_len_cap_0 : _5202;
    assign _5204 = _1781 ? _5203 : g_len_cap_0;
    assign _5206 = g_len_cap_0 ? _1364 : _5204;
    assign _5208 = _2483 ? _1364 : _5206;
    assign _266 = _5208;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            g_len_cap_0 <= _1364;
        else
            g_len_cap_0 <= _266;
    end
    assign _5211 = g_len_cap_0 ? _5210 : g_len_known_0;
    assign _5213 = _2483 ? _1364 : _5211;
    assign _267 = _5213;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            g_len_known_0 <= _1364;
        else
            g_len_known_0 <= _267;
    end
    assign _1803 = g_len_known_0 ? _1802 : _258;
    assign _5383 = g_cnt + _6038;
    assign _5384 = _1805 ? _5383 : _5381;
    assign _5385 = _1790 ? _5384 : _5381;
    assign _5358 = _2532 ? _5357 : _2523;
    assign _5091 = _5083[7:7];
    assign _5090 = _5083[6:6];
    assign _5089 = _5083[5:5];
    assign _5088 = _5083[4:4];
    assign _5087 = _5083[3:3];
    assign _5086 = _5083[2:2];
    assign _5085 = _5083[1:1];
    assign _5081 = _5073[7:7];
    assign _5080 = _5073[6:6];
    assign _5079 = _5073[5:5];
    assign _5078 = _5073[4:4];
    assign _5077 = _5073[3:3];
    assign _5076 = _5073[2:2];
    assign _5075 = _5073[1:1];
    assign _2415 = _425[127:120];
    assign _2414 = _425[119:112];
    assign _2413 = _425[111:104];
    assign _2412 = _425[103:96];
    assign _2411 = _425[95:88];
    assign _2410 = _425[87:80];
    assign _2409 = _425[79:72];
    assign _2408 = _425[71:64];
    assign _2407 = _425[63:56];
    assign _2406 = _425[55:48];
    assign _2405 = _425[47:40];
    assign _2404 = _425[39:32];
    assign _2403 = _425[31:24];
    assign _2402 = _425[23:16];
    assign _2401 = _425[15:8];
    assign _2400 = _425[7:0];
    always @* begin
        case (_1890)
        0:
            _2219 = f_pkt_wa0;
        1:
            _2219 = f_pkt_wa1;
        2:
            _2219 = _2218;
        default:
            _2219 = _2218;
        endcase
    end
    assign _2373 = f_pkt_addr0[11:0];
    assign _5214 = f_pkt_addr0[11:0];
    assign _5215 = f_pkt_acc0 ? _5214 : f_pkt_wa0;
    assign _268 = _5215;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            f_pkt_wa0 <= _1543;
        else
            f_pkt_wa0 <= _268;
    end
    assign _2374 = f_pkt_tx_req0 ? _2373 : f_pkt_wa0;
    assign _2370 = f_pkt_addr1[11:0];
    assign _5216 = f_pkt_addr1[11:0];
    assign _5217 = f_pkt_acc1 ? _5216 : f_pkt_wa1;
    assign _269 = _5217;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            f_pkt_wa1 <= _1543;
        else
            f_pkt_wa1 <= _269;
    end
    assign _2371 = f_pkt_tx_req1 ? _2370 : f_pkt_wa1;
    assign _1593 = ~ f_sweeping;
    assign _271 = host_pkt_addr;
    assign _1581 = { gnd,
                     _271 };
    assign _1587 = _1581 < _1586;
    assign _1588 = _274 & _1587;
    assign _5221 = ~ _5220;
    assign _5222 = f_pkt_gh & _5221;
    assign _272 = _5222;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _2393 <= _1364;
        else
            _2393 <= _272;
    end
    assign _5249 = _1890 == _1528;
    assign _5250 = f_rmw_go & _5249;
    assign _274 = host_pkt_we;
    assign _5223 = _1594 ? _274 : _5220;
    assign _275 = _5223;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _5220 <= _1364;
        else
            _5220 <= _275;
    end
    assign _5246 = ~ _5220;
    assign _1906 = f_pkt_addr1 < _1586;
    assign _1907 = ~ _1906;
    assign _1901 = { gnd,
                     _1898 };
    assign _277 = host_pkt1_start;
    assign _1900 = { gnd,
                     _277 };
    assign f_pkt_addr1 = _1900 + _1901;
    assign _1903 = f_pkt_addr1[12:12];
    assign _1904 = ~ _1903;
    assign _279 = host_pkt1_len;
    assign _5230 = 12'b000000000001;
    assign _5231 = _1898 + _5230;
    assign _5228 = _1898 + _5230;
    assign _5226 = f_pkt_g1 & f_pkt_tx_req1;
    assign _5229 = _5226 ? _5228 : _1898;
    assign _5232 = f_pkt_acc1 ? _5231 : _5229;
    assign _5234 = _5225 ? _1543 : _5232;
    assign _280 = _5234;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _1898 <= _1543;
        else
            _1898 <= _280;
    end
    assign _1899 = _1898 < _279;
    assign _1905 = _1899 & _1904;
    assign _1908 = _1905 & _1907;
    assign _2350 = ~ _2349;
    assign _2345 = ~ _2344;
    assign _2340 = _1625 | _1603;
    assign _5242 = _5225 ? _2756 : _2338;
    assign _5244 = _5240 ? _1364 : _5242;
    assign _281 = _5244;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _2338 <= _1364;
        else
            _2338 <= _281;
    end
    assign _2334 = ~ _351;
    assign _2335 = _339 & _2334;
    assign _2339 = _2335 & _2338;
    assign _2341 = _2339 & _2340;
    assign _2346 = _2341 & _2345;
    assign _2351 = _2346 & _2350;
    assign f_pkt_tx_req1 = _2351 & _1908;
    assign _2361 = f_pkt_tx_req1 | _2354;
    assign _2362 = ~ _2361;
    assign _2358 = f_pkt_tx_req0 | _2328;
    assign _2359 = ~ _2358;
    assign _2360 = _2307 & _2359;
    assign _2363 = _2360 & _2362;
    assign f_pkt_gh = _2363 & _2366;
    assign _5247 = f_pkt_gh & _5246;
    assign _5251 = _5247 | _5250;
    assign _5253 = _5251 ? _1364 : _2366;
    assign _5255 = _1594 ? _2756 : _5253;
    assign _5257 = f_spec_we ? _1364 : _5255;
    assign _282 = _5257;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _2366 <= _1364;
        else
            _2366 <= _282;
    end
    assign _5258 = _2366 | _2393;
    assign _283 = _5258;
    assign _1589 = _283 | _1588;
    assign _1590 = _285 & _1589;
    assign _1591 = ~ _1590;
    assign _285 = host_pkt_req;
    assign _1592 = _285 & _1591;
    assign _1594 = _1592 & _1593;
    assign _5259 = _1594 ? _271 : _2218;
    assign _286 = _5259;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _2218 <= _1543;
        else
            _2218 <= _286;
    end
    assign _2372 = f_pkt_g1 ? _2371 : _2218;
    assign _2375 = f_pkt_g0 ? _2374 : _2372;
    assign _2376 = f_rmw_go ? _2219 : _2375;
    assign _5260 = _2376[3:0];
    assign _287 = _5260;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _2399 <= _2297;
        else
            _2399 <= _287;
    end
    always @* begin
        case (_2399)
        0:
            _2416 = _2400;
        1:
            _2416 = _2401;
        2:
            _2416 = _2402;
        3:
            _2416 = _2403;
        4:
            _2416 = _2404;
        5:
            _2416 = _2405;
        6:
            _2416 = _2406;
        7:
            _2416 = _2407;
        8:
            _2416 = _2408;
        9:
            _2416 = _2409;
        10:
            _2416 = _2410;
        11:
            _2416 = _2411;
        12:
            _2416 = _2412;
        13:
            _2416 = _2413;
        14:
            _2416 = _2414;
        default:
            _2416 = _2415;
        endcase
    end
    assign _5264 = _2349 ? _2416 : _5263;
    assign _288 = _5264;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _5263 <= _1536;
        else
            _5263 <= _288;
    end
    assign _289 = _5263;
    assign _5068 = ~ _351;
    assign _5069 = _339 & _5068;
    assign _5070 = _5069 ? _289 : _4342;
    assign _290 = _2344;
    assign _2743 = ~ _290;
    assign _2741 = ~ _351;
    assign _2742 = _339 & _2741;
    assign _2744 = _2742 ? _2743 : f_tx_empty;
    assign _5072 = _2744 ? _1534 : _5070;
    assign _5271 = g_byte[7:1];
    assign _5272 = { _2523,
                     _5271 };
    assign _5269 = g_byte[6:0];
    assign _5270 = { _5269,
                     _2523 };
    assign _5273 = _293 ? _5272 : _5270;
    assign _5274 = _1814 ? _5273 : _5268;
    assign _5275 = _1805 ? _5274 : _5268;
    assign _5276 = _1790 ? _5275 : _5268;
    assign _5277 = _2532 ? _5268 : _5276;
    assign _5265 = g_data_left ? _5073 : g_byte;
    assign _5266 = _1789 ? g_byte : _5265;
    assign _5267 = _1850 ? _5266 : g_byte;
    assign _5268 = _1842 ? _5267 : g_byte;
    assign _5278 = _1781 ? _5277 : _5268;
    assign _291 = _5278;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            g_byte <= _1536;
        else
            g_byte <= _291;
    end
    assign _2738 = g_bitpos == _1372;
    assign _2735 = ~ _1789;
    assign _2736 = _2735 & g_data_left;
    assign _2739 = _2736 & _2738;
    assign _5073 = _2739 ? _5072 : g_byte;
    assign _5074 = _5073[0:0];
    assign _5082 = { _5074,
                     _5075,
                     _5076,
                     _5077,
                     _5078,
                     _5079,
                     _5080,
                     _5081 };
    assign _293 = host_lane1_lsb_first;
    assign _5083 = _293 ? _5073 : _5082;
    assign _5084 = _5083[0:0];
    assign _5286 = g_bitpos + _2472;
    assign _5287 = _1814 ? _5286 : _5284;
    assign _5288 = _1805 ? _5287 : _5284;
    assign _5289 = _1790 ? _5288 : _5284;
    assign _5290 = _2532 ? _5284 : _5289;
    assign _5280 = g_bitpos + _2472;
    assign _5281 = g_data_left ? _5280 : g_bitpos;
    assign _5282 = _1789 ? g_bitpos : _5281;
    assign _5283 = _1850 ? _5282 : g_bitpos;
    assign _5284 = _1842 ? _5283 : g_bitpos;
    assign _5291 = _1781 ? _5290 : _5284;
    assign _5293 = _2483 ? _1372 : _5291;
    assign _294 = _5293;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            g_bitpos <= _1372;
        else
            g_bitpos <= _294;
    end
    always @* begin
        case (g_bitpos)
        0:
            _5092 = _5084;
        1:
            _5092 = _5085;
        2:
            _5092 = _5086;
        3:
            _5092 = _5087;
        4:
            _5092 = _5088;
        5:
            _5092 = _5089;
        6:
            _5092 = _5090;
        default:
            _5092 = _5091;
        endcase
    end
    assign _296 = host_lane1_crc_inv;
    assign _298 = host_lane1_init;
    assign _5346 = g_crc[30:0];
    assign _5348 = { _5346,
                     _1364 };
    assign _5339 = g_crc[31:31];
    assign _5340 = _2523 ^ _5339;
    assign _5342 = _5340 ? _307 : _2939;
    assign _5336 = g_crc[30:0];
    assign _5338 = { _5336,
                     _1364 };
    assign _5343 = _5338 ^ _5342;
    assign _300 = host_lane1_len_pos;
    assign _5332 = g_cnt[5:0];
    assign _5333 = _5332 < _300;
    assign _5334 = ~ _5333;
    assign _5327 = g_cnt[15:6];
    assign _5329 = _5327 == _1376;
    assign _5330 = ~ _5329;
    assign _302 = host_lane1_crc_resid;
    assign _5326 = ~ _302;
    assign _5331 = _5326 | _5330;
    assign _5335 = _5331 | _5334;
    assign _5344 = _5335 ? _5343 : _5325;
    assign _5345 = _1805 ? _5344 : _5325;
    assign _304 = host_lane1_crc_width;
    assign _5303 = g_left - _4604;
    assign _5304 = _4581 ? _5303 : _5301;
    assign _5305 = _1790 ? _5304 : _5301;
    assign _5306 = _2532 ? _5301 : _5305;
    assign _5297 = g_left - _4604;
    assign _5298 = g_data_left ? g_left : _5297;
    assign _5299 = _1789 ? g_left : _5298;
    assign _5300 = _1850 ? _5299 : g_left;
    assign _5301 = _1842 ? _5300 : g_left;
    assign _5307 = _1781 ? _5306 : _5301;
    assign _5308 = _5295 ? _304 : _5307;
    assign _5310 = _2483 ? _1510 : _5308;
    assign _305 = _5310;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            g_left <= _1510;
        else
            g_left <= _305;
    end
    assign _1848 = g_left == _1510;
    assign _1849 = ~ _1848;
    assign _4579 = ~ g_data_left;
    assign _4578 = _1781 & _1790;
    assign _4580 = _4578 & _4579;
    assign _4581 = _4580 & _1849;
    assign _5349 = _4581 ? _5348 : _5345;
    assign _5350 = _1790 ? _5349 : _5325;
    assign _5351 = _2532 ? _5325 : _5350;
    assign _307 = host_lane1_poly;
    assign _5317 = g_crc[31:31];
    assign _5318 = _5094 ^ _5317;
    assign _5320 = _5318 ? _307 : _2939;
    assign _5314 = g_crc[30:0];
    assign _5316 = { _5314,
                     _1364 };
    assign _5321 = _5316 ^ _5320;
    assign _5311 = g_crc[30:0];
    assign _5313 = { _5311,
                     _1364 };
    assign _5322 = g_data_left ? _5321 : _5313;
    assign _5323 = _1789 ? g_crc : _5322;
    assign _5324 = _1850 ? _5323 : g_crc;
    assign _5325 = _1842 ? _5324 : g_crc;
    assign _5352 = _1781 ? _5351 : _5325;
    assign _5353 = _2483 ? _298 : _5352;
    assign _5355 = _2481 ? _2939 : _5353;
    assign _308 = _5355;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            g_crc <= _2939;
        else
            g_crc <= _308;
    end
    assign _4585 = g_crc[31:31];
    assign _4586 = _4585 ^ _296;
    assign _5093 = g_data_left ? _5092 : _4586;
    assign _5094 = _1789 ? _2529 : _5093;
    assign _5356 = _1850 ? _5094 : g_last;
    assign _5357 = _1842 ? _5356 : g_last;
    assign _5359 = _1781 ? _5358 : _5357;
    assign _5361 = _2483 ? _2756 : _5359;
    assign _309 = _5361;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            g_last <= vdd;
        else
            g_last <= _309;
    end
    assign _2528 = ~ g_last;
    assign _2525 = _316 == _1527;
    assign _2529 = _2525 ? _2528 : gnd;
    assign _5363 = _345 == _1527;
    assign _5364 = _5363 ? _1616 : g_prev;
    assign _5365 = _1781 ? _5364 : g_prev;
    assign _5367 = _2483 ? _2756 : _5365;
    assign _310 = _5367;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            g_prev <= vdd;
        else
            g_prev <= _310;
    end
    assign _2522 = _1616 == g_prev;
    assign _5368 = _1710 ? _1616 : _2518;
    assign _5369 = _1781 ? _2518 : _5368;
    assign _311 = _5369;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _2518 <= _1364;
        else
            _2518 <= _311;
    end
    assign _2514 = ~ _1710;
    assign _5371 = _1710 ? _2756 : _2512;
    assign _5373 = _1781 ? _1364 : _5371;
    assign _5375 = _2483 ? _1364 : _5373;
    assign _312 = _5375;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _2512 <= _1364;
        else
            _2512 <= _312;
    end
    assign _2508 = ~ _349;
    assign _2509 = _1627 & _2508;
    assign _2513 = _2509 & _2512;
    assign _2515 = _2513 & _2514;
    assign _2519 = _2515 ? _2518 : _1616;
    assign _2507 = _345 == _1527;
    assign _2523 = _2507 ? _2522 : _2519;
    assign _2530 = _2523 == _2529;
    assign _2531 = ~ _2530;
    assign _2532 = _1789 & _2531;
    assign _5386 = _2532 ? _5381 : _5385;
    assign _5377 = g_cnt + _6038;
    assign _5378 = g_data_left ? _5377 : g_cnt;
    assign _5379 = _1789 ? g_cnt : _5378;
    assign _5380 = _1850 ? _5379 : g_cnt;
    assign _5381 = _1842 ? _5380 : g_cnt;
    assign _5387 = _1781 ? _5386 : _5381;
    assign _5389 = _2483 ? _1486 : _5387;
    assign _313 = _5389;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            g_cnt <= _1486;
        else
            g_cnt <= _313;
    end
    assign g_data_left = g_cnt < _1803;
    assign _1843 = _1789 | g_data_left;
    assign _1850 = _1843 | _1849;
    assign _5406 = _1850 ? _5405 : g_run;
    assign _5407 = _1842 ? _5406 : g_run;
    assign _5425 = _1781 ? _5424 : _5407;
    assign _5427 = _2483 ? _1372 : _5425;
    assign _314 = _5427;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            g_run <= _1372;
        else
            g_run <= _314;
    end
    assign _1788 = g_run == _255;
    assign _316 = host_lane1_stuff;
    assign _1783 = _316 == _3711;
    assign _1784 = ~ _1783;
    assign _1789 = _1784 & _1788;
    assign _1790 = ~ _1789;
    assign _1791 = _1781 & _1790;
    assign _1805 = _1791 & g_data_left;
    assign _1814 = _1805 & _1813;
    assign g_rx_push = _1814 & _1819;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            g_push_r <= _1364;
        else
            g_push_r <= g_rx_push;
    end
    assign _1868 = g_push_r | _1867;
    assign f_pkt_push1 = _1868 & _1869;
    assign _1895 = f_pkt_push1 & _1894;
    assign f_pkt_acc1 = _1895 & _1908;
    assign _5431 = f_pkt_acc1 ? _2756 : _5429;
    assign _5433 = f_spec_we ? _1364 : _5431;
    assign _317 = _5433;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            f_pkt_wv1 <= _1364;
        else
            f_pkt_wv1 <= _317;
    end
    assign _2353 = _339 & _351;
    assign _2354 = _2353 & f_pkt_wv1;
    assign _5480 = f_pkt_g1 & _2354;
    assign _2327 = _389 & _405;
    assign _2328 = _2327 & f_pkt_wv0;
    assign _1582 = 7'b1000000;
    assign _5437 = _1582 < _319;
    assign _319 = host_spec_locs;
    assign _5435 = _319 == _1523;
    assign _5438 = _5435 | _5437;
    assign _5440 = _5438 ? _1582 : _319;
    assign _5441 = f_spec_we ? _5440 : _1584;
    assign _320 = _5441;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _1584 <= _1582;
        else
            _1584 <= _320;
    end
    assign _1586 = { _1584,
                     _1510 };
    assign _2202 = f_pkt_addr0 < _1586;
    assign _2203 = ~ _2202;
    assign _2197 = { gnd,
                     _2194 };
    assign _322 = host_pkt0_start;
    assign _2196 = { gnd,
                     _322 };
    assign f_pkt_addr0 = _2196 + _2197;
    assign _2199 = f_pkt_addr0[12:12];
    assign _2200 = ~ _2199;
    assign _324 = host_pkt0_len;
    assign _5460 = _2194 + _5230;
    assign _5457 = _2194 + _5230;
    assign _5455 = f_pkt_g0 & f_pkt_tx_req0;
    assign _5458 = _5455 ? _5457 : _2194;
    assign _5444 = f_pkt_g1 ? _1527 : _1528;
    assign _5446 = f_pkt_g0 ? _3711 : _5444;
    assign _325 = _5446;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _1890 <= _3711;
        else
            _1890 <= _325;
    end
    assign _2188 = _1890 == _3711;
    assign _1886 = ~ _1885;
    assign f_rmw_go = _1877 & _1886;
    assign f_pkt_wr0 = f_rmw_go & _2188;
    assign _5448 = f_pkt_wr0 ? _1364 : f_pkt_wv0;
    assign _5450 = f_pkt_acc0 ? _2756 : _5448;
    assign _5452 = f_spec_we ? _1364 : _5450;
    assign _326 = _5452;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            f_pkt_wv0 <= _1364;
        else
            f_pkt_wv0 <= _326;
    end
    assign _2186 = ~ f_pkt_wv0;
    assign _2190 = _2186 | f_pkt_wr0;
    assign _2181 = _389 & _405;
    assign f_pkt_push0 = _2180 & _2181;
    assign _2191 = f_pkt_push0 & _2190;
    assign f_pkt_acc0 = _2191 & _2204;
    assign _5461 = f_pkt_acc0 ? _5460 : _5458;
    assign _5463 = _5454 ? _1543 : _5461;
    assign _327 = _5463;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _2194 <= _1543;
        else
            _2194 <= _327;
    end
    assign _2195 = _2194 < _324;
    assign _2201 = _2195 & _2200;
    assign _2204 = _2201 & _2203;
    assign _5470 = f_pkt_g0 & f_pkt_tx_req0;
    assign _5472 = _5454 ? _1364 : _5470;
    assign _5474 = _5469 ? _1364 : _5472;
    assign _328 = _5474;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _2323 <= _1364;
        else
            _2323 <= _328;
    end
    assign _2324 = ~ _2323;
    assign _2319 = ~ _2318;
    assign _2314 = _1940 | _1918;
    assign _5476 = _5454 ? _2756 : _2312;
    assign _5478 = _5469 ? _1364 : _5476;
    assign _329 = _5478;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _2312 <= _1364;
        else
            _2312 <= _329;
    end
    assign _2308 = ~ _405;
    assign _2309 = _389 & _2308;
    assign _2313 = _2309 & _2312;
    assign _2315 = _2313 & _2314;
    assign _2320 = _2315 & _2319;
    assign _2325 = _2320 & _2324;
    assign f_pkt_tx_req0 = _2325 & _2204;
    assign _2329 = f_pkt_tx_req0 | _2328;
    assign f_pkt_g0 = _2307 & _2329;
    assign _5479 = f_pkt_g0 & _2328;
    assign _5481 = _5479 | _5480;
    assign _5483 = _5481 | _5482;
    assign _331 = host_spec_locs_we;
    assign f_spec_we = _331 & _1561;
    assign _5485 = f_spec_we ? _1364 : _5483;
    assign _332 = _5485;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _1877 <= _1364;
        else
            _1877 <= _332;
    end
    assign _2306 = ~ _1877;
    assign _1883 = ~ f_sweeping;
    assign _334 = host_rec_we;
    assign _1882 = _334 & _1561;
    assign f_store_we = _1882 & _1883;
    assign _1879 = f_beat < _2442;
    assign f_fetch_rd = f_in_fetch & _1879;
    assign _1881 = f_fetch_rd | f_sweeping;
    assign _1885 = _1881 | f_store_we;
    assign _2305 = ~ _1885;
    assign _2307 = _2305 & _2306;
    assign _2333 = _2307 & _2332;
    assign f_pkt_g1 = _2333 & _2355;
    assign _5486 = f_pkt_g1 & f_pkt_tx_req1;
    assign _5488 = _5225 ? _1364 : _5486;
    assign _5490 = _5240 ? _1364 : _5488;
    assign _335 = _5490;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _2349 <= _1364;
        else
            _2349 <= _335;
    end
    assign _5495 = _2349 ? _2756 : _2344;
    assign _5491 = ~ _351;
    assign _5492 = _339 & _5491;
    assign _5493 = _5492 & _2746;
    assign _5497 = _5493 ? _1364 : _5495;
    assign _5225 = _406 == _2801;
    assign _5499 = _5225 ? _1364 : _5497;
    assign _5238 = _406 == _2442;
    assign _5236 = _406 == _2800;
    assign _5239 = _5236 | _5238;
    assign _5240 = _5239 | _443;
    assign _5501 = _5240 ? _1364 : _5499;
    assign _336 = _5501;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _2344 <= _1364;
        else
            _2344 <= _336;
    end
    assign _5503 = _2344 | _5502;
    assign _337 = _5503;
    assign _1827 = ~ _351;
    assign _339 = host_pkt1_en;
    assign _1828 = _339 & _1827;
    assign _1829 = _1625 & _1828;
    assign _1830 = _1829 & _337;
    assign _5122 = _1625 & _1623;
    assign _5121 = _1603 | _873;
    assign _5123 = _5121 | _5122;
    assign _5124 = _5123 | _1830;
    assign _5126 = _5124 & _5125;
    assign _5514 = _5126 ? _5513 : g_ph;
    assign _5516 = _2483 ? _1486 : _5514;
    assign _340 = _5516;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            g_ph <= _1486;
        else
            g_ph <= _340;
    end
    assign _1731 = g_ph < _1716;
    assign _1661 = _1653[7:7];
    assign _1660 = _1653[6:6];
    assign _1659 = _1653[5:5];
    assign _1658 = _1653[4:4];
    assign _1657 = _1653[3:3];
    assign _1656 = _1653[2:2];
    assign _1655 = _1653[1:1];
    assign _1654 = _1653[0:0];
    always @* begin
        case (_347)
        0:
            _1662 = _1654;
        1:
            _1662 = _1655;
        2:
            _1662 = _1656;
        3:
            _1662 = _1657;
        4:
            _1662 = _1658;
        5:
            _1662 = _1659;
        6:
            _1662 = _1660;
        default:
            _1662 = _1661;
        endcase
    end
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _1665 <= _1364;
        else
            _1665 <= _1662;
    end
    assign _1666 = _1665 == _1616;
    assign _1685 = ~ g_hoff;
    assign _1686 = _1685 & _1666;
    assign _1734 = _1686 ? _1733 : _1731;
    assign _1725 = _1690[17:0];
    assign _1723 = _1690[18:18];
    assign _1724 = ~ _1723;
    assign _1726 = { _1724,
                     _1725 };
    assign _1721 = _1718[17:0];
    assign _1712 = _343[15:1];
    assign _1713 = { _1364,
                     _1712 };
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _1716 <= _1486;
        else
            _1716 <= _1713;
    end
    assign _1718 = { gnd,
                     _1716,
                     _1527 };
    assign _1719 = _1718[18:18];
    assign _1720 = ~ _1719;
    assign _1722 = { _1720,
                     _1721 };
    assign _1727 = _1722 < _1726;
    assign _5517 = _1727 | _1734;
    assign _5518 = _1710 & _5517;
    assign _5523 = _5518 ? _5522 : _5521;
    assign _5525 = _2483 ? _1364 : _5523;
    assign _341 = _5525;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            g_hoff <= _1364;
        else
            g_hoff <= _341;
    end
    assign _1668 = g_hoff & _1667;
    assign _1684 = _1668 ? _1683 : _1682;
    assign _1690 = { _1684,
                     _1689,
                     vdd };
    assign _1691 = _1690[18:18];
    assign _1692 = ~ _1691;
    assign _1694 = { _1692,
                     _1693 };
    assign _1646 = _1643[17:0];
    assign _1639 = { _1372,
                     _343 };
    assign _343 = host_lane1_div_int;
    assign _1635 = _343[15:1];
    assign _1637 = { _3711,
                     _1635,
                     _3711 };
    assign _1640 = _1637 - _1639;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _1643 <= _2014;
        else
            _1643 <= _1640;
    end
    assign _1644 = _1643[18:18];
    assign _1645 = ~ _1644;
    assign _1647 = { _1645,
                     _1646 };
    assign _1695 = _1647 < _1694;
    assign _1709 = _1695 & _1708;
    assign _873 = g_mode == _2908;
    assign _1632 = _1603 | _873;
    assign _1631 = _1623 & _1627;
    assign _1633 = _1631 & _1632;
    assign _1710 = _1633 & _1709;
    assign _1728 = _1710 & _1727;
    assign _1730 = _1728 & _1729;
    assign _1756 = _1730 ? _1755 : _1754;
    assign _345 = host_lane1_code;
    assign _1627 = _345 == _1528;
    assign _1628 = ~ _1627;
    assign _1625 = g_mode == _1527;
    assign _1629 = _1625 | _1628;
    assign _1622 = ~ _349;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _1619 <= _1364;
        else
            _1619 <= _1616;
    end
    assign _1612 = _478[7:7];
    assign _1611 = _478[6:6];
    assign _1610 = _478[5:5];
    assign _1609 = _478[4:4];
    assign _1608 = _478[3:3];
    assign _1607 = _478[2:2];
    assign _1606 = _478[1:1];
    assign _1605 = _478[0:0];
    assign _347 = host_lane1_data_pin;
    always @* begin
        case (_347)
        0:
            _1613 = _1605;
        1:
            _1613 = _1606;
        2:
            _1613 = _1607;
        3:
            _1613 = _1608;
        4:
            _1613 = _1609;
        5:
            _1613 = _1610;
        6:
            _1613 = _1611;
        default:
            _1613 = _1612;
        endcase
    end
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _1616 <= _1364;
        else
            _1616 <= _1613;
    end
    assign _1620 = _1616 ^ _1619;
    assign _1621 = _351 & _1620;
    assign _1623 = _1621 & _1622;
    assign _1630 = _1623 & _1629;
    assign _1759 = _1630 ? _1758 : _1756;
    assign _349 = host_lane1_clk_pin_en;
    assign _1780 = _349 ? _1779 : _1759;
    assign _351 = host_lane1_dir;
    assign _1604 = _1603 & _351;
    assign _1781 = _1604 & _1780;
    assign _5587 = _1781 ? _5586 : _5535;
    assign _1825 = _406 == _2800;
    assign _5589 = _1825 ? _3711 : _5587;
    assign _5295 = _406 == _2799;
    assign _5596 = _5295 ? _5595 : _5589;
    assign _2483 = _406 == _2801;
    assign _5603 = _2483 ? _5602 : _5596;
    assign _2480 = _406 == _2442;
    assign _2481 = _2480 | _443;
    assign _5605 = _2481 ? _3711 : _5603;
    assign _352 = _5605;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            g_mode <= _3711;
        else
            g_mode <= _352;
    end
    assign _1603 = g_mode == _1528;
    assign _1831 = _1603 | _1830;
    assign _1833 = _1831 & _1832;
    assign _1842 = _1833 & _1841;
    assign _2740 = _1842 & _2739;
    assign _2746 = _2740 & _2745;
    assign _2750 = _2746 & _2749;
    assign _2731 = ~ _405;
    assign _2732 = _389 & _2731;
    assign _2733 = ~ _2732;
    assign _2734 = _2730 & _2733;
    assign _2751 = _2734 | _2750;
    assign _2716 = f_a_tx_op == _1528;
    assign _2714 = f_a_tx_op == _1527;
    assign _2717 = _2714 | _2716;
    assign _5606 = f_act_en & _2717;
    assign _5607 = _5606 | _2751;
    assign _353 = _5607;
    assign _5609 = _353 & _5608;
    assign _5612 = _5609 ? _5611 : _4137;
    assign _354 = _5612;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _4137 <= _2919;
        else
            _4137 <= _354;
    end
    always @* begin
        case (_4137)
        0:
            _4341 = _4154;
        1:
            _4341 = _4160;
        2:
            _4341 = _4166;
        3:
            _4341 = _4172;
        4:
            _4341 = _4178;
        5:
            _4341 = _4184;
        6:
            _4341 = _4190;
        7:
            _4341 = _4196;
        8:
            _4341 = _4202;
        9:
            _4341 = _4208;
        10:
            _4341 = _4214;
        11:
            _4341 = _4220;
        12:
            _4341 = _4226;
        13:
            _4341 = _4232;
        14:
            _4341 = _4238;
        15:
            _4341 = _4244;
        16:
            _4341 = _4250;
        17:
            _4341 = _4256;
        18:
            _4341 = _4262;
        19:
            _4341 = _4268;
        20:
            _4341 = _4274;
        21:
            _4341 = _4280;
        22:
            _4341 = _4286;
        23:
            _4341 = _4292;
        24:
            _4341 = _4298;
        25:
            _4341 = _4304;
        26:
            _4341 = _4310;
        27:
            _4341 = _4316;
        28:
            _4341 = _4322;
        29:
            _4341 = _4328;
        30:
            _4341 = _4334;
        default:
            _4341 = _4340;
        endcase
    end
    assign _4342 = _4341[7:0];
    assign _4795 = ~ _405;
    assign _4796 = _389 & _4795;
    assign _4797 = _4796 ? _221 : _4342;
    assign _355 = _2318;
    assign _2727 = ~ _355;
    assign _2725 = ~ _405;
    assign _2726 = _389 & _2725;
    assign _2728 = _2726 ? _2727 : f_tx_empty;
    assign _4799 = _2728 ? _1534 : _4797;
    assign _5619 = g_byte_0[7:1];
    assign _5620 = { _2462,
                     _5619 };
    assign _5617 = g_byte_0[6:0];
    assign _5618 = { _5617,
                     _2462 };
    assign _5621 = _358 ? _5620 : _5618;
    assign _5622 = _2126 ? _5621 : _5616;
    assign _5623 = _2117 ? _5622 : _5616;
    assign _5624 = _2102 ? _5623 : _5616;
    assign _5625 = _2471 ? _5616 : _5624;
    assign _5613 = g_data_left_0 ? _4800 : g_byte_0;
    assign _5614 = _2101 ? g_byte_0 : _5613;
    assign _5615 = _2162 ? _5614 : g_byte_0;
    assign _5616 = _2154 ? _5615 : g_byte_0;
    assign _5626 = _2093 ? _5625 : _5616;
    assign _356 = _5626;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            g_byte_0 <= _1536;
        else
            g_byte_0 <= _356;
    end
    assign _4800 = _2723 ? _4799 : g_byte_0;
    assign _4801 = _4800[0:0];
    assign _4809 = { _4801,
                     _4802,
                     _4803,
                     _4804,
                     _4805,
                     _4806,
                     _4807,
                     _4808 };
    assign _358 = host_lane0_lsb_first;
    assign _4810 = _358 ? _4800 : _4809;
    assign _4811 = _4810[0:0];
    assign _5634 = g_bitpos_0 + _2472;
    assign _5635 = _2126 ? _5634 : _5632;
    assign _5636 = _2117 ? _5635 : _5632;
    assign _5637 = _2102 ? _5636 : _5632;
    assign _5638 = _2471 ? _5632 : _5637;
    assign _5628 = g_bitpos_0 + _2472;
    assign _5629 = g_data_left_0 ? _5628 : g_bitpos_0;
    assign _5630 = _2101 ? g_bitpos_0 : _5629;
    assign _5631 = _2162 ? _5630 : g_bitpos_0;
    assign _5632 = _2154 ? _5631 : g_bitpos_0;
    assign _5639 = _2093 ? _5638 : _5632;
    assign _5641 = _2422 ? _1372 : _5639;
    assign _359 = _5641;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            g_bitpos_0 <= _1372;
        else
            g_bitpos_0 <= _359;
    end
    always @* begin
        case (g_bitpos_0)
        0:
            _4819 = _4811;
        1:
            _4819 = _4812;
        2:
            _4819 = _4813;
        3:
            _4819 = _4814;
        4:
            _4819 = _4815;
        5:
            _4819 = _4816;
        6:
            _4819 = _4817;
        default:
            _4819 = _4818;
        endcase
    end
    assign _361 = host_lane0_crc_inv;
    assign _363 = host_lane0_init;
    assign _5694 = g_crc_0[30:0];
    assign _5696 = { _5694,
                     _1364 };
    assign _5687 = g_crc_0[31:31];
    assign _5688 = _2462 ^ _5687;
    assign _5690 = _5688 ? _372 : _2939;
    assign _5684 = g_crc_0[30:0];
    assign _5686 = { _5684,
                     _1364 };
    assign _5691 = _5686 ^ _5690;
    assign _365 = host_lane0_len_pos;
    assign _5680 = g_cnt_0[5:0];
    assign _5681 = _5680 < _365;
    assign _5682 = ~ _5681;
    assign _5675 = g_cnt_0[15:6];
    assign _5677 = _5675 == _1376;
    assign _5678 = ~ _5677;
    assign _367 = host_lane0_crc_resid;
    assign _5674 = ~ _367;
    assign _5679 = _5674 | _5678;
    assign _5683 = _5679 | _5682;
    assign _5692 = _5683 ? _5691 : _5673;
    assign _5693 = _2117 ? _5692 : _5673;
    assign _369 = host_lane0_crc_width;
    assign _5651 = g_left_0 - _4604;
    assign _5652 = _4657 ? _5651 : _5649;
    assign _5653 = _2102 ? _5652 : _5649;
    assign _5654 = _2471 ? _5649 : _5653;
    assign _5645 = g_left_0 - _4604;
    assign _5646 = g_data_left_0 ? g_left_0 : _5645;
    assign _5647 = _2101 ? g_left_0 : _5646;
    assign _5648 = _2162 ? _5647 : g_left_0;
    assign _5649 = _2154 ? _5648 : g_left_0;
    assign _5655 = _2093 ? _5654 : _5649;
    assign _5656 = _5643 ? _369 : _5655;
    assign _5658 = _2422 ? _1510 : _5656;
    assign _370 = _5658;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            g_left_0 <= _1510;
        else
            g_left_0 <= _370;
    end
    assign _2160 = g_left_0 == _1510;
    assign _2161 = ~ _2160;
    assign _4655 = ~ g_data_left_0;
    assign _4654 = _2093 & _2102;
    assign _4656 = _4654 & _4655;
    assign _4657 = _4656 & _2161;
    assign _5697 = _4657 ? _5696 : _5693;
    assign _2102 = ~ _2101;
    assign _5698 = _2102 ? _5697 : _5673;
    assign _5699 = _2471 ? _5673 : _5698;
    assign _372 = host_lane0_poly;
    assign _5665 = g_crc_0[31:31];
    assign _5666 = _4821 ^ _5665;
    assign _5668 = _5666 ? _372 : _2939;
    assign _5662 = g_crc_0[30:0];
    assign _5664 = { _5662,
                     _1364 };
    assign _5669 = _5664 ^ _5668;
    assign _5659 = g_crc_0[30:0];
    assign _5661 = { _5659,
                     _1364 };
    assign _5670 = g_data_left_0 ? _5669 : _5661;
    assign _5671 = _2101 ? g_crc_0 : _5670;
    assign _5672 = _2162 ? _5671 : g_crc_0;
    assign _5673 = _2154 ? _5672 : g_crc_0;
    assign _5700 = _2093 ? _5699 : _5673;
    assign _5701 = _2422 ? _363 : _5700;
    assign _5703 = _2420 ? _2939 : _5701;
    assign _373 = _5703;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            g_crc_0 <= _2939;
        else
            g_crc_0 <= _373;
    end
    assign _4661 = g_crc_0[31:31];
    assign _4662 = _4661 ^ _361;
    assign _4820 = g_data_left_0 ? _4819 : _4662;
    assign _4821 = _2101 ? _2468 : _4820;
    assign _5704 = _2162 ? _4821 : g_last_0;
    assign _5705 = _2154 ? _5704 : g_last_0;
    assign _5707 = _2093 ? _5706 : _5705;
    assign _5709 = _2422 ? _2756 : _5707;
    assign _374 = _5709;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            g_last_0 <= vdd;
        else
            g_last_0 <= _374;
    end
    assign _2467 = ~ g_last_0;
    assign _2464 = _381 == _1527;
    assign _2468 = _2464 ? _2467 : gnd;
    assign _5711 = _399 == _1527;
    assign _5712 = _5711 ? _1931 : g_prev_0;
    assign _5713 = _2093 ? _5712 : g_prev_0;
    assign _5715 = _2422 ? _2756 : _5713;
    assign _375 = _5715;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _375;
    end
    assign _2461 = _1931 == g_prev_0;
    assign _5716 = _2022 ? _1931 : _2457;
    assign _5717 = _2093 ? _2457 : _5716;
    assign _376 = _5717;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _2457 <= _1364;
        else
            _2457 <= _376;
    end
    assign _2453 = ~ _2022;
    assign _5719 = _2022 ? _2756 : _2451;
    assign _5721 = _2093 ? _1364 : _5719;
    assign _5723 = _2422 ? _1364 : _5721;
    assign _377 = _5723;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _2451 <= _1364;
        else
            _2451 <= _377;
    end
    assign _2447 = ~ _401;
    assign _2448 = _1942 & _2447;
    assign _2452 = _2448 & _2451;
    assign _2454 = _2452 & _2453;
    assign _2458 = _2454 ? _2457 : _1931;
    assign _2446 = _399 == _1527;
    assign _2462 = _2446 ? _2461 : _2458;
    assign _2469 = _2462 == _2468;
    assign _2470 = ~ _2469;
    assign _2471 = _2101 & _2470;
    assign _5734 = _2471 ? _5729 : _5733;
    assign _5725 = g_cnt_0 + _6038;
    assign _5726 = g_data_left_0 ? _5725 : g_cnt_0;
    assign _5727 = _2101 ? g_cnt_0 : _5726;
    assign _5728 = _2162 ? _5727 : g_cnt_0;
    assign _5729 = _2154 ? _5728 : g_cnt_0;
    assign _5735 = _2093 ? _5734 : _5729;
    assign _5737 = _2422 ? _1486 : _5735;
    assign _378 = _5737;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            g_cnt_0 <= _1486;
        else
            g_cnt_0 <= _378;
    end
    assign g_data_left_0 = g_cnt_0 < _2115;
    assign _2155 = _2101 | g_data_left_0;
    assign _2162 = _2155 | _2161;
    assign _5754 = _2162 ? _5753 : g_run_0;
    assign _5755 = _2154 ? _5754 : g_run_0;
    assign _5773 = _2093 ? _5772 : _5755;
    assign _5775 = _2422 ? _1372 : _5773;
    assign _379 = _5775;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            g_run_0 <= _1372;
        else
            g_run_0 <= _379;
    end
    assign _2100 = g_run_0 == _207;
    assign _381 = host_lane0_stuff;
    assign _2095 = _381 == _3711;
    assign _2096 = ~ _2095;
    assign _2101 = _2096 & _2100;
    assign _2719 = ~ _2101;
    assign _2720 = _2719 & g_data_left_0;
    assign _2723 = _2720 & _2722;
    assign _2089 = ~ _2083;
    assign _2090 = _2086 & _2089;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _2086 <= _1364;
        else
            _2086 <= _2083;
    end
    assign _2087 = ~ _2086;
    assign _2079 = _478[7:7];
    assign _2078 = _478[6:6];
    assign _2077 = _478[5:5];
    assign _2076 = _478[4:4];
    assign _2075 = _478[3:3];
    assign _2074 = _478[2:2];
    assign _2073 = _478[1:1];
    assign _2072 = _478[0:0];
    assign _383 = host_lane0_clk_pin;
    always @* begin
        case (_383)
        0:
            _2080 = _2072;
        1:
            _2080 = _2073;
        2:
            _2080 = _2074;
        3:
            _2080 = _2075;
        4:
            _2080 = _2076;
        5:
            _2080 = _2077;
        6:
            _2080 = _2078;
        default:
            _2080 = _2079;
        endcase
    end
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _2083 <= _1364;
        else
            _2083 <= _2080;
    end
    assign _2088 = _2083 & _2087;
    assign _385 = host_lane0_clk_edge;
    assign _2091 = _385 ? _2090 : _2088;
    assign _2150 = g_ph_0 == _1486;
    assign _2047 = _2022 & _2046;
    assign _2048 = _2047 & g_hoff_0;
    assign _2147 = ~ _2048;
    assign _2146 = ~ _2042;
    assign _2148 = _2146 & _2147;
    assign _2151 = _2148 & _2150;
    assign _2152 = _1945 ? vdd : _2151;
    assign _2153 = _401 ? _2091 : _2152;
    assign _2144 = ~ _405;
    assign _2143 = _1918 | _2142;
    assign _2145 = _2143 & _2144;
    assign _2154 = _2145 & _2153;
    assign _2724 = _2154 & _2723;
    assign _2730 = _2724 & _2729;
    assign _5776 = ~ _405;
    assign _5777 = _389 & _5776;
    assign _5778 = _5777 & _2730;
    assign _5782 = _5778 ? _1364 : _5780;
    assign _5454 = _406 == _2472;
    assign _5784 = _5454 ? _1364 : _5782;
    assign _5467 = _406 == _2442;
    assign _5465 = _406 == _2441;
    assign _5468 = _5465 | _5467;
    assign _5469 = _5468 | _443;
    assign _5786 = _5469 ? _1364 : _5784;
    assign _386 = _5786;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _2318 <= _1364;
        else
            _2318 <= _386;
    end
    assign _5788 = _2318 | _5787;
    assign _387 = _5788;
    assign _2139 = ~ _405;
    assign _389 = host_pkt0_en;
    assign _2140 = _389 & _2139;
    assign _2141 = _1940 & _2140;
    assign _2142 = _2141 & _387;
    assign _4849 = _1940 & _1938;
    assign _4848 = _1918 | _859;
    assign _4850 = _4848 | _4849;
    assign _4851 = _4850 | _2142;
    assign _4853 = _4851 & _4852;
    assign _5799 = _4853 ? _5798 : g_ph_0;
    assign _5801 = _2422 ? _1486 : _5799;
    assign _390 = _5801;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            g_ph_0 <= _1486;
        else
            g_ph_0 <= _390;
    end
    assign _2043 = g_ph_0 < _2028;
    assign _1973 = _1653[7:7];
    assign _1972 = _1653[6:6];
    assign _1971 = _1653[5:5];
    assign _1970 = _1653[4:4];
    assign _1969 = _1653[3:3];
    assign _1968 = _1653[2:2];
    assign _1967 = _1653[1:1];
    assign _392 = pins_hn;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _1653 <= _1536;
        else
            _1653 <= _392;
    end
    assign _1966 = _1653[0:0];
    always @* begin
        case (_397)
        0:
            _1974 = _1966;
        1:
            _1974 = _1967;
        2:
            _1974 = _1968;
        3:
            _1974 = _1969;
        4:
            _1974 = _1970;
        5:
            _1974 = _1971;
        6:
            _1974 = _1972;
        default:
            _1974 = _1973;
        endcase
    end
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _1977 <= _1364;
        else
            _1977 <= _1974;
    end
    assign _1978 = _1977 == _1931;
    assign _1997 = ~ g_hoff_0;
    assign _1998 = _1997 & _1978;
    assign _2046 = _1998 ? _2045 : _2043;
    assign _2037 = _2002[17:0];
    assign _2035 = _2002[18:18];
    assign _2036 = ~ _2035;
    assign _2038 = { _2036,
                     _2037 };
    assign _2033 = _2030[17:0];
    assign _2024 = _395[15:1];
    assign _2025 = { _1364,
                     _2024 };
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _2028 <= _1486;
        else
            _2028 <= _2025;
    end
    assign _2030 = { gnd,
                     _2028,
                     _1527 };
    assign _2031 = _2030[18:18];
    assign _2032 = ~ _2031;
    assign _2034 = { _2032,
                     _2033 };
    assign _2039 = _2034 < _2038;
    assign _5802 = _2039 | _2046;
    assign _5803 = _2022 & _5802;
    assign _5808 = _5803 ? _5807 : _5806;
    assign _5810 = _2422 ? _1364 : _5808;
    assign _393 = _5810;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            g_hoff_0 <= _1364;
        else
            g_hoff_0 <= _393;
    end
    assign _1980 = g_hoff_0 & _1979;
    assign _1996 = _1980 ? _1995 : _1994;
    assign _2002 = { _1996,
                     _2001,
                     vdd };
    assign _2003 = _2002[18:18];
    assign _2004 = ~ _2003;
    assign _2006 = { _2004,
                     _2005 };
    assign _1961 = _1958[17:0];
    assign _1954 = { _1372,
                     _395 };
    assign _395 = host_lane0_div_int;
    assign _1950 = _395[15:1];
    assign _1952 = { _3711,
                     _1950,
                     _3711 };
    assign _1955 = _1952 - _1954;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _1958 <= _2014;
        else
            _1958 <= _1955;
    end
    assign _1959 = _1958[18:18];
    assign _1960 = ~ _1959;
    assign _1962 = { _1960,
                     _1961 };
    assign _2007 = _1962 < _2006;
    assign _2021 = _2007 & _2020;
    assign _859 = g_mode_0 == _2908;
    assign _1947 = _1918 | _859;
    assign _1946 = _1938 & _1942;
    assign _1948 = _1946 & _1947;
    assign _2022 = _1948 & _2021;
    assign _2040 = _2022 & _2039;
    assign _2042 = _2040 & _2041;
    assign _2068 = _2042 ? _2067 : _2066;
    assign _1942 = _399 == _1528;
    assign _1943 = ~ _1942;
    assign _1940 = g_mode_0 == _1527;
    assign _1944 = _1940 | _1943;
    assign _1937 = ~ _401;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _1934 <= _1364;
        else
            _1934 <= _1931;
    end
    assign _1927 = _478[7:7];
    assign _1926 = _478[6:6];
    assign _1925 = _478[5:5];
    assign _1924 = _478[4:4];
    assign _1923 = _478[3:3];
    assign _1922 = _478[2:2];
    assign _1921 = _478[1:1];
    assign _1920 = _478[0:0];
    assign _397 = host_lane0_data_pin;
    always @* begin
        case (_397)
        0:
            _1928 = _1920;
        1:
            _1928 = _1921;
        2:
            _1928 = _1922;
        3:
            _1928 = _1923;
        4:
            _1928 = _1924;
        5:
            _1928 = _1925;
        6:
            _1928 = _1926;
        default:
            _1928 = _1927;
        endcase
    end
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _1931 <= _1364;
        else
            _1931 <= _1928;
    end
    assign _1935 = _1931 ^ _1934;
    assign _1936 = _405 & _1935;
    assign _1938 = _1936 & _1937;
    assign _1945 = _1938 & _1944;
    assign _2071 = _1945 ? _2070 : _2068;
    assign _2092 = _401 ? _2091 : _2071;
    assign _399 = host_lane0_code;
    assign _2429 = _399 == _1528;
    assign _2430 = ~ _2429;
    assign _401 = host_lane0_clk_pin_en;
    assign _2426 = ~ _401;
    assign _403 = host_lane0_readback;
    assign _405 = host_lane0_dir;
    assign _2423 = ~ _405;
    assign _2424 = _1918 & _2423;
    assign _2425 = _2424 & _403;
    assign _2427 = _2425 & _2426;
    assign _2431 = _2427 & _2430;
    assign _2432 = _2431 & _2092;
    assign _2437 = _2432 & _2436;
    assign _5824 = _2437 ? _3711 : _5822;
    assign _5876 = _2093 ? _5875 : _5824;
    assign _2137 = _406 == _2441;
    assign _5878 = _2137 ? _3711 : _5876;
    assign _5643 = _406 == _2805;
    assign _5885 = _5643 ? _5884 : _5878;
    assign _2422 = _406 == _2472;
    assign _5892 = _2422 ? _5891 : _5885;
    assign _3761 = _967[90:88];
    assign _3760 = _961[90:88];
    assign _3759 = _955[90:88];
    assign _3758 = _474[90:88];
    always @* begin
        case (f_winner)
        0:
            f_w_tx_pin = _3758;
        1:
            f_w_tx_pin = _3759;
        2:
            f_w_tx_pin = _3760;
        default:
            f_w_tx_pin = _3761;
        endcase
    end
    assign _3754 = _967[87:87];
    assign _3753 = _961[87:87];
    assign _3752 = _955[87:87];
    assign _3751 = _474[87:87];
    always @* begin
        case (f_winner)
        0:
            _3755 = _3751;
        1:
            _3755 = _3752;
        2:
            _3755 = _3753;
        default:
            _3755 = _3754;
        endcase
    end
    assign _5811 = ~ _3755;
    assign _5812 = _1503 & _5811;
    assign _5814 = _5812 ? f_w_tx_pin : _1372;
    assign _406 = _5814;
    assign _2419 = _406 == _2442;
    assign _2420 = _2419 | _443;
    assign _5894 = _2420 ? _3711 : _5892;
    assign _407 = _5894;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            g_mode_0 <= _3711;
        else
            g_mode_0 <= _407;
    end
    assign _1918 = g_mode_0 == _1528;
    assign _1919 = _1918 & _405;
    assign _2093 = _1919 & _2092;
    assign _2103 = _2093 & _2102;
    assign _2117 = _2103 & g_data_left_0;
    assign _2126 = _2117 & _2125;
    assign g_rx_push_0 = _2126 & _2131;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            g_push_r_0 <= _1364;
        else
            g_push_r_0 <= g_rx_push_0;
    end
    assign _2180 = g_push_r_0 | _2179;
    assign _2545 = _2180 & _2544;
    assign _4746 = _2545 | _2584;
    assign _409 = host_rx_to_tx;
    assign _4747 = _409 & _4746;
    assign _410 = _4747;
    assign _4145 = _410 | _4144;
    assign _4147 = _4145 & _4146;
    assign _5895 = _4147 ^ _5609;
    assign _5901 = _5895 ? _5900 : _411;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _5904 <= _1510;
        else
            _5904 <= _5901;
    end
    assign _411 = _5904;
    assign f_tx_empty = _411 == _1510;
    assign _5911 = ~ f_tx_empty;
    assign _5913 = _5911 & f_tx_head_mark;
    assign _5908 = f_a_tx_op == _1528;
    assign _2711 = _562[28:27];
    assign _2709 = _967[95:94];
    assign _2708 = _961[95:94];
    assign _2707 = _955[95:94];
    assign _2706 = _474[95:94];
    always @* begin
        case (f_winner)
        0:
            _2710 = _2706;
        1:
            _2710 = _2707;
        2:
            _2710 = _2708;
        default:
            _2710 = _2709;
        endcase
    end
    assign f_a_tx_op = f_entry_now ? _2711 : _2710;
    assign _5906 = f_a_tx_op == _1527;
    assign _5909 = _5906 | _5908;
    assign _5910 = f_act_en & _5909;
    assign _5914 = _5910 ? _5913 : f_tx_last;
    assign _412 = _5914;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            f_tx_last <= _1364;
        else
            f_tx_last <= _412;
    end
    assign _1089 = _955[62:62];
    assign _1088 = _1086 == _2297;
    assign _1090 = _1088 & _1089;
    assign _1091 = _1090 & f_tx_last;
    assign _1092 = ~ _1091;
    assign _1086 = _955[61:58];
    always @* begin
        case (_1086)
        0:
            _1093 = _1092;
        1:
            _1093 = _825;
        2:
            _1093 = _829;
        3:
            _1093 = _833;
        4:
            _1093 = f_tx_empty;
        5:
            _1093 = _837;
        6:
            _1093 = f_flag6;
        7:
            _1093 = _854;
        8:
            _1093 = _859;
        9:
            _1093 = _862;
        10:
            _1093 = _865;
        11:
            _1093 = _868;
        12:
            _1093 = _873;
        13:
            _1093 = _876;
        14:
            _1093 = _887;
        default:
            _1093 = _890;
        endcase
    end
    assign _1094 = _1093 ^ _1089;
    assign _1081 = _955[57:42];
    assign _1083 = _1081 == _1361;
    assign _1071 = _425[105:90];
    assign _1070 = _469[105:90];
    assign _1068 = f_beat == _2441;
    assign _1069 = f_in_fetch & _1068;
    assign _1072 = _1069 ? _1071 : _1070;
    assign _1073 = { gnd,
                     _1072 };
    assign _1074 = _1073 + _1056;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _1077 <= _1441;
        else
            _1077 <= _1074;
    end
    assign _1078 = _1077 < _1003;
    assign _1079 = ~ _1078;
    assign _1063 = _955[41:26];
    assign _1065 = _1063 == _1486;
    assign _1056 = { _1420,
                     _1055 };
    assign _1008 = _425[89:74];
    assign _1007 = _469[89:74];
    assign _1005 = f_beat == _2441;
    assign _1006 = f_in_fetch & _1005;
    assign _1009 = _1006 ? _1008 : _1007;
    assign _1010 = { gnd,
                     _1009 };
    assign _1057 = _1010 + _1056;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _1060 <= _1441;
        else
            _1060 <= _1057;
    end
    assign gnd = 1'b0;
    assign _1003 = { gnd,
                     _1000 };
    assign _1061 = _1003 < _1060;
    assign _1062 = ~ _1061;
    assign _1066 = _1062 | _1065;
    assign _1080 = _1066 & _1079;
    assign _5935 = { _1379,
                     _5934 };
    assign _5929 = _520 + _6038;
    assign _5925 = _520 == _1361;
    assign _5926 = ~ _5925;
    assign _5927 = f_tick & _5926;
    assign _5930 = _5927 ? _5929 : _520;
    assign _5922 = f_a_rst[2:2];
    assign _5923 = f_act_en & _5922;
    assign _5936 = _5923 ? _5935 : _5930;
    assign _5938 = _2834 ? _1486 : _5936;
    assign _413 = _5938;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _520 <= _1486;
        else
            _520 <= _413;
    end
    assign _1340 = _1310[0:0];
    assign _1342 = _1340 ? _773 : _1372;
    assign _1337 = _1310[1:1];
    assign _1339 = _1337 ? _747 : _1372;
    assign _1343 = _1339 < _1342;
    assign _1344 = _1343 ? _1342 : _1339;
    assign _1332 = _1310[2:2];
    assign _1334 = _1332 ? _719 : _1372;
    assign _1329 = _1310[3:3];
    assign _1331 = _1329 ? _693 : _1372;
    assign _1335 = _1331 < _1334;
    assign _1336 = _1335 ? _1334 : _1331;
    assign _1345 = _1336 < _1344;
    assign _1346 = _1345 ? _1344 : _1336;
    assign _1322 = _1310[4:4];
    assign _1324 = _1322 ? _663 : _1372;
    assign _1319 = _1310[5:5];
    assign _1321 = _1319 ? _637 : _1372;
    assign _1325 = _1321 < _1324;
    assign _1326 = _1325 ? _1324 : _1321;
    assign _1314 = _1310[6:6];
    assign _1316 = _1314 ? _609 : _1372;
    assign _1309 = _425[39:32];
    assign _1308 = _463[39:32];
    assign _1306 = f_beat == _2442;
    assign _1307 = f_in_fetch & _1306;
    assign _1310 = _1307 ? _1309 : _1308;
    assign _1311 = _1310[7:7];
    assign _1313 = _1311 ? _583 : _1372;
    assign _1317 = _1313 < _1316;
    assign _1318 = _1317 ? _1316 : _1313;
    assign _1327 = _1318 < _1326;
    assign _1328 = _1327 ? _1326 : _1318;
    assign _1347 = _1328 < _1346;
    assign _1348 = _1347 ? _1346 : _1328;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            f_adjage3 <= _1372;
        else
            f_adjage3 <= _1348;
    end
    assign _1204 = _1174[0:0];
    assign _1206 = _1204 ? _773 : _1372;
    assign _1201 = _1174[1:1];
    assign _1203 = _1201 ? _747 : _1372;
    assign _1207 = _1203 < _1206;
    assign _1208 = _1207 ? _1206 : _1203;
    assign _1196 = _1174[2:2];
    assign _1198 = _1196 ? _719 : _1372;
    assign _1193 = _1174[3:3];
    assign _1195 = _1193 ? _693 : _1372;
    assign _1199 = _1195 < _1198;
    assign _1200 = _1199 ? _1198 : _1195;
    assign _1209 = _1200 < _1208;
    assign _1210 = _1209 ? _1208 : _1200;
    assign _1186 = _1174[4:4];
    assign _1188 = _1186 ? _663 : _1372;
    assign _1183 = _1174[5:5];
    assign _1185 = _1183 ? _637 : _1372;
    assign _1189 = _1185 < _1188;
    assign _1190 = _1189 ? _1188 : _1185;
    assign _1178 = _1174[6:6];
    assign _1180 = _1178 ? _609 : _1372;
    assign _1173 = _425[55:48];
    assign _5941 = f_beat == _2805;
    assign _5942 = _5941 ? _425 : _466;
    assign _5939 = _458 == _1527;
    assign _5943 = _5939 ? _5942 : _466;
    assign _414 = _5943;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _466 <= _462;
        else
            _466 <= _414;
    end
    assign _1172 = _466[55:48];
    assign _1170 = f_beat == _2805;
    assign _1171 = f_in_fetch & _1170;
    assign _1174 = _1171 ? _1173 : _1172;
    assign _1175 = _1174[7:7];
    assign _1177 = _1175 ? _583 : _1372;
    assign _1181 = _1177 < _1180;
    assign _1182 = _1181 ? _1180 : _1177;
    assign _1191 = _1182 < _1190;
    assign _1192 = _1191 ? _1190 : _1182;
    assign _1211 = _1192 < _1210;
    assign _1212 = _1211 ? _1210 : _1192;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            f_adjage2 <= _1372;
        else
            f_adjage2 <= _1212;
    end
    assign _1047 = _1017[0:0];
    assign _1049 = _1047 ? _773 : _1372;
    assign _1044 = _1017[1:1];
    assign _1046 = _1044 ? _747 : _1372;
    assign _1050 = _1046 < _1049;
    assign _1051 = _1050 ? _1049 : _1046;
    assign _1039 = _1017[2:2];
    assign _1041 = _1039 ? _719 : _1372;
    assign _1036 = _1017[3:3];
    assign _1038 = _1036 ? _693 : _1372;
    assign _1042 = _1038 < _1041;
    assign _1043 = _1042 ? _1041 : _1038;
    assign _1052 = _1043 < _1051;
    assign _1053 = _1052 ? _1051 : _1043;
    assign _1029 = _1017[4:4];
    assign _1031 = _1029 ? _663 : _1372;
    assign _1026 = _1017[5:5];
    assign _1028 = _1026 ? _637 : _1372;
    assign _1032 = _1028 < _1031;
    assign _1033 = _1032 ? _1031 : _1028;
    assign _1021 = _1017[6:6];
    assign _1023 = _1021 ? _609 : _1372;
    assign _1016 = _425[71:64];
    assign _5946 = f_beat == _2441;
    assign _5947 = _5946 ? _425 : _469;
    assign _5944 = _458 == _1527;
    assign _5948 = _5944 ? _5947 : _469;
    assign _415 = _5948;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _469 <= _462;
        else
            _469 <= _415;
    end
    assign _1015 = _469[71:64];
    assign _1013 = f_beat == _2441;
    assign _1014 = f_in_fetch & _1013;
    assign _1017 = _1014 ? _1016 : _1015;
    assign _1018 = _1017[7:7];
    assign _1020 = _1018 ? _583 : _1372;
    assign _1024 = _1020 < _1023;
    assign _1025 = _1024 ? _1023 : _1020;
    assign _1034 = _1025 < _1033;
    assign _1035 = _1034 ? _1033 : _1025;
    assign _1054 = _1035 < _1053;
    assign _1055 = _1054 ? _1053 : _1035;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            f_adjage1 <= _1372;
        else
            f_adjage1 <= _1055;
    end
    assign _771 = { _3711,
                    f_tick };
    assign _768 = f_tage0 + _2472;
    assign _5950 = _458 == _1528;
    assign _5952 = _5950 ? _1372 : f_tage0;
    assign _5949 = _458 == _1527;
    assign _5953 = _5949 ? _772 : _5952;
    assign _416 = _5953;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            f_tage0 <= _1372;
        else
            f_tage0 <= _416;
    end
    assign _763 = f_tage0 == _2799;
    assign _764 = ~ _763;
    assign _758 = f_changed[0:0];
    assign _765 = _758 & _764;
    assign _766 = _765 & f_tick;
    assign _769 = _766 ? _768 : f_tage0;
    assign _755 = f_changed[0:0];
    assign _756 = ~ _755;
    assign _754 = f_chg_now[0:0];
    assign _757 = _754 & _756;
    assign _772 = _757 ? _771 : _769;
    assign _751 = f_changed_all[0:0];
    assign _752 = f_in_fetch & _751;
    assign _773 = _752 ? _772 : _1372;
    assign _749 = _544[0:0];
    assign _774 = _749 ? _773 : _1372;
    assign _745 = { _3711,
                    f_tick };
    assign _742 = f_tage1 + _2472;
    assign _5955 = _458 == _1528;
    assign _5957 = _5955 ? _1372 : f_tage1;
    assign _5954 = _458 == _1527;
    assign _5958 = _5954 ? _746 : _5957;
    assign _417 = _5958;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            f_tage1 <= _1372;
        else
            f_tage1 <= _417;
    end
    assign _737 = f_tage1 == _2799;
    assign _738 = ~ _737;
    assign _732 = f_changed[1:1];
    assign _739 = _732 & _738;
    assign _740 = _739 & f_tick;
    assign _743 = _740 ? _742 : f_tage1;
    assign _729 = f_changed[1:1];
    assign _730 = ~ _729;
    assign _728 = f_chg_now[1:1];
    assign _731 = _728 & _730;
    assign _746 = _731 ? _745 : _743;
    assign _725 = f_changed_all[1:1];
    assign _726 = f_in_fetch & _725;
    assign _747 = _726 ? _746 : _1372;
    assign _723 = _544[1:1];
    assign _748 = _723 ? _747 : _1372;
    assign _775 = _748 < _774;
    assign _776 = _775 ? _774 : _748;
    assign _717 = { _3711,
                    f_tick };
    assign _714 = f_tage2 + _2472;
    assign _5960 = _458 == _1528;
    assign _5962 = _5960 ? _1372 : f_tage2;
    assign _5959 = _458 == _1527;
    assign _5963 = _5959 ? _718 : _5962;
    assign _418 = _5963;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            f_tage2 <= _1372;
        else
            f_tage2 <= _418;
    end
    assign _709 = f_tage2 == _2799;
    assign _710 = ~ _709;
    assign _704 = f_changed[2:2];
    assign _711 = _704 & _710;
    assign _712 = _711 & f_tick;
    assign _715 = _712 ? _714 : f_tage2;
    assign _701 = f_changed[2:2];
    assign _702 = ~ _701;
    assign _700 = f_chg_now[2:2];
    assign _703 = _700 & _702;
    assign _718 = _703 ? _717 : _715;
    assign _697 = f_changed_all[2:2];
    assign _698 = f_in_fetch & _697;
    assign _719 = _698 ? _718 : _1372;
    assign _695 = _544[2:2];
    assign _720 = _695 ? _719 : _1372;
    assign _691 = { _3711,
                    f_tick };
    assign _688 = f_tage3 + _2472;
    assign _5965 = _458 == _1528;
    assign _5967 = _5965 ? _1372 : f_tage3;
    assign _5964 = _458 == _1527;
    assign _5968 = _5964 ? _692 : _5967;
    assign _419 = _5968;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            f_tage3 <= _1372;
        else
            f_tage3 <= _419;
    end
    assign _683 = f_tage3 == _2799;
    assign _684 = ~ _683;
    assign _678 = f_changed[3:3];
    assign _685 = _678 & _684;
    assign _686 = _685 & f_tick;
    assign _689 = _686 ? _688 : f_tage3;
    assign _675 = f_changed[3:3];
    assign _676 = ~ _675;
    assign _674 = f_chg_now[3:3];
    assign _677 = _674 & _676;
    assign _692 = _677 ? _691 : _689;
    assign _671 = f_changed_all[3:3];
    assign _672 = f_in_fetch & _671;
    assign _693 = _672 ? _692 : _1372;
    assign _669 = _544[3:3];
    assign _694 = _669 ? _693 : _1372;
    assign _721 = _694 < _720;
    assign _722 = _721 ? _720 : _694;
    assign _777 = _722 < _776;
    assign _778 = _777 ? _776 : _722;
    assign _661 = { _3711,
                    f_tick };
    assign _658 = f_tage4 + _2472;
    assign _5970 = _458 == _1528;
    assign _5972 = _5970 ? _1372 : f_tage4;
    assign _5969 = _458 == _1527;
    assign _5973 = _5969 ? _662 : _5972;
    assign _420 = _5973;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            f_tage4 <= _1372;
        else
            f_tage4 <= _420;
    end
    assign _653 = f_tage4 == _2799;
    assign _654 = ~ _653;
    assign _648 = f_changed[4:4];
    assign _655 = _648 & _654;
    assign _656 = _655 & f_tick;
    assign _659 = _656 ? _658 : f_tage4;
    assign _645 = f_changed[4:4];
    assign _646 = ~ _645;
    assign _644 = f_chg_now[4:4];
    assign _647 = _644 & _646;
    assign _662 = _647 ? _661 : _659;
    assign _641 = f_changed_all[4:4];
    assign _642 = f_in_fetch & _641;
    assign _663 = _642 ? _662 : _1372;
    assign _639 = _544[4:4];
    assign _664 = _639 ? _663 : _1372;
    assign _635 = { _3711,
                    f_tick };
    assign _632 = f_tage5 + _2472;
    assign _5975 = _458 == _1528;
    assign _5977 = _5975 ? _1372 : f_tage5;
    assign _5974 = _458 == _1527;
    assign _5978 = _5974 ? _636 : _5977;
    assign _421 = _5978;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            f_tage5 <= _1372;
        else
            f_tage5 <= _421;
    end
    assign _627 = f_tage5 == _2799;
    assign _628 = ~ _627;
    assign _622 = f_changed[5:5];
    assign _629 = _622 & _628;
    assign _630 = _629 & f_tick;
    assign _633 = _630 ? _632 : f_tage5;
    assign _619 = f_changed[5:5];
    assign _620 = ~ _619;
    assign _618 = f_chg_now[5:5];
    assign _621 = _618 & _620;
    assign _636 = _621 ? _635 : _633;
    assign _615 = f_changed_all[5:5];
    assign _616 = f_in_fetch & _615;
    assign _637 = _616 ? _636 : _1372;
    assign _613 = _544[5:5];
    assign _638 = _613 ? _637 : _1372;
    assign _665 = _638 < _664;
    assign _666 = _665 ? _664 : _638;
    assign _607 = { _3711,
                    f_tick };
    assign _604 = f_tage6 + _2472;
    assign _5980 = _458 == _1528;
    assign _5982 = _5980 ? _1372 : f_tage6;
    assign _5979 = _458 == _1527;
    assign _5983 = _5979 ? _608 : _5982;
    assign _422 = _5983;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            f_tage6 <= _1372;
        else
            f_tage6 <= _422;
    end
    assign _599 = f_tage6 == _2799;
    assign _600 = ~ _599;
    assign _594 = f_changed[6:6];
    assign _601 = _594 & _600;
    assign _602 = _601 & f_tick;
    assign _605 = _602 ? _604 : f_tage6;
    assign _591 = f_changed[6:6];
    assign _592 = ~ _591;
    assign _590 = f_chg_now[6:6];
    assign _593 = _590 & _592;
    assign _608 = _593 ? _607 : _605;
    assign _587 = f_changed_all[6:6];
    assign _588 = f_in_fetch & _587;
    assign _609 = _588 ? _608 : _1372;
    assign _585 = _544[6:6];
    assign _610 = _585 ? _609 : _1372;
    assign _581 = { _3711,
                    f_tick };
    assign _578 = f_tage7 + _2472;
    assign _5985 = _458 == _1528;
    assign _5987 = _5985 ? _1372 : f_tage7;
    assign _5984 = _458 == _1527;
    assign _5988 = _5984 ? _582 : _5987;
    assign _423 = _5988;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            f_tage7 <= _1372;
        else
            f_tage7 <= _423;
    end
    assign _559 = f_tage7 == _2799;
    assign _560 = ~ _559;
    assign _554 = f_changed[7:7];
    assign _561 = _554 & _560;
    assign _576 = _561 & f_tick;
    assign _579 = _576 ? _578 : f_tage7;
    assign _551 = f_changed[7:7];
    assign _552 = ~ _551;
    assign _550 = f_chg_now[7:7];
    assign _553 = _550 & _552;
    assign _582 = _553 ? _581 : _579;
    assign _547 = f_changed_all[7:7];
    assign _548 = f_in_fetch & _547;
    assign _583 = _548 ? _582 : _1372;
    assign _543 = _425[87:80];
    assign _425 = ram_rec_rdata;
    assign _5991 = f_beat == _2472;
    assign _5992 = _5991 ? _425 : _472;
    assign _5989 = _458 == _1527;
    assign _5993 = _5989 ? _5992 : _472;
    assign _426 = _5993;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _472 <= _462;
        else
            _472 <= _426;
    end
    assign _542 = _472[87:80];
    assign _540 = f_beat == _2472;
    assign _541 = f_in_fetch & _540;
    assign _544 = _541 ? _543 : _542;
    assign _545 = _544[7:7];
    assign _584 = _545 ? _583 : _1372;
    assign _611 = _584 < _610;
    assign _612 = _611 ? _610 : _584;
    assign _667 = _612 < _666;
    assign _668 = _667 ? _666 : _612;
    assign _779 = _668 < _778;
    assign _780 = _779 ? _778 : _668;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            f_adjage0 <= _1372;
        else
            f_adjage0 <= _780;
    end
    always @* begin
        case (f_winner)
        0:
            _5932 = f_adjage0;
        1:
            _5932 = f_adjage1;
        2:
            _5932 = f_adjage2;
        default:
            _5932 = f_adjage3;
        endcase
    end
    assign _5934 = f_entry_now ? _1372 : _5932;
    assign _6008 = { _1379,
                     _5934 };
    assign _6005 = _517 + _6038;
    assign _6001 = _517 == _1361;
    assign _6002 = ~ _6001;
    assign _573 = 9'b111111111;
    assign _574 = _566 == _573;
    assign _571 = 6'b111111;
    assign _570 = _566[5:0];
    assign _572 = _570 == _571;
    assign _5994 = 9'b000000001;
    assign _5995 = _566 + _5994;
    assign _5997 = _2834 ? _4336 : _5995;
    assign _427 = _5997;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _566 <= _4336;
        else
            _566 <= _427;
    end
    assign _567 = _566[2:0];
    assign _569 = _567 == _2799;
    assign _563 = _562[63:62];
    always @* begin
        case (_563)
        0:
            f_tick = vdd;
        1:
            f_tick = _569;
        2:
            f_tick = _572;
        default:
            f_tick = _574;
        endcase
    end
    assign _6003 = f_tick & _6002;
    assign _6006 = _6003 ? _6005 : _517;
    assign _5998 = f_a_rst[1:1];
    assign _5999 = f_act_en & _5998;
    assign _6009 = _5999 ? _6008 : _6006;
    assign _6011 = _2834 ? _1486 : _6009;
    assign _428 = _6011;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _517 <= _1486;
        else
            _517 <= _428;
    end
    assign _999 = _955[25:24];
    always @* begin
        case (_999)
        0:
            _1000 = f_clk0;
        1:
            _1000 = _517;
        2:
            _1000 = _520;
        default:
            _1000 = _520;
        endcase
    end
    assign _1002 = _1000 == _1361;
    assign _1084 = _1002 ? _1083 : _1080;
    assign _500 = { f_in_eval,
                    f_in_eval };
    assign _501 = { _500,
                    _500 };
    assign _502 = { _501,
                    _501 };
    assign _967 = _473[511:400];
    assign f_chgmask3 = _967[23:16];
    assign _961 = _473[399:288];
    assign f_chgmask2 = _961[23:16];
    assign f_chgmask0 = _474[23:16];
    always @* begin
        case (f_winner)
        0:
            _6017 = f_chgmask0;
        1:
            _6017 = f_chgmask1;
        2:
            _6017 = f_chgmask2;
        default:
            _6017 = f_chgmask3;
        endcase
    end
    assign _6018 = _1503 ? _6017 : _1536;
    assign _6019 = ~ _6018;
    assign f_watch = _562[57:50];
    assign _6014 = ~ f_watch;
    assign _6015 = f_changed_all & _6014;
    assign _6020 = _6015 & _6019;
    assign _430 = host_keep_chg;
    assign _6012 = f_in_eval & _430;
    assign _6021 = _6012 ? _6020 : _1536;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _6024 <= _1536;
        else
            _6024 <= _6021;
    end
    assign f_kept = _6024;
    assign _503 = f_kept & _502;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _497 <= _1536;
        else
            _497 <= _481;
    end
    assign f_chg_now = _481 ^ _497;
    assign _6026 = _458 == _1528;
    assign _6028 = _6026 ? _1536 : f_changed;
    assign _6025 = _458 == _1527;
    assign _6029 = _6025 ? f_changed_all : _6028;
    assign _6031 = _2834 ? _1536 : _6029;
    assign _432 = _6031;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            f_changed <= _1536;
        else
            f_changed <= _432;
    end
    assign _499 = f_changed | f_chg_now;
    assign f_changed_all = _499 | _503;
    assign _993 = f_changed_all & f_chgmask1;
    assign _995 = _993 == _1536;
    assign _996 = ~ _995;
    assign f_chgmask1 = _955[23:16];
    assign _992 = f_chgmask1 == _1536;
    assign _997 = _992 | _996;
    assign _986 = _955[7:0];
    assign _984 = _955[15:8];
    assign vdd = 1'b1;
    assign _434 = clear;
    assign _436 = clock;
    assign _438 = pins_in;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _478 <= _1536;
        else
            _478 <= _438;
    end
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _481 <= _1536;
        else
            _481 <= _478;
    end
    assign _985 = _481 ^ _984;
    assign _987 = _985 & _986;
    assign _989 = _987 == _1536;
    assign _955 = _473[287:176];
    assign f_valid1 = _955[111:111];
    assign _990 = f_valid1 & _989;
    assign _998 = _990 & _997;
    assign _1085 = _998 & _1084;
    assign _1095 = _1085 & _1094;
    assign _1134 = _1095 & _1133;
    assign _1135 = f_in_eval & _1134;
    assign _1139 = _1135 & _1138;
    assign f_fire1 = _1139 & _982;
    assign _1302 = f_fire1 ? _1527 : _1300;
    assign f_winner = f_fire0 ? _3711 : _1302;
    always @* begin
        case (f_winner)
        0:
            _5919 = _5915;
        1:
            _5919 = _5916;
        2:
            _5919 = _5917;
        default:
            _5919 = _5918;
        endcase
    end
    assign f_a_rst = f_entry_now ? _5920 : _5919;
    assign _6032 = f_a_rst[0:0];
    assign _2618 = f_beat == _2442;
    assign f_in_fetch = _458 == _1527;
    assign f_entry_now = f_in_fetch & _2618;
    assign f_act_en = f_entry_now | _1503;
    assign _6033 = f_act_en & _6032;
    assign _6043 = _6033 ? _6042 : _6040;
    assign _6045 = _2834 ? _1486 : _6043;
    assign _439 = _6045;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            f_clk0 <= _1486;
        else
            f_clk0 <= _439;
    end
    assign _2888 = _562[33:32];
    always @* begin
        case (_2888)
        0:
            _2889 = f_clk0;
        1:
            _2889 = _517;
        2:
            _2889 = _520;
        default:
            _2889 = _520;
        endcase
    end
    assign _2887 = _562[49:34];
    assign _2890 = _2887 < _2889;
    assign _562 = _473[63:0];
    assign _2885 = _562[31:31];
    assign _2883 = ~ _1503;
    assign _2884 = f_in_eval & _2883;
    assign _2886 = _2884 & _2885;
    assign _2891 = _2886 & _2890;
    assign _2896 = _2891 & _2895;
    assign _2904 = _2896 | f_unexp_now;
    assign f_viol_now = _2904 | f_amb_now;
    assign _6051 = f_viol_now ? _6050 : f_beat;
    assign _6054 = _1503 ? _6053 : _6051;
    assign _6047 = _458 == _1528;
    assign _6055 = _6047 ? _6054 : f_beat;
    assign _6046 = _458 == _1527;
    assign _6058 = _6046 ? _6057 : _6055;
    assign _6060 = _2834 ? _1372 : _6058;
    assign _440 = _6060;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            f_beat <= _1372;
        else
            f_beat <= _440;
    end
    assign _6063 = f_beat == _2442;
    assign _6064 = _6063 ? _425 : _463;
    assign _6061 = _458 == _1527;
    assign _6065 = _6061 ? _6064 : _463;
    assign _441 = _6065;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _463 <= _462;
        else
            _463 <= _441;
    end
    assign _473 = { _463,
                    _466,
                    _469,
                    _472 };
    assign _474 = _473[175:64];
    assign f_valid0 = _474[111:111];
    assign _488 = f_valid0 & _487;
    assign _510 = _488 & _509;
    assign _810 = _510 & _809;
    assign _893 = _810 & _892;
    assign _940 = _893 & _939;
    assign f_in_eval = _458 == _1528;
    assign _941 = f_in_eval & _940;
    assign _950 = _941 & _949;
    assign f_fire0 = _950 & _982;
    assign _1392 = f_fire0 | f_fire1;
    assign _1393 = _1392 | f_fire2;
    assign _1503 = _1393 | f_fire3;
    assign _6084 = _1503 ? _6083 : _6081;
    assign _6069 = _458 == _2908;
    assign _6071 = _6069 ? _3711 : _458;
    assign _6067 = _458 == _1528;
    assign _6085 = _6067 ? _6084 : _6071;
    assign _6066 = _458 == _1527;
    assign _6088 = _6066 ? _6087 : _6085;
    assign _443 = host_stop;
    assign _6090 = _443 ? _3711 : _6088;
    assign _6092 = _2834 ? _1527 : _6090;
    assign _444 = _6092;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            _458 <= _3711;
        else
            _458 <= _444;
    end
    assign _1561 = _458 == _3711;
    assign _446 = host_verify;
    assign _3874 = _446 & _1561;
    assign _3876 = _3874 & _3875;
    assign _6094 = _3876 ? _2756 : f_sweeping;
    assign _6104 = f_sweeping ? _6103 : _6094;
    assign _447 = _6104;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            f_sweeping <= _1364;
        else
            f_sweeping <= _447;
    end
    assign _6117 = f_sweeping ? _6116 : _6110;
    assign _448 = _6117;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            f_image_valid <= _1364;
        else
            f_image_valid <= _448;
    end
    assign _450 = host_start;
    assign _2833 = _450 & f_image_valid;
    assign _2834 = _2833 & _2784;
    assign _6150 = _2834 ? _1536 : _6148;
    assign _451 = _6150;
    always @(posedge _436 or posedge _434) begin
        if (_434)
            f_pout <= _1536;
        else
            f_pout <= _451;
    end
    assign _3799 = f_pout[7:7];
    assign _453 = host_pin_src;
    assign _3795 = _453[23:21];
    always @* begin
        case (_3795)
        0:
            _3806 = _3799;
        1:
            _3806 = f_lane0_out;
        2:
            _3806 = _3800;
        3:
            _3806 = _3801;
        4:
            _3806 = _3803;
        5:
            _3806 = f_lane1_out;
        6:
            _3806 = _3804;
        default:
            _3806 = _3805;
        endcase
    end
    assign _3870 = { _3806,
                     _3815,
                     _3824,
                     _3833,
                     _3842,
                     _3851,
                     _3860,
                     _3869 };
    assign _6152 = _3870 & _6151;
    assign pins_out = _6152;
    assign pins_oe = _3873;
    assign st_running = _3724;
    assign st_in_entry = f_in_fetch;
    assign st_cur_loc = _1511;
    assign st_accepting = _3723;
    assign st_taken = _3721;
    assign st_taken_edge = _3718;
    assign st_viol = _3715;
    assign st_viol_kind = _3712;
    assign st_timestamp = ts_reg;
    assign st_tx_full = _2547;
    assign st_tx_empty = f_tx_empty;
    assign st_rx_data = _3707;
    assign st_rx_empty = _3493;
    assign st_vlog_data = _3491;
    assign st_vlog_empty = _2932;
    assign st_cov_rdata = _2940;
    assign st_irq = _2936;
    assign st_halted_viol = _2869;
    assign st_rx_overflow = _2862;
    assign st_vlog_overflow = _2844;
    assign st_cov_overrun = _2837;
    assign st_host_err = _2818;
    assign st_host_err_cause = _2823;
    assign st_lane_active = _2763;
    assign st_image_valid = f_image_valid;
    assign st_verify_busy = f_sweeping;
    assign st_tx_collision = _2755;
    assign st_drops = _2705;
    assign st_lane_status = _2542;
    assign st_pkt_busy = _283;
    assign st_pkt_rdata = _2396;
    assign st_pkt_cnt = _2390;
    assign st_cnt = _823;
    assign st_crc = _2389;
    assign st_spec_locs = _1584;
    assign ram_rec_addr = _2386;
    assign ram_rec_re = _2369;
    assign ram_rec_we = _2303;
    assign ram_rec_wdata = _2302;
    assign ram_cov_addr = _1580;
    assign ram_cov_re = _1575;
    assign ram_cov_we = _1572;
    assign ram_cov_wdata = _1559;

endmodule
