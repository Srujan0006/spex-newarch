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
    host_spec_locs_we,
    host_pkt0_start,
    host_pkt0_len,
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
    input host_spec_locs_we;
    input [11:0] host_pkt0_start;
    input [11:0] host_pkt0_len;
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
    wire _2407;
    wire _1981;
    wire _1979;
    wire _1980;
    wire _1982;
    wire _2409;
    wire _63;
    reg _1510;
    wire _2410;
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
    wire _2412;
    wire _75;
    wire _2414;
    wire _76;
    reg _2394;
    wire [7:0] _78;
    reg [7:0] _1328;
    wire [7:0] _1325;
    wire _2266;
    wire _2267;
    wire _2415;
    wire _2416;
    wire _79;
    reg _1320;
    wire _81;
    wire _1317;
    wire _2265;
    wire _2268;
    wire _2423;
    wire _2425;
    wire _82;
    reg _2421;
    wire _2252;
    wire _2430;
    wire _2432;
    wire _84;
    reg _2428;
    wire _2433;
    wire f_pkt_drop1;
    wire _86;
    wire _2435;
    wire f_pkt_drop0;
    wire _87;
    wire _2442;
    wire _2440;
    wire _2234;
    wire _2227;
    wire _2235;
    wire _2178;
    wire _2174;
    wire _2179;
    wire _2437;
    wire _88;
    wire _2438;
    wire _2439;
    wire _2441;
    wire _2443;
    wire _2448;
    wire _2450;
    wire _89;
    reg _2446;
    wire _2454;
    wire _2455;
    wire _2460;
    wire _93;
    wire _2462;
    wire _2464;
    wire _94;
    reg _2458;
    wire _2493;
    wire _2495;
    wire _2491;
    wire _2497;
    wire _2498;
    wire _2499;
    wire _2466;
    wire _2500;
    wire _2502;
    wire _95;
    reg _2453;
    wire _2517;
    wire [4:0] _97;
    wire [5:0] _2510;
    wire _2511;
    wire _2512;
    wire _99;
    wire _2513;
    wire [4:0] _2505;
    wire [4:0] _2503;
    wire [4:0] _101;
    wire _2504;
    wire [4:0] _2506;
    wire [5:0] _2507;
    wire _2508;
    wire _2509;
    wire _2514;
    wire _2518;
    wire _2519;
    wire _2520;
    wire [31:0] _104;
    wire [31:0] _2523;
    wire _2521;
    wire _2522;
    wire [31:0] _2524;
    wire _2898;
    wire _2899;
    wire [47:0] _2896;
    reg [47:0] _2900;
    wire _2892;
    wire _2893;
    reg [47:0] _2894;
    wire _2886;
    wire _2887;
    reg [47:0] _2888;
    wire _2880;
    wire _2881;
    reg [47:0] _2882;
    wire _2874;
    wire _2875;
    reg [47:0] _2876;
    wire _2868;
    wire _2869;
    reg [47:0] _2870;
    wire _2862;
    wire _2863;
    reg [47:0] _2864;
    wire [2:0] _2531;
    wire [2:0] _2532;
    wire [2:0] _107;
    reg [2:0] _2529;
    wire _2856;
    wire _2857;
    wire [2:0] _2823;
    wire [28:0] _2540;
    wire [28:0] _2539;
    wire [28:0] _2542;
    wire [28:0] _2543;
    wire [2:0] _2536;
    wire _2538;
    wire [28:0] _2544;
    wire [28:0] _108;
    reg [28:0] ts_hi_m1;
    wire [28:0] _2821;
    wire [2:0] _2562;
    wire _2558;
    wire _2559;
    wire _2556;
    wire _2560;
    wire [2:0] _2563;
    wire _2553;
    wire _2554;
    wire _2551;
    wire _2550;
    wire _2552;
    wire _2555;
    wire [2:0] _2565;
    wire _2546;
    wire [2:0] _2566;
    wire [2:0] _109;
    reg [2:0] _2549;
    wire _2812;
    wire [2:0] _2814;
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
    wire [2:0] _110;
    reg [2:0] _2570;
    wire _2809;
    wire [2:0] _2811;
    wire [2:0] _2815;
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
    wire [2:0] _111;
    reg [2:0] _2591;
    wire _2805;
    wire [2:0] _2807;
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
    wire [2:0] _112;
    reg [2:0] _2612;
    wire _2802;
    wire [2:0] _2804;
    wire [2:0] _2808;
    wire [2:0] _2816;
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
    wire [2:0] _113;
    reg [2:0] _2633;
    wire _2797;
    wire [2:0] _2799;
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
    wire [2:0] _114;
    reg [2:0] _2654;
    wire _2794;
    wire [2:0] _2796;
    wire [2:0] _2800;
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
    wire [2:0] _115;
    reg [2:0] _2675;
    wire _2790;
    wire [2:0] _2792;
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
    wire [2:0] _116;
    reg [2:0] _2696;
    wire _2787;
    wire [2:0] _2789;
    wire [2:0] _2793;
    wire [2:0] _2801;
    wire [2:0] _2817;
    wire _2782;
    wire _2781;
    wire _2783;
    wire _2779;
    wire _2778;
    wire _2780;
    wire _2784;
    wire _2775;
    wire _2774;
    wire _2776;
    wire _2772;
    wire _2771;
    wire _2773;
    wire _2777;
    wire _2785;
    wire [2:0] _2818;
    wire _2760;
    wire _2759;
    wire _2761;
    wire [2:0] _2763;
    wire _2755;
    wire _2754;
    wire _2756;
    wire [2:0] _2758;
    wire _2764;
    wire [2:0] _2765;
    wire _2748;
    wire _2747;
    wire _2749;
    wire [2:0] _2751;
    wire _2743;
    wire _2742;
    wire _2744;
    wire [2:0] _2746;
    wire _2752;
    wire [2:0] _2753;
    wire _2766;
    wire [2:0] _2767;
    wire _2734;
    wire _2733;
    wire _2735;
    wire [2:0] _2737;
    wire _2729;
    wire _2728;
    wire _2730;
    wire [2:0] _2732;
    wire _2738;
    wire [2:0] _2739;
    wire _2722;
    wire _2721;
    wire _2723;
    wire [2:0] _2725;
    wire _2717;
    wire _2716;
    wire _2718;
    wire [2:0] _2720;
    wire _2726;
    wire [2:0] _2727;
    wire _2740;
    wire [2:0] _2741;
    wire _2768;
    wire [2:0] _2769;
    wire [2:0] _2770;
    wire [2:0] _2819;
    wire [2:0] _2714;
    wire _2820;
    wire [28:0] _2822;
    wire [31:0] _2824;
    wire [47:0] _2828;
    reg [47:0] _2831;
    wire [47:0] _117;
    reg [47:0] _2858;
    wire [2:0] _2851;
    wire [3:0] _2840;
    wire [3:0] _2841;
    wire [3:0] _2839;
    wire [3:0] _2842;
    wire [3:0] _2250;
    wire _2251;
    wire _2525;
    reg _2834;
    wire _118;
    wire _2526;
    wire _2837;
    wire [3:0] _2843;
    reg [3:0] _2846;
    wire [3:0] _119;
    wire _2516;
    wire _2835;
    wire _121;
    wire _2836;
    wire [2:0] _2852;
    wire [2:0] _122;
    reg [2:0] _2849;
    reg [47:0] _2901;
    wire [4:0] _3108;
    wire _3109;
    wire _3110;
    reg [7:0] _3111;
    wire [4:0] _3102;
    wire _3103;
    wire _3104;
    reg [7:0] _3105;
    wire [4:0] _3096;
    wire _3097;
    wire _3098;
    reg [7:0] _3099;
    wire [4:0] _3090;
    wire _3091;
    wire _3092;
    reg [7:0] _3093;
    wire [4:0] _3084;
    wire _3085;
    wire _3086;
    reg [7:0] _3087;
    wire [4:0] _3078;
    wire _3079;
    wire _3080;
    reg [7:0] _3081;
    wire [4:0] _3072;
    wire _3073;
    wire _3074;
    reg [7:0] _3075;
    wire [4:0] _3066;
    wire _3067;
    wire _3068;
    reg [7:0] _3069;
    wire [4:0] _3060;
    wire _3061;
    wire _3062;
    reg [7:0] _3063;
    wire [4:0] _3054;
    wire _3055;
    wire _3056;
    reg [7:0] _3057;
    wire [4:0] _3048;
    wire _3049;
    wire _3050;
    reg [7:0] _3051;
    wire [4:0] _3042;
    wire _3043;
    wire _3044;
    reg [7:0] _3045;
    wire [4:0] _3036;
    wire _3037;
    wire _3038;
    reg [7:0] _3039;
    wire [4:0] _3030;
    wire _3031;
    wire _3032;
    reg [7:0] _3033;
    wire [4:0] _3024;
    wire _3025;
    wire _3026;
    reg [7:0] _3027;
    wire [4:0] _3018;
    wire _3019;
    wire _3020;
    reg [7:0] _3021;
    wire [4:0] _3012;
    wire _3013;
    wire _3014;
    reg [7:0] _3015;
    wire [4:0] _3006;
    wire _3007;
    wire _3008;
    reg [7:0] _3009;
    wire [4:0] _3000;
    wire _3001;
    wire _3002;
    reg [7:0] _3003;
    wire [4:0] _2994;
    wire _2995;
    wire _2996;
    reg [7:0] _2997;
    wire [4:0] _2988;
    wire _2989;
    wire _2990;
    reg [7:0] _2991;
    wire [4:0] _2982;
    wire _2983;
    wire _2984;
    reg [7:0] _2985;
    wire [4:0] _2976;
    wire _2977;
    wire _2978;
    reg [7:0] _2979;
    wire [4:0] _2970;
    wire _2971;
    wire _2972;
    reg [7:0] _2973;
    wire [4:0] _2964;
    wire _2965;
    wire _2966;
    reg [7:0] _2967;
    wire [4:0] _2958;
    wire _2959;
    wire _2960;
    reg [7:0] _2961;
    wire [4:0] _2952;
    wire _2953;
    wire _2954;
    reg [7:0] _2955;
    wire [4:0] _2946;
    wire _2947;
    wire _2948;
    reg [7:0] _2949;
    wire [4:0] _2940;
    wire _2941;
    wire _2942;
    reg [7:0] _2943;
    wire [4:0] _2934;
    wire _2935;
    wire _2936;
    reg [7:0] _2937;
    wire _2929;
    wire _2930;
    reg [7:0] _2931;
    wire [4:0] _2910;
    wire [4:0] _2911;
    wire [4:0] _125;
    reg [4:0] _2908;
    wire _2923;
    wire _2924;
    reg [7:0] _2925;
    wire [4:0] _2918;
    wire [4:0] _2919;
    wire [4:0] _126;
    reg [4:0] _2916;
    reg [7:0] _3112;
    wire [31:0] _3113;
    wire [31:0] _3114;
    wire [31:0] _130;
    reg [31:0] ts_reg;
    wire [1:0] _3116;
    wire [1:0] _2825;
    wire [1:0] _2827;
    reg [1:0] _3117;
    reg _3120;
    reg [1:0] _3123;
    reg _3126;
    wire _3127;
    wire _3128;
    wire _3129;
    wire [7:0] _3270;
    wire [7:0] _3271;
    wire [7:0] _3151;
    wire [7:0] _3149;
    wire [7:0] _3148;
    wire [7:0] _3147;
    wire [7:0] _3146;
    reg [7:0] _3150;
    wire [7:0] _3152;
    wire [7:0] _3153;
    wire [7:0] _3144;
    wire [7:0] _3145;
    wire [7:0] _3154;
    wire [7:0] _3188;
    wire [7:0] _3189;
    wire [7:0] _3191;
    wire [7:0] _3193;
    wire [7:0] _140;
    reg [7:0] f_poe;
    wire [7:0] _3272;
    wire [7:0] _143;
    wire [7:0] _5179;
    wire _3267;
    wire _3266;
    wire _3264;
    wire _3265;
    wire _3263;
    wire _3262;
    wire _3261;
    wire [2:0] _3260;
    reg _3268;
    wire _3258;
    wire _3257;
    wire _3255;
    wire _3256;
    wire _3254;
    wire _3253;
    wire _3252;
    wire [2:0] _3251;
    reg _3259;
    wire _3249;
    wire _3248;
    wire _3246;
    wire _3247;
    wire _3245;
    wire _3244;
    wire _3243;
    wire [2:0] _3242;
    reg _3250;
    wire _3240;
    wire _3239;
    wire _3237;
    wire _3238;
    wire _3236;
    wire _3235;
    wire _3234;
    wire [2:0] _3233;
    reg _3241;
    wire _3231;
    wire _3230;
    wire _3228;
    wire _3229;
    wire _3227;
    wire _3226;
    wire _3225;
    wire [2:0] _3224;
    reg _3232;
    wire _3222;
    wire _3221;
    wire _3219;
    wire _3220;
    wire _3218;
    wire _3217;
    wire _3216;
    wire [2:0] _3215;
    reg _3223;
    wire _3213;
    wire _3212;
    wire _3210;
    wire _3211;
    wire _3209;
    wire _3208;
    wire _3207;
    wire [2:0] _3206;
    reg _3214;
    wire _3204;
    wire _3203;
    wire _3201;
    wire _3202;
    wire _3200;
    wire _3199;
    wire [2:0] _5171;
    wire _5168;
    wire [1:0] _5169;
    wire [3:0] _5170;
    wire [6:0] _5172;
    wire [7:0] _5173;
    wire [7:0] _5174;
    wire _3185;
    wire _3184;
    wire _3183;
    wire _3181;
    wire _3182;
    wire _3179;
    wire _3180;
    wire _3176;
    wire _3177;
    wire _3178;
    wire _3173;
    wire _3174;
    wire _3175;
    wire _3170;
    wire _3169;
    wire _3171;
    wire _3168;
    wire _3172;
    wire [7:0] _3186;
    wire _3155;
    wire _3161;
    wire [7:0] _3187;
    wire [7:0] _5166;
    wire [7:0] _5162;
    wire [7:0] _5160;
    wire [7:0] _5159;
    wire [7:0] _5158;
    wire [7:0] _5157;
    reg [7:0] _5161;
    wire [7:0] _5163;
    wire [7:0] _5164;
    wire [7:0] _3142;
    wire [7:0] _3140;
    wire [7:0] _3139;
    wire [7:0] _3138;
    wire [7:0] _3137;
    reg [7:0] _3141;
    wire [7:0] _3143;
    wire [7:0] _5155;
    wire [7:0] _5156;
    wire [7:0] _5165;
    wire [7:0] _5167;
    wire [7:0] _5175;
    wire _3131;
    wire _3132;
    wire _3133;
    wire [7:0] _5176;
    wire [6:0] _2358;
    wire _2359;
    wire [6:0] _2356;
    wire _2357;
    wire _2360;
    wire [31:0] _145;
    wire [31:0] _5148;
    wire [31:0] _3384;
    wire [30:0] _3382;
    wire [31:0] _3383;
    wire [31:0] _3385;
    wire [30:0] _3379;
    wire [31:0] _3380;
    wire [30:0] _3372;
    wire [31:0] _3373;
    wire [31:0] _3375;
    wire [30:0] _3369;
    wire [31:0] _3370;
    wire [30:0] _3362;
    wire [31:0] _3363;
    wire [31:0] _3365;
    wire [30:0] _3359;
    wire [31:0] _3360;
    wire [30:0] _3352;
    wire [31:0] _3353;
    wire [31:0] _3355;
    wire [30:0] _3349;
    wire [31:0] _3350;
    wire [30:0] _3342;
    wire [31:0] _3343;
    wire [31:0] _3345;
    wire [30:0] _3339;
    wire [31:0] _3340;
    wire [30:0] _3332;
    wire [31:0] _3333;
    wire [31:0] _3335;
    wire [30:0] _3329;
    wire [31:0] _3330;
    wire [30:0] _3322;
    wire [31:0] _3323;
    wire [31:0] _3325;
    wire [30:0] _3319;
    wire [31:0] _3320;
    wire [30:0] _3312;
    wire [31:0] _3313;
    wire [31:0] _3315;
    wire [30:0] _3309;
    wire [31:0] _3310;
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
    wire [7:0] _3290;
    wire [7:0] _3289;
    wire [7:0] _3288;
    wire [12:0] _3285;
    wire [12:0] _3286;
    wire [3:0] _3287;
    reg [7:0] _3304;
    wire [23:0] _3284;
    wire [31:0] _3305;
    wire _3282;
    wire _3283;
    wire [31:0] _3387;
    wire [31:0] _3280;
    wire [31:0] _3388;
    wire [31:0] _146;
    reg [31:0] _3278;
    wire [31:0] _3306;
    wire _3307;
    wire [31:0] _3316;
    wire _3317;
    wire [31:0] _3326;
    wire _3327;
    wire [31:0] _3336;
    wire _3337;
    wire [31:0] _3346;
    wire _3347;
    wire [31:0] _3356;
    wire _3357;
    wire [31:0] _3366;
    wire _3367;
    wire [31:0] _3376;
    wire _3377;
    wire [31:0] _3386;
    wire [31:0] _5149;
    wire f_sw_match;
    wire _5151;
    wire _5153;
    wire _5142;
    wire _5143;
    wire _5145;
    wire _5147;
    wire [12:0] _3392;
    wire [12:0] _3390;
    wire [12:0] _3393;
    wire [12:0] _147;
    reg [12:0] f_sw_cnt;
    wire f_sw_last;
    wire _5138;
    wire _149;
    wire _5132;
    wire _5133;
    wire _5134;
    wire _5135;
    wire _5140;
    wire _3274;
    wire [1:0] _5124;
    wire [1:0] _5120;
    wire [1:0] _2492;
    wire _5111;
    wire [1:0] _5113;
    wire _5110;
    wire [1:0] _5115;
    wire _5109;
    wire [1:0] _5117;
    wire [1:0] _5118;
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
    wire [2:0] _5094;
    wire [5:0] _1323;
    wire [5:0] _151;
    wire [5:0] _3410;
    wire [5:0] _153;
    wire [5:0] _3397;
    wire [5:0] _154;
    reg [5:0] _3396;
    wire _3400;
    wire [5:0] _3401;
    wire [5:0] _3402;
    wire [5:0] _3411;
    wire _3398;
    wire [5:0] _3412;
    wire [5:0] _3413;
    wire [5:0] _155;
    reg [5:0] _1324;
    wire [5:0] _3406;
    wire [5:0] _3405;
    wire [5:0] _3404;
    wire [5:0] _3403;
    reg [5:0] _3407;
    wire _3408;
    wire _3409;
    wire [2:0] _5090;
    wire _5085;
    wire [2:0] _5087;
    wire [7:0] _2483;
    wire _2485;
    wire _2486;
    wire _2481;
    wire _2482;
    wire f_unexp_now;
    wire _3417;
    wire _3418;
    wire _3420;
    wire _3421;
    wire _3416;
    wire _3414;
    wire _3422;
    wire _156;
    reg _2478;
    wire _2479;
    wire [15:0] _5076;
    wire [15:0] _5077;
    wire _5073;
    wire _5074;
    wire _5075;
    wire [15:0] _5078;
    wire [2:0] _5018;
    wire [2:0] _5016;
    wire [2:0] _5015;
    wire [2:0] _5014;
    wire [2:0] _5013;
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
    wire [7:0] _3427;
    wire [7:0] _3428;
    wire _3424;
    wire [7:0] _3426;
    wire _3423;
    wire [7:0] _3429;
    wire [7:0] _3431;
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
    wire [1:0] _3432;
    wire [1:0] _160;
    reg [1:0] _768;
    wire _770;
    wire _947;
    wire _984;
    wire _944;
    wire _3436;
    wire _3434;
    wire _3437;
    wire _3439;
    wire _3441;
    wire _161;
    reg _761;
    wire [15:0] _3448;
    wire [15:0] _3449;
    wire _3451;
    wire _3442;
    wire _3452;
    wire _3454;
    wire _3455;
    wire _3456;
    wire _3457;
    wire _3459;
    wire _3461;
    wire _162;
    reg _758;
    wire [15:0] _164;
    wire [15:0] _166;
    wire [15:0] _3499;
    wire [15:0] _3500;
    wire [15:0] _3501;
    wire _3503;
    wire _3474;
    wire _3475;
    wire _3477;
    wire _3478;
    wire _3479;
    wire _3480;
    wire _3482;
    wire _167;
    reg g_crc_bad;
    wire _3476;
    wire _3493;
    wire [5:0] _3491;
    wire _3492;
    wire _3494;
    wire _3495;
    wire _3496;
    wire _3497;
    wire _3498;
    wire _3486;
    wire _3484;
    wire _3483;
    wire _3485;
    wire _3487;
    wire _168;
    reg g_resid_chk;
    wire _3504;
    wire _3506;
    wire _3508;
    wire _169;
    reg _755;
    wire _3512;
    wire _3510;
    wire _3513;
    wire _3515;
    wire _3517;
    wire _170;
    reg _747;
    wire [15:0] _3524;
    wire [15:0] _3525;
    wire _3527;
    wire _3518;
    wire _3528;
    wire _3530;
    wire _3531;
    wire _3532;
    wire _3533;
    wire _3535;
    wire _3537;
    wire _171;
    reg _744;
    wire [15:0] _173;
    wire [15:0] _175;
    wire [15:0] _3575;
    wire [15:0] _3576;
    wire [15:0] _3577;
    wire _3579;
    wire _3550;
    wire _3551;
    wire _3553;
    wire _3554;
    wire _3555;
    wire _3556;
    wire _3558;
    wire _176;
    reg g_crc_bad_0;
    wire _3552;
    wire _3569;
    wire _3568;
    wire _3570;
    wire _3571;
    wire _3572;
    wire _3573;
    wire _3574;
    wire _3562;
    wire _3560;
    wire _3559;
    wire _3561;
    wire _3563;
    wire _177;
    reg g_resid_chk_0;
    wire _3580;
    wire _3582;
    wire _3584;
    wire _178;
    reg _741;
    wire [7:0] _180;
    wire [6:0] _732;
    wire [6:0] _731;
    wire _733;
    wire [15:0] _728;
    wire _3589;
    wire _3588;
    wire _3590;
    wire _3587;
    wire _3591;
    wire _3586;
    wire _3592;
    wire [14:0] _3585;
    wire [15:0] _3593;
    wire [15:0] _181;
    reg [15:0] _729;
    wire _730;
    wire [5:0] _725;
    wire [5:0] _3606;
    wire [5:0] _3604;
    wire [5:0] _3607;
    wire _2903;
    wire _2912;
    wire _183;
    wire _2913;
    wire _2904;
    wire _3600;
    wire _3596;
    wire _3594;
    wire _3595;
    wire _3597;
    wire _3601;
    wire f_rx_push;
    wire _2905;
    wire _3602;
    wire [5:0] _3608;
    reg [5:0] _3611;
    wire [5:0] _185;
    wire _726;
    wire _722;
    wire [6:0] _4829;
    wire [7:0] _4830;
    wire _4827;
    wire _4826;
    wire _4825;
    wire _4824;
    wire _4823;
    wire _4822;
    wire _4821;
    wire _4820;
    wire [7:0] _4828;
    wire [5:0] _4812;
    wire [5:0] _4810;
    wire [5:0] _4813;
    wire _2140;
    wire _3626;
    wire _3623;
    wire _187;
    wire _3624;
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
    wire _4799;
    wire _4800;
    wire _4801;
    wire [1:0] _4804;
    wire _4792;
    wire _4793;
    wire _4794;
    wire _4795;
    wire [1:0] _4797;
    wire [2:0] _4778;
    wire [2:0] _4775;
    wire _4771;
    wire _4769;
    wire _4770;
    wire _4772;
    wire [2:0] _4776;
    wire _4767;
    wire [2:0] _4779;
    wire _4780;
    wire [2:0] _4761;
    wire _4757;
    wire _4755;
    wire _4756;
    wire _4758;
    wire [2:0] _4762;
    wire _4753;
    wire [2:0] _4764;
    wire _4765;
    wire _4781;
    wire _4782;
    wire _4783;
    wire _4749;
    wire _4747;
    wire _4750;
    wire [15:0] _4742;
    wire _4743;
    wire _4740;
    wire _4744;
    wire _4738;
    wire _4739;
    wire _4745;
    wire _4751;
    wire _4784;
    wire [1:0] _4786;
    wire [1:0] _4788;
    wire [1:0] _4734;
    wire _4728;
    wire [1:0] _4730;
    wire [1:0] _4732;
    wire [1:0] _4735;
    wire _3847;
    wire _3848;
    wire _188;
    reg _3614;
    wire _3860;
    wire _3858;
    wire _3859;
    reg _3861;
    wire _3862;
    wire _3863;
    wire _3855;
    wire _3852;
    wire _3849;
    wire _3850;
    wire _3853;
    wire _3854;
    wire _3856;
    wire _3864;
    wire _3866;
    wire _3868;
    wire _3870;
    wire _3872;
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
    wire _4712;
    wire _4713;
    wire [15:0] _4714;
    wire [15:0] _4716;
    wire [15:0] _4718;
    wire _3903;
    wire [16:0] _3899;
    wire _3900;
    wire [16:0] _3893;
    reg [16:0] _3896;
    wire [16:0] _3888;
    wire [16:0] _3887;
    wire [16:0] _3889;
    reg [16:0] _3892;
    wire [7:0] _191;
    wire [8:0] _3907;
    wire [7:0] _3909;
    wire [7:0] _3910;
    wire [7:0] _3911;
    wire [7:0] _3913;
    wire [7:0] _192;
    reg [7:0] _3881;
    wire [8:0] _3906;
    wire [8:0] _3908;
    wire _3914;
    wire _3915;
    wire _3916;
    wire _3918;
    wire _193;
    reg _3886;
    wire [16:0] _3897;
    wire [16:0] _3883;
    wire _3898;
    wire _3901;
    wire _3904;
    wire _3882;
    wire _3905;
    wire [15:0] _4720;
    wire _3877;
    wire _4710;
    wire _4703;
    wire _2305;
    wire _2298;
    wire [2:0] _195;
    wire [2:0] _4692;
    wire [2:0] _4693;
    wire [2:0] _4688;
    wire _4684;
    wire _4682;
    wire _4683;
    wire _4685;
    wire [2:0] _4689;
    wire _4680;
    wire [2:0] _4694;
    wire [2:0] _4695;
    wire [2:0] _4674;
    wire [2:0] _4675;
    wire [2:0] _4670;
    wire _4666;
    wire _4664;
    wire _4665;
    wire _4667;
    wire [2:0] _4671;
    wire _4662;
    wire [2:0] _4676;
    wire [7:0] _3934;
    wire [7:0] _3935;
    wire [7:0] _196;
    reg [7:0] g_lim;
    wire [15:0] _1685;
    wire [15:0] _198;
    wire [14:0] _3522;
    wire [15:0] _3523;
    wire [15:0] _3936;
    wire [15:0] _3937;
    wire [15:0] _3938;
    wire [15:0] _3940;
    wire [15:0] _199;
    reg [15:0] g_sr;
    wire [3:0] _3926;
    wire [3:0] _201;
    wire _3927;
    wire [3:0] _3928;
    wire [7:0] _3930;
    wire [5:0] _203;
    wire [7:0] _3924;
    wire [7:0] _3931;
    wire [15:0] _3932;
    wire _3933;
    wire _3961;
    wire [5:0] _3947;
    wire _3948;
    wire [9:0] _3943;
    wire _3945;
    wire _3941;
    wire _205;
    wire _3942;
    wire _3946;
    wire _3949;
    wire _3951;
    wire _3952;
    wire _3953;
    wire _3954;
    wire _3955;
    wire _3957;
    wire _3959;
    wire _206;
    reg g_len_cap;
    wire _3962;
    wire _3964;
    wire _207;
    reg g_len_known;
    wire [15:0] _1686;
    wire [15:0] _4654;
    wire [15:0] _4655;
    wire [15:0] _4656;
    wire _4637;
    wire _3843;
    wire _3842;
    wire _3841;
    wire _3840;
    wire _3839;
    wire _3838;
    wire _3837;
    wire _3833;
    wire _3832;
    wire _3831;
    wire _3830;
    wire _3829;
    wire _3828;
    wire _3827;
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
    wire [7:0] _3974;
    wire [7:0] _3973;
    wire [7:0] _3972;
    wire [3:0] _3965;
    wire [3:0] _208;
    reg [3:0] _3971;
    reg [7:0] _3988;
    wire [7:0] _3989;
    wire [7:0] _209;
    reg [7:0] _3968;
    wire [7:0] _210;
    wire _3818;
    wire _3819;
    reg [7:0] _3820;
    wire _3812;
    wire _3813;
    reg [7:0] _3814;
    wire _3806;
    wire _3807;
    reg [7:0] _3808;
    wire _3800;
    wire _3801;
    reg [7:0] _3802;
    wire _3794;
    wire _3795;
    reg [7:0] _3796;
    wire _3788;
    wire _3789;
    reg [7:0] _3790;
    wire _3782;
    wire _3783;
    reg [7:0] _3784;
    wire _3776;
    wire _3777;
    reg [7:0] _3778;
    wire _3770;
    wire _3771;
    reg [7:0] _3772;
    wire _3764;
    wire _3765;
    reg [7:0] _3766;
    wire _3758;
    wire _3759;
    reg [7:0] _3760;
    wire _3752;
    wire _3753;
    reg [7:0] _3754;
    wire _3746;
    wire _3747;
    reg [7:0] _3748;
    wire _3740;
    wire _3741;
    reg [7:0] _3742;
    wire _3734;
    wire _3735;
    reg [7:0] _3736;
    wire _3728;
    wire _3729;
    reg [7:0] _3730;
    wire _3722;
    wire _3723;
    reg [7:0] _3724;
    wire _3716;
    wire _3717;
    reg [7:0] _3718;
    wire _3710;
    wire _3711;
    reg [7:0] _3712;
    wire _3704;
    wire _3705;
    reg [7:0] _3706;
    wire _3698;
    wire _3699;
    reg [7:0] _3700;
    wire _3692;
    wire _3693;
    reg [7:0] _3694;
    wire _3686;
    wire _3687;
    reg [7:0] _3688;
    wire _3680;
    wire _3681;
    reg [7:0] _3682;
    wire _3674;
    wire _3675;
    reg [7:0] _3676;
    wire _3668;
    wire _3669;
    reg [7:0] _3670;
    wire _3662;
    wire _3663;
    reg [7:0] _3664;
    wire _3656;
    wire _3657;
    reg [7:0] _3658;
    wire _3650;
    wire _3651;
    reg [7:0] _3652;
    wire _3644;
    wire _3645;
    reg [7:0] _3646;
    wire _3638;
    wire _3639;
    reg [7:0] _3640;
    wire [4:0] _3991;
    wire [4:0] _3992;
    wire [4:0] _211;
    reg [4:0] _3630;
    wire _3632;
    wire _3633;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _4000;
    wire [7:0] _3998;
    wire [7:0] _4001;
    wire [7:0] _212;
    reg [7:0] _3997;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _4042;
    wire [7:0] _4009;
    wire [7:0] _4007;
    wire [7:0] _4010;
    wire [7:0] _213;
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
    wire [7:0] _214;
    reg [7:0] _721;
    wire _4008;
    wire _4034;
    wire _4002;
    wire _4003;
    wire _4032;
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
    wire _4035;
    wire _215;
    reg _2209;
    wire [7:0] _4041;
    wire _3999;
    wire _4039;
    wire _2171;
    wire _2172;
    wire _2173;
    wire _3993;
    wire _3994;
    wire _4037;
    wire _4040;
    wire _216;
    reg _2170;
    wire _2176;
    wire _2175;
    wire _2177;
    wire [7:0] _4043;
    wire [7:0] _4044;
    wire [7:0] _217;
    wire [7:0] _218;
    wire [7:0] _220;
    wire [7:0] _3620;
    reg [7:0] _3634;
    wire [4:0] _4547;
    wire _4544;
    wire _2323;
    wire _2324;
    wire _2325;
    wire _2321;
    wire _1912;
    wire _4533;
    wire _4534;
    wire _4535;
    wire [1:0] _4538;
    wire _4526;
    wire _4527;
    wire _4528;
    wire _4529;
    wire [1:0] _4531;
    wire [2:0] _4512;
    wire [2:0] _4509;
    wire _4505;
    wire _4503;
    wire _4504;
    wire _4506;
    wire [2:0] _4510;
    wire _4501;
    wire [2:0] _4513;
    wire _4514;
    wire [2:0] _4495;
    wire _4491;
    wire _4489;
    wire _4490;
    wire _4492;
    wire [2:0] _4496;
    wire _4487;
    wire [2:0] _4498;
    wire _4499;
    wire _4515;
    wire _4516;
    wire _4517;
    wire _4483;
    wire _4481;
    wire _4484;
    wire [15:0] _4476;
    wire _4477;
    wire _4474;
    wire _4478;
    wire _4472;
    wire _4473;
    wire _4479;
    wire _4485;
    wire _4518;
    wire [1:0] _4520;
    wire [1:0] _4522;
    wire [1:0] _4468;
    wire _4462;
    wire [1:0] _4464;
    wire [1:0] _4466;
    wire [1:0] _4469;
    wire _4075;
    wire _4076;
    wire _221;
    reg _4047;
    wire _4088;
    wire _4086;
    wire _4087;
    reg _4089;
    wire _4090;
    wire _4091;
    wire _1917;
    wire _1915;
    wire _1918;
    wire _1919;
    wire _1920;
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
    wire [1:0] _4471;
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
    wire _4450;
    wire _4451;
    wire [15:0] _4452;
    wire [15:0] _4454;
    wire [15:0] _4456;
    wire _4131;
    wire [14:0] _1833;
    wire [15:0] _1834;
    reg [15:0] _1837;
    wire [16:0] _4127;
    wire _4128;
    wire [16:0] _4121;
    reg [16:0] _4124;
    wire [15:0] _230;
    wire [16:0] _4115;
    wire [16:0] _4117;
    reg [16:0] _4120;
    wire [7:0] _232;
    wire [8:0] _4135;
    wire [7:0] _4137;
    wire [7:0] _4138;
    wire [7:0] _4139;
    wire [7:0] _4141;
    wire [7:0] _233;
    reg [7:0] _4109;
    wire [8:0] _4134;
    wire [8:0] _4136;
    wire _4142;
    wire _4143;
    wire _4144;
    wire _4146;
    wire _234;
    reg _4114;
    wire [16:0] _4125;
    wire [16:0] _4111;
    wire _4126;
    wire _4129;
    wire _4132;
    wire _4110;
    wire _4133;
    wire [15:0] _4458;
    wire _4105;
    wire _4448;
    wire _1488;
    wire _1489;
    wire _1485;
    wire _1486;
    wire [11:0] _236;
    wire [11:0] _4378;
    wire [11:0] _4379;
    wire [11:0] _4376;
    wire _4374;
    wire [11:0] _4377;
    wire _1492;
    wire _1496;
    wire _1951;
    wire _4148;
    wire _4150;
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
    wire [2:0] _4365;
    wire [2:0] _4366;
    wire [2:0] _4361;
    wire _4357;
    wire _4355;
    wire _4356;
    wire _4358;
    wire [2:0] _4362;
    wire _4353;
    wire [2:0] _4367;
    wire [2:0] _4368;
    wire [2:0] _4347;
    wire [2:0] _4348;
    wire [2:0] _4343;
    wire _4339;
    wire _4337;
    wire _4338;
    wire _4340;
    wire [2:0] _4344;
    wire _4335;
    wire [2:0] _4349;
    wire [7:0] _4166;
    wire [7:0] _4167;
    wire [7:0] _240;
    reg [7:0] g_lim_0;
    wire [15:0] _1885;
    wire [15:0] _242;
    wire [14:0] _3446;
    wire [15:0] _3447;
    wire [15:0] _4168;
    wire [15:0] _4169;
    wire [15:0] _4170;
    wire [15:0] _4172;
    wire [15:0] _243;
    reg [15:0] g_sr_0;
    wire [3:0] _4158;
    wire [3:0] _245;
    wire _4159;
    wire [3:0] _4160;
    wire [7:0] _4162;
    wire [5:0] _247;
    wire [7:0] _4156;
    wire [7:0] _4163;
    wire [15:0] _4164;
    wire _4165;
    wire _4193;
    wire [5:0] _4179;
    wire _4180;
    wire [9:0] _4175;
    wire _4177;
    wire _4173;
    wire _249;
    wire _4174;
    wire _4178;
    wire _4181;
    wire _4183;
    wire _4184;
    wire _4185;
    wire _4186;
    wire _4187;
    wire _4189;
    wire _4191;
    wire _250;
    reg g_len_cap_0;
    wire _4194;
    wire _4196;
    wire _251;
    reg g_len_known_0;
    wire [15:0] _1886;
    wire [15:0] _4327;
    wire [15:0] _4328;
    wire [15:0] _4329;
    wire _4310;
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
    wire [7:0] _4208;
    wire [7:0] _4207;
    wire [7:0] _4206;
    wire [7:0] _4205;
    wire [7:0] _4204;
    wire [12:0] _1483;
    wire [11:0] _253;
    wire [12:0] _1482;
    wire [12:0] f_pkt_addr1;
    wire [3:0] _4197;
    wire [3:0] _254;
    reg [3:0] _4203;
    reg [7:0] _4220;
    wire [7:0] _4221;
    wire [7:0] _255;
    reg [7:0] _4200;
    wire [7:0] _256;
    wire _4048;
    wire _4049;
    wire [7:0] _4050;
    wire _257;
    wire _2319;
    wire _2317;
    wire _2318;
    wire _2320;
    wire [7:0] _4052;
    wire [6:0] _1969;
    wire [7:0] _1970;
    wire [6:0] _1961;
    wire [7:0] _1968;
    wire [7:0] _1971;
    wire [7:0] _4226;
    wire [7:0] _4227;
    wire [7:0] _4228;
    wire [7:0] _4229;
    wire [7:0] _4222;
    wire [7:0] _4223;
    wire [7:0] _4224;
    wire [7:0] _4225;
    wire [7:0] _4230;
    wire [7:0] _258;
    reg [7:0] g_byte;
    wire _2314;
    wire _2311;
    wire _2312;
    wire _2315;
    wire [7:0] _4053;
    wire _4054;
    wire [7:0] _4062;
    wire _260;
    wire [7:0] _4063;
    wire _4064;
    wire [2:0] _4238;
    wire [2:0] _4239;
    wire [2:0] _4240;
    wire [2:0] _4241;
    wire [2:0] _4242;
    wire [2:0] _4232;
    wire [2:0] _4233;
    wire [2:0] _4234;
    wire [2:0] _4235;
    wire [2:0] _4236;
    wire [2:0] _4243;
    wire [2:0] _4245;
    wire [2:0] _261;
    reg [2:0] g_bitpos;
    reg _4072;
    wire _263;
    wire [31:0] _265;
    wire [30:0] _4298;
    wire [31:0] _4300;
    wire _4291;
    wire _4292;
    wire [31:0] _4294;
    wire [30:0] _4288;
    wire [31:0] _4290;
    wire [31:0] _4295;
    wire [5:0] _267;
    wire [5:0] _4284;
    wire _4285;
    wire _4286;
    wire [9:0] _4279;
    wire _4281;
    wire _4282;
    wire _269;
    wire _4278;
    wire _4283;
    wire _4287;
    wire [31:0] _4296;
    wire [31:0] _4297;
    wire [5:0] _271;
    wire [5:0] _4255;
    wire [5:0] _4256;
    wire [5:0] _4257;
    wire [5:0] _4258;
    wire [5:0] _4249;
    wire [5:0] _4250;
    wire [5:0] _4251;
    wire [5:0] _4252;
    wire [5:0] _4253;
    wire [5:0] _4259;
    wire [5:0] _4260;
    wire [5:0] _4262;
    wire [5:0] _272;
    reg [5:0] g_left;
    wire _1927;
    wire _1928;
    wire _3466;
    wire _3465;
    wire _3467;
    wire _3468;
    wire [31:0] _4301;
    wire [31:0] _4302;
    wire [31:0] _4303;
    wire [31:0] _274;
    wire _4269;
    wire _4270;
    wire [31:0] _4272;
    wire [30:0] _4266;
    wire [31:0] _4268;
    wire [31:0] _4273;
    wire [30:0] _4263;
    wire [31:0] _4265;
    wire [31:0] _4274;
    wire [31:0] _4275;
    wire [31:0] _4276;
    wire [31:0] _4277;
    wire [31:0] _4304;
    wire [31:0] _4305;
    wire [31:0] _4307;
    wire [31:0] _275;
    reg [31:0] g_crc;
    wire _3472;
    wire _3473;
    wire _4073;
    wire _4074;
    wire _4308;
    wire _4309;
    wire _4311;
    wire _4313;
    wire _276;
    reg g_last;
    wire _2121;
    wire _2118;
    wire _2122;
    wire _4315;
    wire _4316;
    wire _4317;
    wire _4319;
    wire _277;
    reg g_prev;
    wire _1966;
    wire _1963;
    wire _1967;
    wire _2123;
    wire _2124;
    wire _2125;
    wire [15:0] _4330;
    wire [15:0] _4321;
    wire [15:0] _4322;
    wire [15:0] _4323;
    wire [15:0] _4324;
    wire [15:0] _4325;
    wire [15:0] _4331;
    wire [15:0] _4333;
    wire [15:0] _278;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _1922;
    wire _1929;
    wire [2:0] _4350;
    wire [2:0] _4351;
    wire [2:0] _4369;
    wire [2:0] _4371;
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
    wire [11:0] _4380;
    wire [11:0] _4382;
    wire [11:0] _282;
    reg [11:0] _1480;
    wire _1481;
    wire _1487;
    wire _1490;
    wire _1476;
    wire _1471;
    wire _1466;
    wire _4390;
    wire _4392;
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
    wire _4414;
    wire [6:0] _1436;
    wire _4397;
    wire [6:0] _285;
    wire _4395;
    wire _4398;
    wire [6:0] _4400;
    wire _287;
    wire _4393;
    wire [6:0] _4401;
    wire [6:0] _288;
    reg [6:0] _1437;
    wire [12:0] _1439;
    wire _1440;
    wire _1441;
    wire [12:0] _1430;
    wire [11:0] _290;
    wire [12:0] _1429;
    wire [12:0] f_pkt_addr0;
    wire _1432;
    wire _1433;
    wire [11:0] _292;
    wire [11:0] _4409;
    wire [11:0] _4406;
    wire _4404;
    wire [11:0] _4407;
    wire [11:0] _4410;
    wire [11:0] _4412;
    wire [11:0] _293;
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
    wire _4416;
    wire _294;
    reg f_pkt_wv0;
    wire _1444;
    wire _1448;
    wire _1449;
    wire _1402;
    wire f_pkt_g0;
    wire _4423;
    wire _4425;
    wire _4427;
    wire _295;
    reg _1422;
    wire _1423;
    wire _1418;
    wire _1413;
    wire _4429;
    wire _4431;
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
    wire _4432;
    wire _4434;
    wire _4436;
    wire _299;
    reg _1475;
    wire _4441;
    wire _4437;
    wire _4438;
    wire _4439;
    wire _4443;
    wire _4373;
    wire _4445;
    wire _4386;
    wire _4384;
    wire _4387;
    wire _4388;
    wire _4447;
    wire _300;
    reg _1470;
    wire _4449;
    wire _301;
    wire _1907;
    wire _303;
    wire _1908;
    wire _1909;
    wire _1910;
    wire _4102;
    wire _752;
    wire _4101;
    wire _4103;
    wire _4104;
    wire _4106;
    wire [15:0] _4459;
    wire [15:0] _4461;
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
    wire [1:0] _4523;
    wire _1905;
    wire [1:0] _4525;
    wire _4247;
    wire [1:0] _4532;
    wire _2094;
    wire [1:0] _4539;
    wire _2091;
    wire _2092;
    wire [1:0] _4541;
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
    wire _4542;
    wire _4543;
    wire _314;
    wire _4545;
    wire [4:0] _4548;
    wire [4:0] _315;
    reg [4:0] _3619;
    reg [7:0] _3821;
    wire _3615;
    wire _3616;
    wire [7:0] _3822;
    wire _316;
    wire _2303;
    wire _2301;
    wire _2302;
    wire _2304;
    wire [7:0] _3824;
    wire [6:0] _1769;
    wire [7:0] _1770;
    wire [6:0] _1761;
    wire [7:0] _1768;
    wire [7:0] _1771;
    wire [7:0] _4553;
    wire [7:0] _4554;
    wire [7:0] _4555;
    wire [7:0] _4556;
    wire [7:0] _4549;
    wire [7:0] _4550;
    wire [7:0] _4551;
    wire [7:0] _4552;
    wire [7:0] _4557;
    wire [7:0] _317;
    reg [7:0] g_byte_0;
    wire [7:0] _3825;
    wire _3826;
    wire [7:0] _3834;
    wire _319;
    wire [7:0] _3835;
    wire _3836;
    wire [2:0] _4565;
    wire [2:0] _4566;
    wire [2:0] _4567;
    wire [2:0] _4568;
    wire [2:0] _4569;
    wire [2:0] _4559;
    wire [2:0] _4560;
    wire [2:0] _4561;
    wire [2:0] _4562;
    wire [2:0] _4563;
    wire [2:0] _4570;
    wire [2:0] _4572;
    wire [2:0] _320;
    reg [2:0] g_bitpos_0;
    reg _3844;
    wire _322;
    wire [31:0] _324;
    wire [30:0] _4625;
    wire [31:0] _4627;
    wire _4618;
    wire _4619;
    wire [31:0] _4621;
    wire [30:0] _4615;
    wire [31:0] _4617;
    wire [31:0] _4622;
    wire [5:0] _326;
    wire [5:0] _4611;
    wire _4612;
    wire _4613;
    wire [9:0] _4606;
    wire _4608;
    wire _4609;
    wire _328;
    wire _4605;
    wire _4610;
    wire _4614;
    wire [31:0] _4623;
    wire [31:0] _4624;
    wire [5:0] _330;
    wire [5:0] _4582;
    wire [5:0] _4583;
    wire [5:0] _4584;
    wire [5:0] _4585;
    wire [5:0] _4576;
    wire [5:0] _4577;
    wire [5:0] _4578;
    wire [5:0] _4579;
    wire [5:0] _4580;
    wire [5:0] _4586;
    wire [5:0] _4587;
    wire [5:0] _4589;
    wire [5:0] _331;
    reg [5:0] g_left_0;
    wire _1727;
    wire _1728;
    wire _3542;
    wire _3541;
    wire _3543;
    wire _3544;
    wire [31:0] _4628;
    wire _1673;
    wire [31:0] _4629;
    wire [31:0] _4630;
    wire [31:0] _333;
    wire _4596;
    wire _4597;
    wire [31:0] _4599;
    wire [30:0] _4593;
    wire [31:0] _4595;
    wire [31:0] _4600;
    wire [30:0] _4590;
    wire [31:0] _4592;
    wire [31:0] _4601;
    wire [31:0] _4602;
    wire [31:0] _4603;
    wire [31:0] _4604;
    wire [31:0] _4631;
    wire [31:0] _4632;
    wire [31:0] _4634;
    wire [31:0] _334;
    reg [31:0] g_crc_0;
    wire _3548;
    wire _3549;
    wire _3845;
    wire _3846;
    wire _4635;
    wire _4636;
    wire _4638;
    wire _4640;
    wire _335;
    reg g_last_0;
    wire _2078;
    wire _2075;
    wire _2079;
    wire _4642;
    wire _4643;
    wire _4644;
    wire _4646;
    wire _336;
    reg g_prev_0;
    wire _1766;
    wire _1763;
    wire _1767;
    wire _2080;
    wire _2081;
    wire _2082;
    wire [15:0] _4657;
    wire [15:0] _4648;
    wire [15:0] _4649;
    wire [15:0] _4650;
    wire [15:0] _4651;
    wire [15:0] _4652;
    wire [15:0] _4658;
    wire [15:0] _4660;
    wire [15:0] _337;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _1722;
    wire _1729;
    wire [2:0] _4677;
    wire [2:0] _4678;
    wire [2:0] _4696;
    wire [2:0] _4698;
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
    wire _4699;
    wire _4700;
    wire _4701;
    wire _4705;
    wire _4403;
    wire _4707;
    wire _4420;
    wire _4418;
    wire _4421;
    wire _4422;
    wire _4709;
    wire _347;
    reg _1417;
    wire _4711;
    wire _348;
    wire _1707;
    wire _350;
    wire _1708;
    wire _1709;
    wire _1710;
    wire _3874;
    wire _738;
    wire _3873;
    wire _3875;
    wire _3876;
    wire _3878;
    wire [15:0] _4721;
    wire [15:0] _4723;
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
    wire [1:0] _4737;
    wire [1:0] _4789;
    wire _1705;
    wire [1:0] _4791;
    wire _4574;
    wire [1:0] _4798;
    wire _2051;
    wire [1:0] _4805;
    wire [2:0] _3166;
    wire [2:0] _3165;
    wire [2:0] _3164;
    wire [2:0] _3163;
    reg [2:0] _3167;
    wire _3159;
    wire _3158;
    wire _3157;
    wire _3156;
    reg _3160;
    wire _4724;
    wire _4725;
    wire [2:0] _4727;
    wire [2:0] _362;
    wire _2048;
    wire _2049;
    wire [1:0] _4807;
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
    wire _3598;
    wire _365;
    wire _3599;
    wire _366;
    wire _3625;
    wire _3627;
    wire _4808;
    wire [5:0] _4814;
    reg [5:0] _4817;
    wire [5:0] _367;
    wire _724;
    wire [7:0] _4819;
    wire [1:0] _2287;
    wire [1:0] _2285;
    wire [1:0] _2284;
    wire [1:0] _2283;
    wire [1:0] _2282;
    reg [1:0] _2286;
    wire [1:0] _2288;
    reg [7:0] _4831;
    wire [7:0] _4832;
    wire [7:0] _368;
    reg [7:0] _717;
    wire _718;
    wire [7:0] _4843;
    wire [7:0] _4842;
    wire [7:0] _4841;
    wire [1:0] _4838;
    wire [111:0] _837;
    wire [1:0] _4836;
    wire [111:0] _831;
    wire [1:0] _4835;
    wire [1:0] _4834;
    wire [1:0] _4833;
    reg [1:0] _4837;
    wire [1:0] _4839;
    reg [7:0] _4844;
    wire [7:0] _4845;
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
    wire [2:0] _4860;
    wire _4856;
    wire _4857;
    wire _4854;
    wire _4858;
    wire [2:0] _4861;
    wire _4851;
    wire _4852;
    wire _4850;
    wire _4853;
    wire [2:0] _4863;
    wire _4847;
    wire [2:0] _4849;
    wire _4846;
    wire [2:0] _4864;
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
    wire [2:0] _4879;
    wire _4875;
    wire _4876;
    wire _4873;
    wire _4877;
    wire [2:0] _4880;
    wire _4870;
    wire _4871;
    wire _4869;
    wire _4872;
    wire [2:0] _4882;
    wire _4866;
    wire [2:0] _4868;
    wire _4865;
    wire [2:0] _4883;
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
    wire [2:0] _4898;
    wire _4894;
    wire _4895;
    wire _4892;
    wire _4896;
    wire [2:0] _4899;
    wire _4889;
    wire _4890;
    wire _4888;
    wire _4891;
    wire [2:0] _4901;
    wire _4885;
    wire [2:0] _4887;
    wire _4884;
    wire [2:0] _4902;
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
    wire [2:0] _4917;
    wire _4913;
    wire _4914;
    wire _4911;
    wire _4915;
    wire [2:0] _4918;
    wire _4908;
    wire _4909;
    wire _4907;
    wire _4910;
    wire [2:0] _4920;
    wire _4904;
    wire [2:0] _4906;
    wire _4903;
    wire [2:0] _4921;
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
    wire [2:0] _4936;
    wire _4932;
    wire _4933;
    wire _4930;
    wire _4934;
    wire [2:0] _4937;
    wire _4927;
    wire _4928;
    wire _4926;
    wire _4929;
    wire [2:0] _4939;
    wire _4923;
    wire [2:0] _4925;
    wire _4922;
    wire [2:0] _4940;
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
    wire [2:0] _4955;
    wire _4951;
    wire _4952;
    wire _4949;
    wire _4953;
    wire [2:0] _4956;
    wire _4946;
    wire _4947;
    wire _4945;
    wire _4948;
    wire [2:0] _4958;
    wire _4942;
    wire [2:0] _4944;
    wire _4941;
    wire [2:0] _4959;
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
    wire [2:0] _4974;
    wire _4970;
    wire _4971;
    wire _4968;
    wire _4972;
    wire [2:0] _4975;
    wire _4965;
    wire _4966;
    wire _4964;
    wire _4967;
    wire [2:0] _4977;
    wire _4961;
    wire [2:0] _4963;
    wire _4960;
    wire [2:0] _4978;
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
    wire [2:0] _4993;
    wire _4989;
    wire _4990;
    wire _4987;
    wire _4991;
    wire [2:0] _4994;
    wire _4984;
    wire _4985;
    wire _4983;
    wire _4986;
    wire [2:0] _4996;
    wire _4980;
    wire [2:0] _4982;
    wire _4979;
    wire [2:0] _4997;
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
    wire _5000;
    wire [127:0] _5001;
    wire _4998;
    wire [127:0] _5002;
    wire [127:0] _378;
    reg [127:0] _426;
    wire _493;
    wire _494;
    wire [127:0] _495;
    wire _5005;
    wire [127:0] _5006;
    wire _5003;
    wire [127:0] _5007;
    wire [127:0] _379;
    reg [127:0] _423;
    wire _489;
    wire _490;
    wire [127:0] _491;
    wire _5010;
    wire [127:0] _5011;
    wire _5008;
    wire [127:0] _5012;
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
    wire [15:0] _5040;
    wire _5036;
    wire _5037;
    wire _5038;
    wire [15:0] _5041;
    wire _5020;
    wire _5021;
    wire [15:0] _5043;
    wire [15:0] _5045;
    wire [15:0] _383;
    reg [15:0] _469;
    wire [15:0] _5057;
    wire _5053;
    wire _5054;
    wire [8:0] _5032;
    wire _5033;
    wire [5:0] _5030;
    wire [5:0] _5029;
    wire _5031;
    wire [8:0] _5024;
    wire [8:0] _5046;
    wire [8:0] _5047;
    wire [8:0] _5049;
    wire [8:0] _384;
    reg [8:0] _5025;
    wire [2:0] _5026;
    wire _5028;
    wire [1:0] _5022;
    reg _5034;
    wire _5055;
    wire [15:0] _5058;
    wire _5050;
    wire _5051;
    wire [15:0] _5060;
    wire [15:0] _5062;
    wire [15:0] _385;
    reg [15:0] _466;
    wire [1:0] _869;
    reg [15:0] _870;
    wire _872;
    wire _940;
    reg [7:0] _451;
    wire [7:0] f_chg_now;
    wire _5064;
    wire [7:0] _5066;
    wire _5063;
    wire [7:0] _5067;
    wire [7:0] _5069;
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
    reg [2:0] _5017;
    wire [2:0] _5019;
    wire _5070;
    wire _2211;
    wire f_in_fetch;
    wire _2212;
    wire _2213;
    wire _5071;
    wire [15:0] _5080;
    wire [15:0] _5082;
    wire [15:0] _393;
    reg [15:0] _463;
    wire [1:0] _2472;
    reg [15:0] _2473;
    wire [15:0] _2471;
    wire _2474;
    wire [63:0] _820;
    wire _2469;
    wire _2467;
    wire _2468;
    wire _2470;
    wire _2475;
    wire _2480;
    wire _2488;
    wire f_viol_now;
    wire [2:0] _5088;
    wire [2:0] _5091;
    wire _5084;
    wire [2:0] _5092;
    wire _5083;
    wire [2:0] _5095;
    wire [2:0] _5097;
    wire [2:0] _394;
    reg [2:0] f_beat;
    wire _5100;
    wire [127:0] _5101;
    wire _5098;
    wire [127:0] _5102;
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
    wire [1:0] _5121;
    wire _5106;
    wire [1:0] _5108;
    wire _5104;
    wire [1:0] _5122;
    wire _5103;
    wire [1:0] _5125;
    wire _397;
    wire [1:0] _5127;
    wire [1:0] _5129;
    wire [1:0] _398;
    reg [1:0] _412;
    wire _1374;
    wire _400;
    wire _3273;
    wire _3275;
    wire _5131;
    wire _5141;
    wire _401;
    reg f_sweeping;
    wire _5154;
    wire _402;
    reg f_image_valid;
    wire _404;
    wire _2417;
    wire _2418;
    wire [7:0] _5178;
    wire [7:0] _405;
    reg [7:0] f_pout;
    wire _3198;
    wire [23:0] _407;
    wire [2:0] _3194;
    reg _3205;
    wire [7:0] _3269;
    wire [7:0] _5180;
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
    assign _2407 = f_pkt_gh ? _1192 : _1510;
    assign _1981 = ~ f_sweeping;
    assign _1979 = ~ _1978;
    assign _1980 = _66 & _1979;
    assign _1982 = _1980 & _1981;
    assign _2409 = _1982 ? _2332 : _2407;
    assign _63 = _2409;
    always @(posedge _390) begin
        if (_388)
            _1510 <= _1192;
        else
            _1510 <= _63;
    end
    assign _2410 = _1510 | _2022;
    assign _64 = _2410;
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
    assign _2340 = _298 | _287;
    assign _2342 = _2340 & _2341;
    assign _2350 = _2342 | _2349;
    assign _2365 = _2350 | _2364;
    assign _2373 = _2365 | _2372;
    assign _2388 = _2373 ? _2387 : _1200;
    assign _2390 = _2388 == _1200;
    assign _2391 = ~ _2390;
    assign _2396 = _2391 & _2395;
    assign _2412 = _2396 ? _2332 : _2394;
    assign _75 = host_err_clear;
    assign _2414 = _75 ? _1192 : _2412;
    assign _76 = _2414;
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
    assign _2415 = ~ _1320;
    assign _2416 = _1317 & _2415;
    assign _79 = _2416;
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
    assign _2423 = _2268 ? _2332 : _2421;
    assign _2425 = _2418 ? _1192 : _2423;
    assign _82 = _2425;
    always @(posedge _390) begin
        if (_388)
            _2421 <= _1192;
        else
            _2421 <= _82;
    end
    assign _2252 = _118 & _2251;
    assign _2430 = _2252 ? _2332 : _2428;
    assign _2432 = _2418 ? _1192 : _2430;
    assign _84 = _2432;
    always @(posedge _390) begin
        if (_388)
            _2428 <= _1192;
        else
            _2428 <= _84;
    end
    assign _2433 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _2433;
    assign _86 = f_pkt_drop1;
    assign _2435 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _2435;
    assign _87 = f_pkt_drop0;
    assign _2442 = _87 | _86;
    assign _2440 = _366 & _2140;
    assign _2234 = ~ _2233;
    assign _2227 = _2209 & f_eng_push;
    assign _2235 = _2227 & _2234;
    assign _2178 = ~ _2177;
    assign _2174 = _2170 & _2173;
    assign _2179 = _2174 & _2178;
    assign _2437 = _2179 | _2235;
    assign _88 = _2437;
    assign _2438 = f_rx_push & _726;
    assign _2439 = _2438 | _88;
    assign _2441 = _2439 | _2440;
    assign _2443 = _2441 | _2442;
    assign _2448 = _2443 ? _2332 : _2446;
    assign _2450 = _2418 ? _1192 : _2448;
    assign _89 = _2450;
    always @(posedge _390) begin
        if (_388)
            _2446 <= _1192;
        else
            _2446 <= _89;
    end
    assign _2454 = _820[61:61];
    assign _2455 = _2212 & _2454;
    assign _2460 = _2455 ? _2332 : _2458;
    assign _93 = host_irq_ack;
    assign _2462 = _93 ? _1192 : _2460;
    assign _2464 = _2418 ? _1192 : _2462;
    assign _94 = _2464;
    always @(posedge _390) begin
        if (_388)
            _2458 <= _1192;
        else
            _2458 <= _94;
    end
    assign _2493 = f_policy == _2492;
    assign _2495 = _2493 ? _2332 : _2453;
    assign _2491 = f_policy == _3116;
    assign _2497 = _2491 ? _2332 : _2495;
    assign _2498 = f_viol_now ? _2497 : _2453;
    assign _2499 = _1316 ? _2453 : _2498;
    assign _2466 = _412 == _1341;
    assign _2500 = _2466 ? _2499 : _2453;
    assign _2502 = _2418 ? _1192 : _2500;
    assign _95 = _2502;
    always @(posedge _390) begin
        if (_388)
            _2453 <= _1192;
        else
            _2453 <= _95;
    end
    assign _2517 = ~ _2516;
    assign _97 = host_tx_wm;
    assign _2510 = { gnd,
                     _97 };
    assign _2511 = _2510 < _367;
    assign _2512 = ~ _2511;
    assign _99 = host_tx_wm_en;
    assign _2513 = _99 & _2512;
    assign _2505 = 5'b00001;
    assign _2503 = 5'b00000;
    assign _101 = host_rx_wm;
    assign _2504 = _101 == _2503;
    assign _2506 = _2504 ? _2505 : _101;
    assign _2507 = { gnd,
                     _2506 };
    assign _2508 = _185 < _2507;
    assign _2509 = ~ _2508;
    assign _2514 = _2509 | _2513;
    assign _2518 = _2514 | _2517;
    assign _2519 = _2518 | _2453;
    assign _2520 = _2519 | _2458;
    assign _104 = ram_cov_rdata;
    assign _2523 = 32'b00000000000000000000000000000000;
    assign _2521 = ~ f_sweeping;
    assign _2522 = _1374 & _2521;
    assign _2524 = _2522 ? _104 : _2523;
    assign _2898 = _2529 == _2375;
    assign _2899 = _2526 & _2898;
    assign _2896 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _390) begin
        if (_388)
            _2900 <= _2896;
        else
            if (_2899)
                _2900 <= _117;
    end
    assign _2892 = _2529 == _2376;
    assign _2893 = _2526 & _2892;
    always @(posedge _390) begin
        if (_388)
            _2894 <= _2896;
        else
            if (_2893)
                _2894 <= _117;
    end
    assign _2886 = _2529 == _2377;
    assign _2887 = _2526 & _2886;
    always @(posedge _390) begin
        if (_388)
            _2888 <= _2896;
        else
            if (_2887)
                _2888 <= _117;
    end
    assign _2880 = _2529 == _2071;
    assign _2881 = _2526 & _2880;
    always @(posedge _390) begin
        if (_388)
            _2882 <= _2896;
        else
            if (_2881)
                _2882 <= _117;
    end
    assign _2874 = _2529 == _2381;
    assign _2875 = _2526 & _2874;
    always @(posedge _390) begin
        if (_388)
            _2876 <= _2896;
        else
            if (_2875)
                _2876 <= _117;
    end
    assign _2868 = _2529 == _2070;
    assign _2869 = _2526 & _2868;
    always @(posedge _390) begin
        if (_388)
            _2870 <= _2896;
        else
            if (_2869)
                _2870 <= _117;
    end
    assign _2862 = _2529 == _2083;
    assign _2863 = _2526 & _2862;
    always @(posedge _390) begin
        if (_388)
            _2864 <= _2896;
        else
            if (_2863)
                _2864 <= _117;
    end
    assign _2531 = _2529 + _2083;
    assign _2532 = _2526 ? _2531 : _2529;
    assign _107 = _2532;
    always @(posedge _390) begin
        if (_388)
            _2529 <= _1200;
        else
            _2529 <= _107;
    end
    assign _2856 = _2529 == _1200;
    assign _2857 = _2526 & _2856;
    assign _2823 = _2714 - _2819;
    assign _2540 = 29'b11111111111111111111111111111;
    assign _2539 = 29'b00000000000000000000000000000;
    assign _2542 = 29'b00000000000000000000000000001;
    assign _2543 = ts_hi_m1 + _2542;
    assign _2536 = ts_reg[2:0];
    assign _2538 = _2536 == _2375;
    assign _2544 = _2538 ? _2543 : ts_hi_m1;
    assign _108 = _2544;
    always @(posedge _390) begin
        if (_388)
            ts_hi_m1 <= _2540;
        else
            ts_hi_m1 <= _108;
    end
    assign _2821 = ts_reg[31:3];
    assign _2562 = _2549 + _2083;
    assign _2558 = _2549 == _2375;
    assign _2559 = ~ _2558;
    assign _2556 = _813[0:0];
    assign _2560 = _2556 & _2559;
    assign _2563 = _2560 ? _2562 : _2549;
    assign _2553 = _813[0:0];
    assign _2554 = ~ _2553;
    assign _2551 = _448[0:0];
    assign _2550 = f_chg_now[0:0];
    assign _2552 = _2550 & _2551;
    assign _2555 = _2552 & _2554;
    assign _2565 = _2555 ? _2083 : _2563;
    assign _2546 = _412 == _1340;
    assign _2566 = _2546 ? _2565 : _2549;
    assign _109 = _2566;
    always @(posedge _390) begin
        if (_388)
            _2549 <= _1200;
        else
            _2549 <= _109;
    end
    assign _2812 = _813[0:0];
    assign _2814 = _2812 ? _2549 : _1200;
    assign _2583 = _2570 + _2083;
    assign _2579 = _2570 == _2375;
    assign _2580 = ~ _2579;
    assign _2577 = _813[1:1];
    assign _2581 = _2577 & _2580;
    assign _2584 = _2581 ? _2583 : _2570;
    assign _2574 = _813[1:1];
    assign _2575 = ~ _2574;
    assign _2572 = _448[1:1];
    assign _2571 = f_chg_now[1:1];
    assign _2573 = _2571 & _2572;
    assign _2576 = _2573 & _2575;
    assign _2586 = _2576 ? _2083 : _2584;
    assign _2567 = _412 == _1340;
    assign _2587 = _2567 ? _2586 : _2570;
    assign _110 = _2587;
    always @(posedge _390) begin
        if (_388)
            _2570 <= _1200;
        else
            _2570 <= _110;
    end
    assign _2809 = _813[1:1];
    assign _2811 = _2809 ? _2570 : _1200;
    assign _2815 = _2771 ? _2814 : _2811;
    assign _2604 = _2591 + _2083;
    assign _2600 = _2591 == _2375;
    assign _2601 = ~ _2600;
    assign _2598 = _813[2:2];
    assign _2602 = _2598 & _2601;
    assign _2605 = _2602 ? _2604 : _2591;
    assign _2595 = _813[2:2];
    assign _2596 = ~ _2595;
    assign _2593 = _448[2:2];
    assign _2592 = f_chg_now[2:2];
    assign _2594 = _2592 & _2593;
    assign _2597 = _2594 & _2596;
    assign _2607 = _2597 ? _2083 : _2605;
    assign _2588 = _412 == _1340;
    assign _2608 = _2588 ? _2607 : _2591;
    assign _111 = _2608;
    always @(posedge _390) begin
        if (_388)
            _2591 <= _1200;
        else
            _2591 <= _111;
    end
    assign _2805 = _813[2:2];
    assign _2807 = _2805 ? _2591 : _1200;
    assign _2625 = _2612 + _2083;
    assign _2621 = _2612 == _2375;
    assign _2622 = ~ _2621;
    assign _2619 = _813[3:3];
    assign _2623 = _2619 & _2622;
    assign _2626 = _2623 ? _2625 : _2612;
    assign _2616 = _813[3:3];
    assign _2617 = ~ _2616;
    assign _2614 = _448[3:3];
    assign _2613 = f_chg_now[3:3];
    assign _2615 = _2613 & _2614;
    assign _2618 = _2615 & _2617;
    assign _2628 = _2618 ? _2083 : _2626;
    assign _2609 = _412 == _1340;
    assign _2629 = _2609 ? _2628 : _2612;
    assign _112 = _2629;
    always @(posedge _390) begin
        if (_388)
            _2612 <= _1200;
        else
            _2612 <= _112;
    end
    assign _2802 = _813[3:3];
    assign _2804 = _2802 ? _2612 : _1200;
    assign _2808 = _2774 ? _2807 : _2804;
    assign _2816 = _2773 ? _2815 : _2808;
    assign _2646 = _2633 + _2083;
    assign _2642 = _2633 == _2375;
    assign _2643 = ~ _2642;
    assign _2640 = _813[4:4];
    assign _2644 = _2640 & _2643;
    assign _2647 = _2644 ? _2646 : _2633;
    assign _2637 = _813[4:4];
    assign _2638 = ~ _2637;
    assign _2635 = _448[4:4];
    assign _2634 = f_chg_now[4:4];
    assign _2636 = _2634 & _2635;
    assign _2639 = _2636 & _2638;
    assign _2649 = _2639 ? _2083 : _2647;
    assign _2630 = _412 == _1340;
    assign _2650 = _2630 ? _2649 : _2633;
    assign _113 = _2650;
    always @(posedge _390) begin
        if (_388)
            _2633 <= _1200;
        else
            _2633 <= _113;
    end
    assign _2797 = _813[4:4];
    assign _2799 = _2797 ? _2633 : _1200;
    assign _2667 = _2654 + _2083;
    assign _2663 = _2654 == _2375;
    assign _2664 = ~ _2663;
    assign _2661 = _813[5:5];
    assign _2665 = _2661 & _2664;
    assign _2668 = _2665 ? _2667 : _2654;
    assign _2658 = _813[5:5];
    assign _2659 = ~ _2658;
    assign _2656 = _448[5:5];
    assign _2655 = f_chg_now[5:5];
    assign _2657 = _2655 & _2656;
    assign _2660 = _2657 & _2659;
    assign _2670 = _2660 ? _2083 : _2668;
    assign _2651 = _412 == _1340;
    assign _2671 = _2651 ? _2670 : _2654;
    assign _114 = _2671;
    always @(posedge _390) begin
        if (_388)
            _2654 <= _1200;
        else
            _2654 <= _114;
    end
    assign _2794 = _813[5:5];
    assign _2796 = _2794 ? _2654 : _1200;
    assign _2800 = _2778 ? _2799 : _2796;
    assign _2688 = _2675 + _2083;
    assign _2684 = _2675 == _2375;
    assign _2685 = ~ _2684;
    assign _2682 = _813[6:6];
    assign _2686 = _2682 & _2685;
    assign _2689 = _2686 ? _2688 : _2675;
    assign _2679 = _813[6:6];
    assign _2680 = ~ _2679;
    assign _2677 = _448[6:6];
    assign _2676 = f_chg_now[6:6];
    assign _2678 = _2676 & _2677;
    assign _2681 = _2678 & _2680;
    assign _2691 = _2681 ? _2083 : _2689;
    assign _2672 = _412 == _1340;
    assign _2692 = _2672 ? _2691 : _2675;
    assign _115 = _2692;
    always @(posedge _390) begin
        if (_388)
            _2675 <= _1200;
        else
            _2675 <= _115;
    end
    assign _2790 = _813[6:6];
    assign _2792 = _2790 ? _2675 : _1200;
    assign _2709 = _2696 + _2083;
    assign _2705 = _2696 == _2375;
    assign _2706 = ~ _2705;
    assign _2703 = _813[7:7];
    assign _2707 = _2703 & _2706;
    assign _2710 = _2707 ? _2709 : _2696;
    assign _2700 = _813[7:7];
    assign _2701 = ~ _2700;
    assign _2698 = _448[7:7];
    assign _2697 = f_chg_now[7:7];
    assign _2699 = _2697 & _2698;
    assign _2702 = _2699 & _2701;
    assign _2712 = _2702 ? _2083 : _2710;
    assign _2693 = _412 == _1340;
    assign _2713 = _2693 ? _2712 : _2696;
    assign _116 = _2713;
    always @(posedge _390) begin
        if (_388)
            _2696 <= _1200;
        else
            _2696 <= _116;
    end
    assign _2787 = _813[7:7];
    assign _2789 = _2787 ? _2696 : _1200;
    assign _2793 = _2781 ? _2792 : _2789;
    assign _2801 = _2780 ? _2800 : _2793;
    assign _2817 = _2777 ? _2816 : _2801;
    assign _2782 = _843[7:7];
    assign _2781 = _843[6:6];
    assign _2783 = _2781 | _2782;
    assign _2779 = _843[5:5];
    assign _2778 = _843[4:4];
    assign _2780 = _2778 | _2779;
    assign _2784 = _2780 | _2783;
    assign _2775 = _843[3:3];
    assign _2774 = _843[2:2];
    assign _2776 = _2774 | _2775;
    assign _2772 = _843[1:1];
    assign _2771 = _843[0:0];
    assign _2773 = _2771 | _2772;
    assign _2777 = _2773 | _2776;
    assign _2785 = _2777 | _2784;
    assign _2818 = _2785 ? _2817 : _1200;
    assign _2760 = f_watch[0:0];
    assign _2759 = _448[0:0];
    assign _2761 = _2759 & _2760;
    assign _2763 = _2761 ? _668 : _1200;
    assign _2755 = f_watch[1:1];
    assign _2754 = _448[1:1];
    assign _2756 = _2754 & _2755;
    assign _2758 = _2756 ? _647 : _1200;
    assign _2764 = _2758 < _2763;
    assign _2765 = _2764 ? _2763 : _2758;
    assign _2748 = f_watch[2:2];
    assign _2747 = _448[2:2];
    assign _2749 = _2747 & _2748;
    assign _2751 = _2749 ? _624 : _1200;
    assign _2743 = f_watch[3:3];
    assign _2742 = _448[3:3];
    assign _2744 = _2742 & _2743;
    assign _2746 = _2744 ? _603 : _1200;
    assign _2752 = _2746 < _2751;
    assign _2753 = _2752 ? _2751 : _2746;
    assign _2766 = _2753 < _2765;
    assign _2767 = _2766 ? _2765 : _2753;
    assign _2734 = f_watch[4:4];
    assign _2733 = _448[4:4];
    assign _2735 = _2733 & _2734;
    assign _2737 = _2735 ? _578 : _1200;
    assign _2729 = f_watch[5:5];
    assign _2728 = _448[5:5];
    assign _2730 = _2728 & _2729;
    assign _2732 = _2730 ? _557 : _1200;
    assign _2738 = _2732 < _2737;
    assign _2739 = _2738 ? _2737 : _2732;
    assign _2722 = f_watch[6:6];
    assign _2721 = _448[6:6];
    assign _2723 = _2721 & _2722;
    assign _2725 = _2723 ? _534 : _1200;
    assign _2717 = f_watch[7:7];
    assign _2716 = _448[7:7];
    assign _2718 = _2716 & _2717;
    assign _2720 = _2718 ? _513 : _1200;
    assign _2726 = _2720 < _2725;
    assign _2727 = _2726 ? _2725 : _2720;
    assign _2740 = _2727 < _2739;
    assign _2741 = _2740 ? _2739 : _2727;
    assign _2768 = _2741 < _2767;
    assign _2769 = _2768 ? _2767 : _2741;
    assign _2770 = f_unexp_now ? _2769 : _1200;
    assign _2819 = f_amb_now ? _2818 : _2770;
    assign _2714 = ts_reg[2:0];
    assign _2820 = _2714 < _2819;
    assign _2822 = _2820 ? ts_hi_m1 : _2821;
    assign _2824 = { _2822,
                     _2823 };
    assign _2828 = { _2824,
                     _1324,
                     _2827,
                     _435 };
    always @(posedge _390) begin
        if (_388)
            _2831 <= _2896;
        else
            _2831 <= _2828;
    end
    assign _117 = _2831;
    always @(posedge _390) begin
        if (_388)
            _2858 <= _2896;
        else
            if (_2857)
                _2858 <= _117;
    end
    assign _2851 = _2849 + _2083;
    assign _2840 = 4'b0001;
    assign _2841 = _119 + _2840;
    assign _2839 = _119 - _2840;
    assign _2842 = _2526 ? _2841 : _2839;
    assign _2250 = 4'b1000;
    assign _2251 = _119 == _2250;
    assign _2525 = ~ _2251;
    always @(posedge _390) begin
        if (_388)
            _2834 <= _1192;
        else
            _2834 <= f_viol_now;
    end
    assign _118 = _2834;
    assign _2526 = _118 & _2525;
    assign _2837 = _2526 ^ _2836;
    assign _2843 = _2837 ? _2842 : _119;
    always @(posedge _390) begin
        if (_388)
            _2846 <= _2027;
        else
            _2846 <= _2843;
    end
    assign _119 = _2846;
    assign _2516 = _119 == _2027;
    assign _2835 = ~ _2516;
    assign _121 = host_vlog_pop;
    assign _2836 = _121 & _2835;
    assign _2852 = _2836 ? _2851 : _2849;
    assign _122 = _2852;
    always @(posedge _390) begin
        if (_388)
            _2849 <= _1200;
        else
            _2849 <= _122;
    end
    always @* begin
        case (_2849)
        0:
            _2901 <= _2858;
        1:
            _2901 <= _2864;
        2:
            _2901 <= _2870;
        3:
            _2901 <= _2876;
        4:
            _2901 <= _2882;
        5:
            _2901 <= _2888;
        6:
            _2901 <= _2894;
        default:
            _2901 <= _2900;
        endcase
    end
    assign _3108 = 5'b11111;
    assign _3109 = _2908 == _3108;
    assign _3110 = _2905 & _3109;
    always @(posedge _390) begin
        if (_388)
            _3111 <= _1349;
        else
            if (_3110)
                _3111 <= _217;
    end
    assign _3102 = 5'b11110;
    assign _3103 = _2908 == _3102;
    assign _3104 = _2905 & _3103;
    always @(posedge _390) begin
        if (_388)
            _3105 <= _1349;
        else
            if (_3104)
                _3105 <= _217;
    end
    assign _3096 = 5'b11101;
    assign _3097 = _2908 == _3096;
    assign _3098 = _2905 & _3097;
    always @(posedge _390) begin
        if (_388)
            _3099 <= _1349;
        else
            if (_3098)
                _3099 <= _217;
    end
    assign _3090 = 5'b11100;
    assign _3091 = _2908 == _3090;
    assign _3092 = _2905 & _3091;
    always @(posedge _390) begin
        if (_388)
            _3093 <= _1349;
        else
            if (_3092)
                _3093 <= _217;
    end
    assign _3084 = 5'b11011;
    assign _3085 = _2908 == _3084;
    assign _3086 = _2905 & _3085;
    always @(posedge _390) begin
        if (_388)
            _3087 <= _1349;
        else
            if (_3086)
                _3087 <= _217;
    end
    assign _3078 = 5'b11010;
    assign _3079 = _2908 == _3078;
    assign _3080 = _2905 & _3079;
    always @(posedge _390) begin
        if (_388)
            _3081 <= _1349;
        else
            if (_3080)
                _3081 <= _217;
    end
    assign _3072 = 5'b11001;
    assign _3073 = _2908 == _3072;
    assign _3074 = _2905 & _3073;
    always @(posedge _390) begin
        if (_388)
            _3075 <= _1349;
        else
            if (_3074)
                _3075 <= _217;
    end
    assign _3066 = 5'b11000;
    assign _3067 = _2908 == _3066;
    assign _3068 = _2905 & _3067;
    always @(posedge _390) begin
        if (_388)
            _3069 <= _1349;
        else
            if (_3068)
                _3069 <= _217;
    end
    assign _3060 = 5'b10111;
    assign _3061 = _2908 == _3060;
    assign _3062 = _2905 & _3061;
    always @(posedge _390) begin
        if (_388)
            _3063 <= _1349;
        else
            if (_3062)
                _3063 <= _217;
    end
    assign _3054 = 5'b10110;
    assign _3055 = _2908 == _3054;
    assign _3056 = _2905 & _3055;
    always @(posedge _390) begin
        if (_388)
            _3057 <= _1349;
        else
            if (_3056)
                _3057 <= _217;
    end
    assign _3048 = 5'b10101;
    assign _3049 = _2908 == _3048;
    assign _3050 = _2905 & _3049;
    always @(posedge _390) begin
        if (_388)
            _3051 <= _1349;
        else
            if (_3050)
                _3051 <= _217;
    end
    assign _3042 = 5'b10100;
    assign _3043 = _2908 == _3042;
    assign _3044 = _2905 & _3043;
    always @(posedge _390) begin
        if (_388)
            _3045 <= _1349;
        else
            if (_3044)
                _3045 <= _217;
    end
    assign _3036 = 5'b10011;
    assign _3037 = _2908 == _3036;
    assign _3038 = _2905 & _3037;
    always @(posedge _390) begin
        if (_388)
            _3039 <= _1349;
        else
            if (_3038)
                _3039 <= _217;
    end
    assign _3030 = 5'b10010;
    assign _3031 = _2908 == _3030;
    assign _3032 = _2905 & _3031;
    always @(posedge _390) begin
        if (_388)
            _3033 <= _1349;
        else
            if (_3032)
                _3033 <= _217;
    end
    assign _3024 = 5'b10001;
    assign _3025 = _2908 == _3024;
    assign _3026 = _2905 & _3025;
    always @(posedge _390) begin
        if (_388)
            _3027 <= _1349;
        else
            if (_3026)
                _3027 <= _217;
    end
    assign _3018 = 5'b10000;
    assign _3019 = _2908 == _3018;
    assign _3020 = _2905 & _3019;
    always @(posedge _390) begin
        if (_388)
            _3021 <= _1349;
        else
            if (_3020)
                _3021 <= _217;
    end
    assign _3012 = 5'b01111;
    assign _3013 = _2908 == _3012;
    assign _3014 = _2905 & _3013;
    always @(posedge _390) begin
        if (_388)
            _3015 <= _1349;
        else
            if (_3014)
                _3015 <= _217;
    end
    assign _3006 = 5'b01110;
    assign _3007 = _2908 == _3006;
    assign _3008 = _2905 & _3007;
    always @(posedge _390) begin
        if (_388)
            _3009 <= _1349;
        else
            if (_3008)
                _3009 <= _217;
    end
    assign _3000 = 5'b01101;
    assign _3001 = _2908 == _3000;
    assign _3002 = _2905 & _3001;
    always @(posedge _390) begin
        if (_388)
            _3003 <= _1349;
        else
            if (_3002)
                _3003 <= _217;
    end
    assign _2994 = 5'b01100;
    assign _2995 = _2908 == _2994;
    assign _2996 = _2905 & _2995;
    always @(posedge _390) begin
        if (_388)
            _2997 <= _1349;
        else
            if (_2996)
                _2997 <= _217;
    end
    assign _2988 = 5'b01011;
    assign _2989 = _2908 == _2988;
    assign _2990 = _2905 & _2989;
    always @(posedge _390) begin
        if (_388)
            _2991 <= _1349;
        else
            if (_2990)
                _2991 <= _217;
    end
    assign _2982 = 5'b01010;
    assign _2983 = _2908 == _2982;
    assign _2984 = _2905 & _2983;
    always @(posedge _390) begin
        if (_388)
            _2985 <= _1349;
        else
            if (_2984)
                _2985 <= _217;
    end
    assign _2976 = 5'b01001;
    assign _2977 = _2908 == _2976;
    assign _2978 = _2905 & _2977;
    always @(posedge _390) begin
        if (_388)
            _2979 <= _1349;
        else
            if (_2978)
                _2979 <= _217;
    end
    assign _2970 = 5'b01000;
    assign _2971 = _2908 == _2970;
    assign _2972 = _2905 & _2971;
    always @(posedge _390) begin
        if (_388)
            _2973 <= _1349;
        else
            if (_2972)
                _2973 <= _217;
    end
    assign _2964 = 5'b00111;
    assign _2965 = _2908 == _2964;
    assign _2966 = _2905 & _2965;
    always @(posedge _390) begin
        if (_388)
            _2967 <= _1349;
        else
            if (_2966)
                _2967 <= _217;
    end
    assign _2958 = 5'b00110;
    assign _2959 = _2908 == _2958;
    assign _2960 = _2905 & _2959;
    always @(posedge _390) begin
        if (_388)
            _2961 <= _1349;
        else
            if (_2960)
                _2961 <= _217;
    end
    assign _2952 = 5'b00101;
    assign _2953 = _2908 == _2952;
    assign _2954 = _2905 & _2953;
    always @(posedge _390) begin
        if (_388)
            _2955 <= _1349;
        else
            if (_2954)
                _2955 <= _217;
    end
    assign _2946 = 5'b00100;
    assign _2947 = _2908 == _2946;
    assign _2948 = _2905 & _2947;
    always @(posedge _390) begin
        if (_388)
            _2949 <= _1349;
        else
            if (_2948)
                _2949 <= _217;
    end
    assign _2940 = 5'b00011;
    assign _2941 = _2908 == _2940;
    assign _2942 = _2905 & _2941;
    always @(posedge _390) begin
        if (_388)
            _2943 <= _1349;
        else
            if (_2942)
                _2943 <= _217;
    end
    assign _2934 = 5'b00010;
    assign _2935 = _2908 == _2934;
    assign _2936 = _2905 & _2935;
    always @(posedge _390) begin
        if (_388)
            _2937 <= _1349;
        else
            if (_2936)
                _2937 <= _217;
    end
    assign _2929 = _2908 == _2505;
    assign _2930 = _2905 & _2929;
    always @(posedge _390) begin
        if (_388)
            _2931 <= _1349;
        else
            if (_2930)
                _2931 <= _217;
    end
    assign _2910 = _2908 + _2505;
    assign _2911 = _2905 ? _2910 : _2908;
    assign _125 = _2911;
    always @(posedge _390) begin
        if (_388)
            _2908 <= _2503;
        else
            _2908 <= _125;
    end
    assign _2923 = _2908 == _2503;
    assign _2924 = _2905 & _2923;
    always @(posedge _390) begin
        if (_388)
            _2925 <= _1349;
        else
            if (_2924)
                _2925 <= _217;
    end
    assign _2918 = _2916 + _2505;
    assign _2919 = _2913 ? _2918 : _2916;
    assign _126 = _2919;
    always @(posedge _390) begin
        if (_388)
            _2916 <= _2503;
        else
            _2916 <= _126;
    end
    always @* begin
        case (_2916)
        0:
            _3112 <= _2925;
        1:
            _3112 <= _2931;
        2:
            _3112 <= _2937;
        3:
            _3112 <= _2943;
        4:
            _3112 <= _2949;
        5:
            _3112 <= _2955;
        6:
            _3112 <= _2961;
        7:
            _3112 <= _2967;
        8:
            _3112 <= _2973;
        9:
            _3112 <= _2979;
        10:
            _3112 <= _2985;
        11:
            _3112 <= _2991;
        12:
            _3112 <= _2997;
        13:
            _3112 <= _3003;
        14:
            _3112 <= _3009;
        15:
            _3112 <= _3015;
        16:
            _3112 <= _3021;
        17:
            _3112 <= _3027;
        18:
            _3112 <= _3033;
        19:
            _3112 <= _3039;
        20:
            _3112 <= _3045;
        21:
            _3112 <= _3051;
        22:
            _3112 <= _3057;
        23:
            _3112 <= _3063;
        24:
            _3112 <= _3069;
        25:
            _3112 <= _3075;
        26:
            _3112 <= _3081;
        27:
            _3112 <= _3087;
        28:
            _3112 <= _3093;
        29:
            _3112 <= _3099;
        30:
            _3112 <= _3105;
        default:
            _3112 <= _3111;
        endcase
    end
    assign _3113 = 32'b00000000000000000000000000000001;
    assign _3114 = ts_reg + _3113;
    assign _130 = _3114;
    always @(posedge _390) begin
        if (_388)
            ts_reg <= _2523;
        else
            ts_reg <= _130;
    end
    assign _3116 = 2'b00;
    assign _2825 = { _2480,
                     f_unexp_now };
    assign _2827 = f_amb_now ? _3116 : _2825;
    always @(posedge _390) begin
        if (_388)
            _3117 <= _3116;
        else
            _3117 <= _2827;
    end
    always @(posedge _390) begin
        if (_388)
            _3120 <= _1192;
        else
            _3120 <= f_viol_now;
    end
    always @(posedge _390) begin
        if (_388)
            _3123 <= _3116;
        else
            _3123 <= f_winner;
    end
    always @(posedge _390) begin
        if (_388)
            _3126 <= _1192;
        else
            _3126 <= _1316;
    end
    assign _3127 = _820[60:60];
    assign _3128 = f_in_eval & _3127;
    assign _3129 = ~ _1374;
    assign _3270 = _143 & _3269;
    assign _3271 = ~ _3270;
    assign _3151 = _820[23:16];
    assign _3149 = _837[86:79];
    assign _3148 = _831[86:79];
    assign _3147 = _825[86:79];
    assign _3146 = _428[86:79];
    always @* begin
        case (f_winner)
        0:
            _3150 <= _3146;
        1:
            _3150 <= _3147;
        2:
            _3150 <= _3148;
        default:
            _3150 <= _3149;
        endcase
    end
    assign _3152 = _2212 ? _3151 : _3150;
    assign _3153 = _3152 & _3143;
    assign _3144 = ~ _3143;
    assign _3145 = f_poe & _3144;
    assign _3154 = _3145 | _3153;
    assign _3188 = _3154 | _3187;
    assign _3189 = _3133 ? _3188 : f_poe;
    assign _3191 = _397 ? _1349 : _3189;
    assign _3193 = _2418 ? _1349 : _3191;
    assign _140 = _3193;
    always @(posedge _390) begin
        if (_388)
            f_poe <= _1349;
        else
            f_poe <= _140;
    end
    assign _3272 = f_poe & _3271;
    assign _143 = host_open_drain;
    assign _5179 = ~ _143;
    assign _3267 = f_lane1_out & _3261;
    assign _3266 = ~ f_lane1_out;
    assign _3264 = ~ f_lane0_out;
    assign _3265 = _3264 & _3261;
    assign _3263 = f_lane0_out & _3261;
    assign _3262 = ~ f_lane0_out;
    assign _3261 = f_pout[0:0];
    assign _3260 = _407[2:0];
    always @* begin
        case (_3260)
        0:
            _3268 <= _3261;
        1:
            _3268 <= f_lane0_out;
        2:
            _3268 <= _3262;
        3:
            _3268 <= _3263;
        4:
            _3268 <= _3265;
        5:
            _3268 <= f_lane1_out;
        6:
            _3268 <= _3266;
        default:
            _3268 <= _3267;
        endcase
    end
    assign _3258 = f_lane1_out & _3252;
    assign _3257 = ~ f_lane1_out;
    assign _3255 = ~ f_lane0_out;
    assign _3256 = _3255 & _3252;
    assign _3254 = f_lane0_out & _3252;
    assign _3253 = ~ f_lane0_out;
    assign _3252 = f_pout[1:1];
    assign _3251 = _407[5:3];
    always @* begin
        case (_3251)
        0:
            _3259 <= _3252;
        1:
            _3259 <= f_lane0_out;
        2:
            _3259 <= _3253;
        3:
            _3259 <= _3254;
        4:
            _3259 <= _3256;
        5:
            _3259 <= f_lane1_out;
        6:
            _3259 <= _3257;
        default:
            _3259 <= _3258;
        endcase
    end
    assign _3249 = f_lane1_out & _3243;
    assign _3248 = ~ f_lane1_out;
    assign _3246 = ~ f_lane0_out;
    assign _3247 = _3246 & _3243;
    assign _3245 = f_lane0_out & _3243;
    assign _3244 = ~ f_lane0_out;
    assign _3243 = f_pout[2:2];
    assign _3242 = _407[8:6];
    always @* begin
        case (_3242)
        0:
            _3250 <= _3243;
        1:
            _3250 <= f_lane0_out;
        2:
            _3250 <= _3244;
        3:
            _3250 <= _3245;
        4:
            _3250 <= _3247;
        5:
            _3250 <= f_lane1_out;
        6:
            _3250 <= _3248;
        default:
            _3250 <= _3249;
        endcase
    end
    assign _3240 = f_lane1_out & _3234;
    assign _3239 = ~ f_lane1_out;
    assign _3237 = ~ f_lane0_out;
    assign _3238 = _3237 & _3234;
    assign _3236 = f_lane0_out & _3234;
    assign _3235 = ~ f_lane0_out;
    assign _3234 = f_pout[3:3];
    assign _3233 = _407[11:9];
    always @* begin
        case (_3233)
        0:
            _3241 <= _3234;
        1:
            _3241 <= f_lane0_out;
        2:
            _3241 <= _3235;
        3:
            _3241 <= _3236;
        4:
            _3241 <= _3238;
        5:
            _3241 <= f_lane1_out;
        6:
            _3241 <= _3239;
        default:
            _3241 <= _3240;
        endcase
    end
    assign _3231 = f_lane1_out & _3225;
    assign _3230 = ~ f_lane1_out;
    assign _3228 = ~ f_lane0_out;
    assign _3229 = _3228 & _3225;
    assign _3227 = f_lane0_out & _3225;
    assign _3226 = ~ f_lane0_out;
    assign _3225 = f_pout[4:4];
    assign _3224 = _407[14:12];
    always @* begin
        case (_3224)
        0:
            _3232 <= _3225;
        1:
            _3232 <= f_lane0_out;
        2:
            _3232 <= _3226;
        3:
            _3232 <= _3227;
        4:
            _3232 <= _3229;
        5:
            _3232 <= f_lane1_out;
        6:
            _3232 <= _3230;
        default:
            _3232 <= _3231;
        endcase
    end
    assign _3222 = f_lane1_out & _3216;
    assign _3221 = ~ f_lane1_out;
    assign _3219 = ~ f_lane0_out;
    assign _3220 = _3219 & _3216;
    assign _3218 = f_lane0_out & _3216;
    assign _3217 = ~ f_lane0_out;
    assign _3216 = f_pout[5:5];
    assign _3215 = _407[17:15];
    always @* begin
        case (_3215)
        0:
            _3223 <= _3216;
        1:
            _3223 <= f_lane0_out;
        2:
            _3223 <= _3217;
        3:
            _3223 <= _3218;
        4:
            _3223 <= _3220;
        5:
            _3223 <= f_lane1_out;
        6:
            _3223 <= _3221;
        default:
            _3223 <= _3222;
        endcase
    end
    assign _3213 = f_lane1_out & _3207;
    assign _3212 = ~ f_lane1_out;
    assign _3210 = ~ f_lane0_out;
    assign _3211 = _3210 & _3207;
    assign _3209 = f_lane0_out & _3207;
    assign _3208 = ~ f_lane0_out;
    assign _3207 = f_pout[6:6];
    assign _3206 = _407[20:18];
    always @* begin
        case (_3206)
        0:
            _3214 <= _3207;
        1:
            _3214 <= f_lane0_out;
        2:
            _3214 <= _3208;
        3:
            _3214 <= _3209;
        4:
            _3214 <= _3211;
        5:
            _3214 <= f_lane1_out;
        6:
            _3214 <= _3212;
        default:
            _3214 <= _3213;
        endcase
    end
    assign _3204 = f_lane1_out & _3198;
    assign _3203 = ~ f_lane1_out;
    assign _3201 = ~ f_lane0_out;
    assign _3202 = _3201 & _3198;
    assign _3200 = f_lane0_out & _3198;
    assign _3199 = ~ f_lane0_out;
    assign _5171 = { _5169,
                     _5168 };
    assign _5168 = _717[0:0];
    assign _5169 = { _5168,
                     _5168 };
    assign _5170 = { _5169,
                     _5169 };
    assign _5172 = { _5170,
                     _5171 };
    assign _5173 = { _5172,
                     _5168 };
    assign _5174 = _5173 & _3187;
    assign _3185 = _3181 & _3179;
    assign _3184 = _3181 & _3177;
    assign _3183 = _3181 & _3174;
    assign _3181 = ~ _3168;
    assign _3182 = _3181 & _3171;
    assign _3179 = _3176 & _3173;
    assign _3180 = _3168 & _3179;
    assign _3176 = ~ _3169;
    assign _3177 = _3176 & _3170;
    assign _3178 = _3168 & _3177;
    assign _3173 = ~ _3170;
    assign _3174 = _3169 & _3173;
    assign _3175 = _3168 & _3174;
    assign _3170 = _3167[0:0];
    assign _3169 = _3167[1:1];
    assign _3171 = _3169 & _3170;
    assign _3168 = _3167[2:2];
    assign _3172 = _3168 & _3171;
    assign _3186 = { _3172,
                     _3175,
                     _3178,
                     _3180,
                     _3182,
                     _3183,
                     _3184,
                     _3185 };
    assign _3155 = ~ _2212;
    assign _3161 = _3155 & _3160;
    assign _3187 = _3161 ? _3186 : _1349;
    assign _5166 = ~ _3187;
    assign _5162 = _820[15:8];
    assign _5160 = _837[78:71];
    assign _5159 = _831[78:71];
    assign _5158 = _825[78:71];
    assign _5157 = _428[78:71];
    always @* begin
        case (f_winner)
        0:
            _5161 <= _5157;
        1:
            _5161 <= _5158;
        2:
            _5161 <= _5159;
        default:
            _5161 <= _5160;
        endcase
    end
    assign _5163 = _2212 ? _5162 : _5161;
    assign _5164 = _5163 & _3143;
    assign _3142 = _820[7:0];
    assign _3140 = _837[70:63];
    assign _3139 = _831[70:63];
    assign _3138 = _825[70:63];
    assign _3137 = _428[70:63];
    always @* begin
        case (f_winner)
        0:
            _3141 <= _3137;
        1:
            _3141 <= _3138;
        2:
            _3141 <= _3139;
        default:
            _3141 <= _3140;
        endcase
    end
    assign _3143 = _2212 ? _3142 : _3141;
    assign _5155 = ~ _3143;
    assign _5156 = f_pout & _5155;
    assign _5165 = _5156 | _5164;
    assign _5167 = _5165 & _5166;
    assign _5175 = _5167 | _5174;
    assign _3131 = _768 == _3116;
    assign _3132 = _3131 | _770;
    assign _3133 = _2213 & _3132;
    assign _5176 = _3133 ? _5175 : f_pout;
    assign _2358 = { gnd,
                     _153 };
    assign _2359 = _2358 < _1437;
    assign _2356 = { gnd,
                     _151 };
    assign _2357 = _2356 < _1437;
    assign _2360 = _2357 & _2359;
    assign _145 = host_crc_expect;
    assign _5148 = 32'b11111111111111111111111111111111;
    assign _3384 = 32'b11101101101110001000001100100000;
    assign _3382 = _3376[31:1];
    assign _3383 = { _1192,
                     _3382 };
    assign _3385 = _3383 ^ _3384;
    assign _3379 = _3376[31:1];
    assign _3380 = { _1192,
                     _3379 };
    assign _3372 = _3366[31:1];
    assign _3373 = { _1192,
                     _3372 };
    assign _3375 = _3373 ^ _3384;
    assign _3369 = _3366[31:1];
    assign _3370 = { _1192,
                     _3369 };
    assign _3362 = _3356[31:1];
    assign _3363 = { _1192,
                     _3362 };
    assign _3365 = _3363 ^ _3384;
    assign _3359 = _3356[31:1];
    assign _3360 = { _1192,
                     _3359 };
    assign _3352 = _3346[31:1];
    assign _3353 = { _1192,
                     _3352 };
    assign _3355 = _3353 ^ _3384;
    assign _3349 = _3346[31:1];
    assign _3350 = { _1192,
                     _3349 };
    assign _3342 = _3336[31:1];
    assign _3343 = { _1192,
                     _3342 };
    assign _3345 = _3343 ^ _3384;
    assign _3339 = _3336[31:1];
    assign _3340 = { _1192,
                     _3339 };
    assign _3332 = _3326[31:1];
    assign _3333 = { _1192,
                     _3332 };
    assign _3335 = _3333 ^ _3384;
    assign _3329 = _3326[31:1];
    assign _3330 = { _1192,
                     _3329 };
    assign _3322 = _3316[31:1];
    assign _3323 = { _1192,
                     _3322 };
    assign _3325 = _3323 ^ _3384;
    assign _3319 = _3316[31:1];
    assign _3320 = { _1192,
                     _3319 };
    assign _3312 = _3306[31:1];
    assign _3313 = { _1192,
                     _3312 };
    assign _3315 = _3313 ^ _3384;
    assign _3309 = _3306[31:1];
    assign _3310 = { _1192,
                     _3309 };
    assign _3303 = _382[127:120];
    assign _3302 = _382[119:112];
    assign _3301 = _382[111:104];
    assign _3300 = _382[103:96];
    assign _3299 = _382[95:88];
    assign _3298 = _382[87:80];
    assign _3297 = _382[79:72];
    assign _3296 = _382[71:64];
    assign _3295 = _382[63:56];
    assign _3294 = _382[55:48];
    assign _3293 = _382[47:40];
    assign _3292 = _382[39:32];
    assign _3291 = _382[31:24];
    assign _3290 = _382[23:16];
    assign _3289 = _382[15:8];
    assign _3288 = _382[7:0];
    assign _3285 = 13'b0000000000001;
    assign _3286 = f_sw_cnt - _3285;
    assign _3287 = _3286[3:0];
    always @* begin
        case (_3287)
        0:
            _3304 <= _3288;
        1:
            _3304 <= _3289;
        2:
            _3304 <= _3290;
        3:
            _3304 <= _3291;
        4:
            _3304 <= _3292;
        5:
            _3304 <= _3293;
        6:
            _3304 <= _3294;
        7:
            _3304 <= _3295;
        8:
            _3304 <= _3296;
        9:
            _3304 <= _3297;
        10:
            _3304 <= _3298;
        11:
            _3304 <= _3299;
        12:
            _3304 <= _3300;
        13:
            _3304 <= _3301;
        14:
            _3304 <= _3302;
        default:
            _3304 <= _3303;
        endcase
    end
    assign _3284 = 24'b000000000000000000000000;
    assign _3305 = { _3284,
                     _3304 };
    assign _3282 = f_sw_cnt == _1207;
    assign _3283 = ~ _3282;
    assign _3387 = _3283 ? _3386 : _3280;
    assign _3280 = _3275 ? _5148 : _3278;
    assign _3388 = f_sweeping ? _3387 : _3280;
    assign _146 = _3388;
    always @(posedge _390) begin
        if (_388)
            _3278 <= _5148;
        else
            _3278 <= _146;
    end
    assign _3306 = _3278 ^ _3305;
    assign _3307 = _3306[0:0];
    assign _3316 = _3307 ? _3315 : _3310;
    assign _3317 = _3316[0:0];
    assign _3326 = _3317 ? _3325 : _3320;
    assign _3327 = _3326[0:0];
    assign _3336 = _3327 ? _3335 : _3330;
    assign _3337 = _3336[0:0];
    assign _3346 = _3337 ? _3345 : _3340;
    assign _3347 = _3346[0:0];
    assign _3356 = _3347 ? _3355 : _3350;
    assign _3357 = _3356[0:0];
    assign _3366 = _3357 ? _3365 : _3360;
    assign _3367 = _3366[0:0];
    assign _3376 = _3367 ? _3375 : _3370;
    assign _3377 = _3376[0:0];
    assign _3386 = _3377 ? _3385 : _3380;
    assign _5149 = _3386 ^ _5148;
    assign f_sw_match = _5149 == _145;
    assign _5151 = f_sw_last ? f_sw_match : _5147;
    assign _5153 = _5135 ? _1192 : _5151;
    assign _5142 = f_store_we | _149;
    assign _5143 = _5142 | _4393;
    assign _5145 = _5143 ? _1192 : f_image_valid;
    assign _5147 = _3275 ? _1192 : _5145;
    assign _3392 = f_sw_cnt + _3285;
    assign _3390 = _3275 ? _1207 : f_sw_cnt;
    assign _3393 = f_sweeping ? _3392 : _3390;
    assign _147 = _3393;
    always @(posedge _390) begin
        if (_388)
            f_sw_cnt <= _1207;
        else
            f_sw_cnt <= _147;
    end
    assign f_sw_last = f_sw_cnt == _1439;
    assign _5138 = f_sw_last ? _1192 : _5131;
    assign _149 = host_crc_expect_we;
    assign _5132 = _404 | _298;
    assign _5133 = _5132 | _149;
    assign _5134 = _5133 | _4393;
    assign _5135 = f_sweeping & _5134;
    assign _5140 = _5135 ? _1192 : _5138;
    assign _3274 = ~ f_sweeping;
    assign _5124 = _2212 ? _1341 : _412;
    assign _5120 = _3409 ? _1340 : _412;
    assign _2492 = 2'b11;
    assign _5111 = f_policy == _2492;
    assign _5113 = _5111 ? _3116 : _412;
    assign _5110 = f_policy == _1341;
    assign _5115 = _5110 ? _1340 : _5113;
    assign _5109 = f_policy == _3116;
    assign _5117 = _5109 ? _3116 : _5115;
    assign _5118 = f_viol_now ? _5117 : _412;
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
    assign _5094 = f_beat + _2083;
    assign _1323 = 6'b000000;
    assign _151 = host_start_loc;
    assign _3410 = _3409 ? _3407 : _1324;
    assign _153 = host_recover_loc;
    assign _3397 = _2418 ? _153 : _3396;
    assign _154 = _3397;
    always @(posedge _390) begin
        if (_388)
            _3396 <= _1323;
        else
            _3396 <= _154;
    end
    assign _3400 = f_policy == _1341;
    assign _3401 = _3400 ? _3396 : _1324;
    assign _3402 = f_viol_now ? _3401 : _1324;
    assign _3411 = _1316 ? _3410 : _3402;
    assign _3398 = _412 == _1341;
    assign _3412 = _3398 ? _3411 : _1324;
    assign _3413 = _2418 ? _151 : _3412;
    assign _155 = _3413;
    always @(posedge _390) begin
        if (_388)
            _1324 <= _1323;
        else
            _1324 <= _155;
    end
    assign _3406 = _837[110:105];
    assign _3405 = _831[110:105];
    assign _3404 = _825[110:105];
    assign _3403 = _428[110:105];
    always @* begin
        case (f_winner)
        0:
            _3407 <= _3403;
        1:
            _3407 <= _3404;
        2:
            _3407 <= _3405;
        default:
            _3407 <= _3406;
        endcase
    end
    assign _3408 = _3407 == _1324;
    assign _3409 = ~ _3408;
    assign _5090 = _3409 ? _1200 : f_beat;
    assign _5085 = f_policy == _1341;
    assign _5087 = _5085 ? _1200 : f_beat;
    assign _2483 = f_changed_all & f_watch;
    assign _2485 = _2483 == _1349;
    assign _2486 = ~ _2485;
    assign _2481 = ~ _1316;
    assign _2482 = f_in_eval & _2481;
    assign f_unexp_now = _2482 & _2486;
    assign _3417 = ~ f_amb_now;
    assign _3418 = _2480 & _3417;
    assign _3420 = _3418 ? _2332 : _3416;
    assign _3421 = _1316 ? _3416 : _3420;
    assign _3416 = _2213 ? _1192 : _2478;
    assign _3414 = _412 == _1341;
    assign _3422 = _3414 ? _3421 : _3416;
    assign _156 = _3422;
    always @(posedge _390) begin
        if (_388)
            _2478 <= _1192;
        else
            _2478 <= _156;
    end
    assign _2479 = ~ _2478;
    assign _5076 = 16'b0000000000000001;
    assign _5077 = _463 + _5076;
    assign _5073 = _463 == _1189;
    assign _5074 = ~ _5073;
    assign _5075 = _5034 & _5074;
    assign _5078 = _5075 ? _5077 : _463;
    assign _5018 = _820[26:24];
    assign _5016 = _837[93:91];
    assign _5015 = _831[93:91];
    assign _5014 = _825[93:91];
    assign _5013 = _428[93:91];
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
    assign _1132 = f_fire2 ? _1341 : _2492;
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
    assign _3427 = _448 & f_chg_now;
    assign _3428 = _813 | _3427;
    assign _3424 = _412 == _1341;
    assign _3426 = _3424 ? _1349 : _813;
    assign _3423 = _412 == _1340;
    assign _3429 = _3423 ? _3428 : _3426;
    assign _3431 = _2418 ? _1349 : _3429;
    assign _157 = _3431;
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
    assign _3432 = _2418 ? _159 : _768;
    assign _160 = _3432;
    always @(posedge _390) begin
        if (_388)
            _768 <= _3116;
        else
            _768 <= _160;
    end
    assign _770 = _768 == _1341;
    assign _947 = ~ _770;
    assign _984 = _947 | _983;
    assign _944 = _825[62:62];
    assign _3436 = _2125 ? _2332 : _3434;
    assign _3434 = _2109 ? _2332 : _761;
    assign _3437 = _1864 ? _3436 : _3434;
    assign _3439 = _2094 ? _1192 : _3437;
    assign _3441 = _2092 ? _1192 : _3439;
    assign _161 = _3441;
    always @(posedge _390) begin
        if (_388)
            _761 <= _1192;
        else
            _761 <= _161;
    end
    assign _3448 = _3447 ^ _166;
    assign _3449 = _3448 & _164;
    assign _3451 = _3449 == _1299;
    assign _3442 = ~ _269;
    assign _3452 = _3442 & _3451;
    assign _3454 = _3452 ? _2332 : _758;
    assign _3455 = _1873 ? _3454 : _758;
    assign _3456 = _2125 ? _758 : _3455;
    assign _3457 = _1864 ? _3456 : _758;
    assign _3459 = _2094 ? _1192 : _3457;
    assign _3461 = _2092 ? _1192 : _3459;
    assign _162 = _3461;
    always @(posedge _390) begin
        if (_388)
            _758 <= _1192;
        else
            _758 <= _162;
    end
    assign _164 = host_lane1_sync_mask;
    assign _166 = host_lane1_sync;
    assign _3499 = g_crc[31:16];
    assign _3500 = _3499 ^ _166;
    assign _3501 = _3500 & _164;
    assign _3503 = _3501 == _1299;
    assign _3474 = _1967 == _3473;
    assign _3475 = ~ _3474;
    assign _3477 = _3468 ? _3476 : g_crc_bad;
    assign _3478 = _1873 ? _3477 : g_crc_bad;
    assign _3479 = _2125 ? g_crc_bad : _3478;
    assign _3480 = _1864 ? _3479 : g_crc_bad;
    assign _3482 = _2094 ? _1192 : _3480;
    assign _167 = _3482;
    always @(posedge _390) begin
        if (_388)
            g_crc_bad <= _1192;
        else
            g_crc_bad <= _167;
    end
    assign _3476 = g_crc_bad | _3475;
    assign _3493 = ~ _3476;
    assign _3491 = 6'b000001;
    assign _3492 = g_left == _3491;
    assign _3494 = _3492 ? _3493 : _755;
    assign _3495 = _3468 ? _3494 : _755;
    assign _3496 = _1873 ? _3495 : _755;
    assign _3497 = _2125 ? _755 : _3496;
    assign _3498 = _1864 ? _3497 : _755;
    assign _3486 = ~ _2092;
    assign _3484 = ~ _2094;
    assign _3483 = _1903 & _269;
    assign _3485 = _3483 & _3484;
    assign _3487 = _3485 & _3486;
    assign _168 = _3487;
    always @(posedge _390) begin
        if (_388)
            g_resid_chk <= _1192;
        else
            g_resid_chk <= _168;
    end
    assign _3504 = g_resid_chk ? _3503 : _3498;
    assign _3506 = _2094 ? _1192 : _3504;
    assign _3508 = _2092 ? _1192 : _3506;
    assign _169 = _3508;
    always @(posedge _390) begin
        if (_388)
            _755 <= _1192;
        else
            _755 <= _169;
    end
    assign _3512 = _2082 ? _2332 : _3510;
    assign _3510 = _2066 ? _2332 : _747;
    assign _3513 = _1664 ? _3512 : _3510;
    assign _3515 = _2051 ? _1192 : _3513;
    assign _3517 = _2049 ? _1192 : _3515;
    assign _170 = _3517;
    always @(posedge _390) begin
        if (_388)
            _747 <= _1192;
        else
            _747 <= _170;
    end
    assign _3524 = _3523 ^ _175;
    assign _3525 = _3524 & _173;
    assign _3527 = _3525 == _1299;
    assign _3518 = ~ _328;
    assign _3528 = _3518 & _3527;
    assign _3530 = _3528 ? _2332 : _744;
    assign _3531 = _1673 ? _3530 : _744;
    assign _3532 = _2082 ? _744 : _3531;
    assign _3533 = _1664 ? _3532 : _744;
    assign _3535 = _2051 ? _1192 : _3533;
    assign _3537 = _2049 ? _1192 : _3535;
    assign _171 = _3537;
    always @(posedge _390) begin
        if (_388)
            _744 <= _1192;
        else
            _744 <= _171;
    end
    assign _173 = host_lane0_sync_mask;
    assign _175 = host_lane0_sync;
    assign _3575 = g_crc_0[31:16];
    assign _3576 = _3575 ^ _175;
    assign _3577 = _3576 & _173;
    assign _3579 = _3577 == _1299;
    assign _3550 = _1767 == _3549;
    assign _3551 = ~ _3550;
    assign _3553 = _3544 ? _3552 : g_crc_bad_0;
    assign _3554 = _1673 ? _3553 : g_crc_bad_0;
    assign _3555 = _2082 ? g_crc_bad_0 : _3554;
    assign _3556 = _1664 ? _3555 : g_crc_bad_0;
    assign _3558 = _2051 ? _1192 : _3556;
    assign _176 = _3558;
    always @(posedge _390) begin
        if (_388)
            g_crc_bad_0 <= _1192;
        else
            g_crc_bad_0 <= _176;
    end
    assign _3552 = g_crc_bad_0 | _3551;
    assign _3569 = ~ _3552;
    assign _3568 = g_left_0 == _3491;
    assign _3570 = _3568 ? _3569 : _741;
    assign _3571 = _3544 ? _3570 : _741;
    assign _3572 = _1673 ? _3571 : _741;
    assign _3573 = _2082 ? _741 : _3572;
    assign _3574 = _1664 ? _3573 : _741;
    assign _3562 = ~ _2049;
    assign _3560 = ~ _2051;
    assign _3559 = _1703 & _328;
    assign _3561 = _3559 & _3560;
    assign _3563 = _3561 & _3562;
    assign _177 = _3563;
    always @(posedge _390) begin
        if (_388)
            g_resid_chk_0 <= _1192;
        else
            g_resid_chk_0 <= _177;
    end
    assign _3580 = g_resid_chk_0 ? _3579 : _3574;
    assign _3582 = _2051 ? _1192 : _3580;
    assign _3584 = _2049 ? _1192 : _3582;
    assign _178 = _3584;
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
    assign _3589 = _729[10:10];
    assign _3588 = _729[12:12];
    assign _3590 = _3588 ^ _3589;
    assign _3587 = _729[13:13];
    assign _3591 = _3587 ^ _3590;
    assign _3586 = _729[15:15];
    assign _3592 = _3586 ^ _3591;
    assign _3585 = _729[14:0];
    assign _3593 = { _3585,
                     _3592 };
    assign _181 = _3593;
    always @(posedge _390) begin
        if (_388)
            _729 <= _728;
        else
            _729 <= _181;
    end
    assign _730 = _729[0:0];
    assign _725 = 6'b100000;
    assign _3606 = _185 + _3491;
    assign _3604 = _185 - _3491;
    assign _3607 = _2905 ? _3606 : _3604;
    assign _2903 = _185 == _1323;
    assign _2912 = ~ _2903;
    assign _183 = host_rx_pop;
    assign _2913 = _183 & _2912;
    assign _2904 = ~ _726;
    assign _3600 = ~ _3599;
    assign _3596 = _2209 | f_eng_push;
    assign _3594 = _2170 | _2173;
    assign _3595 = _2138 | _3594;
    assign _3597 = _3595 | _3596;
    assign _3601 = _3597 & _3600;
    assign f_rx_push = _3601;
    assign _2905 = f_rx_push & _2904;
    assign _3602 = _2905 ^ _2913;
    assign _3608 = _3602 ? _3607 : _185;
    always @(posedge _390) begin
        if (_388)
            _3611 <= _1323;
        else
            _3611 <= _3608;
    end
    assign _185 = _3611;
    assign _726 = _185 == _725;
    assign _722 = _721[0:0];
    assign _4829 = _717[7:1];
    assign _4830 = { vdd,
                     _4829 };
    assign _4827 = _4819[7:7];
    assign _4826 = _4819[6:6];
    assign _4825 = _4819[5:5];
    assign _4824 = _4819[4:4];
    assign _4823 = _4819[3:3];
    assign _4822 = _4819[2:2];
    assign _4821 = _4819[1:1];
    assign _4820 = _4819[0:0];
    assign _4828 = { _4820,
                     _4821,
                     _4822,
                     _4823,
                     _4824,
                     _4825,
                     _4826,
                     _4827 };
    assign _4812 = _367 + _3491;
    assign _4810 = _367 - _3491;
    assign _4813 = _3627 ? _4812 : _4810;
    assign _2140 = _367 == _725;
    assign _3626 = ~ _2140;
    assign _3623 = ~ _365;
    assign _187 = host_tx_push;
    assign _3624 = _187 & _3623;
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
    assign _4799 = ~ _357;
    assign _4800 = _361 & _4799;
    assign _4801 = _4800 | _1708;
    assign _4804 = _4801 ? _1340 : _1341;
    assign _4792 = ~ _1729;
    assign _4793 = _1721 & _4792;
    assign _4794 = _738 | _4793;
    assign _4795 = _4794 | _4784;
    assign _4797 = _4795 ? _1341 : _4791;
    assign _4778 = g_run_0 + _2083;
    assign _4775 = g_run_0 + _2083;
    assign _4771 = vdd == g_last_0;
    assign _4769 = g_run_0 == _1200;
    assign _4770 = ~ _4769;
    assign _4772 = _4770 & _4771;
    assign _4776 = _4772 ? _4775 : _2083;
    assign _4767 = _340 == _1341;
    assign _4779 = _4767 ? _4778 : _4776;
    assign _4780 = _4779 == _195;
    assign _4761 = g_run_0 + _2083;
    assign _4757 = gnd == g_last_0;
    assign _4755 = g_run_0 == _1200;
    assign _4756 = ~ _4755;
    assign _4758 = _4756 & _4757;
    assign _4762 = _4758 ? _4761 : _2083;
    assign _4753 = _340 == _1341;
    assign _4764 = _4753 ? _1200 : _4762;
    assign _4765 = _4764 == _195;
    assign _4781 = _1767 ? _4780 : _4765;
    assign _4782 = _1667 & _4781;
    assign _4783 = ~ _4782;
    assign _4749 = g_left_0 == _3491;
    assign _4747 = g_left_0 == _1323;
    assign _4750 = _3544 ? _4749 : _4747;
    assign _4742 = g_cnt_0 + _5076;
    assign _4743 = _4742 == _1686;
    assign _4740 = g_cnt_0 == _1686;
    assign _4744 = _1688 ? _4743 : _4740;
    assign _4738 = ~ _2082;
    assign _4739 = _1664 & _4738;
    assign _4745 = _4739 & _4744;
    assign _4751 = _4745 & _4750;
    assign _4784 = _4751 & _4783;
    assign _4786 = _4784 ? _2492 : _4737;
    assign _4788 = _2082 ? _3116 : _4786;
    assign _4734 = _1729 ? _4732 : _2492;
    assign _4728 = _1410 & _1593;
    assign _4730 = _4728 ? _1341 : g_mode_0;
    assign _4732 = _1710 ? _1341 : _4730;
    assign _4735 = _1721 ? _4734 : _4732;
    assign _3847 = _1729 ? _3846 : _3614;
    assign _3848 = _1721 ? _3847 : _3614;
    assign _188 = _3848;
    always @(posedge _390) begin
        if (_388)
            _3614 <= _1192;
        else
            _3614 <= _188;
    end
    assign _3860 = ~ _3846;
    assign _3858 = ~ f_lane0_out;
    assign _3859 = _3846 ? f_lane0_out : _3858;
    always @* begin
        case (_355)
        0:
            _3861 <= _3846;
        1:
            _3861 <= _3859;
        2:
            _3861 <= _3860;
        default:
            _3861 <= _3846;
        endcase
    end
    assign _3862 = _1729 ? _3861 : _2332;
    assign _3863 = _1721 ? _3862 : f_lane0_out;
    assign _3855 = ~ _1720;
    assign _3852 = _355 == _1341;
    assign _3849 = ~ _361;
    assign _3850 = _1412 & _3849;
    assign _3853 = _3850 & _3852;
    assign _3854 = _3853 & _1663;
    assign _3856 = _3854 & _3855;
    assign _3864 = _3856 ? _3614 : _3863;
    assign _3866 = _2066 ? _2332 : _3864;
    assign _3868 = _1705 ? _2332 : _3866;
    assign _3870 = _2051 ? _2332 : _3868;
    assign _3872 = _2049 ? _2332 : _3870;
    assign _189 = _3872;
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
    assign _1621 = { _3116,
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
    assign _1605 = { _3116,
                     _1604 };
    always @(posedge _390) begin
        if (_388)
            _1608 <= _1299;
        else
            _1608 <= _1605;
    end
    assign _4712 = ~ _1410;
    assign _4713 = _1628 & _4712;
    assign _4714 = _4713 ? _1637 : _1602;
    assign _4716 = _1598 ? _1299 : _4714;
    assign _4718 = _4716 + _5076;
    assign _3903 = _3897 == _1259;
    assign _3899 = { gnd,
                     _1637 };
    assign _3900 = _3899 == _3897;
    assign _3893 = { gnd,
                     _346 };
    always @(posedge _390) begin
        if (_388)
            _3896 <= _1259;
        else
            _3896 <= _3893;
    end
    assign _3888 = 17'b00000000000000001;
    assign _3887 = { gnd,
                     _346 };
    assign _3889 = _3887 - _3888;
    always @(posedge _390) begin
        if (_388)
            _3892 <= _1259;
        else
            _3892 <= _3889;
    end
    assign _191 = host_lane0_div_frac;
    assign _3907 = { gnd,
                     _191 };
    assign _3909 = _3908[7:0];
    assign _3910 = _3905 ? _3909 : _3881;
    assign _3911 = _3878 ? _3910 : _3881;
    assign _3913 = _2051 ? _1349 : _3911;
    assign _192 = _3913;
    always @(posedge _390) begin
        if (_388)
            _3881 <= _1349;
        else
            _3881 <= _192;
    end
    assign _3906 = { gnd,
                     _3881 };
    assign _3908 = _3906 + _3907;
    assign _3914 = _3908[8:8];
    assign _3915 = _3905 ? _3914 : _3886;
    assign _3916 = _3878 ? _3915 : _3886;
    assign _3918 = _2051 ? _1192 : _3916;
    assign _193 = _3918;
    always @(posedge _390) begin
        if (_388)
            _3886 <= _1192;
        else
            _3886 <= _193;
    end
    assign _3897 = _3886 ? _3896 : _3892;
    assign _3883 = { gnd,
                     _1602 };
    assign _3898 = _3883 == _3897;
    assign _3901 = _1630 ? _3900 : _3898;
    assign _3904 = _1598 ? _3903 : _3901;
    assign _3882 = ~ _357;
    assign _3905 = _3882 & _3904;
    assign _4720 = _3905 ? _1299 : _4718;
    assign _3877 = ~ _357;
    assign _4710 = ~ _1442;
    assign _4703 = _1422 ? _2332 : _1417;
    assign _2305 = ~ _2304;
    assign _2298 = g_bitpos_0 == _1200;
    assign _195 = host_lane0_stuff_len;
    assign _4692 = g_run_0 + _2083;
    assign _4693 = _1767 ? _4692 : _1200;
    assign _4688 = g_run_0 + _2083;
    assign _4684 = _1767 == g_last_0;
    assign _4682 = g_run_0 == _1200;
    assign _4683 = ~ _4682;
    assign _4685 = _4683 & _4684;
    assign _4689 = _4685 ? _4688 : _2083;
    assign _4680 = _340 == _1341;
    assign _4694 = _4680 ? _4693 : _4689;
    assign _4695 = _2082 ? _4678 : _4694;
    assign _4674 = g_run_0 + _2083;
    assign _4675 = _3846 ? _4674 : _1200;
    assign _4670 = g_run_0 + _2083;
    assign _4666 = _3846 == g_last_0;
    assign _4664 = g_run_0 == _1200;
    assign _4665 = ~ _4664;
    assign _4667 = _4665 & _4666;
    assign _4671 = _4667 ? _4670 : _2083;
    assign _4662 = _340 == _1341;
    assign _4676 = _4662 ? _4675 : _4671;
    assign _3934 = _3933 ? _3931 : g_lim;
    assign _3935 = g_len_cap ? _3934 : g_lim;
    assign _196 = _3935;
    always @(posedge _390) begin
        if (_388)
            g_lim <= _1349;
        else
            g_lim <= _196;
    end
    assign _1685 = { _1349,
                     g_lim };
    assign _198 = host_lane0_frame_bits;
    assign _3522 = g_sr[14:0];
    assign _3523 = { _3522,
                     _1767 };
    assign _3936 = _1673 ? _3523 : g_sr;
    assign _3937 = _2082 ? g_sr : _3936;
    assign _3938 = _1664 ? _3937 : g_sr;
    assign _3940 = _2051 ? _1299 : _3938;
    assign _199 = _3940;
    always @(posedge _390) begin
        if (_388)
            g_sr <= _1299;
        else
            g_sr <= _199;
    end
    assign _3926 = g_sr[3:0];
    assign _201 = host_lane0_len_max;
    assign _3927 = _201 < _3926;
    assign _3928 = _3927 ? _201 : _3926;
    assign _3930 = { _1192,
                     _3928,
                     _1200 };
    assign _203 = host_lane0_skip;
    assign _3924 = { _3116,
                     _203 };
    assign _3931 = _3924 + _3930;
    assign _3932 = { _1349,
                     _3931 };
    assign _3933 = _3932 < _198;
    assign _3961 = _3933 ? _2332 : g_len_known;
    assign _3947 = g_cnt_0[5:0];
    assign _3948 = _3947 == _326;
    assign _3943 = g_cnt_0[15:6];
    assign _3945 = _3943 == _1204;
    assign _3941 = ~ _328;
    assign _205 = host_lane0_len_en;
    assign _3942 = _205 & _3941;
    assign _3946 = _3942 & _3945;
    assign _3949 = _3946 & _3948;
    assign _3951 = _3949 ? _2332 : g_len_cap;
    assign _3952 = _1688 ? _3951 : g_len_cap;
    assign _3953 = _1673 ? _3952 : g_len_cap;
    assign _3954 = _2082 ? g_len_cap : _3953;
    assign _3955 = _1664 ? _3954 : g_len_cap;
    assign _3957 = g_len_cap ? _1192 : _3955;
    assign _3959 = _2051 ? _1192 : _3957;
    assign _206 = _3959;
    always @(posedge _390) begin
        if (_388)
            g_len_cap <= _1192;
        else
            g_len_cap <= _206;
    end
    assign _3962 = g_len_cap ? _3961 : g_len_known;
    assign _3964 = _2051 ? _1192 : _3962;
    assign _207 = _3964;
    always @(posedge _390) begin
        if (_388)
            g_len_known <= _1192;
        else
            g_len_known <= _207;
    end
    assign _1686 = g_len_known ? _1685 : _198;
    assign _4654 = g_cnt_0 + _5076;
    assign _4655 = _1688 ? _4654 : _4652;
    assign _4656 = _1673 ? _4655 : _4652;
    assign _4637 = _2082 ? _4636 : _1767;
    assign _3843 = _3835[7:7];
    assign _3842 = _3835[6:6];
    assign _3841 = _3835[5:5];
    assign _3840 = _3835[4:4];
    assign _3839 = _3835[3:3];
    assign _3838 = _3835[2:2];
    assign _3837 = _3835[1:1];
    assign _3833 = _3825[7:7];
    assign _3832 = _3825[6:6];
    assign _3831 = _3825[5:5];
    assign _3830 = _3825[4:4];
    assign _3829 = _3825[3:3];
    assign _3828 = _3825[2:2];
    assign _3827 = _3825[1:1];
    assign _3987 = _382[127:120];
    assign _3986 = _382[119:112];
    assign _3985 = _382[111:104];
    assign _3984 = _382[103:96];
    assign _3983 = _382[95:88];
    assign _3982 = _382[87:80];
    assign _3981 = _382[79:72];
    assign _3980 = _382[71:64];
    assign _3979 = _382[63:56];
    assign _3978 = _382[55:48];
    assign _3977 = _382[47:40];
    assign _3976 = _382[39:32];
    assign _3975 = _382[31:24];
    assign _3974 = _382[23:16];
    assign _3973 = _382[15:8];
    assign _3972 = _382[7:0];
    assign _3965 = f_pkt_addr0[3:0];
    assign _208 = _3965;
    always @(posedge _390) begin
        if (_388)
            _3971 <= _2027;
        else
            _3971 <= _208;
    end
    always @* begin
        case (_3971)
        0:
            _3988 <= _3972;
        1:
            _3988 <= _3973;
        2:
            _3988 <= _3974;
        3:
            _3988 <= _3975;
        4:
            _3988 <= _3976;
        5:
            _3988 <= _3977;
        6:
            _3988 <= _3978;
        7:
            _3988 <= _3979;
        8:
            _3988 <= _3980;
        9:
            _3988 <= _3981;
        10:
            _3988 <= _3982;
        11:
            _3988 <= _3983;
        12:
            _3988 <= _3984;
        13:
            _3988 <= _3985;
        14:
            _3988 <= _3986;
        default:
            _3988 <= _3987;
        endcase
    end
    assign _3989 = _1422 ? _3988 : _3968;
    assign _209 = _3989;
    always @(posedge _390) begin
        if (_388)
            _3968 <= _1349;
        else
            _3968 <= _209;
    end
    assign _210 = _3968;
    assign _3818 = _3630 == _3108;
    assign _3819 = _3627 & _3818;
    always @(posedge _390) begin
        if (_388)
            _3820 <= _1349;
        else
            if (_3819)
                _3820 <= _3620;
    end
    assign _3812 = _3630 == _3102;
    assign _3813 = _3627 & _3812;
    always @(posedge _390) begin
        if (_388)
            _3814 <= _1349;
        else
            if (_3813)
                _3814 <= _3620;
    end
    assign _3806 = _3630 == _3096;
    assign _3807 = _3627 & _3806;
    always @(posedge _390) begin
        if (_388)
            _3808 <= _1349;
        else
            if (_3807)
                _3808 <= _3620;
    end
    assign _3800 = _3630 == _3090;
    assign _3801 = _3627 & _3800;
    always @(posedge _390) begin
        if (_388)
            _3802 <= _1349;
        else
            if (_3801)
                _3802 <= _3620;
    end
    assign _3794 = _3630 == _3084;
    assign _3795 = _3627 & _3794;
    always @(posedge _390) begin
        if (_388)
            _3796 <= _1349;
        else
            if (_3795)
                _3796 <= _3620;
    end
    assign _3788 = _3630 == _3078;
    assign _3789 = _3627 & _3788;
    always @(posedge _390) begin
        if (_388)
            _3790 <= _1349;
        else
            if (_3789)
                _3790 <= _3620;
    end
    assign _3782 = _3630 == _3072;
    assign _3783 = _3627 & _3782;
    always @(posedge _390) begin
        if (_388)
            _3784 <= _1349;
        else
            if (_3783)
                _3784 <= _3620;
    end
    assign _3776 = _3630 == _3066;
    assign _3777 = _3627 & _3776;
    always @(posedge _390) begin
        if (_388)
            _3778 <= _1349;
        else
            if (_3777)
                _3778 <= _3620;
    end
    assign _3770 = _3630 == _3060;
    assign _3771 = _3627 & _3770;
    always @(posedge _390) begin
        if (_388)
            _3772 <= _1349;
        else
            if (_3771)
                _3772 <= _3620;
    end
    assign _3764 = _3630 == _3054;
    assign _3765 = _3627 & _3764;
    always @(posedge _390) begin
        if (_388)
            _3766 <= _1349;
        else
            if (_3765)
                _3766 <= _3620;
    end
    assign _3758 = _3630 == _3048;
    assign _3759 = _3627 & _3758;
    always @(posedge _390) begin
        if (_388)
            _3760 <= _1349;
        else
            if (_3759)
                _3760 <= _3620;
    end
    assign _3752 = _3630 == _3042;
    assign _3753 = _3627 & _3752;
    always @(posedge _390) begin
        if (_388)
            _3754 <= _1349;
        else
            if (_3753)
                _3754 <= _3620;
    end
    assign _3746 = _3630 == _3036;
    assign _3747 = _3627 & _3746;
    always @(posedge _390) begin
        if (_388)
            _3748 <= _1349;
        else
            if (_3747)
                _3748 <= _3620;
    end
    assign _3740 = _3630 == _3030;
    assign _3741 = _3627 & _3740;
    always @(posedge _390) begin
        if (_388)
            _3742 <= _1349;
        else
            if (_3741)
                _3742 <= _3620;
    end
    assign _3734 = _3630 == _3024;
    assign _3735 = _3627 & _3734;
    always @(posedge _390) begin
        if (_388)
            _3736 <= _1349;
        else
            if (_3735)
                _3736 <= _3620;
    end
    assign _3728 = _3630 == _3018;
    assign _3729 = _3627 & _3728;
    always @(posedge _390) begin
        if (_388)
            _3730 <= _1349;
        else
            if (_3729)
                _3730 <= _3620;
    end
    assign _3722 = _3630 == _3012;
    assign _3723 = _3627 & _3722;
    always @(posedge _390) begin
        if (_388)
            _3724 <= _1349;
        else
            if (_3723)
                _3724 <= _3620;
    end
    assign _3716 = _3630 == _3006;
    assign _3717 = _3627 & _3716;
    always @(posedge _390) begin
        if (_388)
            _3718 <= _1349;
        else
            if (_3717)
                _3718 <= _3620;
    end
    assign _3710 = _3630 == _3000;
    assign _3711 = _3627 & _3710;
    always @(posedge _390) begin
        if (_388)
            _3712 <= _1349;
        else
            if (_3711)
                _3712 <= _3620;
    end
    assign _3704 = _3630 == _2994;
    assign _3705 = _3627 & _3704;
    always @(posedge _390) begin
        if (_388)
            _3706 <= _1349;
        else
            if (_3705)
                _3706 <= _3620;
    end
    assign _3698 = _3630 == _2988;
    assign _3699 = _3627 & _3698;
    always @(posedge _390) begin
        if (_388)
            _3700 <= _1349;
        else
            if (_3699)
                _3700 <= _3620;
    end
    assign _3692 = _3630 == _2982;
    assign _3693 = _3627 & _3692;
    always @(posedge _390) begin
        if (_388)
            _3694 <= _1349;
        else
            if (_3693)
                _3694 <= _3620;
    end
    assign _3686 = _3630 == _2976;
    assign _3687 = _3627 & _3686;
    always @(posedge _390) begin
        if (_388)
            _3688 <= _1349;
        else
            if (_3687)
                _3688 <= _3620;
    end
    assign _3680 = _3630 == _2970;
    assign _3681 = _3627 & _3680;
    always @(posedge _390) begin
        if (_388)
            _3682 <= _1349;
        else
            if (_3681)
                _3682 <= _3620;
    end
    assign _3674 = _3630 == _2964;
    assign _3675 = _3627 & _3674;
    always @(posedge _390) begin
        if (_388)
            _3676 <= _1349;
        else
            if (_3675)
                _3676 <= _3620;
    end
    assign _3668 = _3630 == _2958;
    assign _3669 = _3627 & _3668;
    always @(posedge _390) begin
        if (_388)
            _3670 <= _1349;
        else
            if (_3669)
                _3670 <= _3620;
    end
    assign _3662 = _3630 == _2952;
    assign _3663 = _3627 & _3662;
    always @(posedge _390) begin
        if (_388)
            _3664 <= _1349;
        else
            if (_3663)
                _3664 <= _3620;
    end
    assign _3656 = _3630 == _2946;
    assign _3657 = _3627 & _3656;
    always @(posedge _390) begin
        if (_388)
            _3658 <= _1349;
        else
            if (_3657)
                _3658 <= _3620;
    end
    assign _3650 = _3630 == _2940;
    assign _3651 = _3627 & _3650;
    always @(posedge _390) begin
        if (_388)
            _3652 <= _1349;
        else
            if (_3651)
                _3652 <= _3620;
    end
    assign _3644 = _3630 == _2934;
    assign _3645 = _3627 & _3644;
    always @(posedge _390) begin
        if (_388)
            _3646 <= _1349;
        else
            if (_3645)
                _3646 <= _3620;
    end
    assign _3638 = _3630 == _2505;
    assign _3639 = _3627 & _3638;
    always @(posedge _390) begin
        if (_388)
            _3640 <= _1349;
        else
            if (_3639)
                _3640 <= _3620;
    end
    assign _3991 = _3630 + _2505;
    assign _3992 = _3627 ? _3991 : _3630;
    assign _211 = _3992;
    always @(posedge _390) begin
        if (_388)
            _3630 <= _2503;
        else
            _3630 <= _211;
    end
    assign _3632 = _3630 == _2503;
    assign _3633 = _3627 & _3632;
    assign f_pkt_pd0 = _1703 ? _1771 : g_byte_0;
    assign _4000 = _3999 ? f_pkt_pd1 : _3997;
    assign _3998 = _3994 ? f_pkt_pd1 : _3997;
    assign _4001 = _2177 ? _4000 : _3998;
    assign _212 = _4001;
    always @(posedge _390) begin
        if (_388)
            _3997 <= _1349;
        else
            _3997 <= _212;
    end
    assign f_pkt_pd1 = _1903 ? _1971 : g_byte;
    assign _4042 = _2170 ? _3997 : f_pkt_pd1;
    assign _4009 = _4008 ? _721 : _4006;
    assign _4007 = _4003 ? _721 : _4006;
    assign _4010 = _2233 ? _4009 : _4007;
    assign _213 = _4010;
    always @(posedge _390) begin
        if (_388)
            _4006 <= _1349;
        else
            _4006 <= _213;
    end
    assign _4027 = _721[6:0];
    assign _4028 = { _4027,
                     _4024 };
    assign _4025 = _721[7:1];
    assign _4023 = _435[7:7];
    assign _4022 = _435[6:6];
    assign _4021 = _435[5:5];
    assign _4020 = _435[4:4];
    assign _4019 = _435[3:3];
    assign _4018 = _435[2:2];
    assign _4017 = _435[1:1];
    assign _4016 = _435[0:0];
    assign _4014 = _837[102:100];
    assign _4013 = _831[102:100];
    assign _4012 = _825[102:100];
    assign _4011 = _428[102:100];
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
        case (_2220)
        0:
            _4029 <= _721;
        1:
            _4029 <= _4026;
        2:
            _4029 <= _4028;
        default:
            _4029 <= _721;
        endcase
    end
    assign _4030 = _2213 ? _4029 : _721;
    assign _214 = _4030;
    always @(posedge _390) begin
        if (_388)
            _721 <= _1349;
        else
            _721 <= _214;
    end
    assign _4008 = _2209 & f_eng_push;
    assign _4034 = _4008 ? _2209 : _1192;
    assign _4002 = ~ _2209;
    assign _4003 = _4002 & f_eng_push;
    assign _4032 = _4003 ? _2332 : _2209;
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
    assign _2220 = _2212 ? _3116 : _2218;
    assign _2222 = _2220 == _2492;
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
    assign _4035 = _2233 ? _4034 : _4032;
    assign _215 = _4035;
    always @(posedge _390) begin
        if (_388)
            _2209 <= _1192;
        else
            _2209 <= _215;
    end
    assign _4041 = _2209 ? _4006 : _721;
    assign _3999 = _2170 & _2173;
    assign _4039 = _3999 ? _2170 : _1192;
    assign _2171 = _303 & _312;
    assign _2172 = ~ _2171;
    assign _2173 = _1947 & _2172;
    assign _3993 = ~ _2170;
    assign _3994 = _3993 & _2173;
    assign _4037 = _3994 ? _2332 : _2170;
    assign _4040 = _2177 ? _4039 : _4037;
    assign _216 = _4040;
    always @(posedge _390) begin
        if (_388)
            _2170 <= _1192;
        else
            _2170 <= _216;
    end
    assign _2176 = _2170 | _2173;
    assign _2175 = ~ _2138;
    assign _2177 = _2175 & _2176;
    assign _4043 = _2177 ? _4042 : _4041;
    assign _4044 = _2138 ? f_pkt_pd0 : _4043;
    assign _217 = _4044;
    assign _218 = _217;
    assign _220 = host_tx_data;
    assign _3620 = _366 ? _218 : _220;
    always @(posedge _390) begin
        if (_388)
            _3634 <= _1349;
        else
            if (_3633)
                _3634 <= _3620;
    end
    assign _4547 = _3619 + _2505;
    assign _4544 = ~ _724;
    assign _2323 = ~ _312;
    assign _2324 = _303 & _2323;
    assign _2325 = ~ _2324;
    assign _2321 = ~ _2320;
    assign _1912 = ~ _312;
    assign _4533 = ~ _310;
    assign _4534 = _312 & _4533;
    assign _4535 = _4534 | _1908;
    assign _4538 = _4535 ? _1340 : _1341;
    assign _4526 = ~ _1929;
    assign _4527 = _1921 & _4526;
    assign _4528 = _752 | _4527;
    assign _4529 = _4528 | _4518;
    assign _4531 = _4529 ? _1341 : _4525;
    assign _4512 = g_run + _2083;
    assign _4509 = g_run + _2083;
    assign _4505 = vdd == g_last;
    assign _4503 = g_run == _1200;
    assign _4504 = ~ _4503;
    assign _4506 = _4504 & _4505;
    assign _4510 = _4506 ? _4509 : _2083;
    assign _4501 = _281 == _1341;
    assign _4513 = _4501 ? _4512 : _4510;
    assign _4514 = _4513 == _239;
    assign _4495 = g_run + _2083;
    assign _4491 = gnd == g_last;
    assign _4489 = g_run == _1200;
    assign _4490 = ~ _4489;
    assign _4492 = _4490 & _4491;
    assign _4496 = _4492 ? _4495 : _2083;
    assign _4487 = _281 == _1341;
    assign _4498 = _4487 ? _1200 : _4496;
    assign _4499 = _4498 == _239;
    assign _4515 = _1967 ? _4514 : _4499;
    assign _4516 = _1867 & _4515;
    assign _4517 = ~ _4516;
    assign _4483 = g_left == _3491;
    assign _4481 = g_left == _1323;
    assign _4484 = _3468 ? _4483 : _4481;
    assign _4476 = g_cnt + _5076;
    assign _4477 = _4476 == _1886;
    assign _4474 = g_cnt == _1886;
    assign _4478 = _1888 ? _4477 : _4474;
    assign _4472 = ~ _2125;
    assign _4473 = _1864 & _4472;
    assign _4479 = _4473 & _4478;
    assign _4485 = _4479 & _4484;
    assign _4518 = _4485 & _4517;
    assign _4520 = _4518 ? _2492 : _4471;
    assign _4522 = _2125 ? _3116 : _4520;
    assign _4468 = _1929 ? _4466 : _2492;
    assign _4462 = _1463 & _1793;
    assign _4464 = _4462 ? _1341 : g_mode;
    assign _4466 = _1910 ? _1341 : _4464;
    assign _4469 = _1921 ? _4468 : _4466;
    assign _4075 = _1929 ? _4074 : _4047;
    assign _4076 = _1921 ? _4075 : _4047;
    assign _221 = _4076;
    always @(posedge _390) begin
        if (_388)
            _4047 <= _1192;
        else
            _4047 <= _221;
    end
    assign _4088 = ~ _4074;
    assign _4086 = ~ f_lane1_out;
    assign _4087 = _4074 ? f_lane1_out : _4086;
    always @* begin
        case (_306)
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
    assign _4090 = _1929 ? _4089 : _2332;
    assign _4091 = _1921 ? _4090 : f_lane1_out;
    assign _1917 = _1837 == _1299;
    assign _1915 = _1802 == _1299;
    assign _1918 = _1830 ? _1917 : _1915;
    assign _1919 = _1798 ? vdd : _1918;
    assign _1920 = _310 ? _1862 : _1919;
    assign _4083 = ~ _1920;
    assign _4080 = _306 == _1341;
    assign _4077 = ~ _312;
    assign _4078 = _1465 & _4077;
    assign _4081 = _4078 & _4080;
    assign _4082 = _4081 & _1863;
    assign _4084 = _4082 & _4083;
    assign _4092 = _4084 ? _4047 : _4091;
    assign _4094 = _2109 ? _2332 : _4092;
    assign _4096 = _1905 ? _2332 : _4094;
    assign _4098 = _2094 ? _2332 : _4096;
    assign _4100 = _2092 ? _2332 : _4098;
    assign _222 = _4100;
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
    assign _4471 = _2109 ? _3116 : _4469;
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
    assign _1821 = { _3116,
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
    assign _1805 = { _3116,
                     _1804 };
    always @(posedge _390) begin
        if (_388)
            _1808 <= _1299;
        else
            _1808 <= _1805;
    end
    assign _4450 = ~ _1463;
    assign _4451 = _1828 & _4450;
    assign _4452 = _4451 ? _1837 : _1802;
    assign _4454 = _1798 ? _1299 : _4452;
    assign _4456 = _4454 + _5076;
    assign _4131 = _4125 == _1259;
    assign _1833 = _230[15:1];
    assign _1834 = { _1192,
                     _1833 };
    always @(posedge _390) begin
        if (_388)
            _1837 <= _1299;
        else
            _1837 <= _1834;
    end
    assign _4127 = { gnd,
                     _1837 };
    assign _4128 = _4127 == _4125;
    assign _4121 = { gnd,
                     _230 };
    always @(posedge _390) begin
        if (_388)
            _4124 <= _1259;
        else
            _4124 <= _4121;
    end
    assign _230 = host_lane1_div_int;
    assign _4115 = { gnd,
                     _230 };
    assign _4117 = _4115 - _3888;
    always @(posedge _390) begin
        if (_388)
            _4120 <= _1259;
        else
            _4120 <= _4117;
    end
    assign _232 = host_lane1_div_frac;
    assign _4135 = { gnd,
                     _232 };
    assign _4137 = _4136[7:0];
    assign _4138 = _4133 ? _4137 : _4109;
    assign _4139 = _4106 ? _4138 : _4109;
    assign _4141 = _2094 ? _1349 : _4139;
    assign _233 = _4141;
    always @(posedge _390) begin
        if (_388)
            _4109 <= _1349;
        else
            _4109 <= _233;
    end
    assign _4134 = { gnd,
                     _4109 };
    assign _4136 = _4134 + _4135;
    assign _4142 = _4136[8:8];
    assign _4143 = _4133 ? _4142 : _4114;
    assign _4144 = _4106 ? _4143 : _4114;
    assign _4146 = _2094 ? _1192 : _4144;
    assign _234 = _4146;
    always @(posedge _390) begin
        if (_388)
            _4114 <= _1192;
        else
            _4114 <= _234;
    end
    assign _4125 = _4114 ? _4124 : _4120;
    assign _4111 = { gnd,
                     _1802 };
    assign _4126 = _4111 == _4125;
    assign _4129 = _1830 ? _4128 : _4126;
    assign _4132 = _1798 ? _4131 : _4129;
    assign _4110 = ~ _310;
    assign _4133 = _4110 & _4132;
    assign _4458 = _4133 ? _1299 : _4456;
    assign _4105 = ~ _310;
    assign _4448 = ~ _1490;
    assign _1488 = f_pkt_addr1 < _1439;
    assign _1489 = ~ _1488;
    assign _1485 = f_pkt_addr1[12:12];
    assign _1486 = ~ _1485;
    assign _236 = host_pkt1_len;
    assign _4378 = 12'b000000000001;
    assign _4379 = _1480 + _4378;
    assign _4376 = _1480 + _4378;
    assign _4374 = f_pkt_g1 & f_pkt_tx_req1;
    assign _4377 = _4374 ? _4376 : _1480;
    assign _1492 = _303 & _312;
    assign _1496 = _1492 & f_pkt_wv1;
    assign _1951 = f_pkt_g1 & _1496;
    assign _4148 = _1951 ? _1192 : f_pkt_wv1;
    assign _4150 = f_pkt_acc1 ? _2332 : _4148;
    assign _237 = _4150;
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
    assign _4365 = g_run + _2083;
    assign _4366 = _1967 ? _4365 : _1200;
    assign _4361 = g_run + _2083;
    assign _4357 = _1967 == g_last;
    assign _4355 = g_run == _1200;
    assign _4356 = ~ _4355;
    assign _4358 = _4356 & _4357;
    assign _4362 = _4358 ? _4361 : _2083;
    assign _4353 = _281 == _1341;
    assign _4367 = _4353 ? _4366 : _4362;
    assign _4368 = _2125 ? _4351 : _4367;
    assign _4347 = g_run + _2083;
    assign _4348 = _4074 ? _4347 : _1200;
    assign _4343 = g_run + _2083;
    assign _4339 = _4074 == g_last;
    assign _4337 = g_run == _1200;
    assign _4338 = ~ _4337;
    assign _4340 = _4338 & _4339;
    assign _4344 = _4340 ? _4343 : _2083;
    assign _4335 = _281 == _1341;
    assign _4349 = _4335 ? _4348 : _4344;
    assign _4166 = _4165 ? _4163 : g_lim_0;
    assign _4167 = g_len_cap_0 ? _4166 : g_lim_0;
    assign _240 = _4167;
    always @(posedge _390) begin
        if (_388)
            g_lim_0 <= _1349;
        else
            g_lim_0 <= _240;
    end
    assign _1885 = { _1349,
                     g_lim_0 };
    assign _242 = host_lane1_frame_bits;
    assign _3446 = g_sr_0[14:0];
    assign _3447 = { _3446,
                     _1967 };
    assign _4168 = _1873 ? _3447 : g_sr_0;
    assign _4169 = _2125 ? g_sr_0 : _4168;
    assign _4170 = _1864 ? _4169 : g_sr_0;
    assign _4172 = _2094 ? _1299 : _4170;
    assign _243 = _4172;
    always @(posedge _390) begin
        if (_388)
            g_sr_0 <= _1299;
        else
            g_sr_0 <= _243;
    end
    assign _4158 = g_sr_0[3:0];
    assign _245 = host_lane1_len_max;
    assign _4159 = _245 < _4158;
    assign _4160 = _4159 ? _245 : _4158;
    assign _4162 = { _1192,
                     _4160,
                     _1200 };
    assign _247 = host_lane1_skip;
    assign _4156 = { _3116,
                     _247 };
    assign _4163 = _4156 + _4162;
    assign _4164 = { _1349,
                     _4163 };
    assign _4165 = _4164 < _242;
    assign _4193 = _4165 ? _2332 : g_len_known_0;
    assign _4179 = g_cnt[5:0];
    assign _4180 = _4179 == _267;
    assign _4175 = g_cnt[15:6];
    assign _4177 = _4175 == _1204;
    assign _4173 = ~ _269;
    assign _249 = host_lane1_len_en;
    assign _4174 = _249 & _4173;
    assign _4178 = _4174 & _4177;
    assign _4181 = _4178 & _4180;
    assign _4183 = _4181 ? _2332 : g_len_cap_0;
    assign _4184 = _1888 ? _4183 : g_len_cap_0;
    assign _4185 = _1873 ? _4184 : g_len_cap_0;
    assign _4186 = _2125 ? g_len_cap_0 : _4185;
    assign _4187 = _1864 ? _4186 : g_len_cap_0;
    assign _4189 = g_len_cap_0 ? _1192 : _4187;
    assign _4191 = _2094 ? _1192 : _4189;
    assign _250 = _4191;
    always @(posedge _390) begin
        if (_388)
            g_len_cap_0 <= _1192;
        else
            g_len_cap_0 <= _250;
    end
    assign _4194 = g_len_cap_0 ? _4193 : g_len_known_0;
    assign _4196 = _2094 ? _1192 : _4194;
    assign _251 = _4196;
    always @(posedge _390) begin
        if (_388)
            g_len_known_0 <= _1192;
        else
            g_len_known_0 <= _251;
    end
    assign _1886 = g_len_known_0 ? _1885 : _242;
    assign _4327 = g_cnt + _5076;
    assign _4328 = _1888 ? _4327 : _4325;
    assign _4329 = _1873 ? _4328 : _4325;
    assign _4310 = _2125 ? _4309 : _1967;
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
    assign _4219 = _382[127:120];
    assign _4218 = _382[119:112];
    assign _4217 = _382[111:104];
    assign _4216 = _382[103:96];
    assign _4215 = _382[95:88];
    assign _4214 = _382[87:80];
    assign _4213 = _382[79:72];
    assign _4212 = _382[71:64];
    assign _4211 = _382[63:56];
    assign _4210 = _382[55:48];
    assign _4209 = _382[47:40];
    assign _4208 = _382[39:32];
    assign _4207 = _382[31:24];
    assign _4206 = _382[23:16];
    assign _4205 = _382[15:8];
    assign _4204 = _382[7:0];
    assign _1483 = { gnd,
                     _1480 };
    assign _253 = host_pkt1_start;
    assign _1482 = { gnd,
                     _253 };
    assign f_pkt_addr1 = _1482 + _1483;
    assign _4197 = f_pkt_addr1[3:0];
    assign _254 = _4197;
    always @(posedge _390) begin
        if (_388)
            _4203 <= _2027;
        else
            _4203 <= _254;
    end
    always @* begin
        case (_4203)
        0:
            _4220 <= _4204;
        1:
            _4220 <= _4205;
        2:
            _4220 <= _4206;
        3:
            _4220 <= _4207;
        4:
            _4220 <= _4208;
        5:
            _4220 <= _4209;
        6:
            _4220 <= _4210;
        7:
            _4220 <= _4211;
        8:
            _4220 <= _4212;
        9:
            _4220 <= _4213;
        10:
            _4220 <= _4214;
        11:
            _4220 <= _4215;
        12:
            _4220 <= _4216;
        13:
            _4220 <= _4217;
        14:
            _4220 <= _4218;
        default:
            _4220 <= _4219;
        endcase
    end
    assign _4221 = _1475 ? _4220 : _4200;
    assign _255 = _4221;
    always @(posedge _390) begin
        if (_388)
            _4200 <= _1349;
        else
            _4200 <= _255;
    end
    assign _256 = _4200;
    assign _4048 = ~ _312;
    assign _4049 = _303 & _4048;
    assign _4050 = _4049 ? _256 : _3821;
    assign _257 = _1470;
    assign _2319 = ~ _257;
    assign _2317 = ~ _312;
    assign _2318 = _303 & _2317;
    assign _2320 = _2318 ? _2319 : _724;
    assign _4052 = _2320 ? _1347 : _4050;
    assign _1969 = g_byte[7:1];
    assign _1970 = { _1967,
                     _1969 };
    assign _1961 = g_byte[6:0];
    assign _1968 = { _1961,
                     _1967 };
    assign _1971 = _260 ? _1970 : _1968;
    assign _4226 = _1897 ? _1971 : _4225;
    assign _4227 = _1888 ? _4226 : _4225;
    assign _4228 = _1873 ? _4227 : _4225;
    assign _4229 = _2125 ? _4225 : _4228;
    assign _4222 = g_data_left ? _4053 : g_byte;
    assign _4223 = _1872 ? g_byte : _4222;
    assign _4224 = _1929 ? _4223 : g_byte;
    assign _4225 = _1921 ? _4224 : g_byte;
    assign _4230 = _1864 ? _4229 : _4225;
    assign _258 = _4230;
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
    assign _4053 = _2315 ? _4052 : g_byte;
    assign _4054 = _4053[0:0];
    assign _4062 = { _4054,
                     _4055,
                     _4056,
                     _4057,
                     _4058,
                     _4059,
                     _4060,
                     _4061 };
    assign _260 = host_lane1_lsb_first;
    assign _4063 = _260 ? _4053 : _4062;
    assign _4064 = _4063[0:0];
    assign _4238 = g_bitpos + _2083;
    assign _4239 = _1897 ? _4238 : _4236;
    assign _4240 = _1888 ? _4239 : _4236;
    assign _4241 = _1873 ? _4240 : _4236;
    assign _4242 = _2125 ? _4236 : _4241;
    assign _4232 = g_bitpos + _2083;
    assign _4233 = g_data_left ? _4232 : g_bitpos;
    assign _4234 = _1872 ? g_bitpos : _4233;
    assign _4235 = _1929 ? _4234 : g_bitpos;
    assign _4236 = _1921 ? _4235 : g_bitpos;
    assign _4243 = _1864 ? _4242 : _4236;
    assign _4245 = _2094 ? _1200 : _4243;
    assign _261 = _4245;
    always @(posedge _390) begin
        if (_388)
            g_bitpos <= _1200;
        else
            g_bitpos <= _261;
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
    assign _263 = host_lane1_crc_inv;
    assign _265 = host_lane1_init;
    assign _4298 = g_crc[30:0];
    assign _4300 = { _4298,
                     _1192 };
    assign _4291 = g_crc[31:31];
    assign _4292 = _1967 ^ _4291;
    assign _4294 = _4292 ? _274 : _2523;
    assign _4288 = g_crc[30:0];
    assign _4290 = { _4288,
                     _1192 };
    assign _4295 = _4290 ^ _4294;
    assign _267 = host_lane1_len_pos;
    assign _4284 = g_cnt[5:0];
    assign _4285 = _4284 < _267;
    assign _4286 = ~ _4285;
    assign _4279 = g_cnt[15:6];
    assign _4281 = _4279 == _1204;
    assign _4282 = ~ _4281;
    assign _269 = host_lane1_crc_resid;
    assign _4278 = ~ _269;
    assign _4283 = _4278 | _4282;
    assign _4287 = _4283 | _4286;
    assign _4296 = _4287 ? _4295 : _4277;
    assign _4297 = _1888 ? _4296 : _4277;
    assign _271 = host_lane1_crc_width;
    assign _4255 = g_left - _3491;
    assign _4256 = _3468 ? _4255 : _4253;
    assign _4257 = _1873 ? _4256 : _4253;
    assign _4258 = _2125 ? _4253 : _4257;
    assign _4249 = g_left - _3491;
    assign _4250 = g_data_left ? g_left : _4249;
    assign _4251 = _1872 ? g_left : _4250;
    assign _4252 = _1929 ? _4251 : g_left;
    assign _4253 = _1921 ? _4252 : g_left;
    assign _4259 = _1864 ? _4258 : _4253;
    assign _4260 = _4247 ? _271 : _4259;
    assign _4262 = _2094 ? _1323 : _4260;
    assign _272 = _4262;
    always @(posedge _390) begin
        if (_388)
            g_left <= _1323;
        else
            g_left <= _272;
    end
    assign _1927 = g_left == _1323;
    assign _1928 = ~ _1927;
    assign _3466 = ~ g_data_left;
    assign _3465 = _1864 & _1873;
    assign _3467 = _3465 & _3466;
    assign _3468 = _3467 & _1928;
    assign _4301 = _3468 ? _4300 : _4297;
    assign _4302 = _1873 ? _4301 : _4277;
    assign _4303 = _2125 ? _4277 : _4302;
    assign _274 = host_lane1_poly;
    assign _4269 = g_crc[31:31];
    assign _4270 = _4074 ^ _4269;
    assign _4272 = _4270 ? _274 : _2523;
    assign _4266 = g_crc[30:0];
    assign _4268 = { _4266,
                     _1192 };
    assign _4273 = _4268 ^ _4272;
    assign _4263 = g_crc[30:0];
    assign _4265 = { _4263,
                     _1192 };
    assign _4274 = g_data_left ? _4273 : _4265;
    assign _4275 = _1872 ? g_crc : _4274;
    assign _4276 = _1929 ? _4275 : g_crc;
    assign _4277 = _1921 ? _4276 : g_crc;
    assign _4304 = _1864 ? _4303 : _4277;
    assign _4305 = _2094 ? _265 : _4304;
    assign _4307 = _2092 ? _2523 : _4305;
    assign _275 = _4307;
    always @(posedge _390) begin
        if (_388)
            g_crc <= _2523;
        else
            g_crc <= _275;
    end
    assign _3472 = g_crc[31:31];
    assign _3473 = _3472 ^ _263;
    assign _4073 = g_data_left ? _4072 : _3473;
    assign _4074 = _1872 ? _2122 : _4073;
    assign _4308 = _1929 ? _4074 : g_last;
    assign _4309 = _1921 ? _4308 : g_last;
    assign _4311 = _1864 ? _4310 : _4309;
    assign _4313 = _2094 ? _2332 : _4311;
    assign _276 = _4313;
    always @(posedge _390) begin
        if (_388)
            g_last <= vdd;
        else
            g_last <= _276;
    end
    assign _2121 = ~ g_last;
    assign _2118 = _281 == _1340;
    assign _2122 = _2118 ? _2121 : gnd;
    assign _4315 = _306 == _1340;
    assign _4316 = _4315 ? _1786 : g_prev;
    assign _4317 = _1864 ? _4316 : g_prev;
    assign _4319 = _2094 ? _2332 : _4317;
    assign _277 = _4319;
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
    assign _4330 = _2125 ? _4325 : _4329;
    assign _4321 = g_cnt + _5076;
    assign _4322 = g_data_left ? _4321 : g_cnt;
    assign _4323 = _1872 ? g_cnt : _4322;
    assign _4324 = _1929 ? _4323 : g_cnt;
    assign _4325 = _1921 ? _4324 : g_cnt;
    assign _4331 = _1864 ? _4330 : _4325;
    assign _4333 = _2094 ? _1299 : _4331;
    assign _278 = _4333;
    always @(posedge _390) begin
        if (_388)
            g_cnt <= _1299;
        else
            g_cnt <= _278;
    end
    assign g_data_left = g_cnt < _1886;
    assign _1922 = _1872 | g_data_left;
    assign _1929 = _1922 | _1928;
    assign _4350 = _1929 ? _4349 : g_run;
    assign _4351 = _1921 ? _4350 : g_run;
    assign _4369 = _1864 ? _4368 : _4351;
    assign _4371 = _2094 ? _1200 : _4369;
    assign _279 = _4371;
    always @(posedge _390) begin
        if (_388)
            g_run <= _1200;
        else
            g_run <= _279;
    end
    assign _1871 = g_run == _239;
    assign _281 = host_lane1_stuff;
    assign _1866 = _281 == _3116;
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
    assign _4380 = f_pkt_acc1 ? _4379 : _4377;
    assign _4382 = _4373 ? _1356 : _4380;
    assign _282 = _4382;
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
    assign _4390 = _4373 ? _2332 : _1460;
    assign _4392 = _4388 ? _1192 : _4390;
    assign _283 = _4392;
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
    assign _4414 = _1751 ? _1192 : f_pkt_wv0;
    assign _1436 = 7'b1000000;
    assign _4397 = _1436 < _285;
    assign _285 = host_spec_locs;
    assign _4395 = _285 == _1336;
    assign _4398 = _4395 | _4397;
    assign _4400 = _4398 ? _1436 : _285;
    assign _287 = host_spec_locs_we;
    assign _4393 = _287 & _1374;
    assign _4401 = _4393 ? _4400 : _1437;
    assign _288 = _4401;
    always @(posedge _390) begin
        if (_388)
            _1437 <= _1436;
        else
            _1437 <= _288;
    end
    assign _1439 = { _1437,
                     _1323 };
    assign _1440 = f_pkt_addr0 < _1439;
    assign _1441 = ~ _1440;
    assign _1430 = { gnd,
                     _1427 };
    assign _290 = host_pkt0_start;
    assign _1429 = { gnd,
                     _290 };
    assign f_pkt_addr0 = _1429 + _1430;
    assign _1432 = f_pkt_addr0[12:12];
    assign _1433 = ~ _1432;
    assign _292 = host_pkt0_len;
    assign _4409 = _1427 + _4378;
    assign _4406 = _1427 + _4378;
    assign _4404 = f_pkt_g0 & f_pkt_tx_req0;
    assign _4407 = _4404 ? _4406 : _1427;
    assign _4410 = f_pkt_acc0 ? _4409 : _4407;
    assign _4412 = _4403 ? _1356 : _4410;
    assign _293 = _4412;
    always @(posedge _390) begin
        if (_388)
            _1427 <= _1356;
        else
            _1427 <= _293;
    end
    assign _1428 = _1427 < _292;
    assign _1434 = _1428 & _1433;
    assign _1442 = _1434 & _1441;
    assign _1751 = f_pkt_g0 & _1448;
    assign _1750 = ~ f_pkt_wv0;
    assign _1752 = _1750 | _1751;
    assign _1748 = _350 & _361;
    assign f_pkt_push0 = _1747 & _1748;
    assign _1753 = f_pkt_push0 & _1752;
    assign f_pkt_acc0 = _1753 & _1442;
    assign _4416 = f_pkt_acc0 ? _2332 : _4414;
    assign _294 = _4416;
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
    assign _4423 = f_pkt_g0 & f_pkt_tx_req0;
    assign _4425 = _4403 ? _1192 : _4423;
    assign _4427 = _4422 ? _1192 : _4425;
    assign _295 = _4427;
    always @(posedge _390) begin
        if (_388)
            _1422 <= _1192;
        else
            _1422 <= _295;
    end
    assign _1423 = ~ _1422;
    assign _1418 = ~ _1417;
    assign _1413 = _1410 | _1412;
    assign _4429 = _4403 ? _2332 : _1407;
    assign _4431 = _4422 ? _1192 : _4429;
    assign _296 = _4431;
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
    assign _4432 = f_pkt_g1 & f_pkt_tx_req1;
    assign _4434 = _4373 ? _1192 : _4432;
    assign _4436 = _4388 ? _1192 : _4434;
    assign _299 = _4436;
    always @(posedge _390) begin
        if (_388)
            _1475 <= _1192;
        else
            _1475 <= _299;
    end
    assign _4441 = _1475 ? _2332 : _1470;
    assign _4437 = ~ _312;
    assign _4438 = _303 & _4437;
    assign _4439 = _4438 & _2322;
    assign _4443 = _4439 ? _1192 : _4441;
    assign _4373 = _362 == _2377;
    assign _4445 = _4373 ? _1192 : _4443;
    assign _4386 = _362 == _2071;
    assign _4384 = _362 == _2376;
    assign _4387 = _4384 | _4386;
    assign _4388 = _4387 | _397;
    assign _4447 = _4388 ? _1192 : _4445;
    assign _300 = _4447;
    always @(posedge _390) begin
        if (_388)
            _1470 <= _1192;
        else
            _1470 <= _300;
    end
    assign _4449 = _1470 | _4448;
    assign _301 = _4449;
    assign _1907 = ~ _312;
    assign _303 = host_pkt1_en;
    assign _1908 = _303 & _1907;
    assign _1909 = _1463 & _1908;
    assign _1910 = _1909 & _301;
    assign _4102 = _1463 & _1793;
    assign _752 = g_mode == _2492;
    assign _4101 = _1465 | _752;
    assign _4103 = _4101 | _4102;
    assign _4104 = _4103 | _1910;
    assign _4106 = _4104 & _4105;
    assign _4459 = _4106 ? _4458 : _1802;
    assign _4461 = _2094 ? _1299 : _4459;
    assign _304 = _4461;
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
    assign _4523 = _1864 ? _4522 : _4471;
    assign _1905 = _362 == _2376;
    assign _4525 = _1905 ? _3116 : _4523;
    assign _4247 = _362 == _2375;
    assign _4532 = _4247 ? _4531 : _4525;
    assign _2094 = _362 == _2377;
    assign _4539 = _2094 ? _4538 : _4532;
    assign _2091 = _362 == _2071;
    assign _2092 = _2091 | _397;
    assign _4541 = _2092 ? _3116 : _4539;
    assign _313 = _4541;
    always @(posedge _390) begin
        if (_388)
            g_mode <= _3116;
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
    assign _4542 = _2213 & _2293;
    assign _4543 = _4542 | _2327;
    assign _314 = _4543;
    assign _4545 = _314 & _4544;
    assign _4548 = _4545 ? _4547 : _3619;
    assign _315 = _4548;
    always @(posedge _390) begin
        if (_388)
            _3619 <= _2503;
        else
            _3619 <= _315;
    end
    always @* begin
        case (_3619)
        0:
            _3821 <= _3634;
        1:
            _3821 <= _3640;
        2:
            _3821 <= _3646;
        3:
            _3821 <= _3652;
        4:
            _3821 <= _3658;
        5:
            _3821 <= _3664;
        6:
            _3821 <= _3670;
        7:
            _3821 <= _3676;
        8:
            _3821 <= _3682;
        9:
            _3821 <= _3688;
        10:
            _3821 <= _3694;
        11:
            _3821 <= _3700;
        12:
            _3821 <= _3706;
        13:
            _3821 <= _3712;
        14:
            _3821 <= _3718;
        15:
            _3821 <= _3724;
        16:
            _3821 <= _3730;
        17:
            _3821 <= _3736;
        18:
            _3821 <= _3742;
        19:
            _3821 <= _3748;
        20:
            _3821 <= _3754;
        21:
            _3821 <= _3760;
        22:
            _3821 <= _3766;
        23:
            _3821 <= _3772;
        24:
            _3821 <= _3778;
        25:
            _3821 <= _3784;
        26:
            _3821 <= _3790;
        27:
            _3821 <= _3796;
        28:
            _3821 <= _3802;
        29:
            _3821 <= _3808;
        30:
            _3821 <= _3814;
        default:
            _3821 <= _3820;
        endcase
    end
    assign _3615 = ~ _361;
    assign _3616 = _350 & _3615;
    assign _3822 = _3616 ? _210 : _3821;
    assign _316 = _1417;
    assign _2303 = ~ _316;
    assign _2301 = ~ _361;
    assign _2302 = _350 & _2301;
    assign _2304 = _2302 ? _2303 : _724;
    assign _3824 = _2304 ? _1347 : _3822;
    assign _1769 = g_byte_0[7:1];
    assign _1770 = { _1767,
                     _1769 };
    assign _1761 = g_byte_0[6:0];
    assign _1768 = { _1761,
                     _1767 };
    assign _1771 = _319 ? _1770 : _1768;
    assign _4553 = _1697 ? _1771 : _4552;
    assign _4554 = _1688 ? _4553 : _4552;
    assign _4555 = _1673 ? _4554 : _4552;
    assign _4556 = _2082 ? _4552 : _4555;
    assign _4549 = g_data_left_0 ? _3825 : g_byte_0;
    assign _4550 = _1672 ? g_byte_0 : _4549;
    assign _4551 = _1729 ? _4550 : g_byte_0;
    assign _4552 = _1721 ? _4551 : g_byte_0;
    assign _4557 = _1664 ? _4556 : _4552;
    assign _317 = _4557;
    always @(posedge _390) begin
        if (_388)
            g_byte_0 <= _1349;
        else
            g_byte_0 <= _317;
    end
    assign _3825 = _2299 ? _3824 : g_byte_0;
    assign _3826 = _3825[0:0];
    assign _3834 = { _3826,
                     _3827,
                     _3828,
                     _3829,
                     _3830,
                     _3831,
                     _3832,
                     _3833 };
    assign _319 = host_lane0_lsb_first;
    assign _3835 = _319 ? _3825 : _3834;
    assign _3836 = _3835[0:0];
    assign _4565 = g_bitpos_0 + _2083;
    assign _4566 = _1697 ? _4565 : _4563;
    assign _4567 = _1688 ? _4566 : _4563;
    assign _4568 = _1673 ? _4567 : _4563;
    assign _4569 = _2082 ? _4563 : _4568;
    assign _4559 = g_bitpos_0 + _2083;
    assign _4560 = g_data_left_0 ? _4559 : g_bitpos_0;
    assign _4561 = _1672 ? g_bitpos_0 : _4560;
    assign _4562 = _1729 ? _4561 : g_bitpos_0;
    assign _4563 = _1721 ? _4562 : g_bitpos_0;
    assign _4570 = _1664 ? _4569 : _4563;
    assign _4572 = _2051 ? _1200 : _4570;
    assign _320 = _4572;
    always @(posedge _390) begin
        if (_388)
            g_bitpos_0 <= _1200;
        else
            g_bitpos_0 <= _320;
    end
    always @* begin
        case (g_bitpos_0)
        0:
            _3844 <= _3836;
        1:
            _3844 <= _3837;
        2:
            _3844 <= _3838;
        3:
            _3844 <= _3839;
        4:
            _3844 <= _3840;
        5:
            _3844 <= _3841;
        6:
            _3844 <= _3842;
        default:
            _3844 <= _3843;
        endcase
    end
    assign _322 = host_lane0_crc_inv;
    assign _324 = host_lane0_init;
    assign _4625 = g_crc_0[30:0];
    assign _4627 = { _4625,
                     _1192 };
    assign _4618 = g_crc_0[31:31];
    assign _4619 = _1767 ^ _4618;
    assign _4621 = _4619 ? _333 : _2523;
    assign _4615 = g_crc_0[30:0];
    assign _4617 = { _4615,
                     _1192 };
    assign _4622 = _4617 ^ _4621;
    assign _326 = host_lane0_len_pos;
    assign _4611 = g_cnt_0[5:0];
    assign _4612 = _4611 < _326;
    assign _4613 = ~ _4612;
    assign _4606 = g_cnt_0[15:6];
    assign _4608 = _4606 == _1204;
    assign _4609 = ~ _4608;
    assign _328 = host_lane0_crc_resid;
    assign _4605 = ~ _328;
    assign _4610 = _4605 | _4609;
    assign _4614 = _4610 | _4613;
    assign _4623 = _4614 ? _4622 : _4604;
    assign _4624 = _1688 ? _4623 : _4604;
    assign _330 = host_lane0_crc_width;
    assign _4582 = g_left_0 - _3491;
    assign _4583 = _3544 ? _4582 : _4580;
    assign _4584 = _1673 ? _4583 : _4580;
    assign _4585 = _2082 ? _4580 : _4584;
    assign _4576 = g_left_0 - _3491;
    assign _4577 = g_data_left_0 ? g_left_0 : _4576;
    assign _4578 = _1672 ? g_left_0 : _4577;
    assign _4579 = _1729 ? _4578 : g_left_0;
    assign _4580 = _1721 ? _4579 : g_left_0;
    assign _4586 = _1664 ? _4585 : _4580;
    assign _4587 = _4574 ? _330 : _4586;
    assign _4589 = _2051 ? _1323 : _4587;
    assign _331 = _4589;
    always @(posedge _390) begin
        if (_388)
            g_left_0 <= _1323;
        else
            g_left_0 <= _331;
    end
    assign _1727 = g_left_0 == _1323;
    assign _1728 = ~ _1727;
    assign _3542 = ~ g_data_left_0;
    assign _3541 = _1664 & _1673;
    assign _3543 = _3541 & _3542;
    assign _3544 = _3543 & _1728;
    assign _4628 = _3544 ? _4627 : _4624;
    assign _1673 = ~ _1672;
    assign _4629 = _1673 ? _4628 : _4604;
    assign _4630 = _2082 ? _4604 : _4629;
    assign _333 = host_lane0_poly;
    assign _4596 = g_crc_0[31:31];
    assign _4597 = _3846 ^ _4596;
    assign _4599 = _4597 ? _333 : _2523;
    assign _4593 = g_crc_0[30:0];
    assign _4595 = { _4593,
                     _1192 };
    assign _4600 = _4595 ^ _4599;
    assign _4590 = g_crc_0[30:0];
    assign _4592 = { _4590,
                     _1192 };
    assign _4601 = g_data_left_0 ? _4600 : _4592;
    assign _4602 = _1672 ? g_crc_0 : _4601;
    assign _4603 = _1729 ? _4602 : g_crc_0;
    assign _4604 = _1721 ? _4603 : g_crc_0;
    assign _4631 = _1664 ? _4630 : _4604;
    assign _4632 = _2051 ? _324 : _4631;
    assign _4634 = _2049 ? _2523 : _4632;
    assign _334 = _4634;
    always @(posedge _390) begin
        if (_388)
            g_crc_0 <= _2523;
        else
            g_crc_0 <= _334;
    end
    assign _3548 = g_crc_0[31:31];
    assign _3549 = _3548 ^ _322;
    assign _3845 = g_data_left_0 ? _3844 : _3549;
    assign _3846 = _1672 ? _2079 : _3845;
    assign _4635 = _1729 ? _3846 : g_last_0;
    assign _4636 = _1721 ? _4635 : g_last_0;
    assign _4638 = _1664 ? _4637 : _4636;
    assign _4640 = _2051 ? _2332 : _4638;
    assign _335 = _4640;
    always @(posedge _390) begin
        if (_388)
            g_last_0 <= vdd;
        else
            g_last_0 <= _335;
    end
    assign _2078 = ~ g_last_0;
    assign _2075 = _340 == _1340;
    assign _2079 = _2075 ? _2078 : gnd;
    assign _4642 = _355 == _1340;
    assign _4643 = _4642 ? _1586 : g_prev_0;
    assign _4644 = _1664 ? _4643 : g_prev_0;
    assign _4646 = _2051 ? _2332 : _4644;
    assign _336 = _4646;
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
    assign _4657 = _2082 ? _4652 : _4656;
    assign _4648 = g_cnt_0 + _5076;
    assign _4649 = g_data_left_0 ? _4648 : g_cnt_0;
    assign _4650 = _1672 ? g_cnt_0 : _4649;
    assign _4651 = _1729 ? _4650 : g_cnt_0;
    assign _4652 = _1721 ? _4651 : g_cnt_0;
    assign _4658 = _1664 ? _4657 : _4652;
    assign _4660 = _2051 ? _1299 : _4658;
    assign _337 = _4660;
    always @(posedge _390) begin
        if (_388)
            g_cnt_0 <= _1299;
        else
            g_cnt_0 <= _337;
    end
    assign g_data_left_0 = g_cnt_0 < _1686;
    assign _1722 = _1672 | g_data_left_0;
    assign _1729 = _1722 | _1728;
    assign _4677 = _1729 ? _4676 : g_run_0;
    assign _4678 = _1721 ? _4677 : g_run_0;
    assign _4696 = _1664 ? _4695 : _4678;
    assign _4698 = _2051 ? _1200 : _4696;
    assign _338 = _4698;
    always @(posedge _390) begin
        if (_388)
            g_run_0 <= _1200;
        else
            g_run_0 <= _338;
    end
    assign _1671 = g_run_0 == _195;
    assign _340 = host_lane0_stuff;
    assign _1666 = _340 == _3116;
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
    assign _4699 = ~ _361;
    assign _4700 = _350 & _4699;
    assign _4701 = _4700 & _2306;
    assign _4705 = _4701 ? _1192 : _4703;
    assign _4403 = _362 == _2083;
    assign _4707 = _4403 ? _1192 : _4705;
    assign _4420 = _362 == _2071;
    assign _4418 = _362 == _2070;
    assign _4421 = _4418 | _4420;
    assign _4422 = _4421 | _397;
    assign _4709 = _4422 ? _1192 : _4707;
    assign _347 = _4709;
    always @(posedge _390) begin
        if (_388)
            _1417 <= _1192;
        else
            _1417 <= _347;
    end
    assign _4711 = _1417 | _4710;
    assign _348 = _4711;
    assign _1707 = ~ _361;
    assign _350 = host_pkt0_en;
    assign _1708 = _350 & _1707;
    assign _1709 = _1410 & _1708;
    assign _1710 = _1709 & _348;
    assign _3874 = _1410 & _1593;
    assign _738 = g_mode_0 == _2492;
    assign _3873 = _1412 | _738;
    assign _3875 = _3873 | _3874;
    assign _3876 = _3875 | _1710;
    assign _3878 = _3876 & _3877;
    assign _4721 = _3878 ? _4720 : _1602;
    assign _4723 = _2051 ? _1299 : _4721;
    assign _351 = _4723;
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
    assign _4737 = _2066 ? _3116 : _4735;
    assign _4789 = _1664 ? _4788 : _4737;
    assign _1705 = _362 == _2070;
    assign _4791 = _1705 ? _3116 : _4789;
    assign _4574 = _362 == _2381;
    assign _4798 = _4574 ? _4797 : _4791;
    assign _2051 = _362 == _2083;
    assign _4805 = _2051 ? _4804 : _4798;
    assign _3166 = _837[90:88];
    assign _3165 = _831[90:88];
    assign _3164 = _825[90:88];
    assign _3163 = _428[90:88];
    always @* begin
        case (f_winner)
        0:
            _3167 <= _3163;
        1:
            _3167 <= _3164;
        2:
            _3167 <= _3165;
        default:
            _3167 <= _3166;
        endcase
    end
    assign _3159 = _837[87:87];
    assign _3158 = _831[87:87];
    assign _3157 = _825[87:87];
    assign _3156 = _428[87:87];
    always @* begin
        case (f_winner)
        0:
            _3160 <= _3156;
        1:
            _3160 <= _3157;
        2:
            _3160 <= _3158;
        default:
            _3160 <= _3159;
        endcase
    end
    assign _4724 = ~ _3160;
    assign _4725 = _1316 & _4724;
    assign _4727 = _4725 ? _3167 : _1200;
    assign _362 = _4727;
    assign _2048 = _362 == _2071;
    assign _2049 = _2048 | _397;
    assign _4807 = _2049 ? _3116 : _4805;
    assign _363 = _4807;
    always @(posedge _390) begin
        if (_388)
            g_mode_0 <= _3116;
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
    assign _3598 = _2138 | _2177;
    assign _365 = host_rx_to_tx;
    assign _3599 = _365 & _3598;
    assign _366 = _3599;
    assign _3625 = _366 | _3624;
    assign _3627 = _3625 & _3626;
    assign _4808 = _3627 ^ _4545;
    assign _4814 = _4808 ? _4813 : _367;
    always @(posedge _390) begin
        if (_388)
            _4817 <= _1323;
        else
            _4817 <= _4814;
    end
    assign _367 = _4817;
    assign _724 = _367 == _1323;
    assign _4819 = _724 ? _1347 : _3821;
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
            _4831 <= _717;
        1:
            _4831 <= _4819;
        2:
            _4831 <= _4828;
        default:
            _4831 <= _4830;
        endcase
    end
    assign _4832 = _2213 ? _4831 : _717;
    assign _368 = _4832;
    always @(posedge _390) begin
        if (_388)
            _717 <= _1349;
        else
            _717 <= _368;
    end
    assign _718 = _717[0:0];
    assign _4843 = 8'b00001000;
    assign _4842 = 8'b00000111;
    assign _4841 = _712 - _2163;
    assign _4838 = _820[30:29];
    assign _837 = _427[511:400];
    assign _4836 = _837[99:98];
    assign _831 = _427[399:288];
    assign _4835 = _831[99:98];
    assign _4834 = _825[99:98];
    assign _4833 = _428[99:98];
    always @* begin
        case (f_winner)
        0:
            _4837 <= _4833;
        1:
            _4837 <= _4834;
        2:
            _4837 <= _4835;
        default:
            _4837 <= _4836;
        endcase
    end
    assign _4839 = _2212 ? _4838 : _4837;
    always @* begin
        case (_4839)
        0:
            _4844 <= _712;
        1:
            _4844 <= _4841;
        2:
            _4844 <= _4842;
        default:
            _4844 <= _4843;
        endcase
    end
    assign _4845 = _2213 ? _4844 : _712;
    assign _369 = _4845;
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
    assign _4860 = _668 + _2083;
    assign _4856 = _668 == _2375;
    assign _4857 = ~ _4856;
    assign _4854 = _448[0:0];
    assign _4858 = _4854 & _4857;
    assign _4861 = _4858 ? _4860 : _668;
    assign _4851 = _448[0:0];
    assign _4852 = ~ _4851;
    assign _4850 = f_chg_now[0:0];
    assign _4853 = _4850 & _4852;
    assign _4863 = _4853 ? _2083 : _4861;
    assign _4847 = _412 == _1341;
    assign _4849 = _4847 ? _1200 : _668;
    assign _4846 = _412 == _1340;
    assign _4864 = _4846 ? _4863 : _4849;
    assign _370 = _4864;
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
    assign _4879 = _647 + _2083;
    assign _4875 = _647 == _2375;
    assign _4876 = ~ _4875;
    assign _4873 = _448[1:1];
    assign _4877 = _4873 & _4876;
    assign _4880 = _4877 ? _4879 : _647;
    assign _4870 = _448[1:1];
    assign _4871 = ~ _4870;
    assign _4869 = f_chg_now[1:1];
    assign _4872 = _4869 & _4871;
    assign _4882 = _4872 ? _2083 : _4880;
    assign _4866 = _412 == _1341;
    assign _4868 = _4866 ? _1200 : _647;
    assign _4865 = _412 == _1340;
    assign _4883 = _4865 ? _4882 : _4868;
    assign _371 = _4883;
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
    assign _4898 = _624 + _2083;
    assign _4894 = _624 == _2375;
    assign _4895 = ~ _4894;
    assign _4892 = _448[2:2];
    assign _4896 = _4892 & _4895;
    assign _4899 = _4896 ? _4898 : _624;
    assign _4889 = _448[2:2];
    assign _4890 = ~ _4889;
    assign _4888 = f_chg_now[2:2];
    assign _4891 = _4888 & _4890;
    assign _4901 = _4891 ? _2083 : _4899;
    assign _4885 = _412 == _1341;
    assign _4887 = _4885 ? _1200 : _624;
    assign _4884 = _412 == _1340;
    assign _4902 = _4884 ? _4901 : _4887;
    assign _372 = _4902;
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
    assign _4917 = _603 + _2083;
    assign _4913 = _603 == _2375;
    assign _4914 = ~ _4913;
    assign _4911 = _448[3:3];
    assign _4915 = _4911 & _4914;
    assign _4918 = _4915 ? _4917 : _603;
    assign _4908 = _448[3:3];
    assign _4909 = ~ _4908;
    assign _4907 = f_chg_now[3:3];
    assign _4910 = _4907 & _4909;
    assign _4920 = _4910 ? _2083 : _4918;
    assign _4904 = _412 == _1341;
    assign _4906 = _4904 ? _1200 : _603;
    assign _4903 = _412 == _1340;
    assign _4921 = _4903 ? _4920 : _4906;
    assign _373 = _4921;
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
    assign _4936 = _578 + _2083;
    assign _4932 = _578 == _2375;
    assign _4933 = ~ _4932;
    assign _4930 = _448[4:4];
    assign _4934 = _4930 & _4933;
    assign _4937 = _4934 ? _4936 : _578;
    assign _4927 = _448[4:4];
    assign _4928 = ~ _4927;
    assign _4926 = f_chg_now[4:4];
    assign _4929 = _4926 & _4928;
    assign _4939 = _4929 ? _2083 : _4937;
    assign _4923 = _412 == _1341;
    assign _4925 = _4923 ? _1200 : _578;
    assign _4922 = _412 == _1340;
    assign _4940 = _4922 ? _4939 : _4925;
    assign _374 = _4940;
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
    assign _4955 = _557 + _2083;
    assign _4951 = _557 == _2375;
    assign _4952 = ~ _4951;
    assign _4949 = _448[5:5];
    assign _4953 = _4949 & _4952;
    assign _4956 = _4953 ? _4955 : _557;
    assign _4946 = _448[5:5];
    assign _4947 = ~ _4946;
    assign _4945 = f_chg_now[5:5];
    assign _4948 = _4945 & _4947;
    assign _4958 = _4948 ? _2083 : _4956;
    assign _4942 = _412 == _1341;
    assign _4944 = _4942 ? _1200 : _557;
    assign _4941 = _412 == _1340;
    assign _4959 = _4941 ? _4958 : _4944;
    assign _375 = _4959;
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
    assign _4974 = _534 + _2083;
    assign _4970 = _534 == _2375;
    assign _4971 = ~ _4970;
    assign _4968 = _448[6:6];
    assign _4972 = _4968 & _4971;
    assign _4975 = _4972 ? _4974 : _534;
    assign _4965 = _448[6:6];
    assign _4966 = ~ _4965;
    assign _4964 = f_chg_now[6:6];
    assign _4967 = _4964 & _4966;
    assign _4977 = _4967 ? _2083 : _4975;
    assign _4961 = _412 == _1341;
    assign _4963 = _4961 ? _1200 : _534;
    assign _4960 = _412 == _1340;
    assign _4978 = _4960 ? _4977 : _4963;
    assign _376 = _4978;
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
    assign _4993 = _513 + _2083;
    assign _4989 = _513 == _2375;
    assign _4990 = ~ _4989;
    assign _4987 = _448[7:7];
    assign _4991 = _4987 & _4990;
    assign _4994 = _4991 ? _4993 : _513;
    assign _4984 = _448[7:7];
    assign _4985 = ~ _4984;
    assign _4983 = f_chg_now[7:7];
    assign _4986 = _4983 & _4985;
    assign _4996 = _4986 ? _2083 : _4994;
    assign _4980 = _412 == _1341;
    assign _4982 = _4980 ? _1200 : _513;
    assign _4979 = _412 == _1340;
    assign _4997 = _4979 ? _4996 : _4982;
    assign _377 = _4997;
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
    assign _5000 = f_beat == _2083;
    assign _5001 = _5000 ? _382 : _426;
    assign _4998 = _412 == _1340;
    assign _5002 = _4998 ? _5001 : _426;
    assign _378 = _5002;
    always @(posedge _390) begin
        if (_388)
            _426 <= _416;
        else
            _426 <= _378;
    end
    assign _493 = f_beat == _2083;
    assign _494 = f_in_fetch & _493;
    assign _495 = _494 ? _382 : _426;
    assign _5005 = f_beat == _2070;
    assign _5006 = _5005 ? _382 : _423;
    assign _5003 = _412 == _1340;
    assign _5007 = _5003 ? _5006 : _423;
    assign _379 = _5007;
    always @(posedge _390) begin
        if (_388)
            _423 <= _416;
        else
            _423 <= _379;
    end
    assign _489 = f_beat == _2070;
    assign _490 = f_in_fetch & _489;
    assign _491 = _490 ? _382 : _423;
    assign _5010 = f_beat == _2381;
    assign _5011 = _5010 ? _382 : _420;
    assign _5008 = _412 == _1340;
    assign _5012 = _5008 ? _5011 : _420;
    assign _380 = _5012;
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
    assign _5040 = _469 + _5076;
    assign _5036 = _469 == _1189;
    assign _5037 = ~ _5036;
    assign _5038 = _5034 & _5037;
    assign _5041 = _5038 ? _5040 : _469;
    assign _5020 = _5019[2:2];
    assign _5021 = _2213 & _5020;
    assign _5043 = _5021 ? _1299 : _5041;
    assign _5045 = _2418 ? _1299 : _5043;
    assign _383 = _5045;
    always @(posedge _390) begin
        if (_388)
            _469 <= _1299;
        else
            _469 <= _383;
    end
    assign _5057 = _466 + _5076;
    assign _5053 = _466 == _1189;
    assign _5054 = ~ _5053;
    assign _5032 = 9'b111111111;
    assign _5033 = _5025 == _5032;
    assign _5030 = 6'b111111;
    assign _5029 = _5025[5:0];
    assign _5031 = _5029 == _5030;
    assign _5024 = 9'b000000000;
    assign _5046 = 9'b000000001;
    assign _5047 = _5025 + _5046;
    assign _5049 = _2418 ? _5024 : _5047;
    assign _384 = _5049;
    always @(posedge _390) begin
        if (_388)
            _5025 <= _5024;
        else
            _5025 <= _384;
    end
    assign _5026 = _5025[2:0];
    assign _5028 = _5026 == _2375;
    assign _5022 = _820[63:62];
    always @* begin
        case (_5022)
        0:
            _5034 <= vdd;
        1:
            _5034 <= _5028;
        2:
            _5034 <= _5031;
        default:
            _5034 <= _5033;
        endcase
    end
    assign _5055 = _5034 & _5054;
    assign _5058 = _5055 ? _5057 : _466;
    assign _5050 = _5019[1:1];
    assign _5051 = _2213 & _5050;
    assign _5060 = _5051 ? _1299 : _5058;
    assign _5062 = _2418 ? _1299 : _5060;
    assign _385 = _5062;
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
    assign _5064 = _412 == _1341;
    assign _5066 = _5064 ? _1349 : _448;
    assign _5063 = _412 == _1340;
    assign _5067 = _5063 ? f_changed_all : _5066;
    assign _5069 = _2418 ? _1349 : _5067;
    assign _386 = _5069;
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
    assign f_winner = f_fire0 ? _3116 : _1134;
    always @* begin
        case (f_winner)
        0:
            _5017 <= _5013;
        1:
            _5017 <= _5014;
        2:
            _5017 <= _5015;
        default:
            _5017 <= _5016;
        endcase
    end
    assign _5019 = _2212 ? _5018 : _5017;
    assign _5070 = _5019[0:0];
    assign _2211 = f_beat == _2071;
    assign f_in_fetch = _412 == _1340;
    assign _2212 = f_in_fetch & _2211;
    assign _2213 = _2212 | _1316;
    assign _5071 = _2213 & _5070;
    assign _5080 = _5071 ? _1299 : _5078;
    assign _5082 = _2418 ? _1299 : _5080;
    assign _393 = _5082;
    always @(posedge _390) begin
        if (_388)
            _463 <= _1299;
        else
            _463 <= _393;
    end
    assign _2472 = _820[33:32];
    always @* begin
        case (_2472)
        0:
            _2473 <= _463;
        1:
            _2473 <= _466;
        2:
            _2473 <= _469;
        default:
            _2473 <= _469;
        endcase
    end
    assign _2471 = _820[49:34];
    assign _2474 = _2471 < _2473;
    assign _820 = _427[63:0];
    assign _2469 = _820[31:31];
    assign _2467 = ~ _1316;
    assign _2468 = f_in_eval & _2467;
    assign _2470 = _2468 & _2469;
    assign _2475 = _2470 & _2474;
    assign _2480 = _2475 & _2479;
    assign _2488 = _2480 | f_unexp_now;
    assign f_viol_now = _2488 | f_amb_now;
    assign _5088 = f_viol_now ? _5087 : f_beat;
    assign _5091 = _1316 ? _5090 : _5088;
    assign _5084 = _412 == _1341;
    assign _5092 = _5084 ? _5091 : f_beat;
    assign _5083 = _412 == _1340;
    assign _5095 = _5083 ? _5094 : _5092;
    assign _5097 = _2418 ? _1200 : _5095;
    assign _394 = _5097;
    always @(posedge _390) begin
        if (_388)
            f_beat <= _1200;
        else
            f_beat <= _394;
    end
    assign _5100 = f_beat == _2071;
    assign _5101 = _5100 ? _382 : _417;
    assign _5098 = _412 == _1340;
    assign _5102 = _5098 ? _5101 : _417;
    assign _395 = _5102;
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
    assign _5121 = _1316 ? _5120 : _5118;
    assign _5106 = _412 == _2492;
    assign _5108 = _5106 ? _3116 : _412;
    assign _5104 = _412 == _1341;
    assign _5122 = _5104 ? _5121 : _5108;
    assign _5103 = _412 == _1340;
    assign _5125 = _5103 ? _5124 : _5122;
    assign _397 = host_stop;
    assign _5127 = _397 ? _3116 : _5125;
    assign _5129 = _2418 ? _1340 : _5127;
    assign _398 = _5129;
    always @(posedge _390) begin
        if (_388)
            _412 <= _3116;
        else
            _412 <= _398;
    end
    assign _1374 = _412 == _3116;
    assign _400 = host_verify;
    assign _3273 = _400 & _1374;
    assign _3275 = _3273 & _3274;
    assign _5131 = _3275 ? _2332 : f_sweeping;
    assign _5141 = f_sweeping ? _5140 : _5131;
    assign _401 = _5141;
    always @(posedge _390) begin
        if (_388)
            f_sweeping <= _1192;
        else
            f_sweeping <= _401;
    end
    assign _5154 = f_sweeping ? _5153 : _5147;
    assign _402 = _5154;
    always @(posedge _390) begin
        if (_388)
            f_image_valid <= _1192;
        else
            f_image_valid <= _402;
    end
    assign _404 = host_start;
    assign _2417 = _404 & f_image_valid;
    assign _2418 = _2417 & _2360;
    assign _5178 = _2418 ? _1349 : _5176;
    assign _405 = _5178;
    always @(posedge _390) begin
        if (_388)
            f_pout <= _1349;
        else
            f_pout <= _405;
    end
    assign _3198 = f_pout[7:7];
    assign _407 = host_pin_src;
    assign _3194 = _407[23:21];
    always @* begin
        case (_3194)
        0:
            _3205 <= _3198;
        1:
            _3205 <= f_lane0_out;
        2:
            _3205 <= _3199;
        3:
            _3205 <= _3200;
        4:
            _3205 <= _3202;
        5:
            _3205 <= f_lane1_out;
        6:
            _3205 <= _3203;
        default:
            _3205 <= _3204;
        endcase
    end
    assign _3269 = { _3205,
                     _3214,
                     _3223,
                     _3232,
                     _3241,
                     _3250,
                     _3259,
                     _3268 };
    assign _5180 = _3269 & _5179;
    assign pins_out = _5180;
    assign pins_oe = _3272;
    assign st_running = _3129;
    assign st_in_entry = f_in_fetch;
    assign st_cur_loc = _1324;
    assign st_accepting = _3128;
    assign st_taken = _3126;
    assign st_taken_edge = _3123;
    assign st_viol = _3120;
    assign st_viol_kind = _3117;
    assign st_timestamp = ts_reg;
    assign st_tx_full = _2140;
    assign st_tx_empty = _724;
    assign st_rx_data = _3112;
    assign st_rx_empty = _2903;
    assign st_vlog_data = _2901;
    assign st_vlog_empty = _2516;
    assign st_cov_rdata = _2524;
    assign st_irq = _2520;
    assign st_halted_viol = _2453;
    assign st_rx_overflow = _2446;
    assign st_vlog_overflow = _2428;
    assign st_cov_overrun = _2421;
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
