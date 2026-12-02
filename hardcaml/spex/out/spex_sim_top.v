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
    host_spec_locs_we,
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
    input host_spec_locs_we;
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

    wire [23:0] _410;
    wire [7:0] _419;
    wire [7:0] _439;
    wire [7:0] _438;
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
    wire [3:0] _422;
    wire [3:0] _414;
    wire [3:0] _3;
    reg [3:0] _423;
    reg [7:0] _440;
    wire [7:0] _441;
    wire [7:0] _4;
    reg [7:0] _420;
    wire [2:0] _564;
    wire [2:0] _594;
    wire [2:0] _595;
    wire [2:0] _567;
    wire [2:0] _566;
    wire [2:0] _568;
    wire [2:0] _569;
    wire [2:0] _596;
    wire [2:0] _598;
    wire [2:0] _600;
    wire [2:0] _7;
    reg [2:0] _565;
    wire [7:0] _779;
    wire [2:0] _750;
    wire [2:0] _724;
    wire [2:0] _725;
    wire [2:0] _751;
    wire [2:0] _753;
    wire [2:0] _755;
    wire [2:0] _8;
    reg [2:0] _721;
    wire [7:0] _767;
    wire [15:0] _780;
    wire [7:0] _885;
    wire [7:0] _886;
    wire [7:0] _881;
    wire _882;
    wire _883;
    wire _874;
    wire _871;
    wire _872;
    wire _868;
    wire _865;
    wire _866;
    wire _867;
    wire _869;
    wire _873;
    wire _875;
    wire _864;
    wire _876;
    wire _877;
    wire _884;
    wire [7:0] _887;
    wire [7:0] _889;
    wire [7:0] _10;
    reg [7:0] _880;
    wire [7:0] _1000;
    wire _996;
    wire _997;
    wire _988;
    wire _985;
    wire _986;
    wire _982;
    wire _979;
    wire _980;
    wire _981;
    wire _983;
    wire _987;
    wire _989;
    wire _863;
    wire _977;
    wire _978;
    wire _990;
    wire _991;
    wire _998;
    wire [7:0] _1001;
    wire [7:0] _1003;
    wire [7:0] _11;
    reg [7:0] _994;
    wire [7:0] _1877;
    wire _1873;
    wire _1874;
    wire _1867;
    wire _1868;
    wire _1875;
    wire [7:0] _1878;
    wire [7:0] _1880;
    wire [7:0] _12;
    reg [7:0] _1871;
    wire [7:0] _1892;
    wire _1888;
    wire _1889;
    wire _1890;
    wire [7:0] _1893;
    wire [7:0] _1895;
    wire [7:0] _13;
    reg [7:0] _1886;
    wire [7:0] _1919;
    wire _1915;
    wire _1916;
    wire _1917;
    wire [7:0] _1920;
    wire _15;
    wire [7:0] _1922;
    wire [7:0] _16;
    reg [7:0] _1913;
    wire [39:0] _1923;
    wire _1972;
    wire _1974;
    wire _1936;
    wire _1970;
    wire _1975;
    wire _1977;
    wire _18;
    reg _1973;
    wire [1:0] _1986;
    wire [2:0] _2059;
    wire [2:0] _2061;
    wire [2:0] _23;
    reg [2:0] _2058;
    wire _2054;
    wire [2:0] _2044;
    wire [2:0] _2040;
    wire [2:0] _2041;
    wire [2:0] _2045;
    wire [2:0] _2036;
    wire [2:0] _2035;
    wire [2:0] _2037;
    wire [2:0] _2034;
    wire [2:0] _2038;
    wire [2:0] _2046;
    wire _2022;
    wire _2018;
    wire _2019;
    wire _2020;
    wire _2021;
    wire _2023;
    wire _2031;
    wire _2013;
    wire _2014;
    wire _2015;
    wire _2005;
    wire _2006;
    wire [1:0] _26;
    wire _2003;
    wire _2004;
    wire _2007;
    wire _2016;
    wire _1999;
    wire _1995;
    wire _2000;
    wire _1993;
    wire _28;
    wire _1992;
    wire _1994;
    wire _2001;
    wire _1990;
    wire _1987;
    wire _1991;
    wire _2002;
    wire _2017;
    wire _2032;
    wire [2:0] _2047;
    wire _2049;
    wire _2050;
    wire _2055;
    wire _2063;
    wire _30;
    wire _2065;
    wire _31;
    reg _2053;
    wire _1908;
    wire _1909;
    wire _1900;
    wire _1910;
    wire _2072;
    wire _2074;
    wire _33;
    reg _2070;
    wire _1883;
    wire _2079;
    wire _2081;
    wire _35;
    reg _2077;
    wire _2120;
    wire f_pkt_drop1;
    wire _37;
    wire _2144;
    wire f_pkt_drop0;
    wire _38;
    wire _2151;
    wire _2149;
    wire _1865;
    wire _1858;
    wire _1866;
    wire _975;
    wire _971;
    wire _976;
    wire _2146;
    wire _39;
    wire _2147;
    wire _2148;
    wire _2150;
    wire _2152;
    wire _2157;
    wire _2159;
    wire _40;
    reg _2155;
    wire _2163;
    wire _2164;
    wire _2169;
    wire _44;
    wire _2171;
    wire _2173;
    wire _45;
    reg _2167;
    wire _2202;
    wire _2204;
    wire _2200;
    wire _2206;
    wire _2207;
    wire _2208;
    wire _2175;
    wire _2209;
    wire _2211;
    wire _46;
    reg _2162;
    wire _2226;
    wire [4:0] _48;
    wire [5:0] _2219;
    wire _2220;
    wire _2221;
    wire _50;
    wire _2222;
    wire [4:0] _2214;
    wire [4:0] _2212;
    wire [4:0] _52;
    wire _2213;
    wire [4:0] _2215;
    wire [5:0] _2216;
    wire _2217;
    wire _2218;
    wire _2223;
    wire _2227;
    wire _2228;
    wire _2229;
    wire _2331;
    wire _2330;
    wire _2332;
    wire [31:0] _2329;
    wire _2323;
    wire _2321;
    wire _2319;
    wire _55;
    wire _2318;
    wire _2320;
    wire _2322;
    wire f_host_cov_we;
    wire _2325;
    wire [11:0] _2312;
    wire _2309;
    wire _2310;
    wire [11:0] _2311;
    wire _2313;
    wire [11:0] _2314;
    wire [11:0] _2315;
    wire [11:0] _2301;
    wire [11:0] _2262;
    wire [11:0] _2259;
    wire [12:0] _2256;
    wire [9:0] _2253;
    wire [12:0] _2254;
    wire [12:0] _2255;
    reg [2:0] _2230;
    wire [2:0] _56;
    reg [2:0] _2250;
    wire [12:0] _2251;
    wire [12:0] _2236;
    wire [12:0] _2235;
    wire [15:0] _2231;
    wire _2234;
    wire [12:0] _2237;
    wire [12:0] _57;
    reg [12:0] _2246;
    wire _2252;
    wire [12:0] _2257;
    wire [12:0] _2243;
    wire _2258;
    wire [11:0] _2261;
    wire [15:0] _2238;
    wire _2239;
    wire _58;
    reg _2242;
    wire [11:0] _2263;
    wire [11:0] _59;
    reg [11:0] _2302;
    wire [11:0] _2266;
    reg [1:0] _2232;
    reg [15:0] _2233;
    wire [15:0] _2264;
    wire _2265;
    wire [11:0] _2268;
    wire [11:0] _60;
    reg [11:0] _2299;
    wire _2303;
    wire _2304;
    wire [11:0] _2305;
    wire [11:0] _2296;
    wire _2306;
    wire [11:0] _2307;
    wire _2295;
    wire [11:0] _2308;
    wire [7:0] _2291;
    wire [1:0] _2286;
    wire [1:0] _2285;
    wire _2270;
    wire _2269;
    wire _2271;
    wire _61;
    reg _2284;
    wire [1:0] _2287;
    wire [6:0] _2281;
    wire [8:0] _2288;
    wire [7:0] _2279;
    wire [8:0] _2280;
    wire [8:0] _2289;
    wire _2290;
    wire [7:0] _2293;
    wire [31:0] _2316;
    wire [31:0] _63;
    wire [31:0] _2317;
    reg [31:0] _2326[0:255];
    wire [7:0] _64;
    reg [7:0] _2277;
    wire [7:0] _1904;
    wire [7:0] _65;
    reg [7:0] _1907;
    wire [7:0] _67;
    wire [7:0] _2274;
    wire _2272;
    wire _69;
    wire _1896;
    wire _2273;
    wire _70;
    reg _1899;
    wire _71;
    reg _1998;
    wire [7:0] _2278;
    wire [31:0] _2327;
    reg [31:0] _2333;
    wire [31:0] _72;
    wire _2334;
    wire _2335;
    wire [31:0] _2337;
    wire _2711;
    wire _2712;
    wire [47:0] _2709;
    reg [47:0] _2713;
    wire _2705;
    wire _2706;
    reg [47:0] _2707;
    wire _2699;
    wire _2700;
    reg [47:0] _2701;
    wire _2693;
    wire _2694;
    reg [47:0] _2695;
    wire _2687;
    wire _2688;
    reg [47:0] _2689;
    wire _2681;
    wire _2682;
    reg [47:0] _2683;
    wire _2675;
    wire _2676;
    reg [47:0] _2677;
    wire [2:0] _2344;
    wire [2:0] _2345;
    wire [2:0] _75;
    reg [2:0] _2342;
    wire _2669;
    wire _2670;
    wire [2:0] _2636;
    wire [28:0] _2353;
    wire [28:0] _2352;
    wire [28:0] _2355;
    wire [28:0] _2356;
    wire [2:0] _2349;
    wire _2351;
    wire [28:0] _2357;
    wire [28:0] _76;
    reg [28:0] ts_hi_m1;
    wire [28:0] _2634;
    wire [2:0] _2375;
    wire _2371;
    wire _2372;
    wire _2369;
    wire _2373;
    wire [2:0] _2376;
    wire _2366;
    wire _2367;
    wire _2364;
    wire _2363;
    wire _2365;
    wire _2368;
    wire [2:0] _2378;
    wire _2359;
    wire [2:0] _2379;
    wire [2:0] _77;
    reg [2:0] _2362;
    wire _2625;
    wire [2:0] _2627;
    wire [2:0] _2396;
    wire _2392;
    wire _2393;
    wire _2390;
    wire _2394;
    wire [2:0] _2397;
    wire _2387;
    wire _2388;
    wire _2385;
    wire _2384;
    wire _2386;
    wire _2389;
    wire [2:0] _2399;
    wire _2380;
    wire [2:0] _2400;
    wire [2:0] _78;
    reg [2:0] _2383;
    wire _2622;
    wire [2:0] _2624;
    wire [2:0] _2628;
    wire [2:0] _2417;
    wire _2413;
    wire _2414;
    wire _2411;
    wire _2415;
    wire [2:0] _2418;
    wire _2408;
    wire _2409;
    wire _2406;
    wire _2405;
    wire _2407;
    wire _2410;
    wire [2:0] _2420;
    wire _2401;
    wire [2:0] _2421;
    wire [2:0] _79;
    reg [2:0] _2404;
    wire _2618;
    wire [2:0] _2620;
    wire [2:0] _2438;
    wire _2434;
    wire _2435;
    wire _2432;
    wire _2436;
    wire [2:0] _2439;
    wire _2429;
    wire _2430;
    wire _2427;
    wire _2426;
    wire _2428;
    wire _2431;
    wire [2:0] _2441;
    wire _2422;
    wire [2:0] _2442;
    wire [2:0] _80;
    reg [2:0] _2425;
    wire _2615;
    wire [2:0] _2617;
    wire [2:0] _2621;
    wire [2:0] _2629;
    wire [2:0] _2459;
    wire _2455;
    wire _2456;
    wire _2453;
    wire _2457;
    wire [2:0] _2460;
    wire _2450;
    wire _2451;
    wire _2448;
    wire _2447;
    wire _2449;
    wire _2452;
    wire [2:0] _2462;
    wire _2443;
    wire [2:0] _2463;
    wire [2:0] _81;
    reg [2:0] _2446;
    wire _2610;
    wire [2:0] _2612;
    wire [2:0] _2480;
    wire _2476;
    wire _2477;
    wire _2474;
    wire _2478;
    wire [2:0] _2481;
    wire _2471;
    wire _2472;
    wire _2469;
    wire _2468;
    wire _2470;
    wire _2473;
    wire [2:0] _2483;
    wire _2464;
    wire [2:0] _2484;
    wire [2:0] _82;
    reg [2:0] _2467;
    wire _2607;
    wire [2:0] _2609;
    wire [2:0] _2613;
    wire [2:0] _2501;
    wire _2497;
    wire _2498;
    wire _2495;
    wire _2499;
    wire [2:0] _2502;
    wire _2492;
    wire _2493;
    wire _2490;
    wire _2489;
    wire _2491;
    wire _2494;
    wire [2:0] _2504;
    wire _2485;
    wire [2:0] _2505;
    wire [2:0] _83;
    reg [2:0] _2488;
    wire _2603;
    wire [2:0] _2605;
    wire [2:0] _2522;
    wire _2518;
    wire _2519;
    wire _2516;
    wire _2520;
    wire [2:0] _2523;
    wire _2513;
    wire _2514;
    wire _2511;
    wire _2510;
    wire _2512;
    wire _2515;
    wire [2:0] _2525;
    wire _2506;
    wire [2:0] _2526;
    wire [2:0] _84;
    reg [2:0] _2509;
    wire _2600;
    wire [2:0] _2602;
    wire [2:0] _2606;
    wire [2:0] _2614;
    wire [2:0] _2630;
    wire _2595;
    wire _2594;
    wire _2596;
    wire _2592;
    wire _2591;
    wire _2593;
    wire _2597;
    wire _2588;
    wire _2587;
    wire _2589;
    wire _2585;
    wire _2584;
    wire _2586;
    wire _2590;
    wire _2598;
    wire [2:0] _2631;
    wire _2573;
    wire _2572;
    wire _2574;
    wire [2:0] _2576;
    wire _2568;
    wire _2567;
    wire _2569;
    wire [2:0] _2571;
    wire _2577;
    wire [2:0] _2578;
    wire _2561;
    wire _2560;
    wire _2562;
    wire [2:0] _2564;
    wire _2556;
    wire _2555;
    wire _2557;
    wire [2:0] _2559;
    wire _2565;
    wire [2:0] _2566;
    wire _2579;
    wire [2:0] _2580;
    wire _2547;
    wire _2546;
    wire _2548;
    wire [2:0] _2550;
    wire _2542;
    wire _2541;
    wire _2543;
    wire [2:0] _2545;
    wire _2551;
    wire [2:0] _2552;
    wire _2535;
    wire _2534;
    wire _2536;
    wire [2:0] _2538;
    wire _2530;
    wire _2529;
    wire _2531;
    wire [2:0] _2533;
    wire _2539;
    wire [2:0] _2540;
    wire _2553;
    wire [2:0] _2554;
    wire _2581;
    wire [2:0] _2582;
    wire [2:0] _2583;
    wire [2:0] _2632;
    wire [2:0] _2527;
    wire _2633;
    wire [28:0] _2635;
    wire [31:0] _2637;
    wire [47:0] _2641;
    reg [47:0] _2644;
    wire [47:0] _85;
    reg [47:0] _2671;
    wire [2:0] _2664;
    wire [3:0] _2653;
    wire [3:0] _2654;
    wire [3:0] _2652;
    wire [3:0] _2655;
    wire [3:0] _1881;
    wire _1882;
    wire _2338;
    reg _2647;
    wire _86;
    wire _2339;
    wire _2650;
    wire [3:0] _2656;
    reg [3:0] _2659;
    wire [3:0] _87;
    wire _2225;
    wire _2648;
    wire _89;
    wire _2649;
    wire [2:0] _2665;
    wire [2:0] _90;
    reg [2:0] _2662;
    reg [47:0] _2714;
    wire [4:0] _2921;
    wire _2922;
    wire _2923;
    reg [7:0] _2924;
    wire [4:0] _2915;
    wire _2916;
    wire _2917;
    reg [7:0] _2918;
    wire [4:0] _2909;
    wire _2910;
    wire _2911;
    reg [7:0] _2912;
    wire [4:0] _2903;
    wire _2904;
    wire _2905;
    reg [7:0] _2906;
    wire [4:0] _2897;
    wire _2898;
    wire _2899;
    reg [7:0] _2900;
    wire [4:0] _2891;
    wire _2892;
    wire _2893;
    reg [7:0] _2894;
    wire [4:0] _2885;
    wire _2886;
    wire _2887;
    reg [7:0] _2888;
    wire [4:0] _2879;
    wire _2880;
    wire _2881;
    reg [7:0] _2882;
    wire [4:0] _2873;
    wire _2874;
    wire _2875;
    reg [7:0] _2876;
    wire [4:0] _2867;
    wire _2868;
    wire _2869;
    reg [7:0] _2870;
    wire [4:0] _2861;
    wire _2862;
    wire _2863;
    reg [7:0] _2864;
    wire [4:0] _2855;
    wire _2856;
    wire _2857;
    reg [7:0] _2858;
    wire [4:0] _2849;
    wire _2850;
    wire _2851;
    reg [7:0] _2852;
    wire [4:0] _2843;
    wire _2844;
    wire _2845;
    reg [7:0] _2846;
    wire [4:0] _2837;
    wire _2838;
    wire _2839;
    reg [7:0] _2840;
    wire [4:0] _2831;
    wire _2832;
    wire _2833;
    reg [7:0] _2834;
    wire [4:0] _2825;
    wire _2826;
    wire _2827;
    reg [7:0] _2828;
    wire [4:0] _2819;
    wire _2820;
    wire _2821;
    reg [7:0] _2822;
    wire [4:0] _2813;
    wire _2814;
    wire _2815;
    reg [7:0] _2816;
    wire [4:0] _2807;
    wire _2808;
    wire _2809;
    reg [7:0] _2810;
    wire [4:0] _2801;
    wire _2802;
    wire _2803;
    reg [7:0] _2804;
    wire [4:0] _2795;
    wire _2796;
    wire _2797;
    reg [7:0] _2798;
    wire [4:0] _2789;
    wire _2790;
    wire _2791;
    reg [7:0] _2792;
    wire [4:0] _2783;
    wire _2784;
    wire _2785;
    reg [7:0] _2786;
    wire [4:0] _2777;
    wire _2778;
    wire _2779;
    reg [7:0] _2780;
    wire [4:0] _2771;
    wire _2772;
    wire _2773;
    reg [7:0] _2774;
    wire [4:0] _2765;
    wire _2766;
    wire _2767;
    reg [7:0] _2768;
    wire [4:0] _2759;
    wire _2760;
    wire _2761;
    reg [7:0] _2762;
    wire [4:0] _2753;
    wire _2754;
    wire _2755;
    reg [7:0] _2756;
    wire [4:0] _2747;
    wire _2748;
    wire _2749;
    reg [7:0] _2750;
    wire _2742;
    wire _2743;
    reg [7:0] _2744;
    wire [4:0] _2723;
    wire [4:0] _2724;
    wire [4:0] _93;
    reg [4:0] _2721;
    wire _2736;
    wire _2737;
    reg [7:0] _2738;
    wire [4:0] _2731;
    wire [4:0] _2732;
    wire [4:0] _94;
    reg [4:0] _2729;
    reg [7:0] _2925;
    wire [31:0] _2926;
    wire [31:0] _2927;
    wire [31:0] _98;
    reg [31:0] ts_reg;
    wire [1:0] _2929;
    wire [1:0] _2638;
    wire [1:0] _2640;
    reg [1:0] _2930;
    reg _2933;
    reg [1:0] _2936;
    reg _2939;
    wire _2940;
    wire _2941;
    wire _2942;
    wire [7:0] _3083;
    wire [7:0] _3084;
    wire [7:0] _2964;
    wire [7:0] _2962;
    wire [7:0] _2961;
    wire [7:0] _2960;
    wire [7:0] _2959;
    reg [7:0] _2963;
    wire [7:0] _2965;
    wire [7:0] _2966;
    wire [7:0] _2957;
    wire [7:0] _2958;
    wire [7:0] _2967;
    wire [7:0] _3001;
    wire [7:0] _3002;
    wire [7:0] _3004;
    wire [7:0] _3006;
    wire [7:0] _108;
    reg [7:0] f_poe;
    wire [7:0] _3085;
    wire [7:0] _111;
    wire [7:0] _5243;
    wire _3080;
    wire _3079;
    wire _3077;
    wire _3078;
    wire _3076;
    wire _3075;
    wire _3074;
    wire [2:0] _3073;
    reg _3081;
    wire _3071;
    wire _3070;
    wire _3068;
    wire _3069;
    wire _3067;
    wire _3066;
    wire _3065;
    wire [2:0] _3064;
    reg _3072;
    wire _3062;
    wire _3061;
    wire _3059;
    wire _3060;
    wire _3058;
    wire _3057;
    wire _3056;
    wire [2:0] _3055;
    reg _3063;
    wire _3053;
    wire _3052;
    wire _3050;
    wire _3051;
    wire _3049;
    wire _3048;
    wire _3047;
    wire [2:0] _3046;
    reg _3054;
    wire _3044;
    wire _3043;
    wire _3041;
    wire _3042;
    wire _3040;
    wire _3039;
    wire _3038;
    wire [2:0] _3037;
    reg _3045;
    wire _3035;
    wire _3034;
    wire _3032;
    wire _3033;
    wire _3031;
    wire _3030;
    wire _3029;
    wire [2:0] _3028;
    reg _3036;
    wire _3026;
    wire _3025;
    wire _3023;
    wire _3024;
    wire _3022;
    wire _3021;
    wire _3020;
    wire [2:0] _3019;
    reg _3027;
    wire _3017;
    wire _3016;
    wire _3014;
    wire _3015;
    wire _3013;
    wire _3012;
    wire [2:0] _5235;
    wire _5232;
    wire [1:0] _5233;
    wire [3:0] _5234;
    wire [6:0] _5236;
    wire [7:0] _5237;
    wire [7:0] _5238;
    wire _2998;
    wire _2997;
    wire _2996;
    wire _2994;
    wire _2995;
    wire _2992;
    wire _2993;
    wire _2989;
    wire _2990;
    wire _2991;
    wire _2986;
    wire _2987;
    wire _2988;
    wire _2983;
    wire _2982;
    wire _2984;
    wire _2981;
    wire _2985;
    wire [7:0] _2999;
    wire _2968;
    wire _2974;
    wire [7:0] _3000;
    wire [7:0] _5230;
    wire [7:0] _5226;
    wire [7:0] _5224;
    wire [7:0] _5223;
    wire [7:0] _5222;
    wire [7:0] _5221;
    reg [7:0] _5225;
    wire [7:0] _5227;
    wire [7:0] _5228;
    wire [7:0] _2955;
    wire [7:0] _2953;
    wire [7:0] _2952;
    wire [7:0] _2951;
    wire [7:0] _2950;
    reg [7:0] _2954;
    wire [7:0] _2956;
    wire [7:0] _5219;
    wire [7:0] _5220;
    wire [7:0] _5229;
    wire [7:0] _5231;
    wire [7:0] _5239;
    wire _2944;
    wire _2945;
    wire _2946;
    wire [7:0] _5240;
    wire [6:0] _2010;
    wire _2011;
    wire [6:0] _2008;
    wire _2009;
    wire _2012;
    wire [31:0] _113;
    wire [31:0] _5212;
    wire [31:0] _3200;
    wire [30:0] _3198;
    wire [31:0] _3199;
    wire [31:0] _3201;
    wire [30:0] _3195;
    wire [31:0] _3196;
    wire [30:0] _3188;
    wire [31:0] _3189;
    wire [31:0] _3191;
    wire [30:0] _3185;
    wire [31:0] _3186;
    wire [30:0] _3178;
    wire [31:0] _3179;
    wire [31:0] _3181;
    wire [30:0] _3175;
    wire [31:0] _3176;
    wire [30:0] _3168;
    wire [31:0] _3169;
    wire [31:0] _3171;
    wire [30:0] _3165;
    wire [31:0] _3166;
    wire [30:0] _3158;
    wire [31:0] _3159;
    wire [31:0] _3161;
    wire [30:0] _3155;
    wire [31:0] _3156;
    wire [30:0] _3148;
    wire [31:0] _3149;
    wire [31:0] _3151;
    wire [30:0] _3145;
    wire [31:0] _3146;
    wire [30:0] _3138;
    wire [31:0] _3139;
    wire [31:0] _3141;
    wire [30:0] _3135;
    wire [31:0] _3136;
    wire [30:0] _3128;
    wire [31:0] _3129;
    wire [31:0] _3131;
    wire [30:0] _3125;
    wire [31:0] _3126;
    wire [7:0] _3119;
    wire [7:0] _3118;
    wire [7:0] _3117;
    wire [7:0] _3116;
    wire [7:0] _3115;
    wire [7:0] _3114;
    wire [7:0] _3113;
    wire [7:0] _3112;
    wire [7:0] _3111;
    wire [7:0] _3110;
    wire [7:0] _3109;
    wire [7:0] _3108;
    wire [7:0] _3107;
    wire [7:0] _3106;
    wire [7:0] _3105;
    wire [7:0] _3104;
    wire [12:0] _3101;
    wire [12:0] _3102;
    wire [3:0] _3103;
    reg [7:0] _3120;
    wire [23:0] _3100;
    wire [31:0] _3121;
    wire _3098;
    wire _3099;
    wire [31:0] _3203;
    wire [31:0] _3093;
    wire [31:0] _3204;
    wire [31:0] _114;
    reg [31:0] _3091;
    wire [31:0] _3122;
    wire _3123;
    wire [31:0] _3132;
    wire _3133;
    wire [31:0] _3142;
    wire _3143;
    wire [31:0] _3152;
    wire _3153;
    wire [31:0] _3162;
    wire _3163;
    wire [31:0] _3172;
    wire _3173;
    wire [31:0] _3182;
    wire _3183;
    wire [31:0] _3192;
    wire _3193;
    wire [31:0] _3202;
    wire [31:0] _5213;
    wire f_sw_match;
    wire _5215;
    wire _5217;
    wire _5206;
    wire _5207;
    wire _5209;
    wire _5211;
    wire f_sw_last;
    wire _5202;
    wire _116;
    wire _5196;
    wire _5197;
    wire _5198;
    wire _5199;
    wire _5204;
    wire _3087;
    wire [1:0] _5188;
    wire [1:0] _5184;
    wire [1:0] _2201;
    wire _5175;
    wire [1:0] _5177;
    wire _5174;
    wire [1:0] _5179;
    wire _5173;
    wire [1:0] _5181;
    wire [1:0] _5182;
    wire [7:0] _1831;
    wire _1833;
    wire _1824;
    wire [15:0] _1819;
    wire _1820;
    wire _1821;
    wire _1818;
    wire _1822;
    wire _1825;
    wire [3:0] _1815;
    wire _1817;
    wire _1826;
    wire _1813;
    wire _1809;
    wire _1810;
    wire _1807;
    wire _1811;
    wire _1814;
    wire _1805;
    reg [2:0] _1799;
    wire [15:0] _1800;
    wire _1801;
    wire _1795;
    wire _1802;
    wire _1793;
    wire _1803;
    wire _1806;
    wire [1:0] _1792;
    reg _1827;
    wire _1791;
    wire _1828;
    wire _1788;
    wire [3:0] _1786;
    reg _1787;
    wire _1789;
    wire [15:0] _1781;
    wire _1783;
    wire [16:0] _1776;
    wire [15:0] _1772;
    wire [16:0] _1773;
    wire [16:0] _1774;
    reg [16:0] _1777;
    wire _1778;
    wire _1779;
    wire [15:0] _1768;
    wire _1770;
    wire _1752;
    wire [2:0] _1754;
    wire _1749;
    wire [2:0] _1751;
    wire _1755;
    wire [2:0] _1756;
    wire _1744;
    wire [2:0] _1746;
    wire _1741;
    wire [2:0] _1743;
    wire _1747;
    wire [2:0] _1748;
    wire _1757;
    wire [2:0] _1758;
    wire _1734;
    wire [2:0] _1736;
    wire _1731;
    wire [2:0] _1733;
    wire _1737;
    wire [2:0] _1738;
    wire _1726;
    wire [2:0] _1728;
    wire [7:0] _1722;
    wire _1723;
    wire [2:0] _1725;
    wire _1729;
    wire [2:0] _1730;
    wire _1739;
    wire [2:0] _1740;
    wire _1759;
    wire [2:0] _1760;
    wire [13:0] _1721;
    wire [16:0] _1761;
    wire [111:0] _1718;
    wire [15:0] _1719;
    wire [16:0] _1720;
    wire [16:0] _1762;
    reg [16:0] _1765;
    wire [16:0] _1717;
    wire _1766;
    wire _1767;
    wire _1771;
    wire _1780;
    wire [1:0] _1713;
    reg [15:0] _1714;
    wire _1716;
    wire _1784;
    wire [7:0] _1707;
    wire _1709;
    wire _1710;
    wire _1706;
    wire _1711;
    wire [7:0] _1700;
    wire [7:0] _1698;
    wire [7:0] _1699;
    wire [7:0] _1701;
    wire _1703;
    wire _1704;
    wire _1712;
    wire _1785;
    wire _1790;
    wire _1829;
    wire _1830;
    wire _1834;
    wire f_fire3;
    wire [7:0] _1382;
    wire _1384;
    wire _1370;
    wire _1366;
    wire _1367;
    wire _1364;
    wire _1368;
    wire _1371;
    wire [3:0] _1361;
    wire _1363;
    wire _1372;
    wire _1359;
    wire _1355;
    wire _1356;
    wire _1353;
    wire _1357;
    wire _1360;
    wire _1351;
    reg [2:0] _1345;
    wire [15:0] _1346;
    wire _1347;
    wire _1341;
    wire _1348;
    wire _1339;
    wire _1349;
    wire _1352;
    wire [1:0] _1338;
    reg _1373;
    wire _1337;
    wire _1374;
    wire _1329;
    wire [3:0] _1305;
    reg _1328;
    wire _1330;
    wire [15:0] _1300;
    wire _1302;
    wire [15:0] _1291;
    wire [16:0] _1292;
    wire [16:0] _1293;
    reg [16:0] _1296;
    wire _1297;
    wire _1298;
    wire [15:0] _1287;
    wire _1289;
    wire _1253;
    wire [2:0] _1273;
    wire _1232;
    wire [2:0] _1252;
    wire _1274;
    wire [2:0] _1275;
    wire _1209;
    wire [2:0] _1229;
    wire _1188;
    wire [2:0] _1208;
    wire _1230;
    wire [2:0] _1231;
    wire _1276;
    wire [2:0] _1277;
    wire _1163;
    wire [2:0] _1183;
    wire _1142;
    wire [2:0] _1162;
    wire _1184;
    wire [2:0] _1185;
    wire _1119;
    wire [2:0] _1139;
    wire [7:0] _1097;
    wire _1098;
    wire [2:0] _1118;
    wire _1140;
    wire [2:0] _1141;
    wire _1186;
    wire [2:0] _1187;
    wire _1278;
    wire [2:0] _1279;
    wire [16:0] _1280;
    wire [111:0] _1093;
    wire [15:0] _1094;
    wire [16:0] _1095;
    wire [16:0] _1281;
    reg [16:0] _1284;
    wire [16:0] _1075;
    wire _1285;
    wire _1286;
    wire _1290;
    wire _1299;
    wire [1:0] _1062;
    reg [15:0] _1072;
    wire _1074;
    wire _1303;
    wire [7:0] _1056;
    wire _1058;
    wire _1059;
    wire _1047;
    wire _1060;
    wire [7:0] _1040;
    wire [7:0] _1038;
    wire [7:0] _1039;
    wire [7:0] _1041;
    wire _1043;
    wire [127:0] _1021;
    wire [2:0] _5158;
    wire [2:0] _5154;
    wire _5149;
    wire [2:0] _5151;
    wire [7:0] _2192;
    wire _2194;
    wire _2195;
    wire _2190;
    wire _2191;
    wire f_unexp_now;
    wire _3208;
    wire _3209;
    wire _3211;
    wire _3212;
    wire _3207;
    wire _3205;
    wire _3213;
    wire _117;
    reg _2187;
    wire _2188;
    wire [15:0] _5140;
    wire [15:0] _5141;
    wire _5137;
    wire _5138;
    wire _5139;
    wire [15:0] _5142;
    wire [2:0] _5082;
    wire [2:0] _5080;
    wire [2:0] _5079;
    wire [2:0] _5078;
    wire [2:0] _5077;
    wire [7:0] _1692;
    wire _1694;
    wire _1685;
    wire _1681;
    wire _1682;
    wire _1679;
    wire _1683;
    wire _1686;
    wire [3:0] _1676;
    wire _1678;
    wire _1687;
    wire _1674;
    wire _1670;
    wire _1671;
    wire _1668;
    wire _1672;
    wire _1675;
    wire _1666;
    reg [2:0] _1660;
    wire [15:0] _1661;
    wire _1662;
    wire _1656;
    wire _1663;
    wire _1654;
    wire _1664;
    wire _1667;
    wire [1:0] _1653;
    reg _1688;
    wire _1652;
    wire _1689;
    wire _1649;
    wire [3:0] _1647;
    reg _1648;
    wire _1650;
    wire [15:0] _1642;
    wire _1644;
    wire [15:0] _1633;
    wire [16:0] _1634;
    wire [16:0] _1635;
    reg [16:0] _1638;
    wire _1639;
    wire _1640;
    wire [15:0] _1629;
    wire _1631;
    wire _1613;
    wire [2:0] _1615;
    wire _1610;
    wire [2:0] _1612;
    wire _1616;
    wire [2:0] _1617;
    wire _1605;
    wire [2:0] _1607;
    wire _1602;
    wire [2:0] _1604;
    wire _1608;
    wire [2:0] _1609;
    wire _1618;
    wire [2:0] _1619;
    wire _1595;
    wire [2:0] _1597;
    wire _1592;
    wire [2:0] _1594;
    wire _1598;
    wire [2:0] _1599;
    wire _1587;
    wire [2:0] _1589;
    wire [7:0] _1583;
    wire _1584;
    wire [2:0] _1586;
    wire _1590;
    wire [2:0] _1591;
    wire _1600;
    wire [2:0] _1601;
    wire _1620;
    wire [2:0] _1621;
    wire [16:0] _1622;
    wire [111:0] _1579;
    wire [15:0] _1580;
    wire [16:0] _1581;
    wire [16:0] _1623;
    reg [16:0] _1626;
    wire [16:0] _1578;
    wire _1627;
    wire _1628;
    wire _1632;
    wire _1641;
    wire [1:0] _1574;
    reg [15:0] _1575;
    wire _1577;
    wire _1645;
    wire [7:0] _1568;
    wire _1570;
    wire _1571;
    wire _1567;
    wire _1572;
    wire [7:0] _1561;
    wire [7:0] _1559;
    wire [7:0] _1560;
    wire [7:0] _1562;
    wire _1564;
    wire _1565;
    wire _1573;
    wire _1646;
    wire _1651;
    wire _1690;
    wire _1691;
    wire _1695;
    wire f_fire2;
    wire [1:0] _1840;
    wire _1417;
    wire [7:0] f_chgmask3;
    wire f_valid3;
    wire [7:0] _1407;
    wire [7:0] f_chgmask2;
    wire f_valid2;
    wire [7:0] _1401;
    wire [7:0] _1395;
    wire [7:0] f_chgmask0;
    wire [7:0] _1389;
    wire [7:0] f_watch;
    wire [7:0] _1390;
    wire [7:0] _1396;
    wire [7:0] _1402;
    wire [7:0] f_relevant;
    wire [7:0] _1409;
    wire _1411;
    wire _1412;
    wire f_amb_now;
    wire _1414;
    wire _1418;
    wire [7:0] _1380;
    wire [7:0] _3218;
    wire [7:0] _3219;
    wire _3215;
    wire [7:0] _3217;
    wire _3214;
    wire [7:0] _3220;
    wire [7:0] _3222;
    wire [7:0] _118;
    reg [7:0] _1379;
    wire [7:0] f_multi_eff;
    wire [7:0] _1553;
    wire _1555;
    wire _1546;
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
    reg [2:0] _1521;
    wire [15:0] _1522;
    wire _1523;
    wire _1517;
    wire _1524;
    wire _1515;
    wire _1525;
    wire _1528;
    wire [1:0] _1514;
    reg _1549;
    wire [1:0] _120;
    wire [1:0] _3223;
    wire [1:0] _121;
    reg [1:0] _1334;
    wire _1336;
    wire _1513;
    wire _1550;
    wire _1510;
    wire _3227;
    wire _3225;
    wire _3228;
    wire _3230;
    wire _3232;
    wire _122;
    reg _766;
    wire [15:0] _3239;
    wire [15:0] _3240;
    wire _3242;
    wire _3233;
    wire _3243;
    wire _3245;
    wire _3246;
    wire _3247;
    wire _3248;
    wire _3250;
    wire _3252;
    wire _123;
    reg _763;
    wire [15:0] _125;
    wire [15:0] _127;
    wire [15:0] _3290;
    wire [15:0] _3291;
    wire [15:0] _3292;
    wire _3294;
    wire _3265;
    wire _3266;
    wire _3268;
    wire _3269;
    wire _3270;
    wire _3271;
    wire _3273;
    wire _128;
    reg g_crc_bad;
    wire _3267;
    wire _3284;
    wire [5:0] _3282;
    wire _3283;
    wire _3285;
    wire _3286;
    wire _3287;
    wire _3288;
    wire _3289;
    wire _3277;
    wire _3275;
    wire _3274;
    wire _3276;
    wire _3278;
    wire _129;
    reg g_resid_chk;
    wire _3295;
    wire _3297;
    wire _3299;
    wire _130;
    reg _760;
    wire _3303;
    wire _3301;
    wire _3304;
    wire _3306;
    wire _3308;
    wire _131;
    reg _778;
    wire [15:0] _3315;
    wire [15:0] _3316;
    wire _3318;
    wire _3309;
    wire _3319;
    wire _3321;
    wire _3322;
    wire _3323;
    wire _3324;
    wire _3326;
    wire _3328;
    wire _132;
    reg _775;
    wire [15:0] _134;
    wire [15:0] _136;
    wire [15:0] _3366;
    wire [15:0] _3367;
    wire [15:0] _3368;
    wire _3370;
    wire _3341;
    wire _3342;
    wire _3344;
    wire _3345;
    wire _3346;
    wire _3347;
    wire _3349;
    wire _137;
    reg g_crc_bad_0;
    wire _3343;
    wire _3360;
    wire _3359;
    wire _3361;
    wire _3362;
    wire _3363;
    wire _3364;
    wire _3365;
    wire _3353;
    wire _3351;
    wire _3350;
    wire _3352;
    wire _3354;
    wire _138;
    reg g_resid_chk_0;
    wire _3371;
    wire _3373;
    wire _3375;
    wire _139;
    reg _772;
    wire [7:0] _141;
    wire [6:0] _1326;
    wire [6:0] _1325;
    wire _1327;
    wire [15:0] _1322;
    wire _3380;
    wire _3379;
    wire _3381;
    wire _3378;
    wire _3382;
    wire _3377;
    wire _3383;
    wire [14:0] _3376;
    wire [15:0] _3384;
    wire [15:0] _142;
    reg [15:0] _1323;
    wire _1324;
    wire [5:0] _859;
    wire [5:0] _3401;
    wire [5:0] _3397;
    wire [5:0] _3395;
    wire [5:0] _3398;
    wire _2716;
    wire _2725;
    wire _144;
    wire _2726;
    wire _2717;
    wire _3391;
    wire _3387;
    wire _3385;
    wire _3386;
    wire _3388;
    wire _3392;
    wire f_rx_push;
    wire _2718;
    wire _3393;
    wire [5:0] _3399;
    reg [5:0] _3402;
    wire [5:0] _146;
    wire _860;
    wire _1318;
    wire [6:0] _3619;
    wire [7:0] _3620;
    wire _3617;
    wire _3616;
    wire _3615;
    wire _3614;
    wire _3613;
    wire _3612;
    wire _3611;
    wire _3610;
    wire [7:0] _3618;
    wire [7:0] _3609;
    reg [7:0] _3621;
    wire [7:0] _3622;
    wire [7:0] _147;
    reg [7:0] _1313;
    wire _1314;
    wire [7:0] _3633;
    wire [7:0] _3632;
    wire [7:0] _3631;
    wire [1:0] _3628;
    wire [1:0] _3626;
    wire [1:0] _3625;
    wire [1:0] _3624;
    wire [1:0] _3623;
    reg [1:0] _3627;
    wire [1:0] _3629;
    reg [7:0] _3634;
    wire [7:0] _3635;
    wire [7:0] _148;
    reg [7:0] _1308;
    wire _1310;
    wire [3:0] _1508;
    reg _1509;
    wire _1511;
    wire [15:0] _1503;
    wire _1505;
    wire [15:0] _1494;
    wire [16:0] _1495;
    wire [16:0] _1496;
    reg [16:0] _1499;
    wire _1500;
    wire _1501;
    wire [15:0] _1490;
    wire _1492;
    wire [2:0] _1268;
    wire [2:0] _3650;
    wire _3646;
    wire _3647;
    wire _3644;
    wire _3648;
    wire [2:0] _3651;
    wire _3641;
    wire _3642;
    wire _3640;
    wire _3643;
    wire [2:0] _3653;
    wire _3637;
    wire [2:0] _3639;
    wire _3636;
    wire [2:0] _3654;
    wire [2:0] _149;
    reg [2:0] _1264;
    wire _1266;
    wire [2:0] _1269;
    wire _1259;
    wire _1260;
    wire _1258;
    wire _1261;
    wire [2:0] _1271;
    wire _1255;
    wire _1256;
    wire [2:0] _1272;
    wire _1474;
    wire [2:0] _1476;
    wire [2:0] _1247;
    wire [2:0] _3669;
    wire _3665;
    wire _3666;
    wire _3663;
    wire _3667;
    wire [2:0] _3670;
    wire _3660;
    wire _3661;
    wire _3659;
    wire _3662;
    wire [2:0] _3672;
    wire _3656;
    wire [2:0] _3658;
    wire _3655;
    wire [2:0] _3673;
    wire [2:0] _150;
    reg [2:0] _1243;
    wire _1245;
    wire [2:0] _1248;
    wire _1238;
    wire _1239;
    wire _1237;
    wire _1240;
    wire [2:0] _1250;
    wire _1234;
    wire _1235;
    wire [2:0] _1251;
    wire _1471;
    wire [2:0] _1473;
    wire _1477;
    wire [2:0] _1478;
    wire [2:0] _1224;
    wire [2:0] _3688;
    wire _3684;
    wire _3685;
    wire _3682;
    wire _3686;
    wire [2:0] _3689;
    wire _3679;
    wire _3680;
    wire _3678;
    wire _3681;
    wire [2:0] _3691;
    wire _3675;
    wire [2:0] _3677;
    wire _3674;
    wire [2:0] _3692;
    wire [2:0] _151;
    reg [2:0] _1220;
    wire _1222;
    wire [2:0] _1225;
    wire _1215;
    wire _1216;
    wire _1214;
    wire _1217;
    wire [2:0] _1227;
    wire _1211;
    wire _1212;
    wire [2:0] _1228;
    wire _1466;
    wire [2:0] _1468;
    wire [2:0] _1203;
    wire [2:0] _3707;
    wire _3703;
    wire _3704;
    wire _3701;
    wire _3705;
    wire [2:0] _3708;
    wire _3698;
    wire _3699;
    wire _3697;
    wire _3700;
    wire [2:0] _3710;
    wire _3694;
    wire [2:0] _3696;
    wire _3693;
    wire [2:0] _3711;
    wire [2:0] _152;
    reg [2:0] _1199;
    wire _1201;
    wire [2:0] _1204;
    wire _1194;
    wire _1195;
    wire _1193;
    wire _1196;
    wire [2:0] _1206;
    wire _1190;
    wire _1191;
    wire [2:0] _1207;
    wire _1463;
    wire [2:0] _1465;
    wire _1469;
    wire [2:0] _1470;
    wire _1479;
    wire [2:0] _1480;
    wire [2:0] _1178;
    wire [2:0] _3726;
    wire _3722;
    wire _3723;
    wire _3720;
    wire _3724;
    wire [2:0] _3727;
    wire _3717;
    wire _3718;
    wire _3716;
    wire _3719;
    wire [2:0] _3729;
    wire _3713;
    wire [2:0] _3715;
    wire _3712;
    wire [2:0] _3730;
    wire [2:0] _153;
    reg [2:0] _1174;
    wire _1176;
    wire [2:0] _1179;
    wire _1169;
    wire _1170;
    wire _1168;
    wire _1171;
    wire [2:0] _1181;
    wire _1165;
    wire _1166;
    wire [2:0] _1182;
    wire _1456;
    wire [2:0] _1458;
    wire [2:0] _1157;
    wire [2:0] _3745;
    wire _3741;
    wire _3742;
    wire _3739;
    wire _3743;
    wire [2:0] _3746;
    wire _3736;
    wire _3737;
    wire _3735;
    wire _3738;
    wire [2:0] _3748;
    wire _3732;
    wire [2:0] _3734;
    wire _3731;
    wire [2:0] _3749;
    wire [2:0] _154;
    reg [2:0] _1153;
    wire _1155;
    wire [2:0] _1158;
    wire _1148;
    wire _1149;
    wire _1147;
    wire _1150;
    wire [2:0] _1160;
    wire _1144;
    wire _1145;
    wire [2:0] _1161;
    wire _1453;
    wire [2:0] _1455;
    wire _1459;
    wire [2:0] _1460;
    wire [2:0] _1134;
    wire [2:0] _3764;
    wire _3760;
    wire _3761;
    wire _3758;
    wire _3762;
    wire [2:0] _3765;
    wire _3755;
    wire _3756;
    wire _3754;
    wire _3757;
    wire [2:0] _3767;
    wire _3751;
    wire [2:0] _3753;
    wire _3750;
    wire [2:0] _3768;
    wire [2:0] _155;
    reg [2:0] _1130;
    wire _1132;
    wire [2:0] _1135;
    wire _1125;
    wire _1126;
    wire _1124;
    wire _1127;
    wire [2:0] _1137;
    wire _1121;
    wire _1122;
    wire [2:0] _1138;
    wire _1448;
    wire [2:0] _1450;
    wire [2:0] _1113;
    wire [2:0] _3783;
    wire _3779;
    wire _3780;
    wire _3777;
    wire _3781;
    wire [2:0] _3784;
    wire _3774;
    wire _3775;
    wire _3773;
    wire _3776;
    wire [2:0] _3786;
    wire _3770;
    wire [2:0] _3772;
    wire _3769;
    wire [2:0] _3787;
    wire [2:0] _156;
    reg [2:0] _1109;
    wire _1111;
    wire [2:0] _1114;
    wire _1104;
    wire _1105;
    wire _1103;
    wire _1106;
    wire [2:0] _1116;
    wire _1100;
    wire _1101;
    wire [2:0] _1117;
    wire [7:0] _1444;
    wire _1445;
    wire [2:0] _1447;
    wire _1451;
    wire [2:0] _1452;
    wire _1461;
    wire [2:0] _1462;
    wire _1481;
    wire [2:0] _1482;
    wire [16:0] _1483;
    wire _3790;
    wire [127:0] _3791;
    wire _3788;
    wire [127:0] _3792;
    wire [127:0] _157;
    reg [127:0] _1031;
    wire _1089;
    wire _1090;
    wire [127:0] _1091;
    wire _3795;
    wire [127:0] _3796;
    wire _3793;
    wire [127:0] _3797;
    wire [127:0] _158;
    reg [127:0] _1028;
    wire _1085;
    wire _1086;
    wire [127:0] _1087;
    wire _3800;
    wire [127:0] _3801;
    wire _3798;
    wire [127:0] _3802;
    wire [127:0] _159;
    reg [127:0] _1025;
    wire _1081;
    wire _1082;
    wire [127:0] _1083;
    wire _5073;
    wire _5074;
    wire _5072;
    wire _5075;
    wire _5067;
    wire [127:0] _161;
    wire [7:0] _5063;
    wire [3:0] _5060;
    wire _5062;
    wire [7:0] _5064;
    wire [7:0] _5058;
    wire [3:0] _5055;
    wire _5057;
    wire [7:0] _5059;
    wire [7:0] _5053;
    wire [3:0] _5051;
    wire [3:0] _5050;
    wire _5052;
    wire [7:0] _5054;
    wire [7:0] _5048;
    wire [3:0] _5046;
    wire [3:0] _5045;
    wire _5047;
    wire [7:0] _5049;
    wire [7:0] _5043;
    wire [3:0] _5041;
    wire [3:0] _5040;
    wire _5042;
    wire [7:0] _5044;
    wire [7:0] _5038;
    wire [3:0] _5036;
    wire [3:0] _5035;
    wire _5037;
    wire [7:0] _5039;
    wire [7:0] _5033;
    wire [3:0] _5031;
    wire [3:0] _5030;
    wire _5032;
    wire [7:0] _5034;
    wire [7:0] _5028;
    wire [3:0] _5026;
    wire [3:0] _5025;
    wire _5027;
    wire [7:0] _5029;
    wire [7:0] _5023;
    wire [3:0] _5020;
    wire _5022;
    wire [7:0] _5024;
    wire [7:0] _5018;
    wire [3:0] _5016;
    wire [3:0] _5015;
    wire _5017;
    wire [7:0] _5019;
    wire [7:0] _5013;
    wire [3:0] _5011;
    wire [3:0] _5010;
    wire _5012;
    wire [7:0] _5014;
    wire [7:0] _5008;
    wire [3:0] _5006;
    wire [3:0] _5005;
    wire _5007;
    wire [7:0] _5009;
    wire [7:0] _5003;
    wire [3:0] _5001;
    wire [3:0] _5000;
    wire _5002;
    wire [7:0] _5004;
    wire [7:0] _4998;
    wire [3:0] _4996;
    wire [3:0] _4995;
    wire _4997;
    wire [7:0] _4999;
    wire [7:0] _4993;
    wire [3:0] _4991;
    wire [3:0] _4990;
    wire _4992;
    wire [7:0] _4994;
    wire [7:0] _163;
    wire [7:0] _3810;
    wire [7:0] _164;
    reg [7:0] _3809;
    wire [7:0] _3823;
    wire [7:0] _165;
    reg [7:0] f_pkt_wd1;
    wire [7:0] _3836;
    wire [7:0] _166;
    reg [7:0] f_pkt_wd0;
    reg [7:0] _4988;
    wire [7:0] _4987;
    wire [3:0] _4985;
    wire [3:0] _4984;
    wire _4986;
    wire [7:0] _4989;
    wire [127:0] _5065;
    wire [127:0] _5066;
    reg [127:0] _5068[0:255];
    wire [1:0] _4981;
    wire [5:0] _168;
    wire [5:0] _3849;
    wire [5:0] _3848;
    wire [5:0] _3847;
    wire [5:0] _3846;
    reg [5:0] _3850;
    wire _3851;
    wire _3852;
    wire [5:0] _3853;
    wire [5:0] _170;
    wire [5:0] _3840;
    wire [5:0] _171;
    reg [5:0] _3839;
    wire [1:0] f_policy;
    wire _3843;
    wire [5:0] _3844;
    wire [5:0] _3845;
    wire [5:0] _3854;
    wire _3841;
    wire [5:0] _3855;
    wire [5:0] _3856;
    wire [5:0] _172;
    reg [5:0] _1903;
    wire [7:0] _4982;
    wire [12:0] _3860;
    wire [12:0] _3858;
    wire [12:0] _3861;
    wire [12:0] _173;
    reg [12:0] f_sw_cnt;
    wire [7:0] _4979;
    wire [7:0] _175;
    reg [11:0] _4975;
    wire [11:0] _4972;
    wire [11:0] _3865;
    wire [11:0] _3866;
    wire [11:0] _176;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _4973;
    wire [11:0] _4969;
    wire [11:0] _3870;
    wire [11:0] _3871;
    wire [11:0] _177;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _4970;
    wire [11:0] _3872;
    wire [11:0] _178;
    reg [11:0] _413;
    wire [11:0] _4971;
    wire [11:0] _4974;
    wire _2099;
    wire _3937;
    wire _3938;
    wire _3934;
    wire _3935;
    wire _3939;
    wire _3941;
    wire _3805;
    wire [11:0] _180;
    wire [12:0] _2024;
    wire _2027;
    wire _2028;
    wire _182;
    wire _3876;
    wire _183;
    reg _3875;
    wire _3930;
    wire _3931;
    wire _184;
    reg _417;
    wire _3932;
    wire _185;
    wire _2029;
    wire _2030;
    wire _3803;
    wire _187;
    wire _3804;
    wire _3806;
    wire _3943;
    wire _3945;
    wire _188;
    reg _3928;
    wire _3923;
    wire _3924;
    wire _3900;
    wire _3901;
    wire _3902;
    wire _3925;
    wire f_pkt_gh;
    wire _4965;
    wire _4963;
    wire _3895;
    wire _3890;
    wire _4945;
    wire _4946;
    wire _4947;
    wire [1:0] _4950;
    wire _4938;
    wire _4939;
    wire _4940;
    wire _4941;
    wire [1:0] _4943;
    wire [2:0] _4924;
    wire [2:0] _4921;
    wire _4917;
    wire _4915;
    wire _4916;
    wire _4918;
    wire [2:0] _4922;
    wire _4913;
    wire [2:0] _4925;
    wire _4926;
    wire [2:0] _4907;
    wire _4903;
    wire _4901;
    wire _4902;
    wire _4904;
    wire [2:0] _4908;
    wire _4899;
    wire [2:0] _4910;
    wire _4911;
    wire _4927;
    wire _4928;
    wire _4929;
    wire _4895;
    wire _4893;
    wire _4896;
    wire [15:0] _4888;
    wire _4889;
    wire _4886;
    wire _4890;
    wire _4884;
    wire _4885;
    wire _4891;
    wire _4897;
    wire _4930;
    wire [1:0] _4932;
    wire [1:0] _4934;
    wire [1:0] _4880;
    wire _4874;
    wire [1:0] _4876;
    wire [1:0] _4878;
    wire [1:0] _4881;
    wire _3976;
    wire _3977;
    wire _189;
    reg _3948;
    wire _3989;
    wire _3987;
    wire _3988;
    reg _3990;
    wire _3991;
    wire _3992;
    wire _3984;
    wire _3981;
    wire _3978;
    wire _3979;
    wire _3982;
    wire _3983;
    wire _3985;
    wire _3993;
    wire _3995;
    wire _3997;
    wire _3999;
    wire _4001;
    wire _190;
    reg f_lane0_out;
    wire _560;
    wire _561;
    wire _554;
    wire _555;
    wire _551;
    wire _192;
    wire _548;
    wire _549;
    wire _550;
    wire _552;
    wire _556;
    wire _557;
    wire _562;
    wire [1:0] _4883;
    wire _524;
    wire _521;
    wire _514;
    wire _512;
    wire [13:0] _503;
    wire [15:0] _504;
    wire [14:0] _500;
    wire [15:0] _501;
    wire [15:0] _505;
    wire [14:0] _497;
    wire [15:0] _498;
    wire _495;
    wire [15:0] _506;
    reg [15:0] _509;
    wire _510;
    wire [13:0] _487;
    wire [15:0] _488;
    reg [15:0] _491;
    wire _4862;
    wire _4863;
    wire [15:0] _4864;
    wire [15:0] _4866;
    wire [15:0] _4868;
    wire _4032;
    wire [16:0] _4028;
    wire _4029;
    wire [16:0] _4022;
    reg [16:0] _4025;
    wire [16:0] _4017;
    wire [16:0] _4016;
    wire [16:0] _4018;
    reg [16:0] _4021;
    wire [7:0] _194;
    wire [8:0] _4036;
    wire [7:0] _4038;
    wire [7:0] _4039;
    wire [7:0] _4040;
    wire [7:0] _4042;
    wire [7:0] _195;
    reg [7:0] _4010;
    wire [8:0] _4035;
    wire [8:0] _4037;
    wire _4043;
    wire _4044;
    wire _4045;
    wire _4047;
    wire _196;
    reg _4015;
    wire [16:0] _4026;
    wire [16:0] _4012;
    wire _4027;
    wire _4030;
    wire _4033;
    wire _4011;
    wire _4034;
    wire [15:0] _4870;
    wire _4006;
    wire _4860;
    wire _4853;
    wire _1947;
    wire _1940;
    wire [2:0] _198;
    wire [2:0] _4842;
    wire [2:0] _4843;
    wire [2:0] _4838;
    wire _4834;
    wire _4832;
    wire _4833;
    wire _4835;
    wire [2:0] _4839;
    wire _4830;
    wire [2:0] _4844;
    wire [2:0] _4845;
    wire [2:0] _4824;
    wire [2:0] _4825;
    wire [2:0] _4820;
    wire _4816;
    wire _4814;
    wire _4815;
    wire _4817;
    wire [2:0] _4821;
    wire _4812;
    wire [2:0] _4826;
    wire [7:0] _4063;
    wire [7:0] _4064;
    wire [7:0] _199;
    reg [7:0] g_lim;
    wire [15:0] _793;
    wire [15:0] _201;
    wire [14:0] _3313;
    wire [15:0] _3314;
    wire [15:0] _4065;
    wire [15:0] _4066;
    wire [15:0] _4067;
    wire [15:0] _4069;
    wire [15:0] _202;
    reg [15:0] g_sr;
    wire [3:0] _4055;
    wire [3:0] _204;
    wire _4056;
    wire [3:0] _4057;
    wire [7:0] _4059;
    wire [7:0] _4053;
    wire [7:0] _4060;
    wire [15:0] _4061;
    wire _4062;
    wire _4090;
    wire [5:0] _4076;
    wire _4077;
    wire [9:0] _4072;
    wire _4074;
    wire _4070;
    wire _206;
    wire _4071;
    wire _4075;
    wire _4078;
    wire _4080;
    wire _4081;
    wire _4082;
    wire _4083;
    wire _4084;
    wire _4086;
    wire _4088;
    wire _207;
    reg g_len_cap;
    wire _4091;
    wire _4093;
    wire _208;
    reg g_len_known;
    wire [15:0] _794;
    wire [15:0] _4804;
    wire [15:0] _4805;
    wire [15:0] _4806;
    wire _4787;
    wire _3972;
    wire _3971;
    wire _3970;
    wire _3969;
    wire _3968;
    wire _3967;
    wire _3966;
    wire _3962;
    wire _3961;
    wire _3960;
    wire _3959;
    wire _3958;
    wire _3957;
    wire _3956;
    wire [7:0] _4131;
    wire [7:0] _4130;
    wire [7:0] _4129;
    wire [7:0] _4128;
    wire [7:0] _4127;
    wire [7:0] _4126;
    wire [7:0] _4125;
    wire [7:0] _4124;
    wire [7:0] _4123;
    wire [7:0] _4122;
    wire [7:0] _4121;
    wire [7:0] _4120;
    wire [7:0] _4119;
    wire [7:0] _4118;
    wire [7:0] _4117;
    wire [7:0] _4116;
    wire [3:0] _4094;
    wire [3:0] _209;
    reg [3:0] _4115;
    reg [7:0] _4132;
    wire _4105;
    wire _4107;
    wire _4109;
    wire _210;
    reg _3894;
    wire [7:0] _4133;
    wire [7:0] _211;
    reg [7:0] _4112;
    wire [7:0] _212;
    wire _3949;
    wire _3950;
    wire [7:0] _3951;
    wire _213;
    wire _1945;
    wire [5:0] _4693;
    wire [5:0] _4691;
    wire [5:0] _4694;
    wire _862;
    wire _3412;
    wire _3409;
    wire _215;
    wire _3410;
    wire _4687;
    wire _968;
    wire _969;
    wire _962;
    wire [2:0] _956;
    wire _951;
    wire g_tx_bit;
    wire _952;
    wire _953;
    wire _954;
    wire [2:0] _957;
    wire _959;
    wire _960;
    wire _926;
    wire _961;
    wire _963;
    reg _966;
    wire _922;
    wire [5:0] _913;
    wire _914;
    wire _915;
    wire [9:0] _909;
    wire _911;
    wire _912;
    wire _916;
    wire _4675;
    wire _4676;
    wire _4677;
    wire [1:0] _4680;
    wire _4668;
    wire _4669;
    wire _4670;
    wire _4671;
    wire [1:0] _4673;
    wire [2:0] _4654;
    wire [2:0] _4651;
    wire _4647;
    wire _4645;
    wire _4646;
    wire _4648;
    wire [2:0] _4652;
    wire _4643;
    wire [2:0] _4655;
    wire _4656;
    wire [2:0] _4637;
    wire _4633;
    wire _4631;
    wire _4632;
    wire _4634;
    wire [2:0] _4638;
    wire _4629;
    wire [2:0] _4640;
    wire _4641;
    wire _4657;
    wire _4658;
    wire _4659;
    wire _4625;
    wire _4623;
    wire _4626;
    wire [15:0] _4618;
    wire _4619;
    wire _4616;
    wire _4620;
    wire _4614;
    wire _4615;
    wire _4621;
    wire _4627;
    wire _4660;
    wire [1:0] _4662;
    wire [1:0] _4664;
    wire [1:0] _4610;
    wire _4604;
    wire [1:0] _4606;
    wire [1:0] _4608;
    wire [1:0] _4611;
    wire _4164;
    wire _4165;
    wire _216;
    reg _4136;
    wire _4177;
    wire _4175;
    wire _4176;
    reg _4178;
    wire _4179;
    wire _4180;
    wire _4172;
    wire _4169;
    wire _4166;
    wire _4167;
    wire _4170;
    wire _4171;
    wire _4173;
    wire _4181;
    wire _4183;
    wire _4185;
    wire _4187;
    wire _4189;
    wire _217;
    reg f_lane1_out;
    wire _716;
    wire _717;
    wire _680;
    wire _677;
    wire _670;
    wire _668;
    wire [13:0] _659;
    wire [15:0] _660;
    wire [14:0] _656;
    wire [15:0] _657;
    wire [15:0] _661;
    wire [14:0] _653;
    wire [15:0] _654;
    wire _651;
    wire [15:0] _662;
    reg [15:0] _665;
    wire _666;
    wire [13:0] _643;
    wire [15:0] _644;
    reg [15:0] _647;
    wire _4592;
    wire _4593;
    wire [15:0] _4594;
    wire [15:0] _4596;
    wire [15:0] _4598;
    wire _4220;
    wire [16:0] _4216;
    wire _4217;
    wire [16:0] _4210;
    reg [16:0] _4213;
    wire [16:0] _4204;
    wire [16:0] _4206;
    reg [16:0] _4209;
    wire [7:0] _219;
    wire [8:0] _4224;
    wire [7:0] _4226;
    wire [7:0] _4227;
    wire [7:0] _4228;
    wire [7:0] _4230;
    wire [7:0] _220;
    reg [7:0] _4198;
    wire [8:0] _4223;
    wire [8:0] _4225;
    wire _4231;
    wire _4232;
    wire _4233;
    wire _4235;
    wire _221;
    reg _4203;
    wire [16:0] _4214;
    wire [16:0] _4200;
    wire _4215;
    wire _4218;
    wire _4221;
    wire _4199;
    wire _4222;
    wire [15:0] _4600;
    wire _4194;
    wire _4590;
    wire _4583;
    wire _1963;
    wire _1956;
    wire [2:0] _223;
    wire [2:0] _4572;
    wire [2:0] _4573;
    wire [2:0] _4568;
    wire _4564;
    wire _4562;
    wire _4563;
    wire _4565;
    wire [2:0] _4569;
    wire _4560;
    wire [2:0] _4574;
    wire [2:0] _4575;
    wire [2:0] _4554;
    wire [2:0] _4555;
    wire [2:0] _4550;
    wire _4546;
    wire _4544;
    wire _4545;
    wire _4547;
    wire [2:0] _4551;
    wire _4542;
    wire [2:0] _4556;
    wire [7:0] _4251;
    wire [7:0] _4252;
    wire [7:0] _224;
    reg [7:0] g_lim_0;
    wire [15:0] _905;
    wire [15:0] _226;
    wire [14:0] _3237;
    wire [15:0] _3238;
    wire [15:0] _4253;
    wire [15:0] _4254;
    wire [15:0] _4255;
    wire [15:0] _4257;
    wire [15:0] _227;
    reg [15:0] g_sr_0;
    wire [3:0] _4243;
    wire [3:0] _229;
    wire _4244;
    wire [3:0] _4245;
    wire [7:0] _4247;
    wire [5:0] _231;
    wire [7:0] _4241;
    wire [7:0] _4248;
    wire [15:0] _4249;
    wire _4250;
    wire _4278;
    wire [5:0] _4264;
    wire _4265;
    wire [9:0] _4260;
    wire _4262;
    wire _4258;
    wire _233;
    wire _4259;
    wire _4263;
    wire _4266;
    wire _4268;
    wire _4269;
    wire _4270;
    wire _4271;
    wire _4272;
    wire _4274;
    wire _4276;
    wire _234;
    reg g_len_cap_0;
    wire _4279;
    wire _4281;
    wire _235;
    reg g_len_known_0;
    wire [15:0] _906;
    wire [15:0] _4534;
    wire [15:0] _4535;
    wire [15:0] _4536;
    wire _4517;
    wire _4160;
    wire _4159;
    wire _4158;
    wire _4157;
    wire _4156;
    wire _4155;
    wire _4154;
    wire _4150;
    wire _4149;
    wire _4148;
    wire _4147;
    wire _4146;
    wire _4145;
    wire _4144;
    wire [7:0] _4369;
    wire [7:0] _4368;
    wire [7:0] _4367;
    wire [7:0] _4366;
    wire [7:0] _4365;
    wire [7:0] _4364;
    wire [7:0] _4363;
    wire [7:0] _4362;
    wire [7:0] _4361;
    wire [7:0] _4360;
    wire [7:0] _4359;
    wire [7:0] _4358;
    wire [7:0] _4357;
    wire [7:0] _4356;
    wire [7:0] _4355;
    wire [7:0] _4354;
    wire [3:0] _4282;
    wire [3:0] _236;
    reg [3:0] _4353;
    reg [7:0] _4370;
    wire _3921;
    wire _3922;
    wire _2116;
    wire _2117;
    wire [12:0] _2111;
    wire [11:0] _238;
    wire [12:0] _2110;
    wire [12:0] f_pkt_addr1;
    wire _2113;
    wire _2114;
    wire [11:0] _240;
    wire [11:0] _4300;
    wire [11:0] _4301;
    wire [11:0] _4298;
    wire _4296;
    wire [11:0] _4299;
    wire _2105;
    wire f_pkt_wr1;
    wire _4284;
    wire _4286;
    wire _4288;
    wire _241;
    reg f_pkt_wv1;
    wire _2087;
    wire _2107;
    wire _2082;
    wire f_pkt_push1;
    wire _2108;
    wire f_pkt_acc1;
    wire [11:0] _4302;
    wire [11:0] _4304;
    wire [11:0] _242;
    reg [11:0] _406;
    wire _2109;
    wire _2115;
    wire _2118;
    wire _3918;
    wire _3913;
    wire _1984;
    wire _4312;
    wire _4314;
    wire _243;
    reg _3907;
    wire _3903;
    wire _3904;
    wire _3908;
    wire _3909;
    wire _3914;
    wire _3919;
    wire f_pkt_tx_req1;
    wire _4294;
    wire _4338;
    wire [6:0] _401;
    wire _4318;
    wire [6:0] _245;
    wire _4316;
    wire _4319;
    wire [6:0] _4321;
    wire [6:0] _4322;
    wire [6:0] _246;
    reg [6:0] _403;
    wire [12:0] _2026;
    wire _2140;
    wire _2141;
    wire [12:0] _2135;
    wire [11:0] _248;
    wire [12:0] _2134;
    wire [12:0] f_pkt_addr0;
    wire _2137;
    wire _2138;
    wire [11:0] _250;
    wire [11:0] _4328;
    wire [11:0] _4325;
    wire _4323;
    wire [11:0] _4326;
    wire [11:0] _4329;
    wire [11:0] _4331;
    wire [11:0] _251;
    reg [11:0] _409;
    wire _2133;
    wire _2139;
    wire _2142;
    wire [1:0] _4334;
    wire [1:0] _4336;
    wire [1:0] _252;
    reg [1:0] _2103;
    wire _2129;
    wire f_pkt_wr0;
    wire _2127;
    wire _2131;
    wire _2122;
    wire f_pkt_push0;
    wire _2132;
    wire f_pkt_acc0;
    wire _4340;
    wire _4342;
    wire _253;
    reg f_pkt_wv0;
    wire _3898;
    wire _3899;
    wire _4291;
    wire _4292;
    wire _4293;
    wire f_pkt_g1;
    wire _4343;
    wire _4345;
    wire _4347;
    wire _254;
    reg _3917;
    wire [7:0] _4371;
    wire [7:0] _255;
    reg [7:0] _4350;
    wire [7:0] _256;
    wire _3604;
    wire _3605;
    reg [7:0] _3606;
    wire _3598;
    wire _3599;
    reg [7:0] _3600;
    wire _3592;
    wire _3593;
    reg [7:0] _3594;
    wire _3586;
    wire _3587;
    reg [7:0] _3588;
    wire _3580;
    wire _3581;
    reg [7:0] _3582;
    wire _3574;
    wire _3575;
    reg [7:0] _3576;
    wire _3568;
    wire _3569;
    reg [7:0] _3570;
    wire _3562;
    wire _3563;
    reg [7:0] _3564;
    wire _3556;
    wire _3557;
    reg [7:0] _3558;
    wire _3550;
    wire _3551;
    reg [7:0] _3552;
    wire _3544;
    wire _3545;
    reg [7:0] _3546;
    wire _3538;
    wire _3539;
    reg [7:0] _3540;
    wire _3532;
    wire _3533;
    reg [7:0] _3534;
    wire _3526;
    wire _3527;
    reg [7:0] _3528;
    wire _3520;
    wire _3521;
    reg [7:0] _3522;
    wire _3514;
    wire _3515;
    reg [7:0] _3516;
    wire _3508;
    wire _3509;
    reg [7:0] _3510;
    wire _3502;
    wire _3503;
    reg [7:0] _3504;
    wire _3496;
    wire _3497;
    reg [7:0] _3498;
    wire _3490;
    wire _3491;
    reg [7:0] _3492;
    wire _3484;
    wire _3485;
    reg [7:0] _3486;
    wire _3478;
    wire _3479;
    reg [7:0] _3480;
    wire _3472;
    wire _3473;
    reg [7:0] _3474;
    wire _3466;
    wire _3467;
    reg [7:0] _3468;
    wire _3460;
    wire _3461;
    reg [7:0] _3462;
    wire _3454;
    wire _3455;
    reg [7:0] _3456;
    wire _3448;
    wire _3449;
    reg [7:0] _3450;
    wire _3442;
    wire _3443;
    reg [7:0] _3444;
    wire _3436;
    wire _3437;
    reg [7:0] _3438;
    wire _3430;
    wire _3431;
    reg [7:0] _3432;
    wire _3424;
    wire _3425;
    reg [7:0] _3426;
    wire [4:0] _4373;
    wire [4:0] _4374;
    wire [4:0] _257;
    reg [4:0] _3416;
    wire _3418;
    wire _3419;
    wire [7:0] f_pkt_pd0;
    wire _4381;
    wire [7:0] _4382;
    wire [7:0] _4380;
    wire [7:0] _4383;
    wire [7:0] _258;
    reg [7:0] _4379;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _4419;
    wire [7:0] _4391;
    wire [7:0] _4389;
    wire [7:0] _4392;
    wire [7:0] _259;
    reg [7:0] _4388;
    wire [6:0] _4409;
    wire [7:0] _4410;
    wire [6:0] _4407;
    wire _4405;
    wire _4404;
    wire _4403;
    wire _4402;
    wire _4401;
    wire _4400;
    wire _4399;
    wire _4398;
    wire [2:0] _4396;
    wire [2:0] _4395;
    wire [2:0] _4394;
    wire [2:0] _4393;
    reg [2:0] _4397;
    reg _4406;
    wire [7:0] _4408;
    reg [7:0] _4411;
    wire [7:0] _4412;
    wire [7:0] _260;
    reg [7:0] _1317;
    wire _4390;
    wire _4416;
    wire _4384;
    wire _4385;
    wire _4414;
    wire [1:0] _1848;
    wire [1:0] _1847;
    wire [1:0] _1846;
    wire [1:0] _1845;
    reg [1:0] _1849;
    wire [1:0] _1851;
    wire _1853;
    wire _1854;
    reg f_eng_push;
    wire _1863;
    wire _1860;
    wire _1861;
    wire _1859;
    wire _1862;
    wire _1864;
    wire _4417;
    wire _261;
    reg _1006;
    wire [7:0] _4418;
    wire [7:0] _4420;
    wire [7:0] _4421;
    wire [7:0] _262;
    wire [7:0] _263;
    wire [7:0] _265;
    wire [7:0] _3406;
    reg [7:0] _3420;
    wire [4:0] _4427;
    wire _4424;
    wire _1965;
    wire _1966;
    wire _1967;
    wire _1968;
    wire _1949;
    wire _1950;
    wire _1951;
    wire _1952;
    wire _1969;
    wire _1934;
    wire [1:0] _1929;
    wire [1:0] _1927;
    wire [1:0] _1926;
    wire [1:0] _1925;
    wire [1:0] _1924;
    reg [1:0] _1928;
    wire [1:0] _1930;
    wire _1932;
    wire _1935;
    wire _4422;
    wire _4423;
    wire _266;
    wire _4425;
    wire [4:0] _4428;
    wire [4:0] _267;
    reg [4:0] _3405;
    reg [7:0] _3607;
    wire _4137;
    wire _4138;
    wire [7:0] _4139;
    wire _268;
    wire _1961;
    wire _1959;
    wire _1960;
    wire _1962;
    wire [7:0] _4141;
    wire [6:0] _3819;
    wire [7:0] _3820;
    wire [6:0] _3817;
    wire [7:0] _3818;
    wire [7:0] _3821;
    wire [7:0] _4433;
    wire [7:0] _4434;
    wire [7:0] _4435;
    wire [7:0] _4436;
    wire [7:0] _4429;
    wire [7:0] _4430;
    wire [7:0] _4431;
    wire [7:0] _4432;
    wire [7:0] _4437;
    wire [7:0] _269;
    reg [7:0] g_byte;
    wire [7:0] _4142;
    wire _4143;
    wire [7:0] _4151;
    wire _271;
    wire [7:0] _4152;
    wire _4153;
    wire [2:0] _4445;
    wire [2:0] _4446;
    wire [2:0] _4447;
    wire [2:0] _4448;
    wire [2:0] _4449;
    wire [2:0] _4439;
    wire [2:0] _4440;
    wire [2:0] _4441;
    wire [2:0] _4442;
    wire [2:0] _4443;
    wire [2:0] _4450;
    wire [2:0] _4452;
    wire [2:0] _272;
    reg [2:0] g_bitpos;
    reg _4161;
    wire _274;
    wire [31:0] _276;
    wire [30:0] _4505;
    wire [31:0] _4507;
    wire _4498;
    wire _4499;
    wire [31:0] _4501;
    wire [30:0] _4495;
    wire [31:0] _4497;
    wire [31:0] _4502;
    wire [5:0] _278;
    wire [5:0] _4491;
    wire _4492;
    wire _4493;
    wire [9:0] _4486;
    wire _4488;
    wire _4489;
    wire _280;
    wire _4485;
    wire _4490;
    wire _4494;
    wire [31:0] _4503;
    wire [31:0] _4504;
    wire [5:0] _282;
    wire [5:0] _4462;
    wire [5:0] _4463;
    wire [5:0] _4464;
    wire [5:0] _4465;
    wire [5:0] _4456;
    wire [5:0] _4457;
    wire [5:0] _4458;
    wire [5:0] _4459;
    wire [5:0] _4460;
    wire [5:0] _4466;
    wire [5:0] _4467;
    wire [5:0] _4469;
    wire [5:0] _283;
    reg [5:0] g_left;
    wire _947;
    wire _948;
    wire _3257;
    wire _3256;
    wire _3258;
    wire _3259;
    wire [31:0] _4508;
    wire _893;
    wire [31:0] _4509;
    wire [31:0] _4510;
    wire [31:0] _285;
    wire _4476;
    wire _4477;
    wire [31:0] _4479;
    wire [30:0] _4473;
    wire [31:0] _4475;
    wire [31:0] _4480;
    wire [30:0] _4470;
    wire [31:0] _4472;
    wire [31:0] _4481;
    wire [31:0] _4482;
    wire [31:0] _4483;
    wire [31:0] _4484;
    wire [31:0] _4511;
    wire [31:0] _4512;
    wire [31:0] _4514;
    wire [31:0] _286;
    reg [31:0] g_crc;
    wire _3263;
    wire _3264;
    wire _4162;
    wire _4163;
    wire _4515;
    wire _4516;
    wire _4518;
    wire _4520;
    wire _287;
    reg g_last;
    wire _744;
    wire _741;
    wire _745;
    wire _4522;
    wire _4523;
    wire _4524;
    wire _4526;
    wire _288;
    reg g_prev;
    wire _738;
    wire _735;
    wire _739;
    wire _746;
    wire _747;
    wire _748;
    wire [15:0] _4537;
    wire [15:0] _4528;
    wire [15:0] _4529;
    wire [15:0] _4530;
    wire [15:0] _4531;
    wire [15:0] _4532;
    wire [15:0] _4538;
    wire [15:0] _4540;
    wire [15:0] _289;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _942;
    wire _949;
    wire [2:0] _4557;
    wire [2:0] _4558;
    wire [2:0] _4576;
    wire [2:0] _4578;
    wire [2:0] _290;
    reg [2:0] g_run;
    wire _732;
    wire [1:0] _292;
    wire _727;
    wire _728;
    wire _733;
    wire _1953;
    wire _1954;
    wire _1957;
    wire _699;
    wire _700;
    reg _696;
    wire _697;
    wire _689;
    wire _688;
    wire _687;
    wire _686;
    wire _685;
    wire _684;
    wire _683;
    wire _682;
    wire [2:0] _294;
    reg _690;
    reg _693;
    wire _698;
    wire _296;
    wire _701;
    wire [15:0] _298;
    wire [14:0] _672;
    wire [15:0] _673;
    reg [15:0] _676;
    wire _937;
    wire _935;
    wire _938;
    wire _939;
    wire _940;
    wire _932;
    wire _931;
    wire _933;
    wire _941;
    wire _1958;
    wire _1964;
    wire _4579;
    wire _4580;
    wire _4581;
    wire _4585;
    wire _4290;
    wire _4587;
    wire _4308;
    wire _4306;
    wire _4309;
    wire _4310;
    wire _4589;
    wire _299;
    reg _3912;
    wire _4591;
    wire _300;
    wire _927;
    wire _302;
    wire _928;
    wire _929;
    wire _930;
    wire _4191;
    wire _757;
    wire _4190;
    wire _4192;
    wire _4193;
    wire _4195;
    wire [15:0] _4601;
    wire [15:0] _4603;
    wire [15:0] _303;
    reg [15:0] _641;
    wire _648;
    wire _649;
    wire _638;
    wire _650;
    wire _667;
    wire _669;
    wire _678;
    wire _634;
    wire _635;
    wire _632;
    wire _636;
    wire _629;
    reg _626;
    wire _619;
    wire _618;
    wire _617;
    wire _616;
    wire _615;
    wire _614;
    wire _613;
    wire _612;
    wire [2:0] _305;
    reg _620;
    reg _623;
    wire _627;
    wire _628;
    wire _630;
    wire _637;
    wire _681;
    wire _702;
    wire [1:0] _307;
    wire _710;
    wire _711;
    wire _309;
    wire _707;
    wire _311;
    wire _313;
    wire _704;
    wire _705;
    wire _706;
    wire _708;
    wire _712;
    wire _713;
    wire _718;
    wire [1:0] _4613;
    wire [1:0] _4665;
    wire _925;
    wire [1:0] _4667;
    wire _4454;
    wire [1:0] _4674;
    wire _605;
    wire [1:0] _4681;
    wire _602;
    wire _603;
    wire [1:0] _4683;
    wire [1:0] _314;
    reg [1:0] g_mode;
    wire _610;
    wire _611;
    wire _703;
    wire _894;
    wire _908;
    wire _917;
    wire _923;
    wire _967;
    wire _970;
    wire _4375;
    wire _4376;
    wire _4685;
    wire _4688;
    wire _315;
    reg _892;
    wire _973;
    wire _972;
    wire _974;
    wire _856;
    wire _857;
    wire _850;
    wire [2:0] _844;
    wire _839;
    wire g_tx_bit_0;
    wire _840;
    wire _841;
    wire _842;
    wire [2:0] _845;
    wire _847;
    wire _848;
    wire _814;
    wire _849;
    wire _851;
    reg _854;
    wire _810;
    wire _811;
    wire _855;
    wire _858;
    wire _3389;
    wire _317;
    wire _3390;
    wire _318;
    wire _3411;
    wire _3413;
    wire _4689;
    wire [5:0] _4695;
    reg [5:0] _4698;
    wire [5:0] _319;
    wire _1320;
    wire _1943;
    wire _1944;
    wire _1946;
    wire [7:0] _3953;
    wire [6:0] _3832;
    wire [7:0] _3833;
    wire [6:0] _3830;
    wire [7:0] _3831;
    wire [7:0] _3834;
    wire [7:0] _4703;
    wire [7:0] _4704;
    wire [7:0] _4705;
    wire [7:0] _4706;
    wire [7:0] _4699;
    wire [7:0] _4700;
    wire [7:0] _4701;
    wire [7:0] _4702;
    wire [7:0] _4707;
    wire [7:0] _320;
    reg [7:0] g_byte_0;
    wire [7:0] _3954;
    wire _3955;
    wire [7:0] _3963;
    wire _322;
    wire [7:0] _3964;
    wire _3965;
    wire [2:0] _4715;
    wire [5:0] _324;
    wire [5:0] _801;
    wire _802;
    wire _803;
    wire [9:0] _797;
    wire _799;
    wire _800;
    wire _804;
    wire _805;
    wire [2:0] _4716;
    wire [2:0] _4717;
    wire [2:0] _4718;
    wire [2:0] _4719;
    wire [2:0] _4709;
    wire [2:0] _4710;
    wire [2:0] _4711;
    wire [2:0] _4712;
    wire [2:0] _4713;
    wire [2:0] _4720;
    wire [2:0] _4722;
    wire [2:0] _325;
    reg [2:0] g_bitpos_0;
    reg _3973;
    wire _327;
    wire [31:0] _329;
    wire [30:0] _4775;
    wire [31:0] _4777;
    wire _4768;
    wire _4769;
    wire [31:0] _4771;
    wire [30:0] _4765;
    wire [31:0] _4767;
    wire [31:0] _4772;
    wire [5:0] _331;
    wire [5:0] _4761;
    wire _4762;
    wire _4763;
    wire [9:0] _4756;
    wire _4758;
    wire _4759;
    wire _333;
    wire _4755;
    wire _4760;
    wire _4764;
    wire [31:0] _4773;
    wire _782;
    wire _796;
    wire [31:0] _4774;
    wire [5:0] _335;
    wire [5:0] _4732;
    wire [5:0] _4733;
    wire [5:0] _4734;
    wire [5:0] _4735;
    wire [5:0] _4726;
    wire [5:0] _4727;
    wire [5:0] _4728;
    wire [5:0] _4729;
    wire [5:0] _4730;
    wire [5:0] _4736;
    wire [5:0] _4737;
    wire [5:0] _4739;
    wire [5:0] _336;
    reg [5:0] g_left_0;
    wire _835;
    wire _836;
    wire _3333;
    wire _3332;
    wire _3334;
    wire _3335;
    wire [31:0] _4778;
    wire _781;
    wire [31:0] _4779;
    wire [31:0] _4780;
    wire [31:0] _338;
    wire _4746;
    wire _4747;
    wire [31:0] _4749;
    wire [30:0] _4743;
    wire [31:0] _4745;
    wire [31:0] _4750;
    wire [30:0] _4740;
    wire [31:0] _4742;
    wire [31:0] _4751;
    wire [31:0] _4752;
    wire [31:0] _4753;
    wire [31:0] _4754;
    wire [31:0] _4781;
    wire [31:0] _4782;
    wire [31:0] _4784;
    wire [31:0] _339;
    reg [31:0] g_crc_0;
    wire _3339;
    wire _3340;
    wire _3974;
    wire _3975;
    wire _4785;
    wire _4786;
    wire _4788;
    wire _4790;
    wire _340;
    reg g_last_0;
    wire _589;
    wire _585;
    wire _590;
    wire _4792;
    wire _4793;
    wire _4794;
    wire _4796;
    wire _341;
    reg g_prev_0;
    wire _582;
    wire _579;
    wire _583;
    wire _591;
    wire _592;
    wire _593;
    wire [15:0] _4807;
    wire [15:0] _4798;
    wire [15:0] _4799;
    wire [15:0] _4800;
    wire [15:0] _4801;
    wire [15:0] _4802;
    wire [15:0] _4808;
    wire [15:0] _4810;
    wire [15:0] _342;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _830;
    wire _837;
    wire [2:0] _4827;
    wire [2:0] _4828;
    wire [2:0] _4846;
    wire [2:0] _4848;
    wire [2:0] _343;
    reg [2:0] g_run_0;
    wire _576;
    wire [1:0] _345;
    wire _571;
    wire _572;
    wire _577;
    wire _1937;
    wire _1938;
    wire _1941;
    wire _543;
    wire _544;
    reg _540;
    wire _541;
    wire _533;
    wire _532;
    wire _531;
    wire _530;
    wire _529;
    wire _528;
    wire _527;
    wire _526;
    wire [2:0] _347;
    reg _534;
    reg _537;
    wire _542;
    wire _349;
    wire _545;
    wire [15:0] _351;
    wire [14:0] _516;
    wire [15:0] _517;
    reg [15:0] _520;
    wire _825;
    wire _823;
    wire _826;
    wire _827;
    wire _828;
    wire _820;
    wire _819;
    wire _821;
    wire _829;
    wire _1942;
    wire _1948;
    wire _4849;
    wire _4850;
    wire _4851;
    wire _4855;
    wire _4857;
    wire _4859;
    wire _352;
    reg _3889;
    wire _4861;
    wire _353;
    wire _815;
    wire _816;
    wire _817;
    wire _818;
    wire _4003;
    wire _769;
    wire _4002;
    wire _4004;
    wire _4005;
    wire _4007;
    wire [15:0] _4871;
    wire [15:0] _4873;
    wire [15:0] _354;
    reg [15:0] _485;
    wire _492;
    wire _493;
    wire _482;
    wire _494;
    wire _511;
    wire _513;
    wire _522;
    wire [1:0] _356;
    wire _478;
    wire _479;
    wire _480;
    wire _473;
    reg _470;
    wire _463;
    wire _462;
    wire _461;
    wire _460;
    wire _459;
    wire _458;
    wire _457;
    wire _456;
    wire [2:0] _358;
    reg _464;
    reg _467;
    wire _471;
    wire _472;
    wire _474;
    wire _481;
    wire _525;
    wire _360;
    wire _546;
    wire _451;
    wire _452;
    wire _547;
    wire [1:0] _4935;
    wire _813;
    wire [1:0] _4937;
    wire _4724;
    wire [1:0] _4944;
    wire _446;
    wire [1:0] _4951;
    wire _443;
    wire _444;
    wire [1:0] _4953;
    wire [1:0] _361;
    reg [1:0] g_mode_0;
    wire _476;
    wire _1985;
    wire _4102;
    wire _4959;
    wire _4098;
    wire [2:0] _2979;
    wire [2:0] _2978;
    wire [2:0] _2977;
    wire [2:0] _2976;
    reg [2:0] _2980;
    wire [111:0] _1403;
    wire _2972;
    wire [111:0] _1397;
    wire _2971;
    wire _2970;
    wire _2969;
    reg _2973;
    wire _4954;
    wire _4955;
    wire [2:0] _4957;
    wire [2:0] _362;
    wire _4096;
    wire _4099;
    wire _4100;
    wire _4961;
    wire _363;
    reg _3884;
    wire _365;
    wire _3880;
    wire _367;
    wire _3881;
    wire _3885;
    wire _3886;
    wire _3891;
    wire _3896;
    wire f_pkt_tx_req0;
    wire _4103;
    wire _3878;
    wire _2094;
    wire _2098;
    wire _3877;
    wire _3879;
    wire f_pkt_g0;
    wire _4962;
    wire _4964;
    wire _4966;
    wire _369;
    wire f_spec_we;
    wire _4968;
    wire _370;
    reg _2090;
    wire f_rmw_go;
    wire [11:0] _4976;
    wire [7:0] _4977;
    wire _2096;
    wire _372;
    wire _2095;
    wire f_store_we;
    wire [7:0] _4978;
    wire [7:0] _4980;
    wire _2092;
    wire f_fetch_rd;
    wire [7:0] _4983;
    wire [127:0] _5069;
    reg [127:0] _5076;
    wire [127:0] _373;
    wire _1077;
    wire _1078;
    wire [127:0] _1079;
    wire [511:0] _1092;
    wire [111:0] _1440;
    wire [15:0] _1441;
    wire [16:0] _1442;
    wire [16:0] _1484;
    reg [16:0] _1487;
    wire gnd;
    wire [16:0] _1439;
    wire _1488;
    wire _1489;
    wire _1493;
    wire _1502;
    wire [15:0] _5104;
    wire _5100;
    wire _5101;
    wire _5102;
    wire [15:0] _5105;
    wire _5084;
    wire _5085;
    wire [15:0] _5107;
    wire [15:0] _5109;
    wire [15:0] _374;
    reg [15:0] _1071;
    wire [15:0] _5121;
    wire _5117;
    wire _5118;
    wire [8:0] _5096;
    wire _5097;
    wire [5:0] _5094;
    wire [5:0] _5093;
    wire _5095;
    wire [8:0] _5088;
    wire [8:0] _5110;
    wire [8:0] _5111;
    wire [8:0] _5113;
    wire [8:0] _375;
    reg [8:0] _5089;
    wire [2:0] _5090;
    wire _5092;
    wire [1:0] _5086;
    reg _5098;
    wire _5119;
    wire [15:0] _5122;
    wire _5114;
    wire _5115;
    wire [15:0] _5124;
    wire [15:0] _5126;
    wire [15:0] _376;
    reg [15:0] _1068;
    wire [1:0] _1435;
    reg [15:0] _1436;
    wire _1438;
    wire _1506;
    reg [7:0] _1053;
    wire [7:0] f_chg_now;
    wire _5128;
    wire [7:0] _5130;
    wire _5127;
    wire [7:0] _5131;
    wire [7:0] _5133;
    wire [7:0] _377;
    reg [7:0] _1050;
    wire [7:0] f_changed_all;
    wire [7:0] _1429;
    wire _1431;
    wire _1432;
    wire [7:0] f_chgmask1;
    wire _1428;
    wire _1433;
    wire [7:0] _1422;
    wire [7:0] _1420;
    wire vdd;
    wire _379;
    wire _381;
    wire [7:0] _383;
    reg [7:0] _455;
    reg [7:0] _1037;
    wire [7:0] _1421;
    wire [7:0] _1423;
    wire _1425;
    wire [111:0] _1391;
    wire f_valid1;
    wire _1426;
    wire _1434;
    wire _1507;
    wire _1512;
    wire _1551;
    wire _1552;
    wire _1556;
    wire f_fire1;
    wire [1:0] _1842;
    wire [1:0] f_winner;
    reg [2:0] _5081;
    wire [2:0] _5083;
    wire _5134;
    wire _1016;
    wire f_in_fetch;
    wire _1017;
    wire _1837;
    wire _5135;
    wire [15:0] _5144;
    wire [15:0] _5146;
    wire [15:0] _384;
    reg [15:0] _1065;
    wire [1:0] _2181;
    reg [15:0] _2182;
    wire [15:0] _2180;
    wire _2183;
    wire [63:0] _1386;
    wire _2178;
    wire _2176;
    wire _2177;
    wire _2179;
    wire _2184;
    wire _2189;
    wire _2197;
    wire f_viol_now;
    wire [2:0] _5152;
    wire [2:0] _5155;
    wire _5148;
    wire [2:0] _5156;
    wire _5147;
    wire [2:0] _5159;
    wire [2:0] _5161;
    wire [2:0] _385;
    reg [2:0] f_beat;
    wire _5164;
    wire [127:0] _5165;
    wire _5162;
    wire [127:0] _5166;
    wire [127:0] _386;
    reg [127:0] _1022;
    wire [511:0] _1032;
    wire [111:0] _1033;
    wire f_valid0;
    wire _1044;
    wire _1061;
    wire _1304;
    wire _1331;
    wire _1375;
    wire f_in_eval;
    wire _1376;
    wire _1385;
    wire f_fire0;
    wire _1558;
    wire _1697;
    wire _1836;
    wire [1:0] _5185;
    wire _5170;
    wire [1:0] _5172;
    wire _5168;
    wire [1:0] _5186;
    wire _5167;
    wire [1:0] _5189;
    wire _388;
    wire [1:0] _5191;
    wire [1:0] _5193;
    wire [1:0] _389;
    reg [1:0] _1009;
    wire _1989;
    wire _391;
    wire _3086;
    wire _3088;
    wire _5195;
    wire _5205;
    wire _392;
    reg f_sweeping;
    wire _5218;
    wire _393;
    reg f_image_valid;
    wire _395;
    wire _2066;
    wire _2067;
    wire [7:0] _5242;
    wire [7:0] _396;
    reg [7:0] f_pout;
    wire _3011;
    wire [23:0] _398;
    wire [2:0] _3007;
    reg _3018;
    wire [7:0] _3082;
    wire [7:0] _5244;
    assign _410 = { _406,
                    _409 };
    assign _419 = 8'b00000000;
    assign _439 = _373[127:120];
    assign _438 = _373[119:112];
    assign _437 = _373[111:104];
    assign _436 = _373[103:96];
    assign _435 = _373[95:88];
    assign _434 = _373[87:80];
    assign _433 = _373[79:72];
    assign _432 = _373[71:64];
    assign _431 = _373[63:56];
    assign _430 = _373[55:48];
    assign _429 = _373[47:40];
    assign _428 = _373[39:32];
    assign _427 = _373[31:24];
    assign _426 = _373[23:16];
    assign _425 = _373[15:8];
    assign _424 = _373[7:0];
    assign _422 = 4'b0000;
    assign _414 = _413[3:0];
    assign _3 = _414;
    always @(posedge _381) begin
        if (_379)
            _423 <= _422;
        else
            _423 <= _3;
    end
    always @* begin
        case (_423)
        0:
            _440 <= _424;
        1:
            _440 <= _425;
        2:
            _440 <= _426;
        3:
            _440 <= _427;
        4:
            _440 <= _428;
        5:
            _440 <= _429;
        6:
            _440 <= _430;
        7:
            _440 <= _431;
        8:
            _440 <= _432;
        9:
            _440 <= _433;
        10:
            _440 <= _434;
        11:
            _440 <= _435;
        12:
            _440 <= _436;
        13:
            _440 <= _437;
        14:
            _440 <= _438;
        default:
            _440 <= _439;
        endcase
    end
    assign _441 = _417 ? _440 : _420;
    assign _4 = _441;
    always @(posedge _381) begin
        if (_379)
            _420 <= _419;
        else
            _420 <= _4;
    end
    assign _564 = 3'b000;
    assign _594 = 3'b001;
    assign _595 = _593 ? _594 : _569;
    assign _567 = 3'b100;
    assign _566 = 3'b010;
    assign _568 = f_lane0_out ? _567 : _566;
    assign _569 = _562 ? _568 : _565;
    assign _596 = _547 ? _595 : _569;
    assign _598 = _446 ? _564 : _596;
    assign _600 = _444 ? _564 : _598;
    assign _7 = _600;
    always @(posedge _381) begin
        if (_379)
            _565 <= _564;
        else
            _565 <= _7;
    end
    assign _779 = { _769,
                    _772,
                    _775,
                    _778,
                    gnd,
                    _565 };
    assign _750 = _748 ? _594 : _725;
    assign _724 = f_lane1_out ? _567 : _566;
    assign _725 = _718 ? _724 : _721;
    assign _751 = _703 ? _750 : _725;
    assign _753 = _605 ? _564 : _751;
    assign _755 = _603 ? _564 : _753;
    assign _8 = _755;
    always @(posedge _381) begin
        if (_379)
            _721 <= _564;
        else
            _721 <= _8;
    end
    assign _767 = { _757,
                    _760,
                    _763,
                    _766,
                    gnd,
                    _721 };
    assign _780 = { _767,
                    _779 };
    assign _885 = 8'b00000001;
    assign _886 = _880 + _885;
    assign _881 = 8'b11111111;
    assign _882 = _880 == _881;
    assign _883 = ~ _882;
    assign _874 = ~ _811;
    assign _871 = _845 == _564;
    assign _872 = ~ _871;
    assign _868 = _451 | _769;
    assign _865 = ~ _813;
    assign _866 = _444 & _865;
    assign _867 = _866 & _365;
    assign _869 = _867 & _868;
    assign _873 = _869 & _872;
    assign _875 = _873 & _874;
    assign _864 = _858 & _863;
    assign _876 = _864 | _875;
    assign _877 = _876 | _38;
    assign _884 = _877 & _883;
    assign _887 = _884 ? _886 : _880;
    assign _889 = _15 ? _419 : _887;
    assign _10 = _889;
    always @(posedge _381) begin
        if (_379)
            _880 <= _419;
        else
            _880 <= _10;
    end
    assign _1000 = _994 + _885;
    assign _996 = _994 == _881;
    assign _997 = ~ _996;
    assign _988 = ~ _923;
    assign _985 = _957 == _564;
    assign _986 = ~ _985;
    assign _982 = _610 | _757;
    assign _979 = ~ _925;
    assign _980 = _603 & _979;
    assign _981 = _980 & _313;
    assign _983 = _981 & _982;
    assign _987 = _983 & _986;
    assign _989 = _987 & _988;
    assign _863 = _317 ? _862 : _860;
    assign _977 = _974 & _863;
    assign _978 = _976 | _977;
    assign _990 = _978 | _989;
    assign _991 = _990 | _37;
    assign _998 = _991 & _997;
    assign _1001 = _998 ? _1000 : _994;
    assign _1003 = _15 ? _419 : _1001;
    assign _11 = _1003;
    always @(posedge _381) begin
        if (_379)
            _994 <= _419;
        else
            _994 <= _11;
    end
    assign _1877 = _1871 + _885;
    assign _1873 = _1871 == _881;
    assign _1874 = ~ _1873;
    assign _1867 = _1864 & _860;
    assign _1868 = _1866 | _1867;
    assign _1875 = _1868 & _1874;
    assign _1878 = _1875 ? _1877 : _1871;
    assign _1880 = _15 ? _419 : _1878;
    assign _12 = _1880;
    always @(posedge _381) begin
        if (_379)
            _1871 <= _419;
        else
            _1871 <= _12;
    end
    assign _1892 = _1886 + _885;
    assign _1888 = _1886 == _881;
    assign _1889 = ~ _1888;
    assign _1890 = _1883 & _1889;
    assign _1893 = _1890 ? _1892 : _1886;
    assign _1895 = _15 ? _419 : _1893;
    assign _13 = _1895;
    always @(posedge _381) begin
        if (_379)
            _1886 <= _419;
        else
            _1886 <= _13;
    end
    assign _1919 = _1913 + _885;
    assign _1915 = _1913 == _881;
    assign _1916 = ~ _1915;
    assign _1917 = _1910 & _1916;
    assign _1920 = _1917 ? _1919 : _1913;
    assign _15 = host_drop_clear;
    assign _1922 = _15 ? _419 : _1920;
    assign _16 = _1922;
    always @(posedge _381) begin
        if (_379)
            _1913 <= _419;
        else
            _1913 <= _16;
    end
    assign _1923 = { _1913,
                     _1886,
                     _1871,
                     _994,
                     _880 };
    assign _1972 = 1'b0;
    assign _1974 = 1'b1;
    assign _1936 = _1837 & _1935;
    assign _1970 = _1936 & _1969;
    assign _1975 = _1970 ? _1974 : _1973;
    assign _1977 = _30 ? _1972 : _1975;
    assign _18 = _1977;
    always @(posedge _381) begin
        if (_379)
            _1973 <= _1972;
        else
            _1973 <= _18;
    end
    assign _1986 = { _1984,
                     _1985 };
    assign _2059 = _2055 ? _2047 : _2058;
    assign _2061 = _30 ? _564 : _2059;
    assign _23 = _2061;
    always @(posedge _381) begin
        if (_379)
            _2058 <= _564;
        else
            _2058 <= _23;
    end
    assign _2054 = ~ _2053;
    assign _2044 = _1991 ? _594 : _566;
    assign _2040 = 3'b011;
    assign _2041 = _2007 ? _2040 : _567;
    assign _2045 = _2002 ? _2044 : _2041;
    assign _2036 = 3'b101;
    assign _2035 = 3'b110;
    assign _2037 = _2021 ? _2036 : _2035;
    assign _2034 = 3'b111;
    assign _2038 = _2023 ? _2037 : _2034;
    assign _2046 = _2017 ? _2045 : _2038;
    assign _2022 = _215 & _317;
    assign _2018 = _372 | _55;
    assign _2019 = _2018 | _28;
    assign _2020 = _2019 | _187;
    assign _2021 = f_sweeping & _2020;
    assign _2023 = _2021 | _2022;
    assign _2031 = _2023 | _2030;
    assign _2013 = f_image_valid & _2012;
    assign _2014 = ~ _2013;
    assign _2015 = _395 & _2014;
    assign _2005 = _26[1:1];
    assign _2006 = _2005 & _1984;
    assign _26 = host_lane_we;
    assign _2003 = _26[0:0];
    assign _2004 = _2003 & _1985;
    assign _2007 = _2004 | _2006;
    assign _2016 = _2007 | _2015;
    assign _1999 = _1899 | _1998;
    assign _1995 = _55 & _1989;
    assign _2000 = _1995 & _1999;
    assign _1993 = ~ _1989;
    assign _28 = host_cov_re;
    assign _1992 = _55 | _28;
    assign _1994 = _1992 & _1993;
    assign _2001 = _1994 | _2000;
    assign _1990 = ~ _1989;
    assign _1987 = _372 | _369;
    assign _1991 = _1987 & _1990;
    assign _2002 = _1991 | _2001;
    assign _2017 = _2002 | _2016;
    assign _2032 = _2017 | _2031;
    assign _2047 = _2032 ? _2046 : _564;
    assign _2049 = _2047 == _564;
    assign _2050 = ~ _2049;
    assign _2055 = _2050 & _2054;
    assign _2063 = _2055 ? _1974 : _2053;
    assign _30 = host_err_clear;
    assign _2065 = _30 ? _1972 : _2063;
    assign _31 = _2065;
    always @(posedge _381) begin
        if (_379)
            _2053 <= _1972;
        else
            _2053 <= _31;
    end
    assign _1908 = _1904 == _1907;
    assign _1909 = ~ _1908;
    assign _1900 = _1896 & _1899;
    assign _1910 = _1900 & _1909;
    assign _2072 = _1910 ? _1974 : _2070;
    assign _2074 = _2067 ? _1972 : _2072;
    assign _33 = _2074;
    always @(posedge _381) begin
        if (_379)
            _2070 <= _1972;
        else
            _2070 <= _33;
    end
    assign _1883 = _86 & _1882;
    assign _2079 = _1883 ? _1974 : _2077;
    assign _2081 = _2067 ? _1972 : _2079;
    assign _35 = _2081;
    always @(posedge _381) begin
        if (_379)
            _2077 <= _1972;
        else
            _2077 <= _35;
    end
    assign _2120 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _2120;
    assign _37 = f_pkt_drop1;
    assign _2144 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _2144;
    assign _38 = f_pkt_drop0;
    assign _2151 = _38 | _37;
    assign _2149 = _318 & _862;
    assign _1865 = ~ _1864;
    assign _1858 = _1006 & f_eng_push;
    assign _1866 = _1858 & _1865;
    assign _975 = ~ _974;
    assign _971 = _892 & _970;
    assign _976 = _971 & _975;
    assign _2146 = _976 | _1866;
    assign _39 = _2146;
    assign _2147 = f_rx_push & _860;
    assign _2148 = _2147 | _39;
    assign _2150 = _2148 | _2149;
    assign _2152 = _2150 | _2151;
    assign _2157 = _2152 ? _1974 : _2155;
    assign _2159 = _2067 ? _1972 : _2157;
    assign _40 = _2159;
    always @(posedge _381) begin
        if (_379)
            _2155 <= _1972;
        else
            _2155 <= _40;
    end
    assign _2163 = _1386[61:61];
    assign _2164 = _1017 & _2163;
    assign _2169 = _2164 ? _1974 : _2167;
    assign _44 = host_irq_ack;
    assign _2171 = _44 ? _1972 : _2169;
    assign _2173 = _2067 ? _1972 : _2171;
    assign _45 = _2173;
    always @(posedge _381) begin
        if (_379)
            _2167 <= _1972;
        else
            _2167 <= _45;
    end
    assign _2202 = f_policy == _2201;
    assign _2204 = _2202 ? _1974 : _2162;
    assign _2200 = f_policy == _2929;
    assign _2206 = _2200 ? _1974 : _2204;
    assign _2207 = f_viol_now ? _2206 : _2162;
    assign _2208 = _1836 ? _2162 : _2207;
    assign _2175 = _1009 == _2286;
    assign _2209 = _2175 ? _2208 : _2162;
    assign _2211 = _2067 ? _1972 : _2209;
    assign _46 = _2211;
    always @(posedge _381) begin
        if (_379)
            _2162 <= _1972;
        else
            _2162 <= _46;
    end
    assign _2226 = ~ _2225;
    assign _48 = host_tx_wm;
    assign _2219 = { gnd,
                     _48 };
    assign _2220 = _2219 < _319;
    assign _2221 = ~ _2220;
    assign _50 = host_tx_wm_en;
    assign _2222 = _50 & _2221;
    assign _2214 = 5'b00001;
    assign _2212 = 5'b00000;
    assign _52 = host_rx_wm;
    assign _2213 = _52 == _2212;
    assign _2215 = _2213 ? _2214 : _52;
    assign _2216 = { gnd,
                     _2215 };
    assign _2217 = _146 < _2216;
    assign _2218 = ~ _2217;
    assign _2223 = _2218 | _2222;
    assign _2227 = _2223 | _2226;
    assign _2228 = _2227 | _2162;
    assign _2229 = _2228 | _2167;
    assign _2331 = ~ f_host_cov_we;
    assign _2330 = ~ _1998;
    assign _2332 = _2330 & _2331;
    assign _2329 = 32'b00000000000000000000000000000000;
    assign _2323 = ~ f_sweeping;
    assign _2321 = ~ _1899;
    assign _2319 = ~ _1998;
    assign _55 = host_cov_we;
    assign _2318 = _55 & _1989;
    assign _2320 = _2318 & _2319;
    assign _2322 = _2320 & _2321;
    assign f_host_cov_we = _2322 & _2323;
    assign _2325 = _1998 | f_host_cov_we;
    assign _2312 = _72[11:0];
    assign _2309 = _2302 < _2299;
    assign _2310 = _2284 & _2309;
    assign _2311 = _2310 ? _2299 : _2302;
    assign _2313 = _2311 < _2312;
    assign _2314 = _2313 ? _2312 : _2311;
    assign _2315 = _2295 ? _2311 : _2314;
    assign _2301 = 12'b000000000000;
    assign _2262 = 12'b111111111111;
    assign _2259 = _2257[11:0];
    assign _2256 = 13'b0000000000000;
    assign _2253 = 10'b0000000000;
    assign _2254 = { _2253,
                     _2250 };
    assign _2255 = _2246 - _2254;
    always @* begin
        case (f_winner)
        0:
            _2230 <= _1345;
        1:
            _2230 <= _1521;
        2:
            _2230 <= _1660;
        default:
            _2230 <= _1799;
        endcase
    end
    assign _56 = _2230;
    always @(posedge _381) begin
        if (_379)
            _2250 <= _564;
        else
            _2250 <= _56;
    end
    assign _2251 = { _2253,
                     _2250 };
    assign _2236 = 13'b1111111111111;
    assign _2235 = _2233[12:0];
    assign _2231 = 16'b0001111111111111;
    assign _2234 = _2231 < _2233;
    assign _2237 = _2234 ? _2236 : _2235;
    assign _57 = _2237;
    always @(posedge _381) begin
        if (_379)
            _2246 <= _2256;
        else
            _2246 <= _57;
    end
    assign _2252 = _2246 < _2251;
    assign _2257 = _2252 ? _2256 : _2255;
    assign _2243 = 13'b0111111111111;
    assign _2258 = _2243 < _2257;
    assign _2261 = _2258 ? _2262 : _2259;
    assign _2238 = 16'b1111111111111111;
    assign _2239 = _2233 == _2238;
    assign _58 = _2239;
    always @(posedge _381) begin
        if (_379)
            _2242 <= _1972;
        else
            _2242 <= _58;
    end
    assign _2263 = _2242 ? _2262 : _2261;
    assign _59 = _2263;
    always @(posedge _381) begin
        if (_379)
            _2302 <= _2301;
        else
            _2302 <= _59;
    end
    assign _2266 = _2233[11:0];
    always @* begin
        case (f_winner)
        0:
            _2232 <= _1062;
        1:
            _2232 <= _1435;
        2:
            _2232 <= _1574;
        default:
            _2232 <= _1713;
        endcase
    end
    always @* begin
        case (_2232)
        0:
            _2233 <= _1065;
        1:
            _2233 <= _1068;
        2:
            _2233 <= _1071;
        default:
            _2233 <= _1071;
        endcase
    end
    assign _2264 = 16'b0000111111111111;
    assign _2265 = _2264 < _2233;
    assign _2268 = _2265 ? _2262 : _2266;
    assign _60 = _2268;
    always @(posedge _381) begin
        if (_379)
            _2299 <= _2301;
        else
            _2299 <= _60;
    end
    assign _2303 = _2299 < _2302;
    assign _2304 = _2284 & _2303;
    assign _2305 = _2304 ? _2299 : _2302;
    assign _2296 = _72[23:12];
    assign _2306 = _2296 < _2305;
    assign _2307 = _2306 ? _2296 : _2305;
    assign _2295 = _2279 == _419;
    assign _2308 = _2295 ? _2305 : _2307;
    assign _2291 = _2289[7:0];
    assign _2286 = 2'b10;
    assign _2285 = 2'b01;
    assign _2270 = _1904 == _1907;
    assign _2269 = _1896 & _1899;
    assign _2271 = _2269 & _2270;
    assign _61 = _2271;
    always @(posedge _381) begin
        if (_379)
            _2284 <= _1972;
        else
            _2284 <= _61;
    end
    assign _2287 = _2284 ? _2286 : _2285;
    assign _2281 = 7'b0000000;
    assign _2288 = { _2281,
                     _2287 };
    assign _2279 = _72[31:24];
    assign _2280 = { gnd,
                     _2279 };
    assign _2289 = _2280 + _2288;
    assign _2290 = _2289[8:8];
    assign _2293 = _2290 ? _881 : _2291;
    assign _2316 = { _2293,
                     _2308,
                     _2315 };
    assign _63 = host_cov_wdata;
    assign _2317 = _1998 ? _2316 : _63;
    always @(posedge _381) begin
        if (_2325)
            _2326[_2278] <= _2317;
    end
    assign _64 = _1907;
    always @(posedge _381) begin
        if (_379)
            _2277 <= _419;
        else
            _2277 <= _64;
    end
    assign _1904 = { _1903,
                     f_winner };
    assign _65 = _1904;
    always @(posedge _381) begin
        if (_379)
            _1907 <= _419;
        else
            _1907 <= _65;
    end
    assign _67 = host_cov_addr;
    assign _2274 = _1899 ? _1907 : _67;
    assign _2272 = ~ _1899;
    assign _69 = host_cover_en;
    assign _1896 = _1836 & _69;
    assign _2273 = _1896 & _2272;
    assign _70 = _2273;
    always @(posedge _381) begin
        if (_379)
            _1899 <= _1972;
        else
            _1899 <= _70;
    end
    assign _71 = _1899;
    always @(posedge _381) begin
        if (_379)
            _1998 <= _1972;
        else
            _1998 <= _71;
    end
    assign _2278 = _1998 ? _2277 : _2274;
    assign _2327 = _2326[_2278];
    always @(posedge _381) begin
        if (_2332)
            _2333 <= _2327;
    end
    assign _72 = _2333;
    assign _2334 = ~ f_sweeping;
    assign _2335 = _1989 & _2334;
    assign _2337 = _2335 ? _72 : _2329;
    assign _2711 = _2342 == _2034;
    assign _2712 = _2339 & _2711;
    assign _2709 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _381) begin
        if (_379)
            _2713 <= _2709;
        else
            if (_2712)
                _2713 <= _85;
    end
    assign _2705 = _2342 == _2035;
    assign _2706 = _2339 & _2705;
    always @(posedge _381) begin
        if (_379)
            _2707 <= _2709;
        else
            if (_2706)
                _2707 <= _85;
    end
    assign _2699 = _2342 == _2036;
    assign _2700 = _2339 & _2699;
    always @(posedge _381) begin
        if (_379)
            _2701 <= _2709;
        else
            if (_2700)
                _2701 <= _85;
    end
    assign _2693 = _2342 == _567;
    assign _2694 = _2339 & _2693;
    always @(posedge _381) begin
        if (_379)
            _2695 <= _2709;
        else
            if (_2694)
                _2695 <= _85;
    end
    assign _2687 = _2342 == _2040;
    assign _2688 = _2339 & _2687;
    always @(posedge _381) begin
        if (_379)
            _2689 <= _2709;
        else
            if (_2688)
                _2689 <= _85;
    end
    assign _2681 = _2342 == _566;
    assign _2682 = _2339 & _2681;
    always @(posedge _381) begin
        if (_379)
            _2683 <= _2709;
        else
            if (_2682)
                _2683 <= _85;
    end
    assign _2675 = _2342 == _594;
    assign _2676 = _2339 & _2675;
    always @(posedge _381) begin
        if (_379)
            _2677 <= _2709;
        else
            if (_2676)
                _2677 <= _85;
    end
    assign _2344 = _2342 + _594;
    assign _2345 = _2339 ? _2344 : _2342;
    assign _75 = _2345;
    always @(posedge _381) begin
        if (_379)
            _2342 <= _564;
        else
            _2342 <= _75;
    end
    assign _2669 = _2342 == _564;
    assign _2670 = _2339 & _2669;
    assign _2636 = _2527 - _2632;
    assign _2353 = 29'b11111111111111111111111111111;
    assign _2352 = 29'b00000000000000000000000000000;
    assign _2355 = 29'b00000000000000000000000000001;
    assign _2356 = ts_hi_m1 + _2355;
    assign _2349 = ts_reg[2:0];
    assign _2351 = _2349 == _2034;
    assign _2357 = _2351 ? _2356 : ts_hi_m1;
    assign _76 = _2357;
    always @(posedge _381) begin
        if (_379)
            ts_hi_m1 <= _2353;
        else
            ts_hi_m1 <= _76;
    end
    assign _2634 = ts_reg[31:3];
    assign _2375 = _2362 + _594;
    assign _2371 = _2362 == _2034;
    assign _2372 = ~ _2371;
    assign _2369 = _1379[0:0];
    assign _2373 = _2369 & _2372;
    assign _2376 = _2373 ? _2375 : _2362;
    assign _2366 = _1379[0:0];
    assign _2367 = ~ _2366;
    assign _2364 = _1050[0:0];
    assign _2363 = f_chg_now[0:0];
    assign _2365 = _2363 & _2364;
    assign _2368 = _2365 & _2367;
    assign _2378 = _2368 ? _594 : _2376;
    assign _2359 = _1009 == _2285;
    assign _2379 = _2359 ? _2378 : _2362;
    assign _77 = _2379;
    always @(posedge _381) begin
        if (_379)
            _2362 <= _564;
        else
            _2362 <= _77;
    end
    assign _2625 = _1379[0:0];
    assign _2627 = _2625 ? _2362 : _564;
    assign _2396 = _2383 + _594;
    assign _2392 = _2383 == _2034;
    assign _2393 = ~ _2392;
    assign _2390 = _1379[1:1];
    assign _2394 = _2390 & _2393;
    assign _2397 = _2394 ? _2396 : _2383;
    assign _2387 = _1379[1:1];
    assign _2388 = ~ _2387;
    assign _2385 = _1050[1:1];
    assign _2384 = f_chg_now[1:1];
    assign _2386 = _2384 & _2385;
    assign _2389 = _2386 & _2388;
    assign _2399 = _2389 ? _594 : _2397;
    assign _2380 = _1009 == _2285;
    assign _2400 = _2380 ? _2399 : _2383;
    assign _78 = _2400;
    always @(posedge _381) begin
        if (_379)
            _2383 <= _564;
        else
            _2383 <= _78;
    end
    assign _2622 = _1379[1:1];
    assign _2624 = _2622 ? _2383 : _564;
    assign _2628 = _2584 ? _2627 : _2624;
    assign _2417 = _2404 + _594;
    assign _2413 = _2404 == _2034;
    assign _2414 = ~ _2413;
    assign _2411 = _1379[2:2];
    assign _2415 = _2411 & _2414;
    assign _2418 = _2415 ? _2417 : _2404;
    assign _2408 = _1379[2:2];
    assign _2409 = ~ _2408;
    assign _2406 = _1050[2:2];
    assign _2405 = f_chg_now[2:2];
    assign _2407 = _2405 & _2406;
    assign _2410 = _2407 & _2409;
    assign _2420 = _2410 ? _594 : _2418;
    assign _2401 = _1009 == _2285;
    assign _2421 = _2401 ? _2420 : _2404;
    assign _79 = _2421;
    always @(posedge _381) begin
        if (_379)
            _2404 <= _564;
        else
            _2404 <= _79;
    end
    assign _2618 = _1379[2:2];
    assign _2620 = _2618 ? _2404 : _564;
    assign _2438 = _2425 + _594;
    assign _2434 = _2425 == _2034;
    assign _2435 = ~ _2434;
    assign _2432 = _1379[3:3];
    assign _2436 = _2432 & _2435;
    assign _2439 = _2436 ? _2438 : _2425;
    assign _2429 = _1379[3:3];
    assign _2430 = ~ _2429;
    assign _2427 = _1050[3:3];
    assign _2426 = f_chg_now[3:3];
    assign _2428 = _2426 & _2427;
    assign _2431 = _2428 & _2430;
    assign _2441 = _2431 ? _594 : _2439;
    assign _2422 = _1009 == _2285;
    assign _2442 = _2422 ? _2441 : _2425;
    assign _80 = _2442;
    always @(posedge _381) begin
        if (_379)
            _2425 <= _564;
        else
            _2425 <= _80;
    end
    assign _2615 = _1379[3:3];
    assign _2617 = _2615 ? _2425 : _564;
    assign _2621 = _2587 ? _2620 : _2617;
    assign _2629 = _2586 ? _2628 : _2621;
    assign _2459 = _2446 + _594;
    assign _2455 = _2446 == _2034;
    assign _2456 = ~ _2455;
    assign _2453 = _1379[4:4];
    assign _2457 = _2453 & _2456;
    assign _2460 = _2457 ? _2459 : _2446;
    assign _2450 = _1379[4:4];
    assign _2451 = ~ _2450;
    assign _2448 = _1050[4:4];
    assign _2447 = f_chg_now[4:4];
    assign _2449 = _2447 & _2448;
    assign _2452 = _2449 & _2451;
    assign _2462 = _2452 ? _594 : _2460;
    assign _2443 = _1009 == _2285;
    assign _2463 = _2443 ? _2462 : _2446;
    assign _81 = _2463;
    always @(posedge _381) begin
        if (_379)
            _2446 <= _564;
        else
            _2446 <= _81;
    end
    assign _2610 = _1379[4:4];
    assign _2612 = _2610 ? _2446 : _564;
    assign _2480 = _2467 + _594;
    assign _2476 = _2467 == _2034;
    assign _2477 = ~ _2476;
    assign _2474 = _1379[5:5];
    assign _2478 = _2474 & _2477;
    assign _2481 = _2478 ? _2480 : _2467;
    assign _2471 = _1379[5:5];
    assign _2472 = ~ _2471;
    assign _2469 = _1050[5:5];
    assign _2468 = f_chg_now[5:5];
    assign _2470 = _2468 & _2469;
    assign _2473 = _2470 & _2472;
    assign _2483 = _2473 ? _594 : _2481;
    assign _2464 = _1009 == _2285;
    assign _2484 = _2464 ? _2483 : _2467;
    assign _82 = _2484;
    always @(posedge _381) begin
        if (_379)
            _2467 <= _564;
        else
            _2467 <= _82;
    end
    assign _2607 = _1379[5:5];
    assign _2609 = _2607 ? _2467 : _564;
    assign _2613 = _2591 ? _2612 : _2609;
    assign _2501 = _2488 + _594;
    assign _2497 = _2488 == _2034;
    assign _2498 = ~ _2497;
    assign _2495 = _1379[6:6];
    assign _2499 = _2495 & _2498;
    assign _2502 = _2499 ? _2501 : _2488;
    assign _2492 = _1379[6:6];
    assign _2493 = ~ _2492;
    assign _2490 = _1050[6:6];
    assign _2489 = f_chg_now[6:6];
    assign _2491 = _2489 & _2490;
    assign _2494 = _2491 & _2493;
    assign _2504 = _2494 ? _594 : _2502;
    assign _2485 = _1009 == _2285;
    assign _2505 = _2485 ? _2504 : _2488;
    assign _83 = _2505;
    always @(posedge _381) begin
        if (_379)
            _2488 <= _564;
        else
            _2488 <= _83;
    end
    assign _2603 = _1379[6:6];
    assign _2605 = _2603 ? _2488 : _564;
    assign _2522 = _2509 + _594;
    assign _2518 = _2509 == _2034;
    assign _2519 = ~ _2518;
    assign _2516 = _1379[7:7];
    assign _2520 = _2516 & _2519;
    assign _2523 = _2520 ? _2522 : _2509;
    assign _2513 = _1379[7:7];
    assign _2514 = ~ _2513;
    assign _2511 = _1050[7:7];
    assign _2510 = f_chg_now[7:7];
    assign _2512 = _2510 & _2511;
    assign _2515 = _2512 & _2514;
    assign _2525 = _2515 ? _594 : _2523;
    assign _2506 = _1009 == _2285;
    assign _2526 = _2506 ? _2525 : _2509;
    assign _84 = _2526;
    always @(posedge _381) begin
        if (_379)
            _2509 <= _564;
        else
            _2509 <= _84;
    end
    assign _2600 = _1379[7:7];
    assign _2602 = _2600 ? _2509 : _564;
    assign _2606 = _2594 ? _2605 : _2602;
    assign _2614 = _2593 ? _2613 : _2606;
    assign _2630 = _2590 ? _2629 : _2614;
    assign _2595 = _1409[7:7];
    assign _2594 = _1409[6:6];
    assign _2596 = _2594 | _2595;
    assign _2592 = _1409[5:5];
    assign _2591 = _1409[4:4];
    assign _2593 = _2591 | _2592;
    assign _2597 = _2593 | _2596;
    assign _2588 = _1409[3:3];
    assign _2587 = _1409[2:2];
    assign _2589 = _2587 | _2588;
    assign _2585 = _1409[1:1];
    assign _2584 = _1409[0:0];
    assign _2586 = _2584 | _2585;
    assign _2590 = _2586 | _2589;
    assign _2598 = _2590 | _2597;
    assign _2631 = _2598 ? _2630 : _564;
    assign _2573 = f_watch[0:0];
    assign _2572 = _1050[0:0];
    assign _2574 = _2572 & _2573;
    assign _2576 = _2574 ? _1264 : _564;
    assign _2568 = f_watch[1:1];
    assign _2567 = _1050[1:1];
    assign _2569 = _2567 & _2568;
    assign _2571 = _2569 ? _1243 : _564;
    assign _2577 = _2571 < _2576;
    assign _2578 = _2577 ? _2576 : _2571;
    assign _2561 = f_watch[2:2];
    assign _2560 = _1050[2:2];
    assign _2562 = _2560 & _2561;
    assign _2564 = _2562 ? _1220 : _564;
    assign _2556 = f_watch[3:3];
    assign _2555 = _1050[3:3];
    assign _2557 = _2555 & _2556;
    assign _2559 = _2557 ? _1199 : _564;
    assign _2565 = _2559 < _2564;
    assign _2566 = _2565 ? _2564 : _2559;
    assign _2579 = _2566 < _2578;
    assign _2580 = _2579 ? _2578 : _2566;
    assign _2547 = f_watch[4:4];
    assign _2546 = _1050[4:4];
    assign _2548 = _2546 & _2547;
    assign _2550 = _2548 ? _1174 : _564;
    assign _2542 = f_watch[5:5];
    assign _2541 = _1050[5:5];
    assign _2543 = _2541 & _2542;
    assign _2545 = _2543 ? _1153 : _564;
    assign _2551 = _2545 < _2550;
    assign _2552 = _2551 ? _2550 : _2545;
    assign _2535 = f_watch[6:6];
    assign _2534 = _1050[6:6];
    assign _2536 = _2534 & _2535;
    assign _2538 = _2536 ? _1130 : _564;
    assign _2530 = f_watch[7:7];
    assign _2529 = _1050[7:7];
    assign _2531 = _2529 & _2530;
    assign _2533 = _2531 ? _1109 : _564;
    assign _2539 = _2533 < _2538;
    assign _2540 = _2539 ? _2538 : _2533;
    assign _2553 = _2540 < _2552;
    assign _2554 = _2553 ? _2552 : _2540;
    assign _2581 = _2554 < _2580;
    assign _2582 = _2581 ? _2580 : _2554;
    assign _2583 = f_unexp_now ? _2582 : _564;
    assign _2632 = f_amb_now ? _2631 : _2583;
    assign _2527 = ts_reg[2:0];
    assign _2633 = _2527 < _2632;
    assign _2635 = _2633 ? ts_hi_m1 : _2634;
    assign _2637 = { _2635,
                     _2636 };
    assign _2641 = { _2637,
                     _1903,
                     _2640,
                     _1037 };
    always @(posedge _381) begin
        if (_379)
            _2644 <= _2709;
        else
            _2644 <= _2641;
    end
    assign _85 = _2644;
    always @(posedge _381) begin
        if (_379)
            _2671 <= _2709;
        else
            if (_2670)
                _2671 <= _85;
    end
    assign _2664 = _2662 + _594;
    assign _2653 = 4'b0001;
    assign _2654 = _87 + _2653;
    assign _2652 = _87 - _2653;
    assign _2655 = _2339 ? _2654 : _2652;
    assign _1881 = 4'b1000;
    assign _1882 = _87 == _1881;
    assign _2338 = ~ _1882;
    always @(posedge _381) begin
        if (_379)
            _2647 <= _1972;
        else
            _2647 <= f_viol_now;
    end
    assign _86 = _2647;
    assign _2339 = _86 & _2338;
    assign _2650 = _2339 ^ _2649;
    assign _2656 = _2650 ? _2655 : _87;
    always @(posedge _381) begin
        if (_379)
            _2659 <= _422;
        else
            _2659 <= _2656;
    end
    assign _87 = _2659;
    assign _2225 = _87 == _422;
    assign _2648 = ~ _2225;
    assign _89 = host_vlog_pop;
    assign _2649 = _89 & _2648;
    assign _2665 = _2649 ? _2664 : _2662;
    assign _90 = _2665;
    always @(posedge _381) begin
        if (_379)
            _2662 <= _564;
        else
            _2662 <= _90;
    end
    always @* begin
        case (_2662)
        0:
            _2714 <= _2671;
        1:
            _2714 <= _2677;
        2:
            _2714 <= _2683;
        3:
            _2714 <= _2689;
        4:
            _2714 <= _2695;
        5:
            _2714 <= _2701;
        6:
            _2714 <= _2707;
        default:
            _2714 <= _2713;
        endcase
    end
    assign _2921 = 5'b11111;
    assign _2922 = _2721 == _2921;
    assign _2923 = _2718 & _2922;
    always @(posedge _381) begin
        if (_379)
            _2924 <= _419;
        else
            if (_2923)
                _2924 <= _262;
    end
    assign _2915 = 5'b11110;
    assign _2916 = _2721 == _2915;
    assign _2917 = _2718 & _2916;
    always @(posedge _381) begin
        if (_379)
            _2918 <= _419;
        else
            if (_2917)
                _2918 <= _262;
    end
    assign _2909 = 5'b11101;
    assign _2910 = _2721 == _2909;
    assign _2911 = _2718 & _2910;
    always @(posedge _381) begin
        if (_379)
            _2912 <= _419;
        else
            if (_2911)
                _2912 <= _262;
    end
    assign _2903 = 5'b11100;
    assign _2904 = _2721 == _2903;
    assign _2905 = _2718 & _2904;
    always @(posedge _381) begin
        if (_379)
            _2906 <= _419;
        else
            if (_2905)
                _2906 <= _262;
    end
    assign _2897 = 5'b11011;
    assign _2898 = _2721 == _2897;
    assign _2899 = _2718 & _2898;
    always @(posedge _381) begin
        if (_379)
            _2900 <= _419;
        else
            if (_2899)
                _2900 <= _262;
    end
    assign _2891 = 5'b11010;
    assign _2892 = _2721 == _2891;
    assign _2893 = _2718 & _2892;
    always @(posedge _381) begin
        if (_379)
            _2894 <= _419;
        else
            if (_2893)
                _2894 <= _262;
    end
    assign _2885 = 5'b11001;
    assign _2886 = _2721 == _2885;
    assign _2887 = _2718 & _2886;
    always @(posedge _381) begin
        if (_379)
            _2888 <= _419;
        else
            if (_2887)
                _2888 <= _262;
    end
    assign _2879 = 5'b11000;
    assign _2880 = _2721 == _2879;
    assign _2881 = _2718 & _2880;
    always @(posedge _381) begin
        if (_379)
            _2882 <= _419;
        else
            if (_2881)
                _2882 <= _262;
    end
    assign _2873 = 5'b10111;
    assign _2874 = _2721 == _2873;
    assign _2875 = _2718 & _2874;
    always @(posedge _381) begin
        if (_379)
            _2876 <= _419;
        else
            if (_2875)
                _2876 <= _262;
    end
    assign _2867 = 5'b10110;
    assign _2868 = _2721 == _2867;
    assign _2869 = _2718 & _2868;
    always @(posedge _381) begin
        if (_379)
            _2870 <= _419;
        else
            if (_2869)
                _2870 <= _262;
    end
    assign _2861 = 5'b10101;
    assign _2862 = _2721 == _2861;
    assign _2863 = _2718 & _2862;
    always @(posedge _381) begin
        if (_379)
            _2864 <= _419;
        else
            if (_2863)
                _2864 <= _262;
    end
    assign _2855 = 5'b10100;
    assign _2856 = _2721 == _2855;
    assign _2857 = _2718 & _2856;
    always @(posedge _381) begin
        if (_379)
            _2858 <= _419;
        else
            if (_2857)
                _2858 <= _262;
    end
    assign _2849 = 5'b10011;
    assign _2850 = _2721 == _2849;
    assign _2851 = _2718 & _2850;
    always @(posedge _381) begin
        if (_379)
            _2852 <= _419;
        else
            if (_2851)
                _2852 <= _262;
    end
    assign _2843 = 5'b10010;
    assign _2844 = _2721 == _2843;
    assign _2845 = _2718 & _2844;
    always @(posedge _381) begin
        if (_379)
            _2846 <= _419;
        else
            if (_2845)
                _2846 <= _262;
    end
    assign _2837 = 5'b10001;
    assign _2838 = _2721 == _2837;
    assign _2839 = _2718 & _2838;
    always @(posedge _381) begin
        if (_379)
            _2840 <= _419;
        else
            if (_2839)
                _2840 <= _262;
    end
    assign _2831 = 5'b10000;
    assign _2832 = _2721 == _2831;
    assign _2833 = _2718 & _2832;
    always @(posedge _381) begin
        if (_379)
            _2834 <= _419;
        else
            if (_2833)
                _2834 <= _262;
    end
    assign _2825 = 5'b01111;
    assign _2826 = _2721 == _2825;
    assign _2827 = _2718 & _2826;
    always @(posedge _381) begin
        if (_379)
            _2828 <= _419;
        else
            if (_2827)
                _2828 <= _262;
    end
    assign _2819 = 5'b01110;
    assign _2820 = _2721 == _2819;
    assign _2821 = _2718 & _2820;
    always @(posedge _381) begin
        if (_379)
            _2822 <= _419;
        else
            if (_2821)
                _2822 <= _262;
    end
    assign _2813 = 5'b01101;
    assign _2814 = _2721 == _2813;
    assign _2815 = _2718 & _2814;
    always @(posedge _381) begin
        if (_379)
            _2816 <= _419;
        else
            if (_2815)
                _2816 <= _262;
    end
    assign _2807 = 5'b01100;
    assign _2808 = _2721 == _2807;
    assign _2809 = _2718 & _2808;
    always @(posedge _381) begin
        if (_379)
            _2810 <= _419;
        else
            if (_2809)
                _2810 <= _262;
    end
    assign _2801 = 5'b01011;
    assign _2802 = _2721 == _2801;
    assign _2803 = _2718 & _2802;
    always @(posedge _381) begin
        if (_379)
            _2804 <= _419;
        else
            if (_2803)
                _2804 <= _262;
    end
    assign _2795 = 5'b01010;
    assign _2796 = _2721 == _2795;
    assign _2797 = _2718 & _2796;
    always @(posedge _381) begin
        if (_379)
            _2798 <= _419;
        else
            if (_2797)
                _2798 <= _262;
    end
    assign _2789 = 5'b01001;
    assign _2790 = _2721 == _2789;
    assign _2791 = _2718 & _2790;
    always @(posedge _381) begin
        if (_379)
            _2792 <= _419;
        else
            if (_2791)
                _2792 <= _262;
    end
    assign _2783 = 5'b01000;
    assign _2784 = _2721 == _2783;
    assign _2785 = _2718 & _2784;
    always @(posedge _381) begin
        if (_379)
            _2786 <= _419;
        else
            if (_2785)
                _2786 <= _262;
    end
    assign _2777 = 5'b00111;
    assign _2778 = _2721 == _2777;
    assign _2779 = _2718 & _2778;
    always @(posedge _381) begin
        if (_379)
            _2780 <= _419;
        else
            if (_2779)
                _2780 <= _262;
    end
    assign _2771 = 5'b00110;
    assign _2772 = _2721 == _2771;
    assign _2773 = _2718 & _2772;
    always @(posedge _381) begin
        if (_379)
            _2774 <= _419;
        else
            if (_2773)
                _2774 <= _262;
    end
    assign _2765 = 5'b00101;
    assign _2766 = _2721 == _2765;
    assign _2767 = _2718 & _2766;
    always @(posedge _381) begin
        if (_379)
            _2768 <= _419;
        else
            if (_2767)
                _2768 <= _262;
    end
    assign _2759 = 5'b00100;
    assign _2760 = _2721 == _2759;
    assign _2761 = _2718 & _2760;
    always @(posedge _381) begin
        if (_379)
            _2762 <= _419;
        else
            if (_2761)
                _2762 <= _262;
    end
    assign _2753 = 5'b00011;
    assign _2754 = _2721 == _2753;
    assign _2755 = _2718 & _2754;
    always @(posedge _381) begin
        if (_379)
            _2756 <= _419;
        else
            if (_2755)
                _2756 <= _262;
    end
    assign _2747 = 5'b00010;
    assign _2748 = _2721 == _2747;
    assign _2749 = _2718 & _2748;
    always @(posedge _381) begin
        if (_379)
            _2750 <= _419;
        else
            if (_2749)
                _2750 <= _262;
    end
    assign _2742 = _2721 == _2214;
    assign _2743 = _2718 & _2742;
    always @(posedge _381) begin
        if (_379)
            _2744 <= _419;
        else
            if (_2743)
                _2744 <= _262;
    end
    assign _2723 = _2721 + _2214;
    assign _2724 = _2718 ? _2723 : _2721;
    assign _93 = _2724;
    always @(posedge _381) begin
        if (_379)
            _2721 <= _2212;
        else
            _2721 <= _93;
    end
    assign _2736 = _2721 == _2212;
    assign _2737 = _2718 & _2736;
    always @(posedge _381) begin
        if (_379)
            _2738 <= _419;
        else
            if (_2737)
                _2738 <= _262;
    end
    assign _2731 = _2729 + _2214;
    assign _2732 = _2726 ? _2731 : _2729;
    assign _94 = _2732;
    always @(posedge _381) begin
        if (_379)
            _2729 <= _2212;
        else
            _2729 <= _94;
    end
    always @* begin
        case (_2729)
        0:
            _2925 <= _2738;
        1:
            _2925 <= _2744;
        2:
            _2925 <= _2750;
        3:
            _2925 <= _2756;
        4:
            _2925 <= _2762;
        5:
            _2925 <= _2768;
        6:
            _2925 <= _2774;
        7:
            _2925 <= _2780;
        8:
            _2925 <= _2786;
        9:
            _2925 <= _2792;
        10:
            _2925 <= _2798;
        11:
            _2925 <= _2804;
        12:
            _2925 <= _2810;
        13:
            _2925 <= _2816;
        14:
            _2925 <= _2822;
        15:
            _2925 <= _2828;
        16:
            _2925 <= _2834;
        17:
            _2925 <= _2840;
        18:
            _2925 <= _2846;
        19:
            _2925 <= _2852;
        20:
            _2925 <= _2858;
        21:
            _2925 <= _2864;
        22:
            _2925 <= _2870;
        23:
            _2925 <= _2876;
        24:
            _2925 <= _2882;
        25:
            _2925 <= _2888;
        26:
            _2925 <= _2894;
        27:
            _2925 <= _2900;
        28:
            _2925 <= _2906;
        29:
            _2925 <= _2912;
        30:
            _2925 <= _2918;
        default:
            _2925 <= _2924;
        endcase
    end
    assign _2926 = 32'b00000000000000000000000000000001;
    assign _2927 = ts_reg + _2926;
    assign _98 = _2927;
    always @(posedge _381) begin
        if (_379)
            ts_reg <= _2329;
        else
            ts_reg <= _98;
    end
    assign _2929 = 2'b00;
    assign _2638 = { _2189,
                     f_unexp_now };
    assign _2640 = f_amb_now ? _2929 : _2638;
    always @(posedge _381) begin
        if (_379)
            _2930 <= _2929;
        else
            _2930 <= _2640;
    end
    always @(posedge _381) begin
        if (_379)
            _2933 <= _1972;
        else
            _2933 <= f_viol_now;
    end
    always @(posedge _381) begin
        if (_379)
            _2936 <= _2929;
        else
            _2936 <= f_winner;
    end
    always @(posedge _381) begin
        if (_379)
            _2939 <= _1972;
        else
            _2939 <= _1836;
    end
    assign _2940 = _1386[60:60];
    assign _2941 = f_in_eval & _2940;
    assign _2942 = ~ _1989;
    assign _3083 = _111 & _3082;
    assign _3084 = ~ _3083;
    assign _2964 = _1386[23:16];
    assign _2962 = _1403[86:79];
    assign _2961 = _1397[86:79];
    assign _2960 = _1391[86:79];
    assign _2959 = _1033[86:79];
    always @* begin
        case (f_winner)
        0:
            _2963 <= _2959;
        1:
            _2963 <= _2960;
        2:
            _2963 <= _2961;
        default:
            _2963 <= _2962;
        endcase
    end
    assign _2965 = _1017 ? _2964 : _2963;
    assign _2966 = _2965 & _2956;
    assign _2957 = ~ _2956;
    assign _2958 = f_poe & _2957;
    assign _2967 = _2958 | _2966;
    assign _3001 = _2967 | _3000;
    assign _3002 = _2946 ? _3001 : f_poe;
    assign _3004 = _388 ? _419 : _3002;
    assign _3006 = _2067 ? _419 : _3004;
    assign _108 = _3006;
    always @(posedge _381) begin
        if (_379)
            f_poe <= _419;
        else
            f_poe <= _108;
    end
    assign _3085 = f_poe & _3084;
    assign _111 = host_open_drain;
    assign _5243 = ~ _111;
    assign _3080 = f_lane1_out & _3074;
    assign _3079 = ~ f_lane1_out;
    assign _3077 = ~ f_lane0_out;
    assign _3078 = _3077 & _3074;
    assign _3076 = f_lane0_out & _3074;
    assign _3075 = ~ f_lane0_out;
    assign _3074 = f_pout[0:0];
    assign _3073 = _398[2:0];
    always @* begin
        case (_3073)
        0:
            _3081 <= _3074;
        1:
            _3081 <= f_lane0_out;
        2:
            _3081 <= _3075;
        3:
            _3081 <= _3076;
        4:
            _3081 <= _3078;
        5:
            _3081 <= f_lane1_out;
        6:
            _3081 <= _3079;
        default:
            _3081 <= _3080;
        endcase
    end
    assign _3071 = f_lane1_out & _3065;
    assign _3070 = ~ f_lane1_out;
    assign _3068 = ~ f_lane0_out;
    assign _3069 = _3068 & _3065;
    assign _3067 = f_lane0_out & _3065;
    assign _3066 = ~ f_lane0_out;
    assign _3065 = f_pout[1:1];
    assign _3064 = _398[5:3];
    always @* begin
        case (_3064)
        0:
            _3072 <= _3065;
        1:
            _3072 <= f_lane0_out;
        2:
            _3072 <= _3066;
        3:
            _3072 <= _3067;
        4:
            _3072 <= _3069;
        5:
            _3072 <= f_lane1_out;
        6:
            _3072 <= _3070;
        default:
            _3072 <= _3071;
        endcase
    end
    assign _3062 = f_lane1_out & _3056;
    assign _3061 = ~ f_lane1_out;
    assign _3059 = ~ f_lane0_out;
    assign _3060 = _3059 & _3056;
    assign _3058 = f_lane0_out & _3056;
    assign _3057 = ~ f_lane0_out;
    assign _3056 = f_pout[2:2];
    assign _3055 = _398[8:6];
    always @* begin
        case (_3055)
        0:
            _3063 <= _3056;
        1:
            _3063 <= f_lane0_out;
        2:
            _3063 <= _3057;
        3:
            _3063 <= _3058;
        4:
            _3063 <= _3060;
        5:
            _3063 <= f_lane1_out;
        6:
            _3063 <= _3061;
        default:
            _3063 <= _3062;
        endcase
    end
    assign _3053 = f_lane1_out & _3047;
    assign _3052 = ~ f_lane1_out;
    assign _3050 = ~ f_lane0_out;
    assign _3051 = _3050 & _3047;
    assign _3049 = f_lane0_out & _3047;
    assign _3048 = ~ f_lane0_out;
    assign _3047 = f_pout[3:3];
    assign _3046 = _398[11:9];
    always @* begin
        case (_3046)
        0:
            _3054 <= _3047;
        1:
            _3054 <= f_lane0_out;
        2:
            _3054 <= _3048;
        3:
            _3054 <= _3049;
        4:
            _3054 <= _3051;
        5:
            _3054 <= f_lane1_out;
        6:
            _3054 <= _3052;
        default:
            _3054 <= _3053;
        endcase
    end
    assign _3044 = f_lane1_out & _3038;
    assign _3043 = ~ f_lane1_out;
    assign _3041 = ~ f_lane0_out;
    assign _3042 = _3041 & _3038;
    assign _3040 = f_lane0_out & _3038;
    assign _3039 = ~ f_lane0_out;
    assign _3038 = f_pout[4:4];
    assign _3037 = _398[14:12];
    always @* begin
        case (_3037)
        0:
            _3045 <= _3038;
        1:
            _3045 <= f_lane0_out;
        2:
            _3045 <= _3039;
        3:
            _3045 <= _3040;
        4:
            _3045 <= _3042;
        5:
            _3045 <= f_lane1_out;
        6:
            _3045 <= _3043;
        default:
            _3045 <= _3044;
        endcase
    end
    assign _3035 = f_lane1_out & _3029;
    assign _3034 = ~ f_lane1_out;
    assign _3032 = ~ f_lane0_out;
    assign _3033 = _3032 & _3029;
    assign _3031 = f_lane0_out & _3029;
    assign _3030 = ~ f_lane0_out;
    assign _3029 = f_pout[5:5];
    assign _3028 = _398[17:15];
    always @* begin
        case (_3028)
        0:
            _3036 <= _3029;
        1:
            _3036 <= f_lane0_out;
        2:
            _3036 <= _3030;
        3:
            _3036 <= _3031;
        4:
            _3036 <= _3033;
        5:
            _3036 <= f_lane1_out;
        6:
            _3036 <= _3034;
        default:
            _3036 <= _3035;
        endcase
    end
    assign _3026 = f_lane1_out & _3020;
    assign _3025 = ~ f_lane1_out;
    assign _3023 = ~ f_lane0_out;
    assign _3024 = _3023 & _3020;
    assign _3022 = f_lane0_out & _3020;
    assign _3021 = ~ f_lane0_out;
    assign _3020 = f_pout[6:6];
    assign _3019 = _398[20:18];
    always @* begin
        case (_3019)
        0:
            _3027 <= _3020;
        1:
            _3027 <= f_lane0_out;
        2:
            _3027 <= _3021;
        3:
            _3027 <= _3022;
        4:
            _3027 <= _3024;
        5:
            _3027 <= f_lane1_out;
        6:
            _3027 <= _3025;
        default:
            _3027 <= _3026;
        endcase
    end
    assign _3017 = f_lane1_out & _3011;
    assign _3016 = ~ f_lane1_out;
    assign _3014 = ~ f_lane0_out;
    assign _3015 = _3014 & _3011;
    assign _3013 = f_lane0_out & _3011;
    assign _3012 = ~ f_lane0_out;
    assign _5235 = { _5233,
                     _5232 };
    assign _5232 = _1313[0:0];
    assign _5233 = { _5232,
                     _5232 };
    assign _5234 = { _5233,
                     _5233 };
    assign _5236 = { _5234,
                     _5235 };
    assign _5237 = { _5236,
                     _5232 };
    assign _5238 = _5237 & _3000;
    assign _2998 = _2994 & _2992;
    assign _2997 = _2994 & _2990;
    assign _2996 = _2994 & _2987;
    assign _2994 = ~ _2981;
    assign _2995 = _2994 & _2984;
    assign _2992 = _2989 & _2986;
    assign _2993 = _2981 & _2992;
    assign _2989 = ~ _2982;
    assign _2990 = _2989 & _2983;
    assign _2991 = _2981 & _2990;
    assign _2986 = ~ _2983;
    assign _2987 = _2982 & _2986;
    assign _2988 = _2981 & _2987;
    assign _2983 = _2980[0:0];
    assign _2982 = _2980[1:1];
    assign _2984 = _2982 & _2983;
    assign _2981 = _2980[2:2];
    assign _2985 = _2981 & _2984;
    assign _2999 = { _2985,
                     _2988,
                     _2991,
                     _2993,
                     _2995,
                     _2996,
                     _2997,
                     _2998 };
    assign _2968 = ~ _1017;
    assign _2974 = _2968 & _2973;
    assign _3000 = _2974 ? _2999 : _419;
    assign _5230 = ~ _3000;
    assign _5226 = _1386[15:8];
    assign _5224 = _1403[78:71];
    assign _5223 = _1397[78:71];
    assign _5222 = _1391[78:71];
    assign _5221 = _1033[78:71];
    always @* begin
        case (f_winner)
        0:
            _5225 <= _5221;
        1:
            _5225 <= _5222;
        2:
            _5225 <= _5223;
        default:
            _5225 <= _5224;
        endcase
    end
    assign _5227 = _1017 ? _5226 : _5225;
    assign _5228 = _5227 & _2956;
    assign _2955 = _1386[7:0];
    assign _2953 = _1403[70:63];
    assign _2952 = _1397[70:63];
    assign _2951 = _1391[70:63];
    assign _2950 = _1033[70:63];
    always @* begin
        case (f_winner)
        0:
            _2954 <= _2950;
        1:
            _2954 <= _2951;
        2:
            _2954 <= _2952;
        default:
            _2954 <= _2953;
        endcase
    end
    assign _2956 = _1017 ? _2955 : _2954;
    assign _5219 = ~ _2956;
    assign _5220 = f_pout & _5219;
    assign _5229 = _5220 | _5228;
    assign _5231 = _5229 & _5230;
    assign _5239 = _5231 | _5238;
    assign _2944 = _1334 == _2929;
    assign _2945 = _2944 | _1336;
    assign _2946 = _1837 & _2945;
    assign _5240 = _2946 ? _5239 : f_pout;
    assign _2010 = { gnd,
                     _170 };
    assign _2011 = _2010 < _403;
    assign _2008 = { gnd,
                     _168 };
    assign _2009 = _2008 < _403;
    assign _2012 = _2009 & _2011;
    assign _113 = host_crc_expect;
    assign _5212 = 32'b11111111111111111111111111111111;
    assign _3200 = 32'b11101101101110001000001100100000;
    assign _3198 = _3192[31:1];
    assign _3199 = { _1972,
                     _3198 };
    assign _3201 = _3199 ^ _3200;
    assign _3195 = _3192[31:1];
    assign _3196 = { _1972,
                     _3195 };
    assign _3188 = _3182[31:1];
    assign _3189 = { _1972,
                     _3188 };
    assign _3191 = _3189 ^ _3200;
    assign _3185 = _3182[31:1];
    assign _3186 = { _1972,
                     _3185 };
    assign _3178 = _3172[31:1];
    assign _3179 = { _1972,
                     _3178 };
    assign _3181 = _3179 ^ _3200;
    assign _3175 = _3172[31:1];
    assign _3176 = { _1972,
                     _3175 };
    assign _3168 = _3162[31:1];
    assign _3169 = { _1972,
                     _3168 };
    assign _3171 = _3169 ^ _3200;
    assign _3165 = _3162[31:1];
    assign _3166 = { _1972,
                     _3165 };
    assign _3158 = _3152[31:1];
    assign _3159 = { _1972,
                     _3158 };
    assign _3161 = _3159 ^ _3200;
    assign _3155 = _3152[31:1];
    assign _3156 = { _1972,
                     _3155 };
    assign _3148 = _3142[31:1];
    assign _3149 = { _1972,
                     _3148 };
    assign _3151 = _3149 ^ _3200;
    assign _3145 = _3142[31:1];
    assign _3146 = { _1972,
                     _3145 };
    assign _3138 = _3132[31:1];
    assign _3139 = { _1972,
                     _3138 };
    assign _3141 = _3139 ^ _3200;
    assign _3135 = _3132[31:1];
    assign _3136 = { _1972,
                     _3135 };
    assign _3128 = _3122[31:1];
    assign _3129 = { _1972,
                     _3128 };
    assign _3131 = _3129 ^ _3200;
    assign _3125 = _3122[31:1];
    assign _3126 = { _1972,
                     _3125 };
    assign _3119 = _373[127:120];
    assign _3118 = _373[119:112];
    assign _3117 = _373[111:104];
    assign _3116 = _373[103:96];
    assign _3115 = _373[95:88];
    assign _3114 = _373[87:80];
    assign _3113 = _373[79:72];
    assign _3112 = _373[71:64];
    assign _3111 = _373[63:56];
    assign _3110 = _373[55:48];
    assign _3109 = _373[47:40];
    assign _3108 = _373[39:32];
    assign _3107 = _373[31:24];
    assign _3106 = _373[23:16];
    assign _3105 = _373[15:8];
    assign _3104 = _373[7:0];
    assign _3101 = 13'b0000000000001;
    assign _3102 = f_sw_cnt - _3101;
    assign _3103 = _3102[3:0];
    always @* begin
        case (_3103)
        0:
            _3120 <= _3104;
        1:
            _3120 <= _3105;
        2:
            _3120 <= _3106;
        3:
            _3120 <= _3107;
        4:
            _3120 <= _3108;
        5:
            _3120 <= _3109;
        6:
            _3120 <= _3110;
        7:
            _3120 <= _3111;
        8:
            _3120 <= _3112;
        9:
            _3120 <= _3113;
        10:
            _3120 <= _3114;
        11:
            _3120 <= _3115;
        12:
            _3120 <= _3116;
        13:
            _3120 <= _3117;
        14:
            _3120 <= _3118;
        default:
            _3120 <= _3119;
        endcase
    end
    assign _3100 = 24'b000000000000000000000000;
    assign _3121 = { _3100,
                     _3120 };
    assign _3098 = f_sw_cnt == _2256;
    assign _3099 = ~ _3098;
    assign _3203 = _3099 ? _3202 : _3093;
    assign _3093 = _3088 ? _5212 : _3091;
    assign _3204 = f_sweeping ? _3203 : _3093;
    assign _114 = _3204;
    always @(posedge _381) begin
        if (_379)
            _3091 <= _5212;
        else
            _3091 <= _114;
    end
    assign _3122 = _3091 ^ _3121;
    assign _3123 = _3122[0:0];
    assign _3132 = _3123 ? _3131 : _3126;
    assign _3133 = _3132[0:0];
    assign _3142 = _3133 ? _3141 : _3136;
    assign _3143 = _3142[0:0];
    assign _3152 = _3143 ? _3151 : _3146;
    assign _3153 = _3152[0:0];
    assign _3162 = _3153 ? _3161 : _3156;
    assign _3163 = _3162[0:0];
    assign _3172 = _3163 ? _3171 : _3166;
    assign _3173 = _3172[0:0];
    assign _3182 = _3173 ? _3181 : _3176;
    assign _3183 = _3182[0:0];
    assign _3192 = _3183 ? _3191 : _3186;
    assign _3193 = _3192[0:0];
    assign _3202 = _3193 ? _3201 : _3196;
    assign _5213 = _3202 ^ _5212;
    assign f_sw_match = _5213 == _113;
    assign _5215 = f_sw_last ? f_sw_match : _5211;
    assign _5217 = _5199 ? _1972 : _5215;
    assign _5206 = f_store_we | _116;
    assign _5207 = _5206 | f_spec_we;
    assign _5209 = _5207 ? _1972 : f_image_valid;
    assign _5211 = _3088 ? _1972 : _5209;
    assign f_sw_last = f_sw_cnt == _2026;
    assign _5202 = f_sw_last ? _1972 : _5195;
    assign _116 = host_crc_expect_we;
    assign _5196 = _395 | _372;
    assign _5197 = _5196 | _116;
    assign _5198 = _5197 | f_spec_we;
    assign _5199 = f_sweeping & _5198;
    assign _5204 = _5199 ? _1972 : _5202;
    assign _3087 = ~ f_sweeping;
    assign _5188 = _1017 ? _2286 : _1009;
    assign _5184 = _3852 ? _2285 : _1009;
    assign _2201 = 2'b11;
    assign _5175 = f_policy == _2201;
    assign _5177 = _5175 ? _2929 : _1009;
    assign _5174 = f_policy == _2286;
    assign _5179 = _5174 ? _2285 : _5177;
    assign _5173 = f_policy == _2929;
    assign _5181 = _5173 ? _2929 : _5179;
    assign _5182 = f_viol_now ? _5181 : _1009;
    assign _1831 = f_chgmask3 & f_multi_eff;
    assign _1833 = _1831 == _419;
    assign _1824 = _1781 == _2238;
    assign _1819 = 16'b0000000000000000;
    assign _1820 = _1781 == _1819;
    assign _1821 = _1820 & _1801;
    assign _1818 = _1717 == _1777;
    assign _1822 = _1818 | _1821;
    assign _1825 = _1716 ? _1824 : _1822;
    assign _1815 = _1323[3:0];
    assign _1817 = _1815 == _422;
    assign _1826 = _1817 | _1825;
    assign _1813 = _1781 == _2238;
    assign _1809 = _1781 == _1819;
    assign _1810 = _1809 & _1801;
    assign _1807 = _1717 == _1777;
    assign _1811 = _1807 | _1810;
    assign _1814 = _1716 ? _1813 : _1811;
    assign _1805 = _1768 == _2238;
    always @(posedge _381) begin
        if (_379)
            _1799 <= _564;
        else
            _1799 <= _1760;
    end
    assign _1800 = { _2256,
                     _1799 };
    assign _1801 = _1714 < _1800;
    assign _1795 = _1768 == _1819;
    assign _1802 = _1795 & _1801;
    assign _1793 = _1717 == _1765;
    assign _1803 = _1793 | _1802;
    assign _1806 = _1716 ? _1805 : _1803;
    assign _1792 = _1403[104:103];
    always @* begin
        case (_1792)
        0:
            _1827 <= vdd;
        1:
            _1827 <= _1806;
        2:
            _1827 <= _1814;
        default:
            _1827 <= _1826;
        endcase
    end
    assign _1791 = ~ _1336;
    assign _1828 = _1791 | _1827;
    assign _1788 = _1403[62:62];
    assign _1786 = _1403[61:58];
    always @* begin
        case (_1786)
        0:
            _1787 <= vdd;
        1:
            _1787 <= _1310;
        2:
            _1787 <= _1314;
        3:
            _1787 <= _1318;
        4:
            _1787 <= _1320;
        5:
            _1787 <= _860;
        6:
            _1787 <= _1324;
        7:
            _1787 <= _1327;
        8:
            _1787 <= _769;
        9:
            _1787 <= _772;
        10:
            _1787 <= _775;
        11:
            _1787 <= _778;
        12:
            _1787 <= _757;
        13:
            _1787 <= _760;
        14:
            _1787 <= _763;
        default:
            _1787 <= _766;
        endcase
    end
    assign _1789 = _1787 ^ _1788;
    assign _1781 = _1403[57:42];
    assign _1783 = _1781 == _2238;
    assign _1776 = 17'b00000000000000000;
    assign _1772 = _1718[57:42];
    assign _1773 = { gnd,
                     _1772 };
    assign _1774 = _1773 + _1761;
    always @(posedge _381) begin
        if (_379)
            _1777 <= _1776;
        else
            _1777 <= _1774;
    end
    assign _1778 = _1777 < _1717;
    assign _1779 = ~ _1778;
    assign _1768 = _1403[41:26];
    assign _1770 = _1768 == _1819;
    assign _1752 = _1722[0:0];
    assign _1754 = _1752 ? _1272 : _564;
    assign _1749 = _1722[1:1];
    assign _1751 = _1749 ? _1251 : _564;
    assign _1755 = _1751 < _1754;
    assign _1756 = _1755 ? _1754 : _1751;
    assign _1744 = _1722[2:2];
    assign _1746 = _1744 ? _1228 : _564;
    assign _1741 = _1722[3:3];
    assign _1743 = _1741 ? _1207 : _564;
    assign _1747 = _1743 < _1746;
    assign _1748 = _1747 ? _1746 : _1743;
    assign _1757 = _1748 < _1756;
    assign _1758 = _1757 ? _1756 : _1748;
    assign _1734 = _1722[4:4];
    assign _1736 = _1734 ? _1182 : _564;
    assign _1731 = _1722[5:5];
    assign _1733 = _1731 ? _1161 : _564;
    assign _1737 = _1733 < _1736;
    assign _1738 = _1737 ? _1736 : _1733;
    assign _1726 = _1722[6:6];
    assign _1728 = _1726 ? _1138 : _564;
    assign _1722 = _1718[23:16];
    assign _1723 = _1722[7:7];
    assign _1725 = _1723 ? _1117 : _564;
    assign _1729 = _1725 < _1728;
    assign _1730 = _1729 ? _1728 : _1725;
    assign _1739 = _1730 < _1738;
    assign _1740 = _1739 ? _1738 : _1730;
    assign _1759 = _1740 < _1758;
    assign _1760 = _1759 ? _1758 : _1740;
    assign _1721 = 14'b00000000000000;
    assign _1761 = { _1721,
                     _1760 };
    assign _1718 = _1092[511:400];
    assign _1719 = _1718[41:26];
    assign _1720 = { gnd,
                     _1719 };
    assign _1762 = _1720 + _1761;
    always @(posedge _381) begin
        if (_379)
            _1765 <= _1776;
        else
            _1765 <= _1762;
    end
    assign _1717 = { gnd,
                     _1714 };
    assign _1766 = _1717 < _1765;
    assign _1767 = ~ _1766;
    assign _1771 = _1767 | _1770;
    assign _1780 = _1771 & _1779;
    assign _1713 = _1403[25:24];
    always @* begin
        case (_1713)
        0:
            _1714 <= _1065;
        1:
            _1714 <= _1068;
        2:
            _1714 <= _1071;
        default:
            _1714 <= _1071;
        endcase
    end
    assign _1716 = _1714 == _2238;
    assign _1784 = _1716 ? _1783 : _1780;
    assign _1707 = f_changed_all & f_chgmask3;
    assign _1709 = _1707 == _419;
    assign _1710 = ~ _1709;
    assign _1706 = f_chgmask3 == _419;
    assign _1711 = _1706 | _1710;
    assign _1700 = _1403[7:0];
    assign _1698 = _1403[15:8];
    assign _1699 = _1037 ^ _1698;
    assign _1701 = _1699 & _1700;
    assign _1703 = _1701 == _419;
    assign _1704 = f_valid3 & _1703;
    assign _1712 = _1704 & _1711;
    assign _1785 = _1712 & _1784;
    assign _1790 = _1785 & _1789;
    assign _1829 = _1790 & _1828;
    assign _1830 = f_in_eval & _1829;
    assign _1834 = _1830 & _1833;
    assign f_fire3 = _1834 & _1418;
    assign _1382 = f_chgmask0 & f_multi_eff;
    assign _1384 = _1382 == _419;
    assign _1370 = _1300 == _2238;
    assign _1366 = _1300 == _1819;
    assign _1367 = _1366 & _1347;
    assign _1364 = _1075 == _1296;
    assign _1368 = _1364 | _1367;
    assign _1371 = _1074 ? _1370 : _1368;
    assign _1361 = _1323[3:0];
    assign _1363 = _1361 == _422;
    assign _1372 = _1363 | _1371;
    assign _1359 = _1300 == _2238;
    assign _1355 = _1300 == _1819;
    assign _1356 = _1355 & _1347;
    assign _1353 = _1075 == _1296;
    assign _1357 = _1353 | _1356;
    assign _1360 = _1074 ? _1359 : _1357;
    assign _1351 = _1287 == _2238;
    always @(posedge _381) begin
        if (_379)
            _1345 <= _564;
        else
            _1345 <= _1279;
    end
    assign _1346 = { _2256,
                     _1345 };
    assign _1347 = _1072 < _1346;
    assign _1341 = _1287 == _1819;
    assign _1348 = _1341 & _1347;
    assign _1339 = _1075 == _1284;
    assign _1349 = _1339 | _1348;
    assign _1352 = _1074 ? _1351 : _1349;
    assign _1338 = _1033[104:103];
    always @* begin
        case (_1338)
        0:
            _1373 <= vdd;
        1:
            _1373 <= _1352;
        2:
            _1373 <= _1360;
        default:
            _1373 <= _1372;
        endcase
    end
    assign _1337 = ~ _1336;
    assign _1374 = _1337 | _1373;
    assign _1329 = _1033[62:62];
    assign _1305 = _1033[61:58];
    always @* begin
        case (_1305)
        0:
            _1328 <= vdd;
        1:
            _1328 <= _1310;
        2:
            _1328 <= _1314;
        3:
            _1328 <= _1318;
        4:
            _1328 <= _1320;
        5:
            _1328 <= _860;
        6:
            _1328 <= _1324;
        7:
            _1328 <= _1327;
        8:
            _1328 <= _769;
        9:
            _1328 <= _772;
        10:
            _1328 <= _775;
        11:
            _1328 <= _778;
        12:
            _1328 <= _757;
        13:
            _1328 <= _760;
        14:
            _1328 <= _763;
        default:
            _1328 <= _766;
        endcase
    end
    assign _1330 = _1328 ^ _1329;
    assign _1300 = _1033[57:42];
    assign _1302 = _1300 == _2238;
    assign _1291 = _1093[57:42];
    assign _1292 = { gnd,
                     _1291 };
    assign _1293 = _1292 + _1280;
    always @(posedge _381) begin
        if (_379)
            _1296 <= _1776;
        else
            _1296 <= _1293;
    end
    assign _1297 = _1296 < _1075;
    assign _1298 = ~ _1297;
    assign _1287 = _1033[41:26];
    assign _1289 = _1287 == _1819;
    assign _1253 = _1097[0:0];
    assign _1273 = _1253 ? _1272 : _564;
    assign _1232 = _1097[1:1];
    assign _1252 = _1232 ? _1251 : _564;
    assign _1274 = _1252 < _1273;
    assign _1275 = _1274 ? _1273 : _1252;
    assign _1209 = _1097[2:2];
    assign _1229 = _1209 ? _1228 : _564;
    assign _1188 = _1097[3:3];
    assign _1208 = _1188 ? _1207 : _564;
    assign _1230 = _1208 < _1229;
    assign _1231 = _1230 ? _1229 : _1208;
    assign _1276 = _1231 < _1275;
    assign _1277 = _1276 ? _1275 : _1231;
    assign _1163 = _1097[4:4];
    assign _1183 = _1163 ? _1182 : _564;
    assign _1142 = _1097[5:5];
    assign _1162 = _1142 ? _1161 : _564;
    assign _1184 = _1162 < _1183;
    assign _1185 = _1184 ? _1183 : _1162;
    assign _1119 = _1097[6:6];
    assign _1139 = _1119 ? _1138 : _564;
    assign _1097 = _1093[23:16];
    assign _1098 = _1097[7:7];
    assign _1118 = _1098 ? _1117 : _564;
    assign _1140 = _1118 < _1139;
    assign _1141 = _1140 ? _1139 : _1118;
    assign _1186 = _1141 < _1185;
    assign _1187 = _1186 ? _1185 : _1141;
    assign _1278 = _1187 < _1277;
    assign _1279 = _1278 ? _1277 : _1187;
    assign _1280 = { _1721,
                     _1279 };
    assign _1093 = _1092[175:64];
    assign _1094 = _1093[41:26];
    assign _1095 = { gnd,
                     _1094 };
    assign _1281 = _1095 + _1280;
    always @(posedge _381) begin
        if (_379)
            _1284 <= _1776;
        else
            _1284 <= _1281;
    end
    assign _1075 = { gnd,
                     _1072 };
    assign _1285 = _1075 < _1284;
    assign _1286 = ~ _1285;
    assign _1290 = _1286 | _1289;
    assign _1299 = _1290 & _1298;
    assign _1062 = _1033[25:24];
    always @* begin
        case (_1062)
        0:
            _1072 <= _1065;
        1:
            _1072 <= _1068;
        2:
            _1072 <= _1071;
        default:
            _1072 <= _1071;
        endcase
    end
    assign _1074 = _1072 == _2238;
    assign _1303 = _1074 ? _1302 : _1299;
    assign _1056 = f_changed_all & f_chgmask0;
    assign _1058 = _1056 == _419;
    assign _1059 = ~ _1058;
    assign _1047 = f_chgmask0 == _419;
    assign _1060 = _1047 | _1059;
    assign _1040 = _1033[7:0];
    assign _1038 = _1033[15:8];
    assign _1039 = _1037 ^ _1038;
    assign _1041 = _1039 & _1040;
    assign _1043 = _1041 == _419;
    assign _1021 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    assign _5158 = f_beat + _594;
    assign _5154 = _3852 ? _564 : f_beat;
    assign _5149 = f_policy == _2286;
    assign _5151 = _5149 ? _564 : f_beat;
    assign _2192 = f_changed_all & f_watch;
    assign _2194 = _2192 == _419;
    assign _2195 = ~ _2194;
    assign _2190 = ~ _1836;
    assign _2191 = f_in_eval & _2190;
    assign f_unexp_now = _2191 & _2195;
    assign _3208 = ~ f_amb_now;
    assign _3209 = _2189 & _3208;
    assign _3211 = _3209 ? _1974 : _3207;
    assign _3212 = _1836 ? _3207 : _3211;
    assign _3207 = _1837 ? _1972 : _2187;
    assign _3205 = _1009 == _2286;
    assign _3213 = _3205 ? _3212 : _3207;
    assign _117 = _3213;
    always @(posedge _381) begin
        if (_379)
            _2187 <= _1972;
        else
            _2187 <= _117;
    end
    assign _2188 = ~ _2187;
    assign _5140 = 16'b0000000000000001;
    assign _5141 = _1065 + _5140;
    assign _5137 = _1065 == _2238;
    assign _5138 = ~ _5137;
    assign _5139 = _5098 & _5138;
    assign _5142 = _5139 ? _5141 : _1065;
    assign _5082 = _1386[26:24];
    assign _5080 = _1403[93:91];
    assign _5079 = _1397[93:91];
    assign _5078 = _1391[93:91];
    assign _5077 = _1033[93:91];
    assign _1692 = f_chgmask2 & f_multi_eff;
    assign _1694 = _1692 == _419;
    assign _1685 = _1642 == _2238;
    assign _1681 = _1642 == _1819;
    assign _1682 = _1681 & _1662;
    assign _1679 = _1578 == _1638;
    assign _1683 = _1679 | _1682;
    assign _1686 = _1577 ? _1685 : _1683;
    assign _1676 = _1323[3:0];
    assign _1678 = _1676 == _422;
    assign _1687 = _1678 | _1686;
    assign _1674 = _1642 == _2238;
    assign _1670 = _1642 == _1819;
    assign _1671 = _1670 & _1662;
    assign _1668 = _1578 == _1638;
    assign _1672 = _1668 | _1671;
    assign _1675 = _1577 ? _1674 : _1672;
    assign _1666 = _1629 == _2238;
    always @(posedge _381) begin
        if (_379)
            _1660 <= _564;
        else
            _1660 <= _1621;
    end
    assign _1661 = { _2256,
                     _1660 };
    assign _1662 = _1575 < _1661;
    assign _1656 = _1629 == _1819;
    assign _1663 = _1656 & _1662;
    assign _1654 = _1578 == _1626;
    assign _1664 = _1654 | _1663;
    assign _1667 = _1577 ? _1666 : _1664;
    assign _1653 = _1397[104:103];
    always @* begin
        case (_1653)
        0:
            _1688 <= vdd;
        1:
            _1688 <= _1667;
        2:
            _1688 <= _1675;
        default:
            _1688 <= _1687;
        endcase
    end
    assign _1652 = ~ _1336;
    assign _1689 = _1652 | _1688;
    assign _1649 = _1397[62:62];
    assign _1647 = _1397[61:58];
    always @* begin
        case (_1647)
        0:
            _1648 <= vdd;
        1:
            _1648 <= _1310;
        2:
            _1648 <= _1314;
        3:
            _1648 <= _1318;
        4:
            _1648 <= _1320;
        5:
            _1648 <= _860;
        6:
            _1648 <= _1324;
        7:
            _1648 <= _1327;
        8:
            _1648 <= _769;
        9:
            _1648 <= _772;
        10:
            _1648 <= _775;
        11:
            _1648 <= _778;
        12:
            _1648 <= _757;
        13:
            _1648 <= _760;
        14:
            _1648 <= _763;
        default:
            _1648 <= _766;
        endcase
    end
    assign _1650 = _1648 ^ _1649;
    assign _1642 = _1397[57:42];
    assign _1644 = _1642 == _2238;
    assign _1633 = _1579[57:42];
    assign _1634 = { gnd,
                     _1633 };
    assign _1635 = _1634 + _1622;
    always @(posedge _381) begin
        if (_379)
            _1638 <= _1776;
        else
            _1638 <= _1635;
    end
    assign _1639 = _1638 < _1578;
    assign _1640 = ~ _1639;
    assign _1629 = _1397[41:26];
    assign _1631 = _1629 == _1819;
    assign _1613 = _1583[0:0];
    assign _1615 = _1613 ? _1272 : _564;
    assign _1610 = _1583[1:1];
    assign _1612 = _1610 ? _1251 : _564;
    assign _1616 = _1612 < _1615;
    assign _1617 = _1616 ? _1615 : _1612;
    assign _1605 = _1583[2:2];
    assign _1607 = _1605 ? _1228 : _564;
    assign _1602 = _1583[3:3];
    assign _1604 = _1602 ? _1207 : _564;
    assign _1608 = _1604 < _1607;
    assign _1609 = _1608 ? _1607 : _1604;
    assign _1618 = _1609 < _1617;
    assign _1619 = _1618 ? _1617 : _1609;
    assign _1595 = _1583[4:4];
    assign _1597 = _1595 ? _1182 : _564;
    assign _1592 = _1583[5:5];
    assign _1594 = _1592 ? _1161 : _564;
    assign _1598 = _1594 < _1597;
    assign _1599 = _1598 ? _1597 : _1594;
    assign _1587 = _1583[6:6];
    assign _1589 = _1587 ? _1138 : _564;
    assign _1583 = _1579[23:16];
    assign _1584 = _1583[7:7];
    assign _1586 = _1584 ? _1117 : _564;
    assign _1590 = _1586 < _1589;
    assign _1591 = _1590 ? _1589 : _1586;
    assign _1600 = _1591 < _1599;
    assign _1601 = _1600 ? _1599 : _1591;
    assign _1620 = _1601 < _1619;
    assign _1621 = _1620 ? _1619 : _1601;
    assign _1622 = { _1721,
                     _1621 };
    assign _1579 = _1092[399:288];
    assign _1580 = _1579[41:26];
    assign _1581 = { gnd,
                     _1580 };
    assign _1623 = _1581 + _1622;
    always @(posedge _381) begin
        if (_379)
            _1626 <= _1776;
        else
            _1626 <= _1623;
    end
    assign _1578 = { gnd,
                     _1575 };
    assign _1627 = _1578 < _1626;
    assign _1628 = ~ _1627;
    assign _1632 = _1628 | _1631;
    assign _1641 = _1632 & _1640;
    assign _1574 = _1397[25:24];
    always @* begin
        case (_1574)
        0:
            _1575 <= _1065;
        1:
            _1575 <= _1068;
        2:
            _1575 <= _1071;
        default:
            _1575 <= _1071;
        endcase
    end
    assign _1577 = _1575 == _2238;
    assign _1645 = _1577 ? _1644 : _1641;
    assign _1568 = f_changed_all & f_chgmask2;
    assign _1570 = _1568 == _419;
    assign _1571 = ~ _1570;
    assign _1567 = f_chgmask2 == _419;
    assign _1572 = _1567 | _1571;
    assign _1561 = _1397[7:0];
    assign _1559 = _1397[15:8];
    assign _1560 = _1037 ^ _1559;
    assign _1562 = _1560 & _1561;
    assign _1564 = _1562 == _419;
    assign _1565 = f_valid2 & _1564;
    assign _1573 = _1565 & _1572;
    assign _1646 = _1573 & _1645;
    assign _1651 = _1646 & _1650;
    assign _1690 = _1651 & _1689;
    assign _1691 = f_in_eval & _1690;
    assign _1695 = _1691 & _1694;
    assign f_fire2 = _1695 & _1418;
    assign _1840 = f_fire2 ? _2286 : _2201;
    assign _1417 = f_policy == _2285;
    assign f_chgmask3 = _1403[23:16];
    assign f_valid3 = _1403[111:111];
    assign _1407 = f_valid3 ? f_chgmask3 : _419;
    assign f_chgmask2 = _1397[23:16];
    assign f_valid2 = _1397[111:111];
    assign _1401 = f_valid2 ? f_chgmask2 : _419;
    assign _1395 = f_valid1 ? f_chgmask1 : _419;
    assign f_chgmask0 = _1033[23:16];
    assign _1389 = f_valid0 ? f_chgmask0 : _419;
    assign f_watch = _1386[57:50];
    assign _1390 = f_watch | _1389;
    assign _1396 = _1390 | _1395;
    assign _1402 = _1396 | _1401;
    assign f_relevant = _1402 | _1407;
    assign _1409 = f_multi_eff & f_relevant;
    assign _1411 = _1409 == _419;
    assign _1412 = ~ _1411;
    assign f_amb_now = f_in_eval & _1412;
    assign _1414 = ~ f_amb_now;
    assign _1418 = _1414 | _1417;
    assign _1380 = _1050 & f_chg_now;
    assign _3218 = _1050 & f_chg_now;
    assign _3219 = _1379 | _3218;
    assign _3215 = _1009 == _2286;
    assign _3217 = _3215 ? _419 : _1379;
    assign _3214 = _1009 == _2285;
    assign _3220 = _3214 ? _3219 : _3217;
    assign _3222 = _2067 ? _419 : _3220;
    assign _118 = _3222;
    always @(posedge _381) begin
        if (_379)
            _1379 <= _419;
        else
            _1379 <= _118;
    end
    assign f_multi_eff = _1379 | _1380;
    assign _1553 = f_chgmask1 & f_multi_eff;
    assign _1555 = _1553 == _419;
    assign _1546 = _1503 == _2238;
    assign _1542 = _1503 == _1819;
    assign _1543 = _1542 & _1523;
    assign _1540 = _1439 == _1499;
    assign _1544 = _1540 | _1543;
    assign _1547 = _1438 ? _1546 : _1544;
    assign _1537 = _1323[3:0];
    assign _1539 = _1537 == _422;
    assign _1548 = _1539 | _1547;
    assign _1535 = _1503 == _2238;
    assign _1531 = _1503 == _1819;
    assign _1532 = _1531 & _1523;
    assign _1529 = _1439 == _1499;
    assign _1533 = _1529 | _1532;
    assign _1536 = _1438 ? _1535 : _1533;
    assign _1527 = _1490 == _2238;
    always @(posedge _381) begin
        if (_379)
            _1521 <= _564;
        else
            _1521 <= _1482;
    end
    assign _1522 = { _2256,
                     _1521 };
    assign _1523 = _1436 < _1522;
    assign _1517 = _1490 == _1819;
    assign _1524 = _1517 & _1523;
    assign _1515 = _1439 == _1487;
    assign _1525 = _1515 | _1524;
    assign _1528 = _1438 ? _1527 : _1525;
    assign _1514 = _1391[104:103];
    always @* begin
        case (_1514)
        0:
            _1549 <= vdd;
        1:
            _1549 <= _1528;
        2:
            _1549 <= _1536;
        default:
            _1549 <= _1548;
        endcase
    end
    assign _120 = host_role;
    assign _3223 = _2067 ? _120 : _1334;
    assign _121 = _3223;
    always @(posedge _381) begin
        if (_379)
            _1334 <= _2929;
        else
            _1334 <= _121;
    end
    assign _1336 = _1334 == _2286;
    assign _1513 = ~ _1336;
    assign _1550 = _1513 | _1549;
    assign _1510 = _1391[62:62];
    assign _3227 = _748 ? _1974 : _3225;
    assign _3225 = _718 ? _1974 : _766;
    assign _3228 = _703 ? _3227 : _3225;
    assign _3230 = _605 ? _1972 : _3228;
    assign _3232 = _603 ? _1972 : _3230;
    assign _122 = _3232;
    always @(posedge _381) begin
        if (_379)
            _766 <= _1972;
        else
            _766 <= _122;
    end
    assign _3239 = _3238 ^ _127;
    assign _3240 = _3239 & _125;
    assign _3242 = _3240 == _1819;
    assign _3233 = ~ _280;
    assign _3243 = _3233 & _3242;
    assign _3245 = _3243 ? _1974 : _763;
    assign _3246 = _893 ? _3245 : _763;
    assign _3247 = _748 ? _763 : _3246;
    assign _3248 = _703 ? _3247 : _763;
    assign _3250 = _605 ? _1972 : _3248;
    assign _3252 = _603 ? _1972 : _3250;
    assign _123 = _3252;
    always @(posedge _381) begin
        if (_379)
            _763 <= _1972;
        else
            _763 <= _123;
    end
    assign _125 = host_lane1_sync_mask;
    assign _127 = host_lane1_sync;
    assign _3290 = g_crc[31:16];
    assign _3291 = _3290 ^ _127;
    assign _3292 = _3291 & _125;
    assign _3294 = _3292 == _1819;
    assign _3265 = _739 == _3264;
    assign _3266 = ~ _3265;
    assign _3268 = _3259 ? _3267 : g_crc_bad;
    assign _3269 = _893 ? _3268 : g_crc_bad;
    assign _3270 = _748 ? g_crc_bad : _3269;
    assign _3271 = _703 ? _3270 : g_crc_bad;
    assign _3273 = _605 ? _1972 : _3271;
    assign _128 = _3273;
    always @(posedge _381) begin
        if (_379)
            g_crc_bad <= _1972;
        else
            g_crc_bad <= _128;
    end
    assign _3267 = g_crc_bad | _3266;
    assign _3284 = ~ _3267;
    assign _3282 = 6'b000001;
    assign _3283 = g_left == _3282;
    assign _3285 = _3283 ? _3284 : _760;
    assign _3286 = _3259 ? _3285 : _760;
    assign _3287 = _893 ? _3286 : _760;
    assign _3288 = _748 ? _760 : _3287;
    assign _3289 = _703 ? _3288 : _760;
    assign _3277 = ~ _603;
    assign _3275 = ~ _605;
    assign _3274 = _923 & _280;
    assign _3276 = _3274 & _3275;
    assign _3278 = _3276 & _3277;
    assign _129 = _3278;
    always @(posedge _381) begin
        if (_379)
            g_resid_chk <= _1972;
        else
            g_resid_chk <= _129;
    end
    assign _3295 = g_resid_chk ? _3294 : _3289;
    assign _3297 = _605 ? _1972 : _3295;
    assign _3299 = _603 ? _1972 : _3297;
    assign _130 = _3299;
    always @(posedge _381) begin
        if (_379)
            _760 <= _1972;
        else
            _760 <= _130;
    end
    assign _3303 = _593 ? _1974 : _3301;
    assign _3301 = _562 ? _1974 : _778;
    assign _3304 = _547 ? _3303 : _3301;
    assign _3306 = _446 ? _1972 : _3304;
    assign _3308 = _444 ? _1972 : _3306;
    assign _131 = _3308;
    always @(posedge _381) begin
        if (_379)
            _778 <= _1972;
        else
            _778 <= _131;
    end
    assign _3315 = _3314 ^ _136;
    assign _3316 = _3315 & _134;
    assign _3318 = _3316 == _1819;
    assign _3309 = ~ _333;
    assign _3319 = _3309 & _3318;
    assign _3321 = _3319 ? _1974 : _775;
    assign _3322 = _781 ? _3321 : _775;
    assign _3323 = _593 ? _775 : _3322;
    assign _3324 = _547 ? _3323 : _775;
    assign _3326 = _446 ? _1972 : _3324;
    assign _3328 = _444 ? _1972 : _3326;
    assign _132 = _3328;
    always @(posedge _381) begin
        if (_379)
            _775 <= _1972;
        else
            _775 <= _132;
    end
    assign _134 = host_lane0_sync_mask;
    assign _136 = host_lane0_sync;
    assign _3366 = g_crc_0[31:16];
    assign _3367 = _3366 ^ _136;
    assign _3368 = _3367 & _134;
    assign _3370 = _3368 == _1819;
    assign _3341 = _583 == _3340;
    assign _3342 = ~ _3341;
    assign _3344 = _3335 ? _3343 : g_crc_bad_0;
    assign _3345 = _781 ? _3344 : g_crc_bad_0;
    assign _3346 = _593 ? g_crc_bad_0 : _3345;
    assign _3347 = _547 ? _3346 : g_crc_bad_0;
    assign _3349 = _446 ? _1972 : _3347;
    assign _137 = _3349;
    always @(posedge _381) begin
        if (_379)
            g_crc_bad_0 <= _1972;
        else
            g_crc_bad_0 <= _137;
    end
    assign _3343 = g_crc_bad_0 | _3342;
    assign _3360 = ~ _3343;
    assign _3359 = g_left_0 == _3282;
    assign _3361 = _3359 ? _3360 : _772;
    assign _3362 = _3335 ? _3361 : _772;
    assign _3363 = _781 ? _3362 : _772;
    assign _3364 = _593 ? _772 : _3363;
    assign _3365 = _547 ? _3364 : _772;
    assign _3353 = ~ _444;
    assign _3351 = ~ _446;
    assign _3350 = _811 & _333;
    assign _3352 = _3350 & _3351;
    assign _3354 = _3352 & _3353;
    assign _138 = _3354;
    always @(posedge _381) begin
        if (_379)
            g_resid_chk_0 <= _1972;
        else
            g_resid_chk_0 <= _138;
    end
    assign _3371 = g_resid_chk_0 ? _3370 : _3365;
    assign _3373 = _446 ? _1972 : _3371;
    assign _3375 = _444 ? _1972 : _3373;
    assign _139 = _3375;
    always @(posedge _381) begin
        if (_379)
            _772 <= _1972;
        else
            _772 <= _139;
    end
    assign _141 = host_match_addr;
    assign _1326 = _141[6:0];
    assign _1325 = _1317[7:1];
    assign _1327 = _1325 == _1326;
    assign _1322 = 16'b1010110011100001;
    assign _3380 = _1323[10:10];
    assign _3379 = _1323[12:12];
    assign _3381 = _3379 ^ _3380;
    assign _3378 = _1323[13:13];
    assign _3382 = _3378 ^ _3381;
    assign _3377 = _1323[15:15];
    assign _3383 = _3377 ^ _3382;
    assign _3376 = _1323[14:0];
    assign _3384 = { _3376,
                     _3383 };
    assign _142 = _3384;
    always @(posedge _381) begin
        if (_379)
            _1323 <= _1322;
        else
            _1323 <= _142;
    end
    assign _1324 = _1323[0:0];
    assign _859 = 6'b100000;
    assign _3401 = 6'b000000;
    assign _3397 = _146 + _3282;
    assign _3395 = _146 - _3282;
    assign _3398 = _2718 ? _3397 : _3395;
    assign _2716 = _146 == _3401;
    assign _2725 = ~ _2716;
    assign _144 = host_rx_pop;
    assign _2726 = _144 & _2725;
    assign _2717 = ~ _860;
    assign _3391 = ~ _3390;
    assign _3387 = _1006 | f_eng_push;
    assign _3385 = _892 | _970;
    assign _3386 = _858 | _3385;
    assign _3388 = _3386 | _3387;
    assign _3392 = _3388 & _3391;
    assign f_rx_push = _3392;
    assign _2718 = f_rx_push & _2717;
    assign _3393 = _2718 ^ _2726;
    assign _3399 = _3393 ? _3398 : _146;
    always @(posedge _381) begin
        if (_379)
            _3402 <= _3401;
        else
            _3402 <= _3399;
    end
    assign _146 = _3402;
    assign _860 = _146 == _859;
    assign _1318 = _1317[0:0];
    assign _3619 = _1313[7:1];
    assign _3620 = { vdd,
                     _3619 };
    assign _3617 = _3609[7:7];
    assign _3616 = _3609[6:6];
    assign _3615 = _3609[5:5];
    assign _3614 = _3609[4:4];
    assign _3613 = _3609[3:3];
    assign _3612 = _3609[2:2];
    assign _3611 = _3609[1:1];
    assign _3610 = _3609[0:0];
    assign _3618 = { _3610,
                     _3611,
                     _3612,
                     _3613,
                     _3614,
                     _3615,
                     _3616,
                     _3617 };
    assign _3609 = _1320 ? _881 : _3607;
    always @* begin
        case (_1930)
        0:
            _3621 <= _1313;
        1:
            _3621 <= _3609;
        2:
            _3621 <= _3618;
        default:
            _3621 <= _3620;
        endcase
    end
    assign _3622 = _1837 ? _3621 : _1313;
    assign _147 = _3622;
    always @(posedge _381) begin
        if (_379)
            _1313 <= _419;
        else
            _1313 <= _147;
    end
    assign _1314 = _1313[0:0];
    assign _3633 = 8'b00001000;
    assign _3632 = 8'b00000111;
    assign _3631 = _1308 - _885;
    assign _3628 = _1386[30:29];
    assign _3626 = _1403[99:98];
    assign _3625 = _1397[99:98];
    assign _3624 = _1391[99:98];
    assign _3623 = _1033[99:98];
    always @* begin
        case (f_winner)
        0:
            _3627 <= _3623;
        1:
            _3627 <= _3624;
        2:
            _3627 <= _3625;
        default:
            _3627 <= _3626;
        endcase
    end
    assign _3629 = _1017 ? _3628 : _3627;
    always @* begin
        case (_3629)
        0:
            _3634 <= _1308;
        1:
            _3634 <= _3631;
        2:
            _3634 <= _3632;
        default:
            _3634 <= _3633;
        endcase
    end
    assign _3635 = _1837 ? _3634 : _1308;
    assign _148 = _3635;
    always @(posedge _381) begin
        if (_379)
            _1308 <= _419;
        else
            _1308 <= _148;
    end
    assign _1310 = _1308 == _419;
    assign _1508 = _1391[61:58];
    always @* begin
        case (_1508)
        0:
            _1509 <= vdd;
        1:
            _1509 <= _1310;
        2:
            _1509 <= _1314;
        3:
            _1509 <= _1318;
        4:
            _1509 <= _1320;
        5:
            _1509 <= _860;
        6:
            _1509 <= _1324;
        7:
            _1509 <= _1327;
        8:
            _1509 <= _769;
        9:
            _1509 <= _772;
        10:
            _1509 <= _775;
        11:
            _1509 <= _778;
        12:
            _1509 <= _757;
        13:
            _1509 <= _760;
        14:
            _1509 <= _763;
        default:
            _1509 <= _766;
        endcase
    end
    assign _1511 = _1509 ^ _1510;
    assign _1503 = _1391[57:42];
    assign _1505 = _1503 == _2238;
    assign _1494 = _1440[57:42];
    assign _1495 = { gnd,
                     _1494 };
    assign _1496 = _1495 + _1483;
    always @(posedge _381) begin
        if (_379)
            _1499 <= _1776;
        else
            _1499 <= _1496;
    end
    assign _1500 = _1499 < _1439;
    assign _1501 = ~ _1500;
    assign _1490 = _1391[41:26];
    assign _1492 = _1490 == _1819;
    assign _1268 = _1264 + _594;
    assign _3650 = _1264 + _594;
    assign _3646 = _1264 == _2034;
    assign _3647 = ~ _3646;
    assign _3644 = _1050[0:0];
    assign _3648 = _3644 & _3647;
    assign _3651 = _3648 ? _3650 : _1264;
    assign _3641 = _1050[0:0];
    assign _3642 = ~ _3641;
    assign _3640 = f_chg_now[0:0];
    assign _3643 = _3640 & _3642;
    assign _3653 = _3643 ? _594 : _3651;
    assign _3637 = _1009 == _2286;
    assign _3639 = _3637 ? _564 : _1264;
    assign _3636 = _1009 == _2285;
    assign _3654 = _3636 ? _3653 : _3639;
    assign _149 = _3654;
    always @(posedge _381) begin
        if (_379)
            _1264 <= _564;
        else
            _1264 <= _149;
    end
    assign _1266 = _1264 == _2034;
    assign _1269 = _1266 ? _1264 : _1268;
    assign _1259 = _1050[0:0];
    assign _1260 = ~ _1259;
    assign _1258 = f_chg_now[0:0];
    assign _1261 = _1258 & _1260;
    assign _1271 = _1261 ? _594 : _1269;
    assign _1255 = f_changed_all[0:0];
    assign _1256 = f_in_fetch & _1255;
    assign _1272 = _1256 ? _1271 : _564;
    assign _1474 = _1444[0:0];
    assign _1476 = _1474 ? _1272 : _564;
    assign _1247 = _1243 + _594;
    assign _3669 = _1243 + _594;
    assign _3665 = _1243 == _2034;
    assign _3666 = ~ _3665;
    assign _3663 = _1050[1:1];
    assign _3667 = _3663 & _3666;
    assign _3670 = _3667 ? _3669 : _1243;
    assign _3660 = _1050[1:1];
    assign _3661 = ~ _3660;
    assign _3659 = f_chg_now[1:1];
    assign _3662 = _3659 & _3661;
    assign _3672 = _3662 ? _594 : _3670;
    assign _3656 = _1009 == _2286;
    assign _3658 = _3656 ? _564 : _1243;
    assign _3655 = _1009 == _2285;
    assign _3673 = _3655 ? _3672 : _3658;
    assign _150 = _3673;
    always @(posedge _381) begin
        if (_379)
            _1243 <= _564;
        else
            _1243 <= _150;
    end
    assign _1245 = _1243 == _2034;
    assign _1248 = _1245 ? _1243 : _1247;
    assign _1238 = _1050[1:1];
    assign _1239 = ~ _1238;
    assign _1237 = f_chg_now[1:1];
    assign _1240 = _1237 & _1239;
    assign _1250 = _1240 ? _594 : _1248;
    assign _1234 = f_changed_all[1:1];
    assign _1235 = f_in_fetch & _1234;
    assign _1251 = _1235 ? _1250 : _564;
    assign _1471 = _1444[1:1];
    assign _1473 = _1471 ? _1251 : _564;
    assign _1477 = _1473 < _1476;
    assign _1478 = _1477 ? _1476 : _1473;
    assign _1224 = _1220 + _594;
    assign _3688 = _1220 + _594;
    assign _3684 = _1220 == _2034;
    assign _3685 = ~ _3684;
    assign _3682 = _1050[2:2];
    assign _3686 = _3682 & _3685;
    assign _3689 = _3686 ? _3688 : _1220;
    assign _3679 = _1050[2:2];
    assign _3680 = ~ _3679;
    assign _3678 = f_chg_now[2:2];
    assign _3681 = _3678 & _3680;
    assign _3691 = _3681 ? _594 : _3689;
    assign _3675 = _1009 == _2286;
    assign _3677 = _3675 ? _564 : _1220;
    assign _3674 = _1009 == _2285;
    assign _3692 = _3674 ? _3691 : _3677;
    assign _151 = _3692;
    always @(posedge _381) begin
        if (_379)
            _1220 <= _564;
        else
            _1220 <= _151;
    end
    assign _1222 = _1220 == _2034;
    assign _1225 = _1222 ? _1220 : _1224;
    assign _1215 = _1050[2:2];
    assign _1216 = ~ _1215;
    assign _1214 = f_chg_now[2:2];
    assign _1217 = _1214 & _1216;
    assign _1227 = _1217 ? _594 : _1225;
    assign _1211 = f_changed_all[2:2];
    assign _1212 = f_in_fetch & _1211;
    assign _1228 = _1212 ? _1227 : _564;
    assign _1466 = _1444[2:2];
    assign _1468 = _1466 ? _1228 : _564;
    assign _1203 = _1199 + _594;
    assign _3707 = _1199 + _594;
    assign _3703 = _1199 == _2034;
    assign _3704 = ~ _3703;
    assign _3701 = _1050[3:3];
    assign _3705 = _3701 & _3704;
    assign _3708 = _3705 ? _3707 : _1199;
    assign _3698 = _1050[3:3];
    assign _3699 = ~ _3698;
    assign _3697 = f_chg_now[3:3];
    assign _3700 = _3697 & _3699;
    assign _3710 = _3700 ? _594 : _3708;
    assign _3694 = _1009 == _2286;
    assign _3696 = _3694 ? _564 : _1199;
    assign _3693 = _1009 == _2285;
    assign _3711 = _3693 ? _3710 : _3696;
    assign _152 = _3711;
    always @(posedge _381) begin
        if (_379)
            _1199 <= _564;
        else
            _1199 <= _152;
    end
    assign _1201 = _1199 == _2034;
    assign _1204 = _1201 ? _1199 : _1203;
    assign _1194 = _1050[3:3];
    assign _1195 = ~ _1194;
    assign _1193 = f_chg_now[3:3];
    assign _1196 = _1193 & _1195;
    assign _1206 = _1196 ? _594 : _1204;
    assign _1190 = f_changed_all[3:3];
    assign _1191 = f_in_fetch & _1190;
    assign _1207 = _1191 ? _1206 : _564;
    assign _1463 = _1444[3:3];
    assign _1465 = _1463 ? _1207 : _564;
    assign _1469 = _1465 < _1468;
    assign _1470 = _1469 ? _1468 : _1465;
    assign _1479 = _1470 < _1478;
    assign _1480 = _1479 ? _1478 : _1470;
    assign _1178 = _1174 + _594;
    assign _3726 = _1174 + _594;
    assign _3722 = _1174 == _2034;
    assign _3723 = ~ _3722;
    assign _3720 = _1050[4:4];
    assign _3724 = _3720 & _3723;
    assign _3727 = _3724 ? _3726 : _1174;
    assign _3717 = _1050[4:4];
    assign _3718 = ~ _3717;
    assign _3716 = f_chg_now[4:4];
    assign _3719 = _3716 & _3718;
    assign _3729 = _3719 ? _594 : _3727;
    assign _3713 = _1009 == _2286;
    assign _3715 = _3713 ? _564 : _1174;
    assign _3712 = _1009 == _2285;
    assign _3730 = _3712 ? _3729 : _3715;
    assign _153 = _3730;
    always @(posedge _381) begin
        if (_379)
            _1174 <= _564;
        else
            _1174 <= _153;
    end
    assign _1176 = _1174 == _2034;
    assign _1179 = _1176 ? _1174 : _1178;
    assign _1169 = _1050[4:4];
    assign _1170 = ~ _1169;
    assign _1168 = f_chg_now[4:4];
    assign _1171 = _1168 & _1170;
    assign _1181 = _1171 ? _594 : _1179;
    assign _1165 = f_changed_all[4:4];
    assign _1166 = f_in_fetch & _1165;
    assign _1182 = _1166 ? _1181 : _564;
    assign _1456 = _1444[4:4];
    assign _1458 = _1456 ? _1182 : _564;
    assign _1157 = _1153 + _594;
    assign _3745 = _1153 + _594;
    assign _3741 = _1153 == _2034;
    assign _3742 = ~ _3741;
    assign _3739 = _1050[5:5];
    assign _3743 = _3739 & _3742;
    assign _3746 = _3743 ? _3745 : _1153;
    assign _3736 = _1050[5:5];
    assign _3737 = ~ _3736;
    assign _3735 = f_chg_now[5:5];
    assign _3738 = _3735 & _3737;
    assign _3748 = _3738 ? _594 : _3746;
    assign _3732 = _1009 == _2286;
    assign _3734 = _3732 ? _564 : _1153;
    assign _3731 = _1009 == _2285;
    assign _3749 = _3731 ? _3748 : _3734;
    assign _154 = _3749;
    always @(posedge _381) begin
        if (_379)
            _1153 <= _564;
        else
            _1153 <= _154;
    end
    assign _1155 = _1153 == _2034;
    assign _1158 = _1155 ? _1153 : _1157;
    assign _1148 = _1050[5:5];
    assign _1149 = ~ _1148;
    assign _1147 = f_chg_now[5:5];
    assign _1150 = _1147 & _1149;
    assign _1160 = _1150 ? _594 : _1158;
    assign _1144 = f_changed_all[5:5];
    assign _1145 = f_in_fetch & _1144;
    assign _1161 = _1145 ? _1160 : _564;
    assign _1453 = _1444[5:5];
    assign _1455 = _1453 ? _1161 : _564;
    assign _1459 = _1455 < _1458;
    assign _1460 = _1459 ? _1458 : _1455;
    assign _1134 = _1130 + _594;
    assign _3764 = _1130 + _594;
    assign _3760 = _1130 == _2034;
    assign _3761 = ~ _3760;
    assign _3758 = _1050[6:6];
    assign _3762 = _3758 & _3761;
    assign _3765 = _3762 ? _3764 : _1130;
    assign _3755 = _1050[6:6];
    assign _3756 = ~ _3755;
    assign _3754 = f_chg_now[6:6];
    assign _3757 = _3754 & _3756;
    assign _3767 = _3757 ? _594 : _3765;
    assign _3751 = _1009 == _2286;
    assign _3753 = _3751 ? _564 : _1130;
    assign _3750 = _1009 == _2285;
    assign _3768 = _3750 ? _3767 : _3753;
    assign _155 = _3768;
    always @(posedge _381) begin
        if (_379)
            _1130 <= _564;
        else
            _1130 <= _155;
    end
    assign _1132 = _1130 == _2034;
    assign _1135 = _1132 ? _1130 : _1134;
    assign _1125 = _1050[6:6];
    assign _1126 = ~ _1125;
    assign _1124 = f_chg_now[6:6];
    assign _1127 = _1124 & _1126;
    assign _1137 = _1127 ? _594 : _1135;
    assign _1121 = f_changed_all[6:6];
    assign _1122 = f_in_fetch & _1121;
    assign _1138 = _1122 ? _1137 : _564;
    assign _1448 = _1444[6:6];
    assign _1450 = _1448 ? _1138 : _564;
    assign _1113 = _1109 + _594;
    assign _3783 = _1109 + _594;
    assign _3779 = _1109 == _2034;
    assign _3780 = ~ _3779;
    assign _3777 = _1050[7:7];
    assign _3781 = _3777 & _3780;
    assign _3784 = _3781 ? _3783 : _1109;
    assign _3774 = _1050[7:7];
    assign _3775 = ~ _3774;
    assign _3773 = f_chg_now[7:7];
    assign _3776 = _3773 & _3775;
    assign _3786 = _3776 ? _594 : _3784;
    assign _3770 = _1009 == _2286;
    assign _3772 = _3770 ? _564 : _1109;
    assign _3769 = _1009 == _2285;
    assign _3787 = _3769 ? _3786 : _3772;
    assign _156 = _3787;
    always @(posedge _381) begin
        if (_379)
            _1109 <= _564;
        else
            _1109 <= _156;
    end
    assign _1111 = _1109 == _2034;
    assign _1114 = _1111 ? _1109 : _1113;
    assign _1104 = _1050[7:7];
    assign _1105 = ~ _1104;
    assign _1103 = f_chg_now[7:7];
    assign _1106 = _1103 & _1105;
    assign _1116 = _1106 ? _594 : _1114;
    assign _1100 = f_changed_all[7:7];
    assign _1101 = f_in_fetch & _1100;
    assign _1117 = _1101 ? _1116 : _564;
    assign _1444 = _1440[23:16];
    assign _1445 = _1444[7:7];
    assign _1447 = _1445 ? _1117 : _564;
    assign _1451 = _1447 < _1450;
    assign _1452 = _1451 ? _1450 : _1447;
    assign _1461 = _1452 < _1460;
    assign _1462 = _1461 ? _1460 : _1452;
    assign _1481 = _1462 < _1480;
    assign _1482 = _1481 ? _1480 : _1462;
    assign _1483 = { _1721,
                     _1482 };
    assign _3790 = f_beat == _594;
    assign _3791 = _3790 ? _373 : _1031;
    assign _3788 = _1009 == _2285;
    assign _3792 = _3788 ? _3791 : _1031;
    assign _157 = _3792;
    always @(posedge _381) begin
        if (_379)
            _1031 <= _1021;
        else
            _1031 <= _157;
    end
    assign _1089 = f_beat == _594;
    assign _1090 = f_in_fetch & _1089;
    assign _1091 = _1090 ? _373 : _1031;
    assign _3795 = f_beat == _566;
    assign _3796 = _3795 ? _373 : _1028;
    assign _3793 = _1009 == _2285;
    assign _3797 = _3793 ? _3796 : _1028;
    assign _158 = _3797;
    always @(posedge _381) begin
        if (_379)
            _1028 <= _1021;
        else
            _1028 <= _158;
    end
    assign _1085 = f_beat == _566;
    assign _1086 = f_in_fetch & _1085;
    assign _1087 = _1086 ? _373 : _1028;
    assign _3800 = f_beat == _2040;
    assign _3801 = _3800 ? _373 : _1025;
    assign _3798 = _1009 == _2285;
    assign _3802 = _3798 ? _3801 : _1025;
    assign _159 = _3802;
    always @(posedge _381) begin
        if (_379)
            _1025 <= _1021;
        else
            _1025 <= _159;
    end
    assign _1081 = f_beat == _2040;
    assign _1082 = f_in_fetch & _1081;
    assign _1083 = _1082 ? _373 : _1025;
    assign _5073 = f_pkt_g0 | f_pkt_g1;
    assign _5074 = _5073 | f_pkt_gh;
    assign _5072 = f_fetch_rd | f_sweeping;
    assign _5075 = _5072 | _5074;
    assign _5067 = f_store_we | f_rmw_go;
    assign _161 = host_rec_wdata;
    assign _5063 = _373[7:0];
    assign _5060 = _4975[3:0];
    assign _5062 = _5060 == _422;
    assign _5064 = _5062 ? _4988 : _5063;
    assign _5058 = _373[15:8];
    assign _5055 = _4975[3:0];
    assign _5057 = _5055 == _2653;
    assign _5059 = _5057 ? _4988 : _5058;
    assign _5053 = _373[23:16];
    assign _5051 = 4'b0010;
    assign _5050 = _4975[3:0];
    assign _5052 = _5050 == _5051;
    assign _5054 = _5052 ? _4988 : _5053;
    assign _5048 = _373[31:24];
    assign _5046 = 4'b0011;
    assign _5045 = _4975[3:0];
    assign _5047 = _5045 == _5046;
    assign _5049 = _5047 ? _4988 : _5048;
    assign _5043 = _373[39:32];
    assign _5041 = 4'b0100;
    assign _5040 = _4975[3:0];
    assign _5042 = _5040 == _5041;
    assign _5044 = _5042 ? _4988 : _5043;
    assign _5038 = _373[47:40];
    assign _5036 = 4'b0101;
    assign _5035 = _4975[3:0];
    assign _5037 = _5035 == _5036;
    assign _5039 = _5037 ? _4988 : _5038;
    assign _5033 = _373[55:48];
    assign _5031 = 4'b0110;
    assign _5030 = _4975[3:0];
    assign _5032 = _5030 == _5031;
    assign _5034 = _5032 ? _4988 : _5033;
    assign _5028 = _373[63:56];
    assign _5026 = 4'b0111;
    assign _5025 = _4975[3:0];
    assign _5027 = _5025 == _5026;
    assign _5029 = _5027 ? _4988 : _5028;
    assign _5023 = _373[71:64];
    assign _5020 = _4975[3:0];
    assign _5022 = _5020 == _1881;
    assign _5024 = _5022 ? _4988 : _5023;
    assign _5018 = _373[79:72];
    assign _5016 = 4'b1001;
    assign _5015 = _4975[3:0];
    assign _5017 = _5015 == _5016;
    assign _5019 = _5017 ? _4988 : _5018;
    assign _5013 = _373[87:80];
    assign _5011 = 4'b1010;
    assign _5010 = _4975[3:0];
    assign _5012 = _5010 == _5011;
    assign _5014 = _5012 ? _4988 : _5013;
    assign _5008 = _373[95:88];
    assign _5006 = 4'b1011;
    assign _5005 = _4975[3:0];
    assign _5007 = _5005 == _5006;
    assign _5009 = _5007 ? _4988 : _5008;
    assign _5003 = _373[103:96];
    assign _5001 = 4'b1100;
    assign _5000 = _4975[3:0];
    assign _5002 = _5000 == _5001;
    assign _5004 = _5002 ? _4988 : _5003;
    assign _4998 = _373[111:104];
    assign _4996 = 4'b1101;
    assign _4995 = _4975[3:0];
    assign _4997 = _4995 == _4996;
    assign _4999 = _4997 ? _4988 : _4998;
    assign _4993 = _373[119:112];
    assign _4991 = 4'b1110;
    assign _4990 = _4975[3:0];
    assign _4992 = _4990 == _4991;
    assign _4994 = _4992 ? _4988 : _4993;
    assign _163 = host_pkt_wdata;
    assign _3810 = _3806 ? _163 : _3809;
    assign _164 = _3810;
    always @(posedge _381) begin
        if (_379)
            _3809 <= _419;
        else
            _3809 <= _164;
    end
    assign _3823 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _165 = _3823;
    always @(posedge _381) begin
        if (_379)
            f_pkt_wd1 <= _419;
        else
            f_pkt_wd1 <= _165;
    end
    assign _3836 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _166 = _3836;
    always @(posedge _381) begin
        if (_379)
            f_pkt_wd0 <= _419;
        else
            f_pkt_wd0 <= _166;
    end
    always @* begin
        case (_2103)
        0:
            _4988 <= f_pkt_wd0;
        1:
            _4988 <= f_pkt_wd1;
        2:
            _4988 <= _3809;
        default:
            _4988 <= _3809;
        endcase
    end
    assign _4987 = _373[127:120];
    assign _4985 = 4'b1111;
    assign _4984 = _4975[3:0];
    assign _4986 = _4984 == _4985;
    assign _4989 = _4986 ? _4988 : _4987;
    assign _5065 = { _4989,
                     _4994,
                     _4999,
                     _5004,
                     _5009,
                     _5014,
                     _5019,
                     _5024,
                     _5029,
                     _5034,
                     _5039,
                     _5044,
                     _5049,
                     _5054,
                     _5059,
                     _5064 };
    assign _5066 = f_store_we ? _161 : _5065;
    always @(posedge _381) begin
        if (_5067)
            _5068[_4983] <= _5066;
    end
    assign _4981 = f_beat[1:0];
    assign _168 = host_start_loc;
    assign _3849 = _1403[110:105];
    assign _3848 = _1397[110:105];
    assign _3847 = _1391[110:105];
    assign _3846 = _1033[110:105];
    always @* begin
        case (f_winner)
        0:
            _3850 <= _3846;
        1:
            _3850 <= _3847;
        2:
            _3850 <= _3848;
        default:
            _3850 <= _3849;
        endcase
    end
    assign _3851 = _3850 == _1903;
    assign _3852 = ~ _3851;
    assign _3853 = _3852 ? _3850 : _1903;
    assign _170 = host_recover_loc;
    assign _3840 = _2067 ? _170 : _3839;
    assign _171 = _3840;
    always @(posedge _381) begin
        if (_379)
            _3839 <= _3401;
        else
            _3839 <= _171;
    end
    assign f_policy = _1386[59:58];
    assign _3843 = f_policy == _2286;
    assign _3844 = _3843 ? _3839 : _1903;
    assign _3845 = f_viol_now ? _3844 : _1903;
    assign _3854 = _1836 ? _3853 : _3845;
    assign _3841 = _1009 == _2286;
    assign _3855 = _3841 ? _3854 : _1903;
    assign _3856 = _2067 ? _168 : _3855;
    assign _172 = _3856;
    always @(posedge _381) begin
        if (_379)
            _1903 <= _3401;
        else
            _1903 <= _172;
    end
    assign _4982 = { _1903,
                     _4981 };
    assign _3860 = f_sw_cnt + _3101;
    assign _3858 = _3088 ? _2256 : f_sw_cnt;
    assign _3861 = f_sweeping ? _3860 : _3858;
    assign _173 = _3861;
    always @(posedge _381) begin
        if (_379)
            f_sw_cnt <= _2256;
        else
            f_sw_cnt <= _173;
    end
    assign _4979 = f_sw_cnt[11:4];
    assign _175 = host_rec_waddr;
    always @* begin
        case (_2103)
        0:
            _4975 <= f_pkt_wa0;
        1:
            _4975 <= f_pkt_wa1;
        2:
            _4975 <= _413;
        default:
            _4975 <= _413;
        endcase
    end
    assign _4972 = f_pkt_addr0[11:0];
    assign _3865 = f_pkt_addr0[11:0];
    assign _3866 = f_pkt_acc0 ? _3865 : f_pkt_wa0;
    assign _176 = _3866;
    always @(posedge _381) begin
        if (_379)
            f_pkt_wa0 <= _2301;
        else
            f_pkt_wa0 <= _176;
    end
    assign _4973 = f_pkt_tx_req0 ? _4972 : f_pkt_wa0;
    assign _4969 = f_pkt_addr1[11:0];
    assign _3870 = f_pkt_addr1[11:0];
    assign _3871 = f_pkt_acc1 ? _3870 : f_pkt_wa1;
    assign _177 = _3871;
    always @(posedge _381) begin
        if (_379)
            f_pkt_wa1 <= _2301;
        else
            f_pkt_wa1 <= _177;
    end
    assign _4970 = f_pkt_tx_req1 ? _4969 : f_pkt_wa1;
    assign _3872 = _3806 ? _180 : _413;
    assign _178 = _3872;
    always @(posedge _381) begin
        if (_379)
            _413 <= _2301;
        else
            _413 <= _178;
    end
    assign _4971 = f_pkt_g1 ? _4970 : _413;
    assign _4974 = f_pkt_g0 ? _4973 : _4971;
    assign _2099 = ~ _2098;
    assign _3937 = _2103 == _2286;
    assign _3938 = f_rmw_go & _3937;
    assign _3934 = ~ _3875;
    assign _3935 = f_pkt_gh & _3934;
    assign _3939 = _3935 | _3938;
    assign _3941 = _3939 ? _1972 : _3928;
    assign _3805 = ~ f_sweeping;
    assign _180 = host_pkt_addr;
    assign _2024 = { gnd,
                     _180 };
    assign _2027 = _2024 < _2026;
    assign _2028 = _182 & _2027;
    assign _182 = host_pkt_we;
    assign _3876 = _3806 ? _182 : _3875;
    assign _183 = _3876;
    always @(posedge _381) begin
        if (_379)
            _3875 <= _1972;
        else
            _3875 <= _183;
    end
    assign _3930 = ~ _3875;
    assign _3931 = f_pkt_gh & _3930;
    assign _184 = _3931;
    always @(posedge _381) begin
        if (_379)
            _417 <= _1972;
        else
            _417 <= _184;
    end
    assign _3932 = _3928 | _417;
    assign _185 = _3932;
    assign _2029 = _185 | _2028;
    assign _2030 = _187 & _2029;
    assign _3803 = ~ _2030;
    assign _187 = host_pkt_req;
    assign _3804 = _187 & _3803;
    assign _3806 = _3804 & _3805;
    assign _3943 = _3806 ? _1974 : _3941;
    assign _3945 = f_spec_we ? _1972 : _3943;
    assign _188 = _3945;
    always @(posedge _381) begin
        if (_379)
            _3928 <= _1972;
        else
            _3928 <= _188;
    end
    assign _3923 = f_pkt_tx_req1 | _3922;
    assign _3924 = ~ _3923;
    assign _3900 = f_pkt_tx_req0 | _3899;
    assign _3901 = ~ _3900;
    assign _3902 = _3879 & _3901;
    assign _3925 = _3902 & _3924;
    assign f_pkt_gh = _3925 & _3928;
    assign _4965 = f_pkt_gh & _3875;
    assign _4963 = f_pkt_g1 & _3922;
    assign _3895 = ~ _3894;
    assign _3890 = ~ _3889;
    assign _4945 = ~ _360;
    assign _4946 = _365 & _4945;
    assign _4947 = _4946 | _816;
    assign _4950 = _4947 ? _2285 : _2286;
    assign _4938 = ~ _837;
    assign _4939 = _829 & _4938;
    assign _4940 = _769 | _4939;
    assign _4941 = _4940 | _4930;
    assign _4943 = _4941 ? _2286 : _4937;
    assign _4924 = g_run_0 + _594;
    assign _4921 = g_run_0 + _594;
    assign _4917 = vdd == g_last_0;
    assign _4915 = g_run_0 == _564;
    assign _4916 = ~ _4915;
    assign _4918 = _4916 & _4917;
    assign _4922 = _4918 ? _4921 : _594;
    assign _4913 = _345 == _2286;
    assign _4925 = _4913 ? _4924 : _4922;
    assign _4926 = _4925 == _198;
    assign _4907 = g_run_0 + _594;
    assign _4903 = gnd == g_last_0;
    assign _4901 = g_run_0 == _564;
    assign _4902 = ~ _4901;
    assign _4904 = _4902 & _4903;
    assign _4908 = _4904 ? _4907 : _594;
    assign _4899 = _345 == _2286;
    assign _4910 = _4899 ? _564 : _4908;
    assign _4911 = _4910 == _198;
    assign _4927 = _583 ? _4926 : _4911;
    assign _4928 = _572 & _4927;
    assign _4929 = ~ _4928;
    assign _4895 = g_left_0 == _3282;
    assign _4893 = g_left_0 == _3401;
    assign _4896 = _3335 ? _4895 : _4893;
    assign _4888 = g_cnt_0 + _5140;
    assign _4889 = _4888 == _794;
    assign _4886 = g_cnt_0 == _794;
    assign _4890 = _796 ? _4889 : _4886;
    assign _4884 = ~ _593;
    assign _4885 = _547 & _4884;
    assign _4891 = _4885 & _4890;
    assign _4897 = _4891 & _4896;
    assign _4930 = _4897 & _4929;
    assign _4932 = _4930 ? _2201 : _4883;
    assign _4934 = _593 ? _2929 : _4932;
    assign _4880 = _837 ? _4878 : _2201;
    assign _4874 = _476 & _474;
    assign _4876 = _4874 ? _2286 : g_mode_0;
    assign _4878 = _818 ? _2286 : _4876;
    assign _4881 = _829 ? _4880 : _4878;
    assign _3976 = _837 ? _3975 : _3948;
    assign _3977 = _829 ? _3976 : _3948;
    assign _189 = _3977;
    always @(posedge _381) begin
        if (_379)
            _3948 <= _1972;
        else
            _3948 <= _189;
    end
    assign _3989 = ~ _3975;
    assign _3987 = ~ f_lane0_out;
    assign _3988 = _3975 ? f_lane0_out : _3987;
    always @* begin
        case (_356)
        0:
            _3990 <= _3975;
        1:
            _3990 <= _3988;
        2:
            _3990 <= _3989;
        default:
            _3990 <= _3975;
        endcase
    end
    assign _3991 = _837 ? _3990 : _1974;
    assign _3992 = _829 ? _3991 : f_lane0_out;
    assign _3984 = ~ _828;
    assign _3981 = _356 == _2286;
    assign _3978 = ~ _365;
    assign _3979 = _451 & _3978;
    assign _3982 = _3979 & _3981;
    assign _3983 = _3982 & _546;
    assign _3985 = _3983 & _3984;
    assign _3993 = _3985 ? _3948 : _3992;
    assign _3995 = _562 ? _1974 : _3993;
    assign _3997 = _813 ? _1974 : _3995;
    assign _3999 = _446 ? _1974 : _3997;
    assign _4001 = _444 ? _1974 : _3999;
    assign _190 = _4001;
    always @(posedge _381) begin
        if (_379)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _190;
    end
    assign _560 = _467 == f_lane0_out;
    assign _561 = ~ _560;
    assign _554 = _356 == _2286;
    assign _555 = ~ _554;
    assign _551 = ~ _360;
    assign _192 = host_lane0_readback;
    assign _548 = ~ _365;
    assign _549 = _451 & _548;
    assign _550 = _549 & _192;
    assign _552 = _550 & _551;
    assign _556 = _552 & _555;
    assign _557 = _556 & _546;
    assign _562 = _557 & _561;
    assign _4883 = _562 ? _2929 : _4881;
    assign _524 = _509 == _1819;
    assign _521 = _520 == _509;
    assign _514 = _485 == _509;
    assign _512 = ~ _476;
    assign _503 = _351[15:2];
    assign _504 = { _2929,
                    _503 };
    assign _500 = _351[15:1];
    assign _501 = { _1972,
                    _500 };
    assign _505 = _501 + _504;
    assign _497 = _351[15:1];
    assign _498 = { _1972,
                    _497 };
    assign _495 = _365 & _478;
    assign _506 = _495 ? _505 : _498;
    always @(posedge _381) begin
        if (_379)
            _509 <= _1819;
        else
            _509 <= _506;
    end
    assign _510 = _485 < _509;
    assign _487 = _351[15:2];
    assign _488 = { _2929,
                    _487 };
    always @(posedge _381) begin
        if (_379)
            _491 <= _1819;
        else
            _491 <= _488;
    end
    assign _4862 = ~ _476;
    assign _4863 = _511 & _4862;
    assign _4864 = _4863 ? _520 : _485;
    assign _4866 = _481 ? _1819 : _4864;
    assign _4868 = _4866 + _5140;
    assign _4032 = _4026 == _1776;
    assign _4028 = { gnd,
                     _520 };
    assign _4029 = _4028 == _4026;
    assign _4022 = { gnd,
                     _351 };
    always @(posedge _381) begin
        if (_379)
            _4025 <= _1776;
        else
            _4025 <= _4022;
    end
    assign _4017 = 17'b00000000000000001;
    assign _4016 = { gnd,
                     _351 };
    assign _4018 = _4016 - _4017;
    always @(posedge _381) begin
        if (_379)
            _4021 <= _1776;
        else
            _4021 <= _4018;
    end
    assign _194 = host_lane0_div_frac;
    assign _4036 = { gnd,
                     _194 };
    assign _4038 = _4037[7:0];
    assign _4039 = _4034 ? _4038 : _4010;
    assign _4040 = _4007 ? _4039 : _4010;
    assign _4042 = _446 ? _419 : _4040;
    assign _195 = _4042;
    always @(posedge _381) begin
        if (_379)
            _4010 <= _419;
        else
            _4010 <= _195;
    end
    assign _4035 = { gnd,
                     _4010 };
    assign _4037 = _4035 + _4036;
    assign _4043 = _4037[8:8];
    assign _4044 = _4034 ? _4043 : _4015;
    assign _4045 = _4007 ? _4044 : _4015;
    assign _4047 = _446 ? _1972 : _4045;
    assign _196 = _4047;
    always @(posedge _381) begin
        if (_379)
            _4015 <= _1972;
        else
            _4015 <= _196;
    end
    assign _4026 = _4015 ? _4025 : _4021;
    assign _4012 = { gnd,
                     _485 };
    assign _4027 = _4012 == _4026;
    assign _4030 = _513 ? _4029 : _4027;
    assign _4033 = _481 ? _4032 : _4030;
    assign _4011 = ~ _360;
    assign _4034 = _4011 & _4033;
    assign _4870 = _4034 ? _1819 : _4868;
    assign _4006 = ~ _360;
    assign _4860 = ~ _2142;
    assign _4853 = _3894 ? _1974 : _3889;
    assign _1947 = ~ _1946;
    assign _1940 = g_bitpos_0 == _564;
    assign _198 = host_lane0_stuff_len;
    assign _4842 = g_run_0 + _594;
    assign _4843 = _583 ? _4842 : _564;
    assign _4838 = g_run_0 + _594;
    assign _4834 = _583 == g_last_0;
    assign _4832 = g_run_0 == _564;
    assign _4833 = ~ _4832;
    assign _4835 = _4833 & _4834;
    assign _4839 = _4835 ? _4838 : _594;
    assign _4830 = _345 == _2286;
    assign _4844 = _4830 ? _4843 : _4839;
    assign _4845 = _593 ? _4828 : _4844;
    assign _4824 = g_run_0 + _594;
    assign _4825 = _3975 ? _4824 : _564;
    assign _4820 = g_run_0 + _594;
    assign _4816 = _3975 == g_last_0;
    assign _4814 = g_run_0 == _564;
    assign _4815 = ~ _4814;
    assign _4817 = _4815 & _4816;
    assign _4821 = _4817 ? _4820 : _594;
    assign _4812 = _345 == _2286;
    assign _4826 = _4812 ? _4825 : _4821;
    assign _4063 = _4062 ? _4060 : g_lim;
    assign _4064 = g_len_cap ? _4063 : g_lim;
    assign _199 = _4064;
    always @(posedge _381) begin
        if (_379)
            g_lim <= _419;
        else
            g_lim <= _199;
    end
    assign _793 = { _419,
                    g_lim };
    assign _201 = host_lane0_frame_bits;
    assign _3313 = g_sr[14:0];
    assign _3314 = { _3313,
                     _583 };
    assign _4065 = _781 ? _3314 : g_sr;
    assign _4066 = _593 ? g_sr : _4065;
    assign _4067 = _547 ? _4066 : g_sr;
    assign _4069 = _446 ? _1819 : _4067;
    assign _202 = _4069;
    always @(posedge _381) begin
        if (_379)
            g_sr <= _1819;
        else
            g_sr <= _202;
    end
    assign _4055 = g_sr[3:0];
    assign _204 = host_lane0_len_max;
    assign _4056 = _204 < _4055;
    assign _4057 = _4056 ? _204 : _4055;
    assign _4059 = { _1972,
                     _4057,
                     _564 };
    assign _4053 = { _2929,
                     _324 };
    assign _4060 = _4053 + _4059;
    assign _4061 = { _419,
                     _4060 };
    assign _4062 = _4061 < _201;
    assign _4090 = _4062 ? _1974 : g_len_known;
    assign _4076 = g_cnt_0[5:0];
    assign _4077 = _4076 == _331;
    assign _4072 = g_cnt_0[15:6];
    assign _4074 = _4072 == _2253;
    assign _4070 = ~ _333;
    assign _206 = host_lane0_len_en;
    assign _4071 = _206 & _4070;
    assign _4075 = _4071 & _4074;
    assign _4078 = _4075 & _4077;
    assign _4080 = _4078 ? _1974 : g_len_cap;
    assign _4081 = _796 ? _4080 : g_len_cap;
    assign _4082 = _781 ? _4081 : g_len_cap;
    assign _4083 = _593 ? g_len_cap : _4082;
    assign _4084 = _547 ? _4083 : g_len_cap;
    assign _4086 = g_len_cap ? _1972 : _4084;
    assign _4088 = _446 ? _1972 : _4086;
    assign _207 = _4088;
    always @(posedge _381) begin
        if (_379)
            g_len_cap <= _1972;
        else
            g_len_cap <= _207;
    end
    assign _4091 = g_len_cap ? _4090 : g_len_known;
    assign _4093 = _446 ? _1972 : _4091;
    assign _208 = _4093;
    always @(posedge _381) begin
        if (_379)
            g_len_known <= _1972;
        else
            g_len_known <= _208;
    end
    assign _794 = g_len_known ? _793 : _201;
    assign _4804 = g_cnt_0 + _5140;
    assign _4805 = _796 ? _4804 : _4802;
    assign _4806 = _781 ? _4805 : _4802;
    assign _4787 = _593 ? _4786 : _583;
    assign _3972 = _3964[7:7];
    assign _3971 = _3964[6:6];
    assign _3970 = _3964[5:5];
    assign _3969 = _3964[4:4];
    assign _3968 = _3964[3:3];
    assign _3967 = _3964[2:2];
    assign _3966 = _3964[1:1];
    assign _3962 = _3954[7:7];
    assign _3961 = _3954[6:6];
    assign _3960 = _3954[5:5];
    assign _3959 = _3954[4:4];
    assign _3958 = _3954[3:3];
    assign _3957 = _3954[2:2];
    assign _3956 = _3954[1:1];
    assign _4131 = _373[127:120];
    assign _4130 = _373[119:112];
    assign _4129 = _373[111:104];
    assign _4128 = _373[103:96];
    assign _4127 = _373[95:88];
    assign _4126 = _373[87:80];
    assign _4125 = _373[79:72];
    assign _4124 = _373[71:64];
    assign _4123 = _373[63:56];
    assign _4122 = _373[55:48];
    assign _4121 = _373[47:40];
    assign _4120 = _373[39:32];
    assign _4119 = _373[31:24];
    assign _4118 = _373[23:16];
    assign _4117 = _373[15:8];
    assign _4116 = _373[7:0];
    assign _4094 = f_pkt_addr0[3:0];
    assign _209 = _4094;
    always @(posedge _381) begin
        if (_379)
            _4115 <= _422;
        else
            _4115 <= _209;
    end
    always @* begin
        case (_4115)
        0:
            _4132 <= _4116;
        1:
            _4132 <= _4117;
        2:
            _4132 <= _4118;
        3:
            _4132 <= _4119;
        4:
            _4132 <= _4120;
        5:
            _4132 <= _4121;
        6:
            _4132 <= _4122;
        7:
            _4132 <= _4123;
        8:
            _4132 <= _4124;
        9:
            _4132 <= _4125;
        10:
            _4132 <= _4126;
        11:
            _4132 <= _4127;
        12:
            _4132 <= _4128;
        13:
            _4132 <= _4129;
        14:
            _4132 <= _4130;
        default:
            _4132 <= _4131;
        endcase
    end
    assign _4105 = f_pkt_g0 & f_pkt_tx_req0;
    assign _4107 = _4102 ? _1972 : _4105;
    assign _4109 = _4100 ? _1972 : _4107;
    assign _210 = _4109;
    always @(posedge _381) begin
        if (_379)
            _3894 <= _1972;
        else
            _3894 <= _210;
    end
    assign _4133 = _3894 ? _4132 : _4112;
    assign _211 = _4133;
    always @(posedge _381) begin
        if (_379)
            _4112 <= _419;
        else
            _4112 <= _211;
    end
    assign _212 = _4112;
    assign _3949 = ~ _365;
    assign _3950 = _367 & _3949;
    assign _3951 = _3950 ? _212 : _3607;
    assign _213 = _3889;
    assign _1945 = ~ _213;
    assign _4693 = _319 + _3282;
    assign _4691 = _319 - _3282;
    assign _4694 = _3413 ? _4693 : _4691;
    assign _862 = _319 == _859;
    assign _3412 = ~ _862;
    assign _3409 = ~ _317;
    assign _215 = host_tx_push;
    assign _3410 = _215 & _3409;
    assign _4687 = _4381 ? _892 : _1972;
    assign _968 = _302 & _313;
    assign _969 = ~ _968;
    assign _962 = ~ _923;
    assign _956 = g_bitpos + _594;
    assign _951 = ~ _733;
    assign g_tx_bit = _941 & _949;
    assign _952 = g_tx_bit & _951;
    assign _953 = _952 & g_data_left;
    assign _954 = _917 | _953;
    assign _957 = _954 ? _956 : g_bitpos;
    assign _959 = _957 == _564;
    assign _960 = ~ _959;
    assign _926 = _925 & _313;
    assign _961 = _926 & _960;
    assign _963 = _961 & _962;
    always @(posedge _381) begin
        if (_379)
            _966 <= _1972;
        else
            _966 <= _963;
    end
    assign _922 = g_bitpos == _2034;
    assign _913 = g_cnt[5:0];
    assign _914 = _913 < _231;
    assign _915 = ~ _914;
    assign _909 = g_cnt[15:6];
    assign _911 = _909 == _2253;
    assign _912 = ~ _911;
    assign _916 = _912 | _915;
    assign _4675 = ~ _309;
    assign _4676 = _313 & _4675;
    assign _4677 = _4676 | _928;
    assign _4680 = _4677 ? _2285 : _2286;
    assign _4668 = ~ _949;
    assign _4669 = _941 & _4668;
    assign _4670 = _757 | _4669;
    assign _4671 = _4670 | _4660;
    assign _4673 = _4671 ? _2286 : _4667;
    assign _4654 = g_run + _594;
    assign _4651 = g_run + _594;
    assign _4647 = vdd == g_last;
    assign _4645 = g_run == _564;
    assign _4646 = ~ _4645;
    assign _4648 = _4646 & _4647;
    assign _4652 = _4648 ? _4651 : _594;
    assign _4643 = _292 == _2286;
    assign _4655 = _4643 ? _4654 : _4652;
    assign _4656 = _4655 == _223;
    assign _4637 = g_run + _594;
    assign _4633 = gnd == g_last;
    assign _4631 = g_run == _564;
    assign _4632 = ~ _4631;
    assign _4634 = _4632 & _4633;
    assign _4638 = _4634 ? _4637 : _594;
    assign _4629 = _292 == _2286;
    assign _4640 = _4629 ? _564 : _4638;
    assign _4641 = _4640 == _223;
    assign _4657 = _739 ? _4656 : _4641;
    assign _4658 = _728 & _4657;
    assign _4659 = ~ _4658;
    assign _4625 = g_left == _3282;
    assign _4623 = g_left == _3401;
    assign _4626 = _3259 ? _4625 : _4623;
    assign _4618 = g_cnt + _5140;
    assign _4619 = _4618 == _906;
    assign _4616 = g_cnt == _906;
    assign _4620 = _908 ? _4619 : _4616;
    assign _4614 = ~ _748;
    assign _4615 = _703 & _4614;
    assign _4621 = _4615 & _4620;
    assign _4627 = _4621 & _4626;
    assign _4660 = _4627 & _4659;
    assign _4662 = _4660 ? _2201 : _4613;
    assign _4664 = _748 ? _2929 : _4662;
    assign _4610 = _949 ? _4608 : _2201;
    assign _4604 = _632 & _630;
    assign _4606 = _4604 ? _2286 : g_mode;
    assign _4608 = _930 ? _2286 : _4606;
    assign _4611 = _941 ? _4610 : _4608;
    assign _4164 = _949 ? _4163 : _4136;
    assign _4165 = _941 ? _4164 : _4136;
    assign _216 = _4165;
    always @(posedge _381) begin
        if (_379)
            _4136 <= _1972;
        else
            _4136 <= _216;
    end
    assign _4177 = ~ _4163;
    assign _4175 = ~ f_lane1_out;
    assign _4176 = _4163 ? f_lane1_out : _4175;
    always @* begin
        case (_307)
        0:
            _4178 <= _4163;
        1:
            _4178 <= _4176;
        2:
            _4178 <= _4177;
        default:
            _4178 <= _4163;
        endcase
    end
    assign _4179 = _949 ? _4178 : _1974;
    assign _4180 = _941 ? _4179 : f_lane1_out;
    assign _4172 = ~ _940;
    assign _4169 = _307 == _2286;
    assign _4166 = ~ _313;
    assign _4167 = _610 & _4166;
    assign _4170 = _4167 & _4169;
    assign _4171 = _4170 & _702;
    assign _4173 = _4171 & _4172;
    assign _4181 = _4173 ? _4136 : _4180;
    assign _4183 = _718 ? _1974 : _4181;
    assign _4185 = _925 ? _1974 : _4183;
    assign _4187 = _605 ? _1974 : _4185;
    assign _4189 = _603 ? _1974 : _4187;
    assign _217 = _4189;
    always @(posedge _381) begin
        if (_379)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _217;
    end
    assign _716 = _623 == f_lane1_out;
    assign _717 = ~ _716;
    assign _680 = _665 == _1819;
    assign _677 = _676 == _665;
    assign _670 = _641 == _665;
    assign _668 = ~ _632;
    assign _659 = _298[15:2];
    assign _660 = { _2929,
                    _659 };
    assign _656 = _298[15:1];
    assign _657 = { _1972,
                    _656 };
    assign _661 = _657 + _660;
    assign _653 = _298[15:1];
    assign _654 = { _1972,
                    _653 };
    assign _651 = _313 & _634;
    assign _662 = _651 ? _661 : _654;
    always @(posedge _381) begin
        if (_379)
            _665 <= _1819;
        else
            _665 <= _662;
    end
    assign _666 = _641 < _665;
    assign _643 = _298[15:2];
    assign _644 = { _2929,
                    _643 };
    always @(posedge _381) begin
        if (_379)
            _647 <= _1819;
        else
            _647 <= _644;
    end
    assign _4592 = ~ _632;
    assign _4593 = _667 & _4592;
    assign _4594 = _4593 ? _676 : _641;
    assign _4596 = _637 ? _1819 : _4594;
    assign _4598 = _4596 + _5140;
    assign _4220 = _4214 == _1776;
    assign _4216 = { gnd,
                     _676 };
    assign _4217 = _4216 == _4214;
    assign _4210 = { gnd,
                     _298 };
    always @(posedge _381) begin
        if (_379)
            _4213 <= _1776;
        else
            _4213 <= _4210;
    end
    assign _4204 = { gnd,
                     _298 };
    assign _4206 = _4204 - _4017;
    always @(posedge _381) begin
        if (_379)
            _4209 <= _1776;
        else
            _4209 <= _4206;
    end
    assign _219 = host_lane1_div_frac;
    assign _4224 = { gnd,
                     _219 };
    assign _4226 = _4225[7:0];
    assign _4227 = _4222 ? _4226 : _4198;
    assign _4228 = _4195 ? _4227 : _4198;
    assign _4230 = _605 ? _419 : _4228;
    assign _220 = _4230;
    always @(posedge _381) begin
        if (_379)
            _4198 <= _419;
        else
            _4198 <= _220;
    end
    assign _4223 = { gnd,
                     _4198 };
    assign _4225 = _4223 + _4224;
    assign _4231 = _4225[8:8];
    assign _4232 = _4222 ? _4231 : _4203;
    assign _4233 = _4195 ? _4232 : _4203;
    assign _4235 = _605 ? _1972 : _4233;
    assign _221 = _4235;
    always @(posedge _381) begin
        if (_379)
            _4203 <= _1972;
        else
            _4203 <= _221;
    end
    assign _4214 = _4203 ? _4213 : _4209;
    assign _4200 = { gnd,
                     _641 };
    assign _4215 = _4200 == _4214;
    assign _4218 = _669 ? _4217 : _4215;
    assign _4221 = _637 ? _4220 : _4218;
    assign _4199 = ~ _309;
    assign _4222 = _4199 & _4221;
    assign _4600 = _4222 ? _1819 : _4598;
    assign _4194 = ~ _309;
    assign _4590 = ~ _2118;
    assign _4583 = _3917 ? _1974 : _3912;
    assign _1963 = ~ _1962;
    assign _1956 = g_bitpos == _564;
    assign _223 = host_lane1_stuff_len;
    assign _4572 = g_run + _594;
    assign _4573 = _739 ? _4572 : _564;
    assign _4568 = g_run + _594;
    assign _4564 = _739 == g_last;
    assign _4562 = g_run == _564;
    assign _4563 = ~ _4562;
    assign _4565 = _4563 & _4564;
    assign _4569 = _4565 ? _4568 : _594;
    assign _4560 = _292 == _2286;
    assign _4574 = _4560 ? _4573 : _4569;
    assign _4575 = _748 ? _4558 : _4574;
    assign _4554 = g_run + _594;
    assign _4555 = _4163 ? _4554 : _564;
    assign _4550 = g_run + _594;
    assign _4546 = _4163 == g_last;
    assign _4544 = g_run == _564;
    assign _4545 = ~ _4544;
    assign _4547 = _4545 & _4546;
    assign _4551 = _4547 ? _4550 : _594;
    assign _4542 = _292 == _2286;
    assign _4556 = _4542 ? _4555 : _4551;
    assign _4251 = _4250 ? _4248 : g_lim_0;
    assign _4252 = g_len_cap_0 ? _4251 : g_lim_0;
    assign _224 = _4252;
    always @(posedge _381) begin
        if (_379)
            g_lim_0 <= _419;
        else
            g_lim_0 <= _224;
    end
    assign _905 = { _419,
                    g_lim_0 };
    assign _226 = host_lane1_frame_bits;
    assign _3237 = g_sr_0[14:0];
    assign _3238 = { _3237,
                     _739 };
    assign _4253 = _893 ? _3238 : g_sr_0;
    assign _4254 = _748 ? g_sr_0 : _4253;
    assign _4255 = _703 ? _4254 : g_sr_0;
    assign _4257 = _605 ? _1819 : _4255;
    assign _227 = _4257;
    always @(posedge _381) begin
        if (_379)
            g_sr_0 <= _1819;
        else
            g_sr_0 <= _227;
    end
    assign _4243 = g_sr_0[3:0];
    assign _229 = host_lane1_len_max;
    assign _4244 = _229 < _4243;
    assign _4245 = _4244 ? _229 : _4243;
    assign _4247 = { _1972,
                     _4245,
                     _564 };
    assign _231 = host_lane1_skip;
    assign _4241 = { _2929,
                     _231 };
    assign _4248 = _4241 + _4247;
    assign _4249 = { _419,
                     _4248 };
    assign _4250 = _4249 < _226;
    assign _4278 = _4250 ? _1974 : g_len_known_0;
    assign _4264 = g_cnt[5:0];
    assign _4265 = _4264 == _278;
    assign _4260 = g_cnt[15:6];
    assign _4262 = _4260 == _2253;
    assign _4258 = ~ _280;
    assign _233 = host_lane1_len_en;
    assign _4259 = _233 & _4258;
    assign _4263 = _4259 & _4262;
    assign _4266 = _4263 & _4265;
    assign _4268 = _4266 ? _1974 : g_len_cap_0;
    assign _4269 = _908 ? _4268 : g_len_cap_0;
    assign _4270 = _893 ? _4269 : g_len_cap_0;
    assign _4271 = _748 ? g_len_cap_0 : _4270;
    assign _4272 = _703 ? _4271 : g_len_cap_0;
    assign _4274 = g_len_cap_0 ? _1972 : _4272;
    assign _4276 = _605 ? _1972 : _4274;
    assign _234 = _4276;
    always @(posedge _381) begin
        if (_379)
            g_len_cap_0 <= _1972;
        else
            g_len_cap_0 <= _234;
    end
    assign _4279 = g_len_cap_0 ? _4278 : g_len_known_0;
    assign _4281 = _605 ? _1972 : _4279;
    assign _235 = _4281;
    always @(posedge _381) begin
        if (_379)
            g_len_known_0 <= _1972;
        else
            g_len_known_0 <= _235;
    end
    assign _906 = g_len_known_0 ? _905 : _226;
    assign _4534 = g_cnt + _5140;
    assign _4535 = _908 ? _4534 : _4532;
    assign _4536 = _893 ? _4535 : _4532;
    assign _4517 = _748 ? _4516 : _739;
    assign _4160 = _4152[7:7];
    assign _4159 = _4152[6:6];
    assign _4158 = _4152[5:5];
    assign _4157 = _4152[4:4];
    assign _4156 = _4152[3:3];
    assign _4155 = _4152[2:2];
    assign _4154 = _4152[1:1];
    assign _4150 = _4142[7:7];
    assign _4149 = _4142[6:6];
    assign _4148 = _4142[5:5];
    assign _4147 = _4142[4:4];
    assign _4146 = _4142[3:3];
    assign _4145 = _4142[2:2];
    assign _4144 = _4142[1:1];
    assign _4369 = _373[127:120];
    assign _4368 = _373[119:112];
    assign _4367 = _373[111:104];
    assign _4366 = _373[103:96];
    assign _4365 = _373[95:88];
    assign _4364 = _373[87:80];
    assign _4363 = _373[79:72];
    assign _4362 = _373[71:64];
    assign _4361 = _373[63:56];
    assign _4360 = _373[55:48];
    assign _4359 = _373[47:40];
    assign _4358 = _373[39:32];
    assign _4357 = _373[31:24];
    assign _4356 = _373[23:16];
    assign _4355 = _373[15:8];
    assign _4354 = _373[7:0];
    assign _4282 = f_pkt_addr1[3:0];
    assign _236 = _4282;
    always @(posedge _381) begin
        if (_379)
            _4353 <= _422;
        else
            _4353 <= _236;
    end
    always @* begin
        case (_4353)
        0:
            _4370 <= _4354;
        1:
            _4370 <= _4355;
        2:
            _4370 <= _4356;
        3:
            _4370 <= _4357;
        4:
            _4370 <= _4358;
        5:
            _4370 <= _4359;
        6:
            _4370 <= _4360;
        7:
            _4370 <= _4361;
        8:
            _4370 <= _4362;
        9:
            _4370 <= _4363;
        10:
            _4370 <= _4364;
        11:
            _4370 <= _4365;
        12:
            _4370 <= _4366;
        13:
            _4370 <= _4367;
        14:
            _4370 <= _4368;
        default:
            _4370 <= _4369;
        endcase
    end
    assign _3921 = _302 & _313;
    assign _3922 = _3921 & f_pkt_wv1;
    assign _2116 = f_pkt_addr1 < _2026;
    assign _2117 = ~ _2116;
    assign _2111 = { gnd,
                     _406 };
    assign _238 = host_pkt1_start;
    assign _2110 = { gnd,
                     _238 };
    assign f_pkt_addr1 = _2110 + _2111;
    assign _2113 = f_pkt_addr1[12:12];
    assign _2114 = ~ _2113;
    assign _240 = host_pkt1_len;
    assign _4300 = 12'b000000000001;
    assign _4301 = _406 + _4300;
    assign _4298 = _406 + _4300;
    assign _4296 = f_pkt_g1 & f_pkt_tx_req1;
    assign _4299 = _4296 ? _4298 : _406;
    assign _2105 = _2103 == _2285;
    assign f_pkt_wr1 = f_rmw_go & _2105;
    assign _4284 = f_pkt_wr1 ? _1972 : f_pkt_wv1;
    assign _4286 = f_pkt_acc1 ? _1974 : _4284;
    assign _4288 = f_spec_we ? _1972 : _4286;
    assign _241 = _4288;
    always @(posedge _381) begin
        if (_379)
            f_pkt_wv1 <= _1972;
        else
            f_pkt_wv1 <= _241;
    end
    assign _2087 = ~ f_pkt_wv1;
    assign _2107 = _2087 | f_pkt_wr1;
    assign _2082 = _302 & _313;
    assign f_pkt_push1 = _967 & _2082;
    assign _2108 = f_pkt_push1 & _2107;
    assign f_pkt_acc1 = _2108 & _2118;
    assign _4302 = f_pkt_acc1 ? _4301 : _4299;
    assign _4304 = _4290 ? _2301 : _4302;
    assign _242 = _4304;
    always @(posedge _381) begin
        if (_379)
            _406 <= _2301;
        else
            _406 <= _242;
    end
    assign _2109 = _406 < _240;
    assign _2115 = _2109 & _2114;
    assign _2118 = _2115 & _2117;
    assign _3918 = ~ _3917;
    assign _3913 = ~ _3912;
    assign _1984 = _632 | _610;
    assign _4312 = _4290 ? _1974 : _3907;
    assign _4314 = _4310 ? _1972 : _4312;
    assign _243 = _4314;
    always @(posedge _381) begin
        if (_379)
            _3907 <= _1972;
        else
            _3907 <= _243;
    end
    assign _3903 = ~ _313;
    assign _3904 = _302 & _3903;
    assign _3908 = _3904 & _3907;
    assign _3909 = _3908 & _1984;
    assign _3914 = _3909 & _3913;
    assign _3919 = _3914 & _3918;
    assign f_pkt_tx_req1 = _3919 & _2118;
    assign _4294 = f_pkt_tx_req1 | _3922;
    assign _4338 = f_pkt_wr0 ? _1972 : f_pkt_wv0;
    assign _401 = 7'b1000000;
    assign _4318 = _401 < _245;
    assign _245 = host_spec_locs;
    assign _4316 = _245 == _2281;
    assign _4319 = _4316 | _4318;
    assign _4321 = _4319 ? _401 : _245;
    assign _4322 = f_spec_we ? _4321 : _403;
    assign _246 = _4322;
    always @(posedge _381) begin
        if (_379)
            _403 <= _401;
        else
            _403 <= _246;
    end
    assign _2026 = { _403,
                     _3401 };
    assign _2140 = f_pkt_addr0 < _2026;
    assign _2141 = ~ _2140;
    assign _2135 = { gnd,
                     _409 };
    assign _248 = host_pkt0_start;
    assign _2134 = { gnd,
                     _248 };
    assign f_pkt_addr0 = _2134 + _2135;
    assign _2137 = f_pkt_addr0[12:12];
    assign _2138 = ~ _2137;
    assign _250 = host_pkt0_len;
    assign _4328 = _409 + _4300;
    assign _4325 = _409 + _4300;
    assign _4323 = f_pkt_g0 & f_pkt_tx_req0;
    assign _4326 = _4323 ? _4325 : _409;
    assign _4329 = f_pkt_acc0 ? _4328 : _4326;
    assign _4331 = _4102 ? _2301 : _4329;
    assign _251 = _4331;
    always @(posedge _381) begin
        if (_379)
            _409 <= _2301;
        else
            _409 <= _251;
    end
    assign _2133 = _409 < _250;
    assign _2139 = _2133 & _2138;
    assign _2142 = _2139 & _2141;
    assign _4334 = f_pkt_g1 ? _2285 : _2286;
    assign _4336 = f_pkt_g0 ? _2929 : _4334;
    assign _252 = _4336;
    always @(posedge _381) begin
        if (_379)
            _2103 <= _2929;
        else
            _2103 <= _252;
    end
    assign _2129 = _2103 == _2929;
    assign f_pkt_wr0 = f_rmw_go & _2129;
    assign _2127 = ~ f_pkt_wv0;
    assign _2131 = _2127 | f_pkt_wr0;
    assign _2122 = _367 & _365;
    assign f_pkt_push0 = _855 & _2122;
    assign _2132 = f_pkt_push0 & _2131;
    assign f_pkt_acc0 = _2132 & _2142;
    assign _4340 = f_pkt_acc0 ? _1974 : _4338;
    assign _4342 = f_spec_we ? _1972 : _4340;
    assign _253 = _4342;
    always @(posedge _381) begin
        if (_379)
            f_pkt_wv0 <= _1972;
        else
            f_pkt_wv0 <= _253;
    end
    assign _3898 = _367 & _365;
    assign _3899 = _3898 & f_pkt_wv0;
    assign _4291 = f_pkt_tx_req0 | _3899;
    assign _4292 = ~ _4291;
    assign _4293 = _3879 & _4292;
    assign f_pkt_g1 = _4293 & _4294;
    assign _4343 = f_pkt_g1 & f_pkt_tx_req1;
    assign _4345 = _4290 ? _1972 : _4343;
    assign _4347 = _4310 ? _1972 : _4345;
    assign _254 = _4347;
    always @(posedge _381) begin
        if (_379)
            _3917 <= _1972;
        else
            _3917 <= _254;
    end
    assign _4371 = _3917 ? _4370 : _4350;
    assign _255 = _4371;
    always @(posedge _381) begin
        if (_379)
            _4350 <= _419;
        else
            _4350 <= _255;
    end
    assign _256 = _4350;
    assign _3604 = _3416 == _2921;
    assign _3605 = _3413 & _3604;
    always @(posedge _381) begin
        if (_379)
            _3606 <= _419;
        else
            if (_3605)
                _3606 <= _3406;
    end
    assign _3598 = _3416 == _2915;
    assign _3599 = _3413 & _3598;
    always @(posedge _381) begin
        if (_379)
            _3600 <= _419;
        else
            if (_3599)
                _3600 <= _3406;
    end
    assign _3592 = _3416 == _2909;
    assign _3593 = _3413 & _3592;
    always @(posedge _381) begin
        if (_379)
            _3594 <= _419;
        else
            if (_3593)
                _3594 <= _3406;
    end
    assign _3586 = _3416 == _2903;
    assign _3587 = _3413 & _3586;
    always @(posedge _381) begin
        if (_379)
            _3588 <= _419;
        else
            if (_3587)
                _3588 <= _3406;
    end
    assign _3580 = _3416 == _2897;
    assign _3581 = _3413 & _3580;
    always @(posedge _381) begin
        if (_379)
            _3582 <= _419;
        else
            if (_3581)
                _3582 <= _3406;
    end
    assign _3574 = _3416 == _2891;
    assign _3575 = _3413 & _3574;
    always @(posedge _381) begin
        if (_379)
            _3576 <= _419;
        else
            if (_3575)
                _3576 <= _3406;
    end
    assign _3568 = _3416 == _2885;
    assign _3569 = _3413 & _3568;
    always @(posedge _381) begin
        if (_379)
            _3570 <= _419;
        else
            if (_3569)
                _3570 <= _3406;
    end
    assign _3562 = _3416 == _2879;
    assign _3563 = _3413 & _3562;
    always @(posedge _381) begin
        if (_379)
            _3564 <= _419;
        else
            if (_3563)
                _3564 <= _3406;
    end
    assign _3556 = _3416 == _2873;
    assign _3557 = _3413 & _3556;
    always @(posedge _381) begin
        if (_379)
            _3558 <= _419;
        else
            if (_3557)
                _3558 <= _3406;
    end
    assign _3550 = _3416 == _2867;
    assign _3551 = _3413 & _3550;
    always @(posedge _381) begin
        if (_379)
            _3552 <= _419;
        else
            if (_3551)
                _3552 <= _3406;
    end
    assign _3544 = _3416 == _2861;
    assign _3545 = _3413 & _3544;
    always @(posedge _381) begin
        if (_379)
            _3546 <= _419;
        else
            if (_3545)
                _3546 <= _3406;
    end
    assign _3538 = _3416 == _2855;
    assign _3539 = _3413 & _3538;
    always @(posedge _381) begin
        if (_379)
            _3540 <= _419;
        else
            if (_3539)
                _3540 <= _3406;
    end
    assign _3532 = _3416 == _2849;
    assign _3533 = _3413 & _3532;
    always @(posedge _381) begin
        if (_379)
            _3534 <= _419;
        else
            if (_3533)
                _3534 <= _3406;
    end
    assign _3526 = _3416 == _2843;
    assign _3527 = _3413 & _3526;
    always @(posedge _381) begin
        if (_379)
            _3528 <= _419;
        else
            if (_3527)
                _3528 <= _3406;
    end
    assign _3520 = _3416 == _2837;
    assign _3521 = _3413 & _3520;
    always @(posedge _381) begin
        if (_379)
            _3522 <= _419;
        else
            if (_3521)
                _3522 <= _3406;
    end
    assign _3514 = _3416 == _2831;
    assign _3515 = _3413 & _3514;
    always @(posedge _381) begin
        if (_379)
            _3516 <= _419;
        else
            if (_3515)
                _3516 <= _3406;
    end
    assign _3508 = _3416 == _2825;
    assign _3509 = _3413 & _3508;
    always @(posedge _381) begin
        if (_379)
            _3510 <= _419;
        else
            if (_3509)
                _3510 <= _3406;
    end
    assign _3502 = _3416 == _2819;
    assign _3503 = _3413 & _3502;
    always @(posedge _381) begin
        if (_379)
            _3504 <= _419;
        else
            if (_3503)
                _3504 <= _3406;
    end
    assign _3496 = _3416 == _2813;
    assign _3497 = _3413 & _3496;
    always @(posedge _381) begin
        if (_379)
            _3498 <= _419;
        else
            if (_3497)
                _3498 <= _3406;
    end
    assign _3490 = _3416 == _2807;
    assign _3491 = _3413 & _3490;
    always @(posedge _381) begin
        if (_379)
            _3492 <= _419;
        else
            if (_3491)
                _3492 <= _3406;
    end
    assign _3484 = _3416 == _2801;
    assign _3485 = _3413 & _3484;
    always @(posedge _381) begin
        if (_379)
            _3486 <= _419;
        else
            if (_3485)
                _3486 <= _3406;
    end
    assign _3478 = _3416 == _2795;
    assign _3479 = _3413 & _3478;
    always @(posedge _381) begin
        if (_379)
            _3480 <= _419;
        else
            if (_3479)
                _3480 <= _3406;
    end
    assign _3472 = _3416 == _2789;
    assign _3473 = _3413 & _3472;
    always @(posedge _381) begin
        if (_379)
            _3474 <= _419;
        else
            if (_3473)
                _3474 <= _3406;
    end
    assign _3466 = _3416 == _2783;
    assign _3467 = _3413 & _3466;
    always @(posedge _381) begin
        if (_379)
            _3468 <= _419;
        else
            if (_3467)
                _3468 <= _3406;
    end
    assign _3460 = _3416 == _2777;
    assign _3461 = _3413 & _3460;
    always @(posedge _381) begin
        if (_379)
            _3462 <= _419;
        else
            if (_3461)
                _3462 <= _3406;
    end
    assign _3454 = _3416 == _2771;
    assign _3455 = _3413 & _3454;
    always @(posedge _381) begin
        if (_379)
            _3456 <= _419;
        else
            if (_3455)
                _3456 <= _3406;
    end
    assign _3448 = _3416 == _2765;
    assign _3449 = _3413 & _3448;
    always @(posedge _381) begin
        if (_379)
            _3450 <= _419;
        else
            if (_3449)
                _3450 <= _3406;
    end
    assign _3442 = _3416 == _2759;
    assign _3443 = _3413 & _3442;
    always @(posedge _381) begin
        if (_379)
            _3444 <= _419;
        else
            if (_3443)
                _3444 <= _3406;
    end
    assign _3436 = _3416 == _2753;
    assign _3437 = _3413 & _3436;
    always @(posedge _381) begin
        if (_379)
            _3438 <= _419;
        else
            if (_3437)
                _3438 <= _3406;
    end
    assign _3430 = _3416 == _2747;
    assign _3431 = _3413 & _3430;
    always @(posedge _381) begin
        if (_379)
            _3432 <= _419;
        else
            if (_3431)
                _3432 <= _3406;
    end
    assign _3424 = _3416 == _2214;
    assign _3425 = _3413 & _3424;
    always @(posedge _381) begin
        if (_379)
            _3426 <= _419;
        else
            if (_3425)
                _3426 <= _3406;
    end
    assign _4373 = _3416 + _2214;
    assign _4374 = _3413 ? _4373 : _3416;
    assign _257 = _4374;
    always @(posedge _381) begin
        if (_379)
            _3416 <= _2212;
        else
            _3416 <= _257;
    end
    assign _3418 = _3416 == _2212;
    assign _3419 = _3413 & _3418;
    assign f_pkt_pd0 = _811 ? _3834 : g_byte_0;
    assign _4381 = _892 & _970;
    assign _4382 = _4381 ? f_pkt_pd1 : _4379;
    assign _4380 = _4376 ? f_pkt_pd1 : _4379;
    assign _4383 = _974 ? _4382 : _4380;
    assign _258 = _4383;
    always @(posedge _381) begin
        if (_379)
            _4379 <= _419;
        else
            _4379 <= _258;
    end
    assign f_pkt_pd1 = _923 ? _3821 : g_byte;
    assign _4419 = _892 ? _4379 : f_pkt_pd1;
    assign _4391 = _4390 ? _1317 : _4388;
    assign _4389 = _4385 ? _1317 : _4388;
    assign _4392 = _1864 ? _4391 : _4389;
    assign _259 = _4392;
    always @(posedge _381) begin
        if (_379)
            _4388 <= _419;
        else
            _4388 <= _259;
    end
    assign _4409 = _1317[6:0];
    assign _4410 = { _4409,
                     _4406 };
    assign _4407 = _1317[7:1];
    assign _4405 = _1037[7:7];
    assign _4404 = _1037[6:6];
    assign _4403 = _1037[5:5];
    assign _4402 = _1037[4:4];
    assign _4401 = _1037[3:3];
    assign _4400 = _1037[2:2];
    assign _4399 = _1037[1:1];
    assign _4398 = _1037[0:0];
    assign _4396 = _1403[102:100];
    assign _4395 = _1397[102:100];
    assign _4394 = _1391[102:100];
    assign _4393 = _1033[102:100];
    always @* begin
        case (f_winner)
        0:
            _4397 <= _4393;
        1:
            _4397 <= _4394;
        2:
            _4397 <= _4395;
        default:
            _4397 <= _4396;
        endcase
    end
    always @* begin
        case (_4397)
        0:
            _4406 <= _4398;
        1:
            _4406 <= _4399;
        2:
            _4406 <= _4400;
        3:
            _4406 <= _4401;
        4:
            _4406 <= _4402;
        5:
            _4406 <= _4403;
        6:
            _4406 <= _4404;
        default:
            _4406 <= _4405;
        endcase
    end
    assign _4408 = { _4406,
                     _4407 };
    always @* begin
        case (_1851)
        0:
            _4411 <= _1317;
        1:
            _4411 <= _4408;
        2:
            _4411 <= _4410;
        default:
            _4411 <= _1317;
        endcase
    end
    assign _4412 = _1837 ? _4411 : _1317;
    assign _260 = _4412;
    always @(posedge _381) begin
        if (_379)
            _1317 <= _419;
        else
            _1317 <= _260;
    end
    assign _4390 = _1006 & f_eng_push;
    assign _4416 = _4390 ? _1006 : _1972;
    assign _4384 = ~ _1006;
    assign _4385 = _4384 & f_eng_push;
    assign _4414 = _4385 ? _1974 : _1006;
    assign _1848 = _1403[97:96];
    assign _1847 = _1397[97:96];
    assign _1846 = _1391[97:96];
    assign _1845 = _1033[97:96];
    always @* begin
        case (f_winner)
        0:
            _1849 <= _1845;
        1:
            _1849 <= _1846;
        2:
            _1849 <= _1847;
        default:
            _1849 <= _1848;
        endcase
    end
    assign _1851 = _1017 ? _2929 : _1849;
    assign _1853 = _1851 == _2201;
    assign _1854 = _1837 & _1853;
    always @(posedge _381) begin
        if (_379)
            f_eng_push <= _1972;
        else
            f_eng_push <= _1854;
    end
    assign _1863 = _1006 | f_eng_push;
    assign _1860 = _892 | _970;
    assign _1861 = ~ _1860;
    assign _1859 = ~ _858;
    assign _1862 = _1859 & _1861;
    assign _1864 = _1862 & _1863;
    assign _4417 = _1864 ? _4416 : _4414;
    assign _261 = _4417;
    always @(posedge _381) begin
        if (_379)
            _1006 <= _1972;
        else
            _1006 <= _261;
    end
    assign _4418 = _1006 ? _4388 : _1317;
    assign _4420 = _974 ? _4419 : _4418;
    assign _4421 = _858 ? f_pkt_pd0 : _4420;
    assign _262 = _4421;
    assign _263 = _262;
    assign _265 = host_tx_data;
    assign _3406 = _318 ? _263 : _265;
    always @(posedge _381) begin
        if (_379)
            _3420 <= _419;
        else
            if (_3419)
                _3420 <= _3406;
    end
    assign _4427 = _3405 + _2214;
    assign _4424 = ~ _1320;
    assign _1965 = ~ _313;
    assign _1966 = _302 & _1965;
    assign _1967 = ~ _1966;
    assign _1968 = _1964 & _1967;
    assign _1949 = ~ _365;
    assign _1950 = _367 & _1949;
    assign _1951 = ~ _1950;
    assign _1952 = _1948 & _1951;
    assign _1969 = _1952 | _1968;
    assign _1934 = _1930 == _2286;
    assign _1929 = _1386[28:27];
    assign _1927 = _1403[95:94];
    assign _1926 = _1397[95:94];
    assign _1925 = _1391[95:94];
    assign _1924 = _1033[95:94];
    always @* begin
        case (f_winner)
        0:
            _1928 <= _1924;
        1:
            _1928 <= _1925;
        2:
            _1928 <= _1926;
        default:
            _1928 <= _1927;
        endcase
    end
    assign _1930 = _1017 ? _1929 : _1928;
    assign _1932 = _1930 == _2285;
    assign _1935 = _1932 | _1934;
    assign _4422 = _1837 & _1935;
    assign _4423 = _4422 | _1969;
    assign _266 = _4423;
    assign _4425 = _266 & _4424;
    assign _4428 = _4425 ? _4427 : _3405;
    assign _267 = _4428;
    always @(posedge _381) begin
        if (_379)
            _3405 <= _2212;
        else
            _3405 <= _267;
    end
    always @* begin
        case (_3405)
        0:
            _3607 <= _3420;
        1:
            _3607 <= _3426;
        2:
            _3607 <= _3432;
        3:
            _3607 <= _3438;
        4:
            _3607 <= _3444;
        5:
            _3607 <= _3450;
        6:
            _3607 <= _3456;
        7:
            _3607 <= _3462;
        8:
            _3607 <= _3468;
        9:
            _3607 <= _3474;
        10:
            _3607 <= _3480;
        11:
            _3607 <= _3486;
        12:
            _3607 <= _3492;
        13:
            _3607 <= _3498;
        14:
            _3607 <= _3504;
        15:
            _3607 <= _3510;
        16:
            _3607 <= _3516;
        17:
            _3607 <= _3522;
        18:
            _3607 <= _3528;
        19:
            _3607 <= _3534;
        20:
            _3607 <= _3540;
        21:
            _3607 <= _3546;
        22:
            _3607 <= _3552;
        23:
            _3607 <= _3558;
        24:
            _3607 <= _3564;
        25:
            _3607 <= _3570;
        26:
            _3607 <= _3576;
        27:
            _3607 <= _3582;
        28:
            _3607 <= _3588;
        29:
            _3607 <= _3594;
        30:
            _3607 <= _3600;
        default:
            _3607 <= _3606;
        endcase
    end
    assign _4137 = ~ _313;
    assign _4138 = _302 & _4137;
    assign _4139 = _4138 ? _256 : _3607;
    assign _268 = _3912;
    assign _1961 = ~ _268;
    assign _1959 = ~ _313;
    assign _1960 = _302 & _1959;
    assign _1962 = _1960 ? _1961 : _1320;
    assign _4141 = _1962 ? _881 : _4139;
    assign _3819 = g_byte[7:1];
    assign _3820 = { _739,
                     _3819 };
    assign _3817 = g_byte[6:0];
    assign _3818 = { _3817,
                     _739 };
    assign _3821 = _271 ? _3820 : _3818;
    assign _4433 = _917 ? _3821 : _4432;
    assign _4434 = _908 ? _4433 : _4432;
    assign _4435 = _893 ? _4434 : _4432;
    assign _4436 = _748 ? _4432 : _4435;
    assign _4429 = g_data_left ? _4142 : g_byte;
    assign _4430 = _733 ? g_byte : _4429;
    assign _4431 = _949 ? _4430 : g_byte;
    assign _4432 = _941 ? _4431 : g_byte;
    assign _4437 = _703 ? _4436 : _4432;
    assign _269 = _4437;
    always @(posedge _381) begin
        if (_379)
            g_byte <= _419;
        else
            g_byte <= _269;
    end
    assign _4142 = _1957 ? _4141 : g_byte;
    assign _4143 = _4142[0:0];
    assign _4151 = { _4143,
                     _4144,
                     _4145,
                     _4146,
                     _4147,
                     _4148,
                     _4149,
                     _4150 };
    assign _271 = host_lane1_lsb_first;
    assign _4152 = _271 ? _4142 : _4151;
    assign _4153 = _4152[0:0];
    assign _4445 = g_bitpos + _594;
    assign _4446 = _917 ? _4445 : _4443;
    assign _4447 = _908 ? _4446 : _4443;
    assign _4448 = _893 ? _4447 : _4443;
    assign _4449 = _748 ? _4443 : _4448;
    assign _4439 = g_bitpos + _594;
    assign _4440 = g_data_left ? _4439 : g_bitpos;
    assign _4441 = _733 ? g_bitpos : _4440;
    assign _4442 = _949 ? _4441 : g_bitpos;
    assign _4443 = _941 ? _4442 : g_bitpos;
    assign _4450 = _703 ? _4449 : _4443;
    assign _4452 = _605 ? _564 : _4450;
    assign _272 = _4452;
    always @(posedge _381) begin
        if (_379)
            g_bitpos <= _564;
        else
            g_bitpos <= _272;
    end
    always @* begin
        case (g_bitpos)
        0:
            _4161 <= _4153;
        1:
            _4161 <= _4154;
        2:
            _4161 <= _4155;
        3:
            _4161 <= _4156;
        4:
            _4161 <= _4157;
        5:
            _4161 <= _4158;
        6:
            _4161 <= _4159;
        default:
            _4161 <= _4160;
        endcase
    end
    assign _274 = host_lane1_crc_inv;
    assign _276 = host_lane1_init;
    assign _4505 = g_crc[30:0];
    assign _4507 = { _4505,
                     _1972 };
    assign _4498 = g_crc[31:31];
    assign _4499 = _739 ^ _4498;
    assign _4501 = _4499 ? _285 : _2329;
    assign _4495 = g_crc[30:0];
    assign _4497 = { _4495,
                     _1972 };
    assign _4502 = _4497 ^ _4501;
    assign _278 = host_lane1_len_pos;
    assign _4491 = g_cnt[5:0];
    assign _4492 = _4491 < _278;
    assign _4493 = ~ _4492;
    assign _4486 = g_cnt[15:6];
    assign _4488 = _4486 == _2253;
    assign _4489 = ~ _4488;
    assign _280 = host_lane1_crc_resid;
    assign _4485 = ~ _280;
    assign _4490 = _4485 | _4489;
    assign _4494 = _4490 | _4493;
    assign _4503 = _4494 ? _4502 : _4484;
    assign _4504 = _908 ? _4503 : _4484;
    assign _282 = host_lane1_crc_width;
    assign _4462 = g_left - _3282;
    assign _4463 = _3259 ? _4462 : _4460;
    assign _4464 = _893 ? _4463 : _4460;
    assign _4465 = _748 ? _4460 : _4464;
    assign _4456 = g_left - _3282;
    assign _4457 = g_data_left ? g_left : _4456;
    assign _4458 = _733 ? g_left : _4457;
    assign _4459 = _949 ? _4458 : g_left;
    assign _4460 = _941 ? _4459 : g_left;
    assign _4466 = _703 ? _4465 : _4460;
    assign _4467 = _4454 ? _282 : _4466;
    assign _4469 = _605 ? _3401 : _4467;
    assign _283 = _4469;
    always @(posedge _381) begin
        if (_379)
            g_left <= _3401;
        else
            g_left <= _283;
    end
    assign _947 = g_left == _3401;
    assign _948 = ~ _947;
    assign _3257 = ~ g_data_left;
    assign _3256 = _703 & _893;
    assign _3258 = _3256 & _3257;
    assign _3259 = _3258 & _948;
    assign _4508 = _3259 ? _4507 : _4504;
    assign _893 = ~ _733;
    assign _4509 = _893 ? _4508 : _4484;
    assign _4510 = _748 ? _4484 : _4509;
    assign _285 = host_lane1_poly;
    assign _4476 = g_crc[31:31];
    assign _4477 = _4163 ^ _4476;
    assign _4479 = _4477 ? _285 : _2329;
    assign _4473 = g_crc[30:0];
    assign _4475 = { _4473,
                     _1972 };
    assign _4480 = _4475 ^ _4479;
    assign _4470 = g_crc[30:0];
    assign _4472 = { _4470,
                     _1972 };
    assign _4481 = g_data_left ? _4480 : _4472;
    assign _4482 = _733 ? g_crc : _4481;
    assign _4483 = _949 ? _4482 : g_crc;
    assign _4484 = _941 ? _4483 : g_crc;
    assign _4511 = _703 ? _4510 : _4484;
    assign _4512 = _605 ? _276 : _4511;
    assign _4514 = _603 ? _2329 : _4512;
    assign _286 = _4514;
    always @(posedge _381) begin
        if (_379)
            g_crc <= _2329;
        else
            g_crc <= _286;
    end
    assign _3263 = g_crc[31:31];
    assign _3264 = _3263 ^ _274;
    assign _4162 = g_data_left ? _4161 : _3264;
    assign _4163 = _733 ? _745 : _4162;
    assign _4515 = _949 ? _4163 : g_last;
    assign _4516 = _941 ? _4515 : g_last;
    assign _4518 = _703 ? _4517 : _4516;
    assign _4520 = _605 ? _1974 : _4518;
    assign _287 = _4520;
    always @(posedge _381) begin
        if (_379)
            g_last <= vdd;
        else
            g_last <= _287;
    end
    assign _744 = ~ g_last;
    assign _741 = _292 == _2285;
    assign _745 = _741 ? _744 : gnd;
    assign _4522 = _307 == _2285;
    assign _4523 = _4522 ? _623 : g_prev;
    assign _4524 = _703 ? _4523 : g_prev;
    assign _4526 = _605 ? _1974 : _4524;
    assign _288 = _4526;
    always @(posedge _381) begin
        if (_379)
            g_prev <= vdd;
        else
            g_prev <= _288;
    end
    assign _738 = _623 == g_prev;
    assign _735 = _307 == _2285;
    assign _739 = _735 ? _738 : _623;
    assign _746 = _739 == _745;
    assign _747 = ~ _746;
    assign _748 = _733 & _747;
    assign _4537 = _748 ? _4532 : _4536;
    assign _4528 = g_cnt + _5140;
    assign _4529 = g_data_left ? _4528 : g_cnt;
    assign _4530 = _733 ? g_cnt : _4529;
    assign _4531 = _949 ? _4530 : g_cnt;
    assign _4532 = _941 ? _4531 : g_cnt;
    assign _4538 = _703 ? _4537 : _4532;
    assign _4540 = _605 ? _1819 : _4538;
    assign _289 = _4540;
    always @(posedge _381) begin
        if (_379)
            g_cnt <= _1819;
        else
            g_cnt <= _289;
    end
    assign g_data_left = g_cnt < _906;
    assign _942 = _733 | g_data_left;
    assign _949 = _942 | _948;
    assign _4557 = _949 ? _4556 : g_run;
    assign _4558 = _941 ? _4557 : g_run;
    assign _4576 = _703 ? _4575 : _4558;
    assign _4578 = _605 ? _564 : _4576;
    assign _290 = _4578;
    always @(posedge _381) begin
        if (_379)
            g_run <= _564;
        else
            g_run <= _290;
    end
    assign _732 = g_run == _223;
    assign _292 = host_lane1_stuff;
    assign _727 = _292 == _2929;
    assign _728 = ~ _727;
    assign _733 = _728 & _732;
    assign _1953 = ~ _733;
    assign _1954 = _1953 & g_data_left;
    assign _1957 = _1954 & _1956;
    assign _699 = ~ _693;
    assign _700 = _696 & _699;
    always @(posedge _381) begin
        if (_379)
            _696 <= _1972;
        else
            _696 <= _693;
    end
    assign _697 = ~ _696;
    assign _689 = _455[7:7];
    assign _688 = _455[6:6];
    assign _687 = _455[5:5];
    assign _686 = _455[4:4];
    assign _685 = _455[3:3];
    assign _684 = _455[2:2];
    assign _683 = _455[1:1];
    assign _682 = _455[0:0];
    assign _294 = host_lane1_clk_pin;
    always @* begin
        case (_294)
        0:
            _690 <= _682;
        1:
            _690 <= _683;
        2:
            _690 <= _684;
        3:
            _690 <= _685;
        4:
            _690 <= _686;
        5:
            _690 <= _687;
        6:
            _690 <= _688;
        default:
            _690 <= _689;
        endcase
    end
    always @(posedge _381) begin
        if (_379)
            _693 <= _1972;
        else
            _693 <= _690;
    end
    assign _698 = _693 & _697;
    assign _296 = host_lane1_clk_edge;
    assign _701 = _296 ? _700 : _698;
    assign _298 = host_lane1_div_int;
    assign _672 = _298[15:1];
    assign _673 = { _1972,
                    _672 };
    always @(posedge _381) begin
        if (_379)
            _676 <= _1819;
        else
            _676 <= _673;
    end
    assign _937 = _676 == _1819;
    assign _935 = _641 == _1819;
    assign _938 = _669 ? _937 : _935;
    assign _939 = _637 ? vdd : _938;
    assign _940 = _309 ? _701 : _939;
    assign _932 = ~ _313;
    assign _931 = _610 | _930;
    assign _933 = _931 & _932;
    assign _941 = _933 & _940;
    assign _1958 = _941 & _1957;
    assign _1964 = _1958 & _1963;
    assign _4579 = ~ _313;
    assign _4580 = _302 & _4579;
    assign _4581 = _4580 & _1964;
    assign _4585 = _4581 ? _1972 : _4583;
    assign _4290 = _362 == _2036;
    assign _4587 = _4290 ? _1972 : _4585;
    assign _4308 = _362 == _567;
    assign _4306 = _362 == _2035;
    assign _4309 = _4306 | _4308;
    assign _4310 = _4309 | _388;
    assign _4589 = _4310 ? _1972 : _4587;
    assign _299 = _4589;
    always @(posedge _381) begin
        if (_379)
            _3912 <= _1972;
        else
            _3912 <= _299;
    end
    assign _4591 = _3912 | _4590;
    assign _300 = _4591;
    assign _927 = ~ _313;
    assign _302 = host_pkt1_en;
    assign _928 = _302 & _927;
    assign _929 = _632 & _928;
    assign _930 = _929 & _300;
    assign _4191 = _632 & _630;
    assign _757 = g_mode == _2201;
    assign _4190 = _610 | _757;
    assign _4192 = _4190 | _4191;
    assign _4193 = _4192 | _930;
    assign _4195 = _4193 & _4194;
    assign _4601 = _4195 ? _4600 : _641;
    assign _4603 = _605 ? _1819 : _4601;
    assign _303 = _4603;
    always @(posedge _381) begin
        if (_379)
            _641 <= _1819;
        else
            _641 <= _303;
    end
    assign _648 = _641 < _647;
    assign _649 = ~ _648;
    assign _638 = _630 & _634;
    assign _650 = _638 & _649;
    assign _667 = _650 & _666;
    assign _669 = _667 & _668;
    assign _678 = _669 ? _677 : _670;
    assign _634 = _307 == _2286;
    assign _635 = ~ _634;
    assign _632 = g_mode == _2285;
    assign _636 = _632 | _635;
    assign _629 = ~ _309;
    always @(posedge _381) begin
        if (_379)
            _626 <= _1972;
        else
            _626 <= _623;
    end
    assign _619 = _455[7:7];
    assign _618 = _455[6:6];
    assign _617 = _455[5:5];
    assign _616 = _455[4:4];
    assign _615 = _455[3:3];
    assign _614 = _455[2:2];
    assign _613 = _455[1:1];
    assign _612 = _455[0:0];
    assign _305 = host_lane1_data_pin;
    always @* begin
        case (_305)
        0:
            _620 <= _612;
        1:
            _620 <= _613;
        2:
            _620 <= _614;
        3:
            _620 <= _615;
        4:
            _620 <= _616;
        5:
            _620 <= _617;
        6:
            _620 <= _618;
        default:
            _620 <= _619;
        endcase
    end
    always @(posedge _381) begin
        if (_379)
            _623 <= _1972;
        else
            _623 <= _620;
    end
    assign _627 = _623 ^ _626;
    assign _628 = _313 & _627;
    assign _630 = _628 & _629;
    assign _637 = _630 & _636;
    assign _681 = _637 ? _680 : _678;
    assign _702 = _309 ? _701 : _681;
    assign _307 = host_lane1_code;
    assign _710 = _307 == _2286;
    assign _711 = ~ _710;
    assign _309 = host_lane1_clk_pin_en;
    assign _707 = ~ _309;
    assign _311 = host_lane1_readback;
    assign _313 = host_lane1_dir;
    assign _704 = ~ _313;
    assign _705 = _610 & _704;
    assign _706 = _705 & _311;
    assign _708 = _706 & _707;
    assign _712 = _708 & _711;
    assign _713 = _712 & _702;
    assign _718 = _713 & _717;
    assign _4613 = _718 ? _2929 : _4611;
    assign _4665 = _703 ? _4664 : _4613;
    assign _925 = _362 == _2035;
    assign _4667 = _925 ? _2929 : _4665;
    assign _4454 = _362 == _2034;
    assign _4674 = _4454 ? _4673 : _4667;
    assign _605 = _362 == _2036;
    assign _4681 = _605 ? _4680 : _4674;
    assign _602 = _362 == _567;
    assign _603 = _602 | _388;
    assign _4683 = _603 ? _2929 : _4681;
    assign _314 = _4683;
    always @(posedge _381) begin
        if (_379)
            g_mode <= _2929;
        else
            g_mode <= _314;
    end
    assign _610 = g_mode == _2286;
    assign _611 = _610 & _313;
    assign _703 = _611 & _702;
    assign _894 = _703 & _893;
    assign _908 = _894 & g_data_left;
    assign _917 = _908 & _916;
    assign _923 = _917 & _922;
    assign _967 = _923 | _966;
    assign _970 = _967 & _969;
    assign _4375 = ~ _892;
    assign _4376 = _4375 & _970;
    assign _4685 = _4376 ? _1974 : _892;
    assign _4688 = _974 ? _4687 : _4685;
    assign _315 = _4688;
    always @(posedge _381) begin
        if (_379)
            _892 <= _1972;
        else
            _892 <= _315;
    end
    assign _973 = _892 | _970;
    assign _972 = ~ _858;
    assign _974 = _972 & _973;
    assign _856 = _367 & _365;
    assign _857 = ~ _856;
    assign _850 = ~ _811;
    assign _844 = g_bitpos_0 + _594;
    assign _839 = ~ _577;
    assign g_tx_bit_0 = _829 & _837;
    assign _840 = g_tx_bit_0 & _839;
    assign _841 = _840 & g_data_left_0;
    assign _842 = _805 | _841;
    assign _845 = _842 ? _844 : g_bitpos_0;
    assign _847 = _845 == _564;
    assign _848 = ~ _847;
    assign _814 = _813 & _365;
    assign _849 = _814 & _848;
    assign _851 = _849 & _850;
    always @(posedge _381) begin
        if (_379)
            _854 <= _1972;
        else
            _854 <= _851;
    end
    assign _810 = g_bitpos_0 == _2034;
    assign _811 = _805 & _810;
    assign _855 = _811 | _854;
    assign _858 = _855 & _857;
    assign _3389 = _858 | _974;
    assign _317 = host_rx_to_tx;
    assign _3390 = _317 & _3389;
    assign _318 = _3390;
    assign _3411 = _318 | _3410;
    assign _3413 = _3411 & _3412;
    assign _4689 = _3413 ^ _4425;
    assign _4695 = _4689 ? _4694 : _319;
    always @(posedge _381) begin
        if (_379)
            _4698 <= _3401;
        else
            _4698 <= _4695;
    end
    assign _319 = _4698;
    assign _1320 = _319 == _3401;
    assign _1943 = ~ _365;
    assign _1944 = _367 & _1943;
    assign _1946 = _1944 ? _1945 : _1320;
    assign _3953 = _1946 ? _881 : _3951;
    assign _3832 = g_byte_0[7:1];
    assign _3833 = { _583,
                     _3832 };
    assign _3830 = g_byte_0[6:0];
    assign _3831 = { _3830,
                     _583 };
    assign _3834 = _322 ? _3833 : _3831;
    assign _4703 = _805 ? _3834 : _4702;
    assign _4704 = _796 ? _4703 : _4702;
    assign _4705 = _781 ? _4704 : _4702;
    assign _4706 = _593 ? _4702 : _4705;
    assign _4699 = g_data_left_0 ? _3954 : g_byte_0;
    assign _4700 = _577 ? g_byte_0 : _4699;
    assign _4701 = _837 ? _4700 : g_byte_0;
    assign _4702 = _829 ? _4701 : g_byte_0;
    assign _4707 = _547 ? _4706 : _4702;
    assign _320 = _4707;
    always @(posedge _381) begin
        if (_379)
            g_byte_0 <= _419;
        else
            g_byte_0 <= _320;
    end
    assign _3954 = _1941 ? _3953 : g_byte_0;
    assign _3955 = _3954[0:0];
    assign _3963 = { _3955,
                     _3956,
                     _3957,
                     _3958,
                     _3959,
                     _3960,
                     _3961,
                     _3962 };
    assign _322 = host_lane0_lsb_first;
    assign _3964 = _322 ? _3954 : _3963;
    assign _3965 = _3964[0:0];
    assign _4715 = g_bitpos_0 + _594;
    assign _324 = host_lane0_skip;
    assign _801 = g_cnt_0[5:0];
    assign _802 = _801 < _324;
    assign _803 = ~ _802;
    assign _797 = g_cnt_0[15:6];
    assign _799 = _797 == _2253;
    assign _800 = ~ _799;
    assign _804 = _800 | _803;
    assign _805 = _796 & _804;
    assign _4716 = _805 ? _4715 : _4713;
    assign _4717 = _796 ? _4716 : _4713;
    assign _4718 = _781 ? _4717 : _4713;
    assign _4719 = _593 ? _4713 : _4718;
    assign _4709 = g_bitpos_0 + _594;
    assign _4710 = g_data_left_0 ? _4709 : g_bitpos_0;
    assign _4711 = _577 ? g_bitpos_0 : _4710;
    assign _4712 = _837 ? _4711 : g_bitpos_0;
    assign _4713 = _829 ? _4712 : g_bitpos_0;
    assign _4720 = _547 ? _4719 : _4713;
    assign _4722 = _446 ? _564 : _4720;
    assign _325 = _4722;
    always @(posedge _381) begin
        if (_379)
            g_bitpos_0 <= _564;
        else
            g_bitpos_0 <= _325;
    end
    always @* begin
        case (g_bitpos_0)
        0:
            _3973 <= _3965;
        1:
            _3973 <= _3966;
        2:
            _3973 <= _3967;
        3:
            _3973 <= _3968;
        4:
            _3973 <= _3969;
        5:
            _3973 <= _3970;
        6:
            _3973 <= _3971;
        default:
            _3973 <= _3972;
        endcase
    end
    assign _327 = host_lane0_crc_inv;
    assign _329 = host_lane0_init;
    assign _4775 = g_crc_0[30:0];
    assign _4777 = { _4775,
                     _1972 };
    assign _4768 = g_crc_0[31:31];
    assign _4769 = _583 ^ _4768;
    assign _4771 = _4769 ? _338 : _2329;
    assign _4765 = g_crc_0[30:0];
    assign _4767 = { _4765,
                     _1972 };
    assign _4772 = _4767 ^ _4771;
    assign _331 = host_lane0_len_pos;
    assign _4761 = g_cnt_0[5:0];
    assign _4762 = _4761 < _331;
    assign _4763 = ~ _4762;
    assign _4756 = g_cnt_0[15:6];
    assign _4758 = _4756 == _2253;
    assign _4759 = ~ _4758;
    assign _333 = host_lane0_crc_resid;
    assign _4755 = ~ _333;
    assign _4760 = _4755 | _4759;
    assign _4764 = _4760 | _4763;
    assign _4773 = _4764 ? _4772 : _4754;
    assign _782 = _547 & _781;
    assign _796 = _782 & g_data_left_0;
    assign _4774 = _796 ? _4773 : _4754;
    assign _335 = host_lane0_crc_width;
    assign _4732 = g_left_0 - _3282;
    assign _4733 = _3335 ? _4732 : _4730;
    assign _4734 = _781 ? _4733 : _4730;
    assign _4735 = _593 ? _4730 : _4734;
    assign _4726 = g_left_0 - _3282;
    assign _4727 = g_data_left_0 ? g_left_0 : _4726;
    assign _4728 = _577 ? g_left_0 : _4727;
    assign _4729 = _837 ? _4728 : g_left_0;
    assign _4730 = _829 ? _4729 : g_left_0;
    assign _4736 = _547 ? _4735 : _4730;
    assign _4737 = _4724 ? _335 : _4736;
    assign _4739 = _446 ? _3401 : _4737;
    assign _336 = _4739;
    always @(posedge _381) begin
        if (_379)
            g_left_0 <= _3401;
        else
            g_left_0 <= _336;
    end
    assign _835 = g_left_0 == _3401;
    assign _836 = ~ _835;
    assign _3333 = ~ g_data_left_0;
    assign _3332 = _547 & _781;
    assign _3334 = _3332 & _3333;
    assign _3335 = _3334 & _836;
    assign _4778 = _3335 ? _4777 : _4774;
    assign _781 = ~ _577;
    assign _4779 = _781 ? _4778 : _4754;
    assign _4780 = _593 ? _4754 : _4779;
    assign _338 = host_lane0_poly;
    assign _4746 = g_crc_0[31:31];
    assign _4747 = _3975 ^ _4746;
    assign _4749 = _4747 ? _338 : _2329;
    assign _4743 = g_crc_0[30:0];
    assign _4745 = { _4743,
                     _1972 };
    assign _4750 = _4745 ^ _4749;
    assign _4740 = g_crc_0[30:0];
    assign _4742 = { _4740,
                     _1972 };
    assign _4751 = g_data_left_0 ? _4750 : _4742;
    assign _4752 = _577 ? g_crc_0 : _4751;
    assign _4753 = _837 ? _4752 : g_crc_0;
    assign _4754 = _829 ? _4753 : g_crc_0;
    assign _4781 = _547 ? _4780 : _4754;
    assign _4782 = _446 ? _329 : _4781;
    assign _4784 = _444 ? _2329 : _4782;
    assign _339 = _4784;
    always @(posedge _381) begin
        if (_379)
            g_crc_0 <= _2329;
        else
            g_crc_0 <= _339;
    end
    assign _3339 = g_crc_0[31:31];
    assign _3340 = _3339 ^ _327;
    assign _3974 = g_data_left_0 ? _3973 : _3340;
    assign _3975 = _577 ? _590 : _3974;
    assign _4785 = _837 ? _3975 : g_last_0;
    assign _4786 = _829 ? _4785 : g_last_0;
    assign _4788 = _547 ? _4787 : _4786;
    assign _4790 = _446 ? _1974 : _4788;
    assign _340 = _4790;
    always @(posedge _381) begin
        if (_379)
            g_last_0 <= vdd;
        else
            g_last_0 <= _340;
    end
    assign _589 = ~ g_last_0;
    assign _585 = _345 == _2285;
    assign _590 = _585 ? _589 : gnd;
    assign _4792 = _356 == _2285;
    assign _4793 = _4792 ? _467 : g_prev_0;
    assign _4794 = _547 ? _4793 : g_prev_0;
    assign _4796 = _446 ? _1974 : _4794;
    assign _341 = _4796;
    always @(posedge _381) begin
        if (_379)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _341;
    end
    assign _582 = _467 == g_prev_0;
    assign _579 = _356 == _2285;
    assign _583 = _579 ? _582 : _467;
    assign _591 = _583 == _590;
    assign _592 = ~ _591;
    assign _593 = _577 & _592;
    assign _4807 = _593 ? _4802 : _4806;
    assign _4798 = g_cnt_0 + _5140;
    assign _4799 = g_data_left_0 ? _4798 : g_cnt_0;
    assign _4800 = _577 ? g_cnt_0 : _4799;
    assign _4801 = _837 ? _4800 : g_cnt_0;
    assign _4802 = _829 ? _4801 : g_cnt_0;
    assign _4808 = _547 ? _4807 : _4802;
    assign _4810 = _446 ? _1819 : _4808;
    assign _342 = _4810;
    always @(posedge _381) begin
        if (_379)
            g_cnt_0 <= _1819;
        else
            g_cnt_0 <= _342;
    end
    assign g_data_left_0 = g_cnt_0 < _794;
    assign _830 = _577 | g_data_left_0;
    assign _837 = _830 | _836;
    assign _4827 = _837 ? _4826 : g_run_0;
    assign _4828 = _829 ? _4827 : g_run_0;
    assign _4846 = _547 ? _4845 : _4828;
    assign _4848 = _446 ? _564 : _4846;
    assign _343 = _4848;
    always @(posedge _381) begin
        if (_379)
            g_run_0 <= _564;
        else
            g_run_0 <= _343;
    end
    assign _576 = g_run_0 == _198;
    assign _345 = host_lane0_stuff;
    assign _571 = _345 == _2929;
    assign _572 = ~ _571;
    assign _577 = _572 & _576;
    assign _1937 = ~ _577;
    assign _1938 = _1937 & g_data_left_0;
    assign _1941 = _1938 & _1940;
    assign _543 = ~ _537;
    assign _544 = _540 & _543;
    always @(posedge _381) begin
        if (_379)
            _540 <= _1972;
        else
            _540 <= _537;
    end
    assign _541 = ~ _540;
    assign _533 = _455[7:7];
    assign _532 = _455[6:6];
    assign _531 = _455[5:5];
    assign _530 = _455[4:4];
    assign _529 = _455[3:3];
    assign _528 = _455[2:2];
    assign _527 = _455[1:1];
    assign _526 = _455[0:0];
    assign _347 = host_lane0_clk_pin;
    always @* begin
        case (_347)
        0:
            _534 <= _526;
        1:
            _534 <= _527;
        2:
            _534 <= _528;
        3:
            _534 <= _529;
        4:
            _534 <= _530;
        5:
            _534 <= _531;
        6:
            _534 <= _532;
        default:
            _534 <= _533;
        endcase
    end
    always @(posedge _381) begin
        if (_379)
            _537 <= _1972;
        else
            _537 <= _534;
    end
    assign _542 = _537 & _541;
    assign _349 = host_lane0_clk_edge;
    assign _545 = _349 ? _544 : _542;
    assign _351 = host_lane0_div_int;
    assign _516 = _351[15:1];
    assign _517 = { _1972,
                    _516 };
    always @(posedge _381) begin
        if (_379)
            _520 <= _1819;
        else
            _520 <= _517;
    end
    assign _825 = _520 == _1819;
    assign _823 = _485 == _1819;
    assign _826 = _513 ? _825 : _823;
    assign _827 = _481 ? vdd : _826;
    assign _828 = _360 ? _545 : _827;
    assign _820 = ~ _365;
    assign _819 = _451 | _818;
    assign _821 = _819 & _820;
    assign _829 = _821 & _828;
    assign _1942 = _829 & _1941;
    assign _1948 = _1942 & _1947;
    assign _4849 = ~ _365;
    assign _4850 = _367 & _4849;
    assign _4851 = _4850 & _1948;
    assign _4855 = _4851 ? _1972 : _4853;
    assign _4857 = _4102 ? _1972 : _4855;
    assign _4859 = _4100 ? _1972 : _4857;
    assign _352 = _4859;
    always @(posedge _381) begin
        if (_379)
            _3889 <= _1972;
        else
            _3889 <= _352;
    end
    assign _4861 = _3889 | _4860;
    assign _353 = _4861;
    assign _815 = ~ _365;
    assign _816 = _367 & _815;
    assign _817 = _476 & _816;
    assign _818 = _817 & _353;
    assign _4003 = _476 & _474;
    assign _769 = g_mode_0 == _2201;
    assign _4002 = _451 | _769;
    assign _4004 = _4002 | _4003;
    assign _4005 = _4004 | _818;
    assign _4007 = _4005 & _4006;
    assign _4871 = _4007 ? _4870 : _485;
    assign _4873 = _446 ? _1819 : _4871;
    assign _354 = _4873;
    always @(posedge _381) begin
        if (_379)
            _485 <= _1819;
        else
            _485 <= _354;
    end
    assign _492 = _485 < _491;
    assign _493 = ~ _492;
    assign _482 = _474 & _478;
    assign _494 = _482 & _493;
    assign _511 = _494 & _510;
    assign _513 = _511 & _512;
    assign _522 = _513 ? _521 : _514;
    assign _356 = host_lane0_code;
    assign _478 = _356 == _2286;
    assign _479 = ~ _478;
    assign _480 = _476 | _479;
    assign _473 = ~ _360;
    always @(posedge _381) begin
        if (_379)
            _470 <= _1972;
        else
            _470 <= _467;
    end
    assign _463 = _455[7:7];
    assign _462 = _455[6:6];
    assign _461 = _455[5:5];
    assign _460 = _455[4:4];
    assign _459 = _455[3:3];
    assign _458 = _455[2:2];
    assign _457 = _455[1:1];
    assign _456 = _455[0:0];
    assign _358 = host_lane0_data_pin;
    always @* begin
        case (_358)
        0:
            _464 <= _456;
        1:
            _464 <= _457;
        2:
            _464 <= _458;
        3:
            _464 <= _459;
        4:
            _464 <= _460;
        5:
            _464 <= _461;
        6:
            _464 <= _462;
        default:
            _464 <= _463;
        endcase
    end
    always @(posedge _381) begin
        if (_379)
            _467 <= _1972;
        else
            _467 <= _464;
    end
    assign _471 = _467 ^ _470;
    assign _472 = _365 & _471;
    assign _474 = _472 & _473;
    assign _481 = _474 & _480;
    assign _525 = _481 ? _524 : _522;
    assign _360 = host_lane0_clk_pin_en;
    assign _546 = _360 ? _545 : _525;
    assign _451 = g_mode_0 == _2286;
    assign _452 = _451 & _365;
    assign _547 = _452 & _546;
    assign _4935 = _547 ? _4934 : _4883;
    assign _813 = _362 == _566;
    assign _4937 = _813 ? _2929 : _4935;
    assign _4724 = _362 == _2040;
    assign _4944 = _4724 ? _4943 : _4937;
    assign _446 = _362 == _594;
    assign _4951 = _446 ? _4950 : _4944;
    assign _443 = _362 == _567;
    assign _444 = _443 | _388;
    assign _4953 = _444 ? _2929 : _4951;
    assign _361 = _4953;
    always @(posedge _381) begin
        if (_379)
            g_mode_0 <= _2929;
        else
            g_mode_0 <= _361;
    end
    assign _476 = g_mode_0 == _2285;
    assign _1985 = _476 | _451;
    assign _4102 = _362 == _594;
    assign _4959 = _4102 ? _1974 : _3884;
    assign _4098 = _362 == _567;
    assign _2979 = _1403[90:88];
    assign _2978 = _1397[90:88];
    assign _2977 = _1391[90:88];
    assign _2976 = _1033[90:88];
    always @* begin
        case (f_winner)
        0:
            _2980 <= _2976;
        1:
            _2980 <= _2977;
        2:
            _2980 <= _2978;
        default:
            _2980 <= _2979;
        endcase
    end
    assign _1403 = _1032[511:400];
    assign _2972 = _1403[87:87];
    assign _1397 = _1032[399:288];
    assign _2971 = _1397[87:87];
    assign _2970 = _1391[87:87];
    assign _2969 = _1033[87:87];
    always @* begin
        case (f_winner)
        0:
            _2973 <= _2969;
        1:
            _2973 <= _2970;
        2:
            _2973 <= _2971;
        default:
            _2973 <= _2972;
        endcase
    end
    assign _4954 = ~ _2973;
    assign _4955 = _1836 & _4954;
    assign _4957 = _4955 ? _2980 : _564;
    assign _362 = _4957;
    assign _4096 = _362 == _566;
    assign _4099 = _4096 | _4098;
    assign _4100 = _4099 | _388;
    assign _4961 = _4100 ? _1972 : _4959;
    assign _363 = _4961;
    always @(posedge _381) begin
        if (_379)
            _3884 <= _1972;
        else
            _3884 <= _363;
    end
    assign _365 = host_lane0_dir;
    assign _3880 = ~ _365;
    assign _367 = host_pkt0_en;
    assign _3881 = _367 & _3880;
    assign _3885 = _3881 & _3884;
    assign _3886 = _3885 & _1985;
    assign _3891 = _3886 & _3890;
    assign _3896 = _3891 & _3895;
    assign f_pkt_tx_req0 = _3896 & _2142;
    assign _4103 = f_pkt_tx_req0 | _3899;
    assign _3878 = ~ _2090;
    assign _2094 = f_fetch_rd | f_sweeping;
    assign _2098 = _2094 | f_store_we;
    assign _3877 = ~ _2098;
    assign _3879 = _3877 & _3878;
    assign f_pkt_g0 = _3879 & _4103;
    assign _4962 = f_pkt_g0 & _3899;
    assign _4964 = _4962 | _4963;
    assign _4966 = _4964 | _4965;
    assign _369 = host_spec_locs_we;
    assign f_spec_we = _369 & _1989;
    assign _4968 = f_spec_we ? _1972 : _4966;
    assign _370 = _4968;
    always @(posedge _381) begin
        if (_379)
            _2090 <= _1972;
        else
            _2090 <= _370;
    end
    assign f_rmw_go = _2090 & _2099;
    assign _4976 = f_rmw_go ? _4975 : _4974;
    assign _4977 = _4976[11:4];
    assign _2096 = ~ f_sweeping;
    assign _372 = host_rec_we;
    assign _2095 = _372 & _1989;
    assign f_store_we = _2095 & _2096;
    assign _4978 = f_store_we ? _175 : _4977;
    assign _4980 = f_sweeping ? _4979 : _4978;
    assign _2092 = f_beat < _567;
    assign f_fetch_rd = f_in_fetch & _2092;
    assign _4983 = f_fetch_rd ? _4982 : _4980;
    assign _5069 = _5068[_4983];
    always @(posedge _381) begin
        if (_5075)
            _5076 <= _5069;
    end
    assign _373 = _5076;
    assign _1077 = f_beat == _567;
    assign _1078 = f_in_fetch & _1077;
    assign _1079 = _1078 ? _373 : _1022;
    assign _1092 = { _1079,
                     _1083,
                     _1087,
                     _1091 };
    assign _1440 = _1092[287:176];
    assign _1441 = _1440[41:26];
    assign _1442 = { gnd,
                     _1441 };
    assign _1484 = _1442 + _1483;
    always @(posedge _381) begin
        if (_379)
            _1487 <= _1776;
        else
            _1487 <= _1484;
    end
    assign gnd = 1'b0;
    assign _1439 = { gnd,
                     _1436 };
    assign _1488 = _1439 < _1487;
    assign _1489 = ~ _1488;
    assign _1493 = _1489 | _1492;
    assign _1502 = _1493 & _1501;
    assign _5104 = _1071 + _5140;
    assign _5100 = _1071 == _2238;
    assign _5101 = ~ _5100;
    assign _5102 = _5098 & _5101;
    assign _5105 = _5102 ? _5104 : _1071;
    assign _5084 = _5083[2:2];
    assign _5085 = _1837 & _5084;
    assign _5107 = _5085 ? _1819 : _5105;
    assign _5109 = _2067 ? _1819 : _5107;
    assign _374 = _5109;
    always @(posedge _381) begin
        if (_379)
            _1071 <= _1819;
        else
            _1071 <= _374;
    end
    assign _5121 = _1068 + _5140;
    assign _5117 = _1068 == _2238;
    assign _5118 = ~ _5117;
    assign _5096 = 9'b111111111;
    assign _5097 = _5089 == _5096;
    assign _5094 = 6'b111111;
    assign _5093 = _5089[5:0];
    assign _5095 = _5093 == _5094;
    assign _5088 = 9'b000000000;
    assign _5110 = 9'b000000001;
    assign _5111 = _5089 + _5110;
    assign _5113 = _2067 ? _5088 : _5111;
    assign _375 = _5113;
    always @(posedge _381) begin
        if (_379)
            _5089 <= _5088;
        else
            _5089 <= _375;
    end
    assign _5090 = _5089[2:0];
    assign _5092 = _5090 == _2034;
    assign _5086 = _1386[63:62];
    always @* begin
        case (_5086)
        0:
            _5098 <= vdd;
        1:
            _5098 <= _5092;
        2:
            _5098 <= _5095;
        default:
            _5098 <= _5097;
        endcase
    end
    assign _5119 = _5098 & _5118;
    assign _5122 = _5119 ? _5121 : _1068;
    assign _5114 = _5083[1:1];
    assign _5115 = _1837 & _5114;
    assign _5124 = _5115 ? _1819 : _5122;
    assign _5126 = _2067 ? _1819 : _5124;
    assign _376 = _5126;
    always @(posedge _381) begin
        if (_379)
            _1068 <= _1819;
        else
            _1068 <= _376;
    end
    assign _1435 = _1391[25:24];
    always @* begin
        case (_1435)
        0:
            _1436 <= _1065;
        1:
            _1436 <= _1068;
        2:
            _1436 <= _1071;
        default:
            _1436 <= _1071;
        endcase
    end
    assign _1438 = _1436 == _2238;
    assign _1506 = _1438 ? _1505 : _1502;
    always @(posedge _381) begin
        if (_379)
            _1053 <= _419;
        else
            _1053 <= _1037;
    end
    assign f_chg_now = _1037 ^ _1053;
    assign _5128 = _1009 == _2286;
    assign _5130 = _5128 ? _419 : _1050;
    assign _5127 = _1009 == _2285;
    assign _5131 = _5127 ? f_changed_all : _5130;
    assign _5133 = _2067 ? _419 : _5131;
    assign _377 = _5133;
    always @(posedge _381) begin
        if (_379)
            _1050 <= _419;
        else
            _1050 <= _377;
    end
    assign f_changed_all = _1050 | f_chg_now;
    assign _1429 = f_changed_all & f_chgmask1;
    assign _1431 = _1429 == _419;
    assign _1432 = ~ _1431;
    assign f_chgmask1 = _1391[23:16];
    assign _1428 = f_chgmask1 == _419;
    assign _1433 = _1428 | _1432;
    assign _1422 = _1391[7:0];
    assign _1420 = _1391[15:8];
    assign vdd = 1'b1;
    assign _379 = clear;
    assign _381 = clock;
    assign _383 = pins_in;
    always @(posedge _381) begin
        if (_379)
            _455 <= _419;
        else
            _455 <= _383;
    end
    always @(posedge _381) begin
        if (_379)
            _1037 <= _419;
        else
            _1037 <= _455;
    end
    assign _1421 = _1037 ^ _1420;
    assign _1423 = _1421 & _1422;
    assign _1425 = _1423 == _419;
    assign _1391 = _1032[287:176];
    assign f_valid1 = _1391[111:111];
    assign _1426 = f_valid1 & _1425;
    assign _1434 = _1426 & _1433;
    assign _1507 = _1434 & _1506;
    assign _1512 = _1507 & _1511;
    assign _1551 = _1512 & _1550;
    assign _1552 = f_in_eval & _1551;
    assign _1556 = _1552 & _1555;
    assign f_fire1 = _1556 & _1418;
    assign _1842 = f_fire1 ? _2285 : _1840;
    assign f_winner = f_fire0 ? _2929 : _1842;
    always @* begin
        case (f_winner)
        0:
            _5081 <= _5077;
        1:
            _5081 <= _5078;
        2:
            _5081 <= _5079;
        default:
            _5081 <= _5080;
        endcase
    end
    assign _5083 = _1017 ? _5082 : _5081;
    assign _5134 = _5083[0:0];
    assign _1016 = f_beat == _567;
    assign f_in_fetch = _1009 == _2285;
    assign _1017 = f_in_fetch & _1016;
    assign _1837 = _1017 | _1836;
    assign _5135 = _1837 & _5134;
    assign _5144 = _5135 ? _1819 : _5142;
    assign _5146 = _2067 ? _1819 : _5144;
    assign _384 = _5146;
    always @(posedge _381) begin
        if (_379)
            _1065 <= _1819;
        else
            _1065 <= _384;
    end
    assign _2181 = _1386[33:32];
    always @* begin
        case (_2181)
        0:
            _2182 <= _1065;
        1:
            _2182 <= _1068;
        2:
            _2182 <= _1071;
        default:
            _2182 <= _1071;
        endcase
    end
    assign _2180 = _1386[49:34];
    assign _2183 = _2180 < _2182;
    assign _1386 = _1032[63:0];
    assign _2178 = _1386[31:31];
    assign _2176 = ~ _1836;
    assign _2177 = f_in_eval & _2176;
    assign _2179 = _2177 & _2178;
    assign _2184 = _2179 & _2183;
    assign _2189 = _2184 & _2188;
    assign _2197 = _2189 | f_unexp_now;
    assign f_viol_now = _2197 | f_amb_now;
    assign _5152 = f_viol_now ? _5151 : f_beat;
    assign _5155 = _1836 ? _5154 : _5152;
    assign _5148 = _1009 == _2286;
    assign _5156 = _5148 ? _5155 : f_beat;
    assign _5147 = _1009 == _2285;
    assign _5159 = _5147 ? _5158 : _5156;
    assign _5161 = _2067 ? _564 : _5159;
    assign _385 = _5161;
    always @(posedge _381) begin
        if (_379)
            f_beat <= _564;
        else
            f_beat <= _385;
    end
    assign _5164 = f_beat == _567;
    assign _5165 = _5164 ? _373 : _1022;
    assign _5162 = _1009 == _2285;
    assign _5166 = _5162 ? _5165 : _1022;
    assign _386 = _5166;
    always @(posedge _381) begin
        if (_379)
            _1022 <= _1021;
        else
            _1022 <= _386;
    end
    assign _1032 = { _1022,
                     _1025,
                     _1028,
                     _1031 };
    assign _1033 = _1032[175:64];
    assign f_valid0 = _1033[111:111];
    assign _1044 = f_valid0 & _1043;
    assign _1061 = _1044 & _1060;
    assign _1304 = _1061 & _1303;
    assign _1331 = _1304 & _1330;
    assign _1375 = _1331 & _1374;
    assign f_in_eval = _1009 == _2286;
    assign _1376 = f_in_eval & _1375;
    assign _1385 = _1376 & _1384;
    assign f_fire0 = _1385 & _1418;
    assign _1558 = f_fire0 | f_fire1;
    assign _1697 = _1558 | f_fire2;
    assign _1836 = _1697 | f_fire3;
    assign _5185 = _1836 ? _5184 : _5182;
    assign _5170 = _1009 == _2201;
    assign _5172 = _5170 ? _2929 : _1009;
    assign _5168 = _1009 == _2286;
    assign _5186 = _5168 ? _5185 : _5172;
    assign _5167 = _1009 == _2285;
    assign _5189 = _5167 ? _5188 : _5186;
    assign _388 = host_stop;
    assign _5191 = _388 ? _2929 : _5189;
    assign _5193 = _2067 ? _2285 : _5191;
    assign _389 = _5193;
    always @(posedge _381) begin
        if (_379)
            _1009 <= _2929;
        else
            _1009 <= _389;
    end
    assign _1989 = _1009 == _2929;
    assign _391 = host_verify;
    assign _3086 = _391 & _1989;
    assign _3088 = _3086 & _3087;
    assign _5195 = _3088 ? _1974 : f_sweeping;
    assign _5205 = f_sweeping ? _5204 : _5195;
    assign _392 = _5205;
    always @(posedge _381) begin
        if (_379)
            f_sweeping <= _1972;
        else
            f_sweeping <= _392;
    end
    assign _5218 = f_sweeping ? _5217 : _5211;
    assign _393 = _5218;
    always @(posedge _381) begin
        if (_379)
            f_image_valid <= _1972;
        else
            f_image_valid <= _393;
    end
    assign _395 = host_start;
    assign _2066 = _395 & f_image_valid;
    assign _2067 = _2066 & _2012;
    assign _5242 = _2067 ? _419 : _5240;
    assign _396 = _5242;
    always @(posedge _381) begin
        if (_379)
            f_pout <= _419;
        else
            f_pout <= _396;
    end
    assign _3011 = f_pout[7:7];
    assign _398 = host_pin_src;
    assign _3007 = _398[23:21];
    always @* begin
        case (_3007)
        0:
            _3018 <= _3011;
        1:
            _3018 <= f_lane0_out;
        2:
            _3018 <= _3012;
        3:
            _3018 <= _3013;
        4:
            _3018 <= _3015;
        5:
            _3018 <= f_lane1_out;
        6:
            _3018 <= _3016;
        default:
            _3018 <= _3017;
        endcase
    end
    assign _3082 = { _3018,
                     _3027,
                     _3036,
                     _3045,
                     _3054,
                     _3063,
                     _3072,
                     _3081 };
    assign _5244 = _3082 & _5243;
    assign pins_out = _5244;
    assign pins_oe = _3085;
    assign st_running = _2942;
    assign st_in_entry = f_in_fetch;
    assign st_cur_loc = _1903;
    assign st_accepting = _2941;
    assign st_taken = _2939;
    assign st_taken_edge = _2936;
    assign st_viol = _2933;
    assign st_viol_kind = _2930;
    assign st_timestamp = ts_reg;
    assign st_tx_full = _862;
    assign st_tx_empty = _1320;
    assign st_rx_data = _2925;
    assign st_rx_empty = _2716;
    assign st_vlog_data = _2714;
    assign st_vlog_empty = _2225;
    assign st_cov_rdata = _2337;
    assign st_irq = _2229;
    assign st_halted_viol = _2162;
    assign st_rx_overflow = _2155;
    assign st_vlog_overflow = _2077;
    assign st_cov_overrun = _2070;
    assign st_host_err = _2053;
    assign st_host_err_cause = _2058;
    assign st_lane_active = _1986;
    assign st_image_valid = f_image_valid;
    assign st_verify_busy = f_sweeping;
    assign st_tx_collision = _1973;
    assign st_drops = _1923;
    assign st_lane_status = _780;
    assign st_pkt_busy = _185;
    assign st_pkt_rdata = _420;
    assign st_pkt_cnt = _410;
    assign st_spec_locs = _403;

endmodule
