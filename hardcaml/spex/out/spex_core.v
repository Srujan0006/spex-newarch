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

    wire [11:0] _1374;
    wire _1371;
    wire _1372;
    wire [11:0] _1373;
    wire _1375;
    wire [11:0] _1376;
    wire [11:0] _1377;
    wire [11:0] _1363;
    wire [11:0] _1220;
    wire [11:0] _1217;
    wire [12:0] _1214;
    wire [9:0] _1211;
    wire [12:0] _1212;
    wire [12:0] _1213;
    wire [2:0] _1207;
    reg [2:0] _1187;
    wire [2:0] _1;
    reg [2:0] _1208;
    wire [12:0] _1209;
    wire [12:0] _1194;
    wire [12:0] _1193;
    wire [15:0] _1188;
    wire _1192;
    wire [12:0] _1195;
    wire [12:0] _2;
    reg [12:0] _1204;
    wire _1210;
    wire [12:0] _1215;
    wire [12:0] _1201;
    wire _1216;
    wire [11:0] _1219;
    wire _1199;
    wire [15:0] _1196;
    wire _1197;
    wire _3;
    reg _1200;
    wire [11:0] _1221;
    wire [11:0] _4;
    reg [11:0] _1364;
    wire [11:0] _1224;
    reg [1:0] _1190;
    reg [15:0] _1191;
    wire [15:0] _1222;
    wire _1223;
    wire [11:0] _1226;
    wire [11:0] _5;
    reg [11:0] _1361;
    wire _1365;
    wire _1366;
    wire [11:0] _1367;
    wire [11:0] _1358;
    wire _1368;
    wire [11:0] _1369;
    wire [7:0] _1356;
    wire _1357;
    wire [11:0] _1370;
    wire [7:0] _1354;
    wire [7:0] _1353;
    wire [1:0] _1348;
    wire [1:0] _1347;
    wire _1336;
    wire _1328;
    wire _1337;
    wire _6;
    reg _1346;
    wire [1:0] _1349;
    wire [6:0] _1343;
    wire [8:0] _1350;
    wire [7:0] _1341;
    wire [8:0] _1342;
    wire [8:0] _1351;
    wire _1352;
    wire [7:0] _1355;
    wire [31:0] _1378;
    wire [31:0] _8;
    wire [31:0] _1379;
    wire _1392;
    wire _1390;
    wire _1385;
    wire _1383;
    wire _1382;
    wire _1384;
    wire _1386;
    wire f_host_cov_we;
    wire _1394;
    wire _1393;
    wire _1395;
    wire [7:0] _12;
    reg [7:0] _1399;
    wire [7:0] _14;
    wire [7:0] _1396;
    wire [7:0] _1400;
    wire [127:0] _17;
    wire [7:0] _2169;
    wire [3:0] _2167;
    wire [3:0] _2166;
    wire _2168;
    wire [7:0] _2170;
    wire [7:0] _2164;
    wire [3:0] _2162;
    wire [3:0] _2161;
    wire _2163;
    wire [7:0] _2165;
    wire [7:0] _2159;
    wire [3:0] _2157;
    wire [3:0] _2156;
    wire _2158;
    wire [7:0] _2160;
    wire [7:0] _2154;
    wire [3:0] _2152;
    wire [3:0] _2151;
    wire _2153;
    wire [7:0] _2155;
    wire [7:0] _2149;
    wire [3:0] _2147;
    wire [3:0] _2146;
    wire _2148;
    wire [7:0] _2150;
    wire [7:0] _2144;
    wire [3:0] _2142;
    wire [3:0] _2141;
    wire _2143;
    wire [7:0] _2145;
    wire [7:0] _2139;
    wire [3:0] _2137;
    wire [3:0] _2136;
    wire _2138;
    wire [7:0] _2140;
    wire [7:0] _2134;
    wire [3:0] _2132;
    wire [3:0] _2131;
    wire _2133;
    wire [7:0] _2135;
    wire [7:0] _2129;
    wire [3:0] _2127;
    wire [3:0] _2126;
    wire _2128;
    wire [7:0] _2130;
    wire [7:0] _2124;
    wire [3:0] _2122;
    wire [3:0] _2121;
    wire _2123;
    wire [7:0] _2125;
    wire [7:0] _2119;
    wire [3:0] _2117;
    wire [3:0] _2116;
    wire _2118;
    wire [7:0] _2120;
    wire [7:0] _2114;
    wire [3:0] _2112;
    wire [3:0] _2111;
    wire _2113;
    wire [7:0] _2115;
    wire [7:0] _2109;
    wire [3:0] _2107;
    wire [3:0] _2106;
    wire _2108;
    wire [7:0] _2110;
    wire [7:0] _2104;
    wire [3:0] _2102;
    wire [3:0] _2101;
    wire _2103;
    wire [7:0] _2105;
    wire [7:0] _2099;
    wire [3:0] _2097;
    wire [3:0] _2096;
    wire _2098;
    wire [7:0] _2100;
    wire [7:0] _19;
    wire [7:0] _1418;
    wire [7:0] _20;
    reg [7:0] _1417;
    wire [7:0] _1758;
    wire [7:0] _21;
    reg [7:0] f_pkt_wd1;
    wire [7:0] _2079;
    wire [7:0] _22;
    reg [7:0] f_pkt_wd0;
    reg [7:0] _2094;
    wire [7:0] _2093;
    wire [3:0] _2091;
    wire [3:0] _2090;
    wire _2092;
    wire [7:0] _2095;
    wire [127:0] _2171;
    wire [127:0] _2172;
    wire _2173;
    wire _2227;
    wire _2238;
    wire _2174;
    wire _2239;
    wire [1:0] _2254;
    wire [7:0] _2255;
    wire [7:0] _2252;
    wire [7:0] _27;
    wire [7:0] _2247;
    wire [7:0] _2248;
    wire [7:0] _2253;
    wire [7:0] _2256;
    wire [23:0] _2257;
    wire [7:0] _2284;
    wire [7:0] _31;
    reg [7:0] _2263;
    wire [2:0] _2321;
    wire [2:0] _2322;
    wire [2:0] _2309;
    wire [2:0] _2308;
    wire [2:0] _2310;
    wire [2:0] _2311;
    wire [2:0] _2323;
    wire [2:0] _2325;
    wire [2:0] _2327;
    wire [2:0] _34;
    reg [2:0] _2307;
    wire [7:0] _2372;
    wire [2:0] _2365;
    wire [2:0] _2353;
    wire [2:0] _2354;
    wire [2:0] _2366;
    wire [2:0] _2368;
    wire [2:0] _2370;
    wire [2:0] _35;
    reg [2:0] _2350;
    wire [7:0] _2371;
    wire [15:0] _2373;
    wire [7:0] _2401;
    wire [7:0] _2402;
    wire _2398;
    wire _2399;
    wire _2390;
    wire _2387;
    wire _2388;
    wire _2384;
    wire _2381;
    wire _2382;
    wire _2383;
    wire _2385;
    wire _2389;
    wire _2391;
    wire _2380;
    wire _2392;
    wire _2393;
    wire _2400;
    wire [7:0] _2403;
    wire [7:0] _2405;
    wire [7:0] _37;
    reg [7:0] _2396;
    wire [7:0] _2441;
    wire _2437;
    wire _2438;
    wire _2429;
    wire _2426;
    wire _2427;
    wire _2423;
    wire _2420;
    wire _2421;
    wire _2422;
    wire _2424;
    wire _2428;
    wire _2430;
    wire _2379;
    wire _2418;
    wire _2419;
    wire _2431;
    wire _2432;
    wire _2439;
    wire [7:0] _2442;
    wire [7:0] _2444;
    wire [7:0] _38;
    reg [7:0] _2435;
    wire [7:0] _2484;
    wire _2480;
    wire _2481;
    wire _2474;
    wire _2475;
    wire _2482;
    wire [7:0] _2485;
    wire [7:0] _2487;
    wire [7:0] _39;
    reg [7:0] _2478;
    wire [7:0] _2499;
    wire _2495;
    wire _2496;
    wire _2497;
    wire [7:0] _2500;
    wire [7:0] _2502;
    wire [7:0] _40;
    reg [7:0] _2493;
    wire [7:0] _2515;
    wire _2511;
    wire _2512;
    wire _2513;
    wire [7:0] _2516;
    wire _42;
    wire [7:0] _2518;
    wire [7:0] _43;
    reg [7:0] _2509;
    wire [39:0] _2519;
    wire _2570;
    wire _2532;
    wire _2566;
    wire _2571;
    wire _2573;
    wire _45;
    reg _2569;
    wire [1:0] _2577;
    wire [2:0] _2638;
    wire [2:0] _2640;
    wire [2:0] _50;
    reg [2:0] _2637;
    wire _2633;
    wire [2:0] _2623;
    wire [2:0] _2619;
    wire [2:0] _2620;
    wire [2:0] _2624;
    wire [2:0] _2615;
    wire [2:0] _2614;
    wire [2:0] _2616;
    wire [2:0] _2613;
    wire [2:0] _2617;
    wire [2:0] _2625;
    wire _2608;
    wire _2604;
    wire _2605;
    wire _2606;
    wire _2607;
    wire _2609;
    wire _2610;
    wire _2599;
    wire _2600;
    wire _2601;
    wire _2591;
    wire _2592;
    wire [1:0] _53;
    wire _2589;
    wire _2590;
    wire _2593;
    wire _2602;
    wire _54;
    reg _1340;
    wire _2585;
    wire _2584;
    wire _2586;
    wire _2582;
    wire _56;
    wire _58;
    wire _2581;
    wire _2583;
    wire _2587;
    wire _2579;
    wire _2578;
    wire _2580;
    wire _2588;
    wire _2603;
    wire _2611;
    wire [2:0] _2626;
    wire _2628;
    wire _2629;
    wire _2634;
    wire _2642;
    wire _60;
    wire _2644;
    wire _61;
    reg _2632;
    wire [7:0] _63;
    reg [7:0] _1335;
    wire [7:0] _1332;
    wire _2504;
    wire _2505;
    wire _2645;
    wire _2646;
    wire _64;
    reg _1327;
    wire _66;
    wire _1324;
    wire _2503;
    wire _2506;
    wire _2653;
    wire _2655;
    wire _67;
    reg _2651;
    wire _2490;
    wire _2660;
    wire _2662;
    wire _69;
    reg _2658;
    wire _2663;
    wire f_pkt_drop1;
    wire _71;
    wire _2665;
    wire f_pkt_drop0;
    wire _72;
    wire _2672;
    wire _2670;
    wire _2472;
    wire _2465;
    wire _2473;
    wire _2416;
    wire _2412;
    wire _2417;
    wire _2667;
    wire _73;
    wire _2668;
    wire _2669;
    wire _2671;
    wire _2673;
    wire _2678;
    wire _2680;
    wire _74;
    reg _2676;
    wire _2684;
    wire _2685;
    wire _2690;
    wire _78;
    wire _2692;
    wire _2694;
    wire _79;
    reg _2688;
    wire _2723;
    wire _2725;
    wire _2721;
    wire _2727;
    wire _2728;
    wire _2729;
    wire _2696;
    wire _2730;
    wire _2732;
    wire _80;
    reg _2683;
    wire _2747;
    wire [4:0] _82;
    wire [5:0] _2740;
    wire _2741;
    wire _2742;
    wire _84;
    wire _2743;
    wire [4:0] _2735;
    wire [4:0] _2733;
    wire [4:0] _86;
    wire _2734;
    wire [4:0] _2736;
    wire [5:0] _2737;
    wire _2738;
    wire _2739;
    wire _2744;
    wire _2748;
    wire _2749;
    wire _2750;
    wire [31:0] _89;
    wire [31:0] _2753;
    wire _2751;
    wire _2752;
    wire [31:0] _2754;
    wire _3128;
    wire _3129;
    wire [47:0] _3126;
    reg [47:0] _3130;
    wire _3122;
    wire _3123;
    reg [47:0] _3124;
    wire _3116;
    wire _3117;
    reg [47:0] _3118;
    wire _3110;
    wire _3111;
    reg [47:0] _3112;
    wire _3104;
    wire _3105;
    reg [47:0] _3106;
    wire _3098;
    wire _3099;
    reg [47:0] _3100;
    wire _3092;
    wire _3093;
    reg [47:0] _3094;
    wire [2:0] _2761;
    wire [2:0] _2762;
    wire [2:0] _92;
    reg [2:0] _2759;
    wire _3086;
    wire _3087;
    wire [2:0] _3053;
    wire [28:0] _2770;
    wire [28:0] _2769;
    wire [28:0] _2772;
    wire [28:0] _2773;
    wire [2:0] _2766;
    wire _2768;
    wire [28:0] _2774;
    wire [28:0] _93;
    reg [28:0] ts_hi_m1;
    wire [28:0] _3051;
    wire [2:0] _2792;
    wire _2788;
    wire _2789;
    wire _2786;
    wire _2790;
    wire [2:0] _2793;
    wire _2783;
    wire _2784;
    wire _2781;
    wire _2780;
    wire _2782;
    wire _2785;
    wire [2:0] _2795;
    wire _2776;
    wire [2:0] _2796;
    wire [2:0] _94;
    reg [2:0] _2779;
    wire _3042;
    wire [2:0] _3044;
    wire [2:0] _2813;
    wire _2809;
    wire _2810;
    wire _2807;
    wire _2811;
    wire [2:0] _2814;
    wire _2804;
    wire _2805;
    wire _2802;
    wire _2801;
    wire _2803;
    wire _2806;
    wire [2:0] _2816;
    wire _2797;
    wire [2:0] _2817;
    wire [2:0] _95;
    reg [2:0] _2800;
    wire _3039;
    wire [2:0] _3041;
    wire [2:0] _3045;
    wire [2:0] _2834;
    wire _2830;
    wire _2831;
    wire _2828;
    wire _2832;
    wire [2:0] _2835;
    wire _2825;
    wire _2826;
    wire _2823;
    wire _2822;
    wire _2824;
    wire _2827;
    wire [2:0] _2837;
    wire _2818;
    wire [2:0] _2838;
    wire [2:0] _96;
    reg [2:0] _2821;
    wire _3035;
    wire [2:0] _3037;
    wire [2:0] _2855;
    wire _2851;
    wire _2852;
    wire _2849;
    wire _2853;
    wire [2:0] _2856;
    wire _2846;
    wire _2847;
    wire _2844;
    wire _2843;
    wire _2845;
    wire _2848;
    wire [2:0] _2858;
    wire _2839;
    wire [2:0] _2859;
    wire [2:0] _97;
    reg [2:0] _2842;
    wire _3032;
    wire [2:0] _3034;
    wire [2:0] _3038;
    wire [2:0] _3046;
    wire [2:0] _2876;
    wire _2872;
    wire _2873;
    wire _2870;
    wire _2874;
    wire [2:0] _2877;
    wire _2867;
    wire _2868;
    wire _2865;
    wire _2864;
    wire _2866;
    wire _2869;
    wire [2:0] _2879;
    wire _2860;
    wire [2:0] _2880;
    wire [2:0] _98;
    reg [2:0] _2863;
    wire _3027;
    wire [2:0] _3029;
    wire [2:0] _2897;
    wire _2893;
    wire _2894;
    wire _2891;
    wire _2895;
    wire [2:0] _2898;
    wire _2888;
    wire _2889;
    wire _2886;
    wire _2885;
    wire _2887;
    wire _2890;
    wire [2:0] _2900;
    wire _2881;
    wire [2:0] _2901;
    wire [2:0] _99;
    reg [2:0] _2884;
    wire _3024;
    wire [2:0] _3026;
    wire [2:0] _3030;
    wire [2:0] _2918;
    wire _2914;
    wire _2915;
    wire _2912;
    wire _2916;
    wire [2:0] _2919;
    wire _2909;
    wire _2910;
    wire _2907;
    wire _2906;
    wire _2908;
    wire _2911;
    wire [2:0] _2921;
    wire _2902;
    wire [2:0] _2922;
    wire [2:0] _100;
    reg [2:0] _2905;
    wire _3020;
    wire [2:0] _3022;
    wire [2:0] _2939;
    wire _2935;
    wire _2936;
    wire _2933;
    wire _2937;
    wire [2:0] _2940;
    wire _2930;
    wire _2931;
    wire _2928;
    wire _2927;
    wire _2929;
    wire _2932;
    wire [2:0] _2942;
    wire _2923;
    wire [2:0] _2943;
    wire [2:0] _101;
    reg [2:0] _2926;
    wire _3017;
    wire [2:0] _3019;
    wire [2:0] _3023;
    wire [2:0] _3031;
    wire [2:0] _3047;
    wire _3012;
    wire _3011;
    wire _3013;
    wire _3009;
    wire _3008;
    wire _3010;
    wire _3014;
    wire _3005;
    wire _3004;
    wire _3006;
    wire _3002;
    wire _3001;
    wire _3003;
    wire _3007;
    wire _3015;
    wire [2:0] _3048;
    wire _2990;
    wire _2989;
    wire _2991;
    wire [2:0] _2993;
    wire _2985;
    wire _2984;
    wire _2986;
    wire [2:0] _2988;
    wire _2994;
    wire [2:0] _2995;
    wire _2978;
    wire _2977;
    wire _2979;
    wire [2:0] _2981;
    wire _2973;
    wire _2972;
    wire _2974;
    wire [2:0] _2976;
    wire _2982;
    wire [2:0] _2983;
    wire _2996;
    wire [2:0] _2997;
    wire _2964;
    wire _2963;
    wire _2965;
    wire [2:0] _2967;
    wire _2959;
    wire _2958;
    wire _2960;
    wire [2:0] _2962;
    wire _2968;
    wire [2:0] _2969;
    wire _2952;
    wire _2951;
    wire _2953;
    wire [2:0] _2955;
    wire _2947;
    wire _2946;
    wire _2948;
    wire [2:0] _2950;
    wire _2956;
    wire [2:0] _2957;
    wire _2970;
    wire [2:0] _2971;
    wire _2998;
    wire [2:0] _2999;
    wire [2:0] _3000;
    wire [2:0] _3049;
    wire [2:0] _2944;
    wire _3050;
    wire [28:0] _3052;
    wire [31:0] _3054;
    wire [47:0] _3058;
    reg [47:0] _3061;
    wire [47:0] _102;
    reg [47:0] _3088;
    wire [2:0] _3081;
    wire [3:0] _3071;
    wire [3:0] _3069;
    wire [3:0] _3072;
    wire _2489;
    wire _2755;
    reg _3064;
    wire _103;
    wire _2756;
    wire _3067;
    wire [3:0] _3073;
    reg [3:0] _3076;
    wire [3:0] _104;
    wire _2746;
    wire _3065;
    wire _106;
    wire _3066;
    wire [2:0] _3082;
    wire [2:0] _107;
    reg [2:0] _3079;
    reg [47:0] _3131;
    wire [4:0] _3338;
    wire _3339;
    wire _3340;
    reg [7:0] _3341;
    wire [4:0] _3332;
    wire _3333;
    wire _3334;
    reg [7:0] _3335;
    wire [4:0] _3326;
    wire _3327;
    wire _3328;
    reg [7:0] _3329;
    wire [4:0] _3320;
    wire _3321;
    wire _3322;
    reg [7:0] _3323;
    wire [4:0] _3314;
    wire _3315;
    wire _3316;
    reg [7:0] _3317;
    wire [4:0] _3308;
    wire _3309;
    wire _3310;
    reg [7:0] _3311;
    wire [4:0] _3302;
    wire _3303;
    wire _3304;
    reg [7:0] _3305;
    wire [4:0] _3296;
    wire _3297;
    wire _3298;
    reg [7:0] _3299;
    wire [4:0] _3290;
    wire _3291;
    wire _3292;
    reg [7:0] _3293;
    wire [4:0] _3284;
    wire _3285;
    wire _3286;
    reg [7:0] _3287;
    wire [4:0] _3278;
    wire _3279;
    wire _3280;
    reg [7:0] _3281;
    wire [4:0] _3272;
    wire _3273;
    wire _3274;
    reg [7:0] _3275;
    wire [4:0] _3266;
    wire _3267;
    wire _3268;
    reg [7:0] _3269;
    wire [4:0] _3260;
    wire _3261;
    wire _3262;
    reg [7:0] _3263;
    wire [4:0] _3254;
    wire _3255;
    wire _3256;
    reg [7:0] _3257;
    wire [4:0] _3248;
    wire _3249;
    wire _3250;
    reg [7:0] _3251;
    wire [4:0] _3242;
    wire _3243;
    wire _3244;
    reg [7:0] _3245;
    wire [4:0] _3236;
    wire _3237;
    wire _3238;
    reg [7:0] _3239;
    wire [4:0] _3230;
    wire _3231;
    wire _3232;
    reg [7:0] _3233;
    wire [4:0] _3224;
    wire _3225;
    wire _3226;
    reg [7:0] _3227;
    wire [4:0] _3218;
    wire _3219;
    wire _3220;
    reg [7:0] _3221;
    wire [4:0] _3212;
    wire _3213;
    wire _3214;
    reg [7:0] _3215;
    wire [4:0] _3206;
    wire _3207;
    wire _3208;
    reg [7:0] _3209;
    wire [4:0] _3200;
    wire _3201;
    wire _3202;
    reg [7:0] _3203;
    wire [4:0] _3194;
    wire _3195;
    wire _3196;
    reg [7:0] _3197;
    wire [4:0] _3188;
    wire _3189;
    wire _3190;
    reg [7:0] _3191;
    wire [4:0] _3182;
    wire _3183;
    wire _3184;
    reg [7:0] _3185;
    wire [4:0] _3176;
    wire _3177;
    wire _3178;
    reg [7:0] _3179;
    wire [4:0] _3170;
    wire _3171;
    wire _3172;
    reg [7:0] _3173;
    wire [4:0] _3164;
    wire _3165;
    wire _3166;
    reg [7:0] _3167;
    wire _3159;
    wire _3160;
    reg [7:0] _3161;
    wire [4:0] _3140;
    wire [4:0] _3141;
    wire [4:0] _110;
    reg [4:0] _3138;
    wire _3153;
    wire _3154;
    reg [7:0] _3155;
    wire [4:0] _3148;
    wire [4:0] _3149;
    wire [4:0] _111;
    reg [4:0] _3146;
    reg [7:0] _3342;
    wire [31:0] _3343;
    wire [31:0] _3344;
    wire [31:0] _115;
    reg [31:0] ts_reg;
    wire [1:0] _3346;
    wire [1:0] _3055;
    wire [1:0] _3057;
    reg [1:0] _3347;
    reg _3350;
    reg [1:0] _3353;
    reg _3356;
    wire _3357;
    wire _3358;
    wire _3359;
    wire [7:0] _3500;
    wire [7:0] _3501;
    wire [7:0] _3381;
    wire [7:0] _3379;
    wire [7:0] _3378;
    wire [7:0] _3377;
    wire [7:0] _3376;
    reg [7:0] _3380;
    wire [7:0] _3382;
    wire [7:0] _3383;
    wire [7:0] _3374;
    wire [7:0] _3375;
    wire [7:0] _3384;
    wire [7:0] _3418;
    wire [7:0] _3419;
    wire [7:0] _3421;
    wire [7:0] _3423;
    wire [7:0] _125;
    reg [7:0] f_poe;
    wire [7:0] _3502;
    wire [7:0] _128;
    wire [7:0] _5446;
    wire _3497;
    wire _3496;
    wire _3494;
    wire _3495;
    wire _3493;
    wire _3492;
    wire _3491;
    wire [2:0] _3490;
    reg _3498;
    wire _3488;
    wire _3487;
    wire _3485;
    wire _3486;
    wire _3484;
    wire _3483;
    wire _3482;
    wire [2:0] _3481;
    reg _3489;
    wire _3479;
    wire _3478;
    wire _3476;
    wire _3477;
    wire _3475;
    wire _3474;
    wire _3473;
    wire [2:0] _3472;
    reg _3480;
    wire _3470;
    wire _3469;
    wire _3467;
    wire _3468;
    wire _3466;
    wire _3465;
    wire _3464;
    wire [2:0] _3463;
    reg _3471;
    wire _3461;
    wire _3460;
    wire _3458;
    wire _3459;
    wire _3457;
    wire _3456;
    wire _3455;
    wire [2:0] _3454;
    reg _3462;
    wire _3452;
    wire _3451;
    wire _3449;
    wire _3450;
    wire _3448;
    wire _3447;
    wire _3446;
    wire [2:0] _3445;
    reg _3453;
    wire _3443;
    wire _3442;
    wire _3440;
    wire _3441;
    wire _3439;
    wire _3438;
    wire _3437;
    wire [2:0] _3436;
    reg _3444;
    wire _3434;
    wire _3433;
    wire _3431;
    wire _3432;
    wire _3430;
    wire _3429;
    wire [2:0] _5438;
    wire _5435;
    wire [1:0] _5436;
    wire [3:0] _5437;
    wire [6:0] _5439;
    wire [7:0] _5440;
    wire [7:0] _5441;
    wire _3415;
    wire _3414;
    wire _3413;
    wire _3411;
    wire _3412;
    wire _3409;
    wire _3410;
    wire _3406;
    wire _3407;
    wire _3408;
    wire _3403;
    wire _3404;
    wire _3405;
    wire _3400;
    wire _3399;
    wire _3401;
    wire _3398;
    wire _3402;
    wire [7:0] _3416;
    wire _3385;
    wire _3391;
    wire [7:0] _3417;
    wire [7:0] _5433;
    wire [7:0] _5429;
    wire [7:0] _5427;
    wire [7:0] _5426;
    wire [7:0] _5425;
    wire [7:0] _5424;
    reg [7:0] _5428;
    wire [7:0] _5430;
    wire [7:0] _5431;
    wire [7:0] _3372;
    wire [7:0] _3370;
    wire [7:0] _3369;
    wire [7:0] _3368;
    wire [7:0] _3367;
    reg [7:0] _3371;
    wire [7:0] _3373;
    wire [7:0] _5422;
    wire [7:0] _5423;
    wire [7:0] _5432;
    wire [7:0] _5434;
    wire [7:0] _5442;
    wire _3361;
    wire _3362;
    wire _3363;
    wire [7:0] _5443;
    wire [6:0] _2596;
    wire _2597;
    wire [6:0] _2594;
    wire _2595;
    wire _2598;
    wire [31:0] _130;
    wire [31:0] _5415;
    wire [31:0] _3614;
    wire [30:0] _3612;
    wire [31:0] _3613;
    wire [31:0] _3615;
    wire [30:0] _3609;
    wire [31:0] _3610;
    wire [30:0] _3602;
    wire [31:0] _3603;
    wire [31:0] _3605;
    wire [30:0] _3599;
    wire [31:0] _3600;
    wire [30:0] _3592;
    wire [31:0] _3593;
    wire [31:0] _3595;
    wire [30:0] _3589;
    wire [31:0] _3590;
    wire [30:0] _3582;
    wire [31:0] _3583;
    wire [31:0] _3585;
    wire [30:0] _3579;
    wire [31:0] _3580;
    wire [30:0] _3572;
    wire [31:0] _3573;
    wire [31:0] _3575;
    wire [30:0] _3569;
    wire [31:0] _3570;
    wire [30:0] _3562;
    wire [31:0] _3563;
    wire [31:0] _3565;
    wire [30:0] _3559;
    wire [31:0] _3560;
    wire [30:0] _3552;
    wire [31:0] _3553;
    wire [31:0] _3555;
    wire [30:0] _3549;
    wire [31:0] _3550;
    wire [30:0] _3542;
    wire [31:0] _3543;
    wire [31:0] _3545;
    wire [30:0] _3539;
    wire [31:0] _3540;
    wire [7:0] _3533;
    wire [7:0] _3532;
    wire [7:0] _3531;
    wire [7:0] _3530;
    wire [7:0] _3529;
    wire [7:0] _3528;
    wire [7:0] _3527;
    wire [7:0] _3526;
    wire [7:0] _3525;
    wire [7:0] _3524;
    wire [7:0] _3523;
    wire [7:0] _3522;
    wire [7:0] _3521;
    wire [7:0] _3520;
    wire [7:0] _3519;
    wire [7:0] _3518;
    wire [12:0] _3515;
    wire [12:0] _3516;
    wire [3:0] _3517;
    reg [7:0] _3534;
    wire [23:0] _3514;
    wire [31:0] _3535;
    wire _3512;
    wire _3513;
    wire [31:0] _3617;
    wire [31:0] _3510;
    wire [31:0] _3618;
    wire [31:0] _131;
    reg [31:0] _3508;
    wire [31:0] _3536;
    wire _3537;
    wire [31:0] _3546;
    wire _3547;
    wire [31:0] _3556;
    wire _3557;
    wire [31:0] _3566;
    wire _3567;
    wire [31:0] _3576;
    wire _3577;
    wire [31:0] _3586;
    wire _3587;
    wire [31:0] _3596;
    wire _3597;
    wire [31:0] _3606;
    wire _3607;
    wire [31:0] _3616;
    wire [31:0] _5416;
    wire f_sw_match;
    wire _5418;
    wire _5420;
    wire _5409;
    wire _5410;
    wire _5412;
    wire _5414;
    wire [12:0] _3622;
    wire [12:0] _3620;
    wire [12:0] _3623;
    wire [12:0] _132;
    reg [12:0] f_sw_cnt;
    wire f_sw_last;
    wire _5405;
    wire _134;
    wire _5399;
    wire _5400;
    wire _5401;
    wire _5402;
    wire _5407;
    wire _3504;
    wire [1:0] _5391;
    wire [1:0] _5387;
    wire [1:0] _2722;
    wire _5378;
    wire [1:0] _5380;
    wire _5377;
    wire [1:0] _5382;
    wire _5376;
    wire [1:0] _5384;
    wire [1:0] _5385;
    wire [7:0] _1318;
    wire _1320;
    wire _1311;
    wire [15:0] _1306;
    wire _1307;
    wire _1308;
    wire _1305;
    wire _1309;
    wire _1312;
    wire [3:0] _1302;
    wire _1304;
    wire _1313;
    wire _1300;
    wire _1296;
    wire _1297;
    wire _1294;
    wire _1298;
    wire _1301;
    wire _1292;
    reg [2:0] _1186;
    wire [15:0] _1287;
    wire _1288;
    wire _1285;
    wire _1289;
    wire _1283;
    wire _1290;
    wire _1293;
    wire [1:0] _1282;
    reg _1314;
    wire _1281;
    wire _1315;
    wire _1278;
    wire [3:0] _1276;
    reg _1277;
    wire _1279;
    wire [15:0] _1271;
    wire _1273;
    wire [16:0] _1266;
    wire [15:0] _1262;
    wire [16:0] _1263;
    wire [16:0] _1264;
    reg [16:0] _1267;
    wire _1268;
    wire _1269;
    wire [15:0] _1258;
    wire _1260;
    wire _1175;
    wire [2:0] _1177;
    wire _1172;
    wire [2:0] _1174;
    wire _1178;
    wire [2:0] _1179;
    wire _1167;
    wire [2:0] _1169;
    wire _1164;
    wire [2:0] _1166;
    wire _1170;
    wire [2:0] _1171;
    wire _1180;
    wire [2:0] _1181;
    wire _1157;
    wire [2:0] _1159;
    wire _1154;
    wire [2:0] _1156;
    wire _1160;
    wire [2:0] _1161;
    wire _1149;
    wire [2:0] _1151;
    wire [7:0] _1145;
    wire _1146;
    wire [2:0] _1148;
    wire _1152;
    wire [2:0] _1153;
    wire _1162;
    wire [2:0] _1163;
    wire _1182;
    wire [2:0] _1183;
    wire [13:0] _1250;
    wire [16:0] _1251;
    wire [111:0] _1144;
    wire [15:0] _1248;
    wire [16:0] _1249;
    wire [16:0] _1252;
    reg [16:0] _1255;
    wire [16:0] _1247;
    wire _1256;
    wire _1257;
    wire _1261;
    wire _1270;
    wire [1:0] _1189;
    reg [15:0] _1244;
    wire _1246;
    wire _1274;
    wire [7:0] _1238;
    wire _1240;
    wire _1241;
    wire _1237;
    wire _1242;
    wire [7:0] _1231;
    wire [7:0] _1229;
    wire [7:0] _1230;
    wire [7:0] _1232;
    wire _1234;
    wire _1235;
    wire _1243;
    wire _1275;
    wire _1280;
    wire _1316;
    wire _1317;
    wire _1321;
    wire f_fire3;
    wire [7:0] _823;
    wire _825;
    wire _811;
    wire _807;
    wire _808;
    wire _805;
    wire _809;
    wire _812;
    wire [3:0] _802;
    wire _804;
    wire _813;
    wire _800;
    wire _796;
    wire _797;
    wire _794;
    wire _798;
    wire _801;
    wire _792;
    reg [2:0] _786;
    wire [15:0] _787;
    wire _788;
    wire _782;
    wire _789;
    wire _780;
    wire _790;
    wire _793;
    wire [1:0] _779;
    reg _814;
    wire _778;
    wire _815;
    wire _770;
    wire [3:0] _716;
    reg _769;
    wire _771;
    wire [15:0] _711;
    wire _713;
    wire [15:0] _702;
    wire [16:0] _703;
    wire [16:0] _704;
    reg [16:0] _707;
    wire _708;
    wire _709;
    wire [15:0] _698;
    wire _700;
    wire _664;
    wire [2:0] _684;
    wire _643;
    wire [2:0] _663;
    wire _685;
    wire [2:0] _686;
    wire _620;
    wire [2:0] _640;
    wire _599;
    wire [2:0] _619;
    wire _641;
    wire [2:0] _642;
    wire _687;
    wire [2:0] _688;
    wire _574;
    wire [2:0] _594;
    wire _553;
    wire [2:0] _573;
    wire _595;
    wire [2:0] _596;
    wire _530;
    wire [2:0] _550;
    wire [7:0] _508;
    wire _509;
    wire [2:0] _529;
    wire _551;
    wire [2:0] _552;
    wire _597;
    wire [2:0] _598;
    wire _689;
    wire [2:0] _690;
    wire [16:0] _691;
    wire [111:0] _504;
    wire [15:0] _505;
    wire [16:0] _506;
    wire [16:0] _692;
    reg [16:0] _695;
    wire [16:0] _481;
    wire _696;
    wire _697;
    wire _701;
    wire _710;
    wire [1:0] _467;
    reg [15:0] _477;
    wire _479;
    wire _714;
    wire [7:0] _461;
    wire _463;
    wire _464;
    wire _452;
    wire _465;
    wire [7:0] _445;
    wire [7:0] _443;
    wire [7:0] _444;
    wire [7:0] _446;
    wire _448;
    wire [127:0] _423;
    wire [2:0] _5361;
    wire [5:0] _1330;
    wire [5:0] _136;
    wire [5:0] _3640;
    wire [5:0] _138;
    wire [5:0] _3627;
    wire [5:0] _139;
    reg [5:0] _3626;
    wire _3630;
    wire [5:0] _3631;
    wire [5:0] _3632;
    wire [5:0] _3641;
    wire _3628;
    wire [5:0] _3642;
    wire [5:0] _3643;
    wire [5:0] _140;
    reg [5:0] _1331;
    wire [5:0] _3636;
    wire [5:0] _3635;
    wire [5:0] _3634;
    wire [5:0] _3633;
    reg [5:0] _3637;
    wire _3638;
    wire _3639;
    wire [2:0] _5357;
    wire _5352;
    wire [2:0] _5354;
    wire [7:0] _2713;
    wire _2715;
    wire _2716;
    wire _2711;
    wire _2712;
    wire f_unexp_now;
    wire _3647;
    wire _3648;
    wire _3650;
    wire _3651;
    wire _3646;
    wire _3644;
    wire _3652;
    wire _141;
    reg _2708;
    wire _2709;
    wire [15:0] _5343;
    wire [15:0] _5344;
    wire _5340;
    wire _5341;
    wire _5342;
    wire [15:0] _5345;
    wire [2:0] _5285;
    wire [2:0] _5283;
    wire [2:0] _5282;
    wire [2:0] _5281;
    wire [2:0] _5280;
    wire [7:0] _1132;
    wire _1134;
    wire _1125;
    wire _1121;
    wire _1122;
    wire _1119;
    wire _1123;
    wire _1126;
    wire [3:0] _1116;
    wire _1118;
    wire _1127;
    wire _1114;
    wire _1110;
    wire _1111;
    wire _1108;
    wire _1112;
    wire _1115;
    wire _1106;
    reg [2:0] _1100;
    wire [15:0] _1101;
    wire _1102;
    wire _1096;
    wire _1103;
    wire _1094;
    wire _1104;
    wire _1107;
    wire [1:0] _1093;
    reg _1128;
    wire _1092;
    wire _1129;
    wire _1089;
    wire [3:0] _1087;
    reg _1088;
    wire _1090;
    wire [15:0] _1082;
    wire _1084;
    wire [15:0] _1073;
    wire [16:0] _1074;
    wire [16:0] _1075;
    reg [16:0] _1078;
    wire _1079;
    wire _1080;
    wire [15:0] _1069;
    wire _1071;
    wire _1053;
    wire [2:0] _1055;
    wire _1050;
    wire [2:0] _1052;
    wire _1056;
    wire [2:0] _1057;
    wire _1045;
    wire [2:0] _1047;
    wire _1042;
    wire [2:0] _1044;
    wire _1048;
    wire [2:0] _1049;
    wire _1058;
    wire [2:0] _1059;
    wire _1035;
    wire [2:0] _1037;
    wire _1032;
    wire [2:0] _1034;
    wire _1038;
    wire [2:0] _1039;
    wire _1027;
    wire [2:0] _1029;
    wire [7:0] _1023;
    wire _1024;
    wire [2:0] _1026;
    wire _1030;
    wire [2:0] _1031;
    wire _1040;
    wire [2:0] _1041;
    wire _1060;
    wire [2:0] _1061;
    wire [16:0] _1062;
    wire [111:0] _1019;
    wire [15:0] _1020;
    wire [16:0] _1021;
    wire [16:0] _1063;
    reg [16:0] _1066;
    wire [16:0] _1018;
    wire _1067;
    wire _1068;
    wire _1072;
    wire _1081;
    wire [1:0] _1014;
    reg [15:0] _1015;
    wire _1017;
    wire _1085;
    wire [7:0] _1008;
    wire _1010;
    wire _1011;
    wire _1007;
    wire _1012;
    wire [7:0] _1001;
    wire [7:0] _999;
    wire [7:0] _1000;
    wire [7:0] _1002;
    wire _1004;
    wire _1005;
    wire _1013;
    wire _1086;
    wire _1091;
    wire _1130;
    wire _1131;
    wire _1135;
    wire f_fire2;
    wire [1:0] _1139;
    wire [1:0] f_policy;
    wire _858;
    wire [7:0] f_chgmask3;
    wire f_valid3;
    wire [7:0] _848;
    wire [7:0] f_chgmask2;
    wire f_valid2;
    wire [7:0] _842;
    wire [7:0] _836;
    wire [7:0] f_chgmask0;
    wire [7:0] _830;
    wire [7:0] f_watch;
    wire [7:0] _831;
    wire [7:0] _837;
    wire [7:0] _843;
    wire [7:0] f_relevant;
    wire [7:0] _850;
    wire _852;
    wire _853;
    wire f_amb_now;
    wire _855;
    wire _859;
    wire [7:0] _821;
    wire [7:0] _3657;
    wire [7:0] _3658;
    wire _3654;
    wire [7:0] _3656;
    wire _3653;
    wire [7:0] _3659;
    wire [7:0] _3661;
    wire [7:0] _142;
    reg [7:0] _820;
    wire [7:0] f_multi_eff;
    wire [7:0] _994;
    wire _996;
    wire _987;
    wire _983;
    wire _984;
    wire _981;
    wire _985;
    wire _988;
    wire [3:0] _978;
    wire _980;
    wire _989;
    wire _976;
    wire _972;
    wire _973;
    wire _970;
    wire _974;
    wire _977;
    wire _968;
    reg [2:0] _962;
    wire [15:0] _963;
    wire _964;
    wire _958;
    wire _965;
    wire _956;
    wire _966;
    wire _969;
    wire [1:0] _955;
    reg _990;
    wire [1:0] _144;
    wire [1:0] _3662;
    wire [1:0] _145;
    reg [1:0] _775;
    wire _777;
    wire _954;
    wire _991;
    wire _951;
    wire _3666;
    wire _3664;
    wire _3667;
    wire _3669;
    wire _3671;
    wire _146;
    reg _768;
    wire [15:0] _3678;
    wire [15:0] _3679;
    wire _3681;
    wire _3672;
    wire _3682;
    wire _3684;
    wire _3685;
    wire _3686;
    wire _3687;
    wire _3689;
    wire _3691;
    wire _147;
    reg _765;
    wire [15:0] _149;
    wire [15:0] _151;
    wire [15:0] _3729;
    wire [15:0] _3730;
    wire [15:0] _3731;
    wire _3733;
    wire _3704;
    wire _3705;
    wire _3707;
    wire _3708;
    wire _3709;
    wire _3710;
    wire _3712;
    wire _152;
    reg g_crc_bad;
    wire _3706;
    wire _3723;
    wire [5:0] _3721;
    wire _3722;
    wire _3724;
    wire _3725;
    wire _3726;
    wire _3727;
    wire _3728;
    wire _3716;
    wire _3714;
    wire _3713;
    wire _3715;
    wire _3717;
    wire _153;
    reg g_resid_chk;
    wire _3734;
    wire _3736;
    wire _3738;
    wire _154;
    reg _762;
    wire _3742;
    wire _3740;
    wire _3743;
    wire _3745;
    wire _3747;
    wire _155;
    reg _754;
    wire [15:0] _3754;
    wire [15:0] _3755;
    wire _3757;
    wire _3748;
    wire _3758;
    wire _3760;
    wire _3761;
    wire _3762;
    wire _3763;
    wire _3765;
    wire _3767;
    wire _156;
    reg _751;
    wire [15:0] _158;
    wire [15:0] _160;
    wire [15:0] _3805;
    wire [15:0] _3806;
    wire [15:0] _3807;
    wire _3809;
    wire _3780;
    wire _3781;
    wire _3783;
    wire _3784;
    wire _3785;
    wire _3786;
    wire _3788;
    wire _161;
    reg g_crc_bad_0;
    wire _3782;
    wire _3799;
    wire _3798;
    wire _3800;
    wire _3801;
    wire _3802;
    wire _3803;
    wire _3804;
    wire _3792;
    wire _3790;
    wire _3789;
    wire _3791;
    wire _3793;
    wire _162;
    reg g_resid_chk_0;
    wire _3810;
    wire _3812;
    wire _3814;
    wire _163;
    reg _748;
    wire [7:0] _165;
    wire [6:0] _739;
    wire [6:0] _738;
    wire _740;
    wire [15:0] _735;
    wire _3819;
    wire _3818;
    wire _3820;
    wire _3817;
    wire _3821;
    wire _3816;
    wire _3822;
    wire [14:0] _3815;
    wire [15:0] _3823;
    wire [15:0] _166;
    reg [15:0] _736;
    wire _737;
    wire [5:0] _732;
    wire [5:0] _3836;
    wire [5:0] _3834;
    wire [5:0] _3837;
    wire _3133;
    wire _3142;
    wire _168;
    wire _3143;
    wire _3134;
    wire _3830;
    wire _3826;
    wire _3824;
    wire _3825;
    wire _3827;
    wire _3831;
    wire f_rx_push;
    wire _3135;
    wire _3832;
    wire [5:0] _3838;
    reg [5:0] _3841;
    wire [5:0] _170;
    wire _733;
    wire _729;
    wire [6:0] _5096;
    wire [7:0] _5097;
    wire _5094;
    wire _5093;
    wire _5092;
    wire _5091;
    wire _5090;
    wire _5089;
    wire _5088;
    wire _5087;
    wire [7:0] _5095;
    wire [5:0] _5079;
    wire [5:0] _5077;
    wire [5:0] _5080;
    wire _2378;
    wire _3856;
    wire _3853;
    wire _172;
    wire _3854;
    wire _2374;
    wire _2375;
    wire _2018;
    wire [2:0] _2012;
    wire _2007;
    wire g_tx_bit;
    wire _2008;
    wire _2009;
    wire _2010;
    wire [2:0] _2013;
    wire _2015;
    wire _2016;
    wire _1981;
    wire _2017;
    wire _2019;
    reg _2022;
    wire _1977;
    wire [5:0] _1968;
    wire _1969;
    wire _1970;
    wire [9:0] _1964;
    wire _1966;
    wire _1967;
    wire _1971;
    wire _5066;
    wire _5067;
    wire _5068;
    wire [1:0] _5071;
    wire _5059;
    wire _5060;
    wire _5061;
    wire _5062;
    wire [1:0] _5064;
    wire [2:0] _5045;
    wire [2:0] _5042;
    wire _5038;
    wire _5036;
    wire _5037;
    wire _5039;
    wire [2:0] _5043;
    wire _5034;
    wire [2:0] _5046;
    wire _5047;
    wire [2:0] _5028;
    wire _5024;
    wire _5022;
    wire _5023;
    wire _5025;
    wire [2:0] _5029;
    wire _5020;
    wire [2:0] _5031;
    wire _5032;
    wire _5048;
    wire _5049;
    wire _5050;
    wire _5016;
    wire _5014;
    wire _5017;
    wire [15:0] _5009;
    wire _5010;
    wire _5007;
    wire _5011;
    wire _5005;
    wire _5006;
    wire _5012;
    wire _5018;
    wire _5051;
    wire [1:0] _5053;
    wire [1:0] _5055;
    wire [1:0] _5001;
    wire _4995;
    wire [1:0] _4997;
    wire [1:0] _4999;
    wire [1:0] _5002;
    wire _4077;
    wire _4078;
    wire _173;
    reg _3844;
    wire _4090;
    wire _4088;
    wire _4089;
    reg _4091;
    wire _4092;
    wire _4093;
    wire _4085;
    wire _4082;
    wire _4079;
    wire _4080;
    wire _4083;
    wire _4084;
    wire _4086;
    wire _4094;
    wire _4096;
    wire _4098;
    wire _4100;
    wire _4102;
    wire _174;
    reg f_lane0_out;
    wire _2302;
    wire _2303;
    wire _1916;
    wire _1913;
    wire [13:0] _1904;
    wire [15:0] _1905;
    wire [14:0] _1901;
    wire [15:0] _1902;
    wire [15:0] _1906;
    wire [14:0] _1898;
    wire [15:0] _1899;
    wire _1896;
    wire [15:0] _1907;
    reg [15:0] _1910;
    wire _1911;
    wire _1895;
    wire _1912;
    wire _1887;
    wire [17:0] _1864;
    wire [18:0] _1860;
    wire [18:0] _1858;
    reg [18:0] _1861;
    wire _1862;
    wire _1863;
    wire [18:0] _1865;
    wire [17:0] _1856;
    wire _1854;
    wire _1855;
    wire [18:0] _1857;
    wire _1866;
    wire [17:0] _1851;
    wire _1846;
    wire _1845;
    wire _1847;
    wire [16:0] _1841;
    wire _1834;
    wire [1:0] _1835;
    wire [3:0] _1836;
    wire [7:0] _1837;
    wire [15:0] _1838;
    wire [16:0] _1839;
    wire [16:0] _1832;
    wire [16:0] _1840;
    wire _1825;
    wire _4987;
    wire _4984;
    wire _4985;
    wire _4986;
    wire _1890;
    wire _1891;
    wire [15:0] _1831;
    wire [15:0] _4970;
    wire [15:0] _4971;
    wire [15:0] _4972;
    wire [15:0] _4974;
    wire [15:0] _4976;
    wire _4134;
    wire [16:0] _4126;
    reg [16:0] _4129;
    wire [16:0] _4121;
    wire [16:0] _4120;
    wire [16:0] _4122;
    reg [16:0] _4125;
    wire [7:0] _176;
    wire [8:0] _4138;
    wire [7:0] _4140;
    wire [7:0] _4141;
    wire [7:0] _4142;
    wire [7:0] _4144;
    wire [7:0] _177;
    reg [7:0] _4111;
    wire [8:0] _4137;
    wire [8:0] _4139;
    wire _4145;
    wire _4146;
    wire _4147;
    wire _4149;
    wire _178;
    reg g_extra;
    wire [16:0] _4130;
    wire [16:0] _4116;
    wire _4131;
    wire _4114;
    wire _4113;
    wire _4115;
    wire _4132;
    wire _4135;
    wire _4112;
    wire _4136;
    wire [15:0] _4978;
    wire _4107;
    wire _4967;
    wire _4960;
    wire _2543;
    wire _2536;
    wire [2:0] _180;
    wire [2:0] _4949;
    wire [2:0] _4950;
    wire [2:0] _4945;
    wire _4941;
    wire _4939;
    wire _4940;
    wire _4942;
    wire [2:0] _4946;
    wire _4937;
    wire [2:0] _4951;
    wire [2:0] _4952;
    wire [2:0] _4931;
    wire [2:0] _4932;
    wire [2:0] _4927;
    wire _4923;
    wire _4921;
    wire _4922;
    wire _4924;
    wire [2:0] _4928;
    wire _4919;
    wire [2:0] _4933;
    wire [7:0] _4165;
    wire [7:0] _4166;
    wire [7:0] _181;
    reg [7:0] g_lim;
    wire [15:0] _1960;
    wire [15:0] _183;
    wire [14:0] _3752;
    wire [15:0] _3753;
    wire [15:0] _4167;
    wire [15:0] _4168;
    wire [15:0] _4169;
    wire [15:0] _4171;
    wire [15:0] _184;
    reg [15:0] g_sr;
    wire [3:0] _4157;
    wire [3:0] _186;
    wire _4158;
    wire [3:0] _4159;
    wire [7:0] _4161;
    wire [5:0] _188;
    wire [7:0] _4155;
    wire [7:0] _4162;
    wire [15:0] _4163;
    wire _4164;
    wire _4192;
    wire [5:0] _4178;
    wire _4179;
    wire [9:0] _4174;
    wire _4176;
    wire _4172;
    wire _190;
    wire _4173;
    wire _4177;
    wire _4180;
    wire _4182;
    wire _4183;
    wire _4184;
    wire _4185;
    wire _4186;
    wire _4188;
    wire _4190;
    wire _191;
    reg g_len_cap;
    wire _4193;
    wire _4195;
    wire _192;
    reg g_len_known;
    wire [15:0] _1961;
    wire [15:0] _4911;
    wire [15:0] _4912;
    wire [15:0] _4913;
    wire _4886;
    wire _4073;
    wire _4072;
    wire _4071;
    wire _4070;
    wire _4069;
    wire _4068;
    wire _4067;
    wire _4063;
    wire _4062;
    wire _4061;
    wire _4060;
    wire _4059;
    wire _4058;
    wire _4057;
    wire [7:0] _4199;
    wire [7:0] _193;
    reg [7:0] _4198;
    wire [7:0] _194;
    wire _4048;
    wire _4049;
    reg [7:0] _4050;
    wire _4042;
    wire _4043;
    reg [7:0] _4044;
    wire _4036;
    wire _4037;
    reg [7:0] _4038;
    wire _4030;
    wire _4031;
    reg [7:0] _4032;
    wire _4024;
    wire _4025;
    reg [7:0] _4026;
    wire _4018;
    wire _4019;
    reg [7:0] _4020;
    wire _4012;
    wire _4013;
    reg [7:0] _4014;
    wire _4006;
    wire _4007;
    reg [7:0] _4008;
    wire _4000;
    wire _4001;
    reg [7:0] _4002;
    wire _3994;
    wire _3995;
    reg [7:0] _3996;
    wire _3988;
    wire _3989;
    reg [7:0] _3990;
    wire _3982;
    wire _3983;
    reg [7:0] _3984;
    wire _3976;
    wire _3977;
    reg [7:0] _3978;
    wire _3970;
    wire _3971;
    reg [7:0] _3972;
    wire _3964;
    wire _3965;
    reg [7:0] _3966;
    wire _3958;
    wire _3959;
    reg [7:0] _3960;
    wire _3952;
    wire _3953;
    reg [7:0] _3954;
    wire _3946;
    wire _3947;
    reg [7:0] _3948;
    wire _3940;
    wire _3941;
    reg [7:0] _3942;
    wire _3934;
    wire _3935;
    reg [7:0] _3936;
    wire _3928;
    wire _3929;
    reg [7:0] _3930;
    wire _3922;
    wire _3923;
    reg [7:0] _3924;
    wire _3916;
    wire _3917;
    reg [7:0] _3918;
    wire _3910;
    wire _3911;
    reg [7:0] _3912;
    wire _3904;
    wire _3905;
    reg [7:0] _3906;
    wire _3898;
    wire _3899;
    reg [7:0] _3900;
    wire _3892;
    wire _3893;
    reg [7:0] _3894;
    wire _3886;
    wire _3887;
    reg [7:0] _3888;
    wire _3880;
    wire _3881;
    reg [7:0] _3882;
    wire _3874;
    wire _3875;
    reg [7:0] _3876;
    wire _3868;
    wire _3869;
    reg [7:0] _3870;
    wire [4:0] _4201;
    wire [4:0] _4202;
    wire [4:0] _195;
    reg [4:0] _3860;
    wire _3862;
    wire _3863;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _4210;
    wire [7:0] _4208;
    wire [7:0] _4211;
    wire [7:0] _196;
    reg [7:0] _4207;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _4252;
    wire [7:0] _4219;
    wire [7:0] _4217;
    wire [7:0] _4220;
    wire [7:0] _197;
    reg [7:0] _4216;
    wire [6:0] _4237;
    wire [7:0] _4238;
    wire [6:0] _4235;
    wire _4233;
    wire _4232;
    wire _4231;
    wire _4230;
    wire _4229;
    wire _4228;
    wire _4227;
    wire _4226;
    wire [2:0] _4224;
    wire [2:0] _4223;
    wire [2:0] _4222;
    wire [2:0] _4221;
    reg [2:0] _4225;
    reg _4234;
    wire [7:0] _4236;
    reg [7:0] _4239;
    wire [7:0] _4240;
    wire [7:0] _198;
    reg [7:0] _728;
    wire _4218;
    wire _4244;
    wire _4212;
    wire _4213;
    wire _4242;
    wire [1:0] _2455;
    wire [1:0] _2454;
    wire [1:0] _2453;
    wire [1:0] _2452;
    reg [1:0] _2456;
    wire [1:0] _2458;
    wire _2460;
    wire _2461;
    reg f_eng_push;
    wire _2470;
    wire _2467;
    wire _2468;
    wire _2466;
    wire _2469;
    wire _2471;
    wire _4245;
    wire _199;
    reg _2447;
    wire [7:0] _4251;
    wire _4209;
    wire _4249;
    wire _2409;
    wire _2410;
    wire _2411;
    wire _4203;
    wire _4204;
    wire _4247;
    wire _4250;
    wire _200;
    reg _2408;
    wire _2414;
    wire _2413;
    wire _2415;
    wire [7:0] _4253;
    wire [7:0] _4254;
    wire [7:0] _201;
    wire [7:0] _202;
    wire [7:0] _204;
    wire [7:0] _3850;
    reg [7:0] _3864;
    wire [4:0] _4796;
    wire _4793;
    wire _2561;
    wire _2562;
    wire _2563;
    wire _2559;
    wire _1650;
    wire _4782;
    wire _4783;
    wire _4784;
    wire [1:0] _4787;
    wire _4775;
    wire _4776;
    wire _4777;
    wire _4778;
    wire [1:0] _4780;
    wire [2:0] _4761;
    wire [2:0] _4758;
    wire _4754;
    wire _4752;
    wire _4753;
    wire _4755;
    wire [2:0] _4759;
    wire _4750;
    wire [2:0] _4762;
    wire _4763;
    wire [2:0] _4744;
    wire _4740;
    wire _4738;
    wire _4739;
    wire _4741;
    wire [2:0] _4745;
    wire _4736;
    wire [2:0] _4747;
    wire _4748;
    wire _4764;
    wire _4765;
    wire _4766;
    wire _4732;
    wire _4730;
    wire _4733;
    wire [15:0] _4725;
    wire _4726;
    wire _4723;
    wire _4727;
    wire _4721;
    wire _4722;
    wire _4728;
    wire _4734;
    wire _4767;
    wire [1:0] _4769;
    wire [1:0] _4771;
    wire [1:0] _4717;
    wire _4711;
    wire [1:0] _4713;
    wire [1:0] _4715;
    wire [1:0] _4718;
    wire _4285;
    wire _4286;
    wire _205;
    reg _4257;
    wire _4298;
    wire _4296;
    wire _4297;
    reg _4299;
    wire _4300;
    wire _4301;
    wire _1656;
    wire _1653;
    wire _1652;
    wire _1654;
    wire _1657;
    wire _1658;
    wire _1659;
    wire _4293;
    wire _4290;
    wire _4287;
    wire _4288;
    wire _4291;
    wire _4292;
    wire _4294;
    wire _4302;
    wire _4304;
    wire _4306;
    wire _4308;
    wire _4310;
    wire _206;
    reg f_lane1_out;
    wire _2345;
    wire _2346;
    wire _2339;
    wire _2340;
    wire _2336;
    wire _208;
    wire _2333;
    wire _2334;
    wire _2335;
    wire _2337;
    wire _2341;
    wire _2342;
    wire _2347;
    wire [1:0] _4720;
    wire _1598;
    wire _1599;
    reg _1595;
    wire _1596;
    wire _1588;
    wire _1587;
    wire _1586;
    wire _1585;
    wire _1584;
    wire _1583;
    wire _1582;
    wire _1581;
    wire [2:0] _210;
    reg _1589;
    reg _1592;
    wire _1597;
    wire _212;
    wire _1600;
    wire _1579;
    wire _1576;
    wire [13:0] _1567;
    wire [15:0] _1568;
    wire [14:0] _1564;
    wire [15:0] _1565;
    wire [15:0] _1569;
    wire [14:0] _1561;
    wire [15:0] _1562;
    wire _1559;
    wire [15:0] _1570;
    reg [15:0] _1573;
    wire _1574;
    wire _1558;
    wire _1575;
    wire _1550;
    wire [17:0] _1527;
    wire [18:0] _1521;
    reg [18:0] _1524;
    wire _1525;
    wire _1526;
    wire [18:0] _1528;
    wire [17:0] _1519;
    wire _1517;
    wire _1518;
    wire [18:0] _1520;
    wire _1529;
    wire [17:0] _1514;
    wire _1509;
    wire _1508;
    wire _1510;
    wire [16:0] _1504;
    wire _1497;
    wire [1:0] _1498;
    wire [3:0] _1499;
    wire [7:0] _1500;
    wire [15:0] _1501;
    wire [16:0] _1502;
    wire [16:0] _1495;
    wire [16:0] _1503;
    wire _1488;
    wire _4707;
    wire _4704;
    wire _4705;
    wire _4706;
    wire _1553;
    wire _1554;
    wire [15:0] _1494;
    wire [15:0] _4690;
    wire [15:0] _4691;
    wire [15:0] _4692;
    wire [15:0] _4694;
    wire [15:0] _4696;
    wire _4342;
    wire [16:0] _4334;
    reg [16:0] _4337;
    wire [16:0] _4328;
    wire [16:0] _4330;
    reg [16:0] _4333;
    wire [7:0] _214;
    wire [8:0] _4346;
    wire [7:0] _4348;
    wire [7:0] _4349;
    wire [7:0] _4350;
    wire [7:0] _4352;
    wire [7:0] _215;
    reg [7:0] _4319;
    wire [8:0] _4345;
    wire [8:0] _4347;
    wire _4353;
    wire _4354;
    wire _4355;
    wire _4357;
    wire _216;
    reg g_extra_0;
    wire [16:0] _4338;
    wire [16:0] _4324;
    wire _4339;
    wire _1556;
    wire _1557;
    wire _4322;
    wire _4321;
    wire _4323;
    wire _4340;
    wire _4343;
    wire _4320;
    wire _4344;
    wire [15:0] _4698;
    wire _4315;
    wire _4687;
    wire _2225;
    wire _2201;
    wire _2202;
    wire _4667;
    wire _4614;
    wire _1710;
    wire f_pkt_wr1;
    wire _1692;
    wire _1712;
    wire _1687;
    wire _1681;
    wire [2:0] _1675;
    wire _1670;
    wire g_tx_bit_0;
    wire _1671;
    wire _1672;
    wire _1673;
    wire [2:0] _1676;
    wire _1678;
    wire _1679;
    wire _1644;
    wire _1680;
    wire _1682;
    reg _1685;
    wire _1640;
    wire [5:0] _1631;
    wire _1632;
    wire _1633;
    wire [9:0] _1627;
    wire _1629;
    wire _1630;
    wire _1634;
    wire [2:0] _218;
    wire [2:0] _4606;
    wire [2:0] _4607;
    wire [2:0] _4602;
    wire _4598;
    wire _4596;
    wire _4597;
    wire _4599;
    wire [2:0] _4603;
    wire _4594;
    wire [2:0] _4608;
    wire [2:0] _4609;
    wire [2:0] _4588;
    wire [2:0] _4589;
    wire [2:0] _4584;
    wire _4580;
    wire _4578;
    wire _4579;
    wire _4581;
    wire [2:0] _4585;
    wire _4576;
    wire [2:0] _4590;
    wire [7:0] _4373;
    wire [7:0] _4374;
    wire [7:0] _219;
    reg [7:0] g_lim_0;
    wire [15:0] _1623;
    wire [15:0] _221;
    wire [14:0] _3676;
    wire [15:0] _3677;
    wire [15:0] _4375;
    wire [15:0] _4376;
    wire [15:0] _4377;
    wire [15:0] _4379;
    wire [15:0] _222;
    reg [15:0] g_sr_0;
    wire [3:0] _4365;
    wire [3:0] _224;
    wire _4366;
    wire [3:0] _4367;
    wire [7:0] _4369;
    wire [5:0] _226;
    wire [7:0] _4363;
    wire [7:0] _4370;
    wire [15:0] _4371;
    wire _4372;
    wire _4400;
    wire [5:0] _4386;
    wire _4387;
    wire [9:0] _4382;
    wire _4384;
    wire _4380;
    wire _228;
    wire _4381;
    wire _4385;
    wire _4388;
    wire _4390;
    wire _4391;
    wire _4392;
    wire _4393;
    wire _4394;
    wire _4396;
    wire _4398;
    wire _229;
    reg g_len_cap_0;
    wire _4401;
    wire _4403;
    wire _230;
    reg g_len_known_0;
    wire [15:0] _1624;
    wire [15:0] _4568;
    wire [15:0] _4569;
    wire [15:0] _4570;
    wire _4543;
    wire _4281;
    wire _4280;
    wire _4279;
    wire _4278;
    wire _4277;
    wire _4276;
    wire _4275;
    wire _4271;
    wire _4270;
    wire _4269;
    wire _4268;
    wire _4267;
    wire _4266;
    wire _4265;
    wire [7:0] _2282;
    wire [7:0] _2281;
    wire [7:0] _2280;
    wire [7:0] _2279;
    wire [7:0] _2278;
    wire [7:0] _2277;
    wire [7:0] _2276;
    wire [7:0] _2275;
    wire [7:0] _2274;
    wire [7:0] _2273;
    wire [7:0] _2272;
    wire [7:0] _2271;
    wire [7:0] _2270;
    wire [7:0] _2269;
    wire [7:0] _2268;
    wire [7:0] _2267;
    reg [11:0] _2089;
    wire [11:0] _2243;
    wire [11:0] _4404;
    wire [11:0] _4405;
    wire [11:0] _231;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _2244;
    wire [11:0] _2240;
    wire [11:0] _4406;
    wire [11:0] _4407;
    wire [11:0] _232;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _2241;
    wire _1413;
    wire [11:0] _234;
    wire [12:0] _1401;
    wire _1407;
    wire _1408;
    wire _4411;
    wire _4412;
    wire _235;
    reg _2260;
    wire _4439;
    wire _4440;
    wire _237;
    wire _4413;
    wire _238;
    reg _4410;
    wire _4436;
    wire _1724;
    wire _1725;
    wire [12:0] _1719;
    wire [11:0] _240;
    wire [12:0] _1718;
    wire [12:0] f_pkt_addr1;
    wire _1721;
    wire _1722;
    wire [11:0] _242;
    wire [11:0] _4420;
    wire [11:0] _4421;
    wire [11:0] _4418;
    wire _4416;
    wire [11:0] _4419;
    wire [11:0] _4422;
    wire [11:0] _4424;
    wire [11:0] _243;
    reg [11:0] _1716;
    wire _1717;
    wire _1723;
    wire _1726;
    wire _2220;
    wire _2215;
    wire _2210;
    wire _4432;
    wire _4434;
    wire _244;
    reg _2208;
    wire _2204;
    wire _2205;
    wire _2209;
    wire _2211;
    wire _2216;
    wire _2221;
    wire f_pkt_tx_req1;
    wire _2231;
    wire _2232;
    wire _2228;
    wire _2229;
    wire _2230;
    wire _2233;
    wire f_pkt_gh;
    wire _4437;
    wire _4441;
    wire _4443;
    wire _4445;
    wire _4447;
    wire _245;
    reg _2236;
    wire _4448;
    wire _246;
    wire _1409;
    wire _1410;
    wire _1411;
    wire _248;
    wire _1412;
    wire _1414;
    wire [11:0] _4449;
    wire [11:0] _249;
    reg [11:0] _2088;
    wire [11:0] _2242;
    wire [11:0] _2245;
    wire [11:0] _2246;
    wire [3:0] _4450;
    wire [3:0] _250;
    reg [3:0] _2266;
    reg [7:0] _2283;
    wire [7:0] _4454;
    wire [7:0] _251;
    reg [7:0] _4453;
    wire [7:0] _252;
    wire _4258;
    wire _4259;
    wire [7:0] _4260;
    wire _253;
    wire _2557;
    wire _2555;
    wire _2556;
    wire _2558;
    wire [7:0] _4262;
    wire [6:0] _1754;
    wire [7:0] _1755;
    wire [6:0] _1734;
    wire [7:0] _1753;
    wire [7:0] _1756;
    wire [7:0] _4459;
    wire [7:0] _4460;
    wire [7:0] _4461;
    wire [7:0] _4462;
    wire [7:0] _4455;
    wire [7:0] _4456;
    wire [7:0] _4457;
    wire [7:0] _4458;
    wire [7:0] _4463;
    wire [7:0] _254;
    reg [7:0] g_byte;
    wire _2552;
    wire _2549;
    wire _2550;
    wire _2553;
    wire [7:0] _4263;
    wire _4264;
    wire [7:0] _4272;
    wire _256;
    wire [7:0] _4273;
    wire _4274;
    wire [2:0] _4471;
    wire [2:0] _4472;
    wire [2:0] _4473;
    wire [2:0] _4474;
    wire [2:0] _4475;
    wire [2:0] _4465;
    wire [2:0] _4466;
    wire [2:0] _4467;
    wire [2:0] _4468;
    wire [2:0] _4469;
    wire [2:0] _4476;
    wire [2:0] _4478;
    wire [2:0] _257;
    reg [2:0] g_bitpos;
    reg _4282;
    wire _259;
    wire [31:0] _261;
    wire [30:0] _4531;
    wire [31:0] _4533;
    wire _4524;
    wire _4525;
    wire [31:0] _4527;
    wire [30:0] _4521;
    wire [31:0] _4523;
    wire [31:0] _4528;
    wire [5:0] _263;
    wire [5:0] _4517;
    wire _4518;
    wire _4519;
    wire [9:0] _4512;
    wire _4514;
    wire _4515;
    wire _265;
    wire _4511;
    wire _4516;
    wire _4520;
    wire [31:0] _4529;
    wire [31:0] _4530;
    wire [5:0] _267;
    wire [5:0] _4488;
    wire [5:0] _4489;
    wire [5:0] _4490;
    wire [5:0] _4491;
    wire [5:0] _4482;
    wire [5:0] _4483;
    wire [5:0] _4484;
    wire [5:0] _4485;
    wire [5:0] _4486;
    wire [5:0] _4492;
    wire [5:0] _4493;
    wire [5:0] _4495;
    wire [5:0] _268;
    reg [5:0] g_left;
    wire _1666;
    wire _1667;
    wire _3696;
    wire _3695;
    wire _3697;
    wire _3698;
    wire [31:0] _4534;
    wire [31:0] _4535;
    wire [31:0] _4536;
    wire [31:0] _270;
    wire _4502;
    wire _4503;
    wire [31:0] _4505;
    wire [30:0] _4499;
    wire [31:0] _4501;
    wire [31:0] _4506;
    wire [30:0] _4496;
    wire [31:0] _4498;
    wire [31:0] _4507;
    wire [31:0] _4508;
    wire [31:0] _4509;
    wire [31:0] _4510;
    wire [31:0] _4537;
    wire [31:0] _4538;
    wire [31:0] _4540;
    wire [31:0] _271;
    reg [31:0] g_crc;
    wire _3702;
    wire _3703;
    wire _4283;
    wire _4284;
    wire _4541;
    wire _4542;
    wire _4544;
    wire _4546;
    wire _272;
    reg g_last;
    wire _2359;
    wire _2356;
    wire _2360;
    wire _4548;
    wire _4549;
    wire _4550;
    wire _4552;
    wire _273;
    reg g_prev;
    wire _1751;
    wire _4553;
    wire _4554;
    wire _274;
    reg _1747;
    wire _1743;
    wire _4556;
    wire _4558;
    wire _4560;
    wire _275;
    reg _1741;
    wire _1737;
    wire _1738;
    wire _1742;
    wire _1744;
    wire _1748;
    wire _1736;
    wire _1752;
    wire _2361;
    wire _2362;
    wire _2363;
    wire [15:0] _4571;
    wire [15:0] _4562;
    wire [15:0] _4563;
    wire [15:0] _4564;
    wire [15:0] _4565;
    wire [15:0] _4566;
    wire [15:0] _4572;
    wire [15:0] _4574;
    wire [15:0] _276;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _1661;
    wire _1668;
    wire [2:0] _4591;
    wire [2:0] _4592;
    wire [2:0] _4610;
    wire [2:0] _4612;
    wire [2:0] _277;
    reg [2:0] g_run;
    wire _1609;
    wire [1:0] _279;
    wire _1604;
    wire _1605;
    wire _1610;
    wire _1611;
    wire _1612;
    wire _1626;
    wire _1635;
    wire _1641;
    wire _1686;
    wire f_pkt_push1;
    wire _1713;
    wire f_pkt_acc1;
    wire _4616;
    wire _4618;
    wire _280;
    reg f_pkt_wv1;
    wire _2223;
    wire _2224;
    wire _4665;
    wire _2197;
    wire _2198;
    wire [6:0] _1403;
    wire _4622;
    wire [6:0] _282;
    wire _4620;
    wire _4623;
    wire [6:0] _4625;
    wire [6:0] _4626;
    wire [6:0] _283;
    reg [6:0] _1404;
    wire [12:0] _1406;
    wire _2045;
    wire _2046;
    wire [12:0] _2040;
    wire [11:0] _285;
    wire [12:0] _2039;
    wire [12:0] f_pkt_addr0;
    wire _2042;
    wire _2043;
    wire [11:0] _287;
    wire [11:0] _4645;
    wire [11:0] _4642;
    wire _4640;
    wire [11:0] _4643;
    wire [1:0] _4629;
    wire [1:0] _4631;
    wire [1:0] _288;
    reg [1:0] _1708;
    wire _2031;
    wire _1704;
    wire f_rmw_go;
    wire f_pkt_wr0;
    wire _4633;
    wire _4635;
    wire _4637;
    wire _289;
    reg f_pkt_wv0;
    wire _2029;
    wire _2033;
    wire _2024;
    wire f_pkt_push0;
    wire _2034;
    wire f_pkt_acc0;
    wire [11:0] _4646;
    wire [11:0] _4648;
    wire [11:0] _290;
    reg [11:0] _2037;
    wire _2038;
    wire _2044;
    wire _2047;
    wire _4655;
    wire _4657;
    wire _4659;
    wire _291;
    reg _2193;
    wire _2194;
    wire _2189;
    wire _2184;
    wire _4661;
    wire _4663;
    wire _292;
    reg _2182;
    wire _2178;
    wire _2179;
    wire _2183;
    wire _2185;
    wire _2190;
    wire _2195;
    wire f_pkt_tx_req0;
    wire _2199;
    wire f_pkt_g0;
    wire _4664;
    wire _4666;
    wire _4668;
    wire _294;
    wire f_spec_we;
    wire _4670;
    wire _295;
    reg _1695;
    wire _2176;
    wire _1701;
    wire _297;
    wire _1700;
    wire f_store_we;
    wire _1697;
    wire f_fetch_rd;
    wire _1699;
    wire _1703;
    wire _2175;
    wire _2177;
    wire _2203;
    wire f_pkt_g1;
    wire _4671;
    wire _4673;
    wire _4675;
    wire _298;
    reg _2219;
    wire _4680;
    wire _4676;
    wire _4677;
    wire _4678;
    wire _4682;
    wire _4415;
    wire _4684;
    wire _4428;
    wire _4426;
    wire _4429;
    wire _4430;
    wire _4686;
    wire _299;
    reg _2214;
    wire _4688;
    wire _300;
    wire _1645;
    wire _302;
    wire _1646;
    wire _1647;
    wire _1648;
    wire _4312;
    wire _4311;
    wire _4313;
    wire _4314;
    wire _4316;
    wire [15:0] _4699;
    wire [15:0] _4701;
    wire [15:0] _303;
    reg [15:0] g_ph;
    wire _1552;
    wire _1482;
    wire _1481;
    wire _1480;
    wire _1479;
    wire _1478;
    wire _1477;
    wire _1476;
    wire _1475;
    reg _1483;
    reg _1486;
    wire _1487;
    wire _1506;
    wire _1507;
    wire _1555;
    wire [17:0] _1546;
    wire _1544;
    wire _1545;
    wire [18:0] _1547;
    wire [17:0] _1542;
    wire [14:0] _1533;
    wire [15:0] _1534;
    reg [15:0] _1537;
    wire [18:0] _1539;
    wire _1540;
    wire _1541;
    wire [18:0] _1543;
    wire _1548;
    wire _4702;
    wire _4703;
    wire _4708;
    wire _4710;
    wire _304;
    reg g_hoff;
    wire _1489;
    wire [16:0] _1505;
    wire [18:0] _1511;
    wire _1512;
    wire _1513;
    wire [18:0] _1515;
    wire [17:0] _1467;
    wire [18:0] _1460;
    wire [15:0] _306;
    wire [14:0] _1453;
    wire [15:0] _1454;
    wire [18:0] _1455;
    wire [16:0] _1456;
    wire [18:0] _1458;
    wire [18:0] _1461;
    reg [18:0] _1464;
    wire _1465;
    wire _1466;
    wire [18:0] _1468;
    wire _1516;
    wire _1530;
    wire _759;
    wire _1449;
    wire _1448;
    wire _1450;
    wire _1531;
    wire _1549;
    wire _1551;
    wire _1577;
    wire [1:0] _308;
    wire _1444;
    wire _1445;
    wire _1442;
    wire _1446;
    wire _1439;
    reg _1436;
    wire _1429;
    wire _1428;
    wire _1427;
    wire _1426;
    wire _1425;
    wire _1424;
    wire _1423;
    wire _1422;
    wire [2:0] _310;
    reg _1430;
    reg _1433;
    wire _1437;
    wire _1438;
    wire _1440;
    wire _1447;
    wire _1580;
    wire _312;
    wire _1601;
    wire _314;
    wire _1421;
    wire _1602;
    wire [1:0] _4772;
    wire _1643;
    wire [1:0] _4774;
    wire _4480;
    wire [1:0] _4781;
    wire _2332;
    wire [1:0] _4788;
    wire _2329;
    wire _2330;
    wire [1:0] _4790;
    wire [1:0] _315;
    reg [1:0] g_mode;
    wire _1420;
    wire _1649;
    wire _1651;
    wire _1660;
    wire _2554;
    wire _2560;
    wire _2564;
    wire _2545;
    wire _2546;
    wire _2547;
    wire _2548;
    wire _2565;
    wire _2530;
    wire _2528;
    wire _2531;
    wire _4791;
    wire _4792;
    wire _316;
    wire _4794;
    wire [4:0] _4797;
    wire [4:0] _317;
    reg [4:0] _3849;
    reg [7:0] _4051;
    wire _3845;
    wire _3846;
    wire [7:0] _4052;
    wire _318;
    wire _2541;
    wire _2539;
    wire _2540;
    wire _2542;
    wire [7:0] _4054;
    wire [6:0] _2075;
    wire [7:0] _2076;
    wire [6:0] _2055;
    wire [7:0] _2074;
    wire [7:0] _2077;
    wire [7:0] _4802;
    wire [7:0] _4803;
    wire [7:0] _4804;
    wire [7:0] _4805;
    wire [7:0] _4798;
    wire [7:0] _4799;
    wire [7:0] _4800;
    wire [7:0] _4801;
    wire [7:0] _4806;
    wire [7:0] _319;
    reg [7:0] g_byte_0;
    wire [7:0] _4055;
    wire _4056;
    wire [7:0] _4064;
    wire _321;
    wire [7:0] _4065;
    wire _4066;
    wire [2:0] _4814;
    wire [2:0] _4815;
    wire [2:0] _4816;
    wire [2:0] _4817;
    wire [2:0] _4818;
    wire [2:0] _4808;
    wire [2:0] _4809;
    wire [2:0] _4810;
    wire [2:0] _4811;
    wire [2:0] _4812;
    wire [2:0] _4819;
    wire [2:0] _4821;
    wire [2:0] _322;
    reg [2:0] g_bitpos_0;
    reg _4074;
    wire _324;
    wire [31:0] _326;
    wire [30:0] _4874;
    wire [31:0] _4876;
    wire _4867;
    wire _4868;
    wire [31:0] _4870;
    wire [30:0] _4864;
    wire [31:0] _4866;
    wire [31:0] _4871;
    wire [5:0] _328;
    wire [5:0] _4860;
    wire _4861;
    wire _4862;
    wire [9:0] _4855;
    wire _4857;
    wire _4858;
    wire _330;
    wire _4854;
    wire _4859;
    wire _4863;
    wire [31:0] _4872;
    wire [31:0] _4873;
    wire [5:0] _332;
    wire [5:0] _4831;
    wire [5:0] _4832;
    wire [5:0] _4833;
    wire [5:0] _4834;
    wire [5:0] _4825;
    wire [5:0] _4826;
    wire [5:0] _4827;
    wire [5:0] _4828;
    wire [5:0] _4829;
    wire [5:0] _4835;
    wire [5:0] _4836;
    wire [5:0] _4838;
    wire [5:0] _333;
    reg [5:0] g_left_0;
    wire _2003;
    wire _2004;
    wire _3772;
    wire _3771;
    wire _3773;
    wire _3774;
    wire [31:0] _4877;
    wire _1948;
    wire [31:0] _4878;
    wire [31:0] _4879;
    wire [31:0] _335;
    wire _4845;
    wire _4846;
    wire [31:0] _4848;
    wire [30:0] _4842;
    wire [31:0] _4844;
    wire [31:0] _4849;
    wire [30:0] _4839;
    wire [31:0] _4841;
    wire [31:0] _4850;
    wire [31:0] _4851;
    wire [31:0] _4852;
    wire [31:0] _4853;
    wire [31:0] _4880;
    wire [31:0] _4881;
    wire [31:0] _4883;
    wire [31:0] _336;
    reg [31:0] g_crc_0;
    wire _3778;
    wire _3779;
    wire _4075;
    wire _4076;
    wire _4884;
    wire _4885;
    wire _4887;
    wire _4889;
    wire _337;
    reg g_last_0;
    wire _2316;
    wire _2313;
    wire _2317;
    wire _4891;
    wire _4892;
    wire _4893;
    wire _4895;
    wire _338;
    reg g_prev_0;
    wire _2072;
    wire _4896;
    wire _4897;
    wire _339;
    reg _2068;
    wire _2064;
    wire _4899;
    wire _4901;
    wire _4903;
    wire _340;
    reg _2062;
    wire _2058;
    wire _2059;
    wire _2063;
    wire _2065;
    wire _2069;
    wire _2057;
    wire _2073;
    wire _2318;
    wire _2319;
    wire _2320;
    wire [15:0] _4914;
    wire [15:0] _4905;
    wire [15:0] _4906;
    wire [15:0] _4907;
    wire [15:0] _4908;
    wire [15:0] _4909;
    wire [15:0] _4915;
    wire [15:0] _4917;
    wire [15:0] _341;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _1998;
    wire _2005;
    wire [2:0] _4934;
    wire [2:0] _4935;
    wire [2:0] _4953;
    wire [2:0] _4955;
    wire [2:0] _342;
    reg [2:0] g_run_0;
    wire _1946;
    wire [1:0] _344;
    wire _1941;
    wire _1942;
    wire _1947;
    wire _2533;
    wire _2534;
    wire _2537;
    wire _1935;
    wire _1936;
    reg _1932;
    wire _1933;
    wire _1925;
    wire _1924;
    wire _1923;
    wire _1922;
    wire _1921;
    wire _1920;
    wire _1919;
    wire _1918;
    wire [2:0] _346;
    reg _1926;
    reg _1929;
    wire _1934;
    wire _348;
    wire _1937;
    wire _1993;
    wire _1893;
    wire _1894;
    wire _1990;
    wire _1989;
    wire _1991;
    wire _1994;
    wire _1995;
    wire _1996;
    wire _1987;
    wire _1986;
    wire _1988;
    wire _1997;
    wire _2538;
    wire _2544;
    wire _4956;
    wire _4957;
    wire _4958;
    wire _4962;
    wire _4639;
    wire _4964;
    wire _4652;
    wire _4650;
    wire _4653;
    wire _4654;
    wire _4966;
    wire _349;
    reg _2188;
    wire _4968;
    wire _350;
    wire _1982;
    wire _352;
    wire _1983;
    wire _1984;
    wire _1985;
    wire _4104;
    wire _4103;
    wire _4105;
    wire _4106;
    wire _4108;
    wire [15:0] _4979;
    wire [15:0] _4981;
    wire [15:0] _353;
    reg [15:0] g_ph_0;
    wire _1889;
    wire _1819;
    wire _1818;
    wire _1817;
    wire _1816;
    wire _1815;
    wire _1814;
    wire _1813;
    wire [7:0] _355;
    reg [7:0] _1474;
    wire _1812;
    reg _1820;
    reg _1823;
    wire _1824;
    wire _1843;
    wire _1844;
    wire _1892;
    wire [17:0] _1883;
    wire _1881;
    wire _1882;
    wire [18:0] _1884;
    wire [17:0] _1879;
    wire [14:0] _1870;
    wire [15:0] _1871;
    reg [15:0] _1874;
    wire [18:0] _1876;
    wire _1877;
    wire _1878;
    wire [18:0] _1880;
    wire _1885;
    wire _4982;
    wire _4983;
    wire _4988;
    wire _4990;
    wire _356;
    reg g_hoff_0;
    wire _1826;
    wire [16:0] _1842;
    wire [18:0] _1848;
    wire _1849;
    wire _1850;
    wire [18:0] _1852;
    wire [17:0] _1807;
    wire [18:0] _1800;
    wire [15:0] _358;
    wire [14:0] _1793;
    wire [15:0] _1794;
    wire [18:0] _1795;
    wire [16:0] _1796;
    wire [18:0] _1798;
    wire [18:0] _1801;
    reg [18:0] _1804;
    wire _1805;
    wire _1806;
    wire [18:0] _1808;
    wire _1853;
    wire _1867;
    wire _745;
    wire _1789;
    wire _1788;
    wire _1790;
    wire _1868;
    wire _1886;
    wire _1888;
    wire _1914;
    wire _1784;
    wire _1785;
    wire _1782;
    wire _1786;
    wire _1779;
    reg _1776;
    wire _1769;
    wire _1768;
    wire _1767;
    wire _1766;
    wire _1765;
    wire _1764;
    wire _1763;
    wire _1762;
    wire [2:0] _360;
    reg _1770;
    reg _1773;
    wire _1777;
    wire _1778;
    wire _1780;
    wire _1787;
    wire _1917;
    wire _1938;
    wire [1:0] _362;
    wire _2296;
    wire _2297;
    wire _364;
    wire _2293;
    wire _366;
    wire _368;
    wire _2290;
    wire _2291;
    wire _2292;
    wire _2294;
    wire _2298;
    wire _2299;
    wire _2304;
    wire [1:0] _5004;
    wire [1:0] _5056;
    wire _1980;
    wire [1:0] _5058;
    wire _4823;
    wire [1:0] _5065;
    wire _2289;
    wire [1:0] _5072;
    wire [2:0] _3396;
    wire [2:0] _3395;
    wire [2:0] _3394;
    wire [2:0] _3393;
    reg [2:0] _3397;
    wire _3389;
    wire _3388;
    wire _3387;
    wire _3386;
    reg _3390;
    wire _4991;
    wire _4992;
    wire [2:0] _4994;
    wire [2:0] _369;
    wire _2286;
    wire _2287;
    wire [1:0] _5074;
    wire [1:0] _370;
    reg [1:0] g_mode_0;
    wire _1760;
    wire _1761;
    wire _1939;
    wire _1949;
    wire _1963;
    wire _1972;
    wire _1978;
    wire _2023;
    wire _2376;
    wire _3828;
    wire _372;
    wire _3829;
    wire _373;
    wire _3855;
    wire _3857;
    wire _5075;
    wire [5:0] _5081;
    reg [5:0] _5084;
    wire [5:0] _374;
    wire _731;
    wire [7:0] _5086;
    wire [1:0] _2525;
    wire [1:0] _2523;
    wire [1:0] _2522;
    wire [1:0] _2521;
    wire [1:0] _2520;
    reg [1:0] _2524;
    wire [1:0] _2526;
    reg [7:0] _5098;
    wire [7:0] _5099;
    wire [7:0] _375;
    reg [7:0] _724;
    wire _725;
    wire [7:0] _5110;
    wire [7:0] _5109;
    wire [7:0] _5108;
    wire [1:0] _5105;
    wire [111:0] _844;
    wire [1:0] _5103;
    wire [111:0] _838;
    wire [1:0] _5102;
    wire [1:0] _5101;
    wire [1:0] _5100;
    reg [1:0] _5104;
    wire [1:0] _5106;
    reg [7:0] _5111;
    wire [7:0] _5112;
    wire [7:0] _376;
    reg [7:0] _719;
    wire _721;
    wire [3:0] _949;
    reg _950;
    wire _952;
    wire [15:0] _944;
    wire _946;
    wire [15:0] _935;
    wire [16:0] _936;
    wire [16:0] _937;
    reg [16:0] _940;
    wire _941;
    wire _942;
    wire [15:0] _931;
    wire _933;
    wire [2:0] _679;
    wire [2:0] _5127;
    wire _5123;
    wire _5124;
    wire _5121;
    wire _5125;
    wire [2:0] _5128;
    wire _5118;
    wire _5119;
    wire _5117;
    wire _5120;
    wire [2:0] _5130;
    wire _5114;
    wire [2:0] _5116;
    wire _5113;
    wire [2:0] _5131;
    wire [2:0] _377;
    reg [2:0] _675;
    wire _677;
    wire [2:0] _680;
    wire _670;
    wire _671;
    wire _669;
    wire _672;
    wire [2:0] _682;
    wire _666;
    wire _667;
    wire [2:0] _683;
    wire _915;
    wire [2:0] _917;
    wire [2:0] _658;
    wire [2:0] _5146;
    wire _5142;
    wire _5143;
    wire _5140;
    wire _5144;
    wire [2:0] _5147;
    wire _5137;
    wire _5138;
    wire _5136;
    wire _5139;
    wire [2:0] _5149;
    wire _5133;
    wire [2:0] _5135;
    wire _5132;
    wire [2:0] _5150;
    wire [2:0] _378;
    reg [2:0] _654;
    wire _656;
    wire [2:0] _659;
    wire _649;
    wire _650;
    wire _648;
    wire _651;
    wire [2:0] _661;
    wire _645;
    wire _646;
    wire [2:0] _662;
    wire _912;
    wire [2:0] _914;
    wire _918;
    wire [2:0] _919;
    wire [2:0] _635;
    wire [2:0] _5165;
    wire _5161;
    wire _5162;
    wire _5159;
    wire _5163;
    wire [2:0] _5166;
    wire _5156;
    wire _5157;
    wire _5155;
    wire _5158;
    wire [2:0] _5168;
    wire _5152;
    wire [2:0] _5154;
    wire _5151;
    wire [2:0] _5169;
    wire [2:0] _379;
    reg [2:0] _631;
    wire _633;
    wire [2:0] _636;
    wire _626;
    wire _627;
    wire _625;
    wire _628;
    wire [2:0] _638;
    wire _622;
    wire _623;
    wire [2:0] _639;
    wire _907;
    wire [2:0] _909;
    wire [2:0] _614;
    wire [2:0] _5184;
    wire _5180;
    wire _5181;
    wire _5178;
    wire _5182;
    wire [2:0] _5185;
    wire _5175;
    wire _5176;
    wire _5174;
    wire _5177;
    wire [2:0] _5187;
    wire _5171;
    wire [2:0] _5173;
    wire _5170;
    wire [2:0] _5188;
    wire [2:0] _380;
    reg [2:0] _610;
    wire _612;
    wire [2:0] _615;
    wire _605;
    wire _606;
    wire _604;
    wire _607;
    wire [2:0] _617;
    wire _601;
    wire _602;
    wire [2:0] _618;
    wire _904;
    wire [2:0] _906;
    wire _910;
    wire [2:0] _911;
    wire _920;
    wire [2:0] _921;
    wire [2:0] _589;
    wire [2:0] _5203;
    wire _5199;
    wire _5200;
    wire _5197;
    wire _5201;
    wire [2:0] _5204;
    wire _5194;
    wire _5195;
    wire _5193;
    wire _5196;
    wire [2:0] _5206;
    wire _5190;
    wire [2:0] _5192;
    wire _5189;
    wire [2:0] _5207;
    wire [2:0] _381;
    reg [2:0] _585;
    wire _587;
    wire [2:0] _590;
    wire _580;
    wire _581;
    wire _579;
    wire _582;
    wire [2:0] _592;
    wire _576;
    wire _577;
    wire [2:0] _593;
    wire _897;
    wire [2:0] _899;
    wire [2:0] _568;
    wire [2:0] _5222;
    wire _5218;
    wire _5219;
    wire _5216;
    wire _5220;
    wire [2:0] _5223;
    wire _5213;
    wire _5214;
    wire _5212;
    wire _5215;
    wire [2:0] _5225;
    wire _5209;
    wire [2:0] _5211;
    wire _5208;
    wire [2:0] _5226;
    wire [2:0] _382;
    reg [2:0] _564;
    wire _566;
    wire [2:0] _569;
    wire _559;
    wire _560;
    wire _558;
    wire _561;
    wire [2:0] _571;
    wire _555;
    wire _556;
    wire [2:0] _572;
    wire _894;
    wire [2:0] _896;
    wire _900;
    wire [2:0] _901;
    wire [2:0] _545;
    wire [2:0] _5241;
    wire _5237;
    wire _5238;
    wire _5235;
    wire _5239;
    wire [2:0] _5242;
    wire _5232;
    wire _5233;
    wire _5231;
    wire _5234;
    wire [2:0] _5244;
    wire _5228;
    wire [2:0] _5230;
    wire _5227;
    wire [2:0] _5245;
    wire [2:0] _383;
    reg [2:0] _541;
    wire _543;
    wire [2:0] _546;
    wire _536;
    wire _537;
    wire _535;
    wire _538;
    wire [2:0] _548;
    wire _532;
    wire _533;
    wire [2:0] _549;
    wire _889;
    wire [2:0] _891;
    wire [2:0] _524;
    wire [2:0] _5260;
    wire _5256;
    wire _5257;
    wire _5254;
    wire _5258;
    wire [2:0] _5261;
    wire _5251;
    wire _5252;
    wire _5250;
    wire _5253;
    wire [2:0] _5263;
    wire _5247;
    wire [2:0] _5249;
    wire _5246;
    wire [2:0] _5264;
    wire [2:0] _384;
    reg [2:0] _520;
    wire _522;
    wire [2:0] _525;
    wire _515;
    wire _516;
    wire _514;
    wire _517;
    wire [2:0] _527;
    wire _511;
    wire _512;
    wire [2:0] _528;
    wire [7:0] _885;
    wire _886;
    wire [2:0] _888;
    wire _892;
    wire [2:0] _893;
    wire _902;
    wire [2:0] _903;
    wire _922;
    wire [2:0] _923;
    wire [16:0] _924;
    wire _5267;
    wire [127:0] _5268;
    wire _5265;
    wire [127:0] _5269;
    wire [127:0] _385;
    reg [127:0] _433;
    wire _500;
    wire _501;
    wire [127:0] _502;
    wire _5272;
    wire [127:0] _5273;
    wire _5270;
    wire [127:0] _5274;
    wire [127:0] _386;
    reg [127:0] _430;
    wire _496;
    wire _497;
    wire [127:0] _498;
    wire _5277;
    wire [127:0] _5278;
    wire _5275;
    wire [127:0] _5279;
    wire [127:0] _387;
    reg [127:0] _427;
    wire _492;
    wire _493;
    wire [127:0] _494;
    wire [127:0] _389;
    wire _488;
    wire _489;
    wire [127:0] _490;
    wire [511:0] _503;
    wire [111:0] _881;
    wire [15:0] _882;
    wire [16:0] _883;
    wire [16:0] _925;
    reg [16:0] _928;
    wire gnd;
    wire [16:0] _880;
    wire _929;
    wire _930;
    wire _934;
    wire _943;
    wire [15:0] _5307;
    wire _5303;
    wire _5304;
    wire _5305;
    wire [15:0] _5308;
    wire _5287;
    wire _5288;
    wire [15:0] _5310;
    wire [15:0] _5312;
    wire [15:0] _390;
    reg [15:0] _476;
    wire [15:0] _5324;
    wire _5320;
    wire _5321;
    wire [8:0] _5299;
    wire _5300;
    wire [5:0] _5297;
    wire [5:0] _5296;
    wire _5298;
    wire [8:0] _5291;
    wire [8:0] _5313;
    wire [8:0] _5314;
    wire [8:0] _5316;
    wire [8:0] _391;
    reg [8:0] _5292;
    wire [2:0] _5293;
    wire _5295;
    wire [1:0] _5289;
    reg _5301;
    wire _5322;
    wire [15:0] _5325;
    wire _5317;
    wire _5318;
    wire [15:0] _5327;
    wire [15:0] _5329;
    wire [15:0] _392;
    reg [15:0] _473;
    wire [1:0] _876;
    reg [15:0] _877;
    wire _879;
    wire _947;
    reg [7:0] _458;
    wire [7:0] f_chg_now;
    wire _5331;
    wire [7:0] _5333;
    wire _5330;
    wire [7:0] _5334;
    wire [7:0] _5336;
    wire [7:0] _393;
    reg [7:0] _455;
    wire [7:0] f_changed_all;
    wire [7:0] _870;
    wire _872;
    wire _873;
    wire [7:0] f_chgmask1;
    wire _869;
    wire _874;
    wire [7:0] _863;
    wire [7:0] _861;
    wire vdd;
    wire _395;
    wire _397;
    wire [7:0] _399;
    reg [7:0] _439;
    reg [7:0] _442;
    wire [7:0] _862;
    wire [7:0] _864;
    wire _866;
    wire [111:0] _832;
    wire f_valid1;
    wire _867;
    wire _875;
    wire _948;
    wire _953;
    wire _992;
    wire _993;
    wire _997;
    wire f_fire1;
    wire [1:0] _1141;
    wire [1:0] f_winner;
    reg [2:0] _5284;
    wire [2:0] _5286;
    wire _5337;
    wire _2449;
    wire f_in_fetch;
    wire _2450;
    wire _2451;
    wire _5338;
    wire [15:0] _5347;
    wire [15:0] _5349;
    wire [15:0] _400;
    reg [15:0] _470;
    wire [1:0] _2702;
    reg [15:0] _2703;
    wire [15:0] _2701;
    wire _2704;
    wire [63:0] _827;
    wire _2699;
    wire _2697;
    wire _2698;
    wire _2700;
    wire _2705;
    wire _2710;
    wire _2718;
    wire f_viol_now;
    wire [2:0] _5355;
    wire [2:0] _5358;
    wire _5351;
    wire [2:0] _5359;
    wire _5350;
    wire [2:0] _5362;
    wire [2:0] _5364;
    wire [2:0] _401;
    reg [2:0] f_beat;
    wire _5367;
    wire [127:0] _5368;
    wire _5365;
    wire [127:0] _5369;
    wire [127:0] _402;
    reg [127:0] _424;
    wire [511:0] _434;
    wire [111:0] _435;
    wire f_valid0;
    wire _449;
    wire _466;
    wire _715;
    wire _772;
    wire _816;
    wire f_in_eval;
    wire _817;
    wire _826;
    wire f_fire0;
    wire _1227;
    wire _1228;
    wire _1323;
    wire [1:0] _5388;
    wire _5373;
    wire [1:0] _5375;
    wire _5371;
    wire [1:0] _5389;
    wire _5370;
    wire [1:0] _5392;
    wire _404;
    wire [1:0] _5394;
    wire [1:0] _5396;
    wire [1:0] _405;
    reg [1:0] _419;
    wire _1381;
    wire _407;
    wire _3503;
    wire _3505;
    wire _5398;
    wire _5408;
    wire _408;
    reg f_sweeping;
    wire _5421;
    wire _409;
    reg f_image_valid;
    wire _411;
    wire _2647;
    wire _2648;
    wire [7:0] _5445;
    wire [7:0] _412;
    reg [7:0] f_pout;
    wire _3428;
    wire [23:0] _414;
    wire [2:0] _3424;
    reg _3435;
    wire [7:0] _3499;
    wire [7:0] _5447;
    assign _1374 = _89[11:0];
    assign _1371 = _1364 < _1361;
    assign _1372 = _1346 & _1371;
    assign _1373 = _1372 ? _1361 : _1364;
    assign _1375 = _1373 < _1374;
    assign _1376 = _1375 ? _1374 : _1373;
    assign _1377 = _1357 ? _1373 : _1376;
    assign _1363 = 12'b000000000000;
    assign _1220 = 12'b111111111111;
    assign _1217 = _1215[11:0];
    assign _1214 = 13'b0000000000000;
    assign _1211 = 10'b0000000000;
    assign _1212 = { _1211,
                     _1208 };
    assign _1213 = _1204 - _1212;
    assign _1207 = 3'b000;
    always @* begin
        case (f_winner)
        0:
            _1187 <= _786;
        1:
            _1187 <= _962;
        2:
            _1187 <= _1100;
        default:
            _1187 <= _1186;
        endcase
    end
    assign _1 = _1187;
    always @(posedge _397) begin
        if (_395)
            _1208 <= _1207;
        else
            _1208 <= _1;
    end
    assign _1209 = { _1211,
                     _1208 };
    assign _1194 = 13'b1111111111111;
    assign _1193 = _1191[12:0];
    assign _1188 = 16'b0001111111111111;
    assign _1192 = _1188 < _1191;
    assign _1195 = _1192 ? _1194 : _1193;
    assign _2 = _1195;
    always @(posedge _397) begin
        if (_395)
            _1204 <= _1214;
        else
            _1204 <= _2;
    end
    assign _1210 = _1204 < _1209;
    assign _1215 = _1210 ? _1214 : _1213;
    assign _1201 = 13'b0111111111111;
    assign _1216 = _1201 < _1215;
    assign _1219 = _1216 ? _1220 : _1217;
    assign _1199 = 1'b0;
    assign _1196 = 16'b1111111111111111;
    assign _1197 = _1191 == _1196;
    assign _3 = _1197;
    always @(posedge _397) begin
        if (_395)
            _1200 <= _1199;
        else
            _1200 <= _3;
    end
    assign _1221 = _1200 ? _1220 : _1219;
    assign _4 = _1221;
    always @(posedge _397) begin
        if (_395)
            _1364 <= _1363;
        else
            _1364 <= _4;
    end
    assign _1224 = _1191[11:0];
    always @* begin
        case (f_winner)
        0:
            _1190 <= _467;
        1:
            _1190 <= _876;
        2:
            _1190 <= _1014;
        default:
            _1190 <= _1189;
        endcase
    end
    always @* begin
        case (_1190)
        0:
            _1191 <= _470;
        1:
            _1191 <= _473;
        2:
            _1191 <= _476;
        default:
            _1191 <= _476;
        endcase
    end
    assign _1222 = 16'b0000111111111111;
    assign _1223 = _1222 < _1191;
    assign _1226 = _1223 ? _1220 : _1224;
    assign _5 = _1226;
    always @(posedge _397) begin
        if (_395)
            _1361 <= _1363;
        else
            _1361 <= _5;
    end
    assign _1365 = _1361 < _1364;
    assign _1366 = _1346 & _1365;
    assign _1367 = _1366 ? _1361 : _1364;
    assign _1358 = _89[23:12];
    assign _1368 = _1358 < _1367;
    assign _1369 = _1368 ? _1358 : _1367;
    assign _1356 = 8'b00000000;
    assign _1357 = _1341 == _1356;
    assign _1370 = _1357 ? _1367 : _1369;
    assign _1354 = 8'b11111111;
    assign _1353 = _1351[7:0];
    assign _1348 = 2'b10;
    assign _1347 = 2'b01;
    assign _1336 = _1332 == _1335;
    assign _1328 = _1324 & _1327;
    assign _1337 = _1328 & _1336;
    assign _6 = _1337;
    always @(posedge _397) begin
        if (_395)
            _1346 <= _1199;
        else
            _1346 <= _6;
    end
    assign _1349 = _1346 ? _1348 : _1347;
    assign _1343 = 7'b0000000;
    assign _1350 = { _1343,
                     _1349 };
    assign _1341 = _89[31:24];
    assign _1342 = { gnd,
                     _1341 };
    assign _1351 = _1342 + _1350;
    assign _1352 = _1351[8:8];
    assign _1355 = _1352 ? _1354 : _1353;
    assign _1378 = { _1355,
                     _1370,
                     _1377 };
    assign _8 = host_cov_wdata;
    assign _1379 = _1340 ? _1378 : _8;
    assign _1392 = _1340 | f_host_cov_we;
    assign _1390 = ~ f_sweeping;
    assign _1385 = ~ _1327;
    assign _1383 = ~ _1340;
    assign _1382 = _58 & _1381;
    assign _1384 = _1382 & _1383;
    assign _1386 = _1384 & _1385;
    assign f_host_cov_we = _1386 & _1390;
    assign _1394 = ~ f_host_cov_we;
    assign _1393 = ~ _1340;
    assign _1395 = _1393 & _1394;
    assign _12 = _1335;
    always @(posedge _397) begin
        if (_395)
            _1399 <= _1356;
        else
            _1399 <= _12;
    end
    assign _14 = host_cov_addr;
    assign _1396 = _1327 ? _1335 : _14;
    assign _1400 = _1340 ? _1399 : _1396;
    assign _17 = host_rec_wdata;
    assign _2169 = _389[7:0];
    assign _2167 = 4'b0000;
    assign _2166 = _2089[3:0];
    assign _2168 = _2166 == _2167;
    assign _2170 = _2168 ? _2094 : _2169;
    assign _2164 = _389[15:8];
    assign _2162 = 4'b0001;
    assign _2161 = _2089[3:0];
    assign _2163 = _2161 == _2162;
    assign _2165 = _2163 ? _2094 : _2164;
    assign _2159 = _389[23:16];
    assign _2157 = 4'b0010;
    assign _2156 = _2089[3:0];
    assign _2158 = _2156 == _2157;
    assign _2160 = _2158 ? _2094 : _2159;
    assign _2154 = _389[31:24];
    assign _2152 = 4'b0011;
    assign _2151 = _2089[3:0];
    assign _2153 = _2151 == _2152;
    assign _2155 = _2153 ? _2094 : _2154;
    assign _2149 = _389[39:32];
    assign _2147 = 4'b0100;
    assign _2146 = _2089[3:0];
    assign _2148 = _2146 == _2147;
    assign _2150 = _2148 ? _2094 : _2149;
    assign _2144 = _389[47:40];
    assign _2142 = 4'b0101;
    assign _2141 = _2089[3:0];
    assign _2143 = _2141 == _2142;
    assign _2145 = _2143 ? _2094 : _2144;
    assign _2139 = _389[55:48];
    assign _2137 = 4'b0110;
    assign _2136 = _2089[3:0];
    assign _2138 = _2136 == _2137;
    assign _2140 = _2138 ? _2094 : _2139;
    assign _2134 = _389[63:56];
    assign _2132 = 4'b0111;
    assign _2131 = _2089[3:0];
    assign _2133 = _2131 == _2132;
    assign _2135 = _2133 ? _2094 : _2134;
    assign _2129 = _389[71:64];
    assign _2127 = 4'b1000;
    assign _2126 = _2089[3:0];
    assign _2128 = _2126 == _2127;
    assign _2130 = _2128 ? _2094 : _2129;
    assign _2124 = _389[79:72];
    assign _2122 = 4'b1001;
    assign _2121 = _2089[3:0];
    assign _2123 = _2121 == _2122;
    assign _2125 = _2123 ? _2094 : _2124;
    assign _2119 = _389[87:80];
    assign _2117 = 4'b1010;
    assign _2116 = _2089[3:0];
    assign _2118 = _2116 == _2117;
    assign _2120 = _2118 ? _2094 : _2119;
    assign _2114 = _389[95:88];
    assign _2112 = 4'b1011;
    assign _2111 = _2089[3:0];
    assign _2113 = _2111 == _2112;
    assign _2115 = _2113 ? _2094 : _2114;
    assign _2109 = _389[103:96];
    assign _2107 = 4'b1100;
    assign _2106 = _2089[3:0];
    assign _2108 = _2106 == _2107;
    assign _2110 = _2108 ? _2094 : _2109;
    assign _2104 = _389[111:104];
    assign _2102 = 4'b1101;
    assign _2101 = _2089[3:0];
    assign _2103 = _2101 == _2102;
    assign _2105 = _2103 ? _2094 : _2104;
    assign _2099 = _389[119:112];
    assign _2097 = 4'b1110;
    assign _2096 = _2089[3:0];
    assign _2098 = _2096 == _2097;
    assign _2100 = _2098 ? _2094 : _2099;
    assign _19 = host_pkt_wdata;
    assign _1418 = _1414 ? _19 : _1417;
    assign _20 = _1418;
    always @(posedge _397) begin
        if (_395)
            _1417 <= _1356;
        else
            _1417 <= _20;
    end
    assign _1758 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _21 = _1758;
    always @(posedge _397) begin
        if (_395)
            f_pkt_wd1 <= _1356;
        else
            f_pkt_wd1 <= _21;
    end
    assign _2079 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _22 = _2079;
    always @(posedge _397) begin
        if (_395)
            f_pkt_wd0 <= _1356;
        else
            f_pkt_wd0 <= _22;
    end
    always @* begin
        case (_1708)
        0:
            _2094 <= f_pkt_wd0;
        1:
            _2094 <= f_pkt_wd1;
        2:
            _2094 <= _1417;
        default:
            _2094 <= _1417;
        endcase
    end
    assign _2093 = _389[127:120];
    assign _2091 = 4'b1111;
    assign _2090 = _2089[3:0];
    assign _2092 = _2090 == _2091;
    assign _2095 = _2092 ? _2094 : _2093;
    assign _2171 = { _2095,
                     _2100,
                     _2105,
                     _2110,
                     _2115,
                     _2120,
                     _2125,
                     _2130,
                     _2135,
                     _2140,
                     _2145,
                     _2150,
                     _2155,
                     _2160,
                     _2165,
                     _2170 };
    assign _2172 = f_store_we ? _17 : _2171;
    assign _2173 = f_store_we | f_rmw_go;
    assign _2227 = f_pkt_g0 | f_pkt_g1;
    assign _2238 = _2227 | f_pkt_gh;
    assign _2174 = f_fetch_rd | f_sweeping;
    assign _2239 = _2174 | _2238;
    assign _2254 = f_beat[1:0];
    assign _2255 = { _1331,
                     _2254 };
    assign _2252 = f_sw_cnt[11:4];
    assign _27 = host_rec_waddr;
    assign _2247 = _2246[11:4];
    assign _2248 = f_store_we ? _27 : _2247;
    assign _2253 = f_sweeping ? _2252 : _2248;
    assign _2256 = f_fetch_rd ? _2255 : _2253;
    assign _2257 = { _1716,
                     _2037 };
    assign _2284 = _2260 ? _2283 : _2263;
    assign _31 = _2284;
    always @(posedge _397) begin
        if (_395)
            _2263 <= _1356;
        else
            _2263 <= _31;
    end
    assign _2321 = 3'b001;
    assign _2322 = _2320 ? _2321 : _2311;
    assign _2309 = 3'b100;
    assign _2308 = 3'b010;
    assign _2310 = f_lane0_out ? _2309 : _2308;
    assign _2311 = _2304 ? _2310 : _2307;
    assign _2323 = _1939 ? _2322 : _2311;
    assign _2325 = _2289 ? _1207 : _2323;
    assign _2327 = _2287 ? _1207 : _2325;
    assign _34 = _2327;
    always @(posedge _397) begin
        if (_395)
            _2307 <= _1207;
        else
            _2307 <= _34;
    end
    assign _2372 = { _745,
                     _748,
                     _751,
                     _754,
                     gnd,
                     _2307 };
    assign _2365 = _2363 ? _2321 : _2354;
    assign _2353 = f_lane1_out ? _2309 : _2308;
    assign _2354 = _2347 ? _2353 : _2350;
    assign _2366 = _1602 ? _2365 : _2354;
    assign _2368 = _2332 ? _1207 : _2366;
    assign _2370 = _2330 ? _1207 : _2368;
    assign _35 = _2370;
    always @(posedge _397) begin
        if (_395)
            _2350 <= _1207;
        else
            _2350 <= _35;
    end
    assign _2371 = { _759,
                     _762,
                     _765,
                     _768,
                     gnd,
                     _2350 };
    assign _2373 = { _2371,
                     _2372 };
    assign _2401 = 8'b00000001;
    assign _2402 = _2396 + _2401;
    assign _2398 = _2396 == _1354;
    assign _2399 = ~ _2398;
    assign _2390 = ~ _1978;
    assign _2387 = _2013 == _1207;
    assign _2388 = ~ _2387;
    assign _2384 = _1760 | _745;
    assign _2381 = ~ _1980;
    assign _2382 = _2287 & _2381;
    assign _2383 = _2382 & _368;
    assign _2385 = _2383 & _2384;
    assign _2389 = _2385 & _2388;
    assign _2391 = _2389 & _2390;
    assign _2380 = _2376 & _2379;
    assign _2392 = _2380 | _2391;
    assign _2393 = _2392 | _72;
    assign _2400 = _2393 & _2399;
    assign _2403 = _2400 ? _2402 : _2396;
    assign _2405 = _42 ? _1356 : _2403;
    assign _37 = _2405;
    always @(posedge _397) begin
        if (_395)
            _2396 <= _1356;
        else
            _2396 <= _37;
    end
    assign _2441 = _2435 + _2401;
    assign _2437 = _2435 == _1354;
    assign _2438 = ~ _2437;
    assign _2429 = ~ _1641;
    assign _2426 = _1676 == _1207;
    assign _2427 = ~ _2426;
    assign _2423 = _1420 | _759;
    assign _2420 = ~ _1643;
    assign _2421 = _2330 & _2420;
    assign _2422 = _2421 & _314;
    assign _2424 = _2422 & _2423;
    assign _2428 = _2424 & _2427;
    assign _2430 = _2428 & _2429;
    assign _2379 = _372 ? _2378 : _733;
    assign _2418 = _2415 & _2379;
    assign _2419 = _2417 | _2418;
    assign _2431 = _2419 | _2430;
    assign _2432 = _2431 | _71;
    assign _2439 = _2432 & _2438;
    assign _2442 = _2439 ? _2441 : _2435;
    assign _2444 = _42 ? _1356 : _2442;
    assign _38 = _2444;
    always @(posedge _397) begin
        if (_395)
            _2435 <= _1356;
        else
            _2435 <= _38;
    end
    assign _2484 = _2478 + _2401;
    assign _2480 = _2478 == _1354;
    assign _2481 = ~ _2480;
    assign _2474 = _2471 & _733;
    assign _2475 = _2473 | _2474;
    assign _2482 = _2475 & _2481;
    assign _2485 = _2482 ? _2484 : _2478;
    assign _2487 = _42 ? _1356 : _2485;
    assign _39 = _2487;
    always @(posedge _397) begin
        if (_395)
            _2478 <= _1356;
        else
            _2478 <= _39;
    end
    assign _2499 = _2493 + _2401;
    assign _2495 = _2493 == _1354;
    assign _2496 = ~ _2495;
    assign _2497 = _2490 & _2496;
    assign _2500 = _2497 ? _2499 : _2493;
    assign _2502 = _42 ? _1356 : _2500;
    assign _40 = _2502;
    always @(posedge _397) begin
        if (_395)
            _2493 <= _1356;
        else
            _2493 <= _40;
    end
    assign _2515 = _2509 + _2401;
    assign _2511 = _2509 == _1354;
    assign _2512 = ~ _2511;
    assign _2513 = _2506 & _2512;
    assign _2516 = _2513 ? _2515 : _2509;
    assign _42 = host_drop_clear;
    assign _2518 = _42 ? _1356 : _2516;
    assign _43 = _2518;
    always @(posedge _397) begin
        if (_395)
            _2509 <= _1356;
        else
            _2509 <= _43;
    end
    assign _2519 = { _2509,
                     _2493,
                     _2478,
                     _2435,
                     _2396 };
    assign _2570 = 1'b1;
    assign _2532 = _2451 & _2531;
    assign _2566 = _2532 & _2565;
    assign _2571 = _2566 ? _2570 : _2569;
    assign _2573 = _60 ? _1199 : _2571;
    assign _45 = _2573;
    always @(posedge _397) begin
        if (_395)
            _2569 <= _1199;
        else
            _2569 <= _45;
    end
    assign _2577 = { _2210,
                     _2184 };
    assign _2638 = _2634 ? _2626 : _2637;
    assign _2640 = _60 ? _1207 : _2638;
    assign _50 = _2640;
    always @(posedge _397) begin
        if (_395)
            _2637 <= _1207;
        else
            _2637 <= _50;
    end
    assign _2633 = ~ _2632;
    assign _2623 = _2580 ? _2321 : _2308;
    assign _2619 = 3'b011;
    assign _2620 = _2593 ? _2619 : _2309;
    assign _2624 = _2588 ? _2623 : _2620;
    assign _2615 = 3'b101;
    assign _2614 = 3'b110;
    assign _2616 = _2607 ? _2615 : _2614;
    assign _2613 = 3'b111;
    assign _2617 = _2609 ? _2616 : _2613;
    assign _2625 = _2603 ? _2624 : _2617;
    assign _2608 = _172 & _372;
    assign _2604 = _297 | _58;
    assign _2605 = _2604 | _56;
    assign _2606 = _2605 | _248;
    assign _2607 = f_sweeping & _2606;
    assign _2609 = _2607 | _2608;
    assign _2610 = _2609 | _1410;
    assign _2599 = f_image_valid & _2598;
    assign _2600 = ~ _2599;
    assign _2601 = _411 & _2600;
    assign _2591 = _53[1:1];
    assign _2592 = _2591 & _2210;
    assign _53 = host_lane_we;
    assign _2589 = _53[0:0];
    assign _2590 = _2589 & _2184;
    assign _2593 = _2590 | _2592;
    assign _2602 = _2593 | _2601;
    assign _54 = _1327;
    always @(posedge _397) begin
        if (_395)
            _1340 <= _1199;
        else
            _1340 <= _54;
    end
    assign _2585 = _1327 | _1340;
    assign _2584 = _58 & _1381;
    assign _2586 = _2584 & _2585;
    assign _2582 = ~ _1381;
    assign _56 = host_cov_re;
    assign _58 = host_cov_we;
    assign _2581 = _58 | _56;
    assign _2583 = _2581 & _2582;
    assign _2587 = _2583 | _2586;
    assign _2579 = ~ _1381;
    assign _2578 = _297 | _294;
    assign _2580 = _2578 & _2579;
    assign _2588 = _2580 | _2587;
    assign _2603 = _2588 | _2602;
    assign _2611 = _2603 | _2610;
    assign _2626 = _2611 ? _2625 : _1207;
    assign _2628 = _2626 == _1207;
    assign _2629 = ~ _2628;
    assign _2634 = _2629 & _2633;
    assign _2642 = _2634 ? _2570 : _2632;
    assign _60 = host_err_clear;
    assign _2644 = _60 ? _1199 : _2642;
    assign _61 = _2644;
    always @(posedge _397) begin
        if (_395)
            _2632 <= _1199;
        else
            _2632 <= _61;
    end
    assign _63 = _1332;
    always @(posedge _397) begin
        if (_395)
            _1335 <= _1356;
        else
            _1335 <= _63;
    end
    assign _1332 = { _1331,
                     f_winner };
    assign _2504 = _1332 == _1335;
    assign _2505 = ~ _2504;
    assign _2645 = ~ _1327;
    assign _2646 = _1324 & _2645;
    assign _64 = _2646;
    always @(posedge _397) begin
        if (_395)
            _1327 <= _1199;
        else
            _1327 <= _64;
    end
    assign _66 = host_cover_en;
    assign _1324 = _1323 & _66;
    assign _2503 = _1324 & _1327;
    assign _2506 = _2503 & _2505;
    assign _2653 = _2506 ? _2570 : _2651;
    assign _2655 = _2648 ? _1199 : _2653;
    assign _67 = _2655;
    always @(posedge _397) begin
        if (_395)
            _2651 <= _1199;
        else
            _2651 <= _67;
    end
    assign _2490 = _103 & _2489;
    assign _2660 = _2490 ? _2570 : _2658;
    assign _2662 = _2648 ? _1199 : _2660;
    assign _69 = _2662;
    always @(posedge _397) begin
        if (_395)
            _2658 <= _1199;
        else
            _2658 <= _69;
    end
    assign _2663 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _2663;
    assign _71 = f_pkt_drop1;
    assign _2665 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _2665;
    assign _72 = f_pkt_drop0;
    assign _2672 = _72 | _71;
    assign _2670 = _373 & _2378;
    assign _2472 = ~ _2471;
    assign _2465 = _2447 & f_eng_push;
    assign _2473 = _2465 & _2472;
    assign _2416 = ~ _2415;
    assign _2412 = _2408 & _2411;
    assign _2417 = _2412 & _2416;
    assign _2667 = _2417 | _2473;
    assign _73 = _2667;
    assign _2668 = f_rx_push & _733;
    assign _2669 = _2668 | _73;
    assign _2671 = _2669 | _2670;
    assign _2673 = _2671 | _2672;
    assign _2678 = _2673 ? _2570 : _2676;
    assign _2680 = _2648 ? _1199 : _2678;
    assign _74 = _2680;
    always @(posedge _397) begin
        if (_395)
            _2676 <= _1199;
        else
            _2676 <= _74;
    end
    assign _2684 = _827[61:61];
    assign _2685 = _2450 & _2684;
    assign _2690 = _2685 ? _2570 : _2688;
    assign _78 = host_irq_ack;
    assign _2692 = _78 ? _1199 : _2690;
    assign _2694 = _2648 ? _1199 : _2692;
    assign _79 = _2694;
    always @(posedge _397) begin
        if (_395)
            _2688 <= _1199;
        else
            _2688 <= _79;
    end
    assign _2723 = f_policy == _2722;
    assign _2725 = _2723 ? _2570 : _2683;
    assign _2721 = f_policy == _3346;
    assign _2727 = _2721 ? _2570 : _2725;
    assign _2728 = f_viol_now ? _2727 : _2683;
    assign _2729 = _1323 ? _2683 : _2728;
    assign _2696 = _419 == _1348;
    assign _2730 = _2696 ? _2729 : _2683;
    assign _2732 = _2648 ? _1199 : _2730;
    assign _80 = _2732;
    always @(posedge _397) begin
        if (_395)
            _2683 <= _1199;
        else
            _2683 <= _80;
    end
    assign _2747 = ~ _2746;
    assign _82 = host_tx_wm;
    assign _2740 = { gnd,
                     _82 };
    assign _2741 = _2740 < _374;
    assign _2742 = ~ _2741;
    assign _84 = host_tx_wm_en;
    assign _2743 = _84 & _2742;
    assign _2735 = 5'b00001;
    assign _2733 = 5'b00000;
    assign _86 = host_rx_wm;
    assign _2734 = _86 == _2733;
    assign _2736 = _2734 ? _2735 : _86;
    assign _2737 = { gnd,
                     _2736 };
    assign _2738 = _170 < _2737;
    assign _2739 = ~ _2738;
    assign _2744 = _2739 | _2743;
    assign _2748 = _2744 | _2747;
    assign _2749 = _2748 | _2683;
    assign _2750 = _2749 | _2688;
    assign _89 = ram_cov_rdata;
    assign _2753 = 32'b00000000000000000000000000000000;
    assign _2751 = ~ f_sweeping;
    assign _2752 = _1381 & _2751;
    assign _2754 = _2752 ? _89 : _2753;
    assign _3128 = _2759 == _2613;
    assign _3129 = _2756 & _3128;
    assign _3126 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _397) begin
        if (_395)
            _3130 <= _3126;
        else
            if (_3129)
                _3130 <= _102;
    end
    assign _3122 = _2759 == _2614;
    assign _3123 = _2756 & _3122;
    always @(posedge _397) begin
        if (_395)
            _3124 <= _3126;
        else
            if (_3123)
                _3124 <= _102;
    end
    assign _3116 = _2759 == _2615;
    assign _3117 = _2756 & _3116;
    always @(posedge _397) begin
        if (_395)
            _3118 <= _3126;
        else
            if (_3117)
                _3118 <= _102;
    end
    assign _3110 = _2759 == _2309;
    assign _3111 = _2756 & _3110;
    always @(posedge _397) begin
        if (_395)
            _3112 <= _3126;
        else
            if (_3111)
                _3112 <= _102;
    end
    assign _3104 = _2759 == _2619;
    assign _3105 = _2756 & _3104;
    always @(posedge _397) begin
        if (_395)
            _3106 <= _3126;
        else
            if (_3105)
                _3106 <= _102;
    end
    assign _3098 = _2759 == _2308;
    assign _3099 = _2756 & _3098;
    always @(posedge _397) begin
        if (_395)
            _3100 <= _3126;
        else
            if (_3099)
                _3100 <= _102;
    end
    assign _3092 = _2759 == _2321;
    assign _3093 = _2756 & _3092;
    always @(posedge _397) begin
        if (_395)
            _3094 <= _3126;
        else
            if (_3093)
                _3094 <= _102;
    end
    assign _2761 = _2759 + _2321;
    assign _2762 = _2756 ? _2761 : _2759;
    assign _92 = _2762;
    always @(posedge _397) begin
        if (_395)
            _2759 <= _1207;
        else
            _2759 <= _92;
    end
    assign _3086 = _2759 == _1207;
    assign _3087 = _2756 & _3086;
    assign _3053 = _2944 - _3049;
    assign _2770 = 29'b11111111111111111111111111111;
    assign _2769 = 29'b00000000000000000000000000000;
    assign _2772 = 29'b00000000000000000000000000001;
    assign _2773 = ts_hi_m1 + _2772;
    assign _2766 = ts_reg[2:0];
    assign _2768 = _2766 == _2613;
    assign _2774 = _2768 ? _2773 : ts_hi_m1;
    assign _93 = _2774;
    always @(posedge _397) begin
        if (_395)
            ts_hi_m1 <= _2770;
        else
            ts_hi_m1 <= _93;
    end
    assign _3051 = ts_reg[31:3];
    assign _2792 = _2779 + _2321;
    assign _2788 = _2779 == _2613;
    assign _2789 = ~ _2788;
    assign _2786 = _820[0:0];
    assign _2790 = _2786 & _2789;
    assign _2793 = _2790 ? _2792 : _2779;
    assign _2783 = _820[0:0];
    assign _2784 = ~ _2783;
    assign _2781 = _455[0:0];
    assign _2780 = f_chg_now[0:0];
    assign _2782 = _2780 & _2781;
    assign _2785 = _2782 & _2784;
    assign _2795 = _2785 ? _2321 : _2793;
    assign _2776 = _419 == _1347;
    assign _2796 = _2776 ? _2795 : _2779;
    assign _94 = _2796;
    always @(posedge _397) begin
        if (_395)
            _2779 <= _1207;
        else
            _2779 <= _94;
    end
    assign _3042 = _820[0:0];
    assign _3044 = _3042 ? _2779 : _1207;
    assign _2813 = _2800 + _2321;
    assign _2809 = _2800 == _2613;
    assign _2810 = ~ _2809;
    assign _2807 = _820[1:1];
    assign _2811 = _2807 & _2810;
    assign _2814 = _2811 ? _2813 : _2800;
    assign _2804 = _820[1:1];
    assign _2805 = ~ _2804;
    assign _2802 = _455[1:1];
    assign _2801 = f_chg_now[1:1];
    assign _2803 = _2801 & _2802;
    assign _2806 = _2803 & _2805;
    assign _2816 = _2806 ? _2321 : _2814;
    assign _2797 = _419 == _1347;
    assign _2817 = _2797 ? _2816 : _2800;
    assign _95 = _2817;
    always @(posedge _397) begin
        if (_395)
            _2800 <= _1207;
        else
            _2800 <= _95;
    end
    assign _3039 = _820[1:1];
    assign _3041 = _3039 ? _2800 : _1207;
    assign _3045 = _3001 ? _3044 : _3041;
    assign _2834 = _2821 + _2321;
    assign _2830 = _2821 == _2613;
    assign _2831 = ~ _2830;
    assign _2828 = _820[2:2];
    assign _2832 = _2828 & _2831;
    assign _2835 = _2832 ? _2834 : _2821;
    assign _2825 = _820[2:2];
    assign _2826 = ~ _2825;
    assign _2823 = _455[2:2];
    assign _2822 = f_chg_now[2:2];
    assign _2824 = _2822 & _2823;
    assign _2827 = _2824 & _2826;
    assign _2837 = _2827 ? _2321 : _2835;
    assign _2818 = _419 == _1347;
    assign _2838 = _2818 ? _2837 : _2821;
    assign _96 = _2838;
    always @(posedge _397) begin
        if (_395)
            _2821 <= _1207;
        else
            _2821 <= _96;
    end
    assign _3035 = _820[2:2];
    assign _3037 = _3035 ? _2821 : _1207;
    assign _2855 = _2842 + _2321;
    assign _2851 = _2842 == _2613;
    assign _2852 = ~ _2851;
    assign _2849 = _820[3:3];
    assign _2853 = _2849 & _2852;
    assign _2856 = _2853 ? _2855 : _2842;
    assign _2846 = _820[3:3];
    assign _2847 = ~ _2846;
    assign _2844 = _455[3:3];
    assign _2843 = f_chg_now[3:3];
    assign _2845 = _2843 & _2844;
    assign _2848 = _2845 & _2847;
    assign _2858 = _2848 ? _2321 : _2856;
    assign _2839 = _419 == _1347;
    assign _2859 = _2839 ? _2858 : _2842;
    assign _97 = _2859;
    always @(posedge _397) begin
        if (_395)
            _2842 <= _1207;
        else
            _2842 <= _97;
    end
    assign _3032 = _820[3:3];
    assign _3034 = _3032 ? _2842 : _1207;
    assign _3038 = _3004 ? _3037 : _3034;
    assign _3046 = _3003 ? _3045 : _3038;
    assign _2876 = _2863 + _2321;
    assign _2872 = _2863 == _2613;
    assign _2873 = ~ _2872;
    assign _2870 = _820[4:4];
    assign _2874 = _2870 & _2873;
    assign _2877 = _2874 ? _2876 : _2863;
    assign _2867 = _820[4:4];
    assign _2868 = ~ _2867;
    assign _2865 = _455[4:4];
    assign _2864 = f_chg_now[4:4];
    assign _2866 = _2864 & _2865;
    assign _2869 = _2866 & _2868;
    assign _2879 = _2869 ? _2321 : _2877;
    assign _2860 = _419 == _1347;
    assign _2880 = _2860 ? _2879 : _2863;
    assign _98 = _2880;
    always @(posedge _397) begin
        if (_395)
            _2863 <= _1207;
        else
            _2863 <= _98;
    end
    assign _3027 = _820[4:4];
    assign _3029 = _3027 ? _2863 : _1207;
    assign _2897 = _2884 + _2321;
    assign _2893 = _2884 == _2613;
    assign _2894 = ~ _2893;
    assign _2891 = _820[5:5];
    assign _2895 = _2891 & _2894;
    assign _2898 = _2895 ? _2897 : _2884;
    assign _2888 = _820[5:5];
    assign _2889 = ~ _2888;
    assign _2886 = _455[5:5];
    assign _2885 = f_chg_now[5:5];
    assign _2887 = _2885 & _2886;
    assign _2890 = _2887 & _2889;
    assign _2900 = _2890 ? _2321 : _2898;
    assign _2881 = _419 == _1347;
    assign _2901 = _2881 ? _2900 : _2884;
    assign _99 = _2901;
    always @(posedge _397) begin
        if (_395)
            _2884 <= _1207;
        else
            _2884 <= _99;
    end
    assign _3024 = _820[5:5];
    assign _3026 = _3024 ? _2884 : _1207;
    assign _3030 = _3008 ? _3029 : _3026;
    assign _2918 = _2905 + _2321;
    assign _2914 = _2905 == _2613;
    assign _2915 = ~ _2914;
    assign _2912 = _820[6:6];
    assign _2916 = _2912 & _2915;
    assign _2919 = _2916 ? _2918 : _2905;
    assign _2909 = _820[6:6];
    assign _2910 = ~ _2909;
    assign _2907 = _455[6:6];
    assign _2906 = f_chg_now[6:6];
    assign _2908 = _2906 & _2907;
    assign _2911 = _2908 & _2910;
    assign _2921 = _2911 ? _2321 : _2919;
    assign _2902 = _419 == _1347;
    assign _2922 = _2902 ? _2921 : _2905;
    assign _100 = _2922;
    always @(posedge _397) begin
        if (_395)
            _2905 <= _1207;
        else
            _2905 <= _100;
    end
    assign _3020 = _820[6:6];
    assign _3022 = _3020 ? _2905 : _1207;
    assign _2939 = _2926 + _2321;
    assign _2935 = _2926 == _2613;
    assign _2936 = ~ _2935;
    assign _2933 = _820[7:7];
    assign _2937 = _2933 & _2936;
    assign _2940 = _2937 ? _2939 : _2926;
    assign _2930 = _820[7:7];
    assign _2931 = ~ _2930;
    assign _2928 = _455[7:7];
    assign _2927 = f_chg_now[7:7];
    assign _2929 = _2927 & _2928;
    assign _2932 = _2929 & _2931;
    assign _2942 = _2932 ? _2321 : _2940;
    assign _2923 = _419 == _1347;
    assign _2943 = _2923 ? _2942 : _2926;
    assign _101 = _2943;
    always @(posedge _397) begin
        if (_395)
            _2926 <= _1207;
        else
            _2926 <= _101;
    end
    assign _3017 = _820[7:7];
    assign _3019 = _3017 ? _2926 : _1207;
    assign _3023 = _3011 ? _3022 : _3019;
    assign _3031 = _3010 ? _3030 : _3023;
    assign _3047 = _3007 ? _3046 : _3031;
    assign _3012 = _850[7:7];
    assign _3011 = _850[6:6];
    assign _3013 = _3011 | _3012;
    assign _3009 = _850[5:5];
    assign _3008 = _850[4:4];
    assign _3010 = _3008 | _3009;
    assign _3014 = _3010 | _3013;
    assign _3005 = _850[3:3];
    assign _3004 = _850[2:2];
    assign _3006 = _3004 | _3005;
    assign _3002 = _850[1:1];
    assign _3001 = _850[0:0];
    assign _3003 = _3001 | _3002;
    assign _3007 = _3003 | _3006;
    assign _3015 = _3007 | _3014;
    assign _3048 = _3015 ? _3047 : _1207;
    assign _2990 = f_watch[0:0];
    assign _2989 = _455[0:0];
    assign _2991 = _2989 & _2990;
    assign _2993 = _2991 ? _675 : _1207;
    assign _2985 = f_watch[1:1];
    assign _2984 = _455[1:1];
    assign _2986 = _2984 & _2985;
    assign _2988 = _2986 ? _654 : _1207;
    assign _2994 = _2988 < _2993;
    assign _2995 = _2994 ? _2993 : _2988;
    assign _2978 = f_watch[2:2];
    assign _2977 = _455[2:2];
    assign _2979 = _2977 & _2978;
    assign _2981 = _2979 ? _631 : _1207;
    assign _2973 = f_watch[3:3];
    assign _2972 = _455[3:3];
    assign _2974 = _2972 & _2973;
    assign _2976 = _2974 ? _610 : _1207;
    assign _2982 = _2976 < _2981;
    assign _2983 = _2982 ? _2981 : _2976;
    assign _2996 = _2983 < _2995;
    assign _2997 = _2996 ? _2995 : _2983;
    assign _2964 = f_watch[4:4];
    assign _2963 = _455[4:4];
    assign _2965 = _2963 & _2964;
    assign _2967 = _2965 ? _585 : _1207;
    assign _2959 = f_watch[5:5];
    assign _2958 = _455[5:5];
    assign _2960 = _2958 & _2959;
    assign _2962 = _2960 ? _564 : _1207;
    assign _2968 = _2962 < _2967;
    assign _2969 = _2968 ? _2967 : _2962;
    assign _2952 = f_watch[6:6];
    assign _2951 = _455[6:6];
    assign _2953 = _2951 & _2952;
    assign _2955 = _2953 ? _541 : _1207;
    assign _2947 = f_watch[7:7];
    assign _2946 = _455[7:7];
    assign _2948 = _2946 & _2947;
    assign _2950 = _2948 ? _520 : _1207;
    assign _2956 = _2950 < _2955;
    assign _2957 = _2956 ? _2955 : _2950;
    assign _2970 = _2957 < _2969;
    assign _2971 = _2970 ? _2969 : _2957;
    assign _2998 = _2971 < _2997;
    assign _2999 = _2998 ? _2997 : _2971;
    assign _3000 = f_unexp_now ? _2999 : _1207;
    assign _3049 = f_amb_now ? _3048 : _3000;
    assign _2944 = ts_reg[2:0];
    assign _3050 = _2944 < _3049;
    assign _3052 = _3050 ? ts_hi_m1 : _3051;
    assign _3054 = { _3052,
                     _3053 };
    assign _3058 = { _3054,
                     _1331,
                     _3057,
                     _442 };
    always @(posedge _397) begin
        if (_395)
            _3061 <= _3126;
        else
            _3061 <= _3058;
    end
    assign _102 = _3061;
    always @(posedge _397) begin
        if (_395)
            _3088 <= _3126;
        else
            if (_3087)
                _3088 <= _102;
    end
    assign _3081 = _3079 + _2321;
    assign _3071 = _104 + _2162;
    assign _3069 = _104 - _2162;
    assign _3072 = _2756 ? _3071 : _3069;
    assign _2489 = _104 == _2127;
    assign _2755 = ~ _2489;
    always @(posedge _397) begin
        if (_395)
            _3064 <= _1199;
        else
            _3064 <= f_viol_now;
    end
    assign _103 = _3064;
    assign _2756 = _103 & _2755;
    assign _3067 = _2756 ^ _3066;
    assign _3073 = _3067 ? _3072 : _104;
    always @(posedge _397) begin
        if (_395)
            _3076 <= _2167;
        else
            _3076 <= _3073;
    end
    assign _104 = _3076;
    assign _2746 = _104 == _2167;
    assign _3065 = ~ _2746;
    assign _106 = host_vlog_pop;
    assign _3066 = _106 & _3065;
    assign _3082 = _3066 ? _3081 : _3079;
    assign _107 = _3082;
    always @(posedge _397) begin
        if (_395)
            _3079 <= _1207;
        else
            _3079 <= _107;
    end
    always @* begin
        case (_3079)
        0:
            _3131 <= _3088;
        1:
            _3131 <= _3094;
        2:
            _3131 <= _3100;
        3:
            _3131 <= _3106;
        4:
            _3131 <= _3112;
        5:
            _3131 <= _3118;
        6:
            _3131 <= _3124;
        default:
            _3131 <= _3130;
        endcase
    end
    assign _3338 = 5'b11111;
    assign _3339 = _3138 == _3338;
    assign _3340 = _3135 & _3339;
    always @(posedge _397) begin
        if (_395)
            _3341 <= _1356;
        else
            if (_3340)
                _3341 <= _201;
    end
    assign _3332 = 5'b11110;
    assign _3333 = _3138 == _3332;
    assign _3334 = _3135 & _3333;
    always @(posedge _397) begin
        if (_395)
            _3335 <= _1356;
        else
            if (_3334)
                _3335 <= _201;
    end
    assign _3326 = 5'b11101;
    assign _3327 = _3138 == _3326;
    assign _3328 = _3135 & _3327;
    always @(posedge _397) begin
        if (_395)
            _3329 <= _1356;
        else
            if (_3328)
                _3329 <= _201;
    end
    assign _3320 = 5'b11100;
    assign _3321 = _3138 == _3320;
    assign _3322 = _3135 & _3321;
    always @(posedge _397) begin
        if (_395)
            _3323 <= _1356;
        else
            if (_3322)
                _3323 <= _201;
    end
    assign _3314 = 5'b11011;
    assign _3315 = _3138 == _3314;
    assign _3316 = _3135 & _3315;
    always @(posedge _397) begin
        if (_395)
            _3317 <= _1356;
        else
            if (_3316)
                _3317 <= _201;
    end
    assign _3308 = 5'b11010;
    assign _3309 = _3138 == _3308;
    assign _3310 = _3135 & _3309;
    always @(posedge _397) begin
        if (_395)
            _3311 <= _1356;
        else
            if (_3310)
                _3311 <= _201;
    end
    assign _3302 = 5'b11001;
    assign _3303 = _3138 == _3302;
    assign _3304 = _3135 & _3303;
    always @(posedge _397) begin
        if (_395)
            _3305 <= _1356;
        else
            if (_3304)
                _3305 <= _201;
    end
    assign _3296 = 5'b11000;
    assign _3297 = _3138 == _3296;
    assign _3298 = _3135 & _3297;
    always @(posedge _397) begin
        if (_395)
            _3299 <= _1356;
        else
            if (_3298)
                _3299 <= _201;
    end
    assign _3290 = 5'b10111;
    assign _3291 = _3138 == _3290;
    assign _3292 = _3135 & _3291;
    always @(posedge _397) begin
        if (_395)
            _3293 <= _1356;
        else
            if (_3292)
                _3293 <= _201;
    end
    assign _3284 = 5'b10110;
    assign _3285 = _3138 == _3284;
    assign _3286 = _3135 & _3285;
    always @(posedge _397) begin
        if (_395)
            _3287 <= _1356;
        else
            if (_3286)
                _3287 <= _201;
    end
    assign _3278 = 5'b10101;
    assign _3279 = _3138 == _3278;
    assign _3280 = _3135 & _3279;
    always @(posedge _397) begin
        if (_395)
            _3281 <= _1356;
        else
            if (_3280)
                _3281 <= _201;
    end
    assign _3272 = 5'b10100;
    assign _3273 = _3138 == _3272;
    assign _3274 = _3135 & _3273;
    always @(posedge _397) begin
        if (_395)
            _3275 <= _1356;
        else
            if (_3274)
                _3275 <= _201;
    end
    assign _3266 = 5'b10011;
    assign _3267 = _3138 == _3266;
    assign _3268 = _3135 & _3267;
    always @(posedge _397) begin
        if (_395)
            _3269 <= _1356;
        else
            if (_3268)
                _3269 <= _201;
    end
    assign _3260 = 5'b10010;
    assign _3261 = _3138 == _3260;
    assign _3262 = _3135 & _3261;
    always @(posedge _397) begin
        if (_395)
            _3263 <= _1356;
        else
            if (_3262)
                _3263 <= _201;
    end
    assign _3254 = 5'b10001;
    assign _3255 = _3138 == _3254;
    assign _3256 = _3135 & _3255;
    always @(posedge _397) begin
        if (_395)
            _3257 <= _1356;
        else
            if (_3256)
                _3257 <= _201;
    end
    assign _3248 = 5'b10000;
    assign _3249 = _3138 == _3248;
    assign _3250 = _3135 & _3249;
    always @(posedge _397) begin
        if (_395)
            _3251 <= _1356;
        else
            if (_3250)
                _3251 <= _201;
    end
    assign _3242 = 5'b01111;
    assign _3243 = _3138 == _3242;
    assign _3244 = _3135 & _3243;
    always @(posedge _397) begin
        if (_395)
            _3245 <= _1356;
        else
            if (_3244)
                _3245 <= _201;
    end
    assign _3236 = 5'b01110;
    assign _3237 = _3138 == _3236;
    assign _3238 = _3135 & _3237;
    always @(posedge _397) begin
        if (_395)
            _3239 <= _1356;
        else
            if (_3238)
                _3239 <= _201;
    end
    assign _3230 = 5'b01101;
    assign _3231 = _3138 == _3230;
    assign _3232 = _3135 & _3231;
    always @(posedge _397) begin
        if (_395)
            _3233 <= _1356;
        else
            if (_3232)
                _3233 <= _201;
    end
    assign _3224 = 5'b01100;
    assign _3225 = _3138 == _3224;
    assign _3226 = _3135 & _3225;
    always @(posedge _397) begin
        if (_395)
            _3227 <= _1356;
        else
            if (_3226)
                _3227 <= _201;
    end
    assign _3218 = 5'b01011;
    assign _3219 = _3138 == _3218;
    assign _3220 = _3135 & _3219;
    always @(posedge _397) begin
        if (_395)
            _3221 <= _1356;
        else
            if (_3220)
                _3221 <= _201;
    end
    assign _3212 = 5'b01010;
    assign _3213 = _3138 == _3212;
    assign _3214 = _3135 & _3213;
    always @(posedge _397) begin
        if (_395)
            _3215 <= _1356;
        else
            if (_3214)
                _3215 <= _201;
    end
    assign _3206 = 5'b01001;
    assign _3207 = _3138 == _3206;
    assign _3208 = _3135 & _3207;
    always @(posedge _397) begin
        if (_395)
            _3209 <= _1356;
        else
            if (_3208)
                _3209 <= _201;
    end
    assign _3200 = 5'b01000;
    assign _3201 = _3138 == _3200;
    assign _3202 = _3135 & _3201;
    always @(posedge _397) begin
        if (_395)
            _3203 <= _1356;
        else
            if (_3202)
                _3203 <= _201;
    end
    assign _3194 = 5'b00111;
    assign _3195 = _3138 == _3194;
    assign _3196 = _3135 & _3195;
    always @(posedge _397) begin
        if (_395)
            _3197 <= _1356;
        else
            if (_3196)
                _3197 <= _201;
    end
    assign _3188 = 5'b00110;
    assign _3189 = _3138 == _3188;
    assign _3190 = _3135 & _3189;
    always @(posedge _397) begin
        if (_395)
            _3191 <= _1356;
        else
            if (_3190)
                _3191 <= _201;
    end
    assign _3182 = 5'b00101;
    assign _3183 = _3138 == _3182;
    assign _3184 = _3135 & _3183;
    always @(posedge _397) begin
        if (_395)
            _3185 <= _1356;
        else
            if (_3184)
                _3185 <= _201;
    end
    assign _3176 = 5'b00100;
    assign _3177 = _3138 == _3176;
    assign _3178 = _3135 & _3177;
    always @(posedge _397) begin
        if (_395)
            _3179 <= _1356;
        else
            if (_3178)
                _3179 <= _201;
    end
    assign _3170 = 5'b00011;
    assign _3171 = _3138 == _3170;
    assign _3172 = _3135 & _3171;
    always @(posedge _397) begin
        if (_395)
            _3173 <= _1356;
        else
            if (_3172)
                _3173 <= _201;
    end
    assign _3164 = 5'b00010;
    assign _3165 = _3138 == _3164;
    assign _3166 = _3135 & _3165;
    always @(posedge _397) begin
        if (_395)
            _3167 <= _1356;
        else
            if (_3166)
                _3167 <= _201;
    end
    assign _3159 = _3138 == _2735;
    assign _3160 = _3135 & _3159;
    always @(posedge _397) begin
        if (_395)
            _3161 <= _1356;
        else
            if (_3160)
                _3161 <= _201;
    end
    assign _3140 = _3138 + _2735;
    assign _3141 = _3135 ? _3140 : _3138;
    assign _110 = _3141;
    always @(posedge _397) begin
        if (_395)
            _3138 <= _2733;
        else
            _3138 <= _110;
    end
    assign _3153 = _3138 == _2733;
    assign _3154 = _3135 & _3153;
    always @(posedge _397) begin
        if (_395)
            _3155 <= _1356;
        else
            if (_3154)
                _3155 <= _201;
    end
    assign _3148 = _3146 + _2735;
    assign _3149 = _3143 ? _3148 : _3146;
    assign _111 = _3149;
    always @(posedge _397) begin
        if (_395)
            _3146 <= _2733;
        else
            _3146 <= _111;
    end
    always @* begin
        case (_3146)
        0:
            _3342 <= _3155;
        1:
            _3342 <= _3161;
        2:
            _3342 <= _3167;
        3:
            _3342 <= _3173;
        4:
            _3342 <= _3179;
        5:
            _3342 <= _3185;
        6:
            _3342 <= _3191;
        7:
            _3342 <= _3197;
        8:
            _3342 <= _3203;
        9:
            _3342 <= _3209;
        10:
            _3342 <= _3215;
        11:
            _3342 <= _3221;
        12:
            _3342 <= _3227;
        13:
            _3342 <= _3233;
        14:
            _3342 <= _3239;
        15:
            _3342 <= _3245;
        16:
            _3342 <= _3251;
        17:
            _3342 <= _3257;
        18:
            _3342 <= _3263;
        19:
            _3342 <= _3269;
        20:
            _3342 <= _3275;
        21:
            _3342 <= _3281;
        22:
            _3342 <= _3287;
        23:
            _3342 <= _3293;
        24:
            _3342 <= _3299;
        25:
            _3342 <= _3305;
        26:
            _3342 <= _3311;
        27:
            _3342 <= _3317;
        28:
            _3342 <= _3323;
        29:
            _3342 <= _3329;
        30:
            _3342 <= _3335;
        default:
            _3342 <= _3341;
        endcase
    end
    assign _3343 = 32'b00000000000000000000000000000001;
    assign _3344 = ts_reg + _3343;
    assign _115 = _3344;
    always @(posedge _397) begin
        if (_395)
            ts_reg <= _2753;
        else
            ts_reg <= _115;
    end
    assign _3346 = 2'b00;
    assign _3055 = { _2710,
                     f_unexp_now };
    assign _3057 = f_amb_now ? _3346 : _3055;
    always @(posedge _397) begin
        if (_395)
            _3347 <= _3346;
        else
            _3347 <= _3057;
    end
    always @(posedge _397) begin
        if (_395)
            _3350 <= _1199;
        else
            _3350 <= f_viol_now;
    end
    always @(posedge _397) begin
        if (_395)
            _3353 <= _3346;
        else
            _3353 <= f_winner;
    end
    always @(posedge _397) begin
        if (_395)
            _3356 <= _1199;
        else
            _3356 <= _1323;
    end
    assign _3357 = _827[60:60];
    assign _3358 = f_in_eval & _3357;
    assign _3359 = ~ _1381;
    assign _3500 = _128 & _3499;
    assign _3501 = ~ _3500;
    assign _3381 = _827[23:16];
    assign _3379 = _844[86:79];
    assign _3378 = _838[86:79];
    assign _3377 = _832[86:79];
    assign _3376 = _435[86:79];
    always @* begin
        case (f_winner)
        0:
            _3380 <= _3376;
        1:
            _3380 <= _3377;
        2:
            _3380 <= _3378;
        default:
            _3380 <= _3379;
        endcase
    end
    assign _3382 = _2450 ? _3381 : _3380;
    assign _3383 = _3382 & _3373;
    assign _3374 = ~ _3373;
    assign _3375 = f_poe & _3374;
    assign _3384 = _3375 | _3383;
    assign _3418 = _3384 | _3417;
    assign _3419 = _3363 ? _3418 : f_poe;
    assign _3421 = _404 ? _1356 : _3419;
    assign _3423 = _2648 ? _1356 : _3421;
    assign _125 = _3423;
    always @(posedge _397) begin
        if (_395)
            f_poe <= _1356;
        else
            f_poe <= _125;
    end
    assign _3502 = f_poe & _3501;
    assign _128 = host_open_drain;
    assign _5446 = ~ _128;
    assign _3497 = f_lane1_out & _3491;
    assign _3496 = ~ f_lane1_out;
    assign _3494 = ~ f_lane0_out;
    assign _3495 = _3494 & _3491;
    assign _3493 = f_lane0_out & _3491;
    assign _3492 = ~ f_lane0_out;
    assign _3491 = f_pout[0:0];
    assign _3490 = _414[2:0];
    always @* begin
        case (_3490)
        0:
            _3498 <= _3491;
        1:
            _3498 <= f_lane0_out;
        2:
            _3498 <= _3492;
        3:
            _3498 <= _3493;
        4:
            _3498 <= _3495;
        5:
            _3498 <= f_lane1_out;
        6:
            _3498 <= _3496;
        default:
            _3498 <= _3497;
        endcase
    end
    assign _3488 = f_lane1_out & _3482;
    assign _3487 = ~ f_lane1_out;
    assign _3485 = ~ f_lane0_out;
    assign _3486 = _3485 & _3482;
    assign _3484 = f_lane0_out & _3482;
    assign _3483 = ~ f_lane0_out;
    assign _3482 = f_pout[1:1];
    assign _3481 = _414[5:3];
    always @* begin
        case (_3481)
        0:
            _3489 <= _3482;
        1:
            _3489 <= f_lane0_out;
        2:
            _3489 <= _3483;
        3:
            _3489 <= _3484;
        4:
            _3489 <= _3486;
        5:
            _3489 <= f_lane1_out;
        6:
            _3489 <= _3487;
        default:
            _3489 <= _3488;
        endcase
    end
    assign _3479 = f_lane1_out & _3473;
    assign _3478 = ~ f_lane1_out;
    assign _3476 = ~ f_lane0_out;
    assign _3477 = _3476 & _3473;
    assign _3475 = f_lane0_out & _3473;
    assign _3474 = ~ f_lane0_out;
    assign _3473 = f_pout[2:2];
    assign _3472 = _414[8:6];
    always @* begin
        case (_3472)
        0:
            _3480 <= _3473;
        1:
            _3480 <= f_lane0_out;
        2:
            _3480 <= _3474;
        3:
            _3480 <= _3475;
        4:
            _3480 <= _3477;
        5:
            _3480 <= f_lane1_out;
        6:
            _3480 <= _3478;
        default:
            _3480 <= _3479;
        endcase
    end
    assign _3470 = f_lane1_out & _3464;
    assign _3469 = ~ f_lane1_out;
    assign _3467 = ~ f_lane0_out;
    assign _3468 = _3467 & _3464;
    assign _3466 = f_lane0_out & _3464;
    assign _3465 = ~ f_lane0_out;
    assign _3464 = f_pout[3:3];
    assign _3463 = _414[11:9];
    always @* begin
        case (_3463)
        0:
            _3471 <= _3464;
        1:
            _3471 <= f_lane0_out;
        2:
            _3471 <= _3465;
        3:
            _3471 <= _3466;
        4:
            _3471 <= _3468;
        5:
            _3471 <= f_lane1_out;
        6:
            _3471 <= _3469;
        default:
            _3471 <= _3470;
        endcase
    end
    assign _3461 = f_lane1_out & _3455;
    assign _3460 = ~ f_lane1_out;
    assign _3458 = ~ f_lane0_out;
    assign _3459 = _3458 & _3455;
    assign _3457 = f_lane0_out & _3455;
    assign _3456 = ~ f_lane0_out;
    assign _3455 = f_pout[4:4];
    assign _3454 = _414[14:12];
    always @* begin
        case (_3454)
        0:
            _3462 <= _3455;
        1:
            _3462 <= f_lane0_out;
        2:
            _3462 <= _3456;
        3:
            _3462 <= _3457;
        4:
            _3462 <= _3459;
        5:
            _3462 <= f_lane1_out;
        6:
            _3462 <= _3460;
        default:
            _3462 <= _3461;
        endcase
    end
    assign _3452 = f_lane1_out & _3446;
    assign _3451 = ~ f_lane1_out;
    assign _3449 = ~ f_lane0_out;
    assign _3450 = _3449 & _3446;
    assign _3448 = f_lane0_out & _3446;
    assign _3447 = ~ f_lane0_out;
    assign _3446 = f_pout[5:5];
    assign _3445 = _414[17:15];
    always @* begin
        case (_3445)
        0:
            _3453 <= _3446;
        1:
            _3453 <= f_lane0_out;
        2:
            _3453 <= _3447;
        3:
            _3453 <= _3448;
        4:
            _3453 <= _3450;
        5:
            _3453 <= f_lane1_out;
        6:
            _3453 <= _3451;
        default:
            _3453 <= _3452;
        endcase
    end
    assign _3443 = f_lane1_out & _3437;
    assign _3442 = ~ f_lane1_out;
    assign _3440 = ~ f_lane0_out;
    assign _3441 = _3440 & _3437;
    assign _3439 = f_lane0_out & _3437;
    assign _3438 = ~ f_lane0_out;
    assign _3437 = f_pout[6:6];
    assign _3436 = _414[20:18];
    always @* begin
        case (_3436)
        0:
            _3444 <= _3437;
        1:
            _3444 <= f_lane0_out;
        2:
            _3444 <= _3438;
        3:
            _3444 <= _3439;
        4:
            _3444 <= _3441;
        5:
            _3444 <= f_lane1_out;
        6:
            _3444 <= _3442;
        default:
            _3444 <= _3443;
        endcase
    end
    assign _3434 = f_lane1_out & _3428;
    assign _3433 = ~ f_lane1_out;
    assign _3431 = ~ f_lane0_out;
    assign _3432 = _3431 & _3428;
    assign _3430 = f_lane0_out & _3428;
    assign _3429 = ~ f_lane0_out;
    assign _5438 = { _5436,
                     _5435 };
    assign _5435 = _724[0:0];
    assign _5436 = { _5435,
                     _5435 };
    assign _5437 = { _5436,
                     _5436 };
    assign _5439 = { _5437,
                     _5438 };
    assign _5440 = { _5439,
                     _5435 };
    assign _5441 = _5440 & _3417;
    assign _3415 = _3411 & _3409;
    assign _3414 = _3411 & _3407;
    assign _3413 = _3411 & _3404;
    assign _3411 = ~ _3398;
    assign _3412 = _3411 & _3401;
    assign _3409 = _3406 & _3403;
    assign _3410 = _3398 & _3409;
    assign _3406 = ~ _3399;
    assign _3407 = _3406 & _3400;
    assign _3408 = _3398 & _3407;
    assign _3403 = ~ _3400;
    assign _3404 = _3399 & _3403;
    assign _3405 = _3398 & _3404;
    assign _3400 = _3397[0:0];
    assign _3399 = _3397[1:1];
    assign _3401 = _3399 & _3400;
    assign _3398 = _3397[2:2];
    assign _3402 = _3398 & _3401;
    assign _3416 = { _3402,
                     _3405,
                     _3408,
                     _3410,
                     _3412,
                     _3413,
                     _3414,
                     _3415 };
    assign _3385 = ~ _2450;
    assign _3391 = _3385 & _3390;
    assign _3417 = _3391 ? _3416 : _1356;
    assign _5433 = ~ _3417;
    assign _5429 = _827[15:8];
    assign _5427 = _844[78:71];
    assign _5426 = _838[78:71];
    assign _5425 = _832[78:71];
    assign _5424 = _435[78:71];
    always @* begin
        case (f_winner)
        0:
            _5428 <= _5424;
        1:
            _5428 <= _5425;
        2:
            _5428 <= _5426;
        default:
            _5428 <= _5427;
        endcase
    end
    assign _5430 = _2450 ? _5429 : _5428;
    assign _5431 = _5430 & _3373;
    assign _3372 = _827[7:0];
    assign _3370 = _844[70:63];
    assign _3369 = _838[70:63];
    assign _3368 = _832[70:63];
    assign _3367 = _435[70:63];
    always @* begin
        case (f_winner)
        0:
            _3371 <= _3367;
        1:
            _3371 <= _3368;
        2:
            _3371 <= _3369;
        default:
            _3371 <= _3370;
        endcase
    end
    assign _3373 = _2450 ? _3372 : _3371;
    assign _5422 = ~ _3373;
    assign _5423 = f_pout & _5422;
    assign _5432 = _5423 | _5431;
    assign _5434 = _5432 & _5433;
    assign _5442 = _5434 | _5441;
    assign _3361 = _775 == _3346;
    assign _3362 = _3361 | _777;
    assign _3363 = _2451 & _3362;
    assign _5443 = _3363 ? _5442 : f_pout;
    assign _2596 = { gnd,
                     _138 };
    assign _2597 = _2596 < _1404;
    assign _2594 = { gnd,
                     _136 };
    assign _2595 = _2594 < _1404;
    assign _2598 = _2595 & _2597;
    assign _130 = host_crc_expect;
    assign _5415 = 32'b11111111111111111111111111111111;
    assign _3614 = 32'b11101101101110001000001100100000;
    assign _3612 = _3606[31:1];
    assign _3613 = { _1199,
                     _3612 };
    assign _3615 = _3613 ^ _3614;
    assign _3609 = _3606[31:1];
    assign _3610 = { _1199,
                     _3609 };
    assign _3602 = _3596[31:1];
    assign _3603 = { _1199,
                     _3602 };
    assign _3605 = _3603 ^ _3614;
    assign _3599 = _3596[31:1];
    assign _3600 = { _1199,
                     _3599 };
    assign _3592 = _3586[31:1];
    assign _3593 = { _1199,
                     _3592 };
    assign _3595 = _3593 ^ _3614;
    assign _3589 = _3586[31:1];
    assign _3590 = { _1199,
                     _3589 };
    assign _3582 = _3576[31:1];
    assign _3583 = { _1199,
                     _3582 };
    assign _3585 = _3583 ^ _3614;
    assign _3579 = _3576[31:1];
    assign _3580 = { _1199,
                     _3579 };
    assign _3572 = _3566[31:1];
    assign _3573 = { _1199,
                     _3572 };
    assign _3575 = _3573 ^ _3614;
    assign _3569 = _3566[31:1];
    assign _3570 = { _1199,
                     _3569 };
    assign _3562 = _3556[31:1];
    assign _3563 = { _1199,
                     _3562 };
    assign _3565 = _3563 ^ _3614;
    assign _3559 = _3556[31:1];
    assign _3560 = { _1199,
                     _3559 };
    assign _3552 = _3546[31:1];
    assign _3553 = { _1199,
                     _3552 };
    assign _3555 = _3553 ^ _3614;
    assign _3549 = _3546[31:1];
    assign _3550 = { _1199,
                     _3549 };
    assign _3542 = _3536[31:1];
    assign _3543 = { _1199,
                     _3542 };
    assign _3545 = _3543 ^ _3614;
    assign _3539 = _3536[31:1];
    assign _3540 = { _1199,
                     _3539 };
    assign _3533 = _389[127:120];
    assign _3532 = _389[119:112];
    assign _3531 = _389[111:104];
    assign _3530 = _389[103:96];
    assign _3529 = _389[95:88];
    assign _3528 = _389[87:80];
    assign _3527 = _389[79:72];
    assign _3526 = _389[71:64];
    assign _3525 = _389[63:56];
    assign _3524 = _389[55:48];
    assign _3523 = _389[47:40];
    assign _3522 = _389[39:32];
    assign _3521 = _389[31:24];
    assign _3520 = _389[23:16];
    assign _3519 = _389[15:8];
    assign _3518 = _389[7:0];
    assign _3515 = 13'b0000000000001;
    assign _3516 = f_sw_cnt - _3515;
    assign _3517 = _3516[3:0];
    always @* begin
        case (_3517)
        0:
            _3534 <= _3518;
        1:
            _3534 <= _3519;
        2:
            _3534 <= _3520;
        3:
            _3534 <= _3521;
        4:
            _3534 <= _3522;
        5:
            _3534 <= _3523;
        6:
            _3534 <= _3524;
        7:
            _3534 <= _3525;
        8:
            _3534 <= _3526;
        9:
            _3534 <= _3527;
        10:
            _3534 <= _3528;
        11:
            _3534 <= _3529;
        12:
            _3534 <= _3530;
        13:
            _3534 <= _3531;
        14:
            _3534 <= _3532;
        default:
            _3534 <= _3533;
        endcase
    end
    assign _3514 = 24'b000000000000000000000000;
    assign _3535 = { _3514,
                     _3534 };
    assign _3512 = f_sw_cnt == _1214;
    assign _3513 = ~ _3512;
    assign _3617 = _3513 ? _3616 : _3510;
    assign _3510 = _3505 ? _5415 : _3508;
    assign _3618 = f_sweeping ? _3617 : _3510;
    assign _131 = _3618;
    always @(posedge _397) begin
        if (_395)
            _3508 <= _5415;
        else
            _3508 <= _131;
    end
    assign _3536 = _3508 ^ _3535;
    assign _3537 = _3536[0:0];
    assign _3546 = _3537 ? _3545 : _3540;
    assign _3547 = _3546[0:0];
    assign _3556 = _3547 ? _3555 : _3550;
    assign _3557 = _3556[0:0];
    assign _3566 = _3557 ? _3565 : _3560;
    assign _3567 = _3566[0:0];
    assign _3576 = _3567 ? _3575 : _3570;
    assign _3577 = _3576[0:0];
    assign _3586 = _3577 ? _3585 : _3580;
    assign _3587 = _3586[0:0];
    assign _3596 = _3587 ? _3595 : _3590;
    assign _3597 = _3596[0:0];
    assign _3606 = _3597 ? _3605 : _3600;
    assign _3607 = _3606[0:0];
    assign _3616 = _3607 ? _3615 : _3610;
    assign _5416 = _3616 ^ _5415;
    assign f_sw_match = _5416 == _130;
    assign _5418 = f_sw_last ? f_sw_match : _5414;
    assign _5420 = _5402 ? _1199 : _5418;
    assign _5409 = f_store_we | _134;
    assign _5410 = _5409 | f_spec_we;
    assign _5412 = _5410 ? _1199 : f_image_valid;
    assign _5414 = _3505 ? _1199 : _5412;
    assign _3622 = f_sw_cnt + _3515;
    assign _3620 = _3505 ? _1214 : f_sw_cnt;
    assign _3623 = f_sweeping ? _3622 : _3620;
    assign _132 = _3623;
    always @(posedge _397) begin
        if (_395)
            f_sw_cnt <= _1214;
        else
            f_sw_cnt <= _132;
    end
    assign f_sw_last = f_sw_cnt == _1406;
    assign _5405 = f_sw_last ? _1199 : _5398;
    assign _134 = host_crc_expect_we;
    assign _5399 = _411 | _297;
    assign _5400 = _5399 | _134;
    assign _5401 = _5400 | f_spec_we;
    assign _5402 = f_sweeping & _5401;
    assign _5407 = _5402 ? _1199 : _5405;
    assign _3504 = ~ f_sweeping;
    assign _5391 = _2450 ? _1348 : _419;
    assign _5387 = _3639 ? _1347 : _419;
    assign _2722 = 2'b11;
    assign _5378 = f_policy == _2722;
    assign _5380 = _5378 ? _3346 : _419;
    assign _5377 = f_policy == _1348;
    assign _5382 = _5377 ? _1347 : _5380;
    assign _5376 = f_policy == _3346;
    assign _5384 = _5376 ? _3346 : _5382;
    assign _5385 = f_viol_now ? _5384 : _419;
    assign _1318 = f_chgmask3 & f_multi_eff;
    assign _1320 = _1318 == _1356;
    assign _1311 = _1271 == _1196;
    assign _1306 = 16'b0000000000000000;
    assign _1307 = _1271 == _1306;
    assign _1308 = _1307 & _1288;
    assign _1305 = _1247 == _1267;
    assign _1309 = _1305 | _1308;
    assign _1312 = _1246 ? _1311 : _1309;
    assign _1302 = _736[3:0];
    assign _1304 = _1302 == _2167;
    assign _1313 = _1304 | _1312;
    assign _1300 = _1271 == _1196;
    assign _1296 = _1271 == _1306;
    assign _1297 = _1296 & _1288;
    assign _1294 = _1247 == _1267;
    assign _1298 = _1294 | _1297;
    assign _1301 = _1246 ? _1300 : _1298;
    assign _1292 = _1258 == _1196;
    always @(posedge _397) begin
        if (_395)
            _1186 <= _1207;
        else
            _1186 <= _1183;
    end
    assign _1287 = { _1214,
                     _1186 };
    assign _1288 = _1244 < _1287;
    assign _1285 = _1258 == _1306;
    assign _1289 = _1285 & _1288;
    assign _1283 = _1247 == _1255;
    assign _1290 = _1283 | _1289;
    assign _1293 = _1246 ? _1292 : _1290;
    assign _1282 = _844[104:103];
    always @* begin
        case (_1282)
        0:
            _1314 <= vdd;
        1:
            _1314 <= _1293;
        2:
            _1314 <= _1301;
        default:
            _1314 <= _1313;
        endcase
    end
    assign _1281 = ~ _777;
    assign _1315 = _1281 | _1314;
    assign _1278 = _844[62:62];
    assign _1276 = _844[61:58];
    always @* begin
        case (_1276)
        0:
            _1277 <= vdd;
        1:
            _1277 <= _721;
        2:
            _1277 <= _725;
        3:
            _1277 <= _729;
        4:
            _1277 <= _731;
        5:
            _1277 <= _733;
        6:
            _1277 <= _737;
        7:
            _1277 <= _740;
        8:
            _1277 <= _745;
        9:
            _1277 <= _748;
        10:
            _1277 <= _751;
        11:
            _1277 <= _754;
        12:
            _1277 <= _759;
        13:
            _1277 <= _762;
        14:
            _1277 <= _765;
        default:
            _1277 <= _768;
        endcase
    end
    assign _1279 = _1277 ^ _1278;
    assign _1271 = _844[57:42];
    assign _1273 = _1271 == _1196;
    assign _1266 = 17'b00000000000000000;
    assign _1262 = _1144[57:42];
    assign _1263 = { gnd,
                     _1262 };
    assign _1264 = _1263 + _1251;
    always @(posedge _397) begin
        if (_395)
            _1267 <= _1266;
        else
            _1267 <= _1264;
    end
    assign _1268 = _1267 < _1247;
    assign _1269 = ~ _1268;
    assign _1258 = _844[41:26];
    assign _1260 = _1258 == _1306;
    assign _1175 = _1145[0:0];
    assign _1177 = _1175 ? _683 : _1207;
    assign _1172 = _1145[1:1];
    assign _1174 = _1172 ? _662 : _1207;
    assign _1178 = _1174 < _1177;
    assign _1179 = _1178 ? _1177 : _1174;
    assign _1167 = _1145[2:2];
    assign _1169 = _1167 ? _639 : _1207;
    assign _1164 = _1145[3:3];
    assign _1166 = _1164 ? _618 : _1207;
    assign _1170 = _1166 < _1169;
    assign _1171 = _1170 ? _1169 : _1166;
    assign _1180 = _1171 < _1179;
    assign _1181 = _1180 ? _1179 : _1171;
    assign _1157 = _1145[4:4];
    assign _1159 = _1157 ? _593 : _1207;
    assign _1154 = _1145[5:5];
    assign _1156 = _1154 ? _572 : _1207;
    assign _1160 = _1156 < _1159;
    assign _1161 = _1160 ? _1159 : _1156;
    assign _1149 = _1145[6:6];
    assign _1151 = _1149 ? _549 : _1207;
    assign _1145 = _1144[23:16];
    assign _1146 = _1145[7:7];
    assign _1148 = _1146 ? _528 : _1207;
    assign _1152 = _1148 < _1151;
    assign _1153 = _1152 ? _1151 : _1148;
    assign _1162 = _1153 < _1161;
    assign _1163 = _1162 ? _1161 : _1153;
    assign _1182 = _1163 < _1181;
    assign _1183 = _1182 ? _1181 : _1163;
    assign _1250 = 14'b00000000000000;
    assign _1251 = { _1250,
                     _1183 };
    assign _1144 = _503[511:400];
    assign _1248 = _1144[41:26];
    assign _1249 = { gnd,
                     _1248 };
    assign _1252 = _1249 + _1251;
    always @(posedge _397) begin
        if (_395)
            _1255 <= _1266;
        else
            _1255 <= _1252;
    end
    assign _1247 = { gnd,
                     _1244 };
    assign _1256 = _1247 < _1255;
    assign _1257 = ~ _1256;
    assign _1261 = _1257 | _1260;
    assign _1270 = _1261 & _1269;
    assign _1189 = _844[25:24];
    always @* begin
        case (_1189)
        0:
            _1244 <= _470;
        1:
            _1244 <= _473;
        2:
            _1244 <= _476;
        default:
            _1244 <= _476;
        endcase
    end
    assign _1246 = _1244 == _1196;
    assign _1274 = _1246 ? _1273 : _1270;
    assign _1238 = f_changed_all & f_chgmask3;
    assign _1240 = _1238 == _1356;
    assign _1241 = ~ _1240;
    assign _1237 = f_chgmask3 == _1356;
    assign _1242 = _1237 | _1241;
    assign _1231 = _844[7:0];
    assign _1229 = _844[15:8];
    assign _1230 = _442 ^ _1229;
    assign _1232 = _1230 & _1231;
    assign _1234 = _1232 == _1356;
    assign _1235 = f_valid3 & _1234;
    assign _1243 = _1235 & _1242;
    assign _1275 = _1243 & _1274;
    assign _1280 = _1275 & _1279;
    assign _1316 = _1280 & _1315;
    assign _1317 = f_in_eval & _1316;
    assign _1321 = _1317 & _1320;
    assign f_fire3 = _1321 & _859;
    assign _823 = f_chgmask0 & f_multi_eff;
    assign _825 = _823 == _1356;
    assign _811 = _711 == _1196;
    assign _807 = _711 == _1306;
    assign _808 = _807 & _788;
    assign _805 = _481 == _707;
    assign _809 = _805 | _808;
    assign _812 = _479 ? _811 : _809;
    assign _802 = _736[3:0];
    assign _804 = _802 == _2167;
    assign _813 = _804 | _812;
    assign _800 = _711 == _1196;
    assign _796 = _711 == _1306;
    assign _797 = _796 & _788;
    assign _794 = _481 == _707;
    assign _798 = _794 | _797;
    assign _801 = _479 ? _800 : _798;
    assign _792 = _698 == _1196;
    always @(posedge _397) begin
        if (_395)
            _786 <= _1207;
        else
            _786 <= _690;
    end
    assign _787 = { _1214,
                    _786 };
    assign _788 = _477 < _787;
    assign _782 = _698 == _1306;
    assign _789 = _782 & _788;
    assign _780 = _481 == _695;
    assign _790 = _780 | _789;
    assign _793 = _479 ? _792 : _790;
    assign _779 = _435[104:103];
    always @* begin
        case (_779)
        0:
            _814 <= vdd;
        1:
            _814 <= _793;
        2:
            _814 <= _801;
        default:
            _814 <= _813;
        endcase
    end
    assign _778 = ~ _777;
    assign _815 = _778 | _814;
    assign _770 = _435[62:62];
    assign _716 = _435[61:58];
    always @* begin
        case (_716)
        0:
            _769 <= vdd;
        1:
            _769 <= _721;
        2:
            _769 <= _725;
        3:
            _769 <= _729;
        4:
            _769 <= _731;
        5:
            _769 <= _733;
        6:
            _769 <= _737;
        7:
            _769 <= _740;
        8:
            _769 <= _745;
        9:
            _769 <= _748;
        10:
            _769 <= _751;
        11:
            _769 <= _754;
        12:
            _769 <= _759;
        13:
            _769 <= _762;
        14:
            _769 <= _765;
        default:
            _769 <= _768;
        endcase
    end
    assign _771 = _769 ^ _770;
    assign _711 = _435[57:42];
    assign _713 = _711 == _1196;
    assign _702 = _504[57:42];
    assign _703 = { gnd,
                    _702 };
    assign _704 = _703 + _691;
    always @(posedge _397) begin
        if (_395)
            _707 <= _1266;
        else
            _707 <= _704;
    end
    assign _708 = _707 < _481;
    assign _709 = ~ _708;
    assign _698 = _435[41:26];
    assign _700 = _698 == _1306;
    assign _664 = _508[0:0];
    assign _684 = _664 ? _683 : _1207;
    assign _643 = _508[1:1];
    assign _663 = _643 ? _662 : _1207;
    assign _685 = _663 < _684;
    assign _686 = _685 ? _684 : _663;
    assign _620 = _508[2:2];
    assign _640 = _620 ? _639 : _1207;
    assign _599 = _508[3:3];
    assign _619 = _599 ? _618 : _1207;
    assign _641 = _619 < _640;
    assign _642 = _641 ? _640 : _619;
    assign _687 = _642 < _686;
    assign _688 = _687 ? _686 : _642;
    assign _574 = _508[4:4];
    assign _594 = _574 ? _593 : _1207;
    assign _553 = _508[5:5];
    assign _573 = _553 ? _572 : _1207;
    assign _595 = _573 < _594;
    assign _596 = _595 ? _594 : _573;
    assign _530 = _508[6:6];
    assign _550 = _530 ? _549 : _1207;
    assign _508 = _504[23:16];
    assign _509 = _508[7:7];
    assign _529 = _509 ? _528 : _1207;
    assign _551 = _529 < _550;
    assign _552 = _551 ? _550 : _529;
    assign _597 = _552 < _596;
    assign _598 = _597 ? _596 : _552;
    assign _689 = _598 < _688;
    assign _690 = _689 ? _688 : _598;
    assign _691 = { _1250,
                    _690 };
    assign _504 = _503[175:64];
    assign _505 = _504[41:26];
    assign _506 = { gnd,
                    _505 };
    assign _692 = _506 + _691;
    always @(posedge _397) begin
        if (_395)
            _695 <= _1266;
        else
            _695 <= _692;
    end
    assign _481 = { gnd,
                    _477 };
    assign _696 = _481 < _695;
    assign _697 = ~ _696;
    assign _701 = _697 | _700;
    assign _710 = _701 & _709;
    assign _467 = _435[25:24];
    always @* begin
        case (_467)
        0:
            _477 <= _470;
        1:
            _477 <= _473;
        2:
            _477 <= _476;
        default:
            _477 <= _476;
        endcase
    end
    assign _479 = _477 == _1196;
    assign _714 = _479 ? _713 : _710;
    assign _461 = f_changed_all & f_chgmask0;
    assign _463 = _461 == _1356;
    assign _464 = ~ _463;
    assign _452 = f_chgmask0 == _1356;
    assign _465 = _452 | _464;
    assign _445 = _435[7:0];
    assign _443 = _435[15:8];
    assign _444 = _442 ^ _443;
    assign _446 = _444 & _445;
    assign _448 = _446 == _1356;
    assign _423 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    assign _5361 = f_beat + _2321;
    assign _1330 = 6'b000000;
    assign _136 = host_start_loc;
    assign _3640 = _3639 ? _3637 : _1331;
    assign _138 = host_recover_loc;
    assign _3627 = _2648 ? _138 : _3626;
    assign _139 = _3627;
    always @(posedge _397) begin
        if (_395)
            _3626 <= _1330;
        else
            _3626 <= _139;
    end
    assign _3630 = f_policy == _1348;
    assign _3631 = _3630 ? _3626 : _1331;
    assign _3632 = f_viol_now ? _3631 : _1331;
    assign _3641 = _1323 ? _3640 : _3632;
    assign _3628 = _419 == _1348;
    assign _3642 = _3628 ? _3641 : _1331;
    assign _3643 = _2648 ? _136 : _3642;
    assign _140 = _3643;
    always @(posedge _397) begin
        if (_395)
            _1331 <= _1330;
        else
            _1331 <= _140;
    end
    assign _3636 = _844[110:105];
    assign _3635 = _838[110:105];
    assign _3634 = _832[110:105];
    assign _3633 = _435[110:105];
    always @* begin
        case (f_winner)
        0:
            _3637 <= _3633;
        1:
            _3637 <= _3634;
        2:
            _3637 <= _3635;
        default:
            _3637 <= _3636;
        endcase
    end
    assign _3638 = _3637 == _1331;
    assign _3639 = ~ _3638;
    assign _5357 = _3639 ? _1207 : f_beat;
    assign _5352 = f_policy == _1348;
    assign _5354 = _5352 ? _1207 : f_beat;
    assign _2713 = f_changed_all & f_watch;
    assign _2715 = _2713 == _1356;
    assign _2716 = ~ _2715;
    assign _2711 = ~ _1323;
    assign _2712 = f_in_eval & _2711;
    assign f_unexp_now = _2712 & _2716;
    assign _3647 = ~ f_amb_now;
    assign _3648 = _2710 & _3647;
    assign _3650 = _3648 ? _2570 : _3646;
    assign _3651 = _1323 ? _3646 : _3650;
    assign _3646 = _2451 ? _1199 : _2708;
    assign _3644 = _419 == _1348;
    assign _3652 = _3644 ? _3651 : _3646;
    assign _141 = _3652;
    always @(posedge _397) begin
        if (_395)
            _2708 <= _1199;
        else
            _2708 <= _141;
    end
    assign _2709 = ~ _2708;
    assign _5343 = 16'b0000000000000001;
    assign _5344 = _470 + _5343;
    assign _5340 = _470 == _1196;
    assign _5341 = ~ _5340;
    assign _5342 = _5301 & _5341;
    assign _5345 = _5342 ? _5344 : _470;
    assign _5285 = _827[26:24];
    assign _5283 = _844[93:91];
    assign _5282 = _838[93:91];
    assign _5281 = _832[93:91];
    assign _5280 = _435[93:91];
    assign _1132 = f_chgmask2 & f_multi_eff;
    assign _1134 = _1132 == _1356;
    assign _1125 = _1082 == _1196;
    assign _1121 = _1082 == _1306;
    assign _1122 = _1121 & _1102;
    assign _1119 = _1018 == _1078;
    assign _1123 = _1119 | _1122;
    assign _1126 = _1017 ? _1125 : _1123;
    assign _1116 = _736[3:0];
    assign _1118 = _1116 == _2167;
    assign _1127 = _1118 | _1126;
    assign _1114 = _1082 == _1196;
    assign _1110 = _1082 == _1306;
    assign _1111 = _1110 & _1102;
    assign _1108 = _1018 == _1078;
    assign _1112 = _1108 | _1111;
    assign _1115 = _1017 ? _1114 : _1112;
    assign _1106 = _1069 == _1196;
    always @(posedge _397) begin
        if (_395)
            _1100 <= _1207;
        else
            _1100 <= _1061;
    end
    assign _1101 = { _1214,
                     _1100 };
    assign _1102 = _1015 < _1101;
    assign _1096 = _1069 == _1306;
    assign _1103 = _1096 & _1102;
    assign _1094 = _1018 == _1066;
    assign _1104 = _1094 | _1103;
    assign _1107 = _1017 ? _1106 : _1104;
    assign _1093 = _838[104:103];
    always @* begin
        case (_1093)
        0:
            _1128 <= vdd;
        1:
            _1128 <= _1107;
        2:
            _1128 <= _1115;
        default:
            _1128 <= _1127;
        endcase
    end
    assign _1092 = ~ _777;
    assign _1129 = _1092 | _1128;
    assign _1089 = _838[62:62];
    assign _1087 = _838[61:58];
    always @* begin
        case (_1087)
        0:
            _1088 <= vdd;
        1:
            _1088 <= _721;
        2:
            _1088 <= _725;
        3:
            _1088 <= _729;
        4:
            _1088 <= _731;
        5:
            _1088 <= _733;
        6:
            _1088 <= _737;
        7:
            _1088 <= _740;
        8:
            _1088 <= _745;
        9:
            _1088 <= _748;
        10:
            _1088 <= _751;
        11:
            _1088 <= _754;
        12:
            _1088 <= _759;
        13:
            _1088 <= _762;
        14:
            _1088 <= _765;
        default:
            _1088 <= _768;
        endcase
    end
    assign _1090 = _1088 ^ _1089;
    assign _1082 = _838[57:42];
    assign _1084 = _1082 == _1196;
    assign _1073 = _1019[57:42];
    assign _1074 = { gnd,
                     _1073 };
    assign _1075 = _1074 + _1062;
    always @(posedge _397) begin
        if (_395)
            _1078 <= _1266;
        else
            _1078 <= _1075;
    end
    assign _1079 = _1078 < _1018;
    assign _1080 = ~ _1079;
    assign _1069 = _838[41:26];
    assign _1071 = _1069 == _1306;
    assign _1053 = _1023[0:0];
    assign _1055 = _1053 ? _683 : _1207;
    assign _1050 = _1023[1:1];
    assign _1052 = _1050 ? _662 : _1207;
    assign _1056 = _1052 < _1055;
    assign _1057 = _1056 ? _1055 : _1052;
    assign _1045 = _1023[2:2];
    assign _1047 = _1045 ? _639 : _1207;
    assign _1042 = _1023[3:3];
    assign _1044 = _1042 ? _618 : _1207;
    assign _1048 = _1044 < _1047;
    assign _1049 = _1048 ? _1047 : _1044;
    assign _1058 = _1049 < _1057;
    assign _1059 = _1058 ? _1057 : _1049;
    assign _1035 = _1023[4:4];
    assign _1037 = _1035 ? _593 : _1207;
    assign _1032 = _1023[5:5];
    assign _1034 = _1032 ? _572 : _1207;
    assign _1038 = _1034 < _1037;
    assign _1039 = _1038 ? _1037 : _1034;
    assign _1027 = _1023[6:6];
    assign _1029 = _1027 ? _549 : _1207;
    assign _1023 = _1019[23:16];
    assign _1024 = _1023[7:7];
    assign _1026 = _1024 ? _528 : _1207;
    assign _1030 = _1026 < _1029;
    assign _1031 = _1030 ? _1029 : _1026;
    assign _1040 = _1031 < _1039;
    assign _1041 = _1040 ? _1039 : _1031;
    assign _1060 = _1041 < _1059;
    assign _1061 = _1060 ? _1059 : _1041;
    assign _1062 = { _1250,
                     _1061 };
    assign _1019 = _503[399:288];
    assign _1020 = _1019[41:26];
    assign _1021 = { gnd,
                     _1020 };
    assign _1063 = _1021 + _1062;
    always @(posedge _397) begin
        if (_395)
            _1066 <= _1266;
        else
            _1066 <= _1063;
    end
    assign _1018 = { gnd,
                     _1015 };
    assign _1067 = _1018 < _1066;
    assign _1068 = ~ _1067;
    assign _1072 = _1068 | _1071;
    assign _1081 = _1072 & _1080;
    assign _1014 = _838[25:24];
    always @* begin
        case (_1014)
        0:
            _1015 <= _470;
        1:
            _1015 <= _473;
        2:
            _1015 <= _476;
        default:
            _1015 <= _476;
        endcase
    end
    assign _1017 = _1015 == _1196;
    assign _1085 = _1017 ? _1084 : _1081;
    assign _1008 = f_changed_all & f_chgmask2;
    assign _1010 = _1008 == _1356;
    assign _1011 = ~ _1010;
    assign _1007 = f_chgmask2 == _1356;
    assign _1012 = _1007 | _1011;
    assign _1001 = _838[7:0];
    assign _999 = _838[15:8];
    assign _1000 = _442 ^ _999;
    assign _1002 = _1000 & _1001;
    assign _1004 = _1002 == _1356;
    assign _1005 = f_valid2 & _1004;
    assign _1013 = _1005 & _1012;
    assign _1086 = _1013 & _1085;
    assign _1091 = _1086 & _1090;
    assign _1130 = _1091 & _1129;
    assign _1131 = f_in_eval & _1130;
    assign _1135 = _1131 & _1134;
    assign f_fire2 = _1135 & _859;
    assign _1139 = f_fire2 ? _1348 : _2722;
    assign f_policy = _827[59:58];
    assign _858 = f_policy == _1347;
    assign f_chgmask3 = _844[23:16];
    assign f_valid3 = _844[111:111];
    assign _848 = f_valid3 ? f_chgmask3 : _1356;
    assign f_chgmask2 = _838[23:16];
    assign f_valid2 = _838[111:111];
    assign _842 = f_valid2 ? f_chgmask2 : _1356;
    assign _836 = f_valid1 ? f_chgmask1 : _1356;
    assign f_chgmask0 = _435[23:16];
    assign _830 = f_valid0 ? f_chgmask0 : _1356;
    assign f_watch = _827[57:50];
    assign _831 = f_watch | _830;
    assign _837 = _831 | _836;
    assign _843 = _837 | _842;
    assign f_relevant = _843 | _848;
    assign _850 = f_multi_eff & f_relevant;
    assign _852 = _850 == _1356;
    assign _853 = ~ _852;
    assign f_amb_now = f_in_eval & _853;
    assign _855 = ~ f_amb_now;
    assign _859 = _855 | _858;
    assign _821 = _455 & f_chg_now;
    assign _3657 = _455 & f_chg_now;
    assign _3658 = _820 | _3657;
    assign _3654 = _419 == _1348;
    assign _3656 = _3654 ? _1356 : _820;
    assign _3653 = _419 == _1347;
    assign _3659 = _3653 ? _3658 : _3656;
    assign _3661 = _2648 ? _1356 : _3659;
    assign _142 = _3661;
    always @(posedge _397) begin
        if (_395)
            _820 <= _1356;
        else
            _820 <= _142;
    end
    assign f_multi_eff = _820 | _821;
    assign _994 = f_chgmask1 & f_multi_eff;
    assign _996 = _994 == _1356;
    assign _987 = _944 == _1196;
    assign _983 = _944 == _1306;
    assign _984 = _983 & _964;
    assign _981 = _880 == _940;
    assign _985 = _981 | _984;
    assign _988 = _879 ? _987 : _985;
    assign _978 = _736[3:0];
    assign _980 = _978 == _2167;
    assign _989 = _980 | _988;
    assign _976 = _944 == _1196;
    assign _972 = _944 == _1306;
    assign _973 = _972 & _964;
    assign _970 = _880 == _940;
    assign _974 = _970 | _973;
    assign _977 = _879 ? _976 : _974;
    assign _968 = _931 == _1196;
    always @(posedge _397) begin
        if (_395)
            _962 <= _1207;
        else
            _962 <= _923;
    end
    assign _963 = { _1214,
                    _962 };
    assign _964 = _877 < _963;
    assign _958 = _931 == _1306;
    assign _965 = _958 & _964;
    assign _956 = _880 == _928;
    assign _966 = _956 | _965;
    assign _969 = _879 ? _968 : _966;
    assign _955 = _832[104:103];
    always @* begin
        case (_955)
        0:
            _990 <= vdd;
        1:
            _990 <= _969;
        2:
            _990 <= _977;
        default:
            _990 <= _989;
        endcase
    end
    assign _144 = host_role;
    assign _3662 = _2648 ? _144 : _775;
    assign _145 = _3662;
    always @(posedge _397) begin
        if (_395)
            _775 <= _3346;
        else
            _775 <= _145;
    end
    assign _777 = _775 == _1348;
    assign _954 = ~ _777;
    assign _991 = _954 | _990;
    assign _951 = _832[62:62];
    assign _3666 = _2363 ? _2570 : _3664;
    assign _3664 = _2347 ? _2570 : _768;
    assign _3667 = _1602 ? _3666 : _3664;
    assign _3669 = _2332 ? _1199 : _3667;
    assign _3671 = _2330 ? _1199 : _3669;
    assign _146 = _3671;
    always @(posedge _397) begin
        if (_395)
            _768 <= _1199;
        else
            _768 <= _146;
    end
    assign _3678 = _3677 ^ _151;
    assign _3679 = _3678 & _149;
    assign _3681 = _3679 == _1306;
    assign _3672 = ~ _265;
    assign _3682 = _3672 & _3681;
    assign _3684 = _3682 ? _2570 : _765;
    assign _3685 = _1611 ? _3684 : _765;
    assign _3686 = _2363 ? _765 : _3685;
    assign _3687 = _1602 ? _3686 : _765;
    assign _3689 = _2332 ? _1199 : _3687;
    assign _3691 = _2330 ? _1199 : _3689;
    assign _147 = _3691;
    always @(posedge _397) begin
        if (_395)
            _765 <= _1199;
        else
            _765 <= _147;
    end
    assign _149 = host_lane1_sync_mask;
    assign _151 = host_lane1_sync;
    assign _3729 = g_crc[31:16];
    assign _3730 = _3729 ^ _151;
    assign _3731 = _3730 & _149;
    assign _3733 = _3731 == _1306;
    assign _3704 = _1752 == _3703;
    assign _3705 = ~ _3704;
    assign _3707 = _3698 ? _3706 : g_crc_bad;
    assign _3708 = _1611 ? _3707 : g_crc_bad;
    assign _3709 = _2363 ? g_crc_bad : _3708;
    assign _3710 = _1602 ? _3709 : g_crc_bad;
    assign _3712 = _2332 ? _1199 : _3710;
    assign _152 = _3712;
    always @(posedge _397) begin
        if (_395)
            g_crc_bad <= _1199;
        else
            g_crc_bad <= _152;
    end
    assign _3706 = g_crc_bad | _3705;
    assign _3723 = ~ _3706;
    assign _3721 = 6'b000001;
    assign _3722 = g_left == _3721;
    assign _3724 = _3722 ? _3723 : _762;
    assign _3725 = _3698 ? _3724 : _762;
    assign _3726 = _1611 ? _3725 : _762;
    assign _3727 = _2363 ? _762 : _3726;
    assign _3728 = _1602 ? _3727 : _762;
    assign _3716 = ~ _2330;
    assign _3714 = ~ _2332;
    assign _3713 = _1641 & _265;
    assign _3715 = _3713 & _3714;
    assign _3717 = _3715 & _3716;
    assign _153 = _3717;
    always @(posedge _397) begin
        if (_395)
            g_resid_chk <= _1199;
        else
            g_resid_chk <= _153;
    end
    assign _3734 = g_resid_chk ? _3733 : _3728;
    assign _3736 = _2332 ? _1199 : _3734;
    assign _3738 = _2330 ? _1199 : _3736;
    assign _154 = _3738;
    always @(posedge _397) begin
        if (_395)
            _762 <= _1199;
        else
            _762 <= _154;
    end
    assign _3742 = _2320 ? _2570 : _3740;
    assign _3740 = _2304 ? _2570 : _754;
    assign _3743 = _1939 ? _3742 : _3740;
    assign _3745 = _2289 ? _1199 : _3743;
    assign _3747 = _2287 ? _1199 : _3745;
    assign _155 = _3747;
    always @(posedge _397) begin
        if (_395)
            _754 <= _1199;
        else
            _754 <= _155;
    end
    assign _3754 = _3753 ^ _160;
    assign _3755 = _3754 & _158;
    assign _3757 = _3755 == _1306;
    assign _3748 = ~ _330;
    assign _3758 = _3748 & _3757;
    assign _3760 = _3758 ? _2570 : _751;
    assign _3761 = _1948 ? _3760 : _751;
    assign _3762 = _2320 ? _751 : _3761;
    assign _3763 = _1939 ? _3762 : _751;
    assign _3765 = _2289 ? _1199 : _3763;
    assign _3767 = _2287 ? _1199 : _3765;
    assign _156 = _3767;
    always @(posedge _397) begin
        if (_395)
            _751 <= _1199;
        else
            _751 <= _156;
    end
    assign _158 = host_lane0_sync_mask;
    assign _160 = host_lane0_sync;
    assign _3805 = g_crc_0[31:16];
    assign _3806 = _3805 ^ _160;
    assign _3807 = _3806 & _158;
    assign _3809 = _3807 == _1306;
    assign _3780 = _2073 == _3779;
    assign _3781 = ~ _3780;
    assign _3783 = _3774 ? _3782 : g_crc_bad_0;
    assign _3784 = _1948 ? _3783 : g_crc_bad_0;
    assign _3785 = _2320 ? g_crc_bad_0 : _3784;
    assign _3786 = _1939 ? _3785 : g_crc_bad_0;
    assign _3788 = _2289 ? _1199 : _3786;
    assign _161 = _3788;
    always @(posedge _397) begin
        if (_395)
            g_crc_bad_0 <= _1199;
        else
            g_crc_bad_0 <= _161;
    end
    assign _3782 = g_crc_bad_0 | _3781;
    assign _3799 = ~ _3782;
    assign _3798 = g_left_0 == _3721;
    assign _3800 = _3798 ? _3799 : _748;
    assign _3801 = _3774 ? _3800 : _748;
    assign _3802 = _1948 ? _3801 : _748;
    assign _3803 = _2320 ? _748 : _3802;
    assign _3804 = _1939 ? _3803 : _748;
    assign _3792 = ~ _2287;
    assign _3790 = ~ _2289;
    assign _3789 = _1978 & _330;
    assign _3791 = _3789 & _3790;
    assign _3793 = _3791 & _3792;
    assign _162 = _3793;
    always @(posedge _397) begin
        if (_395)
            g_resid_chk_0 <= _1199;
        else
            g_resid_chk_0 <= _162;
    end
    assign _3810 = g_resid_chk_0 ? _3809 : _3804;
    assign _3812 = _2289 ? _1199 : _3810;
    assign _3814 = _2287 ? _1199 : _3812;
    assign _163 = _3814;
    always @(posedge _397) begin
        if (_395)
            _748 <= _1199;
        else
            _748 <= _163;
    end
    assign _165 = host_match_addr;
    assign _739 = _165[6:0];
    assign _738 = _728[7:1];
    assign _740 = _738 == _739;
    assign _735 = 16'b1010110011100001;
    assign _3819 = _736[10:10];
    assign _3818 = _736[12:12];
    assign _3820 = _3818 ^ _3819;
    assign _3817 = _736[13:13];
    assign _3821 = _3817 ^ _3820;
    assign _3816 = _736[15:15];
    assign _3822 = _3816 ^ _3821;
    assign _3815 = _736[14:0];
    assign _3823 = { _3815,
                     _3822 };
    assign _166 = _3823;
    always @(posedge _397) begin
        if (_395)
            _736 <= _735;
        else
            _736 <= _166;
    end
    assign _737 = _736[0:0];
    assign _732 = 6'b100000;
    assign _3836 = _170 + _3721;
    assign _3834 = _170 - _3721;
    assign _3837 = _3135 ? _3836 : _3834;
    assign _3133 = _170 == _1330;
    assign _3142 = ~ _3133;
    assign _168 = host_rx_pop;
    assign _3143 = _168 & _3142;
    assign _3134 = ~ _733;
    assign _3830 = ~ _3829;
    assign _3826 = _2447 | f_eng_push;
    assign _3824 = _2408 | _2411;
    assign _3825 = _2376 | _3824;
    assign _3827 = _3825 | _3826;
    assign _3831 = _3827 & _3830;
    assign f_rx_push = _3831;
    assign _3135 = f_rx_push & _3134;
    assign _3832 = _3135 ^ _3143;
    assign _3838 = _3832 ? _3837 : _170;
    always @(posedge _397) begin
        if (_395)
            _3841 <= _1330;
        else
            _3841 <= _3838;
    end
    assign _170 = _3841;
    assign _733 = _170 == _732;
    assign _729 = _728[0:0];
    assign _5096 = _724[7:1];
    assign _5097 = { vdd,
                     _5096 };
    assign _5094 = _5086[7:7];
    assign _5093 = _5086[6:6];
    assign _5092 = _5086[5:5];
    assign _5091 = _5086[4:4];
    assign _5090 = _5086[3:3];
    assign _5089 = _5086[2:2];
    assign _5088 = _5086[1:1];
    assign _5087 = _5086[0:0];
    assign _5095 = { _5087,
                     _5088,
                     _5089,
                     _5090,
                     _5091,
                     _5092,
                     _5093,
                     _5094 };
    assign _5079 = _374 + _3721;
    assign _5077 = _374 - _3721;
    assign _5080 = _3857 ? _5079 : _5077;
    assign _2378 = _374 == _732;
    assign _3856 = ~ _2378;
    assign _3853 = ~ _372;
    assign _172 = host_tx_push;
    assign _3854 = _172 & _3853;
    assign _2374 = _352 & _368;
    assign _2375 = ~ _2374;
    assign _2018 = ~ _1978;
    assign _2012 = g_bitpos_0 + _2321;
    assign _2007 = ~ _1947;
    assign g_tx_bit = _1997 & _2005;
    assign _2008 = g_tx_bit & _2007;
    assign _2009 = _2008 & g_data_left_0;
    assign _2010 = _1972 | _2009;
    assign _2013 = _2010 ? _2012 : g_bitpos_0;
    assign _2015 = _2013 == _1207;
    assign _2016 = ~ _2015;
    assign _1981 = _1980 & _368;
    assign _2017 = _1981 & _2016;
    assign _2019 = _2017 & _2018;
    always @(posedge _397) begin
        if (_395)
            _2022 <= _1199;
        else
            _2022 <= _2019;
    end
    assign _1977 = g_bitpos_0 == _2613;
    assign _1968 = g_cnt_0[5:0];
    assign _1969 = _1968 < _188;
    assign _1970 = ~ _1969;
    assign _1964 = g_cnt_0[15:6];
    assign _1966 = _1964 == _1211;
    assign _1967 = ~ _1966;
    assign _1971 = _1967 | _1970;
    assign _5066 = ~ _364;
    assign _5067 = _368 & _5066;
    assign _5068 = _5067 | _1983;
    assign _5071 = _5068 ? _1347 : _1348;
    assign _5059 = ~ _2005;
    assign _5060 = _1997 & _5059;
    assign _5061 = _745 | _5060;
    assign _5062 = _5061 | _5051;
    assign _5064 = _5062 ? _1348 : _5058;
    assign _5045 = g_run_0 + _2321;
    assign _5042 = g_run_0 + _2321;
    assign _5038 = vdd == g_last_0;
    assign _5036 = g_run_0 == _1207;
    assign _5037 = ~ _5036;
    assign _5039 = _5037 & _5038;
    assign _5043 = _5039 ? _5042 : _2321;
    assign _5034 = _344 == _1348;
    assign _5046 = _5034 ? _5045 : _5043;
    assign _5047 = _5046 == _180;
    assign _5028 = g_run_0 + _2321;
    assign _5024 = gnd == g_last_0;
    assign _5022 = g_run_0 == _1207;
    assign _5023 = ~ _5022;
    assign _5025 = _5023 & _5024;
    assign _5029 = _5025 ? _5028 : _2321;
    assign _5020 = _344 == _1348;
    assign _5031 = _5020 ? _1207 : _5029;
    assign _5032 = _5031 == _180;
    assign _5048 = _2073 ? _5047 : _5032;
    assign _5049 = _1942 & _5048;
    assign _5050 = ~ _5049;
    assign _5016 = g_left_0 == _3721;
    assign _5014 = g_left_0 == _1330;
    assign _5017 = _3774 ? _5016 : _5014;
    assign _5009 = g_cnt_0 + _5343;
    assign _5010 = _5009 == _1961;
    assign _5007 = g_cnt_0 == _1961;
    assign _5011 = _1963 ? _5010 : _5007;
    assign _5005 = ~ _2320;
    assign _5006 = _1939 & _5005;
    assign _5012 = _5006 & _5011;
    assign _5018 = _5012 & _5017;
    assign _5051 = _5018 & _5050;
    assign _5053 = _5051 ? _2722 : _5004;
    assign _5055 = _2320 ? _3346 : _5053;
    assign _5001 = _2005 ? _4999 : _2722;
    assign _4995 = _1782 & _1780;
    assign _4997 = _4995 ? _1348 : g_mode_0;
    assign _4999 = _1985 ? _1348 : _4997;
    assign _5002 = _1997 ? _5001 : _4999;
    assign _4077 = _2005 ? _4076 : _3844;
    assign _4078 = _1997 ? _4077 : _3844;
    assign _173 = _4078;
    always @(posedge _397) begin
        if (_395)
            _3844 <= _1199;
        else
            _3844 <= _173;
    end
    assign _4090 = ~ _4076;
    assign _4088 = ~ f_lane0_out;
    assign _4089 = _4076 ? f_lane0_out : _4088;
    always @* begin
        case (_362)
        0:
            _4091 <= _4076;
        1:
            _4091 <= _4089;
        2:
            _4091 <= _4090;
        default:
            _4091 <= _4076;
        endcase
    end
    assign _4092 = _2005 ? _4091 : _2570;
    assign _4093 = _1997 ? _4092 : f_lane0_out;
    assign _4085 = ~ _1996;
    assign _4082 = _362 == _1348;
    assign _4079 = ~ _368;
    assign _4080 = _1760 & _4079;
    assign _4083 = _4080 & _4082;
    assign _4084 = _4083 & _1938;
    assign _4086 = _4084 & _4085;
    assign _4094 = _4086 ? _3844 : _4093;
    assign _4096 = _2304 ? _2570 : _4094;
    assign _4098 = _1980 ? _2570 : _4096;
    assign _4100 = _2289 ? _2570 : _4098;
    assign _4102 = _2287 ? _2570 : _4100;
    assign _174 = _4102;
    always @(posedge _397) begin
        if (_395)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _174;
    end
    assign _2302 = _1773 == f_lane0_out;
    assign _2303 = ~ _2302;
    assign _1916 = _1910 == _1306;
    assign _1913 = _1831 == _1910;
    assign _1904 = _358[15:2];
    assign _1905 = { _3346,
                     _1904 };
    assign _1901 = _358[15:1];
    assign _1902 = { _1199,
                     _1901 };
    assign _1906 = _1902 + _1905;
    assign _1898 = _358[15:1];
    assign _1899 = { _1199,
                     _1898 };
    assign _1896 = _368 & _1784;
    assign _1907 = _1896 ? _1906 : _1899;
    always @(posedge _397) begin
        if (_395)
            _1910 <= _1306;
        else
            _1910 <= _1907;
    end
    assign _1911 = g_ph_0 == _1910;
    assign _1895 = ~ _1894;
    assign _1912 = _1895 & _1911;
    assign _1887 = ~ g_hoff_0;
    assign _1864 = _1861[17:0];
    assign _1860 = 19'b0000000000000000000;
    assign _1858 = _1798 + _1800;
    always @(posedge _397) begin
        if (_395)
            _1861 <= _1860;
        else
            _1861 <= _1858;
    end
    assign _1862 = _1861[18:18];
    assign _1863 = ~ _1862;
    assign _1865 = { _1863,
                     _1864 };
    assign _1856 = _1848[17:0];
    assign _1854 = _1848[18:18];
    assign _1855 = ~ _1854;
    assign _1857 = { _1855,
                     _1856 };
    assign _1866 = _1857 < _1865;
    assign _1851 = _1848[17:0];
    assign _1846 = ~ _1826;
    assign _1845 = ~ _1844;
    assign _1847 = _1845 & _1846;
    assign _1841 = { gnd,
                     g_ph_0 };
    assign _1834 = g_ph_0 == _1306;
    assign _1835 = { _1834,
                     _1834 };
    assign _1836 = { _1835,
                     _1835 };
    assign _1837 = { _1836,
                     _1836 };
    assign _1838 = { _1837,
                     _1837 };
    assign _1839 = { _1838,
                     _1834 };
    assign _1832 = { gnd,
                     _1831 };
    assign _1840 = _1832 | _1839;
    assign _1825 = ~ _1824;
    assign _4987 = ~ g_hoff_0;
    assign _4984 = _1782 & _1780;
    assign _4985 = _4984 & _1784;
    assign _4986 = _4985 ? _1824 : g_hoff_0;
    assign _1890 = _1874 < g_ph_0;
    assign _1891 = ~ _1890;
    assign _1831 = g_ph_0 - _5343;
    assign _4970 = g_ph_0 + _5343;
    assign _4971 = _1894 ? _4970 : g_ph_0;
    assign _4972 = _1888 ? _1831 : _4971;
    assign _4974 = _1787 ? _1306 : _4972;
    assign _4976 = _4974 + _5343;
    assign _4134 = _4130 == _1266;
    assign _4126 = { gnd,
                     _358 };
    always @(posedge _397) begin
        if (_395)
            _4129 <= _1266;
        else
            _4129 <= _4126;
    end
    assign _4121 = 17'b00000000000000001;
    assign _4120 = { gnd,
                     _358 };
    assign _4122 = _4120 - _4121;
    always @(posedge _397) begin
        if (_395)
            _4125 <= _1266;
        else
            _4125 <= _4122;
    end
    assign _176 = host_lane0_div_frac;
    assign _4138 = { gnd,
                     _176 };
    assign _4140 = _4139[7:0];
    assign _4141 = _4136 ? _4140 : _4111;
    assign _4142 = _4108 ? _4141 : _4111;
    assign _4144 = _2289 ? _1356 : _4142;
    assign _177 = _4144;
    always @(posedge _397) begin
        if (_395)
            _4111 <= _1356;
        else
            _4111 <= _177;
    end
    assign _4137 = { gnd,
                     _4111 };
    assign _4139 = _4137 + _4138;
    assign _4145 = _4139[8:8];
    assign _4146 = _4136 ? _4145 : g_extra;
    assign _4147 = _4108 ? _4146 : g_extra;
    assign _4149 = _2289 ? _1199 : _4147;
    assign _178 = _4149;
    always @(posedge _397) begin
        if (_395)
            g_extra <= _1199;
        else
            g_extra <= _178;
    end
    assign _4130 = g_extra ? _4129 : _4125;
    assign _4116 = { gnd,
                     g_ph_0 };
    assign _4131 = _4116 == _4130;
    assign _4114 = ~ _1894;
    assign _4113 = ~ _1888;
    assign _4115 = _4113 & _4114;
    assign _4132 = _4115 & _4131;
    assign _4135 = _1787 ? _4134 : _4132;
    assign _4112 = ~ _364;
    assign _4136 = _4112 & _4135;
    assign _4978 = _4136 ? _1306 : _4976;
    assign _4107 = ~ _364;
    assign _4967 = ~ _2047;
    assign _4960 = _2193 ? _2570 : _2188;
    assign _2543 = ~ _2542;
    assign _2536 = g_bitpos_0 == _1207;
    assign _180 = host_lane0_stuff_len;
    assign _4949 = g_run_0 + _2321;
    assign _4950 = _2073 ? _4949 : _1207;
    assign _4945 = g_run_0 + _2321;
    assign _4941 = _2073 == g_last_0;
    assign _4939 = g_run_0 == _1207;
    assign _4940 = ~ _4939;
    assign _4942 = _4940 & _4941;
    assign _4946 = _4942 ? _4945 : _2321;
    assign _4937 = _344 == _1348;
    assign _4951 = _4937 ? _4950 : _4946;
    assign _4952 = _2320 ? _4935 : _4951;
    assign _4931 = g_run_0 + _2321;
    assign _4932 = _4076 ? _4931 : _1207;
    assign _4927 = g_run_0 + _2321;
    assign _4923 = _4076 == g_last_0;
    assign _4921 = g_run_0 == _1207;
    assign _4922 = ~ _4921;
    assign _4924 = _4922 & _4923;
    assign _4928 = _4924 ? _4927 : _2321;
    assign _4919 = _344 == _1348;
    assign _4933 = _4919 ? _4932 : _4928;
    assign _4165 = _4164 ? _4162 : g_lim;
    assign _4166 = g_len_cap ? _4165 : g_lim;
    assign _181 = _4166;
    always @(posedge _397) begin
        if (_395)
            g_lim <= _1356;
        else
            g_lim <= _181;
    end
    assign _1960 = { _1356,
                     g_lim };
    assign _183 = host_lane0_frame_bits;
    assign _3752 = g_sr[14:0];
    assign _3753 = { _3752,
                     _2073 };
    assign _4167 = _1948 ? _3753 : g_sr;
    assign _4168 = _2320 ? g_sr : _4167;
    assign _4169 = _1939 ? _4168 : g_sr;
    assign _4171 = _2289 ? _1306 : _4169;
    assign _184 = _4171;
    always @(posedge _397) begin
        if (_395)
            g_sr <= _1306;
        else
            g_sr <= _184;
    end
    assign _4157 = g_sr[3:0];
    assign _186 = host_lane0_len_max;
    assign _4158 = _186 < _4157;
    assign _4159 = _4158 ? _186 : _4157;
    assign _4161 = { _1199,
                     _4159,
                     _1207 };
    assign _188 = host_lane0_skip;
    assign _4155 = { _3346,
                     _188 };
    assign _4162 = _4155 + _4161;
    assign _4163 = { _1356,
                     _4162 };
    assign _4164 = _4163 < _183;
    assign _4192 = _4164 ? _2570 : g_len_known;
    assign _4178 = g_cnt_0[5:0];
    assign _4179 = _4178 == _328;
    assign _4174 = g_cnt_0[15:6];
    assign _4176 = _4174 == _1211;
    assign _4172 = ~ _330;
    assign _190 = host_lane0_len_en;
    assign _4173 = _190 & _4172;
    assign _4177 = _4173 & _4176;
    assign _4180 = _4177 & _4179;
    assign _4182 = _4180 ? _2570 : g_len_cap;
    assign _4183 = _1963 ? _4182 : g_len_cap;
    assign _4184 = _1948 ? _4183 : g_len_cap;
    assign _4185 = _2320 ? g_len_cap : _4184;
    assign _4186 = _1939 ? _4185 : g_len_cap;
    assign _4188 = g_len_cap ? _1199 : _4186;
    assign _4190 = _2289 ? _1199 : _4188;
    assign _191 = _4190;
    always @(posedge _397) begin
        if (_395)
            g_len_cap <= _1199;
        else
            g_len_cap <= _191;
    end
    assign _4193 = g_len_cap ? _4192 : g_len_known;
    assign _4195 = _2289 ? _1199 : _4193;
    assign _192 = _4195;
    always @(posedge _397) begin
        if (_395)
            g_len_known <= _1199;
        else
            g_len_known <= _192;
    end
    assign _1961 = g_len_known ? _1960 : _183;
    assign _4911 = g_cnt_0 + _5343;
    assign _4912 = _1963 ? _4911 : _4909;
    assign _4913 = _1948 ? _4912 : _4909;
    assign _4886 = _2320 ? _4885 : _2073;
    assign _4073 = _4065[7:7];
    assign _4072 = _4065[6:6];
    assign _4071 = _4065[5:5];
    assign _4070 = _4065[4:4];
    assign _4069 = _4065[3:3];
    assign _4068 = _4065[2:2];
    assign _4067 = _4065[1:1];
    assign _4063 = _4055[7:7];
    assign _4062 = _4055[6:6];
    assign _4061 = _4055[5:5];
    assign _4060 = _4055[4:4];
    assign _4059 = _4055[3:3];
    assign _4058 = _4055[2:2];
    assign _4057 = _4055[1:1];
    assign _4199 = _2193 ? _2283 : _4198;
    assign _193 = _4199;
    always @(posedge _397) begin
        if (_395)
            _4198 <= _1356;
        else
            _4198 <= _193;
    end
    assign _194 = _4198;
    assign _4048 = _3860 == _3338;
    assign _4049 = _3857 & _4048;
    always @(posedge _397) begin
        if (_395)
            _4050 <= _1356;
        else
            if (_4049)
                _4050 <= _3850;
    end
    assign _4042 = _3860 == _3332;
    assign _4043 = _3857 & _4042;
    always @(posedge _397) begin
        if (_395)
            _4044 <= _1356;
        else
            if (_4043)
                _4044 <= _3850;
    end
    assign _4036 = _3860 == _3326;
    assign _4037 = _3857 & _4036;
    always @(posedge _397) begin
        if (_395)
            _4038 <= _1356;
        else
            if (_4037)
                _4038 <= _3850;
    end
    assign _4030 = _3860 == _3320;
    assign _4031 = _3857 & _4030;
    always @(posedge _397) begin
        if (_395)
            _4032 <= _1356;
        else
            if (_4031)
                _4032 <= _3850;
    end
    assign _4024 = _3860 == _3314;
    assign _4025 = _3857 & _4024;
    always @(posedge _397) begin
        if (_395)
            _4026 <= _1356;
        else
            if (_4025)
                _4026 <= _3850;
    end
    assign _4018 = _3860 == _3308;
    assign _4019 = _3857 & _4018;
    always @(posedge _397) begin
        if (_395)
            _4020 <= _1356;
        else
            if (_4019)
                _4020 <= _3850;
    end
    assign _4012 = _3860 == _3302;
    assign _4013 = _3857 & _4012;
    always @(posedge _397) begin
        if (_395)
            _4014 <= _1356;
        else
            if (_4013)
                _4014 <= _3850;
    end
    assign _4006 = _3860 == _3296;
    assign _4007 = _3857 & _4006;
    always @(posedge _397) begin
        if (_395)
            _4008 <= _1356;
        else
            if (_4007)
                _4008 <= _3850;
    end
    assign _4000 = _3860 == _3290;
    assign _4001 = _3857 & _4000;
    always @(posedge _397) begin
        if (_395)
            _4002 <= _1356;
        else
            if (_4001)
                _4002 <= _3850;
    end
    assign _3994 = _3860 == _3284;
    assign _3995 = _3857 & _3994;
    always @(posedge _397) begin
        if (_395)
            _3996 <= _1356;
        else
            if (_3995)
                _3996 <= _3850;
    end
    assign _3988 = _3860 == _3278;
    assign _3989 = _3857 & _3988;
    always @(posedge _397) begin
        if (_395)
            _3990 <= _1356;
        else
            if (_3989)
                _3990 <= _3850;
    end
    assign _3982 = _3860 == _3272;
    assign _3983 = _3857 & _3982;
    always @(posedge _397) begin
        if (_395)
            _3984 <= _1356;
        else
            if (_3983)
                _3984 <= _3850;
    end
    assign _3976 = _3860 == _3266;
    assign _3977 = _3857 & _3976;
    always @(posedge _397) begin
        if (_395)
            _3978 <= _1356;
        else
            if (_3977)
                _3978 <= _3850;
    end
    assign _3970 = _3860 == _3260;
    assign _3971 = _3857 & _3970;
    always @(posedge _397) begin
        if (_395)
            _3972 <= _1356;
        else
            if (_3971)
                _3972 <= _3850;
    end
    assign _3964 = _3860 == _3254;
    assign _3965 = _3857 & _3964;
    always @(posedge _397) begin
        if (_395)
            _3966 <= _1356;
        else
            if (_3965)
                _3966 <= _3850;
    end
    assign _3958 = _3860 == _3248;
    assign _3959 = _3857 & _3958;
    always @(posedge _397) begin
        if (_395)
            _3960 <= _1356;
        else
            if (_3959)
                _3960 <= _3850;
    end
    assign _3952 = _3860 == _3242;
    assign _3953 = _3857 & _3952;
    always @(posedge _397) begin
        if (_395)
            _3954 <= _1356;
        else
            if (_3953)
                _3954 <= _3850;
    end
    assign _3946 = _3860 == _3236;
    assign _3947 = _3857 & _3946;
    always @(posedge _397) begin
        if (_395)
            _3948 <= _1356;
        else
            if (_3947)
                _3948 <= _3850;
    end
    assign _3940 = _3860 == _3230;
    assign _3941 = _3857 & _3940;
    always @(posedge _397) begin
        if (_395)
            _3942 <= _1356;
        else
            if (_3941)
                _3942 <= _3850;
    end
    assign _3934 = _3860 == _3224;
    assign _3935 = _3857 & _3934;
    always @(posedge _397) begin
        if (_395)
            _3936 <= _1356;
        else
            if (_3935)
                _3936 <= _3850;
    end
    assign _3928 = _3860 == _3218;
    assign _3929 = _3857 & _3928;
    always @(posedge _397) begin
        if (_395)
            _3930 <= _1356;
        else
            if (_3929)
                _3930 <= _3850;
    end
    assign _3922 = _3860 == _3212;
    assign _3923 = _3857 & _3922;
    always @(posedge _397) begin
        if (_395)
            _3924 <= _1356;
        else
            if (_3923)
                _3924 <= _3850;
    end
    assign _3916 = _3860 == _3206;
    assign _3917 = _3857 & _3916;
    always @(posedge _397) begin
        if (_395)
            _3918 <= _1356;
        else
            if (_3917)
                _3918 <= _3850;
    end
    assign _3910 = _3860 == _3200;
    assign _3911 = _3857 & _3910;
    always @(posedge _397) begin
        if (_395)
            _3912 <= _1356;
        else
            if (_3911)
                _3912 <= _3850;
    end
    assign _3904 = _3860 == _3194;
    assign _3905 = _3857 & _3904;
    always @(posedge _397) begin
        if (_395)
            _3906 <= _1356;
        else
            if (_3905)
                _3906 <= _3850;
    end
    assign _3898 = _3860 == _3188;
    assign _3899 = _3857 & _3898;
    always @(posedge _397) begin
        if (_395)
            _3900 <= _1356;
        else
            if (_3899)
                _3900 <= _3850;
    end
    assign _3892 = _3860 == _3182;
    assign _3893 = _3857 & _3892;
    always @(posedge _397) begin
        if (_395)
            _3894 <= _1356;
        else
            if (_3893)
                _3894 <= _3850;
    end
    assign _3886 = _3860 == _3176;
    assign _3887 = _3857 & _3886;
    always @(posedge _397) begin
        if (_395)
            _3888 <= _1356;
        else
            if (_3887)
                _3888 <= _3850;
    end
    assign _3880 = _3860 == _3170;
    assign _3881 = _3857 & _3880;
    always @(posedge _397) begin
        if (_395)
            _3882 <= _1356;
        else
            if (_3881)
                _3882 <= _3850;
    end
    assign _3874 = _3860 == _3164;
    assign _3875 = _3857 & _3874;
    always @(posedge _397) begin
        if (_395)
            _3876 <= _1356;
        else
            if (_3875)
                _3876 <= _3850;
    end
    assign _3868 = _3860 == _2735;
    assign _3869 = _3857 & _3868;
    always @(posedge _397) begin
        if (_395)
            _3870 <= _1356;
        else
            if (_3869)
                _3870 <= _3850;
    end
    assign _4201 = _3860 + _2735;
    assign _4202 = _3857 ? _4201 : _3860;
    assign _195 = _4202;
    always @(posedge _397) begin
        if (_395)
            _3860 <= _2733;
        else
            _3860 <= _195;
    end
    assign _3862 = _3860 == _2733;
    assign _3863 = _3857 & _3862;
    assign f_pkt_pd0 = _1978 ? _2077 : g_byte_0;
    assign _4210 = _4209 ? f_pkt_pd1 : _4207;
    assign _4208 = _4204 ? f_pkt_pd1 : _4207;
    assign _4211 = _2415 ? _4210 : _4208;
    assign _196 = _4211;
    always @(posedge _397) begin
        if (_395)
            _4207 <= _1356;
        else
            _4207 <= _196;
    end
    assign f_pkt_pd1 = _1641 ? _1756 : g_byte;
    assign _4252 = _2408 ? _4207 : f_pkt_pd1;
    assign _4219 = _4218 ? _728 : _4216;
    assign _4217 = _4213 ? _728 : _4216;
    assign _4220 = _2471 ? _4219 : _4217;
    assign _197 = _4220;
    always @(posedge _397) begin
        if (_395)
            _4216 <= _1356;
        else
            _4216 <= _197;
    end
    assign _4237 = _728[6:0];
    assign _4238 = { _4237,
                     _4234 };
    assign _4235 = _728[7:1];
    assign _4233 = _442[7:7];
    assign _4232 = _442[6:6];
    assign _4231 = _442[5:5];
    assign _4230 = _442[4:4];
    assign _4229 = _442[3:3];
    assign _4228 = _442[2:2];
    assign _4227 = _442[1:1];
    assign _4226 = _442[0:0];
    assign _4224 = _844[102:100];
    assign _4223 = _838[102:100];
    assign _4222 = _832[102:100];
    assign _4221 = _435[102:100];
    always @* begin
        case (f_winner)
        0:
            _4225 <= _4221;
        1:
            _4225 <= _4222;
        2:
            _4225 <= _4223;
        default:
            _4225 <= _4224;
        endcase
    end
    always @* begin
        case (_4225)
        0:
            _4234 <= _4226;
        1:
            _4234 <= _4227;
        2:
            _4234 <= _4228;
        3:
            _4234 <= _4229;
        4:
            _4234 <= _4230;
        5:
            _4234 <= _4231;
        6:
            _4234 <= _4232;
        default:
            _4234 <= _4233;
        endcase
    end
    assign _4236 = { _4234,
                     _4235 };
    always @* begin
        case (_2458)
        0:
            _4239 <= _728;
        1:
            _4239 <= _4236;
        2:
            _4239 <= _4238;
        default:
            _4239 <= _728;
        endcase
    end
    assign _4240 = _2451 ? _4239 : _728;
    assign _198 = _4240;
    always @(posedge _397) begin
        if (_395)
            _728 <= _1356;
        else
            _728 <= _198;
    end
    assign _4218 = _2447 & f_eng_push;
    assign _4244 = _4218 ? _2447 : _1199;
    assign _4212 = ~ _2447;
    assign _4213 = _4212 & f_eng_push;
    assign _4242 = _4213 ? _2570 : _2447;
    assign _2455 = _844[97:96];
    assign _2454 = _838[97:96];
    assign _2453 = _832[97:96];
    assign _2452 = _435[97:96];
    always @* begin
        case (f_winner)
        0:
            _2456 <= _2452;
        1:
            _2456 <= _2453;
        2:
            _2456 <= _2454;
        default:
            _2456 <= _2455;
        endcase
    end
    assign _2458 = _2450 ? _3346 : _2456;
    assign _2460 = _2458 == _2722;
    assign _2461 = _2451 & _2460;
    always @(posedge _397) begin
        if (_395)
            f_eng_push <= _1199;
        else
            f_eng_push <= _2461;
    end
    assign _2470 = _2447 | f_eng_push;
    assign _2467 = _2408 | _2411;
    assign _2468 = ~ _2467;
    assign _2466 = ~ _2376;
    assign _2469 = _2466 & _2468;
    assign _2471 = _2469 & _2470;
    assign _4245 = _2471 ? _4244 : _4242;
    assign _199 = _4245;
    always @(posedge _397) begin
        if (_395)
            _2447 <= _1199;
        else
            _2447 <= _199;
    end
    assign _4251 = _2447 ? _4216 : _728;
    assign _4209 = _2408 & _2411;
    assign _4249 = _4209 ? _2408 : _1199;
    assign _2409 = _302 & _314;
    assign _2410 = ~ _2409;
    assign _2411 = _1686 & _2410;
    assign _4203 = ~ _2408;
    assign _4204 = _4203 & _2411;
    assign _4247 = _4204 ? _2570 : _2408;
    assign _4250 = _2415 ? _4249 : _4247;
    assign _200 = _4250;
    always @(posedge _397) begin
        if (_395)
            _2408 <= _1199;
        else
            _2408 <= _200;
    end
    assign _2414 = _2408 | _2411;
    assign _2413 = ~ _2376;
    assign _2415 = _2413 & _2414;
    assign _4253 = _2415 ? _4252 : _4251;
    assign _4254 = _2376 ? f_pkt_pd0 : _4253;
    assign _201 = _4254;
    assign _202 = _201;
    assign _204 = host_tx_data;
    assign _3850 = _373 ? _202 : _204;
    always @(posedge _397) begin
        if (_395)
            _3864 <= _1356;
        else
            if (_3863)
                _3864 <= _3850;
    end
    assign _4796 = _3849 + _2735;
    assign _4793 = ~ _731;
    assign _2561 = ~ _314;
    assign _2562 = _302 & _2561;
    assign _2563 = ~ _2562;
    assign _2559 = ~ _2558;
    assign _1650 = ~ _314;
    assign _4782 = ~ _312;
    assign _4783 = _314 & _4782;
    assign _4784 = _4783 | _1646;
    assign _4787 = _4784 ? _1347 : _1348;
    assign _4775 = ~ _1668;
    assign _4776 = _1660 & _4775;
    assign _4777 = _759 | _4776;
    assign _4778 = _4777 | _4767;
    assign _4780 = _4778 ? _1348 : _4774;
    assign _4761 = g_run + _2321;
    assign _4758 = g_run + _2321;
    assign _4754 = vdd == g_last;
    assign _4752 = g_run == _1207;
    assign _4753 = ~ _4752;
    assign _4755 = _4753 & _4754;
    assign _4759 = _4755 ? _4758 : _2321;
    assign _4750 = _279 == _1348;
    assign _4762 = _4750 ? _4761 : _4759;
    assign _4763 = _4762 == _218;
    assign _4744 = g_run + _2321;
    assign _4740 = gnd == g_last;
    assign _4738 = g_run == _1207;
    assign _4739 = ~ _4738;
    assign _4741 = _4739 & _4740;
    assign _4745 = _4741 ? _4744 : _2321;
    assign _4736 = _279 == _1348;
    assign _4747 = _4736 ? _1207 : _4745;
    assign _4748 = _4747 == _218;
    assign _4764 = _1752 ? _4763 : _4748;
    assign _4765 = _1605 & _4764;
    assign _4766 = ~ _4765;
    assign _4732 = g_left == _3721;
    assign _4730 = g_left == _1330;
    assign _4733 = _3698 ? _4732 : _4730;
    assign _4725 = g_cnt + _5343;
    assign _4726 = _4725 == _1624;
    assign _4723 = g_cnt == _1624;
    assign _4727 = _1626 ? _4726 : _4723;
    assign _4721 = ~ _2363;
    assign _4722 = _1602 & _4721;
    assign _4728 = _4722 & _4727;
    assign _4734 = _4728 & _4733;
    assign _4767 = _4734 & _4766;
    assign _4769 = _4767 ? _2722 : _4720;
    assign _4771 = _2363 ? _3346 : _4769;
    assign _4717 = _1668 ? _4715 : _2722;
    assign _4711 = _1442 & _1440;
    assign _4713 = _4711 ? _1348 : g_mode;
    assign _4715 = _1648 ? _1348 : _4713;
    assign _4718 = _1660 ? _4717 : _4715;
    assign _4285 = _1668 ? _4284 : _4257;
    assign _4286 = _1660 ? _4285 : _4257;
    assign _205 = _4286;
    always @(posedge _397) begin
        if (_395)
            _4257 <= _1199;
        else
            _4257 <= _205;
    end
    assign _4298 = ~ _4284;
    assign _4296 = ~ f_lane1_out;
    assign _4297 = _4284 ? f_lane1_out : _4296;
    always @* begin
        case (_308)
        0:
            _4299 <= _4284;
        1:
            _4299 <= _4297;
        2:
            _4299 <= _4298;
        default:
            _4299 <= _4284;
        endcase
    end
    assign _4300 = _1668 ? _4299 : _2570;
    assign _4301 = _1660 ? _4300 : f_lane1_out;
    assign _1656 = g_ph == _1306;
    assign _1653 = ~ _1557;
    assign _1652 = ~ _1551;
    assign _1654 = _1652 & _1653;
    assign _1657 = _1654 & _1656;
    assign _1658 = _1447 ? vdd : _1657;
    assign _1659 = _312 ? _1600 : _1658;
    assign _4293 = ~ _1659;
    assign _4290 = _308 == _1348;
    assign _4287 = ~ _314;
    assign _4288 = _1420 & _4287;
    assign _4291 = _4288 & _4290;
    assign _4292 = _4291 & _1601;
    assign _4294 = _4292 & _4293;
    assign _4302 = _4294 ? _4257 : _4301;
    assign _4304 = _2347 ? _2570 : _4302;
    assign _4306 = _1643 ? _2570 : _4304;
    assign _4308 = _2332 ? _2570 : _4306;
    assign _4310 = _2330 ? _2570 : _4308;
    assign _206 = _4310;
    always @(posedge _397) begin
        if (_395)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _206;
    end
    assign _2345 = _1433 == f_lane1_out;
    assign _2346 = ~ _2345;
    assign _2339 = _308 == _1348;
    assign _2340 = ~ _2339;
    assign _2336 = ~ _312;
    assign _208 = host_lane1_readback;
    assign _2333 = ~ _314;
    assign _2334 = _1420 & _2333;
    assign _2335 = _2334 & _208;
    assign _2337 = _2335 & _2336;
    assign _2341 = _2337 & _2340;
    assign _2342 = _2341 & _1601;
    assign _2347 = _2342 & _2346;
    assign _4720 = _2347 ? _3346 : _4718;
    assign _1598 = ~ _1592;
    assign _1599 = _1595 & _1598;
    always @(posedge _397) begin
        if (_395)
            _1595 <= _1199;
        else
            _1595 <= _1592;
    end
    assign _1596 = ~ _1595;
    assign _1588 = _439[7:7];
    assign _1587 = _439[6:6];
    assign _1586 = _439[5:5];
    assign _1585 = _439[4:4];
    assign _1584 = _439[3:3];
    assign _1583 = _439[2:2];
    assign _1582 = _439[1:1];
    assign _1581 = _439[0:0];
    assign _210 = host_lane1_clk_pin;
    always @* begin
        case (_210)
        0:
            _1589 <= _1581;
        1:
            _1589 <= _1582;
        2:
            _1589 <= _1583;
        3:
            _1589 <= _1584;
        4:
            _1589 <= _1585;
        5:
            _1589 <= _1586;
        6:
            _1589 <= _1587;
        default:
            _1589 <= _1588;
        endcase
    end
    always @(posedge _397) begin
        if (_395)
            _1592 <= _1199;
        else
            _1592 <= _1589;
    end
    assign _1597 = _1592 & _1596;
    assign _212 = host_lane1_clk_edge;
    assign _1600 = _212 ? _1599 : _1597;
    assign _1579 = _1573 == _1306;
    assign _1576 = _1494 == _1573;
    assign _1567 = _306[15:2];
    assign _1568 = { _3346,
                     _1567 };
    assign _1564 = _306[15:1];
    assign _1565 = { _1199,
                     _1564 };
    assign _1569 = _1565 + _1568;
    assign _1561 = _306[15:1];
    assign _1562 = { _1199,
                     _1561 };
    assign _1559 = _314 & _1444;
    assign _1570 = _1559 ? _1569 : _1562;
    always @(posedge _397) begin
        if (_395)
            _1573 <= _1306;
        else
            _1573 <= _1570;
    end
    assign _1574 = g_ph == _1573;
    assign _1558 = ~ _1557;
    assign _1575 = _1558 & _1574;
    assign _1550 = ~ g_hoff;
    assign _1527 = _1524[17:0];
    assign _1521 = _1458 + _1460;
    always @(posedge _397) begin
        if (_395)
            _1524 <= _1860;
        else
            _1524 <= _1521;
    end
    assign _1525 = _1524[18:18];
    assign _1526 = ~ _1525;
    assign _1528 = { _1526,
                     _1527 };
    assign _1519 = _1511[17:0];
    assign _1517 = _1511[18:18];
    assign _1518 = ~ _1517;
    assign _1520 = { _1518,
                     _1519 };
    assign _1529 = _1520 < _1528;
    assign _1514 = _1511[17:0];
    assign _1509 = ~ _1489;
    assign _1508 = ~ _1507;
    assign _1510 = _1508 & _1509;
    assign _1504 = { gnd,
                     g_ph };
    assign _1497 = g_ph == _1306;
    assign _1498 = { _1497,
                     _1497 };
    assign _1499 = { _1498,
                     _1498 };
    assign _1500 = { _1499,
                     _1499 };
    assign _1501 = { _1500,
                     _1500 };
    assign _1502 = { _1501,
                     _1497 };
    assign _1495 = { gnd,
                     _1494 };
    assign _1503 = _1495 | _1502;
    assign _1488 = ~ _1487;
    assign _4707 = ~ g_hoff;
    assign _4704 = _1442 & _1440;
    assign _4705 = _4704 & _1444;
    assign _4706 = _4705 ? _1487 : g_hoff;
    assign _1553 = _1537 < g_ph;
    assign _1554 = ~ _1553;
    assign _1494 = g_ph - _5343;
    assign _4690 = g_ph + _5343;
    assign _4691 = _1557 ? _4690 : g_ph;
    assign _4692 = _1551 ? _1494 : _4691;
    assign _4694 = _1447 ? _1306 : _4692;
    assign _4696 = _4694 + _5343;
    assign _4342 = _4338 == _1266;
    assign _4334 = { gnd,
                     _306 };
    always @(posedge _397) begin
        if (_395)
            _4337 <= _1266;
        else
            _4337 <= _4334;
    end
    assign _4328 = { gnd,
                     _306 };
    assign _4330 = _4328 - _4121;
    always @(posedge _397) begin
        if (_395)
            _4333 <= _1266;
        else
            _4333 <= _4330;
    end
    assign _214 = host_lane1_div_frac;
    assign _4346 = { gnd,
                     _214 };
    assign _4348 = _4347[7:0];
    assign _4349 = _4344 ? _4348 : _4319;
    assign _4350 = _4316 ? _4349 : _4319;
    assign _4352 = _2332 ? _1356 : _4350;
    assign _215 = _4352;
    always @(posedge _397) begin
        if (_395)
            _4319 <= _1356;
        else
            _4319 <= _215;
    end
    assign _4345 = { gnd,
                     _4319 };
    assign _4347 = _4345 + _4346;
    assign _4353 = _4347[8:8];
    assign _4354 = _4344 ? _4353 : g_extra_0;
    assign _4355 = _4316 ? _4354 : g_extra_0;
    assign _4357 = _2332 ? _1199 : _4355;
    assign _216 = _4357;
    always @(posedge _397) begin
        if (_395)
            g_extra_0 <= _1199;
        else
            g_extra_0 <= _216;
    end
    assign _4338 = g_extra_0 ? _4337 : _4333;
    assign _4324 = { gnd,
                     g_ph };
    assign _4339 = _4324 == _4338;
    assign _1556 = _1531 & _1555;
    assign _1557 = _1556 & g_hoff;
    assign _4322 = ~ _1557;
    assign _4321 = ~ _1551;
    assign _4323 = _4321 & _4322;
    assign _4340 = _4323 & _4339;
    assign _4343 = _1447 ? _4342 : _4340;
    assign _4320 = ~ _312;
    assign _4344 = _4320 & _4343;
    assign _4698 = _4344 ? _1306 : _4696;
    assign _4315 = ~ _312;
    assign _4687 = ~ _1726;
    assign _2225 = f_pkt_tx_req1 | _2224;
    assign _2201 = f_pkt_tx_req0 | _2198;
    assign _2202 = ~ _2201;
    assign _4667 = f_pkt_gh & _4410;
    assign _4614 = f_pkt_wr1 ? _1199 : f_pkt_wv1;
    assign _1710 = _1708 == _1347;
    assign f_pkt_wr1 = f_rmw_go & _1710;
    assign _1692 = ~ f_pkt_wv1;
    assign _1712 = _1692 | f_pkt_wr1;
    assign _1687 = _302 & _314;
    assign _1681 = ~ _1641;
    assign _1675 = g_bitpos + _2321;
    assign _1670 = ~ _1610;
    assign g_tx_bit_0 = _1660 & _1668;
    assign _1671 = g_tx_bit_0 & _1670;
    assign _1672 = _1671 & g_data_left;
    assign _1673 = _1635 | _1672;
    assign _1676 = _1673 ? _1675 : g_bitpos;
    assign _1678 = _1676 == _1207;
    assign _1679 = ~ _1678;
    assign _1644 = _1643 & _314;
    assign _1680 = _1644 & _1679;
    assign _1682 = _1680 & _1681;
    always @(posedge _397) begin
        if (_395)
            _1685 <= _1199;
        else
            _1685 <= _1682;
    end
    assign _1640 = g_bitpos == _2613;
    assign _1631 = g_cnt[5:0];
    assign _1632 = _1631 < _226;
    assign _1633 = ~ _1632;
    assign _1627 = g_cnt[15:6];
    assign _1629 = _1627 == _1211;
    assign _1630 = ~ _1629;
    assign _1634 = _1630 | _1633;
    assign _218 = host_lane1_stuff_len;
    assign _4606 = g_run + _2321;
    assign _4607 = _1752 ? _4606 : _1207;
    assign _4602 = g_run + _2321;
    assign _4598 = _1752 == g_last;
    assign _4596 = g_run == _1207;
    assign _4597 = ~ _4596;
    assign _4599 = _4597 & _4598;
    assign _4603 = _4599 ? _4602 : _2321;
    assign _4594 = _279 == _1348;
    assign _4608 = _4594 ? _4607 : _4603;
    assign _4609 = _2363 ? _4592 : _4608;
    assign _4588 = g_run + _2321;
    assign _4589 = _4284 ? _4588 : _1207;
    assign _4584 = g_run + _2321;
    assign _4580 = _4284 == g_last;
    assign _4578 = g_run == _1207;
    assign _4579 = ~ _4578;
    assign _4581 = _4579 & _4580;
    assign _4585 = _4581 ? _4584 : _2321;
    assign _4576 = _279 == _1348;
    assign _4590 = _4576 ? _4589 : _4585;
    assign _4373 = _4372 ? _4370 : g_lim_0;
    assign _4374 = g_len_cap_0 ? _4373 : g_lim_0;
    assign _219 = _4374;
    always @(posedge _397) begin
        if (_395)
            g_lim_0 <= _1356;
        else
            g_lim_0 <= _219;
    end
    assign _1623 = { _1356,
                     g_lim_0 };
    assign _221 = host_lane1_frame_bits;
    assign _3676 = g_sr_0[14:0];
    assign _3677 = { _3676,
                     _1752 };
    assign _4375 = _1611 ? _3677 : g_sr_0;
    assign _4376 = _2363 ? g_sr_0 : _4375;
    assign _4377 = _1602 ? _4376 : g_sr_0;
    assign _4379 = _2332 ? _1306 : _4377;
    assign _222 = _4379;
    always @(posedge _397) begin
        if (_395)
            g_sr_0 <= _1306;
        else
            g_sr_0 <= _222;
    end
    assign _4365 = g_sr_0[3:0];
    assign _224 = host_lane1_len_max;
    assign _4366 = _224 < _4365;
    assign _4367 = _4366 ? _224 : _4365;
    assign _4369 = { _1199,
                     _4367,
                     _1207 };
    assign _226 = host_lane1_skip;
    assign _4363 = { _3346,
                     _226 };
    assign _4370 = _4363 + _4369;
    assign _4371 = { _1356,
                     _4370 };
    assign _4372 = _4371 < _221;
    assign _4400 = _4372 ? _2570 : g_len_known_0;
    assign _4386 = g_cnt[5:0];
    assign _4387 = _4386 == _263;
    assign _4382 = g_cnt[15:6];
    assign _4384 = _4382 == _1211;
    assign _4380 = ~ _265;
    assign _228 = host_lane1_len_en;
    assign _4381 = _228 & _4380;
    assign _4385 = _4381 & _4384;
    assign _4388 = _4385 & _4387;
    assign _4390 = _4388 ? _2570 : g_len_cap_0;
    assign _4391 = _1626 ? _4390 : g_len_cap_0;
    assign _4392 = _1611 ? _4391 : g_len_cap_0;
    assign _4393 = _2363 ? g_len_cap_0 : _4392;
    assign _4394 = _1602 ? _4393 : g_len_cap_0;
    assign _4396 = g_len_cap_0 ? _1199 : _4394;
    assign _4398 = _2332 ? _1199 : _4396;
    assign _229 = _4398;
    always @(posedge _397) begin
        if (_395)
            g_len_cap_0 <= _1199;
        else
            g_len_cap_0 <= _229;
    end
    assign _4401 = g_len_cap_0 ? _4400 : g_len_known_0;
    assign _4403 = _2332 ? _1199 : _4401;
    assign _230 = _4403;
    always @(posedge _397) begin
        if (_395)
            g_len_known_0 <= _1199;
        else
            g_len_known_0 <= _230;
    end
    assign _1624 = g_len_known_0 ? _1623 : _221;
    assign _4568 = g_cnt + _5343;
    assign _4569 = _1626 ? _4568 : _4566;
    assign _4570 = _1611 ? _4569 : _4566;
    assign _4543 = _2363 ? _4542 : _1752;
    assign _4281 = _4273[7:7];
    assign _4280 = _4273[6:6];
    assign _4279 = _4273[5:5];
    assign _4278 = _4273[4:4];
    assign _4277 = _4273[3:3];
    assign _4276 = _4273[2:2];
    assign _4275 = _4273[1:1];
    assign _4271 = _4263[7:7];
    assign _4270 = _4263[6:6];
    assign _4269 = _4263[5:5];
    assign _4268 = _4263[4:4];
    assign _4267 = _4263[3:3];
    assign _4266 = _4263[2:2];
    assign _4265 = _4263[1:1];
    assign _2282 = _389[127:120];
    assign _2281 = _389[119:112];
    assign _2280 = _389[111:104];
    assign _2279 = _389[103:96];
    assign _2278 = _389[95:88];
    assign _2277 = _389[87:80];
    assign _2276 = _389[79:72];
    assign _2275 = _389[71:64];
    assign _2274 = _389[63:56];
    assign _2273 = _389[55:48];
    assign _2272 = _389[47:40];
    assign _2271 = _389[39:32];
    assign _2270 = _389[31:24];
    assign _2269 = _389[23:16];
    assign _2268 = _389[15:8];
    assign _2267 = _389[7:0];
    always @* begin
        case (_1708)
        0:
            _2089 <= f_pkt_wa0;
        1:
            _2089 <= f_pkt_wa1;
        2:
            _2089 <= _2088;
        default:
            _2089 <= _2088;
        endcase
    end
    assign _2243 = f_pkt_addr0[11:0];
    assign _4404 = f_pkt_addr0[11:0];
    assign _4405 = f_pkt_acc0 ? _4404 : f_pkt_wa0;
    assign _231 = _4405;
    always @(posedge _397) begin
        if (_395)
            f_pkt_wa0 <= _1363;
        else
            f_pkt_wa0 <= _231;
    end
    assign _2244 = f_pkt_tx_req0 ? _2243 : f_pkt_wa0;
    assign _2240 = f_pkt_addr1[11:0];
    assign _4406 = f_pkt_addr1[11:0];
    assign _4407 = f_pkt_acc1 ? _4406 : f_pkt_wa1;
    assign _232 = _4407;
    always @(posedge _397) begin
        if (_395)
            f_pkt_wa1 <= _1363;
        else
            f_pkt_wa1 <= _232;
    end
    assign _2241 = f_pkt_tx_req1 ? _2240 : f_pkt_wa1;
    assign _1413 = ~ f_sweeping;
    assign _234 = host_pkt_addr;
    assign _1401 = { gnd,
                     _234 };
    assign _1407 = _1401 < _1406;
    assign _1408 = _237 & _1407;
    assign _4411 = ~ _4410;
    assign _4412 = f_pkt_gh & _4411;
    assign _235 = _4412;
    always @(posedge _397) begin
        if (_395)
            _2260 <= _1199;
        else
            _2260 <= _235;
    end
    assign _4439 = _1708 == _1348;
    assign _4440 = f_rmw_go & _4439;
    assign _237 = host_pkt_we;
    assign _4413 = _1414 ? _237 : _4410;
    assign _238 = _4413;
    always @(posedge _397) begin
        if (_395)
            _4410 <= _1199;
        else
            _4410 <= _238;
    end
    assign _4436 = ~ _4410;
    assign _1724 = f_pkt_addr1 < _1406;
    assign _1725 = ~ _1724;
    assign _1719 = { gnd,
                     _1716 };
    assign _240 = host_pkt1_start;
    assign _1718 = { gnd,
                     _240 };
    assign f_pkt_addr1 = _1718 + _1719;
    assign _1721 = f_pkt_addr1[12:12];
    assign _1722 = ~ _1721;
    assign _242 = host_pkt1_len;
    assign _4420 = 12'b000000000001;
    assign _4421 = _1716 + _4420;
    assign _4418 = _1716 + _4420;
    assign _4416 = f_pkt_g1 & f_pkt_tx_req1;
    assign _4419 = _4416 ? _4418 : _1716;
    assign _4422 = f_pkt_acc1 ? _4421 : _4419;
    assign _4424 = _4415 ? _1363 : _4422;
    assign _243 = _4424;
    always @(posedge _397) begin
        if (_395)
            _1716 <= _1363;
        else
            _1716 <= _243;
    end
    assign _1717 = _1716 < _242;
    assign _1723 = _1717 & _1722;
    assign _1726 = _1723 & _1725;
    assign _2220 = ~ _2219;
    assign _2215 = ~ _2214;
    assign _2210 = _1442 | _1420;
    assign _4432 = _4415 ? _2570 : _2208;
    assign _4434 = _4430 ? _1199 : _4432;
    assign _244 = _4434;
    always @(posedge _397) begin
        if (_395)
            _2208 <= _1199;
        else
            _2208 <= _244;
    end
    assign _2204 = ~ _314;
    assign _2205 = _302 & _2204;
    assign _2209 = _2205 & _2208;
    assign _2211 = _2209 & _2210;
    assign _2216 = _2211 & _2215;
    assign _2221 = _2216 & _2220;
    assign f_pkt_tx_req1 = _2221 & _1726;
    assign _2231 = f_pkt_tx_req1 | _2224;
    assign _2232 = ~ _2231;
    assign _2228 = f_pkt_tx_req0 | _2198;
    assign _2229 = ~ _2228;
    assign _2230 = _2177 & _2229;
    assign _2233 = _2230 & _2232;
    assign f_pkt_gh = _2233 & _2236;
    assign _4437 = f_pkt_gh & _4436;
    assign _4441 = _4437 | _4440;
    assign _4443 = _4441 ? _1199 : _2236;
    assign _4445 = _1414 ? _2570 : _4443;
    assign _4447 = f_spec_we ? _1199 : _4445;
    assign _245 = _4447;
    always @(posedge _397) begin
        if (_395)
            _2236 <= _1199;
        else
            _2236 <= _245;
    end
    assign _4448 = _2236 | _2260;
    assign _246 = _4448;
    assign _1409 = _246 | _1408;
    assign _1410 = _248 & _1409;
    assign _1411 = ~ _1410;
    assign _248 = host_pkt_req;
    assign _1412 = _248 & _1411;
    assign _1414 = _1412 & _1413;
    assign _4449 = _1414 ? _234 : _2088;
    assign _249 = _4449;
    always @(posedge _397) begin
        if (_395)
            _2088 <= _1363;
        else
            _2088 <= _249;
    end
    assign _2242 = f_pkt_g1 ? _2241 : _2088;
    assign _2245 = f_pkt_g0 ? _2244 : _2242;
    assign _2246 = f_rmw_go ? _2089 : _2245;
    assign _4450 = _2246[3:0];
    assign _250 = _4450;
    always @(posedge _397) begin
        if (_395)
            _2266 <= _2167;
        else
            _2266 <= _250;
    end
    always @* begin
        case (_2266)
        0:
            _2283 <= _2267;
        1:
            _2283 <= _2268;
        2:
            _2283 <= _2269;
        3:
            _2283 <= _2270;
        4:
            _2283 <= _2271;
        5:
            _2283 <= _2272;
        6:
            _2283 <= _2273;
        7:
            _2283 <= _2274;
        8:
            _2283 <= _2275;
        9:
            _2283 <= _2276;
        10:
            _2283 <= _2277;
        11:
            _2283 <= _2278;
        12:
            _2283 <= _2279;
        13:
            _2283 <= _2280;
        14:
            _2283 <= _2281;
        default:
            _2283 <= _2282;
        endcase
    end
    assign _4454 = _2219 ? _2283 : _4453;
    assign _251 = _4454;
    always @(posedge _397) begin
        if (_395)
            _4453 <= _1356;
        else
            _4453 <= _251;
    end
    assign _252 = _4453;
    assign _4258 = ~ _314;
    assign _4259 = _302 & _4258;
    assign _4260 = _4259 ? _252 : _4051;
    assign _253 = _2214;
    assign _2557 = ~ _253;
    assign _2555 = ~ _314;
    assign _2556 = _302 & _2555;
    assign _2558 = _2556 ? _2557 : _731;
    assign _4262 = _2558 ? _1354 : _4260;
    assign _1754 = g_byte[7:1];
    assign _1755 = { _1752,
                     _1754 };
    assign _1734 = g_byte[6:0];
    assign _1753 = { _1734,
                     _1752 };
    assign _1756 = _256 ? _1755 : _1753;
    assign _4459 = _1635 ? _1756 : _4458;
    assign _4460 = _1626 ? _4459 : _4458;
    assign _4461 = _1611 ? _4460 : _4458;
    assign _4462 = _2363 ? _4458 : _4461;
    assign _4455 = g_data_left ? _4263 : g_byte;
    assign _4456 = _1610 ? g_byte : _4455;
    assign _4457 = _1668 ? _4456 : g_byte;
    assign _4458 = _1660 ? _4457 : g_byte;
    assign _4463 = _1602 ? _4462 : _4458;
    assign _254 = _4463;
    always @(posedge _397) begin
        if (_395)
            g_byte <= _1356;
        else
            g_byte <= _254;
    end
    assign _2552 = g_bitpos == _1207;
    assign _2549 = ~ _1610;
    assign _2550 = _2549 & g_data_left;
    assign _2553 = _2550 & _2552;
    assign _4263 = _2553 ? _4262 : g_byte;
    assign _4264 = _4263[0:0];
    assign _4272 = { _4264,
                     _4265,
                     _4266,
                     _4267,
                     _4268,
                     _4269,
                     _4270,
                     _4271 };
    assign _256 = host_lane1_lsb_first;
    assign _4273 = _256 ? _4263 : _4272;
    assign _4274 = _4273[0:0];
    assign _4471 = g_bitpos + _2321;
    assign _4472 = _1635 ? _4471 : _4469;
    assign _4473 = _1626 ? _4472 : _4469;
    assign _4474 = _1611 ? _4473 : _4469;
    assign _4475 = _2363 ? _4469 : _4474;
    assign _4465 = g_bitpos + _2321;
    assign _4466 = g_data_left ? _4465 : g_bitpos;
    assign _4467 = _1610 ? g_bitpos : _4466;
    assign _4468 = _1668 ? _4467 : g_bitpos;
    assign _4469 = _1660 ? _4468 : g_bitpos;
    assign _4476 = _1602 ? _4475 : _4469;
    assign _4478 = _2332 ? _1207 : _4476;
    assign _257 = _4478;
    always @(posedge _397) begin
        if (_395)
            g_bitpos <= _1207;
        else
            g_bitpos <= _257;
    end
    always @* begin
        case (g_bitpos)
        0:
            _4282 <= _4274;
        1:
            _4282 <= _4275;
        2:
            _4282 <= _4276;
        3:
            _4282 <= _4277;
        4:
            _4282 <= _4278;
        5:
            _4282 <= _4279;
        6:
            _4282 <= _4280;
        default:
            _4282 <= _4281;
        endcase
    end
    assign _259 = host_lane1_crc_inv;
    assign _261 = host_lane1_init;
    assign _4531 = g_crc[30:0];
    assign _4533 = { _4531,
                     _1199 };
    assign _4524 = g_crc[31:31];
    assign _4525 = _1752 ^ _4524;
    assign _4527 = _4525 ? _270 : _2753;
    assign _4521 = g_crc[30:0];
    assign _4523 = { _4521,
                     _1199 };
    assign _4528 = _4523 ^ _4527;
    assign _263 = host_lane1_len_pos;
    assign _4517 = g_cnt[5:0];
    assign _4518 = _4517 < _263;
    assign _4519 = ~ _4518;
    assign _4512 = g_cnt[15:6];
    assign _4514 = _4512 == _1211;
    assign _4515 = ~ _4514;
    assign _265 = host_lane1_crc_resid;
    assign _4511 = ~ _265;
    assign _4516 = _4511 | _4515;
    assign _4520 = _4516 | _4519;
    assign _4529 = _4520 ? _4528 : _4510;
    assign _4530 = _1626 ? _4529 : _4510;
    assign _267 = host_lane1_crc_width;
    assign _4488 = g_left - _3721;
    assign _4489 = _3698 ? _4488 : _4486;
    assign _4490 = _1611 ? _4489 : _4486;
    assign _4491 = _2363 ? _4486 : _4490;
    assign _4482 = g_left - _3721;
    assign _4483 = g_data_left ? g_left : _4482;
    assign _4484 = _1610 ? g_left : _4483;
    assign _4485 = _1668 ? _4484 : g_left;
    assign _4486 = _1660 ? _4485 : g_left;
    assign _4492 = _1602 ? _4491 : _4486;
    assign _4493 = _4480 ? _267 : _4492;
    assign _4495 = _2332 ? _1330 : _4493;
    assign _268 = _4495;
    always @(posedge _397) begin
        if (_395)
            g_left <= _1330;
        else
            g_left <= _268;
    end
    assign _1666 = g_left == _1330;
    assign _1667 = ~ _1666;
    assign _3696 = ~ g_data_left;
    assign _3695 = _1602 & _1611;
    assign _3697 = _3695 & _3696;
    assign _3698 = _3697 & _1667;
    assign _4534 = _3698 ? _4533 : _4530;
    assign _4535 = _1611 ? _4534 : _4510;
    assign _4536 = _2363 ? _4510 : _4535;
    assign _270 = host_lane1_poly;
    assign _4502 = g_crc[31:31];
    assign _4503 = _4284 ^ _4502;
    assign _4505 = _4503 ? _270 : _2753;
    assign _4499 = g_crc[30:0];
    assign _4501 = { _4499,
                     _1199 };
    assign _4506 = _4501 ^ _4505;
    assign _4496 = g_crc[30:0];
    assign _4498 = { _4496,
                     _1199 };
    assign _4507 = g_data_left ? _4506 : _4498;
    assign _4508 = _1610 ? g_crc : _4507;
    assign _4509 = _1668 ? _4508 : g_crc;
    assign _4510 = _1660 ? _4509 : g_crc;
    assign _4537 = _1602 ? _4536 : _4510;
    assign _4538 = _2332 ? _261 : _4537;
    assign _4540 = _2330 ? _2753 : _4538;
    assign _271 = _4540;
    always @(posedge _397) begin
        if (_395)
            g_crc <= _2753;
        else
            g_crc <= _271;
    end
    assign _3702 = g_crc[31:31];
    assign _3703 = _3702 ^ _259;
    assign _4283 = g_data_left ? _4282 : _3703;
    assign _4284 = _1610 ? _2360 : _4283;
    assign _4541 = _1668 ? _4284 : g_last;
    assign _4542 = _1660 ? _4541 : g_last;
    assign _4544 = _1602 ? _4543 : _4542;
    assign _4546 = _2332 ? _2570 : _4544;
    assign _272 = _4546;
    always @(posedge _397) begin
        if (_395)
            g_last <= vdd;
        else
            g_last <= _272;
    end
    assign _2359 = ~ g_last;
    assign _2356 = _279 == _1347;
    assign _2360 = _2356 ? _2359 : gnd;
    assign _4548 = _308 == _1347;
    assign _4549 = _4548 ? _1433 : g_prev;
    assign _4550 = _1602 ? _4549 : g_prev;
    assign _4552 = _2332 ? _2570 : _4550;
    assign _273 = _4552;
    always @(posedge _397) begin
        if (_395)
            g_prev <= vdd;
        else
            g_prev <= _273;
    end
    assign _1751 = _1433 == g_prev;
    assign _4553 = _1531 ? _1433 : _1747;
    assign _4554 = _1602 ? _1747 : _4553;
    assign _274 = _4554;
    always @(posedge _397) begin
        if (_395)
            _1747 <= _1199;
        else
            _1747 <= _274;
    end
    assign _1743 = ~ _1531;
    assign _4556 = _1531 ? _2570 : _1741;
    assign _4558 = _1602 ? _1199 : _4556;
    assign _4560 = _2332 ? _1199 : _4558;
    assign _275 = _4560;
    always @(posedge _397) begin
        if (_395)
            _1741 <= _1199;
        else
            _1741 <= _275;
    end
    assign _1737 = ~ _312;
    assign _1738 = _1444 & _1737;
    assign _1742 = _1738 & _1741;
    assign _1744 = _1742 & _1743;
    assign _1748 = _1744 ? _1747 : _1433;
    assign _1736 = _308 == _1347;
    assign _1752 = _1736 ? _1751 : _1748;
    assign _2361 = _1752 == _2360;
    assign _2362 = ~ _2361;
    assign _2363 = _1610 & _2362;
    assign _4571 = _2363 ? _4566 : _4570;
    assign _4562 = g_cnt + _5343;
    assign _4563 = g_data_left ? _4562 : g_cnt;
    assign _4564 = _1610 ? g_cnt : _4563;
    assign _4565 = _1668 ? _4564 : g_cnt;
    assign _4566 = _1660 ? _4565 : g_cnt;
    assign _4572 = _1602 ? _4571 : _4566;
    assign _4574 = _2332 ? _1306 : _4572;
    assign _276 = _4574;
    always @(posedge _397) begin
        if (_395)
            g_cnt <= _1306;
        else
            g_cnt <= _276;
    end
    assign g_data_left = g_cnt < _1624;
    assign _1661 = _1610 | g_data_left;
    assign _1668 = _1661 | _1667;
    assign _4591 = _1668 ? _4590 : g_run;
    assign _4592 = _1660 ? _4591 : g_run;
    assign _4610 = _1602 ? _4609 : _4592;
    assign _4612 = _2332 ? _1207 : _4610;
    assign _277 = _4612;
    always @(posedge _397) begin
        if (_395)
            g_run <= _1207;
        else
            g_run <= _277;
    end
    assign _1609 = g_run == _218;
    assign _279 = host_lane1_stuff;
    assign _1604 = _279 == _3346;
    assign _1605 = ~ _1604;
    assign _1610 = _1605 & _1609;
    assign _1611 = ~ _1610;
    assign _1612 = _1602 & _1611;
    assign _1626 = _1612 & g_data_left;
    assign _1635 = _1626 & _1634;
    assign _1641 = _1635 & _1640;
    assign _1686 = _1641 | _1685;
    assign f_pkt_push1 = _1686 & _1687;
    assign _1713 = f_pkt_push1 & _1712;
    assign f_pkt_acc1 = _1713 & _1726;
    assign _4616 = f_pkt_acc1 ? _2570 : _4614;
    assign _4618 = f_spec_we ? _1199 : _4616;
    assign _280 = _4618;
    always @(posedge _397) begin
        if (_395)
            f_pkt_wv1 <= _1199;
        else
            f_pkt_wv1 <= _280;
    end
    assign _2223 = _302 & _314;
    assign _2224 = _2223 & f_pkt_wv1;
    assign _4665 = f_pkt_g1 & _2224;
    assign _2197 = _352 & _368;
    assign _2198 = _2197 & f_pkt_wv0;
    assign _1403 = 7'b1000000;
    assign _4622 = _1403 < _282;
    assign _282 = host_spec_locs;
    assign _4620 = _282 == _1343;
    assign _4623 = _4620 | _4622;
    assign _4625 = _4623 ? _1403 : _282;
    assign _4626 = f_spec_we ? _4625 : _1404;
    assign _283 = _4626;
    always @(posedge _397) begin
        if (_395)
            _1404 <= _1403;
        else
            _1404 <= _283;
    end
    assign _1406 = { _1404,
                     _1330 };
    assign _2045 = f_pkt_addr0 < _1406;
    assign _2046 = ~ _2045;
    assign _2040 = { gnd,
                     _2037 };
    assign _285 = host_pkt0_start;
    assign _2039 = { gnd,
                     _285 };
    assign f_pkt_addr0 = _2039 + _2040;
    assign _2042 = f_pkt_addr0[12:12];
    assign _2043 = ~ _2042;
    assign _287 = host_pkt0_len;
    assign _4645 = _2037 + _4420;
    assign _4642 = _2037 + _4420;
    assign _4640 = f_pkt_g0 & f_pkt_tx_req0;
    assign _4643 = _4640 ? _4642 : _2037;
    assign _4629 = f_pkt_g1 ? _1347 : _1348;
    assign _4631 = f_pkt_g0 ? _3346 : _4629;
    assign _288 = _4631;
    always @(posedge _397) begin
        if (_395)
            _1708 <= _3346;
        else
            _1708 <= _288;
    end
    assign _2031 = _1708 == _3346;
    assign _1704 = ~ _1703;
    assign f_rmw_go = _1695 & _1704;
    assign f_pkt_wr0 = f_rmw_go & _2031;
    assign _4633 = f_pkt_wr0 ? _1199 : f_pkt_wv0;
    assign _4635 = f_pkt_acc0 ? _2570 : _4633;
    assign _4637 = f_spec_we ? _1199 : _4635;
    assign _289 = _4637;
    always @(posedge _397) begin
        if (_395)
            f_pkt_wv0 <= _1199;
        else
            f_pkt_wv0 <= _289;
    end
    assign _2029 = ~ f_pkt_wv0;
    assign _2033 = _2029 | f_pkt_wr0;
    assign _2024 = _352 & _368;
    assign f_pkt_push0 = _2023 & _2024;
    assign _2034 = f_pkt_push0 & _2033;
    assign f_pkt_acc0 = _2034 & _2047;
    assign _4646 = f_pkt_acc0 ? _4645 : _4643;
    assign _4648 = _4639 ? _1363 : _4646;
    assign _290 = _4648;
    always @(posedge _397) begin
        if (_395)
            _2037 <= _1363;
        else
            _2037 <= _290;
    end
    assign _2038 = _2037 < _287;
    assign _2044 = _2038 & _2043;
    assign _2047 = _2044 & _2046;
    assign _4655 = f_pkt_g0 & f_pkt_tx_req0;
    assign _4657 = _4639 ? _1199 : _4655;
    assign _4659 = _4654 ? _1199 : _4657;
    assign _291 = _4659;
    always @(posedge _397) begin
        if (_395)
            _2193 <= _1199;
        else
            _2193 <= _291;
    end
    assign _2194 = ~ _2193;
    assign _2189 = ~ _2188;
    assign _2184 = _1782 | _1760;
    assign _4661 = _4639 ? _2570 : _2182;
    assign _4663 = _4654 ? _1199 : _4661;
    assign _292 = _4663;
    always @(posedge _397) begin
        if (_395)
            _2182 <= _1199;
        else
            _2182 <= _292;
    end
    assign _2178 = ~ _368;
    assign _2179 = _352 & _2178;
    assign _2183 = _2179 & _2182;
    assign _2185 = _2183 & _2184;
    assign _2190 = _2185 & _2189;
    assign _2195 = _2190 & _2194;
    assign f_pkt_tx_req0 = _2195 & _2047;
    assign _2199 = f_pkt_tx_req0 | _2198;
    assign f_pkt_g0 = _2177 & _2199;
    assign _4664 = f_pkt_g0 & _2198;
    assign _4666 = _4664 | _4665;
    assign _4668 = _4666 | _4667;
    assign _294 = host_spec_locs_we;
    assign f_spec_we = _294 & _1381;
    assign _4670 = f_spec_we ? _1199 : _4668;
    assign _295 = _4670;
    always @(posedge _397) begin
        if (_395)
            _1695 <= _1199;
        else
            _1695 <= _295;
    end
    assign _2176 = ~ _1695;
    assign _1701 = ~ f_sweeping;
    assign _297 = host_rec_we;
    assign _1700 = _297 & _1381;
    assign f_store_we = _1700 & _1701;
    assign _1697 = f_beat < _2309;
    assign f_fetch_rd = f_in_fetch & _1697;
    assign _1699 = f_fetch_rd | f_sweeping;
    assign _1703 = _1699 | f_store_we;
    assign _2175 = ~ _1703;
    assign _2177 = _2175 & _2176;
    assign _2203 = _2177 & _2202;
    assign f_pkt_g1 = _2203 & _2225;
    assign _4671 = f_pkt_g1 & f_pkt_tx_req1;
    assign _4673 = _4415 ? _1199 : _4671;
    assign _4675 = _4430 ? _1199 : _4673;
    assign _298 = _4675;
    always @(posedge _397) begin
        if (_395)
            _2219 <= _1199;
        else
            _2219 <= _298;
    end
    assign _4680 = _2219 ? _2570 : _2214;
    assign _4676 = ~ _314;
    assign _4677 = _302 & _4676;
    assign _4678 = _4677 & _2560;
    assign _4682 = _4678 ? _1199 : _4680;
    assign _4415 = _369 == _2615;
    assign _4684 = _4415 ? _1199 : _4682;
    assign _4428 = _369 == _2309;
    assign _4426 = _369 == _2614;
    assign _4429 = _4426 | _4428;
    assign _4430 = _4429 | _404;
    assign _4686 = _4430 ? _1199 : _4684;
    assign _299 = _4686;
    always @(posedge _397) begin
        if (_395)
            _2214 <= _1199;
        else
            _2214 <= _299;
    end
    assign _4688 = _2214 | _4687;
    assign _300 = _4688;
    assign _1645 = ~ _314;
    assign _302 = host_pkt1_en;
    assign _1646 = _302 & _1645;
    assign _1647 = _1442 & _1646;
    assign _1648 = _1647 & _300;
    assign _4312 = _1442 & _1440;
    assign _4311 = _1420 | _759;
    assign _4313 = _4311 | _4312;
    assign _4314 = _4313 | _1648;
    assign _4316 = _4314 & _4315;
    assign _4699 = _4316 ? _4698 : g_ph;
    assign _4701 = _2332 ? _1306 : _4699;
    assign _303 = _4701;
    always @(posedge _397) begin
        if (_395)
            g_ph <= _1306;
        else
            g_ph <= _303;
    end
    assign _1552 = g_ph < _1537;
    assign _1482 = _1474[7:7];
    assign _1481 = _1474[6:6];
    assign _1480 = _1474[5:5];
    assign _1479 = _1474[4:4];
    assign _1478 = _1474[3:3];
    assign _1477 = _1474[2:2];
    assign _1476 = _1474[1:1];
    assign _1475 = _1474[0:0];
    always @* begin
        case (_310)
        0:
            _1483 <= _1475;
        1:
            _1483 <= _1476;
        2:
            _1483 <= _1477;
        3:
            _1483 <= _1478;
        4:
            _1483 <= _1479;
        5:
            _1483 <= _1480;
        6:
            _1483 <= _1481;
        default:
            _1483 <= _1482;
        endcase
    end
    always @(posedge _397) begin
        if (_395)
            _1486 <= _1199;
        else
            _1486 <= _1483;
    end
    assign _1487 = _1486 == _1433;
    assign _1506 = ~ g_hoff;
    assign _1507 = _1506 & _1487;
    assign _1555 = _1507 ? _1554 : _1552;
    assign _1546 = _1511[17:0];
    assign _1544 = _1511[18:18];
    assign _1545 = ~ _1544;
    assign _1547 = { _1545,
                     _1546 };
    assign _1542 = _1539[17:0];
    assign _1533 = _306[15:1];
    assign _1534 = { _1199,
                     _1533 };
    always @(posedge _397) begin
        if (_395)
            _1537 <= _1306;
        else
            _1537 <= _1534;
    end
    assign _1539 = { gnd,
                     _1537,
                     _1347 };
    assign _1540 = _1539[18:18];
    assign _1541 = ~ _1540;
    assign _1543 = { _1541,
                     _1542 };
    assign _1548 = _1543 < _1547;
    assign _4702 = _1548 | _1555;
    assign _4703 = _1531 & _4702;
    assign _4708 = _4703 ? _4707 : _4706;
    assign _4710 = _2332 ? _1199 : _4708;
    assign _304 = _4710;
    always @(posedge _397) begin
        if (_395)
            g_hoff <= _1199;
        else
            g_hoff <= _304;
    end
    assign _1489 = g_hoff & _1488;
    assign _1505 = _1489 ? _1504 : _1503;
    assign _1511 = { _1505,
                     _1510,
                     vdd };
    assign _1512 = _1511[18:18];
    assign _1513 = ~ _1512;
    assign _1515 = { _1513,
                     _1514 };
    assign _1467 = _1464[17:0];
    assign _1460 = { _1207,
                     _306 };
    assign _306 = host_lane1_div_int;
    assign _1453 = _306[15:1];
    assign _1454 = { _1199,
                     _1453 };
    assign _1455 = { _1207,
                     _1454 };
    assign _1456 = _1455[16:0];
    assign _1458 = { _1456,
                     _3346 };
    assign _1461 = _1458 - _1460;
    always @(posedge _397) begin
        if (_395)
            _1464 <= _1860;
        else
            _1464 <= _1461;
    end
    assign _1465 = _1464[18:18];
    assign _1466 = ~ _1465;
    assign _1468 = { _1466,
                     _1467 };
    assign _1516 = _1468 < _1515;
    assign _1530 = _1516 & _1529;
    assign _759 = g_mode == _2722;
    assign _1449 = _1420 | _759;
    assign _1448 = _1440 & _1444;
    assign _1450 = _1448 & _1449;
    assign _1531 = _1450 & _1530;
    assign _1549 = _1531 & _1548;
    assign _1551 = _1549 & _1550;
    assign _1577 = _1551 ? _1576 : _1575;
    assign _308 = host_lane1_code;
    assign _1444 = _308 == _1348;
    assign _1445 = ~ _1444;
    assign _1442 = g_mode == _1347;
    assign _1446 = _1442 | _1445;
    assign _1439 = ~ _312;
    always @(posedge _397) begin
        if (_395)
            _1436 <= _1199;
        else
            _1436 <= _1433;
    end
    assign _1429 = _439[7:7];
    assign _1428 = _439[6:6];
    assign _1427 = _439[5:5];
    assign _1426 = _439[4:4];
    assign _1425 = _439[3:3];
    assign _1424 = _439[2:2];
    assign _1423 = _439[1:1];
    assign _1422 = _439[0:0];
    assign _310 = host_lane1_data_pin;
    always @* begin
        case (_310)
        0:
            _1430 <= _1422;
        1:
            _1430 <= _1423;
        2:
            _1430 <= _1424;
        3:
            _1430 <= _1425;
        4:
            _1430 <= _1426;
        5:
            _1430 <= _1427;
        6:
            _1430 <= _1428;
        default:
            _1430 <= _1429;
        endcase
    end
    always @(posedge _397) begin
        if (_395)
            _1433 <= _1199;
        else
            _1433 <= _1430;
    end
    assign _1437 = _1433 ^ _1436;
    assign _1438 = _314 & _1437;
    assign _1440 = _1438 & _1439;
    assign _1447 = _1440 & _1446;
    assign _1580 = _1447 ? _1579 : _1577;
    assign _312 = host_lane1_clk_pin_en;
    assign _1601 = _312 ? _1600 : _1580;
    assign _314 = host_lane1_dir;
    assign _1421 = _1420 & _314;
    assign _1602 = _1421 & _1601;
    assign _4772 = _1602 ? _4771 : _4720;
    assign _1643 = _369 == _2614;
    assign _4774 = _1643 ? _3346 : _4772;
    assign _4480 = _369 == _2613;
    assign _4781 = _4480 ? _4780 : _4774;
    assign _2332 = _369 == _2615;
    assign _4788 = _2332 ? _4787 : _4781;
    assign _2329 = _369 == _2309;
    assign _2330 = _2329 | _404;
    assign _4790 = _2330 ? _3346 : _4788;
    assign _315 = _4790;
    always @(posedge _397) begin
        if (_395)
            g_mode <= _3346;
        else
            g_mode <= _315;
    end
    assign _1420 = g_mode == _1348;
    assign _1649 = _1420 | _1648;
    assign _1651 = _1649 & _1650;
    assign _1660 = _1651 & _1659;
    assign _2554 = _1660 & _2553;
    assign _2560 = _2554 & _2559;
    assign _2564 = _2560 & _2563;
    assign _2545 = ~ _368;
    assign _2546 = _352 & _2545;
    assign _2547 = ~ _2546;
    assign _2548 = _2544 & _2547;
    assign _2565 = _2548 | _2564;
    assign _2530 = _2526 == _1348;
    assign _2528 = _2526 == _1347;
    assign _2531 = _2528 | _2530;
    assign _4791 = _2451 & _2531;
    assign _4792 = _4791 | _2565;
    assign _316 = _4792;
    assign _4794 = _316 & _4793;
    assign _4797 = _4794 ? _4796 : _3849;
    assign _317 = _4797;
    always @(posedge _397) begin
        if (_395)
            _3849 <= _2733;
        else
            _3849 <= _317;
    end
    always @* begin
        case (_3849)
        0:
            _4051 <= _3864;
        1:
            _4051 <= _3870;
        2:
            _4051 <= _3876;
        3:
            _4051 <= _3882;
        4:
            _4051 <= _3888;
        5:
            _4051 <= _3894;
        6:
            _4051 <= _3900;
        7:
            _4051 <= _3906;
        8:
            _4051 <= _3912;
        9:
            _4051 <= _3918;
        10:
            _4051 <= _3924;
        11:
            _4051 <= _3930;
        12:
            _4051 <= _3936;
        13:
            _4051 <= _3942;
        14:
            _4051 <= _3948;
        15:
            _4051 <= _3954;
        16:
            _4051 <= _3960;
        17:
            _4051 <= _3966;
        18:
            _4051 <= _3972;
        19:
            _4051 <= _3978;
        20:
            _4051 <= _3984;
        21:
            _4051 <= _3990;
        22:
            _4051 <= _3996;
        23:
            _4051 <= _4002;
        24:
            _4051 <= _4008;
        25:
            _4051 <= _4014;
        26:
            _4051 <= _4020;
        27:
            _4051 <= _4026;
        28:
            _4051 <= _4032;
        29:
            _4051 <= _4038;
        30:
            _4051 <= _4044;
        default:
            _4051 <= _4050;
        endcase
    end
    assign _3845 = ~ _368;
    assign _3846 = _352 & _3845;
    assign _4052 = _3846 ? _194 : _4051;
    assign _318 = _2188;
    assign _2541 = ~ _318;
    assign _2539 = ~ _368;
    assign _2540 = _352 & _2539;
    assign _2542 = _2540 ? _2541 : _731;
    assign _4054 = _2542 ? _1354 : _4052;
    assign _2075 = g_byte_0[7:1];
    assign _2076 = { _2073,
                     _2075 };
    assign _2055 = g_byte_0[6:0];
    assign _2074 = { _2055,
                     _2073 };
    assign _2077 = _321 ? _2076 : _2074;
    assign _4802 = _1972 ? _2077 : _4801;
    assign _4803 = _1963 ? _4802 : _4801;
    assign _4804 = _1948 ? _4803 : _4801;
    assign _4805 = _2320 ? _4801 : _4804;
    assign _4798 = g_data_left_0 ? _4055 : g_byte_0;
    assign _4799 = _1947 ? g_byte_0 : _4798;
    assign _4800 = _2005 ? _4799 : g_byte_0;
    assign _4801 = _1997 ? _4800 : g_byte_0;
    assign _4806 = _1939 ? _4805 : _4801;
    assign _319 = _4806;
    always @(posedge _397) begin
        if (_395)
            g_byte_0 <= _1356;
        else
            g_byte_0 <= _319;
    end
    assign _4055 = _2537 ? _4054 : g_byte_0;
    assign _4056 = _4055[0:0];
    assign _4064 = { _4056,
                     _4057,
                     _4058,
                     _4059,
                     _4060,
                     _4061,
                     _4062,
                     _4063 };
    assign _321 = host_lane0_lsb_first;
    assign _4065 = _321 ? _4055 : _4064;
    assign _4066 = _4065[0:0];
    assign _4814 = g_bitpos_0 + _2321;
    assign _4815 = _1972 ? _4814 : _4812;
    assign _4816 = _1963 ? _4815 : _4812;
    assign _4817 = _1948 ? _4816 : _4812;
    assign _4818 = _2320 ? _4812 : _4817;
    assign _4808 = g_bitpos_0 + _2321;
    assign _4809 = g_data_left_0 ? _4808 : g_bitpos_0;
    assign _4810 = _1947 ? g_bitpos_0 : _4809;
    assign _4811 = _2005 ? _4810 : g_bitpos_0;
    assign _4812 = _1997 ? _4811 : g_bitpos_0;
    assign _4819 = _1939 ? _4818 : _4812;
    assign _4821 = _2289 ? _1207 : _4819;
    assign _322 = _4821;
    always @(posedge _397) begin
        if (_395)
            g_bitpos_0 <= _1207;
        else
            g_bitpos_0 <= _322;
    end
    always @* begin
        case (g_bitpos_0)
        0:
            _4074 <= _4066;
        1:
            _4074 <= _4067;
        2:
            _4074 <= _4068;
        3:
            _4074 <= _4069;
        4:
            _4074 <= _4070;
        5:
            _4074 <= _4071;
        6:
            _4074 <= _4072;
        default:
            _4074 <= _4073;
        endcase
    end
    assign _324 = host_lane0_crc_inv;
    assign _326 = host_lane0_init;
    assign _4874 = g_crc_0[30:0];
    assign _4876 = { _4874,
                     _1199 };
    assign _4867 = g_crc_0[31:31];
    assign _4868 = _2073 ^ _4867;
    assign _4870 = _4868 ? _335 : _2753;
    assign _4864 = g_crc_0[30:0];
    assign _4866 = { _4864,
                     _1199 };
    assign _4871 = _4866 ^ _4870;
    assign _328 = host_lane0_len_pos;
    assign _4860 = g_cnt_0[5:0];
    assign _4861 = _4860 < _328;
    assign _4862 = ~ _4861;
    assign _4855 = g_cnt_0[15:6];
    assign _4857 = _4855 == _1211;
    assign _4858 = ~ _4857;
    assign _330 = host_lane0_crc_resid;
    assign _4854 = ~ _330;
    assign _4859 = _4854 | _4858;
    assign _4863 = _4859 | _4862;
    assign _4872 = _4863 ? _4871 : _4853;
    assign _4873 = _1963 ? _4872 : _4853;
    assign _332 = host_lane0_crc_width;
    assign _4831 = g_left_0 - _3721;
    assign _4832 = _3774 ? _4831 : _4829;
    assign _4833 = _1948 ? _4832 : _4829;
    assign _4834 = _2320 ? _4829 : _4833;
    assign _4825 = g_left_0 - _3721;
    assign _4826 = g_data_left_0 ? g_left_0 : _4825;
    assign _4827 = _1947 ? g_left_0 : _4826;
    assign _4828 = _2005 ? _4827 : g_left_0;
    assign _4829 = _1997 ? _4828 : g_left_0;
    assign _4835 = _1939 ? _4834 : _4829;
    assign _4836 = _4823 ? _332 : _4835;
    assign _4838 = _2289 ? _1330 : _4836;
    assign _333 = _4838;
    always @(posedge _397) begin
        if (_395)
            g_left_0 <= _1330;
        else
            g_left_0 <= _333;
    end
    assign _2003 = g_left_0 == _1330;
    assign _2004 = ~ _2003;
    assign _3772 = ~ g_data_left_0;
    assign _3771 = _1939 & _1948;
    assign _3773 = _3771 & _3772;
    assign _3774 = _3773 & _2004;
    assign _4877 = _3774 ? _4876 : _4873;
    assign _1948 = ~ _1947;
    assign _4878 = _1948 ? _4877 : _4853;
    assign _4879 = _2320 ? _4853 : _4878;
    assign _335 = host_lane0_poly;
    assign _4845 = g_crc_0[31:31];
    assign _4846 = _4076 ^ _4845;
    assign _4848 = _4846 ? _335 : _2753;
    assign _4842 = g_crc_0[30:0];
    assign _4844 = { _4842,
                     _1199 };
    assign _4849 = _4844 ^ _4848;
    assign _4839 = g_crc_0[30:0];
    assign _4841 = { _4839,
                     _1199 };
    assign _4850 = g_data_left_0 ? _4849 : _4841;
    assign _4851 = _1947 ? g_crc_0 : _4850;
    assign _4852 = _2005 ? _4851 : g_crc_0;
    assign _4853 = _1997 ? _4852 : g_crc_0;
    assign _4880 = _1939 ? _4879 : _4853;
    assign _4881 = _2289 ? _326 : _4880;
    assign _4883 = _2287 ? _2753 : _4881;
    assign _336 = _4883;
    always @(posedge _397) begin
        if (_395)
            g_crc_0 <= _2753;
        else
            g_crc_0 <= _336;
    end
    assign _3778 = g_crc_0[31:31];
    assign _3779 = _3778 ^ _324;
    assign _4075 = g_data_left_0 ? _4074 : _3779;
    assign _4076 = _1947 ? _2317 : _4075;
    assign _4884 = _2005 ? _4076 : g_last_0;
    assign _4885 = _1997 ? _4884 : g_last_0;
    assign _4887 = _1939 ? _4886 : _4885;
    assign _4889 = _2289 ? _2570 : _4887;
    assign _337 = _4889;
    always @(posedge _397) begin
        if (_395)
            g_last_0 <= vdd;
        else
            g_last_0 <= _337;
    end
    assign _2316 = ~ g_last_0;
    assign _2313 = _344 == _1347;
    assign _2317 = _2313 ? _2316 : gnd;
    assign _4891 = _362 == _1347;
    assign _4892 = _4891 ? _1773 : g_prev_0;
    assign _4893 = _1939 ? _4892 : g_prev_0;
    assign _4895 = _2289 ? _2570 : _4893;
    assign _338 = _4895;
    always @(posedge _397) begin
        if (_395)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _338;
    end
    assign _2072 = _1773 == g_prev_0;
    assign _4896 = _1868 ? _1773 : _2068;
    assign _4897 = _1939 ? _2068 : _4896;
    assign _339 = _4897;
    always @(posedge _397) begin
        if (_395)
            _2068 <= _1199;
        else
            _2068 <= _339;
    end
    assign _2064 = ~ _1868;
    assign _4899 = _1868 ? _2570 : _2062;
    assign _4901 = _1939 ? _1199 : _4899;
    assign _4903 = _2289 ? _1199 : _4901;
    assign _340 = _4903;
    always @(posedge _397) begin
        if (_395)
            _2062 <= _1199;
        else
            _2062 <= _340;
    end
    assign _2058 = ~ _364;
    assign _2059 = _1784 & _2058;
    assign _2063 = _2059 & _2062;
    assign _2065 = _2063 & _2064;
    assign _2069 = _2065 ? _2068 : _1773;
    assign _2057 = _362 == _1347;
    assign _2073 = _2057 ? _2072 : _2069;
    assign _2318 = _2073 == _2317;
    assign _2319 = ~ _2318;
    assign _2320 = _1947 & _2319;
    assign _4914 = _2320 ? _4909 : _4913;
    assign _4905 = g_cnt_0 + _5343;
    assign _4906 = g_data_left_0 ? _4905 : g_cnt_0;
    assign _4907 = _1947 ? g_cnt_0 : _4906;
    assign _4908 = _2005 ? _4907 : g_cnt_0;
    assign _4909 = _1997 ? _4908 : g_cnt_0;
    assign _4915 = _1939 ? _4914 : _4909;
    assign _4917 = _2289 ? _1306 : _4915;
    assign _341 = _4917;
    always @(posedge _397) begin
        if (_395)
            g_cnt_0 <= _1306;
        else
            g_cnt_0 <= _341;
    end
    assign g_data_left_0 = g_cnt_0 < _1961;
    assign _1998 = _1947 | g_data_left_0;
    assign _2005 = _1998 | _2004;
    assign _4934 = _2005 ? _4933 : g_run_0;
    assign _4935 = _1997 ? _4934 : g_run_0;
    assign _4953 = _1939 ? _4952 : _4935;
    assign _4955 = _2289 ? _1207 : _4953;
    assign _342 = _4955;
    always @(posedge _397) begin
        if (_395)
            g_run_0 <= _1207;
        else
            g_run_0 <= _342;
    end
    assign _1946 = g_run_0 == _180;
    assign _344 = host_lane0_stuff;
    assign _1941 = _344 == _3346;
    assign _1942 = ~ _1941;
    assign _1947 = _1942 & _1946;
    assign _2533 = ~ _1947;
    assign _2534 = _2533 & g_data_left_0;
    assign _2537 = _2534 & _2536;
    assign _1935 = ~ _1929;
    assign _1936 = _1932 & _1935;
    always @(posedge _397) begin
        if (_395)
            _1932 <= _1199;
        else
            _1932 <= _1929;
    end
    assign _1933 = ~ _1932;
    assign _1925 = _439[7:7];
    assign _1924 = _439[6:6];
    assign _1923 = _439[5:5];
    assign _1922 = _439[4:4];
    assign _1921 = _439[3:3];
    assign _1920 = _439[2:2];
    assign _1919 = _439[1:1];
    assign _1918 = _439[0:0];
    assign _346 = host_lane0_clk_pin;
    always @* begin
        case (_346)
        0:
            _1926 <= _1918;
        1:
            _1926 <= _1919;
        2:
            _1926 <= _1920;
        3:
            _1926 <= _1921;
        4:
            _1926 <= _1922;
        5:
            _1926 <= _1923;
        6:
            _1926 <= _1924;
        default:
            _1926 <= _1925;
        endcase
    end
    always @(posedge _397) begin
        if (_395)
            _1929 <= _1199;
        else
            _1929 <= _1926;
    end
    assign _1934 = _1929 & _1933;
    assign _348 = host_lane0_clk_edge;
    assign _1937 = _348 ? _1936 : _1934;
    assign _1993 = g_ph_0 == _1306;
    assign _1893 = _1868 & _1892;
    assign _1894 = _1893 & g_hoff_0;
    assign _1990 = ~ _1894;
    assign _1989 = ~ _1888;
    assign _1991 = _1989 & _1990;
    assign _1994 = _1991 & _1993;
    assign _1995 = _1787 ? vdd : _1994;
    assign _1996 = _364 ? _1937 : _1995;
    assign _1987 = ~ _368;
    assign _1986 = _1760 | _1985;
    assign _1988 = _1986 & _1987;
    assign _1997 = _1988 & _1996;
    assign _2538 = _1997 & _2537;
    assign _2544 = _2538 & _2543;
    assign _4956 = ~ _368;
    assign _4957 = _352 & _4956;
    assign _4958 = _4957 & _2544;
    assign _4962 = _4958 ? _1199 : _4960;
    assign _4639 = _369 == _2321;
    assign _4964 = _4639 ? _1199 : _4962;
    assign _4652 = _369 == _2309;
    assign _4650 = _369 == _2308;
    assign _4653 = _4650 | _4652;
    assign _4654 = _4653 | _404;
    assign _4966 = _4654 ? _1199 : _4964;
    assign _349 = _4966;
    always @(posedge _397) begin
        if (_395)
            _2188 <= _1199;
        else
            _2188 <= _349;
    end
    assign _4968 = _2188 | _4967;
    assign _350 = _4968;
    assign _1982 = ~ _368;
    assign _352 = host_pkt0_en;
    assign _1983 = _352 & _1982;
    assign _1984 = _1782 & _1983;
    assign _1985 = _1984 & _350;
    assign _4104 = _1782 & _1780;
    assign _4103 = _1760 | _745;
    assign _4105 = _4103 | _4104;
    assign _4106 = _4105 | _1985;
    assign _4108 = _4106 & _4107;
    assign _4979 = _4108 ? _4978 : g_ph_0;
    assign _4981 = _2289 ? _1306 : _4979;
    assign _353 = _4981;
    always @(posedge _397) begin
        if (_395)
            g_ph_0 <= _1306;
        else
            g_ph_0 <= _353;
    end
    assign _1889 = g_ph_0 < _1874;
    assign _1819 = _1474[7:7];
    assign _1818 = _1474[6:6];
    assign _1817 = _1474[5:5];
    assign _1816 = _1474[4:4];
    assign _1815 = _1474[3:3];
    assign _1814 = _1474[2:2];
    assign _1813 = _1474[1:1];
    assign _355 = pins_hn;
    always @(posedge _397) begin
        if (_395)
            _1474 <= _1356;
        else
            _1474 <= _355;
    end
    assign _1812 = _1474[0:0];
    always @* begin
        case (_360)
        0:
            _1820 <= _1812;
        1:
            _1820 <= _1813;
        2:
            _1820 <= _1814;
        3:
            _1820 <= _1815;
        4:
            _1820 <= _1816;
        5:
            _1820 <= _1817;
        6:
            _1820 <= _1818;
        default:
            _1820 <= _1819;
        endcase
    end
    always @(posedge _397) begin
        if (_395)
            _1823 <= _1199;
        else
            _1823 <= _1820;
    end
    assign _1824 = _1823 == _1773;
    assign _1843 = ~ g_hoff_0;
    assign _1844 = _1843 & _1824;
    assign _1892 = _1844 ? _1891 : _1889;
    assign _1883 = _1848[17:0];
    assign _1881 = _1848[18:18];
    assign _1882 = ~ _1881;
    assign _1884 = { _1882,
                     _1883 };
    assign _1879 = _1876[17:0];
    assign _1870 = _358[15:1];
    assign _1871 = { _1199,
                     _1870 };
    always @(posedge _397) begin
        if (_395)
            _1874 <= _1306;
        else
            _1874 <= _1871;
    end
    assign _1876 = { gnd,
                     _1874,
                     _1347 };
    assign _1877 = _1876[18:18];
    assign _1878 = ~ _1877;
    assign _1880 = { _1878,
                     _1879 };
    assign _1885 = _1880 < _1884;
    assign _4982 = _1885 | _1892;
    assign _4983 = _1868 & _4982;
    assign _4988 = _4983 ? _4987 : _4986;
    assign _4990 = _2289 ? _1199 : _4988;
    assign _356 = _4990;
    always @(posedge _397) begin
        if (_395)
            g_hoff_0 <= _1199;
        else
            g_hoff_0 <= _356;
    end
    assign _1826 = g_hoff_0 & _1825;
    assign _1842 = _1826 ? _1841 : _1840;
    assign _1848 = { _1842,
                     _1847,
                     vdd };
    assign _1849 = _1848[18:18];
    assign _1850 = ~ _1849;
    assign _1852 = { _1850,
                     _1851 };
    assign _1807 = _1804[17:0];
    assign _1800 = { _1207,
                     _358 };
    assign _358 = host_lane0_div_int;
    assign _1793 = _358[15:1];
    assign _1794 = { _1199,
                     _1793 };
    assign _1795 = { _1207,
                     _1794 };
    assign _1796 = _1795[16:0];
    assign _1798 = { _1796,
                     _3346 };
    assign _1801 = _1798 - _1800;
    always @(posedge _397) begin
        if (_395)
            _1804 <= _1860;
        else
            _1804 <= _1801;
    end
    assign _1805 = _1804[18:18];
    assign _1806 = ~ _1805;
    assign _1808 = { _1806,
                     _1807 };
    assign _1853 = _1808 < _1852;
    assign _1867 = _1853 & _1866;
    assign _745 = g_mode_0 == _2722;
    assign _1789 = _1760 | _745;
    assign _1788 = _1780 & _1784;
    assign _1790 = _1788 & _1789;
    assign _1868 = _1790 & _1867;
    assign _1886 = _1868 & _1885;
    assign _1888 = _1886 & _1887;
    assign _1914 = _1888 ? _1913 : _1912;
    assign _1784 = _362 == _1348;
    assign _1785 = ~ _1784;
    assign _1782 = g_mode_0 == _1347;
    assign _1786 = _1782 | _1785;
    assign _1779 = ~ _364;
    always @(posedge _397) begin
        if (_395)
            _1776 <= _1199;
        else
            _1776 <= _1773;
    end
    assign _1769 = _439[7:7];
    assign _1768 = _439[6:6];
    assign _1767 = _439[5:5];
    assign _1766 = _439[4:4];
    assign _1765 = _439[3:3];
    assign _1764 = _439[2:2];
    assign _1763 = _439[1:1];
    assign _1762 = _439[0:0];
    assign _360 = host_lane0_data_pin;
    always @* begin
        case (_360)
        0:
            _1770 <= _1762;
        1:
            _1770 <= _1763;
        2:
            _1770 <= _1764;
        3:
            _1770 <= _1765;
        4:
            _1770 <= _1766;
        5:
            _1770 <= _1767;
        6:
            _1770 <= _1768;
        default:
            _1770 <= _1769;
        endcase
    end
    always @(posedge _397) begin
        if (_395)
            _1773 <= _1199;
        else
            _1773 <= _1770;
    end
    assign _1777 = _1773 ^ _1776;
    assign _1778 = _368 & _1777;
    assign _1780 = _1778 & _1779;
    assign _1787 = _1780 & _1786;
    assign _1917 = _1787 ? _1916 : _1914;
    assign _1938 = _364 ? _1937 : _1917;
    assign _362 = host_lane0_code;
    assign _2296 = _362 == _1348;
    assign _2297 = ~ _2296;
    assign _364 = host_lane0_clk_pin_en;
    assign _2293 = ~ _364;
    assign _366 = host_lane0_readback;
    assign _368 = host_lane0_dir;
    assign _2290 = ~ _368;
    assign _2291 = _1760 & _2290;
    assign _2292 = _2291 & _366;
    assign _2294 = _2292 & _2293;
    assign _2298 = _2294 & _2297;
    assign _2299 = _2298 & _1938;
    assign _2304 = _2299 & _2303;
    assign _5004 = _2304 ? _3346 : _5002;
    assign _5056 = _1939 ? _5055 : _5004;
    assign _1980 = _369 == _2308;
    assign _5058 = _1980 ? _3346 : _5056;
    assign _4823 = _369 == _2619;
    assign _5065 = _4823 ? _5064 : _5058;
    assign _2289 = _369 == _2321;
    assign _5072 = _2289 ? _5071 : _5065;
    assign _3396 = _844[90:88];
    assign _3395 = _838[90:88];
    assign _3394 = _832[90:88];
    assign _3393 = _435[90:88];
    always @* begin
        case (f_winner)
        0:
            _3397 <= _3393;
        1:
            _3397 <= _3394;
        2:
            _3397 <= _3395;
        default:
            _3397 <= _3396;
        endcase
    end
    assign _3389 = _844[87:87];
    assign _3388 = _838[87:87];
    assign _3387 = _832[87:87];
    assign _3386 = _435[87:87];
    always @* begin
        case (f_winner)
        0:
            _3390 <= _3386;
        1:
            _3390 <= _3387;
        2:
            _3390 <= _3388;
        default:
            _3390 <= _3389;
        endcase
    end
    assign _4991 = ~ _3390;
    assign _4992 = _1323 & _4991;
    assign _4994 = _4992 ? _3397 : _1207;
    assign _369 = _4994;
    assign _2286 = _369 == _2309;
    assign _2287 = _2286 | _404;
    assign _5074 = _2287 ? _3346 : _5072;
    assign _370 = _5074;
    always @(posedge _397) begin
        if (_395)
            g_mode_0 <= _3346;
        else
            g_mode_0 <= _370;
    end
    assign _1760 = g_mode_0 == _1348;
    assign _1761 = _1760 & _368;
    assign _1939 = _1761 & _1938;
    assign _1949 = _1939 & _1948;
    assign _1963 = _1949 & g_data_left_0;
    assign _1972 = _1963 & _1971;
    assign _1978 = _1972 & _1977;
    assign _2023 = _1978 | _2022;
    assign _2376 = _2023 & _2375;
    assign _3828 = _2376 | _2415;
    assign _372 = host_rx_to_tx;
    assign _3829 = _372 & _3828;
    assign _373 = _3829;
    assign _3855 = _373 | _3854;
    assign _3857 = _3855 & _3856;
    assign _5075 = _3857 ^ _4794;
    assign _5081 = _5075 ? _5080 : _374;
    always @(posedge _397) begin
        if (_395)
            _5084 <= _1330;
        else
            _5084 <= _5081;
    end
    assign _374 = _5084;
    assign _731 = _374 == _1330;
    assign _5086 = _731 ? _1354 : _4051;
    assign _2525 = _827[28:27];
    assign _2523 = _844[95:94];
    assign _2522 = _838[95:94];
    assign _2521 = _832[95:94];
    assign _2520 = _435[95:94];
    always @* begin
        case (f_winner)
        0:
            _2524 <= _2520;
        1:
            _2524 <= _2521;
        2:
            _2524 <= _2522;
        default:
            _2524 <= _2523;
        endcase
    end
    assign _2526 = _2450 ? _2525 : _2524;
    always @* begin
        case (_2526)
        0:
            _5098 <= _724;
        1:
            _5098 <= _5086;
        2:
            _5098 <= _5095;
        default:
            _5098 <= _5097;
        endcase
    end
    assign _5099 = _2451 ? _5098 : _724;
    assign _375 = _5099;
    always @(posedge _397) begin
        if (_395)
            _724 <= _1356;
        else
            _724 <= _375;
    end
    assign _725 = _724[0:0];
    assign _5110 = 8'b00001000;
    assign _5109 = 8'b00000111;
    assign _5108 = _719 - _2401;
    assign _5105 = _827[30:29];
    assign _844 = _434[511:400];
    assign _5103 = _844[99:98];
    assign _838 = _434[399:288];
    assign _5102 = _838[99:98];
    assign _5101 = _832[99:98];
    assign _5100 = _435[99:98];
    always @* begin
        case (f_winner)
        0:
            _5104 <= _5100;
        1:
            _5104 <= _5101;
        2:
            _5104 <= _5102;
        default:
            _5104 <= _5103;
        endcase
    end
    assign _5106 = _2450 ? _5105 : _5104;
    always @* begin
        case (_5106)
        0:
            _5111 <= _719;
        1:
            _5111 <= _5108;
        2:
            _5111 <= _5109;
        default:
            _5111 <= _5110;
        endcase
    end
    assign _5112 = _2451 ? _5111 : _719;
    assign _376 = _5112;
    always @(posedge _397) begin
        if (_395)
            _719 <= _1356;
        else
            _719 <= _376;
    end
    assign _721 = _719 == _1356;
    assign _949 = _832[61:58];
    always @* begin
        case (_949)
        0:
            _950 <= vdd;
        1:
            _950 <= _721;
        2:
            _950 <= _725;
        3:
            _950 <= _729;
        4:
            _950 <= _731;
        5:
            _950 <= _733;
        6:
            _950 <= _737;
        7:
            _950 <= _740;
        8:
            _950 <= _745;
        9:
            _950 <= _748;
        10:
            _950 <= _751;
        11:
            _950 <= _754;
        12:
            _950 <= _759;
        13:
            _950 <= _762;
        14:
            _950 <= _765;
        default:
            _950 <= _768;
        endcase
    end
    assign _952 = _950 ^ _951;
    assign _944 = _832[57:42];
    assign _946 = _944 == _1196;
    assign _935 = _881[57:42];
    assign _936 = { gnd,
                    _935 };
    assign _937 = _936 + _924;
    always @(posedge _397) begin
        if (_395)
            _940 <= _1266;
        else
            _940 <= _937;
    end
    assign _941 = _940 < _880;
    assign _942 = ~ _941;
    assign _931 = _832[41:26];
    assign _933 = _931 == _1306;
    assign _679 = _675 + _2321;
    assign _5127 = _675 + _2321;
    assign _5123 = _675 == _2613;
    assign _5124 = ~ _5123;
    assign _5121 = _455[0:0];
    assign _5125 = _5121 & _5124;
    assign _5128 = _5125 ? _5127 : _675;
    assign _5118 = _455[0:0];
    assign _5119 = ~ _5118;
    assign _5117 = f_chg_now[0:0];
    assign _5120 = _5117 & _5119;
    assign _5130 = _5120 ? _2321 : _5128;
    assign _5114 = _419 == _1348;
    assign _5116 = _5114 ? _1207 : _675;
    assign _5113 = _419 == _1347;
    assign _5131 = _5113 ? _5130 : _5116;
    assign _377 = _5131;
    always @(posedge _397) begin
        if (_395)
            _675 <= _1207;
        else
            _675 <= _377;
    end
    assign _677 = _675 == _2613;
    assign _680 = _677 ? _675 : _679;
    assign _670 = _455[0:0];
    assign _671 = ~ _670;
    assign _669 = f_chg_now[0:0];
    assign _672 = _669 & _671;
    assign _682 = _672 ? _2321 : _680;
    assign _666 = f_changed_all[0:0];
    assign _667 = f_in_fetch & _666;
    assign _683 = _667 ? _682 : _1207;
    assign _915 = _885[0:0];
    assign _917 = _915 ? _683 : _1207;
    assign _658 = _654 + _2321;
    assign _5146 = _654 + _2321;
    assign _5142 = _654 == _2613;
    assign _5143 = ~ _5142;
    assign _5140 = _455[1:1];
    assign _5144 = _5140 & _5143;
    assign _5147 = _5144 ? _5146 : _654;
    assign _5137 = _455[1:1];
    assign _5138 = ~ _5137;
    assign _5136 = f_chg_now[1:1];
    assign _5139 = _5136 & _5138;
    assign _5149 = _5139 ? _2321 : _5147;
    assign _5133 = _419 == _1348;
    assign _5135 = _5133 ? _1207 : _654;
    assign _5132 = _419 == _1347;
    assign _5150 = _5132 ? _5149 : _5135;
    assign _378 = _5150;
    always @(posedge _397) begin
        if (_395)
            _654 <= _1207;
        else
            _654 <= _378;
    end
    assign _656 = _654 == _2613;
    assign _659 = _656 ? _654 : _658;
    assign _649 = _455[1:1];
    assign _650 = ~ _649;
    assign _648 = f_chg_now[1:1];
    assign _651 = _648 & _650;
    assign _661 = _651 ? _2321 : _659;
    assign _645 = f_changed_all[1:1];
    assign _646 = f_in_fetch & _645;
    assign _662 = _646 ? _661 : _1207;
    assign _912 = _885[1:1];
    assign _914 = _912 ? _662 : _1207;
    assign _918 = _914 < _917;
    assign _919 = _918 ? _917 : _914;
    assign _635 = _631 + _2321;
    assign _5165 = _631 + _2321;
    assign _5161 = _631 == _2613;
    assign _5162 = ~ _5161;
    assign _5159 = _455[2:2];
    assign _5163 = _5159 & _5162;
    assign _5166 = _5163 ? _5165 : _631;
    assign _5156 = _455[2:2];
    assign _5157 = ~ _5156;
    assign _5155 = f_chg_now[2:2];
    assign _5158 = _5155 & _5157;
    assign _5168 = _5158 ? _2321 : _5166;
    assign _5152 = _419 == _1348;
    assign _5154 = _5152 ? _1207 : _631;
    assign _5151 = _419 == _1347;
    assign _5169 = _5151 ? _5168 : _5154;
    assign _379 = _5169;
    always @(posedge _397) begin
        if (_395)
            _631 <= _1207;
        else
            _631 <= _379;
    end
    assign _633 = _631 == _2613;
    assign _636 = _633 ? _631 : _635;
    assign _626 = _455[2:2];
    assign _627 = ~ _626;
    assign _625 = f_chg_now[2:2];
    assign _628 = _625 & _627;
    assign _638 = _628 ? _2321 : _636;
    assign _622 = f_changed_all[2:2];
    assign _623 = f_in_fetch & _622;
    assign _639 = _623 ? _638 : _1207;
    assign _907 = _885[2:2];
    assign _909 = _907 ? _639 : _1207;
    assign _614 = _610 + _2321;
    assign _5184 = _610 + _2321;
    assign _5180 = _610 == _2613;
    assign _5181 = ~ _5180;
    assign _5178 = _455[3:3];
    assign _5182 = _5178 & _5181;
    assign _5185 = _5182 ? _5184 : _610;
    assign _5175 = _455[3:3];
    assign _5176 = ~ _5175;
    assign _5174 = f_chg_now[3:3];
    assign _5177 = _5174 & _5176;
    assign _5187 = _5177 ? _2321 : _5185;
    assign _5171 = _419 == _1348;
    assign _5173 = _5171 ? _1207 : _610;
    assign _5170 = _419 == _1347;
    assign _5188 = _5170 ? _5187 : _5173;
    assign _380 = _5188;
    always @(posedge _397) begin
        if (_395)
            _610 <= _1207;
        else
            _610 <= _380;
    end
    assign _612 = _610 == _2613;
    assign _615 = _612 ? _610 : _614;
    assign _605 = _455[3:3];
    assign _606 = ~ _605;
    assign _604 = f_chg_now[3:3];
    assign _607 = _604 & _606;
    assign _617 = _607 ? _2321 : _615;
    assign _601 = f_changed_all[3:3];
    assign _602 = f_in_fetch & _601;
    assign _618 = _602 ? _617 : _1207;
    assign _904 = _885[3:3];
    assign _906 = _904 ? _618 : _1207;
    assign _910 = _906 < _909;
    assign _911 = _910 ? _909 : _906;
    assign _920 = _911 < _919;
    assign _921 = _920 ? _919 : _911;
    assign _589 = _585 + _2321;
    assign _5203 = _585 + _2321;
    assign _5199 = _585 == _2613;
    assign _5200 = ~ _5199;
    assign _5197 = _455[4:4];
    assign _5201 = _5197 & _5200;
    assign _5204 = _5201 ? _5203 : _585;
    assign _5194 = _455[4:4];
    assign _5195 = ~ _5194;
    assign _5193 = f_chg_now[4:4];
    assign _5196 = _5193 & _5195;
    assign _5206 = _5196 ? _2321 : _5204;
    assign _5190 = _419 == _1348;
    assign _5192 = _5190 ? _1207 : _585;
    assign _5189 = _419 == _1347;
    assign _5207 = _5189 ? _5206 : _5192;
    assign _381 = _5207;
    always @(posedge _397) begin
        if (_395)
            _585 <= _1207;
        else
            _585 <= _381;
    end
    assign _587 = _585 == _2613;
    assign _590 = _587 ? _585 : _589;
    assign _580 = _455[4:4];
    assign _581 = ~ _580;
    assign _579 = f_chg_now[4:4];
    assign _582 = _579 & _581;
    assign _592 = _582 ? _2321 : _590;
    assign _576 = f_changed_all[4:4];
    assign _577 = f_in_fetch & _576;
    assign _593 = _577 ? _592 : _1207;
    assign _897 = _885[4:4];
    assign _899 = _897 ? _593 : _1207;
    assign _568 = _564 + _2321;
    assign _5222 = _564 + _2321;
    assign _5218 = _564 == _2613;
    assign _5219 = ~ _5218;
    assign _5216 = _455[5:5];
    assign _5220 = _5216 & _5219;
    assign _5223 = _5220 ? _5222 : _564;
    assign _5213 = _455[5:5];
    assign _5214 = ~ _5213;
    assign _5212 = f_chg_now[5:5];
    assign _5215 = _5212 & _5214;
    assign _5225 = _5215 ? _2321 : _5223;
    assign _5209 = _419 == _1348;
    assign _5211 = _5209 ? _1207 : _564;
    assign _5208 = _419 == _1347;
    assign _5226 = _5208 ? _5225 : _5211;
    assign _382 = _5226;
    always @(posedge _397) begin
        if (_395)
            _564 <= _1207;
        else
            _564 <= _382;
    end
    assign _566 = _564 == _2613;
    assign _569 = _566 ? _564 : _568;
    assign _559 = _455[5:5];
    assign _560 = ~ _559;
    assign _558 = f_chg_now[5:5];
    assign _561 = _558 & _560;
    assign _571 = _561 ? _2321 : _569;
    assign _555 = f_changed_all[5:5];
    assign _556 = f_in_fetch & _555;
    assign _572 = _556 ? _571 : _1207;
    assign _894 = _885[5:5];
    assign _896 = _894 ? _572 : _1207;
    assign _900 = _896 < _899;
    assign _901 = _900 ? _899 : _896;
    assign _545 = _541 + _2321;
    assign _5241 = _541 + _2321;
    assign _5237 = _541 == _2613;
    assign _5238 = ~ _5237;
    assign _5235 = _455[6:6];
    assign _5239 = _5235 & _5238;
    assign _5242 = _5239 ? _5241 : _541;
    assign _5232 = _455[6:6];
    assign _5233 = ~ _5232;
    assign _5231 = f_chg_now[6:6];
    assign _5234 = _5231 & _5233;
    assign _5244 = _5234 ? _2321 : _5242;
    assign _5228 = _419 == _1348;
    assign _5230 = _5228 ? _1207 : _541;
    assign _5227 = _419 == _1347;
    assign _5245 = _5227 ? _5244 : _5230;
    assign _383 = _5245;
    always @(posedge _397) begin
        if (_395)
            _541 <= _1207;
        else
            _541 <= _383;
    end
    assign _543 = _541 == _2613;
    assign _546 = _543 ? _541 : _545;
    assign _536 = _455[6:6];
    assign _537 = ~ _536;
    assign _535 = f_chg_now[6:6];
    assign _538 = _535 & _537;
    assign _548 = _538 ? _2321 : _546;
    assign _532 = f_changed_all[6:6];
    assign _533 = f_in_fetch & _532;
    assign _549 = _533 ? _548 : _1207;
    assign _889 = _885[6:6];
    assign _891 = _889 ? _549 : _1207;
    assign _524 = _520 + _2321;
    assign _5260 = _520 + _2321;
    assign _5256 = _520 == _2613;
    assign _5257 = ~ _5256;
    assign _5254 = _455[7:7];
    assign _5258 = _5254 & _5257;
    assign _5261 = _5258 ? _5260 : _520;
    assign _5251 = _455[7:7];
    assign _5252 = ~ _5251;
    assign _5250 = f_chg_now[7:7];
    assign _5253 = _5250 & _5252;
    assign _5263 = _5253 ? _2321 : _5261;
    assign _5247 = _419 == _1348;
    assign _5249 = _5247 ? _1207 : _520;
    assign _5246 = _419 == _1347;
    assign _5264 = _5246 ? _5263 : _5249;
    assign _384 = _5264;
    always @(posedge _397) begin
        if (_395)
            _520 <= _1207;
        else
            _520 <= _384;
    end
    assign _522 = _520 == _2613;
    assign _525 = _522 ? _520 : _524;
    assign _515 = _455[7:7];
    assign _516 = ~ _515;
    assign _514 = f_chg_now[7:7];
    assign _517 = _514 & _516;
    assign _527 = _517 ? _2321 : _525;
    assign _511 = f_changed_all[7:7];
    assign _512 = f_in_fetch & _511;
    assign _528 = _512 ? _527 : _1207;
    assign _885 = _881[23:16];
    assign _886 = _885[7:7];
    assign _888 = _886 ? _528 : _1207;
    assign _892 = _888 < _891;
    assign _893 = _892 ? _891 : _888;
    assign _902 = _893 < _901;
    assign _903 = _902 ? _901 : _893;
    assign _922 = _903 < _921;
    assign _923 = _922 ? _921 : _903;
    assign _924 = { _1250,
                    _923 };
    assign _5267 = f_beat == _2321;
    assign _5268 = _5267 ? _389 : _433;
    assign _5265 = _419 == _1347;
    assign _5269 = _5265 ? _5268 : _433;
    assign _385 = _5269;
    always @(posedge _397) begin
        if (_395)
            _433 <= _423;
        else
            _433 <= _385;
    end
    assign _500 = f_beat == _2321;
    assign _501 = f_in_fetch & _500;
    assign _502 = _501 ? _389 : _433;
    assign _5272 = f_beat == _2308;
    assign _5273 = _5272 ? _389 : _430;
    assign _5270 = _419 == _1347;
    assign _5274 = _5270 ? _5273 : _430;
    assign _386 = _5274;
    always @(posedge _397) begin
        if (_395)
            _430 <= _423;
        else
            _430 <= _386;
    end
    assign _496 = f_beat == _2308;
    assign _497 = f_in_fetch & _496;
    assign _498 = _497 ? _389 : _430;
    assign _5277 = f_beat == _2619;
    assign _5278 = _5277 ? _389 : _427;
    assign _5275 = _419 == _1347;
    assign _5279 = _5275 ? _5278 : _427;
    assign _387 = _5279;
    always @(posedge _397) begin
        if (_395)
            _427 <= _423;
        else
            _427 <= _387;
    end
    assign _492 = f_beat == _2619;
    assign _493 = f_in_fetch & _492;
    assign _494 = _493 ? _389 : _427;
    assign _389 = ram_rec_rdata;
    assign _488 = f_beat == _2309;
    assign _489 = f_in_fetch & _488;
    assign _490 = _489 ? _389 : _424;
    assign _503 = { _490,
                    _494,
                    _498,
                    _502 };
    assign _881 = _503[287:176];
    assign _882 = _881[41:26];
    assign _883 = { gnd,
                    _882 };
    assign _925 = _883 + _924;
    always @(posedge _397) begin
        if (_395)
            _928 <= _1266;
        else
            _928 <= _925;
    end
    assign gnd = 1'b0;
    assign _880 = { gnd,
                    _877 };
    assign _929 = _880 < _928;
    assign _930 = ~ _929;
    assign _934 = _930 | _933;
    assign _943 = _934 & _942;
    assign _5307 = _476 + _5343;
    assign _5303 = _476 == _1196;
    assign _5304 = ~ _5303;
    assign _5305 = _5301 & _5304;
    assign _5308 = _5305 ? _5307 : _476;
    assign _5287 = _5286[2:2];
    assign _5288 = _2451 & _5287;
    assign _5310 = _5288 ? _1306 : _5308;
    assign _5312 = _2648 ? _1306 : _5310;
    assign _390 = _5312;
    always @(posedge _397) begin
        if (_395)
            _476 <= _1306;
        else
            _476 <= _390;
    end
    assign _5324 = _473 + _5343;
    assign _5320 = _473 == _1196;
    assign _5321 = ~ _5320;
    assign _5299 = 9'b111111111;
    assign _5300 = _5292 == _5299;
    assign _5297 = 6'b111111;
    assign _5296 = _5292[5:0];
    assign _5298 = _5296 == _5297;
    assign _5291 = 9'b000000000;
    assign _5313 = 9'b000000001;
    assign _5314 = _5292 + _5313;
    assign _5316 = _2648 ? _5291 : _5314;
    assign _391 = _5316;
    always @(posedge _397) begin
        if (_395)
            _5292 <= _5291;
        else
            _5292 <= _391;
    end
    assign _5293 = _5292[2:0];
    assign _5295 = _5293 == _2613;
    assign _5289 = _827[63:62];
    always @* begin
        case (_5289)
        0:
            _5301 <= vdd;
        1:
            _5301 <= _5295;
        2:
            _5301 <= _5298;
        default:
            _5301 <= _5300;
        endcase
    end
    assign _5322 = _5301 & _5321;
    assign _5325 = _5322 ? _5324 : _473;
    assign _5317 = _5286[1:1];
    assign _5318 = _2451 & _5317;
    assign _5327 = _5318 ? _1306 : _5325;
    assign _5329 = _2648 ? _1306 : _5327;
    assign _392 = _5329;
    always @(posedge _397) begin
        if (_395)
            _473 <= _1306;
        else
            _473 <= _392;
    end
    assign _876 = _832[25:24];
    always @* begin
        case (_876)
        0:
            _877 <= _470;
        1:
            _877 <= _473;
        2:
            _877 <= _476;
        default:
            _877 <= _476;
        endcase
    end
    assign _879 = _877 == _1196;
    assign _947 = _879 ? _946 : _943;
    always @(posedge _397) begin
        if (_395)
            _458 <= _1356;
        else
            _458 <= _442;
    end
    assign f_chg_now = _442 ^ _458;
    assign _5331 = _419 == _1348;
    assign _5333 = _5331 ? _1356 : _455;
    assign _5330 = _419 == _1347;
    assign _5334 = _5330 ? f_changed_all : _5333;
    assign _5336 = _2648 ? _1356 : _5334;
    assign _393 = _5336;
    always @(posedge _397) begin
        if (_395)
            _455 <= _1356;
        else
            _455 <= _393;
    end
    assign f_changed_all = _455 | f_chg_now;
    assign _870 = f_changed_all & f_chgmask1;
    assign _872 = _870 == _1356;
    assign _873 = ~ _872;
    assign f_chgmask1 = _832[23:16];
    assign _869 = f_chgmask1 == _1356;
    assign _874 = _869 | _873;
    assign _863 = _832[7:0];
    assign _861 = _832[15:8];
    assign vdd = 1'b1;
    assign _395 = clear;
    assign _397 = clock;
    assign _399 = pins_in;
    always @(posedge _397) begin
        if (_395)
            _439 <= _1356;
        else
            _439 <= _399;
    end
    always @(posedge _397) begin
        if (_395)
            _442 <= _1356;
        else
            _442 <= _439;
    end
    assign _862 = _442 ^ _861;
    assign _864 = _862 & _863;
    assign _866 = _864 == _1356;
    assign _832 = _434[287:176];
    assign f_valid1 = _832[111:111];
    assign _867 = f_valid1 & _866;
    assign _875 = _867 & _874;
    assign _948 = _875 & _947;
    assign _953 = _948 & _952;
    assign _992 = _953 & _991;
    assign _993 = f_in_eval & _992;
    assign _997 = _993 & _996;
    assign f_fire1 = _997 & _859;
    assign _1141 = f_fire1 ? _1347 : _1139;
    assign f_winner = f_fire0 ? _3346 : _1141;
    always @* begin
        case (f_winner)
        0:
            _5284 <= _5280;
        1:
            _5284 <= _5281;
        2:
            _5284 <= _5282;
        default:
            _5284 <= _5283;
        endcase
    end
    assign _5286 = _2450 ? _5285 : _5284;
    assign _5337 = _5286[0:0];
    assign _2449 = f_beat == _2309;
    assign f_in_fetch = _419 == _1347;
    assign _2450 = f_in_fetch & _2449;
    assign _2451 = _2450 | _1323;
    assign _5338 = _2451 & _5337;
    assign _5347 = _5338 ? _1306 : _5345;
    assign _5349 = _2648 ? _1306 : _5347;
    assign _400 = _5349;
    always @(posedge _397) begin
        if (_395)
            _470 <= _1306;
        else
            _470 <= _400;
    end
    assign _2702 = _827[33:32];
    always @* begin
        case (_2702)
        0:
            _2703 <= _470;
        1:
            _2703 <= _473;
        2:
            _2703 <= _476;
        default:
            _2703 <= _476;
        endcase
    end
    assign _2701 = _827[49:34];
    assign _2704 = _2701 < _2703;
    assign _827 = _434[63:0];
    assign _2699 = _827[31:31];
    assign _2697 = ~ _1323;
    assign _2698 = f_in_eval & _2697;
    assign _2700 = _2698 & _2699;
    assign _2705 = _2700 & _2704;
    assign _2710 = _2705 & _2709;
    assign _2718 = _2710 | f_unexp_now;
    assign f_viol_now = _2718 | f_amb_now;
    assign _5355 = f_viol_now ? _5354 : f_beat;
    assign _5358 = _1323 ? _5357 : _5355;
    assign _5351 = _419 == _1348;
    assign _5359 = _5351 ? _5358 : f_beat;
    assign _5350 = _419 == _1347;
    assign _5362 = _5350 ? _5361 : _5359;
    assign _5364 = _2648 ? _1207 : _5362;
    assign _401 = _5364;
    always @(posedge _397) begin
        if (_395)
            f_beat <= _1207;
        else
            f_beat <= _401;
    end
    assign _5367 = f_beat == _2309;
    assign _5368 = _5367 ? _389 : _424;
    assign _5365 = _419 == _1347;
    assign _5369 = _5365 ? _5368 : _424;
    assign _402 = _5369;
    always @(posedge _397) begin
        if (_395)
            _424 <= _423;
        else
            _424 <= _402;
    end
    assign _434 = { _424,
                    _427,
                    _430,
                    _433 };
    assign _435 = _434[175:64];
    assign f_valid0 = _435[111:111];
    assign _449 = f_valid0 & _448;
    assign _466 = _449 & _465;
    assign _715 = _466 & _714;
    assign _772 = _715 & _771;
    assign _816 = _772 & _815;
    assign f_in_eval = _419 == _1348;
    assign _817 = f_in_eval & _816;
    assign _826 = _817 & _825;
    assign f_fire0 = _826 & _859;
    assign _1227 = f_fire0 | f_fire1;
    assign _1228 = _1227 | f_fire2;
    assign _1323 = _1228 | f_fire3;
    assign _5388 = _1323 ? _5387 : _5385;
    assign _5373 = _419 == _2722;
    assign _5375 = _5373 ? _3346 : _419;
    assign _5371 = _419 == _1348;
    assign _5389 = _5371 ? _5388 : _5375;
    assign _5370 = _419 == _1347;
    assign _5392 = _5370 ? _5391 : _5389;
    assign _404 = host_stop;
    assign _5394 = _404 ? _3346 : _5392;
    assign _5396 = _2648 ? _1347 : _5394;
    assign _405 = _5396;
    always @(posedge _397) begin
        if (_395)
            _419 <= _3346;
        else
            _419 <= _405;
    end
    assign _1381 = _419 == _3346;
    assign _407 = host_verify;
    assign _3503 = _407 & _1381;
    assign _3505 = _3503 & _3504;
    assign _5398 = _3505 ? _2570 : f_sweeping;
    assign _5408 = f_sweeping ? _5407 : _5398;
    assign _408 = _5408;
    always @(posedge _397) begin
        if (_395)
            f_sweeping <= _1199;
        else
            f_sweeping <= _408;
    end
    assign _5421 = f_sweeping ? _5420 : _5414;
    assign _409 = _5421;
    always @(posedge _397) begin
        if (_395)
            f_image_valid <= _1199;
        else
            f_image_valid <= _409;
    end
    assign _411 = host_start;
    assign _2647 = _411 & f_image_valid;
    assign _2648 = _2647 & _2598;
    assign _5445 = _2648 ? _1356 : _5443;
    assign _412 = _5445;
    always @(posedge _397) begin
        if (_395)
            f_pout <= _1356;
        else
            f_pout <= _412;
    end
    assign _3428 = f_pout[7:7];
    assign _414 = host_pin_src;
    assign _3424 = _414[23:21];
    always @* begin
        case (_3424)
        0:
            _3435 <= _3428;
        1:
            _3435 <= f_lane0_out;
        2:
            _3435 <= _3429;
        3:
            _3435 <= _3430;
        4:
            _3435 <= _3432;
        5:
            _3435 <= f_lane1_out;
        6:
            _3435 <= _3433;
        default:
            _3435 <= _3434;
        endcase
    end
    assign _3499 = { _3435,
                     _3444,
                     _3453,
                     _3462,
                     _3471,
                     _3480,
                     _3489,
                     _3498 };
    assign _5447 = _3499 & _5446;
    assign pins_out = _5447;
    assign pins_oe = _3502;
    assign st_running = _3359;
    assign st_in_entry = f_in_fetch;
    assign st_cur_loc = _1331;
    assign st_accepting = _3358;
    assign st_taken = _3356;
    assign st_taken_edge = _3353;
    assign st_viol = _3350;
    assign st_viol_kind = _3347;
    assign st_timestamp = ts_reg;
    assign st_tx_full = _2378;
    assign st_tx_empty = _731;
    assign st_rx_data = _3342;
    assign st_rx_empty = _3133;
    assign st_vlog_data = _3131;
    assign st_vlog_empty = _2746;
    assign st_cov_rdata = _2754;
    assign st_irq = _2750;
    assign st_halted_viol = _2683;
    assign st_rx_overflow = _2676;
    assign st_vlog_overflow = _2658;
    assign st_cov_overrun = _2651;
    assign st_host_err = _2632;
    assign st_host_err_cause = _2637;
    assign st_lane_active = _2577;
    assign st_image_valid = f_image_valid;
    assign st_verify_busy = f_sweeping;
    assign st_tx_collision = _2569;
    assign st_drops = _2519;
    assign st_lane_status = _2373;
    assign st_pkt_busy = _246;
    assign st_pkt_rdata = _2263;
    assign st_pkt_cnt = _2257;
    assign st_spec_locs = _1404;
    assign ram_rec_addr = _2256;
    assign ram_rec_re = _2239;
    assign ram_rec_we = _2173;
    assign ram_rec_wdata = _2172;
    assign ram_cov_addr = _1400;
    assign ram_cov_re = _1395;
    assign ram_cov_we = _1392;
    assign ram_cov_wdata = _1379;

endmodule
