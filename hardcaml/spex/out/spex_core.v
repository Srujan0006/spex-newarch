module spex_core (
    host_cov_wdata,
    host_cov_addr,
    host_rec_wdata,
    host_pkt_wdata,
    host_rec_waddr,
    host_drop_clear,
    host_pkt_addr,
    host_pkt_we,
    host_pkt_req,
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
    host_pkt1_len,
    host_lane1_stuff_len,
    host_lane1_frame_bits,
    host_lane1_len_max,
    host_lane1_skip,
    host_lane1_len_en,
    host_pkt1_start,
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
    ram_rec_be,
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
    input [11:0] host_pkt_addr;
    input host_pkt_we;
    input host_pkt_req;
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
    input [11:0] host_pkt1_len;
    input [2:0] host_lane1_stuff_len;
    input [15:0] host_lane1_frame_bits;
    input [3:0] host_lane1_len_max;
    input [5:0] host_lane1_skip;
    input host_lane1_len_en;
    input [11:0] host_pkt1_start;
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
    output [15:0] ram_rec_be;
    output [7:0] ram_cov_addr;
    output ram_cov_re;
    output ram_cov_we;
    output [31:0] ram_cov_wdata;

    wire [11:0] _1367;
    wire _1364;
    wire _1365;
    wire [11:0] _1366;
    wire _1368;
    wire [11:0] _1369;
    wire [11:0] _1370;
    wire [11:0] _1356;
    wire [11:0] _1213;
    wire [11:0] _1210;
    wire [12:0] _1207;
    wire [9:0] _1204;
    wire [12:0] _1205;
    wire [12:0] _1206;
    wire [2:0] _1200;
    reg [2:0] _1180;
    wire [2:0] _1;
    reg [2:0] _1201;
    wire [12:0] _1202;
    wire [12:0] _1187;
    wire [12:0] _1186;
    wire [15:0] _1181;
    wire _1185;
    wire [12:0] _1188;
    wire [12:0] _2;
    reg [12:0] _1197;
    wire _1203;
    wire [12:0] _1208;
    wire [12:0] _1194;
    wire _1209;
    wire [11:0] _1212;
    wire _1192;
    wire [15:0] _1189;
    wire _1190;
    wire _3;
    reg _1193;
    wire [11:0] _1214;
    wire [11:0] _4;
    reg [11:0] _1357;
    wire [11:0] _1217;
    reg [1:0] _1183;
    reg [15:0] _1184;
    wire [15:0] _1215;
    wire _1216;
    wire [11:0] _1219;
    wire [11:0] _5;
    reg [11:0] _1354;
    wire _1358;
    wire _1359;
    wire [11:0] _1360;
    wire [11:0] _1351;
    wire _1361;
    wire [11:0] _1362;
    wire [7:0] _1349;
    wire _1350;
    wire [11:0] _1363;
    wire [7:0] _1347;
    wire [7:0] _1346;
    wire [1:0] _1341;
    wire [1:0] _1340;
    wire _1329;
    wire _1321;
    wire _1330;
    wire _6;
    reg _1339;
    wire [1:0] _1342;
    wire [6:0] _1336;
    wire [8:0] _1343;
    wire [7:0] _1334;
    wire [8:0] _1335;
    wire [8:0] _1344;
    wire _1345;
    wire [7:0] _1348;
    wire [31:0] _1371;
    wire [31:0] _8;
    wire [31:0] _1372;
    wire _1385;
    wire _1383;
    wire _1378;
    wire _1376;
    wire _1375;
    wire _1377;
    wire _1379;
    wire f_host_cov_we;
    wire _1387;
    wire _1386;
    wire _1388;
    wire [7:0] _12;
    reg [7:0] _1392;
    wire [7:0] _14;
    wire [7:0] _1389;
    wire [7:0] _1393;
    wire _1570;
    wire _1569;
    wire _1568;
    wire _1567;
    wire _1566;
    wire _1565;
    wire _1564;
    wire _1562;
    wire _1563;
    wire _1560;
    wire _1561;
    wire _1558;
    wire _1559;
    wire _1556;
    wire _1557;
    wire _1553;
    wire _1554;
    wire _1555;
    wire _1550;
    wire _1551;
    wire _1552;
    wire _1546;
    wire _1547;
    wire _1548;
    wire _1549;
    wire _1542;
    wire _1543;
    wire _1544;
    wire _1545;
    wire _1538;
    wire _1537;
    wire _1539;
    wire _1536;
    wire _1540;
    wire [3:0] _1534;
    wire _1535;
    wire _1541;
    wire [15:0] _1571;
    wire _1517;
    wire _1518;
    wire [15:0] _1573;
    wire [127:0] _18;
    wire [7:0] _1773;
    wire [7:0] _19;
    reg [7:0] f_pkt_wd0;
    wire [7:0] _1973;
    wire [7:0] _20;
    reg [7:0] f_pkt_wd1;
    wire [7:0] _22;
    wire [7:0] _1986;
    wire [7:0] _23;
    reg [7:0] _1985;
    wire [7:0] _1987;
    wire [7:0] _1988;
    wire [15:0] _1989;
    wire [31:0] _1990;
    wire [63:0] _1991;
    wire [127:0] _1992;
    wire [127:0] _1993;
    wire _1515;
    wire _1499;
    wire _1451;
    wire _1500;
    wire _1516;
    wire _1994;
    wire _1999;
    wire _2000;
    wire _1997;
    wire _1996;
    wire _1998;
    wire _2001;
    wire _1995;
    wire _2002;
    wire [1:0] _2014;
    wire [7:0] _2015;
    wire [7:0] _2012;
    wire [7:0] _28;
    wire [11:0] _1531;
    wire [11:0] _2003;
    wire [11:0] _2004;
    wire [11:0] _29;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _1532;
    wire [11:0] _1525;
    wire [11:0] _2005;
    wire [11:0] _2006;
    wire [11:0] _30;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _1526;
    wire [11:0] _1527;
    wire [11:0] _1533;
    wire [7:0] _2007;
    wire [7:0] _2008;
    wire [7:0] _2013;
    wire [7:0] _2016;
    wire [23:0] _2017;
    wire [7:0] _2044;
    wire [7:0] _2043;
    wire [7:0] _2042;
    wire [7:0] _2041;
    wire [7:0] _2040;
    wire [7:0] _2039;
    wire [7:0] _2038;
    wire [7:0] _2037;
    wire [7:0] _2036;
    wire [7:0] _2035;
    wire [7:0] _2034;
    wire [7:0] _2033;
    wire [7:0] _2032;
    wire [7:0] _2031;
    wire [7:0] _2030;
    wire [7:0] _2029;
    wire [3:0] _2027;
    wire [11:0] _2018;
    wire [11:0] _34;
    reg [11:0] _1521;
    wire [3:0] _2019;
    wire [3:0] _35;
    reg [3:0] _2028;
    reg [7:0] _2045;
    wire [7:0] _2046;
    wire [7:0] _36;
    reg [7:0] _2025;
    wire [2:0] _2083;
    wire [2:0] _2084;
    wire [2:0] _2071;
    wire [2:0] _2070;
    wire [2:0] _2072;
    wire [2:0] _2073;
    wire [2:0] _2085;
    wire [2:0] _2087;
    wire [2:0] _2089;
    wire [2:0] _39;
    reg [2:0] _2069;
    wire [7:0] _2134;
    wire [2:0] _2127;
    wire [2:0] _2115;
    wire [2:0] _2116;
    wire [2:0] _2128;
    wire [2:0] _2130;
    wire [2:0] _2132;
    wire [2:0] _40;
    reg [2:0] _2112;
    wire [7:0] _2133;
    wire [15:0] _2135;
    wire [7:0] _2163;
    wire [7:0] _2164;
    wire _2160;
    wire _2161;
    wire _2152;
    wire _2149;
    wire _2150;
    wire _2146;
    wire _2143;
    wire _2144;
    wire _2145;
    wire _2147;
    wire _2151;
    wire _2153;
    wire _2142;
    wire _2154;
    wire _2155;
    wire _2162;
    wire [7:0] _2165;
    wire [7:0] _2167;
    wire [7:0] _42;
    reg [7:0] _2158;
    wire [7:0] _2203;
    wire _2199;
    wire _2200;
    wire _2191;
    wire _2188;
    wire _2189;
    wire _2185;
    wire _2182;
    wire _2183;
    wire _2184;
    wire _2186;
    wire _2190;
    wire _2192;
    wire _2141;
    wire _2180;
    wire _2181;
    wire _2193;
    wire _2194;
    wire _2201;
    wire [7:0] _2204;
    wire [7:0] _2206;
    wire [7:0] _43;
    reg [7:0] _2197;
    wire [7:0] _2246;
    wire _2242;
    wire _2243;
    wire _2236;
    wire _2237;
    wire _2244;
    wire [7:0] _2247;
    wire [7:0] _2249;
    wire [7:0] _44;
    reg [7:0] _2240;
    wire [7:0] _2261;
    wire _2257;
    wire _2258;
    wire _2259;
    wire [7:0] _2262;
    wire [7:0] _2264;
    wire [7:0] _45;
    reg [7:0] _2255;
    wire [7:0] _2277;
    wire _2273;
    wire _2274;
    wire _2275;
    wire [7:0] _2278;
    wire _47;
    wire [7:0] _2280;
    wire [7:0] _48;
    reg [7:0] _2271;
    wire [39:0] _2281;
    wire _2332;
    wire _2294;
    wire _2328;
    wire _2333;
    wire _2335;
    wire _50;
    reg _2331;
    wire [1:0] _2339;
    wire [2:0] _2400;
    wire [2:0] _2402;
    wire [2:0] _55;
    reg [2:0] _2399;
    wire _2395;
    wire [2:0] _2385;
    wire [2:0] _2381;
    wire [2:0] _2382;
    wire [2:0] _2386;
    wire [2:0] _2377;
    wire [2:0] _2376;
    wire [2:0] _2378;
    wire [2:0] _2375;
    wire [2:0] _2379;
    wire [2:0] _2387;
    wire [11:0] _58;
    wire [12:0] _1974;
    wire _1975;
    wire _1976;
    wire _60;
    wire _2403;
    wire _61;
    reg _1514;
    wire _2404;
    wire _2405;
    wire _62;
    reg _2022;
    wire _1505;
    wire _1506;
    wire _1502;
    wire _1503;
    wire _1501;
    wire _1504;
    wire _1507;
    wire f_pkt_gh;
    wire _2408;
    wire _1981;
    wire _1979;
    wire _1980;
    wire _1982;
    wire _2410;
    wire _2412;
    wire _63;
    reg _1510;
    wire _2413;
    wire _64;
    wire _1977;
    wire _1978;
    wire _2370;
    wire _66;
    wire _2366;
    wire _2367;
    wire _2368;
    wire _2369;
    wire _2371;
    wire _2372;
    wire _2361;
    wire _2362;
    wire _2363;
    wire _2353;
    wire _2354;
    wire [1:0] _68;
    wire _2351;
    wire _2352;
    wire _2355;
    wire _2364;
    wire _69;
    reg _1333;
    wire _2347;
    wire _2346;
    wire _2348;
    wire _2344;
    wire _71;
    wire _73;
    wire _2343;
    wire _2345;
    wire _2349;
    wire _2341;
    wire _2340;
    wire _2342;
    wire _2350;
    wire _2365;
    wire _2373;
    wire [2:0] _2388;
    wire _2390;
    wire _2391;
    wire _2396;
    wire _2415;
    wire _75;
    wire _2417;
    wire _76;
    reg _2394;
    wire [7:0] _78;
    reg [7:0] _1328;
    wire [7:0] _1325;
    wire _2266;
    wire _2267;
    wire _2418;
    wire _2419;
    wire _79;
    reg _1320;
    wire _81;
    wire _1317;
    wire _2265;
    wire _2268;
    wire _2426;
    wire _2428;
    wire _82;
    reg _2424;
    wire _2252;
    wire _2433;
    wire _2435;
    wire _84;
    reg _2431;
    wire _2436;
    wire f_pkt_drop1;
    wire _86;
    wire _2438;
    wire f_pkt_drop0;
    wire _87;
    wire _2445;
    wire _2443;
    wire _2234;
    wire _2227;
    wire _2235;
    wire _2178;
    wire _2174;
    wire _2179;
    wire _2440;
    wire _88;
    wire _2441;
    wire _2442;
    wire _2444;
    wire _2446;
    wire _2451;
    wire _2453;
    wire _89;
    reg _2449;
    wire _2457;
    wire _2458;
    wire _2463;
    wire _93;
    wire _2465;
    wire _2467;
    wire _94;
    reg _2461;
    wire _2496;
    wire _2498;
    wire _2494;
    wire _2500;
    wire _2501;
    wire _2502;
    wire _2469;
    wire _2503;
    wire _2505;
    wire _95;
    reg _2456;
    wire _2520;
    wire [4:0] _97;
    wire [5:0] _2513;
    wire _2514;
    wire _2515;
    wire _99;
    wire _2516;
    wire [4:0] _2508;
    wire [4:0] _2506;
    wire [4:0] _101;
    wire _2507;
    wire [4:0] _2509;
    wire [5:0] _2510;
    wire _2511;
    wire _2512;
    wire _2517;
    wire _2521;
    wire _2522;
    wire _2523;
    wire [31:0] _104;
    wire [31:0] _2526;
    wire _2524;
    wire _2525;
    wire [31:0] _2527;
    wire _2901;
    wire _2902;
    wire [47:0] _2899;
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
    wire _2877;
    wire _2878;
    reg [47:0] _2879;
    wire _2871;
    wire _2872;
    reg [47:0] _2873;
    wire _2865;
    wire _2866;
    reg [47:0] _2867;
    wire [2:0] _2534;
    wire [2:0] _2535;
    wire [2:0] _107;
    reg [2:0] _2532;
    wire _2859;
    wire _2860;
    wire [2:0] _2826;
    wire [28:0] _2543;
    wire [28:0] _2542;
    wire [28:0] _2545;
    wire [28:0] _2546;
    wire [2:0] _2539;
    wire _2541;
    wire [28:0] _2547;
    wire [28:0] _108;
    reg [28:0] ts_hi_m1;
    wire [28:0] _2824;
    wire [2:0] _2565;
    wire _2561;
    wire _2562;
    wire _2559;
    wire _2563;
    wire [2:0] _2566;
    wire _2556;
    wire _2557;
    wire _2554;
    wire _2553;
    wire _2555;
    wire _2558;
    wire [2:0] _2568;
    wire _2549;
    wire [2:0] _2569;
    wire [2:0] _109;
    reg [2:0] _2552;
    wire _2815;
    wire [2:0] _2817;
    wire [2:0] _2586;
    wire _2582;
    wire _2583;
    wire _2580;
    wire _2584;
    wire [2:0] _2587;
    wire _2577;
    wire _2578;
    wire _2575;
    wire _2574;
    wire _2576;
    wire _2579;
    wire [2:0] _2589;
    wire _2570;
    wire [2:0] _2590;
    wire [2:0] _110;
    reg [2:0] _2573;
    wire _2812;
    wire [2:0] _2814;
    wire [2:0] _2818;
    wire [2:0] _2607;
    wire _2603;
    wire _2604;
    wire _2601;
    wire _2605;
    wire [2:0] _2608;
    wire _2598;
    wire _2599;
    wire _2596;
    wire _2595;
    wire _2597;
    wire _2600;
    wire [2:0] _2610;
    wire _2591;
    wire [2:0] _2611;
    wire [2:0] _111;
    reg [2:0] _2594;
    wire _2808;
    wire [2:0] _2810;
    wire [2:0] _2628;
    wire _2624;
    wire _2625;
    wire _2622;
    wire _2626;
    wire [2:0] _2629;
    wire _2619;
    wire _2620;
    wire _2617;
    wire _2616;
    wire _2618;
    wire _2621;
    wire [2:0] _2631;
    wire _2612;
    wire [2:0] _2632;
    wire [2:0] _112;
    reg [2:0] _2615;
    wire _2805;
    wire [2:0] _2807;
    wire [2:0] _2811;
    wire [2:0] _2819;
    wire [2:0] _2649;
    wire _2645;
    wire _2646;
    wire _2643;
    wire _2647;
    wire [2:0] _2650;
    wire _2640;
    wire _2641;
    wire _2638;
    wire _2637;
    wire _2639;
    wire _2642;
    wire [2:0] _2652;
    wire _2633;
    wire [2:0] _2653;
    wire [2:0] _113;
    reg [2:0] _2636;
    wire _2800;
    wire [2:0] _2802;
    wire [2:0] _2670;
    wire _2666;
    wire _2667;
    wire _2664;
    wire _2668;
    wire [2:0] _2671;
    wire _2661;
    wire _2662;
    wire _2659;
    wire _2658;
    wire _2660;
    wire _2663;
    wire [2:0] _2673;
    wire _2654;
    wire [2:0] _2674;
    wire [2:0] _114;
    reg [2:0] _2657;
    wire _2797;
    wire [2:0] _2799;
    wire [2:0] _2803;
    wire [2:0] _2691;
    wire _2687;
    wire _2688;
    wire _2685;
    wire _2689;
    wire [2:0] _2692;
    wire _2682;
    wire _2683;
    wire _2680;
    wire _2679;
    wire _2681;
    wire _2684;
    wire [2:0] _2694;
    wire _2675;
    wire [2:0] _2695;
    wire [2:0] _115;
    reg [2:0] _2678;
    wire _2793;
    wire [2:0] _2795;
    wire [2:0] _2712;
    wire _2708;
    wire _2709;
    wire _2706;
    wire _2710;
    wire [2:0] _2713;
    wire _2703;
    wire _2704;
    wire _2701;
    wire _2700;
    wire _2702;
    wire _2705;
    wire [2:0] _2715;
    wire _2696;
    wire [2:0] _2716;
    wire [2:0] _116;
    reg [2:0] _2699;
    wire _2790;
    wire [2:0] _2792;
    wire [2:0] _2796;
    wire [2:0] _2804;
    wire [2:0] _2820;
    wire _2785;
    wire _2784;
    wire _2786;
    wire _2782;
    wire _2781;
    wire _2783;
    wire _2787;
    wire _2778;
    wire _2777;
    wire _2779;
    wire _2775;
    wire _2774;
    wire _2776;
    wire _2780;
    wire _2788;
    wire [2:0] _2821;
    wire _2763;
    wire _2762;
    wire _2764;
    wire [2:0] _2766;
    wire _2758;
    wire _2757;
    wire _2759;
    wire [2:0] _2761;
    wire _2767;
    wire [2:0] _2768;
    wire _2751;
    wire _2750;
    wire _2752;
    wire [2:0] _2754;
    wire _2746;
    wire _2745;
    wire _2747;
    wire [2:0] _2749;
    wire _2755;
    wire [2:0] _2756;
    wire _2769;
    wire [2:0] _2770;
    wire _2737;
    wire _2736;
    wire _2738;
    wire [2:0] _2740;
    wire _2732;
    wire _2731;
    wire _2733;
    wire [2:0] _2735;
    wire _2741;
    wire [2:0] _2742;
    wire _2725;
    wire _2724;
    wire _2726;
    wire [2:0] _2728;
    wire _2720;
    wire _2719;
    wire _2721;
    wire [2:0] _2723;
    wire _2729;
    wire [2:0] _2730;
    wire _2743;
    wire [2:0] _2744;
    wire _2771;
    wire [2:0] _2772;
    wire [2:0] _2773;
    wire [2:0] _2822;
    wire [2:0] _2717;
    wire _2823;
    wire [28:0] _2825;
    wire [31:0] _2827;
    wire [47:0] _2831;
    reg [47:0] _2834;
    wire [47:0] _117;
    reg [47:0] _2861;
    wire [2:0] _2854;
    wire [3:0] _2843;
    wire [3:0] _2844;
    wire [3:0] _2842;
    wire [3:0] _2845;
    wire [3:0] _2250;
    wire _2251;
    wire _2528;
    reg _2837;
    wire _118;
    wire _2529;
    wire _2840;
    wire [3:0] _2846;
    reg [3:0] _2849;
    wire [3:0] _119;
    wire _2519;
    wire _2838;
    wire _121;
    wire _2839;
    wire [2:0] _2855;
    wire [2:0] _122;
    reg [2:0] _2852;
    reg [47:0] _2904;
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
    wire [4:0] _2949;
    wire _2950;
    wire _2951;
    reg [7:0] _2952;
    wire [4:0] _2943;
    wire _2944;
    wire _2945;
    reg [7:0] _2946;
    wire [4:0] _2937;
    wire _2938;
    wire _2939;
    reg [7:0] _2940;
    wire _2932;
    wire _2933;
    reg [7:0] _2934;
    wire [4:0] _2913;
    wire [4:0] _2914;
    wire [4:0] _125;
    reg [4:0] _2911;
    wire _2926;
    wire _2927;
    reg [7:0] _2928;
    wire [4:0] _2921;
    wire [4:0] _2922;
    wire [4:0] _126;
    reg [4:0] _2919;
    reg [7:0] _3115;
    wire [31:0] _3116;
    wire [31:0] _3117;
    wire [31:0] _130;
    reg [31:0] ts_reg;
    wire [1:0] _3119;
    wire [1:0] _2828;
    wire [1:0] _2830;
    reg [1:0] _3120;
    reg _3123;
    reg [1:0] _3126;
    reg _3129;
    wire _3130;
    wire _3131;
    wire _3132;
    wire [7:0] _3273;
    wire [7:0] _3274;
    wire [7:0] _3154;
    wire [7:0] _3152;
    wire [7:0] _3151;
    wire [7:0] _3150;
    wire [7:0] _3149;
    reg [7:0] _3153;
    wire [7:0] _3155;
    wire [7:0] _3156;
    wire [7:0] _3147;
    wire [7:0] _3148;
    wire [7:0] _3157;
    wire [7:0] _3191;
    wire [7:0] _3192;
    wire [7:0] _3194;
    wire [7:0] _3196;
    wire [7:0] _140;
    reg [7:0] f_poe;
    wire [7:0] _3275;
    wire [7:0] _143;
    wire [7:0] _5185;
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
    wire _3219;
    wire [2:0] _3218;
    reg _3226;
    wire _3216;
    wire _3215;
    wire _3213;
    wire _3214;
    wire _3212;
    wire _3211;
    wire _3210;
    wire [2:0] _3209;
    reg _3217;
    wire _3207;
    wire _3206;
    wire _3204;
    wire _3205;
    wire _3203;
    wire _3202;
    wire [2:0] _5177;
    wire _5174;
    wire [1:0] _5175;
    wire [3:0] _5176;
    wire [6:0] _5178;
    wire [7:0] _5179;
    wire [7:0] _5180;
    wire _3188;
    wire _3187;
    wire _3186;
    wire _3184;
    wire _3185;
    wire _3182;
    wire _3183;
    wire _3179;
    wire _3180;
    wire _3181;
    wire _3176;
    wire _3177;
    wire _3178;
    wire _3173;
    wire _3172;
    wire _3174;
    wire _3171;
    wire _3175;
    wire [7:0] _3189;
    wire _3158;
    wire _3164;
    wire [7:0] _3190;
    wire [7:0] _5172;
    wire [7:0] _5168;
    wire [7:0] _5166;
    wire [7:0] _5165;
    wire [7:0] _5164;
    wire [7:0] _5163;
    reg [7:0] _5167;
    wire [7:0] _5169;
    wire [7:0] _5170;
    wire [7:0] _3145;
    wire [7:0] _3143;
    wire [7:0] _3142;
    wire [7:0] _3141;
    wire [7:0] _3140;
    reg [7:0] _3144;
    wire [7:0] _3146;
    wire [7:0] _5161;
    wire [7:0] _5162;
    wire [7:0] _5171;
    wire [7:0] _5173;
    wire [7:0] _5181;
    wire _3134;
    wire _3135;
    wire _3136;
    wire [7:0] _5182;
    wire [6:0] _2358;
    wire _2359;
    wire [6:0] _2356;
    wire _2357;
    wire _2360;
    wire [31:0] _145;
    wire [31:0] _5154;
    wire [31:0] _3387;
    wire [30:0] _3385;
    wire [31:0] _3386;
    wire [31:0] _3388;
    wire [30:0] _3382;
    wire [31:0] _3383;
    wire [30:0] _3375;
    wire [31:0] _3376;
    wire [31:0] _3378;
    wire [30:0] _3372;
    wire [31:0] _3373;
    wire [30:0] _3365;
    wire [31:0] _3366;
    wire [31:0] _3368;
    wire [30:0] _3362;
    wire [31:0] _3363;
    wire [30:0] _3355;
    wire [31:0] _3356;
    wire [31:0] _3358;
    wire [30:0] _3352;
    wire [31:0] _3353;
    wire [30:0] _3345;
    wire [31:0] _3346;
    wire [31:0] _3348;
    wire [30:0] _3342;
    wire [31:0] _3343;
    wire [30:0] _3335;
    wire [31:0] _3336;
    wire [31:0] _3338;
    wire [30:0] _3332;
    wire [31:0] _3333;
    wire [30:0] _3325;
    wire [31:0] _3326;
    wire [31:0] _3328;
    wire [30:0] _3322;
    wire [31:0] _3323;
    wire [30:0] _3315;
    wire [31:0] _3316;
    wire [31:0] _3318;
    wire [30:0] _3312;
    wire [31:0] _3313;
    wire [7:0] _3306;
    wire [7:0] _3305;
    wire [7:0] _3304;
    wire [7:0] _3303;
    wire [7:0] _3302;
    wire [7:0] _3301;
    wire [7:0] _3300;
    wire [7:0] _3299;
    wire [7:0] _3298;
    wire [7:0] _3297;
    wire [7:0] _3296;
    wire [7:0] _3295;
    wire [7:0] _3294;
    wire [7:0] _3293;
    wire [7:0] _3292;
    wire [7:0] _3291;
    wire [12:0] _3288;
    wire [12:0] _3289;
    wire [3:0] _3290;
    reg [7:0] _3307;
    wire [23:0] _3287;
    wire [31:0] _3308;
    wire _3285;
    wire _3286;
    wire [31:0] _3390;
    wire [31:0] _3283;
    wire [31:0] _3391;
    wire [31:0] _146;
    reg [31:0] _3281;
    wire [31:0] _3309;
    wire _3310;
    wire [31:0] _3319;
    wire _3320;
    wire [31:0] _3329;
    wire _3330;
    wire [31:0] _3339;
    wire _3340;
    wire [31:0] _3349;
    wire _3350;
    wire [31:0] _3359;
    wire _3360;
    wire [31:0] _3369;
    wire _3370;
    wire [31:0] _3379;
    wire _3380;
    wire [31:0] _3389;
    wire [31:0] _5155;
    wire f_sw_match;
    wire _5157;
    wire _5159;
    wire _5148;
    wire _5149;
    wire _5151;
    wire _5153;
    wire [12:0] _3395;
    wire [12:0] _3393;
    wire [12:0] _3396;
    wire [12:0] _147;
    reg [12:0] f_sw_cnt;
    wire f_sw_last;
    wire _5144;
    wire _149;
    wire _5138;
    wire _5139;
    wire _5140;
    wire _5141;
    wire _5146;
    wire _3277;
    wire [1:0] _5130;
    wire [1:0] _5126;
    wire [1:0] _2495;
    wire _5117;
    wire [1:0] _5119;
    wire _5116;
    wire [1:0] _5121;
    wire _5115;
    wire [1:0] _5123;
    wire [1:0] _5124;
    wire [7:0] _1311;
    wire _1313;
    wire _1304;
    wire [15:0] _1299;
    wire _1300;
    wire _1301;
    wire _1298;
    wire _1302;
    wire _1305;
    wire [3:0] _1295;
    wire _1297;
    wire _1306;
    wire _1293;
    wire _1289;
    wire _1290;
    wire _1287;
    wire _1291;
    wire _1294;
    wire _1285;
    reg [2:0] _1179;
    wire [15:0] _1280;
    wire _1281;
    wire _1278;
    wire _1282;
    wire _1276;
    wire _1283;
    wire _1286;
    wire [1:0] _1275;
    reg _1307;
    wire _1274;
    wire _1308;
    wire _1271;
    wire [3:0] _1269;
    reg _1270;
    wire _1272;
    wire [15:0] _1264;
    wire _1266;
    wire [16:0] _1259;
    wire [15:0] _1255;
    wire [16:0] _1256;
    wire [16:0] _1257;
    reg [16:0] _1260;
    wire _1261;
    wire _1262;
    wire [15:0] _1251;
    wire _1253;
    wire _1168;
    wire [2:0] _1170;
    wire _1165;
    wire [2:0] _1167;
    wire _1171;
    wire [2:0] _1172;
    wire _1160;
    wire [2:0] _1162;
    wire _1157;
    wire [2:0] _1159;
    wire _1163;
    wire [2:0] _1164;
    wire _1173;
    wire [2:0] _1174;
    wire _1150;
    wire [2:0] _1152;
    wire _1147;
    wire [2:0] _1149;
    wire _1153;
    wire [2:0] _1154;
    wire _1142;
    wire [2:0] _1144;
    wire [7:0] _1138;
    wire _1139;
    wire [2:0] _1141;
    wire _1145;
    wire [2:0] _1146;
    wire _1155;
    wire [2:0] _1156;
    wire _1175;
    wire [2:0] _1176;
    wire [13:0] _1243;
    wire [16:0] _1244;
    wire [111:0] _1137;
    wire [15:0] _1241;
    wire [16:0] _1242;
    wire [16:0] _1245;
    reg [16:0] _1248;
    wire [16:0] _1240;
    wire _1249;
    wire _1250;
    wire _1254;
    wire _1263;
    wire [1:0] _1182;
    reg [15:0] _1237;
    wire _1239;
    wire _1267;
    wire [7:0] _1231;
    wire _1233;
    wire _1234;
    wire _1230;
    wire _1235;
    wire [7:0] _1224;
    wire [7:0] _1222;
    wire [7:0] _1223;
    wire [7:0] _1225;
    wire _1227;
    wire _1228;
    wire _1236;
    wire _1268;
    wire _1273;
    wire _1309;
    wire _1310;
    wire _1314;
    wire f_fire3;
    wire [7:0] _816;
    wire _818;
    wire _804;
    wire _800;
    wire _801;
    wire _798;
    wire _802;
    wire _805;
    wire [3:0] _795;
    wire _797;
    wire _806;
    wire _793;
    wire _789;
    wire _790;
    wire _787;
    wire _791;
    wire _794;
    wire _785;
    reg [2:0] _779;
    wire [15:0] _780;
    wire _781;
    wire _775;
    wire _782;
    wire _773;
    wire _783;
    wire _786;
    wire [1:0] _772;
    reg _807;
    wire _771;
    wire _808;
    wire _763;
    wire [3:0] _709;
    reg _762;
    wire _764;
    wire [15:0] _704;
    wire _706;
    wire [15:0] _695;
    wire [16:0] _696;
    wire [16:0] _697;
    reg [16:0] _700;
    wire _701;
    wire _702;
    wire [15:0] _691;
    wire _693;
    wire _657;
    wire [2:0] _677;
    wire _636;
    wire [2:0] _656;
    wire _678;
    wire [2:0] _679;
    wire _613;
    wire [2:0] _633;
    wire _592;
    wire [2:0] _612;
    wire _634;
    wire [2:0] _635;
    wire _680;
    wire [2:0] _681;
    wire _567;
    wire [2:0] _587;
    wire _546;
    wire [2:0] _566;
    wire _588;
    wire [2:0] _589;
    wire _523;
    wire [2:0] _543;
    wire [7:0] _501;
    wire _502;
    wire [2:0] _522;
    wire _544;
    wire [2:0] _545;
    wire _590;
    wire [2:0] _591;
    wire _682;
    wire [2:0] _683;
    wire [16:0] _684;
    wire [111:0] _497;
    wire [15:0] _498;
    wire [16:0] _499;
    wire [16:0] _685;
    reg [16:0] _688;
    wire [16:0] _474;
    wire _689;
    wire _690;
    wire _694;
    wire _703;
    wire [1:0] _460;
    reg [15:0] _470;
    wire _472;
    wire _707;
    wire [7:0] _454;
    wire _456;
    wire _457;
    wire _445;
    wire _458;
    wire [7:0] _438;
    wire [7:0] _436;
    wire [7:0] _437;
    wire [7:0] _439;
    wire _441;
    wire [127:0] _416;
    wire [2:0] _5100;
    wire [5:0] _1323;
    wire [5:0] _151;
    wire [5:0] _3413;
    wire [5:0] _153;
    wire [5:0] _3400;
    wire [5:0] _154;
    reg [5:0] _3399;
    wire _3403;
    wire [5:0] _3404;
    wire [5:0] _3405;
    wire [5:0] _3414;
    wire _3401;
    wire [5:0] _3415;
    wire [5:0] _3416;
    wire [5:0] _155;
    reg [5:0] _1324;
    wire [5:0] _3409;
    wire [5:0] _3408;
    wire [5:0] _3407;
    wire [5:0] _3406;
    reg [5:0] _3410;
    wire _3411;
    wire _3412;
    wire [2:0] _5096;
    wire _5091;
    wire [2:0] _5093;
    wire [7:0] _2486;
    wire _2488;
    wire _2489;
    wire _2484;
    wire _2485;
    wire f_unexp_now;
    wire _3420;
    wire _3421;
    wire _3423;
    wire _3424;
    wire _3419;
    wire _3417;
    wire _3425;
    wire _156;
    reg _2481;
    wire _2482;
    wire [15:0] _5082;
    wire [15:0] _5083;
    wire _5079;
    wire _5080;
    wire _5081;
    wire [15:0] _5084;
    wire [2:0] _5024;
    wire [2:0] _5022;
    wire [2:0] _5021;
    wire [2:0] _5020;
    wire [2:0] _5019;
    wire [7:0] _1125;
    wire _1127;
    wire _1118;
    wire _1114;
    wire _1115;
    wire _1112;
    wire _1116;
    wire _1119;
    wire [3:0] _1109;
    wire _1111;
    wire _1120;
    wire _1107;
    wire _1103;
    wire _1104;
    wire _1101;
    wire _1105;
    wire _1108;
    wire _1099;
    reg [2:0] _1093;
    wire [15:0] _1094;
    wire _1095;
    wire _1089;
    wire _1096;
    wire _1087;
    wire _1097;
    wire _1100;
    wire [1:0] _1086;
    reg _1121;
    wire _1085;
    wire _1122;
    wire _1082;
    wire [3:0] _1080;
    reg _1081;
    wire _1083;
    wire [15:0] _1075;
    wire _1077;
    wire [15:0] _1066;
    wire [16:0] _1067;
    wire [16:0] _1068;
    reg [16:0] _1071;
    wire _1072;
    wire _1073;
    wire [15:0] _1062;
    wire _1064;
    wire _1046;
    wire [2:0] _1048;
    wire _1043;
    wire [2:0] _1045;
    wire _1049;
    wire [2:0] _1050;
    wire _1038;
    wire [2:0] _1040;
    wire _1035;
    wire [2:0] _1037;
    wire _1041;
    wire [2:0] _1042;
    wire _1051;
    wire [2:0] _1052;
    wire _1028;
    wire [2:0] _1030;
    wire _1025;
    wire [2:0] _1027;
    wire _1031;
    wire [2:0] _1032;
    wire _1020;
    wire [2:0] _1022;
    wire [7:0] _1016;
    wire _1017;
    wire [2:0] _1019;
    wire _1023;
    wire [2:0] _1024;
    wire _1033;
    wire [2:0] _1034;
    wire _1053;
    wire [2:0] _1054;
    wire [16:0] _1055;
    wire [111:0] _1012;
    wire [15:0] _1013;
    wire [16:0] _1014;
    wire [16:0] _1056;
    reg [16:0] _1059;
    wire [16:0] _1011;
    wire _1060;
    wire _1061;
    wire _1065;
    wire _1074;
    wire [1:0] _1007;
    reg [15:0] _1008;
    wire _1010;
    wire _1078;
    wire [7:0] _1001;
    wire _1003;
    wire _1004;
    wire _1000;
    wire _1005;
    wire [7:0] _994;
    wire [7:0] _992;
    wire [7:0] _993;
    wire [7:0] _995;
    wire _997;
    wire _998;
    wire _1006;
    wire _1079;
    wire _1084;
    wire _1123;
    wire _1124;
    wire _1128;
    wire f_fire2;
    wire [1:0] _1132;
    wire [1:0] f_policy;
    wire _851;
    wire [7:0] f_chgmask3;
    wire f_valid3;
    wire [7:0] _841;
    wire [7:0] f_chgmask2;
    wire f_valid2;
    wire [7:0] _835;
    wire [7:0] _829;
    wire [7:0] f_chgmask0;
    wire [7:0] _823;
    wire [7:0] f_watch;
    wire [7:0] _824;
    wire [7:0] _830;
    wire [7:0] _836;
    wire [7:0] f_relevant;
    wire [7:0] _843;
    wire _845;
    wire _846;
    wire f_amb_now;
    wire _848;
    wire _852;
    wire [7:0] _814;
    wire [7:0] _3430;
    wire [7:0] _3431;
    wire _3427;
    wire [7:0] _3429;
    wire _3426;
    wire [7:0] _3432;
    wire [7:0] _3434;
    wire [7:0] _157;
    reg [7:0] _813;
    wire [7:0] f_multi_eff;
    wire [7:0] _987;
    wire _989;
    wire _980;
    wire _976;
    wire _977;
    wire _974;
    wire _978;
    wire _981;
    wire [3:0] _971;
    wire _973;
    wire _982;
    wire _969;
    wire _965;
    wire _966;
    wire _963;
    wire _967;
    wire _970;
    wire _961;
    reg [2:0] _955;
    wire [15:0] _956;
    wire _957;
    wire _951;
    wire _958;
    wire _949;
    wire _959;
    wire _962;
    wire [1:0] _948;
    reg _983;
    wire [1:0] _159;
    wire [1:0] _3435;
    wire [1:0] _160;
    reg [1:0] _768;
    wire _770;
    wire _947;
    wire _984;
    wire _944;
    wire _3439;
    wire _3437;
    wire _3440;
    wire _3442;
    wire _3444;
    wire _161;
    reg _761;
    wire [15:0] _3451;
    wire [15:0] _3452;
    wire _3454;
    wire _3445;
    wire _3455;
    wire _3457;
    wire _3458;
    wire _3459;
    wire _3460;
    wire _3462;
    wire _3464;
    wire _162;
    reg _758;
    wire [15:0] _164;
    wire [15:0] _166;
    wire [15:0] _3502;
    wire [15:0] _3503;
    wire [15:0] _3504;
    wire _3506;
    wire _3477;
    wire _3478;
    wire _3480;
    wire _3481;
    wire _3482;
    wire _3483;
    wire _3485;
    wire _167;
    reg g_crc_bad;
    wire _3479;
    wire _3496;
    wire [5:0] _3494;
    wire _3495;
    wire _3497;
    wire _3498;
    wire _3499;
    wire _3500;
    wire _3501;
    wire _3489;
    wire _3487;
    wire _3486;
    wire _3488;
    wire _3490;
    wire _168;
    reg g_resid_chk;
    wire _3507;
    wire _3509;
    wire _3511;
    wire _169;
    reg _755;
    wire _3515;
    wire _3513;
    wire _3516;
    wire _3518;
    wire _3520;
    wire _170;
    reg _747;
    wire [15:0] _3527;
    wire [15:0] _3528;
    wire _3530;
    wire _3521;
    wire _3531;
    wire _3533;
    wire _3534;
    wire _3535;
    wire _3536;
    wire _3538;
    wire _3540;
    wire _171;
    reg _744;
    wire [15:0] _173;
    wire [15:0] _175;
    wire [15:0] _3578;
    wire [15:0] _3579;
    wire [15:0] _3580;
    wire _3582;
    wire _3553;
    wire _3554;
    wire _3556;
    wire _3557;
    wire _3558;
    wire _3559;
    wire _3561;
    wire _176;
    reg g_crc_bad_0;
    wire _3555;
    wire _3572;
    wire _3571;
    wire _3573;
    wire _3574;
    wire _3575;
    wire _3576;
    wire _3577;
    wire _3565;
    wire _3563;
    wire _3562;
    wire _3564;
    wire _3566;
    wire _177;
    reg g_resid_chk_0;
    wire _3583;
    wire _3585;
    wire _3587;
    wire _178;
    reg _741;
    wire [7:0] _180;
    wire [6:0] _732;
    wire [6:0] _731;
    wire _733;
    wire [15:0] _728;
    wire _3592;
    wire _3591;
    wire _3593;
    wire _3590;
    wire _3594;
    wire _3589;
    wire _3595;
    wire [14:0] _3588;
    wire [15:0] _3596;
    wire [15:0] _181;
    reg [15:0] _729;
    wire _730;
    wire [5:0] _725;
    wire [5:0] _3609;
    wire [5:0] _3607;
    wire [5:0] _3610;
    wire _2906;
    wire _2915;
    wire _183;
    wire _2916;
    wire _2907;
    wire _3603;
    wire _3599;
    wire _3597;
    wire _3598;
    wire _3600;
    wire _3604;
    wire f_rx_push;
    wire _2908;
    wire _3605;
    wire [5:0] _3611;
    reg [5:0] _3614;
    wire [5:0] _185;
    wire _726;
    wire _722;
    wire [6:0] _4835;
    wire [7:0] _4836;
    wire _4833;
    wire _4832;
    wire _4831;
    wire _4830;
    wire _4829;
    wire _4828;
    wire _4827;
    wire _4826;
    wire [7:0] _4834;
    wire [5:0] _4818;
    wire [5:0] _4816;
    wire [5:0] _4819;
    wire _2140;
    wire _3629;
    wire _3626;
    wire _187;
    wire _3627;
    wire _2136;
    wire _2137;
    wire _1742;
    wire [2:0] _1736;
    wire _1731;
    wire g_tx_bit;
    wire _1732;
    wire _1733;
    wire _1734;
    wire [2:0] _1737;
    wire _1739;
    wire _1740;
    wire _1706;
    wire _1741;
    wire _1743;
    reg _1746;
    wire _1702;
    wire [5:0] _1693;
    wire _1694;
    wire _1695;
    wire [9:0] _1689;
    wire _1691;
    wire _1692;
    wire _1696;
    wire _4805;
    wire _4806;
    wire _4807;
    wire [1:0] _4810;
    wire _4798;
    wire _4799;
    wire _4800;
    wire _4801;
    wire [1:0] _4803;
    wire [2:0] _4784;
    wire [2:0] _4781;
    wire _4777;
    wire _4775;
    wire _4776;
    wire _4778;
    wire [2:0] _4782;
    wire _4773;
    wire [2:0] _4785;
    wire _4786;
    wire [2:0] _4767;
    wire _4763;
    wire _4761;
    wire _4762;
    wire _4764;
    wire [2:0] _4768;
    wire _4759;
    wire [2:0] _4770;
    wire _4771;
    wire _4787;
    wire _4788;
    wire _4789;
    wire _4755;
    wire _4753;
    wire _4756;
    wire [15:0] _4748;
    wire _4749;
    wire _4746;
    wire _4750;
    wire _4744;
    wire _4745;
    wire _4751;
    wire _4757;
    wire _4790;
    wire [1:0] _4792;
    wire [1:0] _4794;
    wire [1:0] _4740;
    wire _4734;
    wire [1:0] _4736;
    wire [1:0] _4738;
    wire [1:0] _4741;
    wire _3850;
    wire _3851;
    wire _188;
    reg _3617;
    wire _3863;
    wire _3861;
    wire _3862;
    reg _3864;
    wire _3865;
    wire _3866;
    wire _3858;
    wire _3855;
    wire _3852;
    wire _3853;
    wire _3856;
    wire _3857;
    wire _3859;
    wire _3867;
    wire _3869;
    wire _3871;
    wire _3873;
    wire _3875;
    wire _189;
    reg f_lane0_out;
    wire _2064;
    wire _2065;
    wire _1641;
    wire _1638;
    wire _1631;
    wire _1629;
    wire [13:0] _1620;
    wire [15:0] _1621;
    wire [14:0] _1617;
    wire [15:0] _1618;
    wire [15:0] _1622;
    wire [14:0] _1614;
    wire [15:0] _1615;
    wire _1612;
    wire [15:0] _1623;
    reg [15:0] _1626;
    wire _1627;
    wire [13:0] _1604;
    wire [15:0] _1605;
    reg [15:0] _1608;
    wire _4718;
    wire _4719;
    wire [15:0] _4720;
    wire [15:0] _4722;
    wire [15:0] _4724;
    wire _3906;
    wire [16:0] _3902;
    wire _3903;
    wire [16:0] _3896;
    reg [16:0] _3899;
    wire [16:0] _3891;
    wire [16:0] _3890;
    wire [16:0] _3892;
    reg [16:0] _3895;
    wire [7:0] _191;
    wire [8:0] _3910;
    wire [7:0] _3912;
    wire [7:0] _3913;
    wire [7:0] _3914;
    wire [7:0] _3916;
    wire [7:0] _192;
    reg [7:0] _3884;
    wire [8:0] _3909;
    wire [8:0] _3911;
    wire _3917;
    wire _3918;
    wire _3919;
    wire _3921;
    wire _193;
    reg _3889;
    wire [16:0] _3900;
    wire [16:0] _3886;
    wire _3901;
    wire _3904;
    wire _3907;
    wire _3885;
    wire _3908;
    wire [15:0] _4726;
    wire _3880;
    wire _4716;
    wire _4709;
    wire _2305;
    wire _2298;
    wire [2:0] _195;
    wire [2:0] _4698;
    wire [2:0] _4699;
    wire [2:0] _4694;
    wire _4690;
    wire _4688;
    wire _4689;
    wire _4691;
    wire [2:0] _4695;
    wire _4686;
    wire [2:0] _4700;
    wire [2:0] _4701;
    wire [2:0] _4680;
    wire [2:0] _4681;
    wire [2:0] _4676;
    wire _4672;
    wire _4670;
    wire _4671;
    wire _4673;
    wire [2:0] _4677;
    wire _4668;
    wire [2:0] _4682;
    wire [7:0] _3937;
    wire [7:0] _3938;
    wire [7:0] _196;
    reg [7:0] g_lim;
    wire [15:0] _1685;
    wire [15:0] _198;
    wire [14:0] _3525;
    wire [15:0] _3526;
    wire [15:0] _3939;
    wire [15:0] _3940;
    wire [15:0] _3941;
    wire [15:0] _3943;
    wire [15:0] _199;
    reg [15:0] g_sr;
    wire [3:0] _3929;
    wire [3:0] _201;
    wire _3930;
    wire [3:0] _3931;
    wire [7:0] _3933;
    wire [5:0] _203;
    wire [7:0] _3927;
    wire [7:0] _3934;
    wire [15:0] _3935;
    wire _3936;
    wire _3964;
    wire [5:0] _3950;
    wire _3951;
    wire [9:0] _3946;
    wire _3948;
    wire _3944;
    wire _205;
    wire _3945;
    wire _3949;
    wire _3952;
    wire _3954;
    wire _3955;
    wire _3956;
    wire _3957;
    wire _3958;
    wire _3960;
    wire _3962;
    wire _206;
    reg g_len_cap;
    wire _3965;
    wire _3967;
    wire _207;
    reg g_len_known;
    wire [15:0] _1686;
    wire [15:0] _4660;
    wire [15:0] _4661;
    wire [15:0] _4662;
    wire _4643;
    wire _3846;
    wire _3845;
    wire _3844;
    wire _3843;
    wire _3842;
    wire _3841;
    wire _3840;
    wire _3836;
    wire _3835;
    wire _3834;
    wire _3833;
    wire _3832;
    wire _3831;
    wire _3830;
    wire [7:0] _3990;
    wire [7:0] _3989;
    wire [7:0] _3988;
    wire [7:0] _3987;
    wire [7:0] _3986;
    wire [7:0] _3985;
    wire [7:0] _3984;
    wire [7:0] _3983;
    wire [7:0] _3982;
    wire [7:0] _3981;
    wire [7:0] _3980;
    wire [7:0] _3979;
    wire [7:0] _3978;
    wire [7:0] _3977;
    wire [7:0] _3976;
    wire [7:0] _3975;
    wire [3:0] _3968;
    wire [3:0] _208;
    reg [3:0] _3974;
    reg [7:0] _3991;
    wire [7:0] _3992;
    wire [7:0] _209;
    reg [7:0] _3971;
    wire [7:0] _210;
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
    wire _3653;
    wire _3654;
    reg [7:0] _3655;
    wire _3647;
    wire _3648;
    reg [7:0] _3649;
    wire _3641;
    wire _3642;
    reg [7:0] _3643;
    wire [4:0] _3994;
    wire [4:0] _3995;
    wire [4:0] _211;
    reg [4:0] _3633;
    wire _3635;
    wire _3636;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _4003;
    wire [7:0] _4001;
    wire [7:0] _4004;
    wire [7:0] _212;
    reg [7:0] _4000;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _4045;
    wire [7:0] _4012;
    wire [7:0] _4010;
    wire [7:0] _4013;
    wire [7:0] _213;
    reg [7:0] _4009;
    wire [6:0] _4030;
    wire [7:0] _4031;
    wire [6:0] _4028;
    wire _4026;
    wire _4025;
    wire _4024;
    wire _4023;
    wire _4022;
    wire _4021;
    wire _4020;
    wire _4019;
    wire [2:0] _4017;
    wire [2:0] _4016;
    wire [2:0] _4015;
    wire [2:0] _4014;
    reg [2:0] _4018;
    reg _4027;
    wire [7:0] _4029;
    reg [7:0] _4032;
    wire [7:0] _4033;
    wire [7:0] _214;
    reg [7:0] _721;
    wire _4011;
    wire _4037;
    wire _4005;
    wire _4006;
    wire _4035;
    wire [1:0] _2217;
    wire [1:0] _2216;
    wire [1:0] _2215;
    wire [1:0] _2214;
    reg [1:0] _2218;
    wire [1:0] _2220;
    wire _2222;
    wire _2223;
    reg f_eng_push;
    wire _2232;
    wire _2229;
    wire _2230;
    wire _2228;
    wire _2231;
    wire _2233;
    wire _4038;
    wire _215;
    reg _2209;
    wire [7:0] _4044;
    wire _4002;
    wire _4042;
    wire _2171;
    wire _2172;
    wire _2173;
    wire _3996;
    wire _3997;
    wire _4040;
    wire _4043;
    wire _216;
    reg _2170;
    wire _2176;
    wire _2175;
    wire _2177;
    wire [7:0] _4046;
    wire [7:0] _4047;
    wire [7:0] _217;
    wire [7:0] _218;
    wire [7:0] _220;
    wire [7:0] _3623;
    reg [7:0] _3637;
    wire [4:0] _4553;
    wire _4550;
    wire _2323;
    wire _2324;
    wire _2325;
    wire _2321;
    wire _1912;
    wire _4539;
    wire _4540;
    wire _4541;
    wire [1:0] _4544;
    wire _4532;
    wire _4533;
    wire _4534;
    wire _4535;
    wire [1:0] _4537;
    wire [2:0] _4518;
    wire [2:0] _4515;
    wire _4511;
    wire _4509;
    wire _4510;
    wire _4512;
    wire [2:0] _4516;
    wire _4507;
    wire [2:0] _4519;
    wire _4520;
    wire [2:0] _4501;
    wire _4497;
    wire _4495;
    wire _4496;
    wire _4498;
    wire [2:0] _4502;
    wire _4493;
    wire [2:0] _4504;
    wire _4505;
    wire _4521;
    wire _4522;
    wire _4523;
    wire _4489;
    wire _4487;
    wire _4490;
    wire [15:0] _4482;
    wire _4483;
    wire _4480;
    wire _4484;
    wire _4478;
    wire _4479;
    wire _4485;
    wire _4491;
    wire _4524;
    wire [1:0] _4526;
    wire [1:0] _4528;
    wire [1:0] _4474;
    wire _4468;
    wire [1:0] _4470;
    wire [1:0] _4472;
    wire [1:0] _4475;
    wire _4078;
    wire _4079;
    wire _221;
    reg _4050;
    wire _4091;
    wire _4089;
    wire _4090;
    reg _4092;
    wire _4093;
    wire _4094;
    wire _1917;
    wire _1915;
    wire _1918;
    wire _1919;
    wire _1920;
    wire _4086;
    wire _4083;
    wire _4080;
    wire _4081;
    wire _4084;
    wire _4085;
    wire _4087;
    wire _4095;
    wire _4097;
    wire _4099;
    wire _4101;
    wire _4103;
    wire _222;
    reg f_lane1_out;
    wire _2107;
    wire _2108;
    wire _2101;
    wire _2102;
    wire _2098;
    wire _224;
    wire _2095;
    wire _2096;
    wire _2097;
    wire _2099;
    wire _2103;
    wire _2104;
    wire _2109;
    wire [1:0] _4477;
    wire _1860;
    wire _1861;
    reg _1857;
    wire _1858;
    wire _1850;
    wire _1849;
    wire _1848;
    wire _1847;
    wire _1846;
    wire _1845;
    wire _1844;
    wire _1843;
    wire [2:0] _226;
    reg _1851;
    reg _1854;
    wire _1859;
    wire _228;
    wire _1862;
    wire _1841;
    wire _1838;
    wire _1831;
    wire _1829;
    wire [13:0] _1820;
    wire [15:0] _1821;
    wire [14:0] _1817;
    wire [15:0] _1818;
    wire [15:0] _1822;
    wire [14:0] _1814;
    wire [15:0] _1815;
    wire _1812;
    wire [15:0] _1823;
    reg [15:0] _1826;
    wire _1827;
    wire [13:0] _1804;
    wire [15:0] _1805;
    reg [15:0] _1808;
    wire _4456;
    wire _4457;
    wire [15:0] _4458;
    wire [15:0] _4460;
    wire [15:0] _4462;
    wire _4134;
    wire [14:0] _1833;
    wire [15:0] _1834;
    reg [15:0] _1837;
    wire [16:0] _4130;
    wire _4131;
    wire [16:0] _4124;
    reg [16:0] _4127;
    wire [15:0] _230;
    wire [16:0] _4118;
    wire [16:0] _4120;
    reg [16:0] _4123;
    wire [7:0] _232;
    wire [8:0] _4138;
    wire [7:0] _4140;
    wire [7:0] _4141;
    wire [7:0] _4142;
    wire [7:0] _4144;
    wire [7:0] _233;
    reg [7:0] _4112;
    wire [8:0] _4137;
    wire [8:0] _4139;
    wire _4145;
    wire _4146;
    wire _4147;
    wire _4149;
    wire _234;
    reg _4117;
    wire [16:0] _4128;
    wire [16:0] _4114;
    wire _4129;
    wire _4132;
    wire _4135;
    wire _4113;
    wire _4136;
    wire [15:0] _4464;
    wire _4108;
    wire _4454;
    wire _1488;
    wire _1489;
    wire _1485;
    wire _1486;
    wire [11:0] _236;
    wire [11:0] _4383;
    wire [11:0] _4384;
    wire [11:0] _4381;
    wire _4379;
    wire [11:0] _4382;
    wire _1492;
    wire _1496;
    wire _1951;
    wire _4151;
    wire _4153;
    wire _4155;
    wire _237;
    reg f_pkt_wv1;
    wire _1950;
    wire _1952;
    wire _1948;
    wire _1942;
    wire [2:0] _1936;
    wire _1931;
    wire g_tx_bit_0;
    wire _1932;
    wire _1933;
    wire _1934;
    wire [2:0] _1937;
    wire _1939;
    wire _1940;
    wire _1906;
    wire _1941;
    wire _1943;
    reg _1946;
    wire _1902;
    wire [5:0] _1893;
    wire _1894;
    wire _1895;
    wire [9:0] _1889;
    wire _1891;
    wire _1892;
    wire _1896;
    wire [2:0] _239;
    wire [2:0] _4370;
    wire [2:0] _4371;
    wire [2:0] _4366;
    wire _4362;
    wire _4360;
    wire _4361;
    wire _4363;
    wire [2:0] _4367;
    wire _4358;
    wire [2:0] _4372;
    wire [2:0] _4373;
    wire [2:0] _4352;
    wire [2:0] _4353;
    wire [2:0] _4348;
    wire _4344;
    wire _4342;
    wire _4343;
    wire _4345;
    wire [2:0] _4349;
    wire _4340;
    wire [2:0] _4354;
    wire [7:0] _4171;
    wire [7:0] _4172;
    wire [7:0] _240;
    reg [7:0] g_lim_0;
    wire [15:0] _1885;
    wire [15:0] _242;
    wire [14:0] _3449;
    wire [15:0] _3450;
    wire [15:0] _4173;
    wire [15:0] _4174;
    wire [15:0] _4175;
    wire [15:0] _4177;
    wire [15:0] _243;
    reg [15:0] g_sr_0;
    wire [3:0] _4163;
    wire [3:0] _245;
    wire _4164;
    wire [3:0] _4165;
    wire [7:0] _4167;
    wire [5:0] _247;
    wire [7:0] _4161;
    wire [7:0] _4168;
    wire [15:0] _4169;
    wire _4170;
    wire _4198;
    wire [5:0] _4184;
    wire _4185;
    wire [9:0] _4180;
    wire _4182;
    wire _4178;
    wire _249;
    wire _4179;
    wire _4183;
    wire _4186;
    wire _4188;
    wire _4189;
    wire _4190;
    wire _4191;
    wire _4192;
    wire _4194;
    wire _4196;
    wire _250;
    reg g_len_cap_0;
    wire _4199;
    wire _4201;
    wire _251;
    reg g_len_known_0;
    wire [15:0] _1886;
    wire [15:0] _4332;
    wire [15:0] _4333;
    wire [15:0] _4334;
    wire _4315;
    wire _4074;
    wire _4073;
    wire _4072;
    wire _4071;
    wire _4070;
    wire _4069;
    wire _4068;
    wire _4064;
    wire _4063;
    wire _4062;
    wire _4061;
    wire _4060;
    wire _4059;
    wire _4058;
    wire [7:0] _4224;
    wire [7:0] _4223;
    wire [7:0] _4222;
    wire [7:0] _4221;
    wire [7:0] _4220;
    wire [7:0] _4219;
    wire [7:0] _4218;
    wire [7:0] _4217;
    wire [7:0] _4216;
    wire [7:0] _4215;
    wire [7:0] _4214;
    wire [7:0] _4213;
    wire [7:0] _4212;
    wire [7:0] _4211;
    wire [7:0] _4210;
    wire [7:0] _4209;
    wire [12:0] _1483;
    wire [11:0] _253;
    wire [12:0] _1482;
    wire [12:0] f_pkt_addr1;
    wire [3:0] _4202;
    wire [3:0] _254;
    reg [3:0] _4208;
    reg [7:0] _4225;
    wire [7:0] _4226;
    wire [7:0] _255;
    reg [7:0] _4205;
    wire [7:0] _256;
    wire _4051;
    wire _4052;
    wire [7:0] _4053;
    wire _257;
    wire _2319;
    wire _2317;
    wire _2318;
    wire _2320;
    wire [7:0] _4055;
    wire [6:0] _1969;
    wire [7:0] _1970;
    wire [6:0] _1961;
    wire [7:0] _1968;
    wire [7:0] _1971;
    wire [7:0] _4231;
    wire [7:0] _4232;
    wire [7:0] _4233;
    wire [7:0] _4234;
    wire [7:0] _4227;
    wire [7:0] _4228;
    wire [7:0] _4229;
    wire [7:0] _4230;
    wire [7:0] _4235;
    wire [7:0] _258;
    reg [7:0] g_byte;
    wire _2314;
    wire _2311;
    wire _2312;
    wire _2315;
    wire [7:0] _4056;
    wire _4057;
    wire [7:0] _4065;
    wire _260;
    wire [7:0] _4066;
    wire _4067;
    wire [2:0] _4243;
    wire [2:0] _4244;
    wire [2:0] _4245;
    wire [2:0] _4246;
    wire [2:0] _4247;
    wire [2:0] _4237;
    wire [2:0] _4238;
    wire [2:0] _4239;
    wire [2:0] _4240;
    wire [2:0] _4241;
    wire [2:0] _4248;
    wire [2:0] _4250;
    wire [2:0] _261;
    reg [2:0] g_bitpos;
    reg _4075;
    wire _263;
    wire [31:0] _265;
    wire [30:0] _4303;
    wire [31:0] _4305;
    wire _4296;
    wire _4297;
    wire [31:0] _4299;
    wire [30:0] _4293;
    wire [31:0] _4295;
    wire [31:0] _4300;
    wire [5:0] _267;
    wire [5:0] _4289;
    wire _4290;
    wire _4291;
    wire [9:0] _4284;
    wire _4286;
    wire _4287;
    wire _269;
    wire _4283;
    wire _4288;
    wire _4292;
    wire [31:0] _4301;
    wire [31:0] _4302;
    wire [5:0] _271;
    wire [5:0] _4260;
    wire [5:0] _4261;
    wire [5:0] _4262;
    wire [5:0] _4263;
    wire [5:0] _4254;
    wire [5:0] _4255;
    wire [5:0] _4256;
    wire [5:0] _4257;
    wire [5:0] _4258;
    wire [5:0] _4264;
    wire [5:0] _4265;
    wire [5:0] _4267;
    wire [5:0] _272;
    reg [5:0] g_left;
    wire _1927;
    wire _1928;
    wire _3469;
    wire _3468;
    wire _3470;
    wire _3471;
    wire [31:0] _4306;
    wire [31:0] _4307;
    wire [31:0] _4308;
    wire [31:0] _274;
    wire _4274;
    wire _4275;
    wire [31:0] _4277;
    wire [30:0] _4271;
    wire [31:0] _4273;
    wire [31:0] _4278;
    wire [30:0] _4268;
    wire [31:0] _4270;
    wire [31:0] _4279;
    wire [31:0] _4280;
    wire [31:0] _4281;
    wire [31:0] _4282;
    wire [31:0] _4309;
    wire [31:0] _4310;
    wire [31:0] _4312;
    wire [31:0] _275;
    reg [31:0] g_crc;
    wire _3475;
    wire _3476;
    wire _4076;
    wire _4077;
    wire _4313;
    wire _4314;
    wire _4316;
    wire _4318;
    wire _276;
    reg g_last;
    wire _2121;
    wire _2118;
    wire _2122;
    wire _4320;
    wire _4321;
    wire _4322;
    wire _4324;
    wire _277;
    reg g_prev;
    wire _1966;
    wire _1963;
    wire _1967;
    wire _2123;
    wire _2124;
    wire _2125;
    wire [15:0] _4335;
    wire [15:0] _4326;
    wire [15:0] _4327;
    wire [15:0] _4328;
    wire [15:0] _4329;
    wire [15:0] _4330;
    wire [15:0] _4336;
    wire [15:0] _4338;
    wire [15:0] _278;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _1922;
    wire _1929;
    wire [2:0] _4355;
    wire [2:0] _4356;
    wire [2:0] _4374;
    wire [2:0] _4376;
    wire [2:0] _279;
    reg [2:0] g_run;
    wire _1871;
    wire [1:0] _281;
    wire _1866;
    wire _1867;
    wire _1872;
    wire _1873;
    wire _1874;
    wire _1888;
    wire _1897;
    wire _1903;
    wire _1947;
    wire f_pkt_push1;
    wire _1953;
    wire f_pkt_acc1;
    wire [11:0] _4385;
    wire [11:0] _4387;
    wire [11:0] _282;
    reg [11:0] _1480;
    wire _1481;
    wire _1487;
    wire _1490;
    wire _1476;
    wire _1471;
    wire _1466;
    wire _4395;
    wire _4397;
    wire _283;
    reg _1460;
    wire _1456;
    wire _1457;
    wire _1461;
    wire _1467;
    wire _1472;
    wire _1477;
    wire f_pkt_tx_req1;
    wire _1497;
    wire _4418;
    wire [6:0] _1436;
    wire _4401;
    wire [6:0] _285;
    wire _4399;
    wire _4402;
    wire [6:0] _4404;
    wire [6:0] _4405;
    wire [6:0] _286;
    reg [6:0] _1437;
    wire [12:0] _1439;
    wire _1440;
    wire _1441;
    wire [12:0] _1430;
    wire [11:0] _288;
    wire [12:0] _1429;
    wire [12:0] f_pkt_addr0;
    wire _1432;
    wire _1433;
    wire [11:0] _290;
    wire [11:0] _4413;
    wire [11:0] _4410;
    wire _4408;
    wire [11:0] _4411;
    wire [11:0] _4414;
    wire [11:0] _4416;
    wire [11:0] _291;
    reg [11:0] _1427;
    wire _1428;
    wire _1434;
    wire _1442;
    wire _1751;
    wire _1750;
    wire _1752;
    wire _1748;
    wire f_pkt_push0;
    wire _1753;
    wire f_pkt_acc0;
    wire _4420;
    wire _293;
    wire f_spec_we;
    wire _4422;
    wire _294;
    reg f_pkt_wv0;
    wire _1444;
    wire _1448;
    wire _1449;
    wire _1402;
    wire f_pkt_g0;
    wire _4429;
    wire _4431;
    wire _4433;
    wire _295;
    reg _1422;
    wire _1423;
    wire _1418;
    wire _1413;
    wire _4435;
    wire _4437;
    wire _296;
    reg _1407;
    wire _1403;
    wire _1404;
    wire _1408;
    wire _1414;
    wire _1419;
    wire _1424;
    wire f_pkt_tx_req0;
    wire _1453;
    wire _1454;
    wire _1395;
    wire _298;
    wire _1394;
    wire f_store_we;
    wire _1398;
    wire f_fetch_rd;
    wire _1400;
    wire _1401;
    wire _1452;
    wire _1455;
    wire f_pkt_g1;
    wire _4438;
    wire _4440;
    wire _4442;
    wire _299;
    reg _1475;
    wire _4447;
    wire _4443;
    wire _4444;
    wire _4445;
    wire _4449;
    wire _4378;
    wire _4451;
    wire _4391;
    wire _4389;
    wire _4392;
    wire _4393;
    wire _4453;
    wire _300;
    reg _1470;
    wire _4455;
    wire _301;
    wire _1907;
    wire _303;
    wire _1908;
    wire _1909;
    wire _1910;
    wire _4105;
    wire _752;
    wire _4104;
    wire _4106;
    wire _4107;
    wire _4109;
    wire [15:0] _4465;
    wire [15:0] _4467;
    wire [15:0] _304;
    reg [15:0] _1802;
    wire _1809;
    wire _1810;
    wire _1799;
    wire _1811;
    wire _1828;
    wire _1830;
    wire _1839;
    wire [1:0] _306;
    wire _1795;
    wire _1796;
    wire _1463;
    wire _1797;
    wire _1792;
    reg _1789;
    wire _1782;
    wire _1781;
    wire _1780;
    wire _1779;
    wire _1778;
    wire _1777;
    wire _1776;
    wire _1775;
    wire [2:0] _308;
    reg _1783;
    reg _1786;
    wire _1790;
    wire _1791;
    wire _1793;
    wire _1798;
    wire _1842;
    wire _310;
    wire _1863;
    wire _312;
    wire _1774;
    wire _1864;
    wire [1:0] _4529;
    wire _1905;
    wire [1:0] _4531;
    wire _4252;
    wire [1:0] _4538;
    wire _2094;
    wire [1:0] _4545;
    wire _2091;
    wire _2092;
    wire [1:0] _4547;
    wire [1:0] _313;
    reg [1:0] g_mode;
    wire _1465;
    wire _1911;
    wire _1913;
    wire _1921;
    wire _2316;
    wire _2322;
    wire _2326;
    wire _2307;
    wire _2308;
    wire _2309;
    wire _2310;
    wire _2327;
    wire _2292;
    wire _2290;
    wire _2293;
    wire _4548;
    wire _4549;
    wire _314;
    wire _4551;
    wire [4:0] _4554;
    wire [4:0] _315;
    reg [4:0] _3622;
    reg [7:0] _3824;
    wire _3618;
    wire _3619;
    wire [7:0] _3825;
    wire _316;
    wire _2303;
    wire _2301;
    wire _2302;
    wire _2304;
    wire [7:0] _3827;
    wire [6:0] _1769;
    wire [7:0] _1770;
    wire [6:0] _1761;
    wire [7:0] _1768;
    wire [7:0] _1771;
    wire [7:0] _4559;
    wire [7:0] _4560;
    wire [7:0] _4561;
    wire [7:0] _4562;
    wire [7:0] _4555;
    wire [7:0] _4556;
    wire [7:0] _4557;
    wire [7:0] _4558;
    wire [7:0] _4563;
    wire [7:0] _317;
    reg [7:0] g_byte_0;
    wire [7:0] _3828;
    wire _3829;
    wire [7:0] _3837;
    wire _319;
    wire [7:0] _3838;
    wire _3839;
    wire [2:0] _4571;
    wire [2:0] _4572;
    wire [2:0] _4573;
    wire [2:0] _4574;
    wire [2:0] _4575;
    wire [2:0] _4565;
    wire [2:0] _4566;
    wire [2:0] _4567;
    wire [2:0] _4568;
    wire [2:0] _4569;
    wire [2:0] _4576;
    wire [2:0] _4578;
    wire [2:0] _320;
    reg [2:0] g_bitpos_0;
    reg _3847;
    wire _322;
    wire [31:0] _324;
    wire [30:0] _4631;
    wire [31:0] _4633;
    wire _4624;
    wire _4625;
    wire [31:0] _4627;
    wire [30:0] _4621;
    wire [31:0] _4623;
    wire [31:0] _4628;
    wire [5:0] _326;
    wire [5:0] _4617;
    wire _4618;
    wire _4619;
    wire [9:0] _4612;
    wire _4614;
    wire _4615;
    wire _328;
    wire _4611;
    wire _4616;
    wire _4620;
    wire [31:0] _4629;
    wire [31:0] _4630;
    wire [5:0] _330;
    wire [5:0] _4588;
    wire [5:0] _4589;
    wire [5:0] _4590;
    wire [5:0] _4591;
    wire [5:0] _4582;
    wire [5:0] _4583;
    wire [5:0] _4584;
    wire [5:0] _4585;
    wire [5:0] _4586;
    wire [5:0] _4592;
    wire [5:0] _4593;
    wire [5:0] _4595;
    wire [5:0] _331;
    reg [5:0] g_left_0;
    wire _1727;
    wire _1728;
    wire _3545;
    wire _3544;
    wire _3546;
    wire _3547;
    wire [31:0] _4634;
    wire _1673;
    wire [31:0] _4635;
    wire [31:0] _4636;
    wire [31:0] _333;
    wire _4602;
    wire _4603;
    wire [31:0] _4605;
    wire [30:0] _4599;
    wire [31:0] _4601;
    wire [31:0] _4606;
    wire [30:0] _4596;
    wire [31:0] _4598;
    wire [31:0] _4607;
    wire [31:0] _4608;
    wire [31:0] _4609;
    wire [31:0] _4610;
    wire [31:0] _4637;
    wire [31:0] _4638;
    wire [31:0] _4640;
    wire [31:0] _334;
    reg [31:0] g_crc_0;
    wire _3551;
    wire _3552;
    wire _3848;
    wire _3849;
    wire _4641;
    wire _4642;
    wire _4644;
    wire _4646;
    wire _335;
    reg g_last_0;
    wire _2078;
    wire _2075;
    wire _2079;
    wire _4648;
    wire _4649;
    wire _4650;
    wire _4652;
    wire _336;
    reg g_prev_0;
    wire _1766;
    wire _1763;
    wire _1767;
    wire _2080;
    wire _2081;
    wire _2082;
    wire [15:0] _4663;
    wire [15:0] _4654;
    wire [15:0] _4655;
    wire [15:0] _4656;
    wire [15:0] _4657;
    wire [15:0] _4658;
    wire [15:0] _4664;
    wire [15:0] _4666;
    wire [15:0] _337;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _1722;
    wire _1729;
    wire [2:0] _4683;
    wire [2:0] _4684;
    wire [2:0] _4702;
    wire [2:0] _4704;
    wire [2:0] _338;
    reg [2:0] g_run_0;
    wire _1671;
    wire [1:0] _340;
    wire _1666;
    wire _1667;
    wire _1672;
    wire _2295;
    wire _2296;
    wire _2299;
    wire _1660;
    wire _1661;
    reg _1657;
    wire _1658;
    wire _1650;
    wire _1649;
    wire _1648;
    wire _1647;
    wire _1646;
    wire _1645;
    wire _1644;
    wire _1643;
    wire [2:0] _342;
    reg _1651;
    reg _1654;
    wire _1659;
    wire _344;
    wire _1662;
    wire [15:0] _346;
    wire [14:0] _1633;
    wire [15:0] _1634;
    reg [15:0] _1637;
    wire _1717;
    wire _1715;
    wire _1718;
    wire _1719;
    wire _1720;
    wire _1712;
    wire _1711;
    wire _1713;
    wire _1721;
    wire _2300;
    wire _2306;
    wire _4705;
    wire _4706;
    wire _4707;
    wire _4711;
    wire _4407;
    wire _4713;
    wire _4426;
    wire _4424;
    wire _4427;
    wire _4428;
    wire _4715;
    wire _347;
    reg _1417;
    wire _4717;
    wire _348;
    wire _1707;
    wire _350;
    wire _1708;
    wire _1709;
    wire _1710;
    wire _3877;
    wire _738;
    wire _3876;
    wire _3878;
    wire _3879;
    wire _3881;
    wire [15:0] _4727;
    wire [15:0] _4729;
    wire [15:0] _351;
    reg [15:0] _1602;
    wire _1609;
    wire _1610;
    wire _1599;
    wire _1611;
    wire _1628;
    wire _1630;
    wire _1639;
    wire _1595;
    wire _1596;
    wire _1410;
    wire _1597;
    wire _1592;
    reg _1589;
    wire _1582;
    wire _1581;
    wire _1580;
    wire _1579;
    wire _1578;
    wire _1577;
    wire _1576;
    wire _1575;
    wire [2:0] _353;
    reg _1583;
    reg _1586;
    wire _1590;
    wire _1591;
    wire _1593;
    wire _1598;
    wire _1642;
    wire _1663;
    wire [1:0] _355;
    wire _2058;
    wire _2059;
    wire _357;
    wire _2055;
    wire _359;
    wire _361;
    wire _2052;
    wire _2053;
    wire _2054;
    wire _2056;
    wire _2060;
    wire _2061;
    wire _2066;
    wire [1:0] _4743;
    wire [1:0] _4795;
    wire _1705;
    wire [1:0] _4797;
    wire _4580;
    wire [1:0] _4804;
    wire _2051;
    wire [1:0] _4811;
    wire [2:0] _3169;
    wire [2:0] _3168;
    wire [2:0] _3167;
    wire [2:0] _3166;
    reg [2:0] _3170;
    wire _3162;
    wire _3161;
    wire _3160;
    wire _3159;
    reg _3163;
    wire _4730;
    wire _4731;
    wire [2:0] _4733;
    wire [2:0] _362;
    wire _2048;
    wire _2049;
    wire [1:0] _4813;
    wire [1:0] _363;
    reg [1:0] g_mode_0;
    wire _1412;
    wire _1574;
    wire _1664;
    wire _1674;
    wire _1688;
    wire _1697;
    wire _1703;
    wire _1747;
    wire _2138;
    wire _3601;
    wire _365;
    wire _3602;
    wire _366;
    wire _3628;
    wire _3630;
    wire _4814;
    wire [5:0] _4820;
    reg [5:0] _4823;
    wire [5:0] _367;
    wire _724;
    wire [7:0] _4825;
    wire [1:0] _2287;
    wire [1:0] _2285;
    wire [1:0] _2284;
    wire [1:0] _2283;
    wire [1:0] _2282;
    reg [1:0] _2286;
    wire [1:0] _2288;
    reg [7:0] _4837;
    wire [7:0] _4838;
    wire [7:0] _368;
    reg [7:0] _717;
    wire _718;
    wire [7:0] _4849;
    wire [7:0] _4848;
    wire [7:0] _4847;
    wire [1:0] _4844;
    wire [111:0] _837;
    wire [1:0] _4842;
    wire [111:0] _831;
    wire [1:0] _4841;
    wire [1:0] _4840;
    wire [1:0] _4839;
    reg [1:0] _4843;
    wire [1:0] _4845;
    reg [7:0] _4850;
    wire [7:0] _4851;
    wire [7:0] _369;
    reg [7:0] _712;
    wire _714;
    wire [3:0] _942;
    reg _943;
    wire _945;
    wire [15:0] _937;
    wire _939;
    wire [15:0] _928;
    wire [16:0] _929;
    wire [16:0] _930;
    reg [16:0] _933;
    wire _934;
    wire _935;
    wire [15:0] _924;
    wire _926;
    wire [2:0] _672;
    wire [2:0] _4866;
    wire _4862;
    wire _4863;
    wire _4860;
    wire _4864;
    wire [2:0] _4867;
    wire _4857;
    wire _4858;
    wire _4856;
    wire _4859;
    wire [2:0] _4869;
    wire _4853;
    wire [2:0] _4855;
    wire _4852;
    wire [2:0] _4870;
    wire [2:0] _370;
    reg [2:0] _668;
    wire _670;
    wire [2:0] _673;
    wire _663;
    wire _664;
    wire _662;
    wire _665;
    wire [2:0] _675;
    wire _659;
    wire _660;
    wire [2:0] _676;
    wire _908;
    wire [2:0] _910;
    wire [2:0] _651;
    wire [2:0] _4885;
    wire _4881;
    wire _4882;
    wire _4879;
    wire _4883;
    wire [2:0] _4886;
    wire _4876;
    wire _4877;
    wire _4875;
    wire _4878;
    wire [2:0] _4888;
    wire _4872;
    wire [2:0] _4874;
    wire _4871;
    wire [2:0] _4889;
    wire [2:0] _371;
    reg [2:0] _647;
    wire _649;
    wire [2:0] _652;
    wire _642;
    wire _643;
    wire _641;
    wire _644;
    wire [2:0] _654;
    wire _638;
    wire _639;
    wire [2:0] _655;
    wire _905;
    wire [2:0] _907;
    wire _911;
    wire [2:0] _912;
    wire [2:0] _628;
    wire [2:0] _4904;
    wire _4900;
    wire _4901;
    wire _4898;
    wire _4902;
    wire [2:0] _4905;
    wire _4895;
    wire _4896;
    wire _4894;
    wire _4897;
    wire [2:0] _4907;
    wire _4891;
    wire [2:0] _4893;
    wire _4890;
    wire [2:0] _4908;
    wire [2:0] _372;
    reg [2:0] _624;
    wire _626;
    wire [2:0] _629;
    wire _619;
    wire _620;
    wire _618;
    wire _621;
    wire [2:0] _631;
    wire _615;
    wire _616;
    wire [2:0] _632;
    wire _900;
    wire [2:0] _902;
    wire [2:0] _607;
    wire [2:0] _4923;
    wire _4919;
    wire _4920;
    wire _4917;
    wire _4921;
    wire [2:0] _4924;
    wire _4914;
    wire _4915;
    wire _4913;
    wire _4916;
    wire [2:0] _4926;
    wire _4910;
    wire [2:0] _4912;
    wire _4909;
    wire [2:0] _4927;
    wire [2:0] _373;
    reg [2:0] _603;
    wire _605;
    wire [2:0] _608;
    wire _598;
    wire _599;
    wire _597;
    wire _600;
    wire [2:0] _610;
    wire _594;
    wire _595;
    wire [2:0] _611;
    wire _897;
    wire [2:0] _899;
    wire _903;
    wire [2:0] _904;
    wire _913;
    wire [2:0] _914;
    wire [2:0] _582;
    wire [2:0] _4942;
    wire _4938;
    wire _4939;
    wire _4936;
    wire _4940;
    wire [2:0] _4943;
    wire _4933;
    wire _4934;
    wire _4932;
    wire _4935;
    wire [2:0] _4945;
    wire _4929;
    wire [2:0] _4931;
    wire _4928;
    wire [2:0] _4946;
    wire [2:0] _374;
    reg [2:0] _578;
    wire _580;
    wire [2:0] _583;
    wire _573;
    wire _574;
    wire _572;
    wire _575;
    wire [2:0] _585;
    wire _569;
    wire _570;
    wire [2:0] _586;
    wire _890;
    wire [2:0] _892;
    wire [2:0] _561;
    wire [2:0] _4961;
    wire _4957;
    wire _4958;
    wire _4955;
    wire _4959;
    wire [2:0] _4962;
    wire _4952;
    wire _4953;
    wire _4951;
    wire _4954;
    wire [2:0] _4964;
    wire _4948;
    wire [2:0] _4950;
    wire _4947;
    wire [2:0] _4965;
    wire [2:0] _375;
    reg [2:0] _557;
    wire _559;
    wire [2:0] _562;
    wire _552;
    wire _553;
    wire _551;
    wire _554;
    wire [2:0] _564;
    wire _548;
    wire _549;
    wire [2:0] _565;
    wire _887;
    wire [2:0] _889;
    wire _893;
    wire [2:0] _894;
    wire [2:0] _538;
    wire [2:0] _4980;
    wire _4976;
    wire _4977;
    wire _4974;
    wire _4978;
    wire [2:0] _4981;
    wire _4971;
    wire _4972;
    wire _4970;
    wire _4973;
    wire [2:0] _4983;
    wire _4967;
    wire [2:0] _4969;
    wire _4966;
    wire [2:0] _4984;
    wire [2:0] _376;
    reg [2:0] _534;
    wire _536;
    wire [2:0] _539;
    wire _529;
    wire _530;
    wire _528;
    wire _531;
    wire [2:0] _541;
    wire _525;
    wire _526;
    wire [2:0] _542;
    wire _882;
    wire [2:0] _884;
    wire [2:0] _517;
    wire [2:0] _4999;
    wire _4995;
    wire _4996;
    wire _4993;
    wire _4997;
    wire [2:0] _5000;
    wire _4990;
    wire _4991;
    wire _4989;
    wire _4992;
    wire [2:0] _5002;
    wire _4986;
    wire [2:0] _4988;
    wire _4985;
    wire [2:0] _5003;
    wire [2:0] _377;
    reg [2:0] _513;
    wire _515;
    wire [2:0] _518;
    wire _508;
    wire _509;
    wire _507;
    wire _510;
    wire [2:0] _520;
    wire _504;
    wire _505;
    wire [2:0] _521;
    wire [7:0] _878;
    wire _879;
    wire [2:0] _881;
    wire _885;
    wire [2:0] _886;
    wire _895;
    wire [2:0] _896;
    wire _915;
    wire [2:0] _916;
    wire [16:0] _917;
    wire _5006;
    wire [127:0] _5007;
    wire _5004;
    wire [127:0] _5008;
    wire [127:0] _378;
    reg [127:0] _426;
    wire _493;
    wire _494;
    wire [127:0] _495;
    wire _5011;
    wire [127:0] _5012;
    wire _5009;
    wire [127:0] _5013;
    wire [127:0] _379;
    reg [127:0] _423;
    wire _489;
    wire _490;
    wire [127:0] _491;
    wire _5016;
    wire [127:0] _5017;
    wire _5014;
    wire [127:0] _5018;
    wire [127:0] _380;
    reg [127:0] _420;
    wire _485;
    wire _486;
    wire [127:0] _487;
    wire [127:0] _382;
    wire _481;
    wire _482;
    wire [127:0] _483;
    wire [511:0] _496;
    wire [111:0] _874;
    wire [15:0] _875;
    wire [16:0] _876;
    wire [16:0] _918;
    reg [16:0] _921;
    wire gnd;
    wire [16:0] _873;
    wire _922;
    wire _923;
    wire _927;
    wire _936;
    wire [15:0] _5046;
    wire _5042;
    wire _5043;
    wire _5044;
    wire [15:0] _5047;
    wire _5026;
    wire _5027;
    wire [15:0] _5049;
    wire [15:0] _5051;
    wire [15:0] _383;
    reg [15:0] _469;
    wire [15:0] _5063;
    wire _5059;
    wire _5060;
    wire [8:0] _5038;
    wire _5039;
    wire [5:0] _5036;
    wire [5:0] _5035;
    wire _5037;
    wire [8:0] _5030;
    wire [8:0] _5052;
    wire [8:0] _5053;
    wire [8:0] _5055;
    wire [8:0] _384;
    reg [8:0] _5031;
    wire [2:0] _5032;
    wire _5034;
    wire [1:0] _5028;
    reg _5040;
    wire _5061;
    wire [15:0] _5064;
    wire _5056;
    wire _5057;
    wire [15:0] _5066;
    wire [15:0] _5068;
    wire [15:0] _385;
    reg [15:0] _466;
    wire [1:0] _869;
    reg [15:0] _870;
    wire _872;
    wire _940;
    reg [7:0] _451;
    wire [7:0] f_chg_now;
    wire _5070;
    wire [7:0] _5072;
    wire _5069;
    wire [7:0] _5073;
    wire [7:0] _5075;
    wire [7:0] _386;
    reg [7:0] _448;
    wire [7:0] f_changed_all;
    wire [7:0] _863;
    wire _865;
    wire _866;
    wire [7:0] f_chgmask1;
    wire _862;
    wire _867;
    wire [7:0] _856;
    wire [7:0] _854;
    wire vdd;
    wire _388;
    wire _390;
    wire [7:0] _392;
    reg [7:0] _432;
    reg [7:0] _435;
    wire [7:0] _855;
    wire [7:0] _857;
    wire _859;
    wire [111:0] _825;
    wire f_valid1;
    wire _860;
    wire _868;
    wire _941;
    wire _946;
    wire _985;
    wire _986;
    wire _990;
    wire f_fire1;
    wire [1:0] _1134;
    wire [1:0] f_winner;
    reg [2:0] _5023;
    wire [2:0] _5025;
    wire _5076;
    wire _2211;
    wire f_in_fetch;
    wire _2212;
    wire _2213;
    wire _5077;
    wire [15:0] _5086;
    wire [15:0] _5088;
    wire [15:0] _393;
    reg [15:0] _463;
    wire [1:0] _2475;
    reg [15:0] _2476;
    wire [15:0] _2474;
    wire _2477;
    wire [63:0] _820;
    wire _2472;
    wire _2470;
    wire _2471;
    wire _2473;
    wire _2478;
    wire _2483;
    wire _2491;
    wire f_viol_now;
    wire [2:0] _5094;
    wire [2:0] _5097;
    wire _5090;
    wire [2:0] _5098;
    wire _5089;
    wire [2:0] _5101;
    wire [2:0] _5103;
    wire [2:0] _394;
    reg [2:0] f_beat;
    wire _5106;
    wire [127:0] _5107;
    wire _5104;
    wire [127:0] _5108;
    wire [127:0] _395;
    reg [127:0] _417;
    wire [511:0] _427;
    wire [111:0] _428;
    wire f_valid0;
    wire _442;
    wire _459;
    wire _708;
    wire _765;
    wire _809;
    wire f_in_eval;
    wire _810;
    wire _819;
    wire f_fire0;
    wire _1220;
    wire _1221;
    wire _1316;
    wire [1:0] _5127;
    wire _5112;
    wire [1:0] _5114;
    wire _5110;
    wire [1:0] _5128;
    wire _5109;
    wire [1:0] _5131;
    wire _397;
    wire [1:0] _5133;
    wire [1:0] _5135;
    wire [1:0] _398;
    reg [1:0] _412;
    wire _1374;
    wire _400;
    wire _3276;
    wire _3278;
    wire _5137;
    wire _5147;
    wire _401;
    reg f_sweeping;
    wire _5160;
    wire _402;
    reg f_image_valid;
    wire _404;
    wire _2420;
    wire _2421;
    wire [7:0] _5184;
    wire [7:0] _405;
    reg [7:0] f_pout;
    wire _3201;
    wire [23:0] _407;
    wire [2:0] _3197;
    reg _3208;
    wire [7:0] _3272;
    wire [7:0] _5186;
    assign _1367 = _104[11:0];
    assign _1364 = _1357 < _1354;
    assign _1365 = _1339 & _1364;
    assign _1366 = _1365 ? _1354 : _1357;
    assign _1368 = _1366 < _1367;
    assign _1369 = _1368 ? _1367 : _1366;
    assign _1370 = _1350 ? _1366 : _1369;
    assign _1356 = 12'b000000000000;
    assign _1213 = 12'b111111111111;
    assign _1210 = _1208[11:0];
    assign _1207 = 13'b0000000000000;
    assign _1204 = 10'b0000000000;
    assign _1205 = { _1204,
                     _1201 };
    assign _1206 = _1197 - _1205;
    assign _1200 = 3'b000;
    always @* begin
        case (f_winner)
        0:
            _1180 <= _779;
        1:
            _1180 <= _955;
        2:
            _1180 <= _1093;
        default:
            _1180 <= _1179;
        endcase
    end
    assign _1 = _1180;
    always @(posedge _390) begin
        if (_388)
            _1201 <= _1200;
        else
            _1201 <= _1;
    end
    assign _1202 = { _1204,
                     _1201 };
    assign _1187 = 13'b1111111111111;
    assign _1186 = _1184[12:0];
    assign _1181 = 16'b0001111111111111;
    assign _1185 = _1181 < _1184;
    assign _1188 = _1185 ? _1187 : _1186;
    assign _2 = _1188;
    always @(posedge _390) begin
        if (_388)
            _1197 <= _1207;
        else
            _1197 <= _2;
    end
    assign _1203 = _1197 < _1202;
    assign _1208 = _1203 ? _1207 : _1206;
    assign _1194 = 13'b0111111111111;
    assign _1209 = _1194 < _1208;
    assign _1212 = _1209 ? _1213 : _1210;
    assign _1192 = 1'b0;
    assign _1189 = 16'b1111111111111111;
    assign _1190 = _1184 == _1189;
    assign _3 = _1190;
    always @(posedge _390) begin
        if (_388)
            _1193 <= _1192;
        else
            _1193 <= _3;
    end
    assign _1214 = _1193 ? _1213 : _1212;
    assign _4 = _1214;
    always @(posedge _390) begin
        if (_388)
            _1357 <= _1356;
        else
            _1357 <= _4;
    end
    assign _1217 = _1184[11:0];
    always @* begin
        case (f_winner)
        0:
            _1183 <= _460;
        1:
            _1183 <= _869;
        2:
            _1183 <= _1007;
        default:
            _1183 <= _1182;
        endcase
    end
    always @* begin
        case (_1183)
        0:
            _1184 <= _463;
        1:
            _1184 <= _466;
        2:
            _1184 <= _469;
        default:
            _1184 <= _469;
        endcase
    end
    assign _1215 = 16'b0000111111111111;
    assign _1216 = _1215 < _1184;
    assign _1219 = _1216 ? _1213 : _1217;
    assign _5 = _1219;
    always @(posedge _390) begin
        if (_388)
            _1354 <= _1356;
        else
            _1354 <= _5;
    end
    assign _1358 = _1354 < _1357;
    assign _1359 = _1339 & _1358;
    assign _1360 = _1359 ? _1354 : _1357;
    assign _1351 = _104[23:12];
    assign _1361 = _1351 < _1360;
    assign _1362 = _1361 ? _1351 : _1360;
    assign _1349 = 8'b00000000;
    assign _1350 = _1334 == _1349;
    assign _1363 = _1350 ? _1360 : _1362;
    assign _1347 = 8'b11111111;
    assign _1346 = _1344[7:0];
    assign _1341 = 2'b10;
    assign _1340 = 2'b01;
    assign _1329 = _1325 == _1328;
    assign _1321 = _1317 & _1320;
    assign _1330 = _1321 & _1329;
    assign _6 = _1330;
    always @(posedge _390) begin
        if (_388)
            _1339 <= _1192;
        else
            _1339 <= _6;
    end
    assign _1342 = _1339 ? _1341 : _1340;
    assign _1336 = 7'b0000000;
    assign _1343 = { _1336,
                     _1342 };
    assign _1334 = _104[31:24];
    assign _1335 = { gnd,
                     _1334 };
    assign _1344 = _1335 + _1343;
    assign _1345 = _1344[8:8];
    assign _1348 = _1345 ? _1347 : _1346;
    assign _1371 = { _1348,
                     _1363,
                     _1370 };
    assign _8 = host_cov_wdata;
    assign _1372 = _1333 ? _1371 : _8;
    assign _1385 = _1333 | f_host_cov_we;
    assign _1383 = ~ f_sweeping;
    assign _1378 = ~ _1320;
    assign _1376 = ~ _1333;
    assign _1375 = _73 & _1374;
    assign _1377 = _1375 & _1376;
    assign _1379 = _1377 & _1378;
    assign f_host_cov_we = _1379 & _1383;
    assign _1387 = ~ f_host_cov_we;
    assign _1386 = ~ _1333;
    assign _1388 = _1386 & _1387;
    assign _12 = _1328;
    always @(posedge _390) begin
        if (_388)
            _1392 <= _1349;
        else
            _1392 <= _12;
    end
    assign _14 = host_cov_addr;
    assign _1389 = _1320 ? _1328 : _14;
    assign _1393 = _1333 ? _1392 : _1389;
    assign _1570 = _1562 & _1560;
    assign _1569 = _1562 & _1558;
    assign _1568 = _1562 & _1556;
    assign _1567 = _1562 & _1554;
    assign _1566 = _1562 & _1551;
    assign _1565 = _1562 & _1548;
    assign _1564 = _1562 & _1544;
    assign _1562 = ~ _1535;
    assign _1563 = _1562 & _1540;
    assign _1560 = _1553 & _1550;
    assign _1561 = _1535 & _1560;
    assign _1558 = _1553 & _1547;
    assign _1559 = _1535 & _1558;
    assign _1556 = _1553 & _1543;
    assign _1557 = _1535 & _1556;
    assign _1553 = ~ _1536;
    assign _1554 = _1553 & _1539;
    assign _1555 = _1535 & _1554;
    assign _1550 = _1546 & _1542;
    assign _1551 = _1536 & _1550;
    assign _1552 = _1535 & _1551;
    assign _1546 = ~ _1537;
    assign _1547 = _1546 & _1538;
    assign _1548 = _1536 & _1547;
    assign _1549 = _1535 & _1548;
    assign _1542 = ~ _1538;
    assign _1543 = _1537 & _1542;
    assign _1544 = _1536 & _1543;
    assign _1545 = _1535 & _1544;
    assign _1538 = _1534[0:0];
    assign _1537 = _1534[1:1];
    assign _1539 = _1537 & _1538;
    assign _1536 = _1534[2:2];
    assign _1540 = _1536 & _1539;
    assign _1534 = _1533[3:0];
    assign _1535 = _1534[3:3];
    assign _1541 = _1535 & _1540;
    assign _1571 = { _1541,
                     _1545,
                     _1549,
                     _1552,
                     _1555,
                     _1557,
                     _1559,
                     _1561,
                     _1563,
                     _1564,
                     _1565,
                     _1566,
                     _1567,
                     _1568,
                     _1569,
                     _1570 };
    assign _1517 = ~ _1516;
    assign _1518 = f_store_we | _1517;
    assign _1573 = _1518 ? _1189 : _1571;
    assign _18 = host_rec_wdata;
    assign _1773 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _19 = _1773;
    always @(posedge _390) begin
        if (_388)
            f_pkt_wd0 <= _1349;
        else
            f_pkt_wd0 <= _19;
    end
    assign _1973 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _20 = _1973;
    always @(posedge _390) begin
        if (_388)
            f_pkt_wd1 <= _1349;
        else
            f_pkt_wd1 <= _20;
    end
    assign _22 = host_pkt_wdata;
    assign _1986 = _1982 ? _22 : _1985;
    assign _23 = _1986;
    always @(posedge _390) begin
        if (_388)
            _1985 <= _1349;
        else
            _1985 <= _23;
    end
    assign _1987 = f_pkt_g1 ? f_pkt_wd1 : _1985;
    assign _1988 = f_pkt_g0 ? f_pkt_wd0 : _1987;
    assign _1989 = { _1988,
                     _1988 };
    assign _1990 = { _1989,
                     _1989 };
    assign _1991 = { _1990,
                     _1990 };
    assign _1992 = { _1991,
                     _1991 };
    assign _1993 = f_store_we ? _18 : _1992;
    assign _1515 = f_pkt_gh & _1514;
    assign _1499 = f_pkt_g1 & _1496;
    assign _1451 = f_pkt_g0 & _1448;
    assign _1500 = _1451 | _1499;
    assign _1516 = _1500 | _1515;
    assign _1994 = f_store_we | _1516;
    assign _1999 = ~ _1514;
    assign _2000 = f_pkt_gh & _1999;
    assign _1997 = f_pkt_g1 & f_pkt_tx_req1;
    assign _1996 = f_pkt_g0 & f_pkt_tx_req0;
    assign _1998 = _1996 | _1997;
    assign _2001 = _1998 | _2000;
    assign _1995 = f_fetch_rd | f_sweeping;
    assign _2002 = _1995 | _2001;
    assign _2014 = f_beat[1:0];
    assign _2015 = { _1324,
                     _2014 };
    assign _2012 = f_sw_cnt[11:4];
    assign _28 = host_rec_waddr;
    assign _1531 = f_pkt_addr0[11:0];
    assign _2003 = f_pkt_addr0[11:0];
    assign _2004 = f_pkt_acc0 ? _2003 : f_pkt_wa0;
    assign _29 = _2004;
    always @(posedge _390) begin
        if (_388)
            f_pkt_wa0 <= _1356;
        else
            f_pkt_wa0 <= _29;
    end
    assign _1532 = f_pkt_tx_req0 ? _1531 : f_pkt_wa0;
    assign _1525 = f_pkt_addr1[11:0];
    assign _2005 = f_pkt_addr1[11:0];
    assign _2006 = f_pkt_acc1 ? _2005 : f_pkt_wa1;
    assign _30 = _2006;
    always @(posedge _390) begin
        if (_388)
            f_pkt_wa1 <= _1356;
        else
            f_pkt_wa1 <= _30;
    end
    assign _1526 = f_pkt_tx_req1 ? _1525 : f_pkt_wa1;
    assign _1527 = f_pkt_g1 ? _1526 : _1521;
    assign _1533 = f_pkt_g0 ? _1532 : _1527;
    assign _2007 = _1533[11:4];
    assign _2008 = f_store_we ? _28 : _2007;
    assign _2013 = f_sweeping ? _2012 : _2008;
    assign _2016 = f_fetch_rd ? _2015 : _2013;
    assign _2017 = { _1480,
                     _1427 };
    assign _2044 = _382[127:120];
    assign _2043 = _382[119:112];
    assign _2042 = _382[111:104];
    assign _2041 = _382[103:96];
    assign _2040 = _382[95:88];
    assign _2039 = _382[87:80];
    assign _2038 = _382[79:72];
    assign _2037 = _382[71:64];
    assign _2036 = _382[63:56];
    assign _2035 = _382[55:48];
    assign _2034 = _382[47:40];
    assign _2033 = _382[39:32];
    assign _2032 = _382[31:24];
    assign _2031 = _382[23:16];
    assign _2030 = _382[15:8];
    assign _2029 = _382[7:0];
    assign _2027 = 4'b0000;
    assign _2018 = _1982 ? _58 : _1521;
    assign _34 = _2018;
    always @(posedge _390) begin
        if (_388)
            _1521 <= _1356;
        else
            _1521 <= _34;
    end
    assign _2019 = _1521[3:0];
    assign _35 = _2019;
    always @(posedge _390) begin
        if (_388)
            _2028 <= _2027;
        else
            _2028 <= _35;
    end
    always @* begin
        case (_2028)
        0:
            _2045 <= _2029;
        1:
            _2045 <= _2030;
        2:
            _2045 <= _2031;
        3:
            _2045 <= _2032;
        4:
            _2045 <= _2033;
        5:
            _2045 <= _2034;
        6:
            _2045 <= _2035;
        7:
            _2045 <= _2036;
        8:
            _2045 <= _2037;
        9:
            _2045 <= _2038;
        10:
            _2045 <= _2039;
        11:
            _2045 <= _2040;
        12:
            _2045 <= _2041;
        13:
            _2045 <= _2042;
        14:
            _2045 <= _2043;
        default:
            _2045 <= _2044;
        endcase
    end
    assign _2046 = _2022 ? _2045 : _2025;
    assign _36 = _2046;
    always @(posedge _390) begin
        if (_388)
            _2025 <= _1349;
        else
            _2025 <= _36;
    end
    assign _2083 = 3'b001;
    assign _2084 = _2082 ? _2083 : _2073;
    assign _2071 = 3'b100;
    assign _2070 = 3'b010;
    assign _2072 = f_lane0_out ? _2071 : _2070;
    assign _2073 = _2066 ? _2072 : _2069;
    assign _2085 = _1664 ? _2084 : _2073;
    assign _2087 = _2051 ? _1200 : _2085;
    assign _2089 = _2049 ? _1200 : _2087;
    assign _39 = _2089;
    always @(posedge _390) begin
        if (_388)
            _2069 <= _1200;
        else
            _2069 <= _39;
    end
    assign _2134 = { _738,
                     _741,
                     _744,
                     _747,
                     gnd,
                     _2069 };
    assign _2127 = _2125 ? _2083 : _2116;
    assign _2115 = f_lane1_out ? _2071 : _2070;
    assign _2116 = _2109 ? _2115 : _2112;
    assign _2128 = _1864 ? _2127 : _2116;
    assign _2130 = _2094 ? _1200 : _2128;
    assign _2132 = _2092 ? _1200 : _2130;
    assign _40 = _2132;
    always @(posedge _390) begin
        if (_388)
            _2112 <= _1200;
        else
            _2112 <= _40;
    end
    assign _2133 = { _752,
                     _755,
                     _758,
                     _761,
                     gnd,
                     _2112 };
    assign _2135 = { _2133,
                     _2134 };
    assign _2163 = 8'b00000001;
    assign _2164 = _2158 + _2163;
    assign _2160 = _2158 == _1347;
    assign _2161 = ~ _2160;
    assign _2152 = ~ _1703;
    assign _2149 = _1737 == _1200;
    assign _2150 = ~ _2149;
    assign _2146 = _1412 | _738;
    assign _2143 = ~ _1705;
    assign _2144 = _2049 & _2143;
    assign _2145 = _2144 & _361;
    assign _2147 = _2145 & _2146;
    assign _2151 = _2147 & _2150;
    assign _2153 = _2151 & _2152;
    assign _2142 = _2138 & _2141;
    assign _2154 = _2142 | _2153;
    assign _2155 = _2154 | _87;
    assign _2162 = _2155 & _2161;
    assign _2165 = _2162 ? _2164 : _2158;
    assign _2167 = _47 ? _1349 : _2165;
    assign _42 = _2167;
    always @(posedge _390) begin
        if (_388)
            _2158 <= _1349;
        else
            _2158 <= _42;
    end
    assign _2203 = _2197 + _2163;
    assign _2199 = _2197 == _1347;
    assign _2200 = ~ _2199;
    assign _2191 = ~ _1903;
    assign _2188 = _1937 == _1200;
    assign _2189 = ~ _2188;
    assign _2185 = _1465 | _752;
    assign _2182 = ~ _1905;
    assign _2183 = _2092 & _2182;
    assign _2184 = _2183 & _312;
    assign _2186 = _2184 & _2185;
    assign _2190 = _2186 & _2189;
    assign _2192 = _2190 & _2191;
    assign _2141 = _365 ? _2140 : _726;
    assign _2180 = _2177 & _2141;
    assign _2181 = _2179 | _2180;
    assign _2193 = _2181 | _2192;
    assign _2194 = _2193 | _86;
    assign _2201 = _2194 & _2200;
    assign _2204 = _2201 ? _2203 : _2197;
    assign _2206 = _47 ? _1349 : _2204;
    assign _43 = _2206;
    always @(posedge _390) begin
        if (_388)
            _2197 <= _1349;
        else
            _2197 <= _43;
    end
    assign _2246 = _2240 + _2163;
    assign _2242 = _2240 == _1347;
    assign _2243 = ~ _2242;
    assign _2236 = _2233 & _726;
    assign _2237 = _2235 | _2236;
    assign _2244 = _2237 & _2243;
    assign _2247 = _2244 ? _2246 : _2240;
    assign _2249 = _47 ? _1349 : _2247;
    assign _44 = _2249;
    always @(posedge _390) begin
        if (_388)
            _2240 <= _1349;
        else
            _2240 <= _44;
    end
    assign _2261 = _2255 + _2163;
    assign _2257 = _2255 == _1347;
    assign _2258 = ~ _2257;
    assign _2259 = _2252 & _2258;
    assign _2262 = _2259 ? _2261 : _2255;
    assign _2264 = _47 ? _1349 : _2262;
    assign _45 = _2264;
    always @(posedge _390) begin
        if (_388)
            _2255 <= _1349;
        else
            _2255 <= _45;
    end
    assign _2277 = _2271 + _2163;
    assign _2273 = _2271 == _1347;
    assign _2274 = ~ _2273;
    assign _2275 = _2268 & _2274;
    assign _2278 = _2275 ? _2277 : _2271;
    assign _47 = host_drop_clear;
    assign _2280 = _47 ? _1349 : _2278;
    assign _48 = _2280;
    always @(posedge _390) begin
        if (_388)
            _2271 <= _1349;
        else
            _2271 <= _48;
    end
    assign _2281 = { _2271,
                     _2255,
                     _2240,
                     _2197,
                     _2158 };
    assign _2332 = 1'b1;
    assign _2294 = _2213 & _2293;
    assign _2328 = _2294 & _2327;
    assign _2333 = _2328 ? _2332 : _2331;
    assign _2335 = _75 ? _1192 : _2333;
    assign _50 = _2335;
    always @(posedge _390) begin
        if (_388)
            _2331 <= _1192;
        else
            _2331 <= _50;
    end
    assign _2339 = { _1466,
                     _1413 };
    assign _2400 = _2396 ? _2388 : _2399;
    assign _2402 = _75 ? _1200 : _2400;
    assign _55 = _2402;
    always @(posedge _390) begin
        if (_388)
            _2399 <= _1200;
        else
            _2399 <= _55;
    end
    assign _2395 = ~ _2394;
    assign _2385 = _2342 ? _2083 : _2070;
    assign _2381 = 3'b011;
    assign _2382 = _2355 ? _2381 : _2071;
    assign _2386 = _2350 ? _2385 : _2382;
    assign _2377 = 3'b101;
    assign _2376 = 3'b110;
    assign _2378 = _2369 ? _2377 : _2376;
    assign _2375 = 3'b111;
    assign _2379 = _2371 ? _2378 : _2375;
    assign _2387 = _2365 ? _2386 : _2379;
    assign _58 = host_pkt_addr;
    assign _1974 = { gnd,
                     _58 };
    assign _1975 = _1974 < _1439;
    assign _1976 = _60 & _1975;
    assign _60 = host_pkt_we;
    assign _2403 = _1982 ? _60 : _1514;
    assign _61 = _2403;
    always @(posedge _390) begin
        if (_388)
            _1514 <= _1192;
        else
            _1514 <= _61;
    end
    assign _2404 = ~ _1514;
    assign _2405 = f_pkt_gh & _2404;
    assign _62 = _2405;
    always @(posedge _390) begin
        if (_388)
            _2022 <= _1192;
        else
            _2022 <= _62;
    end
    assign _1505 = f_pkt_tx_req1 | _1496;
    assign _1506 = ~ _1505;
    assign _1502 = f_pkt_tx_req0 | _1448;
    assign _1503 = ~ _1502;
    assign _1501 = ~ _1401;
    assign _1504 = _1501 & _1503;
    assign _1507 = _1504 & _1506;
    assign f_pkt_gh = _1507 & _1510;
    assign _2408 = f_pkt_gh ? _1192 : _1510;
    assign _1981 = ~ f_sweeping;
    assign _1979 = ~ _1978;
    assign _1980 = _66 & _1979;
    assign _1982 = _1980 & _1981;
    assign _2410 = _1982 ? _2332 : _2408;
    assign _2412 = f_spec_we ? _1192 : _2410;
    assign _63 = _2412;
    always @(posedge _390) begin
        if (_388)
            _1510 <= _1192;
        else
            _1510 <= _63;
    end
    assign _2413 = _1510 | _2022;
    assign _64 = _2413;
    assign _1977 = _64 | _1976;
    assign _1978 = _66 & _1977;
    assign _2370 = _187 & _365;
    assign _66 = host_pkt_req;
    assign _2366 = _298 | _73;
    assign _2367 = _2366 | _71;
    assign _2368 = _2367 | _66;
    assign _2369 = f_sweeping & _2368;
    assign _2371 = _2369 | _2370;
    assign _2372 = _2371 | _1978;
    assign _2361 = f_image_valid & _2360;
    assign _2362 = ~ _2361;
    assign _2363 = _404 & _2362;
    assign _2353 = _68[1:1];
    assign _2354 = _2353 & _1466;
    assign _68 = host_lane_we;
    assign _2351 = _68[0:0];
    assign _2352 = _2351 & _1413;
    assign _2355 = _2352 | _2354;
    assign _2364 = _2355 | _2363;
    assign _69 = _1320;
    always @(posedge _390) begin
        if (_388)
            _1333 <= _1192;
        else
            _1333 <= _69;
    end
    assign _2347 = _1320 | _1333;
    assign _2346 = _73 & _1374;
    assign _2348 = _2346 & _2347;
    assign _2344 = ~ _1374;
    assign _71 = host_cov_re;
    assign _73 = host_cov_we;
    assign _2343 = _73 | _71;
    assign _2345 = _2343 & _2344;
    assign _2349 = _2345 | _2348;
    assign _2341 = ~ _1374;
    assign _2340 = _298 | _293;
    assign _2342 = _2340 & _2341;
    assign _2350 = _2342 | _2349;
    assign _2365 = _2350 | _2364;
    assign _2373 = _2365 | _2372;
    assign _2388 = _2373 ? _2387 : _1200;
    assign _2390 = _2388 == _1200;
    assign _2391 = ~ _2390;
    assign _2396 = _2391 & _2395;
    assign _2415 = _2396 ? _2332 : _2394;
    assign _75 = host_err_clear;
    assign _2417 = _75 ? _1192 : _2415;
    assign _76 = _2417;
    always @(posedge _390) begin
        if (_388)
            _2394 <= _1192;
        else
            _2394 <= _76;
    end
    assign _78 = _1325;
    always @(posedge _390) begin
        if (_388)
            _1328 <= _1349;
        else
            _1328 <= _78;
    end
    assign _1325 = { _1324,
                     f_winner };
    assign _2266 = _1325 == _1328;
    assign _2267 = ~ _2266;
    assign _2418 = ~ _1320;
    assign _2419 = _1317 & _2418;
    assign _79 = _2419;
    always @(posedge _390) begin
        if (_388)
            _1320 <= _1192;
        else
            _1320 <= _79;
    end
    assign _81 = host_cover_en;
    assign _1317 = _1316 & _81;
    assign _2265 = _1317 & _1320;
    assign _2268 = _2265 & _2267;
    assign _2426 = _2268 ? _2332 : _2424;
    assign _2428 = _2421 ? _1192 : _2426;
    assign _82 = _2428;
    always @(posedge _390) begin
        if (_388)
            _2424 <= _1192;
        else
            _2424 <= _82;
    end
    assign _2252 = _118 & _2251;
    assign _2433 = _2252 ? _2332 : _2431;
    assign _2435 = _2421 ? _1192 : _2433;
    assign _84 = _2435;
    always @(posedge _390) begin
        if (_388)
            _2431 <= _1192;
        else
            _2431 <= _84;
    end
    assign _2436 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _2436;
    assign _86 = f_pkt_drop1;
    assign _2438 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _2438;
    assign _87 = f_pkt_drop0;
    assign _2445 = _87 | _86;
    assign _2443 = _366 & _2140;
    assign _2234 = ~ _2233;
    assign _2227 = _2209 & f_eng_push;
    assign _2235 = _2227 & _2234;
    assign _2178 = ~ _2177;
    assign _2174 = _2170 & _2173;
    assign _2179 = _2174 & _2178;
    assign _2440 = _2179 | _2235;
    assign _88 = _2440;
    assign _2441 = f_rx_push & _726;
    assign _2442 = _2441 | _88;
    assign _2444 = _2442 | _2443;
    assign _2446 = _2444 | _2445;
    assign _2451 = _2446 ? _2332 : _2449;
    assign _2453 = _2421 ? _1192 : _2451;
    assign _89 = _2453;
    always @(posedge _390) begin
        if (_388)
            _2449 <= _1192;
        else
            _2449 <= _89;
    end
    assign _2457 = _820[61:61];
    assign _2458 = _2212 & _2457;
    assign _2463 = _2458 ? _2332 : _2461;
    assign _93 = host_irq_ack;
    assign _2465 = _93 ? _1192 : _2463;
    assign _2467 = _2421 ? _1192 : _2465;
    assign _94 = _2467;
    always @(posedge _390) begin
        if (_388)
            _2461 <= _1192;
        else
            _2461 <= _94;
    end
    assign _2496 = f_policy == _2495;
    assign _2498 = _2496 ? _2332 : _2456;
    assign _2494 = f_policy == _3119;
    assign _2500 = _2494 ? _2332 : _2498;
    assign _2501 = f_viol_now ? _2500 : _2456;
    assign _2502 = _1316 ? _2456 : _2501;
    assign _2469 = _412 == _1341;
    assign _2503 = _2469 ? _2502 : _2456;
    assign _2505 = _2421 ? _1192 : _2503;
    assign _95 = _2505;
    always @(posedge _390) begin
        if (_388)
            _2456 <= _1192;
        else
            _2456 <= _95;
    end
    assign _2520 = ~ _2519;
    assign _97 = host_tx_wm;
    assign _2513 = { gnd,
                     _97 };
    assign _2514 = _2513 < _367;
    assign _2515 = ~ _2514;
    assign _99 = host_tx_wm_en;
    assign _2516 = _99 & _2515;
    assign _2508 = 5'b00001;
    assign _2506 = 5'b00000;
    assign _101 = host_rx_wm;
    assign _2507 = _101 == _2506;
    assign _2509 = _2507 ? _2508 : _101;
    assign _2510 = { gnd,
                     _2509 };
    assign _2511 = _185 < _2510;
    assign _2512 = ~ _2511;
    assign _2517 = _2512 | _2516;
    assign _2521 = _2517 | _2520;
    assign _2522 = _2521 | _2456;
    assign _2523 = _2522 | _2461;
    assign _104 = ram_cov_rdata;
    assign _2526 = 32'b00000000000000000000000000000000;
    assign _2524 = ~ f_sweeping;
    assign _2525 = _1374 & _2524;
    assign _2527 = _2525 ? _104 : _2526;
    assign _2901 = _2532 == _2375;
    assign _2902 = _2529 & _2901;
    assign _2899 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _390) begin
        if (_388)
            _2903 <= _2899;
        else
            if (_2902)
                _2903 <= _117;
    end
    assign _2895 = _2532 == _2376;
    assign _2896 = _2529 & _2895;
    always @(posedge _390) begin
        if (_388)
            _2897 <= _2899;
        else
            if (_2896)
                _2897 <= _117;
    end
    assign _2889 = _2532 == _2377;
    assign _2890 = _2529 & _2889;
    always @(posedge _390) begin
        if (_388)
            _2891 <= _2899;
        else
            if (_2890)
                _2891 <= _117;
    end
    assign _2883 = _2532 == _2071;
    assign _2884 = _2529 & _2883;
    always @(posedge _390) begin
        if (_388)
            _2885 <= _2899;
        else
            if (_2884)
                _2885 <= _117;
    end
    assign _2877 = _2532 == _2381;
    assign _2878 = _2529 & _2877;
    always @(posedge _390) begin
        if (_388)
            _2879 <= _2899;
        else
            if (_2878)
                _2879 <= _117;
    end
    assign _2871 = _2532 == _2070;
    assign _2872 = _2529 & _2871;
    always @(posedge _390) begin
        if (_388)
            _2873 <= _2899;
        else
            if (_2872)
                _2873 <= _117;
    end
    assign _2865 = _2532 == _2083;
    assign _2866 = _2529 & _2865;
    always @(posedge _390) begin
        if (_388)
            _2867 <= _2899;
        else
            if (_2866)
                _2867 <= _117;
    end
    assign _2534 = _2532 + _2083;
    assign _2535 = _2529 ? _2534 : _2532;
    assign _107 = _2535;
    always @(posedge _390) begin
        if (_388)
            _2532 <= _1200;
        else
            _2532 <= _107;
    end
    assign _2859 = _2532 == _1200;
    assign _2860 = _2529 & _2859;
    assign _2826 = _2717 - _2822;
    assign _2543 = 29'b11111111111111111111111111111;
    assign _2542 = 29'b00000000000000000000000000000;
    assign _2545 = 29'b00000000000000000000000000001;
    assign _2546 = ts_hi_m1 + _2545;
    assign _2539 = ts_reg[2:0];
    assign _2541 = _2539 == _2375;
    assign _2547 = _2541 ? _2546 : ts_hi_m1;
    assign _108 = _2547;
    always @(posedge _390) begin
        if (_388)
            ts_hi_m1 <= _2543;
        else
            ts_hi_m1 <= _108;
    end
    assign _2824 = ts_reg[31:3];
    assign _2565 = _2552 + _2083;
    assign _2561 = _2552 == _2375;
    assign _2562 = ~ _2561;
    assign _2559 = _813[0:0];
    assign _2563 = _2559 & _2562;
    assign _2566 = _2563 ? _2565 : _2552;
    assign _2556 = _813[0:0];
    assign _2557 = ~ _2556;
    assign _2554 = _448[0:0];
    assign _2553 = f_chg_now[0:0];
    assign _2555 = _2553 & _2554;
    assign _2558 = _2555 & _2557;
    assign _2568 = _2558 ? _2083 : _2566;
    assign _2549 = _412 == _1340;
    assign _2569 = _2549 ? _2568 : _2552;
    assign _109 = _2569;
    always @(posedge _390) begin
        if (_388)
            _2552 <= _1200;
        else
            _2552 <= _109;
    end
    assign _2815 = _813[0:0];
    assign _2817 = _2815 ? _2552 : _1200;
    assign _2586 = _2573 + _2083;
    assign _2582 = _2573 == _2375;
    assign _2583 = ~ _2582;
    assign _2580 = _813[1:1];
    assign _2584 = _2580 & _2583;
    assign _2587 = _2584 ? _2586 : _2573;
    assign _2577 = _813[1:1];
    assign _2578 = ~ _2577;
    assign _2575 = _448[1:1];
    assign _2574 = f_chg_now[1:1];
    assign _2576 = _2574 & _2575;
    assign _2579 = _2576 & _2578;
    assign _2589 = _2579 ? _2083 : _2587;
    assign _2570 = _412 == _1340;
    assign _2590 = _2570 ? _2589 : _2573;
    assign _110 = _2590;
    always @(posedge _390) begin
        if (_388)
            _2573 <= _1200;
        else
            _2573 <= _110;
    end
    assign _2812 = _813[1:1];
    assign _2814 = _2812 ? _2573 : _1200;
    assign _2818 = _2774 ? _2817 : _2814;
    assign _2607 = _2594 + _2083;
    assign _2603 = _2594 == _2375;
    assign _2604 = ~ _2603;
    assign _2601 = _813[2:2];
    assign _2605 = _2601 & _2604;
    assign _2608 = _2605 ? _2607 : _2594;
    assign _2598 = _813[2:2];
    assign _2599 = ~ _2598;
    assign _2596 = _448[2:2];
    assign _2595 = f_chg_now[2:2];
    assign _2597 = _2595 & _2596;
    assign _2600 = _2597 & _2599;
    assign _2610 = _2600 ? _2083 : _2608;
    assign _2591 = _412 == _1340;
    assign _2611 = _2591 ? _2610 : _2594;
    assign _111 = _2611;
    always @(posedge _390) begin
        if (_388)
            _2594 <= _1200;
        else
            _2594 <= _111;
    end
    assign _2808 = _813[2:2];
    assign _2810 = _2808 ? _2594 : _1200;
    assign _2628 = _2615 + _2083;
    assign _2624 = _2615 == _2375;
    assign _2625 = ~ _2624;
    assign _2622 = _813[3:3];
    assign _2626 = _2622 & _2625;
    assign _2629 = _2626 ? _2628 : _2615;
    assign _2619 = _813[3:3];
    assign _2620 = ~ _2619;
    assign _2617 = _448[3:3];
    assign _2616 = f_chg_now[3:3];
    assign _2618 = _2616 & _2617;
    assign _2621 = _2618 & _2620;
    assign _2631 = _2621 ? _2083 : _2629;
    assign _2612 = _412 == _1340;
    assign _2632 = _2612 ? _2631 : _2615;
    assign _112 = _2632;
    always @(posedge _390) begin
        if (_388)
            _2615 <= _1200;
        else
            _2615 <= _112;
    end
    assign _2805 = _813[3:3];
    assign _2807 = _2805 ? _2615 : _1200;
    assign _2811 = _2777 ? _2810 : _2807;
    assign _2819 = _2776 ? _2818 : _2811;
    assign _2649 = _2636 + _2083;
    assign _2645 = _2636 == _2375;
    assign _2646 = ~ _2645;
    assign _2643 = _813[4:4];
    assign _2647 = _2643 & _2646;
    assign _2650 = _2647 ? _2649 : _2636;
    assign _2640 = _813[4:4];
    assign _2641 = ~ _2640;
    assign _2638 = _448[4:4];
    assign _2637 = f_chg_now[4:4];
    assign _2639 = _2637 & _2638;
    assign _2642 = _2639 & _2641;
    assign _2652 = _2642 ? _2083 : _2650;
    assign _2633 = _412 == _1340;
    assign _2653 = _2633 ? _2652 : _2636;
    assign _113 = _2653;
    always @(posedge _390) begin
        if (_388)
            _2636 <= _1200;
        else
            _2636 <= _113;
    end
    assign _2800 = _813[4:4];
    assign _2802 = _2800 ? _2636 : _1200;
    assign _2670 = _2657 + _2083;
    assign _2666 = _2657 == _2375;
    assign _2667 = ~ _2666;
    assign _2664 = _813[5:5];
    assign _2668 = _2664 & _2667;
    assign _2671 = _2668 ? _2670 : _2657;
    assign _2661 = _813[5:5];
    assign _2662 = ~ _2661;
    assign _2659 = _448[5:5];
    assign _2658 = f_chg_now[5:5];
    assign _2660 = _2658 & _2659;
    assign _2663 = _2660 & _2662;
    assign _2673 = _2663 ? _2083 : _2671;
    assign _2654 = _412 == _1340;
    assign _2674 = _2654 ? _2673 : _2657;
    assign _114 = _2674;
    always @(posedge _390) begin
        if (_388)
            _2657 <= _1200;
        else
            _2657 <= _114;
    end
    assign _2797 = _813[5:5];
    assign _2799 = _2797 ? _2657 : _1200;
    assign _2803 = _2781 ? _2802 : _2799;
    assign _2691 = _2678 + _2083;
    assign _2687 = _2678 == _2375;
    assign _2688 = ~ _2687;
    assign _2685 = _813[6:6];
    assign _2689 = _2685 & _2688;
    assign _2692 = _2689 ? _2691 : _2678;
    assign _2682 = _813[6:6];
    assign _2683 = ~ _2682;
    assign _2680 = _448[6:6];
    assign _2679 = f_chg_now[6:6];
    assign _2681 = _2679 & _2680;
    assign _2684 = _2681 & _2683;
    assign _2694 = _2684 ? _2083 : _2692;
    assign _2675 = _412 == _1340;
    assign _2695 = _2675 ? _2694 : _2678;
    assign _115 = _2695;
    always @(posedge _390) begin
        if (_388)
            _2678 <= _1200;
        else
            _2678 <= _115;
    end
    assign _2793 = _813[6:6];
    assign _2795 = _2793 ? _2678 : _1200;
    assign _2712 = _2699 + _2083;
    assign _2708 = _2699 == _2375;
    assign _2709 = ~ _2708;
    assign _2706 = _813[7:7];
    assign _2710 = _2706 & _2709;
    assign _2713 = _2710 ? _2712 : _2699;
    assign _2703 = _813[7:7];
    assign _2704 = ~ _2703;
    assign _2701 = _448[7:7];
    assign _2700 = f_chg_now[7:7];
    assign _2702 = _2700 & _2701;
    assign _2705 = _2702 & _2704;
    assign _2715 = _2705 ? _2083 : _2713;
    assign _2696 = _412 == _1340;
    assign _2716 = _2696 ? _2715 : _2699;
    assign _116 = _2716;
    always @(posedge _390) begin
        if (_388)
            _2699 <= _1200;
        else
            _2699 <= _116;
    end
    assign _2790 = _813[7:7];
    assign _2792 = _2790 ? _2699 : _1200;
    assign _2796 = _2784 ? _2795 : _2792;
    assign _2804 = _2783 ? _2803 : _2796;
    assign _2820 = _2780 ? _2819 : _2804;
    assign _2785 = _843[7:7];
    assign _2784 = _843[6:6];
    assign _2786 = _2784 | _2785;
    assign _2782 = _843[5:5];
    assign _2781 = _843[4:4];
    assign _2783 = _2781 | _2782;
    assign _2787 = _2783 | _2786;
    assign _2778 = _843[3:3];
    assign _2777 = _843[2:2];
    assign _2779 = _2777 | _2778;
    assign _2775 = _843[1:1];
    assign _2774 = _843[0:0];
    assign _2776 = _2774 | _2775;
    assign _2780 = _2776 | _2779;
    assign _2788 = _2780 | _2787;
    assign _2821 = _2788 ? _2820 : _1200;
    assign _2763 = f_watch[0:0];
    assign _2762 = _448[0:0];
    assign _2764 = _2762 & _2763;
    assign _2766 = _2764 ? _668 : _1200;
    assign _2758 = f_watch[1:1];
    assign _2757 = _448[1:1];
    assign _2759 = _2757 & _2758;
    assign _2761 = _2759 ? _647 : _1200;
    assign _2767 = _2761 < _2766;
    assign _2768 = _2767 ? _2766 : _2761;
    assign _2751 = f_watch[2:2];
    assign _2750 = _448[2:2];
    assign _2752 = _2750 & _2751;
    assign _2754 = _2752 ? _624 : _1200;
    assign _2746 = f_watch[3:3];
    assign _2745 = _448[3:3];
    assign _2747 = _2745 & _2746;
    assign _2749 = _2747 ? _603 : _1200;
    assign _2755 = _2749 < _2754;
    assign _2756 = _2755 ? _2754 : _2749;
    assign _2769 = _2756 < _2768;
    assign _2770 = _2769 ? _2768 : _2756;
    assign _2737 = f_watch[4:4];
    assign _2736 = _448[4:4];
    assign _2738 = _2736 & _2737;
    assign _2740 = _2738 ? _578 : _1200;
    assign _2732 = f_watch[5:5];
    assign _2731 = _448[5:5];
    assign _2733 = _2731 & _2732;
    assign _2735 = _2733 ? _557 : _1200;
    assign _2741 = _2735 < _2740;
    assign _2742 = _2741 ? _2740 : _2735;
    assign _2725 = f_watch[6:6];
    assign _2724 = _448[6:6];
    assign _2726 = _2724 & _2725;
    assign _2728 = _2726 ? _534 : _1200;
    assign _2720 = f_watch[7:7];
    assign _2719 = _448[7:7];
    assign _2721 = _2719 & _2720;
    assign _2723 = _2721 ? _513 : _1200;
    assign _2729 = _2723 < _2728;
    assign _2730 = _2729 ? _2728 : _2723;
    assign _2743 = _2730 < _2742;
    assign _2744 = _2743 ? _2742 : _2730;
    assign _2771 = _2744 < _2770;
    assign _2772 = _2771 ? _2770 : _2744;
    assign _2773 = f_unexp_now ? _2772 : _1200;
    assign _2822 = f_amb_now ? _2821 : _2773;
    assign _2717 = ts_reg[2:0];
    assign _2823 = _2717 < _2822;
    assign _2825 = _2823 ? ts_hi_m1 : _2824;
    assign _2827 = { _2825,
                     _2826 };
    assign _2831 = { _2827,
                     _1324,
                     _2830,
                     _435 };
    always @(posedge _390) begin
        if (_388)
            _2834 <= _2899;
        else
            _2834 <= _2831;
    end
    assign _117 = _2834;
    always @(posedge _390) begin
        if (_388)
            _2861 <= _2899;
        else
            if (_2860)
                _2861 <= _117;
    end
    assign _2854 = _2852 + _2083;
    assign _2843 = 4'b0001;
    assign _2844 = _119 + _2843;
    assign _2842 = _119 - _2843;
    assign _2845 = _2529 ? _2844 : _2842;
    assign _2250 = 4'b1000;
    assign _2251 = _119 == _2250;
    assign _2528 = ~ _2251;
    always @(posedge _390) begin
        if (_388)
            _2837 <= _1192;
        else
            _2837 <= f_viol_now;
    end
    assign _118 = _2837;
    assign _2529 = _118 & _2528;
    assign _2840 = _2529 ^ _2839;
    assign _2846 = _2840 ? _2845 : _119;
    always @(posedge _390) begin
        if (_388)
            _2849 <= _2027;
        else
            _2849 <= _2846;
    end
    assign _119 = _2849;
    assign _2519 = _119 == _2027;
    assign _2838 = ~ _2519;
    assign _121 = host_vlog_pop;
    assign _2839 = _121 & _2838;
    assign _2855 = _2839 ? _2854 : _2852;
    assign _122 = _2855;
    always @(posedge _390) begin
        if (_388)
            _2852 <= _1200;
        else
            _2852 <= _122;
    end
    always @* begin
        case (_2852)
        0:
            _2904 <= _2861;
        1:
            _2904 <= _2867;
        2:
            _2904 <= _2873;
        3:
            _2904 <= _2879;
        4:
            _2904 <= _2885;
        5:
            _2904 <= _2891;
        6:
            _2904 <= _2897;
        default:
            _2904 <= _2903;
        endcase
    end
    assign _3111 = 5'b11111;
    assign _3112 = _2911 == _3111;
    assign _3113 = _2908 & _3112;
    always @(posedge _390) begin
        if (_388)
            _3114 <= _1349;
        else
            if (_3113)
                _3114 <= _217;
    end
    assign _3105 = 5'b11110;
    assign _3106 = _2911 == _3105;
    assign _3107 = _2908 & _3106;
    always @(posedge _390) begin
        if (_388)
            _3108 <= _1349;
        else
            if (_3107)
                _3108 <= _217;
    end
    assign _3099 = 5'b11101;
    assign _3100 = _2911 == _3099;
    assign _3101 = _2908 & _3100;
    always @(posedge _390) begin
        if (_388)
            _3102 <= _1349;
        else
            if (_3101)
                _3102 <= _217;
    end
    assign _3093 = 5'b11100;
    assign _3094 = _2911 == _3093;
    assign _3095 = _2908 & _3094;
    always @(posedge _390) begin
        if (_388)
            _3096 <= _1349;
        else
            if (_3095)
                _3096 <= _217;
    end
    assign _3087 = 5'b11011;
    assign _3088 = _2911 == _3087;
    assign _3089 = _2908 & _3088;
    always @(posedge _390) begin
        if (_388)
            _3090 <= _1349;
        else
            if (_3089)
                _3090 <= _217;
    end
    assign _3081 = 5'b11010;
    assign _3082 = _2911 == _3081;
    assign _3083 = _2908 & _3082;
    always @(posedge _390) begin
        if (_388)
            _3084 <= _1349;
        else
            if (_3083)
                _3084 <= _217;
    end
    assign _3075 = 5'b11001;
    assign _3076 = _2911 == _3075;
    assign _3077 = _2908 & _3076;
    always @(posedge _390) begin
        if (_388)
            _3078 <= _1349;
        else
            if (_3077)
                _3078 <= _217;
    end
    assign _3069 = 5'b11000;
    assign _3070 = _2911 == _3069;
    assign _3071 = _2908 & _3070;
    always @(posedge _390) begin
        if (_388)
            _3072 <= _1349;
        else
            if (_3071)
                _3072 <= _217;
    end
    assign _3063 = 5'b10111;
    assign _3064 = _2911 == _3063;
    assign _3065 = _2908 & _3064;
    always @(posedge _390) begin
        if (_388)
            _3066 <= _1349;
        else
            if (_3065)
                _3066 <= _217;
    end
    assign _3057 = 5'b10110;
    assign _3058 = _2911 == _3057;
    assign _3059 = _2908 & _3058;
    always @(posedge _390) begin
        if (_388)
            _3060 <= _1349;
        else
            if (_3059)
                _3060 <= _217;
    end
    assign _3051 = 5'b10101;
    assign _3052 = _2911 == _3051;
    assign _3053 = _2908 & _3052;
    always @(posedge _390) begin
        if (_388)
            _3054 <= _1349;
        else
            if (_3053)
                _3054 <= _217;
    end
    assign _3045 = 5'b10100;
    assign _3046 = _2911 == _3045;
    assign _3047 = _2908 & _3046;
    always @(posedge _390) begin
        if (_388)
            _3048 <= _1349;
        else
            if (_3047)
                _3048 <= _217;
    end
    assign _3039 = 5'b10011;
    assign _3040 = _2911 == _3039;
    assign _3041 = _2908 & _3040;
    always @(posedge _390) begin
        if (_388)
            _3042 <= _1349;
        else
            if (_3041)
                _3042 <= _217;
    end
    assign _3033 = 5'b10010;
    assign _3034 = _2911 == _3033;
    assign _3035 = _2908 & _3034;
    always @(posedge _390) begin
        if (_388)
            _3036 <= _1349;
        else
            if (_3035)
                _3036 <= _217;
    end
    assign _3027 = 5'b10001;
    assign _3028 = _2911 == _3027;
    assign _3029 = _2908 & _3028;
    always @(posedge _390) begin
        if (_388)
            _3030 <= _1349;
        else
            if (_3029)
                _3030 <= _217;
    end
    assign _3021 = 5'b10000;
    assign _3022 = _2911 == _3021;
    assign _3023 = _2908 & _3022;
    always @(posedge _390) begin
        if (_388)
            _3024 <= _1349;
        else
            if (_3023)
                _3024 <= _217;
    end
    assign _3015 = 5'b01111;
    assign _3016 = _2911 == _3015;
    assign _3017 = _2908 & _3016;
    always @(posedge _390) begin
        if (_388)
            _3018 <= _1349;
        else
            if (_3017)
                _3018 <= _217;
    end
    assign _3009 = 5'b01110;
    assign _3010 = _2911 == _3009;
    assign _3011 = _2908 & _3010;
    always @(posedge _390) begin
        if (_388)
            _3012 <= _1349;
        else
            if (_3011)
                _3012 <= _217;
    end
    assign _3003 = 5'b01101;
    assign _3004 = _2911 == _3003;
    assign _3005 = _2908 & _3004;
    always @(posedge _390) begin
        if (_388)
            _3006 <= _1349;
        else
            if (_3005)
                _3006 <= _217;
    end
    assign _2997 = 5'b01100;
    assign _2998 = _2911 == _2997;
    assign _2999 = _2908 & _2998;
    always @(posedge _390) begin
        if (_388)
            _3000 <= _1349;
        else
            if (_2999)
                _3000 <= _217;
    end
    assign _2991 = 5'b01011;
    assign _2992 = _2911 == _2991;
    assign _2993 = _2908 & _2992;
    always @(posedge _390) begin
        if (_388)
            _2994 <= _1349;
        else
            if (_2993)
                _2994 <= _217;
    end
    assign _2985 = 5'b01010;
    assign _2986 = _2911 == _2985;
    assign _2987 = _2908 & _2986;
    always @(posedge _390) begin
        if (_388)
            _2988 <= _1349;
        else
            if (_2987)
                _2988 <= _217;
    end
    assign _2979 = 5'b01001;
    assign _2980 = _2911 == _2979;
    assign _2981 = _2908 & _2980;
    always @(posedge _390) begin
        if (_388)
            _2982 <= _1349;
        else
            if (_2981)
                _2982 <= _217;
    end
    assign _2973 = 5'b01000;
    assign _2974 = _2911 == _2973;
    assign _2975 = _2908 & _2974;
    always @(posedge _390) begin
        if (_388)
            _2976 <= _1349;
        else
            if (_2975)
                _2976 <= _217;
    end
    assign _2967 = 5'b00111;
    assign _2968 = _2911 == _2967;
    assign _2969 = _2908 & _2968;
    always @(posedge _390) begin
        if (_388)
            _2970 <= _1349;
        else
            if (_2969)
                _2970 <= _217;
    end
    assign _2961 = 5'b00110;
    assign _2962 = _2911 == _2961;
    assign _2963 = _2908 & _2962;
    always @(posedge _390) begin
        if (_388)
            _2964 <= _1349;
        else
            if (_2963)
                _2964 <= _217;
    end
    assign _2955 = 5'b00101;
    assign _2956 = _2911 == _2955;
    assign _2957 = _2908 & _2956;
    always @(posedge _390) begin
        if (_388)
            _2958 <= _1349;
        else
            if (_2957)
                _2958 <= _217;
    end
    assign _2949 = 5'b00100;
    assign _2950 = _2911 == _2949;
    assign _2951 = _2908 & _2950;
    always @(posedge _390) begin
        if (_388)
            _2952 <= _1349;
        else
            if (_2951)
                _2952 <= _217;
    end
    assign _2943 = 5'b00011;
    assign _2944 = _2911 == _2943;
    assign _2945 = _2908 & _2944;
    always @(posedge _390) begin
        if (_388)
            _2946 <= _1349;
        else
            if (_2945)
                _2946 <= _217;
    end
    assign _2937 = 5'b00010;
    assign _2938 = _2911 == _2937;
    assign _2939 = _2908 & _2938;
    always @(posedge _390) begin
        if (_388)
            _2940 <= _1349;
        else
            if (_2939)
                _2940 <= _217;
    end
    assign _2932 = _2911 == _2508;
    assign _2933 = _2908 & _2932;
    always @(posedge _390) begin
        if (_388)
            _2934 <= _1349;
        else
            if (_2933)
                _2934 <= _217;
    end
    assign _2913 = _2911 + _2508;
    assign _2914 = _2908 ? _2913 : _2911;
    assign _125 = _2914;
    always @(posedge _390) begin
        if (_388)
            _2911 <= _2506;
        else
            _2911 <= _125;
    end
    assign _2926 = _2911 == _2506;
    assign _2927 = _2908 & _2926;
    always @(posedge _390) begin
        if (_388)
            _2928 <= _1349;
        else
            if (_2927)
                _2928 <= _217;
    end
    assign _2921 = _2919 + _2508;
    assign _2922 = _2916 ? _2921 : _2919;
    assign _126 = _2922;
    always @(posedge _390) begin
        if (_388)
            _2919 <= _2506;
        else
            _2919 <= _126;
    end
    always @* begin
        case (_2919)
        0:
            _3115 <= _2928;
        1:
            _3115 <= _2934;
        2:
            _3115 <= _2940;
        3:
            _3115 <= _2946;
        4:
            _3115 <= _2952;
        5:
            _3115 <= _2958;
        6:
            _3115 <= _2964;
        7:
            _3115 <= _2970;
        8:
            _3115 <= _2976;
        9:
            _3115 <= _2982;
        10:
            _3115 <= _2988;
        11:
            _3115 <= _2994;
        12:
            _3115 <= _3000;
        13:
            _3115 <= _3006;
        14:
            _3115 <= _3012;
        15:
            _3115 <= _3018;
        16:
            _3115 <= _3024;
        17:
            _3115 <= _3030;
        18:
            _3115 <= _3036;
        19:
            _3115 <= _3042;
        20:
            _3115 <= _3048;
        21:
            _3115 <= _3054;
        22:
            _3115 <= _3060;
        23:
            _3115 <= _3066;
        24:
            _3115 <= _3072;
        25:
            _3115 <= _3078;
        26:
            _3115 <= _3084;
        27:
            _3115 <= _3090;
        28:
            _3115 <= _3096;
        29:
            _3115 <= _3102;
        30:
            _3115 <= _3108;
        default:
            _3115 <= _3114;
        endcase
    end
    assign _3116 = 32'b00000000000000000000000000000001;
    assign _3117 = ts_reg + _3116;
    assign _130 = _3117;
    always @(posedge _390) begin
        if (_388)
            ts_reg <= _2526;
        else
            ts_reg <= _130;
    end
    assign _3119 = 2'b00;
    assign _2828 = { _2483,
                     f_unexp_now };
    assign _2830 = f_amb_now ? _3119 : _2828;
    always @(posedge _390) begin
        if (_388)
            _3120 <= _3119;
        else
            _3120 <= _2830;
    end
    always @(posedge _390) begin
        if (_388)
            _3123 <= _1192;
        else
            _3123 <= f_viol_now;
    end
    always @(posedge _390) begin
        if (_388)
            _3126 <= _3119;
        else
            _3126 <= f_winner;
    end
    always @(posedge _390) begin
        if (_388)
            _3129 <= _1192;
        else
            _3129 <= _1316;
    end
    assign _3130 = _820[60:60];
    assign _3131 = f_in_eval & _3130;
    assign _3132 = ~ _1374;
    assign _3273 = _143 & _3272;
    assign _3274 = ~ _3273;
    assign _3154 = _820[23:16];
    assign _3152 = _837[86:79];
    assign _3151 = _831[86:79];
    assign _3150 = _825[86:79];
    assign _3149 = _428[86:79];
    always @* begin
        case (f_winner)
        0:
            _3153 <= _3149;
        1:
            _3153 <= _3150;
        2:
            _3153 <= _3151;
        default:
            _3153 <= _3152;
        endcase
    end
    assign _3155 = _2212 ? _3154 : _3153;
    assign _3156 = _3155 & _3146;
    assign _3147 = ~ _3146;
    assign _3148 = f_poe & _3147;
    assign _3157 = _3148 | _3156;
    assign _3191 = _3157 | _3190;
    assign _3192 = _3136 ? _3191 : f_poe;
    assign _3194 = _397 ? _1349 : _3192;
    assign _3196 = _2421 ? _1349 : _3194;
    assign _140 = _3196;
    always @(posedge _390) begin
        if (_388)
            f_poe <= _1349;
        else
            f_poe <= _140;
    end
    assign _3275 = f_poe & _3274;
    assign _143 = host_open_drain;
    assign _5185 = ~ _143;
    assign _3270 = f_lane1_out & _3264;
    assign _3269 = ~ f_lane1_out;
    assign _3267 = ~ f_lane0_out;
    assign _3268 = _3267 & _3264;
    assign _3266 = f_lane0_out & _3264;
    assign _3265 = ~ f_lane0_out;
    assign _3264 = f_pout[0:0];
    assign _3263 = _407[2:0];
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
    assign _3255 = f_pout[1:1];
    assign _3254 = _407[5:3];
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
    assign _3246 = f_pout[2:2];
    assign _3245 = _407[8:6];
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
    assign _3237 = f_pout[3:3];
    assign _3236 = _407[11:9];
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
    assign _3228 = f_pout[4:4];
    assign _3227 = _407[14:12];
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
    assign _3219 = f_pout[5:5];
    assign _3218 = _407[17:15];
    always @* begin
        case (_3218)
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
    assign _3216 = f_lane1_out & _3210;
    assign _3215 = ~ f_lane1_out;
    assign _3213 = ~ f_lane0_out;
    assign _3214 = _3213 & _3210;
    assign _3212 = f_lane0_out & _3210;
    assign _3211 = ~ f_lane0_out;
    assign _3210 = f_pout[6:6];
    assign _3209 = _407[20:18];
    always @* begin
        case (_3209)
        0:
            _3217 <= _3210;
        1:
            _3217 <= f_lane0_out;
        2:
            _3217 <= _3211;
        3:
            _3217 <= _3212;
        4:
            _3217 <= _3214;
        5:
            _3217 <= f_lane1_out;
        6:
            _3217 <= _3215;
        default:
            _3217 <= _3216;
        endcase
    end
    assign _3207 = f_lane1_out & _3201;
    assign _3206 = ~ f_lane1_out;
    assign _3204 = ~ f_lane0_out;
    assign _3205 = _3204 & _3201;
    assign _3203 = f_lane0_out & _3201;
    assign _3202 = ~ f_lane0_out;
    assign _5177 = { _5175,
                     _5174 };
    assign _5174 = _717[0:0];
    assign _5175 = { _5174,
                     _5174 };
    assign _5176 = { _5175,
                     _5175 };
    assign _5178 = { _5176,
                     _5177 };
    assign _5179 = { _5178,
                     _5174 };
    assign _5180 = _5179 & _3190;
    assign _3188 = _3184 & _3182;
    assign _3187 = _3184 & _3180;
    assign _3186 = _3184 & _3177;
    assign _3184 = ~ _3171;
    assign _3185 = _3184 & _3174;
    assign _3182 = _3179 & _3176;
    assign _3183 = _3171 & _3182;
    assign _3179 = ~ _3172;
    assign _3180 = _3179 & _3173;
    assign _3181 = _3171 & _3180;
    assign _3176 = ~ _3173;
    assign _3177 = _3172 & _3176;
    assign _3178 = _3171 & _3177;
    assign _3173 = _3170[0:0];
    assign _3172 = _3170[1:1];
    assign _3174 = _3172 & _3173;
    assign _3171 = _3170[2:2];
    assign _3175 = _3171 & _3174;
    assign _3189 = { _3175,
                     _3178,
                     _3181,
                     _3183,
                     _3185,
                     _3186,
                     _3187,
                     _3188 };
    assign _3158 = ~ _2212;
    assign _3164 = _3158 & _3163;
    assign _3190 = _3164 ? _3189 : _1349;
    assign _5172 = ~ _3190;
    assign _5168 = _820[15:8];
    assign _5166 = _837[78:71];
    assign _5165 = _831[78:71];
    assign _5164 = _825[78:71];
    assign _5163 = _428[78:71];
    always @* begin
        case (f_winner)
        0:
            _5167 <= _5163;
        1:
            _5167 <= _5164;
        2:
            _5167 <= _5165;
        default:
            _5167 <= _5166;
        endcase
    end
    assign _5169 = _2212 ? _5168 : _5167;
    assign _5170 = _5169 & _3146;
    assign _3145 = _820[7:0];
    assign _3143 = _837[70:63];
    assign _3142 = _831[70:63];
    assign _3141 = _825[70:63];
    assign _3140 = _428[70:63];
    always @* begin
        case (f_winner)
        0:
            _3144 <= _3140;
        1:
            _3144 <= _3141;
        2:
            _3144 <= _3142;
        default:
            _3144 <= _3143;
        endcase
    end
    assign _3146 = _2212 ? _3145 : _3144;
    assign _5161 = ~ _3146;
    assign _5162 = f_pout & _5161;
    assign _5171 = _5162 | _5170;
    assign _5173 = _5171 & _5172;
    assign _5181 = _5173 | _5180;
    assign _3134 = _768 == _3119;
    assign _3135 = _3134 | _770;
    assign _3136 = _2213 & _3135;
    assign _5182 = _3136 ? _5181 : f_pout;
    assign _2358 = { gnd,
                     _153 };
    assign _2359 = _2358 < _1437;
    assign _2356 = { gnd,
                     _151 };
    assign _2357 = _2356 < _1437;
    assign _2360 = _2357 & _2359;
    assign _145 = host_crc_expect;
    assign _5154 = 32'b11111111111111111111111111111111;
    assign _3387 = 32'b11101101101110001000001100100000;
    assign _3385 = _3379[31:1];
    assign _3386 = { _1192,
                     _3385 };
    assign _3388 = _3386 ^ _3387;
    assign _3382 = _3379[31:1];
    assign _3383 = { _1192,
                     _3382 };
    assign _3375 = _3369[31:1];
    assign _3376 = { _1192,
                     _3375 };
    assign _3378 = _3376 ^ _3387;
    assign _3372 = _3369[31:1];
    assign _3373 = { _1192,
                     _3372 };
    assign _3365 = _3359[31:1];
    assign _3366 = { _1192,
                     _3365 };
    assign _3368 = _3366 ^ _3387;
    assign _3362 = _3359[31:1];
    assign _3363 = { _1192,
                     _3362 };
    assign _3355 = _3349[31:1];
    assign _3356 = { _1192,
                     _3355 };
    assign _3358 = _3356 ^ _3387;
    assign _3352 = _3349[31:1];
    assign _3353 = { _1192,
                     _3352 };
    assign _3345 = _3339[31:1];
    assign _3346 = { _1192,
                     _3345 };
    assign _3348 = _3346 ^ _3387;
    assign _3342 = _3339[31:1];
    assign _3343 = { _1192,
                     _3342 };
    assign _3335 = _3329[31:1];
    assign _3336 = { _1192,
                     _3335 };
    assign _3338 = _3336 ^ _3387;
    assign _3332 = _3329[31:1];
    assign _3333 = { _1192,
                     _3332 };
    assign _3325 = _3319[31:1];
    assign _3326 = { _1192,
                     _3325 };
    assign _3328 = _3326 ^ _3387;
    assign _3322 = _3319[31:1];
    assign _3323 = { _1192,
                     _3322 };
    assign _3315 = _3309[31:1];
    assign _3316 = { _1192,
                     _3315 };
    assign _3318 = _3316 ^ _3387;
    assign _3312 = _3309[31:1];
    assign _3313 = { _1192,
                     _3312 };
    assign _3306 = _382[127:120];
    assign _3305 = _382[119:112];
    assign _3304 = _382[111:104];
    assign _3303 = _382[103:96];
    assign _3302 = _382[95:88];
    assign _3301 = _382[87:80];
    assign _3300 = _382[79:72];
    assign _3299 = _382[71:64];
    assign _3298 = _382[63:56];
    assign _3297 = _382[55:48];
    assign _3296 = _382[47:40];
    assign _3295 = _382[39:32];
    assign _3294 = _382[31:24];
    assign _3293 = _382[23:16];
    assign _3292 = _382[15:8];
    assign _3291 = _382[7:0];
    assign _3288 = 13'b0000000000001;
    assign _3289 = f_sw_cnt - _3288;
    assign _3290 = _3289[3:0];
    always @* begin
        case (_3290)
        0:
            _3307 <= _3291;
        1:
            _3307 <= _3292;
        2:
            _3307 <= _3293;
        3:
            _3307 <= _3294;
        4:
            _3307 <= _3295;
        5:
            _3307 <= _3296;
        6:
            _3307 <= _3297;
        7:
            _3307 <= _3298;
        8:
            _3307 <= _3299;
        9:
            _3307 <= _3300;
        10:
            _3307 <= _3301;
        11:
            _3307 <= _3302;
        12:
            _3307 <= _3303;
        13:
            _3307 <= _3304;
        14:
            _3307 <= _3305;
        default:
            _3307 <= _3306;
        endcase
    end
    assign _3287 = 24'b000000000000000000000000;
    assign _3308 = { _3287,
                     _3307 };
    assign _3285 = f_sw_cnt == _1207;
    assign _3286 = ~ _3285;
    assign _3390 = _3286 ? _3389 : _3283;
    assign _3283 = _3278 ? _5154 : _3281;
    assign _3391 = f_sweeping ? _3390 : _3283;
    assign _146 = _3391;
    always @(posedge _390) begin
        if (_388)
            _3281 <= _5154;
        else
            _3281 <= _146;
    end
    assign _3309 = _3281 ^ _3308;
    assign _3310 = _3309[0:0];
    assign _3319 = _3310 ? _3318 : _3313;
    assign _3320 = _3319[0:0];
    assign _3329 = _3320 ? _3328 : _3323;
    assign _3330 = _3329[0:0];
    assign _3339 = _3330 ? _3338 : _3333;
    assign _3340 = _3339[0:0];
    assign _3349 = _3340 ? _3348 : _3343;
    assign _3350 = _3349[0:0];
    assign _3359 = _3350 ? _3358 : _3353;
    assign _3360 = _3359[0:0];
    assign _3369 = _3360 ? _3368 : _3363;
    assign _3370 = _3369[0:0];
    assign _3379 = _3370 ? _3378 : _3373;
    assign _3380 = _3379[0:0];
    assign _3389 = _3380 ? _3388 : _3383;
    assign _5155 = _3389 ^ _5154;
    assign f_sw_match = _5155 == _145;
    assign _5157 = f_sw_last ? f_sw_match : _5153;
    assign _5159 = _5141 ? _1192 : _5157;
    assign _5148 = f_store_we | _149;
    assign _5149 = _5148 | f_spec_we;
    assign _5151 = _5149 ? _1192 : f_image_valid;
    assign _5153 = _3278 ? _1192 : _5151;
    assign _3395 = f_sw_cnt + _3288;
    assign _3393 = _3278 ? _1207 : f_sw_cnt;
    assign _3396 = f_sweeping ? _3395 : _3393;
    assign _147 = _3396;
    always @(posedge _390) begin
        if (_388)
            f_sw_cnt <= _1207;
        else
            f_sw_cnt <= _147;
    end
    assign f_sw_last = f_sw_cnt == _1439;
    assign _5144 = f_sw_last ? _1192 : _5137;
    assign _149 = host_crc_expect_we;
    assign _5138 = _404 | _298;
    assign _5139 = _5138 | _149;
    assign _5140 = _5139 | f_spec_we;
    assign _5141 = f_sweeping & _5140;
    assign _5146 = _5141 ? _1192 : _5144;
    assign _3277 = ~ f_sweeping;
    assign _5130 = _2212 ? _1341 : _412;
    assign _5126 = _3412 ? _1340 : _412;
    assign _2495 = 2'b11;
    assign _5117 = f_policy == _2495;
    assign _5119 = _5117 ? _3119 : _412;
    assign _5116 = f_policy == _1341;
    assign _5121 = _5116 ? _1340 : _5119;
    assign _5115 = f_policy == _3119;
    assign _5123 = _5115 ? _3119 : _5121;
    assign _5124 = f_viol_now ? _5123 : _412;
    assign _1311 = f_chgmask3 & f_multi_eff;
    assign _1313 = _1311 == _1349;
    assign _1304 = _1264 == _1189;
    assign _1299 = 16'b0000000000000000;
    assign _1300 = _1264 == _1299;
    assign _1301 = _1300 & _1281;
    assign _1298 = _1240 == _1260;
    assign _1302 = _1298 | _1301;
    assign _1305 = _1239 ? _1304 : _1302;
    assign _1295 = _729[3:0];
    assign _1297 = _1295 == _2027;
    assign _1306 = _1297 | _1305;
    assign _1293 = _1264 == _1189;
    assign _1289 = _1264 == _1299;
    assign _1290 = _1289 & _1281;
    assign _1287 = _1240 == _1260;
    assign _1291 = _1287 | _1290;
    assign _1294 = _1239 ? _1293 : _1291;
    assign _1285 = _1251 == _1189;
    always @(posedge _390) begin
        if (_388)
            _1179 <= _1200;
        else
            _1179 <= _1176;
    end
    assign _1280 = { _1207,
                     _1179 };
    assign _1281 = _1237 < _1280;
    assign _1278 = _1251 == _1299;
    assign _1282 = _1278 & _1281;
    assign _1276 = _1240 == _1248;
    assign _1283 = _1276 | _1282;
    assign _1286 = _1239 ? _1285 : _1283;
    assign _1275 = _837[104:103];
    always @* begin
        case (_1275)
        0:
            _1307 <= vdd;
        1:
            _1307 <= _1286;
        2:
            _1307 <= _1294;
        default:
            _1307 <= _1306;
        endcase
    end
    assign _1274 = ~ _770;
    assign _1308 = _1274 | _1307;
    assign _1271 = _837[62:62];
    assign _1269 = _837[61:58];
    always @* begin
        case (_1269)
        0:
            _1270 <= vdd;
        1:
            _1270 <= _714;
        2:
            _1270 <= _718;
        3:
            _1270 <= _722;
        4:
            _1270 <= _724;
        5:
            _1270 <= _726;
        6:
            _1270 <= _730;
        7:
            _1270 <= _733;
        8:
            _1270 <= _738;
        9:
            _1270 <= _741;
        10:
            _1270 <= _744;
        11:
            _1270 <= _747;
        12:
            _1270 <= _752;
        13:
            _1270 <= _755;
        14:
            _1270 <= _758;
        default:
            _1270 <= _761;
        endcase
    end
    assign _1272 = _1270 ^ _1271;
    assign _1264 = _837[57:42];
    assign _1266 = _1264 == _1189;
    assign _1259 = 17'b00000000000000000;
    assign _1255 = _1137[57:42];
    assign _1256 = { gnd,
                     _1255 };
    assign _1257 = _1256 + _1244;
    always @(posedge _390) begin
        if (_388)
            _1260 <= _1259;
        else
            _1260 <= _1257;
    end
    assign _1261 = _1260 < _1240;
    assign _1262 = ~ _1261;
    assign _1251 = _837[41:26];
    assign _1253 = _1251 == _1299;
    assign _1168 = _1138[0:0];
    assign _1170 = _1168 ? _676 : _1200;
    assign _1165 = _1138[1:1];
    assign _1167 = _1165 ? _655 : _1200;
    assign _1171 = _1167 < _1170;
    assign _1172 = _1171 ? _1170 : _1167;
    assign _1160 = _1138[2:2];
    assign _1162 = _1160 ? _632 : _1200;
    assign _1157 = _1138[3:3];
    assign _1159 = _1157 ? _611 : _1200;
    assign _1163 = _1159 < _1162;
    assign _1164 = _1163 ? _1162 : _1159;
    assign _1173 = _1164 < _1172;
    assign _1174 = _1173 ? _1172 : _1164;
    assign _1150 = _1138[4:4];
    assign _1152 = _1150 ? _586 : _1200;
    assign _1147 = _1138[5:5];
    assign _1149 = _1147 ? _565 : _1200;
    assign _1153 = _1149 < _1152;
    assign _1154 = _1153 ? _1152 : _1149;
    assign _1142 = _1138[6:6];
    assign _1144 = _1142 ? _542 : _1200;
    assign _1138 = _1137[23:16];
    assign _1139 = _1138[7:7];
    assign _1141 = _1139 ? _521 : _1200;
    assign _1145 = _1141 < _1144;
    assign _1146 = _1145 ? _1144 : _1141;
    assign _1155 = _1146 < _1154;
    assign _1156 = _1155 ? _1154 : _1146;
    assign _1175 = _1156 < _1174;
    assign _1176 = _1175 ? _1174 : _1156;
    assign _1243 = 14'b00000000000000;
    assign _1244 = { _1243,
                     _1176 };
    assign _1137 = _496[511:400];
    assign _1241 = _1137[41:26];
    assign _1242 = { gnd,
                     _1241 };
    assign _1245 = _1242 + _1244;
    always @(posedge _390) begin
        if (_388)
            _1248 <= _1259;
        else
            _1248 <= _1245;
    end
    assign _1240 = { gnd,
                     _1237 };
    assign _1249 = _1240 < _1248;
    assign _1250 = ~ _1249;
    assign _1254 = _1250 | _1253;
    assign _1263 = _1254 & _1262;
    assign _1182 = _837[25:24];
    always @* begin
        case (_1182)
        0:
            _1237 <= _463;
        1:
            _1237 <= _466;
        2:
            _1237 <= _469;
        default:
            _1237 <= _469;
        endcase
    end
    assign _1239 = _1237 == _1189;
    assign _1267 = _1239 ? _1266 : _1263;
    assign _1231 = f_changed_all & f_chgmask3;
    assign _1233 = _1231 == _1349;
    assign _1234 = ~ _1233;
    assign _1230 = f_chgmask3 == _1349;
    assign _1235 = _1230 | _1234;
    assign _1224 = _837[7:0];
    assign _1222 = _837[15:8];
    assign _1223 = _435 ^ _1222;
    assign _1225 = _1223 & _1224;
    assign _1227 = _1225 == _1349;
    assign _1228 = f_valid3 & _1227;
    assign _1236 = _1228 & _1235;
    assign _1268 = _1236 & _1267;
    assign _1273 = _1268 & _1272;
    assign _1309 = _1273 & _1308;
    assign _1310 = f_in_eval & _1309;
    assign _1314 = _1310 & _1313;
    assign f_fire3 = _1314 & _852;
    assign _816 = f_chgmask0 & f_multi_eff;
    assign _818 = _816 == _1349;
    assign _804 = _704 == _1189;
    assign _800 = _704 == _1299;
    assign _801 = _800 & _781;
    assign _798 = _474 == _700;
    assign _802 = _798 | _801;
    assign _805 = _472 ? _804 : _802;
    assign _795 = _729[3:0];
    assign _797 = _795 == _2027;
    assign _806 = _797 | _805;
    assign _793 = _704 == _1189;
    assign _789 = _704 == _1299;
    assign _790 = _789 & _781;
    assign _787 = _474 == _700;
    assign _791 = _787 | _790;
    assign _794 = _472 ? _793 : _791;
    assign _785 = _691 == _1189;
    always @(posedge _390) begin
        if (_388)
            _779 <= _1200;
        else
            _779 <= _683;
    end
    assign _780 = { _1207,
                    _779 };
    assign _781 = _470 < _780;
    assign _775 = _691 == _1299;
    assign _782 = _775 & _781;
    assign _773 = _474 == _688;
    assign _783 = _773 | _782;
    assign _786 = _472 ? _785 : _783;
    assign _772 = _428[104:103];
    always @* begin
        case (_772)
        0:
            _807 <= vdd;
        1:
            _807 <= _786;
        2:
            _807 <= _794;
        default:
            _807 <= _806;
        endcase
    end
    assign _771 = ~ _770;
    assign _808 = _771 | _807;
    assign _763 = _428[62:62];
    assign _709 = _428[61:58];
    always @* begin
        case (_709)
        0:
            _762 <= vdd;
        1:
            _762 <= _714;
        2:
            _762 <= _718;
        3:
            _762 <= _722;
        4:
            _762 <= _724;
        5:
            _762 <= _726;
        6:
            _762 <= _730;
        7:
            _762 <= _733;
        8:
            _762 <= _738;
        9:
            _762 <= _741;
        10:
            _762 <= _744;
        11:
            _762 <= _747;
        12:
            _762 <= _752;
        13:
            _762 <= _755;
        14:
            _762 <= _758;
        default:
            _762 <= _761;
        endcase
    end
    assign _764 = _762 ^ _763;
    assign _704 = _428[57:42];
    assign _706 = _704 == _1189;
    assign _695 = _497[57:42];
    assign _696 = { gnd,
                    _695 };
    assign _697 = _696 + _684;
    always @(posedge _390) begin
        if (_388)
            _700 <= _1259;
        else
            _700 <= _697;
    end
    assign _701 = _700 < _474;
    assign _702 = ~ _701;
    assign _691 = _428[41:26];
    assign _693 = _691 == _1299;
    assign _657 = _501[0:0];
    assign _677 = _657 ? _676 : _1200;
    assign _636 = _501[1:1];
    assign _656 = _636 ? _655 : _1200;
    assign _678 = _656 < _677;
    assign _679 = _678 ? _677 : _656;
    assign _613 = _501[2:2];
    assign _633 = _613 ? _632 : _1200;
    assign _592 = _501[3:3];
    assign _612 = _592 ? _611 : _1200;
    assign _634 = _612 < _633;
    assign _635 = _634 ? _633 : _612;
    assign _680 = _635 < _679;
    assign _681 = _680 ? _679 : _635;
    assign _567 = _501[4:4];
    assign _587 = _567 ? _586 : _1200;
    assign _546 = _501[5:5];
    assign _566 = _546 ? _565 : _1200;
    assign _588 = _566 < _587;
    assign _589 = _588 ? _587 : _566;
    assign _523 = _501[6:6];
    assign _543 = _523 ? _542 : _1200;
    assign _501 = _497[23:16];
    assign _502 = _501[7:7];
    assign _522 = _502 ? _521 : _1200;
    assign _544 = _522 < _543;
    assign _545 = _544 ? _543 : _522;
    assign _590 = _545 < _589;
    assign _591 = _590 ? _589 : _545;
    assign _682 = _591 < _681;
    assign _683 = _682 ? _681 : _591;
    assign _684 = { _1243,
                    _683 };
    assign _497 = _496[175:64];
    assign _498 = _497[41:26];
    assign _499 = { gnd,
                    _498 };
    assign _685 = _499 + _684;
    always @(posedge _390) begin
        if (_388)
            _688 <= _1259;
        else
            _688 <= _685;
    end
    assign _474 = { gnd,
                    _470 };
    assign _689 = _474 < _688;
    assign _690 = ~ _689;
    assign _694 = _690 | _693;
    assign _703 = _694 & _702;
    assign _460 = _428[25:24];
    always @* begin
        case (_460)
        0:
            _470 <= _463;
        1:
            _470 <= _466;
        2:
            _470 <= _469;
        default:
            _470 <= _469;
        endcase
    end
    assign _472 = _470 == _1189;
    assign _707 = _472 ? _706 : _703;
    assign _454 = f_changed_all & f_chgmask0;
    assign _456 = _454 == _1349;
    assign _457 = ~ _456;
    assign _445 = f_chgmask0 == _1349;
    assign _458 = _445 | _457;
    assign _438 = _428[7:0];
    assign _436 = _428[15:8];
    assign _437 = _435 ^ _436;
    assign _439 = _437 & _438;
    assign _441 = _439 == _1349;
    assign _416 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    assign _5100 = f_beat + _2083;
    assign _1323 = 6'b000000;
    assign _151 = host_start_loc;
    assign _3413 = _3412 ? _3410 : _1324;
    assign _153 = host_recover_loc;
    assign _3400 = _2421 ? _153 : _3399;
    assign _154 = _3400;
    always @(posedge _390) begin
        if (_388)
            _3399 <= _1323;
        else
            _3399 <= _154;
    end
    assign _3403 = f_policy == _1341;
    assign _3404 = _3403 ? _3399 : _1324;
    assign _3405 = f_viol_now ? _3404 : _1324;
    assign _3414 = _1316 ? _3413 : _3405;
    assign _3401 = _412 == _1341;
    assign _3415 = _3401 ? _3414 : _1324;
    assign _3416 = _2421 ? _151 : _3415;
    assign _155 = _3416;
    always @(posedge _390) begin
        if (_388)
            _1324 <= _1323;
        else
            _1324 <= _155;
    end
    assign _3409 = _837[110:105];
    assign _3408 = _831[110:105];
    assign _3407 = _825[110:105];
    assign _3406 = _428[110:105];
    always @* begin
        case (f_winner)
        0:
            _3410 <= _3406;
        1:
            _3410 <= _3407;
        2:
            _3410 <= _3408;
        default:
            _3410 <= _3409;
        endcase
    end
    assign _3411 = _3410 == _1324;
    assign _3412 = ~ _3411;
    assign _5096 = _3412 ? _1200 : f_beat;
    assign _5091 = f_policy == _1341;
    assign _5093 = _5091 ? _1200 : f_beat;
    assign _2486 = f_changed_all & f_watch;
    assign _2488 = _2486 == _1349;
    assign _2489 = ~ _2488;
    assign _2484 = ~ _1316;
    assign _2485 = f_in_eval & _2484;
    assign f_unexp_now = _2485 & _2489;
    assign _3420 = ~ f_amb_now;
    assign _3421 = _2483 & _3420;
    assign _3423 = _3421 ? _2332 : _3419;
    assign _3424 = _1316 ? _3419 : _3423;
    assign _3419 = _2213 ? _1192 : _2481;
    assign _3417 = _412 == _1341;
    assign _3425 = _3417 ? _3424 : _3419;
    assign _156 = _3425;
    always @(posedge _390) begin
        if (_388)
            _2481 <= _1192;
        else
            _2481 <= _156;
    end
    assign _2482 = ~ _2481;
    assign _5082 = 16'b0000000000000001;
    assign _5083 = _463 + _5082;
    assign _5079 = _463 == _1189;
    assign _5080 = ~ _5079;
    assign _5081 = _5040 & _5080;
    assign _5084 = _5081 ? _5083 : _463;
    assign _5024 = _820[26:24];
    assign _5022 = _837[93:91];
    assign _5021 = _831[93:91];
    assign _5020 = _825[93:91];
    assign _5019 = _428[93:91];
    assign _1125 = f_chgmask2 & f_multi_eff;
    assign _1127 = _1125 == _1349;
    assign _1118 = _1075 == _1189;
    assign _1114 = _1075 == _1299;
    assign _1115 = _1114 & _1095;
    assign _1112 = _1011 == _1071;
    assign _1116 = _1112 | _1115;
    assign _1119 = _1010 ? _1118 : _1116;
    assign _1109 = _729[3:0];
    assign _1111 = _1109 == _2027;
    assign _1120 = _1111 | _1119;
    assign _1107 = _1075 == _1189;
    assign _1103 = _1075 == _1299;
    assign _1104 = _1103 & _1095;
    assign _1101 = _1011 == _1071;
    assign _1105 = _1101 | _1104;
    assign _1108 = _1010 ? _1107 : _1105;
    assign _1099 = _1062 == _1189;
    always @(posedge _390) begin
        if (_388)
            _1093 <= _1200;
        else
            _1093 <= _1054;
    end
    assign _1094 = { _1207,
                     _1093 };
    assign _1095 = _1008 < _1094;
    assign _1089 = _1062 == _1299;
    assign _1096 = _1089 & _1095;
    assign _1087 = _1011 == _1059;
    assign _1097 = _1087 | _1096;
    assign _1100 = _1010 ? _1099 : _1097;
    assign _1086 = _831[104:103];
    always @* begin
        case (_1086)
        0:
            _1121 <= vdd;
        1:
            _1121 <= _1100;
        2:
            _1121 <= _1108;
        default:
            _1121 <= _1120;
        endcase
    end
    assign _1085 = ~ _770;
    assign _1122 = _1085 | _1121;
    assign _1082 = _831[62:62];
    assign _1080 = _831[61:58];
    always @* begin
        case (_1080)
        0:
            _1081 <= vdd;
        1:
            _1081 <= _714;
        2:
            _1081 <= _718;
        3:
            _1081 <= _722;
        4:
            _1081 <= _724;
        5:
            _1081 <= _726;
        6:
            _1081 <= _730;
        7:
            _1081 <= _733;
        8:
            _1081 <= _738;
        9:
            _1081 <= _741;
        10:
            _1081 <= _744;
        11:
            _1081 <= _747;
        12:
            _1081 <= _752;
        13:
            _1081 <= _755;
        14:
            _1081 <= _758;
        default:
            _1081 <= _761;
        endcase
    end
    assign _1083 = _1081 ^ _1082;
    assign _1075 = _831[57:42];
    assign _1077 = _1075 == _1189;
    assign _1066 = _1012[57:42];
    assign _1067 = { gnd,
                     _1066 };
    assign _1068 = _1067 + _1055;
    always @(posedge _390) begin
        if (_388)
            _1071 <= _1259;
        else
            _1071 <= _1068;
    end
    assign _1072 = _1071 < _1011;
    assign _1073 = ~ _1072;
    assign _1062 = _831[41:26];
    assign _1064 = _1062 == _1299;
    assign _1046 = _1016[0:0];
    assign _1048 = _1046 ? _676 : _1200;
    assign _1043 = _1016[1:1];
    assign _1045 = _1043 ? _655 : _1200;
    assign _1049 = _1045 < _1048;
    assign _1050 = _1049 ? _1048 : _1045;
    assign _1038 = _1016[2:2];
    assign _1040 = _1038 ? _632 : _1200;
    assign _1035 = _1016[3:3];
    assign _1037 = _1035 ? _611 : _1200;
    assign _1041 = _1037 < _1040;
    assign _1042 = _1041 ? _1040 : _1037;
    assign _1051 = _1042 < _1050;
    assign _1052 = _1051 ? _1050 : _1042;
    assign _1028 = _1016[4:4];
    assign _1030 = _1028 ? _586 : _1200;
    assign _1025 = _1016[5:5];
    assign _1027 = _1025 ? _565 : _1200;
    assign _1031 = _1027 < _1030;
    assign _1032 = _1031 ? _1030 : _1027;
    assign _1020 = _1016[6:6];
    assign _1022 = _1020 ? _542 : _1200;
    assign _1016 = _1012[23:16];
    assign _1017 = _1016[7:7];
    assign _1019 = _1017 ? _521 : _1200;
    assign _1023 = _1019 < _1022;
    assign _1024 = _1023 ? _1022 : _1019;
    assign _1033 = _1024 < _1032;
    assign _1034 = _1033 ? _1032 : _1024;
    assign _1053 = _1034 < _1052;
    assign _1054 = _1053 ? _1052 : _1034;
    assign _1055 = { _1243,
                     _1054 };
    assign _1012 = _496[399:288];
    assign _1013 = _1012[41:26];
    assign _1014 = { gnd,
                     _1013 };
    assign _1056 = _1014 + _1055;
    always @(posedge _390) begin
        if (_388)
            _1059 <= _1259;
        else
            _1059 <= _1056;
    end
    assign _1011 = { gnd,
                     _1008 };
    assign _1060 = _1011 < _1059;
    assign _1061 = ~ _1060;
    assign _1065 = _1061 | _1064;
    assign _1074 = _1065 & _1073;
    assign _1007 = _831[25:24];
    always @* begin
        case (_1007)
        0:
            _1008 <= _463;
        1:
            _1008 <= _466;
        2:
            _1008 <= _469;
        default:
            _1008 <= _469;
        endcase
    end
    assign _1010 = _1008 == _1189;
    assign _1078 = _1010 ? _1077 : _1074;
    assign _1001 = f_changed_all & f_chgmask2;
    assign _1003 = _1001 == _1349;
    assign _1004 = ~ _1003;
    assign _1000 = f_chgmask2 == _1349;
    assign _1005 = _1000 | _1004;
    assign _994 = _831[7:0];
    assign _992 = _831[15:8];
    assign _993 = _435 ^ _992;
    assign _995 = _993 & _994;
    assign _997 = _995 == _1349;
    assign _998 = f_valid2 & _997;
    assign _1006 = _998 & _1005;
    assign _1079 = _1006 & _1078;
    assign _1084 = _1079 & _1083;
    assign _1123 = _1084 & _1122;
    assign _1124 = f_in_eval & _1123;
    assign _1128 = _1124 & _1127;
    assign f_fire2 = _1128 & _852;
    assign _1132 = f_fire2 ? _1341 : _2495;
    assign f_policy = _820[59:58];
    assign _851 = f_policy == _1340;
    assign f_chgmask3 = _837[23:16];
    assign f_valid3 = _837[111:111];
    assign _841 = f_valid3 ? f_chgmask3 : _1349;
    assign f_chgmask2 = _831[23:16];
    assign f_valid2 = _831[111:111];
    assign _835 = f_valid2 ? f_chgmask2 : _1349;
    assign _829 = f_valid1 ? f_chgmask1 : _1349;
    assign f_chgmask0 = _428[23:16];
    assign _823 = f_valid0 ? f_chgmask0 : _1349;
    assign f_watch = _820[57:50];
    assign _824 = f_watch | _823;
    assign _830 = _824 | _829;
    assign _836 = _830 | _835;
    assign f_relevant = _836 | _841;
    assign _843 = f_multi_eff & f_relevant;
    assign _845 = _843 == _1349;
    assign _846 = ~ _845;
    assign f_amb_now = f_in_eval & _846;
    assign _848 = ~ f_amb_now;
    assign _852 = _848 | _851;
    assign _814 = _448 & f_chg_now;
    assign _3430 = _448 & f_chg_now;
    assign _3431 = _813 | _3430;
    assign _3427 = _412 == _1341;
    assign _3429 = _3427 ? _1349 : _813;
    assign _3426 = _412 == _1340;
    assign _3432 = _3426 ? _3431 : _3429;
    assign _3434 = _2421 ? _1349 : _3432;
    assign _157 = _3434;
    always @(posedge _390) begin
        if (_388)
            _813 <= _1349;
        else
            _813 <= _157;
    end
    assign f_multi_eff = _813 | _814;
    assign _987 = f_chgmask1 & f_multi_eff;
    assign _989 = _987 == _1349;
    assign _980 = _937 == _1189;
    assign _976 = _937 == _1299;
    assign _977 = _976 & _957;
    assign _974 = _873 == _933;
    assign _978 = _974 | _977;
    assign _981 = _872 ? _980 : _978;
    assign _971 = _729[3:0];
    assign _973 = _971 == _2027;
    assign _982 = _973 | _981;
    assign _969 = _937 == _1189;
    assign _965 = _937 == _1299;
    assign _966 = _965 & _957;
    assign _963 = _873 == _933;
    assign _967 = _963 | _966;
    assign _970 = _872 ? _969 : _967;
    assign _961 = _924 == _1189;
    always @(posedge _390) begin
        if (_388)
            _955 <= _1200;
        else
            _955 <= _916;
    end
    assign _956 = { _1207,
                    _955 };
    assign _957 = _870 < _956;
    assign _951 = _924 == _1299;
    assign _958 = _951 & _957;
    assign _949 = _873 == _921;
    assign _959 = _949 | _958;
    assign _962 = _872 ? _961 : _959;
    assign _948 = _825[104:103];
    always @* begin
        case (_948)
        0:
            _983 <= vdd;
        1:
            _983 <= _962;
        2:
            _983 <= _970;
        default:
            _983 <= _982;
        endcase
    end
    assign _159 = host_role;
    assign _3435 = _2421 ? _159 : _768;
    assign _160 = _3435;
    always @(posedge _390) begin
        if (_388)
            _768 <= _3119;
        else
            _768 <= _160;
    end
    assign _770 = _768 == _1341;
    assign _947 = ~ _770;
    assign _984 = _947 | _983;
    assign _944 = _825[62:62];
    assign _3439 = _2125 ? _2332 : _3437;
    assign _3437 = _2109 ? _2332 : _761;
    assign _3440 = _1864 ? _3439 : _3437;
    assign _3442 = _2094 ? _1192 : _3440;
    assign _3444 = _2092 ? _1192 : _3442;
    assign _161 = _3444;
    always @(posedge _390) begin
        if (_388)
            _761 <= _1192;
        else
            _761 <= _161;
    end
    assign _3451 = _3450 ^ _166;
    assign _3452 = _3451 & _164;
    assign _3454 = _3452 == _1299;
    assign _3445 = ~ _269;
    assign _3455 = _3445 & _3454;
    assign _3457 = _3455 ? _2332 : _758;
    assign _3458 = _1873 ? _3457 : _758;
    assign _3459 = _2125 ? _758 : _3458;
    assign _3460 = _1864 ? _3459 : _758;
    assign _3462 = _2094 ? _1192 : _3460;
    assign _3464 = _2092 ? _1192 : _3462;
    assign _162 = _3464;
    always @(posedge _390) begin
        if (_388)
            _758 <= _1192;
        else
            _758 <= _162;
    end
    assign _164 = host_lane1_sync_mask;
    assign _166 = host_lane1_sync;
    assign _3502 = g_crc[31:16];
    assign _3503 = _3502 ^ _166;
    assign _3504 = _3503 & _164;
    assign _3506 = _3504 == _1299;
    assign _3477 = _1967 == _3476;
    assign _3478 = ~ _3477;
    assign _3480 = _3471 ? _3479 : g_crc_bad;
    assign _3481 = _1873 ? _3480 : g_crc_bad;
    assign _3482 = _2125 ? g_crc_bad : _3481;
    assign _3483 = _1864 ? _3482 : g_crc_bad;
    assign _3485 = _2094 ? _1192 : _3483;
    assign _167 = _3485;
    always @(posedge _390) begin
        if (_388)
            g_crc_bad <= _1192;
        else
            g_crc_bad <= _167;
    end
    assign _3479 = g_crc_bad | _3478;
    assign _3496 = ~ _3479;
    assign _3494 = 6'b000001;
    assign _3495 = g_left == _3494;
    assign _3497 = _3495 ? _3496 : _755;
    assign _3498 = _3471 ? _3497 : _755;
    assign _3499 = _1873 ? _3498 : _755;
    assign _3500 = _2125 ? _755 : _3499;
    assign _3501 = _1864 ? _3500 : _755;
    assign _3489 = ~ _2092;
    assign _3487 = ~ _2094;
    assign _3486 = _1903 & _269;
    assign _3488 = _3486 & _3487;
    assign _3490 = _3488 & _3489;
    assign _168 = _3490;
    always @(posedge _390) begin
        if (_388)
            g_resid_chk <= _1192;
        else
            g_resid_chk <= _168;
    end
    assign _3507 = g_resid_chk ? _3506 : _3501;
    assign _3509 = _2094 ? _1192 : _3507;
    assign _3511 = _2092 ? _1192 : _3509;
    assign _169 = _3511;
    always @(posedge _390) begin
        if (_388)
            _755 <= _1192;
        else
            _755 <= _169;
    end
    assign _3515 = _2082 ? _2332 : _3513;
    assign _3513 = _2066 ? _2332 : _747;
    assign _3516 = _1664 ? _3515 : _3513;
    assign _3518 = _2051 ? _1192 : _3516;
    assign _3520 = _2049 ? _1192 : _3518;
    assign _170 = _3520;
    always @(posedge _390) begin
        if (_388)
            _747 <= _1192;
        else
            _747 <= _170;
    end
    assign _3527 = _3526 ^ _175;
    assign _3528 = _3527 & _173;
    assign _3530 = _3528 == _1299;
    assign _3521 = ~ _328;
    assign _3531 = _3521 & _3530;
    assign _3533 = _3531 ? _2332 : _744;
    assign _3534 = _1673 ? _3533 : _744;
    assign _3535 = _2082 ? _744 : _3534;
    assign _3536 = _1664 ? _3535 : _744;
    assign _3538 = _2051 ? _1192 : _3536;
    assign _3540 = _2049 ? _1192 : _3538;
    assign _171 = _3540;
    always @(posedge _390) begin
        if (_388)
            _744 <= _1192;
        else
            _744 <= _171;
    end
    assign _173 = host_lane0_sync_mask;
    assign _175 = host_lane0_sync;
    assign _3578 = g_crc_0[31:16];
    assign _3579 = _3578 ^ _175;
    assign _3580 = _3579 & _173;
    assign _3582 = _3580 == _1299;
    assign _3553 = _1767 == _3552;
    assign _3554 = ~ _3553;
    assign _3556 = _3547 ? _3555 : g_crc_bad_0;
    assign _3557 = _1673 ? _3556 : g_crc_bad_0;
    assign _3558 = _2082 ? g_crc_bad_0 : _3557;
    assign _3559 = _1664 ? _3558 : g_crc_bad_0;
    assign _3561 = _2051 ? _1192 : _3559;
    assign _176 = _3561;
    always @(posedge _390) begin
        if (_388)
            g_crc_bad_0 <= _1192;
        else
            g_crc_bad_0 <= _176;
    end
    assign _3555 = g_crc_bad_0 | _3554;
    assign _3572 = ~ _3555;
    assign _3571 = g_left_0 == _3494;
    assign _3573 = _3571 ? _3572 : _741;
    assign _3574 = _3547 ? _3573 : _741;
    assign _3575 = _1673 ? _3574 : _741;
    assign _3576 = _2082 ? _741 : _3575;
    assign _3577 = _1664 ? _3576 : _741;
    assign _3565 = ~ _2049;
    assign _3563 = ~ _2051;
    assign _3562 = _1703 & _328;
    assign _3564 = _3562 & _3563;
    assign _3566 = _3564 & _3565;
    assign _177 = _3566;
    always @(posedge _390) begin
        if (_388)
            g_resid_chk_0 <= _1192;
        else
            g_resid_chk_0 <= _177;
    end
    assign _3583 = g_resid_chk_0 ? _3582 : _3577;
    assign _3585 = _2051 ? _1192 : _3583;
    assign _3587 = _2049 ? _1192 : _3585;
    assign _178 = _3587;
    always @(posedge _390) begin
        if (_388)
            _741 <= _1192;
        else
            _741 <= _178;
    end
    assign _180 = host_match_addr;
    assign _732 = _180[6:0];
    assign _731 = _721[7:1];
    assign _733 = _731 == _732;
    assign _728 = 16'b1010110011100001;
    assign _3592 = _729[10:10];
    assign _3591 = _729[12:12];
    assign _3593 = _3591 ^ _3592;
    assign _3590 = _729[13:13];
    assign _3594 = _3590 ^ _3593;
    assign _3589 = _729[15:15];
    assign _3595 = _3589 ^ _3594;
    assign _3588 = _729[14:0];
    assign _3596 = { _3588,
                     _3595 };
    assign _181 = _3596;
    always @(posedge _390) begin
        if (_388)
            _729 <= _728;
        else
            _729 <= _181;
    end
    assign _730 = _729[0:0];
    assign _725 = 6'b100000;
    assign _3609 = _185 + _3494;
    assign _3607 = _185 - _3494;
    assign _3610 = _2908 ? _3609 : _3607;
    assign _2906 = _185 == _1323;
    assign _2915 = ~ _2906;
    assign _183 = host_rx_pop;
    assign _2916 = _183 & _2915;
    assign _2907 = ~ _726;
    assign _3603 = ~ _3602;
    assign _3599 = _2209 | f_eng_push;
    assign _3597 = _2170 | _2173;
    assign _3598 = _2138 | _3597;
    assign _3600 = _3598 | _3599;
    assign _3604 = _3600 & _3603;
    assign f_rx_push = _3604;
    assign _2908 = f_rx_push & _2907;
    assign _3605 = _2908 ^ _2916;
    assign _3611 = _3605 ? _3610 : _185;
    always @(posedge _390) begin
        if (_388)
            _3614 <= _1323;
        else
            _3614 <= _3611;
    end
    assign _185 = _3614;
    assign _726 = _185 == _725;
    assign _722 = _721[0:0];
    assign _4835 = _717[7:1];
    assign _4836 = { vdd,
                     _4835 };
    assign _4833 = _4825[7:7];
    assign _4832 = _4825[6:6];
    assign _4831 = _4825[5:5];
    assign _4830 = _4825[4:4];
    assign _4829 = _4825[3:3];
    assign _4828 = _4825[2:2];
    assign _4827 = _4825[1:1];
    assign _4826 = _4825[0:0];
    assign _4834 = { _4826,
                     _4827,
                     _4828,
                     _4829,
                     _4830,
                     _4831,
                     _4832,
                     _4833 };
    assign _4818 = _367 + _3494;
    assign _4816 = _367 - _3494;
    assign _4819 = _3630 ? _4818 : _4816;
    assign _2140 = _367 == _725;
    assign _3629 = ~ _2140;
    assign _3626 = ~ _365;
    assign _187 = host_tx_push;
    assign _3627 = _187 & _3626;
    assign _2136 = _350 & _361;
    assign _2137 = ~ _2136;
    assign _1742 = ~ _1703;
    assign _1736 = g_bitpos_0 + _2083;
    assign _1731 = ~ _1672;
    assign g_tx_bit = _1721 & _1729;
    assign _1732 = g_tx_bit & _1731;
    assign _1733 = _1732 & g_data_left_0;
    assign _1734 = _1697 | _1733;
    assign _1737 = _1734 ? _1736 : g_bitpos_0;
    assign _1739 = _1737 == _1200;
    assign _1740 = ~ _1739;
    assign _1706 = _1705 & _361;
    assign _1741 = _1706 & _1740;
    assign _1743 = _1741 & _1742;
    always @(posedge _390) begin
        if (_388)
            _1746 <= _1192;
        else
            _1746 <= _1743;
    end
    assign _1702 = g_bitpos_0 == _2375;
    assign _1693 = g_cnt_0[5:0];
    assign _1694 = _1693 < _203;
    assign _1695 = ~ _1694;
    assign _1689 = g_cnt_0[15:6];
    assign _1691 = _1689 == _1204;
    assign _1692 = ~ _1691;
    assign _1696 = _1692 | _1695;
    assign _4805 = ~ _357;
    assign _4806 = _361 & _4805;
    assign _4807 = _4806 | _1708;
    assign _4810 = _4807 ? _1340 : _1341;
    assign _4798 = ~ _1729;
    assign _4799 = _1721 & _4798;
    assign _4800 = _738 | _4799;
    assign _4801 = _4800 | _4790;
    assign _4803 = _4801 ? _1341 : _4797;
    assign _4784 = g_run_0 + _2083;
    assign _4781 = g_run_0 + _2083;
    assign _4777 = vdd == g_last_0;
    assign _4775 = g_run_0 == _1200;
    assign _4776 = ~ _4775;
    assign _4778 = _4776 & _4777;
    assign _4782 = _4778 ? _4781 : _2083;
    assign _4773 = _340 == _1341;
    assign _4785 = _4773 ? _4784 : _4782;
    assign _4786 = _4785 == _195;
    assign _4767 = g_run_0 + _2083;
    assign _4763 = gnd == g_last_0;
    assign _4761 = g_run_0 == _1200;
    assign _4762 = ~ _4761;
    assign _4764 = _4762 & _4763;
    assign _4768 = _4764 ? _4767 : _2083;
    assign _4759 = _340 == _1341;
    assign _4770 = _4759 ? _1200 : _4768;
    assign _4771 = _4770 == _195;
    assign _4787 = _1767 ? _4786 : _4771;
    assign _4788 = _1667 & _4787;
    assign _4789 = ~ _4788;
    assign _4755 = g_left_0 == _3494;
    assign _4753 = g_left_0 == _1323;
    assign _4756 = _3547 ? _4755 : _4753;
    assign _4748 = g_cnt_0 + _5082;
    assign _4749 = _4748 == _1686;
    assign _4746 = g_cnt_0 == _1686;
    assign _4750 = _1688 ? _4749 : _4746;
    assign _4744 = ~ _2082;
    assign _4745 = _1664 & _4744;
    assign _4751 = _4745 & _4750;
    assign _4757 = _4751 & _4756;
    assign _4790 = _4757 & _4789;
    assign _4792 = _4790 ? _2495 : _4743;
    assign _4794 = _2082 ? _3119 : _4792;
    assign _4740 = _1729 ? _4738 : _2495;
    assign _4734 = _1410 & _1593;
    assign _4736 = _4734 ? _1341 : g_mode_0;
    assign _4738 = _1710 ? _1341 : _4736;
    assign _4741 = _1721 ? _4740 : _4738;
    assign _3850 = _1729 ? _3849 : _3617;
    assign _3851 = _1721 ? _3850 : _3617;
    assign _188 = _3851;
    always @(posedge _390) begin
        if (_388)
            _3617 <= _1192;
        else
            _3617 <= _188;
    end
    assign _3863 = ~ _3849;
    assign _3861 = ~ f_lane0_out;
    assign _3862 = _3849 ? f_lane0_out : _3861;
    always @* begin
        case (_355)
        0:
            _3864 <= _3849;
        1:
            _3864 <= _3862;
        2:
            _3864 <= _3863;
        default:
            _3864 <= _3849;
        endcase
    end
    assign _3865 = _1729 ? _3864 : _2332;
    assign _3866 = _1721 ? _3865 : f_lane0_out;
    assign _3858 = ~ _1720;
    assign _3855 = _355 == _1341;
    assign _3852 = ~ _361;
    assign _3853 = _1412 & _3852;
    assign _3856 = _3853 & _3855;
    assign _3857 = _3856 & _1663;
    assign _3859 = _3857 & _3858;
    assign _3867 = _3859 ? _3617 : _3866;
    assign _3869 = _2066 ? _2332 : _3867;
    assign _3871 = _1705 ? _2332 : _3869;
    assign _3873 = _2051 ? _2332 : _3871;
    assign _3875 = _2049 ? _2332 : _3873;
    assign _189 = _3875;
    always @(posedge _390) begin
        if (_388)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _189;
    end
    assign _2064 = _1586 == f_lane0_out;
    assign _2065 = ~ _2064;
    assign _1641 = _1626 == _1299;
    assign _1638 = _1637 == _1626;
    assign _1631 = _1602 == _1626;
    assign _1629 = ~ _1410;
    assign _1620 = _346[15:2];
    assign _1621 = { _3119,
                     _1620 };
    assign _1617 = _346[15:1];
    assign _1618 = { _1192,
                     _1617 };
    assign _1622 = _1618 + _1621;
    assign _1614 = _346[15:1];
    assign _1615 = { _1192,
                     _1614 };
    assign _1612 = _361 & _1595;
    assign _1623 = _1612 ? _1622 : _1615;
    always @(posedge _390) begin
        if (_388)
            _1626 <= _1299;
        else
            _1626 <= _1623;
    end
    assign _1627 = _1602 < _1626;
    assign _1604 = _346[15:2];
    assign _1605 = { _3119,
                     _1604 };
    always @(posedge _390) begin
        if (_388)
            _1608 <= _1299;
        else
            _1608 <= _1605;
    end
    assign _4718 = ~ _1410;
    assign _4719 = _1628 & _4718;
    assign _4720 = _4719 ? _1637 : _1602;
    assign _4722 = _1598 ? _1299 : _4720;
    assign _4724 = _4722 + _5082;
    assign _3906 = _3900 == _1259;
    assign _3902 = { gnd,
                     _1637 };
    assign _3903 = _3902 == _3900;
    assign _3896 = { gnd,
                     _346 };
    always @(posedge _390) begin
        if (_388)
            _3899 <= _1259;
        else
            _3899 <= _3896;
    end
    assign _3891 = 17'b00000000000000001;
    assign _3890 = { gnd,
                     _346 };
    assign _3892 = _3890 - _3891;
    always @(posedge _390) begin
        if (_388)
            _3895 <= _1259;
        else
            _3895 <= _3892;
    end
    assign _191 = host_lane0_div_frac;
    assign _3910 = { gnd,
                     _191 };
    assign _3912 = _3911[7:0];
    assign _3913 = _3908 ? _3912 : _3884;
    assign _3914 = _3881 ? _3913 : _3884;
    assign _3916 = _2051 ? _1349 : _3914;
    assign _192 = _3916;
    always @(posedge _390) begin
        if (_388)
            _3884 <= _1349;
        else
            _3884 <= _192;
    end
    assign _3909 = { gnd,
                     _3884 };
    assign _3911 = _3909 + _3910;
    assign _3917 = _3911[8:8];
    assign _3918 = _3908 ? _3917 : _3889;
    assign _3919 = _3881 ? _3918 : _3889;
    assign _3921 = _2051 ? _1192 : _3919;
    assign _193 = _3921;
    always @(posedge _390) begin
        if (_388)
            _3889 <= _1192;
        else
            _3889 <= _193;
    end
    assign _3900 = _3889 ? _3899 : _3895;
    assign _3886 = { gnd,
                     _1602 };
    assign _3901 = _3886 == _3900;
    assign _3904 = _1630 ? _3903 : _3901;
    assign _3907 = _1598 ? _3906 : _3904;
    assign _3885 = ~ _357;
    assign _3908 = _3885 & _3907;
    assign _4726 = _3908 ? _1299 : _4724;
    assign _3880 = ~ _357;
    assign _4716 = ~ _1442;
    assign _4709 = _1422 ? _2332 : _1417;
    assign _2305 = ~ _2304;
    assign _2298 = g_bitpos_0 == _1200;
    assign _195 = host_lane0_stuff_len;
    assign _4698 = g_run_0 + _2083;
    assign _4699 = _1767 ? _4698 : _1200;
    assign _4694 = g_run_0 + _2083;
    assign _4690 = _1767 == g_last_0;
    assign _4688 = g_run_0 == _1200;
    assign _4689 = ~ _4688;
    assign _4691 = _4689 & _4690;
    assign _4695 = _4691 ? _4694 : _2083;
    assign _4686 = _340 == _1341;
    assign _4700 = _4686 ? _4699 : _4695;
    assign _4701 = _2082 ? _4684 : _4700;
    assign _4680 = g_run_0 + _2083;
    assign _4681 = _3849 ? _4680 : _1200;
    assign _4676 = g_run_0 + _2083;
    assign _4672 = _3849 == g_last_0;
    assign _4670 = g_run_0 == _1200;
    assign _4671 = ~ _4670;
    assign _4673 = _4671 & _4672;
    assign _4677 = _4673 ? _4676 : _2083;
    assign _4668 = _340 == _1341;
    assign _4682 = _4668 ? _4681 : _4677;
    assign _3937 = _3936 ? _3934 : g_lim;
    assign _3938 = g_len_cap ? _3937 : g_lim;
    assign _196 = _3938;
    always @(posedge _390) begin
        if (_388)
            g_lim <= _1349;
        else
            g_lim <= _196;
    end
    assign _1685 = { _1349,
                     g_lim };
    assign _198 = host_lane0_frame_bits;
    assign _3525 = g_sr[14:0];
    assign _3526 = { _3525,
                     _1767 };
    assign _3939 = _1673 ? _3526 : g_sr;
    assign _3940 = _2082 ? g_sr : _3939;
    assign _3941 = _1664 ? _3940 : g_sr;
    assign _3943 = _2051 ? _1299 : _3941;
    assign _199 = _3943;
    always @(posedge _390) begin
        if (_388)
            g_sr <= _1299;
        else
            g_sr <= _199;
    end
    assign _3929 = g_sr[3:0];
    assign _201 = host_lane0_len_max;
    assign _3930 = _201 < _3929;
    assign _3931 = _3930 ? _201 : _3929;
    assign _3933 = { _1192,
                     _3931,
                     _1200 };
    assign _203 = host_lane0_skip;
    assign _3927 = { _3119,
                     _203 };
    assign _3934 = _3927 + _3933;
    assign _3935 = { _1349,
                     _3934 };
    assign _3936 = _3935 < _198;
    assign _3964 = _3936 ? _2332 : g_len_known;
    assign _3950 = g_cnt_0[5:0];
    assign _3951 = _3950 == _326;
    assign _3946 = g_cnt_0[15:6];
    assign _3948 = _3946 == _1204;
    assign _3944 = ~ _328;
    assign _205 = host_lane0_len_en;
    assign _3945 = _205 & _3944;
    assign _3949 = _3945 & _3948;
    assign _3952 = _3949 & _3951;
    assign _3954 = _3952 ? _2332 : g_len_cap;
    assign _3955 = _1688 ? _3954 : g_len_cap;
    assign _3956 = _1673 ? _3955 : g_len_cap;
    assign _3957 = _2082 ? g_len_cap : _3956;
    assign _3958 = _1664 ? _3957 : g_len_cap;
    assign _3960 = g_len_cap ? _1192 : _3958;
    assign _3962 = _2051 ? _1192 : _3960;
    assign _206 = _3962;
    always @(posedge _390) begin
        if (_388)
            g_len_cap <= _1192;
        else
            g_len_cap <= _206;
    end
    assign _3965 = g_len_cap ? _3964 : g_len_known;
    assign _3967 = _2051 ? _1192 : _3965;
    assign _207 = _3967;
    always @(posedge _390) begin
        if (_388)
            g_len_known <= _1192;
        else
            g_len_known <= _207;
    end
    assign _1686 = g_len_known ? _1685 : _198;
    assign _4660 = g_cnt_0 + _5082;
    assign _4661 = _1688 ? _4660 : _4658;
    assign _4662 = _1673 ? _4661 : _4658;
    assign _4643 = _2082 ? _4642 : _1767;
    assign _3846 = _3838[7:7];
    assign _3845 = _3838[6:6];
    assign _3844 = _3838[5:5];
    assign _3843 = _3838[4:4];
    assign _3842 = _3838[3:3];
    assign _3841 = _3838[2:2];
    assign _3840 = _3838[1:1];
    assign _3836 = _3828[7:7];
    assign _3835 = _3828[6:6];
    assign _3834 = _3828[5:5];
    assign _3833 = _3828[4:4];
    assign _3832 = _3828[3:3];
    assign _3831 = _3828[2:2];
    assign _3830 = _3828[1:1];
    assign _3990 = _382[127:120];
    assign _3989 = _382[119:112];
    assign _3988 = _382[111:104];
    assign _3987 = _382[103:96];
    assign _3986 = _382[95:88];
    assign _3985 = _382[87:80];
    assign _3984 = _382[79:72];
    assign _3983 = _382[71:64];
    assign _3982 = _382[63:56];
    assign _3981 = _382[55:48];
    assign _3980 = _382[47:40];
    assign _3979 = _382[39:32];
    assign _3978 = _382[31:24];
    assign _3977 = _382[23:16];
    assign _3976 = _382[15:8];
    assign _3975 = _382[7:0];
    assign _3968 = f_pkt_addr0[3:0];
    assign _208 = _3968;
    always @(posedge _390) begin
        if (_388)
            _3974 <= _2027;
        else
            _3974 <= _208;
    end
    always @* begin
        case (_3974)
        0:
            _3991 <= _3975;
        1:
            _3991 <= _3976;
        2:
            _3991 <= _3977;
        3:
            _3991 <= _3978;
        4:
            _3991 <= _3979;
        5:
            _3991 <= _3980;
        6:
            _3991 <= _3981;
        7:
            _3991 <= _3982;
        8:
            _3991 <= _3983;
        9:
            _3991 <= _3984;
        10:
            _3991 <= _3985;
        11:
            _3991 <= _3986;
        12:
            _3991 <= _3987;
        13:
            _3991 <= _3988;
        14:
            _3991 <= _3989;
        default:
            _3991 <= _3990;
        endcase
    end
    assign _3992 = _1422 ? _3991 : _3971;
    assign _209 = _3992;
    always @(posedge _390) begin
        if (_388)
            _3971 <= _1349;
        else
            _3971 <= _209;
    end
    assign _210 = _3971;
    assign _3821 = _3633 == _3111;
    assign _3822 = _3630 & _3821;
    always @(posedge _390) begin
        if (_388)
            _3823 <= _1349;
        else
            if (_3822)
                _3823 <= _3623;
    end
    assign _3815 = _3633 == _3105;
    assign _3816 = _3630 & _3815;
    always @(posedge _390) begin
        if (_388)
            _3817 <= _1349;
        else
            if (_3816)
                _3817 <= _3623;
    end
    assign _3809 = _3633 == _3099;
    assign _3810 = _3630 & _3809;
    always @(posedge _390) begin
        if (_388)
            _3811 <= _1349;
        else
            if (_3810)
                _3811 <= _3623;
    end
    assign _3803 = _3633 == _3093;
    assign _3804 = _3630 & _3803;
    always @(posedge _390) begin
        if (_388)
            _3805 <= _1349;
        else
            if (_3804)
                _3805 <= _3623;
    end
    assign _3797 = _3633 == _3087;
    assign _3798 = _3630 & _3797;
    always @(posedge _390) begin
        if (_388)
            _3799 <= _1349;
        else
            if (_3798)
                _3799 <= _3623;
    end
    assign _3791 = _3633 == _3081;
    assign _3792 = _3630 & _3791;
    always @(posedge _390) begin
        if (_388)
            _3793 <= _1349;
        else
            if (_3792)
                _3793 <= _3623;
    end
    assign _3785 = _3633 == _3075;
    assign _3786 = _3630 & _3785;
    always @(posedge _390) begin
        if (_388)
            _3787 <= _1349;
        else
            if (_3786)
                _3787 <= _3623;
    end
    assign _3779 = _3633 == _3069;
    assign _3780 = _3630 & _3779;
    always @(posedge _390) begin
        if (_388)
            _3781 <= _1349;
        else
            if (_3780)
                _3781 <= _3623;
    end
    assign _3773 = _3633 == _3063;
    assign _3774 = _3630 & _3773;
    always @(posedge _390) begin
        if (_388)
            _3775 <= _1349;
        else
            if (_3774)
                _3775 <= _3623;
    end
    assign _3767 = _3633 == _3057;
    assign _3768 = _3630 & _3767;
    always @(posedge _390) begin
        if (_388)
            _3769 <= _1349;
        else
            if (_3768)
                _3769 <= _3623;
    end
    assign _3761 = _3633 == _3051;
    assign _3762 = _3630 & _3761;
    always @(posedge _390) begin
        if (_388)
            _3763 <= _1349;
        else
            if (_3762)
                _3763 <= _3623;
    end
    assign _3755 = _3633 == _3045;
    assign _3756 = _3630 & _3755;
    always @(posedge _390) begin
        if (_388)
            _3757 <= _1349;
        else
            if (_3756)
                _3757 <= _3623;
    end
    assign _3749 = _3633 == _3039;
    assign _3750 = _3630 & _3749;
    always @(posedge _390) begin
        if (_388)
            _3751 <= _1349;
        else
            if (_3750)
                _3751 <= _3623;
    end
    assign _3743 = _3633 == _3033;
    assign _3744 = _3630 & _3743;
    always @(posedge _390) begin
        if (_388)
            _3745 <= _1349;
        else
            if (_3744)
                _3745 <= _3623;
    end
    assign _3737 = _3633 == _3027;
    assign _3738 = _3630 & _3737;
    always @(posedge _390) begin
        if (_388)
            _3739 <= _1349;
        else
            if (_3738)
                _3739 <= _3623;
    end
    assign _3731 = _3633 == _3021;
    assign _3732 = _3630 & _3731;
    always @(posedge _390) begin
        if (_388)
            _3733 <= _1349;
        else
            if (_3732)
                _3733 <= _3623;
    end
    assign _3725 = _3633 == _3015;
    assign _3726 = _3630 & _3725;
    always @(posedge _390) begin
        if (_388)
            _3727 <= _1349;
        else
            if (_3726)
                _3727 <= _3623;
    end
    assign _3719 = _3633 == _3009;
    assign _3720 = _3630 & _3719;
    always @(posedge _390) begin
        if (_388)
            _3721 <= _1349;
        else
            if (_3720)
                _3721 <= _3623;
    end
    assign _3713 = _3633 == _3003;
    assign _3714 = _3630 & _3713;
    always @(posedge _390) begin
        if (_388)
            _3715 <= _1349;
        else
            if (_3714)
                _3715 <= _3623;
    end
    assign _3707 = _3633 == _2997;
    assign _3708 = _3630 & _3707;
    always @(posedge _390) begin
        if (_388)
            _3709 <= _1349;
        else
            if (_3708)
                _3709 <= _3623;
    end
    assign _3701 = _3633 == _2991;
    assign _3702 = _3630 & _3701;
    always @(posedge _390) begin
        if (_388)
            _3703 <= _1349;
        else
            if (_3702)
                _3703 <= _3623;
    end
    assign _3695 = _3633 == _2985;
    assign _3696 = _3630 & _3695;
    always @(posedge _390) begin
        if (_388)
            _3697 <= _1349;
        else
            if (_3696)
                _3697 <= _3623;
    end
    assign _3689 = _3633 == _2979;
    assign _3690 = _3630 & _3689;
    always @(posedge _390) begin
        if (_388)
            _3691 <= _1349;
        else
            if (_3690)
                _3691 <= _3623;
    end
    assign _3683 = _3633 == _2973;
    assign _3684 = _3630 & _3683;
    always @(posedge _390) begin
        if (_388)
            _3685 <= _1349;
        else
            if (_3684)
                _3685 <= _3623;
    end
    assign _3677 = _3633 == _2967;
    assign _3678 = _3630 & _3677;
    always @(posedge _390) begin
        if (_388)
            _3679 <= _1349;
        else
            if (_3678)
                _3679 <= _3623;
    end
    assign _3671 = _3633 == _2961;
    assign _3672 = _3630 & _3671;
    always @(posedge _390) begin
        if (_388)
            _3673 <= _1349;
        else
            if (_3672)
                _3673 <= _3623;
    end
    assign _3665 = _3633 == _2955;
    assign _3666 = _3630 & _3665;
    always @(posedge _390) begin
        if (_388)
            _3667 <= _1349;
        else
            if (_3666)
                _3667 <= _3623;
    end
    assign _3659 = _3633 == _2949;
    assign _3660 = _3630 & _3659;
    always @(posedge _390) begin
        if (_388)
            _3661 <= _1349;
        else
            if (_3660)
                _3661 <= _3623;
    end
    assign _3653 = _3633 == _2943;
    assign _3654 = _3630 & _3653;
    always @(posedge _390) begin
        if (_388)
            _3655 <= _1349;
        else
            if (_3654)
                _3655 <= _3623;
    end
    assign _3647 = _3633 == _2937;
    assign _3648 = _3630 & _3647;
    always @(posedge _390) begin
        if (_388)
            _3649 <= _1349;
        else
            if (_3648)
                _3649 <= _3623;
    end
    assign _3641 = _3633 == _2508;
    assign _3642 = _3630 & _3641;
    always @(posedge _390) begin
        if (_388)
            _3643 <= _1349;
        else
            if (_3642)
                _3643 <= _3623;
    end
    assign _3994 = _3633 + _2508;
    assign _3995 = _3630 ? _3994 : _3633;
    assign _211 = _3995;
    always @(posedge _390) begin
        if (_388)
            _3633 <= _2506;
        else
            _3633 <= _211;
    end
    assign _3635 = _3633 == _2506;
    assign _3636 = _3630 & _3635;
    assign f_pkt_pd0 = _1703 ? _1771 : g_byte_0;
    assign _4003 = _4002 ? f_pkt_pd1 : _4000;
    assign _4001 = _3997 ? f_pkt_pd1 : _4000;
    assign _4004 = _2177 ? _4003 : _4001;
    assign _212 = _4004;
    always @(posedge _390) begin
        if (_388)
            _4000 <= _1349;
        else
            _4000 <= _212;
    end
    assign f_pkt_pd1 = _1903 ? _1971 : g_byte;
    assign _4045 = _2170 ? _4000 : f_pkt_pd1;
    assign _4012 = _4011 ? _721 : _4009;
    assign _4010 = _4006 ? _721 : _4009;
    assign _4013 = _2233 ? _4012 : _4010;
    assign _213 = _4013;
    always @(posedge _390) begin
        if (_388)
            _4009 <= _1349;
        else
            _4009 <= _213;
    end
    assign _4030 = _721[6:0];
    assign _4031 = { _4030,
                     _4027 };
    assign _4028 = _721[7:1];
    assign _4026 = _435[7:7];
    assign _4025 = _435[6:6];
    assign _4024 = _435[5:5];
    assign _4023 = _435[4:4];
    assign _4022 = _435[3:3];
    assign _4021 = _435[2:2];
    assign _4020 = _435[1:1];
    assign _4019 = _435[0:0];
    assign _4017 = _837[102:100];
    assign _4016 = _831[102:100];
    assign _4015 = _825[102:100];
    assign _4014 = _428[102:100];
    always @* begin
        case (f_winner)
        0:
            _4018 <= _4014;
        1:
            _4018 <= _4015;
        2:
            _4018 <= _4016;
        default:
            _4018 <= _4017;
        endcase
    end
    always @* begin
        case (_4018)
        0:
            _4027 <= _4019;
        1:
            _4027 <= _4020;
        2:
            _4027 <= _4021;
        3:
            _4027 <= _4022;
        4:
            _4027 <= _4023;
        5:
            _4027 <= _4024;
        6:
            _4027 <= _4025;
        default:
            _4027 <= _4026;
        endcase
    end
    assign _4029 = { _4027,
                     _4028 };
    always @* begin
        case (_2220)
        0:
            _4032 <= _721;
        1:
            _4032 <= _4029;
        2:
            _4032 <= _4031;
        default:
            _4032 <= _721;
        endcase
    end
    assign _4033 = _2213 ? _4032 : _721;
    assign _214 = _4033;
    always @(posedge _390) begin
        if (_388)
            _721 <= _1349;
        else
            _721 <= _214;
    end
    assign _4011 = _2209 & f_eng_push;
    assign _4037 = _4011 ? _2209 : _1192;
    assign _4005 = ~ _2209;
    assign _4006 = _4005 & f_eng_push;
    assign _4035 = _4006 ? _2332 : _2209;
    assign _2217 = _837[97:96];
    assign _2216 = _831[97:96];
    assign _2215 = _825[97:96];
    assign _2214 = _428[97:96];
    always @* begin
        case (f_winner)
        0:
            _2218 <= _2214;
        1:
            _2218 <= _2215;
        2:
            _2218 <= _2216;
        default:
            _2218 <= _2217;
        endcase
    end
    assign _2220 = _2212 ? _3119 : _2218;
    assign _2222 = _2220 == _2495;
    assign _2223 = _2213 & _2222;
    always @(posedge _390) begin
        if (_388)
            f_eng_push <= _1192;
        else
            f_eng_push <= _2223;
    end
    assign _2232 = _2209 | f_eng_push;
    assign _2229 = _2170 | _2173;
    assign _2230 = ~ _2229;
    assign _2228 = ~ _2138;
    assign _2231 = _2228 & _2230;
    assign _2233 = _2231 & _2232;
    assign _4038 = _2233 ? _4037 : _4035;
    assign _215 = _4038;
    always @(posedge _390) begin
        if (_388)
            _2209 <= _1192;
        else
            _2209 <= _215;
    end
    assign _4044 = _2209 ? _4009 : _721;
    assign _4002 = _2170 & _2173;
    assign _4042 = _4002 ? _2170 : _1192;
    assign _2171 = _303 & _312;
    assign _2172 = ~ _2171;
    assign _2173 = _1947 & _2172;
    assign _3996 = ~ _2170;
    assign _3997 = _3996 & _2173;
    assign _4040 = _3997 ? _2332 : _2170;
    assign _4043 = _2177 ? _4042 : _4040;
    assign _216 = _4043;
    always @(posedge _390) begin
        if (_388)
            _2170 <= _1192;
        else
            _2170 <= _216;
    end
    assign _2176 = _2170 | _2173;
    assign _2175 = ~ _2138;
    assign _2177 = _2175 & _2176;
    assign _4046 = _2177 ? _4045 : _4044;
    assign _4047 = _2138 ? f_pkt_pd0 : _4046;
    assign _217 = _4047;
    assign _218 = _217;
    assign _220 = host_tx_data;
    assign _3623 = _366 ? _218 : _220;
    always @(posedge _390) begin
        if (_388)
            _3637 <= _1349;
        else
            if (_3636)
                _3637 <= _3623;
    end
    assign _4553 = _3622 + _2508;
    assign _4550 = ~ _724;
    assign _2323 = ~ _312;
    assign _2324 = _303 & _2323;
    assign _2325 = ~ _2324;
    assign _2321 = ~ _2320;
    assign _1912 = ~ _312;
    assign _4539 = ~ _310;
    assign _4540 = _312 & _4539;
    assign _4541 = _4540 | _1908;
    assign _4544 = _4541 ? _1340 : _1341;
    assign _4532 = ~ _1929;
    assign _4533 = _1921 & _4532;
    assign _4534 = _752 | _4533;
    assign _4535 = _4534 | _4524;
    assign _4537 = _4535 ? _1341 : _4531;
    assign _4518 = g_run + _2083;
    assign _4515 = g_run + _2083;
    assign _4511 = vdd == g_last;
    assign _4509 = g_run == _1200;
    assign _4510 = ~ _4509;
    assign _4512 = _4510 & _4511;
    assign _4516 = _4512 ? _4515 : _2083;
    assign _4507 = _281 == _1341;
    assign _4519 = _4507 ? _4518 : _4516;
    assign _4520 = _4519 == _239;
    assign _4501 = g_run + _2083;
    assign _4497 = gnd == g_last;
    assign _4495 = g_run == _1200;
    assign _4496 = ~ _4495;
    assign _4498 = _4496 & _4497;
    assign _4502 = _4498 ? _4501 : _2083;
    assign _4493 = _281 == _1341;
    assign _4504 = _4493 ? _1200 : _4502;
    assign _4505 = _4504 == _239;
    assign _4521 = _1967 ? _4520 : _4505;
    assign _4522 = _1867 & _4521;
    assign _4523 = ~ _4522;
    assign _4489 = g_left == _3494;
    assign _4487 = g_left == _1323;
    assign _4490 = _3471 ? _4489 : _4487;
    assign _4482 = g_cnt + _5082;
    assign _4483 = _4482 == _1886;
    assign _4480 = g_cnt == _1886;
    assign _4484 = _1888 ? _4483 : _4480;
    assign _4478 = ~ _2125;
    assign _4479 = _1864 & _4478;
    assign _4485 = _4479 & _4484;
    assign _4491 = _4485 & _4490;
    assign _4524 = _4491 & _4523;
    assign _4526 = _4524 ? _2495 : _4477;
    assign _4528 = _2125 ? _3119 : _4526;
    assign _4474 = _1929 ? _4472 : _2495;
    assign _4468 = _1463 & _1793;
    assign _4470 = _4468 ? _1341 : g_mode;
    assign _4472 = _1910 ? _1341 : _4470;
    assign _4475 = _1921 ? _4474 : _4472;
    assign _4078 = _1929 ? _4077 : _4050;
    assign _4079 = _1921 ? _4078 : _4050;
    assign _221 = _4079;
    always @(posedge _390) begin
        if (_388)
            _4050 <= _1192;
        else
            _4050 <= _221;
    end
    assign _4091 = ~ _4077;
    assign _4089 = ~ f_lane1_out;
    assign _4090 = _4077 ? f_lane1_out : _4089;
    always @* begin
        case (_306)
        0:
            _4092 <= _4077;
        1:
            _4092 <= _4090;
        2:
            _4092 <= _4091;
        default:
            _4092 <= _4077;
        endcase
    end
    assign _4093 = _1929 ? _4092 : _2332;
    assign _4094 = _1921 ? _4093 : f_lane1_out;
    assign _1917 = _1837 == _1299;
    assign _1915 = _1802 == _1299;
    assign _1918 = _1830 ? _1917 : _1915;
    assign _1919 = _1798 ? vdd : _1918;
    assign _1920 = _310 ? _1862 : _1919;
    assign _4086 = ~ _1920;
    assign _4083 = _306 == _1341;
    assign _4080 = ~ _312;
    assign _4081 = _1465 & _4080;
    assign _4084 = _4081 & _4083;
    assign _4085 = _4084 & _1863;
    assign _4087 = _4085 & _4086;
    assign _4095 = _4087 ? _4050 : _4094;
    assign _4097 = _2109 ? _2332 : _4095;
    assign _4099 = _1905 ? _2332 : _4097;
    assign _4101 = _2094 ? _2332 : _4099;
    assign _4103 = _2092 ? _2332 : _4101;
    assign _222 = _4103;
    always @(posedge _390) begin
        if (_388)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _222;
    end
    assign _2107 = _1786 == f_lane1_out;
    assign _2108 = ~ _2107;
    assign _2101 = _306 == _1341;
    assign _2102 = ~ _2101;
    assign _2098 = ~ _310;
    assign _224 = host_lane1_readback;
    assign _2095 = ~ _312;
    assign _2096 = _1465 & _2095;
    assign _2097 = _2096 & _224;
    assign _2099 = _2097 & _2098;
    assign _2103 = _2099 & _2102;
    assign _2104 = _2103 & _1863;
    assign _2109 = _2104 & _2108;
    assign _4477 = _2109 ? _3119 : _4475;
    assign _1860 = ~ _1854;
    assign _1861 = _1857 & _1860;
    always @(posedge _390) begin
        if (_388)
            _1857 <= _1192;
        else
            _1857 <= _1854;
    end
    assign _1858 = ~ _1857;
    assign _1850 = _432[7:7];
    assign _1849 = _432[6:6];
    assign _1848 = _432[5:5];
    assign _1847 = _432[4:4];
    assign _1846 = _432[3:3];
    assign _1845 = _432[2:2];
    assign _1844 = _432[1:1];
    assign _1843 = _432[0:0];
    assign _226 = host_lane1_clk_pin;
    always @* begin
        case (_226)
        0:
            _1851 <= _1843;
        1:
            _1851 <= _1844;
        2:
            _1851 <= _1845;
        3:
            _1851 <= _1846;
        4:
            _1851 <= _1847;
        5:
            _1851 <= _1848;
        6:
            _1851 <= _1849;
        default:
            _1851 <= _1850;
        endcase
    end
    always @(posedge _390) begin
        if (_388)
            _1854 <= _1192;
        else
            _1854 <= _1851;
    end
    assign _1859 = _1854 & _1858;
    assign _228 = host_lane1_clk_edge;
    assign _1862 = _228 ? _1861 : _1859;
    assign _1841 = _1826 == _1299;
    assign _1838 = _1837 == _1826;
    assign _1831 = _1802 == _1826;
    assign _1829 = ~ _1463;
    assign _1820 = _230[15:2];
    assign _1821 = { _3119,
                     _1820 };
    assign _1817 = _230[15:1];
    assign _1818 = { _1192,
                     _1817 };
    assign _1822 = _1818 + _1821;
    assign _1814 = _230[15:1];
    assign _1815 = { _1192,
                     _1814 };
    assign _1812 = _312 & _1795;
    assign _1823 = _1812 ? _1822 : _1815;
    always @(posedge _390) begin
        if (_388)
            _1826 <= _1299;
        else
            _1826 <= _1823;
    end
    assign _1827 = _1802 < _1826;
    assign _1804 = _230[15:2];
    assign _1805 = { _3119,
                     _1804 };
    always @(posedge _390) begin
        if (_388)
            _1808 <= _1299;
        else
            _1808 <= _1805;
    end
    assign _4456 = ~ _1463;
    assign _4457 = _1828 & _4456;
    assign _4458 = _4457 ? _1837 : _1802;
    assign _4460 = _1798 ? _1299 : _4458;
    assign _4462 = _4460 + _5082;
    assign _4134 = _4128 == _1259;
    assign _1833 = _230[15:1];
    assign _1834 = { _1192,
                     _1833 };
    always @(posedge _390) begin
        if (_388)
            _1837 <= _1299;
        else
            _1837 <= _1834;
    end
    assign _4130 = { gnd,
                     _1837 };
    assign _4131 = _4130 == _4128;
    assign _4124 = { gnd,
                     _230 };
    always @(posedge _390) begin
        if (_388)
            _4127 <= _1259;
        else
            _4127 <= _4124;
    end
    assign _230 = host_lane1_div_int;
    assign _4118 = { gnd,
                     _230 };
    assign _4120 = _4118 - _3891;
    always @(posedge _390) begin
        if (_388)
            _4123 <= _1259;
        else
            _4123 <= _4120;
    end
    assign _232 = host_lane1_div_frac;
    assign _4138 = { gnd,
                     _232 };
    assign _4140 = _4139[7:0];
    assign _4141 = _4136 ? _4140 : _4112;
    assign _4142 = _4109 ? _4141 : _4112;
    assign _4144 = _2094 ? _1349 : _4142;
    assign _233 = _4144;
    always @(posedge _390) begin
        if (_388)
            _4112 <= _1349;
        else
            _4112 <= _233;
    end
    assign _4137 = { gnd,
                     _4112 };
    assign _4139 = _4137 + _4138;
    assign _4145 = _4139[8:8];
    assign _4146 = _4136 ? _4145 : _4117;
    assign _4147 = _4109 ? _4146 : _4117;
    assign _4149 = _2094 ? _1192 : _4147;
    assign _234 = _4149;
    always @(posedge _390) begin
        if (_388)
            _4117 <= _1192;
        else
            _4117 <= _234;
    end
    assign _4128 = _4117 ? _4127 : _4123;
    assign _4114 = { gnd,
                     _1802 };
    assign _4129 = _4114 == _4128;
    assign _4132 = _1830 ? _4131 : _4129;
    assign _4135 = _1798 ? _4134 : _4132;
    assign _4113 = ~ _310;
    assign _4136 = _4113 & _4135;
    assign _4464 = _4136 ? _1299 : _4462;
    assign _4108 = ~ _310;
    assign _4454 = ~ _1490;
    assign _1488 = f_pkt_addr1 < _1439;
    assign _1489 = ~ _1488;
    assign _1485 = f_pkt_addr1[12:12];
    assign _1486 = ~ _1485;
    assign _236 = host_pkt1_len;
    assign _4383 = 12'b000000000001;
    assign _4384 = _1480 + _4383;
    assign _4381 = _1480 + _4383;
    assign _4379 = f_pkt_g1 & f_pkt_tx_req1;
    assign _4382 = _4379 ? _4381 : _1480;
    assign _1492 = _303 & _312;
    assign _1496 = _1492 & f_pkt_wv1;
    assign _1951 = f_pkt_g1 & _1496;
    assign _4151 = _1951 ? _1192 : f_pkt_wv1;
    assign _4153 = f_pkt_acc1 ? _2332 : _4151;
    assign _4155 = f_spec_we ? _1192 : _4153;
    assign _237 = _4155;
    always @(posedge _390) begin
        if (_388)
            f_pkt_wv1 <= _1192;
        else
            f_pkt_wv1 <= _237;
    end
    assign _1950 = ~ f_pkt_wv1;
    assign _1952 = _1950 | _1951;
    assign _1948 = _303 & _312;
    assign _1942 = ~ _1903;
    assign _1936 = g_bitpos + _2083;
    assign _1931 = ~ _1872;
    assign g_tx_bit_0 = _1921 & _1929;
    assign _1932 = g_tx_bit_0 & _1931;
    assign _1933 = _1932 & g_data_left;
    assign _1934 = _1897 | _1933;
    assign _1937 = _1934 ? _1936 : g_bitpos;
    assign _1939 = _1937 == _1200;
    assign _1940 = ~ _1939;
    assign _1906 = _1905 & _312;
    assign _1941 = _1906 & _1940;
    assign _1943 = _1941 & _1942;
    always @(posedge _390) begin
        if (_388)
            _1946 <= _1192;
        else
            _1946 <= _1943;
    end
    assign _1902 = g_bitpos == _2375;
    assign _1893 = g_cnt[5:0];
    assign _1894 = _1893 < _247;
    assign _1895 = ~ _1894;
    assign _1889 = g_cnt[15:6];
    assign _1891 = _1889 == _1204;
    assign _1892 = ~ _1891;
    assign _1896 = _1892 | _1895;
    assign _239 = host_lane1_stuff_len;
    assign _4370 = g_run + _2083;
    assign _4371 = _1967 ? _4370 : _1200;
    assign _4366 = g_run + _2083;
    assign _4362 = _1967 == g_last;
    assign _4360 = g_run == _1200;
    assign _4361 = ~ _4360;
    assign _4363 = _4361 & _4362;
    assign _4367 = _4363 ? _4366 : _2083;
    assign _4358 = _281 == _1341;
    assign _4372 = _4358 ? _4371 : _4367;
    assign _4373 = _2125 ? _4356 : _4372;
    assign _4352 = g_run + _2083;
    assign _4353 = _4077 ? _4352 : _1200;
    assign _4348 = g_run + _2083;
    assign _4344 = _4077 == g_last;
    assign _4342 = g_run == _1200;
    assign _4343 = ~ _4342;
    assign _4345 = _4343 & _4344;
    assign _4349 = _4345 ? _4348 : _2083;
    assign _4340 = _281 == _1341;
    assign _4354 = _4340 ? _4353 : _4349;
    assign _4171 = _4170 ? _4168 : g_lim_0;
    assign _4172 = g_len_cap_0 ? _4171 : g_lim_0;
    assign _240 = _4172;
    always @(posedge _390) begin
        if (_388)
            g_lim_0 <= _1349;
        else
            g_lim_0 <= _240;
    end
    assign _1885 = { _1349,
                     g_lim_0 };
    assign _242 = host_lane1_frame_bits;
    assign _3449 = g_sr_0[14:0];
    assign _3450 = { _3449,
                     _1967 };
    assign _4173 = _1873 ? _3450 : g_sr_0;
    assign _4174 = _2125 ? g_sr_0 : _4173;
    assign _4175 = _1864 ? _4174 : g_sr_0;
    assign _4177 = _2094 ? _1299 : _4175;
    assign _243 = _4177;
    always @(posedge _390) begin
        if (_388)
            g_sr_0 <= _1299;
        else
            g_sr_0 <= _243;
    end
    assign _4163 = g_sr_0[3:0];
    assign _245 = host_lane1_len_max;
    assign _4164 = _245 < _4163;
    assign _4165 = _4164 ? _245 : _4163;
    assign _4167 = { _1192,
                     _4165,
                     _1200 };
    assign _247 = host_lane1_skip;
    assign _4161 = { _3119,
                     _247 };
    assign _4168 = _4161 + _4167;
    assign _4169 = { _1349,
                     _4168 };
    assign _4170 = _4169 < _242;
    assign _4198 = _4170 ? _2332 : g_len_known_0;
    assign _4184 = g_cnt[5:0];
    assign _4185 = _4184 == _267;
    assign _4180 = g_cnt[15:6];
    assign _4182 = _4180 == _1204;
    assign _4178 = ~ _269;
    assign _249 = host_lane1_len_en;
    assign _4179 = _249 & _4178;
    assign _4183 = _4179 & _4182;
    assign _4186 = _4183 & _4185;
    assign _4188 = _4186 ? _2332 : g_len_cap_0;
    assign _4189 = _1888 ? _4188 : g_len_cap_0;
    assign _4190 = _1873 ? _4189 : g_len_cap_0;
    assign _4191 = _2125 ? g_len_cap_0 : _4190;
    assign _4192 = _1864 ? _4191 : g_len_cap_0;
    assign _4194 = g_len_cap_0 ? _1192 : _4192;
    assign _4196 = _2094 ? _1192 : _4194;
    assign _250 = _4196;
    always @(posedge _390) begin
        if (_388)
            g_len_cap_0 <= _1192;
        else
            g_len_cap_0 <= _250;
    end
    assign _4199 = g_len_cap_0 ? _4198 : g_len_known_0;
    assign _4201 = _2094 ? _1192 : _4199;
    assign _251 = _4201;
    always @(posedge _390) begin
        if (_388)
            g_len_known_0 <= _1192;
        else
            g_len_known_0 <= _251;
    end
    assign _1886 = g_len_known_0 ? _1885 : _242;
    assign _4332 = g_cnt + _5082;
    assign _4333 = _1888 ? _4332 : _4330;
    assign _4334 = _1873 ? _4333 : _4330;
    assign _4315 = _2125 ? _4314 : _1967;
    assign _4074 = _4066[7:7];
    assign _4073 = _4066[6:6];
    assign _4072 = _4066[5:5];
    assign _4071 = _4066[4:4];
    assign _4070 = _4066[3:3];
    assign _4069 = _4066[2:2];
    assign _4068 = _4066[1:1];
    assign _4064 = _4056[7:7];
    assign _4063 = _4056[6:6];
    assign _4062 = _4056[5:5];
    assign _4061 = _4056[4:4];
    assign _4060 = _4056[3:3];
    assign _4059 = _4056[2:2];
    assign _4058 = _4056[1:1];
    assign _4224 = _382[127:120];
    assign _4223 = _382[119:112];
    assign _4222 = _382[111:104];
    assign _4221 = _382[103:96];
    assign _4220 = _382[95:88];
    assign _4219 = _382[87:80];
    assign _4218 = _382[79:72];
    assign _4217 = _382[71:64];
    assign _4216 = _382[63:56];
    assign _4215 = _382[55:48];
    assign _4214 = _382[47:40];
    assign _4213 = _382[39:32];
    assign _4212 = _382[31:24];
    assign _4211 = _382[23:16];
    assign _4210 = _382[15:8];
    assign _4209 = _382[7:0];
    assign _1483 = { gnd,
                     _1480 };
    assign _253 = host_pkt1_start;
    assign _1482 = { gnd,
                     _253 };
    assign f_pkt_addr1 = _1482 + _1483;
    assign _4202 = f_pkt_addr1[3:0];
    assign _254 = _4202;
    always @(posedge _390) begin
        if (_388)
            _4208 <= _2027;
        else
            _4208 <= _254;
    end
    always @* begin
        case (_4208)
        0:
            _4225 <= _4209;
        1:
            _4225 <= _4210;
        2:
            _4225 <= _4211;
        3:
            _4225 <= _4212;
        4:
            _4225 <= _4213;
        5:
            _4225 <= _4214;
        6:
            _4225 <= _4215;
        7:
            _4225 <= _4216;
        8:
            _4225 <= _4217;
        9:
            _4225 <= _4218;
        10:
            _4225 <= _4219;
        11:
            _4225 <= _4220;
        12:
            _4225 <= _4221;
        13:
            _4225 <= _4222;
        14:
            _4225 <= _4223;
        default:
            _4225 <= _4224;
        endcase
    end
    assign _4226 = _1475 ? _4225 : _4205;
    assign _255 = _4226;
    always @(posedge _390) begin
        if (_388)
            _4205 <= _1349;
        else
            _4205 <= _255;
    end
    assign _256 = _4205;
    assign _4051 = ~ _312;
    assign _4052 = _303 & _4051;
    assign _4053 = _4052 ? _256 : _3824;
    assign _257 = _1470;
    assign _2319 = ~ _257;
    assign _2317 = ~ _312;
    assign _2318 = _303 & _2317;
    assign _2320 = _2318 ? _2319 : _724;
    assign _4055 = _2320 ? _1347 : _4053;
    assign _1969 = g_byte[7:1];
    assign _1970 = { _1967,
                     _1969 };
    assign _1961 = g_byte[6:0];
    assign _1968 = { _1961,
                     _1967 };
    assign _1971 = _260 ? _1970 : _1968;
    assign _4231 = _1897 ? _1971 : _4230;
    assign _4232 = _1888 ? _4231 : _4230;
    assign _4233 = _1873 ? _4232 : _4230;
    assign _4234 = _2125 ? _4230 : _4233;
    assign _4227 = g_data_left ? _4056 : g_byte;
    assign _4228 = _1872 ? g_byte : _4227;
    assign _4229 = _1929 ? _4228 : g_byte;
    assign _4230 = _1921 ? _4229 : g_byte;
    assign _4235 = _1864 ? _4234 : _4230;
    assign _258 = _4235;
    always @(posedge _390) begin
        if (_388)
            g_byte <= _1349;
        else
            g_byte <= _258;
    end
    assign _2314 = g_bitpos == _1200;
    assign _2311 = ~ _1872;
    assign _2312 = _2311 & g_data_left;
    assign _2315 = _2312 & _2314;
    assign _4056 = _2315 ? _4055 : g_byte;
    assign _4057 = _4056[0:0];
    assign _4065 = { _4057,
                     _4058,
                     _4059,
                     _4060,
                     _4061,
                     _4062,
                     _4063,
                     _4064 };
    assign _260 = host_lane1_lsb_first;
    assign _4066 = _260 ? _4056 : _4065;
    assign _4067 = _4066[0:0];
    assign _4243 = g_bitpos + _2083;
    assign _4244 = _1897 ? _4243 : _4241;
    assign _4245 = _1888 ? _4244 : _4241;
    assign _4246 = _1873 ? _4245 : _4241;
    assign _4247 = _2125 ? _4241 : _4246;
    assign _4237 = g_bitpos + _2083;
    assign _4238 = g_data_left ? _4237 : g_bitpos;
    assign _4239 = _1872 ? g_bitpos : _4238;
    assign _4240 = _1929 ? _4239 : g_bitpos;
    assign _4241 = _1921 ? _4240 : g_bitpos;
    assign _4248 = _1864 ? _4247 : _4241;
    assign _4250 = _2094 ? _1200 : _4248;
    assign _261 = _4250;
    always @(posedge _390) begin
        if (_388)
            g_bitpos <= _1200;
        else
            g_bitpos <= _261;
    end
    always @* begin
        case (g_bitpos)
        0:
            _4075 <= _4067;
        1:
            _4075 <= _4068;
        2:
            _4075 <= _4069;
        3:
            _4075 <= _4070;
        4:
            _4075 <= _4071;
        5:
            _4075 <= _4072;
        6:
            _4075 <= _4073;
        default:
            _4075 <= _4074;
        endcase
    end
    assign _263 = host_lane1_crc_inv;
    assign _265 = host_lane1_init;
    assign _4303 = g_crc[30:0];
    assign _4305 = { _4303,
                     _1192 };
    assign _4296 = g_crc[31:31];
    assign _4297 = _1967 ^ _4296;
    assign _4299 = _4297 ? _274 : _2526;
    assign _4293 = g_crc[30:0];
    assign _4295 = { _4293,
                     _1192 };
    assign _4300 = _4295 ^ _4299;
    assign _267 = host_lane1_len_pos;
    assign _4289 = g_cnt[5:0];
    assign _4290 = _4289 < _267;
    assign _4291 = ~ _4290;
    assign _4284 = g_cnt[15:6];
    assign _4286 = _4284 == _1204;
    assign _4287 = ~ _4286;
    assign _269 = host_lane1_crc_resid;
    assign _4283 = ~ _269;
    assign _4288 = _4283 | _4287;
    assign _4292 = _4288 | _4291;
    assign _4301 = _4292 ? _4300 : _4282;
    assign _4302 = _1888 ? _4301 : _4282;
    assign _271 = host_lane1_crc_width;
    assign _4260 = g_left - _3494;
    assign _4261 = _3471 ? _4260 : _4258;
    assign _4262 = _1873 ? _4261 : _4258;
    assign _4263 = _2125 ? _4258 : _4262;
    assign _4254 = g_left - _3494;
    assign _4255 = g_data_left ? g_left : _4254;
    assign _4256 = _1872 ? g_left : _4255;
    assign _4257 = _1929 ? _4256 : g_left;
    assign _4258 = _1921 ? _4257 : g_left;
    assign _4264 = _1864 ? _4263 : _4258;
    assign _4265 = _4252 ? _271 : _4264;
    assign _4267 = _2094 ? _1323 : _4265;
    assign _272 = _4267;
    always @(posedge _390) begin
        if (_388)
            g_left <= _1323;
        else
            g_left <= _272;
    end
    assign _1927 = g_left == _1323;
    assign _1928 = ~ _1927;
    assign _3469 = ~ g_data_left;
    assign _3468 = _1864 & _1873;
    assign _3470 = _3468 & _3469;
    assign _3471 = _3470 & _1928;
    assign _4306 = _3471 ? _4305 : _4302;
    assign _4307 = _1873 ? _4306 : _4282;
    assign _4308 = _2125 ? _4282 : _4307;
    assign _274 = host_lane1_poly;
    assign _4274 = g_crc[31:31];
    assign _4275 = _4077 ^ _4274;
    assign _4277 = _4275 ? _274 : _2526;
    assign _4271 = g_crc[30:0];
    assign _4273 = { _4271,
                     _1192 };
    assign _4278 = _4273 ^ _4277;
    assign _4268 = g_crc[30:0];
    assign _4270 = { _4268,
                     _1192 };
    assign _4279 = g_data_left ? _4278 : _4270;
    assign _4280 = _1872 ? g_crc : _4279;
    assign _4281 = _1929 ? _4280 : g_crc;
    assign _4282 = _1921 ? _4281 : g_crc;
    assign _4309 = _1864 ? _4308 : _4282;
    assign _4310 = _2094 ? _265 : _4309;
    assign _4312 = _2092 ? _2526 : _4310;
    assign _275 = _4312;
    always @(posedge _390) begin
        if (_388)
            g_crc <= _2526;
        else
            g_crc <= _275;
    end
    assign _3475 = g_crc[31:31];
    assign _3476 = _3475 ^ _263;
    assign _4076 = g_data_left ? _4075 : _3476;
    assign _4077 = _1872 ? _2122 : _4076;
    assign _4313 = _1929 ? _4077 : g_last;
    assign _4314 = _1921 ? _4313 : g_last;
    assign _4316 = _1864 ? _4315 : _4314;
    assign _4318 = _2094 ? _2332 : _4316;
    assign _276 = _4318;
    always @(posedge _390) begin
        if (_388)
            g_last <= vdd;
        else
            g_last <= _276;
    end
    assign _2121 = ~ g_last;
    assign _2118 = _281 == _1340;
    assign _2122 = _2118 ? _2121 : gnd;
    assign _4320 = _306 == _1340;
    assign _4321 = _4320 ? _1786 : g_prev;
    assign _4322 = _1864 ? _4321 : g_prev;
    assign _4324 = _2094 ? _2332 : _4322;
    assign _277 = _4324;
    always @(posedge _390) begin
        if (_388)
            g_prev <= vdd;
        else
            g_prev <= _277;
    end
    assign _1966 = _1786 == g_prev;
    assign _1963 = _306 == _1340;
    assign _1967 = _1963 ? _1966 : _1786;
    assign _2123 = _1967 == _2122;
    assign _2124 = ~ _2123;
    assign _2125 = _1872 & _2124;
    assign _4335 = _2125 ? _4330 : _4334;
    assign _4326 = g_cnt + _5082;
    assign _4327 = g_data_left ? _4326 : g_cnt;
    assign _4328 = _1872 ? g_cnt : _4327;
    assign _4329 = _1929 ? _4328 : g_cnt;
    assign _4330 = _1921 ? _4329 : g_cnt;
    assign _4336 = _1864 ? _4335 : _4330;
    assign _4338 = _2094 ? _1299 : _4336;
    assign _278 = _4338;
    always @(posedge _390) begin
        if (_388)
            g_cnt <= _1299;
        else
            g_cnt <= _278;
    end
    assign g_data_left = g_cnt < _1886;
    assign _1922 = _1872 | g_data_left;
    assign _1929 = _1922 | _1928;
    assign _4355 = _1929 ? _4354 : g_run;
    assign _4356 = _1921 ? _4355 : g_run;
    assign _4374 = _1864 ? _4373 : _4356;
    assign _4376 = _2094 ? _1200 : _4374;
    assign _279 = _4376;
    always @(posedge _390) begin
        if (_388)
            g_run <= _1200;
        else
            g_run <= _279;
    end
    assign _1871 = g_run == _239;
    assign _281 = host_lane1_stuff;
    assign _1866 = _281 == _3119;
    assign _1867 = ~ _1866;
    assign _1872 = _1867 & _1871;
    assign _1873 = ~ _1872;
    assign _1874 = _1864 & _1873;
    assign _1888 = _1874 & g_data_left;
    assign _1897 = _1888 & _1896;
    assign _1903 = _1897 & _1902;
    assign _1947 = _1903 | _1946;
    assign f_pkt_push1 = _1947 & _1948;
    assign _1953 = f_pkt_push1 & _1952;
    assign f_pkt_acc1 = _1953 & _1490;
    assign _4385 = f_pkt_acc1 ? _4384 : _4382;
    assign _4387 = _4378 ? _1356 : _4385;
    assign _282 = _4387;
    always @(posedge _390) begin
        if (_388)
            _1480 <= _1356;
        else
            _1480 <= _282;
    end
    assign _1481 = _1480 < _236;
    assign _1487 = _1481 & _1486;
    assign _1490 = _1487 & _1489;
    assign _1476 = ~ _1475;
    assign _1471 = ~ _1470;
    assign _1466 = _1463 | _1465;
    assign _4395 = _4378 ? _2332 : _1460;
    assign _4397 = _4393 ? _1192 : _4395;
    assign _283 = _4397;
    always @(posedge _390) begin
        if (_388)
            _1460 <= _1192;
        else
            _1460 <= _283;
    end
    assign _1456 = ~ _312;
    assign _1457 = _303 & _1456;
    assign _1461 = _1457 & _1460;
    assign _1467 = _1461 & _1466;
    assign _1472 = _1467 & _1471;
    assign _1477 = _1472 & _1476;
    assign f_pkt_tx_req1 = _1477 & _1490;
    assign _1497 = f_pkt_tx_req1 | _1496;
    assign _4418 = _1751 ? _1192 : f_pkt_wv0;
    assign _1436 = 7'b1000000;
    assign _4401 = _1436 < _285;
    assign _285 = host_spec_locs;
    assign _4399 = _285 == _1336;
    assign _4402 = _4399 | _4401;
    assign _4404 = _4402 ? _1436 : _285;
    assign _4405 = f_spec_we ? _4404 : _1437;
    assign _286 = _4405;
    always @(posedge _390) begin
        if (_388)
            _1437 <= _1436;
        else
            _1437 <= _286;
    end
    assign _1439 = { _1437,
                     _1323 };
    assign _1440 = f_pkt_addr0 < _1439;
    assign _1441 = ~ _1440;
    assign _1430 = { gnd,
                     _1427 };
    assign _288 = host_pkt0_start;
    assign _1429 = { gnd,
                     _288 };
    assign f_pkt_addr0 = _1429 + _1430;
    assign _1432 = f_pkt_addr0[12:12];
    assign _1433 = ~ _1432;
    assign _290 = host_pkt0_len;
    assign _4413 = _1427 + _4383;
    assign _4410 = _1427 + _4383;
    assign _4408 = f_pkt_g0 & f_pkt_tx_req0;
    assign _4411 = _4408 ? _4410 : _1427;
    assign _4414 = f_pkt_acc0 ? _4413 : _4411;
    assign _4416 = _4407 ? _1356 : _4414;
    assign _291 = _4416;
    always @(posedge _390) begin
        if (_388)
            _1427 <= _1356;
        else
            _1427 <= _291;
    end
    assign _1428 = _1427 < _290;
    assign _1434 = _1428 & _1433;
    assign _1442 = _1434 & _1441;
    assign _1751 = f_pkt_g0 & _1448;
    assign _1750 = ~ f_pkt_wv0;
    assign _1752 = _1750 | _1751;
    assign _1748 = _350 & _361;
    assign f_pkt_push0 = _1747 & _1748;
    assign _1753 = f_pkt_push0 & _1752;
    assign f_pkt_acc0 = _1753 & _1442;
    assign _4420 = f_pkt_acc0 ? _2332 : _4418;
    assign _293 = host_spec_locs_we;
    assign f_spec_we = _293 & _1374;
    assign _4422 = f_spec_we ? _1192 : _4420;
    assign _294 = _4422;
    always @(posedge _390) begin
        if (_388)
            f_pkt_wv0 <= _1192;
        else
            f_pkt_wv0 <= _294;
    end
    assign _1444 = _350 & _361;
    assign _1448 = _1444 & f_pkt_wv0;
    assign _1449 = f_pkt_tx_req0 | _1448;
    assign _1402 = ~ _1401;
    assign f_pkt_g0 = _1402 & _1449;
    assign _4429 = f_pkt_g0 & f_pkt_tx_req0;
    assign _4431 = _4407 ? _1192 : _4429;
    assign _4433 = _4428 ? _1192 : _4431;
    assign _295 = _4433;
    always @(posedge _390) begin
        if (_388)
            _1422 <= _1192;
        else
            _1422 <= _295;
    end
    assign _1423 = ~ _1422;
    assign _1418 = ~ _1417;
    assign _1413 = _1410 | _1412;
    assign _4435 = _4407 ? _2332 : _1407;
    assign _4437 = _4428 ? _1192 : _4435;
    assign _296 = _4437;
    always @(posedge _390) begin
        if (_388)
            _1407 <= _1192;
        else
            _1407 <= _296;
    end
    assign _1403 = ~ _361;
    assign _1404 = _350 & _1403;
    assign _1408 = _1404 & _1407;
    assign _1414 = _1408 & _1413;
    assign _1419 = _1414 & _1418;
    assign _1424 = _1419 & _1423;
    assign f_pkt_tx_req0 = _1424 & _1442;
    assign _1453 = f_pkt_tx_req0 | _1448;
    assign _1454 = ~ _1453;
    assign _1395 = ~ f_sweeping;
    assign _298 = host_rec_we;
    assign _1394 = _298 & _1374;
    assign f_store_we = _1394 & _1395;
    assign _1398 = f_beat < _2071;
    assign f_fetch_rd = f_in_fetch & _1398;
    assign _1400 = f_fetch_rd | f_sweeping;
    assign _1401 = _1400 | f_store_we;
    assign _1452 = ~ _1401;
    assign _1455 = _1452 & _1454;
    assign f_pkt_g1 = _1455 & _1497;
    assign _4438 = f_pkt_g1 & f_pkt_tx_req1;
    assign _4440 = _4378 ? _1192 : _4438;
    assign _4442 = _4393 ? _1192 : _4440;
    assign _299 = _4442;
    always @(posedge _390) begin
        if (_388)
            _1475 <= _1192;
        else
            _1475 <= _299;
    end
    assign _4447 = _1475 ? _2332 : _1470;
    assign _4443 = ~ _312;
    assign _4444 = _303 & _4443;
    assign _4445 = _4444 & _2322;
    assign _4449 = _4445 ? _1192 : _4447;
    assign _4378 = _362 == _2377;
    assign _4451 = _4378 ? _1192 : _4449;
    assign _4391 = _362 == _2071;
    assign _4389 = _362 == _2376;
    assign _4392 = _4389 | _4391;
    assign _4393 = _4392 | _397;
    assign _4453 = _4393 ? _1192 : _4451;
    assign _300 = _4453;
    always @(posedge _390) begin
        if (_388)
            _1470 <= _1192;
        else
            _1470 <= _300;
    end
    assign _4455 = _1470 | _4454;
    assign _301 = _4455;
    assign _1907 = ~ _312;
    assign _303 = host_pkt1_en;
    assign _1908 = _303 & _1907;
    assign _1909 = _1463 & _1908;
    assign _1910 = _1909 & _301;
    assign _4105 = _1463 & _1793;
    assign _752 = g_mode == _2495;
    assign _4104 = _1465 | _752;
    assign _4106 = _4104 | _4105;
    assign _4107 = _4106 | _1910;
    assign _4109 = _4107 & _4108;
    assign _4465 = _4109 ? _4464 : _1802;
    assign _4467 = _2094 ? _1299 : _4465;
    assign _304 = _4467;
    always @(posedge _390) begin
        if (_388)
            _1802 <= _1299;
        else
            _1802 <= _304;
    end
    assign _1809 = _1802 < _1808;
    assign _1810 = ~ _1809;
    assign _1799 = _1793 & _1795;
    assign _1811 = _1799 & _1810;
    assign _1828 = _1811 & _1827;
    assign _1830 = _1828 & _1829;
    assign _1839 = _1830 ? _1838 : _1831;
    assign _306 = host_lane1_code;
    assign _1795 = _306 == _1341;
    assign _1796 = ~ _1795;
    assign _1463 = g_mode == _1340;
    assign _1797 = _1463 | _1796;
    assign _1792 = ~ _310;
    always @(posedge _390) begin
        if (_388)
            _1789 <= _1192;
        else
            _1789 <= _1786;
    end
    assign _1782 = _432[7:7];
    assign _1781 = _432[6:6];
    assign _1780 = _432[5:5];
    assign _1779 = _432[4:4];
    assign _1778 = _432[3:3];
    assign _1777 = _432[2:2];
    assign _1776 = _432[1:1];
    assign _1775 = _432[0:0];
    assign _308 = host_lane1_data_pin;
    always @* begin
        case (_308)
        0:
            _1783 <= _1775;
        1:
            _1783 <= _1776;
        2:
            _1783 <= _1777;
        3:
            _1783 <= _1778;
        4:
            _1783 <= _1779;
        5:
            _1783 <= _1780;
        6:
            _1783 <= _1781;
        default:
            _1783 <= _1782;
        endcase
    end
    always @(posedge _390) begin
        if (_388)
            _1786 <= _1192;
        else
            _1786 <= _1783;
    end
    assign _1790 = _1786 ^ _1789;
    assign _1791 = _312 & _1790;
    assign _1793 = _1791 & _1792;
    assign _1798 = _1793 & _1797;
    assign _1842 = _1798 ? _1841 : _1839;
    assign _310 = host_lane1_clk_pin_en;
    assign _1863 = _310 ? _1862 : _1842;
    assign _312 = host_lane1_dir;
    assign _1774 = _1465 & _312;
    assign _1864 = _1774 & _1863;
    assign _4529 = _1864 ? _4528 : _4477;
    assign _1905 = _362 == _2376;
    assign _4531 = _1905 ? _3119 : _4529;
    assign _4252 = _362 == _2375;
    assign _4538 = _4252 ? _4537 : _4531;
    assign _2094 = _362 == _2377;
    assign _4545 = _2094 ? _4544 : _4538;
    assign _2091 = _362 == _2071;
    assign _2092 = _2091 | _397;
    assign _4547 = _2092 ? _3119 : _4545;
    assign _313 = _4547;
    always @(posedge _390) begin
        if (_388)
            g_mode <= _3119;
        else
            g_mode <= _313;
    end
    assign _1465 = g_mode == _1341;
    assign _1911 = _1465 | _1910;
    assign _1913 = _1911 & _1912;
    assign _1921 = _1913 & _1920;
    assign _2316 = _1921 & _2315;
    assign _2322 = _2316 & _2321;
    assign _2326 = _2322 & _2325;
    assign _2307 = ~ _361;
    assign _2308 = _350 & _2307;
    assign _2309 = ~ _2308;
    assign _2310 = _2306 & _2309;
    assign _2327 = _2310 | _2326;
    assign _2292 = _2288 == _1341;
    assign _2290 = _2288 == _1340;
    assign _2293 = _2290 | _2292;
    assign _4548 = _2213 & _2293;
    assign _4549 = _4548 | _2327;
    assign _314 = _4549;
    assign _4551 = _314 & _4550;
    assign _4554 = _4551 ? _4553 : _3622;
    assign _315 = _4554;
    always @(posedge _390) begin
        if (_388)
            _3622 <= _2506;
        else
            _3622 <= _315;
    end
    always @* begin
        case (_3622)
        0:
            _3824 <= _3637;
        1:
            _3824 <= _3643;
        2:
            _3824 <= _3649;
        3:
            _3824 <= _3655;
        4:
            _3824 <= _3661;
        5:
            _3824 <= _3667;
        6:
            _3824 <= _3673;
        7:
            _3824 <= _3679;
        8:
            _3824 <= _3685;
        9:
            _3824 <= _3691;
        10:
            _3824 <= _3697;
        11:
            _3824 <= _3703;
        12:
            _3824 <= _3709;
        13:
            _3824 <= _3715;
        14:
            _3824 <= _3721;
        15:
            _3824 <= _3727;
        16:
            _3824 <= _3733;
        17:
            _3824 <= _3739;
        18:
            _3824 <= _3745;
        19:
            _3824 <= _3751;
        20:
            _3824 <= _3757;
        21:
            _3824 <= _3763;
        22:
            _3824 <= _3769;
        23:
            _3824 <= _3775;
        24:
            _3824 <= _3781;
        25:
            _3824 <= _3787;
        26:
            _3824 <= _3793;
        27:
            _3824 <= _3799;
        28:
            _3824 <= _3805;
        29:
            _3824 <= _3811;
        30:
            _3824 <= _3817;
        default:
            _3824 <= _3823;
        endcase
    end
    assign _3618 = ~ _361;
    assign _3619 = _350 & _3618;
    assign _3825 = _3619 ? _210 : _3824;
    assign _316 = _1417;
    assign _2303 = ~ _316;
    assign _2301 = ~ _361;
    assign _2302 = _350 & _2301;
    assign _2304 = _2302 ? _2303 : _724;
    assign _3827 = _2304 ? _1347 : _3825;
    assign _1769 = g_byte_0[7:1];
    assign _1770 = { _1767,
                     _1769 };
    assign _1761 = g_byte_0[6:0];
    assign _1768 = { _1761,
                     _1767 };
    assign _1771 = _319 ? _1770 : _1768;
    assign _4559 = _1697 ? _1771 : _4558;
    assign _4560 = _1688 ? _4559 : _4558;
    assign _4561 = _1673 ? _4560 : _4558;
    assign _4562 = _2082 ? _4558 : _4561;
    assign _4555 = g_data_left_0 ? _3828 : g_byte_0;
    assign _4556 = _1672 ? g_byte_0 : _4555;
    assign _4557 = _1729 ? _4556 : g_byte_0;
    assign _4558 = _1721 ? _4557 : g_byte_0;
    assign _4563 = _1664 ? _4562 : _4558;
    assign _317 = _4563;
    always @(posedge _390) begin
        if (_388)
            g_byte_0 <= _1349;
        else
            g_byte_0 <= _317;
    end
    assign _3828 = _2299 ? _3827 : g_byte_0;
    assign _3829 = _3828[0:0];
    assign _3837 = { _3829,
                     _3830,
                     _3831,
                     _3832,
                     _3833,
                     _3834,
                     _3835,
                     _3836 };
    assign _319 = host_lane0_lsb_first;
    assign _3838 = _319 ? _3828 : _3837;
    assign _3839 = _3838[0:0];
    assign _4571 = g_bitpos_0 + _2083;
    assign _4572 = _1697 ? _4571 : _4569;
    assign _4573 = _1688 ? _4572 : _4569;
    assign _4574 = _1673 ? _4573 : _4569;
    assign _4575 = _2082 ? _4569 : _4574;
    assign _4565 = g_bitpos_0 + _2083;
    assign _4566 = g_data_left_0 ? _4565 : g_bitpos_0;
    assign _4567 = _1672 ? g_bitpos_0 : _4566;
    assign _4568 = _1729 ? _4567 : g_bitpos_0;
    assign _4569 = _1721 ? _4568 : g_bitpos_0;
    assign _4576 = _1664 ? _4575 : _4569;
    assign _4578 = _2051 ? _1200 : _4576;
    assign _320 = _4578;
    always @(posedge _390) begin
        if (_388)
            g_bitpos_0 <= _1200;
        else
            g_bitpos_0 <= _320;
    end
    always @* begin
        case (g_bitpos_0)
        0:
            _3847 <= _3839;
        1:
            _3847 <= _3840;
        2:
            _3847 <= _3841;
        3:
            _3847 <= _3842;
        4:
            _3847 <= _3843;
        5:
            _3847 <= _3844;
        6:
            _3847 <= _3845;
        default:
            _3847 <= _3846;
        endcase
    end
    assign _322 = host_lane0_crc_inv;
    assign _324 = host_lane0_init;
    assign _4631 = g_crc_0[30:0];
    assign _4633 = { _4631,
                     _1192 };
    assign _4624 = g_crc_0[31:31];
    assign _4625 = _1767 ^ _4624;
    assign _4627 = _4625 ? _333 : _2526;
    assign _4621 = g_crc_0[30:0];
    assign _4623 = { _4621,
                     _1192 };
    assign _4628 = _4623 ^ _4627;
    assign _326 = host_lane0_len_pos;
    assign _4617 = g_cnt_0[5:0];
    assign _4618 = _4617 < _326;
    assign _4619 = ~ _4618;
    assign _4612 = g_cnt_0[15:6];
    assign _4614 = _4612 == _1204;
    assign _4615 = ~ _4614;
    assign _328 = host_lane0_crc_resid;
    assign _4611 = ~ _328;
    assign _4616 = _4611 | _4615;
    assign _4620 = _4616 | _4619;
    assign _4629 = _4620 ? _4628 : _4610;
    assign _4630 = _1688 ? _4629 : _4610;
    assign _330 = host_lane0_crc_width;
    assign _4588 = g_left_0 - _3494;
    assign _4589 = _3547 ? _4588 : _4586;
    assign _4590 = _1673 ? _4589 : _4586;
    assign _4591 = _2082 ? _4586 : _4590;
    assign _4582 = g_left_0 - _3494;
    assign _4583 = g_data_left_0 ? g_left_0 : _4582;
    assign _4584 = _1672 ? g_left_0 : _4583;
    assign _4585 = _1729 ? _4584 : g_left_0;
    assign _4586 = _1721 ? _4585 : g_left_0;
    assign _4592 = _1664 ? _4591 : _4586;
    assign _4593 = _4580 ? _330 : _4592;
    assign _4595 = _2051 ? _1323 : _4593;
    assign _331 = _4595;
    always @(posedge _390) begin
        if (_388)
            g_left_0 <= _1323;
        else
            g_left_0 <= _331;
    end
    assign _1727 = g_left_0 == _1323;
    assign _1728 = ~ _1727;
    assign _3545 = ~ g_data_left_0;
    assign _3544 = _1664 & _1673;
    assign _3546 = _3544 & _3545;
    assign _3547 = _3546 & _1728;
    assign _4634 = _3547 ? _4633 : _4630;
    assign _1673 = ~ _1672;
    assign _4635 = _1673 ? _4634 : _4610;
    assign _4636 = _2082 ? _4610 : _4635;
    assign _333 = host_lane0_poly;
    assign _4602 = g_crc_0[31:31];
    assign _4603 = _3849 ^ _4602;
    assign _4605 = _4603 ? _333 : _2526;
    assign _4599 = g_crc_0[30:0];
    assign _4601 = { _4599,
                     _1192 };
    assign _4606 = _4601 ^ _4605;
    assign _4596 = g_crc_0[30:0];
    assign _4598 = { _4596,
                     _1192 };
    assign _4607 = g_data_left_0 ? _4606 : _4598;
    assign _4608 = _1672 ? g_crc_0 : _4607;
    assign _4609 = _1729 ? _4608 : g_crc_0;
    assign _4610 = _1721 ? _4609 : g_crc_0;
    assign _4637 = _1664 ? _4636 : _4610;
    assign _4638 = _2051 ? _324 : _4637;
    assign _4640 = _2049 ? _2526 : _4638;
    assign _334 = _4640;
    always @(posedge _390) begin
        if (_388)
            g_crc_0 <= _2526;
        else
            g_crc_0 <= _334;
    end
    assign _3551 = g_crc_0[31:31];
    assign _3552 = _3551 ^ _322;
    assign _3848 = g_data_left_0 ? _3847 : _3552;
    assign _3849 = _1672 ? _2079 : _3848;
    assign _4641 = _1729 ? _3849 : g_last_0;
    assign _4642 = _1721 ? _4641 : g_last_0;
    assign _4644 = _1664 ? _4643 : _4642;
    assign _4646 = _2051 ? _2332 : _4644;
    assign _335 = _4646;
    always @(posedge _390) begin
        if (_388)
            g_last_0 <= vdd;
        else
            g_last_0 <= _335;
    end
    assign _2078 = ~ g_last_0;
    assign _2075 = _340 == _1340;
    assign _2079 = _2075 ? _2078 : gnd;
    assign _4648 = _355 == _1340;
    assign _4649 = _4648 ? _1586 : g_prev_0;
    assign _4650 = _1664 ? _4649 : g_prev_0;
    assign _4652 = _2051 ? _2332 : _4650;
    assign _336 = _4652;
    always @(posedge _390) begin
        if (_388)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _336;
    end
    assign _1766 = _1586 == g_prev_0;
    assign _1763 = _355 == _1340;
    assign _1767 = _1763 ? _1766 : _1586;
    assign _2080 = _1767 == _2079;
    assign _2081 = ~ _2080;
    assign _2082 = _1672 & _2081;
    assign _4663 = _2082 ? _4658 : _4662;
    assign _4654 = g_cnt_0 + _5082;
    assign _4655 = g_data_left_0 ? _4654 : g_cnt_0;
    assign _4656 = _1672 ? g_cnt_0 : _4655;
    assign _4657 = _1729 ? _4656 : g_cnt_0;
    assign _4658 = _1721 ? _4657 : g_cnt_0;
    assign _4664 = _1664 ? _4663 : _4658;
    assign _4666 = _2051 ? _1299 : _4664;
    assign _337 = _4666;
    always @(posedge _390) begin
        if (_388)
            g_cnt_0 <= _1299;
        else
            g_cnt_0 <= _337;
    end
    assign g_data_left_0 = g_cnt_0 < _1686;
    assign _1722 = _1672 | g_data_left_0;
    assign _1729 = _1722 | _1728;
    assign _4683 = _1729 ? _4682 : g_run_0;
    assign _4684 = _1721 ? _4683 : g_run_0;
    assign _4702 = _1664 ? _4701 : _4684;
    assign _4704 = _2051 ? _1200 : _4702;
    assign _338 = _4704;
    always @(posedge _390) begin
        if (_388)
            g_run_0 <= _1200;
        else
            g_run_0 <= _338;
    end
    assign _1671 = g_run_0 == _195;
    assign _340 = host_lane0_stuff;
    assign _1666 = _340 == _3119;
    assign _1667 = ~ _1666;
    assign _1672 = _1667 & _1671;
    assign _2295 = ~ _1672;
    assign _2296 = _2295 & g_data_left_0;
    assign _2299 = _2296 & _2298;
    assign _1660 = ~ _1654;
    assign _1661 = _1657 & _1660;
    always @(posedge _390) begin
        if (_388)
            _1657 <= _1192;
        else
            _1657 <= _1654;
    end
    assign _1658 = ~ _1657;
    assign _1650 = _432[7:7];
    assign _1649 = _432[6:6];
    assign _1648 = _432[5:5];
    assign _1647 = _432[4:4];
    assign _1646 = _432[3:3];
    assign _1645 = _432[2:2];
    assign _1644 = _432[1:1];
    assign _1643 = _432[0:0];
    assign _342 = host_lane0_clk_pin;
    always @* begin
        case (_342)
        0:
            _1651 <= _1643;
        1:
            _1651 <= _1644;
        2:
            _1651 <= _1645;
        3:
            _1651 <= _1646;
        4:
            _1651 <= _1647;
        5:
            _1651 <= _1648;
        6:
            _1651 <= _1649;
        default:
            _1651 <= _1650;
        endcase
    end
    always @(posedge _390) begin
        if (_388)
            _1654 <= _1192;
        else
            _1654 <= _1651;
    end
    assign _1659 = _1654 & _1658;
    assign _344 = host_lane0_clk_edge;
    assign _1662 = _344 ? _1661 : _1659;
    assign _346 = host_lane0_div_int;
    assign _1633 = _346[15:1];
    assign _1634 = { _1192,
                     _1633 };
    always @(posedge _390) begin
        if (_388)
            _1637 <= _1299;
        else
            _1637 <= _1634;
    end
    assign _1717 = _1637 == _1299;
    assign _1715 = _1602 == _1299;
    assign _1718 = _1630 ? _1717 : _1715;
    assign _1719 = _1598 ? vdd : _1718;
    assign _1720 = _357 ? _1662 : _1719;
    assign _1712 = ~ _361;
    assign _1711 = _1412 | _1710;
    assign _1713 = _1711 & _1712;
    assign _1721 = _1713 & _1720;
    assign _2300 = _1721 & _2299;
    assign _2306 = _2300 & _2305;
    assign _4705 = ~ _361;
    assign _4706 = _350 & _4705;
    assign _4707 = _4706 & _2306;
    assign _4711 = _4707 ? _1192 : _4709;
    assign _4407 = _362 == _2083;
    assign _4713 = _4407 ? _1192 : _4711;
    assign _4426 = _362 == _2071;
    assign _4424 = _362 == _2070;
    assign _4427 = _4424 | _4426;
    assign _4428 = _4427 | _397;
    assign _4715 = _4428 ? _1192 : _4713;
    assign _347 = _4715;
    always @(posedge _390) begin
        if (_388)
            _1417 <= _1192;
        else
            _1417 <= _347;
    end
    assign _4717 = _1417 | _4716;
    assign _348 = _4717;
    assign _1707 = ~ _361;
    assign _350 = host_pkt0_en;
    assign _1708 = _350 & _1707;
    assign _1709 = _1410 & _1708;
    assign _1710 = _1709 & _348;
    assign _3877 = _1410 & _1593;
    assign _738 = g_mode_0 == _2495;
    assign _3876 = _1412 | _738;
    assign _3878 = _3876 | _3877;
    assign _3879 = _3878 | _1710;
    assign _3881 = _3879 & _3880;
    assign _4727 = _3881 ? _4726 : _1602;
    assign _4729 = _2051 ? _1299 : _4727;
    assign _351 = _4729;
    always @(posedge _390) begin
        if (_388)
            _1602 <= _1299;
        else
            _1602 <= _351;
    end
    assign _1609 = _1602 < _1608;
    assign _1610 = ~ _1609;
    assign _1599 = _1593 & _1595;
    assign _1611 = _1599 & _1610;
    assign _1628 = _1611 & _1627;
    assign _1630 = _1628 & _1629;
    assign _1639 = _1630 ? _1638 : _1631;
    assign _1595 = _355 == _1341;
    assign _1596 = ~ _1595;
    assign _1410 = g_mode_0 == _1340;
    assign _1597 = _1410 | _1596;
    assign _1592 = ~ _357;
    always @(posedge _390) begin
        if (_388)
            _1589 <= _1192;
        else
            _1589 <= _1586;
    end
    assign _1582 = _432[7:7];
    assign _1581 = _432[6:6];
    assign _1580 = _432[5:5];
    assign _1579 = _432[4:4];
    assign _1578 = _432[3:3];
    assign _1577 = _432[2:2];
    assign _1576 = _432[1:1];
    assign _1575 = _432[0:0];
    assign _353 = host_lane0_data_pin;
    always @* begin
        case (_353)
        0:
            _1583 <= _1575;
        1:
            _1583 <= _1576;
        2:
            _1583 <= _1577;
        3:
            _1583 <= _1578;
        4:
            _1583 <= _1579;
        5:
            _1583 <= _1580;
        6:
            _1583 <= _1581;
        default:
            _1583 <= _1582;
        endcase
    end
    always @(posedge _390) begin
        if (_388)
            _1586 <= _1192;
        else
            _1586 <= _1583;
    end
    assign _1590 = _1586 ^ _1589;
    assign _1591 = _361 & _1590;
    assign _1593 = _1591 & _1592;
    assign _1598 = _1593 & _1597;
    assign _1642 = _1598 ? _1641 : _1639;
    assign _1663 = _357 ? _1662 : _1642;
    assign _355 = host_lane0_code;
    assign _2058 = _355 == _1341;
    assign _2059 = ~ _2058;
    assign _357 = host_lane0_clk_pin_en;
    assign _2055 = ~ _357;
    assign _359 = host_lane0_readback;
    assign _361 = host_lane0_dir;
    assign _2052 = ~ _361;
    assign _2053 = _1412 & _2052;
    assign _2054 = _2053 & _359;
    assign _2056 = _2054 & _2055;
    assign _2060 = _2056 & _2059;
    assign _2061 = _2060 & _1663;
    assign _2066 = _2061 & _2065;
    assign _4743 = _2066 ? _3119 : _4741;
    assign _4795 = _1664 ? _4794 : _4743;
    assign _1705 = _362 == _2070;
    assign _4797 = _1705 ? _3119 : _4795;
    assign _4580 = _362 == _2381;
    assign _4804 = _4580 ? _4803 : _4797;
    assign _2051 = _362 == _2083;
    assign _4811 = _2051 ? _4810 : _4804;
    assign _3169 = _837[90:88];
    assign _3168 = _831[90:88];
    assign _3167 = _825[90:88];
    assign _3166 = _428[90:88];
    always @* begin
        case (f_winner)
        0:
            _3170 <= _3166;
        1:
            _3170 <= _3167;
        2:
            _3170 <= _3168;
        default:
            _3170 <= _3169;
        endcase
    end
    assign _3162 = _837[87:87];
    assign _3161 = _831[87:87];
    assign _3160 = _825[87:87];
    assign _3159 = _428[87:87];
    always @* begin
        case (f_winner)
        0:
            _3163 <= _3159;
        1:
            _3163 <= _3160;
        2:
            _3163 <= _3161;
        default:
            _3163 <= _3162;
        endcase
    end
    assign _4730 = ~ _3163;
    assign _4731 = _1316 & _4730;
    assign _4733 = _4731 ? _3170 : _1200;
    assign _362 = _4733;
    assign _2048 = _362 == _2071;
    assign _2049 = _2048 | _397;
    assign _4813 = _2049 ? _3119 : _4811;
    assign _363 = _4813;
    always @(posedge _390) begin
        if (_388)
            g_mode_0 <= _3119;
        else
            g_mode_0 <= _363;
    end
    assign _1412 = g_mode_0 == _1341;
    assign _1574 = _1412 & _361;
    assign _1664 = _1574 & _1663;
    assign _1674 = _1664 & _1673;
    assign _1688 = _1674 & g_data_left_0;
    assign _1697 = _1688 & _1696;
    assign _1703 = _1697 & _1702;
    assign _1747 = _1703 | _1746;
    assign _2138 = _1747 & _2137;
    assign _3601 = _2138 | _2177;
    assign _365 = host_rx_to_tx;
    assign _3602 = _365 & _3601;
    assign _366 = _3602;
    assign _3628 = _366 | _3627;
    assign _3630 = _3628 & _3629;
    assign _4814 = _3630 ^ _4551;
    assign _4820 = _4814 ? _4819 : _367;
    always @(posedge _390) begin
        if (_388)
            _4823 <= _1323;
        else
            _4823 <= _4820;
    end
    assign _367 = _4823;
    assign _724 = _367 == _1323;
    assign _4825 = _724 ? _1347 : _3824;
    assign _2287 = _820[28:27];
    assign _2285 = _837[95:94];
    assign _2284 = _831[95:94];
    assign _2283 = _825[95:94];
    assign _2282 = _428[95:94];
    always @* begin
        case (f_winner)
        0:
            _2286 <= _2282;
        1:
            _2286 <= _2283;
        2:
            _2286 <= _2284;
        default:
            _2286 <= _2285;
        endcase
    end
    assign _2288 = _2212 ? _2287 : _2286;
    always @* begin
        case (_2288)
        0:
            _4837 <= _717;
        1:
            _4837 <= _4825;
        2:
            _4837 <= _4834;
        default:
            _4837 <= _4836;
        endcase
    end
    assign _4838 = _2213 ? _4837 : _717;
    assign _368 = _4838;
    always @(posedge _390) begin
        if (_388)
            _717 <= _1349;
        else
            _717 <= _368;
    end
    assign _718 = _717[0:0];
    assign _4849 = 8'b00001000;
    assign _4848 = 8'b00000111;
    assign _4847 = _712 - _2163;
    assign _4844 = _820[30:29];
    assign _837 = _427[511:400];
    assign _4842 = _837[99:98];
    assign _831 = _427[399:288];
    assign _4841 = _831[99:98];
    assign _4840 = _825[99:98];
    assign _4839 = _428[99:98];
    always @* begin
        case (f_winner)
        0:
            _4843 <= _4839;
        1:
            _4843 <= _4840;
        2:
            _4843 <= _4841;
        default:
            _4843 <= _4842;
        endcase
    end
    assign _4845 = _2212 ? _4844 : _4843;
    always @* begin
        case (_4845)
        0:
            _4850 <= _712;
        1:
            _4850 <= _4847;
        2:
            _4850 <= _4848;
        default:
            _4850 <= _4849;
        endcase
    end
    assign _4851 = _2213 ? _4850 : _712;
    assign _369 = _4851;
    always @(posedge _390) begin
        if (_388)
            _712 <= _1349;
        else
            _712 <= _369;
    end
    assign _714 = _712 == _1349;
    assign _942 = _825[61:58];
    always @* begin
        case (_942)
        0:
            _943 <= vdd;
        1:
            _943 <= _714;
        2:
            _943 <= _718;
        3:
            _943 <= _722;
        4:
            _943 <= _724;
        5:
            _943 <= _726;
        6:
            _943 <= _730;
        7:
            _943 <= _733;
        8:
            _943 <= _738;
        9:
            _943 <= _741;
        10:
            _943 <= _744;
        11:
            _943 <= _747;
        12:
            _943 <= _752;
        13:
            _943 <= _755;
        14:
            _943 <= _758;
        default:
            _943 <= _761;
        endcase
    end
    assign _945 = _943 ^ _944;
    assign _937 = _825[57:42];
    assign _939 = _937 == _1189;
    assign _928 = _874[57:42];
    assign _929 = { gnd,
                    _928 };
    assign _930 = _929 + _917;
    always @(posedge _390) begin
        if (_388)
            _933 <= _1259;
        else
            _933 <= _930;
    end
    assign _934 = _933 < _873;
    assign _935 = ~ _934;
    assign _924 = _825[41:26];
    assign _926 = _924 == _1299;
    assign _672 = _668 + _2083;
    assign _4866 = _668 + _2083;
    assign _4862 = _668 == _2375;
    assign _4863 = ~ _4862;
    assign _4860 = _448[0:0];
    assign _4864 = _4860 & _4863;
    assign _4867 = _4864 ? _4866 : _668;
    assign _4857 = _448[0:0];
    assign _4858 = ~ _4857;
    assign _4856 = f_chg_now[0:0];
    assign _4859 = _4856 & _4858;
    assign _4869 = _4859 ? _2083 : _4867;
    assign _4853 = _412 == _1341;
    assign _4855 = _4853 ? _1200 : _668;
    assign _4852 = _412 == _1340;
    assign _4870 = _4852 ? _4869 : _4855;
    assign _370 = _4870;
    always @(posedge _390) begin
        if (_388)
            _668 <= _1200;
        else
            _668 <= _370;
    end
    assign _670 = _668 == _2375;
    assign _673 = _670 ? _668 : _672;
    assign _663 = _448[0:0];
    assign _664 = ~ _663;
    assign _662 = f_chg_now[0:0];
    assign _665 = _662 & _664;
    assign _675 = _665 ? _2083 : _673;
    assign _659 = f_changed_all[0:0];
    assign _660 = f_in_fetch & _659;
    assign _676 = _660 ? _675 : _1200;
    assign _908 = _878[0:0];
    assign _910 = _908 ? _676 : _1200;
    assign _651 = _647 + _2083;
    assign _4885 = _647 + _2083;
    assign _4881 = _647 == _2375;
    assign _4882 = ~ _4881;
    assign _4879 = _448[1:1];
    assign _4883 = _4879 & _4882;
    assign _4886 = _4883 ? _4885 : _647;
    assign _4876 = _448[1:1];
    assign _4877 = ~ _4876;
    assign _4875 = f_chg_now[1:1];
    assign _4878 = _4875 & _4877;
    assign _4888 = _4878 ? _2083 : _4886;
    assign _4872 = _412 == _1341;
    assign _4874 = _4872 ? _1200 : _647;
    assign _4871 = _412 == _1340;
    assign _4889 = _4871 ? _4888 : _4874;
    assign _371 = _4889;
    always @(posedge _390) begin
        if (_388)
            _647 <= _1200;
        else
            _647 <= _371;
    end
    assign _649 = _647 == _2375;
    assign _652 = _649 ? _647 : _651;
    assign _642 = _448[1:1];
    assign _643 = ~ _642;
    assign _641 = f_chg_now[1:1];
    assign _644 = _641 & _643;
    assign _654 = _644 ? _2083 : _652;
    assign _638 = f_changed_all[1:1];
    assign _639 = f_in_fetch & _638;
    assign _655 = _639 ? _654 : _1200;
    assign _905 = _878[1:1];
    assign _907 = _905 ? _655 : _1200;
    assign _911 = _907 < _910;
    assign _912 = _911 ? _910 : _907;
    assign _628 = _624 + _2083;
    assign _4904 = _624 + _2083;
    assign _4900 = _624 == _2375;
    assign _4901 = ~ _4900;
    assign _4898 = _448[2:2];
    assign _4902 = _4898 & _4901;
    assign _4905 = _4902 ? _4904 : _624;
    assign _4895 = _448[2:2];
    assign _4896 = ~ _4895;
    assign _4894 = f_chg_now[2:2];
    assign _4897 = _4894 & _4896;
    assign _4907 = _4897 ? _2083 : _4905;
    assign _4891 = _412 == _1341;
    assign _4893 = _4891 ? _1200 : _624;
    assign _4890 = _412 == _1340;
    assign _4908 = _4890 ? _4907 : _4893;
    assign _372 = _4908;
    always @(posedge _390) begin
        if (_388)
            _624 <= _1200;
        else
            _624 <= _372;
    end
    assign _626 = _624 == _2375;
    assign _629 = _626 ? _624 : _628;
    assign _619 = _448[2:2];
    assign _620 = ~ _619;
    assign _618 = f_chg_now[2:2];
    assign _621 = _618 & _620;
    assign _631 = _621 ? _2083 : _629;
    assign _615 = f_changed_all[2:2];
    assign _616 = f_in_fetch & _615;
    assign _632 = _616 ? _631 : _1200;
    assign _900 = _878[2:2];
    assign _902 = _900 ? _632 : _1200;
    assign _607 = _603 + _2083;
    assign _4923 = _603 + _2083;
    assign _4919 = _603 == _2375;
    assign _4920 = ~ _4919;
    assign _4917 = _448[3:3];
    assign _4921 = _4917 & _4920;
    assign _4924 = _4921 ? _4923 : _603;
    assign _4914 = _448[3:3];
    assign _4915 = ~ _4914;
    assign _4913 = f_chg_now[3:3];
    assign _4916 = _4913 & _4915;
    assign _4926 = _4916 ? _2083 : _4924;
    assign _4910 = _412 == _1341;
    assign _4912 = _4910 ? _1200 : _603;
    assign _4909 = _412 == _1340;
    assign _4927 = _4909 ? _4926 : _4912;
    assign _373 = _4927;
    always @(posedge _390) begin
        if (_388)
            _603 <= _1200;
        else
            _603 <= _373;
    end
    assign _605 = _603 == _2375;
    assign _608 = _605 ? _603 : _607;
    assign _598 = _448[3:3];
    assign _599 = ~ _598;
    assign _597 = f_chg_now[3:3];
    assign _600 = _597 & _599;
    assign _610 = _600 ? _2083 : _608;
    assign _594 = f_changed_all[3:3];
    assign _595 = f_in_fetch & _594;
    assign _611 = _595 ? _610 : _1200;
    assign _897 = _878[3:3];
    assign _899 = _897 ? _611 : _1200;
    assign _903 = _899 < _902;
    assign _904 = _903 ? _902 : _899;
    assign _913 = _904 < _912;
    assign _914 = _913 ? _912 : _904;
    assign _582 = _578 + _2083;
    assign _4942 = _578 + _2083;
    assign _4938 = _578 == _2375;
    assign _4939 = ~ _4938;
    assign _4936 = _448[4:4];
    assign _4940 = _4936 & _4939;
    assign _4943 = _4940 ? _4942 : _578;
    assign _4933 = _448[4:4];
    assign _4934 = ~ _4933;
    assign _4932 = f_chg_now[4:4];
    assign _4935 = _4932 & _4934;
    assign _4945 = _4935 ? _2083 : _4943;
    assign _4929 = _412 == _1341;
    assign _4931 = _4929 ? _1200 : _578;
    assign _4928 = _412 == _1340;
    assign _4946 = _4928 ? _4945 : _4931;
    assign _374 = _4946;
    always @(posedge _390) begin
        if (_388)
            _578 <= _1200;
        else
            _578 <= _374;
    end
    assign _580 = _578 == _2375;
    assign _583 = _580 ? _578 : _582;
    assign _573 = _448[4:4];
    assign _574 = ~ _573;
    assign _572 = f_chg_now[4:4];
    assign _575 = _572 & _574;
    assign _585 = _575 ? _2083 : _583;
    assign _569 = f_changed_all[4:4];
    assign _570 = f_in_fetch & _569;
    assign _586 = _570 ? _585 : _1200;
    assign _890 = _878[4:4];
    assign _892 = _890 ? _586 : _1200;
    assign _561 = _557 + _2083;
    assign _4961 = _557 + _2083;
    assign _4957 = _557 == _2375;
    assign _4958 = ~ _4957;
    assign _4955 = _448[5:5];
    assign _4959 = _4955 & _4958;
    assign _4962 = _4959 ? _4961 : _557;
    assign _4952 = _448[5:5];
    assign _4953 = ~ _4952;
    assign _4951 = f_chg_now[5:5];
    assign _4954 = _4951 & _4953;
    assign _4964 = _4954 ? _2083 : _4962;
    assign _4948 = _412 == _1341;
    assign _4950 = _4948 ? _1200 : _557;
    assign _4947 = _412 == _1340;
    assign _4965 = _4947 ? _4964 : _4950;
    assign _375 = _4965;
    always @(posedge _390) begin
        if (_388)
            _557 <= _1200;
        else
            _557 <= _375;
    end
    assign _559 = _557 == _2375;
    assign _562 = _559 ? _557 : _561;
    assign _552 = _448[5:5];
    assign _553 = ~ _552;
    assign _551 = f_chg_now[5:5];
    assign _554 = _551 & _553;
    assign _564 = _554 ? _2083 : _562;
    assign _548 = f_changed_all[5:5];
    assign _549 = f_in_fetch & _548;
    assign _565 = _549 ? _564 : _1200;
    assign _887 = _878[5:5];
    assign _889 = _887 ? _565 : _1200;
    assign _893 = _889 < _892;
    assign _894 = _893 ? _892 : _889;
    assign _538 = _534 + _2083;
    assign _4980 = _534 + _2083;
    assign _4976 = _534 == _2375;
    assign _4977 = ~ _4976;
    assign _4974 = _448[6:6];
    assign _4978 = _4974 & _4977;
    assign _4981 = _4978 ? _4980 : _534;
    assign _4971 = _448[6:6];
    assign _4972 = ~ _4971;
    assign _4970 = f_chg_now[6:6];
    assign _4973 = _4970 & _4972;
    assign _4983 = _4973 ? _2083 : _4981;
    assign _4967 = _412 == _1341;
    assign _4969 = _4967 ? _1200 : _534;
    assign _4966 = _412 == _1340;
    assign _4984 = _4966 ? _4983 : _4969;
    assign _376 = _4984;
    always @(posedge _390) begin
        if (_388)
            _534 <= _1200;
        else
            _534 <= _376;
    end
    assign _536 = _534 == _2375;
    assign _539 = _536 ? _534 : _538;
    assign _529 = _448[6:6];
    assign _530 = ~ _529;
    assign _528 = f_chg_now[6:6];
    assign _531 = _528 & _530;
    assign _541 = _531 ? _2083 : _539;
    assign _525 = f_changed_all[6:6];
    assign _526 = f_in_fetch & _525;
    assign _542 = _526 ? _541 : _1200;
    assign _882 = _878[6:6];
    assign _884 = _882 ? _542 : _1200;
    assign _517 = _513 + _2083;
    assign _4999 = _513 + _2083;
    assign _4995 = _513 == _2375;
    assign _4996 = ~ _4995;
    assign _4993 = _448[7:7];
    assign _4997 = _4993 & _4996;
    assign _5000 = _4997 ? _4999 : _513;
    assign _4990 = _448[7:7];
    assign _4991 = ~ _4990;
    assign _4989 = f_chg_now[7:7];
    assign _4992 = _4989 & _4991;
    assign _5002 = _4992 ? _2083 : _5000;
    assign _4986 = _412 == _1341;
    assign _4988 = _4986 ? _1200 : _513;
    assign _4985 = _412 == _1340;
    assign _5003 = _4985 ? _5002 : _4988;
    assign _377 = _5003;
    always @(posedge _390) begin
        if (_388)
            _513 <= _1200;
        else
            _513 <= _377;
    end
    assign _515 = _513 == _2375;
    assign _518 = _515 ? _513 : _517;
    assign _508 = _448[7:7];
    assign _509 = ~ _508;
    assign _507 = f_chg_now[7:7];
    assign _510 = _507 & _509;
    assign _520 = _510 ? _2083 : _518;
    assign _504 = f_changed_all[7:7];
    assign _505 = f_in_fetch & _504;
    assign _521 = _505 ? _520 : _1200;
    assign _878 = _874[23:16];
    assign _879 = _878[7:7];
    assign _881 = _879 ? _521 : _1200;
    assign _885 = _881 < _884;
    assign _886 = _885 ? _884 : _881;
    assign _895 = _886 < _894;
    assign _896 = _895 ? _894 : _886;
    assign _915 = _896 < _914;
    assign _916 = _915 ? _914 : _896;
    assign _917 = { _1243,
                    _916 };
    assign _5006 = f_beat == _2083;
    assign _5007 = _5006 ? _382 : _426;
    assign _5004 = _412 == _1340;
    assign _5008 = _5004 ? _5007 : _426;
    assign _378 = _5008;
    always @(posedge _390) begin
        if (_388)
            _426 <= _416;
        else
            _426 <= _378;
    end
    assign _493 = f_beat == _2083;
    assign _494 = f_in_fetch & _493;
    assign _495 = _494 ? _382 : _426;
    assign _5011 = f_beat == _2070;
    assign _5012 = _5011 ? _382 : _423;
    assign _5009 = _412 == _1340;
    assign _5013 = _5009 ? _5012 : _423;
    assign _379 = _5013;
    always @(posedge _390) begin
        if (_388)
            _423 <= _416;
        else
            _423 <= _379;
    end
    assign _489 = f_beat == _2070;
    assign _490 = f_in_fetch & _489;
    assign _491 = _490 ? _382 : _423;
    assign _5016 = f_beat == _2381;
    assign _5017 = _5016 ? _382 : _420;
    assign _5014 = _412 == _1340;
    assign _5018 = _5014 ? _5017 : _420;
    assign _380 = _5018;
    always @(posedge _390) begin
        if (_388)
            _420 <= _416;
        else
            _420 <= _380;
    end
    assign _485 = f_beat == _2381;
    assign _486 = f_in_fetch & _485;
    assign _487 = _486 ? _382 : _420;
    assign _382 = ram_rec_rdata;
    assign _481 = f_beat == _2071;
    assign _482 = f_in_fetch & _481;
    assign _483 = _482 ? _382 : _417;
    assign _496 = { _483,
                    _487,
                    _491,
                    _495 };
    assign _874 = _496[287:176];
    assign _875 = _874[41:26];
    assign _876 = { gnd,
                    _875 };
    assign _918 = _876 + _917;
    always @(posedge _390) begin
        if (_388)
            _921 <= _1259;
        else
            _921 <= _918;
    end
    assign gnd = 1'b0;
    assign _873 = { gnd,
                    _870 };
    assign _922 = _873 < _921;
    assign _923 = ~ _922;
    assign _927 = _923 | _926;
    assign _936 = _927 & _935;
    assign _5046 = _469 + _5082;
    assign _5042 = _469 == _1189;
    assign _5043 = ~ _5042;
    assign _5044 = _5040 & _5043;
    assign _5047 = _5044 ? _5046 : _469;
    assign _5026 = _5025[2:2];
    assign _5027 = _2213 & _5026;
    assign _5049 = _5027 ? _1299 : _5047;
    assign _5051 = _2421 ? _1299 : _5049;
    assign _383 = _5051;
    always @(posedge _390) begin
        if (_388)
            _469 <= _1299;
        else
            _469 <= _383;
    end
    assign _5063 = _466 + _5082;
    assign _5059 = _466 == _1189;
    assign _5060 = ~ _5059;
    assign _5038 = 9'b111111111;
    assign _5039 = _5031 == _5038;
    assign _5036 = 6'b111111;
    assign _5035 = _5031[5:0];
    assign _5037 = _5035 == _5036;
    assign _5030 = 9'b000000000;
    assign _5052 = 9'b000000001;
    assign _5053 = _5031 + _5052;
    assign _5055 = _2421 ? _5030 : _5053;
    assign _384 = _5055;
    always @(posedge _390) begin
        if (_388)
            _5031 <= _5030;
        else
            _5031 <= _384;
    end
    assign _5032 = _5031[2:0];
    assign _5034 = _5032 == _2375;
    assign _5028 = _820[63:62];
    always @* begin
        case (_5028)
        0:
            _5040 <= vdd;
        1:
            _5040 <= _5034;
        2:
            _5040 <= _5037;
        default:
            _5040 <= _5039;
        endcase
    end
    assign _5061 = _5040 & _5060;
    assign _5064 = _5061 ? _5063 : _466;
    assign _5056 = _5025[1:1];
    assign _5057 = _2213 & _5056;
    assign _5066 = _5057 ? _1299 : _5064;
    assign _5068 = _2421 ? _1299 : _5066;
    assign _385 = _5068;
    always @(posedge _390) begin
        if (_388)
            _466 <= _1299;
        else
            _466 <= _385;
    end
    assign _869 = _825[25:24];
    always @* begin
        case (_869)
        0:
            _870 <= _463;
        1:
            _870 <= _466;
        2:
            _870 <= _469;
        default:
            _870 <= _469;
        endcase
    end
    assign _872 = _870 == _1189;
    assign _940 = _872 ? _939 : _936;
    always @(posedge _390) begin
        if (_388)
            _451 <= _1349;
        else
            _451 <= _435;
    end
    assign f_chg_now = _435 ^ _451;
    assign _5070 = _412 == _1341;
    assign _5072 = _5070 ? _1349 : _448;
    assign _5069 = _412 == _1340;
    assign _5073 = _5069 ? f_changed_all : _5072;
    assign _5075 = _2421 ? _1349 : _5073;
    assign _386 = _5075;
    always @(posedge _390) begin
        if (_388)
            _448 <= _1349;
        else
            _448 <= _386;
    end
    assign f_changed_all = _448 | f_chg_now;
    assign _863 = f_changed_all & f_chgmask1;
    assign _865 = _863 == _1349;
    assign _866 = ~ _865;
    assign f_chgmask1 = _825[23:16];
    assign _862 = f_chgmask1 == _1349;
    assign _867 = _862 | _866;
    assign _856 = _825[7:0];
    assign _854 = _825[15:8];
    assign vdd = 1'b1;
    assign _388 = clear;
    assign _390 = clock;
    assign _392 = pins_in;
    always @(posedge _390) begin
        if (_388)
            _432 <= _1349;
        else
            _432 <= _392;
    end
    always @(posedge _390) begin
        if (_388)
            _435 <= _1349;
        else
            _435 <= _432;
    end
    assign _855 = _435 ^ _854;
    assign _857 = _855 & _856;
    assign _859 = _857 == _1349;
    assign _825 = _427[287:176];
    assign f_valid1 = _825[111:111];
    assign _860 = f_valid1 & _859;
    assign _868 = _860 & _867;
    assign _941 = _868 & _940;
    assign _946 = _941 & _945;
    assign _985 = _946 & _984;
    assign _986 = f_in_eval & _985;
    assign _990 = _986 & _989;
    assign f_fire1 = _990 & _852;
    assign _1134 = f_fire1 ? _1340 : _1132;
    assign f_winner = f_fire0 ? _3119 : _1134;
    always @* begin
        case (f_winner)
        0:
            _5023 <= _5019;
        1:
            _5023 <= _5020;
        2:
            _5023 <= _5021;
        default:
            _5023 <= _5022;
        endcase
    end
    assign _5025 = _2212 ? _5024 : _5023;
    assign _5076 = _5025[0:0];
    assign _2211 = f_beat == _2071;
    assign f_in_fetch = _412 == _1340;
    assign _2212 = f_in_fetch & _2211;
    assign _2213 = _2212 | _1316;
    assign _5077 = _2213 & _5076;
    assign _5086 = _5077 ? _1299 : _5084;
    assign _5088 = _2421 ? _1299 : _5086;
    assign _393 = _5088;
    always @(posedge _390) begin
        if (_388)
            _463 <= _1299;
        else
            _463 <= _393;
    end
    assign _2475 = _820[33:32];
    always @* begin
        case (_2475)
        0:
            _2476 <= _463;
        1:
            _2476 <= _466;
        2:
            _2476 <= _469;
        default:
            _2476 <= _469;
        endcase
    end
    assign _2474 = _820[49:34];
    assign _2477 = _2474 < _2476;
    assign _820 = _427[63:0];
    assign _2472 = _820[31:31];
    assign _2470 = ~ _1316;
    assign _2471 = f_in_eval & _2470;
    assign _2473 = _2471 & _2472;
    assign _2478 = _2473 & _2477;
    assign _2483 = _2478 & _2482;
    assign _2491 = _2483 | f_unexp_now;
    assign f_viol_now = _2491 | f_amb_now;
    assign _5094 = f_viol_now ? _5093 : f_beat;
    assign _5097 = _1316 ? _5096 : _5094;
    assign _5090 = _412 == _1341;
    assign _5098 = _5090 ? _5097 : f_beat;
    assign _5089 = _412 == _1340;
    assign _5101 = _5089 ? _5100 : _5098;
    assign _5103 = _2421 ? _1200 : _5101;
    assign _394 = _5103;
    always @(posedge _390) begin
        if (_388)
            f_beat <= _1200;
        else
            f_beat <= _394;
    end
    assign _5106 = f_beat == _2071;
    assign _5107 = _5106 ? _382 : _417;
    assign _5104 = _412 == _1340;
    assign _5108 = _5104 ? _5107 : _417;
    assign _395 = _5108;
    always @(posedge _390) begin
        if (_388)
            _417 <= _416;
        else
            _417 <= _395;
    end
    assign _427 = { _417,
                    _420,
                    _423,
                    _426 };
    assign _428 = _427[175:64];
    assign f_valid0 = _428[111:111];
    assign _442 = f_valid0 & _441;
    assign _459 = _442 & _458;
    assign _708 = _459 & _707;
    assign _765 = _708 & _764;
    assign _809 = _765 & _808;
    assign f_in_eval = _412 == _1341;
    assign _810 = f_in_eval & _809;
    assign _819 = _810 & _818;
    assign f_fire0 = _819 & _852;
    assign _1220 = f_fire0 | f_fire1;
    assign _1221 = _1220 | f_fire2;
    assign _1316 = _1221 | f_fire3;
    assign _5127 = _1316 ? _5126 : _5124;
    assign _5112 = _412 == _2495;
    assign _5114 = _5112 ? _3119 : _412;
    assign _5110 = _412 == _1341;
    assign _5128 = _5110 ? _5127 : _5114;
    assign _5109 = _412 == _1340;
    assign _5131 = _5109 ? _5130 : _5128;
    assign _397 = host_stop;
    assign _5133 = _397 ? _3119 : _5131;
    assign _5135 = _2421 ? _1340 : _5133;
    assign _398 = _5135;
    always @(posedge _390) begin
        if (_388)
            _412 <= _3119;
        else
            _412 <= _398;
    end
    assign _1374 = _412 == _3119;
    assign _400 = host_verify;
    assign _3276 = _400 & _1374;
    assign _3278 = _3276 & _3277;
    assign _5137 = _3278 ? _2332 : f_sweeping;
    assign _5147 = f_sweeping ? _5146 : _5137;
    assign _401 = _5147;
    always @(posedge _390) begin
        if (_388)
            f_sweeping <= _1192;
        else
            f_sweeping <= _401;
    end
    assign _5160 = f_sweeping ? _5159 : _5153;
    assign _402 = _5160;
    always @(posedge _390) begin
        if (_388)
            f_image_valid <= _1192;
        else
            f_image_valid <= _402;
    end
    assign _404 = host_start;
    assign _2420 = _404 & f_image_valid;
    assign _2421 = _2420 & _2360;
    assign _5184 = _2421 ? _1349 : _5182;
    assign _405 = _5184;
    always @(posedge _390) begin
        if (_388)
            f_pout <= _1349;
        else
            f_pout <= _405;
    end
    assign _3201 = f_pout[7:7];
    assign _407 = host_pin_src;
    assign _3197 = _407[23:21];
    always @* begin
        case (_3197)
        0:
            _3208 <= _3201;
        1:
            _3208 <= f_lane0_out;
        2:
            _3208 <= _3202;
        3:
            _3208 <= _3203;
        4:
            _3208 <= _3205;
        5:
            _3208 <= f_lane1_out;
        6:
            _3208 <= _3206;
        default:
            _3208 <= _3207;
        endcase
    end
    assign _3272 = { _3208,
                     _3217,
                     _3226,
                     _3235,
                     _3244,
                     _3253,
                     _3262,
                     _3271 };
    assign _5186 = _3272 & _5185;
    assign pins_out = _5186;
    assign pins_oe = _3275;
    assign st_running = _3132;
    assign st_in_entry = f_in_fetch;
    assign st_cur_loc = _1324;
    assign st_accepting = _3131;
    assign st_taken = _3129;
    assign st_taken_edge = _3126;
    assign st_viol = _3123;
    assign st_viol_kind = _3120;
    assign st_timestamp = ts_reg;
    assign st_tx_full = _2140;
    assign st_tx_empty = _724;
    assign st_rx_data = _3115;
    assign st_rx_empty = _2906;
    assign st_vlog_data = _2904;
    assign st_vlog_empty = _2519;
    assign st_cov_rdata = _2527;
    assign st_irq = _2523;
    assign st_halted_viol = _2456;
    assign st_rx_overflow = _2449;
    assign st_vlog_overflow = _2431;
    assign st_cov_overrun = _2424;
    assign st_host_err = _2394;
    assign st_host_err_cause = _2399;
    assign st_lane_active = _2339;
    assign st_image_valid = f_image_valid;
    assign st_verify_busy = f_sweeping;
    assign st_tx_collision = _2331;
    assign st_drops = _2281;
    assign st_lane_status = _2135;
    assign st_pkt_busy = _64;
    assign st_pkt_rdata = _2025;
    assign st_pkt_cnt = _2017;
    assign st_spec_locs = _1437;
    assign ram_rec_addr = _2016;
    assign ram_rec_re = _2002;
    assign ram_rec_we = _1994;
    assign ram_rec_wdata = _1993;
    assign ram_rec_be = _1573;
    assign ram_cov_addr = _1393;
    assign ram_cov_re = _1388;
    assign ram_cov_we = _1385;
    assign ram_cov_wdata = _1372;

endmodule
