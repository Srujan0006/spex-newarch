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
    pins_hn,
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
    input [7:0] pins_hn;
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
    wire [7:0] _2282;
    wire [3:0] _2280;
    wire [3:0] _2279;
    wire _2281;
    wire [7:0] _2283;
    wire [7:0] _2277;
    wire [3:0] _2275;
    wire [3:0] _2274;
    wire _2276;
    wire [7:0] _2278;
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
    wire [7:0] _19;
    wire [7:0] _1418;
    wire [7:0] _20;
    reg [7:0] _1417;
    wire [7:0] _1832;
    wire [7:0] _21;
    reg [7:0] f_pkt_wd1;
    wire [7:0] _2227;
    wire [7:0] _22;
    reg [7:0] f_pkt_wd0;
    reg [7:0] _2242;
    wire [7:0] _2241;
    wire [3:0] _2239;
    wire [3:0] _2238;
    wire _2240;
    wire [7:0] _2243;
    wire [127:0] _2319;
    wire [127:0] _2320;
    wire _2321;
    wire _2375;
    wire _2386;
    wire _2322;
    wire _2387;
    wire [1:0] _2402;
    wire [7:0] _2403;
    wire [7:0] _2400;
    wire [7:0] _27;
    wire [7:0] _2395;
    wire [7:0] _2396;
    wire [7:0] _2401;
    wire [7:0] _2404;
    wire [23:0] _2405;
    wire [7:0] _2432;
    wire [7:0] _31;
    reg [7:0] _2411;
    wire [2:0] _2469;
    wire [2:0] _2470;
    wire [2:0] _2457;
    wire [2:0] _2456;
    wire [2:0] _2458;
    wire [2:0] _2459;
    wire [2:0] _2471;
    wire [2:0] _2473;
    wire [2:0] _2475;
    wire [2:0] _34;
    reg [2:0] _2455;
    wire [7:0] _2520;
    wire [2:0] _2513;
    wire [2:0] _2501;
    wire [2:0] _2502;
    wire [2:0] _2514;
    wire [2:0] _2516;
    wire [2:0] _2518;
    wire [2:0] _35;
    reg [2:0] _2498;
    wire [7:0] _2519;
    wire [15:0] _2521;
    wire [7:0] _2549;
    wire [7:0] _2550;
    wire _2546;
    wire _2547;
    wire _2538;
    wire _2535;
    wire _2536;
    wire _2532;
    wire _2529;
    wire _2530;
    wire _2531;
    wire _2533;
    wire _2537;
    wire _2539;
    wire _2528;
    wire _2540;
    wire _2541;
    wire _2548;
    wire [7:0] _2551;
    wire [7:0] _2553;
    wire [7:0] _37;
    reg [7:0] _2544;
    wire [7:0] _2589;
    wire _2585;
    wire _2586;
    wire _2577;
    wire _2574;
    wire _2575;
    wire _2571;
    wire _2568;
    wire _2569;
    wire _2570;
    wire _2572;
    wire _2576;
    wire _2578;
    wire _2527;
    wire _2566;
    wire _2567;
    wire _2579;
    wire _2580;
    wire _2587;
    wire [7:0] _2590;
    wire [7:0] _2592;
    wire [7:0] _38;
    reg [7:0] _2583;
    wire [7:0] _2632;
    wire _2628;
    wire _2629;
    wire _2622;
    wire _2623;
    wire _2630;
    wire [7:0] _2633;
    wire [7:0] _2635;
    wire [7:0] _39;
    reg [7:0] _2626;
    wire [7:0] _2647;
    wire _2643;
    wire _2644;
    wire _2645;
    wire [7:0] _2648;
    wire [7:0] _2650;
    wire [7:0] _40;
    reg [7:0] _2641;
    wire [7:0] _2663;
    wire _2659;
    wire _2660;
    wire _2661;
    wire [7:0] _2664;
    wire _42;
    wire [7:0] _2666;
    wire [7:0] _43;
    reg [7:0] _2657;
    wire [39:0] _2667;
    wire _2718;
    wire _2680;
    wire _2714;
    wire _2719;
    wire _2721;
    wire _45;
    reg _2717;
    wire [1:0] _2725;
    wire [2:0] _2786;
    wire [2:0] _2788;
    wire [2:0] _50;
    reg [2:0] _2785;
    wire _2781;
    wire [2:0] _2771;
    wire [2:0] _2767;
    wire [2:0] _2768;
    wire [2:0] _2772;
    wire [2:0] _2763;
    wire [2:0] _2762;
    wire [2:0] _2764;
    wire [2:0] _2761;
    wire [2:0] _2765;
    wire [2:0] _2773;
    wire _2756;
    wire _2752;
    wire _2753;
    wire _2754;
    wire _2755;
    wire _2757;
    wire _2758;
    wire _2747;
    wire _2748;
    wire _2749;
    wire _2739;
    wire _2740;
    wire [1:0] _53;
    wire _2737;
    wire _2738;
    wire _2741;
    wire _2750;
    wire _54;
    reg _1340;
    wire _2733;
    wire _2732;
    wire _2734;
    wire _2730;
    wire _56;
    wire _58;
    wire _2729;
    wire _2731;
    wire _2735;
    wire _2727;
    wire _2726;
    wire _2728;
    wire _2736;
    wire _2751;
    wire _2759;
    wire [2:0] _2774;
    wire _2776;
    wire _2777;
    wire _2782;
    wire _2790;
    wire _60;
    wire _2792;
    wire _61;
    reg _2780;
    wire [7:0] _63;
    reg [7:0] _1335;
    wire [7:0] _1332;
    wire _2652;
    wire _2653;
    wire _2793;
    wire _2794;
    wire _64;
    reg _1327;
    wire _66;
    wire _1324;
    wire _2651;
    wire _2654;
    wire _2801;
    wire _2803;
    wire _67;
    reg _2799;
    wire _2638;
    wire _2808;
    wire _2810;
    wire _69;
    reg _2806;
    wire _2811;
    wire f_pkt_drop1;
    wire _71;
    wire _2813;
    wire f_pkt_drop0;
    wire _72;
    wire _2820;
    wire _2818;
    wire _2620;
    wire _2613;
    wire _2621;
    wire _2564;
    wire _2560;
    wire _2565;
    wire _2815;
    wire _73;
    wire _2816;
    wire _2817;
    wire _2819;
    wire _2821;
    wire _2826;
    wire _2828;
    wire _74;
    reg _2824;
    wire _2832;
    wire _2833;
    wire _2838;
    wire _78;
    wire _2840;
    wire _2842;
    wire _79;
    reg _2836;
    wire _2871;
    wire _2873;
    wire _2869;
    wire _2875;
    wire _2876;
    wire _2877;
    wire _2844;
    wire _2878;
    wire _2880;
    wire _80;
    reg _2831;
    wire _2895;
    wire [4:0] _82;
    wire [5:0] _2888;
    wire _2889;
    wire _2890;
    wire _84;
    wire _2891;
    wire [4:0] _2883;
    wire [4:0] _2881;
    wire [4:0] _86;
    wire _2882;
    wire [4:0] _2884;
    wire [5:0] _2885;
    wire _2886;
    wire _2887;
    wire _2892;
    wire _2896;
    wire _2897;
    wire _2898;
    wire [31:0] _89;
    wire [31:0] _2901;
    wire _2899;
    wire _2900;
    wire [31:0] _2902;
    wire _3276;
    wire _3277;
    wire [47:0] _3274;
    reg [47:0] _3278;
    wire _3270;
    wire _3271;
    reg [47:0] _3272;
    wire _3264;
    wire _3265;
    reg [47:0] _3266;
    wire _3258;
    wire _3259;
    reg [47:0] _3260;
    wire _3252;
    wire _3253;
    reg [47:0] _3254;
    wire _3246;
    wire _3247;
    reg [47:0] _3248;
    wire _3240;
    wire _3241;
    reg [47:0] _3242;
    wire [2:0] _2909;
    wire [2:0] _2910;
    wire [2:0] _92;
    reg [2:0] _2907;
    wire _3234;
    wire _3235;
    wire [2:0] _3201;
    wire [28:0] _2918;
    wire [28:0] _2917;
    wire [28:0] _2920;
    wire [28:0] _2921;
    wire [2:0] _2914;
    wire _2916;
    wire [28:0] _2922;
    wire [28:0] _93;
    reg [28:0] ts_hi_m1;
    wire [28:0] _3199;
    wire [2:0] _2940;
    wire _2936;
    wire _2937;
    wire _2934;
    wire _2938;
    wire [2:0] _2941;
    wire _2931;
    wire _2932;
    wire _2929;
    wire _2928;
    wire _2930;
    wire _2933;
    wire [2:0] _2943;
    wire _2924;
    wire [2:0] _2944;
    wire [2:0] _94;
    reg [2:0] _2927;
    wire _3190;
    wire [2:0] _3192;
    wire [2:0] _2961;
    wire _2957;
    wire _2958;
    wire _2955;
    wire _2959;
    wire [2:0] _2962;
    wire _2952;
    wire _2953;
    wire _2950;
    wire _2949;
    wire _2951;
    wire _2954;
    wire [2:0] _2964;
    wire _2945;
    wire [2:0] _2965;
    wire [2:0] _95;
    reg [2:0] _2948;
    wire _3187;
    wire [2:0] _3189;
    wire [2:0] _3193;
    wire [2:0] _2982;
    wire _2978;
    wire _2979;
    wire _2976;
    wire _2980;
    wire [2:0] _2983;
    wire _2973;
    wire _2974;
    wire _2971;
    wire _2970;
    wire _2972;
    wire _2975;
    wire [2:0] _2985;
    wire _2966;
    wire [2:0] _2986;
    wire [2:0] _96;
    reg [2:0] _2969;
    wire _3183;
    wire [2:0] _3185;
    wire [2:0] _3003;
    wire _2999;
    wire _3000;
    wire _2997;
    wire _3001;
    wire [2:0] _3004;
    wire _2994;
    wire _2995;
    wire _2992;
    wire _2991;
    wire _2993;
    wire _2996;
    wire [2:0] _3006;
    wire _2987;
    wire [2:0] _3007;
    wire [2:0] _97;
    reg [2:0] _2990;
    wire _3180;
    wire [2:0] _3182;
    wire [2:0] _3186;
    wire [2:0] _3194;
    wire [2:0] _3024;
    wire _3020;
    wire _3021;
    wire _3018;
    wire _3022;
    wire [2:0] _3025;
    wire _3015;
    wire _3016;
    wire _3013;
    wire _3012;
    wire _3014;
    wire _3017;
    wire [2:0] _3027;
    wire _3008;
    wire [2:0] _3028;
    wire [2:0] _98;
    reg [2:0] _3011;
    wire _3175;
    wire [2:0] _3177;
    wire [2:0] _3045;
    wire _3041;
    wire _3042;
    wire _3039;
    wire _3043;
    wire [2:0] _3046;
    wire _3036;
    wire _3037;
    wire _3034;
    wire _3033;
    wire _3035;
    wire _3038;
    wire [2:0] _3048;
    wire _3029;
    wire [2:0] _3049;
    wire [2:0] _99;
    reg [2:0] _3032;
    wire _3172;
    wire [2:0] _3174;
    wire [2:0] _3178;
    wire [2:0] _3066;
    wire _3062;
    wire _3063;
    wire _3060;
    wire _3064;
    wire [2:0] _3067;
    wire _3057;
    wire _3058;
    wire _3055;
    wire _3054;
    wire _3056;
    wire _3059;
    wire [2:0] _3069;
    wire _3050;
    wire [2:0] _3070;
    wire [2:0] _100;
    reg [2:0] _3053;
    wire _3168;
    wire [2:0] _3170;
    wire [2:0] _3087;
    wire _3083;
    wire _3084;
    wire _3081;
    wire _3085;
    wire [2:0] _3088;
    wire _3078;
    wire _3079;
    wire _3076;
    wire _3075;
    wire _3077;
    wire _3080;
    wire [2:0] _3090;
    wire _3071;
    wire [2:0] _3091;
    wire [2:0] _101;
    reg [2:0] _3074;
    wire _3165;
    wire [2:0] _3167;
    wire [2:0] _3171;
    wire [2:0] _3179;
    wire [2:0] _3195;
    wire _3160;
    wire _3159;
    wire _3161;
    wire _3157;
    wire _3156;
    wire _3158;
    wire _3162;
    wire _3153;
    wire _3152;
    wire _3154;
    wire _3150;
    wire _3149;
    wire _3151;
    wire _3155;
    wire _3163;
    wire [2:0] _3196;
    wire _3138;
    wire _3137;
    wire _3139;
    wire [2:0] _3141;
    wire _3133;
    wire _3132;
    wire _3134;
    wire [2:0] _3136;
    wire _3142;
    wire [2:0] _3143;
    wire _3126;
    wire _3125;
    wire _3127;
    wire [2:0] _3129;
    wire _3121;
    wire _3120;
    wire _3122;
    wire [2:0] _3124;
    wire _3130;
    wire [2:0] _3131;
    wire _3144;
    wire [2:0] _3145;
    wire _3112;
    wire _3111;
    wire _3113;
    wire [2:0] _3115;
    wire _3107;
    wire _3106;
    wire _3108;
    wire [2:0] _3110;
    wire _3116;
    wire [2:0] _3117;
    wire _3100;
    wire _3099;
    wire _3101;
    wire [2:0] _3103;
    wire _3095;
    wire _3094;
    wire _3096;
    wire [2:0] _3098;
    wire _3104;
    wire [2:0] _3105;
    wire _3118;
    wire [2:0] _3119;
    wire _3146;
    wire [2:0] _3147;
    wire [2:0] _3148;
    wire [2:0] _3197;
    wire [2:0] _3092;
    wire _3198;
    wire [28:0] _3200;
    wire [31:0] _3202;
    wire [47:0] _3206;
    reg [47:0] _3209;
    wire [47:0] _102;
    reg [47:0] _3236;
    wire [2:0] _3229;
    wire [3:0] _3219;
    wire [3:0] _3217;
    wire [3:0] _3220;
    wire _2637;
    wire _2903;
    reg _3212;
    wire _103;
    wire _2904;
    wire _3215;
    wire [3:0] _3221;
    reg [3:0] _3224;
    wire [3:0] _104;
    wire _2894;
    wire _3213;
    wire _106;
    wire _3214;
    wire [2:0] _3230;
    wire [2:0] _107;
    reg [2:0] _3227;
    reg [47:0] _3279;
    wire [4:0] _3486;
    wire _3487;
    wire _3488;
    reg [7:0] _3489;
    wire [4:0] _3480;
    wire _3481;
    wire _3482;
    reg [7:0] _3483;
    wire [4:0] _3474;
    wire _3475;
    wire _3476;
    reg [7:0] _3477;
    wire [4:0] _3468;
    wire _3469;
    wire _3470;
    reg [7:0] _3471;
    wire [4:0] _3462;
    wire _3463;
    wire _3464;
    reg [7:0] _3465;
    wire [4:0] _3456;
    wire _3457;
    wire _3458;
    reg [7:0] _3459;
    wire [4:0] _3450;
    wire _3451;
    wire _3452;
    reg [7:0] _3453;
    wire [4:0] _3444;
    wire _3445;
    wire _3446;
    reg [7:0] _3447;
    wire [4:0] _3438;
    wire _3439;
    wire _3440;
    reg [7:0] _3441;
    wire [4:0] _3432;
    wire _3433;
    wire _3434;
    reg [7:0] _3435;
    wire [4:0] _3426;
    wire _3427;
    wire _3428;
    reg [7:0] _3429;
    wire [4:0] _3420;
    wire _3421;
    wire _3422;
    reg [7:0] _3423;
    wire [4:0] _3414;
    wire _3415;
    wire _3416;
    reg [7:0] _3417;
    wire [4:0] _3408;
    wire _3409;
    wire _3410;
    reg [7:0] _3411;
    wire [4:0] _3402;
    wire _3403;
    wire _3404;
    reg [7:0] _3405;
    wire [4:0] _3396;
    wire _3397;
    wire _3398;
    reg [7:0] _3399;
    wire [4:0] _3390;
    wire _3391;
    wire _3392;
    reg [7:0] _3393;
    wire [4:0] _3384;
    wire _3385;
    wire _3386;
    reg [7:0] _3387;
    wire [4:0] _3378;
    wire _3379;
    wire _3380;
    reg [7:0] _3381;
    wire [4:0] _3372;
    wire _3373;
    wire _3374;
    reg [7:0] _3375;
    wire [4:0] _3366;
    wire _3367;
    wire _3368;
    reg [7:0] _3369;
    wire [4:0] _3360;
    wire _3361;
    wire _3362;
    reg [7:0] _3363;
    wire [4:0] _3354;
    wire _3355;
    wire _3356;
    reg [7:0] _3357;
    wire [4:0] _3348;
    wire _3349;
    wire _3350;
    reg [7:0] _3351;
    wire [4:0] _3342;
    wire _3343;
    wire _3344;
    reg [7:0] _3345;
    wire [4:0] _3336;
    wire _3337;
    wire _3338;
    reg [7:0] _3339;
    wire [4:0] _3330;
    wire _3331;
    wire _3332;
    reg [7:0] _3333;
    wire [4:0] _3324;
    wire _3325;
    wire _3326;
    reg [7:0] _3327;
    wire [4:0] _3318;
    wire _3319;
    wire _3320;
    reg [7:0] _3321;
    wire [4:0] _3312;
    wire _3313;
    wire _3314;
    reg [7:0] _3315;
    wire _3307;
    wire _3308;
    reg [7:0] _3309;
    wire [4:0] _3288;
    wire [4:0] _3289;
    wire [4:0] _110;
    reg [4:0] _3286;
    wire _3301;
    wire _3302;
    reg [7:0] _3303;
    wire [4:0] _3296;
    wire [4:0] _3297;
    wire [4:0] _111;
    reg [4:0] _3294;
    reg [7:0] _3490;
    wire [31:0] _3491;
    wire [31:0] _3492;
    wire [31:0] _115;
    reg [31:0] ts_reg;
    wire [1:0] _3494;
    wire [1:0] _3203;
    wire [1:0] _3205;
    reg [1:0] _3495;
    reg _3498;
    reg [1:0] _3501;
    reg _3504;
    wire _3505;
    wire _3506;
    wire _3507;
    wire [7:0] _3648;
    wire [7:0] _3649;
    wire [7:0] _3529;
    wire [7:0] _3527;
    wire [7:0] _3526;
    wire [7:0] _3525;
    wire [7:0] _3524;
    reg [7:0] _3528;
    wire [7:0] _3530;
    wire [7:0] _3531;
    wire [7:0] _3522;
    wire [7:0] _3523;
    wire [7:0] _3532;
    wire [7:0] _3566;
    wire [7:0] _3567;
    wire [7:0] _3569;
    wire [7:0] _3571;
    wire [7:0] _125;
    reg [7:0] f_poe;
    wire [7:0] _3650;
    wire [7:0] _128;
    wire [7:0] _5598;
    wire _3645;
    wire _3644;
    wire _3642;
    wire _3643;
    wire _3641;
    wire _3640;
    wire _3639;
    wire [2:0] _3638;
    reg _3646;
    wire _3636;
    wire _3635;
    wire _3633;
    wire _3634;
    wire _3632;
    wire _3631;
    wire _3630;
    wire [2:0] _3629;
    reg _3637;
    wire _3627;
    wire _3626;
    wire _3624;
    wire _3625;
    wire _3623;
    wire _3622;
    wire _3621;
    wire [2:0] _3620;
    reg _3628;
    wire _3618;
    wire _3617;
    wire _3615;
    wire _3616;
    wire _3614;
    wire _3613;
    wire _3612;
    wire [2:0] _3611;
    reg _3619;
    wire _3609;
    wire _3608;
    wire _3606;
    wire _3607;
    wire _3605;
    wire _3604;
    wire _3603;
    wire [2:0] _3602;
    reg _3610;
    wire _3600;
    wire _3599;
    wire _3597;
    wire _3598;
    wire _3596;
    wire _3595;
    wire _3594;
    wire [2:0] _3593;
    reg _3601;
    wire _3591;
    wire _3590;
    wire _3588;
    wire _3589;
    wire _3587;
    wire _3586;
    wire _3585;
    wire [2:0] _3584;
    reg _3592;
    wire _3582;
    wire _3581;
    wire _3579;
    wire _3580;
    wire _3578;
    wire _3577;
    wire [2:0] _5590;
    wire _5587;
    wire [1:0] _5588;
    wire [3:0] _5589;
    wire [6:0] _5591;
    wire [7:0] _5592;
    wire [7:0] _5593;
    wire _3563;
    wire _3562;
    wire _3561;
    wire _3559;
    wire _3560;
    wire _3557;
    wire _3558;
    wire _3554;
    wire _3555;
    wire _3556;
    wire _3551;
    wire _3552;
    wire _3553;
    wire _3548;
    wire _3547;
    wire _3549;
    wire _3546;
    wire _3550;
    wire [7:0] _3564;
    wire _3533;
    wire _3539;
    wire [7:0] _3565;
    wire [7:0] _5585;
    wire [7:0] _5581;
    wire [7:0] _5579;
    wire [7:0] _5578;
    wire [7:0] _5577;
    wire [7:0] _5576;
    reg [7:0] _5580;
    wire [7:0] _5582;
    wire [7:0] _5583;
    wire [7:0] _3520;
    wire [7:0] _3518;
    wire [7:0] _3517;
    wire [7:0] _3516;
    wire [7:0] _3515;
    reg [7:0] _3519;
    wire [7:0] _3521;
    wire [7:0] _5574;
    wire [7:0] _5575;
    wire [7:0] _5584;
    wire [7:0] _5586;
    wire [7:0] _5594;
    wire _3509;
    wire _3510;
    wire _3511;
    wire [7:0] _5595;
    wire [6:0] _2744;
    wire _2745;
    wire [6:0] _2742;
    wire _2743;
    wire _2746;
    wire [31:0] _130;
    wire [31:0] _5567;
    wire [31:0] _3762;
    wire [30:0] _3760;
    wire [31:0] _3761;
    wire [31:0] _3763;
    wire [30:0] _3757;
    wire [31:0] _3758;
    wire [30:0] _3750;
    wire [31:0] _3751;
    wire [31:0] _3753;
    wire [30:0] _3747;
    wire [31:0] _3748;
    wire [30:0] _3740;
    wire [31:0] _3741;
    wire [31:0] _3743;
    wire [30:0] _3737;
    wire [31:0] _3738;
    wire [30:0] _3730;
    wire [31:0] _3731;
    wire [31:0] _3733;
    wire [30:0] _3727;
    wire [31:0] _3728;
    wire [30:0] _3720;
    wire [31:0] _3721;
    wire [31:0] _3723;
    wire [30:0] _3717;
    wire [31:0] _3718;
    wire [30:0] _3710;
    wire [31:0] _3711;
    wire [31:0] _3713;
    wire [30:0] _3707;
    wire [31:0] _3708;
    wire [30:0] _3700;
    wire [31:0] _3701;
    wire [31:0] _3703;
    wire [30:0] _3697;
    wire [31:0] _3698;
    wire [30:0] _3690;
    wire [31:0] _3691;
    wire [31:0] _3693;
    wire [30:0] _3687;
    wire [31:0] _3688;
    wire [7:0] _3681;
    wire [7:0] _3680;
    wire [7:0] _3679;
    wire [7:0] _3678;
    wire [7:0] _3677;
    wire [7:0] _3676;
    wire [7:0] _3675;
    wire [7:0] _3674;
    wire [7:0] _3673;
    wire [7:0] _3672;
    wire [7:0] _3671;
    wire [7:0] _3670;
    wire [7:0] _3669;
    wire [7:0] _3668;
    wire [7:0] _3667;
    wire [7:0] _3666;
    wire [12:0] _3663;
    wire [12:0] _3664;
    wire [3:0] _3665;
    reg [7:0] _3682;
    wire [23:0] _3662;
    wire [31:0] _3683;
    wire _3660;
    wire _3661;
    wire [31:0] _3765;
    wire [31:0] _3658;
    wire [31:0] _3766;
    wire [31:0] _131;
    reg [31:0] _3656;
    wire [31:0] _3684;
    wire _3685;
    wire [31:0] _3694;
    wire _3695;
    wire [31:0] _3704;
    wire _3705;
    wire [31:0] _3714;
    wire _3715;
    wire [31:0] _3724;
    wire _3725;
    wire [31:0] _3734;
    wire _3735;
    wire [31:0] _3744;
    wire _3745;
    wire [31:0] _3754;
    wire _3755;
    wire [31:0] _3764;
    wire [31:0] _5568;
    wire f_sw_match;
    wire _5570;
    wire _5572;
    wire _5561;
    wire _5562;
    wire _5564;
    wire _5566;
    wire [12:0] _3770;
    wire [12:0] _3768;
    wire [12:0] _3771;
    wire [12:0] _132;
    reg [12:0] f_sw_cnt;
    wire f_sw_last;
    wire _5557;
    wire _134;
    wire _5551;
    wire _5552;
    wire _5553;
    wire _5554;
    wire _5559;
    wire _3652;
    wire [1:0] _5543;
    wire [1:0] _5539;
    wire [1:0] _2870;
    wire _5530;
    wire [1:0] _5532;
    wire _5529;
    wire [1:0] _5534;
    wire _5528;
    wire [1:0] _5536;
    wire [1:0] _5537;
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
    wire [2:0] _5513;
    wire [5:0] _1330;
    wire [5:0] _136;
    wire [5:0] _3788;
    wire [5:0] _138;
    wire [5:0] _3775;
    wire [5:0] _139;
    reg [5:0] _3774;
    wire _3778;
    wire [5:0] _3779;
    wire [5:0] _3780;
    wire [5:0] _3789;
    wire _3776;
    wire [5:0] _3790;
    wire [5:0] _3791;
    wire [5:0] _140;
    reg [5:0] _1331;
    wire [5:0] _3784;
    wire [5:0] _3783;
    wire [5:0] _3782;
    wire [5:0] _3781;
    reg [5:0] _3785;
    wire _3786;
    wire _3787;
    wire [2:0] _5509;
    wire _5504;
    wire [2:0] _5506;
    wire [7:0] _2861;
    wire _2863;
    wire _2864;
    wire _2859;
    wire _2860;
    wire f_unexp_now;
    wire _3795;
    wire _3796;
    wire _3798;
    wire _3799;
    wire _3794;
    wire _3792;
    wire _3800;
    wire _141;
    reg _2856;
    wire _2857;
    wire [15:0] _5495;
    wire [15:0] _5496;
    wire _5492;
    wire _5493;
    wire _5494;
    wire [15:0] _5497;
    wire [2:0] _5437;
    wire [2:0] _5435;
    wire [2:0] _5434;
    wire [2:0] _5433;
    wire [2:0] _5432;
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
    wire [7:0] _3805;
    wire [7:0] _3806;
    wire _3802;
    wire [7:0] _3804;
    wire _3801;
    wire [7:0] _3807;
    wire [7:0] _3809;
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
    wire [1:0] _3810;
    wire [1:0] _145;
    reg [1:0] _775;
    wire _777;
    wire _954;
    wire _991;
    wire _951;
    wire _3814;
    wire _3812;
    wire _3815;
    wire _3817;
    wire _3819;
    wire _146;
    reg _768;
    wire [15:0] _3826;
    wire [15:0] _3827;
    wire _3829;
    wire _3820;
    wire _3830;
    wire _3832;
    wire _3833;
    wire _3834;
    wire _3835;
    wire _3837;
    wire _3839;
    wire _147;
    reg _765;
    wire [15:0] _149;
    wire [15:0] _151;
    wire [15:0] _3877;
    wire [15:0] _3878;
    wire [15:0] _3879;
    wire _3881;
    wire _3852;
    wire _3853;
    wire _3855;
    wire _3856;
    wire _3857;
    wire _3858;
    wire _3860;
    wire _152;
    reg g_crc_bad;
    wire _3854;
    wire _3871;
    wire [5:0] _3869;
    wire _3870;
    wire _3872;
    wire _3873;
    wire _3874;
    wire _3875;
    wire _3876;
    wire _3864;
    wire _3862;
    wire _3861;
    wire _3863;
    wire _3865;
    wire _153;
    reg g_resid_chk;
    wire _3882;
    wire _3884;
    wire _3886;
    wire _154;
    reg _762;
    wire _3890;
    wire _3888;
    wire _3891;
    wire _3893;
    wire _3895;
    wire _155;
    reg _754;
    wire [15:0] _3902;
    wire [15:0] _3903;
    wire _3905;
    wire _3896;
    wire _3906;
    wire _3908;
    wire _3909;
    wire _3910;
    wire _3911;
    wire _3913;
    wire _3915;
    wire _156;
    reg _751;
    wire [15:0] _158;
    wire [15:0] _160;
    wire [15:0] _3953;
    wire [15:0] _3954;
    wire [15:0] _3955;
    wire _3957;
    wire _3928;
    wire _3929;
    wire _3931;
    wire _3932;
    wire _3933;
    wire _3934;
    wire _3936;
    wire _161;
    reg g_crc_bad_0;
    wire _3930;
    wire _3947;
    wire _3946;
    wire _3948;
    wire _3949;
    wire _3950;
    wire _3951;
    wire _3952;
    wire _3940;
    wire _3938;
    wire _3937;
    wire _3939;
    wire _3941;
    wire _162;
    reg g_resid_chk_0;
    wire _3958;
    wire _3960;
    wire _3962;
    wire _163;
    reg _748;
    wire [7:0] _165;
    wire [6:0] _739;
    wire [6:0] _738;
    wire _740;
    wire [15:0] _735;
    wire _3967;
    wire _3966;
    wire _3968;
    wire _3965;
    wire _3969;
    wire _3964;
    wire _3970;
    wire [14:0] _3963;
    wire [15:0] _3971;
    wire [15:0] _166;
    reg [15:0] _736;
    wire _737;
    wire [5:0] _732;
    wire [5:0] _3984;
    wire [5:0] _3982;
    wire [5:0] _3985;
    wire _3281;
    wire _3290;
    wire _168;
    wire _3291;
    wire _3282;
    wire _3978;
    wire _3974;
    wire _3972;
    wire _3973;
    wire _3975;
    wire _3979;
    wire f_rx_push;
    wire _3283;
    wire _3980;
    wire [5:0] _3986;
    reg [5:0] _3989;
    wire [5:0] _170;
    wire _733;
    wire _729;
    wire [6:0] _5248;
    wire [7:0] _5249;
    wire _5246;
    wire _5245;
    wire _5244;
    wire _5243;
    wire _5242;
    wire _5241;
    wire _5240;
    wire _5239;
    wire [7:0] _5247;
    wire [5:0] _5231;
    wire [5:0] _5229;
    wire [5:0] _5232;
    wire _2526;
    wire _4004;
    wire _4001;
    wire _172;
    wire _4002;
    wire _2522;
    wire _2523;
    wire _2166;
    wire [2:0] _2160;
    wire _2155;
    wire g_tx_bit;
    wire _2156;
    wire _2157;
    wire _2158;
    wire [2:0] _2161;
    wire _2163;
    wire _2164;
    wire _2129;
    wire _2165;
    wire _2167;
    reg _2170;
    wire _2125;
    wire [5:0] _2116;
    wire _2117;
    wire _2118;
    wire [9:0] _2112;
    wire _2114;
    wire _2115;
    wire _2119;
    wire _5218;
    wire _5219;
    wire _5220;
    wire [1:0] _5223;
    wire _5211;
    wire _5212;
    wire _5213;
    wire _5214;
    wire [1:0] _5216;
    wire [2:0] _5197;
    wire [2:0] _5194;
    wire _5190;
    wire _5188;
    wire _5189;
    wire _5191;
    wire [2:0] _5195;
    wire _5186;
    wire [2:0] _5198;
    wire _5199;
    wire [2:0] _5180;
    wire _5176;
    wire _5174;
    wire _5175;
    wire _5177;
    wire [2:0] _5181;
    wire _5172;
    wire [2:0] _5183;
    wire _5184;
    wire _5200;
    wire _5201;
    wire _5202;
    wire _5168;
    wire _5166;
    wire _5169;
    wire [15:0] _5161;
    wire _5162;
    wire _5159;
    wire _5163;
    wire _5157;
    wire _5158;
    wire _5164;
    wire _5170;
    wire _5203;
    wire [1:0] _5205;
    wire [1:0] _5207;
    wire [1:0] _5153;
    wire _5147;
    wire [1:0] _5149;
    wire [1:0] _5151;
    wire [1:0] _5154;
    wire _4225;
    wire _4226;
    wire _173;
    reg _3992;
    wire _4238;
    wire _4236;
    wire _4237;
    reg _4239;
    wire _4240;
    wire _4241;
    wire _4233;
    wire _4230;
    wire _4227;
    wire _4228;
    wire _4231;
    wire _4232;
    wire _4234;
    wire _4242;
    wire _4244;
    wire _4246;
    wire _4248;
    wire _4250;
    wire _174;
    reg f_lane0_out;
    wire _2450;
    wire _2451;
    wire _2064;
    wire [13:0] _2052;
    wire [15:0] _2053;
    wire [14:0] _2049;
    wire [15:0] _2050;
    wire [15:0] _2054;
    wire [14:0] _2046;
    wire [15:0] _2047;
    wire _2044;
    wire [15:0] _2055;
    wire [15:0] _2057;
    reg [15:0] _2060;
    wire _2061;
    wire [13:0] _2035;
    wire [15:0] _2036;
    wire [14:0] _2032;
    wire [15:0] _2033;
    wire [15:0] _2037;
    wire [14:0] _2029;
    wire [15:0] _2030;
    wire _2027;
    wire [15:0] _2038;
    reg [15:0] _2041;
    wire _2042;
    wire _2026;
    wire _2043;
    wire _2018;
    wire [19:0] _1986;
    wire [19:0] _1984;
    wire [19:0] _1983;
    wire [19:0] _1985;
    wire [19:0] _1987;
    wire [17:0] _1988;
    wire [19:0] _1989;
    wire [15:0] _1990;
    reg [15:0] _1993;
    wire _1994;
    wire _1995;
    wire [19:0] _1971;
    wire [14:0] _1964;
    wire [15:0] _1965;
    wire [19:0] _1966;
    wire [17:0] _1967;
    wire [19:0] _1969;
    wire [19:0] _1972;
    wire [19:0] _1974;
    wire [17:0] _1975;
    wire [19:0] _1976;
    wire [15:0] _1977;
    reg [15:0] _1980;
    wire _1981;
    wire _1996;
    wire [19:0] _1946;
    wire [19:0] _1948;
    wire [19:0] _1950;
    wire [17:0] _1951;
    wire [19:0] _1952;
    wire [15:0] _1953;
    reg [15:0] _1956;
    wire _1957;
    wire _1958;
    wire [19:0] _1934;
    wire [14:0] _1927;
    wire [15:0] _1928;
    wire [19:0] _1929;
    wire [17:0] _1930;
    wire [19:0] _1932;
    wire [19:0] _1935;
    wire [19:0] _1937;
    wire [17:0] _1938;
    wire [19:0] _1939;
    wire [15:0] _1940;
    reg [15:0] _1943;
    wire _1944;
    wire _1959;
    wire [19:0] _1911;
    wire [19:0] _1910;
    wire [19:0] _1912;
    wire [19:0] _1914;
    wire [17:0] _1915;
    wire [19:0] _1916;
    wire [15:0] _1917;
    reg [15:0] _1920;
    wire _1921;
    wire _1922;
    wire [19:0] _1895;
    wire [14:0] _1888;
    wire [15:0] _1889;
    wire [19:0] _1890;
    wire [17:0] _1891;
    wire [19:0] _1893;
    wire [19:0] _1896;
    wire [19:0] _1898;
    wire [17:0] _1899;
    wire [19:0] _1900;
    wire [15:0] _1901;
    reg [15:0] _1904;
    wire _1908;
    wire _1923;
    wire _1883;
    wire _1884;
    wire _1960;
    wire _5139;
    wire _1876;
    wire _1875;
    wire _1874;
    wire _1873;
    wire _1872;
    wire _1871;
    wire _1870;
    wire _1869;
    reg _1877;
    reg _1880;
    wire _1881;
    wire _5136;
    wire _5137;
    wire _5138;
    wire [15:0] _2009;
    wire [14:0] _2007;
    wire [15:0] _2008;
    wire [15:0] _2010;
    reg [15:0] _2013;
    wire _2014;
    wire _2015;
    wire [15:0] _5123;
    wire [15:0] _5120;
    wire [15:0] _5121;
    wire [15:0] _5124;
    wire [15:0] _5126;
    wire [15:0] _5128;
    wire _4282;
    wire [16:0] _4274;
    reg [16:0] _4277;
    wire [16:0] _4269;
    wire [16:0] _4268;
    wire [16:0] _4270;
    reg [16:0] _4273;
    wire [7:0] _176;
    wire [8:0] _4286;
    wire [7:0] _4288;
    wire [7:0] _4289;
    wire [7:0] _4290;
    wire [7:0] _4292;
    wire [7:0] _177;
    reg [7:0] _4259;
    wire [8:0] _4285;
    wire [8:0] _4287;
    wire _4293;
    wire _4294;
    wire _4295;
    wire _4297;
    wire _178;
    reg g_extra;
    wire [16:0] _4278;
    wire [16:0] _4264;
    wire _4279;
    wire _4262;
    wire _4261;
    wire _4263;
    wire _4280;
    wire _4283;
    wire _4260;
    wire _4284;
    wire [15:0] _5130;
    wire _4255;
    wire _5117;
    wire _5110;
    wire _2691;
    wire _2684;
    wire [2:0] _180;
    wire [2:0] _5099;
    wire [2:0] _5100;
    wire [2:0] _5095;
    wire _5091;
    wire _5089;
    wire _5090;
    wire _5092;
    wire [2:0] _5096;
    wire _5087;
    wire [2:0] _5101;
    wire [2:0] _5102;
    wire [2:0] _5081;
    wire [2:0] _5082;
    wire [2:0] _5077;
    wire _5073;
    wire _5071;
    wire _5072;
    wire _5074;
    wire [2:0] _5078;
    wire _5069;
    wire [2:0] _5083;
    wire [7:0] _4313;
    wire [7:0] _4314;
    wire [7:0] _181;
    reg [7:0] g_lim;
    wire [15:0] _2108;
    wire [15:0] _183;
    wire [14:0] _3900;
    wire [15:0] _3901;
    wire [15:0] _4315;
    wire [15:0] _4316;
    wire [15:0] _4317;
    wire [15:0] _4319;
    wire [15:0] _184;
    reg [15:0] g_sr;
    wire [3:0] _4305;
    wire [3:0] _186;
    wire _4306;
    wire [3:0] _4307;
    wire [7:0] _4309;
    wire [5:0] _188;
    wire [7:0] _4303;
    wire [7:0] _4310;
    wire [15:0] _4311;
    wire _4312;
    wire _4340;
    wire [5:0] _4326;
    wire _4327;
    wire [9:0] _4322;
    wire _4324;
    wire _4320;
    wire _190;
    wire _4321;
    wire _4325;
    wire _4328;
    wire _4330;
    wire _4331;
    wire _4332;
    wire _4333;
    wire _4334;
    wire _4336;
    wire _4338;
    wire _191;
    reg g_len_cap;
    wire _4341;
    wire _4343;
    wire _192;
    reg g_len_known;
    wire [15:0] _2109;
    wire [15:0] _5061;
    wire [15:0] _5062;
    wire [15:0] _5063;
    wire _5036;
    wire _4221;
    wire _4220;
    wire _4219;
    wire _4218;
    wire _4217;
    wire _4216;
    wire _4215;
    wire _4211;
    wire _4210;
    wire _4209;
    wire _4208;
    wire _4207;
    wire _4206;
    wire _4205;
    wire [7:0] _4347;
    wire [7:0] _193;
    reg [7:0] _4346;
    wire [7:0] _194;
    wire _4196;
    wire _4197;
    reg [7:0] _4198;
    wire _4190;
    wire _4191;
    reg [7:0] _4192;
    wire _4184;
    wire _4185;
    reg [7:0] _4186;
    wire _4178;
    wire _4179;
    reg [7:0] _4180;
    wire _4172;
    wire _4173;
    reg [7:0] _4174;
    wire _4166;
    wire _4167;
    reg [7:0] _4168;
    wire _4160;
    wire _4161;
    reg [7:0] _4162;
    wire _4154;
    wire _4155;
    reg [7:0] _4156;
    wire _4148;
    wire _4149;
    reg [7:0] _4150;
    wire _4142;
    wire _4143;
    reg [7:0] _4144;
    wire _4136;
    wire _4137;
    reg [7:0] _4138;
    wire _4130;
    wire _4131;
    reg [7:0] _4132;
    wire _4124;
    wire _4125;
    reg [7:0] _4126;
    wire _4118;
    wire _4119;
    reg [7:0] _4120;
    wire _4112;
    wire _4113;
    reg [7:0] _4114;
    wire _4106;
    wire _4107;
    reg [7:0] _4108;
    wire _4100;
    wire _4101;
    reg [7:0] _4102;
    wire _4094;
    wire _4095;
    reg [7:0] _4096;
    wire _4088;
    wire _4089;
    reg [7:0] _4090;
    wire _4082;
    wire _4083;
    reg [7:0] _4084;
    wire _4076;
    wire _4077;
    reg [7:0] _4078;
    wire _4070;
    wire _4071;
    reg [7:0] _4072;
    wire _4064;
    wire _4065;
    reg [7:0] _4066;
    wire _4058;
    wire _4059;
    reg [7:0] _4060;
    wire _4052;
    wire _4053;
    reg [7:0] _4054;
    wire _4046;
    wire _4047;
    reg [7:0] _4048;
    wire _4040;
    wire _4041;
    reg [7:0] _4042;
    wire _4034;
    wire _4035;
    reg [7:0] _4036;
    wire _4028;
    wire _4029;
    reg [7:0] _4030;
    wire _4022;
    wire _4023;
    reg [7:0] _4024;
    wire _4016;
    wire _4017;
    reg [7:0] _4018;
    wire [4:0] _4349;
    wire [4:0] _4350;
    wire [4:0] _195;
    reg [4:0] _4008;
    wire _4010;
    wire _4011;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _4358;
    wire [7:0] _4356;
    wire [7:0] _4359;
    wire [7:0] _196;
    reg [7:0] _4355;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _4400;
    wire [7:0] _4367;
    wire [7:0] _4365;
    wire [7:0] _4368;
    wire [7:0] _197;
    reg [7:0] _4364;
    wire [6:0] _4385;
    wire [7:0] _4386;
    wire [6:0] _4383;
    wire _4381;
    wire _4380;
    wire _4379;
    wire _4378;
    wire _4377;
    wire _4376;
    wire _4375;
    wire _4374;
    wire [2:0] _4372;
    wire [2:0] _4371;
    wire [2:0] _4370;
    wire [2:0] _4369;
    reg [2:0] _4373;
    reg _4382;
    wire [7:0] _4384;
    reg [7:0] _4387;
    wire [7:0] _4388;
    wire [7:0] _198;
    reg [7:0] _728;
    wire _4366;
    wire _4392;
    wire _4360;
    wire _4361;
    wire _4390;
    wire [1:0] _2603;
    wire [1:0] _2602;
    wire [1:0] _2601;
    wire [1:0] _2600;
    reg [1:0] _2604;
    wire [1:0] _2606;
    wire _2608;
    wire _2609;
    reg f_eng_push;
    wire _2618;
    wire _2615;
    wire _2616;
    wire _2614;
    wire _2617;
    wire _2619;
    wire _4393;
    wire _199;
    reg _2595;
    wire [7:0] _4399;
    wire _4357;
    wire _4397;
    wire _2557;
    wire _2558;
    wire _2559;
    wire _4351;
    wire _4352;
    wire _4395;
    wire _4398;
    wire _200;
    reg _2556;
    wire _2562;
    wire _2561;
    wire _2563;
    wire [7:0] _4401;
    wire [7:0] _4402;
    wire [7:0] _201;
    wire [7:0] _202;
    wire [7:0] _204;
    wire [7:0] _3998;
    reg [7:0] _4012;
    wire [4:0] _4946;
    wire _4943;
    wire _2709;
    wire _2710;
    wire _2711;
    wire _2707;
    wire _1724;
    wire _4932;
    wire _4933;
    wire _4934;
    wire [1:0] _4937;
    wire _4925;
    wire _4926;
    wire _4927;
    wire _4928;
    wire [1:0] _4930;
    wire [2:0] _4911;
    wire [2:0] _4908;
    wire _4904;
    wire _4902;
    wire _4903;
    wire _4905;
    wire [2:0] _4909;
    wire _4900;
    wire [2:0] _4912;
    wire _4913;
    wire [2:0] _4894;
    wire _4890;
    wire _4888;
    wire _4889;
    wire _4891;
    wire [2:0] _4895;
    wire _4886;
    wire [2:0] _4897;
    wire _4898;
    wire _4914;
    wire _4915;
    wire _4916;
    wire _4882;
    wire _4880;
    wire _4883;
    wire [15:0] _4875;
    wire _4876;
    wire _4873;
    wire _4877;
    wire _4871;
    wire _4872;
    wire _4878;
    wire _4884;
    wire _4917;
    wire [1:0] _4919;
    wire [1:0] _4921;
    wire [1:0] _4867;
    wire _4861;
    wire [1:0] _4863;
    wire [1:0] _4865;
    wire [1:0] _4868;
    wire _4433;
    wire _4434;
    wire _205;
    reg _4405;
    wire _4446;
    wire _4444;
    wire _4445;
    reg _4447;
    wire _4448;
    wire _4449;
    wire _1730;
    wire _1727;
    wire _1726;
    wire _1728;
    wire _1731;
    wire _1732;
    wire _1733;
    wire _4441;
    wire _4438;
    wire _4435;
    wire _4436;
    wire _4439;
    wire _4440;
    wire _4442;
    wire _4450;
    wire _4452;
    wire _4454;
    wire _4456;
    wire _4458;
    wire _206;
    reg f_lane1_out;
    wire _2493;
    wire _2494;
    wire _2487;
    wire _2488;
    wire _2484;
    wire _208;
    wire _2481;
    wire _2482;
    wire _2483;
    wire _2485;
    wire _2489;
    wire _2490;
    wire _2495;
    wire [1:0] _4870;
    wire _1672;
    wire _1673;
    reg _1669;
    wire _1670;
    wire _1662;
    wire _1661;
    wire _1660;
    wire _1659;
    wire _1658;
    wire _1657;
    wire _1656;
    wire _1655;
    wire [2:0] _210;
    reg _1663;
    reg _1666;
    wire _1671;
    wire _212;
    wire _1674;
    wire _1653;
    wire [13:0] _1641;
    wire [15:0] _1642;
    wire [14:0] _1638;
    wire [15:0] _1639;
    wire [15:0] _1643;
    wire [14:0] _1635;
    wire [15:0] _1636;
    wire _1633;
    wire [15:0] _1644;
    wire [15:0] _1646;
    reg [15:0] _1649;
    wire _1650;
    wire [13:0] _1624;
    wire [15:0] _1625;
    wire [14:0] _1621;
    wire [15:0] _1622;
    wire [15:0] _1626;
    wire [14:0] _1618;
    wire [15:0] _1619;
    wire _1616;
    wire [15:0] _1627;
    reg [15:0] _1630;
    wire _1631;
    wire _1615;
    wire _1632;
    wire _1607;
    wire [19:0] _1572;
    wire [19:0] _1574;
    wire [19:0] _1576;
    wire [17:0] _1577;
    wire [19:0] _1578;
    wire [15:0] _1579;
    reg [15:0] _1582;
    wire _1583;
    wire _1584;
    wire [19:0] _1560;
    wire [14:0] _1553;
    wire [15:0] _1554;
    wire [19:0] _1555;
    wire [17:0] _1556;
    wire [19:0] _1558;
    wire [19:0] _1561;
    wire [19:0] _1563;
    wire [17:0] _1564;
    wire [19:0] _1565;
    wire [15:0] _1566;
    reg [15:0] _1569;
    wire _1570;
    wire _1585;
    wire [19:0] _1535;
    wire [19:0] _1537;
    wire [19:0] _1539;
    wire [17:0] _1540;
    wire [19:0] _1541;
    wire [15:0] _1542;
    reg [15:0] _1545;
    wire _1546;
    wire _1547;
    wire [19:0] _1523;
    wire [14:0] _1516;
    wire [15:0] _1517;
    wire [19:0] _1518;
    wire [17:0] _1519;
    wire [19:0] _1521;
    wire [19:0] _1524;
    wire [19:0] _1526;
    wire [17:0] _1527;
    wire [19:0] _1528;
    wire [15:0] _1529;
    reg [15:0] _1532;
    wire _1533;
    wire _1548;
    wire [19:0] _1499;
    wire [19:0] _1501;
    wire [19:0] _1503;
    wire [17:0] _1504;
    wire [19:0] _1505;
    wire [15:0] _1506;
    reg [15:0] _1509;
    wire _1510;
    wire _1511;
    wire [19:0] _1484;
    wire [14:0] _1477;
    wire [15:0] _1478;
    wire [19:0] _1479;
    wire [17:0] _1480;
    wire [19:0] _1482;
    wire [19:0] _1485;
    wire [19:0] _1487;
    wire [17:0] _1488;
    wire [19:0] _1489;
    wire [15:0] _1490;
    reg [15:0] _1493;
    wire _1497;
    wire _1512;
    wire _1472;
    wire _1473;
    wire _1549;
    wire _4857;
    wire _1465;
    wire _1464;
    wire _1463;
    wire _1462;
    wire _1461;
    wire _1460;
    wire _1459;
    wire [7:0] _214;
    reg [7:0] _1457;
    wire _1458;
    reg _1466;
    reg _1469;
    wire _1470;
    wire _4854;
    wire _4855;
    wire _4856;
    wire [14:0] _1596;
    wire [15:0] _1597;
    wire [15:0] _1599;
    reg [15:0] _1602;
    wire _1603;
    wire _1604;
    wire [15:0] _4841;
    wire [15:0] _4838;
    wire [15:0] _4839;
    wire [15:0] _4842;
    wire [15:0] _4844;
    wire [15:0] _4846;
    wire _4490;
    wire [16:0] _4482;
    reg [16:0] _4485;
    wire [16:0] _4476;
    wire [16:0] _4478;
    reg [16:0] _4481;
    wire [7:0] _216;
    wire [8:0] _4494;
    wire [7:0] _4496;
    wire [7:0] _4497;
    wire [7:0] _4498;
    wire [7:0] _4500;
    wire [7:0] _217;
    reg [7:0] _4467;
    wire [8:0] _4493;
    wire [8:0] _4495;
    wire _4501;
    wire _4502;
    wire _4503;
    wire _4505;
    wire _218;
    reg g_extra_0;
    wire [16:0] _4486;
    wire [16:0] _4472;
    wire _4487;
    wire _1610;
    wire _1611;
    wire _1609;
    wire _1612;
    wire _1613;
    wire _1614;
    wire _4470;
    wire _4469;
    wire _4471;
    wire _4488;
    wire _4491;
    wire _4468;
    wire _4492;
    wire [15:0] _4848;
    wire _4463;
    wire _4835;
    wire _2373;
    wire _2349;
    wire _2350;
    wire _4815;
    wire _4762;
    wire _1784;
    wire f_pkt_wr1;
    wire _1766;
    wire _1786;
    wire _1761;
    wire _1755;
    wire [2:0] _1749;
    wire _1744;
    wire g_tx_bit_0;
    wire _1745;
    wire _1746;
    wire _1747;
    wire [2:0] _1750;
    wire _1752;
    wire _1753;
    wire _1718;
    wire _1754;
    wire _1756;
    reg _1759;
    wire _1714;
    wire [5:0] _1705;
    wire _1706;
    wire _1707;
    wire [9:0] _1701;
    wire _1703;
    wire _1704;
    wire _1708;
    wire [2:0] _220;
    wire [2:0] _4754;
    wire [2:0] _4755;
    wire [2:0] _4750;
    wire _4746;
    wire _4744;
    wire _4745;
    wire _4747;
    wire [2:0] _4751;
    wire _4742;
    wire [2:0] _4756;
    wire [2:0] _4757;
    wire [2:0] _4736;
    wire [2:0] _4737;
    wire [2:0] _4732;
    wire _4728;
    wire _4726;
    wire _4727;
    wire _4729;
    wire [2:0] _4733;
    wire _4724;
    wire [2:0] _4738;
    wire [7:0] _4521;
    wire [7:0] _4522;
    wire [7:0] _221;
    reg [7:0] g_lim_0;
    wire [15:0] _1697;
    wire [15:0] _223;
    wire [14:0] _3824;
    wire [15:0] _3825;
    wire [15:0] _4523;
    wire [15:0] _4524;
    wire [15:0] _4525;
    wire [15:0] _4527;
    wire [15:0] _224;
    reg [15:0] g_sr_0;
    wire [3:0] _4513;
    wire [3:0] _226;
    wire _4514;
    wire [3:0] _4515;
    wire [7:0] _4517;
    wire [5:0] _228;
    wire [7:0] _4511;
    wire [7:0] _4518;
    wire [15:0] _4519;
    wire _4520;
    wire _4548;
    wire [5:0] _4534;
    wire _4535;
    wire [9:0] _4530;
    wire _4532;
    wire _4528;
    wire _230;
    wire _4529;
    wire _4533;
    wire _4536;
    wire _4538;
    wire _4539;
    wire _4540;
    wire _4541;
    wire _4542;
    wire _4544;
    wire _4546;
    wire _231;
    reg g_len_cap_0;
    wire _4549;
    wire _4551;
    wire _232;
    reg g_len_known_0;
    wire [15:0] _1698;
    wire [15:0] _4716;
    wire [15:0] _4717;
    wire [15:0] _4718;
    wire _4691;
    wire _4429;
    wire _4428;
    wire _4427;
    wire _4426;
    wire _4425;
    wire _4424;
    wire _4423;
    wire _4419;
    wire _4418;
    wire _4417;
    wire _4416;
    wire _4415;
    wire _4414;
    wire _4413;
    wire [7:0] _2430;
    wire [7:0] _2429;
    wire [7:0] _2428;
    wire [7:0] _2427;
    wire [7:0] _2426;
    wire [7:0] _2425;
    wire [7:0] _2424;
    wire [7:0] _2423;
    wire [7:0] _2422;
    wire [7:0] _2421;
    wire [7:0] _2420;
    wire [7:0] _2419;
    wire [7:0] _2418;
    wire [7:0] _2417;
    wire [7:0] _2416;
    wire [7:0] _2415;
    reg [11:0] _2237;
    wire [11:0] _2391;
    wire [11:0] _4552;
    wire [11:0] _4553;
    wire [11:0] _233;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _2392;
    wire [11:0] _2388;
    wire [11:0] _4554;
    wire [11:0] _4555;
    wire [11:0] _234;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _2389;
    wire _1413;
    wire [11:0] _236;
    wire [12:0] _1401;
    wire _1407;
    wire _1408;
    wire _4559;
    wire _4560;
    wire _237;
    reg _2408;
    wire _4587;
    wire _4588;
    wire _239;
    wire _4561;
    wire _240;
    reg _4558;
    wire _4584;
    wire _1798;
    wire _1799;
    wire [12:0] _1793;
    wire [11:0] _242;
    wire [12:0] _1792;
    wire [12:0] f_pkt_addr1;
    wire _1795;
    wire _1796;
    wire [11:0] _244;
    wire [11:0] _4568;
    wire [11:0] _4569;
    wire [11:0] _4566;
    wire _4564;
    wire [11:0] _4567;
    wire [11:0] _4570;
    wire [11:0] _4572;
    wire [11:0] _245;
    reg [11:0] _1790;
    wire _1791;
    wire _1797;
    wire _1800;
    wire _2368;
    wire _2363;
    wire _2358;
    wire _4580;
    wire _4582;
    wire _246;
    reg _2356;
    wire _2352;
    wire _2353;
    wire _2357;
    wire _2359;
    wire _2364;
    wire _2369;
    wire f_pkt_tx_req1;
    wire _2379;
    wire _2380;
    wire _2376;
    wire _2377;
    wire _2378;
    wire _2381;
    wire f_pkt_gh;
    wire _4585;
    wire _4589;
    wire _4591;
    wire _4593;
    wire _4595;
    wire _247;
    reg _2384;
    wire _4596;
    wire _248;
    wire _1409;
    wire _1410;
    wire _1411;
    wire _250;
    wire _1412;
    wire _1414;
    wire [11:0] _4597;
    wire [11:0] _251;
    reg [11:0] _2236;
    wire [11:0] _2390;
    wire [11:0] _2393;
    wire [11:0] _2394;
    wire [3:0] _4598;
    wire [3:0] _252;
    reg [3:0] _2414;
    reg [7:0] _2431;
    wire [7:0] _4602;
    wire [7:0] _253;
    reg [7:0] _4601;
    wire [7:0] _254;
    wire _4406;
    wire _4407;
    wire [7:0] _4408;
    wire _255;
    wire _2705;
    wire _2703;
    wire _2704;
    wire _2706;
    wire [7:0] _4410;
    wire [6:0] _1828;
    wire [7:0] _1829;
    wire [6:0] _1808;
    wire [7:0] _1827;
    wire [7:0] _1830;
    wire [7:0] _4607;
    wire [7:0] _4608;
    wire [7:0] _4609;
    wire [7:0] _4610;
    wire [7:0] _4603;
    wire [7:0] _4604;
    wire [7:0] _4605;
    wire [7:0] _4606;
    wire [7:0] _4611;
    wire [7:0] _256;
    reg [7:0] g_byte;
    wire _2700;
    wire _2697;
    wire _2698;
    wire _2701;
    wire [7:0] _4411;
    wire _4412;
    wire [7:0] _4420;
    wire _258;
    wire [7:0] _4421;
    wire _4422;
    wire [2:0] _4619;
    wire [2:0] _4620;
    wire [2:0] _4621;
    wire [2:0] _4622;
    wire [2:0] _4623;
    wire [2:0] _4613;
    wire [2:0] _4614;
    wire [2:0] _4615;
    wire [2:0] _4616;
    wire [2:0] _4617;
    wire [2:0] _4624;
    wire [2:0] _4626;
    wire [2:0] _259;
    reg [2:0] g_bitpos;
    reg _4430;
    wire _261;
    wire [31:0] _263;
    wire [30:0] _4679;
    wire [31:0] _4681;
    wire _4672;
    wire _4673;
    wire [31:0] _4675;
    wire [30:0] _4669;
    wire [31:0] _4671;
    wire [31:0] _4676;
    wire [5:0] _265;
    wire [5:0] _4665;
    wire _4666;
    wire _4667;
    wire [9:0] _4660;
    wire _4662;
    wire _4663;
    wire _267;
    wire _4659;
    wire _4664;
    wire _4668;
    wire [31:0] _4677;
    wire [31:0] _4678;
    wire [5:0] _269;
    wire [5:0] _4636;
    wire [5:0] _4637;
    wire [5:0] _4638;
    wire [5:0] _4639;
    wire [5:0] _4630;
    wire [5:0] _4631;
    wire [5:0] _4632;
    wire [5:0] _4633;
    wire [5:0] _4634;
    wire [5:0] _4640;
    wire [5:0] _4641;
    wire [5:0] _4643;
    wire [5:0] _270;
    reg [5:0] g_left;
    wire _1740;
    wire _1741;
    wire _3844;
    wire _3843;
    wire _3845;
    wire _3846;
    wire [31:0] _4682;
    wire [31:0] _4683;
    wire [31:0] _4684;
    wire [31:0] _272;
    wire _4650;
    wire _4651;
    wire [31:0] _4653;
    wire [30:0] _4647;
    wire [31:0] _4649;
    wire [31:0] _4654;
    wire [30:0] _4644;
    wire [31:0] _4646;
    wire [31:0] _4655;
    wire [31:0] _4656;
    wire [31:0] _4657;
    wire [31:0] _4658;
    wire [31:0] _4685;
    wire [31:0] _4686;
    wire [31:0] _4688;
    wire [31:0] _273;
    reg [31:0] g_crc;
    wire _3850;
    wire _3851;
    wire _4431;
    wire _4432;
    wire _4689;
    wire _4690;
    wire _4692;
    wire _4694;
    wire _274;
    reg g_last;
    wire _2507;
    wire _2504;
    wire _2508;
    wire _4696;
    wire _4697;
    wire _4698;
    wire _4700;
    wire _275;
    reg g_prev;
    wire _1825;
    wire _4701;
    wire _4702;
    wire _276;
    reg _1821;
    wire _1817;
    wire _4704;
    wire _4706;
    wire _4708;
    wire _277;
    reg _1815;
    wire _1811;
    wire _1812;
    wire _1816;
    wire _1818;
    wire _1822;
    wire _1810;
    wire _1826;
    wire _2509;
    wire _2510;
    wire _2511;
    wire [15:0] _4719;
    wire [15:0] _4710;
    wire [15:0] _4711;
    wire [15:0] _4712;
    wire [15:0] _4713;
    wire [15:0] _4714;
    wire [15:0] _4720;
    wire [15:0] _4722;
    wire [15:0] _278;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _1735;
    wire _1742;
    wire [2:0] _4739;
    wire [2:0] _4740;
    wire [2:0] _4758;
    wire [2:0] _4760;
    wire [2:0] _279;
    reg [2:0] g_run;
    wire _1683;
    wire [1:0] _281;
    wire _1678;
    wire _1679;
    wire _1684;
    wire _1685;
    wire _1686;
    wire _1700;
    wire _1709;
    wire _1715;
    wire _1760;
    wire f_pkt_push1;
    wire _1787;
    wire f_pkt_acc1;
    wire _4764;
    wire _4766;
    wire _282;
    reg f_pkt_wv1;
    wire _2371;
    wire _2372;
    wire _4813;
    wire _2345;
    wire _2346;
    wire [6:0] _1403;
    wire _4770;
    wire [6:0] _284;
    wire _4768;
    wire _4771;
    wire [6:0] _4773;
    wire [6:0] _4774;
    wire [6:0] _285;
    reg [6:0] _1404;
    wire [12:0] _1406;
    wire _2193;
    wire _2194;
    wire [12:0] _2188;
    wire [11:0] _287;
    wire [12:0] _2187;
    wire [12:0] f_pkt_addr0;
    wire _2190;
    wire _2191;
    wire [11:0] _289;
    wire [11:0] _4793;
    wire [11:0] _4790;
    wire _4788;
    wire [11:0] _4791;
    wire [1:0] _4777;
    wire [1:0] _4779;
    wire [1:0] _290;
    reg [1:0] _1782;
    wire _2179;
    wire _1778;
    wire f_rmw_go;
    wire f_pkt_wr0;
    wire _4781;
    wire _4783;
    wire _4785;
    wire _291;
    reg f_pkt_wv0;
    wire _2177;
    wire _2181;
    wire _2172;
    wire f_pkt_push0;
    wire _2182;
    wire f_pkt_acc0;
    wire [11:0] _4794;
    wire [11:0] _4796;
    wire [11:0] _292;
    reg [11:0] _2185;
    wire _2186;
    wire _2192;
    wire _2195;
    wire _4803;
    wire _4805;
    wire _4807;
    wire _293;
    reg _2341;
    wire _2342;
    wire _2337;
    wire _2332;
    wire _4809;
    wire _4811;
    wire _294;
    reg _2330;
    wire _2326;
    wire _2327;
    wire _2331;
    wire _2333;
    wire _2338;
    wire _2343;
    wire f_pkt_tx_req0;
    wire _2347;
    wire f_pkt_g0;
    wire _4812;
    wire _4814;
    wire _4816;
    wire _296;
    wire f_spec_we;
    wire _4818;
    wire _297;
    reg _1769;
    wire _2324;
    wire _1775;
    wire _299;
    wire _1774;
    wire f_store_we;
    wire _1771;
    wire f_fetch_rd;
    wire _1773;
    wire _1777;
    wire _2323;
    wire _2325;
    wire _2351;
    wire f_pkt_g1;
    wire _4819;
    wire _4821;
    wire _4823;
    wire _300;
    reg _2367;
    wire _4828;
    wire _4824;
    wire _4825;
    wire _4826;
    wire _4830;
    wire _4563;
    wire _4832;
    wire _4576;
    wire _4574;
    wire _4577;
    wire _4578;
    wire _4834;
    wire _301;
    reg _2362;
    wire _4836;
    wire _302;
    wire _1719;
    wire _304;
    wire _1720;
    wire _1721;
    wire _1722;
    wire _4460;
    wire _4459;
    wire _4461;
    wire _4462;
    wire _4464;
    wire [15:0] _4849;
    wire [15:0] _4851;
    wire [15:0] _305;
    reg [15:0] g_ph;
    wire [15:0] _307;
    wire [14:0] _1589;
    wire [15:0] _1590;
    reg [15:0] _1593;
    wire _1594;
    wire _1605;
    wire _4852;
    wire _4853;
    wire _4858;
    wire _4860;
    wire _308;
    reg g_hoff;
    wire _1454;
    wire _1471;
    wire _1586;
    wire _759;
    wire _1449;
    wire _1448;
    wire _1450;
    wire _1587;
    wire _1606;
    wire _1608;
    wire _1651;
    wire [1:0] _310;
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
    wire [2:0] _312;
    reg _1430;
    reg _1433;
    wire _1437;
    wire _1438;
    wire _1440;
    wire _1447;
    wire _1654;
    wire _314;
    wire _1675;
    wire _316;
    wire _1421;
    wire _1676;
    wire [1:0] _4922;
    wire _1717;
    wire [1:0] _4924;
    wire _4628;
    wire [1:0] _4931;
    wire _2480;
    wire [1:0] _4938;
    wire _2477;
    wire _2478;
    wire [1:0] _4940;
    wire [1:0] _317;
    reg [1:0] g_mode;
    wire _1420;
    wire _1723;
    wire _1725;
    wire _1734;
    wire _2702;
    wire _2708;
    wire _2712;
    wire _2693;
    wire _2694;
    wire _2695;
    wire _2696;
    wire _2713;
    wire _2678;
    wire _2676;
    wire _2679;
    wire _4941;
    wire _4942;
    wire _318;
    wire _4944;
    wire [4:0] _4947;
    wire [4:0] _319;
    reg [4:0] _3997;
    reg [7:0] _4199;
    wire _3993;
    wire _3994;
    wire [7:0] _4200;
    wire _320;
    wire _2689;
    wire _2687;
    wire _2688;
    wire _2690;
    wire [7:0] _4202;
    wire [6:0] _2223;
    wire [7:0] _2224;
    wire [6:0] _2203;
    wire [7:0] _2222;
    wire [7:0] _2225;
    wire [7:0] _4952;
    wire [7:0] _4953;
    wire [7:0] _4954;
    wire [7:0] _4955;
    wire [7:0] _4948;
    wire [7:0] _4949;
    wire [7:0] _4950;
    wire [7:0] _4951;
    wire [7:0] _4956;
    wire [7:0] _321;
    reg [7:0] g_byte_0;
    wire [7:0] _4203;
    wire _4204;
    wire [7:0] _4212;
    wire _323;
    wire [7:0] _4213;
    wire _4214;
    wire [2:0] _4964;
    wire [2:0] _4965;
    wire [2:0] _4966;
    wire [2:0] _4967;
    wire [2:0] _4968;
    wire [2:0] _4958;
    wire [2:0] _4959;
    wire [2:0] _4960;
    wire [2:0] _4961;
    wire [2:0] _4962;
    wire [2:0] _4969;
    wire [2:0] _4971;
    wire [2:0] _324;
    reg [2:0] g_bitpos_0;
    reg _4222;
    wire _326;
    wire [31:0] _328;
    wire [30:0] _5024;
    wire [31:0] _5026;
    wire _5017;
    wire _5018;
    wire [31:0] _5020;
    wire [30:0] _5014;
    wire [31:0] _5016;
    wire [31:0] _5021;
    wire [5:0] _330;
    wire [5:0] _5010;
    wire _5011;
    wire _5012;
    wire [9:0] _5005;
    wire _5007;
    wire _5008;
    wire _332;
    wire _5004;
    wire _5009;
    wire _5013;
    wire [31:0] _5022;
    wire [31:0] _5023;
    wire [5:0] _334;
    wire [5:0] _4981;
    wire [5:0] _4982;
    wire [5:0] _4983;
    wire [5:0] _4984;
    wire [5:0] _4975;
    wire [5:0] _4976;
    wire [5:0] _4977;
    wire [5:0] _4978;
    wire [5:0] _4979;
    wire [5:0] _4985;
    wire [5:0] _4986;
    wire [5:0] _4988;
    wire [5:0] _335;
    reg [5:0] g_left_0;
    wire _2151;
    wire _2152;
    wire _3920;
    wire _3919;
    wire _3921;
    wire _3922;
    wire [31:0] _5027;
    wire _2096;
    wire [31:0] _5028;
    wire [31:0] _5029;
    wire [31:0] _337;
    wire _4995;
    wire _4996;
    wire [31:0] _4998;
    wire [30:0] _4992;
    wire [31:0] _4994;
    wire [31:0] _4999;
    wire [30:0] _4989;
    wire [31:0] _4991;
    wire [31:0] _5000;
    wire [31:0] _5001;
    wire [31:0] _5002;
    wire [31:0] _5003;
    wire [31:0] _5030;
    wire [31:0] _5031;
    wire [31:0] _5033;
    wire [31:0] _338;
    reg [31:0] g_crc_0;
    wire _3926;
    wire _3927;
    wire _4223;
    wire _4224;
    wire _5034;
    wire _5035;
    wire _5037;
    wire _5039;
    wire _339;
    reg g_last_0;
    wire _2464;
    wire _2461;
    wire _2465;
    wire _5041;
    wire _5042;
    wire _5043;
    wire _5045;
    wire _340;
    reg g_prev_0;
    wire _2220;
    wire _5046;
    wire _5047;
    wire _341;
    reg _2216;
    wire _2212;
    wire _5049;
    wire _5051;
    wire _5053;
    wire _342;
    reg _2210;
    wire _2206;
    wire _2207;
    wire _2211;
    wire _2213;
    wire _2217;
    wire _2205;
    wire _2221;
    wire _2466;
    wire _2467;
    wire _2468;
    wire [15:0] _5064;
    wire [15:0] _5055;
    wire [15:0] _5056;
    wire [15:0] _5057;
    wire [15:0] _5058;
    wire [15:0] _5059;
    wire [15:0] _5065;
    wire [15:0] _5067;
    wire [15:0] _343;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _2146;
    wire _2153;
    wire [2:0] _5084;
    wire [2:0] _5085;
    wire [2:0] _5103;
    wire [2:0] _5105;
    wire [2:0] _344;
    reg [2:0] g_run_0;
    wire _2094;
    wire [1:0] _346;
    wire _2089;
    wire _2090;
    wire _2095;
    wire _2681;
    wire _2682;
    wire _2685;
    wire _2083;
    wire _2084;
    reg _2080;
    wire _2081;
    wire _2073;
    wire _2072;
    wire _2071;
    wire _2070;
    wire _2069;
    wire _2068;
    wire _2067;
    wire _2066;
    wire [2:0] _348;
    reg _2074;
    reg _2077;
    wire _2082;
    wire _350;
    wire _2085;
    wire _2141;
    wire _2021;
    wire _2022;
    wire _2020;
    wire _2023;
    wire _2024;
    wire _2025;
    wire _2138;
    wire _2137;
    wire _2139;
    wire _2142;
    wire _2143;
    wire _2144;
    wire _2135;
    wire _2134;
    wire _2136;
    wire _2145;
    wire _2686;
    wire _2692;
    wire _5106;
    wire _5107;
    wire _5108;
    wire _5112;
    wire _4787;
    wire _5114;
    wire _4800;
    wire _4798;
    wire _4801;
    wire _4802;
    wire _5116;
    wire _351;
    reg _2336;
    wire _5118;
    wire _352;
    wire _2130;
    wire _354;
    wire _2131;
    wire _2132;
    wire _2133;
    wire _4252;
    wire _4251;
    wire _4253;
    wire _4254;
    wire _4256;
    wire [15:0] _5131;
    wire [15:0] _5133;
    wire [15:0] _355;
    reg [15:0] g_ph_0;
    wire [15:0] _357;
    wire [14:0] _2000;
    wire [15:0] _2001;
    reg [15:0] _2004;
    wire _2005;
    wire _2016;
    wire _5134;
    wire _5135;
    wire _5140;
    wire _5142;
    wire _358;
    reg g_hoff_0;
    wire _1868;
    wire _1882;
    wire _1997;
    wire _745;
    wire _1863;
    wire _1862;
    wire _1864;
    wire _1998;
    wire _2017;
    wire _2019;
    wire _2062;
    wire _1858;
    wire _1859;
    wire _1856;
    wire _1860;
    wire _1853;
    reg _1850;
    wire _1843;
    wire _1842;
    wire _1841;
    wire _1840;
    wire _1839;
    wire _1838;
    wire _1837;
    wire _1836;
    wire [2:0] _360;
    reg _1844;
    reg _1847;
    wire _1851;
    wire _1852;
    wire _1854;
    wire _1861;
    wire _2065;
    wire _2086;
    wire [1:0] _362;
    wire _2444;
    wire _2445;
    wire _364;
    wire _2441;
    wire _366;
    wire _368;
    wire _2438;
    wire _2439;
    wire _2440;
    wire _2442;
    wire _2446;
    wire _2447;
    wire _2452;
    wire [1:0] _5156;
    wire [1:0] _5208;
    wire _2128;
    wire [1:0] _5210;
    wire _4973;
    wire [1:0] _5217;
    wire _2437;
    wire [1:0] _5224;
    wire [2:0] _3544;
    wire [2:0] _3543;
    wire [2:0] _3542;
    wire [2:0] _3541;
    reg [2:0] _3545;
    wire _3537;
    wire _3536;
    wire _3535;
    wire _3534;
    reg _3538;
    wire _5143;
    wire _5144;
    wire [2:0] _5146;
    wire [2:0] _369;
    wire _2434;
    wire _2435;
    wire [1:0] _5226;
    wire [1:0] _370;
    reg [1:0] g_mode_0;
    wire _1834;
    wire _1835;
    wire _2087;
    wire _2097;
    wire _2111;
    wire _2120;
    wire _2126;
    wire _2171;
    wire _2524;
    wire _3976;
    wire _372;
    wire _3977;
    wire _373;
    wire _4003;
    wire _4005;
    wire _5227;
    wire [5:0] _5233;
    reg [5:0] _5236;
    wire [5:0] _374;
    wire _731;
    wire [7:0] _5238;
    wire [1:0] _2673;
    wire [1:0] _2671;
    wire [1:0] _2670;
    wire [1:0] _2669;
    wire [1:0] _2668;
    reg [1:0] _2672;
    wire [1:0] _2674;
    reg [7:0] _5250;
    wire [7:0] _5251;
    wire [7:0] _375;
    reg [7:0] _724;
    wire _725;
    wire [7:0] _5262;
    wire [7:0] _5261;
    wire [7:0] _5260;
    wire [1:0] _5257;
    wire [111:0] _844;
    wire [1:0] _5255;
    wire [111:0] _838;
    wire [1:0] _5254;
    wire [1:0] _5253;
    wire [1:0] _5252;
    reg [1:0] _5256;
    wire [1:0] _5258;
    reg [7:0] _5263;
    wire [7:0] _5264;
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
    wire [2:0] _5279;
    wire _5275;
    wire _5276;
    wire _5273;
    wire _5277;
    wire [2:0] _5280;
    wire _5270;
    wire _5271;
    wire _5269;
    wire _5272;
    wire [2:0] _5282;
    wire _5266;
    wire [2:0] _5268;
    wire _5265;
    wire [2:0] _5283;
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
    wire [2:0] _5298;
    wire _5294;
    wire _5295;
    wire _5292;
    wire _5296;
    wire [2:0] _5299;
    wire _5289;
    wire _5290;
    wire _5288;
    wire _5291;
    wire [2:0] _5301;
    wire _5285;
    wire [2:0] _5287;
    wire _5284;
    wire [2:0] _5302;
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
    wire [2:0] _5317;
    wire _5313;
    wire _5314;
    wire _5311;
    wire _5315;
    wire [2:0] _5318;
    wire _5308;
    wire _5309;
    wire _5307;
    wire _5310;
    wire [2:0] _5320;
    wire _5304;
    wire [2:0] _5306;
    wire _5303;
    wire [2:0] _5321;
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
    wire [2:0] _5336;
    wire _5332;
    wire _5333;
    wire _5330;
    wire _5334;
    wire [2:0] _5337;
    wire _5327;
    wire _5328;
    wire _5326;
    wire _5329;
    wire [2:0] _5339;
    wire _5323;
    wire [2:0] _5325;
    wire _5322;
    wire [2:0] _5340;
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
    wire [2:0] _5355;
    wire _5351;
    wire _5352;
    wire _5349;
    wire _5353;
    wire [2:0] _5356;
    wire _5346;
    wire _5347;
    wire _5345;
    wire _5348;
    wire [2:0] _5358;
    wire _5342;
    wire [2:0] _5344;
    wire _5341;
    wire [2:0] _5359;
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
    wire [2:0] _5374;
    wire _5370;
    wire _5371;
    wire _5368;
    wire _5372;
    wire [2:0] _5375;
    wire _5365;
    wire _5366;
    wire _5364;
    wire _5367;
    wire [2:0] _5377;
    wire _5361;
    wire [2:0] _5363;
    wire _5360;
    wire [2:0] _5378;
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
    wire [2:0] _5393;
    wire _5389;
    wire _5390;
    wire _5387;
    wire _5391;
    wire [2:0] _5394;
    wire _5384;
    wire _5385;
    wire _5383;
    wire _5386;
    wire [2:0] _5396;
    wire _5380;
    wire [2:0] _5382;
    wire _5379;
    wire [2:0] _5397;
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
    wire [2:0] _5412;
    wire _5408;
    wire _5409;
    wire _5406;
    wire _5410;
    wire [2:0] _5413;
    wire _5403;
    wire _5404;
    wire _5402;
    wire _5405;
    wire [2:0] _5415;
    wire _5399;
    wire [2:0] _5401;
    wire _5398;
    wire [2:0] _5416;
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
    wire _5419;
    wire [127:0] _5420;
    wire _5417;
    wire [127:0] _5421;
    wire [127:0] _385;
    reg [127:0] _433;
    wire _500;
    wire _501;
    wire [127:0] _502;
    wire _5424;
    wire [127:0] _5425;
    wire _5422;
    wire [127:0] _5426;
    wire [127:0] _386;
    reg [127:0] _430;
    wire _496;
    wire _497;
    wire [127:0] _498;
    wire _5429;
    wire [127:0] _5430;
    wire _5427;
    wire [127:0] _5431;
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
    wire [15:0] _5459;
    wire _5455;
    wire _5456;
    wire _5457;
    wire [15:0] _5460;
    wire _5439;
    wire _5440;
    wire [15:0] _5462;
    wire [15:0] _5464;
    wire [15:0] _390;
    reg [15:0] _476;
    wire [15:0] _5476;
    wire _5472;
    wire _5473;
    wire [8:0] _5451;
    wire _5452;
    wire [5:0] _5449;
    wire [5:0] _5448;
    wire _5450;
    wire [8:0] _5443;
    wire [8:0] _5465;
    wire [8:0] _5466;
    wire [8:0] _5468;
    wire [8:0] _391;
    reg [8:0] _5444;
    wire [2:0] _5445;
    wire _5447;
    wire [1:0] _5441;
    reg _5453;
    wire _5474;
    wire [15:0] _5477;
    wire _5469;
    wire _5470;
    wire [15:0] _5479;
    wire [15:0] _5481;
    wire [15:0] _392;
    reg [15:0] _473;
    wire [1:0] _876;
    reg [15:0] _877;
    wire _879;
    wire _947;
    reg [7:0] _458;
    wire [7:0] f_chg_now;
    wire _5483;
    wire [7:0] _5485;
    wire _5482;
    wire [7:0] _5486;
    wire [7:0] _5488;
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
    reg [2:0] _5436;
    wire [2:0] _5438;
    wire _5489;
    wire _2597;
    wire f_in_fetch;
    wire _2598;
    wire _2599;
    wire _5490;
    wire [15:0] _5499;
    wire [15:0] _5501;
    wire [15:0] _400;
    reg [15:0] _470;
    wire [1:0] _2850;
    reg [15:0] _2851;
    wire [15:0] _2849;
    wire _2852;
    wire [63:0] _827;
    wire _2847;
    wire _2845;
    wire _2846;
    wire _2848;
    wire _2853;
    wire _2858;
    wire _2866;
    wire f_viol_now;
    wire [2:0] _5507;
    wire [2:0] _5510;
    wire _5503;
    wire [2:0] _5511;
    wire _5502;
    wire [2:0] _5514;
    wire [2:0] _5516;
    wire [2:0] _401;
    reg [2:0] f_beat;
    wire _5519;
    wire [127:0] _5520;
    wire _5517;
    wire [127:0] _5521;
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
    wire [1:0] _5540;
    wire _5525;
    wire [1:0] _5527;
    wire _5523;
    wire [1:0] _5541;
    wire _5522;
    wire [1:0] _5544;
    wire _404;
    wire [1:0] _5546;
    wire [1:0] _5548;
    wire [1:0] _405;
    reg [1:0] _419;
    wire _1381;
    wire _407;
    wire _3651;
    wire _3653;
    wire _5550;
    wire _5560;
    wire _408;
    reg f_sweeping;
    wire _5573;
    wire _409;
    reg f_image_valid;
    wire _411;
    wire _2795;
    wire _2796;
    wire [7:0] _5597;
    wire [7:0] _412;
    reg [7:0] f_pout;
    wire _3576;
    wire [23:0] _414;
    wire [2:0] _3572;
    reg _3583;
    wire [7:0] _3647;
    wire [7:0] _5599;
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
    assign _2317 = _389[7:0];
    assign _2315 = 4'b0000;
    assign _2314 = _2237[3:0];
    assign _2316 = _2314 == _2315;
    assign _2318 = _2316 ? _2242 : _2317;
    assign _2312 = _389[15:8];
    assign _2310 = 4'b0001;
    assign _2309 = _2237[3:0];
    assign _2311 = _2309 == _2310;
    assign _2313 = _2311 ? _2242 : _2312;
    assign _2307 = _389[23:16];
    assign _2305 = 4'b0010;
    assign _2304 = _2237[3:0];
    assign _2306 = _2304 == _2305;
    assign _2308 = _2306 ? _2242 : _2307;
    assign _2302 = _389[31:24];
    assign _2300 = 4'b0011;
    assign _2299 = _2237[3:0];
    assign _2301 = _2299 == _2300;
    assign _2303 = _2301 ? _2242 : _2302;
    assign _2297 = _389[39:32];
    assign _2295 = 4'b0100;
    assign _2294 = _2237[3:0];
    assign _2296 = _2294 == _2295;
    assign _2298 = _2296 ? _2242 : _2297;
    assign _2292 = _389[47:40];
    assign _2290 = 4'b0101;
    assign _2289 = _2237[3:0];
    assign _2291 = _2289 == _2290;
    assign _2293 = _2291 ? _2242 : _2292;
    assign _2287 = _389[55:48];
    assign _2285 = 4'b0110;
    assign _2284 = _2237[3:0];
    assign _2286 = _2284 == _2285;
    assign _2288 = _2286 ? _2242 : _2287;
    assign _2282 = _389[63:56];
    assign _2280 = 4'b0111;
    assign _2279 = _2237[3:0];
    assign _2281 = _2279 == _2280;
    assign _2283 = _2281 ? _2242 : _2282;
    assign _2277 = _389[71:64];
    assign _2275 = 4'b1000;
    assign _2274 = _2237[3:0];
    assign _2276 = _2274 == _2275;
    assign _2278 = _2276 ? _2242 : _2277;
    assign _2272 = _389[79:72];
    assign _2270 = 4'b1001;
    assign _2269 = _2237[3:0];
    assign _2271 = _2269 == _2270;
    assign _2273 = _2271 ? _2242 : _2272;
    assign _2267 = _389[87:80];
    assign _2265 = 4'b1010;
    assign _2264 = _2237[3:0];
    assign _2266 = _2264 == _2265;
    assign _2268 = _2266 ? _2242 : _2267;
    assign _2262 = _389[95:88];
    assign _2260 = 4'b1011;
    assign _2259 = _2237[3:0];
    assign _2261 = _2259 == _2260;
    assign _2263 = _2261 ? _2242 : _2262;
    assign _2257 = _389[103:96];
    assign _2255 = 4'b1100;
    assign _2254 = _2237[3:0];
    assign _2256 = _2254 == _2255;
    assign _2258 = _2256 ? _2242 : _2257;
    assign _2252 = _389[111:104];
    assign _2250 = 4'b1101;
    assign _2249 = _2237[3:0];
    assign _2251 = _2249 == _2250;
    assign _2253 = _2251 ? _2242 : _2252;
    assign _2247 = _389[119:112];
    assign _2245 = 4'b1110;
    assign _2244 = _2237[3:0];
    assign _2246 = _2244 == _2245;
    assign _2248 = _2246 ? _2242 : _2247;
    assign _19 = host_pkt_wdata;
    assign _1418 = _1414 ? _19 : _1417;
    assign _20 = _1418;
    always @(posedge _397) begin
        if (_395)
            _1417 <= _1356;
        else
            _1417 <= _20;
    end
    assign _1832 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _21 = _1832;
    always @(posedge _397) begin
        if (_395)
            f_pkt_wd1 <= _1356;
        else
            f_pkt_wd1 <= _21;
    end
    assign _2227 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _22 = _2227;
    always @(posedge _397) begin
        if (_395)
            f_pkt_wd0 <= _1356;
        else
            f_pkt_wd0 <= _22;
    end
    always @* begin
        case (_1782)
        0:
            _2242 <= f_pkt_wd0;
        1:
            _2242 <= f_pkt_wd1;
        2:
            _2242 <= _1417;
        default:
            _2242 <= _1417;
        endcase
    end
    assign _2241 = _389[127:120];
    assign _2239 = 4'b1111;
    assign _2238 = _2237[3:0];
    assign _2240 = _2238 == _2239;
    assign _2243 = _2240 ? _2242 : _2241;
    assign _2319 = { _2243,
                     _2248,
                     _2253,
                     _2258,
                     _2263,
                     _2268,
                     _2273,
                     _2278,
                     _2283,
                     _2288,
                     _2293,
                     _2298,
                     _2303,
                     _2308,
                     _2313,
                     _2318 };
    assign _2320 = f_store_we ? _17 : _2319;
    assign _2321 = f_store_we | f_rmw_go;
    assign _2375 = f_pkt_g0 | f_pkt_g1;
    assign _2386 = _2375 | f_pkt_gh;
    assign _2322 = f_fetch_rd | f_sweeping;
    assign _2387 = _2322 | _2386;
    assign _2402 = f_beat[1:0];
    assign _2403 = { _1331,
                     _2402 };
    assign _2400 = f_sw_cnt[11:4];
    assign _27 = host_rec_waddr;
    assign _2395 = _2394[11:4];
    assign _2396 = f_store_we ? _27 : _2395;
    assign _2401 = f_sweeping ? _2400 : _2396;
    assign _2404 = f_fetch_rd ? _2403 : _2401;
    assign _2405 = { _1790,
                     _2185 };
    assign _2432 = _2408 ? _2431 : _2411;
    assign _31 = _2432;
    always @(posedge _397) begin
        if (_395)
            _2411 <= _1356;
        else
            _2411 <= _31;
    end
    assign _2469 = 3'b001;
    assign _2470 = _2468 ? _2469 : _2459;
    assign _2457 = 3'b100;
    assign _2456 = 3'b010;
    assign _2458 = f_lane0_out ? _2457 : _2456;
    assign _2459 = _2452 ? _2458 : _2455;
    assign _2471 = _2087 ? _2470 : _2459;
    assign _2473 = _2437 ? _1207 : _2471;
    assign _2475 = _2435 ? _1207 : _2473;
    assign _34 = _2475;
    always @(posedge _397) begin
        if (_395)
            _2455 <= _1207;
        else
            _2455 <= _34;
    end
    assign _2520 = { _745,
                     _748,
                     _751,
                     _754,
                     gnd,
                     _2455 };
    assign _2513 = _2511 ? _2469 : _2502;
    assign _2501 = f_lane1_out ? _2457 : _2456;
    assign _2502 = _2495 ? _2501 : _2498;
    assign _2514 = _1676 ? _2513 : _2502;
    assign _2516 = _2480 ? _1207 : _2514;
    assign _2518 = _2478 ? _1207 : _2516;
    assign _35 = _2518;
    always @(posedge _397) begin
        if (_395)
            _2498 <= _1207;
        else
            _2498 <= _35;
    end
    assign _2519 = { _759,
                     _762,
                     _765,
                     _768,
                     gnd,
                     _2498 };
    assign _2521 = { _2519,
                     _2520 };
    assign _2549 = 8'b00000001;
    assign _2550 = _2544 + _2549;
    assign _2546 = _2544 == _1354;
    assign _2547 = ~ _2546;
    assign _2538 = ~ _2126;
    assign _2535 = _2161 == _1207;
    assign _2536 = ~ _2535;
    assign _2532 = _1834 | _745;
    assign _2529 = ~ _2128;
    assign _2530 = _2435 & _2529;
    assign _2531 = _2530 & _368;
    assign _2533 = _2531 & _2532;
    assign _2537 = _2533 & _2536;
    assign _2539 = _2537 & _2538;
    assign _2528 = _2524 & _2527;
    assign _2540 = _2528 | _2539;
    assign _2541 = _2540 | _72;
    assign _2548 = _2541 & _2547;
    assign _2551 = _2548 ? _2550 : _2544;
    assign _2553 = _42 ? _1356 : _2551;
    assign _37 = _2553;
    always @(posedge _397) begin
        if (_395)
            _2544 <= _1356;
        else
            _2544 <= _37;
    end
    assign _2589 = _2583 + _2549;
    assign _2585 = _2583 == _1354;
    assign _2586 = ~ _2585;
    assign _2577 = ~ _1715;
    assign _2574 = _1750 == _1207;
    assign _2575 = ~ _2574;
    assign _2571 = _1420 | _759;
    assign _2568 = ~ _1717;
    assign _2569 = _2478 & _2568;
    assign _2570 = _2569 & _316;
    assign _2572 = _2570 & _2571;
    assign _2576 = _2572 & _2575;
    assign _2578 = _2576 & _2577;
    assign _2527 = _372 ? _2526 : _733;
    assign _2566 = _2563 & _2527;
    assign _2567 = _2565 | _2566;
    assign _2579 = _2567 | _2578;
    assign _2580 = _2579 | _71;
    assign _2587 = _2580 & _2586;
    assign _2590 = _2587 ? _2589 : _2583;
    assign _2592 = _42 ? _1356 : _2590;
    assign _38 = _2592;
    always @(posedge _397) begin
        if (_395)
            _2583 <= _1356;
        else
            _2583 <= _38;
    end
    assign _2632 = _2626 + _2549;
    assign _2628 = _2626 == _1354;
    assign _2629 = ~ _2628;
    assign _2622 = _2619 & _733;
    assign _2623 = _2621 | _2622;
    assign _2630 = _2623 & _2629;
    assign _2633 = _2630 ? _2632 : _2626;
    assign _2635 = _42 ? _1356 : _2633;
    assign _39 = _2635;
    always @(posedge _397) begin
        if (_395)
            _2626 <= _1356;
        else
            _2626 <= _39;
    end
    assign _2647 = _2641 + _2549;
    assign _2643 = _2641 == _1354;
    assign _2644 = ~ _2643;
    assign _2645 = _2638 & _2644;
    assign _2648 = _2645 ? _2647 : _2641;
    assign _2650 = _42 ? _1356 : _2648;
    assign _40 = _2650;
    always @(posedge _397) begin
        if (_395)
            _2641 <= _1356;
        else
            _2641 <= _40;
    end
    assign _2663 = _2657 + _2549;
    assign _2659 = _2657 == _1354;
    assign _2660 = ~ _2659;
    assign _2661 = _2654 & _2660;
    assign _2664 = _2661 ? _2663 : _2657;
    assign _42 = host_drop_clear;
    assign _2666 = _42 ? _1356 : _2664;
    assign _43 = _2666;
    always @(posedge _397) begin
        if (_395)
            _2657 <= _1356;
        else
            _2657 <= _43;
    end
    assign _2667 = { _2657,
                     _2641,
                     _2626,
                     _2583,
                     _2544 };
    assign _2718 = 1'b1;
    assign _2680 = _2599 & _2679;
    assign _2714 = _2680 & _2713;
    assign _2719 = _2714 ? _2718 : _2717;
    assign _2721 = _60 ? _1199 : _2719;
    assign _45 = _2721;
    always @(posedge _397) begin
        if (_395)
            _2717 <= _1199;
        else
            _2717 <= _45;
    end
    assign _2725 = { _2358,
                     _2332 };
    assign _2786 = _2782 ? _2774 : _2785;
    assign _2788 = _60 ? _1207 : _2786;
    assign _50 = _2788;
    always @(posedge _397) begin
        if (_395)
            _2785 <= _1207;
        else
            _2785 <= _50;
    end
    assign _2781 = ~ _2780;
    assign _2771 = _2728 ? _2469 : _2456;
    assign _2767 = 3'b011;
    assign _2768 = _2741 ? _2767 : _2457;
    assign _2772 = _2736 ? _2771 : _2768;
    assign _2763 = 3'b101;
    assign _2762 = 3'b110;
    assign _2764 = _2755 ? _2763 : _2762;
    assign _2761 = 3'b111;
    assign _2765 = _2757 ? _2764 : _2761;
    assign _2773 = _2751 ? _2772 : _2765;
    assign _2756 = _172 & _372;
    assign _2752 = _299 | _58;
    assign _2753 = _2752 | _56;
    assign _2754 = _2753 | _250;
    assign _2755 = f_sweeping & _2754;
    assign _2757 = _2755 | _2756;
    assign _2758 = _2757 | _1410;
    assign _2747 = f_image_valid & _2746;
    assign _2748 = ~ _2747;
    assign _2749 = _411 & _2748;
    assign _2739 = _53[1:1];
    assign _2740 = _2739 & _2358;
    assign _53 = host_lane_we;
    assign _2737 = _53[0:0];
    assign _2738 = _2737 & _2332;
    assign _2741 = _2738 | _2740;
    assign _2750 = _2741 | _2749;
    assign _54 = _1327;
    always @(posedge _397) begin
        if (_395)
            _1340 <= _1199;
        else
            _1340 <= _54;
    end
    assign _2733 = _1327 | _1340;
    assign _2732 = _58 & _1381;
    assign _2734 = _2732 & _2733;
    assign _2730 = ~ _1381;
    assign _56 = host_cov_re;
    assign _58 = host_cov_we;
    assign _2729 = _58 | _56;
    assign _2731 = _2729 & _2730;
    assign _2735 = _2731 | _2734;
    assign _2727 = ~ _1381;
    assign _2726 = _299 | _296;
    assign _2728 = _2726 & _2727;
    assign _2736 = _2728 | _2735;
    assign _2751 = _2736 | _2750;
    assign _2759 = _2751 | _2758;
    assign _2774 = _2759 ? _2773 : _1207;
    assign _2776 = _2774 == _1207;
    assign _2777 = ~ _2776;
    assign _2782 = _2777 & _2781;
    assign _2790 = _2782 ? _2718 : _2780;
    assign _60 = host_err_clear;
    assign _2792 = _60 ? _1199 : _2790;
    assign _61 = _2792;
    always @(posedge _397) begin
        if (_395)
            _2780 <= _1199;
        else
            _2780 <= _61;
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
    assign _2652 = _1332 == _1335;
    assign _2653 = ~ _2652;
    assign _2793 = ~ _1327;
    assign _2794 = _1324 & _2793;
    assign _64 = _2794;
    always @(posedge _397) begin
        if (_395)
            _1327 <= _1199;
        else
            _1327 <= _64;
    end
    assign _66 = host_cover_en;
    assign _1324 = _1323 & _66;
    assign _2651 = _1324 & _1327;
    assign _2654 = _2651 & _2653;
    assign _2801 = _2654 ? _2718 : _2799;
    assign _2803 = _2796 ? _1199 : _2801;
    assign _67 = _2803;
    always @(posedge _397) begin
        if (_395)
            _2799 <= _1199;
        else
            _2799 <= _67;
    end
    assign _2638 = _103 & _2637;
    assign _2808 = _2638 ? _2718 : _2806;
    assign _2810 = _2796 ? _1199 : _2808;
    assign _69 = _2810;
    always @(posedge _397) begin
        if (_395)
            _2806 <= _1199;
        else
            _2806 <= _69;
    end
    assign _2811 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _2811;
    assign _71 = f_pkt_drop1;
    assign _2813 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _2813;
    assign _72 = f_pkt_drop0;
    assign _2820 = _72 | _71;
    assign _2818 = _373 & _2526;
    assign _2620 = ~ _2619;
    assign _2613 = _2595 & f_eng_push;
    assign _2621 = _2613 & _2620;
    assign _2564 = ~ _2563;
    assign _2560 = _2556 & _2559;
    assign _2565 = _2560 & _2564;
    assign _2815 = _2565 | _2621;
    assign _73 = _2815;
    assign _2816 = f_rx_push & _733;
    assign _2817 = _2816 | _73;
    assign _2819 = _2817 | _2818;
    assign _2821 = _2819 | _2820;
    assign _2826 = _2821 ? _2718 : _2824;
    assign _2828 = _2796 ? _1199 : _2826;
    assign _74 = _2828;
    always @(posedge _397) begin
        if (_395)
            _2824 <= _1199;
        else
            _2824 <= _74;
    end
    assign _2832 = _827[61:61];
    assign _2833 = _2598 & _2832;
    assign _2838 = _2833 ? _2718 : _2836;
    assign _78 = host_irq_ack;
    assign _2840 = _78 ? _1199 : _2838;
    assign _2842 = _2796 ? _1199 : _2840;
    assign _79 = _2842;
    always @(posedge _397) begin
        if (_395)
            _2836 <= _1199;
        else
            _2836 <= _79;
    end
    assign _2871 = f_policy == _2870;
    assign _2873 = _2871 ? _2718 : _2831;
    assign _2869 = f_policy == _3494;
    assign _2875 = _2869 ? _2718 : _2873;
    assign _2876 = f_viol_now ? _2875 : _2831;
    assign _2877 = _1323 ? _2831 : _2876;
    assign _2844 = _419 == _1348;
    assign _2878 = _2844 ? _2877 : _2831;
    assign _2880 = _2796 ? _1199 : _2878;
    assign _80 = _2880;
    always @(posedge _397) begin
        if (_395)
            _2831 <= _1199;
        else
            _2831 <= _80;
    end
    assign _2895 = ~ _2894;
    assign _82 = host_tx_wm;
    assign _2888 = { gnd,
                     _82 };
    assign _2889 = _2888 < _374;
    assign _2890 = ~ _2889;
    assign _84 = host_tx_wm_en;
    assign _2891 = _84 & _2890;
    assign _2883 = 5'b00001;
    assign _2881 = 5'b00000;
    assign _86 = host_rx_wm;
    assign _2882 = _86 == _2881;
    assign _2884 = _2882 ? _2883 : _86;
    assign _2885 = { gnd,
                     _2884 };
    assign _2886 = _170 < _2885;
    assign _2887 = ~ _2886;
    assign _2892 = _2887 | _2891;
    assign _2896 = _2892 | _2895;
    assign _2897 = _2896 | _2831;
    assign _2898 = _2897 | _2836;
    assign _89 = ram_cov_rdata;
    assign _2901 = 32'b00000000000000000000000000000000;
    assign _2899 = ~ f_sweeping;
    assign _2900 = _1381 & _2899;
    assign _2902 = _2900 ? _89 : _2901;
    assign _3276 = _2907 == _2761;
    assign _3277 = _2904 & _3276;
    assign _3274 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _397) begin
        if (_395)
            _3278 <= _3274;
        else
            if (_3277)
                _3278 <= _102;
    end
    assign _3270 = _2907 == _2762;
    assign _3271 = _2904 & _3270;
    always @(posedge _397) begin
        if (_395)
            _3272 <= _3274;
        else
            if (_3271)
                _3272 <= _102;
    end
    assign _3264 = _2907 == _2763;
    assign _3265 = _2904 & _3264;
    always @(posedge _397) begin
        if (_395)
            _3266 <= _3274;
        else
            if (_3265)
                _3266 <= _102;
    end
    assign _3258 = _2907 == _2457;
    assign _3259 = _2904 & _3258;
    always @(posedge _397) begin
        if (_395)
            _3260 <= _3274;
        else
            if (_3259)
                _3260 <= _102;
    end
    assign _3252 = _2907 == _2767;
    assign _3253 = _2904 & _3252;
    always @(posedge _397) begin
        if (_395)
            _3254 <= _3274;
        else
            if (_3253)
                _3254 <= _102;
    end
    assign _3246 = _2907 == _2456;
    assign _3247 = _2904 & _3246;
    always @(posedge _397) begin
        if (_395)
            _3248 <= _3274;
        else
            if (_3247)
                _3248 <= _102;
    end
    assign _3240 = _2907 == _2469;
    assign _3241 = _2904 & _3240;
    always @(posedge _397) begin
        if (_395)
            _3242 <= _3274;
        else
            if (_3241)
                _3242 <= _102;
    end
    assign _2909 = _2907 + _2469;
    assign _2910 = _2904 ? _2909 : _2907;
    assign _92 = _2910;
    always @(posedge _397) begin
        if (_395)
            _2907 <= _1207;
        else
            _2907 <= _92;
    end
    assign _3234 = _2907 == _1207;
    assign _3235 = _2904 & _3234;
    assign _3201 = _3092 - _3197;
    assign _2918 = 29'b11111111111111111111111111111;
    assign _2917 = 29'b00000000000000000000000000000;
    assign _2920 = 29'b00000000000000000000000000001;
    assign _2921 = ts_hi_m1 + _2920;
    assign _2914 = ts_reg[2:0];
    assign _2916 = _2914 == _2761;
    assign _2922 = _2916 ? _2921 : ts_hi_m1;
    assign _93 = _2922;
    always @(posedge _397) begin
        if (_395)
            ts_hi_m1 <= _2918;
        else
            ts_hi_m1 <= _93;
    end
    assign _3199 = ts_reg[31:3];
    assign _2940 = _2927 + _2469;
    assign _2936 = _2927 == _2761;
    assign _2937 = ~ _2936;
    assign _2934 = _820[0:0];
    assign _2938 = _2934 & _2937;
    assign _2941 = _2938 ? _2940 : _2927;
    assign _2931 = _820[0:0];
    assign _2932 = ~ _2931;
    assign _2929 = _455[0:0];
    assign _2928 = f_chg_now[0:0];
    assign _2930 = _2928 & _2929;
    assign _2933 = _2930 & _2932;
    assign _2943 = _2933 ? _2469 : _2941;
    assign _2924 = _419 == _1347;
    assign _2944 = _2924 ? _2943 : _2927;
    assign _94 = _2944;
    always @(posedge _397) begin
        if (_395)
            _2927 <= _1207;
        else
            _2927 <= _94;
    end
    assign _3190 = _820[0:0];
    assign _3192 = _3190 ? _2927 : _1207;
    assign _2961 = _2948 + _2469;
    assign _2957 = _2948 == _2761;
    assign _2958 = ~ _2957;
    assign _2955 = _820[1:1];
    assign _2959 = _2955 & _2958;
    assign _2962 = _2959 ? _2961 : _2948;
    assign _2952 = _820[1:1];
    assign _2953 = ~ _2952;
    assign _2950 = _455[1:1];
    assign _2949 = f_chg_now[1:1];
    assign _2951 = _2949 & _2950;
    assign _2954 = _2951 & _2953;
    assign _2964 = _2954 ? _2469 : _2962;
    assign _2945 = _419 == _1347;
    assign _2965 = _2945 ? _2964 : _2948;
    assign _95 = _2965;
    always @(posedge _397) begin
        if (_395)
            _2948 <= _1207;
        else
            _2948 <= _95;
    end
    assign _3187 = _820[1:1];
    assign _3189 = _3187 ? _2948 : _1207;
    assign _3193 = _3149 ? _3192 : _3189;
    assign _2982 = _2969 + _2469;
    assign _2978 = _2969 == _2761;
    assign _2979 = ~ _2978;
    assign _2976 = _820[2:2];
    assign _2980 = _2976 & _2979;
    assign _2983 = _2980 ? _2982 : _2969;
    assign _2973 = _820[2:2];
    assign _2974 = ~ _2973;
    assign _2971 = _455[2:2];
    assign _2970 = f_chg_now[2:2];
    assign _2972 = _2970 & _2971;
    assign _2975 = _2972 & _2974;
    assign _2985 = _2975 ? _2469 : _2983;
    assign _2966 = _419 == _1347;
    assign _2986 = _2966 ? _2985 : _2969;
    assign _96 = _2986;
    always @(posedge _397) begin
        if (_395)
            _2969 <= _1207;
        else
            _2969 <= _96;
    end
    assign _3183 = _820[2:2];
    assign _3185 = _3183 ? _2969 : _1207;
    assign _3003 = _2990 + _2469;
    assign _2999 = _2990 == _2761;
    assign _3000 = ~ _2999;
    assign _2997 = _820[3:3];
    assign _3001 = _2997 & _3000;
    assign _3004 = _3001 ? _3003 : _2990;
    assign _2994 = _820[3:3];
    assign _2995 = ~ _2994;
    assign _2992 = _455[3:3];
    assign _2991 = f_chg_now[3:3];
    assign _2993 = _2991 & _2992;
    assign _2996 = _2993 & _2995;
    assign _3006 = _2996 ? _2469 : _3004;
    assign _2987 = _419 == _1347;
    assign _3007 = _2987 ? _3006 : _2990;
    assign _97 = _3007;
    always @(posedge _397) begin
        if (_395)
            _2990 <= _1207;
        else
            _2990 <= _97;
    end
    assign _3180 = _820[3:3];
    assign _3182 = _3180 ? _2990 : _1207;
    assign _3186 = _3152 ? _3185 : _3182;
    assign _3194 = _3151 ? _3193 : _3186;
    assign _3024 = _3011 + _2469;
    assign _3020 = _3011 == _2761;
    assign _3021 = ~ _3020;
    assign _3018 = _820[4:4];
    assign _3022 = _3018 & _3021;
    assign _3025 = _3022 ? _3024 : _3011;
    assign _3015 = _820[4:4];
    assign _3016 = ~ _3015;
    assign _3013 = _455[4:4];
    assign _3012 = f_chg_now[4:4];
    assign _3014 = _3012 & _3013;
    assign _3017 = _3014 & _3016;
    assign _3027 = _3017 ? _2469 : _3025;
    assign _3008 = _419 == _1347;
    assign _3028 = _3008 ? _3027 : _3011;
    assign _98 = _3028;
    always @(posedge _397) begin
        if (_395)
            _3011 <= _1207;
        else
            _3011 <= _98;
    end
    assign _3175 = _820[4:4];
    assign _3177 = _3175 ? _3011 : _1207;
    assign _3045 = _3032 + _2469;
    assign _3041 = _3032 == _2761;
    assign _3042 = ~ _3041;
    assign _3039 = _820[5:5];
    assign _3043 = _3039 & _3042;
    assign _3046 = _3043 ? _3045 : _3032;
    assign _3036 = _820[5:5];
    assign _3037 = ~ _3036;
    assign _3034 = _455[5:5];
    assign _3033 = f_chg_now[5:5];
    assign _3035 = _3033 & _3034;
    assign _3038 = _3035 & _3037;
    assign _3048 = _3038 ? _2469 : _3046;
    assign _3029 = _419 == _1347;
    assign _3049 = _3029 ? _3048 : _3032;
    assign _99 = _3049;
    always @(posedge _397) begin
        if (_395)
            _3032 <= _1207;
        else
            _3032 <= _99;
    end
    assign _3172 = _820[5:5];
    assign _3174 = _3172 ? _3032 : _1207;
    assign _3178 = _3156 ? _3177 : _3174;
    assign _3066 = _3053 + _2469;
    assign _3062 = _3053 == _2761;
    assign _3063 = ~ _3062;
    assign _3060 = _820[6:6];
    assign _3064 = _3060 & _3063;
    assign _3067 = _3064 ? _3066 : _3053;
    assign _3057 = _820[6:6];
    assign _3058 = ~ _3057;
    assign _3055 = _455[6:6];
    assign _3054 = f_chg_now[6:6];
    assign _3056 = _3054 & _3055;
    assign _3059 = _3056 & _3058;
    assign _3069 = _3059 ? _2469 : _3067;
    assign _3050 = _419 == _1347;
    assign _3070 = _3050 ? _3069 : _3053;
    assign _100 = _3070;
    always @(posedge _397) begin
        if (_395)
            _3053 <= _1207;
        else
            _3053 <= _100;
    end
    assign _3168 = _820[6:6];
    assign _3170 = _3168 ? _3053 : _1207;
    assign _3087 = _3074 + _2469;
    assign _3083 = _3074 == _2761;
    assign _3084 = ~ _3083;
    assign _3081 = _820[7:7];
    assign _3085 = _3081 & _3084;
    assign _3088 = _3085 ? _3087 : _3074;
    assign _3078 = _820[7:7];
    assign _3079 = ~ _3078;
    assign _3076 = _455[7:7];
    assign _3075 = f_chg_now[7:7];
    assign _3077 = _3075 & _3076;
    assign _3080 = _3077 & _3079;
    assign _3090 = _3080 ? _2469 : _3088;
    assign _3071 = _419 == _1347;
    assign _3091 = _3071 ? _3090 : _3074;
    assign _101 = _3091;
    always @(posedge _397) begin
        if (_395)
            _3074 <= _1207;
        else
            _3074 <= _101;
    end
    assign _3165 = _820[7:7];
    assign _3167 = _3165 ? _3074 : _1207;
    assign _3171 = _3159 ? _3170 : _3167;
    assign _3179 = _3158 ? _3178 : _3171;
    assign _3195 = _3155 ? _3194 : _3179;
    assign _3160 = _850[7:7];
    assign _3159 = _850[6:6];
    assign _3161 = _3159 | _3160;
    assign _3157 = _850[5:5];
    assign _3156 = _850[4:4];
    assign _3158 = _3156 | _3157;
    assign _3162 = _3158 | _3161;
    assign _3153 = _850[3:3];
    assign _3152 = _850[2:2];
    assign _3154 = _3152 | _3153;
    assign _3150 = _850[1:1];
    assign _3149 = _850[0:0];
    assign _3151 = _3149 | _3150;
    assign _3155 = _3151 | _3154;
    assign _3163 = _3155 | _3162;
    assign _3196 = _3163 ? _3195 : _1207;
    assign _3138 = f_watch[0:0];
    assign _3137 = _455[0:0];
    assign _3139 = _3137 & _3138;
    assign _3141 = _3139 ? _675 : _1207;
    assign _3133 = f_watch[1:1];
    assign _3132 = _455[1:1];
    assign _3134 = _3132 & _3133;
    assign _3136 = _3134 ? _654 : _1207;
    assign _3142 = _3136 < _3141;
    assign _3143 = _3142 ? _3141 : _3136;
    assign _3126 = f_watch[2:2];
    assign _3125 = _455[2:2];
    assign _3127 = _3125 & _3126;
    assign _3129 = _3127 ? _631 : _1207;
    assign _3121 = f_watch[3:3];
    assign _3120 = _455[3:3];
    assign _3122 = _3120 & _3121;
    assign _3124 = _3122 ? _610 : _1207;
    assign _3130 = _3124 < _3129;
    assign _3131 = _3130 ? _3129 : _3124;
    assign _3144 = _3131 < _3143;
    assign _3145 = _3144 ? _3143 : _3131;
    assign _3112 = f_watch[4:4];
    assign _3111 = _455[4:4];
    assign _3113 = _3111 & _3112;
    assign _3115 = _3113 ? _585 : _1207;
    assign _3107 = f_watch[5:5];
    assign _3106 = _455[5:5];
    assign _3108 = _3106 & _3107;
    assign _3110 = _3108 ? _564 : _1207;
    assign _3116 = _3110 < _3115;
    assign _3117 = _3116 ? _3115 : _3110;
    assign _3100 = f_watch[6:6];
    assign _3099 = _455[6:6];
    assign _3101 = _3099 & _3100;
    assign _3103 = _3101 ? _541 : _1207;
    assign _3095 = f_watch[7:7];
    assign _3094 = _455[7:7];
    assign _3096 = _3094 & _3095;
    assign _3098 = _3096 ? _520 : _1207;
    assign _3104 = _3098 < _3103;
    assign _3105 = _3104 ? _3103 : _3098;
    assign _3118 = _3105 < _3117;
    assign _3119 = _3118 ? _3117 : _3105;
    assign _3146 = _3119 < _3145;
    assign _3147 = _3146 ? _3145 : _3119;
    assign _3148 = f_unexp_now ? _3147 : _1207;
    assign _3197 = f_amb_now ? _3196 : _3148;
    assign _3092 = ts_reg[2:0];
    assign _3198 = _3092 < _3197;
    assign _3200 = _3198 ? ts_hi_m1 : _3199;
    assign _3202 = { _3200,
                     _3201 };
    assign _3206 = { _3202,
                     _1331,
                     _3205,
                     _442 };
    always @(posedge _397) begin
        if (_395)
            _3209 <= _3274;
        else
            _3209 <= _3206;
    end
    assign _102 = _3209;
    always @(posedge _397) begin
        if (_395)
            _3236 <= _3274;
        else
            if (_3235)
                _3236 <= _102;
    end
    assign _3229 = _3227 + _2469;
    assign _3219 = _104 + _2310;
    assign _3217 = _104 - _2310;
    assign _3220 = _2904 ? _3219 : _3217;
    assign _2637 = _104 == _2275;
    assign _2903 = ~ _2637;
    always @(posedge _397) begin
        if (_395)
            _3212 <= _1199;
        else
            _3212 <= f_viol_now;
    end
    assign _103 = _3212;
    assign _2904 = _103 & _2903;
    assign _3215 = _2904 ^ _3214;
    assign _3221 = _3215 ? _3220 : _104;
    always @(posedge _397) begin
        if (_395)
            _3224 <= _2315;
        else
            _3224 <= _3221;
    end
    assign _104 = _3224;
    assign _2894 = _104 == _2315;
    assign _3213 = ~ _2894;
    assign _106 = host_vlog_pop;
    assign _3214 = _106 & _3213;
    assign _3230 = _3214 ? _3229 : _3227;
    assign _107 = _3230;
    always @(posedge _397) begin
        if (_395)
            _3227 <= _1207;
        else
            _3227 <= _107;
    end
    always @* begin
        case (_3227)
        0:
            _3279 <= _3236;
        1:
            _3279 <= _3242;
        2:
            _3279 <= _3248;
        3:
            _3279 <= _3254;
        4:
            _3279 <= _3260;
        5:
            _3279 <= _3266;
        6:
            _3279 <= _3272;
        default:
            _3279 <= _3278;
        endcase
    end
    assign _3486 = 5'b11111;
    assign _3487 = _3286 == _3486;
    assign _3488 = _3283 & _3487;
    always @(posedge _397) begin
        if (_395)
            _3489 <= _1356;
        else
            if (_3488)
                _3489 <= _201;
    end
    assign _3480 = 5'b11110;
    assign _3481 = _3286 == _3480;
    assign _3482 = _3283 & _3481;
    always @(posedge _397) begin
        if (_395)
            _3483 <= _1356;
        else
            if (_3482)
                _3483 <= _201;
    end
    assign _3474 = 5'b11101;
    assign _3475 = _3286 == _3474;
    assign _3476 = _3283 & _3475;
    always @(posedge _397) begin
        if (_395)
            _3477 <= _1356;
        else
            if (_3476)
                _3477 <= _201;
    end
    assign _3468 = 5'b11100;
    assign _3469 = _3286 == _3468;
    assign _3470 = _3283 & _3469;
    always @(posedge _397) begin
        if (_395)
            _3471 <= _1356;
        else
            if (_3470)
                _3471 <= _201;
    end
    assign _3462 = 5'b11011;
    assign _3463 = _3286 == _3462;
    assign _3464 = _3283 & _3463;
    always @(posedge _397) begin
        if (_395)
            _3465 <= _1356;
        else
            if (_3464)
                _3465 <= _201;
    end
    assign _3456 = 5'b11010;
    assign _3457 = _3286 == _3456;
    assign _3458 = _3283 & _3457;
    always @(posedge _397) begin
        if (_395)
            _3459 <= _1356;
        else
            if (_3458)
                _3459 <= _201;
    end
    assign _3450 = 5'b11001;
    assign _3451 = _3286 == _3450;
    assign _3452 = _3283 & _3451;
    always @(posedge _397) begin
        if (_395)
            _3453 <= _1356;
        else
            if (_3452)
                _3453 <= _201;
    end
    assign _3444 = 5'b11000;
    assign _3445 = _3286 == _3444;
    assign _3446 = _3283 & _3445;
    always @(posedge _397) begin
        if (_395)
            _3447 <= _1356;
        else
            if (_3446)
                _3447 <= _201;
    end
    assign _3438 = 5'b10111;
    assign _3439 = _3286 == _3438;
    assign _3440 = _3283 & _3439;
    always @(posedge _397) begin
        if (_395)
            _3441 <= _1356;
        else
            if (_3440)
                _3441 <= _201;
    end
    assign _3432 = 5'b10110;
    assign _3433 = _3286 == _3432;
    assign _3434 = _3283 & _3433;
    always @(posedge _397) begin
        if (_395)
            _3435 <= _1356;
        else
            if (_3434)
                _3435 <= _201;
    end
    assign _3426 = 5'b10101;
    assign _3427 = _3286 == _3426;
    assign _3428 = _3283 & _3427;
    always @(posedge _397) begin
        if (_395)
            _3429 <= _1356;
        else
            if (_3428)
                _3429 <= _201;
    end
    assign _3420 = 5'b10100;
    assign _3421 = _3286 == _3420;
    assign _3422 = _3283 & _3421;
    always @(posedge _397) begin
        if (_395)
            _3423 <= _1356;
        else
            if (_3422)
                _3423 <= _201;
    end
    assign _3414 = 5'b10011;
    assign _3415 = _3286 == _3414;
    assign _3416 = _3283 & _3415;
    always @(posedge _397) begin
        if (_395)
            _3417 <= _1356;
        else
            if (_3416)
                _3417 <= _201;
    end
    assign _3408 = 5'b10010;
    assign _3409 = _3286 == _3408;
    assign _3410 = _3283 & _3409;
    always @(posedge _397) begin
        if (_395)
            _3411 <= _1356;
        else
            if (_3410)
                _3411 <= _201;
    end
    assign _3402 = 5'b10001;
    assign _3403 = _3286 == _3402;
    assign _3404 = _3283 & _3403;
    always @(posedge _397) begin
        if (_395)
            _3405 <= _1356;
        else
            if (_3404)
                _3405 <= _201;
    end
    assign _3396 = 5'b10000;
    assign _3397 = _3286 == _3396;
    assign _3398 = _3283 & _3397;
    always @(posedge _397) begin
        if (_395)
            _3399 <= _1356;
        else
            if (_3398)
                _3399 <= _201;
    end
    assign _3390 = 5'b01111;
    assign _3391 = _3286 == _3390;
    assign _3392 = _3283 & _3391;
    always @(posedge _397) begin
        if (_395)
            _3393 <= _1356;
        else
            if (_3392)
                _3393 <= _201;
    end
    assign _3384 = 5'b01110;
    assign _3385 = _3286 == _3384;
    assign _3386 = _3283 & _3385;
    always @(posedge _397) begin
        if (_395)
            _3387 <= _1356;
        else
            if (_3386)
                _3387 <= _201;
    end
    assign _3378 = 5'b01101;
    assign _3379 = _3286 == _3378;
    assign _3380 = _3283 & _3379;
    always @(posedge _397) begin
        if (_395)
            _3381 <= _1356;
        else
            if (_3380)
                _3381 <= _201;
    end
    assign _3372 = 5'b01100;
    assign _3373 = _3286 == _3372;
    assign _3374 = _3283 & _3373;
    always @(posedge _397) begin
        if (_395)
            _3375 <= _1356;
        else
            if (_3374)
                _3375 <= _201;
    end
    assign _3366 = 5'b01011;
    assign _3367 = _3286 == _3366;
    assign _3368 = _3283 & _3367;
    always @(posedge _397) begin
        if (_395)
            _3369 <= _1356;
        else
            if (_3368)
                _3369 <= _201;
    end
    assign _3360 = 5'b01010;
    assign _3361 = _3286 == _3360;
    assign _3362 = _3283 & _3361;
    always @(posedge _397) begin
        if (_395)
            _3363 <= _1356;
        else
            if (_3362)
                _3363 <= _201;
    end
    assign _3354 = 5'b01001;
    assign _3355 = _3286 == _3354;
    assign _3356 = _3283 & _3355;
    always @(posedge _397) begin
        if (_395)
            _3357 <= _1356;
        else
            if (_3356)
                _3357 <= _201;
    end
    assign _3348 = 5'b01000;
    assign _3349 = _3286 == _3348;
    assign _3350 = _3283 & _3349;
    always @(posedge _397) begin
        if (_395)
            _3351 <= _1356;
        else
            if (_3350)
                _3351 <= _201;
    end
    assign _3342 = 5'b00111;
    assign _3343 = _3286 == _3342;
    assign _3344 = _3283 & _3343;
    always @(posedge _397) begin
        if (_395)
            _3345 <= _1356;
        else
            if (_3344)
                _3345 <= _201;
    end
    assign _3336 = 5'b00110;
    assign _3337 = _3286 == _3336;
    assign _3338 = _3283 & _3337;
    always @(posedge _397) begin
        if (_395)
            _3339 <= _1356;
        else
            if (_3338)
                _3339 <= _201;
    end
    assign _3330 = 5'b00101;
    assign _3331 = _3286 == _3330;
    assign _3332 = _3283 & _3331;
    always @(posedge _397) begin
        if (_395)
            _3333 <= _1356;
        else
            if (_3332)
                _3333 <= _201;
    end
    assign _3324 = 5'b00100;
    assign _3325 = _3286 == _3324;
    assign _3326 = _3283 & _3325;
    always @(posedge _397) begin
        if (_395)
            _3327 <= _1356;
        else
            if (_3326)
                _3327 <= _201;
    end
    assign _3318 = 5'b00011;
    assign _3319 = _3286 == _3318;
    assign _3320 = _3283 & _3319;
    always @(posedge _397) begin
        if (_395)
            _3321 <= _1356;
        else
            if (_3320)
                _3321 <= _201;
    end
    assign _3312 = 5'b00010;
    assign _3313 = _3286 == _3312;
    assign _3314 = _3283 & _3313;
    always @(posedge _397) begin
        if (_395)
            _3315 <= _1356;
        else
            if (_3314)
                _3315 <= _201;
    end
    assign _3307 = _3286 == _2883;
    assign _3308 = _3283 & _3307;
    always @(posedge _397) begin
        if (_395)
            _3309 <= _1356;
        else
            if (_3308)
                _3309 <= _201;
    end
    assign _3288 = _3286 + _2883;
    assign _3289 = _3283 ? _3288 : _3286;
    assign _110 = _3289;
    always @(posedge _397) begin
        if (_395)
            _3286 <= _2881;
        else
            _3286 <= _110;
    end
    assign _3301 = _3286 == _2881;
    assign _3302 = _3283 & _3301;
    always @(posedge _397) begin
        if (_395)
            _3303 <= _1356;
        else
            if (_3302)
                _3303 <= _201;
    end
    assign _3296 = _3294 + _2883;
    assign _3297 = _3291 ? _3296 : _3294;
    assign _111 = _3297;
    always @(posedge _397) begin
        if (_395)
            _3294 <= _2881;
        else
            _3294 <= _111;
    end
    always @* begin
        case (_3294)
        0:
            _3490 <= _3303;
        1:
            _3490 <= _3309;
        2:
            _3490 <= _3315;
        3:
            _3490 <= _3321;
        4:
            _3490 <= _3327;
        5:
            _3490 <= _3333;
        6:
            _3490 <= _3339;
        7:
            _3490 <= _3345;
        8:
            _3490 <= _3351;
        9:
            _3490 <= _3357;
        10:
            _3490 <= _3363;
        11:
            _3490 <= _3369;
        12:
            _3490 <= _3375;
        13:
            _3490 <= _3381;
        14:
            _3490 <= _3387;
        15:
            _3490 <= _3393;
        16:
            _3490 <= _3399;
        17:
            _3490 <= _3405;
        18:
            _3490 <= _3411;
        19:
            _3490 <= _3417;
        20:
            _3490 <= _3423;
        21:
            _3490 <= _3429;
        22:
            _3490 <= _3435;
        23:
            _3490 <= _3441;
        24:
            _3490 <= _3447;
        25:
            _3490 <= _3453;
        26:
            _3490 <= _3459;
        27:
            _3490 <= _3465;
        28:
            _3490 <= _3471;
        29:
            _3490 <= _3477;
        30:
            _3490 <= _3483;
        default:
            _3490 <= _3489;
        endcase
    end
    assign _3491 = 32'b00000000000000000000000000000001;
    assign _3492 = ts_reg + _3491;
    assign _115 = _3492;
    always @(posedge _397) begin
        if (_395)
            ts_reg <= _2901;
        else
            ts_reg <= _115;
    end
    assign _3494 = 2'b00;
    assign _3203 = { _2858,
                     f_unexp_now };
    assign _3205 = f_amb_now ? _3494 : _3203;
    always @(posedge _397) begin
        if (_395)
            _3495 <= _3494;
        else
            _3495 <= _3205;
    end
    always @(posedge _397) begin
        if (_395)
            _3498 <= _1199;
        else
            _3498 <= f_viol_now;
    end
    always @(posedge _397) begin
        if (_395)
            _3501 <= _3494;
        else
            _3501 <= f_winner;
    end
    always @(posedge _397) begin
        if (_395)
            _3504 <= _1199;
        else
            _3504 <= _1323;
    end
    assign _3505 = _827[60:60];
    assign _3506 = f_in_eval & _3505;
    assign _3507 = ~ _1381;
    assign _3648 = _128 & _3647;
    assign _3649 = ~ _3648;
    assign _3529 = _827[23:16];
    assign _3527 = _844[86:79];
    assign _3526 = _838[86:79];
    assign _3525 = _832[86:79];
    assign _3524 = _435[86:79];
    always @* begin
        case (f_winner)
        0:
            _3528 <= _3524;
        1:
            _3528 <= _3525;
        2:
            _3528 <= _3526;
        default:
            _3528 <= _3527;
        endcase
    end
    assign _3530 = _2598 ? _3529 : _3528;
    assign _3531 = _3530 & _3521;
    assign _3522 = ~ _3521;
    assign _3523 = f_poe & _3522;
    assign _3532 = _3523 | _3531;
    assign _3566 = _3532 | _3565;
    assign _3567 = _3511 ? _3566 : f_poe;
    assign _3569 = _404 ? _1356 : _3567;
    assign _3571 = _2796 ? _1356 : _3569;
    assign _125 = _3571;
    always @(posedge _397) begin
        if (_395)
            f_poe <= _1356;
        else
            f_poe <= _125;
    end
    assign _3650 = f_poe & _3649;
    assign _128 = host_open_drain;
    assign _5598 = ~ _128;
    assign _3645 = f_lane1_out & _3639;
    assign _3644 = ~ f_lane1_out;
    assign _3642 = ~ f_lane0_out;
    assign _3643 = _3642 & _3639;
    assign _3641 = f_lane0_out & _3639;
    assign _3640 = ~ f_lane0_out;
    assign _3639 = f_pout[0:0];
    assign _3638 = _414[2:0];
    always @* begin
        case (_3638)
        0:
            _3646 <= _3639;
        1:
            _3646 <= f_lane0_out;
        2:
            _3646 <= _3640;
        3:
            _3646 <= _3641;
        4:
            _3646 <= _3643;
        5:
            _3646 <= f_lane1_out;
        6:
            _3646 <= _3644;
        default:
            _3646 <= _3645;
        endcase
    end
    assign _3636 = f_lane1_out & _3630;
    assign _3635 = ~ f_lane1_out;
    assign _3633 = ~ f_lane0_out;
    assign _3634 = _3633 & _3630;
    assign _3632 = f_lane0_out & _3630;
    assign _3631 = ~ f_lane0_out;
    assign _3630 = f_pout[1:1];
    assign _3629 = _414[5:3];
    always @* begin
        case (_3629)
        0:
            _3637 <= _3630;
        1:
            _3637 <= f_lane0_out;
        2:
            _3637 <= _3631;
        3:
            _3637 <= _3632;
        4:
            _3637 <= _3634;
        5:
            _3637 <= f_lane1_out;
        6:
            _3637 <= _3635;
        default:
            _3637 <= _3636;
        endcase
    end
    assign _3627 = f_lane1_out & _3621;
    assign _3626 = ~ f_lane1_out;
    assign _3624 = ~ f_lane0_out;
    assign _3625 = _3624 & _3621;
    assign _3623 = f_lane0_out & _3621;
    assign _3622 = ~ f_lane0_out;
    assign _3621 = f_pout[2:2];
    assign _3620 = _414[8:6];
    always @* begin
        case (_3620)
        0:
            _3628 <= _3621;
        1:
            _3628 <= f_lane0_out;
        2:
            _3628 <= _3622;
        3:
            _3628 <= _3623;
        4:
            _3628 <= _3625;
        5:
            _3628 <= f_lane1_out;
        6:
            _3628 <= _3626;
        default:
            _3628 <= _3627;
        endcase
    end
    assign _3618 = f_lane1_out & _3612;
    assign _3617 = ~ f_lane1_out;
    assign _3615 = ~ f_lane0_out;
    assign _3616 = _3615 & _3612;
    assign _3614 = f_lane0_out & _3612;
    assign _3613 = ~ f_lane0_out;
    assign _3612 = f_pout[3:3];
    assign _3611 = _414[11:9];
    always @* begin
        case (_3611)
        0:
            _3619 <= _3612;
        1:
            _3619 <= f_lane0_out;
        2:
            _3619 <= _3613;
        3:
            _3619 <= _3614;
        4:
            _3619 <= _3616;
        5:
            _3619 <= f_lane1_out;
        6:
            _3619 <= _3617;
        default:
            _3619 <= _3618;
        endcase
    end
    assign _3609 = f_lane1_out & _3603;
    assign _3608 = ~ f_lane1_out;
    assign _3606 = ~ f_lane0_out;
    assign _3607 = _3606 & _3603;
    assign _3605 = f_lane0_out & _3603;
    assign _3604 = ~ f_lane0_out;
    assign _3603 = f_pout[4:4];
    assign _3602 = _414[14:12];
    always @* begin
        case (_3602)
        0:
            _3610 <= _3603;
        1:
            _3610 <= f_lane0_out;
        2:
            _3610 <= _3604;
        3:
            _3610 <= _3605;
        4:
            _3610 <= _3607;
        5:
            _3610 <= f_lane1_out;
        6:
            _3610 <= _3608;
        default:
            _3610 <= _3609;
        endcase
    end
    assign _3600 = f_lane1_out & _3594;
    assign _3599 = ~ f_lane1_out;
    assign _3597 = ~ f_lane0_out;
    assign _3598 = _3597 & _3594;
    assign _3596 = f_lane0_out & _3594;
    assign _3595 = ~ f_lane0_out;
    assign _3594 = f_pout[5:5];
    assign _3593 = _414[17:15];
    always @* begin
        case (_3593)
        0:
            _3601 <= _3594;
        1:
            _3601 <= f_lane0_out;
        2:
            _3601 <= _3595;
        3:
            _3601 <= _3596;
        4:
            _3601 <= _3598;
        5:
            _3601 <= f_lane1_out;
        6:
            _3601 <= _3599;
        default:
            _3601 <= _3600;
        endcase
    end
    assign _3591 = f_lane1_out & _3585;
    assign _3590 = ~ f_lane1_out;
    assign _3588 = ~ f_lane0_out;
    assign _3589 = _3588 & _3585;
    assign _3587 = f_lane0_out & _3585;
    assign _3586 = ~ f_lane0_out;
    assign _3585 = f_pout[6:6];
    assign _3584 = _414[20:18];
    always @* begin
        case (_3584)
        0:
            _3592 <= _3585;
        1:
            _3592 <= f_lane0_out;
        2:
            _3592 <= _3586;
        3:
            _3592 <= _3587;
        4:
            _3592 <= _3589;
        5:
            _3592 <= f_lane1_out;
        6:
            _3592 <= _3590;
        default:
            _3592 <= _3591;
        endcase
    end
    assign _3582 = f_lane1_out & _3576;
    assign _3581 = ~ f_lane1_out;
    assign _3579 = ~ f_lane0_out;
    assign _3580 = _3579 & _3576;
    assign _3578 = f_lane0_out & _3576;
    assign _3577 = ~ f_lane0_out;
    assign _5590 = { _5588,
                     _5587 };
    assign _5587 = _724[0:0];
    assign _5588 = { _5587,
                     _5587 };
    assign _5589 = { _5588,
                     _5588 };
    assign _5591 = { _5589,
                     _5590 };
    assign _5592 = { _5591,
                     _5587 };
    assign _5593 = _5592 & _3565;
    assign _3563 = _3559 & _3557;
    assign _3562 = _3559 & _3555;
    assign _3561 = _3559 & _3552;
    assign _3559 = ~ _3546;
    assign _3560 = _3559 & _3549;
    assign _3557 = _3554 & _3551;
    assign _3558 = _3546 & _3557;
    assign _3554 = ~ _3547;
    assign _3555 = _3554 & _3548;
    assign _3556 = _3546 & _3555;
    assign _3551 = ~ _3548;
    assign _3552 = _3547 & _3551;
    assign _3553 = _3546 & _3552;
    assign _3548 = _3545[0:0];
    assign _3547 = _3545[1:1];
    assign _3549 = _3547 & _3548;
    assign _3546 = _3545[2:2];
    assign _3550 = _3546 & _3549;
    assign _3564 = { _3550,
                     _3553,
                     _3556,
                     _3558,
                     _3560,
                     _3561,
                     _3562,
                     _3563 };
    assign _3533 = ~ _2598;
    assign _3539 = _3533 & _3538;
    assign _3565 = _3539 ? _3564 : _1356;
    assign _5585 = ~ _3565;
    assign _5581 = _827[15:8];
    assign _5579 = _844[78:71];
    assign _5578 = _838[78:71];
    assign _5577 = _832[78:71];
    assign _5576 = _435[78:71];
    always @* begin
        case (f_winner)
        0:
            _5580 <= _5576;
        1:
            _5580 <= _5577;
        2:
            _5580 <= _5578;
        default:
            _5580 <= _5579;
        endcase
    end
    assign _5582 = _2598 ? _5581 : _5580;
    assign _5583 = _5582 & _3521;
    assign _3520 = _827[7:0];
    assign _3518 = _844[70:63];
    assign _3517 = _838[70:63];
    assign _3516 = _832[70:63];
    assign _3515 = _435[70:63];
    always @* begin
        case (f_winner)
        0:
            _3519 <= _3515;
        1:
            _3519 <= _3516;
        2:
            _3519 <= _3517;
        default:
            _3519 <= _3518;
        endcase
    end
    assign _3521 = _2598 ? _3520 : _3519;
    assign _5574 = ~ _3521;
    assign _5575 = f_pout & _5574;
    assign _5584 = _5575 | _5583;
    assign _5586 = _5584 & _5585;
    assign _5594 = _5586 | _5593;
    assign _3509 = _775 == _3494;
    assign _3510 = _3509 | _777;
    assign _3511 = _2599 & _3510;
    assign _5595 = _3511 ? _5594 : f_pout;
    assign _2744 = { gnd,
                     _138 };
    assign _2745 = _2744 < _1404;
    assign _2742 = { gnd,
                     _136 };
    assign _2743 = _2742 < _1404;
    assign _2746 = _2743 & _2745;
    assign _130 = host_crc_expect;
    assign _5567 = 32'b11111111111111111111111111111111;
    assign _3762 = 32'b11101101101110001000001100100000;
    assign _3760 = _3754[31:1];
    assign _3761 = { _1199,
                     _3760 };
    assign _3763 = _3761 ^ _3762;
    assign _3757 = _3754[31:1];
    assign _3758 = { _1199,
                     _3757 };
    assign _3750 = _3744[31:1];
    assign _3751 = { _1199,
                     _3750 };
    assign _3753 = _3751 ^ _3762;
    assign _3747 = _3744[31:1];
    assign _3748 = { _1199,
                     _3747 };
    assign _3740 = _3734[31:1];
    assign _3741 = { _1199,
                     _3740 };
    assign _3743 = _3741 ^ _3762;
    assign _3737 = _3734[31:1];
    assign _3738 = { _1199,
                     _3737 };
    assign _3730 = _3724[31:1];
    assign _3731 = { _1199,
                     _3730 };
    assign _3733 = _3731 ^ _3762;
    assign _3727 = _3724[31:1];
    assign _3728 = { _1199,
                     _3727 };
    assign _3720 = _3714[31:1];
    assign _3721 = { _1199,
                     _3720 };
    assign _3723 = _3721 ^ _3762;
    assign _3717 = _3714[31:1];
    assign _3718 = { _1199,
                     _3717 };
    assign _3710 = _3704[31:1];
    assign _3711 = { _1199,
                     _3710 };
    assign _3713 = _3711 ^ _3762;
    assign _3707 = _3704[31:1];
    assign _3708 = { _1199,
                     _3707 };
    assign _3700 = _3694[31:1];
    assign _3701 = { _1199,
                     _3700 };
    assign _3703 = _3701 ^ _3762;
    assign _3697 = _3694[31:1];
    assign _3698 = { _1199,
                     _3697 };
    assign _3690 = _3684[31:1];
    assign _3691 = { _1199,
                     _3690 };
    assign _3693 = _3691 ^ _3762;
    assign _3687 = _3684[31:1];
    assign _3688 = { _1199,
                     _3687 };
    assign _3681 = _389[127:120];
    assign _3680 = _389[119:112];
    assign _3679 = _389[111:104];
    assign _3678 = _389[103:96];
    assign _3677 = _389[95:88];
    assign _3676 = _389[87:80];
    assign _3675 = _389[79:72];
    assign _3674 = _389[71:64];
    assign _3673 = _389[63:56];
    assign _3672 = _389[55:48];
    assign _3671 = _389[47:40];
    assign _3670 = _389[39:32];
    assign _3669 = _389[31:24];
    assign _3668 = _389[23:16];
    assign _3667 = _389[15:8];
    assign _3666 = _389[7:0];
    assign _3663 = 13'b0000000000001;
    assign _3664 = f_sw_cnt - _3663;
    assign _3665 = _3664[3:0];
    always @* begin
        case (_3665)
        0:
            _3682 <= _3666;
        1:
            _3682 <= _3667;
        2:
            _3682 <= _3668;
        3:
            _3682 <= _3669;
        4:
            _3682 <= _3670;
        5:
            _3682 <= _3671;
        6:
            _3682 <= _3672;
        7:
            _3682 <= _3673;
        8:
            _3682 <= _3674;
        9:
            _3682 <= _3675;
        10:
            _3682 <= _3676;
        11:
            _3682 <= _3677;
        12:
            _3682 <= _3678;
        13:
            _3682 <= _3679;
        14:
            _3682 <= _3680;
        default:
            _3682 <= _3681;
        endcase
    end
    assign _3662 = 24'b000000000000000000000000;
    assign _3683 = { _3662,
                     _3682 };
    assign _3660 = f_sw_cnt == _1214;
    assign _3661 = ~ _3660;
    assign _3765 = _3661 ? _3764 : _3658;
    assign _3658 = _3653 ? _5567 : _3656;
    assign _3766 = f_sweeping ? _3765 : _3658;
    assign _131 = _3766;
    always @(posedge _397) begin
        if (_395)
            _3656 <= _5567;
        else
            _3656 <= _131;
    end
    assign _3684 = _3656 ^ _3683;
    assign _3685 = _3684[0:0];
    assign _3694 = _3685 ? _3693 : _3688;
    assign _3695 = _3694[0:0];
    assign _3704 = _3695 ? _3703 : _3698;
    assign _3705 = _3704[0:0];
    assign _3714 = _3705 ? _3713 : _3708;
    assign _3715 = _3714[0:0];
    assign _3724 = _3715 ? _3723 : _3718;
    assign _3725 = _3724[0:0];
    assign _3734 = _3725 ? _3733 : _3728;
    assign _3735 = _3734[0:0];
    assign _3744 = _3735 ? _3743 : _3738;
    assign _3745 = _3744[0:0];
    assign _3754 = _3745 ? _3753 : _3748;
    assign _3755 = _3754[0:0];
    assign _3764 = _3755 ? _3763 : _3758;
    assign _5568 = _3764 ^ _5567;
    assign f_sw_match = _5568 == _130;
    assign _5570 = f_sw_last ? f_sw_match : _5566;
    assign _5572 = _5554 ? _1199 : _5570;
    assign _5561 = f_store_we | _134;
    assign _5562 = _5561 | f_spec_we;
    assign _5564 = _5562 ? _1199 : f_image_valid;
    assign _5566 = _3653 ? _1199 : _5564;
    assign _3770 = f_sw_cnt + _3663;
    assign _3768 = _3653 ? _1214 : f_sw_cnt;
    assign _3771 = f_sweeping ? _3770 : _3768;
    assign _132 = _3771;
    always @(posedge _397) begin
        if (_395)
            f_sw_cnt <= _1214;
        else
            f_sw_cnt <= _132;
    end
    assign f_sw_last = f_sw_cnt == _1406;
    assign _5557 = f_sw_last ? _1199 : _5550;
    assign _134 = host_crc_expect_we;
    assign _5551 = _411 | _299;
    assign _5552 = _5551 | _134;
    assign _5553 = _5552 | f_spec_we;
    assign _5554 = f_sweeping & _5553;
    assign _5559 = _5554 ? _1199 : _5557;
    assign _3652 = ~ f_sweeping;
    assign _5543 = _2598 ? _1348 : _419;
    assign _5539 = _3787 ? _1347 : _419;
    assign _2870 = 2'b11;
    assign _5530 = f_policy == _2870;
    assign _5532 = _5530 ? _3494 : _419;
    assign _5529 = f_policy == _1348;
    assign _5534 = _5529 ? _1347 : _5532;
    assign _5528 = f_policy == _3494;
    assign _5536 = _5528 ? _3494 : _5534;
    assign _5537 = f_viol_now ? _5536 : _419;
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
    assign _1304 = _1302 == _2315;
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
    assign _804 = _802 == _2315;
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
    assign _5513 = f_beat + _2469;
    assign _1330 = 6'b000000;
    assign _136 = host_start_loc;
    assign _3788 = _3787 ? _3785 : _1331;
    assign _138 = host_recover_loc;
    assign _3775 = _2796 ? _138 : _3774;
    assign _139 = _3775;
    always @(posedge _397) begin
        if (_395)
            _3774 <= _1330;
        else
            _3774 <= _139;
    end
    assign _3778 = f_policy == _1348;
    assign _3779 = _3778 ? _3774 : _1331;
    assign _3780 = f_viol_now ? _3779 : _1331;
    assign _3789 = _1323 ? _3788 : _3780;
    assign _3776 = _419 == _1348;
    assign _3790 = _3776 ? _3789 : _1331;
    assign _3791 = _2796 ? _136 : _3790;
    assign _140 = _3791;
    always @(posedge _397) begin
        if (_395)
            _1331 <= _1330;
        else
            _1331 <= _140;
    end
    assign _3784 = _844[110:105];
    assign _3783 = _838[110:105];
    assign _3782 = _832[110:105];
    assign _3781 = _435[110:105];
    always @* begin
        case (f_winner)
        0:
            _3785 <= _3781;
        1:
            _3785 <= _3782;
        2:
            _3785 <= _3783;
        default:
            _3785 <= _3784;
        endcase
    end
    assign _3786 = _3785 == _1331;
    assign _3787 = ~ _3786;
    assign _5509 = _3787 ? _1207 : f_beat;
    assign _5504 = f_policy == _1348;
    assign _5506 = _5504 ? _1207 : f_beat;
    assign _2861 = f_changed_all & f_watch;
    assign _2863 = _2861 == _1356;
    assign _2864 = ~ _2863;
    assign _2859 = ~ _1323;
    assign _2860 = f_in_eval & _2859;
    assign f_unexp_now = _2860 & _2864;
    assign _3795 = ~ f_amb_now;
    assign _3796 = _2858 & _3795;
    assign _3798 = _3796 ? _2718 : _3794;
    assign _3799 = _1323 ? _3794 : _3798;
    assign _3794 = _2599 ? _1199 : _2856;
    assign _3792 = _419 == _1348;
    assign _3800 = _3792 ? _3799 : _3794;
    assign _141 = _3800;
    always @(posedge _397) begin
        if (_395)
            _2856 <= _1199;
        else
            _2856 <= _141;
    end
    assign _2857 = ~ _2856;
    assign _5495 = 16'b0000000000000001;
    assign _5496 = _470 + _5495;
    assign _5492 = _470 == _1196;
    assign _5493 = ~ _5492;
    assign _5494 = _5453 & _5493;
    assign _5497 = _5494 ? _5496 : _470;
    assign _5437 = _827[26:24];
    assign _5435 = _844[93:91];
    assign _5434 = _838[93:91];
    assign _5433 = _832[93:91];
    assign _5432 = _435[93:91];
    assign _1132 = f_chgmask2 & f_multi_eff;
    assign _1134 = _1132 == _1356;
    assign _1125 = _1082 == _1196;
    assign _1121 = _1082 == _1306;
    assign _1122 = _1121 & _1102;
    assign _1119 = _1018 == _1078;
    assign _1123 = _1119 | _1122;
    assign _1126 = _1017 ? _1125 : _1123;
    assign _1116 = _736[3:0];
    assign _1118 = _1116 == _2315;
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
    assign _1139 = f_fire2 ? _1348 : _2870;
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
    assign _3805 = _455 & f_chg_now;
    assign _3806 = _820 | _3805;
    assign _3802 = _419 == _1348;
    assign _3804 = _3802 ? _1356 : _820;
    assign _3801 = _419 == _1347;
    assign _3807 = _3801 ? _3806 : _3804;
    assign _3809 = _2796 ? _1356 : _3807;
    assign _142 = _3809;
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
    assign _980 = _978 == _2315;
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
    assign _3810 = _2796 ? _144 : _775;
    assign _145 = _3810;
    always @(posedge _397) begin
        if (_395)
            _775 <= _3494;
        else
            _775 <= _145;
    end
    assign _777 = _775 == _1348;
    assign _954 = ~ _777;
    assign _991 = _954 | _990;
    assign _951 = _832[62:62];
    assign _3814 = _2511 ? _2718 : _3812;
    assign _3812 = _2495 ? _2718 : _768;
    assign _3815 = _1676 ? _3814 : _3812;
    assign _3817 = _2480 ? _1199 : _3815;
    assign _3819 = _2478 ? _1199 : _3817;
    assign _146 = _3819;
    always @(posedge _397) begin
        if (_395)
            _768 <= _1199;
        else
            _768 <= _146;
    end
    assign _3826 = _3825 ^ _151;
    assign _3827 = _3826 & _149;
    assign _3829 = _3827 == _1306;
    assign _3820 = ~ _267;
    assign _3830 = _3820 & _3829;
    assign _3832 = _3830 ? _2718 : _765;
    assign _3833 = _1685 ? _3832 : _765;
    assign _3834 = _2511 ? _765 : _3833;
    assign _3835 = _1676 ? _3834 : _765;
    assign _3837 = _2480 ? _1199 : _3835;
    assign _3839 = _2478 ? _1199 : _3837;
    assign _147 = _3839;
    always @(posedge _397) begin
        if (_395)
            _765 <= _1199;
        else
            _765 <= _147;
    end
    assign _149 = host_lane1_sync_mask;
    assign _151 = host_lane1_sync;
    assign _3877 = g_crc[31:16];
    assign _3878 = _3877 ^ _151;
    assign _3879 = _3878 & _149;
    assign _3881 = _3879 == _1306;
    assign _3852 = _1826 == _3851;
    assign _3853 = ~ _3852;
    assign _3855 = _3846 ? _3854 : g_crc_bad;
    assign _3856 = _1685 ? _3855 : g_crc_bad;
    assign _3857 = _2511 ? g_crc_bad : _3856;
    assign _3858 = _1676 ? _3857 : g_crc_bad;
    assign _3860 = _2480 ? _1199 : _3858;
    assign _152 = _3860;
    always @(posedge _397) begin
        if (_395)
            g_crc_bad <= _1199;
        else
            g_crc_bad <= _152;
    end
    assign _3854 = g_crc_bad | _3853;
    assign _3871 = ~ _3854;
    assign _3869 = 6'b000001;
    assign _3870 = g_left == _3869;
    assign _3872 = _3870 ? _3871 : _762;
    assign _3873 = _3846 ? _3872 : _762;
    assign _3874 = _1685 ? _3873 : _762;
    assign _3875 = _2511 ? _762 : _3874;
    assign _3876 = _1676 ? _3875 : _762;
    assign _3864 = ~ _2478;
    assign _3862 = ~ _2480;
    assign _3861 = _1715 & _267;
    assign _3863 = _3861 & _3862;
    assign _3865 = _3863 & _3864;
    assign _153 = _3865;
    always @(posedge _397) begin
        if (_395)
            g_resid_chk <= _1199;
        else
            g_resid_chk <= _153;
    end
    assign _3882 = g_resid_chk ? _3881 : _3876;
    assign _3884 = _2480 ? _1199 : _3882;
    assign _3886 = _2478 ? _1199 : _3884;
    assign _154 = _3886;
    always @(posedge _397) begin
        if (_395)
            _762 <= _1199;
        else
            _762 <= _154;
    end
    assign _3890 = _2468 ? _2718 : _3888;
    assign _3888 = _2452 ? _2718 : _754;
    assign _3891 = _2087 ? _3890 : _3888;
    assign _3893 = _2437 ? _1199 : _3891;
    assign _3895 = _2435 ? _1199 : _3893;
    assign _155 = _3895;
    always @(posedge _397) begin
        if (_395)
            _754 <= _1199;
        else
            _754 <= _155;
    end
    assign _3902 = _3901 ^ _160;
    assign _3903 = _3902 & _158;
    assign _3905 = _3903 == _1306;
    assign _3896 = ~ _332;
    assign _3906 = _3896 & _3905;
    assign _3908 = _3906 ? _2718 : _751;
    assign _3909 = _2096 ? _3908 : _751;
    assign _3910 = _2468 ? _751 : _3909;
    assign _3911 = _2087 ? _3910 : _751;
    assign _3913 = _2437 ? _1199 : _3911;
    assign _3915 = _2435 ? _1199 : _3913;
    assign _156 = _3915;
    always @(posedge _397) begin
        if (_395)
            _751 <= _1199;
        else
            _751 <= _156;
    end
    assign _158 = host_lane0_sync_mask;
    assign _160 = host_lane0_sync;
    assign _3953 = g_crc_0[31:16];
    assign _3954 = _3953 ^ _160;
    assign _3955 = _3954 & _158;
    assign _3957 = _3955 == _1306;
    assign _3928 = _2221 == _3927;
    assign _3929 = ~ _3928;
    assign _3931 = _3922 ? _3930 : g_crc_bad_0;
    assign _3932 = _2096 ? _3931 : g_crc_bad_0;
    assign _3933 = _2468 ? g_crc_bad_0 : _3932;
    assign _3934 = _2087 ? _3933 : g_crc_bad_0;
    assign _3936 = _2437 ? _1199 : _3934;
    assign _161 = _3936;
    always @(posedge _397) begin
        if (_395)
            g_crc_bad_0 <= _1199;
        else
            g_crc_bad_0 <= _161;
    end
    assign _3930 = g_crc_bad_0 | _3929;
    assign _3947 = ~ _3930;
    assign _3946 = g_left_0 == _3869;
    assign _3948 = _3946 ? _3947 : _748;
    assign _3949 = _3922 ? _3948 : _748;
    assign _3950 = _2096 ? _3949 : _748;
    assign _3951 = _2468 ? _748 : _3950;
    assign _3952 = _2087 ? _3951 : _748;
    assign _3940 = ~ _2435;
    assign _3938 = ~ _2437;
    assign _3937 = _2126 & _332;
    assign _3939 = _3937 & _3938;
    assign _3941 = _3939 & _3940;
    assign _162 = _3941;
    always @(posedge _397) begin
        if (_395)
            g_resid_chk_0 <= _1199;
        else
            g_resid_chk_0 <= _162;
    end
    assign _3958 = g_resid_chk_0 ? _3957 : _3952;
    assign _3960 = _2437 ? _1199 : _3958;
    assign _3962 = _2435 ? _1199 : _3960;
    assign _163 = _3962;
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
    assign _3967 = _736[10:10];
    assign _3966 = _736[12:12];
    assign _3968 = _3966 ^ _3967;
    assign _3965 = _736[13:13];
    assign _3969 = _3965 ^ _3968;
    assign _3964 = _736[15:15];
    assign _3970 = _3964 ^ _3969;
    assign _3963 = _736[14:0];
    assign _3971 = { _3963,
                     _3970 };
    assign _166 = _3971;
    always @(posedge _397) begin
        if (_395)
            _736 <= _735;
        else
            _736 <= _166;
    end
    assign _737 = _736[0:0];
    assign _732 = 6'b100000;
    assign _3984 = _170 + _3869;
    assign _3982 = _170 - _3869;
    assign _3985 = _3283 ? _3984 : _3982;
    assign _3281 = _170 == _1330;
    assign _3290 = ~ _3281;
    assign _168 = host_rx_pop;
    assign _3291 = _168 & _3290;
    assign _3282 = ~ _733;
    assign _3978 = ~ _3977;
    assign _3974 = _2595 | f_eng_push;
    assign _3972 = _2556 | _2559;
    assign _3973 = _2524 | _3972;
    assign _3975 = _3973 | _3974;
    assign _3979 = _3975 & _3978;
    assign f_rx_push = _3979;
    assign _3283 = f_rx_push & _3282;
    assign _3980 = _3283 ^ _3291;
    assign _3986 = _3980 ? _3985 : _170;
    always @(posedge _397) begin
        if (_395)
            _3989 <= _1330;
        else
            _3989 <= _3986;
    end
    assign _170 = _3989;
    assign _733 = _170 == _732;
    assign _729 = _728[0:0];
    assign _5248 = _724[7:1];
    assign _5249 = { vdd,
                     _5248 };
    assign _5246 = _5238[7:7];
    assign _5245 = _5238[6:6];
    assign _5244 = _5238[5:5];
    assign _5243 = _5238[4:4];
    assign _5242 = _5238[3:3];
    assign _5241 = _5238[2:2];
    assign _5240 = _5238[1:1];
    assign _5239 = _5238[0:0];
    assign _5247 = { _5239,
                     _5240,
                     _5241,
                     _5242,
                     _5243,
                     _5244,
                     _5245,
                     _5246 };
    assign _5231 = _374 + _3869;
    assign _5229 = _374 - _3869;
    assign _5232 = _4005 ? _5231 : _5229;
    assign _2526 = _374 == _732;
    assign _4004 = ~ _2526;
    assign _4001 = ~ _372;
    assign _172 = host_tx_push;
    assign _4002 = _172 & _4001;
    assign _2522 = _354 & _368;
    assign _2523 = ~ _2522;
    assign _2166 = ~ _2126;
    assign _2160 = g_bitpos_0 + _2469;
    assign _2155 = ~ _2095;
    assign g_tx_bit = _2145 & _2153;
    assign _2156 = g_tx_bit & _2155;
    assign _2157 = _2156 & g_data_left_0;
    assign _2158 = _2120 | _2157;
    assign _2161 = _2158 ? _2160 : g_bitpos_0;
    assign _2163 = _2161 == _1207;
    assign _2164 = ~ _2163;
    assign _2129 = _2128 & _368;
    assign _2165 = _2129 & _2164;
    assign _2167 = _2165 & _2166;
    always @(posedge _397) begin
        if (_395)
            _2170 <= _1199;
        else
            _2170 <= _2167;
    end
    assign _2125 = g_bitpos_0 == _2761;
    assign _2116 = g_cnt_0[5:0];
    assign _2117 = _2116 < _188;
    assign _2118 = ~ _2117;
    assign _2112 = g_cnt_0[15:6];
    assign _2114 = _2112 == _1211;
    assign _2115 = ~ _2114;
    assign _2119 = _2115 | _2118;
    assign _5218 = ~ _364;
    assign _5219 = _368 & _5218;
    assign _5220 = _5219 | _2131;
    assign _5223 = _5220 ? _1347 : _1348;
    assign _5211 = ~ _2153;
    assign _5212 = _2145 & _5211;
    assign _5213 = _745 | _5212;
    assign _5214 = _5213 | _5203;
    assign _5216 = _5214 ? _1348 : _5210;
    assign _5197 = g_run_0 + _2469;
    assign _5194 = g_run_0 + _2469;
    assign _5190 = vdd == g_last_0;
    assign _5188 = g_run_0 == _1207;
    assign _5189 = ~ _5188;
    assign _5191 = _5189 & _5190;
    assign _5195 = _5191 ? _5194 : _2469;
    assign _5186 = _346 == _1348;
    assign _5198 = _5186 ? _5197 : _5195;
    assign _5199 = _5198 == _180;
    assign _5180 = g_run_0 + _2469;
    assign _5176 = gnd == g_last_0;
    assign _5174 = g_run_0 == _1207;
    assign _5175 = ~ _5174;
    assign _5177 = _5175 & _5176;
    assign _5181 = _5177 ? _5180 : _2469;
    assign _5172 = _346 == _1348;
    assign _5183 = _5172 ? _1207 : _5181;
    assign _5184 = _5183 == _180;
    assign _5200 = _2221 ? _5199 : _5184;
    assign _5201 = _2090 & _5200;
    assign _5202 = ~ _5201;
    assign _5168 = g_left_0 == _3869;
    assign _5166 = g_left_0 == _1330;
    assign _5169 = _3922 ? _5168 : _5166;
    assign _5161 = g_cnt_0 + _5495;
    assign _5162 = _5161 == _2109;
    assign _5159 = g_cnt_0 == _2109;
    assign _5163 = _2111 ? _5162 : _5159;
    assign _5157 = ~ _2468;
    assign _5158 = _2087 & _5157;
    assign _5164 = _5158 & _5163;
    assign _5170 = _5164 & _5169;
    assign _5203 = _5170 & _5202;
    assign _5205 = _5203 ? _2870 : _5156;
    assign _5207 = _2468 ? _3494 : _5205;
    assign _5153 = _2153 ? _5151 : _2870;
    assign _5147 = _1856 & _1854;
    assign _5149 = _5147 ? _1348 : g_mode_0;
    assign _5151 = _2133 ? _1348 : _5149;
    assign _5154 = _2145 ? _5153 : _5151;
    assign _4225 = _2153 ? _4224 : _3992;
    assign _4226 = _2145 ? _4225 : _3992;
    assign _173 = _4226;
    always @(posedge _397) begin
        if (_395)
            _3992 <= _1199;
        else
            _3992 <= _173;
    end
    assign _4238 = ~ _4224;
    assign _4236 = ~ f_lane0_out;
    assign _4237 = _4224 ? f_lane0_out : _4236;
    always @* begin
        case (_362)
        0:
            _4239 <= _4224;
        1:
            _4239 <= _4237;
        2:
            _4239 <= _4238;
        default:
            _4239 <= _4224;
        endcase
    end
    assign _4240 = _2153 ? _4239 : _2718;
    assign _4241 = _2145 ? _4240 : f_lane0_out;
    assign _4233 = ~ _2144;
    assign _4230 = _362 == _1348;
    assign _4227 = ~ _368;
    assign _4228 = _1834 & _4227;
    assign _4231 = _4228 & _4230;
    assign _4232 = _4231 & _2086;
    assign _4234 = _4232 & _4233;
    assign _4242 = _4234 ? _3992 : _4241;
    assign _4244 = _2452 ? _2718 : _4242;
    assign _4246 = _2128 ? _2718 : _4244;
    assign _4248 = _2437 ? _2718 : _4246;
    assign _4250 = _2435 ? _2718 : _4248;
    assign _174 = _4250;
    always @(posedge _397) begin
        if (_395)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _174;
    end
    assign _2450 = _1847 == f_lane0_out;
    assign _2451 = ~ _2450;
    assign _2064 = _2041 == _1306;
    assign _2052 = _357[15:2];
    assign _2053 = { _3494,
                     _2052 };
    assign _2049 = _357[15:1];
    assign _2050 = { _1199,
                     _2049 };
    assign _2054 = _2050 + _2053;
    assign _2046 = _357[15:1];
    assign _2047 = { _1199,
                     _2046 };
    assign _2044 = _368 & _1858;
    assign _2055 = _2044 ? _2054 : _2047;
    assign _2057 = _2055 + _5495;
    always @(posedge _397) begin
        if (_395)
            _2060 <= _1306;
        else
            _2060 <= _2057;
    end
    assign _2061 = g_ph_0 == _2060;
    assign _2035 = _357[15:2];
    assign _2036 = { _3494,
                     _2035 };
    assign _2032 = _357[15:1];
    assign _2033 = { _1199,
                     _2032 };
    assign _2037 = _2033 + _2036;
    assign _2029 = _357[15:1];
    assign _2030 = { _1199,
                     _2029 };
    assign _2027 = _368 & _1858;
    assign _2038 = _2027 ? _2037 : _2030;
    always @(posedge _397) begin
        if (_395)
            _2041 <= _1306;
        else
            _2041 <= _2038;
    end
    assign _2042 = g_ph_0 == _2041;
    assign _2026 = ~ _2025;
    assign _2043 = _2026 & _2042;
    assign _2018 = ~ g_hoff_0;
    assign _1986 = 20'b00000000000000000001;
    assign _1984 = 20'b11111111111111111101;
    assign _1983 = _1969 + _1971;
    assign _1985 = _1983 - _1984;
    assign _1987 = _1985 - _1986;
    assign _1988 = _1987[19:2];
    assign _1989 = { _3494,
                     _1988 };
    assign _1990 = _1989[15:0];
    always @(posedge _397) begin
        if (_395)
            _1993 <= _1306;
        else
            _1993 <= _1990;
    end
    assign _1994 = _1993 < g_ph_0;
    assign _1995 = ~ _1994;
    assign _1971 = { _2315,
                     _357 };
    assign _1964 = _357[15:1];
    assign _1965 = { _1199,
                     _1964 };
    assign _1966 = { _2315,
                     _1965 };
    assign _1967 = _1966[17:0];
    assign _1969 = { _1967,
                     _3494 };
    assign _1972 = _1969 - _1971;
    assign _1974 = _1972 - _1984;
    assign _1975 = _1974[19:2];
    assign _1976 = { _3494,
                     _1975 };
    assign _1977 = _1976[15:0];
    always @(posedge _397) begin
        if (_395)
            _1980 <= _1306;
        else
            _1980 <= _1977;
    end
    assign _1981 = _1980 < g_ph_0;
    assign _1996 = _1981 & _1995;
    assign _1946 = _1932 + _1934;
    assign _1948 = _1946 - _1986;
    assign _1950 = _1948 - _1986;
    assign _1951 = _1950[19:2];
    assign _1952 = { _3494,
                     _1951 };
    assign _1953 = _1952[15:0];
    always @(posedge _397) begin
        if (_395)
            _1956 <= _1306;
        else
            _1956 <= _1953;
    end
    assign _1957 = _1956 < g_ph_0;
    assign _1958 = ~ _1957;
    assign _1934 = { _2315,
                     _357 };
    assign _1927 = _357[15:1];
    assign _1928 = { _1199,
                     _1927 };
    assign _1929 = { _2315,
                     _1928 };
    assign _1930 = _1929[17:0];
    assign _1932 = { _1930,
                     _3494 };
    assign _1935 = _1932 - _1934;
    assign _1937 = _1935 - _1986;
    assign _1938 = _1937[19:2];
    assign _1939 = { _3494,
                     _1938 };
    assign _1940 = _1939[15:0];
    always @(posedge _397) begin
        if (_395)
            _1943 <= _1306;
        else
            _1943 <= _1940;
    end
    assign _1944 = _1943 < g_ph_0;
    assign _1959 = _1944 & _1958;
    assign _1911 = 20'b11111111111111111111;
    assign _1910 = _1893 + _1895;
    assign _1912 = _1910 - _1911;
    assign _1914 = _1912 - _1986;
    assign _1915 = _1914[19:2];
    assign _1916 = { _3494,
                     _1915 };
    assign _1917 = _1916[15:0];
    always @(posedge _397) begin
        if (_395)
            _1920 <= _1306;
        else
            _1920 <= _1917;
    end
    assign _1921 = _1920 < g_ph_0;
    assign _1922 = ~ _1921;
    assign _1895 = { _2315,
                     _357 };
    assign _1888 = _357[15:1];
    assign _1889 = { _1199,
                     _1888 };
    assign _1890 = { _2315,
                     _1889 };
    assign _1891 = _1890[17:0];
    assign _1893 = { _1891,
                     _3494 };
    assign _1896 = _1893 - _1895;
    assign _1898 = _1896 - _1911;
    assign _1899 = _1898[19:2];
    assign _1900 = { _3494,
                     _1899 };
    assign _1901 = _1900[15:0];
    always @(posedge _397) begin
        if (_395)
            _1904 <= _1306;
        else
            _1904 <= _1901;
    end
    assign _1908 = _1904 < g_ph_0;
    assign _1923 = _1908 & _1922;
    assign _1883 = ~ _1881;
    assign _1884 = g_hoff_0 & _1883;
    assign _1960 = _1884 ? _1959 : _1923;
    assign _5139 = ~ g_hoff_0;
    assign _1876 = _1457[7:7];
    assign _1875 = _1457[6:6];
    assign _1874 = _1457[5:5];
    assign _1873 = _1457[4:4];
    assign _1872 = _1457[3:3];
    assign _1871 = _1457[2:2];
    assign _1870 = _1457[1:1];
    assign _1869 = _1457[0:0];
    always @* begin
        case (_360)
        0:
            _1877 <= _1869;
        1:
            _1877 <= _1870;
        2:
            _1877 <= _1871;
        3:
            _1877 <= _1872;
        4:
            _1877 <= _1873;
        5:
            _1877 <= _1874;
        6:
            _1877 <= _1875;
        default:
            _1877 <= _1876;
        endcase
    end
    always @(posedge _397) begin
        if (_395)
            _1880 <= _1199;
        else
            _1880 <= _1877;
    end
    assign _1881 = _1880 == _1847;
    assign _5136 = _1856 & _1854;
    assign _5137 = _5136 & _1858;
    assign _5138 = _5137 ? _1881 : g_hoff_0;
    assign _2009 = 16'b0000000000000010;
    assign _2007 = _357[15:1];
    assign _2008 = { _1199,
                     _2007 };
    assign _2010 = _2008 + _2009;
    always @(posedge _397) begin
        if (_395)
            _2013 <= _1306;
        else
            _2013 <= _2010;
    end
    assign _2014 = g_ph_0 < _2013;
    assign _2015 = ~ _2014;
    assign _5123 = g_ph_0 - _5495;
    assign _5120 = g_ph_0 + _5495;
    assign _5121 = _2025 ? _5120 : g_ph_0;
    assign _5124 = _2019 ? _5123 : _5121;
    assign _5126 = _1861 ? _1306 : _5124;
    assign _5128 = _5126 + _5495;
    assign _4282 = _4278 == _1266;
    assign _4274 = { gnd,
                     _357 };
    always @(posedge _397) begin
        if (_395)
            _4277 <= _1266;
        else
            _4277 <= _4274;
    end
    assign _4269 = 17'b00000000000000001;
    assign _4268 = { gnd,
                     _357 };
    assign _4270 = _4268 - _4269;
    always @(posedge _397) begin
        if (_395)
            _4273 <= _1266;
        else
            _4273 <= _4270;
    end
    assign _176 = host_lane0_div_frac;
    assign _4286 = { gnd,
                     _176 };
    assign _4288 = _4287[7:0];
    assign _4289 = _4284 ? _4288 : _4259;
    assign _4290 = _4256 ? _4289 : _4259;
    assign _4292 = _2437 ? _1356 : _4290;
    assign _177 = _4292;
    always @(posedge _397) begin
        if (_395)
            _4259 <= _1356;
        else
            _4259 <= _177;
    end
    assign _4285 = { gnd,
                     _4259 };
    assign _4287 = _4285 + _4286;
    assign _4293 = _4287[8:8];
    assign _4294 = _4284 ? _4293 : g_extra;
    assign _4295 = _4256 ? _4294 : g_extra;
    assign _4297 = _2437 ? _1199 : _4295;
    assign _178 = _4297;
    always @(posedge _397) begin
        if (_395)
            g_extra <= _1199;
        else
            g_extra <= _178;
    end
    assign _4278 = g_extra ? _4277 : _4273;
    assign _4264 = { gnd,
                     g_ph_0 };
    assign _4279 = _4264 == _4278;
    assign _4262 = ~ _2025;
    assign _4261 = ~ _2019;
    assign _4263 = _4261 & _4262;
    assign _4280 = _4263 & _4279;
    assign _4283 = _1861 ? _4282 : _4280;
    assign _4260 = ~ _364;
    assign _4284 = _4260 & _4283;
    assign _5130 = _4284 ? _1306 : _5128;
    assign _4255 = ~ _364;
    assign _5117 = ~ _2195;
    assign _5110 = _2341 ? _2718 : _2336;
    assign _2691 = ~ _2690;
    assign _2684 = g_bitpos_0 == _1207;
    assign _180 = host_lane0_stuff_len;
    assign _5099 = g_run_0 + _2469;
    assign _5100 = _2221 ? _5099 : _1207;
    assign _5095 = g_run_0 + _2469;
    assign _5091 = _2221 == g_last_0;
    assign _5089 = g_run_0 == _1207;
    assign _5090 = ~ _5089;
    assign _5092 = _5090 & _5091;
    assign _5096 = _5092 ? _5095 : _2469;
    assign _5087 = _346 == _1348;
    assign _5101 = _5087 ? _5100 : _5096;
    assign _5102 = _2468 ? _5085 : _5101;
    assign _5081 = g_run_0 + _2469;
    assign _5082 = _4224 ? _5081 : _1207;
    assign _5077 = g_run_0 + _2469;
    assign _5073 = _4224 == g_last_0;
    assign _5071 = g_run_0 == _1207;
    assign _5072 = ~ _5071;
    assign _5074 = _5072 & _5073;
    assign _5078 = _5074 ? _5077 : _2469;
    assign _5069 = _346 == _1348;
    assign _5083 = _5069 ? _5082 : _5078;
    assign _4313 = _4312 ? _4310 : g_lim;
    assign _4314 = g_len_cap ? _4313 : g_lim;
    assign _181 = _4314;
    always @(posedge _397) begin
        if (_395)
            g_lim <= _1356;
        else
            g_lim <= _181;
    end
    assign _2108 = { _1356,
                     g_lim };
    assign _183 = host_lane0_frame_bits;
    assign _3900 = g_sr[14:0];
    assign _3901 = { _3900,
                     _2221 };
    assign _4315 = _2096 ? _3901 : g_sr;
    assign _4316 = _2468 ? g_sr : _4315;
    assign _4317 = _2087 ? _4316 : g_sr;
    assign _4319 = _2437 ? _1306 : _4317;
    assign _184 = _4319;
    always @(posedge _397) begin
        if (_395)
            g_sr <= _1306;
        else
            g_sr <= _184;
    end
    assign _4305 = g_sr[3:0];
    assign _186 = host_lane0_len_max;
    assign _4306 = _186 < _4305;
    assign _4307 = _4306 ? _186 : _4305;
    assign _4309 = { _1199,
                     _4307,
                     _1207 };
    assign _188 = host_lane0_skip;
    assign _4303 = { _3494,
                     _188 };
    assign _4310 = _4303 + _4309;
    assign _4311 = { _1356,
                     _4310 };
    assign _4312 = _4311 < _183;
    assign _4340 = _4312 ? _2718 : g_len_known;
    assign _4326 = g_cnt_0[5:0];
    assign _4327 = _4326 == _330;
    assign _4322 = g_cnt_0[15:6];
    assign _4324 = _4322 == _1211;
    assign _4320 = ~ _332;
    assign _190 = host_lane0_len_en;
    assign _4321 = _190 & _4320;
    assign _4325 = _4321 & _4324;
    assign _4328 = _4325 & _4327;
    assign _4330 = _4328 ? _2718 : g_len_cap;
    assign _4331 = _2111 ? _4330 : g_len_cap;
    assign _4332 = _2096 ? _4331 : g_len_cap;
    assign _4333 = _2468 ? g_len_cap : _4332;
    assign _4334 = _2087 ? _4333 : g_len_cap;
    assign _4336 = g_len_cap ? _1199 : _4334;
    assign _4338 = _2437 ? _1199 : _4336;
    assign _191 = _4338;
    always @(posedge _397) begin
        if (_395)
            g_len_cap <= _1199;
        else
            g_len_cap <= _191;
    end
    assign _4341 = g_len_cap ? _4340 : g_len_known;
    assign _4343 = _2437 ? _1199 : _4341;
    assign _192 = _4343;
    always @(posedge _397) begin
        if (_395)
            g_len_known <= _1199;
        else
            g_len_known <= _192;
    end
    assign _2109 = g_len_known ? _2108 : _183;
    assign _5061 = g_cnt_0 + _5495;
    assign _5062 = _2111 ? _5061 : _5059;
    assign _5063 = _2096 ? _5062 : _5059;
    assign _5036 = _2468 ? _5035 : _2221;
    assign _4221 = _4213[7:7];
    assign _4220 = _4213[6:6];
    assign _4219 = _4213[5:5];
    assign _4218 = _4213[4:4];
    assign _4217 = _4213[3:3];
    assign _4216 = _4213[2:2];
    assign _4215 = _4213[1:1];
    assign _4211 = _4203[7:7];
    assign _4210 = _4203[6:6];
    assign _4209 = _4203[5:5];
    assign _4208 = _4203[4:4];
    assign _4207 = _4203[3:3];
    assign _4206 = _4203[2:2];
    assign _4205 = _4203[1:1];
    assign _4347 = _2341 ? _2431 : _4346;
    assign _193 = _4347;
    always @(posedge _397) begin
        if (_395)
            _4346 <= _1356;
        else
            _4346 <= _193;
    end
    assign _194 = _4346;
    assign _4196 = _4008 == _3486;
    assign _4197 = _4005 & _4196;
    always @(posedge _397) begin
        if (_395)
            _4198 <= _1356;
        else
            if (_4197)
                _4198 <= _3998;
    end
    assign _4190 = _4008 == _3480;
    assign _4191 = _4005 & _4190;
    always @(posedge _397) begin
        if (_395)
            _4192 <= _1356;
        else
            if (_4191)
                _4192 <= _3998;
    end
    assign _4184 = _4008 == _3474;
    assign _4185 = _4005 & _4184;
    always @(posedge _397) begin
        if (_395)
            _4186 <= _1356;
        else
            if (_4185)
                _4186 <= _3998;
    end
    assign _4178 = _4008 == _3468;
    assign _4179 = _4005 & _4178;
    always @(posedge _397) begin
        if (_395)
            _4180 <= _1356;
        else
            if (_4179)
                _4180 <= _3998;
    end
    assign _4172 = _4008 == _3462;
    assign _4173 = _4005 & _4172;
    always @(posedge _397) begin
        if (_395)
            _4174 <= _1356;
        else
            if (_4173)
                _4174 <= _3998;
    end
    assign _4166 = _4008 == _3456;
    assign _4167 = _4005 & _4166;
    always @(posedge _397) begin
        if (_395)
            _4168 <= _1356;
        else
            if (_4167)
                _4168 <= _3998;
    end
    assign _4160 = _4008 == _3450;
    assign _4161 = _4005 & _4160;
    always @(posedge _397) begin
        if (_395)
            _4162 <= _1356;
        else
            if (_4161)
                _4162 <= _3998;
    end
    assign _4154 = _4008 == _3444;
    assign _4155 = _4005 & _4154;
    always @(posedge _397) begin
        if (_395)
            _4156 <= _1356;
        else
            if (_4155)
                _4156 <= _3998;
    end
    assign _4148 = _4008 == _3438;
    assign _4149 = _4005 & _4148;
    always @(posedge _397) begin
        if (_395)
            _4150 <= _1356;
        else
            if (_4149)
                _4150 <= _3998;
    end
    assign _4142 = _4008 == _3432;
    assign _4143 = _4005 & _4142;
    always @(posedge _397) begin
        if (_395)
            _4144 <= _1356;
        else
            if (_4143)
                _4144 <= _3998;
    end
    assign _4136 = _4008 == _3426;
    assign _4137 = _4005 & _4136;
    always @(posedge _397) begin
        if (_395)
            _4138 <= _1356;
        else
            if (_4137)
                _4138 <= _3998;
    end
    assign _4130 = _4008 == _3420;
    assign _4131 = _4005 & _4130;
    always @(posedge _397) begin
        if (_395)
            _4132 <= _1356;
        else
            if (_4131)
                _4132 <= _3998;
    end
    assign _4124 = _4008 == _3414;
    assign _4125 = _4005 & _4124;
    always @(posedge _397) begin
        if (_395)
            _4126 <= _1356;
        else
            if (_4125)
                _4126 <= _3998;
    end
    assign _4118 = _4008 == _3408;
    assign _4119 = _4005 & _4118;
    always @(posedge _397) begin
        if (_395)
            _4120 <= _1356;
        else
            if (_4119)
                _4120 <= _3998;
    end
    assign _4112 = _4008 == _3402;
    assign _4113 = _4005 & _4112;
    always @(posedge _397) begin
        if (_395)
            _4114 <= _1356;
        else
            if (_4113)
                _4114 <= _3998;
    end
    assign _4106 = _4008 == _3396;
    assign _4107 = _4005 & _4106;
    always @(posedge _397) begin
        if (_395)
            _4108 <= _1356;
        else
            if (_4107)
                _4108 <= _3998;
    end
    assign _4100 = _4008 == _3390;
    assign _4101 = _4005 & _4100;
    always @(posedge _397) begin
        if (_395)
            _4102 <= _1356;
        else
            if (_4101)
                _4102 <= _3998;
    end
    assign _4094 = _4008 == _3384;
    assign _4095 = _4005 & _4094;
    always @(posedge _397) begin
        if (_395)
            _4096 <= _1356;
        else
            if (_4095)
                _4096 <= _3998;
    end
    assign _4088 = _4008 == _3378;
    assign _4089 = _4005 & _4088;
    always @(posedge _397) begin
        if (_395)
            _4090 <= _1356;
        else
            if (_4089)
                _4090 <= _3998;
    end
    assign _4082 = _4008 == _3372;
    assign _4083 = _4005 & _4082;
    always @(posedge _397) begin
        if (_395)
            _4084 <= _1356;
        else
            if (_4083)
                _4084 <= _3998;
    end
    assign _4076 = _4008 == _3366;
    assign _4077 = _4005 & _4076;
    always @(posedge _397) begin
        if (_395)
            _4078 <= _1356;
        else
            if (_4077)
                _4078 <= _3998;
    end
    assign _4070 = _4008 == _3360;
    assign _4071 = _4005 & _4070;
    always @(posedge _397) begin
        if (_395)
            _4072 <= _1356;
        else
            if (_4071)
                _4072 <= _3998;
    end
    assign _4064 = _4008 == _3354;
    assign _4065 = _4005 & _4064;
    always @(posedge _397) begin
        if (_395)
            _4066 <= _1356;
        else
            if (_4065)
                _4066 <= _3998;
    end
    assign _4058 = _4008 == _3348;
    assign _4059 = _4005 & _4058;
    always @(posedge _397) begin
        if (_395)
            _4060 <= _1356;
        else
            if (_4059)
                _4060 <= _3998;
    end
    assign _4052 = _4008 == _3342;
    assign _4053 = _4005 & _4052;
    always @(posedge _397) begin
        if (_395)
            _4054 <= _1356;
        else
            if (_4053)
                _4054 <= _3998;
    end
    assign _4046 = _4008 == _3336;
    assign _4047 = _4005 & _4046;
    always @(posedge _397) begin
        if (_395)
            _4048 <= _1356;
        else
            if (_4047)
                _4048 <= _3998;
    end
    assign _4040 = _4008 == _3330;
    assign _4041 = _4005 & _4040;
    always @(posedge _397) begin
        if (_395)
            _4042 <= _1356;
        else
            if (_4041)
                _4042 <= _3998;
    end
    assign _4034 = _4008 == _3324;
    assign _4035 = _4005 & _4034;
    always @(posedge _397) begin
        if (_395)
            _4036 <= _1356;
        else
            if (_4035)
                _4036 <= _3998;
    end
    assign _4028 = _4008 == _3318;
    assign _4029 = _4005 & _4028;
    always @(posedge _397) begin
        if (_395)
            _4030 <= _1356;
        else
            if (_4029)
                _4030 <= _3998;
    end
    assign _4022 = _4008 == _3312;
    assign _4023 = _4005 & _4022;
    always @(posedge _397) begin
        if (_395)
            _4024 <= _1356;
        else
            if (_4023)
                _4024 <= _3998;
    end
    assign _4016 = _4008 == _2883;
    assign _4017 = _4005 & _4016;
    always @(posedge _397) begin
        if (_395)
            _4018 <= _1356;
        else
            if (_4017)
                _4018 <= _3998;
    end
    assign _4349 = _4008 + _2883;
    assign _4350 = _4005 ? _4349 : _4008;
    assign _195 = _4350;
    always @(posedge _397) begin
        if (_395)
            _4008 <= _2881;
        else
            _4008 <= _195;
    end
    assign _4010 = _4008 == _2881;
    assign _4011 = _4005 & _4010;
    assign f_pkt_pd0 = _2126 ? _2225 : g_byte_0;
    assign _4358 = _4357 ? f_pkt_pd1 : _4355;
    assign _4356 = _4352 ? f_pkt_pd1 : _4355;
    assign _4359 = _2563 ? _4358 : _4356;
    assign _196 = _4359;
    always @(posedge _397) begin
        if (_395)
            _4355 <= _1356;
        else
            _4355 <= _196;
    end
    assign f_pkt_pd1 = _1715 ? _1830 : g_byte;
    assign _4400 = _2556 ? _4355 : f_pkt_pd1;
    assign _4367 = _4366 ? _728 : _4364;
    assign _4365 = _4361 ? _728 : _4364;
    assign _4368 = _2619 ? _4367 : _4365;
    assign _197 = _4368;
    always @(posedge _397) begin
        if (_395)
            _4364 <= _1356;
        else
            _4364 <= _197;
    end
    assign _4385 = _728[6:0];
    assign _4386 = { _4385,
                     _4382 };
    assign _4383 = _728[7:1];
    assign _4381 = _442[7:7];
    assign _4380 = _442[6:6];
    assign _4379 = _442[5:5];
    assign _4378 = _442[4:4];
    assign _4377 = _442[3:3];
    assign _4376 = _442[2:2];
    assign _4375 = _442[1:1];
    assign _4374 = _442[0:0];
    assign _4372 = _844[102:100];
    assign _4371 = _838[102:100];
    assign _4370 = _832[102:100];
    assign _4369 = _435[102:100];
    always @* begin
        case (f_winner)
        0:
            _4373 <= _4369;
        1:
            _4373 <= _4370;
        2:
            _4373 <= _4371;
        default:
            _4373 <= _4372;
        endcase
    end
    always @* begin
        case (_4373)
        0:
            _4382 <= _4374;
        1:
            _4382 <= _4375;
        2:
            _4382 <= _4376;
        3:
            _4382 <= _4377;
        4:
            _4382 <= _4378;
        5:
            _4382 <= _4379;
        6:
            _4382 <= _4380;
        default:
            _4382 <= _4381;
        endcase
    end
    assign _4384 = { _4382,
                     _4383 };
    always @* begin
        case (_2606)
        0:
            _4387 <= _728;
        1:
            _4387 <= _4384;
        2:
            _4387 <= _4386;
        default:
            _4387 <= _728;
        endcase
    end
    assign _4388 = _2599 ? _4387 : _728;
    assign _198 = _4388;
    always @(posedge _397) begin
        if (_395)
            _728 <= _1356;
        else
            _728 <= _198;
    end
    assign _4366 = _2595 & f_eng_push;
    assign _4392 = _4366 ? _2595 : _1199;
    assign _4360 = ~ _2595;
    assign _4361 = _4360 & f_eng_push;
    assign _4390 = _4361 ? _2718 : _2595;
    assign _2603 = _844[97:96];
    assign _2602 = _838[97:96];
    assign _2601 = _832[97:96];
    assign _2600 = _435[97:96];
    always @* begin
        case (f_winner)
        0:
            _2604 <= _2600;
        1:
            _2604 <= _2601;
        2:
            _2604 <= _2602;
        default:
            _2604 <= _2603;
        endcase
    end
    assign _2606 = _2598 ? _3494 : _2604;
    assign _2608 = _2606 == _2870;
    assign _2609 = _2599 & _2608;
    always @(posedge _397) begin
        if (_395)
            f_eng_push <= _1199;
        else
            f_eng_push <= _2609;
    end
    assign _2618 = _2595 | f_eng_push;
    assign _2615 = _2556 | _2559;
    assign _2616 = ~ _2615;
    assign _2614 = ~ _2524;
    assign _2617 = _2614 & _2616;
    assign _2619 = _2617 & _2618;
    assign _4393 = _2619 ? _4392 : _4390;
    assign _199 = _4393;
    always @(posedge _397) begin
        if (_395)
            _2595 <= _1199;
        else
            _2595 <= _199;
    end
    assign _4399 = _2595 ? _4364 : _728;
    assign _4357 = _2556 & _2559;
    assign _4397 = _4357 ? _2556 : _1199;
    assign _2557 = _304 & _316;
    assign _2558 = ~ _2557;
    assign _2559 = _1760 & _2558;
    assign _4351 = ~ _2556;
    assign _4352 = _4351 & _2559;
    assign _4395 = _4352 ? _2718 : _2556;
    assign _4398 = _2563 ? _4397 : _4395;
    assign _200 = _4398;
    always @(posedge _397) begin
        if (_395)
            _2556 <= _1199;
        else
            _2556 <= _200;
    end
    assign _2562 = _2556 | _2559;
    assign _2561 = ~ _2524;
    assign _2563 = _2561 & _2562;
    assign _4401 = _2563 ? _4400 : _4399;
    assign _4402 = _2524 ? f_pkt_pd0 : _4401;
    assign _201 = _4402;
    assign _202 = _201;
    assign _204 = host_tx_data;
    assign _3998 = _373 ? _202 : _204;
    always @(posedge _397) begin
        if (_395)
            _4012 <= _1356;
        else
            if (_4011)
                _4012 <= _3998;
    end
    assign _4946 = _3997 + _2883;
    assign _4943 = ~ _731;
    assign _2709 = ~ _316;
    assign _2710 = _304 & _2709;
    assign _2711 = ~ _2710;
    assign _2707 = ~ _2706;
    assign _1724 = ~ _316;
    assign _4932 = ~ _314;
    assign _4933 = _316 & _4932;
    assign _4934 = _4933 | _1720;
    assign _4937 = _4934 ? _1347 : _1348;
    assign _4925 = ~ _1742;
    assign _4926 = _1734 & _4925;
    assign _4927 = _759 | _4926;
    assign _4928 = _4927 | _4917;
    assign _4930 = _4928 ? _1348 : _4924;
    assign _4911 = g_run + _2469;
    assign _4908 = g_run + _2469;
    assign _4904 = vdd == g_last;
    assign _4902 = g_run == _1207;
    assign _4903 = ~ _4902;
    assign _4905 = _4903 & _4904;
    assign _4909 = _4905 ? _4908 : _2469;
    assign _4900 = _281 == _1348;
    assign _4912 = _4900 ? _4911 : _4909;
    assign _4913 = _4912 == _220;
    assign _4894 = g_run + _2469;
    assign _4890 = gnd == g_last;
    assign _4888 = g_run == _1207;
    assign _4889 = ~ _4888;
    assign _4891 = _4889 & _4890;
    assign _4895 = _4891 ? _4894 : _2469;
    assign _4886 = _281 == _1348;
    assign _4897 = _4886 ? _1207 : _4895;
    assign _4898 = _4897 == _220;
    assign _4914 = _1826 ? _4913 : _4898;
    assign _4915 = _1679 & _4914;
    assign _4916 = ~ _4915;
    assign _4882 = g_left == _3869;
    assign _4880 = g_left == _1330;
    assign _4883 = _3846 ? _4882 : _4880;
    assign _4875 = g_cnt + _5495;
    assign _4876 = _4875 == _1698;
    assign _4873 = g_cnt == _1698;
    assign _4877 = _1700 ? _4876 : _4873;
    assign _4871 = ~ _2511;
    assign _4872 = _1676 & _4871;
    assign _4878 = _4872 & _4877;
    assign _4884 = _4878 & _4883;
    assign _4917 = _4884 & _4916;
    assign _4919 = _4917 ? _2870 : _4870;
    assign _4921 = _2511 ? _3494 : _4919;
    assign _4867 = _1742 ? _4865 : _2870;
    assign _4861 = _1442 & _1440;
    assign _4863 = _4861 ? _1348 : g_mode;
    assign _4865 = _1722 ? _1348 : _4863;
    assign _4868 = _1734 ? _4867 : _4865;
    assign _4433 = _1742 ? _4432 : _4405;
    assign _4434 = _1734 ? _4433 : _4405;
    assign _205 = _4434;
    always @(posedge _397) begin
        if (_395)
            _4405 <= _1199;
        else
            _4405 <= _205;
    end
    assign _4446 = ~ _4432;
    assign _4444 = ~ f_lane1_out;
    assign _4445 = _4432 ? f_lane1_out : _4444;
    always @* begin
        case (_310)
        0:
            _4447 <= _4432;
        1:
            _4447 <= _4445;
        2:
            _4447 <= _4446;
        default:
            _4447 <= _4432;
        endcase
    end
    assign _4448 = _1742 ? _4447 : _2718;
    assign _4449 = _1734 ? _4448 : f_lane1_out;
    assign _1730 = g_ph == _1306;
    assign _1727 = ~ _1614;
    assign _1726 = ~ _1608;
    assign _1728 = _1726 & _1727;
    assign _1731 = _1728 & _1730;
    assign _1732 = _1447 ? vdd : _1731;
    assign _1733 = _314 ? _1674 : _1732;
    assign _4441 = ~ _1733;
    assign _4438 = _310 == _1348;
    assign _4435 = ~ _316;
    assign _4436 = _1420 & _4435;
    assign _4439 = _4436 & _4438;
    assign _4440 = _4439 & _1675;
    assign _4442 = _4440 & _4441;
    assign _4450 = _4442 ? _4405 : _4449;
    assign _4452 = _2495 ? _2718 : _4450;
    assign _4454 = _1717 ? _2718 : _4452;
    assign _4456 = _2480 ? _2718 : _4454;
    assign _4458 = _2478 ? _2718 : _4456;
    assign _206 = _4458;
    always @(posedge _397) begin
        if (_395)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _206;
    end
    assign _2493 = _1433 == f_lane1_out;
    assign _2494 = ~ _2493;
    assign _2487 = _310 == _1348;
    assign _2488 = ~ _2487;
    assign _2484 = ~ _314;
    assign _208 = host_lane1_readback;
    assign _2481 = ~ _316;
    assign _2482 = _1420 & _2481;
    assign _2483 = _2482 & _208;
    assign _2485 = _2483 & _2484;
    assign _2489 = _2485 & _2488;
    assign _2490 = _2489 & _1675;
    assign _2495 = _2490 & _2494;
    assign _4870 = _2495 ? _3494 : _4868;
    assign _1672 = ~ _1666;
    assign _1673 = _1669 & _1672;
    always @(posedge _397) begin
        if (_395)
            _1669 <= _1199;
        else
            _1669 <= _1666;
    end
    assign _1670 = ~ _1669;
    assign _1662 = _439[7:7];
    assign _1661 = _439[6:6];
    assign _1660 = _439[5:5];
    assign _1659 = _439[4:4];
    assign _1658 = _439[3:3];
    assign _1657 = _439[2:2];
    assign _1656 = _439[1:1];
    assign _1655 = _439[0:0];
    assign _210 = host_lane1_clk_pin;
    always @* begin
        case (_210)
        0:
            _1663 <= _1655;
        1:
            _1663 <= _1656;
        2:
            _1663 <= _1657;
        3:
            _1663 <= _1658;
        4:
            _1663 <= _1659;
        5:
            _1663 <= _1660;
        6:
            _1663 <= _1661;
        default:
            _1663 <= _1662;
        endcase
    end
    always @(posedge _397) begin
        if (_395)
            _1666 <= _1199;
        else
            _1666 <= _1663;
    end
    assign _1671 = _1666 & _1670;
    assign _212 = host_lane1_clk_edge;
    assign _1674 = _212 ? _1673 : _1671;
    assign _1653 = _1630 == _1306;
    assign _1641 = _307[15:2];
    assign _1642 = { _3494,
                     _1641 };
    assign _1638 = _307[15:1];
    assign _1639 = { _1199,
                     _1638 };
    assign _1643 = _1639 + _1642;
    assign _1635 = _307[15:1];
    assign _1636 = { _1199,
                     _1635 };
    assign _1633 = _316 & _1444;
    assign _1644 = _1633 ? _1643 : _1636;
    assign _1646 = _1644 + _5495;
    always @(posedge _397) begin
        if (_395)
            _1649 <= _1306;
        else
            _1649 <= _1646;
    end
    assign _1650 = g_ph == _1649;
    assign _1624 = _307[15:2];
    assign _1625 = { _3494,
                     _1624 };
    assign _1621 = _307[15:1];
    assign _1622 = { _1199,
                     _1621 };
    assign _1626 = _1622 + _1625;
    assign _1618 = _307[15:1];
    assign _1619 = { _1199,
                     _1618 };
    assign _1616 = _316 & _1444;
    assign _1627 = _1616 ? _1626 : _1619;
    always @(posedge _397) begin
        if (_395)
            _1630 <= _1306;
        else
            _1630 <= _1627;
    end
    assign _1631 = g_ph == _1630;
    assign _1615 = ~ _1614;
    assign _1632 = _1615 & _1631;
    assign _1607 = ~ g_hoff;
    assign _1572 = _1558 + _1560;
    assign _1574 = _1572 - _1984;
    assign _1576 = _1574 - _1986;
    assign _1577 = _1576[19:2];
    assign _1578 = { _3494,
                     _1577 };
    assign _1579 = _1578[15:0];
    always @(posedge _397) begin
        if (_395)
            _1582 <= _1306;
        else
            _1582 <= _1579;
    end
    assign _1583 = _1582 < g_ph;
    assign _1584 = ~ _1583;
    assign _1560 = { _2315,
                     _307 };
    assign _1553 = _307[15:1];
    assign _1554 = { _1199,
                     _1553 };
    assign _1555 = { _2315,
                     _1554 };
    assign _1556 = _1555[17:0];
    assign _1558 = { _1556,
                     _3494 };
    assign _1561 = _1558 - _1560;
    assign _1563 = _1561 - _1984;
    assign _1564 = _1563[19:2];
    assign _1565 = { _3494,
                     _1564 };
    assign _1566 = _1565[15:0];
    always @(posedge _397) begin
        if (_395)
            _1569 <= _1306;
        else
            _1569 <= _1566;
    end
    assign _1570 = _1569 < g_ph;
    assign _1585 = _1570 & _1584;
    assign _1535 = _1521 + _1523;
    assign _1537 = _1535 - _1986;
    assign _1539 = _1537 - _1986;
    assign _1540 = _1539[19:2];
    assign _1541 = { _3494,
                     _1540 };
    assign _1542 = _1541[15:0];
    always @(posedge _397) begin
        if (_395)
            _1545 <= _1306;
        else
            _1545 <= _1542;
    end
    assign _1546 = _1545 < g_ph;
    assign _1547 = ~ _1546;
    assign _1523 = { _2315,
                     _307 };
    assign _1516 = _307[15:1];
    assign _1517 = { _1199,
                     _1516 };
    assign _1518 = { _2315,
                     _1517 };
    assign _1519 = _1518[17:0];
    assign _1521 = { _1519,
                     _3494 };
    assign _1524 = _1521 - _1523;
    assign _1526 = _1524 - _1986;
    assign _1527 = _1526[19:2];
    assign _1528 = { _3494,
                     _1527 };
    assign _1529 = _1528[15:0];
    always @(posedge _397) begin
        if (_395)
            _1532 <= _1306;
        else
            _1532 <= _1529;
    end
    assign _1533 = _1532 < g_ph;
    assign _1548 = _1533 & _1547;
    assign _1499 = _1482 + _1484;
    assign _1501 = _1499 - _1911;
    assign _1503 = _1501 - _1986;
    assign _1504 = _1503[19:2];
    assign _1505 = { _3494,
                     _1504 };
    assign _1506 = _1505[15:0];
    always @(posedge _397) begin
        if (_395)
            _1509 <= _1306;
        else
            _1509 <= _1506;
    end
    assign _1510 = _1509 < g_ph;
    assign _1511 = ~ _1510;
    assign _1484 = { _2315,
                     _307 };
    assign _1477 = _307[15:1];
    assign _1478 = { _1199,
                     _1477 };
    assign _1479 = { _2315,
                     _1478 };
    assign _1480 = _1479[17:0];
    assign _1482 = { _1480,
                     _3494 };
    assign _1485 = _1482 - _1484;
    assign _1487 = _1485 - _1911;
    assign _1488 = _1487[19:2];
    assign _1489 = { _3494,
                     _1488 };
    assign _1490 = _1489[15:0];
    always @(posedge _397) begin
        if (_395)
            _1493 <= _1306;
        else
            _1493 <= _1490;
    end
    assign _1497 = _1493 < g_ph;
    assign _1512 = _1497 & _1511;
    assign _1472 = ~ _1470;
    assign _1473 = g_hoff & _1472;
    assign _1549 = _1473 ? _1548 : _1512;
    assign _4857 = ~ g_hoff;
    assign _1465 = _1457[7:7];
    assign _1464 = _1457[6:6];
    assign _1463 = _1457[5:5];
    assign _1462 = _1457[4:4];
    assign _1461 = _1457[3:3];
    assign _1460 = _1457[2:2];
    assign _1459 = _1457[1:1];
    assign _214 = pins_hn;
    always @(posedge _397) begin
        if (_395)
            _1457 <= _1356;
        else
            _1457 <= _214;
    end
    assign _1458 = _1457[0:0];
    always @* begin
        case (_312)
        0:
            _1466 <= _1458;
        1:
            _1466 <= _1459;
        2:
            _1466 <= _1460;
        3:
            _1466 <= _1461;
        4:
            _1466 <= _1462;
        5:
            _1466 <= _1463;
        6:
            _1466 <= _1464;
        default:
            _1466 <= _1465;
        endcase
    end
    always @(posedge _397) begin
        if (_395)
            _1469 <= _1199;
        else
            _1469 <= _1466;
    end
    assign _1470 = _1469 == _1433;
    assign _4854 = _1442 & _1440;
    assign _4855 = _4854 & _1444;
    assign _4856 = _4855 ? _1470 : g_hoff;
    assign _1596 = _307[15:1];
    assign _1597 = { _1199,
                     _1596 };
    assign _1599 = _1597 + _2009;
    always @(posedge _397) begin
        if (_395)
            _1602 <= _1306;
        else
            _1602 <= _1599;
    end
    assign _1603 = g_ph < _1602;
    assign _1604 = ~ _1603;
    assign _4841 = g_ph - _5495;
    assign _4838 = g_ph + _5495;
    assign _4839 = _1614 ? _4838 : g_ph;
    assign _4842 = _1608 ? _4841 : _4839;
    assign _4844 = _1447 ? _1306 : _4842;
    assign _4846 = _4844 + _5495;
    assign _4490 = _4486 == _1266;
    assign _4482 = { gnd,
                     _307 };
    always @(posedge _397) begin
        if (_395)
            _4485 <= _1266;
        else
            _4485 <= _4482;
    end
    assign _4476 = { gnd,
                     _307 };
    assign _4478 = _4476 - _4269;
    always @(posedge _397) begin
        if (_395)
            _4481 <= _1266;
        else
            _4481 <= _4478;
    end
    assign _216 = host_lane1_div_frac;
    assign _4494 = { gnd,
                     _216 };
    assign _4496 = _4495[7:0];
    assign _4497 = _4492 ? _4496 : _4467;
    assign _4498 = _4464 ? _4497 : _4467;
    assign _4500 = _2480 ? _1356 : _4498;
    assign _217 = _4500;
    always @(posedge _397) begin
        if (_395)
            _4467 <= _1356;
        else
            _4467 <= _217;
    end
    assign _4493 = { gnd,
                     _4467 };
    assign _4495 = _4493 + _4494;
    assign _4501 = _4495[8:8];
    assign _4502 = _4492 ? _4501 : g_extra_0;
    assign _4503 = _4464 ? _4502 : g_extra_0;
    assign _4505 = _2480 ? _1199 : _4503;
    assign _218 = _4505;
    always @(posedge _397) begin
        if (_395)
            g_extra_0 <= _1199;
        else
            g_extra_0 <= _218;
    end
    assign _4486 = g_extra_0 ? _4485 : _4481;
    assign _4472 = { gnd,
                     g_ph };
    assign _4487 = _4472 == _4486;
    assign _1610 = _1593 < g_ph;
    assign _1611 = ~ _1610;
    assign _1609 = g_ph < _1593;
    assign _1612 = _1471 ? _1611 : _1609;
    assign _1613 = _1587 & _1612;
    assign _1614 = _1613 & g_hoff;
    assign _4470 = ~ _1614;
    assign _4469 = ~ _1608;
    assign _4471 = _4469 & _4470;
    assign _4488 = _4471 & _4487;
    assign _4491 = _1447 ? _4490 : _4488;
    assign _4468 = ~ _314;
    assign _4492 = _4468 & _4491;
    assign _4848 = _4492 ? _1306 : _4846;
    assign _4463 = ~ _314;
    assign _4835 = ~ _1800;
    assign _2373 = f_pkt_tx_req1 | _2372;
    assign _2349 = f_pkt_tx_req0 | _2346;
    assign _2350 = ~ _2349;
    assign _4815 = f_pkt_gh & _4558;
    assign _4762 = f_pkt_wr1 ? _1199 : f_pkt_wv1;
    assign _1784 = _1782 == _1347;
    assign f_pkt_wr1 = f_rmw_go & _1784;
    assign _1766 = ~ f_pkt_wv1;
    assign _1786 = _1766 | f_pkt_wr1;
    assign _1761 = _304 & _316;
    assign _1755 = ~ _1715;
    assign _1749 = g_bitpos + _2469;
    assign _1744 = ~ _1684;
    assign g_tx_bit_0 = _1734 & _1742;
    assign _1745 = g_tx_bit_0 & _1744;
    assign _1746 = _1745 & g_data_left;
    assign _1747 = _1709 | _1746;
    assign _1750 = _1747 ? _1749 : g_bitpos;
    assign _1752 = _1750 == _1207;
    assign _1753 = ~ _1752;
    assign _1718 = _1717 & _316;
    assign _1754 = _1718 & _1753;
    assign _1756 = _1754 & _1755;
    always @(posedge _397) begin
        if (_395)
            _1759 <= _1199;
        else
            _1759 <= _1756;
    end
    assign _1714 = g_bitpos == _2761;
    assign _1705 = g_cnt[5:0];
    assign _1706 = _1705 < _228;
    assign _1707 = ~ _1706;
    assign _1701 = g_cnt[15:6];
    assign _1703 = _1701 == _1211;
    assign _1704 = ~ _1703;
    assign _1708 = _1704 | _1707;
    assign _220 = host_lane1_stuff_len;
    assign _4754 = g_run + _2469;
    assign _4755 = _1826 ? _4754 : _1207;
    assign _4750 = g_run + _2469;
    assign _4746 = _1826 == g_last;
    assign _4744 = g_run == _1207;
    assign _4745 = ~ _4744;
    assign _4747 = _4745 & _4746;
    assign _4751 = _4747 ? _4750 : _2469;
    assign _4742 = _281 == _1348;
    assign _4756 = _4742 ? _4755 : _4751;
    assign _4757 = _2511 ? _4740 : _4756;
    assign _4736 = g_run + _2469;
    assign _4737 = _4432 ? _4736 : _1207;
    assign _4732 = g_run + _2469;
    assign _4728 = _4432 == g_last;
    assign _4726 = g_run == _1207;
    assign _4727 = ~ _4726;
    assign _4729 = _4727 & _4728;
    assign _4733 = _4729 ? _4732 : _2469;
    assign _4724 = _281 == _1348;
    assign _4738 = _4724 ? _4737 : _4733;
    assign _4521 = _4520 ? _4518 : g_lim_0;
    assign _4522 = g_len_cap_0 ? _4521 : g_lim_0;
    assign _221 = _4522;
    always @(posedge _397) begin
        if (_395)
            g_lim_0 <= _1356;
        else
            g_lim_0 <= _221;
    end
    assign _1697 = { _1356,
                     g_lim_0 };
    assign _223 = host_lane1_frame_bits;
    assign _3824 = g_sr_0[14:0];
    assign _3825 = { _3824,
                     _1826 };
    assign _4523 = _1685 ? _3825 : g_sr_0;
    assign _4524 = _2511 ? g_sr_0 : _4523;
    assign _4525 = _1676 ? _4524 : g_sr_0;
    assign _4527 = _2480 ? _1306 : _4525;
    assign _224 = _4527;
    always @(posedge _397) begin
        if (_395)
            g_sr_0 <= _1306;
        else
            g_sr_0 <= _224;
    end
    assign _4513 = g_sr_0[3:0];
    assign _226 = host_lane1_len_max;
    assign _4514 = _226 < _4513;
    assign _4515 = _4514 ? _226 : _4513;
    assign _4517 = { _1199,
                     _4515,
                     _1207 };
    assign _228 = host_lane1_skip;
    assign _4511 = { _3494,
                     _228 };
    assign _4518 = _4511 + _4517;
    assign _4519 = { _1356,
                     _4518 };
    assign _4520 = _4519 < _223;
    assign _4548 = _4520 ? _2718 : g_len_known_0;
    assign _4534 = g_cnt[5:0];
    assign _4535 = _4534 == _265;
    assign _4530 = g_cnt[15:6];
    assign _4532 = _4530 == _1211;
    assign _4528 = ~ _267;
    assign _230 = host_lane1_len_en;
    assign _4529 = _230 & _4528;
    assign _4533 = _4529 & _4532;
    assign _4536 = _4533 & _4535;
    assign _4538 = _4536 ? _2718 : g_len_cap_0;
    assign _4539 = _1700 ? _4538 : g_len_cap_0;
    assign _4540 = _1685 ? _4539 : g_len_cap_0;
    assign _4541 = _2511 ? g_len_cap_0 : _4540;
    assign _4542 = _1676 ? _4541 : g_len_cap_0;
    assign _4544 = g_len_cap_0 ? _1199 : _4542;
    assign _4546 = _2480 ? _1199 : _4544;
    assign _231 = _4546;
    always @(posedge _397) begin
        if (_395)
            g_len_cap_0 <= _1199;
        else
            g_len_cap_0 <= _231;
    end
    assign _4549 = g_len_cap_0 ? _4548 : g_len_known_0;
    assign _4551 = _2480 ? _1199 : _4549;
    assign _232 = _4551;
    always @(posedge _397) begin
        if (_395)
            g_len_known_0 <= _1199;
        else
            g_len_known_0 <= _232;
    end
    assign _1698 = g_len_known_0 ? _1697 : _223;
    assign _4716 = g_cnt + _5495;
    assign _4717 = _1700 ? _4716 : _4714;
    assign _4718 = _1685 ? _4717 : _4714;
    assign _4691 = _2511 ? _4690 : _1826;
    assign _4429 = _4421[7:7];
    assign _4428 = _4421[6:6];
    assign _4427 = _4421[5:5];
    assign _4426 = _4421[4:4];
    assign _4425 = _4421[3:3];
    assign _4424 = _4421[2:2];
    assign _4423 = _4421[1:1];
    assign _4419 = _4411[7:7];
    assign _4418 = _4411[6:6];
    assign _4417 = _4411[5:5];
    assign _4416 = _4411[4:4];
    assign _4415 = _4411[3:3];
    assign _4414 = _4411[2:2];
    assign _4413 = _4411[1:1];
    assign _2430 = _389[127:120];
    assign _2429 = _389[119:112];
    assign _2428 = _389[111:104];
    assign _2427 = _389[103:96];
    assign _2426 = _389[95:88];
    assign _2425 = _389[87:80];
    assign _2424 = _389[79:72];
    assign _2423 = _389[71:64];
    assign _2422 = _389[63:56];
    assign _2421 = _389[55:48];
    assign _2420 = _389[47:40];
    assign _2419 = _389[39:32];
    assign _2418 = _389[31:24];
    assign _2417 = _389[23:16];
    assign _2416 = _389[15:8];
    assign _2415 = _389[7:0];
    always @* begin
        case (_1782)
        0:
            _2237 <= f_pkt_wa0;
        1:
            _2237 <= f_pkt_wa1;
        2:
            _2237 <= _2236;
        default:
            _2237 <= _2236;
        endcase
    end
    assign _2391 = f_pkt_addr0[11:0];
    assign _4552 = f_pkt_addr0[11:0];
    assign _4553 = f_pkt_acc0 ? _4552 : f_pkt_wa0;
    assign _233 = _4553;
    always @(posedge _397) begin
        if (_395)
            f_pkt_wa0 <= _1363;
        else
            f_pkt_wa0 <= _233;
    end
    assign _2392 = f_pkt_tx_req0 ? _2391 : f_pkt_wa0;
    assign _2388 = f_pkt_addr1[11:0];
    assign _4554 = f_pkt_addr1[11:0];
    assign _4555 = f_pkt_acc1 ? _4554 : f_pkt_wa1;
    assign _234 = _4555;
    always @(posedge _397) begin
        if (_395)
            f_pkt_wa1 <= _1363;
        else
            f_pkt_wa1 <= _234;
    end
    assign _2389 = f_pkt_tx_req1 ? _2388 : f_pkt_wa1;
    assign _1413 = ~ f_sweeping;
    assign _236 = host_pkt_addr;
    assign _1401 = { gnd,
                     _236 };
    assign _1407 = _1401 < _1406;
    assign _1408 = _239 & _1407;
    assign _4559 = ~ _4558;
    assign _4560 = f_pkt_gh & _4559;
    assign _237 = _4560;
    always @(posedge _397) begin
        if (_395)
            _2408 <= _1199;
        else
            _2408 <= _237;
    end
    assign _4587 = _1782 == _1348;
    assign _4588 = f_rmw_go & _4587;
    assign _239 = host_pkt_we;
    assign _4561 = _1414 ? _239 : _4558;
    assign _240 = _4561;
    always @(posedge _397) begin
        if (_395)
            _4558 <= _1199;
        else
            _4558 <= _240;
    end
    assign _4584 = ~ _4558;
    assign _1798 = f_pkt_addr1 < _1406;
    assign _1799 = ~ _1798;
    assign _1793 = { gnd,
                     _1790 };
    assign _242 = host_pkt1_start;
    assign _1792 = { gnd,
                     _242 };
    assign f_pkt_addr1 = _1792 + _1793;
    assign _1795 = f_pkt_addr1[12:12];
    assign _1796 = ~ _1795;
    assign _244 = host_pkt1_len;
    assign _4568 = 12'b000000000001;
    assign _4569 = _1790 + _4568;
    assign _4566 = _1790 + _4568;
    assign _4564 = f_pkt_g1 & f_pkt_tx_req1;
    assign _4567 = _4564 ? _4566 : _1790;
    assign _4570 = f_pkt_acc1 ? _4569 : _4567;
    assign _4572 = _4563 ? _1363 : _4570;
    assign _245 = _4572;
    always @(posedge _397) begin
        if (_395)
            _1790 <= _1363;
        else
            _1790 <= _245;
    end
    assign _1791 = _1790 < _244;
    assign _1797 = _1791 & _1796;
    assign _1800 = _1797 & _1799;
    assign _2368 = ~ _2367;
    assign _2363 = ~ _2362;
    assign _2358 = _1442 | _1420;
    assign _4580 = _4563 ? _2718 : _2356;
    assign _4582 = _4578 ? _1199 : _4580;
    assign _246 = _4582;
    always @(posedge _397) begin
        if (_395)
            _2356 <= _1199;
        else
            _2356 <= _246;
    end
    assign _2352 = ~ _316;
    assign _2353 = _304 & _2352;
    assign _2357 = _2353 & _2356;
    assign _2359 = _2357 & _2358;
    assign _2364 = _2359 & _2363;
    assign _2369 = _2364 & _2368;
    assign f_pkt_tx_req1 = _2369 & _1800;
    assign _2379 = f_pkt_tx_req1 | _2372;
    assign _2380 = ~ _2379;
    assign _2376 = f_pkt_tx_req0 | _2346;
    assign _2377 = ~ _2376;
    assign _2378 = _2325 & _2377;
    assign _2381 = _2378 & _2380;
    assign f_pkt_gh = _2381 & _2384;
    assign _4585 = f_pkt_gh & _4584;
    assign _4589 = _4585 | _4588;
    assign _4591 = _4589 ? _1199 : _2384;
    assign _4593 = _1414 ? _2718 : _4591;
    assign _4595 = f_spec_we ? _1199 : _4593;
    assign _247 = _4595;
    always @(posedge _397) begin
        if (_395)
            _2384 <= _1199;
        else
            _2384 <= _247;
    end
    assign _4596 = _2384 | _2408;
    assign _248 = _4596;
    assign _1409 = _248 | _1408;
    assign _1410 = _250 & _1409;
    assign _1411 = ~ _1410;
    assign _250 = host_pkt_req;
    assign _1412 = _250 & _1411;
    assign _1414 = _1412 & _1413;
    assign _4597 = _1414 ? _236 : _2236;
    assign _251 = _4597;
    always @(posedge _397) begin
        if (_395)
            _2236 <= _1363;
        else
            _2236 <= _251;
    end
    assign _2390 = f_pkt_g1 ? _2389 : _2236;
    assign _2393 = f_pkt_g0 ? _2392 : _2390;
    assign _2394 = f_rmw_go ? _2237 : _2393;
    assign _4598 = _2394[3:0];
    assign _252 = _4598;
    always @(posedge _397) begin
        if (_395)
            _2414 <= _2315;
        else
            _2414 <= _252;
    end
    always @* begin
        case (_2414)
        0:
            _2431 <= _2415;
        1:
            _2431 <= _2416;
        2:
            _2431 <= _2417;
        3:
            _2431 <= _2418;
        4:
            _2431 <= _2419;
        5:
            _2431 <= _2420;
        6:
            _2431 <= _2421;
        7:
            _2431 <= _2422;
        8:
            _2431 <= _2423;
        9:
            _2431 <= _2424;
        10:
            _2431 <= _2425;
        11:
            _2431 <= _2426;
        12:
            _2431 <= _2427;
        13:
            _2431 <= _2428;
        14:
            _2431 <= _2429;
        default:
            _2431 <= _2430;
        endcase
    end
    assign _4602 = _2367 ? _2431 : _4601;
    assign _253 = _4602;
    always @(posedge _397) begin
        if (_395)
            _4601 <= _1356;
        else
            _4601 <= _253;
    end
    assign _254 = _4601;
    assign _4406 = ~ _316;
    assign _4407 = _304 & _4406;
    assign _4408 = _4407 ? _254 : _4199;
    assign _255 = _2362;
    assign _2705 = ~ _255;
    assign _2703 = ~ _316;
    assign _2704 = _304 & _2703;
    assign _2706 = _2704 ? _2705 : _731;
    assign _4410 = _2706 ? _1354 : _4408;
    assign _1828 = g_byte[7:1];
    assign _1829 = { _1826,
                     _1828 };
    assign _1808 = g_byte[6:0];
    assign _1827 = { _1808,
                     _1826 };
    assign _1830 = _258 ? _1829 : _1827;
    assign _4607 = _1709 ? _1830 : _4606;
    assign _4608 = _1700 ? _4607 : _4606;
    assign _4609 = _1685 ? _4608 : _4606;
    assign _4610 = _2511 ? _4606 : _4609;
    assign _4603 = g_data_left ? _4411 : g_byte;
    assign _4604 = _1684 ? g_byte : _4603;
    assign _4605 = _1742 ? _4604 : g_byte;
    assign _4606 = _1734 ? _4605 : g_byte;
    assign _4611 = _1676 ? _4610 : _4606;
    assign _256 = _4611;
    always @(posedge _397) begin
        if (_395)
            g_byte <= _1356;
        else
            g_byte <= _256;
    end
    assign _2700 = g_bitpos == _1207;
    assign _2697 = ~ _1684;
    assign _2698 = _2697 & g_data_left;
    assign _2701 = _2698 & _2700;
    assign _4411 = _2701 ? _4410 : g_byte;
    assign _4412 = _4411[0:0];
    assign _4420 = { _4412,
                     _4413,
                     _4414,
                     _4415,
                     _4416,
                     _4417,
                     _4418,
                     _4419 };
    assign _258 = host_lane1_lsb_first;
    assign _4421 = _258 ? _4411 : _4420;
    assign _4422 = _4421[0:0];
    assign _4619 = g_bitpos + _2469;
    assign _4620 = _1709 ? _4619 : _4617;
    assign _4621 = _1700 ? _4620 : _4617;
    assign _4622 = _1685 ? _4621 : _4617;
    assign _4623 = _2511 ? _4617 : _4622;
    assign _4613 = g_bitpos + _2469;
    assign _4614 = g_data_left ? _4613 : g_bitpos;
    assign _4615 = _1684 ? g_bitpos : _4614;
    assign _4616 = _1742 ? _4615 : g_bitpos;
    assign _4617 = _1734 ? _4616 : g_bitpos;
    assign _4624 = _1676 ? _4623 : _4617;
    assign _4626 = _2480 ? _1207 : _4624;
    assign _259 = _4626;
    always @(posedge _397) begin
        if (_395)
            g_bitpos <= _1207;
        else
            g_bitpos <= _259;
    end
    always @* begin
        case (g_bitpos)
        0:
            _4430 <= _4422;
        1:
            _4430 <= _4423;
        2:
            _4430 <= _4424;
        3:
            _4430 <= _4425;
        4:
            _4430 <= _4426;
        5:
            _4430 <= _4427;
        6:
            _4430 <= _4428;
        default:
            _4430 <= _4429;
        endcase
    end
    assign _261 = host_lane1_crc_inv;
    assign _263 = host_lane1_init;
    assign _4679 = g_crc[30:0];
    assign _4681 = { _4679,
                     _1199 };
    assign _4672 = g_crc[31:31];
    assign _4673 = _1826 ^ _4672;
    assign _4675 = _4673 ? _272 : _2901;
    assign _4669 = g_crc[30:0];
    assign _4671 = { _4669,
                     _1199 };
    assign _4676 = _4671 ^ _4675;
    assign _265 = host_lane1_len_pos;
    assign _4665 = g_cnt[5:0];
    assign _4666 = _4665 < _265;
    assign _4667 = ~ _4666;
    assign _4660 = g_cnt[15:6];
    assign _4662 = _4660 == _1211;
    assign _4663 = ~ _4662;
    assign _267 = host_lane1_crc_resid;
    assign _4659 = ~ _267;
    assign _4664 = _4659 | _4663;
    assign _4668 = _4664 | _4667;
    assign _4677 = _4668 ? _4676 : _4658;
    assign _4678 = _1700 ? _4677 : _4658;
    assign _269 = host_lane1_crc_width;
    assign _4636 = g_left - _3869;
    assign _4637 = _3846 ? _4636 : _4634;
    assign _4638 = _1685 ? _4637 : _4634;
    assign _4639 = _2511 ? _4634 : _4638;
    assign _4630 = g_left - _3869;
    assign _4631 = g_data_left ? g_left : _4630;
    assign _4632 = _1684 ? g_left : _4631;
    assign _4633 = _1742 ? _4632 : g_left;
    assign _4634 = _1734 ? _4633 : g_left;
    assign _4640 = _1676 ? _4639 : _4634;
    assign _4641 = _4628 ? _269 : _4640;
    assign _4643 = _2480 ? _1330 : _4641;
    assign _270 = _4643;
    always @(posedge _397) begin
        if (_395)
            g_left <= _1330;
        else
            g_left <= _270;
    end
    assign _1740 = g_left == _1330;
    assign _1741 = ~ _1740;
    assign _3844 = ~ g_data_left;
    assign _3843 = _1676 & _1685;
    assign _3845 = _3843 & _3844;
    assign _3846 = _3845 & _1741;
    assign _4682 = _3846 ? _4681 : _4678;
    assign _4683 = _1685 ? _4682 : _4658;
    assign _4684 = _2511 ? _4658 : _4683;
    assign _272 = host_lane1_poly;
    assign _4650 = g_crc[31:31];
    assign _4651 = _4432 ^ _4650;
    assign _4653 = _4651 ? _272 : _2901;
    assign _4647 = g_crc[30:0];
    assign _4649 = { _4647,
                     _1199 };
    assign _4654 = _4649 ^ _4653;
    assign _4644 = g_crc[30:0];
    assign _4646 = { _4644,
                     _1199 };
    assign _4655 = g_data_left ? _4654 : _4646;
    assign _4656 = _1684 ? g_crc : _4655;
    assign _4657 = _1742 ? _4656 : g_crc;
    assign _4658 = _1734 ? _4657 : g_crc;
    assign _4685 = _1676 ? _4684 : _4658;
    assign _4686 = _2480 ? _263 : _4685;
    assign _4688 = _2478 ? _2901 : _4686;
    assign _273 = _4688;
    always @(posedge _397) begin
        if (_395)
            g_crc <= _2901;
        else
            g_crc <= _273;
    end
    assign _3850 = g_crc[31:31];
    assign _3851 = _3850 ^ _261;
    assign _4431 = g_data_left ? _4430 : _3851;
    assign _4432 = _1684 ? _2508 : _4431;
    assign _4689 = _1742 ? _4432 : g_last;
    assign _4690 = _1734 ? _4689 : g_last;
    assign _4692 = _1676 ? _4691 : _4690;
    assign _4694 = _2480 ? _2718 : _4692;
    assign _274 = _4694;
    always @(posedge _397) begin
        if (_395)
            g_last <= vdd;
        else
            g_last <= _274;
    end
    assign _2507 = ~ g_last;
    assign _2504 = _281 == _1347;
    assign _2508 = _2504 ? _2507 : gnd;
    assign _4696 = _310 == _1347;
    assign _4697 = _4696 ? _1433 : g_prev;
    assign _4698 = _1676 ? _4697 : g_prev;
    assign _4700 = _2480 ? _2718 : _4698;
    assign _275 = _4700;
    always @(posedge _397) begin
        if (_395)
            g_prev <= vdd;
        else
            g_prev <= _275;
    end
    assign _1825 = _1433 == g_prev;
    assign _4701 = _1587 ? _1433 : _1821;
    assign _4702 = _1676 ? _1821 : _4701;
    assign _276 = _4702;
    always @(posedge _397) begin
        if (_395)
            _1821 <= _1199;
        else
            _1821 <= _276;
    end
    assign _1817 = ~ _1587;
    assign _4704 = _1587 ? _2718 : _1815;
    assign _4706 = _1676 ? _1199 : _4704;
    assign _4708 = _2480 ? _1199 : _4706;
    assign _277 = _4708;
    always @(posedge _397) begin
        if (_395)
            _1815 <= _1199;
        else
            _1815 <= _277;
    end
    assign _1811 = ~ _314;
    assign _1812 = _1444 & _1811;
    assign _1816 = _1812 & _1815;
    assign _1818 = _1816 & _1817;
    assign _1822 = _1818 ? _1821 : _1433;
    assign _1810 = _310 == _1347;
    assign _1826 = _1810 ? _1825 : _1822;
    assign _2509 = _1826 == _2508;
    assign _2510 = ~ _2509;
    assign _2511 = _1684 & _2510;
    assign _4719 = _2511 ? _4714 : _4718;
    assign _4710 = g_cnt + _5495;
    assign _4711 = g_data_left ? _4710 : g_cnt;
    assign _4712 = _1684 ? g_cnt : _4711;
    assign _4713 = _1742 ? _4712 : g_cnt;
    assign _4714 = _1734 ? _4713 : g_cnt;
    assign _4720 = _1676 ? _4719 : _4714;
    assign _4722 = _2480 ? _1306 : _4720;
    assign _278 = _4722;
    always @(posedge _397) begin
        if (_395)
            g_cnt <= _1306;
        else
            g_cnt <= _278;
    end
    assign g_data_left = g_cnt < _1698;
    assign _1735 = _1684 | g_data_left;
    assign _1742 = _1735 | _1741;
    assign _4739 = _1742 ? _4738 : g_run;
    assign _4740 = _1734 ? _4739 : g_run;
    assign _4758 = _1676 ? _4757 : _4740;
    assign _4760 = _2480 ? _1207 : _4758;
    assign _279 = _4760;
    always @(posedge _397) begin
        if (_395)
            g_run <= _1207;
        else
            g_run <= _279;
    end
    assign _1683 = g_run == _220;
    assign _281 = host_lane1_stuff;
    assign _1678 = _281 == _3494;
    assign _1679 = ~ _1678;
    assign _1684 = _1679 & _1683;
    assign _1685 = ~ _1684;
    assign _1686 = _1676 & _1685;
    assign _1700 = _1686 & g_data_left;
    assign _1709 = _1700 & _1708;
    assign _1715 = _1709 & _1714;
    assign _1760 = _1715 | _1759;
    assign f_pkt_push1 = _1760 & _1761;
    assign _1787 = f_pkt_push1 & _1786;
    assign f_pkt_acc1 = _1787 & _1800;
    assign _4764 = f_pkt_acc1 ? _2718 : _4762;
    assign _4766 = f_spec_we ? _1199 : _4764;
    assign _282 = _4766;
    always @(posedge _397) begin
        if (_395)
            f_pkt_wv1 <= _1199;
        else
            f_pkt_wv1 <= _282;
    end
    assign _2371 = _304 & _316;
    assign _2372 = _2371 & f_pkt_wv1;
    assign _4813 = f_pkt_g1 & _2372;
    assign _2345 = _354 & _368;
    assign _2346 = _2345 & f_pkt_wv0;
    assign _1403 = 7'b1000000;
    assign _4770 = _1403 < _284;
    assign _284 = host_spec_locs;
    assign _4768 = _284 == _1343;
    assign _4771 = _4768 | _4770;
    assign _4773 = _4771 ? _1403 : _284;
    assign _4774 = f_spec_we ? _4773 : _1404;
    assign _285 = _4774;
    always @(posedge _397) begin
        if (_395)
            _1404 <= _1403;
        else
            _1404 <= _285;
    end
    assign _1406 = { _1404,
                     _1330 };
    assign _2193 = f_pkt_addr0 < _1406;
    assign _2194 = ~ _2193;
    assign _2188 = { gnd,
                     _2185 };
    assign _287 = host_pkt0_start;
    assign _2187 = { gnd,
                     _287 };
    assign f_pkt_addr0 = _2187 + _2188;
    assign _2190 = f_pkt_addr0[12:12];
    assign _2191 = ~ _2190;
    assign _289 = host_pkt0_len;
    assign _4793 = _2185 + _4568;
    assign _4790 = _2185 + _4568;
    assign _4788 = f_pkt_g0 & f_pkt_tx_req0;
    assign _4791 = _4788 ? _4790 : _2185;
    assign _4777 = f_pkt_g1 ? _1347 : _1348;
    assign _4779 = f_pkt_g0 ? _3494 : _4777;
    assign _290 = _4779;
    always @(posedge _397) begin
        if (_395)
            _1782 <= _3494;
        else
            _1782 <= _290;
    end
    assign _2179 = _1782 == _3494;
    assign _1778 = ~ _1777;
    assign f_rmw_go = _1769 & _1778;
    assign f_pkt_wr0 = f_rmw_go & _2179;
    assign _4781 = f_pkt_wr0 ? _1199 : f_pkt_wv0;
    assign _4783 = f_pkt_acc0 ? _2718 : _4781;
    assign _4785 = f_spec_we ? _1199 : _4783;
    assign _291 = _4785;
    always @(posedge _397) begin
        if (_395)
            f_pkt_wv0 <= _1199;
        else
            f_pkt_wv0 <= _291;
    end
    assign _2177 = ~ f_pkt_wv0;
    assign _2181 = _2177 | f_pkt_wr0;
    assign _2172 = _354 & _368;
    assign f_pkt_push0 = _2171 & _2172;
    assign _2182 = f_pkt_push0 & _2181;
    assign f_pkt_acc0 = _2182 & _2195;
    assign _4794 = f_pkt_acc0 ? _4793 : _4791;
    assign _4796 = _4787 ? _1363 : _4794;
    assign _292 = _4796;
    always @(posedge _397) begin
        if (_395)
            _2185 <= _1363;
        else
            _2185 <= _292;
    end
    assign _2186 = _2185 < _289;
    assign _2192 = _2186 & _2191;
    assign _2195 = _2192 & _2194;
    assign _4803 = f_pkt_g0 & f_pkt_tx_req0;
    assign _4805 = _4787 ? _1199 : _4803;
    assign _4807 = _4802 ? _1199 : _4805;
    assign _293 = _4807;
    always @(posedge _397) begin
        if (_395)
            _2341 <= _1199;
        else
            _2341 <= _293;
    end
    assign _2342 = ~ _2341;
    assign _2337 = ~ _2336;
    assign _2332 = _1856 | _1834;
    assign _4809 = _4787 ? _2718 : _2330;
    assign _4811 = _4802 ? _1199 : _4809;
    assign _294 = _4811;
    always @(posedge _397) begin
        if (_395)
            _2330 <= _1199;
        else
            _2330 <= _294;
    end
    assign _2326 = ~ _368;
    assign _2327 = _354 & _2326;
    assign _2331 = _2327 & _2330;
    assign _2333 = _2331 & _2332;
    assign _2338 = _2333 & _2337;
    assign _2343 = _2338 & _2342;
    assign f_pkt_tx_req0 = _2343 & _2195;
    assign _2347 = f_pkt_tx_req0 | _2346;
    assign f_pkt_g0 = _2325 & _2347;
    assign _4812 = f_pkt_g0 & _2346;
    assign _4814 = _4812 | _4813;
    assign _4816 = _4814 | _4815;
    assign _296 = host_spec_locs_we;
    assign f_spec_we = _296 & _1381;
    assign _4818 = f_spec_we ? _1199 : _4816;
    assign _297 = _4818;
    always @(posedge _397) begin
        if (_395)
            _1769 <= _1199;
        else
            _1769 <= _297;
    end
    assign _2324 = ~ _1769;
    assign _1775 = ~ f_sweeping;
    assign _299 = host_rec_we;
    assign _1774 = _299 & _1381;
    assign f_store_we = _1774 & _1775;
    assign _1771 = f_beat < _2457;
    assign f_fetch_rd = f_in_fetch & _1771;
    assign _1773 = f_fetch_rd | f_sweeping;
    assign _1777 = _1773 | f_store_we;
    assign _2323 = ~ _1777;
    assign _2325 = _2323 & _2324;
    assign _2351 = _2325 & _2350;
    assign f_pkt_g1 = _2351 & _2373;
    assign _4819 = f_pkt_g1 & f_pkt_tx_req1;
    assign _4821 = _4563 ? _1199 : _4819;
    assign _4823 = _4578 ? _1199 : _4821;
    assign _300 = _4823;
    always @(posedge _397) begin
        if (_395)
            _2367 <= _1199;
        else
            _2367 <= _300;
    end
    assign _4828 = _2367 ? _2718 : _2362;
    assign _4824 = ~ _316;
    assign _4825 = _304 & _4824;
    assign _4826 = _4825 & _2708;
    assign _4830 = _4826 ? _1199 : _4828;
    assign _4563 = _369 == _2763;
    assign _4832 = _4563 ? _1199 : _4830;
    assign _4576 = _369 == _2457;
    assign _4574 = _369 == _2762;
    assign _4577 = _4574 | _4576;
    assign _4578 = _4577 | _404;
    assign _4834 = _4578 ? _1199 : _4832;
    assign _301 = _4834;
    always @(posedge _397) begin
        if (_395)
            _2362 <= _1199;
        else
            _2362 <= _301;
    end
    assign _4836 = _2362 | _4835;
    assign _302 = _4836;
    assign _1719 = ~ _316;
    assign _304 = host_pkt1_en;
    assign _1720 = _304 & _1719;
    assign _1721 = _1442 & _1720;
    assign _1722 = _1721 & _302;
    assign _4460 = _1442 & _1440;
    assign _4459 = _1420 | _759;
    assign _4461 = _4459 | _4460;
    assign _4462 = _4461 | _1722;
    assign _4464 = _4462 & _4463;
    assign _4849 = _4464 ? _4848 : g_ph;
    assign _4851 = _2480 ? _1306 : _4849;
    assign _305 = _4851;
    always @(posedge _397) begin
        if (_395)
            g_ph <= _1306;
        else
            g_ph <= _305;
    end
    assign _307 = host_lane1_div_int;
    assign _1589 = _307[15:1];
    assign _1590 = { _1199,
                     _1589 };
    always @(posedge _397) begin
        if (_395)
            _1593 <= _1306;
        else
            _1593 <= _1590;
    end
    assign _1594 = _1593 < g_ph;
    assign _1605 = _1471 ? _1604 : _1594;
    assign _4852 = _1605 | _1612;
    assign _4853 = _1587 & _4852;
    assign _4858 = _4853 ? _4857 : _4856;
    assign _4860 = _2480 ? _1199 : _4858;
    assign _308 = _4860;
    always @(posedge _397) begin
        if (_395)
            g_hoff <= _1199;
        else
            g_hoff <= _308;
    end
    assign _1454 = ~ g_hoff;
    assign _1471 = _1454 & _1470;
    assign _1586 = _1471 ? _1585 : _1549;
    assign _759 = g_mode == _2870;
    assign _1449 = _1420 | _759;
    assign _1448 = _1440 & _1444;
    assign _1450 = _1448 & _1449;
    assign _1587 = _1450 & _1586;
    assign _1606 = _1587 & _1605;
    assign _1608 = _1606 & _1607;
    assign _1651 = _1608 ? _1650 : _1632;
    assign _310 = host_lane1_code;
    assign _1444 = _310 == _1348;
    assign _1445 = ~ _1444;
    assign _1442 = g_mode == _1347;
    assign _1446 = _1442 | _1445;
    assign _1439 = ~ _314;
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
    assign _312 = host_lane1_data_pin;
    always @* begin
        case (_312)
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
    assign _1438 = _316 & _1437;
    assign _1440 = _1438 & _1439;
    assign _1447 = _1440 & _1446;
    assign _1654 = _1447 ? _1653 : _1651;
    assign _314 = host_lane1_clk_pin_en;
    assign _1675 = _314 ? _1674 : _1654;
    assign _316 = host_lane1_dir;
    assign _1421 = _1420 & _316;
    assign _1676 = _1421 & _1675;
    assign _4922 = _1676 ? _4921 : _4870;
    assign _1717 = _369 == _2762;
    assign _4924 = _1717 ? _3494 : _4922;
    assign _4628 = _369 == _2761;
    assign _4931 = _4628 ? _4930 : _4924;
    assign _2480 = _369 == _2763;
    assign _4938 = _2480 ? _4937 : _4931;
    assign _2477 = _369 == _2457;
    assign _2478 = _2477 | _404;
    assign _4940 = _2478 ? _3494 : _4938;
    assign _317 = _4940;
    always @(posedge _397) begin
        if (_395)
            g_mode <= _3494;
        else
            g_mode <= _317;
    end
    assign _1420 = g_mode == _1348;
    assign _1723 = _1420 | _1722;
    assign _1725 = _1723 & _1724;
    assign _1734 = _1725 & _1733;
    assign _2702 = _1734 & _2701;
    assign _2708 = _2702 & _2707;
    assign _2712 = _2708 & _2711;
    assign _2693 = ~ _368;
    assign _2694 = _354 & _2693;
    assign _2695 = ~ _2694;
    assign _2696 = _2692 & _2695;
    assign _2713 = _2696 | _2712;
    assign _2678 = _2674 == _1348;
    assign _2676 = _2674 == _1347;
    assign _2679 = _2676 | _2678;
    assign _4941 = _2599 & _2679;
    assign _4942 = _4941 | _2713;
    assign _318 = _4942;
    assign _4944 = _318 & _4943;
    assign _4947 = _4944 ? _4946 : _3997;
    assign _319 = _4947;
    always @(posedge _397) begin
        if (_395)
            _3997 <= _2881;
        else
            _3997 <= _319;
    end
    always @* begin
        case (_3997)
        0:
            _4199 <= _4012;
        1:
            _4199 <= _4018;
        2:
            _4199 <= _4024;
        3:
            _4199 <= _4030;
        4:
            _4199 <= _4036;
        5:
            _4199 <= _4042;
        6:
            _4199 <= _4048;
        7:
            _4199 <= _4054;
        8:
            _4199 <= _4060;
        9:
            _4199 <= _4066;
        10:
            _4199 <= _4072;
        11:
            _4199 <= _4078;
        12:
            _4199 <= _4084;
        13:
            _4199 <= _4090;
        14:
            _4199 <= _4096;
        15:
            _4199 <= _4102;
        16:
            _4199 <= _4108;
        17:
            _4199 <= _4114;
        18:
            _4199 <= _4120;
        19:
            _4199 <= _4126;
        20:
            _4199 <= _4132;
        21:
            _4199 <= _4138;
        22:
            _4199 <= _4144;
        23:
            _4199 <= _4150;
        24:
            _4199 <= _4156;
        25:
            _4199 <= _4162;
        26:
            _4199 <= _4168;
        27:
            _4199 <= _4174;
        28:
            _4199 <= _4180;
        29:
            _4199 <= _4186;
        30:
            _4199 <= _4192;
        default:
            _4199 <= _4198;
        endcase
    end
    assign _3993 = ~ _368;
    assign _3994 = _354 & _3993;
    assign _4200 = _3994 ? _194 : _4199;
    assign _320 = _2336;
    assign _2689 = ~ _320;
    assign _2687 = ~ _368;
    assign _2688 = _354 & _2687;
    assign _2690 = _2688 ? _2689 : _731;
    assign _4202 = _2690 ? _1354 : _4200;
    assign _2223 = g_byte_0[7:1];
    assign _2224 = { _2221,
                     _2223 };
    assign _2203 = g_byte_0[6:0];
    assign _2222 = { _2203,
                     _2221 };
    assign _2225 = _323 ? _2224 : _2222;
    assign _4952 = _2120 ? _2225 : _4951;
    assign _4953 = _2111 ? _4952 : _4951;
    assign _4954 = _2096 ? _4953 : _4951;
    assign _4955 = _2468 ? _4951 : _4954;
    assign _4948 = g_data_left_0 ? _4203 : g_byte_0;
    assign _4949 = _2095 ? g_byte_0 : _4948;
    assign _4950 = _2153 ? _4949 : g_byte_0;
    assign _4951 = _2145 ? _4950 : g_byte_0;
    assign _4956 = _2087 ? _4955 : _4951;
    assign _321 = _4956;
    always @(posedge _397) begin
        if (_395)
            g_byte_0 <= _1356;
        else
            g_byte_0 <= _321;
    end
    assign _4203 = _2685 ? _4202 : g_byte_0;
    assign _4204 = _4203[0:0];
    assign _4212 = { _4204,
                     _4205,
                     _4206,
                     _4207,
                     _4208,
                     _4209,
                     _4210,
                     _4211 };
    assign _323 = host_lane0_lsb_first;
    assign _4213 = _323 ? _4203 : _4212;
    assign _4214 = _4213[0:0];
    assign _4964 = g_bitpos_0 + _2469;
    assign _4965 = _2120 ? _4964 : _4962;
    assign _4966 = _2111 ? _4965 : _4962;
    assign _4967 = _2096 ? _4966 : _4962;
    assign _4968 = _2468 ? _4962 : _4967;
    assign _4958 = g_bitpos_0 + _2469;
    assign _4959 = g_data_left_0 ? _4958 : g_bitpos_0;
    assign _4960 = _2095 ? g_bitpos_0 : _4959;
    assign _4961 = _2153 ? _4960 : g_bitpos_0;
    assign _4962 = _2145 ? _4961 : g_bitpos_0;
    assign _4969 = _2087 ? _4968 : _4962;
    assign _4971 = _2437 ? _1207 : _4969;
    assign _324 = _4971;
    always @(posedge _397) begin
        if (_395)
            g_bitpos_0 <= _1207;
        else
            g_bitpos_0 <= _324;
    end
    always @* begin
        case (g_bitpos_0)
        0:
            _4222 <= _4214;
        1:
            _4222 <= _4215;
        2:
            _4222 <= _4216;
        3:
            _4222 <= _4217;
        4:
            _4222 <= _4218;
        5:
            _4222 <= _4219;
        6:
            _4222 <= _4220;
        default:
            _4222 <= _4221;
        endcase
    end
    assign _326 = host_lane0_crc_inv;
    assign _328 = host_lane0_init;
    assign _5024 = g_crc_0[30:0];
    assign _5026 = { _5024,
                     _1199 };
    assign _5017 = g_crc_0[31:31];
    assign _5018 = _2221 ^ _5017;
    assign _5020 = _5018 ? _337 : _2901;
    assign _5014 = g_crc_0[30:0];
    assign _5016 = { _5014,
                     _1199 };
    assign _5021 = _5016 ^ _5020;
    assign _330 = host_lane0_len_pos;
    assign _5010 = g_cnt_0[5:0];
    assign _5011 = _5010 < _330;
    assign _5012 = ~ _5011;
    assign _5005 = g_cnt_0[15:6];
    assign _5007 = _5005 == _1211;
    assign _5008 = ~ _5007;
    assign _332 = host_lane0_crc_resid;
    assign _5004 = ~ _332;
    assign _5009 = _5004 | _5008;
    assign _5013 = _5009 | _5012;
    assign _5022 = _5013 ? _5021 : _5003;
    assign _5023 = _2111 ? _5022 : _5003;
    assign _334 = host_lane0_crc_width;
    assign _4981 = g_left_0 - _3869;
    assign _4982 = _3922 ? _4981 : _4979;
    assign _4983 = _2096 ? _4982 : _4979;
    assign _4984 = _2468 ? _4979 : _4983;
    assign _4975 = g_left_0 - _3869;
    assign _4976 = g_data_left_0 ? g_left_0 : _4975;
    assign _4977 = _2095 ? g_left_0 : _4976;
    assign _4978 = _2153 ? _4977 : g_left_0;
    assign _4979 = _2145 ? _4978 : g_left_0;
    assign _4985 = _2087 ? _4984 : _4979;
    assign _4986 = _4973 ? _334 : _4985;
    assign _4988 = _2437 ? _1330 : _4986;
    assign _335 = _4988;
    always @(posedge _397) begin
        if (_395)
            g_left_0 <= _1330;
        else
            g_left_0 <= _335;
    end
    assign _2151 = g_left_0 == _1330;
    assign _2152 = ~ _2151;
    assign _3920 = ~ g_data_left_0;
    assign _3919 = _2087 & _2096;
    assign _3921 = _3919 & _3920;
    assign _3922 = _3921 & _2152;
    assign _5027 = _3922 ? _5026 : _5023;
    assign _2096 = ~ _2095;
    assign _5028 = _2096 ? _5027 : _5003;
    assign _5029 = _2468 ? _5003 : _5028;
    assign _337 = host_lane0_poly;
    assign _4995 = g_crc_0[31:31];
    assign _4996 = _4224 ^ _4995;
    assign _4998 = _4996 ? _337 : _2901;
    assign _4992 = g_crc_0[30:0];
    assign _4994 = { _4992,
                     _1199 };
    assign _4999 = _4994 ^ _4998;
    assign _4989 = g_crc_0[30:0];
    assign _4991 = { _4989,
                     _1199 };
    assign _5000 = g_data_left_0 ? _4999 : _4991;
    assign _5001 = _2095 ? g_crc_0 : _5000;
    assign _5002 = _2153 ? _5001 : g_crc_0;
    assign _5003 = _2145 ? _5002 : g_crc_0;
    assign _5030 = _2087 ? _5029 : _5003;
    assign _5031 = _2437 ? _328 : _5030;
    assign _5033 = _2435 ? _2901 : _5031;
    assign _338 = _5033;
    always @(posedge _397) begin
        if (_395)
            g_crc_0 <= _2901;
        else
            g_crc_0 <= _338;
    end
    assign _3926 = g_crc_0[31:31];
    assign _3927 = _3926 ^ _326;
    assign _4223 = g_data_left_0 ? _4222 : _3927;
    assign _4224 = _2095 ? _2465 : _4223;
    assign _5034 = _2153 ? _4224 : g_last_0;
    assign _5035 = _2145 ? _5034 : g_last_0;
    assign _5037 = _2087 ? _5036 : _5035;
    assign _5039 = _2437 ? _2718 : _5037;
    assign _339 = _5039;
    always @(posedge _397) begin
        if (_395)
            g_last_0 <= vdd;
        else
            g_last_0 <= _339;
    end
    assign _2464 = ~ g_last_0;
    assign _2461 = _346 == _1347;
    assign _2465 = _2461 ? _2464 : gnd;
    assign _5041 = _362 == _1347;
    assign _5042 = _5041 ? _1847 : g_prev_0;
    assign _5043 = _2087 ? _5042 : g_prev_0;
    assign _5045 = _2437 ? _2718 : _5043;
    assign _340 = _5045;
    always @(posedge _397) begin
        if (_395)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _340;
    end
    assign _2220 = _1847 == g_prev_0;
    assign _5046 = _1998 ? _1847 : _2216;
    assign _5047 = _2087 ? _2216 : _5046;
    assign _341 = _5047;
    always @(posedge _397) begin
        if (_395)
            _2216 <= _1199;
        else
            _2216 <= _341;
    end
    assign _2212 = ~ _1998;
    assign _5049 = _1998 ? _2718 : _2210;
    assign _5051 = _2087 ? _1199 : _5049;
    assign _5053 = _2437 ? _1199 : _5051;
    assign _342 = _5053;
    always @(posedge _397) begin
        if (_395)
            _2210 <= _1199;
        else
            _2210 <= _342;
    end
    assign _2206 = ~ _364;
    assign _2207 = _1858 & _2206;
    assign _2211 = _2207 & _2210;
    assign _2213 = _2211 & _2212;
    assign _2217 = _2213 ? _2216 : _1847;
    assign _2205 = _362 == _1347;
    assign _2221 = _2205 ? _2220 : _2217;
    assign _2466 = _2221 == _2465;
    assign _2467 = ~ _2466;
    assign _2468 = _2095 & _2467;
    assign _5064 = _2468 ? _5059 : _5063;
    assign _5055 = g_cnt_0 + _5495;
    assign _5056 = g_data_left_0 ? _5055 : g_cnt_0;
    assign _5057 = _2095 ? g_cnt_0 : _5056;
    assign _5058 = _2153 ? _5057 : g_cnt_0;
    assign _5059 = _2145 ? _5058 : g_cnt_0;
    assign _5065 = _2087 ? _5064 : _5059;
    assign _5067 = _2437 ? _1306 : _5065;
    assign _343 = _5067;
    always @(posedge _397) begin
        if (_395)
            g_cnt_0 <= _1306;
        else
            g_cnt_0 <= _343;
    end
    assign g_data_left_0 = g_cnt_0 < _2109;
    assign _2146 = _2095 | g_data_left_0;
    assign _2153 = _2146 | _2152;
    assign _5084 = _2153 ? _5083 : g_run_0;
    assign _5085 = _2145 ? _5084 : g_run_0;
    assign _5103 = _2087 ? _5102 : _5085;
    assign _5105 = _2437 ? _1207 : _5103;
    assign _344 = _5105;
    always @(posedge _397) begin
        if (_395)
            g_run_0 <= _1207;
        else
            g_run_0 <= _344;
    end
    assign _2094 = g_run_0 == _180;
    assign _346 = host_lane0_stuff;
    assign _2089 = _346 == _3494;
    assign _2090 = ~ _2089;
    assign _2095 = _2090 & _2094;
    assign _2681 = ~ _2095;
    assign _2682 = _2681 & g_data_left_0;
    assign _2685 = _2682 & _2684;
    assign _2083 = ~ _2077;
    assign _2084 = _2080 & _2083;
    always @(posedge _397) begin
        if (_395)
            _2080 <= _1199;
        else
            _2080 <= _2077;
    end
    assign _2081 = ~ _2080;
    assign _2073 = _439[7:7];
    assign _2072 = _439[6:6];
    assign _2071 = _439[5:5];
    assign _2070 = _439[4:4];
    assign _2069 = _439[3:3];
    assign _2068 = _439[2:2];
    assign _2067 = _439[1:1];
    assign _2066 = _439[0:0];
    assign _348 = host_lane0_clk_pin;
    always @* begin
        case (_348)
        0:
            _2074 <= _2066;
        1:
            _2074 <= _2067;
        2:
            _2074 <= _2068;
        3:
            _2074 <= _2069;
        4:
            _2074 <= _2070;
        5:
            _2074 <= _2071;
        6:
            _2074 <= _2072;
        default:
            _2074 <= _2073;
        endcase
    end
    always @(posedge _397) begin
        if (_395)
            _2077 <= _1199;
        else
            _2077 <= _2074;
    end
    assign _2082 = _2077 & _2081;
    assign _350 = host_lane0_clk_edge;
    assign _2085 = _350 ? _2084 : _2082;
    assign _2141 = g_ph_0 == _1306;
    assign _2021 = _2004 < g_ph_0;
    assign _2022 = ~ _2021;
    assign _2020 = g_ph_0 < _2004;
    assign _2023 = _1882 ? _2022 : _2020;
    assign _2024 = _1998 & _2023;
    assign _2025 = _2024 & g_hoff_0;
    assign _2138 = ~ _2025;
    assign _2137 = ~ _2019;
    assign _2139 = _2137 & _2138;
    assign _2142 = _2139 & _2141;
    assign _2143 = _1861 ? vdd : _2142;
    assign _2144 = _364 ? _2085 : _2143;
    assign _2135 = ~ _368;
    assign _2134 = _1834 | _2133;
    assign _2136 = _2134 & _2135;
    assign _2145 = _2136 & _2144;
    assign _2686 = _2145 & _2685;
    assign _2692 = _2686 & _2691;
    assign _5106 = ~ _368;
    assign _5107 = _354 & _5106;
    assign _5108 = _5107 & _2692;
    assign _5112 = _5108 ? _1199 : _5110;
    assign _4787 = _369 == _2469;
    assign _5114 = _4787 ? _1199 : _5112;
    assign _4800 = _369 == _2457;
    assign _4798 = _369 == _2456;
    assign _4801 = _4798 | _4800;
    assign _4802 = _4801 | _404;
    assign _5116 = _4802 ? _1199 : _5114;
    assign _351 = _5116;
    always @(posedge _397) begin
        if (_395)
            _2336 <= _1199;
        else
            _2336 <= _351;
    end
    assign _5118 = _2336 | _5117;
    assign _352 = _5118;
    assign _2130 = ~ _368;
    assign _354 = host_pkt0_en;
    assign _2131 = _354 & _2130;
    assign _2132 = _1856 & _2131;
    assign _2133 = _2132 & _352;
    assign _4252 = _1856 & _1854;
    assign _4251 = _1834 | _745;
    assign _4253 = _4251 | _4252;
    assign _4254 = _4253 | _2133;
    assign _4256 = _4254 & _4255;
    assign _5131 = _4256 ? _5130 : g_ph_0;
    assign _5133 = _2437 ? _1306 : _5131;
    assign _355 = _5133;
    always @(posedge _397) begin
        if (_395)
            g_ph_0 <= _1306;
        else
            g_ph_0 <= _355;
    end
    assign _357 = host_lane0_div_int;
    assign _2000 = _357[15:1];
    assign _2001 = { _1199,
                     _2000 };
    always @(posedge _397) begin
        if (_395)
            _2004 <= _1306;
        else
            _2004 <= _2001;
    end
    assign _2005 = _2004 < g_ph_0;
    assign _2016 = _1882 ? _2015 : _2005;
    assign _5134 = _2016 | _2023;
    assign _5135 = _1998 & _5134;
    assign _5140 = _5135 ? _5139 : _5138;
    assign _5142 = _2437 ? _1199 : _5140;
    assign _358 = _5142;
    always @(posedge _397) begin
        if (_395)
            g_hoff_0 <= _1199;
        else
            g_hoff_0 <= _358;
    end
    assign _1868 = ~ g_hoff_0;
    assign _1882 = _1868 & _1881;
    assign _1997 = _1882 ? _1996 : _1960;
    assign _745 = g_mode_0 == _2870;
    assign _1863 = _1834 | _745;
    assign _1862 = _1854 & _1858;
    assign _1864 = _1862 & _1863;
    assign _1998 = _1864 & _1997;
    assign _2017 = _1998 & _2016;
    assign _2019 = _2017 & _2018;
    assign _2062 = _2019 ? _2061 : _2043;
    assign _1858 = _362 == _1348;
    assign _1859 = ~ _1858;
    assign _1856 = g_mode_0 == _1347;
    assign _1860 = _1856 | _1859;
    assign _1853 = ~ _364;
    always @(posedge _397) begin
        if (_395)
            _1850 <= _1199;
        else
            _1850 <= _1847;
    end
    assign _1843 = _439[7:7];
    assign _1842 = _439[6:6];
    assign _1841 = _439[5:5];
    assign _1840 = _439[4:4];
    assign _1839 = _439[3:3];
    assign _1838 = _439[2:2];
    assign _1837 = _439[1:1];
    assign _1836 = _439[0:0];
    assign _360 = host_lane0_data_pin;
    always @* begin
        case (_360)
        0:
            _1844 <= _1836;
        1:
            _1844 <= _1837;
        2:
            _1844 <= _1838;
        3:
            _1844 <= _1839;
        4:
            _1844 <= _1840;
        5:
            _1844 <= _1841;
        6:
            _1844 <= _1842;
        default:
            _1844 <= _1843;
        endcase
    end
    always @(posedge _397) begin
        if (_395)
            _1847 <= _1199;
        else
            _1847 <= _1844;
    end
    assign _1851 = _1847 ^ _1850;
    assign _1852 = _368 & _1851;
    assign _1854 = _1852 & _1853;
    assign _1861 = _1854 & _1860;
    assign _2065 = _1861 ? _2064 : _2062;
    assign _2086 = _364 ? _2085 : _2065;
    assign _362 = host_lane0_code;
    assign _2444 = _362 == _1348;
    assign _2445 = ~ _2444;
    assign _364 = host_lane0_clk_pin_en;
    assign _2441 = ~ _364;
    assign _366 = host_lane0_readback;
    assign _368 = host_lane0_dir;
    assign _2438 = ~ _368;
    assign _2439 = _1834 & _2438;
    assign _2440 = _2439 & _366;
    assign _2442 = _2440 & _2441;
    assign _2446 = _2442 & _2445;
    assign _2447 = _2446 & _2086;
    assign _2452 = _2447 & _2451;
    assign _5156 = _2452 ? _3494 : _5154;
    assign _5208 = _2087 ? _5207 : _5156;
    assign _2128 = _369 == _2456;
    assign _5210 = _2128 ? _3494 : _5208;
    assign _4973 = _369 == _2767;
    assign _5217 = _4973 ? _5216 : _5210;
    assign _2437 = _369 == _2469;
    assign _5224 = _2437 ? _5223 : _5217;
    assign _3544 = _844[90:88];
    assign _3543 = _838[90:88];
    assign _3542 = _832[90:88];
    assign _3541 = _435[90:88];
    always @* begin
        case (f_winner)
        0:
            _3545 <= _3541;
        1:
            _3545 <= _3542;
        2:
            _3545 <= _3543;
        default:
            _3545 <= _3544;
        endcase
    end
    assign _3537 = _844[87:87];
    assign _3536 = _838[87:87];
    assign _3535 = _832[87:87];
    assign _3534 = _435[87:87];
    always @* begin
        case (f_winner)
        0:
            _3538 <= _3534;
        1:
            _3538 <= _3535;
        2:
            _3538 <= _3536;
        default:
            _3538 <= _3537;
        endcase
    end
    assign _5143 = ~ _3538;
    assign _5144 = _1323 & _5143;
    assign _5146 = _5144 ? _3545 : _1207;
    assign _369 = _5146;
    assign _2434 = _369 == _2457;
    assign _2435 = _2434 | _404;
    assign _5226 = _2435 ? _3494 : _5224;
    assign _370 = _5226;
    always @(posedge _397) begin
        if (_395)
            g_mode_0 <= _3494;
        else
            g_mode_0 <= _370;
    end
    assign _1834 = g_mode_0 == _1348;
    assign _1835 = _1834 & _368;
    assign _2087 = _1835 & _2086;
    assign _2097 = _2087 & _2096;
    assign _2111 = _2097 & g_data_left_0;
    assign _2120 = _2111 & _2119;
    assign _2126 = _2120 & _2125;
    assign _2171 = _2126 | _2170;
    assign _2524 = _2171 & _2523;
    assign _3976 = _2524 | _2563;
    assign _372 = host_rx_to_tx;
    assign _3977 = _372 & _3976;
    assign _373 = _3977;
    assign _4003 = _373 | _4002;
    assign _4005 = _4003 & _4004;
    assign _5227 = _4005 ^ _4944;
    assign _5233 = _5227 ? _5232 : _374;
    always @(posedge _397) begin
        if (_395)
            _5236 <= _1330;
        else
            _5236 <= _5233;
    end
    assign _374 = _5236;
    assign _731 = _374 == _1330;
    assign _5238 = _731 ? _1354 : _4199;
    assign _2673 = _827[28:27];
    assign _2671 = _844[95:94];
    assign _2670 = _838[95:94];
    assign _2669 = _832[95:94];
    assign _2668 = _435[95:94];
    always @* begin
        case (f_winner)
        0:
            _2672 <= _2668;
        1:
            _2672 <= _2669;
        2:
            _2672 <= _2670;
        default:
            _2672 <= _2671;
        endcase
    end
    assign _2674 = _2598 ? _2673 : _2672;
    always @* begin
        case (_2674)
        0:
            _5250 <= _724;
        1:
            _5250 <= _5238;
        2:
            _5250 <= _5247;
        default:
            _5250 <= _5249;
        endcase
    end
    assign _5251 = _2599 ? _5250 : _724;
    assign _375 = _5251;
    always @(posedge _397) begin
        if (_395)
            _724 <= _1356;
        else
            _724 <= _375;
    end
    assign _725 = _724[0:0];
    assign _5262 = 8'b00001000;
    assign _5261 = 8'b00000111;
    assign _5260 = _719 - _2549;
    assign _5257 = _827[30:29];
    assign _844 = _434[511:400];
    assign _5255 = _844[99:98];
    assign _838 = _434[399:288];
    assign _5254 = _838[99:98];
    assign _5253 = _832[99:98];
    assign _5252 = _435[99:98];
    always @* begin
        case (f_winner)
        0:
            _5256 <= _5252;
        1:
            _5256 <= _5253;
        2:
            _5256 <= _5254;
        default:
            _5256 <= _5255;
        endcase
    end
    assign _5258 = _2598 ? _5257 : _5256;
    always @* begin
        case (_5258)
        0:
            _5263 <= _719;
        1:
            _5263 <= _5260;
        2:
            _5263 <= _5261;
        default:
            _5263 <= _5262;
        endcase
    end
    assign _5264 = _2599 ? _5263 : _719;
    assign _376 = _5264;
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
    assign _679 = _675 + _2469;
    assign _5279 = _675 + _2469;
    assign _5275 = _675 == _2761;
    assign _5276 = ~ _5275;
    assign _5273 = _455[0:0];
    assign _5277 = _5273 & _5276;
    assign _5280 = _5277 ? _5279 : _675;
    assign _5270 = _455[0:0];
    assign _5271 = ~ _5270;
    assign _5269 = f_chg_now[0:0];
    assign _5272 = _5269 & _5271;
    assign _5282 = _5272 ? _2469 : _5280;
    assign _5266 = _419 == _1348;
    assign _5268 = _5266 ? _1207 : _675;
    assign _5265 = _419 == _1347;
    assign _5283 = _5265 ? _5282 : _5268;
    assign _377 = _5283;
    always @(posedge _397) begin
        if (_395)
            _675 <= _1207;
        else
            _675 <= _377;
    end
    assign _677 = _675 == _2761;
    assign _680 = _677 ? _675 : _679;
    assign _670 = _455[0:0];
    assign _671 = ~ _670;
    assign _669 = f_chg_now[0:0];
    assign _672 = _669 & _671;
    assign _682 = _672 ? _2469 : _680;
    assign _666 = f_changed_all[0:0];
    assign _667 = f_in_fetch & _666;
    assign _683 = _667 ? _682 : _1207;
    assign _915 = _885[0:0];
    assign _917 = _915 ? _683 : _1207;
    assign _658 = _654 + _2469;
    assign _5298 = _654 + _2469;
    assign _5294 = _654 == _2761;
    assign _5295 = ~ _5294;
    assign _5292 = _455[1:1];
    assign _5296 = _5292 & _5295;
    assign _5299 = _5296 ? _5298 : _654;
    assign _5289 = _455[1:1];
    assign _5290 = ~ _5289;
    assign _5288 = f_chg_now[1:1];
    assign _5291 = _5288 & _5290;
    assign _5301 = _5291 ? _2469 : _5299;
    assign _5285 = _419 == _1348;
    assign _5287 = _5285 ? _1207 : _654;
    assign _5284 = _419 == _1347;
    assign _5302 = _5284 ? _5301 : _5287;
    assign _378 = _5302;
    always @(posedge _397) begin
        if (_395)
            _654 <= _1207;
        else
            _654 <= _378;
    end
    assign _656 = _654 == _2761;
    assign _659 = _656 ? _654 : _658;
    assign _649 = _455[1:1];
    assign _650 = ~ _649;
    assign _648 = f_chg_now[1:1];
    assign _651 = _648 & _650;
    assign _661 = _651 ? _2469 : _659;
    assign _645 = f_changed_all[1:1];
    assign _646 = f_in_fetch & _645;
    assign _662 = _646 ? _661 : _1207;
    assign _912 = _885[1:1];
    assign _914 = _912 ? _662 : _1207;
    assign _918 = _914 < _917;
    assign _919 = _918 ? _917 : _914;
    assign _635 = _631 + _2469;
    assign _5317 = _631 + _2469;
    assign _5313 = _631 == _2761;
    assign _5314 = ~ _5313;
    assign _5311 = _455[2:2];
    assign _5315 = _5311 & _5314;
    assign _5318 = _5315 ? _5317 : _631;
    assign _5308 = _455[2:2];
    assign _5309 = ~ _5308;
    assign _5307 = f_chg_now[2:2];
    assign _5310 = _5307 & _5309;
    assign _5320 = _5310 ? _2469 : _5318;
    assign _5304 = _419 == _1348;
    assign _5306 = _5304 ? _1207 : _631;
    assign _5303 = _419 == _1347;
    assign _5321 = _5303 ? _5320 : _5306;
    assign _379 = _5321;
    always @(posedge _397) begin
        if (_395)
            _631 <= _1207;
        else
            _631 <= _379;
    end
    assign _633 = _631 == _2761;
    assign _636 = _633 ? _631 : _635;
    assign _626 = _455[2:2];
    assign _627 = ~ _626;
    assign _625 = f_chg_now[2:2];
    assign _628 = _625 & _627;
    assign _638 = _628 ? _2469 : _636;
    assign _622 = f_changed_all[2:2];
    assign _623 = f_in_fetch & _622;
    assign _639 = _623 ? _638 : _1207;
    assign _907 = _885[2:2];
    assign _909 = _907 ? _639 : _1207;
    assign _614 = _610 + _2469;
    assign _5336 = _610 + _2469;
    assign _5332 = _610 == _2761;
    assign _5333 = ~ _5332;
    assign _5330 = _455[3:3];
    assign _5334 = _5330 & _5333;
    assign _5337 = _5334 ? _5336 : _610;
    assign _5327 = _455[3:3];
    assign _5328 = ~ _5327;
    assign _5326 = f_chg_now[3:3];
    assign _5329 = _5326 & _5328;
    assign _5339 = _5329 ? _2469 : _5337;
    assign _5323 = _419 == _1348;
    assign _5325 = _5323 ? _1207 : _610;
    assign _5322 = _419 == _1347;
    assign _5340 = _5322 ? _5339 : _5325;
    assign _380 = _5340;
    always @(posedge _397) begin
        if (_395)
            _610 <= _1207;
        else
            _610 <= _380;
    end
    assign _612 = _610 == _2761;
    assign _615 = _612 ? _610 : _614;
    assign _605 = _455[3:3];
    assign _606 = ~ _605;
    assign _604 = f_chg_now[3:3];
    assign _607 = _604 & _606;
    assign _617 = _607 ? _2469 : _615;
    assign _601 = f_changed_all[3:3];
    assign _602 = f_in_fetch & _601;
    assign _618 = _602 ? _617 : _1207;
    assign _904 = _885[3:3];
    assign _906 = _904 ? _618 : _1207;
    assign _910 = _906 < _909;
    assign _911 = _910 ? _909 : _906;
    assign _920 = _911 < _919;
    assign _921 = _920 ? _919 : _911;
    assign _589 = _585 + _2469;
    assign _5355 = _585 + _2469;
    assign _5351 = _585 == _2761;
    assign _5352 = ~ _5351;
    assign _5349 = _455[4:4];
    assign _5353 = _5349 & _5352;
    assign _5356 = _5353 ? _5355 : _585;
    assign _5346 = _455[4:4];
    assign _5347 = ~ _5346;
    assign _5345 = f_chg_now[4:4];
    assign _5348 = _5345 & _5347;
    assign _5358 = _5348 ? _2469 : _5356;
    assign _5342 = _419 == _1348;
    assign _5344 = _5342 ? _1207 : _585;
    assign _5341 = _419 == _1347;
    assign _5359 = _5341 ? _5358 : _5344;
    assign _381 = _5359;
    always @(posedge _397) begin
        if (_395)
            _585 <= _1207;
        else
            _585 <= _381;
    end
    assign _587 = _585 == _2761;
    assign _590 = _587 ? _585 : _589;
    assign _580 = _455[4:4];
    assign _581 = ~ _580;
    assign _579 = f_chg_now[4:4];
    assign _582 = _579 & _581;
    assign _592 = _582 ? _2469 : _590;
    assign _576 = f_changed_all[4:4];
    assign _577 = f_in_fetch & _576;
    assign _593 = _577 ? _592 : _1207;
    assign _897 = _885[4:4];
    assign _899 = _897 ? _593 : _1207;
    assign _568 = _564 + _2469;
    assign _5374 = _564 + _2469;
    assign _5370 = _564 == _2761;
    assign _5371 = ~ _5370;
    assign _5368 = _455[5:5];
    assign _5372 = _5368 & _5371;
    assign _5375 = _5372 ? _5374 : _564;
    assign _5365 = _455[5:5];
    assign _5366 = ~ _5365;
    assign _5364 = f_chg_now[5:5];
    assign _5367 = _5364 & _5366;
    assign _5377 = _5367 ? _2469 : _5375;
    assign _5361 = _419 == _1348;
    assign _5363 = _5361 ? _1207 : _564;
    assign _5360 = _419 == _1347;
    assign _5378 = _5360 ? _5377 : _5363;
    assign _382 = _5378;
    always @(posedge _397) begin
        if (_395)
            _564 <= _1207;
        else
            _564 <= _382;
    end
    assign _566 = _564 == _2761;
    assign _569 = _566 ? _564 : _568;
    assign _559 = _455[5:5];
    assign _560 = ~ _559;
    assign _558 = f_chg_now[5:5];
    assign _561 = _558 & _560;
    assign _571 = _561 ? _2469 : _569;
    assign _555 = f_changed_all[5:5];
    assign _556 = f_in_fetch & _555;
    assign _572 = _556 ? _571 : _1207;
    assign _894 = _885[5:5];
    assign _896 = _894 ? _572 : _1207;
    assign _900 = _896 < _899;
    assign _901 = _900 ? _899 : _896;
    assign _545 = _541 + _2469;
    assign _5393 = _541 + _2469;
    assign _5389 = _541 == _2761;
    assign _5390 = ~ _5389;
    assign _5387 = _455[6:6];
    assign _5391 = _5387 & _5390;
    assign _5394 = _5391 ? _5393 : _541;
    assign _5384 = _455[6:6];
    assign _5385 = ~ _5384;
    assign _5383 = f_chg_now[6:6];
    assign _5386 = _5383 & _5385;
    assign _5396 = _5386 ? _2469 : _5394;
    assign _5380 = _419 == _1348;
    assign _5382 = _5380 ? _1207 : _541;
    assign _5379 = _419 == _1347;
    assign _5397 = _5379 ? _5396 : _5382;
    assign _383 = _5397;
    always @(posedge _397) begin
        if (_395)
            _541 <= _1207;
        else
            _541 <= _383;
    end
    assign _543 = _541 == _2761;
    assign _546 = _543 ? _541 : _545;
    assign _536 = _455[6:6];
    assign _537 = ~ _536;
    assign _535 = f_chg_now[6:6];
    assign _538 = _535 & _537;
    assign _548 = _538 ? _2469 : _546;
    assign _532 = f_changed_all[6:6];
    assign _533 = f_in_fetch & _532;
    assign _549 = _533 ? _548 : _1207;
    assign _889 = _885[6:6];
    assign _891 = _889 ? _549 : _1207;
    assign _524 = _520 + _2469;
    assign _5412 = _520 + _2469;
    assign _5408 = _520 == _2761;
    assign _5409 = ~ _5408;
    assign _5406 = _455[7:7];
    assign _5410 = _5406 & _5409;
    assign _5413 = _5410 ? _5412 : _520;
    assign _5403 = _455[7:7];
    assign _5404 = ~ _5403;
    assign _5402 = f_chg_now[7:7];
    assign _5405 = _5402 & _5404;
    assign _5415 = _5405 ? _2469 : _5413;
    assign _5399 = _419 == _1348;
    assign _5401 = _5399 ? _1207 : _520;
    assign _5398 = _419 == _1347;
    assign _5416 = _5398 ? _5415 : _5401;
    assign _384 = _5416;
    always @(posedge _397) begin
        if (_395)
            _520 <= _1207;
        else
            _520 <= _384;
    end
    assign _522 = _520 == _2761;
    assign _525 = _522 ? _520 : _524;
    assign _515 = _455[7:7];
    assign _516 = ~ _515;
    assign _514 = f_chg_now[7:7];
    assign _517 = _514 & _516;
    assign _527 = _517 ? _2469 : _525;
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
    assign _5419 = f_beat == _2469;
    assign _5420 = _5419 ? _389 : _433;
    assign _5417 = _419 == _1347;
    assign _5421 = _5417 ? _5420 : _433;
    assign _385 = _5421;
    always @(posedge _397) begin
        if (_395)
            _433 <= _423;
        else
            _433 <= _385;
    end
    assign _500 = f_beat == _2469;
    assign _501 = f_in_fetch & _500;
    assign _502 = _501 ? _389 : _433;
    assign _5424 = f_beat == _2456;
    assign _5425 = _5424 ? _389 : _430;
    assign _5422 = _419 == _1347;
    assign _5426 = _5422 ? _5425 : _430;
    assign _386 = _5426;
    always @(posedge _397) begin
        if (_395)
            _430 <= _423;
        else
            _430 <= _386;
    end
    assign _496 = f_beat == _2456;
    assign _497 = f_in_fetch & _496;
    assign _498 = _497 ? _389 : _430;
    assign _5429 = f_beat == _2767;
    assign _5430 = _5429 ? _389 : _427;
    assign _5427 = _419 == _1347;
    assign _5431 = _5427 ? _5430 : _427;
    assign _387 = _5431;
    always @(posedge _397) begin
        if (_395)
            _427 <= _423;
        else
            _427 <= _387;
    end
    assign _492 = f_beat == _2767;
    assign _493 = f_in_fetch & _492;
    assign _494 = _493 ? _389 : _427;
    assign _389 = ram_rec_rdata;
    assign _488 = f_beat == _2457;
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
    assign _5459 = _476 + _5495;
    assign _5455 = _476 == _1196;
    assign _5456 = ~ _5455;
    assign _5457 = _5453 & _5456;
    assign _5460 = _5457 ? _5459 : _476;
    assign _5439 = _5438[2:2];
    assign _5440 = _2599 & _5439;
    assign _5462 = _5440 ? _1306 : _5460;
    assign _5464 = _2796 ? _1306 : _5462;
    assign _390 = _5464;
    always @(posedge _397) begin
        if (_395)
            _476 <= _1306;
        else
            _476 <= _390;
    end
    assign _5476 = _473 + _5495;
    assign _5472 = _473 == _1196;
    assign _5473 = ~ _5472;
    assign _5451 = 9'b111111111;
    assign _5452 = _5444 == _5451;
    assign _5449 = 6'b111111;
    assign _5448 = _5444[5:0];
    assign _5450 = _5448 == _5449;
    assign _5443 = 9'b000000000;
    assign _5465 = 9'b000000001;
    assign _5466 = _5444 + _5465;
    assign _5468 = _2796 ? _5443 : _5466;
    assign _391 = _5468;
    always @(posedge _397) begin
        if (_395)
            _5444 <= _5443;
        else
            _5444 <= _391;
    end
    assign _5445 = _5444[2:0];
    assign _5447 = _5445 == _2761;
    assign _5441 = _827[63:62];
    always @* begin
        case (_5441)
        0:
            _5453 <= vdd;
        1:
            _5453 <= _5447;
        2:
            _5453 <= _5450;
        default:
            _5453 <= _5452;
        endcase
    end
    assign _5474 = _5453 & _5473;
    assign _5477 = _5474 ? _5476 : _473;
    assign _5469 = _5438[1:1];
    assign _5470 = _2599 & _5469;
    assign _5479 = _5470 ? _1306 : _5477;
    assign _5481 = _2796 ? _1306 : _5479;
    assign _392 = _5481;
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
    assign _5483 = _419 == _1348;
    assign _5485 = _5483 ? _1356 : _455;
    assign _5482 = _419 == _1347;
    assign _5486 = _5482 ? f_changed_all : _5485;
    assign _5488 = _2796 ? _1356 : _5486;
    assign _393 = _5488;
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
    assign f_winner = f_fire0 ? _3494 : _1141;
    always @* begin
        case (f_winner)
        0:
            _5436 <= _5432;
        1:
            _5436 <= _5433;
        2:
            _5436 <= _5434;
        default:
            _5436 <= _5435;
        endcase
    end
    assign _5438 = _2598 ? _5437 : _5436;
    assign _5489 = _5438[0:0];
    assign _2597 = f_beat == _2457;
    assign f_in_fetch = _419 == _1347;
    assign _2598 = f_in_fetch & _2597;
    assign _2599 = _2598 | _1323;
    assign _5490 = _2599 & _5489;
    assign _5499 = _5490 ? _1306 : _5497;
    assign _5501 = _2796 ? _1306 : _5499;
    assign _400 = _5501;
    always @(posedge _397) begin
        if (_395)
            _470 <= _1306;
        else
            _470 <= _400;
    end
    assign _2850 = _827[33:32];
    always @* begin
        case (_2850)
        0:
            _2851 <= _470;
        1:
            _2851 <= _473;
        2:
            _2851 <= _476;
        default:
            _2851 <= _476;
        endcase
    end
    assign _2849 = _827[49:34];
    assign _2852 = _2849 < _2851;
    assign _827 = _434[63:0];
    assign _2847 = _827[31:31];
    assign _2845 = ~ _1323;
    assign _2846 = f_in_eval & _2845;
    assign _2848 = _2846 & _2847;
    assign _2853 = _2848 & _2852;
    assign _2858 = _2853 & _2857;
    assign _2866 = _2858 | f_unexp_now;
    assign f_viol_now = _2866 | f_amb_now;
    assign _5507 = f_viol_now ? _5506 : f_beat;
    assign _5510 = _1323 ? _5509 : _5507;
    assign _5503 = _419 == _1348;
    assign _5511 = _5503 ? _5510 : f_beat;
    assign _5502 = _419 == _1347;
    assign _5514 = _5502 ? _5513 : _5511;
    assign _5516 = _2796 ? _1207 : _5514;
    assign _401 = _5516;
    always @(posedge _397) begin
        if (_395)
            f_beat <= _1207;
        else
            f_beat <= _401;
    end
    assign _5519 = f_beat == _2457;
    assign _5520 = _5519 ? _389 : _424;
    assign _5517 = _419 == _1347;
    assign _5521 = _5517 ? _5520 : _424;
    assign _402 = _5521;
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
    assign _5540 = _1323 ? _5539 : _5537;
    assign _5525 = _419 == _2870;
    assign _5527 = _5525 ? _3494 : _419;
    assign _5523 = _419 == _1348;
    assign _5541 = _5523 ? _5540 : _5527;
    assign _5522 = _419 == _1347;
    assign _5544 = _5522 ? _5543 : _5541;
    assign _404 = host_stop;
    assign _5546 = _404 ? _3494 : _5544;
    assign _5548 = _2796 ? _1347 : _5546;
    assign _405 = _5548;
    always @(posedge _397) begin
        if (_395)
            _419 <= _3494;
        else
            _419 <= _405;
    end
    assign _1381 = _419 == _3494;
    assign _407 = host_verify;
    assign _3651 = _407 & _1381;
    assign _3653 = _3651 & _3652;
    assign _5550 = _3653 ? _2718 : f_sweeping;
    assign _5560 = f_sweeping ? _5559 : _5550;
    assign _408 = _5560;
    always @(posedge _397) begin
        if (_395)
            f_sweeping <= _1199;
        else
            f_sweeping <= _408;
    end
    assign _5573 = f_sweeping ? _5572 : _5566;
    assign _409 = _5573;
    always @(posedge _397) begin
        if (_395)
            f_image_valid <= _1199;
        else
            f_image_valid <= _409;
    end
    assign _411 = host_start;
    assign _2795 = _411 & f_image_valid;
    assign _2796 = _2795 & _2746;
    assign _5597 = _2796 ? _1356 : _5595;
    assign _412 = _5597;
    always @(posedge _397) begin
        if (_395)
            f_pout <= _1356;
        else
            f_pout <= _412;
    end
    assign _3576 = f_pout[7:7];
    assign _414 = host_pin_src;
    assign _3572 = _414[23:21];
    always @* begin
        case (_3572)
        0:
            _3583 <= _3576;
        1:
            _3583 <= f_lane0_out;
        2:
            _3583 <= _3577;
        3:
            _3583 <= _3578;
        4:
            _3583 <= _3580;
        5:
            _3583 <= f_lane1_out;
        6:
            _3583 <= _3581;
        default:
            _3583 <= _3582;
        endcase
    end
    assign _3647 = { _3583,
                     _3592,
                     _3601,
                     _3610,
                     _3619,
                     _3628,
                     _3637,
                     _3646 };
    assign _5599 = _3647 & _5598;
    assign pins_out = _5599;
    assign pins_oe = _3650;
    assign st_running = _3507;
    assign st_in_entry = f_in_fetch;
    assign st_cur_loc = _1331;
    assign st_accepting = _3506;
    assign st_taken = _3504;
    assign st_taken_edge = _3501;
    assign st_viol = _3498;
    assign st_viol_kind = _3495;
    assign st_timestamp = ts_reg;
    assign st_tx_full = _2526;
    assign st_tx_empty = _731;
    assign st_rx_data = _3490;
    assign st_rx_empty = _3281;
    assign st_vlog_data = _3279;
    assign st_vlog_empty = _2894;
    assign st_cov_rdata = _2902;
    assign st_irq = _2898;
    assign st_halted_viol = _2831;
    assign st_rx_overflow = _2824;
    assign st_vlog_overflow = _2806;
    assign st_cov_overrun = _2799;
    assign st_host_err = _2780;
    assign st_host_err_cause = _2785;
    assign st_lane_active = _2725;
    assign st_image_valid = f_image_valid;
    assign st_verify_busy = f_sweeping;
    assign st_tx_collision = _2717;
    assign st_drops = _2667;
    assign st_lane_status = _2521;
    assign st_pkt_busy = _248;
    assign st_pkt_rdata = _2411;
    assign st_pkt_cnt = _2405;
    assign st_spec_locs = _1404;
    assign ram_rec_addr = _2404;
    assign ram_rec_re = _2387;
    assign ram_rec_we = _2321;
    assign ram_rec_wdata = _2320;
    assign ram_cov_addr = _1400;
    assign ram_cov_re = _1395;
    assign ram_cov_we = _1392;
    assign ram_cov_wdata = _1379;

endmodule
