module spex_sim_top (
    host_drop_clear,
    host_lane_we,
    host_cov_re,
    host_err_clear,
    host_irq_ack,
    host_tx_wm,
    host_tx_wm_en,
    host_rx_wm,
    host_cov_we,
    host_cov_wdata,
    host_cov_addr,
    host_cover_en,
    host_vlog_pop,
    host_open_drain,
    host_crc_expect,
    host_crc_expect_we,
    host_role,
    host_lane1_sync_mask,
    host_lane1_sync,
    host_lane0_sync_mask,
    host_lane0_sync,
    host_match_addr,
    host_rx_pop,
    host_rec_wdata,
    host_pkt_wdata,
    host_start_loc,
    host_recover_loc,
    host_rec_waddr,
    host_pkt_addr,
    host_pkt_we,
    host_pkt_req,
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
    host_pkt1_start,
    host_pkt1_len,
    host_spec_locs,
    host_spec_locs_we,
    host_pkt0_start,
    host_pkt0_len,
    host_tx_data,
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
    host_lane1_div_int,
    host_pkt1_en,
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
    host_lane0_div_int,
    host_lane0_code,
    host_lane0_data_pin,
    host_lane0_clk_pin_en,
    host_lane0_dir,
    host_pkt0_en,
    host_rec_we,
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
    st_spec_locs
);

    input host_drop_clear;
    input [1:0] host_lane_we;
    input host_cov_re;
    input host_err_clear;
    input host_irq_ack;
    input [4:0] host_tx_wm;
    input host_tx_wm_en;
    input [4:0] host_rx_wm;
    input host_cov_we;
    input [31:0] host_cov_wdata;
    input [7:0] host_cov_addr;
    input host_cover_en;
    input host_vlog_pop;
    input [7:0] host_open_drain;
    input [31:0] host_crc_expect;
    input host_crc_expect_we;
    input [1:0] host_role;
    input [15:0] host_lane1_sync_mask;
    input [15:0] host_lane1_sync;
    input [15:0] host_lane0_sync_mask;
    input [15:0] host_lane0_sync;
    input [7:0] host_match_addr;
    input host_rx_pop;
    input [127:0] host_rec_wdata;
    input [7:0] host_pkt_wdata;
    input [5:0] host_start_loc;
    input [5:0] host_recover_loc;
    input [7:0] host_rec_waddr;
    input [11:0] host_pkt_addr;
    input host_pkt_we;
    input host_pkt_req;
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
    input [11:0] host_pkt1_start;
    input [11:0] host_pkt1_len;
    input [6:0] host_spec_locs;
    input host_spec_locs_we;
    input [11:0] host_pkt0_start;
    input [11:0] host_pkt0_len;
    input [7:0] host_tx_data;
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
    input [15:0] host_lane1_div_int;
    input host_pkt1_en;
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
    input [15:0] host_lane0_div_int;
    input [1:0] host_lane0_code;
    input [2:0] host_lane0_data_pin;
    input host_lane0_clk_pin_en;
    input host_lane0_dir;
    input host_pkt0_en;
    input host_rec_we;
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

    wire [23:0] _408;
    wire [7:0] _417;
    wire [7:0] _437;
    wire [7:0] _436;
    wire [7:0] _435;
    wire [7:0] _434;
    wire [7:0] _433;
    wire [7:0] _432;
    wire [7:0] _431;
    wire [7:0] _430;
    wire [7:0] _429;
    wire [7:0] _428;
    wire [7:0] _427;
    wire [7:0] _426;
    wire [7:0] _425;
    wire [7:0] _424;
    wire [7:0] _423;
    wire [7:0] _422;
    wire [3:0] _420;
    wire [3:0] _412;
    wire [3:0] _3;
    reg [3:0] _421;
    reg [7:0] _438;
    wire [7:0] _439;
    wire [7:0] _4;
    reg [7:0] _418;
    wire [2:0] _562;
    wire [2:0] _592;
    wire [2:0] _593;
    wire [2:0] _565;
    wire [2:0] _564;
    wire [2:0] _566;
    wire [2:0] _567;
    wire [2:0] _594;
    wire [2:0] _596;
    wire [2:0] _598;
    wire [2:0] _7;
    reg [2:0] _563;
    wire [7:0] _777;
    wire [2:0] _748;
    wire [2:0] _722;
    wire [2:0] _723;
    wire [2:0] _749;
    wire [2:0] _751;
    wire [2:0] _753;
    wire [2:0] _8;
    reg [2:0] _719;
    wire [7:0] _765;
    wire [15:0] _778;
    wire [7:0] _883;
    wire [7:0] _884;
    wire [7:0] _879;
    wire _880;
    wire _881;
    wire _872;
    wire _869;
    wire _870;
    wire _866;
    wire _863;
    wire _864;
    wire _865;
    wire _867;
    wire _871;
    wire _873;
    wire _862;
    wire _874;
    wire _875;
    wire _882;
    wire [7:0] _885;
    wire [7:0] _887;
    wire [7:0] _10;
    reg [7:0] _878;
    wire [7:0] _998;
    wire _994;
    wire _995;
    wire _986;
    wire _983;
    wire _984;
    wire _980;
    wire _977;
    wire _978;
    wire _979;
    wire _981;
    wire _985;
    wire _987;
    wire _861;
    wire _975;
    wire _976;
    wire _988;
    wire _989;
    wire _996;
    wire [7:0] _999;
    wire [7:0] _1001;
    wire [7:0] _11;
    reg [7:0] _992;
    wire [7:0] _1875;
    wire _1871;
    wire _1872;
    wire _1865;
    wire _1866;
    wire _1873;
    wire [7:0] _1876;
    wire [7:0] _1878;
    wire [7:0] _12;
    reg [7:0] _1869;
    wire [7:0] _1890;
    wire _1886;
    wire _1887;
    wire _1888;
    wire [7:0] _1891;
    wire [7:0] _1893;
    wire [7:0] _13;
    reg [7:0] _1884;
    wire [7:0] _1917;
    wire _1913;
    wire _1914;
    wire _1915;
    wire [7:0] _1918;
    wire _15;
    wire [7:0] _1920;
    wire [7:0] _16;
    reg [7:0] _1911;
    wire [39:0] _1921;
    wire _1970;
    wire _1972;
    wire _1934;
    wire _1968;
    wire _1973;
    wire _1975;
    wire _18;
    reg _1971;
    wire [1:0] _1984;
    wire [2:0] _2057;
    wire [2:0] _2059;
    wire [2:0] _23;
    reg [2:0] _2056;
    wire _2052;
    wire [2:0] _2042;
    wire [2:0] _2038;
    wire [2:0] _2039;
    wire [2:0] _2043;
    wire [2:0] _2034;
    wire [2:0] _2033;
    wire [2:0] _2035;
    wire [2:0] _2032;
    wire [2:0] _2036;
    wire [2:0] _2044;
    wire _2020;
    wire _2016;
    wire _2017;
    wire _2018;
    wire _2019;
    wire _2021;
    wire _2029;
    wire _2011;
    wire _2012;
    wire _2013;
    wire _2003;
    wire _2004;
    wire [1:0] _26;
    wire _2001;
    wire _2002;
    wire _2005;
    wire _2014;
    wire _1997;
    wire _1993;
    wire _1998;
    wire _1991;
    wire _28;
    wire _1990;
    wire _1992;
    wire _1999;
    wire _1988;
    wire _1985;
    wire _1989;
    wire _2000;
    wire _2015;
    wire _2030;
    wire [2:0] _2045;
    wire _2047;
    wire _2048;
    wire _2053;
    wire _2061;
    wire _30;
    wire _2063;
    wire _31;
    reg _2051;
    wire _1906;
    wire _1907;
    wire _1898;
    wire _1908;
    wire _2070;
    wire _2072;
    wire _33;
    reg _2068;
    wire _1881;
    wire _2077;
    wire _2079;
    wire _35;
    reg _2075;
    wire _2167;
    wire f_pkt_drop1;
    wire _37;
    wire _2179;
    wire f_pkt_drop0;
    wire _38;
    wire _2186;
    wire _2184;
    wire _1863;
    wire _1856;
    wire _1864;
    wire _973;
    wire _969;
    wire _974;
    wire _2181;
    wire _39;
    wire _2182;
    wire _2183;
    wire _2185;
    wire _2187;
    wire _2192;
    wire _2194;
    wire _40;
    reg _2190;
    wire _2198;
    wire _2199;
    wire _2204;
    wire _44;
    wire _2206;
    wire _2208;
    wire _45;
    reg _2202;
    wire _2237;
    wire _2239;
    wire _2235;
    wire _2241;
    wire _2242;
    wire _2243;
    wire _2210;
    wire _2244;
    wire _2246;
    wire _46;
    reg _2197;
    wire _2261;
    wire [4:0] _48;
    wire [5:0] _2254;
    wire _2255;
    wire _2256;
    wire _50;
    wire _2257;
    wire [4:0] _2249;
    wire [4:0] _2247;
    wire [4:0] _52;
    wire _2248;
    wire [4:0] _2250;
    wire [5:0] _2251;
    wire _2252;
    wire _2253;
    wire _2258;
    wire _2262;
    wire _2263;
    wire _2264;
    wire _2366;
    wire _2365;
    wire _2367;
    wire [31:0] _2364;
    wire _2358;
    wire _2356;
    wire _2354;
    wire _55;
    wire _2353;
    wire _2355;
    wire _2357;
    wire f_host_cov_we;
    wire _2360;
    wire [11:0] _2347;
    wire _2344;
    wire _2345;
    wire [11:0] _2346;
    wire _2348;
    wire [11:0] _2349;
    wire [11:0] _2350;
    wire [11:0] _2336;
    wire [11:0] _2297;
    wire [11:0] _2294;
    wire [12:0] _2291;
    wire [9:0] _2288;
    wire [12:0] _2289;
    wire [12:0] _2290;
    reg [2:0] _2265;
    wire [2:0] _56;
    reg [2:0] _2285;
    wire [12:0] _2286;
    wire [12:0] _2271;
    wire [12:0] _2270;
    wire [15:0] _2266;
    wire _2269;
    wire [12:0] _2272;
    wire [12:0] _57;
    reg [12:0] _2281;
    wire _2287;
    wire [12:0] _2292;
    wire [12:0] _2278;
    wire _2293;
    wire [11:0] _2296;
    wire [15:0] _2273;
    wire _2274;
    wire _58;
    reg _2277;
    wire [11:0] _2298;
    wire [11:0] _59;
    reg [11:0] _2337;
    wire [11:0] _2301;
    reg [1:0] _2267;
    reg [15:0] _2268;
    wire [15:0] _2299;
    wire _2300;
    wire [11:0] _2303;
    wire [11:0] _60;
    reg [11:0] _2334;
    wire _2338;
    wire _2339;
    wire [11:0] _2340;
    wire [11:0] _2331;
    wire _2341;
    wire [11:0] _2342;
    wire _2330;
    wire [11:0] _2343;
    wire [7:0] _2326;
    wire [1:0] _2321;
    wire [1:0] _2320;
    wire _2305;
    wire _2304;
    wire _2306;
    wire _61;
    reg _2319;
    wire [1:0] _2322;
    wire [6:0] _2316;
    wire [8:0] _2323;
    wire [7:0] _2314;
    wire [8:0] _2315;
    wire [8:0] _2324;
    wire _2325;
    wire [7:0] _2328;
    wire [31:0] _2351;
    wire [31:0] _63;
    wire [31:0] _2352;
    reg [31:0] _2361[0:255];
    wire [7:0] _64;
    reg [7:0] _2312;
    wire [7:0] _1902;
    wire [7:0] _65;
    reg [7:0] _1905;
    wire [7:0] _67;
    wire [7:0] _2309;
    wire _2307;
    wire _69;
    wire _1894;
    wire _2308;
    wire _70;
    reg _1897;
    wire _71;
    reg _1996;
    wire [7:0] _2313;
    wire [31:0] _2362;
    reg [31:0] _2368;
    wire [31:0] _72;
    wire _2369;
    wire _2370;
    wire [31:0] _2372;
    wire _2746;
    wire _2747;
    wire [47:0] _2744;
    reg [47:0] _2748;
    wire _2740;
    wire _2741;
    reg [47:0] _2742;
    wire _2734;
    wire _2735;
    reg [47:0] _2736;
    wire _2728;
    wire _2729;
    reg [47:0] _2730;
    wire _2722;
    wire _2723;
    reg [47:0] _2724;
    wire _2716;
    wire _2717;
    reg [47:0] _2718;
    wire _2710;
    wire _2711;
    reg [47:0] _2712;
    wire [2:0] _2379;
    wire [2:0] _2380;
    wire [2:0] _75;
    reg [2:0] _2377;
    wire _2704;
    wire _2705;
    wire [2:0] _2671;
    wire [28:0] _2388;
    wire [28:0] _2387;
    wire [28:0] _2390;
    wire [28:0] _2391;
    wire [2:0] _2384;
    wire _2386;
    wire [28:0] _2392;
    wire [28:0] _76;
    reg [28:0] ts_hi_m1;
    wire [28:0] _2669;
    wire [2:0] _2410;
    wire _2406;
    wire _2407;
    wire _2404;
    wire _2408;
    wire [2:0] _2411;
    wire _2401;
    wire _2402;
    wire _2399;
    wire _2398;
    wire _2400;
    wire _2403;
    wire [2:0] _2413;
    wire _2394;
    wire [2:0] _2414;
    wire [2:0] _77;
    reg [2:0] _2397;
    wire _2660;
    wire [2:0] _2662;
    wire [2:0] _2431;
    wire _2427;
    wire _2428;
    wire _2425;
    wire _2429;
    wire [2:0] _2432;
    wire _2422;
    wire _2423;
    wire _2420;
    wire _2419;
    wire _2421;
    wire _2424;
    wire [2:0] _2434;
    wire _2415;
    wire [2:0] _2435;
    wire [2:0] _78;
    reg [2:0] _2418;
    wire _2657;
    wire [2:0] _2659;
    wire [2:0] _2663;
    wire [2:0] _2452;
    wire _2448;
    wire _2449;
    wire _2446;
    wire _2450;
    wire [2:0] _2453;
    wire _2443;
    wire _2444;
    wire _2441;
    wire _2440;
    wire _2442;
    wire _2445;
    wire [2:0] _2455;
    wire _2436;
    wire [2:0] _2456;
    wire [2:0] _79;
    reg [2:0] _2439;
    wire _2653;
    wire [2:0] _2655;
    wire [2:0] _2473;
    wire _2469;
    wire _2470;
    wire _2467;
    wire _2471;
    wire [2:0] _2474;
    wire _2464;
    wire _2465;
    wire _2462;
    wire _2461;
    wire _2463;
    wire _2466;
    wire [2:0] _2476;
    wire _2457;
    wire [2:0] _2477;
    wire [2:0] _80;
    reg [2:0] _2460;
    wire _2650;
    wire [2:0] _2652;
    wire [2:0] _2656;
    wire [2:0] _2664;
    wire [2:0] _2494;
    wire _2490;
    wire _2491;
    wire _2488;
    wire _2492;
    wire [2:0] _2495;
    wire _2485;
    wire _2486;
    wire _2483;
    wire _2482;
    wire _2484;
    wire _2487;
    wire [2:0] _2497;
    wire _2478;
    wire [2:0] _2498;
    wire [2:0] _81;
    reg [2:0] _2481;
    wire _2645;
    wire [2:0] _2647;
    wire [2:0] _2515;
    wire _2511;
    wire _2512;
    wire _2509;
    wire _2513;
    wire [2:0] _2516;
    wire _2506;
    wire _2507;
    wire _2504;
    wire _2503;
    wire _2505;
    wire _2508;
    wire [2:0] _2518;
    wire _2499;
    wire [2:0] _2519;
    wire [2:0] _82;
    reg [2:0] _2502;
    wire _2642;
    wire [2:0] _2644;
    wire [2:0] _2648;
    wire [2:0] _2536;
    wire _2532;
    wire _2533;
    wire _2530;
    wire _2534;
    wire [2:0] _2537;
    wire _2527;
    wire _2528;
    wire _2525;
    wire _2524;
    wire _2526;
    wire _2529;
    wire [2:0] _2539;
    wire _2520;
    wire [2:0] _2540;
    wire [2:0] _83;
    reg [2:0] _2523;
    wire _2638;
    wire [2:0] _2640;
    wire [2:0] _2557;
    wire _2553;
    wire _2554;
    wire _2551;
    wire _2555;
    wire [2:0] _2558;
    wire _2548;
    wire _2549;
    wire _2546;
    wire _2545;
    wire _2547;
    wire _2550;
    wire [2:0] _2560;
    wire _2541;
    wire [2:0] _2561;
    wire [2:0] _84;
    reg [2:0] _2544;
    wire _2635;
    wire [2:0] _2637;
    wire [2:0] _2641;
    wire [2:0] _2649;
    wire [2:0] _2665;
    wire _2630;
    wire _2629;
    wire _2631;
    wire _2627;
    wire _2626;
    wire _2628;
    wire _2632;
    wire _2623;
    wire _2622;
    wire _2624;
    wire _2620;
    wire _2619;
    wire _2621;
    wire _2625;
    wire _2633;
    wire [2:0] _2666;
    wire _2608;
    wire _2607;
    wire _2609;
    wire [2:0] _2611;
    wire _2603;
    wire _2602;
    wire _2604;
    wire [2:0] _2606;
    wire _2612;
    wire [2:0] _2613;
    wire _2596;
    wire _2595;
    wire _2597;
    wire [2:0] _2599;
    wire _2591;
    wire _2590;
    wire _2592;
    wire [2:0] _2594;
    wire _2600;
    wire [2:0] _2601;
    wire _2614;
    wire [2:0] _2615;
    wire _2582;
    wire _2581;
    wire _2583;
    wire [2:0] _2585;
    wire _2577;
    wire _2576;
    wire _2578;
    wire [2:0] _2580;
    wire _2586;
    wire [2:0] _2587;
    wire _2570;
    wire _2569;
    wire _2571;
    wire [2:0] _2573;
    wire _2565;
    wire _2564;
    wire _2566;
    wire [2:0] _2568;
    wire _2574;
    wire [2:0] _2575;
    wire _2588;
    wire [2:0] _2589;
    wire _2616;
    wire [2:0] _2617;
    wire [2:0] _2618;
    wire [2:0] _2667;
    wire [2:0] _2562;
    wire _2668;
    wire [28:0] _2670;
    wire [31:0] _2672;
    wire [47:0] _2676;
    reg [47:0] _2679;
    wire [47:0] _85;
    reg [47:0] _2706;
    wire [2:0] _2699;
    wire [3:0] _2688;
    wire [3:0] _2689;
    wire [3:0] _2687;
    wire [3:0] _2690;
    wire [3:0] _1879;
    wire _1880;
    wire _2373;
    reg _2682;
    wire _86;
    wire _2374;
    wire _2685;
    wire [3:0] _2691;
    reg [3:0] _2694;
    wire [3:0] _87;
    wire _2260;
    wire _2683;
    wire _89;
    wire _2684;
    wire [2:0] _2700;
    wire [2:0] _90;
    reg [2:0] _2697;
    reg [47:0] _2749;
    wire [4:0] _2956;
    wire _2957;
    wire _2958;
    reg [7:0] _2959;
    wire [4:0] _2950;
    wire _2951;
    wire _2952;
    reg [7:0] _2953;
    wire [4:0] _2944;
    wire _2945;
    wire _2946;
    reg [7:0] _2947;
    wire [4:0] _2938;
    wire _2939;
    wire _2940;
    reg [7:0] _2941;
    wire [4:0] _2932;
    wire _2933;
    wire _2934;
    reg [7:0] _2935;
    wire [4:0] _2926;
    wire _2927;
    wire _2928;
    reg [7:0] _2929;
    wire [4:0] _2920;
    wire _2921;
    wire _2922;
    reg [7:0] _2923;
    wire [4:0] _2914;
    wire _2915;
    wire _2916;
    reg [7:0] _2917;
    wire [4:0] _2908;
    wire _2909;
    wire _2910;
    reg [7:0] _2911;
    wire [4:0] _2902;
    wire _2903;
    wire _2904;
    reg [7:0] _2905;
    wire [4:0] _2896;
    wire _2897;
    wire _2898;
    reg [7:0] _2899;
    wire [4:0] _2890;
    wire _2891;
    wire _2892;
    reg [7:0] _2893;
    wire [4:0] _2884;
    wire _2885;
    wire _2886;
    reg [7:0] _2887;
    wire [4:0] _2878;
    wire _2879;
    wire _2880;
    reg [7:0] _2881;
    wire [4:0] _2872;
    wire _2873;
    wire _2874;
    reg [7:0] _2875;
    wire [4:0] _2866;
    wire _2867;
    wire _2868;
    reg [7:0] _2869;
    wire [4:0] _2860;
    wire _2861;
    wire _2862;
    reg [7:0] _2863;
    wire [4:0] _2854;
    wire _2855;
    wire _2856;
    reg [7:0] _2857;
    wire [4:0] _2848;
    wire _2849;
    wire _2850;
    reg [7:0] _2851;
    wire [4:0] _2842;
    wire _2843;
    wire _2844;
    reg [7:0] _2845;
    wire [4:0] _2836;
    wire _2837;
    wire _2838;
    reg [7:0] _2839;
    wire [4:0] _2830;
    wire _2831;
    wire _2832;
    reg [7:0] _2833;
    wire [4:0] _2824;
    wire _2825;
    wire _2826;
    reg [7:0] _2827;
    wire [4:0] _2818;
    wire _2819;
    wire _2820;
    reg [7:0] _2821;
    wire [4:0] _2812;
    wire _2813;
    wire _2814;
    reg [7:0] _2815;
    wire [4:0] _2806;
    wire _2807;
    wire _2808;
    reg [7:0] _2809;
    wire [4:0] _2800;
    wire _2801;
    wire _2802;
    reg [7:0] _2803;
    wire [4:0] _2794;
    wire _2795;
    wire _2796;
    reg [7:0] _2797;
    wire [4:0] _2788;
    wire _2789;
    wire _2790;
    reg [7:0] _2791;
    wire [4:0] _2782;
    wire _2783;
    wire _2784;
    reg [7:0] _2785;
    wire _2777;
    wire _2778;
    reg [7:0] _2779;
    wire [4:0] _2758;
    wire [4:0] _2759;
    wire [4:0] _93;
    reg [4:0] _2756;
    wire _2771;
    wire _2772;
    reg [7:0] _2773;
    wire [4:0] _2766;
    wire [4:0] _2767;
    wire [4:0] _94;
    reg [4:0] _2764;
    reg [7:0] _2960;
    wire [31:0] _2961;
    wire [31:0] _2962;
    wire [31:0] _98;
    reg [31:0] ts_reg;
    wire [1:0] _2964;
    wire [1:0] _2673;
    wire [1:0] _2675;
    reg [1:0] _2965;
    reg _2968;
    reg [1:0] _2971;
    reg _2974;
    wire _2975;
    wire _2976;
    wire _2977;
    wire [7:0] _3118;
    wire [7:0] _3119;
    wire [7:0] _2999;
    wire [7:0] _2997;
    wire [7:0] _2996;
    wire [7:0] _2995;
    wire [7:0] _2994;
    reg [7:0] _2998;
    wire [7:0] _3000;
    wire [7:0] _3001;
    wire [7:0] _2992;
    wire [7:0] _2993;
    wire [7:0] _3002;
    wire [7:0] _3036;
    wire [7:0] _3037;
    wire [7:0] _3039;
    wire [7:0] _3041;
    wire [7:0] _108;
    reg [7:0] f_poe;
    wire [7:0] _3120;
    wire [7:0] _111;
    wire [7:0] _5302;
    wire _3115;
    wire _3114;
    wire _3112;
    wire _3113;
    wire _3111;
    wire _3110;
    wire _3109;
    wire [2:0] _3108;
    reg _3116;
    wire _3106;
    wire _3105;
    wire _3103;
    wire _3104;
    wire _3102;
    wire _3101;
    wire _3100;
    wire [2:0] _3099;
    reg _3107;
    wire _3097;
    wire _3096;
    wire _3094;
    wire _3095;
    wire _3093;
    wire _3092;
    wire _3091;
    wire [2:0] _3090;
    reg _3098;
    wire _3088;
    wire _3087;
    wire _3085;
    wire _3086;
    wire _3084;
    wire _3083;
    wire _3082;
    wire [2:0] _3081;
    reg _3089;
    wire _3079;
    wire _3078;
    wire _3076;
    wire _3077;
    wire _3075;
    wire _3074;
    wire _3073;
    wire [2:0] _3072;
    reg _3080;
    wire _3070;
    wire _3069;
    wire _3067;
    wire _3068;
    wire _3066;
    wire _3065;
    wire _3064;
    wire [2:0] _3063;
    reg _3071;
    wire _3061;
    wire _3060;
    wire _3058;
    wire _3059;
    wire _3057;
    wire _3056;
    wire _3055;
    wire [2:0] _3054;
    reg _3062;
    wire _3052;
    wire _3051;
    wire _3049;
    wire _3050;
    wire _3048;
    wire _3047;
    wire [2:0] _5294;
    wire _5291;
    wire [1:0] _5292;
    wire [3:0] _5293;
    wire [6:0] _5295;
    wire [7:0] _5296;
    wire [7:0] _5297;
    wire _3033;
    wire _3032;
    wire _3031;
    wire _3029;
    wire _3030;
    wire _3027;
    wire _3028;
    wire _3024;
    wire _3025;
    wire _3026;
    wire _3021;
    wire _3022;
    wire _3023;
    wire _3018;
    wire _3017;
    wire _3019;
    wire _3016;
    wire _3020;
    wire [7:0] _3034;
    wire _3003;
    wire _3009;
    wire [7:0] _3035;
    wire [7:0] _5289;
    wire [7:0] _5285;
    wire [7:0] _5283;
    wire [7:0] _5282;
    wire [7:0] _5281;
    wire [7:0] _5280;
    reg [7:0] _5284;
    wire [7:0] _5286;
    wire [7:0] _5287;
    wire [7:0] _2990;
    wire [7:0] _2988;
    wire [7:0] _2987;
    wire [7:0] _2986;
    wire [7:0] _2985;
    reg [7:0] _2989;
    wire [7:0] _2991;
    wire [7:0] _5278;
    wire [7:0] _5279;
    wire [7:0] _5288;
    wire [7:0] _5290;
    wire [7:0] _5298;
    wire _2979;
    wire _2980;
    wire _2981;
    wire [7:0] _5299;
    wire [6:0] _2008;
    wire _2009;
    wire [6:0] _2006;
    wire _2007;
    wire _2010;
    wire [31:0] _113;
    wire [31:0] _5271;
    wire [31:0] _3235;
    wire [30:0] _3233;
    wire [31:0] _3234;
    wire [31:0] _3236;
    wire [30:0] _3230;
    wire [31:0] _3231;
    wire [30:0] _3223;
    wire [31:0] _3224;
    wire [31:0] _3226;
    wire [30:0] _3220;
    wire [31:0] _3221;
    wire [30:0] _3213;
    wire [31:0] _3214;
    wire [31:0] _3216;
    wire [30:0] _3210;
    wire [31:0] _3211;
    wire [30:0] _3203;
    wire [31:0] _3204;
    wire [31:0] _3206;
    wire [30:0] _3200;
    wire [31:0] _3201;
    wire [30:0] _3193;
    wire [31:0] _3194;
    wire [31:0] _3196;
    wire [30:0] _3190;
    wire [31:0] _3191;
    wire [30:0] _3183;
    wire [31:0] _3184;
    wire [31:0] _3186;
    wire [30:0] _3180;
    wire [31:0] _3181;
    wire [30:0] _3173;
    wire [31:0] _3174;
    wire [31:0] _3176;
    wire [30:0] _3170;
    wire [31:0] _3171;
    wire [30:0] _3163;
    wire [31:0] _3164;
    wire [31:0] _3166;
    wire [30:0] _3160;
    wire [31:0] _3161;
    wire [7:0] _3154;
    wire [7:0] _3153;
    wire [7:0] _3152;
    wire [7:0] _3151;
    wire [7:0] _3150;
    wire [7:0] _3149;
    wire [7:0] _3148;
    wire [7:0] _3147;
    wire [7:0] _3146;
    wire [7:0] _3145;
    wire [7:0] _3144;
    wire [7:0] _3143;
    wire [7:0] _3142;
    wire [7:0] _3141;
    wire [7:0] _3140;
    wire [7:0] _3139;
    wire [12:0] _3136;
    wire [12:0] _3137;
    wire [3:0] _3138;
    reg [7:0] _3155;
    wire [23:0] _3135;
    wire [31:0] _3156;
    wire _3133;
    wire _3134;
    wire [31:0] _3238;
    wire [31:0] _3128;
    wire [31:0] _3239;
    wire [31:0] _114;
    reg [31:0] _3126;
    wire [31:0] _3157;
    wire _3158;
    wire [31:0] _3167;
    wire _3168;
    wire [31:0] _3177;
    wire _3178;
    wire [31:0] _3187;
    wire _3188;
    wire [31:0] _3197;
    wire _3198;
    wire [31:0] _3207;
    wire _3208;
    wire [31:0] _3217;
    wire _3218;
    wire [31:0] _3227;
    wire _3228;
    wire [31:0] _3237;
    wire [31:0] _5272;
    wire f_sw_match;
    wire _5274;
    wire _5276;
    wire _5265;
    wire _5266;
    wire _5268;
    wire _5270;
    wire f_sw_last;
    wire _5261;
    wire _116;
    wire _5255;
    wire _5256;
    wire _5257;
    wire _5258;
    wire _5263;
    wire _3122;
    wire [1:0] _5247;
    wire [1:0] _5243;
    wire [1:0] _2236;
    wire _5234;
    wire [1:0] _5236;
    wire _5233;
    wire [1:0] _5238;
    wire _5232;
    wire [1:0] _5240;
    wire [1:0] _5241;
    wire [7:0] _1829;
    wire _1831;
    wire _1822;
    wire [15:0] _1817;
    wire _1818;
    wire _1819;
    wire _1816;
    wire _1820;
    wire _1823;
    wire [3:0] _1813;
    wire _1815;
    wire _1824;
    wire _1811;
    wire _1807;
    wire _1808;
    wire _1805;
    wire _1809;
    wire _1812;
    wire _1803;
    reg [2:0] _1797;
    wire [15:0] _1798;
    wire _1799;
    wire _1793;
    wire _1800;
    wire _1791;
    wire _1801;
    wire _1804;
    wire [1:0] _1790;
    reg _1825;
    wire _1789;
    wire _1826;
    wire _1786;
    wire [3:0] _1784;
    reg _1785;
    wire _1787;
    wire [15:0] _1779;
    wire _1781;
    wire [16:0] _1774;
    wire [15:0] _1770;
    wire [16:0] _1771;
    wire [16:0] _1772;
    reg [16:0] _1775;
    wire _1776;
    wire _1777;
    wire [15:0] _1766;
    wire _1768;
    wire _1750;
    wire [2:0] _1752;
    wire _1747;
    wire [2:0] _1749;
    wire _1753;
    wire [2:0] _1754;
    wire _1742;
    wire [2:0] _1744;
    wire _1739;
    wire [2:0] _1741;
    wire _1745;
    wire [2:0] _1746;
    wire _1755;
    wire [2:0] _1756;
    wire _1732;
    wire [2:0] _1734;
    wire _1729;
    wire [2:0] _1731;
    wire _1735;
    wire [2:0] _1736;
    wire _1724;
    wire [2:0] _1726;
    wire [7:0] _1720;
    wire _1721;
    wire [2:0] _1723;
    wire _1727;
    wire [2:0] _1728;
    wire _1737;
    wire [2:0] _1738;
    wire _1757;
    wire [2:0] _1758;
    wire [13:0] _1719;
    wire [16:0] _1759;
    wire [111:0] _1716;
    wire [15:0] _1717;
    wire [16:0] _1718;
    wire [16:0] _1760;
    reg [16:0] _1763;
    wire [16:0] _1715;
    wire _1764;
    wire _1765;
    wire _1769;
    wire _1778;
    wire [1:0] _1711;
    reg [15:0] _1712;
    wire _1714;
    wire _1782;
    wire [7:0] _1705;
    wire _1707;
    wire _1708;
    wire _1704;
    wire _1709;
    wire [7:0] _1698;
    wire [7:0] _1696;
    wire [7:0] _1697;
    wire [7:0] _1699;
    wire _1701;
    wire _1702;
    wire _1710;
    wire _1783;
    wire _1788;
    wire _1827;
    wire _1828;
    wire _1832;
    wire f_fire3;
    wire [7:0] _1380;
    wire _1382;
    wire _1368;
    wire _1364;
    wire _1365;
    wire _1362;
    wire _1366;
    wire _1369;
    wire [3:0] _1359;
    wire _1361;
    wire _1370;
    wire _1357;
    wire _1353;
    wire _1354;
    wire _1351;
    wire _1355;
    wire _1358;
    wire _1349;
    reg [2:0] _1343;
    wire [15:0] _1344;
    wire _1345;
    wire _1339;
    wire _1346;
    wire _1337;
    wire _1347;
    wire _1350;
    wire [1:0] _1336;
    reg _1371;
    wire _1335;
    wire _1372;
    wire _1327;
    wire [3:0] _1303;
    reg _1326;
    wire _1328;
    wire [15:0] _1298;
    wire _1300;
    wire [15:0] _1289;
    wire [16:0] _1290;
    wire [16:0] _1291;
    reg [16:0] _1294;
    wire _1295;
    wire _1296;
    wire [15:0] _1285;
    wire _1287;
    wire _1251;
    wire [2:0] _1271;
    wire _1230;
    wire [2:0] _1250;
    wire _1272;
    wire [2:0] _1273;
    wire _1207;
    wire [2:0] _1227;
    wire _1186;
    wire [2:0] _1206;
    wire _1228;
    wire [2:0] _1229;
    wire _1274;
    wire [2:0] _1275;
    wire _1161;
    wire [2:0] _1181;
    wire _1140;
    wire [2:0] _1160;
    wire _1182;
    wire [2:0] _1183;
    wire _1117;
    wire [2:0] _1137;
    wire [7:0] _1095;
    wire _1096;
    wire [2:0] _1116;
    wire _1138;
    wire [2:0] _1139;
    wire _1184;
    wire [2:0] _1185;
    wire _1276;
    wire [2:0] _1277;
    wire [16:0] _1278;
    wire [111:0] _1091;
    wire [15:0] _1092;
    wire [16:0] _1093;
    wire [16:0] _1279;
    reg [16:0] _1282;
    wire [16:0] _1073;
    wire _1283;
    wire _1284;
    wire _1288;
    wire _1297;
    wire [1:0] _1060;
    reg [15:0] _1070;
    wire _1072;
    wire _1301;
    wire [7:0] _1054;
    wire _1056;
    wire _1057;
    wire _1045;
    wire _1058;
    wire [7:0] _1038;
    wire [7:0] _1036;
    wire [7:0] _1037;
    wire [7:0] _1039;
    wire _1041;
    wire [127:0] _1019;
    wire [2:0] _5217;
    wire [2:0] _5213;
    wire _5208;
    wire [2:0] _5210;
    wire [7:0] _2227;
    wire _2229;
    wire _2230;
    wire _2225;
    wire _2226;
    wire f_unexp_now;
    wire _3243;
    wire _3244;
    wire _3246;
    wire _3247;
    wire _3242;
    wire _3240;
    wire _3248;
    wire _117;
    reg _2222;
    wire _2223;
    wire [15:0] _5199;
    wire [15:0] _5200;
    wire _5196;
    wire _5197;
    wire _5198;
    wire [15:0] _5201;
    wire [2:0] _5141;
    wire [2:0] _5139;
    wire [2:0] _5138;
    wire [2:0] _5137;
    wire [2:0] _5136;
    wire [7:0] _1690;
    wire _1692;
    wire _1683;
    wire _1679;
    wire _1680;
    wire _1677;
    wire _1681;
    wire _1684;
    wire [3:0] _1674;
    wire _1676;
    wire _1685;
    wire _1672;
    wire _1668;
    wire _1669;
    wire _1666;
    wire _1670;
    wire _1673;
    wire _1664;
    reg [2:0] _1658;
    wire [15:0] _1659;
    wire _1660;
    wire _1654;
    wire _1661;
    wire _1652;
    wire _1662;
    wire _1665;
    wire [1:0] _1651;
    reg _1686;
    wire _1650;
    wire _1687;
    wire _1647;
    wire [3:0] _1645;
    reg _1646;
    wire _1648;
    wire [15:0] _1640;
    wire _1642;
    wire [15:0] _1631;
    wire [16:0] _1632;
    wire [16:0] _1633;
    reg [16:0] _1636;
    wire _1637;
    wire _1638;
    wire [15:0] _1627;
    wire _1629;
    wire _1611;
    wire [2:0] _1613;
    wire _1608;
    wire [2:0] _1610;
    wire _1614;
    wire [2:0] _1615;
    wire _1603;
    wire [2:0] _1605;
    wire _1600;
    wire [2:0] _1602;
    wire _1606;
    wire [2:0] _1607;
    wire _1616;
    wire [2:0] _1617;
    wire _1593;
    wire [2:0] _1595;
    wire _1590;
    wire [2:0] _1592;
    wire _1596;
    wire [2:0] _1597;
    wire _1585;
    wire [2:0] _1587;
    wire [7:0] _1581;
    wire _1582;
    wire [2:0] _1584;
    wire _1588;
    wire [2:0] _1589;
    wire _1598;
    wire [2:0] _1599;
    wire _1618;
    wire [2:0] _1619;
    wire [16:0] _1620;
    wire [111:0] _1577;
    wire [15:0] _1578;
    wire [16:0] _1579;
    wire [16:0] _1621;
    reg [16:0] _1624;
    wire [16:0] _1576;
    wire _1625;
    wire _1626;
    wire _1630;
    wire _1639;
    wire [1:0] _1572;
    reg [15:0] _1573;
    wire _1575;
    wire _1643;
    wire [7:0] _1566;
    wire _1568;
    wire _1569;
    wire _1565;
    wire _1570;
    wire [7:0] _1559;
    wire [7:0] _1557;
    wire [7:0] _1558;
    wire [7:0] _1560;
    wire _1562;
    wire _1563;
    wire _1571;
    wire _1644;
    wire _1649;
    wire _1688;
    wire _1689;
    wire _1693;
    wire f_fire2;
    wire [1:0] _1838;
    wire _1415;
    wire [7:0] f_chgmask3;
    wire f_valid3;
    wire [7:0] _1405;
    wire [7:0] f_chgmask2;
    wire f_valid2;
    wire [7:0] _1399;
    wire [7:0] _1393;
    wire [7:0] f_chgmask0;
    wire [7:0] _1387;
    wire [7:0] f_watch;
    wire [7:0] _1388;
    wire [7:0] _1394;
    wire [7:0] _1400;
    wire [7:0] f_relevant;
    wire [7:0] _1407;
    wire _1409;
    wire _1410;
    wire f_amb_now;
    wire _1412;
    wire _1416;
    wire [7:0] _1378;
    wire [7:0] _3253;
    wire [7:0] _3254;
    wire _3250;
    wire [7:0] _3252;
    wire _3249;
    wire [7:0] _3255;
    wire [7:0] _3257;
    wire [7:0] _118;
    reg [7:0] _1377;
    wire [7:0] f_multi_eff;
    wire [7:0] _1551;
    wire _1553;
    wire _1544;
    wire _1540;
    wire _1541;
    wire _1538;
    wire _1542;
    wire _1545;
    wire [3:0] _1535;
    wire _1537;
    wire _1546;
    wire _1533;
    wire _1529;
    wire _1530;
    wire _1527;
    wire _1531;
    wire _1534;
    wire _1525;
    reg [2:0] _1519;
    wire [15:0] _1520;
    wire _1521;
    wire _1515;
    wire _1522;
    wire _1513;
    wire _1523;
    wire _1526;
    wire [1:0] _1512;
    reg _1547;
    wire [1:0] _120;
    wire [1:0] _3258;
    wire [1:0] _121;
    reg [1:0] _1332;
    wire _1334;
    wire _1511;
    wire _1548;
    wire _1508;
    wire _3262;
    wire _3260;
    wire _3263;
    wire _3265;
    wire _3267;
    wire _122;
    reg _764;
    wire [15:0] _3274;
    wire [15:0] _3275;
    wire _3277;
    wire _3268;
    wire _3278;
    wire _3280;
    wire _3281;
    wire _3282;
    wire _3283;
    wire _3285;
    wire _3287;
    wire _123;
    reg _761;
    wire [15:0] _125;
    wire [15:0] _127;
    wire [15:0] _3325;
    wire [15:0] _3326;
    wire [15:0] _3327;
    wire _3329;
    wire _3300;
    wire _3301;
    wire _3303;
    wire _3304;
    wire _3305;
    wire _3306;
    wire _3308;
    wire _128;
    reg g_crc_bad;
    wire _3302;
    wire _3319;
    wire [5:0] _3317;
    wire _3318;
    wire _3320;
    wire _3321;
    wire _3322;
    wire _3323;
    wire _3324;
    wire _3312;
    wire _3310;
    wire _3309;
    wire _3311;
    wire _3313;
    wire _129;
    reg g_resid_chk;
    wire _3330;
    wire _3332;
    wire _3334;
    wire _130;
    reg _758;
    wire _3338;
    wire _3336;
    wire _3339;
    wire _3341;
    wire _3343;
    wire _131;
    reg _776;
    wire [15:0] _3350;
    wire [15:0] _3351;
    wire _3353;
    wire _3344;
    wire _3354;
    wire _3356;
    wire _3357;
    wire _3358;
    wire _3359;
    wire _3361;
    wire _3363;
    wire _132;
    reg _773;
    wire [15:0] _134;
    wire [15:0] _136;
    wire [15:0] _3401;
    wire [15:0] _3402;
    wire [15:0] _3403;
    wire _3405;
    wire _3376;
    wire _3377;
    wire _3379;
    wire _3380;
    wire _3381;
    wire _3382;
    wire _3384;
    wire _137;
    reg g_crc_bad_0;
    wire _3378;
    wire _3395;
    wire _3394;
    wire _3396;
    wire _3397;
    wire _3398;
    wire _3399;
    wire _3400;
    wire _3388;
    wire _3386;
    wire _3385;
    wire _3387;
    wire _3389;
    wire _138;
    reg g_resid_chk_0;
    wire _3406;
    wire _3408;
    wire _3410;
    wire _139;
    reg _770;
    wire [7:0] _141;
    wire [6:0] _1324;
    wire [6:0] _1323;
    wire _1325;
    wire [15:0] _1320;
    wire _3415;
    wire _3414;
    wire _3416;
    wire _3413;
    wire _3417;
    wire _3412;
    wire _3418;
    wire [14:0] _3411;
    wire [15:0] _3419;
    wire [15:0] _142;
    reg [15:0] _1321;
    wire _1322;
    wire [5:0] _857;
    wire [5:0] _3436;
    wire [5:0] _3432;
    wire [5:0] _3430;
    wire [5:0] _3433;
    wire _2751;
    wire _2760;
    wire _144;
    wire _2761;
    wire _2752;
    wire _3426;
    wire _3422;
    wire _3420;
    wire _3421;
    wire _3423;
    wire _3427;
    wire f_rx_push;
    wire _2753;
    wire _3428;
    wire [5:0] _3434;
    reg [5:0] _3437;
    wire [5:0] _146;
    wire _858;
    wire _1316;
    wire [6:0] _3654;
    wire [7:0] _3655;
    wire _3652;
    wire _3651;
    wire _3650;
    wire _3649;
    wire _3648;
    wire _3647;
    wire _3646;
    wire _3645;
    wire [7:0] _3653;
    wire [7:0] _3644;
    reg [7:0] _3656;
    wire [7:0] _3657;
    wire [7:0] _147;
    reg [7:0] _1311;
    wire _1312;
    wire [7:0] _3668;
    wire [7:0] _3667;
    wire [7:0] _3666;
    wire [1:0] _3663;
    wire [1:0] _3661;
    wire [1:0] _3660;
    wire [1:0] _3659;
    wire [1:0] _3658;
    reg [1:0] _3662;
    wire [1:0] _3664;
    reg [7:0] _3669;
    wire [7:0] _3670;
    wire [7:0] _148;
    reg [7:0] _1306;
    wire _1308;
    wire [3:0] _1506;
    reg _1507;
    wire _1509;
    wire [15:0] _1501;
    wire _1503;
    wire [15:0] _1492;
    wire [16:0] _1493;
    wire [16:0] _1494;
    reg [16:0] _1497;
    wire _1498;
    wire _1499;
    wire [15:0] _1488;
    wire _1490;
    wire [2:0] _1266;
    wire [2:0] _3685;
    wire _3681;
    wire _3682;
    wire _3679;
    wire _3683;
    wire [2:0] _3686;
    wire _3676;
    wire _3677;
    wire _3675;
    wire _3678;
    wire [2:0] _3688;
    wire _3672;
    wire [2:0] _3674;
    wire _3671;
    wire [2:0] _3689;
    wire [2:0] _149;
    reg [2:0] _1262;
    wire _1264;
    wire [2:0] _1267;
    wire _1257;
    wire _1258;
    wire _1256;
    wire _1259;
    wire [2:0] _1269;
    wire _1253;
    wire _1254;
    wire [2:0] _1270;
    wire _1472;
    wire [2:0] _1474;
    wire [2:0] _1245;
    wire [2:0] _3704;
    wire _3700;
    wire _3701;
    wire _3698;
    wire _3702;
    wire [2:0] _3705;
    wire _3695;
    wire _3696;
    wire _3694;
    wire _3697;
    wire [2:0] _3707;
    wire _3691;
    wire [2:0] _3693;
    wire _3690;
    wire [2:0] _3708;
    wire [2:0] _150;
    reg [2:0] _1241;
    wire _1243;
    wire [2:0] _1246;
    wire _1236;
    wire _1237;
    wire _1235;
    wire _1238;
    wire [2:0] _1248;
    wire _1232;
    wire _1233;
    wire [2:0] _1249;
    wire _1469;
    wire [2:0] _1471;
    wire _1475;
    wire [2:0] _1476;
    wire [2:0] _1222;
    wire [2:0] _3723;
    wire _3719;
    wire _3720;
    wire _3717;
    wire _3721;
    wire [2:0] _3724;
    wire _3714;
    wire _3715;
    wire _3713;
    wire _3716;
    wire [2:0] _3726;
    wire _3710;
    wire [2:0] _3712;
    wire _3709;
    wire [2:0] _3727;
    wire [2:0] _151;
    reg [2:0] _1218;
    wire _1220;
    wire [2:0] _1223;
    wire _1213;
    wire _1214;
    wire _1212;
    wire _1215;
    wire [2:0] _1225;
    wire _1209;
    wire _1210;
    wire [2:0] _1226;
    wire _1464;
    wire [2:0] _1466;
    wire [2:0] _1201;
    wire [2:0] _3742;
    wire _3738;
    wire _3739;
    wire _3736;
    wire _3740;
    wire [2:0] _3743;
    wire _3733;
    wire _3734;
    wire _3732;
    wire _3735;
    wire [2:0] _3745;
    wire _3729;
    wire [2:0] _3731;
    wire _3728;
    wire [2:0] _3746;
    wire [2:0] _152;
    reg [2:0] _1197;
    wire _1199;
    wire [2:0] _1202;
    wire _1192;
    wire _1193;
    wire _1191;
    wire _1194;
    wire [2:0] _1204;
    wire _1188;
    wire _1189;
    wire [2:0] _1205;
    wire _1461;
    wire [2:0] _1463;
    wire _1467;
    wire [2:0] _1468;
    wire _1477;
    wire [2:0] _1478;
    wire [2:0] _1176;
    wire [2:0] _3761;
    wire _3757;
    wire _3758;
    wire _3755;
    wire _3759;
    wire [2:0] _3762;
    wire _3752;
    wire _3753;
    wire _3751;
    wire _3754;
    wire [2:0] _3764;
    wire _3748;
    wire [2:0] _3750;
    wire _3747;
    wire [2:0] _3765;
    wire [2:0] _153;
    reg [2:0] _1172;
    wire _1174;
    wire [2:0] _1177;
    wire _1167;
    wire _1168;
    wire _1166;
    wire _1169;
    wire [2:0] _1179;
    wire _1163;
    wire _1164;
    wire [2:0] _1180;
    wire _1454;
    wire [2:0] _1456;
    wire [2:0] _1155;
    wire [2:0] _3780;
    wire _3776;
    wire _3777;
    wire _3774;
    wire _3778;
    wire [2:0] _3781;
    wire _3771;
    wire _3772;
    wire _3770;
    wire _3773;
    wire [2:0] _3783;
    wire _3767;
    wire [2:0] _3769;
    wire _3766;
    wire [2:0] _3784;
    wire [2:0] _154;
    reg [2:0] _1151;
    wire _1153;
    wire [2:0] _1156;
    wire _1146;
    wire _1147;
    wire _1145;
    wire _1148;
    wire [2:0] _1158;
    wire _1142;
    wire _1143;
    wire [2:0] _1159;
    wire _1451;
    wire [2:0] _1453;
    wire _1457;
    wire [2:0] _1458;
    wire [2:0] _1132;
    wire [2:0] _3799;
    wire _3795;
    wire _3796;
    wire _3793;
    wire _3797;
    wire [2:0] _3800;
    wire _3790;
    wire _3791;
    wire _3789;
    wire _3792;
    wire [2:0] _3802;
    wire _3786;
    wire [2:0] _3788;
    wire _3785;
    wire [2:0] _3803;
    wire [2:0] _155;
    reg [2:0] _1128;
    wire _1130;
    wire [2:0] _1133;
    wire _1123;
    wire _1124;
    wire _1122;
    wire _1125;
    wire [2:0] _1135;
    wire _1119;
    wire _1120;
    wire [2:0] _1136;
    wire _1446;
    wire [2:0] _1448;
    wire [2:0] _1111;
    wire [2:0] _3818;
    wire _3814;
    wire _3815;
    wire _3812;
    wire _3816;
    wire [2:0] _3819;
    wire _3809;
    wire _3810;
    wire _3808;
    wire _3811;
    wire [2:0] _3821;
    wire _3805;
    wire [2:0] _3807;
    wire _3804;
    wire [2:0] _3822;
    wire [2:0] _156;
    reg [2:0] _1107;
    wire _1109;
    wire [2:0] _1112;
    wire _1102;
    wire _1103;
    wire _1101;
    wire _1104;
    wire [2:0] _1114;
    wire _1098;
    wire _1099;
    wire [2:0] _1115;
    wire [7:0] _1442;
    wire _1443;
    wire [2:0] _1445;
    wire _1449;
    wire [2:0] _1450;
    wire _1459;
    wire [2:0] _1460;
    wire _1479;
    wire [2:0] _1480;
    wire [16:0] _1481;
    wire _3825;
    wire [127:0] _3826;
    wire _3823;
    wire [127:0] _3827;
    wire [127:0] _157;
    reg [127:0] _1029;
    wire _1087;
    wire _1088;
    wire [127:0] _1089;
    wire _3830;
    wire [127:0] _3831;
    wire _3828;
    wire [127:0] _3832;
    wire [127:0] _158;
    reg [127:0] _1026;
    wire _1083;
    wire _1084;
    wire [127:0] _1085;
    wire _3835;
    wire [127:0] _3836;
    wire _3833;
    wire [127:0] _3837;
    wire [127:0] _159;
    reg [127:0] _1023;
    wire _1079;
    wire _1080;
    wire [127:0] _1081;
    wire _5128;
    wire _5129;
    wire [7:0] _5127;
    reg [7:0] _5130[0:255];
    wire [7:0] _5131;
    reg [7:0] _5134;
    wire _5120;
    wire _5121;
    wire [7:0] _5119;
    reg [7:0] _5122[0:255];
    wire [7:0] _5123;
    reg [7:0] _5126;
    wire _5112;
    wire _5113;
    wire [7:0] _5111;
    reg [7:0] _5114[0:255];
    wire [7:0] _5115;
    reg [7:0] _5118;
    wire _5104;
    wire _5105;
    wire [7:0] _5103;
    reg [7:0] _5106[0:255];
    wire [7:0] _5107;
    reg [7:0] _5110;
    wire _5096;
    wire _5097;
    wire [7:0] _5095;
    reg [7:0] _5098[0:255];
    wire [7:0] _5099;
    reg [7:0] _5102;
    wire _5088;
    wire _5089;
    wire [7:0] _5087;
    reg [7:0] _5090[0:255];
    wire [7:0] _5091;
    reg [7:0] _5094;
    wire _5080;
    wire _5081;
    wire [7:0] _5079;
    reg [7:0] _5082[0:255];
    wire [7:0] _5083;
    reg [7:0] _5086;
    wire _5072;
    wire _5073;
    wire [7:0] _5071;
    reg [7:0] _5074[0:255];
    wire [7:0] _5075;
    reg [7:0] _5078;
    wire _5064;
    wire _5065;
    wire [7:0] _5063;
    reg [7:0] _5066[0:255];
    wire [7:0] _5067;
    reg [7:0] _5070;
    wire _5056;
    wire _5057;
    wire [7:0] _5055;
    reg [7:0] _5058[0:255];
    wire [7:0] _5059;
    reg [7:0] _5062;
    wire _5048;
    wire _5049;
    wire [7:0] _5047;
    reg [7:0] _5050[0:255];
    wire [7:0] _5051;
    reg [7:0] _5054;
    wire _5040;
    wire _5041;
    wire [7:0] _5039;
    reg [7:0] _5042[0:255];
    wire [7:0] _5043;
    reg [7:0] _5046;
    wire _5032;
    wire _5033;
    wire [7:0] _5031;
    reg [7:0] _5034[0:255];
    wire [7:0] _5035;
    reg [7:0] _5038;
    wire _5024;
    wire _5025;
    wire [7:0] _5023;
    reg [7:0] _5026[0:255];
    wire [7:0] _5027;
    reg [7:0] _5030;
    wire _5016;
    wire _5017;
    wire [7:0] _5015;
    reg [7:0] _5018[0:255];
    wire [7:0] _5019;
    reg [7:0] _5022;
    wire _5010;
    wire _5011;
    wire _5008;
    wire _5007;
    wire _5009;
    wire _5012;
    wire _5006;
    wire _5013;
    wire _4996;
    wire _4995;
    wire _4994;
    wire _4993;
    wire _4992;
    wire _4991;
    wire _4990;
    wire _4988;
    wire _4989;
    wire _4986;
    wire _4987;
    wire _4984;
    wire _4985;
    wire _4982;
    wire _4983;
    wire _4979;
    wire _4980;
    wire _4981;
    wire _4976;
    wire _4977;
    wire _4978;
    wire _4972;
    wire _4973;
    wire _4974;
    wire _4975;
    wire _4968;
    wire _4969;
    wire _4970;
    wire _4971;
    wire _4964;
    wire _4963;
    wire _4965;
    wire _4962;
    wire _4966;
    wire [3:0] _4960;
    wire _4961;
    wire _4967;
    wire [15:0] _4997;
    wire _4958;
    wire _4959;
    wire [15:0] _4999;
    wire _5000;
    wire _4955;
    wire _4953;
    wire _4952;
    wire _4954;
    wire _4956;
    wire _4957;
    wire _5001;
    wire [127:0] _161;
    wire [7:0] _3850;
    wire [7:0] _162;
    reg [7:0] f_pkt_wd0;
    wire [7:0] _3863;
    wire [7:0] _163;
    reg [7:0] f_pkt_wd1;
    wire [7:0] _165;
    wire [7:0] _3871;
    wire [7:0] _166;
    reg [7:0] _3870;
    wire [7:0] _4944;
    wire [7:0] _4945;
    wire [15:0] _4946;
    wire [31:0] _4947;
    wire [63:0] _4948;
    wire [127:0] _4949;
    wire [127:0] _4950;
    wire [7:0] _4951;
    reg [7:0] _5002[0:255];
    wire [1:0] _4941;
    wire [5:0] _168;
    wire [5:0] _3884;
    wire [5:0] _3883;
    wire [5:0] _3882;
    wire [5:0] _3881;
    reg [5:0] _3885;
    wire _3886;
    wire _3887;
    wire [5:0] _3888;
    wire [5:0] _170;
    wire [5:0] _3875;
    wire [5:0] _171;
    reg [5:0] _3874;
    wire [1:0] f_policy;
    wire _3878;
    wire [5:0] _3879;
    wire [5:0] _3880;
    wire [5:0] _3889;
    wire _3876;
    wire [5:0] _3890;
    wire [5:0] _3891;
    wire [5:0] _172;
    reg [5:0] _1901;
    wire [7:0] _4942;
    wire [12:0] _3895;
    wire [12:0] _3893;
    wire [12:0] _3896;
    wire [12:0] _173;
    reg [12:0] f_sw_cnt;
    wire [7:0] _4939;
    wire [7:0] _175;
    wire [11:0] _4934;
    wire [11:0] _3900;
    wire [11:0] _3901;
    wire [11:0] _176;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _4935;
    wire [11:0] _4931;
    wire [11:0] _3905;
    wire [11:0] _3906;
    wire [11:0] _177;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _4932;
    wire _3866;
    wire [11:0] _179;
    wire [12:0] _2022;
    wire _2025;
    wire _2026;
    wire _181;
    wire _3910;
    wire _182;
    reg _3909;
    wire _3922;
    wire _3923;
    wire _183;
    reg _415;
    wire _3915;
    wire _3916;
    wire _3912;
    wire _3913;
    wire _3911;
    wire _3914;
    wire _3917;
    wire f_pkt_gh;
    wire _3925;
    wire _3927;
    wire _184;
    reg _3920;
    wire _3928;
    wire _185;
    wire _2027;
    wire _2028;
    wire _3864;
    wire _187;
    wire _3865;
    wire _3867;
    wire [11:0] _3929;
    wire [11:0] _188;
    reg [11:0] _411;
    wire [11:0] _4933;
    wire _2110;
    wire _2105;
    wire _4914;
    wire _4915;
    wire _4916;
    wire [1:0] _4919;
    wire _4907;
    wire _4908;
    wire _4909;
    wire _4910;
    wire [1:0] _4912;
    wire [2:0] _4893;
    wire [2:0] _4890;
    wire _4886;
    wire _4884;
    wire _4885;
    wire _4887;
    wire [2:0] _4891;
    wire _4882;
    wire [2:0] _4894;
    wire _4895;
    wire [2:0] _4876;
    wire _4872;
    wire _4870;
    wire _4871;
    wire _4873;
    wire [2:0] _4877;
    wire _4868;
    wire [2:0] _4879;
    wire _4880;
    wire _4896;
    wire _4897;
    wire _4898;
    wire _4864;
    wire _4862;
    wire _4865;
    wire [15:0] _4857;
    wire _4858;
    wire _4855;
    wire _4859;
    wire _4853;
    wire _4854;
    wire _4860;
    wire _4866;
    wire _4899;
    wire [1:0] _4901;
    wire [1:0] _4903;
    wire [1:0] _4849;
    wire _4843;
    wire [1:0] _4845;
    wire [1:0] _4847;
    wire [1:0] _4850;
    wire _3960;
    wire _3961;
    wire _189;
    reg _3932;
    wire _3973;
    wire _3971;
    wire _3972;
    reg _3974;
    wire _3975;
    wire _3976;
    wire _3968;
    wire _3965;
    wire _3962;
    wire _3963;
    wire _3966;
    wire _3967;
    wire _3969;
    wire _3977;
    wire _3979;
    wire _3981;
    wire _3983;
    wire _3985;
    wire _190;
    reg f_lane0_out;
    wire _558;
    wire _559;
    wire _552;
    wire _553;
    wire _549;
    wire _192;
    wire _546;
    wire _547;
    wire _548;
    wire _550;
    wire _554;
    wire _555;
    wire _560;
    wire [1:0] _4852;
    wire _522;
    wire _519;
    wire _512;
    wire _510;
    wire [13:0] _501;
    wire [15:0] _502;
    wire [14:0] _498;
    wire [15:0] _499;
    wire [15:0] _503;
    wire [14:0] _495;
    wire [15:0] _496;
    wire _493;
    wire [15:0] _504;
    reg [15:0] _507;
    wire _508;
    wire [13:0] _485;
    wire [15:0] _486;
    reg [15:0] _489;
    wire _4831;
    wire _4832;
    wire [15:0] _4833;
    wire [15:0] _4835;
    wire [15:0] _4837;
    wire _4016;
    wire [16:0] _4012;
    wire _4013;
    wire [16:0] _4006;
    reg [16:0] _4009;
    wire [16:0] _4001;
    wire [16:0] _4000;
    wire [16:0] _4002;
    reg [16:0] _4005;
    wire [7:0] _194;
    wire [8:0] _4020;
    wire [7:0] _4022;
    wire [7:0] _4023;
    wire [7:0] _4024;
    wire [7:0] _4026;
    wire [7:0] _195;
    reg [7:0] _3994;
    wire [8:0] _4019;
    wire [8:0] _4021;
    wire _4027;
    wire _4028;
    wire _4029;
    wire _4031;
    wire _196;
    reg _3999;
    wire [16:0] _4010;
    wire [16:0] _3996;
    wire _4011;
    wire _4014;
    wire _4017;
    wire _3995;
    wire _4018;
    wire [15:0] _4839;
    wire _3990;
    wire _4829;
    wire _4822;
    wire _1945;
    wire _1938;
    wire [2:0] _198;
    wire [2:0] _4811;
    wire [2:0] _4812;
    wire [2:0] _4807;
    wire _4803;
    wire _4801;
    wire _4802;
    wire _4804;
    wire [2:0] _4808;
    wire _4799;
    wire [2:0] _4813;
    wire [2:0] _4814;
    wire [2:0] _4793;
    wire [2:0] _4794;
    wire [2:0] _4789;
    wire _4785;
    wire _4783;
    wire _4784;
    wire _4786;
    wire [2:0] _4790;
    wire _4781;
    wire [2:0] _4795;
    wire [7:0] _4047;
    wire [7:0] _4048;
    wire [7:0] _199;
    reg [7:0] g_lim;
    wire [15:0] _791;
    wire [15:0] _201;
    wire [14:0] _3348;
    wire [15:0] _3349;
    wire [15:0] _4049;
    wire [15:0] _4050;
    wire [15:0] _4051;
    wire [15:0] _4053;
    wire [15:0] _202;
    reg [15:0] g_sr;
    wire [3:0] _4039;
    wire [3:0] _204;
    wire _4040;
    wire [3:0] _4041;
    wire [7:0] _4043;
    wire [7:0] _4037;
    wire [7:0] _4044;
    wire [15:0] _4045;
    wire _4046;
    wire _4074;
    wire [5:0] _4060;
    wire _4061;
    wire [9:0] _4056;
    wire _4058;
    wire _4054;
    wire _206;
    wire _4055;
    wire _4059;
    wire _4062;
    wire _4064;
    wire _4065;
    wire _4066;
    wire _4067;
    wire _4068;
    wire _4070;
    wire _4072;
    wire _207;
    reg g_len_cap;
    wire _4075;
    wire _4077;
    wire _208;
    reg g_len_known;
    wire [15:0] _792;
    wire [15:0] _4773;
    wire [15:0] _4774;
    wire [15:0] _4775;
    wire _4756;
    wire _3956;
    wire _3955;
    wire _3954;
    wire _3953;
    wire _3952;
    wire _3951;
    wire _3950;
    wire _3946;
    wire _3945;
    wire _3944;
    wire _3943;
    wire _3942;
    wire _3941;
    wire _3940;
    wire [7:0] _4113;
    wire [7:0] _4112;
    wire [7:0] _4111;
    wire [7:0] _4110;
    wire [7:0] _4109;
    wire [7:0] _4108;
    wire [7:0] _4107;
    wire [7:0] _4106;
    wire [7:0] _4105;
    wire [7:0] _4104;
    wire [7:0] _4103;
    wire [7:0] _4102;
    wire [7:0] _4101;
    wire [7:0] _4100;
    wire [7:0] _4099;
    wire [7:0] _4098;
    wire [3:0] _4078;
    wire [3:0] _209;
    reg [3:0] _4097;
    reg [7:0] _4114;
    wire _4087;
    wire _4089;
    wire _4091;
    wire _210;
    reg _2109;
    wire [7:0] _4115;
    wire [7:0] _211;
    reg [7:0] _4094;
    wire [7:0] _212;
    wire _3933;
    wire _3934;
    wire [7:0] _3935;
    wire _213;
    wire _1943;
    wire [5:0] _4662;
    wire [5:0] _4660;
    wire [5:0] _4663;
    wire _860;
    wire _3447;
    wire _3444;
    wire _215;
    wire _3445;
    wire _4656;
    wire _966;
    wire _967;
    wire _960;
    wire [2:0] _954;
    wire _949;
    wire g_tx_bit;
    wire _950;
    wire _951;
    wire _952;
    wire [2:0] _955;
    wire _957;
    wire _958;
    wire _924;
    wire _959;
    wire _961;
    reg _964;
    wire _920;
    wire [5:0] _911;
    wire _912;
    wire _913;
    wire [9:0] _907;
    wire _909;
    wire _910;
    wire _914;
    wire _4644;
    wire _4645;
    wire _4646;
    wire [1:0] _4649;
    wire _4637;
    wire _4638;
    wire _4639;
    wire _4640;
    wire [1:0] _4642;
    wire [2:0] _4623;
    wire [2:0] _4620;
    wire _4616;
    wire _4614;
    wire _4615;
    wire _4617;
    wire [2:0] _4621;
    wire _4612;
    wire [2:0] _4624;
    wire _4625;
    wire [2:0] _4606;
    wire _4602;
    wire _4600;
    wire _4601;
    wire _4603;
    wire [2:0] _4607;
    wire _4598;
    wire [2:0] _4609;
    wire _4610;
    wire _4626;
    wire _4627;
    wire _4628;
    wire _4594;
    wire _4592;
    wire _4595;
    wire [15:0] _4587;
    wire _4588;
    wire _4585;
    wire _4589;
    wire _4583;
    wire _4584;
    wire _4590;
    wire _4596;
    wire _4629;
    wire [1:0] _4631;
    wire [1:0] _4633;
    wire [1:0] _4579;
    wire _4573;
    wire [1:0] _4575;
    wire [1:0] _4577;
    wire [1:0] _4580;
    wire _4146;
    wire _4147;
    wire _216;
    reg _4118;
    wire _4159;
    wire _4157;
    wire _4158;
    reg _4160;
    wire _4161;
    wire _4162;
    wire _4154;
    wire _4151;
    wire _4148;
    wire _4149;
    wire _4152;
    wire _4153;
    wire _4155;
    wire _4163;
    wire _4165;
    wire _4167;
    wire _4169;
    wire _4171;
    wire _217;
    reg f_lane1_out;
    wire _714;
    wire _715;
    wire _678;
    wire _675;
    wire _668;
    wire _666;
    wire [13:0] _657;
    wire [15:0] _658;
    wire [14:0] _654;
    wire [15:0] _655;
    wire [15:0] _659;
    wire [14:0] _651;
    wire [15:0] _652;
    wire _649;
    wire [15:0] _660;
    reg [15:0] _663;
    wire _664;
    wire [13:0] _641;
    wire [15:0] _642;
    reg [15:0] _645;
    wire _4561;
    wire _4562;
    wire [15:0] _4563;
    wire [15:0] _4565;
    wire [15:0] _4567;
    wire _4202;
    wire [16:0] _4198;
    wire _4199;
    wire [16:0] _4192;
    reg [16:0] _4195;
    wire [16:0] _4186;
    wire [16:0] _4188;
    reg [16:0] _4191;
    wire [7:0] _219;
    wire [8:0] _4206;
    wire [7:0] _4208;
    wire [7:0] _4209;
    wire [7:0] _4210;
    wire [7:0] _4212;
    wire [7:0] _220;
    reg [7:0] _4180;
    wire [8:0] _4205;
    wire [8:0] _4207;
    wire _4213;
    wire _4214;
    wire _4215;
    wire _4217;
    wire _221;
    reg _4185;
    wire [16:0] _4196;
    wire [16:0] _4182;
    wire _4197;
    wire _4200;
    wire _4203;
    wire _4181;
    wire _4204;
    wire [15:0] _4569;
    wire _4176;
    wire _4559;
    wire _4552;
    wire _1961;
    wire _1954;
    wire [2:0] _223;
    wire [2:0] _4541;
    wire [2:0] _4542;
    wire [2:0] _4537;
    wire _4533;
    wire _4531;
    wire _4532;
    wire _4534;
    wire [2:0] _4538;
    wire _4529;
    wire [2:0] _4543;
    wire [2:0] _4544;
    wire [2:0] _4523;
    wire [2:0] _4524;
    wire [2:0] _4519;
    wire _4515;
    wire _4513;
    wire _4514;
    wire _4516;
    wire [2:0] _4520;
    wire _4511;
    wire [2:0] _4525;
    wire [7:0] _4233;
    wire [7:0] _4234;
    wire [7:0] _224;
    reg [7:0] g_lim_0;
    wire [15:0] _903;
    wire [15:0] _226;
    wire [14:0] _3272;
    wire [15:0] _3273;
    wire [15:0] _4235;
    wire [15:0] _4236;
    wire [15:0] _4237;
    wire [15:0] _4239;
    wire [15:0] _227;
    reg [15:0] g_sr_0;
    wire [3:0] _4225;
    wire [3:0] _229;
    wire _4226;
    wire [3:0] _4227;
    wire [7:0] _4229;
    wire [5:0] _231;
    wire [7:0] _4223;
    wire [7:0] _4230;
    wire [15:0] _4231;
    wire _4232;
    wire _4260;
    wire [5:0] _4246;
    wire _4247;
    wire [9:0] _4242;
    wire _4244;
    wire _4240;
    wire _233;
    wire _4241;
    wire _4245;
    wire _4248;
    wire _4250;
    wire _4251;
    wire _4252;
    wire _4253;
    wire _4254;
    wire _4256;
    wire _4258;
    wire _234;
    reg g_len_cap_0;
    wire _4261;
    wire _4263;
    wire _235;
    reg g_len_known_0;
    wire [15:0] _904;
    wire [15:0] _4503;
    wire [15:0] _4504;
    wire [15:0] _4505;
    wire _4486;
    wire _4142;
    wire _4141;
    wire _4140;
    wire _4139;
    wire _4138;
    wire _4137;
    wire _4136;
    wire _4132;
    wire _4131;
    wire _4130;
    wire _4129;
    wire _4128;
    wire _4127;
    wire _4126;
    wire [7:0] _4338;
    wire [7:0] _4337;
    wire [7:0] _4336;
    wire [7:0] _4335;
    wire [7:0] _4334;
    wire [7:0] _4333;
    wire [7:0] _4332;
    wire [7:0] _4331;
    wire [7:0] _4330;
    wire [7:0] _4329;
    wire [7:0] _4328;
    wire [7:0] _4327;
    wire [7:0] _4326;
    wire [7:0] _4325;
    wire [7:0] _4324;
    wire [7:0] _4323;
    wire [3:0] _4264;
    wire [3:0] _236;
    reg [3:0] _4322;
    reg [7:0] _4339;
    wire _2155;
    wire _2156;
    wire [12:0] _2150;
    wire [11:0] _238;
    wire [12:0] _2149;
    wire [12:0] f_pkt_addr1;
    wire _2152;
    wire _2153;
    wire [11:0] _240;
    wire [11:0] _4275;
    wire [11:0] _4276;
    wire [11:0] _4273;
    wire _4271;
    wire [11:0] _4274;
    wire _2159;
    wire _2160;
    wire _2163;
    wire _4266;
    wire _4268;
    wire _241;
    reg f_pkt_wv1;
    wire _2085;
    wire _2164;
    wire _2080;
    wire f_pkt_push1;
    wire _2165;
    wire f_pkt_acc1;
    wire [11:0] _4277;
    wire [11:0] _4279;
    wire [11:0] _242;
    reg [11:0] _404;
    wire _2148;
    wire _2154;
    wire _2157;
    wire _2146;
    wire _2141;
    wire _1982;
    wire _4287;
    wire _4289;
    wire _243;
    reg _2135;
    wire _2131;
    wire _2132;
    wire _2136;
    wire _2137;
    wire _2142;
    wire _2147;
    wire f_pkt_tx_req1;
    wire _2161;
    wire _4309;
    wire [6:0] _399;
    wire _4294;
    wire [6:0] _245;
    wire _4292;
    wire _4295;
    wire [6:0] _4297;
    wire _247;
    wire _4290;
    wire [6:0] _4298;
    wire [6:0] _248;
    reg [6:0] _401;
    wire [12:0] _2024;
    wire _2119;
    wire _2120;
    wire [12:0] _2114;
    wire [11:0] _250;
    wire [12:0] _2113;
    wire [12:0] f_pkt_addr0;
    wire _2116;
    wire _2117;
    wire [11:0] _252;
    wire [11:0] _4304;
    wire [11:0] _4301;
    wire _4299;
    wire [11:0] _4302;
    wire [11:0] _4305;
    wire [11:0] _4307;
    wire [11:0] _253;
    reg [11:0] _407;
    wire _2112;
    wire _2118;
    wire _2121;
    wire _2175;
    wire _2171;
    wire _2176;
    wire _2169;
    wire f_pkt_push0;
    wire _2177;
    wire f_pkt_acc0;
    wire _4311;
    wire _254;
    reg f_pkt_wv0;
    wire _2123;
    wire _2127;
    wire _2128;
    wire _2129;
    wire _2094;
    wire _2130;
    wire f_pkt_g1;
    wire _4312;
    wire _4314;
    wire _4316;
    wire _255;
    reg _2145;
    wire [7:0] _4340;
    wire [7:0] _256;
    reg [7:0] _4319;
    wire [7:0] _257;
    wire _3639;
    wire _3640;
    reg [7:0] _3641;
    wire _3633;
    wire _3634;
    reg [7:0] _3635;
    wire _3627;
    wire _3628;
    reg [7:0] _3629;
    wire _3621;
    wire _3622;
    reg [7:0] _3623;
    wire _3615;
    wire _3616;
    reg [7:0] _3617;
    wire _3609;
    wire _3610;
    reg [7:0] _3611;
    wire _3603;
    wire _3604;
    reg [7:0] _3605;
    wire _3597;
    wire _3598;
    reg [7:0] _3599;
    wire _3591;
    wire _3592;
    reg [7:0] _3593;
    wire _3585;
    wire _3586;
    reg [7:0] _3587;
    wire _3579;
    wire _3580;
    reg [7:0] _3581;
    wire _3573;
    wire _3574;
    reg [7:0] _3575;
    wire _3567;
    wire _3568;
    reg [7:0] _3569;
    wire _3561;
    wire _3562;
    reg [7:0] _3563;
    wire _3555;
    wire _3556;
    reg [7:0] _3557;
    wire _3549;
    wire _3550;
    reg [7:0] _3551;
    wire _3543;
    wire _3544;
    reg [7:0] _3545;
    wire _3537;
    wire _3538;
    reg [7:0] _3539;
    wire _3531;
    wire _3532;
    reg [7:0] _3533;
    wire _3525;
    wire _3526;
    reg [7:0] _3527;
    wire _3519;
    wire _3520;
    reg [7:0] _3521;
    wire _3513;
    wire _3514;
    reg [7:0] _3515;
    wire _3507;
    wire _3508;
    reg [7:0] _3509;
    wire _3501;
    wire _3502;
    reg [7:0] _3503;
    wire _3495;
    wire _3496;
    reg [7:0] _3497;
    wire _3489;
    wire _3490;
    reg [7:0] _3491;
    wire _3483;
    wire _3484;
    reg [7:0] _3485;
    wire _3477;
    wire _3478;
    reg [7:0] _3479;
    wire _3471;
    wire _3472;
    reg [7:0] _3473;
    wire _3465;
    wire _3466;
    reg [7:0] _3467;
    wire _3459;
    wire _3460;
    reg [7:0] _3461;
    wire [4:0] _4342;
    wire [4:0] _4343;
    wire [4:0] _258;
    reg [4:0] _3451;
    wire _3453;
    wire _3454;
    wire [7:0] f_pkt_pd0;
    wire _4350;
    wire [7:0] _4351;
    wire [7:0] _4349;
    wire [7:0] _4352;
    wire [7:0] _259;
    reg [7:0] _4348;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _4388;
    wire [7:0] _4360;
    wire [7:0] _4358;
    wire [7:0] _4361;
    wire [7:0] _260;
    reg [7:0] _4357;
    wire [6:0] _4378;
    wire [7:0] _4379;
    wire [6:0] _4376;
    wire _4374;
    wire _4373;
    wire _4372;
    wire _4371;
    wire _4370;
    wire _4369;
    wire _4368;
    wire _4367;
    wire [2:0] _4365;
    wire [2:0] _4364;
    wire [2:0] _4363;
    wire [2:0] _4362;
    reg [2:0] _4366;
    reg _4375;
    wire [7:0] _4377;
    reg [7:0] _4380;
    wire [7:0] _4381;
    wire [7:0] _261;
    reg [7:0] _1315;
    wire _4359;
    wire _4385;
    wire _4353;
    wire _4354;
    wire _4383;
    wire [1:0] _1846;
    wire [1:0] _1845;
    wire [1:0] _1844;
    wire [1:0] _1843;
    reg [1:0] _1847;
    wire [1:0] _1849;
    wire _1851;
    wire _1852;
    reg f_eng_push;
    wire _1861;
    wire _1858;
    wire _1859;
    wire _1857;
    wire _1860;
    wire _1862;
    wire _4386;
    wire _262;
    reg _1004;
    wire [7:0] _4387;
    wire [7:0] _4389;
    wire [7:0] _4390;
    wire [7:0] _263;
    wire [7:0] _264;
    wire [7:0] _266;
    wire [7:0] _3441;
    reg [7:0] _3455;
    wire [4:0] _4396;
    wire _4393;
    wire _1963;
    wire _1964;
    wire _1965;
    wire _1966;
    wire _1947;
    wire _1948;
    wire _1949;
    wire _1950;
    wire _1967;
    wire _1932;
    wire [1:0] _1927;
    wire [1:0] _1925;
    wire [1:0] _1924;
    wire [1:0] _1923;
    wire [1:0] _1922;
    reg [1:0] _1926;
    wire [1:0] _1928;
    wire _1930;
    wire _1933;
    wire _4391;
    wire _4392;
    wire _267;
    wire _4394;
    wire [4:0] _4397;
    wire [4:0] _268;
    reg [4:0] _3440;
    reg [7:0] _3642;
    wire _4119;
    wire _4120;
    wire [7:0] _4121;
    wire _269;
    wire _1959;
    wire _1957;
    wire _1958;
    wire _1960;
    wire [7:0] _4123;
    wire [6:0] _3859;
    wire [7:0] _3860;
    wire [6:0] _3857;
    wire [7:0] _3858;
    wire [7:0] _3861;
    wire [7:0] _4402;
    wire [7:0] _4403;
    wire [7:0] _4404;
    wire [7:0] _4405;
    wire [7:0] _4398;
    wire [7:0] _4399;
    wire [7:0] _4400;
    wire [7:0] _4401;
    wire [7:0] _4406;
    wire [7:0] _270;
    reg [7:0] g_byte;
    wire [7:0] _4124;
    wire _4125;
    wire [7:0] _4133;
    wire _272;
    wire [7:0] _4134;
    wire _4135;
    wire [2:0] _4414;
    wire [2:0] _4415;
    wire [2:0] _4416;
    wire [2:0] _4417;
    wire [2:0] _4418;
    wire [2:0] _4408;
    wire [2:0] _4409;
    wire [2:0] _4410;
    wire [2:0] _4411;
    wire [2:0] _4412;
    wire [2:0] _4419;
    wire [2:0] _4421;
    wire [2:0] _273;
    reg [2:0] g_bitpos;
    reg _4143;
    wire _275;
    wire [31:0] _277;
    wire [30:0] _4474;
    wire [31:0] _4476;
    wire _4467;
    wire _4468;
    wire [31:0] _4470;
    wire [30:0] _4464;
    wire [31:0] _4466;
    wire [31:0] _4471;
    wire [5:0] _279;
    wire [5:0] _4460;
    wire _4461;
    wire _4462;
    wire [9:0] _4455;
    wire _4457;
    wire _4458;
    wire _281;
    wire _4454;
    wire _4459;
    wire _4463;
    wire [31:0] _4472;
    wire [31:0] _4473;
    wire [5:0] _283;
    wire [5:0] _4431;
    wire [5:0] _4432;
    wire [5:0] _4433;
    wire [5:0] _4434;
    wire [5:0] _4425;
    wire [5:0] _4426;
    wire [5:0] _4427;
    wire [5:0] _4428;
    wire [5:0] _4429;
    wire [5:0] _4435;
    wire [5:0] _4436;
    wire [5:0] _4438;
    wire [5:0] _284;
    reg [5:0] g_left;
    wire _945;
    wire _946;
    wire _3292;
    wire _3291;
    wire _3293;
    wire _3294;
    wire [31:0] _4477;
    wire _891;
    wire [31:0] _4478;
    wire [31:0] _4479;
    wire [31:0] _286;
    wire _4445;
    wire _4446;
    wire [31:0] _4448;
    wire [30:0] _4442;
    wire [31:0] _4444;
    wire [31:0] _4449;
    wire [30:0] _4439;
    wire [31:0] _4441;
    wire [31:0] _4450;
    wire [31:0] _4451;
    wire [31:0] _4452;
    wire [31:0] _4453;
    wire [31:0] _4480;
    wire [31:0] _4481;
    wire [31:0] _4483;
    wire [31:0] _287;
    reg [31:0] g_crc;
    wire _3298;
    wire _3299;
    wire _4144;
    wire _4145;
    wire _4484;
    wire _4485;
    wire _4487;
    wire _4489;
    wire _288;
    reg g_last;
    wire _742;
    wire _739;
    wire _743;
    wire _4491;
    wire _4492;
    wire _4493;
    wire _4495;
    wire _289;
    reg g_prev;
    wire _736;
    wire _733;
    wire _737;
    wire _744;
    wire _745;
    wire _746;
    wire [15:0] _4506;
    wire [15:0] _4497;
    wire [15:0] _4498;
    wire [15:0] _4499;
    wire [15:0] _4500;
    wire [15:0] _4501;
    wire [15:0] _4507;
    wire [15:0] _4509;
    wire [15:0] _290;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _940;
    wire _947;
    wire [2:0] _4526;
    wire [2:0] _4527;
    wire [2:0] _4545;
    wire [2:0] _4547;
    wire [2:0] _291;
    reg [2:0] g_run;
    wire _730;
    wire [1:0] _293;
    wire _725;
    wire _726;
    wire _731;
    wire _1951;
    wire _1952;
    wire _1955;
    wire _697;
    wire _698;
    reg _694;
    wire _695;
    wire _687;
    wire _686;
    wire _685;
    wire _684;
    wire _683;
    wire _682;
    wire _681;
    wire _680;
    wire [2:0] _295;
    reg _688;
    reg _691;
    wire _696;
    wire _297;
    wire _699;
    wire [15:0] _299;
    wire [14:0] _670;
    wire [15:0] _671;
    reg [15:0] _674;
    wire _935;
    wire _933;
    wire _936;
    wire _937;
    wire _938;
    wire _930;
    wire _929;
    wire _931;
    wire _939;
    wire _1956;
    wire _1962;
    wire _4548;
    wire _4549;
    wire _4550;
    wire _4554;
    wire _4270;
    wire _4556;
    wire _4283;
    wire _4281;
    wire _4284;
    wire _4285;
    wire _4558;
    wire _300;
    reg _2140;
    wire _4560;
    wire _301;
    wire _925;
    wire _303;
    wire _926;
    wire _927;
    wire _928;
    wire _4173;
    wire _755;
    wire _4172;
    wire _4174;
    wire _4175;
    wire _4177;
    wire [15:0] _4570;
    wire [15:0] _4572;
    wire [15:0] _304;
    reg [15:0] _639;
    wire _646;
    wire _647;
    wire _636;
    wire _648;
    wire _665;
    wire _667;
    wire _676;
    wire _632;
    wire _633;
    wire _630;
    wire _634;
    wire _627;
    reg _624;
    wire _617;
    wire _616;
    wire _615;
    wire _614;
    wire _613;
    wire _612;
    wire _611;
    wire _610;
    wire [2:0] _306;
    reg _618;
    reg _621;
    wire _625;
    wire _626;
    wire _628;
    wire _635;
    wire _679;
    wire _700;
    wire [1:0] _308;
    wire _708;
    wire _709;
    wire _310;
    wire _705;
    wire _312;
    wire _314;
    wire _702;
    wire _703;
    wire _704;
    wire _706;
    wire _710;
    wire _711;
    wire _716;
    wire [1:0] _4582;
    wire [1:0] _4634;
    wire _923;
    wire [1:0] _4636;
    wire _4423;
    wire [1:0] _4643;
    wire _603;
    wire [1:0] _4650;
    wire _600;
    wire _601;
    wire [1:0] _4652;
    wire [1:0] _315;
    reg [1:0] g_mode;
    wire _608;
    wire _609;
    wire _701;
    wire _892;
    wire _906;
    wire _915;
    wire _921;
    wire _965;
    wire _968;
    wire _4344;
    wire _4345;
    wire _4654;
    wire _4657;
    wire _316;
    reg _890;
    wire _971;
    wire _970;
    wire _972;
    wire _854;
    wire _855;
    wire _848;
    wire [2:0] _842;
    wire _837;
    wire g_tx_bit_0;
    wire _838;
    wire _839;
    wire _840;
    wire [2:0] _843;
    wire _845;
    wire _846;
    wire _812;
    wire _847;
    wire _849;
    reg _852;
    wire _808;
    wire _809;
    wire _853;
    wire _856;
    wire _3424;
    wire _318;
    wire _3425;
    wire _319;
    wire _3446;
    wire _3448;
    wire _4658;
    wire [5:0] _4664;
    reg [5:0] _4667;
    wire [5:0] _320;
    wire _1318;
    wire _1941;
    wire _1942;
    wire _1944;
    wire [7:0] _3937;
    wire [6:0] _3846;
    wire [7:0] _3847;
    wire [6:0] _3844;
    wire [7:0] _3845;
    wire [7:0] _3848;
    wire [7:0] _4672;
    wire [7:0] _4673;
    wire [7:0] _4674;
    wire [7:0] _4675;
    wire [7:0] _4668;
    wire [7:0] _4669;
    wire [7:0] _4670;
    wire [7:0] _4671;
    wire [7:0] _4676;
    wire [7:0] _321;
    reg [7:0] g_byte_0;
    wire [7:0] _3938;
    wire _3939;
    wire [7:0] _3947;
    wire _323;
    wire [7:0] _3948;
    wire _3949;
    wire [2:0] _4684;
    wire [5:0] _325;
    wire [5:0] _799;
    wire _800;
    wire _801;
    wire [9:0] _795;
    wire _797;
    wire _798;
    wire _802;
    wire _803;
    wire [2:0] _4685;
    wire [2:0] _4686;
    wire [2:0] _4687;
    wire [2:0] _4688;
    wire [2:0] _4678;
    wire [2:0] _4679;
    wire [2:0] _4680;
    wire [2:0] _4681;
    wire [2:0] _4682;
    wire [2:0] _4689;
    wire [2:0] _4691;
    wire [2:0] _326;
    reg [2:0] g_bitpos_0;
    reg _3957;
    wire _328;
    wire [31:0] _330;
    wire [30:0] _4744;
    wire [31:0] _4746;
    wire _4737;
    wire _4738;
    wire [31:0] _4740;
    wire [30:0] _4734;
    wire [31:0] _4736;
    wire [31:0] _4741;
    wire [5:0] _332;
    wire [5:0] _4730;
    wire _4731;
    wire _4732;
    wire [9:0] _4725;
    wire _4727;
    wire _4728;
    wire _334;
    wire _4724;
    wire _4729;
    wire _4733;
    wire [31:0] _4742;
    wire _780;
    wire _794;
    wire [31:0] _4743;
    wire [5:0] _336;
    wire [5:0] _4701;
    wire [5:0] _4702;
    wire [5:0] _4703;
    wire [5:0] _4704;
    wire [5:0] _4695;
    wire [5:0] _4696;
    wire [5:0] _4697;
    wire [5:0] _4698;
    wire [5:0] _4699;
    wire [5:0] _4705;
    wire [5:0] _4706;
    wire [5:0] _4708;
    wire [5:0] _337;
    reg [5:0] g_left_0;
    wire _833;
    wire _834;
    wire _3368;
    wire _3367;
    wire _3369;
    wire _3370;
    wire [31:0] _4747;
    wire _779;
    wire [31:0] _4748;
    wire [31:0] _4749;
    wire [31:0] _339;
    wire _4715;
    wire _4716;
    wire [31:0] _4718;
    wire [30:0] _4712;
    wire [31:0] _4714;
    wire [31:0] _4719;
    wire [30:0] _4709;
    wire [31:0] _4711;
    wire [31:0] _4720;
    wire [31:0] _4721;
    wire [31:0] _4722;
    wire [31:0] _4723;
    wire [31:0] _4750;
    wire [31:0] _4751;
    wire [31:0] _4753;
    wire [31:0] _340;
    reg [31:0] g_crc_0;
    wire _3374;
    wire _3375;
    wire _3958;
    wire _3959;
    wire _4754;
    wire _4755;
    wire _4757;
    wire _4759;
    wire _341;
    reg g_last_0;
    wire _587;
    wire _583;
    wire _588;
    wire _4761;
    wire _4762;
    wire _4763;
    wire _4765;
    wire _342;
    reg g_prev_0;
    wire _580;
    wire _577;
    wire _581;
    wire _589;
    wire _590;
    wire _591;
    wire [15:0] _4776;
    wire [15:0] _4767;
    wire [15:0] _4768;
    wire [15:0] _4769;
    wire [15:0] _4770;
    wire [15:0] _4771;
    wire [15:0] _4777;
    wire [15:0] _4779;
    wire [15:0] _343;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _828;
    wire _835;
    wire [2:0] _4796;
    wire [2:0] _4797;
    wire [2:0] _4815;
    wire [2:0] _4817;
    wire [2:0] _344;
    reg [2:0] g_run_0;
    wire _574;
    wire [1:0] _346;
    wire _569;
    wire _570;
    wire _575;
    wire _1935;
    wire _1936;
    wire _1939;
    wire _541;
    wire _542;
    reg _538;
    wire _539;
    wire _531;
    wire _530;
    wire _529;
    wire _528;
    wire _527;
    wire _526;
    wire _525;
    wire _524;
    wire [2:0] _348;
    reg _532;
    reg _535;
    wire _540;
    wire _350;
    wire _543;
    wire [15:0] _352;
    wire [14:0] _514;
    wire [15:0] _515;
    reg [15:0] _518;
    wire _823;
    wire _821;
    wire _824;
    wire _825;
    wire _826;
    wire _818;
    wire _817;
    wire _819;
    wire _827;
    wire _1940;
    wire _1946;
    wire _4818;
    wire _4819;
    wire _4820;
    wire _4824;
    wire _4826;
    wire _4828;
    wire _353;
    reg _2104;
    wire _4830;
    wire _354;
    wire _813;
    wire _814;
    wire _815;
    wire _816;
    wire _3987;
    wire _767;
    wire _3986;
    wire _3988;
    wire _3989;
    wire _3991;
    wire [15:0] _4840;
    wire [15:0] _4842;
    wire [15:0] _355;
    reg [15:0] _483;
    wire _490;
    wire _491;
    wire _480;
    wire _492;
    wire _509;
    wire _511;
    wire _520;
    wire [1:0] _357;
    wire _476;
    wire _477;
    wire _478;
    wire _471;
    reg _468;
    wire _461;
    wire _460;
    wire _459;
    wire _458;
    wire _457;
    wire _456;
    wire _455;
    wire _454;
    wire [2:0] _359;
    reg _462;
    reg _465;
    wire _469;
    wire _470;
    wire _472;
    wire _479;
    wire _523;
    wire _361;
    wire _544;
    wire _449;
    wire _450;
    wire _545;
    wire [1:0] _4904;
    wire _811;
    wire [1:0] _4906;
    wire _4693;
    wire [1:0] _4913;
    wire _444;
    wire [1:0] _4920;
    wire _441;
    wire _442;
    wire [1:0] _4922;
    wire [1:0] _362;
    reg [1:0] g_mode_0;
    wire _474;
    wire _1983;
    wire _4086;
    wire _4928;
    wire _4082;
    wire [2:0] _3014;
    wire [2:0] _3013;
    wire [2:0] _3012;
    wire [2:0] _3011;
    reg [2:0] _3015;
    wire [111:0] _1401;
    wire _3007;
    wire [111:0] _1395;
    wire _3006;
    wire _3005;
    wire _3004;
    reg _3008;
    wire _4923;
    wire _4924;
    wire [2:0] _4926;
    wire [2:0] _363;
    wire _4080;
    wire _4083;
    wire _4084;
    wire _4930;
    wire _364;
    reg _2099;
    wire _366;
    wire _2095;
    wire _368;
    wire _2096;
    wire _2100;
    wire _2101;
    wire _2106;
    wire _2111;
    wire f_pkt_tx_req0;
    wire _2173;
    wire _2089;
    wire _2093;
    wire _2172;
    wire f_pkt_g0;
    wire [11:0] _4936;
    wire [7:0] _4937;
    wire _2091;
    wire _370;
    wire _2090;
    wire f_store_we;
    wire [7:0] _4938;
    wire [7:0] _4940;
    wire _2087;
    wire f_fetch_rd;
    wire [7:0] _4943;
    wire [7:0] _5003;
    reg [7:0] _5014;
    wire [127:0] _5135;
    wire [127:0] _371;
    wire _1075;
    wire _1076;
    wire [127:0] _1077;
    wire [511:0] _1090;
    wire [111:0] _1438;
    wire [15:0] _1439;
    wire [16:0] _1440;
    wire [16:0] _1482;
    reg [16:0] _1485;
    wire gnd;
    wire [16:0] _1437;
    wire _1486;
    wire _1487;
    wire _1491;
    wire _1500;
    wire [15:0] _5163;
    wire _5159;
    wire _5160;
    wire _5161;
    wire [15:0] _5164;
    wire _5143;
    wire _5144;
    wire [15:0] _5166;
    wire [15:0] _5168;
    wire [15:0] _372;
    reg [15:0] _1069;
    wire [15:0] _5180;
    wire _5176;
    wire _5177;
    wire [8:0] _5155;
    wire _5156;
    wire [5:0] _5153;
    wire [5:0] _5152;
    wire _5154;
    wire [8:0] _5147;
    wire [8:0] _5169;
    wire [8:0] _5170;
    wire [8:0] _5172;
    wire [8:0] _373;
    reg [8:0] _5148;
    wire [2:0] _5149;
    wire _5151;
    wire [1:0] _5145;
    reg _5157;
    wire _5178;
    wire [15:0] _5181;
    wire _5173;
    wire _5174;
    wire [15:0] _5183;
    wire [15:0] _5185;
    wire [15:0] _374;
    reg [15:0] _1066;
    wire [1:0] _1433;
    reg [15:0] _1434;
    wire _1436;
    wire _1504;
    reg [7:0] _1051;
    wire [7:0] f_chg_now;
    wire _5187;
    wire [7:0] _5189;
    wire _5186;
    wire [7:0] _5190;
    wire [7:0] _5192;
    wire [7:0] _375;
    reg [7:0] _1048;
    wire [7:0] f_changed_all;
    wire [7:0] _1427;
    wire _1429;
    wire _1430;
    wire [7:0] f_chgmask1;
    wire _1426;
    wire _1431;
    wire [7:0] _1420;
    wire [7:0] _1418;
    wire vdd;
    wire _377;
    wire _379;
    wire [7:0] _381;
    reg [7:0] _453;
    reg [7:0] _1035;
    wire [7:0] _1419;
    wire [7:0] _1421;
    wire _1423;
    wire [111:0] _1389;
    wire f_valid1;
    wire _1424;
    wire _1432;
    wire _1505;
    wire _1510;
    wire _1549;
    wire _1550;
    wire _1554;
    wire f_fire1;
    wire [1:0] _1840;
    wire [1:0] f_winner;
    reg [2:0] _5140;
    wire [2:0] _5142;
    wire _5193;
    wire _1014;
    wire f_in_fetch;
    wire _1015;
    wire _1835;
    wire _5194;
    wire [15:0] _5203;
    wire [15:0] _5205;
    wire [15:0] _382;
    reg [15:0] _1063;
    wire [1:0] _2216;
    reg [15:0] _2217;
    wire [15:0] _2215;
    wire _2218;
    wire [63:0] _1384;
    wire _2213;
    wire _2211;
    wire _2212;
    wire _2214;
    wire _2219;
    wire _2224;
    wire _2232;
    wire f_viol_now;
    wire [2:0] _5211;
    wire [2:0] _5214;
    wire _5207;
    wire [2:0] _5215;
    wire _5206;
    wire [2:0] _5218;
    wire [2:0] _5220;
    wire [2:0] _383;
    reg [2:0] f_beat;
    wire _5223;
    wire [127:0] _5224;
    wire _5221;
    wire [127:0] _5225;
    wire [127:0] _384;
    reg [127:0] _1020;
    wire [511:0] _1030;
    wire [111:0] _1031;
    wire f_valid0;
    wire _1042;
    wire _1059;
    wire _1302;
    wire _1329;
    wire _1373;
    wire f_in_eval;
    wire _1374;
    wire _1383;
    wire f_fire0;
    wire _1556;
    wire _1695;
    wire _1834;
    wire [1:0] _5244;
    wire _5229;
    wire [1:0] _5231;
    wire _5227;
    wire [1:0] _5245;
    wire _5226;
    wire [1:0] _5248;
    wire _386;
    wire [1:0] _5250;
    wire [1:0] _5252;
    wire [1:0] _387;
    reg [1:0] _1007;
    wire _1987;
    wire _389;
    wire _3121;
    wire _3123;
    wire _5254;
    wire _5264;
    wire _390;
    reg f_sweeping;
    wire _5277;
    wire _391;
    reg f_image_valid;
    wire _393;
    wire _2064;
    wire _2065;
    wire [7:0] _5301;
    wire [7:0] _394;
    reg [7:0] f_pout;
    wire _3046;
    wire [23:0] _396;
    wire [2:0] _3042;
    reg _3053;
    wire [7:0] _3117;
    wire [7:0] _5303;
    assign _408 = { _404,
                    _407 };
    assign _417 = 8'b00000000;
    assign _437 = _371[127:120];
    assign _436 = _371[119:112];
    assign _435 = _371[111:104];
    assign _434 = _371[103:96];
    assign _433 = _371[95:88];
    assign _432 = _371[87:80];
    assign _431 = _371[79:72];
    assign _430 = _371[71:64];
    assign _429 = _371[63:56];
    assign _428 = _371[55:48];
    assign _427 = _371[47:40];
    assign _426 = _371[39:32];
    assign _425 = _371[31:24];
    assign _424 = _371[23:16];
    assign _423 = _371[15:8];
    assign _422 = _371[7:0];
    assign _420 = 4'b0000;
    assign _412 = _411[3:0];
    assign _3 = _412;
    always @(posedge _379) begin
        if (_377)
            _421 <= _420;
        else
            _421 <= _3;
    end
    always @* begin
        case (_421)
        0:
            _438 <= _422;
        1:
            _438 <= _423;
        2:
            _438 <= _424;
        3:
            _438 <= _425;
        4:
            _438 <= _426;
        5:
            _438 <= _427;
        6:
            _438 <= _428;
        7:
            _438 <= _429;
        8:
            _438 <= _430;
        9:
            _438 <= _431;
        10:
            _438 <= _432;
        11:
            _438 <= _433;
        12:
            _438 <= _434;
        13:
            _438 <= _435;
        14:
            _438 <= _436;
        default:
            _438 <= _437;
        endcase
    end
    assign _439 = _415 ? _438 : _418;
    assign _4 = _439;
    always @(posedge _379) begin
        if (_377)
            _418 <= _417;
        else
            _418 <= _4;
    end
    assign _562 = 3'b000;
    assign _592 = 3'b001;
    assign _593 = _591 ? _592 : _567;
    assign _565 = 3'b100;
    assign _564 = 3'b010;
    assign _566 = f_lane0_out ? _565 : _564;
    assign _567 = _560 ? _566 : _563;
    assign _594 = _545 ? _593 : _567;
    assign _596 = _444 ? _562 : _594;
    assign _598 = _442 ? _562 : _596;
    assign _7 = _598;
    always @(posedge _379) begin
        if (_377)
            _563 <= _562;
        else
            _563 <= _7;
    end
    assign _777 = { _767,
                    _770,
                    _773,
                    _776,
                    gnd,
                    _563 };
    assign _748 = _746 ? _592 : _723;
    assign _722 = f_lane1_out ? _565 : _564;
    assign _723 = _716 ? _722 : _719;
    assign _749 = _701 ? _748 : _723;
    assign _751 = _603 ? _562 : _749;
    assign _753 = _601 ? _562 : _751;
    assign _8 = _753;
    always @(posedge _379) begin
        if (_377)
            _719 <= _562;
        else
            _719 <= _8;
    end
    assign _765 = { _755,
                    _758,
                    _761,
                    _764,
                    gnd,
                    _719 };
    assign _778 = { _765,
                    _777 };
    assign _883 = 8'b00000001;
    assign _884 = _878 + _883;
    assign _879 = 8'b11111111;
    assign _880 = _878 == _879;
    assign _881 = ~ _880;
    assign _872 = ~ _809;
    assign _869 = _843 == _562;
    assign _870 = ~ _869;
    assign _866 = _449 | _767;
    assign _863 = ~ _811;
    assign _864 = _442 & _863;
    assign _865 = _864 & _366;
    assign _867 = _865 & _866;
    assign _871 = _867 & _870;
    assign _873 = _871 & _872;
    assign _862 = _856 & _861;
    assign _874 = _862 | _873;
    assign _875 = _874 | _38;
    assign _882 = _875 & _881;
    assign _885 = _882 ? _884 : _878;
    assign _887 = _15 ? _417 : _885;
    assign _10 = _887;
    always @(posedge _379) begin
        if (_377)
            _878 <= _417;
        else
            _878 <= _10;
    end
    assign _998 = _992 + _883;
    assign _994 = _992 == _879;
    assign _995 = ~ _994;
    assign _986 = ~ _921;
    assign _983 = _955 == _562;
    assign _984 = ~ _983;
    assign _980 = _608 | _755;
    assign _977 = ~ _923;
    assign _978 = _601 & _977;
    assign _979 = _978 & _314;
    assign _981 = _979 & _980;
    assign _985 = _981 & _984;
    assign _987 = _985 & _986;
    assign _861 = _318 ? _860 : _858;
    assign _975 = _972 & _861;
    assign _976 = _974 | _975;
    assign _988 = _976 | _987;
    assign _989 = _988 | _37;
    assign _996 = _989 & _995;
    assign _999 = _996 ? _998 : _992;
    assign _1001 = _15 ? _417 : _999;
    assign _11 = _1001;
    always @(posedge _379) begin
        if (_377)
            _992 <= _417;
        else
            _992 <= _11;
    end
    assign _1875 = _1869 + _883;
    assign _1871 = _1869 == _879;
    assign _1872 = ~ _1871;
    assign _1865 = _1862 & _858;
    assign _1866 = _1864 | _1865;
    assign _1873 = _1866 & _1872;
    assign _1876 = _1873 ? _1875 : _1869;
    assign _1878 = _15 ? _417 : _1876;
    assign _12 = _1878;
    always @(posedge _379) begin
        if (_377)
            _1869 <= _417;
        else
            _1869 <= _12;
    end
    assign _1890 = _1884 + _883;
    assign _1886 = _1884 == _879;
    assign _1887 = ~ _1886;
    assign _1888 = _1881 & _1887;
    assign _1891 = _1888 ? _1890 : _1884;
    assign _1893 = _15 ? _417 : _1891;
    assign _13 = _1893;
    always @(posedge _379) begin
        if (_377)
            _1884 <= _417;
        else
            _1884 <= _13;
    end
    assign _1917 = _1911 + _883;
    assign _1913 = _1911 == _879;
    assign _1914 = ~ _1913;
    assign _1915 = _1908 & _1914;
    assign _1918 = _1915 ? _1917 : _1911;
    assign _15 = host_drop_clear;
    assign _1920 = _15 ? _417 : _1918;
    assign _16 = _1920;
    always @(posedge _379) begin
        if (_377)
            _1911 <= _417;
        else
            _1911 <= _16;
    end
    assign _1921 = { _1911,
                     _1884,
                     _1869,
                     _992,
                     _878 };
    assign _1970 = 1'b0;
    assign _1972 = 1'b1;
    assign _1934 = _1835 & _1933;
    assign _1968 = _1934 & _1967;
    assign _1973 = _1968 ? _1972 : _1971;
    assign _1975 = _30 ? _1970 : _1973;
    assign _18 = _1975;
    always @(posedge _379) begin
        if (_377)
            _1971 <= _1970;
        else
            _1971 <= _18;
    end
    assign _1984 = { _1982,
                     _1983 };
    assign _2057 = _2053 ? _2045 : _2056;
    assign _2059 = _30 ? _562 : _2057;
    assign _23 = _2059;
    always @(posedge _379) begin
        if (_377)
            _2056 <= _562;
        else
            _2056 <= _23;
    end
    assign _2052 = ~ _2051;
    assign _2042 = _1989 ? _592 : _564;
    assign _2038 = 3'b011;
    assign _2039 = _2005 ? _2038 : _565;
    assign _2043 = _2000 ? _2042 : _2039;
    assign _2034 = 3'b101;
    assign _2033 = 3'b110;
    assign _2035 = _2019 ? _2034 : _2033;
    assign _2032 = 3'b111;
    assign _2036 = _2021 ? _2035 : _2032;
    assign _2044 = _2015 ? _2043 : _2036;
    assign _2020 = _215 & _318;
    assign _2016 = _370 | _55;
    assign _2017 = _2016 | _28;
    assign _2018 = _2017 | _187;
    assign _2019 = f_sweeping & _2018;
    assign _2021 = _2019 | _2020;
    assign _2029 = _2021 | _2028;
    assign _2011 = f_image_valid & _2010;
    assign _2012 = ~ _2011;
    assign _2013 = _393 & _2012;
    assign _2003 = _26[1:1];
    assign _2004 = _2003 & _1982;
    assign _26 = host_lane_we;
    assign _2001 = _26[0:0];
    assign _2002 = _2001 & _1983;
    assign _2005 = _2002 | _2004;
    assign _2014 = _2005 | _2013;
    assign _1997 = _1897 | _1996;
    assign _1993 = _55 & _1987;
    assign _1998 = _1993 & _1997;
    assign _1991 = ~ _1987;
    assign _28 = host_cov_re;
    assign _1990 = _55 | _28;
    assign _1992 = _1990 & _1991;
    assign _1999 = _1992 | _1998;
    assign _1988 = ~ _1987;
    assign _1985 = _370 | _247;
    assign _1989 = _1985 & _1988;
    assign _2000 = _1989 | _1999;
    assign _2015 = _2000 | _2014;
    assign _2030 = _2015 | _2029;
    assign _2045 = _2030 ? _2044 : _562;
    assign _2047 = _2045 == _562;
    assign _2048 = ~ _2047;
    assign _2053 = _2048 & _2052;
    assign _2061 = _2053 ? _1972 : _2051;
    assign _30 = host_err_clear;
    assign _2063 = _30 ? _1970 : _2061;
    assign _31 = _2063;
    always @(posedge _379) begin
        if (_377)
            _2051 <= _1970;
        else
            _2051 <= _31;
    end
    assign _1906 = _1902 == _1905;
    assign _1907 = ~ _1906;
    assign _1898 = _1894 & _1897;
    assign _1908 = _1898 & _1907;
    assign _2070 = _1908 ? _1972 : _2068;
    assign _2072 = _2065 ? _1970 : _2070;
    assign _33 = _2072;
    always @(posedge _379) begin
        if (_377)
            _2068 <= _1970;
        else
            _2068 <= _33;
    end
    assign _1881 = _86 & _1880;
    assign _2077 = _1881 ? _1972 : _2075;
    assign _2079 = _2065 ? _1970 : _2077;
    assign _35 = _2079;
    always @(posedge _379) begin
        if (_377)
            _2075 <= _1970;
        else
            _2075 <= _35;
    end
    assign _2167 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _2167;
    assign _37 = f_pkt_drop1;
    assign _2179 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _2179;
    assign _38 = f_pkt_drop0;
    assign _2186 = _38 | _37;
    assign _2184 = _319 & _860;
    assign _1863 = ~ _1862;
    assign _1856 = _1004 & f_eng_push;
    assign _1864 = _1856 & _1863;
    assign _973 = ~ _972;
    assign _969 = _890 & _968;
    assign _974 = _969 & _973;
    assign _2181 = _974 | _1864;
    assign _39 = _2181;
    assign _2182 = f_rx_push & _858;
    assign _2183 = _2182 | _39;
    assign _2185 = _2183 | _2184;
    assign _2187 = _2185 | _2186;
    assign _2192 = _2187 ? _1972 : _2190;
    assign _2194 = _2065 ? _1970 : _2192;
    assign _40 = _2194;
    always @(posedge _379) begin
        if (_377)
            _2190 <= _1970;
        else
            _2190 <= _40;
    end
    assign _2198 = _1384[61:61];
    assign _2199 = _1015 & _2198;
    assign _2204 = _2199 ? _1972 : _2202;
    assign _44 = host_irq_ack;
    assign _2206 = _44 ? _1970 : _2204;
    assign _2208 = _2065 ? _1970 : _2206;
    assign _45 = _2208;
    always @(posedge _379) begin
        if (_377)
            _2202 <= _1970;
        else
            _2202 <= _45;
    end
    assign _2237 = f_policy == _2236;
    assign _2239 = _2237 ? _1972 : _2197;
    assign _2235 = f_policy == _2964;
    assign _2241 = _2235 ? _1972 : _2239;
    assign _2242 = f_viol_now ? _2241 : _2197;
    assign _2243 = _1834 ? _2197 : _2242;
    assign _2210 = _1007 == _2321;
    assign _2244 = _2210 ? _2243 : _2197;
    assign _2246 = _2065 ? _1970 : _2244;
    assign _46 = _2246;
    always @(posedge _379) begin
        if (_377)
            _2197 <= _1970;
        else
            _2197 <= _46;
    end
    assign _2261 = ~ _2260;
    assign _48 = host_tx_wm;
    assign _2254 = { gnd,
                     _48 };
    assign _2255 = _2254 < _320;
    assign _2256 = ~ _2255;
    assign _50 = host_tx_wm_en;
    assign _2257 = _50 & _2256;
    assign _2249 = 5'b00001;
    assign _2247 = 5'b00000;
    assign _52 = host_rx_wm;
    assign _2248 = _52 == _2247;
    assign _2250 = _2248 ? _2249 : _52;
    assign _2251 = { gnd,
                     _2250 };
    assign _2252 = _146 < _2251;
    assign _2253 = ~ _2252;
    assign _2258 = _2253 | _2257;
    assign _2262 = _2258 | _2261;
    assign _2263 = _2262 | _2197;
    assign _2264 = _2263 | _2202;
    assign _2366 = ~ f_host_cov_we;
    assign _2365 = ~ _1996;
    assign _2367 = _2365 & _2366;
    assign _2364 = 32'b00000000000000000000000000000000;
    assign _2358 = ~ f_sweeping;
    assign _2356 = ~ _1897;
    assign _2354 = ~ _1996;
    assign _55 = host_cov_we;
    assign _2353 = _55 & _1987;
    assign _2355 = _2353 & _2354;
    assign _2357 = _2355 & _2356;
    assign f_host_cov_we = _2357 & _2358;
    assign _2360 = _1996 | f_host_cov_we;
    assign _2347 = _72[11:0];
    assign _2344 = _2337 < _2334;
    assign _2345 = _2319 & _2344;
    assign _2346 = _2345 ? _2334 : _2337;
    assign _2348 = _2346 < _2347;
    assign _2349 = _2348 ? _2347 : _2346;
    assign _2350 = _2330 ? _2346 : _2349;
    assign _2336 = 12'b000000000000;
    assign _2297 = 12'b111111111111;
    assign _2294 = _2292[11:0];
    assign _2291 = 13'b0000000000000;
    assign _2288 = 10'b0000000000;
    assign _2289 = { _2288,
                     _2285 };
    assign _2290 = _2281 - _2289;
    always @* begin
        case (f_winner)
        0:
            _2265 <= _1343;
        1:
            _2265 <= _1519;
        2:
            _2265 <= _1658;
        default:
            _2265 <= _1797;
        endcase
    end
    assign _56 = _2265;
    always @(posedge _379) begin
        if (_377)
            _2285 <= _562;
        else
            _2285 <= _56;
    end
    assign _2286 = { _2288,
                     _2285 };
    assign _2271 = 13'b1111111111111;
    assign _2270 = _2268[12:0];
    assign _2266 = 16'b0001111111111111;
    assign _2269 = _2266 < _2268;
    assign _2272 = _2269 ? _2271 : _2270;
    assign _57 = _2272;
    always @(posedge _379) begin
        if (_377)
            _2281 <= _2291;
        else
            _2281 <= _57;
    end
    assign _2287 = _2281 < _2286;
    assign _2292 = _2287 ? _2291 : _2290;
    assign _2278 = 13'b0111111111111;
    assign _2293 = _2278 < _2292;
    assign _2296 = _2293 ? _2297 : _2294;
    assign _2273 = 16'b1111111111111111;
    assign _2274 = _2268 == _2273;
    assign _58 = _2274;
    always @(posedge _379) begin
        if (_377)
            _2277 <= _1970;
        else
            _2277 <= _58;
    end
    assign _2298 = _2277 ? _2297 : _2296;
    assign _59 = _2298;
    always @(posedge _379) begin
        if (_377)
            _2337 <= _2336;
        else
            _2337 <= _59;
    end
    assign _2301 = _2268[11:0];
    always @* begin
        case (f_winner)
        0:
            _2267 <= _1060;
        1:
            _2267 <= _1433;
        2:
            _2267 <= _1572;
        default:
            _2267 <= _1711;
        endcase
    end
    always @* begin
        case (_2267)
        0:
            _2268 <= _1063;
        1:
            _2268 <= _1066;
        2:
            _2268 <= _1069;
        default:
            _2268 <= _1069;
        endcase
    end
    assign _2299 = 16'b0000111111111111;
    assign _2300 = _2299 < _2268;
    assign _2303 = _2300 ? _2297 : _2301;
    assign _60 = _2303;
    always @(posedge _379) begin
        if (_377)
            _2334 <= _2336;
        else
            _2334 <= _60;
    end
    assign _2338 = _2334 < _2337;
    assign _2339 = _2319 & _2338;
    assign _2340 = _2339 ? _2334 : _2337;
    assign _2331 = _72[23:12];
    assign _2341 = _2331 < _2340;
    assign _2342 = _2341 ? _2331 : _2340;
    assign _2330 = _2314 == _417;
    assign _2343 = _2330 ? _2340 : _2342;
    assign _2326 = _2324[7:0];
    assign _2321 = 2'b10;
    assign _2320 = 2'b01;
    assign _2305 = _1902 == _1905;
    assign _2304 = _1894 & _1897;
    assign _2306 = _2304 & _2305;
    assign _61 = _2306;
    always @(posedge _379) begin
        if (_377)
            _2319 <= _1970;
        else
            _2319 <= _61;
    end
    assign _2322 = _2319 ? _2321 : _2320;
    assign _2316 = 7'b0000000;
    assign _2323 = { _2316,
                     _2322 };
    assign _2314 = _72[31:24];
    assign _2315 = { gnd,
                     _2314 };
    assign _2324 = _2315 + _2323;
    assign _2325 = _2324[8:8];
    assign _2328 = _2325 ? _879 : _2326;
    assign _2351 = { _2328,
                     _2343,
                     _2350 };
    assign _63 = host_cov_wdata;
    assign _2352 = _1996 ? _2351 : _63;
    always @(posedge _379) begin
        if (_2360)
            _2361[_2313] <= _2352;
    end
    assign _64 = _1905;
    always @(posedge _379) begin
        if (_377)
            _2312 <= _417;
        else
            _2312 <= _64;
    end
    assign _1902 = { _1901,
                     f_winner };
    assign _65 = _1902;
    always @(posedge _379) begin
        if (_377)
            _1905 <= _417;
        else
            _1905 <= _65;
    end
    assign _67 = host_cov_addr;
    assign _2309 = _1897 ? _1905 : _67;
    assign _2307 = ~ _1897;
    assign _69 = host_cover_en;
    assign _1894 = _1834 & _69;
    assign _2308 = _1894 & _2307;
    assign _70 = _2308;
    always @(posedge _379) begin
        if (_377)
            _1897 <= _1970;
        else
            _1897 <= _70;
    end
    assign _71 = _1897;
    always @(posedge _379) begin
        if (_377)
            _1996 <= _1970;
        else
            _1996 <= _71;
    end
    assign _2313 = _1996 ? _2312 : _2309;
    assign _2362 = _2361[_2313];
    always @(posedge _379) begin
        if (_2367)
            _2368 <= _2362;
    end
    assign _72 = _2368;
    assign _2369 = ~ f_sweeping;
    assign _2370 = _1987 & _2369;
    assign _2372 = _2370 ? _72 : _2364;
    assign _2746 = _2377 == _2032;
    assign _2747 = _2374 & _2746;
    assign _2744 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _379) begin
        if (_377)
            _2748 <= _2744;
        else
            if (_2747)
                _2748 <= _85;
    end
    assign _2740 = _2377 == _2033;
    assign _2741 = _2374 & _2740;
    always @(posedge _379) begin
        if (_377)
            _2742 <= _2744;
        else
            if (_2741)
                _2742 <= _85;
    end
    assign _2734 = _2377 == _2034;
    assign _2735 = _2374 & _2734;
    always @(posedge _379) begin
        if (_377)
            _2736 <= _2744;
        else
            if (_2735)
                _2736 <= _85;
    end
    assign _2728 = _2377 == _565;
    assign _2729 = _2374 & _2728;
    always @(posedge _379) begin
        if (_377)
            _2730 <= _2744;
        else
            if (_2729)
                _2730 <= _85;
    end
    assign _2722 = _2377 == _2038;
    assign _2723 = _2374 & _2722;
    always @(posedge _379) begin
        if (_377)
            _2724 <= _2744;
        else
            if (_2723)
                _2724 <= _85;
    end
    assign _2716 = _2377 == _564;
    assign _2717 = _2374 & _2716;
    always @(posedge _379) begin
        if (_377)
            _2718 <= _2744;
        else
            if (_2717)
                _2718 <= _85;
    end
    assign _2710 = _2377 == _592;
    assign _2711 = _2374 & _2710;
    always @(posedge _379) begin
        if (_377)
            _2712 <= _2744;
        else
            if (_2711)
                _2712 <= _85;
    end
    assign _2379 = _2377 + _592;
    assign _2380 = _2374 ? _2379 : _2377;
    assign _75 = _2380;
    always @(posedge _379) begin
        if (_377)
            _2377 <= _562;
        else
            _2377 <= _75;
    end
    assign _2704 = _2377 == _562;
    assign _2705 = _2374 & _2704;
    assign _2671 = _2562 - _2667;
    assign _2388 = 29'b11111111111111111111111111111;
    assign _2387 = 29'b00000000000000000000000000000;
    assign _2390 = 29'b00000000000000000000000000001;
    assign _2391 = ts_hi_m1 + _2390;
    assign _2384 = ts_reg[2:0];
    assign _2386 = _2384 == _2032;
    assign _2392 = _2386 ? _2391 : ts_hi_m1;
    assign _76 = _2392;
    always @(posedge _379) begin
        if (_377)
            ts_hi_m1 <= _2388;
        else
            ts_hi_m1 <= _76;
    end
    assign _2669 = ts_reg[31:3];
    assign _2410 = _2397 + _592;
    assign _2406 = _2397 == _2032;
    assign _2407 = ~ _2406;
    assign _2404 = _1377[0:0];
    assign _2408 = _2404 & _2407;
    assign _2411 = _2408 ? _2410 : _2397;
    assign _2401 = _1377[0:0];
    assign _2402 = ~ _2401;
    assign _2399 = _1048[0:0];
    assign _2398 = f_chg_now[0:0];
    assign _2400 = _2398 & _2399;
    assign _2403 = _2400 & _2402;
    assign _2413 = _2403 ? _592 : _2411;
    assign _2394 = _1007 == _2320;
    assign _2414 = _2394 ? _2413 : _2397;
    assign _77 = _2414;
    always @(posedge _379) begin
        if (_377)
            _2397 <= _562;
        else
            _2397 <= _77;
    end
    assign _2660 = _1377[0:0];
    assign _2662 = _2660 ? _2397 : _562;
    assign _2431 = _2418 + _592;
    assign _2427 = _2418 == _2032;
    assign _2428 = ~ _2427;
    assign _2425 = _1377[1:1];
    assign _2429 = _2425 & _2428;
    assign _2432 = _2429 ? _2431 : _2418;
    assign _2422 = _1377[1:1];
    assign _2423 = ~ _2422;
    assign _2420 = _1048[1:1];
    assign _2419 = f_chg_now[1:1];
    assign _2421 = _2419 & _2420;
    assign _2424 = _2421 & _2423;
    assign _2434 = _2424 ? _592 : _2432;
    assign _2415 = _1007 == _2320;
    assign _2435 = _2415 ? _2434 : _2418;
    assign _78 = _2435;
    always @(posedge _379) begin
        if (_377)
            _2418 <= _562;
        else
            _2418 <= _78;
    end
    assign _2657 = _1377[1:1];
    assign _2659 = _2657 ? _2418 : _562;
    assign _2663 = _2619 ? _2662 : _2659;
    assign _2452 = _2439 + _592;
    assign _2448 = _2439 == _2032;
    assign _2449 = ~ _2448;
    assign _2446 = _1377[2:2];
    assign _2450 = _2446 & _2449;
    assign _2453 = _2450 ? _2452 : _2439;
    assign _2443 = _1377[2:2];
    assign _2444 = ~ _2443;
    assign _2441 = _1048[2:2];
    assign _2440 = f_chg_now[2:2];
    assign _2442 = _2440 & _2441;
    assign _2445 = _2442 & _2444;
    assign _2455 = _2445 ? _592 : _2453;
    assign _2436 = _1007 == _2320;
    assign _2456 = _2436 ? _2455 : _2439;
    assign _79 = _2456;
    always @(posedge _379) begin
        if (_377)
            _2439 <= _562;
        else
            _2439 <= _79;
    end
    assign _2653 = _1377[2:2];
    assign _2655 = _2653 ? _2439 : _562;
    assign _2473 = _2460 + _592;
    assign _2469 = _2460 == _2032;
    assign _2470 = ~ _2469;
    assign _2467 = _1377[3:3];
    assign _2471 = _2467 & _2470;
    assign _2474 = _2471 ? _2473 : _2460;
    assign _2464 = _1377[3:3];
    assign _2465 = ~ _2464;
    assign _2462 = _1048[3:3];
    assign _2461 = f_chg_now[3:3];
    assign _2463 = _2461 & _2462;
    assign _2466 = _2463 & _2465;
    assign _2476 = _2466 ? _592 : _2474;
    assign _2457 = _1007 == _2320;
    assign _2477 = _2457 ? _2476 : _2460;
    assign _80 = _2477;
    always @(posedge _379) begin
        if (_377)
            _2460 <= _562;
        else
            _2460 <= _80;
    end
    assign _2650 = _1377[3:3];
    assign _2652 = _2650 ? _2460 : _562;
    assign _2656 = _2622 ? _2655 : _2652;
    assign _2664 = _2621 ? _2663 : _2656;
    assign _2494 = _2481 + _592;
    assign _2490 = _2481 == _2032;
    assign _2491 = ~ _2490;
    assign _2488 = _1377[4:4];
    assign _2492 = _2488 & _2491;
    assign _2495 = _2492 ? _2494 : _2481;
    assign _2485 = _1377[4:4];
    assign _2486 = ~ _2485;
    assign _2483 = _1048[4:4];
    assign _2482 = f_chg_now[4:4];
    assign _2484 = _2482 & _2483;
    assign _2487 = _2484 & _2486;
    assign _2497 = _2487 ? _592 : _2495;
    assign _2478 = _1007 == _2320;
    assign _2498 = _2478 ? _2497 : _2481;
    assign _81 = _2498;
    always @(posedge _379) begin
        if (_377)
            _2481 <= _562;
        else
            _2481 <= _81;
    end
    assign _2645 = _1377[4:4];
    assign _2647 = _2645 ? _2481 : _562;
    assign _2515 = _2502 + _592;
    assign _2511 = _2502 == _2032;
    assign _2512 = ~ _2511;
    assign _2509 = _1377[5:5];
    assign _2513 = _2509 & _2512;
    assign _2516 = _2513 ? _2515 : _2502;
    assign _2506 = _1377[5:5];
    assign _2507 = ~ _2506;
    assign _2504 = _1048[5:5];
    assign _2503 = f_chg_now[5:5];
    assign _2505 = _2503 & _2504;
    assign _2508 = _2505 & _2507;
    assign _2518 = _2508 ? _592 : _2516;
    assign _2499 = _1007 == _2320;
    assign _2519 = _2499 ? _2518 : _2502;
    assign _82 = _2519;
    always @(posedge _379) begin
        if (_377)
            _2502 <= _562;
        else
            _2502 <= _82;
    end
    assign _2642 = _1377[5:5];
    assign _2644 = _2642 ? _2502 : _562;
    assign _2648 = _2626 ? _2647 : _2644;
    assign _2536 = _2523 + _592;
    assign _2532 = _2523 == _2032;
    assign _2533 = ~ _2532;
    assign _2530 = _1377[6:6];
    assign _2534 = _2530 & _2533;
    assign _2537 = _2534 ? _2536 : _2523;
    assign _2527 = _1377[6:6];
    assign _2528 = ~ _2527;
    assign _2525 = _1048[6:6];
    assign _2524 = f_chg_now[6:6];
    assign _2526 = _2524 & _2525;
    assign _2529 = _2526 & _2528;
    assign _2539 = _2529 ? _592 : _2537;
    assign _2520 = _1007 == _2320;
    assign _2540 = _2520 ? _2539 : _2523;
    assign _83 = _2540;
    always @(posedge _379) begin
        if (_377)
            _2523 <= _562;
        else
            _2523 <= _83;
    end
    assign _2638 = _1377[6:6];
    assign _2640 = _2638 ? _2523 : _562;
    assign _2557 = _2544 + _592;
    assign _2553 = _2544 == _2032;
    assign _2554 = ~ _2553;
    assign _2551 = _1377[7:7];
    assign _2555 = _2551 & _2554;
    assign _2558 = _2555 ? _2557 : _2544;
    assign _2548 = _1377[7:7];
    assign _2549 = ~ _2548;
    assign _2546 = _1048[7:7];
    assign _2545 = f_chg_now[7:7];
    assign _2547 = _2545 & _2546;
    assign _2550 = _2547 & _2549;
    assign _2560 = _2550 ? _592 : _2558;
    assign _2541 = _1007 == _2320;
    assign _2561 = _2541 ? _2560 : _2544;
    assign _84 = _2561;
    always @(posedge _379) begin
        if (_377)
            _2544 <= _562;
        else
            _2544 <= _84;
    end
    assign _2635 = _1377[7:7];
    assign _2637 = _2635 ? _2544 : _562;
    assign _2641 = _2629 ? _2640 : _2637;
    assign _2649 = _2628 ? _2648 : _2641;
    assign _2665 = _2625 ? _2664 : _2649;
    assign _2630 = _1407[7:7];
    assign _2629 = _1407[6:6];
    assign _2631 = _2629 | _2630;
    assign _2627 = _1407[5:5];
    assign _2626 = _1407[4:4];
    assign _2628 = _2626 | _2627;
    assign _2632 = _2628 | _2631;
    assign _2623 = _1407[3:3];
    assign _2622 = _1407[2:2];
    assign _2624 = _2622 | _2623;
    assign _2620 = _1407[1:1];
    assign _2619 = _1407[0:0];
    assign _2621 = _2619 | _2620;
    assign _2625 = _2621 | _2624;
    assign _2633 = _2625 | _2632;
    assign _2666 = _2633 ? _2665 : _562;
    assign _2608 = f_watch[0:0];
    assign _2607 = _1048[0:0];
    assign _2609 = _2607 & _2608;
    assign _2611 = _2609 ? _1262 : _562;
    assign _2603 = f_watch[1:1];
    assign _2602 = _1048[1:1];
    assign _2604 = _2602 & _2603;
    assign _2606 = _2604 ? _1241 : _562;
    assign _2612 = _2606 < _2611;
    assign _2613 = _2612 ? _2611 : _2606;
    assign _2596 = f_watch[2:2];
    assign _2595 = _1048[2:2];
    assign _2597 = _2595 & _2596;
    assign _2599 = _2597 ? _1218 : _562;
    assign _2591 = f_watch[3:3];
    assign _2590 = _1048[3:3];
    assign _2592 = _2590 & _2591;
    assign _2594 = _2592 ? _1197 : _562;
    assign _2600 = _2594 < _2599;
    assign _2601 = _2600 ? _2599 : _2594;
    assign _2614 = _2601 < _2613;
    assign _2615 = _2614 ? _2613 : _2601;
    assign _2582 = f_watch[4:4];
    assign _2581 = _1048[4:4];
    assign _2583 = _2581 & _2582;
    assign _2585 = _2583 ? _1172 : _562;
    assign _2577 = f_watch[5:5];
    assign _2576 = _1048[5:5];
    assign _2578 = _2576 & _2577;
    assign _2580 = _2578 ? _1151 : _562;
    assign _2586 = _2580 < _2585;
    assign _2587 = _2586 ? _2585 : _2580;
    assign _2570 = f_watch[6:6];
    assign _2569 = _1048[6:6];
    assign _2571 = _2569 & _2570;
    assign _2573 = _2571 ? _1128 : _562;
    assign _2565 = f_watch[7:7];
    assign _2564 = _1048[7:7];
    assign _2566 = _2564 & _2565;
    assign _2568 = _2566 ? _1107 : _562;
    assign _2574 = _2568 < _2573;
    assign _2575 = _2574 ? _2573 : _2568;
    assign _2588 = _2575 < _2587;
    assign _2589 = _2588 ? _2587 : _2575;
    assign _2616 = _2589 < _2615;
    assign _2617 = _2616 ? _2615 : _2589;
    assign _2618 = f_unexp_now ? _2617 : _562;
    assign _2667 = f_amb_now ? _2666 : _2618;
    assign _2562 = ts_reg[2:0];
    assign _2668 = _2562 < _2667;
    assign _2670 = _2668 ? ts_hi_m1 : _2669;
    assign _2672 = { _2670,
                     _2671 };
    assign _2676 = { _2672,
                     _1901,
                     _2675,
                     _1035 };
    always @(posedge _379) begin
        if (_377)
            _2679 <= _2744;
        else
            _2679 <= _2676;
    end
    assign _85 = _2679;
    always @(posedge _379) begin
        if (_377)
            _2706 <= _2744;
        else
            if (_2705)
                _2706 <= _85;
    end
    assign _2699 = _2697 + _592;
    assign _2688 = 4'b0001;
    assign _2689 = _87 + _2688;
    assign _2687 = _87 - _2688;
    assign _2690 = _2374 ? _2689 : _2687;
    assign _1879 = 4'b1000;
    assign _1880 = _87 == _1879;
    assign _2373 = ~ _1880;
    always @(posedge _379) begin
        if (_377)
            _2682 <= _1970;
        else
            _2682 <= f_viol_now;
    end
    assign _86 = _2682;
    assign _2374 = _86 & _2373;
    assign _2685 = _2374 ^ _2684;
    assign _2691 = _2685 ? _2690 : _87;
    always @(posedge _379) begin
        if (_377)
            _2694 <= _420;
        else
            _2694 <= _2691;
    end
    assign _87 = _2694;
    assign _2260 = _87 == _420;
    assign _2683 = ~ _2260;
    assign _89 = host_vlog_pop;
    assign _2684 = _89 & _2683;
    assign _2700 = _2684 ? _2699 : _2697;
    assign _90 = _2700;
    always @(posedge _379) begin
        if (_377)
            _2697 <= _562;
        else
            _2697 <= _90;
    end
    always @* begin
        case (_2697)
        0:
            _2749 <= _2706;
        1:
            _2749 <= _2712;
        2:
            _2749 <= _2718;
        3:
            _2749 <= _2724;
        4:
            _2749 <= _2730;
        5:
            _2749 <= _2736;
        6:
            _2749 <= _2742;
        default:
            _2749 <= _2748;
        endcase
    end
    assign _2956 = 5'b11111;
    assign _2957 = _2756 == _2956;
    assign _2958 = _2753 & _2957;
    always @(posedge _379) begin
        if (_377)
            _2959 <= _417;
        else
            if (_2958)
                _2959 <= _263;
    end
    assign _2950 = 5'b11110;
    assign _2951 = _2756 == _2950;
    assign _2952 = _2753 & _2951;
    always @(posedge _379) begin
        if (_377)
            _2953 <= _417;
        else
            if (_2952)
                _2953 <= _263;
    end
    assign _2944 = 5'b11101;
    assign _2945 = _2756 == _2944;
    assign _2946 = _2753 & _2945;
    always @(posedge _379) begin
        if (_377)
            _2947 <= _417;
        else
            if (_2946)
                _2947 <= _263;
    end
    assign _2938 = 5'b11100;
    assign _2939 = _2756 == _2938;
    assign _2940 = _2753 & _2939;
    always @(posedge _379) begin
        if (_377)
            _2941 <= _417;
        else
            if (_2940)
                _2941 <= _263;
    end
    assign _2932 = 5'b11011;
    assign _2933 = _2756 == _2932;
    assign _2934 = _2753 & _2933;
    always @(posedge _379) begin
        if (_377)
            _2935 <= _417;
        else
            if (_2934)
                _2935 <= _263;
    end
    assign _2926 = 5'b11010;
    assign _2927 = _2756 == _2926;
    assign _2928 = _2753 & _2927;
    always @(posedge _379) begin
        if (_377)
            _2929 <= _417;
        else
            if (_2928)
                _2929 <= _263;
    end
    assign _2920 = 5'b11001;
    assign _2921 = _2756 == _2920;
    assign _2922 = _2753 & _2921;
    always @(posedge _379) begin
        if (_377)
            _2923 <= _417;
        else
            if (_2922)
                _2923 <= _263;
    end
    assign _2914 = 5'b11000;
    assign _2915 = _2756 == _2914;
    assign _2916 = _2753 & _2915;
    always @(posedge _379) begin
        if (_377)
            _2917 <= _417;
        else
            if (_2916)
                _2917 <= _263;
    end
    assign _2908 = 5'b10111;
    assign _2909 = _2756 == _2908;
    assign _2910 = _2753 & _2909;
    always @(posedge _379) begin
        if (_377)
            _2911 <= _417;
        else
            if (_2910)
                _2911 <= _263;
    end
    assign _2902 = 5'b10110;
    assign _2903 = _2756 == _2902;
    assign _2904 = _2753 & _2903;
    always @(posedge _379) begin
        if (_377)
            _2905 <= _417;
        else
            if (_2904)
                _2905 <= _263;
    end
    assign _2896 = 5'b10101;
    assign _2897 = _2756 == _2896;
    assign _2898 = _2753 & _2897;
    always @(posedge _379) begin
        if (_377)
            _2899 <= _417;
        else
            if (_2898)
                _2899 <= _263;
    end
    assign _2890 = 5'b10100;
    assign _2891 = _2756 == _2890;
    assign _2892 = _2753 & _2891;
    always @(posedge _379) begin
        if (_377)
            _2893 <= _417;
        else
            if (_2892)
                _2893 <= _263;
    end
    assign _2884 = 5'b10011;
    assign _2885 = _2756 == _2884;
    assign _2886 = _2753 & _2885;
    always @(posedge _379) begin
        if (_377)
            _2887 <= _417;
        else
            if (_2886)
                _2887 <= _263;
    end
    assign _2878 = 5'b10010;
    assign _2879 = _2756 == _2878;
    assign _2880 = _2753 & _2879;
    always @(posedge _379) begin
        if (_377)
            _2881 <= _417;
        else
            if (_2880)
                _2881 <= _263;
    end
    assign _2872 = 5'b10001;
    assign _2873 = _2756 == _2872;
    assign _2874 = _2753 & _2873;
    always @(posedge _379) begin
        if (_377)
            _2875 <= _417;
        else
            if (_2874)
                _2875 <= _263;
    end
    assign _2866 = 5'b10000;
    assign _2867 = _2756 == _2866;
    assign _2868 = _2753 & _2867;
    always @(posedge _379) begin
        if (_377)
            _2869 <= _417;
        else
            if (_2868)
                _2869 <= _263;
    end
    assign _2860 = 5'b01111;
    assign _2861 = _2756 == _2860;
    assign _2862 = _2753 & _2861;
    always @(posedge _379) begin
        if (_377)
            _2863 <= _417;
        else
            if (_2862)
                _2863 <= _263;
    end
    assign _2854 = 5'b01110;
    assign _2855 = _2756 == _2854;
    assign _2856 = _2753 & _2855;
    always @(posedge _379) begin
        if (_377)
            _2857 <= _417;
        else
            if (_2856)
                _2857 <= _263;
    end
    assign _2848 = 5'b01101;
    assign _2849 = _2756 == _2848;
    assign _2850 = _2753 & _2849;
    always @(posedge _379) begin
        if (_377)
            _2851 <= _417;
        else
            if (_2850)
                _2851 <= _263;
    end
    assign _2842 = 5'b01100;
    assign _2843 = _2756 == _2842;
    assign _2844 = _2753 & _2843;
    always @(posedge _379) begin
        if (_377)
            _2845 <= _417;
        else
            if (_2844)
                _2845 <= _263;
    end
    assign _2836 = 5'b01011;
    assign _2837 = _2756 == _2836;
    assign _2838 = _2753 & _2837;
    always @(posedge _379) begin
        if (_377)
            _2839 <= _417;
        else
            if (_2838)
                _2839 <= _263;
    end
    assign _2830 = 5'b01010;
    assign _2831 = _2756 == _2830;
    assign _2832 = _2753 & _2831;
    always @(posedge _379) begin
        if (_377)
            _2833 <= _417;
        else
            if (_2832)
                _2833 <= _263;
    end
    assign _2824 = 5'b01001;
    assign _2825 = _2756 == _2824;
    assign _2826 = _2753 & _2825;
    always @(posedge _379) begin
        if (_377)
            _2827 <= _417;
        else
            if (_2826)
                _2827 <= _263;
    end
    assign _2818 = 5'b01000;
    assign _2819 = _2756 == _2818;
    assign _2820 = _2753 & _2819;
    always @(posedge _379) begin
        if (_377)
            _2821 <= _417;
        else
            if (_2820)
                _2821 <= _263;
    end
    assign _2812 = 5'b00111;
    assign _2813 = _2756 == _2812;
    assign _2814 = _2753 & _2813;
    always @(posedge _379) begin
        if (_377)
            _2815 <= _417;
        else
            if (_2814)
                _2815 <= _263;
    end
    assign _2806 = 5'b00110;
    assign _2807 = _2756 == _2806;
    assign _2808 = _2753 & _2807;
    always @(posedge _379) begin
        if (_377)
            _2809 <= _417;
        else
            if (_2808)
                _2809 <= _263;
    end
    assign _2800 = 5'b00101;
    assign _2801 = _2756 == _2800;
    assign _2802 = _2753 & _2801;
    always @(posedge _379) begin
        if (_377)
            _2803 <= _417;
        else
            if (_2802)
                _2803 <= _263;
    end
    assign _2794 = 5'b00100;
    assign _2795 = _2756 == _2794;
    assign _2796 = _2753 & _2795;
    always @(posedge _379) begin
        if (_377)
            _2797 <= _417;
        else
            if (_2796)
                _2797 <= _263;
    end
    assign _2788 = 5'b00011;
    assign _2789 = _2756 == _2788;
    assign _2790 = _2753 & _2789;
    always @(posedge _379) begin
        if (_377)
            _2791 <= _417;
        else
            if (_2790)
                _2791 <= _263;
    end
    assign _2782 = 5'b00010;
    assign _2783 = _2756 == _2782;
    assign _2784 = _2753 & _2783;
    always @(posedge _379) begin
        if (_377)
            _2785 <= _417;
        else
            if (_2784)
                _2785 <= _263;
    end
    assign _2777 = _2756 == _2249;
    assign _2778 = _2753 & _2777;
    always @(posedge _379) begin
        if (_377)
            _2779 <= _417;
        else
            if (_2778)
                _2779 <= _263;
    end
    assign _2758 = _2756 + _2249;
    assign _2759 = _2753 ? _2758 : _2756;
    assign _93 = _2759;
    always @(posedge _379) begin
        if (_377)
            _2756 <= _2247;
        else
            _2756 <= _93;
    end
    assign _2771 = _2756 == _2247;
    assign _2772 = _2753 & _2771;
    always @(posedge _379) begin
        if (_377)
            _2773 <= _417;
        else
            if (_2772)
                _2773 <= _263;
    end
    assign _2766 = _2764 + _2249;
    assign _2767 = _2761 ? _2766 : _2764;
    assign _94 = _2767;
    always @(posedge _379) begin
        if (_377)
            _2764 <= _2247;
        else
            _2764 <= _94;
    end
    always @* begin
        case (_2764)
        0:
            _2960 <= _2773;
        1:
            _2960 <= _2779;
        2:
            _2960 <= _2785;
        3:
            _2960 <= _2791;
        4:
            _2960 <= _2797;
        5:
            _2960 <= _2803;
        6:
            _2960 <= _2809;
        7:
            _2960 <= _2815;
        8:
            _2960 <= _2821;
        9:
            _2960 <= _2827;
        10:
            _2960 <= _2833;
        11:
            _2960 <= _2839;
        12:
            _2960 <= _2845;
        13:
            _2960 <= _2851;
        14:
            _2960 <= _2857;
        15:
            _2960 <= _2863;
        16:
            _2960 <= _2869;
        17:
            _2960 <= _2875;
        18:
            _2960 <= _2881;
        19:
            _2960 <= _2887;
        20:
            _2960 <= _2893;
        21:
            _2960 <= _2899;
        22:
            _2960 <= _2905;
        23:
            _2960 <= _2911;
        24:
            _2960 <= _2917;
        25:
            _2960 <= _2923;
        26:
            _2960 <= _2929;
        27:
            _2960 <= _2935;
        28:
            _2960 <= _2941;
        29:
            _2960 <= _2947;
        30:
            _2960 <= _2953;
        default:
            _2960 <= _2959;
        endcase
    end
    assign _2961 = 32'b00000000000000000000000000000001;
    assign _2962 = ts_reg + _2961;
    assign _98 = _2962;
    always @(posedge _379) begin
        if (_377)
            ts_reg <= _2364;
        else
            ts_reg <= _98;
    end
    assign _2964 = 2'b00;
    assign _2673 = { _2224,
                     f_unexp_now };
    assign _2675 = f_amb_now ? _2964 : _2673;
    always @(posedge _379) begin
        if (_377)
            _2965 <= _2964;
        else
            _2965 <= _2675;
    end
    always @(posedge _379) begin
        if (_377)
            _2968 <= _1970;
        else
            _2968 <= f_viol_now;
    end
    always @(posedge _379) begin
        if (_377)
            _2971 <= _2964;
        else
            _2971 <= f_winner;
    end
    always @(posedge _379) begin
        if (_377)
            _2974 <= _1970;
        else
            _2974 <= _1834;
    end
    assign _2975 = _1384[60:60];
    assign _2976 = f_in_eval & _2975;
    assign _2977 = ~ _1987;
    assign _3118 = _111 & _3117;
    assign _3119 = ~ _3118;
    assign _2999 = _1384[23:16];
    assign _2997 = _1401[86:79];
    assign _2996 = _1395[86:79];
    assign _2995 = _1389[86:79];
    assign _2994 = _1031[86:79];
    always @* begin
        case (f_winner)
        0:
            _2998 <= _2994;
        1:
            _2998 <= _2995;
        2:
            _2998 <= _2996;
        default:
            _2998 <= _2997;
        endcase
    end
    assign _3000 = _1015 ? _2999 : _2998;
    assign _3001 = _3000 & _2991;
    assign _2992 = ~ _2991;
    assign _2993 = f_poe & _2992;
    assign _3002 = _2993 | _3001;
    assign _3036 = _3002 | _3035;
    assign _3037 = _2981 ? _3036 : f_poe;
    assign _3039 = _386 ? _417 : _3037;
    assign _3041 = _2065 ? _417 : _3039;
    assign _108 = _3041;
    always @(posedge _379) begin
        if (_377)
            f_poe <= _417;
        else
            f_poe <= _108;
    end
    assign _3120 = f_poe & _3119;
    assign _111 = host_open_drain;
    assign _5302 = ~ _111;
    assign _3115 = f_lane1_out & _3109;
    assign _3114 = ~ f_lane1_out;
    assign _3112 = ~ f_lane0_out;
    assign _3113 = _3112 & _3109;
    assign _3111 = f_lane0_out & _3109;
    assign _3110 = ~ f_lane0_out;
    assign _3109 = f_pout[0:0];
    assign _3108 = _396[2:0];
    always @* begin
        case (_3108)
        0:
            _3116 <= _3109;
        1:
            _3116 <= f_lane0_out;
        2:
            _3116 <= _3110;
        3:
            _3116 <= _3111;
        4:
            _3116 <= _3113;
        5:
            _3116 <= f_lane1_out;
        6:
            _3116 <= _3114;
        default:
            _3116 <= _3115;
        endcase
    end
    assign _3106 = f_lane1_out & _3100;
    assign _3105 = ~ f_lane1_out;
    assign _3103 = ~ f_lane0_out;
    assign _3104 = _3103 & _3100;
    assign _3102 = f_lane0_out & _3100;
    assign _3101 = ~ f_lane0_out;
    assign _3100 = f_pout[1:1];
    assign _3099 = _396[5:3];
    always @* begin
        case (_3099)
        0:
            _3107 <= _3100;
        1:
            _3107 <= f_lane0_out;
        2:
            _3107 <= _3101;
        3:
            _3107 <= _3102;
        4:
            _3107 <= _3104;
        5:
            _3107 <= f_lane1_out;
        6:
            _3107 <= _3105;
        default:
            _3107 <= _3106;
        endcase
    end
    assign _3097 = f_lane1_out & _3091;
    assign _3096 = ~ f_lane1_out;
    assign _3094 = ~ f_lane0_out;
    assign _3095 = _3094 & _3091;
    assign _3093 = f_lane0_out & _3091;
    assign _3092 = ~ f_lane0_out;
    assign _3091 = f_pout[2:2];
    assign _3090 = _396[8:6];
    always @* begin
        case (_3090)
        0:
            _3098 <= _3091;
        1:
            _3098 <= f_lane0_out;
        2:
            _3098 <= _3092;
        3:
            _3098 <= _3093;
        4:
            _3098 <= _3095;
        5:
            _3098 <= f_lane1_out;
        6:
            _3098 <= _3096;
        default:
            _3098 <= _3097;
        endcase
    end
    assign _3088 = f_lane1_out & _3082;
    assign _3087 = ~ f_lane1_out;
    assign _3085 = ~ f_lane0_out;
    assign _3086 = _3085 & _3082;
    assign _3084 = f_lane0_out & _3082;
    assign _3083 = ~ f_lane0_out;
    assign _3082 = f_pout[3:3];
    assign _3081 = _396[11:9];
    always @* begin
        case (_3081)
        0:
            _3089 <= _3082;
        1:
            _3089 <= f_lane0_out;
        2:
            _3089 <= _3083;
        3:
            _3089 <= _3084;
        4:
            _3089 <= _3086;
        5:
            _3089 <= f_lane1_out;
        6:
            _3089 <= _3087;
        default:
            _3089 <= _3088;
        endcase
    end
    assign _3079 = f_lane1_out & _3073;
    assign _3078 = ~ f_lane1_out;
    assign _3076 = ~ f_lane0_out;
    assign _3077 = _3076 & _3073;
    assign _3075 = f_lane0_out & _3073;
    assign _3074 = ~ f_lane0_out;
    assign _3073 = f_pout[4:4];
    assign _3072 = _396[14:12];
    always @* begin
        case (_3072)
        0:
            _3080 <= _3073;
        1:
            _3080 <= f_lane0_out;
        2:
            _3080 <= _3074;
        3:
            _3080 <= _3075;
        4:
            _3080 <= _3077;
        5:
            _3080 <= f_lane1_out;
        6:
            _3080 <= _3078;
        default:
            _3080 <= _3079;
        endcase
    end
    assign _3070 = f_lane1_out & _3064;
    assign _3069 = ~ f_lane1_out;
    assign _3067 = ~ f_lane0_out;
    assign _3068 = _3067 & _3064;
    assign _3066 = f_lane0_out & _3064;
    assign _3065 = ~ f_lane0_out;
    assign _3064 = f_pout[5:5];
    assign _3063 = _396[17:15];
    always @* begin
        case (_3063)
        0:
            _3071 <= _3064;
        1:
            _3071 <= f_lane0_out;
        2:
            _3071 <= _3065;
        3:
            _3071 <= _3066;
        4:
            _3071 <= _3068;
        5:
            _3071 <= f_lane1_out;
        6:
            _3071 <= _3069;
        default:
            _3071 <= _3070;
        endcase
    end
    assign _3061 = f_lane1_out & _3055;
    assign _3060 = ~ f_lane1_out;
    assign _3058 = ~ f_lane0_out;
    assign _3059 = _3058 & _3055;
    assign _3057 = f_lane0_out & _3055;
    assign _3056 = ~ f_lane0_out;
    assign _3055 = f_pout[6:6];
    assign _3054 = _396[20:18];
    always @* begin
        case (_3054)
        0:
            _3062 <= _3055;
        1:
            _3062 <= f_lane0_out;
        2:
            _3062 <= _3056;
        3:
            _3062 <= _3057;
        4:
            _3062 <= _3059;
        5:
            _3062 <= f_lane1_out;
        6:
            _3062 <= _3060;
        default:
            _3062 <= _3061;
        endcase
    end
    assign _3052 = f_lane1_out & _3046;
    assign _3051 = ~ f_lane1_out;
    assign _3049 = ~ f_lane0_out;
    assign _3050 = _3049 & _3046;
    assign _3048 = f_lane0_out & _3046;
    assign _3047 = ~ f_lane0_out;
    assign _5294 = { _5292,
                     _5291 };
    assign _5291 = _1311[0:0];
    assign _5292 = { _5291,
                     _5291 };
    assign _5293 = { _5292,
                     _5292 };
    assign _5295 = { _5293,
                     _5294 };
    assign _5296 = { _5295,
                     _5291 };
    assign _5297 = _5296 & _3035;
    assign _3033 = _3029 & _3027;
    assign _3032 = _3029 & _3025;
    assign _3031 = _3029 & _3022;
    assign _3029 = ~ _3016;
    assign _3030 = _3029 & _3019;
    assign _3027 = _3024 & _3021;
    assign _3028 = _3016 & _3027;
    assign _3024 = ~ _3017;
    assign _3025 = _3024 & _3018;
    assign _3026 = _3016 & _3025;
    assign _3021 = ~ _3018;
    assign _3022 = _3017 & _3021;
    assign _3023 = _3016 & _3022;
    assign _3018 = _3015[0:0];
    assign _3017 = _3015[1:1];
    assign _3019 = _3017 & _3018;
    assign _3016 = _3015[2:2];
    assign _3020 = _3016 & _3019;
    assign _3034 = { _3020,
                     _3023,
                     _3026,
                     _3028,
                     _3030,
                     _3031,
                     _3032,
                     _3033 };
    assign _3003 = ~ _1015;
    assign _3009 = _3003 & _3008;
    assign _3035 = _3009 ? _3034 : _417;
    assign _5289 = ~ _3035;
    assign _5285 = _1384[15:8];
    assign _5283 = _1401[78:71];
    assign _5282 = _1395[78:71];
    assign _5281 = _1389[78:71];
    assign _5280 = _1031[78:71];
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
    assign _5286 = _1015 ? _5285 : _5284;
    assign _5287 = _5286 & _2991;
    assign _2990 = _1384[7:0];
    assign _2988 = _1401[70:63];
    assign _2987 = _1395[70:63];
    assign _2986 = _1389[70:63];
    assign _2985 = _1031[70:63];
    always @* begin
        case (f_winner)
        0:
            _2989 <= _2985;
        1:
            _2989 <= _2986;
        2:
            _2989 <= _2987;
        default:
            _2989 <= _2988;
        endcase
    end
    assign _2991 = _1015 ? _2990 : _2989;
    assign _5278 = ~ _2991;
    assign _5279 = f_pout & _5278;
    assign _5288 = _5279 | _5287;
    assign _5290 = _5288 & _5289;
    assign _5298 = _5290 | _5297;
    assign _2979 = _1332 == _2964;
    assign _2980 = _2979 | _1334;
    assign _2981 = _1835 & _2980;
    assign _5299 = _2981 ? _5298 : f_pout;
    assign _2008 = { gnd,
                     _170 };
    assign _2009 = _2008 < _401;
    assign _2006 = { gnd,
                     _168 };
    assign _2007 = _2006 < _401;
    assign _2010 = _2007 & _2009;
    assign _113 = host_crc_expect;
    assign _5271 = 32'b11111111111111111111111111111111;
    assign _3235 = 32'b11101101101110001000001100100000;
    assign _3233 = _3227[31:1];
    assign _3234 = { _1970,
                     _3233 };
    assign _3236 = _3234 ^ _3235;
    assign _3230 = _3227[31:1];
    assign _3231 = { _1970,
                     _3230 };
    assign _3223 = _3217[31:1];
    assign _3224 = { _1970,
                     _3223 };
    assign _3226 = _3224 ^ _3235;
    assign _3220 = _3217[31:1];
    assign _3221 = { _1970,
                     _3220 };
    assign _3213 = _3207[31:1];
    assign _3214 = { _1970,
                     _3213 };
    assign _3216 = _3214 ^ _3235;
    assign _3210 = _3207[31:1];
    assign _3211 = { _1970,
                     _3210 };
    assign _3203 = _3197[31:1];
    assign _3204 = { _1970,
                     _3203 };
    assign _3206 = _3204 ^ _3235;
    assign _3200 = _3197[31:1];
    assign _3201 = { _1970,
                     _3200 };
    assign _3193 = _3187[31:1];
    assign _3194 = { _1970,
                     _3193 };
    assign _3196 = _3194 ^ _3235;
    assign _3190 = _3187[31:1];
    assign _3191 = { _1970,
                     _3190 };
    assign _3183 = _3177[31:1];
    assign _3184 = { _1970,
                     _3183 };
    assign _3186 = _3184 ^ _3235;
    assign _3180 = _3177[31:1];
    assign _3181 = { _1970,
                     _3180 };
    assign _3173 = _3167[31:1];
    assign _3174 = { _1970,
                     _3173 };
    assign _3176 = _3174 ^ _3235;
    assign _3170 = _3167[31:1];
    assign _3171 = { _1970,
                     _3170 };
    assign _3163 = _3157[31:1];
    assign _3164 = { _1970,
                     _3163 };
    assign _3166 = _3164 ^ _3235;
    assign _3160 = _3157[31:1];
    assign _3161 = { _1970,
                     _3160 };
    assign _3154 = _371[127:120];
    assign _3153 = _371[119:112];
    assign _3152 = _371[111:104];
    assign _3151 = _371[103:96];
    assign _3150 = _371[95:88];
    assign _3149 = _371[87:80];
    assign _3148 = _371[79:72];
    assign _3147 = _371[71:64];
    assign _3146 = _371[63:56];
    assign _3145 = _371[55:48];
    assign _3144 = _371[47:40];
    assign _3143 = _371[39:32];
    assign _3142 = _371[31:24];
    assign _3141 = _371[23:16];
    assign _3140 = _371[15:8];
    assign _3139 = _371[7:0];
    assign _3136 = 13'b0000000000001;
    assign _3137 = f_sw_cnt - _3136;
    assign _3138 = _3137[3:0];
    always @* begin
        case (_3138)
        0:
            _3155 <= _3139;
        1:
            _3155 <= _3140;
        2:
            _3155 <= _3141;
        3:
            _3155 <= _3142;
        4:
            _3155 <= _3143;
        5:
            _3155 <= _3144;
        6:
            _3155 <= _3145;
        7:
            _3155 <= _3146;
        8:
            _3155 <= _3147;
        9:
            _3155 <= _3148;
        10:
            _3155 <= _3149;
        11:
            _3155 <= _3150;
        12:
            _3155 <= _3151;
        13:
            _3155 <= _3152;
        14:
            _3155 <= _3153;
        default:
            _3155 <= _3154;
        endcase
    end
    assign _3135 = 24'b000000000000000000000000;
    assign _3156 = { _3135,
                     _3155 };
    assign _3133 = f_sw_cnt == _2291;
    assign _3134 = ~ _3133;
    assign _3238 = _3134 ? _3237 : _3128;
    assign _3128 = _3123 ? _5271 : _3126;
    assign _3239 = f_sweeping ? _3238 : _3128;
    assign _114 = _3239;
    always @(posedge _379) begin
        if (_377)
            _3126 <= _5271;
        else
            _3126 <= _114;
    end
    assign _3157 = _3126 ^ _3156;
    assign _3158 = _3157[0:0];
    assign _3167 = _3158 ? _3166 : _3161;
    assign _3168 = _3167[0:0];
    assign _3177 = _3168 ? _3176 : _3171;
    assign _3178 = _3177[0:0];
    assign _3187 = _3178 ? _3186 : _3181;
    assign _3188 = _3187[0:0];
    assign _3197 = _3188 ? _3196 : _3191;
    assign _3198 = _3197[0:0];
    assign _3207 = _3198 ? _3206 : _3201;
    assign _3208 = _3207[0:0];
    assign _3217 = _3208 ? _3216 : _3211;
    assign _3218 = _3217[0:0];
    assign _3227 = _3218 ? _3226 : _3221;
    assign _3228 = _3227[0:0];
    assign _3237 = _3228 ? _3236 : _3231;
    assign _5272 = _3237 ^ _5271;
    assign f_sw_match = _5272 == _113;
    assign _5274 = f_sw_last ? f_sw_match : _5270;
    assign _5276 = _5258 ? _1970 : _5274;
    assign _5265 = f_store_we | _116;
    assign _5266 = _5265 | _4290;
    assign _5268 = _5266 ? _1970 : f_image_valid;
    assign _5270 = _3123 ? _1970 : _5268;
    assign f_sw_last = f_sw_cnt == _2024;
    assign _5261 = f_sw_last ? _1970 : _5254;
    assign _116 = host_crc_expect_we;
    assign _5255 = _393 | _370;
    assign _5256 = _5255 | _116;
    assign _5257 = _5256 | _4290;
    assign _5258 = f_sweeping & _5257;
    assign _5263 = _5258 ? _1970 : _5261;
    assign _3122 = ~ f_sweeping;
    assign _5247 = _1015 ? _2321 : _1007;
    assign _5243 = _3887 ? _2320 : _1007;
    assign _2236 = 2'b11;
    assign _5234 = f_policy == _2236;
    assign _5236 = _5234 ? _2964 : _1007;
    assign _5233 = f_policy == _2321;
    assign _5238 = _5233 ? _2320 : _5236;
    assign _5232 = f_policy == _2964;
    assign _5240 = _5232 ? _2964 : _5238;
    assign _5241 = f_viol_now ? _5240 : _1007;
    assign _1829 = f_chgmask3 & f_multi_eff;
    assign _1831 = _1829 == _417;
    assign _1822 = _1779 == _2273;
    assign _1817 = 16'b0000000000000000;
    assign _1818 = _1779 == _1817;
    assign _1819 = _1818 & _1799;
    assign _1816 = _1715 == _1775;
    assign _1820 = _1816 | _1819;
    assign _1823 = _1714 ? _1822 : _1820;
    assign _1813 = _1321[3:0];
    assign _1815 = _1813 == _420;
    assign _1824 = _1815 | _1823;
    assign _1811 = _1779 == _2273;
    assign _1807 = _1779 == _1817;
    assign _1808 = _1807 & _1799;
    assign _1805 = _1715 == _1775;
    assign _1809 = _1805 | _1808;
    assign _1812 = _1714 ? _1811 : _1809;
    assign _1803 = _1766 == _2273;
    always @(posedge _379) begin
        if (_377)
            _1797 <= _562;
        else
            _1797 <= _1758;
    end
    assign _1798 = { _2291,
                     _1797 };
    assign _1799 = _1712 < _1798;
    assign _1793 = _1766 == _1817;
    assign _1800 = _1793 & _1799;
    assign _1791 = _1715 == _1763;
    assign _1801 = _1791 | _1800;
    assign _1804 = _1714 ? _1803 : _1801;
    assign _1790 = _1401[104:103];
    always @* begin
        case (_1790)
        0:
            _1825 <= vdd;
        1:
            _1825 <= _1804;
        2:
            _1825 <= _1812;
        default:
            _1825 <= _1824;
        endcase
    end
    assign _1789 = ~ _1334;
    assign _1826 = _1789 | _1825;
    assign _1786 = _1401[62:62];
    assign _1784 = _1401[61:58];
    always @* begin
        case (_1784)
        0:
            _1785 <= vdd;
        1:
            _1785 <= _1308;
        2:
            _1785 <= _1312;
        3:
            _1785 <= _1316;
        4:
            _1785 <= _1318;
        5:
            _1785 <= _858;
        6:
            _1785 <= _1322;
        7:
            _1785 <= _1325;
        8:
            _1785 <= _767;
        9:
            _1785 <= _770;
        10:
            _1785 <= _773;
        11:
            _1785 <= _776;
        12:
            _1785 <= _755;
        13:
            _1785 <= _758;
        14:
            _1785 <= _761;
        default:
            _1785 <= _764;
        endcase
    end
    assign _1787 = _1785 ^ _1786;
    assign _1779 = _1401[57:42];
    assign _1781 = _1779 == _2273;
    assign _1774 = 17'b00000000000000000;
    assign _1770 = _1716[57:42];
    assign _1771 = { gnd,
                     _1770 };
    assign _1772 = _1771 + _1759;
    always @(posedge _379) begin
        if (_377)
            _1775 <= _1774;
        else
            _1775 <= _1772;
    end
    assign _1776 = _1775 < _1715;
    assign _1777 = ~ _1776;
    assign _1766 = _1401[41:26];
    assign _1768 = _1766 == _1817;
    assign _1750 = _1720[0:0];
    assign _1752 = _1750 ? _1270 : _562;
    assign _1747 = _1720[1:1];
    assign _1749 = _1747 ? _1249 : _562;
    assign _1753 = _1749 < _1752;
    assign _1754 = _1753 ? _1752 : _1749;
    assign _1742 = _1720[2:2];
    assign _1744 = _1742 ? _1226 : _562;
    assign _1739 = _1720[3:3];
    assign _1741 = _1739 ? _1205 : _562;
    assign _1745 = _1741 < _1744;
    assign _1746 = _1745 ? _1744 : _1741;
    assign _1755 = _1746 < _1754;
    assign _1756 = _1755 ? _1754 : _1746;
    assign _1732 = _1720[4:4];
    assign _1734 = _1732 ? _1180 : _562;
    assign _1729 = _1720[5:5];
    assign _1731 = _1729 ? _1159 : _562;
    assign _1735 = _1731 < _1734;
    assign _1736 = _1735 ? _1734 : _1731;
    assign _1724 = _1720[6:6];
    assign _1726 = _1724 ? _1136 : _562;
    assign _1720 = _1716[23:16];
    assign _1721 = _1720[7:7];
    assign _1723 = _1721 ? _1115 : _562;
    assign _1727 = _1723 < _1726;
    assign _1728 = _1727 ? _1726 : _1723;
    assign _1737 = _1728 < _1736;
    assign _1738 = _1737 ? _1736 : _1728;
    assign _1757 = _1738 < _1756;
    assign _1758 = _1757 ? _1756 : _1738;
    assign _1719 = 14'b00000000000000;
    assign _1759 = { _1719,
                     _1758 };
    assign _1716 = _1090[511:400];
    assign _1717 = _1716[41:26];
    assign _1718 = { gnd,
                     _1717 };
    assign _1760 = _1718 + _1759;
    always @(posedge _379) begin
        if (_377)
            _1763 <= _1774;
        else
            _1763 <= _1760;
    end
    assign _1715 = { gnd,
                     _1712 };
    assign _1764 = _1715 < _1763;
    assign _1765 = ~ _1764;
    assign _1769 = _1765 | _1768;
    assign _1778 = _1769 & _1777;
    assign _1711 = _1401[25:24];
    always @* begin
        case (_1711)
        0:
            _1712 <= _1063;
        1:
            _1712 <= _1066;
        2:
            _1712 <= _1069;
        default:
            _1712 <= _1069;
        endcase
    end
    assign _1714 = _1712 == _2273;
    assign _1782 = _1714 ? _1781 : _1778;
    assign _1705 = f_changed_all & f_chgmask3;
    assign _1707 = _1705 == _417;
    assign _1708 = ~ _1707;
    assign _1704 = f_chgmask3 == _417;
    assign _1709 = _1704 | _1708;
    assign _1698 = _1401[7:0];
    assign _1696 = _1401[15:8];
    assign _1697 = _1035 ^ _1696;
    assign _1699 = _1697 & _1698;
    assign _1701 = _1699 == _417;
    assign _1702 = f_valid3 & _1701;
    assign _1710 = _1702 & _1709;
    assign _1783 = _1710 & _1782;
    assign _1788 = _1783 & _1787;
    assign _1827 = _1788 & _1826;
    assign _1828 = f_in_eval & _1827;
    assign _1832 = _1828 & _1831;
    assign f_fire3 = _1832 & _1416;
    assign _1380 = f_chgmask0 & f_multi_eff;
    assign _1382 = _1380 == _417;
    assign _1368 = _1298 == _2273;
    assign _1364 = _1298 == _1817;
    assign _1365 = _1364 & _1345;
    assign _1362 = _1073 == _1294;
    assign _1366 = _1362 | _1365;
    assign _1369 = _1072 ? _1368 : _1366;
    assign _1359 = _1321[3:0];
    assign _1361 = _1359 == _420;
    assign _1370 = _1361 | _1369;
    assign _1357 = _1298 == _2273;
    assign _1353 = _1298 == _1817;
    assign _1354 = _1353 & _1345;
    assign _1351 = _1073 == _1294;
    assign _1355 = _1351 | _1354;
    assign _1358 = _1072 ? _1357 : _1355;
    assign _1349 = _1285 == _2273;
    always @(posedge _379) begin
        if (_377)
            _1343 <= _562;
        else
            _1343 <= _1277;
    end
    assign _1344 = { _2291,
                     _1343 };
    assign _1345 = _1070 < _1344;
    assign _1339 = _1285 == _1817;
    assign _1346 = _1339 & _1345;
    assign _1337 = _1073 == _1282;
    assign _1347 = _1337 | _1346;
    assign _1350 = _1072 ? _1349 : _1347;
    assign _1336 = _1031[104:103];
    always @* begin
        case (_1336)
        0:
            _1371 <= vdd;
        1:
            _1371 <= _1350;
        2:
            _1371 <= _1358;
        default:
            _1371 <= _1370;
        endcase
    end
    assign _1335 = ~ _1334;
    assign _1372 = _1335 | _1371;
    assign _1327 = _1031[62:62];
    assign _1303 = _1031[61:58];
    always @* begin
        case (_1303)
        0:
            _1326 <= vdd;
        1:
            _1326 <= _1308;
        2:
            _1326 <= _1312;
        3:
            _1326 <= _1316;
        4:
            _1326 <= _1318;
        5:
            _1326 <= _858;
        6:
            _1326 <= _1322;
        7:
            _1326 <= _1325;
        8:
            _1326 <= _767;
        9:
            _1326 <= _770;
        10:
            _1326 <= _773;
        11:
            _1326 <= _776;
        12:
            _1326 <= _755;
        13:
            _1326 <= _758;
        14:
            _1326 <= _761;
        default:
            _1326 <= _764;
        endcase
    end
    assign _1328 = _1326 ^ _1327;
    assign _1298 = _1031[57:42];
    assign _1300 = _1298 == _2273;
    assign _1289 = _1091[57:42];
    assign _1290 = { gnd,
                     _1289 };
    assign _1291 = _1290 + _1278;
    always @(posedge _379) begin
        if (_377)
            _1294 <= _1774;
        else
            _1294 <= _1291;
    end
    assign _1295 = _1294 < _1073;
    assign _1296 = ~ _1295;
    assign _1285 = _1031[41:26];
    assign _1287 = _1285 == _1817;
    assign _1251 = _1095[0:0];
    assign _1271 = _1251 ? _1270 : _562;
    assign _1230 = _1095[1:1];
    assign _1250 = _1230 ? _1249 : _562;
    assign _1272 = _1250 < _1271;
    assign _1273 = _1272 ? _1271 : _1250;
    assign _1207 = _1095[2:2];
    assign _1227 = _1207 ? _1226 : _562;
    assign _1186 = _1095[3:3];
    assign _1206 = _1186 ? _1205 : _562;
    assign _1228 = _1206 < _1227;
    assign _1229 = _1228 ? _1227 : _1206;
    assign _1274 = _1229 < _1273;
    assign _1275 = _1274 ? _1273 : _1229;
    assign _1161 = _1095[4:4];
    assign _1181 = _1161 ? _1180 : _562;
    assign _1140 = _1095[5:5];
    assign _1160 = _1140 ? _1159 : _562;
    assign _1182 = _1160 < _1181;
    assign _1183 = _1182 ? _1181 : _1160;
    assign _1117 = _1095[6:6];
    assign _1137 = _1117 ? _1136 : _562;
    assign _1095 = _1091[23:16];
    assign _1096 = _1095[7:7];
    assign _1116 = _1096 ? _1115 : _562;
    assign _1138 = _1116 < _1137;
    assign _1139 = _1138 ? _1137 : _1116;
    assign _1184 = _1139 < _1183;
    assign _1185 = _1184 ? _1183 : _1139;
    assign _1276 = _1185 < _1275;
    assign _1277 = _1276 ? _1275 : _1185;
    assign _1278 = { _1719,
                     _1277 };
    assign _1091 = _1090[175:64];
    assign _1092 = _1091[41:26];
    assign _1093 = { gnd,
                     _1092 };
    assign _1279 = _1093 + _1278;
    always @(posedge _379) begin
        if (_377)
            _1282 <= _1774;
        else
            _1282 <= _1279;
    end
    assign _1073 = { gnd,
                     _1070 };
    assign _1283 = _1073 < _1282;
    assign _1284 = ~ _1283;
    assign _1288 = _1284 | _1287;
    assign _1297 = _1288 & _1296;
    assign _1060 = _1031[25:24];
    always @* begin
        case (_1060)
        0:
            _1070 <= _1063;
        1:
            _1070 <= _1066;
        2:
            _1070 <= _1069;
        default:
            _1070 <= _1069;
        endcase
    end
    assign _1072 = _1070 == _2273;
    assign _1301 = _1072 ? _1300 : _1297;
    assign _1054 = f_changed_all & f_chgmask0;
    assign _1056 = _1054 == _417;
    assign _1057 = ~ _1056;
    assign _1045 = f_chgmask0 == _417;
    assign _1058 = _1045 | _1057;
    assign _1038 = _1031[7:0];
    assign _1036 = _1031[15:8];
    assign _1037 = _1035 ^ _1036;
    assign _1039 = _1037 & _1038;
    assign _1041 = _1039 == _417;
    assign _1019 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    assign _5217 = f_beat + _592;
    assign _5213 = _3887 ? _562 : f_beat;
    assign _5208 = f_policy == _2321;
    assign _5210 = _5208 ? _562 : f_beat;
    assign _2227 = f_changed_all & f_watch;
    assign _2229 = _2227 == _417;
    assign _2230 = ~ _2229;
    assign _2225 = ~ _1834;
    assign _2226 = f_in_eval & _2225;
    assign f_unexp_now = _2226 & _2230;
    assign _3243 = ~ f_amb_now;
    assign _3244 = _2224 & _3243;
    assign _3246 = _3244 ? _1972 : _3242;
    assign _3247 = _1834 ? _3242 : _3246;
    assign _3242 = _1835 ? _1970 : _2222;
    assign _3240 = _1007 == _2321;
    assign _3248 = _3240 ? _3247 : _3242;
    assign _117 = _3248;
    always @(posedge _379) begin
        if (_377)
            _2222 <= _1970;
        else
            _2222 <= _117;
    end
    assign _2223 = ~ _2222;
    assign _5199 = 16'b0000000000000001;
    assign _5200 = _1063 + _5199;
    assign _5196 = _1063 == _2273;
    assign _5197 = ~ _5196;
    assign _5198 = _5157 & _5197;
    assign _5201 = _5198 ? _5200 : _1063;
    assign _5141 = _1384[26:24];
    assign _5139 = _1401[93:91];
    assign _5138 = _1395[93:91];
    assign _5137 = _1389[93:91];
    assign _5136 = _1031[93:91];
    assign _1690 = f_chgmask2 & f_multi_eff;
    assign _1692 = _1690 == _417;
    assign _1683 = _1640 == _2273;
    assign _1679 = _1640 == _1817;
    assign _1680 = _1679 & _1660;
    assign _1677 = _1576 == _1636;
    assign _1681 = _1677 | _1680;
    assign _1684 = _1575 ? _1683 : _1681;
    assign _1674 = _1321[3:0];
    assign _1676 = _1674 == _420;
    assign _1685 = _1676 | _1684;
    assign _1672 = _1640 == _2273;
    assign _1668 = _1640 == _1817;
    assign _1669 = _1668 & _1660;
    assign _1666 = _1576 == _1636;
    assign _1670 = _1666 | _1669;
    assign _1673 = _1575 ? _1672 : _1670;
    assign _1664 = _1627 == _2273;
    always @(posedge _379) begin
        if (_377)
            _1658 <= _562;
        else
            _1658 <= _1619;
    end
    assign _1659 = { _2291,
                     _1658 };
    assign _1660 = _1573 < _1659;
    assign _1654 = _1627 == _1817;
    assign _1661 = _1654 & _1660;
    assign _1652 = _1576 == _1624;
    assign _1662 = _1652 | _1661;
    assign _1665 = _1575 ? _1664 : _1662;
    assign _1651 = _1395[104:103];
    always @* begin
        case (_1651)
        0:
            _1686 <= vdd;
        1:
            _1686 <= _1665;
        2:
            _1686 <= _1673;
        default:
            _1686 <= _1685;
        endcase
    end
    assign _1650 = ~ _1334;
    assign _1687 = _1650 | _1686;
    assign _1647 = _1395[62:62];
    assign _1645 = _1395[61:58];
    always @* begin
        case (_1645)
        0:
            _1646 <= vdd;
        1:
            _1646 <= _1308;
        2:
            _1646 <= _1312;
        3:
            _1646 <= _1316;
        4:
            _1646 <= _1318;
        5:
            _1646 <= _858;
        6:
            _1646 <= _1322;
        7:
            _1646 <= _1325;
        8:
            _1646 <= _767;
        9:
            _1646 <= _770;
        10:
            _1646 <= _773;
        11:
            _1646 <= _776;
        12:
            _1646 <= _755;
        13:
            _1646 <= _758;
        14:
            _1646 <= _761;
        default:
            _1646 <= _764;
        endcase
    end
    assign _1648 = _1646 ^ _1647;
    assign _1640 = _1395[57:42];
    assign _1642 = _1640 == _2273;
    assign _1631 = _1577[57:42];
    assign _1632 = { gnd,
                     _1631 };
    assign _1633 = _1632 + _1620;
    always @(posedge _379) begin
        if (_377)
            _1636 <= _1774;
        else
            _1636 <= _1633;
    end
    assign _1637 = _1636 < _1576;
    assign _1638 = ~ _1637;
    assign _1627 = _1395[41:26];
    assign _1629 = _1627 == _1817;
    assign _1611 = _1581[0:0];
    assign _1613 = _1611 ? _1270 : _562;
    assign _1608 = _1581[1:1];
    assign _1610 = _1608 ? _1249 : _562;
    assign _1614 = _1610 < _1613;
    assign _1615 = _1614 ? _1613 : _1610;
    assign _1603 = _1581[2:2];
    assign _1605 = _1603 ? _1226 : _562;
    assign _1600 = _1581[3:3];
    assign _1602 = _1600 ? _1205 : _562;
    assign _1606 = _1602 < _1605;
    assign _1607 = _1606 ? _1605 : _1602;
    assign _1616 = _1607 < _1615;
    assign _1617 = _1616 ? _1615 : _1607;
    assign _1593 = _1581[4:4];
    assign _1595 = _1593 ? _1180 : _562;
    assign _1590 = _1581[5:5];
    assign _1592 = _1590 ? _1159 : _562;
    assign _1596 = _1592 < _1595;
    assign _1597 = _1596 ? _1595 : _1592;
    assign _1585 = _1581[6:6];
    assign _1587 = _1585 ? _1136 : _562;
    assign _1581 = _1577[23:16];
    assign _1582 = _1581[7:7];
    assign _1584 = _1582 ? _1115 : _562;
    assign _1588 = _1584 < _1587;
    assign _1589 = _1588 ? _1587 : _1584;
    assign _1598 = _1589 < _1597;
    assign _1599 = _1598 ? _1597 : _1589;
    assign _1618 = _1599 < _1617;
    assign _1619 = _1618 ? _1617 : _1599;
    assign _1620 = { _1719,
                     _1619 };
    assign _1577 = _1090[399:288];
    assign _1578 = _1577[41:26];
    assign _1579 = { gnd,
                     _1578 };
    assign _1621 = _1579 + _1620;
    always @(posedge _379) begin
        if (_377)
            _1624 <= _1774;
        else
            _1624 <= _1621;
    end
    assign _1576 = { gnd,
                     _1573 };
    assign _1625 = _1576 < _1624;
    assign _1626 = ~ _1625;
    assign _1630 = _1626 | _1629;
    assign _1639 = _1630 & _1638;
    assign _1572 = _1395[25:24];
    always @* begin
        case (_1572)
        0:
            _1573 <= _1063;
        1:
            _1573 <= _1066;
        2:
            _1573 <= _1069;
        default:
            _1573 <= _1069;
        endcase
    end
    assign _1575 = _1573 == _2273;
    assign _1643 = _1575 ? _1642 : _1639;
    assign _1566 = f_changed_all & f_chgmask2;
    assign _1568 = _1566 == _417;
    assign _1569 = ~ _1568;
    assign _1565 = f_chgmask2 == _417;
    assign _1570 = _1565 | _1569;
    assign _1559 = _1395[7:0];
    assign _1557 = _1395[15:8];
    assign _1558 = _1035 ^ _1557;
    assign _1560 = _1558 & _1559;
    assign _1562 = _1560 == _417;
    assign _1563 = f_valid2 & _1562;
    assign _1571 = _1563 & _1570;
    assign _1644 = _1571 & _1643;
    assign _1649 = _1644 & _1648;
    assign _1688 = _1649 & _1687;
    assign _1689 = f_in_eval & _1688;
    assign _1693 = _1689 & _1692;
    assign f_fire2 = _1693 & _1416;
    assign _1838 = f_fire2 ? _2321 : _2236;
    assign _1415 = f_policy == _2320;
    assign f_chgmask3 = _1401[23:16];
    assign f_valid3 = _1401[111:111];
    assign _1405 = f_valid3 ? f_chgmask3 : _417;
    assign f_chgmask2 = _1395[23:16];
    assign f_valid2 = _1395[111:111];
    assign _1399 = f_valid2 ? f_chgmask2 : _417;
    assign _1393 = f_valid1 ? f_chgmask1 : _417;
    assign f_chgmask0 = _1031[23:16];
    assign _1387 = f_valid0 ? f_chgmask0 : _417;
    assign f_watch = _1384[57:50];
    assign _1388 = f_watch | _1387;
    assign _1394 = _1388 | _1393;
    assign _1400 = _1394 | _1399;
    assign f_relevant = _1400 | _1405;
    assign _1407 = f_multi_eff & f_relevant;
    assign _1409 = _1407 == _417;
    assign _1410 = ~ _1409;
    assign f_amb_now = f_in_eval & _1410;
    assign _1412 = ~ f_amb_now;
    assign _1416 = _1412 | _1415;
    assign _1378 = _1048 & f_chg_now;
    assign _3253 = _1048 & f_chg_now;
    assign _3254 = _1377 | _3253;
    assign _3250 = _1007 == _2321;
    assign _3252 = _3250 ? _417 : _1377;
    assign _3249 = _1007 == _2320;
    assign _3255 = _3249 ? _3254 : _3252;
    assign _3257 = _2065 ? _417 : _3255;
    assign _118 = _3257;
    always @(posedge _379) begin
        if (_377)
            _1377 <= _417;
        else
            _1377 <= _118;
    end
    assign f_multi_eff = _1377 | _1378;
    assign _1551 = f_chgmask1 & f_multi_eff;
    assign _1553 = _1551 == _417;
    assign _1544 = _1501 == _2273;
    assign _1540 = _1501 == _1817;
    assign _1541 = _1540 & _1521;
    assign _1538 = _1437 == _1497;
    assign _1542 = _1538 | _1541;
    assign _1545 = _1436 ? _1544 : _1542;
    assign _1535 = _1321[3:0];
    assign _1537 = _1535 == _420;
    assign _1546 = _1537 | _1545;
    assign _1533 = _1501 == _2273;
    assign _1529 = _1501 == _1817;
    assign _1530 = _1529 & _1521;
    assign _1527 = _1437 == _1497;
    assign _1531 = _1527 | _1530;
    assign _1534 = _1436 ? _1533 : _1531;
    assign _1525 = _1488 == _2273;
    always @(posedge _379) begin
        if (_377)
            _1519 <= _562;
        else
            _1519 <= _1480;
    end
    assign _1520 = { _2291,
                     _1519 };
    assign _1521 = _1434 < _1520;
    assign _1515 = _1488 == _1817;
    assign _1522 = _1515 & _1521;
    assign _1513 = _1437 == _1485;
    assign _1523 = _1513 | _1522;
    assign _1526 = _1436 ? _1525 : _1523;
    assign _1512 = _1389[104:103];
    always @* begin
        case (_1512)
        0:
            _1547 <= vdd;
        1:
            _1547 <= _1526;
        2:
            _1547 <= _1534;
        default:
            _1547 <= _1546;
        endcase
    end
    assign _120 = host_role;
    assign _3258 = _2065 ? _120 : _1332;
    assign _121 = _3258;
    always @(posedge _379) begin
        if (_377)
            _1332 <= _2964;
        else
            _1332 <= _121;
    end
    assign _1334 = _1332 == _2321;
    assign _1511 = ~ _1334;
    assign _1548 = _1511 | _1547;
    assign _1508 = _1389[62:62];
    assign _3262 = _746 ? _1972 : _3260;
    assign _3260 = _716 ? _1972 : _764;
    assign _3263 = _701 ? _3262 : _3260;
    assign _3265 = _603 ? _1970 : _3263;
    assign _3267 = _601 ? _1970 : _3265;
    assign _122 = _3267;
    always @(posedge _379) begin
        if (_377)
            _764 <= _1970;
        else
            _764 <= _122;
    end
    assign _3274 = _3273 ^ _127;
    assign _3275 = _3274 & _125;
    assign _3277 = _3275 == _1817;
    assign _3268 = ~ _281;
    assign _3278 = _3268 & _3277;
    assign _3280 = _3278 ? _1972 : _761;
    assign _3281 = _891 ? _3280 : _761;
    assign _3282 = _746 ? _761 : _3281;
    assign _3283 = _701 ? _3282 : _761;
    assign _3285 = _603 ? _1970 : _3283;
    assign _3287 = _601 ? _1970 : _3285;
    assign _123 = _3287;
    always @(posedge _379) begin
        if (_377)
            _761 <= _1970;
        else
            _761 <= _123;
    end
    assign _125 = host_lane1_sync_mask;
    assign _127 = host_lane1_sync;
    assign _3325 = g_crc[31:16];
    assign _3326 = _3325 ^ _127;
    assign _3327 = _3326 & _125;
    assign _3329 = _3327 == _1817;
    assign _3300 = _737 == _3299;
    assign _3301 = ~ _3300;
    assign _3303 = _3294 ? _3302 : g_crc_bad;
    assign _3304 = _891 ? _3303 : g_crc_bad;
    assign _3305 = _746 ? g_crc_bad : _3304;
    assign _3306 = _701 ? _3305 : g_crc_bad;
    assign _3308 = _603 ? _1970 : _3306;
    assign _128 = _3308;
    always @(posedge _379) begin
        if (_377)
            g_crc_bad <= _1970;
        else
            g_crc_bad <= _128;
    end
    assign _3302 = g_crc_bad | _3301;
    assign _3319 = ~ _3302;
    assign _3317 = 6'b000001;
    assign _3318 = g_left == _3317;
    assign _3320 = _3318 ? _3319 : _758;
    assign _3321 = _3294 ? _3320 : _758;
    assign _3322 = _891 ? _3321 : _758;
    assign _3323 = _746 ? _758 : _3322;
    assign _3324 = _701 ? _3323 : _758;
    assign _3312 = ~ _601;
    assign _3310 = ~ _603;
    assign _3309 = _921 & _281;
    assign _3311 = _3309 & _3310;
    assign _3313 = _3311 & _3312;
    assign _129 = _3313;
    always @(posedge _379) begin
        if (_377)
            g_resid_chk <= _1970;
        else
            g_resid_chk <= _129;
    end
    assign _3330 = g_resid_chk ? _3329 : _3324;
    assign _3332 = _603 ? _1970 : _3330;
    assign _3334 = _601 ? _1970 : _3332;
    assign _130 = _3334;
    always @(posedge _379) begin
        if (_377)
            _758 <= _1970;
        else
            _758 <= _130;
    end
    assign _3338 = _591 ? _1972 : _3336;
    assign _3336 = _560 ? _1972 : _776;
    assign _3339 = _545 ? _3338 : _3336;
    assign _3341 = _444 ? _1970 : _3339;
    assign _3343 = _442 ? _1970 : _3341;
    assign _131 = _3343;
    always @(posedge _379) begin
        if (_377)
            _776 <= _1970;
        else
            _776 <= _131;
    end
    assign _3350 = _3349 ^ _136;
    assign _3351 = _3350 & _134;
    assign _3353 = _3351 == _1817;
    assign _3344 = ~ _334;
    assign _3354 = _3344 & _3353;
    assign _3356 = _3354 ? _1972 : _773;
    assign _3357 = _779 ? _3356 : _773;
    assign _3358 = _591 ? _773 : _3357;
    assign _3359 = _545 ? _3358 : _773;
    assign _3361 = _444 ? _1970 : _3359;
    assign _3363 = _442 ? _1970 : _3361;
    assign _132 = _3363;
    always @(posedge _379) begin
        if (_377)
            _773 <= _1970;
        else
            _773 <= _132;
    end
    assign _134 = host_lane0_sync_mask;
    assign _136 = host_lane0_sync;
    assign _3401 = g_crc_0[31:16];
    assign _3402 = _3401 ^ _136;
    assign _3403 = _3402 & _134;
    assign _3405 = _3403 == _1817;
    assign _3376 = _581 == _3375;
    assign _3377 = ~ _3376;
    assign _3379 = _3370 ? _3378 : g_crc_bad_0;
    assign _3380 = _779 ? _3379 : g_crc_bad_0;
    assign _3381 = _591 ? g_crc_bad_0 : _3380;
    assign _3382 = _545 ? _3381 : g_crc_bad_0;
    assign _3384 = _444 ? _1970 : _3382;
    assign _137 = _3384;
    always @(posedge _379) begin
        if (_377)
            g_crc_bad_0 <= _1970;
        else
            g_crc_bad_0 <= _137;
    end
    assign _3378 = g_crc_bad_0 | _3377;
    assign _3395 = ~ _3378;
    assign _3394 = g_left_0 == _3317;
    assign _3396 = _3394 ? _3395 : _770;
    assign _3397 = _3370 ? _3396 : _770;
    assign _3398 = _779 ? _3397 : _770;
    assign _3399 = _591 ? _770 : _3398;
    assign _3400 = _545 ? _3399 : _770;
    assign _3388 = ~ _442;
    assign _3386 = ~ _444;
    assign _3385 = _809 & _334;
    assign _3387 = _3385 & _3386;
    assign _3389 = _3387 & _3388;
    assign _138 = _3389;
    always @(posedge _379) begin
        if (_377)
            g_resid_chk_0 <= _1970;
        else
            g_resid_chk_0 <= _138;
    end
    assign _3406 = g_resid_chk_0 ? _3405 : _3400;
    assign _3408 = _444 ? _1970 : _3406;
    assign _3410 = _442 ? _1970 : _3408;
    assign _139 = _3410;
    always @(posedge _379) begin
        if (_377)
            _770 <= _1970;
        else
            _770 <= _139;
    end
    assign _141 = host_match_addr;
    assign _1324 = _141[6:0];
    assign _1323 = _1315[7:1];
    assign _1325 = _1323 == _1324;
    assign _1320 = 16'b1010110011100001;
    assign _3415 = _1321[10:10];
    assign _3414 = _1321[12:12];
    assign _3416 = _3414 ^ _3415;
    assign _3413 = _1321[13:13];
    assign _3417 = _3413 ^ _3416;
    assign _3412 = _1321[15:15];
    assign _3418 = _3412 ^ _3417;
    assign _3411 = _1321[14:0];
    assign _3419 = { _3411,
                     _3418 };
    assign _142 = _3419;
    always @(posedge _379) begin
        if (_377)
            _1321 <= _1320;
        else
            _1321 <= _142;
    end
    assign _1322 = _1321[0:0];
    assign _857 = 6'b100000;
    assign _3436 = 6'b000000;
    assign _3432 = _146 + _3317;
    assign _3430 = _146 - _3317;
    assign _3433 = _2753 ? _3432 : _3430;
    assign _2751 = _146 == _3436;
    assign _2760 = ~ _2751;
    assign _144 = host_rx_pop;
    assign _2761 = _144 & _2760;
    assign _2752 = ~ _858;
    assign _3426 = ~ _3425;
    assign _3422 = _1004 | f_eng_push;
    assign _3420 = _890 | _968;
    assign _3421 = _856 | _3420;
    assign _3423 = _3421 | _3422;
    assign _3427 = _3423 & _3426;
    assign f_rx_push = _3427;
    assign _2753 = f_rx_push & _2752;
    assign _3428 = _2753 ^ _2761;
    assign _3434 = _3428 ? _3433 : _146;
    always @(posedge _379) begin
        if (_377)
            _3437 <= _3436;
        else
            _3437 <= _3434;
    end
    assign _146 = _3437;
    assign _858 = _146 == _857;
    assign _1316 = _1315[0:0];
    assign _3654 = _1311[7:1];
    assign _3655 = { vdd,
                     _3654 };
    assign _3652 = _3644[7:7];
    assign _3651 = _3644[6:6];
    assign _3650 = _3644[5:5];
    assign _3649 = _3644[4:4];
    assign _3648 = _3644[3:3];
    assign _3647 = _3644[2:2];
    assign _3646 = _3644[1:1];
    assign _3645 = _3644[0:0];
    assign _3653 = { _3645,
                     _3646,
                     _3647,
                     _3648,
                     _3649,
                     _3650,
                     _3651,
                     _3652 };
    assign _3644 = _1318 ? _879 : _3642;
    always @* begin
        case (_1928)
        0:
            _3656 <= _1311;
        1:
            _3656 <= _3644;
        2:
            _3656 <= _3653;
        default:
            _3656 <= _3655;
        endcase
    end
    assign _3657 = _1835 ? _3656 : _1311;
    assign _147 = _3657;
    always @(posedge _379) begin
        if (_377)
            _1311 <= _417;
        else
            _1311 <= _147;
    end
    assign _1312 = _1311[0:0];
    assign _3668 = 8'b00001000;
    assign _3667 = 8'b00000111;
    assign _3666 = _1306 - _883;
    assign _3663 = _1384[30:29];
    assign _3661 = _1401[99:98];
    assign _3660 = _1395[99:98];
    assign _3659 = _1389[99:98];
    assign _3658 = _1031[99:98];
    always @* begin
        case (f_winner)
        0:
            _3662 <= _3658;
        1:
            _3662 <= _3659;
        2:
            _3662 <= _3660;
        default:
            _3662 <= _3661;
        endcase
    end
    assign _3664 = _1015 ? _3663 : _3662;
    always @* begin
        case (_3664)
        0:
            _3669 <= _1306;
        1:
            _3669 <= _3666;
        2:
            _3669 <= _3667;
        default:
            _3669 <= _3668;
        endcase
    end
    assign _3670 = _1835 ? _3669 : _1306;
    assign _148 = _3670;
    always @(posedge _379) begin
        if (_377)
            _1306 <= _417;
        else
            _1306 <= _148;
    end
    assign _1308 = _1306 == _417;
    assign _1506 = _1389[61:58];
    always @* begin
        case (_1506)
        0:
            _1507 <= vdd;
        1:
            _1507 <= _1308;
        2:
            _1507 <= _1312;
        3:
            _1507 <= _1316;
        4:
            _1507 <= _1318;
        5:
            _1507 <= _858;
        6:
            _1507 <= _1322;
        7:
            _1507 <= _1325;
        8:
            _1507 <= _767;
        9:
            _1507 <= _770;
        10:
            _1507 <= _773;
        11:
            _1507 <= _776;
        12:
            _1507 <= _755;
        13:
            _1507 <= _758;
        14:
            _1507 <= _761;
        default:
            _1507 <= _764;
        endcase
    end
    assign _1509 = _1507 ^ _1508;
    assign _1501 = _1389[57:42];
    assign _1503 = _1501 == _2273;
    assign _1492 = _1438[57:42];
    assign _1493 = { gnd,
                     _1492 };
    assign _1494 = _1493 + _1481;
    always @(posedge _379) begin
        if (_377)
            _1497 <= _1774;
        else
            _1497 <= _1494;
    end
    assign _1498 = _1497 < _1437;
    assign _1499 = ~ _1498;
    assign _1488 = _1389[41:26];
    assign _1490 = _1488 == _1817;
    assign _1266 = _1262 + _592;
    assign _3685 = _1262 + _592;
    assign _3681 = _1262 == _2032;
    assign _3682 = ~ _3681;
    assign _3679 = _1048[0:0];
    assign _3683 = _3679 & _3682;
    assign _3686 = _3683 ? _3685 : _1262;
    assign _3676 = _1048[0:0];
    assign _3677 = ~ _3676;
    assign _3675 = f_chg_now[0:0];
    assign _3678 = _3675 & _3677;
    assign _3688 = _3678 ? _592 : _3686;
    assign _3672 = _1007 == _2321;
    assign _3674 = _3672 ? _562 : _1262;
    assign _3671 = _1007 == _2320;
    assign _3689 = _3671 ? _3688 : _3674;
    assign _149 = _3689;
    always @(posedge _379) begin
        if (_377)
            _1262 <= _562;
        else
            _1262 <= _149;
    end
    assign _1264 = _1262 == _2032;
    assign _1267 = _1264 ? _1262 : _1266;
    assign _1257 = _1048[0:0];
    assign _1258 = ~ _1257;
    assign _1256 = f_chg_now[0:0];
    assign _1259 = _1256 & _1258;
    assign _1269 = _1259 ? _592 : _1267;
    assign _1253 = f_changed_all[0:0];
    assign _1254 = f_in_fetch & _1253;
    assign _1270 = _1254 ? _1269 : _562;
    assign _1472 = _1442[0:0];
    assign _1474 = _1472 ? _1270 : _562;
    assign _1245 = _1241 + _592;
    assign _3704 = _1241 + _592;
    assign _3700 = _1241 == _2032;
    assign _3701 = ~ _3700;
    assign _3698 = _1048[1:1];
    assign _3702 = _3698 & _3701;
    assign _3705 = _3702 ? _3704 : _1241;
    assign _3695 = _1048[1:1];
    assign _3696 = ~ _3695;
    assign _3694 = f_chg_now[1:1];
    assign _3697 = _3694 & _3696;
    assign _3707 = _3697 ? _592 : _3705;
    assign _3691 = _1007 == _2321;
    assign _3693 = _3691 ? _562 : _1241;
    assign _3690 = _1007 == _2320;
    assign _3708 = _3690 ? _3707 : _3693;
    assign _150 = _3708;
    always @(posedge _379) begin
        if (_377)
            _1241 <= _562;
        else
            _1241 <= _150;
    end
    assign _1243 = _1241 == _2032;
    assign _1246 = _1243 ? _1241 : _1245;
    assign _1236 = _1048[1:1];
    assign _1237 = ~ _1236;
    assign _1235 = f_chg_now[1:1];
    assign _1238 = _1235 & _1237;
    assign _1248 = _1238 ? _592 : _1246;
    assign _1232 = f_changed_all[1:1];
    assign _1233 = f_in_fetch & _1232;
    assign _1249 = _1233 ? _1248 : _562;
    assign _1469 = _1442[1:1];
    assign _1471 = _1469 ? _1249 : _562;
    assign _1475 = _1471 < _1474;
    assign _1476 = _1475 ? _1474 : _1471;
    assign _1222 = _1218 + _592;
    assign _3723 = _1218 + _592;
    assign _3719 = _1218 == _2032;
    assign _3720 = ~ _3719;
    assign _3717 = _1048[2:2];
    assign _3721 = _3717 & _3720;
    assign _3724 = _3721 ? _3723 : _1218;
    assign _3714 = _1048[2:2];
    assign _3715 = ~ _3714;
    assign _3713 = f_chg_now[2:2];
    assign _3716 = _3713 & _3715;
    assign _3726 = _3716 ? _592 : _3724;
    assign _3710 = _1007 == _2321;
    assign _3712 = _3710 ? _562 : _1218;
    assign _3709 = _1007 == _2320;
    assign _3727 = _3709 ? _3726 : _3712;
    assign _151 = _3727;
    always @(posedge _379) begin
        if (_377)
            _1218 <= _562;
        else
            _1218 <= _151;
    end
    assign _1220 = _1218 == _2032;
    assign _1223 = _1220 ? _1218 : _1222;
    assign _1213 = _1048[2:2];
    assign _1214 = ~ _1213;
    assign _1212 = f_chg_now[2:2];
    assign _1215 = _1212 & _1214;
    assign _1225 = _1215 ? _592 : _1223;
    assign _1209 = f_changed_all[2:2];
    assign _1210 = f_in_fetch & _1209;
    assign _1226 = _1210 ? _1225 : _562;
    assign _1464 = _1442[2:2];
    assign _1466 = _1464 ? _1226 : _562;
    assign _1201 = _1197 + _592;
    assign _3742 = _1197 + _592;
    assign _3738 = _1197 == _2032;
    assign _3739 = ~ _3738;
    assign _3736 = _1048[3:3];
    assign _3740 = _3736 & _3739;
    assign _3743 = _3740 ? _3742 : _1197;
    assign _3733 = _1048[3:3];
    assign _3734 = ~ _3733;
    assign _3732 = f_chg_now[3:3];
    assign _3735 = _3732 & _3734;
    assign _3745 = _3735 ? _592 : _3743;
    assign _3729 = _1007 == _2321;
    assign _3731 = _3729 ? _562 : _1197;
    assign _3728 = _1007 == _2320;
    assign _3746 = _3728 ? _3745 : _3731;
    assign _152 = _3746;
    always @(posedge _379) begin
        if (_377)
            _1197 <= _562;
        else
            _1197 <= _152;
    end
    assign _1199 = _1197 == _2032;
    assign _1202 = _1199 ? _1197 : _1201;
    assign _1192 = _1048[3:3];
    assign _1193 = ~ _1192;
    assign _1191 = f_chg_now[3:3];
    assign _1194 = _1191 & _1193;
    assign _1204 = _1194 ? _592 : _1202;
    assign _1188 = f_changed_all[3:3];
    assign _1189 = f_in_fetch & _1188;
    assign _1205 = _1189 ? _1204 : _562;
    assign _1461 = _1442[3:3];
    assign _1463 = _1461 ? _1205 : _562;
    assign _1467 = _1463 < _1466;
    assign _1468 = _1467 ? _1466 : _1463;
    assign _1477 = _1468 < _1476;
    assign _1478 = _1477 ? _1476 : _1468;
    assign _1176 = _1172 + _592;
    assign _3761 = _1172 + _592;
    assign _3757 = _1172 == _2032;
    assign _3758 = ~ _3757;
    assign _3755 = _1048[4:4];
    assign _3759 = _3755 & _3758;
    assign _3762 = _3759 ? _3761 : _1172;
    assign _3752 = _1048[4:4];
    assign _3753 = ~ _3752;
    assign _3751 = f_chg_now[4:4];
    assign _3754 = _3751 & _3753;
    assign _3764 = _3754 ? _592 : _3762;
    assign _3748 = _1007 == _2321;
    assign _3750 = _3748 ? _562 : _1172;
    assign _3747 = _1007 == _2320;
    assign _3765 = _3747 ? _3764 : _3750;
    assign _153 = _3765;
    always @(posedge _379) begin
        if (_377)
            _1172 <= _562;
        else
            _1172 <= _153;
    end
    assign _1174 = _1172 == _2032;
    assign _1177 = _1174 ? _1172 : _1176;
    assign _1167 = _1048[4:4];
    assign _1168 = ~ _1167;
    assign _1166 = f_chg_now[4:4];
    assign _1169 = _1166 & _1168;
    assign _1179 = _1169 ? _592 : _1177;
    assign _1163 = f_changed_all[4:4];
    assign _1164 = f_in_fetch & _1163;
    assign _1180 = _1164 ? _1179 : _562;
    assign _1454 = _1442[4:4];
    assign _1456 = _1454 ? _1180 : _562;
    assign _1155 = _1151 + _592;
    assign _3780 = _1151 + _592;
    assign _3776 = _1151 == _2032;
    assign _3777 = ~ _3776;
    assign _3774 = _1048[5:5];
    assign _3778 = _3774 & _3777;
    assign _3781 = _3778 ? _3780 : _1151;
    assign _3771 = _1048[5:5];
    assign _3772 = ~ _3771;
    assign _3770 = f_chg_now[5:5];
    assign _3773 = _3770 & _3772;
    assign _3783 = _3773 ? _592 : _3781;
    assign _3767 = _1007 == _2321;
    assign _3769 = _3767 ? _562 : _1151;
    assign _3766 = _1007 == _2320;
    assign _3784 = _3766 ? _3783 : _3769;
    assign _154 = _3784;
    always @(posedge _379) begin
        if (_377)
            _1151 <= _562;
        else
            _1151 <= _154;
    end
    assign _1153 = _1151 == _2032;
    assign _1156 = _1153 ? _1151 : _1155;
    assign _1146 = _1048[5:5];
    assign _1147 = ~ _1146;
    assign _1145 = f_chg_now[5:5];
    assign _1148 = _1145 & _1147;
    assign _1158 = _1148 ? _592 : _1156;
    assign _1142 = f_changed_all[5:5];
    assign _1143 = f_in_fetch & _1142;
    assign _1159 = _1143 ? _1158 : _562;
    assign _1451 = _1442[5:5];
    assign _1453 = _1451 ? _1159 : _562;
    assign _1457 = _1453 < _1456;
    assign _1458 = _1457 ? _1456 : _1453;
    assign _1132 = _1128 + _592;
    assign _3799 = _1128 + _592;
    assign _3795 = _1128 == _2032;
    assign _3796 = ~ _3795;
    assign _3793 = _1048[6:6];
    assign _3797 = _3793 & _3796;
    assign _3800 = _3797 ? _3799 : _1128;
    assign _3790 = _1048[6:6];
    assign _3791 = ~ _3790;
    assign _3789 = f_chg_now[6:6];
    assign _3792 = _3789 & _3791;
    assign _3802 = _3792 ? _592 : _3800;
    assign _3786 = _1007 == _2321;
    assign _3788 = _3786 ? _562 : _1128;
    assign _3785 = _1007 == _2320;
    assign _3803 = _3785 ? _3802 : _3788;
    assign _155 = _3803;
    always @(posedge _379) begin
        if (_377)
            _1128 <= _562;
        else
            _1128 <= _155;
    end
    assign _1130 = _1128 == _2032;
    assign _1133 = _1130 ? _1128 : _1132;
    assign _1123 = _1048[6:6];
    assign _1124 = ~ _1123;
    assign _1122 = f_chg_now[6:6];
    assign _1125 = _1122 & _1124;
    assign _1135 = _1125 ? _592 : _1133;
    assign _1119 = f_changed_all[6:6];
    assign _1120 = f_in_fetch & _1119;
    assign _1136 = _1120 ? _1135 : _562;
    assign _1446 = _1442[6:6];
    assign _1448 = _1446 ? _1136 : _562;
    assign _1111 = _1107 + _592;
    assign _3818 = _1107 + _592;
    assign _3814 = _1107 == _2032;
    assign _3815 = ~ _3814;
    assign _3812 = _1048[7:7];
    assign _3816 = _3812 & _3815;
    assign _3819 = _3816 ? _3818 : _1107;
    assign _3809 = _1048[7:7];
    assign _3810 = ~ _3809;
    assign _3808 = f_chg_now[7:7];
    assign _3811 = _3808 & _3810;
    assign _3821 = _3811 ? _592 : _3819;
    assign _3805 = _1007 == _2321;
    assign _3807 = _3805 ? _562 : _1107;
    assign _3804 = _1007 == _2320;
    assign _3822 = _3804 ? _3821 : _3807;
    assign _156 = _3822;
    always @(posedge _379) begin
        if (_377)
            _1107 <= _562;
        else
            _1107 <= _156;
    end
    assign _1109 = _1107 == _2032;
    assign _1112 = _1109 ? _1107 : _1111;
    assign _1102 = _1048[7:7];
    assign _1103 = ~ _1102;
    assign _1101 = f_chg_now[7:7];
    assign _1104 = _1101 & _1103;
    assign _1114 = _1104 ? _592 : _1112;
    assign _1098 = f_changed_all[7:7];
    assign _1099 = f_in_fetch & _1098;
    assign _1115 = _1099 ? _1114 : _562;
    assign _1442 = _1438[23:16];
    assign _1443 = _1442[7:7];
    assign _1445 = _1443 ? _1115 : _562;
    assign _1449 = _1445 < _1448;
    assign _1450 = _1449 ? _1448 : _1445;
    assign _1459 = _1450 < _1458;
    assign _1460 = _1459 ? _1458 : _1450;
    assign _1479 = _1460 < _1478;
    assign _1480 = _1479 ? _1478 : _1460;
    assign _1481 = { _1719,
                     _1480 };
    assign _3825 = f_beat == _592;
    assign _3826 = _3825 ? _371 : _1029;
    assign _3823 = _1007 == _2320;
    assign _3827 = _3823 ? _3826 : _1029;
    assign _157 = _3827;
    always @(posedge _379) begin
        if (_377)
            _1029 <= _1019;
        else
            _1029 <= _157;
    end
    assign _1087 = f_beat == _592;
    assign _1088 = f_in_fetch & _1087;
    assign _1089 = _1088 ? _371 : _1029;
    assign _3830 = f_beat == _564;
    assign _3831 = _3830 ? _371 : _1026;
    assign _3828 = _1007 == _2320;
    assign _3832 = _3828 ? _3831 : _1026;
    assign _158 = _3832;
    always @(posedge _379) begin
        if (_377)
            _1026 <= _1019;
        else
            _1026 <= _158;
    end
    assign _1083 = f_beat == _564;
    assign _1084 = f_in_fetch & _1083;
    assign _1085 = _1084 ? _371 : _1026;
    assign _3835 = f_beat == _2038;
    assign _3836 = _3835 ? _371 : _1023;
    assign _3833 = _1007 == _2320;
    assign _3837 = _3833 ? _3836 : _1023;
    assign _159 = _3837;
    always @(posedge _379) begin
        if (_377)
            _1023 <= _1019;
        else
            _1023 <= _159;
    end
    assign _1079 = f_beat == _2038;
    assign _1080 = f_in_fetch & _1079;
    assign _1081 = _1080 ? _371 : _1023;
    assign _5128 = _4999[0:0];
    assign _5129 = _4957 & _5128;
    assign _5127 = _4950[7:0];
    always @(posedge _379) begin
        if (_5129)
            _5130[_4943] <= _5127;
    end
    assign _5131 = _5130[_4943];
    always @(posedge _379) begin
        if (_5013)
            _5134 <= _5131;
    end
    assign _5120 = _4999[1:1];
    assign _5121 = _4957 & _5120;
    assign _5119 = _4950[15:8];
    always @(posedge _379) begin
        if (_5121)
            _5122[_4943] <= _5119;
    end
    assign _5123 = _5122[_4943];
    always @(posedge _379) begin
        if (_5013)
            _5126 <= _5123;
    end
    assign _5112 = _4999[2:2];
    assign _5113 = _4957 & _5112;
    assign _5111 = _4950[23:16];
    always @(posedge _379) begin
        if (_5113)
            _5114[_4943] <= _5111;
    end
    assign _5115 = _5114[_4943];
    always @(posedge _379) begin
        if (_5013)
            _5118 <= _5115;
    end
    assign _5104 = _4999[3:3];
    assign _5105 = _4957 & _5104;
    assign _5103 = _4950[31:24];
    always @(posedge _379) begin
        if (_5105)
            _5106[_4943] <= _5103;
    end
    assign _5107 = _5106[_4943];
    always @(posedge _379) begin
        if (_5013)
            _5110 <= _5107;
    end
    assign _5096 = _4999[4:4];
    assign _5097 = _4957 & _5096;
    assign _5095 = _4950[39:32];
    always @(posedge _379) begin
        if (_5097)
            _5098[_4943] <= _5095;
    end
    assign _5099 = _5098[_4943];
    always @(posedge _379) begin
        if (_5013)
            _5102 <= _5099;
    end
    assign _5088 = _4999[5:5];
    assign _5089 = _4957 & _5088;
    assign _5087 = _4950[47:40];
    always @(posedge _379) begin
        if (_5089)
            _5090[_4943] <= _5087;
    end
    assign _5091 = _5090[_4943];
    always @(posedge _379) begin
        if (_5013)
            _5094 <= _5091;
    end
    assign _5080 = _4999[6:6];
    assign _5081 = _4957 & _5080;
    assign _5079 = _4950[55:48];
    always @(posedge _379) begin
        if (_5081)
            _5082[_4943] <= _5079;
    end
    assign _5083 = _5082[_4943];
    always @(posedge _379) begin
        if (_5013)
            _5086 <= _5083;
    end
    assign _5072 = _4999[7:7];
    assign _5073 = _4957 & _5072;
    assign _5071 = _4950[63:56];
    always @(posedge _379) begin
        if (_5073)
            _5074[_4943] <= _5071;
    end
    assign _5075 = _5074[_4943];
    always @(posedge _379) begin
        if (_5013)
            _5078 <= _5075;
    end
    assign _5064 = _4999[8:8];
    assign _5065 = _4957 & _5064;
    assign _5063 = _4950[71:64];
    always @(posedge _379) begin
        if (_5065)
            _5066[_4943] <= _5063;
    end
    assign _5067 = _5066[_4943];
    always @(posedge _379) begin
        if (_5013)
            _5070 <= _5067;
    end
    assign _5056 = _4999[9:9];
    assign _5057 = _4957 & _5056;
    assign _5055 = _4950[79:72];
    always @(posedge _379) begin
        if (_5057)
            _5058[_4943] <= _5055;
    end
    assign _5059 = _5058[_4943];
    always @(posedge _379) begin
        if (_5013)
            _5062 <= _5059;
    end
    assign _5048 = _4999[10:10];
    assign _5049 = _4957 & _5048;
    assign _5047 = _4950[87:80];
    always @(posedge _379) begin
        if (_5049)
            _5050[_4943] <= _5047;
    end
    assign _5051 = _5050[_4943];
    always @(posedge _379) begin
        if (_5013)
            _5054 <= _5051;
    end
    assign _5040 = _4999[11:11];
    assign _5041 = _4957 & _5040;
    assign _5039 = _4950[95:88];
    always @(posedge _379) begin
        if (_5041)
            _5042[_4943] <= _5039;
    end
    assign _5043 = _5042[_4943];
    always @(posedge _379) begin
        if (_5013)
            _5046 <= _5043;
    end
    assign _5032 = _4999[12:12];
    assign _5033 = _4957 & _5032;
    assign _5031 = _4950[103:96];
    always @(posedge _379) begin
        if (_5033)
            _5034[_4943] <= _5031;
    end
    assign _5035 = _5034[_4943];
    always @(posedge _379) begin
        if (_5013)
            _5038 <= _5035;
    end
    assign _5024 = _4999[13:13];
    assign _5025 = _4957 & _5024;
    assign _5023 = _4950[111:104];
    always @(posedge _379) begin
        if (_5025)
            _5026[_4943] <= _5023;
    end
    assign _5027 = _5026[_4943];
    always @(posedge _379) begin
        if (_5013)
            _5030 <= _5027;
    end
    assign _5016 = _4999[14:14];
    assign _5017 = _4957 & _5016;
    assign _5015 = _4950[119:112];
    always @(posedge _379) begin
        if (_5017)
            _5018[_4943] <= _5015;
    end
    assign _5019 = _5018[_4943];
    always @(posedge _379) begin
        if (_5013)
            _5022 <= _5019;
    end
    assign _5010 = ~ _3909;
    assign _5011 = f_pkt_gh & _5010;
    assign _5008 = f_pkt_g1 & f_pkt_tx_req1;
    assign _5007 = f_pkt_g0 & f_pkt_tx_req0;
    assign _5009 = _5007 | _5008;
    assign _5012 = _5009 | _5011;
    assign _5006 = f_fetch_rd | f_sweeping;
    assign _5013 = _5006 | _5012;
    assign _4996 = _4988 & _4986;
    assign _4995 = _4988 & _4984;
    assign _4994 = _4988 & _4982;
    assign _4993 = _4988 & _4980;
    assign _4992 = _4988 & _4977;
    assign _4991 = _4988 & _4974;
    assign _4990 = _4988 & _4970;
    assign _4988 = ~ _4961;
    assign _4989 = _4988 & _4966;
    assign _4986 = _4979 & _4976;
    assign _4987 = _4961 & _4986;
    assign _4984 = _4979 & _4973;
    assign _4985 = _4961 & _4984;
    assign _4982 = _4979 & _4969;
    assign _4983 = _4961 & _4982;
    assign _4979 = ~ _4962;
    assign _4980 = _4979 & _4965;
    assign _4981 = _4961 & _4980;
    assign _4976 = _4972 & _4968;
    assign _4977 = _4962 & _4976;
    assign _4978 = _4961 & _4977;
    assign _4972 = ~ _4963;
    assign _4973 = _4972 & _4964;
    assign _4974 = _4962 & _4973;
    assign _4975 = _4961 & _4974;
    assign _4968 = ~ _4964;
    assign _4969 = _4963 & _4968;
    assign _4970 = _4962 & _4969;
    assign _4971 = _4961 & _4970;
    assign _4964 = _4960[0:0];
    assign _4963 = _4960[1:1];
    assign _4965 = _4963 & _4964;
    assign _4962 = _4960[2:2];
    assign _4966 = _4962 & _4965;
    assign _4960 = _4936[3:0];
    assign _4961 = _4960[3:3];
    assign _4967 = _4961 & _4966;
    assign _4997 = { _4967,
                     _4971,
                     _4975,
                     _4978,
                     _4981,
                     _4983,
                     _4985,
                     _4987,
                     _4989,
                     _4990,
                     _4991,
                     _4992,
                     _4993,
                     _4994,
                     _4995,
                     _4996 };
    assign _4958 = ~ _4956;
    assign _4959 = f_store_we | _4958;
    assign _4999 = _4959 ? _2273 : _4997;
    assign _5000 = _4999[15:15];
    assign _4955 = f_pkt_gh & _3909;
    assign _4953 = f_pkt_g1 & _2160;
    assign _4952 = f_pkt_g0 & _2127;
    assign _4954 = _4952 | _4953;
    assign _4956 = _4954 | _4955;
    assign _4957 = f_store_we | _4956;
    assign _5001 = _4957 & _5000;
    assign _161 = host_rec_wdata;
    assign _3850 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _162 = _3850;
    always @(posedge _379) begin
        if (_377)
            f_pkt_wd0 <= _417;
        else
            f_pkt_wd0 <= _162;
    end
    assign _3863 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _163 = _3863;
    always @(posedge _379) begin
        if (_377)
            f_pkt_wd1 <= _417;
        else
            f_pkt_wd1 <= _163;
    end
    assign _165 = host_pkt_wdata;
    assign _3871 = _3867 ? _165 : _3870;
    assign _166 = _3871;
    always @(posedge _379) begin
        if (_377)
            _3870 <= _417;
        else
            _3870 <= _166;
    end
    assign _4944 = f_pkt_g1 ? f_pkt_wd1 : _3870;
    assign _4945 = f_pkt_g0 ? f_pkt_wd0 : _4944;
    assign _4946 = { _4945,
                     _4945 };
    assign _4947 = { _4946,
                     _4946 };
    assign _4948 = { _4947,
                     _4947 };
    assign _4949 = { _4948,
                     _4948 };
    assign _4950 = f_store_we ? _161 : _4949;
    assign _4951 = _4950[127:120];
    always @(posedge _379) begin
        if (_5001)
            _5002[_4943] <= _4951;
    end
    assign _4941 = f_beat[1:0];
    assign _168 = host_start_loc;
    assign _3884 = _1401[110:105];
    assign _3883 = _1395[110:105];
    assign _3882 = _1389[110:105];
    assign _3881 = _1031[110:105];
    always @* begin
        case (f_winner)
        0:
            _3885 <= _3881;
        1:
            _3885 <= _3882;
        2:
            _3885 <= _3883;
        default:
            _3885 <= _3884;
        endcase
    end
    assign _3886 = _3885 == _1901;
    assign _3887 = ~ _3886;
    assign _3888 = _3887 ? _3885 : _1901;
    assign _170 = host_recover_loc;
    assign _3875 = _2065 ? _170 : _3874;
    assign _171 = _3875;
    always @(posedge _379) begin
        if (_377)
            _3874 <= _3436;
        else
            _3874 <= _171;
    end
    assign f_policy = _1384[59:58];
    assign _3878 = f_policy == _2321;
    assign _3879 = _3878 ? _3874 : _1901;
    assign _3880 = f_viol_now ? _3879 : _1901;
    assign _3889 = _1834 ? _3888 : _3880;
    assign _3876 = _1007 == _2321;
    assign _3890 = _3876 ? _3889 : _1901;
    assign _3891 = _2065 ? _168 : _3890;
    assign _172 = _3891;
    always @(posedge _379) begin
        if (_377)
            _1901 <= _3436;
        else
            _1901 <= _172;
    end
    assign _4942 = { _1901,
                     _4941 };
    assign _3895 = f_sw_cnt + _3136;
    assign _3893 = _3123 ? _2291 : f_sw_cnt;
    assign _3896 = f_sweeping ? _3895 : _3893;
    assign _173 = _3896;
    always @(posedge _379) begin
        if (_377)
            f_sw_cnt <= _2291;
        else
            f_sw_cnt <= _173;
    end
    assign _4939 = f_sw_cnt[11:4];
    assign _175 = host_rec_waddr;
    assign _4934 = f_pkt_addr0[11:0];
    assign _3900 = f_pkt_addr0[11:0];
    assign _3901 = f_pkt_acc0 ? _3900 : f_pkt_wa0;
    assign _176 = _3901;
    always @(posedge _379) begin
        if (_377)
            f_pkt_wa0 <= _2336;
        else
            f_pkt_wa0 <= _176;
    end
    assign _4935 = f_pkt_tx_req0 ? _4934 : f_pkt_wa0;
    assign _4931 = f_pkt_addr1[11:0];
    assign _3905 = f_pkt_addr1[11:0];
    assign _3906 = f_pkt_acc1 ? _3905 : f_pkt_wa1;
    assign _177 = _3906;
    always @(posedge _379) begin
        if (_377)
            f_pkt_wa1 <= _2336;
        else
            f_pkt_wa1 <= _177;
    end
    assign _4932 = f_pkt_tx_req1 ? _4931 : f_pkt_wa1;
    assign _3866 = ~ f_sweeping;
    assign _179 = host_pkt_addr;
    assign _2022 = { gnd,
                     _179 };
    assign _2025 = _2022 < _2024;
    assign _2026 = _181 & _2025;
    assign _181 = host_pkt_we;
    assign _3910 = _3867 ? _181 : _3909;
    assign _182 = _3910;
    always @(posedge _379) begin
        if (_377)
            _3909 <= _1970;
        else
            _3909 <= _182;
    end
    assign _3922 = ~ _3909;
    assign _3923 = f_pkt_gh & _3922;
    assign _183 = _3923;
    always @(posedge _379) begin
        if (_377)
            _415 <= _1970;
        else
            _415 <= _183;
    end
    assign _3915 = f_pkt_tx_req1 | _2160;
    assign _3916 = ~ _3915;
    assign _3912 = f_pkt_tx_req0 | _2127;
    assign _3913 = ~ _3912;
    assign _3911 = ~ _2093;
    assign _3914 = _3911 & _3913;
    assign _3917 = _3914 & _3916;
    assign f_pkt_gh = _3917 & _3920;
    assign _3925 = f_pkt_gh ? _1970 : _3920;
    assign _3927 = _3867 ? _1972 : _3925;
    assign _184 = _3927;
    always @(posedge _379) begin
        if (_377)
            _3920 <= _1970;
        else
            _3920 <= _184;
    end
    assign _3928 = _3920 | _415;
    assign _185 = _3928;
    assign _2027 = _185 | _2026;
    assign _2028 = _187 & _2027;
    assign _3864 = ~ _2028;
    assign _187 = host_pkt_req;
    assign _3865 = _187 & _3864;
    assign _3867 = _3865 & _3866;
    assign _3929 = _3867 ? _179 : _411;
    assign _188 = _3929;
    always @(posedge _379) begin
        if (_377)
            _411 <= _2336;
        else
            _411 <= _188;
    end
    assign _4933 = f_pkt_g1 ? _4932 : _411;
    assign _2110 = ~ _2109;
    assign _2105 = ~ _2104;
    assign _4914 = ~ _361;
    assign _4915 = _366 & _4914;
    assign _4916 = _4915 | _814;
    assign _4919 = _4916 ? _2320 : _2321;
    assign _4907 = ~ _835;
    assign _4908 = _827 & _4907;
    assign _4909 = _767 | _4908;
    assign _4910 = _4909 | _4899;
    assign _4912 = _4910 ? _2321 : _4906;
    assign _4893 = g_run_0 + _592;
    assign _4890 = g_run_0 + _592;
    assign _4886 = vdd == g_last_0;
    assign _4884 = g_run_0 == _562;
    assign _4885 = ~ _4884;
    assign _4887 = _4885 & _4886;
    assign _4891 = _4887 ? _4890 : _592;
    assign _4882 = _346 == _2321;
    assign _4894 = _4882 ? _4893 : _4891;
    assign _4895 = _4894 == _198;
    assign _4876 = g_run_0 + _592;
    assign _4872 = gnd == g_last_0;
    assign _4870 = g_run_0 == _562;
    assign _4871 = ~ _4870;
    assign _4873 = _4871 & _4872;
    assign _4877 = _4873 ? _4876 : _592;
    assign _4868 = _346 == _2321;
    assign _4879 = _4868 ? _562 : _4877;
    assign _4880 = _4879 == _198;
    assign _4896 = _581 ? _4895 : _4880;
    assign _4897 = _570 & _4896;
    assign _4898 = ~ _4897;
    assign _4864 = g_left_0 == _3317;
    assign _4862 = g_left_0 == _3436;
    assign _4865 = _3370 ? _4864 : _4862;
    assign _4857 = g_cnt_0 + _5199;
    assign _4858 = _4857 == _792;
    assign _4855 = g_cnt_0 == _792;
    assign _4859 = _794 ? _4858 : _4855;
    assign _4853 = ~ _591;
    assign _4854 = _545 & _4853;
    assign _4860 = _4854 & _4859;
    assign _4866 = _4860 & _4865;
    assign _4899 = _4866 & _4898;
    assign _4901 = _4899 ? _2236 : _4852;
    assign _4903 = _591 ? _2964 : _4901;
    assign _4849 = _835 ? _4847 : _2236;
    assign _4843 = _474 & _472;
    assign _4845 = _4843 ? _2321 : g_mode_0;
    assign _4847 = _816 ? _2321 : _4845;
    assign _4850 = _827 ? _4849 : _4847;
    assign _3960 = _835 ? _3959 : _3932;
    assign _3961 = _827 ? _3960 : _3932;
    assign _189 = _3961;
    always @(posedge _379) begin
        if (_377)
            _3932 <= _1970;
        else
            _3932 <= _189;
    end
    assign _3973 = ~ _3959;
    assign _3971 = ~ f_lane0_out;
    assign _3972 = _3959 ? f_lane0_out : _3971;
    always @* begin
        case (_357)
        0:
            _3974 <= _3959;
        1:
            _3974 <= _3972;
        2:
            _3974 <= _3973;
        default:
            _3974 <= _3959;
        endcase
    end
    assign _3975 = _835 ? _3974 : _1972;
    assign _3976 = _827 ? _3975 : f_lane0_out;
    assign _3968 = ~ _826;
    assign _3965 = _357 == _2321;
    assign _3962 = ~ _366;
    assign _3963 = _449 & _3962;
    assign _3966 = _3963 & _3965;
    assign _3967 = _3966 & _544;
    assign _3969 = _3967 & _3968;
    assign _3977 = _3969 ? _3932 : _3976;
    assign _3979 = _560 ? _1972 : _3977;
    assign _3981 = _811 ? _1972 : _3979;
    assign _3983 = _444 ? _1972 : _3981;
    assign _3985 = _442 ? _1972 : _3983;
    assign _190 = _3985;
    always @(posedge _379) begin
        if (_377)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _190;
    end
    assign _558 = _465 == f_lane0_out;
    assign _559 = ~ _558;
    assign _552 = _357 == _2321;
    assign _553 = ~ _552;
    assign _549 = ~ _361;
    assign _192 = host_lane0_readback;
    assign _546 = ~ _366;
    assign _547 = _449 & _546;
    assign _548 = _547 & _192;
    assign _550 = _548 & _549;
    assign _554 = _550 & _553;
    assign _555 = _554 & _544;
    assign _560 = _555 & _559;
    assign _4852 = _560 ? _2964 : _4850;
    assign _522 = _507 == _1817;
    assign _519 = _518 == _507;
    assign _512 = _483 == _507;
    assign _510 = ~ _474;
    assign _501 = _352[15:2];
    assign _502 = { _2964,
                    _501 };
    assign _498 = _352[15:1];
    assign _499 = { _1970,
                    _498 };
    assign _503 = _499 + _502;
    assign _495 = _352[15:1];
    assign _496 = { _1970,
                    _495 };
    assign _493 = _366 & _476;
    assign _504 = _493 ? _503 : _496;
    always @(posedge _379) begin
        if (_377)
            _507 <= _1817;
        else
            _507 <= _504;
    end
    assign _508 = _483 < _507;
    assign _485 = _352[15:2];
    assign _486 = { _2964,
                    _485 };
    always @(posedge _379) begin
        if (_377)
            _489 <= _1817;
        else
            _489 <= _486;
    end
    assign _4831 = ~ _474;
    assign _4832 = _509 & _4831;
    assign _4833 = _4832 ? _518 : _483;
    assign _4835 = _479 ? _1817 : _4833;
    assign _4837 = _4835 + _5199;
    assign _4016 = _4010 == _1774;
    assign _4012 = { gnd,
                     _518 };
    assign _4013 = _4012 == _4010;
    assign _4006 = { gnd,
                     _352 };
    always @(posedge _379) begin
        if (_377)
            _4009 <= _1774;
        else
            _4009 <= _4006;
    end
    assign _4001 = 17'b00000000000000001;
    assign _4000 = { gnd,
                     _352 };
    assign _4002 = _4000 - _4001;
    always @(posedge _379) begin
        if (_377)
            _4005 <= _1774;
        else
            _4005 <= _4002;
    end
    assign _194 = host_lane0_div_frac;
    assign _4020 = { gnd,
                     _194 };
    assign _4022 = _4021[7:0];
    assign _4023 = _4018 ? _4022 : _3994;
    assign _4024 = _3991 ? _4023 : _3994;
    assign _4026 = _444 ? _417 : _4024;
    assign _195 = _4026;
    always @(posedge _379) begin
        if (_377)
            _3994 <= _417;
        else
            _3994 <= _195;
    end
    assign _4019 = { gnd,
                     _3994 };
    assign _4021 = _4019 + _4020;
    assign _4027 = _4021[8:8];
    assign _4028 = _4018 ? _4027 : _3999;
    assign _4029 = _3991 ? _4028 : _3999;
    assign _4031 = _444 ? _1970 : _4029;
    assign _196 = _4031;
    always @(posedge _379) begin
        if (_377)
            _3999 <= _1970;
        else
            _3999 <= _196;
    end
    assign _4010 = _3999 ? _4009 : _4005;
    assign _3996 = { gnd,
                     _483 };
    assign _4011 = _3996 == _4010;
    assign _4014 = _511 ? _4013 : _4011;
    assign _4017 = _479 ? _4016 : _4014;
    assign _3995 = ~ _361;
    assign _4018 = _3995 & _4017;
    assign _4839 = _4018 ? _1817 : _4837;
    assign _3990 = ~ _361;
    assign _4829 = ~ _2121;
    assign _4822 = _2109 ? _1972 : _2104;
    assign _1945 = ~ _1944;
    assign _1938 = g_bitpos_0 == _562;
    assign _198 = host_lane0_stuff_len;
    assign _4811 = g_run_0 + _592;
    assign _4812 = _581 ? _4811 : _562;
    assign _4807 = g_run_0 + _592;
    assign _4803 = _581 == g_last_0;
    assign _4801 = g_run_0 == _562;
    assign _4802 = ~ _4801;
    assign _4804 = _4802 & _4803;
    assign _4808 = _4804 ? _4807 : _592;
    assign _4799 = _346 == _2321;
    assign _4813 = _4799 ? _4812 : _4808;
    assign _4814 = _591 ? _4797 : _4813;
    assign _4793 = g_run_0 + _592;
    assign _4794 = _3959 ? _4793 : _562;
    assign _4789 = g_run_0 + _592;
    assign _4785 = _3959 == g_last_0;
    assign _4783 = g_run_0 == _562;
    assign _4784 = ~ _4783;
    assign _4786 = _4784 & _4785;
    assign _4790 = _4786 ? _4789 : _592;
    assign _4781 = _346 == _2321;
    assign _4795 = _4781 ? _4794 : _4790;
    assign _4047 = _4046 ? _4044 : g_lim;
    assign _4048 = g_len_cap ? _4047 : g_lim;
    assign _199 = _4048;
    always @(posedge _379) begin
        if (_377)
            g_lim <= _417;
        else
            g_lim <= _199;
    end
    assign _791 = { _417,
                    g_lim };
    assign _201 = host_lane0_frame_bits;
    assign _3348 = g_sr[14:0];
    assign _3349 = { _3348,
                     _581 };
    assign _4049 = _779 ? _3349 : g_sr;
    assign _4050 = _591 ? g_sr : _4049;
    assign _4051 = _545 ? _4050 : g_sr;
    assign _4053 = _444 ? _1817 : _4051;
    assign _202 = _4053;
    always @(posedge _379) begin
        if (_377)
            g_sr <= _1817;
        else
            g_sr <= _202;
    end
    assign _4039 = g_sr[3:0];
    assign _204 = host_lane0_len_max;
    assign _4040 = _204 < _4039;
    assign _4041 = _4040 ? _204 : _4039;
    assign _4043 = { _1970,
                     _4041,
                     _562 };
    assign _4037 = { _2964,
                     _325 };
    assign _4044 = _4037 + _4043;
    assign _4045 = { _417,
                     _4044 };
    assign _4046 = _4045 < _201;
    assign _4074 = _4046 ? _1972 : g_len_known;
    assign _4060 = g_cnt_0[5:0];
    assign _4061 = _4060 == _332;
    assign _4056 = g_cnt_0[15:6];
    assign _4058 = _4056 == _2288;
    assign _4054 = ~ _334;
    assign _206 = host_lane0_len_en;
    assign _4055 = _206 & _4054;
    assign _4059 = _4055 & _4058;
    assign _4062 = _4059 & _4061;
    assign _4064 = _4062 ? _1972 : g_len_cap;
    assign _4065 = _794 ? _4064 : g_len_cap;
    assign _4066 = _779 ? _4065 : g_len_cap;
    assign _4067 = _591 ? g_len_cap : _4066;
    assign _4068 = _545 ? _4067 : g_len_cap;
    assign _4070 = g_len_cap ? _1970 : _4068;
    assign _4072 = _444 ? _1970 : _4070;
    assign _207 = _4072;
    always @(posedge _379) begin
        if (_377)
            g_len_cap <= _1970;
        else
            g_len_cap <= _207;
    end
    assign _4075 = g_len_cap ? _4074 : g_len_known;
    assign _4077 = _444 ? _1970 : _4075;
    assign _208 = _4077;
    always @(posedge _379) begin
        if (_377)
            g_len_known <= _1970;
        else
            g_len_known <= _208;
    end
    assign _792 = g_len_known ? _791 : _201;
    assign _4773 = g_cnt_0 + _5199;
    assign _4774 = _794 ? _4773 : _4771;
    assign _4775 = _779 ? _4774 : _4771;
    assign _4756 = _591 ? _4755 : _581;
    assign _3956 = _3948[7:7];
    assign _3955 = _3948[6:6];
    assign _3954 = _3948[5:5];
    assign _3953 = _3948[4:4];
    assign _3952 = _3948[3:3];
    assign _3951 = _3948[2:2];
    assign _3950 = _3948[1:1];
    assign _3946 = _3938[7:7];
    assign _3945 = _3938[6:6];
    assign _3944 = _3938[5:5];
    assign _3943 = _3938[4:4];
    assign _3942 = _3938[3:3];
    assign _3941 = _3938[2:2];
    assign _3940 = _3938[1:1];
    assign _4113 = _371[127:120];
    assign _4112 = _371[119:112];
    assign _4111 = _371[111:104];
    assign _4110 = _371[103:96];
    assign _4109 = _371[95:88];
    assign _4108 = _371[87:80];
    assign _4107 = _371[79:72];
    assign _4106 = _371[71:64];
    assign _4105 = _371[63:56];
    assign _4104 = _371[55:48];
    assign _4103 = _371[47:40];
    assign _4102 = _371[39:32];
    assign _4101 = _371[31:24];
    assign _4100 = _371[23:16];
    assign _4099 = _371[15:8];
    assign _4098 = _371[7:0];
    assign _4078 = f_pkt_addr0[3:0];
    assign _209 = _4078;
    always @(posedge _379) begin
        if (_377)
            _4097 <= _420;
        else
            _4097 <= _209;
    end
    always @* begin
        case (_4097)
        0:
            _4114 <= _4098;
        1:
            _4114 <= _4099;
        2:
            _4114 <= _4100;
        3:
            _4114 <= _4101;
        4:
            _4114 <= _4102;
        5:
            _4114 <= _4103;
        6:
            _4114 <= _4104;
        7:
            _4114 <= _4105;
        8:
            _4114 <= _4106;
        9:
            _4114 <= _4107;
        10:
            _4114 <= _4108;
        11:
            _4114 <= _4109;
        12:
            _4114 <= _4110;
        13:
            _4114 <= _4111;
        14:
            _4114 <= _4112;
        default:
            _4114 <= _4113;
        endcase
    end
    assign _4087 = f_pkt_g0 & f_pkt_tx_req0;
    assign _4089 = _4086 ? _1970 : _4087;
    assign _4091 = _4084 ? _1970 : _4089;
    assign _210 = _4091;
    always @(posedge _379) begin
        if (_377)
            _2109 <= _1970;
        else
            _2109 <= _210;
    end
    assign _4115 = _2109 ? _4114 : _4094;
    assign _211 = _4115;
    always @(posedge _379) begin
        if (_377)
            _4094 <= _417;
        else
            _4094 <= _211;
    end
    assign _212 = _4094;
    assign _3933 = ~ _366;
    assign _3934 = _368 & _3933;
    assign _3935 = _3934 ? _212 : _3642;
    assign _213 = _2104;
    assign _1943 = ~ _213;
    assign _4662 = _320 + _3317;
    assign _4660 = _320 - _3317;
    assign _4663 = _3448 ? _4662 : _4660;
    assign _860 = _320 == _857;
    assign _3447 = ~ _860;
    assign _3444 = ~ _318;
    assign _215 = host_tx_push;
    assign _3445 = _215 & _3444;
    assign _4656 = _4350 ? _890 : _1970;
    assign _966 = _303 & _314;
    assign _967 = ~ _966;
    assign _960 = ~ _921;
    assign _954 = g_bitpos + _592;
    assign _949 = ~ _731;
    assign g_tx_bit = _939 & _947;
    assign _950 = g_tx_bit & _949;
    assign _951 = _950 & g_data_left;
    assign _952 = _915 | _951;
    assign _955 = _952 ? _954 : g_bitpos;
    assign _957 = _955 == _562;
    assign _958 = ~ _957;
    assign _924 = _923 & _314;
    assign _959 = _924 & _958;
    assign _961 = _959 & _960;
    always @(posedge _379) begin
        if (_377)
            _964 <= _1970;
        else
            _964 <= _961;
    end
    assign _920 = g_bitpos == _2032;
    assign _911 = g_cnt[5:0];
    assign _912 = _911 < _231;
    assign _913 = ~ _912;
    assign _907 = g_cnt[15:6];
    assign _909 = _907 == _2288;
    assign _910 = ~ _909;
    assign _914 = _910 | _913;
    assign _4644 = ~ _310;
    assign _4645 = _314 & _4644;
    assign _4646 = _4645 | _926;
    assign _4649 = _4646 ? _2320 : _2321;
    assign _4637 = ~ _947;
    assign _4638 = _939 & _4637;
    assign _4639 = _755 | _4638;
    assign _4640 = _4639 | _4629;
    assign _4642 = _4640 ? _2321 : _4636;
    assign _4623 = g_run + _592;
    assign _4620 = g_run + _592;
    assign _4616 = vdd == g_last;
    assign _4614 = g_run == _562;
    assign _4615 = ~ _4614;
    assign _4617 = _4615 & _4616;
    assign _4621 = _4617 ? _4620 : _592;
    assign _4612 = _293 == _2321;
    assign _4624 = _4612 ? _4623 : _4621;
    assign _4625 = _4624 == _223;
    assign _4606 = g_run + _592;
    assign _4602 = gnd == g_last;
    assign _4600 = g_run == _562;
    assign _4601 = ~ _4600;
    assign _4603 = _4601 & _4602;
    assign _4607 = _4603 ? _4606 : _592;
    assign _4598 = _293 == _2321;
    assign _4609 = _4598 ? _562 : _4607;
    assign _4610 = _4609 == _223;
    assign _4626 = _737 ? _4625 : _4610;
    assign _4627 = _726 & _4626;
    assign _4628 = ~ _4627;
    assign _4594 = g_left == _3317;
    assign _4592 = g_left == _3436;
    assign _4595 = _3294 ? _4594 : _4592;
    assign _4587 = g_cnt + _5199;
    assign _4588 = _4587 == _904;
    assign _4585 = g_cnt == _904;
    assign _4589 = _906 ? _4588 : _4585;
    assign _4583 = ~ _746;
    assign _4584 = _701 & _4583;
    assign _4590 = _4584 & _4589;
    assign _4596 = _4590 & _4595;
    assign _4629 = _4596 & _4628;
    assign _4631 = _4629 ? _2236 : _4582;
    assign _4633 = _746 ? _2964 : _4631;
    assign _4579 = _947 ? _4577 : _2236;
    assign _4573 = _630 & _628;
    assign _4575 = _4573 ? _2321 : g_mode;
    assign _4577 = _928 ? _2321 : _4575;
    assign _4580 = _939 ? _4579 : _4577;
    assign _4146 = _947 ? _4145 : _4118;
    assign _4147 = _939 ? _4146 : _4118;
    assign _216 = _4147;
    always @(posedge _379) begin
        if (_377)
            _4118 <= _1970;
        else
            _4118 <= _216;
    end
    assign _4159 = ~ _4145;
    assign _4157 = ~ f_lane1_out;
    assign _4158 = _4145 ? f_lane1_out : _4157;
    always @* begin
        case (_308)
        0:
            _4160 <= _4145;
        1:
            _4160 <= _4158;
        2:
            _4160 <= _4159;
        default:
            _4160 <= _4145;
        endcase
    end
    assign _4161 = _947 ? _4160 : _1972;
    assign _4162 = _939 ? _4161 : f_lane1_out;
    assign _4154 = ~ _938;
    assign _4151 = _308 == _2321;
    assign _4148 = ~ _314;
    assign _4149 = _608 & _4148;
    assign _4152 = _4149 & _4151;
    assign _4153 = _4152 & _700;
    assign _4155 = _4153 & _4154;
    assign _4163 = _4155 ? _4118 : _4162;
    assign _4165 = _716 ? _1972 : _4163;
    assign _4167 = _923 ? _1972 : _4165;
    assign _4169 = _603 ? _1972 : _4167;
    assign _4171 = _601 ? _1972 : _4169;
    assign _217 = _4171;
    always @(posedge _379) begin
        if (_377)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _217;
    end
    assign _714 = _621 == f_lane1_out;
    assign _715 = ~ _714;
    assign _678 = _663 == _1817;
    assign _675 = _674 == _663;
    assign _668 = _639 == _663;
    assign _666 = ~ _630;
    assign _657 = _299[15:2];
    assign _658 = { _2964,
                    _657 };
    assign _654 = _299[15:1];
    assign _655 = { _1970,
                    _654 };
    assign _659 = _655 + _658;
    assign _651 = _299[15:1];
    assign _652 = { _1970,
                    _651 };
    assign _649 = _314 & _632;
    assign _660 = _649 ? _659 : _652;
    always @(posedge _379) begin
        if (_377)
            _663 <= _1817;
        else
            _663 <= _660;
    end
    assign _664 = _639 < _663;
    assign _641 = _299[15:2];
    assign _642 = { _2964,
                    _641 };
    always @(posedge _379) begin
        if (_377)
            _645 <= _1817;
        else
            _645 <= _642;
    end
    assign _4561 = ~ _630;
    assign _4562 = _665 & _4561;
    assign _4563 = _4562 ? _674 : _639;
    assign _4565 = _635 ? _1817 : _4563;
    assign _4567 = _4565 + _5199;
    assign _4202 = _4196 == _1774;
    assign _4198 = { gnd,
                     _674 };
    assign _4199 = _4198 == _4196;
    assign _4192 = { gnd,
                     _299 };
    always @(posedge _379) begin
        if (_377)
            _4195 <= _1774;
        else
            _4195 <= _4192;
    end
    assign _4186 = { gnd,
                     _299 };
    assign _4188 = _4186 - _4001;
    always @(posedge _379) begin
        if (_377)
            _4191 <= _1774;
        else
            _4191 <= _4188;
    end
    assign _219 = host_lane1_div_frac;
    assign _4206 = { gnd,
                     _219 };
    assign _4208 = _4207[7:0];
    assign _4209 = _4204 ? _4208 : _4180;
    assign _4210 = _4177 ? _4209 : _4180;
    assign _4212 = _603 ? _417 : _4210;
    assign _220 = _4212;
    always @(posedge _379) begin
        if (_377)
            _4180 <= _417;
        else
            _4180 <= _220;
    end
    assign _4205 = { gnd,
                     _4180 };
    assign _4207 = _4205 + _4206;
    assign _4213 = _4207[8:8];
    assign _4214 = _4204 ? _4213 : _4185;
    assign _4215 = _4177 ? _4214 : _4185;
    assign _4217 = _603 ? _1970 : _4215;
    assign _221 = _4217;
    always @(posedge _379) begin
        if (_377)
            _4185 <= _1970;
        else
            _4185 <= _221;
    end
    assign _4196 = _4185 ? _4195 : _4191;
    assign _4182 = { gnd,
                     _639 };
    assign _4197 = _4182 == _4196;
    assign _4200 = _667 ? _4199 : _4197;
    assign _4203 = _635 ? _4202 : _4200;
    assign _4181 = ~ _310;
    assign _4204 = _4181 & _4203;
    assign _4569 = _4204 ? _1817 : _4567;
    assign _4176 = ~ _310;
    assign _4559 = ~ _2157;
    assign _4552 = _2145 ? _1972 : _2140;
    assign _1961 = ~ _1960;
    assign _1954 = g_bitpos == _562;
    assign _223 = host_lane1_stuff_len;
    assign _4541 = g_run + _592;
    assign _4542 = _737 ? _4541 : _562;
    assign _4537 = g_run + _592;
    assign _4533 = _737 == g_last;
    assign _4531 = g_run == _562;
    assign _4532 = ~ _4531;
    assign _4534 = _4532 & _4533;
    assign _4538 = _4534 ? _4537 : _592;
    assign _4529 = _293 == _2321;
    assign _4543 = _4529 ? _4542 : _4538;
    assign _4544 = _746 ? _4527 : _4543;
    assign _4523 = g_run + _592;
    assign _4524 = _4145 ? _4523 : _562;
    assign _4519 = g_run + _592;
    assign _4515 = _4145 == g_last;
    assign _4513 = g_run == _562;
    assign _4514 = ~ _4513;
    assign _4516 = _4514 & _4515;
    assign _4520 = _4516 ? _4519 : _592;
    assign _4511 = _293 == _2321;
    assign _4525 = _4511 ? _4524 : _4520;
    assign _4233 = _4232 ? _4230 : g_lim_0;
    assign _4234 = g_len_cap_0 ? _4233 : g_lim_0;
    assign _224 = _4234;
    always @(posedge _379) begin
        if (_377)
            g_lim_0 <= _417;
        else
            g_lim_0 <= _224;
    end
    assign _903 = { _417,
                    g_lim_0 };
    assign _226 = host_lane1_frame_bits;
    assign _3272 = g_sr_0[14:0];
    assign _3273 = { _3272,
                     _737 };
    assign _4235 = _891 ? _3273 : g_sr_0;
    assign _4236 = _746 ? g_sr_0 : _4235;
    assign _4237 = _701 ? _4236 : g_sr_0;
    assign _4239 = _603 ? _1817 : _4237;
    assign _227 = _4239;
    always @(posedge _379) begin
        if (_377)
            g_sr_0 <= _1817;
        else
            g_sr_0 <= _227;
    end
    assign _4225 = g_sr_0[3:0];
    assign _229 = host_lane1_len_max;
    assign _4226 = _229 < _4225;
    assign _4227 = _4226 ? _229 : _4225;
    assign _4229 = { _1970,
                     _4227,
                     _562 };
    assign _231 = host_lane1_skip;
    assign _4223 = { _2964,
                     _231 };
    assign _4230 = _4223 + _4229;
    assign _4231 = { _417,
                     _4230 };
    assign _4232 = _4231 < _226;
    assign _4260 = _4232 ? _1972 : g_len_known_0;
    assign _4246 = g_cnt[5:0];
    assign _4247 = _4246 == _279;
    assign _4242 = g_cnt[15:6];
    assign _4244 = _4242 == _2288;
    assign _4240 = ~ _281;
    assign _233 = host_lane1_len_en;
    assign _4241 = _233 & _4240;
    assign _4245 = _4241 & _4244;
    assign _4248 = _4245 & _4247;
    assign _4250 = _4248 ? _1972 : g_len_cap_0;
    assign _4251 = _906 ? _4250 : g_len_cap_0;
    assign _4252 = _891 ? _4251 : g_len_cap_0;
    assign _4253 = _746 ? g_len_cap_0 : _4252;
    assign _4254 = _701 ? _4253 : g_len_cap_0;
    assign _4256 = g_len_cap_0 ? _1970 : _4254;
    assign _4258 = _603 ? _1970 : _4256;
    assign _234 = _4258;
    always @(posedge _379) begin
        if (_377)
            g_len_cap_0 <= _1970;
        else
            g_len_cap_0 <= _234;
    end
    assign _4261 = g_len_cap_0 ? _4260 : g_len_known_0;
    assign _4263 = _603 ? _1970 : _4261;
    assign _235 = _4263;
    always @(posedge _379) begin
        if (_377)
            g_len_known_0 <= _1970;
        else
            g_len_known_0 <= _235;
    end
    assign _904 = g_len_known_0 ? _903 : _226;
    assign _4503 = g_cnt + _5199;
    assign _4504 = _906 ? _4503 : _4501;
    assign _4505 = _891 ? _4504 : _4501;
    assign _4486 = _746 ? _4485 : _737;
    assign _4142 = _4134[7:7];
    assign _4141 = _4134[6:6];
    assign _4140 = _4134[5:5];
    assign _4139 = _4134[4:4];
    assign _4138 = _4134[3:3];
    assign _4137 = _4134[2:2];
    assign _4136 = _4134[1:1];
    assign _4132 = _4124[7:7];
    assign _4131 = _4124[6:6];
    assign _4130 = _4124[5:5];
    assign _4129 = _4124[4:4];
    assign _4128 = _4124[3:3];
    assign _4127 = _4124[2:2];
    assign _4126 = _4124[1:1];
    assign _4338 = _371[127:120];
    assign _4337 = _371[119:112];
    assign _4336 = _371[111:104];
    assign _4335 = _371[103:96];
    assign _4334 = _371[95:88];
    assign _4333 = _371[87:80];
    assign _4332 = _371[79:72];
    assign _4331 = _371[71:64];
    assign _4330 = _371[63:56];
    assign _4329 = _371[55:48];
    assign _4328 = _371[47:40];
    assign _4327 = _371[39:32];
    assign _4326 = _371[31:24];
    assign _4325 = _371[23:16];
    assign _4324 = _371[15:8];
    assign _4323 = _371[7:0];
    assign _4264 = f_pkt_addr1[3:0];
    assign _236 = _4264;
    always @(posedge _379) begin
        if (_377)
            _4322 <= _420;
        else
            _4322 <= _236;
    end
    always @* begin
        case (_4322)
        0:
            _4339 <= _4323;
        1:
            _4339 <= _4324;
        2:
            _4339 <= _4325;
        3:
            _4339 <= _4326;
        4:
            _4339 <= _4327;
        5:
            _4339 <= _4328;
        6:
            _4339 <= _4329;
        7:
            _4339 <= _4330;
        8:
            _4339 <= _4331;
        9:
            _4339 <= _4332;
        10:
            _4339 <= _4333;
        11:
            _4339 <= _4334;
        12:
            _4339 <= _4335;
        13:
            _4339 <= _4336;
        14:
            _4339 <= _4337;
        default:
            _4339 <= _4338;
        endcase
    end
    assign _2155 = f_pkt_addr1 < _2024;
    assign _2156 = ~ _2155;
    assign _2150 = { gnd,
                     _404 };
    assign _238 = host_pkt1_start;
    assign _2149 = { gnd,
                     _238 };
    assign f_pkt_addr1 = _2149 + _2150;
    assign _2152 = f_pkt_addr1[12:12];
    assign _2153 = ~ _2152;
    assign _240 = host_pkt1_len;
    assign _4275 = 12'b000000000001;
    assign _4276 = _404 + _4275;
    assign _4273 = _404 + _4275;
    assign _4271 = f_pkt_g1 & f_pkt_tx_req1;
    assign _4274 = _4271 ? _4273 : _404;
    assign _2159 = _303 & _314;
    assign _2160 = _2159 & f_pkt_wv1;
    assign _2163 = f_pkt_g1 & _2160;
    assign _4266 = _2163 ? _1970 : f_pkt_wv1;
    assign _4268 = f_pkt_acc1 ? _1972 : _4266;
    assign _241 = _4268;
    always @(posedge _379) begin
        if (_377)
            f_pkt_wv1 <= _1970;
        else
            f_pkt_wv1 <= _241;
    end
    assign _2085 = ~ f_pkt_wv1;
    assign _2164 = _2085 | _2163;
    assign _2080 = _303 & _314;
    assign f_pkt_push1 = _965 & _2080;
    assign _2165 = f_pkt_push1 & _2164;
    assign f_pkt_acc1 = _2165 & _2157;
    assign _4277 = f_pkt_acc1 ? _4276 : _4274;
    assign _4279 = _4270 ? _2336 : _4277;
    assign _242 = _4279;
    always @(posedge _379) begin
        if (_377)
            _404 <= _2336;
        else
            _404 <= _242;
    end
    assign _2148 = _404 < _240;
    assign _2154 = _2148 & _2153;
    assign _2157 = _2154 & _2156;
    assign _2146 = ~ _2145;
    assign _2141 = ~ _2140;
    assign _1982 = _630 | _608;
    assign _4287 = _4270 ? _1972 : _2135;
    assign _4289 = _4285 ? _1970 : _4287;
    assign _243 = _4289;
    always @(posedge _379) begin
        if (_377)
            _2135 <= _1970;
        else
            _2135 <= _243;
    end
    assign _2131 = ~ _314;
    assign _2132 = _303 & _2131;
    assign _2136 = _2132 & _2135;
    assign _2137 = _2136 & _1982;
    assign _2142 = _2137 & _2141;
    assign _2147 = _2142 & _2146;
    assign f_pkt_tx_req1 = _2147 & _2157;
    assign _2161 = f_pkt_tx_req1 | _2160;
    assign _4309 = _2175 ? _1970 : f_pkt_wv0;
    assign _399 = 7'b1000000;
    assign _4294 = _399 < _245;
    assign _245 = host_spec_locs;
    assign _4292 = _245 == _2316;
    assign _4295 = _4292 | _4294;
    assign _4297 = _4295 ? _399 : _245;
    assign _247 = host_spec_locs_we;
    assign _4290 = _247 & _1987;
    assign _4298 = _4290 ? _4297 : _401;
    assign _248 = _4298;
    always @(posedge _379) begin
        if (_377)
            _401 <= _399;
        else
            _401 <= _248;
    end
    assign _2024 = { _401,
                     _3436 };
    assign _2119 = f_pkt_addr0 < _2024;
    assign _2120 = ~ _2119;
    assign _2114 = { gnd,
                     _407 };
    assign _250 = host_pkt0_start;
    assign _2113 = { gnd,
                     _250 };
    assign f_pkt_addr0 = _2113 + _2114;
    assign _2116 = f_pkt_addr0[12:12];
    assign _2117 = ~ _2116;
    assign _252 = host_pkt0_len;
    assign _4304 = _407 + _4275;
    assign _4301 = _407 + _4275;
    assign _4299 = f_pkt_g0 & f_pkt_tx_req0;
    assign _4302 = _4299 ? _4301 : _407;
    assign _4305 = f_pkt_acc0 ? _4304 : _4302;
    assign _4307 = _4086 ? _2336 : _4305;
    assign _253 = _4307;
    always @(posedge _379) begin
        if (_377)
            _407 <= _2336;
        else
            _407 <= _253;
    end
    assign _2112 = _407 < _252;
    assign _2118 = _2112 & _2117;
    assign _2121 = _2118 & _2120;
    assign _2175 = f_pkt_g0 & _2127;
    assign _2171 = ~ f_pkt_wv0;
    assign _2176 = _2171 | _2175;
    assign _2169 = _368 & _366;
    assign f_pkt_push0 = _853 & _2169;
    assign _2177 = f_pkt_push0 & _2176;
    assign f_pkt_acc0 = _2177 & _2121;
    assign _4311 = f_pkt_acc0 ? _1972 : _4309;
    assign _254 = _4311;
    always @(posedge _379) begin
        if (_377)
            f_pkt_wv0 <= _1970;
        else
            f_pkt_wv0 <= _254;
    end
    assign _2123 = _368 & _366;
    assign _2127 = _2123 & f_pkt_wv0;
    assign _2128 = f_pkt_tx_req0 | _2127;
    assign _2129 = ~ _2128;
    assign _2094 = ~ _2093;
    assign _2130 = _2094 & _2129;
    assign f_pkt_g1 = _2130 & _2161;
    assign _4312 = f_pkt_g1 & f_pkt_tx_req1;
    assign _4314 = _4270 ? _1970 : _4312;
    assign _4316 = _4285 ? _1970 : _4314;
    assign _255 = _4316;
    always @(posedge _379) begin
        if (_377)
            _2145 <= _1970;
        else
            _2145 <= _255;
    end
    assign _4340 = _2145 ? _4339 : _4319;
    assign _256 = _4340;
    always @(posedge _379) begin
        if (_377)
            _4319 <= _417;
        else
            _4319 <= _256;
    end
    assign _257 = _4319;
    assign _3639 = _3451 == _2956;
    assign _3640 = _3448 & _3639;
    always @(posedge _379) begin
        if (_377)
            _3641 <= _417;
        else
            if (_3640)
                _3641 <= _3441;
    end
    assign _3633 = _3451 == _2950;
    assign _3634 = _3448 & _3633;
    always @(posedge _379) begin
        if (_377)
            _3635 <= _417;
        else
            if (_3634)
                _3635 <= _3441;
    end
    assign _3627 = _3451 == _2944;
    assign _3628 = _3448 & _3627;
    always @(posedge _379) begin
        if (_377)
            _3629 <= _417;
        else
            if (_3628)
                _3629 <= _3441;
    end
    assign _3621 = _3451 == _2938;
    assign _3622 = _3448 & _3621;
    always @(posedge _379) begin
        if (_377)
            _3623 <= _417;
        else
            if (_3622)
                _3623 <= _3441;
    end
    assign _3615 = _3451 == _2932;
    assign _3616 = _3448 & _3615;
    always @(posedge _379) begin
        if (_377)
            _3617 <= _417;
        else
            if (_3616)
                _3617 <= _3441;
    end
    assign _3609 = _3451 == _2926;
    assign _3610 = _3448 & _3609;
    always @(posedge _379) begin
        if (_377)
            _3611 <= _417;
        else
            if (_3610)
                _3611 <= _3441;
    end
    assign _3603 = _3451 == _2920;
    assign _3604 = _3448 & _3603;
    always @(posedge _379) begin
        if (_377)
            _3605 <= _417;
        else
            if (_3604)
                _3605 <= _3441;
    end
    assign _3597 = _3451 == _2914;
    assign _3598 = _3448 & _3597;
    always @(posedge _379) begin
        if (_377)
            _3599 <= _417;
        else
            if (_3598)
                _3599 <= _3441;
    end
    assign _3591 = _3451 == _2908;
    assign _3592 = _3448 & _3591;
    always @(posedge _379) begin
        if (_377)
            _3593 <= _417;
        else
            if (_3592)
                _3593 <= _3441;
    end
    assign _3585 = _3451 == _2902;
    assign _3586 = _3448 & _3585;
    always @(posedge _379) begin
        if (_377)
            _3587 <= _417;
        else
            if (_3586)
                _3587 <= _3441;
    end
    assign _3579 = _3451 == _2896;
    assign _3580 = _3448 & _3579;
    always @(posedge _379) begin
        if (_377)
            _3581 <= _417;
        else
            if (_3580)
                _3581 <= _3441;
    end
    assign _3573 = _3451 == _2890;
    assign _3574 = _3448 & _3573;
    always @(posedge _379) begin
        if (_377)
            _3575 <= _417;
        else
            if (_3574)
                _3575 <= _3441;
    end
    assign _3567 = _3451 == _2884;
    assign _3568 = _3448 & _3567;
    always @(posedge _379) begin
        if (_377)
            _3569 <= _417;
        else
            if (_3568)
                _3569 <= _3441;
    end
    assign _3561 = _3451 == _2878;
    assign _3562 = _3448 & _3561;
    always @(posedge _379) begin
        if (_377)
            _3563 <= _417;
        else
            if (_3562)
                _3563 <= _3441;
    end
    assign _3555 = _3451 == _2872;
    assign _3556 = _3448 & _3555;
    always @(posedge _379) begin
        if (_377)
            _3557 <= _417;
        else
            if (_3556)
                _3557 <= _3441;
    end
    assign _3549 = _3451 == _2866;
    assign _3550 = _3448 & _3549;
    always @(posedge _379) begin
        if (_377)
            _3551 <= _417;
        else
            if (_3550)
                _3551 <= _3441;
    end
    assign _3543 = _3451 == _2860;
    assign _3544 = _3448 & _3543;
    always @(posedge _379) begin
        if (_377)
            _3545 <= _417;
        else
            if (_3544)
                _3545 <= _3441;
    end
    assign _3537 = _3451 == _2854;
    assign _3538 = _3448 & _3537;
    always @(posedge _379) begin
        if (_377)
            _3539 <= _417;
        else
            if (_3538)
                _3539 <= _3441;
    end
    assign _3531 = _3451 == _2848;
    assign _3532 = _3448 & _3531;
    always @(posedge _379) begin
        if (_377)
            _3533 <= _417;
        else
            if (_3532)
                _3533 <= _3441;
    end
    assign _3525 = _3451 == _2842;
    assign _3526 = _3448 & _3525;
    always @(posedge _379) begin
        if (_377)
            _3527 <= _417;
        else
            if (_3526)
                _3527 <= _3441;
    end
    assign _3519 = _3451 == _2836;
    assign _3520 = _3448 & _3519;
    always @(posedge _379) begin
        if (_377)
            _3521 <= _417;
        else
            if (_3520)
                _3521 <= _3441;
    end
    assign _3513 = _3451 == _2830;
    assign _3514 = _3448 & _3513;
    always @(posedge _379) begin
        if (_377)
            _3515 <= _417;
        else
            if (_3514)
                _3515 <= _3441;
    end
    assign _3507 = _3451 == _2824;
    assign _3508 = _3448 & _3507;
    always @(posedge _379) begin
        if (_377)
            _3509 <= _417;
        else
            if (_3508)
                _3509 <= _3441;
    end
    assign _3501 = _3451 == _2818;
    assign _3502 = _3448 & _3501;
    always @(posedge _379) begin
        if (_377)
            _3503 <= _417;
        else
            if (_3502)
                _3503 <= _3441;
    end
    assign _3495 = _3451 == _2812;
    assign _3496 = _3448 & _3495;
    always @(posedge _379) begin
        if (_377)
            _3497 <= _417;
        else
            if (_3496)
                _3497 <= _3441;
    end
    assign _3489 = _3451 == _2806;
    assign _3490 = _3448 & _3489;
    always @(posedge _379) begin
        if (_377)
            _3491 <= _417;
        else
            if (_3490)
                _3491 <= _3441;
    end
    assign _3483 = _3451 == _2800;
    assign _3484 = _3448 & _3483;
    always @(posedge _379) begin
        if (_377)
            _3485 <= _417;
        else
            if (_3484)
                _3485 <= _3441;
    end
    assign _3477 = _3451 == _2794;
    assign _3478 = _3448 & _3477;
    always @(posedge _379) begin
        if (_377)
            _3479 <= _417;
        else
            if (_3478)
                _3479 <= _3441;
    end
    assign _3471 = _3451 == _2788;
    assign _3472 = _3448 & _3471;
    always @(posedge _379) begin
        if (_377)
            _3473 <= _417;
        else
            if (_3472)
                _3473 <= _3441;
    end
    assign _3465 = _3451 == _2782;
    assign _3466 = _3448 & _3465;
    always @(posedge _379) begin
        if (_377)
            _3467 <= _417;
        else
            if (_3466)
                _3467 <= _3441;
    end
    assign _3459 = _3451 == _2249;
    assign _3460 = _3448 & _3459;
    always @(posedge _379) begin
        if (_377)
            _3461 <= _417;
        else
            if (_3460)
                _3461 <= _3441;
    end
    assign _4342 = _3451 + _2249;
    assign _4343 = _3448 ? _4342 : _3451;
    assign _258 = _4343;
    always @(posedge _379) begin
        if (_377)
            _3451 <= _2247;
        else
            _3451 <= _258;
    end
    assign _3453 = _3451 == _2247;
    assign _3454 = _3448 & _3453;
    assign f_pkt_pd0 = _809 ? _3848 : g_byte_0;
    assign _4350 = _890 & _968;
    assign _4351 = _4350 ? f_pkt_pd1 : _4348;
    assign _4349 = _4345 ? f_pkt_pd1 : _4348;
    assign _4352 = _972 ? _4351 : _4349;
    assign _259 = _4352;
    always @(posedge _379) begin
        if (_377)
            _4348 <= _417;
        else
            _4348 <= _259;
    end
    assign f_pkt_pd1 = _921 ? _3861 : g_byte;
    assign _4388 = _890 ? _4348 : f_pkt_pd1;
    assign _4360 = _4359 ? _1315 : _4357;
    assign _4358 = _4354 ? _1315 : _4357;
    assign _4361 = _1862 ? _4360 : _4358;
    assign _260 = _4361;
    always @(posedge _379) begin
        if (_377)
            _4357 <= _417;
        else
            _4357 <= _260;
    end
    assign _4378 = _1315[6:0];
    assign _4379 = { _4378,
                     _4375 };
    assign _4376 = _1315[7:1];
    assign _4374 = _1035[7:7];
    assign _4373 = _1035[6:6];
    assign _4372 = _1035[5:5];
    assign _4371 = _1035[4:4];
    assign _4370 = _1035[3:3];
    assign _4369 = _1035[2:2];
    assign _4368 = _1035[1:1];
    assign _4367 = _1035[0:0];
    assign _4365 = _1401[102:100];
    assign _4364 = _1395[102:100];
    assign _4363 = _1389[102:100];
    assign _4362 = _1031[102:100];
    always @* begin
        case (f_winner)
        0:
            _4366 <= _4362;
        1:
            _4366 <= _4363;
        2:
            _4366 <= _4364;
        default:
            _4366 <= _4365;
        endcase
    end
    always @* begin
        case (_4366)
        0:
            _4375 <= _4367;
        1:
            _4375 <= _4368;
        2:
            _4375 <= _4369;
        3:
            _4375 <= _4370;
        4:
            _4375 <= _4371;
        5:
            _4375 <= _4372;
        6:
            _4375 <= _4373;
        default:
            _4375 <= _4374;
        endcase
    end
    assign _4377 = { _4375,
                     _4376 };
    always @* begin
        case (_1849)
        0:
            _4380 <= _1315;
        1:
            _4380 <= _4377;
        2:
            _4380 <= _4379;
        default:
            _4380 <= _1315;
        endcase
    end
    assign _4381 = _1835 ? _4380 : _1315;
    assign _261 = _4381;
    always @(posedge _379) begin
        if (_377)
            _1315 <= _417;
        else
            _1315 <= _261;
    end
    assign _4359 = _1004 & f_eng_push;
    assign _4385 = _4359 ? _1004 : _1970;
    assign _4353 = ~ _1004;
    assign _4354 = _4353 & f_eng_push;
    assign _4383 = _4354 ? _1972 : _1004;
    assign _1846 = _1401[97:96];
    assign _1845 = _1395[97:96];
    assign _1844 = _1389[97:96];
    assign _1843 = _1031[97:96];
    always @* begin
        case (f_winner)
        0:
            _1847 <= _1843;
        1:
            _1847 <= _1844;
        2:
            _1847 <= _1845;
        default:
            _1847 <= _1846;
        endcase
    end
    assign _1849 = _1015 ? _2964 : _1847;
    assign _1851 = _1849 == _2236;
    assign _1852 = _1835 & _1851;
    always @(posedge _379) begin
        if (_377)
            f_eng_push <= _1970;
        else
            f_eng_push <= _1852;
    end
    assign _1861 = _1004 | f_eng_push;
    assign _1858 = _890 | _968;
    assign _1859 = ~ _1858;
    assign _1857 = ~ _856;
    assign _1860 = _1857 & _1859;
    assign _1862 = _1860 & _1861;
    assign _4386 = _1862 ? _4385 : _4383;
    assign _262 = _4386;
    always @(posedge _379) begin
        if (_377)
            _1004 <= _1970;
        else
            _1004 <= _262;
    end
    assign _4387 = _1004 ? _4357 : _1315;
    assign _4389 = _972 ? _4388 : _4387;
    assign _4390 = _856 ? f_pkt_pd0 : _4389;
    assign _263 = _4390;
    assign _264 = _263;
    assign _266 = host_tx_data;
    assign _3441 = _319 ? _264 : _266;
    always @(posedge _379) begin
        if (_377)
            _3455 <= _417;
        else
            if (_3454)
                _3455 <= _3441;
    end
    assign _4396 = _3440 + _2249;
    assign _4393 = ~ _1318;
    assign _1963 = ~ _314;
    assign _1964 = _303 & _1963;
    assign _1965 = ~ _1964;
    assign _1966 = _1962 & _1965;
    assign _1947 = ~ _366;
    assign _1948 = _368 & _1947;
    assign _1949 = ~ _1948;
    assign _1950 = _1946 & _1949;
    assign _1967 = _1950 | _1966;
    assign _1932 = _1928 == _2321;
    assign _1927 = _1384[28:27];
    assign _1925 = _1401[95:94];
    assign _1924 = _1395[95:94];
    assign _1923 = _1389[95:94];
    assign _1922 = _1031[95:94];
    always @* begin
        case (f_winner)
        0:
            _1926 <= _1922;
        1:
            _1926 <= _1923;
        2:
            _1926 <= _1924;
        default:
            _1926 <= _1925;
        endcase
    end
    assign _1928 = _1015 ? _1927 : _1926;
    assign _1930 = _1928 == _2320;
    assign _1933 = _1930 | _1932;
    assign _4391 = _1835 & _1933;
    assign _4392 = _4391 | _1967;
    assign _267 = _4392;
    assign _4394 = _267 & _4393;
    assign _4397 = _4394 ? _4396 : _3440;
    assign _268 = _4397;
    always @(posedge _379) begin
        if (_377)
            _3440 <= _2247;
        else
            _3440 <= _268;
    end
    always @* begin
        case (_3440)
        0:
            _3642 <= _3455;
        1:
            _3642 <= _3461;
        2:
            _3642 <= _3467;
        3:
            _3642 <= _3473;
        4:
            _3642 <= _3479;
        5:
            _3642 <= _3485;
        6:
            _3642 <= _3491;
        7:
            _3642 <= _3497;
        8:
            _3642 <= _3503;
        9:
            _3642 <= _3509;
        10:
            _3642 <= _3515;
        11:
            _3642 <= _3521;
        12:
            _3642 <= _3527;
        13:
            _3642 <= _3533;
        14:
            _3642 <= _3539;
        15:
            _3642 <= _3545;
        16:
            _3642 <= _3551;
        17:
            _3642 <= _3557;
        18:
            _3642 <= _3563;
        19:
            _3642 <= _3569;
        20:
            _3642 <= _3575;
        21:
            _3642 <= _3581;
        22:
            _3642 <= _3587;
        23:
            _3642 <= _3593;
        24:
            _3642 <= _3599;
        25:
            _3642 <= _3605;
        26:
            _3642 <= _3611;
        27:
            _3642 <= _3617;
        28:
            _3642 <= _3623;
        29:
            _3642 <= _3629;
        30:
            _3642 <= _3635;
        default:
            _3642 <= _3641;
        endcase
    end
    assign _4119 = ~ _314;
    assign _4120 = _303 & _4119;
    assign _4121 = _4120 ? _257 : _3642;
    assign _269 = _2140;
    assign _1959 = ~ _269;
    assign _1957 = ~ _314;
    assign _1958 = _303 & _1957;
    assign _1960 = _1958 ? _1959 : _1318;
    assign _4123 = _1960 ? _879 : _4121;
    assign _3859 = g_byte[7:1];
    assign _3860 = { _737,
                     _3859 };
    assign _3857 = g_byte[6:0];
    assign _3858 = { _3857,
                     _737 };
    assign _3861 = _272 ? _3860 : _3858;
    assign _4402 = _915 ? _3861 : _4401;
    assign _4403 = _906 ? _4402 : _4401;
    assign _4404 = _891 ? _4403 : _4401;
    assign _4405 = _746 ? _4401 : _4404;
    assign _4398 = g_data_left ? _4124 : g_byte;
    assign _4399 = _731 ? g_byte : _4398;
    assign _4400 = _947 ? _4399 : g_byte;
    assign _4401 = _939 ? _4400 : g_byte;
    assign _4406 = _701 ? _4405 : _4401;
    assign _270 = _4406;
    always @(posedge _379) begin
        if (_377)
            g_byte <= _417;
        else
            g_byte <= _270;
    end
    assign _4124 = _1955 ? _4123 : g_byte;
    assign _4125 = _4124[0:0];
    assign _4133 = { _4125,
                     _4126,
                     _4127,
                     _4128,
                     _4129,
                     _4130,
                     _4131,
                     _4132 };
    assign _272 = host_lane1_lsb_first;
    assign _4134 = _272 ? _4124 : _4133;
    assign _4135 = _4134[0:0];
    assign _4414 = g_bitpos + _592;
    assign _4415 = _915 ? _4414 : _4412;
    assign _4416 = _906 ? _4415 : _4412;
    assign _4417 = _891 ? _4416 : _4412;
    assign _4418 = _746 ? _4412 : _4417;
    assign _4408 = g_bitpos + _592;
    assign _4409 = g_data_left ? _4408 : g_bitpos;
    assign _4410 = _731 ? g_bitpos : _4409;
    assign _4411 = _947 ? _4410 : g_bitpos;
    assign _4412 = _939 ? _4411 : g_bitpos;
    assign _4419 = _701 ? _4418 : _4412;
    assign _4421 = _603 ? _562 : _4419;
    assign _273 = _4421;
    always @(posedge _379) begin
        if (_377)
            g_bitpos <= _562;
        else
            g_bitpos <= _273;
    end
    always @* begin
        case (g_bitpos)
        0:
            _4143 <= _4135;
        1:
            _4143 <= _4136;
        2:
            _4143 <= _4137;
        3:
            _4143 <= _4138;
        4:
            _4143 <= _4139;
        5:
            _4143 <= _4140;
        6:
            _4143 <= _4141;
        default:
            _4143 <= _4142;
        endcase
    end
    assign _275 = host_lane1_crc_inv;
    assign _277 = host_lane1_init;
    assign _4474 = g_crc[30:0];
    assign _4476 = { _4474,
                     _1970 };
    assign _4467 = g_crc[31:31];
    assign _4468 = _737 ^ _4467;
    assign _4470 = _4468 ? _286 : _2364;
    assign _4464 = g_crc[30:0];
    assign _4466 = { _4464,
                     _1970 };
    assign _4471 = _4466 ^ _4470;
    assign _279 = host_lane1_len_pos;
    assign _4460 = g_cnt[5:0];
    assign _4461 = _4460 < _279;
    assign _4462 = ~ _4461;
    assign _4455 = g_cnt[15:6];
    assign _4457 = _4455 == _2288;
    assign _4458 = ~ _4457;
    assign _281 = host_lane1_crc_resid;
    assign _4454 = ~ _281;
    assign _4459 = _4454 | _4458;
    assign _4463 = _4459 | _4462;
    assign _4472 = _4463 ? _4471 : _4453;
    assign _4473 = _906 ? _4472 : _4453;
    assign _283 = host_lane1_crc_width;
    assign _4431 = g_left - _3317;
    assign _4432 = _3294 ? _4431 : _4429;
    assign _4433 = _891 ? _4432 : _4429;
    assign _4434 = _746 ? _4429 : _4433;
    assign _4425 = g_left - _3317;
    assign _4426 = g_data_left ? g_left : _4425;
    assign _4427 = _731 ? g_left : _4426;
    assign _4428 = _947 ? _4427 : g_left;
    assign _4429 = _939 ? _4428 : g_left;
    assign _4435 = _701 ? _4434 : _4429;
    assign _4436 = _4423 ? _283 : _4435;
    assign _4438 = _603 ? _3436 : _4436;
    assign _284 = _4438;
    always @(posedge _379) begin
        if (_377)
            g_left <= _3436;
        else
            g_left <= _284;
    end
    assign _945 = g_left == _3436;
    assign _946 = ~ _945;
    assign _3292 = ~ g_data_left;
    assign _3291 = _701 & _891;
    assign _3293 = _3291 & _3292;
    assign _3294 = _3293 & _946;
    assign _4477 = _3294 ? _4476 : _4473;
    assign _891 = ~ _731;
    assign _4478 = _891 ? _4477 : _4453;
    assign _4479 = _746 ? _4453 : _4478;
    assign _286 = host_lane1_poly;
    assign _4445 = g_crc[31:31];
    assign _4446 = _4145 ^ _4445;
    assign _4448 = _4446 ? _286 : _2364;
    assign _4442 = g_crc[30:0];
    assign _4444 = { _4442,
                     _1970 };
    assign _4449 = _4444 ^ _4448;
    assign _4439 = g_crc[30:0];
    assign _4441 = { _4439,
                     _1970 };
    assign _4450 = g_data_left ? _4449 : _4441;
    assign _4451 = _731 ? g_crc : _4450;
    assign _4452 = _947 ? _4451 : g_crc;
    assign _4453 = _939 ? _4452 : g_crc;
    assign _4480 = _701 ? _4479 : _4453;
    assign _4481 = _603 ? _277 : _4480;
    assign _4483 = _601 ? _2364 : _4481;
    assign _287 = _4483;
    always @(posedge _379) begin
        if (_377)
            g_crc <= _2364;
        else
            g_crc <= _287;
    end
    assign _3298 = g_crc[31:31];
    assign _3299 = _3298 ^ _275;
    assign _4144 = g_data_left ? _4143 : _3299;
    assign _4145 = _731 ? _743 : _4144;
    assign _4484 = _947 ? _4145 : g_last;
    assign _4485 = _939 ? _4484 : g_last;
    assign _4487 = _701 ? _4486 : _4485;
    assign _4489 = _603 ? _1972 : _4487;
    assign _288 = _4489;
    always @(posedge _379) begin
        if (_377)
            g_last <= vdd;
        else
            g_last <= _288;
    end
    assign _742 = ~ g_last;
    assign _739 = _293 == _2320;
    assign _743 = _739 ? _742 : gnd;
    assign _4491 = _308 == _2320;
    assign _4492 = _4491 ? _621 : g_prev;
    assign _4493 = _701 ? _4492 : g_prev;
    assign _4495 = _603 ? _1972 : _4493;
    assign _289 = _4495;
    always @(posedge _379) begin
        if (_377)
            g_prev <= vdd;
        else
            g_prev <= _289;
    end
    assign _736 = _621 == g_prev;
    assign _733 = _308 == _2320;
    assign _737 = _733 ? _736 : _621;
    assign _744 = _737 == _743;
    assign _745 = ~ _744;
    assign _746 = _731 & _745;
    assign _4506 = _746 ? _4501 : _4505;
    assign _4497 = g_cnt + _5199;
    assign _4498 = g_data_left ? _4497 : g_cnt;
    assign _4499 = _731 ? g_cnt : _4498;
    assign _4500 = _947 ? _4499 : g_cnt;
    assign _4501 = _939 ? _4500 : g_cnt;
    assign _4507 = _701 ? _4506 : _4501;
    assign _4509 = _603 ? _1817 : _4507;
    assign _290 = _4509;
    always @(posedge _379) begin
        if (_377)
            g_cnt <= _1817;
        else
            g_cnt <= _290;
    end
    assign g_data_left = g_cnt < _904;
    assign _940 = _731 | g_data_left;
    assign _947 = _940 | _946;
    assign _4526 = _947 ? _4525 : g_run;
    assign _4527 = _939 ? _4526 : g_run;
    assign _4545 = _701 ? _4544 : _4527;
    assign _4547 = _603 ? _562 : _4545;
    assign _291 = _4547;
    always @(posedge _379) begin
        if (_377)
            g_run <= _562;
        else
            g_run <= _291;
    end
    assign _730 = g_run == _223;
    assign _293 = host_lane1_stuff;
    assign _725 = _293 == _2964;
    assign _726 = ~ _725;
    assign _731 = _726 & _730;
    assign _1951 = ~ _731;
    assign _1952 = _1951 & g_data_left;
    assign _1955 = _1952 & _1954;
    assign _697 = ~ _691;
    assign _698 = _694 & _697;
    always @(posedge _379) begin
        if (_377)
            _694 <= _1970;
        else
            _694 <= _691;
    end
    assign _695 = ~ _694;
    assign _687 = _453[7:7];
    assign _686 = _453[6:6];
    assign _685 = _453[5:5];
    assign _684 = _453[4:4];
    assign _683 = _453[3:3];
    assign _682 = _453[2:2];
    assign _681 = _453[1:1];
    assign _680 = _453[0:0];
    assign _295 = host_lane1_clk_pin;
    always @* begin
        case (_295)
        0:
            _688 <= _680;
        1:
            _688 <= _681;
        2:
            _688 <= _682;
        3:
            _688 <= _683;
        4:
            _688 <= _684;
        5:
            _688 <= _685;
        6:
            _688 <= _686;
        default:
            _688 <= _687;
        endcase
    end
    always @(posedge _379) begin
        if (_377)
            _691 <= _1970;
        else
            _691 <= _688;
    end
    assign _696 = _691 & _695;
    assign _297 = host_lane1_clk_edge;
    assign _699 = _297 ? _698 : _696;
    assign _299 = host_lane1_div_int;
    assign _670 = _299[15:1];
    assign _671 = { _1970,
                    _670 };
    always @(posedge _379) begin
        if (_377)
            _674 <= _1817;
        else
            _674 <= _671;
    end
    assign _935 = _674 == _1817;
    assign _933 = _639 == _1817;
    assign _936 = _667 ? _935 : _933;
    assign _937 = _635 ? vdd : _936;
    assign _938 = _310 ? _699 : _937;
    assign _930 = ~ _314;
    assign _929 = _608 | _928;
    assign _931 = _929 & _930;
    assign _939 = _931 & _938;
    assign _1956 = _939 & _1955;
    assign _1962 = _1956 & _1961;
    assign _4548 = ~ _314;
    assign _4549 = _303 & _4548;
    assign _4550 = _4549 & _1962;
    assign _4554 = _4550 ? _1970 : _4552;
    assign _4270 = _363 == _2034;
    assign _4556 = _4270 ? _1970 : _4554;
    assign _4283 = _363 == _565;
    assign _4281 = _363 == _2033;
    assign _4284 = _4281 | _4283;
    assign _4285 = _4284 | _386;
    assign _4558 = _4285 ? _1970 : _4556;
    assign _300 = _4558;
    always @(posedge _379) begin
        if (_377)
            _2140 <= _1970;
        else
            _2140 <= _300;
    end
    assign _4560 = _2140 | _4559;
    assign _301 = _4560;
    assign _925 = ~ _314;
    assign _303 = host_pkt1_en;
    assign _926 = _303 & _925;
    assign _927 = _630 & _926;
    assign _928 = _927 & _301;
    assign _4173 = _630 & _628;
    assign _755 = g_mode == _2236;
    assign _4172 = _608 | _755;
    assign _4174 = _4172 | _4173;
    assign _4175 = _4174 | _928;
    assign _4177 = _4175 & _4176;
    assign _4570 = _4177 ? _4569 : _639;
    assign _4572 = _603 ? _1817 : _4570;
    assign _304 = _4572;
    always @(posedge _379) begin
        if (_377)
            _639 <= _1817;
        else
            _639 <= _304;
    end
    assign _646 = _639 < _645;
    assign _647 = ~ _646;
    assign _636 = _628 & _632;
    assign _648 = _636 & _647;
    assign _665 = _648 & _664;
    assign _667 = _665 & _666;
    assign _676 = _667 ? _675 : _668;
    assign _632 = _308 == _2321;
    assign _633 = ~ _632;
    assign _630 = g_mode == _2320;
    assign _634 = _630 | _633;
    assign _627 = ~ _310;
    always @(posedge _379) begin
        if (_377)
            _624 <= _1970;
        else
            _624 <= _621;
    end
    assign _617 = _453[7:7];
    assign _616 = _453[6:6];
    assign _615 = _453[5:5];
    assign _614 = _453[4:4];
    assign _613 = _453[3:3];
    assign _612 = _453[2:2];
    assign _611 = _453[1:1];
    assign _610 = _453[0:0];
    assign _306 = host_lane1_data_pin;
    always @* begin
        case (_306)
        0:
            _618 <= _610;
        1:
            _618 <= _611;
        2:
            _618 <= _612;
        3:
            _618 <= _613;
        4:
            _618 <= _614;
        5:
            _618 <= _615;
        6:
            _618 <= _616;
        default:
            _618 <= _617;
        endcase
    end
    always @(posedge _379) begin
        if (_377)
            _621 <= _1970;
        else
            _621 <= _618;
    end
    assign _625 = _621 ^ _624;
    assign _626 = _314 & _625;
    assign _628 = _626 & _627;
    assign _635 = _628 & _634;
    assign _679 = _635 ? _678 : _676;
    assign _700 = _310 ? _699 : _679;
    assign _308 = host_lane1_code;
    assign _708 = _308 == _2321;
    assign _709 = ~ _708;
    assign _310 = host_lane1_clk_pin_en;
    assign _705 = ~ _310;
    assign _312 = host_lane1_readback;
    assign _314 = host_lane1_dir;
    assign _702 = ~ _314;
    assign _703 = _608 & _702;
    assign _704 = _703 & _312;
    assign _706 = _704 & _705;
    assign _710 = _706 & _709;
    assign _711 = _710 & _700;
    assign _716 = _711 & _715;
    assign _4582 = _716 ? _2964 : _4580;
    assign _4634 = _701 ? _4633 : _4582;
    assign _923 = _363 == _2033;
    assign _4636 = _923 ? _2964 : _4634;
    assign _4423 = _363 == _2032;
    assign _4643 = _4423 ? _4642 : _4636;
    assign _603 = _363 == _2034;
    assign _4650 = _603 ? _4649 : _4643;
    assign _600 = _363 == _565;
    assign _601 = _600 | _386;
    assign _4652 = _601 ? _2964 : _4650;
    assign _315 = _4652;
    always @(posedge _379) begin
        if (_377)
            g_mode <= _2964;
        else
            g_mode <= _315;
    end
    assign _608 = g_mode == _2321;
    assign _609 = _608 & _314;
    assign _701 = _609 & _700;
    assign _892 = _701 & _891;
    assign _906 = _892 & g_data_left;
    assign _915 = _906 & _914;
    assign _921 = _915 & _920;
    assign _965 = _921 | _964;
    assign _968 = _965 & _967;
    assign _4344 = ~ _890;
    assign _4345 = _4344 & _968;
    assign _4654 = _4345 ? _1972 : _890;
    assign _4657 = _972 ? _4656 : _4654;
    assign _316 = _4657;
    always @(posedge _379) begin
        if (_377)
            _890 <= _1970;
        else
            _890 <= _316;
    end
    assign _971 = _890 | _968;
    assign _970 = ~ _856;
    assign _972 = _970 & _971;
    assign _854 = _368 & _366;
    assign _855 = ~ _854;
    assign _848 = ~ _809;
    assign _842 = g_bitpos_0 + _592;
    assign _837 = ~ _575;
    assign g_tx_bit_0 = _827 & _835;
    assign _838 = g_tx_bit_0 & _837;
    assign _839 = _838 & g_data_left_0;
    assign _840 = _803 | _839;
    assign _843 = _840 ? _842 : g_bitpos_0;
    assign _845 = _843 == _562;
    assign _846 = ~ _845;
    assign _812 = _811 & _366;
    assign _847 = _812 & _846;
    assign _849 = _847 & _848;
    always @(posedge _379) begin
        if (_377)
            _852 <= _1970;
        else
            _852 <= _849;
    end
    assign _808 = g_bitpos_0 == _2032;
    assign _809 = _803 & _808;
    assign _853 = _809 | _852;
    assign _856 = _853 & _855;
    assign _3424 = _856 | _972;
    assign _318 = host_rx_to_tx;
    assign _3425 = _318 & _3424;
    assign _319 = _3425;
    assign _3446 = _319 | _3445;
    assign _3448 = _3446 & _3447;
    assign _4658 = _3448 ^ _4394;
    assign _4664 = _4658 ? _4663 : _320;
    always @(posedge _379) begin
        if (_377)
            _4667 <= _3436;
        else
            _4667 <= _4664;
    end
    assign _320 = _4667;
    assign _1318 = _320 == _3436;
    assign _1941 = ~ _366;
    assign _1942 = _368 & _1941;
    assign _1944 = _1942 ? _1943 : _1318;
    assign _3937 = _1944 ? _879 : _3935;
    assign _3846 = g_byte_0[7:1];
    assign _3847 = { _581,
                     _3846 };
    assign _3844 = g_byte_0[6:0];
    assign _3845 = { _3844,
                     _581 };
    assign _3848 = _323 ? _3847 : _3845;
    assign _4672 = _803 ? _3848 : _4671;
    assign _4673 = _794 ? _4672 : _4671;
    assign _4674 = _779 ? _4673 : _4671;
    assign _4675 = _591 ? _4671 : _4674;
    assign _4668 = g_data_left_0 ? _3938 : g_byte_0;
    assign _4669 = _575 ? g_byte_0 : _4668;
    assign _4670 = _835 ? _4669 : g_byte_0;
    assign _4671 = _827 ? _4670 : g_byte_0;
    assign _4676 = _545 ? _4675 : _4671;
    assign _321 = _4676;
    always @(posedge _379) begin
        if (_377)
            g_byte_0 <= _417;
        else
            g_byte_0 <= _321;
    end
    assign _3938 = _1939 ? _3937 : g_byte_0;
    assign _3939 = _3938[0:0];
    assign _3947 = { _3939,
                     _3940,
                     _3941,
                     _3942,
                     _3943,
                     _3944,
                     _3945,
                     _3946 };
    assign _323 = host_lane0_lsb_first;
    assign _3948 = _323 ? _3938 : _3947;
    assign _3949 = _3948[0:0];
    assign _4684 = g_bitpos_0 + _592;
    assign _325 = host_lane0_skip;
    assign _799 = g_cnt_0[5:0];
    assign _800 = _799 < _325;
    assign _801 = ~ _800;
    assign _795 = g_cnt_0[15:6];
    assign _797 = _795 == _2288;
    assign _798 = ~ _797;
    assign _802 = _798 | _801;
    assign _803 = _794 & _802;
    assign _4685 = _803 ? _4684 : _4682;
    assign _4686 = _794 ? _4685 : _4682;
    assign _4687 = _779 ? _4686 : _4682;
    assign _4688 = _591 ? _4682 : _4687;
    assign _4678 = g_bitpos_0 + _592;
    assign _4679 = g_data_left_0 ? _4678 : g_bitpos_0;
    assign _4680 = _575 ? g_bitpos_0 : _4679;
    assign _4681 = _835 ? _4680 : g_bitpos_0;
    assign _4682 = _827 ? _4681 : g_bitpos_0;
    assign _4689 = _545 ? _4688 : _4682;
    assign _4691 = _444 ? _562 : _4689;
    assign _326 = _4691;
    always @(posedge _379) begin
        if (_377)
            g_bitpos_0 <= _562;
        else
            g_bitpos_0 <= _326;
    end
    always @* begin
        case (g_bitpos_0)
        0:
            _3957 <= _3949;
        1:
            _3957 <= _3950;
        2:
            _3957 <= _3951;
        3:
            _3957 <= _3952;
        4:
            _3957 <= _3953;
        5:
            _3957 <= _3954;
        6:
            _3957 <= _3955;
        default:
            _3957 <= _3956;
        endcase
    end
    assign _328 = host_lane0_crc_inv;
    assign _330 = host_lane0_init;
    assign _4744 = g_crc_0[30:0];
    assign _4746 = { _4744,
                     _1970 };
    assign _4737 = g_crc_0[31:31];
    assign _4738 = _581 ^ _4737;
    assign _4740 = _4738 ? _339 : _2364;
    assign _4734 = g_crc_0[30:0];
    assign _4736 = { _4734,
                     _1970 };
    assign _4741 = _4736 ^ _4740;
    assign _332 = host_lane0_len_pos;
    assign _4730 = g_cnt_0[5:0];
    assign _4731 = _4730 < _332;
    assign _4732 = ~ _4731;
    assign _4725 = g_cnt_0[15:6];
    assign _4727 = _4725 == _2288;
    assign _4728 = ~ _4727;
    assign _334 = host_lane0_crc_resid;
    assign _4724 = ~ _334;
    assign _4729 = _4724 | _4728;
    assign _4733 = _4729 | _4732;
    assign _4742 = _4733 ? _4741 : _4723;
    assign _780 = _545 & _779;
    assign _794 = _780 & g_data_left_0;
    assign _4743 = _794 ? _4742 : _4723;
    assign _336 = host_lane0_crc_width;
    assign _4701 = g_left_0 - _3317;
    assign _4702 = _3370 ? _4701 : _4699;
    assign _4703 = _779 ? _4702 : _4699;
    assign _4704 = _591 ? _4699 : _4703;
    assign _4695 = g_left_0 - _3317;
    assign _4696 = g_data_left_0 ? g_left_0 : _4695;
    assign _4697 = _575 ? g_left_0 : _4696;
    assign _4698 = _835 ? _4697 : g_left_0;
    assign _4699 = _827 ? _4698 : g_left_0;
    assign _4705 = _545 ? _4704 : _4699;
    assign _4706 = _4693 ? _336 : _4705;
    assign _4708 = _444 ? _3436 : _4706;
    assign _337 = _4708;
    always @(posedge _379) begin
        if (_377)
            g_left_0 <= _3436;
        else
            g_left_0 <= _337;
    end
    assign _833 = g_left_0 == _3436;
    assign _834 = ~ _833;
    assign _3368 = ~ g_data_left_0;
    assign _3367 = _545 & _779;
    assign _3369 = _3367 & _3368;
    assign _3370 = _3369 & _834;
    assign _4747 = _3370 ? _4746 : _4743;
    assign _779 = ~ _575;
    assign _4748 = _779 ? _4747 : _4723;
    assign _4749 = _591 ? _4723 : _4748;
    assign _339 = host_lane0_poly;
    assign _4715 = g_crc_0[31:31];
    assign _4716 = _3959 ^ _4715;
    assign _4718 = _4716 ? _339 : _2364;
    assign _4712 = g_crc_0[30:0];
    assign _4714 = { _4712,
                     _1970 };
    assign _4719 = _4714 ^ _4718;
    assign _4709 = g_crc_0[30:0];
    assign _4711 = { _4709,
                     _1970 };
    assign _4720 = g_data_left_0 ? _4719 : _4711;
    assign _4721 = _575 ? g_crc_0 : _4720;
    assign _4722 = _835 ? _4721 : g_crc_0;
    assign _4723 = _827 ? _4722 : g_crc_0;
    assign _4750 = _545 ? _4749 : _4723;
    assign _4751 = _444 ? _330 : _4750;
    assign _4753 = _442 ? _2364 : _4751;
    assign _340 = _4753;
    always @(posedge _379) begin
        if (_377)
            g_crc_0 <= _2364;
        else
            g_crc_0 <= _340;
    end
    assign _3374 = g_crc_0[31:31];
    assign _3375 = _3374 ^ _328;
    assign _3958 = g_data_left_0 ? _3957 : _3375;
    assign _3959 = _575 ? _588 : _3958;
    assign _4754 = _835 ? _3959 : g_last_0;
    assign _4755 = _827 ? _4754 : g_last_0;
    assign _4757 = _545 ? _4756 : _4755;
    assign _4759 = _444 ? _1972 : _4757;
    assign _341 = _4759;
    always @(posedge _379) begin
        if (_377)
            g_last_0 <= vdd;
        else
            g_last_0 <= _341;
    end
    assign _587 = ~ g_last_0;
    assign _583 = _346 == _2320;
    assign _588 = _583 ? _587 : gnd;
    assign _4761 = _357 == _2320;
    assign _4762 = _4761 ? _465 : g_prev_0;
    assign _4763 = _545 ? _4762 : g_prev_0;
    assign _4765 = _444 ? _1972 : _4763;
    assign _342 = _4765;
    always @(posedge _379) begin
        if (_377)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _342;
    end
    assign _580 = _465 == g_prev_0;
    assign _577 = _357 == _2320;
    assign _581 = _577 ? _580 : _465;
    assign _589 = _581 == _588;
    assign _590 = ~ _589;
    assign _591 = _575 & _590;
    assign _4776 = _591 ? _4771 : _4775;
    assign _4767 = g_cnt_0 + _5199;
    assign _4768 = g_data_left_0 ? _4767 : g_cnt_0;
    assign _4769 = _575 ? g_cnt_0 : _4768;
    assign _4770 = _835 ? _4769 : g_cnt_0;
    assign _4771 = _827 ? _4770 : g_cnt_0;
    assign _4777 = _545 ? _4776 : _4771;
    assign _4779 = _444 ? _1817 : _4777;
    assign _343 = _4779;
    always @(posedge _379) begin
        if (_377)
            g_cnt_0 <= _1817;
        else
            g_cnt_0 <= _343;
    end
    assign g_data_left_0 = g_cnt_0 < _792;
    assign _828 = _575 | g_data_left_0;
    assign _835 = _828 | _834;
    assign _4796 = _835 ? _4795 : g_run_0;
    assign _4797 = _827 ? _4796 : g_run_0;
    assign _4815 = _545 ? _4814 : _4797;
    assign _4817 = _444 ? _562 : _4815;
    assign _344 = _4817;
    always @(posedge _379) begin
        if (_377)
            g_run_0 <= _562;
        else
            g_run_0 <= _344;
    end
    assign _574 = g_run_0 == _198;
    assign _346 = host_lane0_stuff;
    assign _569 = _346 == _2964;
    assign _570 = ~ _569;
    assign _575 = _570 & _574;
    assign _1935 = ~ _575;
    assign _1936 = _1935 & g_data_left_0;
    assign _1939 = _1936 & _1938;
    assign _541 = ~ _535;
    assign _542 = _538 & _541;
    always @(posedge _379) begin
        if (_377)
            _538 <= _1970;
        else
            _538 <= _535;
    end
    assign _539 = ~ _538;
    assign _531 = _453[7:7];
    assign _530 = _453[6:6];
    assign _529 = _453[5:5];
    assign _528 = _453[4:4];
    assign _527 = _453[3:3];
    assign _526 = _453[2:2];
    assign _525 = _453[1:1];
    assign _524 = _453[0:0];
    assign _348 = host_lane0_clk_pin;
    always @* begin
        case (_348)
        0:
            _532 <= _524;
        1:
            _532 <= _525;
        2:
            _532 <= _526;
        3:
            _532 <= _527;
        4:
            _532 <= _528;
        5:
            _532 <= _529;
        6:
            _532 <= _530;
        default:
            _532 <= _531;
        endcase
    end
    always @(posedge _379) begin
        if (_377)
            _535 <= _1970;
        else
            _535 <= _532;
    end
    assign _540 = _535 & _539;
    assign _350 = host_lane0_clk_edge;
    assign _543 = _350 ? _542 : _540;
    assign _352 = host_lane0_div_int;
    assign _514 = _352[15:1];
    assign _515 = { _1970,
                    _514 };
    always @(posedge _379) begin
        if (_377)
            _518 <= _1817;
        else
            _518 <= _515;
    end
    assign _823 = _518 == _1817;
    assign _821 = _483 == _1817;
    assign _824 = _511 ? _823 : _821;
    assign _825 = _479 ? vdd : _824;
    assign _826 = _361 ? _543 : _825;
    assign _818 = ~ _366;
    assign _817 = _449 | _816;
    assign _819 = _817 & _818;
    assign _827 = _819 & _826;
    assign _1940 = _827 & _1939;
    assign _1946 = _1940 & _1945;
    assign _4818 = ~ _366;
    assign _4819 = _368 & _4818;
    assign _4820 = _4819 & _1946;
    assign _4824 = _4820 ? _1970 : _4822;
    assign _4826 = _4086 ? _1970 : _4824;
    assign _4828 = _4084 ? _1970 : _4826;
    assign _353 = _4828;
    always @(posedge _379) begin
        if (_377)
            _2104 <= _1970;
        else
            _2104 <= _353;
    end
    assign _4830 = _2104 | _4829;
    assign _354 = _4830;
    assign _813 = ~ _366;
    assign _814 = _368 & _813;
    assign _815 = _474 & _814;
    assign _816 = _815 & _354;
    assign _3987 = _474 & _472;
    assign _767 = g_mode_0 == _2236;
    assign _3986 = _449 | _767;
    assign _3988 = _3986 | _3987;
    assign _3989 = _3988 | _816;
    assign _3991 = _3989 & _3990;
    assign _4840 = _3991 ? _4839 : _483;
    assign _4842 = _444 ? _1817 : _4840;
    assign _355 = _4842;
    always @(posedge _379) begin
        if (_377)
            _483 <= _1817;
        else
            _483 <= _355;
    end
    assign _490 = _483 < _489;
    assign _491 = ~ _490;
    assign _480 = _472 & _476;
    assign _492 = _480 & _491;
    assign _509 = _492 & _508;
    assign _511 = _509 & _510;
    assign _520 = _511 ? _519 : _512;
    assign _357 = host_lane0_code;
    assign _476 = _357 == _2321;
    assign _477 = ~ _476;
    assign _478 = _474 | _477;
    assign _471 = ~ _361;
    always @(posedge _379) begin
        if (_377)
            _468 <= _1970;
        else
            _468 <= _465;
    end
    assign _461 = _453[7:7];
    assign _460 = _453[6:6];
    assign _459 = _453[5:5];
    assign _458 = _453[4:4];
    assign _457 = _453[3:3];
    assign _456 = _453[2:2];
    assign _455 = _453[1:1];
    assign _454 = _453[0:0];
    assign _359 = host_lane0_data_pin;
    always @* begin
        case (_359)
        0:
            _462 <= _454;
        1:
            _462 <= _455;
        2:
            _462 <= _456;
        3:
            _462 <= _457;
        4:
            _462 <= _458;
        5:
            _462 <= _459;
        6:
            _462 <= _460;
        default:
            _462 <= _461;
        endcase
    end
    always @(posedge _379) begin
        if (_377)
            _465 <= _1970;
        else
            _465 <= _462;
    end
    assign _469 = _465 ^ _468;
    assign _470 = _366 & _469;
    assign _472 = _470 & _471;
    assign _479 = _472 & _478;
    assign _523 = _479 ? _522 : _520;
    assign _361 = host_lane0_clk_pin_en;
    assign _544 = _361 ? _543 : _523;
    assign _449 = g_mode_0 == _2321;
    assign _450 = _449 & _366;
    assign _545 = _450 & _544;
    assign _4904 = _545 ? _4903 : _4852;
    assign _811 = _363 == _564;
    assign _4906 = _811 ? _2964 : _4904;
    assign _4693 = _363 == _2038;
    assign _4913 = _4693 ? _4912 : _4906;
    assign _444 = _363 == _592;
    assign _4920 = _444 ? _4919 : _4913;
    assign _441 = _363 == _565;
    assign _442 = _441 | _386;
    assign _4922 = _442 ? _2964 : _4920;
    assign _362 = _4922;
    always @(posedge _379) begin
        if (_377)
            g_mode_0 <= _2964;
        else
            g_mode_0 <= _362;
    end
    assign _474 = g_mode_0 == _2320;
    assign _1983 = _474 | _449;
    assign _4086 = _363 == _592;
    assign _4928 = _4086 ? _1972 : _2099;
    assign _4082 = _363 == _565;
    assign _3014 = _1401[90:88];
    assign _3013 = _1395[90:88];
    assign _3012 = _1389[90:88];
    assign _3011 = _1031[90:88];
    always @* begin
        case (f_winner)
        0:
            _3015 <= _3011;
        1:
            _3015 <= _3012;
        2:
            _3015 <= _3013;
        default:
            _3015 <= _3014;
        endcase
    end
    assign _1401 = _1030[511:400];
    assign _3007 = _1401[87:87];
    assign _1395 = _1030[399:288];
    assign _3006 = _1395[87:87];
    assign _3005 = _1389[87:87];
    assign _3004 = _1031[87:87];
    always @* begin
        case (f_winner)
        0:
            _3008 <= _3004;
        1:
            _3008 <= _3005;
        2:
            _3008 <= _3006;
        default:
            _3008 <= _3007;
        endcase
    end
    assign _4923 = ~ _3008;
    assign _4924 = _1834 & _4923;
    assign _4926 = _4924 ? _3015 : _562;
    assign _363 = _4926;
    assign _4080 = _363 == _564;
    assign _4083 = _4080 | _4082;
    assign _4084 = _4083 | _386;
    assign _4930 = _4084 ? _1970 : _4928;
    assign _364 = _4930;
    always @(posedge _379) begin
        if (_377)
            _2099 <= _1970;
        else
            _2099 <= _364;
    end
    assign _366 = host_lane0_dir;
    assign _2095 = ~ _366;
    assign _368 = host_pkt0_en;
    assign _2096 = _368 & _2095;
    assign _2100 = _2096 & _2099;
    assign _2101 = _2100 & _1983;
    assign _2106 = _2101 & _2105;
    assign _2111 = _2106 & _2110;
    assign f_pkt_tx_req0 = _2111 & _2121;
    assign _2173 = f_pkt_tx_req0 | _2127;
    assign _2089 = f_fetch_rd | f_sweeping;
    assign _2093 = _2089 | f_store_we;
    assign _2172 = ~ _2093;
    assign f_pkt_g0 = _2172 & _2173;
    assign _4936 = f_pkt_g0 ? _4935 : _4933;
    assign _4937 = _4936[11:4];
    assign _2091 = ~ f_sweeping;
    assign _370 = host_rec_we;
    assign _2090 = _370 & _1987;
    assign f_store_we = _2090 & _2091;
    assign _4938 = f_store_we ? _175 : _4937;
    assign _4940 = f_sweeping ? _4939 : _4938;
    assign _2087 = f_beat < _565;
    assign f_fetch_rd = f_in_fetch & _2087;
    assign _4943 = f_fetch_rd ? _4942 : _4940;
    assign _5003 = _5002[_4943];
    always @(posedge _379) begin
        if (_5013)
            _5014 <= _5003;
    end
    assign _5135 = { _5014,
                     _5022,
                     _5030,
                     _5038,
                     _5046,
                     _5054,
                     _5062,
                     _5070,
                     _5078,
                     _5086,
                     _5094,
                     _5102,
                     _5110,
                     _5118,
                     _5126,
                     _5134 };
    assign _371 = _5135;
    assign _1075 = f_beat == _565;
    assign _1076 = f_in_fetch & _1075;
    assign _1077 = _1076 ? _371 : _1020;
    assign _1090 = { _1077,
                     _1081,
                     _1085,
                     _1089 };
    assign _1438 = _1090[287:176];
    assign _1439 = _1438[41:26];
    assign _1440 = { gnd,
                     _1439 };
    assign _1482 = _1440 + _1481;
    always @(posedge _379) begin
        if (_377)
            _1485 <= _1774;
        else
            _1485 <= _1482;
    end
    assign gnd = 1'b0;
    assign _1437 = { gnd,
                     _1434 };
    assign _1486 = _1437 < _1485;
    assign _1487 = ~ _1486;
    assign _1491 = _1487 | _1490;
    assign _1500 = _1491 & _1499;
    assign _5163 = _1069 + _5199;
    assign _5159 = _1069 == _2273;
    assign _5160 = ~ _5159;
    assign _5161 = _5157 & _5160;
    assign _5164 = _5161 ? _5163 : _1069;
    assign _5143 = _5142[2:2];
    assign _5144 = _1835 & _5143;
    assign _5166 = _5144 ? _1817 : _5164;
    assign _5168 = _2065 ? _1817 : _5166;
    assign _372 = _5168;
    always @(posedge _379) begin
        if (_377)
            _1069 <= _1817;
        else
            _1069 <= _372;
    end
    assign _5180 = _1066 + _5199;
    assign _5176 = _1066 == _2273;
    assign _5177 = ~ _5176;
    assign _5155 = 9'b111111111;
    assign _5156 = _5148 == _5155;
    assign _5153 = 6'b111111;
    assign _5152 = _5148[5:0];
    assign _5154 = _5152 == _5153;
    assign _5147 = 9'b000000000;
    assign _5169 = 9'b000000001;
    assign _5170 = _5148 + _5169;
    assign _5172 = _2065 ? _5147 : _5170;
    assign _373 = _5172;
    always @(posedge _379) begin
        if (_377)
            _5148 <= _5147;
        else
            _5148 <= _373;
    end
    assign _5149 = _5148[2:0];
    assign _5151 = _5149 == _2032;
    assign _5145 = _1384[63:62];
    always @* begin
        case (_5145)
        0:
            _5157 <= vdd;
        1:
            _5157 <= _5151;
        2:
            _5157 <= _5154;
        default:
            _5157 <= _5156;
        endcase
    end
    assign _5178 = _5157 & _5177;
    assign _5181 = _5178 ? _5180 : _1066;
    assign _5173 = _5142[1:1];
    assign _5174 = _1835 & _5173;
    assign _5183 = _5174 ? _1817 : _5181;
    assign _5185 = _2065 ? _1817 : _5183;
    assign _374 = _5185;
    always @(posedge _379) begin
        if (_377)
            _1066 <= _1817;
        else
            _1066 <= _374;
    end
    assign _1433 = _1389[25:24];
    always @* begin
        case (_1433)
        0:
            _1434 <= _1063;
        1:
            _1434 <= _1066;
        2:
            _1434 <= _1069;
        default:
            _1434 <= _1069;
        endcase
    end
    assign _1436 = _1434 == _2273;
    assign _1504 = _1436 ? _1503 : _1500;
    always @(posedge _379) begin
        if (_377)
            _1051 <= _417;
        else
            _1051 <= _1035;
    end
    assign f_chg_now = _1035 ^ _1051;
    assign _5187 = _1007 == _2321;
    assign _5189 = _5187 ? _417 : _1048;
    assign _5186 = _1007 == _2320;
    assign _5190 = _5186 ? f_changed_all : _5189;
    assign _5192 = _2065 ? _417 : _5190;
    assign _375 = _5192;
    always @(posedge _379) begin
        if (_377)
            _1048 <= _417;
        else
            _1048 <= _375;
    end
    assign f_changed_all = _1048 | f_chg_now;
    assign _1427 = f_changed_all & f_chgmask1;
    assign _1429 = _1427 == _417;
    assign _1430 = ~ _1429;
    assign f_chgmask1 = _1389[23:16];
    assign _1426 = f_chgmask1 == _417;
    assign _1431 = _1426 | _1430;
    assign _1420 = _1389[7:0];
    assign _1418 = _1389[15:8];
    assign vdd = 1'b1;
    assign _377 = clear;
    assign _379 = clock;
    assign _381 = pins_in;
    always @(posedge _379) begin
        if (_377)
            _453 <= _417;
        else
            _453 <= _381;
    end
    always @(posedge _379) begin
        if (_377)
            _1035 <= _417;
        else
            _1035 <= _453;
    end
    assign _1419 = _1035 ^ _1418;
    assign _1421 = _1419 & _1420;
    assign _1423 = _1421 == _417;
    assign _1389 = _1030[287:176];
    assign f_valid1 = _1389[111:111];
    assign _1424 = f_valid1 & _1423;
    assign _1432 = _1424 & _1431;
    assign _1505 = _1432 & _1504;
    assign _1510 = _1505 & _1509;
    assign _1549 = _1510 & _1548;
    assign _1550 = f_in_eval & _1549;
    assign _1554 = _1550 & _1553;
    assign f_fire1 = _1554 & _1416;
    assign _1840 = f_fire1 ? _2320 : _1838;
    assign f_winner = f_fire0 ? _2964 : _1840;
    always @* begin
        case (f_winner)
        0:
            _5140 <= _5136;
        1:
            _5140 <= _5137;
        2:
            _5140 <= _5138;
        default:
            _5140 <= _5139;
        endcase
    end
    assign _5142 = _1015 ? _5141 : _5140;
    assign _5193 = _5142[0:0];
    assign _1014 = f_beat == _565;
    assign f_in_fetch = _1007 == _2320;
    assign _1015 = f_in_fetch & _1014;
    assign _1835 = _1015 | _1834;
    assign _5194 = _1835 & _5193;
    assign _5203 = _5194 ? _1817 : _5201;
    assign _5205 = _2065 ? _1817 : _5203;
    assign _382 = _5205;
    always @(posedge _379) begin
        if (_377)
            _1063 <= _1817;
        else
            _1063 <= _382;
    end
    assign _2216 = _1384[33:32];
    always @* begin
        case (_2216)
        0:
            _2217 <= _1063;
        1:
            _2217 <= _1066;
        2:
            _2217 <= _1069;
        default:
            _2217 <= _1069;
        endcase
    end
    assign _2215 = _1384[49:34];
    assign _2218 = _2215 < _2217;
    assign _1384 = _1030[63:0];
    assign _2213 = _1384[31:31];
    assign _2211 = ~ _1834;
    assign _2212 = f_in_eval & _2211;
    assign _2214 = _2212 & _2213;
    assign _2219 = _2214 & _2218;
    assign _2224 = _2219 & _2223;
    assign _2232 = _2224 | f_unexp_now;
    assign f_viol_now = _2232 | f_amb_now;
    assign _5211 = f_viol_now ? _5210 : f_beat;
    assign _5214 = _1834 ? _5213 : _5211;
    assign _5207 = _1007 == _2321;
    assign _5215 = _5207 ? _5214 : f_beat;
    assign _5206 = _1007 == _2320;
    assign _5218 = _5206 ? _5217 : _5215;
    assign _5220 = _2065 ? _562 : _5218;
    assign _383 = _5220;
    always @(posedge _379) begin
        if (_377)
            f_beat <= _562;
        else
            f_beat <= _383;
    end
    assign _5223 = f_beat == _565;
    assign _5224 = _5223 ? _371 : _1020;
    assign _5221 = _1007 == _2320;
    assign _5225 = _5221 ? _5224 : _1020;
    assign _384 = _5225;
    always @(posedge _379) begin
        if (_377)
            _1020 <= _1019;
        else
            _1020 <= _384;
    end
    assign _1030 = { _1020,
                     _1023,
                     _1026,
                     _1029 };
    assign _1031 = _1030[175:64];
    assign f_valid0 = _1031[111:111];
    assign _1042 = f_valid0 & _1041;
    assign _1059 = _1042 & _1058;
    assign _1302 = _1059 & _1301;
    assign _1329 = _1302 & _1328;
    assign _1373 = _1329 & _1372;
    assign f_in_eval = _1007 == _2321;
    assign _1374 = f_in_eval & _1373;
    assign _1383 = _1374 & _1382;
    assign f_fire0 = _1383 & _1416;
    assign _1556 = f_fire0 | f_fire1;
    assign _1695 = _1556 | f_fire2;
    assign _1834 = _1695 | f_fire3;
    assign _5244 = _1834 ? _5243 : _5241;
    assign _5229 = _1007 == _2236;
    assign _5231 = _5229 ? _2964 : _1007;
    assign _5227 = _1007 == _2321;
    assign _5245 = _5227 ? _5244 : _5231;
    assign _5226 = _1007 == _2320;
    assign _5248 = _5226 ? _5247 : _5245;
    assign _386 = host_stop;
    assign _5250 = _386 ? _2964 : _5248;
    assign _5252 = _2065 ? _2320 : _5250;
    assign _387 = _5252;
    always @(posedge _379) begin
        if (_377)
            _1007 <= _2964;
        else
            _1007 <= _387;
    end
    assign _1987 = _1007 == _2964;
    assign _389 = host_verify;
    assign _3121 = _389 & _1987;
    assign _3123 = _3121 & _3122;
    assign _5254 = _3123 ? _1972 : f_sweeping;
    assign _5264 = f_sweeping ? _5263 : _5254;
    assign _390 = _5264;
    always @(posedge _379) begin
        if (_377)
            f_sweeping <= _1970;
        else
            f_sweeping <= _390;
    end
    assign _5277 = f_sweeping ? _5276 : _5270;
    assign _391 = _5277;
    always @(posedge _379) begin
        if (_377)
            f_image_valid <= _1970;
        else
            f_image_valid <= _391;
    end
    assign _393 = host_start;
    assign _2064 = _393 & f_image_valid;
    assign _2065 = _2064 & _2010;
    assign _5301 = _2065 ? _417 : _5299;
    assign _394 = _5301;
    always @(posedge _379) begin
        if (_377)
            f_pout <= _417;
        else
            f_pout <= _394;
    end
    assign _3046 = f_pout[7:7];
    assign _396 = host_pin_src;
    assign _3042 = _396[23:21];
    always @* begin
        case (_3042)
        0:
            _3053 <= _3046;
        1:
            _3053 <= f_lane0_out;
        2:
            _3053 <= _3047;
        3:
            _3053 <= _3048;
        4:
            _3053 <= _3050;
        5:
            _3053 <= f_lane1_out;
        6:
            _3053 <= _3051;
        default:
            _3053 <= _3052;
        endcase
    end
    assign _3117 = { _3053,
                     _3062,
                     _3071,
                     _3080,
                     _3089,
                     _3098,
                     _3107,
                     _3116 };
    assign _5303 = _3117 & _5302;
    assign pins_out = _5303;
    assign pins_oe = _3120;
    assign st_running = _2977;
    assign st_in_entry = f_in_fetch;
    assign st_cur_loc = _1901;
    assign st_accepting = _2976;
    assign st_taken = _2974;
    assign st_taken_edge = _2971;
    assign st_viol = _2968;
    assign st_viol_kind = _2965;
    assign st_timestamp = ts_reg;
    assign st_tx_full = _860;
    assign st_tx_empty = _1318;
    assign st_rx_data = _2960;
    assign st_rx_empty = _2751;
    assign st_vlog_data = _2749;
    assign st_vlog_empty = _2260;
    assign st_cov_rdata = _2372;
    assign st_irq = _2264;
    assign st_halted_viol = _2197;
    assign st_rx_overflow = _2190;
    assign st_vlog_overflow = _2075;
    assign st_cov_overrun = _2068;
    assign st_host_err = _2051;
    assign st_host_err_cause = _2056;
    assign st_lane_active = _1984;
    assign st_image_valid = f_image_valid;
    assign st_verify_busy = f_sweeping;
    assign st_tx_collision = _1971;
    assign st_drops = _1921;
    assign st_lane_status = _778;
    assign st_pkt_busy = _185;
    assign st_pkt_rdata = _418;
    assign st_pkt_cnt = _408;
    assign st_spec_locs = _401;

endmodule
