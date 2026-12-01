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
    host_pkt0_start,
    host_pkt0_len,
    host_spec_locs_we,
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
    input [11:0] host_pkt0_start;
    input [11:0] host_pkt0_len;
    input host_spec_locs_we;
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
    wire [7:0] _5308;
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
    wire [2:0] _5300;
    wire _5297;
    wire [1:0] _5298;
    wire [3:0] _5299;
    wire [6:0] _5301;
    wire [7:0] _5302;
    wire [7:0] _5303;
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
    wire [7:0] _5295;
    wire [7:0] _5291;
    wire [7:0] _5289;
    wire [7:0] _5288;
    wire [7:0] _5287;
    wire [7:0] _5286;
    reg [7:0] _5290;
    wire [7:0] _5292;
    wire [7:0] _5293;
    wire [7:0] _2990;
    wire [7:0] _2988;
    wire [7:0] _2987;
    wire [7:0] _2986;
    wire [7:0] _2985;
    reg [7:0] _2989;
    wire [7:0] _2991;
    wire [7:0] _5284;
    wire [7:0] _5285;
    wire [7:0] _5294;
    wire [7:0] _5296;
    wire [7:0] _5304;
    wire _2979;
    wire _2980;
    wire _2981;
    wire [7:0] _5305;
    wire [6:0] _2008;
    wire _2009;
    wire [6:0] _2006;
    wire _2007;
    wire _2010;
    wire [31:0] _113;
    wire [31:0] _5277;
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
    wire [31:0] _5278;
    wire f_sw_match;
    wire _5280;
    wire _5282;
    wire _5271;
    wire _5272;
    wire _5274;
    wire _5276;
    wire f_sw_last;
    wire _5267;
    wire _116;
    wire _5261;
    wire _5262;
    wire _5263;
    wire _5264;
    wire _5269;
    wire _3122;
    wire [1:0] _5253;
    wire [1:0] _5249;
    wire [1:0] _2236;
    wire _5240;
    wire [1:0] _5242;
    wire _5239;
    wire [1:0] _5244;
    wire _5238;
    wire [1:0] _5246;
    wire [1:0] _5247;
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
    wire [2:0] _5223;
    wire [2:0] _5219;
    wire _5214;
    wire [2:0] _5216;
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
    wire [15:0] _5205;
    wire [15:0] _5206;
    wire _5202;
    wire _5203;
    wire _5204;
    wire [15:0] _5207;
    wire [2:0] _5147;
    wire [2:0] _5145;
    wire [2:0] _5144;
    wire [2:0] _5143;
    wire [2:0] _5142;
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
    wire _5134;
    wire _5135;
    wire [7:0] _5133;
    reg [7:0] _5136[0:255];
    wire [7:0] _5137;
    reg [7:0] _5140;
    wire _5126;
    wire _5127;
    wire [7:0] _5125;
    reg [7:0] _5128[0:255];
    wire [7:0] _5129;
    reg [7:0] _5132;
    wire _5118;
    wire _5119;
    wire [7:0] _5117;
    reg [7:0] _5120[0:255];
    wire [7:0] _5121;
    reg [7:0] _5124;
    wire _5110;
    wire _5111;
    wire [7:0] _5109;
    reg [7:0] _5112[0:255];
    wire [7:0] _5113;
    reg [7:0] _5116;
    wire _5102;
    wire _5103;
    wire [7:0] _5101;
    reg [7:0] _5104[0:255];
    wire [7:0] _5105;
    reg [7:0] _5108;
    wire _5094;
    wire _5095;
    wire [7:0] _5093;
    reg [7:0] _5096[0:255];
    wire [7:0] _5097;
    reg [7:0] _5100;
    wire _5086;
    wire _5087;
    wire [7:0] _5085;
    reg [7:0] _5088[0:255];
    wire [7:0] _5089;
    reg [7:0] _5092;
    wire _5078;
    wire _5079;
    wire [7:0] _5077;
    reg [7:0] _5080[0:255];
    wire [7:0] _5081;
    reg [7:0] _5084;
    wire _5070;
    wire _5071;
    wire [7:0] _5069;
    reg [7:0] _5072[0:255];
    wire [7:0] _5073;
    reg [7:0] _5076;
    wire _5062;
    wire _5063;
    wire [7:0] _5061;
    reg [7:0] _5064[0:255];
    wire [7:0] _5065;
    reg [7:0] _5068;
    wire _5054;
    wire _5055;
    wire [7:0] _5053;
    reg [7:0] _5056[0:255];
    wire [7:0] _5057;
    reg [7:0] _5060;
    wire _5046;
    wire _5047;
    wire [7:0] _5045;
    reg [7:0] _5048[0:255];
    wire [7:0] _5049;
    reg [7:0] _5052;
    wire _5038;
    wire _5039;
    wire [7:0] _5037;
    reg [7:0] _5040[0:255];
    wire [7:0] _5041;
    reg [7:0] _5044;
    wire _5030;
    wire _5031;
    wire [7:0] _5029;
    reg [7:0] _5032[0:255];
    wire [7:0] _5033;
    reg [7:0] _5036;
    wire _5022;
    wire _5023;
    wire [7:0] _5021;
    reg [7:0] _5024[0:255];
    wire [7:0] _5025;
    reg [7:0] _5028;
    wire _5016;
    wire _5017;
    wire _5014;
    wire _5013;
    wire _5015;
    wire _5018;
    wire _5012;
    wire _5019;
    wire _5002;
    wire _5001;
    wire _5000;
    wire _4999;
    wire _4998;
    wire _4997;
    wire _4996;
    wire _4994;
    wire _4995;
    wire _4992;
    wire _4993;
    wire _4990;
    wire _4991;
    wire _4988;
    wire _4989;
    wire _4985;
    wire _4986;
    wire _4987;
    wire _4982;
    wire _4983;
    wire _4984;
    wire _4978;
    wire _4979;
    wire _4980;
    wire _4981;
    wire _4974;
    wire _4975;
    wire _4976;
    wire _4977;
    wire _4970;
    wire _4969;
    wire _4971;
    wire _4968;
    wire _4972;
    wire [3:0] _4966;
    wire _4967;
    wire _4973;
    wire [15:0] _5003;
    wire _4964;
    wire _4965;
    wire [15:0] _5005;
    wire _5006;
    wire _4961;
    wire _4959;
    wire _4958;
    wire _4960;
    wire _4962;
    wire _4963;
    wire _5007;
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
    wire [7:0] _4950;
    wire [7:0] _4951;
    wire [15:0] _4952;
    wire [31:0] _4953;
    wire [63:0] _4954;
    wire [127:0] _4955;
    wire [127:0] _4956;
    wire [7:0] _4957;
    reg [7:0] _5008[0:255];
    wire [1:0] _4947;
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
    wire [7:0] _4948;
    wire [12:0] _3895;
    wire [12:0] _3893;
    wire [12:0] _3896;
    wire [12:0] _173;
    reg [12:0] f_sw_cnt;
    wire [7:0] _4945;
    wire [7:0] _175;
    wire [11:0] _4940;
    wire [11:0] _3900;
    wire [11:0] _3901;
    wire [11:0] _176;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _4941;
    wire [11:0] _4937;
    wire [11:0] _3905;
    wire [11:0] _3906;
    wire [11:0] _177;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _4938;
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
    wire _3926;
    wire _3928;
    wire _3930;
    wire _184;
    reg _3920;
    wire _3931;
    wire _185;
    wire _2027;
    wire _2028;
    wire _3864;
    wire _187;
    wire _3865;
    wire _3867;
    wire [11:0] _3932;
    wire [11:0] _188;
    reg [11:0] _411;
    wire [11:0] _4939;
    wire _2110;
    wire _2105;
    wire _4920;
    wire _4921;
    wire _4922;
    wire [1:0] _4925;
    wire _4913;
    wire _4914;
    wire _4915;
    wire _4916;
    wire [1:0] _4918;
    wire [2:0] _4899;
    wire [2:0] _4896;
    wire _4892;
    wire _4890;
    wire _4891;
    wire _4893;
    wire [2:0] _4897;
    wire _4888;
    wire [2:0] _4900;
    wire _4901;
    wire [2:0] _4882;
    wire _4878;
    wire _4876;
    wire _4877;
    wire _4879;
    wire [2:0] _4883;
    wire _4874;
    wire [2:0] _4885;
    wire _4886;
    wire _4902;
    wire _4903;
    wire _4904;
    wire _4870;
    wire _4868;
    wire _4871;
    wire [15:0] _4863;
    wire _4864;
    wire _4861;
    wire _4865;
    wire _4859;
    wire _4860;
    wire _4866;
    wire _4872;
    wire _4905;
    wire [1:0] _4907;
    wire [1:0] _4909;
    wire [1:0] _4855;
    wire _4849;
    wire [1:0] _4851;
    wire [1:0] _4853;
    wire [1:0] _4856;
    wire _3963;
    wire _3964;
    wire _189;
    reg _3935;
    wire _3976;
    wire _3974;
    wire _3975;
    reg _3977;
    wire _3978;
    wire _3979;
    wire _3971;
    wire _3968;
    wire _3965;
    wire _3966;
    wire _3969;
    wire _3970;
    wire _3972;
    wire _3980;
    wire _3982;
    wire _3984;
    wire _3986;
    wire _3988;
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
    wire [1:0] _4858;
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
    wire _4837;
    wire _4838;
    wire [15:0] _4839;
    wire [15:0] _4841;
    wire [15:0] _4843;
    wire _4019;
    wire [16:0] _4015;
    wire _4016;
    wire [16:0] _4009;
    reg [16:0] _4012;
    wire [16:0] _4004;
    wire [16:0] _4003;
    wire [16:0] _4005;
    reg [16:0] _4008;
    wire [7:0] _194;
    wire [8:0] _4023;
    wire [7:0] _4025;
    wire [7:0] _4026;
    wire [7:0] _4027;
    wire [7:0] _4029;
    wire [7:0] _195;
    reg [7:0] _3997;
    wire [8:0] _4022;
    wire [8:0] _4024;
    wire _4030;
    wire _4031;
    wire _4032;
    wire _4034;
    wire _196;
    reg _4002;
    wire [16:0] _4013;
    wire [16:0] _3999;
    wire _4014;
    wire _4017;
    wire _4020;
    wire _3998;
    wire _4021;
    wire [15:0] _4845;
    wire _3993;
    wire _4835;
    wire _4828;
    wire _1945;
    wire _1938;
    wire [2:0] _198;
    wire [2:0] _4817;
    wire [2:0] _4818;
    wire [2:0] _4813;
    wire _4809;
    wire _4807;
    wire _4808;
    wire _4810;
    wire [2:0] _4814;
    wire _4805;
    wire [2:0] _4819;
    wire [2:0] _4820;
    wire [2:0] _4799;
    wire [2:0] _4800;
    wire [2:0] _4795;
    wire _4791;
    wire _4789;
    wire _4790;
    wire _4792;
    wire [2:0] _4796;
    wire _4787;
    wire [2:0] _4801;
    wire [7:0] _4050;
    wire [7:0] _4051;
    wire [7:0] _199;
    reg [7:0] g_lim;
    wire [15:0] _791;
    wire [15:0] _201;
    wire [14:0] _3348;
    wire [15:0] _3349;
    wire [15:0] _4052;
    wire [15:0] _4053;
    wire [15:0] _4054;
    wire [15:0] _4056;
    wire [15:0] _202;
    reg [15:0] g_sr;
    wire [3:0] _4042;
    wire [3:0] _204;
    wire _4043;
    wire [3:0] _4044;
    wire [7:0] _4046;
    wire [7:0] _4040;
    wire [7:0] _4047;
    wire [15:0] _4048;
    wire _4049;
    wire _4077;
    wire [5:0] _4063;
    wire _4064;
    wire [9:0] _4059;
    wire _4061;
    wire _4057;
    wire _206;
    wire _4058;
    wire _4062;
    wire _4065;
    wire _4067;
    wire _4068;
    wire _4069;
    wire _4070;
    wire _4071;
    wire _4073;
    wire _4075;
    wire _207;
    reg g_len_cap;
    wire _4078;
    wire _4080;
    wire _208;
    reg g_len_known;
    wire [15:0] _792;
    wire [15:0] _4779;
    wire [15:0] _4780;
    wire [15:0] _4781;
    wire _4762;
    wire _3959;
    wire _3958;
    wire _3957;
    wire _3956;
    wire _3955;
    wire _3954;
    wire _3953;
    wire _3949;
    wire _3948;
    wire _3947;
    wire _3946;
    wire _3945;
    wire _3944;
    wire _3943;
    wire [7:0] _4116;
    wire [7:0] _4115;
    wire [7:0] _4114;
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
    wire [3:0] _4081;
    wire [3:0] _209;
    reg [3:0] _4100;
    reg [7:0] _4117;
    wire _4090;
    wire _4092;
    wire _4094;
    wire _210;
    reg _2109;
    wire [7:0] _4118;
    wire [7:0] _211;
    reg [7:0] _4097;
    wire [7:0] _212;
    wire _3936;
    wire _3937;
    wire [7:0] _3938;
    wire _213;
    wire _1943;
    wire [5:0] _4668;
    wire [5:0] _4666;
    wire [5:0] _4669;
    wire _860;
    wire _3447;
    wire _3444;
    wire _215;
    wire _3445;
    wire _4662;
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
    wire _4650;
    wire _4651;
    wire _4652;
    wire [1:0] _4655;
    wire _4643;
    wire _4644;
    wire _4645;
    wire _4646;
    wire [1:0] _4648;
    wire [2:0] _4629;
    wire [2:0] _4626;
    wire _4622;
    wire _4620;
    wire _4621;
    wire _4623;
    wire [2:0] _4627;
    wire _4618;
    wire [2:0] _4630;
    wire _4631;
    wire [2:0] _4612;
    wire _4608;
    wire _4606;
    wire _4607;
    wire _4609;
    wire [2:0] _4613;
    wire _4604;
    wire [2:0] _4615;
    wire _4616;
    wire _4632;
    wire _4633;
    wire _4634;
    wire _4600;
    wire _4598;
    wire _4601;
    wire [15:0] _4593;
    wire _4594;
    wire _4591;
    wire _4595;
    wire _4589;
    wire _4590;
    wire _4596;
    wire _4602;
    wire _4635;
    wire [1:0] _4637;
    wire [1:0] _4639;
    wire [1:0] _4585;
    wire _4579;
    wire [1:0] _4581;
    wire [1:0] _4583;
    wire [1:0] _4586;
    wire _4149;
    wire _4150;
    wire _216;
    reg _4121;
    wire _4162;
    wire _4160;
    wire _4161;
    reg _4163;
    wire _4164;
    wire _4165;
    wire _4157;
    wire _4154;
    wire _4151;
    wire _4152;
    wire _4155;
    wire _4156;
    wire _4158;
    wire _4166;
    wire _4168;
    wire _4170;
    wire _4172;
    wire _4174;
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
    wire _4567;
    wire _4568;
    wire [15:0] _4569;
    wire [15:0] _4571;
    wire [15:0] _4573;
    wire _4205;
    wire [16:0] _4201;
    wire _4202;
    wire [16:0] _4195;
    reg [16:0] _4198;
    wire [16:0] _4189;
    wire [16:0] _4191;
    reg [16:0] _4194;
    wire [7:0] _219;
    wire [8:0] _4209;
    wire [7:0] _4211;
    wire [7:0] _4212;
    wire [7:0] _4213;
    wire [7:0] _4215;
    wire [7:0] _220;
    reg [7:0] _4183;
    wire [8:0] _4208;
    wire [8:0] _4210;
    wire _4216;
    wire _4217;
    wire _4218;
    wire _4220;
    wire _221;
    reg _4188;
    wire [16:0] _4199;
    wire [16:0] _4185;
    wire _4200;
    wire _4203;
    wire _4206;
    wire _4184;
    wire _4207;
    wire [15:0] _4575;
    wire _4179;
    wire _4565;
    wire _4558;
    wire _1961;
    wire _1954;
    wire [2:0] _223;
    wire [2:0] _4547;
    wire [2:0] _4548;
    wire [2:0] _4543;
    wire _4539;
    wire _4537;
    wire _4538;
    wire _4540;
    wire [2:0] _4544;
    wire _4535;
    wire [2:0] _4549;
    wire [2:0] _4550;
    wire [2:0] _4529;
    wire [2:0] _4530;
    wire [2:0] _4525;
    wire _4521;
    wire _4519;
    wire _4520;
    wire _4522;
    wire [2:0] _4526;
    wire _4517;
    wire [2:0] _4531;
    wire [7:0] _4236;
    wire [7:0] _4237;
    wire [7:0] _224;
    reg [7:0] g_lim_0;
    wire [15:0] _903;
    wire [15:0] _226;
    wire [14:0] _3272;
    wire [15:0] _3273;
    wire [15:0] _4238;
    wire [15:0] _4239;
    wire [15:0] _4240;
    wire [15:0] _4242;
    wire [15:0] _227;
    reg [15:0] g_sr_0;
    wire [3:0] _4228;
    wire [3:0] _229;
    wire _4229;
    wire [3:0] _4230;
    wire [7:0] _4232;
    wire [5:0] _231;
    wire [7:0] _4226;
    wire [7:0] _4233;
    wire [15:0] _4234;
    wire _4235;
    wire _4263;
    wire [5:0] _4249;
    wire _4250;
    wire [9:0] _4245;
    wire _4247;
    wire _4243;
    wire _233;
    wire _4244;
    wire _4248;
    wire _4251;
    wire _4253;
    wire _4254;
    wire _4255;
    wire _4256;
    wire _4257;
    wire _4259;
    wire _4261;
    wire _234;
    reg g_len_cap_0;
    wire _4264;
    wire _4266;
    wire _235;
    reg g_len_known_0;
    wire [15:0] _904;
    wire [15:0] _4509;
    wire [15:0] _4510;
    wire [15:0] _4511;
    wire _4492;
    wire _4145;
    wire _4144;
    wire _4143;
    wire _4142;
    wire _4141;
    wire _4140;
    wire _4139;
    wire _4135;
    wire _4134;
    wire _4133;
    wire _4132;
    wire _4131;
    wire _4130;
    wire _4129;
    wire [7:0] _4344;
    wire [7:0] _4343;
    wire [7:0] _4342;
    wire [7:0] _4341;
    wire [7:0] _4340;
    wire [7:0] _4339;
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
    wire [3:0] _4267;
    wire [3:0] _236;
    reg [3:0] _4328;
    reg [7:0] _4345;
    wire _2155;
    wire _2156;
    wire [12:0] _2150;
    wire [11:0] _238;
    wire [12:0] _2149;
    wire [12:0] f_pkt_addr1;
    wire _2152;
    wire _2153;
    wire [11:0] _240;
    wire [11:0] _4280;
    wire [11:0] _4281;
    wire [11:0] _4278;
    wire _4276;
    wire [11:0] _4279;
    wire _2159;
    wire _2160;
    wire _2163;
    wire _4269;
    wire _4271;
    wire _4273;
    wire _241;
    reg f_pkt_wv1;
    wire _2085;
    wire _2164;
    wire _2080;
    wire f_pkt_push1;
    wire _2165;
    wire f_pkt_acc1;
    wire [11:0] _4282;
    wire [11:0] _4284;
    wire [11:0] _242;
    reg [11:0] _404;
    wire _2148;
    wire _2154;
    wire _2157;
    wire _2146;
    wire _2141;
    wire _1982;
    wire _4292;
    wire _4294;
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
    wire _4313;
    wire [6:0] _399;
    wire _4298;
    wire [6:0] _245;
    wire _4296;
    wire _4299;
    wire [6:0] _4301;
    wire [6:0] _4302;
    wire [6:0] _246;
    reg [6:0] _401;
    wire [12:0] _2024;
    wire _2119;
    wire _2120;
    wire [12:0] _2114;
    wire [11:0] _248;
    wire [12:0] _2113;
    wire [12:0] f_pkt_addr0;
    wire _2116;
    wire _2117;
    wire [11:0] _250;
    wire [11:0] _4308;
    wire [11:0] _4305;
    wire _4303;
    wire [11:0] _4306;
    wire [11:0] _4309;
    wire [11:0] _4311;
    wire [11:0] _251;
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
    wire _4315;
    wire _253;
    wire f_spec_we;
    wire _4317;
    wire _254;
    reg f_pkt_wv0;
    wire _2123;
    wire _2127;
    wire _2128;
    wire _2129;
    wire _2094;
    wire _2130;
    wire f_pkt_g1;
    wire _4318;
    wire _4320;
    wire _4322;
    wire _255;
    reg _2145;
    wire [7:0] _4346;
    wire [7:0] _256;
    reg [7:0] _4325;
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
    wire [4:0] _4348;
    wire [4:0] _4349;
    wire [4:0] _258;
    reg [4:0] _3451;
    wire _3453;
    wire _3454;
    wire [7:0] f_pkt_pd0;
    wire _4356;
    wire [7:0] _4357;
    wire [7:0] _4355;
    wire [7:0] _4358;
    wire [7:0] _259;
    reg [7:0] _4354;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _4394;
    wire [7:0] _4366;
    wire [7:0] _4364;
    wire [7:0] _4367;
    wire [7:0] _260;
    reg [7:0] _4363;
    wire [6:0] _4384;
    wire [7:0] _4385;
    wire [6:0] _4382;
    wire _4380;
    wire _4379;
    wire _4378;
    wire _4377;
    wire _4376;
    wire _4375;
    wire _4374;
    wire _4373;
    wire [2:0] _4371;
    wire [2:0] _4370;
    wire [2:0] _4369;
    wire [2:0] _4368;
    reg [2:0] _4372;
    reg _4381;
    wire [7:0] _4383;
    reg [7:0] _4386;
    wire [7:0] _4387;
    wire [7:0] _261;
    reg [7:0] _1315;
    wire _4365;
    wire _4391;
    wire _4359;
    wire _4360;
    wire _4389;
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
    wire _4392;
    wire _262;
    reg _1004;
    wire [7:0] _4393;
    wire [7:0] _4395;
    wire [7:0] _4396;
    wire [7:0] _263;
    wire [7:0] _264;
    wire [7:0] _266;
    wire [7:0] _3441;
    reg [7:0] _3455;
    wire [4:0] _4402;
    wire _4399;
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
    wire _4397;
    wire _4398;
    wire _267;
    wire _4400;
    wire [4:0] _4403;
    wire [4:0] _268;
    reg [4:0] _3440;
    reg [7:0] _3642;
    wire _4122;
    wire _4123;
    wire [7:0] _4124;
    wire _269;
    wire _1959;
    wire _1957;
    wire _1958;
    wire _1960;
    wire [7:0] _4126;
    wire [6:0] _3859;
    wire [7:0] _3860;
    wire [6:0] _3857;
    wire [7:0] _3858;
    wire [7:0] _3861;
    wire [7:0] _4408;
    wire [7:0] _4409;
    wire [7:0] _4410;
    wire [7:0] _4411;
    wire [7:0] _4404;
    wire [7:0] _4405;
    wire [7:0] _4406;
    wire [7:0] _4407;
    wire [7:0] _4412;
    wire [7:0] _270;
    reg [7:0] g_byte;
    wire [7:0] _4127;
    wire _4128;
    wire [7:0] _4136;
    wire _272;
    wire [7:0] _4137;
    wire _4138;
    wire [2:0] _4420;
    wire [2:0] _4421;
    wire [2:0] _4422;
    wire [2:0] _4423;
    wire [2:0] _4424;
    wire [2:0] _4414;
    wire [2:0] _4415;
    wire [2:0] _4416;
    wire [2:0] _4417;
    wire [2:0] _4418;
    wire [2:0] _4425;
    wire [2:0] _4427;
    wire [2:0] _273;
    reg [2:0] g_bitpos;
    reg _4146;
    wire _275;
    wire [31:0] _277;
    wire [30:0] _4480;
    wire [31:0] _4482;
    wire _4473;
    wire _4474;
    wire [31:0] _4476;
    wire [30:0] _4470;
    wire [31:0] _4472;
    wire [31:0] _4477;
    wire [5:0] _279;
    wire [5:0] _4466;
    wire _4467;
    wire _4468;
    wire [9:0] _4461;
    wire _4463;
    wire _4464;
    wire _281;
    wire _4460;
    wire _4465;
    wire _4469;
    wire [31:0] _4478;
    wire [31:0] _4479;
    wire [5:0] _283;
    wire [5:0] _4437;
    wire [5:0] _4438;
    wire [5:0] _4439;
    wire [5:0] _4440;
    wire [5:0] _4431;
    wire [5:0] _4432;
    wire [5:0] _4433;
    wire [5:0] _4434;
    wire [5:0] _4435;
    wire [5:0] _4441;
    wire [5:0] _4442;
    wire [5:0] _4444;
    wire [5:0] _284;
    reg [5:0] g_left;
    wire _945;
    wire _946;
    wire _3292;
    wire _3291;
    wire _3293;
    wire _3294;
    wire [31:0] _4483;
    wire _891;
    wire [31:0] _4484;
    wire [31:0] _4485;
    wire [31:0] _286;
    wire _4451;
    wire _4452;
    wire [31:0] _4454;
    wire [30:0] _4448;
    wire [31:0] _4450;
    wire [31:0] _4455;
    wire [30:0] _4445;
    wire [31:0] _4447;
    wire [31:0] _4456;
    wire [31:0] _4457;
    wire [31:0] _4458;
    wire [31:0] _4459;
    wire [31:0] _4486;
    wire [31:0] _4487;
    wire [31:0] _4489;
    wire [31:0] _287;
    reg [31:0] g_crc;
    wire _3298;
    wire _3299;
    wire _4147;
    wire _4148;
    wire _4490;
    wire _4491;
    wire _4493;
    wire _4495;
    wire _288;
    reg g_last;
    wire _742;
    wire _739;
    wire _743;
    wire _4497;
    wire _4498;
    wire _4499;
    wire _4501;
    wire _289;
    reg g_prev;
    wire _736;
    wire _733;
    wire _737;
    wire _744;
    wire _745;
    wire _746;
    wire [15:0] _4512;
    wire [15:0] _4503;
    wire [15:0] _4504;
    wire [15:0] _4505;
    wire [15:0] _4506;
    wire [15:0] _4507;
    wire [15:0] _4513;
    wire [15:0] _4515;
    wire [15:0] _290;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _940;
    wire _947;
    wire [2:0] _4532;
    wire [2:0] _4533;
    wire [2:0] _4551;
    wire [2:0] _4553;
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
    wire _4554;
    wire _4555;
    wire _4556;
    wire _4560;
    wire _4275;
    wire _4562;
    wire _4288;
    wire _4286;
    wire _4289;
    wire _4290;
    wire _4564;
    wire _300;
    reg _2140;
    wire _4566;
    wire _301;
    wire _925;
    wire _303;
    wire _926;
    wire _927;
    wire _928;
    wire _4176;
    wire _755;
    wire _4175;
    wire _4177;
    wire _4178;
    wire _4180;
    wire [15:0] _4576;
    wire [15:0] _4578;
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
    wire [1:0] _4588;
    wire [1:0] _4640;
    wire _923;
    wire [1:0] _4642;
    wire _4429;
    wire [1:0] _4649;
    wire _603;
    wire [1:0] _4656;
    wire _600;
    wire _601;
    wire [1:0] _4658;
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
    wire _4350;
    wire _4351;
    wire _4660;
    wire _4663;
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
    wire _4664;
    wire [5:0] _4670;
    reg [5:0] _4673;
    wire [5:0] _320;
    wire _1318;
    wire _1941;
    wire _1942;
    wire _1944;
    wire [7:0] _3940;
    wire [6:0] _3846;
    wire [7:0] _3847;
    wire [6:0] _3844;
    wire [7:0] _3845;
    wire [7:0] _3848;
    wire [7:0] _4678;
    wire [7:0] _4679;
    wire [7:0] _4680;
    wire [7:0] _4681;
    wire [7:0] _4674;
    wire [7:0] _4675;
    wire [7:0] _4676;
    wire [7:0] _4677;
    wire [7:0] _4682;
    wire [7:0] _321;
    reg [7:0] g_byte_0;
    wire [7:0] _3941;
    wire _3942;
    wire [7:0] _3950;
    wire _323;
    wire [7:0] _3951;
    wire _3952;
    wire [2:0] _4690;
    wire [5:0] _325;
    wire [5:0] _799;
    wire _800;
    wire _801;
    wire [9:0] _795;
    wire _797;
    wire _798;
    wire _802;
    wire _803;
    wire [2:0] _4691;
    wire [2:0] _4692;
    wire [2:0] _4693;
    wire [2:0] _4694;
    wire [2:0] _4684;
    wire [2:0] _4685;
    wire [2:0] _4686;
    wire [2:0] _4687;
    wire [2:0] _4688;
    wire [2:0] _4695;
    wire [2:0] _4697;
    wire [2:0] _326;
    reg [2:0] g_bitpos_0;
    reg _3960;
    wire _328;
    wire [31:0] _330;
    wire [30:0] _4750;
    wire [31:0] _4752;
    wire _4743;
    wire _4744;
    wire [31:0] _4746;
    wire [30:0] _4740;
    wire [31:0] _4742;
    wire [31:0] _4747;
    wire [5:0] _332;
    wire [5:0] _4736;
    wire _4737;
    wire _4738;
    wire [9:0] _4731;
    wire _4733;
    wire _4734;
    wire _334;
    wire _4730;
    wire _4735;
    wire _4739;
    wire [31:0] _4748;
    wire _780;
    wire _794;
    wire [31:0] _4749;
    wire [5:0] _336;
    wire [5:0] _4707;
    wire [5:0] _4708;
    wire [5:0] _4709;
    wire [5:0] _4710;
    wire [5:0] _4701;
    wire [5:0] _4702;
    wire [5:0] _4703;
    wire [5:0] _4704;
    wire [5:0] _4705;
    wire [5:0] _4711;
    wire [5:0] _4712;
    wire [5:0] _4714;
    wire [5:0] _337;
    reg [5:0] g_left_0;
    wire _833;
    wire _834;
    wire _3368;
    wire _3367;
    wire _3369;
    wire _3370;
    wire [31:0] _4753;
    wire _779;
    wire [31:0] _4754;
    wire [31:0] _4755;
    wire [31:0] _339;
    wire _4721;
    wire _4722;
    wire [31:0] _4724;
    wire [30:0] _4718;
    wire [31:0] _4720;
    wire [31:0] _4725;
    wire [30:0] _4715;
    wire [31:0] _4717;
    wire [31:0] _4726;
    wire [31:0] _4727;
    wire [31:0] _4728;
    wire [31:0] _4729;
    wire [31:0] _4756;
    wire [31:0] _4757;
    wire [31:0] _4759;
    wire [31:0] _340;
    reg [31:0] g_crc_0;
    wire _3374;
    wire _3375;
    wire _3961;
    wire _3962;
    wire _4760;
    wire _4761;
    wire _4763;
    wire _4765;
    wire _341;
    reg g_last_0;
    wire _587;
    wire _583;
    wire _588;
    wire _4767;
    wire _4768;
    wire _4769;
    wire _4771;
    wire _342;
    reg g_prev_0;
    wire _580;
    wire _577;
    wire _581;
    wire _589;
    wire _590;
    wire _591;
    wire [15:0] _4782;
    wire [15:0] _4773;
    wire [15:0] _4774;
    wire [15:0] _4775;
    wire [15:0] _4776;
    wire [15:0] _4777;
    wire [15:0] _4783;
    wire [15:0] _4785;
    wire [15:0] _343;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _828;
    wire _835;
    wire [2:0] _4802;
    wire [2:0] _4803;
    wire [2:0] _4821;
    wire [2:0] _4823;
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
    wire _4824;
    wire _4825;
    wire _4826;
    wire _4830;
    wire _4832;
    wire _4834;
    wire _353;
    reg _2104;
    wire _4836;
    wire _354;
    wire _813;
    wire _814;
    wire _815;
    wire _816;
    wire _3990;
    wire _767;
    wire _3989;
    wire _3991;
    wire _3992;
    wire _3994;
    wire [15:0] _4846;
    wire [15:0] _4848;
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
    wire [1:0] _4910;
    wire _811;
    wire [1:0] _4912;
    wire _4699;
    wire [1:0] _4919;
    wire _444;
    wire [1:0] _4926;
    wire _441;
    wire _442;
    wire [1:0] _4928;
    wire [1:0] _362;
    reg [1:0] g_mode_0;
    wire _474;
    wire _1983;
    wire _4089;
    wire _4934;
    wire _4085;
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
    wire _4929;
    wire _4930;
    wire [2:0] _4932;
    wire [2:0] _363;
    wire _4083;
    wire _4086;
    wire _4087;
    wire _4936;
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
    wire [11:0] _4942;
    wire [7:0] _4943;
    wire _2091;
    wire _370;
    wire _2090;
    wire f_store_we;
    wire [7:0] _4944;
    wire [7:0] _4946;
    wire _2087;
    wire f_fetch_rd;
    wire [7:0] _4949;
    wire [7:0] _5009;
    reg [7:0] _5020;
    wire [127:0] _5141;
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
    wire [15:0] _5169;
    wire _5165;
    wire _5166;
    wire _5167;
    wire [15:0] _5170;
    wire _5149;
    wire _5150;
    wire [15:0] _5172;
    wire [15:0] _5174;
    wire [15:0] _372;
    reg [15:0] _1069;
    wire [15:0] _5186;
    wire _5182;
    wire _5183;
    wire [8:0] _5161;
    wire _5162;
    wire [5:0] _5159;
    wire [5:0] _5158;
    wire _5160;
    wire [8:0] _5153;
    wire [8:0] _5175;
    wire [8:0] _5176;
    wire [8:0] _5178;
    wire [8:0] _373;
    reg [8:0] _5154;
    wire [2:0] _5155;
    wire _5157;
    wire [1:0] _5151;
    reg _5163;
    wire _5184;
    wire [15:0] _5187;
    wire _5179;
    wire _5180;
    wire [15:0] _5189;
    wire [15:0] _5191;
    wire [15:0] _374;
    reg [15:0] _1066;
    wire [1:0] _1433;
    reg [15:0] _1434;
    wire _1436;
    wire _1504;
    reg [7:0] _1051;
    wire [7:0] f_chg_now;
    wire _5193;
    wire [7:0] _5195;
    wire _5192;
    wire [7:0] _5196;
    wire [7:0] _5198;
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
    reg [2:0] _5146;
    wire [2:0] _5148;
    wire _5199;
    wire _1014;
    wire f_in_fetch;
    wire _1015;
    wire _1835;
    wire _5200;
    wire [15:0] _5209;
    wire [15:0] _5211;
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
    wire [2:0] _5217;
    wire [2:0] _5220;
    wire _5213;
    wire [2:0] _5221;
    wire _5212;
    wire [2:0] _5224;
    wire [2:0] _5226;
    wire [2:0] _383;
    reg [2:0] f_beat;
    wire _5229;
    wire [127:0] _5230;
    wire _5227;
    wire [127:0] _5231;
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
    wire [1:0] _5250;
    wire _5235;
    wire [1:0] _5237;
    wire _5233;
    wire [1:0] _5251;
    wire _5232;
    wire [1:0] _5254;
    wire _386;
    wire [1:0] _5256;
    wire [1:0] _5258;
    wire [1:0] _387;
    reg [1:0] _1007;
    wire _1987;
    wire _389;
    wire _3121;
    wire _3123;
    wire _5260;
    wire _5270;
    wire _390;
    reg f_sweeping;
    wire _5283;
    wire _391;
    reg f_image_valid;
    wire _393;
    wire _2064;
    wire _2065;
    wire [7:0] _5307;
    wire [7:0] _394;
    reg [7:0] f_pout;
    wire _3046;
    wire [23:0] _396;
    wire [2:0] _3042;
    reg _3053;
    wire [7:0] _3117;
    wire [7:0] _5309;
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
    assign _1985 = _370 | _253;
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
    assign _5308 = ~ _111;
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
    assign _5300 = { _5298,
                     _5297 };
    assign _5297 = _1311[0:0];
    assign _5298 = { _5297,
                     _5297 };
    assign _5299 = { _5298,
                     _5298 };
    assign _5301 = { _5299,
                     _5300 };
    assign _5302 = { _5301,
                     _5297 };
    assign _5303 = _5302 & _3035;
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
    assign _5295 = ~ _3035;
    assign _5291 = _1384[15:8];
    assign _5289 = _1401[78:71];
    assign _5288 = _1395[78:71];
    assign _5287 = _1389[78:71];
    assign _5286 = _1031[78:71];
    always @* begin
        case (f_winner)
        0:
            _5290 <= _5286;
        1:
            _5290 <= _5287;
        2:
            _5290 <= _5288;
        default:
            _5290 <= _5289;
        endcase
    end
    assign _5292 = _1015 ? _5291 : _5290;
    assign _5293 = _5292 & _2991;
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
    assign _5284 = ~ _2991;
    assign _5285 = f_pout & _5284;
    assign _5294 = _5285 | _5293;
    assign _5296 = _5294 & _5295;
    assign _5304 = _5296 | _5303;
    assign _2979 = _1332 == _2964;
    assign _2980 = _2979 | _1334;
    assign _2981 = _1835 & _2980;
    assign _5305 = _2981 ? _5304 : f_pout;
    assign _2008 = { gnd,
                     _170 };
    assign _2009 = _2008 < _401;
    assign _2006 = { gnd,
                     _168 };
    assign _2007 = _2006 < _401;
    assign _2010 = _2007 & _2009;
    assign _113 = host_crc_expect;
    assign _5277 = 32'b11111111111111111111111111111111;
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
    assign _3128 = _3123 ? _5277 : _3126;
    assign _3239 = f_sweeping ? _3238 : _3128;
    assign _114 = _3239;
    always @(posedge _379) begin
        if (_377)
            _3126 <= _5277;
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
    assign _5278 = _3237 ^ _5277;
    assign f_sw_match = _5278 == _113;
    assign _5280 = f_sw_last ? f_sw_match : _5276;
    assign _5282 = _5264 ? _1970 : _5280;
    assign _5271 = f_store_we | _116;
    assign _5272 = _5271 | f_spec_we;
    assign _5274 = _5272 ? _1970 : f_image_valid;
    assign _5276 = _3123 ? _1970 : _5274;
    assign f_sw_last = f_sw_cnt == _2024;
    assign _5267 = f_sw_last ? _1970 : _5260;
    assign _116 = host_crc_expect_we;
    assign _5261 = _393 | _370;
    assign _5262 = _5261 | _116;
    assign _5263 = _5262 | f_spec_we;
    assign _5264 = f_sweeping & _5263;
    assign _5269 = _5264 ? _1970 : _5267;
    assign _3122 = ~ f_sweeping;
    assign _5253 = _1015 ? _2321 : _1007;
    assign _5249 = _3887 ? _2320 : _1007;
    assign _2236 = 2'b11;
    assign _5240 = f_policy == _2236;
    assign _5242 = _5240 ? _2964 : _1007;
    assign _5239 = f_policy == _2321;
    assign _5244 = _5239 ? _2320 : _5242;
    assign _5238 = f_policy == _2964;
    assign _5246 = _5238 ? _2964 : _5244;
    assign _5247 = f_viol_now ? _5246 : _1007;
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
    assign _5223 = f_beat + _592;
    assign _5219 = _3887 ? _562 : f_beat;
    assign _5214 = f_policy == _2321;
    assign _5216 = _5214 ? _562 : f_beat;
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
    assign _5205 = 16'b0000000000000001;
    assign _5206 = _1063 + _5205;
    assign _5202 = _1063 == _2273;
    assign _5203 = ~ _5202;
    assign _5204 = _5163 & _5203;
    assign _5207 = _5204 ? _5206 : _1063;
    assign _5147 = _1384[26:24];
    assign _5145 = _1401[93:91];
    assign _5144 = _1395[93:91];
    assign _5143 = _1389[93:91];
    assign _5142 = _1031[93:91];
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
    assign _5134 = _5005[0:0];
    assign _5135 = _4963 & _5134;
    assign _5133 = _4956[7:0];
    always @(posedge _379) begin
        if (_5135)
            _5136[_4949] <= _5133;
    end
    assign _5137 = _5136[_4949];
    always @(posedge _379) begin
        if (_5019)
            _5140 <= _5137;
    end
    assign _5126 = _5005[1:1];
    assign _5127 = _4963 & _5126;
    assign _5125 = _4956[15:8];
    always @(posedge _379) begin
        if (_5127)
            _5128[_4949] <= _5125;
    end
    assign _5129 = _5128[_4949];
    always @(posedge _379) begin
        if (_5019)
            _5132 <= _5129;
    end
    assign _5118 = _5005[2:2];
    assign _5119 = _4963 & _5118;
    assign _5117 = _4956[23:16];
    always @(posedge _379) begin
        if (_5119)
            _5120[_4949] <= _5117;
    end
    assign _5121 = _5120[_4949];
    always @(posedge _379) begin
        if (_5019)
            _5124 <= _5121;
    end
    assign _5110 = _5005[3:3];
    assign _5111 = _4963 & _5110;
    assign _5109 = _4956[31:24];
    always @(posedge _379) begin
        if (_5111)
            _5112[_4949] <= _5109;
    end
    assign _5113 = _5112[_4949];
    always @(posedge _379) begin
        if (_5019)
            _5116 <= _5113;
    end
    assign _5102 = _5005[4:4];
    assign _5103 = _4963 & _5102;
    assign _5101 = _4956[39:32];
    always @(posedge _379) begin
        if (_5103)
            _5104[_4949] <= _5101;
    end
    assign _5105 = _5104[_4949];
    always @(posedge _379) begin
        if (_5019)
            _5108 <= _5105;
    end
    assign _5094 = _5005[5:5];
    assign _5095 = _4963 & _5094;
    assign _5093 = _4956[47:40];
    always @(posedge _379) begin
        if (_5095)
            _5096[_4949] <= _5093;
    end
    assign _5097 = _5096[_4949];
    always @(posedge _379) begin
        if (_5019)
            _5100 <= _5097;
    end
    assign _5086 = _5005[6:6];
    assign _5087 = _4963 & _5086;
    assign _5085 = _4956[55:48];
    always @(posedge _379) begin
        if (_5087)
            _5088[_4949] <= _5085;
    end
    assign _5089 = _5088[_4949];
    always @(posedge _379) begin
        if (_5019)
            _5092 <= _5089;
    end
    assign _5078 = _5005[7:7];
    assign _5079 = _4963 & _5078;
    assign _5077 = _4956[63:56];
    always @(posedge _379) begin
        if (_5079)
            _5080[_4949] <= _5077;
    end
    assign _5081 = _5080[_4949];
    always @(posedge _379) begin
        if (_5019)
            _5084 <= _5081;
    end
    assign _5070 = _5005[8:8];
    assign _5071 = _4963 & _5070;
    assign _5069 = _4956[71:64];
    always @(posedge _379) begin
        if (_5071)
            _5072[_4949] <= _5069;
    end
    assign _5073 = _5072[_4949];
    always @(posedge _379) begin
        if (_5019)
            _5076 <= _5073;
    end
    assign _5062 = _5005[9:9];
    assign _5063 = _4963 & _5062;
    assign _5061 = _4956[79:72];
    always @(posedge _379) begin
        if (_5063)
            _5064[_4949] <= _5061;
    end
    assign _5065 = _5064[_4949];
    always @(posedge _379) begin
        if (_5019)
            _5068 <= _5065;
    end
    assign _5054 = _5005[10:10];
    assign _5055 = _4963 & _5054;
    assign _5053 = _4956[87:80];
    always @(posedge _379) begin
        if (_5055)
            _5056[_4949] <= _5053;
    end
    assign _5057 = _5056[_4949];
    always @(posedge _379) begin
        if (_5019)
            _5060 <= _5057;
    end
    assign _5046 = _5005[11:11];
    assign _5047 = _4963 & _5046;
    assign _5045 = _4956[95:88];
    always @(posedge _379) begin
        if (_5047)
            _5048[_4949] <= _5045;
    end
    assign _5049 = _5048[_4949];
    always @(posedge _379) begin
        if (_5019)
            _5052 <= _5049;
    end
    assign _5038 = _5005[12:12];
    assign _5039 = _4963 & _5038;
    assign _5037 = _4956[103:96];
    always @(posedge _379) begin
        if (_5039)
            _5040[_4949] <= _5037;
    end
    assign _5041 = _5040[_4949];
    always @(posedge _379) begin
        if (_5019)
            _5044 <= _5041;
    end
    assign _5030 = _5005[13:13];
    assign _5031 = _4963 & _5030;
    assign _5029 = _4956[111:104];
    always @(posedge _379) begin
        if (_5031)
            _5032[_4949] <= _5029;
    end
    assign _5033 = _5032[_4949];
    always @(posedge _379) begin
        if (_5019)
            _5036 <= _5033;
    end
    assign _5022 = _5005[14:14];
    assign _5023 = _4963 & _5022;
    assign _5021 = _4956[119:112];
    always @(posedge _379) begin
        if (_5023)
            _5024[_4949] <= _5021;
    end
    assign _5025 = _5024[_4949];
    always @(posedge _379) begin
        if (_5019)
            _5028 <= _5025;
    end
    assign _5016 = ~ _3909;
    assign _5017 = f_pkt_gh & _5016;
    assign _5014 = f_pkt_g1 & f_pkt_tx_req1;
    assign _5013 = f_pkt_g0 & f_pkt_tx_req0;
    assign _5015 = _5013 | _5014;
    assign _5018 = _5015 | _5017;
    assign _5012 = f_fetch_rd | f_sweeping;
    assign _5019 = _5012 | _5018;
    assign _5002 = _4994 & _4992;
    assign _5001 = _4994 & _4990;
    assign _5000 = _4994 & _4988;
    assign _4999 = _4994 & _4986;
    assign _4998 = _4994 & _4983;
    assign _4997 = _4994 & _4980;
    assign _4996 = _4994 & _4976;
    assign _4994 = ~ _4967;
    assign _4995 = _4994 & _4972;
    assign _4992 = _4985 & _4982;
    assign _4993 = _4967 & _4992;
    assign _4990 = _4985 & _4979;
    assign _4991 = _4967 & _4990;
    assign _4988 = _4985 & _4975;
    assign _4989 = _4967 & _4988;
    assign _4985 = ~ _4968;
    assign _4986 = _4985 & _4971;
    assign _4987 = _4967 & _4986;
    assign _4982 = _4978 & _4974;
    assign _4983 = _4968 & _4982;
    assign _4984 = _4967 & _4983;
    assign _4978 = ~ _4969;
    assign _4979 = _4978 & _4970;
    assign _4980 = _4968 & _4979;
    assign _4981 = _4967 & _4980;
    assign _4974 = ~ _4970;
    assign _4975 = _4969 & _4974;
    assign _4976 = _4968 & _4975;
    assign _4977 = _4967 & _4976;
    assign _4970 = _4966[0:0];
    assign _4969 = _4966[1:1];
    assign _4971 = _4969 & _4970;
    assign _4968 = _4966[2:2];
    assign _4972 = _4968 & _4971;
    assign _4966 = _4942[3:0];
    assign _4967 = _4966[3:3];
    assign _4973 = _4967 & _4972;
    assign _5003 = { _4973,
                     _4977,
                     _4981,
                     _4984,
                     _4987,
                     _4989,
                     _4991,
                     _4993,
                     _4995,
                     _4996,
                     _4997,
                     _4998,
                     _4999,
                     _5000,
                     _5001,
                     _5002 };
    assign _4964 = ~ _4962;
    assign _4965 = f_store_we | _4964;
    assign _5005 = _4965 ? _2273 : _5003;
    assign _5006 = _5005[15:15];
    assign _4961 = f_pkt_gh & _3909;
    assign _4959 = f_pkt_g1 & _2160;
    assign _4958 = f_pkt_g0 & _2127;
    assign _4960 = _4958 | _4959;
    assign _4962 = _4960 | _4961;
    assign _4963 = f_store_we | _4962;
    assign _5007 = _4963 & _5006;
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
    assign _4950 = f_pkt_g1 ? f_pkt_wd1 : _3870;
    assign _4951 = f_pkt_g0 ? f_pkt_wd0 : _4950;
    assign _4952 = { _4951,
                     _4951 };
    assign _4953 = { _4952,
                     _4952 };
    assign _4954 = { _4953,
                     _4953 };
    assign _4955 = { _4954,
                     _4954 };
    assign _4956 = f_store_we ? _161 : _4955;
    assign _4957 = _4956[127:120];
    always @(posedge _379) begin
        if (_5007)
            _5008[_4949] <= _4957;
    end
    assign _4947 = f_beat[1:0];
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
    assign _4948 = { _1901,
                     _4947 };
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
    assign _4945 = f_sw_cnt[11:4];
    assign _175 = host_rec_waddr;
    assign _4940 = f_pkt_addr0[11:0];
    assign _3900 = f_pkt_addr0[11:0];
    assign _3901 = f_pkt_acc0 ? _3900 : f_pkt_wa0;
    assign _176 = _3901;
    always @(posedge _379) begin
        if (_377)
            f_pkt_wa0 <= _2336;
        else
            f_pkt_wa0 <= _176;
    end
    assign _4941 = f_pkt_tx_req0 ? _4940 : f_pkt_wa0;
    assign _4937 = f_pkt_addr1[11:0];
    assign _3905 = f_pkt_addr1[11:0];
    assign _3906 = f_pkt_acc1 ? _3905 : f_pkt_wa1;
    assign _177 = _3906;
    always @(posedge _379) begin
        if (_377)
            f_pkt_wa1 <= _2336;
        else
            f_pkt_wa1 <= _177;
    end
    assign _4938 = f_pkt_tx_req1 ? _4937 : f_pkt_wa1;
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
    assign _3926 = f_pkt_gh ? _1970 : _3920;
    assign _3928 = _3867 ? _1972 : _3926;
    assign _3930 = f_spec_we ? _1970 : _3928;
    assign _184 = _3930;
    always @(posedge _379) begin
        if (_377)
            _3920 <= _1970;
        else
            _3920 <= _184;
    end
    assign _3931 = _3920 | _415;
    assign _185 = _3931;
    assign _2027 = _185 | _2026;
    assign _2028 = _187 & _2027;
    assign _3864 = ~ _2028;
    assign _187 = host_pkt_req;
    assign _3865 = _187 & _3864;
    assign _3867 = _3865 & _3866;
    assign _3932 = _3867 ? _179 : _411;
    assign _188 = _3932;
    always @(posedge _379) begin
        if (_377)
            _411 <= _2336;
        else
            _411 <= _188;
    end
    assign _4939 = f_pkt_g1 ? _4938 : _411;
    assign _2110 = ~ _2109;
    assign _2105 = ~ _2104;
    assign _4920 = ~ _361;
    assign _4921 = _366 & _4920;
    assign _4922 = _4921 | _814;
    assign _4925 = _4922 ? _2320 : _2321;
    assign _4913 = ~ _835;
    assign _4914 = _827 & _4913;
    assign _4915 = _767 | _4914;
    assign _4916 = _4915 | _4905;
    assign _4918 = _4916 ? _2321 : _4912;
    assign _4899 = g_run_0 + _592;
    assign _4896 = g_run_0 + _592;
    assign _4892 = vdd == g_last_0;
    assign _4890 = g_run_0 == _562;
    assign _4891 = ~ _4890;
    assign _4893 = _4891 & _4892;
    assign _4897 = _4893 ? _4896 : _592;
    assign _4888 = _346 == _2321;
    assign _4900 = _4888 ? _4899 : _4897;
    assign _4901 = _4900 == _198;
    assign _4882 = g_run_0 + _592;
    assign _4878 = gnd == g_last_0;
    assign _4876 = g_run_0 == _562;
    assign _4877 = ~ _4876;
    assign _4879 = _4877 & _4878;
    assign _4883 = _4879 ? _4882 : _592;
    assign _4874 = _346 == _2321;
    assign _4885 = _4874 ? _562 : _4883;
    assign _4886 = _4885 == _198;
    assign _4902 = _581 ? _4901 : _4886;
    assign _4903 = _570 & _4902;
    assign _4904 = ~ _4903;
    assign _4870 = g_left_0 == _3317;
    assign _4868 = g_left_0 == _3436;
    assign _4871 = _3370 ? _4870 : _4868;
    assign _4863 = g_cnt_0 + _5205;
    assign _4864 = _4863 == _792;
    assign _4861 = g_cnt_0 == _792;
    assign _4865 = _794 ? _4864 : _4861;
    assign _4859 = ~ _591;
    assign _4860 = _545 & _4859;
    assign _4866 = _4860 & _4865;
    assign _4872 = _4866 & _4871;
    assign _4905 = _4872 & _4904;
    assign _4907 = _4905 ? _2236 : _4858;
    assign _4909 = _591 ? _2964 : _4907;
    assign _4855 = _835 ? _4853 : _2236;
    assign _4849 = _474 & _472;
    assign _4851 = _4849 ? _2321 : g_mode_0;
    assign _4853 = _816 ? _2321 : _4851;
    assign _4856 = _827 ? _4855 : _4853;
    assign _3963 = _835 ? _3962 : _3935;
    assign _3964 = _827 ? _3963 : _3935;
    assign _189 = _3964;
    always @(posedge _379) begin
        if (_377)
            _3935 <= _1970;
        else
            _3935 <= _189;
    end
    assign _3976 = ~ _3962;
    assign _3974 = ~ f_lane0_out;
    assign _3975 = _3962 ? f_lane0_out : _3974;
    always @* begin
        case (_357)
        0:
            _3977 <= _3962;
        1:
            _3977 <= _3975;
        2:
            _3977 <= _3976;
        default:
            _3977 <= _3962;
        endcase
    end
    assign _3978 = _835 ? _3977 : _1972;
    assign _3979 = _827 ? _3978 : f_lane0_out;
    assign _3971 = ~ _826;
    assign _3968 = _357 == _2321;
    assign _3965 = ~ _366;
    assign _3966 = _449 & _3965;
    assign _3969 = _3966 & _3968;
    assign _3970 = _3969 & _544;
    assign _3972 = _3970 & _3971;
    assign _3980 = _3972 ? _3935 : _3979;
    assign _3982 = _560 ? _1972 : _3980;
    assign _3984 = _811 ? _1972 : _3982;
    assign _3986 = _444 ? _1972 : _3984;
    assign _3988 = _442 ? _1972 : _3986;
    assign _190 = _3988;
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
    assign _4858 = _560 ? _2964 : _4856;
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
    assign _4837 = ~ _474;
    assign _4838 = _509 & _4837;
    assign _4839 = _4838 ? _518 : _483;
    assign _4841 = _479 ? _1817 : _4839;
    assign _4843 = _4841 + _5205;
    assign _4019 = _4013 == _1774;
    assign _4015 = { gnd,
                     _518 };
    assign _4016 = _4015 == _4013;
    assign _4009 = { gnd,
                     _352 };
    always @(posedge _379) begin
        if (_377)
            _4012 <= _1774;
        else
            _4012 <= _4009;
    end
    assign _4004 = 17'b00000000000000001;
    assign _4003 = { gnd,
                     _352 };
    assign _4005 = _4003 - _4004;
    always @(posedge _379) begin
        if (_377)
            _4008 <= _1774;
        else
            _4008 <= _4005;
    end
    assign _194 = host_lane0_div_frac;
    assign _4023 = { gnd,
                     _194 };
    assign _4025 = _4024[7:0];
    assign _4026 = _4021 ? _4025 : _3997;
    assign _4027 = _3994 ? _4026 : _3997;
    assign _4029 = _444 ? _417 : _4027;
    assign _195 = _4029;
    always @(posedge _379) begin
        if (_377)
            _3997 <= _417;
        else
            _3997 <= _195;
    end
    assign _4022 = { gnd,
                     _3997 };
    assign _4024 = _4022 + _4023;
    assign _4030 = _4024[8:8];
    assign _4031 = _4021 ? _4030 : _4002;
    assign _4032 = _3994 ? _4031 : _4002;
    assign _4034 = _444 ? _1970 : _4032;
    assign _196 = _4034;
    always @(posedge _379) begin
        if (_377)
            _4002 <= _1970;
        else
            _4002 <= _196;
    end
    assign _4013 = _4002 ? _4012 : _4008;
    assign _3999 = { gnd,
                     _483 };
    assign _4014 = _3999 == _4013;
    assign _4017 = _511 ? _4016 : _4014;
    assign _4020 = _479 ? _4019 : _4017;
    assign _3998 = ~ _361;
    assign _4021 = _3998 & _4020;
    assign _4845 = _4021 ? _1817 : _4843;
    assign _3993 = ~ _361;
    assign _4835 = ~ _2121;
    assign _4828 = _2109 ? _1972 : _2104;
    assign _1945 = ~ _1944;
    assign _1938 = g_bitpos_0 == _562;
    assign _198 = host_lane0_stuff_len;
    assign _4817 = g_run_0 + _592;
    assign _4818 = _581 ? _4817 : _562;
    assign _4813 = g_run_0 + _592;
    assign _4809 = _581 == g_last_0;
    assign _4807 = g_run_0 == _562;
    assign _4808 = ~ _4807;
    assign _4810 = _4808 & _4809;
    assign _4814 = _4810 ? _4813 : _592;
    assign _4805 = _346 == _2321;
    assign _4819 = _4805 ? _4818 : _4814;
    assign _4820 = _591 ? _4803 : _4819;
    assign _4799 = g_run_0 + _592;
    assign _4800 = _3962 ? _4799 : _562;
    assign _4795 = g_run_0 + _592;
    assign _4791 = _3962 == g_last_0;
    assign _4789 = g_run_0 == _562;
    assign _4790 = ~ _4789;
    assign _4792 = _4790 & _4791;
    assign _4796 = _4792 ? _4795 : _592;
    assign _4787 = _346 == _2321;
    assign _4801 = _4787 ? _4800 : _4796;
    assign _4050 = _4049 ? _4047 : g_lim;
    assign _4051 = g_len_cap ? _4050 : g_lim;
    assign _199 = _4051;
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
    assign _4052 = _779 ? _3349 : g_sr;
    assign _4053 = _591 ? g_sr : _4052;
    assign _4054 = _545 ? _4053 : g_sr;
    assign _4056 = _444 ? _1817 : _4054;
    assign _202 = _4056;
    always @(posedge _379) begin
        if (_377)
            g_sr <= _1817;
        else
            g_sr <= _202;
    end
    assign _4042 = g_sr[3:0];
    assign _204 = host_lane0_len_max;
    assign _4043 = _204 < _4042;
    assign _4044 = _4043 ? _204 : _4042;
    assign _4046 = { _1970,
                     _4044,
                     _562 };
    assign _4040 = { _2964,
                     _325 };
    assign _4047 = _4040 + _4046;
    assign _4048 = { _417,
                     _4047 };
    assign _4049 = _4048 < _201;
    assign _4077 = _4049 ? _1972 : g_len_known;
    assign _4063 = g_cnt_0[5:0];
    assign _4064 = _4063 == _332;
    assign _4059 = g_cnt_0[15:6];
    assign _4061 = _4059 == _2288;
    assign _4057 = ~ _334;
    assign _206 = host_lane0_len_en;
    assign _4058 = _206 & _4057;
    assign _4062 = _4058 & _4061;
    assign _4065 = _4062 & _4064;
    assign _4067 = _4065 ? _1972 : g_len_cap;
    assign _4068 = _794 ? _4067 : g_len_cap;
    assign _4069 = _779 ? _4068 : g_len_cap;
    assign _4070 = _591 ? g_len_cap : _4069;
    assign _4071 = _545 ? _4070 : g_len_cap;
    assign _4073 = g_len_cap ? _1970 : _4071;
    assign _4075 = _444 ? _1970 : _4073;
    assign _207 = _4075;
    always @(posedge _379) begin
        if (_377)
            g_len_cap <= _1970;
        else
            g_len_cap <= _207;
    end
    assign _4078 = g_len_cap ? _4077 : g_len_known;
    assign _4080 = _444 ? _1970 : _4078;
    assign _208 = _4080;
    always @(posedge _379) begin
        if (_377)
            g_len_known <= _1970;
        else
            g_len_known <= _208;
    end
    assign _792 = g_len_known ? _791 : _201;
    assign _4779 = g_cnt_0 + _5205;
    assign _4780 = _794 ? _4779 : _4777;
    assign _4781 = _779 ? _4780 : _4777;
    assign _4762 = _591 ? _4761 : _581;
    assign _3959 = _3951[7:7];
    assign _3958 = _3951[6:6];
    assign _3957 = _3951[5:5];
    assign _3956 = _3951[4:4];
    assign _3955 = _3951[3:3];
    assign _3954 = _3951[2:2];
    assign _3953 = _3951[1:1];
    assign _3949 = _3941[7:7];
    assign _3948 = _3941[6:6];
    assign _3947 = _3941[5:5];
    assign _3946 = _3941[4:4];
    assign _3945 = _3941[3:3];
    assign _3944 = _3941[2:2];
    assign _3943 = _3941[1:1];
    assign _4116 = _371[127:120];
    assign _4115 = _371[119:112];
    assign _4114 = _371[111:104];
    assign _4113 = _371[103:96];
    assign _4112 = _371[95:88];
    assign _4111 = _371[87:80];
    assign _4110 = _371[79:72];
    assign _4109 = _371[71:64];
    assign _4108 = _371[63:56];
    assign _4107 = _371[55:48];
    assign _4106 = _371[47:40];
    assign _4105 = _371[39:32];
    assign _4104 = _371[31:24];
    assign _4103 = _371[23:16];
    assign _4102 = _371[15:8];
    assign _4101 = _371[7:0];
    assign _4081 = f_pkt_addr0[3:0];
    assign _209 = _4081;
    always @(posedge _379) begin
        if (_377)
            _4100 <= _420;
        else
            _4100 <= _209;
    end
    always @* begin
        case (_4100)
        0:
            _4117 <= _4101;
        1:
            _4117 <= _4102;
        2:
            _4117 <= _4103;
        3:
            _4117 <= _4104;
        4:
            _4117 <= _4105;
        5:
            _4117 <= _4106;
        6:
            _4117 <= _4107;
        7:
            _4117 <= _4108;
        8:
            _4117 <= _4109;
        9:
            _4117 <= _4110;
        10:
            _4117 <= _4111;
        11:
            _4117 <= _4112;
        12:
            _4117 <= _4113;
        13:
            _4117 <= _4114;
        14:
            _4117 <= _4115;
        default:
            _4117 <= _4116;
        endcase
    end
    assign _4090 = f_pkt_g0 & f_pkt_tx_req0;
    assign _4092 = _4089 ? _1970 : _4090;
    assign _4094 = _4087 ? _1970 : _4092;
    assign _210 = _4094;
    always @(posedge _379) begin
        if (_377)
            _2109 <= _1970;
        else
            _2109 <= _210;
    end
    assign _4118 = _2109 ? _4117 : _4097;
    assign _211 = _4118;
    always @(posedge _379) begin
        if (_377)
            _4097 <= _417;
        else
            _4097 <= _211;
    end
    assign _212 = _4097;
    assign _3936 = ~ _366;
    assign _3937 = _368 & _3936;
    assign _3938 = _3937 ? _212 : _3642;
    assign _213 = _2104;
    assign _1943 = ~ _213;
    assign _4668 = _320 + _3317;
    assign _4666 = _320 - _3317;
    assign _4669 = _3448 ? _4668 : _4666;
    assign _860 = _320 == _857;
    assign _3447 = ~ _860;
    assign _3444 = ~ _318;
    assign _215 = host_tx_push;
    assign _3445 = _215 & _3444;
    assign _4662 = _4356 ? _890 : _1970;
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
    assign _4650 = ~ _310;
    assign _4651 = _314 & _4650;
    assign _4652 = _4651 | _926;
    assign _4655 = _4652 ? _2320 : _2321;
    assign _4643 = ~ _947;
    assign _4644 = _939 & _4643;
    assign _4645 = _755 | _4644;
    assign _4646 = _4645 | _4635;
    assign _4648 = _4646 ? _2321 : _4642;
    assign _4629 = g_run + _592;
    assign _4626 = g_run + _592;
    assign _4622 = vdd == g_last;
    assign _4620 = g_run == _562;
    assign _4621 = ~ _4620;
    assign _4623 = _4621 & _4622;
    assign _4627 = _4623 ? _4626 : _592;
    assign _4618 = _293 == _2321;
    assign _4630 = _4618 ? _4629 : _4627;
    assign _4631 = _4630 == _223;
    assign _4612 = g_run + _592;
    assign _4608 = gnd == g_last;
    assign _4606 = g_run == _562;
    assign _4607 = ~ _4606;
    assign _4609 = _4607 & _4608;
    assign _4613 = _4609 ? _4612 : _592;
    assign _4604 = _293 == _2321;
    assign _4615 = _4604 ? _562 : _4613;
    assign _4616 = _4615 == _223;
    assign _4632 = _737 ? _4631 : _4616;
    assign _4633 = _726 & _4632;
    assign _4634 = ~ _4633;
    assign _4600 = g_left == _3317;
    assign _4598 = g_left == _3436;
    assign _4601 = _3294 ? _4600 : _4598;
    assign _4593 = g_cnt + _5205;
    assign _4594 = _4593 == _904;
    assign _4591 = g_cnt == _904;
    assign _4595 = _906 ? _4594 : _4591;
    assign _4589 = ~ _746;
    assign _4590 = _701 & _4589;
    assign _4596 = _4590 & _4595;
    assign _4602 = _4596 & _4601;
    assign _4635 = _4602 & _4634;
    assign _4637 = _4635 ? _2236 : _4588;
    assign _4639 = _746 ? _2964 : _4637;
    assign _4585 = _947 ? _4583 : _2236;
    assign _4579 = _630 & _628;
    assign _4581 = _4579 ? _2321 : g_mode;
    assign _4583 = _928 ? _2321 : _4581;
    assign _4586 = _939 ? _4585 : _4583;
    assign _4149 = _947 ? _4148 : _4121;
    assign _4150 = _939 ? _4149 : _4121;
    assign _216 = _4150;
    always @(posedge _379) begin
        if (_377)
            _4121 <= _1970;
        else
            _4121 <= _216;
    end
    assign _4162 = ~ _4148;
    assign _4160 = ~ f_lane1_out;
    assign _4161 = _4148 ? f_lane1_out : _4160;
    always @* begin
        case (_308)
        0:
            _4163 <= _4148;
        1:
            _4163 <= _4161;
        2:
            _4163 <= _4162;
        default:
            _4163 <= _4148;
        endcase
    end
    assign _4164 = _947 ? _4163 : _1972;
    assign _4165 = _939 ? _4164 : f_lane1_out;
    assign _4157 = ~ _938;
    assign _4154 = _308 == _2321;
    assign _4151 = ~ _314;
    assign _4152 = _608 & _4151;
    assign _4155 = _4152 & _4154;
    assign _4156 = _4155 & _700;
    assign _4158 = _4156 & _4157;
    assign _4166 = _4158 ? _4121 : _4165;
    assign _4168 = _716 ? _1972 : _4166;
    assign _4170 = _923 ? _1972 : _4168;
    assign _4172 = _603 ? _1972 : _4170;
    assign _4174 = _601 ? _1972 : _4172;
    assign _217 = _4174;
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
    assign _4567 = ~ _630;
    assign _4568 = _665 & _4567;
    assign _4569 = _4568 ? _674 : _639;
    assign _4571 = _635 ? _1817 : _4569;
    assign _4573 = _4571 + _5205;
    assign _4205 = _4199 == _1774;
    assign _4201 = { gnd,
                     _674 };
    assign _4202 = _4201 == _4199;
    assign _4195 = { gnd,
                     _299 };
    always @(posedge _379) begin
        if (_377)
            _4198 <= _1774;
        else
            _4198 <= _4195;
    end
    assign _4189 = { gnd,
                     _299 };
    assign _4191 = _4189 - _4004;
    always @(posedge _379) begin
        if (_377)
            _4194 <= _1774;
        else
            _4194 <= _4191;
    end
    assign _219 = host_lane1_div_frac;
    assign _4209 = { gnd,
                     _219 };
    assign _4211 = _4210[7:0];
    assign _4212 = _4207 ? _4211 : _4183;
    assign _4213 = _4180 ? _4212 : _4183;
    assign _4215 = _603 ? _417 : _4213;
    assign _220 = _4215;
    always @(posedge _379) begin
        if (_377)
            _4183 <= _417;
        else
            _4183 <= _220;
    end
    assign _4208 = { gnd,
                     _4183 };
    assign _4210 = _4208 + _4209;
    assign _4216 = _4210[8:8];
    assign _4217 = _4207 ? _4216 : _4188;
    assign _4218 = _4180 ? _4217 : _4188;
    assign _4220 = _603 ? _1970 : _4218;
    assign _221 = _4220;
    always @(posedge _379) begin
        if (_377)
            _4188 <= _1970;
        else
            _4188 <= _221;
    end
    assign _4199 = _4188 ? _4198 : _4194;
    assign _4185 = { gnd,
                     _639 };
    assign _4200 = _4185 == _4199;
    assign _4203 = _667 ? _4202 : _4200;
    assign _4206 = _635 ? _4205 : _4203;
    assign _4184 = ~ _310;
    assign _4207 = _4184 & _4206;
    assign _4575 = _4207 ? _1817 : _4573;
    assign _4179 = ~ _310;
    assign _4565 = ~ _2157;
    assign _4558 = _2145 ? _1972 : _2140;
    assign _1961 = ~ _1960;
    assign _1954 = g_bitpos == _562;
    assign _223 = host_lane1_stuff_len;
    assign _4547 = g_run + _592;
    assign _4548 = _737 ? _4547 : _562;
    assign _4543 = g_run + _592;
    assign _4539 = _737 == g_last;
    assign _4537 = g_run == _562;
    assign _4538 = ~ _4537;
    assign _4540 = _4538 & _4539;
    assign _4544 = _4540 ? _4543 : _592;
    assign _4535 = _293 == _2321;
    assign _4549 = _4535 ? _4548 : _4544;
    assign _4550 = _746 ? _4533 : _4549;
    assign _4529 = g_run + _592;
    assign _4530 = _4148 ? _4529 : _562;
    assign _4525 = g_run + _592;
    assign _4521 = _4148 == g_last;
    assign _4519 = g_run == _562;
    assign _4520 = ~ _4519;
    assign _4522 = _4520 & _4521;
    assign _4526 = _4522 ? _4525 : _592;
    assign _4517 = _293 == _2321;
    assign _4531 = _4517 ? _4530 : _4526;
    assign _4236 = _4235 ? _4233 : g_lim_0;
    assign _4237 = g_len_cap_0 ? _4236 : g_lim_0;
    assign _224 = _4237;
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
    assign _4238 = _891 ? _3273 : g_sr_0;
    assign _4239 = _746 ? g_sr_0 : _4238;
    assign _4240 = _701 ? _4239 : g_sr_0;
    assign _4242 = _603 ? _1817 : _4240;
    assign _227 = _4242;
    always @(posedge _379) begin
        if (_377)
            g_sr_0 <= _1817;
        else
            g_sr_0 <= _227;
    end
    assign _4228 = g_sr_0[3:0];
    assign _229 = host_lane1_len_max;
    assign _4229 = _229 < _4228;
    assign _4230 = _4229 ? _229 : _4228;
    assign _4232 = { _1970,
                     _4230,
                     _562 };
    assign _231 = host_lane1_skip;
    assign _4226 = { _2964,
                     _231 };
    assign _4233 = _4226 + _4232;
    assign _4234 = { _417,
                     _4233 };
    assign _4235 = _4234 < _226;
    assign _4263 = _4235 ? _1972 : g_len_known_0;
    assign _4249 = g_cnt[5:0];
    assign _4250 = _4249 == _279;
    assign _4245 = g_cnt[15:6];
    assign _4247 = _4245 == _2288;
    assign _4243 = ~ _281;
    assign _233 = host_lane1_len_en;
    assign _4244 = _233 & _4243;
    assign _4248 = _4244 & _4247;
    assign _4251 = _4248 & _4250;
    assign _4253 = _4251 ? _1972 : g_len_cap_0;
    assign _4254 = _906 ? _4253 : g_len_cap_0;
    assign _4255 = _891 ? _4254 : g_len_cap_0;
    assign _4256 = _746 ? g_len_cap_0 : _4255;
    assign _4257 = _701 ? _4256 : g_len_cap_0;
    assign _4259 = g_len_cap_0 ? _1970 : _4257;
    assign _4261 = _603 ? _1970 : _4259;
    assign _234 = _4261;
    always @(posedge _379) begin
        if (_377)
            g_len_cap_0 <= _1970;
        else
            g_len_cap_0 <= _234;
    end
    assign _4264 = g_len_cap_0 ? _4263 : g_len_known_0;
    assign _4266 = _603 ? _1970 : _4264;
    assign _235 = _4266;
    always @(posedge _379) begin
        if (_377)
            g_len_known_0 <= _1970;
        else
            g_len_known_0 <= _235;
    end
    assign _904 = g_len_known_0 ? _903 : _226;
    assign _4509 = g_cnt + _5205;
    assign _4510 = _906 ? _4509 : _4507;
    assign _4511 = _891 ? _4510 : _4507;
    assign _4492 = _746 ? _4491 : _737;
    assign _4145 = _4137[7:7];
    assign _4144 = _4137[6:6];
    assign _4143 = _4137[5:5];
    assign _4142 = _4137[4:4];
    assign _4141 = _4137[3:3];
    assign _4140 = _4137[2:2];
    assign _4139 = _4137[1:1];
    assign _4135 = _4127[7:7];
    assign _4134 = _4127[6:6];
    assign _4133 = _4127[5:5];
    assign _4132 = _4127[4:4];
    assign _4131 = _4127[3:3];
    assign _4130 = _4127[2:2];
    assign _4129 = _4127[1:1];
    assign _4344 = _371[127:120];
    assign _4343 = _371[119:112];
    assign _4342 = _371[111:104];
    assign _4341 = _371[103:96];
    assign _4340 = _371[95:88];
    assign _4339 = _371[87:80];
    assign _4338 = _371[79:72];
    assign _4337 = _371[71:64];
    assign _4336 = _371[63:56];
    assign _4335 = _371[55:48];
    assign _4334 = _371[47:40];
    assign _4333 = _371[39:32];
    assign _4332 = _371[31:24];
    assign _4331 = _371[23:16];
    assign _4330 = _371[15:8];
    assign _4329 = _371[7:0];
    assign _4267 = f_pkt_addr1[3:0];
    assign _236 = _4267;
    always @(posedge _379) begin
        if (_377)
            _4328 <= _420;
        else
            _4328 <= _236;
    end
    always @* begin
        case (_4328)
        0:
            _4345 <= _4329;
        1:
            _4345 <= _4330;
        2:
            _4345 <= _4331;
        3:
            _4345 <= _4332;
        4:
            _4345 <= _4333;
        5:
            _4345 <= _4334;
        6:
            _4345 <= _4335;
        7:
            _4345 <= _4336;
        8:
            _4345 <= _4337;
        9:
            _4345 <= _4338;
        10:
            _4345 <= _4339;
        11:
            _4345 <= _4340;
        12:
            _4345 <= _4341;
        13:
            _4345 <= _4342;
        14:
            _4345 <= _4343;
        default:
            _4345 <= _4344;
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
    assign _4280 = 12'b000000000001;
    assign _4281 = _404 + _4280;
    assign _4278 = _404 + _4280;
    assign _4276 = f_pkt_g1 & f_pkt_tx_req1;
    assign _4279 = _4276 ? _4278 : _404;
    assign _2159 = _303 & _314;
    assign _2160 = _2159 & f_pkt_wv1;
    assign _2163 = f_pkt_g1 & _2160;
    assign _4269 = _2163 ? _1970 : f_pkt_wv1;
    assign _4271 = f_pkt_acc1 ? _1972 : _4269;
    assign _4273 = f_spec_we ? _1970 : _4271;
    assign _241 = _4273;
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
    assign _4282 = f_pkt_acc1 ? _4281 : _4279;
    assign _4284 = _4275 ? _2336 : _4282;
    assign _242 = _4284;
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
    assign _4292 = _4275 ? _1972 : _2135;
    assign _4294 = _4290 ? _1970 : _4292;
    assign _243 = _4294;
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
    assign _4313 = _2175 ? _1970 : f_pkt_wv0;
    assign _399 = 7'b1000000;
    assign _4298 = _399 < _245;
    assign _245 = host_spec_locs;
    assign _4296 = _245 == _2316;
    assign _4299 = _4296 | _4298;
    assign _4301 = _4299 ? _399 : _245;
    assign _4302 = f_spec_we ? _4301 : _401;
    assign _246 = _4302;
    always @(posedge _379) begin
        if (_377)
            _401 <= _399;
        else
            _401 <= _246;
    end
    assign _2024 = { _401,
                     _3436 };
    assign _2119 = f_pkt_addr0 < _2024;
    assign _2120 = ~ _2119;
    assign _2114 = { gnd,
                     _407 };
    assign _248 = host_pkt0_start;
    assign _2113 = { gnd,
                     _248 };
    assign f_pkt_addr0 = _2113 + _2114;
    assign _2116 = f_pkt_addr0[12:12];
    assign _2117 = ~ _2116;
    assign _250 = host_pkt0_len;
    assign _4308 = _407 + _4280;
    assign _4305 = _407 + _4280;
    assign _4303 = f_pkt_g0 & f_pkt_tx_req0;
    assign _4306 = _4303 ? _4305 : _407;
    assign _4309 = f_pkt_acc0 ? _4308 : _4306;
    assign _4311 = _4089 ? _2336 : _4309;
    assign _251 = _4311;
    always @(posedge _379) begin
        if (_377)
            _407 <= _2336;
        else
            _407 <= _251;
    end
    assign _2112 = _407 < _250;
    assign _2118 = _2112 & _2117;
    assign _2121 = _2118 & _2120;
    assign _2175 = f_pkt_g0 & _2127;
    assign _2171 = ~ f_pkt_wv0;
    assign _2176 = _2171 | _2175;
    assign _2169 = _368 & _366;
    assign f_pkt_push0 = _853 & _2169;
    assign _2177 = f_pkt_push0 & _2176;
    assign f_pkt_acc0 = _2177 & _2121;
    assign _4315 = f_pkt_acc0 ? _1972 : _4313;
    assign _253 = host_spec_locs_we;
    assign f_spec_we = _253 & _1987;
    assign _4317 = f_spec_we ? _1970 : _4315;
    assign _254 = _4317;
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
    assign _4318 = f_pkt_g1 & f_pkt_tx_req1;
    assign _4320 = _4275 ? _1970 : _4318;
    assign _4322 = _4290 ? _1970 : _4320;
    assign _255 = _4322;
    always @(posedge _379) begin
        if (_377)
            _2145 <= _1970;
        else
            _2145 <= _255;
    end
    assign _4346 = _2145 ? _4345 : _4325;
    assign _256 = _4346;
    always @(posedge _379) begin
        if (_377)
            _4325 <= _417;
        else
            _4325 <= _256;
    end
    assign _257 = _4325;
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
    assign _4348 = _3451 + _2249;
    assign _4349 = _3448 ? _4348 : _3451;
    assign _258 = _4349;
    always @(posedge _379) begin
        if (_377)
            _3451 <= _2247;
        else
            _3451 <= _258;
    end
    assign _3453 = _3451 == _2247;
    assign _3454 = _3448 & _3453;
    assign f_pkt_pd0 = _809 ? _3848 : g_byte_0;
    assign _4356 = _890 & _968;
    assign _4357 = _4356 ? f_pkt_pd1 : _4354;
    assign _4355 = _4351 ? f_pkt_pd1 : _4354;
    assign _4358 = _972 ? _4357 : _4355;
    assign _259 = _4358;
    always @(posedge _379) begin
        if (_377)
            _4354 <= _417;
        else
            _4354 <= _259;
    end
    assign f_pkt_pd1 = _921 ? _3861 : g_byte;
    assign _4394 = _890 ? _4354 : f_pkt_pd1;
    assign _4366 = _4365 ? _1315 : _4363;
    assign _4364 = _4360 ? _1315 : _4363;
    assign _4367 = _1862 ? _4366 : _4364;
    assign _260 = _4367;
    always @(posedge _379) begin
        if (_377)
            _4363 <= _417;
        else
            _4363 <= _260;
    end
    assign _4384 = _1315[6:0];
    assign _4385 = { _4384,
                     _4381 };
    assign _4382 = _1315[7:1];
    assign _4380 = _1035[7:7];
    assign _4379 = _1035[6:6];
    assign _4378 = _1035[5:5];
    assign _4377 = _1035[4:4];
    assign _4376 = _1035[3:3];
    assign _4375 = _1035[2:2];
    assign _4374 = _1035[1:1];
    assign _4373 = _1035[0:0];
    assign _4371 = _1401[102:100];
    assign _4370 = _1395[102:100];
    assign _4369 = _1389[102:100];
    assign _4368 = _1031[102:100];
    always @* begin
        case (f_winner)
        0:
            _4372 <= _4368;
        1:
            _4372 <= _4369;
        2:
            _4372 <= _4370;
        default:
            _4372 <= _4371;
        endcase
    end
    always @* begin
        case (_4372)
        0:
            _4381 <= _4373;
        1:
            _4381 <= _4374;
        2:
            _4381 <= _4375;
        3:
            _4381 <= _4376;
        4:
            _4381 <= _4377;
        5:
            _4381 <= _4378;
        6:
            _4381 <= _4379;
        default:
            _4381 <= _4380;
        endcase
    end
    assign _4383 = { _4381,
                     _4382 };
    always @* begin
        case (_1849)
        0:
            _4386 <= _1315;
        1:
            _4386 <= _4383;
        2:
            _4386 <= _4385;
        default:
            _4386 <= _1315;
        endcase
    end
    assign _4387 = _1835 ? _4386 : _1315;
    assign _261 = _4387;
    always @(posedge _379) begin
        if (_377)
            _1315 <= _417;
        else
            _1315 <= _261;
    end
    assign _4365 = _1004 & f_eng_push;
    assign _4391 = _4365 ? _1004 : _1970;
    assign _4359 = ~ _1004;
    assign _4360 = _4359 & f_eng_push;
    assign _4389 = _4360 ? _1972 : _1004;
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
    assign _4392 = _1862 ? _4391 : _4389;
    assign _262 = _4392;
    always @(posedge _379) begin
        if (_377)
            _1004 <= _1970;
        else
            _1004 <= _262;
    end
    assign _4393 = _1004 ? _4363 : _1315;
    assign _4395 = _972 ? _4394 : _4393;
    assign _4396 = _856 ? f_pkt_pd0 : _4395;
    assign _263 = _4396;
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
    assign _4402 = _3440 + _2249;
    assign _4399 = ~ _1318;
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
    assign _4397 = _1835 & _1933;
    assign _4398 = _4397 | _1967;
    assign _267 = _4398;
    assign _4400 = _267 & _4399;
    assign _4403 = _4400 ? _4402 : _3440;
    assign _268 = _4403;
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
    assign _4122 = ~ _314;
    assign _4123 = _303 & _4122;
    assign _4124 = _4123 ? _257 : _3642;
    assign _269 = _2140;
    assign _1959 = ~ _269;
    assign _1957 = ~ _314;
    assign _1958 = _303 & _1957;
    assign _1960 = _1958 ? _1959 : _1318;
    assign _4126 = _1960 ? _879 : _4124;
    assign _3859 = g_byte[7:1];
    assign _3860 = { _737,
                     _3859 };
    assign _3857 = g_byte[6:0];
    assign _3858 = { _3857,
                     _737 };
    assign _3861 = _272 ? _3860 : _3858;
    assign _4408 = _915 ? _3861 : _4407;
    assign _4409 = _906 ? _4408 : _4407;
    assign _4410 = _891 ? _4409 : _4407;
    assign _4411 = _746 ? _4407 : _4410;
    assign _4404 = g_data_left ? _4127 : g_byte;
    assign _4405 = _731 ? g_byte : _4404;
    assign _4406 = _947 ? _4405 : g_byte;
    assign _4407 = _939 ? _4406 : g_byte;
    assign _4412 = _701 ? _4411 : _4407;
    assign _270 = _4412;
    always @(posedge _379) begin
        if (_377)
            g_byte <= _417;
        else
            g_byte <= _270;
    end
    assign _4127 = _1955 ? _4126 : g_byte;
    assign _4128 = _4127[0:0];
    assign _4136 = { _4128,
                     _4129,
                     _4130,
                     _4131,
                     _4132,
                     _4133,
                     _4134,
                     _4135 };
    assign _272 = host_lane1_lsb_first;
    assign _4137 = _272 ? _4127 : _4136;
    assign _4138 = _4137[0:0];
    assign _4420 = g_bitpos + _592;
    assign _4421 = _915 ? _4420 : _4418;
    assign _4422 = _906 ? _4421 : _4418;
    assign _4423 = _891 ? _4422 : _4418;
    assign _4424 = _746 ? _4418 : _4423;
    assign _4414 = g_bitpos + _592;
    assign _4415 = g_data_left ? _4414 : g_bitpos;
    assign _4416 = _731 ? g_bitpos : _4415;
    assign _4417 = _947 ? _4416 : g_bitpos;
    assign _4418 = _939 ? _4417 : g_bitpos;
    assign _4425 = _701 ? _4424 : _4418;
    assign _4427 = _603 ? _562 : _4425;
    assign _273 = _4427;
    always @(posedge _379) begin
        if (_377)
            g_bitpos <= _562;
        else
            g_bitpos <= _273;
    end
    always @* begin
        case (g_bitpos)
        0:
            _4146 <= _4138;
        1:
            _4146 <= _4139;
        2:
            _4146 <= _4140;
        3:
            _4146 <= _4141;
        4:
            _4146 <= _4142;
        5:
            _4146 <= _4143;
        6:
            _4146 <= _4144;
        default:
            _4146 <= _4145;
        endcase
    end
    assign _275 = host_lane1_crc_inv;
    assign _277 = host_lane1_init;
    assign _4480 = g_crc[30:0];
    assign _4482 = { _4480,
                     _1970 };
    assign _4473 = g_crc[31:31];
    assign _4474 = _737 ^ _4473;
    assign _4476 = _4474 ? _286 : _2364;
    assign _4470 = g_crc[30:0];
    assign _4472 = { _4470,
                     _1970 };
    assign _4477 = _4472 ^ _4476;
    assign _279 = host_lane1_len_pos;
    assign _4466 = g_cnt[5:0];
    assign _4467 = _4466 < _279;
    assign _4468 = ~ _4467;
    assign _4461 = g_cnt[15:6];
    assign _4463 = _4461 == _2288;
    assign _4464 = ~ _4463;
    assign _281 = host_lane1_crc_resid;
    assign _4460 = ~ _281;
    assign _4465 = _4460 | _4464;
    assign _4469 = _4465 | _4468;
    assign _4478 = _4469 ? _4477 : _4459;
    assign _4479 = _906 ? _4478 : _4459;
    assign _283 = host_lane1_crc_width;
    assign _4437 = g_left - _3317;
    assign _4438 = _3294 ? _4437 : _4435;
    assign _4439 = _891 ? _4438 : _4435;
    assign _4440 = _746 ? _4435 : _4439;
    assign _4431 = g_left - _3317;
    assign _4432 = g_data_left ? g_left : _4431;
    assign _4433 = _731 ? g_left : _4432;
    assign _4434 = _947 ? _4433 : g_left;
    assign _4435 = _939 ? _4434 : g_left;
    assign _4441 = _701 ? _4440 : _4435;
    assign _4442 = _4429 ? _283 : _4441;
    assign _4444 = _603 ? _3436 : _4442;
    assign _284 = _4444;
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
    assign _4483 = _3294 ? _4482 : _4479;
    assign _891 = ~ _731;
    assign _4484 = _891 ? _4483 : _4459;
    assign _4485 = _746 ? _4459 : _4484;
    assign _286 = host_lane1_poly;
    assign _4451 = g_crc[31:31];
    assign _4452 = _4148 ^ _4451;
    assign _4454 = _4452 ? _286 : _2364;
    assign _4448 = g_crc[30:0];
    assign _4450 = { _4448,
                     _1970 };
    assign _4455 = _4450 ^ _4454;
    assign _4445 = g_crc[30:0];
    assign _4447 = { _4445,
                     _1970 };
    assign _4456 = g_data_left ? _4455 : _4447;
    assign _4457 = _731 ? g_crc : _4456;
    assign _4458 = _947 ? _4457 : g_crc;
    assign _4459 = _939 ? _4458 : g_crc;
    assign _4486 = _701 ? _4485 : _4459;
    assign _4487 = _603 ? _277 : _4486;
    assign _4489 = _601 ? _2364 : _4487;
    assign _287 = _4489;
    always @(posedge _379) begin
        if (_377)
            g_crc <= _2364;
        else
            g_crc <= _287;
    end
    assign _3298 = g_crc[31:31];
    assign _3299 = _3298 ^ _275;
    assign _4147 = g_data_left ? _4146 : _3299;
    assign _4148 = _731 ? _743 : _4147;
    assign _4490 = _947 ? _4148 : g_last;
    assign _4491 = _939 ? _4490 : g_last;
    assign _4493 = _701 ? _4492 : _4491;
    assign _4495 = _603 ? _1972 : _4493;
    assign _288 = _4495;
    always @(posedge _379) begin
        if (_377)
            g_last <= vdd;
        else
            g_last <= _288;
    end
    assign _742 = ~ g_last;
    assign _739 = _293 == _2320;
    assign _743 = _739 ? _742 : gnd;
    assign _4497 = _308 == _2320;
    assign _4498 = _4497 ? _621 : g_prev;
    assign _4499 = _701 ? _4498 : g_prev;
    assign _4501 = _603 ? _1972 : _4499;
    assign _289 = _4501;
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
    assign _4512 = _746 ? _4507 : _4511;
    assign _4503 = g_cnt + _5205;
    assign _4504 = g_data_left ? _4503 : g_cnt;
    assign _4505 = _731 ? g_cnt : _4504;
    assign _4506 = _947 ? _4505 : g_cnt;
    assign _4507 = _939 ? _4506 : g_cnt;
    assign _4513 = _701 ? _4512 : _4507;
    assign _4515 = _603 ? _1817 : _4513;
    assign _290 = _4515;
    always @(posedge _379) begin
        if (_377)
            g_cnt <= _1817;
        else
            g_cnt <= _290;
    end
    assign g_data_left = g_cnt < _904;
    assign _940 = _731 | g_data_left;
    assign _947 = _940 | _946;
    assign _4532 = _947 ? _4531 : g_run;
    assign _4533 = _939 ? _4532 : g_run;
    assign _4551 = _701 ? _4550 : _4533;
    assign _4553 = _603 ? _562 : _4551;
    assign _291 = _4553;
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
    assign _4554 = ~ _314;
    assign _4555 = _303 & _4554;
    assign _4556 = _4555 & _1962;
    assign _4560 = _4556 ? _1970 : _4558;
    assign _4275 = _363 == _2034;
    assign _4562 = _4275 ? _1970 : _4560;
    assign _4288 = _363 == _565;
    assign _4286 = _363 == _2033;
    assign _4289 = _4286 | _4288;
    assign _4290 = _4289 | _386;
    assign _4564 = _4290 ? _1970 : _4562;
    assign _300 = _4564;
    always @(posedge _379) begin
        if (_377)
            _2140 <= _1970;
        else
            _2140 <= _300;
    end
    assign _4566 = _2140 | _4565;
    assign _301 = _4566;
    assign _925 = ~ _314;
    assign _303 = host_pkt1_en;
    assign _926 = _303 & _925;
    assign _927 = _630 & _926;
    assign _928 = _927 & _301;
    assign _4176 = _630 & _628;
    assign _755 = g_mode == _2236;
    assign _4175 = _608 | _755;
    assign _4177 = _4175 | _4176;
    assign _4178 = _4177 | _928;
    assign _4180 = _4178 & _4179;
    assign _4576 = _4180 ? _4575 : _639;
    assign _4578 = _603 ? _1817 : _4576;
    assign _304 = _4578;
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
    assign _4588 = _716 ? _2964 : _4586;
    assign _4640 = _701 ? _4639 : _4588;
    assign _923 = _363 == _2033;
    assign _4642 = _923 ? _2964 : _4640;
    assign _4429 = _363 == _2032;
    assign _4649 = _4429 ? _4648 : _4642;
    assign _603 = _363 == _2034;
    assign _4656 = _603 ? _4655 : _4649;
    assign _600 = _363 == _565;
    assign _601 = _600 | _386;
    assign _4658 = _601 ? _2964 : _4656;
    assign _315 = _4658;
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
    assign _4350 = ~ _890;
    assign _4351 = _4350 & _968;
    assign _4660 = _4351 ? _1972 : _890;
    assign _4663 = _972 ? _4662 : _4660;
    assign _316 = _4663;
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
    assign _4664 = _3448 ^ _4400;
    assign _4670 = _4664 ? _4669 : _320;
    always @(posedge _379) begin
        if (_377)
            _4673 <= _3436;
        else
            _4673 <= _4670;
    end
    assign _320 = _4673;
    assign _1318 = _320 == _3436;
    assign _1941 = ~ _366;
    assign _1942 = _368 & _1941;
    assign _1944 = _1942 ? _1943 : _1318;
    assign _3940 = _1944 ? _879 : _3938;
    assign _3846 = g_byte_0[7:1];
    assign _3847 = { _581,
                     _3846 };
    assign _3844 = g_byte_0[6:0];
    assign _3845 = { _3844,
                     _581 };
    assign _3848 = _323 ? _3847 : _3845;
    assign _4678 = _803 ? _3848 : _4677;
    assign _4679 = _794 ? _4678 : _4677;
    assign _4680 = _779 ? _4679 : _4677;
    assign _4681 = _591 ? _4677 : _4680;
    assign _4674 = g_data_left_0 ? _3941 : g_byte_0;
    assign _4675 = _575 ? g_byte_0 : _4674;
    assign _4676 = _835 ? _4675 : g_byte_0;
    assign _4677 = _827 ? _4676 : g_byte_0;
    assign _4682 = _545 ? _4681 : _4677;
    assign _321 = _4682;
    always @(posedge _379) begin
        if (_377)
            g_byte_0 <= _417;
        else
            g_byte_0 <= _321;
    end
    assign _3941 = _1939 ? _3940 : g_byte_0;
    assign _3942 = _3941[0:0];
    assign _3950 = { _3942,
                     _3943,
                     _3944,
                     _3945,
                     _3946,
                     _3947,
                     _3948,
                     _3949 };
    assign _323 = host_lane0_lsb_first;
    assign _3951 = _323 ? _3941 : _3950;
    assign _3952 = _3951[0:0];
    assign _4690 = g_bitpos_0 + _592;
    assign _325 = host_lane0_skip;
    assign _799 = g_cnt_0[5:0];
    assign _800 = _799 < _325;
    assign _801 = ~ _800;
    assign _795 = g_cnt_0[15:6];
    assign _797 = _795 == _2288;
    assign _798 = ~ _797;
    assign _802 = _798 | _801;
    assign _803 = _794 & _802;
    assign _4691 = _803 ? _4690 : _4688;
    assign _4692 = _794 ? _4691 : _4688;
    assign _4693 = _779 ? _4692 : _4688;
    assign _4694 = _591 ? _4688 : _4693;
    assign _4684 = g_bitpos_0 + _592;
    assign _4685 = g_data_left_0 ? _4684 : g_bitpos_0;
    assign _4686 = _575 ? g_bitpos_0 : _4685;
    assign _4687 = _835 ? _4686 : g_bitpos_0;
    assign _4688 = _827 ? _4687 : g_bitpos_0;
    assign _4695 = _545 ? _4694 : _4688;
    assign _4697 = _444 ? _562 : _4695;
    assign _326 = _4697;
    always @(posedge _379) begin
        if (_377)
            g_bitpos_0 <= _562;
        else
            g_bitpos_0 <= _326;
    end
    always @* begin
        case (g_bitpos_0)
        0:
            _3960 <= _3952;
        1:
            _3960 <= _3953;
        2:
            _3960 <= _3954;
        3:
            _3960 <= _3955;
        4:
            _3960 <= _3956;
        5:
            _3960 <= _3957;
        6:
            _3960 <= _3958;
        default:
            _3960 <= _3959;
        endcase
    end
    assign _328 = host_lane0_crc_inv;
    assign _330 = host_lane0_init;
    assign _4750 = g_crc_0[30:0];
    assign _4752 = { _4750,
                     _1970 };
    assign _4743 = g_crc_0[31:31];
    assign _4744 = _581 ^ _4743;
    assign _4746 = _4744 ? _339 : _2364;
    assign _4740 = g_crc_0[30:0];
    assign _4742 = { _4740,
                     _1970 };
    assign _4747 = _4742 ^ _4746;
    assign _332 = host_lane0_len_pos;
    assign _4736 = g_cnt_0[5:0];
    assign _4737 = _4736 < _332;
    assign _4738 = ~ _4737;
    assign _4731 = g_cnt_0[15:6];
    assign _4733 = _4731 == _2288;
    assign _4734 = ~ _4733;
    assign _334 = host_lane0_crc_resid;
    assign _4730 = ~ _334;
    assign _4735 = _4730 | _4734;
    assign _4739 = _4735 | _4738;
    assign _4748 = _4739 ? _4747 : _4729;
    assign _780 = _545 & _779;
    assign _794 = _780 & g_data_left_0;
    assign _4749 = _794 ? _4748 : _4729;
    assign _336 = host_lane0_crc_width;
    assign _4707 = g_left_0 - _3317;
    assign _4708 = _3370 ? _4707 : _4705;
    assign _4709 = _779 ? _4708 : _4705;
    assign _4710 = _591 ? _4705 : _4709;
    assign _4701 = g_left_0 - _3317;
    assign _4702 = g_data_left_0 ? g_left_0 : _4701;
    assign _4703 = _575 ? g_left_0 : _4702;
    assign _4704 = _835 ? _4703 : g_left_0;
    assign _4705 = _827 ? _4704 : g_left_0;
    assign _4711 = _545 ? _4710 : _4705;
    assign _4712 = _4699 ? _336 : _4711;
    assign _4714 = _444 ? _3436 : _4712;
    assign _337 = _4714;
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
    assign _4753 = _3370 ? _4752 : _4749;
    assign _779 = ~ _575;
    assign _4754 = _779 ? _4753 : _4729;
    assign _4755 = _591 ? _4729 : _4754;
    assign _339 = host_lane0_poly;
    assign _4721 = g_crc_0[31:31];
    assign _4722 = _3962 ^ _4721;
    assign _4724 = _4722 ? _339 : _2364;
    assign _4718 = g_crc_0[30:0];
    assign _4720 = { _4718,
                     _1970 };
    assign _4725 = _4720 ^ _4724;
    assign _4715 = g_crc_0[30:0];
    assign _4717 = { _4715,
                     _1970 };
    assign _4726 = g_data_left_0 ? _4725 : _4717;
    assign _4727 = _575 ? g_crc_0 : _4726;
    assign _4728 = _835 ? _4727 : g_crc_0;
    assign _4729 = _827 ? _4728 : g_crc_0;
    assign _4756 = _545 ? _4755 : _4729;
    assign _4757 = _444 ? _330 : _4756;
    assign _4759 = _442 ? _2364 : _4757;
    assign _340 = _4759;
    always @(posedge _379) begin
        if (_377)
            g_crc_0 <= _2364;
        else
            g_crc_0 <= _340;
    end
    assign _3374 = g_crc_0[31:31];
    assign _3375 = _3374 ^ _328;
    assign _3961 = g_data_left_0 ? _3960 : _3375;
    assign _3962 = _575 ? _588 : _3961;
    assign _4760 = _835 ? _3962 : g_last_0;
    assign _4761 = _827 ? _4760 : g_last_0;
    assign _4763 = _545 ? _4762 : _4761;
    assign _4765 = _444 ? _1972 : _4763;
    assign _341 = _4765;
    always @(posedge _379) begin
        if (_377)
            g_last_0 <= vdd;
        else
            g_last_0 <= _341;
    end
    assign _587 = ~ g_last_0;
    assign _583 = _346 == _2320;
    assign _588 = _583 ? _587 : gnd;
    assign _4767 = _357 == _2320;
    assign _4768 = _4767 ? _465 : g_prev_0;
    assign _4769 = _545 ? _4768 : g_prev_0;
    assign _4771 = _444 ? _1972 : _4769;
    assign _342 = _4771;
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
    assign _4782 = _591 ? _4777 : _4781;
    assign _4773 = g_cnt_0 + _5205;
    assign _4774 = g_data_left_0 ? _4773 : g_cnt_0;
    assign _4775 = _575 ? g_cnt_0 : _4774;
    assign _4776 = _835 ? _4775 : g_cnt_0;
    assign _4777 = _827 ? _4776 : g_cnt_0;
    assign _4783 = _545 ? _4782 : _4777;
    assign _4785 = _444 ? _1817 : _4783;
    assign _343 = _4785;
    always @(posedge _379) begin
        if (_377)
            g_cnt_0 <= _1817;
        else
            g_cnt_0 <= _343;
    end
    assign g_data_left_0 = g_cnt_0 < _792;
    assign _828 = _575 | g_data_left_0;
    assign _835 = _828 | _834;
    assign _4802 = _835 ? _4801 : g_run_0;
    assign _4803 = _827 ? _4802 : g_run_0;
    assign _4821 = _545 ? _4820 : _4803;
    assign _4823 = _444 ? _562 : _4821;
    assign _344 = _4823;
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
    assign _4824 = ~ _366;
    assign _4825 = _368 & _4824;
    assign _4826 = _4825 & _1946;
    assign _4830 = _4826 ? _1970 : _4828;
    assign _4832 = _4089 ? _1970 : _4830;
    assign _4834 = _4087 ? _1970 : _4832;
    assign _353 = _4834;
    always @(posedge _379) begin
        if (_377)
            _2104 <= _1970;
        else
            _2104 <= _353;
    end
    assign _4836 = _2104 | _4835;
    assign _354 = _4836;
    assign _813 = ~ _366;
    assign _814 = _368 & _813;
    assign _815 = _474 & _814;
    assign _816 = _815 & _354;
    assign _3990 = _474 & _472;
    assign _767 = g_mode_0 == _2236;
    assign _3989 = _449 | _767;
    assign _3991 = _3989 | _3990;
    assign _3992 = _3991 | _816;
    assign _3994 = _3992 & _3993;
    assign _4846 = _3994 ? _4845 : _483;
    assign _4848 = _444 ? _1817 : _4846;
    assign _355 = _4848;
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
    assign _4910 = _545 ? _4909 : _4858;
    assign _811 = _363 == _564;
    assign _4912 = _811 ? _2964 : _4910;
    assign _4699 = _363 == _2038;
    assign _4919 = _4699 ? _4918 : _4912;
    assign _444 = _363 == _592;
    assign _4926 = _444 ? _4925 : _4919;
    assign _441 = _363 == _565;
    assign _442 = _441 | _386;
    assign _4928 = _442 ? _2964 : _4926;
    assign _362 = _4928;
    always @(posedge _379) begin
        if (_377)
            g_mode_0 <= _2964;
        else
            g_mode_0 <= _362;
    end
    assign _474 = g_mode_0 == _2320;
    assign _1983 = _474 | _449;
    assign _4089 = _363 == _592;
    assign _4934 = _4089 ? _1972 : _2099;
    assign _4085 = _363 == _565;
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
    assign _4929 = ~ _3008;
    assign _4930 = _1834 & _4929;
    assign _4932 = _4930 ? _3015 : _562;
    assign _363 = _4932;
    assign _4083 = _363 == _564;
    assign _4086 = _4083 | _4085;
    assign _4087 = _4086 | _386;
    assign _4936 = _4087 ? _1970 : _4934;
    assign _364 = _4936;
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
    assign _4942 = f_pkt_g0 ? _4941 : _4939;
    assign _4943 = _4942[11:4];
    assign _2091 = ~ f_sweeping;
    assign _370 = host_rec_we;
    assign _2090 = _370 & _1987;
    assign f_store_we = _2090 & _2091;
    assign _4944 = f_store_we ? _175 : _4943;
    assign _4946 = f_sweeping ? _4945 : _4944;
    assign _2087 = f_beat < _565;
    assign f_fetch_rd = f_in_fetch & _2087;
    assign _4949 = f_fetch_rd ? _4948 : _4946;
    assign _5009 = _5008[_4949];
    always @(posedge _379) begin
        if (_5019)
            _5020 <= _5009;
    end
    assign _5141 = { _5020,
                     _5028,
                     _5036,
                     _5044,
                     _5052,
                     _5060,
                     _5068,
                     _5076,
                     _5084,
                     _5092,
                     _5100,
                     _5108,
                     _5116,
                     _5124,
                     _5132,
                     _5140 };
    assign _371 = _5141;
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
    assign _5169 = _1069 + _5205;
    assign _5165 = _1069 == _2273;
    assign _5166 = ~ _5165;
    assign _5167 = _5163 & _5166;
    assign _5170 = _5167 ? _5169 : _1069;
    assign _5149 = _5148[2:2];
    assign _5150 = _1835 & _5149;
    assign _5172 = _5150 ? _1817 : _5170;
    assign _5174 = _2065 ? _1817 : _5172;
    assign _372 = _5174;
    always @(posedge _379) begin
        if (_377)
            _1069 <= _1817;
        else
            _1069 <= _372;
    end
    assign _5186 = _1066 + _5205;
    assign _5182 = _1066 == _2273;
    assign _5183 = ~ _5182;
    assign _5161 = 9'b111111111;
    assign _5162 = _5154 == _5161;
    assign _5159 = 6'b111111;
    assign _5158 = _5154[5:0];
    assign _5160 = _5158 == _5159;
    assign _5153 = 9'b000000000;
    assign _5175 = 9'b000000001;
    assign _5176 = _5154 + _5175;
    assign _5178 = _2065 ? _5153 : _5176;
    assign _373 = _5178;
    always @(posedge _379) begin
        if (_377)
            _5154 <= _5153;
        else
            _5154 <= _373;
    end
    assign _5155 = _5154[2:0];
    assign _5157 = _5155 == _2032;
    assign _5151 = _1384[63:62];
    always @* begin
        case (_5151)
        0:
            _5163 <= vdd;
        1:
            _5163 <= _5157;
        2:
            _5163 <= _5160;
        default:
            _5163 <= _5162;
        endcase
    end
    assign _5184 = _5163 & _5183;
    assign _5187 = _5184 ? _5186 : _1066;
    assign _5179 = _5148[1:1];
    assign _5180 = _1835 & _5179;
    assign _5189 = _5180 ? _1817 : _5187;
    assign _5191 = _2065 ? _1817 : _5189;
    assign _374 = _5191;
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
    assign _5193 = _1007 == _2321;
    assign _5195 = _5193 ? _417 : _1048;
    assign _5192 = _1007 == _2320;
    assign _5196 = _5192 ? f_changed_all : _5195;
    assign _5198 = _2065 ? _417 : _5196;
    assign _375 = _5198;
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
            _5146 <= _5142;
        1:
            _5146 <= _5143;
        2:
            _5146 <= _5144;
        default:
            _5146 <= _5145;
        endcase
    end
    assign _5148 = _1015 ? _5147 : _5146;
    assign _5199 = _5148[0:0];
    assign _1014 = f_beat == _565;
    assign f_in_fetch = _1007 == _2320;
    assign _1015 = f_in_fetch & _1014;
    assign _1835 = _1015 | _1834;
    assign _5200 = _1835 & _5199;
    assign _5209 = _5200 ? _1817 : _5207;
    assign _5211 = _2065 ? _1817 : _5209;
    assign _382 = _5211;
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
    assign _5217 = f_viol_now ? _5216 : f_beat;
    assign _5220 = _1834 ? _5219 : _5217;
    assign _5213 = _1007 == _2321;
    assign _5221 = _5213 ? _5220 : f_beat;
    assign _5212 = _1007 == _2320;
    assign _5224 = _5212 ? _5223 : _5221;
    assign _5226 = _2065 ? _562 : _5224;
    assign _383 = _5226;
    always @(posedge _379) begin
        if (_377)
            f_beat <= _562;
        else
            f_beat <= _383;
    end
    assign _5229 = f_beat == _565;
    assign _5230 = _5229 ? _371 : _1020;
    assign _5227 = _1007 == _2320;
    assign _5231 = _5227 ? _5230 : _1020;
    assign _384 = _5231;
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
    assign _5250 = _1834 ? _5249 : _5247;
    assign _5235 = _1007 == _2236;
    assign _5237 = _5235 ? _2964 : _1007;
    assign _5233 = _1007 == _2321;
    assign _5251 = _5233 ? _5250 : _5237;
    assign _5232 = _1007 == _2320;
    assign _5254 = _5232 ? _5253 : _5251;
    assign _386 = host_stop;
    assign _5256 = _386 ? _2964 : _5254;
    assign _5258 = _2065 ? _2320 : _5256;
    assign _387 = _5258;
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
    assign _5260 = _3123 ? _1972 : f_sweeping;
    assign _5270 = f_sweeping ? _5269 : _5260;
    assign _390 = _5270;
    always @(posedge _379) begin
        if (_377)
            f_sweeping <= _1970;
        else
            f_sweeping <= _390;
    end
    assign _5283 = f_sweeping ? _5282 : _5276;
    assign _391 = _5283;
    always @(posedge _379) begin
        if (_377)
            f_image_valid <= _1970;
        else
            f_image_valid <= _391;
    end
    assign _393 = host_start;
    assign _2064 = _393 & f_image_valid;
    assign _2065 = _2064 & _2010;
    assign _5307 = _2065 ? _417 : _5305;
    assign _394 = _5307;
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
    assign _5309 = _3117 & _5308;
    assign pins_out = _5309;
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
