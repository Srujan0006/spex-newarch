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
    wire [7:0] _1888;
    wire _1884;
    wire _1885;
    wire _1878;
    wire _1879;
    wire _1886;
    wire [7:0] _1889;
    wire [7:0] _1891;
    wire [7:0] _29;
    reg [7:0] _1882;
    wire [7:0] _1903;
    wire _1899;
    wire _1900;
    wire _1901;
    wire [7:0] _1904;
    wire [7:0] _1906;
    wire [7:0] _30;
    reg [7:0] _1897;
    wire [7:0] _1919;
    wire _1915;
    wire _1916;
    wire _1917;
    wire [7:0] _1920;
    wire _32;
    wire [7:0] _1922;
    wire [7:0] _33;
    reg [7:0] _1913;
    wire [39:0] _1923;
    wire _1958;
    wire _1936;
    wire _1954;
    wire _1959;
    wire _1961;
    wire _35;
    reg _1957;
    wire [1:0] _1967;
    wire [2:0] _2017;
    wire [2:0] _2019;
    wire [2:0] _40;
    reg [2:0] _2016;
    wire _2012;
    wire [2:0] _2002;
    wire [2:0] _1998;
    wire [2:0] _1999;
    wire [2:0] _2003;
    wire [2:0] _1995;
    wire [2:0] _1994;
    wire [2:0] _1996;
    wire [2:0] _2004;
    wire _1990;
    wire _1987;
    wire _1988;
    wire _1989;
    wire _1991;
    wire _1983;
    wire _1984;
    wire _1965;
    wire _1980;
    wire _1981;
    wire _1966;
    wire [1:0] _43;
    wire _1978;
    wire _1979;
    wire _1982;
    wire _1985;
    wire _44;
    reg _1269;
    wire _1974;
    wire _1973;
    wire _1975;
    wire _1971;
    wire _46;
    wire _48;
    wire _1970;
    wire _1972;
    wire _1976;
    wire _1968;
    wire _1969;
    wire _1977;
    wire _1986;
    wire _1992;
    wire [2:0] _2005;
    wire _2007;
    wire _2008;
    wire _2013;
    wire _2021;
    wire _50;
    wire _2023;
    wire _51;
    reg _2011;
    wire [7:0] _53;
    reg [7:0] _1264;
    wire [7:0] _1261;
    wire _1908;
    wire _1909;
    wire _2024;
    wire _2025;
    wire _54;
    reg _1256;
    wire _56;
    wire _1253;
    wire _1907;
    wire _1910;
    wire _2031;
    wire _2033;
    wire _57;
    reg _2029;
    wire _1894;
    wire _2038;
    wire _2040;
    wire _59;
    reg _2036;
    wire _2044;
    wire _1876;
    wire _1869;
    wire _1877;
    wire _1821;
    wire _1817;
    wire _1822;
    wire _2041;
    wire _61;
    wire _2042;
    wire _2043;
    wire _2045;
    wire _2050;
    wire _2052;
    wire _62;
    reg _2048;
    wire _2056;
    wire _2057;
    wire _2062;
    wire _66;
    wire _2064;
    wire _2066;
    wire _67;
    reg _2060;
    wire _2095;
    wire _2097;
    wire _2093;
    wire _2099;
    wire _2100;
    wire _2101;
    wire _2068;
    wire _2102;
    wire _2104;
    wire _68;
    reg _2055;
    wire _2119;
    wire [4:0] _70;
    wire [5:0] _2112;
    wire _2113;
    wire _2114;
    wire _72;
    wire _2115;
    wire [4:0] _2107;
    wire [4:0] _2105;
    wire [4:0] _74;
    wire _2106;
    wire [4:0] _2108;
    wire [5:0] _2109;
    wire _2110;
    wire _2111;
    wire _2116;
    wire _2120;
    wire _2121;
    wire _2122;
    wire [31:0] _77;
    wire [31:0] _2125;
    wire _2123;
    wire _2124;
    wire [31:0] _2126;
    wire [2:0] _2499;
    wire _2500;
    wire _2501;
    wire [47:0] _2498;
    reg [47:0] _2502;
    wire _2494;
    wire _2495;
    reg [47:0] _2496;
    wire _2488;
    wire _2489;
    reg [47:0] _2490;
    wire _2482;
    wire _2483;
    reg [47:0] _2484;
    wire _2476;
    wire _2477;
    reg [47:0] _2478;
    wire _2470;
    wire _2471;
    reg [47:0] _2472;
    wire _2464;
    wire _2465;
    reg [47:0] _2466;
    wire [2:0] _2133;
    wire [2:0] _2134;
    wire [2:0] _80;
    reg [2:0] _2131;
    wire _2458;
    wire _2459;
    wire [2:0] _2425;
    wire [28:0] _2142;
    wire [28:0] _2141;
    wire [28:0] _2144;
    wire [28:0] _2145;
    wire [2:0] _2138;
    wire _2140;
    wire [28:0] _2146;
    wire [28:0] _81;
    reg [28:0] ts_hi_m1;
    wire [28:0] _2423;
    wire [2:0] _2164;
    wire _2160;
    wire _2161;
    wire _2158;
    wire _2162;
    wire [2:0] _2165;
    wire _2155;
    wire _2156;
    wire _2153;
    wire _2152;
    wire _2154;
    wire _2157;
    wire [2:0] _2167;
    wire _2148;
    wire [2:0] _2168;
    wire [2:0] _82;
    reg [2:0] _2151;
    wire _2414;
    wire [2:0] _2416;
    wire [2:0] _2185;
    wire _2181;
    wire _2182;
    wire _2179;
    wire _2183;
    wire [2:0] _2186;
    wire _2176;
    wire _2177;
    wire _2174;
    wire _2173;
    wire _2175;
    wire _2178;
    wire [2:0] _2188;
    wire _2169;
    wire [2:0] _2189;
    wire [2:0] _83;
    reg [2:0] _2172;
    wire _2411;
    wire [2:0] _2413;
    wire [2:0] _2417;
    wire [2:0] _2206;
    wire _2202;
    wire _2203;
    wire _2200;
    wire _2204;
    wire [2:0] _2207;
    wire _2197;
    wire _2198;
    wire _2195;
    wire _2194;
    wire _2196;
    wire _2199;
    wire [2:0] _2209;
    wire _2190;
    wire [2:0] _2210;
    wire [2:0] _84;
    reg [2:0] _2193;
    wire _2407;
    wire [2:0] _2409;
    wire [2:0] _2227;
    wire _2223;
    wire _2224;
    wire _2221;
    wire _2225;
    wire [2:0] _2228;
    wire _2218;
    wire _2219;
    wire _2216;
    wire _2215;
    wire _2217;
    wire _2220;
    wire [2:0] _2230;
    wire _2211;
    wire [2:0] _2231;
    wire [2:0] _85;
    reg [2:0] _2214;
    wire _2404;
    wire [2:0] _2406;
    wire [2:0] _2410;
    wire [2:0] _2418;
    wire [2:0] _2248;
    wire _2244;
    wire _2245;
    wire _2242;
    wire _2246;
    wire [2:0] _2249;
    wire _2239;
    wire _2240;
    wire _2237;
    wire _2236;
    wire _2238;
    wire _2241;
    wire [2:0] _2251;
    wire _2232;
    wire [2:0] _2252;
    wire [2:0] _86;
    reg [2:0] _2235;
    wire _2399;
    wire [2:0] _2401;
    wire [2:0] _2269;
    wire _2265;
    wire _2266;
    wire _2263;
    wire _2267;
    wire [2:0] _2270;
    wire _2260;
    wire _2261;
    wire _2258;
    wire _2257;
    wire _2259;
    wire _2262;
    wire [2:0] _2272;
    wire _2253;
    wire [2:0] _2273;
    wire [2:0] _87;
    reg [2:0] _2256;
    wire _2396;
    wire [2:0] _2398;
    wire [2:0] _2402;
    wire [2:0] _2290;
    wire _2286;
    wire _2287;
    wire _2284;
    wire _2288;
    wire [2:0] _2291;
    wire _2281;
    wire _2282;
    wire _2279;
    wire _2278;
    wire _2280;
    wire _2283;
    wire [2:0] _2293;
    wire _2274;
    wire [2:0] _2294;
    wire [2:0] _88;
    reg [2:0] _2277;
    wire _2392;
    wire [2:0] _2394;
    wire [2:0] _2311;
    wire _2307;
    wire _2308;
    wire _2305;
    wire _2309;
    wire [2:0] _2312;
    wire _2302;
    wire _2303;
    wire _2300;
    wire _2299;
    wire _2301;
    wire _2304;
    wire [2:0] _2314;
    wire _2295;
    wire [2:0] _2315;
    wire [2:0] _89;
    reg [2:0] _2298;
    wire _2389;
    wire [2:0] _2391;
    wire [2:0] _2395;
    wire [2:0] _2403;
    wire [2:0] _2419;
    wire _2384;
    wire _2383;
    wire _2385;
    wire _2381;
    wire _2380;
    wire _2382;
    wire _2386;
    wire _2377;
    wire _2376;
    wire _2378;
    wire _2374;
    wire _2373;
    wire _2375;
    wire _2379;
    wire _2387;
    wire [2:0] _2420;
    wire _2362;
    wire _2361;
    wire _2363;
    wire [2:0] _2365;
    wire _2357;
    wire _2356;
    wire _2358;
    wire [2:0] _2360;
    wire _2366;
    wire [2:0] _2367;
    wire _2350;
    wire _2349;
    wire _2351;
    wire [2:0] _2353;
    wire _2345;
    wire _2344;
    wire _2346;
    wire [2:0] _2348;
    wire _2354;
    wire [2:0] _2355;
    wire _2368;
    wire [2:0] _2369;
    wire _2336;
    wire _2335;
    wire _2337;
    wire [2:0] _2339;
    wire _2331;
    wire _2330;
    wire _2332;
    wire [2:0] _2334;
    wire _2340;
    wire [2:0] _2341;
    wire _2324;
    wire _2323;
    wire _2325;
    wire [2:0] _2327;
    wire _2319;
    wire _2318;
    wire _2320;
    wire [2:0] _2322;
    wire _2328;
    wire [2:0] _2329;
    wire _2342;
    wire [2:0] _2343;
    wire _2370;
    wire [2:0] _2371;
    wire [2:0] _2372;
    wire [2:0] _2421;
    wire [2:0] _2316;
    wire _2422;
    wire [28:0] _2424;
    wire [31:0] _2426;
    wire [47:0] _2430;
    reg [47:0] _2433;
    wire [47:0] _90;
    reg [47:0] _2460;
    wire [2:0] _2453;
    wire [3:0] _2117;
    wire [3:0] _2442;
    wire [3:0] _2443;
    wire [3:0] _2441;
    wire [3:0] _2444;
    wire [3:0] _1892;
    wire _1893;
    wire _2127;
    reg _2436;
    wire _91;
    wire _2128;
    wire _2439;
    wire [3:0] _2445;
    reg [3:0] _2448;
    wire [3:0] _92;
    wire _2118;
    wire _2437;
    wire _94;
    wire _2438;
    wire [2:0] _2454;
    wire [2:0] _95;
    reg [2:0] _2451;
    reg [47:0] _2503;
    wire [4:0] _2710;
    wire _2711;
    wire _2712;
    reg [7:0] _2713;
    wire [4:0] _2704;
    wire _2705;
    wire _2706;
    reg [7:0] _2707;
    wire [4:0] _2698;
    wire _2699;
    wire _2700;
    reg [7:0] _2701;
    wire [4:0] _2692;
    wire _2693;
    wire _2694;
    reg [7:0] _2695;
    wire [4:0] _2686;
    wire _2687;
    wire _2688;
    reg [7:0] _2689;
    wire [4:0] _2680;
    wire _2681;
    wire _2682;
    reg [7:0] _2683;
    wire [4:0] _2674;
    wire _2675;
    wire _2676;
    reg [7:0] _2677;
    wire [4:0] _2668;
    wire _2669;
    wire _2670;
    reg [7:0] _2671;
    wire [4:0] _2662;
    wire _2663;
    wire _2664;
    reg [7:0] _2665;
    wire [4:0] _2656;
    wire _2657;
    wire _2658;
    reg [7:0] _2659;
    wire [4:0] _2650;
    wire _2651;
    wire _2652;
    reg [7:0] _2653;
    wire [4:0] _2644;
    wire _2645;
    wire _2646;
    reg [7:0] _2647;
    wire [4:0] _2638;
    wire _2639;
    wire _2640;
    reg [7:0] _2641;
    wire [4:0] _2632;
    wire _2633;
    wire _2634;
    reg [7:0] _2635;
    wire [4:0] _2626;
    wire _2627;
    wire _2628;
    reg [7:0] _2629;
    wire [4:0] _2620;
    wire _2621;
    wire _2622;
    reg [7:0] _2623;
    wire [4:0] _2614;
    wire _2615;
    wire _2616;
    reg [7:0] _2617;
    wire [4:0] _2608;
    wire _2609;
    wire _2610;
    reg [7:0] _2611;
    wire [4:0] _2602;
    wire _2603;
    wire _2604;
    reg [7:0] _2605;
    wire [4:0] _2596;
    wire _2597;
    wire _2598;
    reg [7:0] _2599;
    wire [4:0] _2590;
    wire _2591;
    wire _2592;
    reg [7:0] _2593;
    wire [4:0] _2584;
    wire _2585;
    wire _2586;
    reg [7:0] _2587;
    wire [4:0] _2578;
    wire _2579;
    wire _2580;
    reg [7:0] _2581;
    wire [4:0] _2572;
    wire _2573;
    wire _2574;
    reg [7:0] _2575;
    wire [4:0] _2566;
    wire _2567;
    wire _2568;
    reg [7:0] _2569;
    wire [4:0] _2560;
    wire _2561;
    wire _2562;
    reg [7:0] _2563;
    wire [4:0] _2554;
    wire _2555;
    wire _2556;
    reg [7:0] _2557;
    wire [4:0] _2548;
    wire _2549;
    wire _2550;
    reg [7:0] _2551;
    wire [4:0] _2542;
    wire _2543;
    wire _2544;
    reg [7:0] _2545;
    wire [4:0] _2536;
    wire _2537;
    wire _2538;
    reg [7:0] _2539;
    wire _2531;
    wire _2532;
    reg [7:0] _2533;
    wire [4:0] _2512;
    wire [4:0] _2513;
    wire [4:0] _98;
    reg [4:0] _2510;
    wire _2525;
    wire _2526;
    reg [7:0] _2527;
    wire [4:0] _2520;
    wire [4:0] _2521;
    wire [4:0] _99;
    reg [4:0] _2518;
    reg [7:0] _2714;
    wire [31:0] _2715;
    wire [31:0] _2716;
    wire [31:0] _103;
    reg [31:0] ts_reg;
    wire [1:0] _2718;
    wire [1:0] _2427;
    wire [1:0] _2429;
    reg [1:0] _2719;
    reg _2722;
    reg [1:0] _2725;
    reg _2728;
    wire _2729;
    wire _2730;
    wire _2731;
    wire [7:0] _2872;
    wire [7:0] _2873;
    wire [7:0] _2753;
    wire [7:0] _2751;
    wire [7:0] _2750;
    wire [7:0] _2749;
    wire [7:0] _2748;
    reg [7:0] _2752;
    wire [7:0] _2754;
    wire [7:0] _2755;
    wire [7:0] _2746;
    wire [7:0] _2747;
    wire [7:0] _2756;
    wire [7:0] _2790;
    wire [7:0] _2791;
    wire [7:0] _2793;
    wire [7:0] _2795;
    wire [7:0] _113;
    reg [7:0] f_poe;
    wire [7:0] _2874;
    wire [7:0] _116;
    wire [7:0] _4641;
    wire _2869;
    wire _2868;
    wire _2866;
    wire _2867;
    wire _2865;
    wire _2864;
    wire _2863;
    wire [2:0] _2862;
    reg _2870;
    wire _2860;
    wire _2859;
    wire _2857;
    wire _2858;
    wire _2856;
    wire _2855;
    wire _2854;
    wire [2:0] _2853;
    reg _2861;
    wire _2851;
    wire _2850;
    wire _2848;
    wire _2849;
    wire _2847;
    wire _2846;
    wire _2845;
    wire [2:0] _2844;
    reg _2852;
    wire _2842;
    wire _2841;
    wire _2839;
    wire _2840;
    wire _2838;
    wire _2837;
    wire _2836;
    wire [2:0] _2835;
    reg _2843;
    wire _2833;
    wire _2832;
    wire _2830;
    wire _2831;
    wire _2829;
    wire _2828;
    wire _2827;
    wire [2:0] _2826;
    reg _2834;
    wire _2824;
    wire _2823;
    wire _2821;
    wire _2822;
    wire _2820;
    wire _2819;
    wire _2818;
    wire [2:0] _2817;
    reg _2825;
    wire _2815;
    wire _2814;
    wire _2812;
    wire _2813;
    wire _2811;
    wire _2810;
    wire _2809;
    wire [2:0] _2808;
    reg _2816;
    wire _2806;
    wire _2805;
    wire _2803;
    wire _2804;
    wire _2802;
    wire _2801;
    wire [2:0] _4633;
    wire _4630;
    wire [1:0] _4631;
    wire [3:0] _4632;
    wire [6:0] _4634;
    wire [7:0] _4635;
    wire [7:0] _4636;
    wire _2787;
    wire _2786;
    wire _2785;
    wire _2783;
    wire _2784;
    wire _2781;
    wire _2782;
    wire _2778;
    wire _2779;
    wire _2780;
    wire _2775;
    wire _2776;
    wire _2777;
    wire _2772;
    wire _2771;
    wire _2773;
    wire _2770;
    wire _2774;
    wire [7:0] _2788;
    wire _2757;
    wire _2763;
    wire [7:0] _2789;
    wire [7:0] _4628;
    wire [7:0] _4624;
    wire [7:0] _4622;
    wire [7:0] _4621;
    wire [7:0] _4620;
    wire [7:0] _4619;
    reg [7:0] _4623;
    wire [7:0] _4625;
    wire [7:0] _4626;
    wire [7:0] _2744;
    wire [7:0] _2742;
    wire [7:0] _2741;
    wire [7:0] _2740;
    wire [7:0] _2739;
    reg [7:0] _2743;
    wire [7:0] _2745;
    wire [7:0] _4617;
    wire [7:0] _4618;
    wire [7:0] _4627;
    wire [7:0] _4629;
    wire [7:0] _4637;
    wire _2733;
    wire _2734;
    wire _2735;
    wire [7:0] _4638;
    wire [31:0] _118;
    wire [31:0] _4610;
    wire [31:0] _2986;
    wire [30:0] _2984;
    wire [31:0] _2985;
    wire [31:0] _2987;
    wire [30:0] _2981;
    wire [31:0] _2982;
    wire [30:0] _2974;
    wire [31:0] _2975;
    wire [31:0] _2977;
    wire [30:0] _2971;
    wire [31:0] _2972;
    wire [30:0] _2964;
    wire [31:0] _2965;
    wire [31:0] _2967;
    wire [30:0] _2961;
    wire [31:0] _2962;
    wire [30:0] _2954;
    wire [31:0] _2955;
    wire [31:0] _2957;
    wire [30:0] _2951;
    wire [31:0] _2952;
    wire [30:0] _2944;
    wire [31:0] _2945;
    wire [31:0] _2947;
    wire [30:0] _2941;
    wire [31:0] _2942;
    wire [30:0] _2934;
    wire [31:0] _2935;
    wire [31:0] _2937;
    wire [30:0] _2931;
    wire [31:0] _2932;
    wire [30:0] _2924;
    wire [31:0] _2925;
    wire [31:0] _2927;
    wire [30:0] _2921;
    wire [31:0] _2922;
    wire [30:0] _2914;
    wire [31:0] _2915;
    wire [31:0] _2917;
    wire [30:0] _2911;
    wire [31:0] _2912;
    wire [7:0] _2905;
    wire [7:0] _2904;
    wire [7:0] _2903;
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
    wire [12:0] _2887;
    wire [12:0] _2888;
    wire [3:0] _2889;
    reg [7:0] _2906;
    wire [23:0] _2886;
    wire [31:0] _2907;
    wire _2884;
    wire _2885;
    wire [31:0] _2989;
    wire [31:0] _2882;
    wire [31:0] _2990;
    wire [31:0] _119;
    reg [31:0] _2880;
    wire [31:0] _2908;
    wire _2909;
    wire [31:0] _2918;
    wire _2919;
    wire [31:0] _2928;
    wire _2929;
    wire [31:0] _2938;
    wire _2939;
    wire [31:0] _2948;
    wire _2949;
    wire [31:0] _2958;
    wire _2959;
    wire [31:0] _2968;
    wire _2969;
    wire [31:0] _2978;
    wire _2979;
    wire [31:0] _2988;
    wire [31:0] _4611;
    wire f_sw_match;
    wire _4613;
    wire _4615;
    wire _1331;
    wire _1330;
    wire f_store_we;
    wire _4605;
    wire _4607;
    wire _4609;
    wire [12:0] _4598;
    wire [12:0] _2994;
    wire [12:0] _2992;
    wire [12:0] _2995;
    wire [12:0] _120;
    reg [12:0] f_sw_cnt;
    wire f_sw_last;
    wire _4601;
    wire _122;
    wire _124;
    wire _4595;
    wire _4596;
    wire _4597;
    wire _4603;
    wire _2876;
    wire [1:0] _4587;
    wire [1:0] _4583;
    wire [1:0] _2094;
    wire _4574;
    wire [1:0] _4576;
    wire _4573;
    wire [1:0] _4578;
    wire _4572;
    wire [1:0] _4580;
    wire [1:0] _4581;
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
    wire [2:0] _4557;
    wire [5:0] _1259;
    wire [5:0] _126;
    wire [5:0] _3012;
    wire [5:0] _128;
    wire [5:0] _2999;
    wire [5:0] _129;
    reg [5:0] _2998;
    wire _3002;
    wire [5:0] _3003;
    wire [5:0] _3004;
    wire [5:0] _3013;
    wire _3000;
    wire [5:0] _3014;
    wire [5:0] _3015;
    wire [5:0] _130;
    reg [5:0] _1260;
    wire [5:0] _3008;
    wire [5:0] _3007;
    wire [5:0] _3006;
    wire [5:0] _3005;
    reg [5:0] _3009;
    wire _3010;
    wire _3011;
    wire [2:0] _4553;
    wire _4548;
    wire [2:0] _4550;
    wire [7:0] _2085;
    wire _2087;
    wire _2088;
    wire _2083;
    wire _2084;
    wire f_unexp_now;
    wire _3019;
    wire _3020;
    wire _3022;
    wire _3023;
    wire _3018;
    wire _3016;
    wire _3024;
    wire _131;
    reg _2080;
    wire _2081;
    wire [15:0] _4539;
    wire [15:0] _4540;
    wire _4536;
    wire _4537;
    wire _4538;
    wire [15:0] _4541;
    wire [2:0] _4481;
    wire [2:0] _4479;
    wire [2:0] _4478;
    wire [2:0] _4477;
    wire [2:0] _4476;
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
    wire [7:0] _3029;
    wire [7:0] _3030;
    wire _3026;
    wire [7:0] _3028;
    wire _3025;
    wire [7:0] _3031;
    wire [7:0] _3033;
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
    wire [1:0] _3034;
    wire [1:0] _135;
    reg [1:0] _704;
    wire _706;
    wire _883;
    wire _920;
    wire _880;
    wire _3038;
    wire _3036;
    wire _3039;
    wire _3041;
    wire _3043;
    wire _136;
    reg _697;
    wire [15:0] _3050;
    wire [15:0] _3051;
    wire _3053;
    wire _3044;
    wire _3054;
    wire _3056;
    wire _3057;
    wire _3058;
    wire _3059;
    wire _3061;
    wire _3063;
    wire _137;
    reg _694;
    wire [15:0] _139;
    wire [15:0] _141;
    wire [15:0] _3101;
    wire [15:0] _3102;
    wire [15:0] _3103;
    wire _3105;
    wire _3076;
    wire _3077;
    wire _3079;
    wire _3080;
    wire _3081;
    wire _3082;
    wire _3084;
    wire _142;
    reg g_crc_bad;
    wire _3078;
    wire _3095;
    wire [5:0] _3093;
    wire _3094;
    wire _3096;
    wire _3097;
    wire _3098;
    wire _3099;
    wire _3100;
    wire _3088;
    wire _3086;
    wire _3085;
    wire _3087;
    wire _3089;
    wire _143;
    reg g_resid_chk;
    wire _3106;
    wire _3108;
    wire _3110;
    wire _144;
    reg _691;
    wire _3114;
    wire _3112;
    wire _3115;
    wire _3117;
    wire _3119;
    wire _145;
    reg _683;
    wire [15:0] _3126;
    wire [15:0] _3127;
    wire _3129;
    wire _3120;
    wire _3130;
    wire _3132;
    wire _3133;
    wire _3134;
    wire _3135;
    wire _3137;
    wire _3139;
    wire _146;
    reg _680;
    wire [15:0] _148;
    wire [15:0] _150;
    wire [15:0] _3177;
    wire [15:0] _3178;
    wire [15:0] _3179;
    wire _3181;
    wire _3152;
    wire _3153;
    wire _3155;
    wire _3156;
    wire _3157;
    wire _3158;
    wire _3160;
    wire _151;
    reg g_crc_bad_0;
    wire _3154;
    wire _3171;
    wire _3170;
    wire _3172;
    wire _3173;
    wire _3174;
    wire _3175;
    wire _3176;
    wire _3164;
    wire _3162;
    wire _3161;
    wire _3163;
    wire _3165;
    wire _152;
    reg g_resid_chk_0;
    wire _3182;
    wire _3184;
    wire _3186;
    wire _153;
    reg _677;
    wire [7:0] _155;
    wire [6:0] _668;
    wire [6:0] _667;
    wire _669;
    wire [15:0] _664;
    wire _3191;
    wire _3190;
    wire _3192;
    wire _3189;
    wire _3193;
    wire _3188;
    wire _3194;
    wire [14:0] _3187;
    wire [15:0] _3195;
    wire [15:0] _156;
    reg [15:0] _665;
    wire _666;
    wire [5:0] _661;
    wire [5:0] _3208;
    wire [5:0] _3206;
    wire [5:0] _3209;
    wire _2505;
    wire _2514;
    wire _158;
    wire _2515;
    wire _2506;
    wire _3202;
    wire _3198;
    wire _3196;
    wire _3197;
    wire _3199;
    wire _3203;
    wire f_rx_push;
    wire _2507;
    wire _3204;
    wire [5:0] _3210;
    reg [5:0] _3213;
    wire [5:0] _160;
    wire _662;
    wire _658;
    wire [6:0] _4292;
    wire [7:0] _4293;
    wire _4290;
    wire _4289;
    wire _4288;
    wire _4287;
    wire _4286;
    wire _4285;
    wire _4284;
    wire _4283;
    wire [7:0] _4291;
    wire [5:0] _4275;
    wire [5:0] _4273;
    wire [5:0] _4276;
    wire _1720;
    wire _3229;
    wire _3226;
    wire _162;
    wire _3227;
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
    wire _4263;
    wire _4264;
    wire [1:0] _4267;
    wire _4256;
    wire _4257;
    wire _4258;
    wire _4259;
    wire [1:0] _4261;
    wire [2:0] _4242;
    wire [2:0] _4239;
    wire _4235;
    wire _4233;
    wire _4234;
    wire _4236;
    wire [2:0] _4240;
    wire _4231;
    wire [2:0] _4243;
    wire _4244;
    wire [2:0] _4225;
    wire _4221;
    wire _4219;
    wire _4220;
    wire _4222;
    wire [2:0] _4226;
    wire _4217;
    wire [2:0] _4228;
    wire _4229;
    wire _4245;
    wire _4246;
    wire _4247;
    wire _4213;
    wire _4211;
    wire _4214;
    wire [15:0] _4206;
    wire _4207;
    wire _4204;
    wire _4208;
    wire _4202;
    wire _4203;
    wire _4209;
    wire _4215;
    wire _4248;
    wire [1:0] _4250;
    wire [1:0] _4252;
    wire [1:0] _4198;
    wire _4194;
    wire [1:0] _4196;
    wire [1:0] _4199;
    wire _3449;
    wire _3450;
    wire _163;
    reg _3216;
    wire _4120;
    wire _4118;
    wire _4119;
    reg _4121;
    wire [2:0] _165;
    wire [2:0] _4102;
    wire [2:0] _4103;
    wire [2:0] _4098;
    wire _4094;
    wire _4092;
    wire _4093;
    wire _4095;
    wire [2:0] _4099;
    wire _4090;
    wire [2:0] _4104;
    wire [2:0] _4105;
    wire [2:0] _4084;
    wire [2:0] _4085;
    wire [2:0] _4080;
    wire _3445;
    wire _3444;
    wire _3443;
    wire _3442;
    wire _3441;
    wire _3440;
    wire _3439;
    wire _3435;
    wire _3434;
    wire _3433;
    wire _3432;
    wire _3431;
    wire _3430;
    wire _3429;
    wire _3421;
    wire _3422;
    reg [7:0] _3423;
    wire _3415;
    wire _3416;
    reg [7:0] _3417;
    wire _3409;
    wire _3410;
    reg [7:0] _3411;
    wire _3403;
    wire _3404;
    reg [7:0] _3405;
    wire _3397;
    wire _3398;
    reg [7:0] _3399;
    wire _3391;
    wire _3392;
    reg [7:0] _3393;
    wire _3385;
    wire _3386;
    reg [7:0] _3387;
    wire _3379;
    wire _3380;
    reg [7:0] _3381;
    wire _3373;
    wire _3374;
    reg [7:0] _3375;
    wire _3367;
    wire _3368;
    reg [7:0] _3369;
    wire _3361;
    wire _3362;
    reg [7:0] _3363;
    wire _3355;
    wire _3356;
    reg [7:0] _3357;
    wire _3349;
    wire _3350;
    reg [7:0] _3351;
    wire _3343;
    wire _3344;
    reg [7:0] _3345;
    wire _3337;
    wire _3338;
    reg [7:0] _3339;
    wire _3331;
    wire _3332;
    reg [7:0] _3333;
    wire _3325;
    wire _3326;
    reg [7:0] _3327;
    wire _3319;
    wire _3320;
    reg [7:0] _3321;
    wire _3313;
    wire _3314;
    reg [7:0] _3315;
    wire _3307;
    wire _3308;
    reg [7:0] _3309;
    wire _3301;
    wire _3302;
    reg [7:0] _3303;
    wire _3295;
    wire _3296;
    reg [7:0] _3297;
    wire _3289;
    wire _3290;
    reg [7:0] _3291;
    wire _3283;
    wire _3284;
    reg [7:0] _3285;
    wire _3277;
    wire _3278;
    reg [7:0] _3279;
    wire _3271;
    wire _3272;
    reg [7:0] _3273;
    wire _3265;
    wire _3266;
    reg [7:0] _3267;
    wire _3259;
    wire _3260;
    reg [7:0] _3261;
    wire _3253;
    wire _3254;
    reg [7:0] _3255;
    wire _3247;
    wire _3248;
    reg [7:0] _3249;
    wire _3241;
    wire _3242;
    reg [7:0] _3243;
    wire [4:0] _3452;
    wire [4:0] _3453;
    wire [4:0] _166;
    reg [4:0] _3233;
    wire _3235;
    wire _3236;
    wire [7:0] _3520;
    wire [7:0] _3521;
    wire [7:0] _3471;
    wire [7:0] _3469;
    wire [7:0] _3472;
    wire [7:0] _167;
    reg [7:0] _3458;
    wire [7:0] _3467;
    wire [7:0] _3468;
    wire [7:0] _3513;
    wire [7:0] _3480;
    wire [7:0] _3478;
    wire [7:0] _3481;
    wire [7:0] _168;
    reg [7:0] _3477;
    wire [6:0] _3498;
    wire [7:0] _3499;
    wire [6:0] _3496;
    wire _3494;
    wire _3493;
    wire _3492;
    wire _3491;
    wire _3490;
    wire _3489;
    wire _3488;
    wire _3487;
    wire [2:0] _3485;
    wire [2:0] _3484;
    wire [2:0] _3483;
    wire [2:0] _3482;
    reg [2:0] _3486;
    reg _3495;
    wire [7:0] _3497;
    reg [7:0] _3500;
    wire [7:0] _3501;
    wire [7:0] _169;
    reg [7:0] _657;
    wire _3479;
    wire _3505;
    wire _3473;
    wire _3474;
    wire _3503;
    wire [1:0] _1859;
    wire [1:0] _1858;
    wire [1:0] _1857;
    wire [1:0] _1856;
    reg [1:0] _1860;
    wire [1:0] _1862;
    wire _1864;
    wire _1865;
    reg f_eng_push;
    wire _1874;
    wire _1871;
    wire _1872;
    wire _1870;
    wire _1873;
    wire _1875;
    wire _3506;
    wire _170;
    reg _1851;
    wire [7:0] _3512;
    wire _3470;
    wire _3510;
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
    wire _3454;
    wire _3455;
    wire _3508;
    wire _3511;
    wire _171;
    reg _1749;
    wire _1819;
    wire _1818;
    wire _1820;
    wire [7:0] _3514;
    wire [7:0] _3522;
    wire [7:0] _172;
    wire [7:0] _173;
    wire [7:0] _175;
    wire [7:0] _3223;
    reg [7:0] _3237;
    wire [4:0] _3911;
    wire _3908;
    wire _1951;
    wire _1784;
    wire _3898;
    wire _3899;
    wire [1:0] _3902;
    wire _3891;
    wire _3892;
    wire _3893;
    wire _3894;
    wire [1:0] _3896;
    wire [2:0] _3877;
    wire [2:0] _3874;
    wire _3870;
    wire _3868;
    wire _3869;
    wire _3871;
    wire [2:0] _3875;
    wire _3866;
    wire [2:0] _3878;
    wire _3879;
    wire [2:0] _3860;
    wire _3856;
    wire _3854;
    wire _3855;
    wire _3857;
    wire [2:0] _3861;
    wire _3852;
    wire [2:0] _3863;
    wire _3864;
    wire _3880;
    wire _3881;
    wire _3882;
    wire _3848;
    wire _3846;
    wire _3849;
    wire [15:0] _3841;
    wire _3842;
    wire _3839;
    wire _3843;
    wire _3837;
    wire _3838;
    wire _3844;
    wire _3850;
    wire _3883;
    wire [1:0] _3885;
    wire [1:0] _3887;
    wire [1:0] _3833;
    wire _3829;
    wire [1:0] _3831;
    wire [1:0] _3834;
    wire _3550;
    wire _3551;
    wire _176;
    reg _3525;
    wire _3759;
    wire _3757;
    wire _3758;
    reg _3760;
    wire [2:0] _178;
    wire [2:0] _3741;
    wire [2:0] _3742;
    wire [2:0] _3737;
    wire _3733;
    wire _3731;
    wire _3732;
    wire _3734;
    wire [2:0] _3738;
    wire _3729;
    wire [2:0] _3743;
    wire [2:0] _3744;
    wire [2:0] _3723;
    wire [2:0] _3724;
    wire [2:0] _3719;
    wire _3546;
    wire _3545;
    wire _3544;
    wire _3543;
    wire _3542;
    wire _3541;
    wire _3540;
    wire _3536;
    wire _3535;
    wire _3534;
    wire _3533;
    wire _3532;
    wire _3531;
    wire _3530;
    wire [7:0] _3527;
    wire [6:0] _3464;
    wire [7:0] _3465;
    wire [6:0] _3462;
    wire [7:0] _3463;
    wire [7:0] _3466;
    wire [7:0] _3556;
    wire [7:0] _3557;
    wire [7:0] _3558;
    wire [7:0] _3559;
    wire [7:0] _3552;
    wire [7:0] _3553;
    wire [7:0] _3554;
    wire [7:0] _3555;
    wire [7:0] _3560;
    wire [7:0] _179;
    reg [7:0] g_byte;
    wire _1948;
    wire _1945;
    wire _1946;
    wire _1949;
    wire [7:0] _3528;
    wire _3529;
    wire [7:0] _3537;
    wire _181;
    wire [7:0] _3538;
    wire _3539;
    wire [2:0] _3568;
    wire [5:0] _1770;
    wire _1771;
    wire _1772;
    wire [9:0] _1766;
    wire _1768;
    wire _1769;
    wire _1773;
    wire _1774;
    wire [2:0] _3569;
    wire [2:0] _3570;
    wire [2:0] _3571;
    wire [2:0] _3572;
    wire [2:0] _3562;
    wire [2:0] _3563;
    wire [2:0] _3564;
    wire [2:0] _3565;
    wire [2:0] _3566;
    wire [2:0] _3573;
    wire [2:0] _3575;
    wire [2:0] _182;
    reg [2:0] g_bitpos;
    reg _3547;
    wire _184;
    wire [31:0] _186;
    wire [30:0] _3628;
    wire [31:0] _3630;
    wire _3621;
    wire _3622;
    wire [31:0] _3624;
    wire [30:0] _3618;
    wire [31:0] _3620;
    wire [31:0] _3625;
    wire [5:0] _3614;
    wire _3615;
    wire _3616;
    wire [9:0] _3609;
    wire _3611;
    wire _3612;
    wire _3608;
    wire _3613;
    wire _3617;
    wire [31:0] _3626;
    wire [31:0] _3627;
    wire [5:0] _188;
    wire [5:0] _3585;
    wire [5:0] _3586;
    wire [5:0] _3587;
    wire [5:0] _3588;
    wire [5:0] _3579;
    wire [5:0] _3580;
    wire [5:0] _3581;
    wire [5:0] _3582;
    wire [5:0] _3583;
    wire [5:0] _3589;
    wire [5:0] _3590;
    wire [5:0] _3592;
    wire [5:0] _189;
    reg [5:0] g_left;
    wire _1799;
    wire _1800;
    wire _3068;
    wire _3067;
    wire _3069;
    wire _3070;
    wire [31:0] _3631;
    wire [31:0] _3632;
    wire [31:0] _3633;
    wire [31:0] _191;
    wire _3599;
    wire _3600;
    wire [31:0] _3602;
    wire [30:0] _3596;
    wire [31:0] _3598;
    wire [31:0] _3603;
    wire [30:0] _3593;
    wire [31:0] _3595;
    wire [31:0] _3604;
    wire [31:0] _3605;
    wire [31:0] _3606;
    wire [31:0] _3607;
    wire [31:0] _3634;
    wire [31:0] _3635;
    wire [31:0] _3637;
    wire [31:0] _192;
    reg [31:0] g_crc;
    wire _3074;
    wire _3075;
    wire [7:0] _3653;
    wire [7:0] _3654;
    wire [7:0] _193;
    reg [7:0] g_lim;
    wire [15:0] _1762;
    wire [15:0] _195;
    wire [14:0] _3048;
    wire [15:0] _3049;
    wire [15:0] _3655;
    wire [15:0] _3656;
    wire [15:0] _3657;
    wire [15:0] _3659;
    wire [15:0] _196;
    reg [15:0] g_sr;
    wire [3:0] _3645;
    wire [3:0] _198;
    wire _3646;
    wire [3:0] _3647;
    wire [7:0] _3649;
    wire [5:0] _200;
    wire [7:0] _3643;
    wire [7:0] _3650;
    wire [15:0] _3651;
    wire _3652;
    wire _3680;
    wire [5:0] _202;
    wire [5:0] _3666;
    wire _3667;
    wire [9:0] _3662;
    wire _3664;
    wire _204;
    wire _3660;
    wire _206;
    wire _3661;
    wire _3665;
    wire _3668;
    wire _3670;
    wire _3671;
    wire _3672;
    wire _3673;
    wire _3674;
    wire _3676;
    wire _3678;
    wire _207;
    reg g_len_cap;
    wire _3681;
    wire _3683;
    wire _208;
    reg g_len_known;
    wire [15:0] _1763;
    wire [15:0] _3703;
    wire _1751;
    wire _1765;
    wire [15:0] _3704;
    wire _1750;
    wire [15:0] _3705;
    wire _3686;
    wire _3684;
    wire _3685;
    wire _3687;
    wire _3689;
    wire _209;
    reg g_last;
    wire _1637;
    wire _1634;
    wire _1638;
    wire _3691;
    wire _3692;
    wire _3693;
    wire _3695;
    wire _210;
    reg g_prev;
    wire _1631;
    wire _1628;
    wire _1632;
    wire _1639;
    wire _1640;
    wire _1641;
    wire [15:0] _3706;
    wire [15:0] _3697;
    wire [15:0] _3698;
    wire [15:0] _3699;
    wire [15:0] _3700;
    wire [15:0] _3701;
    wire [15:0] _3707;
    wire [15:0] _3709;
    wire [15:0] _211;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _3548;
    wire _3549;
    wire _3715;
    wire _3713;
    wire _3714;
    wire _3716;
    wire [2:0] _3720;
    wire _3711;
    wire [2:0] _3725;
    wire [2:0] _3726;
    wire [2:0] _3727;
    wire [2:0] _3745;
    wire [2:0] _3747;
    wire [2:0] _212;
    reg [2:0] g_run;
    wire _1625;
    wire [1:0] _214;
    wire _1620;
    wire _1621;
    wire _1626;
    wire _1794;
    wire _1801;
    wire _3761;
    wire _3762;
    wire _1789;
    wire _1787;
    wire _1790;
    wire _1791;
    wire _1792;
    wire _3754;
    wire _3751;
    wire _3748;
    wire _3749;
    wire _3752;
    wire _3753;
    wire _3755;
    wire _3763;
    wire _3765;
    wire _3767;
    wire _3769;
    wire _3771;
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
    wire [1:0] _3836;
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
    wire _3817;
    wire _3818;
    wire [15:0] _3819;
    wire [15:0] _3821;
    wire [15:0] _3823;
    wire _3801;
    wire [14:0] _1565;
    wire [15:0] _1566;
    reg [15:0] _1569;
    wire [16:0] _3797;
    wire _3798;
    wire [16:0] _3791;
    reg [16:0] _3794;
    wire [16:0] _3786;
    wire [15:0] _223;
    wire [16:0] _3785;
    wire [16:0] _3787;
    reg [16:0] _3790;
    wire [7:0] _225;
    wire [8:0] _3805;
    wire [7:0] _3807;
    wire [7:0] _3808;
    wire [7:0] _3809;
    wire [7:0] _3811;
    wire [7:0] _226;
    reg [7:0] _3779;
    wire [8:0] _3804;
    wire [8:0] _3806;
    wire _3812;
    wire _3813;
    wire _3814;
    wire _3816;
    wire _227;
    reg _3784;
    wire [16:0] _3795;
    wire [16:0] _3781;
    wire _3796;
    wire _3799;
    wire _3802;
    wire _3780;
    wire _3803;
    wire [15:0] _3825;
    wire _3775;
    wire _3773;
    wire _688;
    wire _3772;
    wire _3774;
    wire _3776;
    wire [15:0] _3826;
    wire [15:0] _3828;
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
    wire [1:0] _3888;
    wire _1782;
    wire [1:0] _3890;
    wire _3577;
    wire [1:0] _3897;
    wire _1501;
    wire [1:0] _3903;
    wire _1498;
    wire _1499;
    wire [1:0] _3905;
    wire [1:0] _237;
    reg [1:0] g_mode;
    wire _1503;
    wire _1785;
    wire _1793;
    wire _1950;
    wire _1952;
    wire _1943;
    wire _1942;
    wire _1944;
    wire _1953;
    wire _1934;
    wire _1932;
    wire _1935;
    wire _3906;
    wire _3907;
    wire _238;
    wire _3909;
    wire [4:0] _3912;
    wire [4:0] _239;
    reg [4:0] _3222;
    reg [7:0] _3424;
    wire [7:0] _3426;
    wire [6:0] _3517;
    wire [7:0] _3518;
    wire [6:0] _3515;
    wire [7:0] _3516;
    wire [7:0] _3519;
    wire [7:0] _3917;
    wire [7:0] _3918;
    wire [7:0] _3919;
    wire [7:0] _3920;
    wire [7:0] _3913;
    wire [7:0] _3914;
    wire [7:0] _3915;
    wire [7:0] _3916;
    wire [7:0] _3921;
    wire [7:0] _240;
    reg [7:0] g_byte_0;
    wire _1940;
    wire _1937;
    wire _1938;
    wire _1941;
    wire [7:0] _3427;
    wire _3428;
    wire [7:0] _3436;
    wire _242;
    wire [7:0] _3437;
    wire _3438;
    wire [2:0] _3929;
    wire [2:0] _3930;
    wire [2:0] _3931;
    wire [2:0] _3932;
    wire [2:0] _3933;
    wire [2:0] _3923;
    wire [2:0] _3924;
    wire [2:0] _3925;
    wire [2:0] _3926;
    wire [2:0] _3927;
    wire [2:0] _3934;
    wire [2:0] _3936;
    wire [2:0] _243;
    reg [2:0] g_bitpos_0;
    reg _3446;
    wire _245;
    wire [31:0] _247;
    wire [30:0] _3989;
    wire [31:0] _3991;
    wire _3982;
    wire _3983;
    wire [31:0] _3985;
    wire [30:0] _3979;
    wire [31:0] _3981;
    wire [31:0] _3986;
    wire [5:0] _3975;
    wire _3976;
    wire _3977;
    wire [9:0] _3970;
    wire _3972;
    wire _3973;
    wire _3969;
    wire _3974;
    wire _3978;
    wire [31:0] _3987;
    wire [31:0] _3988;
    wire [5:0] _249;
    wire [5:0] _3946;
    wire [5:0] _3947;
    wire [5:0] _3948;
    wire [5:0] _3949;
    wire [5:0] _3940;
    wire [5:0] _3941;
    wire [5:0] _3942;
    wire [5:0] _3943;
    wire [5:0] _3944;
    wire [5:0] _3950;
    wire [5:0] _3951;
    wire [5:0] _3953;
    wire [5:0] _250;
    reg [5:0] g_left_0;
    wire _1701;
    wire _1702;
    wire _3144;
    wire _3143;
    wire _3145;
    wire _3146;
    wire [31:0] _3992;
    wire [31:0] _3993;
    wire [31:0] _3994;
    wire [31:0] _252;
    wire _3960;
    wire _3961;
    wire [31:0] _3963;
    wire [30:0] _3957;
    wire [31:0] _3959;
    wire [31:0] _3964;
    wire [30:0] _3954;
    wire [31:0] _3956;
    wire [31:0] _3965;
    wire [31:0] _3966;
    wire [31:0] _3967;
    wire [31:0] _3968;
    wire [31:0] _3995;
    wire [31:0] _3996;
    wire [31:0] _3998;
    wire [31:0] _253;
    reg [31:0] g_crc_0;
    wire _3150;
    wire _3151;
    wire [7:0] _4014;
    wire [7:0] _4015;
    wire [7:0] _254;
    reg [7:0] g_lim_0;
    wire [15:0] _1664;
    wire [15:0] _256;
    wire [14:0] _3124;
    wire [15:0] _3125;
    wire [15:0] _4016;
    wire [15:0] _4017;
    wire [15:0] _4018;
    wire [15:0] _4020;
    wire [15:0] _257;
    reg [15:0] g_sr_0;
    wire [3:0] _4006;
    wire [3:0] _259;
    wire _4007;
    wire [3:0] _4008;
    wire [7:0] _4010;
    wire [5:0] _261;
    wire [7:0] _4004;
    wire [7:0] _4011;
    wire [15:0] _4012;
    wire _4013;
    wire _4041;
    wire [5:0] _263;
    wire [5:0] _4027;
    wire _4028;
    wire [9:0] _4023;
    wire _4025;
    wire _265;
    wire _4021;
    wire _267;
    wire _4022;
    wire _4026;
    wire _4029;
    wire _4031;
    wire _4032;
    wire _4033;
    wire _4034;
    wire _4035;
    wire _4037;
    wire _4039;
    wire _268;
    reg g_len_cap_0;
    wire _4042;
    wire _4044;
    wire _269;
    reg g_len_known_0;
    wire [15:0] _1665;
    wire [15:0] _4064;
    wire [15:0] _4065;
    wire _1652;
    wire [15:0] _4066;
    wire _4047;
    wire _4045;
    wire _4046;
    wire _4048;
    wire _4050;
    wire _270;
    reg g_last_0;
    wire _1485;
    wire _1482;
    wire _1486;
    wire _4052;
    wire _4053;
    wire _4054;
    wire _4056;
    wire _271;
    reg g_prev_0;
    wire _1479;
    wire _1476;
    wire _1480;
    wire _1487;
    wire _1488;
    wire _1489;
    wire [15:0] _4067;
    wire [15:0] _4058;
    wire [15:0] _4059;
    wire [15:0] _4060;
    wire [15:0] _4061;
    wire [15:0] _4062;
    wire [15:0] _4068;
    wire [15:0] _4070;
    wire [15:0] _272;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _3447;
    wire _3448;
    wire _4076;
    wire _4074;
    wire _4075;
    wire _4077;
    wire [2:0] _4081;
    wire _4072;
    wire [2:0] _4086;
    wire [2:0] _4087;
    wire [2:0] _4088;
    wire [2:0] _4106;
    wire [2:0] _4108;
    wire [2:0] _273;
    reg [2:0] g_run_0;
    wire _1473;
    wire [1:0] _275;
    wire _1468;
    wire _1469;
    wire _1474;
    wire _1696;
    wire _1703;
    wire _4122;
    wire _1686;
    wire _1687;
    wire _1695;
    wire _4123;
    wire _1691;
    wire _1689;
    wire _1692;
    wire _1693;
    wire _1694;
    wire _4115;
    wire _4112;
    wire _4109;
    wire _4110;
    wire _4113;
    wire _4114;
    wire _4116;
    wire _4124;
    wire _4126;
    wire _4128;
    wire _4130;
    wire _4132;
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
    wire _4178;
    wire _4179;
    wire [15:0] _4180;
    wire [15:0] _4182;
    wire [15:0] _4184;
    wire _4162;
    wire [14:0] _1413;
    wire [15:0] _1414;
    reg [15:0] _1417;
    wire [16:0] _4158;
    wire _4159;
    wire [16:0] _4152;
    reg [16:0] _4155;
    wire [15:0] _282;
    wire [16:0] _4146;
    wire [16:0] _4148;
    reg [16:0] _4151;
    wire [7:0] _284;
    wire [8:0] _4166;
    wire [7:0] _4168;
    wire [7:0] _4169;
    wire [7:0] _4170;
    wire [7:0] _4172;
    wire [7:0] _285;
    reg [7:0] _4140;
    wire [8:0] _4165;
    wire [8:0] _4167;
    wire _4173;
    wire _4174;
    wire _4175;
    wire _4177;
    wire _286;
    reg _4145;
    wire [16:0] _4156;
    wire [16:0] _4142;
    wire _4157;
    wire _4160;
    wire _4163;
    wire _4141;
    wire _4164;
    wire [15:0] _4186;
    wire _4136;
    wire _4134;
    wire _674;
    wire _4133;
    wire _4135;
    wire _4137;
    wire [15:0] _4187;
    wire [15:0] _4189;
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
    wire [1:0] _4201;
    wire [1:0] _4253;
    wire _1684;
    wire [1:0] _4255;
    wire _3938;
    wire [1:0] _4262;
    wire _1349;
    wire [1:0] _4268;
    wire [2:0] _2768;
    wire [2:0] _2767;
    wire [2:0] _2766;
    wire [2:0] _2765;
    reg [2:0] _2769;
    wire _2761;
    wire _2760;
    wire _2759;
    wire _2758;
    reg _2762;
    wire _4190;
    wire _4191;
    wire [2:0] _4193;
    wire [2:0] _298;
    wire _1346;
    wire _1347;
    wire [1:0] _4270;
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
    wire _3200;
    wire _301;
    wire _3201;
    wire _302;
    wire _3228;
    wire _3230;
    wire _4271;
    wire [5:0] _4277;
    reg [5:0] _4280;
    wire [5:0] _303;
    wire _660;
    wire [7:0] _4282;
    wire [1:0] _1929;
    wire [1:0] _1927;
    wire [1:0] _1926;
    wire [1:0] _1925;
    wire [1:0] _1924;
    reg [1:0] _1928;
    wire [1:0] _1930;
    reg [7:0] _4294;
    wire [7:0] _4295;
    wire [7:0] _304;
    reg [7:0] _653;
    wire _654;
    wire [7:0] _4306;
    wire [7:0] _4305;
    wire [7:0] _4304;
    wire [1:0] _4301;
    wire [111:0] _773;
    wire [1:0] _4299;
    wire [111:0] _767;
    wire [1:0] _4298;
    wire [1:0] _4297;
    wire [1:0] _4296;
    reg [1:0] _4300;
    wire [1:0] _4302;
    reg [7:0] _4307;
    wire [7:0] _4308;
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
    wire [2:0] _4323;
    wire _4319;
    wire _4320;
    wire _4317;
    wire _4321;
    wire [2:0] _4324;
    wire _4314;
    wire _4315;
    wire _4313;
    wire _4316;
    wire [2:0] _4326;
    wire _4310;
    wire [2:0] _4312;
    wire _4309;
    wire [2:0] _4327;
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
    wire [2:0] _4342;
    wire _4338;
    wire _4339;
    wire _4336;
    wire _4340;
    wire [2:0] _4343;
    wire _4333;
    wire _4334;
    wire _4332;
    wire _4335;
    wire [2:0] _4345;
    wire _4329;
    wire [2:0] _4331;
    wire _4328;
    wire [2:0] _4346;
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
    wire [2:0] _4361;
    wire _4357;
    wire _4358;
    wire _4355;
    wire _4359;
    wire [2:0] _4362;
    wire _4352;
    wire _4353;
    wire _4351;
    wire _4354;
    wire [2:0] _4364;
    wire _4348;
    wire [2:0] _4350;
    wire _4347;
    wire [2:0] _4365;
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
    wire [2:0] _4380;
    wire _4376;
    wire _4377;
    wire _4374;
    wire _4378;
    wire [2:0] _4381;
    wire _4371;
    wire _4372;
    wire _4370;
    wire _4373;
    wire [2:0] _4383;
    wire _4367;
    wire [2:0] _4369;
    wire _4366;
    wire [2:0] _4384;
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
    wire [2:0] _4399;
    wire _4395;
    wire _4396;
    wire _4393;
    wire _4397;
    wire [2:0] _4400;
    wire _4390;
    wire _4391;
    wire _4389;
    wire _4392;
    wire [2:0] _4402;
    wire _4386;
    wire [2:0] _4388;
    wire _4385;
    wire [2:0] _4403;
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
    wire [2:0] _4418;
    wire _4414;
    wire _4415;
    wire _4412;
    wire _4416;
    wire [2:0] _4419;
    wire _4409;
    wire _4410;
    wire _4408;
    wire _4411;
    wire [2:0] _4421;
    wire _4405;
    wire [2:0] _4407;
    wire _4404;
    wire [2:0] _4422;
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
    wire [2:0] _4437;
    wire _4433;
    wire _4434;
    wire _4431;
    wire _4435;
    wire [2:0] _4438;
    wire _4428;
    wire _4429;
    wire _4427;
    wire _4430;
    wire [2:0] _4440;
    wire _4424;
    wire [2:0] _4426;
    wire _4423;
    wire [2:0] _4441;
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
    wire [2:0] _4456;
    wire _4452;
    wire _4453;
    wire _4450;
    wire _4454;
    wire [2:0] _4457;
    wire _4447;
    wire _4448;
    wire _4446;
    wire _4449;
    wire [2:0] _4459;
    wire _4443;
    wire [2:0] _4445;
    wire _4442;
    wire [2:0] _4460;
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
    wire _4463;
    wire [127:0] _4464;
    wire _4461;
    wire [127:0] _4465;
    wire [127:0] _314;
    reg [127:0] _362;
    wire _429;
    wire _430;
    wire [127:0] _431;
    wire _4468;
    wire [127:0] _4469;
    wire _4466;
    wire [127:0] _4470;
    wire [127:0] _315;
    reg [127:0] _359;
    wire _425;
    wire _426;
    wire [127:0] _427;
    wire _4473;
    wire [127:0] _4474;
    wire _4471;
    wire [127:0] _4475;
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
    wire [15:0] _4503;
    wire _4499;
    wire _4500;
    wire _4501;
    wire [15:0] _4504;
    wire _4483;
    wire _4484;
    wire [15:0] _4506;
    wire [15:0] _4508;
    wire [15:0] _319;
    reg [15:0] _405;
    wire [15:0] _4520;
    wire _4516;
    wire _4517;
    wire [8:0] _4495;
    wire _4496;
    wire [5:0] _4493;
    wire [5:0] _4492;
    wire _4494;
    wire [8:0] _4487;
    wire [8:0] _4509;
    wire [8:0] _4510;
    wire [8:0] _4512;
    wire [8:0] _320;
    reg [8:0] _4488;
    wire [2:0] _4489;
    wire _4491;
    wire [1:0] _4485;
    reg _4497;
    wire _4518;
    wire [15:0] _4521;
    wire _4513;
    wire _4514;
    wire [15:0] _4523;
    wire [15:0] _4525;
    wire [15:0] _321;
    reg [15:0] _402;
    wire [1:0] _805;
    reg [15:0] _806;
    wire _808;
    wire _876;
    reg [7:0] _387;
    wire [7:0] f_chg_now;
    wire _4527;
    wire [7:0] _4529;
    wire _4526;
    wire [7:0] _4530;
    wire [7:0] _4532;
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
    reg [2:0] _4480;
    wire [2:0] _4482;
    wire _4533;
    wire _1853;
    wire f_in_fetch;
    wire _1854;
    wire _1855;
    wire _4534;
    wire [15:0] _4543;
    wire [15:0] _4545;
    wire [15:0] _329;
    reg [15:0] _399;
    wire [1:0] _2074;
    reg [15:0] _2075;
    wire [15:0] _2073;
    wire _2076;
    wire [63:0] _756;
    wire _2071;
    wire _2069;
    wire _2070;
    wire _2072;
    wire _2077;
    wire _2082;
    wire _2090;
    wire f_viol_now;
    wire [2:0] _4551;
    wire [2:0] _4554;
    wire _4547;
    wire [2:0] _4555;
    wire _4546;
    wire [2:0] _4558;
    wire [2:0] _4560;
    wire [2:0] _330;
    reg [2:0] _415;
    wire _4563;
    wire [127:0] _4564;
    wire _4561;
    wire [127:0] _4565;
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
    wire [1:0] _4584;
    wire _4569;
    wire [1:0] _4571;
    wire _4567;
    wire [1:0] _4585;
    wire _4566;
    wire [1:0] _4588;
    wire _333;
    wire [1:0] _4590;
    wire [1:0] _4592;
    wire [1:0] _334;
    reg [1:0] _348;
    wire _1310;
    wire _336;
    wire _2875;
    wire _2877;
    wire _4594;
    wire _4604;
    wire _337;
    reg f_sweeping;
    wire _4616;
    wire _338;
    reg f_image_valid;
    wire _340;
    wire _2026;
    wire [7:0] _4640;
    wire [7:0] _341;
    reg [7:0] f_pout;
    wire _2800;
    wire [23:0] _343;
    wire [2:0] _2796;
    reg _2807;
    wire [7:0] _2871;
    wire [7:0] _4642;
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
    assign _1888 = _1882 + _1742;
    assign _1884 = _1882 == _1283;
    assign _1885 = ~ _1884;
    assign _1878 = _1875 & _662;
    assign _1879 = _1877 | _1878;
    assign _1886 = _1879 & _1885;
    assign _1889 = _1886 ? _1888 : _1882;
    assign _1891 = _32 ? _1285 : _1889;
    assign _29 = _1891;
    always @(posedge _326) begin
        if (_324)
            _1882 <= _1285;
        else
            _1882 <= _29;
    end
    assign _1903 = _1897 + _1742;
    assign _1899 = _1897 == _1283;
    assign _1900 = ~ _1899;
    assign _1901 = _1894 & _1900;
    assign _1904 = _1901 ? _1903 : _1897;
    assign _1906 = _32 ? _1285 : _1904;
    assign _30 = _1906;
    always @(posedge _326) begin
        if (_324)
            _1897 <= _1285;
        else
            _1897 <= _30;
    end
    assign _1919 = _1913 + _1742;
    assign _1915 = _1913 == _1283;
    assign _1916 = ~ _1915;
    assign _1917 = _1910 & _1916;
    assign _1920 = _1917 ? _1919 : _1913;
    assign _32 = host_drop_clear;
    assign _1922 = _32 ? _1285 : _1920;
    assign _33 = _1922;
    always @(posedge _326) begin
        if (_324)
            _1913 <= _1285;
        else
            _1913 <= _33;
    end
    assign _1923 = { _1913,
                     _1897,
                     _1882,
                     _1839,
                     _1737 };
    assign _1958 = 1'b1;
    assign _1936 = _1855 & _1935;
    assign _1954 = _1936 & _1953;
    assign _1959 = _1954 ? _1958 : _1957;
    assign _1961 = _50 ? _1128 : _1959;
    assign _35 = _1961;
    always @(posedge _326) begin
        if (_324)
            _1957 <= _1128;
        else
            _1957 <= _35;
    end
    assign _1967 = { _1965,
                     _1966 };
    assign _2017 = _2013 ? _2005 : _2016;
    assign _2019 = _50 ? _1136 : _2017;
    assign _40 = _2019;
    always @(posedge _326) begin
        if (_324)
            _2016 <= _1136;
        else
            _2016 <= _40;
    end
    assign _2012 = ~ _2011;
    assign _2002 = _1969 ? _1490 : _1463;
    assign _1998 = 3'b011;
    assign _1999 = _1982 ? _1998 : _1333;
    assign _2003 = _1977 ? _2002 : _1999;
    assign _1995 = 3'b101;
    assign _1994 = 3'b110;
    assign _1996 = _1989 ? _1995 : _1994;
    assign _2004 = _1986 ? _2003 : _1996;
    assign _1990 = _162 & _301;
    assign _1987 = _124 | _48;
    assign _1988 = _1987 | _46;
    assign _1989 = f_sweeping & _1988;
    assign _1991 = _1989 | _1990;
    assign _1983 = ~ f_image_valid;
    assign _1984 = _340 & _1983;
    assign _1965 = _1525 | _1503;
    assign _1980 = _43[1:1];
    assign _1981 = _1980 & _1965;
    assign _1966 = _1373 | _1351;
    assign _43 = host_lane_we;
    assign _1978 = _43[0:0];
    assign _1979 = _1978 & _1966;
    assign _1982 = _1979 | _1981;
    assign _1985 = _1982 | _1984;
    assign _44 = _1256;
    always @(posedge _326) begin
        if (_324)
            _1269 <= _1128;
        else
            _1269 <= _44;
    end
    assign _1974 = _1256 | _1269;
    assign _1973 = _48 & _1310;
    assign _1975 = _1973 & _1974;
    assign _1971 = ~ _1310;
    assign _46 = host_cov_re;
    assign _48 = host_cov_we;
    assign _1970 = _48 | _46;
    assign _1972 = _1970 & _1971;
    assign _1976 = _1972 | _1975;
    assign _1968 = ~ _1310;
    assign _1969 = _124 & _1968;
    assign _1977 = _1969 | _1976;
    assign _1986 = _1977 | _1985;
    assign _1992 = _1986 | _1991;
    assign _2005 = _1992 ? _2004 : _1136;
    assign _2007 = _2005 == _1136;
    assign _2008 = ~ _2007;
    assign _2013 = _2008 & _2012;
    assign _2021 = _2013 ? _1958 : _2011;
    assign _50 = host_err_clear;
    assign _2023 = _50 ? _1128 : _2021;
    assign _51 = _2023;
    always @(posedge _326) begin
        if (_324)
            _2011 <= _1128;
        else
            _2011 <= _51;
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
    assign _1908 = _1261 == _1264;
    assign _1909 = ~ _1908;
    assign _2024 = ~ _1256;
    assign _2025 = _1253 & _2024;
    assign _54 = _2025;
    always @(posedge _326) begin
        if (_324)
            _1256 <= _1128;
        else
            _1256 <= _54;
    end
    assign _56 = host_cover_en;
    assign _1253 = _1252 & _56;
    assign _1907 = _1253 & _1256;
    assign _1910 = _1907 & _1909;
    assign _2031 = _1910 ? _1958 : _2029;
    assign _2033 = _2026 ? _1128 : _2031;
    assign _57 = _2033;
    always @(posedge _326) begin
        if (_324)
            _2029 <= _1128;
        else
            _2029 <= _57;
    end
    assign _1894 = _91 & _1893;
    assign _2038 = _1894 ? _1958 : _2036;
    assign _2040 = _2026 ? _1128 : _2038;
    assign _59 = _2040;
    always @(posedge _326) begin
        if (_324)
            _2036 <= _1128;
        else
            _2036 <= _59;
    end
    assign _2044 = _302 & _1720;
    assign _1876 = ~ _1875;
    assign _1869 = _1851 & f_eng_push;
    assign _1877 = _1869 & _1876;
    assign _1821 = ~ _1820;
    assign _1817 = _1749 & _1816;
    assign _1822 = _1817 & _1821;
    assign _2041 = _1822 | _1877;
    assign _61 = _2041;
    assign _2042 = f_rx_push & _662;
    assign _2043 = _2042 | _61;
    assign _2045 = _2043 | _2044;
    assign _2050 = _2045 ? _1958 : _2048;
    assign _2052 = _2026 ? _1128 : _2050;
    assign _62 = _2052;
    always @(posedge _326) begin
        if (_324)
            _2048 <= _1128;
        else
            _2048 <= _62;
    end
    assign _2056 = _756[61:61];
    assign _2057 = _1854 & _2056;
    assign _2062 = _2057 ? _1958 : _2060;
    assign _66 = host_irq_ack;
    assign _2064 = _66 ? _1128 : _2062;
    assign _2066 = _2026 ? _1128 : _2064;
    assign _67 = _2066;
    always @(posedge _326) begin
        if (_324)
            _2060 <= _1128;
        else
            _2060 <= _67;
    end
    assign _2095 = f_policy == _2094;
    assign _2097 = _2095 ? _1958 : _2055;
    assign _2093 = f_policy == _2718;
    assign _2099 = _2093 ? _1958 : _2097;
    assign _2100 = f_viol_now ? _2099 : _2055;
    assign _2101 = _1252 ? _2055 : _2100;
    assign _2068 = _348 == _1277;
    assign _2102 = _2068 ? _2101 : _2055;
    assign _2104 = _2026 ? _1128 : _2102;
    assign _68 = _2104;
    always @(posedge _326) begin
        if (_324)
            _2055 <= _1128;
        else
            _2055 <= _68;
    end
    assign _2119 = ~ _2118;
    assign _70 = host_tx_wm;
    assign _2112 = { gnd,
                     _70 };
    assign _2113 = _2112 < _303;
    assign _2114 = ~ _2113;
    assign _72 = host_tx_wm_en;
    assign _2115 = _72 & _2114;
    assign _2107 = 5'b00001;
    assign _2105 = 5'b00000;
    assign _74 = host_rx_wm;
    assign _2106 = _74 == _2105;
    assign _2108 = _2106 ? _2107 : _74;
    assign _2109 = { gnd,
                     _2108 };
    assign _2110 = _160 < _2109;
    assign _2111 = ~ _2110;
    assign _2116 = _2111 | _2115;
    assign _2120 = _2116 | _2119;
    assign _2121 = _2120 | _2055;
    assign _2122 = _2121 | _2060;
    assign _77 = ram_cov_rdata;
    assign _2125 = 32'b00000000000000000000000000000000;
    assign _2123 = ~ f_sweeping;
    assign _2124 = _1310 & _2123;
    assign _2126 = _2124 ? _77 : _2125;
    assign _2499 = 3'b111;
    assign _2500 = _2131 == _2499;
    assign _2501 = _2128 & _2500;
    assign _2498 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _326) begin
        if (_324)
            _2502 <= _2498;
        else
            if (_2501)
                _2502 <= _90;
    end
    assign _2494 = _2131 == _1994;
    assign _2495 = _2128 & _2494;
    always @(posedge _326) begin
        if (_324)
            _2496 <= _2498;
        else
            if (_2495)
                _2496 <= _90;
    end
    assign _2488 = _2131 == _1995;
    assign _2489 = _2128 & _2488;
    always @(posedge _326) begin
        if (_324)
            _2490 <= _2498;
        else
            if (_2489)
                _2490 <= _90;
    end
    assign _2482 = _2131 == _1333;
    assign _2483 = _2128 & _2482;
    always @(posedge _326) begin
        if (_324)
            _2484 <= _2498;
        else
            if (_2483)
                _2484 <= _90;
    end
    assign _2476 = _2131 == _1998;
    assign _2477 = _2128 & _2476;
    always @(posedge _326) begin
        if (_324)
            _2478 <= _2498;
        else
            if (_2477)
                _2478 <= _90;
    end
    assign _2470 = _2131 == _1463;
    assign _2471 = _2128 & _2470;
    always @(posedge _326) begin
        if (_324)
            _2472 <= _2498;
        else
            if (_2471)
                _2472 <= _90;
    end
    assign _2464 = _2131 == _1490;
    assign _2465 = _2128 & _2464;
    always @(posedge _326) begin
        if (_324)
            _2466 <= _2498;
        else
            if (_2465)
                _2466 <= _90;
    end
    assign _2133 = _2131 + _1490;
    assign _2134 = _2128 ? _2133 : _2131;
    assign _80 = _2134;
    always @(posedge _326) begin
        if (_324)
            _2131 <= _1136;
        else
            _2131 <= _80;
    end
    assign _2458 = _2131 == _1136;
    assign _2459 = _2128 & _2458;
    assign _2425 = _2316 - _2421;
    assign _2142 = 29'b11111111111111111111111111111;
    assign _2141 = 29'b00000000000000000000000000000;
    assign _2144 = 29'b00000000000000000000000000001;
    assign _2145 = ts_hi_m1 + _2144;
    assign _2138 = ts_reg[2:0];
    assign _2140 = _2138 == _2499;
    assign _2146 = _2140 ? _2145 : ts_hi_m1;
    assign _81 = _2146;
    always @(posedge _326) begin
        if (_324)
            ts_hi_m1 <= _2142;
        else
            ts_hi_m1 <= _81;
    end
    assign _2423 = ts_reg[31:3];
    assign _2164 = _2151 + _1490;
    assign _2160 = _2151 == _2499;
    assign _2161 = ~ _2160;
    assign _2158 = _749[0:0];
    assign _2162 = _2158 & _2161;
    assign _2165 = _2162 ? _2164 : _2151;
    assign _2155 = _749[0:0];
    assign _2156 = ~ _2155;
    assign _2153 = _384[0:0];
    assign _2152 = f_chg_now[0:0];
    assign _2154 = _2152 & _2153;
    assign _2157 = _2154 & _2156;
    assign _2167 = _2157 ? _1490 : _2165;
    assign _2148 = _348 == _1276;
    assign _2168 = _2148 ? _2167 : _2151;
    assign _82 = _2168;
    always @(posedge _326) begin
        if (_324)
            _2151 <= _1136;
        else
            _2151 <= _82;
    end
    assign _2414 = _749[0:0];
    assign _2416 = _2414 ? _2151 : _1136;
    assign _2185 = _2172 + _1490;
    assign _2181 = _2172 == _2499;
    assign _2182 = ~ _2181;
    assign _2179 = _749[1:1];
    assign _2183 = _2179 & _2182;
    assign _2186 = _2183 ? _2185 : _2172;
    assign _2176 = _749[1:1];
    assign _2177 = ~ _2176;
    assign _2174 = _384[1:1];
    assign _2173 = f_chg_now[1:1];
    assign _2175 = _2173 & _2174;
    assign _2178 = _2175 & _2177;
    assign _2188 = _2178 ? _1490 : _2186;
    assign _2169 = _348 == _1276;
    assign _2189 = _2169 ? _2188 : _2172;
    assign _83 = _2189;
    always @(posedge _326) begin
        if (_324)
            _2172 <= _1136;
        else
            _2172 <= _83;
    end
    assign _2411 = _749[1:1];
    assign _2413 = _2411 ? _2172 : _1136;
    assign _2417 = _2373 ? _2416 : _2413;
    assign _2206 = _2193 + _1490;
    assign _2202 = _2193 == _2499;
    assign _2203 = ~ _2202;
    assign _2200 = _749[2:2];
    assign _2204 = _2200 & _2203;
    assign _2207 = _2204 ? _2206 : _2193;
    assign _2197 = _749[2:2];
    assign _2198 = ~ _2197;
    assign _2195 = _384[2:2];
    assign _2194 = f_chg_now[2:2];
    assign _2196 = _2194 & _2195;
    assign _2199 = _2196 & _2198;
    assign _2209 = _2199 ? _1490 : _2207;
    assign _2190 = _348 == _1276;
    assign _2210 = _2190 ? _2209 : _2193;
    assign _84 = _2210;
    always @(posedge _326) begin
        if (_324)
            _2193 <= _1136;
        else
            _2193 <= _84;
    end
    assign _2407 = _749[2:2];
    assign _2409 = _2407 ? _2193 : _1136;
    assign _2227 = _2214 + _1490;
    assign _2223 = _2214 == _2499;
    assign _2224 = ~ _2223;
    assign _2221 = _749[3:3];
    assign _2225 = _2221 & _2224;
    assign _2228 = _2225 ? _2227 : _2214;
    assign _2218 = _749[3:3];
    assign _2219 = ~ _2218;
    assign _2216 = _384[3:3];
    assign _2215 = f_chg_now[3:3];
    assign _2217 = _2215 & _2216;
    assign _2220 = _2217 & _2219;
    assign _2230 = _2220 ? _1490 : _2228;
    assign _2211 = _348 == _1276;
    assign _2231 = _2211 ? _2230 : _2214;
    assign _85 = _2231;
    always @(posedge _326) begin
        if (_324)
            _2214 <= _1136;
        else
            _2214 <= _85;
    end
    assign _2404 = _749[3:3];
    assign _2406 = _2404 ? _2214 : _1136;
    assign _2410 = _2376 ? _2409 : _2406;
    assign _2418 = _2375 ? _2417 : _2410;
    assign _2248 = _2235 + _1490;
    assign _2244 = _2235 == _2499;
    assign _2245 = ~ _2244;
    assign _2242 = _749[4:4];
    assign _2246 = _2242 & _2245;
    assign _2249 = _2246 ? _2248 : _2235;
    assign _2239 = _749[4:4];
    assign _2240 = ~ _2239;
    assign _2237 = _384[4:4];
    assign _2236 = f_chg_now[4:4];
    assign _2238 = _2236 & _2237;
    assign _2241 = _2238 & _2240;
    assign _2251 = _2241 ? _1490 : _2249;
    assign _2232 = _348 == _1276;
    assign _2252 = _2232 ? _2251 : _2235;
    assign _86 = _2252;
    always @(posedge _326) begin
        if (_324)
            _2235 <= _1136;
        else
            _2235 <= _86;
    end
    assign _2399 = _749[4:4];
    assign _2401 = _2399 ? _2235 : _1136;
    assign _2269 = _2256 + _1490;
    assign _2265 = _2256 == _2499;
    assign _2266 = ~ _2265;
    assign _2263 = _749[5:5];
    assign _2267 = _2263 & _2266;
    assign _2270 = _2267 ? _2269 : _2256;
    assign _2260 = _749[5:5];
    assign _2261 = ~ _2260;
    assign _2258 = _384[5:5];
    assign _2257 = f_chg_now[5:5];
    assign _2259 = _2257 & _2258;
    assign _2262 = _2259 & _2261;
    assign _2272 = _2262 ? _1490 : _2270;
    assign _2253 = _348 == _1276;
    assign _2273 = _2253 ? _2272 : _2256;
    assign _87 = _2273;
    always @(posedge _326) begin
        if (_324)
            _2256 <= _1136;
        else
            _2256 <= _87;
    end
    assign _2396 = _749[5:5];
    assign _2398 = _2396 ? _2256 : _1136;
    assign _2402 = _2380 ? _2401 : _2398;
    assign _2290 = _2277 + _1490;
    assign _2286 = _2277 == _2499;
    assign _2287 = ~ _2286;
    assign _2284 = _749[6:6];
    assign _2288 = _2284 & _2287;
    assign _2291 = _2288 ? _2290 : _2277;
    assign _2281 = _749[6:6];
    assign _2282 = ~ _2281;
    assign _2279 = _384[6:6];
    assign _2278 = f_chg_now[6:6];
    assign _2280 = _2278 & _2279;
    assign _2283 = _2280 & _2282;
    assign _2293 = _2283 ? _1490 : _2291;
    assign _2274 = _348 == _1276;
    assign _2294 = _2274 ? _2293 : _2277;
    assign _88 = _2294;
    always @(posedge _326) begin
        if (_324)
            _2277 <= _1136;
        else
            _2277 <= _88;
    end
    assign _2392 = _749[6:6];
    assign _2394 = _2392 ? _2277 : _1136;
    assign _2311 = _2298 + _1490;
    assign _2307 = _2298 == _2499;
    assign _2308 = ~ _2307;
    assign _2305 = _749[7:7];
    assign _2309 = _2305 & _2308;
    assign _2312 = _2309 ? _2311 : _2298;
    assign _2302 = _749[7:7];
    assign _2303 = ~ _2302;
    assign _2300 = _384[7:7];
    assign _2299 = f_chg_now[7:7];
    assign _2301 = _2299 & _2300;
    assign _2304 = _2301 & _2303;
    assign _2314 = _2304 ? _1490 : _2312;
    assign _2295 = _348 == _1276;
    assign _2315 = _2295 ? _2314 : _2298;
    assign _89 = _2315;
    always @(posedge _326) begin
        if (_324)
            _2298 <= _1136;
        else
            _2298 <= _89;
    end
    assign _2389 = _749[7:7];
    assign _2391 = _2389 ? _2298 : _1136;
    assign _2395 = _2383 ? _2394 : _2391;
    assign _2403 = _2382 ? _2402 : _2395;
    assign _2419 = _2379 ? _2418 : _2403;
    assign _2384 = _779[7:7];
    assign _2383 = _779[6:6];
    assign _2385 = _2383 | _2384;
    assign _2381 = _779[5:5];
    assign _2380 = _779[4:4];
    assign _2382 = _2380 | _2381;
    assign _2386 = _2382 | _2385;
    assign _2377 = _779[3:3];
    assign _2376 = _779[2:2];
    assign _2378 = _2376 | _2377;
    assign _2374 = _779[1:1];
    assign _2373 = _779[0:0];
    assign _2375 = _2373 | _2374;
    assign _2379 = _2375 | _2378;
    assign _2387 = _2379 | _2386;
    assign _2420 = _2387 ? _2419 : _1136;
    assign _2362 = f_watch[0:0];
    assign _2361 = _384[0:0];
    assign _2363 = _2361 & _2362;
    assign _2365 = _2363 ? _604 : _1136;
    assign _2357 = f_watch[1:1];
    assign _2356 = _384[1:1];
    assign _2358 = _2356 & _2357;
    assign _2360 = _2358 ? _583 : _1136;
    assign _2366 = _2360 < _2365;
    assign _2367 = _2366 ? _2365 : _2360;
    assign _2350 = f_watch[2:2];
    assign _2349 = _384[2:2];
    assign _2351 = _2349 & _2350;
    assign _2353 = _2351 ? _560 : _1136;
    assign _2345 = f_watch[3:3];
    assign _2344 = _384[3:3];
    assign _2346 = _2344 & _2345;
    assign _2348 = _2346 ? _539 : _1136;
    assign _2354 = _2348 < _2353;
    assign _2355 = _2354 ? _2353 : _2348;
    assign _2368 = _2355 < _2367;
    assign _2369 = _2368 ? _2367 : _2355;
    assign _2336 = f_watch[4:4];
    assign _2335 = _384[4:4];
    assign _2337 = _2335 & _2336;
    assign _2339 = _2337 ? _514 : _1136;
    assign _2331 = f_watch[5:5];
    assign _2330 = _384[5:5];
    assign _2332 = _2330 & _2331;
    assign _2334 = _2332 ? _493 : _1136;
    assign _2340 = _2334 < _2339;
    assign _2341 = _2340 ? _2339 : _2334;
    assign _2324 = f_watch[6:6];
    assign _2323 = _384[6:6];
    assign _2325 = _2323 & _2324;
    assign _2327 = _2325 ? _470 : _1136;
    assign _2319 = f_watch[7:7];
    assign _2318 = _384[7:7];
    assign _2320 = _2318 & _2319;
    assign _2322 = _2320 ? _449 : _1136;
    assign _2328 = _2322 < _2327;
    assign _2329 = _2328 ? _2327 : _2322;
    assign _2342 = _2329 < _2341;
    assign _2343 = _2342 ? _2341 : _2329;
    assign _2370 = _2343 < _2369;
    assign _2371 = _2370 ? _2369 : _2343;
    assign _2372 = f_unexp_now ? _2371 : _1136;
    assign _2421 = f_amb_now ? _2420 : _2372;
    assign _2316 = ts_reg[2:0];
    assign _2422 = _2316 < _2421;
    assign _2424 = _2422 ? ts_hi_m1 : _2423;
    assign _2426 = { _2424,
                     _2425 };
    assign _2430 = { _2426,
                     _1260,
                     _2429,
                     _371 };
    always @(posedge _326) begin
        if (_324)
            _2433 <= _2498;
        else
            _2433 <= _2430;
    end
    assign _90 = _2433;
    always @(posedge _326) begin
        if (_324)
            _2460 <= _2498;
        else
            if (_2459)
                _2460 <= _90;
    end
    assign _2453 = _2451 + _1490;
    assign _2117 = 4'b0000;
    assign _2442 = 4'b0001;
    assign _2443 = _92 + _2442;
    assign _2441 = _92 - _2442;
    assign _2444 = _2128 ? _2443 : _2441;
    assign _1892 = 4'b1000;
    assign _1893 = _92 == _1892;
    assign _2127 = ~ _1893;
    always @(posedge _326) begin
        if (_324)
            _2436 <= _1128;
        else
            _2436 <= f_viol_now;
    end
    assign _91 = _2436;
    assign _2128 = _91 & _2127;
    assign _2439 = _2128 ^ _2438;
    assign _2445 = _2439 ? _2444 : _92;
    always @(posedge _326) begin
        if (_324)
            _2448 <= _2117;
        else
            _2448 <= _2445;
    end
    assign _92 = _2448;
    assign _2118 = _92 == _2117;
    assign _2437 = ~ _2118;
    assign _94 = host_vlog_pop;
    assign _2438 = _94 & _2437;
    assign _2454 = _2438 ? _2453 : _2451;
    assign _95 = _2454;
    always @(posedge _326) begin
        if (_324)
            _2451 <= _1136;
        else
            _2451 <= _95;
    end
    always @* begin
        case (_2451)
        0:
            _2503 <= _2460;
        1:
            _2503 <= _2466;
        2:
            _2503 <= _2472;
        3:
            _2503 <= _2478;
        4:
            _2503 <= _2484;
        5:
            _2503 <= _2490;
        6:
            _2503 <= _2496;
        default:
            _2503 <= _2502;
        endcase
    end
    assign _2710 = 5'b11111;
    assign _2711 = _2510 == _2710;
    assign _2712 = _2507 & _2711;
    always @(posedge _326) begin
        if (_324)
            _2713 <= _1285;
        else
            if (_2712)
                _2713 <= _172;
    end
    assign _2704 = 5'b11110;
    assign _2705 = _2510 == _2704;
    assign _2706 = _2507 & _2705;
    always @(posedge _326) begin
        if (_324)
            _2707 <= _1285;
        else
            if (_2706)
                _2707 <= _172;
    end
    assign _2698 = 5'b11101;
    assign _2699 = _2510 == _2698;
    assign _2700 = _2507 & _2699;
    always @(posedge _326) begin
        if (_324)
            _2701 <= _1285;
        else
            if (_2700)
                _2701 <= _172;
    end
    assign _2692 = 5'b11100;
    assign _2693 = _2510 == _2692;
    assign _2694 = _2507 & _2693;
    always @(posedge _326) begin
        if (_324)
            _2695 <= _1285;
        else
            if (_2694)
                _2695 <= _172;
    end
    assign _2686 = 5'b11011;
    assign _2687 = _2510 == _2686;
    assign _2688 = _2507 & _2687;
    always @(posedge _326) begin
        if (_324)
            _2689 <= _1285;
        else
            if (_2688)
                _2689 <= _172;
    end
    assign _2680 = 5'b11010;
    assign _2681 = _2510 == _2680;
    assign _2682 = _2507 & _2681;
    always @(posedge _326) begin
        if (_324)
            _2683 <= _1285;
        else
            if (_2682)
                _2683 <= _172;
    end
    assign _2674 = 5'b11001;
    assign _2675 = _2510 == _2674;
    assign _2676 = _2507 & _2675;
    always @(posedge _326) begin
        if (_324)
            _2677 <= _1285;
        else
            if (_2676)
                _2677 <= _172;
    end
    assign _2668 = 5'b11000;
    assign _2669 = _2510 == _2668;
    assign _2670 = _2507 & _2669;
    always @(posedge _326) begin
        if (_324)
            _2671 <= _1285;
        else
            if (_2670)
                _2671 <= _172;
    end
    assign _2662 = 5'b10111;
    assign _2663 = _2510 == _2662;
    assign _2664 = _2507 & _2663;
    always @(posedge _326) begin
        if (_324)
            _2665 <= _1285;
        else
            if (_2664)
                _2665 <= _172;
    end
    assign _2656 = 5'b10110;
    assign _2657 = _2510 == _2656;
    assign _2658 = _2507 & _2657;
    always @(posedge _326) begin
        if (_324)
            _2659 <= _1285;
        else
            if (_2658)
                _2659 <= _172;
    end
    assign _2650 = 5'b10101;
    assign _2651 = _2510 == _2650;
    assign _2652 = _2507 & _2651;
    always @(posedge _326) begin
        if (_324)
            _2653 <= _1285;
        else
            if (_2652)
                _2653 <= _172;
    end
    assign _2644 = 5'b10100;
    assign _2645 = _2510 == _2644;
    assign _2646 = _2507 & _2645;
    always @(posedge _326) begin
        if (_324)
            _2647 <= _1285;
        else
            if (_2646)
                _2647 <= _172;
    end
    assign _2638 = 5'b10011;
    assign _2639 = _2510 == _2638;
    assign _2640 = _2507 & _2639;
    always @(posedge _326) begin
        if (_324)
            _2641 <= _1285;
        else
            if (_2640)
                _2641 <= _172;
    end
    assign _2632 = 5'b10010;
    assign _2633 = _2510 == _2632;
    assign _2634 = _2507 & _2633;
    always @(posedge _326) begin
        if (_324)
            _2635 <= _1285;
        else
            if (_2634)
                _2635 <= _172;
    end
    assign _2626 = 5'b10001;
    assign _2627 = _2510 == _2626;
    assign _2628 = _2507 & _2627;
    always @(posedge _326) begin
        if (_324)
            _2629 <= _1285;
        else
            if (_2628)
                _2629 <= _172;
    end
    assign _2620 = 5'b10000;
    assign _2621 = _2510 == _2620;
    assign _2622 = _2507 & _2621;
    always @(posedge _326) begin
        if (_324)
            _2623 <= _1285;
        else
            if (_2622)
                _2623 <= _172;
    end
    assign _2614 = 5'b01111;
    assign _2615 = _2510 == _2614;
    assign _2616 = _2507 & _2615;
    always @(posedge _326) begin
        if (_324)
            _2617 <= _1285;
        else
            if (_2616)
                _2617 <= _172;
    end
    assign _2608 = 5'b01110;
    assign _2609 = _2510 == _2608;
    assign _2610 = _2507 & _2609;
    always @(posedge _326) begin
        if (_324)
            _2611 <= _1285;
        else
            if (_2610)
                _2611 <= _172;
    end
    assign _2602 = 5'b01101;
    assign _2603 = _2510 == _2602;
    assign _2604 = _2507 & _2603;
    always @(posedge _326) begin
        if (_324)
            _2605 <= _1285;
        else
            if (_2604)
                _2605 <= _172;
    end
    assign _2596 = 5'b01100;
    assign _2597 = _2510 == _2596;
    assign _2598 = _2507 & _2597;
    always @(posedge _326) begin
        if (_324)
            _2599 <= _1285;
        else
            if (_2598)
                _2599 <= _172;
    end
    assign _2590 = 5'b01011;
    assign _2591 = _2510 == _2590;
    assign _2592 = _2507 & _2591;
    always @(posedge _326) begin
        if (_324)
            _2593 <= _1285;
        else
            if (_2592)
                _2593 <= _172;
    end
    assign _2584 = 5'b01010;
    assign _2585 = _2510 == _2584;
    assign _2586 = _2507 & _2585;
    always @(posedge _326) begin
        if (_324)
            _2587 <= _1285;
        else
            if (_2586)
                _2587 <= _172;
    end
    assign _2578 = 5'b01001;
    assign _2579 = _2510 == _2578;
    assign _2580 = _2507 & _2579;
    always @(posedge _326) begin
        if (_324)
            _2581 <= _1285;
        else
            if (_2580)
                _2581 <= _172;
    end
    assign _2572 = 5'b01000;
    assign _2573 = _2510 == _2572;
    assign _2574 = _2507 & _2573;
    always @(posedge _326) begin
        if (_324)
            _2575 <= _1285;
        else
            if (_2574)
                _2575 <= _172;
    end
    assign _2566 = 5'b00111;
    assign _2567 = _2510 == _2566;
    assign _2568 = _2507 & _2567;
    always @(posedge _326) begin
        if (_324)
            _2569 <= _1285;
        else
            if (_2568)
                _2569 <= _172;
    end
    assign _2560 = 5'b00110;
    assign _2561 = _2510 == _2560;
    assign _2562 = _2507 & _2561;
    always @(posedge _326) begin
        if (_324)
            _2563 <= _1285;
        else
            if (_2562)
                _2563 <= _172;
    end
    assign _2554 = 5'b00101;
    assign _2555 = _2510 == _2554;
    assign _2556 = _2507 & _2555;
    always @(posedge _326) begin
        if (_324)
            _2557 <= _1285;
        else
            if (_2556)
                _2557 <= _172;
    end
    assign _2548 = 5'b00100;
    assign _2549 = _2510 == _2548;
    assign _2550 = _2507 & _2549;
    always @(posedge _326) begin
        if (_324)
            _2551 <= _1285;
        else
            if (_2550)
                _2551 <= _172;
    end
    assign _2542 = 5'b00011;
    assign _2543 = _2510 == _2542;
    assign _2544 = _2507 & _2543;
    always @(posedge _326) begin
        if (_324)
            _2545 <= _1285;
        else
            if (_2544)
                _2545 <= _172;
    end
    assign _2536 = 5'b00010;
    assign _2537 = _2510 == _2536;
    assign _2538 = _2507 & _2537;
    always @(posedge _326) begin
        if (_324)
            _2539 <= _1285;
        else
            if (_2538)
                _2539 <= _172;
    end
    assign _2531 = _2510 == _2107;
    assign _2532 = _2507 & _2531;
    always @(posedge _326) begin
        if (_324)
            _2533 <= _1285;
        else
            if (_2532)
                _2533 <= _172;
    end
    assign _2512 = _2510 + _2107;
    assign _2513 = _2507 ? _2512 : _2510;
    assign _98 = _2513;
    always @(posedge _326) begin
        if (_324)
            _2510 <= _2105;
        else
            _2510 <= _98;
    end
    assign _2525 = _2510 == _2105;
    assign _2526 = _2507 & _2525;
    always @(posedge _326) begin
        if (_324)
            _2527 <= _1285;
        else
            if (_2526)
                _2527 <= _172;
    end
    assign _2520 = _2518 + _2107;
    assign _2521 = _2515 ? _2520 : _2518;
    assign _99 = _2521;
    always @(posedge _326) begin
        if (_324)
            _2518 <= _2105;
        else
            _2518 <= _99;
    end
    always @* begin
        case (_2518)
        0:
            _2714 <= _2527;
        1:
            _2714 <= _2533;
        2:
            _2714 <= _2539;
        3:
            _2714 <= _2545;
        4:
            _2714 <= _2551;
        5:
            _2714 <= _2557;
        6:
            _2714 <= _2563;
        7:
            _2714 <= _2569;
        8:
            _2714 <= _2575;
        9:
            _2714 <= _2581;
        10:
            _2714 <= _2587;
        11:
            _2714 <= _2593;
        12:
            _2714 <= _2599;
        13:
            _2714 <= _2605;
        14:
            _2714 <= _2611;
        15:
            _2714 <= _2617;
        16:
            _2714 <= _2623;
        17:
            _2714 <= _2629;
        18:
            _2714 <= _2635;
        19:
            _2714 <= _2641;
        20:
            _2714 <= _2647;
        21:
            _2714 <= _2653;
        22:
            _2714 <= _2659;
        23:
            _2714 <= _2665;
        24:
            _2714 <= _2671;
        25:
            _2714 <= _2677;
        26:
            _2714 <= _2683;
        27:
            _2714 <= _2689;
        28:
            _2714 <= _2695;
        29:
            _2714 <= _2701;
        30:
            _2714 <= _2707;
        default:
            _2714 <= _2713;
        endcase
    end
    assign _2715 = 32'b00000000000000000000000000000001;
    assign _2716 = ts_reg + _2715;
    assign _103 = _2716;
    always @(posedge _326) begin
        if (_324)
            ts_reg <= _2125;
        else
            ts_reg <= _103;
    end
    assign _2718 = 2'b00;
    assign _2427 = { _2082,
                     f_unexp_now };
    assign _2429 = f_amb_now ? _2718 : _2427;
    always @(posedge _326) begin
        if (_324)
            _2719 <= _2718;
        else
            _2719 <= _2429;
    end
    always @(posedge _326) begin
        if (_324)
            _2722 <= _1128;
        else
            _2722 <= f_viol_now;
    end
    always @(posedge _326) begin
        if (_324)
            _2725 <= _2718;
        else
            _2725 <= f_winner;
    end
    always @(posedge _326) begin
        if (_324)
            _2728 <= _1128;
        else
            _2728 <= _1252;
    end
    assign _2729 = _756[60:60];
    assign _2730 = f_in_eval & _2729;
    assign _2731 = ~ _1310;
    assign _2872 = _116 & _2871;
    assign _2873 = ~ _2872;
    assign _2753 = _756[23:16];
    assign _2751 = _773[86:79];
    assign _2750 = _767[86:79];
    assign _2749 = _761[86:79];
    assign _2748 = _364[86:79];
    always @* begin
        case (f_winner)
        0:
            _2752 <= _2748;
        1:
            _2752 <= _2749;
        2:
            _2752 <= _2750;
        default:
            _2752 <= _2751;
        endcase
    end
    assign _2754 = _1854 ? _2753 : _2752;
    assign _2755 = _2754 & _2745;
    assign _2746 = ~ _2745;
    assign _2747 = f_poe & _2746;
    assign _2756 = _2747 | _2755;
    assign _2790 = _2756 | _2789;
    assign _2791 = _2735 ? _2790 : f_poe;
    assign _2793 = _333 ? _1285 : _2791;
    assign _2795 = _2026 ? _1285 : _2793;
    assign _113 = _2795;
    always @(posedge _326) begin
        if (_324)
            f_poe <= _1285;
        else
            f_poe <= _113;
    end
    assign _2874 = f_poe & _2873;
    assign _116 = host_open_drain;
    assign _4641 = ~ _116;
    assign _2869 = f_lane1_out & _2863;
    assign _2868 = ~ f_lane1_out;
    assign _2866 = ~ f_lane0_out;
    assign _2867 = _2866 & _2863;
    assign _2865 = f_lane0_out & _2863;
    assign _2864 = ~ f_lane0_out;
    assign _2863 = f_pout[0:0];
    assign _2862 = _343[2:0];
    always @* begin
        case (_2862)
        0:
            _2870 <= _2863;
        1:
            _2870 <= f_lane0_out;
        2:
            _2870 <= _2864;
        3:
            _2870 <= _2865;
        4:
            _2870 <= _2867;
        5:
            _2870 <= f_lane1_out;
        6:
            _2870 <= _2868;
        default:
            _2870 <= _2869;
        endcase
    end
    assign _2860 = f_lane1_out & _2854;
    assign _2859 = ~ f_lane1_out;
    assign _2857 = ~ f_lane0_out;
    assign _2858 = _2857 & _2854;
    assign _2856 = f_lane0_out & _2854;
    assign _2855 = ~ f_lane0_out;
    assign _2854 = f_pout[1:1];
    assign _2853 = _343[5:3];
    always @* begin
        case (_2853)
        0:
            _2861 <= _2854;
        1:
            _2861 <= f_lane0_out;
        2:
            _2861 <= _2855;
        3:
            _2861 <= _2856;
        4:
            _2861 <= _2858;
        5:
            _2861 <= f_lane1_out;
        6:
            _2861 <= _2859;
        default:
            _2861 <= _2860;
        endcase
    end
    assign _2851 = f_lane1_out & _2845;
    assign _2850 = ~ f_lane1_out;
    assign _2848 = ~ f_lane0_out;
    assign _2849 = _2848 & _2845;
    assign _2847 = f_lane0_out & _2845;
    assign _2846 = ~ f_lane0_out;
    assign _2845 = f_pout[2:2];
    assign _2844 = _343[8:6];
    always @* begin
        case (_2844)
        0:
            _2852 <= _2845;
        1:
            _2852 <= f_lane0_out;
        2:
            _2852 <= _2846;
        3:
            _2852 <= _2847;
        4:
            _2852 <= _2849;
        5:
            _2852 <= f_lane1_out;
        6:
            _2852 <= _2850;
        default:
            _2852 <= _2851;
        endcase
    end
    assign _2842 = f_lane1_out & _2836;
    assign _2841 = ~ f_lane1_out;
    assign _2839 = ~ f_lane0_out;
    assign _2840 = _2839 & _2836;
    assign _2838 = f_lane0_out & _2836;
    assign _2837 = ~ f_lane0_out;
    assign _2836 = f_pout[3:3];
    assign _2835 = _343[11:9];
    always @* begin
        case (_2835)
        0:
            _2843 <= _2836;
        1:
            _2843 <= f_lane0_out;
        2:
            _2843 <= _2837;
        3:
            _2843 <= _2838;
        4:
            _2843 <= _2840;
        5:
            _2843 <= f_lane1_out;
        6:
            _2843 <= _2841;
        default:
            _2843 <= _2842;
        endcase
    end
    assign _2833 = f_lane1_out & _2827;
    assign _2832 = ~ f_lane1_out;
    assign _2830 = ~ f_lane0_out;
    assign _2831 = _2830 & _2827;
    assign _2829 = f_lane0_out & _2827;
    assign _2828 = ~ f_lane0_out;
    assign _2827 = f_pout[4:4];
    assign _2826 = _343[14:12];
    always @* begin
        case (_2826)
        0:
            _2834 <= _2827;
        1:
            _2834 <= f_lane0_out;
        2:
            _2834 <= _2828;
        3:
            _2834 <= _2829;
        4:
            _2834 <= _2831;
        5:
            _2834 <= f_lane1_out;
        6:
            _2834 <= _2832;
        default:
            _2834 <= _2833;
        endcase
    end
    assign _2824 = f_lane1_out & _2818;
    assign _2823 = ~ f_lane1_out;
    assign _2821 = ~ f_lane0_out;
    assign _2822 = _2821 & _2818;
    assign _2820 = f_lane0_out & _2818;
    assign _2819 = ~ f_lane0_out;
    assign _2818 = f_pout[5:5];
    assign _2817 = _343[17:15];
    always @* begin
        case (_2817)
        0:
            _2825 <= _2818;
        1:
            _2825 <= f_lane0_out;
        2:
            _2825 <= _2819;
        3:
            _2825 <= _2820;
        4:
            _2825 <= _2822;
        5:
            _2825 <= f_lane1_out;
        6:
            _2825 <= _2823;
        default:
            _2825 <= _2824;
        endcase
    end
    assign _2815 = f_lane1_out & _2809;
    assign _2814 = ~ f_lane1_out;
    assign _2812 = ~ f_lane0_out;
    assign _2813 = _2812 & _2809;
    assign _2811 = f_lane0_out & _2809;
    assign _2810 = ~ f_lane0_out;
    assign _2809 = f_pout[6:6];
    assign _2808 = _343[20:18];
    always @* begin
        case (_2808)
        0:
            _2816 <= _2809;
        1:
            _2816 <= f_lane0_out;
        2:
            _2816 <= _2810;
        3:
            _2816 <= _2811;
        4:
            _2816 <= _2813;
        5:
            _2816 <= f_lane1_out;
        6:
            _2816 <= _2814;
        default:
            _2816 <= _2815;
        endcase
    end
    assign _2806 = f_lane1_out & _2800;
    assign _2805 = ~ f_lane1_out;
    assign _2803 = ~ f_lane0_out;
    assign _2804 = _2803 & _2800;
    assign _2802 = f_lane0_out & _2800;
    assign _2801 = ~ f_lane0_out;
    assign _4633 = { _4631,
                     _4630 };
    assign _4630 = _653[0:0];
    assign _4631 = { _4630,
                     _4630 };
    assign _4632 = { _4631,
                     _4631 };
    assign _4634 = { _4632,
                     _4633 };
    assign _4635 = { _4634,
                     _4630 };
    assign _4636 = _4635 & _2789;
    assign _2787 = _2783 & _2781;
    assign _2786 = _2783 & _2779;
    assign _2785 = _2783 & _2776;
    assign _2783 = ~ _2770;
    assign _2784 = _2783 & _2773;
    assign _2781 = _2778 & _2775;
    assign _2782 = _2770 & _2781;
    assign _2778 = ~ _2771;
    assign _2779 = _2778 & _2772;
    assign _2780 = _2770 & _2779;
    assign _2775 = ~ _2772;
    assign _2776 = _2771 & _2775;
    assign _2777 = _2770 & _2776;
    assign _2772 = _2769[0:0];
    assign _2771 = _2769[1:1];
    assign _2773 = _2771 & _2772;
    assign _2770 = _2769[2:2];
    assign _2774 = _2770 & _2773;
    assign _2788 = { _2774,
                     _2777,
                     _2780,
                     _2782,
                     _2784,
                     _2785,
                     _2786,
                     _2787 };
    assign _2757 = ~ _1854;
    assign _2763 = _2757 & _2762;
    assign _2789 = _2763 ? _2788 : _1285;
    assign _4628 = ~ _2789;
    assign _4624 = _756[15:8];
    assign _4622 = _773[78:71];
    assign _4621 = _767[78:71];
    assign _4620 = _761[78:71];
    assign _4619 = _364[78:71];
    always @* begin
        case (f_winner)
        0:
            _4623 <= _4619;
        1:
            _4623 <= _4620;
        2:
            _4623 <= _4621;
        default:
            _4623 <= _4622;
        endcase
    end
    assign _4625 = _1854 ? _4624 : _4623;
    assign _4626 = _4625 & _2745;
    assign _2744 = _756[7:0];
    assign _2742 = _773[70:63];
    assign _2741 = _767[70:63];
    assign _2740 = _761[70:63];
    assign _2739 = _364[70:63];
    always @* begin
        case (f_winner)
        0:
            _2743 <= _2739;
        1:
            _2743 <= _2740;
        2:
            _2743 <= _2741;
        default:
            _2743 <= _2742;
        endcase
    end
    assign _2745 = _1854 ? _2744 : _2743;
    assign _4617 = ~ _2745;
    assign _4618 = f_pout & _4617;
    assign _4627 = _4618 | _4626;
    assign _4629 = _4627 & _4628;
    assign _4637 = _4629 | _4636;
    assign _2733 = _704 == _2718;
    assign _2734 = _2733 | _706;
    assign _2735 = _1855 & _2734;
    assign _4638 = _2735 ? _4637 : f_pout;
    assign _118 = host_crc_expect;
    assign _4610 = 32'b11111111111111111111111111111111;
    assign _2986 = 32'b11101101101110001000001100100000;
    assign _2984 = _2978[31:1];
    assign _2985 = { _1128,
                     _2984 };
    assign _2987 = _2985 ^ _2986;
    assign _2981 = _2978[31:1];
    assign _2982 = { _1128,
                     _2981 };
    assign _2974 = _2968[31:1];
    assign _2975 = { _1128,
                     _2974 };
    assign _2977 = _2975 ^ _2986;
    assign _2971 = _2968[31:1];
    assign _2972 = { _1128,
                     _2971 };
    assign _2964 = _2958[31:1];
    assign _2965 = { _1128,
                     _2964 };
    assign _2967 = _2965 ^ _2986;
    assign _2961 = _2958[31:1];
    assign _2962 = { _1128,
                     _2961 };
    assign _2954 = _2948[31:1];
    assign _2955 = { _1128,
                     _2954 };
    assign _2957 = _2955 ^ _2986;
    assign _2951 = _2948[31:1];
    assign _2952 = { _1128,
                     _2951 };
    assign _2944 = _2938[31:1];
    assign _2945 = { _1128,
                     _2944 };
    assign _2947 = _2945 ^ _2986;
    assign _2941 = _2938[31:1];
    assign _2942 = { _1128,
                     _2941 };
    assign _2934 = _2928[31:1];
    assign _2935 = { _1128,
                     _2934 };
    assign _2937 = _2935 ^ _2986;
    assign _2931 = _2928[31:1];
    assign _2932 = { _1128,
                     _2931 };
    assign _2924 = _2918[31:1];
    assign _2925 = { _1128,
                     _2924 };
    assign _2927 = _2925 ^ _2986;
    assign _2921 = _2918[31:1];
    assign _2922 = { _1128,
                     _2921 };
    assign _2914 = _2908[31:1];
    assign _2915 = { _1128,
                     _2914 };
    assign _2917 = _2915 ^ _2986;
    assign _2911 = _2908[31:1];
    assign _2912 = { _1128,
                     _2911 };
    assign _2905 = _318[127:120];
    assign _2904 = _318[119:112];
    assign _2903 = _318[111:104];
    assign _2902 = _318[103:96];
    assign _2901 = _318[95:88];
    assign _2900 = _318[87:80];
    assign _2899 = _318[79:72];
    assign _2898 = _318[71:64];
    assign _2897 = _318[63:56];
    assign _2896 = _318[55:48];
    assign _2895 = _318[47:40];
    assign _2894 = _318[39:32];
    assign _2893 = _318[31:24];
    assign _2892 = _318[23:16];
    assign _2891 = _318[15:8];
    assign _2890 = _318[7:0];
    assign _2887 = 13'b0000000000001;
    assign _2888 = f_sw_cnt - _2887;
    assign _2889 = _2888[3:0];
    always @* begin
        case (_2889)
        0:
            _2906 <= _2890;
        1:
            _2906 <= _2891;
        2:
            _2906 <= _2892;
        3:
            _2906 <= _2893;
        4:
            _2906 <= _2894;
        5:
            _2906 <= _2895;
        6:
            _2906 <= _2896;
        7:
            _2906 <= _2897;
        8:
            _2906 <= _2898;
        9:
            _2906 <= _2899;
        10:
            _2906 <= _2900;
        11:
            _2906 <= _2901;
        12:
            _2906 <= _2902;
        13:
            _2906 <= _2903;
        14:
            _2906 <= _2904;
        default:
            _2906 <= _2905;
        endcase
    end
    assign _2886 = 24'b000000000000000000000000;
    assign _2907 = { _2886,
                     _2906 };
    assign _2884 = f_sw_cnt == _1143;
    assign _2885 = ~ _2884;
    assign _2989 = _2885 ? _2988 : _2882;
    assign _2882 = _2877 ? _4610 : _2880;
    assign _2990 = f_sweeping ? _2989 : _2882;
    assign _119 = _2990;
    always @(posedge _326) begin
        if (_324)
            _2880 <= _4610;
        else
            _2880 <= _119;
    end
    assign _2908 = _2880 ^ _2907;
    assign _2909 = _2908[0:0];
    assign _2918 = _2909 ? _2917 : _2912;
    assign _2919 = _2918[0:0];
    assign _2928 = _2919 ? _2927 : _2922;
    assign _2929 = _2928[0:0];
    assign _2938 = _2929 ? _2937 : _2932;
    assign _2939 = _2938[0:0];
    assign _2948 = _2939 ? _2947 : _2942;
    assign _2949 = _2948[0:0];
    assign _2958 = _2949 ? _2957 : _2952;
    assign _2959 = _2958[0:0];
    assign _2968 = _2959 ? _2967 : _2962;
    assign _2969 = _2968[0:0];
    assign _2978 = _2969 ? _2977 : _2972;
    assign _2979 = _2978[0:0];
    assign _2988 = _2979 ? _2987 : _2982;
    assign _4611 = _2988 ^ _4610;
    assign f_sw_match = _4611 == _118;
    assign _4613 = f_sw_last ? f_sw_match : _4609;
    assign _4615 = _4597 ? _1128 : _4613;
    assign _1331 = ~ f_sweeping;
    assign _1330 = _124 & _1310;
    assign f_store_we = _1330 & _1331;
    assign _4605 = f_store_we | _122;
    assign _4607 = _4605 ? _1128 : f_image_valid;
    assign _4609 = _2877 ? _1128 : _4607;
    assign _4598 = 13'b1000000000000;
    assign _2994 = f_sw_cnt + _2887;
    assign _2992 = _2877 ? _1143 : f_sw_cnt;
    assign _2995 = f_sweeping ? _2994 : _2992;
    assign _120 = _2995;
    always @(posedge _326) begin
        if (_324)
            f_sw_cnt <= _1143;
        else
            f_sw_cnt <= _120;
    end
    assign f_sw_last = f_sw_cnt == _4598;
    assign _4601 = f_sw_last ? _1128 : _4594;
    assign _122 = host_crc_expect_we;
    assign _124 = host_rec_we;
    assign _4595 = _340 | _124;
    assign _4596 = _4595 | _122;
    assign _4597 = f_sweeping & _4596;
    assign _4603 = _4597 ? _1128 : _4601;
    assign _2876 = ~ f_sweeping;
    assign _4587 = _1854 ? _1277 : _348;
    assign _4583 = _3011 ? _1276 : _348;
    assign _2094 = 2'b11;
    assign _4574 = f_policy == _2094;
    assign _4576 = _4574 ? _2718 : _348;
    assign _4573 = f_policy == _1277;
    assign _4578 = _4573 ? _1276 : _4576;
    assign _4572 = f_policy == _2718;
    assign _4580 = _4572 ? _2718 : _4578;
    assign _4581 = f_viol_now ? _4580 : _348;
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
    assign _1233 = _1231 == _2117;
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
    assign _733 = _731 == _2117;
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
    assign _4557 = _415 + _1490;
    assign _1259 = 6'b000000;
    assign _126 = host_start_loc;
    assign _3012 = _3011 ? _3009 : _1260;
    assign _128 = host_recover_loc;
    assign _2999 = _2026 ? _128 : _2998;
    assign _129 = _2999;
    always @(posedge _326) begin
        if (_324)
            _2998 <= _1259;
        else
            _2998 <= _129;
    end
    assign _3002 = f_policy == _1277;
    assign _3003 = _3002 ? _2998 : _1260;
    assign _3004 = f_viol_now ? _3003 : _1260;
    assign _3013 = _1252 ? _3012 : _3004;
    assign _3000 = _348 == _1277;
    assign _3014 = _3000 ? _3013 : _1260;
    assign _3015 = _2026 ? _126 : _3014;
    assign _130 = _3015;
    always @(posedge _326) begin
        if (_324)
            _1260 <= _1259;
        else
            _1260 <= _130;
    end
    assign _3008 = _773[110:105];
    assign _3007 = _767[110:105];
    assign _3006 = _761[110:105];
    assign _3005 = _364[110:105];
    always @* begin
        case (f_winner)
        0:
            _3009 <= _3005;
        1:
            _3009 <= _3006;
        2:
            _3009 <= _3007;
        default:
            _3009 <= _3008;
        endcase
    end
    assign _3010 = _3009 == _1260;
    assign _3011 = ~ _3010;
    assign _4553 = _3011 ? _1136 : _415;
    assign _4548 = f_policy == _1277;
    assign _4550 = _4548 ? _1136 : _415;
    assign _2085 = f_changed_all & f_watch;
    assign _2087 = _2085 == _1285;
    assign _2088 = ~ _2087;
    assign _2083 = ~ _1252;
    assign _2084 = f_in_eval & _2083;
    assign f_unexp_now = _2084 & _2088;
    assign _3019 = ~ f_amb_now;
    assign _3020 = _2082 & _3019;
    assign _3022 = _3020 ? _1958 : _3018;
    assign _3023 = _1252 ? _3018 : _3022;
    assign _3018 = _1855 ? _1128 : _2080;
    assign _3016 = _348 == _1277;
    assign _3024 = _3016 ? _3023 : _3018;
    assign _131 = _3024;
    always @(posedge _326) begin
        if (_324)
            _2080 <= _1128;
        else
            _2080 <= _131;
    end
    assign _2081 = ~ _2080;
    assign _4539 = 16'b0000000000000001;
    assign _4540 = _399 + _4539;
    assign _4536 = _399 == _1125;
    assign _4537 = ~ _4536;
    assign _4538 = _4497 & _4537;
    assign _4541 = _4538 ? _4540 : _399;
    assign _4481 = _756[26:24];
    assign _4479 = _773[93:91];
    assign _4478 = _767[93:91];
    assign _4477 = _761[93:91];
    assign _4476 = _364[93:91];
    assign _1061 = f_chgmask2 & f_multi_eff;
    assign _1063 = _1061 == _1285;
    assign _1054 = _1011 == _1125;
    assign _1050 = _1011 == _1235;
    assign _1051 = _1050 & _1031;
    assign _1048 = _947 == _1007;
    assign _1052 = _1048 | _1051;
    assign _1055 = _946 ? _1054 : _1052;
    assign _1045 = _665[3:0];
    assign _1047 = _1045 == _2117;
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
    assign _1068 = f_fire2 ? _1277 : _2094;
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
    assign _3029 = _384 & f_chg_now;
    assign _3030 = _749 | _3029;
    assign _3026 = _348 == _1277;
    assign _3028 = _3026 ? _1285 : _749;
    assign _3025 = _348 == _1276;
    assign _3031 = _3025 ? _3030 : _3028;
    assign _3033 = _2026 ? _1285 : _3031;
    assign _132 = _3033;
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
    assign _909 = _907 == _2117;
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
    assign _3034 = _2026 ? _134 : _704;
    assign _135 = _3034;
    always @(posedge _326) begin
        if (_324)
            _704 <= _2718;
        else
            _704 <= _135;
    end
    assign _706 = _704 == _1277;
    assign _883 = ~ _706;
    assign _920 = _883 | _919;
    assign _880 = _761[62:62];
    assign _3038 = _1641 ? _1958 : _3036;
    assign _3036 = _1611 ? _1958 : _697;
    assign _3039 = _1596 ? _3038 : _3036;
    assign _3041 = _1501 ? _1128 : _3039;
    assign _3043 = _1499 ? _1128 : _3041;
    assign _136 = _3043;
    always @(posedge _326) begin
        if (_324)
            _697 <= _1128;
        else
            _697 <= _136;
    end
    assign _3050 = _3049 ^ _141;
    assign _3051 = _3050 & _139;
    assign _3053 = _3051 == _1235;
    assign _3044 = ~ _204;
    assign _3054 = _3044 & _3053;
    assign _3056 = _3054 ? _1958 : _694;
    assign _3057 = _1750 ? _3056 : _694;
    assign _3058 = _1641 ? _694 : _3057;
    assign _3059 = _1596 ? _3058 : _694;
    assign _3061 = _1501 ? _1128 : _3059;
    assign _3063 = _1499 ? _1128 : _3061;
    assign _137 = _3063;
    always @(posedge _326) begin
        if (_324)
            _694 <= _1128;
        else
            _694 <= _137;
    end
    assign _139 = host_lane1_sync_mask;
    assign _141 = host_lane1_sync;
    assign _3101 = g_crc[31:16];
    assign _3102 = _3101 ^ _141;
    assign _3103 = _3102 & _139;
    assign _3105 = _3103 == _1235;
    assign _3076 = _1632 == _3075;
    assign _3077 = ~ _3076;
    assign _3079 = _3070 ? _3078 : g_crc_bad;
    assign _3080 = _1750 ? _3079 : g_crc_bad;
    assign _3081 = _1641 ? g_crc_bad : _3080;
    assign _3082 = _1596 ? _3081 : g_crc_bad;
    assign _3084 = _1501 ? _1128 : _3082;
    assign _142 = _3084;
    always @(posedge _326) begin
        if (_324)
            g_crc_bad <= _1128;
        else
            g_crc_bad <= _142;
    end
    assign _3078 = g_crc_bad | _3077;
    assign _3095 = ~ _3078;
    assign _3093 = 6'b000001;
    assign _3094 = g_left == _3093;
    assign _3096 = _3094 ? _3095 : _691;
    assign _3097 = _3070 ? _3096 : _691;
    assign _3098 = _1750 ? _3097 : _691;
    assign _3099 = _1641 ? _691 : _3098;
    assign _3100 = _1596 ? _3099 : _691;
    assign _3088 = ~ _1499;
    assign _3086 = ~ _1501;
    assign _3085 = _1780 & _204;
    assign _3087 = _3085 & _3086;
    assign _3089 = _3087 & _3088;
    assign _143 = _3089;
    always @(posedge _326) begin
        if (_324)
            g_resid_chk <= _1128;
        else
            g_resid_chk <= _143;
    end
    assign _3106 = g_resid_chk ? _3105 : _3100;
    assign _3108 = _1501 ? _1128 : _3106;
    assign _3110 = _1499 ? _1128 : _3108;
    assign _144 = _3110;
    always @(posedge _326) begin
        if (_324)
            _691 <= _1128;
        else
            _691 <= _144;
    end
    assign _3114 = _1489 ? _1958 : _3112;
    assign _3112 = _1459 ? _1958 : _683;
    assign _3115 = _1444 ? _3114 : _3112;
    assign _3117 = _1349 ? _1128 : _3115;
    assign _3119 = _1347 ? _1128 : _3117;
    assign _145 = _3119;
    always @(posedge _326) begin
        if (_324)
            _683 <= _1128;
        else
            _683 <= _145;
    end
    assign _3126 = _3125 ^ _150;
    assign _3127 = _3126 & _148;
    assign _3129 = _3127 == _1235;
    assign _3120 = ~ _265;
    assign _3130 = _3120 & _3129;
    assign _3132 = _3130 ? _1958 : _680;
    assign _3133 = _1652 ? _3132 : _680;
    assign _3134 = _1489 ? _680 : _3133;
    assign _3135 = _1444 ? _3134 : _680;
    assign _3137 = _1349 ? _1128 : _3135;
    assign _3139 = _1347 ? _1128 : _3137;
    assign _146 = _3139;
    always @(posedge _326) begin
        if (_324)
            _680 <= _1128;
        else
            _680 <= _146;
    end
    assign _148 = host_lane0_sync_mask;
    assign _150 = host_lane0_sync;
    assign _3177 = g_crc_0[31:16];
    assign _3178 = _3177 ^ _150;
    assign _3179 = _3178 & _148;
    assign _3181 = _3179 == _1235;
    assign _3152 = _1480 == _3151;
    assign _3153 = ~ _3152;
    assign _3155 = _3146 ? _3154 : g_crc_bad_0;
    assign _3156 = _1652 ? _3155 : g_crc_bad_0;
    assign _3157 = _1489 ? g_crc_bad_0 : _3156;
    assign _3158 = _1444 ? _3157 : g_crc_bad_0;
    assign _3160 = _1349 ? _1128 : _3158;
    assign _151 = _3160;
    always @(posedge _326) begin
        if (_324)
            g_crc_bad_0 <= _1128;
        else
            g_crc_bad_0 <= _151;
    end
    assign _3154 = g_crc_bad_0 | _3153;
    assign _3171 = ~ _3154;
    assign _3170 = g_left_0 == _3093;
    assign _3172 = _3170 ? _3171 : _677;
    assign _3173 = _3146 ? _3172 : _677;
    assign _3174 = _1652 ? _3173 : _677;
    assign _3175 = _1489 ? _677 : _3174;
    assign _3176 = _1444 ? _3175 : _677;
    assign _3164 = ~ _1347;
    assign _3162 = ~ _1349;
    assign _3161 = _1682 & _265;
    assign _3163 = _3161 & _3162;
    assign _3165 = _3163 & _3164;
    assign _152 = _3165;
    always @(posedge _326) begin
        if (_324)
            g_resid_chk_0 <= _1128;
        else
            g_resid_chk_0 <= _152;
    end
    assign _3182 = g_resid_chk_0 ? _3181 : _3176;
    assign _3184 = _1349 ? _1128 : _3182;
    assign _3186 = _1347 ? _1128 : _3184;
    assign _153 = _3186;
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
    assign _3191 = _665[10:10];
    assign _3190 = _665[12:12];
    assign _3192 = _3190 ^ _3191;
    assign _3189 = _665[13:13];
    assign _3193 = _3189 ^ _3192;
    assign _3188 = _665[15:15];
    assign _3194 = _3188 ^ _3193;
    assign _3187 = _665[14:0];
    assign _3195 = { _3187,
                     _3194 };
    assign _156 = _3195;
    always @(posedge _326) begin
        if (_324)
            _665 <= _664;
        else
            _665 <= _156;
    end
    assign _666 = _665[0:0];
    assign _661 = 6'b100000;
    assign _3208 = _160 + _3093;
    assign _3206 = _160 - _3093;
    assign _3209 = _2507 ? _3208 : _3206;
    assign _2505 = _160 == _1259;
    assign _2514 = ~ _2505;
    assign _158 = host_rx_pop;
    assign _2515 = _158 & _2514;
    assign _2506 = ~ _662;
    assign _3202 = ~ _3201;
    assign _3198 = _1851 | f_eng_push;
    assign _3196 = _1749 | _1816;
    assign _3197 = _1718 | _3196;
    assign _3199 = _3197 | _3198;
    assign _3203 = _3199 & _3202;
    assign f_rx_push = _3203;
    assign _2507 = f_rx_push & _2506;
    assign _3204 = _2507 ^ _2515;
    assign _3210 = _3204 ? _3209 : _160;
    always @(posedge _326) begin
        if (_324)
            _3213 <= _1259;
        else
            _3213 <= _3210;
    end
    assign _160 = _3213;
    assign _662 = _160 == _661;
    assign _658 = _657[0:0];
    assign _4292 = _653[7:1];
    assign _4293 = { vdd,
                     _4292 };
    assign _4290 = _4282[7:7];
    assign _4289 = _4282[6:6];
    assign _4288 = _4282[5:5];
    assign _4287 = _4282[4:4];
    assign _4286 = _4282[3:3];
    assign _4285 = _4282[2:2];
    assign _4284 = _4282[1:1];
    assign _4283 = _4282[0:0];
    assign _4291 = { _4283,
                     _4284,
                     _4285,
                     _4286,
                     _4287,
                     _4288,
                     _4289,
                     _4290 };
    assign _4275 = _303 + _3093;
    assign _4273 = _303 - _3093;
    assign _4276 = _3230 ? _4275 : _4273;
    assign _1720 = _303 == _661;
    assign _3229 = ~ _1720;
    assign _3226 = ~ _301;
    assign _162 = host_tx_push;
    assign _3227 = _162 & _3226;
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
    assign _1681 = g_bitpos_0 == _2499;
    assign _1672 = g_cnt_0[5:0];
    assign _1673 = _1672 < _261;
    assign _1674 = ~ _1673;
    assign _1668 = g_cnt_0[15:6];
    assign _1670 = _1668 == _1140;
    assign _1671 = ~ _1670;
    assign _1675 = _1671 | _1674;
    assign _4263 = ~ _293;
    assign _4264 = _297 & _4263;
    assign _4267 = _4264 ? _1276 : _1277;
    assign _4256 = ~ _1703;
    assign _4257 = _1695 & _4256;
    assign _4258 = _674 | _4257;
    assign _4259 = _4258 | _4248;
    assign _4261 = _4259 ? _1277 : _4255;
    assign _4242 = g_run_0 + _1490;
    assign _4239 = g_run_0 + _1490;
    assign _4235 = vdd == g_last_0;
    assign _4233 = g_run_0 == _1136;
    assign _4234 = ~ _4233;
    assign _4236 = _4234 & _4235;
    assign _4240 = _4236 ? _4239 : _1490;
    assign _4231 = _275 == _1277;
    assign _4243 = _4231 ? _4242 : _4240;
    assign _4244 = _4243 == _165;
    assign _4225 = g_run_0 + _1490;
    assign _4221 = gnd == g_last_0;
    assign _4219 = g_run_0 == _1136;
    assign _4220 = ~ _4219;
    assign _4222 = _4220 & _4221;
    assign _4226 = _4222 ? _4225 : _1490;
    assign _4217 = _275 == _1277;
    assign _4228 = _4217 ? _1136 : _4226;
    assign _4229 = _4228 == _165;
    assign _4245 = _1480 ? _4244 : _4229;
    assign _4246 = _1469 & _4245;
    assign _4247 = ~ _4246;
    assign _4213 = g_left_0 == _3093;
    assign _4211 = g_left_0 == _1259;
    assign _4214 = _3146 ? _4213 : _4211;
    assign _4206 = g_cnt_0 + _4539;
    assign _4207 = _4206 == _1665;
    assign _4204 = g_cnt_0 == _1665;
    assign _4208 = _1667 ? _4207 : _4204;
    assign _4202 = ~ _1489;
    assign _4203 = _1444 & _4202;
    assign _4209 = _4203 & _4208;
    assign _4215 = _4209 & _4214;
    assign _4248 = _4215 & _4247;
    assign _4250 = _4248 ? _2094 : _4201;
    assign _4252 = _1489 ? _2718 : _4250;
    assign _4198 = _1703 ? _4196 : _2094;
    assign _4194 = _1373 & _1371;
    assign _4196 = _4194 ? _1277 : g_mode_0;
    assign _4199 = _1695 ? _4198 : _4196;
    assign _3449 = _1703 ? _3448 : _3216;
    assign _3450 = _1695 ? _3449 : _3216;
    assign _163 = _3450;
    always @(posedge _326) begin
        if (_324)
            _3216 <= _1128;
        else
            _3216 <= _163;
    end
    assign _4120 = ~ _3448;
    assign _4118 = ~ f_lane0_out;
    assign _4119 = _3448 ? f_lane0_out : _4118;
    always @* begin
        case (_291)
        0:
            _4121 <= _3448;
        1:
            _4121 <= _4119;
        2:
            _4121 <= _4120;
        default:
            _4121 <= _3448;
        endcase
    end
    assign _165 = host_lane0_stuff_len;
    assign _4102 = g_run_0 + _1490;
    assign _4103 = _1480 ? _4102 : _1136;
    assign _4098 = g_run_0 + _1490;
    assign _4094 = _1480 == g_last_0;
    assign _4092 = g_run_0 == _1136;
    assign _4093 = ~ _4092;
    assign _4095 = _4093 & _4094;
    assign _4099 = _4095 ? _4098 : _1490;
    assign _4090 = _275 == _1277;
    assign _4104 = _4090 ? _4103 : _4099;
    assign _4105 = _1489 ? _4088 : _4104;
    assign _4084 = g_run_0 + _1490;
    assign _4085 = _3448 ? _4084 : _1136;
    assign _4080 = g_run_0 + _1490;
    assign _3445 = _3437[7:7];
    assign _3444 = _3437[6:6];
    assign _3443 = _3437[5:5];
    assign _3442 = _3437[4:4];
    assign _3441 = _3437[3:3];
    assign _3440 = _3437[2:2];
    assign _3439 = _3437[1:1];
    assign _3435 = _3427[7:7];
    assign _3434 = _3427[6:6];
    assign _3433 = _3427[5:5];
    assign _3432 = _3427[4:4];
    assign _3431 = _3427[3:3];
    assign _3430 = _3427[2:2];
    assign _3429 = _3427[1:1];
    assign _3421 = _3233 == _2710;
    assign _3422 = _3230 & _3421;
    always @(posedge _326) begin
        if (_324)
            _3423 <= _1285;
        else
            if (_3422)
                _3423 <= _3223;
    end
    assign _3415 = _3233 == _2704;
    assign _3416 = _3230 & _3415;
    always @(posedge _326) begin
        if (_324)
            _3417 <= _1285;
        else
            if (_3416)
                _3417 <= _3223;
    end
    assign _3409 = _3233 == _2698;
    assign _3410 = _3230 & _3409;
    always @(posedge _326) begin
        if (_324)
            _3411 <= _1285;
        else
            if (_3410)
                _3411 <= _3223;
    end
    assign _3403 = _3233 == _2692;
    assign _3404 = _3230 & _3403;
    always @(posedge _326) begin
        if (_324)
            _3405 <= _1285;
        else
            if (_3404)
                _3405 <= _3223;
    end
    assign _3397 = _3233 == _2686;
    assign _3398 = _3230 & _3397;
    always @(posedge _326) begin
        if (_324)
            _3399 <= _1285;
        else
            if (_3398)
                _3399 <= _3223;
    end
    assign _3391 = _3233 == _2680;
    assign _3392 = _3230 & _3391;
    always @(posedge _326) begin
        if (_324)
            _3393 <= _1285;
        else
            if (_3392)
                _3393 <= _3223;
    end
    assign _3385 = _3233 == _2674;
    assign _3386 = _3230 & _3385;
    always @(posedge _326) begin
        if (_324)
            _3387 <= _1285;
        else
            if (_3386)
                _3387 <= _3223;
    end
    assign _3379 = _3233 == _2668;
    assign _3380 = _3230 & _3379;
    always @(posedge _326) begin
        if (_324)
            _3381 <= _1285;
        else
            if (_3380)
                _3381 <= _3223;
    end
    assign _3373 = _3233 == _2662;
    assign _3374 = _3230 & _3373;
    always @(posedge _326) begin
        if (_324)
            _3375 <= _1285;
        else
            if (_3374)
                _3375 <= _3223;
    end
    assign _3367 = _3233 == _2656;
    assign _3368 = _3230 & _3367;
    always @(posedge _326) begin
        if (_324)
            _3369 <= _1285;
        else
            if (_3368)
                _3369 <= _3223;
    end
    assign _3361 = _3233 == _2650;
    assign _3362 = _3230 & _3361;
    always @(posedge _326) begin
        if (_324)
            _3363 <= _1285;
        else
            if (_3362)
                _3363 <= _3223;
    end
    assign _3355 = _3233 == _2644;
    assign _3356 = _3230 & _3355;
    always @(posedge _326) begin
        if (_324)
            _3357 <= _1285;
        else
            if (_3356)
                _3357 <= _3223;
    end
    assign _3349 = _3233 == _2638;
    assign _3350 = _3230 & _3349;
    always @(posedge _326) begin
        if (_324)
            _3351 <= _1285;
        else
            if (_3350)
                _3351 <= _3223;
    end
    assign _3343 = _3233 == _2632;
    assign _3344 = _3230 & _3343;
    always @(posedge _326) begin
        if (_324)
            _3345 <= _1285;
        else
            if (_3344)
                _3345 <= _3223;
    end
    assign _3337 = _3233 == _2626;
    assign _3338 = _3230 & _3337;
    always @(posedge _326) begin
        if (_324)
            _3339 <= _1285;
        else
            if (_3338)
                _3339 <= _3223;
    end
    assign _3331 = _3233 == _2620;
    assign _3332 = _3230 & _3331;
    always @(posedge _326) begin
        if (_324)
            _3333 <= _1285;
        else
            if (_3332)
                _3333 <= _3223;
    end
    assign _3325 = _3233 == _2614;
    assign _3326 = _3230 & _3325;
    always @(posedge _326) begin
        if (_324)
            _3327 <= _1285;
        else
            if (_3326)
                _3327 <= _3223;
    end
    assign _3319 = _3233 == _2608;
    assign _3320 = _3230 & _3319;
    always @(posedge _326) begin
        if (_324)
            _3321 <= _1285;
        else
            if (_3320)
                _3321 <= _3223;
    end
    assign _3313 = _3233 == _2602;
    assign _3314 = _3230 & _3313;
    always @(posedge _326) begin
        if (_324)
            _3315 <= _1285;
        else
            if (_3314)
                _3315 <= _3223;
    end
    assign _3307 = _3233 == _2596;
    assign _3308 = _3230 & _3307;
    always @(posedge _326) begin
        if (_324)
            _3309 <= _1285;
        else
            if (_3308)
                _3309 <= _3223;
    end
    assign _3301 = _3233 == _2590;
    assign _3302 = _3230 & _3301;
    always @(posedge _326) begin
        if (_324)
            _3303 <= _1285;
        else
            if (_3302)
                _3303 <= _3223;
    end
    assign _3295 = _3233 == _2584;
    assign _3296 = _3230 & _3295;
    always @(posedge _326) begin
        if (_324)
            _3297 <= _1285;
        else
            if (_3296)
                _3297 <= _3223;
    end
    assign _3289 = _3233 == _2578;
    assign _3290 = _3230 & _3289;
    always @(posedge _326) begin
        if (_324)
            _3291 <= _1285;
        else
            if (_3290)
                _3291 <= _3223;
    end
    assign _3283 = _3233 == _2572;
    assign _3284 = _3230 & _3283;
    always @(posedge _326) begin
        if (_324)
            _3285 <= _1285;
        else
            if (_3284)
                _3285 <= _3223;
    end
    assign _3277 = _3233 == _2566;
    assign _3278 = _3230 & _3277;
    always @(posedge _326) begin
        if (_324)
            _3279 <= _1285;
        else
            if (_3278)
                _3279 <= _3223;
    end
    assign _3271 = _3233 == _2560;
    assign _3272 = _3230 & _3271;
    always @(posedge _326) begin
        if (_324)
            _3273 <= _1285;
        else
            if (_3272)
                _3273 <= _3223;
    end
    assign _3265 = _3233 == _2554;
    assign _3266 = _3230 & _3265;
    always @(posedge _326) begin
        if (_324)
            _3267 <= _1285;
        else
            if (_3266)
                _3267 <= _3223;
    end
    assign _3259 = _3233 == _2548;
    assign _3260 = _3230 & _3259;
    always @(posedge _326) begin
        if (_324)
            _3261 <= _1285;
        else
            if (_3260)
                _3261 <= _3223;
    end
    assign _3253 = _3233 == _2542;
    assign _3254 = _3230 & _3253;
    always @(posedge _326) begin
        if (_324)
            _3255 <= _1285;
        else
            if (_3254)
                _3255 <= _3223;
    end
    assign _3247 = _3233 == _2536;
    assign _3248 = _3230 & _3247;
    always @(posedge _326) begin
        if (_324)
            _3249 <= _1285;
        else
            if (_3248)
                _3249 <= _3223;
    end
    assign _3241 = _3233 == _2107;
    assign _3242 = _3230 & _3241;
    always @(posedge _326) begin
        if (_324)
            _3243 <= _1285;
        else
            if (_3242)
                _3243 <= _3223;
    end
    assign _3452 = _3233 + _2107;
    assign _3453 = _3230 ? _3452 : _3233;
    assign _166 = _3453;
    always @(posedge _326) begin
        if (_324)
            _3233 <= _2105;
        else
            _3233 <= _166;
    end
    assign _3235 = _3233 == _2105;
    assign _3236 = _3230 & _3235;
    assign _3520 = _1676 ? _3519 : g_byte_0;
    assign _3521 = _1682 ? _3519 : _3520;
    assign _3471 = _3470 ? _3468 : _3458;
    assign _3469 = _3455 ? _3468 : _3458;
    assign _3472 = _1820 ? _3471 : _3469;
    assign _167 = _3472;
    always @(posedge _326) begin
        if (_324)
            _3458 <= _1285;
        else
            _3458 <= _167;
    end
    assign _3467 = _1774 ? _3466 : g_byte;
    assign _3468 = _1780 ? _3466 : _3467;
    assign _3513 = _1749 ? _3458 : _3468;
    assign _3480 = _3479 ? _657 : _3477;
    assign _3478 = _3474 ? _657 : _3477;
    assign _3481 = _1875 ? _3480 : _3478;
    assign _168 = _3481;
    always @(posedge _326) begin
        if (_324)
            _3477 <= _1285;
        else
            _3477 <= _168;
    end
    assign _3498 = _657[6:0];
    assign _3499 = { _3498,
                     _3495 };
    assign _3496 = _657[7:1];
    assign _3494 = _371[7:7];
    assign _3493 = _371[6:6];
    assign _3492 = _371[5:5];
    assign _3491 = _371[4:4];
    assign _3490 = _371[3:3];
    assign _3489 = _371[2:2];
    assign _3488 = _371[1:1];
    assign _3487 = _371[0:0];
    assign _3485 = _773[102:100];
    assign _3484 = _767[102:100];
    assign _3483 = _761[102:100];
    assign _3482 = _364[102:100];
    always @* begin
        case (f_winner)
        0:
            _3486 <= _3482;
        1:
            _3486 <= _3483;
        2:
            _3486 <= _3484;
        default:
            _3486 <= _3485;
        endcase
    end
    always @* begin
        case (_3486)
        0:
            _3495 <= _3487;
        1:
            _3495 <= _3488;
        2:
            _3495 <= _3489;
        3:
            _3495 <= _3490;
        4:
            _3495 <= _3491;
        5:
            _3495 <= _3492;
        6:
            _3495 <= _3493;
        default:
            _3495 <= _3494;
        endcase
    end
    assign _3497 = { _3495,
                     _3496 };
    always @* begin
        case (_1862)
        0:
            _3500 <= _657;
        1:
            _3500 <= _3497;
        2:
            _3500 <= _3499;
        default:
            _3500 <= _657;
        endcase
    end
    assign _3501 = _1855 ? _3500 : _657;
    assign _169 = _3501;
    always @(posedge _326) begin
        if (_324)
            _657 <= _1285;
        else
            _657 <= _169;
    end
    assign _3479 = _1851 & f_eng_push;
    assign _3505 = _3479 ? _1851 : _1128;
    assign _3473 = ~ _1851;
    assign _3474 = _3473 & f_eng_push;
    assign _3503 = _3474 ? _1958 : _1851;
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
    assign _1862 = _1854 ? _2718 : _1860;
    assign _1864 = _1862 == _2094;
    assign _1865 = _1855 & _1864;
    always @(posedge _326) begin
        if (_324)
            f_eng_push <= _1128;
        else
            f_eng_push <= _1865;
    end
    assign _1874 = _1851 | f_eng_push;
    assign _1871 = _1749 | _1816;
    assign _1872 = ~ _1871;
    assign _1870 = ~ _1718;
    assign _1873 = _1870 & _1872;
    assign _1875 = _1873 & _1874;
    assign _3506 = _1875 ? _3505 : _3503;
    assign _170 = _3506;
    always @(posedge _326) begin
        if (_324)
            _1851 <= _1128;
        else
            _1851 <= _170;
    end
    assign _3512 = _1851 ? _3477 : _657;
    assign _3470 = _1749 & _1816;
    assign _3510 = _3470 ? _1749 : _1128;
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
    assign _1779 = g_bitpos == _2499;
    assign _1780 = _1774 & _1779;
    assign _1816 = _1780 | _1815;
    assign _3454 = ~ _1749;
    assign _3455 = _3454 & _1816;
    assign _3508 = _3455 ? _1958 : _1749;
    assign _3511 = _1820 ? _3510 : _3508;
    assign _171 = _3511;
    always @(posedge _326) begin
        if (_324)
            _1749 <= _1128;
        else
            _1749 <= _171;
    end
    assign _1819 = _1749 | _1816;
    assign _1818 = ~ _1718;
    assign _1820 = _1818 & _1819;
    assign _3514 = _1820 ? _3513 : _3512;
    assign _3522 = _1718 ? _3521 : _3514;
    assign _172 = _3522;
    assign _173 = _172;
    assign _175 = host_tx_data;
    assign _3223 = _302 ? _173 : _175;
    always @(posedge _326) begin
        if (_324)
            _3237 <= _1285;
        else
            if (_3236)
                _3237 <= _3223;
    end
    assign _3911 = _3222 + _2107;
    assign _3908 = ~ _660;
    assign _1951 = ~ _660;
    assign _1784 = ~ _236;
    assign _3898 = ~ _234;
    assign _3899 = _236 & _3898;
    assign _3902 = _3899 ? _1276 : _1277;
    assign _3891 = ~ _1801;
    assign _3892 = _1793 & _3891;
    assign _3893 = _688 | _3892;
    assign _3894 = _3893 | _3883;
    assign _3896 = _3894 ? _1277 : _3890;
    assign _3877 = g_run + _1490;
    assign _3874 = g_run + _1490;
    assign _3870 = vdd == g_last;
    assign _3868 = g_run == _1136;
    assign _3869 = ~ _3868;
    assign _3871 = _3869 & _3870;
    assign _3875 = _3871 ? _3874 : _1490;
    assign _3866 = _214 == _1277;
    assign _3878 = _3866 ? _3877 : _3875;
    assign _3879 = _3878 == _178;
    assign _3860 = g_run + _1490;
    assign _3856 = gnd == g_last;
    assign _3854 = g_run == _1136;
    assign _3855 = ~ _3854;
    assign _3857 = _3855 & _3856;
    assign _3861 = _3857 ? _3860 : _1490;
    assign _3852 = _214 == _1277;
    assign _3863 = _3852 ? _1136 : _3861;
    assign _3864 = _3863 == _178;
    assign _3880 = _1632 ? _3879 : _3864;
    assign _3881 = _1621 & _3880;
    assign _3882 = ~ _3881;
    assign _3848 = g_left == _3093;
    assign _3846 = g_left == _1259;
    assign _3849 = _3070 ? _3848 : _3846;
    assign _3841 = g_cnt + _4539;
    assign _3842 = _3841 == _1763;
    assign _3839 = g_cnt == _1763;
    assign _3843 = _1765 ? _3842 : _3839;
    assign _3837 = ~ _1641;
    assign _3838 = _1596 & _3837;
    assign _3844 = _3838 & _3843;
    assign _3850 = _3844 & _3849;
    assign _3883 = _3850 & _3882;
    assign _3885 = _3883 ? _2094 : _3836;
    assign _3887 = _1641 ? _2718 : _3885;
    assign _3833 = _1801 ? _3831 : _2094;
    assign _3829 = _1525 & _1523;
    assign _3831 = _3829 ? _1277 : g_mode;
    assign _3834 = _1793 ? _3833 : _3831;
    assign _3550 = _1801 ? _3549 : _3525;
    assign _3551 = _1793 ? _3550 : _3525;
    assign _176 = _3551;
    always @(posedge _326) begin
        if (_324)
            _3525 <= _1128;
        else
            _3525 <= _176;
    end
    assign _3759 = ~ _3549;
    assign _3757 = ~ f_lane1_out;
    assign _3758 = _3549 ? f_lane1_out : _3757;
    always @* begin
        case (_230)
        0:
            _3760 <= _3549;
        1:
            _3760 <= _3758;
        2:
            _3760 <= _3759;
        default:
            _3760 <= _3549;
        endcase
    end
    assign _178 = host_lane1_stuff_len;
    assign _3741 = g_run + _1490;
    assign _3742 = _1632 ? _3741 : _1136;
    assign _3737 = g_run + _1490;
    assign _3733 = _1632 == g_last;
    assign _3731 = g_run == _1136;
    assign _3732 = ~ _3731;
    assign _3734 = _3732 & _3733;
    assign _3738 = _3734 ? _3737 : _1490;
    assign _3729 = _214 == _1277;
    assign _3743 = _3729 ? _3742 : _3738;
    assign _3744 = _1641 ? _3727 : _3743;
    assign _3723 = g_run + _1490;
    assign _3724 = _3549 ? _3723 : _1136;
    assign _3719 = g_run + _1490;
    assign _3546 = _3538[7:7];
    assign _3545 = _3538[6:6];
    assign _3544 = _3538[5:5];
    assign _3543 = _3538[4:4];
    assign _3542 = _3538[3:3];
    assign _3541 = _3538[2:2];
    assign _3540 = _3538[1:1];
    assign _3536 = _3528[7:7];
    assign _3535 = _3528[6:6];
    assign _3534 = _3528[5:5];
    assign _3533 = _3528[4:4];
    assign _3532 = _3528[3:3];
    assign _3531 = _3528[2:2];
    assign _3530 = _3528[1:1];
    assign _3527 = _660 ? _1283 : _3424;
    assign _3464 = g_byte[7:1];
    assign _3465 = { _1632,
                     _3464 };
    assign _3462 = g_byte[6:0];
    assign _3463 = { _3462,
                     _1632 };
    assign _3466 = _181 ? _3465 : _3463;
    assign _3556 = _1774 ? _3466 : _3555;
    assign _3557 = _1765 ? _3556 : _3555;
    assign _3558 = _1750 ? _3557 : _3555;
    assign _3559 = _1641 ? _3555 : _3558;
    assign _3552 = g_data_left ? _3528 : g_byte;
    assign _3553 = _1626 ? g_byte : _3552;
    assign _3554 = _1801 ? _3553 : g_byte;
    assign _3555 = _1793 ? _3554 : g_byte;
    assign _3560 = _1596 ? _3559 : _3555;
    assign _179 = _3560;
    always @(posedge _326) begin
        if (_324)
            g_byte <= _1285;
        else
            g_byte <= _179;
    end
    assign _1948 = g_bitpos == _1136;
    assign _1945 = ~ _1626;
    assign _1946 = _1945 & g_data_left;
    assign _1949 = _1946 & _1948;
    assign _3528 = _1949 ? _3527 : g_byte;
    assign _3529 = _3528[0:0];
    assign _3537 = { _3529,
                     _3530,
                     _3531,
                     _3532,
                     _3533,
                     _3534,
                     _3535,
                     _3536 };
    assign _181 = host_lane1_lsb_first;
    assign _3538 = _181 ? _3528 : _3537;
    assign _3539 = _3538[0:0];
    assign _3568 = g_bitpos + _1490;
    assign _1770 = g_cnt[5:0];
    assign _1771 = _1770 < _200;
    assign _1772 = ~ _1771;
    assign _1766 = g_cnt[15:6];
    assign _1768 = _1766 == _1140;
    assign _1769 = ~ _1768;
    assign _1773 = _1769 | _1772;
    assign _1774 = _1765 & _1773;
    assign _3569 = _1774 ? _3568 : _3566;
    assign _3570 = _1765 ? _3569 : _3566;
    assign _3571 = _1750 ? _3570 : _3566;
    assign _3572 = _1641 ? _3566 : _3571;
    assign _3562 = g_bitpos + _1490;
    assign _3563 = g_data_left ? _3562 : g_bitpos;
    assign _3564 = _1626 ? g_bitpos : _3563;
    assign _3565 = _1801 ? _3564 : g_bitpos;
    assign _3566 = _1793 ? _3565 : g_bitpos;
    assign _3573 = _1596 ? _3572 : _3566;
    assign _3575 = _1501 ? _1136 : _3573;
    assign _182 = _3575;
    always @(posedge _326) begin
        if (_324)
            g_bitpos <= _1136;
        else
            g_bitpos <= _182;
    end
    always @* begin
        case (g_bitpos)
        0:
            _3547 <= _3539;
        1:
            _3547 <= _3540;
        2:
            _3547 <= _3541;
        3:
            _3547 <= _3542;
        4:
            _3547 <= _3543;
        5:
            _3547 <= _3544;
        6:
            _3547 <= _3545;
        default:
            _3547 <= _3546;
        endcase
    end
    assign _184 = host_lane1_crc_inv;
    assign _186 = host_lane1_init;
    assign _3628 = g_crc[30:0];
    assign _3630 = { _3628,
                     _1128 };
    assign _3621 = g_crc[31:31];
    assign _3622 = _1632 ^ _3621;
    assign _3624 = _3622 ? _191 : _2125;
    assign _3618 = g_crc[30:0];
    assign _3620 = { _3618,
                     _1128 };
    assign _3625 = _3620 ^ _3624;
    assign _3614 = g_cnt[5:0];
    assign _3615 = _3614 < _202;
    assign _3616 = ~ _3615;
    assign _3609 = g_cnt[15:6];
    assign _3611 = _3609 == _1140;
    assign _3612 = ~ _3611;
    assign _3608 = ~ _204;
    assign _3613 = _3608 | _3612;
    assign _3617 = _3613 | _3616;
    assign _3626 = _3617 ? _3625 : _3607;
    assign _3627 = _1765 ? _3626 : _3607;
    assign _188 = host_lane1_crc_width;
    assign _3585 = g_left - _3093;
    assign _3586 = _3070 ? _3585 : _3583;
    assign _3587 = _1750 ? _3586 : _3583;
    assign _3588 = _1641 ? _3583 : _3587;
    assign _3579 = g_left - _3093;
    assign _3580 = g_data_left ? g_left : _3579;
    assign _3581 = _1626 ? g_left : _3580;
    assign _3582 = _1801 ? _3581 : g_left;
    assign _3583 = _1793 ? _3582 : g_left;
    assign _3589 = _1596 ? _3588 : _3583;
    assign _3590 = _3577 ? _188 : _3589;
    assign _3592 = _1501 ? _1259 : _3590;
    assign _189 = _3592;
    always @(posedge _326) begin
        if (_324)
            g_left <= _1259;
        else
            g_left <= _189;
    end
    assign _1799 = g_left == _1259;
    assign _1800 = ~ _1799;
    assign _3068 = ~ g_data_left;
    assign _3067 = _1596 & _1750;
    assign _3069 = _3067 & _3068;
    assign _3070 = _3069 & _1800;
    assign _3631 = _3070 ? _3630 : _3627;
    assign _3632 = _1750 ? _3631 : _3607;
    assign _3633 = _1641 ? _3607 : _3632;
    assign _191 = host_lane1_poly;
    assign _3599 = g_crc[31:31];
    assign _3600 = _3549 ^ _3599;
    assign _3602 = _3600 ? _191 : _2125;
    assign _3596 = g_crc[30:0];
    assign _3598 = { _3596,
                     _1128 };
    assign _3603 = _3598 ^ _3602;
    assign _3593 = g_crc[30:0];
    assign _3595 = { _3593,
                     _1128 };
    assign _3604 = g_data_left ? _3603 : _3595;
    assign _3605 = _1626 ? g_crc : _3604;
    assign _3606 = _1801 ? _3605 : g_crc;
    assign _3607 = _1793 ? _3606 : g_crc;
    assign _3634 = _1596 ? _3633 : _3607;
    assign _3635 = _1501 ? _186 : _3634;
    assign _3637 = _1499 ? _2125 : _3635;
    assign _192 = _3637;
    always @(posedge _326) begin
        if (_324)
            g_crc <= _2125;
        else
            g_crc <= _192;
    end
    assign _3074 = g_crc[31:31];
    assign _3075 = _3074 ^ _184;
    assign _3653 = _3652 ? _3650 : g_lim;
    assign _3654 = g_len_cap ? _3653 : g_lim;
    assign _193 = _3654;
    always @(posedge _326) begin
        if (_324)
            g_lim <= _1285;
        else
            g_lim <= _193;
    end
    assign _1762 = { _1285,
                     g_lim };
    assign _195 = host_lane1_frame_bits;
    assign _3048 = g_sr[14:0];
    assign _3049 = { _3048,
                     _1632 };
    assign _3655 = _1750 ? _3049 : g_sr;
    assign _3656 = _1641 ? g_sr : _3655;
    assign _3657 = _1596 ? _3656 : g_sr;
    assign _3659 = _1501 ? _1235 : _3657;
    assign _196 = _3659;
    always @(posedge _326) begin
        if (_324)
            g_sr <= _1235;
        else
            g_sr <= _196;
    end
    assign _3645 = g_sr[3:0];
    assign _198 = host_lane1_len_max;
    assign _3646 = _198 < _3645;
    assign _3647 = _3646 ? _198 : _3645;
    assign _3649 = { _1128,
                     _3647,
                     _1136 };
    assign _200 = host_lane1_skip;
    assign _3643 = { _2718,
                     _200 };
    assign _3650 = _3643 + _3649;
    assign _3651 = { _1285,
                     _3650 };
    assign _3652 = _3651 < _195;
    assign _3680 = _3652 ? _1958 : g_len_known;
    assign _202 = host_lane1_len_pos;
    assign _3666 = g_cnt[5:0];
    assign _3667 = _3666 == _202;
    assign _3662 = g_cnt[15:6];
    assign _3664 = _3662 == _1140;
    assign _204 = host_lane1_crc_resid;
    assign _3660 = ~ _204;
    assign _206 = host_lane1_len_en;
    assign _3661 = _206 & _3660;
    assign _3665 = _3661 & _3664;
    assign _3668 = _3665 & _3667;
    assign _3670 = _3668 ? _1958 : g_len_cap;
    assign _3671 = _1765 ? _3670 : g_len_cap;
    assign _3672 = _1750 ? _3671 : g_len_cap;
    assign _3673 = _1641 ? g_len_cap : _3672;
    assign _3674 = _1596 ? _3673 : g_len_cap;
    assign _3676 = g_len_cap ? _1128 : _3674;
    assign _3678 = _1501 ? _1128 : _3676;
    assign _207 = _3678;
    always @(posedge _326) begin
        if (_324)
            g_len_cap <= _1128;
        else
            g_len_cap <= _207;
    end
    assign _3681 = g_len_cap ? _3680 : g_len_known;
    assign _3683 = _1501 ? _1128 : _3681;
    assign _208 = _3683;
    always @(posedge _326) begin
        if (_324)
            g_len_known <= _1128;
        else
            g_len_known <= _208;
    end
    assign _1763 = g_len_known ? _1762 : _195;
    assign _3703 = g_cnt + _4539;
    assign _1751 = _1596 & _1750;
    assign _1765 = _1751 & g_data_left;
    assign _3704 = _1765 ? _3703 : _3701;
    assign _1750 = ~ _1626;
    assign _3705 = _1750 ? _3704 : _3701;
    assign _3686 = _1641 ? _3685 : _1632;
    assign _3684 = _1801 ? _3549 : g_last;
    assign _3685 = _1793 ? _3684 : g_last;
    assign _3687 = _1596 ? _3686 : _3685;
    assign _3689 = _1501 ? _1958 : _3687;
    assign _209 = _3689;
    always @(posedge _326) begin
        if (_324)
            g_last <= vdd;
        else
            g_last <= _209;
    end
    assign _1637 = ~ g_last;
    assign _1634 = _214 == _1276;
    assign _1638 = _1634 ? _1637 : gnd;
    assign _3691 = _230 == _1276;
    assign _3692 = _3691 ? _1516 : g_prev;
    assign _3693 = _1596 ? _3692 : g_prev;
    assign _3695 = _1501 ? _1958 : _3693;
    assign _210 = _3695;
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
    assign _3706 = _1641 ? _3701 : _3705;
    assign _3697 = g_cnt + _4539;
    assign _3698 = g_data_left ? _3697 : g_cnt;
    assign _3699 = _1626 ? g_cnt : _3698;
    assign _3700 = _1801 ? _3699 : g_cnt;
    assign _3701 = _1793 ? _3700 : g_cnt;
    assign _3707 = _1596 ? _3706 : _3701;
    assign _3709 = _1501 ? _1235 : _3707;
    assign _211 = _3709;
    always @(posedge _326) begin
        if (_324)
            g_cnt <= _1235;
        else
            g_cnt <= _211;
    end
    assign g_data_left = g_cnt < _1763;
    assign _3548 = g_data_left ? _3547 : _3075;
    assign _3549 = _1626 ? _1638 : _3548;
    assign _3715 = _3549 == g_last;
    assign _3713 = g_run == _1136;
    assign _3714 = ~ _3713;
    assign _3716 = _3714 & _3715;
    assign _3720 = _3716 ? _3719 : _1490;
    assign _3711 = _214 == _1277;
    assign _3725 = _3711 ? _3724 : _3720;
    assign _3726 = _1801 ? _3725 : g_run;
    assign _3727 = _1793 ? _3726 : g_run;
    assign _3745 = _1596 ? _3744 : _3727;
    assign _3747 = _1501 ? _1136 : _3745;
    assign _212 = _3747;
    always @(posedge _326) begin
        if (_324)
            g_run <= _1136;
        else
            g_run <= _212;
    end
    assign _1625 = g_run == _178;
    assign _214 = host_lane1_stuff;
    assign _1620 = _214 == _2718;
    assign _1621 = ~ _1620;
    assign _1626 = _1621 & _1625;
    assign _1794 = _1626 | g_data_left;
    assign _1801 = _1794 | _1800;
    assign _3761 = _1801 ? _3760 : _1958;
    assign _3762 = _1793 ? _3761 : f_lane1_out;
    assign _1789 = _1569 == _1235;
    assign _1787 = _1534 == _1235;
    assign _1790 = _1562 ? _1789 : _1787;
    assign _1791 = _1530 ? vdd : _1790;
    assign _1792 = _234 ? _1594 : _1791;
    assign _3754 = ~ _1792;
    assign _3751 = _230 == _1277;
    assign _3748 = ~ _236;
    assign _3749 = _1503 & _3748;
    assign _3752 = _3749 & _3751;
    assign _3753 = _3752 & _1595;
    assign _3755 = _3753 & _3754;
    assign _3763 = _3755 ? _3525 : _3762;
    assign _3765 = _1611 ? _1958 : _3763;
    assign _3767 = _1782 ? _1958 : _3765;
    assign _3769 = _1501 ? _1958 : _3767;
    assign _3771 = _1499 ? _1958 : _3769;
    assign _215 = _3771;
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
    assign _3836 = _1611 ? _2718 : _3834;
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
    assign _1553 = { _2718,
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
    assign _1537 = { _2718,
                     _1536 };
    always @(posedge _326) begin
        if (_324)
            _1540 <= _1235;
        else
            _1540 <= _1537;
    end
    assign _3817 = ~ _1525;
    assign _3818 = _1560 & _3817;
    assign _3819 = _3818 ? _1569 : _1534;
    assign _3821 = _1530 ? _1235 : _3819;
    assign _3823 = _3821 + _4539;
    assign _3801 = _3795 == _1195;
    assign _1565 = _223[15:1];
    assign _1566 = { _1128,
                     _1565 };
    always @(posedge _326) begin
        if (_324)
            _1569 <= _1235;
        else
            _1569 <= _1566;
    end
    assign _3797 = { gnd,
                     _1569 };
    assign _3798 = _3797 == _3795;
    assign _3791 = { gnd,
                     _223 };
    always @(posedge _326) begin
        if (_324)
            _3794 <= _1195;
        else
            _3794 <= _3791;
    end
    assign _3786 = 17'b00000000000000001;
    assign _223 = host_lane1_div_int;
    assign _3785 = { gnd,
                     _223 };
    assign _3787 = _3785 - _3786;
    always @(posedge _326) begin
        if (_324)
            _3790 <= _1195;
        else
            _3790 <= _3787;
    end
    assign _225 = host_lane1_div_frac;
    assign _3805 = { gnd,
                     _225 };
    assign _3807 = _3806[7:0];
    assign _3808 = _3803 ? _3807 : _3779;
    assign _3809 = _3776 ? _3808 : _3779;
    assign _3811 = _1501 ? _1285 : _3809;
    assign _226 = _3811;
    always @(posedge _326) begin
        if (_324)
            _3779 <= _1285;
        else
            _3779 <= _226;
    end
    assign _3804 = { gnd,
                     _3779 };
    assign _3806 = _3804 + _3805;
    assign _3812 = _3806[8:8];
    assign _3813 = _3803 ? _3812 : _3784;
    assign _3814 = _3776 ? _3813 : _3784;
    assign _3816 = _1501 ? _1128 : _3814;
    assign _227 = _3816;
    always @(posedge _326) begin
        if (_324)
            _3784 <= _1128;
        else
            _3784 <= _227;
    end
    assign _3795 = _3784 ? _3794 : _3790;
    assign _3781 = { gnd,
                     _1534 };
    assign _3796 = _3781 == _3795;
    assign _3799 = _1562 ? _3798 : _3796;
    assign _3802 = _1530 ? _3801 : _3799;
    assign _3780 = ~ _234;
    assign _3803 = _3780 & _3802;
    assign _3825 = _3803 ? _1235 : _3823;
    assign _3775 = ~ _234;
    assign _3773 = _1525 & _1523;
    assign _688 = g_mode == _2094;
    assign _3772 = _1503 | _688;
    assign _3774 = _3772 | _3773;
    assign _3776 = _3774 & _3775;
    assign _3826 = _3776 ? _3825 : _1534;
    assign _3828 = _1501 ? _1235 : _3826;
    assign _228 = _3828;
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
    assign _3888 = _1596 ? _3887 : _3836;
    assign _1782 = _298 == _1994;
    assign _3890 = _1782 ? _2718 : _3888;
    assign _3577 = _298 == _2499;
    assign _3897 = _3577 ? _3896 : _3890;
    assign _1501 = _298 == _1995;
    assign _3903 = _1501 ? _3902 : _3897;
    assign _1498 = _298 == _1333;
    assign _1499 = _1498 | _333;
    assign _3905 = _1499 ? _2718 : _3903;
    assign _237 = _3905;
    always @(posedge _326) begin
        if (_324)
            g_mode <= _2718;
        else
            g_mode <= _237;
    end
    assign _1503 = g_mode == _1277;
    assign _1785 = _1503 & _1784;
    assign _1793 = _1785 & _1792;
    assign _1950 = _1793 & _1949;
    assign _1952 = _1950 & _1951;
    assign _1943 = ~ _660;
    assign _1942 = _1695 & _1941;
    assign _1944 = _1942 & _1943;
    assign _1953 = _1944 | _1952;
    assign _1934 = _1930 == _1277;
    assign _1932 = _1930 == _1276;
    assign _1935 = _1932 | _1934;
    assign _3906 = _1855 & _1935;
    assign _3907 = _3906 | _1953;
    assign _238 = _3907;
    assign _3909 = _238 & _3908;
    assign _3912 = _3909 ? _3911 : _3222;
    assign _239 = _3912;
    always @(posedge _326) begin
        if (_324)
            _3222 <= _2105;
        else
            _3222 <= _239;
    end
    always @* begin
        case (_3222)
        0:
            _3424 <= _3237;
        1:
            _3424 <= _3243;
        2:
            _3424 <= _3249;
        3:
            _3424 <= _3255;
        4:
            _3424 <= _3261;
        5:
            _3424 <= _3267;
        6:
            _3424 <= _3273;
        7:
            _3424 <= _3279;
        8:
            _3424 <= _3285;
        9:
            _3424 <= _3291;
        10:
            _3424 <= _3297;
        11:
            _3424 <= _3303;
        12:
            _3424 <= _3309;
        13:
            _3424 <= _3315;
        14:
            _3424 <= _3321;
        15:
            _3424 <= _3327;
        16:
            _3424 <= _3333;
        17:
            _3424 <= _3339;
        18:
            _3424 <= _3345;
        19:
            _3424 <= _3351;
        20:
            _3424 <= _3357;
        21:
            _3424 <= _3363;
        22:
            _3424 <= _3369;
        23:
            _3424 <= _3375;
        24:
            _3424 <= _3381;
        25:
            _3424 <= _3387;
        26:
            _3424 <= _3393;
        27:
            _3424 <= _3399;
        28:
            _3424 <= _3405;
        29:
            _3424 <= _3411;
        30:
            _3424 <= _3417;
        default:
            _3424 <= _3423;
        endcase
    end
    assign _3426 = _660 ? _1283 : _3424;
    assign _3517 = g_byte_0[7:1];
    assign _3518 = { _1480,
                     _3517 };
    assign _3515 = g_byte_0[6:0];
    assign _3516 = { _3515,
                     _1480 };
    assign _3519 = _242 ? _3518 : _3516;
    assign _3917 = _1676 ? _3519 : _3916;
    assign _3918 = _1667 ? _3917 : _3916;
    assign _3919 = _1652 ? _3918 : _3916;
    assign _3920 = _1489 ? _3916 : _3919;
    assign _3913 = g_data_left_0 ? _3427 : g_byte_0;
    assign _3914 = _1474 ? g_byte_0 : _3913;
    assign _3915 = _1703 ? _3914 : g_byte_0;
    assign _3916 = _1695 ? _3915 : g_byte_0;
    assign _3921 = _1444 ? _3920 : _3916;
    assign _240 = _3921;
    always @(posedge _326) begin
        if (_324)
            g_byte_0 <= _1285;
        else
            g_byte_0 <= _240;
    end
    assign _1940 = g_bitpos_0 == _1136;
    assign _1937 = ~ _1474;
    assign _1938 = _1937 & g_data_left_0;
    assign _1941 = _1938 & _1940;
    assign _3427 = _1941 ? _3426 : g_byte_0;
    assign _3428 = _3427[0:0];
    assign _3436 = { _3428,
                     _3429,
                     _3430,
                     _3431,
                     _3432,
                     _3433,
                     _3434,
                     _3435 };
    assign _242 = host_lane0_lsb_first;
    assign _3437 = _242 ? _3427 : _3436;
    assign _3438 = _3437[0:0];
    assign _3929 = g_bitpos_0 + _1490;
    assign _3930 = _1676 ? _3929 : _3927;
    assign _3931 = _1667 ? _3930 : _3927;
    assign _3932 = _1652 ? _3931 : _3927;
    assign _3933 = _1489 ? _3927 : _3932;
    assign _3923 = g_bitpos_0 + _1490;
    assign _3924 = g_data_left_0 ? _3923 : g_bitpos_0;
    assign _3925 = _1474 ? g_bitpos_0 : _3924;
    assign _3926 = _1703 ? _3925 : g_bitpos_0;
    assign _3927 = _1695 ? _3926 : g_bitpos_0;
    assign _3934 = _1444 ? _3933 : _3927;
    assign _3936 = _1349 ? _1136 : _3934;
    assign _243 = _3936;
    always @(posedge _326) begin
        if (_324)
            g_bitpos_0 <= _1136;
        else
            g_bitpos_0 <= _243;
    end
    always @* begin
        case (g_bitpos_0)
        0:
            _3446 <= _3438;
        1:
            _3446 <= _3439;
        2:
            _3446 <= _3440;
        3:
            _3446 <= _3441;
        4:
            _3446 <= _3442;
        5:
            _3446 <= _3443;
        6:
            _3446 <= _3444;
        default:
            _3446 <= _3445;
        endcase
    end
    assign _245 = host_lane0_crc_inv;
    assign _247 = host_lane0_init;
    assign _3989 = g_crc_0[30:0];
    assign _3991 = { _3989,
                     _1128 };
    assign _3982 = g_crc_0[31:31];
    assign _3983 = _1480 ^ _3982;
    assign _3985 = _3983 ? _252 : _2125;
    assign _3979 = g_crc_0[30:0];
    assign _3981 = { _3979,
                     _1128 };
    assign _3986 = _3981 ^ _3985;
    assign _3975 = g_cnt_0[5:0];
    assign _3976 = _3975 < _263;
    assign _3977 = ~ _3976;
    assign _3970 = g_cnt_0[15:6];
    assign _3972 = _3970 == _1140;
    assign _3973 = ~ _3972;
    assign _3969 = ~ _265;
    assign _3974 = _3969 | _3973;
    assign _3978 = _3974 | _3977;
    assign _3987 = _3978 ? _3986 : _3968;
    assign _3988 = _1667 ? _3987 : _3968;
    assign _249 = host_lane0_crc_width;
    assign _3946 = g_left_0 - _3093;
    assign _3947 = _3146 ? _3946 : _3944;
    assign _3948 = _1652 ? _3947 : _3944;
    assign _3949 = _1489 ? _3944 : _3948;
    assign _3940 = g_left_0 - _3093;
    assign _3941 = g_data_left_0 ? g_left_0 : _3940;
    assign _3942 = _1474 ? g_left_0 : _3941;
    assign _3943 = _1703 ? _3942 : g_left_0;
    assign _3944 = _1695 ? _3943 : g_left_0;
    assign _3950 = _1444 ? _3949 : _3944;
    assign _3951 = _3938 ? _249 : _3950;
    assign _3953 = _1349 ? _1259 : _3951;
    assign _250 = _3953;
    always @(posedge _326) begin
        if (_324)
            g_left_0 <= _1259;
        else
            g_left_0 <= _250;
    end
    assign _1701 = g_left_0 == _1259;
    assign _1702 = ~ _1701;
    assign _3144 = ~ g_data_left_0;
    assign _3143 = _1444 & _1652;
    assign _3145 = _3143 & _3144;
    assign _3146 = _3145 & _1702;
    assign _3992 = _3146 ? _3991 : _3988;
    assign _3993 = _1652 ? _3992 : _3968;
    assign _3994 = _1489 ? _3968 : _3993;
    assign _252 = host_lane0_poly;
    assign _3960 = g_crc_0[31:31];
    assign _3961 = _3448 ^ _3960;
    assign _3963 = _3961 ? _252 : _2125;
    assign _3957 = g_crc_0[30:0];
    assign _3959 = { _3957,
                     _1128 };
    assign _3964 = _3959 ^ _3963;
    assign _3954 = g_crc_0[30:0];
    assign _3956 = { _3954,
                     _1128 };
    assign _3965 = g_data_left_0 ? _3964 : _3956;
    assign _3966 = _1474 ? g_crc_0 : _3965;
    assign _3967 = _1703 ? _3966 : g_crc_0;
    assign _3968 = _1695 ? _3967 : g_crc_0;
    assign _3995 = _1444 ? _3994 : _3968;
    assign _3996 = _1349 ? _247 : _3995;
    assign _3998 = _1347 ? _2125 : _3996;
    assign _253 = _3998;
    always @(posedge _326) begin
        if (_324)
            g_crc_0 <= _2125;
        else
            g_crc_0 <= _253;
    end
    assign _3150 = g_crc_0[31:31];
    assign _3151 = _3150 ^ _245;
    assign _4014 = _4013 ? _4011 : g_lim_0;
    assign _4015 = g_len_cap_0 ? _4014 : g_lim_0;
    assign _254 = _4015;
    always @(posedge _326) begin
        if (_324)
            g_lim_0 <= _1285;
        else
            g_lim_0 <= _254;
    end
    assign _1664 = { _1285,
                     g_lim_0 };
    assign _256 = host_lane0_frame_bits;
    assign _3124 = g_sr_0[14:0];
    assign _3125 = { _3124,
                     _1480 };
    assign _4016 = _1652 ? _3125 : g_sr_0;
    assign _4017 = _1489 ? g_sr_0 : _4016;
    assign _4018 = _1444 ? _4017 : g_sr_0;
    assign _4020 = _1349 ? _1235 : _4018;
    assign _257 = _4020;
    always @(posedge _326) begin
        if (_324)
            g_sr_0 <= _1235;
        else
            g_sr_0 <= _257;
    end
    assign _4006 = g_sr_0[3:0];
    assign _259 = host_lane0_len_max;
    assign _4007 = _259 < _4006;
    assign _4008 = _4007 ? _259 : _4006;
    assign _4010 = { _1128,
                     _4008,
                     _1136 };
    assign _261 = host_lane0_skip;
    assign _4004 = { _2718,
                     _261 };
    assign _4011 = _4004 + _4010;
    assign _4012 = { _1285,
                     _4011 };
    assign _4013 = _4012 < _256;
    assign _4041 = _4013 ? _1958 : g_len_known_0;
    assign _263 = host_lane0_len_pos;
    assign _4027 = g_cnt_0[5:0];
    assign _4028 = _4027 == _263;
    assign _4023 = g_cnt_0[15:6];
    assign _4025 = _4023 == _1140;
    assign _265 = host_lane0_crc_resid;
    assign _4021 = ~ _265;
    assign _267 = host_lane0_len_en;
    assign _4022 = _267 & _4021;
    assign _4026 = _4022 & _4025;
    assign _4029 = _4026 & _4028;
    assign _4031 = _4029 ? _1958 : g_len_cap_0;
    assign _4032 = _1667 ? _4031 : g_len_cap_0;
    assign _4033 = _1652 ? _4032 : g_len_cap_0;
    assign _4034 = _1489 ? g_len_cap_0 : _4033;
    assign _4035 = _1444 ? _4034 : g_len_cap_0;
    assign _4037 = g_len_cap_0 ? _1128 : _4035;
    assign _4039 = _1349 ? _1128 : _4037;
    assign _268 = _4039;
    always @(posedge _326) begin
        if (_324)
            g_len_cap_0 <= _1128;
        else
            g_len_cap_0 <= _268;
    end
    assign _4042 = g_len_cap_0 ? _4041 : g_len_known_0;
    assign _4044 = _1349 ? _1128 : _4042;
    assign _269 = _4044;
    always @(posedge _326) begin
        if (_324)
            g_len_known_0 <= _1128;
        else
            g_len_known_0 <= _269;
    end
    assign _1665 = g_len_known_0 ? _1664 : _256;
    assign _4064 = g_cnt_0 + _4539;
    assign _4065 = _1667 ? _4064 : _4062;
    assign _1652 = ~ _1474;
    assign _4066 = _1652 ? _4065 : _4062;
    assign _4047 = _1489 ? _4046 : _1480;
    assign _4045 = _1703 ? _3448 : g_last_0;
    assign _4046 = _1695 ? _4045 : g_last_0;
    assign _4048 = _1444 ? _4047 : _4046;
    assign _4050 = _1349 ? _1958 : _4048;
    assign _270 = _4050;
    always @(posedge _326) begin
        if (_324)
            g_last_0 <= vdd;
        else
            g_last_0 <= _270;
    end
    assign _1485 = ~ g_last_0;
    assign _1482 = _275 == _1276;
    assign _1486 = _1482 ? _1485 : gnd;
    assign _4052 = _291 == _1276;
    assign _4053 = _4052 ? _1364 : g_prev_0;
    assign _4054 = _1444 ? _4053 : g_prev_0;
    assign _4056 = _1349 ? _1958 : _4054;
    assign _271 = _4056;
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
    assign _4067 = _1489 ? _4062 : _4066;
    assign _4058 = g_cnt_0 + _4539;
    assign _4059 = g_data_left_0 ? _4058 : g_cnt_0;
    assign _4060 = _1474 ? g_cnt_0 : _4059;
    assign _4061 = _1703 ? _4060 : g_cnt_0;
    assign _4062 = _1695 ? _4061 : g_cnt_0;
    assign _4068 = _1444 ? _4067 : _4062;
    assign _4070 = _1349 ? _1235 : _4068;
    assign _272 = _4070;
    always @(posedge _326) begin
        if (_324)
            g_cnt_0 <= _1235;
        else
            g_cnt_0 <= _272;
    end
    assign g_data_left_0 = g_cnt_0 < _1665;
    assign _3447 = g_data_left_0 ? _3446 : _3151;
    assign _3448 = _1474 ? _1486 : _3447;
    assign _4076 = _3448 == g_last_0;
    assign _4074 = g_run_0 == _1136;
    assign _4075 = ~ _4074;
    assign _4077 = _4075 & _4076;
    assign _4081 = _4077 ? _4080 : _1490;
    assign _4072 = _275 == _1277;
    assign _4086 = _4072 ? _4085 : _4081;
    assign _4087 = _1703 ? _4086 : g_run_0;
    assign _4088 = _1695 ? _4087 : g_run_0;
    assign _4106 = _1444 ? _4105 : _4088;
    assign _4108 = _1349 ? _1136 : _4106;
    assign _273 = _4108;
    always @(posedge _326) begin
        if (_324)
            g_run_0 <= _1136;
        else
            g_run_0 <= _273;
    end
    assign _1473 = g_run_0 == _165;
    assign _275 = host_lane0_stuff;
    assign _1468 = _275 == _2718;
    assign _1469 = ~ _1468;
    assign _1474 = _1469 & _1473;
    assign _1696 = _1474 | g_data_left_0;
    assign _1703 = _1696 | _1702;
    assign _4122 = _1703 ? _4121 : _1958;
    assign _1686 = ~ _297;
    assign _1687 = _1351 & _1686;
    assign _1695 = _1687 & _1694;
    assign _4123 = _1695 ? _4122 : f_lane0_out;
    assign _1691 = _1417 == _1235;
    assign _1689 = _1382 == _1235;
    assign _1692 = _1410 ? _1691 : _1689;
    assign _1693 = _1378 ? vdd : _1692;
    assign _1694 = _293 ? _1442 : _1693;
    assign _4115 = ~ _1694;
    assign _4112 = _291 == _1277;
    assign _4109 = ~ _297;
    assign _4110 = _1351 & _4109;
    assign _4113 = _4110 & _4112;
    assign _4114 = _4113 & _1443;
    assign _4116 = _4114 & _4115;
    assign _4124 = _4116 ? _3216 : _4123;
    assign _4126 = _1459 ? _1958 : _4124;
    assign _4128 = _1684 ? _1958 : _4126;
    assign _4130 = _1349 ? _1958 : _4128;
    assign _4132 = _1347 ? _1958 : _4130;
    assign _276 = _4132;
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
    assign _1401 = { _2718,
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
    assign _1385 = { _2718,
                     _1384 };
    always @(posedge _326) begin
        if (_324)
            _1388 <= _1235;
        else
            _1388 <= _1385;
    end
    assign _4178 = ~ _1373;
    assign _4179 = _1408 & _4178;
    assign _4180 = _4179 ? _1417 : _1382;
    assign _4182 = _1378 ? _1235 : _4180;
    assign _4184 = _4182 + _4539;
    assign _4162 = _4156 == _1195;
    assign _1413 = _282[15:1];
    assign _1414 = { _1128,
                     _1413 };
    always @(posedge _326) begin
        if (_324)
            _1417 <= _1235;
        else
            _1417 <= _1414;
    end
    assign _4158 = { gnd,
                     _1417 };
    assign _4159 = _4158 == _4156;
    assign _4152 = { gnd,
                     _282 };
    always @(posedge _326) begin
        if (_324)
            _4155 <= _1195;
        else
            _4155 <= _4152;
    end
    assign _282 = host_lane0_div_int;
    assign _4146 = { gnd,
                     _282 };
    assign _4148 = _4146 - _3786;
    always @(posedge _326) begin
        if (_324)
            _4151 <= _1195;
        else
            _4151 <= _4148;
    end
    assign _284 = host_lane0_div_frac;
    assign _4166 = { gnd,
                     _284 };
    assign _4168 = _4167[7:0];
    assign _4169 = _4164 ? _4168 : _4140;
    assign _4170 = _4137 ? _4169 : _4140;
    assign _4172 = _1349 ? _1285 : _4170;
    assign _285 = _4172;
    always @(posedge _326) begin
        if (_324)
            _4140 <= _1285;
        else
            _4140 <= _285;
    end
    assign _4165 = { gnd,
                     _4140 };
    assign _4167 = _4165 + _4166;
    assign _4173 = _4167[8:8];
    assign _4174 = _4164 ? _4173 : _4145;
    assign _4175 = _4137 ? _4174 : _4145;
    assign _4177 = _1349 ? _1128 : _4175;
    assign _286 = _4177;
    always @(posedge _326) begin
        if (_324)
            _4145 <= _1128;
        else
            _4145 <= _286;
    end
    assign _4156 = _4145 ? _4155 : _4151;
    assign _4142 = { gnd,
                     _1382 };
    assign _4157 = _4142 == _4156;
    assign _4160 = _1410 ? _4159 : _4157;
    assign _4163 = _1378 ? _4162 : _4160;
    assign _4141 = ~ _293;
    assign _4164 = _4141 & _4163;
    assign _4186 = _4164 ? _1235 : _4184;
    assign _4136 = ~ _293;
    assign _4134 = _1373 & _1371;
    assign _674 = g_mode_0 == _2094;
    assign _4133 = _1351 | _674;
    assign _4135 = _4133 | _4134;
    assign _4137 = _4135 & _4136;
    assign _4187 = _4137 ? _4186 : _1382;
    assign _4189 = _1349 ? _1235 : _4187;
    assign _287 = _4189;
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
    assign _4201 = _1459 ? _2718 : _4199;
    assign _4253 = _1444 ? _4252 : _4201;
    assign _1684 = _298 == _1463;
    assign _4255 = _1684 ? _2718 : _4253;
    assign _3938 = _298 == _1998;
    assign _4262 = _3938 ? _4261 : _4255;
    assign _1349 = _298 == _1490;
    assign _4268 = _1349 ? _4267 : _4262;
    assign _2768 = _773[90:88];
    assign _2767 = _767[90:88];
    assign _2766 = _761[90:88];
    assign _2765 = _364[90:88];
    always @* begin
        case (f_winner)
        0:
            _2769 <= _2765;
        1:
            _2769 <= _2766;
        2:
            _2769 <= _2767;
        default:
            _2769 <= _2768;
        endcase
    end
    assign _2761 = _773[87:87];
    assign _2760 = _767[87:87];
    assign _2759 = _761[87:87];
    assign _2758 = _364[87:87];
    always @* begin
        case (f_winner)
        0:
            _2762 <= _2758;
        1:
            _2762 <= _2759;
        2:
            _2762 <= _2760;
        default:
            _2762 <= _2761;
        endcase
    end
    assign _4190 = ~ _2762;
    assign _4191 = _1252 & _4190;
    assign _4193 = _4191 ? _2769 : _1136;
    assign _298 = _4193;
    assign _1346 = _298 == _1333;
    assign _1347 = _1346 | _333;
    assign _4270 = _1347 ? _2718 : _4268;
    assign _299 = _4270;
    always @(posedge _326) begin
        if (_324)
            g_mode_0 <= _2718;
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
    assign _3200 = _1718 | _1820;
    assign _301 = host_rx_to_tx;
    assign _3201 = _301 & _3200;
    assign _302 = _3201;
    assign _3228 = _302 | _3227;
    assign _3230 = _3228 & _3229;
    assign _4271 = _3230 ^ _3909;
    assign _4277 = _4271 ? _4276 : _303;
    always @(posedge _326) begin
        if (_324)
            _4280 <= _1259;
        else
            _4280 <= _4277;
    end
    assign _303 = _4280;
    assign _660 = _303 == _1259;
    assign _4282 = _660 ? _1283 : _3424;
    assign _1929 = _756[28:27];
    assign _1927 = _773[95:94];
    assign _1926 = _767[95:94];
    assign _1925 = _761[95:94];
    assign _1924 = _364[95:94];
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
    assign _1930 = _1854 ? _1929 : _1928;
    always @* begin
        case (_1930)
        0:
            _4294 <= _653;
        1:
            _4294 <= _4282;
        2:
            _4294 <= _4291;
        default:
            _4294 <= _4293;
        endcase
    end
    assign _4295 = _1855 ? _4294 : _653;
    assign _304 = _4295;
    always @(posedge _326) begin
        if (_324)
            _653 <= _1285;
        else
            _653 <= _304;
    end
    assign _654 = _653[0:0];
    assign _4306 = 8'b00001000;
    assign _4305 = 8'b00000111;
    assign _4304 = _648 - _1742;
    assign _4301 = _756[30:29];
    assign _773 = _363[511:400];
    assign _4299 = _773[99:98];
    assign _767 = _363[399:288];
    assign _4298 = _767[99:98];
    assign _4297 = _761[99:98];
    assign _4296 = _364[99:98];
    always @* begin
        case (f_winner)
        0:
            _4300 <= _4296;
        1:
            _4300 <= _4297;
        2:
            _4300 <= _4298;
        default:
            _4300 <= _4299;
        endcase
    end
    assign _4302 = _1854 ? _4301 : _4300;
    always @* begin
        case (_4302)
        0:
            _4307 <= _648;
        1:
            _4307 <= _4304;
        2:
            _4307 <= _4305;
        default:
            _4307 <= _4306;
        endcase
    end
    assign _4308 = _1855 ? _4307 : _648;
    assign _305 = _4308;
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
    assign _4323 = _604 + _1490;
    assign _4319 = _604 == _2499;
    assign _4320 = ~ _4319;
    assign _4317 = _384[0:0];
    assign _4321 = _4317 & _4320;
    assign _4324 = _4321 ? _4323 : _604;
    assign _4314 = _384[0:0];
    assign _4315 = ~ _4314;
    assign _4313 = f_chg_now[0:0];
    assign _4316 = _4313 & _4315;
    assign _4326 = _4316 ? _1490 : _4324;
    assign _4310 = _348 == _1277;
    assign _4312 = _4310 ? _1136 : _604;
    assign _4309 = _348 == _1276;
    assign _4327 = _4309 ? _4326 : _4312;
    assign _306 = _4327;
    always @(posedge _326) begin
        if (_324)
            _604 <= _1136;
        else
            _604 <= _306;
    end
    assign _606 = _604 == _2499;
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
    assign _4342 = _583 + _1490;
    assign _4338 = _583 == _2499;
    assign _4339 = ~ _4338;
    assign _4336 = _384[1:1];
    assign _4340 = _4336 & _4339;
    assign _4343 = _4340 ? _4342 : _583;
    assign _4333 = _384[1:1];
    assign _4334 = ~ _4333;
    assign _4332 = f_chg_now[1:1];
    assign _4335 = _4332 & _4334;
    assign _4345 = _4335 ? _1490 : _4343;
    assign _4329 = _348 == _1277;
    assign _4331 = _4329 ? _1136 : _583;
    assign _4328 = _348 == _1276;
    assign _4346 = _4328 ? _4345 : _4331;
    assign _307 = _4346;
    always @(posedge _326) begin
        if (_324)
            _583 <= _1136;
        else
            _583 <= _307;
    end
    assign _585 = _583 == _2499;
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
    assign _4361 = _560 + _1490;
    assign _4357 = _560 == _2499;
    assign _4358 = ~ _4357;
    assign _4355 = _384[2:2];
    assign _4359 = _4355 & _4358;
    assign _4362 = _4359 ? _4361 : _560;
    assign _4352 = _384[2:2];
    assign _4353 = ~ _4352;
    assign _4351 = f_chg_now[2:2];
    assign _4354 = _4351 & _4353;
    assign _4364 = _4354 ? _1490 : _4362;
    assign _4348 = _348 == _1277;
    assign _4350 = _4348 ? _1136 : _560;
    assign _4347 = _348 == _1276;
    assign _4365 = _4347 ? _4364 : _4350;
    assign _308 = _4365;
    always @(posedge _326) begin
        if (_324)
            _560 <= _1136;
        else
            _560 <= _308;
    end
    assign _562 = _560 == _2499;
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
    assign _4380 = _539 + _1490;
    assign _4376 = _539 == _2499;
    assign _4377 = ~ _4376;
    assign _4374 = _384[3:3];
    assign _4378 = _4374 & _4377;
    assign _4381 = _4378 ? _4380 : _539;
    assign _4371 = _384[3:3];
    assign _4372 = ~ _4371;
    assign _4370 = f_chg_now[3:3];
    assign _4373 = _4370 & _4372;
    assign _4383 = _4373 ? _1490 : _4381;
    assign _4367 = _348 == _1277;
    assign _4369 = _4367 ? _1136 : _539;
    assign _4366 = _348 == _1276;
    assign _4384 = _4366 ? _4383 : _4369;
    assign _309 = _4384;
    always @(posedge _326) begin
        if (_324)
            _539 <= _1136;
        else
            _539 <= _309;
    end
    assign _541 = _539 == _2499;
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
    assign _4399 = _514 + _1490;
    assign _4395 = _514 == _2499;
    assign _4396 = ~ _4395;
    assign _4393 = _384[4:4];
    assign _4397 = _4393 & _4396;
    assign _4400 = _4397 ? _4399 : _514;
    assign _4390 = _384[4:4];
    assign _4391 = ~ _4390;
    assign _4389 = f_chg_now[4:4];
    assign _4392 = _4389 & _4391;
    assign _4402 = _4392 ? _1490 : _4400;
    assign _4386 = _348 == _1277;
    assign _4388 = _4386 ? _1136 : _514;
    assign _4385 = _348 == _1276;
    assign _4403 = _4385 ? _4402 : _4388;
    assign _310 = _4403;
    always @(posedge _326) begin
        if (_324)
            _514 <= _1136;
        else
            _514 <= _310;
    end
    assign _516 = _514 == _2499;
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
    assign _4418 = _493 + _1490;
    assign _4414 = _493 == _2499;
    assign _4415 = ~ _4414;
    assign _4412 = _384[5:5];
    assign _4416 = _4412 & _4415;
    assign _4419 = _4416 ? _4418 : _493;
    assign _4409 = _384[5:5];
    assign _4410 = ~ _4409;
    assign _4408 = f_chg_now[5:5];
    assign _4411 = _4408 & _4410;
    assign _4421 = _4411 ? _1490 : _4419;
    assign _4405 = _348 == _1277;
    assign _4407 = _4405 ? _1136 : _493;
    assign _4404 = _348 == _1276;
    assign _4422 = _4404 ? _4421 : _4407;
    assign _311 = _4422;
    always @(posedge _326) begin
        if (_324)
            _493 <= _1136;
        else
            _493 <= _311;
    end
    assign _495 = _493 == _2499;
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
    assign _4437 = _470 + _1490;
    assign _4433 = _470 == _2499;
    assign _4434 = ~ _4433;
    assign _4431 = _384[6:6];
    assign _4435 = _4431 & _4434;
    assign _4438 = _4435 ? _4437 : _470;
    assign _4428 = _384[6:6];
    assign _4429 = ~ _4428;
    assign _4427 = f_chg_now[6:6];
    assign _4430 = _4427 & _4429;
    assign _4440 = _4430 ? _1490 : _4438;
    assign _4424 = _348 == _1277;
    assign _4426 = _4424 ? _1136 : _470;
    assign _4423 = _348 == _1276;
    assign _4441 = _4423 ? _4440 : _4426;
    assign _312 = _4441;
    always @(posedge _326) begin
        if (_324)
            _470 <= _1136;
        else
            _470 <= _312;
    end
    assign _472 = _470 == _2499;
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
    assign _4456 = _449 + _1490;
    assign _4452 = _449 == _2499;
    assign _4453 = ~ _4452;
    assign _4450 = _384[7:7];
    assign _4454 = _4450 & _4453;
    assign _4457 = _4454 ? _4456 : _449;
    assign _4447 = _384[7:7];
    assign _4448 = ~ _4447;
    assign _4446 = f_chg_now[7:7];
    assign _4449 = _4446 & _4448;
    assign _4459 = _4449 ? _1490 : _4457;
    assign _4443 = _348 == _1277;
    assign _4445 = _4443 ? _1136 : _449;
    assign _4442 = _348 == _1276;
    assign _4460 = _4442 ? _4459 : _4445;
    assign _313 = _4460;
    always @(posedge _326) begin
        if (_324)
            _449 <= _1136;
        else
            _449 <= _313;
    end
    assign _451 = _449 == _2499;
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
    assign _4463 = _415 == _1490;
    assign _4464 = _4463 ? _318 : _362;
    assign _4461 = _348 == _1276;
    assign _4465 = _4461 ? _4464 : _362;
    assign _314 = _4465;
    always @(posedge _326) begin
        if (_324)
            _362 <= _352;
        else
            _362 <= _314;
    end
    assign _429 = _415 == _1490;
    assign _430 = f_in_fetch & _429;
    assign _431 = _430 ? _318 : _362;
    assign _4468 = _415 == _1463;
    assign _4469 = _4468 ? _318 : _359;
    assign _4466 = _348 == _1276;
    assign _4470 = _4466 ? _4469 : _359;
    assign _315 = _4470;
    always @(posedge _326) begin
        if (_324)
            _359 <= _352;
        else
            _359 <= _315;
    end
    assign _425 = _415 == _1463;
    assign _426 = f_in_fetch & _425;
    assign _427 = _426 ? _318 : _359;
    assign _4473 = _415 == _1998;
    assign _4474 = _4473 ? _318 : _356;
    assign _4471 = _348 == _1276;
    assign _4475 = _4471 ? _4474 : _356;
    assign _316 = _4475;
    always @(posedge _326) begin
        if (_324)
            _356 <= _352;
        else
            _356 <= _316;
    end
    assign _421 = _415 == _1998;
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
    assign _4503 = _405 + _4539;
    assign _4499 = _405 == _1125;
    assign _4500 = ~ _4499;
    assign _4501 = _4497 & _4500;
    assign _4504 = _4501 ? _4503 : _405;
    assign _4483 = _4482[2:2];
    assign _4484 = _1855 & _4483;
    assign _4506 = _4484 ? _1235 : _4504;
    assign _4508 = _2026 ? _1235 : _4506;
    assign _319 = _4508;
    always @(posedge _326) begin
        if (_324)
            _405 <= _1235;
        else
            _405 <= _319;
    end
    assign _4520 = _402 + _4539;
    assign _4516 = _402 == _1125;
    assign _4517 = ~ _4516;
    assign _4495 = 9'b111111111;
    assign _4496 = _4488 == _4495;
    assign _4493 = 6'b111111;
    assign _4492 = _4488[5:0];
    assign _4494 = _4492 == _4493;
    assign _4487 = 9'b000000000;
    assign _4509 = 9'b000000001;
    assign _4510 = _4488 + _4509;
    assign _4512 = _2026 ? _4487 : _4510;
    assign _320 = _4512;
    always @(posedge _326) begin
        if (_324)
            _4488 <= _4487;
        else
            _4488 <= _320;
    end
    assign _4489 = _4488[2:0];
    assign _4491 = _4489 == _2499;
    assign _4485 = _756[63:62];
    always @* begin
        case (_4485)
        0:
            _4497 <= vdd;
        1:
            _4497 <= _4491;
        2:
            _4497 <= _4494;
        default:
            _4497 <= _4496;
        endcase
    end
    assign _4518 = _4497 & _4517;
    assign _4521 = _4518 ? _4520 : _402;
    assign _4513 = _4482[1:1];
    assign _4514 = _1855 & _4513;
    assign _4523 = _4514 ? _1235 : _4521;
    assign _4525 = _2026 ? _1235 : _4523;
    assign _321 = _4525;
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
    assign _4527 = _348 == _1277;
    assign _4529 = _4527 ? _1285 : _384;
    assign _4526 = _348 == _1276;
    assign _4530 = _4526 ? f_changed_all : _4529;
    assign _4532 = _2026 ? _1285 : _4530;
    assign _322 = _4532;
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
    assign f_winner = f_fire0 ? _2718 : _1070;
    always @* begin
        case (f_winner)
        0:
            _4480 <= _4476;
        1:
            _4480 <= _4477;
        2:
            _4480 <= _4478;
        default:
            _4480 <= _4479;
        endcase
    end
    assign _4482 = _1854 ? _4481 : _4480;
    assign _4533 = _4482[0:0];
    assign _1853 = _415 == _1333;
    assign f_in_fetch = _348 == _1276;
    assign _1854 = f_in_fetch & _1853;
    assign _1855 = _1854 | _1252;
    assign _4534 = _1855 & _4533;
    assign _4543 = _4534 ? _1235 : _4541;
    assign _4545 = _2026 ? _1235 : _4543;
    assign _329 = _4545;
    always @(posedge _326) begin
        if (_324)
            _399 <= _1235;
        else
            _399 <= _329;
    end
    assign _2074 = _756[33:32];
    always @* begin
        case (_2074)
        0:
            _2075 <= _399;
        1:
            _2075 <= _402;
        2:
            _2075 <= _405;
        default:
            _2075 <= _405;
        endcase
    end
    assign _2073 = _756[49:34];
    assign _2076 = _2073 < _2075;
    assign _756 = _363[63:0];
    assign _2071 = _756[31:31];
    assign _2069 = ~ _1252;
    assign _2070 = f_in_eval & _2069;
    assign _2072 = _2070 & _2071;
    assign _2077 = _2072 & _2076;
    assign _2082 = _2077 & _2081;
    assign _2090 = _2082 | f_unexp_now;
    assign f_viol_now = _2090 | f_amb_now;
    assign _4551 = f_viol_now ? _4550 : _415;
    assign _4554 = _1252 ? _4553 : _4551;
    assign _4547 = _348 == _1277;
    assign _4555 = _4547 ? _4554 : _415;
    assign _4546 = _348 == _1276;
    assign _4558 = _4546 ? _4557 : _4555;
    assign _4560 = _2026 ? _1136 : _4558;
    assign _330 = _4560;
    always @(posedge _326) begin
        if (_324)
            _415 <= _1136;
        else
            _415 <= _330;
    end
    assign _4563 = _415 == _1333;
    assign _4564 = _4563 ? _318 : _353;
    assign _4561 = _348 == _1276;
    assign _4565 = _4561 ? _4564 : _353;
    assign _331 = _4565;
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
    assign _4584 = _1252 ? _4583 : _4581;
    assign _4569 = _348 == _2094;
    assign _4571 = _4569 ? _2718 : _348;
    assign _4567 = _348 == _1277;
    assign _4585 = _4567 ? _4584 : _4571;
    assign _4566 = _348 == _1276;
    assign _4588 = _4566 ? _4587 : _4585;
    assign _333 = host_stop;
    assign _4590 = _333 ? _2718 : _4588;
    assign _4592 = _2026 ? _1276 : _4590;
    assign _334 = _4592;
    always @(posedge _326) begin
        if (_324)
            _348 <= _2718;
        else
            _348 <= _334;
    end
    assign _1310 = _348 == _2718;
    assign _336 = host_verify;
    assign _2875 = _336 & _1310;
    assign _2877 = _2875 & _2876;
    assign _4594 = _2877 ? _1958 : f_sweeping;
    assign _4604 = f_sweeping ? _4603 : _4594;
    assign _337 = _4604;
    always @(posedge _326) begin
        if (_324)
            f_sweeping <= _1128;
        else
            f_sweeping <= _337;
    end
    assign _4616 = f_sweeping ? _4615 : _4609;
    assign _338 = _4616;
    always @(posedge _326) begin
        if (_324)
            f_image_valid <= _1128;
        else
            f_image_valid <= _338;
    end
    assign _340 = host_start;
    assign _2026 = _340 & f_image_valid;
    assign _4640 = _2026 ? _1285 : _4638;
    assign _341 = _4640;
    always @(posedge _326) begin
        if (_324)
            f_pout <= _1285;
        else
            f_pout <= _341;
    end
    assign _2800 = f_pout[7:7];
    assign _343 = host_pin_src;
    assign _2796 = _343[23:21];
    always @* begin
        case (_2796)
        0:
            _2807 <= _2800;
        1:
            _2807 <= f_lane0_out;
        2:
            _2807 <= _2801;
        3:
            _2807 <= _2802;
        4:
            _2807 <= _2804;
        5:
            _2807 <= f_lane1_out;
        6:
            _2807 <= _2805;
        default:
            _2807 <= _2806;
        endcase
    end
    assign _2871 = { _2807,
                     _2816,
                     _2825,
                     _2834,
                     _2843,
                     _2852,
                     _2861,
                     _2870 };
    assign _4642 = _2871 & _4641;
    assign pins_out = _4642;
    assign pins_oe = _2874;
    assign st_running = _2731;
    assign st_in_entry = f_in_fetch;
    assign st_cur_loc = _1260;
    assign st_accepting = _2730;
    assign st_taken = _2728;
    assign st_taken_edge = _2725;
    assign st_viol = _2722;
    assign st_viol_kind = _2719;
    assign st_timestamp = ts_reg;
    assign st_tx_full = _1720;
    assign st_tx_empty = _660;
    assign st_rx_data = _2714;
    assign st_rx_empty = _2505;
    assign st_vlog_data = _2503;
    assign st_vlog_empty = _2118;
    assign st_cov_rdata = _2126;
    assign st_irq = _2122;
    assign st_halted_viol = _2055;
    assign st_rx_overflow = _2048;
    assign st_vlog_overflow = _2036;
    assign st_cov_overrun = _2029;
    assign st_host_err = _2011;
    assign st_host_err_cause = _2016;
    assign st_lane_active = _1967;
    assign st_image_valid = f_image_valid;
    assign st_verify_busy = f_sweeping;
    assign st_tx_collision = _1957;
    assign st_drops = _1923;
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
