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
    host_lane1_sync_mask,
    host_lane1_sync,
    host_lane0_sync_mask,
    host_lane0_sync,
    host_match_addr,
    host_rx_pop,
    host_tx_push,
    host_lane0_div_frac,
    host_lane0_stuff_len,
    host_lane0_frame_bits,
    host_lane0_len_max,
    host_lane0_skip,
    host_lane0_len_en,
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
    input [15:0] host_lane1_sync_mask;
    input [15:0] host_lane1_sync;
    input [15:0] host_lane0_sync_mask;
    input [15:0] host_lane0_sync;
    input [7:0] host_match_addr;
    input host_rx_pop;
    input host_tx_push;
    input [7:0] host_lane0_div_frac;
    input [2:0] host_lane0_stuff_len;
    input [15:0] host_lane0_frame_bits;
    input [3:0] host_lane0_len_max;
    input [5:0] host_lane0_skip;
    input host_lane0_len_en;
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
    output [6:0] st_spec_locs;
    output [7:0] ram_rec_addr;
    output ram_rec_re;
    output ram_rec_we;
    output [127:0] ram_rec_wdata;
    output [7:0] ram_cov_addr;
    output ram_cov_re;
    output ram_cov_we;
    output [31:0] ram_cov_wdata;

    wire [11:0] _1477;
    wire _1474;
    wire _1475;
    wire [11:0] _1476;
    wire _1478;
    wire [11:0] _1479;
    wire [11:0] _1480;
    wire [11:0] _1466;
    wire [11:0] _1318;
    wire [11:0] _1315;
    wire [12:0] _1312;
    wire [9:0] _1309;
    wire [12:0] _1310;
    wire [12:0] _1311;
    wire [2:0] _1305;
    reg [2:0] _1285;
    wire [2:0] _1;
    reg [2:0] _1306;
    wire [12:0] _1307;
    wire [12:0] _1292;
    wire [12:0] _1291;
    wire [15:0] _1286;
    wire _1290;
    wire [12:0] _1293;
    wire [12:0] _2;
    reg [12:0] _1302;
    wire _1308;
    wire [12:0] _1313;
    wire [12:0] _1299;
    wire _1314;
    wire [11:0] _1317;
    wire _1297;
    wire [15:0] _1294;
    wire _1295;
    wire _3;
    reg _1298;
    wire [11:0] _1319;
    wire [11:0] _4;
    reg [11:0] _1467;
    wire [11:0] _1322;
    reg [1:0] _1288;
    reg [15:0] _1289;
    wire [15:0] _1320;
    wire _1321;
    wire [11:0] _1324;
    wire [11:0] _5;
    reg [11:0] _1464;
    wire _1468;
    wire _1469;
    wire [11:0] _1470;
    wire [11:0] _1461;
    wire _1471;
    wire [11:0] _1472;
    wire [7:0] _1459;
    wire _1460;
    wire [11:0] _1473;
    wire [7:0] _1457;
    wire [7:0] _1456;
    wire [1:0] _1451;
    wire [1:0] _1450;
    wire _1439;
    wire _1431;
    wire _1440;
    wire _6;
    reg _1449;
    wire [1:0] _1452;
    wire [6:0] _1446;
    wire [8:0] _1453;
    wire [7:0] _1444;
    wire [8:0] _1445;
    wire [8:0] _1454;
    wire _1455;
    wire [7:0] _1458;
    wire [31:0] _1481;
    wire [31:0] _8;
    wire [31:0] _1482;
    wire _1495;
    wire _1493;
    wire _1488;
    wire _1486;
    wire _1485;
    wire _1487;
    wire _1489;
    wire f_host_cov_we;
    wire _1497;
    wire _1496;
    wire _1498;
    wire [7:0] _12;
    reg [7:0] _1502;
    wire [7:0] _14;
    wire [7:0] _1499;
    wire [7:0] _1503;
    wire [127:0] _17;
    wire [7:0] _2272;
    wire [3:0] _2270;
    wire [3:0] _2269;
    wire _2271;
    wire [7:0] _2273;
    wire [7:0] _2267;
    wire [3:0] _2265;
    wire [3:0] _2264;
    wire _2266;
    wire [7:0] _2268;
    wire [7:0] _2262;
    wire [3:0] _2260;
    wire [3:0] _2259;
    wire _2261;
    wire [7:0] _2263;
    wire [7:0] _2257;
    wire [3:0] _2255;
    wire [3:0] _2254;
    wire _2256;
    wire [7:0] _2258;
    wire [7:0] _2252;
    wire [3:0] _2250;
    wire [3:0] _2249;
    wire _2251;
    wire [7:0] _2253;
    wire [7:0] _2247;
    wire [3:0] _2245;
    wire [3:0] _2244;
    wire _2246;
    wire [7:0] _2248;
    wire [7:0] _2242;
    wire [3:0] _2240;
    wire [3:0] _2239;
    wire _2241;
    wire [7:0] _2243;
    wire [7:0] _2237;
    wire [3:0] _2235;
    wire [3:0] _2234;
    wire _2236;
    wire [7:0] _2238;
    wire [7:0] _2232;
    wire [3:0] _2230;
    wire [3:0] _2229;
    wire _2231;
    wire [7:0] _2233;
    wire [7:0] _2227;
    wire [3:0] _2225;
    wire [3:0] _2224;
    wire _2226;
    wire [7:0] _2228;
    wire [7:0] _2222;
    wire [3:0] _2220;
    wire [3:0] _2219;
    wire _2221;
    wire [7:0] _2223;
    wire [7:0] _2217;
    wire [3:0] _2215;
    wire [3:0] _2214;
    wire _2216;
    wire [7:0] _2218;
    wire [7:0] _2212;
    wire [3:0] _2210;
    wire [3:0] _2209;
    wire _2211;
    wire [7:0] _2213;
    wire [7:0] _2207;
    wire [3:0] _2205;
    wire [3:0] _2204;
    wire _2206;
    wire [7:0] _2208;
    wire [7:0] _2202;
    wire [3:0] _2200;
    wire [3:0] _2199;
    wire _2201;
    wire [7:0] _2203;
    wire [7:0] _19;
    wire [7:0] _1521;
    wire [7:0] _20;
    reg [7:0] _1520;
    wire [7:0] _1861;
    wire [7:0] _21;
    reg [7:0] f_pkt_wd1;
    wire [7:0] _2182;
    wire [7:0] _22;
    reg [7:0] f_pkt_wd0;
    reg [7:0] _2197;
    wire [7:0] _2196;
    wire [3:0] _2194;
    wire [3:0] _2193;
    wire _2195;
    wire [7:0] _2198;
    wire [127:0] _2274;
    wire [127:0] _2275;
    wire _2276;
    wire _2330;
    wire _2341;
    wire _2277;
    wire _2342;
    wire [1:0] _2357;
    wire [7:0] _2358;
    wire [7:0] _2355;
    wire [7:0] _27;
    wire [7:0] _2350;
    wire [7:0] _2351;
    wire [7:0] _2356;
    wire [7:0] _2359;
    wire [23:0] _2360;
    wire [7:0] _2387;
    wire [7:0] _31;
    reg [7:0] _2366;
    wire [2:0] _2424;
    wire [2:0] _2425;
    wire [2:0] _2412;
    wire [2:0] _2411;
    wire [2:0] _2413;
    wire [2:0] _2414;
    wire [2:0] _2426;
    wire [2:0] _2428;
    wire [2:0] _2430;
    wire [2:0] _34;
    reg [2:0] _2410;
    wire [7:0] _2475;
    wire [2:0] _2468;
    wire [2:0] _2456;
    wire [2:0] _2457;
    wire [2:0] _2469;
    wire [2:0] _2471;
    wire [2:0] _2473;
    wire [2:0] _35;
    reg [2:0] _2453;
    wire [7:0] _2474;
    wire [15:0] _2476;
    wire [7:0] _2504;
    wire [7:0] _2505;
    wire _2501;
    wire _2502;
    wire _2493;
    wire _2490;
    wire _2491;
    wire _2487;
    wire _2484;
    wire _2485;
    wire _2486;
    wire _2488;
    wire _2492;
    wire _2494;
    wire _2483;
    wire _2495;
    wire _2496;
    wire _2503;
    wire [7:0] _2506;
    wire [7:0] _2508;
    wire [7:0] _37;
    reg [7:0] _2499;
    wire [7:0] _2544;
    wire _2540;
    wire _2541;
    wire _2532;
    wire _2529;
    wire _2530;
    wire _2526;
    wire _2523;
    wire _2524;
    wire _2525;
    wire _2527;
    wire _2531;
    wire _2533;
    wire _2482;
    wire _2521;
    wire _2522;
    wire _2534;
    wire _2535;
    wire _2542;
    wire [7:0] _2545;
    wire [7:0] _2547;
    wire [7:0] _38;
    reg [7:0] _2538;
    wire [7:0] _2604;
    wire _2600;
    wire _2601;
    wire _2594;
    wire _2595;
    wire _2602;
    wire [7:0] _2605;
    wire [7:0] _2607;
    wire [7:0] _39;
    reg [7:0] _2598;
    wire [7:0] _2619;
    wire _2615;
    wire _2616;
    wire _2617;
    wire [7:0] _2620;
    wire [7:0] _2622;
    wire [7:0] _40;
    reg [7:0] _2613;
    wire [7:0] _2635;
    wire _2631;
    wire _2632;
    wire _2633;
    wire [7:0] _2636;
    wire _42;
    wire [7:0] _2638;
    wire [7:0] _43;
    reg [7:0] _2629;
    wire [39:0] _2639;
    wire _2690;
    wire _2652;
    wire _2686;
    wire _2691;
    wire _2693;
    wire _45;
    reg _2689;
    wire [1:0] _2697;
    wire [2:0] _2758;
    wire [2:0] _2760;
    wire [2:0] _50;
    reg [2:0] _2757;
    wire _2753;
    wire [2:0] _2743;
    wire [2:0] _2739;
    wire [2:0] _2740;
    wire [2:0] _2744;
    wire [2:0] _2735;
    wire [2:0] _2734;
    wire [2:0] _2736;
    wire [2:0] _2733;
    wire [2:0] _2737;
    wire [2:0] _2745;
    wire _2728;
    wire _2724;
    wire _2725;
    wire _2726;
    wire _2727;
    wire _2729;
    wire _2730;
    wire _2719;
    wire _2720;
    wire _2721;
    wire _2711;
    wire _2712;
    wire [1:0] _53;
    wire _2709;
    wire _2710;
    wire _2713;
    wire _2722;
    wire _54;
    reg _1443;
    wire _2705;
    wire _2704;
    wire _2706;
    wire _2702;
    wire _56;
    wire _58;
    wire _2701;
    wire _2703;
    wire _2707;
    wire _2699;
    wire _2698;
    wire _2700;
    wire _2708;
    wire _2723;
    wire _2731;
    wire [2:0] _2746;
    wire _2748;
    wire _2749;
    wire _2754;
    wire _2762;
    wire _60;
    wire _2764;
    wire _61;
    reg _2752;
    wire [7:0] _63;
    reg [7:0] _1438;
    wire [7:0] _1435;
    wire _2624;
    wire _2625;
    wire _2765;
    wire _2766;
    wire _64;
    reg _1430;
    wire _66;
    wire _1427;
    wire _2623;
    wire _2626;
    wire _2773;
    wire _2775;
    wire _67;
    reg _2771;
    wire _2610;
    wire _2780;
    wire _2782;
    wire _69;
    reg _2778;
    wire _2783;
    wire f_pkt_drop1;
    wire _71;
    wire _2785;
    wire f_pkt_drop0;
    wire _72;
    wire _2792;
    wire _2790;
    wire _2592;
    wire _2585;
    wire _2593;
    wire _2519;
    wire _2515;
    wire _2520;
    wire _2787;
    wire _73;
    wire _2788;
    wire _2789;
    wire _2791;
    wire _2793;
    wire _2798;
    wire _2800;
    wire _74;
    reg _2796;
    wire _2804;
    wire _2805;
    wire _2810;
    wire _78;
    wire _2812;
    wire _2814;
    wire _79;
    reg _2808;
    wire _2843;
    wire _2845;
    wire _2841;
    wire _2847;
    wire _2848;
    wire _2849;
    wire _2816;
    wire _2850;
    wire _2852;
    wire _80;
    reg _2803;
    wire _2867;
    wire [4:0] _82;
    wire [5:0] _2860;
    wire _2861;
    wire _2862;
    wire _84;
    wire _2863;
    wire [4:0] _2855;
    wire [4:0] _2853;
    wire [4:0] _86;
    wire _2854;
    wire [4:0] _2856;
    wire [5:0] _2857;
    wire _2858;
    wire _2859;
    wire _2864;
    wire _2868;
    wire _2869;
    wire _2870;
    wire [31:0] _89;
    wire [31:0] _2873;
    wire _2871;
    wire _2872;
    wire [31:0] _2874;
    wire _3424;
    wire _3425;
    wire [47:0] _3422;
    reg [47:0] _3426;
    wire _3418;
    wire _3419;
    reg [47:0] _3420;
    wire _3412;
    wire _3413;
    reg [47:0] _3414;
    wire _3406;
    wire _3407;
    reg [47:0] _3408;
    wire _3400;
    wire _3401;
    reg [47:0] _3402;
    wire _3394;
    wire _3395;
    reg [47:0] _3396;
    wire _3388;
    wire _3389;
    reg [47:0] _3390;
    wire [2:0] _2881;
    wire [2:0] _2882;
    wire [2:0] _92;
    reg [2:0] _2879;
    wire _3382;
    wire _3383;
    wire [2:0] _3349;
    wire [28:0] _2890;
    wire [28:0] _2889;
    wire [28:0] _2892;
    wire [28:0] _2893;
    wire [2:0] _2886;
    wire _2888;
    wire [28:0] _2894;
    wire [28:0] _93;
    reg [28:0] ts_hi_m1;
    wire [28:0] _3347;
    wire [2:0] _2912;
    wire _2908;
    wire _2909;
    wire _2906;
    wire _2910;
    wire [2:0] _2913;
    wire _2903;
    wire _2904;
    wire _2901;
    wire _2900;
    wire _2902;
    wire _2905;
    wire [2:0] _2915;
    wire _2896;
    wire [2:0] _2916;
    wire [2:0] _94;
    reg [2:0] _2899;
    wire _3338;
    wire [2:0] _3340;
    wire [2:0] _2933;
    wire _2929;
    wire _2930;
    wire _2927;
    wire _2931;
    wire [2:0] _2934;
    wire _2924;
    wire _2925;
    wire _2922;
    wire _2921;
    wire _2923;
    wire _2926;
    wire [2:0] _2936;
    wire _2917;
    wire [2:0] _2937;
    wire [2:0] _95;
    reg [2:0] _2920;
    wire _3335;
    wire [2:0] _3337;
    wire [2:0] _3341;
    wire [2:0] _2954;
    wire _2950;
    wire _2951;
    wire _2948;
    wire _2952;
    wire [2:0] _2955;
    wire _2945;
    wire _2946;
    wire _2943;
    wire _2942;
    wire _2944;
    wire _2947;
    wire [2:0] _2957;
    wire _2938;
    wire [2:0] _2958;
    wire [2:0] _96;
    reg [2:0] _2941;
    wire _3331;
    wire [2:0] _3333;
    wire [2:0] _2975;
    wire _2971;
    wire _2972;
    wire _2969;
    wire _2973;
    wire [2:0] _2976;
    wire _2966;
    wire _2967;
    wire _2964;
    wire _2963;
    wire _2965;
    wire _2968;
    wire [2:0] _2978;
    wire _2959;
    wire [2:0] _2979;
    wire [2:0] _97;
    reg [2:0] _2962;
    wire _3328;
    wire [2:0] _3330;
    wire [2:0] _3334;
    wire [2:0] _3342;
    wire [2:0] _2996;
    wire _2992;
    wire _2993;
    wire _2990;
    wire _2994;
    wire [2:0] _2997;
    wire _2987;
    wire _2988;
    wire _2985;
    wire _2984;
    wire _2986;
    wire _2989;
    wire [2:0] _2999;
    wire _2980;
    wire [2:0] _3000;
    wire [2:0] _98;
    reg [2:0] _2983;
    wire _3323;
    wire [2:0] _3325;
    wire [2:0] _3017;
    wire _3013;
    wire _3014;
    wire _3011;
    wire _3015;
    wire [2:0] _3018;
    wire _3008;
    wire _3009;
    wire _3006;
    wire _3005;
    wire _3007;
    wire _3010;
    wire [2:0] _3020;
    wire _3001;
    wire [2:0] _3021;
    wire [2:0] _99;
    reg [2:0] _3004;
    wire _3320;
    wire [2:0] _3322;
    wire [2:0] _3326;
    wire [2:0] _3038;
    wire _3034;
    wire _3035;
    wire _3032;
    wire _3036;
    wire [2:0] _3039;
    wire _3029;
    wire _3030;
    wire _3027;
    wire _3026;
    wire _3028;
    wire _3031;
    wire [2:0] _3041;
    wire _3022;
    wire [2:0] _3042;
    wire [2:0] _100;
    reg [2:0] _3025;
    wire _3316;
    wire [2:0] _3318;
    wire [2:0] _3059;
    wire _3055;
    wire _3056;
    wire _3053;
    wire _3057;
    wire [2:0] _3060;
    wire _3050;
    wire _3051;
    wire _3048;
    wire _3047;
    wire _3049;
    wire _3052;
    wire [2:0] _3062;
    wire _3043;
    wire [2:0] _3063;
    wire [2:0] _101;
    reg [2:0] _3046;
    wire _3313;
    wire [2:0] _3315;
    wire [2:0] _3319;
    wire [2:0] _3327;
    wire [2:0] _3343;
    wire _3308;
    wire _3307;
    wire _3309;
    wire _3305;
    wire _3304;
    wire _3306;
    wire _3310;
    wire _3301;
    wire _3300;
    wire _3302;
    wire _3298;
    wire _3297;
    wire _3299;
    wire _3303;
    wire _3311;
    wire [2:0] _3344;
    wire [2:0] _3081;
    wire _3077;
    wire _3078;
    wire _3075;
    wire _3079;
    wire [2:0] _3082;
    wire _3072;
    wire _3073;
    wire _3071;
    wire _3074;
    wire [2:0] _3084;
    wire _3065;
    wire [2:0] _3070;
    wire _3064;
    wire [2:0] _3085;
    wire [2:0] _102;
    reg [2:0] _3068;
    wire _3286;
    wire _3285;
    wire _3287;
    wire [2:0] _3289;
    wire [2:0] _3103;
    wire _3099;
    wire _3100;
    wire _3097;
    wire _3101;
    wire [2:0] _3104;
    wire _3094;
    wire _3095;
    wire _3093;
    wire _3096;
    wire [2:0] _3106;
    wire _3087;
    wire [2:0] _3092;
    wire _3086;
    wire [2:0] _3107;
    wire [2:0] _103;
    reg [2:0] _3090;
    wire _3281;
    wire _3280;
    wire _3282;
    wire [2:0] _3284;
    wire _3290;
    wire [2:0] _3291;
    wire [2:0] _3125;
    wire _3121;
    wire _3122;
    wire _3119;
    wire _3123;
    wire [2:0] _3126;
    wire _3116;
    wire _3117;
    wire _3115;
    wire _3118;
    wire [2:0] _3128;
    wire _3109;
    wire [2:0] _3114;
    wire _3108;
    wire [2:0] _3129;
    wire [2:0] _104;
    reg [2:0] _3112;
    wire _3274;
    wire _3273;
    wire _3275;
    wire [2:0] _3277;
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
    wire [2:0] _105;
    reg [2:0] _3134;
    wire _3269;
    wire _3268;
    wire _3270;
    wire [2:0] _3272;
    wire _3278;
    wire [2:0] _3279;
    wire _3292;
    wire [2:0] _3293;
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
    wire [2:0] _106;
    reg [2:0] _3156;
    wire _3260;
    wire _3259;
    wire _3261;
    wire [2:0] _3263;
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
    wire [2:0] _107;
    reg [2:0] _3178;
    wire _3255;
    wire _3254;
    wire _3256;
    wire [2:0] _3258;
    wire _3264;
    wire [2:0] _3265;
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
    wire [2:0] _108;
    reg [2:0] _3200;
    wire _3248;
    wire _3247;
    wire _3249;
    wire [2:0] _3251;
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
    wire [2:0] _109;
    reg [2:0] _3222;
    wire _3243;
    wire _3242;
    wire _3244;
    wire [2:0] _3246;
    wire _3252;
    wire [2:0] _3253;
    wire _3266;
    wire [2:0] _3267;
    wire _3294;
    wire [2:0] _3295;
    wire [2:0] _3296;
    wire [2:0] _3345;
    wire [2:0] _3240;
    wire _3346;
    wire [28:0] _3348;
    wire [31:0] _3350;
    wire [47:0] _3354;
    reg [47:0] _3357;
    wire [47:0] _110;
    reg [47:0] _3384;
    wire [2:0] _3377;
    wire [3:0] _3367;
    wire [3:0] _3365;
    wire [3:0] _3368;
    wire _2609;
    wire _2875;
    reg _3360;
    wire _111;
    wire _2876;
    wire _3363;
    wire [3:0] _3369;
    reg [3:0] _3372;
    wire [3:0] _112;
    wire _2866;
    wire _3361;
    wire _114;
    wire _3362;
    wire [2:0] _3378;
    wire [2:0] _115;
    reg [2:0] _3375;
    reg [47:0] _3427;
    wire [4:0] _3634;
    wire _3635;
    wire _3636;
    reg [7:0] _3637;
    wire [4:0] _3628;
    wire _3629;
    wire _3630;
    reg [7:0] _3631;
    wire [4:0] _3622;
    wire _3623;
    wire _3624;
    reg [7:0] _3625;
    wire [4:0] _3616;
    wire _3617;
    wire _3618;
    reg [7:0] _3619;
    wire [4:0] _3610;
    wire _3611;
    wire _3612;
    reg [7:0] _3613;
    wire [4:0] _3604;
    wire _3605;
    wire _3606;
    reg [7:0] _3607;
    wire [4:0] _3598;
    wire _3599;
    wire _3600;
    reg [7:0] _3601;
    wire [4:0] _3592;
    wire _3593;
    wire _3594;
    reg [7:0] _3595;
    wire [4:0] _3586;
    wire _3587;
    wire _3588;
    reg [7:0] _3589;
    wire [4:0] _3580;
    wire _3581;
    wire _3582;
    reg [7:0] _3583;
    wire [4:0] _3574;
    wire _3575;
    wire _3576;
    reg [7:0] _3577;
    wire [4:0] _3568;
    wire _3569;
    wire _3570;
    reg [7:0] _3571;
    wire [4:0] _3562;
    wire _3563;
    wire _3564;
    reg [7:0] _3565;
    wire [4:0] _3556;
    wire _3557;
    wire _3558;
    reg [7:0] _3559;
    wire [4:0] _3550;
    wire _3551;
    wire _3552;
    reg [7:0] _3553;
    wire [4:0] _3544;
    wire _3545;
    wire _3546;
    reg [7:0] _3547;
    wire [4:0] _3538;
    wire _3539;
    wire _3540;
    reg [7:0] _3541;
    wire [4:0] _3532;
    wire _3533;
    wire _3534;
    reg [7:0] _3535;
    wire [4:0] _3526;
    wire _3527;
    wire _3528;
    reg [7:0] _3529;
    wire [4:0] _3520;
    wire _3521;
    wire _3522;
    reg [7:0] _3523;
    wire [4:0] _3514;
    wire _3515;
    wire _3516;
    reg [7:0] _3517;
    wire [4:0] _3508;
    wire _3509;
    wire _3510;
    reg [7:0] _3511;
    wire [4:0] _3502;
    wire _3503;
    wire _3504;
    reg [7:0] _3505;
    wire [4:0] _3496;
    wire _3497;
    wire _3498;
    reg [7:0] _3499;
    wire [4:0] _3490;
    wire _3491;
    wire _3492;
    reg [7:0] _3493;
    wire [4:0] _3484;
    wire _3485;
    wire _3486;
    reg [7:0] _3487;
    wire [4:0] _3478;
    wire _3479;
    wire _3480;
    reg [7:0] _3481;
    wire [4:0] _3472;
    wire _3473;
    wire _3474;
    reg [7:0] _3475;
    wire [4:0] _3466;
    wire _3467;
    wire _3468;
    reg [7:0] _3469;
    wire [4:0] _3460;
    wire _3461;
    wire _3462;
    reg [7:0] _3463;
    wire _3455;
    wire _3456;
    reg [7:0] _3457;
    wire [4:0] _3436;
    wire [4:0] _3437;
    wire [4:0] _118;
    reg [4:0] _3434;
    wire _3449;
    wire _3450;
    reg [7:0] _3451;
    wire [4:0] _3444;
    wire [4:0] _3445;
    wire [4:0] _119;
    reg [4:0] _3442;
    reg [7:0] _3638;
    wire [31:0] _3639;
    wire [31:0] _3640;
    wire [31:0] _123;
    reg [31:0] ts_reg;
    wire [1:0] _3642;
    wire [1:0] _3351;
    wire [1:0] _3353;
    reg [1:0] _3643;
    reg _3646;
    reg [1:0] _3649;
    reg _3652;
    wire _3653;
    wire _3654;
    wire _3655;
    wire [7:0] _3796;
    wire [7:0] _3797;
    wire [7:0] _3677;
    wire [7:0] _3675;
    wire [7:0] _3674;
    wire [7:0] _3673;
    wire [7:0] _3672;
    reg [7:0] _3676;
    wire [7:0] _3678;
    wire [7:0] _3679;
    wire [7:0] _3670;
    wire [7:0] _3671;
    wire [7:0] _3680;
    wire [7:0] _3714;
    wire [7:0] _3715;
    wire [7:0] _3717;
    wire [7:0] _3719;
    wire [7:0] _133;
    reg [7:0] f_poe;
    wire [7:0] _3798;
    wire [7:0] _136;
    wire [7:0] _5722;
    wire _3793;
    wire _3792;
    wire _3790;
    wire _3791;
    wire _3789;
    wire _3788;
    wire _3787;
    wire [2:0] _3786;
    reg _3794;
    wire _3784;
    wire _3783;
    wire _3781;
    wire _3782;
    wire _3780;
    wire _3779;
    wire _3778;
    wire [2:0] _3777;
    reg _3785;
    wire _3775;
    wire _3774;
    wire _3772;
    wire _3773;
    wire _3771;
    wire _3770;
    wire _3769;
    wire [2:0] _3768;
    reg _3776;
    wire _3766;
    wire _3765;
    wire _3763;
    wire _3764;
    wire _3762;
    wire _3761;
    wire _3760;
    wire [2:0] _3759;
    reg _3767;
    wire _3757;
    wire _3756;
    wire _3754;
    wire _3755;
    wire _3753;
    wire _3752;
    wire _3751;
    wire [2:0] _3750;
    reg _3758;
    wire _3748;
    wire _3747;
    wire _3745;
    wire _3746;
    wire _3744;
    wire _3743;
    wire _3742;
    wire [2:0] _3741;
    reg _3749;
    wire _3739;
    wire _3738;
    wire _3736;
    wire _3737;
    wire _3735;
    wire _3734;
    wire _3733;
    wire [2:0] _3732;
    reg _3740;
    wire _3730;
    wire _3729;
    wire _3727;
    wire _3728;
    wire _3726;
    wire _3725;
    wire [2:0] _5714;
    wire _5711;
    wire [1:0] _5712;
    wire [3:0] _5713;
    wire [6:0] _5715;
    wire [7:0] _5716;
    wire [7:0] _5717;
    wire _3711;
    wire _3710;
    wire _3709;
    wire _3707;
    wire _3708;
    wire _3705;
    wire _3706;
    wire _3702;
    wire _3703;
    wire _3704;
    wire _3699;
    wire _3700;
    wire _3701;
    wire _3696;
    wire _3695;
    wire _3697;
    wire _3694;
    wire _3698;
    wire [7:0] _3712;
    wire _3681;
    wire _3687;
    wire [7:0] _3713;
    wire [7:0] _5709;
    wire [7:0] _5705;
    wire [7:0] _5703;
    wire [7:0] _5702;
    wire [7:0] _5701;
    wire [7:0] _5700;
    reg [7:0] _5704;
    wire [7:0] _5706;
    wire [7:0] _5707;
    wire [7:0] _3668;
    wire [7:0] _3666;
    wire [7:0] _3665;
    wire [7:0] _3664;
    wire [7:0] _3663;
    reg [7:0] _3667;
    wire [7:0] _3669;
    wire [7:0] _5698;
    wire [7:0] _5699;
    wire [7:0] _5708;
    wire [7:0] _5710;
    wire [7:0] _5718;
    wire _3657;
    wire _3658;
    wire _3659;
    wire [7:0] _5719;
    wire [6:0] _2716;
    wire _2717;
    wire [6:0] _2714;
    wire _2715;
    wire _2718;
    wire [31:0] _138;
    wire [31:0] _5691;
    wire [31:0] _3910;
    wire [30:0] _3908;
    wire [31:0] _3909;
    wire [31:0] _3911;
    wire [30:0] _3905;
    wire [31:0] _3906;
    wire [30:0] _3898;
    wire [31:0] _3899;
    wire [31:0] _3901;
    wire [30:0] _3895;
    wire [31:0] _3896;
    wire [30:0] _3888;
    wire [31:0] _3889;
    wire [31:0] _3891;
    wire [30:0] _3885;
    wire [31:0] _3886;
    wire [30:0] _3878;
    wire [31:0] _3879;
    wire [31:0] _3881;
    wire [30:0] _3875;
    wire [31:0] _3876;
    wire [30:0] _3868;
    wire [31:0] _3869;
    wire [31:0] _3871;
    wire [30:0] _3865;
    wire [31:0] _3866;
    wire [30:0] _3858;
    wire [31:0] _3859;
    wire [31:0] _3861;
    wire [30:0] _3855;
    wire [31:0] _3856;
    wire [30:0] _3848;
    wire [31:0] _3849;
    wire [31:0] _3851;
    wire [30:0] _3845;
    wire [31:0] _3846;
    wire [30:0] _3838;
    wire [31:0] _3839;
    wire [31:0] _3841;
    wire [30:0] _3835;
    wire [31:0] _3836;
    wire [7:0] _3829;
    wire [7:0] _3828;
    wire [7:0] _3827;
    wire [7:0] _3826;
    wire [7:0] _3825;
    wire [7:0] _3824;
    wire [7:0] _3823;
    wire [7:0] _3822;
    wire [7:0] _3821;
    wire [7:0] _3820;
    wire [7:0] _3819;
    wire [7:0] _3818;
    wire [7:0] _3817;
    wire [7:0] _3816;
    wire [7:0] _3815;
    wire [7:0] _3814;
    wire [12:0] _3811;
    wire [12:0] _3812;
    wire [3:0] _3813;
    reg [7:0] _3830;
    wire [23:0] _3810;
    wire [31:0] _3831;
    wire _3808;
    wire _3809;
    wire [31:0] _3913;
    wire [31:0] _3806;
    wire [31:0] _3914;
    wire [31:0] _139;
    reg [31:0] _3804;
    wire [31:0] _3832;
    wire _3833;
    wire [31:0] _3842;
    wire _3843;
    wire [31:0] _3852;
    wire _3853;
    wire [31:0] _3862;
    wire _3863;
    wire [31:0] _3872;
    wire _3873;
    wire [31:0] _3882;
    wire _3883;
    wire [31:0] _3892;
    wire _3893;
    wire [31:0] _3902;
    wire _3903;
    wire [31:0] _3912;
    wire [31:0] _5692;
    wire f_sw_match;
    wire _5694;
    wire _5696;
    wire _5685;
    wire _5686;
    wire _5688;
    wire _5690;
    wire [12:0] _3918;
    wire [12:0] _3916;
    wire [12:0] _3919;
    wire [12:0] _140;
    reg [12:0] f_sw_cnt;
    wire f_sw_last;
    wire _5681;
    wire _142;
    wire _5675;
    wire _5676;
    wire _5677;
    wire _5678;
    wire _5683;
    wire _3800;
    wire [1:0] _5667;
    wire [1:0] _5663;
    wire [1:0] _2842;
    wire _5654;
    wire [1:0] _5656;
    wire _5653;
    wire [1:0] _5658;
    wire _5652;
    wire [1:0] _5660;
    wire [1:0] _5661;
    wire [7:0] _1421;
    wire _1423;
    wire _1414;
    wire [15:0] _1409;
    wire _1410;
    wire _1411;
    wire _1408;
    wire _1412;
    wire _1415;
    wire [3:0] _1405;
    wire _1407;
    wire _1416;
    wire _1403;
    wire _1399;
    wire _1400;
    wire _1397;
    wire _1401;
    wire _1404;
    wire _1395;
    wire [15:0] _1390;
    wire _1391;
    wire _1388;
    wire _1392;
    wire _1386;
    wire _1393;
    wire _1396;
    wire [1:0] _1385;
    reg _1417;
    wire _1384;
    wire _1418;
    wire _1377;
    wire _1376;
    wire _1378;
    wire _1379;
    wire _1380;
    wire [3:0] _1374;
    reg _1381;
    wire _1382;
    wire [15:0] _1369;
    wire _1371;
    wire [16:0] _1364;
    wire [15:0] _1360;
    wire [16:0] _1361;
    wire [16:0] _1362;
    reg [16:0] _1365;
    wire _1366;
    wire _1367;
    wire [15:0] _1356;
    wire _1358;
    wire [13:0] _1348;
    wire [16:0] _1349;
    wire [15:0] _1346;
    wire [16:0] _1347;
    wire [16:0] _1350;
    reg [16:0] _1353;
    wire [16:0] _1345;
    wire _1354;
    wire _1355;
    wire _1359;
    wire _1368;
    wire [1:0] _1287;
    reg [15:0] _1342;
    wire _1344;
    wire _1372;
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
    wire _1373;
    wire _1383;
    wire _1419;
    wire _1420;
    wire _1424;
    wire f_fire3;
    wire [7:0] _912;
    wire _914;
    wire _900;
    wire _896;
    wire _897;
    wire _894;
    wire _898;
    wire _901;
    wire [3:0] _891;
    wire _893;
    wire _902;
    wire _886;
    wire _882;
    wire _883;
    wire _880;
    wire _884;
    wire _887;
    wire _878;
    wire [15:0] _873;
    wire _874;
    wire _868;
    wire _875;
    wire _866;
    wire _876;
    wire _879;
    wire [1:0] _865;
    reg _903;
    wire _864;
    wire _904;
    wire _786;
    wire _785;
    wire _787;
    wire _791;
    wire _792;
    wire [3:0] _783;
    reg _856;
    wire _857;
    wire [15:0] _778;
    wire _780;
    wire [15:0] _769;
    wire [16:0] _770;
    wire [16:0] _771;
    reg [16:0] _774;
    wire _775;
    wire _776;
    wire [15:0] _765;
    wire _767;
    wire [16:0] _758;
    wire [15:0] _518;
    wire [16:0] _519;
    wire [16:0] _759;
    reg [16:0] _762;
    wire [16:0] _494;
    wire _763;
    wire _764;
    wire _768;
    wire _777;
    wire [1:0] _480;
    reg [15:0] _490;
    wire _492;
    wire _781;
    wire [7:0] _474;
    wire _476;
    wire _477;
    wire _465;
    wire _478;
    wire [7:0] _458;
    wire [7:0] _456;
    wire [7:0] _457;
    wire [7:0] _459;
    wire _461;
    wire [127:0] _436;
    wire [2:0] _5637;
    wire [5:0] _1433;
    wire [5:0] _144;
    wire [5:0] _3936;
    wire [5:0] _146;
    wire [5:0] _3923;
    wire [5:0] _147;
    reg [5:0] _3922;
    wire _3926;
    wire [5:0] _3927;
    wire [5:0] _3928;
    wire [5:0] _3937;
    wire _3924;
    wire [5:0] _3938;
    wire [5:0] _3939;
    wire [5:0] _148;
    reg [5:0] _1434;
    wire [5:0] _3932;
    wire [5:0] _3931;
    wire [5:0] _3930;
    wire [5:0] _3929;
    reg [5:0] _3933;
    wire _3934;
    wire _3935;
    wire [2:0] _5633;
    wire _5628;
    wire [2:0] _5630;
    wire [7:0] _2833;
    wire _2835;
    wire _2836;
    wire _2831;
    wire _2832;
    wire f_unexp_now;
    wire _3943;
    wire _3944;
    wire _3946;
    wire _3947;
    wire _3942;
    wire _3940;
    wire _3948;
    wire _149;
    reg _2828;
    wire _2829;
    wire [15:0] _5622;
    wire [15:0] _5618;
    wire [15:0] _5619;
    wire _5615;
    wire _5616;
    wire _5617;
    wire [15:0] _5620;
    wire [2:0] _5513;
    wire [2:0] _5511;
    wire [2:0] _5510;
    wire [2:0] _5509;
    wire [2:0] _5508;
    wire [7:0] _1230;
    wire _1232;
    wire _1223;
    wire _1219;
    wire _1220;
    wire _1217;
    wire _1221;
    wire _1224;
    wire [3:0] _1214;
    wire _1216;
    wire _1225;
    wire _1212;
    wire _1208;
    wire _1209;
    wire _1206;
    wire _1210;
    wire _1213;
    wire _1204;
    wire [15:0] _1199;
    wire _1200;
    wire _1194;
    wire _1201;
    wire _1192;
    wire _1202;
    wire _1205;
    wire [1:0] _1191;
    reg _1226;
    wire _1190;
    wire _1227;
    wire _1183;
    wire _1182;
    wire _1184;
    wire _1185;
    wire _1186;
    wire [3:0] _1180;
    reg _1187;
    wire _1188;
    wire [15:0] _1175;
    wire _1177;
    wire [15:0] _1166;
    wire [16:0] _1167;
    wire [16:0] _1168;
    reg [16:0] _1171;
    wire _1172;
    wire _1173;
    wire [15:0] _1162;
    wire _1164;
    wire [16:0] _1155;
    wire [15:0] _1113;
    wire [16:0] _1114;
    wire [16:0] _1156;
    reg [16:0] _1159;
    wire [16:0] _1111;
    wire _1160;
    wire _1161;
    wire _1165;
    wire _1174;
    wire [1:0] _1107;
    reg [15:0] _1108;
    wire _1110;
    wire _1178;
    wire [7:0] _1101;
    wire _1103;
    wire _1104;
    wire _1100;
    wire _1105;
    wire [7:0] _1094;
    wire [7:0] _1092;
    wire [7:0] _1093;
    wire [7:0] _1095;
    wire _1097;
    wire _1098;
    wire _1106;
    wire _1179;
    wire _1189;
    wire _1228;
    wire _1229;
    wire _1233;
    wire f_fire2;
    wire [1:0] _1237;
    wire [1:0] f_policy;
    wire _946;
    wire [7:0] f_chgmask3;
    wire f_valid3;
    wire [7:0] _936;
    wire [7:0] f_chgmask2;
    wire f_valid2;
    wire [7:0] _930;
    wire [7:0] _924;
    wire [7:0] f_chgmask0;
    wire [7:0] _918;
    wire [7:0] f_watch;
    wire [7:0] _919;
    wire [7:0] _925;
    wire [7:0] _931;
    wire [7:0] f_relevant;
    wire [7:0] _938;
    wire _940;
    wire _941;
    wire f_amb_now;
    wire _943;
    wire _947;
    wire [7:0] _910;
    wire [7:0] _3953;
    wire [7:0] _3954;
    wire _3950;
    wire [7:0] _3952;
    wire _3949;
    wire [7:0] _3955;
    wire [7:0] _3957;
    wire [7:0] _150;
    reg [7:0] _909;
    wire [7:0] f_multi_eff;
    wire [7:0] _1087;
    wire _1089;
    wire _1080;
    wire _1076;
    wire _1077;
    wire _1074;
    wire _1078;
    wire _1081;
    wire [15:0] _889;
    wire _3962;
    wire _3961;
    wire _3963;
    wire _3960;
    wire _3964;
    wire _3959;
    wire _3965;
    wire [14:0] _3958;
    wire [15:0] _3966;
    wire [15:0] _151;
    reg [15:0] _890;
    wire [3:0] _1071;
    wire _1073;
    wire _1082;
    wire _1069;
    wire _1065;
    wire _1066;
    wire _1063;
    wire _1067;
    wire _1070;
    wire _1061;
    wire [15:0] _1056;
    wire _1057;
    wire _1051;
    wire _1058;
    wire _1049;
    wire _1059;
    wire _1062;
    wire [1:0] _1048;
    reg _1083;
    wire [1:0] _153;
    wire [1:0] _3967;
    wire [1:0] _154;
    reg [1:0] _861;
    wire _863;
    wire _1047;
    wire _1084;
    wire _3971;
    wire _3969;
    wire _3972;
    wire _3974;
    wire _3976;
    wire _155;
    reg _855;
    wire [15:0] _3983;
    wire [15:0] _3984;
    wire _3986;
    wire _3977;
    wire _3987;
    wire _3989;
    wire _3990;
    wire _3991;
    wire _3992;
    wire _3994;
    wire _3996;
    wire _156;
    reg _852;
    wire [15:0] _158;
    wire [15:0] _160;
    wire [15:0] _4034;
    wire [15:0] _4035;
    wire [15:0] _4036;
    wire _4038;
    wire _4009;
    wire _4010;
    wire _4012;
    wire _4013;
    wire _4014;
    wire _4015;
    wire _4017;
    wire _161;
    reg g_crc_bad;
    wire _4011;
    wire _4028;
    wire [5:0] _4026;
    wire _4027;
    wire _4029;
    wire _4030;
    wire _4031;
    wire _4032;
    wire _4033;
    wire _4021;
    wire _4019;
    wire _4018;
    wire _4020;
    wire _4022;
    wire _162;
    reg g_resid_chk;
    wire _4039;
    wire _4041;
    wire _4043;
    wire _163;
    reg _849;
    wire _4047;
    wire _4045;
    wire _4048;
    wire _4050;
    wire _4052;
    wire _164;
    reg _841;
    wire [15:0] _4059;
    wire [15:0] _4060;
    wire _4062;
    wire _4053;
    wire _4063;
    wire _4065;
    wire _4066;
    wire _4067;
    wire _4068;
    wire _4070;
    wire _4072;
    wire _165;
    reg _838;
    wire [15:0] _167;
    wire [15:0] _169;
    wire [15:0] _4110;
    wire [15:0] _4111;
    wire [15:0] _4112;
    wire _4114;
    wire _4085;
    wire _4086;
    wire _4088;
    wire _4089;
    wire _4090;
    wire _4091;
    wire _4093;
    wire _170;
    reg g_crc_bad_0;
    wire _4087;
    wire _4104;
    wire _4103;
    wire _4105;
    wire _4106;
    wire _4107;
    wire _4108;
    wire _4109;
    wire _4097;
    wire _4095;
    wire _4094;
    wire _4096;
    wire _4098;
    wire _171;
    reg g_resid_chk_0;
    wire _4115;
    wire _4117;
    wire _4119;
    wire _172;
    reg _835;
    wire [7:0] _174;
    wire [6:0] _826;
    wire [6:0] _825;
    wire _827;
    wire _823;
    wire _821;
    wire _819;
    wire _817;
    wire _815;
    wire _813;
    wire _811;
    wire _810;
    wire _812;
    wire _814;
    wire _816;
    wire _818;
    wire _820;
    wire _822;
    wire f_flag6;
    wire [5:0] _808;
    wire [5:0] _4132;
    wire [5:0] _4130;
    wire [5:0] _4133;
    wire _3429;
    wire _3438;
    wire _176;
    wire _3439;
    wire _3430;
    wire _4126;
    wire _4122;
    wire _4120;
    wire _4121;
    wire _4123;
    wire _4127;
    wire f_rx_push;
    wire _3431;
    wire _4128;
    wire [5:0] _4134;
    reg [5:0] _4137;
    wire [5:0] _178;
    wire _809;
    wire _805;
    wire [6:0] _4357;
    wire [7:0] _4358;
    wire _4355;
    wire _4354;
    wire _4353;
    wire _4352;
    wire _4351;
    wire _4350;
    wire _4349;
    wire _4348;
    wire [7:0] _4356;
    wire [7:0] _4347;
    reg [7:0] _4359;
    wire [7:0] _4360;
    wire [7:0] _179;
    reg [7:0] _800;
    wire _801;
    wire [7:0] _4371;
    wire [7:0] _4370;
    wire [7:0] _4369;
    wire [1:0] _4366;
    wire [1:0] _4364;
    wire [1:0] _4363;
    wire [1:0] _4362;
    wire [1:0] _4361;
    reg [1:0] _4365;
    wire [1:0] _4367;
    reg [7:0] _4372;
    wire [7:0] _4373;
    wire [7:0] _180;
    reg [7:0] _795;
    wire _797;
    wire f_tx_head_mark;
    wire [5:0] _5492;
    wire [5:0] _5490;
    wire [5:0] _5493;
    wire _2481;
    wire _4149;
    wire _4146;
    wire _182;
    wire _4147;
    wire _2477;
    wire _2478;
    wire _2121;
    wire [2:0] _2115;
    wire _2110;
    wire g_tx_bit;
    wire _2111;
    wire _2112;
    wire _2113;
    wire [2:0] _2116;
    wire _2118;
    wire _2119;
    wire _2084;
    wire _2120;
    wire _2122;
    reg _2125;
    wire _2080;
    wire [5:0] _2071;
    wire _2072;
    wire _2073;
    wire [9:0] _2067;
    wire _2069;
    wire _2070;
    wire _2074;
    wire _5479;
    wire _5480;
    wire _5481;
    wire [1:0] _5484;
    wire _5472;
    wire _5473;
    wire _5474;
    wire _5475;
    wire [1:0] _5477;
    wire [2:0] _5458;
    wire [2:0] _5455;
    wire _5451;
    wire _5449;
    wire _5450;
    wire _5452;
    wire [2:0] _5456;
    wire _5447;
    wire [2:0] _5459;
    wire _5460;
    wire [2:0] _5441;
    wire _5437;
    wire _5435;
    wire _5436;
    wire _5438;
    wire [2:0] _5442;
    wire _5433;
    wire [2:0] _5444;
    wire _5445;
    wire _5461;
    wire _5462;
    wire _5463;
    wire _5429;
    wire _5427;
    wire _5430;
    wire [15:0] _5422;
    wire _5423;
    wire _5420;
    wire _5424;
    wire _5418;
    wire _5419;
    wire _5425;
    wire _5431;
    wire _5464;
    wire [1:0] _5466;
    wire [1:0] _5468;
    wire [1:0] _5414;
    wire _5408;
    wire [1:0] _5410;
    wire [1:0] _5412;
    wire [1:0] _5415;
    wire _4404;
    wire _4405;
    wire _183;
    reg _4376;
    wire _4417;
    wire _4415;
    wire _4416;
    reg _4418;
    wire _4419;
    wire _4420;
    wire _4412;
    wire _4409;
    wire _4406;
    wire _4407;
    wire _4410;
    wire _4411;
    wire _4413;
    wire _4421;
    wire _4423;
    wire _4425;
    wire _4427;
    wire _4429;
    wire _184;
    reg f_lane0_out;
    wire _2405;
    wire _2406;
    wire _2019;
    wire _2016;
    wire [13:0] _2007;
    wire [15:0] _2008;
    wire [14:0] _2004;
    wire [15:0] _2005;
    wire [15:0] _2009;
    wire [14:0] _2001;
    wire [15:0] _2002;
    wire _1999;
    wire [15:0] _2010;
    reg [15:0] _2013;
    wire _2014;
    wire _1998;
    wire _2015;
    wire _1990;
    wire [17:0] _1967;
    wire [18:0] _1963;
    wire [18:0] _1961;
    reg [18:0] _1964;
    wire _1965;
    wire _1966;
    wire [18:0] _1968;
    wire [17:0] _1959;
    wire _1957;
    wire _1958;
    wire [18:0] _1960;
    wire _1969;
    wire [17:0] _1954;
    wire _1949;
    wire _1948;
    wire _1950;
    wire [16:0] _1944;
    wire _1937;
    wire [1:0] _1938;
    wire [3:0] _1939;
    wire [7:0] _1940;
    wire [15:0] _1941;
    wire [16:0] _1942;
    wire [16:0] _1935;
    wire [16:0] _1943;
    wire _1928;
    wire _5400;
    wire _5397;
    wire _5398;
    wire _5399;
    wire _1993;
    wire _1994;
    wire [15:0] _1934;
    wire [15:0] _5383;
    wire [15:0] _5384;
    wire [15:0] _5385;
    wire [15:0] _5387;
    wire [15:0] _5389;
    wire _4461;
    wire [16:0] _4453;
    reg [16:0] _4456;
    wire [16:0] _4448;
    wire [16:0] _4447;
    wire [16:0] _4449;
    reg [16:0] _4452;
    wire [7:0] _186;
    wire [8:0] _4465;
    wire [7:0] _4467;
    wire [7:0] _4468;
    wire [7:0] _4469;
    wire [7:0] _4471;
    wire [7:0] _187;
    reg [7:0] _4438;
    wire [8:0] _4464;
    wire [8:0] _4466;
    wire _4472;
    wire _4473;
    wire _4474;
    wire _4476;
    wire _188;
    reg g_extra;
    wire [16:0] _4457;
    wire [16:0] _4443;
    wire _4458;
    wire _4441;
    wire _4440;
    wire _4442;
    wire _4459;
    wire _4462;
    wire _4439;
    wire _4463;
    wire [15:0] _5391;
    wire _4434;
    wire _5380;
    wire _5373;
    wire _2663;
    wire _2656;
    wire [2:0] _190;
    wire [2:0] _5362;
    wire [2:0] _5363;
    wire [2:0] _5358;
    wire _5354;
    wire _5352;
    wire _5353;
    wire _5355;
    wire [2:0] _5359;
    wire _5350;
    wire [2:0] _5364;
    wire [2:0] _5365;
    wire [2:0] _5344;
    wire [2:0] _5345;
    wire [2:0] _5340;
    wire _5336;
    wire _5334;
    wire _5335;
    wire _5337;
    wire [2:0] _5341;
    wire _5332;
    wire [2:0] _5346;
    wire [7:0] _4492;
    wire [7:0] _4493;
    wire [7:0] _191;
    reg [7:0] g_lim;
    wire [15:0] _2063;
    wire [15:0] _193;
    wire [14:0] _4057;
    wire [15:0] _4058;
    wire [15:0] _4494;
    wire [15:0] _4495;
    wire [15:0] _4496;
    wire [15:0] _4498;
    wire [15:0] _194;
    reg [15:0] g_sr;
    wire [3:0] _4484;
    wire [3:0] _196;
    wire _4485;
    wire [3:0] _4486;
    wire [7:0] _4488;
    wire [5:0] _198;
    wire [7:0] _4482;
    wire [7:0] _4489;
    wire [15:0] _4490;
    wire _4491;
    wire _4519;
    wire [5:0] _4505;
    wire _4506;
    wire [9:0] _4501;
    wire _4503;
    wire _4499;
    wire _200;
    wire _4500;
    wire _4504;
    wire _4507;
    wire _4509;
    wire _4510;
    wire _4511;
    wire _4512;
    wire _4513;
    wire _4515;
    wire _4517;
    wire _201;
    reg g_len_cap;
    wire _4520;
    wire _4522;
    wire _202;
    reg g_len_known;
    wire [15:0] _2064;
    wire [15:0] _5324;
    wire [15:0] _5325;
    wire [15:0] _5326;
    wire _5299;
    wire _4400;
    wire _4399;
    wire _4398;
    wire _4397;
    wire _4396;
    wire _4395;
    wire _4394;
    wire _4390;
    wire _4389;
    wire _4388;
    wire _4387;
    wire _4386;
    wire _4385;
    wire _4384;
    wire [7:0] _4526;
    wire [7:0] _203;
    reg [7:0] _4525;
    wire [7:0] _204;
    wire _4341;
    wire _4342;
    wire [8:0] _4339;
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
    wire _4275;
    wire _4276;
    reg [8:0] _4277;
    wire _4269;
    wire _4270;
    reg [8:0] _4271;
    wire _4263;
    wire _4264;
    reg [8:0] _4265;
    wire _4257;
    wire _4258;
    reg [8:0] _4259;
    wire _4251;
    wire _4252;
    reg [8:0] _4253;
    wire _4245;
    wire _4246;
    reg [8:0] _4247;
    wire _4239;
    wire _4240;
    reg [8:0] _4241;
    wire _4233;
    wire _4234;
    reg [8:0] _4235;
    wire _4227;
    wire _4228;
    reg [8:0] _4229;
    wire _4221;
    wire _4222;
    reg [8:0] _4223;
    wire _4215;
    wire _4216;
    reg [8:0] _4217;
    wire _4209;
    wire _4210;
    reg [8:0] _4211;
    wire _4203;
    wire _4204;
    reg [8:0] _4205;
    wire _4197;
    wire _4198;
    reg [8:0] _4199;
    wire _4191;
    wire _4192;
    reg [8:0] _4193;
    wire _4185;
    wire _4186;
    reg [8:0] _4187;
    wire _4179;
    wire _4180;
    reg [8:0] _4181;
    wire _4173;
    wire _4174;
    reg [8:0] _4175;
    wire _4167;
    wire _4168;
    reg [8:0] _4169;
    wire _4161;
    wire _4162;
    reg [8:0] _4163;
    wire [4:0] _4528;
    wire [4:0] _4529;
    wire [4:0] _205;
    reg [4:0] _4153;
    wire _4155;
    wire _4156;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _4537;
    wire [7:0] _4535;
    wire [7:0] _4538;
    wire [7:0] _206;
    reg [7:0] _4534;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _4665;
    wire [7:0] _4607;
    wire [7:0] _4605;
    wire [7:0] _4608;
    wire [7:0] _207;
    reg [7:0] _4543;
    wire _4596;
    wire [7:0] _4598;
    wire _4594;
    wire [7:0] _4595;
    wire [7:0] _4599;
    wire [1:0] _4589;
    wire [7:0] _4591;
    wire [1:0] _4587;
    wire [7:0] _4588;
    wire [7:0] _4592;
    wire [2:0] _4582;
    wire [7:0] _4584;
    wire [2:0] _4580;
    wire [7:0] _4581;
    wire [7:0] _4585;
    wire [3:0] _4575;
    wire [7:0] _4577;
    wire [3:0] _4573;
    wire [7:0] _4574;
    wire [7:0] _4578;
    wire [4:0] _4568;
    wire [7:0] _4570;
    wire [4:0] _4566;
    wire [7:0] _4567;
    wire [7:0] _4571;
    wire [5:0] _4561;
    wire [7:0] _4563;
    wire [5:0] _4559;
    wire [7:0] _4560;
    wire [7:0] _4564;
    wire [6:0] _4554;
    wire [7:0] _4556;
    wire [6:0] _4552;
    wire [7:0] _4553;
    wire [7:0] _4557;
    wire _4612;
    wire _4614;
    wire _4610;
    wire _4616;
    wire _4617;
    wire _208;
    reg f_rx_msb;
    wire [7:0] _4550;
    wire [3:0] _4545;
    wire [2:0] _4546;
    reg [7:0] _4600;
    wire [6:0] _4629;
    wire [7:0] _4630;
    wire [6:0] _4627;
    wire _4625;
    wire _4624;
    wire _4623;
    wire _4622;
    wire _4621;
    wire _4620;
    wire _4619;
    wire _4618;
    reg _4626;
    wire [7:0] _4628;
    reg [7:0] _4631;
    wire [7:0] _4632;
    wire [7:0] _209;
    reg [7:0] f_rx_sr;
    wire [7:0] _4601;
    reg [7:0] f_eng_d;
    wire _4606;
    wire _4657;
    wire _4539;
    wire _4540;
    wire _4655;
    wire [3:0] _4650;
    wire _4647;
    wire _4648;
    wire [3:0] _4651;
    wire [3:0] _4643;
    wire _4640;
    wire _4641;
    wire [3:0] _4644;
    wire _4636;
    wire [3:0] _4638;
    wire _4634;
    wire [3:0] _4645;
    wire _4633;
    wire [3:0] _4652;
    wire [3:0] _4653;
    wire [3:0] _210;
    reg [3:0] f_rx_n;
    wire _2578;
    wire _2579;
    wire [2:0] _2569;
    wire [2:0] _2568;
    wire [2:0] _2567;
    wire [2:0] _2566;
    reg [2:0] _2570;
    wire _2571;
    wire _2565;
    wire f_partial;
    wire _2573;
    wire _2580;
    wire [1:0] _2558;
    wire [1:0] _2557;
    wire [1:0] _2556;
    wire [1:0] _2555;
    reg [1:0] _2559;
    wire [1:0] f_a_rx_op;
    wire _2563;
    wire _2564;
    wire _2581;
    reg f_eng_push;
    wire _2590;
    wire _2587;
    wire _2588;
    wire _2586;
    wire _2589;
    wire _2591;
    wire _4658;
    wire _211;
    reg _2550;
    wire [7:0] _4664;
    wire _4536;
    wire _4662;
    wire _2512;
    wire _2513;
    wire _2514;
    wire _4530;
    wire _4531;
    wire _4660;
    wire _4663;
    wire _212;
    reg _2511;
    wire _2517;
    wire _2516;
    wire _2518;
    wire [7:0] _4666;
    wire [7:0] _4667;
    wire [7:0] _213;
    wire [7:0] _214;
    wire [8:0] _4142;
    wire [7:0] _216;
    wire _218;
    wire [8:0] _4141;
    wire [8:0] _4143;
    reg [8:0] _4157;
    wire [4:0] _5209;
    wire _5206;
    wire _2681;
    wire _2682;
    wire _2683;
    wire _2679;
    wire _1753;
    wire _5195;
    wire _5196;
    wire _5197;
    wire [1:0] _5200;
    wire _5188;
    wire _5189;
    wire _5190;
    wire _5191;
    wire [1:0] _5193;
    wire [2:0] _5174;
    wire [2:0] _5171;
    wire _5167;
    wire _5165;
    wire _5166;
    wire _5168;
    wire [2:0] _5172;
    wire _5163;
    wire [2:0] _5175;
    wire _5176;
    wire [2:0] _5157;
    wire _5153;
    wire _5151;
    wire _5152;
    wire _5154;
    wire [2:0] _5158;
    wire _5149;
    wire [2:0] _5160;
    wire _5161;
    wire _5177;
    wire _5178;
    wire _5179;
    wire _5145;
    wire _5143;
    wire _5146;
    wire [15:0] _5138;
    wire _5139;
    wire _5136;
    wire _5140;
    wire _5134;
    wire _5135;
    wire _5141;
    wire _5147;
    wire _5180;
    wire [1:0] _5182;
    wire [1:0] _5184;
    wire [1:0] _5130;
    wire _5124;
    wire [1:0] _5126;
    wire [1:0] _5128;
    wire [1:0] _5131;
    wire _4698;
    wire _4699;
    wire _219;
    reg _4670;
    wire _4711;
    wire _4709;
    wire _4710;
    reg _4712;
    wire _4713;
    wire _4714;
    wire _1759;
    wire _1756;
    wire _1755;
    wire _1757;
    wire _1760;
    wire _1761;
    wire _1762;
    wire _4706;
    wire _4703;
    wire _4700;
    wire _4701;
    wire _4704;
    wire _4705;
    wire _4707;
    wire _4715;
    wire _4717;
    wire _4719;
    wire _4721;
    wire _4723;
    wire _220;
    reg f_lane1_out;
    wire _2448;
    wire _2449;
    wire _2442;
    wire _2443;
    wire _2439;
    wire _222;
    wire _2436;
    wire _2437;
    wire _2438;
    wire _2440;
    wire _2444;
    wire _2445;
    wire _2450;
    wire [1:0] _5133;
    wire _1701;
    wire _1702;
    reg _1698;
    wire _1699;
    wire _1691;
    wire _1690;
    wire _1689;
    wire _1688;
    wire _1687;
    wire _1686;
    wire _1685;
    wire _1684;
    wire [2:0] _224;
    reg _1692;
    reg _1695;
    wire _1700;
    wire _226;
    wire _1703;
    wire _1682;
    wire _1679;
    wire [13:0] _1670;
    wire [15:0] _1671;
    wire [14:0] _1667;
    wire [15:0] _1668;
    wire [15:0] _1672;
    wire [14:0] _1664;
    wire [15:0] _1665;
    wire _1662;
    wire [15:0] _1673;
    reg [15:0] _1676;
    wire _1677;
    wire _1661;
    wire _1678;
    wire _1653;
    wire [17:0] _1630;
    wire [18:0] _1624;
    reg [18:0] _1627;
    wire _1628;
    wire _1629;
    wire [18:0] _1631;
    wire [17:0] _1622;
    wire _1620;
    wire _1621;
    wire [18:0] _1623;
    wire _1632;
    wire [17:0] _1617;
    wire _1612;
    wire _1611;
    wire _1613;
    wire [16:0] _1607;
    wire _1600;
    wire [1:0] _1601;
    wire [3:0] _1602;
    wire [7:0] _1603;
    wire [15:0] _1604;
    wire [16:0] _1605;
    wire [16:0] _1598;
    wire [16:0] _1606;
    wire _1591;
    wire _5120;
    wire _5117;
    wire _5118;
    wire _5119;
    wire _1656;
    wire _1657;
    wire [15:0] _1597;
    wire [15:0] _5103;
    wire [15:0] _5104;
    wire [15:0] _5105;
    wire [15:0] _5107;
    wire [15:0] _5109;
    wire _4755;
    wire [16:0] _4747;
    reg [16:0] _4750;
    wire [16:0] _4741;
    wire [16:0] _4743;
    reg [16:0] _4746;
    wire [7:0] _228;
    wire [8:0] _4759;
    wire [7:0] _4761;
    wire [7:0] _4762;
    wire [7:0] _4763;
    wire [7:0] _4765;
    wire [7:0] _229;
    reg [7:0] _4732;
    wire [8:0] _4758;
    wire [8:0] _4760;
    wire _4766;
    wire _4767;
    wire _4768;
    wire _4770;
    wire _230;
    reg g_extra_0;
    wire [16:0] _4751;
    wire [16:0] _4737;
    wire _4752;
    wire _1659;
    wire _1660;
    wire _4735;
    wire _4734;
    wire _4736;
    wire _4753;
    wire _4756;
    wire _4733;
    wire _4757;
    wire [15:0] _5111;
    wire _4728;
    wire _5100;
    wire _2328;
    wire _2304;
    wire _2305;
    wire _5080;
    wire _5027;
    wire _1813;
    wire f_pkt_wr1;
    wire _1795;
    wire _1815;
    wire _1790;
    wire _1784;
    wire [2:0] _1778;
    wire _1773;
    wire g_tx_bit_0;
    wire _1774;
    wire _1775;
    wire _1776;
    wire [2:0] _1779;
    wire _1781;
    wire _1782;
    wire _1747;
    wire _1783;
    wire _1785;
    reg _1788;
    wire _1743;
    wire [5:0] _1734;
    wire _1735;
    wire _1736;
    wire [9:0] _1730;
    wire _1732;
    wire _1733;
    wire _1737;
    wire [2:0] _232;
    wire [2:0] _5019;
    wire [2:0] _5020;
    wire [2:0] _5015;
    wire _5011;
    wire _5009;
    wire _5010;
    wire _5012;
    wire [2:0] _5016;
    wire _5007;
    wire [2:0] _5021;
    wire [2:0] _5022;
    wire [2:0] _5001;
    wire [2:0] _5002;
    wire [2:0] _4997;
    wire _4993;
    wire _4991;
    wire _4992;
    wire _4994;
    wire [2:0] _4998;
    wire _4989;
    wire [2:0] _5003;
    wire [7:0] _4786;
    wire [7:0] _4787;
    wire [7:0] _233;
    reg [7:0] g_lim_0;
    wire [15:0] _1726;
    wire [15:0] _235;
    wire [14:0] _3981;
    wire [15:0] _3982;
    wire [15:0] _4788;
    wire [15:0] _4789;
    wire [15:0] _4790;
    wire [15:0] _4792;
    wire [15:0] _236;
    reg [15:0] g_sr_0;
    wire [3:0] _4778;
    wire [3:0] _238;
    wire _4779;
    wire [3:0] _4780;
    wire [7:0] _4782;
    wire [5:0] _240;
    wire [7:0] _4776;
    wire [7:0] _4783;
    wire [15:0] _4784;
    wire _4785;
    wire _4813;
    wire [5:0] _4799;
    wire _4800;
    wire [9:0] _4795;
    wire _4797;
    wire _4793;
    wire _242;
    wire _4794;
    wire _4798;
    wire _4801;
    wire _4803;
    wire _4804;
    wire _4805;
    wire _4806;
    wire _4807;
    wire _4809;
    wire _4811;
    wire _243;
    reg g_len_cap_0;
    wire _4814;
    wire _4816;
    wire _244;
    reg g_len_known_0;
    wire [15:0] _1727;
    wire [15:0] _4981;
    wire [15:0] _4982;
    wire [15:0] _4983;
    wire _4956;
    wire _4694;
    wire _4693;
    wire _4692;
    wire _4691;
    wire _4690;
    wire _4689;
    wire _4688;
    wire _4684;
    wire _4683;
    wire _4682;
    wire _4681;
    wire _4680;
    wire _4679;
    wire _4678;
    wire [7:0] _2385;
    wire [7:0] _2384;
    wire [7:0] _2383;
    wire [7:0] _2382;
    wire [7:0] _2381;
    wire [7:0] _2380;
    wire [7:0] _2379;
    wire [7:0] _2378;
    wire [7:0] _2377;
    wire [7:0] _2376;
    wire [7:0] _2375;
    wire [7:0] _2374;
    wire [7:0] _2373;
    wire [7:0] _2372;
    wire [7:0] _2371;
    wire [7:0] _2370;
    reg [11:0] _2192;
    wire [11:0] _2346;
    wire [11:0] _4817;
    wire [11:0] _4818;
    wire [11:0] _245;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _2347;
    wire [11:0] _2343;
    wire [11:0] _4819;
    wire [11:0] _4820;
    wire [11:0] _246;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _2344;
    wire _1516;
    wire [11:0] _248;
    wire [12:0] _1504;
    wire _1510;
    wire _1511;
    wire _4824;
    wire _4825;
    wire _249;
    reg _2363;
    wire _4852;
    wire _4853;
    wire _251;
    wire _4826;
    wire _252;
    reg _4823;
    wire _4849;
    wire _1827;
    wire _1828;
    wire [12:0] _1822;
    wire [11:0] _254;
    wire [12:0] _1821;
    wire [12:0] f_pkt_addr1;
    wire _1824;
    wire _1825;
    wire [11:0] _256;
    wire [11:0] _4833;
    wire [11:0] _4834;
    wire [11:0] _4831;
    wire _4829;
    wire [11:0] _4832;
    wire [11:0] _4835;
    wire [11:0] _4837;
    wire [11:0] _257;
    reg [11:0] _1819;
    wire _1820;
    wire _1826;
    wire _1829;
    wire _2323;
    wire _2318;
    wire _2313;
    wire _4845;
    wire _4847;
    wire _258;
    reg _2311;
    wire _2307;
    wire _2308;
    wire _2312;
    wire _2314;
    wire _2319;
    wire _2324;
    wire f_pkt_tx_req1;
    wire _2334;
    wire _2335;
    wire _2331;
    wire _2332;
    wire _2333;
    wire _2336;
    wire f_pkt_gh;
    wire _4850;
    wire _4854;
    wire _4856;
    wire _4858;
    wire _4860;
    wire _259;
    reg _2339;
    wire _4861;
    wire _260;
    wire _1512;
    wire _1513;
    wire _1514;
    wire _262;
    wire _1515;
    wire _1517;
    wire [11:0] _4862;
    wire [11:0] _263;
    reg [11:0] _2191;
    wire [11:0] _2345;
    wire [11:0] _2348;
    wire [11:0] _2349;
    wire [3:0] _4863;
    wire [3:0] _264;
    reg [3:0] _2369;
    reg [7:0] _2386;
    wire [7:0] _4867;
    wire [7:0] _265;
    reg [7:0] _4866;
    wire [7:0] _266;
    wire _4671;
    wire _4672;
    wire [7:0] _4673;
    wire _267;
    wire _2677;
    wire _2675;
    wire _2676;
    wire _2678;
    wire [7:0] _4675;
    wire [6:0] _1857;
    wire [7:0] _1858;
    wire [6:0] _1837;
    wire [7:0] _1856;
    wire [7:0] _1859;
    wire [7:0] _4872;
    wire [7:0] _4873;
    wire [7:0] _4874;
    wire [7:0] _4875;
    wire [7:0] _4868;
    wire [7:0] _4869;
    wire [7:0] _4870;
    wire [7:0] _4871;
    wire [7:0] _4876;
    wire [7:0] _268;
    reg [7:0] g_byte;
    wire _2672;
    wire _2669;
    wire _2670;
    wire _2673;
    wire [7:0] _4676;
    wire _4677;
    wire [7:0] _4685;
    wire _270;
    wire [7:0] _4686;
    wire _4687;
    wire [2:0] _4884;
    wire [2:0] _4885;
    wire [2:0] _4886;
    wire [2:0] _4887;
    wire [2:0] _4888;
    wire [2:0] _4878;
    wire [2:0] _4879;
    wire [2:0] _4880;
    wire [2:0] _4881;
    wire [2:0] _4882;
    wire [2:0] _4889;
    wire [2:0] _4891;
    wire [2:0] _271;
    reg [2:0] g_bitpos;
    reg _4695;
    wire _273;
    wire [31:0] _275;
    wire [30:0] _4944;
    wire [31:0] _4946;
    wire _4937;
    wire _4938;
    wire [31:0] _4940;
    wire [30:0] _4934;
    wire [31:0] _4936;
    wire [31:0] _4941;
    wire [5:0] _277;
    wire [5:0] _4930;
    wire _4931;
    wire _4932;
    wire [9:0] _4925;
    wire _4927;
    wire _4928;
    wire _279;
    wire _4924;
    wire _4929;
    wire _4933;
    wire [31:0] _4942;
    wire [31:0] _4943;
    wire [5:0] _281;
    wire [5:0] _4901;
    wire [5:0] _4902;
    wire [5:0] _4903;
    wire [5:0] _4904;
    wire [5:0] _4895;
    wire [5:0] _4896;
    wire [5:0] _4897;
    wire [5:0] _4898;
    wire [5:0] _4899;
    wire [5:0] _4905;
    wire [5:0] _4906;
    wire [5:0] _4908;
    wire [5:0] _282;
    reg [5:0] g_left;
    wire _1769;
    wire _1770;
    wire _4001;
    wire _4000;
    wire _4002;
    wire _4003;
    wire [31:0] _4947;
    wire [31:0] _4948;
    wire [31:0] _4949;
    wire [31:0] _284;
    wire _4915;
    wire _4916;
    wire [31:0] _4918;
    wire [30:0] _4912;
    wire [31:0] _4914;
    wire [31:0] _4919;
    wire [30:0] _4909;
    wire [31:0] _4911;
    wire [31:0] _4920;
    wire [31:0] _4921;
    wire [31:0] _4922;
    wire [31:0] _4923;
    wire [31:0] _4950;
    wire [31:0] _4951;
    wire [31:0] _4953;
    wire [31:0] _285;
    reg [31:0] g_crc;
    wire _4007;
    wire _4008;
    wire _4696;
    wire _4697;
    wire _4954;
    wire _4955;
    wire _4957;
    wire _4959;
    wire _286;
    reg g_last;
    wire _2462;
    wire _2459;
    wire _2463;
    wire _4961;
    wire _4962;
    wire _4963;
    wire _4965;
    wire _287;
    reg g_prev;
    wire _1854;
    wire _4966;
    wire _4967;
    wire _288;
    reg _1850;
    wire _1846;
    wire _4969;
    wire _4971;
    wire _4973;
    wire _289;
    reg _1844;
    wire _1840;
    wire _1841;
    wire _1845;
    wire _1847;
    wire _1851;
    wire _1839;
    wire _1855;
    wire _2464;
    wire _2465;
    wire _2466;
    wire [15:0] _4984;
    wire [15:0] _4975;
    wire [15:0] _4976;
    wire [15:0] _4977;
    wire [15:0] _4978;
    wire [15:0] _4979;
    wire [15:0] _4985;
    wire [15:0] _4987;
    wire [15:0] _290;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _1764;
    wire _1771;
    wire [2:0] _5004;
    wire [2:0] _5005;
    wire [2:0] _5023;
    wire [2:0] _5025;
    wire [2:0] _291;
    reg [2:0] g_run;
    wire _1712;
    wire [1:0] _293;
    wire _1707;
    wire _1708;
    wire _1713;
    wire _1714;
    wire _1715;
    wire _1729;
    wire _1738;
    wire _1744;
    wire _1789;
    wire f_pkt_push1;
    wire _1816;
    wire f_pkt_acc1;
    wire _5029;
    wire _5031;
    wire _294;
    reg f_pkt_wv1;
    wire _2326;
    wire _2327;
    wire _5078;
    wire _2300;
    wire _2301;
    wire [6:0] _1506;
    wire _5035;
    wire [6:0] _296;
    wire _5033;
    wire _5036;
    wire [6:0] _5038;
    wire [6:0] _5039;
    wire [6:0] _297;
    reg [6:0] _1507;
    wire [12:0] _1509;
    wire _2148;
    wire _2149;
    wire [12:0] _2143;
    wire [11:0] _299;
    wire [12:0] _2142;
    wire [12:0] f_pkt_addr0;
    wire _2145;
    wire _2146;
    wire [11:0] _301;
    wire [11:0] _5058;
    wire [11:0] _5055;
    wire _5053;
    wire [11:0] _5056;
    wire [1:0] _5042;
    wire [1:0] _5044;
    wire [1:0] _302;
    reg [1:0] _1811;
    wire _2134;
    wire _1807;
    wire f_rmw_go;
    wire f_pkt_wr0;
    wire _5046;
    wire _5048;
    wire _5050;
    wire _303;
    reg f_pkt_wv0;
    wire _2132;
    wire _2136;
    wire _2127;
    wire f_pkt_push0;
    wire _2137;
    wire f_pkt_acc0;
    wire [11:0] _5059;
    wire [11:0] _5061;
    wire [11:0] _304;
    reg [11:0] _2140;
    wire _2141;
    wire _2147;
    wire _2150;
    wire _5068;
    wire _5070;
    wire _5072;
    wire _305;
    reg _2296;
    wire _2297;
    wire _2292;
    wire _2287;
    wire _5074;
    wire _5076;
    wire _306;
    reg _2285;
    wire _2281;
    wire _2282;
    wire _2286;
    wire _2288;
    wire _2293;
    wire _2298;
    wire f_pkt_tx_req0;
    wire _2302;
    wire f_pkt_g0;
    wire _5077;
    wire _5079;
    wire _5081;
    wire _308;
    wire f_spec_we;
    wire _5083;
    wire _309;
    reg _1798;
    wire _2279;
    wire _1804;
    wire _311;
    wire _1803;
    wire f_store_we;
    wire _1800;
    wire f_fetch_rd;
    wire _1802;
    wire _1806;
    wire _2278;
    wire _2280;
    wire _2306;
    wire f_pkt_g1;
    wire _5084;
    wire _5086;
    wire _5088;
    wire _312;
    reg _2322;
    wire _5093;
    wire _5089;
    wire _5090;
    wire _5091;
    wire _5095;
    wire _4828;
    wire _5097;
    wire _4841;
    wire _4839;
    wire _4842;
    wire _4843;
    wire _5099;
    wire _313;
    reg _2317;
    wire _5101;
    wire _314;
    wire _1748;
    wire _316;
    wire _1749;
    wire _1750;
    wire _1751;
    wire _4725;
    wire _4724;
    wire _4726;
    wire _4727;
    wire _4729;
    wire [15:0] _5112;
    wire [15:0] _5114;
    wire [15:0] _317;
    reg [15:0] g_ph;
    wire _1655;
    wire _1585;
    wire _1584;
    wire _1583;
    wire _1582;
    wire _1581;
    wire _1580;
    wire _1579;
    wire _1578;
    reg _1586;
    reg _1589;
    wire _1590;
    wire _1609;
    wire _1610;
    wire _1658;
    wire [17:0] _1649;
    wire _1647;
    wire _1648;
    wire [18:0] _1650;
    wire [17:0] _1645;
    wire [14:0] _1636;
    wire [15:0] _1637;
    reg [15:0] _1640;
    wire [18:0] _1642;
    wire _1643;
    wire _1644;
    wire [18:0] _1646;
    wire _1651;
    wire _5115;
    wire _5116;
    wire _5121;
    wire _5123;
    wire _318;
    reg g_hoff;
    wire _1592;
    wire [16:0] _1608;
    wire [18:0] _1614;
    wire _1615;
    wire _1616;
    wire [18:0] _1618;
    wire [17:0] _1570;
    wire [18:0] _1563;
    wire [15:0] _320;
    wire [14:0] _1556;
    wire [15:0] _1557;
    wire [18:0] _1558;
    wire [16:0] _1559;
    wire [18:0] _1561;
    wire [18:0] _1564;
    reg [18:0] _1567;
    wire _1568;
    wire _1569;
    wire [18:0] _1571;
    wire _1619;
    wire _1633;
    wire _846;
    wire _1552;
    wire _1551;
    wire _1553;
    wire _1634;
    wire _1652;
    wire _1654;
    wire _1680;
    wire [1:0] _322;
    wire _1547;
    wire _1548;
    wire _1545;
    wire _1549;
    wire _1542;
    reg _1539;
    wire _1532;
    wire _1531;
    wire _1530;
    wire _1529;
    wire _1528;
    wire _1527;
    wire _1526;
    wire _1525;
    wire [2:0] _324;
    reg _1533;
    reg _1536;
    wire _1540;
    wire _1541;
    wire _1543;
    wire _1550;
    wire _1683;
    wire _326;
    wire _1704;
    wire _328;
    wire _1524;
    wire _1705;
    wire [1:0] _5185;
    wire _1746;
    wire [1:0] _5187;
    wire _4893;
    wire [1:0] _5194;
    wire _2435;
    wire [1:0] _5201;
    wire _2432;
    wire _2433;
    wire [1:0] _5203;
    wire [1:0] _329;
    reg [1:0] g_mode;
    wire _1523;
    wire _1752;
    wire _1754;
    wire _1763;
    wire _2674;
    wire _2680;
    wire _2684;
    wire _2665;
    wire _2666;
    wire _2667;
    wire _2668;
    wire _2685;
    wire _2650;
    wire _2648;
    wire _2651;
    wire _5204;
    wire _5205;
    wire _330;
    wire _5207;
    wire [4:0] _5210;
    wire [4:0] _331;
    reg [4:0] _4140;
    reg [8:0] _4344;
    wire [7:0] _4345;
    wire _4377;
    wire _4378;
    wire [7:0] _4379;
    wire _332;
    wire _2661;
    wire _2659;
    wire _2660;
    wire _2662;
    wire [7:0] _4381;
    wire [6:0] _2178;
    wire [7:0] _2179;
    wire [6:0] _2158;
    wire [7:0] _2177;
    wire [7:0] _2180;
    wire [7:0] _5215;
    wire [7:0] _5216;
    wire [7:0] _5217;
    wire [7:0] _5218;
    wire [7:0] _5211;
    wire [7:0] _5212;
    wire [7:0] _5213;
    wire [7:0] _5214;
    wire [7:0] _5219;
    wire [7:0] _333;
    reg [7:0] g_byte_0;
    wire [7:0] _4382;
    wire _4383;
    wire [7:0] _4391;
    wire _335;
    wire [7:0] _4392;
    wire _4393;
    wire [2:0] _5227;
    wire [2:0] _5228;
    wire [2:0] _5229;
    wire [2:0] _5230;
    wire [2:0] _5231;
    wire [2:0] _5221;
    wire [2:0] _5222;
    wire [2:0] _5223;
    wire [2:0] _5224;
    wire [2:0] _5225;
    wire [2:0] _5232;
    wire [2:0] _5234;
    wire [2:0] _336;
    reg [2:0] g_bitpos_0;
    reg _4401;
    wire _338;
    wire [31:0] _340;
    wire [30:0] _5287;
    wire [31:0] _5289;
    wire _5280;
    wire _5281;
    wire [31:0] _5283;
    wire [30:0] _5277;
    wire [31:0] _5279;
    wire [31:0] _5284;
    wire [5:0] _342;
    wire [5:0] _5273;
    wire _5274;
    wire _5275;
    wire [9:0] _5268;
    wire _5270;
    wire _5271;
    wire _344;
    wire _5267;
    wire _5272;
    wire _5276;
    wire [31:0] _5285;
    wire [31:0] _5286;
    wire [5:0] _346;
    wire [5:0] _5244;
    wire [5:0] _5245;
    wire [5:0] _5246;
    wire [5:0] _5247;
    wire [5:0] _5238;
    wire [5:0] _5239;
    wire [5:0] _5240;
    wire [5:0] _5241;
    wire [5:0] _5242;
    wire [5:0] _5248;
    wire [5:0] _5249;
    wire [5:0] _5251;
    wire [5:0] _347;
    reg [5:0] g_left_0;
    wire _2106;
    wire _2107;
    wire _4077;
    wire _4076;
    wire _4078;
    wire _4079;
    wire [31:0] _5290;
    wire _2051;
    wire [31:0] _5291;
    wire [31:0] _5292;
    wire [31:0] _349;
    wire _5258;
    wire _5259;
    wire [31:0] _5261;
    wire [30:0] _5255;
    wire [31:0] _5257;
    wire [31:0] _5262;
    wire [30:0] _5252;
    wire [31:0] _5254;
    wire [31:0] _5263;
    wire [31:0] _5264;
    wire [31:0] _5265;
    wire [31:0] _5266;
    wire [31:0] _5293;
    wire [31:0] _5294;
    wire [31:0] _5296;
    wire [31:0] _350;
    reg [31:0] g_crc_0;
    wire _4083;
    wire _4084;
    wire _4402;
    wire _4403;
    wire _5297;
    wire _5298;
    wire _5300;
    wire _5302;
    wire _351;
    reg g_last_0;
    wire _2419;
    wire _2416;
    wire _2420;
    wire _5304;
    wire _5305;
    wire _5306;
    wire _5308;
    wire _352;
    reg g_prev_0;
    wire _2175;
    wire _5309;
    wire _5310;
    wire _353;
    reg _2171;
    wire _2167;
    wire _5312;
    wire _5314;
    wire _5316;
    wire _354;
    reg _2165;
    wire _2161;
    wire _2162;
    wire _2166;
    wire _2168;
    wire _2172;
    wire _2160;
    wire _2176;
    wire _2421;
    wire _2422;
    wire _2423;
    wire [15:0] _5327;
    wire [15:0] _5318;
    wire [15:0] _5319;
    wire [15:0] _5320;
    wire [15:0] _5321;
    wire [15:0] _5322;
    wire [15:0] _5328;
    wire [15:0] _5330;
    wire [15:0] _355;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _2101;
    wire _2108;
    wire [2:0] _5347;
    wire [2:0] _5348;
    wire [2:0] _5366;
    wire [2:0] _5368;
    wire [2:0] _356;
    reg [2:0] g_run_0;
    wire _2049;
    wire [1:0] _358;
    wire _2044;
    wire _2045;
    wire _2050;
    wire _2653;
    wire _2654;
    wire _2657;
    wire _2038;
    wire _2039;
    reg _2035;
    wire _2036;
    wire _2028;
    wire _2027;
    wire _2026;
    wire _2025;
    wire _2024;
    wire _2023;
    wire _2022;
    wire _2021;
    wire [2:0] _360;
    reg _2029;
    reg _2032;
    wire _2037;
    wire _362;
    wire _2040;
    wire _2096;
    wire _1996;
    wire _1997;
    wire _2093;
    wire _2092;
    wire _2094;
    wire _2097;
    wire _2098;
    wire _2099;
    wire _2090;
    wire _2089;
    wire _2091;
    wire _2100;
    wire _2658;
    wire _2664;
    wire _5369;
    wire _5370;
    wire _5371;
    wire _5375;
    wire _5052;
    wire _5377;
    wire _5065;
    wire _5063;
    wire _5066;
    wire _5067;
    wire _5379;
    wire _363;
    reg _2291;
    wire _5381;
    wire _364;
    wire _2085;
    wire _366;
    wire _2086;
    wire _2087;
    wire _2088;
    wire _4431;
    wire _4430;
    wire _4432;
    wire _4433;
    wire _4435;
    wire [15:0] _5392;
    wire [15:0] _5394;
    wire [15:0] _367;
    reg [15:0] g_ph_0;
    wire _1992;
    wire _1922;
    wire _1921;
    wire _1920;
    wire _1919;
    wire _1918;
    wire _1917;
    wire _1916;
    wire [7:0] _369;
    reg [7:0] _1577;
    wire _1915;
    reg _1923;
    reg _1926;
    wire _1927;
    wire _1946;
    wire _1947;
    wire _1995;
    wire [17:0] _1986;
    wire _1984;
    wire _1985;
    wire [18:0] _1987;
    wire [17:0] _1982;
    wire [14:0] _1973;
    wire [15:0] _1974;
    reg [15:0] _1977;
    wire [18:0] _1979;
    wire _1980;
    wire _1981;
    wire [18:0] _1983;
    wire _1988;
    wire _5395;
    wire _5396;
    wire _5401;
    wire _5403;
    wire _370;
    reg g_hoff_0;
    wire _1929;
    wire [16:0] _1945;
    wire [18:0] _1951;
    wire _1952;
    wire _1953;
    wire [18:0] _1955;
    wire [17:0] _1910;
    wire [18:0] _1903;
    wire [15:0] _372;
    wire [14:0] _1896;
    wire [15:0] _1897;
    wire [18:0] _1898;
    wire [16:0] _1899;
    wire [18:0] _1901;
    wire [18:0] _1904;
    reg [18:0] _1907;
    wire _1908;
    wire _1909;
    wire [18:0] _1911;
    wire _1956;
    wire _1970;
    wire _832;
    wire _1892;
    wire _1891;
    wire _1893;
    wire _1971;
    wire _1989;
    wire _1991;
    wire _2017;
    wire _1887;
    wire _1888;
    wire _1885;
    wire _1889;
    wire _1882;
    reg _1879;
    wire _1872;
    wire _1871;
    wire _1870;
    wire _1869;
    wire _1868;
    wire _1867;
    wire _1866;
    wire _1865;
    wire [2:0] _374;
    reg _1873;
    reg _1876;
    wire _1880;
    wire _1881;
    wire _1883;
    wire _1890;
    wire _2020;
    wire _2041;
    wire [1:0] _376;
    wire _2399;
    wire _2400;
    wire _378;
    wire _2396;
    wire _380;
    wire _382;
    wire _2393;
    wire _2394;
    wire _2395;
    wire _2397;
    wire _2401;
    wire _2402;
    wire _2407;
    wire [1:0] _5417;
    wire [1:0] _5469;
    wire _2083;
    wire [1:0] _5471;
    wire _5236;
    wire [1:0] _5478;
    wire _2392;
    wire [1:0] _5485;
    wire [2:0] _3692;
    wire [2:0] _3691;
    wire [2:0] _3690;
    wire [2:0] _3689;
    reg [2:0] _3693;
    wire _3685;
    wire _3684;
    wire _3683;
    wire _3682;
    reg _3686;
    wire _5404;
    wire _5405;
    wire [2:0] _5407;
    wire [2:0] _383;
    wire _2389;
    wire _2390;
    wire [1:0] _5487;
    wire [1:0] _384;
    reg [1:0] g_mode_0;
    wire _1863;
    wire _1864;
    wire _2042;
    wire _2052;
    wire _2066;
    wire _2075;
    wire _2081;
    wire _2126;
    wire _2479;
    wire _4124;
    wire _386;
    wire _4125;
    wire _387;
    wire _4148;
    wire _4150;
    wire _5488;
    wire [5:0] _5494;
    reg [5:0] _5497;
    wire [5:0] _388;
    wire f_tx_empty;
    wire _5504;
    wire _5506;
    wire _5501;
    wire [1:0] _2645;
    wire [111:0] _932;
    wire [1:0] _2643;
    wire [111:0] _926;
    wire [1:0] _2642;
    wire [1:0] _2641;
    wire [1:0] _2640;
    reg [1:0] _2644;
    wire [1:0] f_a_tx_op;
    wire _5499;
    wire _5502;
    wire _5503;
    wire _5507;
    wire _389;
    reg f_tx_last;
    wire _1040;
    wire _1039;
    wire _1041;
    wire _1042;
    wire _1043;
    wire [3:0] _1037;
    reg _1044;
    wire _1045;
    wire [15:0] _1032;
    wire _1034;
    wire [15:0] _1023;
    wire [16:0] _1024;
    wire [16:0] _1025;
    reg [16:0] _1028;
    wire _1029;
    wire _1030;
    wire [15:0] _1019;
    wire _1021;
    wire [16:0] _1012;
    wire [15:0] _970;
    wire [16:0] _971;
    wire [16:0] _1013;
    reg [16:0] _1016;
    wire gnd;
    wire [16:0] _968;
    wire _1017;
    wire _1018;
    wire _1022;
    wire _1031;
    wire [15:0] _5528;
    wire [15:0] _5522;
    wire _5518;
    wire _5519;
    wire _5520;
    wire [15:0] _5523;
    wire _5515;
    wire _5516;
    wire [15:0] _5529;
    wire [15:0] _5531;
    wire [15:0] _390;
    reg [15:0] _489;
    wire _1273;
    wire [2:0] _1275;
    wire _1270;
    wire [2:0] _1272;
    wire _1276;
    wire [2:0] _1277;
    wire _1265;
    wire [2:0] _1267;
    wire _1262;
    wire [2:0] _1264;
    wire _1268;
    wire [2:0] _1269;
    wire _1278;
    wire [2:0] _1279;
    wire _1255;
    wire [2:0] _1257;
    wire _1252;
    wire [2:0] _1254;
    wire _1258;
    wire [2:0] _1259;
    wire _1247;
    wire [2:0] _1249;
    wire [111:0] _1242;
    wire [7:0] _1243;
    wire _1244;
    wire [2:0] _1246;
    wire _1250;
    wire [2:0] _1251;
    wire _1260;
    wire [2:0] _1261;
    wire _1280;
    wire [2:0] _1281;
    reg [2:0] f_adjage3;
    wire _1146;
    wire [2:0] _1148;
    wire _1143;
    wire [2:0] _1145;
    wire _1149;
    wire [2:0] _1150;
    wire _1138;
    wire [2:0] _1140;
    wire _1135;
    wire [2:0] _1137;
    wire _1141;
    wire [2:0] _1142;
    wire _1151;
    wire [2:0] _1152;
    wire _1128;
    wire [2:0] _1130;
    wire _1125;
    wire [2:0] _1127;
    wire _1131;
    wire [2:0] _1132;
    wire _1120;
    wire [2:0] _1122;
    wire [111:0] _1112;
    wire [7:0] _1116;
    wire _1117;
    wire [2:0] _1119;
    wire _1123;
    wire [2:0] _1124;
    wire _1133;
    wire [2:0] _1134;
    wire _1153;
    wire [2:0] _1154;
    reg [2:0] f_adjage2;
    wire _1003;
    wire [2:0] _1005;
    wire _1000;
    wire [2:0] _1002;
    wire _1006;
    wire [2:0] _1007;
    wire _995;
    wire [2:0] _997;
    wire _992;
    wire [2:0] _994;
    wire _998;
    wire [2:0] _999;
    wire _1008;
    wire [2:0] _1009;
    wire _985;
    wire [2:0] _987;
    wire _982;
    wire [2:0] _984;
    wire _988;
    wire [2:0] _989;
    wire _977;
    wire [2:0] _979;
    wire [111:0] _969;
    wire [7:0] _973;
    wire _974;
    wire [2:0] _976;
    wire _980;
    wire [2:0] _981;
    wire _990;
    wire [2:0] _991;
    wire _1010;
    wire [2:0] _1011;
    reg [2:0] f_adjage1;
    wire [2:0] _748;
    wire [2:0] _745;
    wire _5533;
    wire [2:0] _5535;
    wire _5532;
    wire [2:0] _5536;
    wire [2:0] _391;
    reg [2:0] f_tage0;
    wire _740;
    wire _741;
    wire _735;
    wire _742;
    wire _743;
    wire [2:0] _746;
    wire _732;
    wire _733;
    wire _731;
    wire _734;
    wire [2:0] _749;
    wire _728;
    wire _729;
    wire [2:0] _750;
    wire _726;
    wire [2:0] _751;
    wire [2:0] _722;
    wire [2:0] _719;
    wire _5538;
    wire [2:0] _5540;
    wire _5537;
    wire [2:0] _5541;
    wire [2:0] _392;
    reg [2:0] f_tage1;
    wire _714;
    wire _715;
    wire _709;
    wire _716;
    wire _717;
    wire [2:0] _720;
    wire _706;
    wire _707;
    wire _705;
    wire _708;
    wire [2:0] _723;
    wire _702;
    wire _703;
    wire [2:0] _724;
    wire _700;
    wire [2:0] _725;
    wire _752;
    wire [2:0] _753;
    wire [2:0] _694;
    wire [2:0] _691;
    wire _5543;
    wire [2:0] _5545;
    wire _5542;
    wire [2:0] _5546;
    wire [2:0] _393;
    reg [2:0] f_tage2;
    wire _686;
    wire _687;
    wire _681;
    wire _688;
    wire _689;
    wire [2:0] _692;
    wire _678;
    wire _679;
    wire _677;
    wire _680;
    wire [2:0] _695;
    wire _674;
    wire _675;
    wire [2:0] _696;
    wire _672;
    wire [2:0] _697;
    wire [2:0] _668;
    wire [2:0] _665;
    wire _5548;
    wire [2:0] _5550;
    wire _5547;
    wire [2:0] _5551;
    wire [2:0] _394;
    reg [2:0] f_tage3;
    wire _660;
    wire _661;
    wire _655;
    wire _662;
    wire _663;
    wire [2:0] _666;
    wire _652;
    wire _653;
    wire _651;
    wire _654;
    wire [2:0] _669;
    wire _648;
    wire _649;
    wire [2:0] _670;
    wire _646;
    wire [2:0] _671;
    wire _698;
    wire [2:0] _699;
    wire _754;
    wire [2:0] _755;
    wire [2:0] _638;
    wire [2:0] _635;
    wire _5553;
    wire [2:0] _5555;
    wire _5552;
    wire [2:0] _5556;
    wire [2:0] _395;
    reg [2:0] f_tage4;
    wire _630;
    wire _631;
    wire _625;
    wire _632;
    wire _633;
    wire [2:0] _636;
    wire _622;
    wire _623;
    wire _621;
    wire _624;
    wire [2:0] _639;
    wire _618;
    wire _619;
    wire [2:0] _640;
    wire _616;
    wire [2:0] _641;
    wire [2:0] _612;
    wire [2:0] _609;
    wire _5558;
    wire [2:0] _5560;
    wire _5557;
    wire [2:0] _5561;
    wire [2:0] _396;
    reg [2:0] f_tage5;
    wire _604;
    wire _605;
    wire _599;
    wire _606;
    wire _607;
    wire [2:0] _610;
    wire _596;
    wire _597;
    wire _595;
    wire _598;
    wire [2:0] _613;
    wire _592;
    wire _593;
    wire [2:0] _614;
    wire _590;
    wire [2:0] _615;
    wire _642;
    wire [2:0] _643;
    wire [2:0] _584;
    wire [2:0] _581;
    wire _5563;
    wire [2:0] _5565;
    wire _5562;
    wire [2:0] _5566;
    wire [2:0] _397;
    reg [2:0] f_tage6;
    wire _576;
    wire _577;
    wire _571;
    wire _578;
    wire _579;
    wire [2:0] _582;
    wire _568;
    wire _569;
    wire _567;
    wire _570;
    wire [2:0] _585;
    wire _564;
    wire _565;
    wire [2:0] _586;
    wire _562;
    wire [2:0] _587;
    wire [2:0] _558;
    wire [2:0] _555;
    wire _5568;
    wire [2:0] _5570;
    wire _5567;
    wire [2:0] _5571;
    wire [2:0] _398;
    reg [2:0] f_tage7;
    wire _536;
    wire _537;
    wire _531;
    wire _538;
    wire _553;
    wire [2:0] _556;
    wire _528;
    wire _529;
    wire _527;
    wire _530;
    wire [2:0] _559;
    wire _524;
    wire _525;
    wire [2:0] _560;
    wire _5574;
    wire [127:0] _5575;
    wire _5572;
    wire [127:0] _5576;
    wire [127:0] _399;
    reg [127:0] _446;
    wire _513;
    wire _514;
    wire [127:0] _515;
    wire _5579;
    wire [127:0] _5580;
    wire _5577;
    wire [127:0] _5581;
    wire [127:0] _400;
    reg [127:0] _443;
    wire _509;
    wire _510;
    wire [127:0] _511;
    wire _5584;
    wire [127:0] _5585;
    wire _5582;
    wire [127:0] _5586;
    wire [127:0] _401;
    reg [127:0] _440;
    wire _505;
    wire _506;
    wire [127:0] _507;
    wire [127:0] _403;
    wire _501;
    wire _502;
    wire [127:0] _503;
    wire [511:0] _516;
    wire [111:0] _517;
    wire [7:0] _521;
    wire _522;
    wire [2:0] _561;
    wire _588;
    wire [2:0] _589;
    wire _644;
    wire [2:0] _645;
    wire _756;
    wire [2:0] _757;
    reg [2:0] f_adjage0;
    reg [2:0] _5525;
    wire [2:0] _5527;
    wire [15:0] _5601;
    wire [15:0] _5598;
    wire _5594;
    wire _5595;
    wire [8:0] _550;
    wire _551;
    wire [5:0] _548;
    wire [5:0] _547;
    wire _549;
    wire [8:0] _5587;
    wire [8:0] _5588;
    wire [8:0] _5590;
    wire [8:0] _404;
    reg [8:0] _543;
    wire [2:0] _544;
    wire _546;
    wire [1:0] _540;
    reg f_tick;
    wire _5596;
    wire [15:0] _5599;
    wire _5591;
    wire _5592;
    wire [15:0] _5602;
    wire [15:0] _5604;
    wire [15:0] _405;
    reg [15:0] _486;
    wire [1:0] _964;
    reg [15:0] _965;
    wire _967;
    wire _1035;
    reg [7:0] _471;
    wire [7:0] f_chg_now;
    wire _5606;
    wire [7:0] _5608;
    wire _5605;
    wire [7:0] _5609;
    wire [7:0] _5611;
    wire [7:0] _406;
    reg [7:0] f_changed;
    wire [7:0] f_changed_all;
    wire [7:0] _958;
    wire _960;
    wire _961;
    wire [7:0] f_chgmask1;
    wire _957;
    wire _962;
    wire [7:0] _951;
    wire [7:0] _949;
    wire vdd;
    wire _408;
    wire _410;
    wire [7:0] _412;
    reg [7:0] _452;
    reg [7:0] _455;
    wire [7:0] _950;
    wire [7:0] _952;
    wire _954;
    wire [111:0] _920;
    wire f_valid1;
    wire _955;
    wire _963;
    wire _1036;
    wire _1046;
    wire _1085;
    wire _1086;
    wire _1090;
    wire f_fire1;
    wire [1:0] _1239;
    wire [1:0] f_winner;
    reg [2:0] _5512;
    wire [2:0] f_a_rst;
    wire _5612;
    wire _2552;
    wire f_in_fetch;
    wire f_entry_now;
    wire f_act_en;
    wire _5613;
    wire [15:0] _5623;
    wire [15:0] _5625;
    wire [15:0] _413;
    reg [15:0] f_clk0;
    wire [1:0] _2822;
    reg [15:0] _2823;
    wire [15:0] _2821;
    wire _2824;
    wire [63:0] _539;
    wire _2819;
    wire _2817;
    wire _2818;
    wire _2820;
    wire _2825;
    wire _2830;
    wire _2838;
    wire f_viol_now;
    wire [2:0] _5631;
    wire [2:0] _5634;
    wire _5627;
    wire [2:0] _5635;
    wire _5626;
    wire [2:0] _5638;
    wire [2:0] _5640;
    wire [2:0] _414;
    reg [2:0] f_beat;
    wire _5643;
    wire [127:0] _5644;
    wire _5641;
    wire [127:0] _5645;
    wire [127:0] _415;
    reg [127:0] _437;
    wire [511:0] _447;
    wire [111:0] _448;
    wire f_valid0;
    wire _462;
    wire _479;
    wire _782;
    wire _858;
    wire _905;
    wire f_in_eval;
    wire _906;
    wire _915;
    wire f_fire0;
    wire _1325;
    wire _1326;
    wire _1426;
    wire [1:0] _5664;
    wire _5649;
    wire [1:0] _5651;
    wire _5647;
    wire [1:0] _5665;
    wire _5646;
    wire [1:0] _5668;
    wire _417;
    wire [1:0] _5670;
    wire [1:0] _5672;
    wire [1:0] _418;
    reg [1:0] _432;
    wire _1484;
    wire _420;
    wire _3799;
    wire _3801;
    wire _5674;
    wire _5684;
    wire _421;
    reg f_sweeping;
    wire _5697;
    wire _422;
    reg f_image_valid;
    wire _424;
    wire _2767;
    wire _2768;
    wire [7:0] _5721;
    wire [7:0] _425;
    reg [7:0] f_pout;
    wire _3724;
    wire [23:0] _427;
    wire [2:0] _3720;
    reg _3731;
    wire [7:0] _3795;
    wire [7:0] _5723;
    assign _1477 = _89[11:0];
    assign _1474 = _1467 < _1464;
    assign _1475 = _1449 & _1474;
    assign _1476 = _1475 ? _1464 : _1467;
    assign _1478 = _1476 < _1477;
    assign _1479 = _1478 ? _1477 : _1476;
    assign _1480 = _1460 ? _1476 : _1479;
    assign _1466 = 12'b000000000000;
    assign _1318 = 12'b111111111111;
    assign _1315 = _1313[11:0];
    assign _1312 = 13'b0000000000000;
    assign _1309 = 10'b0000000000;
    assign _1310 = { _1309,
                     _1306 };
    assign _1311 = _1302 - _1310;
    assign _1305 = 3'b000;
    always @* begin
        case (f_winner)
        0:
            _1285 <= f_adjage0;
        1:
            _1285 <= f_adjage1;
        2:
            _1285 <= f_adjage2;
        default:
            _1285 <= f_adjage3;
        endcase
    end
    assign _1 = _1285;
    always @(posedge _410) begin
        if (_408)
            _1306 <= _1305;
        else
            _1306 <= _1;
    end
    assign _1307 = { _1309,
                     _1306 };
    assign _1292 = 13'b1111111111111;
    assign _1291 = _1289[12:0];
    assign _1286 = 16'b0001111111111111;
    assign _1290 = _1286 < _1289;
    assign _1293 = _1290 ? _1292 : _1291;
    assign _2 = _1293;
    always @(posedge _410) begin
        if (_408)
            _1302 <= _1312;
        else
            _1302 <= _2;
    end
    assign _1308 = _1302 < _1307;
    assign _1313 = _1308 ? _1312 : _1311;
    assign _1299 = 13'b0111111111111;
    assign _1314 = _1299 < _1313;
    assign _1317 = _1314 ? _1318 : _1315;
    assign _1297 = 1'b0;
    assign _1294 = 16'b1111111111111111;
    assign _1295 = _1289 == _1294;
    assign _3 = _1295;
    always @(posedge _410) begin
        if (_408)
            _1298 <= _1297;
        else
            _1298 <= _3;
    end
    assign _1319 = _1298 ? _1318 : _1317;
    assign _4 = _1319;
    always @(posedge _410) begin
        if (_408)
            _1467 <= _1466;
        else
            _1467 <= _4;
    end
    assign _1322 = _1289[11:0];
    always @* begin
        case (f_winner)
        0:
            _1288 <= _480;
        1:
            _1288 <= _964;
        2:
            _1288 <= _1107;
        default:
            _1288 <= _1287;
        endcase
    end
    always @* begin
        case (_1288)
        0:
            _1289 <= f_clk0;
        1:
            _1289 <= _486;
        2:
            _1289 <= _489;
        default:
            _1289 <= _489;
        endcase
    end
    assign _1320 = 16'b0000111111111111;
    assign _1321 = _1320 < _1289;
    assign _1324 = _1321 ? _1318 : _1322;
    assign _5 = _1324;
    always @(posedge _410) begin
        if (_408)
            _1464 <= _1466;
        else
            _1464 <= _5;
    end
    assign _1468 = _1464 < _1467;
    assign _1469 = _1449 & _1468;
    assign _1470 = _1469 ? _1464 : _1467;
    assign _1461 = _89[23:12];
    assign _1471 = _1461 < _1470;
    assign _1472 = _1471 ? _1461 : _1470;
    assign _1459 = 8'b00000000;
    assign _1460 = _1444 == _1459;
    assign _1473 = _1460 ? _1470 : _1472;
    assign _1457 = 8'b11111111;
    assign _1456 = _1454[7:0];
    assign _1451 = 2'b10;
    assign _1450 = 2'b01;
    assign _1439 = _1435 == _1438;
    assign _1431 = _1427 & _1430;
    assign _1440 = _1431 & _1439;
    assign _6 = _1440;
    always @(posedge _410) begin
        if (_408)
            _1449 <= _1297;
        else
            _1449 <= _6;
    end
    assign _1452 = _1449 ? _1451 : _1450;
    assign _1446 = 7'b0000000;
    assign _1453 = { _1446,
                     _1452 };
    assign _1444 = _89[31:24];
    assign _1445 = { gnd,
                     _1444 };
    assign _1454 = _1445 + _1453;
    assign _1455 = _1454[8:8];
    assign _1458 = _1455 ? _1457 : _1456;
    assign _1481 = { _1458,
                     _1473,
                     _1480 };
    assign _8 = host_cov_wdata;
    assign _1482 = _1443 ? _1481 : _8;
    assign _1495 = _1443 | f_host_cov_we;
    assign _1493 = ~ f_sweeping;
    assign _1488 = ~ _1430;
    assign _1486 = ~ _1443;
    assign _1485 = _58 & _1484;
    assign _1487 = _1485 & _1486;
    assign _1489 = _1487 & _1488;
    assign f_host_cov_we = _1489 & _1493;
    assign _1497 = ~ f_host_cov_we;
    assign _1496 = ~ _1443;
    assign _1498 = _1496 & _1497;
    assign _12 = _1438;
    always @(posedge _410) begin
        if (_408)
            _1502 <= _1459;
        else
            _1502 <= _12;
    end
    assign _14 = host_cov_addr;
    assign _1499 = _1430 ? _1438 : _14;
    assign _1503 = _1443 ? _1502 : _1499;
    assign _17 = host_rec_wdata;
    assign _2272 = _403[7:0];
    assign _2270 = 4'b0000;
    assign _2269 = _2192[3:0];
    assign _2271 = _2269 == _2270;
    assign _2273 = _2271 ? _2197 : _2272;
    assign _2267 = _403[15:8];
    assign _2265 = 4'b0001;
    assign _2264 = _2192[3:0];
    assign _2266 = _2264 == _2265;
    assign _2268 = _2266 ? _2197 : _2267;
    assign _2262 = _403[23:16];
    assign _2260 = 4'b0010;
    assign _2259 = _2192[3:0];
    assign _2261 = _2259 == _2260;
    assign _2263 = _2261 ? _2197 : _2262;
    assign _2257 = _403[31:24];
    assign _2255 = 4'b0011;
    assign _2254 = _2192[3:0];
    assign _2256 = _2254 == _2255;
    assign _2258 = _2256 ? _2197 : _2257;
    assign _2252 = _403[39:32];
    assign _2250 = 4'b0100;
    assign _2249 = _2192[3:0];
    assign _2251 = _2249 == _2250;
    assign _2253 = _2251 ? _2197 : _2252;
    assign _2247 = _403[47:40];
    assign _2245 = 4'b0101;
    assign _2244 = _2192[3:0];
    assign _2246 = _2244 == _2245;
    assign _2248 = _2246 ? _2197 : _2247;
    assign _2242 = _403[55:48];
    assign _2240 = 4'b0110;
    assign _2239 = _2192[3:0];
    assign _2241 = _2239 == _2240;
    assign _2243 = _2241 ? _2197 : _2242;
    assign _2237 = _403[63:56];
    assign _2235 = 4'b0111;
    assign _2234 = _2192[3:0];
    assign _2236 = _2234 == _2235;
    assign _2238 = _2236 ? _2197 : _2237;
    assign _2232 = _403[71:64];
    assign _2230 = 4'b1000;
    assign _2229 = _2192[3:0];
    assign _2231 = _2229 == _2230;
    assign _2233 = _2231 ? _2197 : _2232;
    assign _2227 = _403[79:72];
    assign _2225 = 4'b1001;
    assign _2224 = _2192[3:0];
    assign _2226 = _2224 == _2225;
    assign _2228 = _2226 ? _2197 : _2227;
    assign _2222 = _403[87:80];
    assign _2220 = 4'b1010;
    assign _2219 = _2192[3:0];
    assign _2221 = _2219 == _2220;
    assign _2223 = _2221 ? _2197 : _2222;
    assign _2217 = _403[95:88];
    assign _2215 = 4'b1011;
    assign _2214 = _2192[3:0];
    assign _2216 = _2214 == _2215;
    assign _2218 = _2216 ? _2197 : _2217;
    assign _2212 = _403[103:96];
    assign _2210 = 4'b1100;
    assign _2209 = _2192[3:0];
    assign _2211 = _2209 == _2210;
    assign _2213 = _2211 ? _2197 : _2212;
    assign _2207 = _403[111:104];
    assign _2205 = 4'b1101;
    assign _2204 = _2192[3:0];
    assign _2206 = _2204 == _2205;
    assign _2208 = _2206 ? _2197 : _2207;
    assign _2202 = _403[119:112];
    assign _2200 = 4'b1110;
    assign _2199 = _2192[3:0];
    assign _2201 = _2199 == _2200;
    assign _2203 = _2201 ? _2197 : _2202;
    assign _19 = host_pkt_wdata;
    assign _1521 = _1517 ? _19 : _1520;
    assign _20 = _1521;
    always @(posedge _410) begin
        if (_408)
            _1520 <= _1459;
        else
            _1520 <= _20;
    end
    assign _1861 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _21 = _1861;
    always @(posedge _410) begin
        if (_408)
            f_pkt_wd1 <= _1459;
        else
            f_pkt_wd1 <= _21;
    end
    assign _2182 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _22 = _2182;
    always @(posedge _410) begin
        if (_408)
            f_pkt_wd0 <= _1459;
        else
            f_pkt_wd0 <= _22;
    end
    always @* begin
        case (_1811)
        0:
            _2197 <= f_pkt_wd0;
        1:
            _2197 <= f_pkt_wd1;
        2:
            _2197 <= _1520;
        default:
            _2197 <= _1520;
        endcase
    end
    assign _2196 = _403[127:120];
    assign _2194 = 4'b1111;
    assign _2193 = _2192[3:0];
    assign _2195 = _2193 == _2194;
    assign _2198 = _2195 ? _2197 : _2196;
    assign _2274 = { _2198,
                     _2203,
                     _2208,
                     _2213,
                     _2218,
                     _2223,
                     _2228,
                     _2233,
                     _2238,
                     _2243,
                     _2248,
                     _2253,
                     _2258,
                     _2263,
                     _2268,
                     _2273 };
    assign _2275 = f_store_we ? _17 : _2274;
    assign _2276 = f_store_we | f_rmw_go;
    assign _2330 = f_pkt_g0 | f_pkt_g1;
    assign _2341 = _2330 | f_pkt_gh;
    assign _2277 = f_fetch_rd | f_sweeping;
    assign _2342 = _2277 | _2341;
    assign _2357 = f_beat[1:0];
    assign _2358 = { _1434,
                     _2357 };
    assign _2355 = f_sw_cnt[11:4];
    assign _27 = host_rec_waddr;
    assign _2350 = _2349[11:4];
    assign _2351 = f_store_we ? _27 : _2350;
    assign _2356 = f_sweeping ? _2355 : _2351;
    assign _2359 = f_fetch_rd ? _2358 : _2356;
    assign _2360 = { _1819,
                     _2140 };
    assign _2387 = _2363 ? _2386 : _2366;
    assign _31 = _2387;
    always @(posedge _410) begin
        if (_408)
            _2366 <= _1459;
        else
            _2366 <= _31;
    end
    assign _2424 = 3'b001;
    assign _2425 = _2423 ? _2424 : _2414;
    assign _2412 = 3'b100;
    assign _2411 = 3'b010;
    assign _2413 = f_lane0_out ? _2412 : _2411;
    assign _2414 = _2407 ? _2413 : _2410;
    assign _2426 = _2042 ? _2425 : _2414;
    assign _2428 = _2392 ? _1305 : _2426;
    assign _2430 = _2390 ? _1305 : _2428;
    assign _34 = _2430;
    always @(posedge _410) begin
        if (_408)
            _2410 <= _1305;
        else
            _2410 <= _34;
    end
    assign _2475 = { _832,
                     _835,
                     _838,
                     _841,
                     gnd,
                     _2410 };
    assign _2468 = _2466 ? _2424 : _2457;
    assign _2456 = f_lane1_out ? _2412 : _2411;
    assign _2457 = _2450 ? _2456 : _2453;
    assign _2469 = _1705 ? _2468 : _2457;
    assign _2471 = _2435 ? _1305 : _2469;
    assign _2473 = _2433 ? _1305 : _2471;
    assign _35 = _2473;
    always @(posedge _410) begin
        if (_408)
            _2453 <= _1305;
        else
            _2453 <= _35;
    end
    assign _2474 = { _846,
                     _849,
                     _852,
                     _855,
                     gnd,
                     _2453 };
    assign _2476 = { _2474,
                     _2475 };
    assign _2504 = 8'b00000001;
    assign _2505 = _2499 + _2504;
    assign _2501 = _2499 == _1457;
    assign _2502 = ~ _2501;
    assign _2493 = ~ _2081;
    assign _2490 = _2116 == _1305;
    assign _2491 = ~ _2490;
    assign _2487 = _1863 | _832;
    assign _2484 = ~ _2083;
    assign _2485 = _2390 & _2484;
    assign _2486 = _2485 & _382;
    assign _2488 = _2486 & _2487;
    assign _2492 = _2488 & _2491;
    assign _2494 = _2492 & _2493;
    assign _2483 = _2479 & _2482;
    assign _2495 = _2483 | _2494;
    assign _2496 = _2495 | _72;
    assign _2503 = _2496 & _2502;
    assign _2506 = _2503 ? _2505 : _2499;
    assign _2508 = _42 ? _1459 : _2506;
    assign _37 = _2508;
    always @(posedge _410) begin
        if (_408)
            _2499 <= _1459;
        else
            _2499 <= _37;
    end
    assign _2544 = _2538 + _2504;
    assign _2540 = _2538 == _1457;
    assign _2541 = ~ _2540;
    assign _2532 = ~ _1744;
    assign _2529 = _1779 == _1305;
    assign _2530 = ~ _2529;
    assign _2526 = _1523 | _846;
    assign _2523 = ~ _1746;
    assign _2524 = _2433 & _2523;
    assign _2525 = _2524 & _328;
    assign _2527 = _2525 & _2526;
    assign _2531 = _2527 & _2530;
    assign _2533 = _2531 & _2532;
    assign _2482 = _386 ? _2481 : _809;
    assign _2521 = _2518 & _2482;
    assign _2522 = _2520 | _2521;
    assign _2534 = _2522 | _2533;
    assign _2535 = _2534 | _71;
    assign _2542 = _2535 & _2541;
    assign _2545 = _2542 ? _2544 : _2538;
    assign _2547 = _42 ? _1459 : _2545;
    assign _38 = _2547;
    always @(posedge _410) begin
        if (_408)
            _2538 <= _1459;
        else
            _2538 <= _38;
    end
    assign _2604 = _2598 + _2504;
    assign _2600 = _2598 == _1457;
    assign _2601 = ~ _2600;
    assign _2594 = _2591 & _809;
    assign _2595 = _2593 | _2594;
    assign _2602 = _2595 & _2601;
    assign _2605 = _2602 ? _2604 : _2598;
    assign _2607 = _42 ? _1459 : _2605;
    assign _39 = _2607;
    always @(posedge _410) begin
        if (_408)
            _2598 <= _1459;
        else
            _2598 <= _39;
    end
    assign _2619 = _2613 + _2504;
    assign _2615 = _2613 == _1457;
    assign _2616 = ~ _2615;
    assign _2617 = _2610 & _2616;
    assign _2620 = _2617 ? _2619 : _2613;
    assign _2622 = _42 ? _1459 : _2620;
    assign _40 = _2622;
    always @(posedge _410) begin
        if (_408)
            _2613 <= _1459;
        else
            _2613 <= _40;
    end
    assign _2635 = _2629 + _2504;
    assign _2631 = _2629 == _1457;
    assign _2632 = ~ _2631;
    assign _2633 = _2626 & _2632;
    assign _2636 = _2633 ? _2635 : _2629;
    assign _42 = host_drop_clear;
    assign _2638 = _42 ? _1459 : _2636;
    assign _43 = _2638;
    always @(posedge _410) begin
        if (_408)
            _2629 <= _1459;
        else
            _2629 <= _43;
    end
    assign _2639 = { _2629,
                     _2613,
                     _2598,
                     _2538,
                     _2499 };
    assign _2690 = 1'b1;
    assign _2652 = f_act_en & _2651;
    assign _2686 = _2652 & _2685;
    assign _2691 = _2686 ? _2690 : _2689;
    assign _2693 = _60 ? _1297 : _2691;
    assign _45 = _2693;
    always @(posedge _410) begin
        if (_408)
            _2689 <= _1297;
        else
            _2689 <= _45;
    end
    assign _2697 = { _2313,
                     _2287 };
    assign _2758 = _2754 ? _2746 : _2757;
    assign _2760 = _60 ? _1305 : _2758;
    assign _50 = _2760;
    always @(posedge _410) begin
        if (_408)
            _2757 <= _1305;
        else
            _2757 <= _50;
    end
    assign _2753 = ~ _2752;
    assign _2743 = _2700 ? _2424 : _2411;
    assign _2739 = 3'b011;
    assign _2740 = _2713 ? _2739 : _2412;
    assign _2744 = _2708 ? _2743 : _2740;
    assign _2735 = 3'b101;
    assign _2734 = 3'b110;
    assign _2736 = _2727 ? _2735 : _2734;
    assign _2733 = 3'b111;
    assign _2737 = _2729 ? _2736 : _2733;
    assign _2745 = _2723 ? _2744 : _2737;
    assign _2728 = _182 & _386;
    assign _2724 = _311 | _58;
    assign _2725 = _2724 | _56;
    assign _2726 = _2725 | _262;
    assign _2727 = f_sweeping & _2726;
    assign _2729 = _2727 | _2728;
    assign _2730 = _2729 | _1513;
    assign _2719 = f_image_valid & _2718;
    assign _2720 = ~ _2719;
    assign _2721 = _424 & _2720;
    assign _2711 = _53[1:1];
    assign _2712 = _2711 & _2313;
    assign _53 = host_lane_we;
    assign _2709 = _53[0:0];
    assign _2710 = _2709 & _2287;
    assign _2713 = _2710 | _2712;
    assign _2722 = _2713 | _2721;
    assign _54 = _1430;
    always @(posedge _410) begin
        if (_408)
            _1443 <= _1297;
        else
            _1443 <= _54;
    end
    assign _2705 = _1430 | _1443;
    assign _2704 = _58 & _1484;
    assign _2706 = _2704 & _2705;
    assign _2702 = ~ _1484;
    assign _56 = host_cov_re;
    assign _58 = host_cov_we;
    assign _2701 = _58 | _56;
    assign _2703 = _2701 & _2702;
    assign _2707 = _2703 | _2706;
    assign _2699 = ~ _1484;
    assign _2698 = _311 | _308;
    assign _2700 = _2698 & _2699;
    assign _2708 = _2700 | _2707;
    assign _2723 = _2708 | _2722;
    assign _2731 = _2723 | _2730;
    assign _2746 = _2731 ? _2745 : _1305;
    assign _2748 = _2746 == _1305;
    assign _2749 = ~ _2748;
    assign _2754 = _2749 & _2753;
    assign _2762 = _2754 ? _2690 : _2752;
    assign _60 = host_err_clear;
    assign _2764 = _60 ? _1297 : _2762;
    assign _61 = _2764;
    always @(posedge _410) begin
        if (_408)
            _2752 <= _1297;
        else
            _2752 <= _61;
    end
    assign _63 = _1435;
    always @(posedge _410) begin
        if (_408)
            _1438 <= _1459;
        else
            _1438 <= _63;
    end
    assign _1435 = { _1434,
                     f_winner };
    assign _2624 = _1435 == _1438;
    assign _2625 = ~ _2624;
    assign _2765 = ~ _1430;
    assign _2766 = _1427 & _2765;
    assign _64 = _2766;
    always @(posedge _410) begin
        if (_408)
            _1430 <= _1297;
        else
            _1430 <= _64;
    end
    assign _66 = host_cover_en;
    assign _1427 = _1426 & _66;
    assign _2623 = _1427 & _1430;
    assign _2626 = _2623 & _2625;
    assign _2773 = _2626 ? _2690 : _2771;
    assign _2775 = _2768 ? _1297 : _2773;
    assign _67 = _2775;
    always @(posedge _410) begin
        if (_408)
            _2771 <= _1297;
        else
            _2771 <= _67;
    end
    assign _2610 = _111 & _2609;
    assign _2780 = _2610 ? _2690 : _2778;
    assign _2782 = _2768 ? _1297 : _2780;
    assign _69 = _2782;
    always @(posedge _410) begin
        if (_408)
            _2778 <= _1297;
        else
            _2778 <= _69;
    end
    assign _2783 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _2783;
    assign _71 = f_pkt_drop1;
    assign _2785 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _2785;
    assign _72 = f_pkt_drop0;
    assign _2792 = _72 | _71;
    assign _2790 = _387 & _2481;
    assign _2592 = ~ _2591;
    assign _2585 = _2550 & f_eng_push;
    assign _2593 = _2585 & _2592;
    assign _2519 = ~ _2518;
    assign _2515 = _2511 & _2514;
    assign _2520 = _2515 & _2519;
    assign _2787 = _2520 | _2593;
    assign _73 = _2787;
    assign _2788 = f_rx_push & _809;
    assign _2789 = _2788 | _73;
    assign _2791 = _2789 | _2790;
    assign _2793 = _2791 | _2792;
    assign _2798 = _2793 ? _2690 : _2796;
    assign _2800 = _2768 ? _1297 : _2798;
    assign _74 = _2800;
    always @(posedge _410) begin
        if (_408)
            _2796 <= _1297;
        else
            _2796 <= _74;
    end
    assign _2804 = _539[61:61];
    assign _2805 = f_entry_now & _2804;
    assign _2810 = _2805 ? _2690 : _2808;
    assign _78 = host_irq_ack;
    assign _2812 = _78 ? _1297 : _2810;
    assign _2814 = _2768 ? _1297 : _2812;
    assign _79 = _2814;
    always @(posedge _410) begin
        if (_408)
            _2808 <= _1297;
        else
            _2808 <= _79;
    end
    assign _2843 = f_policy == _2842;
    assign _2845 = _2843 ? _2690 : _2803;
    assign _2841 = f_policy == _3642;
    assign _2847 = _2841 ? _2690 : _2845;
    assign _2848 = f_viol_now ? _2847 : _2803;
    assign _2849 = _1426 ? _2803 : _2848;
    assign _2816 = _432 == _1451;
    assign _2850 = _2816 ? _2849 : _2803;
    assign _2852 = _2768 ? _1297 : _2850;
    assign _80 = _2852;
    always @(posedge _410) begin
        if (_408)
            _2803 <= _1297;
        else
            _2803 <= _80;
    end
    assign _2867 = ~ _2866;
    assign _82 = host_tx_wm;
    assign _2860 = { gnd,
                     _82 };
    assign _2861 = _2860 < _388;
    assign _2862 = ~ _2861;
    assign _84 = host_tx_wm_en;
    assign _2863 = _84 & _2862;
    assign _2855 = 5'b00001;
    assign _2853 = 5'b00000;
    assign _86 = host_rx_wm;
    assign _2854 = _86 == _2853;
    assign _2856 = _2854 ? _2855 : _86;
    assign _2857 = { gnd,
                     _2856 };
    assign _2858 = _178 < _2857;
    assign _2859 = ~ _2858;
    assign _2864 = _2859 | _2863;
    assign _2868 = _2864 | _2867;
    assign _2869 = _2868 | _2803;
    assign _2870 = _2869 | _2808;
    assign _89 = ram_cov_rdata;
    assign _2873 = 32'b00000000000000000000000000000000;
    assign _2871 = ~ f_sweeping;
    assign _2872 = _1484 & _2871;
    assign _2874 = _2872 ? _89 : _2873;
    assign _3424 = _2879 == _2733;
    assign _3425 = _2876 & _3424;
    assign _3422 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _410) begin
        if (_408)
            _3426 <= _3422;
        else
            if (_3425)
                _3426 <= _110;
    end
    assign _3418 = _2879 == _2734;
    assign _3419 = _2876 & _3418;
    always @(posedge _410) begin
        if (_408)
            _3420 <= _3422;
        else
            if (_3419)
                _3420 <= _110;
    end
    assign _3412 = _2879 == _2735;
    assign _3413 = _2876 & _3412;
    always @(posedge _410) begin
        if (_408)
            _3414 <= _3422;
        else
            if (_3413)
                _3414 <= _110;
    end
    assign _3406 = _2879 == _2412;
    assign _3407 = _2876 & _3406;
    always @(posedge _410) begin
        if (_408)
            _3408 <= _3422;
        else
            if (_3407)
                _3408 <= _110;
    end
    assign _3400 = _2879 == _2739;
    assign _3401 = _2876 & _3400;
    always @(posedge _410) begin
        if (_408)
            _3402 <= _3422;
        else
            if (_3401)
                _3402 <= _110;
    end
    assign _3394 = _2879 == _2411;
    assign _3395 = _2876 & _3394;
    always @(posedge _410) begin
        if (_408)
            _3396 <= _3422;
        else
            if (_3395)
                _3396 <= _110;
    end
    assign _3388 = _2879 == _2424;
    assign _3389 = _2876 & _3388;
    always @(posedge _410) begin
        if (_408)
            _3390 <= _3422;
        else
            if (_3389)
                _3390 <= _110;
    end
    assign _2881 = _2879 + _2424;
    assign _2882 = _2876 ? _2881 : _2879;
    assign _92 = _2882;
    always @(posedge _410) begin
        if (_408)
            _2879 <= _1305;
        else
            _2879 <= _92;
    end
    assign _3382 = _2879 == _1305;
    assign _3383 = _2876 & _3382;
    assign _3349 = _3240 - _3345;
    assign _2890 = 29'b11111111111111111111111111111;
    assign _2889 = 29'b00000000000000000000000000000;
    assign _2892 = 29'b00000000000000000000000000001;
    assign _2893 = ts_hi_m1 + _2892;
    assign _2886 = ts_reg[2:0];
    assign _2888 = _2886 == _2733;
    assign _2894 = _2888 ? _2893 : ts_hi_m1;
    assign _93 = _2894;
    always @(posedge _410) begin
        if (_408)
            ts_hi_m1 <= _2890;
        else
            ts_hi_m1 <= _93;
    end
    assign _3347 = ts_reg[31:3];
    assign _2912 = _2899 + _2424;
    assign _2908 = _2899 == _2733;
    assign _2909 = ~ _2908;
    assign _2906 = _909[0:0];
    assign _2910 = _2906 & _2909;
    assign _2913 = _2910 ? _2912 : _2899;
    assign _2903 = _909[0:0];
    assign _2904 = ~ _2903;
    assign _2901 = f_changed[0:0];
    assign _2900 = f_chg_now[0:0];
    assign _2902 = _2900 & _2901;
    assign _2905 = _2902 & _2904;
    assign _2915 = _2905 ? _2424 : _2913;
    assign _2896 = _432 == _1450;
    assign _2916 = _2896 ? _2915 : _2899;
    assign _94 = _2916;
    always @(posedge _410) begin
        if (_408)
            _2899 <= _1305;
        else
            _2899 <= _94;
    end
    assign _3338 = _909[0:0];
    assign _3340 = _3338 ? _2899 : _1305;
    assign _2933 = _2920 + _2424;
    assign _2929 = _2920 == _2733;
    assign _2930 = ~ _2929;
    assign _2927 = _909[1:1];
    assign _2931 = _2927 & _2930;
    assign _2934 = _2931 ? _2933 : _2920;
    assign _2924 = _909[1:1];
    assign _2925 = ~ _2924;
    assign _2922 = f_changed[1:1];
    assign _2921 = f_chg_now[1:1];
    assign _2923 = _2921 & _2922;
    assign _2926 = _2923 & _2925;
    assign _2936 = _2926 ? _2424 : _2934;
    assign _2917 = _432 == _1450;
    assign _2937 = _2917 ? _2936 : _2920;
    assign _95 = _2937;
    always @(posedge _410) begin
        if (_408)
            _2920 <= _1305;
        else
            _2920 <= _95;
    end
    assign _3335 = _909[1:1];
    assign _3337 = _3335 ? _2920 : _1305;
    assign _3341 = _3297 ? _3340 : _3337;
    assign _2954 = _2941 + _2424;
    assign _2950 = _2941 == _2733;
    assign _2951 = ~ _2950;
    assign _2948 = _909[2:2];
    assign _2952 = _2948 & _2951;
    assign _2955 = _2952 ? _2954 : _2941;
    assign _2945 = _909[2:2];
    assign _2946 = ~ _2945;
    assign _2943 = f_changed[2:2];
    assign _2942 = f_chg_now[2:2];
    assign _2944 = _2942 & _2943;
    assign _2947 = _2944 & _2946;
    assign _2957 = _2947 ? _2424 : _2955;
    assign _2938 = _432 == _1450;
    assign _2958 = _2938 ? _2957 : _2941;
    assign _96 = _2958;
    always @(posedge _410) begin
        if (_408)
            _2941 <= _1305;
        else
            _2941 <= _96;
    end
    assign _3331 = _909[2:2];
    assign _3333 = _3331 ? _2941 : _1305;
    assign _2975 = _2962 + _2424;
    assign _2971 = _2962 == _2733;
    assign _2972 = ~ _2971;
    assign _2969 = _909[3:3];
    assign _2973 = _2969 & _2972;
    assign _2976 = _2973 ? _2975 : _2962;
    assign _2966 = _909[3:3];
    assign _2967 = ~ _2966;
    assign _2964 = f_changed[3:3];
    assign _2963 = f_chg_now[3:3];
    assign _2965 = _2963 & _2964;
    assign _2968 = _2965 & _2967;
    assign _2978 = _2968 ? _2424 : _2976;
    assign _2959 = _432 == _1450;
    assign _2979 = _2959 ? _2978 : _2962;
    assign _97 = _2979;
    always @(posedge _410) begin
        if (_408)
            _2962 <= _1305;
        else
            _2962 <= _97;
    end
    assign _3328 = _909[3:3];
    assign _3330 = _3328 ? _2962 : _1305;
    assign _3334 = _3300 ? _3333 : _3330;
    assign _3342 = _3299 ? _3341 : _3334;
    assign _2996 = _2983 + _2424;
    assign _2992 = _2983 == _2733;
    assign _2993 = ~ _2992;
    assign _2990 = _909[4:4];
    assign _2994 = _2990 & _2993;
    assign _2997 = _2994 ? _2996 : _2983;
    assign _2987 = _909[4:4];
    assign _2988 = ~ _2987;
    assign _2985 = f_changed[4:4];
    assign _2984 = f_chg_now[4:4];
    assign _2986 = _2984 & _2985;
    assign _2989 = _2986 & _2988;
    assign _2999 = _2989 ? _2424 : _2997;
    assign _2980 = _432 == _1450;
    assign _3000 = _2980 ? _2999 : _2983;
    assign _98 = _3000;
    always @(posedge _410) begin
        if (_408)
            _2983 <= _1305;
        else
            _2983 <= _98;
    end
    assign _3323 = _909[4:4];
    assign _3325 = _3323 ? _2983 : _1305;
    assign _3017 = _3004 + _2424;
    assign _3013 = _3004 == _2733;
    assign _3014 = ~ _3013;
    assign _3011 = _909[5:5];
    assign _3015 = _3011 & _3014;
    assign _3018 = _3015 ? _3017 : _3004;
    assign _3008 = _909[5:5];
    assign _3009 = ~ _3008;
    assign _3006 = f_changed[5:5];
    assign _3005 = f_chg_now[5:5];
    assign _3007 = _3005 & _3006;
    assign _3010 = _3007 & _3009;
    assign _3020 = _3010 ? _2424 : _3018;
    assign _3001 = _432 == _1450;
    assign _3021 = _3001 ? _3020 : _3004;
    assign _99 = _3021;
    always @(posedge _410) begin
        if (_408)
            _3004 <= _1305;
        else
            _3004 <= _99;
    end
    assign _3320 = _909[5:5];
    assign _3322 = _3320 ? _3004 : _1305;
    assign _3326 = _3304 ? _3325 : _3322;
    assign _3038 = _3025 + _2424;
    assign _3034 = _3025 == _2733;
    assign _3035 = ~ _3034;
    assign _3032 = _909[6:6];
    assign _3036 = _3032 & _3035;
    assign _3039 = _3036 ? _3038 : _3025;
    assign _3029 = _909[6:6];
    assign _3030 = ~ _3029;
    assign _3027 = f_changed[6:6];
    assign _3026 = f_chg_now[6:6];
    assign _3028 = _3026 & _3027;
    assign _3031 = _3028 & _3030;
    assign _3041 = _3031 ? _2424 : _3039;
    assign _3022 = _432 == _1450;
    assign _3042 = _3022 ? _3041 : _3025;
    assign _100 = _3042;
    always @(posedge _410) begin
        if (_408)
            _3025 <= _1305;
        else
            _3025 <= _100;
    end
    assign _3316 = _909[6:6];
    assign _3318 = _3316 ? _3025 : _1305;
    assign _3059 = _3046 + _2424;
    assign _3055 = _3046 == _2733;
    assign _3056 = ~ _3055;
    assign _3053 = _909[7:7];
    assign _3057 = _3053 & _3056;
    assign _3060 = _3057 ? _3059 : _3046;
    assign _3050 = _909[7:7];
    assign _3051 = ~ _3050;
    assign _3048 = f_changed[7:7];
    assign _3047 = f_chg_now[7:7];
    assign _3049 = _3047 & _3048;
    assign _3052 = _3049 & _3051;
    assign _3062 = _3052 ? _2424 : _3060;
    assign _3043 = _432 == _1450;
    assign _3063 = _3043 ? _3062 : _3046;
    assign _101 = _3063;
    always @(posedge _410) begin
        if (_408)
            _3046 <= _1305;
        else
            _3046 <= _101;
    end
    assign _3313 = _909[7:7];
    assign _3315 = _3313 ? _3046 : _1305;
    assign _3319 = _3307 ? _3318 : _3315;
    assign _3327 = _3306 ? _3326 : _3319;
    assign _3343 = _3303 ? _3342 : _3327;
    assign _3308 = _938[7:7];
    assign _3307 = _938[6:6];
    assign _3309 = _3307 | _3308;
    assign _3305 = _938[5:5];
    assign _3304 = _938[4:4];
    assign _3306 = _3304 | _3305;
    assign _3310 = _3306 | _3309;
    assign _3301 = _938[3:3];
    assign _3300 = _938[2:2];
    assign _3302 = _3300 | _3301;
    assign _3298 = _938[1:1];
    assign _3297 = _938[0:0];
    assign _3299 = _3297 | _3298;
    assign _3303 = _3299 | _3302;
    assign _3311 = _3303 | _3310;
    assign _3344 = _3311 ? _3343 : _1305;
    assign _3081 = _3068 + _2424;
    assign _3077 = _3068 == _2733;
    assign _3078 = ~ _3077;
    assign _3075 = f_changed[0:0];
    assign _3079 = _3075 & _3078;
    assign _3082 = _3079 ? _3081 : _3068;
    assign _3072 = f_changed[0:0];
    assign _3073 = ~ _3072;
    assign _3071 = f_chg_now[0:0];
    assign _3074 = _3071 & _3073;
    assign _3084 = _3074 ? _2424 : _3082;
    assign _3065 = _432 == _1451;
    assign _3070 = _3065 ? _1305 : _3068;
    assign _3064 = _432 == _1450;
    assign _3085 = _3064 ? _3084 : _3070;
    assign _102 = _3085;
    always @(posedge _410) begin
        if (_408)
            _3068 <= _1305;
        else
            _3068 <= _102;
    end
    assign _3286 = f_watch[0:0];
    assign _3285 = f_changed[0:0];
    assign _3287 = _3285 & _3286;
    assign _3289 = _3287 ? _3068 : _1305;
    assign _3103 = _3090 + _2424;
    assign _3099 = _3090 == _2733;
    assign _3100 = ~ _3099;
    assign _3097 = f_changed[1:1];
    assign _3101 = _3097 & _3100;
    assign _3104 = _3101 ? _3103 : _3090;
    assign _3094 = f_changed[1:1];
    assign _3095 = ~ _3094;
    assign _3093 = f_chg_now[1:1];
    assign _3096 = _3093 & _3095;
    assign _3106 = _3096 ? _2424 : _3104;
    assign _3087 = _432 == _1451;
    assign _3092 = _3087 ? _1305 : _3090;
    assign _3086 = _432 == _1450;
    assign _3107 = _3086 ? _3106 : _3092;
    assign _103 = _3107;
    always @(posedge _410) begin
        if (_408)
            _3090 <= _1305;
        else
            _3090 <= _103;
    end
    assign _3281 = f_watch[1:1];
    assign _3280 = f_changed[1:1];
    assign _3282 = _3280 & _3281;
    assign _3284 = _3282 ? _3090 : _1305;
    assign _3290 = _3284 < _3289;
    assign _3291 = _3290 ? _3289 : _3284;
    assign _3125 = _3112 + _2424;
    assign _3121 = _3112 == _2733;
    assign _3122 = ~ _3121;
    assign _3119 = f_changed[2:2];
    assign _3123 = _3119 & _3122;
    assign _3126 = _3123 ? _3125 : _3112;
    assign _3116 = f_changed[2:2];
    assign _3117 = ~ _3116;
    assign _3115 = f_chg_now[2:2];
    assign _3118 = _3115 & _3117;
    assign _3128 = _3118 ? _2424 : _3126;
    assign _3109 = _432 == _1451;
    assign _3114 = _3109 ? _1305 : _3112;
    assign _3108 = _432 == _1450;
    assign _3129 = _3108 ? _3128 : _3114;
    assign _104 = _3129;
    always @(posedge _410) begin
        if (_408)
            _3112 <= _1305;
        else
            _3112 <= _104;
    end
    assign _3274 = f_watch[2:2];
    assign _3273 = f_changed[2:2];
    assign _3275 = _3273 & _3274;
    assign _3277 = _3275 ? _3112 : _1305;
    assign _3147 = _3134 + _2424;
    assign _3143 = _3134 == _2733;
    assign _3144 = ~ _3143;
    assign _3141 = f_changed[3:3];
    assign _3145 = _3141 & _3144;
    assign _3148 = _3145 ? _3147 : _3134;
    assign _3138 = f_changed[3:3];
    assign _3139 = ~ _3138;
    assign _3137 = f_chg_now[3:3];
    assign _3140 = _3137 & _3139;
    assign _3150 = _3140 ? _2424 : _3148;
    assign _3131 = _432 == _1451;
    assign _3136 = _3131 ? _1305 : _3134;
    assign _3130 = _432 == _1450;
    assign _3151 = _3130 ? _3150 : _3136;
    assign _105 = _3151;
    always @(posedge _410) begin
        if (_408)
            _3134 <= _1305;
        else
            _3134 <= _105;
    end
    assign _3269 = f_watch[3:3];
    assign _3268 = f_changed[3:3];
    assign _3270 = _3268 & _3269;
    assign _3272 = _3270 ? _3134 : _1305;
    assign _3278 = _3272 < _3277;
    assign _3279 = _3278 ? _3277 : _3272;
    assign _3292 = _3279 < _3291;
    assign _3293 = _3292 ? _3291 : _3279;
    assign _3169 = _3156 + _2424;
    assign _3165 = _3156 == _2733;
    assign _3166 = ~ _3165;
    assign _3163 = f_changed[4:4];
    assign _3167 = _3163 & _3166;
    assign _3170 = _3167 ? _3169 : _3156;
    assign _3160 = f_changed[4:4];
    assign _3161 = ~ _3160;
    assign _3159 = f_chg_now[4:4];
    assign _3162 = _3159 & _3161;
    assign _3172 = _3162 ? _2424 : _3170;
    assign _3153 = _432 == _1451;
    assign _3158 = _3153 ? _1305 : _3156;
    assign _3152 = _432 == _1450;
    assign _3173 = _3152 ? _3172 : _3158;
    assign _106 = _3173;
    always @(posedge _410) begin
        if (_408)
            _3156 <= _1305;
        else
            _3156 <= _106;
    end
    assign _3260 = f_watch[4:4];
    assign _3259 = f_changed[4:4];
    assign _3261 = _3259 & _3260;
    assign _3263 = _3261 ? _3156 : _1305;
    assign _3191 = _3178 + _2424;
    assign _3187 = _3178 == _2733;
    assign _3188 = ~ _3187;
    assign _3185 = f_changed[5:5];
    assign _3189 = _3185 & _3188;
    assign _3192 = _3189 ? _3191 : _3178;
    assign _3182 = f_changed[5:5];
    assign _3183 = ~ _3182;
    assign _3181 = f_chg_now[5:5];
    assign _3184 = _3181 & _3183;
    assign _3194 = _3184 ? _2424 : _3192;
    assign _3175 = _432 == _1451;
    assign _3180 = _3175 ? _1305 : _3178;
    assign _3174 = _432 == _1450;
    assign _3195 = _3174 ? _3194 : _3180;
    assign _107 = _3195;
    always @(posedge _410) begin
        if (_408)
            _3178 <= _1305;
        else
            _3178 <= _107;
    end
    assign _3255 = f_watch[5:5];
    assign _3254 = f_changed[5:5];
    assign _3256 = _3254 & _3255;
    assign _3258 = _3256 ? _3178 : _1305;
    assign _3264 = _3258 < _3263;
    assign _3265 = _3264 ? _3263 : _3258;
    assign _3213 = _3200 + _2424;
    assign _3209 = _3200 == _2733;
    assign _3210 = ~ _3209;
    assign _3207 = f_changed[6:6];
    assign _3211 = _3207 & _3210;
    assign _3214 = _3211 ? _3213 : _3200;
    assign _3204 = f_changed[6:6];
    assign _3205 = ~ _3204;
    assign _3203 = f_chg_now[6:6];
    assign _3206 = _3203 & _3205;
    assign _3216 = _3206 ? _2424 : _3214;
    assign _3197 = _432 == _1451;
    assign _3202 = _3197 ? _1305 : _3200;
    assign _3196 = _432 == _1450;
    assign _3217 = _3196 ? _3216 : _3202;
    assign _108 = _3217;
    always @(posedge _410) begin
        if (_408)
            _3200 <= _1305;
        else
            _3200 <= _108;
    end
    assign _3248 = f_watch[6:6];
    assign _3247 = f_changed[6:6];
    assign _3249 = _3247 & _3248;
    assign _3251 = _3249 ? _3200 : _1305;
    assign _3235 = _3222 + _2424;
    assign _3231 = _3222 == _2733;
    assign _3232 = ~ _3231;
    assign _3229 = f_changed[7:7];
    assign _3233 = _3229 & _3232;
    assign _3236 = _3233 ? _3235 : _3222;
    assign _3226 = f_changed[7:7];
    assign _3227 = ~ _3226;
    assign _3225 = f_chg_now[7:7];
    assign _3228 = _3225 & _3227;
    assign _3238 = _3228 ? _2424 : _3236;
    assign _3219 = _432 == _1451;
    assign _3224 = _3219 ? _1305 : _3222;
    assign _3218 = _432 == _1450;
    assign _3239 = _3218 ? _3238 : _3224;
    assign _109 = _3239;
    always @(posedge _410) begin
        if (_408)
            _3222 <= _1305;
        else
            _3222 <= _109;
    end
    assign _3243 = f_watch[7:7];
    assign _3242 = f_changed[7:7];
    assign _3244 = _3242 & _3243;
    assign _3246 = _3244 ? _3222 : _1305;
    assign _3252 = _3246 < _3251;
    assign _3253 = _3252 ? _3251 : _3246;
    assign _3266 = _3253 < _3265;
    assign _3267 = _3266 ? _3265 : _3253;
    assign _3294 = _3267 < _3293;
    assign _3295 = _3294 ? _3293 : _3267;
    assign _3296 = f_unexp_now ? _3295 : _1305;
    assign _3345 = f_amb_now ? _3344 : _3296;
    assign _3240 = ts_reg[2:0];
    assign _3346 = _3240 < _3345;
    assign _3348 = _3346 ? ts_hi_m1 : _3347;
    assign _3350 = { _3348,
                     _3349 };
    assign _3354 = { _3350,
                     _1434,
                     _3353,
                     _455 };
    always @(posedge _410) begin
        if (_408)
            _3357 <= _3422;
        else
            _3357 <= _3354;
    end
    assign _110 = _3357;
    always @(posedge _410) begin
        if (_408)
            _3384 <= _3422;
        else
            if (_3383)
                _3384 <= _110;
    end
    assign _3377 = _3375 + _2424;
    assign _3367 = _112 + _2265;
    assign _3365 = _112 - _2265;
    assign _3368 = _2876 ? _3367 : _3365;
    assign _2609 = _112 == _2230;
    assign _2875 = ~ _2609;
    always @(posedge _410) begin
        if (_408)
            _3360 <= _1297;
        else
            _3360 <= f_viol_now;
    end
    assign _111 = _3360;
    assign _2876 = _111 & _2875;
    assign _3363 = _2876 ^ _3362;
    assign _3369 = _3363 ? _3368 : _112;
    always @(posedge _410) begin
        if (_408)
            _3372 <= _2270;
        else
            _3372 <= _3369;
    end
    assign _112 = _3372;
    assign _2866 = _112 == _2270;
    assign _3361 = ~ _2866;
    assign _114 = host_vlog_pop;
    assign _3362 = _114 & _3361;
    assign _3378 = _3362 ? _3377 : _3375;
    assign _115 = _3378;
    always @(posedge _410) begin
        if (_408)
            _3375 <= _1305;
        else
            _3375 <= _115;
    end
    always @* begin
        case (_3375)
        0:
            _3427 <= _3384;
        1:
            _3427 <= _3390;
        2:
            _3427 <= _3396;
        3:
            _3427 <= _3402;
        4:
            _3427 <= _3408;
        5:
            _3427 <= _3414;
        6:
            _3427 <= _3420;
        default:
            _3427 <= _3426;
        endcase
    end
    assign _3634 = 5'b11111;
    assign _3635 = _3434 == _3634;
    assign _3636 = _3431 & _3635;
    always @(posedge _410) begin
        if (_408)
            _3637 <= _1459;
        else
            if (_3636)
                _3637 <= _213;
    end
    assign _3628 = 5'b11110;
    assign _3629 = _3434 == _3628;
    assign _3630 = _3431 & _3629;
    always @(posedge _410) begin
        if (_408)
            _3631 <= _1459;
        else
            if (_3630)
                _3631 <= _213;
    end
    assign _3622 = 5'b11101;
    assign _3623 = _3434 == _3622;
    assign _3624 = _3431 & _3623;
    always @(posedge _410) begin
        if (_408)
            _3625 <= _1459;
        else
            if (_3624)
                _3625 <= _213;
    end
    assign _3616 = 5'b11100;
    assign _3617 = _3434 == _3616;
    assign _3618 = _3431 & _3617;
    always @(posedge _410) begin
        if (_408)
            _3619 <= _1459;
        else
            if (_3618)
                _3619 <= _213;
    end
    assign _3610 = 5'b11011;
    assign _3611 = _3434 == _3610;
    assign _3612 = _3431 & _3611;
    always @(posedge _410) begin
        if (_408)
            _3613 <= _1459;
        else
            if (_3612)
                _3613 <= _213;
    end
    assign _3604 = 5'b11010;
    assign _3605 = _3434 == _3604;
    assign _3606 = _3431 & _3605;
    always @(posedge _410) begin
        if (_408)
            _3607 <= _1459;
        else
            if (_3606)
                _3607 <= _213;
    end
    assign _3598 = 5'b11001;
    assign _3599 = _3434 == _3598;
    assign _3600 = _3431 & _3599;
    always @(posedge _410) begin
        if (_408)
            _3601 <= _1459;
        else
            if (_3600)
                _3601 <= _213;
    end
    assign _3592 = 5'b11000;
    assign _3593 = _3434 == _3592;
    assign _3594 = _3431 & _3593;
    always @(posedge _410) begin
        if (_408)
            _3595 <= _1459;
        else
            if (_3594)
                _3595 <= _213;
    end
    assign _3586 = 5'b10111;
    assign _3587 = _3434 == _3586;
    assign _3588 = _3431 & _3587;
    always @(posedge _410) begin
        if (_408)
            _3589 <= _1459;
        else
            if (_3588)
                _3589 <= _213;
    end
    assign _3580 = 5'b10110;
    assign _3581 = _3434 == _3580;
    assign _3582 = _3431 & _3581;
    always @(posedge _410) begin
        if (_408)
            _3583 <= _1459;
        else
            if (_3582)
                _3583 <= _213;
    end
    assign _3574 = 5'b10101;
    assign _3575 = _3434 == _3574;
    assign _3576 = _3431 & _3575;
    always @(posedge _410) begin
        if (_408)
            _3577 <= _1459;
        else
            if (_3576)
                _3577 <= _213;
    end
    assign _3568 = 5'b10100;
    assign _3569 = _3434 == _3568;
    assign _3570 = _3431 & _3569;
    always @(posedge _410) begin
        if (_408)
            _3571 <= _1459;
        else
            if (_3570)
                _3571 <= _213;
    end
    assign _3562 = 5'b10011;
    assign _3563 = _3434 == _3562;
    assign _3564 = _3431 & _3563;
    always @(posedge _410) begin
        if (_408)
            _3565 <= _1459;
        else
            if (_3564)
                _3565 <= _213;
    end
    assign _3556 = 5'b10010;
    assign _3557 = _3434 == _3556;
    assign _3558 = _3431 & _3557;
    always @(posedge _410) begin
        if (_408)
            _3559 <= _1459;
        else
            if (_3558)
                _3559 <= _213;
    end
    assign _3550 = 5'b10001;
    assign _3551 = _3434 == _3550;
    assign _3552 = _3431 & _3551;
    always @(posedge _410) begin
        if (_408)
            _3553 <= _1459;
        else
            if (_3552)
                _3553 <= _213;
    end
    assign _3544 = 5'b10000;
    assign _3545 = _3434 == _3544;
    assign _3546 = _3431 & _3545;
    always @(posedge _410) begin
        if (_408)
            _3547 <= _1459;
        else
            if (_3546)
                _3547 <= _213;
    end
    assign _3538 = 5'b01111;
    assign _3539 = _3434 == _3538;
    assign _3540 = _3431 & _3539;
    always @(posedge _410) begin
        if (_408)
            _3541 <= _1459;
        else
            if (_3540)
                _3541 <= _213;
    end
    assign _3532 = 5'b01110;
    assign _3533 = _3434 == _3532;
    assign _3534 = _3431 & _3533;
    always @(posedge _410) begin
        if (_408)
            _3535 <= _1459;
        else
            if (_3534)
                _3535 <= _213;
    end
    assign _3526 = 5'b01101;
    assign _3527 = _3434 == _3526;
    assign _3528 = _3431 & _3527;
    always @(posedge _410) begin
        if (_408)
            _3529 <= _1459;
        else
            if (_3528)
                _3529 <= _213;
    end
    assign _3520 = 5'b01100;
    assign _3521 = _3434 == _3520;
    assign _3522 = _3431 & _3521;
    always @(posedge _410) begin
        if (_408)
            _3523 <= _1459;
        else
            if (_3522)
                _3523 <= _213;
    end
    assign _3514 = 5'b01011;
    assign _3515 = _3434 == _3514;
    assign _3516 = _3431 & _3515;
    always @(posedge _410) begin
        if (_408)
            _3517 <= _1459;
        else
            if (_3516)
                _3517 <= _213;
    end
    assign _3508 = 5'b01010;
    assign _3509 = _3434 == _3508;
    assign _3510 = _3431 & _3509;
    always @(posedge _410) begin
        if (_408)
            _3511 <= _1459;
        else
            if (_3510)
                _3511 <= _213;
    end
    assign _3502 = 5'b01001;
    assign _3503 = _3434 == _3502;
    assign _3504 = _3431 & _3503;
    always @(posedge _410) begin
        if (_408)
            _3505 <= _1459;
        else
            if (_3504)
                _3505 <= _213;
    end
    assign _3496 = 5'b01000;
    assign _3497 = _3434 == _3496;
    assign _3498 = _3431 & _3497;
    always @(posedge _410) begin
        if (_408)
            _3499 <= _1459;
        else
            if (_3498)
                _3499 <= _213;
    end
    assign _3490 = 5'b00111;
    assign _3491 = _3434 == _3490;
    assign _3492 = _3431 & _3491;
    always @(posedge _410) begin
        if (_408)
            _3493 <= _1459;
        else
            if (_3492)
                _3493 <= _213;
    end
    assign _3484 = 5'b00110;
    assign _3485 = _3434 == _3484;
    assign _3486 = _3431 & _3485;
    always @(posedge _410) begin
        if (_408)
            _3487 <= _1459;
        else
            if (_3486)
                _3487 <= _213;
    end
    assign _3478 = 5'b00101;
    assign _3479 = _3434 == _3478;
    assign _3480 = _3431 & _3479;
    always @(posedge _410) begin
        if (_408)
            _3481 <= _1459;
        else
            if (_3480)
                _3481 <= _213;
    end
    assign _3472 = 5'b00100;
    assign _3473 = _3434 == _3472;
    assign _3474 = _3431 & _3473;
    always @(posedge _410) begin
        if (_408)
            _3475 <= _1459;
        else
            if (_3474)
                _3475 <= _213;
    end
    assign _3466 = 5'b00011;
    assign _3467 = _3434 == _3466;
    assign _3468 = _3431 & _3467;
    always @(posedge _410) begin
        if (_408)
            _3469 <= _1459;
        else
            if (_3468)
                _3469 <= _213;
    end
    assign _3460 = 5'b00010;
    assign _3461 = _3434 == _3460;
    assign _3462 = _3431 & _3461;
    always @(posedge _410) begin
        if (_408)
            _3463 <= _1459;
        else
            if (_3462)
                _3463 <= _213;
    end
    assign _3455 = _3434 == _2855;
    assign _3456 = _3431 & _3455;
    always @(posedge _410) begin
        if (_408)
            _3457 <= _1459;
        else
            if (_3456)
                _3457 <= _213;
    end
    assign _3436 = _3434 + _2855;
    assign _3437 = _3431 ? _3436 : _3434;
    assign _118 = _3437;
    always @(posedge _410) begin
        if (_408)
            _3434 <= _2853;
        else
            _3434 <= _118;
    end
    assign _3449 = _3434 == _2853;
    assign _3450 = _3431 & _3449;
    always @(posedge _410) begin
        if (_408)
            _3451 <= _1459;
        else
            if (_3450)
                _3451 <= _213;
    end
    assign _3444 = _3442 + _2855;
    assign _3445 = _3439 ? _3444 : _3442;
    assign _119 = _3445;
    always @(posedge _410) begin
        if (_408)
            _3442 <= _2853;
        else
            _3442 <= _119;
    end
    always @* begin
        case (_3442)
        0:
            _3638 <= _3451;
        1:
            _3638 <= _3457;
        2:
            _3638 <= _3463;
        3:
            _3638 <= _3469;
        4:
            _3638 <= _3475;
        5:
            _3638 <= _3481;
        6:
            _3638 <= _3487;
        7:
            _3638 <= _3493;
        8:
            _3638 <= _3499;
        9:
            _3638 <= _3505;
        10:
            _3638 <= _3511;
        11:
            _3638 <= _3517;
        12:
            _3638 <= _3523;
        13:
            _3638 <= _3529;
        14:
            _3638 <= _3535;
        15:
            _3638 <= _3541;
        16:
            _3638 <= _3547;
        17:
            _3638 <= _3553;
        18:
            _3638 <= _3559;
        19:
            _3638 <= _3565;
        20:
            _3638 <= _3571;
        21:
            _3638 <= _3577;
        22:
            _3638 <= _3583;
        23:
            _3638 <= _3589;
        24:
            _3638 <= _3595;
        25:
            _3638 <= _3601;
        26:
            _3638 <= _3607;
        27:
            _3638 <= _3613;
        28:
            _3638 <= _3619;
        29:
            _3638 <= _3625;
        30:
            _3638 <= _3631;
        default:
            _3638 <= _3637;
        endcase
    end
    assign _3639 = 32'b00000000000000000000000000000001;
    assign _3640 = ts_reg + _3639;
    assign _123 = _3640;
    always @(posedge _410) begin
        if (_408)
            ts_reg <= _2873;
        else
            ts_reg <= _123;
    end
    assign _3642 = 2'b00;
    assign _3351 = { _2830,
                     f_unexp_now };
    assign _3353 = f_amb_now ? _3642 : _3351;
    always @(posedge _410) begin
        if (_408)
            _3643 <= _3642;
        else
            _3643 <= _3353;
    end
    always @(posedge _410) begin
        if (_408)
            _3646 <= _1297;
        else
            _3646 <= f_viol_now;
    end
    always @(posedge _410) begin
        if (_408)
            _3649 <= _3642;
        else
            _3649 <= f_winner;
    end
    always @(posedge _410) begin
        if (_408)
            _3652 <= _1297;
        else
            _3652 <= _1426;
    end
    assign _3653 = _539[60:60];
    assign _3654 = f_in_eval & _3653;
    assign _3655 = ~ _1484;
    assign _3796 = _136 & _3795;
    assign _3797 = ~ _3796;
    assign _3677 = _539[23:16];
    assign _3675 = _932[86:79];
    assign _3674 = _926[86:79];
    assign _3673 = _920[86:79];
    assign _3672 = _448[86:79];
    always @* begin
        case (f_winner)
        0:
            _3676 <= _3672;
        1:
            _3676 <= _3673;
        2:
            _3676 <= _3674;
        default:
            _3676 <= _3675;
        endcase
    end
    assign _3678 = f_entry_now ? _3677 : _3676;
    assign _3679 = _3678 & _3669;
    assign _3670 = ~ _3669;
    assign _3671 = f_poe & _3670;
    assign _3680 = _3671 | _3679;
    assign _3714 = _3680 | _3713;
    assign _3715 = _3659 ? _3714 : f_poe;
    assign _3717 = _417 ? _1459 : _3715;
    assign _3719 = _2768 ? _1459 : _3717;
    assign _133 = _3719;
    always @(posedge _410) begin
        if (_408)
            f_poe <= _1459;
        else
            f_poe <= _133;
    end
    assign _3798 = f_poe & _3797;
    assign _136 = host_open_drain;
    assign _5722 = ~ _136;
    assign _3793 = f_lane1_out & _3787;
    assign _3792 = ~ f_lane1_out;
    assign _3790 = ~ f_lane0_out;
    assign _3791 = _3790 & _3787;
    assign _3789 = f_lane0_out & _3787;
    assign _3788 = ~ f_lane0_out;
    assign _3787 = f_pout[0:0];
    assign _3786 = _427[2:0];
    always @* begin
        case (_3786)
        0:
            _3794 <= _3787;
        1:
            _3794 <= f_lane0_out;
        2:
            _3794 <= _3788;
        3:
            _3794 <= _3789;
        4:
            _3794 <= _3791;
        5:
            _3794 <= f_lane1_out;
        6:
            _3794 <= _3792;
        default:
            _3794 <= _3793;
        endcase
    end
    assign _3784 = f_lane1_out & _3778;
    assign _3783 = ~ f_lane1_out;
    assign _3781 = ~ f_lane0_out;
    assign _3782 = _3781 & _3778;
    assign _3780 = f_lane0_out & _3778;
    assign _3779 = ~ f_lane0_out;
    assign _3778 = f_pout[1:1];
    assign _3777 = _427[5:3];
    always @* begin
        case (_3777)
        0:
            _3785 <= _3778;
        1:
            _3785 <= f_lane0_out;
        2:
            _3785 <= _3779;
        3:
            _3785 <= _3780;
        4:
            _3785 <= _3782;
        5:
            _3785 <= f_lane1_out;
        6:
            _3785 <= _3783;
        default:
            _3785 <= _3784;
        endcase
    end
    assign _3775 = f_lane1_out & _3769;
    assign _3774 = ~ f_lane1_out;
    assign _3772 = ~ f_lane0_out;
    assign _3773 = _3772 & _3769;
    assign _3771 = f_lane0_out & _3769;
    assign _3770 = ~ f_lane0_out;
    assign _3769 = f_pout[2:2];
    assign _3768 = _427[8:6];
    always @* begin
        case (_3768)
        0:
            _3776 <= _3769;
        1:
            _3776 <= f_lane0_out;
        2:
            _3776 <= _3770;
        3:
            _3776 <= _3771;
        4:
            _3776 <= _3773;
        5:
            _3776 <= f_lane1_out;
        6:
            _3776 <= _3774;
        default:
            _3776 <= _3775;
        endcase
    end
    assign _3766 = f_lane1_out & _3760;
    assign _3765 = ~ f_lane1_out;
    assign _3763 = ~ f_lane0_out;
    assign _3764 = _3763 & _3760;
    assign _3762 = f_lane0_out & _3760;
    assign _3761 = ~ f_lane0_out;
    assign _3760 = f_pout[3:3];
    assign _3759 = _427[11:9];
    always @* begin
        case (_3759)
        0:
            _3767 <= _3760;
        1:
            _3767 <= f_lane0_out;
        2:
            _3767 <= _3761;
        3:
            _3767 <= _3762;
        4:
            _3767 <= _3764;
        5:
            _3767 <= f_lane1_out;
        6:
            _3767 <= _3765;
        default:
            _3767 <= _3766;
        endcase
    end
    assign _3757 = f_lane1_out & _3751;
    assign _3756 = ~ f_lane1_out;
    assign _3754 = ~ f_lane0_out;
    assign _3755 = _3754 & _3751;
    assign _3753 = f_lane0_out & _3751;
    assign _3752 = ~ f_lane0_out;
    assign _3751 = f_pout[4:4];
    assign _3750 = _427[14:12];
    always @* begin
        case (_3750)
        0:
            _3758 <= _3751;
        1:
            _3758 <= f_lane0_out;
        2:
            _3758 <= _3752;
        3:
            _3758 <= _3753;
        4:
            _3758 <= _3755;
        5:
            _3758 <= f_lane1_out;
        6:
            _3758 <= _3756;
        default:
            _3758 <= _3757;
        endcase
    end
    assign _3748 = f_lane1_out & _3742;
    assign _3747 = ~ f_lane1_out;
    assign _3745 = ~ f_lane0_out;
    assign _3746 = _3745 & _3742;
    assign _3744 = f_lane0_out & _3742;
    assign _3743 = ~ f_lane0_out;
    assign _3742 = f_pout[5:5];
    assign _3741 = _427[17:15];
    always @* begin
        case (_3741)
        0:
            _3749 <= _3742;
        1:
            _3749 <= f_lane0_out;
        2:
            _3749 <= _3743;
        3:
            _3749 <= _3744;
        4:
            _3749 <= _3746;
        5:
            _3749 <= f_lane1_out;
        6:
            _3749 <= _3747;
        default:
            _3749 <= _3748;
        endcase
    end
    assign _3739 = f_lane1_out & _3733;
    assign _3738 = ~ f_lane1_out;
    assign _3736 = ~ f_lane0_out;
    assign _3737 = _3736 & _3733;
    assign _3735 = f_lane0_out & _3733;
    assign _3734 = ~ f_lane0_out;
    assign _3733 = f_pout[6:6];
    assign _3732 = _427[20:18];
    always @* begin
        case (_3732)
        0:
            _3740 <= _3733;
        1:
            _3740 <= f_lane0_out;
        2:
            _3740 <= _3734;
        3:
            _3740 <= _3735;
        4:
            _3740 <= _3737;
        5:
            _3740 <= f_lane1_out;
        6:
            _3740 <= _3738;
        default:
            _3740 <= _3739;
        endcase
    end
    assign _3730 = f_lane1_out & _3724;
    assign _3729 = ~ f_lane1_out;
    assign _3727 = ~ f_lane0_out;
    assign _3728 = _3727 & _3724;
    assign _3726 = f_lane0_out & _3724;
    assign _3725 = ~ f_lane0_out;
    assign _5714 = { _5712,
                     _5711 };
    assign _5711 = _800[0:0];
    assign _5712 = { _5711,
                     _5711 };
    assign _5713 = { _5712,
                     _5712 };
    assign _5715 = { _5713,
                     _5714 };
    assign _5716 = { _5715,
                     _5711 };
    assign _5717 = _5716 & _3713;
    assign _3711 = _3707 & _3705;
    assign _3710 = _3707 & _3703;
    assign _3709 = _3707 & _3700;
    assign _3707 = ~ _3694;
    assign _3708 = _3707 & _3697;
    assign _3705 = _3702 & _3699;
    assign _3706 = _3694 & _3705;
    assign _3702 = ~ _3695;
    assign _3703 = _3702 & _3696;
    assign _3704 = _3694 & _3703;
    assign _3699 = ~ _3696;
    assign _3700 = _3695 & _3699;
    assign _3701 = _3694 & _3700;
    assign _3696 = _3693[0:0];
    assign _3695 = _3693[1:1];
    assign _3697 = _3695 & _3696;
    assign _3694 = _3693[2:2];
    assign _3698 = _3694 & _3697;
    assign _3712 = { _3698,
                     _3701,
                     _3704,
                     _3706,
                     _3708,
                     _3709,
                     _3710,
                     _3711 };
    assign _3681 = ~ f_entry_now;
    assign _3687 = _3681 & _3686;
    assign _3713 = _3687 ? _3712 : _1459;
    assign _5709 = ~ _3713;
    assign _5705 = _539[15:8];
    assign _5703 = _932[78:71];
    assign _5702 = _926[78:71];
    assign _5701 = _920[78:71];
    assign _5700 = _448[78:71];
    always @* begin
        case (f_winner)
        0:
            _5704 <= _5700;
        1:
            _5704 <= _5701;
        2:
            _5704 <= _5702;
        default:
            _5704 <= _5703;
        endcase
    end
    assign _5706 = f_entry_now ? _5705 : _5704;
    assign _5707 = _5706 & _3669;
    assign _3668 = _539[7:0];
    assign _3666 = _932[70:63];
    assign _3665 = _926[70:63];
    assign _3664 = _920[70:63];
    assign _3663 = _448[70:63];
    always @* begin
        case (f_winner)
        0:
            _3667 <= _3663;
        1:
            _3667 <= _3664;
        2:
            _3667 <= _3665;
        default:
            _3667 <= _3666;
        endcase
    end
    assign _3669 = f_entry_now ? _3668 : _3667;
    assign _5698 = ~ _3669;
    assign _5699 = f_pout & _5698;
    assign _5708 = _5699 | _5707;
    assign _5710 = _5708 & _5709;
    assign _5718 = _5710 | _5717;
    assign _3657 = _861 == _3642;
    assign _3658 = _3657 | _863;
    assign _3659 = f_act_en & _3658;
    assign _5719 = _3659 ? _5718 : f_pout;
    assign _2716 = { gnd,
                     _146 };
    assign _2717 = _2716 < _1507;
    assign _2714 = { gnd,
                     _144 };
    assign _2715 = _2714 < _1507;
    assign _2718 = _2715 & _2717;
    assign _138 = host_crc_expect;
    assign _5691 = 32'b11111111111111111111111111111111;
    assign _3910 = 32'b11101101101110001000001100100000;
    assign _3908 = _3902[31:1];
    assign _3909 = { _1297,
                     _3908 };
    assign _3911 = _3909 ^ _3910;
    assign _3905 = _3902[31:1];
    assign _3906 = { _1297,
                     _3905 };
    assign _3898 = _3892[31:1];
    assign _3899 = { _1297,
                     _3898 };
    assign _3901 = _3899 ^ _3910;
    assign _3895 = _3892[31:1];
    assign _3896 = { _1297,
                     _3895 };
    assign _3888 = _3882[31:1];
    assign _3889 = { _1297,
                     _3888 };
    assign _3891 = _3889 ^ _3910;
    assign _3885 = _3882[31:1];
    assign _3886 = { _1297,
                     _3885 };
    assign _3878 = _3872[31:1];
    assign _3879 = { _1297,
                     _3878 };
    assign _3881 = _3879 ^ _3910;
    assign _3875 = _3872[31:1];
    assign _3876 = { _1297,
                     _3875 };
    assign _3868 = _3862[31:1];
    assign _3869 = { _1297,
                     _3868 };
    assign _3871 = _3869 ^ _3910;
    assign _3865 = _3862[31:1];
    assign _3866 = { _1297,
                     _3865 };
    assign _3858 = _3852[31:1];
    assign _3859 = { _1297,
                     _3858 };
    assign _3861 = _3859 ^ _3910;
    assign _3855 = _3852[31:1];
    assign _3856 = { _1297,
                     _3855 };
    assign _3848 = _3842[31:1];
    assign _3849 = { _1297,
                     _3848 };
    assign _3851 = _3849 ^ _3910;
    assign _3845 = _3842[31:1];
    assign _3846 = { _1297,
                     _3845 };
    assign _3838 = _3832[31:1];
    assign _3839 = { _1297,
                     _3838 };
    assign _3841 = _3839 ^ _3910;
    assign _3835 = _3832[31:1];
    assign _3836 = { _1297,
                     _3835 };
    assign _3829 = _403[127:120];
    assign _3828 = _403[119:112];
    assign _3827 = _403[111:104];
    assign _3826 = _403[103:96];
    assign _3825 = _403[95:88];
    assign _3824 = _403[87:80];
    assign _3823 = _403[79:72];
    assign _3822 = _403[71:64];
    assign _3821 = _403[63:56];
    assign _3820 = _403[55:48];
    assign _3819 = _403[47:40];
    assign _3818 = _403[39:32];
    assign _3817 = _403[31:24];
    assign _3816 = _403[23:16];
    assign _3815 = _403[15:8];
    assign _3814 = _403[7:0];
    assign _3811 = 13'b0000000000001;
    assign _3812 = f_sw_cnt - _3811;
    assign _3813 = _3812[3:0];
    always @* begin
        case (_3813)
        0:
            _3830 <= _3814;
        1:
            _3830 <= _3815;
        2:
            _3830 <= _3816;
        3:
            _3830 <= _3817;
        4:
            _3830 <= _3818;
        5:
            _3830 <= _3819;
        6:
            _3830 <= _3820;
        7:
            _3830 <= _3821;
        8:
            _3830 <= _3822;
        9:
            _3830 <= _3823;
        10:
            _3830 <= _3824;
        11:
            _3830 <= _3825;
        12:
            _3830 <= _3826;
        13:
            _3830 <= _3827;
        14:
            _3830 <= _3828;
        default:
            _3830 <= _3829;
        endcase
    end
    assign _3810 = 24'b000000000000000000000000;
    assign _3831 = { _3810,
                     _3830 };
    assign _3808 = f_sw_cnt == _1312;
    assign _3809 = ~ _3808;
    assign _3913 = _3809 ? _3912 : _3806;
    assign _3806 = _3801 ? _5691 : _3804;
    assign _3914 = f_sweeping ? _3913 : _3806;
    assign _139 = _3914;
    always @(posedge _410) begin
        if (_408)
            _3804 <= _5691;
        else
            _3804 <= _139;
    end
    assign _3832 = _3804 ^ _3831;
    assign _3833 = _3832[0:0];
    assign _3842 = _3833 ? _3841 : _3836;
    assign _3843 = _3842[0:0];
    assign _3852 = _3843 ? _3851 : _3846;
    assign _3853 = _3852[0:0];
    assign _3862 = _3853 ? _3861 : _3856;
    assign _3863 = _3862[0:0];
    assign _3872 = _3863 ? _3871 : _3866;
    assign _3873 = _3872[0:0];
    assign _3882 = _3873 ? _3881 : _3876;
    assign _3883 = _3882[0:0];
    assign _3892 = _3883 ? _3891 : _3886;
    assign _3893 = _3892[0:0];
    assign _3902 = _3893 ? _3901 : _3896;
    assign _3903 = _3902[0:0];
    assign _3912 = _3903 ? _3911 : _3906;
    assign _5692 = _3912 ^ _5691;
    assign f_sw_match = _5692 == _138;
    assign _5694 = f_sw_last ? f_sw_match : _5690;
    assign _5696 = _5678 ? _1297 : _5694;
    assign _5685 = f_store_we | _142;
    assign _5686 = _5685 | f_spec_we;
    assign _5688 = _5686 ? _1297 : f_image_valid;
    assign _5690 = _3801 ? _1297 : _5688;
    assign _3918 = f_sw_cnt + _3811;
    assign _3916 = _3801 ? _1312 : f_sw_cnt;
    assign _3919 = f_sweeping ? _3918 : _3916;
    assign _140 = _3919;
    always @(posedge _410) begin
        if (_408)
            f_sw_cnt <= _1312;
        else
            f_sw_cnt <= _140;
    end
    assign f_sw_last = f_sw_cnt == _1509;
    assign _5681 = f_sw_last ? _1297 : _5674;
    assign _142 = host_crc_expect_we;
    assign _5675 = _424 | _311;
    assign _5676 = _5675 | _142;
    assign _5677 = _5676 | f_spec_we;
    assign _5678 = f_sweeping & _5677;
    assign _5683 = _5678 ? _1297 : _5681;
    assign _3800 = ~ f_sweeping;
    assign _5667 = f_entry_now ? _1451 : _432;
    assign _5663 = _3935 ? _1450 : _432;
    assign _2842 = 2'b11;
    assign _5654 = f_policy == _2842;
    assign _5656 = _5654 ? _3642 : _432;
    assign _5653 = f_policy == _1451;
    assign _5658 = _5653 ? _1450 : _5656;
    assign _5652 = f_policy == _3642;
    assign _5660 = _5652 ? _3642 : _5658;
    assign _5661 = f_viol_now ? _5660 : _432;
    assign _1421 = f_chgmask3 & f_multi_eff;
    assign _1423 = _1421 == _1459;
    assign _1414 = _1369 == _1294;
    assign _1409 = 16'b0000000000000000;
    assign _1410 = _1369 == _1409;
    assign _1411 = _1410 & _1391;
    assign _1408 = _1345 == _1365;
    assign _1412 = _1408 | _1411;
    assign _1415 = _1344 ? _1414 : _1412;
    assign _1405 = _890[3:0];
    assign _1407 = _1405 == _2270;
    assign _1416 = _1407 | _1415;
    assign _1403 = _1369 == _1294;
    assign _1399 = _1369 == _1409;
    assign _1400 = _1399 & _1391;
    assign _1397 = _1345 == _1365;
    assign _1401 = _1397 | _1400;
    assign _1404 = _1344 ? _1403 : _1401;
    assign _1395 = _1356 == _1294;
    assign _1390 = { _1312,
                     f_adjage3 };
    assign _1391 = _1342 < _1390;
    assign _1388 = _1356 == _1409;
    assign _1392 = _1388 & _1391;
    assign _1386 = _1345 == _1353;
    assign _1393 = _1386 | _1392;
    assign _1396 = _1344 ? _1395 : _1393;
    assign _1385 = _932[104:103];
    always @* begin
        case (_1385)
        0:
            _1417 <= vdd;
        1:
            _1417 <= _1396;
        2:
            _1417 <= _1404;
        default:
            _1417 <= _1416;
        endcase
    end
    assign _1384 = ~ _863;
    assign _1418 = _1384 | _1417;
    assign _1377 = _932[62:62];
    assign _1376 = _1374 == _2270;
    assign _1378 = _1376 & _1377;
    assign _1379 = _1378 & f_tx_last;
    assign _1380 = ~ _1379;
    assign _1374 = _932[61:58];
    always @* begin
        case (_1374)
        0:
            _1381 <= _1380;
        1:
            _1381 <= _797;
        2:
            _1381 <= _801;
        3:
            _1381 <= _805;
        4:
            _1381 <= f_tx_empty;
        5:
            _1381 <= _809;
        6:
            _1381 <= f_flag6;
        7:
            _1381 <= _827;
        8:
            _1381 <= _832;
        9:
            _1381 <= _835;
        10:
            _1381 <= _838;
        11:
            _1381 <= _841;
        12:
            _1381 <= _846;
        13:
            _1381 <= _849;
        14:
            _1381 <= _852;
        default:
            _1381 <= _855;
        endcase
    end
    assign _1382 = _1381 ^ _1377;
    assign _1369 = _932[57:42];
    assign _1371 = _1369 == _1294;
    assign _1364 = 17'b00000000000000000;
    assign _1360 = _1242[57:42];
    assign _1361 = { gnd,
                     _1360 };
    assign _1362 = _1361 + _1349;
    always @(posedge _410) begin
        if (_408)
            _1365 <= _1364;
        else
            _1365 <= _1362;
    end
    assign _1366 = _1365 < _1345;
    assign _1367 = ~ _1366;
    assign _1356 = _932[41:26];
    assign _1358 = _1356 == _1409;
    assign _1348 = 14'b00000000000000;
    assign _1349 = { _1348,
                     _1281 };
    assign _1346 = _1242[41:26];
    assign _1347 = { gnd,
                     _1346 };
    assign _1350 = _1347 + _1349;
    always @(posedge _410) begin
        if (_408)
            _1353 <= _1364;
        else
            _1353 <= _1350;
    end
    assign _1345 = { gnd,
                     _1342 };
    assign _1354 = _1345 < _1353;
    assign _1355 = ~ _1354;
    assign _1359 = _1355 | _1358;
    assign _1368 = _1359 & _1367;
    assign _1287 = _932[25:24];
    always @* begin
        case (_1287)
        0:
            _1342 <= f_clk0;
        1:
            _1342 <= _486;
        2:
            _1342 <= _489;
        default:
            _1342 <= _489;
        endcase
    end
    assign _1344 = _1342 == _1294;
    assign _1372 = _1344 ? _1371 : _1368;
    assign _1336 = f_changed_all & f_chgmask3;
    assign _1338 = _1336 == _1459;
    assign _1339 = ~ _1338;
    assign _1335 = f_chgmask3 == _1459;
    assign _1340 = _1335 | _1339;
    assign _1329 = _932[7:0];
    assign _1327 = _932[15:8];
    assign _1328 = _455 ^ _1327;
    assign _1330 = _1328 & _1329;
    assign _1332 = _1330 == _1459;
    assign _1333 = f_valid3 & _1332;
    assign _1341 = _1333 & _1340;
    assign _1373 = _1341 & _1372;
    assign _1383 = _1373 & _1382;
    assign _1419 = _1383 & _1418;
    assign _1420 = f_in_eval & _1419;
    assign _1424 = _1420 & _1423;
    assign f_fire3 = _1424 & _947;
    assign _912 = f_chgmask0 & f_multi_eff;
    assign _914 = _912 == _1459;
    assign _900 = _778 == _1294;
    assign _896 = _778 == _1409;
    assign _897 = _896 & _874;
    assign _894 = _494 == _774;
    assign _898 = _894 | _897;
    assign _901 = _492 ? _900 : _898;
    assign _891 = _890[3:0];
    assign _893 = _891 == _2270;
    assign _902 = _893 | _901;
    assign _886 = _778 == _1294;
    assign _882 = _778 == _1409;
    assign _883 = _882 & _874;
    assign _880 = _494 == _774;
    assign _884 = _880 | _883;
    assign _887 = _492 ? _886 : _884;
    assign _878 = _765 == _1294;
    assign _873 = { _1312,
                    f_adjage0 };
    assign _874 = _490 < _873;
    assign _868 = _765 == _1409;
    assign _875 = _868 & _874;
    assign _866 = _494 == _762;
    assign _876 = _866 | _875;
    assign _879 = _492 ? _878 : _876;
    assign _865 = _448[104:103];
    always @* begin
        case (_865)
        0:
            _903 <= vdd;
        1:
            _903 <= _879;
        2:
            _903 <= _887;
        default:
            _903 <= _902;
        endcase
    end
    assign _864 = ~ _863;
    assign _904 = _864 | _903;
    assign _786 = _448[62:62];
    assign _785 = _783 == _2270;
    assign _787 = _785 & _786;
    assign _791 = _787 & f_tx_last;
    assign _792 = ~ _791;
    assign _783 = _448[61:58];
    always @* begin
        case (_783)
        0:
            _856 <= _792;
        1:
            _856 <= _797;
        2:
            _856 <= _801;
        3:
            _856 <= _805;
        4:
            _856 <= f_tx_empty;
        5:
            _856 <= _809;
        6:
            _856 <= f_flag6;
        7:
            _856 <= _827;
        8:
            _856 <= _832;
        9:
            _856 <= _835;
        10:
            _856 <= _838;
        11:
            _856 <= _841;
        12:
            _856 <= _846;
        13:
            _856 <= _849;
        14:
            _856 <= _852;
        default:
            _856 <= _855;
        endcase
    end
    assign _857 = _856 ^ _786;
    assign _778 = _448[57:42];
    assign _780 = _778 == _1294;
    assign _769 = _517[57:42];
    assign _770 = { gnd,
                    _769 };
    assign _771 = _770 + _758;
    always @(posedge _410) begin
        if (_408)
            _774 <= _1364;
        else
            _774 <= _771;
    end
    assign _775 = _774 < _494;
    assign _776 = ~ _775;
    assign _765 = _448[41:26];
    assign _767 = _765 == _1409;
    assign _758 = { _1348,
                    _757 };
    assign _518 = _517[41:26];
    assign _519 = { gnd,
                    _518 };
    assign _759 = _519 + _758;
    always @(posedge _410) begin
        if (_408)
            _762 <= _1364;
        else
            _762 <= _759;
    end
    assign _494 = { gnd,
                    _490 };
    assign _763 = _494 < _762;
    assign _764 = ~ _763;
    assign _768 = _764 | _767;
    assign _777 = _768 & _776;
    assign _480 = _448[25:24];
    always @* begin
        case (_480)
        0:
            _490 <= f_clk0;
        1:
            _490 <= _486;
        2:
            _490 <= _489;
        default:
            _490 <= _489;
        endcase
    end
    assign _492 = _490 == _1294;
    assign _781 = _492 ? _780 : _777;
    assign _474 = f_changed_all & f_chgmask0;
    assign _476 = _474 == _1459;
    assign _477 = ~ _476;
    assign _465 = f_chgmask0 == _1459;
    assign _478 = _465 | _477;
    assign _458 = _448[7:0];
    assign _456 = _448[15:8];
    assign _457 = _455 ^ _456;
    assign _459 = _457 & _458;
    assign _461 = _459 == _1459;
    assign _436 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    assign _5637 = f_beat + _2424;
    assign _1433 = 6'b000000;
    assign _144 = host_start_loc;
    assign _3936 = _3935 ? _3933 : _1434;
    assign _146 = host_recover_loc;
    assign _3923 = _2768 ? _146 : _3922;
    assign _147 = _3923;
    always @(posedge _410) begin
        if (_408)
            _3922 <= _1433;
        else
            _3922 <= _147;
    end
    assign _3926 = f_policy == _1451;
    assign _3927 = _3926 ? _3922 : _1434;
    assign _3928 = f_viol_now ? _3927 : _1434;
    assign _3937 = _1426 ? _3936 : _3928;
    assign _3924 = _432 == _1451;
    assign _3938 = _3924 ? _3937 : _1434;
    assign _3939 = _2768 ? _144 : _3938;
    assign _148 = _3939;
    always @(posedge _410) begin
        if (_408)
            _1434 <= _1433;
        else
            _1434 <= _148;
    end
    assign _3932 = _932[110:105];
    assign _3931 = _926[110:105];
    assign _3930 = _920[110:105];
    assign _3929 = _448[110:105];
    always @* begin
        case (f_winner)
        0:
            _3933 <= _3929;
        1:
            _3933 <= _3930;
        2:
            _3933 <= _3931;
        default:
            _3933 <= _3932;
        endcase
    end
    assign _3934 = _3933 == _1434;
    assign _3935 = ~ _3934;
    assign _5633 = _3935 ? _1305 : f_beat;
    assign _5628 = f_policy == _1451;
    assign _5630 = _5628 ? _1305 : f_beat;
    assign _2833 = f_changed_all & f_watch;
    assign _2835 = _2833 == _1459;
    assign _2836 = ~ _2835;
    assign _2831 = ~ _1426;
    assign _2832 = f_in_eval & _2831;
    assign f_unexp_now = _2832 & _2836;
    assign _3943 = ~ f_amb_now;
    assign _3944 = _2830 & _3943;
    assign _3946 = _3944 ? _2690 : _3942;
    assign _3947 = _1426 ? _3942 : _3946;
    assign _3942 = f_act_en ? _1297 : _2828;
    assign _3940 = _432 == _1451;
    assign _3948 = _3940 ? _3947 : _3942;
    assign _149 = _3948;
    always @(posedge _410) begin
        if (_408)
            _2828 <= _1297;
        else
            _2828 <= _149;
    end
    assign _2829 = ~ _2828;
    assign _5622 = { _1312,
                     _5527 };
    assign _5618 = 16'b0000000000000001;
    assign _5619 = f_clk0 + _5618;
    assign _5615 = f_clk0 == _1294;
    assign _5616 = ~ _5615;
    assign _5617 = f_tick & _5616;
    assign _5620 = _5617 ? _5619 : f_clk0;
    assign _5513 = _539[26:24];
    assign _5511 = _932[93:91];
    assign _5510 = _926[93:91];
    assign _5509 = _920[93:91];
    assign _5508 = _448[93:91];
    assign _1230 = f_chgmask2 & f_multi_eff;
    assign _1232 = _1230 == _1459;
    assign _1223 = _1175 == _1294;
    assign _1219 = _1175 == _1409;
    assign _1220 = _1219 & _1200;
    assign _1217 = _1111 == _1171;
    assign _1221 = _1217 | _1220;
    assign _1224 = _1110 ? _1223 : _1221;
    assign _1214 = _890[3:0];
    assign _1216 = _1214 == _2270;
    assign _1225 = _1216 | _1224;
    assign _1212 = _1175 == _1294;
    assign _1208 = _1175 == _1409;
    assign _1209 = _1208 & _1200;
    assign _1206 = _1111 == _1171;
    assign _1210 = _1206 | _1209;
    assign _1213 = _1110 ? _1212 : _1210;
    assign _1204 = _1162 == _1294;
    assign _1199 = { _1312,
                     f_adjage2 };
    assign _1200 = _1108 < _1199;
    assign _1194 = _1162 == _1409;
    assign _1201 = _1194 & _1200;
    assign _1192 = _1111 == _1159;
    assign _1202 = _1192 | _1201;
    assign _1205 = _1110 ? _1204 : _1202;
    assign _1191 = _926[104:103];
    always @* begin
        case (_1191)
        0:
            _1226 <= vdd;
        1:
            _1226 <= _1205;
        2:
            _1226 <= _1213;
        default:
            _1226 <= _1225;
        endcase
    end
    assign _1190 = ~ _863;
    assign _1227 = _1190 | _1226;
    assign _1183 = _926[62:62];
    assign _1182 = _1180 == _2270;
    assign _1184 = _1182 & _1183;
    assign _1185 = _1184 & f_tx_last;
    assign _1186 = ~ _1185;
    assign _1180 = _926[61:58];
    always @* begin
        case (_1180)
        0:
            _1187 <= _1186;
        1:
            _1187 <= _797;
        2:
            _1187 <= _801;
        3:
            _1187 <= _805;
        4:
            _1187 <= f_tx_empty;
        5:
            _1187 <= _809;
        6:
            _1187 <= f_flag6;
        7:
            _1187 <= _827;
        8:
            _1187 <= _832;
        9:
            _1187 <= _835;
        10:
            _1187 <= _838;
        11:
            _1187 <= _841;
        12:
            _1187 <= _846;
        13:
            _1187 <= _849;
        14:
            _1187 <= _852;
        default:
            _1187 <= _855;
        endcase
    end
    assign _1188 = _1187 ^ _1183;
    assign _1175 = _926[57:42];
    assign _1177 = _1175 == _1294;
    assign _1166 = _1112[57:42];
    assign _1167 = { gnd,
                     _1166 };
    assign _1168 = _1167 + _1155;
    always @(posedge _410) begin
        if (_408)
            _1171 <= _1364;
        else
            _1171 <= _1168;
    end
    assign _1172 = _1171 < _1111;
    assign _1173 = ~ _1172;
    assign _1162 = _926[41:26];
    assign _1164 = _1162 == _1409;
    assign _1155 = { _1348,
                     _1154 };
    assign _1113 = _1112[41:26];
    assign _1114 = { gnd,
                     _1113 };
    assign _1156 = _1114 + _1155;
    always @(posedge _410) begin
        if (_408)
            _1159 <= _1364;
        else
            _1159 <= _1156;
    end
    assign _1111 = { gnd,
                     _1108 };
    assign _1160 = _1111 < _1159;
    assign _1161 = ~ _1160;
    assign _1165 = _1161 | _1164;
    assign _1174 = _1165 & _1173;
    assign _1107 = _926[25:24];
    always @* begin
        case (_1107)
        0:
            _1108 <= f_clk0;
        1:
            _1108 <= _486;
        2:
            _1108 <= _489;
        default:
            _1108 <= _489;
        endcase
    end
    assign _1110 = _1108 == _1294;
    assign _1178 = _1110 ? _1177 : _1174;
    assign _1101 = f_changed_all & f_chgmask2;
    assign _1103 = _1101 == _1459;
    assign _1104 = ~ _1103;
    assign _1100 = f_chgmask2 == _1459;
    assign _1105 = _1100 | _1104;
    assign _1094 = _926[7:0];
    assign _1092 = _926[15:8];
    assign _1093 = _455 ^ _1092;
    assign _1095 = _1093 & _1094;
    assign _1097 = _1095 == _1459;
    assign _1098 = f_valid2 & _1097;
    assign _1106 = _1098 & _1105;
    assign _1179 = _1106 & _1178;
    assign _1189 = _1179 & _1188;
    assign _1228 = _1189 & _1227;
    assign _1229 = f_in_eval & _1228;
    assign _1233 = _1229 & _1232;
    assign f_fire2 = _1233 & _947;
    assign _1237 = f_fire2 ? _1451 : _2842;
    assign f_policy = _539[59:58];
    assign _946 = f_policy == _1450;
    assign f_chgmask3 = _932[23:16];
    assign f_valid3 = _932[111:111];
    assign _936 = f_valid3 ? f_chgmask3 : _1459;
    assign f_chgmask2 = _926[23:16];
    assign f_valid2 = _926[111:111];
    assign _930 = f_valid2 ? f_chgmask2 : _1459;
    assign _924 = f_valid1 ? f_chgmask1 : _1459;
    assign f_chgmask0 = _448[23:16];
    assign _918 = f_valid0 ? f_chgmask0 : _1459;
    assign f_watch = _539[57:50];
    assign _919 = f_watch | _918;
    assign _925 = _919 | _924;
    assign _931 = _925 | _930;
    assign f_relevant = _931 | _936;
    assign _938 = f_multi_eff & f_relevant;
    assign _940 = _938 == _1459;
    assign _941 = ~ _940;
    assign f_amb_now = f_in_eval & _941;
    assign _943 = ~ f_amb_now;
    assign _947 = _943 | _946;
    assign _910 = f_changed & f_chg_now;
    assign _3953 = f_changed & f_chg_now;
    assign _3954 = _909 | _3953;
    assign _3950 = _432 == _1451;
    assign _3952 = _3950 ? _1459 : _909;
    assign _3949 = _432 == _1450;
    assign _3955 = _3949 ? _3954 : _3952;
    assign _3957 = _2768 ? _1459 : _3955;
    assign _150 = _3957;
    always @(posedge _410) begin
        if (_408)
            _909 <= _1459;
        else
            _909 <= _150;
    end
    assign f_multi_eff = _909 | _910;
    assign _1087 = f_chgmask1 & f_multi_eff;
    assign _1089 = _1087 == _1459;
    assign _1080 = _1032 == _1294;
    assign _1076 = _1032 == _1409;
    assign _1077 = _1076 & _1057;
    assign _1074 = _968 == _1028;
    assign _1078 = _1074 | _1077;
    assign _1081 = _967 ? _1080 : _1078;
    assign _889 = 16'b1010110011100001;
    assign _3962 = _890[10:10];
    assign _3961 = _890[12:12];
    assign _3963 = _3961 ^ _3962;
    assign _3960 = _890[13:13];
    assign _3964 = _3960 ^ _3963;
    assign _3959 = _890[15:15];
    assign _3965 = _3959 ^ _3964;
    assign _3958 = _890[14:0];
    assign _3966 = { _3958,
                     _3965 };
    assign _151 = _3966;
    always @(posedge _410) begin
        if (_408)
            _890 <= _889;
        else
            _890 <= _151;
    end
    assign _1071 = _890[3:0];
    assign _1073 = _1071 == _2270;
    assign _1082 = _1073 | _1081;
    assign _1069 = _1032 == _1294;
    assign _1065 = _1032 == _1409;
    assign _1066 = _1065 & _1057;
    assign _1063 = _968 == _1028;
    assign _1067 = _1063 | _1066;
    assign _1070 = _967 ? _1069 : _1067;
    assign _1061 = _1019 == _1294;
    assign _1056 = { _1312,
                     f_adjage1 };
    assign _1057 = _965 < _1056;
    assign _1051 = _1019 == _1409;
    assign _1058 = _1051 & _1057;
    assign _1049 = _968 == _1016;
    assign _1059 = _1049 | _1058;
    assign _1062 = _967 ? _1061 : _1059;
    assign _1048 = _920[104:103];
    always @* begin
        case (_1048)
        0:
            _1083 <= vdd;
        1:
            _1083 <= _1062;
        2:
            _1083 <= _1070;
        default:
            _1083 <= _1082;
        endcase
    end
    assign _153 = host_role;
    assign _3967 = _2768 ? _153 : _861;
    assign _154 = _3967;
    always @(posedge _410) begin
        if (_408)
            _861 <= _3642;
        else
            _861 <= _154;
    end
    assign _863 = _861 == _1451;
    assign _1047 = ~ _863;
    assign _1084 = _1047 | _1083;
    assign _3971 = _2466 ? _2690 : _3969;
    assign _3969 = _2450 ? _2690 : _855;
    assign _3972 = _1705 ? _3971 : _3969;
    assign _3974 = _2435 ? _1297 : _3972;
    assign _3976 = _2433 ? _1297 : _3974;
    assign _155 = _3976;
    always @(posedge _410) begin
        if (_408)
            _855 <= _1297;
        else
            _855 <= _155;
    end
    assign _3983 = _3982 ^ _160;
    assign _3984 = _3983 & _158;
    assign _3986 = _3984 == _1409;
    assign _3977 = ~ _279;
    assign _3987 = _3977 & _3986;
    assign _3989 = _3987 ? _2690 : _852;
    assign _3990 = _1714 ? _3989 : _852;
    assign _3991 = _2466 ? _852 : _3990;
    assign _3992 = _1705 ? _3991 : _852;
    assign _3994 = _2435 ? _1297 : _3992;
    assign _3996 = _2433 ? _1297 : _3994;
    assign _156 = _3996;
    always @(posedge _410) begin
        if (_408)
            _852 <= _1297;
        else
            _852 <= _156;
    end
    assign _158 = host_lane1_sync_mask;
    assign _160 = host_lane1_sync;
    assign _4034 = g_crc[31:16];
    assign _4035 = _4034 ^ _160;
    assign _4036 = _4035 & _158;
    assign _4038 = _4036 == _1409;
    assign _4009 = _1855 == _4008;
    assign _4010 = ~ _4009;
    assign _4012 = _4003 ? _4011 : g_crc_bad;
    assign _4013 = _1714 ? _4012 : g_crc_bad;
    assign _4014 = _2466 ? g_crc_bad : _4013;
    assign _4015 = _1705 ? _4014 : g_crc_bad;
    assign _4017 = _2435 ? _1297 : _4015;
    assign _161 = _4017;
    always @(posedge _410) begin
        if (_408)
            g_crc_bad <= _1297;
        else
            g_crc_bad <= _161;
    end
    assign _4011 = g_crc_bad | _4010;
    assign _4028 = ~ _4011;
    assign _4026 = 6'b000001;
    assign _4027 = g_left == _4026;
    assign _4029 = _4027 ? _4028 : _849;
    assign _4030 = _4003 ? _4029 : _849;
    assign _4031 = _1714 ? _4030 : _849;
    assign _4032 = _2466 ? _849 : _4031;
    assign _4033 = _1705 ? _4032 : _849;
    assign _4021 = ~ _2433;
    assign _4019 = ~ _2435;
    assign _4018 = _1744 & _279;
    assign _4020 = _4018 & _4019;
    assign _4022 = _4020 & _4021;
    assign _162 = _4022;
    always @(posedge _410) begin
        if (_408)
            g_resid_chk <= _1297;
        else
            g_resid_chk <= _162;
    end
    assign _4039 = g_resid_chk ? _4038 : _4033;
    assign _4041 = _2435 ? _1297 : _4039;
    assign _4043 = _2433 ? _1297 : _4041;
    assign _163 = _4043;
    always @(posedge _410) begin
        if (_408)
            _849 <= _1297;
        else
            _849 <= _163;
    end
    assign _4047 = _2423 ? _2690 : _4045;
    assign _4045 = _2407 ? _2690 : _841;
    assign _4048 = _2042 ? _4047 : _4045;
    assign _4050 = _2392 ? _1297 : _4048;
    assign _4052 = _2390 ? _1297 : _4050;
    assign _164 = _4052;
    always @(posedge _410) begin
        if (_408)
            _841 <= _1297;
        else
            _841 <= _164;
    end
    assign _4059 = _4058 ^ _169;
    assign _4060 = _4059 & _167;
    assign _4062 = _4060 == _1409;
    assign _4053 = ~ _344;
    assign _4063 = _4053 & _4062;
    assign _4065 = _4063 ? _2690 : _838;
    assign _4066 = _2051 ? _4065 : _838;
    assign _4067 = _2423 ? _838 : _4066;
    assign _4068 = _2042 ? _4067 : _838;
    assign _4070 = _2392 ? _1297 : _4068;
    assign _4072 = _2390 ? _1297 : _4070;
    assign _165 = _4072;
    always @(posedge _410) begin
        if (_408)
            _838 <= _1297;
        else
            _838 <= _165;
    end
    assign _167 = host_lane0_sync_mask;
    assign _169 = host_lane0_sync;
    assign _4110 = g_crc_0[31:16];
    assign _4111 = _4110 ^ _169;
    assign _4112 = _4111 & _167;
    assign _4114 = _4112 == _1409;
    assign _4085 = _2176 == _4084;
    assign _4086 = ~ _4085;
    assign _4088 = _4079 ? _4087 : g_crc_bad_0;
    assign _4089 = _2051 ? _4088 : g_crc_bad_0;
    assign _4090 = _2423 ? g_crc_bad_0 : _4089;
    assign _4091 = _2042 ? _4090 : g_crc_bad_0;
    assign _4093 = _2392 ? _1297 : _4091;
    assign _170 = _4093;
    always @(posedge _410) begin
        if (_408)
            g_crc_bad_0 <= _1297;
        else
            g_crc_bad_0 <= _170;
    end
    assign _4087 = g_crc_bad_0 | _4086;
    assign _4104 = ~ _4087;
    assign _4103 = g_left_0 == _4026;
    assign _4105 = _4103 ? _4104 : _835;
    assign _4106 = _4079 ? _4105 : _835;
    assign _4107 = _2051 ? _4106 : _835;
    assign _4108 = _2423 ? _835 : _4107;
    assign _4109 = _2042 ? _4108 : _835;
    assign _4097 = ~ _2390;
    assign _4095 = ~ _2392;
    assign _4094 = _2081 & _344;
    assign _4096 = _4094 & _4095;
    assign _4098 = _4096 & _4097;
    assign _171 = _4098;
    always @(posedge _410) begin
        if (_408)
            g_resid_chk_0 <= _1297;
        else
            g_resid_chk_0 <= _171;
    end
    assign _4115 = g_resid_chk_0 ? _4114 : _4109;
    assign _4117 = _2392 ? _1297 : _4115;
    assign _4119 = _2390 ? _1297 : _4117;
    assign _172 = _4119;
    always @(posedge _410) begin
        if (_408)
            _835 <= _1297;
        else
            _835 <= _172;
    end
    assign _174 = host_match_addr;
    assign _826 = _174[6:0];
    assign _825 = f_rx_sr[7:1];
    assign _827 = _825 == _826;
    assign _823 = f_rx_sr[7:7];
    assign _821 = f_rx_sr[6:6];
    assign _819 = f_rx_sr[5:5];
    assign _817 = f_rx_sr[4:4];
    assign _815 = f_rx_sr[3:3];
    assign _813 = f_rx_sr[2:2];
    assign _811 = f_rx_sr[1:1];
    assign _810 = f_rx_sr[0:0];
    assign _812 = _810 ^ _811;
    assign _814 = _812 ^ _813;
    assign _816 = _814 ^ _815;
    assign _818 = _816 ^ _817;
    assign _820 = _818 ^ _819;
    assign _822 = _820 ^ _821;
    assign f_flag6 = _822 ^ _823;
    assign _808 = 6'b100000;
    assign _4132 = _178 + _4026;
    assign _4130 = _178 - _4026;
    assign _4133 = _3431 ? _4132 : _4130;
    assign _3429 = _178 == _1433;
    assign _3438 = ~ _3429;
    assign _176 = host_rx_pop;
    assign _3439 = _176 & _3438;
    assign _3430 = ~ _809;
    assign _4126 = ~ _4125;
    assign _4122 = _2550 | f_eng_push;
    assign _4120 = _2511 | _2514;
    assign _4121 = _2479 | _4120;
    assign _4123 = _4121 | _4122;
    assign _4127 = _4123 & _4126;
    assign f_rx_push = _4127;
    assign _3431 = f_rx_push & _3430;
    assign _4128 = _3431 ^ _3439;
    assign _4134 = _4128 ? _4133 : _178;
    always @(posedge _410) begin
        if (_408)
            _4137 <= _1433;
        else
            _4137 <= _4134;
    end
    assign _178 = _4137;
    assign _809 = _178 == _808;
    assign _805 = f_rx_sr[0:0];
    assign _4357 = _800[7:1];
    assign _4358 = { vdd,
                     _4357 };
    assign _4355 = _4347[7:7];
    assign _4354 = _4347[6:6];
    assign _4353 = _4347[5:5];
    assign _4352 = _4347[4:4];
    assign _4351 = _4347[3:3];
    assign _4350 = _4347[2:2];
    assign _4349 = _4347[1:1];
    assign _4348 = _4347[0:0];
    assign _4356 = { _4348,
                     _4349,
                     _4350,
                     _4351,
                     _4352,
                     _4353,
                     _4354,
                     _4355 };
    assign _4347 = f_tx_empty ? _1457 : _4345;
    always @* begin
        case (f_a_tx_op)
        0:
            _4359 <= _800;
        1:
            _4359 <= _4347;
        2:
            _4359 <= _4356;
        default:
            _4359 <= _4358;
        endcase
    end
    assign _4360 = f_act_en ? _4359 : _800;
    assign _179 = _4360;
    always @(posedge _410) begin
        if (_408)
            _800 <= _1459;
        else
            _800 <= _179;
    end
    assign _801 = _800[0:0];
    assign _4371 = 8'b00001000;
    assign _4370 = 8'b00000111;
    assign _4369 = _795 - _2504;
    assign _4366 = _539[30:29];
    assign _4364 = _932[99:98];
    assign _4363 = _926[99:98];
    assign _4362 = _920[99:98];
    assign _4361 = _448[99:98];
    always @* begin
        case (f_winner)
        0:
            _4365 <= _4361;
        1:
            _4365 <= _4362;
        2:
            _4365 <= _4363;
        default:
            _4365 <= _4364;
        endcase
    end
    assign _4367 = f_entry_now ? _4366 : _4365;
    always @* begin
        case (_4367)
        0:
            _4372 <= _795;
        1:
            _4372 <= _4369;
        2:
            _4372 <= _4370;
        default:
            _4372 <= _4371;
        endcase
    end
    assign _4373 = f_act_en ? _4372 : _795;
    assign _180 = _4373;
    always @(posedge _410) begin
        if (_408)
            _795 <= _1459;
        else
            _795 <= _180;
    end
    assign _797 = _795 == _1459;
    assign f_tx_head_mark = _4344[8:8];
    assign _5492 = _388 + _4026;
    assign _5490 = _388 - _4026;
    assign _5493 = _4150 ? _5492 : _5490;
    assign _2481 = _388 == _808;
    assign _4149 = ~ _2481;
    assign _4146 = ~ _386;
    assign _182 = host_tx_push;
    assign _4147 = _182 & _4146;
    assign _2477 = _366 & _382;
    assign _2478 = ~ _2477;
    assign _2121 = ~ _2081;
    assign _2115 = g_bitpos_0 + _2424;
    assign _2110 = ~ _2050;
    assign g_tx_bit = _2100 & _2108;
    assign _2111 = g_tx_bit & _2110;
    assign _2112 = _2111 & g_data_left_0;
    assign _2113 = _2075 | _2112;
    assign _2116 = _2113 ? _2115 : g_bitpos_0;
    assign _2118 = _2116 == _1305;
    assign _2119 = ~ _2118;
    assign _2084 = _2083 & _382;
    assign _2120 = _2084 & _2119;
    assign _2122 = _2120 & _2121;
    always @(posedge _410) begin
        if (_408)
            _2125 <= _1297;
        else
            _2125 <= _2122;
    end
    assign _2080 = g_bitpos_0 == _2733;
    assign _2071 = g_cnt_0[5:0];
    assign _2072 = _2071 < _198;
    assign _2073 = ~ _2072;
    assign _2067 = g_cnt_0[15:6];
    assign _2069 = _2067 == _1309;
    assign _2070 = ~ _2069;
    assign _2074 = _2070 | _2073;
    assign _5479 = ~ _378;
    assign _5480 = _382 & _5479;
    assign _5481 = _5480 | _2086;
    assign _5484 = _5481 ? _1450 : _1451;
    assign _5472 = ~ _2108;
    assign _5473 = _2100 & _5472;
    assign _5474 = _832 | _5473;
    assign _5475 = _5474 | _5464;
    assign _5477 = _5475 ? _1451 : _5471;
    assign _5458 = g_run_0 + _2424;
    assign _5455 = g_run_0 + _2424;
    assign _5451 = vdd == g_last_0;
    assign _5449 = g_run_0 == _1305;
    assign _5450 = ~ _5449;
    assign _5452 = _5450 & _5451;
    assign _5456 = _5452 ? _5455 : _2424;
    assign _5447 = _358 == _1451;
    assign _5459 = _5447 ? _5458 : _5456;
    assign _5460 = _5459 == _190;
    assign _5441 = g_run_0 + _2424;
    assign _5437 = gnd == g_last_0;
    assign _5435 = g_run_0 == _1305;
    assign _5436 = ~ _5435;
    assign _5438 = _5436 & _5437;
    assign _5442 = _5438 ? _5441 : _2424;
    assign _5433 = _358 == _1451;
    assign _5444 = _5433 ? _1305 : _5442;
    assign _5445 = _5444 == _190;
    assign _5461 = _2176 ? _5460 : _5445;
    assign _5462 = _2045 & _5461;
    assign _5463 = ~ _5462;
    assign _5429 = g_left_0 == _4026;
    assign _5427 = g_left_0 == _1433;
    assign _5430 = _4079 ? _5429 : _5427;
    assign _5422 = g_cnt_0 + _5618;
    assign _5423 = _5422 == _2064;
    assign _5420 = g_cnt_0 == _2064;
    assign _5424 = _2066 ? _5423 : _5420;
    assign _5418 = ~ _2423;
    assign _5419 = _2042 & _5418;
    assign _5425 = _5419 & _5424;
    assign _5431 = _5425 & _5430;
    assign _5464 = _5431 & _5463;
    assign _5466 = _5464 ? _2842 : _5417;
    assign _5468 = _2423 ? _3642 : _5466;
    assign _5414 = _2108 ? _5412 : _2842;
    assign _5408 = _1885 & _1883;
    assign _5410 = _5408 ? _1451 : g_mode_0;
    assign _5412 = _2088 ? _1451 : _5410;
    assign _5415 = _2100 ? _5414 : _5412;
    assign _4404 = _2108 ? _4403 : _4376;
    assign _4405 = _2100 ? _4404 : _4376;
    assign _183 = _4405;
    always @(posedge _410) begin
        if (_408)
            _4376 <= _1297;
        else
            _4376 <= _183;
    end
    assign _4417 = ~ _4403;
    assign _4415 = ~ f_lane0_out;
    assign _4416 = _4403 ? f_lane0_out : _4415;
    always @* begin
        case (_376)
        0:
            _4418 <= _4403;
        1:
            _4418 <= _4416;
        2:
            _4418 <= _4417;
        default:
            _4418 <= _4403;
        endcase
    end
    assign _4419 = _2108 ? _4418 : _2690;
    assign _4420 = _2100 ? _4419 : f_lane0_out;
    assign _4412 = ~ _2099;
    assign _4409 = _376 == _1451;
    assign _4406 = ~ _382;
    assign _4407 = _1863 & _4406;
    assign _4410 = _4407 & _4409;
    assign _4411 = _4410 & _2041;
    assign _4413 = _4411 & _4412;
    assign _4421 = _4413 ? _4376 : _4420;
    assign _4423 = _2407 ? _2690 : _4421;
    assign _4425 = _2083 ? _2690 : _4423;
    assign _4427 = _2392 ? _2690 : _4425;
    assign _4429 = _2390 ? _2690 : _4427;
    assign _184 = _4429;
    always @(posedge _410) begin
        if (_408)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _184;
    end
    assign _2405 = _1876 == f_lane0_out;
    assign _2406 = ~ _2405;
    assign _2019 = _2013 == _1409;
    assign _2016 = _1934 == _2013;
    assign _2007 = _372[15:2];
    assign _2008 = { _3642,
                     _2007 };
    assign _2004 = _372[15:1];
    assign _2005 = { _1297,
                     _2004 };
    assign _2009 = _2005 + _2008;
    assign _2001 = _372[15:1];
    assign _2002 = { _1297,
                     _2001 };
    assign _1999 = _382 & _1887;
    assign _2010 = _1999 ? _2009 : _2002;
    always @(posedge _410) begin
        if (_408)
            _2013 <= _1409;
        else
            _2013 <= _2010;
    end
    assign _2014 = g_ph_0 == _2013;
    assign _1998 = ~ _1997;
    assign _2015 = _1998 & _2014;
    assign _1990 = ~ g_hoff_0;
    assign _1967 = _1964[17:0];
    assign _1963 = 19'b0000000000000000000;
    assign _1961 = _1901 + _1903;
    always @(posedge _410) begin
        if (_408)
            _1964 <= _1963;
        else
            _1964 <= _1961;
    end
    assign _1965 = _1964[18:18];
    assign _1966 = ~ _1965;
    assign _1968 = { _1966,
                     _1967 };
    assign _1959 = _1951[17:0];
    assign _1957 = _1951[18:18];
    assign _1958 = ~ _1957;
    assign _1960 = { _1958,
                     _1959 };
    assign _1969 = _1960 < _1968;
    assign _1954 = _1951[17:0];
    assign _1949 = ~ _1929;
    assign _1948 = ~ _1947;
    assign _1950 = _1948 & _1949;
    assign _1944 = { gnd,
                     g_ph_0 };
    assign _1937 = g_ph_0 == _1409;
    assign _1938 = { _1937,
                     _1937 };
    assign _1939 = { _1938,
                     _1938 };
    assign _1940 = { _1939,
                     _1939 };
    assign _1941 = { _1940,
                     _1940 };
    assign _1942 = { _1941,
                     _1937 };
    assign _1935 = { gnd,
                     _1934 };
    assign _1943 = _1935 | _1942;
    assign _1928 = ~ _1927;
    assign _5400 = ~ g_hoff_0;
    assign _5397 = _1885 & _1883;
    assign _5398 = _5397 & _1887;
    assign _5399 = _5398 ? _1927 : g_hoff_0;
    assign _1993 = _1977 < g_ph_0;
    assign _1994 = ~ _1993;
    assign _1934 = g_ph_0 - _5618;
    assign _5383 = g_ph_0 + _5618;
    assign _5384 = _1997 ? _5383 : g_ph_0;
    assign _5385 = _1991 ? _1934 : _5384;
    assign _5387 = _1890 ? _1409 : _5385;
    assign _5389 = _5387 + _5618;
    assign _4461 = _4457 == _1364;
    assign _4453 = { gnd,
                     _372 };
    always @(posedge _410) begin
        if (_408)
            _4456 <= _1364;
        else
            _4456 <= _4453;
    end
    assign _4448 = 17'b00000000000000001;
    assign _4447 = { gnd,
                     _372 };
    assign _4449 = _4447 - _4448;
    always @(posedge _410) begin
        if (_408)
            _4452 <= _1364;
        else
            _4452 <= _4449;
    end
    assign _186 = host_lane0_div_frac;
    assign _4465 = { gnd,
                     _186 };
    assign _4467 = _4466[7:0];
    assign _4468 = _4463 ? _4467 : _4438;
    assign _4469 = _4435 ? _4468 : _4438;
    assign _4471 = _2392 ? _1459 : _4469;
    assign _187 = _4471;
    always @(posedge _410) begin
        if (_408)
            _4438 <= _1459;
        else
            _4438 <= _187;
    end
    assign _4464 = { gnd,
                     _4438 };
    assign _4466 = _4464 + _4465;
    assign _4472 = _4466[8:8];
    assign _4473 = _4463 ? _4472 : g_extra;
    assign _4474 = _4435 ? _4473 : g_extra;
    assign _4476 = _2392 ? _1297 : _4474;
    assign _188 = _4476;
    always @(posedge _410) begin
        if (_408)
            g_extra <= _1297;
        else
            g_extra <= _188;
    end
    assign _4457 = g_extra ? _4456 : _4452;
    assign _4443 = { gnd,
                     g_ph_0 };
    assign _4458 = _4443 == _4457;
    assign _4441 = ~ _1997;
    assign _4440 = ~ _1991;
    assign _4442 = _4440 & _4441;
    assign _4459 = _4442 & _4458;
    assign _4462 = _1890 ? _4461 : _4459;
    assign _4439 = ~ _378;
    assign _4463 = _4439 & _4462;
    assign _5391 = _4463 ? _1409 : _5389;
    assign _4434 = ~ _378;
    assign _5380 = ~ _2150;
    assign _5373 = _2296 ? _2690 : _2291;
    assign _2663 = ~ _2662;
    assign _2656 = g_bitpos_0 == _1305;
    assign _190 = host_lane0_stuff_len;
    assign _5362 = g_run_0 + _2424;
    assign _5363 = _2176 ? _5362 : _1305;
    assign _5358 = g_run_0 + _2424;
    assign _5354 = _2176 == g_last_0;
    assign _5352 = g_run_0 == _1305;
    assign _5353 = ~ _5352;
    assign _5355 = _5353 & _5354;
    assign _5359 = _5355 ? _5358 : _2424;
    assign _5350 = _358 == _1451;
    assign _5364 = _5350 ? _5363 : _5359;
    assign _5365 = _2423 ? _5348 : _5364;
    assign _5344 = g_run_0 + _2424;
    assign _5345 = _4403 ? _5344 : _1305;
    assign _5340 = g_run_0 + _2424;
    assign _5336 = _4403 == g_last_0;
    assign _5334 = g_run_0 == _1305;
    assign _5335 = ~ _5334;
    assign _5337 = _5335 & _5336;
    assign _5341 = _5337 ? _5340 : _2424;
    assign _5332 = _358 == _1451;
    assign _5346 = _5332 ? _5345 : _5341;
    assign _4492 = _4491 ? _4489 : g_lim;
    assign _4493 = g_len_cap ? _4492 : g_lim;
    assign _191 = _4493;
    always @(posedge _410) begin
        if (_408)
            g_lim <= _1459;
        else
            g_lim <= _191;
    end
    assign _2063 = { _1459,
                     g_lim };
    assign _193 = host_lane0_frame_bits;
    assign _4057 = g_sr[14:0];
    assign _4058 = { _4057,
                     _2176 };
    assign _4494 = _2051 ? _4058 : g_sr;
    assign _4495 = _2423 ? g_sr : _4494;
    assign _4496 = _2042 ? _4495 : g_sr;
    assign _4498 = _2392 ? _1409 : _4496;
    assign _194 = _4498;
    always @(posedge _410) begin
        if (_408)
            g_sr <= _1409;
        else
            g_sr <= _194;
    end
    assign _4484 = g_sr[3:0];
    assign _196 = host_lane0_len_max;
    assign _4485 = _196 < _4484;
    assign _4486 = _4485 ? _196 : _4484;
    assign _4488 = { _1297,
                     _4486,
                     _1305 };
    assign _198 = host_lane0_skip;
    assign _4482 = { _3642,
                     _198 };
    assign _4489 = _4482 + _4488;
    assign _4490 = { _1459,
                     _4489 };
    assign _4491 = _4490 < _193;
    assign _4519 = _4491 ? _2690 : g_len_known;
    assign _4505 = g_cnt_0[5:0];
    assign _4506 = _4505 == _342;
    assign _4501 = g_cnt_0[15:6];
    assign _4503 = _4501 == _1309;
    assign _4499 = ~ _344;
    assign _200 = host_lane0_len_en;
    assign _4500 = _200 & _4499;
    assign _4504 = _4500 & _4503;
    assign _4507 = _4504 & _4506;
    assign _4509 = _4507 ? _2690 : g_len_cap;
    assign _4510 = _2066 ? _4509 : g_len_cap;
    assign _4511 = _2051 ? _4510 : g_len_cap;
    assign _4512 = _2423 ? g_len_cap : _4511;
    assign _4513 = _2042 ? _4512 : g_len_cap;
    assign _4515 = g_len_cap ? _1297 : _4513;
    assign _4517 = _2392 ? _1297 : _4515;
    assign _201 = _4517;
    always @(posedge _410) begin
        if (_408)
            g_len_cap <= _1297;
        else
            g_len_cap <= _201;
    end
    assign _4520 = g_len_cap ? _4519 : g_len_known;
    assign _4522 = _2392 ? _1297 : _4520;
    assign _202 = _4522;
    always @(posedge _410) begin
        if (_408)
            g_len_known <= _1297;
        else
            g_len_known <= _202;
    end
    assign _2064 = g_len_known ? _2063 : _193;
    assign _5324 = g_cnt_0 + _5618;
    assign _5325 = _2066 ? _5324 : _5322;
    assign _5326 = _2051 ? _5325 : _5322;
    assign _5299 = _2423 ? _5298 : _2176;
    assign _4400 = _4392[7:7];
    assign _4399 = _4392[6:6];
    assign _4398 = _4392[5:5];
    assign _4397 = _4392[4:4];
    assign _4396 = _4392[3:3];
    assign _4395 = _4392[2:2];
    assign _4394 = _4392[1:1];
    assign _4390 = _4382[7:7];
    assign _4389 = _4382[6:6];
    assign _4388 = _4382[5:5];
    assign _4387 = _4382[4:4];
    assign _4386 = _4382[3:3];
    assign _4385 = _4382[2:2];
    assign _4384 = _4382[1:1];
    assign _4526 = _2296 ? _2386 : _4525;
    assign _203 = _4526;
    always @(posedge _410) begin
        if (_408)
            _4525 <= _1459;
        else
            _4525 <= _203;
    end
    assign _204 = _4525;
    assign _4341 = _4153 == _3634;
    assign _4342 = _4150 & _4341;
    assign _4339 = 9'b000000000;
    always @(posedge _410) begin
        if (_408)
            _4343 <= _4339;
        else
            if (_4342)
                _4343 <= _4143;
    end
    assign _4335 = _4153 == _3628;
    assign _4336 = _4150 & _4335;
    always @(posedge _410) begin
        if (_408)
            _4337 <= _4339;
        else
            if (_4336)
                _4337 <= _4143;
    end
    assign _4329 = _4153 == _3622;
    assign _4330 = _4150 & _4329;
    always @(posedge _410) begin
        if (_408)
            _4331 <= _4339;
        else
            if (_4330)
                _4331 <= _4143;
    end
    assign _4323 = _4153 == _3616;
    assign _4324 = _4150 & _4323;
    always @(posedge _410) begin
        if (_408)
            _4325 <= _4339;
        else
            if (_4324)
                _4325 <= _4143;
    end
    assign _4317 = _4153 == _3610;
    assign _4318 = _4150 & _4317;
    always @(posedge _410) begin
        if (_408)
            _4319 <= _4339;
        else
            if (_4318)
                _4319 <= _4143;
    end
    assign _4311 = _4153 == _3604;
    assign _4312 = _4150 & _4311;
    always @(posedge _410) begin
        if (_408)
            _4313 <= _4339;
        else
            if (_4312)
                _4313 <= _4143;
    end
    assign _4305 = _4153 == _3598;
    assign _4306 = _4150 & _4305;
    always @(posedge _410) begin
        if (_408)
            _4307 <= _4339;
        else
            if (_4306)
                _4307 <= _4143;
    end
    assign _4299 = _4153 == _3592;
    assign _4300 = _4150 & _4299;
    always @(posedge _410) begin
        if (_408)
            _4301 <= _4339;
        else
            if (_4300)
                _4301 <= _4143;
    end
    assign _4293 = _4153 == _3586;
    assign _4294 = _4150 & _4293;
    always @(posedge _410) begin
        if (_408)
            _4295 <= _4339;
        else
            if (_4294)
                _4295 <= _4143;
    end
    assign _4287 = _4153 == _3580;
    assign _4288 = _4150 & _4287;
    always @(posedge _410) begin
        if (_408)
            _4289 <= _4339;
        else
            if (_4288)
                _4289 <= _4143;
    end
    assign _4281 = _4153 == _3574;
    assign _4282 = _4150 & _4281;
    always @(posedge _410) begin
        if (_408)
            _4283 <= _4339;
        else
            if (_4282)
                _4283 <= _4143;
    end
    assign _4275 = _4153 == _3568;
    assign _4276 = _4150 & _4275;
    always @(posedge _410) begin
        if (_408)
            _4277 <= _4339;
        else
            if (_4276)
                _4277 <= _4143;
    end
    assign _4269 = _4153 == _3562;
    assign _4270 = _4150 & _4269;
    always @(posedge _410) begin
        if (_408)
            _4271 <= _4339;
        else
            if (_4270)
                _4271 <= _4143;
    end
    assign _4263 = _4153 == _3556;
    assign _4264 = _4150 & _4263;
    always @(posedge _410) begin
        if (_408)
            _4265 <= _4339;
        else
            if (_4264)
                _4265 <= _4143;
    end
    assign _4257 = _4153 == _3550;
    assign _4258 = _4150 & _4257;
    always @(posedge _410) begin
        if (_408)
            _4259 <= _4339;
        else
            if (_4258)
                _4259 <= _4143;
    end
    assign _4251 = _4153 == _3544;
    assign _4252 = _4150 & _4251;
    always @(posedge _410) begin
        if (_408)
            _4253 <= _4339;
        else
            if (_4252)
                _4253 <= _4143;
    end
    assign _4245 = _4153 == _3538;
    assign _4246 = _4150 & _4245;
    always @(posedge _410) begin
        if (_408)
            _4247 <= _4339;
        else
            if (_4246)
                _4247 <= _4143;
    end
    assign _4239 = _4153 == _3532;
    assign _4240 = _4150 & _4239;
    always @(posedge _410) begin
        if (_408)
            _4241 <= _4339;
        else
            if (_4240)
                _4241 <= _4143;
    end
    assign _4233 = _4153 == _3526;
    assign _4234 = _4150 & _4233;
    always @(posedge _410) begin
        if (_408)
            _4235 <= _4339;
        else
            if (_4234)
                _4235 <= _4143;
    end
    assign _4227 = _4153 == _3520;
    assign _4228 = _4150 & _4227;
    always @(posedge _410) begin
        if (_408)
            _4229 <= _4339;
        else
            if (_4228)
                _4229 <= _4143;
    end
    assign _4221 = _4153 == _3514;
    assign _4222 = _4150 & _4221;
    always @(posedge _410) begin
        if (_408)
            _4223 <= _4339;
        else
            if (_4222)
                _4223 <= _4143;
    end
    assign _4215 = _4153 == _3508;
    assign _4216 = _4150 & _4215;
    always @(posedge _410) begin
        if (_408)
            _4217 <= _4339;
        else
            if (_4216)
                _4217 <= _4143;
    end
    assign _4209 = _4153 == _3502;
    assign _4210 = _4150 & _4209;
    always @(posedge _410) begin
        if (_408)
            _4211 <= _4339;
        else
            if (_4210)
                _4211 <= _4143;
    end
    assign _4203 = _4153 == _3496;
    assign _4204 = _4150 & _4203;
    always @(posedge _410) begin
        if (_408)
            _4205 <= _4339;
        else
            if (_4204)
                _4205 <= _4143;
    end
    assign _4197 = _4153 == _3490;
    assign _4198 = _4150 & _4197;
    always @(posedge _410) begin
        if (_408)
            _4199 <= _4339;
        else
            if (_4198)
                _4199 <= _4143;
    end
    assign _4191 = _4153 == _3484;
    assign _4192 = _4150 & _4191;
    always @(posedge _410) begin
        if (_408)
            _4193 <= _4339;
        else
            if (_4192)
                _4193 <= _4143;
    end
    assign _4185 = _4153 == _3478;
    assign _4186 = _4150 & _4185;
    always @(posedge _410) begin
        if (_408)
            _4187 <= _4339;
        else
            if (_4186)
                _4187 <= _4143;
    end
    assign _4179 = _4153 == _3472;
    assign _4180 = _4150 & _4179;
    always @(posedge _410) begin
        if (_408)
            _4181 <= _4339;
        else
            if (_4180)
                _4181 <= _4143;
    end
    assign _4173 = _4153 == _3466;
    assign _4174 = _4150 & _4173;
    always @(posedge _410) begin
        if (_408)
            _4175 <= _4339;
        else
            if (_4174)
                _4175 <= _4143;
    end
    assign _4167 = _4153 == _3460;
    assign _4168 = _4150 & _4167;
    always @(posedge _410) begin
        if (_408)
            _4169 <= _4339;
        else
            if (_4168)
                _4169 <= _4143;
    end
    assign _4161 = _4153 == _2855;
    assign _4162 = _4150 & _4161;
    always @(posedge _410) begin
        if (_408)
            _4163 <= _4339;
        else
            if (_4162)
                _4163 <= _4143;
    end
    assign _4528 = _4153 + _2855;
    assign _4529 = _4150 ? _4528 : _4153;
    assign _205 = _4529;
    always @(posedge _410) begin
        if (_408)
            _4153 <= _2853;
        else
            _4153 <= _205;
    end
    assign _4155 = _4153 == _2853;
    assign _4156 = _4150 & _4155;
    assign f_pkt_pd0 = _2081 ? _2180 : g_byte_0;
    assign _4537 = _4536 ? f_pkt_pd1 : _4534;
    assign _4535 = _4531 ? f_pkt_pd1 : _4534;
    assign _4538 = _2518 ? _4537 : _4535;
    assign _206 = _4538;
    always @(posedge _410) begin
        if (_408)
            _4534 <= _1459;
        else
            _4534 <= _206;
    end
    assign f_pkt_pd1 = _1744 ? _1859 : g_byte;
    assign _4665 = _2511 ? _4534 : f_pkt_pd1;
    assign _4607 = _4606 ? f_eng_d : _4543;
    assign _4605 = _4540 ? f_eng_d : _4543;
    assign _4608 = _2591 ? _4607 : _4605;
    assign _207 = _4608;
    always @(posedge _410) begin
        if (_408)
            _4543 <= _1459;
        else
            _4543 <= _207;
    end
    assign _4596 = f_rx_sr[0:0];
    assign _4598 = { _4596,
                     _1446 };
    assign _4594 = f_rx_sr[7:7];
    assign _4595 = { _1446,
                     _4594 };
    assign _4599 = f_rx_msb ? _4598 : _4595;
    assign _4589 = f_rx_sr[1:0];
    assign _4591 = { _4589,
                     _1433 };
    assign _4587 = f_rx_sr[7:6];
    assign _4588 = { _1433,
                     _4587 };
    assign _4592 = f_rx_msb ? _4591 : _4588;
    assign _4582 = f_rx_sr[2:0];
    assign _4584 = { _4582,
                     _2853 };
    assign _4580 = f_rx_sr[7:5];
    assign _4581 = { _2853,
                     _4580 };
    assign _4585 = f_rx_msb ? _4584 : _4581;
    assign _4575 = f_rx_sr[3:0];
    assign _4577 = { _4575,
                     _2270 };
    assign _4573 = f_rx_sr[7:4];
    assign _4574 = { _2270,
                     _4573 };
    assign _4578 = f_rx_msb ? _4577 : _4574;
    assign _4568 = f_rx_sr[4:0];
    assign _4570 = { _4568,
                     _1305 };
    assign _4566 = f_rx_sr[7:3];
    assign _4567 = { _1305,
                     _4566 };
    assign _4571 = f_rx_msb ? _4570 : _4567;
    assign _4561 = f_rx_sr[5:0];
    assign _4563 = { _4561,
                     _3642 };
    assign _4559 = f_rx_sr[7:2];
    assign _4560 = { _3642,
                     _4559 };
    assign _4564 = f_rx_msb ? _4563 : _4560;
    assign _4554 = f_rx_sr[6:0];
    assign _4556 = { _4554,
                     _1297 };
    assign _4552 = f_rx_sr[7:1];
    assign _4553 = { _1297,
                     _4552 };
    assign _4557 = f_rx_msb ? _4556 : _4553;
    assign _4612 = f_a_rx_op == _1451;
    assign _4614 = _4612 ? _2690 : f_rx_msb;
    assign _4610 = f_a_rx_op == _1450;
    assign _4616 = _4610 ? _1297 : _4614;
    assign _4617 = f_act_en ? _4616 : f_rx_msb;
    assign _208 = _4617;
    always @(posedge _410) begin
        if (_408)
            f_rx_msb <= _1297;
        else
            f_rx_msb <= _208;
    end
    assign _4550 = f_rx_msb ? f_rx_sr : f_rx_sr;
    assign _4545 = _2230 - f_rx_n;
    assign _4546 = _4545[2:0];
    always @* begin
        case (_4546)
        0:
            _4600 <= _4550;
        1:
            _4600 <= _4557;
        2:
            _4600 <= _4564;
        3:
            _4600 <= _4571;
        4:
            _4600 <= _4578;
        5:
            _4600 <= _4585;
        6:
            _4600 <= _4592;
        default:
            _4600 <= _4599;
        endcase
    end
    assign _4629 = f_rx_sr[6:0];
    assign _4630 = { _4629,
                     _4626 };
    assign _4627 = f_rx_sr[7:1];
    assign _4625 = _455[7:7];
    assign _4624 = _455[6:6];
    assign _4623 = _455[5:5];
    assign _4622 = _455[4:4];
    assign _4621 = _455[3:3];
    assign _4620 = _455[2:2];
    assign _4619 = _455[1:1];
    assign _4618 = _455[0:0];
    always @* begin
        case (_2570)
        0:
            _4626 <= _4618;
        1:
            _4626 <= _4619;
        2:
            _4626 <= _4620;
        3:
            _4626 <= _4621;
        4:
            _4626 <= _4622;
        5:
            _4626 <= _4623;
        6:
            _4626 <= _4624;
        default:
            _4626 <= _4625;
        endcase
    end
    assign _4628 = { _4626,
                     _4627 };
    always @* begin
        case (f_a_rx_op)
        0:
            _4631 <= f_rx_sr;
        1:
            _4631 <= _4628;
        2:
            _4631 <= _4630;
        default:
            _4631 <= f_rx_sr;
        endcase
    end
    assign _4632 = f_act_en ? _4631 : f_rx_sr;
    assign _209 = _4632;
    always @(posedge _410) begin
        if (_408)
            f_rx_sr <= _1459;
        else
            f_rx_sr <= _209;
    end
    assign _4601 = f_partial ? _4600 : f_rx_sr;
    always @(posedge _410) begin
        if (_408)
            f_eng_d <= _1459;
        else
            f_eng_d <= _4601;
    end
    assign _4606 = _2550 & f_eng_push;
    assign _4657 = _4606 ? _2550 : _1297;
    assign _4539 = ~ _2550;
    assign _4540 = _4539 & f_eng_push;
    assign _4655 = _4540 ? _2690 : _2550;
    assign _4650 = f_rx_n + _2265;
    assign _4647 = f_rx_n == _2230;
    assign _4648 = ~ _4647;
    assign _4651 = _4648 ? _4650 : f_rx_n;
    assign _4643 = f_rx_n + _2265;
    assign _4640 = f_rx_n == _2230;
    assign _4641 = ~ _4640;
    assign _4644 = _4641 ? _4643 : f_rx_n;
    assign _4636 = f_a_rx_op == _2842;
    assign _4638 = _4636 ? _2270 : f_rx_n;
    assign _4634 = f_a_rx_op == _1451;
    assign _4645 = _4634 ? _4644 : _4638;
    assign _4633 = f_a_rx_op == _1450;
    assign _4652 = _4633 ? _4651 : _4645;
    assign _4653 = f_act_en ? _4652 : f_rx_n;
    assign _210 = _4653;
    always @(posedge _410) begin
        if (_408)
            f_rx_n <= _2270;
        else
            f_rx_n <= _210;
    end
    assign _2578 = f_rx_n == _2270;
    assign _2579 = ~ _2578;
    assign _2569 = _932[102:100];
    assign _2568 = _926[102:100];
    assign _2567 = _920[102:100];
    assign _2566 = _448[102:100];
    always @* begin
        case (f_winner)
        0:
            _2570 <= _2566;
        1:
            _2570 <= _2567;
        2:
            _2570 <= _2568;
        default:
            _2570 <= _2569;
        endcase
    end
    assign _2571 = _2570[0:0];
    assign _2565 = ~ f_entry_now;
    assign f_partial = _2565 & _2571;
    assign _2573 = ~ f_partial;
    assign _2580 = _2573 | _2579;
    assign _2558 = _932[97:96];
    assign _2557 = _926[97:96];
    assign _2556 = _920[97:96];
    assign _2555 = _448[97:96];
    always @* begin
        case (f_winner)
        0:
            _2559 <= _2555;
        1:
            _2559 <= _2556;
        2:
            _2559 <= _2557;
        default:
            _2559 <= _2558;
        endcase
    end
    assign f_a_rx_op = f_entry_now ? _3642 : _2559;
    assign _2563 = f_a_rx_op == _2842;
    assign _2564 = f_act_en & _2563;
    assign _2581 = _2564 & _2580;
    always @(posedge _410) begin
        if (_408)
            f_eng_push <= _1297;
        else
            f_eng_push <= _2581;
    end
    assign _2590 = _2550 | f_eng_push;
    assign _2587 = _2511 | _2514;
    assign _2588 = ~ _2587;
    assign _2586 = ~ _2479;
    assign _2589 = _2586 & _2588;
    assign _2591 = _2589 & _2590;
    assign _4658 = _2591 ? _4657 : _4655;
    assign _211 = _4658;
    always @(posedge _410) begin
        if (_408)
            _2550 <= _1297;
        else
            _2550 <= _211;
    end
    assign _4664 = _2550 ? _4543 : f_eng_d;
    assign _4536 = _2511 & _2514;
    assign _4662 = _4536 ? _2511 : _1297;
    assign _2512 = _316 & _328;
    assign _2513 = ~ _2512;
    assign _2514 = _1789 & _2513;
    assign _4530 = ~ _2511;
    assign _4531 = _4530 & _2514;
    assign _4660 = _4531 ? _2690 : _2511;
    assign _4663 = _2518 ? _4662 : _4660;
    assign _212 = _4663;
    always @(posedge _410) begin
        if (_408)
            _2511 <= _1297;
        else
            _2511 <= _212;
    end
    assign _2517 = _2511 | _2514;
    assign _2516 = ~ _2479;
    assign _2518 = _2516 & _2517;
    assign _4666 = _2518 ? _4665 : _4664;
    assign _4667 = _2479 ? f_pkt_pd0 : _4666;
    assign _213 = _4667;
    assign _214 = _213;
    assign _4142 = { gnd,
                     _214 };
    assign _216 = host_tx_data;
    assign _218 = host_tx_mark;
    assign _4141 = { _218,
                     _216 };
    assign _4143 = _387 ? _4142 : _4141;
    always @(posedge _410) begin
        if (_408)
            _4157 <= _4339;
        else
            if (_4156)
                _4157 <= _4143;
    end
    assign _5209 = _4140 + _2855;
    assign _5206 = ~ f_tx_empty;
    assign _2681 = ~ _328;
    assign _2682 = _316 & _2681;
    assign _2683 = ~ _2682;
    assign _2679 = ~ _2678;
    assign _1753 = ~ _328;
    assign _5195 = ~ _326;
    assign _5196 = _328 & _5195;
    assign _5197 = _5196 | _1749;
    assign _5200 = _5197 ? _1450 : _1451;
    assign _5188 = ~ _1771;
    assign _5189 = _1763 & _5188;
    assign _5190 = _846 | _5189;
    assign _5191 = _5190 | _5180;
    assign _5193 = _5191 ? _1451 : _5187;
    assign _5174 = g_run + _2424;
    assign _5171 = g_run + _2424;
    assign _5167 = vdd == g_last;
    assign _5165 = g_run == _1305;
    assign _5166 = ~ _5165;
    assign _5168 = _5166 & _5167;
    assign _5172 = _5168 ? _5171 : _2424;
    assign _5163 = _293 == _1451;
    assign _5175 = _5163 ? _5174 : _5172;
    assign _5176 = _5175 == _232;
    assign _5157 = g_run + _2424;
    assign _5153 = gnd == g_last;
    assign _5151 = g_run == _1305;
    assign _5152 = ~ _5151;
    assign _5154 = _5152 & _5153;
    assign _5158 = _5154 ? _5157 : _2424;
    assign _5149 = _293 == _1451;
    assign _5160 = _5149 ? _1305 : _5158;
    assign _5161 = _5160 == _232;
    assign _5177 = _1855 ? _5176 : _5161;
    assign _5178 = _1708 & _5177;
    assign _5179 = ~ _5178;
    assign _5145 = g_left == _4026;
    assign _5143 = g_left == _1433;
    assign _5146 = _4003 ? _5145 : _5143;
    assign _5138 = g_cnt + _5618;
    assign _5139 = _5138 == _1727;
    assign _5136 = g_cnt == _1727;
    assign _5140 = _1729 ? _5139 : _5136;
    assign _5134 = ~ _2466;
    assign _5135 = _1705 & _5134;
    assign _5141 = _5135 & _5140;
    assign _5147 = _5141 & _5146;
    assign _5180 = _5147 & _5179;
    assign _5182 = _5180 ? _2842 : _5133;
    assign _5184 = _2466 ? _3642 : _5182;
    assign _5130 = _1771 ? _5128 : _2842;
    assign _5124 = _1545 & _1543;
    assign _5126 = _5124 ? _1451 : g_mode;
    assign _5128 = _1751 ? _1451 : _5126;
    assign _5131 = _1763 ? _5130 : _5128;
    assign _4698 = _1771 ? _4697 : _4670;
    assign _4699 = _1763 ? _4698 : _4670;
    assign _219 = _4699;
    always @(posedge _410) begin
        if (_408)
            _4670 <= _1297;
        else
            _4670 <= _219;
    end
    assign _4711 = ~ _4697;
    assign _4709 = ~ f_lane1_out;
    assign _4710 = _4697 ? f_lane1_out : _4709;
    always @* begin
        case (_322)
        0:
            _4712 <= _4697;
        1:
            _4712 <= _4710;
        2:
            _4712 <= _4711;
        default:
            _4712 <= _4697;
        endcase
    end
    assign _4713 = _1771 ? _4712 : _2690;
    assign _4714 = _1763 ? _4713 : f_lane1_out;
    assign _1759 = g_ph == _1409;
    assign _1756 = ~ _1660;
    assign _1755 = ~ _1654;
    assign _1757 = _1755 & _1756;
    assign _1760 = _1757 & _1759;
    assign _1761 = _1550 ? vdd : _1760;
    assign _1762 = _326 ? _1703 : _1761;
    assign _4706 = ~ _1762;
    assign _4703 = _322 == _1451;
    assign _4700 = ~ _328;
    assign _4701 = _1523 & _4700;
    assign _4704 = _4701 & _4703;
    assign _4705 = _4704 & _1704;
    assign _4707 = _4705 & _4706;
    assign _4715 = _4707 ? _4670 : _4714;
    assign _4717 = _2450 ? _2690 : _4715;
    assign _4719 = _1746 ? _2690 : _4717;
    assign _4721 = _2435 ? _2690 : _4719;
    assign _4723 = _2433 ? _2690 : _4721;
    assign _220 = _4723;
    always @(posedge _410) begin
        if (_408)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _220;
    end
    assign _2448 = _1536 == f_lane1_out;
    assign _2449 = ~ _2448;
    assign _2442 = _322 == _1451;
    assign _2443 = ~ _2442;
    assign _2439 = ~ _326;
    assign _222 = host_lane1_readback;
    assign _2436 = ~ _328;
    assign _2437 = _1523 & _2436;
    assign _2438 = _2437 & _222;
    assign _2440 = _2438 & _2439;
    assign _2444 = _2440 & _2443;
    assign _2445 = _2444 & _1704;
    assign _2450 = _2445 & _2449;
    assign _5133 = _2450 ? _3642 : _5131;
    assign _1701 = ~ _1695;
    assign _1702 = _1698 & _1701;
    always @(posedge _410) begin
        if (_408)
            _1698 <= _1297;
        else
            _1698 <= _1695;
    end
    assign _1699 = ~ _1698;
    assign _1691 = _452[7:7];
    assign _1690 = _452[6:6];
    assign _1689 = _452[5:5];
    assign _1688 = _452[4:4];
    assign _1687 = _452[3:3];
    assign _1686 = _452[2:2];
    assign _1685 = _452[1:1];
    assign _1684 = _452[0:0];
    assign _224 = host_lane1_clk_pin;
    always @* begin
        case (_224)
        0:
            _1692 <= _1684;
        1:
            _1692 <= _1685;
        2:
            _1692 <= _1686;
        3:
            _1692 <= _1687;
        4:
            _1692 <= _1688;
        5:
            _1692 <= _1689;
        6:
            _1692 <= _1690;
        default:
            _1692 <= _1691;
        endcase
    end
    always @(posedge _410) begin
        if (_408)
            _1695 <= _1297;
        else
            _1695 <= _1692;
    end
    assign _1700 = _1695 & _1699;
    assign _226 = host_lane1_clk_edge;
    assign _1703 = _226 ? _1702 : _1700;
    assign _1682 = _1676 == _1409;
    assign _1679 = _1597 == _1676;
    assign _1670 = _320[15:2];
    assign _1671 = { _3642,
                     _1670 };
    assign _1667 = _320[15:1];
    assign _1668 = { _1297,
                     _1667 };
    assign _1672 = _1668 + _1671;
    assign _1664 = _320[15:1];
    assign _1665 = { _1297,
                     _1664 };
    assign _1662 = _328 & _1547;
    assign _1673 = _1662 ? _1672 : _1665;
    always @(posedge _410) begin
        if (_408)
            _1676 <= _1409;
        else
            _1676 <= _1673;
    end
    assign _1677 = g_ph == _1676;
    assign _1661 = ~ _1660;
    assign _1678 = _1661 & _1677;
    assign _1653 = ~ g_hoff;
    assign _1630 = _1627[17:0];
    assign _1624 = _1561 + _1563;
    always @(posedge _410) begin
        if (_408)
            _1627 <= _1963;
        else
            _1627 <= _1624;
    end
    assign _1628 = _1627[18:18];
    assign _1629 = ~ _1628;
    assign _1631 = { _1629,
                     _1630 };
    assign _1622 = _1614[17:0];
    assign _1620 = _1614[18:18];
    assign _1621 = ~ _1620;
    assign _1623 = { _1621,
                     _1622 };
    assign _1632 = _1623 < _1631;
    assign _1617 = _1614[17:0];
    assign _1612 = ~ _1592;
    assign _1611 = ~ _1610;
    assign _1613 = _1611 & _1612;
    assign _1607 = { gnd,
                     g_ph };
    assign _1600 = g_ph == _1409;
    assign _1601 = { _1600,
                     _1600 };
    assign _1602 = { _1601,
                     _1601 };
    assign _1603 = { _1602,
                     _1602 };
    assign _1604 = { _1603,
                     _1603 };
    assign _1605 = { _1604,
                     _1600 };
    assign _1598 = { gnd,
                     _1597 };
    assign _1606 = _1598 | _1605;
    assign _1591 = ~ _1590;
    assign _5120 = ~ g_hoff;
    assign _5117 = _1545 & _1543;
    assign _5118 = _5117 & _1547;
    assign _5119 = _5118 ? _1590 : g_hoff;
    assign _1656 = _1640 < g_ph;
    assign _1657 = ~ _1656;
    assign _1597 = g_ph - _5618;
    assign _5103 = g_ph + _5618;
    assign _5104 = _1660 ? _5103 : g_ph;
    assign _5105 = _1654 ? _1597 : _5104;
    assign _5107 = _1550 ? _1409 : _5105;
    assign _5109 = _5107 + _5618;
    assign _4755 = _4751 == _1364;
    assign _4747 = { gnd,
                     _320 };
    always @(posedge _410) begin
        if (_408)
            _4750 <= _1364;
        else
            _4750 <= _4747;
    end
    assign _4741 = { gnd,
                     _320 };
    assign _4743 = _4741 - _4448;
    always @(posedge _410) begin
        if (_408)
            _4746 <= _1364;
        else
            _4746 <= _4743;
    end
    assign _228 = host_lane1_div_frac;
    assign _4759 = { gnd,
                     _228 };
    assign _4761 = _4760[7:0];
    assign _4762 = _4757 ? _4761 : _4732;
    assign _4763 = _4729 ? _4762 : _4732;
    assign _4765 = _2435 ? _1459 : _4763;
    assign _229 = _4765;
    always @(posedge _410) begin
        if (_408)
            _4732 <= _1459;
        else
            _4732 <= _229;
    end
    assign _4758 = { gnd,
                     _4732 };
    assign _4760 = _4758 + _4759;
    assign _4766 = _4760[8:8];
    assign _4767 = _4757 ? _4766 : g_extra_0;
    assign _4768 = _4729 ? _4767 : g_extra_0;
    assign _4770 = _2435 ? _1297 : _4768;
    assign _230 = _4770;
    always @(posedge _410) begin
        if (_408)
            g_extra_0 <= _1297;
        else
            g_extra_0 <= _230;
    end
    assign _4751 = g_extra_0 ? _4750 : _4746;
    assign _4737 = { gnd,
                     g_ph };
    assign _4752 = _4737 == _4751;
    assign _1659 = _1634 & _1658;
    assign _1660 = _1659 & g_hoff;
    assign _4735 = ~ _1660;
    assign _4734 = ~ _1654;
    assign _4736 = _4734 & _4735;
    assign _4753 = _4736 & _4752;
    assign _4756 = _1550 ? _4755 : _4753;
    assign _4733 = ~ _326;
    assign _4757 = _4733 & _4756;
    assign _5111 = _4757 ? _1409 : _5109;
    assign _4728 = ~ _326;
    assign _5100 = ~ _1829;
    assign _2328 = f_pkt_tx_req1 | _2327;
    assign _2304 = f_pkt_tx_req0 | _2301;
    assign _2305 = ~ _2304;
    assign _5080 = f_pkt_gh & _4823;
    assign _5027 = f_pkt_wr1 ? _1297 : f_pkt_wv1;
    assign _1813 = _1811 == _1450;
    assign f_pkt_wr1 = f_rmw_go & _1813;
    assign _1795 = ~ f_pkt_wv1;
    assign _1815 = _1795 | f_pkt_wr1;
    assign _1790 = _316 & _328;
    assign _1784 = ~ _1744;
    assign _1778 = g_bitpos + _2424;
    assign _1773 = ~ _1713;
    assign g_tx_bit_0 = _1763 & _1771;
    assign _1774 = g_tx_bit_0 & _1773;
    assign _1775 = _1774 & g_data_left;
    assign _1776 = _1738 | _1775;
    assign _1779 = _1776 ? _1778 : g_bitpos;
    assign _1781 = _1779 == _1305;
    assign _1782 = ~ _1781;
    assign _1747 = _1746 & _328;
    assign _1783 = _1747 & _1782;
    assign _1785 = _1783 & _1784;
    always @(posedge _410) begin
        if (_408)
            _1788 <= _1297;
        else
            _1788 <= _1785;
    end
    assign _1743 = g_bitpos == _2733;
    assign _1734 = g_cnt[5:0];
    assign _1735 = _1734 < _240;
    assign _1736 = ~ _1735;
    assign _1730 = g_cnt[15:6];
    assign _1732 = _1730 == _1309;
    assign _1733 = ~ _1732;
    assign _1737 = _1733 | _1736;
    assign _232 = host_lane1_stuff_len;
    assign _5019 = g_run + _2424;
    assign _5020 = _1855 ? _5019 : _1305;
    assign _5015 = g_run + _2424;
    assign _5011 = _1855 == g_last;
    assign _5009 = g_run == _1305;
    assign _5010 = ~ _5009;
    assign _5012 = _5010 & _5011;
    assign _5016 = _5012 ? _5015 : _2424;
    assign _5007 = _293 == _1451;
    assign _5021 = _5007 ? _5020 : _5016;
    assign _5022 = _2466 ? _5005 : _5021;
    assign _5001 = g_run + _2424;
    assign _5002 = _4697 ? _5001 : _1305;
    assign _4997 = g_run + _2424;
    assign _4993 = _4697 == g_last;
    assign _4991 = g_run == _1305;
    assign _4992 = ~ _4991;
    assign _4994 = _4992 & _4993;
    assign _4998 = _4994 ? _4997 : _2424;
    assign _4989 = _293 == _1451;
    assign _5003 = _4989 ? _5002 : _4998;
    assign _4786 = _4785 ? _4783 : g_lim_0;
    assign _4787 = g_len_cap_0 ? _4786 : g_lim_0;
    assign _233 = _4787;
    always @(posedge _410) begin
        if (_408)
            g_lim_0 <= _1459;
        else
            g_lim_0 <= _233;
    end
    assign _1726 = { _1459,
                     g_lim_0 };
    assign _235 = host_lane1_frame_bits;
    assign _3981 = g_sr_0[14:0];
    assign _3982 = { _3981,
                     _1855 };
    assign _4788 = _1714 ? _3982 : g_sr_0;
    assign _4789 = _2466 ? g_sr_0 : _4788;
    assign _4790 = _1705 ? _4789 : g_sr_0;
    assign _4792 = _2435 ? _1409 : _4790;
    assign _236 = _4792;
    always @(posedge _410) begin
        if (_408)
            g_sr_0 <= _1409;
        else
            g_sr_0 <= _236;
    end
    assign _4778 = g_sr_0[3:0];
    assign _238 = host_lane1_len_max;
    assign _4779 = _238 < _4778;
    assign _4780 = _4779 ? _238 : _4778;
    assign _4782 = { _1297,
                     _4780,
                     _1305 };
    assign _240 = host_lane1_skip;
    assign _4776 = { _3642,
                     _240 };
    assign _4783 = _4776 + _4782;
    assign _4784 = { _1459,
                     _4783 };
    assign _4785 = _4784 < _235;
    assign _4813 = _4785 ? _2690 : g_len_known_0;
    assign _4799 = g_cnt[5:0];
    assign _4800 = _4799 == _277;
    assign _4795 = g_cnt[15:6];
    assign _4797 = _4795 == _1309;
    assign _4793 = ~ _279;
    assign _242 = host_lane1_len_en;
    assign _4794 = _242 & _4793;
    assign _4798 = _4794 & _4797;
    assign _4801 = _4798 & _4800;
    assign _4803 = _4801 ? _2690 : g_len_cap_0;
    assign _4804 = _1729 ? _4803 : g_len_cap_0;
    assign _4805 = _1714 ? _4804 : g_len_cap_0;
    assign _4806 = _2466 ? g_len_cap_0 : _4805;
    assign _4807 = _1705 ? _4806 : g_len_cap_0;
    assign _4809 = g_len_cap_0 ? _1297 : _4807;
    assign _4811 = _2435 ? _1297 : _4809;
    assign _243 = _4811;
    always @(posedge _410) begin
        if (_408)
            g_len_cap_0 <= _1297;
        else
            g_len_cap_0 <= _243;
    end
    assign _4814 = g_len_cap_0 ? _4813 : g_len_known_0;
    assign _4816 = _2435 ? _1297 : _4814;
    assign _244 = _4816;
    always @(posedge _410) begin
        if (_408)
            g_len_known_0 <= _1297;
        else
            g_len_known_0 <= _244;
    end
    assign _1727 = g_len_known_0 ? _1726 : _235;
    assign _4981 = g_cnt + _5618;
    assign _4982 = _1729 ? _4981 : _4979;
    assign _4983 = _1714 ? _4982 : _4979;
    assign _4956 = _2466 ? _4955 : _1855;
    assign _4694 = _4686[7:7];
    assign _4693 = _4686[6:6];
    assign _4692 = _4686[5:5];
    assign _4691 = _4686[4:4];
    assign _4690 = _4686[3:3];
    assign _4689 = _4686[2:2];
    assign _4688 = _4686[1:1];
    assign _4684 = _4676[7:7];
    assign _4683 = _4676[6:6];
    assign _4682 = _4676[5:5];
    assign _4681 = _4676[4:4];
    assign _4680 = _4676[3:3];
    assign _4679 = _4676[2:2];
    assign _4678 = _4676[1:1];
    assign _2385 = _403[127:120];
    assign _2384 = _403[119:112];
    assign _2383 = _403[111:104];
    assign _2382 = _403[103:96];
    assign _2381 = _403[95:88];
    assign _2380 = _403[87:80];
    assign _2379 = _403[79:72];
    assign _2378 = _403[71:64];
    assign _2377 = _403[63:56];
    assign _2376 = _403[55:48];
    assign _2375 = _403[47:40];
    assign _2374 = _403[39:32];
    assign _2373 = _403[31:24];
    assign _2372 = _403[23:16];
    assign _2371 = _403[15:8];
    assign _2370 = _403[7:0];
    always @* begin
        case (_1811)
        0:
            _2192 <= f_pkt_wa0;
        1:
            _2192 <= f_pkt_wa1;
        2:
            _2192 <= _2191;
        default:
            _2192 <= _2191;
        endcase
    end
    assign _2346 = f_pkt_addr0[11:0];
    assign _4817 = f_pkt_addr0[11:0];
    assign _4818 = f_pkt_acc0 ? _4817 : f_pkt_wa0;
    assign _245 = _4818;
    always @(posedge _410) begin
        if (_408)
            f_pkt_wa0 <= _1466;
        else
            f_pkt_wa0 <= _245;
    end
    assign _2347 = f_pkt_tx_req0 ? _2346 : f_pkt_wa0;
    assign _2343 = f_pkt_addr1[11:0];
    assign _4819 = f_pkt_addr1[11:0];
    assign _4820 = f_pkt_acc1 ? _4819 : f_pkt_wa1;
    assign _246 = _4820;
    always @(posedge _410) begin
        if (_408)
            f_pkt_wa1 <= _1466;
        else
            f_pkt_wa1 <= _246;
    end
    assign _2344 = f_pkt_tx_req1 ? _2343 : f_pkt_wa1;
    assign _1516 = ~ f_sweeping;
    assign _248 = host_pkt_addr;
    assign _1504 = { gnd,
                     _248 };
    assign _1510 = _1504 < _1509;
    assign _1511 = _251 & _1510;
    assign _4824 = ~ _4823;
    assign _4825 = f_pkt_gh & _4824;
    assign _249 = _4825;
    always @(posedge _410) begin
        if (_408)
            _2363 <= _1297;
        else
            _2363 <= _249;
    end
    assign _4852 = _1811 == _1451;
    assign _4853 = f_rmw_go & _4852;
    assign _251 = host_pkt_we;
    assign _4826 = _1517 ? _251 : _4823;
    assign _252 = _4826;
    always @(posedge _410) begin
        if (_408)
            _4823 <= _1297;
        else
            _4823 <= _252;
    end
    assign _4849 = ~ _4823;
    assign _1827 = f_pkt_addr1 < _1509;
    assign _1828 = ~ _1827;
    assign _1822 = { gnd,
                     _1819 };
    assign _254 = host_pkt1_start;
    assign _1821 = { gnd,
                     _254 };
    assign f_pkt_addr1 = _1821 + _1822;
    assign _1824 = f_pkt_addr1[12:12];
    assign _1825 = ~ _1824;
    assign _256 = host_pkt1_len;
    assign _4833 = 12'b000000000001;
    assign _4834 = _1819 + _4833;
    assign _4831 = _1819 + _4833;
    assign _4829 = f_pkt_g1 & f_pkt_tx_req1;
    assign _4832 = _4829 ? _4831 : _1819;
    assign _4835 = f_pkt_acc1 ? _4834 : _4832;
    assign _4837 = _4828 ? _1466 : _4835;
    assign _257 = _4837;
    always @(posedge _410) begin
        if (_408)
            _1819 <= _1466;
        else
            _1819 <= _257;
    end
    assign _1820 = _1819 < _256;
    assign _1826 = _1820 & _1825;
    assign _1829 = _1826 & _1828;
    assign _2323 = ~ _2322;
    assign _2318 = ~ _2317;
    assign _2313 = _1545 | _1523;
    assign _4845 = _4828 ? _2690 : _2311;
    assign _4847 = _4843 ? _1297 : _4845;
    assign _258 = _4847;
    always @(posedge _410) begin
        if (_408)
            _2311 <= _1297;
        else
            _2311 <= _258;
    end
    assign _2307 = ~ _328;
    assign _2308 = _316 & _2307;
    assign _2312 = _2308 & _2311;
    assign _2314 = _2312 & _2313;
    assign _2319 = _2314 & _2318;
    assign _2324 = _2319 & _2323;
    assign f_pkt_tx_req1 = _2324 & _1829;
    assign _2334 = f_pkt_tx_req1 | _2327;
    assign _2335 = ~ _2334;
    assign _2331 = f_pkt_tx_req0 | _2301;
    assign _2332 = ~ _2331;
    assign _2333 = _2280 & _2332;
    assign _2336 = _2333 & _2335;
    assign f_pkt_gh = _2336 & _2339;
    assign _4850 = f_pkt_gh & _4849;
    assign _4854 = _4850 | _4853;
    assign _4856 = _4854 ? _1297 : _2339;
    assign _4858 = _1517 ? _2690 : _4856;
    assign _4860 = f_spec_we ? _1297 : _4858;
    assign _259 = _4860;
    always @(posedge _410) begin
        if (_408)
            _2339 <= _1297;
        else
            _2339 <= _259;
    end
    assign _4861 = _2339 | _2363;
    assign _260 = _4861;
    assign _1512 = _260 | _1511;
    assign _1513 = _262 & _1512;
    assign _1514 = ~ _1513;
    assign _262 = host_pkt_req;
    assign _1515 = _262 & _1514;
    assign _1517 = _1515 & _1516;
    assign _4862 = _1517 ? _248 : _2191;
    assign _263 = _4862;
    always @(posedge _410) begin
        if (_408)
            _2191 <= _1466;
        else
            _2191 <= _263;
    end
    assign _2345 = f_pkt_g1 ? _2344 : _2191;
    assign _2348 = f_pkt_g0 ? _2347 : _2345;
    assign _2349 = f_rmw_go ? _2192 : _2348;
    assign _4863 = _2349[3:0];
    assign _264 = _4863;
    always @(posedge _410) begin
        if (_408)
            _2369 <= _2270;
        else
            _2369 <= _264;
    end
    always @* begin
        case (_2369)
        0:
            _2386 <= _2370;
        1:
            _2386 <= _2371;
        2:
            _2386 <= _2372;
        3:
            _2386 <= _2373;
        4:
            _2386 <= _2374;
        5:
            _2386 <= _2375;
        6:
            _2386 <= _2376;
        7:
            _2386 <= _2377;
        8:
            _2386 <= _2378;
        9:
            _2386 <= _2379;
        10:
            _2386 <= _2380;
        11:
            _2386 <= _2381;
        12:
            _2386 <= _2382;
        13:
            _2386 <= _2383;
        14:
            _2386 <= _2384;
        default:
            _2386 <= _2385;
        endcase
    end
    assign _4867 = _2322 ? _2386 : _4866;
    assign _265 = _4867;
    always @(posedge _410) begin
        if (_408)
            _4866 <= _1459;
        else
            _4866 <= _265;
    end
    assign _266 = _4866;
    assign _4671 = ~ _328;
    assign _4672 = _316 & _4671;
    assign _4673 = _4672 ? _266 : _4345;
    assign _267 = _2317;
    assign _2677 = ~ _267;
    assign _2675 = ~ _328;
    assign _2676 = _316 & _2675;
    assign _2678 = _2676 ? _2677 : f_tx_empty;
    assign _4675 = _2678 ? _1457 : _4673;
    assign _1857 = g_byte[7:1];
    assign _1858 = { _1855,
                     _1857 };
    assign _1837 = g_byte[6:0];
    assign _1856 = { _1837,
                     _1855 };
    assign _1859 = _270 ? _1858 : _1856;
    assign _4872 = _1738 ? _1859 : _4871;
    assign _4873 = _1729 ? _4872 : _4871;
    assign _4874 = _1714 ? _4873 : _4871;
    assign _4875 = _2466 ? _4871 : _4874;
    assign _4868 = g_data_left ? _4676 : g_byte;
    assign _4869 = _1713 ? g_byte : _4868;
    assign _4870 = _1771 ? _4869 : g_byte;
    assign _4871 = _1763 ? _4870 : g_byte;
    assign _4876 = _1705 ? _4875 : _4871;
    assign _268 = _4876;
    always @(posedge _410) begin
        if (_408)
            g_byte <= _1459;
        else
            g_byte <= _268;
    end
    assign _2672 = g_bitpos == _1305;
    assign _2669 = ~ _1713;
    assign _2670 = _2669 & g_data_left;
    assign _2673 = _2670 & _2672;
    assign _4676 = _2673 ? _4675 : g_byte;
    assign _4677 = _4676[0:0];
    assign _4685 = { _4677,
                     _4678,
                     _4679,
                     _4680,
                     _4681,
                     _4682,
                     _4683,
                     _4684 };
    assign _270 = host_lane1_lsb_first;
    assign _4686 = _270 ? _4676 : _4685;
    assign _4687 = _4686[0:0];
    assign _4884 = g_bitpos + _2424;
    assign _4885 = _1738 ? _4884 : _4882;
    assign _4886 = _1729 ? _4885 : _4882;
    assign _4887 = _1714 ? _4886 : _4882;
    assign _4888 = _2466 ? _4882 : _4887;
    assign _4878 = g_bitpos + _2424;
    assign _4879 = g_data_left ? _4878 : g_bitpos;
    assign _4880 = _1713 ? g_bitpos : _4879;
    assign _4881 = _1771 ? _4880 : g_bitpos;
    assign _4882 = _1763 ? _4881 : g_bitpos;
    assign _4889 = _1705 ? _4888 : _4882;
    assign _4891 = _2435 ? _1305 : _4889;
    assign _271 = _4891;
    always @(posedge _410) begin
        if (_408)
            g_bitpos <= _1305;
        else
            g_bitpos <= _271;
    end
    always @* begin
        case (g_bitpos)
        0:
            _4695 <= _4687;
        1:
            _4695 <= _4688;
        2:
            _4695 <= _4689;
        3:
            _4695 <= _4690;
        4:
            _4695 <= _4691;
        5:
            _4695 <= _4692;
        6:
            _4695 <= _4693;
        default:
            _4695 <= _4694;
        endcase
    end
    assign _273 = host_lane1_crc_inv;
    assign _275 = host_lane1_init;
    assign _4944 = g_crc[30:0];
    assign _4946 = { _4944,
                     _1297 };
    assign _4937 = g_crc[31:31];
    assign _4938 = _1855 ^ _4937;
    assign _4940 = _4938 ? _284 : _2873;
    assign _4934 = g_crc[30:0];
    assign _4936 = { _4934,
                     _1297 };
    assign _4941 = _4936 ^ _4940;
    assign _277 = host_lane1_len_pos;
    assign _4930 = g_cnt[5:0];
    assign _4931 = _4930 < _277;
    assign _4932 = ~ _4931;
    assign _4925 = g_cnt[15:6];
    assign _4927 = _4925 == _1309;
    assign _4928 = ~ _4927;
    assign _279 = host_lane1_crc_resid;
    assign _4924 = ~ _279;
    assign _4929 = _4924 | _4928;
    assign _4933 = _4929 | _4932;
    assign _4942 = _4933 ? _4941 : _4923;
    assign _4943 = _1729 ? _4942 : _4923;
    assign _281 = host_lane1_crc_width;
    assign _4901 = g_left - _4026;
    assign _4902 = _4003 ? _4901 : _4899;
    assign _4903 = _1714 ? _4902 : _4899;
    assign _4904 = _2466 ? _4899 : _4903;
    assign _4895 = g_left - _4026;
    assign _4896 = g_data_left ? g_left : _4895;
    assign _4897 = _1713 ? g_left : _4896;
    assign _4898 = _1771 ? _4897 : g_left;
    assign _4899 = _1763 ? _4898 : g_left;
    assign _4905 = _1705 ? _4904 : _4899;
    assign _4906 = _4893 ? _281 : _4905;
    assign _4908 = _2435 ? _1433 : _4906;
    assign _282 = _4908;
    always @(posedge _410) begin
        if (_408)
            g_left <= _1433;
        else
            g_left <= _282;
    end
    assign _1769 = g_left == _1433;
    assign _1770 = ~ _1769;
    assign _4001 = ~ g_data_left;
    assign _4000 = _1705 & _1714;
    assign _4002 = _4000 & _4001;
    assign _4003 = _4002 & _1770;
    assign _4947 = _4003 ? _4946 : _4943;
    assign _4948 = _1714 ? _4947 : _4923;
    assign _4949 = _2466 ? _4923 : _4948;
    assign _284 = host_lane1_poly;
    assign _4915 = g_crc[31:31];
    assign _4916 = _4697 ^ _4915;
    assign _4918 = _4916 ? _284 : _2873;
    assign _4912 = g_crc[30:0];
    assign _4914 = { _4912,
                     _1297 };
    assign _4919 = _4914 ^ _4918;
    assign _4909 = g_crc[30:0];
    assign _4911 = { _4909,
                     _1297 };
    assign _4920 = g_data_left ? _4919 : _4911;
    assign _4921 = _1713 ? g_crc : _4920;
    assign _4922 = _1771 ? _4921 : g_crc;
    assign _4923 = _1763 ? _4922 : g_crc;
    assign _4950 = _1705 ? _4949 : _4923;
    assign _4951 = _2435 ? _275 : _4950;
    assign _4953 = _2433 ? _2873 : _4951;
    assign _285 = _4953;
    always @(posedge _410) begin
        if (_408)
            g_crc <= _2873;
        else
            g_crc <= _285;
    end
    assign _4007 = g_crc[31:31];
    assign _4008 = _4007 ^ _273;
    assign _4696 = g_data_left ? _4695 : _4008;
    assign _4697 = _1713 ? _2463 : _4696;
    assign _4954 = _1771 ? _4697 : g_last;
    assign _4955 = _1763 ? _4954 : g_last;
    assign _4957 = _1705 ? _4956 : _4955;
    assign _4959 = _2435 ? _2690 : _4957;
    assign _286 = _4959;
    always @(posedge _410) begin
        if (_408)
            g_last <= vdd;
        else
            g_last <= _286;
    end
    assign _2462 = ~ g_last;
    assign _2459 = _293 == _1450;
    assign _2463 = _2459 ? _2462 : gnd;
    assign _4961 = _322 == _1450;
    assign _4962 = _4961 ? _1536 : g_prev;
    assign _4963 = _1705 ? _4962 : g_prev;
    assign _4965 = _2435 ? _2690 : _4963;
    assign _287 = _4965;
    always @(posedge _410) begin
        if (_408)
            g_prev <= vdd;
        else
            g_prev <= _287;
    end
    assign _1854 = _1536 == g_prev;
    assign _4966 = _1634 ? _1536 : _1850;
    assign _4967 = _1705 ? _1850 : _4966;
    assign _288 = _4967;
    always @(posedge _410) begin
        if (_408)
            _1850 <= _1297;
        else
            _1850 <= _288;
    end
    assign _1846 = ~ _1634;
    assign _4969 = _1634 ? _2690 : _1844;
    assign _4971 = _1705 ? _1297 : _4969;
    assign _4973 = _2435 ? _1297 : _4971;
    assign _289 = _4973;
    always @(posedge _410) begin
        if (_408)
            _1844 <= _1297;
        else
            _1844 <= _289;
    end
    assign _1840 = ~ _326;
    assign _1841 = _1547 & _1840;
    assign _1845 = _1841 & _1844;
    assign _1847 = _1845 & _1846;
    assign _1851 = _1847 ? _1850 : _1536;
    assign _1839 = _322 == _1450;
    assign _1855 = _1839 ? _1854 : _1851;
    assign _2464 = _1855 == _2463;
    assign _2465 = ~ _2464;
    assign _2466 = _1713 & _2465;
    assign _4984 = _2466 ? _4979 : _4983;
    assign _4975 = g_cnt + _5618;
    assign _4976 = g_data_left ? _4975 : g_cnt;
    assign _4977 = _1713 ? g_cnt : _4976;
    assign _4978 = _1771 ? _4977 : g_cnt;
    assign _4979 = _1763 ? _4978 : g_cnt;
    assign _4985 = _1705 ? _4984 : _4979;
    assign _4987 = _2435 ? _1409 : _4985;
    assign _290 = _4987;
    always @(posedge _410) begin
        if (_408)
            g_cnt <= _1409;
        else
            g_cnt <= _290;
    end
    assign g_data_left = g_cnt < _1727;
    assign _1764 = _1713 | g_data_left;
    assign _1771 = _1764 | _1770;
    assign _5004 = _1771 ? _5003 : g_run;
    assign _5005 = _1763 ? _5004 : g_run;
    assign _5023 = _1705 ? _5022 : _5005;
    assign _5025 = _2435 ? _1305 : _5023;
    assign _291 = _5025;
    always @(posedge _410) begin
        if (_408)
            g_run <= _1305;
        else
            g_run <= _291;
    end
    assign _1712 = g_run == _232;
    assign _293 = host_lane1_stuff;
    assign _1707 = _293 == _3642;
    assign _1708 = ~ _1707;
    assign _1713 = _1708 & _1712;
    assign _1714 = ~ _1713;
    assign _1715 = _1705 & _1714;
    assign _1729 = _1715 & g_data_left;
    assign _1738 = _1729 & _1737;
    assign _1744 = _1738 & _1743;
    assign _1789 = _1744 | _1788;
    assign f_pkt_push1 = _1789 & _1790;
    assign _1816 = f_pkt_push1 & _1815;
    assign f_pkt_acc1 = _1816 & _1829;
    assign _5029 = f_pkt_acc1 ? _2690 : _5027;
    assign _5031 = f_spec_we ? _1297 : _5029;
    assign _294 = _5031;
    always @(posedge _410) begin
        if (_408)
            f_pkt_wv1 <= _1297;
        else
            f_pkt_wv1 <= _294;
    end
    assign _2326 = _316 & _328;
    assign _2327 = _2326 & f_pkt_wv1;
    assign _5078 = f_pkt_g1 & _2327;
    assign _2300 = _366 & _382;
    assign _2301 = _2300 & f_pkt_wv0;
    assign _1506 = 7'b1000000;
    assign _5035 = _1506 < _296;
    assign _296 = host_spec_locs;
    assign _5033 = _296 == _1446;
    assign _5036 = _5033 | _5035;
    assign _5038 = _5036 ? _1506 : _296;
    assign _5039 = f_spec_we ? _5038 : _1507;
    assign _297 = _5039;
    always @(posedge _410) begin
        if (_408)
            _1507 <= _1506;
        else
            _1507 <= _297;
    end
    assign _1509 = { _1507,
                     _1433 };
    assign _2148 = f_pkt_addr0 < _1509;
    assign _2149 = ~ _2148;
    assign _2143 = { gnd,
                     _2140 };
    assign _299 = host_pkt0_start;
    assign _2142 = { gnd,
                     _299 };
    assign f_pkt_addr0 = _2142 + _2143;
    assign _2145 = f_pkt_addr0[12:12];
    assign _2146 = ~ _2145;
    assign _301 = host_pkt0_len;
    assign _5058 = _2140 + _4833;
    assign _5055 = _2140 + _4833;
    assign _5053 = f_pkt_g0 & f_pkt_tx_req0;
    assign _5056 = _5053 ? _5055 : _2140;
    assign _5042 = f_pkt_g1 ? _1450 : _1451;
    assign _5044 = f_pkt_g0 ? _3642 : _5042;
    assign _302 = _5044;
    always @(posedge _410) begin
        if (_408)
            _1811 <= _3642;
        else
            _1811 <= _302;
    end
    assign _2134 = _1811 == _3642;
    assign _1807 = ~ _1806;
    assign f_rmw_go = _1798 & _1807;
    assign f_pkt_wr0 = f_rmw_go & _2134;
    assign _5046 = f_pkt_wr0 ? _1297 : f_pkt_wv0;
    assign _5048 = f_pkt_acc0 ? _2690 : _5046;
    assign _5050 = f_spec_we ? _1297 : _5048;
    assign _303 = _5050;
    always @(posedge _410) begin
        if (_408)
            f_pkt_wv0 <= _1297;
        else
            f_pkt_wv0 <= _303;
    end
    assign _2132 = ~ f_pkt_wv0;
    assign _2136 = _2132 | f_pkt_wr0;
    assign _2127 = _366 & _382;
    assign f_pkt_push0 = _2126 & _2127;
    assign _2137 = f_pkt_push0 & _2136;
    assign f_pkt_acc0 = _2137 & _2150;
    assign _5059 = f_pkt_acc0 ? _5058 : _5056;
    assign _5061 = _5052 ? _1466 : _5059;
    assign _304 = _5061;
    always @(posedge _410) begin
        if (_408)
            _2140 <= _1466;
        else
            _2140 <= _304;
    end
    assign _2141 = _2140 < _301;
    assign _2147 = _2141 & _2146;
    assign _2150 = _2147 & _2149;
    assign _5068 = f_pkt_g0 & f_pkt_tx_req0;
    assign _5070 = _5052 ? _1297 : _5068;
    assign _5072 = _5067 ? _1297 : _5070;
    assign _305 = _5072;
    always @(posedge _410) begin
        if (_408)
            _2296 <= _1297;
        else
            _2296 <= _305;
    end
    assign _2297 = ~ _2296;
    assign _2292 = ~ _2291;
    assign _2287 = _1885 | _1863;
    assign _5074 = _5052 ? _2690 : _2285;
    assign _5076 = _5067 ? _1297 : _5074;
    assign _306 = _5076;
    always @(posedge _410) begin
        if (_408)
            _2285 <= _1297;
        else
            _2285 <= _306;
    end
    assign _2281 = ~ _382;
    assign _2282 = _366 & _2281;
    assign _2286 = _2282 & _2285;
    assign _2288 = _2286 & _2287;
    assign _2293 = _2288 & _2292;
    assign _2298 = _2293 & _2297;
    assign f_pkt_tx_req0 = _2298 & _2150;
    assign _2302 = f_pkt_tx_req0 | _2301;
    assign f_pkt_g0 = _2280 & _2302;
    assign _5077 = f_pkt_g0 & _2301;
    assign _5079 = _5077 | _5078;
    assign _5081 = _5079 | _5080;
    assign _308 = host_spec_locs_we;
    assign f_spec_we = _308 & _1484;
    assign _5083 = f_spec_we ? _1297 : _5081;
    assign _309 = _5083;
    always @(posedge _410) begin
        if (_408)
            _1798 <= _1297;
        else
            _1798 <= _309;
    end
    assign _2279 = ~ _1798;
    assign _1804 = ~ f_sweeping;
    assign _311 = host_rec_we;
    assign _1803 = _311 & _1484;
    assign f_store_we = _1803 & _1804;
    assign _1800 = f_beat < _2412;
    assign f_fetch_rd = f_in_fetch & _1800;
    assign _1802 = f_fetch_rd | f_sweeping;
    assign _1806 = _1802 | f_store_we;
    assign _2278 = ~ _1806;
    assign _2280 = _2278 & _2279;
    assign _2306 = _2280 & _2305;
    assign f_pkt_g1 = _2306 & _2328;
    assign _5084 = f_pkt_g1 & f_pkt_tx_req1;
    assign _5086 = _4828 ? _1297 : _5084;
    assign _5088 = _4843 ? _1297 : _5086;
    assign _312 = _5088;
    always @(posedge _410) begin
        if (_408)
            _2322 <= _1297;
        else
            _2322 <= _312;
    end
    assign _5093 = _2322 ? _2690 : _2317;
    assign _5089 = ~ _328;
    assign _5090 = _316 & _5089;
    assign _5091 = _5090 & _2680;
    assign _5095 = _5091 ? _1297 : _5093;
    assign _4828 = _383 == _2735;
    assign _5097 = _4828 ? _1297 : _5095;
    assign _4841 = _383 == _2412;
    assign _4839 = _383 == _2734;
    assign _4842 = _4839 | _4841;
    assign _4843 = _4842 | _417;
    assign _5099 = _4843 ? _1297 : _5097;
    assign _313 = _5099;
    always @(posedge _410) begin
        if (_408)
            _2317 <= _1297;
        else
            _2317 <= _313;
    end
    assign _5101 = _2317 | _5100;
    assign _314 = _5101;
    assign _1748 = ~ _328;
    assign _316 = host_pkt1_en;
    assign _1749 = _316 & _1748;
    assign _1750 = _1545 & _1749;
    assign _1751 = _1750 & _314;
    assign _4725 = _1545 & _1543;
    assign _4724 = _1523 | _846;
    assign _4726 = _4724 | _4725;
    assign _4727 = _4726 | _1751;
    assign _4729 = _4727 & _4728;
    assign _5112 = _4729 ? _5111 : g_ph;
    assign _5114 = _2435 ? _1409 : _5112;
    assign _317 = _5114;
    always @(posedge _410) begin
        if (_408)
            g_ph <= _1409;
        else
            g_ph <= _317;
    end
    assign _1655 = g_ph < _1640;
    assign _1585 = _1577[7:7];
    assign _1584 = _1577[6:6];
    assign _1583 = _1577[5:5];
    assign _1582 = _1577[4:4];
    assign _1581 = _1577[3:3];
    assign _1580 = _1577[2:2];
    assign _1579 = _1577[1:1];
    assign _1578 = _1577[0:0];
    always @* begin
        case (_324)
        0:
            _1586 <= _1578;
        1:
            _1586 <= _1579;
        2:
            _1586 <= _1580;
        3:
            _1586 <= _1581;
        4:
            _1586 <= _1582;
        5:
            _1586 <= _1583;
        6:
            _1586 <= _1584;
        default:
            _1586 <= _1585;
        endcase
    end
    always @(posedge _410) begin
        if (_408)
            _1589 <= _1297;
        else
            _1589 <= _1586;
    end
    assign _1590 = _1589 == _1536;
    assign _1609 = ~ g_hoff;
    assign _1610 = _1609 & _1590;
    assign _1658 = _1610 ? _1657 : _1655;
    assign _1649 = _1614[17:0];
    assign _1647 = _1614[18:18];
    assign _1648 = ~ _1647;
    assign _1650 = { _1648,
                     _1649 };
    assign _1645 = _1642[17:0];
    assign _1636 = _320[15:1];
    assign _1637 = { _1297,
                     _1636 };
    always @(posedge _410) begin
        if (_408)
            _1640 <= _1409;
        else
            _1640 <= _1637;
    end
    assign _1642 = { gnd,
                     _1640,
                     _1450 };
    assign _1643 = _1642[18:18];
    assign _1644 = ~ _1643;
    assign _1646 = { _1644,
                     _1645 };
    assign _1651 = _1646 < _1650;
    assign _5115 = _1651 | _1658;
    assign _5116 = _1634 & _5115;
    assign _5121 = _5116 ? _5120 : _5119;
    assign _5123 = _2435 ? _1297 : _5121;
    assign _318 = _5123;
    always @(posedge _410) begin
        if (_408)
            g_hoff <= _1297;
        else
            g_hoff <= _318;
    end
    assign _1592 = g_hoff & _1591;
    assign _1608 = _1592 ? _1607 : _1606;
    assign _1614 = { _1608,
                     _1613,
                     vdd };
    assign _1615 = _1614[18:18];
    assign _1616 = ~ _1615;
    assign _1618 = { _1616,
                     _1617 };
    assign _1570 = _1567[17:0];
    assign _1563 = { _1305,
                     _320 };
    assign _320 = host_lane1_div_int;
    assign _1556 = _320[15:1];
    assign _1557 = { _1297,
                     _1556 };
    assign _1558 = { _1305,
                     _1557 };
    assign _1559 = _1558[16:0];
    assign _1561 = { _1559,
                     _3642 };
    assign _1564 = _1561 - _1563;
    always @(posedge _410) begin
        if (_408)
            _1567 <= _1963;
        else
            _1567 <= _1564;
    end
    assign _1568 = _1567[18:18];
    assign _1569 = ~ _1568;
    assign _1571 = { _1569,
                     _1570 };
    assign _1619 = _1571 < _1618;
    assign _1633 = _1619 & _1632;
    assign _846 = g_mode == _2842;
    assign _1552 = _1523 | _846;
    assign _1551 = _1543 & _1547;
    assign _1553 = _1551 & _1552;
    assign _1634 = _1553 & _1633;
    assign _1652 = _1634 & _1651;
    assign _1654 = _1652 & _1653;
    assign _1680 = _1654 ? _1679 : _1678;
    assign _322 = host_lane1_code;
    assign _1547 = _322 == _1451;
    assign _1548 = ~ _1547;
    assign _1545 = g_mode == _1450;
    assign _1549 = _1545 | _1548;
    assign _1542 = ~ _326;
    always @(posedge _410) begin
        if (_408)
            _1539 <= _1297;
        else
            _1539 <= _1536;
    end
    assign _1532 = _452[7:7];
    assign _1531 = _452[6:6];
    assign _1530 = _452[5:5];
    assign _1529 = _452[4:4];
    assign _1528 = _452[3:3];
    assign _1527 = _452[2:2];
    assign _1526 = _452[1:1];
    assign _1525 = _452[0:0];
    assign _324 = host_lane1_data_pin;
    always @* begin
        case (_324)
        0:
            _1533 <= _1525;
        1:
            _1533 <= _1526;
        2:
            _1533 <= _1527;
        3:
            _1533 <= _1528;
        4:
            _1533 <= _1529;
        5:
            _1533 <= _1530;
        6:
            _1533 <= _1531;
        default:
            _1533 <= _1532;
        endcase
    end
    always @(posedge _410) begin
        if (_408)
            _1536 <= _1297;
        else
            _1536 <= _1533;
    end
    assign _1540 = _1536 ^ _1539;
    assign _1541 = _328 & _1540;
    assign _1543 = _1541 & _1542;
    assign _1550 = _1543 & _1549;
    assign _1683 = _1550 ? _1682 : _1680;
    assign _326 = host_lane1_clk_pin_en;
    assign _1704 = _326 ? _1703 : _1683;
    assign _328 = host_lane1_dir;
    assign _1524 = _1523 & _328;
    assign _1705 = _1524 & _1704;
    assign _5185 = _1705 ? _5184 : _5133;
    assign _1746 = _383 == _2734;
    assign _5187 = _1746 ? _3642 : _5185;
    assign _4893 = _383 == _2733;
    assign _5194 = _4893 ? _5193 : _5187;
    assign _2435 = _383 == _2735;
    assign _5201 = _2435 ? _5200 : _5194;
    assign _2432 = _383 == _2412;
    assign _2433 = _2432 | _417;
    assign _5203 = _2433 ? _3642 : _5201;
    assign _329 = _5203;
    always @(posedge _410) begin
        if (_408)
            g_mode <= _3642;
        else
            g_mode <= _329;
    end
    assign _1523 = g_mode == _1451;
    assign _1752 = _1523 | _1751;
    assign _1754 = _1752 & _1753;
    assign _1763 = _1754 & _1762;
    assign _2674 = _1763 & _2673;
    assign _2680 = _2674 & _2679;
    assign _2684 = _2680 & _2683;
    assign _2665 = ~ _382;
    assign _2666 = _366 & _2665;
    assign _2667 = ~ _2666;
    assign _2668 = _2664 & _2667;
    assign _2685 = _2668 | _2684;
    assign _2650 = f_a_tx_op == _1451;
    assign _2648 = f_a_tx_op == _1450;
    assign _2651 = _2648 | _2650;
    assign _5204 = f_act_en & _2651;
    assign _5205 = _5204 | _2685;
    assign _330 = _5205;
    assign _5207 = _330 & _5206;
    assign _5210 = _5207 ? _5209 : _4140;
    assign _331 = _5210;
    always @(posedge _410) begin
        if (_408)
            _4140 <= _2853;
        else
            _4140 <= _331;
    end
    always @* begin
        case (_4140)
        0:
            _4344 <= _4157;
        1:
            _4344 <= _4163;
        2:
            _4344 <= _4169;
        3:
            _4344 <= _4175;
        4:
            _4344 <= _4181;
        5:
            _4344 <= _4187;
        6:
            _4344 <= _4193;
        7:
            _4344 <= _4199;
        8:
            _4344 <= _4205;
        9:
            _4344 <= _4211;
        10:
            _4344 <= _4217;
        11:
            _4344 <= _4223;
        12:
            _4344 <= _4229;
        13:
            _4344 <= _4235;
        14:
            _4344 <= _4241;
        15:
            _4344 <= _4247;
        16:
            _4344 <= _4253;
        17:
            _4344 <= _4259;
        18:
            _4344 <= _4265;
        19:
            _4344 <= _4271;
        20:
            _4344 <= _4277;
        21:
            _4344 <= _4283;
        22:
            _4344 <= _4289;
        23:
            _4344 <= _4295;
        24:
            _4344 <= _4301;
        25:
            _4344 <= _4307;
        26:
            _4344 <= _4313;
        27:
            _4344 <= _4319;
        28:
            _4344 <= _4325;
        29:
            _4344 <= _4331;
        30:
            _4344 <= _4337;
        default:
            _4344 <= _4343;
        endcase
    end
    assign _4345 = _4344[7:0];
    assign _4377 = ~ _382;
    assign _4378 = _366 & _4377;
    assign _4379 = _4378 ? _204 : _4345;
    assign _332 = _2291;
    assign _2661 = ~ _332;
    assign _2659 = ~ _382;
    assign _2660 = _366 & _2659;
    assign _2662 = _2660 ? _2661 : f_tx_empty;
    assign _4381 = _2662 ? _1457 : _4379;
    assign _2178 = g_byte_0[7:1];
    assign _2179 = { _2176,
                     _2178 };
    assign _2158 = g_byte_0[6:0];
    assign _2177 = { _2158,
                     _2176 };
    assign _2180 = _335 ? _2179 : _2177;
    assign _5215 = _2075 ? _2180 : _5214;
    assign _5216 = _2066 ? _5215 : _5214;
    assign _5217 = _2051 ? _5216 : _5214;
    assign _5218 = _2423 ? _5214 : _5217;
    assign _5211 = g_data_left_0 ? _4382 : g_byte_0;
    assign _5212 = _2050 ? g_byte_0 : _5211;
    assign _5213 = _2108 ? _5212 : g_byte_0;
    assign _5214 = _2100 ? _5213 : g_byte_0;
    assign _5219 = _2042 ? _5218 : _5214;
    assign _333 = _5219;
    always @(posedge _410) begin
        if (_408)
            g_byte_0 <= _1459;
        else
            g_byte_0 <= _333;
    end
    assign _4382 = _2657 ? _4381 : g_byte_0;
    assign _4383 = _4382[0:0];
    assign _4391 = { _4383,
                     _4384,
                     _4385,
                     _4386,
                     _4387,
                     _4388,
                     _4389,
                     _4390 };
    assign _335 = host_lane0_lsb_first;
    assign _4392 = _335 ? _4382 : _4391;
    assign _4393 = _4392[0:0];
    assign _5227 = g_bitpos_0 + _2424;
    assign _5228 = _2075 ? _5227 : _5225;
    assign _5229 = _2066 ? _5228 : _5225;
    assign _5230 = _2051 ? _5229 : _5225;
    assign _5231 = _2423 ? _5225 : _5230;
    assign _5221 = g_bitpos_0 + _2424;
    assign _5222 = g_data_left_0 ? _5221 : g_bitpos_0;
    assign _5223 = _2050 ? g_bitpos_0 : _5222;
    assign _5224 = _2108 ? _5223 : g_bitpos_0;
    assign _5225 = _2100 ? _5224 : g_bitpos_0;
    assign _5232 = _2042 ? _5231 : _5225;
    assign _5234 = _2392 ? _1305 : _5232;
    assign _336 = _5234;
    always @(posedge _410) begin
        if (_408)
            g_bitpos_0 <= _1305;
        else
            g_bitpos_0 <= _336;
    end
    always @* begin
        case (g_bitpos_0)
        0:
            _4401 <= _4393;
        1:
            _4401 <= _4394;
        2:
            _4401 <= _4395;
        3:
            _4401 <= _4396;
        4:
            _4401 <= _4397;
        5:
            _4401 <= _4398;
        6:
            _4401 <= _4399;
        default:
            _4401 <= _4400;
        endcase
    end
    assign _338 = host_lane0_crc_inv;
    assign _340 = host_lane0_init;
    assign _5287 = g_crc_0[30:0];
    assign _5289 = { _5287,
                     _1297 };
    assign _5280 = g_crc_0[31:31];
    assign _5281 = _2176 ^ _5280;
    assign _5283 = _5281 ? _349 : _2873;
    assign _5277 = g_crc_0[30:0];
    assign _5279 = { _5277,
                     _1297 };
    assign _5284 = _5279 ^ _5283;
    assign _342 = host_lane0_len_pos;
    assign _5273 = g_cnt_0[5:0];
    assign _5274 = _5273 < _342;
    assign _5275 = ~ _5274;
    assign _5268 = g_cnt_0[15:6];
    assign _5270 = _5268 == _1309;
    assign _5271 = ~ _5270;
    assign _344 = host_lane0_crc_resid;
    assign _5267 = ~ _344;
    assign _5272 = _5267 | _5271;
    assign _5276 = _5272 | _5275;
    assign _5285 = _5276 ? _5284 : _5266;
    assign _5286 = _2066 ? _5285 : _5266;
    assign _346 = host_lane0_crc_width;
    assign _5244 = g_left_0 - _4026;
    assign _5245 = _4079 ? _5244 : _5242;
    assign _5246 = _2051 ? _5245 : _5242;
    assign _5247 = _2423 ? _5242 : _5246;
    assign _5238 = g_left_0 - _4026;
    assign _5239 = g_data_left_0 ? g_left_0 : _5238;
    assign _5240 = _2050 ? g_left_0 : _5239;
    assign _5241 = _2108 ? _5240 : g_left_0;
    assign _5242 = _2100 ? _5241 : g_left_0;
    assign _5248 = _2042 ? _5247 : _5242;
    assign _5249 = _5236 ? _346 : _5248;
    assign _5251 = _2392 ? _1433 : _5249;
    assign _347 = _5251;
    always @(posedge _410) begin
        if (_408)
            g_left_0 <= _1433;
        else
            g_left_0 <= _347;
    end
    assign _2106 = g_left_0 == _1433;
    assign _2107 = ~ _2106;
    assign _4077 = ~ g_data_left_0;
    assign _4076 = _2042 & _2051;
    assign _4078 = _4076 & _4077;
    assign _4079 = _4078 & _2107;
    assign _5290 = _4079 ? _5289 : _5286;
    assign _2051 = ~ _2050;
    assign _5291 = _2051 ? _5290 : _5266;
    assign _5292 = _2423 ? _5266 : _5291;
    assign _349 = host_lane0_poly;
    assign _5258 = g_crc_0[31:31];
    assign _5259 = _4403 ^ _5258;
    assign _5261 = _5259 ? _349 : _2873;
    assign _5255 = g_crc_0[30:0];
    assign _5257 = { _5255,
                     _1297 };
    assign _5262 = _5257 ^ _5261;
    assign _5252 = g_crc_0[30:0];
    assign _5254 = { _5252,
                     _1297 };
    assign _5263 = g_data_left_0 ? _5262 : _5254;
    assign _5264 = _2050 ? g_crc_0 : _5263;
    assign _5265 = _2108 ? _5264 : g_crc_0;
    assign _5266 = _2100 ? _5265 : g_crc_0;
    assign _5293 = _2042 ? _5292 : _5266;
    assign _5294 = _2392 ? _340 : _5293;
    assign _5296 = _2390 ? _2873 : _5294;
    assign _350 = _5296;
    always @(posedge _410) begin
        if (_408)
            g_crc_0 <= _2873;
        else
            g_crc_0 <= _350;
    end
    assign _4083 = g_crc_0[31:31];
    assign _4084 = _4083 ^ _338;
    assign _4402 = g_data_left_0 ? _4401 : _4084;
    assign _4403 = _2050 ? _2420 : _4402;
    assign _5297 = _2108 ? _4403 : g_last_0;
    assign _5298 = _2100 ? _5297 : g_last_0;
    assign _5300 = _2042 ? _5299 : _5298;
    assign _5302 = _2392 ? _2690 : _5300;
    assign _351 = _5302;
    always @(posedge _410) begin
        if (_408)
            g_last_0 <= vdd;
        else
            g_last_0 <= _351;
    end
    assign _2419 = ~ g_last_0;
    assign _2416 = _358 == _1450;
    assign _2420 = _2416 ? _2419 : gnd;
    assign _5304 = _376 == _1450;
    assign _5305 = _5304 ? _1876 : g_prev_0;
    assign _5306 = _2042 ? _5305 : g_prev_0;
    assign _5308 = _2392 ? _2690 : _5306;
    assign _352 = _5308;
    always @(posedge _410) begin
        if (_408)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _352;
    end
    assign _2175 = _1876 == g_prev_0;
    assign _5309 = _1971 ? _1876 : _2171;
    assign _5310 = _2042 ? _2171 : _5309;
    assign _353 = _5310;
    always @(posedge _410) begin
        if (_408)
            _2171 <= _1297;
        else
            _2171 <= _353;
    end
    assign _2167 = ~ _1971;
    assign _5312 = _1971 ? _2690 : _2165;
    assign _5314 = _2042 ? _1297 : _5312;
    assign _5316 = _2392 ? _1297 : _5314;
    assign _354 = _5316;
    always @(posedge _410) begin
        if (_408)
            _2165 <= _1297;
        else
            _2165 <= _354;
    end
    assign _2161 = ~ _378;
    assign _2162 = _1887 & _2161;
    assign _2166 = _2162 & _2165;
    assign _2168 = _2166 & _2167;
    assign _2172 = _2168 ? _2171 : _1876;
    assign _2160 = _376 == _1450;
    assign _2176 = _2160 ? _2175 : _2172;
    assign _2421 = _2176 == _2420;
    assign _2422 = ~ _2421;
    assign _2423 = _2050 & _2422;
    assign _5327 = _2423 ? _5322 : _5326;
    assign _5318 = g_cnt_0 + _5618;
    assign _5319 = g_data_left_0 ? _5318 : g_cnt_0;
    assign _5320 = _2050 ? g_cnt_0 : _5319;
    assign _5321 = _2108 ? _5320 : g_cnt_0;
    assign _5322 = _2100 ? _5321 : g_cnt_0;
    assign _5328 = _2042 ? _5327 : _5322;
    assign _5330 = _2392 ? _1409 : _5328;
    assign _355 = _5330;
    always @(posedge _410) begin
        if (_408)
            g_cnt_0 <= _1409;
        else
            g_cnt_0 <= _355;
    end
    assign g_data_left_0 = g_cnt_0 < _2064;
    assign _2101 = _2050 | g_data_left_0;
    assign _2108 = _2101 | _2107;
    assign _5347 = _2108 ? _5346 : g_run_0;
    assign _5348 = _2100 ? _5347 : g_run_0;
    assign _5366 = _2042 ? _5365 : _5348;
    assign _5368 = _2392 ? _1305 : _5366;
    assign _356 = _5368;
    always @(posedge _410) begin
        if (_408)
            g_run_0 <= _1305;
        else
            g_run_0 <= _356;
    end
    assign _2049 = g_run_0 == _190;
    assign _358 = host_lane0_stuff;
    assign _2044 = _358 == _3642;
    assign _2045 = ~ _2044;
    assign _2050 = _2045 & _2049;
    assign _2653 = ~ _2050;
    assign _2654 = _2653 & g_data_left_0;
    assign _2657 = _2654 & _2656;
    assign _2038 = ~ _2032;
    assign _2039 = _2035 & _2038;
    always @(posedge _410) begin
        if (_408)
            _2035 <= _1297;
        else
            _2035 <= _2032;
    end
    assign _2036 = ~ _2035;
    assign _2028 = _452[7:7];
    assign _2027 = _452[6:6];
    assign _2026 = _452[5:5];
    assign _2025 = _452[4:4];
    assign _2024 = _452[3:3];
    assign _2023 = _452[2:2];
    assign _2022 = _452[1:1];
    assign _2021 = _452[0:0];
    assign _360 = host_lane0_clk_pin;
    always @* begin
        case (_360)
        0:
            _2029 <= _2021;
        1:
            _2029 <= _2022;
        2:
            _2029 <= _2023;
        3:
            _2029 <= _2024;
        4:
            _2029 <= _2025;
        5:
            _2029 <= _2026;
        6:
            _2029 <= _2027;
        default:
            _2029 <= _2028;
        endcase
    end
    always @(posedge _410) begin
        if (_408)
            _2032 <= _1297;
        else
            _2032 <= _2029;
    end
    assign _2037 = _2032 & _2036;
    assign _362 = host_lane0_clk_edge;
    assign _2040 = _362 ? _2039 : _2037;
    assign _2096 = g_ph_0 == _1409;
    assign _1996 = _1971 & _1995;
    assign _1997 = _1996 & g_hoff_0;
    assign _2093 = ~ _1997;
    assign _2092 = ~ _1991;
    assign _2094 = _2092 & _2093;
    assign _2097 = _2094 & _2096;
    assign _2098 = _1890 ? vdd : _2097;
    assign _2099 = _378 ? _2040 : _2098;
    assign _2090 = ~ _382;
    assign _2089 = _1863 | _2088;
    assign _2091 = _2089 & _2090;
    assign _2100 = _2091 & _2099;
    assign _2658 = _2100 & _2657;
    assign _2664 = _2658 & _2663;
    assign _5369 = ~ _382;
    assign _5370 = _366 & _5369;
    assign _5371 = _5370 & _2664;
    assign _5375 = _5371 ? _1297 : _5373;
    assign _5052 = _383 == _2424;
    assign _5377 = _5052 ? _1297 : _5375;
    assign _5065 = _383 == _2412;
    assign _5063 = _383 == _2411;
    assign _5066 = _5063 | _5065;
    assign _5067 = _5066 | _417;
    assign _5379 = _5067 ? _1297 : _5377;
    assign _363 = _5379;
    always @(posedge _410) begin
        if (_408)
            _2291 <= _1297;
        else
            _2291 <= _363;
    end
    assign _5381 = _2291 | _5380;
    assign _364 = _5381;
    assign _2085 = ~ _382;
    assign _366 = host_pkt0_en;
    assign _2086 = _366 & _2085;
    assign _2087 = _1885 & _2086;
    assign _2088 = _2087 & _364;
    assign _4431 = _1885 & _1883;
    assign _4430 = _1863 | _832;
    assign _4432 = _4430 | _4431;
    assign _4433 = _4432 | _2088;
    assign _4435 = _4433 & _4434;
    assign _5392 = _4435 ? _5391 : g_ph_0;
    assign _5394 = _2392 ? _1409 : _5392;
    assign _367 = _5394;
    always @(posedge _410) begin
        if (_408)
            g_ph_0 <= _1409;
        else
            g_ph_0 <= _367;
    end
    assign _1992 = g_ph_0 < _1977;
    assign _1922 = _1577[7:7];
    assign _1921 = _1577[6:6];
    assign _1920 = _1577[5:5];
    assign _1919 = _1577[4:4];
    assign _1918 = _1577[3:3];
    assign _1917 = _1577[2:2];
    assign _1916 = _1577[1:1];
    assign _369 = pins_hn;
    always @(posedge _410) begin
        if (_408)
            _1577 <= _1459;
        else
            _1577 <= _369;
    end
    assign _1915 = _1577[0:0];
    always @* begin
        case (_374)
        0:
            _1923 <= _1915;
        1:
            _1923 <= _1916;
        2:
            _1923 <= _1917;
        3:
            _1923 <= _1918;
        4:
            _1923 <= _1919;
        5:
            _1923 <= _1920;
        6:
            _1923 <= _1921;
        default:
            _1923 <= _1922;
        endcase
    end
    always @(posedge _410) begin
        if (_408)
            _1926 <= _1297;
        else
            _1926 <= _1923;
    end
    assign _1927 = _1926 == _1876;
    assign _1946 = ~ g_hoff_0;
    assign _1947 = _1946 & _1927;
    assign _1995 = _1947 ? _1994 : _1992;
    assign _1986 = _1951[17:0];
    assign _1984 = _1951[18:18];
    assign _1985 = ~ _1984;
    assign _1987 = { _1985,
                     _1986 };
    assign _1982 = _1979[17:0];
    assign _1973 = _372[15:1];
    assign _1974 = { _1297,
                     _1973 };
    always @(posedge _410) begin
        if (_408)
            _1977 <= _1409;
        else
            _1977 <= _1974;
    end
    assign _1979 = { gnd,
                     _1977,
                     _1450 };
    assign _1980 = _1979[18:18];
    assign _1981 = ~ _1980;
    assign _1983 = { _1981,
                     _1982 };
    assign _1988 = _1983 < _1987;
    assign _5395 = _1988 | _1995;
    assign _5396 = _1971 & _5395;
    assign _5401 = _5396 ? _5400 : _5399;
    assign _5403 = _2392 ? _1297 : _5401;
    assign _370 = _5403;
    always @(posedge _410) begin
        if (_408)
            g_hoff_0 <= _1297;
        else
            g_hoff_0 <= _370;
    end
    assign _1929 = g_hoff_0 & _1928;
    assign _1945 = _1929 ? _1944 : _1943;
    assign _1951 = { _1945,
                     _1950,
                     vdd };
    assign _1952 = _1951[18:18];
    assign _1953 = ~ _1952;
    assign _1955 = { _1953,
                     _1954 };
    assign _1910 = _1907[17:0];
    assign _1903 = { _1305,
                     _372 };
    assign _372 = host_lane0_div_int;
    assign _1896 = _372[15:1];
    assign _1897 = { _1297,
                     _1896 };
    assign _1898 = { _1305,
                     _1897 };
    assign _1899 = _1898[16:0];
    assign _1901 = { _1899,
                     _3642 };
    assign _1904 = _1901 - _1903;
    always @(posedge _410) begin
        if (_408)
            _1907 <= _1963;
        else
            _1907 <= _1904;
    end
    assign _1908 = _1907[18:18];
    assign _1909 = ~ _1908;
    assign _1911 = { _1909,
                     _1910 };
    assign _1956 = _1911 < _1955;
    assign _1970 = _1956 & _1969;
    assign _832 = g_mode_0 == _2842;
    assign _1892 = _1863 | _832;
    assign _1891 = _1883 & _1887;
    assign _1893 = _1891 & _1892;
    assign _1971 = _1893 & _1970;
    assign _1989 = _1971 & _1988;
    assign _1991 = _1989 & _1990;
    assign _2017 = _1991 ? _2016 : _2015;
    assign _1887 = _376 == _1451;
    assign _1888 = ~ _1887;
    assign _1885 = g_mode_0 == _1450;
    assign _1889 = _1885 | _1888;
    assign _1882 = ~ _378;
    always @(posedge _410) begin
        if (_408)
            _1879 <= _1297;
        else
            _1879 <= _1876;
    end
    assign _1872 = _452[7:7];
    assign _1871 = _452[6:6];
    assign _1870 = _452[5:5];
    assign _1869 = _452[4:4];
    assign _1868 = _452[3:3];
    assign _1867 = _452[2:2];
    assign _1866 = _452[1:1];
    assign _1865 = _452[0:0];
    assign _374 = host_lane0_data_pin;
    always @* begin
        case (_374)
        0:
            _1873 <= _1865;
        1:
            _1873 <= _1866;
        2:
            _1873 <= _1867;
        3:
            _1873 <= _1868;
        4:
            _1873 <= _1869;
        5:
            _1873 <= _1870;
        6:
            _1873 <= _1871;
        default:
            _1873 <= _1872;
        endcase
    end
    always @(posedge _410) begin
        if (_408)
            _1876 <= _1297;
        else
            _1876 <= _1873;
    end
    assign _1880 = _1876 ^ _1879;
    assign _1881 = _382 & _1880;
    assign _1883 = _1881 & _1882;
    assign _1890 = _1883 & _1889;
    assign _2020 = _1890 ? _2019 : _2017;
    assign _2041 = _378 ? _2040 : _2020;
    assign _376 = host_lane0_code;
    assign _2399 = _376 == _1451;
    assign _2400 = ~ _2399;
    assign _378 = host_lane0_clk_pin_en;
    assign _2396 = ~ _378;
    assign _380 = host_lane0_readback;
    assign _382 = host_lane0_dir;
    assign _2393 = ~ _382;
    assign _2394 = _1863 & _2393;
    assign _2395 = _2394 & _380;
    assign _2397 = _2395 & _2396;
    assign _2401 = _2397 & _2400;
    assign _2402 = _2401 & _2041;
    assign _2407 = _2402 & _2406;
    assign _5417 = _2407 ? _3642 : _5415;
    assign _5469 = _2042 ? _5468 : _5417;
    assign _2083 = _383 == _2411;
    assign _5471 = _2083 ? _3642 : _5469;
    assign _5236 = _383 == _2739;
    assign _5478 = _5236 ? _5477 : _5471;
    assign _2392 = _383 == _2424;
    assign _5485 = _2392 ? _5484 : _5478;
    assign _3692 = _932[90:88];
    assign _3691 = _926[90:88];
    assign _3690 = _920[90:88];
    assign _3689 = _448[90:88];
    always @* begin
        case (f_winner)
        0:
            _3693 <= _3689;
        1:
            _3693 <= _3690;
        2:
            _3693 <= _3691;
        default:
            _3693 <= _3692;
        endcase
    end
    assign _3685 = _932[87:87];
    assign _3684 = _926[87:87];
    assign _3683 = _920[87:87];
    assign _3682 = _448[87:87];
    always @* begin
        case (f_winner)
        0:
            _3686 <= _3682;
        1:
            _3686 <= _3683;
        2:
            _3686 <= _3684;
        default:
            _3686 <= _3685;
        endcase
    end
    assign _5404 = ~ _3686;
    assign _5405 = _1426 & _5404;
    assign _5407 = _5405 ? _3693 : _1305;
    assign _383 = _5407;
    assign _2389 = _383 == _2412;
    assign _2390 = _2389 | _417;
    assign _5487 = _2390 ? _3642 : _5485;
    assign _384 = _5487;
    always @(posedge _410) begin
        if (_408)
            g_mode_0 <= _3642;
        else
            g_mode_0 <= _384;
    end
    assign _1863 = g_mode_0 == _1451;
    assign _1864 = _1863 & _382;
    assign _2042 = _1864 & _2041;
    assign _2052 = _2042 & _2051;
    assign _2066 = _2052 & g_data_left_0;
    assign _2075 = _2066 & _2074;
    assign _2081 = _2075 & _2080;
    assign _2126 = _2081 | _2125;
    assign _2479 = _2126 & _2478;
    assign _4124 = _2479 | _2518;
    assign _386 = host_rx_to_tx;
    assign _4125 = _386 & _4124;
    assign _387 = _4125;
    assign _4148 = _387 | _4147;
    assign _4150 = _4148 & _4149;
    assign _5488 = _4150 ^ _5207;
    assign _5494 = _5488 ? _5493 : _388;
    always @(posedge _410) begin
        if (_408)
            _5497 <= _1433;
        else
            _5497 <= _5494;
    end
    assign _388 = _5497;
    assign f_tx_empty = _388 == _1433;
    assign _5504 = ~ f_tx_empty;
    assign _5506 = _5504 & f_tx_head_mark;
    assign _5501 = f_a_tx_op == _1451;
    assign _2645 = _539[28:27];
    assign _932 = _447[511:400];
    assign _2643 = _932[95:94];
    assign _926 = _447[399:288];
    assign _2642 = _926[95:94];
    assign _2641 = _920[95:94];
    assign _2640 = _448[95:94];
    always @* begin
        case (f_winner)
        0:
            _2644 <= _2640;
        1:
            _2644 <= _2641;
        2:
            _2644 <= _2642;
        default:
            _2644 <= _2643;
        endcase
    end
    assign f_a_tx_op = f_entry_now ? _2645 : _2644;
    assign _5499 = f_a_tx_op == _1450;
    assign _5502 = _5499 | _5501;
    assign _5503 = f_act_en & _5502;
    assign _5507 = _5503 ? _5506 : f_tx_last;
    assign _389 = _5507;
    always @(posedge _410) begin
        if (_408)
            f_tx_last <= _1297;
        else
            f_tx_last <= _389;
    end
    assign _1040 = _920[62:62];
    assign _1039 = _1037 == _2270;
    assign _1041 = _1039 & _1040;
    assign _1042 = _1041 & f_tx_last;
    assign _1043 = ~ _1042;
    assign _1037 = _920[61:58];
    always @* begin
        case (_1037)
        0:
            _1044 <= _1043;
        1:
            _1044 <= _797;
        2:
            _1044 <= _801;
        3:
            _1044 <= _805;
        4:
            _1044 <= f_tx_empty;
        5:
            _1044 <= _809;
        6:
            _1044 <= f_flag6;
        7:
            _1044 <= _827;
        8:
            _1044 <= _832;
        9:
            _1044 <= _835;
        10:
            _1044 <= _838;
        11:
            _1044 <= _841;
        12:
            _1044 <= _846;
        13:
            _1044 <= _849;
        14:
            _1044 <= _852;
        default:
            _1044 <= _855;
        endcase
    end
    assign _1045 = _1044 ^ _1040;
    assign _1032 = _920[57:42];
    assign _1034 = _1032 == _1294;
    assign _1023 = _969[57:42];
    assign _1024 = { gnd,
                     _1023 };
    assign _1025 = _1024 + _1012;
    always @(posedge _410) begin
        if (_408)
            _1028 <= _1364;
        else
            _1028 <= _1025;
    end
    assign _1029 = _1028 < _968;
    assign _1030 = ~ _1029;
    assign _1019 = _920[41:26];
    assign _1021 = _1019 == _1409;
    assign _1012 = { _1348,
                     _1011 };
    assign _970 = _969[41:26];
    assign _971 = { gnd,
                    _970 };
    assign _1013 = _971 + _1012;
    always @(posedge _410) begin
        if (_408)
            _1016 <= _1364;
        else
            _1016 <= _1013;
    end
    assign gnd = 1'b0;
    assign _968 = { gnd,
                    _965 };
    assign _1017 = _968 < _1016;
    assign _1018 = ~ _1017;
    assign _1022 = _1018 | _1021;
    assign _1031 = _1022 & _1030;
    assign _5528 = { _1312,
                     _5527 };
    assign _5522 = _489 + _5618;
    assign _5518 = _489 == _1294;
    assign _5519 = ~ _5518;
    assign _5520 = f_tick & _5519;
    assign _5523 = _5520 ? _5522 : _489;
    assign _5515 = f_a_rst[2:2];
    assign _5516 = f_act_en & _5515;
    assign _5529 = _5516 ? _5528 : _5523;
    assign _5531 = _2768 ? _1409 : _5529;
    assign _390 = _5531;
    always @(posedge _410) begin
        if (_408)
            _489 <= _1409;
        else
            _489 <= _390;
    end
    assign _1273 = _1243[0:0];
    assign _1275 = _1273 ? _750 : _1305;
    assign _1270 = _1243[1:1];
    assign _1272 = _1270 ? _724 : _1305;
    assign _1276 = _1272 < _1275;
    assign _1277 = _1276 ? _1275 : _1272;
    assign _1265 = _1243[2:2];
    assign _1267 = _1265 ? _696 : _1305;
    assign _1262 = _1243[3:3];
    assign _1264 = _1262 ? _670 : _1305;
    assign _1268 = _1264 < _1267;
    assign _1269 = _1268 ? _1267 : _1264;
    assign _1278 = _1269 < _1277;
    assign _1279 = _1278 ? _1277 : _1269;
    assign _1255 = _1243[4:4];
    assign _1257 = _1255 ? _640 : _1305;
    assign _1252 = _1243[5:5];
    assign _1254 = _1252 ? _614 : _1305;
    assign _1258 = _1254 < _1257;
    assign _1259 = _1258 ? _1257 : _1254;
    assign _1247 = _1243[6:6];
    assign _1249 = _1247 ? _586 : _1305;
    assign _1242 = _516[511:400];
    assign _1243 = _1242[23:16];
    assign _1244 = _1243[7:7];
    assign _1246 = _1244 ? _560 : _1305;
    assign _1250 = _1246 < _1249;
    assign _1251 = _1250 ? _1249 : _1246;
    assign _1260 = _1251 < _1259;
    assign _1261 = _1260 ? _1259 : _1251;
    assign _1280 = _1261 < _1279;
    assign _1281 = _1280 ? _1279 : _1261;
    always @(posedge _410) begin
        if (_408)
            f_adjage3 <= _1305;
        else
            f_adjage3 <= _1281;
    end
    assign _1146 = _1116[0:0];
    assign _1148 = _1146 ? _750 : _1305;
    assign _1143 = _1116[1:1];
    assign _1145 = _1143 ? _724 : _1305;
    assign _1149 = _1145 < _1148;
    assign _1150 = _1149 ? _1148 : _1145;
    assign _1138 = _1116[2:2];
    assign _1140 = _1138 ? _696 : _1305;
    assign _1135 = _1116[3:3];
    assign _1137 = _1135 ? _670 : _1305;
    assign _1141 = _1137 < _1140;
    assign _1142 = _1141 ? _1140 : _1137;
    assign _1151 = _1142 < _1150;
    assign _1152 = _1151 ? _1150 : _1142;
    assign _1128 = _1116[4:4];
    assign _1130 = _1128 ? _640 : _1305;
    assign _1125 = _1116[5:5];
    assign _1127 = _1125 ? _614 : _1305;
    assign _1131 = _1127 < _1130;
    assign _1132 = _1131 ? _1130 : _1127;
    assign _1120 = _1116[6:6];
    assign _1122 = _1120 ? _586 : _1305;
    assign _1112 = _516[399:288];
    assign _1116 = _1112[23:16];
    assign _1117 = _1116[7:7];
    assign _1119 = _1117 ? _560 : _1305;
    assign _1123 = _1119 < _1122;
    assign _1124 = _1123 ? _1122 : _1119;
    assign _1133 = _1124 < _1132;
    assign _1134 = _1133 ? _1132 : _1124;
    assign _1153 = _1134 < _1152;
    assign _1154 = _1153 ? _1152 : _1134;
    always @(posedge _410) begin
        if (_408)
            f_adjage2 <= _1305;
        else
            f_adjage2 <= _1154;
    end
    assign _1003 = _973[0:0];
    assign _1005 = _1003 ? _750 : _1305;
    assign _1000 = _973[1:1];
    assign _1002 = _1000 ? _724 : _1305;
    assign _1006 = _1002 < _1005;
    assign _1007 = _1006 ? _1005 : _1002;
    assign _995 = _973[2:2];
    assign _997 = _995 ? _696 : _1305;
    assign _992 = _973[3:3];
    assign _994 = _992 ? _670 : _1305;
    assign _998 = _994 < _997;
    assign _999 = _998 ? _997 : _994;
    assign _1008 = _999 < _1007;
    assign _1009 = _1008 ? _1007 : _999;
    assign _985 = _973[4:4];
    assign _987 = _985 ? _640 : _1305;
    assign _982 = _973[5:5];
    assign _984 = _982 ? _614 : _1305;
    assign _988 = _984 < _987;
    assign _989 = _988 ? _987 : _984;
    assign _977 = _973[6:6];
    assign _979 = _977 ? _586 : _1305;
    assign _969 = _516[287:176];
    assign _973 = _969[23:16];
    assign _974 = _973[7:7];
    assign _976 = _974 ? _560 : _1305;
    assign _980 = _976 < _979;
    assign _981 = _980 ? _979 : _976;
    assign _990 = _981 < _989;
    assign _991 = _990 ? _989 : _981;
    assign _1010 = _991 < _1009;
    assign _1011 = _1010 ? _1009 : _991;
    always @(posedge _410) begin
        if (_408)
            f_adjage1 <= _1305;
        else
            f_adjage1 <= _1011;
    end
    assign _748 = { _3642,
                    f_tick };
    assign _745 = f_tage0 + _2424;
    assign _5533 = _432 == _1451;
    assign _5535 = _5533 ? _1305 : f_tage0;
    assign _5532 = _432 == _1450;
    assign _5536 = _5532 ? _749 : _5535;
    assign _391 = _5536;
    always @(posedge _410) begin
        if (_408)
            f_tage0 <= _1305;
        else
            f_tage0 <= _391;
    end
    assign _740 = f_tage0 == _2733;
    assign _741 = ~ _740;
    assign _735 = f_changed[0:0];
    assign _742 = _735 & _741;
    assign _743 = _742 & f_tick;
    assign _746 = _743 ? _745 : f_tage0;
    assign _732 = f_changed[0:0];
    assign _733 = ~ _732;
    assign _731 = f_chg_now[0:0];
    assign _734 = _731 & _733;
    assign _749 = _734 ? _748 : _746;
    assign _728 = f_changed_all[0:0];
    assign _729 = f_in_fetch & _728;
    assign _750 = _729 ? _749 : _1305;
    assign _726 = _521[0:0];
    assign _751 = _726 ? _750 : _1305;
    assign _722 = { _3642,
                    f_tick };
    assign _719 = f_tage1 + _2424;
    assign _5538 = _432 == _1451;
    assign _5540 = _5538 ? _1305 : f_tage1;
    assign _5537 = _432 == _1450;
    assign _5541 = _5537 ? _723 : _5540;
    assign _392 = _5541;
    always @(posedge _410) begin
        if (_408)
            f_tage1 <= _1305;
        else
            f_tage1 <= _392;
    end
    assign _714 = f_tage1 == _2733;
    assign _715 = ~ _714;
    assign _709 = f_changed[1:1];
    assign _716 = _709 & _715;
    assign _717 = _716 & f_tick;
    assign _720 = _717 ? _719 : f_tage1;
    assign _706 = f_changed[1:1];
    assign _707 = ~ _706;
    assign _705 = f_chg_now[1:1];
    assign _708 = _705 & _707;
    assign _723 = _708 ? _722 : _720;
    assign _702 = f_changed_all[1:1];
    assign _703 = f_in_fetch & _702;
    assign _724 = _703 ? _723 : _1305;
    assign _700 = _521[1:1];
    assign _725 = _700 ? _724 : _1305;
    assign _752 = _725 < _751;
    assign _753 = _752 ? _751 : _725;
    assign _694 = { _3642,
                    f_tick };
    assign _691 = f_tage2 + _2424;
    assign _5543 = _432 == _1451;
    assign _5545 = _5543 ? _1305 : f_tage2;
    assign _5542 = _432 == _1450;
    assign _5546 = _5542 ? _695 : _5545;
    assign _393 = _5546;
    always @(posedge _410) begin
        if (_408)
            f_tage2 <= _1305;
        else
            f_tage2 <= _393;
    end
    assign _686 = f_tage2 == _2733;
    assign _687 = ~ _686;
    assign _681 = f_changed[2:2];
    assign _688 = _681 & _687;
    assign _689 = _688 & f_tick;
    assign _692 = _689 ? _691 : f_tage2;
    assign _678 = f_changed[2:2];
    assign _679 = ~ _678;
    assign _677 = f_chg_now[2:2];
    assign _680 = _677 & _679;
    assign _695 = _680 ? _694 : _692;
    assign _674 = f_changed_all[2:2];
    assign _675 = f_in_fetch & _674;
    assign _696 = _675 ? _695 : _1305;
    assign _672 = _521[2:2];
    assign _697 = _672 ? _696 : _1305;
    assign _668 = { _3642,
                    f_tick };
    assign _665 = f_tage3 + _2424;
    assign _5548 = _432 == _1451;
    assign _5550 = _5548 ? _1305 : f_tage3;
    assign _5547 = _432 == _1450;
    assign _5551 = _5547 ? _669 : _5550;
    assign _394 = _5551;
    always @(posedge _410) begin
        if (_408)
            f_tage3 <= _1305;
        else
            f_tage3 <= _394;
    end
    assign _660 = f_tage3 == _2733;
    assign _661 = ~ _660;
    assign _655 = f_changed[3:3];
    assign _662 = _655 & _661;
    assign _663 = _662 & f_tick;
    assign _666 = _663 ? _665 : f_tage3;
    assign _652 = f_changed[3:3];
    assign _653 = ~ _652;
    assign _651 = f_chg_now[3:3];
    assign _654 = _651 & _653;
    assign _669 = _654 ? _668 : _666;
    assign _648 = f_changed_all[3:3];
    assign _649 = f_in_fetch & _648;
    assign _670 = _649 ? _669 : _1305;
    assign _646 = _521[3:3];
    assign _671 = _646 ? _670 : _1305;
    assign _698 = _671 < _697;
    assign _699 = _698 ? _697 : _671;
    assign _754 = _699 < _753;
    assign _755 = _754 ? _753 : _699;
    assign _638 = { _3642,
                    f_tick };
    assign _635 = f_tage4 + _2424;
    assign _5553 = _432 == _1451;
    assign _5555 = _5553 ? _1305 : f_tage4;
    assign _5552 = _432 == _1450;
    assign _5556 = _5552 ? _639 : _5555;
    assign _395 = _5556;
    always @(posedge _410) begin
        if (_408)
            f_tage4 <= _1305;
        else
            f_tage4 <= _395;
    end
    assign _630 = f_tage4 == _2733;
    assign _631 = ~ _630;
    assign _625 = f_changed[4:4];
    assign _632 = _625 & _631;
    assign _633 = _632 & f_tick;
    assign _636 = _633 ? _635 : f_tage4;
    assign _622 = f_changed[4:4];
    assign _623 = ~ _622;
    assign _621 = f_chg_now[4:4];
    assign _624 = _621 & _623;
    assign _639 = _624 ? _638 : _636;
    assign _618 = f_changed_all[4:4];
    assign _619 = f_in_fetch & _618;
    assign _640 = _619 ? _639 : _1305;
    assign _616 = _521[4:4];
    assign _641 = _616 ? _640 : _1305;
    assign _612 = { _3642,
                    f_tick };
    assign _609 = f_tage5 + _2424;
    assign _5558 = _432 == _1451;
    assign _5560 = _5558 ? _1305 : f_tage5;
    assign _5557 = _432 == _1450;
    assign _5561 = _5557 ? _613 : _5560;
    assign _396 = _5561;
    always @(posedge _410) begin
        if (_408)
            f_tage5 <= _1305;
        else
            f_tage5 <= _396;
    end
    assign _604 = f_tage5 == _2733;
    assign _605 = ~ _604;
    assign _599 = f_changed[5:5];
    assign _606 = _599 & _605;
    assign _607 = _606 & f_tick;
    assign _610 = _607 ? _609 : f_tage5;
    assign _596 = f_changed[5:5];
    assign _597 = ~ _596;
    assign _595 = f_chg_now[5:5];
    assign _598 = _595 & _597;
    assign _613 = _598 ? _612 : _610;
    assign _592 = f_changed_all[5:5];
    assign _593 = f_in_fetch & _592;
    assign _614 = _593 ? _613 : _1305;
    assign _590 = _521[5:5];
    assign _615 = _590 ? _614 : _1305;
    assign _642 = _615 < _641;
    assign _643 = _642 ? _641 : _615;
    assign _584 = { _3642,
                    f_tick };
    assign _581 = f_tage6 + _2424;
    assign _5563 = _432 == _1451;
    assign _5565 = _5563 ? _1305 : f_tage6;
    assign _5562 = _432 == _1450;
    assign _5566 = _5562 ? _585 : _5565;
    assign _397 = _5566;
    always @(posedge _410) begin
        if (_408)
            f_tage6 <= _1305;
        else
            f_tage6 <= _397;
    end
    assign _576 = f_tage6 == _2733;
    assign _577 = ~ _576;
    assign _571 = f_changed[6:6];
    assign _578 = _571 & _577;
    assign _579 = _578 & f_tick;
    assign _582 = _579 ? _581 : f_tage6;
    assign _568 = f_changed[6:6];
    assign _569 = ~ _568;
    assign _567 = f_chg_now[6:6];
    assign _570 = _567 & _569;
    assign _585 = _570 ? _584 : _582;
    assign _564 = f_changed_all[6:6];
    assign _565 = f_in_fetch & _564;
    assign _586 = _565 ? _585 : _1305;
    assign _562 = _521[6:6];
    assign _587 = _562 ? _586 : _1305;
    assign _558 = { _3642,
                    f_tick };
    assign _555 = f_tage7 + _2424;
    assign _5568 = _432 == _1451;
    assign _5570 = _5568 ? _1305 : f_tage7;
    assign _5567 = _432 == _1450;
    assign _5571 = _5567 ? _559 : _5570;
    assign _398 = _5571;
    always @(posedge _410) begin
        if (_408)
            f_tage7 <= _1305;
        else
            f_tage7 <= _398;
    end
    assign _536 = f_tage7 == _2733;
    assign _537 = ~ _536;
    assign _531 = f_changed[7:7];
    assign _538 = _531 & _537;
    assign _553 = _538 & f_tick;
    assign _556 = _553 ? _555 : f_tage7;
    assign _528 = f_changed[7:7];
    assign _529 = ~ _528;
    assign _527 = f_chg_now[7:7];
    assign _530 = _527 & _529;
    assign _559 = _530 ? _558 : _556;
    assign _524 = f_changed_all[7:7];
    assign _525 = f_in_fetch & _524;
    assign _560 = _525 ? _559 : _1305;
    assign _5574 = f_beat == _2424;
    assign _5575 = _5574 ? _403 : _446;
    assign _5572 = _432 == _1450;
    assign _5576 = _5572 ? _5575 : _446;
    assign _399 = _5576;
    always @(posedge _410) begin
        if (_408)
            _446 <= _436;
        else
            _446 <= _399;
    end
    assign _513 = f_beat == _2424;
    assign _514 = f_in_fetch & _513;
    assign _515 = _514 ? _403 : _446;
    assign _5579 = f_beat == _2411;
    assign _5580 = _5579 ? _403 : _443;
    assign _5577 = _432 == _1450;
    assign _5581 = _5577 ? _5580 : _443;
    assign _400 = _5581;
    always @(posedge _410) begin
        if (_408)
            _443 <= _436;
        else
            _443 <= _400;
    end
    assign _509 = f_beat == _2411;
    assign _510 = f_in_fetch & _509;
    assign _511 = _510 ? _403 : _443;
    assign _5584 = f_beat == _2739;
    assign _5585 = _5584 ? _403 : _440;
    assign _5582 = _432 == _1450;
    assign _5586 = _5582 ? _5585 : _440;
    assign _401 = _5586;
    always @(posedge _410) begin
        if (_408)
            _440 <= _436;
        else
            _440 <= _401;
    end
    assign _505 = f_beat == _2739;
    assign _506 = f_in_fetch & _505;
    assign _507 = _506 ? _403 : _440;
    assign _403 = ram_rec_rdata;
    assign _501 = f_beat == _2412;
    assign _502 = f_in_fetch & _501;
    assign _503 = _502 ? _403 : _437;
    assign _516 = { _503,
                    _507,
                    _511,
                    _515 };
    assign _517 = _516[175:64];
    assign _521 = _517[23:16];
    assign _522 = _521[7:7];
    assign _561 = _522 ? _560 : _1305;
    assign _588 = _561 < _587;
    assign _589 = _588 ? _587 : _561;
    assign _644 = _589 < _643;
    assign _645 = _644 ? _643 : _589;
    assign _756 = _645 < _755;
    assign _757 = _756 ? _755 : _645;
    always @(posedge _410) begin
        if (_408)
            f_adjage0 <= _1305;
        else
            f_adjage0 <= _757;
    end
    always @* begin
        case (f_winner)
        0:
            _5525 <= f_adjage0;
        1:
            _5525 <= f_adjage1;
        2:
            _5525 <= f_adjage2;
        default:
            _5525 <= f_adjage3;
        endcase
    end
    assign _5527 = f_entry_now ? _1305 : _5525;
    assign _5601 = { _1312,
                     _5527 };
    assign _5598 = _486 + _5618;
    assign _5594 = _486 == _1294;
    assign _5595 = ~ _5594;
    assign _550 = 9'b111111111;
    assign _551 = _543 == _550;
    assign _548 = 6'b111111;
    assign _547 = _543[5:0];
    assign _549 = _547 == _548;
    assign _5587 = 9'b000000001;
    assign _5588 = _543 + _5587;
    assign _5590 = _2768 ? _4339 : _5588;
    assign _404 = _5590;
    always @(posedge _410) begin
        if (_408)
            _543 <= _4339;
        else
            _543 <= _404;
    end
    assign _544 = _543[2:0];
    assign _546 = _544 == _2733;
    assign _540 = _539[63:62];
    always @* begin
        case (_540)
        0:
            f_tick <= vdd;
        1:
            f_tick <= _546;
        2:
            f_tick <= _549;
        default:
            f_tick <= _551;
        endcase
    end
    assign _5596 = f_tick & _5595;
    assign _5599 = _5596 ? _5598 : _486;
    assign _5591 = f_a_rst[1:1];
    assign _5592 = f_act_en & _5591;
    assign _5602 = _5592 ? _5601 : _5599;
    assign _5604 = _2768 ? _1409 : _5602;
    assign _405 = _5604;
    always @(posedge _410) begin
        if (_408)
            _486 <= _1409;
        else
            _486 <= _405;
    end
    assign _964 = _920[25:24];
    always @* begin
        case (_964)
        0:
            _965 <= f_clk0;
        1:
            _965 <= _486;
        2:
            _965 <= _489;
        default:
            _965 <= _489;
        endcase
    end
    assign _967 = _965 == _1294;
    assign _1035 = _967 ? _1034 : _1031;
    always @(posedge _410) begin
        if (_408)
            _471 <= _1459;
        else
            _471 <= _455;
    end
    assign f_chg_now = _455 ^ _471;
    assign _5606 = _432 == _1451;
    assign _5608 = _5606 ? _1459 : f_changed;
    assign _5605 = _432 == _1450;
    assign _5609 = _5605 ? f_changed_all : _5608;
    assign _5611 = _2768 ? _1459 : _5609;
    assign _406 = _5611;
    always @(posedge _410) begin
        if (_408)
            f_changed <= _1459;
        else
            f_changed <= _406;
    end
    assign f_changed_all = f_changed | f_chg_now;
    assign _958 = f_changed_all & f_chgmask1;
    assign _960 = _958 == _1459;
    assign _961 = ~ _960;
    assign f_chgmask1 = _920[23:16];
    assign _957 = f_chgmask1 == _1459;
    assign _962 = _957 | _961;
    assign _951 = _920[7:0];
    assign _949 = _920[15:8];
    assign vdd = 1'b1;
    assign _408 = clear;
    assign _410 = clock;
    assign _412 = pins_in;
    always @(posedge _410) begin
        if (_408)
            _452 <= _1459;
        else
            _452 <= _412;
    end
    always @(posedge _410) begin
        if (_408)
            _455 <= _1459;
        else
            _455 <= _452;
    end
    assign _950 = _455 ^ _949;
    assign _952 = _950 & _951;
    assign _954 = _952 == _1459;
    assign _920 = _447[287:176];
    assign f_valid1 = _920[111:111];
    assign _955 = f_valid1 & _954;
    assign _963 = _955 & _962;
    assign _1036 = _963 & _1035;
    assign _1046 = _1036 & _1045;
    assign _1085 = _1046 & _1084;
    assign _1086 = f_in_eval & _1085;
    assign _1090 = _1086 & _1089;
    assign f_fire1 = _1090 & _947;
    assign _1239 = f_fire1 ? _1450 : _1237;
    assign f_winner = f_fire0 ? _3642 : _1239;
    always @* begin
        case (f_winner)
        0:
            _5512 <= _5508;
        1:
            _5512 <= _5509;
        2:
            _5512 <= _5510;
        default:
            _5512 <= _5511;
        endcase
    end
    assign f_a_rst = f_entry_now ? _5513 : _5512;
    assign _5612 = f_a_rst[0:0];
    assign _2552 = f_beat == _2412;
    assign f_in_fetch = _432 == _1450;
    assign f_entry_now = f_in_fetch & _2552;
    assign f_act_en = f_entry_now | _1426;
    assign _5613 = f_act_en & _5612;
    assign _5623 = _5613 ? _5622 : _5620;
    assign _5625 = _2768 ? _1409 : _5623;
    assign _413 = _5625;
    always @(posedge _410) begin
        if (_408)
            f_clk0 <= _1409;
        else
            f_clk0 <= _413;
    end
    assign _2822 = _539[33:32];
    always @* begin
        case (_2822)
        0:
            _2823 <= f_clk0;
        1:
            _2823 <= _486;
        2:
            _2823 <= _489;
        default:
            _2823 <= _489;
        endcase
    end
    assign _2821 = _539[49:34];
    assign _2824 = _2821 < _2823;
    assign _539 = _447[63:0];
    assign _2819 = _539[31:31];
    assign _2817 = ~ _1426;
    assign _2818 = f_in_eval & _2817;
    assign _2820 = _2818 & _2819;
    assign _2825 = _2820 & _2824;
    assign _2830 = _2825 & _2829;
    assign _2838 = _2830 | f_unexp_now;
    assign f_viol_now = _2838 | f_amb_now;
    assign _5631 = f_viol_now ? _5630 : f_beat;
    assign _5634 = _1426 ? _5633 : _5631;
    assign _5627 = _432 == _1451;
    assign _5635 = _5627 ? _5634 : f_beat;
    assign _5626 = _432 == _1450;
    assign _5638 = _5626 ? _5637 : _5635;
    assign _5640 = _2768 ? _1305 : _5638;
    assign _414 = _5640;
    always @(posedge _410) begin
        if (_408)
            f_beat <= _1305;
        else
            f_beat <= _414;
    end
    assign _5643 = f_beat == _2412;
    assign _5644 = _5643 ? _403 : _437;
    assign _5641 = _432 == _1450;
    assign _5645 = _5641 ? _5644 : _437;
    assign _415 = _5645;
    always @(posedge _410) begin
        if (_408)
            _437 <= _436;
        else
            _437 <= _415;
    end
    assign _447 = { _437,
                    _440,
                    _443,
                    _446 };
    assign _448 = _447[175:64];
    assign f_valid0 = _448[111:111];
    assign _462 = f_valid0 & _461;
    assign _479 = _462 & _478;
    assign _782 = _479 & _781;
    assign _858 = _782 & _857;
    assign _905 = _858 & _904;
    assign f_in_eval = _432 == _1451;
    assign _906 = f_in_eval & _905;
    assign _915 = _906 & _914;
    assign f_fire0 = _915 & _947;
    assign _1325 = f_fire0 | f_fire1;
    assign _1326 = _1325 | f_fire2;
    assign _1426 = _1326 | f_fire3;
    assign _5664 = _1426 ? _5663 : _5661;
    assign _5649 = _432 == _2842;
    assign _5651 = _5649 ? _3642 : _432;
    assign _5647 = _432 == _1451;
    assign _5665 = _5647 ? _5664 : _5651;
    assign _5646 = _432 == _1450;
    assign _5668 = _5646 ? _5667 : _5665;
    assign _417 = host_stop;
    assign _5670 = _417 ? _3642 : _5668;
    assign _5672 = _2768 ? _1450 : _5670;
    assign _418 = _5672;
    always @(posedge _410) begin
        if (_408)
            _432 <= _3642;
        else
            _432 <= _418;
    end
    assign _1484 = _432 == _3642;
    assign _420 = host_verify;
    assign _3799 = _420 & _1484;
    assign _3801 = _3799 & _3800;
    assign _5674 = _3801 ? _2690 : f_sweeping;
    assign _5684 = f_sweeping ? _5683 : _5674;
    assign _421 = _5684;
    always @(posedge _410) begin
        if (_408)
            f_sweeping <= _1297;
        else
            f_sweeping <= _421;
    end
    assign _5697 = f_sweeping ? _5696 : _5690;
    assign _422 = _5697;
    always @(posedge _410) begin
        if (_408)
            f_image_valid <= _1297;
        else
            f_image_valid <= _422;
    end
    assign _424 = host_start;
    assign _2767 = _424 & f_image_valid;
    assign _2768 = _2767 & _2718;
    assign _5721 = _2768 ? _1459 : _5719;
    assign _425 = _5721;
    always @(posedge _410) begin
        if (_408)
            f_pout <= _1459;
        else
            f_pout <= _425;
    end
    assign _3724 = f_pout[7:7];
    assign _427 = host_pin_src;
    assign _3720 = _427[23:21];
    always @* begin
        case (_3720)
        0:
            _3731 <= _3724;
        1:
            _3731 <= f_lane0_out;
        2:
            _3731 <= _3725;
        3:
            _3731 <= _3726;
        4:
            _3731 <= _3728;
        5:
            _3731 <= f_lane1_out;
        6:
            _3731 <= _3729;
        default:
            _3731 <= _3730;
        endcase
    end
    assign _3795 = { _3731,
                     _3740,
                     _3749,
                     _3758,
                     _3767,
                     _3776,
                     _3785,
                     _3794 };
    assign _5723 = _3795 & _5722;
    assign pins_out = _5723;
    assign pins_oe = _3798;
    assign st_running = _3655;
    assign st_in_entry = f_in_fetch;
    assign st_cur_loc = _1434;
    assign st_accepting = _3654;
    assign st_taken = _3652;
    assign st_taken_edge = _3649;
    assign st_viol = _3646;
    assign st_viol_kind = _3643;
    assign st_timestamp = ts_reg;
    assign st_tx_full = _2481;
    assign st_tx_empty = f_tx_empty;
    assign st_rx_data = _3638;
    assign st_rx_empty = _3429;
    assign st_vlog_data = _3427;
    assign st_vlog_empty = _2866;
    assign st_cov_rdata = _2874;
    assign st_irq = _2870;
    assign st_halted_viol = _2803;
    assign st_rx_overflow = _2796;
    assign st_vlog_overflow = _2778;
    assign st_cov_overrun = _2771;
    assign st_host_err = _2752;
    assign st_host_err_cause = _2757;
    assign st_lane_active = _2697;
    assign st_image_valid = f_image_valid;
    assign st_verify_busy = f_sweeping;
    assign st_tx_collision = _2689;
    assign st_drops = _2639;
    assign st_lane_status = _2476;
    assign st_pkt_busy = _260;
    assign st_pkt_rdata = _2366;
    assign st_pkt_cnt = _2360;
    assign st_spec_locs = _1507;
    assign ram_rec_addr = _2359;
    assign ram_rec_re = _2342;
    assign ram_rec_we = _2276;
    assign ram_rec_wdata = _2275;
    assign ram_cov_addr = _1503;
    assign ram_cov_re = _1498;
    assign ram_cov_we = _1495;
    assign ram_cov_wdata = _1482;

endmodule
