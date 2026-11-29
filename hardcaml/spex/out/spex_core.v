module spex_core (
    host_cov_wdata,
    host_cov_addr,
    host_rec_wdata,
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
    host_rec_we,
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
    host_lane0_stuff_len,
    host_tx_data,
    host_lane1_stuff_len,
    host_lane1_lsb_first,
    host_lane1_crc_inv,
    host_lane1_init,
    host_lane1_crc_width,
    host_lane1_poly,
    host_lane1_frame_bits,
    host_lane1_len_max,
    host_lane1_skip,
    host_lane1_len_pos,
    host_lane1_crc_resid,
    host_lane1_len_en,
    host_lane1_stuff,
    host_lane1_readback,
    host_lane1_clk_pin,
    host_lane1_clk_edge,
    host_lane1_div_int,
    host_lane1_div_frac,
    host_lane1_code,
    host_lane1_data_pin,
    host_lane1_clk_pin_en,
    host_lane1_dir,
    host_lane0_lsb_first,
    host_lane0_crc_inv,
    host_lane0_init,
    host_lane0_crc_width,
    host_lane0_poly,
    host_lane0_frame_bits,
    host_lane0_len_max,
    host_lane0_skip,
    host_lane0_len_pos,
    host_lane0_crc_resid,
    host_lane0_len_en,
    host_lane0_stuff,
    host_lane0_clk_pin,
    host_lane0_clk_edge,
    host_lane0_div_int,
    host_lane0_div_frac,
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
    input host_rec_we;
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
    input [2:0] host_lane0_stuff_len;
    input [7:0] host_tx_data;
    input [2:0] host_lane1_stuff_len;
    input host_lane1_lsb_first;
    input host_lane1_crc_inv;
    input [31:0] host_lane1_init;
    input [5:0] host_lane1_crc_width;
    input [31:0] host_lane1_poly;
    input [15:0] host_lane1_frame_bits;
    input [3:0] host_lane1_len_max;
    input [5:0] host_lane1_skip;
    input [5:0] host_lane1_len_pos;
    input host_lane1_crc_resid;
    input host_lane1_len_en;
    input [1:0] host_lane1_stuff;
    input host_lane1_readback;
    input [2:0] host_lane1_clk_pin;
    input host_lane1_clk_edge;
    input [15:0] host_lane1_div_int;
    input [7:0] host_lane1_div_frac;
    input [1:0] host_lane1_code;
    input [2:0] host_lane1_data_pin;
    input host_lane1_clk_pin_en;
    input host_lane1_dir;
    input host_lane0_lsb_first;
    input host_lane0_crc_inv;
    input [31:0] host_lane0_init;
    input [5:0] host_lane0_crc_width;
    input [31:0] host_lane0_poly;
    input [15:0] host_lane0_frame_bits;
    input [3:0] host_lane0_len_max;
    input [5:0] host_lane0_skip;
    input [5:0] host_lane0_len_pos;
    input host_lane0_crc_resid;
    input host_lane0_len_en;
    input [1:0] host_lane0_stuff;
    input [2:0] host_lane0_clk_pin;
    input host_lane0_clk_edge;
    input [15:0] host_lane0_div_int;
    input [7:0] host_lane0_div_frac;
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
    output [7:0] ram_rec_addr;
    output ram_rec_re;
    output ram_rec_we;
    output [127:0] ram_rec_wdata;
    output [7:0] ram_cov_addr;
    output ram_cov_re;
    output ram_cov_we;
    output [31:0] ram_cov_wdata;

    wire [11:0] _1303;
    wire _1300;
    wire _1301;
    wire [11:0] _1302;
    wire _1304;
    wire [11:0] _1305;
    wire [11:0] _1306;
    wire [11:0] _1292;
    wire [11:0] _1149;
    wire [11:0] _1146;
    wire [12:0] _1143;
    wire [9:0] _1140;
    wire [12:0] _1141;
    wire [12:0] _1142;
    wire [2:0] _1136;
    reg [2:0] _1116;
    wire [2:0] _1;
    reg [2:0] _1137;
    wire [12:0] _1138;
    wire [12:0] _1123;
    wire [12:0] _1122;
    wire [15:0] _1117;
    wire _1121;
    wire [12:0] _1124;
    wire [12:0] _2;
    reg [12:0] _1133;
    wire _1139;
    wire [12:0] _1144;
    wire [12:0] _1130;
    wire _1145;
    wire [11:0] _1148;
    wire _1128;
    wire [15:0] _1125;
    wire _1126;
    wire _3;
    reg _1129;
    wire [11:0] _1150;
    wire [11:0] _4;
    reg [11:0] _1293;
    wire [11:0] _1153;
    reg [1:0] _1119;
    reg [15:0] _1120;
    wire [15:0] _1151;
    wire _1152;
    wire [11:0] _1155;
    wire [11:0] _5;
    reg [11:0] _1290;
    wire _1294;
    wire _1295;
    wire [11:0] _1296;
    wire [11:0] _1287;
    wire _1297;
    wire [11:0] _1298;
    wire [7:0] _1285;
    wire _1286;
    wire [11:0] _1299;
    wire [7:0] _1283;
    wire [7:0] _1282;
    wire [1:0] _1277;
    wire [1:0] _1276;
    wire _1265;
    wire _1257;
    wire _1266;
    wire _6;
    reg _1275;
    wire [1:0] _1278;
    wire [6:0] _1272;
    wire [8:0] _1279;
    wire [7:0] _1270;
    wire [8:0] _1271;
    wire [8:0] _1280;
    wire _1281;
    wire [7:0] _1284;
    wire [31:0] _1307;
    wire [31:0] _8;
    wire [31:0] _1308;
    wire _1321;
    wire _1319;
    wire _1314;
    wire _1312;
    wire _1311;
    wire _1313;
    wire _1315;
    wire f_host_cov_we;
    wire _1323;
    wire _1322;
    wire _1324;
    wire [7:0] _12;
    reg [7:0] _1328;
    wire [7:0] _14;
    wire [7:0] _1325;
    wire [7:0] _1329;
    wire [127:0] _17;
    wire _1336;
    wire [1:0] _1342;
    wire [7:0] _1343;
    wire [7:0] _1340;
    wire [7:0] _22;
    wire [7:0] _1341;
    wire [2:0] _1333;
    wire _1334;
    wire _1335;
    wire [7:0] _1344;
    wire [2:0] _1490;
    wire [2:0] _1491;
    wire [2:0] _1463;
    wire [2:0] _1465;
    wire [2:0] _1466;
    wire [2:0] _1492;
    wire [2:0] _1494;
    wire [2:0] _1496;
    wire [2:0] _24;
    reg [2:0] _1462;
    wire [7:0] _1650;
    wire [2:0] _1643;
    wire [2:0] _1617;
    wire [2:0] _1618;
    wire [2:0] _1644;
    wire [2:0] _1646;
    wire [2:0] _1648;
    wire [2:0] _25;
    reg [2:0] _1614;
    wire [7:0] _1649;
    wire [15:0] _1651;
    wire [7:0] _1742;
    wire [7:0] _1743;
    wire _1739;
    wire _1740;
    wire _1732;
    wire _1729;
    wire _1730;
    wire _1726;
    wire _1723;
    wire _1724;
    wire _1725;
    wire _1727;
    wire _1731;
    wire _1733;
    wire _1722;
    wire _1734;
    wire _1741;
    wire [7:0] _1744;
    wire [7:0] _1746;
    wire [7:0] _27;
    reg [7:0] _1737;
    wire [7:0] _1845;
    wire _1841;
    wire _1842;
    wire _1834;
    wire _1831;
    wire _1832;
    wire _1828;
    wire _1825;
    wire _1826;
    wire _1827;
    wire _1829;
    wire _1833;
    wire _1835;
    wire _1721;
    wire _1823;
    wire _1824;
    wire _1836;
    wire _1843;
    wire [7:0] _1846;
    wire [7:0] _1848;
    wire [7:0] _28;
    reg [7:0] _1839;
    wire [7:0] _1885;
    wire _1881;
    wire _1882;
    wire _1875;
    wire _1876;
    wire _1883;
    wire [7:0] _1886;
    wire [7:0] _1888;
    wire [7:0] _29;
    reg [7:0] _1879;
    wire [7:0] _1900;
    wire _1896;
    wire _1897;
    wire _1898;
    wire [7:0] _1901;
    wire [7:0] _1903;
    wire [7:0] _30;
    reg [7:0] _1894;
    wire [7:0] _1916;
    wire _1912;
    wire _1913;
    wire _1914;
    wire [7:0] _1917;
    wire _32;
    wire [7:0] _1919;
    wire [7:0] _33;
    reg [7:0] _1910;
    wire [39:0] _1920;
    wire _1955;
    wire _1933;
    wire _1951;
    wire _1956;
    wire _1958;
    wire _35;
    reg _1954;
    wire [1:0] _1964;
    wire [2:0] _2014;
    wire [2:0] _2016;
    wire [2:0] _40;
    reg [2:0] _2013;
    wire _2009;
    wire [2:0] _1999;
    wire [2:0] _1995;
    wire [2:0] _1996;
    wire [2:0] _2000;
    wire [2:0] _1992;
    wire [2:0] _1991;
    wire [2:0] _1993;
    wire [2:0] _2001;
    wire _1987;
    wire _1984;
    wire _1985;
    wire _1986;
    wire _1988;
    wire _1980;
    wire _1981;
    wire _1962;
    wire _1977;
    wire _1978;
    wire _1963;
    wire [1:0] _43;
    wire _1975;
    wire _1976;
    wire _1979;
    wire _1982;
    wire _44;
    reg _1269;
    wire _1971;
    wire _1970;
    wire _1972;
    wire _1968;
    wire _46;
    wire _48;
    wire _1967;
    wire _1969;
    wire _1973;
    wire _1965;
    wire _1966;
    wire _1974;
    wire _1983;
    wire _1989;
    wire [2:0] _2002;
    wire _2004;
    wire _2005;
    wire _2010;
    wire _2018;
    wire _50;
    wire _2020;
    wire _51;
    reg _2008;
    wire [7:0] _53;
    reg [7:0] _1264;
    wire [7:0] _1261;
    wire _1905;
    wire _1906;
    wire _2021;
    wire _2022;
    wire _54;
    reg _1256;
    wire _56;
    wire _1253;
    wire _1904;
    wire _1907;
    wire _2028;
    wire _2030;
    wire _57;
    reg _2026;
    wire _1891;
    wire _2035;
    wire _2037;
    wire _59;
    reg _2033;
    wire _2041;
    wire _1873;
    wire _1866;
    wire _1874;
    wire _1821;
    wire _1817;
    wire _1822;
    wire _2038;
    wire _61;
    wire _2039;
    wire _2040;
    wire _2042;
    wire _2047;
    wire _2049;
    wire _62;
    reg _2045;
    wire _2053;
    wire _2054;
    wire _2059;
    wire _66;
    wire _2061;
    wire _2063;
    wire _67;
    reg _2057;
    wire _2092;
    wire _2094;
    wire _2090;
    wire _2096;
    wire _2097;
    wire _2098;
    wire _2065;
    wire _2099;
    wire _2101;
    wire _68;
    reg _2052;
    wire _2116;
    wire [4:0] _70;
    wire [5:0] _2109;
    wire _2110;
    wire _2111;
    wire _72;
    wire _2112;
    wire [4:0] _2104;
    wire [4:0] _2102;
    wire [4:0] _74;
    wire _2103;
    wire [4:0] _2105;
    wire [5:0] _2106;
    wire _2107;
    wire _2108;
    wire _2113;
    wire _2117;
    wire _2118;
    wire _2119;
    wire [31:0] _77;
    wire [31:0] _2122;
    wire _2120;
    wire _2121;
    wire [31:0] _2123;
    wire [2:0] _2496;
    wire _2497;
    wire _2498;
    wire [47:0] _2495;
    reg [47:0] _2499;
    wire _2491;
    wire _2492;
    reg [47:0] _2493;
    wire _2485;
    wire _2486;
    reg [47:0] _2487;
    wire _2479;
    wire _2480;
    reg [47:0] _2481;
    wire _2473;
    wire _2474;
    reg [47:0] _2475;
    wire _2467;
    wire _2468;
    reg [47:0] _2469;
    wire _2461;
    wire _2462;
    reg [47:0] _2463;
    wire [2:0] _2130;
    wire [2:0] _2131;
    wire [2:0] _80;
    reg [2:0] _2128;
    wire _2455;
    wire _2456;
    wire [2:0] _2422;
    wire [28:0] _2139;
    wire [28:0] _2138;
    wire [28:0] _2141;
    wire [28:0] _2142;
    wire [2:0] _2135;
    wire _2137;
    wire [28:0] _2143;
    wire [28:0] _81;
    reg [28:0] ts_hi_m1;
    wire [28:0] _2420;
    wire [2:0] _2161;
    wire _2157;
    wire _2158;
    wire _2155;
    wire _2159;
    wire [2:0] _2162;
    wire _2152;
    wire _2153;
    wire _2150;
    wire _2149;
    wire _2151;
    wire _2154;
    wire [2:0] _2164;
    wire _2145;
    wire [2:0] _2165;
    wire [2:0] _82;
    reg [2:0] _2148;
    wire _2411;
    wire [2:0] _2413;
    wire [2:0] _2182;
    wire _2178;
    wire _2179;
    wire _2176;
    wire _2180;
    wire [2:0] _2183;
    wire _2173;
    wire _2174;
    wire _2171;
    wire _2170;
    wire _2172;
    wire _2175;
    wire [2:0] _2185;
    wire _2166;
    wire [2:0] _2186;
    wire [2:0] _83;
    reg [2:0] _2169;
    wire _2408;
    wire [2:0] _2410;
    wire [2:0] _2414;
    wire [2:0] _2203;
    wire _2199;
    wire _2200;
    wire _2197;
    wire _2201;
    wire [2:0] _2204;
    wire _2194;
    wire _2195;
    wire _2192;
    wire _2191;
    wire _2193;
    wire _2196;
    wire [2:0] _2206;
    wire _2187;
    wire [2:0] _2207;
    wire [2:0] _84;
    reg [2:0] _2190;
    wire _2404;
    wire [2:0] _2406;
    wire [2:0] _2224;
    wire _2220;
    wire _2221;
    wire _2218;
    wire _2222;
    wire [2:0] _2225;
    wire _2215;
    wire _2216;
    wire _2213;
    wire _2212;
    wire _2214;
    wire _2217;
    wire [2:0] _2227;
    wire _2208;
    wire [2:0] _2228;
    wire [2:0] _85;
    reg [2:0] _2211;
    wire _2401;
    wire [2:0] _2403;
    wire [2:0] _2407;
    wire [2:0] _2415;
    wire [2:0] _2245;
    wire _2241;
    wire _2242;
    wire _2239;
    wire _2243;
    wire [2:0] _2246;
    wire _2236;
    wire _2237;
    wire _2234;
    wire _2233;
    wire _2235;
    wire _2238;
    wire [2:0] _2248;
    wire _2229;
    wire [2:0] _2249;
    wire [2:0] _86;
    reg [2:0] _2232;
    wire _2396;
    wire [2:0] _2398;
    wire [2:0] _2266;
    wire _2262;
    wire _2263;
    wire _2260;
    wire _2264;
    wire [2:0] _2267;
    wire _2257;
    wire _2258;
    wire _2255;
    wire _2254;
    wire _2256;
    wire _2259;
    wire [2:0] _2269;
    wire _2250;
    wire [2:0] _2270;
    wire [2:0] _87;
    reg [2:0] _2253;
    wire _2393;
    wire [2:0] _2395;
    wire [2:0] _2399;
    wire [2:0] _2287;
    wire _2283;
    wire _2284;
    wire _2281;
    wire _2285;
    wire [2:0] _2288;
    wire _2278;
    wire _2279;
    wire _2276;
    wire _2275;
    wire _2277;
    wire _2280;
    wire [2:0] _2290;
    wire _2271;
    wire [2:0] _2291;
    wire [2:0] _88;
    reg [2:0] _2274;
    wire _2389;
    wire [2:0] _2391;
    wire [2:0] _2308;
    wire _2304;
    wire _2305;
    wire _2302;
    wire _2306;
    wire [2:0] _2309;
    wire _2299;
    wire _2300;
    wire _2297;
    wire _2296;
    wire _2298;
    wire _2301;
    wire [2:0] _2311;
    wire _2292;
    wire [2:0] _2312;
    wire [2:0] _89;
    reg [2:0] _2295;
    wire _2386;
    wire [2:0] _2388;
    wire [2:0] _2392;
    wire [2:0] _2400;
    wire [2:0] _2416;
    wire _2381;
    wire _2380;
    wire _2382;
    wire _2378;
    wire _2377;
    wire _2379;
    wire _2383;
    wire _2374;
    wire _2373;
    wire _2375;
    wire _2371;
    wire _2370;
    wire _2372;
    wire _2376;
    wire _2384;
    wire [2:0] _2417;
    wire _2359;
    wire _2358;
    wire _2360;
    wire [2:0] _2362;
    wire _2354;
    wire _2353;
    wire _2355;
    wire [2:0] _2357;
    wire _2363;
    wire [2:0] _2364;
    wire _2347;
    wire _2346;
    wire _2348;
    wire [2:0] _2350;
    wire _2342;
    wire _2341;
    wire _2343;
    wire [2:0] _2345;
    wire _2351;
    wire [2:0] _2352;
    wire _2365;
    wire [2:0] _2366;
    wire _2333;
    wire _2332;
    wire _2334;
    wire [2:0] _2336;
    wire _2328;
    wire _2327;
    wire _2329;
    wire [2:0] _2331;
    wire _2337;
    wire [2:0] _2338;
    wire _2321;
    wire _2320;
    wire _2322;
    wire [2:0] _2324;
    wire _2316;
    wire _2315;
    wire _2317;
    wire [2:0] _2319;
    wire _2325;
    wire [2:0] _2326;
    wire _2339;
    wire [2:0] _2340;
    wire _2367;
    wire [2:0] _2368;
    wire [2:0] _2369;
    wire [2:0] _2418;
    wire [2:0] _2313;
    wire _2419;
    wire [28:0] _2421;
    wire [31:0] _2423;
    wire [47:0] _2427;
    reg [47:0] _2430;
    wire [47:0] _90;
    reg [47:0] _2457;
    wire [2:0] _2450;
    wire [3:0] _2114;
    wire [3:0] _2439;
    wire [3:0] _2440;
    wire [3:0] _2438;
    wire [3:0] _2441;
    wire [3:0] _1889;
    wire _1890;
    wire _2124;
    reg _2433;
    wire _91;
    wire _2125;
    wire _2436;
    wire [3:0] _2442;
    reg [3:0] _2445;
    wire [3:0] _92;
    wire _2115;
    wire _2434;
    wire _94;
    wire _2435;
    wire [2:0] _2451;
    wire [2:0] _95;
    reg [2:0] _2448;
    reg [47:0] _2500;
    wire [4:0] _2707;
    wire _2708;
    wire _2709;
    reg [7:0] _2710;
    wire [4:0] _2701;
    wire _2702;
    wire _2703;
    reg [7:0] _2704;
    wire [4:0] _2695;
    wire _2696;
    wire _2697;
    reg [7:0] _2698;
    wire [4:0] _2689;
    wire _2690;
    wire _2691;
    reg [7:0] _2692;
    wire [4:0] _2683;
    wire _2684;
    wire _2685;
    reg [7:0] _2686;
    wire [4:0] _2677;
    wire _2678;
    wire _2679;
    reg [7:0] _2680;
    wire [4:0] _2671;
    wire _2672;
    wire _2673;
    reg [7:0] _2674;
    wire [4:0] _2665;
    wire _2666;
    wire _2667;
    reg [7:0] _2668;
    wire [4:0] _2659;
    wire _2660;
    wire _2661;
    reg [7:0] _2662;
    wire [4:0] _2653;
    wire _2654;
    wire _2655;
    reg [7:0] _2656;
    wire [4:0] _2647;
    wire _2648;
    wire _2649;
    reg [7:0] _2650;
    wire [4:0] _2641;
    wire _2642;
    wire _2643;
    reg [7:0] _2644;
    wire [4:0] _2635;
    wire _2636;
    wire _2637;
    reg [7:0] _2638;
    wire [4:0] _2629;
    wire _2630;
    wire _2631;
    reg [7:0] _2632;
    wire [4:0] _2623;
    wire _2624;
    wire _2625;
    reg [7:0] _2626;
    wire [4:0] _2617;
    wire _2618;
    wire _2619;
    reg [7:0] _2620;
    wire [4:0] _2611;
    wire _2612;
    wire _2613;
    reg [7:0] _2614;
    wire [4:0] _2605;
    wire _2606;
    wire _2607;
    reg [7:0] _2608;
    wire [4:0] _2599;
    wire _2600;
    wire _2601;
    reg [7:0] _2602;
    wire [4:0] _2593;
    wire _2594;
    wire _2595;
    reg [7:0] _2596;
    wire [4:0] _2587;
    wire _2588;
    wire _2589;
    reg [7:0] _2590;
    wire [4:0] _2581;
    wire _2582;
    wire _2583;
    reg [7:0] _2584;
    wire [4:0] _2575;
    wire _2576;
    wire _2577;
    reg [7:0] _2578;
    wire [4:0] _2569;
    wire _2570;
    wire _2571;
    reg [7:0] _2572;
    wire [4:0] _2563;
    wire _2564;
    wire _2565;
    reg [7:0] _2566;
    wire [4:0] _2557;
    wire _2558;
    wire _2559;
    reg [7:0] _2560;
    wire [4:0] _2551;
    wire _2552;
    wire _2553;
    reg [7:0] _2554;
    wire [4:0] _2545;
    wire _2546;
    wire _2547;
    reg [7:0] _2548;
    wire [4:0] _2539;
    wire _2540;
    wire _2541;
    reg [7:0] _2542;
    wire [4:0] _2533;
    wire _2534;
    wire _2535;
    reg [7:0] _2536;
    wire _2528;
    wire _2529;
    reg [7:0] _2530;
    wire [4:0] _2509;
    wire [4:0] _2510;
    wire [4:0] _98;
    reg [4:0] _2507;
    wire _2522;
    wire _2523;
    reg [7:0] _2524;
    wire [4:0] _2517;
    wire [4:0] _2518;
    wire [4:0] _99;
    reg [4:0] _2515;
    reg [7:0] _2711;
    wire [31:0] _2712;
    wire [31:0] _2713;
    wire [31:0] _103;
    reg [31:0] ts_reg;
    wire [1:0] _2715;
    wire [1:0] _2424;
    wire [1:0] _2426;
    reg [1:0] _2716;
    reg _2719;
    reg [1:0] _2722;
    reg _2725;
    wire _2726;
    wire _2727;
    wire _2728;
    wire [7:0] _2869;
    wire [7:0] _2870;
    wire [7:0] _2750;
    wire [7:0] _2748;
    wire [7:0] _2747;
    wire [7:0] _2746;
    wire [7:0] _2745;
    reg [7:0] _2749;
    wire [7:0] _2751;
    wire [7:0] _2752;
    wire [7:0] _2743;
    wire [7:0] _2744;
    wire [7:0] _2753;
    wire [7:0] _2787;
    wire [7:0] _2788;
    wire [7:0] _2790;
    wire [7:0] _2792;
    wire [7:0] _113;
    reg [7:0] f_poe;
    wire [7:0] _2871;
    wire [7:0] _116;
    wire [7:0] _4638;
    wire _2866;
    wire _2865;
    wire _2863;
    wire _2864;
    wire _2862;
    wire _2861;
    wire _2860;
    wire [2:0] _2859;
    reg _2867;
    wire _2857;
    wire _2856;
    wire _2854;
    wire _2855;
    wire _2853;
    wire _2852;
    wire _2851;
    wire [2:0] _2850;
    reg _2858;
    wire _2848;
    wire _2847;
    wire _2845;
    wire _2846;
    wire _2844;
    wire _2843;
    wire _2842;
    wire [2:0] _2841;
    reg _2849;
    wire _2839;
    wire _2838;
    wire _2836;
    wire _2837;
    wire _2835;
    wire _2834;
    wire _2833;
    wire [2:0] _2832;
    reg _2840;
    wire _2830;
    wire _2829;
    wire _2827;
    wire _2828;
    wire _2826;
    wire _2825;
    wire _2824;
    wire [2:0] _2823;
    reg _2831;
    wire _2821;
    wire _2820;
    wire _2818;
    wire _2819;
    wire _2817;
    wire _2816;
    wire _2815;
    wire [2:0] _2814;
    reg _2822;
    wire _2812;
    wire _2811;
    wire _2809;
    wire _2810;
    wire _2808;
    wire _2807;
    wire _2806;
    wire [2:0] _2805;
    reg _2813;
    wire _2803;
    wire _2802;
    wire _2800;
    wire _2801;
    wire _2799;
    wire _2798;
    wire [2:0] _4630;
    wire _4627;
    wire [1:0] _4628;
    wire [3:0] _4629;
    wire [6:0] _4631;
    wire [7:0] _4632;
    wire [7:0] _4633;
    wire _2784;
    wire _2783;
    wire _2782;
    wire _2780;
    wire _2781;
    wire _2778;
    wire _2779;
    wire _2775;
    wire _2776;
    wire _2777;
    wire _2772;
    wire _2773;
    wire _2774;
    wire _2769;
    wire _2768;
    wire _2770;
    wire _2767;
    wire _2771;
    wire [7:0] _2785;
    wire _2754;
    wire _2760;
    wire [7:0] _2786;
    wire [7:0] _4625;
    wire [7:0] _4621;
    wire [7:0] _4619;
    wire [7:0] _4618;
    wire [7:0] _4617;
    wire [7:0] _4616;
    reg [7:0] _4620;
    wire [7:0] _4622;
    wire [7:0] _4623;
    wire [7:0] _2741;
    wire [7:0] _2739;
    wire [7:0] _2738;
    wire [7:0] _2737;
    wire [7:0] _2736;
    reg [7:0] _2740;
    wire [7:0] _2742;
    wire [7:0] _4614;
    wire [7:0] _4615;
    wire [7:0] _4624;
    wire [7:0] _4626;
    wire [7:0] _4634;
    wire _2730;
    wire _2731;
    wire _2732;
    wire [7:0] _4635;
    wire [31:0] _118;
    wire [31:0] _4607;
    wire [31:0] _2983;
    wire [30:0] _2981;
    wire [31:0] _2982;
    wire [31:0] _2984;
    wire [30:0] _2978;
    wire [31:0] _2979;
    wire [30:0] _2971;
    wire [31:0] _2972;
    wire [31:0] _2974;
    wire [30:0] _2968;
    wire [31:0] _2969;
    wire [30:0] _2961;
    wire [31:0] _2962;
    wire [31:0] _2964;
    wire [30:0] _2958;
    wire [31:0] _2959;
    wire [30:0] _2951;
    wire [31:0] _2952;
    wire [31:0] _2954;
    wire [30:0] _2948;
    wire [31:0] _2949;
    wire [30:0] _2941;
    wire [31:0] _2942;
    wire [31:0] _2944;
    wire [30:0] _2938;
    wire [31:0] _2939;
    wire [30:0] _2931;
    wire [31:0] _2932;
    wire [31:0] _2934;
    wire [30:0] _2928;
    wire [31:0] _2929;
    wire [30:0] _2921;
    wire [31:0] _2922;
    wire [31:0] _2924;
    wire [30:0] _2918;
    wire [31:0] _2919;
    wire [30:0] _2911;
    wire [31:0] _2912;
    wire [31:0] _2914;
    wire [30:0] _2908;
    wire [31:0] _2909;
    wire [7:0] _2902;
    wire [7:0] _2901;
    wire [7:0] _2900;
    wire [7:0] _2899;
    wire [7:0] _2898;
    wire [7:0] _2897;
    wire [7:0] _2896;
    wire [7:0] _2895;
    wire [7:0] _2894;
    wire [7:0] _2893;
    wire [7:0] _2892;
    wire [7:0] _2891;
    wire [7:0] _2890;
    wire [7:0] _2889;
    wire [7:0] _2888;
    wire [7:0] _2887;
    wire [12:0] _2884;
    wire [12:0] _2885;
    wire [3:0] _2886;
    reg [7:0] _2903;
    wire [23:0] _2883;
    wire [31:0] _2904;
    wire _2881;
    wire _2882;
    wire [31:0] _2986;
    wire [31:0] _2879;
    wire [31:0] _2987;
    wire [31:0] _119;
    reg [31:0] _2877;
    wire [31:0] _2905;
    wire _2906;
    wire [31:0] _2915;
    wire _2916;
    wire [31:0] _2925;
    wire _2926;
    wire [31:0] _2935;
    wire _2936;
    wire [31:0] _2945;
    wire _2946;
    wire [31:0] _2955;
    wire _2956;
    wire [31:0] _2965;
    wire _2966;
    wire [31:0] _2975;
    wire _2976;
    wire [31:0] _2985;
    wire [31:0] _4608;
    wire f_sw_match;
    wire _4610;
    wire _4612;
    wire _1331;
    wire _1330;
    wire f_store_we;
    wire _4602;
    wire _4604;
    wire _4606;
    wire [12:0] _4595;
    wire [12:0] _2991;
    wire [12:0] _2989;
    wire [12:0] _2992;
    wire [12:0] _120;
    reg [12:0] f_sw_cnt;
    wire f_sw_last;
    wire _4598;
    wire _122;
    wire _124;
    wire _4592;
    wire _4593;
    wire _4594;
    wire _4600;
    wire _2873;
    wire [1:0] _4584;
    wire [1:0] _4580;
    wire [1:0] _2091;
    wire _4571;
    wire [1:0] _4573;
    wire _4570;
    wire [1:0] _4575;
    wire _4569;
    wire [1:0] _4577;
    wire [1:0] _4578;
    wire [7:0] _1247;
    wire _1249;
    wire _1240;
    wire [15:0] _1235;
    wire _1236;
    wire _1237;
    wire _1234;
    wire _1238;
    wire _1241;
    wire [3:0] _1231;
    wire _1233;
    wire _1242;
    wire _1229;
    wire _1225;
    wire _1226;
    wire _1223;
    wire _1227;
    wire _1230;
    wire _1221;
    reg [2:0] _1115;
    wire [15:0] _1216;
    wire _1217;
    wire _1214;
    wire _1218;
    wire _1212;
    wire _1219;
    wire _1222;
    wire [1:0] _1211;
    reg _1243;
    wire _1210;
    wire _1244;
    wire _1207;
    wire [3:0] _1205;
    reg _1206;
    wire _1208;
    wire [15:0] _1200;
    wire _1202;
    wire [16:0] _1195;
    wire [15:0] _1191;
    wire [16:0] _1192;
    wire [16:0] _1193;
    reg [16:0] _1196;
    wire _1197;
    wire _1198;
    wire [15:0] _1187;
    wire _1189;
    wire _1104;
    wire [2:0] _1106;
    wire _1101;
    wire [2:0] _1103;
    wire _1107;
    wire [2:0] _1108;
    wire _1096;
    wire [2:0] _1098;
    wire _1093;
    wire [2:0] _1095;
    wire _1099;
    wire [2:0] _1100;
    wire _1109;
    wire [2:0] _1110;
    wire _1086;
    wire [2:0] _1088;
    wire _1083;
    wire [2:0] _1085;
    wire _1089;
    wire [2:0] _1090;
    wire _1078;
    wire [2:0] _1080;
    wire [7:0] _1074;
    wire _1075;
    wire [2:0] _1077;
    wire _1081;
    wire [2:0] _1082;
    wire _1091;
    wire [2:0] _1092;
    wire _1111;
    wire [2:0] _1112;
    wire [13:0] _1179;
    wire [16:0] _1180;
    wire [111:0] _1073;
    wire [15:0] _1177;
    wire [16:0] _1178;
    wire [16:0] _1181;
    reg [16:0] _1184;
    wire [16:0] _1176;
    wire _1185;
    wire _1186;
    wire _1190;
    wire _1199;
    wire [1:0] _1118;
    reg [15:0] _1173;
    wire _1175;
    wire _1203;
    wire [7:0] _1167;
    wire _1169;
    wire _1170;
    wire _1166;
    wire _1171;
    wire [7:0] _1160;
    wire [7:0] _1158;
    wire [7:0] _1159;
    wire [7:0] _1161;
    wire _1163;
    wire _1164;
    wire _1172;
    wire _1204;
    wire _1209;
    wire _1245;
    wire _1246;
    wire _1250;
    wire f_fire3;
    wire [7:0] _752;
    wire _754;
    wire _740;
    wire _736;
    wire _737;
    wire _734;
    wire _738;
    wire _741;
    wire [3:0] _731;
    wire _733;
    wire _742;
    wire _729;
    wire _725;
    wire _726;
    wire _723;
    wire _727;
    wire _730;
    wire _721;
    reg [2:0] _715;
    wire [15:0] _716;
    wire _717;
    wire _711;
    wire _718;
    wire _709;
    wire _719;
    wire _722;
    wire [1:0] _708;
    reg _743;
    wire _707;
    wire _744;
    wire _699;
    wire [3:0] _645;
    reg _698;
    wire _700;
    wire [15:0] _640;
    wire _642;
    wire [15:0] _631;
    wire [16:0] _632;
    wire [16:0] _633;
    reg [16:0] _636;
    wire _637;
    wire _638;
    wire [15:0] _627;
    wire _629;
    wire _593;
    wire [2:0] _613;
    wire _572;
    wire [2:0] _592;
    wire _614;
    wire [2:0] _615;
    wire _549;
    wire [2:0] _569;
    wire _528;
    wire [2:0] _548;
    wire _570;
    wire [2:0] _571;
    wire _616;
    wire [2:0] _617;
    wire _503;
    wire [2:0] _523;
    wire _482;
    wire [2:0] _502;
    wire _524;
    wire [2:0] _525;
    wire _459;
    wire [2:0] _479;
    wire [7:0] _437;
    wire _438;
    wire [2:0] _458;
    wire _480;
    wire [2:0] _481;
    wire _526;
    wire [2:0] _527;
    wire _618;
    wire [2:0] _619;
    wire [16:0] _620;
    wire [111:0] _433;
    wire [15:0] _434;
    wire [16:0] _435;
    wire [16:0] _621;
    reg [16:0] _624;
    wire [16:0] _410;
    wire _625;
    wire _626;
    wire _630;
    wire _639;
    wire [1:0] _396;
    reg [15:0] _406;
    wire _408;
    wire _643;
    wire [7:0] _390;
    wire _392;
    wire _393;
    wire _381;
    wire _394;
    wire [7:0] _374;
    wire [7:0] _372;
    wire [7:0] _373;
    wire [7:0] _375;
    wire _377;
    wire [127:0] _352;
    wire [2:0] _4554;
    wire [5:0] _1259;
    wire [5:0] _126;
    wire [5:0] _3009;
    wire [5:0] _128;
    wire [5:0] _2996;
    wire [5:0] _129;
    reg [5:0] _2995;
    wire _2999;
    wire [5:0] _3000;
    wire [5:0] _3001;
    wire [5:0] _3010;
    wire _2997;
    wire [5:0] _3011;
    wire [5:0] _3012;
    wire [5:0] _130;
    reg [5:0] _1260;
    wire [5:0] _3005;
    wire [5:0] _3004;
    wire [5:0] _3003;
    wire [5:0] _3002;
    reg [5:0] _3006;
    wire _3007;
    wire _3008;
    wire [2:0] _4550;
    wire _4545;
    wire [2:0] _4547;
    wire [7:0] _2082;
    wire _2084;
    wire _2085;
    wire _2080;
    wire _2081;
    wire f_unexp_now;
    wire _3016;
    wire _3017;
    wire _3019;
    wire _3020;
    wire _3015;
    wire _3013;
    wire _3021;
    wire _131;
    reg _2077;
    wire _2078;
    wire [15:0] _4536;
    wire [15:0] _4537;
    wire _4533;
    wire _4534;
    wire _4535;
    wire [15:0] _4538;
    wire [2:0] _4478;
    wire [2:0] _4476;
    wire [2:0] _4475;
    wire [2:0] _4474;
    wire [2:0] _4473;
    wire [7:0] _1061;
    wire _1063;
    wire _1054;
    wire _1050;
    wire _1051;
    wire _1048;
    wire _1052;
    wire _1055;
    wire [3:0] _1045;
    wire _1047;
    wire _1056;
    wire _1043;
    wire _1039;
    wire _1040;
    wire _1037;
    wire _1041;
    wire _1044;
    wire _1035;
    reg [2:0] _1029;
    wire [15:0] _1030;
    wire _1031;
    wire _1025;
    wire _1032;
    wire _1023;
    wire _1033;
    wire _1036;
    wire [1:0] _1022;
    reg _1057;
    wire _1021;
    wire _1058;
    wire _1018;
    wire [3:0] _1016;
    reg _1017;
    wire _1019;
    wire [15:0] _1011;
    wire _1013;
    wire [15:0] _1002;
    wire [16:0] _1003;
    wire [16:0] _1004;
    reg [16:0] _1007;
    wire _1008;
    wire _1009;
    wire [15:0] _998;
    wire _1000;
    wire _982;
    wire [2:0] _984;
    wire _979;
    wire [2:0] _981;
    wire _985;
    wire [2:0] _986;
    wire _974;
    wire [2:0] _976;
    wire _971;
    wire [2:0] _973;
    wire _977;
    wire [2:0] _978;
    wire _987;
    wire [2:0] _988;
    wire _964;
    wire [2:0] _966;
    wire _961;
    wire [2:0] _963;
    wire _967;
    wire [2:0] _968;
    wire _956;
    wire [2:0] _958;
    wire [7:0] _952;
    wire _953;
    wire [2:0] _955;
    wire _959;
    wire [2:0] _960;
    wire _969;
    wire [2:0] _970;
    wire _989;
    wire [2:0] _990;
    wire [16:0] _991;
    wire [111:0] _948;
    wire [15:0] _949;
    wire [16:0] _950;
    wire [16:0] _992;
    reg [16:0] _995;
    wire [16:0] _947;
    wire _996;
    wire _997;
    wire _1001;
    wire _1010;
    wire [1:0] _943;
    reg [15:0] _944;
    wire _946;
    wire _1014;
    wire [7:0] _937;
    wire _939;
    wire _940;
    wire _936;
    wire _941;
    wire [7:0] _930;
    wire [7:0] _928;
    wire [7:0] _929;
    wire [7:0] _931;
    wire _933;
    wire _934;
    wire _942;
    wire _1015;
    wire _1020;
    wire _1059;
    wire _1060;
    wire _1064;
    wire f_fire2;
    wire [1:0] _1068;
    wire [1:0] f_policy;
    wire _787;
    wire [7:0] f_chgmask3;
    wire f_valid3;
    wire [7:0] _777;
    wire [7:0] f_chgmask2;
    wire f_valid2;
    wire [7:0] _771;
    wire [7:0] _765;
    wire [7:0] f_chgmask0;
    wire [7:0] _759;
    wire [7:0] f_watch;
    wire [7:0] _760;
    wire [7:0] _766;
    wire [7:0] _772;
    wire [7:0] f_relevant;
    wire [7:0] _779;
    wire _781;
    wire _782;
    wire f_amb_now;
    wire _784;
    wire _788;
    wire [7:0] _750;
    wire [7:0] _3026;
    wire [7:0] _3027;
    wire _3023;
    wire [7:0] _3025;
    wire _3022;
    wire [7:0] _3028;
    wire [7:0] _3030;
    wire [7:0] _132;
    reg [7:0] _749;
    wire [7:0] f_multi_eff;
    wire [7:0] _923;
    wire _925;
    wire _916;
    wire _912;
    wire _913;
    wire _910;
    wire _914;
    wire _917;
    wire [3:0] _907;
    wire _909;
    wire _918;
    wire _905;
    wire _901;
    wire _902;
    wire _899;
    wire _903;
    wire _906;
    wire _897;
    reg [2:0] _891;
    wire [15:0] _892;
    wire _893;
    wire _887;
    wire _894;
    wire _885;
    wire _895;
    wire _898;
    wire [1:0] _884;
    reg _919;
    wire [1:0] _134;
    wire [1:0] _3031;
    wire [1:0] _135;
    reg [1:0] _704;
    wire _706;
    wire _883;
    wire _920;
    wire _880;
    wire _3035;
    wire _3033;
    wire _3036;
    wire _3038;
    wire _3040;
    wire _136;
    reg _697;
    wire [15:0] _3047;
    wire [15:0] _3048;
    wire _3050;
    wire _3041;
    wire _3051;
    wire _3053;
    wire _3054;
    wire _3055;
    wire _3056;
    wire _3058;
    wire _3060;
    wire _137;
    reg _694;
    wire [15:0] _139;
    wire [15:0] _141;
    wire [15:0] _3098;
    wire [15:0] _3099;
    wire [15:0] _3100;
    wire _3102;
    wire _3073;
    wire _3074;
    wire _3076;
    wire _3077;
    wire _3078;
    wire _3079;
    wire _3081;
    wire _142;
    reg g_crc_bad;
    wire _3075;
    wire _3092;
    wire [5:0] _3090;
    wire _3091;
    wire _3093;
    wire _3094;
    wire _3095;
    wire _3096;
    wire _3097;
    wire _3085;
    wire _3083;
    wire _3082;
    wire _3084;
    wire _3086;
    wire _143;
    reg g_resid_chk;
    wire _3103;
    wire _3105;
    wire _3107;
    wire _144;
    reg _691;
    wire _3111;
    wire _3109;
    wire _3112;
    wire _3114;
    wire _3116;
    wire _145;
    reg _683;
    wire [15:0] _3123;
    wire [15:0] _3124;
    wire _3126;
    wire _3117;
    wire _3127;
    wire _3129;
    wire _3130;
    wire _3131;
    wire _3132;
    wire _3134;
    wire _3136;
    wire _146;
    reg _680;
    wire [15:0] _148;
    wire [15:0] _150;
    wire [15:0] _3174;
    wire [15:0] _3175;
    wire [15:0] _3176;
    wire _3178;
    wire _3149;
    wire _3150;
    wire _3152;
    wire _3153;
    wire _3154;
    wire _3155;
    wire _3157;
    wire _151;
    reg g_crc_bad_0;
    wire _3151;
    wire _3168;
    wire _3167;
    wire _3169;
    wire _3170;
    wire _3171;
    wire _3172;
    wire _3173;
    wire _3161;
    wire _3159;
    wire _3158;
    wire _3160;
    wire _3162;
    wire _152;
    reg g_resid_chk_0;
    wire _3179;
    wire _3181;
    wire _3183;
    wire _153;
    reg _677;
    wire [7:0] _155;
    wire [6:0] _668;
    wire [6:0] _667;
    wire _669;
    wire [15:0] _664;
    wire _3188;
    wire _3187;
    wire _3189;
    wire _3186;
    wire _3190;
    wire _3185;
    wire _3191;
    wire [14:0] _3184;
    wire [15:0] _3192;
    wire [15:0] _156;
    reg [15:0] _665;
    wire _666;
    wire [5:0] _661;
    wire [5:0] _3205;
    wire [5:0] _3203;
    wire [5:0] _3206;
    wire _2502;
    wire _2511;
    wire _158;
    wire _2512;
    wire _2503;
    wire _3199;
    wire _3195;
    wire _3193;
    wire _3194;
    wire _3196;
    wire _3200;
    wire f_rx_push;
    wire _2504;
    wire _3201;
    wire [5:0] _3207;
    reg [5:0] _3210;
    wire [5:0] _160;
    wire _662;
    wire _658;
    wire [6:0] _4289;
    wire [7:0] _4290;
    wire _4287;
    wire _4286;
    wire _4285;
    wire _4284;
    wire _4283;
    wire _4282;
    wire _4281;
    wire _4280;
    wire [7:0] _4288;
    wire [5:0] _4272;
    wire [5:0] _4270;
    wire [5:0] _4273;
    wire _1720;
    wire _3226;
    wire _3223;
    wire _162;
    wire _3224;
    wire _1716;
    wire [2:0] _1710;
    wire _1705;
    wire g_tx_bit;
    wire _1706;
    wire _1707;
    wire _1708;
    wire [2:0] _1711;
    wire _1713;
    wire _1714;
    wire _1685;
    wire _1715;
    wire _1717;
    wire _1681;
    wire [5:0] _1672;
    wire _1673;
    wire _1674;
    wire [9:0] _1668;
    wire _1670;
    wire _1671;
    wire _1675;
    wire _4260;
    wire _4261;
    wire [1:0] _4264;
    wire _4253;
    wire _4254;
    wire _4255;
    wire _4256;
    wire [1:0] _4258;
    wire [2:0] _4239;
    wire [2:0] _4236;
    wire _4232;
    wire _4230;
    wire _4231;
    wire _4233;
    wire [2:0] _4237;
    wire _4228;
    wire [2:0] _4240;
    wire _4241;
    wire [2:0] _4222;
    wire _4218;
    wire _4216;
    wire _4217;
    wire _4219;
    wire [2:0] _4223;
    wire _4214;
    wire [2:0] _4225;
    wire _4226;
    wire _4242;
    wire _4243;
    wire _4244;
    wire _4210;
    wire _4208;
    wire _4211;
    wire [15:0] _4203;
    wire _4204;
    wire _4201;
    wire _4205;
    wire _4199;
    wire _4200;
    wire _4206;
    wire _4212;
    wire _4245;
    wire [1:0] _4247;
    wire [1:0] _4249;
    wire [1:0] _4195;
    wire _4191;
    wire [1:0] _4193;
    wire [1:0] _4196;
    wire _3446;
    wire _3447;
    wire _163;
    reg _3213;
    wire _4117;
    wire _4115;
    wire _4116;
    reg _4118;
    wire [2:0] _165;
    wire [2:0] _4099;
    wire [2:0] _4100;
    wire [2:0] _4095;
    wire _4091;
    wire _4089;
    wire _4090;
    wire _4092;
    wire [2:0] _4096;
    wire _4087;
    wire [2:0] _4101;
    wire [2:0] _4102;
    wire [2:0] _4081;
    wire [2:0] _4082;
    wire [2:0] _4077;
    wire _3442;
    wire _3441;
    wire _3440;
    wire _3439;
    wire _3438;
    wire _3437;
    wire _3436;
    wire _3432;
    wire _3431;
    wire _3430;
    wire _3429;
    wire _3428;
    wire _3427;
    wire _3426;
    wire _3418;
    wire _3419;
    reg [7:0] _3420;
    wire _3412;
    wire _3413;
    reg [7:0] _3414;
    wire _3406;
    wire _3407;
    reg [7:0] _3408;
    wire _3400;
    wire _3401;
    reg [7:0] _3402;
    wire _3394;
    wire _3395;
    reg [7:0] _3396;
    wire _3388;
    wire _3389;
    reg [7:0] _3390;
    wire _3382;
    wire _3383;
    reg [7:0] _3384;
    wire _3376;
    wire _3377;
    reg [7:0] _3378;
    wire _3370;
    wire _3371;
    reg [7:0] _3372;
    wire _3364;
    wire _3365;
    reg [7:0] _3366;
    wire _3358;
    wire _3359;
    reg [7:0] _3360;
    wire _3352;
    wire _3353;
    reg [7:0] _3354;
    wire _3346;
    wire _3347;
    reg [7:0] _3348;
    wire _3340;
    wire _3341;
    reg [7:0] _3342;
    wire _3334;
    wire _3335;
    reg [7:0] _3336;
    wire _3328;
    wire _3329;
    reg [7:0] _3330;
    wire _3322;
    wire _3323;
    reg [7:0] _3324;
    wire _3316;
    wire _3317;
    reg [7:0] _3318;
    wire _3310;
    wire _3311;
    reg [7:0] _3312;
    wire _3304;
    wire _3305;
    reg [7:0] _3306;
    wire _3298;
    wire _3299;
    reg [7:0] _3300;
    wire _3292;
    wire _3293;
    reg [7:0] _3294;
    wire _3286;
    wire _3287;
    reg [7:0] _3288;
    wire _3280;
    wire _3281;
    reg [7:0] _3282;
    wire _3274;
    wire _3275;
    reg [7:0] _3276;
    wire _3268;
    wire _3269;
    reg [7:0] _3270;
    wire _3262;
    wire _3263;
    reg [7:0] _3264;
    wire _3256;
    wire _3257;
    reg [7:0] _3258;
    wire _3250;
    wire _3251;
    reg [7:0] _3252;
    wire _3244;
    wire _3245;
    reg [7:0] _3246;
    wire _3238;
    wire _3239;
    reg [7:0] _3240;
    wire [4:0] _3449;
    wire [4:0] _3450;
    wire [4:0] _166;
    reg [4:0] _3230;
    wire _3232;
    wire _3233;
    wire [7:0] _3517;
    wire [7:0] _3518;
    wire [7:0] _3468;
    wire [7:0] _3466;
    wire [7:0] _3469;
    wire [7:0] _167;
    reg [7:0] _3455;
    wire [7:0] _3464;
    wire [7:0] _3465;
    wire [7:0] _3510;
    wire [7:0] _3477;
    wire [7:0] _3475;
    wire [7:0] _3478;
    wire [7:0] _168;
    reg [7:0] _3474;
    wire [6:0] _3495;
    wire [7:0] _3496;
    wire [6:0] _3493;
    wire _3491;
    wire _3490;
    wire _3489;
    wire _3488;
    wire _3487;
    wire _3486;
    wire _3485;
    wire _3484;
    wire [2:0] _3482;
    wire [2:0] _3481;
    wire [2:0] _3480;
    wire [2:0] _3479;
    reg [2:0] _3483;
    reg _3492;
    wire [7:0] _3494;
    reg [7:0] _3497;
    wire [7:0] _3498;
    wire [7:0] _169;
    reg [7:0] _657;
    wire _3476;
    wire _3502;
    wire _3470;
    wire _3471;
    wire _3500;
    wire [1:0] _1859;
    wire [1:0] _1858;
    wire [1:0] _1857;
    wire [1:0] _1856;
    reg [1:0] _1860;
    wire [1:0] _1862;
    wire f_eng_push;
    wire _1865;
    wire _1871;
    wire _1868;
    wire _1869;
    wire _1867;
    wire _1870;
    wire _1872;
    wire _3503;
    wire _170;
    reg _1851;
    wire [7:0] _3509;
    wire _3467;
    wire _3507;
    wire _1814;
    wire [2:0] _1808;
    wire _1803;
    wire g_tx_bit_0;
    wire _1804;
    wire _1805;
    wire _1806;
    wire [2:0] _1809;
    wire _1811;
    wire _1812;
    wire _1783;
    wire _1813;
    wire _1815;
    wire _1779;
    wire _1780;
    wire _1816;
    wire _3451;
    wire _3452;
    wire _3505;
    wire _3508;
    wire _171;
    reg _1749;
    wire _1819;
    wire _1818;
    wire _1820;
    wire [7:0] _3511;
    wire [7:0] _3519;
    wire [7:0] _172;
    wire [7:0] _173;
    wire [7:0] _175;
    wire [7:0] _3220;
    reg [7:0] _3234;
    wire [4:0] _3908;
    wire _3905;
    wire _1948;
    wire _1784;
    wire _3895;
    wire _3896;
    wire [1:0] _3899;
    wire _3888;
    wire _3889;
    wire _3890;
    wire _3891;
    wire [1:0] _3893;
    wire [2:0] _3874;
    wire [2:0] _3871;
    wire _3867;
    wire _3865;
    wire _3866;
    wire _3868;
    wire [2:0] _3872;
    wire _3863;
    wire [2:0] _3875;
    wire _3876;
    wire [2:0] _3857;
    wire _3853;
    wire _3851;
    wire _3852;
    wire _3854;
    wire [2:0] _3858;
    wire _3849;
    wire [2:0] _3860;
    wire _3861;
    wire _3877;
    wire _3878;
    wire _3879;
    wire _3845;
    wire _3843;
    wire _3846;
    wire [15:0] _3838;
    wire _3839;
    wire _3836;
    wire _3840;
    wire _3834;
    wire _3835;
    wire _3841;
    wire _3847;
    wire _3880;
    wire [1:0] _3882;
    wire [1:0] _3884;
    wire [1:0] _3830;
    wire _3826;
    wire [1:0] _3828;
    wire [1:0] _3831;
    wire _3547;
    wire _3548;
    wire _176;
    reg _3522;
    wire _3756;
    wire _3754;
    wire _3755;
    reg _3757;
    wire [2:0] _178;
    wire [2:0] _3738;
    wire [2:0] _3739;
    wire [2:0] _3734;
    wire _3730;
    wire _3728;
    wire _3729;
    wire _3731;
    wire [2:0] _3735;
    wire _3726;
    wire [2:0] _3740;
    wire [2:0] _3741;
    wire [2:0] _3720;
    wire [2:0] _3721;
    wire [2:0] _3716;
    wire _3543;
    wire _3542;
    wire _3541;
    wire _3540;
    wire _3539;
    wire _3538;
    wire _3537;
    wire _3533;
    wire _3532;
    wire _3531;
    wire _3530;
    wire _3529;
    wire _3528;
    wire _3527;
    wire [7:0] _3524;
    wire [6:0] _3461;
    wire [7:0] _3462;
    wire [6:0] _3459;
    wire [7:0] _3460;
    wire [7:0] _3463;
    wire [7:0] _3553;
    wire [7:0] _3554;
    wire [7:0] _3555;
    wire [7:0] _3556;
    wire [7:0] _3549;
    wire [7:0] _3550;
    wire [7:0] _3551;
    wire [7:0] _3552;
    wire [7:0] _3557;
    wire [7:0] _179;
    reg [7:0] g_byte;
    wire _1945;
    wire _1942;
    wire _1943;
    wire _1946;
    wire [7:0] _3525;
    wire _3526;
    wire [7:0] _3534;
    wire _181;
    wire [7:0] _3535;
    wire _3536;
    wire [2:0] _3565;
    wire [5:0] _1770;
    wire _1771;
    wire _1772;
    wire [9:0] _1766;
    wire _1768;
    wire _1769;
    wire _1773;
    wire _1774;
    wire [2:0] _3566;
    wire [2:0] _3567;
    wire [2:0] _3568;
    wire [2:0] _3569;
    wire [2:0] _3559;
    wire [2:0] _3560;
    wire [2:0] _3561;
    wire [2:0] _3562;
    wire [2:0] _3563;
    wire [2:0] _3570;
    wire [2:0] _3572;
    wire [2:0] _182;
    reg [2:0] g_bitpos;
    reg _3544;
    wire _184;
    wire [31:0] _186;
    wire [30:0] _3625;
    wire [31:0] _3627;
    wire _3618;
    wire _3619;
    wire [31:0] _3621;
    wire [30:0] _3615;
    wire [31:0] _3617;
    wire [31:0] _3622;
    wire [5:0] _3611;
    wire _3612;
    wire _3613;
    wire [9:0] _3606;
    wire _3608;
    wire _3609;
    wire _3605;
    wire _3610;
    wire _3614;
    wire [31:0] _3623;
    wire [31:0] _3624;
    wire [5:0] _188;
    wire [5:0] _3582;
    wire [5:0] _3583;
    wire [5:0] _3584;
    wire [5:0] _3585;
    wire [5:0] _3576;
    wire [5:0] _3577;
    wire [5:0] _3578;
    wire [5:0] _3579;
    wire [5:0] _3580;
    wire [5:0] _3586;
    wire [5:0] _3587;
    wire [5:0] _3589;
    wire [5:0] _189;
    reg [5:0] g_left;
    wire _1799;
    wire _1800;
    wire _3065;
    wire _3064;
    wire _3066;
    wire _3067;
    wire [31:0] _3628;
    wire [31:0] _3629;
    wire [31:0] _3630;
    wire [31:0] _191;
    wire _3596;
    wire _3597;
    wire [31:0] _3599;
    wire [30:0] _3593;
    wire [31:0] _3595;
    wire [31:0] _3600;
    wire [30:0] _3590;
    wire [31:0] _3592;
    wire [31:0] _3601;
    wire [31:0] _3602;
    wire [31:0] _3603;
    wire [31:0] _3604;
    wire [31:0] _3631;
    wire [31:0] _3632;
    wire [31:0] _3634;
    wire [31:0] _192;
    reg [31:0] g_crc;
    wire _3071;
    wire _3072;
    wire [7:0] _3650;
    wire [7:0] _3651;
    wire [7:0] _193;
    reg [7:0] g_lim;
    wire [15:0] _1762;
    wire [15:0] _195;
    wire [14:0] _3045;
    wire [15:0] _3046;
    wire [15:0] _3652;
    wire [15:0] _3653;
    wire [15:0] _3654;
    wire [15:0] _3656;
    wire [15:0] _196;
    reg [15:0] g_sr;
    wire [3:0] _3642;
    wire [3:0] _198;
    wire _3643;
    wire [3:0] _3644;
    wire [7:0] _3646;
    wire [5:0] _200;
    wire [7:0] _3640;
    wire [7:0] _3647;
    wire [15:0] _3648;
    wire _3649;
    wire _3677;
    wire [5:0] _202;
    wire [5:0] _3663;
    wire _3664;
    wire [9:0] _3659;
    wire _3661;
    wire _204;
    wire _3657;
    wire _206;
    wire _3658;
    wire _3662;
    wire _3665;
    wire _3667;
    wire _3668;
    wire _3669;
    wire _3670;
    wire _3671;
    wire _3673;
    wire _3675;
    wire _207;
    reg g_len_cap;
    wire _3678;
    wire _3680;
    wire _208;
    reg g_len_known;
    wire [15:0] _1763;
    wire [15:0] _3700;
    wire _1751;
    wire _1765;
    wire [15:0] _3701;
    wire _1750;
    wire [15:0] _3702;
    wire _3683;
    wire _3681;
    wire _3682;
    wire _3684;
    wire _3686;
    wire _209;
    reg g_last;
    wire _1637;
    wire _1634;
    wire _1638;
    wire _3688;
    wire _3689;
    wire _3690;
    wire _3692;
    wire _210;
    reg g_prev;
    wire _1631;
    wire _1628;
    wire _1632;
    wire _1639;
    wire _1640;
    wire _1641;
    wire [15:0] _3703;
    wire [15:0] _3694;
    wire [15:0] _3695;
    wire [15:0] _3696;
    wire [15:0] _3697;
    wire [15:0] _3698;
    wire [15:0] _3704;
    wire [15:0] _3706;
    wire [15:0] _211;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _3545;
    wire _3546;
    wire _3712;
    wire _3710;
    wire _3711;
    wire _3713;
    wire [2:0] _3717;
    wire _3708;
    wire [2:0] _3722;
    wire [2:0] _3723;
    wire [2:0] _3724;
    wire [2:0] _3742;
    wire [2:0] _3744;
    wire [2:0] _212;
    reg [2:0] g_run;
    wire _1625;
    wire [1:0] _214;
    wire _1620;
    wire _1621;
    wire _1626;
    wire _1794;
    wire _1801;
    wire _3758;
    wire _3759;
    wire _1789;
    wire _1787;
    wire _1790;
    wire _1791;
    wire _1792;
    wire _3751;
    wire _3748;
    wire _3745;
    wire _3746;
    wire _3749;
    wire _3750;
    wire _3752;
    wire _3760;
    wire _3762;
    wire _3764;
    wire _3766;
    wire _3768;
    wire _215;
    reg f_lane1_out;
    wire _1609;
    wire _1610;
    wire _1603;
    wire _1604;
    wire _1600;
    wire _217;
    wire _1597;
    wire _1598;
    wire _1599;
    wire _1601;
    wire _1605;
    wire _1606;
    wire _1611;
    wire [1:0] _3833;
    wire _1592;
    wire _1593;
    reg _1589;
    wire _1590;
    wire _1582;
    wire _1581;
    wire _1580;
    wire _1579;
    wire _1578;
    wire _1577;
    wire _1576;
    wire _1575;
    wire [2:0] _219;
    reg _1583;
    reg _1586;
    wire _1591;
    wire _221;
    wire _1594;
    wire _1573;
    wire _1570;
    wire _1563;
    wire _1561;
    wire [13:0] _1552;
    wire [15:0] _1553;
    wire [14:0] _1549;
    wire [15:0] _1550;
    wire [15:0] _1554;
    wire [14:0] _1546;
    wire [15:0] _1547;
    wire _1544;
    wire [15:0] _1555;
    reg [15:0] _1558;
    wire _1559;
    wire [13:0] _1536;
    wire [15:0] _1537;
    reg [15:0] _1540;
    wire _3814;
    wire _3815;
    wire [15:0] _3816;
    wire [15:0] _3818;
    wire [15:0] _3820;
    wire _3798;
    wire [14:0] _1565;
    wire [15:0] _1566;
    reg [15:0] _1569;
    wire [16:0] _3794;
    wire _3795;
    wire [16:0] _3788;
    reg [16:0] _3791;
    wire [16:0] _3783;
    wire [15:0] _223;
    wire [16:0] _3782;
    wire [16:0] _3784;
    reg [16:0] _3787;
    wire [7:0] _225;
    wire [8:0] _3802;
    wire [7:0] _3804;
    wire [7:0] _3805;
    wire [7:0] _3806;
    wire [7:0] _3808;
    wire [7:0] _226;
    reg [7:0] _3776;
    wire [8:0] _3801;
    wire [8:0] _3803;
    wire _3809;
    wire _3810;
    wire _3811;
    wire _3813;
    wire _227;
    reg _3781;
    wire [16:0] _3792;
    wire [16:0] _3778;
    wire _3793;
    wire _3796;
    wire _3799;
    wire _3777;
    wire _3800;
    wire [15:0] _3822;
    wire _3772;
    wire _3770;
    wire _688;
    wire _3769;
    wire _3771;
    wire _3773;
    wire [15:0] _3823;
    wire [15:0] _3825;
    wire [15:0] _228;
    reg [15:0] _1534;
    wire _1541;
    wire _1542;
    wire _1531;
    wire _1543;
    wire _1560;
    wire _1562;
    wire _1571;
    wire [1:0] _230;
    wire _1527;
    wire _1528;
    wire _1525;
    wire _1529;
    wire _1522;
    reg _1519;
    wire _1512;
    wire _1511;
    wire _1510;
    wire _1509;
    wire _1508;
    wire _1507;
    wire _1506;
    wire _1505;
    wire [2:0] _232;
    reg _1513;
    reg _1516;
    wire _1520;
    wire _1521;
    wire _1523;
    wire _1530;
    wire _1574;
    wire _234;
    wire _1595;
    wire _236;
    wire _1504;
    wire _1596;
    wire [1:0] _3885;
    wire _1782;
    wire [1:0] _3887;
    wire _3574;
    wire [1:0] _3894;
    wire _1501;
    wire [1:0] _3900;
    wire _1498;
    wire _1499;
    wire [1:0] _3902;
    wire [1:0] _237;
    reg [1:0] g_mode;
    wire _1503;
    wire _1785;
    wire _1793;
    wire _1947;
    wire _1949;
    wire _1940;
    wire _1939;
    wire _1941;
    wire _1950;
    wire _1931;
    wire _1929;
    wire _1932;
    wire _3903;
    wire _3904;
    wire _238;
    wire _3906;
    wire [4:0] _3909;
    wire [4:0] _239;
    reg [4:0] _3219;
    reg [7:0] _3421;
    wire [7:0] _3423;
    wire [6:0] _3514;
    wire [7:0] _3515;
    wire [6:0] _3512;
    wire [7:0] _3513;
    wire [7:0] _3516;
    wire [7:0] _3914;
    wire [7:0] _3915;
    wire [7:0] _3916;
    wire [7:0] _3917;
    wire [7:0] _3910;
    wire [7:0] _3911;
    wire [7:0] _3912;
    wire [7:0] _3913;
    wire [7:0] _3918;
    wire [7:0] _240;
    reg [7:0] g_byte_0;
    wire _1937;
    wire _1934;
    wire _1935;
    wire _1938;
    wire [7:0] _3424;
    wire _3425;
    wire [7:0] _3433;
    wire _242;
    wire [7:0] _3434;
    wire _3435;
    wire [2:0] _3926;
    wire [2:0] _3927;
    wire [2:0] _3928;
    wire [2:0] _3929;
    wire [2:0] _3930;
    wire [2:0] _3920;
    wire [2:0] _3921;
    wire [2:0] _3922;
    wire [2:0] _3923;
    wire [2:0] _3924;
    wire [2:0] _3931;
    wire [2:0] _3933;
    wire [2:0] _243;
    reg [2:0] g_bitpos_0;
    reg _3443;
    wire _245;
    wire [31:0] _247;
    wire [30:0] _3986;
    wire [31:0] _3988;
    wire _3979;
    wire _3980;
    wire [31:0] _3982;
    wire [30:0] _3976;
    wire [31:0] _3978;
    wire [31:0] _3983;
    wire [5:0] _3972;
    wire _3973;
    wire _3974;
    wire [9:0] _3967;
    wire _3969;
    wire _3970;
    wire _3966;
    wire _3971;
    wire _3975;
    wire [31:0] _3984;
    wire [31:0] _3985;
    wire [5:0] _249;
    wire [5:0] _3943;
    wire [5:0] _3944;
    wire [5:0] _3945;
    wire [5:0] _3946;
    wire [5:0] _3937;
    wire [5:0] _3938;
    wire [5:0] _3939;
    wire [5:0] _3940;
    wire [5:0] _3941;
    wire [5:0] _3947;
    wire [5:0] _3948;
    wire [5:0] _3950;
    wire [5:0] _250;
    reg [5:0] g_left_0;
    wire _1701;
    wire _1702;
    wire _3141;
    wire _3140;
    wire _3142;
    wire _3143;
    wire [31:0] _3989;
    wire [31:0] _3990;
    wire [31:0] _3991;
    wire [31:0] _252;
    wire _3957;
    wire _3958;
    wire [31:0] _3960;
    wire [30:0] _3954;
    wire [31:0] _3956;
    wire [31:0] _3961;
    wire [30:0] _3951;
    wire [31:0] _3953;
    wire [31:0] _3962;
    wire [31:0] _3963;
    wire [31:0] _3964;
    wire [31:0] _3965;
    wire [31:0] _3992;
    wire [31:0] _3993;
    wire [31:0] _3995;
    wire [31:0] _253;
    reg [31:0] g_crc_0;
    wire _3147;
    wire _3148;
    wire [7:0] _4011;
    wire [7:0] _4012;
    wire [7:0] _254;
    reg [7:0] g_lim_0;
    wire [15:0] _1664;
    wire [15:0] _256;
    wire [14:0] _3121;
    wire [15:0] _3122;
    wire [15:0] _4013;
    wire [15:0] _4014;
    wire [15:0] _4015;
    wire [15:0] _4017;
    wire [15:0] _257;
    reg [15:0] g_sr_0;
    wire [3:0] _4003;
    wire [3:0] _259;
    wire _4004;
    wire [3:0] _4005;
    wire [7:0] _4007;
    wire [5:0] _261;
    wire [7:0] _4001;
    wire [7:0] _4008;
    wire [15:0] _4009;
    wire _4010;
    wire _4038;
    wire [5:0] _263;
    wire [5:0] _4024;
    wire _4025;
    wire [9:0] _4020;
    wire _4022;
    wire _265;
    wire _4018;
    wire _267;
    wire _4019;
    wire _4023;
    wire _4026;
    wire _4028;
    wire _4029;
    wire _4030;
    wire _4031;
    wire _4032;
    wire _4034;
    wire _4036;
    wire _268;
    reg g_len_cap_0;
    wire _4039;
    wire _4041;
    wire _269;
    reg g_len_known_0;
    wire [15:0] _1665;
    wire [15:0] _4061;
    wire [15:0] _4062;
    wire _1652;
    wire [15:0] _4063;
    wire _4044;
    wire _4042;
    wire _4043;
    wire _4045;
    wire _4047;
    wire _270;
    reg g_last_0;
    wire _1485;
    wire _1482;
    wire _1486;
    wire _4049;
    wire _4050;
    wire _4051;
    wire _4053;
    wire _271;
    reg g_prev_0;
    wire _1479;
    wire _1476;
    wire _1480;
    wire _1487;
    wire _1488;
    wire _1489;
    wire [15:0] _4064;
    wire [15:0] _4055;
    wire [15:0] _4056;
    wire [15:0] _4057;
    wire [15:0] _4058;
    wire [15:0] _4059;
    wire [15:0] _4065;
    wire [15:0] _4067;
    wire [15:0] _272;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _3444;
    wire _3445;
    wire _4073;
    wire _4071;
    wire _4072;
    wire _4074;
    wire [2:0] _4078;
    wire _4069;
    wire [2:0] _4083;
    wire [2:0] _4084;
    wire [2:0] _4085;
    wire [2:0] _4103;
    wire [2:0] _4105;
    wire [2:0] _273;
    reg [2:0] g_run_0;
    wire _1473;
    wire [1:0] _275;
    wire _1468;
    wire _1469;
    wire _1474;
    wire _1696;
    wire _1703;
    wire _4119;
    wire _1686;
    wire _1687;
    wire _1695;
    wire _4120;
    wire _1691;
    wire _1689;
    wire _1692;
    wire _1693;
    wire _1694;
    wire _4112;
    wire _4109;
    wire _4106;
    wire _4107;
    wire _4110;
    wire _4111;
    wire _4113;
    wire _4121;
    wire _4123;
    wire _4125;
    wire _4127;
    wire _4129;
    wire _276;
    reg f_lane0_out;
    wire _1457;
    wire _1458;
    wire _1440;
    wire _1441;
    reg _1437;
    wire _1438;
    wire _1430;
    wire _1429;
    wire _1428;
    wire _1427;
    wire _1426;
    wire _1425;
    wire _1424;
    wire _1423;
    wire [2:0] _278;
    reg _1431;
    reg _1434;
    wire _1439;
    wire _280;
    wire _1442;
    wire _1421;
    wire _1418;
    wire _1411;
    wire _1409;
    wire [13:0] _1400;
    wire [15:0] _1401;
    wire [14:0] _1397;
    wire [15:0] _1398;
    wire [15:0] _1402;
    wire [14:0] _1394;
    wire [15:0] _1395;
    wire _1392;
    wire [15:0] _1403;
    reg [15:0] _1406;
    wire _1407;
    wire [13:0] _1384;
    wire [15:0] _1385;
    reg [15:0] _1388;
    wire _4175;
    wire _4176;
    wire [15:0] _4177;
    wire [15:0] _4179;
    wire [15:0] _4181;
    wire _4159;
    wire [14:0] _1413;
    wire [15:0] _1414;
    reg [15:0] _1417;
    wire [16:0] _4155;
    wire _4156;
    wire [16:0] _4149;
    reg [16:0] _4152;
    wire [15:0] _282;
    wire [16:0] _4143;
    wire [16:0] _4145;
    reg [16:0] _4148;
    wire [7:0] _284;
    wire [8:0] _4163;
    wire [7:0] _4165;
    wire [7:0] _4166;
    wire [7:0] _4167;
    wire [7:0] _4169;
    wire [7:0] _285;
    reg [7:0] _4137;
    wire [8:0] _4162;
    wire [8:0] _4164;
    wire _4170;
    wire _4171;
    wire _4172;
    wire _4174;
    wire _286;
    reg _4142;
    wire [16:0] _4153;
    wire [16:0] _4139;
    wire _4154;
    wire _4157;
    wire _4160;
    wire _4138;
    wire _4161;
    wire [15:0] _4183;
    wire _4133;
    wire _4131;
    wire _674;
    wire _4130;
    wire _4132;
    wire _4134;
    wire [15:0] _4184;
    wire [15:0] _4186;
    wire [15:0] _287;
    reg [15:0] _1382;
    wire _1389;
    wire _1390;
    wire _1379;
    wire _1391;
    wire _1408;
    wire _1410;
    wire _1419;
    wire _1375;
    wire _1376;
    wire _1373;
    wire _1377;
    wire _1370;
    reg _1367;
    wire _1360;
    wire _1359;
    wire _1358;
    wire _1357;
    wire _1356;
    wire _1355;
    wire _1354;
    wire _1353;
    wire [2:0] _289;
    reg _1361;
    reg _1364;
    wire _1368;
    wire _1369;
    wire _1371;
    wire _1378;
    wire _1422;
    wire _1443;
    wire [1:0] _291;
    wire _1451;
    wire _1452;
    wire _293;
    wire _1448;
    wire _295;
    wire _297;
    wire _1445;
    wire _1446;
    wire _1447;
    wire _1449;
    wire _1453;
    wire _1454;
    wire _1459;
    wire [1:0] _4198;
    wire [1:0] _4250;
    wire _1684;
    wire [1:0] _4252;
    wire _3935;
    wire [1:0] _4259;
    wire _1349;
    wire [1:0] _4265;
    wire [2:0] _2765;
    wire [2:0] _2764;
    wire [2:0] _2763;
    wire [2:0] _2762;
    reg [2:0] _2766;
    wire _2758;
    wire _2757;
    wire _2756;
    wire _2755;
    reg _2759;
    wire _4187;
    wire _4188;
    wire [2:0] _4190;
    wire [2:0] _298;
    wire _1346;
    wire _1347;
    wire [1:0] _4267;
    wire [1:0] _299;
    reg [1:0] g_mode_0;
    wire _1351;
    wire _1352;
    wire _1444;
    wire _1653;
    wire _1667;
    wire _1676;
    wire _1682;
    wire _1718;
    wire _3197;
    wire _301;
    wire _3198;
    wire _302;
    wire _3225;
    wire _3227;
    wire _4268;
    wire [5:0] _4274;
    reg [5:0] _4277;
    wire [5:0] _303;
    wire _660;
    wire [7:0] _4279;
    wire [1:0] _1926;
    wire [1:0] _1924;
    wire [1:0] _1923;
    wire [1:0] _1922;
    wire [1:0] _1921;
    reg [1:0] _1925;
    wire [1:0] _1927;
    reg [7:0] _4291;
    wire [7:0] _4292;
    wire [7:0] _304;
    reg [7:0] _653;
    wire _654;
    wire [7:0] _4303;
    wire [7:0] _4302;
    wire [7:0] _4301;
    wire [1:0] _4298;
    wire [111:0] _773;
    wire [1:0] _4296;
    wire [111:0] _767;
    wire [1:0] _4295;
    wire [1:0] _4294;
    wire [1:0] _4293;
    reg [1:0] _4297;
    wire [1:0] _4299;
    reg [7:0] _4304;
    wire [7:0] _4305;
    wire [7:0] _305;
    reg [7:0] _648;
    wire _650;
    wire [3:0] _878;
    reg _879;
    wire _881;
    wire [15:0] _873;
    wire _875;
    wire [15:0] _864;
    wire [16:0] _865;
    wire [16:0] _866;
    reg [16:0] _869;
    wire _870;
    wire _871;
    wire [15:0] _860;
    wire _862;
    wire [2:0] _608;
    wire [2:0] _4320;
    wire _4316;
    wire _4317;
    wire _4314;
    wire _4318;
    wire [2:0] _4321;
    wire _4311;
    wire _4312;
    wire _4310;
    wire _4313;
    wire [2:0] _4323;
    wire _4307;
    wire [2:0] _4309;
    wire _4306;
    wire [2:0] _4324;
    wire [2:0] _306;
    reg [2:0] _604;
    wire _606;
    wire [2:0] _609;
    wire _599;
    wire _600;
    wire _598;
    wire _601;
    wire [2:0] _611;
    wire _595;
    wire _596;
    wire [2:0] _612;
    wire _844;
    wire [2:0] _846;
    wire [2:0] _587;
    wire [2:0] _4339;
    wire _4335;
    wire _4336;
    wire _4333;
    wire _4337;
    wire [2:0] _4340;
    wire _4330;
    wire _4331;
    wire _4329;
    wire _4332;
    wire [2:0] _4342;
    wire _4326;
    wire [2:0] _4328;
    wire _4325;
    wire [2:0] _4343;
    wire [2:0] _307;
    reg [2:0] _583;
    wire _585;
    wire [2:0] _588;
    wire _578;
    wire _579;
    wire _577;
    wire _580;
    wire [2:0] _590;
    wire _574;
    wire _575;
    wire [2:0] _591;
    wire _841;
    wire [2:0] _843;
    wire _847;
    wire [2:0] _848;
    wire [2:0] _564;
    wire [2:0] _4358;
    wire _4354;
    wire _4355;
    wire _4352;
    wire _4356;
    wire [2:0] _4359;
    wire _4349;
    wire _4350;
    wire _4348;
    wire _4351;
    wire [2:0] _4361;
    wire _4345;
    wire [2:0] _4347;
    wire _4344;
    wire [2:0] _4362;
    wire [2:0] _308;
    reg [2:0] _560;
    wire _562;
    wire [2:0] _565;
    wire _555;
    wire _556;
    wire _554;
    wire _557;
    wire [2:0] _567;
    wire _551;
    wire _552;
    wire [2:0] _568;
    wire _836;
    wire [2:0] _838;
    wire [2:0] _543;
    wire [2:0] _4377;
    wire _4373;
    wire _4374;
    wire _4371;
    wire _4375;
    wire [2:0] _4378;
    wire _4368;
    wire _4369;
    wire _4367;
    wire _4370;
    wire [2:0] _4380;
    wire _4364;
    wire [2:0] _4366;
    wire _4363;
    wire [2:0] _4381;
    wire [2:0] _309;
    reg [2:0] _539;
    wire _541;
    wire [2:0] _544;
    wire _534;
    wire _535;
    wire _533;
    wire _536;
    wire [2:0] _546;
    wire _530;
    wire _531;
    wire [2:0] _547;
    wire _833;
    wire [2:0] _835;
    wire _839;
    wire [2:0] _840;
    wire _849;
    wire [2:0] _850;
    wire [2:0] _518;
    wire [2:0] _4396;
    wire _4392;
    wire _4393;
    wire _4390;
    wire _4394;
    wire [2:0] _4397;
    wire _4387;
    wire _4388;
    wire _4386;
    wire _4389;
    wire [2:0] _4399;
    wire _4383;
    wire [2:0] _4385;
    wire _4382;
    wire [2:0] _4400;
    wire [2:0] _310;
    reg [2:0] _514;
    wire _516;
    wire [2:0] _519;
    wire _509;
    wire _510;
    wire _508;
    wire _511;
    wire [2:0] _521;
    wire _505;
    wire _506;
    wire [2:0] _522;
    wire _826;
    wire [2:0] _828;
    wire [2:0] _497;
    wire [2:0] _4415;
    wire _4411;
    wire _4412;
    wire _4409;
    wire _4413;
    wire [2:0] _4416;
    wire _4406;
    wire _4407;
    wire _4405;
    wire _4408;
    wire [2:0] _4418;
    wire _4402;
    wire [2:0] _4404;
    wire _4401;
    wire [2:0] _4419;
    wire [2:0] _311;
    reg [2:0] _493;
    wire _495;
    wire [2:0] _498;
    wire _488;
    wire _489;
    wire _487;
    wire _490;
    wire [2:0] _500;
    wire _484;
    wire _485;
    wire [2:0] _501;
    wire _823;
    wire [2:0] _825;
    wire _829;
    wire [2:0] _830;
    wire [2:0] _474;
    wire [2:0] _4434;
    wire _4430;
    wire _4431;
    wire _4428;
    wire _4432;
    wire [2:0] _4435;
    wire _4425;
    wire _4426;
    wire _4424;
    wire _4427;
    wire [2:0] _4437;
    wire _4421;
    wire [2:0] _4423;
    wire _4420;
    wire [2:0] _4438;
    wire [2:0] _312;
    reg [2:0] _470;
    wire _472;
    wire [2:0] _475;
    wire _465;
    wire _466;
    wire _464;
    wire _467;
    wire [2:0] _477;
    wire _461;
    wire _462;
    wire [2:0] _478;
    wire _818;
    wire [2:0] _820;
    wire [2:0] _453;
    wire [2:0] _4453;
    wire _4449;
    wire _4450;
    wire _4447;
    wire _4451;
    wire [2:0] _4454;
    wire _4444;
    wire _4445;
    wire _4443;
    wire _4446;
    wire [2:0] _4456;
    wire _4440;
    wire [2:0] _4442;
    wire _4439;
    wire [2:0] _4457;
    wire [2:0] _313;
    reg [2:0] _449;
    wire _451;
    wire [2:0] _454;
    wire _444;
    wire _445;
    wire _443;
    wire _446;
    wire [2:0] _456;
    wire _440;
    wire _441;
    wire [2:0] _457;
    wire [7:0] _814;
    wire _815;
    wire [2:0] _817;
    wire _821;
    wire [2:0] _822;
    wire _831;
    wire [2:0] _832;
    wire _851;
    wire [2:0] _852;
    wire [16:0] _853;
    wire _4460;
    wire [127:0] _4461;
    wire _4458;
    wire [127:0] _4462;
    wire [127:0] _314;
    reg [127:0] _362;
    wire _429;
    wire _430;
    wire [127:0] _431;
    wire _4465;
    wire [127:0] _4466;
    wire _4463;
    wire [127:0] _4467;
    wire [127:0] _315;
    reg [127:0] _359;
    wire _425;
    wire _426;
    wire [127:0] _427;
    wire _4470;
    wire [127:0] _4471;
    wire _4468;
    wire [127:0] _4472;
    wire [127:0] _316;
    reg [127:0] _356;
    wire _421;
    wire _422;
    wire [127:0] _423;
    wire [127:0] _318;
    wire _417;
    wire _418;
    wire [127:0] _419;
    wire [511:0] _432;
    wire [111:0] _810;
    wire [15:0] _811;
    wire [16:0] _812;
    wire [16:0] _854;
    reg [16:0] _857;
    wire gnd;
    wire [16:0] _809;
    wire _858;
    wire _859;
    wire _863;
    wire _872;
    wire [15:0] _4500;
    wire _4496;
    wire _4497;
    wire _4498;
    wire [15:0] _4501;
    wire _4480;
    wire _4481;
    wire [15:0] _4503;
    wire [15:0] _4505;
    wire [15:0] _319;
    reg [15:0] _405;
    wire [15:0] _4517;
    wire _4513;
    wire _4514;
    wire [8:0] _4492;
    wire _4493;
    wire [5:0] _4490;
    wire [5:0] _4489;
    wire _4491;
    wire [8:0] _4484;
    wire [8:0] _4506;
    wire [8:0] _4507;
    wire [8:0] _4509;
    wire [8:0] _320;
    reg [8:0] _4485;
    wire [2:0] _4486;
    wire _4488;
    wire [1:0] _4482;
    reg _4494;
    wire _4515;
    wire [15:0] _4518;
    wire _4510;
    wire _4511;
    wire [15:0] _4520;
    wire [15:0] _4522;
    wire [15:0] _321;
    reg [15:0] _402;
    wire [1:0] _805;
    reg [15:0] _806;
    wire _808;
    wire _876;
    reg [7:0] _387;
    wire [7:0] f_chg_now;
    wire _4524;
    wire [7:0] _4526;
    wire _4523;
    wire [7:0] _4527;
    wire [7:0] _4529;
    wire [7:0] _322;
    reg [7:0] _384;
    wire [7:0] f_changed_all;
    wire [7:0] _799;
    wire _801;
    wire _802;
    wire [7:0] f_chgmask1;
    wire _798;
    wire _803;
    wire [7:0] _792;
    wire [7:0] _790;
    wire vdd;
    wire _324;
    wire _326;
    wire [7:0] _328;
    reg [7:0] _368;
    reg [7:0] _371;
    wire [7:0] _791;
    wire [7:0] _793;
    wire _795;
    wire [111:0] _761;
    wire f_valid1;
    wire _796;
    wire _804;
    wire _877;
    wire _882;
    wire _921;
    wire _922;
    wire _926;
    wire f_fire1;
    wire [1:0] _1070;
    wire [1:0] f_winner;
    reg [2:0] _4477;
    wire [2:0] _4479;
    wire _4530;
    wire _1853;
    wire f_in_fetch;
    wire _1854;
    wire _1855;
    wire _4531;
    wire [15:0] _4540;
    wire [15:0] _4542;
    wire [15:0] _329;
    reg [15:0] _399;
    wire [1:0] _2071;
    reg [15:0] _2072;
    wire [15:0] _2070;
    wire _2073;
    wire [63:0] _756;
    wire _2068;
    wire _2066;
    wire _2067;
    wire _2069;
    wire _2074;
    wire _2079;
    wire _2087;
    wire f_viol_now;
    wire [2:0] _4548;
    wire [2:0] _4551;
    wire _4544;
    wire [2:0] _4552;
    wire _4543;
    wire [2:0] _4555;
    wire [2:0] _4557;
    wire [2:0] _330;
    reg [2:0] _415;
    wire _4560;
    wire [127:0] _4561;
    wire _4558;
    wire [127:0] _4562;
    wire [127:0] _331;
    reg [127:0] _353;
    wire [511:0] _363;
    wire [111:0] _364;
    wire f_valid0;
    wire _378;
    wire _395;
    wire _644;
    wire _701;
    wire _745;
    wire f_in_eval;
    wire _746;
    wire _755;
    wire f_fire0;
    wire _1156;
    wire _1157;
    wire _1252;
    wire [1:0] _4581;
    wire _4566;
    wire [1:0] _4568;
    wire _4564;
    wire [1:0] _4582;
    wire _4563;
    wire [1:0] _4585;
    wire _333;
    wire [1:0] _4587;
    wire [1:0] _4589;
    wire [1:0] _334;
    reg [1:0] _348;
    wire _1310;
    wire _336;
    wire _2872;
    wire _2874;
    wire _4591;
    wire _4601;
    wire _337;
    reg f_sweeping;
    wire _4613;
    wire _338;
    reg f_image_valid;
    wire _340;
    wire _2023;
    wire [7:0] _4637;
    wire [7:0] _341;
    reg [7:0] f_pout;
    wire _2797;
    wire [23:0] _343;
    wire [2:0] _2793;
    reg _2804;
    wire [7:0] _2868;
    wire [7:0] _4639;
    assign _1303 = _77[11:0];
    assign _1300 = _1293 < _1290;
    assign _1301 = _1275 & _1300;
    assign _1302 = _1301 ? _1290 : _1293;
    assign _1304 = _1302 < _1303;
    assign _1305 = _1304 ? _1303 : _1302;
    assign _1306 = _1286 ? _1302 : _1305;
    assign _1292 = 12'b000000000000;
    assign _1149 = 12'b111111111111;
    assign _1146 = _1144[11:0];
    assign _1143 = 13'b0000000000000;
    assign _1140 = 10'b0000000000;
    assign _1141 = { _1140,
                     _1137 };
    assign _1142 = _1133 - _1141;
    assign _1136 = 3'b000;
    always @* begin
        case (f_winner)
        0:
            _1116 <= _715;
        1:
            _1116 <= _891;
        2:
            _1116 <= _1029;
        default:
            _1116 <= _1115;
        endcase
    end
    assign _1 = _1116;
    always @(posedge _326) begin
        if (_324)
            _1137 <= _1136;
        else
            _1137 <= _1;
    end
    assign _1138 = { _1140,
                     _1137 };
    assign _1123 = 13'b1111111111111;
    assign _1122 = _1120[12:0];
    assign _1117 = 16'b0001111111111111;
    assign _1121 = _1117 < _1120;
    assign _1124 = _1121 ? _1123 : _1122;
    assign _2 = _1124;
    always @(posedge _326) begin
        if (_324)
            _1133 <= _1143;
        else
            _1133 <= _2;
    end
    assign _1139 = _1133 < _1138;
    assign _1144 = _1139 ? _1143 : _1142;
    assign _1130 = 13'b0111111111111;
    assign _1145 = _1130 < _1144;
    assign _1148 = _1145 ? _1149 : _1146;
    assign _1128 = 1'b0;
    assign _1125 = 16'b1111111111111111;
    assign _1126 = _1120 == _1125;
    assign _3 = _1126;
    always @(posedge _326) begin
        if (_324)
            _1129 <= _1128;
        else
            _1129 <= _3;
    end
    assign _1150 = _1129 ? _1149 : _1148;
    assign _4 = _1150;
    always @(posedge _326) begin
        if (_324)
            _1293 <= _1292;
        else
            _1293 <= _4;
    end
    assign _1153 = _1120[11:0];
    always @* begin
        case (f_winner)
        0:
            _1119 <= _396;
        1:
            _1119 <= _805;
        2:
            _1119 <= _943;
        default:
            _1119 <= _1118;
        endcase
    end
    always @* begin
        case (_1119)
        0:
            _1120 <= _399;
        1:
            _1120 <= _402;
        2:
            _1120 <= _405;
        default:
            _1120 <= _405;
        endcase
    end
    assign _1151 = 16'b0000111111111111;
    assign _1152 = _1151 < _1120;
    assign _1155 = _1152 ? _1149 : _1153;
    assign _5 = _1155;
    always @(posedge _326) begin
        if (_324)
            _1290 <= _1292;
        else
            _1290 <= _5;
    end
    assign _1294 = _1290 < _1293;
    assign _1295 = _1275 & _1294;
    assign _1296 = _1295 ? _1290 : _1293;
    assign _1287 = _77[23:12];
    assign _1297 = _1287 < _1296;
    assign _1298 = _1297 ? _1287 : _1296;
    assign _1285 = 8'b00000000;
    assign _1286 = _1270 == _1285;
    assign _1299 = _1286 ? _1296 : _1298;
    assign _1283 = 8'b11111111;
    assign _1282 = _1280[7:0];
    assign _1277 = 2'b10;
    assign _1276 = 2'b01;
    assign _1265 = _1261 == _1264;
    assign _1257 = _1253 & _1256;
    assign _1266 = _1257 & _1265;
    assign _6 = _1266;
    always @(posedge _326) begin
        if (_324)
            _1275 <= _1128;
        else
            _1275 <= _6;
    end
    assign _1278 = _1275 ? _1277 : _1276;
    assign _1272 = 7'b0000000;
    assign _1279 = { _1272,
                     _1278 };
    assign _1270 = _77[31:24];
    assign _1271 = { gnd,
                     _1270 };
    assign _1280 = _1271 + _1279;
    assign _1281 = _1280[8:8];
    assign _1284 = _1281 ? _1283 : _1282;
    assign _1307 = { _1284,
                     _1299,
                     _1306 };
    assign _8 = host_cov_wdata;
    assign _1308 = _1269 ? _1307 : _8;
    assign _1321 = _1269 | f_host_cov_we;
    assign _1319 = ~ f_sweeping;
    assign _1314 = ~ _1256;
    assign _1312 = ~ _1269;
    assign _1311 = _48 & _1310;
    assign _1313 = _1311 & _1312;
    assign _1315 = _1313 & _1314;
    assign f_host_cov_we = _1315 & _1319;
    assign _1323 = ~ f_host_cov_we;
    assign _1322 = ~ _1269;
    assign _1324 = _1322 & _1323;
    assign _12 = _1264;
    always @(posedge _326) begin
        if (_324)
            _1328 <= _1285;
        else
            _1328 <= _12;
    end
    assign _14 = host_cov_addr;
    assign _1325 = _1256 ? _1264 : _14;
    assign _1329 = _1269 ? _1328 : _1325;
    assign _17 = host_rec_wdata;
    assign _1336 = _1335 | f_sweeping;
    assign _1342 = _415[1:0];
    assign _1343 = { _1260,
                     _1342 };
    assign _1340 = f_sw_cnt[11:4];
    assign _22 = host_rec_waddr;
    assign _1341 = f_sweeping ? _1340 : _22;
    assign _1333 = 3'b100;
    assign _1334 = _415 < _1333;
    assign _1335 = f_in_fetch & _1334;
    assign _1344 = _1335 ? _1343 : _1341;
    assign _1490 = 3'b001;
    assign _1491 = _1489 ? _1490 : _1466;
    assign _1463 = 3'b010;
    assign _1465 = f_lane0_out ? _1333 : _1463;
    assign _1466 = _1459 ? _1465 : _1462;
    assign _1492 = _1444 ? _1491 : _1466;
    assign _1494 = _1349 ? _1136 : _1492;
    assign _1496 = _1347 ? _1136 : _1494;
    assign _24 = _1496;
    always @(posedge _326) begin
        if (_324)
            _1462 <= _1136;
        else
            _1462 <= _24;
    end
    assign _1650 = { _674,
                     _677,
                     _680,
                     _683,
                     gnd,
                     _1462 };
    assign _1643 = _1641 ? _1490 : _1618;
    assign _1617 = f_lane1_out ? _1333 : _1463;
    assign _1618 = _1611 ? _1617 : _1614;
    assign _1644 = _1596 ? _1643 : _1618;
    assign _1646 = _1501 ? _1136 : _1644;
    assign _1648 = _1499 ? _1136 : _1646;
    assign _25 = _1648;
    always @(posedge _326) begin
        if (_324)
            _1614 <= _1136;
        else
            _1614 <= _25;
    end
    assign _1649 = { _688,
                     _691,
                     _694,
                     _697,
                     gnd,
                     _1614 };
    assign _1651 = { _1649,
                     _1650 };
    assign _1742 = 8'b00000001;
    assign _1743 = _1737 + _1742;
    assign _1739 = _1737 == _1283;
    assign _1740 = ~ _1739;
    assign _1732 = ~ _1682;
    assign _1729 = _1711 == _1136;
    assign _1730 = ~ _1729;
    assign _1726 = _1351 | _674;
    assign _1723 = ~ _1684;
    assign _1724 = _1347 & _1723;
    assign _1725 = _1724 & _297;
    assign _1727 = _1725 & _1726;
    assign _1731 = _1727 & _1730;
    assign _1733 = _1731 & _1732;
    assign _1722 = _1718 & _1721;
    assign _1734 = _1722 | _1733;
    assign _1741 = _1734 & _1740;
    assign _1744 = _1741 ? _1743 : _1737;
    assign _1746 = _32 ? _1285 : _1744;
    assign _27 = _1746;
    always @(posedge _326) begin
        if (_324)
            _1737 <= _1285;
        else
            _1737 <= _27;
    end
    assign _1845 = _1839 + _1742;
    assign _1841 = _1839 == _1283;
    assign _1842 = ~ _1841;
    assign _1834 = ~ _1780;
    assign _1831 = _1809 == _1136;
    assign _1832 = ~ _1831;
    assign _1828 = _1503 | _688;
    assign _1825 = ~ _1782;
    assign _1826 = _1499 & _1825;
    assign _1827 = _1826 & _236;
    assign _1829 = _1827 & _1828;
    assign _1833 = _1829 & _1832;
    assign _1835 = _1833 & _1834;
    assign _1721 = _301 ? _1720 : _662;
    assign _1823 = _1820 & _1721;
    assign _1824 = _1822 | _1823;
    assign _1836 = _1824 | _1835;
    assign _1843 = _1836 & _1842;
    assign _1846 = _1843 ? _1845 : _1839;
    assign _1848 = _32 ? _1285 : _1846;
    assign _28 = _1848;
    always @(posedge _326) begin
        if (_324)
            _1839 <= _1285;
        else
            _1839 <= _28;
    end
    assign _1885 = _1879 + _1742;
    assign _1881 = _1879 == _1283;
    assign _1882 = ~ _1881;
    assign _1875 = _1872 & _662;
    assign _1876 = _1874 | _1875;
    assign _1883 = _1876 & _1882;
    assign _1886 = _1883 ? _1885 : _1879;
    assign _1888 = _32 ? _1285 : _1886;
    assign _29 = _1888;
    always @(posedge _326) begin
        if (_324)
            _1879 <= _1285;
        else
            _1879 <= _29;
    end
    assign _1900 = _1894 + _1742;
    assign _1896 = _1894 == _1283;
    assign _1897 = ~ _1896;
    assign _1898 = _1891 & _1897;
    assign _1901 = _1898 ? _1900 : _1894;
    assign _1903 = _32 ? _1285 : _1901;
    assign _30 = _1903;
    always @(posedge _326) begin
        if (_324)
            _1894 <= _1285;
        else
            _1894 <= _30;
    end
    assign _1916 = _1910 + _1742;
    assign _1912 = _1910 == _1283;
    assign _1913 = ~ _1912;
    assign _1914 = _1907 & _1913;
    assign _1917 = _1914 ? _1916 : _1910;
    assign _32 = host_drop_clear;
    assign _1919 = _32 ? _1285 : _1917;
    assign _33 = _1919;
    always @(posedge _326) begin
        if (_324)
            _1910 <= _1285;
        else
            _1910 <= _33;
    end
    assign _1920 = { _1910,
                     _1894,
                     _1879,
                     _1839,
                     _1737 };
    assign _1955 = 1'b1;
    assign _1933 = _1855 & _1932;
    assign _1951 = _1933 & _1950;
    assign _1956 = _1951 ? _1955 : _1954;
    assign _1958 = _50 ? _1128 : _1956;
    assign _35 = _1958;
    always @(posedge _326) begin
        if (_324)
            _1954 <= _1128;
        else
            _1954 <= _35;
    end
    assign _1964 = { _1962,
                     _1963 };
    assign _2014 = _2010 ? _2002 : _2013;
    assign _2016 = _50 ? _1136 : _2014;
    assign _40 = _2016;
    always @(posedge _326) begin
        if (_324)
            _2013 <= _1136;
        else
            _2013 <= _40;
    end
    assign _2009 = ~ _2008;
    assign _1999 = _1966 ? _1490 : _1463;
    assign _1995 = 3'b011;
    assign _1996 = _1979 ? _1995 : _1333;
    assign _2000 = _1974 ? _1999 : _1996;
    assign _1992 = 3'b101;
    assign _1991 = 3'b110;
    assign _1993 = _1986 ? _1992 : _1991;
    assign _2001 = _1983 ? _2000 : _1993;
    assign _1987 = _162 & _301;
    assign _1984 = _124 | _48;
    assign _1985 = _1984 | _46;
    assign _1986 = f_sweeping & _1985;
    assign _1988 = _1986 | _1987;
    assign _1980 = ~ f_image_valid;
    assign _1981 = _340 & _1980;
    assign _1962 = _1525 | _1503;
    assign _1977 = _43[1:1];
    assign _1978 = _1977 & _1962;
    assign _1963 = _1373 | _1351;
    assign _43 = host_lane_we;
    assign _1975 = _43[0:0];
    assign _1976 = _1975 & _1963;
    assign _1979 = _1976 | _1978;
    assign _1982 = _1979 | _1981;
    assign _44 = _1256;
    always @(posedge _326) begin
        if (_324)
            _1269 <= _1128;
        else
            _1269 <= _44;
    end
    assign _1971 = _1256 | _1269;
    assign _1970 = _48 & _1310;
    assign _1972 = _1970 & _1971;
    assign _1968 = ~ _1310;
    assign _46 = host_cov_re;
    assign _48 = host_cov_we;
    assign _1967 = _48 | _46;
    assign _1969 = _1967 & _1968;
    assign _1973 = _1969 | _1972;
    assign _1965 = ~ _1310;
    assign _1966 = _124 & _1965;
    assign _1974 = _1966 | _1973;
    assign _1983 = _1974 | _1982;
    assign _1989 = _1983 | _1988;
    assign _2002 = _1989 ? _2001 : _1136;
    assign _2004 = _2002 == _1136;
    assign _2005 = ~ _2004;
    assign _2010 = _2005 & _2009;
    assign _2018 = _2010 ? _1955 : _2008;
    assign _50 = host_err_clear;
    assign _2020 = _50 ? _1128 : _2018;
    assign _51 = _2020;
    always @(posedge _326) begin
        if (_324)
            _2008 <= _1128;
        else
            _2008 <= _51;
    end
    assign _53 = _1261;
    always @(posedge _326) begin
        if (_324)
            _1264 <= _1285;
        else
            _1264 <= _53;
    end
    assign _1261 = { _1260,
                     f_winner };
    assign _1905 = _1261 == _1264;
    assign _1906 = ~ _1905;
    assign _2021 = ~ _1256;
    assign _2022 = _1253 & _2021;
    assign _54 = _2022;
    always @(posedge _326) begin
        if (_324)
            _1256 <= _1128;
        else
            _1256 <= _54;
    end
    assign _56 = host_cover_en;
    assign _1253 = _1252 & _56;
    assign _1904 = _1253 & _1256;
    assign _1907 = _1904 & _1906;
    assign _2028 = _1907 ? _1955 : _2026;
    assign _2030 = _2023 ? _1128 : _2028;
    assign _57 = _2030;
    always @(posedge _326) begin
        if (_324)
            _2026 <= _1128;
        else
            _2026 <= _57;
    end
    assign _1891 = _91 & _1890;
    assign _2035 = _1891 ? _1955 : _2033;
    assign _2037 = _2023 ? _1128 : _2035;
    assign _59 = _2037;
    always @(posedge _326) begin
        if (_324)
            _2033 <= _1128;
        else
            _2033 <= _59;
    end
    assign _2041 = _302 & _1720;
    assign _1873 = ~ _1872;
    assign _1866 = _1851 & _1865;
    assign _1874 = _1866 & _1873;
    assign _1821 = ~ _1820;
    assign _1817 = _1749 & _1816;
    assign _1822 = _1817 & _1821;
    assign _2038 = _1822 | _1874;
    assign _61 = _2038;
    assign _2039 = f_rx_push & _662;
    assign _2040 = _2039 | _61;
    assign _2042 = _2040 | _2041;
    assign _2047 = _2042 ? _1955 : _2045;
    assign _2049 = _2023 ? _1128 : _2047;
    assign _62 = _2049;
    always @(posedge _326) begin
        if (_324)
            _2045 <= _1128;
        else
            _2045 <= _62;
    end
    assign _2053 = _756[61:61];
    assign _2054 = _1854 & _2053;
    assign _2059 = _2054 ? _1955 : _2057;
    assign _66 = host_irq_ack;
    assign _2061 = _66 ? _1128 : _2059;
    assign _2063 = _2023 ? _1128 : _2061;
    assign _67 = _2063;
    always @(posedge _326) begin
        if (_324)
            _2057 <= _1128;
        else
            _2057 <= _67;
    end
    assign _2092 = f_policy == _2091;
    assign _2094 = _2092 ? _1955 : _2052;
    assign _2090 = f_policy == _2715;
    assign _2096 = _2090 ? _1955 : _2094;
    assign _2097 = f_viol_now ? _2096 : _2052;
    assign _2098 = _1252 ? _2052 : _2097;
    assign _2065 = _348 == _1277;
    assign _2099 = _2065 ? _2098 : _2052;
    assign _2101 = _2023 ? _1128 : _2099;
    assign _68 = _2101;
    always @(posedge _326) begin
        if (_324)
            _2052 <= _1128;
        else
            _2052 <= _68;
    end
    assign _2116 = ~ _2115;
    assign _70 = host_tx_wm;
    assign _2109 = { gnd,
                     _70 };
    assign _2110 = _2109 < _303;
    assign _2111 = ~ _2110;
    assign _72 = host_tx_wm_en;
    assign _2112 = _72 & _2111;
    assign _2104 = 5'b00001;
    assign _2102 = 5'b00000;
    assign _74 = host_rx_wm;
    assign _2103 = _74 == _2102;
    assign _2105 = _2103 ? _2104 : _74;
    assign _2106 = { gnd,
                     _2105 };
    assign _2107 = _160 < _2106;
    assign _2108 = ~ _2107;
    assign _2113 = _2108 | _2112;
    assign _2117 = _2113 | _2116;
    assign _2118 = _2117 | _2052;
    assign _2119 = _2118 | _2057;
    assign _77 = ram_cov_rdata;
    assign _2122 = 32'b00000000000000000000000000000000;
    assign _2120 = ~ f_sweeping;
    assign _2121 = _1310 & _2120;
    assign _2123 = _2121 ? _77 : _2122;
    assign _2496 = 3'b111;
    assign _2497 = _2128 == _2496;
    assign _2498 = _2125 & _2497;
    assign _2495 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _326) begin
        if (_324)
            _2499 <= _2495;
        else
            if (_2498)
                _2499 <= _90;
    end
    assign _2491 = _2128 == _1991;
    assign _2492 = _2125 & _2491;
    always @(posedge _326) begin
        if (_324)
            _2493 <= _2495;
        else
            if (_2492)
                _2493 <= _90;
    end
    assign _2485 = _2128 == _1992;
    assign _2486 = _2125 & _2485;
    always @(posedge _326) begin
        if (_324)
            _2487 <= _2495;
        else
            if (_2486)
                _2487 <= _90;
    end
    assign _2479 = _2128 == _1333;
    assign _2480 = _2125 & _2479;
    always @(posedge _326) begin
        if (_324)
            _2481 <= _2495;
        else
            if (_2480)
                _2481 <= _90;
    end
    assign _2473 = _2128 == _1995;
    assign _2474 = _2125 & _2473;
    always @(posedge _326) begin
        if (_324)
            _2475 <= _2495;
        else
            if (_2474)
                _2475 <= _90;
    end
    assign _2467 = _2128 == _1463;
    assign _2468 = _2125 & _2467;
    always @(posedge _326) begin
        if (_324)
            _2469 <= _2495;
        else
            if (_2468)
                _2469 <= _90;
    end
    assign _2461 = _2128 == _1490;
    assign _2462 = _2125 & _2461;
    always @(posedge _326) begin
        if (_324)
            _2463 <= _2495;
        else
            if (_2462)
                _2463 <= _90;
    end
    assign _2130 = _2128 + _1490;
    assign _2131 = _2125 ? _2130 : _2128;
    assign _80 = _2131;
    always @(posedge _326) begin
        if (_324)
            _2128 <= _1136;
        else
            _2128 <= _80;
    end
    assign _2455 = _2128 == _1136;
    assign _2456 = _2125 & _2455;
    assign _2422 = _2313 - _2418;
    assign _2139 = 29'b11111111111111111111111111111;
    assign _2138 = 29'b00000000000000000000000000000;
    assign _2141 = 29'b00000000000000000000000000001;
    assign _2142 = ts_hi_m1 + _2141;
    assign _2135 = ts_reg[2:0];
    assign _2137 = _2135 == _2496;
    assign _2143 = _2137 ? _2142 : ts_hi_m1;
    assign _81 = _2143;
    always @(posedge _326) begin
        if (_324)
            ts_hi_m1 <= _2139;
        else
            ts_hi_m1 <= _81;
    end
    assign _2420 = ts_reg[31:3];
    assign _2161 = _2148 + _1490;
    assign _2157 = _2148 == _2496;
    assign _2158 = ~ _2157;
    assign _2155 = _749[0:0];
    assign _2159 = _2155 & _2158;
    assign _2162 = _2159 ? _2161 : _2148;
    assign _2152 = _749[0:0];
    assign _2153 = ~ _2152;
    assign _2150 = _384[0:0];
    assign _2149 = f_chg_now[0:0];
    assign _2151 = _2149 & _2150;
    assign _2154 = _2151 & _2153;
    assign _2164 = _2154 ? _1490 : _2162;
    assign _2145 = _348 == _1276;
    assign _2165 = _2145 ? _2164 : _2148;
    assign _82 = _2165;
    always @(posedge _326) begin
        if (_324)
            _2148 <= _1136;
        else
            _2148 <= _82;
    end
    assign _2411 = _749[0:0];
    assign _2413 = _2411 ? _2148 : _1136;
    assign _2182 = _2169 + _1490;
    assign _2178 = _2169 == _2496;
    assign _2179 = ~ _2178;
    assign _2176 = _749[1:1];
    assign _2180 = _2176 & _2179;
    assign _2183 = _2180 ? _2182 : _2169;
    assign _2173 = _749[1:1];
    assign _2174 = ~ _2173;
    assign _2171 = _384[1:1];
    assign _2170 = f_chg_now[1:1];
    assign _2172 = _2170 & _2171;
    assign _2175 = _2172 & _2174;
    assign _2185 = _2175 ? _1490 : _2183;
    assign _2166 = _348 == _1276;
    assign _2186 = _2166 ? _2185 : _2169;
    assign _83 = _2186;
    always @(posedge _326) begin
        if (_324)
            _2169 <= _1136;
        else
            _2169 <= _83;
    end
    assign _2408 = _749[1:1];
    assign _2410 = _2408 ? _2169 : _1136;
    assign _2414 = _2370 ? _2413 : _2410;
    assign _2203 = _2190 + _1490;
    assign _2199 = _2190 == _2496;
    assign _2200 = ~ _2199;
    assign _2197 = _749[2:2];
    assign _2201 = _2197 & _2200;
    assign _2204 = _2201 ? _2203 : _2190;
    assign _2194 = _749[2:2];
    assign _2195 = ~ _2194;
    assign _2192 = _384[2:2];
    assign _2191 = f_chg_now[2:2];
    assign _2193 = _2191 & _2192;
    assign _2196 = _2193 & _2195;
    assign _2206 = _2196 ? _1490 : _2204;
    assign _2187 = _348 == _1276;
    assign _2207 = _2187 ? _2206 : _2190;
    assign _84 = _2207;
    always @(posedge _326) begin
        if (_324)
            _2190 <= _1136;
        else
            _2190 <= _84;
    end
    assign _2404 = _749[2:2];
    assign _2406 = _2404 ? _2190 : _1136;
    assign _2224 = _2211 + _1490;
    assign _2220 = _2211 == _2496;
    assign _2221 = ~ _2220;
    assign _2218 = _749[3:3];
    assign _2222 = _2218 & _2221;
    assign _2225 = _2222 ? _2224 : _2211;
    assign _2215 = _749[3:3];
    assign _2216 = ~ _2215;
    assign _2213 = _384[3:3];
    assign _2212 = f_chg_now[3:3];
    assign _2214 = _2212 & _2213;
    assign _2217 = _2214 & _2216;
    assign _2227 = _2217 ? _1490 : _2225;
    assign _2208 = _348 == _1276;
    assign _2228 = _2208 ? _2227 : _2211;
    assign _85 = _2228;
    always @(posedge _326) begin
        if (_324)
            _2211 <= _1136;
        else
            _2211 <= _85;
    end
    assign _2401 = _749[3:3];
    assign _2403 = _2401 ? _2211 : _1136;
    assign _2407 = _2373 ? _2406 : _2403;
    assign _2415 = _2372 ? _2414 : _2407;
    assign _2245 = _2232 + _1490;
    assign _2241 = _2232 == _2496;
    assign _2242 = ~ _2241;
    assign _2239 = _749[4:4];
    assign _2243 = _2239 & _2242;
    assign _2246 = _2243 ? _2245 : _2232;
    assign _2236 = _749[4:4];
    assign _2237 = ~ _2236;
    assign _2234 = _384[4:4];
    assign _2233 = f_chg_now[4:4];
    assign _2235 = _2233 & _2234;
    assign _2238 = _2235 & _2237;
    assign _2248 = _2238 ? _1490 : _2246;
    assign _2229 = _348 == _1276;
    assign _2249 = _2229 ? _2248 : _2232;
    assign _86 = _2249;
    always @(posedge _326) begin
        if (_324)
            _2232 <= _1136;
        else
            _2232 <= _86;
    end
    assign _2396 = _749[4:4];
    assign _2398 = _2396 ? _2232 : _1136;
    assign _2266 = _2253 + _1490;
    assign _2262 = _2253 == _2496;
    assign _2263 = ~ _2262;
    assign _2260 = _749[5:5];
    assign _2264 = _2260 & _2263;
    assign _2267 = _2264 ? _2266 : _2253;
    assign _2257 = _749[5:5];
    assign _2258 = ~ _2257;
    assign _2255 = _384[5:5];
    assign _2254 = f_chg_now[5:5];
    assign _2256 = _2254 & _2255;
    assign _2259 = _2256 & _2258;
    assign _2269 = _2259 ? _1490 : _2267;
    assign _2250 = _348 == _1276;
    assign _2270 = _2250 ? _2269 : _2253;
    assign _87 = _2270;
    always @(posedge _326) begin
        if (_324)
            _2253 <= _1136;
        else
            _2253 <= _87;
    end
    assign _2393 = _749[5:5];
    assign _2395 = _2393 ? _2253 : _1136;
    assign _2399 = _2377 ? _2398 : _2395;
    assign _2287 = _2274 + _1490;
    assign _2283 = _2274 == _2496;
    assign _2284 = ~ _2283;
    assign _2281 = _749[6:6];
    assign _2285 = _2281 & _2284;
    assign _2288 = _2285 ? _2287 : _2274;
    assign _2278 = _749[6:6];
    assign _2279 = ~ _2278;
    assign _2276 = _384[6:6];
    assign _2275 = f_chg_now[6:6];
    assign _2277 = _2275 & _2276;
    assign _2280 = _2277 & _2279;
    assign _2290 = _2280 ? _1490 : _2288;
    assign _2271 = _348 == _1276;
    assign _2291 = _2271 ? _2290 : _2274;
    assign _88 = _2291;
    always @(posedge _326) begin
        if (_324)
            _2274 <= _1136;
        else
            _2274 <= _88;
    end
    assign _2389 = _749[6:6];
    assign _2391 = _2389 ? _2274 : _1136;
    assign _2308 = _2295 + _1490;
    assign _2304 = _2295 == _2496;
    assign _2305 = ~ _2304;
    assign _2302 = _749[7:7];
    assign _2306 = _2302 & _2305;
    assign _2309 = _2306 ? _2308 : _2295;
    assign _2299 = _749[7:7];
    assign _2300 = ~ _2299;
    assign _2297 = _384[7:7];
    assign _2296 = f_chg_now[7:7];
    assign _2298 = _2296 & _2297;
    assign _2301 = _2298 & _2300;
    assign _2311 = _2301 ? _1490 : _2309;
    assign _2292 = _348 == _1276;
    assign _2312 = _2292 ? _2311 : _2295;
    assign _89 = _2312;
    always @(posedge _326) begin
        if (_324)
            _2295 <= _1136;
        else
            _2295 <= _89;
    end
    assign _2386 = _749[7:7];
    assign _2388 = _2386 ? _2295 : _1136;
    assign _2392 = _2380 ? _2391 : _2388;
    assign _2400 = _2379 ? _2399 : _2392;
    assign _2416 = _2376 ? _2415 : _2400;
    assign _2381 = _779[7:7];
    assign _2380 = _779[6:6];
    assign _2382 = _2380 | _2381;
    assign _2378 = _779[5:5];
    assign _2377 = _779[4:4];
    assign _2379 = _2377 | _2378;
    assign _2383 = _2379 | _2382;
    assign _2374 = _779[3:3];
    assign _2373 = _779[2:2];
    assign _2375 = _2373 | _2374;
    assign _2371 = _779[1:1];
    assign _2370 = _779[0:0];
    assign _2372 = _2370 | _2371;
    assign _2376 = _2372 | _2375;
    assign _2384 = _2376 | _2383;
    assign _2417 = _2384 ? _2416 : _1136;
    assign _2359 = f_watch[0:0];
    assign _2358 = _384[0:0];
    assign _2360 = _2358 & _2359;
    assign _2362 = _2360 ? _604 : _1136;
    assign _2354 = f_watch[1:1];
    assign _2353 = _384[1:1];
    assign _2355 = _2353 & _2354;
    assign _2357 = _2355 ? _583 : _1136;
    assign _2363 = _2357 < _2362;
    assign _2364 = _2363 ? _2362 : _2357;
    assign _2347 = f_watch[2:2];
    assign _2346 = _384[2:2];
    assign _2348 = _2346 & _2347;
    assign _2350 = _2348 ? _560 : _1136;
    assign _2342 = f_watch[3:3];
    assign _2341 = _384[3:3];
    assign _2343 = _2341 & _2342;
    assign _2345 = _2343 ? _539 : _1136;
    assign _2351 = _2345 < _2350;
    assign _2352 = _2351 ? _2350 : _2345;
    assign _2365 = _2352 < _2364;
    assign _2366 = _2365 ? _2364 : _2352;
    assign _2333 = f_watch[4:4];
    assign _2332 = _384[4:4];
    assign _2334 = _2332 & _2333;
    assign _2336 = _2334 ? _514 : _1136;
    assign _2328 = f_watch[5:5];
    assign _2327 = _384[5:5];
    assign _2329 = _2327 & _2328;
    assign _2331 = _2329 ? _493 : _1136;
    assign _2337 = _2331 < _2336;
    assign _2338 = _2337 ? _2336 : _2331;
    assign _2321 = f_watch[6:6];
    assign _2320 = _384[6:6];
    assign _2322 = _2320 & _2321;
    assign _2324 = _2322 ? _470 : _1136;
    assign _2316 = f_watch[7:7];
    assign _2315 = _384[7:7];
    assign _2317 = _2315 & _2316;
    assign _2319 = _2317 ? _449 : _1136;
    assign _2325 = _2319 < _2324;
    assign _2326 = _2325 ? _2324 : _2319;
    assign _2339 = _2326 < _2338;
    assign _2340 = _2339 ? _2338 : _2326;
    assign _2367 = _2340 < _2366;
    assign _2368 = _2367 ? _2366 : _2340;
    assign _2369 = f_unexp_now ? _2368 : _1136;
    assign _2418 = f_amb_now ? _2417 : _2369;
    assign _2313 = ts_reg[2:0];
    assign _2419 = _2313 < _2418;
    assign _2421 = _2419 ? ts_hi_m1 : _2420;
    assign _2423 = { _2421,
                     _2422 };
    assign _2427 = { _2423,
                     _1260,
                     _2426,
                     _371 };
    always @(posedge _326) begin
        if (_324)
            _2430 <= _2495;
        else
            _2430 <= _2427;
    end
    assign _90 = _2430;
    always @(posedge _326) begin
        if (_324)
            _2457 <= _2495;
        else
            if (_2456)
                _2457 <= _90;
    end
    assign _2450 = _2448 + _1490;
    assign _2114 = 4'b0000;
    assign _2439 = 4'b0001;
    assign _2440 = _92 + _2439;
    assign _2438 = _92 - _2439;
    assign _2441 = _2125 ? _2440 : _2438;
    assign _1889 = 4'b1000;
    assign _1890 = _92 == _1889;
    assign _2124 = ~ _1890;
    always @(posedge _326) begin
        if (_324)
            _2433 <= _1128;
        else
            _2433 <= f_viol_now;
    end
    assign _91 = _2433;
    assign _2125 = _91 & _2124;
    assign _2436 = _2125 ^ _2435;
    assign _2442 = _2436 ? _2441 : _92;
    always @(posedge _326) begin
        if (_324)
            _2445 <= _2114;
        else
            _2445 <= _2442;
    end
    assign _92 = _2445;
    assign _2115 = _92 == _2114;
    assign _2434 = ~ _2115;
    assign _94 = host_vlog_pop;
    assign _2435 = _94 & _2434;
    assign _2451 = _2435 ? _2450 : _2448;
    assign _95 = _2451;
    always @(posedge _326) begin
        if (_324)
            _2448 <= _1136;
        else
            _2448 <= _95;
    end
    always @* begin
        case (_2448)
        0:
            _2500 <= _2457;
        1:
            _2500 <= _2463;
        2:
            _2500 <= _2469;
        3:
            _2500 <= _2475;
        4:
            _2500 <= _2481;
        5:
            _2500 <= _2487;
        6:
            _2500 <= _2493;
        default:
            _2500 <= _2499;
        endcase
    end
    assign _2707 = 5'b11111;
    assign _2708 = _2507 == _2707;
    assign _2709 = _2504 & _2708;
    always @(posedge _326) begin
        if (_324)
            _2710 <= _1285;
        else
            if (_2709)
                _2710 <= _172;
    end
    assign _2701 = 5'b11110;
    assign _2702 = _2507 == _2701;
    assign _2703 = _2504 & _2702;
    always @(posedge _326) begin
        if (_324)
            _2704 <= _1285;
        else
            if (_2703)
                _2704 <= _172;
    end
    assign _2695 = 5'b11101;
    assign _2696 = _2507 == _2695;
    assign _2697 = _2504 & _2696;
    always @(posedge _326) begin
        if (_324)
            _2698 <= _1285;
        else
            if (_2697)
                _2698 <= _172;
    end
    assign _2689 = 5'b11100;
    assign _2690 = _2507 == _2689;
    assign _2691 = _2504 & _2690;
    always @(posedge _326) begin
        if (_324)
            _2692 <= _1285;
        else
            if (_2691)
                _2692 <= _172;
    end
    assign _2683 = 5'b11011;
    assign _2684 = _2507 == _2683;
    assign _2685 = _2504 & _2684;
    always @(posedge _326) begin
        if (_324)
            _2686 <= _1285;
        else
            if (_2685)
                _2686 <= _172;
    end
    assign _2677 = 5'b11010;
    assign _2678 = _2507 == _2677;
    assign _2679 = _2504 & _2678;
    always @(posedge _326) begin
        if (_324)
            _2680 <= _1285;
        else
            if (_2679)
                _2680 <= _172;
    end
    assign _2671 = 5'b11001;
    assign _2672 = _2507 == _2671;
    assign _2673 = _2504 & _2672;
    always @(posedge _326) begin
        if (_324)
            _2674 <= _1285;
        else
            if (_2673)
                _2674 <= _172;
    end
    assign _2665 = 5'b11000;
    assign _2666 = _2507 == _2665;
    assign _2667 = _2504 & _2666;
    always @(posedge _326) begin
        if (_324)
            _2668 <= _1285;
        else
            if (_2667)
                _2668 <= _172;
    end
    assign _2659 = 5'b10111;
    assign _2660 = _2507 == _2659;
    assign _2661 = _2504 & _2660;
    always @(posedge _326) begin
        if (_324)
            _2662 <= _1285;
        else
            if (_2661)
                _2662 <= _172;
    end
    assign _2653 = 5'b10110;
    assign _2654 = _2507 == _2653;
    assign _2655 = _2504 & _2654;
    always @(posedge _326) begin
        if (_324)
            _2656 <= _1285;
        else
            if (_2655)
                _2656 <= _172;
    end
    assign _2647 = 5'b10101;
    assign _2648 = _2507 == _2647;
    assign _2649 = _2504 & _2648;
    always @(posedge _326) begin
        if (_324)
            _2650 <= _1285;
        else
            if (_2649)
                _2650 <= _172;
    end
    assign _2641 = 5'b10100;
    assign _2642 = _2507 == _2641;
    assign _2643 = _2504 & _2642;
    always @(posedge _326) begin
        if (_324)
            _2644 <= _1285;
        else
            if (_2643)
                _2644 <= _172;
    end
    assign _2635 = 5'b10011;
    assign _2636 = _2507 == _2635;
    assign _2637 = _2504 & _2636;
    always @(posedge _326) begin
        if (_324)
            _2638 <= _1285;
        else
            if (_2637)
                _2638 <= _172;
    end
    assign _2629 = 5'b10010;
    assign _2630 = _2507 == _2629;
    assign _2631 = _2504 & _2630;
    always @(posedge _326) begin
        if (_324)
            _2632 <= _1285;
        else
            if (_2631)
                _2632 <= _172;
    end
    assign _2623 = 5'b10001;
    assign _2624 = _2507 == _2623;
    assign _2625 = _2504 & _2624;
    always @(posedge _326) begin
        if (_324)
            _2626 <= _1285;
        else
            if (_2625)
                _2626 <= _172;
    end
    assign _2617 = 5'b10000;
    assign _2618 = _2507 == _2617;
    assign _2619 = _2504 & _2618;
    always @(posedge _326) begin
        if (_324)
            _2620 <= _1285;
        else
            if (_2619)
                _2620 <= _172;
    end
    assign _2611 = 5'b01111;
    assign _2612 = _2507 == _2611;
    assign _2613 = _2504 & _2612;
    always @(posedge _326) begin
        if (_324)
            _2614 <= _1285;
        else
            if (_2613)
                _2614 <= _172;
    end
    assign _2605 = 5'b01110;
    assign _2606 = _2507 == _2605;
    assign _2607 = _2504 & _2606;
    always @(posedge _326) begin
        if (_324)
            _2608 <= _1285;
        else
            if (_2607)
                _2608 <= _172;
    end
    assign _2599 = 5'b01101;
    assign _2600 = _2507 == _2599;
    assign _2601 = _2504 & _2600;
    always @(posedge _326) begin
        if (_324)
            _2602 <= _1285;
        else
            if (_2601)
                _2602 <= _172;
    end
    assign _2593 = 5'b01100;
    assign _2594 = _2507 == _2593;
    assign _2595 = _2504 & _2594;
    always @(posedge _326) begin
        if (_324)
            _2596 <= _1285;
        else
            if (_2595)
                _2596 <= _172;
    end
    assign _2587 = 5'b01011;
    assign _2588 = _2507 == _2587;
    assign _2589 = _2504 & _2588;
    always @(posedge _326) begin
        if (_324)
            _2590 <= _1285;
        else
            if (_2589)
                _2590 <= _172;
    end
    assign _2581 = 5'b01010;
    assign _2582 = _2507 == _2581;
    assign _2583 = _2504 & _2582;
    always @(posedge _326) begin
        if (_324)
            _2584 <= _1285;
        else
            if (_2583)
                _2584 <= _172;
    end
    assign _2575 = 5'b01001;
    assign _2576 = _2507 == _2575;
    assign _2577 = _2504 & _2576;
    always @(posedge _326) begin
        if (_324)
            _2578 <= _1285;
        else
            if (_2577)
                _2578 <= _172;
    end
    assign _2569 = 5'b01000;
    assign _2570 = _2507 == _2569;
    assign _2571 = _2504 & _2570;
    always @(posedge _326) begin
        if (_324)
            _2572 <= _1285;
        else
            if (_2571)
                _2572 <= _172;
    end
    assign _2563 = 5'b00111;
    assign _2564 = _2507 == _2563;
    assign _2565 = _2504 & _2564;
    always @(posedge _326) begin
        if (_324)
            _2566 <= _1285;
        else
            if (_2565)
                _2566 <= _172;
    end
    assign _2557 = 5'b00110;
    assign _2558 = _2507 == _2557;
    assign _2559 = _2504 & _2558;
    always @(posedge _326) begin
        if (_324)
            _2560 <= _1285;
        else
            if (_2559)
                _2560 <= _172;
    end
    assign _2551 = 5'b00101;
    assign _2552 = _2507 == _2551;
    assign _2553 = _2504 & _2552;
    always @(posedge _326) begin
        if (_324)
            _2554 <= _1285;
        else
            if (_2553)
                _2554 <= _172;
    end
    assign _2545 = 5'b00100;
    assign _2546 = _2507 == _2545;
    assign _2547 = _2504 & _2546;
    always @(posedge _326) begin
        if (_324)
            _2548 <= _1285;
        else
            if (_2547)
                _2548 <= _172;
    end
    assign _2539 = 5'b00011;
    assign _2540 = _2507 == _2539;
    assign _2541 = _2504 & _2540;
    always @(posedge _326) begin
        if (_324)
            _2542 <= _1285;
        else
            if (_2541)
                _2542 <= _172;
    end
    assign _2533 = 5'b00010;
    assign _2534 = _2507 == _2533;
    assign _2535 = _2504 & _2534;
    always @(posedge _326) begin
        if (_324)
            _2536 <= _1285;
        else
            if (_2535)
                _2536 <= _172;
    end
    assign _2528 = _2507 == _2104;
    assign _2529 = _2504 & _2528;
    always @(posedge _326) begin
        if (_324)
            _2530 <= _1285;
        else
            if (_2529)
                _2530 <= _172;
    end
    assign _2509 = _2507 + _2104;
    assign _2510 = _2504 ? _2509 : _2507;
    assign _98 = _2510;
    always @(posedge _326) begin
        if (_324)
            _2507 <= _2102;
        else
            _2507 <= _98;
    end
    assign _2522 = _2507 == _2102;
    assign _2523 = _2504 & _2522;
    always @(posedge _326) begin
        if (_324)
            _2524 <= _1285;
        else
            if (_2523)
                _2524 <= _172;
    end
    assign _2517 = _2515 + _2104;
    assign _2518 = _2512 ? _2517 : _2515;
    assign _99 = _2518;
    always @(posedge _326) begin
        if (_324)
            _2515 <= _2102;
        else
            _2515 <= _99;
    end
    always @* begin
        case (_2515)
        0:
            _2711 <= _2524;
        1:
            _2711 <= _2530;
        2:
            _2711 <= _2536;
        3:
            _2711 <= _2542;
        4:
            _2711 <= _2548;
        5:
            _2711 <= _2554;
        6:
            _2711 <= _2560;
        7:
            _2711 <= _2566;
        8:
            _2711 <= _2572;
        9:
            _2711 <= _2578;
        10:
            _2711 <= _2584;
        11:
            _2711 <= _2590;
        12:
            _2711 <= _2596;
        13:
            _2711 <= _2602;
        14:
            _2711 <= _2608;
        15:
            _2711 <= _2614;
        16:
            _2711 <= _2620;
        17:
            _2711 <= _2626;
        18:
            _2711 <= _2632;
        19:
            _2711 <= _2638;
        20:
            _2711 <= _2644;
        21:
            _2711 <= _2650;
        22:
            _2711 <= _2656;
        23:
            _2711 <= _2662;
        24:
            _2711 <= _2668;
        25:
            _2711 <= _2674;
        26:
            _2711 <= _2680;
        27:
            _2711 <= _2686;
        28:
            _2711 <= _2692;
        29:
            _2711 <= _2698;
        30:
            _2711 <= _2704;
        default:
            _2711 <= _2710;
        endcase
    end
    assign _2712 = 32'b00000000000000000000000000000001;
    assign _2713 = ts_reg + _2712;
    assign _103 = _2713;
    always @(posedge _326) begin
        if (_324)
            ts_reg <= _2122;
        else
            ts_reg <= _103;
    end
    assign _2715 = 2'b00;
    assign _2424 = { _2079,
                     f_unexp_now };
    assign _2426 = f_amb_now ? _2715 : _2424;
    always @(posedge _326) begin
        if (_324)
            _2716 <= _2715;
        else
            _2716 <= _2426;
    end
    always @(posedge _326) begin
        if (_324)
            _2719 <= _1128;
        else
            _2719 <= f_viol_now;
    end
    always @(posedge _326) begin
        if (_324)
            _2722 <= _2715;
        else
            _2722 <= f_winner;
    end
    always @(posedge _326) begin
        if (_324)
            _2725 <= _1128;
        else
            _2725 <= _1252;
    end
    assign _2726 = _756[60:60];
    assign _2727 = f_in_eval & _2726;
    assign _2728 = ~ _1310;
    assign _2869 = _116 & _2868;
    assign _2870 = ~ _2869;
    assign _2750 = _756[23:16];
    assign _2748 = _773[86:79];
    assign _2747 = _767[86:79];
    assign _2746 = _761[86:79];
    assign _2745 = _364[86:79];
    always @* begin
        case (f_winner)
        0:
            _2749 <= _2745;
        1:
            _2749 <= _2746;
        2:
            _2749 <= _2747;
        default:
            _2749 <= _2748;
        endcase
    end
    assign _2751 = _1854 ? _2750 : _2749;
    assign _2752 = _2751 & _2742;
    assign _2743 = ~ _2742;
    assign _2744 = f_poe & _2743;
    assign _2753 = _2744 | _2752;
    assign _2787 = _2753 | _2786;
    assign _2788 = _2732 ? _2787 : f_poe;
    assign _2790 = _333 ? _1285 : _2788;
    assign _2792 = _2023 ? _1285 : _2790;
    assign _113 = _2792;
    always @(posedge _326) begin
        if (_324)
            f_poe <= _1285;
        else
            f_poe <= _113;
    end
    assign _2871 = f_poe & _2870;
    assign _116 = host_open_drain;
    assign _4638 = ~ _116;
    assign _2866 = f_lane1_out & _2860;
    assign _2865 = ~ f_lane1_out;
    assign _2863 = ~ f_lane0_out;
    assign _2864 = _2863 & _2860;
    assign _2862 = f_lane0_out & _2860;
    assign _2861 = ~ f_lane0_out;
    assign _2860 = f_pout[0:0];
    assign _2859 = _343[2:0];
    always @* begin
        case (_2859)
        0:
            _2867 <= _2860;
        1:
            _2867 <= f_lane0_out;
        2:
            _2867 <= _2861;
        3:
            _2867 <= _2862;
        4:
            _2867 <= _2864;
        5:
            _2867 <= f_lane1_out;
        6:
            _2867 <= _2865;
        default:
            _2867 <= _2866;
        endcase
    end
    assign _2857 = f_lane1_out & _2851;
    assign _2856 = ~ f_lane1_out;
    assign _2854 = ~ f_lane0_out;
    assign _2855 = _2854 & _2851;
    assign _2853 = f_lane0_out & _2851;
    assign _2852 = ~ f_lane0_out;
    assign _2851 = f_pout[1:1];
    assign _2850 = _343[5:3];
    always @* begin
        case (_2850)
        0:
            _2858 <= _2851;
        1:
            _2858 <= f_lane0_out;
        2:
            _2858 <= _2852;
        3:
            _2858 <= _2853;
        4:
            _2858 <= _2855;
        5:
            _2858 <= f_lane1_out;
        6:
            _2858 <= _2856;
        default:
            _2858 <= _2857;
        endcase
    end
    assign _2848 = f_lane1_out & _2842;
    assign _2847 = ~ f_lane1_out;
    assign _2845 = ~ f_lane0_out;
    assign _2846 = _2845 & _2842;
    assign _2844 = f_lane0_out & _2842;
    assign _2843 = ~ f_lane0_out;
    assign _2842 = f_pout[2:2];
    assign _2841 = _343[8:6];
    always @* begin
        case (_2841)
        0:
            _2849 <= _2842;
        1:
            _2849 <= f_lane0_out;
        2:
            _2849 <= _2843;
        3:
            _2849 <= _2844;
        4:
            _2849 <= _2846;
        5:
            _2849 <= f_lane1_out;
        6:
            _2849 <= _2847;
        default:
            _2849 <= _2848;
        endcase
    end
    assign _2839 = f_lane1_out & _2833;
    assign _2838 = ~ f_lane1_out;
    assign _2836 = ~ f_lane0_out;
    assign _2837 = _2836 & _2833;
    assign _2835 = f_lane0_out & _2833;
    assign _2834 = ~ f_lane0_out;
    assign _2833 = f_pout[3:3];
    assign _2832 = _343[11:9];
    always @* begin
        case (_2832)
        0:
            _2840 <= _2833;
        1:
            _2840 <= f_lane0_out;
        2:
            _2840 <= _2834;
        3:
            _2840 <= _2835;
        4:
            _2840 <= _2837;
        5:
            _2840 <= f_lane1_out;
        6:
            _2840 <= _2838;
        default:
            _2840 <= _2839;
        endcase
    end
    assign _2830 = f_lane1_out & _2824;
    assign _2829 = ~ f_lane1_out;
    assign _2827 = ~ f_lane0_out;
    assign _2828 = _2827 & _2824;
    assign _2826 = f_lane0_out & _2824;
    assign _2825 = ~ f_lane0_out;
    assign _2824 = f_pout[4:4];
    assign _2823 = _343[14:12];
    always @* begin
        case (_2823)
        0:
            _2831 <= _2824;
        1:
            _2831 <= f_lane0_out;
        2:
            _2831 <= _2825;
        3:
            _2831 <= _2826;
        4:
            _2831 <= _2828;
        5:
            _2831 <= f_lane1_out;
        6:
            _2831 <= _2829;
        default:
            _2831 <= _2830;
        endcase
    end
    assign _2821 = f_lane1_out & _2815;
    assign _2820 = ~ f_lane1_out;
    assign _2818 = ~ f_lane0_out;
    assign _2819 = _2818 & _2815;
    assign _2817 = f_lane0_out & _2815;
    assign _2816 = ~ f_lane0_out;
    assign _2815 = f_pout[5:5];
    assign _2814 = _343[17:15];
    always @* begin
        case (_2814)
        0:
            _2822 <= _2815;
        1:
            _2822 <= f_lane0_out;
        2:
            _2822 <= _2816;
        3:
            _2822 <= _2817;
        4:
            _2822 <= _2819;
        5:
            _2822 <= f_lane1_out;
        6:
            _2822 <= _2820;
        default:
            _2822 <= _2821;
        endcase
    end
    assign _2812 = f_lane1_out & _2806;
    assign _2811 = ~ f_lane1_out;
    assign _2809 = ~ f_lane0_out;
    assign _2810 = _2809 & _2806;
    assign _2808 = f_lane0_out & _2806;
    assign _2807 = ~ f_lane0_out;
    assign _2806 = f_pout[6:6];
    assign _2805 = _343[20:18];
    always @* begin
        case (_2805)
        0:
            _2813 <= _2806;
        1:
            _2813 <= f_lane0_out;
        2:
            _2813 <= _2807;
        3:
            _2813 <= _2808;
        4:
            _2813 <= _2810;
        5:
            _2813 <= f_lane1_out;
        6:
            _2813 <= _2811;
        default:
            _2813 <= _2812;
        endcase
    end
    assign _2803 = f_lane1_out & _2797;
    assign _2802 = ~ f_lane1_out;
    assign _2800 = ~ f_lane0_out;
    assign _2801 = _2800 & _2797;
    assign _2799 = f_lane0_out & _2797;
    assign _2798 = ~ f_lane0_out;
    assign _4630 = { _4628,
                     _4627 };
    assign _4627 = _653[0:0];
    assign _4628 = { _4627,
                     _4627 };
    assign _4629 = { _4628,
                     _4628 };
    assign _4631 = { _4629,
                     _4630 };
    assign _4632 = { _4631,
                     _4627 };
    assign _4633 = _4632 & _2786;
    assign _2784 = _2780 & _2778;
    assign _2783 = _2780 & _2776;
    assign _2782 = _2780 & _2773;
    assign _2780 = ~ _2767;
    assign _2781 = _2780 & _2770;
    assign _2778 = _2775 & _2772;
    assign _2779 = _2767 & _2778;
    assign _2775 = ~ _2768;
    assign _2776 = _2775 & _2769;
    assign _2777 = _2767 & _2776;
    assign _2772 = ~ _2769;
    assign _2773 = _2768 & _2772;
    assign _2774 = _2767 & _2773;
    assign _2769 = _2766[0:0];
    assign _2768 = _2766[1:1];
    assign _2770 = _2768 & _2769;
    assign _2767 = _2766[2:2];
    assign _2771 = _2767 & _2770;
    assign _2785 = { _2771,
                     _2774,
                     _2777,
                     _2779,
                     _2781,
                     _2782,
                     _2783,
                     _2784 };
    assign _2754 = ~ _1854;
    assign _2760 = _2754 & _2759;
    assign _2786 = _2760 ? _2785 : _1285;
    assign _4625 = ~ _2786;
    assign _4621 = _756[15:8];
    assign _4619 = _773[78:71];
    assign _4618 = _767[78:71];
    assign _4617 = _761[78:71];
    assign _4616 = _364[78:71];
    always @* begin
        case (f_winner)
        0:
            _4620 <= _4616;
        1:
            _4620 <= _4617;
        2:
            _4620 <= _4618;
        default:
            _4620 <= _4619;
        endcase
    end
    assign _4622 = _1854 ? _4621 : _4620;
    assign _4623 = _4622 & _2742;
    assign _2741 = _756[7:0];
    assign _2739 = _773[70:63];
    assign _2738 = _767[70:63];
    assign _2737 = _761[70:63];
    assign _2736 = _364[70:63];
    always @* begin
        case (f_winner)
        0:
            _2740 <= _2736;
        1:
            _2740 <= _2737;
        2:
            _2740 <= _2738;
        default:
            _2740 <= _2739;
        endcase
    end
    assign _2742 = _1854 ? _2741 : _2740;
    assign _4614 = ~ _2742;
    assign _4615 = f_pout & _4614;
    assign _4624 = _4615 | _4623;
    assign _4626 = _4624 & _4625;
    assign _4634 = _4626 | _4633;
    assign _2730 = _704 == _2715;
    assign _2731 = _2730 | _706;
    assign _2732 = _1855 & _2731;
    assign _4635 = _2732 ? _4634 : f_pout;
    assign _118 = host_crc_expect;
    assign _4607 = 32'b11111111111111111111111111111111;
    assign _2983 = 32'b11101101101110001000001100100000;
    assign _2981 = _2975[31:1];
    assign _2982 = { _1128,
                     _2981 };
    assign _2984 = _2982 ^ _2983;
    assign _2978 = _2975[31:1];
    assign _2979 = { _1128,
                     _2978 };
    assign _2971 = _2965[31:1];
    assign _2972 = { _1128,
                     _2971 };
    assign _2974 = _2972 ^ _2983;
    assign _2968 = _2965[31:1];
    assign _2969 = { _1128,
                     _2968 };
    assign _2961 = _2955[31:1];
    assign _2962 = { _1128,
                     _2961 };
    assign _2964 = _2962 ^ _2983;
    assign _2958 = _2955[31:1];
    assign _2959 = { _1128,
                     _2958 };
    assign _2951 = _2945[31:1];
    assign _2952 = { _1128,
                     _2951 };
    assign _2954 = _2952 ^ _2983;
    assign _2948 = _2945[31:1];
    assign _2949 = { _1128,
                     _2948 };
    assign _2941 = _2935[31:1];
    assign _2942 = { _1128,
                     _2941 };
    assign _2944 = _2942 ^ _2983;
    assign _2938 = _2935[31:1];
    assign _2939 = { _1128,
                     _2938 };
    assign _2931 = _2925[31:1];
    assign _2932 = { _1128,
                     _2931 };
    assign _2934 = _2932 ^ _2983;
    assign _2928 = _2925[31:1];
    assign _2929 = { _1128,
                     _2928 };
    assign _2921 = _2915[31:1];
    assign _2922 = { _1128,
                     _2921 };
    assign _2924 = _2922 ^ _2983;
    assign _2918 = _2915[31:1];
    assign _2919 = { _1128,
                     _2918 };
    assign _2911 = _2905[31:1];
    assign _2912 = { _1128,
                     _2911 };
    assign _2914 = _2912 ^ _2983;
    assign _2908 = _2905[31:1];
    assign _2909 = { _1128,
                     _2908 };
    assign _2902 = _318[127:120];
    assign _2901 = _318[119:112];
    assign _2900 = _318[111:104];
    assign _2899 = _318[103:96];
    assign _2898 = _318[95:88];
    assign _2897 = _318[87:80];
    assign _2896 = _318[79:72];
    assign _2895 = _318[71:64];
    assign _2894 = _318[63:56];
    assign _2893 = _318[55:48];
    assign _2892 = _318[47:40];
    assign _2891 = _318[39:32];
    assign _2890 = _318[31:24];
    assign _2889 = _318[23:16];
    assign _2888 = _318[15:8];
    assign _2887 = _318[7:0];
    assign _2884 = 13'b0000000000001;
    assign _2885 = f_sw_cnt - _2884;
    assign _2886 = _2885[3:0];
    always @* begin
        case (_2886)
        0:
            _2903 <= _2887;
        1:
            _2903 <= _2888;
        2:
            _2903 <= _2889;
        3:
            _2903 <= _2890;
        4:
            _2903 <= _2891;
        5:
            _2903 <= _2892;
        6:
            _2903 <= _2893;
        7:
            _2903 <= _2894;
        8:
            _2903 <= _2895;
        9:
            _2903 <= _2896;
        10:
            _2903 <= _2897;
        11:
            _2903 <= _2898;
        12:
            _2903 <= _2899;
        13:
            _2903 <= _2900;
        14:
            _2903 <= _2901;
        default:
            _2903 <= _2902;
        endcase
    end
    assign _2883 = 24'b000000000000000000000000;
    assign _2904 = { _2883,
                     _2903 };
    assign _2881 = f_sw_cnt == _1143;
    assign _2882 = ~ _2881;
    assign _2986 = _2882 ? _2985 : _2879;
    assign _2879 = _2874 ? _4607 : _2877;
    assign _2987 = f_sweeping ? _2986 : _2879;
    assign _119 = _2987;
    always @(posedge _326) begin
        if (_324)
            _2877 <= _4607;
        else
            _2877 <= _119;
    end
    assign _2905 = _2877 ^ _2904;
    assign _2906 = _2905[0:0];
    assign _2915 = _2906 ? _2914 : _2909;
    assign _2916 = _2915[0:0];
    assign _2925 = _2916 ? _2924 : _2919;
    assign _2926 = _2925[0:0];
    assign _2935 = _2926 ? _2934 : _2929;
    assign _2936 = _2935[0:0];
    assign _2945 = _2936 ? _2944 : _2939;
    assign _2946 = _2945[0:0];
    assign _2955 = _2946 ? _2954 : _2949;
    assign _2956 = _2955[0:0];
    assign _2965 = _2956 ? _2964 : _2959;
    assign _2966 = _2965[0:0];
    assign _2975 = _2966 ? _2974 : _2969;
    assign _2976 = _2975[0:0];
    assign _2985 = _2976 ? _2984 : _2979;
    assign _4608 = _2985 ^ _4607;
    assign f_sw_match = _4608 == _118;
    assign _4610 = f_sw_last ? f_sw_match : _4606;
    assign _4612 = _4594 ? _1128 : _4610;
    assign _1331 = ~ f_sweeping;
    assign _1330 = _124 & _1310;
    assign f_store_we = _1330 & _1331;
    assign _4602 = f_store_we | _122;
    assign _4604 = _4602 ? _1128 : f_image_valid;
    assign _4606 = _2874 ? _1128 : _4604;
    assign _4595 = 13'b1000000000000;
    assign _2991 = f_sw_cnt + _2884;
    assign _2989 = _2874 ? _1143 : f_sw_cnt;
    assign _2992 = f_sweeping ? _2991 : _2989;
    assign _120 = _2992;
    always @(posedge _326) begin
        if (_324)
            f_sw_cnt <= _1143;
        else
            f_sw_cnt <= _120;
    end
    assign f_sw_last = f_sw_cnt == _4595;
    assign _4598 = f_sw_last ? _1128 : _4591;
    assign _122 = host_crc_expect_we;
    assign _124 = host_rec_we;
    assign _4592 = _340 | _124;
    assign _4593 = _4592 | _122;
    assign _4594 = f_sweeping & _4593;
    assign _4600 = _4594 ? _1128 : _4598;
    assign _2873 = ~ f_sweeping;
    assign _4584 = _1854 ? _1277 : _348;
    assign _4580 = _3008 ? _1276 : _348;
    assign _2091 = 2'b11;
    assign _4571 = f_policy == _2091;
    assign _4573 = _4571 ? _2715 : _348;
    assign _4570 = f_policy == _1277;
    assign _4575 = _4570 ? _1276 : _4573;
    assign _4569 = f_policy == _2715;
    assign _4577 = _4569 ? _2715 : _4575;
    assign _4578 = f_viol_now ? _4577 : _348;
    assign _1247 = f_chgmask3 & f_multi_eff;
    assign _1249 = _1247 == _1285;
    assign _1240 = _1200 == _1125;
    assign _1235 = 16'b0000000000000000;
    assign _1236 = _1200 == _1235;
    assign _1237 = _1236 & _1217;
    assign _1234 = _1176 == _1196;
    assign _1238 = _1234 | _1237;
    assign _1241 = _1175 ? _1240 : _1238;
    assign _1231 = _665[3:0];
    assign _1233 = _1231 == _2114;
    assign _1242 = _1233 | _1241;
    assign _1229 = _1200 == _1125;
    assign _1225 = _1200 == _1235;
    assign _1226 = _1225 & _1217;
    assign _1223 = _1176 == _1196;
    assign _1227 = _1223 | _1226;
    assign _1230 = _1175 ? _1229 : _1227;
    assign _1221 = _1187 == _1125;
    always @(posedge _326) begin
        if (_324)
            _1115 <= _1136;
        else
            _1115 <= _1112;
    end
    assign _1216 = { _1143,
                     _1115 };
    assign _1217 = _1173 < _1216;
    assign _1214 = _1187 == _1235;
    assign _1218 = _1214 & _1217;
    assign _1212 = _1176 == _1184;
    assign _1219 = _1212 | _1218;
    assign _1222 = _1175 ? _1221 : _1219;
    assign _1211 = _773[104:103];
    always @* begin
        case (_1211)
        0:
            _1243 <= vdd;
        1:
            _1243 <= _1222;
        2:
            _1243 <= _1230;
        default:
            _1243 <= _1242;
        endcase
    end
    assign _1210 = ~ _706;
    assign _1244 = _1210 | _1243;
    assign _1207 = _773[62:62];
    assign _1205 = _773[61:58];
    always @* begin
        case (_1205)
        0:
            _1206 <= vdd;
        1:
            _1206 <= _650;
        2:
            _1206 <= _654;
        3:
            _1206 <= _658;
        4:
            _1206 <= _660;
        5:
            _1206 <= _662;
        6:
            _1206 <= _666;
        7:
            _1206 <= _669;
        8:
            _1206 <= _674;
        9:
            _1206 <= _677;
        10:
            _1206 <= _680;
        11:
            _1206 <= _683;
        12:
            _1206 <= _688;
        13:
            _1206 <= _691;
        14:
            _1206 <= _694;
        default:
            _1206 <= _697;
        endcase
    end
    assign _1208 = _1206 ^ _1207;
    assign _1200 = _773[57:42];
    assign _1202 = _1200 == _1125;
    assign _1195 = 17'b00000000000000000;
    assign _1191 = _1073[57:42];
    assign _1192 = { gnd,
                     _1191 };
    assign _1193 = _1192 + _1180;
    always @(posedge _326) begin
        if (_324)
            _1196 <= _1195;
        else
            _1196 <= _1193;
    end
    assign _1197 = _1196 < _1176;
    assign _1198 = ~ _1197;
    assign _1187 = _773[41:26];
    assign _1189 = _1187 == _1235;
    assign _1104 = _1074[0:0];
    assign _1106 = _1104 ? _612 : _1136;
    assign _1101 = _1074[1:1];
    assign _1103 = _1101 ? _591 : _1136;
    assign _1107 = _1103 < _1106;
    assign _1108 = _1107 ? _1106 : _1103;
    assign _1096 = _1074[2:2];
    assign _1098 = _1096 ? _568 : _1136;
    assign _1093 = _1074[3:3];
    assign _1095 = _1093 ? _547 : _1136;
    assign _1099 = _1095 < _1098;
    assign _1100 = _1099 ? _1098 : _1095;
    assign _1109 = _1100 < _1108;
    assign _1110 = _1109 ? _1108 : _1100;
    assign _1086 = _1074[4:4];
    assign _1088 = _1086 ? _522 : _1136;
    assign _1083 = _1074[5:5];
    assign _1085 = _1083 ? _501 : _1136;
    assign _1089 = _1085 < _1088;
    assign _1090 = _1089 ? _1088 : _1085;
    assign _1078 = _1074[6:6];
    assign _1080 = _1078 ? _478 : _1136;
    assign _1074 = _1073[23:16];
    assign _1075 = _1074[7:7];
    assign _1077 = _1075 ? _457 : _1136;
    assign _1081 = _1077 < _1080;
    assign _1082 = _1081 ? _1080 : _1077;
    assign _1091 = _1082 < _1090;
    assign _1092 = _1091 ? _1090 : _1082;
    assign _1111 = _1092 < _1110;
    assign _1112 = _1111 ? _1110 : _1092;
    assign _1179 = 14'b00000000000000;
    assign _1180 = { _1179,
                     _1112 };
    assign _1073 = _432[511:400];
    assign _1177 = _1073[41:26];
    assign _1178 = { gnd,
                     _1177 };
    assign _1181 = _1178 + _1180;
    always @(posedge _326) begin
        if (_324)
            _1184 <= _1195;
        else
            _1184 <= _1181;
    end
    assign _1176 = { gnd,
                     _1173 };
    assign _1185 = _1176 < _1184;
    assign _1186 = ~ _1185;
    assign _1190 = _1186 | _1189;
    assign _1199 = _1190 & _1198;
    assign _1118 = _773[25:24];
    always @* begin
        case (_1118)
        0:
            _1173 <= _399;
        1:
            _1173 <= _402;
        2:
            _1173 <= _405;
        default:
            _1173 <= _405;
        endcase
    end
    assign _1175 = _1173 == _1125;
    assign _1203 = _1175 ? _1202 : _1199;
    assign _1167 = f_changed_all & f_chgmask3;
    assign _1169 = _1167 == _1285;
    assign _1170 = ~ _1169;
    assign _1166 = f_chgmask3 == _1285;
    assign _1171 = _1166 | _1170;
    assign _1160 = _773[7:0];
    assign _1158 = _773[15:8];
    assign _1159 = _371 ^ _1158;
    assign _1161 = _1159 & _1160;
    assign _1163 = _1161 == _1285;
    assign _1164 = f_valid3 & _1163;
    assign _1172 = _1164 & _1171;
    assign _1204 = _1172 & _1203;
    assign _1209 = _1204 & _1208;
    assign _1245 = _1209 & _1244;
    assign _1246 = f_in_eval & _1245;
    assign _1250 = _1246 & _1249;
    assign f_fire3 = _1250 & _788;
    assign _752 = f_chgmask0 & f_multi_eff;
    assign _754 = _752 == _1285;
    assign _740 = _640 == _1125;
    assign _736 = _640 == _1235;
    assign _737 = _736 & _717;
    assign _734 = _410 == _636;
    assign _738 = _734 | _737;
    assign _741 = _408 ? _740 : _738;
    assign _731 = _665[3:0];
    assign _733 = _731 == _2114;
    assign _742 = _733 | _741;
    assign _729 = _640 == _1125;
    assign _725 = _640 == _1235;
    assign _726 = _725 & _717;
    assign _723 = _410 == _636;
    assign _727 = _723 | _726;
    assign _730 = _408 ? _729 : _727;
    assign _721 = _627 == _1125;
    always @(posedge _326) begin
        if (_324)
            _715 <= _1136;
        else
            _715 <= _619;
    end
    assign _716 = { _1143,
                    _715 };
    assign _717 = _406 < _716;
    assign _711 = _627 == _1235;
    assign _718 = _711 & _717;
    assign _709 = _410 == _624;
    assign _719 = _709 | _718;
    assign _722 = _408 ? _721 : _719;
    assign _708 = _364[104:103];
    always @* begin
        case (_708)
        0:
            _743 <= vdd;
        1:
            _743 <= _722;
        2:
            _743 <= _730;
        default:
            _743 <= _742;
        endcase
    end
    assign _707 = ~ _706;
    assign _744 = _707 | _743;
    assign _699 = _364[62:62];
    assign _645 = _364[61:58];
    always @* begin
        case (_645)
        0:
            _698 <= vdd;
        1:
            _698 <= _650;
        2:
            _698 <= _654;
        3:
            _698 <= _658;
        4:
            _698 <= _660;
        5:
            _698 <= _662;
        6:
            _698 <= _666;
        7:
            _698 <= _669;
        8:
            _698 <= _674;
        9:
            _698 <= _677;
        10:
            _698 <= _680;
        11:
            _698 <= _683;
        12:
            _698 <= _688;
        13:
            _698 <= _691;
        14:
            _698 <= _694;
        default:
            _698 <= _697;
        endcase
    end
    assign _700 = _698 ^ _699;
    assign _640 = _364[57:42];
    assign _642 = _640 == _1125;
    assign _631 = _433[57:42];
    assign _632 = { gnd,
                    _631 };
    assign _633 = _632 + _620;
    always @(posedge _326) begin
        if (_324)
            _636 <= _1195;
        else
            _636 <= _633;
    end
    assign _637 = _636 < _410;
    assign _638 = ~ _637;
    assign _627 = _364[41:26];
    assign _629 = _627 == _1235;
    assign _593 = _437[0:0];
    assign _613 = _593 ? _612 : _1136;
    assign _572 = _437[1:1];
    assign _592 = _572 ? _591 : _1136;
    assign _614 = _592 < _613;
    assign _615 = _614 ? _613 : _592;
    assign _549 = _437[2:2];
    assign _569 = _549 ? _568 : _1136;
    assign _528 = _437[3:3];
    assign _548 = _528 ? _547 : _1136;
    assign _570 = _548 < _569;
    assign _571 = _570 ? _569 : _548;
    assign _616 = _571 < _615;
    assign _617 = _616 ? _615 : _571;
    assign _503 = _437[4:4];
    assign _523 = _503 ? _522 : _1136;
    assign _482 = _437[5:5];
    assign _502 = _482 ? _501 : _1136;
    assign _524 = _502 < _523;
    assign _525 = _524 ? _523 : _502;
    assign _459 = _437[6:6];
    assign _479 = _459 ? _478 : _1136;
    assign _437 = _433[23:16];
    assign _438 = _437[7:7];
    assign _458 = _438 ? _457 : _1136;
    assign _480 = _458 < _479;
    assign _481 = _480 ? _479 : _458;
    assign _526 = _481 < _525;
    assign _527 = _526 ? _525 : _481;
    assign _618 = _527 < _617;
    assign _619 = _618 ? _617 : _527;
    assign _620 = { _1179,
                    _619 };
    assign _433 = _432[175:64];
    assign _434 = _433[41:26];
    assign _435 = { gnd,
                    _434 };
    assign _621 = _435 + _620;
    always @(posedge _326) begin
        if (_324)
            _624 <= _1195;
        else
            _624 <= _621;
    end
    assign _410 = { gnd,
                    _406 };
    assign _625 = _410 < _624;
    assign _626 = ~ _625;
    assign _630 = _626 | _629;
    assign _639 = _630 & _638;
    assign _396 = _364[25:24];
    always @* begin
        case (_396)
        0:
            _406 <= _399;
        1:
            _406 <= _402;
        2:
            _406 <= _405;
        default:
            _406 <= _405;
        endcase
    end
    assign _408 = _406 == _1125;
    assign _643 = _408 ? _642 : _639;
    assign _390 = f_changed_all & f_chgmask0;
    assign _392 = _390 == _1285;
    assign _393 = ~ _392;
    assign _381 = f_chgmask0 == _1285;
    assign _394 = _381 | _393;
    assign _374 = _364[7:0];
    assign _372 = _364[15:8];
    assign _373 = _371 ^ _372;
    assign _375 = _373 & _374;
    assign _377 = _375 == _1285;
    assign _352 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    assign _4554 = _415 + _1490;
    assign _1259 = 6'b000000;
    assign _126 = host_start_loc;
    assign _3009 = _3008 ? _3006 : _1260;
    assign _128 = host_recover_loc;
    assign _2996 = _2023 ? _128 : _2995;
    assign _129 = _2996;
    always @(posedge _326) begin
        if (_324)
            _2995 <= _1259;
        else
            _2995 <= _129;
    end
    assign _2999 = f_policy == _1277;
    assign _3000 = _2999 ? _2995 : _1260;
    assign _3001 = f_viol_now ? _3000 : _1260;
    assign _3010 = _1252 ? _3009 : _3001;
    assign _2997 = _348 == _1277;
    assign _3011 = _2997 ? _3010 : _1260;
    assign _3012 = _2023 ? _126 : _3011;
    assign _130 = _3012;
    always @(posedge _326) begin
        if (_324)
            _1260 <= _1259;
        else
            _1260 <= _130;
    end
    assign _3005 = _773[110:105];
    assign _3004 = _767[110:105];
    assign _3003 = _761[110:105];
    assign _3002 = _364[110:105];
    always @* begin
        case (f_winner)
        0:
            _3006 <= _3002;
        1:
            _3006 <= _3003;
        2:
            _3006 <= _3004;
        default:
            _3006 <= _3005;
        endcase
    end
    assign _3007 = _3006 == _1260;
    assign _3008 = ~ _3007;
    assign _4550 = _3008 ? _1136 : _415;
    assign _4545 = f_policy == _1277;
    assign _4547 = _4545 ? _1136 : _415;
    assign _2082 = f_changed_all & f_watch;
    assign _2084 = _2082 == _1285;
    assign _2085 = ~ _2084;
    assign _2080 = ~ _1252;
    assign _2081 = f_in_eval & _2080;
    assign f_unexp_now = _2081 & _2085;
    assign _3016 = ~ f_amb_now;
    assign _3017 = _2079 & _3016;
    assign _3019 = _3017 ? _1955 : _3015;
    assign _3020 = _1252 ? _3015 : _3019;
    assign _3015 = _1855 ? _1128 : _2077;
    assign _3013 = _348 == _1277;
    assign _3021 = _3013 ? _3020 : _3015;
    assign _131 = _3021;
    always @(posedge _326) begin
        if (_324)
            _2077 <= _1128;
        else
            _2077 <= _131;
    end
    assign _2078 = ~ _2077;
    assign _4536 = 16'b0000000000000001;
    assign _4537 = _399 + _4536;
    assign _4533 = _399 == _1125;
    assign _4534 = ~ _4533;
    assign _4535 = _4494 & _4534;
    assign _4538 = _4535 ? _4537 : _399;
    assign _4478 = _756[26:24];
    assign _4476 = _773[93:91];
    assign _4475 = _767[93:91];
    assign _4474 = _761[93:91];
    assign _4473 = _364[93:91];
    assign _1061 = f_chgmask2 & f_multi_eff;
    assign _1063 = _1061 == _1285;
    assign _1054 = _1011 == _1125;
    assign _1050 = _1011 == _1235;
    assign _1051 = _1050 & _1031;
    assign _1048 = _947 == _1007;
    assign _1052 = _1048 | _1051;
    assign _1055 = _946 ? _1054 : _1052;
    assign _1045 = _665[3:0];
    assign _1047 = _1045 == _2114;
    assign _1056 = _1047 | _1055;
    assign _1043 = _1011 == _1125;
    assign _1039 = _1011 == _1235;
    assign _1040 = _1039 & _1031;
    assign _1037 = _947 == _1007;
    assign _1041 = _1037 | _1040;
    assign _1044 = _946 ? _1043 : _1041;
    assign _1035 = _998 == _1125;
    always @(posedge _326) begin
        if (_324)
            _1029 <= _1136;
        else
            _1029 <= _990;
    end
    assign _1030 = { _1143,
                     _1029 };
    assign _1031 = _944 < _1030;
    assign _1025 = _998 == _1235;
    assign _1032 = _1025 & _1031;
    assign _1023 = _947 == _995;
    assign _1033 = _1023 | _1032;
    assign _1036 = _946 ? _1035 : _1033;
    assign _1022 = _767[104:103];
    always @* begin
        case (_1022)
        0:
            _1057 <= vdd;
        1:
            _1057 <= _1036;
        2:
            _1057 <= _1044;
        default:
            _1057 <= _1056;
        endcase
    end
    assign _1021 = ~ _706;
    assign _1058 = _1021 | _1057;
    assign _1018 = _767[62:62];
    assign _1016 = _767[61:58];
    always @* begin
        case (_1016)
        0:
            _1017 <= vdd;
        1:
            _1017 <= _650;
        2:
            _1017 <= _654;
        3:
            _1017 <= _658;
        4:
            _1017 <= _660;
        5:
            _1017 <= _662;
        6:
            _1017 <= _666;
        7:
            _1017 <= _669;
        8:
            _1017 <= _674;
        9:
            _1017 <= _677;
        10:
            _1017 <= _680;
        11:
            _1017 <= _683;
        12:
            _1017 <= _688;
        13:
            _1017 <= _691;
        14:
            _1017 <= _694;
        default:
            _1017 <= _697;
        endcase
    end
    assign _1019 = _1017 ^ _1018;
    assign _1011 = _767[57:42];
    assign _1013 = _1011 == _1125;
    assign _1002 = _948[57:42];
    assign _1003 = { gnd,
                     _1002 };
    assign _1004 = _1003 + _991;
    always @(posedge _326) begin
        if (_324)
            _1007 <= _1195;
        else
            _1007 <= _1004;
    end
    assign _1008 = _1007 < _947;
    assign _1009 = ~ _1008;
    assign _998 = _767[41:26];
    assign _1000 = _998 == _1235;
    assign _982 = _952[0:0];
    assign _984 = _982 ? _612 : _1136;
    assign _979 = _952[1:1];
    assign _981 = _979 ? _591 : _1136;
    assign _985 = _981 < _984;
    assign _986 = _985 ? _984 : _981;
    assign _974 = _952[2:2];
    assign _976 = _974 ? _568 : _1136;
    assign _971 = _952[3:3];
    assign _973 = _971 ? _547 : _1136;
    assign _977 = _973 < _976;
    assign _978 = _977 ? _976 : _973;
    assign _987 = _978 < _986;
    assign _988 = _987 ? _986 : _978;
    assign _964 = _952[4:4];
    assign _966 = _964 ? _522 : _1136;
    assign _961 = _952[5:5];
    assign _963 = _961 ? _501 : _1136;
    assign _967 = _963 < _966;
    assign _968 = _967 ? _966 : _963;
    assign _956 = _952[6:6];
    assign _958 = _956 ? _478 : _1136;
    assign _952 = _948[23:16];
    assign _953 = _952[7:7];
    assign _955 = _953 ? _457 : _1136;
    assign _959 = _955 < _958;
    assign _960 = _959 ? _958 : _955;
    assign _969 = _960 < _968;
    assign _970 = _969 ? _968 : _960;
    assign _989 = _970 < _988;
    assign _990 = _989 ? _988 : _970;
    assign _991 = { _1179,
                    _990 };
    assign _948 = _432[399:288];
    assign _949 = _948[41:26];
    assign _950 = { gnd,
                    _949 };
    assign _992 = _950 + _991;
    always @(posedge _326) begin
        if (_324)
            _995 <= _1195;
        else
            _995 <= _992;
    end
    assign _947 = { gnd,
                    _944 };
    assign _996 = _947 < _995;
    assign _997 = ~ _996;
    assign _1001 = _997 | _1000;
    assign _1010 = _1001 & _1009;
    assign _943 = _767[25:24];
    always @* begin
        case (_943)
        0:
            _944 <= _399;
        1:
            _944 <= _402;
        2:
            _944 <= _405;
        default:
            _944 <= _405;
        endcase
    end
    assign _946 = _944 == _1125;
    assign _1014 = _946 ? _1013 : _1010;
    assign _937 = f_changed_all & f_chgmask2;
    assign _939 = _937 == _1285;
    assign _940 = ~ _939;
    assign _936 = f_chgmask2 == _1285;
    assign _941 = _936 | _940;
    assign _930 = _767[7:0];
    assign _928 = _767[15:8];
    assign _929 = _371 ^ _928;
    assign _931 = _929 & _930;
    assign _933 = _931 == _1285;
    assign _934 = f_valid2 & _933;
    assign _942 = _934 & _941;
    assign _1015 = _942 & _1014;
    assign _1020 = _1015 & _1019;
    assign _1059 = _1020 & _1058;
    assign _1060 = f_in_eval & _1059;
    assign _1064 = _1060 & _1063;
    assign f_fire2 = _1064 & _788;
    assign _1068 = f_fire2 ? _1277 : _2091;
    assign f_policy = _756[59:58];
    assign _787 = f_policy == _1276;
    assign f_chgmask3 = _773[23:16];
    assign f_valid3 = _773[111:111];
    assign _777 = f_valid3 ? f_chgmask3 : _1285;
    assign f_chgmask2 = _767[23:16];
    assign f_valid2 = _767[111:111];
    assign _771 = f_valid2 ? f_chgmask2 : _1285;
    assign _765 = f_valid1 ? f_chgmask1 : _1285;
    assign f_chgmask0 = _364[23:16];
    assign _759 = f_valid0 ? f_chgmask0 : _1285;
    assign f_watch = _756[57:50];
    assign _760 = f_watch | _759;
    assign _766 = _760 | _765;
    assign _772 = _766 | _771;
    assign f_relevant = _772 | _777;
    assign _779 = f_multi_eff & f_relevant;
    assign _781 = _779 == _1285;
    assign _782 = ~ _781;
    assign f_amb_now = f_in_eval & _782;
    assign _784 = ~ f_amb_now;
    assign _788 = _784 | _787;
    assign _750 = _384 & f_chg_now;
    assign _3026 = _384 & f_chg_now;
    assign _3027 = _749 | _3026;
    assign _3023 = _348 == _1277;
    assign _3025 = _3023 ? _1285 : _749;
    assign _3022 = _348 == _1276;
    assign _3028 = _3022 ? _3027 : _3025;
    assign _3030 = _2023 ? _1285 : _3028;
    assign _132 = _3030;
    always @(posedge _326) begin
        if (_324)
            _749 <= _1285;
        else
            _749 <= _132;
    end
    assign f_multi_eff = _749 | _750;
    assign _923 = f_chgmask1 & f_multi_eff;
    assign _925 = _923 == _1285;
    assign _916 = _873 == _1125;
    assign _912 = _873 == _1235;
    assign _913 = _912 & _893;
    assign _910 = _809 == _869;
    assign _914 = _910 | _913;
    assign _917 = _808 ? _916 : _914;
    assign _907 = _665[3:0];
    assign _909 = _907 == _2114;
    assign _918 = _909 | _917;
    assign _905 = _873 == _1125;
    assign _901 = _873 == _1235;
    assign _902 = _901 & _893;
    assign _899 = _809 == _869;
    assign _903 = _899 | _902;
    assign _906 = _808 ? _905 : _903;
    assign _897 = _860 == _1125;
    always @(posedge _326) begin
        if (_324)
            _891 <= _1136;
        else
            _891 <= _852;
    end
    assign _892 = { _1143,
                    _891 };
    assign _893 = _806 < _892;
    assign _887 = _860 == _1235;
    assign _894 = _887 & _893;
    assign _885 = _809 == _857;
    assign _895 = _885 | _894;
    assign _898 = _808 ? _897 : _895;
    assign _884 = _761[104:103];
    always @* begin
        case (_884)
        0:
            _919 <= vdd;
        1:
            _919 <= _898;
        2:
            _919 <= _906;
        default:
            _919 <= _918;
        endcase
    end
    assign _134 = host_role;
    assign _3031 = _2023 ? _134 : _704;
    assign _135 = _3031;
    always @(posedge _326) begin
        if (_324)
            _704 <= _2715;
        else
            _704 <= _135;
    end
    assign _706 = _704 == _1277;
    assign _883 = ~ _706;
    assign _920 = _883 | _919;
    assign _880 = _761[62:62];
    assign _3035 = _1641 ? _1955 : _3033;
    assign _3033 = _1611 ? _1955 : _697;
    assign _3036 = _1596 ? _3035 : _3033;
    assign _3038 = _1501 ? _1128 : _3036;
    assign _3040 = _1499 ? _1128 : _3038;
    assign _136 = _3040;
    always @(posedge _326) begin
        if (_324)
            _697 <= _1128;
        else
            _697 <= _136;
    end
    assign _3047 = _3046 ^ _141;
    assign _3048 = _3047 & _139;
    assign _3050 = _3048 == _1235;
    assign _3041 = ~ _204;
    assign _3051 = _3041 & _3050;
    assign _3053 = _3051 ? _1955 : _694;
    assign _3054 = _1750 ? _3053 : _694;
    assign _3055 = _1641 ? _694 : _3054;
    assign _3056 = _1596 ? _3055 : _694;
    assign _3058 = _1501 ? _1128 : _3056;
    assign _3060 = _1499 ? _1128 : _3058;
    assign _137 = _3060;
    always @(posedge _326) begin
        if (_324)
            _694 <= _1128;
        else
            _694 <= _137;
    end
    assign _139 = host_lane1_sync_mask;
    assign _141 = host_lane1_sync;
    assign _3098 = g_crc[31:16];
    assign _3099 = _3098 ^ _141;
    assign _3100 = _3099 & _139;
    assign _3102 = _3100 == _1235;
    assign _3073 = _1632 == _3072;
    assign _3074 = ~ _3073;
    assign _3076 = _3067 ? _3075 : g_crc_bad;
    assign _3077 = _1750 ? _3076 : g_crc_bad;
    assign _3078 = _1641 ? g_crc_bad : _3077;
    assign _3079 = _1596 ? _3078 : g_crc_bad;
    assign _3081 = _1501 ? _1128 : _3079;
    assign _142 = _3081;
    always @(posedge _326) begin
        if (_324)
            g_crc_bad <= _1128;
        else
            g_crc_bad <= _142;
    end
    assign _3075 = g_crc_bad | _3074;
    assign _3092 = ~ _3075;
    assign _3090 = 6'b000001;
    assign _3091 = g_left == _3090;
    assign _3093 = _3091 ? _3092 : _691;
    assign _3094 = _3067 ? _3093 : _691;
    assign _3095 = _1750 ? _3094 : _691;
    assign _3096 = _1641 ? _691 : _3095;
    assign _3097 = _1596 ? _3096 : _691;
    assign _3085 = ~ _1499;
    assign _3083 = ~ _1501;
    assign _3082 = _1780 & _204;
    assign _3084 = _3082 & _3083;
    assign _3086 = _3084 & _3085;
    assign _143 = _3086;
    always @(posedge _326) begin
        if (_324)
            g_resid_chk <= _1128;
        else
            g_resid_chk <= _143;
    end
    assign _3103 = g_resid_chk ? _3102 : _3097;
    assign _3105 = _1501 ? _1128 : _3103;
    assign _3107 = _1499 ? _1128 : _3105;
    assign _144 = _3107;
    always @(posedge _326) begin
        if (_324)
            _691 <= _1128;
        else
            _691 <= _144;
    end
    assign _3111 = _1489 ? _1955 : _3109;
    assign _3109 = _1459 ? _1955 : _683;
    assign _3112 = _1444 ? _3111 : _3109;
    assign _3114 = _1349 ? _1128 : _3112;
    assign _3116 = _1347 ? _1128 : _3114;
    assign _145 = _3116;
    always @(posedge _326) begin
        if (_324)
            _683 <= _1128;
        else
            _683 <= _145;
    end
    assign _3123 = _3122 ^ _150;
    assign _3124 = _3123 & _148;
    assign _3126 = _3124 == _1235;
    assign _3117 = ~ _265;
    assign _3127 = _3117 & _3126;
    assign _3129 = _3127 ? _1955 : _680;
    assign _3130 = _1652 ? _3129 : _680;
    assign _3131 = _1489 ? _680 : _3130;
    assign _3132 = _1444 ? _3131 : _680;
    assign _3134 = _1349 ? _1128 : _3132;
    assign _3136 = _1347 ? _1128 : _3134;
    assign _146 = _3136;
    always @(posedge _326) begin
        if (_324)
            _680 <= _1128;
        else
            _680 <= _146;
    end
    assign _148 = host_lane0_sync_mask;
    assign _150 = host_lane0_sync;
    assign _3174 = g_crc_0[31:16];
    assign _3175 = _3174 ^ _150;
    assign _3176 = _3175 & _148;
    assign _3178 = _3176 == _1235;
    assign _3149 = _1480 == _3148;
    assign _3150 = ~ _3149;
    assign _3152 = _3143 ? _3151 : g_crc_bad_0;
    assign _3153 = _1652 ? _3152 : g_crc_bad_0;
    assign _3154 = _1489 ? g_crc_bad_0 : _3153;
    assign _3155 = _1444 ? _3154 : g_crc_bad_0;
    assign _3157 = _1349 ? _1128 : _3155;
    assign _151 = _3157;
    always @(posedge _326) begin
        if (_324)
            g_crc_bad_0 <= _1128;
        else
            g_crc_bad_0 <= _151;
    end
    assign _3151 = g_crc_bad_0 | _3150;
    assign _3168 = ~ _3151;
    assign _3167 = g_left_0 == _3090;
    assign _3169 = _3167 ? _3168 : _677;
    assign _3170 = _3143 ? _3169 : _677;
    assign _3171 = _1652 ? _3170 : _677;
    assign _3172 = _1489 ? _677 : _3171;
    assign _3173 = _1444 ? _3172 : _677;
    assign _3161 = ~ _1347;
    assign _3159 = ~ _1349;
    assign _3158 = _1682 & _265;
    assign _3160 = _3158 & _3159;
    assign _3162 = _3160 & _3161;
    assign _152 = _3162;
    always @(posedge _326) begin
        if (_324)
            g_resid_chk_0 <= _1128;
        else
            g_resid_chk_0 <= _152;
    end
    assign _3179 = g_resid_chk_0 ? _3178 : _3173;
    assign _3181 = _1349 ? _1128 : _3179;
    assign _3183 = _1347 ? _1128 : _3181;
    assign _153 = _3183;
    always @(posedge _326) begin
        if (_324)
            _677 <= _1128;
        else
            _677 <= _153;
    end
    assign _155 = host_match_addr;
    assign _668 = _155[6:0];
    assign _667 = _657[7:1];
    assign _669 = _667 == _668;
    assign _664 = 16'b1010110011100001;
    assign _3188 = _665[10:10];
    assign _3187 = _665[12:12];
    assign _3189 = _3187 ^ _3188;
    assign _3186 = _665[13:13];
    assign _3190 = _3186 ^ _3189;
    assign _3185 = _665[15:15];
    assign _3191 = _3185 ^ _3190;
    assign _3184 = _665[14:0];
    assign _3192 = { _3184,
                     _3191 };
    assign _156 = _3192;
    always @(posedge _326) begin
        if (_324)
            _665 <= _664;
        else
            _665 <= _156;
    end
    assign _666 = _665[0:0];
    assign _661 = 6'b100000;
    assign _3205 = _160 + _3090;
    assign _3203 = _160 - _3090;
    assign _3206 = _2504 ? _3205 : _3203;
    assign _2502 = _160 == _1259;
    assign _2511 = ~ _2502;
    assign _158 = host_rx_pop;
    assign _2512 = _158 & _2511;
    assign _2503 = ~ _662;
    assign _3199 = ~ _3198;
    assign _3195 = _1851 | _1865;
    assign _3193 = _1749 | _1816;
    assign _3194 = _1718 | _3193;
    assign _3196 = _3194 | _3195;
    assign _3200 = _3196 & _3199;
    assign f_rx_push = _3200;
    assign _2504 = f_rx_push & _2503;
    assign _3201 = _2504 ^ _2512;
    assign _3207 = _3201 ? _3206 : _160;
    always @(posedge _326) begin
        if (_324)
            _3210 <= _1259;
        else
            _3210 <= _3207;
    end
    assign _160 = _3210;
    assign _662 = _160 == _661;
    assign _658 = _657[0:0];
    assign _4289 = _653[7:1];
    assign _4290 = { vdd,
                     _4289 };
    assign _4287 = _4279[7:7];
    assign _4286 = _4279[6:6];
    assign _4285 = _4279[5:5];
    assign _4284 = _4279[4:4];
    assign _4283 = _4279[3:3];
    assign _4282 = _4279[2:2];
    assign _4281 = _4279[1:1];
    assign _4280 = _4279[0:0];
    assign _4288 = { _4280,
                     _4281,
                     _4282,
                     _4283,
                     _4284,
                     _4285,
                     _4286,
                     _4287 };
    assign _4272 = _303 + _3090;
    assign _4270 = _303 - _3090;
    assign _4273 = _3227 ? _4272 : _4270;
    assign _1720 = _303 == _661;
    assign _3226 = ~ _1720;
    assign _3223 = ~ _301;
    assign _162 = host_tx_push;
    assign _3224 = _162 & _3223;
    assign _1716 = ~ _1682;
    assign _1710 = g_bitpos_0 + _1490;
    assign _1705 = ~ _1474;
    assign g_tx_bit = _1695 & _1703;
    assign _1706 = g_tx_bit & _1705;
    assign _1707 = _1706 & g_data_left_0;
    assign _1708 = _1676 | _1707;
    assign _1711 = _1708 ? _1710 : g_bitpos_0;
    assign _1713 = _1711 == _1136;
    assign _1714 = ~ _1713;
    assign _1685 = _1684 & _297;
    assign _1715 = _1685 & _1714;
    assign _1717 = _1715 & _1716;
    assign _1681 = g_bitpos_0 == _2496;
    assign _1672 = g_cnt_0[5:0];
    assign _1673 = _1672 < _261;
    assign _1674 = ~ _1673;
    assign _1668 = g_cnt_0[15:6];
    assign _1670 = _1668 == _1140;
    assign _1671 = ~ _1670;
    assign _1675 = _1671 | _1674;
    assign _4260 = ~ _293;
    assign _4261 = _297 & _4260;
    assign _4264 = _4261 ? _1276 : _1277;
    assign _4253 = ~ _1703;
    assign _4254 = _1695 & _4253;
    assign _4255 = _674 | _4254;
    assign _4256 = _4255 | _4245;
    assign _4258 = _4256 ? _1277 : _4252;
    assign _4239 = g_run_0 + _1490;
    assign _4236 = g_run_0 + _1490;
    assign _4232 = vdd == g_last_0;
    assign _4230 = g_run_0 == _1136;
    assign _4231 = ~ _4230;
    assign _4233 = _4231 & _4232;
    assign _4237 = _4233 ? _4236 : _1490;
    assign _4228 = _275 == _1277;
    assign _4240 = _4228 ? _4239 : _4237;
    assign _4241 = _4240 == _165;
    assign _4222 = g_run_0 + _1490;
    assign _4218 = gnd == g_last_0;
    assign _4216 = g_run_0 == _1136;
    assign _4217 = ~ _4216;
    assign _4219 = _4217 & _4218;
    assign _4223 = _4219 ? _4222 : _1490;
    assign _4214 = _275 == _1277;
    assign _4225 = _4214 ? _1136 : _4223;
    assign _4226 = _4225 == _165;
    assign _4242 = _1480 ? _4241 : _4226;
    assign _4243 = _1469 & _4242;
    assign _4244 = ~ _4243;
    assign _4210 = g_left_0 == _3090;
    assign _4208 = g_left_0 == _1259;
    assign _4211 = _3143 ? _4210 : _4208;
    assign _4203 = g_cnt_0 + _4536;
    assign _4204 = _4203 == _1665;
    assign _4201 = g_cnt_0 == _1665;
    assign _4205 = _1667 ? _4204 : _4201;
    assign _4199 = ~ _1489;
    assign _4200 = _1444 & _4199;
    assign _4206 = _4200 & _4205;
    assign _4212 = _4206 & _4211;
    assign _4245 = _4212 & _4244;
    assign _4247 = _4245 ? _2091 : _4198;
    assign _4249 = _1489 ? _2715 : _4247;
    assign _4195 = _1703 ? _4193 : _2091;
    assign _4191 = _1373 & _1371;
    assign _4193 = _4191 ? _1277 : g_mode_0;
    assign _4196 = _1695 ? _4195 : _4193;
    assign _3446 = _1703 ? _3445 : _3213;
    assign _3447 = _1695 ? _3446 : _3213;
    assign _163 = _3447;
    always @(posedge _326) begin
        if (_324)
            _3213 <= _1128;
        else
            _3213 <= _163;
    end
    assign _4117 = ~ _3445;
    assign _4115 = ~ f_lane0_out;
    assign _4116 = _3445 ? f_lane0_out : _4115;
    always @* begin
        case (_291)
        0:
            _4118 <= _3445;
        1:
            _4118 <= _4116;
        2:
            _4118 <= _4117;
        default:
            _4118 <= _3445;
        endcase
    end
    assign _165 = host_lane0_stuff_len;
    assign _4099 = g_run_0 + _1490;
    assign _4100 = _1480 ? _4099 : _1136;
    assign _4095 = g_run_0 + _1490;
    assign _4091 = _1480 == g_last_0;
    assign _4089 = g_run_0 == _1136;
    assign _4090 = ~ _4089;
    assign _4092 = _4090 & _4091;
    assign _4096 = _4092 ? _4095 : _1490;
    assign _4087 = _275 == _1277;
    assign _4101 = _4087 ? _4100 : _4096;
    assign _4102 = _1489 ? _4085 : _4101;
    assign _4081 = g_run_0 + _1490;
    assign _4082 = _3445 ? _4081 : _1136;
    assign _4077 = g_run_0 + _1490;
    assign _3442 = _3434[7:7];
    assign _3441 = _3434[6:6];
    assign _3440 = _3434[5:5];
    assign _3439 = _3434[4:4];
    assign _3438 = _3434[3:3];
    assign _3437 = _3434[2:2];
    assign _3436 = _3434[1:1];
    assign _3432 = _3424[7:7];
    assign _3431 = _3424[6:6];
    assign _3430 = _3424[5:5];
    assign _3429 = _3424[4:4];
    assign _3428 = _3424[3:3];
    assign _3427 = _3424[2:2];
    assign _3426 = _3424[1:1];
    assign _3418 = _3230 == _2707;
    assign _3419 = _3227 & _3418;
    always @(posedge _326) begin
        if (_324)
            _3420 <= _1285;
        else
            if (_3419)
                _3420 <= _3220;
    end
    assign _3412 = _3230 == _2701;
    assign _3413 = _3227 & _3412;
    always @(posedge _326) begin
        if (_324)
            _3414 <= _1285;
        else
            if (_3413)
                _3414 <= _3220;
    end
    assign _3406 = _3230 == _2695;
    assign _3407 = _3227 & _3406;
    always @(posedge _326) begin
        if (_324)
            _3408 <= _1285;
        else
            if (_3407)
                _3408 <= _3220;
    end
    assign _3400 = _3230 == _2689;
    assign _3401 = _3227 & _3400;
    always @(posedge _326) begin
        if (_324)
            _3402 <= _1285;
        else
            if (_3401)
                _3402 <= _3220;
    end
    assign _3394 = _3230 == _2683;
    assign _3395 = _3227 & _3394;
    always @(posedge _326) begin
        if (_324)
            _3396 <= _1285;
        else
            if (_3395)
                _3396 <= _3220;
    end
    assign _3388 = _3230 == _2677;
    assign _3389 = _3227 & _3388;
    always @(posedge _326) begin
        if (_324)
            _3390 <= _1285;
        else
            if (_3389)
                _3390 <= _3220;
    end
    assign _3382 = _3230 == _2671;
    assign _3383 = _3227 & _3382;
    always @(posedge _326) begin
        if (_324)
            _3384 <= _1285;
        else
            if (_3383)
                _3384 <= _3220;
    end
    assign _3376 = _3230 == _2665;
    assign _3377 = _3227 & _3376;
    always @(posedge _326) begin
        if (_324)
            _3378 <= _1285;
        else
            if (_3377)
                _3378 <= _3220;
    end
    assign _3370 = _3230 == _2659;
    assign _3371 = _3227 & _3370;
    always @(posedge _326) begin
        if (_324)
            _3372 <= _1285;
        else
            if (_3371)
                _3372 <= _3220;
    end
    assign _3364 = _3230 == _2653;
    assign _3365 = _3227 & _3364;
    always @(posedge _326) begin
        if (_324)
            _3366 <= _1285;
        else
            if (_3365)
                _3366 <= _3220;
    end
    assign _3358 = _3230 == _2647;
    assign _3359 = _3227 & _3358;
    always @(posedge _326) begin
        if (_324)
            _3360 <= _1285;
        else
            if (_3359)
                _3360 <= _3220;
    end
    assign _3352 = _3230 == _2641;
    assign _3353 = _3227 & _3352;
    always @(posedge _326) begin
        if (_324)
            _3354 <= _1285;
        else
            if (_3353)
                _3354 <= _3220;
    end
    assign _3346 = _3230 == _2635;
    assign _3347 = _3227 & _3346;
    always @(posedge _326) begin
        if (_324)
            _3348 <= _1285;
        else
            if (_3347)
                _3348 <= _3220;
    end
    assign _3340 = _3230 == _2629;
    assign _3341 = _3227 & _3340;
    always @(posedge _326) begin
        if (_324)
            _3342 <= _1285;
        else
            if (_3341)
                _3342 <= _3220;
    end
    assign _3334 = _3230 == _2623;
    assign _3335 = _3227 & _3334;
    always @(posedge _326) begin
        if (_324)
            _3336 <= _1285;
        else
            if (_3335)
                _3336 <= _3220;
    end
    assign _3328 = _3230 == _2617;
    assign _3329 = _3227 & _3328;
    always @(posedge _326) begin
        if (_324)
            _3330 <= _1285;
        else
            if (_3329)
                _3330 <= _3220;
    end
    assign _3322 = _3230 == _2611;
    assign _3323 = _3227 & _3322;
    always @(posedge _326) begin
        if (_324)
            _3324 <= _1285;
        else
            if (_3323)
                _3324 <= _3220;
    end
    assign _3316 = _3230 == _2605;
    assign _3317 = _3227 & _3316;
    always @(posedge _326) begin
        if (_324)
            _3318 <= _1285;
        else
            if (_3317)
                _3318 <= _3220;
    end
    assign _3310 = _3230 == _2599;
    assign _3311 = _3227 & _3310;
    always @(posedge _326) begin
        if (_324)
            _3312 <= _1285;
        else
            if (_3311)
                _3312 <= _3220;
    end
    assign _3304 = _3230 == _2593;
    assign _3305 = _3227 & _3304;
    always @(posedge _326) begin
        if (_324)
            _3306 <= _1285;
        else
            if (_3305)
                _3306 <= _3220;
    end
    assign _3298 = _3230 == _2587;
    assign _3299 = _3227 & _3298;
    always @(posedge _326) begin
        if (_324)
            _3300 <= _1285;
        else
            if (_3299)
                _3300 <= _3220;
    end
    assign _3292 = _3230 == _2581;
    assign _3293 = _3227 & _3292;
    always @(posedge _326) begin
        if (_324)
            _3294 <= _1285;
        else
            if (_3293)
                _3294 <= _3220;
    end
    assign _3286 = _3230 == _2575;
    assign _3287 = _3227 & _3286;
    always @(posedge _326) begin
        if (_324)
            _3288 <= _1285;
        else
            if (_3287)
                _3288 <= _3220;
    end
    assign _3280 = _3230 == _2569;
    assign _3281 = _3227 & _3280;
    always @(posedge _326) begin
        if (_324)
            _3282 <= _1285;
        else
            if (_3281)
                _3282 <= _3220;
    end
    assign _3274 = _3230 == _2563;
    assign _3275 = _3227 & _3274;
    always @(posedge _326) begin
        if (_324)
            _3276 <= _1285;
        else
            if (_3275)
                _3276 <= _3220;
    end
    assign _3268 = _3230 == _2557;
    assign _3269 = _3227 & _3268;
    always @(posedge _326) begin
        if (_324)
            _3270 <= _1285;
        else
            if (_3269)
                _3270 <= _3220;
    end
    assign _3262 = _3230 == _2551;
    assign _3263 = _3227 & _3262;
    always @(posedge _326) begin
        if (_324)
            _3264 <= _1285;
        else
            if (_3263)
                _3264 <= _3220;
    end
    assign _3256 = _3230 == _2545;
    assign _3257 = _3227 & _3256;
    always @(posedge _326) begin
        if (_324)
            _3258 <= _1285;
        else
            if (_3257)
                _3258 <= _3220;
    end
    assign _3250 = _3230 == _2539;
    assign _3251 = _3227 & _3250;
    always @(posedge _326) begin
        if (_324)
            _3252 <= _1285;
        else
            if (_3251)
                _3252 <= _3220;
    end
    assign _3244 = _3230 == _2533;
    assign _3245 = _3227 & _3244;
    always @(posedge _326) begin
        if (_324)
            _3246 <= _1285;
        else
            if (_3245)
                _3246 <= _3220;
    end
    assign _3238 = _3230 == _2104;
    assign _3239 = _3227 & _3238;
    always @(posedge _326) begin
        if (_324)
            _3240 <= _1285;
        else
            if (_3239)
                _3240 <= _3220;
    end
    assign _3449 = _3230 + _2104;
    assign _3450 = _3227 ? _3449 : _3230;
    assign _166 = _3450;
    always @(posedge _326) begin
        if (_324)
            _3230 <= _2102;
        else
            _3230 <= _166;
    end
    assign _3232 = _3230 == _2102;
    assign _3233 = _3227 & _3232;
    assign _3517 = _1676 ? _3516 : g_byte_0;
    assign _3518 = _1682 ? _3516 : _3517;
    assign _3468 = _3467 ? _3465 : _3455;
    assign _3466 = _3452 ? _3465 : _3455;
    assign _3469 = _1820 ? _3468 : _3466;
    assign _167 = _3469;
    always @(posedge _326) begin
        if (_324)
            _3455 <= _1285;
        else
            _3455 <= _167;
    end
    assign _3464 = _1774 ? _3463 : g_byte;
    assign _3465 = _1780 ? _3463 : _3464;
    assign _3510 = _1749 ? _3455 : _3465;
    assign _3477 = _3476 ? _657 : _3474;
    assign _3475 = _3471 ? _657 : _3474;
    assign _3478 = _1872 ? _3477 : _3475;
    assign _168 = _3478;
    always @(posedge _326) begin
        if (_324)
            _3474 <= _1285;
        else
            _3474 <= _168;
    end
    assign _3495 = _657[6:0];
    assign _3496 = { _3495,
                     _3492 };
    assign _3493 = _657[7:1];
    assign _3491 = _371[7:7];
    assign _3490 = _371[6:6];
    assign _3489 = _371[5:5];
    assign _3488 = _371[4:4];
    assign _3487 = _371[3:3];
    assign _3486 = _371[2:2];
    assign _3485 = _371[1:1];
    assign _3484 = _371[0:0];
    assign _3482 = _773[102:100];
    assign _3481 = _767[102:100];
    assign _3480 = _761[102:100];
    assign _3479 = _364[102:100];
    always @* begin
        case (f_winner)
        0:
            _3483 <= _3479;
        1:
            _3483 <= _3480;
        2:
            _3483 <= _3481;
        default:
            _3483 <= _3482;
        endcase
    end
    always @* begin
        case (_3483)
        0:
            _3492 <= _3484;
        1:
            _3492 <= _3485;
        2:
            _3492 <= _3486;
        3:
            _3492 <= _3487;
        4:
            _3492 <= _3488;
        5:
            _3492 <= _3489;
        6:
            _3492 <= _3490;
        default:
            _3492 <= _3491;
        endcase
    end
    assign _3494 = { _3492,
                     _3493 };
    always @* begin
        case (_1862)
        0:
            _3497 <= _657;
        1:
            _3497 <= _3494;
        2:
            _3497 <= _3496;
        default:
            _3497 <= _657;
        endcase
    end
    assign _3498 = _1855 ? _3497 : _657;
    assign _169 = _3498;
    always @(posedge _326) begin
        if (_324)
            _657 <= _1285;
        else
            _657 <= _169;
    end
    assign _3476 = _1851 & _1865;
    assign _3502 = _3476 ? _1851 : _1128;
    assign _3470 = ~ _1851;
    assign _3471 = _3470 & _1865;
    assign _3500 = _3471 ? _1955 : _1851;
    assign _1859 = _773[97:96];
    assign _1858 = _767[97:96];
    assign _1857 = _761[97:96];
    assign _1856 = _364[97:96];
    always @* begin
        case (f_winner)
        0:
            _1860 <= _1856;
        1:
            _1860 <= _1857;
        2:
            _1860 <= _1858;
        default:
            _1860 <= _1859;
        endcase
    end
    assign _1862 = _1854 ? _2715 : _1860;
    assign f_eng_push = _1862 == _2091;
    assign _1865 = _1855 & f_eng_push;
    assign _1871 = _1851 | _1865;
    assign _1868 = _1749 | _1816;
    assign _1869 = ~ _1868;
    assign _1867 = ~ _1718;
    assign _1870 = _1867 & _1869;
    assign _1872 = _1870 & _1871;
    assign _3503 = _1872 ? _3502 : _3500;
    assign _170 = _3503;
    always @(posedge _326) begin
        if (_324)
            _1851 <= _1128;
        else
            _1851 <= _170;
    end
    assign _3509 = _1851 ? _3474 : _657;
    assign _3467 = _1749 & _1816;
    assign _3507 = _3467 ? _1749 : _1128;
    assign _1814 = ~ _1780;
    assign _1808 = g_bitpos + _1490;
    assign _1803 = ~ _1626;
    assign g_tx_bit_0 = _1793 & _1801;
    assign _1804 = g_tx_bit_0 & _1803;
    assign _1805 = _1804 & g_data_left;
    assign _1806 = _1774 | _1805;
    assign _1809 = _1806 ? _1808 : g_bitpos;
    assign _1811 = _1809 == _1136;
    assign _1812 = ~ _1811;
    assign _1783 = _1782 & _236;
    assign _1813 = _1783 & _1812;
    assign _1815 = _1813 & _1814;
    assign _1779 = g_bitpos == _2496;
    assign _1780 = _1774 & _1779;
    assign _1816 = _1780 | _1815;
    assign _3451 = ~ _1749;
    assign _3452 = _3451 & _1816;
    assign _3505 = _3452 ? _1955 : _1749;
    assign _3508 = _1820 ? _3507 : _3505;
    assign _171 = _3508;
    always @(posedge _326) begin
        if (_324)
            _1749 <= _1128;
        else
            _1749 <= _171;
    end
    assign _1819 = _1749 | _1816;
    assign _1818 = ~ _1718;
    assign _1820 = _1818 & _1819;
    assign _3511 = _1820 ? _3510 : _3509;
    assign _3519 = _1718 ? _3518 : _3511;
    assign _172 = _3519;
    assign _173 = _172;
    assign _175 = host_tx_data;
    assign _3220 = _302 ? _173 : _175;
    always @(posedge _326) begin
        if (_324)
            _3234 <= _1285;
        else
            if (_3233)
                _3234 <= _3220;
    end
    assign _3908 = _3219 + _2104;
    assign _3905 = ~ _660;
    assign _1948 = ~ _660;
    assign _1784 = ~ _236;
    assign _3895 = ~ _234;
    assign _3896 = _236 & _3895;
    assign _3899 = _3896 ? _1276 : _1277;
    assign _3888 = ~ _1801;
    assign _3889 = _1793 & _3888;
    assign _3890 = _688 | _3889;
    assign _3891 = _3890 | _3880;
    assign _3893 = _3891 ? _1277 : _3887;
    assign _3874 = g_run + _1490;
    assign _3871 = g_run + _1490;
    assign _3867 = vdd == g_last;
    assign _3865 = g_run == _1136;
    assign _3866 = ~ _3865;
    assign _3868 = _3866 & _3867;
    assign _3872 = _3868 ? _3871 : _1490;
    assign _3863 = _214 == _1277;
    assign _3875 = _3863 ? _3874 : _3872;
    assign _3876 = _3875 == _178;
    assign _3857 = g_run + _1490;
    assign _3853 = gnd == g_last;
    assign _3851 = g_run == _1136;
    assign _3852 = ~ _3851;
    assign _3854 = _3852 & _3853;
    assign _3858 = _3854 ? _3857 : _1490;
    assign _3849 = _214 == _1277;
    assign _3860 = _3849 ? _1136 : _3858;
    assign _3861 = _3860 == _178;
    assign _3877 = _1632 ? _3876 : _3861;
    assign _3878 = _1621 & _3877;
    assign _3879 = ~ _3878;
    assign _3845 = g_left == _3090;
    assign _3843 = g_left == _1259;
    assign _3846 = _3067 ? _3845 : _3843;
    assign _3838 = g_cnt + _4536;
    assign _3839 = _3838 == _1763;
    assign _3836 = g_cnt == _1763;
    assign _3840 = _1765 ? _3839 : _3836;
    assign _3834 = ~ _1641;
    assign _3835 = _1596 & _3834;
    assign _3841 = _3835 & _3840;
    assign _3847 = _3841 & _3846;
    assign _3880 = _3847 & _3879;
    assign _3882 = _3880 ? _2091 : _3833;
    assign _3884 = _1641 ? _2715 : _3882;
    assign _3830 = _1801 ? _3828 : _2091;
    assign _3826 = _1525 & _1523;
    assign _3828 = _3826 ? _1277 : g_mode;
    assign _3831 = _1793 ? _3830 : _3828;
    assign _3547 = _1801 ? _3546 : _3522;
    assign _3548 = _1793 ? _3547 : _3522;
    assign _176 = _3548;
    always @(posedge _326) begin
        if (_324)
            _3522 <= _1128;
        else
            _3522 <= _176;
    end
    assign _3756 = ~ _3546;
    assign _3754 = ~ f_lane1_out;
    assign _3755 = _3546 ? f_lane1_out : _3754;
    always @* begin
        case (_230)
        0:
            _3757 <= _3546;
        1:
            _3757 <= _3755;
        2:
            _3757 <= _3756;
        default:
            _3757 <= _3546;
        endcase
    end
    assign _178 = host_lane1_stuff_len;
    assign _3738 = g_run + _1490;
    assign _3739 = _1632 ? _3738 : _1136;
    assign _3734 = g_run + _1490;
    assign _3730 = _1632 == g_last;
    assign _3728 = g_run == _1136;
    assign _3729 = ~ _3728;
    assign _3731 = _3729 & _3730;
    assign _3735 = _3731 ? _3734 : _1490;
    assign _3726 = _214 == _1277;
    assign _3740 = _3726 ? _3739 : _3735;
    assign _3741 = _1641 ? _3724 : _3740;
    assign _3720 = g_run + _1490;
    assign _3721 = _3546 ? _3720 : _1136;
    assign _3716 = g_run + _1490;
    assign _3543 = _3535[7:7];
    assign _3542 = _3535[6:6];
    assign _3541 = _3535[5:5];
    assign _3540 = _3535[4:4];
    assign _3539 = _3535[3:3];
    assign _3538 = _3535[2:2];
    assign _3537 = _3535[1:1];
    assign _3533 = _3525[7:7];
    assign _3532 = _3525[6:6];
    assign _3531 = _3525[5:5];
    assign _3530 = _3525[4:4];
    assign _3529 = _3525[3:3];
    assign _3528 = _3525[2:2];
    assign _3527 = _3525[1:1];
    assign _3524 = _660 ? _1283 : _3421;
    assign _3461 = g_byte[7:1];
    assign _3462 = { _1632,
                     _3461 };
    assign _3459 = g_byte[6:0];
    assign _3460 = { _3459,
                     _1632 };
    assign _3463 = _181 ? _3462 : _3460;
    assign _3553 = _1774 ? _3463 : _3552;
    assign _3554 = _1765 ? _3553 : _3552;
    assign _3555 = _1750 ? _3554 : _3552;
    assign _3556 = _1641 ? _3552 : _3555;
    assign _3549 = g_data_left ? _3525 : g_byte;
    assign _3550 = _1626 ? g_byte : _3549;
    assign _3551 = _1801 ? _3550 : g_byte;
    assign _3552 = _1793 ? _3551 : g_byte;
    assign _3557 = _1596 ? _3556 : _3552;
    assign _179 = _3557;
    always @(posedge _326) begin
        if (_324)
            g_byte <= _1285;
        else
            g_byte <= _179;
    end
    assign _1945 = g_bitpos == _1136;
    assign _1942 = ~ _1626;
    assign _1943 = _1942 & g_data_left;
    assign _1946 = _1943 & _1945;
    assign _3525 = _1946 ? _3524 : g_byte;
    assign _3526 = _3525[0:0];
    assign _3534 = { _3526,
                     _3527,
                     _3528,
                     _3529,
                     _3530,
                     _3531,
                     _3532,
                     _3533 };
    assign _181 = host_lane1_lsb_first;
    assign _3535 = _181 ? _3525 : _3534;
    assign _3536 = _3535[0:0];
    assign _3565 = g_bitpos + _1490;
    assign _1770 = g_cnt[5:0];
    assign _1771 = _1770 < _200;
    assign _1772 = ~ _1771;
    assign _1766 = g_cnt[15:6];
    assign _1768 = _1766 == _1140;
    assign _1769 = ~ _1768;
    assign _1773 = _1769 | _1772;
    assign _1774 = _1765 & _1773;
    assign _3566 = _1774 ? _3565 : _3563;
    assign _3567 = _1765 ? _3566 : _3563;
    assign _3568 = _1750 ? _3567 : _3563;
    assign _3569 = _1641 ? _3563 : _3568;
    assign _3559 = g_bitpos + _1490;
    assign _3560 = g_data_left ? _3559 : g_bitpos;
    assign _3561 = _1626 ? g_bitpos : _3560;
    assign _3562 = _1801 ? _3561 : g_bitpos;
    assign _3563 = _1793 ? _3562 : g_bitpos;
    assign _3570 = _1596 ? _3569 : _3563;
    assign _3572 = _1501 ? _1136 : _3570;
    assign _182 = _3572;
    always @(posedge _326) begin
        if (_324)
            g_bitpos <= _1136;
        else
            g_bitpos <= _182;
    end
    always @* begin
        case (g_bitpos)
        0:
            _3544 <= _3536;
        1:
            _3544 <= _3537;
        2:
            _3544 <= _3538;
        3:
            _3544 <= _3539;
        4:
            _3544 <= _3540;
        5:
            _3544 <= _3541;
        6:
            _3544 <= _3542;
        default:
            _3544 <= _3543;
        endcase
    end
    assign _184 = host_lane1_crc_inv;
    assign _186 = host_lane1_init;
    assign _3625 = g_crc[30:0];
    assign _3627 = { _3625,
                     _1128 };
    assign _3618 = g_crc[31:31];
    assign _3619 = _1632 ^ _3618;
    assign _3621 = _3619 ? _191 : _2122;
    assign _3615 = g_crc[30:0];
    assign _3617 = { _3615,
                     _1128 };
    assign _3622 = _3617 ^ _3621;
    assign _3611 = g_cnt[5:0];
    assign _3612 = _3611 < _202;
    assign _3613 = ~ _3612;
    assign _3606 = g_cnt[15:6];
    assign _3608 = _3606 == _1140;
    assign _3609 = ~ _3608;
    assign _3605 = ~ _204;
    assign _3610 = _3605 | _3609;
    assign _3614 = _3610 | _3613;
    assign _3623 = _3614 ? _3622 : _3604;
    assign _3624 = _1765 ? _3623 : _3604;
    assign _188 = host_lane1_crc_width;
    assign _3582 = g_left - _3090;
    assign _3583 = _3067 ? _3582 : _3580;
    assign _3584 = _1750 ? _3583 : _3580;
    assign _3585 = _1641 ? _3580 : _3584;
    assign _3576 = g_left - _3090;
    assign _3577 = g_data_left ? g_left : _3576;
    assign _3578 = _1626 ? g_left : _3577;
    assign _3579 = _1801 ? _3578 : g_left;
    assign _3580 = _1793 ? _3579 : g_left;
    assign _3586 = _1596 ? _3585 : _3580;
    assign _3587 = _3574 ? _188 : _3586;
    assign _3589 = _1501 ? _1259 : _3587;
    assign _189 = _3589;
    always @(posedge _326) begin
        if (_324)
            g_left <= _1259;
        else
            g_left <= _189;
    end
    assign _1799 = g_left == _1259;
    assign _1800 = ~ _1799;
    assign _3065 = ~ g_data_left;
    assign _3064 = _1596 & _1750;
    assign _3066 = _3064 & _3065;
    assign _3067 = _3066 & _1800;
    assign _3628 = _3067 ? _3627 : _3624;
    assign _3629 = _1750 ? _3628 : _3604;
    assign _3630 = _1641 ? _3604 : _3629;
    assign _191 = host_lane1_poly;
    assign _3596 = g_crc[31:31];
    assign _3597 = _3546 ^ _3596;
    assign _3599 = _3597 ? _191 : _2122;
    assign _3593 = g_crc[30:0];
    assign _3595 = { _3593,
                     _1128 };
    assign _3600 = _3595 ^ _3599;
    assign _3590 = g_crc[30:0];
    assign _3592 = { _3590,
                     _1128 };
    assign _3601 = g_data_left ? _3600 : _3592;
    assign _3602 = _1626 ? g_crc : _3601;
    assign _3603 = _1801 ? _3602 : g_crc;
    assign _3604 = _1793 ? _3603 : g_crc;
    assign _3631 = _1596 ? _3630 : _3604;
    assign _3632 = _1501 ? _186 : _3631;
    assign _3634 = _1499 ? _2122 : _3632;
    assign _192 = _3634;
    always @(posedge _326) begin
        if (_324)
            g_crc <= _2122;
        else
            g_crc <= _192;
    end
    assign _3071 = g_crc[31:31];
    assign _3072 = _3071 ^ _184;
    assign _3650 = _3649 ? _3647 : g_lim;
    assign _3651 = g_len_cap ? _3650 : g_lim;
    assign _193 = _3651;
    always @(posedge _326) begin
        if (_324)
            g_lim <= _1285;
        else
            g_lim <= _193;
    end
    assign _1762 = { _1285,
                     g_lim };
    assign _195 = host_lane1_frame_bits;
    assign _3045 = g_sr[14:0];
    assign _3046 = { _3045,
                     _1632 };
    assign _3652 = _1750 ? _3046 : g_sr;
    assign _3653 = _1641 ? g_sr : _3652;
    assign _3654 = _1596 ? _3653 : g_sr;
    assign _3656 = _1501 ? _1235 : _3654;
    assign _196 = _3656;
    always @(posedge _326) begin
        if (_324)
            g_sr <= _1235;
        else
            g_sr <= _196;
    end
    assign _3642 = g_sr[3:0];
    assign _198 = host_lane1_len_max;
    assign _3643 = _198 < _3642;
    assign _3644 = _3643 ? _198 : _3642;
    assign _3646 = { _1128,
                     _3644,
                     _1136 };
    assign _200 = host_lane1_skip;
    assign _3640 = { _2715,
                     _200 };
    assign _3647 = _3640 + _3646;
    assign _3648 = { _1285,
                     _3647 };
    assign _3649 = _3648 < _195;
    assign _3677 = _3649 ? _1955 : g_len_known;
    assign _202 = host_lane1_len_pos;
    assign _3663 = g_cnt[5:0];
    assign _3664 = _3663 == _202;
    assign _3659 = g_cnt[15:6];
    assign _3661 = _3659 == _1140;
    assign _204 = host_lane1_crc_resid;
    assign _3657 = ~ _204;
    assign _206 = host_lane1_len_en;
    assign _3658 = _206 & _3657;
    assign _3662 = _3658 & _3661;
    assign _3665 = _3662 & _3664;
    assign _3667 = _3665 ? _1955 : g_len_cap;
    assign _3668 = _1765 ? _3667 : g_len_cap;
    assign _3669 = _1750 ? _3668 : g_len_cap;
    assign _3670 = _1641 ? g_len_cap : _3669;
    assign _3671 = _1596 ? _3670 : g_len_cap;
    assign _3673 = g_len_cap ? _1128 : _3671;
    assign _3675 = _1501 ? _1128 : _3673;
    assign _207 = _3675;
    always @(posedge _326) begin
        if (_324)
            g_len_cap <= _1128;
        else
            g_len_cap <= _207;
    end
    assign _3678 = g_len_cap ? _3677 : g_len_known;
    assign _3680 = _1501 ? _1128 : _3678;
    assign _208 = _3680;
    always @(posedge _326) begin
        if (_324)
            g_len_known <= _1128;
        else
            g_len_known <= _208;
    end
    assign _1763 = g_len_known ? _1762 : _195;
    assign _3700 = g_cnt + _4536;
    assign _1751 = _1596 & _1750;
    assign _1765 = _1751 & g_data_left;
    assign _3701 = _1765 ? _3700 : _3698;
    assign _1750 = ~ _1626;
    assign _3702 = _1750 ? _3701 : _3698;
    assign _3683 = _1641 ? _3682 : _1632;
    assign _3681 = _1801 ? _3546 : g_last;
    assign _3682 = _1793 ? _3681 : g_last;
    assign _3684 = _1596 ? _3683 : _3682;
    assign _3686 = _1501 ? _1955 : _3684;
    assign _209 = _3686;
    always @(posedge _326) begin
        if (_324)
            g_last <= vdd;
        else
            g_last <= _209;
    end
    assign _1637 = ~ g_last;
    assign _1634 = _214 == _1276;
    assign _1638 = _1634 ? _1637 : gnd;
    assign _3688 = _230 == _1276;
    assign _3689 = _3688 ? _1516 : g_prev;
    assign _3690 = _1596 ? _3689 : g_prev;
    assign _3692 = _1501 ? _1955 : _3690;
    assign _210 = _3692;
    always @(posedge _326) begin
        if (_324)
            g_prev <= vdd;
        else
            g_prev <= _210;
    end
    assign _1631 = _1516 == g_prev;
    assign _1628 = _230 == _1276;
    assign _1632 = _1628 ? _1631 : _1516;
    assign _1639 = _1632 == _1638;
    assign _1640 = ~ _1639;
    assign _1641 = _1626 & _1640;
    assign _3703 = _1641 ? _3698 : _3702;
    assign _3694 = g_cnt + _4536;
    assign _3695 = g_data_left ? _3694 : g_cnt;
    assign _3696 = _1626 ? g_cnt : _3695;
    assign _3697 = _1801 ? _3696 : g_cnt;
    assign _3698 = _1793 ? _3697 : g_cnt;
    assign _3704 = _1596 ? _3703 : _3698;
    assign _3706 = _1501 ? _1235 : _3704;
    assign _211 = _3706;
    always @(posedge _326) begin
        if (_324)
            g_cnt <= _1235;
        else
            g_cnt <= _211;
    end
    assign g_data_left = g_cnt < _1763;
    assign _3545 = g_data_left ? _3544 : _3072;
    assign _3546 = _1626 ? _1638 : _3545;
    assign _3712 = _3546 == g_last;
    assign _3710 = g_run == _1136;
    assign _3711 = ~ _3710;
    assign _3713 = _3711 & _3712;
    assign _3717 = _3713 ? _3716 : _1490;
    assign _3708 = _214 == _1277;
    assign _3722 = _3708 ? _3721 : _3717;
    assign _3723 = _1801 ? _3722 : g_run;
    assign _3724 = _1793 ? _3723 : g_run;
    assign _3742 = _1596 ? _3741 : _3724;
    assign _3744 = _1501 ? _1136 : _3742;
    assign _212 = _3744;
    always @(posedge _326) begin
        if (_324)
            g_run <= _1136;
        else
            g_run <= _212;
    end
    assign _1625 = g_run == _178;
    assign _214 = host_lane1_stuff;
    assign _1620 = _214 == _2715;
    assign _1621 = ~ _1620;
    assign _1626 = _1621 & _1625;
    assign _1794 = _1626 | g_data_left;
    assign _1801 = _1794 | _1800;
    assign _3758 = _1801 ? _3757 : _1955;
    assign _3759 = _1793 ? _3758 : f_lane1_out;
    assign _1789 = _1569 == _1235;
    assign _1787 = _1534 == _1235;
    assign _1790 = _1562 ? _1789 : _1787;
    assign _1791 = _1530 ? vdd : _1790;
    assign _1792 = _234 ? _1594 : _1791;
    assign _3751 = ~ _1792;
    assign _3748 = _230 == _1277;
    assign _3745 = ~ _236;
    assign _3746 = _1503 & _3745;
    assign _3749 = _3746 & _3748;
    assign _3750 = _3749 & _1595;
    assign _3752 = _3750 & _3751;
    assign _3760 = _3752 ? _3522 : _3759;
    assign _3762 = _1611 ? _1955 : _3760;
    assign _3764 = _1782 ? _1955 : _3762;
    assign _3766 = _1501 ? _1955 : _3764;
    assign _3768 = _1499 ? _1955 : _3766;
    assign _215 = _3768;
    always @(posedge _326) begin
        if (_324)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _215;
    end
    assign _1609 = _1516 == f_lane1_out;
    assign _1610 = ~ _1609;
    assign _1603 = _230 == _1277;
    assign _1604 = ~ _1603;
    assign _1600 = ~ _234;
    assign _217 = host_lane1_readback;
    assign _1597 = ~ _236;
    assign _1598 = _1503 & _1597;
    assign _1599 = _1598 & _217;
    assign _1601 = _1599 & _1600;
    assign _1605 = _1601 & _1604;
    assign _1606 = _1605 & _1595;
    assign _1611 = _1606 & _1610;
    assign _3833 = _1611 ? _2715 : _3831;
    assign _1592 = ~ _1586;
    assign _1593 = _1589 & _1592;
    always @(posedge _326) begin
        if (_324)
            _1589 <= _1128;
        else
            _1589 <= _1586;
    end
    assign _1590 = ~ _1589;
    assign _1582 = _368[7:7];
    assign _1581 = _368[6:6];
    assign _1580 = _368[5:5];
    assign _1579 = _368[4:4];
    assign _1578 = _368[3:3];
    assign _1577 = _368[2:2];
    assign _1576 = _368[1:1];
    assign _1575 = _368[0:0];
    assign _219 = host_lane1_clk_pin;
    always @* begin
        case (_219)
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
    always @(posedge _326) begin
        if (_324)
            _1586 <= _1128;
        else
            _1586 <= _1583;
    end
    assign _1591 = _1586 & _1590;
    assign _221 = host_lane1_clk_edge;
    assign _1594 = _221 ? _1593 : _1591;
    assign _1573 = _1558 == _1235;
    assign _1570 = _1569 == _1558;
    assign _1563 = _1534 == _1558;
    assign _1561 = ~ _1525;
    assign _1552 = _223[15:2];
    assign _1553 = { _2715,
                     _1552 };
    assign _1549 = _223[15:1];
    assign _1550 = { _1128,
                     _1549 };
    assign _1554 = _1550 + _1553;
    assign _1546 = _223[15:1];
    assign _1547 = { _1128,
                     _1546 };
    assign _1544 = _236 & _1527;
    assign _1555 = _1544 ? _1554 : _1547;
    always @(posedge _326) begin
        if (_324)
            _1558 <= _1235;
        else
            _1558 <= _1555;
    end
    assign _1559 = _1534 < _1558;
    assign _1536 = _223[15:2];
    assign _1537 = { _2715,
                     _1536 };
    always @(posedge _326) begin
        if (_324)
            _1540 <= _1235;
        else
            _1540 <= _1537;
    end
    assign _3814 = ~ _1525;
    assign _3815 = _1560 & _3814;
    assign _3816 = _3815 ? _1569 : _1534;
    assign _3818 = _1530 ? _1235 : _3816;
    assign _3820 = _3818 + _4536;
    assign _3798 = _3792 == _1195;
    assign _1565 = _223[15:1];
    assign _1566 = { _1128,
                     _1565 };
    always @(posedge _326) begin
        if (_324)
            _1569 <= _1235;
        else
            _1569 <= _1566;
    end
    assign _3794 = { gnd,
                     _1569 };
    assign _3795 = _3794 == _3792;
    assign _3788 = { gnd,
                     _223 };
    always @(posedge _326) begin
        if (_324)
            _3791 <= _1195;
        else
            _3791 <= _3788;
    end
    assign _3783 = 17'b00000000000000001;
    assign _223 = host_lane1_div_int;
    assign _3782 = { gnd,
                     _223 };
    assign _3784 = _3782 - _3783;
    always @(posedge _326) begin
        if (_324)
            _3787 <= _1195;
        else
            _3787 <= _3784;
    end
    assign _225 = host_lane1_div_frac;
    assign _3802 = { gnd,
                     _225 };
    assign _3804 = _3803[7:0];
    assign _3805 = _3800 ? _3804 : _3776;
    assign _3806 = _3773 ? _3805 : _3776;
    assign _3808 = _1501 ? _1285 : _3806;
    assign _226 = _3808;
    always @(posedge _326) begin
        if (_324)
            _3776 <= _1285;
        else
            _3776 <= _226;
    end
    assign _3801 = { gnd,
                     _3776 };
    assign _3803 = _3801 + _3802;
    assign _3809 = _3803[8:8];
    assign _3810 = _3800 ? _3809 : _3781;
    assign _3811 = _3773 ? _3810 : _3781;
    assign _3813 = _1501 ? _1128 : _3811;
    assign _227 = _3813;
    always @(posedge _326) begin
        if (_324)
            _3781 <= _1128;
        else
            _3781 <= _227;
    end
    assign _3792 = _3781 ? _3791 : _3787;
    assign _3778 = { gnd,
                     _1534 };
    assign _3793 = _3778 == _3792;
    assign _3796 = _1562 ? _3795 : _3793;
    assign _3799 = _1530 ? _3798 : _3796;
    assign _3777 = ~ _234;
    assign _3800 = _3777 & _3799;
    assign _3822 = _3800 ? _1235 : _3820;
    assign _3772 = ~ _234;
    assign _3770 = _1525 & _1523;
    assign _688 = g_mode == _2091;
    assign _3769 = _1503 | _688;
    assign _3771 = _3769 | _3770;
    assign _3773 = _3771 & _3772;
    assign _3823 = _3773 ? _3822 : _1534;
    assign _3825 = _1501 ? _1235 : _3823;
    assign _228 = _3825;
    always @(posedge _326) begin
        if (_324)
            _1534 <= _1235;
        else
            _1534 <= _228;
    end
    assign _1541 = _1534 < _1540;
    assign _1542 = ~ _1541;
    assign _1531 = _1523 & _1527;
    assign _1543 = _1531 & _1542;
    assign _1560 = _1543 & _1559;
    assign _1562 = _1560 & _1561;
    assign _1571 = _1562 ? _1570 : _1563;
    assign _230 = host_lane1_code;
    assign _1527 = _230 == _1277;
    assign _1528 = ~ _1527;
    assign _1525 = g_mode == _1276;
    assign _1529 = _1525 | _1528;
    assign _1522 = ~ _234;
    always @(posedge _326) begin
        if (_324)
            _1519 <= _1128;
        else
            _1519 <= _1516;
    end
    assign _1512 = _368[7:7];
    assign _1511 = _368[6:6];
    assign _1510 = _368[5:5];
    assign _1509 = _368[4:4];
    assign _1508 = _368[3:3];
    assign _1507 = _368[2:2];
    assign _1506 = _368[1:1];
    assign _1505 = _368[0:0];
    assign _232 = host_lane1_data_pin;
    always @* begin
        case (_232)
        0:
            _1513 <= _1505;
        1:
            _1513 <= _1506;
        2:
            _1513 <= _1507;
        3:
            _1513 <= _1508;
        4:
            _1513 <= _1509;
        5:
            _1513 <= _1510;
        6:
            _1513 <= _1511;
        default:
            _1513 <= _1512;
        endcase
    end
    always @(posedge _326) begin
        if (_324)
            _1516 <= _1128;
        else
            _1516 <= _1513;
    end
    assign _1520 = _1516 ^ _1519;
    assign _1521 = _236 & _1520;
    assign _1523 = _1521 & _1522;
    assign _1530 = _1523 & _1529;
    assign _1574 = _1530 ? _1573 : _1571;
    assign _234 = host_lane1_clk_pin_en;
    assign _1595 = _234 ? _1594 : _1574;
    assign _236 = host_lane1_dir;
    assign _1504 = _1503 & _236;
    assign _1596 = _1504 & _1595;
    assign _3885 = _1596 ? _3884 : _3833;
    assign _1782 = _298 == _1991;
    assign _3887 = _1782 ? _2715 : _3885;
    assign _3574 = _298 == _2496;
    assign _3894 = _3574 ? _3893 : _3887;
    assign _1501 = _298 == _1992;
    assign _3900 = _1501 ? _3899 : _3894;
    assign _1498 = _298 == _1333;
    assign _1499 = _1498 | _333;
    assign _3902 = _1499 ? _2715 : _3900;
    assign _237 = _3902;
    always @(posedge _326) begin
        if (_324)
            g_mode <= _2715;
        else
            g_mode <= _237;
    end
    assign _1503 = g_mode == _1277;
    assign _1785 = _1503 & _1784;
    assign _1793 = _1785 & _1792;
    assign _1947 = _1793 & _1946;
    assign _1949 = _1947 & _1948;
    assign _1940 = ~ _660;
    assign _1939 = _1695 & _1938;
    assign _1941 = _1939 & _1940;
    assign _1950 = _1941 | _1949;
    assign _1931 = _1927 == _1277;
    assign _1929 = _1927 == _1276;
    assign _1932 = _1929 | _1931;
    assign _3903 = _1855 & _1932;
    assign _3904 = _3903 | _1950;
    assign _238 = _3904;
    assign _3906 = _238 & _3905;
    assign _3909 = _3906 ? _3908 : _3219;
    assign _239 = _3909;
    always @(posedge _326) begin
        if (_324)
            _3219 <= _2102;
        else
            _3219 <= _239;
    end
    always @* begin
        case (_3219)
        0:
            _3421 <= _3234;
        1:
            _3421 <= _3240;
        2:
            _3421 <= _3246;
        3:
            _3421 <= _3252;
        4:
            _3421 <= _3258;
        5:
            _3421 <= _3264;
        6:
            _3421 <= _3270;
        7:
            _3421 <= _3276;
        8:
            _3421 <= _3282;
        9:
            _3421 <= _3288;
        10:
            _3421 <= _3294;
        11:
            _3421 <= _3300;
        12:
            _3421 <= _3306;
        13:
            _3421 <= _3312;
        14:
            _3421 <= _3318;
        15:
            _3421 <= _3324;
        16:
            _3421 <= _3330;
        17:
            _3421 <= _3336;
        18:
            _3421 <= _3342;
        19:
            _3421 <= _3348;
        20:
            _3421 <= _3354;
        21:
            _3421 <= _3360;
        22:
            _3421 <= _3366;
        23:
            _3421 <= _3372;
        24:
            _3421 <= _3378;
        25:
            _3421 <= _3384;
        26:
            _3421 <= _3390;
        27:
            _3421 <= _3396;
        28:
            _3421 <= _3402;
        29:
            _3421 <= _3408;
        30:
            _3421 <= _3414;
        default:
            _3421 <= _3420;
        endcase
    end
    assign _3423 = _660 ? _1283 : _3421;
    assign _3514 = g_byte_0[7:1];
    assign _3515 = { _1480,
                     _3514 };
    assign _3512 = g_byte_0[6:0];
    assign _3513 = { _3512,
                     _1480 };
    assign _3516 = _242 ? _3515 : _3513;
    assign _3914 = _1676 ? _3516 : _3913;
    assign _3915 = _1667 ? _3914 : _3913;
    assign _3916 = _1652 ? _3915 : _3913;
    assign _3917 = _1489 ? _3913 : _3916;
    assign _3910 = g_data_left_0 ? _3424 : g_byte_0;
    assign _3911 = _1474 ? g_byte_0 : _3910;
    assign _3912 = _1703 ? _3911 : g_byte_0;
    assign _3913 = _1695 ? _3912 : g_byte_0;
    assign _3918 = _1444 ? _3917 : _3913;
    assign _240 = _3918;
    always @(posedge _326) begin
        if (_324)
            g_byte_0 <= _1285;
        else
            g_byte_0 <= _240;
    end
    assign _1937 = g_bitpos_0 == _1136;
    assign _1934 = ~ _1474;
    assign _1935 = _1934 & g_data_left_0;
    assign _1938 = _1935 & _1937;
    assign _3424 = _1938 ? _3423 : g_byte_0;
    assign _3425 = _3424[0:0];
    assign _3433 = { _3425,
                     _3426,
                     _3427,
                     _3428,
                     _3429,
                     _3430,
                     _3431,
                     _3432 };
    assign _242 = host_lane0_lsb_first;
    assign _3434 = _242 ? _3424 : _3433;
    assign _3435 = _3434[0:0];
    assign _3926 = g_bitpos_0 + _1490;
    assign _3927 = _1676 ? _3926 : _3924;
    assign _3928 = _1667 ? _3927 : _3924;
    assign _3929 = _1652 ? _3928 : _3924;
    assign _3930 = _1489 ? _3924 : _3929;
    assign _3920 = g_bitpos_0 + _1490;
    assign _3921 = g_data_left_0 ? _3920 : g_bitpos_0;
    assign _3922 = _1474 ? g_bitpos_0 : _3921;
    assign _3923 = _1703 ? _3922 : g_bitpos_0;
    assign _3924 = _1695 ? _3923 : g_bitpos_0;
    assign _3931 = _1444 ? _3930 : _3924;
    assign _3933 = _1349 ? _1136 : _3931;
    assign _243 = _3933;
    always @(posedge _326) begin
        if (_324)
            g_bitpos_0 <= _1136;
        else
            g_bitpos_0 <= _243;
    end
    always @* begin
        case (g_bitpos_0)
        0:
            _3443 <= _3435;
        1:
            _3443 <= _3436;
        2:
            _3443 <= _3437;
        3:
            _3443 <= _3438;
        4:
            _3443 <= _3439;
        5:
            _3443 <= _3440;
        6:
            _3443 <= _3441;
        default:
            _3443 <= _3442;
        endcase
    end
    assign _245 = host_lane0_crc_inv;
    assign _247 = host_lane0_init;
    assign _3986 = g_crc_0[30:0];
    assign _3988 = { _3986,
                     _1128 };
    assign _3979 = g_crc_0[31:31];
    assign _3980 = _1480 ^ _3979;
    assign _3982 = _3980 ? _252 : _2122;
    assign _3976 = g_crc_0[30:0];
    assign _3978 = { _3976,
                     _1128 };
    assign _3983 = _3978 ^ _3982;
    assign _3972 = g_cnt_0[5:0];
    assign _3973 = _3972 < _263;
    assign _3974 = ~ _3973;
    assign _3967 = g_cnt_0[15:6];
    assign _3969 = _3967 == _1140;
    assign _3970 = ~ _3969;
    assign _3966 = ~ _265;
    assign _3971 = _3966 | _3970;
    assign _3975 = _3971 | _3974;
    assign _3984 = _3975 ? _3983 : _3965;
    assign _3985 = _1667 ? _3984 : _3965;
    assign _249 = host_lane0_crc_width;
    assign _3943 = g_left_0 - _3090;
    assign _3944 = _3143 ? _3943 : _3941;
    assign _3945 = _1652 ? _3944 : _3941;
    assign _3946 = _1489 ? _3941 : _3945;
    assign _3937 = g_left_0 - _3090;
    assign _3938 = g_data_left_0 ? g_left_0 : _3937;
    assign _3939 = _1474 ? g_left_0 : _3938;
    assign _3940 = _1703 ? _3939 : g_left_0;
    assign _3941 = _1695 ? _3940 : g_left_0;
    assign _3947 = _1444 ? _3946 : _3941;
    assign _3948 = _3935 ? _249 : _3947;
    assign _3950 = _1349 ? _1259 : _3948;
    assign _250 = _3950;
    always @(posedge _326) begin
        if (_324)
            g_left_0 <= _1259;
        else
            g_left_0 <= _250;
    end
    assign _1701 = g_left_0 == _1259;
    assign _1702 = ~ _1701;
    assign _3141 = ~ g_data_left_0;
    assign _3140 = _1444 & _1652;
    assign _3142 = _3140 & _3141;
    assign _3143 = _3142 & _1702;
    assign _3989 = _3143 ? _3988 : _3985;
    assign _3990 = _1652 ? _3989 : _3965;
    assign _3991 = _1489 ? _3965 : _3990;
    assign _252 = host_lane0_poly;
    assign _3957 = g_crc_0[31:31];
    assign _3958 = _3445 ^ _3957;
    assign _3960 = _3958 ? _252 : _2122;
    assign _3954 = g_crc_0[30:0];
    assign _3956 = { _3954,
                     _1128 };
    assign _3961 = _3956 ^ _3960;
    assign _3951 = g_crc_0[30:0];
    assign _3953 = { _3951,
                     _1128 };
    assign _3962 = g_data_left_0 ? _3961 : _3953;
    assign _3963 = _1474 ? g_crc_0 : _3962;
    assign _3964 = _1703 ? _3963 : g_crc_0;
    assign _3965 = _1695 ? _3964 : g_crc_0;
    assign _3992 = _1444 ? _3991 : _3965;
    assign _3993 = _1349 ? _247 : _3992;
    assign _3995 = _1347 ? _2122 : _3993;
    assign _253 = _3995;
    always @(posedge _326) begin
        if (_324)
            g_crc_0 <= _2122;
        else
            g_crc_0 <= _253;
    end
    assign _3147 = g_crc_0[31:31];
    assign _3148 = _3147 ^ _245;
    assign _4011 = _4010 ? _4008 : g_lim_0;
    assign _4012 = g_len_cap_0 ? _4011 : g_lim_0;
    assign _254 = _4012;
    always @(posedge _326) begin
        if (_324)
            g_lim_0 <= _1285;
        else
            g_lim_0 <= _254;
    end
    assign _1664 = { _1285,
                     g_lim_0 };
    assign _256 = host_lane0_frame_bits;
    assign _3121 = g_sr_0[14:0];
    assign _3122 = { _3121,
                     _1480 };
    assign _4013 = _1652 ? _3122 : g_sr_0;
    assign _4014 = _1489 ? g_sr_0 : _4013;
    assign _4015 = _1444 ? _4014 : g_sr_0;
    assign _4017 = _1349 ? _1235 : _4015;
    assign _257 = _4017;
    always @(posedge _326) begin
        if (_324)
            g_sr_0 <= _1235;
        else
            g_sr_0 <= _257;
    end
    assign _4003 = g_sr_0[3:0];
    assign _259 = host_lane0_len_max;
    assign _4004 = _259 < _4003;
    assign _4005 = _4004 ? _259 : _4003;
    assign _4007 = { _1128,
                     _4005,
                     _1136 };
    assign _261 = host_lane0_skip;
    assign _4001 = { _2715,
                     _261 };
    assign _4008 = _4001 + _4007;
    assign _4009 = { _1285,
                     _4008 };
    assign _4010 = _4009 < _256;
    assign _4038 = _4010 ? _1955 : g_len_known_0;
    assign _263 = host_lane0_len_pos;
    assign _4024 = g_cnt_0[5:0];
    assign _4025 = _4024 == _263;
    assign _4020 = g_cnt_0[15:6];
    assign _4022 = _4020 == _1140;
    assign _265 = host_lane0_crc_resid;
    assign _4018 = ~ _265;
    assign _267 = host_lane0_len_en;
    assign _4019 = _267 & _4018;
    assign _4023 = _4019 & _4022;
    assign _4026 = _4023 & _4025;
    assign _4028 = _4026 ? _1955 : g_len_cap_0;
    assign _4029 = _1667 ? _4028 : g_len_cap_0;
    assign _4030 = _1652 ? _4029 : g_len_cap_0;
    assign _4031 = _1489 ? g_len_cap_0 : _4030;
    assign _4032 = _1444 ? _4031 : g_len_cap_0;
    assign _4034 = g_len_cap_0 ? _1128 : _4032;
    assign _4036 = _1349 ? _1128 : _4034;
    assign _268 = _4036;
    always @(posedge _326) begin
        if (_324)
            g_len_cap_0 <= _1128;
        else
            g_len_cap_0 <= _268;
    end
    assign _4039 = g_len_cap_0 ? _4038 : g_len_known_0;
    assign _4041 = _1349 ? _1128 : _4039;
    assign _269 = _4041;
    always @(posedge _326) begin
        if (_324)
            g_len_known_0 <= _1128;
        else
            g_len_known_0 <= _269;
    end
    assign _1665 = g_len_known_0 ? _1664 : _256;
    assign _4061 = g_cnt_0 + _4536;
    assign _4062 = _1667 ? _4061 : _4059;
    assign _1652 = ~ _1474;
    assign _4063 = _1652 ? _4062 : _4059;
    assign _4044 = _1489 ? _4043 : _1480;
    assign _4042 = _1703 ? _3445 : g_last_0;
    assign _4043 = _1695 ? _4042 : g_last_0;
    assign _4045 = _1444 ? _4044 : _4043;
    assign _4047 = _1349 ? _1955 : _4045;
    assign _270 = _4047;
    always @(posedge _326) begin
        if (_324)
            g_last_0 <= vdd;
        else
            g_last_0 <= _270;
    end
    assign _1485 = ~ g_last_0;
    assign _1482 = _275 == _1276;
    assign _1486 = _1482 ? _1485 : gnd;
    assign _4049 = _291 == _1276;
    assign _4050 = _4049 ? _1364 : g_prev_0;
    assign _4051 = _1444 ? _4050 : g_prev_0;
    assign _4053 = _1349 ? _1955 : _4051;
    assign _271 = _4053;
    always @(posedge _326) begin
        if (_324)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _271;
    end
    assign _1479 = _1364 == g_prev_0;
    assign _1476 = _291 == _1276;
    assign _1480 = _1476 ? _1479 : _1364;
    assign _1487 = _1480 == _1486;
    assign _1488 = ~ _1487;
    assign _1489 = _1474 & _1488;
    assign _4064 = _1489 ? _4059 : _4063;
    assign _4055 = g_cnt_0 + _4536;
    assign _4056 = g_data_left_0 ? _4055 : g_cnt_0;
    assign _4057 = _1474 ? g_cnt_0 : _4056;
    assign _4058 = _1703 ? _4057 : g_cnt_0;
    assign _4059 = _1695 ? _4058 : g_cnt_0;
    assign _4065 = _1444 ? _4064 : _4059;
    assign _4067 = _1349 ? _1235 : _4065;
    assign _272 = _4067;
    always @(posedge _326) begin
        if (_324)
            g_cnt_0 <= _1235;
        else
            g_cnt_0 <= _272;
    end
    assign g_data_left_0 = g_cnt_0 < _1665;
    assign _3444 = g_data_left_0 ? _3443 : _3148;
    assign _3445 = _1474 ? _1486 : _3444;
    assign _4073 = _3445 == g_last_0;
    assign _4071 = g_run_0 == _1136;
    assign _4072 = ~ _4071;
    assign _4074 = _4072 & _4073;
    assign _4078 = _4074 ? _4077 : _1490;
    assign _4069 = _275 == _1277;
    assign _4083 = _4069 ? _4082 : _4078;
    assign _4084 = _1703 ? _4083 : g_run_0;
    assign _4085 = _1695 ? _4084 : g_run_0;
    assign _4103 = _1444 ? _4102 : _4085;
    assign _4105 = _1349 ? _1136 : _4103;
    assign _273 = _4105;
    always @(posedge _326) begin
        if (_324)
            g_run_0 <= _1136;
        else
            g_run_0 <= _273;
    end
    assign _1473 = g_run_0 == _165;
    assign _275 = host_lane0_stuff;
    assign _1468 = _275 == _2715;
    assign _1469 = ~ _1468;
    assign _1474 = _1469 & _1473;
    assign _1696 = _1474 | g_data_left_0;
    assign _1703 = _1696 | _1702;
    assign _4119 = _1703 ? _4118 : _1955;
    assign _1686 = ~ _297;
    assign _1687 = _1351 & _1686;
    assign _1695 = _1687 & _1694;
    assign _4120 = _1695 ? _4119 : f_lane0_out;
    assign _1691 = _1417 == _1235;
    assign _1689 = _1382 == _1235;
    assign _1692 = _1410 ? _1691 : _1689;
    assign _1693 = _1378 ? vdd : _1692;
    assign _1694 = _293 ? _1442 : _1693;
    assign _4112 = ~ _1694;
    assign _4109 = _291 == _1277;
    assign _4106 = ~ _297;
    assign _4107 = _1351 & _4106;
    assign _4110 = _4107 & _4109;
    assign _4111 = _4110 & _1443;
    assign _4113 = _4111 & _4112;
    assign _4121 = _4113 ? _3213 : _4120;
    assign _4123 = _1459 ? _1955 : _4121;
    assign _4125 = _1684 ? _1955 : _4123;
    assign _4127 = _1349 ? _1955 : _4125;
    assign _4129 = _1347 ? _1955 : _4127;
    assign _276 = _4129;
    always @(posedge _326) begin
        if (_324)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _276;
    end
    assign _1457 = _1364 == f_lane0_out;
    assign _1458 = ~ _1457;
    assign _1440 = ~ _1434;
    assign _1441 = _1437 & _1440;
    always @(posedge _326) begin
        if (_324)
            _1437 <= _1128;
        else
            _1437 <= _1434;
    end
    assign _1438 = ~ _1437;
    assign _1430 = _368[7:7];
    assign _1429 = _368[6:6];
    assign _1428 = _368[5:5];
    assign _1427 = _368[4:4];
    assign _1426 = _368[3:3];
    assign _1425 = _368[2:2];
    assign _1424 = _368[1:1];
    assign _1423 = _368[0:0];
    assign _278 = host_lane0_clk_pin;
    always @* begin
        case (_278)
        0:
            _1431 <= _1423;
        1:
            _1431 <= _1424;
        2:
            _1431 <= _1425;
        3:
            _1431 <= _1426;
        4:
            _1431 <= _1427;
        5:
            _1431 <= _1428;
        6:
            _1431 <= _1429;
        default:
            _1431 <= _1430;
        endcase
    end
    always @(posedge _326) begin
        if (_324)
            _1434 <= _1128;
        else
            _1434 <= _1431;
    end
    assign _1439 = _1434 & _1438;
    assign _280 = host_lane0_clk_edge;
    assign _1442 = _280 ? _1441 : _1439;
    assign _1421 = _1406 == _1235;
    assign _1418 = _1417 == _1406;
    assign _1411 = _1382 == _1406;
    assign _1409 = ~ _1373;
    assign _1400 = _282[15:2];
    assign _1401 = { _2715,
                     _1400 };
    assign _1397 = _282[15:1];
    assign _1398 = { _1128,
                     _1397 };
    assign _1402 = _1398 + _1401;
    assign _1394 = _282[15:1];
    assign _1395 = { _1128,
                     _1394 };
    assign _1392 = _297 & _1375;
    assign _1403 = _1392 ? _1402 : _1395;
    always @(posedge _326) begin
        if (_324)
            _1406 <= _1235;
        else
            _1406 <= _1403;
    end
    assign _1407 = _1382 < _1406;
    assign _1384 = _282[15:2];
    assign _1385 = { _2715,
                     _1384 };
    always @(posedge _326) begin
        if (_324)
            _1388 <= _1235;
        else
            _1388 <= _1385;
    end
    assign _4175 = ~ _1373;
    assign _4176 = _1408 & _4175;
    assign _4177 = _4176 ? _1417 : _1382;
    assign _4179 = _1378 ? _1235 : _4177;
    assign _4181 = _4179 + _4536;
    assign _4159 = _4153 == _1195;
    assign _1413 = _282[15:1];
    assign _1414 = { _1128,
                     _1413 };
    always @(posedge _326) begin
        if (_324)
            _1417 <= _1235;
        else
            _1417 <= _1414;
    end
    assign _4155 = { gnd,
                     _1417 };
    assign _4156 = _4155 == _4153;
    assign _4149 = { gnd,
                     _282 };
    always @(posedge _326) begin
        if (_324)
            _4152 <= _1195;
        else
            _4152 <= _4149;
    end
    assign _282 = host_lane0_div_int;
    assign _4143 = { gnd,
                     _282 };
    assign _4145 = _4143 - _3783;
    always @(posedge _326) begin
        if (_324)
            _4148 <= _1195;
        else
            _4148 <= _4145;
    end
    assign _284 = host_lane0_div_frac;
    assign _4163 = { gnd,
                     _284 };
    assign _4165 = _4164[7:0];
    assign _4166 = _4161 ? _4165 : _4137;
    assign _4167 = _4134 ? _4166 : _4137;
    assign _4169 = _1349 ? _1285 : _4167;
    assign _285 = _4169;
    always @(posedge _326) begin
        if (_324)
            _4137 <= _1285;
        else
            _4137 <= _285;
    end
    assign _4162 = { gnd,
                     _4137 };
    assign _4164 = _4162 + _4163;
    assign _4170 = _4164[8:8];
    assign _4171 = _4161 ? _4170 : _4142;
    assign _4172 = _4134 ? _4171 : _4142;
    assign _4174 = _1349 ? _1128 : _4172;
    assign _286 = _4174;
    always @(posedge _326) begin
        if (_324)
            _4142 <= _1128;
        else
            _4142 <= _286;
    end
    assign _4153 = _4142 ? _4152 : _4148;
    assign _4139 = { gnd,
                     _1382 };
    assign _4154 = _4139 == _4153;
    assign _4157 = _1410 ? _4156 : _4154;
    assign _4160 = _1378 ? _4159 : _4157;
    assign _4138 = ~ _293;
    assign _4161 = _4138 & _4160;
    assign _4183 = _4161 ? _1235 : _4181;
    assign _4133 = ~ _293;
    assign _4131 = _1373 & _1371;
    assign _674 = g_mode_0 == _2091;
    assign _4130 = _1351 | _674;
    assign _4132 = _4130 | _4131;
    assign _4134 = _4132 & _4133;
    assign _4184 = _4134 ? _4183 : _1382;
    assign _4186 = _1349 ? _1235 : _4184;
    assign _287 = _4186;
    always @(posedge _326) begin
        if (_324)
            _1382 <= _1235;
        else
            _1382 <= _287;
    end
    assign _1389 = _1382 < _1388;
    assign _1390 = ~ _1389;
    assign _1379 = _1371 & _1375;
    assign _1391 = _1379 & _1390;
    assign _1408 = _1391 & _1407;
    assign _1410 = _1408 & _1409;
    assign _1419 = _1410 ? _1418 : _1411;
    assign _1375 = _291 == _1277;
    assign _1376 = ~ _1375;
    assign _1373 = g_mode_0 == _1276;
    assign _1377 = _1373 | _1376;
    assign _1370 = ~ _293;
    always @(posedge _326) begin
        if (_324)
            _1367 <= _1128;
        else
            _1367 <= _1364;
    end
    assign _1360 = _368[7:7];
    assign _1359 = _368[6:6];
    assign _1358 = _368[5:5];
    assign _1357 = _368[4:4];
    assign _1356 = _368[3:3];
    assign _1355 = _368[2:2];
    assign _1354 = _368[1:1];
    assign _1353 = _368[0:0];
    assign _289 = host_lane0_data_pin;
    always @* begin
        case (_289)
        0:
            _1361 <= _1353;
        1:
            _1361 <= _1354;
        2:
            _1361 <= _1355;
        3:
            _1361 <= _1356;
        4:
            _1361 <= _1357;
        5:
            _1361 <= _1358;
        6:
            _1361 <= _1359;
        default:
            _1361 <= _1360;
        endcase
    end
    always @(posedge _326) begin
        if (_324)
            _1364 <= _1128;
        else
            _1364 <= _1361;
    end
    assign _1368 = _1364 ^ _1367;
    assign _1369 = _297 & _1368;
    assign _1371 = _1369 & _1370;
    assign _1378 = _1371 & _1377;
    assign _1422 = _1378 ? _1421 : _1419;
    assign _1443 = _293 ? _1442 : _1422;
    assign _291 = host_lane0_code;
    assign _1451 = _291 == _1277;
    assign _1452 = ~ _1451;
    assign _293 = host_lane0_clk_pin_en;
    assign _1448 = ~ _293;
    assign _295 = host_lane0_readback;
    assign _297 = host_lane0_dir;
    assign _1445 = ~ _297;
    assign _1446 = _1351 & _1445;
    assign _1447 = _1446 & _295;
    assign _1449 = _1447 & _1448;
    assign _1453 = _1449 & _1452;
    assign _1454 = _1453 & _1443;
    assign _1459 = _1454 & _1458;
    assign _4198 = _1459 ? _2715 : _4196;
    assign _4250 = _1444 ? _4249 : _4198;
    assign _1684 = _298 == _1463;
    assign _4252 = _1684 ? _2715 : _4250;
    assign _3935 = _298 == _1995;
    assign _4259 = _3935 ? _4258 : _4252;
    assign _1349 = _298 == _1490;
    assign _4265 = _1349 ? _4264 : _4259;
    assign _2765 = _773[90:88];
    assign _2764 = _767[90:88];
    assign _2763 = _761[90:88];
    assign _2762 = _364[90:88];
    always @* begin
        case (f_winner)
        0:
            _2766 <= _2762;
        1:
            _2766 <= _2763;
        2:
            _2766 <= _2764;
        default:
            _2766 <= _2765;
        endcase
    end
    assign _2758 = _773[87:87];
    assign _2757 = _767[87:87];
    assign _2756 = _761[87:87];
    assign _2755 = _364[87:87];
    always @* begin
        case (f_winner)
        0:
            _2759 <= _2755;
        1:
            _2759 <= _2756;
        2:
            _2759 <= _2757;
        default:
            _2759 <= _2758;
        endcase
    end
    assign _4187 = ~ _2759;
    assign _4188 = _1252 & _4187;
    assign _4190 = _4188 ? _2766 : _1136;
    assign _298 = _4190;
    assign _1346 = _298 == _1333;
    assign _1347 = _1346 | _333;
    assign _4267 = _1347 ? _2715 : _4265;
    assign _299 = _4267;
    always @(posedge _326) begin
        if (_324)
            g_mode_0 <= _2715;
        else
            g_mode_0 <= _299;
    end
    assign _1351 = g_mode_0 == _1277;
    assign _1352 = _1351 & _297;
    assign _1444 = _1352 & _1443;
    assign _1653 = _1444 & _1652;
    assign _1667 = _1653 & g_data_left_0;
    assign _1676 = _1667 & _1675;
    assign _1682 = _1676 & _1681;
    assign _1718 = _1682 | _1717;
    assign _3197 = _1718 | _1820;
    assign _301 = host_rx_to_tx;
    assign _3198 = _301 & _3197;
    assign _302 = _3198;
    assign _3225 = _302 | _3224;
    assign _3227 = _3225 & _3226;
    assign _4268 = _3227 ^ _3906;
    assign _4274 = _4268 ? _4273 : _303;
    always @(posedge _326) begin
        if (_324)
            _4277 <= _1259;
        else
            _4277 <= _4274;
    end
    assign _303 = _4277;
    assign _660 = _303 == _1259;
    assign _4279 = _660 ? _1283 : _3421;
    assign _1926 = _756[28:27];
    assign _1924 = _773[95:94];
    assign _1923 = _767[95:94];
    assign _1922 = _761[95:94];
    assign _1921 = _364[95:94];
    always @* begin
        case (f_winner)
        0:
            _1925 <= _1921;
        1:
            _1925 <= _1922;
        2:
            _1925 <= _1923;
        default:
            _1925 <= _1924;
        endcase
    end
    assign _1927 = _1854 ? _1926 : _1925;
    always @* begin
        case (_1927)
        0:
            _4291 <= _653;
        1:
            _4291 <= _4279;
        2:
            _4291 <= _4288;
        default:
            _4291 <= _4290;
        endcase
    end
    assign _4292 = _1855 ? _4291 : _653;
    assign _304 = _4292;
    always @(posedge _326) begin
        if (_324)
            _653 <= _1285;
        else
            _653 <= _304;
    end
    assign _654 = _653[0:0];
    assign _4303 = 8'b00001000;
    assign _4302 = 8'b00000111;
    assign _4301 = _648 - _1742;
    assign _4298 = _756[30:29];
    assign _773 = _363[511:400];
    assign _4296 = _773[99:98];
    assign _767 = _363[399:288];
    assign _4295 = _767[99:98];
    assign _4294 = _761[99:98];
    assign _4293 = _364[99:98];
    always @* begin
        case (f_winner)
        0:
            _4297 <= _4293;
        1:
            _4297 <= _4294;
        2:
            _4297 <= _4295;
        default:
            _4297 <= _4296;
        endcase
    end
    assign _4299 = _1854 ? _4298 : _4297;
    always @* begin
        case (_4299)
        0:
            _4304 <= _648;
        1:
            _4304 <= _4301;
        2:
            _4304 <= _4302;
        default:
            _4304 <= _4303;
        endcase
    end
    assign _4305 = _1855 ? _4304 : _648;
    assign _305 = _4305;
    always @(posedge _326) begin
        if (_324)
            _648 <= _1285;
        else
            _648 <= _305;
    end
    assign _650 = _648 == _1285;
    assign _878 = _761[61:58];
    always @* begin
        case (_878)
        0:
            _879 <= vdd;
        1:
            _879 <= _650;
        2:
            _879 <= _654;
        3:
            _879 <= _658;
        4:
            _879 <= _660;
        5:
            _879 <= _662;
        6:
            _879 <= _666;
        7:
            _879 <= _669;
        8:
            _879 <= _674;
        9:
            _879 <= _677;
        10:
            _879 <= _680;
        11:
            _879 <= _683;
        12:
            _879 <= _688;
        13:
            _879 <= _691;
        14:
            _879 <= _694;
        default:
            _879 <= _697;
        endcase
    end
    assign _881 = _879 ^ _880;
    assign _873 = _761[57:42];
    assign _875 = _873 == _1125;
    assign _864 = _810[57:42];
    assign _865 = { gnd,
                    _864 };
    assign _866 = _865 + _853;
    always @(posedge _326) begin
        if (_324)
            _869 <= _1195;
        else
            _869 <= _866;
    end
    assign _870 = _869 < _809;
    assign _871 = ~ _870;
    assign _860 = _761[41:26];
    assign _862 = _860 == _1235;
    assign _608 = _604 + _1490;
    assign _4320 = _604 + _1490;
    assign _4316 = _604 == _2496;
    assign _4317 = ~ _4316;
    assign _4314 = _384[0:0];
    assign _4318 = _4314 & _4317;
    assign _4321 = _4318 ? _4320 : _604;
    assign _4311 = _384[0:0];
    assign _4312 = ~ _4311;
    assign _4310 = f_chg_now[0:0];
    assign _4313 = _4310 & _4312;
    assign _4323 = _4313 ? _1490 : _4321;
    assign _4307 = _348 == _1277;
    assign _4309 = _4307 ? _1136 : _604;
    assign _4306 = _348 == _1276;
    assign _4324 = _4306 ? _4323 : _4309;
    assign _306 = _4324;
    always @(posedge _326) begin
        if (_324)
            _604 <= _1136;
        else
            _604 <= _306;
    end
    assign _606 = _604 == _2496;
    assign _609 = _606 ? _604 : _608;
    assign _599 = _384[0:0];
    assign _600 = ~ _599;
    assign _598 = f_chg_now[0:0];
    assign _601 = _598 & _600;
    assign _611 = _601 ? _1490 : _609;
    assign _595 = f_changed_all[0:0];
    assign _596 = f_in_fetch & _595;
    assign _612 = _596 ? _611 : _1136;
    assign _844 = _814[0:0];
    assign _846 = _844 ? _612 : _1136;
    assign _587 = _583 + _1490;
    assign _4339 = _583 + _1490;
    assign _4335 = _583 == _2496;
    assign _4336 = ~ _4335;
    assign _4333 = _384[1:1];
    assign _4337 = _4333 & _4336;
    assign _4340 = _4337 ? _4339 : _583;
    assign _4330 = _384[1:1];
    assign _4331 = ~ _4330;
    assign _4329 = f_chg_now[1:1];
    assign _4332 = _4329 & _4331;
    assign _4342 = _4332 ? _1490 : _4340;
    assign _4326 = _348 == _1277;
    assign _4328 = _4326 ? _1136 : _583;
    assign _4325 = _348 == _1276;
    assign _4343 = _4325 ? _4342 : _4328;
    assign _307 = _4343;
    always @(posedge _326) begin
        if (_324)
            _583 <= _1136;
        else
            _583 <= _307;
    end
    assign _585 = _583 == _2496;
    assign _588 = _585 ? _583 : _587;
    assign _578 = _384[1:1];
    assign _579 = ~ _578;
    assign _577 = f_chg_now[1:1];
    assign _580 = _577 & _579;
    assign _590 = _580 ? _1490 : _588;
    assign _574 = f_changed_all[1:1];
    assign _575 = f_in_fetch & _574;
    assign _591 = _575 ? _590 : _1136;
    assign _841 = _814[1:1];
    assign _843 = _841 ? _591 : _1136;
    assign _847 = _843 < _846;
    assign _848 = _847 ? _846 : _843;
    assign _564 = _560 + _1490;
    assign _4358 = _560 + _1490;
    assign _4354 = _560 == _2496;
    assign _4355 = ~ _4354;
    assign _4352 = _384[2:2];
    assign _4356 = _4352 & _4355;
    assign _4359 = _4356 ? _4358 : _560;
    assign _4349 = _384[2:2];
    assign _4350 = ~ _4349;
    assign _4348 = f_chg_now[2:2];
    assign _4351 = _4348 & _4350;
    assign _4361 = _4351 ? _1490 : _4359;
    assign _4345 = _348 == _1277;
    assign _4347 = _4345 ? _1136 : _560;
    assign _4344 = _348 == _1276;
    assign _4362 = _4344 ? _4361 : _4347;
    assign _308 = _4362;
    always @(posedge _326) begin
        if (_324)
            _560 <= _1136;
        else
            _560 <= _308;
    end
    assign _562 = _560 == _2496;
    assign _565 = _562 ? _560 : _564;
    assign _555 = _384[2:2];
    assign _556 = ~ _555;
    assign _554 = f_chg_now[2:2];
    assign _557 = _554 & _556;
    assign _567 = _557 ? _1490 : _565;
    assign _551 = f_changed_all[2:2];
    assign _552 = f_in_fetch & _551;
    assign _568 = _552 ? _567 : _1136;
    assign _836 = _814[2:2];
    assign _838 = _836 ? _568 : _1136;
    assign _543 = _539 + _1490;
    assign _4377 = _539 + _1490;
    assign _4373 = _539 == _2496;
    assign _4374 = ~ _4373;
    assign _4371 = _384[3:3];
    assign _4375 = _4371 & _4374;
    assign _4378 = _4375 ? _4377 : _539;
    assign _4368 = _384[3:3];
    assign _4369 = ~ _4368;
    assign _4367 = f_chg_now[3:3];
    assign _4370 = _4367 & _4369;
    assign _4380 = _4370 ? _1490 : _4378;
    assign _4364 = _348 == _1277;
    assign _4366 = _4364 ? _1136 : _539;
    assign _4363 = _348 == _1276;
    assign _4381 = _4363 ? _4380 : _4366;
    assign _309 = _4381;
    always @(posedge _326) begin
        if (_324)
            _539 <= _1136;
        else
            _539 <= _309;
    end
    assign _541 = _539 == _2496;
    assign _544 = _541 ? _539 : _543;
    assign _534 = _384[3:3];
    assign _535 = ~ _534;
    assign _533 = f_chg_now[3:3];
    assign _536 = _533 & _535;
    assign _546 = _536 ? _1490 : _544;
    assign _530 = f_changed_all[3:3];
    assign _531 = f_in_fetch & _530;
    assign _547 = _531 ? _546 : _1136;
    assign _833 = _814[3:3];
    assign _835 = _833 ? _547 : _1136;
    assign _839 = _835 < _838;
    assign _840 = _839 ? _838 : _835;
    assign _849 = _840 < _848;
    assign _850 = _849 ? _848 : _840;
    assign _518 = _514 + _1490;
    assign _4396 = _514 + _1490;
    assign _4392 = _514 == _2496;
    assign _4393 = ~ _4392;
    assign _4390 = _384[4:4];
    assign _4394 = _4390 & _4393;
    assign _4397 = _4394 ? _4396 : _514;
    assign _4387 = _384[4:4];
    assign _4388 = ~ _4387;
    assign _4386 = f_chg_now[4:4];
    assign _4389 = _4386 & _4388;
    assign _4399 = _4389 ? _1490 : _4397;
    assign _4383 = _348 == _1277;
    assign _4385 = _4383 ? _1136 : _514;
    assign _4382 = _348 == _1276;
    assign _4400 = _4382 ? _4399 : _4385;
    assign _310 = _4400;
    always @(posedge _326) begin
        if (_324)
            _514 <= _1136;
        else
            _514 <= _310;
    end
    assign _516 = _514 == _2496;
    assign _519 = _516 ? _514 : _518;
    assign _509 = _384[4:4];
    assign _510 = ~ _509;
    assign _508 = f_chg_now[4:4];
    assign _511 = _508 & _510;
    assign _521 = _511 ? _1490 : _519;
    assign _505 = f_changed_all[4:4];
    assign _506 = f_in_fetch & _505;
    assign _522 = _506 ? _521 : _1136;
    assign _826 = _814[4:4];
    assign _828 = _826 ? _522 : _1136;
    assign _497 = _493 + _1490;
    assign _4415 = _493 + _1490;
    assign _4411 = _493 == _2496;
    assign _4412 = ~ _4411;
    assign _4409 = _384[5:5];
    assign _4413 = _4409 & _4412;
    assign _4416 = _4413 ? _4415 : _493;
    assign _4406 = _384[5:5];
    assign _4407 = ~ _4406;
    assign _4405 = f_chg_now[5:5];
    assign _4408 = _4405 & _4407;
    assign _4418 = _4408 ? _1490 : _4416;
    assign _4402 = _348 == _1277;
    assign _4404 = _4402 ? _1136 : _493;
    assign _4401 = _348 == _1276;
    assign _4419 = _4401 ? _4418 : _4404;
    assign _311 = _4419;
    always @(posedge _326) begin
        if (_324)
            _493 <= _1136;
        else
            _493 <= _311;
    end
    assign _495 = _493 == _2496;
    assign _498 = _495 ? _493 : _497;
    assign _488 = _384[5:5];
    assign _489 = ~ _488;
    assign _487 = f_chg_now[5:5];
    assign _490 = _487 & _489;
    assign _500 = _490 ? _1490 : _498;
    assign _484 = f_changed_all[5:5];
    assign _485 = f_in_fetch & _484;
    assign _501 = _485 ? _500 : _1136;
    assign _823 = _814[5:5];
    assign _825 = _823 ? _501 : _1136;
    assign _829 = _825 < _828;
    assign _830 = _829 ? _828 : _825;
    assign _474 = _470 + _1490;
    assign _4434 = _470 + _1490;
    assign _4430 = _470 == _2496;
    assign _4431 = ~ _4430;
    assign _4428 = _384[6:6];
    assign _4432 = _4428 & _4431;
    assign _4435 = _4432 ? _4434 : _470;
    assign _4425 = _384[6:6];
    assign _4426 = ~ _4425;
    assign _4424 = f_chg_now[6:6];
    assign _4427 = _4424 & _4426;
    assign _4437 = _4427 ? _1490 : _4435;
    assign _4421 = _348 == _1277;
    assign _4423 = _4421 ? _1136 : _470;
    assign _4420 = _348 == _1276;
    assign _4438 = _4420 ? _4437 : _4423;
    assign _312 = _4438;
    always @(posedge _326) begin
        if (_324)
            _470 <= _1136;
        else
            _470 <= _312;
    end
    assign _472 = _470 == _2496;
    assign _475 = _472 ? _470 : _474;
    assign _465 = _384[6:6];
    assign _466 = ~ _465;
    assign _464 = f_chg_now[6:6];
    assign _467 = _464 & _466;
    assign _477 = _467 ? _1490 : _475;
    assign _461 = f_changed_all[6:6];
    assign _462 = f_in_fetch & _461;
    assign _478 = _462 ? _477 : _1136;
    assign _818 = _814[6:6];
    assign _820 = _818 ? _478 : _1136;
    assign _453 = _449 + _1490;
    assign _4453 = _449 + _1490;
    assign _4449 = _449 == _2496;
    assign _4450 = ~ _4449;
    assign _4447 = _384[7:7];
    assign _4451 = _4447 & _4450;
    assign _4454 = _4451 ? _4453 : _449;
    assign _4444 = _384[7:7];
    assign _4445 = ~ _4444;
    assign _4443 = f_chg_now[7:7];
    assign _4446 = _4443 & _4445;
    assign _4456 = _4446 ? _1490 : _4454;
    assign _4440 = _348 == _1277;
    assign _4442 = _4440 ? _1136 : _449;
    assign _4439 = _348 == _1276;
    assign _4457 = _4439 ? _4456 : _4442;
    assign _313 = _4457;
    always @(posedge _326) begin
        if (_324)
            _449 <= _1136;
        else
            _449 <= _313;
    end
    assign _451 = _449 == _2496;
    assign _454 = _451 ? _449 : _453;
    assign _444 = _384[7:7];
    assign _445 = ~ _444;
    assign _443 = f_chg_now[7:7];
    assign _446 = _443 & _445;
    assign _456 = _446 ? _1490 : _454;
    assign _440 = f_changed_all[7:7];
    assign _441 = f_in_fetch & _440;
    assign _457 = _441 ? _456 : _1136;
    assign _814 = _810[23:16];
    assign _815 = _814[7:7];
    assign _817 = _815 ? _457 : _1136;
    assign _821 = _817 < _820;
    assign _822 = _821 ? _820 : _817;
    assign _831 = _822 < _830;
    assign _832 = _831 ? _830 : _822;
    assign _851 = _832 < _850;
    assign _852 = _851 ? _850 : _832;
    assign _853 = { _1179,
                    _852 };
    assign _4460 = _415 == _1490;
    assign _4461 = _4460 ? _318 : _362;
    assign _4458 = _348 == _1276;
    assign _4462 = _4458 ? _4461 : _362;
    assign _314 = _4462;
    always @(posedge _326) begin
        if (_324)
            _362 <= _352;
        else
            _362 <= _314;
    end
    assign _429 = _415 == _1490;
    assign _430 = f_in_fetch & _429;
    assign _431 = _430 ? _318 : _362;
    assign _4465 = _415 == _1463;
    assign _4466 = _4465 ? _318 : _359;
    assign _4463 = _348 == _1276;
    assign _4467 = _4463 ? _4466 : _359;
    assign _315 = _4467;
    always @(posedge _326) begin
        if (_324)
            _359 <= _352;
        else
            _359 <= _315;
    end
    assign _425 = _415 == _1463;
    assign _426 = f_in_fetch & _425;
    assign _427 = _426 ? _318 : _359;
    assign _4470 = _415 == _1995;
    assign _4471 = _4470 ? _318 : _356;
    assign _4468 = _348 == _1276;
    assign _4472 = _4468 ? _4471 : _356;
    assign _316 = _4472;
    always @(posedge _326) begin
        if (_324)
            _356 <= _352;
        else
            _356 <= _316;
    end
    assign _421 = _415 == _1995;
    assign _422 = f_in_fetch & _421;
    assign _423 = _422 ? _318 : _356;
    assign _318 = ram_rec_rdata;
    assign _417 = _415 == _1333;
    assign _418 = f_in_fetch & _417;
    assign _419 = _418 ? _318 : _353;
    assign _432 = { _419,
                    _423,
                    _427,
                    _431 };
    assign _810 = _432[287:176];
    assign _811 = _810[41:26];
    assign _812 = { gnd,
                    _811 };
    assign _854 = _812 + _853;
    always @(posedge _326) begin
        if (_324)
            _857 <= _1195;
        else
            _857 <= _854;
    end
    assign gnd = 1'b0;
    assign _809 = { gnd,
                    _806 };
    assign _858 = _809 < _857;
    assign _859 = ~ _858;
    assign _863 = _859 | _862;
    assign _872 = _863 & _871;
    assign _4500 = _405 + _4536;
    assign _4496 = _405 == _1125;
    assign _4497 = ~ _4496;
    assign _4498 = _4494 & _4497;
    assign _4501 = _4498 ? _4500 : _405;
    assign _4480 = _4479[2:2];
    assign _4481 = _1855 & _4480;
    assign _4503 = _4481 ? _1235 : _4501;
    assign _4505 = _2023 ? _1235 : _4503;
    assign _319 = _4505;
    always @(posedge _326) begin
        if (_324)
            _405 <= _1235;
        else
            _405 <= _319;
    end
    assign _4517 = _402 + _4536;
    assign _4513 = _402 == _1125;
    assign _4514 = ~ _4513;
    assign _4492 = 9'b111111111;
    assign _4493 = _4485 == _4492;
    assign _4490 = 6'b111111;
    assign _4489 = _4485[5:0];
    assign _4491 = _4489 == _4490;
    assign _4484 = 9'b000000000;
    assign _4506 = 9'b000000001;
    assign _4507 = _4485 + _4506;
    assign _4509 = _2023 ? _4484 : _4507;
    assign _320 = _4509;
    always @(posedge _326) begin
        if (_324)
            _4485 <= _4484;
        else
            _4485 <= _320;
    end
    assign _4486 = _4485[2:0];
    assign _4488 = _4486 == _2496;
    assign _4482 = _756[63:62];
    always @* begin
        case (_4482)
        0:
            _4494 <= vdd;
        1:
            _4494 <= _4488;
        2:
            _4494 <= _4491;
        default:
            _4494 <= _4493;
        endcase
    end
    assign _4515 = _4494 & _4514;
    assign _4518 = _4515 ? _4517 : _402;
    assign _4510 = _4479[1:1];
    assign _4511 = _1855 & _4510;
    assign _4520 = _4511 ? _1235 : _4518;
    assign _4522 = _2023 ? _1235 : _4520;
    assign _321 = _4522;
    always @(posedge _326) begin
        if (_324)
            _402 <= _1235;
        else
            _402 <= _321;
    end
    assign _805 = _761[25:24];
    always @* begin
        case (_805)
        0:
            _806 <= _399;
        1:
            _806 <= _402;
        2:
            _806 <= _405;
        default:
            _806 <= _405;
        endcase
    end
    assign _808 = _806 == _1125;
    assign _876 = _808 ? _875 : _872;
    always @(posedge _326) begin
        if (_324)
            _387 <= _1285;
        else
            _387 <= _371;
    end
    assign f_chg_now = _371 ^ _387;
    assign _4524 = _348 == _1277;
    assign _4526 = _4524 ? _1285 : _384;
    assign _4523 = _348 == _1276;
    assign _4527 = _4523 ? f_changed_all : _4526;
    assign _4529 = _2023 ? _1285 : _4527;
    assign _322 = _4529;
    always @(posedge _326) begin
        if (_324)
            _384 <= _1285;
        else
            _384 <= _322;
    end
    assign f_changed_all = _384 | f_chg_now;
    assign _799 = f_changed_all & f_chgmask1;
    assign _801 = _799 == _1285;
    assign _802 = ~ _801;
    assign f_chgmask1 = _761[23:16];
    assign _798 = f_chgmask1 == _1285;
    assign _803 = _798 | _802;
    assign _792 = _761[7:0];
    assign _790 = _761[15:8];
    assign vdd = 1'b1;
    assign _324 = clear;
    assign _326 = clock;
    assign _328 = pins_in;
    always @(posedge _326) begin
        if (_324)
            _368 <= _1285;
        else
            _368 <= _328;
    end
    always @(posedge _326) begin
        if (_324)
            _371 <= _1285;
        else
            _371 <= _368;
    end
    assign _791 = _371 ^ _790;
    assign _793 = _791 & _792;
    assign _795 = _793 == _1285;
    assign _761 = _363[287:176];
    assign f_valid1 = _761[111:111];
    assign _796 = f_valid1 & _795;
    assign _804 = _796 & _803;
    assign _877 = _804 & _876;
    assign _882 = _877 & _881;
    assign _921 = _882 & _920;
    assign _922 = f_in_eval & _921;
    assign _926 = _922 & _925;
    assign f_fire1 = _926 & _788;
    assign _1070 = f_fire1 ? _1276 : _1068;
    assign f_winner = f_fire0 ? _2715 : _1070;
    always @* begin
        case (f_winner)
        0:
            _4477 <= _4473;
        1:
            _4477 <= _4474;
        2:
            _4477 <= _4475;
        default:
            _4477 <= _4476;
        endcase
    end
    assign _4479 = _1854 ? _4478 : _4477;
    assign _4530 = _4479[0:0];
    assign _1853 = _415 == _1333;
    assign f_in_fetch = _348 == _1276;
    assign _1854 = f_in_fetch & _1853;
    assign _1855 = _1854 | _1252;
    assign _4531 = _1855 & _4530;
    assign _4540 = _4531 ? _1235 : _4538;
    assign _4542 = _2023 ? _1235 : _4540;
    assign _329 = _4542;
    always @(posedge _326) begin
        if (_324)
            _399 <= _1235;
        else
            _399 <= _329;
    end
    assign _2071 = _756[33:32];
    always @* begin
        case (_2071)
        0:
            _2072 <= _399;
        1:
            _2072 <= _402;
        2:
            _2072 <= _405;
        default:
            _2072 <= _405;
        endcase
    end
    assign _2070 = _756[49:34];
    assign _2073 = _2070 < _2072;
    assign _756 = _363[63:0];
    assign _2068 = _756[31:31];
    assign _2066 = ~ _1252;
    assign _2067 = f_in_eval & _2066;
    assign _2069 = _2067 & _2068;
    assign _2074 = _2069 & _2073;
    assign _2079 = _2074 & _2078;
    assign _2087 = _2079 | f_unexp_now;
    assign f_viol_now = _2087 | f_amb_now;
    assign _4548 = f_viol_now ? _4547 : _415;
    assign _4551 = _1252 ? _4550 : _4548;
    assign _4544 = _348 == _1277;
    assign _4552 = _4544 ? _4551 : _415;
    assign _4543 = _348 == _1276;
    assign _4555 = _4543 ? _4554 : _4552;
    assign _4557 = _2023 ? _1136 : _4555;
    assign _330 = _4557;
    always @(posedge _326) begin
        if (_324)
            _415 <= _1136;
        else
            _415 <= _330;
    end
    assign _4560 = _415 == _1333;
    assign _4561 = _4560 ? _318 : _353;
    assign _4558 = _348 == _1276;
    assign _4562 = _4558 ? _4561 : _353;
    assign _331 = _4562;
    always @(posedge _326) begin
        if (_324)
            _353 <= _352;
        else
            _353 <= _331;
    end
    assign _363 = { _353,
                    _356,
                    _359,
                    _362 };
    assign _364 = _363[175:64];
    assign f_valid0 = _364[111:111];
    assign _378 = f_valid0 & _377;
    assign _395 = _378 & _394;
    assign _644 = _395 & _643;
    assign _701 = _644 & _700;
    assign _745 = _701 & _744;
    assign f_in_eval = _348 == _1277;
    assign _746 = f_in_eval & _745;
    assign _755 = _746 & _754;
    assign f_fire0 = _755 & _788;
    assign _1156 = f_fire0 | f_fire1;
    assign _1157 = _1156 | f_fire2;
    assign _1252 = _1157 | f_fire3;
    assign _4581 = _1252 ? _4580 : _4578;
    assign _4566 = _348 == _2091;
    assign _4568 = _4566 ? _2715 : _348;
    assign _4564 = _348 == _1277;
    assign _4582 = _4564 ? _4581 : _4568;
    assign _4563 = _348 == _1276;
    assign _4585 = _4563 ? _4584 : _4582;
    assign _333 = host_stop;
    assign _4587 = _333 ? _2715 : _4585;
    assign _4589 = _2023 ? _1276 : _4587;
    assign _334 = _4589;
    always @(posedge _326) begin
        if (_324)
            _348 <= _2715;
        else
            _348 <= _334;
    end
    assign _1310 = _348 == _2715;
    assign _336 = host_verify;
    assign _2872 = _336 & _1310;
    assign _2874 = _2872 & _2873;
    assign _4591 = _2874 ? _1955 : f_sweeping;
    assign _4601 = f_sweeping ? _4600 : _4591;
    assign _337 = _4601;
    always @(posedge _326) begin
        if (_324)
            f_sweeping <= _1128;
        else
            f_sweeping <= _337;
    end
    assign _4613 = f_sweeping ? _4612 : _4606;
    assign _338 = _4613;
    always @(posedge _326) begin
        if (_324)
            f_image_valid <= _1128;
        else
            f_image_valid <= _338;
    end
    assign _340 = host_start;
    assign _2023 = _340 & f_image_valid;
    assign _4637 = _2023 ? _1285 : _4635;
    assign _341 = _4637;
    always @(posedge _326) begin
        if (_324)
            f_pout <= _1285;
        else
            f_pout <= _341;
    end
    assign _2797 = f_pout[7:7];
    assign _343 = host_pin_src;
    assign _2793 = _343[23:21];
    always @* begin
        case (_2793)
        0:
            _2804 <= _2797;
        1:
            _2804 <= f_lane0_out;
        2:
            _2804 <= _2798;
        3:
            _2804 <= _2799;
        4:
            _2804 <= _2801;
        5:
            _2804 <= f_lane1_out;
        6:
            _2804 <= _2802;
        default:
            _2804 <= _2803;
        endcase
    end
    assign _2868 = { _2804,
                     _2813,
                     _2822,
                     _2831,
                     _2840,
                     _2849,
                     _2858,
                     _2867 };
    assign _4639 = _2868 & _4638;
    assign pins_out = _4639;
    assign pins_oe = _2871;
    assign st_running = _2728;
    assign st_in_entry = f_in_fetch;
    assign st_cur_loc = _1260;
    assign st_accepting = _2727;
    assign st_taken = _2725;
    assign st_taken_edge = _2722;
    assign st_viol = _2719;
    assign st_viol_kind = _2716;
    assign st_timestamp = ts_reg;
    assign st_tx_full = _1720;
    assign st_tx_empty = _660;
    assign st_rx_data = _2711;
    assign st_rx_empty = _2502;
    assign st_vlog_data = _2500;
    assign st_vlog_empty = _2115;
    assign st_cov_rdata = _2123;
    assign st_irq = _2119;
    assign st_halted_viol = _2052;
    assign st_rx_overflow = _2045;
    assign st_vlog_overflow = _2033;
    assign st_cov_overrun = _2026;
    assign st_host_err = _2008;
    assign st_host_err_cause = _2013;
    assign st_lane_active = _1964;
    assign st_image_valid = f_image_valid;
    assign st_verify_busy = f_sweeping;
    assign st_tx_collision = _1954;
    assign st_drops = _1920;
    assign st_lane_status = _1651;
    assign ram_rec_addr = _1344;
    assign ram_rec_re = _1336;
    assign ram_rec_we = f_store_we;
    assign ram_rec_wdata = _17;
    assign ram_cov_addr = _1329;
    assign ram_cov_re = _1324;
    assign ram_cov_we = _1321;
    assign ram_cov_wdata = _1308;

endmodule
