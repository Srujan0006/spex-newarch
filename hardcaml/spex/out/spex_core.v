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
    host_lane1_div_int,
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
    host_lane0_div_int,
    host_pkt0_en,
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
    input [15:0] host_lane1_div_int;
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
    input [15:0] host_lane0_div_int;
    input host_pkt0_en;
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

    wire [11:0] _1366;
    wire _1363;
    wire _1364;
    wire [11:0] _1365;
    wire _1367;
    wire [11:0] _1368;
    wire [11:0] _1369;
    wire [11:0] _1355;
    wire [11:0] _1212;
    wire [11:0] _1209;
    wire [12:0] _1206;
    wire [9:0] _1203;
    wire [12:0] _1204;
    wire [12:0] _1205;
    wire [2:0] _1199;
    reg [2:0] _1179;
    wire [2:0] _1;
    reg [2:0] _1200;
    wire [12:0] _1201;
    wire [12:0] _1186;
    wire [12:0] _1185;
    wire [15:0] _1180;
    wire _1184;
    wire [12:0] _1187;
    wire [12:0] _2;
    reg [12:0] _1196;
    wire _1202;
    wire [12:0] _1207;
    wire [12:0] _1193;
    wire _1208;
    wire [11:0] _1211;
    wire _1191;
    wire [15:0] _1188;
    wire _1189;
    wire _3;
    reg _1192;
    wire [11:0] _1213;
    wire [11:0] _4;
    reg [11:0] _1356;
    wire [11:0] _1216;
    reg [1:0] _1182;
    reg [15:0] _1183;
    wire [15:0] _1214;
    wire _1215;
    wire [11:0] _1218;
    wire [11:0] _5;
    reg [11:0] _1353;
    wire _1357;
    wire _1358;
    wire [11:0] _1359;
    wire [11:0] _1350;
    wire _1360;
    wire [11:0] _1361;
    wire [7:0] _1348;
    wire _1349;
    wire [11:0] _1362;
    wire [7:0] _1346;
    wire [7:0] _1345;
    wire [1:0] _1340;
    wire [1:0] _1339;
    wire _1328;
    wire _1320;
    wire _1329;
    wire _6;
    reg _1338;
    wire [1:0] _1341;
    wire [6:0] _1335;
    wire [8:0] _1342;
    wire [7:0] _1333;
    wire [8:0] _1334;
    wire [8:0] _1343;
    wire _1344;
    wire [7:0] _1347;
    wire [31:0] _1370;
    wire [31:0] _8;
    wire [31:0] _1371;
    wire _1384;
    wire _1382;
    wire _1377;
    wire _1375;
    wire _1374;
    wire _1376;
    wire _1378;
    wire f_host_cov_we;
    wire _1386;
    wire _1385;
    wire _1387;
    wire [7:0] _12;
    reg [7:0] _1391;
    wire [7:0] _14;
    wire [7:0] _1388;
    wire [7:0] _1392;
    wire [127:0] _17;
    wire [7:0] _1960;
    wire [3:0] _1958;
    wire [3:0] _1957;
    wire _1959;
    wire [7:0] _1961;
    wire [7:0] _1955;
    wire [3:0] _1953;
    wire [3:0] _1952;
    wire _1954;
    wire [7:0] _1956;
    wire [7:0] _1950;
    wire [3:0] _1948;
    wire [3:0] _1947;
    wire _1949;
    wire [7:0] _1951;
    wire [7:0] _1945;
    wire [3:0] _1943;
    wire [3:0] _1942;
    wire _1944;
    wire [7:0] _1946;
    wire [7:0] _1940;
    wire [3:0] _1938;
    wire [3:0] _1937;
    wire _1939;
    wire [7:0] _1941;
    wire [7:0] _1935;
    wire [3:0] _1933;
    wire [3:0] _1932;
    wire _1934;
    wire [7:0] _1936;
    wire [7:0] _1930;
    wire [3:0] _1928;
    wire [3:0] _1927;
    wire _1929;
    wire [7:0] _1931;
    wire [7:0] _1925;
    wire [3:0] _1923;
    wire [3:0] _1922;
    wire _1924;
    wire [7:0] _1926;
    wire [7:0] _1920;
    wire [3:0] _1918;
    wire [3:0] _1917;
    wire _1919;
    wire [7:0] _1921;
    wire [7:0] _1915;
    wire [3:0] _1913;
    wire [3:0] _1912;
    wire _1914;
    wire [7:0] _1916;
    wire [7:0] _1910;
    wire [3:0] _1908;
    wire [3:0] _1907;
    wire _1909;
    wire [7:0] _1911;
    wire [7:0] _1905;
    wire [3:0] _1903;
    wire [3:0] _1902;
    wire _1904;
    wire [7:0] _1906;
    wire [7:0] _1900;
    wire [3:0] _1898;
    wire [3:0] _1897;
    wire _1899;
    wire [7:0] _1901;
    wire [7:0] _1895;
    wire [3:0] _1893;
    wire [3:0] _1892;
    wire _1894;
    wire [7:0] _1896;
    wire [7:0] _1890;
    wire [3:0] _1888;
    wire [3:0] _1887;
    wire _1889;
    wire [7:0] _1891;
    wire [7:0] _19;
    wire [7:0] _1410;
    wire [7:0] _20;
    reg [7:0] _1409;
    wire [7:0] _1648;
    wire [7:0] _21;
    reg [7:0] f_pkt_wd1;
    wire [7:0] _1870;
    wire [7:0] _22;
    reg [7:0] f_pkt_wd0;
    reg [7:0] _1885;
    wire [7:0] _1884;
    wire [3:0] _1882;
    wire [3:0] _1881;
    wire _1883;
    wire [7:0] _1886;
    wire [127:0] _1962;
    wire [127:0] _1963;
    wire _1964;
    wire _2018;
    wire _2029;
    wire _1965;
    wire _2030;
    wire [1:0] _2045;
    wire [7:0] _2046;
    wire [7:0] _2043;
    wire [7:0] _27;
    wire [7:0] _2038;
    wire [7:0] _2039;
    wire [7:0] _2044;
    wire [7:0] _2047;
    wire [23:0] _2048;
    wire [7:0] _2075;
    wire [7:0] _31;
    reg [7:0] _2054;
    wire [2:0] _2112;
    wire [2:0] _2113;
    wire [2:0] _2100;
    wire [2:0] _2099;
    wire [2:0] _2101;
    wire [2:0] _2102;
    wire [2:0] _2114;
    wire [2:0] _2116;
    wire [2:0] _2118;
    wire [2:0] _34;
    reg [2:0] _2098;
    wire [7:0] _2163;
    wire [2:0] _2156;
    wire [2:0] _2144;
    wire [2:0] _2145;
    wire [2:0] _2157;
    wire [2:0] _2159;
    wire [2:0] _2161;
    wire [2:0] _35;
    reg [2:0] _2141;
    wire [7:0] _2162;
    wire [15:0] _2164;
    wire [7:0] _2192;
    wire [7:0] _2193;
    wire _2189;
    wire _2190;
    wire _2181;
    wire _2178;
    wire _2179;
    wire _2175;
    wire _2172;
    wire _2173;
    wire _2174;
    wire _2176;
    wire _2180;
    wire _2182;
    wire _2171;
    wire _2183;
    wire _2184;
    wire _2191;
    wire [7:0] _2194;
    wire [7:0] _2196;
    wire [7:0] _37;
    reg [7:0] _2187;
    wire [7:0] _2232;
    wire _2228;
    wire _2229;
    wire _2220;
    wire _2217;
    wire _2218;
    wire _2214;
    wire _2211;
    wire _2212;
    wire _2213;
    wire _2215;
    wire _2219;
    wire _2221;
    wire _2170;
    wire _2209;
    wire _2210;
    wire _2222;
    wire _2223;
    wire _2230;
    wire [7:0] _2233;
    wire [7:0] _2235;
    wire [7:0] _38;
    reg [7:0] _2226;
    wire [7:0] _2275;
    wire _2271;
    wire _2272;
    wire _2265;
    wire _2266;
    wire _2273;
    wire [7:0] _2276;
    wire [7:0] _2278;
    wire [7:0] _39;
    reg [7:0] _2269;
    wire [7:0] _2290;
    wire _2286;
    wire _2287;
    wire _2288;
    wire [7:0] _2291;
    wire [7:0] _2293;
    wire [7:0] _40;
    reg [7:0] _2284;
    wire [7:0] _2306;
    wire _2302;
    wire _2303;
    wire _2304;
    wire [7:0] _2307;
    wire _42;
    wire [7:0] _2309;
    wire [7:0] _43;
    reg [7:0] _2300;
    wire [39:0] _2310;
    wire _2361;
    wire _2323;
    wire _2357;
    wire _2362;
    wire _2364;
    wire _45;
    reg _2360;
    wire [1:0] _2368;
    wire [2:0] _2429;
    wire [2:0] _2431;
    wire [2:0] _50;
    reg [2:0] _2428;
    wire _2424;
    wire [2:0] _2414;
    wire [2:0] _2410;
    wire [2:0] _2411;
    wire [2:0] _2415;
    wire [2:0] _2406;
    wire [2:0] _2405;
    wire [2:0] _2407;
    wire [2:0] _2404;
    wire [2:0] _2408;
    wire [2:0] _2416;
    wire _2399;
    wire _2395;
    wire _2396;
    wire _2397;
    wire _2398;
    wire _2400;
    wire _2401;
    wire _2390;
    wire _2391;
    wire _2392;
    wire _2382;
    wire _2383;
    wire [1:0] _53;
    wire _2380;
    wire _2381;
    wire _2384;
    wire _2393;
    wire _54;
    reg _1332;
    wire _2376;
    wire _2375;
    wire _2377;
    wire _2373;
    wire _56;
    wire _58;
    wire _2372;
    wire _2374;
    wire _2378;
    wire _2370;
    wire _2369;
    wire _2371;
    wire _2379;
    wire _2394;
    wire _2402;
    wire [2:0] _2417;
    wire _2419;
    wire _2420;
    wire _2425;
    wire _2433;
    wire _60;
    wire _2435;
    wire _61;
    reg _2423;
    wire [7:0] _63;
    reg [7:0] _1327;
    wire [7:0] _1324;
    wire _2295;
    wire _2296;
    wire _2436;
    wire _2437;
    wire _64;
    reg _1319;
    wire _66;
    wire _1316;
    wire _2294;
    wire _2297;
    wire _2444;
    wire _2446;
    wire _67;
    reg _2442;
    wire _2281;
    wire _2451;
    wire _2453;
    wire _69;
    reg _2449;
    wire _2454;
    wire f_pkt_drop1;
    wire _71;
    wire _2456;
    wire f_pkt_drop0;
    wire _72;
    wire _2463;
    wire _2461;
    wire _2263;
    wire _2256;
    wire _2264;
    wire _2207;
    wire _2203;
    wire _2208;
    wire _2458;
    wire _73;
    wire _2459;
    wire _2460;
    wire _2462;
    wire _2464;
    wire _2469;
    wire _2471;
    wire _74;
    reg _2467;
    wire _2475;
    wire _2476;
    wire _2481;
    wire _78;
    wire _2483;
    wire _2485;
    wire _79;
    reg _2479;
    wire _2514;
    wire _2516;
    wire _2512;
    wire _2518;
    wire _2519;
    wire _2520;
    wire _2487;
    wire _2521;
    wire _2523;
    wire _80;
    reg _2474;
    wire _2538;
    wire [4:0] _82;
    wire [5:0] _2531;
    wire _2532;
    wire _2533;
    wire _84;
    wire _2534;
    wire [4:0] _2526;
    wire [4:0] _2524;
    wire [4:0] _86;
    wire _2525;
    wire [4:0] _2527;
    wire [5:0] _2528;
    wire _2529;
    wire _2530;
    wire _2535;
    wire _2539;
    wire _2540;
    wire _2541;
    wire [31:0] _89;
    wire [31:0] _2544;
    wire _2542;
    wire _2543;
    wire [31:0] _2545;
    wire _2919;
    wire _2920;
    wire [47:0] _2917;
    reg [47:0] _2921;
    wire _2913;
    wire _2914;
    reg [47:0] _2915;
    wire _2907;
    wire _2908;
    reg [47:0] _2909;
    wire _2901;
    wire _2902;
    reg [47:0] _2903;
    wire _2895;
    wire _2896;
    reg [47:0] _2897;
    wire _2889;
    wire _2890;
    reg [47:0] _2891;
    wire _2883;
    wire _2884;
    reg [47:0] _2885;
    wire [2:0] _2552;
    wire [2:0] _2553;
    wire [2:0] _92;
    reg [2:0] _2550;
    wire _2877;
    wire _2878;
    wire [2:0] _2844;
    wire [28:0] _2561;
    wire [28:0] _2560;
    wire [28:0] _2563;
    wire [28:0] _2564;
    wire [2:0] _2557;
    wire _2559;
    wire [28:0] _2565;
    wire [28:0] _93;
    reg [28:0] ts_hi_m1;
    wire [28:0] _2842;
    wire [2:0] _2583;
    wire _2579;
    wire _2580;
    wire _2577;
    wire _2581;
    wire [2:0] _2584;
    wire _2574;
    wire _2575;
    wire _2572;
    wire _2571;
    wire _2573;
    wire _2576;
    wire [2:0] _2586;
    wire _2567;
    wire [2:0] _2587;
    wire [2:0] _94;
    reg [2:0] _2570;
    wire _2833;
    wire [2:0] _2835;
    wire [2:0] _2604;
    wire _2600;
    wire _2601;
    wire _2598;
    wire _2602;
    wire [2:0] _2605;
    wire _2595;
    wire _2596;
    wire _2593;
    wire _2592;
    wire _2594;
    wire _2597;
    wire [2:0] _2607;
    wire _2588;
    wire [2:0] _2608;
    wire [2:0] _95;
    reg [2:0] _2591;
    wire _2830;
    wire [2:0] _2832;
    wire [2:0] _2836;
    wire [2:0] _2625;
    wire _2621;
    wire _2622;
    wire _2619;
    wire _2623;
    wire [2:0] _2626;
    wire _2616;
    wire _2617;
    wire _2614;
    wire _2613;
    wire _2615;
    wire _2618;
    wire [2:0] _2628;
    wire _2609;
    wire [2:0] _2629;
    wire [2:0] _96;
    reg [2:0] _2612;
    wire _2826;
    wire [2:0] _2828;
    wire [2:0] _2646;
    wire _2642;
    wire _2643;
    wire _2640;
    wire _2644;
    wire [2:0] _2647;
    wire _2637;
    wire _2638;
    wire _2635;
    wire _2634;
    wire _2636;
    wire _2639;
    wire [2:0] _2649;
    wire _2630;
    wire [2:0] _2650;
    wire [2:0] _97;
    reg [2:0] _2633;
    wire _2823;
    wire [2:0] _2825;
    wire [2:0] _2829;
    wire [2:0] _2837;
    wire [2:0] _2667;
    wire _2663;
    wire _2664;
    wire _2661;
    wire _2665;
    wire [2:0] _2668;
    wire _2658;
    wire _2659;
    wire _2656;
    wire _2655;
    wire _2657;
    wire _2660;
    wire [2:0] _2670;
    wire _2651;
    wire [2:0] _2671;
    wire [2:0] _98;
    reg [2:0] _2654;
    wire _2818;
    wire [2:0] _2820;
    wire [2:0] _2688;
    wire _2684;
    wire _2685;
    wire _2682;
    wire _2686;
    wire [2:0] _2689;
    wire _2679;
    wire _2680;
    wire _2677;
    wire _2676;
    wire _2678;
    wire _2681;
    wire [2:0] _2691;
    wire _2672;
    wire [2:0] _2692;
    wire [2:0] _99;
    reg [2:0] _2675;
    wire _2815;
    wire [2:0] _2817;
    wire [2:0] _2821;
    wire [2:0] _2709;
    wire _2705;
    wire _2706;
    wire _2703;
    wire _2707;
    wire [2:0] _2710;
    wire _2700;
    wire _2701;
    wire _2698;
    wire _2697;
    wire _2699;
    wire _2702;
    wire [2:0] _2712;
    wire _2693;
    wire [2:0] _2713;
    wire [2:0] _100;
    reg [2:0] _2696;
    wire _2811;
    wire [2:0] _2813;
    wire [2:0] _2730;
    wire _2726;
    wire _2727;
    wire _2724;
    wire _2728;
    wire [2:0] _2731;
    wire _2721;
    wire _2722;
    wire _2719;
    wire _2718;
    wire _2720;
    wire _2723;
    wire [2:0] _2733;
    wire _2714;
    wire [2:0] _2734;
    wire [2:0] _101;
    reg [2:0] _2717;
    wire _2808;
    wire [2:0] _2810;
    wire [2:0] _2814;
    wire [2:0] _2822;
    wire [2:0] _2838;
    wire _2803;
    wire _2802;
    wire _2804;
    wire _2800;
    wire _2799;
    wire _2801;
    wire _2805;
    wire _2796;
    wire _2795;
    wire _2797;
    wire _2793;
    wire _2792;
    wire _2794;
    wire _2798;
    wire _2806;
    wire [2:0] _2839;
    wire _2781;
    wire _2780;
    wire _2782;
    wire [2:0] _2784;
    wire _2776;
    wire _2775;
    wire _2777;
    wire [2:0] _2779;
    wire _2785;
    wire [2:0] _2786;
    wire _2769;
    wire _2768;
    wire _2770;
    wire [2:0] _2772;
    wire _2764;
    wire _2763;
    wire _2765;
    wire [2:0] _2767;
    wire _2773;
    wire [2:0] _2774;
    wire _2787;
    wire [2:0] _2788;
    wire _2755;
    wire _2754;
    wire _2756;
    wire [2:0] _2758;
    wire _2750;
    wire _2749;
    wire _2751;
    wire [2:0] _2753;
    wire _2759;
    wire [2:0] _2760;
    wire _2743;
    wire _2742;
    wire _2744;
    wire [2:0] _2746;
    wire _2738;
    wire _2737;
    wire _2739;
    wire [2:0] _2741;
    wire _2747;
    wire [2:0] _2748;
    wire _2761;
    wire [2:0] _2762;
    wire _2789;
    wire [2:0] _2790;
    wire [2:0] _2791;
    wire [2:0] _2840;
    wire [2:0] _2735;
    wire _2841;
    wire [28:0] _2843;
    wire [31:0] _2845;
    wire [47:0] _2849;
    reg [47:0] _2852;
    wire [47:0] _102;
    reg [47:0] _2879;
    wire [2:0] _2872;
    wire [3:0] _2862;
    wire [3:0] _2860;
    wire [3:0] _2863;
    wire _2280;
    wire _2546;
    reg _2855;
    wire _103;
    wire _2547;
    wire _2858;
    wire [3:0] _2864;
    reg [3:0] _2867;
    wire [3:0] _104;
    wire _2537;
    wire _2856;
    wire _106;
    wire _2857;
    wire [2:0] _2873;
    wire [2:0] _107;
    reg [2:0] _2870;
    reg [47:0] _2922;
    wire [4:0] _3129;
    wire _3130;
    wire _3131;
    reg [7:0] _3132;
    wire [4:0] _3123;
    wire _3124;
    wire _3125;
    reg [7:0] _3126;
    wire [4:0] _3117;
    wire _3118;
    wire _3119;
    reg [7:0] _3120;
    wire [4:0] _3111;
    wire _3112;
    wire _3113;
    reg [7:0] _3114;
    wire [4:0] _3105;
    wire _3106;
    wire _3107;
    reg [7:0] _3108;
    wire [4:0] _3099;
    wire _3100;
    wire _3101;
    reg [7:0] _3102;
    wire [4:0] _3093;
    wire _3094;
    wire _3095;
    reg [7:0] _3096;
    wire [4:0] _3087;
    wire _3088;
    wire _3089;
    reg [7:0] _3090;
    wire [4:0] _3081;
    wire _3082;
    wire _3083;
    reg [7:0] _3084;
    wire [4:0] _3075;
    wire _3076;
    wire _3077;
    reg [7:0] _3078;
    wire [4:0] _3069;
    wire _3070;
    wire _3071;
    reg [7:0] _3072;
    wire [4:0] _3063;
    wire _3064;
    wire _3065;
    reg [7:0] _3066;
    wire [4:0] _3057;
    wire _3058;
    wire _3059;
    reg [7:0] _3060;
    wire [4:0] _3051;
    wire _3052;
    wire _3053;
    reg [7:0] _3054;
    wire [4:0] _3045;
    wire _3046;
    wire _3047;
    reg [7:0] _3048;
    wire [4:0] _3039;
    wire _3040;
    wire _3041;
    reg [7:0] _3042;
    wire [4:0] _3033;
    wire _3034;
    wire _3035;
    reg [7:0] _3036;
    wire [4:0] _3027;
    wire _3028;
    wire _3029;
    reg [7:0] _3030;
    wire [4:0] _3021;
    wire _3022;
    wire _3023;
    reg [7:0] _3024;
    wire [4:0] _3015;
    wire _3016;
    wire _3017;
    reg [7:0] _3018;
    wire [4:0] _3009;
    wire _3010;
    wire _3011;
    reg [7:0] _3012;
    wire [4:0] _3003;
    wire _3004;
    wire _3005;
    reg [7:0] _3006;
    wire [4:0] _2997;
    wire _2998;
    wire _2999;
    reg [7:0] _3000;
    wire [4:0] _2991;
    wire _2992;
    wire _2993;
    reg [7:0] _2994;
    wire [4:0] _2985;
    wire _2986;
    wire _2987;
    reg [7:0] _2988;
    wire [4:0] _2979;
    wire _2980;
    wire _2981;
    reg [7:0] _2982;
    wire [4:0] _2973;
    wire _2974;
    wire _2975;
    reg [7:0] _2976;
    wire [4:0] _2967;
    wire _2968;
    wire _2969;
    reg [7:0] _2970;
    wire [4:0] _2961;
    wire _2962;
    wire _2963;
    reg [7:0] _2964;
    wire [4:0] _2955;
    wire _2956;
    wire _2957;
    reg [7:0] _2958;
    wire _2950;
    wire _2951;
    reg [7:0] _2952;
    wire [4:0] _2931;
    wire [4:0] _2932;
    wire [4:0] _110;
    reg [4:0] _2929;
    wire _2944;
    wire _2945;
    reg [7:0] _2946;
    wire [4:0] _2939;
    wire [4:0] _2940;
    wire [4:0] _111;
    reg [4:0] _2937;
    reg [7:0] _3133;
    wire [31:0] _3134;
    wire [31:0] _3135;
    wire [31:0] _115;
    reg [31:0] ts_reg;
    wire [1:0] _3137;
    wire [1:0] _2846;
    wire [1:0] _2848;
    reg [1:0] _3138;
    reg _3141;
    reg [1:0] _3144;
    reg _3147;
    wire _3148;
    wire _3149;
    wire _3150;
    wire [7:0] _3291;
    wire [7:0] _3292;
    wire [7:0] _3172;
    wire [7:0] _3170;
    wire [7:0] _3169;
    wire [7:0] _3168;
    wire [7:0] _3167;
    reg [7:0] _3171;
    wire [7:0] _3173;
    wire [7:0] _3174;
    wire [7:0] _3165;
    wire [7:0] _3166;
    wire [7:0] _3175;
    wire [7:0] _3209;
    wire [7:0] _3210;
    wire [7:0] _3212;
    wire [7:0] _3214;
    wire [7:0] _125;
    reg [7:0] f_poe;
    wire [7:0] _3293;
    wire [7:0] _128;
    wire [7:0] _5199;
    wire _3288;
    wire _3287;
    wire _3285;
    wire _3286;
    wire _3284;
    wire _3283;
    wire _3282;
    wire [2:0] _3281;
    reg _3289;
    wire _3279;
    wire _3278;
    wire _3276;
    wire _3277;
    wire _3275;
    wire _3274;
    wire _3273;
    wire [2:0] _3272;
    reg _3280;
    wire _3270;
    wire _3269;
    wire _3267;
    wire _3268;
    wire _3266;
    wire _3265;
    wire _3264;
    wire [2:0] _3263;
    reg _3271;
    wire _3261;
    wire _3260;
    wire _3258;
    wire _3259;
    wire _3257;
    wire _3256;
    wire _3255;
    wire [2:0] _3254;
    reg _3262;
    wire _3252;
    wire _3251;
    wire _3249;
    wire _3250;
    wire _3248;
    wire _3247;
    wire _3246;
    wire [2:0] _3245;
    reg _3253;
    wire _3243;
    wire _3242;
    wire _3240;
    wire _3241;
    wire _3239;
    wire _3238;
    wire _3237;
    wire [2:0] _3236;
    reg _3244;
    wire _3234;
    wire _3233;
    wire _3231;
    wire _3232;
    wire _3230;
    wire _3229;
    wire _3228;
    wire [2:0] _3227;
    reg _3235;
    wire _3225;
    wire _3224;
    wire _3222;
    wire _3223;
    wire _3221;
    wire _3220;
    wire [2:0] _5191;
    wire _5188;
    wire [1:0] _5189;
    wire [3:0] _5190;
    wire [6:0] _5192;
    wire [7:0] _5193;
    wire [7:0] _5194;
    wire _3206;
    wire _3205;
    wire _3204;
    wire _3202;
    wire _3203;
    wire _3200;
    wire _3201;
    wire _3197;
    wire _3198;
    wire _3199;
    wire _3194;
    wire _3195;
    wire _3196;
    wire _3191;
    wire _3190;
    wire _3192;
    wire _3189;
    wire _3193;
    wire [7:0] _3207;
    wire _3176;
    wire _3182;
    wire [7:0] _3208;
    wire [7:0] _5186;
    wire [7:0] _5182;
    wire [7:0] _5180;
    wire [7:0] _5179;
    wire [7:0] _5178;
    wire [7:0] _5177;
    reg [7:0] _5181;
    wire [7:0] _5183;
    wire [7:0] _5184;
    wire [7:0] _3163;
    wire [7:0] _3161;
    wire [7:0] _3160;
    wire [7:0] _3159;
    wire [7:0] _3158;
    reg [7:0] _3162;
    wire [7:0] _3164;
    wire [7:0] _5175;
    wire [7:0] _5176;
    wire [7:0] _5185;
    wire [7:0] _5187;
    wire [7:0] _5195;
    wire _3152;
    wire _3153;
    wire _3154;
    wire [7:0] _5196;
    wire [6:0] _2387;
    wire _2388;
    wire [6:0] _2385;
    wire _2386;
    wire _2389;
    wire [31:0] _130;
    wire [31:0] _5168;
    wire [31:0] _3405;
    wire [30:0] _3403;
    wire [31:0] _3404;
    wire [31:0] _3406;
    wire [30:0] _3400;
    wire [31:0] _3401;
    wire [30:0] _3393;
    wire [31:0] _3394;
    wire [31:0] _3396;
    wire [30:0] _3390;
    wire [31:0] _3391;
    wire [30:0] _3383;
    wire [31:0] _3384;
    wire [31:0] _3386;
    wire [30:0] _3380;
    wire [31:0] _3381;
    wire [30:0] _3373;
    wire [31:0] _3374;
    wire [31:0] _3376;
    wire [30:0] _3370;
    wire [31:0] _3371;
    wire [30:0] _3363;
    wire [31:0] _3364;
    wire [31:0] _3366;
    wire [30:0] _3360;
    wire [31:0] _3361;
    wire [30:0] _3353;
    wire [31:0] _3354;
    wire [31:0] _3356;
    wire [30:0] _3350;
    wire [31:0] _3351;
    wire [30:0] _3343;
    wire [31:0] _3344;
    wire [31:0] _3346;
    wire [30:0] _3340;
    wire [31:0] _3341;
    wire [30:0] _3333;
    wire [31:0] _3334;
    wire [31:0] _3336;
    wire [30:0] _3330;
    wire [31:0] _3331;
    wire [7:0] _3324;
    wire [7:0] _3323;
    wire [7:0] _3322;
    wire [7:0] _3321;
    wire [7:0] _3320;
    wire [7:0] _3319;
    wire [7:0] _3318;
    wire [7:0] _3317;
    wire [7:0] _3316;
    wire [7:0] _3315;
    wire [7:0] _3314;
    wire [7:0] _3313;
    wire [7:0] _3312;
    wire [7:0] _3311;
    wire [7:0] _3310;
    wire [7:0] _3309;
    wire [12:0] _3306;
    wire [12:0] _3307;
    wire [3:0] _3308;
    reg [7:0] _3325;
    wire [23:0] _3305;
    wire [31:0] _3326;
    wire _3303;
    wire _3304;
    wire [31:0] _3408;
    wire [31:0] _3301;
    wire [31:0] _3409;
    wire [31:0] _131;
    reg [31:0] _3299;
    wire [31:0] _3327;
    wire _3328;
    wire [31:0] _3337;
    wire _3338;
    wire [31:0] _3347;
    wire _3348;
    wire [31:0] _3357;
    wire _3358;
    wire [31:0] _3367;
    wire _3368;
    wire [31:0] _3377;
    wire _3378;
    wire [31:0] _3387;
    wire _3388;
    wire [31:0] _3397;
    wire _3398;
    wire [31:0] _3407;
    wire [31:0] _5169;
    wire f_sw_match;
    wire _5171;
    wire _5173;
    wire _5162;
    wire _5163;
    wire _5165;
    wire _5167;
    wire [12:0] _3413;
    wire [12:0] _3411;
    wire [12:0] _3414;
    wire [12:0] _132;
    reg [12:0] f_sw_cnt;
    wire f_sw_last;
    wire _5158;
    wire _134;
    wire _5152;
    wire _5153;
    wire _5154;
    wire _5155;
    wire _5160;
    wire _3295;
    wire [1:0] _5144;
    wire [1:0] _5140;
    wire [1:0] _2513;
    wire _5131;
    wire [1:0] _5133;
    wire _5130;
    wire [1:0] _5135;
    wire _5129;
    wire [1:0] _5137;
    wire [1:0] _5138;
    wire [7:0] _1310;
    wire _1312;
    wire _1303;
    wire [15:0] _1298;
    wire _1299;
    wire _1300;
    wire _1297;
    wire _1301;
    wire _1304;
    wire [3:0] _1294;
    wire _1296;
    wire _1305;
    wire _1292;
    wire _1288;
    wire _1289;
    wire _1286;
    wire _1290;
    wire _1293;
    wire _1284;
    reg [2:0] _1178;
    wire [15:0] _1279;
    wire _1280;
    wire _1277;
    wire _1281;
    wire _1275;
    wire _1282;
    wire _1285;
    wire [1:0] _1274;
    reg _1306;
    wire _1273;
    wire _1307;
    wire _1270;
    wire [3:0] _1268;
    reg _1269;
    wire _1271;
    wire [15:0] _1263;
    wire _1265;
    wire [16:0] _1258;
    wire [15:0] _1254;
    wire [16:0] _1255;
    wire [16:0] _1256;
    reg [16:0] _1259;
    wire _1260;
    wire _1261;
    wire [15:0] _1250;
    wire _1252;
    wire _1167;
    wire [2:0] _1169;
    wire _1164;
    wire [2:0] _1166;
    wire _1170;
    wire [2:0] _1171;
    wire _1159;
    wire [2:0] _1161;
    wire _1156;
    wire [2:0] _1158;
    wire _1162;
    wire [2:0] _1163;
    wire _1172;
    wire [2:0] _1173;
    wire _1149;
    wire [2:0] _1151;
    wire _1146;
    wire [2:0] _1148;
    wire _1152;
    wire [2:0] _1153;
    wire _1141;
    wire [2:0] _1143;
    wire [7:0] _1137;
    wire _1138;
    wire [2:0] _1140;
    wire _1144;
    wire [2:0] _1145;
    wire _1154;
    wire [2:0] _1155;
    wire _1174;
    wire [2:0] _1175;
    wire [13:0] _1242;
    wire [16:0] _1243;
    wire [111:0] _1136;
    wire [15:0] _1240;
    wire [16:0] _1241;
    wire [16:0] _1244;
    reg [16:0] _1247;
    wire [16:0] _1239;
    wire _1248;
    wire _1249;
    wire _1253;
    wire _1262;
    wire [1:0] _1181;
    reg [15:0] _1236;
    wire _1238;
    wire _1266;
    wire [7:0] _1230;
    wire _1232;
    wire _1233;
    wire _1229;
    wire _1234;
    wire [7:0] _1223;
    wire [7:0] _1221;
    wire [7:0] _1222;
    wire [7:0] _1224;
    wire _1226;
    wire _1227;
    wire _1235;
    wire _1267;
    wire _1272;
    wire _1308;
    wire _1309;
    wire _1313;
    wire f_fire3;
    wire [7:0] _815;
    wire _817;
    wire _803;
    wire _799;
    wire _800;
    wire _797;
    wire _801;
    wire _804;
    wire [3:0] _794;
    wire _796;
    wire _805;
    wire _792;
    wire _788;
    wire _789;
    wire _786;
    wire _790;
    wire _793;
    wire _784;
    reg [2:0] _778;
    wire [15:0] _779;
    wire _780;
    wire _774;
    wire _781;
    wire _772;
    wire _782;
    wire _785;
    wire [1:0] _771;
    reg _806;
    wire _770;
    wire _807;
    wire _762;
    wire [3:0] _708;
    reg _761;
    wire _763;
    wire [15:0] _703;
    wire _705;
    wire [15:0] _694;
    wire [16:0] _695;
    wire [16:0] _696;
    reg [16:0] _699;
    wire _700;
    wire _701;
    wire [15:0] _690;
    wire _692;
    wire _656;
    wire [2:0] _676;
    wire _635;
    wire [2:0] _655;
    wire _677;
    wire [2:0] _678;
    wire _612;
    wire [2:0] _632;
    wire _591;
    wire [2:0] _611;
    wire _633;
    wire [2:0] _634;
    wire _679;
    wire [2:0] _680;
    wire _566;
    wire [2:0] _586;
    wire _545;
    wire [2:0] _565;
    wire _587;
    wire [2:0] _588;
    wire _522;
    wire [2:0] _542;
    wire [7:0] _500;
    wire _501;
    wire [2:0] _521;
    wire _543;
    wire [2:0] _544;
    wire _589;
    wire [2:0] _590;
    wire _681;
    wire [2:0] _682;
    wire [16:0] _683;
    wire [111:0] _496;
    wire [15:0] _497;
    wire [16:0] _498;
    wire [16:0] _684;
    reg [16:0] _687;
    wire [16:0] _473;
    wire _688;
    wire _689;
    wire _693;
    wire _702;
    wire [1:0] _459;
    reg [15:0] _469;
    wire _471;
    wire _706;
    wire [7:0] _453;
    wire _455;
    wire _456;
    wire _444;
    wire _457;
    wire [7:0] _437;
    wire [7:0] _435;
    wire [7:0] _436;
    wire [7:0] _438;
    wire _440;
    wire [127:0] _415;
    wire [2:0] _5114;
    wire [5:0] _1322;
    wire [5:0] _136;
    wire [5:0] _3431;
    wire [5:0] _138;
    wire [5:0] _3418;
    wire [5:0] _139;
    reg [5:0] _3417;
    wire _3421;
    wire [5:0] _3422;
    wire [5:0] _3423;
    wire [5:0] _3432;
    wire _3419;
    wire [5:0] _3433;
    wire [5:0] _3434;
    wire [5:0] _140;
    reg [5:0] _1323;
    wire [5:0] _3427;
    wire [5:0] _3426;
    wire [5:0] _3425;
    wire [5:0] _3424;
    reg [5:0] _3428;
    wire _3429;
    wire _3430;
    wire [2:0] _5110;
    wire _5105;
    wire [2:0] _5107;
    wire [7:0] _2504;
    wire _2506;
    wire _2507;
    wire _2502;
    wire _2503;
    wire f_unexp_now;
    wire _3438;
    wire _3439;
    wire _3441;
    wire _3442;
    wire _3437;
    wire _3435;
    wire _3443;
    wire _141;
    reg _2499;
    wire _2500;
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
    wire [7:0] _1124;
    wire _1126;
    wire _1117;
    wire _1113;
    wire _1114;
    wire _1111;
    wire _1115;
    wire _1118;
    wire [3:0] _1108;
    wire _1110;
    wire _1119;
    wire _1106;
    wire _1102;
    wire _1103;
    wire _1100;
    wire _1104;
    wire _1107;
    wire _1098;
    reg [2:0] _1092;
    wire [15:0] _1093;
    wire _1094;
    wire _1088;
    wire _1095;
    wire _1086;
    wire _1096;
    wire _1099;
    wire [1:0] _1085;
    reg _1120;
    wire _1084;
    wire _1121;
    wire _1081;
    wire [3:0] _1079;
    reg _1080;
    wire _1082;
    wire [15:0] _1074;
    wire _1076;
    wire [15:0] _1065;
    wire [16:0] _1066;
    wire [16:0] _1067;
    reg [16:0] _1070;
    wire _1071;
    wire _1072;
    wire [15:0] _1061;
    wire _1063;
    wire _1045;
    wire [2:0] _1047;
    wire _1042;
    wire [2:0] _1044;
    wire _1048;
    wire [2:0] _1049;
    wire _1037;
    wire [2:0] _1039;
    wire _1034;
    wire [2:0] _1036;
    wire _1040;
    wire [2:0] _1041;
    wire _1050;
    wire [2:0] _1051;
    wire _1027;
    wire [2:0] _1029;
    wire _1024;
    wire [2:0] _1026;
    wire _1030;
    wire [2:0] _1031;
    wire _1019;
    wire [2:0] _1021;
    wire [7:0] _1015;
    wire _1016;
    wire [2:0] _1018;
    wire _1022;
    wire [2:0] _1023;
    wire _1032;
    wire [2:0] _1033;
    wire _1052;
    wire [2:0] _1053;
    wire [16:0] _1054;
    wire [111:0] _1011;
    wire [15:0] _1012;
    wire [16:0] _1013;
    wire [16:0] _1055;
    reg [16:0] _1058;
    wire [16:0] _1010;
    wire _1059;
    wire _1060;
    wire _1064;
    wire _1073;
    wire [1:0] _1006;
    reg [15:0] _1007;
    wire _1009;
    wire _1077;
    wire [7:0] _1000;
    wire _1002;
    wire _1003;
    wire _999;
    wire _1004;
    wire [7:0] _993;
    wire [7:0] _991;
    wire [7:0] _992;
    wire [7:0] _994;
    wire _996;
    wire _997;
    wire _1005;
    wire _1078;
    wire _1083;
    wire _1122;
    wire _1123;
    wire _1127;
    wire f_fire2;
    wire [1:0] _1131;
    wire [1:0] f_policy;
    wire _850;
    wire [7:0] f_chgmask3;
    wire f_valid3;
    wire [7:0] _840;
    wire [7:0] f_chgmask2;
    wire f_valid2;
    wire [7:0] _834;
    wire [7:0] _828;
    wire [7:0] f_chgmask0;
    wire [7:0] _822;
    wire [7:0] f_watch;
    wire [7:0] _823;
    wire [7:0] _829;
    wire [7:0] _835;
    wire [7:0] f_relevant;
    wire [7:0] _842;
    wire _844;
    wire _845;
    wire f_amb_now;
    wire _847;
    wire _851;
    wire [7:0] _813;
    wire [7:0] _3448;
    wire [7:0] _3449;
    wire _3445;
    wire [7:0] _3447;
    wire _3444;
    wire [7:0] _3450;
    wire [7:0] _3452;
    wire [7:0] _142;
    reg [7:0] _812;
    wire [7:0] f_multi_eff;
    wire [7:0] _986;
    wire _988;
    wire _979;
    wire _975;
    wire _976;
    wire _973;
    wire _977;
    wire _980;
    wire [3:0] _970;
    wire _972;
    wire _981;
    wire _968;
    wire _964;
    wire _965;
    wire _962;
    wire _966;
    wire _969;
    wire _960;
    reg [2:0] _954;
    wire [15:0] _955;
    wire _956;
    wire _950;
    wire _957;
    wire _948;
    wire _958;
    wire _961;
    wire [1:0] _947;
    reg _982;
    wire [1:0] _144;
    wire [1:0] _3453;
    wire [1:0] _145;
    reg [1:0] _767;
    wire _769;
    wire _946;
    wire _983;
    wire _943;
    wire _3457;
    wire _3455;
    wire _3458;
    wire _3460;
    wire _3462;
    wire _146;
    reg _760;
    wire [15:0] _3469;
    wire [15:0] _3470;
    wire _3472;
    wire _3463;
    wire _3473;
    wire _3475;
    wire _3476;
    wire _3477;
    wire _3478;
    wire _3480;
    wire _3482;
    wire _147;
    reg _757;
    wire [15:0] _149;
    wire [15:0] _151;
    wire [15:0] _3520;
    wire [15:0] _3521;
    wire [15:0] _3522;
    wire _3524;
    wire _3495;
    wire _3496;
    wire _3498;
    wire _3499;
    wire _3500;
    wire _3501;
    wire _3503;
    wire _152;
    reg g_crc_bad;
    wire _3497;
    wire _3514;
    wire [5:0] _3512;
    wire _3513;
    wire _3515;
    wire _3516;
    wire _3517;
    wire _3518;
    wire _3519;
    wire _3507;
    wire _3505;
    wire _3504;
    wire _3506;
    wire _3508;
    wire _153;
    reg g_resid_chk;
    wire _3525;
    wire _3527;
    wire _3529;
    wire _154;
    reg _754;
    wire _3533;
    wire _3531;
    wire _3534;
    wire _3536;
    wire _3538;
    wire _155;
    reg _746;
    wire [15:0] _3545;
    wire [15:0] _3546;
    wire _3548;
    wire _3539;
    wire _3549;
    wire _3551;
    wire _3552;
    wire _3553;
    wire _3554;
    wire _3556;
    wire _3558;
    wire _156;
    reg _743;
    wire [15:0] _158;
    wire [15:0] _160;
    wire [15:0] _3596;
    wire [15:0] _3597;
    wire [15:0] _3598;
    wire _3600;
    wire _3571;
    wire _3572;
    wire _3574;
    wire _3575;
    wire _3576;
    wire _3577;
    wire _3579;
    wire _161;
    reg g_crc_bad_0;
    wire _3573;
    wire _3590;
    wire _3589;
    wire _3591;
    wire _3592;
    wire _3593;
    wire _3594;
    wire _3595;
    wire _3583;
    wire _3581;
    wire _3580;
    wire _3582;
    wire _3584;
    wire _162;
    reg g_resid_chk_0;
    wire _3601;
    wire _3603;
    wire _3605;
    wire _163;
    reg _740;
    wire [7:0] _165;
    wire [6:0] _731;
    wire [6:0] _730;
    wire _732;
    wire [15:0] _727;
    wire _3610;
    wire _3609;
    wire _3611;
    wire _3608;
    wire _3612;
    wire _3607;
    wire _3613;
    wire [14:0] _3606;
    wire [15:0] _3614;
    wire [15:0] _166;
    reg [15:0] _728;
    wire _729;
    wire [5:0] _724;
    wire [5:0] _3627;
    wire [5:0] _3625;
    wire [5:0] _3628;
    wire _2924;
    wire _2933;
    wire _168;
    wire _2934;
    wire _2925;
    wire _3621;
    wire _3617;
    wire _3615;
    wire _3616;
    wire _3618;
    wire _3622;
    wire f_rx_push;
    wire _2926;
    wire _3623;
    wire [5:0] _3629;
    reg [5:0] _3632;
    wire [5:0] _170;
    wire _725;
    wire _721;
    wire [6:0] _4849;
    wire [7:0] _4850;
    wire _4847;
    wire _4846;
    wire _4845;
    wire _4844;
    wire _4843;
    wire _4842;
    wire _4841;
    wire _4840;
    wire [7:0] _4848;
    wire [5:0] _4832;
    wire [5:0] _4830;
    wire [5:0] _4833;
    wire _2169;
    wire _3647;
    wire _3644;
    wire _172;
    wire _3645;
    wire _2165;
    wire _2166;
    wire _1821;
    wire [2:0] _1815;
    wire _1810;
    wire g_tx_bit;
    wire _1811;
    wire _1812;
    wire _1813;
    wire [2:0] _1816;
    wire _1818;
    wire _1819;
    wire _1785;
    wire _1820;
    wire _1822;
    reg _1825;
    wire _1781;
    wire [5:0] _1772;
    wire _1773;
    wire _1774;
    wire [9:0] _1768;
    wire _1770;
    wire _1771;
    wire _1775;
    wire _4819;
    wire _4820;
    wire _4821;
    wire [1:0] _4824;
    wire _4812;
    wire _4813;
    wire _4814;
    wire _4815;
    wire [1:0] _4817;
    wire [2:0] _4798;
    wire [2:0] _4795;
    wire _4791;
    wire _4789;
    wire _4790;
    wire _4792;
    wire [2:0] _4796;
    wire _4787;
    wire [2:0] _4799;
    wire _4800;
    wire [2:0] _4781;
    wire _4777;
    wire _4775;
    wire _4776;
    wire _4778;
    wire [2:0] _4782;
    wire _4773;
    wire [2:0] _4784;
    wire _4785;
    wire _4801;
    wire _4802;
    wire _4803;
    wire _4769;
    wire _4767;
    wire _4770;
    wire [15:0] _4762;
    wire _4763;
    wire _4760;
    wire _4764;
    wire _4758;
    wire _4759;
    wire _4765;
    wire _4771;
    wire _4804;
    wire [1:0] _4806;
    wire [1:0] _4808;
    wire [1:0] _4754;
    wire _4748;
    wire [1:0] _4750;
    wire [1:0] _4752;
    wire [1:0] _4755;
    wire _3868;
    wire _3869;
    wire _173;
    reg _3635;
    wire _3881;
    wire _3879;
    wire _3880;
    reg _3882;
    wire _3883;
    wire _3884;
    wire _3876;
    wire _3873;
    wire _3870;
    wire _3871;
    wire _3874;
    wire _3875;
    wire _3877;
    wire _3885;
    wire _3887;
    wire _3889;
    wire _3891;
    wire _3893;
    wire _174;
    reg f_lane0_out;
    wire _2093;
    wire _2094;
    wire _1720;
    wire _1717;
    wire _1710;
    wire _1708;
    wire [13:0] _1699;
    wire [15:0] _1700;
    wire [14:0] _1696;
    wire [15:0] _1697;
    wire [15:0] _1701;
    wire [14:0] _1693;
    wire [15:0] _1694;
    wire _1691;
    wire [15:0] _1702;
    reg [15:0] _1705;
    wire _1706;
    wire [13:0] _1683;
    wire [15:0] _1684;
    reg [15:0] _1687;
    wire _4732;
    wire _4733;
    wire [15:0] _4734;
    wire [15:0] _4736;
    wire [15:0] _4738;
    wire _3924;
    wire [16:0] _3920;
    wire _3921;
    wire [16:0] _3914;
    reg [16:0] _3917;
    wire [16:0] _3909;
    wire [16:0] _3908;
    wire [16:0] _3910;
    reg [16:0] _3913;
    wire [7:0] _176;
    wire [8:0] _3928;
    wire [7:0] _3930;
    wire [7:0] _3931;
    wire [7:0] _3932;
    wire [7:0] _3934;
    wire [7:0] _177;
    reg [7:0] _3902;
    wire [8:0] _3927;
    wire [8:0] _3929;
    wire _3935;
    wire _3936;
    wire _3937;
    wire _3939;
    wire _178;
    reg _3907;
    wire [16:0] _3918;
    wire [16:0] _3904;
    wire _3919;
    wire _3922;
    wire _3925;
    wire _3903;
    wire _3926;
    wire [15:0] _4740;
    wire _3898;
    wire _4730;
    wire _4723;
    wire _2334;
    wire _2327;
    wire [2:0] _180;
    wire [2:0] _4712;
    wire [2:0] _4713;
    wire [2:0] _4708;
    wire _4704;
    wire _4702;
    wire _4703;
    wire _4705;
    wire [2:0] _4709;
    wire _4700;
    wire [2:0] _4714;
    wire [2:0] _4715;
    wire [2:0] _4694;
    wire [2:0] _4695;
    wire [2:0] _4690;
    wire _4686;
    wire _4684;
    wire _4685;
    wire _4687;
    wire [2:0] _4691;
    wire _4682;
    wire [2:0] _4696;
    wire [7:0] _3955;
    wire [7:0] _3956;
    wire [7:0] _181;
    reg [7:0] g_lim;
    wire [15:0] _1764;
    wire [15:0] _183;
    wire [14:0] _3543;
    wire [15:0] _3544;
    wire [15:0] _3957;
    wire [15:0] _3958;
    wire [15:0] _3959;
    wire [15:0] _3961;
    wire [15:0] _184;
    reg [15:0] g_sr;
    wire [3:0] _3947;
    wire [3:0] _186;
    wire _3948;
    wire [3:0] _3949;
    wire [7:0] _3951;
    wire [5:0] _188;
    wire [7:0] _3945;
    wire [7:0] _3952;
    wire [15:0] _3953;
    wire _3954;
    wire _3982;
    wire [5:0] _3968;
    wire _3969;
    wire [9:0] _3964;
    wire _3966;
    wire _3962;
    wire _190;
    wire _3963;
    wire _3967;
    wire _3970;
    wire _3972;
    wire _3973;
    wire _3974;
    wire _3975;
    wire _3976;
    wire _3978;
    wire _3980;
    wire _191;
    reg g_len_cap;
    wire _3983;
    wire _3985;
    wire _192;
    reg g_len_known;
    wire [15:0] _1765;
    wire [15:0] _4674;
    wire [15:0] _4675;
    wire [15:0] _4676;
    wire _4657;
    wire _3864;
    wire _3863;
    wire _3862;
    wire _3861;
    wire _3860;
    wire _3859;
    wire _3858;
    wire _3854;
    wire _3853;
    wire _3852;
    wire _3851;
    wire _3850;
    wire _3849;
    wire _3848;
    wire [7:0] _3989;
    wire [7:0] _193;
    reg [7:0] _3988;
    wire [7:0] _194;
    wire _3839;
    wire _3840;
    reg [7:0] _3841;
    wire _3833;
    wire _3834;
    reg [7:0] _3835;
    wire _3827;
    wire _3828;
    reg [7:0] _3829;
    wire _3821;
    wire _3822;
    reg [7:0] _3823;
    wire _3815;
    wire _3816;
    reg [7:0] _3817;
    wire _3809;
    wire _3810;
    reg [7:0] _3811;
    wire _3803;
    wire _3804;
    reg [7:0] _3805;
    wire _3797;
    wire _3798;
    reg [7:0] _3799;
    wire _3791;
    wire _3792;
    reg [7:0] _3793;
    wire _3785;
    wire _3786;
    reg [7:0] _3787;
    wire _3779;
    wire _3780;
    reg [7:0] _3781;
    wire _3773;
    wire _3774;
    reg [7:0] _3775;
    wire _3767;
    wire _3768;
    reg [7:0] _3769;
    wire _3761;
    wire _3762;
    reg [7:0] _3763;
    wire _3755;
    wire _3756;
    reg [7:0] _3757;
    wire _3749;
    wire _3750;
    reg [7:0] _3751;
    wire _3743;
    wire _3744;
    reg [7:0] _3745;
    wire _3737;
    wire _3738;
    reg [7:0] _3739;
    wire _3731;
    wire _3732;
    reg [7:0] _3733;
    wire _3725;
    wire _3726;
    reg [7:0] _3727;
    wire _3719;
    wire _3720;
    reg [7:0] _3721;
    wire _3713;
    wire _3714;
    reg [7:0] _3715;
    wire _3707;
    wire _3708;
    reg [7:0] _3709;
    wire _3701;
    wire _3702;
    reg [7:0] _3703;
    wire _3695;
    wire _3696;
    reg [7:0] _3697;
    wire _3689;
    wire _3690;
    reg [7:0] _3691;
    wire _3683;
    wire _3684;
    reg [7:0] _3685;
    wire _3677;
    wire _3678;
    reg [7:0] _3679;
    wire _3671;
    wire _3672;
    reg [7:0] _3673;
    wire _3665;
    wire _3666;
    reg [7:0] _3667;
    wire _3659;
    wire _3660;
    reg [7:0] _3661;
    wire [4:0] _3991;
    wire [4:0] _3992;
    wire [4:0] _195;
    reg [4:0] _3651;
    wire _3653;
    wire _3654;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _4000;
    wire [7:0] _3998;
    wire [7:0] _4001;
    wire [7:0] _196;
    reg [7:0] _3997;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _4042;
    wire [7:0] _4009;
    wire [7:0] _4007;
    wire [7:0] _4010;
    wire [7:0] _197;
    reg [7:0] _4006;
    wire [6:0] _4027;
    wire [7:0] _4028;
    wire [6:0] _4025;
    wire _4023;
    wire _4022;
    wire _4021;
    wire _4020;
    wire _4019;
    wire _4018;
    wire _4017;
    wire _4016;
    wire [2:0] _4014;
    wire [2:0] _4013;
    wire [2:0] _4012;
    wire [2:0] _4011;
    reg [2:0] _4015;
    reg _4024;
    wire [7:0] _4026;
    reg [7:0] _4029;
    wire [7:0] _4030;
    wire [7:0] _198;
    reg [7:0] _720;
    wire _4008;
    wire _4034;
    wire _4002;
    wire _4003;
    wire _4032;
    wire [1:0] _2246;
    wire [1:0] _2245;
    wire [1:0] _2244;
    wire [1:0] _2243;
    reg [1:0] _2247;
    wire [1:0] _2249;
    wire _2251;
    wire _2252;
    reg f_eng_push;
    wire _2261;
    wire _2258;
    wire _2259;
    wire _2257;
    wire _2260;
    wire _2262;
    wire _4035;
    wire _199;
    reg _2238;
    wire [7:0] _4041;
    wire _3999;
    wire _4039;
    wire _2200;
    wire _2201;
    wire _2202;
    wire _3993;
    wire _3994;
    wire _4037;
    wire _4040;
    wire _200;
    reg _2199;
    wire _2205;
    wire _2204;
    wire _2206;
    wire [7:0] _4043;
    wire [7:0] _4044;
    wire [7:0] _201;
    wire [7:0] _202;
    wire [7:0] _204;
    wire [7:0] _3641;
    reg [7:0] _3655;
    wire [4:0] _4567;
    wire _4564;
    wire _2352;
    wire _2353;
    wire _2354;
    wire _2350;
    wire _1553;
    wire _4553;
    wire _4554;
    wire _4555;
    wire [1:0] _4558;
    wire _4546;
    wire _4547;
    wire _4548;
    wire _4549;
    wire [1:0] _4551;
    wire [2:0] _4532;
    wire [2:0] _4529;
    wire _4525;
    wire _4523;
    wire _4524;
    wire _4526;
    wire [2:0] _4530;
    wire _4521;
    wire [2:0] _4533;
    wire _4534;
    wire [2:0] _4515;
    wire _4511;
    wire _4509;
    wire _4510;
    wire _4512;
    wire [2:0] _4516;
    wire _4507;
    wire [2:0] _4518;
    wire _4519;
    wire _4535;
    wire _4536;
    wire _4537;
    wire _4503;
    wire _4501;
    wire _4504;
    wire [15:0] _4496;
    wire _4497;
    wire _4494;
    wire _4498;
    wire _4492;
    wire _4493;
    wire _4499;
    wire _4505;
    wire _4538;
    wire [1:0] _4540;
    wire [1:0] _4542;
    wire [1:0] _4488;
    wire _4482;
    wire [1:0] _4484;
    wire [1:0] _4486;
    wire [1:0] _4489;
    wire _4075;
    wire _4076;
    wire _205;
    reg _4047;
    wire _4088;
    wire _4086;
    wire _4087;
    reg _4089;
    wire _4090;
    wire _4091;
    wire _1558;
    wire _1556;
    wire _1559;
    wire _1560;
    wire _1561;
    wire _4083;
    wire _4080;
    wire _4077;
    wire _4078;
    wire _4081;
    wire _4082;
    wire _4084;
    wire _4092;
    wire _4094;
    wire _4096;
    wire _4098;
    wire _4100;
    wire _206;
    reg f_lane1_out;
    wire _2136;
    wire _2137;
    wire _2130;
    wire _2131;
    wire _2127;
    wire _208;
    wire _2124;
    wire _2125;
    wire _2126;
    wire _2128;
    wire _2132;
    wire _2133;
    wire _2138;
    wire [1:0] _4491;
    wire _1501;
    wire _1502;
    reg _1498;
    wire _1499;
    wire _1491;
    wire _1490;
    wire _1489;
    wire _1488;
    wire _1487;
    wire _1486;
    wire _1485;
    wire _1484;
    wire [2:0] _210;
    reg _1492;
    reg _1495;
    wire _1500;
    wire _212;
    wire _1503;
    wire _1482;
    wire _1479;
    wire _1472;
    wire _1470;
    wire [13:0] _1461;
    wire [15:0] _1462;
    wire [14:0] _1458;
    wire [15:0] _1459;
    wire [15:0] _1463;
    wire [14:0] _1455;
    wire [15:0] _1456;
    wire _1453;
    wire [15:0] _1464;
    reg [15:0] _1467;
    wire _1468;
    wire [13:0] _1445;
    wire [15:0] _1446;
    reg [15:0] _1449;
    wire _4470;
    wire _4471;
    wire [15:0] _4472;
    wire [15:0] _4474;
    wire [15:0] _4476;
    wire _4131;
    wire [14:0] _1474;
    wire [15:0] _1475;
    reg [15:0] _1478;
    wire [16:0] _4127;
    wire _4128;
    wire [16:0] _4121;
    reg [16:0] _4124;
    wire [15:0] _214;
    wire [16:0] _4115;
    wire [16:0] _4117;
    reg [16:0] _4120;
    wire [7:0] _216;
    wire [8:0] _4135;
    wire [7:0] _4137;
    wire [7:0] _4138;
    wire [7:0] _4139;
    wire [7:0] _4141;
    wire [7:0] _217;
    reg [7:0] _4109;
    wire [8:0] _4134;
    wire [8:0] _4136;
    wire _4142;
    wire _4143;
    wire _4144;
    wire _4146;
    wire _218;
    reg _4114;
    wire [16:0] _4125;
    wire [16:0] _4111;
    wire _4126;
    wire _4129;
    wire _4132;
    wire _4110;
    wire _4133;
    wire [15:0] _4478;
    wire _4105;
    wire _4468;
    wire _2016;
    wire _1992;
    wire _1993;
    wire _4448;
    wire _4395;
    wire _1612;
    wire f_pkt_wr1;
    wire _1594;
    wire _1614;
    wire _1589;
    wire _1583;
    wire [2:0] _1577;
    wire _1572;
    wire g_tx_bit_0;
    wire _1573;
    wire _1574;
    wire _1575;
    wire [2:0] _1578;
    wire _1580;
    wire _1581;
    wire _1547;
    wire _1582;
    wire _1584;
    reg _1587;
    wire _1543;
    wire [5:0] _1534;
    wire _1535;
    wire _1536;
    wire [9:0] _1530;
    wire _1532;
    wire _1533;
    wire _1537;
    wire [2:0] _220;
    wire [2:0] _4387;
    wire [2:0] _4388;
    wire [2:0] _4383;
    wire _4379;
    wire _4377;
    wire _4378;
    wire _4380;
    wire [2:0] _4384;
    wire _4375;
    wire [2:0] _4389;
    wire [2:0] _4390;
    wire [2:0] _4369;
    wire [2:0] _4370;
    wire [2:0] _4365;
    wire _4361;
    wire _4359;
    wire _4360;
    wire _4362;
    wire [2:0] _4366;
    wire _4357;
    wire [2:0] _4371;
    wire [7:0] _4162;
    wire [7:0] _4163;
    wire [7:0] _221;
    reg [7:0] g_lim_0;
    wire [15:0] _1526;
    wire [15:0] _223;
    wire [14:0] _3467;
    wire [15:0] _3468;
    wire [15:0] _4164;
    wire [15:0] _4165;
    wire [15:0] _4166;
    wire [15:0] _4168;
    wire [15:0] _224;
    reg [15:0] g_sr_0;
    wire [3:0] _4154;
    wire [3:0] _226;
    wire _4155;
    wire [3:0] _4156;
    wire [7:0] _4158;
    wire [5:0] _228;
    wire [7:0] _4152;
    wire [7:0] _4159;
    wire [15:0] _4160;
    wire _4161;
    wire _4189;
    wire [5:0] _4175;
    wire _4176;
    wire [9:0] _4171;
    wire _4173;
    wire _4169;
    wire _230;
    wire _4170;
    wire _4174;
    wire _4177;
    wire _4179;
    wire _4180;
    wire _4181;
    wire _4182;
    wire _4183;
    wire _4185;
    wire _4187;
    wire _231;
    reg g_len_cap_0;
    wire _4190;
    wire _4192;
    wire _232;
    reg g_len_known_0;
    wire [15:0] _1527;
    wire [15:0] _4349;
    wire [15:0] _4350;
    wire [15:0] _4351;
    wire _4332;
    wire _4071;
    wire _4070;
    wire _4069;
    wire _4068;
    wire _4067;
    wire _4066;
    wire _4065;
    wire _4061;
    wire _4060;
    wire _4059;
    wire _4058;
    wire _4057;
    wire _4056;
    wire _4055;
    wire [7:0] _2073;
    wire [7:0] _2072;
    wire [7:0] _2071;
    wire [7:0] _2070;
    wire [7:0] _2069;
    wire [7:0] _2068;
    wire [7:0] _2067;
    wire [7:0] _2066;
    wire [7:0] _2065;
    wire [7:0] _2064;
    wire [7:0] _2063;
    wire [7:0] _2062;
    wire [7:0] _2061;
    wire [7:0] _2060;
    wire [7:0] _2059;
    wire [7:0] _2058;
    reg [11:0] _1880;
    wire [11:0] _2034;
    wire [11:0] _4193;
    wire [11:0] _4194;
    wire [11:0] _233;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _2035;
    wire [11:0] _2031;
    wire [11:0] _4195;
    wire [11:0] _4196;
    wire [11:0] _234;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _2032;
    wire _1405;
    wire [11:0] _236;
    wire [12:0] _1393;
    wire _1399;
    wire _1400;
    wire _4200;
    wire _4201;
    wire _237;
    reg _2051;
    wire _4228;
    wire _4229;
    wire _239;
    wire _4202;
    wire _240;
    reg _4199;
    wire _4225;
    wire _1626;
    wire _1627;
    wire [12:0] _1621;
    wire [11:0] _242;
    wire [12:0] _1620;
    wire [12:0] f_pkt_addr1;
    wire _1623;
    wire _1624;
    wire [11:0] _244;
    wire [11:0] _4209;
    wire [11:0] _4210;
    wire [11:0] _4207;
    wire _4205;
    wire [11:0] _4208;
    wire [11:0] _4211;
    wire [11:0] _4213;
    wire [11:0] _245;
    reg [11:0] _1618;
    wire _1619;
    wire _1625;
    wire _1628;
    wire _2011;
    wire _2006;
    wire _2001;
    wire _4221;
    wire _4223;
    wire _246;
    reg _1999;
    wire _1995;
    wire _1996;
    wire _2000;
    wire _2002;
    wire _2007;
    wire _2012;
    wire f_pkt_tx_req1;
    wire _2022;
    wire _2023;
    wire _2019;
    wire _2020;
    wire _2021;
    wire _2024;
    wire f_pkt_gh;
    wire _4226;
    wire _4230;
    wire _4232;
    wire _4234;
    wire _4236;
    wire _247;
    reg _2027;
    wire _4237;
    wire _248;
    wire _1401;
    wire _1402;
    wire _1403;
    wire _250;
    wire _1404;
    wire _1406;
    wire [11:0] _4238;
    wire [11:0] _251;
    reg [11:0] _1879;
    wire [11:0] _2033;
    wire [11:0] _2036;
    wire [11:0] _2037;
    wire [3:0] _4239;
    wire [3:0] _252;
    reg [3:0] _2057;
    reg [7:0] _2074;
    wire [7:0] _4243;
    wire [7:0] _253;
    reg [7:0] _4242;
    wire [7:0] _254;
    wire _4048;
    wire _4049;
    wire [7:0] _4050;
    wire _255;
    wire _2348;
    wire _2346;
    wire _2347;
    wire _2349;
    wire [7:0] _4052;
    wire [6:0] _1644;
    wire [7:0] _1645;
    wire [6:0] _1636;
    wire [7:0] _1643;
    wire [7:0] _1646;
    wire [7:0] _4248;
    wire [7:0] _4249;
    wire [7:0] _4250;
    wire [7:0] _4251;
    wire [7:0] _4244;
    wire [7:0] _4245;
    wire [7:0] _4246;
    wire [7:0] _4247;
    wire [7:0] _4252;
    wire [7:0] _256;
    reg [7:0] g_byte;
    wire _2343;
    wire _2340;
    wire _2341;
    wire _2344;
    wire [7:0] _4053;
    wire _4054;
    wire [7:0] _4062;
    wire _258;
    wire [7:0] _4063;
    wire _4064;
    wire [2:0] _4260;
    wire [2:0] _4261;
    wire [2:0] _4262;
    wire [2:0] _4263;
    wire [2:0] _4264;
    wire [2:0] _4254;
    wire [2:0] _4255;
    wire [2:0] _4256;
    wire [2:0] _4257;
    wire [2:0] _4258;
    wire [2:0] _4265;
    wire [2:0] _4267;
    wire [2:0] _259;
    reg [2:0] g_bitpos;
    reg _4072;
    wire _261;
    wire [31:0] _263;
    wire [30:0] _4320;
    wire [31:0] _4322;
    wire _4313;
    wire _4314;
    wire [31:0] _4316;
    wire [30:0] _4310;
    wire [31:0] _4312;
    wire [31:0] _4317;
    wire [5:0] _265;
    wire [5:0] _4306;
    wire _4307;
    wire _4308;
    wire [9:0] _4301;
    wire _4303;
    wire _4304;
    wire _267;
    wire _4300;
    wire _4305;
    wire _4309;
    wire [31:0] _4318;
    wire [31:0] _4319;
    wire [5:0] _269;
    wire [5:0] _4277;
    wire [5:0] _4278;
    wire [5:0] _4279;
    wire [5:0] _4280;
    wire [5:0] _4271;
    wire [5:0] _4272;
    wire [5:0] _4273;
    wire [5:0] _4274;
    wire [5:0] _4275;
    wire [5:0] _4281;
    wire [5:0] _4282;
    wire [5:0] _4284;
    wire [5:0] _270;
    reg [5:0] g_left;
    wire _1568;
    wire _1569;
    wire _3487;
    wire _3486;
    wire _3488;
    wire _3489;
    wire [31:0] _4323;
    wire [31:0] _4324;
    wire [31:0] _4325;
    wire [31:0] _272;
    wire _4291;
    wire _4292;
    wire [31:0] _4294;
    wire [30:0] _4288;
    wire [31:0] _4290;
    wire [31:0] _4295;
    wire [30:0] _4285;
    wire [31:0] _4287;
    wire [31:0] _4296;
    wire [31:0] _4297;
    wire [31:0] _4298;
    wire [31:0] _4299;
    wire [31:0] _4326;
    wire [31:0] _4327;
    wire [31:0] _4329;
    wire [31:0] _273;
    reg [31:0] g_crc;
    wire _3493;
    wire _3494;
    wire _4073;
    wire _4074;
    wire _4330;
    wire _4331;
    wire _4333;
    wire _4335;
    wire _274;
    reg g_last;
    wire _2150;
    wire _2147;
    wire _2151;
    wire _4337;
    wire _4338;
    wire _4339;
    wire _4341;
    wire _275;
    reg g_prev;
    wire _1641;
    wire _1638;
    wire _1642;
    wire _2152;
    wire _2153;
    wire _2154;
    wire [15:0] _4352;
    wire [15:0] _4343;
    wire [15:0] _4344;
    wire [15:0] _4345;
    wire [15:0] _4346;
    wire [15:0] _4347;
    wire [15:0] _4353;
    wire [15:0] _4355;
    wire [15:0] _276;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _1563;
    wire _1570;
    wire [2:0] _4372;
    wire [2:0] _4373;
    wire [2:0] _4391;
    wire [2:0] _4393;
    wire [2:0] _277;
    reg [2:0] g_run;
    wire _1512;
    wire [1:0] _279;
    wire _1507;
    wire _1508;
    wire _1513;
    wire _1514;
    wire _1515;
    wire _1529;
    wire _1538;
    wire _1544;
    wire _1588;
    wire f_pkt_push1;
    wire _1615;
    wire f_pkt_acc1;
    wire _4397;
    wire _4399;
    wire _280;
    reg f_pkt_wv1;
    wire _2014;
    wire _2015;
    wire _4446;
    wire _1988;
    wire _1989;
    wire [6:0] _1395;
    wire _4403;
    wire [6:0] _282;
    wire _4401;
    wire _4404;
    wire [6:0] _4406;
    wire [6:0] _4407;
    wire [6:0] _283;
    reg [6:0] _1396;
    wire [12:0] _1398;
    wire _1848;
    wire _1849;
    wire [12:0] _1843;
    wire [11:0] _285;
    wire [12:0] _1842;
    wire [12:0] f_pkt_addr0;
    wire _1845;
    wire _1846;
    wire [11:0] _287;
    wire [11:0] _4426;
    wire [11:0] _4423;
    wire _4421;
    wire [11:0] _4424;
    wire [1:0] _4410;
    wire [1:0] _4412;
    wire [1:0] _288;
    reg [1:0] _1610;
    wire _1834;
    wire _1606;
    wire f_rmw_go;
    wire f_pkt_wr0;
    wire _4414;
    wire _4416;
    wire _4418;
    wire _289;
    reg f_pkt_wv0;
    wire _1832;
    wire _1836;
    wire _1827;
    wire f_pkt_push0;
    wire _1837;
    wire f_pkt_acc0;
    wire [11:0] _4427;
    wire [11:0] _4429;
    wire [11:0] _290;
    reg [11:0] _1840;
    wire _1841;
    wire _1847;
    wire _1850;
    wire _4436;
    wire _4438;
    wire _4440;
    wire _291;
    reg _1984;
    wire _1985;
    wire _1980;
    wire _1975;
    wire _4442;
    wire _4444;
    wire _292;
    reg _1973;
    wire _1969;
    wire _1970;
    wire _1974;
    wire _1976;
    wire _1981;
    wire _1986;
    wire f_pkt_tx_req0;
    wire _1990;
    wire f_pkt_g0;
    wire _4445;
    wire _4447;
    wire _4449;
    wire _294;
    wire f_spec_we;
    wire _4451;
    wire _295;
    reg _1597;
    wire _1967;
    wire _1603;
    wire _297;
    wire _1602;
    wire f_store_we;
    wire _1599;
    wire f_fetch_rd;
    wire _1601;
    wire _1605;
    wire _1966;
    wire _1968;
    wire _1994;
    wire f_pkt_g1;
    wire _4452;
    wire _4454;
    wire _4456;
    wire _298;
    reg _2010;
    wire _4461;
    wire _4457;
    wire _4458;
    wire _4459;
    wire _4463;
    wire _4204;
    wire _4465;
    wire _4217;
    wire _4215;
    wire _4218;
    wire _4219;
    wire _4467;
    wire _299;
    reg _2005;
    wire _4469;
    wire _300;
    wire _1548;
    wire _302;
    wire _1549;
    wire _1550;
    wire _1551;
    wire _4102;
    wire _751;
    wire _4101;
    wire _4103;
    wire _4104;
    wire _4106;
    wire [15:0] _4479;
    wire [15:0] _4481;
    wire [15:0] _303;
    reg [15:0] _1443;
    wire _1450;
    wire _1451;
    wire _1440;
    wire _1452;
    wire _1469;
    wire _1471;
    wire _1480;
    wire [1:0] _305;
    wire _1436;
    wire _1437;
    wire _1434;
    wire _1438;
    wire _1431;
    reg _1428;
    wire _1421;
    wire _1420;
    wire _1419;
    wire _1418;
    wire _1417;
    wire _1416;
    wire _1415;
    wire _1414;
    wire [2:0] _307;
    reg _1422;
    reg _1425;
    wire _1429;
    wire _1430;
    wire _1432;
    wire _1439;
    wire _1483;
    wire _309;
    wire _1504;
    wire _311;
    wire _1413;
    wire _1505;
    wire [1:0] _4543;
    wire _1546;
    wire [1:0] _4545;
    wire _4269;
    wire [1:0] _4552;
    wire _2123;
    wire [1:0] _4559;
    wire _2120;
    wire _2121;
    wire [1:0] _4561;
    wire [1:0] _312;
    reg [1:0] g_mode;
    wire _1412;
    wire _1552;
    wire _1554;
    wire _1562;
    wire _2345;
    wire _2351;
    wire _2355;
    wire _2336;
    wire _2337;
    wire _2338;
    wire _2339;
    wire _2356;
    wire _2321;
    wire _2319;
    wire _2322;
    wire _4562;
    wire _4563;
    wire _313;
    wire _4565;
    wire [4:0] _4568;
    wire [4:0] _314;
    reg [4:0] _3640;
    reg [7:0] _3842;
    wire _3636;
    wire _3637;
    wire [7:0] _3843;
    wire _315;
    wire _2332;
    wire _2330;
    wire _2331;
    wire _2333;
    wire [7:0] _3845;
    wire [6:0] _1866;
    wire [7:0] _1867;
    wire [6:0] _1858;
    wire [7:0] _1865;
    wire [7:0] _1868;
    wire [7:0] _4573;
    wire [7:0] _4574;
    wire [7:0] _4575;
    wire [7:0] _4576;
    wire [7:0] _4569;
    wire [7:0] _4570;
    wire [7:0] _4571;
    wire [7:0] _4572;
    wire [7:0] _4577;
    wire [7:0] _316;
    reg [7:0] g_byte_0;
    wire [7:0] _3846;
    wire _3847;
    wire [7:0] _3855;
    wire _318;
    wire [7:0] _3856;
    wire _3857;
    wire [2:0] _4585;
    wire [2:0] _4586;
    wire [2:0] _4587;
    wire [2:0] _4588;
    wire [2:0] _4589;
    wire [2:0] _4579;
    wire [2:0] _4580;
    wire [2:0] _4581;
    wire [2:0] _4582;
    wire [2:0] _4583;
    wire [2:0] _4590;
    wire [2:0] _4592;
    wire [2:0] _319;
    reg [2:0] g_bitpos_0;
    reg _3865;
    wire _321;
    wire [31:0] _323;
    wire [30:0] _4645;
    wire [31:0] _4647;
    wire _4638;
    wire _4639;
    wire [31:0] _4641;
    wire [30:0] _4635;
    wire [31:0] _4637;
    wire [31:0] _4642;
    wire [5:0] _325;
    wire [5:0] _4631;
    wire _4632;
    wire _4633;
    wire [9:0] _4626;
    wire _4628;
    wire _4629;
    wire _327;
    wire _4625;
    wire _4630;
    wire _4634;
    wire [31:0] _4643;
    wire [31:0] _4644;
    wire [5:0] _329;
    wire [5:0] _4602;
    wire [5:0] _4603;
    wire [5:0] _4604;
    wire [5:0] _4605;
    wire [5:0] _4596;
    wire [5:0] _4597;
    wire [5:0] _4598;
    wire [5:0] _4599;
    wire [5:0] _4600;
    wire [5:0] _4606;
    wire [5:0] _4607;
    wire [5:0] _4609;
    wire [5:0] _330;
    reg [5:0] g_left_0;
    wire _1806;
    wire _1807;
    wire _3563;
    wire _3562;
    wire _3564;
    wire _3565;
    wire [31:0] _4648;
    wire _1752;
    wire [31:0] _4649;
    wire [31:0] _4650;
    wire [31:0] _332;
    wire _4616;
    wire _4617;
    wire [31:0] _4619;
    wire [30:0] _4613;
    wire [31:0] _4615;
    wire [31:0] _4620;
    wire [30:0] _4610;
    wire [31:0] _4612;
    wire [31:0] _4621;
    wire [31:0] _4622;
    wire [31:0] _4623;
    wire [31:0] _4624;
    wire [31:0] _4651;
    wire [31:0] _4652;
    wire [31:0] _4654;
    wire [31:0] _333;
    reg [31:0] g_crc_0;
    wire _3569;
    wire _3570;
    wire _3866;
    wire _3867;
    wire _4655;
    wire _4656;
    wire _4658;
    wire _4660;
    wire _334;
    reg g_last_0;
    wire _2107;
    wire _2104;
    wire _2108;
    wire _4662;
    wire _4663;
    wire _4664;
    wire _4666;
    wire _335;
    reg g_prev_0;
    wire _1863;
    wire _1860;
    wire _1864;
    wire _2109;
    wire _2110;
    wire _2111;
    wire [15:0] _4677;
    wire [15:0] _4668;
    wire [15:0] _4669;
    wire [15:0] _4670;
    wire [15:0] _4671;
    wire [15:0] _4672;
    wire [15:0] _4678;
    wire [15:0] _4680;
    wire [15:0] _336;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _1801;
    wire _1808;
    wire [2:0] _4697;
    wire [2:0] _4698;
    wire [2:0] _4716;
    wire [2:0] _4718;
    wire [2:0] _337;
    reg [2:0] g_run_0;
    wire _1750;
    wire [1:0] _339;
    wire _1745;
    wire _1746;
    wire _1751;
    wire _2324;
    wire _2325;
    wire _2328;
    wire _1739;
    wire _1740;
    reg _1736;
    wire _1737;
    wire _1729;
    wire _1728;
    wire _1727;
    wire _1726;
    wire _1725;
    wire _1724;
    wire _1723;
    wire _1722;
    wire [2:0] _341;
    reg _1730;
    reg _1733;
    wire _1738;
    wire _343;
    wire _1741;
    wire [15:0] _345;
    wire [14:0] _1712;
    wire [15:0] _1713;
    reg [15:0] _1716;
    wire _1796;
    wire _1794;
    wire _1797;
    wire _1798;
    wire _1799;
    wire _1791;
    wire _1790;
    wire _1792;
    wire _1800;
    wire _2329;
    wire _2335;
    wire _4719;
    wire _4720;
    wire _4721;
    wire _4725;
    wire _4420;
    wire _4727;
    wire _4433;
    wire _4431;
    wire _4434;
    wire _4435;
    wire _4729;
    wire _346;
    reg _1979;
    wire _4731;
    wire _347;
    wire _1786;
    wire _349;
    wire _1787;
    wire _1788;
    wire _1789;
    wire _3895;
    wire _737;
    wire _3894;
    wire _3896;
    wire _3897;
    wire _3899;
    wire [15:0] _4741;
    wire [15:0] _4743;
    wire [15:0] _350;
    reg [15:0] _1681;
    wire _1688;
    wire _1689;
    wire _1678;
    wire _1690;
    wire _1707;
    wire _1709;
    wire _1718;
    wire _1674;
    wire _1675;
    wire _1672;
    wire _1676;
    wire _1669;
    reg _1666;
    wire _1659;
    wire _1658;
    wire _1657;
    wire _1656;
    wire _1655;
    wire _1654;
    wire _1653;
    wire _1652;
    wire [2:0] _352;
    reg _1660;
    reg _1663;
    wire _1667;
    wire _1668;
    wire _1670;
    wire _1677;
    wire _1721;
    wire _1742;
    wire [1:0] _354;
    wire _2087;
    wire _2088;
    wire _356;
    wire _2084;
    wire _358;
    wire _360;
    wire _2081;
    wire _2082;
    wire _2083;
    wire _2085;
    wire _2089;
    wire _2090;
    wire _2095;
    wire [1:0] _4757;
    wire [1:0] _4809;
    wire _1784;
    wire [1:0] _4811;
    wire _4594;
    wire [1:0] _4818;
    wire _2080;
    wire [1:0] _4825;
    wire [2:0] _3187;
    wire [2:0] _3186;
    wire [2:0] _3185;
    wire [2:0] _3184;
    reg [2:0] _3188;
    wire _3180;
    wire _3179;
    wire _3178;
    wire _3177;
    reg _3181;
    wire _4744;
    wire _4745;
    wire [2:0] _4747;
    wire [2:0] _361;
    wire _2077;
    wire _2078;
    wire [1:0] _4827;
    wire [1:0] _362;
    reg [1:0] g_mode_0;
    wire _1650;
    wire _1651;
    wire _1743;
    wire _1753;
    wire _1767;
    wire _1776;
    wire _1782;
    wire _1826;
    wire _2167;
    wire _3619;
    wire _364;
    wire _3620;
    wire _365;
    wire _3646;
    wire _3648;
    wire _4828;
    wire [5:0] _4834;
    reg [5:0] _4837;
    wire [5:0] _366;
    wire _723;
    wire [7:0] _4839;
    wire [1:0] _2316;
    wire [1:0] _2314;
    wire [1:0] _2313;
    wire [1:0] _2312;
    wire [1:0] _2311;
    reg [1:0] _2315;
    wire [1:0] _2317;
    reg [7:0] _4851;
    wire [7:0] _4852;
    wire [7:0] _367;
    reg [7:0] _716;
    wire _717;
    wire [7:0] _4863;
    wire [7:0] _4862;
    wire [7:0] _4861;
    wire [1:0] _4858;
    wire [111:0] _836;
    wire [1:0] _4856;
    wire [111:0] _830;
    wire [1:0] _4855;
    wire [1:0] _4854;
    wire [1:0] _4853;
    reg [1:0] _4857;
    wire [1:0] _4859;
    reg [7:0] _4864;
    wire [7:0] _4865;
    wire [7:0] _368;
    reg [7:0] _711;
    wire _713;
    wire [3:0] _941;
    reg _942;
    wire _944;
    wire [15:0] _936;
    wire _938;
    wire [15:0] _927;
    wire [16:0] _928;
    wire [16:0] _929;
    reg [16:0] _932;
    wire _933;
    wire _934;
    wire [15:0] _923;
    wire _925;
    wire [2:0] _671;
    wire [2:0] _4880;
    wire _4876;
    wire _4877;
    wire _4874;
    wire _4878;
    wire [2:0] _4881;
    wire _4871;
    wire _4872;
    wire _4870;
    wire _4873;
    wire [2:0] _4883;
    wire _4867;
    wire [2:0] _4869;
    wire _4866;
    wire [2:0] _4884;
    wire [2:0] _369;
    reg [2:0] _667;
    wire _669;
    wire [2:0] _672;
    wire _662;
    wire _663;
    wire _661;
    wire _664;
    wire [2:0] _674;
    wire _658;
    wire _659;
    wire [2:0] _675;
    wire _907;
    wire [2:0] _909;
    wire [2:0] _650;
    wire [2:0] _4899;
    wire _4895;
    wire _4896;
    wire _4893;
    wire _4897;
    wire [2:0] _4900;
    wire _4890;
    wire _4891;
    wire _4889;
    wire _4892;
    wire [2:0] _4902;
    wire _4886;
    wire [2:0] _4888;
    wire _4885;
    wire [2:0] _4903;
    wire [2:0] _370;
    reg [2:0] _646;
    wire _648;
    wire [2:0] _651;
    wire _641;
    wire _642;
    wire _640;
    wire _643;
    wire [2:0] _653;
    wire _637;
    wire _638;
    wire [2:0] _654;
    wire _904;
    wire [2:0] _906;
    wire _910;
    wire [2:0] _911;
    wire [2:0] _627;
    wire [2:0] _4918;
    wire _4914;
    wire _4915;
    wire _4912;
    wire _4916;
    wire [2:0] _4919;
    wire _4909;
    wire _4910;
    wire _4908;
    wire _4911;
    wire [2:0] _4921;
    wire _4905;
    wire [2:0] _4907;
    wire _4904;
    wire [2:0] _4922;
    wire [2:0] _371;
    reg [2:0] _623;
    wire _625;
    wire [2:0] _628;
    wire _618;
    wire _619;
    wire _617;
    wire _620;
    wire [2:0] _630;
    wire _614;
    wire _615;
    wire [2:0] _631;
    wire _899;
    wire [2:0] _901;
    wire [2:0] _606;
    wire [2:0] _4937;
    wire _4933;
    wire _4934;
    wire _4931;
    wire _4935;
    wire [2:0] _4938;
    wire _4928;
    wire _4929;
    wire _4927;
    wire _4930;
    wire [2:0] _4940;
    wire _4924;
    wire [2:0] _4926;
    wire _4923;
    wire [2:0] _4941;
    wire [2:0] _372;
    reg [2:0] _602;
    wire _604;
    wire [2:0] _607;
    wire _597;
    wire _598;
    wire _596;
    wire _599;
    wire [2:0] _609;
    wire _593;
    wire _594;
    wire [2:0] _610;
    wire _896;
    wire [2:0] _898;
    wire _902;
    wire [2:0] _903;
    wire _912;
    wire [2:0] _913;
    wire [2:0] _581;
    wire [2:0] _4956;
    wire _4952;
    wire _4953;
    wire _4950;
    wire _4954;
    wire [2:0] _4957;
    wire _4947;
    wire _4948;
    wire _4946;
    wire _4949;
    wire [2:0] _4959;
    wire _4943;
    wire [2:0] _4945;
    wire _4942;
    wire [2:0] _4960;
    wire [2:0] _373;
    reg [2:0] _577;
    wire _579;
    wire [2:0] _582;
    wire _572;
    wire _573;
    wire _571;
    wire _574;
    wire [2:0] _584;
    wire _568;
    wire _569;
    wire [2:0] _585;
    wire _889;
    wire [2:0] _891;
    wire [2:0] _560;
    wire [2:0] _4975;
    wire _4971;
    wire _4972;
    wire _4969;
    wire _4973;
    wire [2:0] _4976;
    wire _4966;
    wire _4967;
    wire _4965;
    wire _4968;
    wire [2:0] _4978;
    wire _4962;
    wire [2:0] _4964;
    wire _4961;
    wire [2:0] _4979;
    wire [2:0] _374;
    reg [2:0] _556;
    wire _558;
    wire [2:0] _561;
    wire _551;
    wire _552;
    wire _550;
    wire _553;
    wire [2:0] _563;
    wire _547;
    wire _548;
    wire [2:0] _564;
    wire _886;
    wire [2:0] _888;
    wire _892;
    wire [2:0] _893;
    wire [2:0] _537;
    wire [2:0] _4994;
    wire _4990;
    wire _4991;
    wire _4988;
    wire _4992;
    wire [2:0] _4995;
    wire _4985;
    wire _4986;
    wire _4984;
    wire _4987;
    wire [2:0] _4997;
    wire _4981;
    wire [2:0] _4983;
    wire _4980;
    wire [2:0] _4998;
    wire [2:0] _375;
    reg [2:0] _533;
    wire _535;
    wire [2:0] _538;
    wire _528;
    wire _529;
    wire _527;
    wire _530;
    wire [2:0] _540;
    wire _524;
    wire _525;
    wire [2:0] _541;
    wire _881;
    wire [2:0] _883;
    wire [2:0] _516;
    wire [2:0] _5013;
    wire _5009;
    wire _5010;
    wire _5007;
    wire _5011;
    wire [2:0] _5014;
    wire _5004;
    wire _5005;
    wire _5003;
    wire _5006;
    wire [2:0] _5016;
    wire _5000;
    wire [2:0] _5002;
    wire _4999;
    wire [2:0] _5017;
    wire [2:0] _376;
    reg [2:0] _512;
    wire _514;
    wire [2:0] _517;
    wire _507;
    wire _508;
    wire _506;
    wire _509;
    wire [2:0] _519;
    wire _503;
    wire _504;
    wire [2:0] _520;
    wire [7:0] _877;
    wire _878;
    wire [2:0] _880;
    wire _884;
    wire [2:0] _885;
    wire _894;
    wire [2:0] _895;
    wire _914;
    wire [2:0] _915;
    wire [16:0] _916;
    wire _5020;
    wire [127:0] _5021;
    wire _5018;
    wire [127:0] _5022;
    wire [127:0] _377;
    reg [127:0] _425;
    wire _492;
    wire _493;
    wire [127:0] _494;
    wire _5025;
    wire [127:0] _5026;
    wire _5023;
    wire [127:0] _5027;
    wire [127:0] _378;
    reg [127:0] _422;
    wire _488;
    wire _489;
    wire [127:0] _490;
    wire _5030;
    wire [127:0] _5031;
    wire _5028;
    wire [127:0] _5032;
    wire [127:0] _379;
    reg [127:0] _419;
    wire _484;
    wire _485;
    wire [127:0] _486;
    wire [127:0] _381;
    wire _480;
    wire _481;
    wire [127:0] _482;
    wire [511:0] _495;
    wire [111:0] _873;
    wire [15:0] _874;
    wire [16:0] _875;
    wire [16:0] _917;
    reg [16:0] _920;
    wire gnd;
    wire [16:0] _872;
    wire _921;
    wire _922;
    wire _926;
    wire _935;
    wire [15:0] _5060;
    wire _5056;
    wire _5057;
    wire _5058;
    wire [15:0] _5061;
    wire _5040;
    wire _5041;
    wire [15:0] _5063;
    wire [15:0] _5065;
    wire [15:0] _382;
    reg [15:0] _468;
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
    wire [8:0] _383;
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
    wire [15:0] _384;
    reg [15:0] _465;
    wire [1:0] _868;
    reg [15:0] _869;
    wire _871;
    wire _939;
    reg [7:0] _450;
    wire [7:0] f_chg_now;
    wire _5084;
    wire [7:0] _5086;
    wire _5083;
    wire [7:0] _5087;
    wire [7:0] _5089;
    wire [7:0] _385;
    reg [7:0] _447;
    wire [7:0] f_changed_all;
    wire [7:0] _862;
    wire _864;
    wire _865;
    wire [7:0] f_chgmask1;
    wire _861;
    wire _866;
    wire [7:0] _855;
    wire [7:0] _853;
    wire vdd;
    wire _387;
    wire _389;
    wire [7:0] _391;
    reg [7:0] _431;
    reg [7:0] _434;
    wire [7:0] _854;
    wire [7:0] _856;
    wire _858;
    wire [111:0] _824;
    wire f_valid1;
    wire _859;
    wire _867;
    wire _940;
    wire _945;
    wire _984;
    wire _985;
    wire _989;
    wire f_fire1;
    wire [1:0] _1133;
    wire [1:0] f_winner;
    reg [2:0] _5037;
    wire [2:0] _5039;
    wire _5090;
    wire _2240;
    wire f_in_fetch;
    wire _2241;
    wire _2242;
    wire _5091;
    wire [15:0] _5100;
    wire [15:0] _5102;
    wire [15:0] _392;
    reg [15:0] _462;
    wire [1:0] _2493;
    reg [15:0] _2494;
    wire [15:0] _2492;
    wire _2495;
    wire [63:0] _819;
    wire _2490;
    wire _2488;
    wire _2489;
    wire _2491;
    wire _2496;
    wire _2501;
    wire _2509;
    wire f_viol_now;
    wire [2:0] _5108;
    wire [2:0] _5111;
    wire _5104;
    wire [2:0] _5112;
    wire _5103;
    wire [2:0] _5115;
    wire [2:0] _5117;
    wire [2:0] _393;
    reg [2:0] f_beat;
    wire _5120;
    wire [127:0] _5121;
    wire _5118;
    wire [127:0] _5122;
    wire [127:0] _394;
    reg [127:0] _416;
    wire [511:0] _426;
    wire [111:0] _427;
    wire f_valid0;
    wire _441;
    wire _458;
    wire _707;
    wire _764;
    wire _808;
    wire f_in_eval;
    wire _809;
    wire _818;
    wire f_fire0;
    wire _1219;
    wire _1220;
    wire _1315;
    wire [1:0] _5141;
    wire _5126;
    wire [1:0] _5128;
    wire _5124;
    wire [1:0] _5142;
    wire _5123;
    wire [1:0] _5145;
    wire _396;
    wire [1:0] _5147;
    wire [1:0] _5149;
    wire [1:0] _397;
    reg [1:0] _411;
    wire _1373;
    wire _399;
    wire _3294;
    wire _3296;
    wire _5151;
    wire _5161;
    wire _400;
    reg f_sweeping;
    wire _5174;
    wire _401;
    reg f_image_valid;
    wire _403;
    wire _2438;
    wire _2439;
    wire [7:0] _5198;
    wire [7:0] _404;
    reg [7:0] f_pout;
    wire _3219;
    wire [23:0] _406;
    wire [2:0] _3215;
    reg _3226;
    wire [7:0] _3290;
    wire [7:0] _5200;
    assign _1366 = _89[11:0];
    assign _1363 = _1356 < _1353;
    assign _1364 = _1338 & _1363;
    assign _1365 = _1364 ? _1353 : _1356;
    assign _1367 = _1365 < _1366;
    assign _1368 = _1367 ? _1366 : _1365;
    assign _1369 = _1349 ? _1365 : _1368;
    assign _1355 = 12'b000000000000;
    assign _1212 = 12'b111111111111;
    assign _1209 = _1207[11:0];
    assign _1206 = 13'b0000000000000;
    assign _1203 = 10'b0000000000;
    assign _1204 = { _1203,
                     _1200 };
    assign _1205 = _1196 - _1204;
    assign _1199 = 3'b000;
    always @* begin
        case (f_winner)
        0:
            _1179 <= _778;
        1:
            _1179 <= _954;
        2:
            _1179 <= _1092;
        default:
            _1179 <= _1178;
        endcase
    end
    assign _1 = _1179;
    always @(posedge _389) begin
        if (_387)
            _1200 <= _1199;
        else
            _1200 <= _1;
    end
    assign _1201 = { _1203,
                     _1200 };
    assign _1186 = 13'b1111111111111;
    assign _1185 = _1183[12:0];
    assign _1180 = 16'b0001111111111111;
    assign _1184 = _1180 < _1183;
    assign _1187 = _1184 ? _1186 : _1185;
    assign _2 = _1187;
    always @(posedge _389) begin
        if (_387)
            _1196 <= _1206;
        else
            _1196 <= _2;
    end
    assign _1202 = _1196 < _1201;
    assign _1207 = _1202 ? _1206 : _1205;
    assign _1193 = 13'b0111111111111;
    assign _1208 = _1193 < _1207;
    assign _1211 = _1208 ? _1212 : _1209;
    assign _1191 = 1'b0;
    assign _1188 = 16'b1111111111111111;
    assign _1189 = _1183 == _1188;
    assign _3 = _1189;
    always @(posedge _389) begin
        if (_387)
            _1192 <= _1191;
        else
            _1192 <= _3;
    end
    assign _1213 = _1192 ? _1212 : _1211;
    assign _4 = _1213;
    always @(posedge _389) begin
        if (_387)
            _1356 <= _1355;
        else
            _1356 <= _4;
    end
    assign _1216 = _1183[11:0];
    always @* begin
        case (f_winner)
        0:
            _1182 <= _459;
        1:
            _1182 <= _868;
        2:
            _1182 <= _1006;
        default:
            _1182 <= _1181;
        endcase
    end
    always @* begin
        case (_1182)
        0:
            _1183 <= _462;
        1:
            _1183 <= _465;
        2:
            _1183 <= _468;
        default:
            _1183 <= _468;
        endcase
    end
    assign _1214 = 16'b0000111111111111;
    assign _1215 = _1214 < _1183;
    assign _1218 = _1215 ? _1212 : _1216;
    assign _5 = _1218;
    always @(posedge _389) begin
        if (_387)
            _1353 <= _1355;
        else
            _1353 <= _5;
    end
    assign _1357 = _1353 < _1356;
    assign _1358 = _1338 & _1357;
    assign _1359 = _1358 ? _1353 : _1356;
    assign _1350 = _89[23:12];
    assign _1360 = _1350 < _1359;
    assign _1361 = _1360 ? _1350 : _1359;
    assign _1348 = 8'b00000000;
    assign _1349 = _1333 == _1348;
    assign _1362 = _1349 ? _1359 : _1361;
    assign _1346 = 8'b11111111;
    assign _1345 = _1343[7:0];
    assign _1340 = 2'b10;
    assign _1339 = 2'b01;
    assign _1328 = _1324 == _1327;
    assign _1320 = _1316 & _1319;
    assign _1329 = _1320 & _1328;
    assign _6 = _1329;
    always @(posedge _389) begin
        if (_387)
            _1338 <= _1191;
        else
            _1338 <= _6;
    end
    assign _1341 = _1338 ? _1340 : _1339;
    assign _1335 = 7'b0000000;
    assign _1342 = { _1335,
                     _1341 };
    assign _1333 = _89[31:24];
    assign _1334 = { gnd,
                     _1333 };
    assign _1343 = _1334 + _1342;
    assign _1344 = _1343[8:8];
    assign _1347 = _1344 ? _1346 : _1345;
    assign _1370 = { _1347,
                     _1362,
                     _1369 };
    assign _8 = host_cov_wdata;
    assign _1371 = _1332 ? _1370 : _8;
    assign _1384 = _1332 | f_host_cov_we;
    assign _1382 = ~ f_sweeping;
    assign _1377 = ~ _1319;
    assign _1375 = ~ _1332;
    assign _1374 = _58 & _1373;
    assign _1376 = _1374 & _1375;
    assign _1378 = _1376 & _1377;
    assign f_host_cov_we = _1378 & _1382;
    assign _1386 = ~ f_host_cov_we;
    assign _1385 = ~ _1332;
    assign _1387 = _1385 & _1386;
    assign _12 = _1327;
    always @(posedge _389) begin
        if (_387)
            _1391 <= _1348;
        else
            _1391 <= _12;
    end
    assign _14 = host_cov_addr;
    assign _1388 = _1319 ? _1327 : _14;
    assign _1392 = _1332 ? _1391 : _1388;
    assign _17 = host_rec_wdata;
    assign _1960 = _381[7:0];
    assign _1958 = 4'b0000;
    assign _1957 = _1880[3:0];
    assign _1959 = _1957 == _1958;
    assign _1961 = _1959 ? _1885 : _1960;
    assign _1955 = _381[15:8];
    assign _1953 = 4'b0001;
    assign _1952 = _1880[3:0];
    assign _1954 = _1952 == _1953;
    assign _1956 = _1954 ? _1885 : _1955;
    assign _1950 = _381[23:16];
    assign _1948 = 4'b0010;
    assign _1947 = _1880[3:0];
    assign _1949 = _1947 == _1948;
    assign _1951 = _1949 ? _1885 : _1950;
    assign _1945 = _381[31:24];
    assign _1943 = 4'b0011;
    assign _1942 = _1880[3:0];
    assign _1944 = _1942 == _1943;
    assign _1946 = _1944 ? _1885 : _1945;
    assign _1940 = _381[39:32];
    assign _1938 = 4'b0100;
    assign _1937 = _1880[3:0];
    assign _1939 = _1937 == _1938;
    assign _1941 = _1939 ? _1885 : _1940;
    assign _1935 = _381[47:40];
    assign _1933 = 4'b0101;
    assign _1932 = _1880[3:0];
    assign _1934 = _1932 == _1933;
    assign _1936 = _1934 ? _1885 : _1935;
    assign _1930 = _381[55:48];
    assign _1928 = 4'b0110;
    assign _1927 = _1880[3:0];
    assign _1929 = _1927 == _1928;
    assign _1931 = _1929 ? _1885 : _1930;
    assign _1925 = _381[63:56];
    assign _1923 = 4'b0111;
    assign _1922 = _1880[3:0];
    assign _1924 = _1922 == _1923;
    assign _1926 = _1924 ? _1885 : _1925;
    assign _1920 = _381[71:64];
    assign _1918 = 4'b1000;
    assign _1917 = _1880[3:0];
    assign _1919 = _1917 == _1918;
    assign _1921 = _1919 ? _1885 : _1920;
    assign _1915 = _381[79:72];
    assign _1913 = 4'b1001;
    assign _1912 = _1880[3:0];
    assign _1914 = _1912 == _1913;
    assign _1916 = _1914 ? _1885 : _1915;
    assign _1910 = _381[87:80];
    assign _1908 = 4'b1010;
    assign _1907 = _1880[3:0];
    assign _1909 = _1907 == _1908;
    assign _1911 = _1909 ? _1885 : _1910;
    assign _1905 = _381[95:88];
    assign _1903 = 4'b1011;
    assign _1902 = _1880[3:0];
    assign _1904 = _1902 == _1903;
    assign _1906 = _1904 ? _1885 : _1905;
    assign _1900 = _381[103:96];
    assign _1898 = 4'b1100;
    assign _1897 = _1880[3:0];
    assign _1899 = _1897 == _1898;
    assign _1901 = _1899 ? _1885 : _1900;
    assign _1895 = _381[111:104];
    assign _1893 = 4'b1101;
    assign _1892 = _1880[3:0];
    assign _1894 = _1892 == _1893;
    assign _1896 = _1894 ? _1885 : _1895;
    assign _1890 = _381[119:112];
    assign _1888 = 4'b1110;
    assign _1887 = _1880[3:0];
    assign _1889 = _1887 == _1888;
    assign _1891 = _1889 ? _1885 : _1890;
    assign _19 = host_pkt_wdata;
    assign _1410 = _1406 ? _19 : _1409;
    assign _20 = _1410;
    always @(posedge _389) begin
        if (_387)
            _1409 <= _1348;
        else
            _1409 <= _20;
    end
    assign _1648 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _21 = _1648;
    always @(posedge _389) begin
        if (_387)
            f_pkt_wd1 <= _1348;
        else
            f_pkt_wd1 <= _21;
    end
    assign _1870 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _22 = _1870;
    always @(posedge _389) begin
        if (_387)
            f_pkt_wd0 <= _1348;
        else
            f_pkt_wd0 <= _22;
    end
    always @* begin
        case (_1610)
        0:
            _1885 <= f_pkt_wd0;
        1:
            _1885 <= f_pkt_wd1;
        2:
            _1885 <= _1409;
        default:
            _1885 <= _1409;
        endcase
    end
    assign _1884 = _381[127:120];
    assign _1882 = 4'b1111;
    assign _1881 = _1880[3:0];
    assign _1883 = _1881 == _1882;
    assign _1886 = _1883 ? _1885 : _1884;
    assign _1962 = { _1886,
                     _1891,
                     _1896,
                     _1901,
                     _1906,
                     _1911,
                     _1916,
                     _1921,
                     _1926,
                     _1931,
                     _1936,
                     _1941,
                     _1946,
                     _1951,
                     _1956,
                     _1961 };
    assign _1963 = f_store_we ? _17 : _1962;
    assign _1964 = f_store_we | f_rmw_go;
    assign _2018 = f_pkt_g0 | f_pkt_g1;
    assign _2029 = _2018 | f_pkt_gh;
    assign _1965 = f_fetch_rd | f_sweeping;
    assign _2030 = _1965 | _2029;
    assign _2045 = f_beat[1:0];
    assign _2046 = { _1323,
                     _2045 };
    assign _2043 = f_sw_cnt[11:4];
    assign _27 = host_rec_waddr;
    assign _2038 = _2037[11:4];
    assign _2039 = f_store_we ? _27 : _2038;
    assign _2044 = f_sweeping ? _2043 : _2039;
    assign _2047 = f_fetch_rd ? _2046 : _2044;
    assign _2048 = { _1618,
                     _1840 };
    assign _2075 = _2051 ? _2074 : _2054;
    assign _31 = _2075;
    always @(posedge _389) begin
        if (_387)
            _2054 <= _1348;
        else
            _2054 <= _31;
    end
    assign _2112 = 3'b001;
    assign _2113 = _2111 ? _2112 : _2102;
    assign _2100 = 3'b100;
    assign _2099 = 3'b010;
    assign _2101 = f_lane0_out ? _2100 : _2099;
    assign _2102 = _2095 ? _2101 : _2098;
    assign _2114 = _1743 ? _2113 : _2102;
    assign _2116 = _2080 ? _1199 : _2114;
    assign _2118 = _2078 ? _1199 : _2116;
    assign _34 = _2118;
    always @(posedge _389) begin
        if (_387)
            _2098 <= _1199;
        else
            _2098 <= _34;
    end
    assign _2163 = { _737,
                     _740,
                     _743,
                     _746,
                     gnd,
                     _2098 };
    assign _2156 = _2154 ? _2112 : _2145;
    assign _2144 = f_lane1_out ? _2100 : _2099;
    assign _2145 = _2138 ? _2144 : _2141;
    assign _2157 = _1505 ? _2156 : _2145;
    assign _2159 = _2123 ? _1199 : _2157;
    assign _2161 = _2121 ? _1199 : _2159;
    assign _35 = _2161;
    always @(posedge _389) begin
        if (_387)
            _2141 <= _1199;
        else
            _2141 <= _35;
    end
    assign _2162 = { _751,
                     _754,
                     _757,
                     _760,
                     gnd,
                     _2141 };
    assign _2164 = { _2162,
                     _2163 };
    assign _2192 = 8'b00000001;
    assign _2193 = _2187 + _2192;
    assign _2189 = _2187 == _1346;
    assign _2190 = ~ _2189;
    assign _2181 = ~ _1782;
    assign _2178 = _1816 == _1199;
    assign _2179 = ~ _2178;
    assign _2175 = _1650 | _737;
    assign _2172 = ~ _1784;
    assign _2173 = _2078 & _2172;
    assign _2174 = _2173 & _360;
    assign _2176 = _2174 & _2175;
    assign _2180 = _2176 & _2179;
    assign _2182 = _2180 & _2181;
    assign _2171 = _2167 & _2170;
    assign _2183 = _2171 | _2182;
    assign _2184 = _2183 | _72;
    assign _2191 = _2184 & _2190;
    assign _2194 = _2191 ? _2193 : _2187;
    assign _2196 = _42 ? _1348 : _2194;
    assign _37 = _2196;
    always @(posedge _389) begin
        if (_387)
            _2187 <= _1348;
        else
            _2187 <= _37;
    end
    assign _2232 = _2226 + _2192;
    assign _2228 = _2226 == _1346;
    assign _2229 = ~ _2228;
    assign _2220 = ~ _1544;
    assign _2217 = _1578 == _1199;
    assign _2218 = ~ _2217;
    assign _2214 = _1412 | _751;
    assign _2211 = ~ _1546;
    assign _2212 = _2121 & _2211;
    assign _2213 = _2212 & _311;
    assign _2215 = _2213 & _2214;
    assign _2219 = _2215 & _2218;
    assign _2221 = _2219 & _2220;
    assign _2170 = _364 ? _2169 : _725;
    assign _2209 = _2206 & _2170;
    assign _2210 = _2208 | _2209;
    assign _2222 = _2210 | _2221;
    assign _2223 = _2222 | _71;
    assign _2230 = _2223 & _2229;
    assign _2233 = _2230 ? _2232 : _2226;
    assign _2235 = _42 ? _1348 : _2233;
    assign _38 = _2235;
    always @(posedge _389) begin
        if (_387)
            _2226 <= _1348;
        else
            _2226 <= _38;
    end
    assign _2275 = _2269 + _2192;
    assign _2271 = _2269 == _1346;
    assign _2272 = ~ _2271;
    assign _2265 = _2262 & _725;
    assign _2266 = _2264 | _2265;
    assign _2273 = _2266 & _2272;
    assign _2276 = _2273 ? _2275 : _2269;
    assign _2278 = _42 ? _1348 : _2276;
    assign _39 = _2278;
    always @(posedge _389) begin
        if (_387)
            _2269 <= _1348;
        else
            _2269 <= _39;
    end
    assign _2290 = _2284 + _2192;
    assign _2286 = _2284 == _1346;
    assign _2287 = ~ _2286;
    assign _2288 = _2281 & _2287;
    assign _2291 = _2288 ? _2290 : _2284;
    assign _2293 = _42 ? _1348 : _2291;
    assign _40 = _2293;
    always @(posedge _389) begin
        if (_387)
            _2284 <= _1348;
        else
            _2284 <= _40;
    end
    assign _2306 = _2300 + _2192;
    assign _2302 = _2300 == _1346;
    assign _2303 = ~ _2302;
    assign _2304 = _2297 & _2303;
    assign _2307 = _2304 ? _2306 : _2300;
    assign _42 = host_drop_clear;
    assign _2309 = _42 ? _1348 : _2307;
    assign _43 = _2309;
    always @(posedge _389) begin
        if (_387)
            _2300 <= _1348;
        else
            _2300 <= _43;
    end
    assign _2310 = { _2300,
                     _2284,
                     _2269,
                     _2226,
                     _2187 };
    assign _2361 = 1'b1;
    assign _2323 = _2242 & _2322;
    assign _2357 = _2323 & _2356;
    assign _2362 = _2357 ? _2361 : _2360;
    assign _2364 = _60 ? _1191 : _2362;
    assign _45 = _2364;
    always @(posedge _389) begin
        if (_387)
            _2360 <= _1191;
        else
            _2360 <= _45;
    end
    assign _2368 = { _2001,
                     _1975 };
    assign _2429 = _2425 ? _2417 : _2428;
    assign _2431 = _60 ? _1199 : _2429;
    assign _50 = _2431;
    always @(posedge _389) begin
        if (_387)
            _2428 <= _1199;
        else
            _2428 <= _50;
    end
    assign _2424 = ~ _2423;
    assign _2414 = _2371 ? _2112 : _2099;
    assign _2410 = 3'b011;
    assign _2411 = _2384 ? _2410 : _2100;
    assign _2415 = _2379 ? _2414 : _2411;
    assign _2406 = 3'b101;
    assign _2405 = 3'b110;
    assign _2407 = _2398 ? _2406 : _2405;
    assign _2404 = 3'b111;
    assign _2408 = _2400 ? _2407 : _2404;
    assign _2416 = _2394 ? _2415 : _2408;
    assign _2399 = _172 & _364;
    assign _2395 = _297 | _58;
    assign _2396 = _2395 | _56;
    assign _2397 = _2396 | _250;
    assign _2398 = f_sweeping & _2397;
    assign _2400 = _2398 | _2399;
    assign _2401 = _2400 | _1402;
    assign _2390 = f_image_valid & _2389;
    assign _2391 = ~ _2390;
    assign _2392 = _403 & _2391;
    assign _2382 = _53[1:1];
    assign _2383 = _2382 & _2001;
    assign _53 = host_lane_we;
    assign _2380 = _53[0:0];
    assign _2381 = _2380 & _1975;
    assign _2384 = _2381 | _2383;
    assign _2393 = _2384 | _2392;
    assign _54 = _1319;
    always @(posedge _389) begin
        if (_387)
            _1332 <= _1191;
        else
            _1332 <= _54;
    end
    assign _2376 = _1319 | _1332;
    assign _2375 = _58 & _1373;
    assign _2377 = _2375 & _2376;
    assign _2373 = ~ _1373;
    assign _56 = host_cov_re;
    assign _58 = host_cov_we;
    assign _2372 = _58 | _56;
    assign _2374 = _2372 & _2373;
    assign _2378 = _2374 | _2377;
    assign _2370 = ~ _1373;
    assign _2369 = _297 | _294;
    assign _2371 = _2369 & _2370;
    assign _2379 = _2371 | _2378;
    assign _2394 = _2379 | _2393;
    assign _2402 = _2394 | _2401;
    assign _2417 = _2402 ? _2416 : _1199;
    assign _2419 = _2417 == _1199;
    assign _2420 = ~ _2419;
    assign _2425 = _2420 & _2424;
    assign _2433 = _2425 ? _2361 : _2423;
    assign _60 = host_err_clear;
    assign _2435 = _60 ? _1191 : _2433;
    assign _61 = _2435;
    always @(posedge _389) begin
        if (_387)
            _2423 <= _1191;
        else
            _2423 <= _61;
    end
    assign _63 = _1324;
    always @(posedge _389) begin
        if (_387)
            _1327 <= _1348;
        else
            _1327 <= _63;
    end
    assign _1324 = { _1323,
                     f_winner };
    assign _2295 = _1324 == _1327;
    assign _2296 = ~ _2295;
    assign _2436 = ~ _1319;
    assign _2437 = _1316 & _2436;
    assign _64 = _2437;
    always @(posedge _389) begin
        if (_387)
            _1319 <= _1191;
        else
            _1319 <= _64;
    end
    assign _66 = host_cover_en;
    assign _1316 = _1315 & _66;
    assign _2294 = _1316 & _1319;
    assign _2297 = _2294 & _2296;
    assign _2444 = _2297 ? _2361 : _2442;
    assign _2446 = _2439 ? _1191 : _2444;
    assign _67 = _2446;
    always @(posedge _389) begin
        if (_387)
            _2442 <= _1191;
        else
            _2442 <= _67;
    end
    assign _2281 = _103 & _2280;
    assign _2451 = _2281 ? _2361 : _2449;
    assign _2453 = _2439 ? _1191 : _2451;
    assign _69 = _2453;
    always @(posedge _389) begin
        if (_387)
            _2449 <= _1191;
        else
            _2449 <= _69;
    end
    assign _2454 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _2454;
    assign _71 = f_pkt_drop1;
    assign _2456 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _2456;
    assign _72 = f_pkt_drop0;
    assign _2463 = _72 | _71;
    assign _2461 = _365 & _2169;
    assign _2263 = ~ _2262;
    assign _2256 = _2238 & f_eng_push;
    assign _2264 = _2256 & _2263;
    assign _2207 = ~ _2206;
    assign _2203 = _2199 & _2202;
    assign _2208 = _2203 & _2207;
    assign _2458 = _2208 | _2264;
    assign _73 = _2458;
    assign _2459 = f_rx_push & _725;
    assign _2460 = _2459 | _73;
    assign _2462 = _2460 | _2461;
    assign _2464 = _2462 | _2463;
    assign _2469 = _2464 ? _2361 : _2467;
    assign _2471 = _2439 ? _1191 : _2469;
    assign _74 = _2471;
    always @(posedge _389) begin
        if (_387)
            _2467 <= _1191;
        else
            _2467 <= _74;
    end
    assign _2475 = _819[61:61];
    assign _2476 = _2241 & _2475;
    assign _2481 = _2476 ? _2361 : _2479;
    assign _78 = host_irq_ack;
    assign _2483 = _78 ? _1191 : _2481;
    assign _2485 = _2439 ? _1191 : _2483;
    assign _79 = _2485;
    always @(posedge _389) begin
        if (_387)
            _2479 <= _1191;
        else
            _2479 <= _79;
    end
    assign _2514 = f_policy == _2513;
    assign _2516 = _2514 ? _2361 : _2474;
    assign _2512 = f_policy == _3137;
    assign _2518 = _2512 ? _2361 : _2516;
    assign _2519 = f_viol_now ? _2518 : _2474;
    assign _2520 = _1315 ? _2474 : _2519;
    assign _2487 = _411 == _1340;
    assign _2521 = _2487 ? _2520 : _2474;
    assign _2523 = _2439 ? _1191 : _2521;
    assign _80 = _2523;
    always @(posedge _389) begin
        if (_387)
            _2474 <= _1191;
        else
            _2474 <= _80;
    end
    assign _2538 = ~ _2537;
    assign _82 = host_tx_wm;
    assign _2531 = { gnd,
                     _82 };
    assign _2532 = _2531 < _366;
    assign _2533 = ~ _2532;
    assign _84 = host_tx_wm_en;
    assign _2534 = _84 & _2533;
    assign _2526 = 5'b00001;
    assign _2524 = 5'b00000;
    assign _86 = host_rx_wm;
    assign _2525 = _86 == _2524;
    assign _2527 = _2525 ? _2526 : _86;
    assign _2528 = { gnd,
                     _2527 };
    assign _2529 = _170 < _2528;
    assign _2530 = ~ _2529;
    assign _2535 = _2530 | _2534;
    assign _2539 = _2535 | _2538;
    assign _2540 = _2539 | _2474;
    assign _2541 = _2540 | _2479;
    assign _89 = ram_cov_rdata;
    assign _2544 = 32'b00000000000000000000000000000000;
    assign _2542 = ~ f_sweeping;
    assign _2543 = _1373 & _2542;
    assign _2545 = _2543 ? _89 : _2544;
    assign _2919 = _2550 == _2404;
    assign _2920 = _2547 & _2919;
    assign _2917 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _389) begin
        if (_387)
            _2921 <= _2917;
        else
            if (_2920)
                _2921 <= _102;
    end
    assign _2913 = _2550 == _2405;
    assign _2914 = _2547 & _2913;
    always @(posedge _389) begin
        if (_387)
            _2915 <= _2917;
        else
            if (_2914)
                _2915 <= _102;
    end
    assign _2907 = _2550 == _2406;
    assign _2908 = _2547 & _2907;
    always @(posedge _389) begin
        if (_387)
            _2909 <= _2917;
        else
            if (_2908)
                _2909 <= _102;
    end
    assign _2901 = _2550 == _2100;
    assign _2902 = _2547 & _2901;
    always @(posedge _389) begin
        if (_387)
            _2903 <= _2917;
        else
            if (_2902)
                _2903 <= _102;
    end
    assign _2895 = _2550 == _2410;
    assign _2896 = _2547 & _2895;
    always @(posedge _389) begin
        if (_387)
            _2897 <= _2917;
        else
            if (_2896)
                _2897 <= _102;
    end
    assign _2889 = _2550 == _2099;
    assign _2890 = _2547 & _2889;
    always @(posedge _389) begin
        if (_387)
            _2891 <= _2917;
        else
            if (_2890)
                _2891 <= _102;
    end
    assign _2883 = _2550 == _2112;
    assign _2884 = _2547 & _2883;
    always @(posedge _389) begin
        if (_387)
            _2885 <= _2917;
        else
            if (_2884)
                _2885 <= _102;
    end
    assign _2552 = _2550 + _2112;
    assign _2553 = _2547 ? _2552 : _2550;
    assign _92 = _2553;
    always @(posedge _389) begin
        if (_387)
            _2550 <= _1199;
        else
            _2550 <= _92;
    end
    assign _2877 = _2550 == _1199;
    assign _2878 = _2547 & _2877;
    assign _2844 = _2735 - _2840;
    assign _2561 = 29'b11111111111111111111111111111;
    assign _2560 = 29'b00000000000000000000000000000;
    assign _2563 = 29'b00000000000000000000000000001;
    assign _2564 = ts_hi_m1 + _2563;
    assign _2557 = ts_reg[2:0];
    assign _2559 = _2557 == _2404;
    assign _2565 = _2559 ? _2564 : ts_hi_m1;
    assign _93 = _2565;
    always @(posedge _389) begin
        if (_387)
            ts_hi_m1 <= _2561;
        else
            ts_hi_m1 <= _93;
    end
    assign _2842 = ts_reg[31:3];
    assign _2583 = _2570 + _2112;
    assign _2579 = _2570 == _2404;
    assign _2580 = ~ _2579;
    assign _2577 = _812[0:0];
    assign _2581 = _2577 & _2580;
    assign _2584 = _2581 ? _2583 : _2570;
    assign _2574 = _812[0:0];
    assign _2575 = ~ _2574;
    assign _2572 = _447[0:0];
    assign _2571 = f_chg_now[0:0];
    assign _2573 = _2571 & _2572;
    assign _2576 = _2573 & _2575;
    assign _2586 = _2576 ? _2112 : _2584;
    assign _2567 = _411 == _1339;
    assign _2587 = _2567 ? _2586 : _2570;
    assign _94 = _2587;
    always @(posedge _389) begin
        if (_387)
            _2570 <= _1199;
        else
            _2570 <= _94;
    end
    assign _2833 = _812[0:0];
    assign _2835 = _2833 ? _2570 : _1199;
    assign _2604 = _2591 + _2112;
    assign _2600 = _2591 == _2404;
    assign _2601 = ~ _2600;
    assign _2598 = _812[1:1];
    assign _2602 = _2598 & _2601;
    assign _2605 = _2602 ? _2604 : _2591;
    assign _2595 = _812[1:1];
    assign _2596 = ~ _2595;
    assign _2593 = _447[1:1];
    assign _2592 = f_chg_now[1:1];
    assign _2594 = _2592 & _2593;
    assign _2597 = _2594 & _2596;
    assign _2607 = _2597 ? _2112 : _2605;
    assign _2588 = _411 == _1339;
    assign _2608 = _2588 ? _2607 : _2591;
    assign _95 = _2608;
    always @(posedge _389) begin
        if (_387)
            _2591 <= _1199;
        else
            _2591 <= _95;
    end
    assign _2830 = _812[1:1];
    assign _2832 = _2830 ? _2591 : _1199;
    assign _2836 = _2792 ? _2835 : _2832;
    assign _2625 = _2612 + _2112;
    assign _2621 = _2612 == _2404;
    assign _2622 = ~ _2621;
    assign _2619 = _812[2:2];
    assign _2623 = _2619 & _2622;
    assign _2626 = _2623 ? _2625 : _2612;
    assign _2616 = _812[2:2];
    assign _2617 = ~ _2616;
    assign _2614 = _447[2:2];
    assign _2613 = f_chg_now[2:2];
    assign _2615 = _2613 & _2614;
    assign _2618 = _2615 & _2617;
    assign _2628 = _2618 ? _2112 : _2626;
    assign _2609 = _411 == _1339;
    assign _2629 = _2609 ? _2628 : _2612;
    assign _96 = _2629;
    always @(posedge _389) begin
        if (_387)
            _2612 <= _1199;
        else
            _2612 <= _96;
    end
    assign _2826 = _812[2:2];
    assign _2828 = _2826 ? _2612 : _1199;
    assign _2646 = _2633 + _2112;
    assign _2642 = _2633 == _2404;
    assign _2643 = ~ _2642;
    assign _2640 = _812[3:3];
    assign _2644 = _2640 & _2643;
    assign _2647 = _2644 ? _2646 : _2633;
    assign _2637 = _812[3:3];
    assign _2638 = ~ _2637;
    assign _2635 = _447[3:3];
    assign _2634 = f_chg_now[3:3];
    assign _2636 = _2634 & _2635;
    assign _2639 = _2636 & _2638;
    assign _2649 = _2639 ? _2112 : _2647;
    assign _2630 = _411 == _1339;
    assign _2650 = _2630 ? _2649 : _2633;
    assign _97 = _2650;
    always @(posedge _389) begin
        if (_387)
            _2633 <= _1199;
        else
            _2633 <= _97;
    end
    assign _2823 = _812[3:3];
    assign _2825 = _2823 ? _2633 : _1199;
    assign _2829 = _2795 ? _2828 : _2825;
    assign _2837 = _2794 ? _2836 : _2829;
    assign _2667 = _2654 + _2112;
    assign _2663 = _2654 == _2404;
    assign _2664 = ~ _2663;
    assign _2661 = _812[4:4];
    assign _2665 = _2661 & _2664;
    assign _2668 = _2665 ? _2667 : _2654;
    assign _2658 = _812[4:4];
    assign _2659 = ~ _2658;
    assign _2656 = _447[4:4];
    assign _2655 = f_chg_now[4:4];
    assign _2657 = _2655 & _2656;
    assign _2660 = _2657 & _2659;
    assign _2670 = _2660 ? _2112 : _2668;
    assign _2651 = _411 == _1339;
    assign _2671 = _2651 ? _2670 : _2654;
    assign _98 = _2671;
    always @(posedge _389) begin
        if (_387)
            _2654 <= _1199;
        else
            _2654 <= _98;
    end
    assign _2818 = _812[4:4];
    assign _2820 = _2818 ? _2654 : _1199;
    assign _2688 = _2675 + _2112;
    assign _2684 = _2675 == _2404;
    assign _2685 = ~ _2684;
    assign _2682 = _812[5:5];
    assign _2686 = _2682 & _2685;
    assign _2689 = _2686 ? _2688 : _2675;
    assign _2679 = _812[5:5];
    assign _2680 = ~ _2679;
    assign _2677 = _447[5:5];
    assign _2676 = f_chg_now[5:5];
    assign _2678 = _2676 & _2677;
    assign _2681 = _2678 & _2680;
    assign _2691 = _2681 ? _2112 : _2689;
    assign _2672 = _411 == _1339;
    assign _2692 = _2672 ? _2691 : _2675;
    assign _99 = _2692;
    always @(posedge _389) begin
        if (_387)
            _2675 <= _1199;
        else
            _2675 <= _99;
    end
    assign _2815 = _812[5:5];
    assign _2817 = _2815 ? _2675 : _1199;
    assign _2821 = _2799 ? _2820 : _2817;
    assign _2709 = _2696 + _2112;
    assign _2705 = _2696 == _2404;
    assign _2706 = ~ _2705;
    assign _2703 = _812[6:6];
    assign _2707 = _2703 & _2706;
    assign _2710 = _2707 ? _2709 : _2696;
    assign _2700 = _812[6:6];
    assign _2701 = ~ _2700;
    assign _2698 = _447[6:6];
    assign _2697 = f_chg_now[6:6];
    assign _2699 = _2697 & _2698;
    assign _2702 = _2699 & _2701;
    assign _2712 = _2702 ? _2112 : _2710;
    assign _2693 = _411 == _1339;
    assign _2713 = _2693 ? _2712 : _2696;
    assign _100 = _2713;
    always @(posedge _389) begin
        if (_387)
            _2696 <= _1199;
        else
            _2696 <= _100;
    end
    assign _2811 = _812[6:6];
    assign _2813 = _2811 ? _2696 : _1199;
    assign _2730 = _2717 + _2112;
    assign _2726 = _2717 == _2404;
    assign _2727 = ~ _2726;
    assign _2724 = _812[7:7];
    assign _2728 = _2724 & _2727;
    assign _2731 = _2728 ? _2730 : _2717;
    assign _2721 = _812[7:7];
    assign _2722 = ~ _2721;
    assign _2719 = _447[7:7];
    assign _2718 = f_chg_now[7:7];
    assign _2720 = _2718 & _2719;
    assign _2723 = _2720 & _2722;
    assign _2733 = _2723 ? _2112 : _2731;
    assign _2714 = _411 == _1339;
    assign _2734 = _2714 ? _2733 : _2717;
    assign _101 = _2734;
    always @(posedge _389) begin
        if (_387)
            _2717 <= _1199;
        else
            _2717 <= _101;
    end
    assign _2808 = _812[7:7];
    assign _2810 = _2808 ? _2717 : _1199;
    assign _2814 = _2802 ? _2813 : _2810;
    assign _2822 = _2801 ? _2821 : _2814;
    assign _2838 = _2798 ? _2837 : _2822;
    assign _2803 = _842[7:7];
    assign _2802 = _842[6:6];
    assign _2804 = _2802 | _2803;
    assign _2800 = _842[5:5];
    assign _2799 = _842[4:4];
    assign _2801 = _2799 | _2800;
    assign _2805 = _2801 | _2804;
    assign _2796 = _842[3:3];
    assign _2795 = _842[2:2];
    assign _2797 = _2795 | _2796;
    assign _2793 = _842[1:1];
    assign _2792 = _842[0:0];
    assign _2794 = _2792 | _2793;
    assign _2798 = _2794 | _2797;
    assign _2806 = _2798 | _2805;
    assign _2839 = _2806 ? _2838 : _1199;
    assign _2781 = f_watch[0:0];
    assign _2780 = _447[0:0];
    assign _2782 = _2780 & _2781;
    assign _2784 = _2782 ? _667 : _1199;
    assign _2776 = f_watch[1:1];
    assign _2775 = _447[1:1];
    assign _2777 = _2775 & _2776;
    assign _2779 = _2777 ? _646 : _1199;
    assign _2785 = _2779 < _2784;
    assign _2786 = _2785 ? _2784 : _2779;
    assign _2769 = f_watch[2:2];
    assign _2768 = _447[2:2];
    assign _2770 = _2768 & _2769;
    assign _2772 = _2770 ? _623 : _1199;
    assign _2764 = f_watch[3:3];
    assign _2763 = _447[3:3];
    assign _2765 = _2763 & _2764;
    assign _2767 = _2765 ? _602 : _1199;
    assign _2773 = _2767 < _2772;
    assign _2774 = _2773 ? _2772 : _2767;
    assign _2787 = _2774 < _2786;
    assign _2788 = _2787 ? _2786 : _2774;
    assign _2755 = f_watch[4:4];
    assign _2754 = _447[4:4];
    assign _2756 = _2754 & _2755;
    assign _2758 = _2756 ? _577 : _1199;
    assign _2750 = f_watch[5:5];
    assign _2749 = _447[5:5];
    assign _2751 = _2749 & _2750;
    assign _2753 = _2751 ? _556 : _1199;
    assign _2759 = _2753 < _2758;
    assign _2760 = _2759 ? _2758 : _2753;
    assign _2743 = f_watch[6:6];
    assign _2742 = _447[6:6];
    assign _2744 = _2742 & _2743;
    assign _2746 = _2744 ? _533 : _1199;
    assign _2738 = f_watch[7:7];
    assign _2737 = _447[7:7];
    assign _2739 = _2737 & _2738;
    assign _2741 = _2739 ? _512 : _1199;
    assign _2747 = _2741 < _2746;
    assign _2748 = _2747 ? _2746 : _2741;
    assign _2761 = _2748 < _2760;
    assign _2762 = _2761 ? _2760 : _2748;
    assign _2789 = _2762 < _2788;
    assign _2790 = _2789 ? _2788 : _2762;
    assign _2791 = f_unexp_now ? _2790 : _1199;
    assign _2840 = f_amb_now ? _2839 : _2791;
    assign _2735 = ts_reg[2:0];
    assign _2841 = _2735 < _2840;
    assign _2843 = _2841 ? ts_hi_m1 : _2842;
    assign _2845 = { _2843,
                     _2844 };
    assign _2849 = { _2845,
                     _1323,
                     _2848,
                     _434 };
    always @(posedge _389) begin
        if (_387)
            _2852 <= _2917;
        else
            _2852 <= _2849;
    end
    assign _102 = _2852;
    always @(posedge _389) begin
        if (_387)
            _2879 <= _2917;
        else
            if (_2878)
                _2879 <= _102;
    end
    assign _2872 = _2870 + _2112;
    assign _2862 = _104 + _1953;
    assign _2860 = _104 - _1953;
    assign _2863 = _2547 ? _2862 : _2860;
    assign _2280 = _104 == _1918;
    assign _2546 = ~ _2280;
    always @(posedge _389) begin
        if (_387)
            _2855 <= _1191;
        else
            _2855 <= f_viol_now;
    end
    assign _103 = _2855;
    assign _2547 = _103 & _2546;
    assign _2858 = _2547 ^ _2857;
    assign _2864 = _2858 ? _2863 : _104;
    always @(posedge _389) begin
        if (_387)
            _2867 <= _1958;
        else
            _2867 <= _2864;
    end
    assign _104 = _2867;
    assign _2537 = _104 == _1958;
    assign _2856 = ~ _2537;
    assign _106 = host_vlog_pop;
    assign _2857 = _106 & _2856;
    assign _2873 = _2857 ? _2872 : _2870;
    assign _107 = _2873;
    always @(posedge _389) begin
        if (_387)
            _2870 <= _1199;
        else
            _2870 <= _107;
    end
    always @* begin
        case (_2870)
        0:
            _2922 <= _2879;
        1:
            _2922 <= _2885;
        2:
            _2922 <= _2891;
        3:
            _2922 <= _2897;
        4:
            _2922 <= _2903;
        5:
            _2922 <= _2909;
        6:
            _2922 <= _2915;
        default:
            _2922 <= _2921;
        endcase
    end
    assign _3129 = 5'b11111;
    assign _3130 = _2929 == _3129;
    assign _3131 = _2926 & _3130;
    always @(posedge _389) begin
        if (_387)
            _3132 <= _1348;
        else
            if (_3131)
                _3132 <= _201;
    end
    assign _3123 = 5'b11110;
    assign _3124 = _2929 == _3123;
    assign _3125 = _2926 & _3124;
    always @(posedge _389) begin
        if (_387)
            _3126 <= _1348;
        else
            if (_3125)
                _3126 <= _201;
    end
    assign _3117 = 5'b11101;
    assign _3118 = _2929 == _3117;
    assign _3119 = _2926 & _3118;
    always @(posedge _389) begin
        if (_387)
            _3120 <= _1348;
        else
            if (_3119)
                _3120 <= _201;
    end
    assign _3111 = 5'b11100;
    assign _3112 = _2929 == _3111;
    assign _3113 = _2926 & _3112;
    always @(posedge _389) begin
        if (_387)
            _3114 <= _1348;
        else
            if (_3113)
                _3114 <= _201;
    end
    assign _3105 = 5'b11011;
    assign _3106 = _2929 == _3105;
    assign _3107 = _2926 & _3106;
    always @(posedge _389) begin
        if (_387)
            _3108 <= _1348;
        else
            if (_3107)
                _3108 <= _201;
    end
    assign _3099 = 5'b11010;
    assign _3100 = _2929 == _3099;
    assign _3101 = _2926 & _3100;
    always @(posedge _389) begin
        if (_387)
            _3102 <= _1348;
        else
            if (_3101)
                _3102 <= _201;
    end
    assign _3093 = 5'b11001;
    assign _3094 = _2929 == _3093;
    assign _3095 = _2926 & _3094;
    always @(posedge _389) begin
        if (_387)
            _3096 <= _1348;
        else
            if (_3095)
                _3096 <= _201;
    end
    assign _3087 = 5'b11000;
    assign _3088 = _2929 == _3087;
    assign _3089 = _2926 & _3088;
    always @(posedge _389) begin
        if (_387)
            _3090 <= _1348;
        else
            if (_3089)
                _3090 <= _201;
    end
    assign _3081 = 5'b10111;
    assign _3082 = _2929 == _3081;
    assign _3083 = _2926 & _3082;
    always @(posedge _389) begin
        if (_387)
            _3084 <= _1348;
        else
            if (_3083)
                _3084 <= _201;
    end
    assign _3075 = 5'b10110;
    assign _3076 = _2929 == _3075;
    assign _3077 = _2926 & _3076;
    always @(posedge _389) begin
        if (_387)
            _3078 <= _1348;
        else
            if (_3077)
                _3078 <= _201;
    end
    assign _3069 = 5'b10101;
    assign _3070 = _2929 == _3069;
    assign _3071 = _2926 & _3070;
    always @(posedge _389) begin
        if (_387)
            _3072 <= _1348;
        else
            if (_3071)
                _3072 <= _201;
    end
    assign _3063 = 5'b10100;
    assign _3064 = _2929 == _3063;
    assign _3065 = _2926 & _3064;
    always @(posedge _389) begin
        if (_387)
            _3066 <= _1348;
        else
            if (_3065)
                _3066 <= _201;
    end
    assign _3057 = 5'b10011;
    assign _3058 = _2929 == _3057;
    assign _3059 = _2926 & _3058;
    always @(posedge _389) begin
        if (_387)
            _3060 <= _1348;
        else
            if (_3059)
                _3060 <= _201;
    end
    assign _3051 = 5'b10010;
    assign _3052 = _2929 == _3051;
    assign _3053 = _2926 & _3052;
    always @(posedge _389) begin
        if (_387)
            _3054 <= _1348;
        else
            if (_3053)
                _3054 <= _201;
    end
    assign _3045 = 5'b10001;
    assign _3046 = _2929 == _3045;
    assign _3047 = _2926 & _3046;
    always @(posedge _389) begin
        if (_387)
            _3048 <= _1348;
        else
            if (_3047)
                _3048 <= _201;
    end
    assign _3039 = 5'b10000;
    assign _3040 = _2929 == _3039;
    assign _3041 = _2926 & _3040;
    always @(posedge _389) begin
        if (_387)
            _3042 <= _1348;
        else
            if (_3041)
                _3042 <= _201;
    end
    assign _3033 = 5'b01111;
    assign _3034 = _2929 == _3033;
    assign _3035 = _2926 & _3034;
    always @(posedge _389) begin
        if (_387)
            _3036 <= _1348;
        else
            if (_3035)
                _3036 <= _201;
    end
    assign _3027 = 5'b01110;
    assign _3028 = _2929 == _3027;
    assign _3029 = _2926 & _3028;
    always @(posedge _389) begin
        if (_387)
            _3030 <= _1348;
        else
            if (_3029)
                _3030 <= _201;
    end
    assign _3021 = 5'b01101;
    assign _3022 = _2929 == _3021;
    assign _3023 = _2926 & _3022;
    always @(posedge _389) begin
        if (_387)
            _3024 <= _1348;
        else
            if (_3023)
                _3024 <= _201;
    end
    assign _3015 = 5'b01100;
    assign _3016 = _2929 == _3015;
    assign _3017 = _2926 & _3016;
    always @(posedge _389) begin
        if (_387)
            _3018 <= _1348;
        else
            if (_3017)
                _3018 <= _201;
    end
    assign _3009 = 5'b01011;
    assign _3010 = _2929 == _3009;
    assign _3011 = _2926 & _3010;
    always @(posedge _389) begin
        if (_387)
            _3012 <= _1348;
        else
            if (_3011)
                _3012 <= _201;
    end
    assign _3003 = 5'b01010;
    assign _3004 = _2929 == _3003;
    assign _3005 = _2926 & _3004;
    always @(posedge _389) begin
        if (_387)
            _3006 <= _1348;
        else
            if (_3005)
                _3006 <= _201;
    end
    assign _2997 = 5'b01001;
    assign _2998 = _2929 == _2997;
    assign _2999 = _2926 & _2998;
    always @(posedge _389) begin
        if (_387)
            _3000 <= _1348;
        else
            if (_2999)
                _3000 <= _201;
    end
    assign _2991 = 5'b01000;
    assign _2992 = _2929 == _2991;
    assign _2993 = _2926 & _2992;
    always @(posedge _389) begin
        if (_387)
            _2994 <= _1348;
        else
            if (_2993)
                _2994 <= _201;
    end
    assign _2985 = 5'b00111;
    assign _2986 = _2929 == _2985;
    assign _2987 = _2926 & _2986;
    always @(posedge _389) begin
        if (_387)
            _2988 <= _1348;
        else
            if (_2987)
                _2988 <= _201;
    end
    assign _2979 = 5'b00110;
    assign _2980 = _2929 == _2979;
    assign _2981 = _2926 & _2980;
    always @(posedge _389) begin
        if (_387)
            _2982 <= _1348;
        else
            if (_2981)
                _2982 <= _201;
    end
    assign _2973 = 5'b00101;
    assign _2974 = _2929 == _2973;
    assign _2975 = _2926 & _2974;
    always @(posedge _389) begin
        if (_387)
            _2976 <= _1348;
        else
            if (_2975)
                _2976 <= _201;
    end
    assign _2967 = 5'b00100;
    assign _2968 = _2929 == _2967;
    assign _2969 = _2926 & _2968;
    always @(posedge _389) begin
        if (_387)
            _2970 <= _1348;
        else
            if (_2969)
                _2970 <= _201;
    end
    assign _2961 = 5'b00011;
    assign _2962 = _2929 == _2961;
    assign _2963 = _2926 & _2962;
    always @(posedge _389) begin
        if (_387)
            _2964 <= _1348;
        else
            if (_2963)
                _2964 <= _201;
    end
    assign _2955 = 5'b00010;
    assign _2956 = _2929 == _2955;
    assign _2957 = _2926 & _2956;
    always @(posedge _389) begin
        if (_387)
            _2958 <= _1348;
        else
            if (_2957)
                _2958 <= _201;
    end
    assign _2950 = _2929 == _2526;
    assign _2951 = _2926 & _2950;
    always @(posedge _389) begin
        if (_387)
            _2952 <= _1348;
        else
            if (_2951)
                _2952 <= _201;
    end
    assign _2931 = _2929 + _2526;
    assign _2932 = _2926 ? _2931 : _2929;
    assign _110 = _2932;
    always @(posedge _389) begin
        if (_387)
            _2929 <= _2524;
        else
            _2929 <= _110;
    end
    assign _2944 = _2929 == _2524;
    assign _2945 = _2926 & _2944;
    always @(posedge _389) begin
        if (_387)
            _2946 <= _1348;
        else
            if (_2945)
                _2946 <= _201;
    end
    assign _2939 = _2937 + _2526;
    assign _2940 = _2934 ? _2939 : _2937;
    assign _111 = _2940;
    always @(posedge _389) begin
        if (_387)
            _2937 <= _2524;
        else
            _2937 <= _111;
    end
    always @* begin
        case (_2937)
        0:
            _3133 <= _2946;
        1:
            _3133 <= _2952;
        2:
            _3133 <= _2958;
        3:
            _3133 <= _2964;
        4:
            _3133 <= _2970;
        5:
            _3133 <= _2976;
        6:
            _3133 <= _2982;
        7:
            _3133 <= _2988;
        8:
            _3133 <= _2994;
        9:
            _3133 <= _3000;
        10:
            _3133 <= _3006;
        11:
            _3133 <= _3012;
        12:
            _3133 <= _3018;
        13:
            _3133 <= _3024;
        14:
            _3133 <= _3030;
        15:
            _3133 <= _3036;
        16:
            _3133 <= _3042;
        17:
            _3133 <= _3048;
        18:
            _3133 <= _3054;
        19:
            _3133 <= _3060;
        20:
            _3133 <= _3066;
        21:
            _3133 <= _3072;
        22:
            _3133 <= _3078;
        23:
            _3133 <= _3084;
        24:
            _3133 <= _3090;
        25:
            _3133 <= _3096;
        26:
            _3133 <= _3102;
        27:
            _3133 <= _3108;
        28:
            _3133 <= _3114;
        29:
            _3133 <= _3120;
        30:
            _3133 <= _3126;
        default:
            _3133 <= _3132;
        endcase
    end
    assign _3134 = 32'b00000000000000000000000000000001;
    assign _3135 = ts_reg + _3134;
    assign _115 = _3135;
    always @(posedge _389) begin
        if (_387)
            ts_reg <= _2544;
        else
            ts_reg <= _115;
    end
    assign _3137 = 2'b00;
    assign _2846 = { _2501,
                     f_unexp_now };
    assign _2848 = f_amb_now ? _3137 : _2846;
    always @(posedge _389) begin
        if (_387)
            _3138 <= _3137;
        else
            _3138 <= _2848;
    end
    always @(posedge _389) begin
        if (_387)
            _3141 <= _1191;
        else
            _3141 <= f_viol_now;
    end
    always @(posedge _389) begin
        if (_387)
            _3144 <= _3137;
        else
            _3144 <= f_winner;
    end
    always @(posedge _389) begin
        if (_387)
            _3147 <= _1191;
        else
            _3147 <= _1315;
    end
    assign _3148 = _819[60:60];
    assign _3149 = f_in_eval & _3148;
    assign _3150 = ~ _1373;
    assign _3291 = _128 & _3290;
    assign _3292 = ~ _3291;
    assign _3172 = _819[23:16];
    assign _3170 = _836[86:79];
    assign _3169 = _830[86:79];
    assign _3168 = _824[86:79];
    assign _3167 = _427[86:79];
    always @* begin
        case (f_winner)
        0:
            _3171 <= _3167;
        1:
            _3171 <= _3168;
        2:
            _3171 <= _3169;
        default:
            _3171 <= _3170;
        endcase
    end
    assign _3173 = _2241 ? _3172 : _3171;
    assign _3174 = _3173 & _3164;
    assign _3165 = ~ _3164;
    assign _3166 = f_poe & _3165;
    assign _3175 = _3166 | _3174;
    assign _3209 = _3175 | _3208;
    assign _3210 = _3154 ? _3209 : f_poe;
    assign _3212 = _396 ? _1348 : _3210;
    assign _3214 = _2439 ? _1348 : _3212;
    assign _125 = _3214;
    always @(posedge _389) begin
        if (_387)
            f_poe <= _1348;
        else
            f_poe <= _125;
    end
    assign _3293 = f_poe & _3292;
    assign _128 = host_open_drain;
    assign _5199 = ~ _128;
    assign _3288 = f_lane1_out & _3282;
    assign _3287 = ~ f_lane1_out;
    assign _3285 = ~ f_lane0_out;
    assign _3286 = _3285 & _3282;
    assign _3284 = f_lane0_out & _3282;
    assign _3283 = ~ f_lane0_out;
    assign _3282 = f_pout[0:0];
    assign _3281 = _406[2:0];
    always @* begin
        case (_3281)
        0:
            _3289 <= _3282;
        1:
            _3289 <= f_lane0_out;
        2:
            _3289 <= _3283;
        3:
            _3289 <= _3284;
        4:
            _3289 <= _3286;
        5:
            _3289 <= f_lane1_out;
        6:
            _3289 <= _3287;
        default:
            _3289 <= _3288;
        endcase
    end
    assign _3279 = f_lane1_out & _3273;
    assign _3278 = ~ f_lane1_out;
    assign _3276 = ~ f_lane0_out;
    assign _3277 = _3276 & _3273;
    assign _3275 = f_lane0_out & _3273;
    assign _3274 = ~ f_lane0_out;
    assign _3273 = f_pout[1:1];
    assign _3272 = _406[5:3];
    always @* begin
        case (_3272)
        0:
            _3280 <= _3273;
        1:
            _3280 <= f_lane0_out;
        2:
            _3280 <= _3274;
        3:
            _3280 <= _3275;
        4:
            _3280 <= _3277;
        5:
            _3280 <= f_lane1_out;
        6:
            _3280 <= _3278;
        default:
            _3280 <= _3279;
        endcase
    end
    assign _3270 = f_lane1_out & _3264;
    assign _3269 = ~ f_lane1_out;
    assign _3267 = ~ f_lane0_out;
    assign _3268 = _3267 & _3264;
    assign _3266 = f_lane0_out & _3264;
    assign _3265 = ~ f_lane0_out;
    assign _3264 = f_pout[2:2];
    assign _3263 = _406[8:6];
    always @* begin
        case (_3263)
        0:
            _3271 <= _3264;
        1:
            _3271 <= f_lane0_out;
        2:
            _3271 <= _3265;
        3:
            _3271 <= _3266;
        4:
            _3271 <= _3268;
        5:
            _3271 <= f_lane1_out;
        6:
            _3271 <= _3269;
        default:
            _3271 <= _3270;
        endcase
    end
    assign _3261 = f_lane1_out & _3255;
    assign _3260 = ~ f_lane1_out;
    assign _3258 = ~ f_lane0_out;
    assign _3259 = _3258 & _3255;
    assign _3257 = f_lane0_out & _3255;
    assign _3256 = ~ f_lane0_out;
    assign _3255 = f_pout[3:3];
    assign _3254 = _406[11:9];
    always @* begin
        case (_3254)
        0:
            _3262 <= _3255;
        1:
            _3262 <= f_lane0_out;
        2:
            _3262 <= _3256;
        3:
            _3262 <= _3257;
        4:
            _3262 <= _3259;
        5:
            _3262 <= f_lane1_out;
        6:
            _3262 <= _3260;
        default:
            _3262 <= _3261;
        endcase
    end
    assign _3252 = f_lane1_out & _3246;
    assign _3251 = ~ f_lane1_out;
    assign _3249 = ~ f_lane0_out;
    assign _3250 = _3249 & _3246;
    assign _3248 = f_lane0_out & _3246;
    assign _3247 = ~ f_lane0_out;
    assign _3246 = f_pout[4:4];
    assign _3245 = _406[14:12];
    always @* begin
        case (_3245)
        0:
            _3253 <= _3246;
        1:
            _3253 <= f_lane0_out;
        2:
            _3253 <= _3247;
        3:
            _3253 <= _3248;
        4:
            _3253 <= _3250;
        5:
            _3253 <= f_lane1_out;
        6:
            _3253 <= _3251;
        default:
            _3253 <= _3252;
        endcase
    end
    assign _3243 = f_lane1_out & _3237;
    assign _3242 = ~ f_lane1_out;
    assign _3240 = ~ f_lane0_out;
    assign _3241 = _3240 & _3237;
    assign _3239 = f_lane0_out & _3237;
    assign _3238 = ~ f_lane0_out;
    assign _3237 = f_pout[5:5];
    assign _3236 = _406[17:15];
    always @* begin
        case (_3236)
        0:
            _3244 <= _3237;
        1:
            _3244 <= f_lane0_out;
        2:
            _3244 <= _3238;
        3:
            _3244 <= _3239;
        4:
            _3244 <= _3241;
        5:
            _3244 <= f_lane1_out;
        6:
            _3244 <= _3242;
        default:
            _3244 <= _3243;
        endcase
    end
    assign _3234 = f_lane1_out & _3228;
    assign _3233 = ~ f_lane1_out;
    assign _3231 = ~ f_lane0_out;
    assign _3232 = _3231 & _3228;
    assign _3230 = f_lane0_out & _3228;
    assign _3229 = ~ f_lane0_out;
    assign _3228 = f_pout[6:6];
    assign _3227 = _406[20:18];
    always @* begin
        case (_3227)
        0:
            _3235 <= _3228;
        1:
            _3235 <= f_lane0_out;
        2:
            _3235 <= _3229;
        3:
            _3235 <= _3230;
        4:
            _3235 <= _3232;
        5:
            _3235 <= f_lane1_out;
        6:
            _3235 <= _3233;
        default:
            _3235 <= _3234;
        endcase
    end
    assign _3225 = f_lane1_out & _3219;
    assign _3224 = ~ f_lane1_out;
    assign _3222 = ~ f_lane0_out;
    assign _3223 = _3222 & _3219;
    assign _3221 = f_lane0_out & _3219;
    assign _3220 = ~ f_lane0_out;
    assign _5191 = { _5189,
                     _5188 };
    assign _5188 = _716[0:0];
    assign _5189 = { _5188,
                     _5188 };
    assign _5190 = { _5189,
                     _5189 };
    assign _5192 = { _5190,
                     _5191 };
    assign _5193 = { _5192,
                     _5188 };
    assign _5194 = _5193 & _3208;
    assign _3206 = _3202 & _3200;
    assign _3205 = _3202 & _3198;
    assign _3204 = _3202 & _3195;
    assign _3202 = ~ _3189;
    assign _3203 = _3202 & _3192;
    assign _3200 = _3197 & _3194;
    assign _3201 = _3189 & _3200;
    assign _3197 = ~ _3190;
    assign _3198 = _3197 & _3191;
    assign _3199 = _3189 & _3198;
    assign _3194 = ~ _3191;
    assign _3195 = _3190 & _3194;
    assign _3196 = _3189 & _3195;
    assign _3191 = _3188[0:0];
    assign _3190 = _3188[1:1];
    assign _3192 = _3190 & _3191;
    assign _3189 = _3188[2:2];
    assign _3193 = _3189 & _3192;
    assign _3207 = { _3193,
                     _3196,
                     _3199,
                     _3201,
                     _3203,
                     _3204,
                     _3205,
                     _3206 };
    assign _3176 = ~ _2241;
    assign _3182 = _3176 & _3181;
    assign _3208 = _3182 ? _3207 : _1348;
    assign _5186 = ~ _3208;
    assign _5182 = _819[15:8];
    assign _5180 = _836[78:71];
    assign _5179 = _830[78:71];
    assign _5178 = _824[78:71];
    assign _5177 = _427[78:71];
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
    assign _5183 = _2241 ? _5182 : _5181;
    assign _5184 = _5183 & _3164;
    assign _3163 = _819[7:0];
    assign _3161 = _836[70:63];
    assign _3160 = _830[70:63];
    assign _3159 = _824[70:63];
    assign _3158 = _427[70:63];
    always @* begin
        case (f_winner)
        0:
            _3162 <= _3158;
        1:
            _3162 <= _3159;
        2:
            _3162 <= _3160;
        default:
            _3162 <= _3161;
        endcase
    end
    assign _3164 = _2241 ? _3163 : _3162;
    assign _5175 = ~ _3164;
    assign _5176 = f_pout & _5175;
    assign _5185 = _5176 | _5184;
    assign _5187 = _5185 & _5186;
    assign _5195 = _5187 | _5194;
    assign _3152 = _767 == _3137;
    assign _3153 = _3152 | _769;
    assign _3154 = _2242 & _3153;
    assign _5196 = _3154 ? _5195 : f_pout;
    assign _2387 = { gnd,
                     _138 };
    assign _2388 = _2387 < _1396;
    assign _2385 = { gnd,
                     _136 };
    assign _2386 = _2385 < _1396;
    assign _2389 = _2386 & _2388;
    assign _130 = host_crc_expect;
    assign _5168 = 32'b11111111111111111111111111111111;
    assign _3405 = 32'b11101101101110001000001100100000;
    assign _3403 = _3397[31:1];
    assign _3404 = { _1191,
                     _3403 };
    assign _3406 = _3404 ^ _3405;
    assign _3400 = _3397[31:1];
    assign _3401 = { _1191,
                     _3400 };
    assign _3393 = _3387[31:1];
    assign _3394 = { _1191,
                     _3393 };
    assign _3396 = _3394 ^ _3405;
    assign _3390 = _3387[31:1];
    assign _3391 = { _1191,
                     _3390 };
    assign _3383 = _3377[31:1];
    assign _3384 = { _1191,
                     _3383 };
    assign _3386 = _3384 ^ _3405;
    assign _3380 = _3377[31:1];
    assign _3381 = { _1191,
                     _3380 };
    assign _3373 = _3367[31:1];
    assign _3374 = { _1191,
                     _3373 };
    assign _3376 = _3374 ^ _3405;
    assign _3370 = _3367[31:1];
    assign _3371 = { _1191,
                     _3370 };
    assign _3363 = _3357[31:1];
    assign _3364 = { _1191,
                     _3363 };
    assign _3366 = _3364 ^ _3405;
    assign _3360 = _3357[31:1];
    assign _3361 = { _1191,
                     _3360 };
    assign _3353 = _3347[31:1];
    assign _3354 = { _1191,
                     _3353 };
    assign _3356 = _3354 ^ _3405;
    assign _3350 = _3347[31:1];
    assign _3351 = { _1191,
                     _3350 };
    assign _3343 = _3337[31:1];
    assign _3344 = { _1191,
                     _3343 };
    assign _3346 = _3344 ^ _3405;
    assign _3340 = _3337[31:1];
    assign _3341 = { _1191,
                     _3340 };
    assign _3333 = _3327[31:1];
    assign _3334 = { _1191,
                     _3333 };
    assign _3336 = _3334 ^ _3405;
    assign _3330 = _3327[31:1];
    assign _3331 = { _1191,
                     _3330 };
    assign _3324 = _381[127:120];
    assign _3323 = _381[119:112];
    assign _3322 = _381[111:104];
    assign _3321 = _381[103:96];
    assign _3320 = _381[95:88];
    assign _3319 = _381[87:80];
    assign _3318 = _381[79:72];
    assign _3317 = _381[71:64];
    assign _3316 = _381[63:56];
    assign _3315 = _381[55:48];
    assign _3314 = _381[47:40];
    assign _3313 = _381[39:32];
    assign _3312 = _381[31:24];
    assign _3311 = _381[23:16];
    assign _3310 = _381[15:8];
    assign _3309 = _381[7:0];
    assign _3306 = 13'b0000000000001;
    assign _3307 = f_sw_cnt - _3306;
    assign _3308 = _3307[3:0];
    always @* begin
        case (_3308)
        0:
            _3325 <= _3309;
        1:
            _3325 <= _3310;
        2:
            _3325 <= _3311;
        3:
            _3325 <= _3312;
        4:
            _3325 <= _3313;
        5:
            _3325 <= _3314;
        6:
            _3325 <= _3315;
        7:
            _3325 <= _3316;
        8:
            _3325 <= _3317;
        9:
            _3325 <= _3318;
        10:
            _3325 <= _3319;
        11:
            _3325 <= _3320;
        12:
            _3325 <= _3321;
        13:
            _3325 <= _3322;
        14:
            _3325 <= _3323;
        default:
            _3325 <= _3324;
        endcase
    end
    assign _3305 = 24'b000000000000000000000000;
    assign _3326 = { _3305,
                     _3325 };
    assign _3303 = f_sw_cnt == _1206;
    assign _3304 = ~ _3303;
    assign _3408 = _3304 ? _3407 : _3301;
    assign _3301 = _3296 ? _5168 : _3299;
    assign _3409 = f_sweeping ? _3408 : _3301;
    assign _131 = _3409;
    always @(posedge _389) begin
        if (_387)
            _3299 <= _5168;
        else
            _3299 <= _131;
    end
    assign _3327 = _3299 ^ _3326;
    assign _3328 = _3327[0:0];
    assign _3337 = _3328 ? _3336 : _3331;
    assign _3338 = _3337[0:0];
    assign _3347 = _3338 ? _3346 : _3341;
    assign _3348 = _3347[0:0];
    assign _3357 = _3348 ? _3356 : _3351;
    assign _3358 = _3357[0:0];
    assign _3367 = _3358 ? _3366 : _3361;
    assign _3368 = _3367[0:0];
    assign _3377 = _3368 ? _3376 : _3371;
    assign _3378 = _3377[0:0];
    assign _3387 = _3378 ? _3386 : _3381;
    assign _3388 = _3387[0:0];
    assign _3397 = _3388 ? _3396 : _3391;
    assign _3398 = _3397[0:0];
    assign _3407 = _3398 ? _3406 : _3401;
    assign _5169 = _3407 ^ _5168;
    assign f_sw_match = _5169 == _130;
    assign _5171 = f_sw_last ? f_sw_match : _5167;
    assign _5173 = _5155 ? _1191 : _5171;
    assign _5162 = f_store_we | _134;
    assign _5163 = _5162 | f_spec_we;
    assign _5165 = _5163 ? _1191 : f_image_valid;
    assign _5167 = _3296 ? _1191 : _5165;
    assign _3413 = f_sw_cnt + _3306;
    assign _3411 = _3296 ? _1206 : f_sw_cnt;
    assign _3414 = f_sweeping ? _3413 : _3411;
    assign _132 = _3414;
    always @(posedge _389) begin
        if (_387)
            f_sw_cnt <= _1206;
        else
            f_sw_cnt <= _132;
    end
    assign f_sw_last = f_sw_cnt == _1398;
    assign _5158 = f_sw_last ? _1191 : _5151;
    assign _134 = host_crc_expect_we;
    assign _5152 = _403 | _297;
    assign _5153 = _5152 | _134;
    assign _5154 = _5153 | f_spec_we;
    assign _5155 = f_sweeping & _5154;
    assign _5160 = _5155 ? _1191 : _5158;
    assign _3295 = ~ f_sweeping;
    assign _5144 = _2241 ? _1340 : _411;
    assign _5140 = _3430 ? _1339 : _411;
    assign _2513 = 2'b11;
    assign _5131 = f_policy == _2513;
    assign _5133 = _5131 ? _3137 : _411;
    assign _5130 = f_policy == _1340;
    assign _5135 = _5130 ? _1339 : _5133;
    assign _5129 = f_policy == _3137;
    assign _5137 = _5129 ? _3137 : _5135;
    assign _5138 = f_viol_now ? _5137 : _411;
    assign _1310 = f_chgmask3 & f_multi_eff;
    assign _1312 = _1310 == _1348;
    assign _1303 = _1263 == _1188;
    assign _1298 = 16'b0000000000000000;
    assign _1299 = _1263 == _1298;
    assign _1300 = _1299 & _1280;
    assign _1297 = _1239 == _1259;
    assign _1301 = _1297 | _1300;
    assign _1304 = _1238 ? _1303 : _1301;
    assign _1294 = _728[3:0];
    assign _1296 = _1294 == _1958;
    assign _1305 = _1296 | _1304;
    assign _1292 = _1263 == _1188;
    assign _1288 = _1263 == _1298;
    assign _1289 = _1288 & _1280;
    assign _1286 = _1239 == _1259;
    assign _1290 = _1286 | _1289;
    assign _1293 = _1238 ? _1292 : _1290;
    assign _1284 = _1250 == _1188;
    always @(posedge _389) begin
        if (_387)
            _1178 <= _1199;
        else
            _1178 <= _1175;
    end
    assign _1279 = { _1206,
                     _1178 };
    assign _1280 = _1236 < _1279;
    assign _1277 = _1250 == _1298;
    assign _1281 = _1277 & _1280;
    assign _1275 = _1239 == _1247;
    assign _1282 = _1275 | _1281;
    assign _1285 = _1238 ? _1284 : _1282;
    assign _1274 = _836[104:103];
    always @* begin
        case (_1274)
        0:
            _1306 <= vdd;
        1:
            _1306 <= _1285;
        2:
            _1306 <= _1293;
        default:
            _1306 <= _1305;
        endcase
    end
    assign _1273 = ~ _769;
    assign _1307 = _1273 | _1306;
    assign _1270 = _836[62:62];
    assign _1268 = _836[61:58];
    always @* begin
        case (_1268)
        0:
            _1269 <= vdd;
        1:
            _1269 <= _713;
        2:
            _1269 <= _717;
        3:
            _1269 <= _721;
        4:
            _1269 <= _723;
        5:
            _1269 <= _725;
        6:
            _1269 <= _729;
        7:
            _1269 <= _732;
        8:
            _1269 <= _737;
        9:
            _1269 <= _740;
        10:
            _1269 <= _743;
        11:
            _1269 <= _746;
        12:
            _1269 <= _751;
        13:
            _1269 <= _754;
        14:
            _1269 <= _757;
        default:
            _1269 <= _760;
        endcase
    end
    assign _1271 = _1269 ^ _1270;
    assign _1263 = _836[57:42];
    assign _1265 = _1263 == _1188;
    assign _1258 = 17'b00000000000000000;
    assign _1254 = _1136[57:42];
    assign _1255 = { gnd,
                     _1254 };
    assign _1256 = _1255 + _1243;
    always @(posedge _389) begin
        if (_387)
            _1259 <= _1258;
        else
            _1259 <= _1256;
    end
    assign _1260 = _1259 < _1239;
    assign _1261 = ~ _1260;
    assign _1250 = _836[41:26];
    assign _1252 = _1250 == _1298;
    assign _1167 = _1137[0:0];
    assign _1169 = _1167 ? _675 : _1199;
    assign _1164 = _1137[1:1];
    assign _1166 = _1164 ? _654 : _1199;
    assign _1170 = _1166 < _1169;
    assign _1171 = _1170 ? _1169 : _1166;
    assign _1159 = _1137[2:2];
    assign _1161 = _1159 ? _631 : _1199;
    assign _1156 = _1137[3:3];
    assign _1158 = _1156 ? _610 : _1199;
    assign _1162 = _1158 < _1161;
    assign _1163 = _1162 ? _1161 : _1158;
    assign _1172 = _1163 < _1171;
    assign _1173 = _1172 ? _1171 : _1163;
    assign _1149 = _1137[4:4];
    assign _1151 = _1149 ? _585 : _1199;
    assign _1146 = _1137[5:5];
    assign _1148 = _1146 ? _564 : _1199;
    assign _1152 = _1148 < _1151;
    assign _1153 = _1152 ? _1151 : _1148;
    assign _1141 = _1137[6:6];
    assign _1143 = _1141 ? _541 : _1199;
    assign _1137 = _1136[23:16];
    assign _1138 = _1137[7:7];
    assign _1140 = _1138 ? _520 : _1199;
    assign _1144 = _1140 < _1143;
    assign _1145 = _1144 ? _1143 : _1140;
    assign _1154 = _1145 < _1153;
    assign _1155 = _1154 ? _1153 : _1145;
    assign _1174 = _1155 < _1173;
    assign _1175 = _1174 ? _1173 : _1155;
    assign _1242 = 14'b00000000000000;
    assign _1243 = { _1242,
                     _1175 };
    assign _1136 = _495[511:400];
    assign _1240 = _1136[41:26];
    assign _1241 = { gnd,
                     _1240 };
    assign _1244 = _1241 + _1243;
    always @(posedge _389) begin
        if (_387)
            _1247 <= _1258;
        else
            _1247 <= _1244;
    end
    assign _1239 = { gnd,
                     _1236 };
    assign _1248 = _1239 < _1247;
    assign _1249 = ~ _1248;
    assign _1253 = _1249 | _1252;
    assign _1262 = _1253 & _1261;
    assign _1181 = _836[25:24];
    always @* begin
        case (_1181)
        0:
            _1236 <= _462;
        1:
            _1236 <= _465;
        2:
            _1236 <= _468;
        default:
            _1236 <= _468;
        endcase
    end
    assign _1238 = _1236 == _1188;
    assign _1266 = _1238 ? _1265 : _1262;
    assign _1230 = f_changed_all & f_chgmask3;
    assign _1232 = _1230 == _1348;
    assign _1233 = ~ _1232;
    assign _1229 = f_chgmask3 == _1348;
    assign _1234 = _1229 | _1233;
    assign _1223 = _836[7:0];
    assign _1221 = _836[15:8];
    assign _1222 = _434 ^ _1221;
    assign _1224 = _1222 & _1223;
    assign _1226 = _1224 == _1348;
    assign _1227 = f_valid3 & _1226;
    assign _1235 = _1227 & _1234;
    assign _1267 = _1235 & _1266;
    assign _1272 = _1267 & _1271;
    assign _1308 = _1272 & _1307;
    assign _1309 = f_in_eval & _1308;
    assign _1313 = _1309 & _1312;
    assign f_fire3 = _1313 & _851;
    assign _815 = f_chgmask0 & f_multi_eff;
    assign _817 = _815 == _1348;
    assign _803 = _703 == _1188;
    assign _799 = _703 == _1298;
    assign _800 = _799 & _780;
    assign _797 = _473 == _699;
    assign _801 = _797 | _800;
    assign _804 = _471 ? _803 : _801;
    assign _794 = _728[3:0];
    assign _796 = _794 == _1958;
    assign _805 = _796 | _804;
    assign _792 = _703 == _1188;
    assign _788 = _703 == _1298;
    assign _789 = _788 & _780;
    assign _786 = _473 == _699;
    assign _790 = _786 | _789;
    assign _793 = _471 ? _792 : _790;
    assign _784 = _690 == _1188;
    always @(posedge _389) begin
        if (_387)
            _778 <= _1199;
        else
            _778 <= _682;
    end
    assign _779 = { _1206,
                    _778 };
    assign _780 = _469 < _779;
    assign _774 = _690 == _1298;
    assign _781 = _774 & _780;
    assign _772 = _473 == _687;
    assign _782 = _772 | _781;
    assign _785 = _471 ? _784 : _782;
    assign _771 = _427[104:103];
    always @* begin
        case (_771)
        0:
            _806 <= vdd;
        1:
            _806 <= _785;
        2:
            _806 <= _793;
        default:
            _806 <= _805;
        endcase
    end
    assign _770 = ~ _769;
    assign _807 = _770 | _806;
    assign _762 = _427[62:62];
    assign _708 = _427[61:58];
    always @* begin
        case (_708)
        0:
            _761 <= vdd;
        1:
            _761 <= _713;
        2:
            _761 <= _717;
        3:
            _761 <= _721;
        4:
            _761 <= _723;
        5:
            _761 <= _725;
        6:
            _761 <= _729;
        7:
            _761 <= _732;
        8:
            _761 <= _737;
        9:
            _761 <= _740;
        10:
            _761 <= _743;
        11:
            _761 <= _746;
        12:
            _761 <= _751;
        13:
            _761 <= _754;
        14:
            _761 <= _757;
        default:
            _761 <= _760;
        endcase
    end
    assign _763 = _761 ^ _762;
    assign _703 = _427[57:42];
    assign _705 = _703 == _1188;
    assign _694 = _496[57:42];
    assign _695 = { gnd,
                    _694 };
    assign _696 = _695 + _683;
    always @(posedge _389) begin
        if (_387)
            _699 <= _1258;
        else
            _699 <= _696;
    end
    assign _700 = _699 < _473;
    assign _701 = ~ _700;
    assign _690 = _427[41:26];
    assign _692 = _690 == _1298;
    assign _656 = _500[0:0];
    assign _676 = _656 ? _675 : _1199;
    assign _635 = _500[1:1];
    assign _655 = _635 ? _654 : _1199;
    assign _677 = _655 < _676;
    assign _678 = _677 ? _676 : _655;
    assign _612 = _500[2:2];
    assign _632 = _612 ? _631 : _1199;
    assign _591 = _500[3:3];
    assign _611 = _591 ? _610 : _1199;
    assign _633 = _611 < _632;
    assign _634 = _633 ? _632 : _611;
    assign _679 = _634 < _678;
    assign _680 = _679 ? _678 : _634;
    assign _566 = _500[4:4];
    assign _586 = _566 ? _585 : _1199;
    assign _545 = _500[5:5];
    assign _565 = _545 ? _564 : _1199;
    assign _587 = _565 < _586;
    assign _588 = _587 ? _586 : _565;
    assign _522 = _500[6:6];
    assign _542 = _522 ? _541 : _1199;
    assign _500 = _496[23:16];
    assign _501 = _500[7:7];
    assign _521 = _501 ? _520 : _1199;
    assign _543 = _521 < _542;
    assign _544 = _543 ? _542 : _521;
    assign _589 = _544 < _588;
    assign _590 = _589 ? _588 : _544;
    assign _681 = _590 < _680;
    assign _682 = _681 ? _680 : _590;
    assign _683 = { _1242,
                    _682 };
    assign _496 = _495[175:64];
    assign _497 = _496[41:26];
    assign _498 = { gnd,
                    _497 };
    assign _684 = _498 + _683;
    always @(posedge _389) begin
        if (_387)
            _687 <= _1258;
        else
            _687 <= _684;
    end
    assign _473 = { gnd,
                    _469 };
    assign _688 = _473 < _687;
    assign _689 = ~ _688;
    assign _693 = _689 | _692;
    assign _702 = _693 & _701;
    assign _459 = _427[25:24];
    always @* begin
        case (_459)
        0:
            _469 <= _462;
        1:
            _469 <= _465;
        2:
            _469 <= _468;
        default:
            _469 <= _468;
        endcase
    end
    assign _471 = _469 == _1188;
    assign _706 = _471 ? _705 : _702;
    assign _453 = f_changed_all & f_chgmask0;
    assign _455 = _453 == _1348;
    assign _456 = ~ _455;
    assign _444 = f_chgmask0 == _1348;
    assign _457 = _444 | _456;
    assign _437 = _427[7:0];
    assign _435 = _427[15:8];
    assign _436 = _434 ^ _435;
    assign _438 = _436 & _437;
    assign _440 = _438 == _1348;
    assign _415 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    assign _5114 = f_beat + _2112;
    assign _1322 = 6'b000000;
    assign _136 = host_start_loc;
    assign _3431 = _3430 ? _3428 : _1323;
    assign _138 = host_recover_loc;
    assign _3418 = _2439 ? _138 : _3417;
    assign _139 = _3418;
    always @(posedge _389) begin
        if (_387)
            _3417 <= _1322;
        else
            _3417 <= _139;
    end
    assign _3421 = f_policy == _1340;
    assign _3422 = _3421 ? _3417 : _1323;
    assign _3423 = f_viol_now ? _3422 : _1323;
    assign _3432 = _1315 ? _3431 : _3423;
    assign _3419 = _411 == _1340;
    assign _3433 = _3419 ? _3432 : _1323;
    assign _3434 = _2439 ? _136 : _3433;
    assign _140 = _3434;
    always @(posedge _389) begin
        if (_387)
            _1323 <= _1322;
        else
            _1323 <= _140;
    end
    assign _3427 = _836[110:105];
    assign _3426 = _830[110:105];
    assign _3425 = _824[110:105];
    assign _3424 = _427[110:105];
    always @* begin
        case (f_winner)
        0:
            _3428 <= _3424;
        1:
            _3428 <= _3425;
        2:
            _3428 <= _3426;
        default:
            _3428 <= _3427;
        endcase
    end
    assign _3429 = _3428 == _1323;
    assign _3430 = ~ _3429;
    assign _5110 = _3430 ? _1199 : f_beat;
    assign _5105 = f_policy == _1340;
    assign _5107 = _5105 ? _1199 : f_beat;
    assign _2504 = f_changed_all & f_watch;
    assign _2506 = _2504 == _1348;
    assign _2507 = ~ _2506;
    assign _2502 = ~ _1315;
    assign _2503 = f_in_eval & _2502;
    assign f_unexp_now = _2503 & _2507;
    assign _3438 = ~ f_amb_now;
    assign _3439 = _2501 & _3438;
    assign _3441 = _3439 ? _2361 : _3437;
    assign _3442 = _1315 ? _3437 : _3441;
    assign _3437 = _2242 ? _1191 : _2499;
    assign _3435 = _411 == _1340;
    assign _3443 = _3435 ? _3442 : _3437;
    assign _141 = _3443;
    always @(posedge _389) begin
        if (_387)
            _2499 <= _1191;
        else
            _2499 <= _141;
    end
    assign _2500 = ~ _2499;
    assign _5096 = 16'b0000000000000001;
    assign _5097 = _462 + _5096;
    assign _5093 = _462 == _1188;
    assign _5094 = ~ _5093;
    assign _5095 = _5054 & _5094;
    assign _5098 = _5095 ? _5097 : _462;
    assign _5038 = _819[26:24];
    assign _5036 = _836[93:91];
    assign _5035 = _830[93:91];
    assign _5034 = _824[93:91];
    assign _5033 = _427[93:91];
    assign _1124 = f_chgmask2 & f_multi_eff;
    assign _1126 = _1124 == _1348;
    assign _1117 = _1074 == _1188;
    assign _1113 = _1074 == _1298;
    assign _1114 = _1113 & _1094;
    assign _1111 = _1010 == _1070;
    assign _1115 = _1111 | _1114;
    assign _1118 = _1009 ? _1117 : _1115;
    assign _1108 = _728[3:0];
    assign _1110 = _1108 == _1958;
    assign _1119 = _1110 | _1118;
    assign _1106 = _1074 == _1188;
    assign _1102 = _1074 == _1298;
    assign _1103 = _1102 & _1094;
    assign _1100 = _1010 == _1070;
    assign _1104 = _1100 | _1103;
    assign _1107 = _1009 ? _1106 : _1104;
    assign _1098 = _1061 == _1188;
    always @(posedge _389) begin
        if (_387)
            _1092 <= _1199;
        else
            _1092 <= _1053;
    end
    assign _1093 = { _1206,
                     _1092 };
    assign _1094 = _1007 < _1093;
    assign _1088 = _1061 == _1298;
    assign _1095 = _1088 & _1094;
    assign _1086 = _1010 == _1058;
    assign _1096 = _1086 | _1095;
    assign _1099 = _1009 ? _1098 : _1096;
    assign _1085 = _830[104:103];
    always @* begin
        case (_1085)
        0:
            _1120 <= vdd;
        1:
            _1120 <= _1099;
        2:
            _1120 <= _1107;
        default:
            _1120 <= _1119;
        endcase
    end
    assign _1084 = ~ _769;
    assign _1121 = _1084 | _1120;
    assign _1081 = _830[62:62];
    assign _1079 = _830[61:58];
    always @* begin
        case (_1079)
        0:
            _1080 <= vdd;
        1:
            _1080 <= _713;
        2:
            _1080 <= _717;
        3:
            _1080 <= _721;
        4:
            _1080 <= _723;
        5:
            _1080 <= _725;
        6:
            _1080 <= _729;
        7:
            _1080 <= _732;
        8:
            _1080 <= _737;
        9:
            _1080 <= _740;
        10:
            _1080 <= _743;
        11:
            _1080 <= _746;
        12:
            _1080 <= _751;
        13:
            _1080 <= _754;
        14:
            _1080 <= _757;
        default:
            _1080 <= _760;
        endcase
    end
    assign _1082 = _1080 ^ _1081;
    assign _1074 = _830[57:42];
    assign _1076 = _1074 == _1188;
    assign _1065 = _1011[57:42];
    assign _1066 = { gnd,
                     _1065 };
    assign _1067 = _1066 + _1054;
    always @(posedge _389) begin
        if (_387)
            _1070 <= _1258;
        else
            _1070 <= _1067;
    end
    assign _1071 = _1070 < _1010;
    assign _1072 = ~ _1071;
    assign _1061 = _830[41:26];
    assign _1063 = _1061 == _1298;
    assign _1045 = _1015[0:0];
    assign _1047 = _1045 ? _675 : _1199;
    assign _1042 = _1015[1:1];
    assign _1044 = _1042 ? _654 : _1199;
    assign _1048 = _1044 < _1047;
    assign _1049 = _1048 ? _1047 : _1044;
    assign _1037 = _1015[2:2];
    assign _1039 = _1037 ? _631 : _1199;
    assign _1034 = _1015[3:3];
    assign _1036 = _1034 ? _610 : _1199;
    assign _1040 = _1036 < _1039;
    assign _1041 = _1040 ? _1039 : _1036;
    assign _1050 = _1041 < _1049;
    assign _1051 = _1050 ? _1049 : _1041;
    assign _1027 = _1015[4:4];
    assign _1029 = _1027 ? _585 : _1199;
    assign _1024 = _1015[5:5];
    assign _1026 = _1024 ? _564 : _1199;
    assign _1030 = _1026 < _1029;
    assign _1031 = _1030 ? _1029 : _1026;
    assign _1019 = _1015[6:6];
    assign _1021 = _1019 ? _541 : _1199;
    assign _1015 = _1011[23:16];
    assign _1016 = _1015[7:7];
    assign _1018 = _1016 ? _520 : _1199;
    assign _1022 = _1018 < _1021;
    assign _1023 = _1022 ? _1021 : _1018;
    assign _1032 = _1023 < _1031;
    assign _1033 = _1032 ? _1031 : _1023;
    assign _1052 = _1033 < _1051;
    assign _1053 = _1052 ? _1051 : _1033;
    assign _1054 = { _1242,
                     _1053 };
    assign _1011 = _495[399:288];
    assign _1012 = _1011[41:26];
    assign _1013 = { gnd,
                     _1012 };
    assign _1055 = _1013 + _1054;
    always @(posedge _389) begin
        if (_387)
            _1058 <= _1258;
        else
            _1058 <= _1055;
    end
    assign _1010 = { gnd,
                     _1007 };
    assign _1059 = _1010 < _1058;
    assign _1060 = ~ _1059;
    assign _1064 = _1060 | _1063;
    assign _1073 = _1064 & _1072;
    assign _1006 = _830[25:24];
    always @* begin
        case (_1006)
        0:
            _1007 <= _462;
        1:
            _1007 <= _465;
        2:
            _1007 <= _468;
        default:
            _1007 <= _468;
        endcase
    end
    assign _1009 = _1007 == _1188;
    assign _1077 = _1009 ? _1076 : _1073;
    assign _1000 = f_changed_all & f_chgmask2;
    assign _1002 = _1000 == _1348;
    assign _1003 = ~ _1002;
    assign _999 = f_chgmask2 == _1348;
    assign _1004 = _999 | _1003;
    assign _993 = _830[7:0];
    assign _991 = _830[15:8];
    assign _992 = _434 ^ _991;
    assign _994 = _992 & _993;
    assign _996 = _994 == _1348;
    assign _997 = f_valid2 & _996;
    assign _1005 = _997 & _1004;
    assign _1078 = _1005 & _1077;
    assign _1083 = _1078 & _1082;
    assign _1122 = _1083 & _1121;
    assign _1123 = f_in_eval & _1122;
    assign _1127 = _1123 & _1126;
    assign f_fire2 = _1127 & _851;
    assign _1131 = f_fire2 ? _1340 : _2513;
    assign f_policy = _819[59:58];
    assign _850 = f_policy == _1339;
    assign f_chgmask3 = _836[23:16];
    assign f_valid3 = _836[111:111];
    assign _840 = f_valid3 ? f_chgmask3 : _1348;
    assign f_chgmask2 = _830[23:16];
    assign f_valid2 = _830[111:111];
    assign _834 = f_valid2 ? f_chgmask2 : _1348;
    assign _828 = f_valid1 ? f_chgmask1 : _1348;
    assign f_chgmask0 = _427[23:16];
    assign _822 = f_valid0 ? f_chgmask0 : _1348;
    assign f_watch = _819[57:50];
    assign _823 = f_watch | _822;
    assign _829 = _823 | _828;
    assign _835 = _829 | _834;
    assign f_relevant = _835 | _840;
    assign _842 = f_multi_eff & f_relevant;
    assign _844 = _842 == _1348;
    assign _845 = ~ _844;
    assign f_amb_now = f_in_eval & _845;
    assign _847 = ~ f_amb_now;
    assign _851 = _847 | _850;
    assign _813 = _447 & f_chg_now;
    assign _3448 = _447 & f_chg_now;
    assign _3449 = _812 | _3448;
    assign _3445 = _411 == _1340;
    assign _3447 = _3445 ? _1348 : _812;
    assign _3444 = _411 == _1339;
    assign _3450 = _3444 ? _3449 : _3447;
    assign _3452 = _2439 ? _1348 : _3450;
    assign _142 = _3452;
    always @(posedge _389) begin
        if (_387)
            _812 <= _1348;
        else
            _812 <= _142;
    end
    assign f_multi_eff = _812 | _813;
    assign _986 = f_chgmask1 & f_multi_eff;
    assign _988 = _986 == _1348;
    assign _979 = _936 == _1188;
    assign _975 = _936 == _1298;
    assign _976 = _975 & _956;
    assign _973 = _872 == _932;
    assign _977 = _973 | _976;
    assign _980 = _871 ? _979 : _977;
    assign _970 = _728[3:0];
    assign _972 = _970 == _1958;
    assign _981 = _972 | _980;
    assign _968 = _936 == _1188;
    assign _964 = _936 == _1298;
    assign _965 = _964 & _956;
    assign _962 = _872 == _932;
    assign _966 = _962 | _965;
    assign _969 = _871 ? _968 : _966;
    assign _960 = _923 == _1188;
    always @(posedge _389) begin
        if (_387)
            _954 <= _1199;
        else
            _954 <= _915;
    end
    assign _955 = { _1206,
                    _954 };
    assign _956 = _869 < _955;
    assign _950 = _923 == _1298;
    assign _957 = _950 & _956;
    assign _948 = _872 == _920;
    assign _958 = _948 | _957;
    assign _961 = _871 ? _960 : _958;
    assign _947 = _824[104:103];
    always @* begin
        case (_947)
        0:
            _982 <= vdd;
        1:
            _982 <= _961;
        2:
            _982 <= _969;
        default:
            _982 <= _981;
        endcase
    end
    assign _144 = host_role;
    assign _3453 = _2439 ? _144 : _767;
    assign _145 = _3453;
    always @(posedge _389) begin
        if (_387)
            _767 <= _3137;
        else
            _767 <= _145;
    end
    assign _769 = _767 == _1340;
    assign _946 = ~ _769;
    assign _983 = _946 | _982;
    assign _943 = _824[62:62];
    assign _3457 = _2154 ? _2361 : _3455;
    assign _3455 = _2138 ? _2361 : _760;
    assign _3458 = _1505 ? _3457 : _3455;
    assign _3460 = _2123 ? _1191 : _3458;
    assign _3462 = _2121 ? _1191 : _3460;
    assign _146 = _3462;
    always @(posedge _389) begin
        if (_387)
            _760 <= _1191;
        else
            _760 <= _146;
    end
    assign _3469 = _3468 ^ _151;
    assign _3470 = _3469 & _149;
    assign _3472 = _3470 == _1298;
    assign _3463 = ~ _267;
    assign _3473 = _3463 & _3472;
    assign _3475 = _3473 ? _2361 : _757;
    assign _3476 = _1514 ? _3475 : _757;
    assign _3477 = _2154 ? _757 : _3476;
    assign _3478 = _1505 ? _3477 : _757;
    assign _3480 = _2123 ? _1191 : _3478;
    assign _3482 = _2121 ? _1191 : _3480;
    assign _147 = _3482;
    always @(posedge _389) begin
        if (_387)
            _757 <= _1191;
        else
            _757 <= _147;
    end
    assign _149 = host_lane1_sync_mask;
    assign _151 = host_lane1_sync;
    assign _3520 = g_crc[31:16];
    assign _3521 = _3520 ^ _151;
    assign _3522 = _3521 & _149;
    assign _3524 = _3522 == _1298;
    assign _3495 = _1642 == _3494;
    assign _3496 = ~ _3495;
    assign _3498 = _3489 ? _3497 : g_crc_bad;
    assign _3499 = _1514 ? _3498 : g_crc_bad;
    assign _3500 = _2154 ? g_crc_bad : _3499;
    assign _3501 = _1505 ? _3500 : g_crc_bad;
    assign _3503 = _2123 ? _1191 : _3501;
    assign _152 = _3503;
    always @(posedge _389) begin
        if (_387)
            g_crc_bad <= _1191;
        else
            g_crc_bad <= _152;
    end
    assign _3497 = g_crc_bad | _3496;
    assign _3514 = ~ _3497;
    assign _3512 = 6'b000001;
    assign _3513 = g_left == _3512;
    assign _3515 = _3513 ? _3514 : _754;
    assign _3516 = _3489 ? _3515 : _754;
    assign _3517 = _1514 ? _3516 : _754;
    assign _3518 = _2154 ? _754 : _3517;
    assign _3519 = _1505 ? _3518 : _754;
    assign _3507 = ~ _2121;
    assign _3505 = ~ _2123;
    assign _3504 = _1544 & _267;
    assign _3506 = _3504 & _3505;
    assign _3508 = _3506 & _3507;
    assign _153 = _3508;
    always @(posedge _389) begin
        if (_387)
            g_resid_chk <= _1191;
        else
            g_resid_chk <= _153;
    end
    assign _3525 = g_resid_chk ? _3524 : _3519;
    assign _3527 = _2123 ? _1191 : _3525;
    assign _3529 = _2121 ? _1191 : _3527;
    assign _154 = _3529;
    always @(posedge _389) begin
        if (_387)
            _754 <= _1191;
        else
            _754 <= _154;
    end
    assign _3533 = _2111 ? _2361 : _3531;
    assign _3531 = _2095 ? _2361 : _746;
    assign _3534 = _1743 ? _3533 : _3531;
    assign _3536 = _2080 ? _1191 : _3534;
    assign _3538 = _2078 ? _1191 : _3536;
    assign _155 = _3538;
    always @(posedge _389) begin
        if (_387)
            _746 <= _1191;
        else
            _746 <= _155;
    end
    assign _3545 = _3544 ^ _160;
    assign _3546 = _3545 & _158;
    assign _3548 = _3546 == _1298;
    assign _3539 = ~ _327;
    assign _3549 = _3539 & _3548;
    assign _3551 = _3549 ? _2361 : _743;
    assign _3552 = _1752 ? _3551 : _743;
    assign _3553 = _2111 ? _743 : _3552;
    assign _3554 = _1743 ? _3553 : _743;
    assign _3556 = _2080 ? _1191 : _3554;
    assign _3558 = _2078 ? _1191 : _3556;
    assign _156 = _3558;
    always @(posedge _389) begin
        if (_387)
            _743 <= _1191;
        else
            _743 <= _156;
    end
    assign _158 = host_lane0_sync_mask;
    assign _160 = host_lane0_sync;
    assign _3596 = g_crc_0[31:16];
    assign _3597 = _3596 ^ _160;
    assign _3598 = _3597 & _158;
    assign _3600 = _3598 == _1298;
    assign _3571 = _1864 == _3570;
    assign _3572 = ~ _3571;
    assign _3574 = _3565 ? _3573 : g_crc_bad_0;
    assign _3575 = _1752 ? _3574 : g_crc_bad_0;
    assign _3576 = _2111 ? g_crc_bad_0 : _3575;
    assign _3577 = _1743 ? _3576 : g_crc_bad_0;
    assign _3579 = _2080 ? _1191 : _3577;
    assign _161 = _3579;
    always @(posedge _389) begin
        if (_387)
            g_crc_bad_0 <= _1191;
        else
            g_crc_bad_0 <= _161;
    end
    assign _3573 = g_crc_bad_0 | _3572;
    assign _3590 = ~ _3573;
    assign _3589 = g_left_0 == _3512;
    assign _3591 = _3589 ? _3590 : _740;
    assign _3592 = _3565 ? _3591 : _740;
    assign _3593 = _1752 ? _3592 : _740;
    assign _3594 = _2111 ? _740 : _3593;
    assign _3595 = _1743 ? _3594 : _740;
    assign _3583 = ~ _2078;
    assign _3581 = ~ _2080;
    assign _3580 = _1782 & _327;
    assign _3582 = _3580 & _3581;
    assign _3584 = _3582 & _3583;
    assign _162 = _3584;
    always @(posedge _389) begin
        if (_387)
            g_resid_chk_0 <= _1191;
        else
            g_resid_chk_0 <= _162;
    end
    assign _3601 = g_resid_chk_0 ? _3600 : _3595;
    assign _3603 = _2080 ? _1191 : _3601;
    assign _3605 = _2078 ? _1191 : _3603;
    assign _163 = _3605;
    always @(posedge _389) begin
        if (_387)
            _740 <= _1191;
        else
            _740 <= _163;
    end
    assign _165 = host_match_addr;
    assign _731 = _165[6:0];
    assign _730 = _720[7:1];
    assign _732 = _730 == _731;
    assign _727 = 16'b1010110011100001;
    assign _3610 = _728[10:10];
    assign _3609 = _728[12:12];
    assign _3611 = _3609 ^ _3610;
    assign _3608 = _728[13:13];
    assign _3612 = _3608 ^ _3611;
    assign _3607 = _728[15:15];
    assign _3613 = _3607 ^ _3612;
    assign _3606 = _728[14:0];
    assign _3614 = { _3606,
                     _3613 };
    assign _166 = _3614;
    always @(posedge _389) begin
        if (_387)
            _728 <= _727;
        else
            _728 <= _166;
    end
    assign _729 = _728[0:0];
    assign _724 = 6'b100000;
    assign _3627 = _170 + _3512;
    assign _3625 = _170 - _3512;
    assign _3628 = _2926 ? _3627 : _3625;
    assign _2924 = _170 == _1322;
    assign _2933 = ~ _2924;
    assign _168 = host_rx_pop;
    assign _2934 = _168 & _2933;
    assign _2925 = ~ _725;
    assign _3621 = ~ _3620;
    assign _3617 = _2238 | f_eng_push;
    assign _3615 = _2199 | _2202;
    assign _3616 = _2167 | _3615;
    assign _3618 = _3616 | _3617;
    assign _3622 = _3618 & _3621;
    assign f_rx_push = _3622;
    assign _2926 = f_rx_push & _2925;
    assign _3623 = _2926 ^ _2934;
    assign _3629 = _3623 ? _3628 : _170;
    always @(posedge _389) begin
        if (_387)
            _3632 <= _1322;
        else
            _3632 <= _3629;
    end
    assign _170 = _3632;
    assign _725 = _170 == _724;
    assign _721 = _720[0:0];
    assign _4849 = _716[7:1];
    assign _4850 = { vdd,
                     _4849 };
    assign _4847 = _4839[7:7];
    assign _4846 = _4839[6:6];
    assign _4845 = _4839[5:5];
    assign _4844 = _4839[4:4];
    assign _4843 = _4839[3:3];
    assign _4842 = _4839[2:2];
    assign _4841 = _4839[1:1];
    assign _4840 = _4839[0:0];
    assign _4848 = { _4840,
                     _4841,
                     _4842,
                     _4843,
                     _4844,
                     _4845,
                     _4846,
                     _4847 };
    assign _4832 = _366 + _3512;
    assign _4830 = _366 - _3512;
    assign _4833 = _3648 ? _4832 : _4830;
    assign _2169 = _366 == _724;
    assign _3647 = ~ _2169;
    assign _3644 = ~ _364;
    assign _172 = host_tx_push;
    assign _3645 = _172 & _3644;
    assign _2165 = _349 & _360;
    assign _2166 = ~ _2165;
    assign _1821 = ~ _1782;
    assign _1815 = g_bitpos_0 + _2112;
    assign _1810 = ~ _1751;
    assign g_tx_bit = _1800 & _1808;
    assign _1811 = g_tx_bit & _1810;
    assign _1812 = _1811 & g_data_left_0;
    assign _1813 = _1776 | _1812;
    assign _1816 = _1813 ? _1815 : g_bitpos_0;
    assign _1818 = _1816 == _1199;
    assign _1819 = ~ _1818;
    assign _1785 = _1784 & _360;
    assign _1820 = _1785 & _1819;
    assign _1822 = _1820 & _1821;
    always @(posedge _389) begin
        if (_387)
            _1825 <= _1191;
        else
            _1825 <= _1822;
    end
    assign _1781 = g_bitpos_0 == _2404;
    assign _1772 = g_cnt_0[5:0];
    assign _1773 = _1772 < _188;
    assign _1774 = ~ _1773;
    assign _1768 = g_cnt_0[15:6];
    assign _1770 = _1768 == _1203;
    assign _1771 = ~ _1770;
    assign _1775 = _1771 | _1774;
    assign _4819 = ~ _356;
    assign _4820 = _360 & _4819;
    assign _4821 = _4820 | _1787;
    assign _4824 = _4821 ? _1339 : _1340;
    assign _4812 = ~ _1808;
    assign _4813 = _1800 & _4812;
    assign _4814 = _737 | _4813;
    assign _4815 = _4814 | _4804;
    assign _4817 = _4815 ? _1340 : _4811;
    assign _4798 = g_run_0 + _2112;
    assign _4795 = g_run_0 + _2112;
    assign _4791 = vdd == g_last_0;
    assign _4789 = g_run_0 == _1199;
    assign _4790 = ~ _4789;
    assign _4792 = _4790 & _4791;
    assign _4796 = _4792 ? _4795 : _2112;
    assign _4787 = _339 == _1340;
    assign _4799 = _4787 ? _4798 : _4796;
    assign _4800 = _4799 == _180;
    assign _4781 = g_run_0 + _2112;
    assign _4777 = gnd == g_last_0;
    assign _4775 = g_run_0 == _1199;
    assign _4776 = ~ _4775;
    assign _4778 = _4776 & _4777;
    assign _4782 = _4778 ? _4781 : _2112;
    assign _4773 = _339 == _1340;
    assign _4784 = _4773 ? _1199 : _4782;
    assign _4785 = _4784 == _180;
    assign _4801 = _1864 ? _4800 : _4785;
    assign _4802 = _1746 & _4801;
    assign _4803 = ~ _4802;
    assign _4769 = g_left_0 == _3512;
    assign _4767 = g_left_0 == _1322;
    assign _4770 = _3565 ? _4769 : _4767;
    assign _4762 = g_cnt_0 + _5096;
    assign _4763 = _4762 == _1765;
    assign _4760 = g_cnt_0 == _1765;
    assign _4764 = _1767 ? _4763 : _4760;
    assign _4758 = ~ _2111;
    assign _4759 = _1743 & _4758;
    assign _4765 = _4759 & _4764;
    assign _4771 = _4765 & _4770;
    assign _4804 = _4771 & _4803;
    assign _4806 = _4804 ? _2513 : _4757;
    assign _4808 = _2111 ? _3137 : _4806;
    assign _4754 = _1808 ? _4752 : _2513;
    assign _4748 = _1672 & _1670;
    assign _4750 = _4748 ? _1340 : g_mode_0;
    assign _4752 = _1789 ? _1340 : _4750;
    assign _4755 = _1800 ? _4754 : _4752;
    assign _3868 = _1808 ? _3867 : _3635;
    assign _3869 = _1800 ? _3868 : _3635;
    assign _173 = _3869;
    always @(posedge _389) begin
        if (_387)
            _3635 <= _1191;
        else
            _3635 <= _173;
    end
    assign _3881 = ~ _3867;
    assign _3879 = ~ f_lane0_out;
    assign _3880 = _3867 ? f_lane0_out : _3879;
    always @* begin
        case (_354)
        0:
            _3882 <= _3867;
        1:
            _3882 <= _3880;
        2:
            _3882 <= _3881;
        default:
            _3882 <= _3867;
        endcase
    end
    assign _3883 = _1808 ? _3882 : _2361;
    assign _3884 = _1800 ? _3883 : f_lane0_out;
    assign _3876 = ~ _1799;
    assign _3873 = _354 == _1340;
    assign _3870 = ~ _360;
    assign _3871 = _1650 & _3870;
    assign _3874 = _3871 & _3873;
    assign _3875 = _3874 & _1742;
    assign _3877 = _3875 & _3876;
    assign _3885 = _3877 ? _3635 : _3884;
    assign _3887 = _2095 ? _2361 : _3885;
    assign _3889 = _1784 ? _2361 : _3887;
    assign _3891 = _2080 ? _2361 : _3889;
    assign _3893 = _2078 ? _2361 : _3891;
    assign _174 = _3893;
    always @(posedge _389) begin
        if (_387)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _174;
    end
    assign _2093 = _1663 == f_lane0_out;
    assign _2094 = ~ _2093;
    assign _1720 = _1705 == _1298;
    assign _1717 = _1716 == _1705;
    assign _1710 = _1681 == _1705;
    assign _1708 = ~ _1672;
    assign _1699 = _345[15:2];
    assign _1700 = { _3137,
                     _1699 };
    assign _1696 = _345[15:1];
    assign _1697 = { _1191,
                     _1696 };
    assign _1701 = _1697 + _1700;
    assign _1693 = _345[15:1];
    assign _1694 = { _1191,
                     _1693 };
    assign _1691 = _360 & _1674;
    assign _1702 = _1691 ? _1701 : _1694;
    always @(posedge _389) begin
        if (_387)
            _1705 <= _1298;
        else
            _1705 <= _1702;
    end
    assign _1706 = _1681 < _1705;
    assign _1683 = _345[15:2];
    assign _1684 = { _3137,
                     _1683 };
    always @(posedge _389) begin
        if (_387)
            _1687 <= _1298;
        else
            _1687 <= _1684;
    end
    assign _4732 = ~ _1672;
    assign _4733 = _1707 & _4732;
    assign _4734 = _4733 ? _1716 : _1681;
    assign _4736 = _1677 ? _1298 : _4734;
    assign _4738 = _4736 + _5096;
    assign _3924 = _3918 == _1258;
    assign _3920 = { gnd,
                     _1716 };
    assign _3921 = _3920 == _3918;
    assign _3914 = { gnd,
                     _345 };
    always @(posedge _389) begin
        if (_387)
            _3917 <= _1258;
        else
            _3917 <= _3914;
    end
    assign _3909 = 17'b00000000000000001;
    assign _3908 = { gnd,
                     _345 };
    assign _3910 = _3908 - _3909;
    always @(posedge _389) begin
        if (_387)
            _3913 <= _1258;
        else
            _3913 <= _3910;
    end
    assign _176 = host_lane0_div_frac;
    assign _3928 = { gnd,
                     _176 };
    assign _3930 = _3929[7:0];
    assign _3931 = _3926 ? _3930 : _3902;
    assign _3932 = _3899 ? _3931 : _3902;
    assign _3934 = _2080 ? _1348 : _3932;
    assign _177 = _3934;
    always @(posedge _389) begin
        if (_387)
            _3902 <= _1348;
        else
            _3902 <= _177;
    end
    assign _3927 = { gnd,
                     _3902 };
    assign _3929 = _3927 + _3928;
    assign _3935 = _3929[8:8];
    assign _3936 = _3926 ? _3935 : _3907;
    assign _3937 = _3899 ? _3936 : _3907;
    assign _3939 = _2080 ? _1191 : _3937;
    assign _178 = _3939;
    always @(posedge _389) begin
        if (_387)
            _3907 <= _1191;
        else
            _3907 <= _178;
    end
    assign _3918 = _3907 ? _3917 : _3913;
    assign _3904 = { gnd,
                     _1681 };
    assign _3919 = _3904 == _3918;
    assign _3922 = _1709 ? _3921 : _3919;
    assign _3925 = _1677 ? _3924 : _3922;
    assign _3903 = ~ _356;
    assign _3926 = _3903 & _3925;
    assign _4740 = _3926 ? _1298 : _4738;
    assign _3898 = ~ _356;
    assign _4730 = ~ _1850;
    assign _4723 = _1984 ? _2361 : _1979;
    assign _2334 = ~ _2333;
    assign _2327 = g_bitpos_0 == _1199;
    assign _180 = host_lane0_stuff_len;
    assign _4712 = g_run_0 + _2112;
    assign _4713 = _1864 ? _4712 : _1199;
    assign _4708 = g_run_0 + _2112;
    assign _4704 = _1864 == g_last_0;
    assign _4702 = g_run_0 == _1199;
    assign _4703 = ~ _4702;
    assign _4705 = _4703 & _4704;
    assign _4709 = _4705 ? _4708 : _2112;
    assign _4700 = _339 == _1340;
    assign _4714 = _4700 ? _4713 : _4709;
    assign _4715 = _2111 ? _4698 : _4714;
    assign _4694 = g_run_0 + _2112;
    assign _4695 = _3867 ? _4694 : _1199;
    assign _4690 = g_run_0 + _2112;
    assign _4686 = _3867 == g_last_0;
    assign _4684 = g_run_0 == _1199;
    assign _4685 = ~ _4684;
    assign _4687 = _4685 & _4686;
    assign _4691 = _4687 ? _4690 : _2112;
    assign _4682 = _339 == _1340;
    assign _4696 = _4682 ? _4695 : _4691;
    assign _3955 = _3954 ? _3952 : g_lim;
    assign _3956 = g_len_cap ? _3955 : g_lim;
    assign _181 = _3956;
    always @(posedge _389) begin
        if (_387)
            g_lim <= _1348;
        else
            g_lim <= _181;
    end
    assign _1764 = { _1348,
                     g_lim };
    assign _183 = host_lane0_frame_bits;
    assign _3543 = g_sr[14:0];
    assign _3544 = { _3543,
                     _1864 };
    assign _3957 = _1752 ? _3544 : g_sr;
    assign _3958 = _2111 ? g_sr : _3957;
    assign _3959 = _1743 ? _3958 : g_sr;
    assign _3961 = _2080 ? _1298 : _3959;
    assign _184 = _3961;
    always @(posedge _389) begin
        if (_387)
            g_sr <= _1298;
        else
            g_sr <= _184;
    end
    assign _3947 = g_sr[3:0];
    assign _186 = host_lane0_len_max;
    assign _3948 = _186 < _3947;
    assign _3949 = _3948 ? _186 : _3947;
    assign _3951 = { _1191,
                     _3949,
                     _1199 };
    assign _188 = host_lane0_skip;
    assign _3945 = { _3137,
                     _188 };
    assign _3952 = _3945 + _3951;
    assign _3953 = { _1348,
                     _3952 };
    assign _3954 = _3953 < _183;
    assign _3982 = _3954 ? _2361 : g_len_known;
    assign _3968 = g_cnt_0[5:0];
    assign _3969 = _3968 == _325;
    assign _3964 = g_cnt_0[15:6];
    assign _3966 = _3964 == _1203;
    assign _3962 = ~ _327;
    assign _190 = host_lane0_len_en;
    assign _3963 = _190 & _3962;
    assign _3967 = _3963 & _3966;
    assign _3970 = _3967 & _3969;
    assign _3972 = _3970 ? _2361 : g_len_cap;
    assign _3973 = _1767 ? _3972 : g_len_cap;
    assign _3974 = _1752 ? _3973 : g_len_cap;
    assign _3975 = _2111 ? g_len_cap : _3974;
    assign _3976 = _1743 ? _3975 : g_len_cap;
    assign _3978 = g_len_cap ? _1191 : _3976;
    assign _3980 = _2080 ? _1191 : _3978;
    assign _191 = _3980;
    always @(posedge _389) begin
        if (_387)
            g_len_cap <= _1191;
        else
            g_len_cap <= _191;
    end
    assign _3983 = g_len_cap ? _3982 : g_len_known;
    assign _3985 = _2080 ? _1191 : _3983;
    assign _192 = _3985;
    always @(posedge _389) begin
        if (_387)
            g_len_known <= _1191;
        else
            g_len_known <= _192;
    end
    assign _1765 = g_len_known ? _1764 : _183;
    assign _4674 = g_cnt_0 + _5096;
    assign _4675 = _1767 ? _4674 : _4672;
    assign _4676 = _1752 ? _4675 : _4672;
    assign _4657 = _2111 ? _4656 : _1864;
    assign _3864 = _3856[7:7];
    assign _3863 = _3856[6:6];
    assign _3862 = _3856[5:5];
    assign _3861 = _3856[4:4];
    assign _3860 = _3856[3:3];
    assign _3859 = _3856[2:2];
    assign _3858 = _3856[1:1];
    assign _3854 = _3846[7:7];
    assign _3853 = _3846[6:6];
    assign _3852 = _3846[5:5];
    assign _3851 = _3846[4:4];
    assign _3850 = _3846[3:3];
    assign _3849 = _3846[2:2];
    assign _3848 = _3846[1:1];
    assign _3989 = _1984 ? _2074 : _3988;
    assign _193 = _3989;
    always @(posedge _389) begin
        if (_387)
            _3988 <= _1348;
        else
            _3988 <= _193;
    end
    assign _194 = _3988;
    assign _3839 = _3651 == _3129;
    assign _3840 = _3648 & _3839;
    always @(posedge _389) begin
        if (_387)
            _3841 <= _1348;
        else
            if (_3840)
                _3841 <= _3641;
    end
    assign _3833 = _3651 == _3123;
    assign _3834 = _3648 & _3833;
    always @(posedge _389) begin
        if (_387)
            _3835 <= _1348;
        else
            if (_3834)
                _3835 <= _3641;
    end
    assign _3827 = _3651 == _3117;
    assign _3828 = _3648 & _3827;
    always @(posedge _389) begin
        if (_387)
            _3829 <= _1348;
        else
            if (_3828)
                _3829 <= _3641;
    end
    assign _3821 = _3651 == _3111;
    assign _3822 = _3648 & _3821;
    always @(posedge _389) begin
        if (_387)
            _3823 <= _1348;
        else
            if (_3822)
                _3823 <= _3641;
    end
    assign _3815 = _3651 == _3105;
    assign _3816 = _3648 & _3815;
    always @(posedge _389) begin
        if (_387)
            _3817 <= _1348;
        else
            if (_3816)
                _3817 <= _3641;
    end
    assign _3809 = _3651 == _3099;
    assign _3810 = _3648 & _3809;
    always @(posedge _389) begin
        if (_387)
            _3811 <= _1348;
        else
            if (_3810)
                _3811 <= _3641;
    end
    assign _3803 = _3651 == _3093;
    assign _3804 = _3648 & _3803;
    always @(posedge _389) begin
        if (_387)
            _3805 <= _1348;
        else
            if (_3804)
                _3805 <= _3641;
    end
    assign _3797 = _3651 == _3087;
    assign _3798 = _3648 & _3797;
    always @(posedge _389) begin
        if (_387)
            _3799 <= _1348;
        else
            if (_3798)
                _3799 <= _3641;
    end
    assign _3791 = _3651 == _3081;
    assign _3792 = _3648 & _3791;
    always @(posedge _389) begin
        if (_387)
            _3793 <= _1348;
        else
            if (_3792)
                _3793 <= _3641;
    end
    assign _3785 = _3651 == _3075;
    assign _3786 = _3648 & _3785;
    always @(posedge _389) begin
        if (_387)
            _3787 <= _1348;
        else
            if (_3786)
                _3787 <= _3641;
    end
    assign _3779 = _3651 == _3069;
    assign _3780 = _3648 & _3779;
    always @(posedge _389) begin
        if (_387)
            _3781 <= _1348;
        else
            if (_3780)
                _3781 <= _3641;
    end
    assign _3773 = _3651 == _3063;
    assign _3774 = _3648 & _3773;
    always @(posedge _389) begin
        if (_387)
            _3775 <= _1348;
        else
            if (_3774)
                _3775 <= _3641;
    end
    assign _3767 = _3651 == _3057;
    assign _3768 = _3648 & _3767;
    always @(posedge _389) begin
        if (_387)
            _3769 <= _1348;
        else
            if (_3768)
                _3769 <= _3641;
    end
    assign _3761 = _3651 == _3051;
    assign _3762 = _3648 & _3761;
    always @(posedge _389) begin
        if (_387)
            _3763 <= _1348;
        else
            if (_3762)
                _3763 <= _3641;
    end
    assign _3755 = _3651 == _3045;
    assign _3756 = _3648 & _3755;
    always @(posedge _389) begin
        if (_387)
            _3757 <= _1348;
        else
            if (_3756)
                _3757 <= _3641;
    end
    assign _3749 = _3651 == _3039;
    assign _3750 = _3648 & _3749;
    always @(posedge _389) begin
        if (_387)
            _3751 <= _1348;
        else
            if (_3750)
                _3751 <= _3641;
    end
    assign _3743 = _3651 == _3033;
    assign _3744 = _3648 & _3743;
    always @(posedge _389) begin
        if (_387)
            _3745 <= _1348;
        else
            if (_3744)
                _3745 <= _3641;
    end
    assign _3737 = _3651 == _3027;
    assign _3738 = _3648 & _3737;
    always @(posedge _389) begin
        if (_387)
            _3739 <= _1348;
        else
            if (_3738)
                _3739 <= _3641;
    end
    assign _3731 = _3651 == _3021;
    assign _3732 = _3648 & _3731;
    always @(posedge _389) begin
        if (_387)
            _3733 <= _1348;
        else
            if (_3732)
                _3733 <= _3641;
    end
    assign _3725 = _3651 == _3015;
    assign _3726 = _3648 & _3725;
    always @(posedge _389) begin
        if (_387)
            _3727 <= _1348;
        else
            if (_3726)
                _3727 <= _3641;
    end
    assign _3719 = _3651 == _3009;
    assign _3720 = _3648 & _3719;
    always @(posedge _389) begin
        if (_387)
            _3721 <= _1348;
        else
            if (_3720)
                _3721 <= _3641;
    end
    assign _3713 = _3651 == _3003;
    assign _3714 = _3648 & _3713;
    always @(posedge _389) begin
        if (_387)
            _3715 <= _1348;
        else
            if (_3714)
                _3715 <= _3641;
    end
    assign _3707 = _3651 == _2997;
    assign _3708 = _3648 & _3707;
    always @(posedge _389) begin
        if (_387)
            _3709 <= _1348;
        else
            if (_3708)
                _3709 <= _3641;
    end
    assign _3701 = _3651 == _2991;
    assign _3702 = _3648 & _3701;
    always @(posedge _389) begin
        if (_387)
            _3703 <= _1348;
        else
            if (_3702)
                _3703 <= _3641;
    end
    assign _3695 = _3651 == _2985;
    assign _3696 = _3648 & _3695;
    always @(posedge _389) begin
        if (_387)
            _3697 <= _1348;
        else
            if (_3696)
                _3697 <= _3641;
    end
    assign _3689 = _3651 == _2979;
    assign _3690 = _3648 & _3689;
    always @(posedge _389) begin
        if (_387)
            _3691 <= _1348;
        else
            if (_3690)
                _3691 <= _3641;
    end
    assign _3683 = _3651 == _2973;
    assign _3684 = _3648 & _3683;
    always @(posedge _389) begin
        if (_387)
            _3685 <= _1348;
        else
            if (_3684)
                _3685 <= _3641;
    end
    assign _3677 = _3651 == _2967;
    assign _3678 = _3648 & _3677;
    always @(posedge _389) begin
        if (_387)
            _3679 <= _1348;
        else
            if (_3678)
                _3679 <= _3641;
    end
    assign _3671 = _3651 == _2961;
    assign _3672 = _3648 & _3671;
    always @(posedge _389) begin
        if (_387)
            _3673 <= _1348;
        else
            if (_3672)
                _3673 <= _3641;
    end
    assign _3665 = _3651 == _2955;
    assign _3666 = _3648 & _3665;
    always @(posedge _389) begin
        if (_387)
            _3667 <= _1348;
        else
            if (_3666)
                _3667 <= _3641;
    end
    assign _3659 = _3651 == _2526;
    assign _3660 = _3648 & _3659;
    always @(posedge _389) begin
        if (_387)
            _3661 <= _1348;
        else
            if (_3660)
                _3661 <= _3641;
    end
    assign _3991 = _3651 + _2526;
    assign _3992 = _3648 ? _3991 : _3651;
    assign _195 = _3992;
    always @(posedge _389) begin
        if (_387)
            _3651 <= _2524;
        else
            _3651 <= _195;
    end
    assign _3653 = _3651 == _2524;
    assign _3654 = _3648 & _3653;
    assign f_pkt_pd0 = _1782 ? _1868 : g_byte_0;
    assign _4000 = _3999 ? f_pkt_pd1 : _3997;
    assign _3998 = _3994 ? f_pkt_pd1 : _3997;
    assign _4001 = _2206 ? _4000 : _3998;
    assign _196 = _4001;
    always @(posedge _389) begin
        if (_387)
            _3997 <= _1348;
        else
            _3997 <= _196;
    end
    assign f_pkt_pd1 = _1544 ? _1646 : g_byte;
    assign _4042 = _2199 ? _3997 : f_pkt_pd1;
    assign _4009 = _4008 ? _720 : _4006;
    assign _4007 = _4003 ? _720 : _4006;
    assign _4010 = _2262 ? _4009 : _4007;
    assign _197 = _4010;
    always @(posedge _389) begin
        if (_387)
            _4006 <= _1348;
        else
            _4006 <= _197;
    end
    assign _4027 = _720[6:0];
    assign _4028 = { _4027,
                     _4024 };
    assign _4025 = _720[7:1];
    assign _4023 = _434[7:7];
    assign _4022 = _434[6:6];
    assign _4021 = _434[5:5];
    assign _4020 = _434[4:4];
    assign _4019 = _434[3:3];
    assign _4018 = _434[2:2];
    assign _4017 = _434[1:1];
    assign _4016 = _434[0:0];
    assign _4014 = _836[102:100];
    assign _4013 = _830[102:100];
    assign _4012 = _824[102:100];
    assign _4011 = _427[102:100];
    always @* begin
        case (f_winner)
        0:
            _4015 <= _4011;
        1:
            _4015 <= _4012;
        2:
            _4015 <= _4013;
        default:
            _4015 <= _4014;
        endcase
    end
    always @* begin
        case (_4015)
        0:
            _4024 <= _4016;
        1:
            _4024 <= _4017;
        2:
            _4024 <= _4018;
        3:
            _4024 <= _4019;
        4:
            _4024 <= _4020;
        5:
            _4024 <= _4021;
        6:
            _4024 <= _4022;
        default:
            _4024 <= _4023;
        endcase
    end
    assign _4026 = { _4024,
                     _4025 };
    always @* begin
        case (_2249)
        0:
            _4029 <= _720;
        1:
            _4029 <= _4026;
        2:
            _4029 <= _4028;
        default:
            _4029 <= _720;
        endcase
    end
    assign _4030 = _2242 ? _4029 : _720;
    assign _198 = _4030;
    always @(posedge _389) begin
        if (_387)
            _720 <= _1348;
        else
            _720 <= _198;
    end
    assign _4008 = _2238 & f_eng_push;
    assign _4034 = _4008 ? _2238 : _1191;
    assign _4002 = ~ _2238;
    assign _4003 = _4002 & f_eng_push;
    assign _4032 = _4003 ? _2361 : _2238;
    assign _2246 = _836[97:96];
    assign _2245 = _830[97:96];
    assign _2244 = _824[97:96];
    assign _2243 = _427[97:96];
    always @* begin
        case (f_winner)
        0:
            _2247 <= _2243;
        1:
            _2247 <= _2244;
        2:
            _2247 <= _2245;
        default:
            _2247 <= _2246;
        endcase
    end
    assign _2249 = _2241 ? _3137 : _2247;
    assign _2251 = _2249 == _2513;
    assign _2252 = _2242 & _2251;
    always @(posedge _389) begin
        if (_387)
            f_eng_push <= _1191;
        else
            f_eng_push <= _2252;
    end
    assign _2261 = _2238 | f_eng_push;
    assign _2258 = _2199 | _2202;
    assign _2259 = ~ _2258;
    assign _2257 = ~ _2167;
    assign _2260 = _2257 & _2259;
    assign _2262 = _2260 & _2261;
    assign _4035 = _2262 ? _4034 : _4032;
    assign _199 = _4035;
    always @(posedge _389) begin
        if (_387)
            _2238 <= _1191;
        else
            _2238 <= _199;
    end
    assign _4041 = _2238 ? _4006 : _720;
    assign _3999 = _2199 & _2202;
    assign _4039 = _3999 ? _2199 : _1191;
    assign _2200 = _302 & _311;
    assign _2201 = ~ _2200;
    assign _2202 = _1588 & _2201;
    assign _3993 = ~ _2199;
    assign _3994 = _3993 & _2202;
    assign _4037 = _3994 ? _2361 : _2199;
    assign _4040 = _2206 ? _4039 : _4037;
    assign _200 = _4040;
    always @(posedge _389) begin
        if (_387)
            _2199 <= _1191;
        else
            _2199 <= _200;
    end
    assign _2205 = _2199 | _2202;
    assign _2204 = ~ _2167;
    assign _2206 = _2204 & _2205;
    assign _4043 = _2206 ? _4042 : _4041;
    assign _4044 = _2167 ? f_pkt_pd0 : _4043;
    assign _201 = _4044;
    assign _202 = _201;
    assign _204 = host_tx_data;
    assign _3641 = _365 ? _202 : _204;
    always @(posedge _389) begin
        if (_387)
            _3655 <= _1348;
        else
            if (_3654)
                _3655 <= _3641;
    end
    assign _4567 = _3640 + _2526;
    assign _4564 = ~ _723;
    assign _2352 = ~ _311;
    assign _2353 = _302 & _2352;
    assign _2354 = ~ _2353;
    assign _2350 = ~ _2349;
    assign _1553 = ~ _311;
    assign _4553 = ~ _309;
    assign _4554 = _311 & _4553;
    assign _4555 = _4554 | _1549;
    assign _4558 = _4555 ? _1339 : _1340;
    assign _4546 = ~ _1570;
    assign _4547 = _1562 & _4546;
    assign _4548 = _751 | _4547;
    assign _4549 = _4548 | _4538;
    assign _4551 = _4549 ? _1340 : _4545;
    assign _4532 = g_run + _2112;
    assign _4529 = g_run + _2112;
    assign _4525 = vdd == g_last;
    assign _4523 = g_run == _1199;
    assign _4524 = ~ _4523;
    assign _4526 = _4524 & _4525;
    assign _4530 = _4526 ? _4529 : _2112;
    assign _4521 = _279 == _1340;
    assign _4533 = _4521 ? _4532 : _4530;
    assign _4534 = _4533 == _220;
    assign _4515 = g_run + _2112;
    assign _4511 = gnd == g_last;
    assign _4509 = g_run == _1199;
    assign _4510 = ~ _4509;
    assign _4512 = _4510 & _4511;
    assign _4516 = _4512 ? _4515 : _2112;
    assign _4507 = _279 == _1340;
    assign _4518 = _4507 ? _1199 : _4516;
    assign _4519 = _4518 == _220;
    assign _4535 = _1642 ? _4534 : _4519;
    assign _4536 = _1508 & _4535;
    assign _4537 = ~ _4536;
    assign _4503 = g_left == _3512;
    assign _4501 = g_left == _1322;
    assign _4504 = _3489 ? _4503 : _4501;
    assign _4496 = g_cnt + _5096;
    assign _4497 = _4496 == _1527;
    assign _4494 = g_cnt == _1527;
    assign _4498 = _1529 ? _4497 : _4494;
    assign _4492 = ~ _2154;
    assign _4493 = _1505 & _4492;
    assign _4499 = _4493 & _4498;
    assign _4505 = _4499 & _4504;
    assign _4538 = _4505 & _4537;
    assign _4540 = _4538 ? _2513 : _4491;
    assign _4542 = _2154 ? _3137 : _4540;
    assign _4488 = _1570 ? _4486 : _2513;
    assign _4482 = _1434 & _1432;
    assign _4484 = _4482 ? _1340 : g_mode;
    assign _4486 = _1551 ? _1340 : _4484;
    assign _4489 = _1562 ? _4488 : _4486;
    assign _4075 = _1570 ? _4074 : _4047;
    assign _4076 = _1562 ? _4075 : _4047;
    assign _205 = _4076;
    always @(posedge _389) begin
        if (_387)
            _4047 <= _1191;
        else
            _4047 <= _205;
    end
    assign _4088 = ~ _4074;
    assign _4086 = ~ f_lane1_out;
    assign _4087 = _4074 ? f_lane1_out : _4086;
    always @* begin
        case (_305)
        0:
            _4089 <= _4074;
        1:
            _4089 <= _4087;
        2:
            _4089 <= _4088;
        default:
            _4089 <= _4074;
        endcase
    end
    assign _4090 = _1570 ? _4089 : _2361;
    assign _4091 = _1562 ? _4090 : f_lane1_out;
    assign _1558 = _1478 == _1298;
    assign _1556 = _1443 == _1298;
    assign _1559 = _1471 ? _1558 : _1556;
    assign _1560 = _1439 ? vdd : _1559;
    assign _1561 = _309 ? _1503 : _1560;
    assign _4083 = ~ _1561;
    assign _4080 = _305 == _1340;
    assign _4077 = ~ _311;
    assign _4078 = _1412 & _4077;
    assign _4081 = _4078 & _4080;
    assign _4082 = _4081 & _1504;
    assign _4084 = _4082 & _4083;
    assign _4092 = _4084 ? _4047 : _4091;
    assign _4094 = _2138 ? _2361 : _4092;
    assign _4096 = _1546 ? _2361 : _4094;
    assign _4098 = _2123 ? _2361 : _4096;
    assign _4100 = _2121 ? _2361 : _4098;
    assign _206 = _4100;
    always @(posedge _389) begin
        if (_387)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _206;
    end
    assign _2136 = _1425 == f_lane1_out;
    assign _2137 = ~ _2136;
    assign _2130 = _305 == _1340;
    assign _2131 = ~ _2130;
    assign _2127 = ~ _309;
    assign _208 = host_lane1_readback;
    assign _2124 = ~ _311;
    assign _2125 = _1412 & _2124;
    assign _2126 = _2125 & _208;
    assign _2128 = _2126 & _2127;
    assign _2132 = _2128 & _2131;
    assign _2133 = _2132 & _1504;
    assign _2138 = _2133 & _2137;
    assign _4491 = _2138 ? _3137 : _4489;
    assign _1501 = ~ _1495;
    assign _1502 = _1498 & _1501;
    always @(posedge _389) begin
        if (_387)
            _1498 <= _1191;
        else
            _1498 <= _1495;
    end
    assign _1499 = ~ _1498;
    assign _1491 = _431[7:7];
    assign _1490 = _431[6:6];
    assign _1489 = _431[5:5];
    assign _1488 = _431[4:4];
    assign _1487 = _431[3:3];
    assign _1486 = _431[2:2];
    assign _1485 = _431[1:1];
    assign _1484 = _431[0:0];
    assign _210 = host_lane1_clk_pin;
    always @* begin
        case (_210)
        0:
            _1492 <= _1484;
        1:
            _1492 <= _1485;
        2:
            _1492 <= _1486;
        3:
            _1492 <= _1487;
        4:
            _1492 <= _1488;
        5:
            _1492 <= _1489;
        6:
            _1492 <= _1490;
        default:
            _1492 <= _1491;
        endcase
    end
    always @(posedge _389) begin
        if (_387)
            _1495 <= _1191;
        else
            _1495 <= _1492;
    end
    assign _1500 = _1495 & _1499;
    assign _212 = host_lane1_clk_edge;
    assign _1503 = _212 ? _1502 : _1500;
    assign _1482 = _1467 == _1298;
    assign _1479 = _1478 == _1467;
    assign _1472 = _1443 == _1467;
    assign _1470 = ~ _1434;
    assign _1461 = _214[15:2];
    assign _1462 = { _3137,
                     _1461 };
    assign _1458 = _214[15:1];
    assign _1459 = { _1191,
                     _1458 };
    assign _1463 = _1459 + _1462;
    assign _1455 = _214[15:1];
    assign _1456 = { _1191,
                     _1455 };
    assign _1453 = _311 & _1436;
    assign _1464 = _1453 ? _1463 : _1456;
    always @(posedge _389) begin
        if (_387)
            _1467 <= _1298;
        else
            _1467 <= _1464;
    end
    assign _1468 = _1443 < _1467;
    assign _1445 = _214[15:2];
    assign _1446 = { _3137,
                     _1445 };
    always @(posedge _389) begin
        if (_387)
            _1449 <= _1298;
        else
            _1449 <= _1446;
    end
    assign _4470 = ~ _1434;
    assign _4471 = _1469 & _4470;
    assign _4472 = _4471 ? _1478 : _1443;
    assign _4474 = _1439 ? _1298 : _4472;
    assign _4476 = _4474 + _5096;
    assign _4131 = _4125 == _1258;
    assign _1474 = _214[15:1];
    assign _1475 = { _1191,
                     _1474 };
    always @(posedge _389) begin
        if (_387)
            _1478 <= _1298;
        else
            _1478 <= _1475;
    end
    assign _4127 = { gnd,
                     _1478 };
    assign _4128 = _4127 == _4125;
    assign _4121 = { gnd,
                     _214 };
    always @(posedge _389) begin
        if (_387)
            _4124 <= _1258;
        else
            _4124 <= _4121;
    end
    assign _214 = host_lane1_div_int;
    assign _4115 = { gnd,
                     _214 };
    assign _4117 = _4115 - _3909;
    always @(posedge _389) begin
        if (_387)
            _4120 <= _1258;
        else
            _4120 <= _4117;
    end
    assign _216 = host_lane1_div_frac;
    assign _4135 = { gnd,
                     _216 };
    assign _4137 = _4136[7:0];
    assign _4138 = _4133 ? _4137 : _4109;
    assign _4139 = _4106 ? _4138 : _4109;
    assign _4141 = _2123 ? _1348 : _4139;
    assign _217 = _4141;
    always @(posedge _389) begin
        if (_387)
            _4109 <= _1348;
        else
            _4109 <= _217;
    end
    assign _4134 = { gnd,
                     _4109 };
    assign _4136 = _4134 + _4135;
    assign _4142 = _4136[8:8];
    assign _4143 = _4133 ? _4142 : _4114;
    assign _4144 = _4106 ? _4143 : _4114;
    assign _4146 = _2123 ? _1191 : _4144;
    assign _218 = _4146;
    always @(posedge _389) begin
        if (_387)
            _4114 <= _1191;
        else
            _4114 <= _218;
    end
    assign _4125 = _4114 ? _4124 : _4120;
    assign _4111 = { gnd,
                     _1443 };
    assign _4126 = _4111 == _4125;
    assign _4129 = _1471 ? _4128 : _4126;
    assign _4132 = _1439 ? _4131 : _4129;
    assign _4110 = ~ _309;
    assign _4133 = _4110 & _4132;
    assign _4478 = _4133 ? _1298 : _4476;
    assign _4105 = ~ _309;
    assign _4468 = ~ _1628;
    assign _2016 = f_pkt_tx_req1 | _2015;
    assign _1992 = f_pkt_tx_req0 | _1989;
    assign _1993 = ~ _1992;
    assign _4448 = f_pkt_gh & _4199;
    assign _4395 = f_pkt_wr1 ? _1191 : f_pkt_wv1;
    assign _1612 = _1610 == _1339;
    assign f_pkt_wr1 = f_rmw_go & _1612;
    assign _1594 = ~ f_pkt_wv1;
    assign _1614 = _1594 | f_pkt_wr1;
    assign _1589 = _302 & _311;
    assign _1583 = ~ _1544;
    assign _1577 = g_bitpos + _2112;
    assign _1572 = ~ _1513;
    assign g_tx_bit_0 = _1562 & _1570;
    assign _1573 = g_tx_bit_0 & _1572;
    assign _1574 = _1573 & g_data_left;
    assign _1575 = _1538 | _1574;
    assign _1578 = _1575 ? _1577 : g_bitpos;
    assign _1580 = _1578 == _1199;
    assign _1581 = ~ _1580;
    assign _1547 = _1546 & _311;
    assign _1582 = _1547 & _1581;
    assign _1584 = _1582 & _1583;
    always @(posedge _389) begin
        if (_387)
            _1587 <= _1191;
        else
            _1587 <= _1584;
    end
    assign _1543 = g_bitpos == _2404;
    assign _1534 = g_cnt[5:0];
    assign _1535 = _1534 < _228;
    assign _1536 = ~ _1535;
    assign _1530 = g_cnt[15:6];
    assign _1532 = _1530 == _1203;
    assign _1533 = ~ _1532;
    assign _1537 = _1533 | _1536;
    assign _220 = host_lane1_stuff_len;
    assign _4387 = g_run + _2112;
    assign _4388 = _1642 ? _4387 : _1199;
    assign _4383 = g_run + _2112;
    assign _4379 = _1642 == g_last;
    assign _4377 = g_run == _1199;
    assign _4378 = ~ _4377;
    assign _4380 = _4378 & _4379;
    assign _4384 = _4380 ? _4383 : _2112;
    assign _4375 = _279 == _1340;
    assign _4389 = _4375 ? _4388 : _4384;
    assign _4390 = _2154 ? _4373 : _4389;
    assign _4369 = g_run + _2112;
    assign _4370 = _4074 ? _4369 : _1199;
    assign _4365 = g_run + _2112;
    assign _4361 = _4074 == g_last;
    assign _4359 = g_run == _1199;
    assign _4360 = ~ _4359;
    assign _4362 = _4360 & _4361;
    assign _4366 = _4362 ? _4365 : _2112;
    assign _4357 = _279 == _1340;
    assign _4371 = _4357 ? _4370 : _4366;
    assign _4162 = _4161 ? _4159 : g_lim_0;
    assign _4163 = g_len_cap_0 ? _4162 : g_lim_0;
    assign _221 = _4163;
    always @(posedge _389) begin
        if (_387)
            g_lim_0 <= _1348;
        else
            g_lim_0 <= _221;
    end
    assign _1526 = { _1348,
                     g_lim_0 };
    assign _223 = host_lane1_frame_bits;
    assign _3467 = g_sr_0[14:0];
    assign _3468 = { _3467,
                     _1642 };
    assign _4164 = _1514 ? _3468 : g_sr_0;
    assign _4165 = _2154 ? g_sr_0 : _4164;
    assign _4166 = _1505 ? _4165 : g_sr_0;
    assign _4168 = _2123 ? _1298 : _4166;
    assign _224 = _4168;
    always @(posedge _389) begin
        if (_387)
            g_sr_0 <= _1298;
        else
            g_sr_0 <= _224;
    end
    assign _4154 = g_sr_0[3:0];
    assign _226 = host_lane1_len_max;
    assign _4155 = _226 < _4154;
    assign _4156 = _4155 ? _226 : _4154;
    assign _4158 = { _1191,
                     _4156,
                     _1199 };
    assign _228 = host_lane1_skip;
    assign _4152 = { _3137,
                     _228 };
    assign _4159 = _4152 + _4158;
    assign _4160 = { _1348,
                     _4159 };
    assign _4161 = _4160 < _223;
    assign _4189 = _4161 ? _2361 : g_len_known_0;
    assign _4175 = g_cnt[5:0];
    assign _4176 = _4175 == _265;
    assign _4171 = g_cnt[15:6];
    assign _4173 = _4171 == _1203;
    assign _4169 = ~ _267;
    assign _230 = host_lane1_len_en;
    assign _4170 = _230 & _4169;
    assign _4174 = _4170 & _4173;
    assign _4177 = _4174 & _4176;
    assign _4179 = _4177 ? _2361 : g_len_cap_0;
    assign _4180 = _1529 ? _4179 : g_len_cap_0;
    assign _4181 = _1514 ? _4180 : g_len_cap_0;
    assign _4182 = _2154 ? g_len_cap_0 : _4181;
    assign _4183 = _1505 ? _4182 : g_len_cap_0;
    assign _4185 = g_len_cap_0 ? _1191 : _4183;
    assign _4187 = _2123 ? _1191 : _4185;
    assign _231 = _4187;
    always @(posedge _389) begin
        if (_387)
            g_len_cap_0 <= _1191;
        else
            g_len_cap_0 <= _231;
    end
    assign _4190 = g_len_cap_0 ? _4189 : g_len_known_0;
    assign _4192 = _2123 ? _1191 : _4190;
    assign _232 = _4192;
    always @(posedge _389) begin
        if (_387)
            g_len_known_0 <= _1191;
        else
            g_len_known_0 <= _232;
    end
    assign _1527 = g_len_known_0 ? _1526 : _223;
    assign _4349 = g_cnt + _5096;
    assign _4350 = _1529 ? _4349 : _4347;
    assign _4351 = _1514 ? _4350 : _4347;
    assign _4332 = _2154 ? _4331 : _1642;
    assign _4071 = _4063[7:7];
    assign _4070 = _4063[6:6];
    assign _4069 = _4063[5:5];
    assign _4068 = _4063[4:4];
    assign _4067 = _4063[3:3];
    assign _4066 = _4063[2:2];
    assign _4065 = _4063[1:1];
    assign _4061 = _4053[7:7];
    assign _4060 = _4053[6:6];
    assign _4059 = _4053[5:5];
    assign _4058 = _4053[4:4];
    assign _4057 = _4053[3:3];
    assign _4056 = _4053[2:2];
    assign _4055 = _4053[1:1];
    assign _2073 = _381[127:120];
    assign _2072 = _381[119:112];
    assign _2071 = _381[111:104];
    assign _2070 = _381[103:96];
    assign _2069 = _381[95:88];
    assign _2068 = _381[87:80];
    assign _2067 = _381[79:72];
    assign _2066 = _381[71:64];
    assign _2065 = _381[63:56];
    assign _2064 = _381[55:48];
    assign _2063 = _381[47:40];
    assign _2062 = _381[39:32];
    assign _2061 = _381[31:24];
    assign _2060 = _381[23:16];
    assign _2059 = _381[15:8];
    assign _2058 = _381[7:0];
    always @* begin
        case (_1610)
        0:
            _1880 <= f_pkt_wa0;
        1:
            _1880 <= f_pkt_wa1;
        2:
            _1880 <= _1879;
        default:
            _1880 <= _1879;
        endcase
    end
    assign _2034 = f_pkt_addr0[11:0];
    assign _4193 = f_pkt_addr0[11:0];
    assign _4194 = f_pkt_acc0 ? _4193 : f_pkt_wa0;
    assign _233 = _4194;
    always @(posedge _389) begin
        if (_387)
            f_pkt_wa0 <= _1355;
        else
            f_pkt_wa0 <= _233;
    end
    assign _2035 = f_pkt_tx_req0 ? _2034 : f_pkt_wa0;
    assign _2031 = f_pkt_addr1[11:0];
    assign _4195 = f_pkt_addr1[11:0];
    assign _4196 = f_pkt_acc1 ? _4195 : f_pkt_wa1;
    assign _234 = _4196;
    always @(posedge _389) begin
        if (_387)
            f_pkt_wa1 <= _1355;
        else
            f_pkt_wa1 <= _234;
    end
    assign _2032 = f_pkt_tx_req1 ? _2031 : f_pkt_wa1;
    assign _1405 = ~ f_sweeping;
    assign _236 = host_pkt_addr;
    assign _1393 = { gnd,
                     _236 };
    assign _1399 = _1393 < _1398;
    assign _1400 = _239 & _1399;
    assign _4200 = ~ _4199;
    assign _4201 = f_pkt_gh & _4200;
    assign _237 = _4201;
    always @(posedge _389) begin
        if (_387)
            _2051 <= _1191;
        else
            _2051 <= _237;
    end
    assign _4228 = _1610 == _1340;
    assign _4229 = f_rmw_go & _4228;
    assign _239 = host_pkt_we;
    assign _4202 = _1406 ? _239 : _4199;
    assign _240 = _4202;
    always @(posedge _389) begin
        if (_387)
            _4199 <= _1191;
        else
            _4199 <= _240;
    end
    assign _4225 = ~ _4199;
    assign _1626 = f_pkt_addr1 < _1398;
    assign _1627 = ~ _1626;
    assign _1621 = { gnd,
                     _1618 };
    assign _242 = host_pkt1_start;
    assign _1620 = { gnd,
                     _242 };
    assign f_pkt_addr1 = _1620 + _1621;
    assign _1623 = f_pkt_addr1[12:12];
    assign _1624 = ~ _1623;
    assign _244 = host_pkt1_len;
    assign _4209 = 12'b000000000001;
    assign _4210 = _1618 + _4209;
    assign _4207 = _1618 + _4209;
    assign _4205 = f_pkt_g1 & f_pkt_tx_req1;
    assign _4208 = _4205 ? _4207 : _1618;
    assign _4211 = f_pkt_acc1 ? _4210 : _4208;
    assign _4213 = _4204 ? _1355 : _4211;
    assign _245 = _4213;
    always @(posedge _389) begin
        if (_387)
            _1618 <= _1355;
        else
            _1618 <= _245;
    end
    assign _1619 = _1618 < _244;
    assign _1625 = _1619 & _1624;
    assign _1628 = _1625 & _1627;
    assign _2011 = ~ _2010;
    assign _2006 = ~ _2005;
    assign _2001 = _1434 | _1412;
    assign _4221 = _4204 ? _2361 : _1999;
    assign _4223 = _4219 ? _1191 : _4221;
    assign _246 = _4223;
    always @(posedge _389) begin
        if (_387)
            _1999 <= _1191;
        else
            _1999 <= _246;
    end
    assign _1995 = ~ _311;
    assign _1996 = _302 & _1995;
    assign _2000 = _1996 & _1999;
    assign _2002 = _2000 & _2001;
    assign _2007 = _2002 & _2006;
    assign _2012 = _2007 & _2011;
    assign f_pkt_tx_req1 = _2012 & _1628;
    assign _2022 = f_pkt_tx_req1 | _2015;
    assign _2023 = ~ _2022;
    assign _2019 = f_pkt_tx_req0 | _1989;
    assign _2020 = ~ _2019;
    assign _2021 = _1968 & _2020;
    assign _2024 = _2021 & _2023;
    assign f_pkt_gh = _2024 & _2027;
    assign _4226 = f_pkt_gh & _4225;
    assign _4230 = _4226 | _4229;
    assign _4232 = _4230 ? _1191 : _2027;
    assign _4234 = _1406 ? _2361 : _4232;
    assign _4236 = f_spec_we ? _1191 : _4234;
    assign _247 = _4236;
    always @(posedge _389) begin
        if (_387)
            _2027 <= _1191;
        else
            _2027 <= _247;
    end
    assign _4237 = _2027 | _2051;
    assign _248 = _4237;
    assign _1401 = _248 | _1400;
    assign _1402 = _250 & _1401;
    assign _1403 = ~ _1402;
    assign _250 = host_pkt_req;
    assign _1404 = _250 & _1403;
    assign _1406 = _1404 & _1405;
    assign _4238 = _1406 ? _236 : _1879;
    assign _251 = _4238;
    always @(posedge _389) begin
        if (_387)
            _1879 <= _1355;
        else
            _1879 <= _251;
    end
    assign _2033 = f_pkt_g1 ? _2032 : _1879;
    assign _2036 = f_pkt_g0 ? _2035 : _2033;
    assign _2037 = f_rmw_go ? _1880 : _2036;
    assign _4239 = _2037[3:0];
    assign _252 = _4239;
    always @(posedge _389) begin
        if (_387)
            _2057 <= _1958;
        else
            _2057 <= _252;
    end
    always @* begin
        case (_2057)
        0:
            _2074 <= _2058;
        1:
            _2074 <= _2059;
        2:
            _2074 <= _2060;
        3:
            _2074 <= _2061;
        4:
            _2074 <= _2062;
        5:
            _2074 <= _2063;
        6:
            _2074 <= _2064;
        7:
            _2074 <= _2065;
        8:
            _2074 <= _2066;
        9:
            _2074 <= _2067;
        10:
            _2074 <= _2068;
        11:
            _2074 <= _2069;
        12:
            _2074 <= _2070;
        13:
            _2074 <= _2071;
        14:
            _2074 <= _2072;
        default:
            _2074 <= _2073;
        endcase
    end
    assign _4243 = _2010 ? _2074 : _4242;
    assign _253 = _4243;
    always @(posedge _389) begin
        if (_387)
            _4242 <= _1348;
        else
            _4242 <= _253;
    end
    assign _254 = _4242;
    assign _4048 = ~ _311;
    assign _4049 = _302 & _4048;
    assign _4050 = _4049 ? _254 : _3842;
    assign _255 = _2005;
    assign _2348 = ~ _255;
    assign _2346 = ~ _311;
    assign _2347 = _302 & _2346;
    assign _2349 = _2347 ? _2348 : _723;
    assign _4052 = _2349 ? _1346 : _4050;
    assign _1644 = g_byte[7:1];
    assign _1645 = { _1642,
                     _1644 };
    assign _1636 = g_byte[6:0];
    assign _1643 = { _1636,
                     _1642 };
    assign _1646 = _258 ? _1645 : _1643;
    assign _4248 = _1538 ? _1646 : _4247;
    assign _4249 = _1529 ? _4248 : _4247;
    assign _4250 = _1514 ? _4249 : _4247;
    assign _4251 = _2154 ? _4247 : _4250;
    assign _4244 = g_data_left ? _4053 : g_byte;
    assign _4245 = _1513 ? g_byte : _4244;
    assign _4246 = _1570 ? _4245 : g_byte;
    assign _4247 = _1562 ? _4246 : g_byte;
    assign _4252 = _1505 ? _4251 : _4247;
    assign _256 = _4252;
    always @(posedge _389) begin
        if (_387)
            g_byte <= _1348;
        else
            g_byte <= _256;
    end
    assign _2343 = g_bitpos == _1199;
    assign _2340 = ~ _1513;
    assign _2341 = _2340 & g_data_left;
    assign _2344 = _2341 & _2343;
    assign _4053 = _2344 ? _4052 : g_byte;
    assign _4054 = _4053[0:0];
    assign _4062 = { _4054,
                     _4055,
                     _4056,
                     _4057,
                     _4058,
                     _4059,
                     _4060,
                     _4061 };
    assign _258 = host_lane1_lsb_first;
    assign _4063 = _258 ? _4053 : _4062;
    assign _4064 = _4063[0:0];
    assign _4260 = g_bitpos + _2112;
    assign _4261 = _1538 ? _4260 : _4258;
    assign _4262 = _1529 ? _4261 : _4258;
    assign _4263 = _1514 ? _4262 : _4258;
    assign _4264 = _2154 ? _4258 : _4263;
    assign _4254 = g_bitpos + _2112;
    assign _4255 = g_data_left ? _4254 : g_bitpos;
    assign _4256 = _1513 ? g_bitpos : _4255;
    assign _4257 = _1570 ? _4256 : g_bitpos;
    assign _4258 = _1562 ? _4257 : g_bitpos;
    assign _4265 = _1505 ? _4264 : _4258;
    assign _4267 = _2123 ? _1199 : _4265;
    assign _259 = _4267;
    always @(posedge _389) begin
        if (_387)
            g_bitpos <= _1199;
        else
            g_bitpos <= _259;
    end
    always @* begin
        case (g_bitpos)
        0:
            _4072 <= _4064;
        1:
            _4072 <= _4065;
        2:
            _4072 <= _4066;
        3:
            _4072 <= _4067;
        4:
            _4072 <= _4068;
        5:
            _4072 <= _4069;
        6:
            _4072 <= _4070;
        default:
            _4072 <= _4071;
        endcase
    end
    assign _261 = host_lane1_crc_inv;
    assign _263 = host_lane1_init;
    assign _4320 = g_crc[30:0];
    assign _4322 = { _4320,
                     _1191 };
    assign _4313 = g_crc[31:31];
    assign _4314 = _1642 ^ _4313;
    assign _4316 = _4314 ? _272 : _2544;
    assign _4310 = g_crc[30:0];
    assign _4312 = { _4310,
                     _1191 };
    assign _4317 = _4312 ^ _4316;
    assign _265 = host_lane1_len_pos;
    assign _4306 = g_cnt[5:0];
    assign _4307 = _4306 < _265;
    assign _4308 = ~ _4307;
    assign _4301 = g_cnt[15:6];
    assign _4303 = _4301 == _1203;
    assign _4304 = ~ _4303;
    assign _267 = host_lane1_crc_resid;
    assign _4300 = ~ _267;
    assign _4305 = _4300 | _4304;
    assign _4309 = _4305 | _4308;
    assign _4318 = _4309 ? _4317 : _4299;
    assign _4319 = _1529 ? _4318 : _4299;
    assign _269 = host_lane1_crc_width;
    assign _4277 = g_left - _3512;
    assign _4278 = _3489 ? _4277 : _4275;
    assign _4279 = _1514 ? _4278 : _4275;
    assign _4280 = _2154 ? _4275 : _4279;
    assign _4271 = g_left - _3512;
    assign _4272 = g_data_left ? g_left : _4271;
    assign _4273 = _1513 ? g_left : _4272;
    assign _4274 = _1570 ? _4273 : g_left;
    assign _4275 = _1562 ? _4274 : g_left;
    assign _4281 = _1505 ? _4280 : _4275;
    assign _4282 = _4269 ? _269 : _4281;
    assign _4284 = _2123 ? _1322 : _4282;
    assign _270 = _4284;
    always @(posedge _389) begin
        if (_387)
            g_left <= _1322;
        else
            g_left <= _270;
    end
    assign _1568 = g_left == _1322;
    assign _1569 = ~ _1568;
    assign _3487 = ~ g_data_left;
    assign _3486 = _1505 & _1514;
    assign _3488 = _3486 & _3487;
    assign _3489 = _3488 & _1569;
    assign _4323 = _3489 ? _4322 : _4319;
    assign _4324 = _1514 ? _4323 : _4299;
    assign _4325 = _2154 ? _4299 : _4324;
    assign _272 = host_lane1_poly;
    assign _4291 = g_crc[31:31];
    assign _4292 = _4074 ^ _4291;
    assign _4294 = _4292 ? _272 : _2544;
    assign _4288 = g_crc[30:0];
    assign _4290 = { _4288,
                     _1191 };
    assign _4295 = _4290 ^ _4294;
    assign _4285 = g_crc[30:0];
    assign _4287 = { _4285,
                     _1191 };
    assign _4296 = g_data_left ? _4295 : _4287;
    assign _4297 = _1513 ? g_crc : _4296;
    assign _4298 = _1570 ? _4297 : g_crc;
    assign _4299 = _1562 ? _4298 : g_crc;
    assign _4326 = _1505 ? _4325 : _4299;
    assign _4327 = _2123 ? _263 : _4326;
    assign _4329 = _2121 ? _2544 : _4327;
    assign _273 = _4329;
    always @(posedge _389) begin
        if (_387)
            g_crc <= _2544;
        else
            g_crc <= _273;
    end
    assign _3493 = g_crc[31:31];
    assign _3494 = _3493 ^ _261;
    assign _4073 = g_data_left ? _4072 : _3494;
    assign _4074 = _1513 ? _2151 : _4073;
    assign _4330 = _1570 ? _4074 : g_last;
    assign _4331 = _1562 ? _4330 : g_last;
    assign _4333 = _1505 ? _4332 : _4331;
    assign _4335 = _2123 ? _2361 : _4333;
    assign _274 = _4335;
    always @(posedge _389) begin
        if (_387)
            g_last <= vdd;
        else
            g_last <= _274;
    end
    assign _2150 = ~ g_last;
    assign _2147 = _279 == _1339;
    assign _2151 = _2147 ? _2150 : gnd;
    assign _4337 = _305 == _1339;
    assign _4338 = _4337 ? _1425 : g_prev;
    assign _4339 = _1505 ? _4338 : g_prev;
    assign _4341 = _2123 ? _2361 : _4339;
    assign _275 = _4341;
    always @(posedge _389) begin
        if (_387)
            g_prev <= vdd;
        else
            g_prev <= _275;
    end
    assign _1641 = _1425 == g_prev;
    assign _1638 = _305 == _1339;
    assign _1642 = _1638 ? _1641 : _1425;
    assign _2152 = _1642 == _2151;
    assign _2153 = ~ _2152;
    assign _2154 = _1513 & _2153;
    assign _4352 = _2154 ? _4347 : _4351;
    assign _4343 = g_cnt + _5096;
    assign _4344 = g_data_left ? _4343 : g_cnt;
    assign _4345 = _1513 ? g_cnt : _4344;
    assign _4346 = _1570 ? _4345 : g_cnt;
    assign _4347 = _1562 ? _4346 : g_cnt;
    assign _4353 = _1505 ? _4352 : _4347;
    assign _4355 = _2123 ? _1298 : _4353;
    assign _276 = _4355;
    always @(posedge _389) begin
        if (_387)
            g_cnt <= _1298;
        else
            g_cnt <= _276;
    end
    assign g_data_left = g_cnt < _1527;
    assign _1563 = _1513 | g_data_left;
    assign _1570 = _1563 | _1569;
    assign _4372 = _1570 ? _4371 : g_run;
    assign _4373 = _1562 ? _4372 : g_run;
    assign _4391 = _1505 ? _4390 : _4373;
    assign _4393 = _2123 ? _1199 : _4391;
    assign _277 = _4393;
    always @(posedge _389) begin
        if (_387)
            g_run <= _1199;
        else
            g_run <= _277;
    end
    assign _1512 = g_run == _220;
    assign _279 = host_lane1_stuff;
    assign _1507 = _279 == _3137;
    assign _1508 = ~ _1507;
    assign _1513 = _1508 & _1512;
    assign _1514 = ~ _1513;
    assign _1515 = _1505 & _1514;
    assign _1529 = _1515 & g_data_left;
    assign _1538 = _1529 & _1537;
    assign _1544 = _1538 & _1543;
    assign _1588 = _1544 | _1587;
    assign f_pkt_push1 = _1588 & _1589;
    assign _1615 = f_pkt_push1 & _1614;
    assign f_pkt_acc1 = _1615 & _1628;
    assign _4397 = f_pkt_acc1 ? _2361 : _4395;
    assign _4399 = f_spec_we ? _1191 : _4397;
    assign _280 = _4399;
    always @(posedge _389) begin
        if (_387)
            f_pkt_wv1 <= _1191;
        else
            f_pkt_wv1 <= _280;
    end
    assign _2014 = _302 & _311;
    assign _2015 = _2014 & f_pkt_wv1;
    assign _4446 = f_pkt_g1 & _2015;
    assign _1988 = _349 & _360;
    assign _1989 = _1988 & f_pkt_wv0;
    assign _1395 = 7'b1000000;
    assign _4403 = _1395 < _282;
    assign _282 = host_spec_locs;
    assign _4401 = _282 == _1335;
    assign _4404 = _4401 | _4403;
    assign _4406 = _4404 ? _1395 : _282;
    assign _4407 = f_spec_we ? _4406 : _1396;
    assign _283 = _4407;
    always @(posedge _389) begin
        if (_387)
            _1396 <= _1395;
        else
            _1396 <= _283;
    end
    assign _1398 = { _1396,
                     _1322 };
    assign _1848 = f_pkt_addr0 < _1398;
    assign _1849 = ~ _1848;
    assign _1843 = { gnd,
                     _1840 };
    assign _285 = host_pkt0_start;
    assign _1842 = { gnd,
                     _285 };
    assign f_pkt_addr0 = _1842 + _1843;
    assign _1845 = f_pkt_addr0[12:12];
    assign _1846 = ~ _1845;
    assign _287 = host_pkt0_len;
    assign _4426 = _1840 + _4209;
    assign _4423 = _1840 + _4209;
    assign _4421 = f_pkt_g0 & f_pkt_tx_req0;
    assign _4424 = _4421 ? _4423 : _1840;
    assign _4410 = f_pkt_g1 ? _1339 : _1340;
    assign _4412 = f_pkt_g0 ? _3137 : _4410;
    assign _288 = _4412;
    always @(posedge _389) begin
        if (_387)
            _1610 <= _3137;
        else
            _1610 <= _288;
    end
    assign _1834 = _1610 == _3137;
    assign _1606 = ~ _1605;
    assign f_rmw_go = _1597 & _1606;
    assign f_pkt_wr0 = f_rmw_go & _1834;
    assign _4414 = f_pkt_wr0 ? _1191 : f_pkt_wv0;
    assign _4416 = f_pkt_acc0 ? _2361 : _4414;
    assign _4418 = f_spec_we ? _1191 : _4416;
    assign _289 = _4418;
    always @(posedge _389) begin
        if (_387)
            f_pkt_wv0 <= _1191;
        else
            f_pkt_wv0 <= _289;
    end
    assign _1832 = ~ f_pkt_wv0;
    assign _1836 = _1832 | f_pkt_wr0;
    assign _1827 = _349 & _360;
    assign f_pkt_push0 = _1826 & _1827;
    assign _1837 = f_pkt_push0 & _1836;
    assign f_pkt_acc0 = _1837 & _1850;
    assign _4427 = f_pkt_acc0 ? _4426 : _4424;
    assign _4429 = _4420 ? _1355 : _4427;
    assign _290 = _4429;
    always @(posedge _389) begin
        if (_387)
            _1840 <= _1355;
        else
            _1840 <= _290;
    end
    assign _1841 = _1840 < _287;
    assign _1847 = _1841 & _1846;
    assign _1850 = _1847 & _1849;
    assign _4436 = f_pkt_g0 & f_pkt_tx_req0;
    assign _4438 = _4420 ? _1191 : _4436;
    assign _4440 = _4435 ? _1191 : _4438;
    assign _291 = _4440;
    always @(posedge _389) begin
        if (_387)
            _1984 <= _1191;
        else
            _1984 <= _291;
    end
    assign _1985 = ~ _1984;
    assign _1980 = ~ _1979;
    assign _1975 = _1672 | _1650;
    assign _4442 = _4420 ? _2361 : _1973;
    assign _4444 = _4435 ? _1191 : _4442;
    assign _292 = _4444;
    always @(posedge _389) begin
        if (_387)
            _1973 <= _1191;
        else
            _1973 <= _292;
    end
    assign _1969 = ~ _360;
    assign _1970 = _349 & _1969;
    assign _1974 = _1970 & _1973;
    assign _1976 = _1974 & _1975;
    assign _1981 = _1976 & _1980;
    assign _1986 = _1981 & _1985;
    assign f_pkt_tx_req0 = _1986 & _1850;
    assign _1990 = f_pkt_tx_req0 | _1989;
    assign f_pkt_g0 = _1968 & _1990;
    assign _4445 = f_pkt_g0 & _1989;
    assign _4447 = _4445 | _4446;
    assign _4449 = _4447 | _4448;
    assign _294 = host_spec_locs_we;
    assign f_spec_we = _294 & _1373;
    assign _4451 = f_spec_we ? _1191 : _4449;
    assign _295 = _4451;
    always @(posedge _389) begin
        if (_387)
            _1597 <= _1191;
        else
            _1597 <= _295;
    end
    assign _1967 = ~ _1597;
    assign _1603 = ~ f_sweeping;
    assign _297 = host_rec_we;
    assign _1602 = _297 & _1373;
    assign f_store_we = _1602 & _1603;
    assign _1599 = f_beat < _2100;
    assign f_fetch_rd = f_in_fetch & _1599;
    assign _1601 = f_fetch_rd | f_sweeping;
    assign _1605 = _1601 | f_store_we;
    assign _1966 = ~ _1605;
    assign _1968 = _1966 & _1967;
    assign _1994 = _1968 & _1993;
    assign f_pkt_g1 = _1994 & _2016;
    assign _4452 = f_pkt_g1 & f_pkt_tx_req1;
    assign _4454 = _4204 ? _1191 : _4452;
    assign _4456 = _4219 ? _1191 : _4454;
    assign _298 = _4456;
    always @(posedge _389) begin
        if (_387)
            _2010 <= _1191;
        else
            _2010 <= _298;
    end
    assign _4461 = _2010 ? _2361 : _2005;
    assign _4457 = ~ _311;
    assign _4458 = _302 & _4457;
    assign _4459 = _4458 & _2351;
    assign _4463 = _4459 ? _1191 : _4461;
    assign _4204 = _361 == _2406;
    assign _4465 = _4204 ? _1191 : _4463;
    assign _4217 = _361 == _2100;
    assign _4215 = _361 == _2405;
    assign _4218 = _4215 | _4217;
    assign _4219 = _4218 | _396;
    assign _4467 = _4219 ? _1191 : _4465;
    assign _299 = _4467;
    always @(posedge _389) begin
        if (_387)
            _2005 <= _1191;
        else
            _2005 <= _299;
    end
    assign _4469 = _2005 | _4468;
    assign _300 = _4469;
    assign _1548 = ~ _311;
    assign _302 = host_pkt1_en;
    assign _1549 = _302 & _1548;
    assign _1550 = _1434 & _1549;
    assign _1551 = _1550 & _300;
    assign _4102 = _1434 & _1432;
    assign _751 = g_mode == _2513;
    assign _4101 = _1412 | _751;
    assign _4103 = _4101 | _4102;
    assign _4104 = _4103 | _1551;
    assign _4106 = _4104 & _4105;
    assign _4479 = _4106 ? _4478 : _1443;
    assign _4481 = _2123 ? _1298 : _4479;
    assign _303 = _4481;
    always @(posedge _389) begin
        if (_387)
            _1443 <= _1298;
        else
            _1443 <= _303;
    end
    assign _1450 = _1443 < _1449;
    assign _1451 = ~ _1450;
    assign _1440 = _1432 & _1436;
    assign _1452 = _1440 & _1451;
    assign _1469 = _1452 & _1468;
    assign _1471 = _1469 & _1470;
    assign _1480 = _1471 ? _1479 : _1472;
    assign _305 = host_lane1_code;
    assign _1436 = _305 == _1340;
    assign _1437 = ~ _1436;
    assign _1434 = g_mode == _1339;
    assign _1438 = _1434 | _1437;
    assign _1431 = ~ _309;
    always @(posedge _389) begin
        if (_387)
            _1428 <= _1191;
        else
            _1428 <= _1425;
    end
    assign _1421 = _431[7:7];
    assign _1420 = _431[6:6];
    assign _1419 = _431[5:5];
    assign _1418 = _431[4:4];
    assign _1417 = _431[3:3];
    assign _1416 = _431[2:2];
    assign _1415 = _431[1:1];
    assign _1414 = _431[0:0];
    assign _307 = host_lane1_data_pin;
    always @* begin
        case (_307)
        0:
            _1422 <= _1414;
        1:
            _1422 <= _1415;
        2:
            _1422 <= _1416;
        3:
            _1422 <= _1417;
        4:
            _1422 <= _1418;
        5:
            _1422 <= _1419;
        6:
            _1422 <= _1420;
        default:
            _1422 <= _1421;
        endcase
    end
    always @(posedge _389) begin
        if (_387)
            _1425 <= _1191;
        else
            _1425 <= _1422;
    end
    assign _1429 = _1425 ^ _1428;
    assign _1430 = _311 & _1429;
    assign _1432 = _1430 & _1431;
    assign _1439 = _1432 & _1438;
    assign _1483 = _1439 ? _1482 : _1480;
    assign _309 = host_lane1_clk_pin_en;
    assign _1504 = _309 ? _1503 : _1483;
    assign _311 = host_lane1_dir;
    assign _1413 = _1412 & _311;
    assign _1505 = _1413 & _1504;
    assign _4543 = _1505 ? _4542 : _4491;
    assign _1546 = _361 == _2405;
    assign _4545 = _1546 ? _3137 : _4543;
    assign _4269 = _361 == _2404;
    assign _4552 = _4269 ? _4551 : _4545;
    assign _2123 = _361 == _2406;
    assign _4559 = _2123 ? _4558 : _4552;
    assign _2120 = _361 == _2100;
    assign _2121 = _2120 | _396;
    assign _4561 = _2121 ? _3137 : _4559;
    assign _312 = _4561;
    always @(posedge _389) begin
        if (_387)
            g_mode <= _3137;
        else
            g_mode <= _312;
    end
    assign _1412 = g_mode == _1340;
    assign _1552 = _1412 | _1551;
    assign _1554 = _1552 & _1553;
    assign _1562 = _1554 & _1561;
    assign _2345 = _1562 & _2344;
    assign _2351 = _2345 & _2350;
    assign _2355 = _2351 & _2354;
    assign _2336 = ~ _360;
    assign _2337 = _349 & _2336;
    assign _2338 = ~ _2337;
    assign _2339 = _2335 & _2338;
    assign _2356 = _2339 | _2355;
    assign _2321 = _2317 == _1340;
    assign _2319 = _2317 == _1339;
    assign _2322 = _2319 | _2321;
    assign _4562 = _2242 & _2322;
    assign _4563 = _4562 | _2356;
    assign _313 = _4563;
    assign _4565 = _313 & _4564;
    assign _4568 = _4565 ? _4567 : _3640;
    assign _314 = _4568;
    always @(posedge _389) begin
        if (_387)
            _3640 <= _2524;
        else
            _3640 <= _314;
    end
    always @* begin
        case (_3640)
        0:
            _3842 <= _3655;
        1:
            _3842 <= _3661;
        2:
            _3842 <= _3667;
        3:
            _3842 <= _3673;
        4:
            _3842 <= _3679;
        5:
            _3842 <= _3685;
        6:
            _3842 <= _3691;
        7:
            _3842 <= _3697;
        8:
            _3842 <= _3703;
        9:
            _3842 <= _3709;
        10:
            _3842 <= _3715;
        11:
            _3842 <= _3721;
        12:
            _3842 <= _3727;
        13:
            _3842 <= _3733;
        14:
            _3842 <= _3739;
        15:
            _3842 <= _3745;
        16:
            _3842 <= _3751;
        17:
            _3842 <= _3757;
        18:
            _3842 <= _3763;
        19:
            _3842 <= _3769;
        20:
            _3842 <= _3775;
        21:
            _3842 <= _3781;
        22:
            _3842 <= _3787;
        23:
            _3842 <= _3793;
        24:
            _3842 <= _3799;
        25:
            _3842 <= _3805;
        26:
            _3842 <= _3811;
        27:
            _3842 <= _3817;
        28:
            _3842 <= _3823;
        29:
            _3842 <= _3829;
        30:
            _3842 <= _3835;
        default:
            _3842 <= _3841;
        endcase
    end
    assign _3636 = ~ _360;
    assign _3637 = _349 & _3636;
    assign _3843 = _3637 ? _194 : _3842;
    assign _315 = _1979;
    assign _2332 = ~ _315;
    assign _2330 = ~ _360;
    assign _2331 = _349 & _2330;
    assign _2333 = _2331 ? _2332 : _723;
    assign _3845 = _2333 ? _1346 : _3843;
    assign _1866 = g_byte_0[7:1];
    assign _1867 = { _1864,
                     _1866 };
    assign _1858 = g_byte_0[6:0];
    assign _1865 = { _1858,
                     _1864 };
    assign _1868 = _318 ? _1867 : _1865;
    assign _4573 = _1776 ? _1868 : _4572;
    assign _4574 = _1767 ? _4573 : _4572;
    assign _4575 = _1752 ? _4574 : _4572;
    assign _4576 = _2111 ? _4572 : _4575;
    assign _4569 = g_data_left_0 ? _3846 : g_byte_0;
    assign _4570 = _1751 ? g_byte_0 : _4569;
    assign _4571 = _1808 ? _4570 : g_byte_0;
    assign _4572 = _1800 ? _4571 : g_byte_0;
    assign _4577 = _1743 ? _4576 : _4572;
    assign _316 = _4577;
    always @(posedge _389) begin
        if (_387)
            g_byte_0 <= _1348;
        else
            g_byte_0 <= _316;
    end
    assign _3846 = _2328 ? _3845 : g_byte_0;
    assign _3847 = _3846[0:0];
    assign _3855 = { _3847,
                     _3848,
                     _3849,
                     _3850,
                     _3851,
                     _3852,
                     _3853,
                     _3854 };
    assign _318 = host_lane0_lsb_first;
    assign _3856 = _318 ? _3846 : _3855;
    assign _3857 = _3856[0:0];
    assign _4585 = g_bitpos_0 + _2112;
    assign _4586 = _1776 ? _4585 : _4583;
    assign _4587 = _1767 ? _4586 : _4583;
    assign _4588 = _1752 ? _4587 : _4583;
    assign _4589 = _2111 ? _4583 : _4588;
    assign _4579 = g_bitpos_0 + _2112;
    assign _4580 = g_data_left_0 ? _4579 : g_bitpos_0;
    assign _4581 = _1751 ? g_bitpos_0 : _4580;
    assign _4582 = _1808 ? _4581 : g_bitpos_0;
    assign _4583 = _1800 ? _4582 : g_bitpos_0;
    assign _4590 = _1743 ? _4589 : _4583;
    assign _4592 = _2080 ? _1199 : _4590;
    assign _319 = _4592;
    always @(posedge _389) begin
        if (_387)
            g_bitpos_0 <= _1199;
        else
            g_bitpos_0 <= _319;
    end
    always @* begin
        case (g_bitpos_0)
        0:
            _3865 <= _3857;
        1:
            _3865 <= _3858;
        2:
            _3865 <= _3859;
        3:
            _3865 <= _3860;
        4:
            _3865 <= _3861;
        5:
            _3865 <= _3862;
        6:
            _3865 <= _3863;
        default:
            _3865 <= _3864;
        endcase
    end
    assign _321 = host_lane0_crc_inv;
    assign _323 = host_lane0_init;
    assign _4645 = g_crc_0[30:0];
    assign _4647 = { _4645,
                     _1191 };
    assign _4638 = g_crc_0[31:31];
    assign _4639 = _1864 ^ _4638;
    assign _4641 = _4639 ? _332 : _2544;
    assign _4635 = g_crc_0[30:0];
    assign _4637 = { _4635,
                     _1191 };
    assign _4642 = _4637 ^ _4641;
    assign _325 = host_lane0_len_pos;
    assign _4631 = g_cnt_0[5:0];
    assign _4632 = _4631 < _325;
    assign _4633 = ~ _4632;
    assign _4626 = g_cnt_0[15:6];
    assign _4628 = _4626 == _1203;
    assign _4629 = ~ _4628;
    assign _327 = host_lane0_crc_resid;
    assign _4625 = ~ _327;
    assign _4630 = _4625 | _4629;
    assign _4634 = _4630 | _4633;
    assign _4643 = _4634 ? _4642 : _4624;
    assign _4644 = _1767 ? _4643 : _4624;
    assign _329 = host_lane0_crc_width;
    assign _4602 = g_left_0 - _3512;
    assign _4603 = _3565 ? _4602 : _4600;
    assign _4604 = _1752 ? _4603 : _4600;
    assign _4605 = _2111 ? _4600 : _4604;
    assign _4596 = g_left_0 - _3512;
    assign _4597 = g_data_left_0 ? g_left_0 : _4596;
    assign _4598 = _1751 ? g_left_0 : _4597;
    assign _4599 = _1808 ? _4598 : g_left_0;
    assign _4600 = _1800 ? _4599 : g_left_0;
    assign _4606 = _1743 ? _4605 : _4600;
    assign _4607 = _4594 ? _329 : _4606;
    assign _4609 = _2080 ? _1322 : _4607;
    assign _330 = _4609;
    always @(posedge _389) begin
        if (_387)
            g_left_0 <= _1322;
        else
            g_left_0 <= _330;
    end
    assign _1806 = g_left_0 == _1322;
    assign _1807 = ~ _1806;
    assign _3563 = ~ g_data_left_0;
    assign _3562 = _1743 & _1752;
    assign _3564 = _3562 & _3563;
    assign _3565 = _3564 & _1807;
    assign _4648 = _3565 ? _4647 : _4644;
    assign _1752 = ~ _1751;
    assign _4649 = _1752 ? _4648 : _4624;
    assign _4650 = _2111 ? _4624 : _4649;
    assign _332 = host_lane0_poly;
    assign _4616 = g_crc_0[31:31];
    assign _4617 = _3867 ^ _4616;
    assign _4619 = _4617 ? _332 : _2544;
    assign _4613 = g_crc_0[30:0];
    assign _4615 = { _4613,
                     _1191 };
    assign _4620 = _4615 ^ _4619;
    assign _4610 = g_crc_0[30:0];
    assign _4612 = { _4610,
                     _1191 };
    assign _4621 = g_data_left_0 ? _4620 : _4612;
    assign _4622 = _1751 ? g_crc_0 : _4621;
    assign _4623 = _1808 ? _4622 : g_crc_0;
    assign _4624 = _1800 ? _4623 : g_crc_0;
    assign _4651 = _1743 ? _4650 : _4624;
    assign _4652 = _2080 ? _323 : _4651;
    assign _4654 = _2078 ? _2544 : _4652;
    assign _333 = _4654;
    always @(posedge _389) begin
        if (_387)
            g_crc_0 <= _2544;
        else
            g_crc_0 <= _333;
    end
    assign _3569 = g_crc_0[31:31];
    assign _3570 = _3569 ^ _321;
    assign _3866 = g_data_left_0 ? _3865 : _3570;
    assign _3867 = _1751 ? _2108 : _3866;
    assign _4655 = _1808 ? _3867 : g_last_0;
    assign _4656 = _1800 ? _4655 : g_last_0;
    assign _4658 = _1743 ? _4657 : _4656;
    assign _4660 = _2080 ? _2361 : _4658;
    assign _334 = _4660;
    always @(posedge _389) begin
        if (_387)
            g_last_0 <= vdd;
        else
            g_last_0 <= _334;
    end
    assign _2107 = ~ g_last_0;
    assign _2104 = _339 == _1339;
    assign _2108 = _2104 ? _2107 : gnd;
    assign _4662 = _354 == _1339;
    assign _4663 = _4662 ? _1663 : g_prev_0;
    assign _4664 = _1743 ? _4663 : g_prev_0;
    assign _4666 = _2080 ? _2361 : _4664;
    assign _335 = _4666;
    always @(posedge _389) begin
        if (_387)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _335;
    end
    assign _1863 = _1663 == g_prev_0;
    assign _1860 = _354 == _1339;
    assign _1864 = _1860 ? _1863 : _1663;
    assign _2109 = _1864 == _2108;
    assign _2110 = ~ _2109;
    assign _2111 = _1751 & _2110;
    assign _4677 = _2111 ? _4672 : _4676;
    assign _4668 = g_cnt_0 + _5096;
    assign _4669 = g_data_left_0 ? _4668 : g_cnt_0;
    assign _4670 = _1751 ? g_cnt_0 : _4669;
    assign _4671 = _1808 ? _4670 : g_cnt_0;
    assign _4672 = _1800 ? _4671 : g_cnt_0;
    assign _4678 = _1743 ? _4677 : _4672;
    assign _4680 = _2080 ? _1298 : _4678;
    assign _336 = _4680;
    always @(posedge _389) begin
        if (_387)
            g_cnt_0 <= _1298;
        else
            g_cnt_0 <= _336;
    end
    assign g_data_left_0 = g_cnt_0 < _1765;
    assign _1801 = _1751 | g_data_left_0;
    assign _1808 = _1801 | _1807;
    assign _4697 = _1808 ? _4696 : g_run_0;
    assign _4698 = _1800 ? _4697 : g_run_0;
    assign _4716 = _1743 ? _4715 : _4698;
    assign _4718 = _2080 ? _1199 : _4716;
    assign _337 = _4718;
    always @(posedge _389) begin
        if (_387)
            g_run_0 <= _1199;
        else
            g_run_0 <= _337;
    end
    assign _1750 = g_run_0 == _180;
    assign _339 = host_lane0_stuff;
    assign _1745 = _339 == _3137;
    assign _1746 = ~ _1745;
    assign _1751 = _1746 & _1750;
    assign _2324 = ~ _1751;
    assign _2325 = _2324 & g_data_left_0;
    assign _2328 = _2325 & _2327;
    assign _1739 = ~ _1733;
    assign _1740 = _1736 & _1739;
    always @(posedge _389) begin
        if (_387)
            _1736 <= _1191;
        else
            _1736 <= _1733;
    end
    assign _1737 = ~ _1736;
    assign _1729 = _431[7:7];
    assign _1728 = _431[6:6];
    assign _1727 = _431[5:5];
    assign _1726 = _431[4:4];
    assign _1725 = _431[3:3];
    assign _1724 = _431[2:2];
    assign _1723 = _431[1:1];
    assign _1722 = _431[0:0];
    assign _341 = host_lane0_clk_pin;
    always @* begin
        case (_341)
        0:
            _1730 <= _1722;
        1:
            _1730 <= _1723;
        2:
            _1730 <= _1724;
        3:
            _1730 <= _1725;
        4:
            _1730 <= _1726;
        5:
            _1730 <= _1727;
        6:
            _1730 <= _1728;
        default:
            _1730 <= _1729;
        endcase
    end
    always @(posedge _389) begin
        if (_387)
            _1733 <= _1191;
        else
            _1733 <= _1730;
    end
    assign _1738 = _1733 & _1737;
    assign _343 = host_lane0_clk_edge;
    assign _1741 = _343 ? _1740 : _1738;
    assign _345 = host_lane0_div_int;
    assign _1712 = _345[15:1];
    assign _1713 = { _1191,
                     _1712 };
    always @(posedge _389) begin
        if (_387)
            _1716 <= _1298;
        else
            _1716 <= _1713;
    end
    assign _1796 = _1716 == _1298;
    assign _1794 = _1681 == _1298;
    assign _1797 = _1709 ? _1796 : _1794;
    assign _1798 = _1677 ? vdd : _1797;
    assign _1799 = _356 ? _1741 : _1798;
    assign _1791 = ~ _360;
    assign _1790 = _1650 | _1789;
    assign _1792 = _1790 & _1791;
    assign _1800 = _1792 & _1799;
    assign _2329 = _1800 & _2328;
    assign _2335 = _2329 & _2334;
    assign _4719 = ~ _360;
    assign _4720 = _349 & _4719;
    assign _4721 = _4720 & _2335;
    assign _4725 = _4721 ? _1191 : _4723;
    assign _4420 = _361 == _2112;
    assign _4727 = _4420 ? _1191 : _4725;
    assign _4433 = _361 == _2100;
    assign _4431 = _361 == _2099;
    assign _4434 = _4431 | _4433;
    assign _4435 = _4434 | _396;
    assign _4729 = _4435 ? _1191 : _4727;
    assign _346 = _4729;
    always @(posedge _389) begin
        if (_387)
            _1979 <= _1191;
        else
            _1979 <= _346;
    end
    assign _4731 = _1979 | _4730;
    assign _347 = _4731;
    assign _1786 = ~ _360;
    assign _349 = host_pkt0_en;
    assign _1787 = _349 & _1786;
    assign _1788 = _1672 & _1787;
    assign _1789 = _1788 & _347;
    assign _3895 = _1672 & _1670;
    assign _737 = g_mode_0 == _2513;
    assign _3894 = _1650 | _737;
    assign _3896 = _3894 | _3895;
    assign _3897 = _3896 | _1789;
    assign _3899 = _3897 & _3898;
    assign _4741 = _3899 ? _4740 : _1681;
    assign _4743 = _2080 ? _1298 : _4741;
    assign _350 = _4743;
    always @(posedge _389) begin
        if (_387)
            _1681 <= _1298;
        else
            _1681 <= _350;
    end
    assign _1688 = _1681 < _1687;
    assign _1689 = ~ _1688;
    assign _1678 = _1670 & _1674;
    assign _1690 = _1678 & _1689;
    assign _1707 = _1690 & _1706;
    assign _1709 = _1707 & _1708;
    assign _1718 = _1709 ? _1717 : _1710;
    assign _1674 = _354 == _1340;
    assign _1675 = ~ _1674;
    assign _1672 = g_mode_0 == _1339;
    assign _1676 = _1672 | _1675;
    assign _1669 = ~ _356;
    always @(posedge _389) begin
        if (_387)
            _1666 <= _1191;
        else
            _1666 <= _1663;
    end
    assign _1659 = _431[7:7];
    assign _1658 = _431[6:6];
    assign _1657 = _431[5:5];
    assign _1656 = _431[4:4];
    assign _1655 = _431[3:3];
    assign _1654 = _431[2:2];
    assign _1653 = _431[1:1];
    assign _1652 = _431[0:0];
    assign _352 = host_lane0_data_pin;
    always @* begin
        case (_352)
        0:
            _1660 <= _1652;
        1:
            _1660 <= _1653;
        2:
            _1660 <= _1654;
        3:
            _1660 <= _1655;
        4:
            _1660 <= _1656;
        5:
            _1660 <= _1657;
        6:
            _1660 <= _1658;
        default:
            _1660 <= _1659;
        endcase
    end
    always @(posedge _389) begin
        if (_387)
            _1663 <= _1191;
        else
            _1663 <= _1660;
    end
    assign _1667 = _1663 ^ _1666;
    assign _1668 = _360 & _1667;
    assign _1670 = _1668 & _1669;
    assign _1677 = _1670 & _1676;
    assign _1721 = _1677 ? _1720 : _1718;
    assign _1742 = _356 ? _1741 : _1721;
    assign _354 = host_lane0_code;
    assign _2087 = _354 == _1340;
    assign _2088 = ~ _2087;
    assign _356 = host_lane0_clk_pin_en;
    assign _2084 = ~ _356;
    assign _358 = host_lane0_readback;
    assign _360 = host_lane0_dir;
    assign _2081 = ~ _360;
    assign _2082 = _1650 & _2081;
    assign _2083 = _2082 & _358;
    assign _2085 = _2083 & _2084;
    assign _2089 = _2085 & _2088;
    assign _2090 = _2089 & _1742;
    assign _2095 = _2090 & _2094;
    assign _4757 = _2095 ? _3137 : _4755;
    assign _4809 = _1743 ? _4808 : _4757;
    assign _1784 = _361 == _2099;
    assign _4811 = _1784 ? _3137 : _4809;
    assign _4594 = _361 == _2410;
    assign _4818 = _4594 ? _4817 : _4811;
    assign _2080 = _361 == _2112;
    assign _4825 = _2080 ? _4824 : _4818;
    assign _3187 = _836[90:88];
    assign _3186 = _830[90:88];
    assign _3185 = _824[90:88];
    assign _3184 = _427[90:88];
    always @* begin
        case (f_winner)
        0:
            _3188 <= _3184;
        1:
            _3188 <= _3185;
        2:
            _3188 <= _3186;
        default:
            _3188 <= _3187;
        endcase
    end
    assign _3180 = _836[87:87];
    assign _3179 = _830[87:87];
    assign _3178 = _824[87:87];
    assign _3177 = _427[87:87];
    always @* begin
        case (f_winner)
        0:
            _3181 <= _3177;
        1:
            _3181 <= _3178;
        2:
            _3181 <= _3179;
        default:
            _3181 <= _3180;
        endcase
    end
    assign _4744 = ~ _3181;
    assign _4745 = _1315 & _4744;
    assign _4747 = _4745 ? _3188 : _1199;
    assign _361 = _4747;
    assign _2077 = _361 == _2100;
    assign _2078 = _2077 | _396;
    assign _4827 = _2078 ? _3137 : _4825;
    assign _362 = _4827;
    always @(posedge _389) begin
        if (_387)
            g_mode_0 <= _3137;
        else
            g_mode_0 <= _362;
    end
    assign _1650 = g_mode_0 == _1340;
    assign _1651 = _1650 & _360;
    assign _1743 = _1651 & _1742;
    assign _1753 = _1743 & _1752;
    assign _1767 = _1753 & g_data_left_0;
    assign _1776 = _1767 & _1775;
    assign _1782 = _1776 & _1781;
    assign _1826 = _1782 | _1825;
    assign _2167 = _1826 & _2166;
    assign _3619 = _2167 | _2206;
    assign _364 = host_rx_to_tx;
    assign _3620 = _364 & _3619;
    assign _365 = _3620;
    assign _3646 = _365 | _3645;
    assign _3648 = _3646 & _3647;
    assign _4828 = _3648 ^ _4565;
    assign _4834 = _4828 ? _4833 : _366;
    always @(posedge _389) begin
        if (_387)
            _4837 <= _1322;
        else
            _4837 <= _4834;
    end
    assign _366 = _4837;
    assign _723 = _366 == _1322;
    assign _4839 = _723 ? _1346 : _3842;
    assign _2316 = _819[28:27];
    assign _2314 = _836[95:94];
    assign _2313 = _830[95:94];
    assign _2312 = _824[95:94];
    assign _2311 = _427[95:94];
    always @* begin
        case (f_winner)
        0:
            _2315 <= _2311;
        1:
            _2315 <= _2312;
        2:
            _2315 <= _2313;
        default:
            _2315 <= _2314;
        endcase
    end
    assign _2317 = _2241 ? _2316 : _2315;
    always @* begin
        case (_2317)
        0:
            _4851 <= _716;
        1:
            _4851 <= _4839;
        2:
            _4851 <= _4848;
        default:
            _4851 <= _4850;
        endcase
    end
    assign _4852 = _2242 ? _4851 : _716;
    assign _367 = _4852;
    always @(posedge _389) begin
        if (_387)
            _716 <= _1348;
        else
            _716 <= _367;
    end
    assign _717 = _716[0:0];
    assign _4863 = 8'b00001000;
    assign _4862 = 8'b00000111;
    assign _4861 = _711 - _2192;
    assign _4858 = _819[30:29];
    assign _836 = _426[511:400];
    assign _4856 = _836[99:98];
    assign _830 = _426[399:288];
    assign _4855 = _830[99:98];
    assign _4854 = _824[99:98];
    assign _4853 = _427[99:98];
    always @* begin
        case (f_winner)
        0:
            _4857 <= _4853;
        1:
            _4857 <= _4854;
        2:
            _4857 <= _4855;
        default:
            _4857 <= _4856;
        endcase
    end
    assign _4859 = _2241 ? _4858 : _4857;
    always @* begin
        case (_4859)
        0:
            _4864 <= _711;
        1:
            _4864 <= _4861;
        2:
            _4864 <= _4862;
        default:
            _4864 <= _4863;
        endcase
    end
    assign _4865 = _2242 ? _4864 : _711;
    assign _368 = _4865;
    always @(posedge _389) begin
        if (_387)
            _711 <= _1348;
        else
            _711 <= _368;
    end
    assign _713 = _711 == _1348;
    assign _941 = _824[61:58];
    always @* begin
        case (_941)
        0:
            _942 <= vdd;
        1:
            _942 <= _713;
        2:
            _942 <= _717;
        3:
            _942 <= _721;
        4:
            _942 <= _723;
        5:
            _942 <= _725;
        6:
            _942 <= _729;
        7:
            _942 <= _732;
        8:
            _942 <= _737;
        9:
            _942 <= _740;
        10:
            _942 <= _743;
        11:
            _942 <= _746;
        12:
            _942 <= _751;
        13:
            _942 <= _754;
        14:
            _942 <= _757;
        default:
            _942 <= _760;
        endcase
    end
    assign _944 = _942 ^ _943;
    assign _936 = _824[57:42];
    assign _938 = _936 == _1188;
    assign _927 = _873[57:42];
    assign _928 = { gnd,
                    _927 };
    assign _929 = _928 + _916;
    always @(posedge _389) begin
        if (_387)
            _932 <= _1258;
        else
            _932 <= _929;
    end
    assign _933 = _932 < _872;
    assign _934 = ~ _933;
    assign _923 = _824[41:26];
    assign _925 = _923 == _1298;
    assign _671 = _667 + _2112;
    assign _4880 = _667 + _2112;
    assign _4876 = _667 == _2404;
    assign _4877 = ~ _4876;
    assign _4874 = _447[0:0];
    assign _4878 = _4874 & _4877;
    assign _4881 = _4878 ? _4880 : _667;
    assign _4871 = _447[0:0];
    assign _4872 = ~ _4871;
    assign _4870 = f_chg_now[0:0];
    assign _4873 = _4870 & _4872;
    assign _4883 = _4873 ? _2112 : _4881;
    assign _4867 = _411 == _1340;
    assign _4869 = _4867 ? _1199 : _667;
    assign _4866 = _411 == _1339;
    assign _4884 = _4866 ? _4883 : _4869;
    assign _369 = _4884;
    always @(posedge _389) begin
        if (_387)
            _667 <= _1199;
        else
            _667 <= _369;
    end
    assign _669 = _667 == _2404;
    assign _672 = _669 ? _667 : _671;
    assign _662 = _447[0:0];
    assign _663 = ~ _662;
    assign _661 = f_chg_now[0:0];
    assign _664 = _661 & _663;
    assign _674 = _664 ? _2112 : _672;
    assign _658 = f_changed_all[0:0];
    assign _659 = f_in_fetch & _658;
    assign _675 = _659 ? _674 : _1199;
    assign _907 = _877[0:0];
    assign _909 = _907 ? _675 : _1199;
    assign _650 = _646 + _2112;
    assign _4899 = _646 + _2112;
    assign _4895 = _646 == _2404;
    assign _4896 = ~ _4895;
    assign _4893 = _447[1:1];
    assign _4897 = _4893 & _4896;
    assign _4900 = _4897 ? _4899 : _646;
    assign _4890 = _447[1:1];
    assign _4891 = ~ _4890;
    assign _4889 = f_chg_now[1:1];
    assign _4892 = _4889 & _4891;
    assign _4902 = _4892 ? _2112 : _4900;
    assign _4886 = _411 == _1340;
    assign _4888 = _4886 ? _1199 : _646;
    assign _4885 = _411 == _1339;
    assign _4903 = _4885 ? _4902 : _4888;
    assign _370 = _4903;
    always @(posedge _389) begin
        if (_387)
            _646 <= _1199;
        else
            _646 <= _370;
    end
    assign _648 = _646 == _2404;
    assign _651 = _648 ? _646 : _650;
    assign _641 = _447[1:1];
    assign _642 = ~ _641;
    assign _640 = f_chg_now[1:1];
    assign _643 = _640 & _642;
    assign _653 = _643 ? _2112 : _651;
    assign _637 = f_changed_all[1:1];
    assign _638 = f_in_fetch & _637;
    assign _654 = _638 ? _653 : _1199;
    assign _904 = _877[1:1];
    assign _906 = _904 ? _654 : _1199;
    assign _910 = _906 < _909;
    assign _911 = _910 ? _909 : _906;
    assign _627 = _623 + _2112;
    assign _4918 = _623 + _2112;
    assign _4914 = _623 == _2404;
    assign _4915 = ~ _4914;
    assign _4912 = _447[2:2];
    assign _4916 = _4912 & _4915;
    assign _4919 = _4916 ? _4918 : _623;
    assign _4909 = _447[2:2];
    assign _4910 = ~ _4909;
    assign _4908 = f_chg_now[2:2];
    assign _4911 = _4908 & _4910;
    assign _4921 = _4911 ? _2112 : _4919;
    assign _4905 = _411 == _1340;
    assign _4907 = _4905 ? _1199 : _623;
    assign _4904 = _411 == _1339;
    assign _4922 = _4904 ? _4921 : _4907;
    assign _371 = _4922;
    always @(posedge _389) begin
        if (_387)
            _623 <= _1199;
        else
            _623 <= _371;
    end
    assign _625 = _623 == _2404;
    assign _628 = _625 ? _623 : _627;
    assign _618 = _447[2:2];
    assign _619 = ~ _618;
    assign _617 = f_chg_now[2:2];
    assign _620 = _617 & _619;
    assign _630 = _620 ? _2112 : _628;
    assign _614 = f_changed_all[2:2];
    assign _615 = f_in_fetch & _614;
    assign _631 = _615 ? _630 : _1199;
    assign _899 = _877[2:2];
    assign _901 = _899 ? _631 : _1199;
    assign _606 = _602 + _2112;
    assign _4937 = _602 + _2112;
    assign _4933 = _602 == _2404;
    assign _4934 = ~ _4933;
    assign _4931 = _447[3:3];
    assign _4935 = _4931 & _4934;
    assign _4938 = _4935 ? _4937 : _602;
    assign _4928 = _447[3:3];
    assign _4929 = ~ _4928;
    assign _4927 = f_chg_now[3:3];
    assign _4930 = _4927 & _4929;
    assign _4940 = _4930 ? _2112 : _4938;
    assign _4924 = _411 == _1340;
    assign _4926 = _4924 ? _1199 : _602;
    assign _4923 = _411 == _1339;
    assign _4941 = _4923 ? _4940 : _4926;
    assign _372 = _4941;
    always @(posedge _389) begin
        if (_387)
            _602 <= _1199;
        else
            _602 <= _372;
    end
    assign _604 = _602 == _2404;
    assign _607 = _604 ? _602 : _606;
    assign _597 = _447[3:3];
    assign _598 = ~ _597;
    assign _596 = f_chg_now[3:3];
    assign _599 = _596 & _598;
    assign _609 = _599 ? _2112 : _607;
    assign _593 = f_changed_all[3:3];
    assign _594 = f_in_fetch & _593;
    assign _610 = _594 ? _609 : _1199;
    assign _896 = _877[3:3];
    assign _898 = _896 ? _610 : _1199;
    assign _902 = _898 < _901;
    assign _903 = _902 ? _901 : _898;
    assign _912 = _903 < _911;
    assign _913 = _912 ? _911 : _903;
    assign _581 = _577 + _2112;
    assign _4956 = _577 + _2112;
    assign _4952 = _577 == _2404;
    assign _4953 = ~ _4952;
    assign _4950 = _447[4:4];
    assign _4954 = _4950 & _4953;
    assign _4957 = _4954 ? _4956 : _577;
    assign _4947 = _447[4:4];
    assign _4948 = ~ _4947;
    assign _4946 = f_chg_now[4:4];
    assign _4949 = _4946 & _4948;
    assign _4959 = _4949 ? _2112 : _4957;
    assign _4943 = _411 == _1340;
    assign _4945 = _4943 ? _1199 : _577;
    assign _4942 = _411 == _1339;
    assign _4960 = _4942 ? _4959 : _4945;
    assign _373 = _4960;
    always @(posedge _389) begin
        if (_387)
            _577 <= _1199;
        else
            _577 <= _373;
    end
    assign _579 = _577 == _2404;
    assign _582 = _579 ? _577 : _581;
    assign _572 = _447[4:4];
    assign _573 = ~ _572;
    assign _571 = f_chg_now[4:4];
    assign _574 = _571 & _573;
    assign _584 = _574 ? _2112 : _582;
    assign _568 = f_changed_all[4:4];
    assign _569 = f_in_fetch & _568;
    assign _585 = _569 ? _584 : _1199;
    assign _889 = _877[4:4];
    assign _891 = _889 ? _585 : _1199;
    assign _560 = _556 + _2112;
    assign _4975 = _556 + _2112;
    assign _4971 = _556 == _2404;
    assign _4972 = ~ _4971;
    assign _4969 = _447[5:5];
    assign _4973 = _4969 & _4972;
    assign _4976 = _4973 ? _4975 : _556;
    assign _4966 = _447[5:5];
    assign _4967 = ~ _4966;
    assign _4965 = f_chg_now[5:5];
    assign _4968 = _4965 & _4967;
    assign _4978 = _4968 ? _2112 : _4976;
    assign _4962 = _411 == _1340;
    assign _4964 = _4962 ? _1199 : _556;
    assign _4961 = _411 == _1339;
    assign _4979 = _4961 ? _4978 : _4964;
    assign _374 = _4979;
    always @(posedge _389) begin
        if (_387)
            _556 <= _1199;
        else
            _556 <= _374;
    end
    assign _558 = _556 == _2404;
    assign _561 = _558 ? _556 : _560;
    assign _551 = _447[5:5];
    assign _552 = ~ _551;
    assign _550 = f_chg_now[5:5];
    assign _553 = _550 & _552;
    assign _563 = _553 ? _2112 : _561;
    assign _547 = f_changed_all[5:5];
    assign _548 = f_in_fetch & _547;
    assign _564 = _548 ? _563 : _1199;
    assign _886 = _877[5:5];
    assign _888 = _886 ? _564 : _1199;
    assign _892 = _888 < _891;
    assign _893 = _892 ? _891 : _888;
    assign _537 = _533 + _2112;
    assign _4994 = _533 + _2112;
    assign _4990 = _533 == _2404;
    assign _4991 = ~ _4990;
    assign _4988 = _447[6:6];
    assign _4992 = _4988 & _4991;
    assign _4995 = _4992 ? _4994 : _533;
    assign _4985 = _447[6:6];
    assign _4986 = ~ _4985;
    assign _4984 = f_chg_now[6:6];
    assign _4987 = _4984 & _4986;
    assign _4997 = _4987 ? _2112 : _4995;
    assign _4981 = _411 == _1340;
    assign _4983 = _4981 ? _1199 : _533;
    assign _4980 = _411 == _1339;
    assign _4998 = _4980 ? _4997 : _4983;
    assign _375 = _4998;
    always @(posedge _389) begin
        if (_387)
            _533 <= _1199;
        else
            _533 <= _375;
    end
    assign _535 = _533 == _2404;
    assign _538 = _535 ? _533 : _537;
    assign _528 = _447[6:6];
    assign _529 = ~ _528;
    assign _527 = f_chg_now[6:6];
    assign _530 = _527 & _529;
    assign _540 = _530 ? _2112 : _538;
    assign _524 = f_changed_all[6:6];
    assign _525 = f_in_fetch & _524;
    assign _541 = _525 ? _540 : _1199;
    assign _881 = _877[6:6];
    assign _883 = _881 ? _541 : _1199;
    assign _516 = _512 + _2112;
    assign _5013 = _512 + _2112;
    assign _5009 = _512 == _2404;
    assign _5010 = ~ _5009;
    assign _5007 = _447[7:7];
    assign _5011 = _5007 & _5010;
    assign _5014 = _5011 ? _5013 : _512;
    assign _5004 = _447[7:7];
    assign _5005 = ~ _5004;
    assign _5003 = f_chg_now[7:7];
    assign _5006 = _5003 & _5005;
    assign _5016 = _5006 ? _2112 : _5014;
    assign _5000 = _411 == _1340;
    assign _5002 = _5000 ? _1199 : _512;
    assign _4999 = _411 == _1339;
    assign _5017 = _4999 ? _5016 : _5002;
    assign _376 = _5017;
    always @(posedge _389) begin
        if (_387)
            _512 <= _1199;
        else
            _512 <= _376;
    end
    assign _514 = _512 == _2404;
    assign _517 = _514 ? _512 : _516;
    assign _507 = _447[7:7];
    assign _508 = ~ _507;
    assign _506 = f_chg_now[7:7];
    assign _509 = _506 & _508;
    assign _519 = _509 ? _2112 : _517;
    assign _503 = f_changed_all[7:7];
    assign _504 = f_in_fetch & _503;
    assign _520 = _504 ? _519 : _1199;
    assign _877 = _873[23:16];
    assign _878 = _877[7:7];
    assign _880 = _878 ? _520 : _1199;
    assign _884 = _880 < _883;
    assign _885 = _884 ? _883 : _880;
    assign _894 = _885 < _893;
    assign _895 = _894 ? _893 : _885;
    assign _914 = _895 < _913;
    assign _915 = _914 ? _913 : _895;
    assign _916 = { _1242,
                    _915 };
    assign _5020 = f_beat == _2112;
    assign _5021 = _5020 ? _381 : _425;
    assign _5018 = _411 == _1339;
    assign _5022 = _5018 ? _5021 : _425;
    assign _377 = _5022;
    always @(posedge _389) begin
        if (_387)
            _425 <= _415;
        else
            _425 <= _377;
    end
    assign _492 = f_beat == _2112;
    assign _493 = f_in_fetch & _492;
    assign _494 = _493 ? _381 : _425;
    assign _5025 = f_beat == _2099;
    assign _5026 = _5025 ? _381 : _422;
    assign _5023 = _411 == _1339;
    assign _5027 = _5023 ? _5026 : _422;
    assign _378 = _5027;
    always @(posedge _389) begin
        if (_387)
            _422 <= _415;
        else
            _422 <= _378;
    end
    assign _488 = f_beat == _2099;
    assign _489 = f_in_fetch & _488;
    assign _490 = _489 ? _381 : _422;
    assign _5030 = f_beat == _2410;
    assign _5031 = _5030 ? _381 : _419;
    assign _5028 = _411 == _1339;
    assign _5032 = _5028 ? _5031 : _419;
    assign _379 = _5032;
    always @(posedge _389) begin
        if (_387)
            _419 <= _415;
        else
            _419 <= _379;
    end
    assign _484 = f_beat == _2410;
    assign _485 = f_in_fetch & _484;
    assign _486 = _485 ? _381 : _419;
    assign _381 = ram_rec_rdata;
    assign _480 = f_beat == _2100;
    assign _481 = f_in_fetch & _480;
    assign _482 = _481 ? _381 : _416;
    assign _495 = { _482,
                    _486,
                    _490,
                    _494 };
    assign _873 = _495[287:176];
    assign _874 = _873[41:26];
    assign _875 = { gnd,
                    _874 };
    assign _917 = _875 + _916;
    always @(posedge _389) begin
        if (_387)
            _920 <= _1258;
        else
            _920 <= _917;
    end
    assign gnd = 1'b0;
    assign _872 = { gnd,
                    _869 };
    assign _921 = _872 < _920;
    assign _922 = ~ _921;
    assign _926 = _922 | _925;
    assign _935 = _926 & _934;
    assign _5060 = _468 + _5096;
    assign _5056 = _468 == _1188;
    assign _5057 = ~ _5056;
    assign _5058 = _5054 & _5057;
    assign _5061 = _5058 ? _5060 : _468;
    assign _5040 = _5039[2:2];
    assign _5041 = _2242 & _5040;
    assign _5063 = _5041 ? _1298 : _5061;
    assign _5065 = _2439 ? _1298 : _5063;
    assign _382 = _5065;
    always @(posedge _389) begin
        if (_387)
            _468 <= _1298;
        else
            _468 <= _382;
    end
    assign _5077 = _465 + _5096;
    assign _5073 = _465 == _1188;
    assign _5074 = ~ _5073;
    assign _5052 = 9'b111111111;
    assign _5053 = _5045 == _5052;
    assign _5050 = 6'b111111;
    assign _5049 = _5045[5:0];
    assign _5051 = _5049 == _5050;
    assign _5044 = 9'b000000000;
    assign _5066 = 9'b000000001;
    assign _5067 = _5045 + _5066;
    assign _5069 = _2439 ? _5044 : _5067;
    assign _383 = _5069;
    always @(posedge _389) begin
        if (_387)
            _5045 <= _5044;
        else
            _5045 <= _383;
    end
    assign _5046 = _5045[2:0];
    assign _5048 = _5046 == _2404;
    assign _5042 = _819[63:62];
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
    assign _5078 = _5075 ? _5077 : _465;
    assign _5070 = _5039[1:1];
    assign _5071 = _2242 & _5070;
    assign _5080 = _5071 ? _1298 : _5078;
    assign _5082 = _2439 ? _1298 : _5080;
    assign _384 = _5082;
    always @(posedge _389) begin
        if (_387)
            _465 <= _1298;
        else
            _465 <= _384;
    end
    assign _868 = _824[25:24];
    always @* begin
        case (_868)
        0:
            _869 <= _462;
        1:
            _869 <= _465;
        2:
            _869 <= _468;
        default:
            _869 <= _468;
        endcase
    end
    assign _871 = _869 == _1188;
    assign _939 = _871 ? _938 : _935;
    always @(posedge _389) begin
        if (_387)
            _450 <= _1348;
        else
            _450 <= _434;
    end
    assign f_chg_now = _434 ^ _450;
    assign _5084 = _411 == _1340;
    assign _5086 = _5084 ? _1348 : _447;
    assign _5083 = _411 == _1339;
    assign _5087 = _5083 ? f_changed_all : _5086;
    assign _5089 = _2439 ? _1348 : _5087;
    assign _385 = _5089;
    always @(posedge _389) begin
        if (_387)
            _447 <= _1348;
        else
            _447 <= _385;
    end
    assign f_changed_all = _447 | f_chg_now;
    assign _862 = f_changed_all & f_chgmask1;
    assign _864 = _862 == _1348;
    assign _865 = ~ _864;
    assign f_chgmask1 = _824[23:16];
    assign _861 = f_chgmask1 == _1348;
    assign _866 = _861 | _865;
    assign _855 = _824[7:0];
    assign _853 = _824[15:8];
    assign vdd = 1'b1;
    assign _387 = clear;
    assign _389 = clock;
    assign _391 = pins_in;
    always @(posedge _389) begin
        if (_387)
            _431 <= _1348;
        else
            _431 <= _391;
    end
    always @(posedge _389) begin
        if (_387)
            _434 <= _1348;
        else
            _434 <= _431;
    end
    assign _854 = _434 ^ _853;
    assign _856 = _854 & _855;
    assign _858 = _856 == _1348;
    assign _824 = _426[287:176];
    assign f_valid1 = _824[111:111];
    assign _859 = f_valid1 & _858;
    assign _867 = _859 & _866;
    assign _940 = _867 & _939;
    assign _945 = _940 & _944;
    assign _984 = _945 & _983;
    assign _985 = f_in_eval & _984;
    assign _989 = _985 & _988;
    assign f_fire1 = _989 & _851;
    assign _1133 = f_fire1 ? _1339 : _1131;
    assign f_winner = f_fire0 ? _3137 : _1133;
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
    assign _5039 = _2241 ? _5038 : _5037;
    assign _5090 = _5039[0:0];
    assign _2240 = f_beat == _2100;
    assign f_in_fetch = _411 == _1339;
    assign _2241 = f_in_fetch & _2240;
    assign _2242 = _2241 | _1315;
    assign _5091 = _2242 & _5090;
    assign _5100 = _5091 ? _1298 : _5098;
    assign _5102 = _2439 ? _1298 : _5100;
    assign _392 = _5102;
    always @(posedge _389) begin
        if (_387)
            _462 <= _1298;
        else
            _462 <= _392;
    end
    assign _2493 = _819[33:32];
    always @* begin
        case (_2493)
        0:
            _2494 <= _462;
        1:
            _2494 <= _465;
        2:
            _2494 <= _468;
        default:
            _2494 <= _468;
        endcase
    end
    assign _2492 = _819[49:34];
    assign _2495 = _2492 < _2494;
    assign _819 = _426[63:0];
    assign _2490 = _819[31:31];
    assign _2488 = ~ _1315;
    assign _2489 = f_in_eval & _2488;
    assign _2491 = _2489 & _2490;
    assign _2496 = _2491 & _2495;
    assign _2501 = _2496 & _2500;
    assign _2509 = _2501 | f_unexp_now;
    assign f_viol_now = _2509 | f_amb_now;
    assign _5108 = f_viol_now ? _5107 : f_beat;
    assign _5111 = _1315 ? _5110 : _5108;
    assign _5104 = _411 == _1340;
    assign _5112 = _5104 ? _5111 : f_beat;
    assign _5103 = _411 == _1339;
    assign _5115 = _5103 ? _5114 : _5112;
    assign _5117 = _2439 ? _1199 : _5115;
    assign _393 = _5117;
    always @(posedge _389) begin
        if (_387)
            f_beat <= _1199;
        else
            f_beat <= _393;
    end
    assign _5120 = f_beat == _2100;
    assign _5121 = _5120 ? _381 : _416;
    assign _5118 = _411 == _1339;
    assign _5122 = _5118 ? _5121 : _416;
    assign _394 = _5122;
    always @(posedge _389) begin
        if (_387)
            _416 <= _415;
        else
            _416 <= _394;
    end
    assign _426 = { _416,
                    _419,
                    _422,
                    _425 };
    assign _427 = _426[175:64];
    assign f_valid0 = _427[111:111];
    assign _441 = f_valid0 & _440;
    assign _458 = _441 & _457;
    assign _707 = _458 & _706;
    assign _764 = _707 & _763;
    assign _808 = _764 & _807;
    assign f_in_eval = _411 == _1340;
    assign _809 = f_in_eval & _808;
    assign _818 = _809 & _817;
    assign f_fire0 = _818 & _851;
    assign _1219 = f_fire0 | f_fire1;
    assign _1220 = _1219 | f_fire2;
    assign _1315 = _1220 | f_fire3;
    assign _5141 = _1315 ? _5140 : _5138;
    assign _5126 = _411 == _2513;
    assign _5128 = _5126 ? _3137 : _411;
    assign _5124 = _411 == _1340;
    assign _5142 = _5124 ? _5141 : _5128;
    assign _5123 = _411 == _1339;
    assign _5145 = _5123 ? _5144 : _5142;
    assign _396 = host_stop;
    assign _5147 = _396 ? _3137 : _5145;
    assign _5149 = _2439 ? _1339 : _5147;
    assign _397 = _5149;
    always @(posedge _389) begin
        if (_387)
            _411 <= _3137;
        else
            _411 <= _397;
    end
    assign _1373 = _411 == _3137;
    assign _399 = host_verify;
    assign _3294 = _399 & _1373;
    assign _3296 = _3294 & _3295;
    assign _5151 = _3296 ? _2361 : f_sweeping;
    assign _5161 = f_sweeping ? _5160 : _5151;
    assign _400 = _5161;
    always @(posedge _389) begin
        if (_387)
            f_sweeping <= _1191;
        else
            f_sweeping <= _400;
    end
    assign _5174 = f_sweeping ? _5173 : _5167;
    assign _401 = _5174;
    always @(posedge _389) begin
        if (_387)
            f_image_valid <= _1191;
        else
            f_image_valid <= _401;
    end
    assign _403 = host_start;
    assign _2438 = _403 & f_image_valid;
    assign _2439 = _2438 & _2389;
    assign _5198 = _2439 ? _1348 : _5196;
    assign _404 = _5198;
    always @(posedge _389) begin
        if (_387)
            f_pout <= _1348;
        else
            f_pout <= _404;
    end
    assign _3219 = f_pout[7:7];
    assign _406 = host_pin_src;
    assign _3215 = _406[23:21];
    always @* begin
        case (_3215)
        0:
            _3226 <= _3219;
        1:
            _3226 <= f_lane0_out;
        2:
            _3226 <= _3220;
        3:
            _3226 <= _3221;
        4:
            _3226 <= _3223;
        5:
            _3226 <= f_lane1_out;
        6:
            _3226 <= _3224;
        default:
            _3226 <= _3225;
        endcase
    end
    assign _3290 = { _3226,
                     _3235,
                     _3244,
                     _3253,
                     _3262,
                     _3271,
                     _3280,
                     _3289 };
    assign _5200 = _3290 & _5199;
    assign pins_out = _5200;
    assign pins_oe = _3293;
    assign st_running = _3150;
    assign st_in_entry = f_in_fetch;
    assign st_cur_loc = _1323;
    assign st_accepting = _3149;
    assign st_taken = _3147;
    assign st_taken_edge = _3144;
    assign st_viol = _3141;
    assign st_viol_kind = _3138;
    assign st_timestamp = ts_reg;
    assign st_tx_full = _2169;
    assign st_tx_empty = _723;
    assign st_rx_data = _3133;
    assign st_rx_empty = _2924;
    assign st_vlog_data = _2922;
    assign st_vlog_empty = _2537;
    assign st_cov_rdata = _2545;
    assign st_irq = _2541;
    assign st_halted_viol = _2474;
    assign st_rx_overflow = _2467;
    assign st_vlog_overflow = _2449;
    assign st_cov_overrun = _2442;
    assign st_host_err = _2423;
    assign st_host_err_cause = _2428;
    assign st_lane_active = _2368;
    assign st_image_valid = f_image_valid;
    assign st_verify_busy = f_sweeping;
    assign st_tx_collision = _2360;
    assign st_drops = _2310;
    assign st_lane_status = _2164;
    assign st_pkt_busy = _248;
    assign st_pkt_rdata = _2054;
    assign st_pkt_cnt = _2048;
    assign st_spec_locs = _1396;
    assign ram_rec_addr = _2047;
    assign ram_rec_re = _2030;
    assign ram_rec_we = _1964;
    assign ram_rec_wdata = _1963;
    assign ram_cov_addr = _1392;
    assign ram_cov_re = _1387;
    assign ram_cov_we = _1384;
    assign ram_cov_wdata = _1371;

endmodule
