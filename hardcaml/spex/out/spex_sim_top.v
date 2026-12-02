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

    wire [23:0] _408;
    wire [7:0] _413;
    wire [7:0] _435;
    wire [7:0] _3;
    reg [7:0] _414;
    wire [2:0] _558;
    wire [2:0] _588;
    wire [2:0] _589;
    wire [2:0] _561;
    wire [2:0] _560;
    wire [2:0] _562;
    wire [2:0] _563;
    wire [2:0] _590;
    wire [2:0] _592;
    wire [2:0] _594;
    wire [2:0] _6;
    reg [2:0] _559;
    wire [7:0] _773;
    wire [2:0] _744;
    wire [2:0] _718;
    wire [2:0] _719;
    wire [2:0] _745;
    wire [2:0] _747;
    wire [2:0] _749;
    wire [2:0] _7;
    reg [2:0] _715;
    wire [7:0] _761;
    wire [15:0] _774;
    wire [7:0] _879;
    wire [7:0] _880;
    wire [7:0] _875;
    wire _876;
    wire _877;
    wire _868;
    wire _865;
    wire _866;
    wire _862;
    wire _859;
    wire _860;
    wire _861;
    wire _863;
    wire _867;
    wire _869;
    wire _858;
    wire _870;
    wire _871;
    wire _878;
    wire [7:0] _881;
    wire [7:0] _883;
    wire [7:0] _9;
    reg [7:0] _874;
    wire [7:0] _994;
    wire _990;
    wire _991;
    wire _982;
    wire _979;
    wire _980;
    wire _976;
    wire _973;
    wire _974;
    wire _975;
    wire _977;
    wire _981;
    wire _983;
    wire _857;
    wire _971;
    wire _972;
    wire _984;
    wire _985;
    wire _992;
    wire [7:0] _995;
    wire [7:0] _997;
    wire [7:0] _10;
    reg [7:0] _988;
    wire [7:0] _1871;
    wire _1867;
    wire _1868;
    wire _1861;
    wire _1862;
    wire _1869;
    wire [7:0] _1872;
    wire [7:0] _1874;
    wire [7:0] _11;
    reg [7:0] _1865;
    wire [7:0] _1886;
    wire _1882;
    wire _1883;
    wire _1884;
    wire [7:0] _1887;
    wire [7:0] _1889;
    wire [7:0] _12;
    reg [7:0] _1880;
    wire [7:0] _1913;
    wire _1909;
    wire _1910;
    wire _1911;
    wire [7:0] _1914;
    wire _14;
    wire [7:0] _1916;
    wire [7:0] _15;
    reg [7:0] _1907;
    wire [39:0] _1917;
    wire _1966;
    wire _1968;
    wire _1930;
    wire _1964;
    wire _1969;
    wire _1971;
    wire _17;
    reg _1967;
    wire [1:0] _1980;
    wire [2:0] _2053;
    wire [2:0] _2055;
    wire [2:0] _22;
    reg [2:0] _2052;
    wire _2048;
    wire [2:0] _2038;
    wire [2:0] _2034;
    wire [2:0] _2035;
    wire [2:0] _2039;
    wire [2:0] _2030;
    wire [2:0] _2029;
    wire [2:0] _2031;
    wire [2:0] _2028;
    wire [2:0] _2032;
    wire [2:0] _2040;
    wire _2016;
    wire _2012;
    wire _2013;
    wire _2014;
    wire _2015;
    wire _2017;
    wire _2025;
    wire _2007;
    wire _2008;
    wire _2009;
    wire _1999;
    wire _2000;
    wire [1:0] _25;
    wire _1997;
    wire _1998;
    wire _2001;
    wire _2010;
    wire _1993;
    wire _1989;
    wire _1994;
    wire _1987;
    wire _27;
    wire _1986;
    wire _1988;
    wire _1995;
    wire _1984;
    wire _1981;
    wire _1985;
    wire _1996;
    wire _2011;
    wire _2026;
    wire [2:0] _2041;
    wire _2043;
    wire _2044;
    wire _2049;
    wire _2057;
    wire _29;
    wire _2059;
    wire _30;
    reg _2047;
    wire _1902;
    wire _1903;
    wire _1894;
    wire _1904;
    wire _2066;
    wire _2068;
    wire _32;
    reg _2064;
    wire _1877;
    wire _2073;
    wire _2075;
    wire _34;
    reg _2071;
    wire _2114;
    wire f_pkt_drop1;
    wire _36;
    wire _2138;
    wire f_pkt_drop0;
    wire _37;
    wire _2145;
    wire _2143;
    wire _1859;
    wire _1852;
    wire _1860;
    wire _969;
    wire _965;
    wire _970;
    wire _2140;
    wire _38;
    wire _2141;
    wire _2142;
    wire _2144;
    wire _2146;
    wire _2151;
    wire _2153;
    wire _39;
    reg _2149;
    wire _2157;
    wire _2158;
    wire _2163;
    wire _43;
    wire _2165;
    wire _2167;
    wire _44;
    reg _2161;
    wire _2196;
    wire _2198;
    wire _2194;
    wire _2200;
    wire _2201;
    wire _2202;
    wire _2169;
    wire _2203;
    wire _2205;
    wire _45;
    reg _2156;
    wire _2220;
    wire [4:0] _47;
    wire [5:0] _2213;
    wire _2214;
    wire _2215;
    wire _49;
    wire _2216;
    wire [4:0] _2208;
    wire [4:0] _2206;
    wire [4:0] _51;
    wire _2207;
    wire [4:0] _2209;
    wire [5:0] _2210;
    wire _2211;
    wire _2212;
    wire _2217;
    wire _2221;
    wire _2222;
    wire _2223;
    wire _2325;
    wire _2324;
    wire _2326;
    wire [31:0] _2323;
    wire _2317;
    wire _2315;
    wire _2313;
    wire _54;
    wire _2312;
    wire _2314;
    wire _2316;
    wire f_host_cov_we;
    wire _2319;
    wire [11:0] _2306;
    wire _2303;
    wire _2304;
    wire [11:0] _2305;
    wire _2307;
    wire [11:0] _2308;
    wire [11:0] _2309;
    wire [11:0] _2295;
    wire [11:0] _2256;
    wire [11:0] _2253;
    wire [12:0] _2250;
    wire [9:0] _2247;
    wire [12:0] _2248;
    wire [12:0] _2249;
    reg [2:0] _2224;
    wire [2:0] _55;
    reg [2:0] _2244;
    wire [12:0] _2245;
    wire [12:0] _2230;
    wire [12:0] _2229;
    wire [15:0] _2225;
    wire _2228;
    wire [12:0] _2231;
    wire [12:0] _56;
    reg [12:0] _2240;
    wire _2246;
    wire [12:0] _2251;
    wire [12:0] _2237;
    wire _2252;
    wire [11:0] _2255;
    wire [15:0] _2232;
    wire _2233;
    wire _57;
    reg _2236;
    wire [11:0] _2257;
    wire [11:0] _58;
    reg [11:0] _2296;
    wire [11:0] _2260;
    reg [1:0] _2226;
    reg [15:0] _2227;
    wire [15:0] _2258;
    wire _2259;
    wire [11:0] _2262;
    wire [11:0] _59;
    reg [11:0] _2293;
    wire _2297;
    wire _2298;
    wire [11:0] _2299;
    wire [11:0] _2290;
    wire _2300;
    wire [11:0] _2301;
    wire _2289;
    wire [11:0] _2302;
    wire [7:0] _2285;
    wire [1:0] _2280;
    wire [1:0] _2279;
    wire _2264;
    wire _2263;
    wire _2265;
    wire _60;
    reg _2278;
    wire [1:0] _2281;
    wire [6:0] _2275;
    wire [8:0] _2282;
    wire [7:0] _2273;
    wire [8:0] _2274;
    wire [8:0] _2283;
    wire _2284;
    wire [7:0] _2287;
    wire [31:0] _2310;
    wire [31:0] _62;
    wire [31:0] _2311;
    reg [31:0] _2320[0:255];
    wire [7:0] _63;
    reg [7:0] _2271;
    wire [7:0] _1898;
    wire [7:0] _64;
    reg [7:0] _1901;
    wire [7:0] _66;
    wire [7:0] _2268;
    wire _2266;
    wire _68;
    wire _1890;
    wire _2267;
    wire _69;
    reg _1893;
    wire _70;
    reg _1992;
    wire [7:0] _2272;
    wire [31:0] _2321;
    reg [31:0] _2327;
    wire [31:0] _71;
    wire _2328;
    wire _2329;
    wire [31:0] _2331;
    wire _2705;
    wire _2706;
    wire [47:0] _2703;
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
    wire _2669;
    wire _2670;
    reg [47:0] _2671;
    wire [2:0] _2338;
    wire [2:0] _2339;
    wire [2:0] _74;
    reg [2:0] _2336;
    wire _2663;
    wire _2664;
    wire [2:0] _2630;
    wire [28:0] _2347;
    wire [28:0] _2346;
    wire [28:0] _2349;
    wire [28:0] _2350;
    wire [2:0] _2343;
    wire _2345;
    wire [28:0] _2351;
    wire [28:0] _75;
    reg [28:0] ts_hi_m1;
    wire [28:0] _2628;
    wire [2:0] _2369;
    wire _2365;
    wire _2366;
    wire _2363;
    wire _2367;
    wire [2:0] _2370;
    wire _2360;
    wire _2361;
    wire _2358;
    wire _2357;
    wire _2359;
    wire _2362;
    wire [2:0] _2372;
    wire _2353;
    wire [2:0] _2373;
    wire [2:0] _76;
    reg [2:0] _2356;
    wire _2619;
    wire [2:0] _2621;
    wire [2:0] _2390;
    wire _2386;
    wire _2387;
    wire _2384;
    wire _2388;
    wire [2:0] _2391;
    wire _2381;
    wire _2382;
    wire _2379;
    wire _2378;
    wire _2380;
    wire _2383;
    wire [2:0] _2393;
    wire _2374;
    wire [2:0] _2394;
    wire [2:0] _77;
    reg [2:0] _2377;
    wire _2616;
    wire [2:0] _2618;
    wire [2:0] _2622;
    wire [2:0] _2411;
    wire _2407;
    wire _2408;
    wire _2405;
    wire _2409;
    wire [2:0] _2412;
    wire _2402;
    wire _2403;
    wire _2400;
    wire _2399;
    wire _2401;
    wire _2404;
    wire [2:0] _2414;
    wire _2395;
    wire [2:0] _2415;
    wire [2:0] _78;
    reg [2:0] _2398;
    wire _2612;
    wire [2:0] _2614;
    wire [2:0] _2432;
    wire _2428;
    wire _2429;
    wire _2426;
    wire _2430;
    wire [2:0] _2433;
    wire _2423;
    wire _2424;
    wire _2421;
    wire _2420;
    wire _2422;
    wire _2425;
    wire [2:0] _2435;
    wire _2416;
    wire [2:0] _2436;
    wire [2:0] _79;
    reg [2:0] _2419;
    wire _2609;
    wire [2:0] _2611;
    wire [2:0] _2615;
    wire [2:0] _2623;
    wire [2:0] _2453;
    wire _2449;
    wire _2450;
    wire _2447;
    wire _2451;
    wire [2:0] _2454;
    wire _2444;
    wire _2445;
    wire _2442;
    wire _2441;
    wire _2443;
    wire _2446;
    wire [2:0] _2456;
    wire _2437;
    wire [2:0] _2457;
    wire [2:0] _80;
    reg [2:0] _2440;
    wire _2604;
    wire [2:0] _2606;
    wire [2:0] _2474;
    wire _2470;
    wire _2471;
    wire _2468;
    wire _2472;
    wire [2:0] _2475;
    wire _2465;
    wire _2466;
    wire _2463;
    wire _2462;
    wire _2464;
    wire _2467;
    wire [2:0] _2477;
    wire _2458;
    wire [2:0] _2478;
    wire [2:0] _81;
    reg [2:0] _2461;
    wire _2601;
    wire [2:0] _2603;
    wire [2:0] _2607;
    wire [2:0] _2495;
    wire _2491;
    wire _2492;
    wire _2489;
    wire _2493;
    wire [2:0] _2496;
    wire _2486;
    wire _2487;
    wire _2484;
    wire _2483;
    wire _2485;
    wire _2488;
    wire [2:0] _2498;
    wire _2479;
    wire [2:0] _2499;
    wire [2:0] _82;
    reg [2:0] _2482;
    wire _2597;
    wire [2:0] _2599;
    wire [2:0] _2516;
    wire _2512;
    wire _2513;
    wire _2510;
    wire _2514;
    wire [2:0] _2517;
    wire _2507;
    wire _2508;
    wire _2505;
    wire _2504;
    wire _2506;
    wire _2509;
    wire [2:0] _2519;
    wire _2500;
    wire [2:0] _2520;
    wire [2:0] _83;
    reg [2:0] _2503;
    wire _2594;
    wire [2:0] _2596;
    wire [2:0] _2600;
    wire [2:0] _2608;
    wire [2:0] _2624;
    wire _2589;
    wire _2588;
    wire _2590;
    wire _2586;
    wire _2585;
    wire _2587;
    wire _2591;
    wire _2582;
    wire _2581;
    wire _2583;
    wire _2579;
    wire _2578;
    wire _2580;
    wire _2584;
    wire _2592;
    wire [2:0] _2625;
    wire _2567;
    wire _2566;
    wire _2568;
    wire [2:0] _2570;
    wire _2562;
    wire _2561;
    wire _2563;
    wire [2:0] _2565;
    wire _2571;
    wire [2:0] _2572;
    wire _2555;
    wire _2554;
    wire _2556;
    wire [2:0] _2558;
    wire _2550;
    wire _2549;
    wire _2551;
    wire [2:0] _2553;
    wire _2559;
    wire [2:0] _2560;
    wire _2573;
    wire [2:0] _2574;
    wire _2541;
    wire _2540;
    wire _2542;
    wire [2:0] _2544;
    wire _2536;
    wire _2535;
    wire _2537;
    wire [2:0] _2539;
    wire _2545;
    wire [2:0] _2546;
    wire _2529;
    wire _2528;
    wire _2530;
    wire [2:0] _2532;
    wire _2524;
    wire _2523;
    wire _2525;
    wire [2:0] _2527;
    wire _2533;
    wire [2:0] _2534;
    wire _2547;
    wire [2:0] _2548;
    wire _2575;
    wire [2:0] _2576;
    wire [2:0] _2577;
    wire [2:0] _2626;
    wire [2:0] _2521;
    wire _2627;
    wire [28:0] _2629;
    wire [31:0] _2631;
    wire [47:0] _2635;
    reg [47:0] _2638;
    wire [47:0] _84;
    reg [47:0] _2665;
    wire [2:0] _2658;
    wire [3:0] _2218;
    wire [3:0] _2647;
    wire [3:0] _2648;
    wire [3:0] _2646;
    wire [3:0] _2649;
    wire [3:0] _1875;
    wire _1876;
    wire _2332;
    reg _2641;
    wire _85;
    wire _2333;
    wire _2644;
    wire [3:0] _2650;
    reg [3:0] _2653;
    wire [3:0] _86;
    wire _2219;
    wire _2642;
    wire _88;
    wire _2643;
    wire [2:0] _2659;
    wire [2:0] _89;
    reg [2:0] _2656;
    reg [47:0] _2708;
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
    wire [4:0] _2741;
    wire _2742;
    wire _2743;
    reg [7:0] _2744;
    wire _2736;
    wire _2737;
    reg [7:0] _2738;
    wire [4:0] _2717;
    wire [4:0] _2718;
    wire [4:0] _92;
    reg [4:0] _2715;
    wire _2730;
    wire _2731;
    reg [7:0] _2732;
    wire [4:0] _2725;
    wire [4:0] _2726;
    wire [4:0] _93;
    reg [4:0] _2723;
    reg [7:0] _2919;
    wire [31:0] _2920;
    wire [31:0] _2921;
    wire [31:0] _97;
    reg [31:0] ts_reg;
    wire [1:0] _2923;
    wire [1:0] _2632;
    wire [1:0] _2634;
    reg [1:0] _2924;
    reg _2927;
    reg [1:0] _2930;
    reg _2933;
    wire _2934;
    wire _2935;
    wire _2936;
    wire [7:0] _3077;
    wire [7:0] _3078;
    wire [7:0] _2958;
    wire [7:0] _2956;
    wire [7:0] _2955;
    wire [7:0] _2954;
    wire [7:0] _2953;
    reg [7:0] _2957;
    wire [7:0] _2959;
    wire [7:0] _2960;
    wire [7:0] _2951;
    wire [7:0] _2952;
    wire [7:0] _2961;
    wire [7:0] _2995;
    wire [7:0] _2996;
    wire [7:0] _2998;
    wire [7:0] _3000;
    wire [7:0] _107;
    reg [7:0] f_poe;
    wire [7:0] _3079;
    wire [7:0] _110;
    wire [7:0] _5199;
    wire _3074;
    wire _3073;
    wire _3071;
    wire _3072;
    wire _3070;
    wire _3069;
    wire _3068;
    wire [2:0] _3067;
    reg _3075;
    wire _3065;
    wire _3064;
    wire _3062;
    wire _3063;
    wire _3061;
    wire _3060;
    wire _3059;
    wire [2:0] _3058;
    reg _3066;
    wire _3056;
    wire _3055;
    wire _3053;
    wire _3054;
    wire _3052;
    wire _3051;
    wire _3050;
    wire [2:0] _3049;
    reg _3057;
    wire _3047;
    wire _3046;
    wire _3044;
    wire _3045;
    wire _3043;
    wire _3042;
    wire _3041;
    wire [2:0] _3040;
    reg _3048;
    wire _3038;
    wire _3037;
    wire _3035;
    wire _3036;
    wire _3034;
    wire _3033;
    wire _3032;
    wire [2:0] _3031;
    reg _3039;
    wire _3029;
    wire _3028;
    wire _3026;
    wire _3027;
    wire _3025;
    wire _3024;
    wire _3023;
    wire [2:0] _3022;
    reg _3030;
    wire _3020;
    wire _3019;
    wire _3017;
    wire _3018;
    wire _3016;
    wire _3015;
    wire _3014;
    wire [2:0] _3013;
    reg _3021;
    wire _3011;
    wire _3010;
    wire _3008;
    wire _3009;
    wire _3007;
    wire _3006;
    wire [2:0] _5191;
    wire _5188;
    wire [1:0] _5189;
    wire [3:0] _5190;
    wire [6:0] _5192;
    wire [7:0] _5193;
    wire [7:0] _5194;
    wire _2992;
    wire _2991;
    wire _2990;
    wire _2988;
    wire _2989;
    wire _2986;
    wire _2987;
    wire _2983;
    wire _2984;
    wire _2985;
    wire _2980;
    wire _2981;
    wire _2982;
    wire _2977;
    wire _2976;
    wire _2978;
    wire _2975;
    wire _2979;
    wire [7:0] _2993;
    wire _2962;
    wire _2968;
    wire [7:0] _2994;
    wire [7:0] _5186;
    wire [7:0] _5182;
    wire [7:0] _5180;
    wire [7:0] _5179;
    wire [7:0] _5178;
    wire [7:0] _5177;
    reg [7:0] _5181;
    wire [7:0] _5183;
    wire [7:0] _5184;
    wire [7:0] _2949;
    wire [7:0] _2947;
    wire [7:0] _2946;
    wire [7:0] _2945;
    wire [7:0] _2944;
    reg [7:0] _2948;
    wire [7:0] _2950;
    wire [7:0] _5175;
    wire [7:0] _5176;
    wire [7:0] _5185;
    wire [7:0] _5187;
    wire [7:0] _5195;
    wire _2938;
    wire _2939;
    wire _2940;
    wire [7:0] _5196;
    wire [6:0] _2004;
    wire _2005;
    wire [6:0] _2002;
    wire _2003;
    wire _2006;
    wire [31:0] _112;
    wire [31:0] _5168;
    wire [31:0] _3194;
    wire [30:0] _3192;
    wire [31:0] _3193;
    wire [31:0] _3195;
    wire [30:0] _3189;
    wire [31:0] _3190;
    wire [30:0] _3182;
    wire [31:0] _3183;
    wire [31:0] _3185;
    wire [30:0] _3179;
    wire [31:0] _3180;
    wire [30:0] _3172;
    wire [31:0] _3173;
    wire [31:0] _3175;
    wire [30:0] _3169;
    wire [31:0] _3170;
    wire [30:0] _3162;
    wire [31:0] _3163;
    wire [31:0] _3165;
    wire [30:0] _3159;
    wire [31:0] _3160;
    wire [30:0] _3152;
    wire [31:0] _3153;
    wire [31:0] _3155;
    wire [30:0] _3149;
    wire [31:0] _3150;
    wire [30:0] _3142;
    wire [31:0] _3143;
    wire [31:0] _3145;
    wire [30:0] _3139;
    wire [31:0] _3140;
    wire [30:0] _3132;
    wire [31:0] _3133;
    wire [31:0] _3135;
    wire [30:0] _3129;
    wire [31:0] _3130;
    wire [30:0] _3122;
    wire [31:0] _3123;
    wire [31:0] _3125;
    wire [30:0] _3119;
    wire [31:0] _3120;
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
    wire [7:0] _3103;
    wire [7:0] _3102;
    wire [7:0] _3101;
    wire [7:0] _3100;
    wire [7:0] _3099;
    wire [7:0] _3098;
    wire [12:0] _3095;
    wire [12:0] _3096;
    wire [3:0] _3097;
    reg [7:0] _3114;
    wire [23:0] _3094;
    wire [31:0] _3115;
    wire _3092;
    wire _3093;
    wire [31:0] _3197;
    wire [31:0] _3087;
    wire [31:0] _3198;
    wire [31:0] _113;
    reg [31:0] _3085;
    wire [31:0] _3116;
    wire _3117;
    wire [31:0] _3126;
    wire _3127;
    wire [31:0] _3136;
    wire _3137;
    wire [31:0] _3146;
    wire _3147;
    wire [31:0] _3156;
    wire _3157;
    wire [31:0] _3166;
    wire _3167;
    wire [31:0] _3176;
    wire _3177;
    wire [31:0] _3186;
    wire _3187;
    wire [31:0] _3196;
    wire [31:0] _5169;
    wire f_sw_match;
    wire _5171;
    wire _5173;
    wire _5162;
    wire _5163;
    wire _5165;
    wire _5167;
    wire f_sw_last;
    wire _5158;
    wire _115;
    wire _5152;
    wire _5153;
    wire _5154;
    wire _5155;
    wire _5160;
    wire _3081;
    wire [1:0] _5144;
    wire [1:0] _5140;
    wire [1:0] _2195;
    wire _5131;
    wire [1:0] _5133;
    wire _5130;
    wire [1:0] _5135;
    wire _5129;
    wire [1:0] _5137;
    wire [1:0] _5138;
    wire [7:0] _1825;
    wire _1827;
    wire _1818;
    wire [15:0] _1813;
    wire _1814;
    wire _1815;
    wire _1812;
    wire _1816;
    wire _1819;
    wire [3:0] _1809;
    wire _1811;
    wire _1820;
    wire _1807;
    wire _1803;
    wire _1804;
    wire _1801;
    wire _1805;
    wire _1808;
    wire _1799;
    reg [2:0] _1793;
    wire [15:0] _1794;
    wire _1795;
    wire _1789;
    wire _1796;
    wire _1787;
    wire _1797;
    wire _1800;
    wire [1:0] _1786;
    reg _1821;
    wire _1785;
    wire _1822;
    wire _1782;
    wire [3:0] _1780;
    reg _1781;
    wire _1783;
    wire [15:0] _1775;
    wire _1777;
    wire [16:0] _1770;
    wire [15:0] _1766;
    wire [16:0] _1767;
    wire [16:0] _1768;
    reg [16:0] _1771;
    wire _1772;
    wire _1773;
    wire [15:0] _1762;
    wire _1764;
    wire _1746;
    wire [2:0] _1748;
    wire _1743;
    wire [2:0] _1745;
    wire _1749;
    wire [2:0] _1750;
    wire _1738;
    wire [2:0] _1740;
    wire _1735;
    wire [2:0] _1737;
    wire _1741;
    wire [2:0] _1742;
    wire _1751;
    wire [2:0] _1752;
    wire _1728;
    wire [2:0] _1730;
    wire _1725;
    wire [2:0] _1727;
    wire _1731;
    wire [2:0] _1732;
    wire _1720;
    wire [2:0] _1722;
    wire [7:0] _1716;
    wire _1717;
    wire [2:0] _1719;
    wire _1723;
    wire [2:0] _1724;
    wire _1733;
    wire [2:0] _1734;
    wire _1753;
    wire [2:0] _1754;
    wire [13:0] _1715;
    wire [16:0] _1755;
    wire [111:0] _1712;
    wire [15:0] _1713;
    wire [16:0] _1714;
    wire [16:0] _1756;
    reg [16:0] _1759;
    wire [16:0] _1711;
    wire _1760;
    wire _1761;
    wire _1765;
    wire _1774;
    wire [1:0] _1707;
    reg [15:0] _1708;
    wire _1710;
    wire _1778;
    wire [7:0] _1701;
    wire _1703;
    wire _1704;
    wire _1700;
    wire _1705;
    wire [7:0] _1694;
    wire [7:0] _1692;
    wire [7:0] _1693;
    wire [7:0] _1695;
    wire _1697;
    wire _1698;
    wire _1706;
    wire _1779;
    wire _1784;
    wire _1823;
    wire _1824;
    wire _1828;
    wire f_fire3;
    wire [7:0] _1376;
    wire _1378;
    wire _1364;
    wire _1360;
    wire _1361;
    wire _1358;
    wire _1362;
    wire _1365;
    wire [3:0] _1355;
    wire _1357;
    wire _1366;
    wire _1353;
    wire _1349;
    wire _1350;
    wire _1347;
    wire _1351;
    wire _1354;
    wire _1345;
    reg [2:0] _1339;
    wire [15:0] _1340;
    wire _1341;
    wire _1335;
    wire _1342;
    wire _1333;
    wire _1343;
    wire _1346;
    wire [1:0] _1332;
    reg _1367;
    wire _1331;
    wire _1368;
    wire _1323;
    wire [3:0] _1299;
    reg _1322;
    wire _1324;
    wire [15:0] _1294;
    wire _1296;
    wire [15:0] _1285;
    wire [16:0] _1286;
    wire [16:0] _1287;
    reg [16:0] _1290;
    wire _1291;
    wire _1292;
    wire [15:0] _1281;
    wire _1283;
    wire _1247;
    wire [2:0] _1267;
    wire _1226;
    wire [2:0] _1246;
    wire _1268;
    wire [2:0] _1269;
    wire _1203;
    wire [2:0] _1223;
    wire _1182;
    wire [2:0] _1202;
    wire _1224;
    wire [2:0] _1225;
    wire _1270;
    wire [2:0] _1271;
    wire _1157;
    wire [2:0] _1177;
    wire _1136;
    wire [2:0] _1156;
    wire _1178;
    wire [2:0] _1179;
    wire _1113;
    wire [2:0] _1133;
    wire [7:0] _1091;
    wire _1092;
    wire [2:0] _1112;
    wire _1134;
    wire [2:0] _1135;
    wire _1180;
    wire [2:0] _1181;
    wire _1272;
    wire [2:0] _1273;
    wire [16:0] _1274;
    wire [111:0] _1087;
    wire [15:0] _1088;
    wire [16:0] _1089;
    wire [16:0] _1275;
    reg [16:0] _1278;
    wire [16:0] _1069;
    wire _1279;
    wire _1280;
    wire _1284;
    wire _1293;
    wire [1:0] _1056;
    reg [15:0] _1066;
    wire _1068;
    wire _1297;
    wire [7:0] _1050;
    wire _1052;
    wire _1053;
    wire _1041;
    wire _1054;
    wire [7:0] _1034;
    wire [7:0] _1032;
    wire [7:0] _1033;
    wire [7:0] _1035;
    wire _1037;
    wire [127:0] _1015;
    wire [2:0] _5114;
    wire [2:0] _5110;
    wire _5105;
    wire [2:0] _5107;
    wire [7:0] _2186;
    wire _2188;
    wire _2189;
    wire _2184;
    wire _2185;
    wire f_unexp_now;
    wire _3202;
    wire _3203;
    wire _3205;
    wire _3206;
    wire _3201;
    wire _3199;
    wire _3207;
    wire _116;
    reg _2181;
    wire _2182;
    wire [15:0] _5096;
    wire [15:0] _5097;
    wire _5093;
    wire _5094;
    wire _5095;
    wire [15:0] _5098;
    wire [2:0] _5038;
    wire [2:0] _5036;
    wire [2:0] _5035;
    wire [2:0] _5034;
    wire [2:0] _5033;
    wire [7:0] _1686;
    wire _1688;
    wire _1679;
    wire _1675;
    wire _1676;
    wire _1673;
    wire _1677;
    wire _1680;
    wire [3:0] _1670;
    wire _1672;
    wire _1681;
    wire _1668;
    wire _1664;
    wire _1665;
    wire _1662;
    wire _1666;
    wire _1669;
    wire _1660;
    reg [2:0] _1654;
    wire [15:0] _1655;
    wire _1656;
    wire _1650;
    wire _1657;
    wire _1648;
    wire _1658;
    wire _1661;
    wire [1:0] _1647;
    reg _1682;
    wire _1646;
    wire _1683;
    wire _1643;
    wire [3:0] _1641;
    reg _1642;
    wire _1644;
    wire [15:0] _1636;
    wire _1638;
    wire [15:0] _1627;
    wire [16:0] _1628;
    wire [16:0] _1629;
    reg [16:0] _1632;
    wire _1633;
    wire _1634;
    wire [15:0] _1623;
    wire _1625;
    wire _1607;
    wire [2:0] _1609;
    wire _1604;
    wire [2:0] _1606;
    wire _1610;
    wire [2:0] _1611;
    wire _1599;
    wire [2:0] _1601;
    wire _1596;
    wire [2:0] _1598;
    wire _1602;
    wire [2:0] _1603;
    wire _1612;
    wire [2:0] _1613;
    wire _1589;
    wire [2:0] _1591;
    wire _1586;
    wire [2:0] _1588;
    wire _1592;
    wire [2:0] _1593;
    wire _1581;
    wire [2:0] _1583;
    wire [7:0] _1577;
    wire _1578;
    wire [2:0] _1580;
    wire _1584;
    wire [2:0] _1585;
    wire _1594;
    wire [2:0] _1595;
    wire _1614;
    wire [2:0] _1615;
    wire [16:0] _1616;
    wire [111:0] _1573;
    wire [15:0] _1574;
    wire [16:0] _1575;
    wire [16:0] _1617;
    reg [16:0] _1620;
    wire [16:0] _1572;
    wire _1621;
    wire _1622;
    wire _1626;
    wire _1635;
    wire [1:0] _1568;
    reg [15:0] _1569;
    wire _1571;
    wire _1639;
    wire [7:0] _1562;
    wire _1564;
    wire _1565;
    wire _1561;
    wire _1566;
    wire [7:0] _1555;
    wire [7:0] _1553;
    wire [7:0] _1554;
    wire [7:0] _1556;
    wire _1558;
    wire _1559;
    wire _1567;
    wire _1640;
    wire _1645;
    wire _1684;
    wire _1685;
    wire _1689;
    wire f_fire2;
    wire [1:0] _1834;
    wire _1411;
    wire [7:0] f_chgmask3;
    wire f_valid3;
    wire [7:0] _1401;
    wire [7:0] f_chgmask2;
    wire f_valid2;
    wire [7:0] _1395;
    wire [7:0] _1389;
    wire [7:0] f_chgmask0;
    wire [7:0] _1383;
    wire [7:0] f_watch;
    wire [7:0] _1384;
    wire [7:0] _1390;
    wire [7:0] _1396;
    wire [7:0] f_relevant;
    wire [7:0] _1403;
    wire _1405;
    wire _1406;
    wire f_amb_now;
    wire _1408;
    wire _1412;
    wire [7:0] _1374;
    wire [7:0] _3212;
    wire [7:0] _3213;
    wire _3209;
    wire [7:0] _3211;
    wire _3208;
    wire [7:0] _3214;
    wire [7:0] _3216;
    wire [7:0] _117;
    reg [7:0] _1373;
    wire [7:0] f_multi_eff;
    wire [7:0] _1547;
    wire _1549;
    wire _1540;
    wire _1536;
    wire _1537;
    wire _1534;
    wire _1538;
    wire _1541;
    wire [3:0] _1531;
    wire _1533;
    wire _1542;
    wire _1529;
    wire _1525;
    wire _1526;
    wire _1523;
    wire _1527;
    wire _1530;
    wire _1521;
    reg [2:0] _1515;
    wire [15:0] _1516;
    wire _1517;
    wire _1511;
    wire _1518;
    wire _1509;
    wire _1519;
    wire _1522;
    wire [1:0] _1508;
    reg _1543;
    wire [1:0] _119;
    wire [1:0] _3217;
    wire [1:0] _120;
    reg [1:0] _1328;
    wire _1330;
    wire _1507;
    wire _1544;
    wire _1504;
    wire _3221;
    wire _3219;
    wire _3222;
    wire _3224;
    wire _3226;
    wire _121;
    reg _760;
    wire [15:0] _3233;
    wire [15:0] _3234;
    wire _3236;
    wire _3227;
    wire _3237;
    wire _3239;
    wire _3240;
    wire _3241;
    wire _3242;
    wire _3244;
    wire _3246;
    wire _122;
    reg _757;
    wire [15:0] _124;
    wire [15:0] _126;
    wire [15:0] _3284;
    wire [15:0] _3285;
    wire [15:0] _3286;
    wire _3288;
    wire _3259;
    wire _3260;
    wire _3262;
    wire _3263;
    wire _3264;
    wire _3265;
    wire _3267;
    wire _127;
    reg g_crc_bad;
    wire _3261;
    wire _3278;
    wire [5:0] _3276;
    wire _3277;
    wire _3279;
    wire _3280;
    wire _3281;
    wire _3282;
    wire _3283;
    wire _3271;
    wire _3269;
    wire _3268;
    wire _3270;
    wire _3272;
    wire _128;
    reg g_resid_chk;
    wire _3289;
    wire _3291;
    wire _3293;
    wire _129;
    reg _754;
    wire _3297;
    wire _3295;
    wire _3298;
    wire _3300;
    wire _3302;
    wire _130;
    reg _772;
    wire [15:0] _3309;
    wire [15:0] _3310;
    wire _3312;
    wire _3303;
    wire _3313;
    wire _3315;
    wire _3316;
    wire _3317;
    wire _3318;
    wire _3320;
    wire _3322;
    wire _131;
    reg _769;
    wire [15:0] _133;
    wire [15:0] _135;
    wire [15:0] _3360;
    wire [15:0] _3361;
    wire [15:0] _3362;
    wire _3364;
    wire _3335;
    wire _3336;
    wire _3338;
    wire _3339;
    wire _3340;
    wire _3341;
    wire _3343;
    wire _136;
    reg g_crc_bad_0;
    wire _3337;
    wire _3354;
    wire _3353;
    wire _3355;
    wire _3356;
    wire _3357;
    wire _3358;
    wire _3359;
    wire _3347;
    wire _3345;
    wire _3344;
    wire _3346;
    wire _3348;
    wire _137;
    reg g_resid_chk_0;
    wire _3365;
    wire _3367;
    wire _3369;
    wire _138;
    reg _766;
    wire [7:0] _140;
    wire [6:0] _1320;
    wire [6:0] _1319;
    wire _1321;
    wire [15:0] _1316;
    wire _3374;
    wire _3373;
    wire _3375;
    wire _3372;
    wire _3376;
    wire _3371;
    wire _3377;
    wire [14:0] _3370;
    wire [15:0] _3378;
    wire [15:0] _141;
    reg [15:0] _1317;
    wire _1318;
    wire [5:0] _853;
    wire [5:0] _3395;
    wire [5:0] _3391;
    wire [5:0] _3389;
    wire [5:0] _3392;
    wire _2710;
    wire _2719;
    wire _143;
    wire _2720;
    wire _2711;
    wire _3385;
    wire _3381;
    wire _3379;
    wire _3380;
    wire _3382;
    wire _3386;
    wire f_rx_push;
    wire _2712;
    wire _3387;
    wire [5:0] _3393;
    reg [5:0] _3396;
    wire [5:0] _145;
    wire _854;
    wire _1312;
    wire [6:0] _3613;
    wire [7:0] _3614;
    wire _3611;
    wire _3610;
    wire _3609;
    wire _3608;
    wire _3607;
    wire _3606;
    wire _3605;
    wire _3604;
    wire [7:0] _3612;
    wire [7:0] _3603;
    reg [7:0] _3615;
    wire [7:0] _3616;
    wire [7:0] _146;
    reg [7:0] _1307;
    wire _1308;
    wire [7:0] _3627;
    wire [7:0] _3626;
    wire [7:0] _3625;
    wire [1:0] _3622;
    wire [1:0] _3620;
    wire [1:0] _3619;
    wire [1:0] _3618;
    wire [1:0] _3617;
    reg [1:0] _3621;
    wire [1:0] _3623;
    reg [7:0] _3628;
    wire [7:0] _3629;
    wire [7:0] _147;
    reg [7:0] _1302;
    wire _1304;
    wire [3:0] _1502;
    reg _1503;
    wire _1505;
    wire [15:0] _1497;
    wire _1499;
    wire [15:0] _1488;
    wire [16:0] _1489;
    wire [16:0] _1490;
    reg [16:0] _1493;
    wire _1494;
    wire _1495;
    wire [15:0] _1484;
    wire _1486;
    wire [2:0] _1262;
    wire [2:0] _3644;
    wire _3640;
    wire _3641;
    wire _3638;
    wire _3642;
    wire [2:0] _3645;
    wire _3635;
    wire _3636;
    wire _3634;
    wire _3637;
    wire [2:0] _3647;
    wire _3631;
    wire [2:0] _3633;
    wire _3630;
    wire [2:0] _3648;
    wire [2:0] _148;
    reg [2:0] _1258;
    wire _1260;
    wire [2:0] _1263;
    wire _1253;
    wire _1254;
    wire _1252;
    wire _1255;
    wire [2:0] _1265;
    wire _1249;
    wire _1250;
    wire [2:0] _1266;
    wire _1468;
    wire [2:0] _1470;
    wire [2:0] _1241;
    wire [2:0] _3663;
    wire _3659;
    wire _3660;
    wire _3657;
    wire _3661;
    wire [2:0] _3664;
    wire _3654;
    wire _3655;
    wire _3653;
    wire _3656;
    wire [2:0] _3666;
    wire _3650;
    wire [2:0] _3652;
    wire _3649;
    wire [2:0] _3667;
    wire [2:0] _149;
    reg [2:0] _1237;
    wire _1239;
    wire [2:0] _1242;
    wire _1232;
    wire _1233;
    wire _1231;
    wire _1234;
    wire [2:0] _1244;
    wire _1228;
    wire _1229;
    wire [2:0] _1245;
    wire _1465;
    wire [2:0] _1467;
    wire _1471;
    wire [2:0] _1472;
    wire [2:0] _1218;
    wire [2:0] _3682;
    wire _3678;
    wire _3679;
    wire _3676;
    wire _3680;
    wire [2:0] _3683;
    wire _3673;
    wire _3674;
    wire _3672;
    wire _3675;
    wire [2:0] _3685;
    wire _3669;
    wire [2:0] _3671;
    wire _3668;
    wire [2:0] _3686;
    wire [2:0] _150;
    reg [2:0] _1214;
    wire _1216;
    wire [2:0] _1219;
    wire _1209;
    wire _1210;
    wire _1208;
    wire _1211;
    wire [2:0] _1221;
    wire _1205;
    wire _1206;
    wire [2:0] _1222;
    wire _1460;
    wire [2:0] _1462;
    wire [2:0] _1197;
    wire [2:0] _3701;
    wire _3697;
    wire _3698;
    wire _3695;
    wire _3699;
    wire [2:0] _3702;
    wire _3692;
    wire _3693;
    wire _3691;
    wire _3694;
    wire [2:0] _3704;
    wire _3688;
    wire [2:0] _3690;
    wire _3687;
    wire [2:0] _3705;
    wire [2:0] _151;
    reg [2:0] _1193;
    wire _1195;
    wire [2:0] _1198;
    wire _1188;
    wire _1189;
    wire _1187;
    wire _1190;
    wire [2:0] _1200;
    wire _1184;
    wire _1185;
    wire [2:0] _1201;
    wire _1457;
    wire [2:0] _1459;
    wire _1463;
    wire [2:0] _1464;
    wire _1473;
    wire [2:0] _1474;
    wire [2:0] _1172;
    wire [2:0] _3720;
    wire _3716;
    wire _3717;
    wire _3714;
    wire _3718;
    wire [2:0] _3721;
    wire _3711;
    wire _3712;
    wire _3710;
    wire _3713;
    wire [2:0] _3723;
    wire _3707;
    wire [2:0] _3709;
    wire _3706;
    wire [2:0] _3724;
    wire [2:0] _152;
    reg [2:0] _1168;
    wire _1170;
    wire [2:0] _1173;
    wire _1163;
    wire _1164;
    wire _1162;
    wire _1165;
    wire [2:0] _1175;
    wire _1159;
    wire _1160;
    wire [2:0] _1176;
    wire _1450;
    wire [2:0] _1452;
    wire [2:0] _1151;
    wire [2:0] _3739;
    wire _3735;
    wire _3736;
    wire _3733;
    wire _3737;
    wire [2:0] _3740;
    wire _3730;
    wire _3731;
    wire _3729;
    wire _3732;
    wire [2:0] _3742;
    wire _3726;
    wire [2:0] _3728;
    wire _3725;
    wire [2:0] _3743;
    wire [2:0] _153;
    reg [2:0] _1147;
    wire _1149;
    wire [2:0] _1152;
    wire _1142;
    wire _1143;
    wire _1141;
    wire _1144;
    wire [2:0] _1154;
    wire _1138;
    wire _1139;
    wire [2:0] _1155;
    wire _1447;
    wire [2:0] _1449;
    wire _1453;
    wire [2:0] _1454;
    wire [2:0] _1128;
    wire [2:0] _3758;
    wire _3754;
    wire _3755;
    wire _3752;
    wire _3756;
    wire [2:0] _3759;
    wire _3749;
    wire _3750;
    wire _3748;
    wire _3751;
    wire [2:0] _3761;
    wire _3745;
    wire [2:0] _3747;
    wire _3744;
    wire [2:0] _3762;
    wire [2:0] _154;
    reg [2:0] _1124;
    wire _1126;
    wire [2:0] _1129;
    wire _1119;
    wire _1120;
    wire _1118;
    wire _1121;
    wire [2:0] _1131;
    wire _1115;
    wire _1116;
    wire [2:0] _1132;
    wire _1442;
    wire [2:0] _1444;
    wire [2:0] _1107;
    wire [2:0] _3777;
    wire _3773;
    wire _3774;
    wire _3771;
    wire _3775;
    wire [2:0] _3778;
    wire _3768;
    wire _3769;
    wire _3767;
    wire _3770;
    wire [2:0] _3780;
    wire _3764;
    wire [2:0] _3766;
    wire _3763;
    wire [2:0] _3781;
    wire [2:0] _155;
    reg [2:0] _1103;
    wire _1105;
    wire [2:0] _1108;
    wire _1098;
    wire _1099;
    wire _1097;
    wire _1100;
    wire [2:0] _1110;
    wire _1094;
    wire _1095;
    wire [2:0] _1111;
    wire [7:0] _1438;
    wire _1439;
    wire [2:0] _1441;
    wire _1445;
    wire [2:0] _1446;
    wire _1455;
    wire [2:0] _1456;
    wire _1475;
    wire [2:0] _1476;
    wire [16:0] _1477;
    wire _3784;
    wire [127:0] _3785;
    wire _3782;
    wire [127:0] _3786;
    wire [127:0] _156;
    reg [127:0] _1025;
    wire _1083;
    wire _1084;
    wire [127:0] _1085;
    wire _3789;
    wire [127:0] _3790;
    wire _3787;
    wire [127:0] _3791;
    wire [127:0] _157;
    reg [127:0] _1022;
    wire _1079;
    wire _1080;
    wire [127:0] _1081;
    wire _3794;
    wire [127:0] _3795;
    wire _3792;
    wire [127:0] _3796;
    wire [127:0] _158;
    reg [127:0] _1019;
    wire _1075;
    wire _1076;
    wire [127:0] _1077;
    wire _5029;
    wire _5030;
    wire _5028;
    wire _5031;
    wire _5023;
    wire [127:0] _160;
    wire [7:0] _5019;
    wire [3:0] _5016;
    wire _5018;
    wire [7:0] _5020;
    wire [7:0] _5014;
    wire [3:0] _5011;
    wire _5013;
    wire [7:0] _5015;
    wire [7:0] _5009;
    wire [3:0] _5007;
    wire [3:0] _5006;
    wire _5008;
    wire [7:0] _5010;
    wire [7:0] _5004;
    wire [3:0] _5002;
    wire [3:0] _5001;
    wire _5003;
    wire [7:0] _5005;
    wire [7:0] _4999;
    wire [3:0] _4997;
    wire [3:0] _4996;
    wire _4998;
    wire [7:0] _5000;
    wire [7:0] _4994;
    wire [3:0] _4992;
    wire [3:0] _4991;
    wire _4993;
    wire [7:0] _4995;
    wire [7:0] _4989;
    wire [3:0] _4987;
    wire [3:0] _4986;
    wire _4988;
    wire [7:0] _4990;
    wire [7:0] _4984;
    wire [3:0] _4982;
    wire [3:0] _4981;
    wire _4983;
    wire [7:0] _4985;
    wire [7:0] _4979;
    wire [3:0] _4976;
    wire _4978;
    wire [7:0] _4980;
    wire [7:0] _4974;
    wire [3:0] _4972;
    wire [3:0] _4971;
    wire _4973;
    wire [7:0] _4975;
    wire [7:0] _4969;
    wire [3:0] _4967;
    wire [3:0] _4966;
    wire _4968;
    wire [7:0] _4970;
    wire [7:0] _4964;
    wire [3:0] _4962;
    wire [3:0] _4961;
    wire _4963;
    wire [7:0] _4965;
    wire [7:0] _4959;
    wire [3:0] _4957;
    wire [3:0] _4956;
    wire _4958;
    wire [7:0] _4960;
    wire [7:0] _4954;
    wire [3:0] _4952;
    wire [3:0] _4951;
    wire _4953;
    wire [7:0] _4955;
    wire [7:0] _4949;
    wire [3:0] _4947;
    wire [3:0] _4946;
    wire _4948;
    wire [7:0] _4950;
    wire [7:0] _162;
    wire [7:0] _3804;
    wire [7:0] _163;
    reg [7:0] _3803;
    wire [7:0] _3817;
    wire [7:0] _164;
    reg [7:0] f_pkt_wd1;
    wire [7:0] _3830;
    wire [7:0] _165;
    reg [7:0] f_pkt_wd0;
    reg [7:0] _4944;
    wire [7:0] _4943;
    wire [3:0] _4941;
    wire [3:0] _4940;
    wire _4942;
    wire [7:0] _4945;
    wire [127:0] _5021;
    wire [127:0] _5022;
    reg [127:0] _5024[0:255];
    wire [1:0] _4937;
    wire [5:0] _167;
    wire [5:0] _3843;
    wire [5:0] _3842;
    wire [5:0] _3841;
    wire [5:0] _3840;
    reg [5:0] _3844;
    wire _3845;
    wire _3846;
    wire [5:0] _3847;
    wire [5:0] _169;
    wire [5:0] _3834;
    wire [5:0] _170;
    reg [5:0] _3833;
    wire [1:0] f_policy;
    wire _3837;
    wire [5:0] _3838;
    wire [5:0] _3839;
    wire [5:0] _3848;
    wire _3835;
    wire [5:0] _3849;
    wire [5:0] _3850;
    wire [5:0] _171;
    reg [5:0] _1897;
    wire [7:0] _4938;
    wire [12:0] _3854;
    wire [12:0] _3852;
    wire [12:0] _3855;
    wire [12:0] _172;
    reg [12:0] f_sw_cnt;
    wire [7:0] _4935;
    wire [7:0] _174;
    reg [11:0] _4269;
    wire [11:0] _4266;
    wire [11:0] _3859;
    wire [11:0] _3860;
    wire [11:0] _175;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _4267;
    wire [11:0] _4263;
    wire [11:0] _3864;
    wire [11:0] _3865;
    wire [11:0] _176;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _4264;
    wire [11:0] _3869;
    wire [11:0] _177;
    reg [11:0] _3868;
    wire [11:0] _4265;
    wire [11:0] _4268;
    wire _2093;
    wire _3934;
    wire _3935;
    wire _3931;
    wire _3932;
    wire _3936;
    wire _3938;
    wire _3799;
    wire [11:0] _179;
    wire [12:0] _2018;
    wire _2021;
    wire _2022;
    wire _181;
    wire _3873;
    wire _182;
    reg _3872;
    wire _3927;
    wire _3928;
    wire _183;
    reg _411;
    wire _3929;
    wire _184;
    wire _2023;
    wire _2024;
    wire _3797;
    wire _186;
    wire _3798;
    wire _3800;
    wire _3940;
    wire _3942;
    wire _187;
    reg _3925;
    wire _3920;
    wire _3921;
    wire _3897;
    wire _3898;
    wire _3899;
    wire _3922;
    wire f_pkt_gh;
    wire _4929;
    wire _4927;
    wire _3892;
    wire _3887;
    wire _4909;
    wire _4910;
    wire _4911;
    wire [1:0] _4914;
    wire _4902;
    wire _4903;
    wire _4904;
    wire _4905;
    wire [1:0] _4907;
    wire [2:0] _4888;
    wire [2:0] _4885;
    wire _4881;
    wire _4879;
    wire _4880;
    wire _4882;
    wire [2:0] _4886;
    wire _4877;
    wire [2:0] _4889;
    wire _4890;
    wire [2:0] _4871;
    wire _4867;
    wire _4865;
    wire _4866;
    wire _4868;
    wire [2:0] _4872;
    wire _4863;
    wire [2:0] _4874;
    wire _4875;
    wire _4891;
    wire _4892;
    wire _4893;
    wire _4859;
    wire _4857;
    wire _4860;
    wire [15:0] _4852;
    wire _4853;
    wire _4850;
    wire _4854;
    wire _4848;
    wire _4849;
    wire _4855;
    wire _4861;
    wire _4894;
    wire [1:0] _4896;
    wire [1:0] _4898;
    wire [1:0] _4844;
    wire _4838;
    wire [1:0] _4840;
    wire [1:0] _4842;
    wire [1:0] _4845;
    wire _3973;
    wire _3974;
    wire _188;
    reg _3945;
    wire _3986;
    wire _3984;
    wire _3985;
    reg _3987;
    wire _3988;
    wire _3989;
    wire _3981;
    wire _3978;
    wire _3975;
    wire _3976;
    wire _3979;
    wire _3980;
    wire _3982;
    wire _3990;
    wire _3992;
    wire _3994;
    wire _3996;
    wire _3998;
    wire _189;
    reg f_lane0_out;
    wire _554;
    wire _555;
    wire _548;
    wire _549;
    wire _545;
    wire _191;
    wire _542;
    wire _543;
    wire _544;
    wire _546;
    wire _550;
    wire _551;
    wire _556;
    wire [1:0] _4847;
    wire _518;
    wire _515;
    wire _508;
    wire _506;
    wire [13:0] _497;
    wire [15:0] _498;
    wire [14:0] _494;
    wire [15:0] _495;
    wire [15:0] _499;
    wire [14:0] _491;
    wire [15:0] _492;
    wire _489;
    wire [15:0] _500;
    reg [15:0] _503;
    wire _504;
    wire [13:0] _481;
    wire [15:0] _482;
    reg [15:0] _485;
    wire _4826;
    wire _4827;
    wire [15:0] _4828;
    wire [15:0] _4830;
    wire [15:0] _4832;
    wire _4029;
    wire [16:0] _4025;
    wire _4026;
    wire [16:0] _4019;
    reg [16:0] _4022;
    wire [16:0] _4014;
    wire [16:0] _4013;
    wire [16:0] _4015;
    reg [16:0] _4018;
    wire [7:0] _193;
    wire [8:0] _4033;
    wire [7:0] _4035;
    wire [7:0] _4036;
    wire [7:0] _4037;
    wire [7:0] _4039;
    wire [7:0] _194;
    reg [7:0] _4007;
    wire [8:0] _4032;
    wire [8:0] _4034;
    wire _4040;
    wire _4041;
    wire _4042;
    wire _4044;
    wire _195;
    reg _4012;
    wire [16:0] _4023;
    wire [16:0] _4009;
    wire _4024;
    wire _4027;
    wire _4030;
    wire _4008;
    wire _4031;
    wire [15:0] _4834;
    wire _4003;
    wire _4824;
    wire _4817;
    wire _1941;
    wire _1934;
    wire [2:0] _197;
    wire [2:0] _4806;
    wire [2:0] _4807;
    wire [2:0] _4802;
    wire _4798;
    wire _4796;
    wire _4797;
    wire _4799;
    wire [2:0] _4803;
    wire _4794;
    wire [2:0] _4808;
    wire [2:0] _4809;
    wire [2:0] _4788;
    wire [2:0] _4789;
    wire [2:0] _4784;
    wire _4780;
    wire _4778;
    wire _4779;
    wire _4781;
    wire [2:0] _4785;
    wire _4776;
    wire [2:0] _4790;
    wire [7:0] _4060;
    wire [7:0] _4061;
    wire [7:0] _198;
    reg [7:0] g_lim;
    wire [15:0] _787;
    wire [15:0] _200;
    wire [14:0] _3307;
    wire [15:0] _3308;
    wire [15:0] _4062;
    wire [15:0] _4063;
    wire [15:0] _4064;
    wire [15:0] _4066;
    wire [15:0] _201;
    reg [15:0] g_sr;
    wire [3:0] _4052;
    wire [3:0] _203;
    wire _4053;
    wire [3:0] _4054;
    wire [7:0] _4056;
    wire [7:0] _4050;
    wire [7:0] _4057;
    wire [15:0] _4058;
    wire _4059;
    wire _4087;
    wire [5:0] _4073;
    wire _4074;
    wire [9:0] _4069;
    wire _4071;
    wire _4067;
    wire _205;
    wire _4068;
    wire _4072;
    wire _4075;
    wire _4077;
    wire _4078;
    wire _4079;
    wire _4080;
    wire _4081;
    wire _4083;
    wire _4085;
    wire _206;
    reg g_len_cap;
    wire _4088;
    wire _4090;
    wire _207;
    reg g_len_known;
    wire [15:0] _788;
    wire [15:0] _4768;
    wire [15:0] _4769;
    wire [15:0] _4770;
    wire _4751;
    wire _3969;
    wire _3968;
    wire _3967;
    wire _3966;
    wire _3965;
    wire _3964;
    wire _3963;
    wire _3959;
    wire _3958;
    wire _3957;
    wire _3956;
    wire _3955;
    wire _3954;
    wire _3953;
    wire _4101;
    wire _4103;
    wire _4105;
    wire _208;
    reg _3891;
    wire [7:0] _4109;
    wire [7:0] _209;
    reg [7:0] _4108;
    wire [7:0] _210;
    wire _3946;
    wire _3947;
    wire [7:0] _3948;
    wire _211;
    wire _1939;
    wire [5:0] _4657;
    wire [5:0] _4655;
    wire [5:0] _4658;
    wire _856;
    wire _3406;
    wire _3403;
    wire _213;
    wire _3404;
    wire _4651;
    wire _962;
    wire _963;
    wire _956;
    wire [2:0] _950;
    wire _945;
    wire g_tx_bit;
    wire _946;
    wire _947;
    wire _948;
    wire [2:0] _951;
    wire _953;
    wire _954;
    wire _920;
    wire _955;
    wire _957;
    reg _960;
    wire _916;
    wire [5:0] _907;
    wire _908;
    wire _909;
    wire [9:0] _903;
    wire _905;
    wire _906;
    wire _910;
    wire _4639;
    wire _4640;
    wire _4641;
    wire [1:0] _4644;
    wire _4632;
    wire _4633;
    wire _4634;
    wire _4635;
    wire [1:0] _4637;
    wire [2:0] _4618;
    wire [2:0] _4615;
    wire _4611;
    wire _4609;
    wire _4610;
    wire _4612;
    wire [2:0] _4616;
    wire _4607;
    wire [2:0] _4619;
    wire _4620;
    wire [2:0] _4601;
    wire _4597;
    wire _4595;
    wire _4596;
    wire _4598;
    wire [2:0] _4602;
    wire _4593;
    wire [2:0] _4604;
    wire _4605;
    wire _4621;
    wire _4622;
    wire _4623;
    wire _4589;
    wire _4587;
    wire _4590;
    wire [15:0] _4582;
    wire _4583;
    wire _4580;
    wire _4584;
    wire _4578;
    wire _4579;
    wire _4585;
    wire _4591;
    wire _4624;
    wire [1:0] _4626;
    wire [1:0] _4628;
    wire [1:0] _4574;
    wire _4568;
    wire [1:0] _4570;
    wire [1:0] _4572;
    wire [1:0] _4575;
    wire _4140;
    wire _4141;
    wire _214;
    reg _4112;
    wire _4153;
    wire _4151;
    wire _4152;
    reg _4154;
    wire _4155;
    wire _4156;
    wire _4148;
    wire _4145;
    wire _4142;
    wire _4143;
    wire _4146;
    wire _4147;
    wire _4149;
    wire _4157;
    wire _4159;
    wire _4161;
    wire _4163;
    wire _4165;
    wire _215;
    reg f_lane1_out;
    wire _710;
    wire _711;
    wire _674;
    wire _671;
    wire _664;
    wire _662;
    wire [13:0] _653;
    wire [15:0] _654;
    wire [14:0] _650;
    wire [15:0] _651;
    wire [15:0] _655;
    wire [14:0] _647;
    wire [15:0] _648;
    wire _645;
    wire [15:0] _656;
    reg [15:0] _659;
    wire _660;
    wire [13:0] _637;
    wire [15:0] _638;
    reg [15:0] _641;
    wire _4556;
    wire _4557;
    wire [15:0] _4558;
    wire [15:0] _4560;
    wire [15:0] _4562;
    wire _4196;
    wire [16:0] _4192;
    wire _4193;
    wire [16:0] _4186;
    reg [16:0] _4189;
    wire [16:0] _4180;
    wire [16:0] _4182;
    reg [16:0] _4185;
    wire [7:0] _217;
    wire [8:0] _4200;
    wire [7:0] _4202;
    wire [7:0] _4203;
    wire [7:0] _4204;
    wire [7:0] _4206;
    wire [7:0] _218;
    reg [7:0] _4174;
    wire [8:0] _4199;
    wire [8:0] _4201;
    wire _4207;
    wire _4208;
    wire _4209;
    wire _4211;
    wire _219;
    reg _4179;
    wire [16:0] _4190;
    wire [16:0] _4176;
    wire _4191;
    wire _4194;
    wire _4197;
    wire _4175;
    wire _4198;
    wire [15:0] _4564;
    wire _4170;
    wire _4554;
    wire _4547;
    wire _1957;
    wire _1950;
    wire [2:0] _221;
    wire [2:0] _4536;
    wire [2:0] _4537;
    wire [2:0] _4532;
    wire _4528;
    wire _4526;
    wire _4527;
    wire _4529;
    wire [2:0] _4533;
    wire _4524;
    wire [2:0] _4538;
    wire [2:0] _4539;
    wire [2:0] _4518;
    wire [2:0] _4519;
    wire [2:0] _4514;
    wire _4510;
    wire _4508;
    wire _4509;
    wire _4511;
    wire [2:0] _4515;
    wire _4506;
    wire [2:0] _4520;
    wire [7:0] _4227;
    wire [7:0] _4228;
    wire [7:0] _222;
    reg [7:0] g_lim_0;
    wire [15:0] _899;
    wire [15:0] _224;
    wire [14:0] _3231;
    wire [15:0] _3232;
    wire [15:0] _4229;
    wire [15:0] _4230;
    wire [15:0] _4231;
    wire [15:0] _4233;
    wire [15:0] _225;
    reg [15:0] g_sr_0;
    wire [3:0] _4219;
    wire [3:0] _227;
    wire _4220;
    wire [3:0] _4221;
    wire [7:0] _4223;
    wire [5:0] _229;
    wire [7:0] _4217;
    wire [7:0] _4224;
    wire [15:0] _4225;
    wire _4226;
    wire _4254;
    wire [5:0] _4240;
    wire _4241;
    wire [9:0] _4236;
    wire _4238;
    wire _4234;
    wire _231;
    wire _4235;
    wire _4239;
    wire _4242;
    wire _4244;
    wire _4245;
    wire _4246;
    wire _4247;
    wire _4248;
    wire _4250;
    wire _4252;
    wire _232;
    reg g_len_cap_0;
    wire _4255;
    wire _4257;
    wire _233;
    reg g_len_known_0;
    wire [15:0] _900;
    wire [15:0] _4498;
    wire [15:0] _4499;
    wire [15:0] _4500;
    wire _4481;
    wire _4136;
    wire _4135;
    wire _4134;
    wire _4133;
    wire _4132;
    wire _4131;
    wire _4130;
    wire _4126;
    wire _4125;
    wire _4124;
    wire _4123;
    wire _4122;
    wire _4121;
    wire _4120;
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
    wire [7:0] _421;
    wire [7:0] _420;
    wire [7:0] _419;
    wire [7:0] _418;
    wire [3:0] _4271;
    wire [3:0] _234;
    reg [3:0] _417;
    reg [7:0] _434;
    wire _3918;
    wire _3919;
    wire _2110;
    wire _2111;
    wire [12:0] _2105;
    wire [11:0] _236;
    wire [12:0] _2104;
    wire [12:0] f_pkt_addr1;
    wire _2107;
    wire _2108;
    wire [11:0] _238;
    wire [11:0] _4284;
    wire [11:0] _4285;
    wire [11:0] _4282;
    wire _4280;
    wire [11:0] _4283;
    wire _2099;
    wire f_pkt_wr1;
    wire _4273;
    wire _4275;
    wire _4277;
    wire _239;
    reg f_pkt_wv1;
    wire _2081;
    wire _2101;
    wire _2076;
    wire f_pkt_push1;
    wire _2102;
    wire f_pkt_acc1;
    wire [11:0] _4286;
    wire [11:0] _4288;
    wire [11:0] _240;
    reg [11:0] _404;
    wire _2103;
    wire _2109;
    wire _2112;
    wire _3915;
    wire _3910;
    wire _1978;
    wire _4296;
    wire _4298;
    wire _241;
    reg _3904;
    wire _3900;
    wire _3901;
    wire _3905;
    wire _3906;
    wire _3911;
    wire _3916;
    wire f_pkt_tx_req1;
    wire _4261;
    wire _4322;
    wire [6:0] _399;
    wire _4302;
    wire [6:0] _243;
    wire _4300;
    wire _4303;
    wire [6:0] _4305;
    wire [6:0] _4306;
    wire [6:0] _244;
    reg [6:0] _401;
    wire [12:0] _2020;
    wire _2134;
    wire _2135;
    wire [12:0] _2129;
    wire [11:0] _246;
    wire [12:0] _2128;
    wire [12:0] f_pkt_addr0;
    wire _2131;
    wire _2132;
    wire [11:0] _248;
    wire [11:0] _4312;
    wire [11:0] _4309;
    wire _4307;
    wire [11:0] _4310;
    wire [11:0] _4313;
    wire [11:0] _4315;
    wire [11:0] _249;
    reg [11:0] _407;
    wire _2127;
    wire _2133;
    wire _2136;
    wire [1:0] _4318;
    wire [1:0] _4320;
    wire [1:0] _250;
    reg [1:0] _2097;
    wire _2123;
    wire f_pkt_wr0;
    wire _2121;
    wire _2125;
    wire _2116;
    wire f_pkt_push0;
    wire _2126;
    wire f_pkt_acc0;
    wire _4324;
    wire _4326;
    wire _251;
    reg f_pkt_wv0;
    wire _3895;
    wire _3896;
    wire _4258;
    wire _4259;
    wire _4260;
    wire f_pkt_g1;
    wire _4327;
    wire _4329;
    wire _4331;
    wire _252;
    reg _3914;
    wire [7:0] _4335;
    wire [7:0] _253;
    reg [7:0] _4334;
    wire [7:0] _254;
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
    wire _3418;
    wire _3419;
    reg [7:0] _3420;
    wire [4:0] _4337;
    wire [4:0] _4338;
    wire [4:0] _255;
    reg [4:0] _3410;
    wire _3412;
    wire _3413;
    wire [7:0] f_pkt_pd0;
    wire _4345;
    wire [7:0] _4346;
    wire [7:0] _4344;
    wire [7:0] _4347;
    wire [7:0] _256;
    reg [7:0] _4343;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _4383;
    wire [7:0] _4355;
    wire [7:0] _4353;
    wire [7:0] _4356;
    wire [7:0] _257;
    reg [7:0] _4352;
    wire [6:0] _4373;
    wire [7:0] _4374;
    wire [6:0] _4371;
    wire _4369;
    wire _4368;
    wire _4367;
    wire _4366;
    wire _4365;
    wire _4364;
    wire _4363;
    wire _4362;
    wire [2:0] _4360;
    wire [2:0] _4359;
    wire [2:0] _4358;
    wire [2:0] _4357;
    reg [2:0] _4361;
    reg _4370;
    wire [7:0] _4372;
    reg [7:0] _4375;
    wire [7:0] _4376;
    wire [7:0] _258;
    reg [7:0] _1311;
    wire _4354;
    wire _4380;
    wire _4348;
    wire _4349;
    wire _4378;
    wire [1:0] _1842;
    wire [1:0] _1841;
    wire [1:0] _1840;
    wire [1:0] _1839;
    reg [1:0] _1843;
    wire [1:0] _1845;
    wire _1847;
    wire _1848;
    reg f_eng_push;
    wire _1857;
    wire _1854;
    wire _1855;
    wire _1853;
    wire _1856;
    wire _1858;
    wire _4381;
    wire _259;
    reg _1000;
    wire [7:0] _4382;
    wire [7:0] _4384;
    wire [7:0] _4385;
    wire [7:0] _260;
    wire [7:0] _261;
    wire [7:0] _263;
    wire [7:0] _3400;
    reg [7:0] _3414;
    wire [4:0] _4391;
    wire _4388;
    wire _1959;
    wire _1960;
    wire _1961;
    wire _1962;
    wire _1943;
    wire _1944;
    wire _1945;
    wire _1946;
    wire _1963;
    wire _1928;
    wire [1:0] _1923;
    wire [1:0] _1921;
    wire [1:0] _1920;
    wire [1:0] _1919;
    wire [1:0] _1918;
    reg [1:0] _1922;
    wire [1:0] _1924;
    wire _1926;
    wire _1929;
    wire _4386;
    wire _4387;
    wire _264;
    wire _4389;
    wire [4:0] _4392;
    wire [4:0] _265;
    reg [4:0] _3399;
    reg [7:0] _3601;
    wire _4113;
    wire _4114;
    wire [7:0] _4115;
    wire _266;
    wire _1955;
    wire _1953;
    wire _1954;
    wire _1956;
    wire [7:0] _4117;
    wire [6:0] _3813;
    wire [7:0] _3814;
    wire [6:0] _3811;
    wire [7:0] _3812;
    wire [7:0] _3815;
    wire [7:0] _4397;
    wire [7:0] _4398;
    wire [7:0] _4399;
    wire [7:0] _4400;
    wire [7:0] _4393;
    wire [7:0] _4394;
    wire [7:0] _4395;
    wire [7:0] _4396;
    wire [7:0] _4401;
    wire [7:0] _267;
    reg [7:0] g_byte;
    wire [7:0] _4118;
    wire _4119;
    wire [7:0] _4127;
    wire _269;
    wire [7:0] _4128;
    wire _4129;
    wire [2:0] _4409;
    wire [2:0] _4410;
    wire [2:0] _4411;
    wire [2:0] _4412;
    wire [2:0] _4413;
    wire [2:0] _4403;
    wire [2:0] _4404;
    wire [2:0] _4405;
    wire [2:0] _4406;
    wire [2:0] _4407;
    wire [2:0] _4414;
    wire [2:0] _4416;
    wire [2:0] _270;
    reg [2:0] g_bitpos;
    reg _4137;
    wire _272;
    wire [31:0] _274;
    wire [30:0] _4469;
    wire [31:0] _4471;
    wire _4462;
    wire _4463;
    wire [31:0] _4465;
    wire [30:0] _4459;
    wire [31:0] _4461;
    wire [31:0] _4466;
    wire [5:0] _276;
    wire [5:0] _4455;
    wire _4456;
    wire _4457;
    wire [9:0] _4450;
    wire _4452;
    wire _4453;
    wire _278;
    wire _4449;
    wire _4454;
    wire _4458;
    wire [31:0] _4467;
    wire [31:0] _4468;
    wire [5:0] _280;
    wire [5:0] _4426;
    wire [5:0] _4427;
    wire [5:0] _4428;
    wire [5:0] _4429;
    wire [5:0] _4420;
    wire [5:0] _4421;
    wire [5:0] _4422;
    wire [5:0] _4423;
    wire [5:0] _4424;
    wire [5:0] _4430;
    wire [5:0] _4431;
    wire [5:0] _4433;
    wire [5:0] _281;
    reg [5:0] g_left;
    wire _941;
    wire _942;
    wire _3251;
    wire _3250;
    wire _3252;
    wire _3253;
    wire [31:0] _4472;
    wire _887;
    wire [31:0] _4473;
    wire [31:0] _4474;
    wire [31:0] _283;
    wire _4440;
    wire _4441;
    wire [31:0] _4443;
    wire [30:0] _4437;
    wire [31:0] _4439;
    wire [31:0] _4444;
    wire [30:0] _4434;
    wire [31:0] _4436;
    wire [31:0] _4445;
    wire [31:0] _4446;
    wire [31:0] _4447;
    wire [31:0] _4448;
    wire [31:0] _4475;
    wire [31:0] _4476;
    wire [31:0] _4478;
    wire [31:0] _284;
    reg [31:0] g_crc;
    wire _3257;
    wire _3258;
    wire _4138;
    wire _4139;
    wire _4479;
    wire _4480;
    wire _4482;
    wire _4484;
    wire _285;
    reg g_last;
    wire _738;
    wire _735;
    wire _739;
    wire _4486;
    wire _4487;
    wire _4488;
    wire _4490;
    wire _286;
    reg g_prev;
    wire _732;
    wire _729;
    wire _733;
    wire _740;
    wire _741;
    wire _742;
    wire [15:0] _4501;
    wire [15:0] _4492;
    wire [15:0] _4493;
    wire [15:0] _4494;
    wire [15:0] _4495;
    wire [15:0] _4496;
    wire [15:0] _4502;
    wire [15:0] _4504;
    wire [15:0] _287;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _936;
    wire _943;
    wire [2:0] _4521;
    wire [2:0] _4522;
    wire [2:0] _4540;
    wire [2:0] _4542;
    wire [2:0] _288;
    reg [2:0] g_run;
    wire _726;
    wire [1:0] _290;
    wire _721;
    wire _722;
    wire _727;
    wire _1947;
    wire _1948;
    wire _1951;
    wire _693;
    wire _694;
    reg _690;
    wire _691;
    wire _683;
    wire _682;
    wire _681;
    wire _680;
    wire _679;
    wire _678;
    wire _677;
    wire _676;
    wire [2:0] _292;
    reg _684;
    reg _687;
    wire _692;
    wire _294;
    wire _695;
    wire [15:0] _296;
    wire [14:0] _666;
    wire [15:0] _667;
    reg [15:0] _670;
    wire _931;
    wire _929;
    wire _932;
    wire _933;
    wire _934;
    wire _926;
    wire _925;
    wire _927;
    wire _935;
    wire _1952;
    wire _1958;
    wire _4543;
    wire _4544;
    wire _4545;
    wire _4549;
    wire _4279;
    wire _4551;
    wire _4292;
    wire _4290;
    wire _4293;
    wire _4294;
    wire _4553;
    wire _297;
    reg _3909;
    wire _4555;
    wire _298;
    wire _921;
    wire _300;
    wire _922;
    wire _923;
    wire _924;
    wire _4167;
    wire _751;
    wire _4166;
    wire _4168;
    wire _4169;
    wire _4171;
    wire [15:0] _4565;
    wire [15:0] _4567;
    wire [15:0] _301;
    reg [15:0] _635;
    wire _642;
    wire _643;
    wire _632;
    wire _644;
    wire _661;
    wire _663;
    wire _672;
    wire _628;
    wire _629;
    wire _626;
    wire _630;
    wire _623;
    reg _620;
    wire _613;
    wire _612;
    wire _611;
    wire _610;
    wire _609;
    wire _608;
    wire _607;
    wire _606;
    wire [2:0] _303;
    reg _614;
    reg _617;
    wire _621;
    wire _622;
    wire _624;
    wire _631;
    wire _675;
    wire _696;
    wire [1:0] _305;
    wire _704;
    wire _705;
    wire _307;
    wire _701;
    wire _309;
    wire _311;
    wire _698;
    wire _699;
    wire _700;
    wire _702;
    wire _706;
    wire _707;
    wire _712;
    wire [1:0] _4577;
    wire [1:0] _4629;
    wire _919;
    wire [1:0] _4631;
    wire _4418;
    wire [1:0] _4638;
    wire _599;
    wire [1:0] _4645;
    wire _596;
    wire _597;
    wire [1:0] _4647;
    wire [1:0] _312;
    reg [1:0] g_mode;
    wire _604;
    wire _605;
    wire _697;
    wire _888;
    wire _902;
    wire _911;
    wire _917;
    wire _961;
    wire _964;
    wire _4339;
    wire _4340;
    wire _4649;
    wire _4652;
    wire _313;
    reg _886;
    wire _967;
    wire _966;
    wire _968;
    wire _850;
    wire _851;
    wire _844;
    wire [2:0] _838;
    wire _833;
    wire g_tx_bit_0;
    wire _834;
    wire _835;
    wire _836;
    wire [2:0] _839;
    wire _841;
    wire _842;
    wire _808;
    wire _843;
    wire _845;
    reg _848;
    wire _804;
    wire _805;
    wire _849;
    wire _852;
    wire _3383;
    wire _315;
    wire _3384;
    wire _316;
    wire _3405;
    wire _3407;
    wire _4653;
    wire [5:0] _4659;
    reg [5:0] _4662;
    wire [5:0] _317;
    wire _1314;
    wire _1937;
    wire _1938;
    wire _1940;
    wire [7:0] _3950;
    wire [6:0] _3826;
    wire [7:0] _3827;
    wire [6:0] _3824;
    wire [7:0] _3825;
    wire [7:0] _3828;
    wire [7:0] _4667;
    wire [7:0] _4668;
    wire [7:0] _4669;
    wire [7:0] _4670;
    wire [7:0] _4663;
    wire [7:0] _4664;
    wire [7:0] _4665;
    wire [7:0] _4666;
    wire [7:0] _4671;
    wire [7:0] _318;
    reg [7:0] g_byte_0;
    wire [7:0] _3951;
    wire _3952;
    wire [7:0] _3960;
    wire _320;
    wire [7:0] _3961;
    wire _3962;
    wire [2:0] _4679;
    wire [5:0] _322;
    wire [5:0] _795;
    wire _796;
    wire _797;
    wire [9:0] _791;
    wire _793;
    wire _794;
    wire _798;
    wire _799;
    wire [2:0] _4680;
    wire [2:0] _4681;
    wire [2:0] _4682;
    wire [2:0] _4683;
    wire [2:0] _4673;
    wire [2:0] _4674;
    wire [2:0] _4675;
    wire [2:0] _4676;
    wire [2:0] _4677;
    wire [2:0] _4684;
    wire [2:0] _4686;
    wire [2:0] _323;
    reg [2:0] g_bitpos_0;
    reg _3970;
    wire _325;
    wire [31:0] _327;
    wire [30:0] _4739;
    wire [31:0] _4741;
    wire _4732;
    wire _4733;
    wire [31:0] _4735;
    wire [30:0] _4729;
    wire [31:0] _4731;
    wire [31:0] _4736;
    wire [5:0] _329;
    wire [5:0] _4725;
    wire _4726;
    wire _4727;
    wire [9:0] _4720;
    wire _4722;
    wire _4723;
    wire _331;
    wire _4719;
    wire _4724;
    wire _4728;
    wire [31:0] _4737;
    wire _776;
    wire _790;
    wire [31:0] _4738;
    wire [5:0] _333;
    wire [5:0] _4696;
    wire [5:0] _4697;
    wire [5:0] _4698;
    wire [5:0] _4699;
    wire [5:0] _4690;
    wire [5:0] _4691;
    wire [5:0] _4692;
    wire [5:0] _4693;
    wire [5:0] _4694;
    wire [5:0] _4700;
    wire [5:0] _4701;
    wire [5:0] _4703;
    wire [5:0] _334;
    reg [5:0] g_left_0;
    wire _829;
    wire _830;
    wire _3327;
    wire _3326;
    wire _3328;
    wire _3329;
    wire [31:0] _4742;
    wire _775;
    wire [31:0] _4743;
    wire [31:0] _4744;
    wire [31:0] _336;
    wire _4710;
    wire _4711;
    wire [31:0] _4713;
    wire [30:0] _4707;
    wire [31:0] _4709;
    wire [31:0] _4714;
    wire [30:0] _4704;
    wire [31:0] _4706;
    wire [31:0] _4715;
    wire [31:0] _4716;
    wire [31:0] _4717;
    wire [31:0] _4718;
    wire [31:0] _4745;
    wire [31:0] _4746;
    wire [31:0] _4748;
    wire [31:0] _337;
    reg [31:0] g_crc_0;
    wire _3333;
    wire _3334;
    wire _3971;
    wire _3972;
    wire _4749;
    wire _4750;
    wire _4752;
    wire _4754;
    wire _338;
    reg g_last_0;
    wire _583;
    wire _579;
    wire _584;
    wire _4756;
    wire _4757;
    wire _4758;
    wire _4760;
    wire _339;
    reg g_prev_0;
    wire _576;
    wire _573;
    wire _577;
    wire _585;
    wire _586;
    wire _587;
    wire [15:0] _4771;
    wire [15:0] _4762;
    wire [15:0] _4763;
    wire [15:0] _4764;
    wire [15:0] _4765;
    wire [15:0] _4766;
    wire [15:0] _4772;
    wire [15:0] _4774;
    wire [15:0] _340;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _824;
    wire _831;
    wire [2:0] _4791;
    wire [2:0] _4792;
    wire [2:0] _4810;
    wire [2:0] _4812;
    wire [2:0] _341;
    reg [2:0] g_run_0;
    wire _570;
    wire [1:0] _343;
    wire _565;
    wire _566;
    wire _571;
    wire _1931;
    wire _1932;
    wire _1935;
    wire _537;
    wire _538;
    reg _534;
    wire _535;
    wire _527;
    wire _526;
    wire _525;
    wire _524;
    wire _523;
    wire _522;
    wire _521;
    wire _520;
    wire [2:0] _345;
    reg _528;
    reg _531;
    wire _536;
    wire _347;
    wire _539;
    wire [15:0] _349;
    wire [14:0] _510;
    wire [15:0] _511;
    reg [15:0] _514;
    wire _819;
    wire _817;
    wire _820;
    wire _821;
    wire _822;
    wire _814;
    wire _813;
    wire _815;
    wire _823;
    wire _1936;
    wire _1942;
    wire _4813;
    wire _4814;
    wire _4815;
    wire _4819;
    wire _4821;
    wire _4823;
    wire _350;
    reg _3886;
    wire _4825;
    wire _351;
    wire _809;
    wire _810;
    wire _811;
    wire _812;
    wire _4000;
    wire _763;
    wire _3999;
    wire _4001;
    wire _4002;
    wire _4004;
    wire [15:0] _4835;
    wire [15:0] _4837;
    wire [15:0] _352;
    reg [15:0] _479;
    wire _486;
    wire _487;
    wire _476;
    wire _488;
    wire _505;
    wire _507;
    wire _516;
    wire [1:0] _354;
    wire _472;
    wire _473;
    wire _474;
    wire _467;
    reg _464;
    wire _457;
    wire _456;
    wire _455;
    wire _454;
    wire _453;
    wire _452;
    wire _451;
    wire _450;
    wire [2:0] _356;
    reg _458;
    reg _461;
    wire _465;
    wire _466;
    wire _468;
    wire _475;
    wire _519;
    wire _358;
    wire _540;
    wire _445;
    wire _446;
    wire _541;
    wire [1:0] _4899;
    wire _807;
    wire [1:0] _4901;
    wire _4688;
    wire [1:0] _4908;
    wire _440;
    wire [1:0] _4915;
    wire _437;
    wire _438;
    wire [1:0] _4917;
    wire [1:0] _359;
    reg [1:0] g_mode_0;
    wire _470;
    wire _1979;
    wire _4098;
    wire _4923;
    wire _4094;
    wire [2:0] _2973;
    wire [2:0] _2972;
    wire [2:0] _2971;
    wire [2:0] _2970;
    reg [2:0] _2974;
    wire [111:0] _1397;
    wire _2966;
    wire [111:0] _1391;
    wire _2965;
    wire _2964;
    wire _2963;
    reg _2967;
    wire _4918;
    wire _4919;
    wire [2:0] _4921;
    wire [2:0] _360;
    wire _4092;
    wire _4095;
    wire _4096;
    wire _4925;
    wire _361;
    reg _3881;
    wire _363;
    wire _3877;
    wire _365;
    wire _3878;
    wire _3882;
    wire _3883;
    wire _3888;
    wire _3893;
    wire f_pkt_tx_req0;
    wire _4099;
    wire _3875;
    wire _2088;
    wire _2092;
    wire _3874;
    wire _3876;
    wire f_pkt_g0;
    wire _4926;
    wire _4928;
    wire _4930;
    wire _367;
    wire f_spec_we;
    wire _4932;
    wire _368;
    reg _2084;
    wire f_rmw_go;
    wire [11:0] _4270;
    wire [7:0] _4933;
    wire _2090;
    wire _370;
    wire _2089;
    wire f_store_we;
    wire [7:0] _4934;
    wire [7:0] _4936;
    wire _2086;
    wire f_fetch_rd;
    wire [7:0] _4939;
    wire [127:0] _5025;
    reg [127:0] _5032;
    wire [127:0] _371;
    wire _1071;
    wire _1072;
    wire [127:0] _1073;
    wire [511:0] _1086;
    wire [111:0] _1434;
    wire [15:0] _1435;
    wire [16:0] _1436;
    wire [16:0] _1478;
    reg [16:0] _1481;
    wire gnd;
    wire [16:0] _1433;
    wire _1482;
    wire _1483;
    wire _1487;
    wire _1496;
    wire [15:0] _5060;
    wire _5056;
    wire _5057;
    wire _5058;
    wire [15:0] _5061;
    wire _5040;
    wire _5041;
    wire [15:0] _5063;
    wire [15:0] _5065;
    wire [15:0] _372;
    reg [15:0] _1065;
    wire [15:0] _5077;
    wire _5073;
    wire _5074;
    wire [8:0] _5052;
    wire _5053;
    wire [5:0] _5050;
    wire [5:0] _5049;
    wire _5051;
    wire [8:0] _5044;
    wire [8:0] _5066;
    wire [8:0] _5067;
    wire [8:0] _5069;
    wire [8:0] _373;
    reg [8:0] _5045;
    wire [2:0] _5046;
    wire _5048;
    wire [1:0] _5042;
    reg _5054;
    wire _5075;
    wire [15:0] _5078;
    wire _5070;
    wire _5071;
    wire [15:0] _5080;
    wire [15:0] _5082;
    wire [15:0] _374;
    reg [15:0] _1062;
    wire [1:0] _1429;
    reg [15:0] _1430;
    wire _1432;
    wire _1500;
    reg [7:0] _1047;
    wire [7:0] f_chg_now;
    wire _5084;
    wire [7:0] _5086;
    wire _5083;
    wire [7:0] _5087;
    wire [7:0] _5089;
    wire [7:0] _375;
    reg [7:0] _1044;
    wire [7:0] f_changed_all;
    wire [7:0] _1423;
    wire _1425;
    wire _1426;
    wire [7:0] f_chgmask1;
    wire _1422;
    wire _1427;
    wire [7:0] _1416;
    wire [7:0] _1414;
    wire vdd;
    wire _377;
    wire _379;
    wire [7:0] _381;
    reg [7:0] _449;
    reg [7:0] _1031;
    wire [7:0] _1415;
    wire [7:0] _1417;
    wire _1419;
    wire [111:0] _1385;
    wire f_valid1;
    wire _1420;
    wire _1428;
    wire _1501;
    wire _1506;
    wire _1545;
    wire _1546;
    wire _1550;
    wire f_fire1;
    wire [1:0] _1836;
    wire [1:0] f_winner;
    reg [2:0] _5037;
    wire [2:0] _5039;
    wire _5090;
    wire _1010;
    wire f_in_fetch;
    wire _1011;
    wire _1831;
    wire _5091;
    wire [15:0] _5100;
    wire [15:0] _5102;
    wire [15:0] _382;
    reg [15:0] _1059;
    wire [1:0] _2175;
    reg [15:0] _2176;
    wire [15:0] _2174;
    wire _2177;
    wire [63:0] _1380;
    wire _2172;
    wire _2170;
    wire _2171;
    wire _2173;
    wire _2178;
    wire _2183;
    wire _2191;
    wire f_viol_now;
    wire [2:0] _5108;
    wire [2:0] _5111;
    wire _5104;
    wire [2:0] _5112;
    wire _5103;
    wire [2:0] _5115;
    wire [2:0] _5117;
    wire [2:0] _383;
    reg [2:0] f_beat;
    wire _5120;
    wire [127:0] _5121;
    wire _5118;
    wire [127:0] _5122;
    wire [127:0] _384;
    reg [127:0] _1016;
    wire [511:0] _1026;
    wire [111:0] _1027;
    wire f_valid0;
    wire _1038;
    wire _1055;
    wire _1298;
    wire _1325;
    wire _1369;
    wire f_in_eval;
    wire _1370;
    wire _1379;
    wire f_fire0;
    wire _1552;
    wire _1691;
    wire _1830;
    wire [1:0] _5141;
    wire _5126;
    wire [1:0] _5128;
    wire _5124;
    wire [1:0] _5142;
    wire _5123;
    wire [1:0] _5145;
    wire _386;
    wire [1:0] _5147;
    wire [1:0] _5149;
    wire [1:0] _387;
    reg [1:0] _1003;
    wire _1983;
    wire _389;
    wire _3080;
    wire _3082;
    wire _5151;
    wire _5161;
    wire _390;
    reg f_sweeping;
    wire _5174;
    wire _391;
    reg f_image_valid;
    wire _393;
    wire _2060;
    wire _2061;
    wire [7:0] _5198;
    wire [7:0] _394;
    reg [7:0] f_pout;
    wire _3005;
    wire [23:0] _396;
    wire [2:0] _3001;
    reg _3012;
    wire [7:0] _3076;
    wire [7:0] _5200;
    assign _408 = { _404,
                    _407 };
    assign _413 = 8'b00000000;
    assign _435 = _411 ? _434 : _414;
    assign _3 = _435;
    always @(posedge _379) begin
        if (_377)
            _414 <= _413;
        else
            _414 <= _3;
    end
    assign _558 = 3'b000;
    assign _588 = 3'b001;
    assign _589 = _587 ? _588 : _563;
    assign _561 = 3'b100;
    assign _560 = 3'b010;
    assign _562 = f_lane0_out ? _561 : _560;
    assign _563 = _556 ? _562 : _559;
    assign _590 = _541 ? _589 : _563;
    assign _592 = _440 ? _558 : _590;
    assign _594 = _438 ? _558 : _592;
    assign _6 = _594;
    always @(posedge _379) begin
        if (_377)
            _559 <= _558;
        else
            _559 <= _6;
    end
    assign _773 = { _763,
                    _766,
                    _769,
                    _772,
                    gnd,
                    _559 };
    assign _744 = _742 ? _588 : _719;
    assign _718 = f_lane1_out ? _561 : _560;
    assign _719 = _712 ? _718 : _715;
    assign _745 = _697 ? _744 : _719;
    assign _747 = _599 ? _558 : _745;
    assign _749 = _597 ? _558 : _747;
    assign _7 = _749;
    always @(posedge _379) begin
        if (_377)
            _715 <= _558;
        else
            _715 <= _7;
    end
    assign _761 = { _751,
                    _754,
                    _757,
                    _760,
                    gnd,
                    _715 };
    assign _774 = { _761,
                    _773 };
    assign _879 = 8'b00000001;
    assign _880 = _874 + _879;
    assign _875 = 8'b11111111;
    assign _876 = _874 == _875;
    assign _877 = ~ _876;
    assign _868 = ~ _805;
    assign _865 = _839 == _558;
    assign _866 = ~ _865;
    assign _862 = _445 | _763;
    assign _859 = ~ _807;
    assign _860 = _438 & _859;
    assign _861 = _860 & _363;
    assign _863 = _861 & _862;
    assign _867 = _863 & _866;
    assign _869 = _867 & _868;
    assign _858 = _852 & _857;
    assign _870 = _858 | _869;
    assign _871 = _870 | _37;
    assign _878 = _871 & _877;
    assign _881 = _878 ? _880 : _874;
    assign _883 = _14 ? _413 : _881;
    assign _9 = _883;
    always @(posedge _379) begin
        if (_377)
            _874 <= _413;
        else
            _874 <= _9;
    end
    assign _994 = _988 + _879;
    assign _990 = _988 == _875;
    assign _991 = ~ _990;
    assign _982 = ~ _917;
    assign _979 = _951 == _558;
    assign _980 = ~ _979;
    assign _976 = _604 | _751;
    assign _973 = ~ _919;
    assign _974 = _597 & _973;
    assign _975 = _974 & _311;
    assign _977 = _975 & _976;
    assign _981 = _977 & _980;
    assign _983 = _981 & _982;
    assign _857 = _315 ? _856 : _854;
    assign _971 = _968 & _857;
    assign _972 = _970 | _971;
    assign _984 = _972 | _983;
    assign _985 = _984 | _36;
    assign _992 = _985 & _991;
    assign _995 = _992 ? _994 : _988;
    assign _997 = _14 ? _413 : _995;
    assign _10 = _997;
    always @(posedge _379) begin
        if (_377)
            _988 <= _413;
        else
            _988 <= _10;
    end
    assign _1871 = _1865 + _879;
    assign _1867 = _1865 == _875;
    assign _1868 = ~ _1867;
    assign _1861 = _1858 & _854;
    assign _1862 = _1860 | _1861;
    assign _1869 = _1862 & _1868;
    assign _1872 = _1869 ? _1871 : _1865;
    assign _1874 = _14 ? _413 : _1872;
    assign _11 = _1874;
    always @(posedge _379) begin
        if (_377)
            _1865 <= _413;
        else
            _1865 <= _11;
    end
    assign _1886 = _1880 + _879;
    assign _1882 = _1880 == _875;
    assign _1883 = ~ _1882;
    assign _1884 = _1877 & _1883;
    assign _1887 = _1884 ? _1886 : _1880;
    assign _1889 = _14 ? _413 : _1887;
    assign _12 = _1889;
    always @(posedge _379) begin
        if (_377)
            _1880 <= _413;
        else
            _1880 <= _12;
    end
    assign _1913 = _1907 + _879;
    assign _1909 = _1907 == _875;
    assign _1910 = ~ _1909;
    assign _1911 = _1904 & _1910;
    assign _1914 = _1911 ? _1913 : _1907;
    assign _14 = host_drop_clear;
    assign _1916 = _14 ? _413 : _1914;
    assign _15 = _1916;
    always @(posedge _379) begin
        if (_377)
            _1907 <= _413;
        else
            _1907 <= _15;
    end
    assign _1917 = { _1907,
                     _1880,
                     _1865,
                     _988,
                     _874 };
    assign _1966 = 1'b0;
    assign _1968 = 1'b1;
    assign _1930 = _1831 & _1929;
    assign _1964 = _1930 & _1963;
    assign _1969 = _1964 ? _1968 : _1967;
    assign _1971 = _29 ? _1966 : _1969;
    assign _17 = _1971;
    always @(posedge _379) begin
        if (_377)
            _1967 <= _1966;
        else
            _1967 <= _17;
    end
    assign _1980 = { _1978,
                     _1979 };
    assign _2053 = _2049 ? _2041 : _2052;
    assign _2055 = _29 ? _558 : _2053;
    assign _22 = _2055;
    always @(posedge _379) begin
        if (_377)
            _2052 <= _558;
        else
            _2052 <= _22;
    end
    assign _2048 = ~ _2047;
    assign _2038 = _1985 ? _588 : _560;
    assign _2034 = 3'b011;
    assign _2035 = _2001 ? _2034 : _561;
    assign _2039 = _1996 ? _2038 : _2035;
    assign _2030 = 3'b101;
    assign _2029 = 3'b110;
    assign _2031 = _2015 ? _2030 : _2029;
    assign _2028 = 3'b111;
    assign _2032 = _2017 ? _2031 : _2028;
    assign _2040 = _2011 ? _2039 : _2032;
    assign _2016 = _213 & _315;
    assign _2012 = _370 | _54;
    assign _2013 = _2012 | _27;
    assign _2014 = _2013 | _186;
    assign _2015 = f_sweeping & _2014;
    assign _2017 = _2015 | _2016;
    assign _2025 = _2017 | _2024;
    assign _2007 = f_image_valid & _2006;
    assign _2008 = ~ _2007;
    assign _2009 = _393 & _2008;
    assign _1999 = _25[1:1];
    assign _2000 = _1999 & _1978;
    assign _25 = host_lane_we;
    assign _1997 = _25[0:0];
    assign _1998 = _1997 & _1979;
    assign _2001 = _1998 | _2000;
    assign _2010 = _2001 | _2009;
    assign _1993 = _1893 | _1992;
    assign _1989 = _54 & _1983;
    assign _1994 = _1989 & _1993;
    assign _1987 = ~ _1983;
    assign _27 = host_cov_re;
    assign _1986 = _54 | _27;
    assign _1988 = _1986 & _1987;
    assign _1995 = _1988 | _1994;
    assign _1984 = ~ _1983;
    assign _1981 = _370 | _367;
    assign _1985 = _1981 & _1984;
    assign _1996 = _1985 | _1995;
    assign _2011 = _1996 | _2010;
    assign _2026 = _2011 | _2025;
    assign _2041 = _2026 ? _2040 : _558;
    assign _2043 = _2041 == _558;
    assign _2044 = ~ _2043;
    assign _2049 = _2044 & _2048;
    assign _2057 = _2049 ? _1968 : _2047;
    assign _29 = host_err_clear;
    assign _2059 = _29 ? _1966 : _2057;
    assign _30 = _2059;
    always @(posedge _379) begin
        if (_377)
            _2047 <= _1966;
        else
            _2047 <= _30;
    end
    assign _1902 = _1898 == _1901;
    assign _1903 = ~ _1902;
    assign _1894 = _1890 & _1893;
    assign _1904 = _1894 & _1903;
    assign _2066 = _1904 ? _1968 : _2064;
    assign _2068 = _2061 ? _1966 : _2066;
    assign _32 = _2068;
    always @(posedge _379) begin
        if (_377)
            _2064 <= _1966;
        else
            _2064 <= _32;
    end
    assign _1877 = _85 & _1876;
    assign _2073 = _1877 ? _1968 : _2071;
    assign _2075 = _2061 ? _1966 : _2073;
    assign _34 = _2075;
    always @(posedge _379) begin
        if (_377)
            _2071 <= _1966;
        else
            _2071 <= _34;
    end
    assign _2114 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _2114;
    assign _36 = f_pkt_drop1;
    assign _2138 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _2138;
    assign _37 = f_pkt_drop0;
    assign _2145 = _37 | _36;
    assign _2143 = _316 & _856;
    assign _1859 = ~ _1858;
    assign _1852 = _1000 & f_eng_push;
    assign _1860 = _1852 & _1859;
    assign _969 = ~ _968;
    assign _965 = _886 & _964;
    assign _970 = _965 & _969;
    assign _2140 = _970 | _1860;
    assign _38 = _2140;
    assign _2141 = f_rx_push & _854;
    assign _2142 = _2141 | _38;
    assign _2144 = _2142 | _2143;
    assign _2146 = _2144 | _2145;
    assign _2151 = _2146 ? _1968 : _2149;
    assign _2153 = _2061 ? _1966 : _2151;
    assign _39 = _2153;
    always @(posedge _379) begin
        if (_377)
            _2149 <= _1966;
        else
            _2149 <= _39;
    end
    assign _2157 = _1380[61:61];
    assign _2158 = _1011 & _2157;
    assign _2163 = _2158 ? _1968 : _2161;
    assign _43 = host_irq_ack;
    assign _2165 = _43 ? _1966 : _2163;
    assign _2167 = _2061 ? _1966 : _2165;
    assign _44 = _2167;
    always @(posedge _379) begin
        if (_377)
            _2161 <= _1966;
        else
            _2161 <= _44;
    end
    assign _2196 = f_policy == _2195;
    assign _2198 = _2196 ? _1968 : _2156;
    assign _2194 = f_policy == _2923;
    assign _2200 = _2194 ? _1968 : _2198;
    assign _2201 = f_viol_now ? _2200 : _2156;
    assign _2202 = _1830 ? _2156 : _2201;
    assign _2169 = _1003 == _2280;
    assign _2203 = _2169 ? _2202 : _2156;
    assign _2205 = _2061 ? _1966 : _2203;
    assign _45 = _2205;
    always @(posedge _379) begin
        if (_377)
            _2156 <= _1966;
        else
            _2156 <= _45;
    end
    assign _2220 = ~ _2219;
    assign _47 = host_tx_wm;
    assign _2213 = { gnd,
                     _47 };
    assign _2214 = _2213 < _317;
    assign _2215 = ~ _2214;
    assign _49 = host_tx_wm_en;
    assign _2216 = _49 & _2215;
    assign _2208 = 5'b00001;
    assign _2206 = 5'b00000;
    assign _51 = host_rx_wm;
    assign _2207 = _51 == _2206;
    assign _2209 = _2207 ? _2208 : _51;
    assign _2210 = { gnd,
                     _2209 };
    assign _2211 = _145 < _2210;
    assign _2212 = ~ _2211;
    assign _2217 = _2212 | _2216;
    assign _2221 = _2217 | _2220;
    assign _2222 = _2221 | _2156;
    assign _2223 = _2222 | _2161;
    assign _2325 = ~ f_host_cov_we;
    assign _2324 = ~ _1992;
    assign _2326 = _2324 & _2325;
    assign _2323 = 32'b00000000000000000000000000000000;
    assign _2317 = ~ f_sweeping;
    assign _2315 = ~ _1893;
    assign _2313 = ~ _1992;
    assign _54 = host_cov_we;
    assign _2312 = _54 & _1983;
    assign _2314 = _2312 & _2313;
    assign _2316 = _2314 & _2315;
    assign f_host_cov_we = _2316 & _2317;
    assign _2319 = _1992 | f_host_cov_we;
    assign _2306 = _71[11:0];
    assign _2303 = _2296 < _2293;
    assign _2304 = _2278 & _2303;
    assign _2305 = _2304 ? _2293 : _2296;
    assign _2307 = _2305 < _2306;
    assign _2308 = _2307 ? _2306 : _2305;
    assign _2309 = _2289 ? _2305 : _2308;
    assign _2295 = 12'b000000000000;
    assign _2256 = 12'b111111111111;
    assign _2253 = _2251[11:0];
    assign _2250 = 13'b0000000000000;
    assign _2247 = 10'b0000000000;
    assign _2248 = { _2247,
                     _2244 };
    assign _2249 = _2240 - _2248;
    always @* begin
        case (f_winner)
        0:
            _2224 <= _1339;
        1:
            _2224 <= _1515;
        2:
            _2224 <= _1654;
        default:
            _2224 <= _1793;
        endcase
    end
    assign _55 = _2224;
    always @(posedge _379) begin
        if (_377)
            _2244 <= _558;
        else
            _2244 <= _55;
    end
    assign _2245 = { _2247,
                     _2244 };
    assign _2230 = 13'b1111111111111;
    assign _2229 = _2227[12:0];
    assign _2225 = 16'b0001111111111111;
    assign _2228 = _2225 < _2227;
    assign _2231 = _2228 ? _2230 : _2229;
    assign _56 = _2231;
    always @(posedge _379) begin
        if (_377)
            _2240 <= _2250;
        else
            _2240 <= _56;
    end
    assign _2246 = _2240 < _2245;
    assign _2251 = _2246 ? _2250 : _2249;
    assign _2237 = 13'b0111111111111;
    assign _2252 = _2237 < _2251;
    assign _2255 = _2252 ? _2256 : _2253;
    assign _2232 = 16'b1111111111111111;
    assign _2233 = _2227 == _2232;
    assign _57 = _2233;
    always @(posedge _379) begin
        if (_377)
            _2236 <= _1966;
        else
            _2236 <= _57;
    end
    assign _2257 = _2236 ? _2256 : _2255;
    assign _58 = _2257;
    always @(posedge _379) begin
        if (_377)
            _2296 <= _2295;
        else
            _2296 <= _58;
    end
    assign _2260 = _2227[11:0];
    always @* begin
        case (f_winner)
        0:
            _2226 <= _1056;
        1:
            _2226 <= _1429;
        2:
            _2226 <= _1568;
        default:
            _2226 <= _1707;
        endcase
    end
    always @* begin
        case (_2226)
        0:
            _2227 <= _1059;
        1:
            _2227 <= _1062;
        2:
            _2227 <= _1065;
        default:
            _2227 <= _1065;
        endcase
    end
    assign _2258 = 16'b0000111111111111;
    assign _2259 = _2258 < _2227;
    assign _2262 = _2259 ? _2256 : _2260;
    assign _59 = _2262;
    always @(posedge _379) begin
        if (_377)
            _2293 <= _2295;
        else
            _2293 <= _59;
    end
    assign _2297 = _2293 < _2296;
    assign _2298 = _2278 & _2297;
    assign _2299 = _2298 ? _2293 : _2296;
    assign _2290 = _71[23:12];
    assign _2300 = _2290 < _2299;
    assign _2301 = _2300 ? _2290 : _2299;
    assign _2289 = _2273 == _413;
    assign _2302 = _2289 ? _2299 : _2301;
    assign _2285 = _2283[7:0];
    assign _2280 = 2'b10;
    assign _2279 = 2'b01;
    assign _2264 = _1898 == _1901;
    assign _2263 = _1890 & _1893;
    assign _2265 = _2263 & _2264;
    assign _60 = _2265;
    always @(posedge _379) begin
        if (_377)
            _2278 <= _1966;
        else
            _2278 <= _60;
    end
    assign _2281 = _2278 ? _2280 : _2279;
    assign _2275 = 7'b0000000;
    assign _2282 = { _2275,
                     _2281 };
    assign _2273 = _71[31:24];
    assign _2274 = { gnd,
                     _2273 };
    assign _2283 = _2274 + _2282;
    assign _2284 = _2283[8:8];
    assign _2287 = _2284 ? _875 : _2285;
    assign _2310 = { _2287,
                     _2302,
                     _2309 };
    assign _62 = host_cov_wdata;
    assign _2311 = _1992 ? _2310 : _62;
    always @(posedge _379) begin
        if (_2319)
            _2320[_2272] <= _2311;
    end
    assign _63 = _1901;
    always @(posedge _379) begin
        if (_377)
            _2271 <= _413;
        else
            _2271 <= _63;
    end
    assign _1898 = { _1897,
                     f_winner };
    assign _64 = _1898;
    always @(posedge _379) begin
        if (_377)
            _1901 <= _413;
        else
            _1901 <= _64;
    end
    assign _66 = host_cov_addr;
    assign _2268 = _1893 ? _1901 : _66;
    assign _2266 = ~ _1893;
    assign _68 = host_cover_en;
    assign _1890 = _1830 & _68;
    assign _2267 = _1890 & _2266;
    assign _69 = _2267;
    always @(posedge _379) begin
        if (_377)
            _1893 <= _1966;
        else
            _1893 <= _69;
    end
    assign _70 = _1893;
    always @(posedge _379) begin
        if (_377)
            _1992 <= _1966;
        else
            _1992 <= _70;
    end
    assign _2272 = _1992 ? _2271 : _2268;
    assign _2321 = _2320[_2272];
    always @(posedge _379) begin
        if (_2326)
            _2327 <= _2321;
    end
    assign _71 = _2327;
    assign _2328 = ~ f_sweeping;
    assign _2329 = _1983 & _2328;
    assign _2331 = _2329 ? _71 : _2323;
    assign _2705 = _2336 == _2028;
    assign _2706 = _2333 & _2705;
    assign _2703 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _379) begin
        if (_377)
            _2707 <= _2703;
        else
            if (_2706)
                _2707 <= _84;
    end
    assign _2699 = _2336 == _2029;
    assign _2700 = _2333 & _2699;
    always @(posedge _379) begin
        if (_377)
            _2701 <= _2703;
        else
            if (_2700)
                _2701 <= _84;
    end
    assign _2693 = _2336 == _2030;
    assign _2694 = _2333 & _2693;
    always @(posedge _379) begin
        if (_377)
            _2695 <= _2703;
        else
            if (_2694)
                _2695 <= _84;
    end
    assign _2687 = _2336 == _561;
    assign _2688 = _2333 & _2687;
    always @(posedge _379) begin
        if (_377)
            _2689 <= _2703;
        else
            if (_2688)
                _2689 <= _84;
    end
    assign _2681 = _2336 == _2034;
    assign _2682 = _2333 & _2681;
    always @(posedge _379) begin
        if (_377)
            _2683 <= _2703;
        else
            if (_2682)
                _2683 <= _84;
    end
    assign _2675 = _2336 == _560;
    assign _2676 = _2333 & _2675;
    always @(posedge _379) begin
        if (_377)
            _2677 <= _2703;
        else
            if (_2676)
                _2677 <= _84;
    end
    assign _2669 = _2336 == _588;
    assign _2670 = _2333 & _2669;
    always @(posedge _379) begin
        if (_377)
            _2671 <= _2703;
        else
            if (_2670)
                _2671 <= _84;
    end
    assign _2338 = _2336 + _588;
    assign _2339 = _2333 ? _2338 : _2336;
    assign _74 = _2339;
    always @(posedge _379) begin
        if (_377)
            _2336 <= _558;
        else
            _2336 <= _74;
    end
    assign _2663 = _2336 == _558;
    assign _2664 = _2333 & _2663;
    assign _2630 = _2521 - _2626;
    assign _2347 = 29'b11111111111111111111111111111;
    assign _2346 = 29'b00000000000000000000000000000;
    assign _2349 = 29'b00000000000000000000000000001;
    assign _2350 = ts_hi_m1 + _2349;
    assign _2343 = ts_reg[2:0];
    assign _2345 = _2343 == _2028;
    assign _2351 = _2345 ? _2350 : ts_hi_m1;
    assign _75 = _2351;
    always @(posedge _379) begin
        if (_377)
            ts_hi_m1 <= _2347;
        else
            ts_hi_m1 <= _75;
    end
    assign _2628 = ts_reg[31:3];
    assign _2369 = _2356 + _588;
    assign _2365 = _2356 == _2028;
    assign _2366 = ~ _2365;
    assign _2363 = _1373[0:0];
    assign _2367 = _2363 & _2366;
    assign _2370 = _2367 ? _2369 : _2356;
    assign _2360 = _1373[0:0];
    assign _2361 = ~ _2360;
    assign _2358 = _1044[0:0];
    assign _2357 = f_chg_now[0:0];
    assign _2359 = _2357 & _2358;
    assign _2362 = _2359 & _2361;
    assign _2372 = _2362 ? _588 : _2370;
    assign _2353 = _1003 == _2279;
    assign _2373 = _2353 ? _2372 : _2356;
    assign _76 = _2373;
    always @(posedge _379) begin
        if (_377)
            _2356 <= _558;
        else
            _2356 <= _76;
    end
    assign _2619 = _1373[0:0];
    assign _2621 = _2619 ? _2356 : _558;
    assign _2390 = _2377 + _588;
    assign _2386 = _2377 == _2028;
    assign _2387 = ~ _2386;
    assign _2384 = _1373[1:1];
    assign _2388 = _2384 & _2387;
    assign _2391 = _2388 ? _2390 : _2377;
    assign _2381 = _1373[1:1];
    assign _2382 = ~ _2381;
    assign _2379 = _1044[1:1];
    assign _2378 = f_chg_now[1:1];
    assign _2380 = _2378 & _2379;
    assign _2383 = _2380 & _2382;
    assign _2393 = _2383 ? _588 : _2391;
    assign _2374 = _1003 == _2279;
    assign _2394 = _2374 ? _2393 : _2377;
    assign _77 = _2394;
    always @(posedge _379) begin
        if (_377)
            _2377 <= _558;
        else
            _2377 <= _77;
    end
    assign _2616 = _1373[1:1];
    assign _2618 = _2616 ? _2377 : _558;
    assign _2622 = _2578 ? _2621 : _2618;
    assign _2411 = _2398 + _588;
    assign _2407 = _2398 == _2028;
    assign _2408 = ~ _2407;
    assign _2405 = _1373[2:2];
    assign _2409 = _2405 & _2408;
    assign _2412 = _2409 ? _2411 : _2398;
    assign _2402 = _1373[2:2];
    assign _2403 = ~ _2402;
    assign _2400 = _1044[2:2];
    assign _2399 = f_chg_now[2:2];
    assign _2401 = _2399 & _2400;
    assign _2404 = _2401 & _2403;
    assign _2414 = _2404 ? _588 : _2412;
    assign _2395 = _1003 == _2279;
    assign _2415 = _2395 ? _2414 : _2398;
    assign _78 = _2415;
    always @(posedge _379) begin
        if (_377)
            _2398 <= _558;
        else
            _2398 <= _78;
    end
    assign _2612 = _1373[2:2];
    assign _2614 = _2612 ? _2398 : _558;
    assign _2432 = _2419 + _588;
    assign _2428 = _2419 == _2028;
    assign _2429 = ~ _2428;
    assign _2426 = _1373[3:3];
    assign _2430 = _2426 & _2429;
    assign _2433 = _2430 ? _2432 : _2419;
    assign _2423 = _1373[3:3];
    assign _2424 = ~ _2423;
    assign _2421 = _1044[3:3];
    assign _2420 = f_chg_now[3:3];
    assign _2422 = _2420 & _2421;
    assign _2425 = _2422 & _2424;
    assign _2435 = _2425 ? _588 : _2433;
    assign _2416 = _1003 == _2279;
    assign _2436 = _2416 ? _2435 : _2419;
    assign _79 = _2436;
    always @(posedge _379) begin
        if (_377)
            _2419 <= _558;
        else
            _2419 <= _79;
    end
    assign _2609 = _1373[3:3];
    assign _2611 = _2609 ? _2419 : _558;
    assign _2615 = _2581 ? _2614 : _2611;
    assign _2623 = _2580 ? _2622 : _2615;
    assign _2453 = _2440 + _588;
    assign _2449 = _2440 == _2028;
    assign _2450 = ~ _2449;
    assign _2447 = _1373[4:4];
    assign _2451 = _2447 & _2450;
    assign _2454 = _2451 ? _2453 : _2440;
    assign _2444 = _1373[4:4];
    assign _2445 = ~ _2444;
    assign _2442 = _1044[4:4];
    assign _2441 = f_chg_now[4:4];
    assign _2443 = _2441 & _2442;
    assign _2446 = _2443 & _2445;
    assign _2456 = _2446 ? _588 : _2454;
    assign _2437 = _1003 == _2279;
    assign _2457 = _2437 ? _2456 : _2440;
    assign _80 = _2457;
    always @(posedge _379) begin
        if (_377)
            _2440 <= _558;
        else
            _2440 <= _80;
    end
    assign _2604 = _1373[4:4];
    assign _2606 = _2604 ? _2440 : _558;
    assign _2474 = _2461 + _588;
    assign _2470 = _2461 == _2028;
    assign _2471 = ~ _2470;
    assign _2468 = _1373[5:5];
    assign _2472 = _2468 & _2471;
    assign _2475 = _2472 ? _2474 : _2461;
    assign _2465 = _1373[5:5];
    assign _2466 = ~ _2465;
    assign _2463 = _1044[5:5];
    assign _2462 = f_chg_now[5:5];
    assign _2464 = _2462 & _2463;
    assign _2467 = _2464 & _2466;
    assign _2477 = _2467 ? _588 : _2475;
    assign _2458 = _1003 == _2279;
    assign _2478 = _2458 ? _2477 : _2461;
    assign _81 = _2478;
    always @(posedge _379) begin
        if (_377)
            _2461 <= _558;
        else
            _2461 <= _81;
    end
    assign _2601 = _1373[5:5];
    assign _2603 = _2601 ? _2461 : _558;
    assign _2607 = _2585 ? _2606 : _2603;
    assign _2495 = _2482 + _588;
    assign _2491 = _2482 == _2028;
    assign _2492 = ~ _2491;
    assign _2489 = _1373[6:6];
    assign _2493 = _2489 & _2492;
    assign _2496 = _2493 ? _2495 : _2482;
    assign _2486 = _1373[6:6];
    assign _2487 = ~ _2486;
    assign _2484 = _1044[6:6];
    assign _2483 = f_chg_now[6:6];
    assign _2485 = _2483 & _2484;
    assign _2488 = _2485 & _2487;
    assign _2498 = _2488 ? _588 : _2496;
    assign _2479 = _1003 == _2279;
    assign _2499 = _2479 ? _2498 : _2482;
    assign _82 = _2499;
    always @(posedge _379) begin
        if (_377)
            _2482 <= _558;
        else
            _2482 <= _82;
    end
    assign _2597 = _1373[6:6];
    assign _2599 = _2597 ? _2482 : _558;
    assign _2516 = _2503 + _588;
    assign _2512 = _2503 == _2028;
    assign _2513 = ~ _2512;
    assign _2510 = _1373[7:7];
    assign _2514 = _2510 & _2513;
    assign _2517 = _2514 ? _2516 : _2503;
    assign _2507 = _1373[7:7];
    assign _2508 = ~ _2507;
    assign _2505 = _1044[7:7];
    assign _2504 = f_chg_now[7:7];
    assign _2506 = _2504 & _2505;
    assign _2509 = _2506 & _2508;
    assign _2519 = _2509 ? _588 : _2517;
    assign _2500 = _1003 == _2279;
    assign _2520 = _2500 ? _2519 : _2503;
    assign _83 = _2520;
    always @(posedge _379) begin
        if (_377)
            _2503 <= _558;
        else
            _2503 <= _83;
    end
    assign _2594 = _1373[7:7];
    assign _2596 = _2594 ? _2503 : _558;
    assign _2600 = _2588 ? _2599 : _2596;
    assign _2608 = _2587 ? _2607 : _2600;
    assign _2624 = _2584 ? _2623 : _2608;
    assign _2589 = _1403[7:7];
    assign _2588 = _1403[6:6];
    assign _2590 = _2588 | _2589;
    assign _2586 = _1403[5:5];
    assign _2585 = _1403[4:4];
    assign _2587 = _2585 | _2586;
    assign _2591 = _2587 | _2590;
    assign _2582 = _1403[3:3];
    assign _2581 = _1403[2:2];
    assign _2583 = _2581 | _2582;
    assign _2579 = _1403[1:1];
    assign _2578 = _1403[0:0];
    assign _2580 = _2578 | _2579;
    assign _2584 = _2580 | _2583;
    assign _2592 = _2584 | _2591;
    assign _2625 = _2592 ? _2624 : _558;
    assign _2567 = f_watch[0:0];
    assign _2566 = _1044[0:0];
    assign _2568 = _2566 & _2567;
    assign _2570 = _2568 ? _1258 : _558;
    assign _2562 = f_watch[1:1];
    assign _2561 = _1044[1:1];
    assign _2563 = _2561 & _2562;
    assign _2565 = _2563 ? _1237 : _558;
    assign _2571 = _2565 < _2570;
    assign _2572 = _2571 ? _2570 : _2565;
    assign _2555 = f_watch[2:2];
    assign _2554 = _1044[2:2];
    assign _2556 = _2554 & _2555;
    assign _2558 = _2556 ? _1214 : _558;
    assign _2550 = f_watch[3:3];
    assign _2549 = _1044[3:3];
    assign _2551 = _2549 & _2550;
    assign _2553 = _2551 ? _1193 : _558;
    assign _2559 = _2553 < _2558;
    assign _2560 = _2559 ? _2558 : _2553;
    assign _2573 = _2560 < _2572;
    assign _2574 = _2573 ? _2572 : _2560;
    assign _2541 = f_watch[4:4];
    assign _2540 = _1044[4:4];
    assign _2542 = _2540 & _2541;
    assign _2544 = _2542 ? _1168 : _558;
    assign _2536 = f_watch[5:5];
    assign _2535 = _1044[5:5];
    assign _2537 = _2535 & _2536;
    assign _2539 = _2537 ? _1147 : _558;
    assign _2545 = _2539 < _2544;
    assign _2546 = _2545 ? _2544 : _2539;
    assign _2529 = f_watch[6:6];
    assign _2528 = _1044[6:6];
    assign _2530 = _2528 & _2529;
    assign _2532 = _2530 ? _1124 : _558;
    assign _2524 = f_watch[7:7];
    assign _2523 = _1044[7:7];
    assign _2525 = _2523 & _2524;
    assign _2527 = _2525 ? _1103 : _558;
    assign _2533 = _2527 < _2532;
    assign _2534 = _2533 ? _2532 : _2527;
    assign _2547 = _2534 < _2546;
    assign _2548 = _2547 ? _2546 : _2534;
    assign _2575 = _2548 < _2574;
    assign _2576 = _2575 ? _2574 : _2548;
    assign _2577 = f_unexp_now ? _2576 : _558;
    assign _2626 = f_amb_now ? _2625 : _2577;
    assign _2521 = ts_reg[2:0];
    assign _2627 = _2521 < _2626;
    assign _2629 = _2627 ? ts_hi_m1 : _2628;
    assign _2631 = { _2629,
                     _2630 };
    assign _2635 = { _2631,
                     _1897,
                     _2634,
                     _1031 };
    always @(posedge _379) begin
        if (_377)
            _2638 <= _2703;
        else
            _2638 <= _2635;
    end
    assign _84 = _2638;
    always @(posedge _379) begin
        if (_377)
            _2665 <= _2703;
        else
            if (_2664)
                _2665 <= _84;
    end
    assign _2658 = _2656 + _588;
    assign _2218 = 4'b0000;
    assign _2647 = 4'b0001;
    assign _2648 = _86 + _2647;
    assign _2646 = _86 - _2647;
    assign _2649 = _2333 ? _2648 : _2646;
    assign _1875 = 4'b1000;
    assign _1876 = _86 == _1875;
    assign _2332 = ~ _1876;
    always @(posedge _379) begin
        if (_377)
            _2641 <= _1966;
        else
            _2641 <= f_viol_now;
    end
    assign _85 = _2641;
    assign _2333 = _85 & _2332;
    assign _2644 = _2333 ^ _2643;
    assign _2650 = _2644 ? _2649 : _86;
    always @(posedge _379) begin
        if (_377)
            _2653 <= _2218;
        else
            _2653 <= _2650;
    end
    assign _86 = _2653;
    assign _2219 = _86 == _2218;
    assign _2642 = ~ _2219;
    assign _88 = host_vlog_pop;
    assign _2643 = _88 & _2642;
    assign _2659 = _2643 ? _2658 : _2656;
    assign _89 = _2659;
    always @(posedge _379) begin
        if (_377)
            _2656 <= _558;
        else
            _2656 <= _89;
    end
    always @* begin
        case (_2656)
        0:
            _2708 <= _2665;
        1:
            _2708 <= _2671;
        2:
            _2708 <= _2677;
        3:
            _2708 <= _2683;
        4:
            _2708 <= _2689;
        5:
            _2708 <= _2695;
        6:
            _2708 <= _2701;
        default:
            _2708 <= _2707;
        endcase
    end
    assign _2915 = 5'b11111;
    assign _2916 = _2715 == _2915;
    assign _2917 = _2712 & _2916;
    always @(posedge _379) begin
        if (_377)
            _2918 <= _413;
        else
            if (_2917)
                _2918 <= _260;
    end
    assign _2909 = 5'b11110;
    assign _2910 = _2715 == _2909;
    assign _2911 = _2712 & _2910;
    always @(posedge _379) begin
        if (_377)
            _2912 <= _413;
        else
            if (_2911)
                _2912 <= _260;
    end
    assign _2903 = 5'b11101;
    assign _2904 = _2715 == _2903;
    assign _2905 = _2712 & _2904;
    always @(posedge _379) begin
        if (_377)
            _2906 <= _413;
        else
            if (_2905)
                _2906 <= _260;
    end
    assign _2897 = 5'b11100;
    assign _2898 = _2715 == _2897;
    assign _2899 = _2712 & _2898;
    always @(posedge _379) begin
        if (_377)
            _2900 <= _413;
        else
            if (_2899)
                _2900 <= _260;
    end
    assign _2891 = 5'b11011;
    assign _2892 = _2715 == _2891;
    assign _2893 = _2712 & _2892;
    always @(posedge _379) begin
        if (_377)
            _2894 <= _413;
        else
            if (_2893)
                _2894 <= _260;
    end
    assign _2885 = 5'b11010;
    assign _2886 = _2715 == _2885;
    assign _2887 = _2712 & _2886;
    always @(posedge _379) begin
        if (_377)
            _2888 <= _413;
        else
            if (_2887)
                _2888 <= _260;
    end
    assign _2879 = 5'b11001;
    assign _2880 = _2715 == _2879;
    assign _2881 = _2712 & _2880;
    always @(posedge _379) begin
        if (_377)
            _2882 <= _413;
        else
            if (_2881)
                _2882 <= _260;
    end
    assign _2873 = 5'b11000;
    assign _2874 = _2715 == _2873;
    assign _2875 = _2712 & _2874;
    always @(posedge _379) begin
        if (_377)
            _2876 <= _413;
        else
            if (_2875)
                _2876 <= _260;
    end
    assign _2867 = 5'b10111;
    assign _2868 = _2715 == _2867;
    assign _2869 = _2712 & _2868;
    always @(posedge _379) begin
        if (_377)
            _2870 <= _413;
        else
            if (_2869)
                _2870 <= _260;
    end
    assign _2861 = 5'b10110;
    assign _2862 = _2715 == _2861;
    assign _2863 = _2712 & _2862;
    always @(posedge _379) begin
        if (_377)
            _2864 <= _413;
        else
            if (_2863)
                _2864 <= _260;
    end
    assign _2855 = 5'b10101;
    assign _2856 = _2715 == _2855;
    assign _2857 = _2712 & _2856;
    always @(posedge _379) begin
        if (_377)
            _2858 <= _413;
        else
            if (_2857)
                _2858 <= _260;
    end
    assign _2849 = 5'b10100;
    assign _2850 = _2715 == _2849;
    assign _2851 = _2712 & _2850;
    always @(posedge _379) begin
        if (_377)
            _2852 <= _413;
        else
            if (_2851)
                _2852 <= _260;
    end
    assign _2843 = 5'b10011;
    assign _2844 = _2715 == _2843;
    assign _2845 = _2712 & _2844;
    always @(posedge _379) begin
        if (_377)
            _2846 <= _413;
        else
            if (_2845)
                _2846 <= _260;
    end
    assign _2837 = 5'b10010;
    assign _2838 = _2715 == _2837;
    assign _2839 = _2712 & _2838;
    always @(posedge _379) begin
        if (_377)
            _2840 <= _413;
        else
            if (_2839)
                _2840 <= _260;
    end
    assign _2831 = 5'b10001;
    assign _2832 = _2715 == _2831;
    assign _2833 = _2712 & _2832;
    always @(posedge _379) begin
        if (_377)
            _2834 <= _413;
        else
            if (_2833)
                _2834 <= _260;
    end
    assign _2825 = 5'b10000;
    assign _2826 = _2715 == _2825;
    assign _2827 = _2712 & _2826;
    always @(posedge _379) begin
        if (_377)
            _2828 <= _413;
        else
            if (_2827)
                _2828 <= _260;
    end
    assign _2819 = 5'b01111;
    assign _2820 = _2715 == _2819;
    assign _2821 = _2712 & _2820;
    always @(posedge _379) begin
        if (_377)
            _2822 <= _413;
        else
            if (_2821)
                _2822 <= _260;
    end
    assign _2813 = 5'b01110;
    assign _2814 = _2715 == _2813;
    assign _2815 = _2712 & _2814;
    always @(posedge _379) begin
        if (_377)
            _2816 <= _413;
        else
            if (_2815)
                _2816 <= _260;
    end
    assign _2807 = 5'b01101;
    assign _2808 = _2715 == _2807;
    assign _2809 = _2712 & _2808;
    always @(posedge _379) begin
        if (_377)
            _2810 <= _413;
        else
            if (_2809)
                _2810 <= _260;
    end
    assign _2801 = 5'b01100;
    assign _2802 = _2715 == _2801;
    assign _2803 = _2712 & _2802;
    always @(posedge _379) begin
        if (_377)
            _2804 <= _413;
        else
            if (_2803)
                _2804 <= _260;
    end
    assign _2795 = 5'b01011;
    assign _2796 = _2715 == _2795;
    assign _2797 = _2712 & _2796;
    always @(posedge _379) begin
        if (_377)
            _2798 <= _413;
        else
            if (_2797)
                _2798 <= _260;
    end
    assign _2789 = 5'b01010;
    assign _2790 = _2715 == _2789;
    assign _2791 = _2712 & _2790;
    always @(posedge _379) begin
        if (_377)
            _2792 <= _413;
        else
            if (_2791)
                _2792 <= _260;
    end
    assign _2783 = 5'b01001;
    assign _2784 = _2715 == _2783;
    assign _2785 = _2712 & _2784;
    always @(posedge _379) begin
        if (_377)
            _2786 <= _413;
        else
            if (_2785)
                _2786 <= _260;
    end
    assign _2777 = 5'b01000;
    assign _2778 = _2715 == _2777;
    assign _2779 = _2712 & _2778;
    always @(posedge _379) begin
        if (_377)
            _2780 <= _413;
        else
            if (_2779)
                _2780 <= _260;
    end
    assign _2771 = 5'b00111;
    assign _2772 = _2715 == _2771;
    assign _2773 = _2712 & _2772;
    always @(posedge _379) begin
        if (_377)
            _2774 <= _413;
        else
            if (_2773)
                _2774 <= _260;
    end
    assign _2765 = 5'b00110;
    assign _2766 = _2715 == _2765;
    assign _2767 = _2712 & _2766;
    always @(posedge _379) begin
        if (_377)
            _2768 <= _413;
        else
            if (_2767)
                _2768 <= _260;
    end
    assign _2759 = 5'b00101;
    assign _2760 = _2715 == _2759;
    assign _2761 = _2712 & _2760;
    always @(posedge _379) begin
        if (_377)
            _2762 <= _413;
        else
            if (_2761)
                _2762 <= _260;
    end
    assign _2753 = 5'b00100;
    assign _2754 = _2715 == _2753;
    assign _2755 = _2712 & _2754;
    always @(posedge _379) begin
        if (_377)
            _2756 <= _413;
        else
            if (_2755)
                _2756 <= _260;
    end
    assign _2747 = 5'b00011;
    assign _2748 = _2715 == _2747;
    assign _2749 = _2712 & _2748;
    always @(posedge _379) begin
        if (_377)
            _2750 <= _413;
        else
            if (_2749)
                _2750 <= _260;
    end
    assign _2741 = 5'b00010;
    assign _2742 = _2715 == _2741;
    assign _2743 = _2712 & _2742;
    always @(posedge _379) begin
        if (_377)
            _2744 <= _413;
        else
            if (_2743)
                _2744 <= _260;
    end
    assign _2736 = _2715 == _2208;
    assign _2737 = _2712 & _2736;
    always @(posedge _379) begin
        if (_377)
            _2738 <= _413;
        else
            if (_2737)
                _2738 <= _260;
    end
    assign _2717 = _2715 + _2208;
    assign _2718 = _2712 ? _2717 : _2715;
    assign _92 = _2718;
    always @(posedge _379) begin
        if (_377)
            _2715 <= _2206;
        else
            _2715 <= _92;
    end
    assign _2730 = _2715 == _2206;
    assign _2731 = _2712 & _2730;
    always @(posedge _379) begin
        if (_377)
            _2732 <= _413;
        else
            if (_2731)
                _2732 <= _260;
    end
    assign _2725 = _2723 + _2208;
    assign _2726 = _2720 ? _2725 : _2723;
    assign _93 = _2726;
    always @(posedge _379) begin
        if (_377)
            _2723 <= _2206;
        else
            _2723 <= _93;
    end
    always @* begin
        case (_2723)
        0:
            _2919 <= _2732;
        1:
            _2919 <= _2738;
        2:
            _2919 <= _2744;
        3:
            _2919 <= _2750;
        4:
            _2919 <= _2756;
        5:
            _2919 <= _2762;
        6:
            _2919 <= _2768;
        7:
            _2919 <= _2774;
        8:
            _2919 <= _2780;
        9:
            _2919 <= _2786;
        10:
            _2919 <= _2792;
        11:
            _2919 <= _2798;
        12:
            _2919 <= _2804;
        13:
            _2919 <= _2810;
        14:
            _2919 <= _2816;
        15:
            _2919 <= _2822;
        16:
            _2919 <= _2828;
        17:
            _2919 <= _2834;
        18:
            _2919 <= _2840;
        19:
            _2919 <= _2846;
        20:
            _2919 <= _2852;
        21:
            _2919 <= _2858;
        22:
            _2919 <= _2864;
        23:
            _2919 <= _2870;
        24:
            _2919 <= _2876;
        25:
            _2919 <= _2882;
        26:
            _2919 <= _2888;
        27:
            _2919 <= _2894;
        28:
            _2919 <= _2900;
        29:
            _2919 <= _2906;
        30:
            _2919 <= _2912;
        default:
            _2919 <= _2918;
        endcase
    end
    assign _2920 = 32'b00000000000000000000000000000001;
    assign _2921 = ts_reg + _2920;
    assign _97 = _2921;
    always @(posedge _379) begin
        if (_377)
            ts_reg <= _2323;
        else
            ts_reg <= _97;
    end
    assign _2923 = 2'b00;
    assign _2632 = { _2183,
                     f_unexp_now };
    assign _2634 = f_amb_now ? _2923 : _2632;
    always @(posedge _379) begin
        if (_377)
            _2924 <= _2923;
        else
            _2924 <= _2634;
    end
    always @(posedge _379) begin
        if (_377)
            _2927 <= _1966;
        else
            _2927 <= f_viol_now;
    end
    always @(posedge _379) begin
        if (_377)
            _2930 <= _2923;
        else
            _2930 <= f_winner;
    end
    always @(posedge _379) begin
        if (_377)
            _2933 <= _1966;
        else
            _2933 <= _1830;
    end
    assign _2934 = _1380[60:60];
    assign _2935 = f_in_eval & _2934;
    assign _2936 = ~ _1983;
    assign _3077 = _110 & _3076;
    assign _3078 = ~ _3077;
    assign _2958 = _1380[23:16];
    assign _2956 = _1397[86:79];
    assign _2955 = _1391[86:79];
    assign _2954 = _1385[86:79];
    assign _2953 = _1027[86:79];
    always @* begin
        case (f_winner)
        0:
            _2957 <= _2953;
        1:
            _2957 <= _2954;
        2:
            _2957 <= _2955;
        default:
            _2957 <= _2956;
        endcase
    end
    assign _2959 = _1011 ? _2958 : _2957;
    assign _2960 = _2959 & _2950;
    assign _2951 = ~ _2950;
    assign _2952 = f_poe & _2951;
    assign _2961 = _2952 | _2960;
    assign _2995 = _2961 | _2994;
    assign _2996 = _2940 ? _2995 : f_poe;
    assign _2998 = _386 ? _413 : _2996;
    assign _3000 = _2061 ? _413 : _2998;
    assign _107 = _3000;
    always @(posedge _379) begin
        if (_377)
            f_poe <= _413;
        else
            f_poe <= _107;
    end
    assign _3079 = f_poe & _3078;
    assign _110 = host_open_drain;
    assign _5199 = ~ _110;
    assign _3074 = f_lane1_out & _3068;
    assign _3073 = ~ f_lane1_out;
    assign _3071 = ~ f_lane0_out;
    assign _3072 = _3071 & _3068;
    assign _3070 = f_lane0_out & _3068;
    assign _3069 = ~ f_lane0_out;
    assign _3068 = f_pout[0:0];
    assign _3067 = _396[2:0];
    always @* begin
        case (_3067)
        0:
            _3075 <= _3068;
        1:
            _3075 <= f_lane0_out;
        2:
            _3075 <= _3069;
        3:
            _3075 <= _3070;
        4:
            _3075 <= _3072;
        5:
            _3075 <= f_lane1_out;
        6:
            _3075 <= _3073;
        default:
            _3075 <= _3074;
        endcase
    end
    assign _3065 = f_lane1_out & _3059;
    assign _3064 = ~ f_lane1_out;
    assign _3062 = ~ f_lane0_out;
    assign _3063 = _3062 & _3059;
    assign _3061 = f_lane0_out & _3059;
    assign _3060 = ~ f_lane0_out;
    assign _3059 = f_pout[1:1];
    assign _3058 = _396[5:3];
    always @* begin
        case (_3058)
        0:
            _3066 <= _3059;
        1:
            _3066 <= f_lane0_out;
        2:
            _3066 <= _3060;
        3:
            _3066 <= _3061;
        4:
            _3066 <= _3063;
        5:
            _3066 <= f_lane1_out;
        6:
            _3066 <= _3064;
        default:
            _3066 <= _3065;
        endcase
    end
    assign _3056 = f_lane1_out & _3050;
    assign _3055 = ~ f_lane1_out;
    assign _3053 = ~ f_lane0_out;
    assign _3054 = _3053 & _3050;
    assign _3052 = f_lane0_out & _3050;
    assign _3051 = ~ f_lane0_out;
    assign _3050 = f_pout[2:2];
    assign _3049 = _396[8:6];
    always @* begin
        case (_3049)
        0:
            _3057 <= _3050;
        1:
            _3057 <= f_lane0_out;
        2:
            _3057 <= _3051;
        3:
            _3057 <= _3052;
        4:
            _3057 <= _3054;
        5:
            _3057 <= f_lane1_out;
        6:
            _3057 <= _3055;
        default:
            _3057 <= _3056;
        endcase
    end
    assign _3047 = f_lane1_out & _3041;
    assign _3046 = ~ f_lane1_out;
    assign _3044 = ~ f_lane0_out;
    assign _3045 = _3044 & _3041;
    assign _3043 = f_lane0_out & _3041;
    assign _3042 = ~ f_lane0_out;
    assign _3041 = f_pout[3:3];
    assign _3040 = _396[11:9];
    always @* begin
        case (_3040)
        0:
            _3048 <= _3041;
        1:
            _3048 <= f_lane0_out;
        2:
            _3048 <= _3042;
        3:
            _3048 <= _3043;
        4:
            _3048 <= _3045;
        5:
            _3048 <= f_lane1_out;
        6:
            _3048 <= _3046;
        default:
            _3048 <= _3047;
        endcase
    end
    assign _3038 = f_lane1_out & _3032;
    assign _3037 = ~ f_lane1_out;
    assign _3035 = ~ f_lane0_out;
    assign _3036 = _3035 & _3032;
    assign _3034 = f_lane0_out & _3032;
    assign _3033 = ~ f_lane0_out;
    assign _3032 = f_pout[4:4];
    assign _3031 = _396[14:12];
    always @* begin
        case (_3031)
        0:
            _3039 <= _3032;
        1:
            _3039 <= f_lane0_out;
        2:
            _3039 <= _3033;
        3:
            _3039 <= _3034;
        4:
            _3039 <= _3036;
        5:
            _3039 <= f_lane1_out;
        6:
            _3039 <= _3037;
        default:
            _3039 <= _3038;
        endcase
    end
    assign _3029 = f_lane1_out & _3023;
    assign _3028 = ~ f_lane1_out;
    assign _3026 = ~ f_lane0_out;
    assign _3027 = _3026 & _3023;
    assign _3025 = f_lane0_out & _3023;
    assign _3024 = ~ f_lane0_out;
    assign _3023 = f_pout[5:5];
    assign _3022 = _396[17:15];
    always @* begin
        case (_3022)
        0:
            _3030 <= _3023;
        1:
            _3030 <= f_lane0_out;
        2:
            _3030 <= _3024;
        3:
            _3030 <= _3025;
        4:
            _3030 <= _3027;
        5:
            _3030 <= f_lane1_out;
        6:
            _3030 <= _3028;
        default:
            _3030 <= _3029;
        endcase
    end
    assign _3020 = f_lane1_out & _3014;
    assign _3019 = ~ f_lane1_out;
    assign _3017 = ~ f_lane0_out;
    assign _3018 = _3017 & _3014;
    assign _3016 = f_lane0_out & _3014;
    assign _3015 = ~ f_lane0_out;
    assign _3014 = f_pout[6:6];
    assign _3013 = _396[20:18];
    always @* begin
        case (_3013)
        0:
            _3021 <= _3014;
        1:
            _3021 <= f_lane0_out;
        2:
            _3021 <= _3015;
        3:
            _3021 <= _3016;
        4:
            _3021 <= _3018;
        5:
            _3021 <= f_lane1_out;
        6:
            _3021 <= _3019;
        default:
            _3021 <= _3020;
        endcase
    end
    assign _3011 = f_lane1_out & _3005;
    assign _3010 = ~ f_lane1_out;
    assign _3008 = ~ f_lane0_out;
    assign _3009 = _3008 & _3005;
    assign _3007 = f_lane0_out & _3005;
    assign _3006 = ~ f_lane0_out;
    assign _5191 = { _5189,
                     _5188 };
    assign _5188 = _1307[0:0];
    assign _5189 = { _5188,
                     _5188 };
    assign _5190 = { _5189,
                     _5189 };
    assign _5192 = { _5190,
                     _5191 };
    assign _5193 = { _5192,
                     _5188 };
    assign _5194 = _5193 & _2994;
    assign _2992 = _2988 & _2986;
    assign _2991 = _2988 & _2984;
    assign _2990 = _2988 & _2981;
    assign _2988 = ~ _2975;
    assign _2989 = _2988 & _2978;
    assign _2986 = _2983 & _2980;
    assign _2987 = _2975 & _2986;
    assign _2983 = ~ _2976;
    assign _2984 = _2983 & _2977;
    assign _2985 = _2975 & _2984;
    assign _2980 = ~ _2977;
    assign _2981 = _2976 & _2980;
    assign _2982 = _2975 & _2981;
    assign _2977 = _2974[0:0];
    assign _2976 = _2974[1:1];
    assign _2978 = _2976 & _2977;
    assign _2975 = _2974[2:2];
    assign _2979 = _2975 & _2978;
    assign _2993 = { _2979,
                     _2982,
                     _2985,
                     _2987,
                     _2989,
                     _2990,
                     _2991,
                     _2992 };
    assign _2962 = ~ _1011;
    assign _2968 = _2962 & _2967;
    assign _2994 = _2968 ? _2993 : _413;
    assign _5186 = ~ _2994;
    assign _5182 = _1380[15:8];
    assign _5180 = _1397[78:71];
    assign _5179 = _1391[78:71];
    assign _5178 = _1385[78:71];
    assign _5177 = _1027[78:71];
    always @* begin
        case (f_winner)
        0:
            _5181 <= _5177;
        1:
            _5181 <= _5178;
        2:
            _5181 <= _5179;
        default:
            _5181 <= _5180;
        endcase
    end
    assign _5183 = _1011 ? _5182 : _5181;
    assign _5184 = _5183 & _2950;
    assign _2949 = _1380[7:0];
    assign _2947 = _1397[70:63];
    assign _2946 = _1391[70:63];
    assign _2945 = _1385[70:63];
    assign _2944 = _1027[70:63];
    always @* begin
        case (f_winner)
        0:
            _2948 <= _2944;
        1:
            _2948 <= _2945;
        2:
            _2948 <= _2946;
        default:
            _2948 <= _2947;
        endcase
    end
    assign _2950 = _1011 ? _2949 : _2948;
    assign _5175 = ~ _2950;
    assign _5176 = f_pout & _5175;
    assign _5185 = _5176 | _5184;
    assign _5187 = _5185 & _5186;
    assign _5195 = _5187 | _5194;
    assign _2938 = _1328 == _2923;
    assign _2939 = _2938 | _1330;
    assign _2940 = _1831 & _2939;
    assign _5196 = _2940 ? _5195 : f_pout;
    assign _2004 = { gnd,
                     _169 };
    assign _2005 = _2004 < _401;
    assign _2002 = { gnd,
                     _167 };
    assign _2003 = _2002 < _401;
    assign _2006 = _2003 & _2005;
    assign _112 = host_crc_expect;
    assign _5168 = 32'b11111111111111111111111111111111;
    assign _3194 = 32'b11101101101110001000001100100000;
    assign _3192 = _3186[31:1];
    assign _3193 = { _1966,
                     _3192 };
    assign _3195 = _3193 ^ _3194;
    assign _3189 = _3186[31:1];
    assign _3190 = { _1966,
                     _3189 };
    assign _3182 = _3176[31:1];
    assign _3183 = { _1966,
                     _3182 };
    assign _3185 = _3183 ^ _3194;
    assign _3179 = _3176[31:1];
    assign _3180 = { _1966,
                     _3179 };
    assign _3172 = _3166[31:1];
    assign _3173 = { _1966,
                     _3172 };
    assign _3175 = _3173 ^ _3194;
    assign _3169 = _3166[31:1];
    assign _3170 = { _1966,
                     _3169 };
    assign _3162 = _3156[31:1];
    assign _3163 = { _1966,
                     _3162 };
    assign _3165 = _3163 ^ _3194;
    assign _3159 = _3156[31:1];
    assign _3160 = { _1966,
                     _3159 };
    assign _3152 = _3146[31:1];
    assign _3153 = { _1966,
                     _3152 };
    assign _3155 = _3153 ^ _3194;
    assign _3149 = _3146[31:1];
    assign _3150 = { _1966,
                     _3149 };
    assign _3142 = _3136[31:1];
    assign _3143 = { _1966,
                     _3142 };
    assign _3145 = _3143 ^ _3194;
    assign _3139 = _3136[31:1];
    assign _3140 = { _1966,
                     _3139 };
    assign _3132 = _3126[31:1];
    assign _3133 = { _1966,
                     _3132 };
    assign _3135 = _3133 ^ _3194;
    assign _3129 = _3126[31:1];
    assign _3130 = { _1966,
                     _3129 };
    assign _3122 = _3116[31:1];
    assign _3123 = { _1966,
                     _3122 };
    assign _3125 = _3123 ^ _3194;
    assign _3119 = _3116[31:1];
    assign _3120 = { _1966,
                     _3119 };
    assign _3113 = _371[127:120];
    assign _3112 = _371[119:112];
    assign _3111 = _371[111:104];
    assign _3110 = _371[103:96];
    assign _3109 = _371[95:88];
    assign _3108 = _371[87:80];
    assign _3107 = _371[79:72];
    assign _3106 = _371[71:64];
    assign _3105 = _371[63:56];
    assign _3104 = _371[55:48];
    assign _3103 = _371[47:40];
    assign _3102 = _371[39:32];
    assign _3101 = _371[31:24];
    assign _3100 = _371[23:16];
    assign _3099 = _371[15:8];
    assign _3098 = _371[7:0];
    assign _3095 = 13'b0000000000001;
    assign _3096 = f_sw_cnt - _3095;
    assign _3097 = _3096[3:0];
    always @* begin
        case (_3097)
        0:
            _3114 <= _3098;
        1:
            _3114 <= _3099;
        2:
            _3114 <= _3100;
        3:
            _3114 <= _3101;
        4:
            _3114 <= _3102;
        5:
            _3114 <= _3103;
        6:
            _3114 <= _3104;
        7:
            _3114 <= _3105;
        8:
            _3114 <= _3106;
        9:
            _3114 <= _3107;
        10:
            _3114 <= _3108;
        11:
            _3114 <= _3109;
        12:
            _3114 <= _3110;
        13:
            _3114 <= _3111;
        14:
            _3114 <= _3112;
        default:
            _3114 <= _3113;
        endcase
    end
    assign _3094 = 24'b000000000000000000000000;
    assign _3115 = { _3094,
                     _3114 };
    assign _3092 = f_sw_cnt == _2250;
    assign _3093 = ~ _3092;
    assign _3197 = _3093 ? _3196 : _3087;
    assign _3087 = _3082 ? _5168 : _3085;
    assign _3198 = f_sweeping ? _3197 : _3087;
    assign _113 = _3198;
    always @(posedge _379) begin
        if (_377)
            _3085 <= _5168;
        else
            _3085 <= _113;
    end
    assign _3116 = _3085 ^ _3115;
    assign _3117 = _3116[0:0];
    assign _3126 = _3117 ? _3125 : _3120;
    assign _3127 = _3126[0:0];
    assign _3136 = _3127 ? _3135 : _3130;
    assign _3137 = _3136[0:0];
    assign _3146 = _3137 ? _3145 : _3140;
    assign _3147 = _3146[0:0];
    assign _3156 = _3147 ? _3155 : _3150;
    assign _3157 = _3156[0:0];
    assign _3166 = _3157 ? _3165 : _3160;
    assign _3167 = _3166[0:0];
    assign _3176 = _3167 ? _3175 : _3170;
    assign _3177 = _3176[0:0];
    assign _3186 = _3177 ? _3185 : _3180;
    assign _3187 = _3186[0:0];
    assign _3196 = _3187 ? _3195 : _3190;
    assign _5169 = _3196 ^ _5168;
    assign f_sw_match = _5169 == _112;
    assign _5171 = f_sw_last ? f_sw_match : _5167;
    assign _5173 = _5155 ? _1966 : _5171;
    assign _5162 = f_store_we | _115;
    assign _5163 = _5162 | f_spec_we;
    assign _5165 = _5163 ? _1966 : f_image_valid;
    assign _5167 = _3082 ? _1966 : _5165;
    assign f_sw_last = f_sw_cnt == _2020;
    assign _5158 = f_sw_last ? _1966 : _5151;
    assign _115 = host_crc_expect_we;
    assign _5152 = _393 | _370;
    assign _5153 = _5152 | _115;
    assign _5154 = _5153 | f_spec_we;
    assign _5155 = f_sweeping & _5154;
    assign _5160 = _5155 ? _1966 : _5158;
    assign _3081 = ~ f_sweeping;
    assign _5144 = _1011 ? _2280 : _1003;
    assign _5140 = _3846 ? _2279 : _1003;
    assign _2195 = 2'b11;
    assign _5131 = f_policy == _2195;
    assign _5133 = _5131 ? _2923 : _1003;
    assign _5130 = f_policy == _2280;
    assign _5135 = _5130 ? _2279 : _5133;
    assign _5129 = f_policy == _2923;
    assign _5137 = _5129 ? _2923 : _5135;
    assign _5138 = f_viol_now ? _5137 : _1003;
    assign _1825 = f_chgmask3 & f_multi_eff;
    assign _1827 = _1825 == _413;
    assign _1818 = _1775 == _2232;
    assign _1813 = 16'b0000000000000000;
    assign _1814 = _1775 == _1813;
    assign _1815 = _1814 & _1795;
    assign _1812 = _1711 == _1771;
    assign _1816 = _1812 | _1815;
    assign _1819 = _1710 ? _1818 : _1816;
    assign _1809 = _1317[3:0];
    assign _1811 = _1809 == _2218;
    assign _1820 = _1811 | _1819;
    assign _1807 = _1775 == _2232;
    assign _1803 = _1775 == _1813;
    assign _1804 = _1803 & _1795;
    assign _1801 = _1711 == _1771;
    assign _1805 = _1801 | _1804;
    assign _1808 = _1710 ? _1807 : _1805;
    assign _1799 = _1762 == _2232;
    always @(posedge _379) begin
        if (_377)
            _1793 <= _558;
        else
            _1793 <= _1754;
    end
    assign _1794 = { _2250,
                     _1793 };
    assign _1795 = _1708 < _1794;
    assign _1789 = _1762 == _1813;
    assign _1796 = _1789 & _1795;
    assign _1787 = _1711 == _1759;
    assign _1797 = _1787 | _1796;
    assign _1800 = _1710 ? _1799 : _1797;
    assign _1786 = _1397[104:103];
    always @* begin
        case (_1786)
        0:
            _1821 <= vdd;
        1:
            _1821 <= _1800;
        2:
            _1821 <= _1808;
        default:
            _1821 <= _1820;
        endcase
    end
    assign _1785 = ~ _1330;
    assign _1822 = _1785 | _1821;
    assign _1782 = _1397[62:62];
    assign _1780 = _1397[61:58];
    always @* begin
        case (_1780)
        0:
            _1781 <= vdd;
        1:
            _1781 <= _1304;
        2:
            _1781 <= _1308;
        3:
            _1781 <= _1312;
        4:
            _1781 <= _1314;
        5:
            _1781 <= _854;
        6:
            _1781 <= _1318;
        7:
            _1781 <= _1321;
        8:
            _1781 <= _763;
        9:
            _1781 <= _766;
        10:
            _1781 <= _769;
        11:
            _1781 <= _772;
        12:
            _1781 <= _751;
        13:
            _1781 <= _754;
        14:
            _1781 <= _757;
        default:
            _1781 <= _760;
        endcase
    end
    assign _1783 = _1781 ^ _1782;
    assign _1775 = _1397[57:42];
    assign _1777 = _1775 == _2232;
    assign _1770 = 17'b00000000000000000;
    assign _1766 = _1712[57:42];
    assign _1767 = { gnd,
                     _1766 };
    assign _1768 = _1767 + _1755;
    always @(posedge _379) begin
        if (_377)
            _1771 <= _1770;
        else
            _1771 <= _1768;
    end
    assign _1772 = _1771 < _1711;
    assign _1773 = ~ _1772;
    assign _1762 = _1397[41:26];
    assign _1764 = _1762 == _1813;
    assign _1746 = _1716[0:0];
    assign _1748 = _1746 ? _1266 : _558;
    assign _1743 = _1716[1:1];
    assign _1745 = _1743 ? _1245 : _558;
    assign _1749 = _1745 < _1748;
    assign _1750 = _1749 ? _1748 : _1745;
    assign _1738 = _1716[2:2];
    assign _1740 = _1738 ? _1222 : _558;
    assign _1735 = _1716[3:3];
    assign _1737 = _1735 ? _1201 : _558;
    assign _1741 = _1737 < _1740;
    assign _1742 = _1741 ? _1740 : _1737;
    assign _1751 = _1742 < _1750;
    assign _1752 = _1751 ? _1750 : _1742;
    assign _1728 = _1716[4:4];
    assign _1730 = _1728 ? _1176 : _558;
    assign _1725 = _1716[5:5];
    assign _1727 = _1725 ? _1155 : _558;
    assign _1731 = _1727 < _1730;
    assign _1732 = _1731 ? _1730 : _1727;
    assign _1720 = _1716[6:6];
    assign _1722 = _1720 ? _1132 : _558;
    assign _1716 = _1712[23:16];
    assign _1717 = _1716[7:7];
    assign _1719 = _1717 ? _1111 : _558;
    assign _1723 = _1719 < _1722;
    assign _1724 = _1723 ? _1722 : _1719;
    assign _1733 = _1724 < _1732;
    assign _1734 = _1733 ? _1732 : _1724;
    assign _1753 = _1734 < _1752;
    assign _1754 = _1753 ? _1752 : _1734;
    assign _1715 = 14'b00000000000000;
    assign _1755 = { _1715,
                     _1754 };
    assign _1712 = _1086[511:400];
    assign _1713 = _1712[41:26];
    assign _1714 = { gnd,
                     _1713 };
    assign _1756 = _1714 + _1755;
    always @(posedge _379) begin
        if (_377)
            _1759 <= _1770;
        else
            _1759 <= _1756;
    end
    assign _1711 = { gnd,
                     _1708 };
    assign _1760 = _1711 < _1759;
    assign _1761 = ~ _1760;
    assign _1765 = _1761 | _1764;
    assign _1774 = _1765 & _1773;
    assign _1707 = _1397[25:24];
    always @* begin
        case (_1707)
        0:
            _1708 <= _1059;
        1:
            _1708 <= _1062;
        2:
            _1708 <= _1065;
        default:
            _1708 <= _1065;
        endcase
    end
    assign _1710 = _1708 == _2232;
    assign _1778 = _1710 ? _1777 : _1774;
    assign _1701 = f_changed_all & f_chgmask3;
    assign _1703 = _1701 == _413;
    assign _1704 = ~ _1703;
    assign _1700 = f_chgmask3 == _413;
    assign _1705 = _1700 | _1704;
    assign _1694 = _1397[7:0];
    assign _1692 = _1397[15:8];
    assign _1693 = _1031 ^ _1692;
    assign _1695 = _1693 & _1694;
    assign _1697 = _1695 == _413;
    assign _1698 = f_valid3 & _1697;
    assign _1706 = _1698 & _1705;
    assign _1779 = _1706 & _1778;
    assign _1784 = _1779 & _1783;
    assign _1823 = _1784 & _1822;
    assign _1824 = f_in_eval & _1823;
    assign _1828 = _1824 & _1827;
    assign f_fire3 = _1828 & _1412;
    assign _1376 = f_chgmask0 & f_multi_eff;
    assign _1378 = _1376 == _413;
    assign _1364 = _1294 == _2232;
    assign _1360 = _1294 == _1813;
    assign _1361 = _1360 & _1341;
    assign _1358 = _1069 == _1290;
    assign _1362 = _1358 | _1361;
    assign _1365 = _1068 ? _1364 : _1362;
    assign _1355 = _1317[3:0];
    assign _1357 = _1355 == _2218;
    assign _1366 = _1357 | _1365;
    assign _1353 = _1294 == _2232;
    assign _1349 = _1294 == _1813;
    assign _1350 = _1349 & _1341;
    assign _1347 = _1069 == _1290;
    assign _1351 = _1347 | _1350;
    assign _1354 = _1068 ? _1353 : _1351;
    assign _1345 = _1281 == _2232;
    always @(posedge _379) begin
        if (_377)
            _1339 <= _558;
        else
            _1339 <= _1273;
    end
    assign _1340 = { _2250,
                     _1339 };
    assign _1341 = _1066 < _1340;
    assign _1335 = _1281 == _1813;
    assign _1342 = _1335 & _1341;
    assign _1333 = _1069 == _1278;
    assign _1343 = _1333 | _1342;
    assign _1346 = _1068 ? _1345 : _1343;
    assign _1332 = _1027[104:103];
    always @* begin
        case (_1332)
        0:
            _1367 <= vdd;
        1:
            _1367 <= _1346;
        2:
            _1367 <= _1354;
        default:
            _1367 <= _1366;
        endcase
    end
    assign _1331 = ~ _1330;
    assign _1368 = _1331 | _1367;
    assign _1323 = _1027[62:62];
    assign _1299 = _1027[61:58];
    always @* begin
        case (_1299)
        0:
            _1322 <= vdd;
        1:
            _1322 <= _1304;
        2:
            _1322 <= _1308;
        3:
            _1322 <= _1312;
        4:
            _1322 <= _1314;
        5:
            _1322 <= _854;
        6:
            _1322 <= _1318;
        7:
            _1322 <= _1321;
        8:
            _1322 <= _763;
        9:
            _1322 <= _766;
        10:
            _1322 <= _769;
        11:
            _1322 <= _772;
        12:
            _1322 <= _751;
        13:
            _1322 <= _754;
        14:
            _1322 <= _757;
        default:
            _1322 <= _760;
        endcase
    end
    assign _1324 = _1322 ^ _1323;
    assign _1294 = _1027[57:42];
    assign _1296 = _1294 == _2232;
    assign _1285 = _1087[57:42];
    assign _1286 = { gnd,
                     _1285 };
    assign _1287 = _1286 + _1274;
    always @(posedge _379) begin
        if (_377)
            _1290 <= _1770;
        else
            _1290 <= _1287;
    end
    assign _1291 = _1290 < _1069;
    assign _1292 = ~ _1291;
    assign _1281 = _1027[41:26];
    assign _1283 = _1281 == _1813;
    assign _1247 = _1091[0:0];
    assign _1267 = _1247 ? _1266 : _558;
    assign _1226 = _1091[1:1];
    assign _1246 = _1226 ? _1245 : _558;
    assign _1268 = _1246 < _1267;
    assign _1269 = _1268 ? _1267 : _1246;
    assign _1203 = _1091[2:2];
    assign _1223 = _1203 ? _1222 : _558;
    assign _1182 = _1091[3:3];
    assign _1202 = _1182 ? _1201 : _558;
    assign _1224 = _1202 < _1223;
    assign _1225 = _1224 ? _1223 : _1202;
    assign _1270 = _1225 < _1269;
    assign _1271 = _1270 ? _1269 : _1225;
    assign _1157 = _1091[4:4];
    assign _1177 = _1157 ? _1176 : _558;
    assign _1136 = _1091[5:5];
    assign _1156 = _1136 ? _1155 : _558;
    assign _1178 = _1156 < _1177;
    assign _1179 = _1178 ? _1177 : _1156;
    assign _1113 = _1091[6:6];
    assign _1133 = _1113 ? _1132 : _558;
    assign _1091 = _1087[23:16];
    assign _1092 = _1091[7:7];
    assign _1112 = _1092 ? _1111 : _558;
    assign _1134 = _1112 < _1133;
    assign _1135 = _1134 ? _1133 : _1112;
    assign _1180 = _1135 < _1179;
    assign _1181 = _1180 ? _1179 : _1135;
    assign _1272 = _1181 < _1271;
    assign _1273 = _1272 ? _1271 : _1181;
    assign _1274 = { _1715,
                     _1273 };
    assign _1087 = _1086[175:64];
    assign _1088 = _1087[41:26];
    assign _1089 = { gnd,
                     _1088 };
    assign _1275 = _1089 + _1274;
    always @(posedge _379) begin
        if (_377)
            _1278 <= _1770;
        else
            _1278 <= _1275;
    end
    assign _1069 = { gnd,
                     _1066 };
    assign _1279 = _1069 < _1278;
    assign _1280 = ~ _1279;
    assign _1284 = _1280 | _1283;
    assign _1293 = _1284 & _1292;
    assign _1056 = _1027[25:24];
    always @* begin
        case (_1056)
        0:
            _1066 <= _1059;
        1:
            _1066 <= _1062;
        2:
            _1066 <= _1065;
        default:
            _1066 <= _1065;
        endcase
    end
    assign _1068 = _1066 == _2232;
    assign _1297 = _1068 ? _1296 : _1293;
    assign _1050 = f_changed_all & f_chgmask0;
    assign _1052 = _1050 == _413;
    assign _1053 = ~ _1052;
    assign _1041 = f_chgmask0 == _413;
    assign _1054 = _1041 | _1053;
    assign _1034 = _1027[7:0];
    assign _1032 = _1027[15:8];
    assign _1033 = _1031 ^ _1032;
    assign _1035 = _1033 & _1034;
    assign _1037 = _1035 == _413;
    assign _1015 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    assign _5114 = f_beat + _588;
    assign _5110 = _3846 ? _558 : f_beat;
    assign _5105 = f_policy == _2280;
    assign _5107 = _5105 ? _558 : f_beat;
    assign _2186 = f_changed_all & f_watch;
    assign _2188 = _2186 == _413;
    assign _2189 = ~ _2188;
    assign _2184 = ~ _1830;
    assign _2185 = f_in_eval & _2184;
    assign f_unexp_now = _2185 & _2189;
    assign _3202 = ~ f_amb_now;
    assign _3203 = _2183 & _3202;
    assign _3205 = _3203 ? _1968 : _3201;
    assign _3206 = _1830 ? _3201 : _3205;
    assign _3201 = _1831 ? _1966 : _2181;
    assign _3199 = _1003 == _2280;
    assign _3207 = _3199 ? _3206 : _3201;
    assign _116 = _3207;
    always @(posedge _379) begin
        if (_377)
            _2181 <= _1966;
        else
            _2181 <= _116;
    end
    assign _2182 = ~ _2181;
    assign _5096 = 16'b0000000000000001;
    assign _5097 = _1059 + _5096;
    assign _5093 = _1059 == _2232;
    assign _5094 = ~ _5093;
    assign _5095 = _5054 & _5094;
    assign _5098 = _5095 ? _5097 : _1059;
    assign _5038 = _1380[26:24];
    assign _5036 = _1397[93:91];
    assign _5035 = _1391[93:91];
    assign _5034 = _1385[93:91];
    assign _5033 = _1027[93:91];
    assign _1686 = f_chgmask2 & f_multi_eff;
    assign _1688 = _1686 == _413;
    assign _1679 = _1636 == _2232;
    assign _1675 = _1636 == _1813;
    assign _1676 = _1675 & _1656;
    assign _1673 = _1572 == _1632;
    assign _1677 = _1673 | _1676;
    assign _1680 = _1571 ? _1679 : _1677;
    assign _1670 = _1317[3:0];
    assign _1672 = _1670 == _2218;
    assign _1681 = _1672 | _1680;
    assign _1668 = _1636 == _2232;
    assign _1664 = _1636 == _1813;
    assign _1665 = _1664 & _1656;
    assign _1662 = _1572 == _1632;
    assign _1666 = _1662 | _1665;
    assign _1669 = _1571 ? _1668 : _1666;
    assign _1660 = _1623 == _2232;
    always @(posedge _379) begin
        if (_377)
            _1654 <= _558;
        else
            _1654 <= _1615;
    end
    assign _1655 = { _2250,
                     _1654 };
    assign _1656 = _1569 < _1655;
    assign _1650 = _1623 == _1813;
    assign _1657 = _1650 & _1656;
    assign _1648 = _1572 == _1620;
    assign _1658 = _1648 | _1657;
    assign _1661 = _1571 ? _1660 : _1658;
    assign _1647 = _1391[104:103];
    always @* begin
        case (_1647)
        0:
            _1682 <= vdd;
        1:
            _1682 <= _1661;
        2:
            _1682 <= _1669;
        default:
            _1682 <= _1681;
        endcase
    end
    assign _1646 = ~ _1330;
    assign _1683 = _1646 | _1682;
    assign _1643 = _1391[62:62];
    assign _1641 = _1391[61:58];
    always @* begin
        case (_1641)
        0:
            _1642 <= vdd;
        1:
            _1642 <= _1304;
        2:
            _1642 <= _1308;
        3:
            _1642 <= _1312;
        4:
            _1642 <= _1314;
        5:
            _1642 <= _854;
        6:
            _1642 <= _1318;
        7:
            _1642 <= _1321;
        8:
            _1642 <= _763;
        9:
            _1642 <= _766;
        10:
            _1642 <= _769;
        11:
            _1642 <= _772;
        12:
            _1642 <= _751;
        13:
            _1642 <= _754;
        14:
            _1642 <= _757;
        default:
            _1642 <= _760;
        endcase
    end
    assign _1644 = _1642 ^ _1643;
    assign _1636 = _1391[57:42];
    assign _1638 = _1636 == _2232;
    assign _1627 = _1573[57:42];
    assign _1628 = { gnd,
                     _1627 };
    assign _1629 = _1628 + _1616;
    always @(posedge _379) begin
        if (_377)
            _1632 <= _1770;
        else
            _1632 <= _1629;
    end
    assign _1633 = _1632 < _1572;
    assign _1634 = ~ _1633;
    assign _1623 = _1391[41:26];
    assign _1625 = _1623 == _1813;
    assign _1607 = _1577[0:0];
    assign _1609 = _1607 ? _1266 : _558;
    assign _1604 = _1577[1:1];
    assign _1606 = _1604 ? _1245 : _558;
    assign _1610 = _1606 < _1609;
    assign _1611 = _1610 ? _1609 : _1606;
    assign _1599 = _1577[2:2];
    assign _1601 = _1599 ? _1222 : _558;
    assign _1596 = _1577[3:3];
    assign _1598 = _1596 ? _1201 : _558;
    assign _1602 = _1598 < _1601;
    assign _1603 = _1602 ? _1601 : _1598;
    assign _1612 = _1603 < _1611;
    assign _1613 = _1612 ? _1611 : _1603;
    assign _1589 = _1577[4:4];
    assign _1591 = _1589 ? _1176 : _558;
    assign _1586 = _1577[5:5];
    assign _1588 = _1586 ? _1155 : _558;
    assign _1592 = _1588 < _1591;
    assign _1593 = _1592 ? _1591 : _1588;
    assign _1581 = _1577[6:6];
    assign _1583 = _1581 ? _1132 : _558;
    assign _1577 = _1573[23:16];
    assign _1578 = _1577[7:7];
    assign _1580 = _1578 ? _1111 : _558;
    assign _1584 = _1580 < _1583;
    assign _1585 = _1584 ? _1583 : _1580;
    assign _1594 = _1585 < _1593;
    assign _1595 = _1594 ? _1593 : _1585;
    assign _1614 = _1595 < _1613;
    assign _1615 = _1614 ? _1613 : _1595;
    assign _1616 = { _1715,
                     _1615 };
    assign _1573 = _1086[399:288];
    assign _1574 = _1573[41:26];
    assign _1575 = { gnd,
                     _1574 };
    assign _1617 = _1575 + _1616;
    always @(posedge _379) begin
        if (_377)
            _1620 <= _1770;
        else
            _1620 <= _1617;
    end
    assign _1572 = { gnd,
                     _1569 };
    assign _1621 = _1572 < _1620;
    assign _1622 = ~ _1621;
    assign _1626 = _1622 | _1625;
    assign _1635 = _1626 & _1634;
    assign _1568 = _1391[25:24];
    always @* begin
        case (_1568)
        0:
            _1569 <= _1059;
        1:
            _1569 <= _1062;
        2:
            _1569 <= _1065;
        default:
            _1569 <= _1065;
        endcase
    end
    assign _1571 = _1569 == _2232;
    assign _1639 = _1571 ? _1638 : _1635;
    assign _1562 = f_changed_all & f_chgmask2;
    assign _1564 = _1562 == _413;
    assign _1565 = ~ _1564;
    assign _1561 = f_chgmask2 == _413;
    assign _1566 = _1561 | _1565;
    assign _1555 = _1391[7:0];
    assign _1553 = _1391[15:8];
    assign _1554 = _1031 ^ _1553;
    assign _1556 = _1554 & _1555;
    assign _1558 = _1556 == _413;
    assign _1559 = f_valid2 & _1558;
    assign _1567 = _1559 & _1566;
    assign _1640 = _1567 & _1639;
    assign _1645 = _1640 & _1644;
    assign _1684 = _1645 & _1683;
    assign _1685 = f_in_eval & _1684;
    assign _1689 = _1685 & _1688;
    assign f_fire2 = _1689 & _1412;
    assign _1834 = f_fire2 ? _2280 : _2195;
    assign _1411 = f_policy == _2279;
    assign f_chgmask3 = _1397[23:16];
    assign f_valid3 = _1397[111:111];
    assign _1401 = f_valid3 ? f_chgmask3 : _413;
    assign f_chgmask2 = _1391[23:16];
    assign f_valid2 = _1391[111:111];
    assign _1395 = f_valid2 ? f_chgmask2 : _413;
    assign _1389 = f_valid1 ? f_chgmask1 : _413;
    assign f_chgmask0 = _1027[23:16];
    assign _1383 = f_valid0 ? f_chgmask0 : _413;
    assign f_watch = _1380[57:50];
    assign _1384 = f_watch | _1383;
    assign _1390 = _1384 | _1389;
    assign _1396 = _1390 | _1395;
    assign f_relevant = _1396 | _1401;
    assign _1403 = f_multi_eff & f_relevant;
    assign _1405 = _1403 == _413;
    assign _1406 = ~ _1405;
    assign f_amb_now = f_in_eval & _1406;
    assign _1408 = ~ f_amb_now;
    assign _1412 = _1408 | _1411;
    assign _1374 = _1044 & f_chg_now;
    assign _3212 = _1044 & f_chg_now;
    assign _3213 = _1373 | _3212;
    assign _3209 = _1003 == _2280;
    assign _3211 = _3209 ? _413 : _1373;
    assign _3208 = _1003 == _2279;
    assign _3214 = _3208 ? _3213 : _3211;
    assign _3216 = _2061 ? _413 : _3214;
    assign _117 = _3216;
    always @(posedge _379) begin
        if (_377)
            _1373 <= _413;
        else
            _1373 <= _117;
    end
    assign f_multi_eff = _1373 | _1374;
    assign _1547 = f_chgmask1 & f_multi_eff;
    assign _1549 = _1547 == _413;
    assign _1540 = _1497 == _2232;
    assign _1536 = _1497 == _1813;
    assign _1537 = _1536 & _1517;
    assign _1534 = _1433 == _1493;
    assign _1538 = _1534 | _1537;
    assign _1541 = _1432 ? _1540 : _1538;
    assign _1531 = _1317[3:0];
    assign _1533 = _1531 == _2218;
    assign _1542 = _1533 | _1541;
    assign _1529 = _1497 == _2232;
    assign _1525 = _1497 == _1813;
    assign _1526 = _1525 & _1517;
    assign _1523 = _1433 == _1493;
    assign _1527 = _1523 | _1526;
    assign _1530 = _1432 ? _1529 : _1527;
    assign _1521 = _1484 == _2232;
    always @(posedge _379) begin
        if (_377)
            _1515 <= _558;
        else
            _1515 <= _1476;
    end
    assign _1516 = { _2250,
                     _1515 };
    assign _1517 = _1430 < _1516;
    assign _1511 = _1484 == _1813;
    assign _1518 = _1511 & _1517;
    assign _1509 = _1433 == _1481;
    assign _1519 = _1509 | _1518;
    assign _1522 = _1432 ? _1521 : _1519;
    assign _1508 = _1385[104:103];
    always @* begin
        case (_1508)
        0:
            _1543 <= vdd;
        1:
            _1543 <= _1522;
        2:
            _1543 <= _1530;
        default:
            _1543 <= _1542;
        endcase
    end
    assign _119 = host_role;
    assign _3217 = _2061 ? _119 : _1328;
    assign _120 = _3217;
    always @(posedge _379) begin
        if (_377)
            _1328 <= _2923;
        else
            _1328 <= _120;
    end
    assign _1330 = _1328 == _2280;
    assign _1507 = ~ _1330;
    assign _1544 = _1507 | _1543;
    assign _1504 = _1385[62:62];
    assign _3221 = _742 ? _1968 : _3219;
    assign _3219 = _712 ? _1968 : _760;
    assign _3222 = _697 ? _3221 : _3219;
    assign _3224 = _599 ? _1966 : _3222;
    assign _3226 = _597 ? _1966 : _3224;
    assign _121 = _3226;
    always @(posedge _379) begin
        if (_377)
            _760 <= _1966;
        else
            _760 <= _121;
    end
    assign _3233 = _3232 ^ _126;
    assign _3234 = _3233 & _124;
    assign _3236 = _3234 == _1813;
    assign _3227 = ~ _278;
    assign _3237 = _3227 & _3236;
    assign _3239 = _3237 ? _1968 : _757;
    assign _3240 = _887 ? _3239 : _757;
    assign _3241 = _742 ? _757 : _3240;
    assign _3242 = _697 ? _3241 : _757;
    assign _3244 = _599 ? _1966 : _3242;
    assign _3246 = _597 ? _1966 : _3244;
    assign _122 = _3246;
    always @(posedge _379) begin
        if (_377)
            _757 <= _1966;
        else
            _757 <= _122;
    end
    assign _124 = host_lane1_sync_mask;
    assign _126 = host_lane1_sync;
    assign _3284 = g_crc[31:16];
    assign _3285 = _3284 ^ _126;
    assign _3286 = _3285 & _124;
    assign _3288 = _3286 == _1813;
    assign _3259 = _733 == _3258;
    assign _3260 = ~ _3259;
    assign _3262 = _3253 ? _3261 : g_crc_bad;
    assign _3263 = _887 ? _3262 : g_crc_bad;
    assign _3264 = _742 ? g_crc_bad : _3263;
    assign _3265 = _697 ? _3264 : g_crc_bad;
    assign _3267 = _599 ? _1966 : _3265;
    assign _127 = _3267;
    always @(posedge _379) begin
        if (_377)
            g_crc_bad <= _1966;
        else
            g_crc_bad <= _127;
    end
    assign _3261 = g_crc_bad | _3260;
    assign _3278 = ~ _3261;
    assign _3276 = 6'b000001;
    assign _3277 = g_left == _3276;
    assign _3279 = _3277 ? _3278 : _754;
    assign _3280 = _3253 ? _3279 : _754;
    assign _3281 = _887 ? _3280 : _754;
    assign _3282 = _742 ? _754 : _3281;
    assign _3283 = _697 ? _3282 : _754;
    assign _3271 = ~ _597;
    assign _3269 = ~ _599;
    assign _3268 = _917 & _278;
    assign _3270 = _3268 & _3269;
    assign _3272 = _3270 & _3271;
    assign _128 = _3272;
    always @(posedge _379) begin
        if (_377)
            g_resid_chk <= _1966;
        else
            g_resid_chk <= _128;
    end
    assign _3289 = g_resid_chk ? _3288 : _3283;
    assign _3291 = _599 ? _1966 : _3289;
    assign _3293 = _597 ? _1966 : _3291;
    assign _129 = _3293;
    always @(posedge _379) begin
        if (_377)
            _754 <= _1966;
        else
            _754 <= _129;
    end
    assign _3297 = _587 ? _1968 : _3295;
    assign _3295 = _556 ? _1968 : _772;
    assign _3298 = _541 ? _3297 : _3295;
    assign _3300 = _440 ? _1966 : _3298;
    assign _3302 = _438 ? _1966 : _3300;
    assign _130 = _3302;
    always @(posedge _379) begin
        if (_377)
            _772 <= _1966;
        else
            _772 <= _130;
    end
    assign _3309 = _3308 ^ _135;
    assign _3310 = _3309 & _133;
    assign _3312 = _3310 == _1813;
    assign _3303 = ~ _331;
    assign _3313 = _3303 & _3312;
    assign _3315 = _3313 ? _1968 : _769;
    assign _3316 = _775 ? _3315 : _769;
    assign _3317 = _587 ? _769 : _3316;
    assign _3318 = _541 ? _3317 : _769;
    assign _3320 = _440 ? _1966 : _3318;
    assign _3322 = _438 ? _1966 : _3320;
    assign _131 = _3322;
    always @(posedge _379) begin
        if (_377)
            _769 <= _1966;
        else
            _769 <= _131;
    end
    assign _133 = host_lane0_sync_mask;
    assign _135 = host_lane0_sync;
    assign _3360 = g_crc_0[31:16];
    assign _3361 = _3360 ^ _135;
    assign _3362 = _3361 & _133;
    assign _3364 = _3362 == _1813;
    assign _3335 = _577 == _3334;
    assign _3336 = ~ _3335;
    assign _3338 = _3329 ? _3337 : g_crc_bad_0;
    assign _3339 = _775 ? _3338 : g_crc_bad_0;
    assign _3340 = _587 ? g_crc_bad_0 : _3339;
    assign _3341 = _541 ? _3340 : g_crc_bad_0;
    assign _3343 = _440 ? _1966 : _3341;
    assign _136 = _3343;
    always @(posedge _379) begin
        if (_377)
            g_crc_bad_0 <= _1966;
        else
            g_crc_bad_0 <= _136;
    end
    assign _3337 = g_crc_bad_0 | _3336;
    assign _3354 = ~ _3337;
    assign _3353 = g_left_0 == _3276;
    assign _3355 = _3353 ? _3354 : _766;
    assign _3356 = _3329 ? _3355 : _766;
    assign _3357 = _775 ? _3356 : _766;
    assign _3358 = _587 ? _766 : _3357;
    assign _3359 = _541 ? _3358 : _766;
    assign _3347 = ~ _438;
    assign _3345 = ~ _440;
    assign _3344 = _805 & _331;
    assign _3346 = _3344 & _3345;
    assign _3348 = _3346 & _3347;
    assign _137 = _3348;
    always @(posedge _379) begin
        if (_377)
            g_resid_chk_0 <= _1966;
        else
            g_resid_chk_0 <= _137;
    end
    assign _3365 = g_resid_chk_0 ? _3364 : _3359;
    assign _3367 = _440 ? _1966 : _3365;
    assign _3369 = _438 ? _1966 : _3367;
    assign _138 = _3369;
    always @(posedge _379) begin
        if (_377)
            _766 <= _1966;
        else
            _766 <= _138;
    end
    assign _140 = host_match_addr;
    assign _1320 = _140[6:0];
    assign _1319 = _1311[7:1];
    assign _1321 = _1319 == _1320;
    assign _1316 = 16'b1010110011100001;
    assign _3374 = _1317[10:10];
    assign _3373 = _1317[12:12];
    assign _3375 = _3373 ^ _3374;
    assign _3372 = _1317[13:13];
    assign _3376 = _3372 ^ _3375;
    assign _3371 = _1317[15:15];
    assign _3377 = _3371 ^ _3376;
    assign _3370 = _1317[14:0];
    assign _3378 = { _3370,
                     _3377 };
    assign _141 = _3378;
    always @(posedge _379) begin
        if (_377)
            _1317 <= _1316;
        else
            _1317 <= _141;
    end
    assign _1318 = _1317[0:0];
    assign _853 = 6'b100000;
    assign _3395 = 6'b000000;
    assign _3391 = _145 + _3276;
    assign _3389 = _145 - _3276;
    assign _3392 = _2712 ? _3391 : _3389;
    assign _2710 = _145 == _3395;
    assign _2719 = ~ _2710;
    assign _143 = host_rx_pop;
    assign _2720 = _143 & _2719;
    assign _2711 = ~ _854;
    assign _3385 = ~ _3384;
    assign _3381 = _1000 | f_eng_push;
    assign _3379 = _886 | _964;
    assign _3380 = _852 | _3379;
    assign _3382 = _3380 | _3381;
    assign _3386 = _3382 & _3385;
    assign f_rx_push = _3386;
    assign _2712 = f_rx_push & _2711;
    assign _3387 = _2712 ^ _2720;
    assign _3393 = _3387 ? _3392 : _145;
    always @(posedge _379) begin
        if (_377)
            _3396 <= _3395;
        else
            _3396 <= _3393;
    end
    assign _145 = _3396;
    assign _854 = _145 == _853;
    assign _1312 = _1311[0:0];
    assign _3613 = _1307[7:1];
    assign _3614 = { vdd,
                     _3613 };
    assign _3611 = _3603[7:7];
    assign _3610 = _3603[6:6];
    assign _3609 = _3603[5:5];
    assign _3608 = _3603[4:4];
    assign _3607 = _3603[3:3];
    assign _3606 = _3603[2:2];
    assign _3605 = _3603[1:1];
    assign _3604 = _3603[0:0];
    assign _3612 = { _3604,
                     _3605,
                     _3606,
                     _3607,
                     _3608,
                     _3609,
                     _3610,
                     _3611 };
    assign _3603 = _1314 ? _875 : _3601;
    always @* begin
        case (_1924)
        0:
            _3615 <= _1307;
        1:
            _3615 <= _3603;
        2:
            _3615 <= _3612;
        default:
            _3615 <= _3614;
        endcase
    end
    assign _3616 = _1831 ? _3615 : _1307;
    assign _146 = _3616;
    always @(posedge _379) begin
        if (_377)
            _1307 <= _413;
        else
            _1307 <= _146;
    end
    assign _1308 = _1307[0:0];
    assign _3627 = 8'b00001000;
    assign _3626 = 8'b00000111;
    assign _3625 = _1302 - _879;
    assign _3622 = _1380[30:29];
    assign _3620 = _1397[99:98];
    assign _3619 = _1391[99:98];
    assign _3618 = _1385[99:98];
    assign _3617 = _1027[99:98];
    always @* begin
        case (f_winner)
        0:
            _3621 <= _3617;
        1:
            _3621 <= _3618;
        2:
            _3621 <= _3619;
        default:
            _3621 <= _3620;
        endcase
    end
    assign _3623 = _1011 ? _3622 : _3621;
    always @* begin
        case (_3623)
        0:
            _3628 <= _1302;
        1:
            _3628 <= _3625;
        2:
            _3628 <= _3626;
        default:
            _3628 <= _3627;
        endcase
    end
    assign _3629 = _1831 ? _3628 : _1302;
    assign _147 = _3629;
    always @(posedge _379) begin
        if (_377)
            _1302 <= _413;
        else
            _1302 <= _147;
    end
    assign _1304 = _1302 == _413;
    assign _1502 = _1385[61:58];
    always @* begin
        case (_1502)
        0:
            _1503 <= vdd;
        1:
            _1503 <= _1304;
        2:
            _1503 <= _1308;
        3:
            _1503 <= _1312;
        4:
            _1503 <= _1314;
        5:
            _1503 <= _854;
        6:
            _1503 <= _1318;
        7:
            _1503 <= _1321;
        8:
            _1503 <= _763;
        9:
            _1503 <= _766;
        10:
            _1503 <= _769;
        11:
            _1503 <= _772;
        12:
            _1503 <= _751;
        13:
            _1503 <= _754;
        14:
            _1503 <= _757;
        default:
            _1503 <= _760;
        endcase
    end
    assign _1505 = _1503 ^ _1504;
    assign _1497 = _1385[57:42];
    assign _1499 = _1497 == _2232;
    assign _1488 = _1434[57:42];
    assign _1489 = { gnd,
                     _1488 };
    assign _1490 = _1489 + _1477;
    always @(posedge _379) begin
        if (_377)
            _1493 <= _1770;
        else
            _1493 <= _1490;
    end
    assign _1494 = _1493 < _1433;
    assign _1495 = ~ _1494;
    assign _1484 = _1385[41:26];
    assign _1486 = _1484 == _1813;
    assign _1262 = _1258 + _588;
    assign _3644 = _1258 + _588;
    assign _3640 = _1258 == _2028;
    assign _3641 = ~ _3640;
    assign _3638 = _1044[0:0];
    assign _3642 = _3638 & _3641;
    assign _3645 = _3642 ? _3644 : _1258;
    assign _3635 = _1044[0:0];
    assign _3636 = ~ _3635;
    assign _3634 = f_chg_now[0:0];
    assign _3637 = _3634 & _3636;
    assign _3647 = _3637 ? _588 : _3645;
    assign _3631 = _1003 == _2280;
    assign _3633 = _3631 ? _558 : _1258;
    assign _3630 = _1003 == _2279;
    assign _3648 = _3630 ? _3647 : _3633;
    assign _148 = _3648;
    always @(posedge _379) begin
        if (_377)
            _1258 <= _558;
        else
            _1258 <= _148;
    end
    assign _1260 = _1258 == _2028;
    assign _1263 = _1260 ? _1258 : _1262;
    assign _1253 = _1044[0:0];
    assign _1254 = ~ _1253;
    assign _1252 = f_chg_now[0:0];
    assign _1255 = _1252 & _1254;
    assign _1265 = _1255 ? _588 : _1263;
    assign _1249 = f_changed_all[0:0];
    assign _1250 = f_in_fetch & _1249;
    assign _1266 = _1250 ? _1265 : _558;
    assign _1468 = _1438[0:0];
    assign _1470 = _1468 ? _1266 : _558;
    assign _1241 = _1237 + _588;
    assign _3663 = _1237 + _588;
    assign _3659 = _1237 == _2028;
    assign _3660 = ~ _3659;
    assign _3657 = _1044[1:1];
    assign _3661 = _3657 & _3660;
    assign _3664 = _3661 ? _3663 : _1237;
    assign _3654 = _1044[1:1];
    assign _3655 = ~ _3654;
    assign _3653 = f_chg_now[1:1];
    assign _3656 = _3653 & _3655;
    assign _3666 = _3656 ? _588 : _3664;
    assign _3650 = _1003 == _2280;
    assign _3652 = _3650 ? _558 : _1237;
    assign _3649 = _1003 == _2279;
    assign _3667 = _3649 ? _3666 : _3652;
    assign _149 = _3667;
    always @(posedge _379) begin
        if (_377)
            _1237 <= _558;
        else
            _1237 <= _149;
    end
    assign _1239 = _1237 == _2028;
    assign _1242 = _1239 ? _1237 : _1241;
    assign _1232 = _1044[1:1];
    assign _1233 = ~ _1232;
    assign _1231 = f_chg_now[1:1];
    assign _1234 = _1231 & _1233;
    assign _1244 = _1234 ? _588 : _1242;
    assign _1228 = f_changed_all[1:1];
    assign _1229 = f_in_fetch & _1228;
    assign _1245 = _1229 ? _1244 : _558;
    assign _1465 = _1438[1:1];
    assign _1467 = _1465 ? _1245 : _558;
    assign _1471 = _1467 < _1470;
    assign _1472 = _1471 ? _1470 : _1467;
    assign _1218 = _1214 + _588;
    assign _3682 = _1214 + _588;
    assign _3678 = _1214 == _2028;
    assign _3679 = ~ _3678;
    assign _3676 = _1044[2:2];
    assign _3680 = _3676 & _3679;
    assign _3683 = _3680 ? _3682 : _1214;
    assign _3673 = _1044[2:2];
    assign _3674 = ~ _3673;
    assign _3672 = f_chg_now[2:2];
    assign _3675 = _3672 & _3674;
    assign _3685 = _3675 ? _588 : _3683;
    assign _3669 = _1003 == _2280;
    assign _3671 = _3669 ? _558 : _1214;
    assign _3668 = _1003 == _2279;
    assign _3686 = _3668 ? _3685 : _3671;
    assign _150 = _3686;
    always @(posedge _379) begin
        if (_377)
            _1214 <= _558;
        else
            _1214 <= _150;
    end
    assign _1216 = _1214 == _2028;
    assign _1219 = _1216 ? _1214 : _1218;
    assign _1209 = _1044[2:2];
    assign _1210 = ~ _1209;
    assign _1208 = f_chg_now[2:2];
    assign _1211 = _1208 & _1210;
    assign _1221 = _1211 ? _588 : _1219;
    assign _1205 = f_changed_all[2:2];
    assign _1206 = f_in_fetch & _1205;
    assign _1222 = _1206 ? _1221 : _558;
    assign _1460 = _1438[2:2];
    assign _1462 = _1460 ? _1222 : _558;
    assign _1197 = _1193 + _588;
    assign _3701 = _1193 + _588;
    assign _3697 = _1193 == _2028;
    assign _3698 = ~ _3697;
    assign _3695 = _1044[3:3];
    assign _3699 = _3695 & _3698;
    assign _3702 = _3699 ? _3701 : _1193;
    assign _3692 = _1044[3:3];
    assign _3693 = ~ _3692;
    assign _3691 = f_chg_now[3:3];
    assign _3694 = _3691 & _3693;
    assign _3704 = _3694 ? _588 : _3702;
    assign _3688 = _1003 == _2280;
    assign _3690 = _3688 ? _558 : _1193;
    assign _3687 = _1003 == _2279;
    assign _3705 = _3687 ? _3704 : _3690;
    assign _151 = _3705;
    always @(posedge _379) begin
        if (_377)
            _1193 <= _558;
        else
            _1193 <= _151;
    end
    assign _1195 = _1193 == _2028;
    assign _1198 = _1195 ? _1193 : _1197;
    assign _1188 = _1044[3:3];
    assign _1189 = ~ _1188;
    assign _1187 = f_chg_now[3:3];
    assign _1190 = _1187 & _1189;
    assign _1200 = _1190 ? _588 : _1198;
    assign _1184 = f_changed_all[3:3];
    assign _1185 = f_in_fetch & _1184;
    assign _1201 = _1185 ? _1200 : _558;
    assign _1457 = _1438[3:3];
    assign _1459 = _1457 ? _1201 : _558;
    assign _1463 = _1459 < _1462;
    assign _1464 = _1463 ? _1462 : _1459;
    assign _1473 = _1464 < _1472;
    assign _1474 = _1473 ? _1472 : _1464;
    assign _1172 = _1168 + _588;
    assign _3720 = _1168 + _588;
    assign _3716 = _1168 == _2028;
    assign _3717 = ~ _3716;
    assign _3714 = _1044[4:4];
    assign _3718 = _3714 & _3717;
    assign _3721 = _3718 ? _3720 : _1168;
    assign _3711 = _1044[4:4];
    assign _3712 = ~ _3711;
    assign _3710 = f_chg_now[4:4];
    assign _3713 = _3710 & _3712;
    assign _3723 = _3713 ? _588 : _3721;
    assign _3707 = _1003 == _2280;
    assign _3709 = _3707 ? _558 : _1168;
    assign _3706 = _1003 == _2279;
    assign _3724 = _3706 ? _3723 : _3709;
    assign _152 = _3724;
    always @(posedge _379) begin
        if (_377)
            _1168 <= _558;
        else
            _1168 <= _152;
    end
    assign _1170 = _1168 == _2028;
    assign _1173 = _1170 ? _1168 : _1172;
    assign _1163 = _1044[4:4];
    assign _1164 = ~ _1163;
    assign _1162 = f_chg_now[4:4];
    assign _1165 = _1162 & _1164;
    assign _1175 = _1165 ? _588 : _1173;
    assign _1159 = f_changed_all[4:4];
    assign _1160 = f_in_fetch & _1159;
    assign _1176 = _1160 ? _1175 : _558;
    assign _1450 = _1438[4:4];
    assign _1452 = _1450 ? _1176 : _558;
    assign _1151 = _1147 + _588;
    assign _3739 = _1147 + _588;
    assign _3735 = _1147 == _2028;
    assign _3736 = ~ _3735;
    assign _3733 = _1044[5:5];
    assign _3737 = _3733 & _3736;
    assign _3740 = _3737 ? _3739 : _1147;
    assign _3730 = _1044[5:5];
    assign _3731 = ~ _3730;
    assign _3729 = f_chg_now[5:5];
    assign _3732 = _3729 & _3731;
    assign _3742 = _3732 ? _588 : _3740;
    assign _3726 = _1003 == _2280;
    assign _3728 = _3726 ? _558 : _1147;
    assign _3725 = _1003 == _2279;
    assign _3743 = _3725 ? _3742 : _3728;
    assign _153 = _3743;
    always @(posedge _379) begin
        if (_377)
            _1147 <= _558;
        else
            _1147 <= _153;
    end
    assign _1149 = _1147 == _2028;
    assign _1152 = _1149 ? _1147 : _1151;
    assign _1142 = _1044[5:5];
    assign _1143 = ~ _1142;
    assign _1141 = f_chg_now[5:5];
    assign _1144 = _1141 & _1143;
    assign _1154 = _1144 ? _588 : _1152;
    assign _1138 = f_changed_all[5:5];
    assign _1139 = f_in_fetch & _1138;
    assign _1155 = _1139 ? _1154 : _558;
    assign _1447 = _1438[5:5];
    assign _1449 = _1447 ? _1155 : _558;
    assign _1453 = _1449 < _1452;
    assign _1454 = _1453 ? _1452 : _1449;
    assign _1128 = _1124 + _588;
    assign _3758 = _1124 + _588;
    assign _3754 = _1124 == _2028;
    assign _3755 = ~ _3754;
    assign _3752 = _1044[6:6];
    assign _3756 = _3752 & _3755;
    assign _3759 = _3756 ? _3758 : _1124;
    assign _3749 = _1044[6:6];
    assign _3750 = ~ _3749;
    assign _3748 = f_chg_now[6:6];
    assign _3751 = _3748 & _3750;
    assign _3761 = _3751 ? _588 : _3759;
    assign _3745 = _1003 == _2280;
    assign _3747 = _3745 ? _558 : _1124;
    assign _3744 = _1003 == _2279;
    assign _3762 = _3744 ? _3761 : _3747;
    assign _154 = _3762;
    always @(posedge _379) begin
        if (_377)
            _1124 <= _558;
        else
            _1124 <= _154;
    end
    assign _1126 = _1124 == _2028;
    assign _1129 = _1126 ? _1124 : _1128;
    assign _1119 = _1044[6:6];
    assign _1120 = ~ _1119;
    assign _1118 = f_chg_now[6:6];
    assign _1121 = _1118 & _1120;
    assign _1131 = _1121 ? _588 : _1129;
    assign _1115 = f_changed_all[6:6];
    assign _1116 = f_in_fetch & _1115;
    assign _1132 = _1116 ? _1131 : _558;
    assign _1442 = _1438[6:6];
    assign _1444 = _1442 ? _1132 : _558;
    assign _1107 = _1103 + _588;
    assign _3777 = _1103 + _588;
    assign _3773 = _1103 == _2028;
    assign _3774 = ~ _3773;
    assign _3771 = _1044[7:7];
    assign _3775 = _3771 & _3774;
    assign _3778 = _3775 ? _3777 : _1103;
    assign _3768 = _1044[7:7];
    assign _3769 = ~ _3768;
    assign _3767 = f_chg_now[7:7];
    assign _3770 = _3767 & _3769;
    assign _3780 = _3770 ? _588 : _3778;
    assign _3764 = _1003 == _2280;
    assign _3766 = _3764 ? _558 : _1103;
    assign _3763 = _1003 == _2279;
    assign _3781 = _3763 ? _3780 : _3766;
    assign _155 = _3781;
    always @(posedge _379) begin
        if (_377)
            _1103 <= _558;
        else
            _1103 <= _155;
    end
    assign _1105 = _1103 == _2028;
    assign _1108 = _1105 ? _1103 : _1107;
    assign _1098 = _1044[7:7];
    assign _1099 = ~ _1098;
    assign _1097 = f_chg_now[7:7];
    assign _1100 = _1097 & _1099;
    assign _1110 = _1100 ? _588 : _1108;
    assign _1094 = f_changed_all[7:7];
    assign _1095 = f_in_fetch & _1094;
    assign _1111 = _1095 ? _1110 : _558;
    assign _1438 = _1434[23:16];
    assign _1439 = _1438[7:7];
    assign _1441 = _1439 ? _1111 : _558;
    assign _1445 = _1441 < _1444;
    assign _1446 = _1445 ? _1444 : _1441;
    assign _1455 = _1446 < _1454;
    assign _1456 = _1455 ? _1454 : _1446;
    assign _1475 = _1456 < _1474;
    assign _1476 = _1475 ? _1474 : _1456;
    assign _1477 = { _1715,
                     _1476 };
    assign _3784 = f_beat == _588;
    assign _3785 = _3784 ? _371 : _1025;
    assign _3782 = _1003 == _2279;
    assign _3786 = _3782 ? _3785 : _1025;
    assign _156 = _3786;
    always @(posedge _379) begin
        if (_377)
            _1025 <= _1015;
        else
            _1025 <= _156;
    end
    assign _1083 = f_beat == _588;
    assign _1084 = f_in_fetch & _1083;
    assign _1085 = _1084 ? _371 : _1025;
    assign _3789 = f_beat == _560;
    assign _3790 = _3789 ? _371 : _1022;
    assign _3787 = _1003 == _2279;
    assign _3791 = _3787 ? _3790 : _1022;
    assign _157 = _3791;
    always @(posedge _379) begin
        if (_377)
            _1022 <= _1015;
        else
            _1022 <= _157;
    end
    assign _1079 = f_beat == _560;
    assign _1080 = f_in_fetch & _1079;
    assign _1081 = _1080 ? _371 : _1022;
    assign _3794 = f_beat == _2034;
    assign _3795 = _3794 ? _371 : _1019;
    assign _3792 = _1003 == _2279;
    assign _3796 = _3792 ? _3795 : _1019;
    assign _158 = _3796;
    always @(posedge _379) begin
        if (_377)
            _1019 <= _1015;
        else
            _1019 <= _158;
    end
    assign _1075 = f_beat == _2034;
    assign _1076 = f_in_fetch & _1075;
    assign _1077 = _1076 ? _371 : _1019;
    assign _5029 = f_pkt_g0 | f_pkt_g1;
    assign _5030 = _5029 | f_pkt_gh;
    assign _5028 = f_fetch_rd | f_sweeping;
    assign _5031 = _5028 | _5030;
    assign _5023 = f_store_we | f_rmw_go;
    assign _160 = host_rec_wdata;
    assign _5019 = _371[7:0];
    assign _5016 = _4269[3:0];
    assign _5018 = _5016 == _2218;
    assign _5020 = _5018 ? _4944 : _5019;
    assign _5014 = _371[15:8];
    assign _5011 = _4269[3:0];
    assign _5013 = _5011 == _2647;
    assign _5015 = _5013 ? _4944 : _5014;
    assign _5009 = _371[23:16];
    assign _5007 = 4'b0010;
    assign _5006 = _4269[3:0];
    assign _5008 = _5006 == _5007;
    assign _5010 = _5008 ? _4944 : _5009;
    assign _5004 = _371[31:24];
    assign _5002 = 4'b0011;
    assign _5001 = _4269[3:0];
    assign _5003 = _5001 == _5002;
    assign _5005 = _5003 ? _4944 : _5004;
    assign _4999 = _371[39:32];
    assign _4997 = 4'b0100;
    assign _4996 = _4269[3:0];
    assign _4998 = _4996 == _4997;
    assign _5000 = _4998 ? _4944 : _4999;
    assign _4994 = _371[47:40];
    assign _4992 = 4'b0101;
    assign _4991 = _4269[3:0];
    assign _4993 = _4991 == _4992;
    assign _4995 = _4993 ? _4944 : _4994;
    assign _4989 = _371[55:48];
    assign _4987 = 4'b0110;
    assign _4986 = _4269[3:0];
    assign _4988 = _4986 == _4987;
    assign _4990 = _4988 ? _4944 : _4989;
    assign _4984 = _371[63:56];
    assign _4982 = 4'b0111;
    assign _4981 = _4269[3:0];
    assign _4983 = _4981 == _4982;
    assign _4985 = _4983 ? _4944 : _4984;
    assign _4979 = _371[71:64];
    assign _4976 = _4269[3:0];
    assign _4978 = _4976 == _1875;
    assign _4980 = _4978 ? _4944 : _4979;
    assign _4974 = _371[79:72];
    assign _4972 = 4'b1001;
    assign _4971 = _4269[3:0];
    assign _4973 = _4971 == _4972;
    assign _4975 = _4973 ? _4944 : _4974;
    assign _4969 = _371[87:80];
    assign _4967 = 4'b1010;
    assign _4966 = _4269[3:0];
    assign _4968 = _4966 == _4967;
    assign _4970 = _4968 ? _4944 : _4969;
    assign _4964 = _371[95:88];
    assign _4962 = 4'b1011;
    assign _4961 = _4269[3:0];
    assign _4963 = _4961 == _4962;
    assign _4965 = _4963 ? _4944 : _4964;
    assign _4959 = _371[103:96];
    assign _4957 = 4'b1100;
    assign _4956 = _4269[3:0];
    assign _4958 = _4956 == _4957;
    assign _4960 = _4958 ? _4944 : _4959;
    assign _4954 = _371[111:104];
    assign _4952 = 4'b1101;
    assign _4951 = _4269[3:0];
    assign _4953 = _4951 == _4952;
    assign _4955 = _4953 ? _4944 : _4954;
    assign _4949 = _371[119:112];
    assign _4947 = 4'b1110;
    assign _4946 = _4269[3:0];
    assign _4948 = _4946 == _4947;
    assign _4950 = _4948 ? _4944 : _4949;
    assign _162 = host_pkt_wdata;
    assign _3804 = _3800 ? _162 : _3803;
    assign _163 = _3804;
    always @(posedge _379) begin
        if (_377)
            _3803 <= _413;
        else
            _3803 <= _163;
    end
    assign _3817 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _164 = _3817;
    always @(posedge _379) begin
        if (_377)
            f_pkt_wd1 <= _413;
        else
            f_pkt_wd1 <= _164;
    end
    assign _3830 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _165 = _3830;
    always @(posedge _379) begin
        if (_377)
            f_pkt_wd0 <= _413;
        else
            f_pkt_wd0 <= _165;
    end
    always @* begin
        case (_2097)
        0:
            _4944 <= f_pkt_wd0;
        1:
            _4944 <= f_pkt_wd1;
        2:
            _4944 <= _3803;
        default:
            _4944 <= _3803;
        endcase
    end
    assign _4943 = _371[127:120];
    assign _4941 = 4'b1111;
    assign _4940 = _4269[3:0];
    assign _4942 = _4940 == _4941;
    assign _4945 = _4942 ? _4944 : _4943;
    assign _5021 = { _4945,
                     _4950,
                     _4955,
                     _4960,
                     _4965,
                     _4970,
                     _4975,
                     _4980,
                     _4985,
                     _4990,
                     _4995,
                     _5000,
                     _5005,
                     _5010,
                     _5015,
                     _5020 };
    assign _5022 = f_store_we ? _160 : _5021;
    always @(posedge _379) begin
        if (_5023)
            _5024[_4939] <= _5022;
    end
    assign _4937 = f_beat[1:0];
    assign _167 = host_start_loc;
    assign _3843 = _1397[110:105];
    assign _3842 = _1391[110:105];
    assign _3841 = _1385[110:105];
    assign _3840 = _1027[110:105];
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
    assign _3845 = _3844 == _1897;
    assign _3846 = ~ _3845;
    assign _3847 = _3846 ? _3844 : _1897;
    assign _169 = host_recover_loc;
    assign _3834 = _2061 ? _169 : _3833;
    assign _170 = _3834;
    always @(posedge _379) begin
        if (_377)
            _3833 <= _3395;
        else
            _3833 <= _170;
    end
    assign f_policy = _1380[59:58];
    assign _3837 = f_policy == _2280;
    assign _3838 = _3837 ? _3833 : _1897;
    assign _3839 = f_viol_now ? _3838 : _1897;
    assign _3848 = _1830 ? _3847 : _3839;
    assign _3835 = _1003 == _2280;
    assign _3849 = _3835 ? _3848 : _1897;
    assign _3850 = _2061 ? _167 : _3849;
    assign _171 = _3850;
    always @(posedge _379) begin
        if (_377)
            _1897 <= _3395;
        else
            _1897 <= _171;
    end
    assign _4938 = { _1897,
                     _4937 };
    assign _3854 = f_sw_cnt + _3095;
    assign _3852 = _3082 ? _2250 : f_sw_cnt;
    assign _3855 = f_sweeping ? _3854 : _3852;
    assign _172 = _3855;
    always @(posedge _379) begin
        if (_377)
            f_sw_cnt <= _2250;
        else
            f_sw_cnt <= _172;
    end
    assign _4935 = f_sw_cnt[11:4];
    assign _174 = host_rec_waddr;
    always @* begin
        case (_2097)
        0:
            _4269 <= f_pkt_wa0;
        1:
            _4269 <= f_pkt_wa1;
        2:
            _4269 <= _3868;
        default:
            _4269 <= _3868;
        endcase
    end
    assign _4266 = f_pkt_addr0[11:0];
    assign _3859 = f_pkt_addr0[11:0];
    assign _3860 = f_pkt_acc0 ? _3859 : f_pkt_wa0;
    assign _175 = _3860;
    always @(posedge _379) begin
        if (_377)
            f_pkt_wa0 <= _2295;
        else
            f_pkt_wa0 <= _175;
    end
    assign _4267 = f_pkt_tx_req0 ? _4266 : f_pkt_wa0;
    assign _4263 = f_pkt_addr1[11:0];
    assign _3864 = f_pkt_addr1[11:0];
    assign _3865 = f_pkt_acc1 ? _3864 : f_pkt_wa1;
    assign _176 = _3865;
    always @(posedge _379) begin
        if (_377)
            f_pkt_wa1 <= _2295;
        else
            f_pkt_wa1 <= _176;
    end
    assign _4264 = f_pkt_tx_req1 ? _4263 : f_pkt_wa1;
    assign _3869 = _3800 ? _179 : _3868;
    assign _177 = _3869;
    always @(posedge _379) begin
        if (_377)
            _3868 <= _2295;
        else
            _3868 <= _177;
    end
    assign _4265 = f_pkt_g1 ? _4264 : _3868;
    assign _4268 = f_pkt_g0 ? _4267 : _4265;
    assign _2093 = ~ _2092;
    assign _3934 = _2097 == _2280;
    assign _3935 = f_rmw_go & _3934;
    assign _3931 = ~ _3872;
    assign _3932 = f_pkt_gh & _3931;
    assign _3936 = _3932 | _3935;
    assign _3938 = _3936 ? _1966 : _3925;
    assign _3799 = ~ f_sweeping;
    assign _179 = host_pkt_addr;
    assign _2018 = { gnd,
                     _179 };
    assign _2021 = _2018 < _2020;
    assign _2022 = _181 & _2021;
    assign _181 = host_pkt_we;
    assign _3873 = _3800 ? _181 : _3872;
    assign _182 = _3873;
    always @(posedge _379) begin
        if (_377)
            _3872 <= _1966;
        else
            _3872 <= _182;
    end
    assign _3927 = ~ _3872;
    assign _3928 = f_pkt_gh & _3927;
    assign _183 = _3928;
    always @(posedge _379) begin
        if (_377)
            _411 <= _1966;
        else
            _411 <= _183;
    end
    assign _3929 = _3925 | _411;
    assign _184 = _3929;
    assign _2023 = _184 | _2022;
    assign _2024 = _186 & _2023;
    assign _3797 = ~ _2024;
    assign _186 = host_pkt_req;
    assign _3798 = _186 & _3797;
    assign _3800 = _3798 & _3799;
    assign _3940 = _3800 ? _1968 : _3938;
    assign _3942 = f_spec_we ? _1966 : _3940;
    assign _187 = _3942;
    always @(posedge _379) begin
        if (_377)
            _3925 <= _1966;
        else
            _3925 <= _187;
    end
    assign _3920 = f_pkt_tx_req1 | _3919;
    assign _3921 = ~ _3920;
    assign _3897 = f_pkt_tx_req0 | _3896;
    assign _3898 = ~ _3897;
    assign _3899 = _3876 & _3898;
    assign _3922 = _3899 & _3921;
    assign f_pkt_gh = _3922 & _3925;
    assign _4929 = f_pkt_gh & _3872;
    assign _4927 = f_pkt_g1 & _3919;
    assign _3892 = ~ _3891;
    assign _3887 = ~ _3886;
    assign _4909 = ~ _358;
    assign _4910 = _363 & _4909;
    assign _4911 = _4910 | _810;
    assign _4914 = _4911 ? _2279 : _2280;
    assign _4902 = ~ _831;
    assign _4903 = _823 & _4902;
    assign _4904 = _763 | _4903;
    assign _4905 = _4904 | _4894;
    assign _4907 = _4905 ? _2280 : _4901;
    assign _4888 = g_run_0 + _588;
    assign _4885 = g_run_0 + _588;
    assign _4881 = vdd == g_last_0;
    assign _4879 = g_run_0 == _558;
    assign _4880 = ~ _4879;
    assign _4882 = _4880 & _4881;
    assign _4886 = _4882 ? _4885 : _588;
    assign _4877 = _343 == _2280;
    assign _4889 = _4877 ? _4888 : _4886;
    assign _4890 = _4889 == _197;
    assign _4871 = g_run_0 + _588;
    assign _4867 = gnd == g_last_0;
    assign _4865 = g_run_0 == _558;
    assign _4866 = ~ _4865;
    assign _4868 = _4866 & _4867;
    assign _4872 = _4868 ? _4871 : _588;
    assign _4863 = _343 == _2280;
    assign _4874 = _4863 ? _558 : _4872;
    assign _4875 = _4874 == _197;
    assign _4891 = _577 ? _4890 : _4875;
    assign _4892 = _566 & _4891;
    assign _4893 = ~ _4892;
    assign _4859 = g_left_0 == _3276;
    assign _4857 = g_left_0 == _3395;
    assign _4860 = _3329 ? _4859 : _4857;
    assign _4852 = g_cnt_0 + _5096;
    assign _4853 = _4852 == _788;
    assign _4850 = g_cnt_0 == _788;
    assign _4854 = _790 ? _4853 : _4850;
    assign _4848 = ~ _587;
    assign _4849 = _541 & _4848;
    assign _4855 = _4849 & _4854;
    assign _4861 = _4855 & _4860;
    assign _4894 = _4861 & _4893;
    assign _4896 = _4894 ? _2195 : _4847;
    assign _4898 = _587 ? _2923 : _4896;
    assign _4844 = _831 ? _4842 : _2195;
    assign _4838 = _470 & _468;
    assign _4840 = _4838 ? _2280 : g_mode_0;
    assign _4842 = _812 ? _2280 : _4840;
    assign _4845 = _823 ? _4844 : _4842;
    assign _3973 = _831 ? _3972 : _3945;
    assign _3974 = _823 ? _3973 : _3945;
    assign _188 = _3974;
    always @(posedge _379) begin
        if (_377)
            _3945 <= _1966;
        else
            _3945 <= _188;
    end
    assign _3986 = ~ _3972;
    assign _3984 = ~ f_lane0_out;
    assign _3985 = _3972 ? f_lane0_out : _3984;
    always @* begin
        case (_354)
        0:
            _3987 <= _3972;
        1:
            _3987 <= _3985;
        2:
            _3987 <= _3986;
        default:
            _3987 <= _3972;
        endcase
    end
    assign _3988 = _831 ? _3987 : _1968;
    assign _3989 = _823 ? _3988 : f_lane0_out;
    assign _3981 = ~ _822;
    assign _3978 = _354 == _2280;
    assign _3975 = ~ _363;
    assign _3976 = _445 & _3975;
    assign _3979 = _3976 & _3978;
    assign _3980 = _3979 & _540;
    assign _3982 = _3980 & _3981;
    assign _3990 = _3982 ? _3945 : _3989;
    assign _3992 = _556 ? _1968 : _3990;
    assign _3994 = _807 ? _1968 : _3992;
    assign _3996 = _440 ? _1968 : _3994;
    assign _3998 = _438 ? _1968 : _3996;
    assign _189 = _3998;
    always @(posedge _379) begin
        if (_377)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _189;
    end
    assign _554 = _461 == f_lane0_out;
    assign _555 = ~ _554;
    assign _548 = _354 == _2280;
    assign _549 = ~ _548;
    assign _545 = ~ _358;
    assign _191 = host_lane0_readback;
    assign _542 = ~ _363;
    assign _543 = _445 & _542;
    assign _544 = _543 & _191;
    assign _546 = _544 & _545;
    assign _550 = _546 & _549;
    assign _551 = _550 & _540;
    assign _556 = _551 & _555;
    assign _4847 = _556 ? _2923 : _4845;
    assign _518 = _503 == _1813;
    assign _515 = _514 == _503;
    assign _508 = _479 == _503;
    assign _506 = ~ _470;
    assign _497 = _349[15:2];
    assign _498 = { _2923,
                    _497 };
    assign _494 = _349[15:1];
    assign _495 = { _1966,
                    _494 };
    assign _499 = _495 + _498;
    assign _491 = _349[15:1];
    assign _492 = { _1966,
                    _491 };
    assign _489 = _363 & _472;
    assign _500 = _489 ? _499 : _492;
    always @(posedge _379) begin
        if (_377)
            _503 <= _1813;
        else
            _503 <= _500;
    end
    assign _504 = _479 < _503;
    assign _481 = _349[15:2];
    assign _482 = { _2923,
                    _481 };
    always @(posedge _379) begin
        if (_377)
            _485 <= _1813;
        else
            _485 <= _482;
    end
    assign _4826 = ~ _470;
    assign _4827 = _505 & _4826;
    assign _4828 = _4827 ? _514 : _479;
    assign _4830 = _475 ? _1813 : _4828;
    assign _4832 = _4830 + _5096;
    assign _4029 = _4023 == _1770;
    assign _4025 = { gnd,
                     _514 };
    assign _4026 = _4025 == _4023;
    assign _4019 = { gnd,
                     _349 };
    always @(posedge _379) begin
        if (_377)
            _4022 <= _1770;
        else
            _4022 <= _4019;
    end
    assign _4014 = 17'b00000000000000001;
    assign _4013 = { gnd,
                     _349 };
    assign _4015 = _4013 - _4014;
    always @(posedge _379) begin
        if (_377)
            _4018 <= _1770;
        else
            _4018 <= _4015;
    end
    assign _193 = host_lane0_div_frac;
    assign _4033 = { gnd,
                     _193 };
    assign _4035 = _4034[7:0];
    assign _4036 = _4031 ? _4035 : _4007;
    assign _4037 = _4004 ? _4036 : _4007;
    assign _4039 = _440 ? _413 : _4037;
    assign _194 = _4039;
    always @(posedge _379) begin
        if (_377)
            _4007 <= _413;
        else
            _4007 <= _194;
    end
    assign _4032 = { gnd,
                     _4007 };
    assign _4034 = _4032 + _4033;
    assign _4040 = _4034[8:8];
    assign _4041 = _4031 ? _4040 : _4012;
    assign _4042 = _4004 ? _4041 : _4012;
    assign _4044 = _440 ? _1966 : _4042;
    assign _195 = _4044;
    always @(posedge _379) begin
        if (_377)
            _4012 <= _1966;
        else
            _4012 <= _195;
    end
    assign _4023 = _4012 ? _4022 : _4018;
    assign _4009 = { gnd,
                     _479 };
    assign _4024 = _4009 == _4023;
    assign _4027 = _507 ? _4026 : _4024;
    assign _4030 = _475 ? _4029 : _4027;
    assign _4008 = ~ _358;
    assign _4031 = _4008 & _4030;
    assign _4834 = _4031 ? _1813 : _4832;
    assign _4003 = ~ _358;
    assign _4824 = ~ _2136;
    assign _4817 = _3891 ? _1968 : _3886;
    assign _1941 = ~ _1940;
    assign _1934 = g_bitpos_0 == _558;
    assign _197 = host_lane0_stuff_len;
    assign _4806 = g_run_0 + _588;
    assign _4807 = _577 ? _4806 : _558;
    assign _4802 = g_run_0 + _588;
    assign _4798 = _577 == g_last_0;
    assign _4796 = g_run_0 == _558;
    assign _4797 = ~ _4796;
    assign _4799 = _4797 & _4798;
    assign _4803 = _4799 ? _4802 : _588;
    assign _4794 = _343 == _2280;
    assign _4808 = _4794 ? _4807 : _4803;
    assign _4809 = _587 ? _4792 : _4808;
    assign _4788 = g_run_0 + _588;
    assign _4789 = _3972 ? _4788 : _558;
    assign _4784 = g_run_0 + _588;
    assign _4780 = _3972 == g_last_0;
    assign _4778 = g_run_0 == _558;
    assign _4779 = ~ _4778;
    assign _4781 = _4779 & _4780;
    assign _4785 = _4781 ? _4784 : _588;
    assign _4776 = _343 == _2280;
    assign _4790 = _4776 ? _4789 : _4785;
    assign _4060 = _4059 ? _4057 : g_lim;
    assign _4061 = g_len_cap ? _4060 : g_lim;
    assign _198 = _4061;
    always @(posedge _379) begin
        if (_377)
            g_lim <= _413;
        else
            g_lim <= _198;
    end
    assign _787 = { _413,
                    g_lim };
    assign _200 = host_lane0_frame_bits;
    assign _3307 = g_sr[14:0];
    assign _3308 = { _3307,
                     _577 };
    assign _4062 = _775 ? _3308 : g_sr;
    assign _4063 = _587 ? g_sr : _4062;
    assign _4064 = _541 ? _4063 : g_sr;
    assign _4066 = _440 ? _1813 : _4064;
    assign _201 = _4066;
    always @(posedge _379) begin
        if (_377)
            g_sr <= _1813;
        else
            g_sr <= _201;
    end
    assign _4052 = g_sr[3:0];
    assign _203 = host_lane0_len_max;
    assign _4053 = _203 < _4052;
    assign _4054 = _4053 ? _203 : _4052;
    assign _4056 = { _1966,
                     _4054,
                     _558 };
    assign _4050 = { _2923,
                     _322 };
    assign _4057 = _4050 + _4056;
    assign _4058 = { _413,
                     _4057 };
    assign _4059 = _4058 < _200;
    assign _4087 = _4059 ? _1968 : g_len_known;
    assign _4073 = g_cnt_0[5:0];
    assign _4074 = _4073 == _329;
    assign _4069 = g_cnt_0[15:6];
    assign _4071 = _4069 == _2247;
    assign _4067 = ~ _331;
    assign _205 = host_lane0_len_en;
    assign _4068 = _205 & _4067;
    assign _4072 = _4068 & _4071;
    assign _4075 = _4072 & _4074;
    assign _4077 = _4075 ? _1968 : g_len_cap;
    assign _4078 = _790 ? _4077 : g_len_cap;
    assign _4079 = _775 ? _4078 : g_len_cap;
    assign _4080 = _587 ? g_len_cap : _4079;
    assign _4081 = _541 ? _4080 : g_len_cap;
    assign _4083 = g_len_cap ? _1966 : _4081;
    assign _4085 = _440 ? _1966 : _4083;
    assign _206 = _4085;
    always @(posedge _379) begin
        if (_377)
            g_len_cap <= _1966;
        else
            g_len_cap <= _206;
    end
    assign _4088 = g_len_cap ? _4087 : g_len_known;
    assign _4090 = _440 ? _1966 : _4088;
    assign _207 = _4090;
    always @(posedge _379) begin
        if (_377)
            g_len_known <= _1966;
        else
            g_len_known <= _207;
    end
    assign _788 = g_len_known ? _787 : _200;
    assign _4768 = g_cnt_0 + _5096;
    assign _4769 = _790 ? _4768 : _4766;
    assign _4770 = _775 ? _4769 : _4766;
    assign _4751 = _587 ? _4750 : _577;
    assign _3969 = _3961[7:7];
    assign _3968 = _3961[6:6];
    assign _3967 = _3961[5:5];
    assign _3966 = _3961[4:4];
    assign _3965 = _3961[3:3];
    assign _3964 = _3961[2:2];
    assign _3963 = _3961[1:1];
    assign _3959 = _3951[7:7];
    assign _3958 = _3951[6:6];
    assign _3957 = _3951[5:5];
    assign _3956 = _3951[4:4];
    assign _3955 = _3951[3:3];
    assign _3954 = _3951[2:2];
    assign _3953 = _3951[1:1];
    assign _4101 = f_pkt_g0 & f_pkt_tx_req0;
    assign _4103 = _4098 ? _1966 : _4101;
    assign _4105 = _4096 ? _1966 : _4103;
    assign _208 = _4105;
    always @(posedge _379) begin
        if (_377)
            _3891 <= _1966;
        else
            _3891 <= _208;
    end
    assign _4109 = _3891 ? _434 : _4108;
    assign _209 = _4109;
    always @(posedge _379) begin
        if (_377)
            _4108 <= _413;
        else
            _4108 <= _209;
    end
    assign _210 = _4108;
    assign _3946 = ~ _363;
    assign _3947 = _365 & _3946;
    assign _3948 = _3947 ? _210 : _3601;
    assign _211 = _3886;
    assign _1939 = ~ _211;
    assign _4657 = _317 + _3276;
    assign _4655 = _317 - _3276;
    assign _4658 = _3407 ? _4657 : _4655;
    assign _856 = _317 == _853;
    assign _3406 = ~ _856;
    assign _3403 = ~ _315;
    assign _213 = host_tx_push;
    assign _3404 = _213 & _3403;
    assign _4651 = _4345 ? _886 : _1966;
    assign _962 = _300 & _311;
    assign _963 = ~ _962;
    assign _956 = ~ _917;
    assign _950 = g_bitpos + _588;
    assign _945 = ~ _727;
    assign g_tx_bit = _935 & _943;
    assign _946 = g_tx_bit & _945;
    assign _947 = _946 & g_data_left;
    assign _948 = _911 | _947;
    assign _951 = _948 ? _950 : g_bitpos;
    assign _953 = _951 == _558;
    assign _954 = ~ _953;
    assign _920 = _919 & _311;
    assign _955 = _920 & _954;
    assign _957 = _955 & _956;
    always @(posedge _379) begin
        if (_377)
            _960 <= _1966;
        else
            _960 <= _957;
    end
    assign _916 = g_bitpos == _2028;
    assign _907 = g_cnt[5:0];
    assign _908 = _907 < _229;
    assign _909 = ~ _908;
    assign _903 = g_cnt[15:6];
    assign _905 = _903 == _2247;
    assign _906 = ~ _905;
    assign _910 = _906 | _909;
    assign _4639 = ~ _307;
    assign _4640 = _311 & _4639;
    assign _4641 = _4640 | _922;
    assign _4644 = _4641 ? _2279 : _2280;
    assign _4632 = ~ _943;
    assign _4633 = _935 & _4632;
    assign _4634 = _751 | _4633;
    assign _4635 = _4634 | _4624;
    assign _4637 = _4635 ? _2280 : _4631;
    assign _4618 = g_run + _588;
    assign _4615 = g_run + _588;
    assign _4611 = vdd == g_last;
    assign _4609 = g_run == _558;
    assign _4610 = ~ _4609;
    assign _4612 = _4610 & _4611;
    assign _4616 = _4612 ? _4615 : _588;
    assign _4607 = _290 == _2280;
    assign _4619 = _4607 ? _4618 : _4616;
    assign _4620 = _4619 == _221;
    assign _4601 = g_run + _588;
    assign _4597 = gnd == g_last;
    assign _4595 = g_run == _558;
    assign _4596 = ~ _4595;
    assign _4598 = _4596 & _4597;
    assign _4602 = _4598 ? _4601 : _588;
    assign _4593 = _290 == _2280;
    assign _4604 = _4593 ? _558 : _4602;
    assign _4605 = _4604 == _221;
    assign _4621 = _733 ? _4620 : _4605;
    assign _4622 = _722 & _4621;
    assign _4623 = ~ _4622;
    assign _4589 = g_left == _3276;
    assign _4587 = g_left == _3395;
    assign _4590 = _3253 ? _4589 : _4587;
    assign _4582 = g_cnt + _5096;
    assign _4583 = _4582 == _900;
    assign _4580 = g_cnt == _900;
    assign _4584 = _902 ? _4583 : _4580;
    assign _4578 = ~ _742;
    assign _4579 = _697 & _4578;
    assign _4585 = _4579 & _4584;
    assign _4591 = _4585 & _4590;
    assign _4624 = _4591 & _4623;
    assign _4626 = _4624 ? _2195 : _4577;
    assign _4628 = _742 ? _2923 : _4626;
    assign _4574 = _943 ? _4572 : _2195;
    assign _4568 = _626 & _624;
    assign _4570 = _4568 ? _2280 : g_mode;
    assign _4572 = _924 ? _2280 : _4570;
    assign _4575 = _935 ? _4574 : _4572;
    assign _4140 = _943 ? _4139 : _4112;
    assign _4141 = _935 ? _4140 : _4112;
    assign _214 = _4141;
    always @(posedge _379) begin
        if (_377)
            _4112 <= _1966;
        else
            _4112 <= _214;
    end
    assign _4153 = ~ _4139;
    assign _4151 = ~ f_lane1_out;
    assign _4152 = _4139 ? f_lane1_out : _4151;
    always @* begin
        case (_305)
        0:
            _4154 <= _4139;
        1:
            _4154 <= _4152;
        2:
            _4154 <= _4153;
        default:
            _4154 <= _4139;
        endcase
    end
    assign _4155 = _943 ? _4154 : _1968;
    assign _4156 = _935 ? _4155 : f_lane1_out;
    assign _4148 = ~ _934;
    assign _4145 = _305 == _2280;
    assign _4142 = ~ _311;
    assign _4143 = _604 & _4142;
    assign _4146 = _4143 & _4145;
    assign _4147 = _4146 & _696;
    assign _4149 = _4147 & _4148;
    assign _4157 = _4149 ? _4112 : _4156;
    assign _4159 = _712 ? _1968 : _4157;
    assign _4161 = _919 ? _1968 : _4159;
    assign _4163 = _599 ? _1968 : _4161;
    assign _4165 = _597 ? _1968 : _4163;
    assign _215 = _4165;
    always @(posedge _379) begin
        if (_377)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _215;
    end
    assign _710 = _617 == f_lane1_out;
    assign _711 = ~ _710;
    assign _674 = _659 == _1813;
    assign _671 = _670 == _659;
    assign _664 = _635 == _659;
    assign _662 = ~ _626;
    assign _653 = _296[15:2];
    assign _654 = { _2923,
                    _653 };
    assign _650 = _296[15:1];
    assign _651 = { _1966,
                    _650 };
    assign _655 = _651 + _654;
    assign _647 = _296[15:1];
    assign _648 = { _1966,
                    _647 };
    assign _645 = _311 & _628;
    assign _656 = _645 ? _655 : _648;
    always @(posedge _379) begin
        if (_377)
            _659 <= _1813;
        else
            _659 <= _656;
    end
    assign _660 = _635 < _659;
    assign _637 = _296[15:2];
    assign _638 = { _2923,
                    _637 };
    always @(posedge _379) begin
        if (_377)
            _641 <= _1813;
        else
            _641 <= _638;
    end
    assign _4556 = ~ _626;
    assign _4557 = _661 & _4556;
    assign _4558 = _4557 ? _670 : _635;
    assign _4560 = _631 ? _1813 : _4558;
    assign _4562 = _4560 + _5096;
    assign _4196 = _4190 == _1770;
    assign _4192 = { gnd,
                     _670 };
    assign _4193 = _4192 == _4190;
    assign _4186 = { gnd,
                     _296 };
    always @(posedge _379) begin
        if (_377)
            _4189 <= _1770;
        else
            _4189 <= _4186;
    end
    assign _4180 = { gnd,
                     _296 };
    assign _4182 = _4180 - _4014;
    always @(posedge _379) begin
        if (_377)
            _4185 <= _1770;
        else
            _4185 <= _4182;
    end
    assign _217 = host_lane1_div_frac;
    assign _4200 = { gnd,
                     _217 };
    assign _4202 = _4201[7:0];
    assign _4203 = _4198 ? _4202 : _4174;
    assign _4204 = _4171 ? _4203 : _4174;
    assign _4206 = _599 ? _413 : _4204;
    assign _218 = _4206;
    always @(posedge _379) begin
        if (_377)
            _4174 <= _413;
        else
            _4174 <= _218;
    end
    assign _4199 = { gnd,
                     _4174 };
    assign _4201 = _4199 + _4200;
    assign _4207 = _4201[8:8];
    assign _4208 = _4198 ? _4207 : _4179;
    assign _4209 = _4171 ? _4208 : _4179;
    assign _4211 = _599 ? _1966 : _4209;
    assign _219 = _4211;
    always @(posedge _379) begin
        if (_377)
            _4179 <= _1966;
        else
            _4179 <= _219;
    end
    assign _4190 = _4179 ? _4189 : _4185;
    assign _4176 = { gnd,
                     _635 };
    assign _4191 = _4176 == _4190;
    assign _4194 = _663 ? _4193 : _4191;
    assign _4197 = _631 ? _4196 : _4194;
    assign _4175 = ~ _307;
    assign _4198 = _4175 & _4197;
    assign _4564 = _4198 ? _1813 : _4562;
    assign _4170 = ~ _307;
    assign _4554 = ~ _2112;
    assign _4547 = _3914 ? _1968 : _3909;
    assign _1957 = ~ _1956;
    assign _1950 = g_bitpos == _558;
    assign _221 = host_lane1_stuff_len;
    assign _4536 = g_run + _588;
    assign _4537 = _733 ? _4536 : _558;
    assign _4532 = g_run + _588;
    assign _4528 = _733 == g_last;
    assign _4526 = g_run == _558;
    assign _4527 = ~ _4526;
    assign _4529 = _4527 & _4528;
    assign _4533 = _4529 ? _4532 : _588;
    assign _4524 = _290 == _2280;
    assign _4538 = _4524 ? _4537 : _4533;
    assign _4539 = _742 ? _4522 : _4538;
    assign _4518 = g_run + _588;
    assign _4519 = _4139 ? _4518 : _558;
    assign _4514 = g_run + _588;
    assign _4510 = _4139 == g_last;
    assign _4508 = g_run == _558;
    assign _4509 = ~ _4508;
    assign _4511 = _4509 & _4510;
    assign _4515 = _4511 ? _4514 : _588;
    assign _4506 = _290 == _2280;
    assign _4520 = _4506 ? _4519 : _4515;
    assign _4227 = _4226 ? _4224 : g_lim_0;
    assign _4228 = g_len_cap_0 ? _4227 : g_lim_0;
    assign _222 = _4228;
    always @(posedge _379) begin
        if (_377)
            g_lim_0 <= _413;
        else
            g_lim_0 <= _222;
    end
    assign _899 = { _413,
                    g_lim_0 };
    assign _224 = host_lane1_frame_bits;
    assign _3231 = g_sr_0[14:0];
    assign _3232 = { _3231,
                     _733 };
    assign _4229 = _887 ? _3232 : g_sr_0;
    assign _4230 = _742 ? g_sr_0 : _4229;
    assign _4231 = _697 ? _4230 : g_sr_0;
    assign _4233 = _599 ? _1813 : _4231;
    assign _225 = _4233;
    always @(posedge _379) begin
        if (_377)
            g_sr_0 <= _1813;
        else
            g_sr_0 <= _225;
    end
    assign _4219 = g_sr_0[3:0];
    assign _227 = host_lane1_len_max;
    assign _4220 = _227 < _4219;
    assign _4221 = _4220 ? _227 : _4219;
    assign _4223 = { _1966,
                     _4221,
                     _558 };
    assign _229 = host_lane1_skip;
    assign _4217 = { _2923,
                     _229 };
    assign _4224 = _4217 + _4223;
    assign _4225 = { _413,
                     _4224 };
    assign _4226 = _4225 < _224;
    assign _4254 = _4226 ? _1968 : g_len_known_0;
    assign _4240 = g_cnt[5:0];
    assign _4241 = _4240 == _276;
    assign _4236 = g_cnt[15:6];
    assign _4238 = _4236 == _2247;
    assign _4234 = ~ _278;
    assign _231 = host_lane1_len_en;
    assign _4235 = _231 & _4234;
    assign _4239 = _4235 & _4238;
    assign _4242 = _4239 & _4241;
    assign _4244 = _4242 ? _1968 : g_len_cap_0;
    assign _4245 = _902 ? _4244 : g_len_cap_0;
    assign _4246 = _887 ? _4245 : g_len_cap_0;
    assign _4247 = _742 ? g_len_cap_0 : _4246;
    assign _4248 = _697 ? _4247 : g_len_cap_0;
    assign _4250 = g_len_cap_0 ? _1966 : _4248;
    assign _4252 = _599 ? _1966 : _4250;
    assign _232 = _4252;
    always @(posedge _379) begin
        if (_377)
            g_len_cap_0 <= _1966;
        else
            g_len_cap_0 <= _232;
    end
    assign _4255 = g_len_cap_0 ? _4254 : g_len_known_0;
    assign _4257 = _599 ? _1966 : _4255;
    assign _233 = _4257;
    always @(posedge _379) begin
        if (_377)
            g_len_known_0 <= _1966;
        else
            g_len_known_0 <= _233;
    end
    assign _900 = g_len_known_0 ? _899 : _224;
    assign _4498 = g_cnt + _5096;
    assign _4499 = _902 ? _4498 : _4496;
    assign _4500 = _887 ? _4499 : _4496;
    assign _4481 = _742 ? _4480 : _733;
    assign _4136 = _4128[7:7];
    assign _4135 = _4128[6:6];
    assign _4134 = _4128[5:5];
    assign _4133 = _4128[4:4];
    assign _4132 = _4128[3:3];
    assign _4131 = _4128[2:2];
    assign _4130 = _4128[1:1];
    assign _4126 = _4118[7:7];
    assign _4125 = _4118[6:6];
    assign _4124 = _4118[5:5];
    assign _4123 = _4118[4:4];
    assign _4122 = _4118[3:3];
    assign _4121 = _4118[2:2];
    assign _4120 = _4118[1:1];
    assign _433 = _371[127:120];
    assign _432 = _371[119:112];
    assign _431 = _371[111:104];
    assign _430 = _371[103:96];
    assign _429 = _371[95:88];
    assign _428 = _371[87:80];
    assign _427 = _371[79:72];
    assign _426 = _371[71:64];
    assign _425 = _371[63:56];
    assign _424 = _371[55:48];
    assign _423 = _371[47:40];
    assign _422 = _371[39:32];
    assign _421 = _371[31:24];
    assign _420 = _371[23:16];
    assign _419 = _371[15:8];
    assign _418 = _371[7:0];
    assign _4271 = _4270[3:0];
    assign _234 = _4271;
    always @(posedge _379) begin
        if (_377)
            _417 <= _2218;
        else
            _417 <= _234;
    end
    always @* begin
        case (_417)
        0:
            _434 <= _418;
        1:
            _434 <= _419;
        2:
            _434 <= _420;
        3:
            _434 <= _421;
        4:
            _434 <= _422;
        5:
            _434 <= _423;
        6:
            _434 <= _424;
        7:
            _434 <= _425;
        8:
            _434 <= _426;
        9:
            _434 <= _427;
        10:
            _434 <= _428;
        11:
            _434 <= _429;
        12:
            _434 <= _430;
        13:
            _434 <= _431;
        14:
            _434 <= _432;
        default:
            _434 <= _433;
        endcase
    end
    assign _3918 = _300 & _311;
    assign _3919 = _3918 & f_pkt_wv1;
    assign _2110 = f_pkt_addr1 < _2020;
    assign _2111 = ~ _2110;
    assign _2105 = { gnd,
                     _404 };
    assign _236 = host_pkt1_start;
    assign _2104 = { gnd,
                     _236 };
    assign f_pkt_addr1 = _2104 + _2105;
    assign _2107 = f_pkt_addr1[12:12];
    assign _2108 = ~ _2107;
    assign _238 = host_pkt1_len;
    assign _4284 = 12'b000000000001;
    assign _4285 = _404 + _4284;
    assign _4282 = _404 + _4284;
    assign _4280 = f_pkt_g1 & f_pkt_tx_req1;
    assign _4283 = _4280 ? _4282 : _404;
    assign _2099 = _2097 == _2279;
    assign f_pkt_wr1 = f_rmw_go & _2099;
    assign _4273 = f_pkt_wr1 ? _1966 : f_pkt_wv1;
    assign _4275 = f_pkt_acc1 ? _1968 : _4273;
    assign _4277 = f_spec_we ? _1966 : _4275;
    assign _239 = _4277;
    always @(posedge _379) begin
        if (_377)
            f_pkt_wv1 <= _1966;
        else
            f_pkt_wv1 <= _239;
    end
    assign _2081 = ~ f_pkt_wv1;
    assign _2101 = _2081 | f_pkt_wr1;
    assign _2076 = _300 & _311;
    assign f_pkt_push1 = _961 & _2076;
    assign _2102 = f_pkt_push1 & _2101;
    assign f_pkt_acc1 = _2102 & _2112;
    assign _4286 = f_pkt_acc1 ? _4285 : _4283;
    assign _4288 = _4279 ? _2295 : _4286;
    assign _240 = _4288;
    always @(posedge _379) begin
        if (_377)
            _404 <= _2295;
        else
            _404 <= _240;
    end
    assign _2103 = _404 < _238;
    assign _2109 = _2103 & _2108;
    assign _2112 = _2109 & _2111;
    assign _3915 = ~ _3914;
    assign _3910 = ~ _3909;
    assign _1978 = _626 | _604;
    assign _4296 = _4279 ? _1968 : _3904;
    assign _4298 = _4294 ? _1966 : _4296;
    assign _241 = _4298;
    always @(posedge _379) begin
        if (_377)
            _3904 <= _1966;
        else
            _3904 <= _241;
    end
    assign _3900 = ~ _311;
    assign _3901 = _300 & _3900;
    assign _3905 = _3901 & _3904;
    assign _3906 = _3905 & _1978;
    assign _3911 = _3906 & _3910;
    assign _3916 = _3911 & _3915;
    assign f_pkt_tx_req1 = _3916 & _2112;
    assign _4261 = f_pkt_tx_req1 | _3919;
    assign _4322 = f_pkt_wr0 ? _1966 : f_pkt_wv0;
    assign _399 = 7'b1000000;
    assign _4302 = _399 < _243;
    assign _243 = host_spec_locs;
    assign _4300 = _243 == _2275;
    assign _4303 = _4300 | _4302;
    assign _4305 = _4303 ? _399 : _243;
    assign _4306 = f_spec_we ? _4305 : _401;
    assign _244 = _4306;
    always @(posedge _379) begin
        if (_377)
            _401 <= _399;
        else
            _401 <= _244;
    end
    assign _2020 = { _401,
                     _3395 };
    assign _2134 = f_pkt_addr0 < _2020;
    assign _2135 = ~ _2134;
    assign _2129 = { gnd,
                     _407 };
    assign _246 = host_pkt0_start;
    assign _2128 = { gnd,
                     _246 };
    assign f_pkt_addr0 = _2128 + _2129;
    assign _2131 = f_pkt_addr0[12:12];
    assign _2132 = ~ _2131;
    assign _248 = host_pkt0_len;
    assign _4312 = _407 + _4284;
    assign _4309 = _407 + _4284;
    assign _4307 = f_pkt_g0 & f_pkt_tx_req0;
    assign _4310 = _4307 ? _4309 : _407;
    assign _4313 = f_pkt_acc0 ? _4312 : _4310;
    assign _4315 = _4098 ? _2295 : _4313;
    assign _249 = _4315;
    always @(posedge _379) begin
        if (_377)
            _407 <= _2295;
        else
            _407 <= _249;
    end
    assign _2127 = _407 < _248;
    assign _2133 = _2127 & _2132;
    assign _2136 = _2133 & _2135;
    assign _4318 = f_pkt_g1 ? _2279 : _2280;
    assign _4320 = f_pkt_g0 ? _2923 : _4318;
    assign _250 = _4320;
    always @(posedge _379) begin
        if (_377)
            _2097 <= _2923;
        else
            _2097 <= _250;
    end
    assign _2123 = _2097 == _2923;
    assign f_pkt_wr0 = f_rmw_go & _2123;
    assign _2121 = ~ f_pkt_wv0;
    assign _2125 = _2121 | f_pkt_wr0;
    assign _2116 = _365 & _363;
    assign f_pkt_push0 = _849 & _2116;
    assign _2126 = f_pkt_push0 & _2125;
    assign f_pkt_acc0 = _2126 & _2136;
    assign _4324 = f_pkt_acc0 ? _1968 : _4322;
    assign _4326 = f_spec_we ? _1966 : _4324;
    assign _251 = _4326;
    always @(posedge _379) begin
        if (_377)
            f_pkt_wv0 <= _1966;
        else
            f_pkt_wv0 <= _251;
    end
    assign _3895 = _365 & _363;
    assign _3896 = _3895 & f_pkt_wv0;
    assign _4258 = f_pkt_tx_req0 | _3896;
    assign _4259 = ~ _4258;
    assign _4260 = _3876 & _4259;
    assign f_pkt_g1 = _4260 & _4261;
    assign _4327 = f_pkt_g1 & f_pkt_tx_req1;
    assign _4329 = _4279 ? _1966 : _4327;
    assign _4331 = _4294 ? _1966 : _4329;
    assign _252 = _4331;
    always @(posedge _379) begin
        if (_377)
            _3914 <= _1966;
        else
            _3914 <= _252;
    end
    assign _4335 = _3914 ? _434 : _4334;
    assign _253 = _4335;
    always @(posedge _379) begin
        if (_377)
            _4334 <= _413;
        else
            _4334 <= _253;
    end
    assign _254 = _4334;
    assign _3598 = _3410 == _2915;
    assign _3599 = _3407 & _3598;
    always @(posedge _379) begin
        if (_377)
            _3600 <= _413;
        else
            if (_3599)
                _3600 <= _3400;
    end
    assign _3592 = _3410 == _2909;
    assign _3593 = _3407 & _3592;
    always @(posedge _379) begin
        if (_377)
            _3594 <= _413;
        else
            if (_3593)
                _3594 <= _3400;
    end
    assign _3586 = _3410 == _2903;
    assign _3587 = _3407 & _3586;
    always @(posedge _379) begin
        if (_377)
            _3588 <= _413;
        else
            if (_3587)
                _3588 <= _3400;
    end
    assign _3580 = _3410 == _2897;
    assign _3581 = _3407 & _3580;
    always @(posedge _379) begin
        if (_377)
            _3582 <= _413;
        else
            if (_3581)
                _3582 <= _3400;
    end
    assign _3574 = _3410 == _2891;
    assign _3575 = _3407 & _3574;
    always @(posedge _379) begin
        if (_377)
            _3576 <= _413;
        else
            if (_3575)
                _3576 <= _3400;
    end
    assign _3568 = _3410 == _2885;
    assign _3569 = _3407 & _3568;
    always @(posedge _379) begin
        if (_377)
            _3570 <= _413;
        else
            if (_3569)
                _3570 <= _3400;
    end
    assign _3562 = _3410 == _2879;
    assign _3563 = _3407 & _3562;
    always @(posedge _379) begin
        if (_377)
            _3564 <= _413;
        else
            if (_3563)
                _3564 <= _3400;
    end
    assign _3556 = _3410 == _2873;
    assign _3557 = _3407 & _3556;
    always @(posedge _379) begin
        if (_377)
            _3558 <= _413;
        else
            if (_3557)
                _3558 <= _3400;
    end
    assign _3550 = _3410 == _2867;
    assign _3551 = _3407 & _3550;
    always @(posedge _379) begin
        if (_377)
            _3552 <= _413;
        else
            if (_3551)
                _3552 <= _3400;
    end
    assign _3544 = _3410 == _2861;
    assign _3545 = _3407 & _3544;
    always @(posedge _379) begin
        if (_377)
            _3546 <= _413;
        else
            if (_3545)
                _3546 <= _3400;
    end
    assign _3538 = _3410 == _2855;
    assign _3539 = _3407 & _3538;
    always @(posedge _379) begin
        if (_377)
            _3540 <= _413;
        else
            if (_3539)
                _3540 <= _3400;
    end
    assign _3532 = _3410 == _2849;
    assign _3533 = _3407 & _3532;
    always @(posedge _379) begin
        if (_377)
            _3534 <= _413;
        else
            if (_3533)
                _3534 <= _3400;
    end
    assign _3526 = _3410 == _2843;
    assign _3527 = _3407 & _3526;
    always @(posedge _379) begin
        if (_377)
            _3528 <= _413;
        else
            if (_3527)
                _3528 <= _3400;
    end
    assign _3520 = _3410 == _2837;
    assign _3521 = _3407 & _3520;
    always @(posedge _379) begin
        if (_377)
            _3522 <= _413;
        else
            if (_3521)
                _3522 <= _3400;
    end
    assign _3514 = _3410 == _2831;
    assign _3515 = _3407 & _3514;
    always @(posedge _379) begin
        if (_377)
            _3516 <= _413;
        else
            if (_3515)
                _3516 <= _3400;
    end
    assign _3508 = _3410 == _2825;
    assign _3509 = _3407 & _3508;
    always @(posedge _379) begin
        if (_377)
            _3510 <= _413;
        else
            if (_3509)
                _3510 <= _3400;
    end
    assign _3502 = _3410 == _2819;
    assign _3503 = _3407 & _3502;
    always @(posedge _379) begin
        if (_377)
            _3504 <= _413;
        else
            if (_3503)
                _3504 <= _3400;
    end
    assign _3496 = _3410 == _2813;
    assign _3497 = _3407 & _3496;
    always @(posedge _379) begin
        if (_377)
            _3498 <= _413;
        else
            if (_3497)
                _3498 <= _3400;
    end
    assign _3490 = _3410 == _2807;
    assign _3491 = _3407 & _3490;
    always @(posedge _379) begin
        if (_377)
            _3492 <= _413;
        else
            if (_3491)
                _3492 <= _3400;
    end
    assign _3484 = _3410 == _2801;
    assign _3485 = _3407 & _3484;
    always @(posedge _379) begin
        if (_377)
            _3486 <= _413;
        else
            if (_3485)
                _3486 <= _3400;
    end
    assign _3478 = _3410 == _2795;
    assign _3479 = _3407 & _3478;
    always @(posedge _379) begin
        if (_377)
            _3480 <= _413;
        else
            if (_3479)
                _3480 <= _3400;
    end
    assign _3472 = _3410 == _2789;
    assign _3473 = _3407 & _3472;
    always @(posedge _379) begin
        if (_377)
            _3474 <= _413;
        else
            if (_3473)
                _3474 <= _3400;
    end
    assign _3466 = _3410 == _2783;
    assign _3467 = _3407 & _3466;
    always @(posedge _379) begin
        if (_377)
            _3468 <= _413;
        else
            if (_3467)
                _3468 <= _3400;
    end
    assign _3460 = _3410 == _2777;
    assign _3461 = _3407 & _3460;
    always @(posedge _379) begin
        if (_377)
            _3462 <= _413;
        else
            if (_3461)
                _3462 <= _3400;
    end
    assign _3454 = _3410 == _2771;
    assign _3455 = _3407 & _3454;
    always @(posedge _379) begin
        if (_377)
            _3456 <= _413;
        else
            if (_3455)
                _3456 <= _3400;
    end
    assign _3448 = _3410 == _2765;
    assign _3449 = _3407 & _3448;
    always @(posedge _379) begin
        if (_377)
            _3450 <= _413;
        else
            if (_3449)
                _3450 <= _3400;
    end
    assign _3442 = _3410 == _2759;
    assign _3443 = _3407 & _3442;
    always @(posedge _379) begin
        if (_377)
            _3444 <= _413;
        else
            if (_3443)
                _3444 <= _3400;
    end
    assign _3436 = _3410 == _2753;
    assign _3437 = _3407 & _3436;
    always @(posedge _379) begin
        if (_377)
            _3438 <= _413;
        else
            if (_3437)
                _3438 <= _3400;
    end
    assign _3430 = _3410 == _2747;
    assign _3431 = _3407 & _3430;
    always @(posedge _379) begin
        if (_377)
            _3432 <= _413;
        else
            if (_3431)
                _3432 <= _3400;
    end
    assign _3424 = _3410 == _2741;
    assign _3425 = _3407 & _3424;
    always @(posedge _379) begin
        if (_377)
            _3426 <= _413;
        else
            if (_3425)
                _3426 <= _3400;
    end
    assign _3418 = _3410 == _2208;
    assign _3419 = _3407 & _3418;
    always @(posedge _379) begin
        if (_377)
            _3420 <= _413;
        else
            if (_3419)
                _3420 <= _3400;
    end
    assign _4337 = _3410 + _2208;
    assign _4338 = _3407 ? _4337 : _3410;
    assign _255 = _4338;
    always @(posedge _379) begin
        if (_377)
            _3410 <= _2206;
        else
            _3410 <= _255;
    end
    assign _3412 = _3410 == _2206;
    assign _3413 = _3407 & _3412;
    assign f_pkt_pd0 = _805 ? _3828 : g_byte_0;
    assign _4345 = _886 & _964;
    assign _4346 = _4345 ? f_pkt_pd1 : _4343;
    assign _4344 = _4340 ? f_pkt_pd1 : _4343;
    assign _4347 = _968 ? _4346 : _4344;
    assign _256 = _4347;
    always @(posedge _379) begin
        if (_377)
            _4343 <= _413;
        else
            _4343 <= _256;
    end
    assign f_pkt_pd1 = _917 ? _3815 : g_byte;
    assign _4383 = _886 ? _4343 : f_pkt_pd1;
    assign _4355 = _4354 ? _1311 : _4352;
    assign _4353 = _4349 ? _1311 : _4352;
    assign _4356 = _1858 ? _4355 : _4353;
    assign _257 = _4356;
    always @(posedge _379) begin
        if (_377)
            _4352 <= _413;
        else
            _4352 <= _257;
    end
    assign _4373 = _1311[6:0];
    assign _4374 = { _4373,
                     _4370 };
    assign _4371 = _1311[7:1];
    assign _4369 = _1031[7:7];
    assign _4368 = _1031[6:6];
    assign _4367 = _1031[5:5];
    assign _4366 = _1031[4:4];
    assign _4365 = _1031[3:3];
    assign _4364 = _1031[2:2];
    assign _4363 = _1031[1:1];
    assign _4362 = _1031[0:0];
    assign _4360 = _1397[102:100];
    assign _4359 = _1391[102:100];
    assign _4358 = _1385[102:100];
    assign _4357 = _1027[102:100];
    always @* begin
        case (f_winner)
        0:
            _4361 <= _4357;
        1:
            _4361 <= _4358;
        2:
            _4361 <= _4359;
        default:
            _4361 <= _4360;
        endcase
    end
    always @* begin
        case (_4361)
        0:
            _4370 <= _4362;
        1:
            _4370 <= _4363;
        2:
            _4370 <= _4364;
        3:
            _4370 <= _4365;
        4:
            _4370 <= _4366;
        5:
            _4370 <= _4367;
        6:
            _4370 <= _4368;
        default:
            _4370 <= _4369;
        endcase
    end
    assign _4372 = { _4370,
                     _4371 };
    always @* begin
        case (_1845)
        0:
            _4375 <= _1311;
        1:
            _4375 <= _4372;
        2:
            _4375 <= _4374;
        default:
            _4375 <= _1311;
        endcase
    end
    assign _4376 = _1831 ? _4375 : _1311;
    assign _258 = _4376;
    always @(posedge _379) begin
        if (_377)
            _1311 <= _413;
        else
            _1311 <= _258;
    end
    assign _4354 = _1000 & f_eng_push;
    assign _4380 = _4354 ? _1000 : _1966;
    assign _4348 = ~ _1000;
    assign _4349 = _4348 & f_eng_push;
    assign _4378 = _4349 ? _1968 : _1000;
    assign _1842 = _1397[97:96];
    assign _1841 = _1391[97:96];
    assign _1840 = _1385[97:96];
    assign _1839 = _1027[97:96];
    always @* begin
        case (f_winner)
        0:
            _1843 <= _1839;
        1:
            _1843 <= _1840;
        2:
            _1843 <= _1841;
        default:
            _1843 <= _1842;
        endcase
    end
    assign _1845 = _1011 ? _2923 : _1843;
    assign _1847 = _1845 == _2195;
    assign _1848 = _1831 & _1847;
    always @(posedge _379) begin
        if (_377)
            f_eng_push <= _1966;
        else
            f_eng_push <= _1848;
    end
    assign _1857 = _1000 | f_eng_push;
    assign _1854 = _886 | _964;
    assign _1855 = ~ _1854;
    assign _1853 = ~ _852;
    assign _1856 = _1853 & _1855;
    assign _1858 = _1856 & _1857;
    assign _4381 = _1858 ? _4380 : _4378;
    assign _259 = _4381;
    always @(posedge _379) begin
        if (_377)
            _1000 <= _1966;
        else
            _1000 <= _259;
    end
    assign _4382 = _1000 ? _4352 : _1311;
    assign _4384 = _968 ? _4383 : _4382;
    assign _4385 = _852 ? f_pkt_pd0 : _4384;
    assign _260 = _4385;
    assign _261 = _260;
    assign _263 = host_tx_data;
    assign _3400 = _316 ? _261 : _263;
    always @(posedge _379) begin
        if (_377)
            _3414 <= _413;
        else
            if (_3413)
                _3414 <= _3400;
    end
    assign _4391 = _3399 + _2208;
    assign _4388 = ~ _1314;
    assign _1959 = ~ _311;
    assign _1960 = _300 & _1959;
    assign _1961 = ~ _1960;
    assign _1962 = _1958 & _1961;
    assign _1943 = ~ _363;
    assign _1944 = _365 & _1943;
    assign _1945 = ~ _1944;
    assign _1946 = _1942 & _1945;
    assign _1963 = _1946 | _1962;
    assign _1928 = _1924 == _2280;
    assign _1923 = _1380[28:27];
    assign _1921 = _1397[95:94];
    assign _1920 = _1391[95:94];
    assign _1919 = _1385[95:94];
    assign _1918 = _1027[95:94];
    always @* begin
        case (f_winner)
        0:
            _1922 <= _1918;
        1:
            _1922 <= _1919;
        2:
            _1922 <= _1920;
        default:
            _1922 <= _1921;
        endcase
    end
    assign _1924 = _1011 ? _1923 : _1922;
    assign _1926 = _1924 == _2279;
    assign _1929 = _1926 | _1928;
    assign _4386 = _1831 & _1929;
    assign _4387 = _4386 | _1963;
    assign _264 = _4387;
    assign _4389 = _264 & _4388;
    assign _4392 = _4389 ? _4391 : _3399;
    assign _265 = _4392;
    always @(posedge _379) begin
        if (_377)
            _3399 <= _2206;
        else
            _3399 <= _265;
    end
    always @* begin
        case (_3399)
        0:
            _3601 <= _3414;
        1:
            _3601 <= _3420;
        2:
            _3601 <= _3426;
        3:
            _3601 <= _3432;
        4:
            _3601 <= _3438;
        5:
            _3601 <= _3444;
        6:
            _3601 <= _3450;
        7:
            _3601 <= _3456;
        8:
            _3601 <= _3462;
        9:
            _3601 <= _3468;
        10:
            _3601 <= _3474;
        11:
            _3601 <= _3480;
        12:
            _3601 <= _3486;
        13:
            _3601 <= _3492;
        14:
            _3601 <= _3498;
        15:
            _3601 <= _3504;
        16:
            _3601 <= _3510;
        17:
            _3601 <= _3516;
        18:
            _3601 <= _3522;
        19:
            _3601 <= _3528;
        20:
            _3601 <= _3534;
        21:
            _3601 <= _3540;
        22:
            _3601 <= _3546;
        23:
            _3601 <= _3552;
        24:
            _3601 <= _3558;
        25:
            _3601 <= _3564;
        26:
            _3601 <= _3570;
        27:
            _3601 <= _3576;
        28:
            _3601 <= _3582;
        29:
            _3601 <= _3588;
        30:
            _3601 <= _3594;
        default:
            _3601 <= _3600;
        endcase
    end
    assign _4113 = ~ _311;
    assign _4114 = _300 & _4113;
    assign _4115 = _4114 ? _254 : _3601;
    assign _266 = _3909;
    assign _1955 = ~ _266;
    assign _1953 = ~ _311;
    assign _1954 = _300 & _1953;
    assign _1956 = _1954 ? _1955 : _1314;
    assign _4117 = _1956 ? _875 : _4115;
    assign _3813 = g_byte[7:1];
    assign _3814 = { _733,
                     _3813 };
    assign _3811 = g_byte[6:0];
    assign _3812 = { _3811,
                     _733 };
    assign _3815 = _269 ? _3814 : _3812;
    assign _4397 = _911 ? _3815 : _4396;
    assign _4398 = _902 ? _4397 : _4396;
    assign _4399 = _887 ? _4398 : _4396;
    assign _4400 = _742 ? _4396 : _4399;
    assign _4393 = g_data_left ? _4118 : g_byte;
    assign _4394 = _727 ? g_byte : _4393;
    assign _4395 = _943 ? _4394 : g_byte;
    assign _4396 = _935 ? _4395 : g_byte;
    assign _4401 = _697 ? _4400 : _4396;
    assign _267 = _4401;
    always @(posedge _379) begin
        if (_377)
            g_byte <= _413;
        else
            g_byte <= _267;
    end
    assign _4118 = _1951 ? _4117 : g_byte;
    assign _4119 = _4118[0:0];
    assign _4127 = { _4119,
                     _4120,
                     _4121,
                     _4122,
                     _4123,
                     _4124,
                     _4125,
                     _4126 };
    assign _269 = host_lane1_lsb_first;
    assign _4128 = _269 ? _4118 : _4127;
    assign _4129 = _4128[0:0];
    assign _4409 = g_bitpos + _588;
    assign _4410 = _911 ? _4409 : _4407;
    assign _4411 = _902 ? _4410 : _4407;
    assign _4412 = _887 ? _4411 : _4407;
    assign _4413 = _742 ? _4407 : _4412;
    assign _4403 = g_bitpos + _588;
    assign _4404 = g_data_left ? _4403 : g_bitpos;
    assign _4405 = _727 ? g_bitpos : _4404;
    assign _4406 = _943 ? _4405 : g_bitpos;
    assign _4407 = _935 ? _4406 : g_bitpos;
    assign _4414 = _697 ? _4413 : _4407;
    assign _4416 = _599 ? _558 : _4414;
    assign _270 = _4416;
    always @(posedge _379) begin
        if (_377)
            g_bitpos <= _558;
        else
            g_bitpos <= _270;
    end
    always @* begin
        case (g_bitpos)
        0:
            _4137 <= _4129;
        1:
            _4137 <= _4130;
        2:
            _4137 <= _4131;
        3:
            _4137 <= _4132;
        4:
            _4137 <= _4133;
        5:
            _4137 <= _4134;
        6:
            _4137 <= _4135;
        default:
            _4137 <= _4136;
        endcase
    end
    assign _272 = host_lane1_crc_inv;
    assign _274 = host_lane1_init;
    assign _4469 = g_crc[30:0];
    assign _4471 = { _4469,
                     _1966 };
    assign _4462 = g_crc[31:31];
    assign _4463 = _733 ^ _4462;
    assign _4465 = _4463 ? _283 : _2323;
    assign _4459 = g_crc[30:0];
    assign _4461 = { _4459,
                     _1966 };
    assign _4466 = _4461 ^ _4465;
    assign _276 = host_lane1_len_pos;
    assign _4455 = g_cnt[5:0];
    assign _4456 = _4455 < _276;
    assign _4457 = ~ _4456;
    assign _4450 = g_cnt[15:6];
    assign _4452 = _4450 == _2247;
    assign _4453 = ~ _4452;
    assign _278 = host_lane1_crc_resid;
    assign _4449 = ~ _278;
    assign _4454 = _4449 | _4453;
    assign _4458 = _4454 | _4457;
    assign _4467 = _4458 ? _4466 : _4448;
    assign _4468 = _902 ? _4467 : _4448;
    assign _280 = host_lane1_crc_width;
    assign _4426 = g_left - _3276;
    assign _4427 = _3253 ? _4426 : _4424;
    assign _4428 = _887 ? _4427 : _4424;
    assign _4429 = _742 ? _4424 : _4428;
    assign _4420 = g_left - _3276;
    assign _4421 = g_data_left ? g_left : _4420;
    assign _4422 = _727 ? g_left : _4421;
    assign _4423 = _943 ? _4422 : g_left;
    assign _4424 = _935 ? _4423 : g_left;
    assign _4430 = _697 ? _4429 : _4424;
    assign _4431 = _4418 ? _280 : _4430;
    assign _4433 = _599 ? _3395 : _4431;
    assign _281 = _4433;
    always @(posedge _379) begin
        if (_377)
            g_left <= _3395;
        else
            g_left <= _281;
    end
    assign _941 = g_left == _3395;
    assign _942 = ~ _941;
    assign _3251 = ~ g_data_left;
    assign _3250 = _697 & _887;
    assign _3252 = _3250 & _3251;
    assign _3253 = _3252 & _942;
    assign _4472 = _3253 ? _4471 : _4468;
    assign _887 = ~ _727;
    assign _4473 = _887 ? _4472 : _4448;
    assign _4474 = _742 ? _4448 : _4473;
    assign _283 = host_lane1_poly;
    assign _4440 = g_crc[31:31];
    assign _4441 = _4139 ^ _4440;
    assign _4443 = _4441 ? _283 : _2323;
    assign _4437 = g_crc[30:0];
    assign _4439 = { _4437,
                     _1966 };
    assign _4444 = _4439 ^ _4443;
    assign _4434 = g_crc[30:0];
    assign _4436 = { _4434,
                     _1966 };
    assign _4445 = g_data_left ? _4444 : _4436;
    assign _4446 = _727 ? g_crc : _4445;
    assign _4447 = _943 ? _4446 : g_crc;
    assign _4448 = _935 ? _4447 : g_crc;
    assign _4475 = _697 ? _4474 : _4448;
    assign _4476 = _599 ? _274 : _4475;
    assign _4478 = _597 ? _2323 : _4476;
    assign _284 = _4478;
    always @(posedge _379) begin
        if (_377)
            g_crc <= _2323;
        else
            g_crc <= _284;
    end
    assign _3257 = g_crc[31:31];
    assign _3258 = _3257 ^ _272;
    assign _4138 = g_data_left ? _4137 : _3258;
    assign _4139 = _727 ? _739 : _4138;
    assign _4479 = _943 ? _4139 : g_last;
    assign _4480 = _935 ? _4479 : g_last;
    assign _4482 = _697 ? _4481 : _4480;
    assign _4484 = _599 ? _1968 : _4482;
    assign _285 = _4484;
    always @(posedge _379) begin
        if (_377)
            g_last <= vdd;
        else
            g_last <= _285;
    end
    assign _738 = ~ g_last;
    assign _735 = _290 == _2279;
    assign _739 = _735 ? _738 : gnd;
    assign _4486 = _305 == _2279;
    assign _4487 = _4486 ? _617 : g_prev;
    assign _4488 = _697 ? _4487 : g_prev;
    assign _4490 = _599 ? _1968 : _4488;
    assign _286 = _4490;
    always @(posedge _379) begin
        if (_377)
            g_prev <= vdd;
        else
            g_prev <= _286;
    end
    assign _732 = _617 == g_prev;
    assign _729 = _305 == _2279;
    assign _733 = _729 ? _732 : _617;
    assign _740 = _733 == _739;
    assign _741 = ~ _740;
    assign _742 = _727 & _741;
    assign _4501 = _742 ? _4496 : _4500;
    assign _4492 = g_cnt + _5096;
    assign _4493 = g_data_left ? _4492 : g_cnt;
    assign _4494 = _727 ? g_cnt : _4493;
    assign _4495 = _943 ? _4494 : g_cnt;
    assign _4496 = _935 ? _4495 : g_cnt;
    assign _4502 = _697 ? _4501 : _4496;
    assign _4504 = _599 ? _1813 : _4502;
    assign _287 = _4504;
    always @(posedge _379) begin
        if (_377)
            g_cnt <= _1813;
        else
            g_cnt <= _287;
    end
    assign g_data_left = g_cnt < _900;
    assign _936 = _727 | g_data_left;
    assign _943 = _936 | _942;
    assign _4521 = _943 ? _4520 : g_run;
    assign _4522 = _935 ? _4521 : g_run;
    assign _4540 = _697 ? _4539 : _4522;
    assign _4542 = _599 ? _558 : _4540;
    assign _288 = _4542;
    always @(posedge _379) begin
        if (_377)
            g_run <= _558;
        else
            g_run <= _288;
    end
    assign _726 = g_run == _221;
    assign _290 = host_lane1_stuff;
    assign _721 = _290 == _2923;
    assign _722 = ~ _721;
    assign _727 = _722 & _726;
    assign _1947 = ~ _727;
    assign _1948 = _1947 & g_data_left;
    assign _1951 = _1948 & _1950;
    assign _693 = ~ _687;
    assign _694 = _690 & _693;
    always @(posedge _379) begin
        if (_377)
            _690 <= _1966;
        else
            _690 <= _687;
    end
    assign _691 = ~ _690;
    assign _683 = _449[7:7];
    assign _682 = _449[6:6];
    assign _681 = _449[5:5];
    assign _680 = _449[4:4];
    assign _679 = _449[3:3];
    assign _678 = _449[2:2];
    assign _677 = _449[1:1];
    assign _676 = _449[0:0];
    assign _292 = host_lane1_clk_pin;
    always @* begin
        case (_292)
        0:
            _684 <= _676;
        1:
            _684 <= _677;
        2:
            _684 <= _678;
        3:
            _684 <= _679;
        4:
            _684 <= _680;
        5:
            _684 <= _681;
        6:
            _684 <= _682;
        default:
            _684 <= _683;
        endcase
    end
    always @(posedge _379) begin
        if (_377)
            _687 <= _1966;
        else
            _687 <= _684;
    end
    assign _692 = _687 & _691;
    assign _294 = host_lane1_clk_edge;
    assign _695 = _294 ? _694 : _692;
    assign _296 = host_lane1_div_int;
    assign _666 = _296[15:1];
    assign _667 = { _1966,
                    _666 };
    always @(posedge _379) begin
        if (_377)
            _670 <= _1813;
        else
            _670 <= _667;
    end
    assign _931 = _670 == _1813;
    assign _929 = _635 == _1813;
    assign _932 = _663 ? _931 : _929;
    assign _933 = _631 ? vdd : _932;
    assign _934 = _307 ? _695 : _933;
    assign _926 = ~ _311;
    assign _925 = _604 | _924;
    assign _927 = _925 & _926;
    assign _935 = _927 & _934;
    assign _1952 = _935 & _1951;
    assign _1958 = _1952 & _1957;
    assign _4543 = ~ _311;
    assign _4544 = _300 & _4543;
    assign _4545 = _4544 & _1958;
    assign _4549 = _4545 ? _1966 : _4547;
    assign _4279 = _360 == _2030;
    assign _4551 = _4279 ? _1966 : _4549;
    assign _4292 = _360 == _561;
    assign _4290 = _360 == _2029;
    assign _4293 = _4290 | _4292;
    assign _4294 = _4293 | _386;
    assign _4553 = _4294 ? _1966 : _4551;
    assign _297 = _4553;
    always @(posedge _379) begin
        if (_377)
            _3909 <= _1966;
        else
            _3909 <= _297;
    end
    assign _4555 = _3909 | _4554;
    assign _298 = _4555;
    assign _921 = ~ _311;
    assign _300 = host_pkt1_en;
    assign _922 = _300 & _921;
    assign _923 = _626 & _922;
    assign _924 = _923 & _298;
    assign _4167 = _626 & _624;
    assign _751 = g_mode == _2195;
    assign _4166 = _604 | _751;
    assign _4168 = _4166 | _4167;
    assign _4169 = _4168 | _924;
    assign _4171 = _4169 & _4170;
    assign _4565 = _4171 ? _4564 : _635;
    assign _4567 = _599 ? _1813 : _4565;
    assign _301 = _4567;
    always @(posedge _379) begin
        if (_377)
            _635 <= _1813;
        else
            _635 <= _301;
    end
    assign _642 = _635 < _641;
    assign _643 = ~ _642;
    assign _632 = _624 & _628;
    assign _644 = _632 & _643;
    assign _661 = _644 & _660;
    assign _663 = _661 & _662;
    assign _672 = _663 ? _671 : _664;
    assign _628 = _305 == _2280;
    assign _629 = ~ _628;
    assign _626 = g_mode == _2279;
    assign _630 = _626 | _629;
    assign _623 = ~ _307;
    always @(posedge _379) begin
        if (_377)
            _620 <= _1966;
        else
            _620 <= _617;
    end
    assign _613 = _449[7:7];
    assign _612 = _449[6:6];
    assign _611 = _449[5:5];
    assign _610 = _449[4:4];
    assign _609 = _449[3:3];
    assign _608 = _449[2:2];
    assign _607 = _449[1:1];
    assign _606 = _449[0:0];
    assign _303 = host_lane1_data_pin;
    always @* begin
        case (_303)
        0:
            _614 <= _606;
        1:
            _614 <= _607;
        2:
            _614 <= _608;
        3:
            _614 <= _609;
        4:
            _614 <= _610;
        5:
            _614 <= _611;
        6:
            _614 <= _612;
        default:
            _614 <= _613;
        endcase
    end
    always @(posedge _379) begin
        if (_377)
            _617 <= _1966;
        else
            _617 <= _614;
    end
    assign _621 = _617 ^ _620;
    assign _622 = _311 & _621;
    assign _624 = _622 & _623;
    assign _631 = _624 & _630;
    assign _675 = _631 ? _674 : _672;
    assign _696 = _307 ? _695 : _675;
    assign _305 = host_lane1_code;
    assign _704 = _305 == _2280;
    assign _705 = ~ _704;
    assign _307 = host_lane1_clk_pin_en;
    assign _701 = ~ _307;
    assign _309 = host_lane1_readback;
    assign _311 = host_lane1_dir;
    assign _698 = ~ _311;
    assign _699 = _604 & _698;
    assign _700 = _699 & _309;
    assign _702 = _700 & _701;
    assign _706 = _702 & _705;
    assign _707 = _706 & _696;
    assign _712 = _707 & _711;
    assign _4577 = _712 ? _2923 : _4575;
    assign _4629 = _697 ? _4628 : _4577;
    assign _919 = _360 == _2029;
    assign _4631 = _919 ? _2923 : _4629;
    assign _4418 = _360 == _2028;
    assign _4638 = _4418 ? _4637 : _4631;
    assign _599 = _360 == _2030;
    assign _4645 = _599 ? _4644 : _4638;
    assign _596 = _360 == _561;
    assign _597 = _596 | _386;
    assign _4647 = _597 ? _2923 : _4645;
    assign _312 = _4647;
    always @(posedge _379) begin
        if (_377)
            g_mode <= _2923;
        else
            g_mode <= _312;
    end
    assign _604 = g_mode == _2280;
    assign _605 = _604 & _311;
    assign _697 = _605 & _696;
    assign _888 = _697 & _887;
    assign _902 = _888 & g_data_left;
    assign _911 = _902 & _910;
    assign _917 = _911 & _916;
    assign _961 = _917 | _960;
    assign _964 = _961 & _963;
    assign _4339 = ~ _886;
    assign _4340 = _4339 & _964;
    assign _4649 = _4340 ? _1968 : _886;
    assign _4652 = _968 ? _4651 : _4649;
    assign _313 = _4652;
    always @(posedge _379) begin
        if (_377)
            _886 <= _1966;
        else
            _886 <= _313;
    end
    assign _967 = _886 | _964;
    assign _966 = ~ _852;
    assign _968 = _966 & _967;
    assign _850 = _365 & _363;
    assign _851 = ~ _850;
    assign _844 = ~ _805;
    assign _838 = g_bitpos_0 + _588;
    assign _833 = ~ _571;
    assign g_tx_bit_0 = _823 & _831;
    assign _834 = g_tx_bit_0 & _833;
    assign _835 = _834 & g_data_left_0;
    assign _836 = _799 | _835;
    assign _839 = _836 ? _838 : g_bitpos_0;
    assign _841 = _839 == _558;
    assign _842 = ~ _841;
    assign _808 = _807 & _363;
    assign _843 = _808 & _842;
    assign _845 = _843 & _844;
    always @(posedge _379) begin
        if (_377)
            _848 <= _1966;
        else
            _848 <= _845;
    end
    assign _804 = g_bitpos_0 == _2028;
    assign _805 = _799 & _804;
    assign _849 = _805 | _848;
    assign _852 = _849 & _851;
    assign _3383 = _852 | _968;
    assign _315 = host_rx_to_tx;
    assign _3384 = _315 & _3383;
    assign _316 = _3384;
    assign _3405 = _316 | _3404;
    assign _3407 = _3405 & _3406;
    assign _4653 = _3407 ^ _4389;
    assign _4659 = _4653 ? _4658 : _317;
    always @(posedge _379) begin
        if (_377)
            _4662 <= _3395;
        else
            _4662 <= _4659;
    end
    assign _317 = _4662;
    assign _1314 = _317 == _3395;
    assign _1937 = ~ _363;
    assign _1938 = _365 & _1937;
    assign _1940 = _1938 ? _1939 : _1314;
    assign _3950 = _1940 ? _875 : _3948;
    assign _3826 = g_byte_0[7:1];
    assign _3827 = { _577,
                     _3826 };
    assign _3824 = g_byte_0[6:0];
    assign _3825 = { _3824,
                     _577 };
    assign _3828 = _320 ? _3827 : _3825;
    assign _4667 = _799 ? _3828 : _4666;
    assign _4668 = _790 ? _4667 : _4666;
    assign _4669 = _775 ? _4668 : _4666;
    assign _4670 = _587 ? _4666 : _4669;
    assign _4663 = g_data_left_0 ? _3951 : g_byte_0;
    assign _4664 = _571 ? g_byte_0 : _4663;
    assign _4665 = _831 ? _4664 : g_byte_0;
    assign _4666 = _823 ? _4665 : g_byte_0;
    assign _4671 = _541 ? _4670 : _4666;
    assign _318 = _4671;
    always @(posedge _379) begin
        if (_377)
            g_byte_0 <= _413;
        else
            g_byte_0 <= _318;
    end
    assign _3951 = _1935 ? _3950 : g_byte_0;
    assign _3952 = _3951[0:0];
    assign _3960 = { _3952,
                     _3953,
                     _3954,
                     _3955,
                     _3956,
                     _3957,
                     _3958,
                     _3959 };
    assign _320 = host_lane0_lsb_first;
    assign _3961 = _320 ? _3951 : _3960;
    assign _3962 = _3961[0:0];
    assign _4679 = g_bitpos_0 + _588;
    assign _322 = host_lane0_skip;
    assign _795 = g_cnt_0[5:0];
    assign _796 = _795 < _322;
    assign _797 = ~ _796;
    assign _791 = g_cnt_0[15:6];
    assign _793 = _791 == _2247;
    assign _794 = ~ _793;
    assign _798 = _794 | _797;
    assign _799 = _790 & _798;
    assign _4680 = _799 ? _4679 : _4677;
    assign _4681 = _790 ? _4680 : _4677;
    assign _4682 = _775 ? _4681 : _4677;
    assign _4683 = _587 ? _4677 : _4682;
    assign _4673 = g_bitpos_0 + _588;
    assign _4674 = g_data_left_0 ? _4673 : g_bitpos_0;
    assign _4675 = _571 ? g_bitpos_0 : _4674;
    assign _4676 = _831 ? _4675 : g_bitpos_0;
    assign _4677 = _823 ? _4676 : g_bitpos_0;
    assign _4684 = _541 ? _4683 : _4677;
    assign _4686 = _440 ? _558 : _4684;
    assign _323 = _4686;
    always @(posedge _379) begin
        if (_377)
            g_bitpos_0 <= _558;
        else
            g_bitpos_0 <= _323;
    end
    always @* begin
        case (g_bitpos_0)
        0:
            _3970 <= _3962;
        1:
            _3970 <= _3963;
        2:
            _3970 <= _3964;
        3:
            _3970 <= _3965;
        4:
            _3970 <= _3966;
        5:
            _3970 <= _3967;
        6:
            _3970 <= _3968;
        default:
            _3970 <= _3969;
        endcase
    end
    assign _325 = host_lane0_crc_inv;
    assign _327 = host_lane0_init;
    assign _4739 = g_crc_0[30:0];
    assign _4741 = { _4739,
                     _1966 };
    assign _4732 = g_crc_0[31:31];
    assign _4733 = _577 ^ _4732;
    assign _4735 = _4733 ? _336 : _2323;
    assign _4729 = g_crc_0[30:0];
    assign _4731 = { _4729,
                     _1966 };
    assign _4736 = _4731 ^ _4735;
    assign _329 = host_lane0_len_pos;
    assign _4725 = g_cnt_0[5:0];
    assign _4726 = _4725 < _329;
    assign _4727 = ~ _4726;
    assign _4720 = g_cnt_0[15:6];
    assign _4722 = _4720 == _2247;
    assign _4723 = ~ _4722;
    assign _331 = host_lane0_crc_resid;
    assign _4719 = ~ _331;
    assign _4724 = _4719 | _4723;
    assign _4728 = _4724 | _4727;
    assign _4737 = _4728 ? _4736 : _4718;
    assign _776 = _541 & _775;
    assign _790 = _776 & g_data_left_0;
    assign _4738 = _790 ? _4737 : _4718;
    assign _333 = host_lane0_crc_width;
    assign _4696 = g_left_0 - _3276;
    assign _4697 = _3329 ? _4696 : _4694;
    assign _4698 = _775 ? _4697 : _4694;
    assign _4699 = _587 ? _4694 : _4698;
    assign _4690 = g_left_0 - _3276;
    assign _4691 = g_data_left_0 ? g_left_0 : _4690;
    assign _4692 = _571 ? g_left_0 : _4691;
    assign _4693 = _831 ? _4692 : g_left_0;
    assign _4694 = _823 ? _4693 : g_left_0;
    assign _4700 = _541 ? _4699 : _4694;
    assign _4701 = _4688 ? _333 : _4700;
    assign _4703 = _440 ? _3395 : _4701;
    assign _334 = _4703;
    always @(posedge _379) begin
        if (_377)
            g_left_0 <= _3395;
        else
            g_left_0 <= _334;
    end
    assign _829 = g_left_0 == _3395;
    assign _830 = ~ _829;
    assign _3327 = ~ g_data_left_0;
    assign _3326 = _541 & _775;
    assign _3328 = _3326 & _3327;
    assign _3329 = _3328 & _830;
    assign _4742 = _3329 ? _4741 : _4738;
    assign _775 = ~ _571;
    assign _4743 = _775 ? _4742 : _4718;
    assign _4744 = _587 ? _4718 : _4743;
    assign _336 = host_lane0_poly;
    assign _4710 = g_crc_0[31:31];
    assign _4711 = _3972 ^ _4710;
    assign _4713 = _4711 ? _336 : _2323;
    assign _4707 = g_crc_0[30:0];
    assign _4709 = { _4707,
                     _1966 };
    assign _4714 = _4709 ^ _4713;
    assign _4704 = g_crc_0[30:0];
    assign _4706 = { _4704,
                     _1966 };
    assign _4715 = g_data_left_0 ? _4714 : _4706;
    assign _4716 = _571 ? g_crc_0 : _4715;
    assign _4717 = _831 ? _4716 : g_crc_0;
    assign _4718 = _823 ? _4717 : g_crc_0;
    assign _4745 = _541 ? _4744 : _4718;
    assign _4746 = _440 ? _327 : _4745;
    assign _4748 = _438 ? _2323 : _4746;
    assign _337 = _4748;
    always @(posedge _379) begin
        if (_377)
            g_crc_0 <= _2323;
        else
            g_crc_0 <= _337;
    end
    assign _3333 = g_crc_0[31:31];
    assign _3334 = _3333 ^ _325;
    assign _3971 = g_data_left_0 ? _3970 : _3334;
    assign _3972 = _571 ? _584 : _3971;
    assign _4749 = _831 ? _3972 : g_last_0;
    assign _4750 = _823 ? _4749 : g_last_0;
    assign _4752 = _541 ? _4751 : _4750;
    assign _4754 = _440 ? _1968 : _4752;
    assign _338 = _4754;
    always @(posedge _379) begin
        if (_377)
            g_last_0 <= vdd;
        else
            g_last_0 <= _338;
    end
    assign _583 = ~ g_last_0;
    assign _579 = _343 == _2279;
    assign _584 = _579 ? _583 : gnd;
    assign _4756 = _354 == _2279;
    assign _4757 = _4756 ? _461 : g_prev_0;
    assign _4758 = _541 ? _4757 : g_prev_0;
    assign _4760 = _440 ? _1968 : _4758;
    assign _339 = _4760;
    always @(posedge _379) begin
        if (_377)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _339;
    end
    assign _576 = _461 == g_prev_0;
    assign _573 = _354 == _2279;
    assign _577 = _573 ? _576 : _461;
    assign _585 = _577 == _584;
    assign _586 = ~ _585;
    assign _587 = _571 & _586;
    assign _4771 = _587 ? _4766 : _4770;
    assign _4762 = g_cnt_0 + _5096;
    assign _4763 = g_data_left_0 ? _4762 : g_cnt_0;
    assign _4764 = _571 ? g_cnt_0 : _4763;
    assign _4765 = _831 ? _4764 : g_cnt_0;
    assign _4766 = _823 ? _4765 : g_cnt_0;
    assign _4772 = _541 ? _4771 : _4766;
    assign _4774 = _440 ? _1813 : _4772;
    assign _340 = _4774;
    always @(posedge _379) begin
        if (_377)
            g_cnt_0 <= _1813;
        else
            g_cnt_0 <= _340;
    end
    assign g_data_left_0 = g_cnt_0 < _788;
    assign _824 = _571 | g_data_left_0;
    assign _831 = _824 | _830;
    assign _4791 = _831 ? _4790 : g_run_0;
    assign _4792 = _823 ? _4791 : g_run_0;
    assign _4810 = _541 ? _4809 : _4792;
    assign _4812 = _440 ? _558 : _4810;
    assign _341 = _4812;
    always @(posedge _379) begin
        if (_377)
            g_run_0 <= _558;
        else
            g_run_0 <= _341;
    end
    assign _570 = g_run_0 == _197;
    assign _343 = host_lane0_stuff;
    assign _565 = _343 == _2923;
    assign _566 = ~ _565;
    assign _571 = _566 & _570;
    assign _1931 = ~ _571;
    assign _1932 = _1931 & g_data_left_0;
    assign _1935 = _1932 & _1934;
    assign _537 = ~ _531;
    assign _538 = _534 & _537;
    always @(posedge _379) begin
        if (_377)
            _534 <= _1966;
        else
            _534 <= _531;
    end
    assign _535 = ~ _534;
    assign _527 = _449[7:7];
    assign _526 = _449[6:6];
    assign _525 = _449[5:5];
    assign _524 = _449[4:4];
    assign _523 = _449[3:3];
    assign _522 = _449[2:2];
    assign _521 = _449[1:1];
    assign _520 = _449[0:0];
    assign _345 = host_lane0_clk_pin;
    always @* begin
        case (_345)
        0:
            _528 <= _520;
        1:
            _528 <= _521;
        2:
            _528 <= _522;
        3:
            _528 <= _523;
        4:
            _528 <= _524;
        5:
            _528 <= _525;
        6:
            _528 <= _526;
        default:
            _528 <= _527;
        endcase
    end
    always @(posedge _379) begin
        if (_377)
            _531 <= _1966;
        else
            _531 <= _528;
    end
    assign _536 = _531 & _535;
    assign _347 = host_lane0_clk_edge;
    assign _539 = _347 ? _538 : _536;
    assign _349 = host_lane0_div_int;
    assign _510 = _349[15:1];
    assign _511 = { _1966,
                    _510 };
    always @(posedge _379) begin
        if (_377)
            _514 <= _1813;
        else
            _514 <= _511;
    end
    assign _819 = _514 == _1813;
    assign _817 = _479 == _1813;
    assign _820 = _507 ? _819 : _817;
    assign _821 = _475 ? vdd : _820;
    assign _822 = _358 ? _539 : _821;
    assign _814 = ~ _363;
    assign _813 = _445 | _812;
    assign _815 = _813 & _814;
    assign _823 = _815 & _822;
    assign _1936 = _823 & _1935;
    assign _1942 = _1936 & _1941;
    assign _4813 = ~ _363;
    assign _4814 = _365 & _4813;
    assign _4815 = _4814 & _1942;
    assign _4819 = _4815 ? _1966 : _4817;
    assign _4821 = _4098 ? _1966 : _4819;
    assign _4823 = _4096 ? _1966 : _4821;
    assign _350 = _4823;
    always @(posedge _379) begin
        if (_377)
            _3886 <= _1966;
        else
            _3886 <= _350;
    end
    assign _4825 = _3886 | _4824;
    assign _351 = _4825;
    assign _809 = ~ _363;
    assign _810 = _365 & _809;
    assign _811 = _470 & _810;
    assign _812 = _811 & _351;
    assign _4000 = _470 & _468;
    assign _763 = g_mode_0 == _2195;
    assign _3999 = _445 | _763;
    assign _4001 = _3999 | _4000;
    assign _4002 = _4001 | _812;
    assign _4004 = _4002 & _4003;
    assign _4835 = _4004 ? _4834 : _479;
    assign _4837 = _440 ? _1813 : _4835;
    assign _352 = _4837;
    always @(posedge _379) begin
        if (_377)
            _479 <= _1813;
        else
            _479 <= _352;
    end
    assign _486 = _479 < _485;
    assign _487 = ~ _486;
    assign _476 = _468 & _472;
    assign _488 = _476 & _487;
    assign _505 = _488 & _504;
    assign _507 = _505 & _506;
    assign _516 = _507 ? _515 : _508;
    assign _354 = host_lane0_code;
    assign _472 = _354 == _2280;
    assign _473 = ~ _472;
    assign _474 = _470 | _473;
    assign _467 = ~ _358;
    always @(posedge _379) begin
        if (_377)
            _464 <= _1966;
        else
            _464 <= _461;
    end
    assign _457 = _449[7:7];
    assign _456 = _449[6:6];
    assign _455 = _449[5:5];
    assign _454 = _449[4:4];
    assign _453 = _449[3:3];
    assign _452 = _449[2:2];
    assign _451 = _449[1:1];
    assign _450 = _449[0:0];
    assign _356 = host_lane0_data_pin;
    always @* begin
        case (_356)
        0:
            _458 <= _450;
        1:
            _458 <= _451;
        2:
            _458 <= _452;
        3:
            _458 <= _453;
        4:
            _458 <= _454;
        5:
            _458 <= _455;
        6:
            _458 <= _456;
        default:
            _458 <= _457;
        endcase
    end
    always @(posedge _379) begin
        if (_377)
            _461 <= _1966;
        else
            _461 <= _458;
    end
    assign _465 = _461 ^ _464;
    assign _466 = _363 & _465;
    assign _468 = _466 & _467;
    assign _475 = _468 & _474;
    assign _519 = _475 ? _518 : _516;
    assign _358 = host_lane0_clk_pin_en;
    assign _540 = _358 ? _539 : _519;
    assign _445 = g_mode_0 == _2280;
    assign _446 = _445 & _363;
    assign _541 = _446 & _540;
    assign _4899 = _541 ? _4898 : _4847;
    assign _807 = _360 == _560;
    assign _4901 = _807 ? _2923 : _4899;
    assign _4688 = _360 == _2034;
    assign _4908 = _4688 ? _4907 : _4901;
    assign _440 = _360 == _588;
    assign _4915 = _440 ? _4914 : _4908;
    assign _437 = _360 == _561;
    assign _438 = _437 | _386;
    assign _4917 = _438 ? _2923 : _4915;
    assign _359 = _4917;
    always @(posedge _379) begin
        if (_377)
            g_mode_0 <= _2923;
        else
            g_mode_0 <= _359;
    end
    assign _470 = g_mode_0 == _2279;
    assign _1979 = _470 | _445;
    assign _4098 = _360 == _588;
    assign _4923 = _4098 ? _1968 : _3881;
    assign _4094 = _360 == _561;
    assign _2973 = _1397[90:88];
    assign _2972 = _1391[90:88];
    assign _2971 = _1385[90:88];
    assign _2970 = _1027[90:88];
    always @* begin
        case (f_winner)
        0:
            _2974 <= _2970;
        1:
            _2974 <= _2971;
        2:
            _2974 <= _2972;
        default:
            _2974 <= _2973;
        endcase
    end
    assign _1397 = _1026[511:400];
    assign _2966 = _1397[87:87];
    assign _1391 = _1026[399:288];
    assign _2965 = _1391[87:87];
    assign _2964 = _1385[87:87];
    assign _2963 = _1027[87:87];
    always @* begin
        case (f_winner)
        0:
            _2967 <= _2963;
        1:
            _2967 <= _2964;
        2:
            _2967 <= _2965;
        default:
            _2967 <= _2966;
        endcase
    end
    assign _4918 = ~ _2967;
    assign _4919 = _1830 & _4918;
    assign _4921 = _4919 ? _2974 : _558;
    assign _360 = _4921;
    assign _4092 = _360 == _560;
    assign _4095 = _4092 | _4094;
    assign _4096 = _4095 | _386;
    assign _4925 = _4096 ? _1966 : _4923;
    assign _361 = _4925;
    always @(posedge _379) begin
        if (_377)
            _3881 <= _1966;
        else
            _3881 <= _361;
    end
    assign _363 = host_lane0_dir;
    assign _3877 = ~ _363;
    assign _365 = host_pkt0_en;
    assign _3878 = _365 & _3877;
    assign _3882 = _3878 & _3881;
    assign _3883 = _3882 & _1979;
    assign _3888 = _3883 & _3887;
    assign _3893 = _3888 & _3892;
    assign f_pkt_tx_req0 = _3893 & _2136;
    assign _4099 = f_pkt_tx_req0 | _3896;
    assign _3875 = ~ _2084;
    assign _2088 = f_fetch_rd | f_sweeping;
    assign _2092 = _2088 | f_store_we;
    assign _3874 = ~ _2092;
    assign _3876 = _3874 & _3875;
    assign f_pkt_g0 = _3876 & _4099;
    assign _4926 = f_pkt_g0 & _3896;
    assign _4928 = _4926 | _4927;
    assign _4930 = _4928 | _4929;
    assign _367 = host_spec_locs_we;
    assign f_spec_we = _367 & _1983;
    assign _4932 = f_spec_we ? _1966 : _4930;
    assign _368 = _4932;
    always @(posedge _379) begin
        if (_377)
            _2084 <= _1966;
        else
            _2084 <= _368;
    end
    assign f_rmw_go = _2084 & _2093;
    assign _4270 = f_rmw_go ? _4269 : _4268;
    assign _4933 = _4270[11:4];
    assign _2090 = ~ f_sweeping;
    assign _370 = host_rec_we;
    assign _2089 = _370 & _1983;
    assign f_store_we = _2089 & _2090;
    assign _4934 = f_store_we ? _174 : _4933;
    assign _4936 = f_sweeping ? _4935 : _4934;
    assign _2086 = f_beat < _561;
    assign f_fetch_rd = f_in_fetch & _2086;
    assign _4939 = f_fetch_rd ? _4938 : _4936;
    assign _5025 = _5024[_4939];
    always @(posedge _379) begin
        if (_5031)
            _5032 <= _5025;
    end
    assign _371 = _5032;
    assign _1071 = f_beat == _561;
    assign _1072 = f_in_fetch & _1071;
    assign _1073 = _1072 ? _371 : _1016;
    assign _1086 = { _1073,
                     _1077,
                     _1081,
                     _1085 };
    assign _1434 = _1086[287:176];
    assign _1435 = _1434[41:26];
    assign _1436 = { gnd,
                     _1435 };
    assign _1478 = _1436 + _1477;
    always @(posedge _379) begin
        if (_377)
            _1481 <= _1770;
        else
            _1481 <= _1478;
    end
    assign gnd = 1'b0;
    assign _1433 = { gnd,
                     _1430 };
    assign _1482 = _1433 < _1481;
    assign _1483 = ~ _1482;
    assign _1487 = _1483 | _1486;
    assign _1496 = _1487 & _1495;
    assign _5060 = _1065 + _5096;
    assign _5056 = _1065 == _2232;
    assign _5057 = ~ _5056;
    assign _5058 = _5054 & _5057;
    assign _5061 = _5058 ? _5060 : _1065;
    assign _5040 = _5039[2:2];
    assign _5041 = _1831 & _5040;
    assign _5063 = _5041 ? _1813 : _5061;
    assign _5065 = _2061 ? _1813 : _5063;
    assign _372 = _5065;
    always @(posedge _379) begin
        if (_377)
            _1065 <= _1813;
        else
            _1065 <= _372;
    end
    assign _5077 = _1062 + _5096;
    assign _5073 = _1062 == _2232;
    assign _5074 = ~ _5073;
    assign _5052 = 9'b111111111;
    assign _5053 = _5045 == _5052;
    assign _5050 = 6'b111111;
    assign _5049 = _5045[5:0];
    assign _5051 = _5049 == _5050;
    assign _5044 = 9'b000000000;
    assign _5066 = 9'b000000001;
    assign _5067 = _5045 + _5066;
    assign _5069 = _2061 ? _5044 : _5067;
    assign _373 = _5069;
    always @(posedge _379) begin
        if (_377)
            _5045 <= _5044;
        else
            _5045 <= _373;
    end
    assign _5046 = _5045[2:0];
    assign _5048 = _5046 == _2028;
    assign _5042 = _1380[63:62];
    always @* begin
        case (_5042)
        0:
            _5054 <= vdd;
        1:
            _5054 <= _5048;
        2:
            _5054 <= _5051;
        default:
            _5054 <= _5053;
        endcase
    end
    assign _5075 = _5054 & _5074;
    assign _5078 = _5075 ? _5077 : _1062;
    assign _5070 = _5039[1:1];
    assign _5071 = _1831 & _5070;
    assign _5080 = _5071 ? _1813 : _5078;
    assign _5082 = _2061 ? _1813 : _5080;
    assign _374 = _5082;
    always @(posedge _379) begin
        if (_377)
            _1062 <= _1813;
        else
            _1062 <= _374;
    end
    assign _1429 = _1385[25:24];
    always @* begin
        case (_1429)
        0:
            _1430 <= _1059;
        1:
            _1430 <= _1062;
        2:
            _1430 <= _1065;
        default:
            _1430 <= _1065;
        endcase
    end
    assign _1432 = _1430 == _2232;
    assign _1500 = _1432 ? _1499 : _1496;
    always @(posedge _379) begin
        if (_377)
            _1047 <= _413;
        else
            _1047 <= _1031;
    end
    assign f_chg_now = _1031 ^ _1047;
    assign _5084 = _1003 == _2280;
    assign _5086 = _5084 ? _413 : _1044;
    assign _5083 = _1003 == _2279;
    assign _5087 = _5083 ? f_changed_all : _5086;
    assign _5089 = _2061 ? _413 : _5087;
    assign _375 = _5089;
    always @(posedge _379) begin
        if (_377)
            _1044 <= _413;
        else
            _1044 <= _375;
    end
    assign f_changed_all = _1044 | f_chg_now;
    assign _1423 = f_changed_all & f_chgmask1;
    assign _1425 = _1423 == _413;
    assign _1426 = ~ _1425;
    assign f_chgmask1 = _1385[23:16];
    assign _1422 = f_chgmask1 == _413;
    assign _1427 = _1422 | _1426;
    assign _1416 = _1385[7:0];
    assign _1414 = _1385[15:8];
    assign vdd = 1'b1;
    assign _377 = clear;
    assign _379 = clock;
    assign _381 = pins_in;
    always @(posedge _379) begin
        if (_377)
            _449 <= _413;
        else
            _449 <= _381;
    end
    always @(posedge _379) begin
        if (_377)
            _1031 <= _413;
        else
            _1031 <= _449;
    end
    assign _1415 = _1031 ^ _1414;
    assign _1417 = _1415 & _1416;
    assign _1419 = _1417 == _413;
    assign _1385 = _1026[287:176];
    assign f_valid1 = _1385[111:111];
    assign _1420 = f_valid1 & _1419;
    assign _1428 = _1420 & _1427;
    assign _1501 = _1428 & _1500;
    assign _1506 = _1501 & _1505;
    assign _1545 = _1506 & _1544;
    assign _1546 = f_in_eval & _1545;
    assign _1550 = _1546 & _1549;
    assign f_fire1 = _1550 & _1412;
    assign _1836 = f_fire1 ? _2279 : _1834;
    assign f_winner = f_fire0 ? _2923 : _1836;
    always @* begin
        case (f_winner)
        0:
            _5037 <= _5033;
        1:
            _5037 <= _5034;
        2:
            _5037 <= _5035;
        default:
            _5037 <= _5036;
        endcase
    end
    assign _5039 = _1011 ? _5038 : _5037;
    assign _5090 = _5039[0:0];
    assign _1010 = f_beat == _561;
    assign f_in_fetch = _1003 == _2279;
    assign _1011 = f_in_fetch & _1010;
    assign _1831 = _1011 | _1830;
    assign _5091 = _1831 & _5090;
    assign _5100 = _5091 ? _1813 : _5098;
    assign _5102 = _2061 ? _1813 : _5100;
    assign _382 = _5102;
    always @(posedge _379) begin
        if (_377)
            _1059 <= _1813;
        else
            _1059 <= _382;
    end
    assign _2175 = _1380[33:32];
    always @* begin
        case (_2175)
        0:
            _2176 <= _1059;
        1:
            _2176 <= _1062;
        2:
            _2176 <= _1065;
        default:
            _2176 <= _1065;
        endcase
    end
    assign _2174 = _1380[49:34];
    assign _2177 = _2174 < _2176;
    assign _1380 = _1026[63:0];
    assign _2172 = _1380[31:31];
    assign _2170 = ~ _1830;
    assign _2171 = f_in_eval & _2170;
    assign _2173 = _2171 & _2172;
    assign _2178 = _2173 & _2177;
    assign _2183 = _2178 & _2182;
    assign _2191 = _2183 | f_unexp_now;
    assign f_viol_now = _2191 | f_amb_now;
    assign _5108 = f_viol_now ? _5107 : f_beat;
    assign _5111 = _1830 ? _5110 : _5108;
    assign _5104 = _1003 == _2280;
    assign _5112 = _5104 ? _5111 : f_beat;
    assign _5103 = _1003 == _2279;
    assign _5115 = _5103 ? _5114 : _5112;
    assign _5117 = _2061 ? _558 : _5115;
    assign _383 = _5117;
    always @(posedge _379) begin
        if (_377)
            f_beat <= _558;
        else
            f_beat <= _383;
    end
    assign _5120 = f_beat == _561;
    assign _5121 = _5120 ? _371 : _1016;
    assign _5118 = _1003 == _2279;
    assign _5122 = _5118 ? _5121 : _1016;
    assign _384 = _5122;
    always @(posedge _379) begin
        if (_377)
            _1016 <= _1015;
        else
            _1016 <= _384;
    end
    assign _1026 = { _1016,
                     _1019,
                     _1022,
                     _1025 };
    assign _1027 = _1026[175:64];
    assign f_valid0 = _1027[111:111];
    assign _1038 = f_valid0 & _1037;
    assign _1055 = _1038 & _1054;
    assign _1298 = _1055 & _1297;
    assign _1325 = _1298 & _1324;
    assign _1369 = _1325 & _1368;
    assign f_in_eval = _1003 == _2280;
    assign _1370 = f_in_eval & _1369;
    assign _1379 = _1370 & _1378;
    assign f_fire0 = _1379 & _1412;
    assign _1552 = f_fire0 | f_fire1;
    assign _1691 = _1552 | f_fire2;
    assign _1830 = _1691 | f_fire3;
    assign _5141 = _1830 ? _5140 : _5138;
    assign _5126 = _1003 == _2195;
    assign _5128 = _5126 ? _2923 : _1003;
    assign _5124 = _1003 == _2280;
    assign _5142 = _5124 ? _5141 : _5128;
    assign _5123 = _1003 == _2279;
    assign _5145 = _5123 ? _5144 : _5142;
    assign _386 = host_stop;
    assign _5147 = _386 ? _2923 : _5145;
    assign _5149 = _2061 ? _2279 : _5147;
    assign _387 = _5149;
    always @(posedge _379) begin
        if (_377)
            _1003 <= _2923;
        else
            _1003 <= _387;
    end
    assign _1983 = _1003 == _2923;
    assign _389 = host_verify;
    assign _3080 = _389 & _1983;
    assign _3082 = _3080 & _3081;
    assign _5151 = _3082 ? _1968 : f_sweeping;
    assign _5161 = f_sweeping ? _5160 : _5151;
    assign _390 = _5161;
    always @(posedge _379) begin
        if (_377)
            f_sweeping <= _1966;
        else
            f_sweeping <= _390;
    end
    assign _5174 = f_sweeping ? _5173 : _5167;
    assign _391 = _5174;
    always @(posedge _379) begin
        if (_377)
            f_image_valid <= _1966;
        else
            f_image_valid <= _391;
    end
    assign _393 = host_start;
    assign _2060 = _393 & f_image_valid;
    assign _2061 = _2060 & _2006;
    assign _5198 = _2061 ? _413 : _5196;
    assign _394 = _5198;
    always @(posedge _379) begin
        if (_377)
            f_pout <= _413;
        else
            f_pout <= _394;
    end
    assign _3005 = f_pout[7:7];
    assign _396 = host_pin_src;
    assign _3001 = _396[23:21];
    always @* begin
        case (_3001)
        0:
            _3012 <= _3005;
        1:
            _3012 <= f_lane0_out;
        2:
            _3012 <= _3006;
        3:
            _3012 <= _3007;
        4:
            _3012 <= _3009;
        5:
            _3012 <= f_lane1_out;
        6:
            _3012 <= _3010;
        default:
            _3012 <= _3011;
        endcase
    end
    assign _3076 = { _3012,
                     _3021,
                     _3030,
                     _3039,
                     _3048,
                     _3057,
                     _3066,
                     _3075 };
    assign _5200 = _3076 & _5199;
    assign pins_out = _5200;
    assign pins_oe = _3079;
    assign st_running = _2936;
    assign st_in_entry = f_in_fetch;
    assign st_cur_loc = _1897;
    assign st_accepting = _2935;
    assign st_taken = _2933;
    assign st_taken_edge = _2930;
    assign st_viol = _2927;
    assign st_viol_kind = _2924;
    assign st_timestamp = ts_reg;
    assign st_tx_full = _856;
    assign st_tx_empty = _1314;
    assign st_rx_data = _2919;
    assign st_rx_empty = _2710;
    assign st_vlog_data = _2708;
    assign st_vlog_empty = _2219;
    assign st_cov_rdata = _2331;
    assign st_irq = _2223;
    assign st_halted_viol = _2156;
    assign st_rx_overflow = _2149;
    assign st_vlog_overflow = _2071;
    assign st_cov_overrun = _2064;
    assign st_host_err = _2047;
    assign st_host_err_cause = _2052;
    assign st_lane_active = _1980;
    assign st_image_valid = f_image_valid;
    assign st_verify_busy = f_sweeping;
    assign st_tx_collision = _1967;
    assign st_drops = _1917;
    assign st_lane_status = _774;
    assign st_pkt_busy = _184;
    assign st_pkt_rdata = _414;
    assign st_pkt_cnt = _408;
    assign st_spec_locs = _401;

endmodule
