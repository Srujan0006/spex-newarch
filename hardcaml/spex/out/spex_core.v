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
    wire [7:0] _1745;
    wire [7:0] _1746;
    wire _1742;
    wire _1743;
    wire _1735;
    wire _1732;
    wire _1733;
    wire _1729;
    wire _1726;
    wire _1727;
    wire _1728;
    wire _1730;
    wire _1734;
    wire _1736;
    wire _1725;
    wire _1737;
    wire _1744;
    wire [7:0] _1747;
    wire [7:0] _1749;
    wire [7:0] _27;
    reg [7:0] _1740;
    wire [7:0] _1851;
    wire _1847;
    wire _1848;
    wire _1840;
    wire _1837;
    wire _1838;
    wire _1834;
    wire _1831;
    wire _1832;
    wire _1833;
    wire _1835;
    wire _1839;
    wire _1841;
    wire _1724;
    wire _1829;
    wire _1830;
    wire _1842;
    wire _1849;
    wire [7:0] _1852;
    wire [7:0] _1854;
    wire [7:0] _28;
    reg [7:0] _1845;
    wire [7:0] _1894;
    wire _1890;
    wire _1891;
    wire _1884;
    wire _1885;
    wire _1892;
    wire [7:0] _1895;
    wire [7:0] _1897;
    wire [7:0] _29;
    reg [7:0] _1888;
    wire [7:0] _1909;
    wire _1905;
    wire _1906;
    wire _1907;
    wire [7:0] _1910;
    wire [7:0] _1912;
    wire [7:0] _30;
    reg [7:0] _1903;
    wire [7:0] _1925;
    wire _1921;
    wire _1922;
    wire _1923;
    wire [7:0] _1926;
    wire _32;
    wire [7:0] _1928;
    wire [7:0] _33;
    reg [7:0] _1919;
    wire [39:0] _1929;
    wire _1964;
    wire _1942;
    wire _1960;
    wire _1965;
    wire _1967;
    wire _35;
    reg _1963;
    wire [1:0] _1973;
    wire [2:0] _2023;
    wire [2:0] _2025;
    wire [2:0] _40;
    reg [2:0] _2022;
    wire _2018;
    wire [2:0] _2008;
    wire [2:0] _2004;
    wire [2:0] _2005;
    wire [2:0] _2009;
    wire [2:0] _2001;
    wire [2:0] _2000;
    wire [2:0] _2002;
    wire [2:0] _2010;
    wire _1996;
    wire _1993;
    wire _1994;
    wire _1995;
    wire _1997;
    wire _1989;
    wire _1990;
    wire _1971;
    wire _1986;
    wire _1987;
    wire _1972;
    wire [1:0] _43;
    wire _1984;
    wire _1985;
    wire _1988;
    wire _1991;
    wire _44;
    reg _1269;
    wire _1980;
    wire _1979;
    wire _1981;
    wire _1977;
    wire _46;
    wire _48;
    wire _1976;
    wire _1978;
    wire _1982;
    wire _1974;
    wire _1975;
    wire _1983;
    wire _1992;
    wire _1998;
    wire [2:0] _2011;
    wire _2013;
    wire _2014;
    wire _2019;
    wire _2027;
    wire _50;
    wire _2029;
    wire _51;
    reg _2017;
    wire [7:0] _53;
    reg [7:0] _1264;
    wire [7:0] _1261;
    wire _1914;
    wire _1915;
    wire _2030;
    wire _2031;
    wire _54;
    reg _1256;
    wire _56;
    wire _1253;
    wire _1913;
    wire _1916;
    wire _2037;
    wire _2039;
    wire _57;
    reg _2035;
    wire _1900;
    wire _2044;
    wire _2046;
    wire _59;
    reg _2042;
    wire _2050;
    wire _1882;
    wire _1875;
    wire _1883;
    wire _1827;
    wire _1823;
    wire _1828;
    wire _2047;
    wire _61;
    wire _2048;
    wire _2049;
    wire _2051;
    wire _2056;
    wire _2058;
    wire _62;
    reg _2054;
    wire _2062;
    wire _2063;
    wire _2068;
    wire _66;
    wire _2070;
    wire _2072;
    wire _67;
    reg _2066;
    wire _2101;
    wire _2103;
    wire _2099;
    wire _2105;
    wire _2106;
    wire _2107;
    wire _2074;
    wire _2108;
    wire _2110;
    wire _68;
    reg _2061;
    wire _2125;
    wire [4:0] _70;
    wire [5:0] _2118;
    wire _2119;
    wire _2120;
    wire _72;
    wire _2121;
    wire [4:0] _2113;
    wire [4:0] _2111;
    wire [4:0] _74;
    wire _2112;
    wire [4:0] _2114;
    wire [5:0] _2115;
    wire _2116;
    wire _2117;
    wire _2122;
    wire _2126;
    wire _2127;
    wire _2128;
    wire [31:0] _77;
    wire [31:0] _2131;
    wire _2129;
    wire _2130;
    wire [31:0] _2132;
    wire [2:0] _2505;
    wire _2506;
    wire _2507;
    wire [47:0] _2504;
    reg [47:0] _2508;
    wire _2500;
    wire _2501;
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
    wire [2:0] _2139;
    wire [2:0] _2140;
    wire [2:0] _80;
    reg [2:0] _2137;
    wire _2464;
    wire _2465;
    wire [2:0] _2431;
    wire [28:0] _2148;
    wire [28:0] _2147;
    wire [28:0] _2150;
    wire [28:0] _2151;
    wire [2:0] _2144;
    wire _2146;
    wire [28:0] _2152;
    wire [28:0] _81;
    reg [28:0] ts_hi_m1;
    wire [28:0] _2429;
    wire [2:0] _2170;
    wire _2166;
    wire _2167;
    wire _2164;
    wire _2168;
    wire [2:0] _2171;
    wire _2161;
    wire _2162;
    wire _2159;
    wire _2158;
    wire _2160;
    wire _2163;
    wire [2:0] _2173;
    wire _2154;
    wire [2:0] _2174;
    wire [2:0] _82;
    reg [2:0] _2157;
    wire _2420;
    wire [2:0] _2422;
    wire [2:0] _2191;
    wire _2187;
    wire _2188;
    wire _2185;
    wire _2189;
    wire [2:0] _2192;
    wire _2182;
    wire _2183;
    wire _2180;
    wire _2179;
    wire _2181;
    wire _2184;
    wire [2:0] _2194;
    wire _2175;
    wire [2:0] _2195;
    wire [2:0] _83;
    reg [2:0] _2178;
    wire _2417;
    wire [2:0] _2419;
    wire [2:0] _2423;
    wire [2:0] _2212;
    wire _2208;
    wire _2209;
    wire _2206;
    wire _2210;
    wire [2:0] _2213;
    wire _2203;
    wire _2204;
    wire _2201;
    wire _2200;
    wire _2202;
    wire _2205;
    wire [2:0] _2215;
    wire _2196;
    wire [2:0] _2216;
    wire [2:0] _84;
    reg [2:0] _2199;
    wire _2413;
    wire [2:0] _2415;
    wire [2:0] _2233;
    wire _2229;
    wire _2230;
    wire _2227;
    wire _2231;
    wire [2:0] _2234;
    wire _2224;
    wire _2225;
    wire _2222;
    wire _2221;
    wire _2223;
    wire _2226;
    wire [2:0] _2236;
    wire _2217;
    wire [2:0] _2237;
    wire [2:0] _85;
    reg [2:0] _2220;
    wire _2410;
    wire [2:0] _2412;
    wire [2:0] _2416;
    wire [2:0] _2424;
    wire [2:0] _2254;
    wire _2250;
    wire _2251;
    wire _2248;
    wire _2252;
    wire [2:0] _2255;
    wire _2245;
    wire _2246;
    wire _2243;
    wire _2242;
    wire _2244;
    wire _2247;
    wire [2:0] _2257;
    wire _2238;
    wire [2:0] _2258;
    wire [2:0] _86;
    reg [2:0] _2241;
    wire _2405;
    wire [2:0] _2407;
    wire [2:0] _2275;
    wire _2271;
    wire _2272;
    wire _2269;
    wire _2273;
    wire [2:0] _2276;
    wire _2266;
    wire _2267;
    wire _2264;
    wire _2263;
    wire _2265;
    wire _2268;
    wire [2:0] _2278;
    wire _2259;
    wire [2:0] _2279;
    wire [2:0] _87;
    reg [2:0] _2262;
    wire _2402;
    wire [2:0] _2404;
    wire [2:0] _2408;
    wire [2:0] _2296;
    wire _2292;
    wire _2293;
    wire _2290;
    wire _2294;
    wire [2:0] _2297;
    wire _2287;
    wire _2288;
    wire _2285;
    wire _2284;
    wire _2286;
    wire _2289;
    wire [2:0] _2299;
    wire _2280;
    wire [2:0] _2300;
    wire [2:0] _88;
    reg [2:0] _2283;
    wire _2398;
    wire [2:0] _2400;
    wire [2:0] _2317;
    wire _2313;
    wire _2314;
    wire _2311;
    wire _2315;
    wire [2:0] _2318;
    wire _2308;
    wire _2309;
    wire _2306;
    wire _2305;
    wire _2307;
    wire _2310;
    wire [2:0] _2320;
    wire _2301;
    wire [2:0] _2321;
    wire [2:0] _89;
    reg [2:0] _2304;
    wire _2395;
    wire [2:0] _2397;
    wire [2:0] _2401;
    wire [2:0] _2409;
    wire [2:0] _2425;
    wire _2390;
    wire _2389;
    wire _2391;
    wire _2387;
    wire _2386;
    wire _2388;
    wire _2392;
    wire _2383;
    wire _2382;
    wire _2384;
    wire _2380;
    wire _2379;
    wire _2381;
    wire _2385;
    wire _2393;
    wire [2:0] _2426;
    wire _2368;
    wire _2367;
    wire _2369;
    wire [2:0] _2371;
    wire _2363;
    wire _2362;
    wire _2364;
    wire [2:0] _2366;
    wire _2372;
    wire [2:0] _2373;
    wire _2356;
    wire _2355;
    wire _2357;
    wire [2:0] _2359;
    wire _2351;
    wire _2350;
    wire _2352;
    wire [2:0] _2354;
    wire _2360;
    wire [2:0] _2361;
    wire _2374;
    wire [2:0] _2375;
    wire _2342;
    wire _2341;
    wire _2343;
    wire [2:0] _2345;
    wire _2337;
    wire _2336;
    wire _2338;
    wire [2:0] _2340;
    wire _2346;
    wire [2:0] _2347;
    wire _2330;
    wire _2329;
    wire _2331;
    wire [2:0] _2333;
    wire _2325;
    wire _2324;
    wire _2326;
    wire [2:0] _2328;
    wire _2334;
    wire [2:0] _2335;
    wire _2348;
    wire [2:0] _2349;
    wire _2376;
    wire [2:0] _2377;
    wire [2:0] _2378;
    wire [2:0] _2427;
    wire [2:0] _2322;
    wire _2428;
    wire [28:0] _2430;
    wire [31:0] _2432;
    wire [47:0] _2436;
    reg [47:0] _2439;
    wire [47:0] _90;
    reg [47:0] _2466;
    wire [2:0] _2459;
    wire [3:0] _2123;
    wire [3:0] _2448;
    wire [3:0] _2449;
    wire [3:0] _2447;
    wire [3:0] _2450;
    wire [3:0] _1898;
    wire _1899;
    wire _2133;
    reg _2442;
    wire _91;
    wire _2134;
    wire _2445;
    wire [3:0] _2451;
    reg [3:0] _2454;
    wire [3:0] _92;
    wire _2124;
    wire _2443;
    wire _94;
    wire _2444;
    wire [2:0] _2460;
    wire [2:0] _95;
    reg [2:0] _2457;
    reg [47:0] _2509;
    wire [4:0] _2716;
    wire _2717;
    wire _2718;
    reg [7:0] _2719;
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
    wire _2537;
    wire _2538;
    reg [7:0] _2539;
    wire [4:0] _2518;
    wire [4:0] _2519;
    wire [4:0] _98;
    reg [4:0] _2516;
    wire _2531;
    wire _2532;
    reg [7:0] _2533;
    wire [4:0] _2526;
    wire [4:0] _2527;
    wire [4:0] _99;
    reg [4:0] _2524;
    reg [7:0] _2720;
    wire [31:0] _2721;
    wire [31:0] _2722;
    wire [31:0] _103;
    reg [31:0] ts_reg;
    wire [1:0] _2724;
    wire [1:0] _2433;
    wire [1:0] _2435;
    reg [1:0] _2725;
    reg _2728;
    reg [1:0] _2731;
    reg _2734;
    wire _2735;
    wire _2736;
    wire _2737;
    wire [7:0] _2878;
    wire [7:0] _2879;
    wire [7:0] _2759;
    wire [7:0] _2757;
    wire [7:0] _2756;
    wire [7:0] _2755;
    wire [7:0] _2754;
    reg [7:0] _2758;
    wire [7:0] _2760;
    wire [7:0] _2761;
    wire [7:0] _2752;
    wire [7:0] _2753;
    wire [7:0] _2762;
    wire [7:0] _2796;
    wire [7:0] _2797;
    wire [7:0] _2799;
    wire [7:0] _2801;
    wire [7:0] _113;
    reg [7:0] f_poe;
    wire [7:0] _2880;
    wire [7:0] _116;
    wire [7:0] _4645;
    wire _2875;
    wire _2874;
    wire _2872;
    wire _2873;
    wire _2871;
    wire _2870;
    wire _2869;
    wire [2:0] _2868;
    reg _2876;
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
    wire [2:0] _4637;
    wire _4634;
    wire [1:0] _4635;
    wire [3:0] _4636;
    wire [6:0] _4638;
    wire [7:0] _4639;
    wire [7:0] _4640;
    wire _2793;
    wire _2792;
    wire _2791;
    wire _2789;
    wire _2790;
    wire _2787;
    wire _2788;
    wire _2784;
    wire _2785;
    wire _2786;
    wire _2781;
    wire _2782;
    wire _2783;
    wire _2778;
    wire _2777;
    wire _2779;
    wire _2776;
    wire _2780;
    wire [7:0] _2794;
    wire _2763;
    wire _2769;
    wire [7:0] _2795;
    wire [7:0] _4632;
    wire [7:0] _4628;
    wire [7:0] _4626;
    wire [7:0] _4625;
    wire [7:0] _4624;
    wire [7:0] _4623;
    reg [7:0] _4627;
    wire [7:0] _4629;
    wire [7:0] _4630;
    wire [7:0] _2750;
    wire [7:0] _2748;
    wire [7:0] _2747;
    wire [7:0] _2746;
    wire [7:0] _2745;
    reg [7:0] _2749;
    wire [7:0] _2751;
    wire [7:0] _4621;
    wire [7:0] _4622;
    wire [7:0] _4631;
    wire [7:0] _4633;
    wire [7:0] _4641;
    wire _2739;
    wire _2740;
    wire _2741;
    wire [7:0] _4642;
    wire [31:0] _118;
    wire [31:0] _4614;
    wire [31:0] _2992;
    wire [30:0] _2990;
    wire [31:0] _2991;
    wire [31:0] _2993;
    wire [30:0] _2987;
    wire [31:0] _2988;
    wire [30:0] _2980;
    wire [31:0] _2981;
    wire [31:0] _2983;
    wire [30:0] _2977;
    wire [31:0] _2978;
    wire [30:0] _2970;
    wire [31:0] _2971;
    wire [31:0] _2973;
    wire [30:0] _2967;
    wire [31:0] _2968;
    wire [30:0] _2960;
    wire [31:0] _2961;
    wire [31:0] _2963;
    wire [30:0] _2957;
    wire [31:0] _2958;
    wire [30:0] _2950;
    wire [31:0] _2951;
    wire [31:0] _2953;
    wire [30:0] _2947;
    wire [31:0] _2948;
    wire [30:0] _2940;
    wire [31:0] _2941;
    wire [31:0] _2943;
    wire [30:0] _2937;
    wire [31:0] _2938;
    wire [30:0] _2930;
    wire [31:0] _2931;
    wire [31:0] _2933;
    wire [30:0] _2927;
    wire [31:0] _2928;
    wire [30:0] _2920;
    wire [31:0] _2921;
    wire [31:0] _2923;
    wire [30:0] _2917;
    wire [31:0] _2918;
    wire [7:0] _2911;
    wire [7:0] _2910;
    wire [7:0] _2909;
    wire [7:0] _2908;
    wire [7:0] _2907;
    wire [7:0] _2906;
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
    wire [12:0] _2893;
    wire [12:0] _2894;
    wire [3:0] _2895;
    reg [7:0] _2912;
    wire [23:0] _2892;
    wire [31:0] _2913;
    wire _2890;
    wire _2891;
    wire [31:0] _2995;
    wire [31:0] _2888;
    wire [31:0] _2996;
    wire [31:0] _119;
    reg [31:0] _2886;
    wire [31:0] _2914;
    wire _2915;
    wire [31:0] _2924;
    wire _2925;
    wire [31:0] _2934;
    wire _2935;
    wire [31:0] _2944;
    wire _2945;
    wire [31:0] _2954;
    wire _2955;
    wire [31:0] _2964;
    wire _2965;
    wire [31:0] _2974;
    wire _2975;
    wire [31:0] _2984;
    wire _2985;
    wire [31:0] _2994;
    wire [31:0] _4615;
    wire f_sw_match;
    wire _4617;
    wire _4619;
    wire _1331;
    wire _1330;
    wire f_store_we;
    wire _4609;
    wire _4611;
    wire _4613;
    wire [12:0] _4602;
    wire [12:0] _3000;
    wire [12:0] _2998;
    wire [12:0] _3001;
    wire [12:0] _120;
    reg [12:0] f_sw_cnt;
    wire f_sw_last;
    wire _4605;
    wire _122;
    wire _124;
    wire _4599;
    wire _4600;
    wire _4601;
    wire _4607;
    wire _2882;
    wire [1:0] _4591;
    wire [1:0] _4587;
    wire [1:0] _2100;
    wire _4578;
    wire [1:0] _4580;
    wire _4577;
    wire [1:0] _4582;
    wire _4576;
    wire [1:0] _4584;
    wire [1:0] _4585;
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
    wire [2:0] _4561;
    wire [5:0] _1259;
    wire [5:0] _126;
    wire [5:0] _3018;
    wire [5:0] _128;
    wire [5:0] _3005;
    wire [5:0] _129;
    reg [5:0] _3004;
    wire _3008;
    wire [5:0] _3009;
    wire [5:0] _3010;
    wire [5:0] _3019;
    wire _3006;
    wire [5:0] _3020;
    wire [5:0] _3021;
    wire [5:0] _130;
    reg [5:0] _1260;
    wire [5:0] _3014;
    wire [5:0] _3013;
    wire [5:0] _3012;
    wire [5:0] _3011;
    reg [5:0] _3015;
    wire _3016;
    wire _3017;
    wire [2:0] _4557;
    wire _4552;
    wire [2:0] _4554;
    wire [7:0] _2091;
    wire _2093;
    wire _2094;
    wire _2089;
    wire _2090;
    wire f_unexp_now;
    wire _3025;
    wire _3026;
    wire _3028;
    wire _3029;
    wire _3024;
    wire _3022;
    wire _3030;
    wire _131;
    reg _2086;
    wire _2087;
    wire [15:0] _4543;
    wire [15:0] _4544;
    wire _4540;
    wire _4541;
    wire _4542;
    wire [15:0] _4545;
    wire [2:0] _4485;
    wire [2:0] _4483;
    wire [2:0] _4482;
    wire [2:0] _4481;
    wire [2:0] _4480;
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
    wire [7:0] _3035;
    wire [7:0] _3036;
    wire _3032;
    wire [7:0] _3034;
    wire _3031;
    wire [7:0] _3037;
    wire [7:0] _3039;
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
    wire [1:0] _3040;
    wire [1:0] _135;
    reg [1:0] _704;
    wire _706;
    wire _883;
    wire _920;
    wire _880;
    wire _3044;
    wire _3042;
    wire _3045;
    wire _3047;
    wire _3049;
    wire _136;
    reg _697;
    wire [15:0] _3056;
    wire [15:0] _3057;
    wire _3059;
    wire _3050;
    wire _3060;
    wire _3062;
    wire _3063;
    wire _3064;
    wire _3065;
    wire _3067;
    wire _3069;
    wire _137;
    reg _694;
    wire [15:0] _139;
    wire [15:0] _141;
    wire [15:0] _3107;
    wire [15:0] _3108;
    wire [15:0] _3109;
    wire _3111;
    wire _3082;
    wire _3083;
    wire _3085;
    wire _3086;
    wire _3087;
    wire _3088;
    wire _3090;
    wire _142;
    reg g_crc_bad;
    wire _3084;
    wire _3101;
    wire [5:0] _3099;
    wire _3100;
    wire _3102;
    wire _3103;
    wire _3104;
    wire _3105;
    wire _3106;
    wire _3094;
    wire _3092;
    wire _3091;
    wire _3093;
    wire _3095;
    wire _143;
    reg g_resid_chk;
    wire _3112;
    wire _3114;
    wire _3116;
    wire _144;
    reg _691;
    wire _3120;
    wire _3118;
    wire _3121;
    wire _3123;
    wire _3125;
    wire _145;
    reg _683;
    wire [15:0] _3132;
    wire [15:0] _3133;
    wire _3135;
    wire _3126;
    wire _3136;
    wire _3138;
    wire _3139;
    wire _3140;
    wire _3141;
    wire _3143;
    wire _3145;
    wire _146;
    reg _680;
    wire [15:0] _148;
    wire [15:0] _150;
    wire [15:0] _3183;
    wire [15:0] _3184;
    wire [15:0] _3185;
    wire _3187;
    wire _3158;
    wire _3159;
    wire _3161;
    wire _3162;
    wire _3163;
    wire _3164;
    wire _3166;
    wire _151;
    reg g_crc_bad_0;
    wire _3160;
    wire _3177;
    wire _3176;
    wire _3178;
    wire _3179;
    wire _3180;
    wire _3181;
    wire _3182;
    wire _3170;
    wire _3168;
    wire _3167;
    wire _3169;
    wire _3171;
    wire _152;
    reg g_resid_chk_0;
    wire _3188;
    wire _3190;
    wire _3192;
    wire _153;
    reg _677;
    wire [7:0] _155;
    wire [6:0] _668;
    wire [6:0] _667;
    wire _669;
    wire [15:0] _664;
    wire _3197;
    wire _3196;
    wire _3198;
    wire _3195;
    wire _3199;
    wire _3194;
    wire _3200;
    wire [14:0] _3193;
    wire [15:0] _3201;
    wire [15:0] _156;
    reg [15:0] _665;
    wire _666;
    wire [5:0] _661;
    wire [5:0] _3214;
    wire [5:0] _3212;
    wire [5:0] _3215;
    wire _2511;
    wire _2520;
    wire _158;
    wire _2521;
    wire _2512;
    wire _3208;
    wire _3204;
    wire _3202;
    wire _3203;
    wire _3205;
    wire _3209;
    wire f_rx_push;
    wire _2513;
    wire _3210;
    wire [5:0] _3216;
    reg [5:0] _3219;
    wire [5:0] _160;
    wire _662;
    wire _658;
    wire [6:0] _4296;
    wire [7:0] _4297;
    wire _4294;
    wire _4293;
    wire _4292;
    wire _4291;
    wire _4290;
    wire _4289;
    wire _4288;
    wire _4287;
    wire [7:0] _4295;
    wire [5:0] _4279;
    wire [5:0] _4277;
    wire [5:0] _4280;
    wire _1723;
    wire _3235;
    wire _3232;
    wire _162;
    wire _3233;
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
    reg _1720;
    wire _1681;
    wire [5:0] _1672;
    wire _1673;
    wire _1674;
    wire [9:0] _1668;
    wire _1670;
    wire _1671;
    wire _1675;
    wire _4267;
    wire _4268;
    wire [1:0] _4271;
    wire _4260;
    wire _4261;
    wire _4262;
    wire _4263;
    wire [1:0] _4265;
    wire [2:0] _4246;
    wire [2:0] _4243;
    wire _4239;
    wire _4237;
    wire _4238;
    wire _4240;
    wire [2:0] _4244;
    wire _4235;
    wire [2:0] _4247;
    wire _4248;
    wire [2:0] _4229;
    wire _4225;
    wire _4223;
    wire _4224;
    wire _4226;
    wire [2:0] _4230;
    wire _4221;
    wire [2:0] _4232;
    wire _4233;
    wire _4249;
    wire _4250;
    wire _4251;
    wire _4217;
    wire _4215;
    wire _4218;
    wire [15:0] _4210;
    wire _4211;
    wire _4208;
    wire _4212;
    wire _4206;
    wire _4207;
    wire _4213;
    wire _4219;
    wire _4252;
    wire [1:0] _4254;
    wire [1:0] _4256;
    wire [1:0] _4202;
    wire _4198;
    wire [1:0] _4200;
    wire [1:0] _4203;
    wire _3455;
    wire _3456;
    wire _163;
    reg _3222;
    wire _4124;
    wire _4122;
    wire _4123;
    reg _4125;
    wire [2:0] _165;
    wire [2:0] _4106;
    wire [2:0] _4107;
    wire [2:0] _4102;
    wire _4098;
    wire _4096;
    wire _4097;
    wire _4099;
    wire [2:0] _4103;
    wire _4094;
    wire [2:0] _4108;
    wire [2:0] _4109;
    wire [2:0] _4088;
    wire [2:0] _4089;
    wire [2:0] _4084;
    wire _3451;
    wire _3450;
    wire _3449;
    wire _3448;
    wire _3447;
    wire _3446;
    wire _3445;
    wire _3441;
    wire _3440;
    wire _3439;
    wire _3438;
    wire _3437;
    wire _3436;
    wire _3435;
    wire _3427;
    wire _3428;
    reg [7:0] _3429;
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
    wire [4:0] _3458;
    wire [4:0] _3459;
    wire [4:0] _166;
    reg [4:0] _3239;
    wire _3241;
    wire _3242;
    wire [7:0] _3525;
    wire [7:0] _3476;
    wire [7:0] _3474;
    wire [7:0] _3477;
    wire [7:0] _167;
    reg [7:0] _3464;
    wire [7:0] _3473;
    wire [7:0] _3518;
    wire [7:0] _3485;
    wire [7:0] _3483;
    wire [7:0] _3486;
    wire [7:0] _168;
    reg [7:0] _3482;
    wire [6:0] _3503;
    wire [7:0] _3504;
    wire [6:0] _3501;
    wire _3499;
    wire _3498;
    wire _3497;
    wire _3496;
    wire _3495;
    wire _3494;
    wire _3493;
    wire _3492;
    wire [2:0] _3490;
    wire [2:0] _3489;
    wire [2:0] _3488;
    wire [2:0] _3487;
    reg [2:0] _3491;
    reg _3500;
    wire [7:0] _3502;
    reg [7:0] _3505;
    wire [7:0] _3506;
    wire [7:0] _169;
    reg [7:0] _657;
    wire _3484;
    wire _3510;
    wire _3478;
    wire _3479;
    wire _3508;
    wire [1:0] _1865;
    wire [1:0] _1864;
    wire [1:0] _1863;
    wire [1:0] _1862;
    reg [1:0] _1866;
    wire [1:0] _1868;
    wire _1870;
    wire _1871;
    reg f_eng_push;
    wire _1880;
    wire _1877;
    wire _1878;
    wire _1876;
    wire _1879;
    wire _1881;
    wire _3511;
    wire _170;
    reg _1857;
    wire [7:0] _3517;
    wire _3475;
    wire _3515;
    wire _1817;
    wire [2:0] _1811;
    wire _1806;
    wire g_tx_bit_0;
    wire _1807;
    wire _1808;
    wire _1809;
    wire [2:0] _1812;
    wire _1814;
    wire _1815;
    wire _1786;
    wire _1816;
    wire _1818;
    reg _1821;
    wire _1782;
    wire _1783;
    wire _1822;
    wire _3460;
    wire _3461;
    wire _3513;
    wire _3516;
    wire _171;
    reg _1752;
    wire _1825;
    wire _1824;
    wire _1826;
    wire [7:0] _3519;
    wire [7:0] _3526;
    wire [7:0] _172;
    wire [7:0] _173;
    wire [7:0] _175;
    wire [7:0] _3229;
    reg [7:0] _3243;
    wire [4:0] _3915;
    wire _3912;
    wire _1957;
    wire _1787;
    wire _3902;
    wire _3903;
    wire [1:0] _3906;
    wire _3895;
    wire _3896;
    wire _3897;
    wire _3898;
    wire [1:0] _3900;
    wire [2:0] _3881;
    wire [2:0] _3878;
    wire _3874;
    wire _3872;
    wire _3873;
    wire _3875;
    wire [2:0] _3879;
    wire _3870;
    wire [2:0] _3882;
    wire _3883;
    wire [2:0] _3864;
    wire _3860;
    wire _3858;
    wire _3859;
    wire _3861;
    wire [2:0] _3865;
    wire _3856;
    wire [2:0] _3867;
    wire _3868;
    wire _3884;
    wire _3885;
    wire _3886;
    wire _3852;
    wire _3850;
    wire _3853;
    wire [15:0] _3845;
    wire _3846;
    wire _3843;
    wire _3847;
    wire _3841;
    wire _3842;
    wire _3848;
    wire _3854;
    wire _3887;
    wire [1:0] _3889;
    wire [1:0] _3891;
    wire [1:0] _3837;
    wire _3833;
    wire [1:0] _3835;
    wire [1:0] _3838;
    wire _3554;
    wire _3555;
    wire _176;
    reg _3529;
    wire _3763;
    wire _3761;
    wire _3762;
    reg _3764;
    wire [2:0] _178;
    wire [2:0] _3745;
    wire [2:0] _3746;
    wire [2:0] _3741;
    wire _3737;
    wire _3735;
    wire _3736;
    wire _3738;
    wire [2:0] _3742;
    wire _3733;
    wire [2:0] _3747;
    wire [2:0] _3748;
    wire [2:0] _3727;
    wire [2:0] _3728;
    wire [2:0] _3723;
    wire _3550;
    wire _3549;
    wire _3548;
    wire _3547;
    wire _3546;
    wire _3545;
    wire _3544;
    wire _3540;
    wire _3539;
    wire _3538;
    wire _3537;
    wire _3536;
    wire _3535;
    wire _3534;
    wire [7:0] _3531;
    wire [6:0] _3470;
    wire [7:0] _3471;
    wire [6:0] _3468;
    wire [7:0] _3469;
    wire [7:0] _3472;
    wire [7:0] _3560;
    wire [7:0] _3561;
    wire [7:0] _3562;
    wire [7:0] _3563;
    wire [7:0] _3556;
    wire [7:0] _3557;
    wire [7:0] _3558;
    wire [7:0] _3559;
    wire [7:0] _3564;
    wire [7:0] _179;
    reg [7:0] g_byte;
    wire _1954;
    wire _1951;
    wire _1952;
    wire _1955;
    wire [7:0] _3532;
    wire _3533;
    wire [7:0] _3541;
    wire _181;
    wire [7:0] _3542;
    wire _3543;
    wire [2:0] _3572;
    wire [5:0] _1773;
    wire _1774;
    wire _1775;
    wire [9:0] _1769;
    wire _1771;
    wire _1772;
    wire _1776;
    wire _1777;
    wire [2:0] _3573;
    wire [2:0] _3574;
    wire [2:0] _3575;
    wire [2:0] _3576;
    wire [2:0] _3566;
    wire [2:0] _3567;
    wire [2:0] _3568;
    wire [2:0] _3569;
    wire [2:0] _3570;
    wire [2:0] _3577;
    wire [2:0] _3579;
    wire [2:0] _182;
    reg [2:0] g_bitpos;
    reg _3551;
    wire _184;
    wire [31:0] _186;
    wire [30:0] _3632;
    wire [31:0] _3634;
    wire _3625;
    wire _3626;
    wire [31:0] _3628;
    wire [30:0] _3622;
    wire [31:0] _3624;
    wire [31:0] _3629;
    wire [5:0] _3618;
    wire _3619;
    wire _3620;
    wire [9:0] _3613;
    wire _3615;
    wire _3616;
    wire _3612;
    wire _3617;
    wire _3621;
    wire [31:0] _3630;
    wire [31:0] _3631;
    wire [5:0] _188;
    wire [5:0] _3589;
    wire [5:0] _3590;
    wire [5:0] _3591;
    wire [5:0] _3592;
    wire [5:0] _3583;
    wire [5:0] _3584;
    wire [5:0] _3585;
    wire [5:0] _3586;
    wire [5:0] _3587;
    wire [5:0] _3593;
    wire [5:0] _3594;
    wire [5:0] _3596;
    wire [5:0] _189;
    reg [5:0] g_left;
    wire _1802;
    wire _1803;
    wire _3074;
    wire _3073;
    wire _3075;
    wire _3076;
    wire [31:0] _3635;
    wire [31:0] _3636;
    wire [31:0] _3637;
    wire [31:0] _191;
    wire _3603;
    wire _3604;
    wire [31:0] _3606;
    wire [30:0] _3600;
    wire [31:0] _3602;
    wire [31:0] _3607;
    wire [30:0] _3597;
    wire [31:0] _3599;
    wire [31:0] _3608;
    wire [31:0] _3609;
    wire [31:0] _3610;
    wire [31:0] _3611;
    wire [31:0] _3638;
    wire [31:0] _3639;
    wire [31:0] _3641;
    wire [31:0] _192;
    reg [31:0] g_crc;
    wire _3080;
    wire _3081;
    wire [7:0] _3657;
    wire [7:0] _3658;
    wire [7:0] _193;
    reg [7:0] g_lim;
    wire [15:0] _1765;
    wire [15:0] _195;
    wire [14:0] _3054;
    wire [15:0] _3055;
    wire [15:0] _3659;
    wire [15:0] _3660;
    wire [15:0] _3661;
    wire [15:0] _3663;
    wire [15:0] _196;
    reg [15:0] g_sr;
    wire [3:0] _3649;
    wire [3:0] _198;
    wire _3650;
    wire [3:0] _3651;
    wire [7:0] _3653;
    wire [5:0] _200;
    wire [7:0] _3647;
    wire [7:0] _3654;
    wire [15:0] _3655;
    wire _3656;
    wire _3684;
    wire [5:0] _202;
    wire [5:0] _3670;
    wire _3671;
    wire [9:0] _3666;
    wire _3668;
    wire _204;
    wire _3664;
    wire _206;
    wire _3665;
    wire _3669;
    wire _3672;
    wire _3674;
    wire _3675;
    wire _3676;
    wire _3677;
    wire _3678;
    wire _3680;
    wire _3682;
    wire _207;
    reg g_len_cap;
    wire _3685;
    wire _3687;
    wire _208;
    reg g_len_known;
    wire [15:0] _1766;
    wire [15:0] _3707;
    wire _1754;
    wire _1768;
    wire [15:0] _3708;
    wire _1753;
    wire [15:0] _3709;
    wire _3690;
    wire _3688;
    wire _3689;
    wire _3691;
    wire _3693;
    wire _209;
    reg g_last;
    wire _1637;
    wire _1634;
    wire _1638;
    wire _3695;
    wire _3696;
    wire _3697;
    wire _3699;
    wire _210;
    reg g_prev;
    wire _1631;
    wire _1628;
    wire _1632;
    wire _1639;
    wire _1640;
    wire _1641;
    wire [15:0] _3710;
    wire [15:0] _3701;
    wire [15:0] _3702;
    wire [15:0] _3703;
    wire [15:0] _3704;
    wire [15:0] _3705;
    wire [15:0] _3711;
    wire [15:0] _3713;
    wire [15:0] _211;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _3552;
    wire _3553;
    wire _3719;
    wire _3717;
    wire _3718;
    wire _3720;
    wire [2:0] _3724;
    wire _3715;
    wire [2:0] _3729;
    wire [2:0] _3730;
    wire [2:0] _3731;
    wire [2:0] _3749;
    wire [2:0] _3751;
    wire [2:0] _212;
    reg [2:0] g_run;
    wire _1625;
    wire [1:0] _214;
    wire _1620;
    wire _1621;
    wire _1626;
    wire _1797;
    wire _1804;
    wire _3765;
    wire _3766;
    wire _1792;
    wire _1790;
    wire _1793;
    wire _1794;
    wire _1795;
    wire _3758;
    wire _3755;
    wire _3752;
    wire _3753;
    wire _3756;
    wire _3757;
    wire _3759;
    wire _3767;
    wire _3769;
    wire _3771;
    wire _3773;
    wire _3775;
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
    wire [1:0] _3840;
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
    wire _3821;
    wire _3822;
    wire [15:0] _3823;
    wire [15:0] _3825;
    wire [15:0] _3827;
    wire _3805;
    wire [14:0] _1565;
    wire [15:0] _1566;
    reg [15:0] _1569;
    wire [16:0] _3801;
    wire _3802;
    wire [16:0] _3795;
    reg [16:0] _3798;
    wire [16:0] _3790;
    wire [15:0] _223;
    wire [16:0] _3789;
    wire [16:0] _3791;
    reg [16:0] _3794;
    wire [7:0] _225;
    wire [8:0] _3809;
    wire [7:0] _3811;
    wire [7:0] _3812;
    wire [7:0] _3813;
    wire [7:0] _3815;
    wire [7:0] _226;
    reg [7:0] _3783;
    wire [8:0] _3808;
    wire [8:0] _3810;
    wire _3816;
    wire _3817;
    wire _3818;
    wire _3820;
    wire _227;
    reg _3788;
    wire [16:0] _3799;
    wire [16:0] _3785;
    wire _3800;
    wire _3803;
    wire _3806;
    wire _3784;
    wire _3807;
    wire [15:0] _3829;
    wire _3779;
    wire _3777;
    wire _688;
    wire _3776;
    wire _3778;
    wire _3780;
    wire [15:0] _3830;
    wire [15:0] _3832;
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
    wire [1:0] _3892;
    wire _1785;
    wire [1:0] _3894;
    wire _3581;
    wire [1:0] _3901;
    wire _1501;
    wire [1:0] _3907;
    wire _1498;
    wire _1499;
    wire [1:0] _3909;
    wire [1:0] _237;
    reg [1:0] g_mode;
    wire _1503;
    wire _1788;
    wire _1796;
    wire _1956;
    wire _1958;
    wire _1949;
    wire _1948;
    wire _1950;
    wire _1959;
    wire _1940;
    wire _1938;
    wire _1941;
    wire _3910;
    wire _3911;
    wire _238;
    wire _3913;
    wire [4:0] _3916;
    wire [4:0] _239;
    reg [4:0] _3228;
    reg [7:0] _3430;
    wire [7:0] _3432;
    wire [6:0] _3522;
    wire [7:0] _3523;
    wire [6:0] _3520;
    wire [7:0] _3521;
    wire [7:0] _3524;
    wire [7:0] _3921;
    wire [7:0] _3922;
    wire [7:0] _3923;
    wire [7:0] _3924;
    wire [7:0] _3917;
    wire [7:0] _3918;
    wire [7:0] _3919;
    wire [7:0] _3920;
    wire [7:0] _3925;
    wire [7:0] _240;
    reg [7:0] g_byte_0;
    wire _1946;
    wire _1943;
    wire _1944;
    wire _1947;
    wire [7:0] _3433;
    wire _3434;
    wire [7:0] _3442;
    wire _242;
    wire [7:0] _3443;
    wire _3444;
    wire [2:0] _3933;
    wire [2:0] _3934;
    wire [2:0] _3935;
    wire [2:0] _3936;
    wire [2:0] _3937;
    wire [2:0] _3927;
    wire [2:0] _3928;
    wire [2:0] _3929;
    wire [2:0] _3930;
    wire [2:0] _3931;
    wire [2:0] _3938;
    wire [2:0] _3940;
    wire [2:0] _243;
    reg [2:0] g_bitpos_0;
    reg _3452;
    wire _245;
    wire [31:0] _247;
    wire [30:0] _3993;
    wire [31:0] _3995;
    wire _3986;
    wire _3987;
    wire [31:0] _3989;
    wire [30:0] _3983;
    wire [31:0] _3985;
    wire [31:0] _3990;
    wire [5:0] _3979;
    wire _3980;
    wire _3981;
    wire [9:0] _3974;
    wire _3976;
    wire _3977;
    wire _3973;
    wire _3978;
    wire _3982;
    wire [31:0] _3991;
    wire [31:0] _3992;
    wire [5:0] _249;
    wire [5:0] _3950;
    wire [5:0] _3951;
    wire [5:0] _3952;
    wire [5:0] _3953;
    wire [5:0] _3944;
    wire [5:0] _3945;
    wire [5:0] _3946;
    wire [5:0] _3947;
    wire [5:0] _3948;
    wire [5:0] _3954;
    wire [5:0] _3955;
    wire [5:0] _3957;
    wire [5:0] _250;
    reg [5:0] g_left_0;
    wire _1701;
    wire _1702;
    wire _3150;
    wire _3149;
    wire _3151;
    wire _3152;
    wire [31:0] _3996;
    wire [31:0] _3997;
    wire [31:0] _3998;
    wire [31:0] _252;
    wire _3964;
    wire _3965;
    wire [31:0] _3967;
    wire [30:0] _3961;
    wire [31:0] _3963;
    wire [31:0] _3968;
    wire [30:0] _3958;
    wire [31:0] _3960;
    wire [31:0] _3969;
    wire [31:0] _3970;
    wire [31:0] _3971;
    wire [31:0] _3972;
    wire [31:0] _3999;
    wire [31:0] _4000;
    wire [31:0] _4002;
    wire [31:0] _253;
    reg [31:0] g_crc_0;
    wire _3156;
    wire _3157;
    wire [7:0] _4018;
    wire [7:0] _4019;
    wire [7:0] _254;
    reg [7:0] g_lim_0;
    wire [15:0] _1664;
    wire [15:0] _256;
    wire [14:0] _3130;
    wire [15:0] _3131;
    wire [15:0] _4020;
    wire [15:0] _4021;
    wire [15:0] _4022;
    wire [15:0] _4024;
    wire [15:0] _257;
    reg [15:0] g_sr_0;
    wire [3:0] _4010;
    wire [3:0] _259;
    wire _4011;
    wire [3:0] _4012;
    wire [7:0] _4014;
    wire [5:0] _261;
    wire [7:0] _4008;
    wire [7:0] _4015;
    wire [15:0] _4016;
    wire _4017;
    wire _4045;
    wire [5:0] _263;
    wire [5:0] _4031;
    wire _4032;
    wire [9:0] _4027;
    wire _4029;
    wire _265;
    wire _4025;
    wire _267;
    wire _4026;
    wire _4030;
    wire _4033;
    wire _4035;
    wire _4036;
    wire _4037;
    wire _4038;
    wire _4039;
    wire _4041;
    wire _4043;
    wire _268;
    reg g_len_cap_0;
    wire _4046;
    wire _4048;
    wire _269;
    reg g_len_known_0;
    wire [15:0] _1665;
    wire [15:0] _4068;
    wire [15:0] _4069;
    wire _1652;
    wire [15:0] _4070;
    wire _4051;
    wire _4049;
    wire _4050;
    wire _4052;
    wire _4054;
    wire _270;
    reg g_last_0;
    wire _1485;
    wire _1482;
    wire _1486;
    wire _4056;
    wire _4057;
    wire _4058;
    wire _4060;
    wire _271;
    reg g_prev_0;
    wire _1479;
    wire _1476;
    wire _1480;
    wire _1487;
    wire _1488;
    wire _1489;
    wire [15:0] _4071;
    wire [15:0] _4062;
    wire [15:0] _4063;
    wire [15:0] _4064;
    wire [15:0] _4065;
    wire [15:0] _4066;
    wire [15:0] _4072;
    wire [15:0] _4074;
    wire [15:0] _272;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _3453;
    wire _3454;
    wire _4080;
    wire _4078;
    wire _4079;
    wire _4081;
    wire [2:0] _4085;
    wire _4076;
    wire [2:0] _4090;
    wire [2:0] _4091;
    wire [2:0] _4092;
    wire [2:0] _4110;
    wire [2:0] _4112;
    wire [2:0] _273;
    reg [2:0] g_run_0;
    wire _1473;
    wire [1:0] _275;
    wire _1468;
    wire _1469;
    wire _1474;
    wire _1696;
    wire _1703;
    wire _4126;
    wire _1686;
    wire _1687;
    wire _1695;
    wire _4127;
    wire _1691;
    wire _1689;
    wire _1692;
    wire _1693;
    wire _1694;
    wire _4119;
    wire _4116;
    wire _4113;
    wire _4114;
    wire _4117;
    wire _4118;
    wire _4120;
    wire _4128;
    wire _4130;
    wire _4132;
    wire _4134;
    wire _4136;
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
    wire _4182;
    wire _4183;
    wire [15:0] _4184;
    wire [15:0] _4186;
    wire [15:0] _4188;
    wire _4166;
    wire [14:0] _1413;
    wire [15:0] _1414;
    reg [15:0] _1417;
    wire [16:0] _4162;
    wire _4163;
    wire [16:0] _4156;
    reg [16:0] _4159;
    wire [15:0] _282;
    wire [16:0] _4150;
    wire [16:0] _4152;
    reg [16:0] _4155;
    wire [7:0] _284;
    wire [8:0] _4170;
    wire [7:0] _4172;
    wire [7:0] _4173;
    wire [7:0] _4174;
    wire [7:0] _4176;
    wire [7:0] _285;
    reg [7:0] _4144;
    wire [8:0] _4169;
    wire [8:0] _4171;
    wire _4177;
    wire _4178;
    wire _4179;
    wire _4181;
    wire _286;
    reg _4149;
    wire [16:0] _4160;
    wire [16:0] _4146;
    wire _4161;
    wire _4164;
    wire _4167;
    wire _4145;
    wire _4168;
    wire [15:0] _4190;
    wire _4140;
    wire _4138;
    wire _674;
    wire _4137;
    wire _4139;
    wire _4141;
    wire [15:0] _4191;
    wire [15:0] _4193;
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
    wire [1:0] _4205;
    wire [1:0] _4257;
    wire _1684;
    wire [1:0] _4259;
    wire _3942;
    wire [1:0] _4266;
    wire _1349;
    wire [1:0] _4272;
    wire [2:0] _2774;
    wire [2:0] _2773;
    wire [2:0] _2772;
    wire [2:0] _2771;
    reg [2:0] _2775;
    wire _2767;
    wire _2766;
    wire _2765;
    wire _2764;
    reg _2768;
    wire _4194;
    wire _4195;
    wire [2:0] _4197;
    wire [2:0] _298;
    wire _1346;
    wire _1347;
    wire [1:0] _4274;
    wire [1:0] _299;
    reg [1:0] g_mode_0;
    wire _1351;
    wire _1352;
    wire _1444;
    wire _1653;
    wire _1667;
    wire _1676;
    wire _1682;
    wire _1721;
    wire _3206;
    wire _301;
    wire _3207;
    wire _302;
    wire _3234;
    wire _3236;
    wire _4275;
    wire [5:0] _4281;
    reg [5:0] _4284;
    wire [5:0] _303;
    wire _660;
    wire [7:0] _4286;
    wire [1:0] _1935;
    wire [1:0] _1933;
    wire [1:0] _1932;
    wire [1:0] _1931;
    wire [1:0] _1930;
    reg [1:0] _1934;
    wire [1:0] _1936;
    reg [7:0] _4298;
    wire [7:0] _4299;
    wire [7:0] _304;
    reg [7:0] _653;
    wire _654;
    wire [7:0] _4310;
    wire [7:0] _4309;
    wire [7:0] _4308;
    wire [1:0] _4305;
    wire [111:0] _773;
    wire [1:0] _4303;
    wire [111:0] _767;
    wire [1:0] _4302;
    wire [1:0] _4301;
    wire [1:0] _4300;
    reg [1:0] _4304;
    wire [1:0] _4306;
    reg [7:0] _4311;
    wire [7:0] _4312;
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
    wire [2:0] _4327;
    wire _4323;
    wire _4324;
    wire _4321;
    wire _4325;
    wire [2:0] _4328;
    wire _4318;
    wire _4319;
    wire _4317;
    wire _4320;
    wire [2:0] _4330;
    wire _4314;
    wire [2:0] _4316;
    wire _4313;
    wire [2:0] _4331;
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
    wire [2:0] _4346;
    wire _4342;
    wire _4343;
    wire _4340;
    wire _4344;
    wire [2:0] _4347;
    wire _4337;
    wire _4338;
    wire _4336;
    wire _4339;
    wire [2:0] _4349;
    wire _4333;
    wire [2:0] _4335;
    wire _4332;
    wire [2:0] _4350;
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
    wire [2:0] _4365;
    wire _4361;
    wire _4362;
    wire _4359;
    wire _4363;
    wire [2:0] _4366;
    wire _4356;
    wire _4357;
    wire _4355;
    wire _4358;
    wire [2:0] _4368;
    wire _4352;
    wire [2:0] _4354;
    wire _4351;
    wire [2:0] _4369;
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
    wire [2:0] _4384;
    wire _4380;
    wire _4381;
    wire _4378;
    wire _4382;
    wire [2:0] _4385;
    wire _4375;
    wire _4376;
    wire _4374;
    wire _4377;
    wire [2:0] _4387;
    wire _4371;
    wire [2:0] _4373;
    wire _4370;
    wire [2:0] _4388;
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
    wire [2:0] _4403;
    wire _4399;
    wire _4400;
    wire _4397;
    wire _4401;
    wire [2:0] _4404;
    wire _4394;
    wire _4395;
    wire _4393;
    wire _4396;
    wire [2:0] _4406;
    wire _4390;
    wire [2:0] _4392;
    wire _4389;
    wire [2:0] _4407;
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
    wire [2:0] _4422;
    wire _4418;
    wire _4419;
    wire _4416;
    wire _4420;
    wire [2:0] _4423;
    wire _4413;
    wire _4414;
    wire _4412;
    wire _4415;
    wire [2:0] _4425;
    wire _4409;
    wire [2:0] _4411;
    wire _4408;
    wire [2:0] _4426;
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
    wire [2:0] _4441;
    wire _4437;
    wire _4438;
    wire _4435;
    wire _4439;
    wire [2:0] _4442;
    wire _4432;
    wire _4433;
    wire _4431;
    wire _4434;
    wire [2:0] _4444;
    wire _4428;
    wire [2:0] _4430;
    wire _4427;
    wire [2:0] _4445;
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
    wire [2:0] _4460;
    wire _4456;
    wire _4457;
    wire _4454;
    wire _4458;
    wire [2:0] _4461;
    wire _4451;
    wire _4452;
    wire _4450;
    wire _4453;
    wire [2:0] _4463;
    wire _4447;
    wire [2:0] _4449;
    wire _4446;
    wire [2:0] _4464;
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
    wire _4467;
    wire [127:0] _4468;
    wire _4465;
    wire [127:0] _4469;
    wire [127:0] _314;
    reg [127:0] _362;
    wire _429;
    wire _430;
    wire [127:0] _431;
    wire _4472;
    wire [127:0] _4473;
    wire _4470;
    wire [127:0] _4474;
    wire [127:0] _315;
    reg [127:0] _359;
    wire _425;
    wire _426;
    wire [127:0] _427;
    wire _4477;
    wire [127:0] _4478;
    wire _4475;
    wire [127:0] _4479;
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
    wire [15:0] _4507;
    wire _4503;
    wire _4504;
    wire _4505;
    wire [15:0] _4508;
    wire _4487;
    wire _4488;
    wire [15:0] _4510;
    wire [15:0] _4512;
    wire [15:0] _319;
    reg [15:0] _405;
    wire [15:0] _4524;
    wire _4520;
    wire _4521;
    wire [8:0] _4499;
    wire _4500;
    wire [5:0] _4497;
    wire [5:0] _4496;
    wire _4498;
    wire [8:0] _4491;
    wire [8:0] _4513;
    wire [8:0] _4514;
    wire [8:0] _4516;
    wire [8:0] _320;
    reg [8:0] _4492;
    wire [2:0] _4493;
    wire _4495;
    wire [1:0] _4489;
    reg _4501;
    wire _4522;
    wire [15:0] _4525;
    wire _4517;
    wire _4518;
    wire [15:0] _4527;
    wire [15:0] _4529;
    wire [15:0] _321;
    reg [15:0] _402;
    wire [1:0] _805;
    reg [15:0] _806;
    wire _808;
    wire _876;
    reg [7:0] _387;
    wire [7:0] f_chg_now;
    wire _4531;
    wire [7:0] _4533;
    wire _4530;
    wire [7:0] _4534;
    wire [7:0] _4536;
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
    reg [2:0] _4484;
    wire [2:0] _4486;
    wire _4537;
    wire _1859;
    wire f_in_fetch;
    wire _1860;
    wire _1861;
    wire _4538;
    wire [15:0] _4547;
    wire [15:0] _4549;
    wire [15:0] _329;
    reg [15:0] _399;
    wire [1:0] _2080;
    reg [15:0] _2081;
    wire [15:0] _2079;
    wire _2082;
    wire [63:0] _756;
    wire _2077;
    wire _2075;
    wire _2076;
    wire _2078;
    wire _2083;
    wire _2088;
    wire _2096;
    wire f_viol_now;
    wire [2:0] _4555;
    wire [2:0] _4558;
    wire _4551;
    wire [2:0] _4559;
    wire _4550;
    wire [2:0] _4562;
    wire [2:0] _4564;
    wire [2:0] _330;
    reg [2:0] _415;
    wire _4567;
    wire [127:0] _4568;
    wire _4565;
    wire [127:0] _4569;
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
    wire [1:0] _4588;
    wire _4573;
    wire [1:0] _4575;
    wire _4571;
    wire [1:0] _4589;
    wire _4570;
    wire [1:0] _4592;
    wire _333;
    wire [1:0] _4594;
    wire [1:0] _4596;
    wire [1:0] _334;
    reg [1:0] _348;
    wire _1310;
    wire _336;
    wire _2881;
    wire _2883;
    wire _4598;
    wire _4608;
    wire _337;
    reg f_sweeping;
    wire _4620;
    wire _338;
    reg f_image_valid;
    wire _340;
    wire _2032;
    wire [7:0] _4644;
    wire [7:0] _341;
    reg [7:0] f_pout;
    wire _2806;
    wire [23:0] _343;
    wire [2:0] _2802;
    reg _2813;
    wire [7:0] _2877;
    wire [7:0] _4646;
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
    assign _1745 = 8'b00000001;
    assign _1746 = _1740 + _1745;
    assign _1742 = _1740 == _1283;
    assign _1743 = ~ _1742;
    assign _1735 = ~ _1682;
    assign _1732 = _1711 == _1136;
    assign _1733 = ~ _1732;
    assign _1729 = _1351 | _674;
    assign _1726 = ~ _1684;
    assign _1727 = _1347 & _1726;
    assign _1728 = _1727 & _297;
    assign _1730 = _1728 & _1729;
    assign _1734 = _1730 & _1733;
    assign _1736 = _1734 & _1735;
    assign _1725 = _1721 & _1724;
    assign _1737 = _1725 | _1736;
    assign _1744 = _1737 & _1743;
    assign _1747 = _1744 ? _1746 : _1740;
    assign _1749 = _32 ? _1285 : _1747;
    assign _27 = _1749;
    always @(posedge _326) begin
        if (_324)
            _1740 <= _1285;
        else
            _1740 <= _27;
    end
    assign _1851 = _1845 + _1745;
    assign _1847 = _1845 == _1283;
    assign _1848 = ~ _1847;
    assign _1840 = ~ _1783;
    assign _1837 = _1812 == _1136;
    assign _1838 = ~ _1837;
    assign _1834 = _1503 | _688;
    assign _1831 = ~ _1785;
    assign _1832 = _1499 & _1831;
    assign _1833 = _1832 & _236;
    assign _1835 = _1833 & _1834;
    assign _1839 = _1835 & _1838;
    assign _1841 = _1839 & _1840;
    assign _1724 = _301 ? _1723 : _662;
    assign _1829 = _1826 & _1724;
    assign _1830 = _1828 | _1829;
    assign _1842 = _1830 | _1841;
    assign _1849 = _1842 & _1848;
    assign _1852 = _1849 ? _1851 : _1845;
    assign _1854 = _32 ? _1285 : _1852;
    assign _28 = _1854;
    always @(posedge _326) begin
        if (_324)
            _1845 <= _1285;
        else
            _1845 <= _28;
    end
    assign _1894 = _1888 + _1745;
    assign _1890 = _1888 == _1283;
    assign _1891 = ~ _1890;
    assign _1884 = _1881 & _662;
    assign _1885 = _1883 | _1884;
    assign _1892 = _1885 & _1891;
    assign _1895 = _1892 ? _1894 : _1888;
    assign _1897 = _32 ? _1285 : _1895;
    assign _29 = _1897;
    always @(posedge _326) begin
        if (_324)
            _1888 <= _1285;
        else
            _1888 <= _29;
    end
    assign _1909 = _1903 + _1745;
    assign _1905 = _1903 == _1283;
    assign _1906 = ~ _1905;
    assign _1907 = _1900 & _1906;
    assign _1910 = _1907 ? _1909 : _1903;
    assign _1912 = _32 ? _1285 : _1910;
    assign _30 = _1912;
    always @(posedge _326) begin
        if (_324)
            _1903 <= _1285;
        else
            _1903 <= _30;
    end
    assign _1925 = _1919 + _1745;
    assign _1921 = _1919 == _1283;
    assign _1922 = ~ _1921;
    assign _1923 = _1916 & _1922;
    assign _1926 = _1923 ? _1925 : _1919;
    assign _32 = host_drop_clear;
    assign _1928 = _32 ? _1285 : _1926;
    assign _33 = _1928;
    always @(posedge _326) begin
        if (_324)
            _1919 <= _1285;
        else
            _1919 <= _33;
    end
    assign _1929 = { _1919,
                     _1903,
                     _1888,
                     _1845,
                     _1740 };
    assign _1964 = 1'b1;
    assign _1942 = _1861 & _1941;
    assign _1960 = _1942 & _1959;
    assign _1965 = _1960 ? _1964 : _1963;
    assign _1967 = _50 ? _1128 : _1965;
    assign _35 = _1967;
    always @(posedge _326) begin
        if (_324)
            _1963 <= _1128;
        else
            _1963 <= _35;
    end
    assign _1973 = { _1971,
                     _1972 };
    assign _2023 = _2019 ? _2011 : _2022;
    assign _2025 = _50 ? _1136 : _2023;
    assign _40 = _2025;
    always @(posedge _326) begin
        if (_324)
            _2022 <= _1136;
        else
            _2022 <= _40;
    end
    assign _2018 = ~ _2017;
    assign _2008 = _1975 ? _1490 : _1463;
    assign _2004 = 3'b011;
    assign _2005 = _1988 ? _2004 : _1333;
    assign _2009 = _1983 ? _2008 : _2005;
    assign _2001 = 3'b101;
    assign _2000 = 3'b110;
    assign _2002 = _1995 ? _2001 : _2000;
    assign _2010 = _1992 ? _2009 : _2002;
    assign _1996 = _162 & _301;
    assign _1993 = _124 | _48;
    assign _1994 = _1993 | _46;
    assign _1995 = f_sweeping & _1994;
    assign _1997 = _1995 | _1996;
    assign _1989 = ~ f_image_valid;
    assign _1990 = _340 & _1989;
    assign _1971 = _1525 | _1503;
    assign _1986 = _43[1:1];
    assign _1987 = _1986 & _1971;
    assign _1972 = _1373 | _1351;
    assign _43 = host_lane_we;
    assign _1984 = _43[0:0];
    assign _1985 = _1984 & _1972;
    assign _1988 = _1985 | _1987;
    assign _1991 = _1988 | _1990;
    assign _44 = _1256;
    always @(posedge _326) begin
        if (_324)
            _1269 <= _1128;
        else
            _1269 <= _44;
    end
    assign _1980 = _1256 | _1269;
    assign _1979 = _48 & _1310;
    assign _1981 = _1979 & _1980;
    assign _1977 = ~ _1310;
    assign _46 = host_cov_re;
    assign _48 = host_cov_we;
    assign _1976 = _48 | _46;
    assign _1978 = _1976 & _1977;
    assign _1982 = _1978 | _1981;
    assign _1974 = ~ _1310;
    assign _1975 = _124 & _1974;
    assign _1983 = _1975 | _1982;
    assign _1992 = _1983 | _1991;
    assign _1998 = _1992 | _1997;
    assign _2011 = _1998 ? _2010 : _1136;
    assign _2013 = _2011 == _1136;
    assign _2014 = ~ _2013;
    assign _2019 = _2014 & _2018;
    assign _2027 = _2019 ? _1964 : _2017;
    assign _50 = host_err_clear;
    assign _2029 = _50 ? _1128 : _2027;
    assign _51 = _2029;
    always @(posedge _326) begin
        if (_324)
            _2017 <= _1128;
        else
            _2017 <= _51;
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
    assign _1914 = _1261 == _1264;
    assign _1915 = ~ _1914;
    assign _2030 = ~ _1256;
    assign _2031 = _1253 & _2030;
    assign _54 = _2031;
    always @(posedge _326) begin
        if (_324)
            _1256 <= _1128;
        else
            _1256 <= _54;
    end
    assign _56 = host_cover_en;
    assign _1253 = _1252 & _56;
    assign _1913 = _1253 & _1256;
    assign _1916 = _1913 & _1915;
    assign _2037 = _1916 ? _1964 : _2035;
    assign _2039 = _2032 ? _1128 : _2037;
    assign _57 = _2039;
    always @(posedge _326) begin
        if (_324)
            _2035 <= _1128;
        else
            _2035 <= _57;
    end
    assign _1900 = _91 & _1899;
    assign _2044 = _1900 ? _1964 : _2042;
    assign _2046 = _2032 ? _1128 : _2044;
    assign _59 = _2046;
    always @(posedge _326) begin
        if (_324)
            _2042 <= _1128;
        else
            _2042 <= _59;
    end
    assign _2050 = _302 & _1723;
    assign _1882 = ~ _1881;
    assign _1875 = _1857 & f_eng_push;
    assign _1883 = _1875 & _1882;
    assign _1827 = ~ _1826;
    assign _1823 = _1752 & _1822;
    assign _1828 = _1823 & _1827;
    assign _2047 = _1828 | _1883;
    assign _61 = _2047;
    assign _2048 = f_rx_push & _662;
    assign _2049 = _2048 | _61;
    assign _2051 = _2049 | _2050;
    assign _2056 = _2051 ? _1964 : _2054;
    assign _2058 = _2032 ? _1128 : _2056;
    assign _62 = _2058;
    always @(posedge _326) begin
        if (_324)
            _2054 <= _1128;
        else
            _2054 <= _62;
    end
    assign _2062 = _756[61:61];
    assign _2063 = _1860 & _2062;
    assign _2068 = _2063 ? _1964 : _2066;
    assign _66 = host_irq_ack;
    assign _2070 = _66 ? _1128 : _2068;
    assign _2072 = _2032 ? _1128 : _2070;
    assign _67 = _2072;
    always @(posedge _326) begin
        if (_324)
            _2066 <= _1128;
        else
            _2066 <= _67;
    end
    assign _2101 = f_policy == _2100;
    assign _2103 = _2101 ? _1964 : _2061;
    assign _2099 = f_policy == _2724;
    assign _2105 = _2099 ? _1964 : _2103;
    assign _2106 = f_viol_now ? _2105 : _2061;
    assign _2107 = _1252 ? _2061 : _2106;
    assign _2074 = _348 == _1277;
    assign _2108 = _2074 ? _2107 : _2061;
    assign _2110 = _2032 ? _1128 : _2108;
    assign _68 = _2110;
    always @(posedge _326) begin
        if (_324)
            _2061 <= _1128;
        else
            _2061 <= _68;
    end
    assign _2125 = ~ _2124;
    assign _70 = host_tx_wm;
    assign _2118 = { gnd,
                     _70 };
    assign _2119 = _2118 < _303;
    assign _2120 = ~ _2119;
    assign _72 = host_tx_wm_en;
    assign _2121 = _72 & _2120;
    assign _2113 = 5'b00001;
    assign _2111 = 5'b00000;
    assign _74 = host_rx_wm;
    assign _2112 = _74 == _2111;
    assign _2114 = _2112 ? _2113 : _74;
    assign _2115 = { gnd,
                     _2114 };
    assign _2116 = _160 < _2115;
    assign _2117 = ~ _2116;
    assign _2122 = _2117 | _2121;
    assign _2126 = _2122 | _2125;
    assign _2127 = _2126 | _2061;
    assign _2128 = _2127 | _2066;
    assign _77 = ram_cov_rdata;
    assign _2131 = 32'b00000000000000000000000000000000;
    assign _2129 = ~ f_sweeping;
    assign _2130 = _1310 & _2129;
    assign _2132 = _2130 ? _77 : _2131;
    assign _2505 = 3'b111;
    assign _2506 = _2137 == _2505;
    assign _2507 = _2134 & _2506;
    assign _2504 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _326) begin
        if (_324)
            _2508 <= _2504;
        else
            if (_2507)
                _2508 <= _90;
    end
    assign _2500 = _2137 == _2000;
    assign _2501 = _2134 & _2500;
    always @(posedge _326) begin
        if (_324)
            _2502 <= _2504;
        else
            if (_2501)
                _2502 <= _90;
    end
    assign _2494 = _2137 == _2001;
    assign _2495 = _2134 & _2494;
    always @(posedge _326) begin
        if (_324)
            _2496 <= _2504;
        else
            if (_2495)
                _2496 <= _90;
    end
    assign _2488 = _2137 == _1333;
    assign _2489 = _2134 & _2488;
    always @(posedge _326) begin
        if (_324)
            _2490 <= _2504;
        else
            if (_2489)
                _2490 <= _90;
    end
    assign _2482 = _2137 == _2004;
    assign _2483 = _2134 & _2482;
    always @(posedge _326) begin
        if (_324)
            _2484 <= _2504;
        else
            if (_2483)
                _2484 <= _90;
    end
    assign _2476 = _2137 == _1463;
    assign _2477 = _2134 & _2476;
    always @(posedge _326) begin
        if (_324)
            _2478 <= _2504;
        else
            if (_2477)
                _2478 <= _90;
    end
    assign _2470 = _2137 == _1490;
    assign _2471 = _2134 & _2470;
    always @(posedge _326) begin
        if (_324)
            _2472 <= _2504;
        else
            if (_2471)
                _2472 <= _90;
    end
    assign _2139 = _2137 + _1490;
    assign _2140 = _2134 ? _2139 : _2137;
    assign _80 = _2140;
    always @(posedge _326) begin
        if (_324)
            _2137 <= _1136;
        else
            _2137 <= _80;
    end
    assign _2464 = _2137 == _1136;
    assign _2465 = _2134 & _2464;
    assign _2431 = _2322 - _2427;
    assign _2148 = 29'b11111111111111111111111111111;
    assign _2147 = 29'b00000000000000000000000000000;
    assign _2150 = 29'b00000000000000000000000000001;
    assign _2151 = ts_hi_m1 + _2150;
    assign _2144 = ts_reg[2:0];
    assign _2146 = _2144 == _2505;
    assign _2152 = _2146 ? _2151 : ts_hi_m1;
    assign _81 = _2152;
    always @(posedge _326) begin
        if (_324)
            ts_hi_m1 <= _2148;
        else
            ts_hi_m1 <= _81;
    end
    assign _2429 = ts_reg[31:3];
    assign _2170 = _2157 + _1490;
    assign _2166 = _2157 == _2505;
    assign _2167 = ~ _2166;
    assign _2164 = _749[0:0];
    assign _2168 = _2164 & _2167;
    assign _2171 = _2168 ? _2170 : _2157;
    assign _2161 = _749[0:0];
    assign _2162 = ~ _2161;
    assign _2159 = _384[0:0];
    assign _2158 = f_chg_now[0:0];
    assign _2160 = _2158 & _2159;
    assign _2163 = _2160 & _2162;
    assign _2173 = _2163 ? _1490 : _2171;
    assign _2154 = _348 == _1276;
    assign _2174 = _2154 ? _2173 : _2157;
    assign _82 = _2174;
    always @(posedge _326) begin
        if (_324)
            _2157 <= _1136;
        else
            _2157 <= _82;
    end
    assign _2420 = _749[0:0];
    assign _2422 = _2420 ? _2157 : _1136;
    assign _2191 = _2178 + _1490;
    assign _2187 = _2178 == _2505;
    assign _2188 = ~ _2187;
    assign _2185 = _749[1:1];
    assign _2189 = _2185 & _2188;
    assign _2192 = _2189 ? _2191 : _2178;
    assign _2182 = _749[1:1];
    assign _2183 = ~ _2182;
    assign _2180 = _384[1:1];
    assign _2179 = f_chg_now[1:1];
    assign _2181 = _2179 & _2180;
    assign _2184 = _2181 & _2183;
    assign _2194 = _2184 ? _1490 : _2192;
    assign _2175 = _348 == _1276;
    assign _2195 = _2175 ? _2194 : _2178;
    assign _83 = _2195;
    always @(posedge _326) begin
        if (_324)
            _2178 <= _1136;
        else
            _2178 <= _83;
    end
    assign _2417 = _749[1:1];
    assign _2419 = _2417 ? _2178 : _1136;
    assign _2423 = _2379 ? _2422 : _2419;
    assign _2212 = _2199 + _1490;
    assign _2208 = _2199 == _2505;
    assign _2209 = ~ _2208;
    assign _2206 = _749[2:2];
    assign _2210 = _2206 & _2209;
    assign _2213 = _2210 ? _2212 : _2199;
    assign _2203 = _749[2:2];
    assign _2204 = ~ _2203;
    assign _2201 = _384[2:2];
    assign _2200 = f_chg_now[2:2];
    assign _2202 = _2200 & _2201;
    assign _2205 = _2202 & _2204;
    assign _2215 = _2205 ? _1490 : _2213;
    assign _2196 = _348 == _1276;
    assign _2216 = _2196 ? _2215 : _2199;
    assign _84 = _2216;
    always @(posedge _326) begin
        if (_324)
            _2199 <= _1136;
        else
            _2199 <= _84;
    end
    assign _2413 = _749[2:2];
    assign _2415 = _2413 ? _2199 : _1136;
    assign _2233 = _2220 + _1490;
    assign _2229 = _2220 == _2505;
    assign _2230 = ~ _2229;
    assign _2227 = _749[3:3];
    assign _2231 = _2227 & _2230;
    assign _2234 = _2231 ? _2233 : _2220;
    assign _2224 = _749[3:3];
    assign _2225 = ~ _2224;
    assign _2222 = _384[3:3];
    assign _2221 = f_chg_now[3:3];
    assign _2223 = _2221 & _2222;
    assign _2226 = _2223 & _2225;
    assign _2236 = _2226 ? _1490 : _2234;
    assign _2217 = _348 == _1276;
    assign _2237 = _2217 ? _2236 : _2220;
    assign _85 = _2237;
    always @(posedge _326) begin
        if (_324)
            _2220 <= _1136;
        else
            _2220 <= _85;
    end
    assign _2410 = _749[3:3];
    assign _2412 = _2410 ? _2220 : _1136;
    assign _2416 = _2382 ? _2415 : _2412;
    assign _2424 = _2381 ? _2423 : _2416;
    assign _2254 = _2241 + _1490;
    assign _2250 = _2241 == _2505;
    assign _2251 = ~ _2250;
    assign _2248 = _749[4:4];
    assign _2252 = _2248 & _2251;
    assign _2255 = _2252 ? _2254 : _2241;
    assign _2245 = _749[4:4];
    assign _2246 = ~ _2245;
    assign _2243 = _384[4:4];
    assign _2242 = f_chg_now[4:4];
    assign _2244 = _2242 & _2243;
    assign _2247 = _2244 & _2246;
    assign _2257 = _2247 ? _1490 : _2255;
    assign _2238 = _348 == _1276;
    assign _2258 = _2238 ? _2257 : _2241;
    assign _86 = _2258;
    always @(posedge _326) begin
        if (_324)
            _2241 <= _1136;
        else
            _2241 <= _86;
    end
    assign _2405 = _749[4:4];
    assign _2407 = _2405 ? _2241 : _1136;
    assign _2275 = _2262 + _1490;
    assign _2271 = _2262 == _2505;
    assign _2272 = ~ _2271;
    assign _2269 = _749[5:5];
    assign _2273 = _2269 & _2272;
    assign _2276 = _2273 ? _2275 : _2262;
    assign _2266 = _749[5:5];
    assign _2267 = ~ _2266;
    assign _2264 = _384[5:5];
    assign _2263 = f_chg_now[5:5];
    assign _2265 = _2263 & _2264;
    assign _2268 = _2265 & _2267;
    assign _2278 = _2268 ? _1490 : _2276;
    assign _2259 = _348 == _1276;
    assign _2279 = _2259 ? _2278 : _2262;
    assign _87 = _2279;
    always @(posedge _326) begin
        if (_324)
            _2262 <= _1136;
        else
            _2262 <= _87;
    end
    assign _2402 = _749[5:5];
    assign _2404 = _2402 ? _2262 : _1136;
    assign _2408 = _2386 ? _2407 : _2404;
    assign _2296 = _2283 + _1490;
    assign _2292 = _2283 == _2505;
    assign _2293 = ~ _2292;
    assign _2290 = _749[6:6];
    assign _2294 = _2290 & _2293;
    assign _2297 = _2294 ? _2296 : _2283;
    assign _2287 = _749[6:6];
    assign _2288 = ~ _2287;
    assign _2285 = _384[6:6];
    assign _2284 = f_chg_now[6:6];
    assign _2286 = _2284 & _2285;
    assign _2289 = _2286 & _2288;
    assign _2299 = _2289 ? _1490 : _2297;
    assign _2280 = _348 == _1276;
    assign _2300 = _2280 ? _2299 : _2283;
    assign _88 = _2300;
    always @(posedge _326) begin
        if (_324)
            _2283 <= _1136;
        else
            _2283 <= _88;
    end
    assign _2398 = _749[6:6];
    assign _2400 = _2398 ? _2283 : _1136;
    assign _2317 = _2304 + _1490;
    assign _2313 = _2304 == _2505;
    assign _2314 = ~ _2313;
    assign _2311 = _749[7:7];
    assign _2315 = _2311 & _2314;
    assign _2318 = _2315 ? _2317 : _2304;
    assign _2308 = _749[7:7];
    assign _2309 = ~ _2308;
    assign _2306 = _384[7:7];
    assign _2305 = f_chg_now[7:7];
    assign _2307 = _2305 & _2306;
    assign _2310 = _2307 & _2309;
    assign _2320 = _2310 ? _1490 : _2318;
    assign _2301 = _348 == _1276;
    assign _2321 = _2301 ? _2320 : _2304;
    assign _89 = _2321;
    always @(posedge _326) begin
        if (_324)
            _2304 <= _1136;
        else
            _2304 <= _89;
    end
    assign _2395 = _749[7:7];
    assign _2397 = _2395 ? _2304 : _1136;
    assign _2401 = _2389 ? _2400 : _2397;
    assign _2409 = _2388 ? _2408 : _2401;
    assign _2425 = _2385 ? _2424 : _2409;
    assign _2390 = _779[7:7];
    assign _2389 = _779[6:6];
    assign _2391 = _2389 | _2390;
    assign _2387 = _779[5:5];
    assign _2386 = _779[4:4];
    assign _2388 = _2386 | _2387;
    assign _2392 = _2388 | _2391;
    assign _2383 = _779[3:3];
    assign _2382 = _779[2:2];
    assign _2384 = _2382 | _2383;
    assign _2380 = _779[1:1];
    assign _2379 = _779[0:0];
    assign _2381 = _2379 | _2380;
    assign _2385 = _2381 | _2384;
    assign _2393 = _2385 | _2392;
    assign _2426 = _2393 ? _2425 : _1136;
    assign _2368 = f_watch[0:0];
    assign _2367 = _384[0:0];
    assign _2369 = _2367 & _2368;
    assign _2371 = _2369 ? _604 : _1136;
    assign _2363 = f_watch[1:1];
    assign _2362 = _384[1:1];
    assign _2364 = _2362 & _2363;
    assign _2366 = _2364 ? _583 : _1136;
    assign _2372 = _2366 < _2371;
    assign _2373 = _2372 ? _2371 : _2366;
    assign _2356 = f_watch[2:2];
    assign _2355 = _384[2:2];
    assign _2357 = _2355 & _2356;
    assign _2359 = _2357 ? _560 : _1136;
    assign _2351 = f_watch[3:3];
    assign _2350 = _384[3:3];
    assign _2352 = _2350 & _2351;
    assign _2354 = _2352 ? _539 : _1136;
    assign _2360 = _2354 < _2359;
    assign _2361 = _2360 ? _2359 : _2354;
    assign _2374 = _2361 < _2373;
    assign _2375 = _2374 ? _2373 : _2361;
    assign _2342 = f_watch[4:4];
    assign _2341 = _384[4:4];
    assign _2343 = _2341 & _2342;
    assign _2345 = _2343 ? _514 : _1136;
    assign _2337 = f_watch[5:5];
    assign _2336 = _384[5:5];
    assign _2338 = _2336 & _2337;
    assign _2340 = _2338 ? _493 : _1136;
    assign _2346 = _2340 < _2345;
    assign _2347 = _2346 ? _2345 : _2340;
    assign _2330 = f_watch[6:6];
    assign _2329 = _384[6:6];
    assign _2331 = _2329 & _2330;
    assign _2333 = _2331 ? _470 : _1136;
    assign _2325 = f_watch[7:7];
    assign _2324 = _384[7:7];
    assign _2326 = _2324 & _2325;
    assign _2328 = _2326 ? _449 : _1136;
    assign _2334 = _2328 < _2333;
    assign _2335 = _2334 ? _2333 : _2328;
    assign _2348 = _2335 < _2347;
    assign _2349 = _2348 ? _2347 : _2335;
    assign _2376 = _2349 < _2375;
    assign _2377 = _2376 ? _2375 : _2349;
    assign _2378 = f_unexp_now ? _2377 : _1136;
    assign _2427 = f_amb_now ? _2426 : _2378;
    assign _2322 = ts_reg[2:0];
    assign _2428 = _2322 < _2427;
    assign _2430 = _2428 ? ts_hi_m1 : _2429;
    assign _2432 = { _2430,
                     _2431 };
    assign _2436 = { _2432,
                     _1260,
                     _2435,
                     _371 };
    always @(posedge _326) begin
        if (_324)
            _2439 <= _2504;
        else
            _2439 <= _2436;
    end
    assign _90 = _2439;
    always @(posedge _326) begin
        if (_324)
            _2466 <= _2504;
        else
            if (_2465)
                _2466 <= _90;
    end
    assign _2459 = _2457 + _1490;
    assign _2123 = 4'b0000;
    assign _2448 = 4'b0001;
    assign _2449 = _92 + _2448;
    assign _2447 = _92 - _2448;
    assign _2450 = _2134 ? _2449 : _2447;
    assign _1898 = 4'b1000;
    assign _1899 = _92 == _1898;
    assign _2133 = ~ _1899;
    always @(posedge _326) begin
        if (_324)
            _2442 <= _1128;
        else
            _2442 <= f_viol_now;
    end
    assign _91 = _2442;
    assign _2134 = _91 & _2133;
    assign _2445 = _2134 ^ _2444;
    assign _2451 = _2445 ? _2450 : _92;
    always @(posedge _326) begin
        if (_324)
            _2454 <= _2123;
        else
            _2454 <= _2451;
    end
    assign _92 = _2454;
    assign _2124 = _92 == _2123;
    assign _2443 = ~ _2124;
    assign _94 = host_vlog_pop;
    assign _2444 = _94 & _2443;
    assign _2460 = _2444 ? _2459 : _2457;
    assign _95 = _2460;
    always @(posedge _326) begin
        if (_324)
            _2457 <= _1136;
        else
            _2457 <= _95;
    end
    always @* begin
        case (_2457)
        0:
            _2509 <= _2466;
        1:
            _2509 <= _2472;
        2:
            _2509 <= _2478;
        3:
            _2509 <= _2484;
        4:
            _2509 <= _2490;
        5:
            _2509 <= _2496;
        6:
            _2509 <= _2502;
        default:
            _2509 <= _2508;
        endcase
    end
    assign _2716 = 5'b11111;
    assign _2717 = _2516 == _2716;
    assign _2718 = _2513 & _2717;
    always @(posedge _326) begin
        if (_324)
            _2719 <= _1285;
        else
            if (_2718)
                _2719 <= _172;
    end
    assign _2710 = 5'b11110;
    assign _2711 = _2516 == _2710;
    assign _2712 = _2513 & _2711;
    always @(posedge _326) begin
        if (_324)
            _2713 <= _1285;
        else
            if (_2712)
                _2713 <= _172;
    end
    assign _2704 = 5'b11101;
    assign _2705 = _2516 == _2704;
    assign _2706 = _2513 & _2705;
    always @(posedge _326) begin
        if (_324)
            _2707 <= _1285;
        else
            if (_2706)
                _2707 <= _172;
    end
    assign _2698 = 5'b11100;
    assign _2699 = _2516 == _2698;
    assign _2700 = _2513 & _2699;
    always @(posedge _326) begin
        if (_324)
            _2701 <= _1285;
        else
            if (_2700)
                _2701 <= _172;
    end
    assign _2692 = 5'b11011;
    assign _2693 = _2516 == _2692;
    assign _2694 = _2513 & _2693;
    always @(posedge _326) begin
        if (_324)
            _2695 <= _1285;
        else
            if (_2694)
                _2695 <= _172;
    end
    assign _2686 = 5'b11010;
    assign _2687 = _2516 == _2686;
    assign _2688 = _2513 & _2687;
    always @(posedge _326) begin
        if (_324)
            _2689 <= _1285;
        else
            if (_2688)
                _2689 <= _172;
    end
    assign _2680 = 5'b11001;
    assign _2681 = _2516 == _2680;
    assign _2682 = _2513 & _2681;
    always @(posedge _326) begin
        if (_324)
            _2683 <= _1285;
        else
            if (_2682)
                _2683 <= _172;
    end
    assign _2674 = 5'b11000;
    assign _2675 = _2516 == _2674;
    assign _2676 = _2513 & _2675;
    always @(posedge _326) begin
        if (_324)
            _2677 <= _1285;
        else
            if (_2676)
                _2677 <= _172;
    end
    assign _2668 = 5'b10111;
    assign _2669 = _2516 == _2668;
    assign _2670 = _2513 & _2669;
    always @(posedge _326) begin
        if (_324)
            _2671 <= _1285;
        else
            if (_2670)
                _2671 <= _172;
    end
    assign _2662 = 5'b10110;
    assign _2663 = _2516 == _2662;
    assign _2664 = _2513 & _2663;
    always @(posedge _326) begin
        if (_324)
            _2665 <= _1285;
        else
            if (_2664)
                _2665 <= _172;
    end
    assign _2656 = 5'b10101;
    assign _2657 = _2516 == _2656;
    assign _2658 = _2513 & _2657;
    always @(posedge _326) begin
        if (_324)
            _2659 <= _1285;
        else
            if (_2658)
                _2659 <= _172;
    end
    assign _2650 = 5'b10100;
    assign _2651 = _2516 == _2650;
    assign _2652 = _2513 & _2651;
    always @(posedge _326) begin
        if (_324)
            _2653 <= _1285;
        else
            if (_2652)
                _2653 <= _172;
    end
    assign _2644 = 5'b10011;
    assign _2645 = _2516 == _2644;
    assign _2646 = _2513 & _2645;
    always @(posedge _326) begin
        if (_324)
            _2647 <= _1285;
        else
            if (_2646)
                _2647 <= _172;
    end
    assign _2638 = 5'b10010;
    assign _2639 = _2516 == _2638;
    assign _2640 = _2513 & _2639;
    always @(posedge _326) begin
        if (_324)
            _2641 <= _1285;
        else
            if (_2640)
                _2641 <= _172;
    end
    assign _2632 = 5'b10001;
    assign _2633 = _2516 == _2632;
    assign _2634 = _2513 & _2633;
    always @(posedge _326) begin
        if (_324)
            _2635 <= _1285;
        else
            if (_2634)
                _2635 <= _172;
    end
    assign _2626 = 5'b10000;
    assign _2627 = _2516 == _2626;
    assign _2628 = _2513 & _2627;
    always @(posedge _326) begin
        if (_324)
            _2629 <= _1285;
        else
            if (_2628)
                _2629 <= _172;
    end
    assign _2620 = 5'b01111;
    assign _2621 = _2516 == _2620;
    assign _2622 = _2513 & _2621;
    always @(posedge _326) begin
        if (_324)
            _2623 <= _1285;
        else
            if (_2622)
                _2623 <= _172;
    end
    assign _2614 = 5'b01110;
    assign _2615 = _2516 == _2614;
    assign _2616 = _2513 & _2615;
    always @(posedge _326) begin
        if (_324)
            _2617 <= _1285;
        else
            if (_2616)
                _2617 <= _172;
    end
    assign _2608 = 5'b01101;
    assign _2609 = _2516 == _2608;
    assign _2610 = _2513 & _2609;
    always @(posedge _326) begin
        if (_324)
            _2611 <= _1285;
        else
            if (_2610)
                _2611 <= _172;
    end
    assign _2602 = 5'b01100;
    assign _2603 = _2516 == _2602;
    assign _2604 = _2513 & _2603;
    always @(posedge _326) begin
        if (_324)
            _2605 <= _1285;
        else
            if (_2604)
                _2605 <= _172;
    end
    assign _2596 = 5'b01011;
    assign _2597 = _2516 == _2596;
    assign _2598 = _2513 & _2597;
    always @(posedge _326) begin
        if (_324)
            _2599 <= _1285;
        else
            if (_2598)
                _2599 <= _172;
    end
    assign _2590 = 5'b01010;
    assign _2591 = _2516 == _2590;
    assign _2592 = _2513 & _2591;
    always @(posedge _326) begin
        if (_324)
            _2593 <= _1285;
        else
            if (_2592)
                _2593 <= _172;
    end
    assign _2584 = 5'b01001;
    assign _2585 = _2516 == _2584;
    assign _2586 = _2513 & _2585;
    always @(posedge _326) begin
        if (_324)
            _2587 <= _1285;
        else
            if (_2586)
                _2587 <= _172;
    end
    assign _2578 = 5'b01000;
    assign _2579 = _2516 == _2578;
    assign _2580 = _2513 & _2579;
    always @(posedge _326) begin
        if (_324)
            _2581 <= _1285;
        else
            if (_2580)
                _2581 <= _172;
    end
    assign _2572 = 5'b00111;
    assign _2573 = _2516 == _2572;
    assign _2574 = _2513 & _2573;
    always @(posedge _326) begin
        if (_324)
            _2575 <= _1285;
        else
            if (_2574)
                _2575 <= _172;
    end
    assign _2566 = 5'b00110;
    assign _2567 = _2516 == _2566;
    assign _2568 = _2513 & _2567;
    always @(posedge _326) begin
        if (_324)
            _2569 <= _1285;
        else
            if (_2568)
                _2569 <= _172;
    end
    assign _2560 = 5'b00101;
    assign _2561 = _2516 == _2560;
    assign _2562 = _2513 & _2561;
    always @(posedge _326) begin
        if (_324)
            _2563 <= _1285;
        else
            if (_2562)
                _2563 <= _172;
    end
    assign _2554 = 5'b00100;
    assign _2555 = _2516 == _2554;
    assign _2556 = _2513 & _2555;
    always @(posedge _326) begin
        if (_324)
            _2557 <= _1285;
        else
            if (_2556)
                _2557 <= _172;
    end
    assign _2548 = 5'b00011;
    assign _2549 = _2516 == _2548;
    assign _2550 = _2513 & _2549;
    always @(posedge _326) begin
        if (_324)
            _2551 <= _1285;
        else
            if (_2550)
                _2551 <= _172;
    end
    assign _2542 = 5'b00010;
    assign _2543 = _2516 == _2542;
    assign _2544 = _2513 & _2543;
    always @(posedge _326) begin
        if (_324)
            _2545 <= _1285;
        else
            if (_2544)
                _2545 <= _172;
    end
    assign _2537 = _2516 == _2113;
    assign _2538 = _2513 & _2537;
    always @(posedge _326) begin
        if (_324)
            _2539 <= _1285;
        else
            if (_2538)
                _2539 <= _172;
    end
    assign _2518 = _2516 + _2113;
    assign _2519 = _2513 ? _2518 : _2516;
    assign _98 = _2519;
    always @(posedge _326) begin
        if (_324)
            _2516 <= _2111;
        else
            _2516 <= _98;
    end
    assign _2531 = _2516 == _2111;
    assign _2532 = _2513 & _2531;
    always @(posedge _326) begin
        if (_324)
            _2533 <= _1285;
        else
            if (_2532)
                _2533 <= _172;
    end
    assign _2526 = _2524 + _2113;
    assign _2527 = _2521 ? _2526 : _2524;
    assign _99 = _2527;
    always @(posedge _326) begin
        if (_324)
            _2524 <= _2111;
        else
            _2524 <= _99;
    end
    always @* begin
        case (_2524)
        0:
            _2720 <= _2533;
        1:
            _2720 <= _2539;
        2:
            _2720 <= _2545;
        3:
            _2720 <= _2551;
        4:
            _2720 <= _2557;
        5:
            _2720 <= _2563;
        6:
            _2720 <= _2569;
        7:
            _2720 <= _2575;
        8:
            _2720 <= _2581;
        9:
            _2720 <= _2587;
        10:
            _2720 <= _2593;
        11:
            _2720 <= _2599;
        12:
            _2720 <= _2605;
        13:
            _2720 <= _2611;
        14:
            _2720 <= _2617;
        15:
            _2720 <= _2623;
        16:
            _2720 <= _2629;
        17:
            _2720 <= _2635;
        18:
            _2720 <= _2641;
        19:
            _2720 <= _2647;
        20:
            _2720 <= _2653;
        21:
            _2720 <= _2659;
        22:
            _2720 <= _2665;
        23:
            _2720 <= _2671;
        24:
            _2720 <= _2677;
        25:
            _2720 <= _2683;
        26:
            _2720 <= _2689;
        27:
            _2720 <= _2695;
        28:
            _2720 <= _2701;
        29:
            _2720 <= _2707;
        30:
            _2720 <= _2713;
        default:
            _2720 <= _2719;
        endcase
    end
    assign _2721 = 32'b00000000000000000000000000000001;
    assign _2722 = ts_reg + _2721;
    assign _103 = _2722;
    always @(posedge _326) begin
        if (_324)
            ts_reg <= _2131;
        else
            ts_reg <= _103;
    end
    assign _2724 = 2'b00;
    assign _2433 = { _2088,
                     f_unexp_now };
    assign _2435 = f_amb_now ? _2724 : _2433;
    always @(posedge _326) begin
        if (_324)
            _2725 <= _2724;
        else
            _2725 <= _2435;
    end
    always @(posedge _326) begin
        if (_324)
            _2728 <= _1128;
        else
            _2728 <= f_viol_now;
    end
    always @(posedge _326) begin
        if (_324)
            _2731 <= _2724;
        else
            _2731 <= f_winner;
    end
    always @(posedge _326) begin
        if (_324)
            _2734 <= _1128;
        else
            _2734 <= _1252;
    end
    assign _2735 = _756[60:60];
    assign _2736 = f_in_eval & _2735;
    assign _2737 = ~ _1310;
    assign _2878 = _116 & _2877;
    assign _2879 = ~ _2878;
    assign _2759 = _756[23:16];
    assign _2757 = _773[86:79];
    assign _2756 = _767[86:79];
    assign _2755 = _761[86:79];
    assign _2754 = _364[86:79];
    always @* begin
        case (f_winner)
        0:
            _2758 <= _2754;
        1:
            _2758 <= _2755;
        2:
            _2758 <= _2756;
        default:
            _2758 <= _2757;
        endcase
    end
    assign _2760 = _1860 ? _2759 : _2758;
    assign _2761 = _2760 & _2751;
    assign _2752 = ~ _2751;
    assign _2753 = f_poe & _2752;
    assign _2762 = _2753 | _2761;
    assign _2796 = _2762 | _2795;
    assign _2797 = _2741 ? _2796 : f_poe;
    assign _2799 = _333 ? _1285 : _2797;
    assign _2801 = _2032 ? _1285 : _2799;
    assign _113 = _2801;
    always @(posedge _326) begin
        if (_324)
            f_poe <= _1285;
        else
            f_poe <= _113;
    end
    assign _2880 = f_poe & _2879;
    assign _116 = host_open_drain;
    assign _4645 = ~ _116;
    assign _2875 = f_lane1_out & _2869;
    assign _2874 = ~ f_lane1_out;
    assign _2872 = ~ f_lane0_out;
    assign _2873 = _2872 & _2869;
    assign _2871 = f_lane0_out & _2869;
    assign _2870 = ~ f_lane0_out;
    assign _2869 = f_pout[0:0];
    assign _2868 = _343[2:0];
    always @* begin
        case (_2868)
        0:
            _2876 <= _2869;
        1:
            _2876 <= f_lane0_out;
        2:
            _2876 <= _2870;
        3:
            _2876 <= _2871;
        4:
            _2876 <= _2873;
        5:
            _2876 <= f_lane1_out;
        6:
            _2876 <= _2874;
        default:
            _2876 <= _2875;
        endcase
    end
    assign _2866 = f_lane1_out & _2860;
    assign _2865 = ~ f_lane1_out;
    assign _2863 = ~ f_lane0_out;
    assign _2864 = _2863 & _2860;
    assign _2862 = f_lane0_out & _2860;
    assign _2861 = ~ f_lane0_out;
    assign _2860 = f_pout[1:1];
    assign _2859 = _343[5:3];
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
    assign _2851 = f_pout[2:2];
    assign _2850 = _343[8:6];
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
    assign _2842 = f_pout[3:3];
    assign _2841 = _343[11:9];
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
    assign _2833 = f_pout[4:4];
    assign _2832 = _343[14:12];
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
    assign _2824 = f_pout[5:5];
    assign _2823 = _343[17:15];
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
    assign _2815 = f_pout[6:6];
    assign _2814 = _343[20:18];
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
    assign _4637 = { _4635,
                     _4634 };
    assign _4634 = _653[0:0];
    assign _4635 = { _4634,
                     _4634 };
    assign _4636 = { _4635,
                     _4635 };
    assign _4638 = { _4636,
                     _4637 };
    assign _4639 = { _4638,
                     _4634 };
    assign _4640 = _4639 & _2795;
    assign _2793 = _2789 & _2787;
    assign _2792 = _2789 & _2785;
    assign _2791 = _2789 & _2782;
    assign _2789 = ~ _2776;
    assign _2790 = _2789 & _2779;
    assign _2787 = _2784 & _2781;
    assign _2788 = _2776 & _2787;
    assign _2784 = ~ _2777;
    assign _2785 = _2784 & _2778;
    assign _2786 = _2776 & _2785;
    assign _2781 = ~ _2778;
    assign _2782 = _2777 & _2781;
    assign _2783 = _2776 & _2782;
    assign _2778 = _2775[0:0];
    assign _2777 = _2775[1:1];
    assign _2779 = _2777 & _2778;
    assign _2776 = _2775[2:2];
    assign _2780 = _2776 & _2779;
    assign _2794 = { _2780,
                     _2783,
                     _2786,
                     _2788,
                     _2790,
                     _2791,
                     _2792,
                     _2793 };
    assign _2763 = ~ _1860;
    assign _2769 = _2763 & _2768;
    assign _2795 = _2769 ? _2794 : _1285;
    assign _4632 = ~ _2795;
    assign _4628 = _756[15:8];
    assign _4626 = _773[78:71];
    assign _4625 = _767[78:71];
    assign _4624 = _761[78:71];
    assign _4623 = _364[78:71];
    always @* begin
        case (f_winner)
        0:
            _4627 <= _4623;
        1:
            _4627 <= _4624;
        2:
            _4627 <= _4625;
        default:
            _4627 <= _4626;
        endcase
    end
    assign _4629 = _1860 ? _4628 : _4627;
    assign _4630 = _4629 & _2751;
    assign _2750 = _756[7:0];
    assign _2748 = _773[70:63];
    assign _2747 = _767[70:63];
    assign _2746 = _761[70:63];
    assign _2745 = _364[70:63];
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
    assign _2751 = _1860 ? _2750 : _2749;
    assign _4621 = ~ _2751;
    assign _4622 = f_pout & _4621;
    assign _4631 = _4622 | _4630;
    assign _4633 = _4631 & _4632;
    assign _4641 = _4633 | _4640;
    assign _2739 = _704 == _2724;
    assign _2740 = _2739 | _706;
    assign _2741 = _1861 & _2740;
    assign _4642 = _2741 ? _4641 : f_pout;
    assign _118 = host_crc_expect;
    assign _4614 = 32'b11111111111111111111111111111111;
    assign _2992 = 32'b11101101101110001000001100100000;
    assign _2990 = _2984[31:1];
    assign _2991 = { _1128,
                     _2990 };
    assign _2993 = _2991 ^ _2992;
    assign _2987 = _2984[31:1];
    assign _2988 = { _1128,
                     _2987 };
    assign _2980 = _2974[31:1];
    assign _2981 = { _1128,
                     _2980 };
    assign _2983 = _2981 ^ _2992;
    assign _2977 = _2974[31:1];
    assign _2978 = { _1128,
                     _2977 };
    assign _2970 = _2964[31:1];
    assign _2971 = { _1128,
                     _2970 };
    assign _2973 = _2971 ^ _2992;
    assign _2967 = _2964[31:1];
    assign _2968 = { _1128,
                     _2967 };
    assign _2960 = _2954[31:1];
    assign _2961 = { _1128,
                     _2960 };
    assign _2963 = _2961 ^ _2992;
    assign _2957 = _2954[31:1];
    assign _2958 = { _1128,
                     _2957 };
    assign _2950 = _2944[31:1];
    assign _2951 = { _1128,
                     _2950 };
    assign _2953 = _2951 ^ _2992;
    assign _2947 = _2944[31:1];
    assign _2948 = { _1128,
                     _2947 };
    assign _2940 = _2934[31:1];
    assign _2941 = { _1128,
                     _2940 };
    assign _2943 = _2941 ^ _2992;
    assign _2937 = _2934[31:1];
    assign _2938 = { _1128,
                     _2937 };
    assign _2930 = _2924[31:1];
    assign _2931 = { _1128,
                     _2930 };
    assign _2933 = _2931 ^ _2992;
    assign _2927 = _2924[31:1];
    assign _2928 = { _1128,
                     _2927 };
    assign _2920 = _2914[31:1];
    assign _2921 = { _1128,
                     _2920 };
    assign _2923 = _2921 ^ _2992;
    assign _2917 = _2914[31:1];
    assign _2918 = { _1128,
                     _2917 };
    assign _2911 = _318[127:120];
    assign _2910 = _318[119:112];
    assign _2909 = _318[111:104];
    assign _2908 = _318[103:96];
    assign _2907 = _318[95:88];
    assign _2906 = _318[87:80];
    assign _2905 = _318[79:72];
    assign _2904 = _318[71:64];
    assign _2903 = _318[63:56];
    assign _2902 = _318[55:48];
    assign _2901 = _318[47:40];
    assign _2900 = _318[39:32];
    assign _2899 = _318[31:24];
    assign _2898 = _318[23:16];
    assign _2897 = _318[15:8];
    assign _2896 = _318[7:0];
    assign _2893 = 13'b0000000000001;
    assign _2894 = f_sw_cnt - _2893;
    assign _2895 = _2894[3:0];
    always @* begin
        case (_2895)
        0:
            _2912 <= _2896;
        1:
            _2912 <= _2897;
        2:
            _2912 <= _2898;
        3:
            _2912 <= _2899;
        4:
            _2912 <= _2900;
        5:
            _2912 <= _2901;
        6:
            _2912 <= _2902;
        7:
            _2912 <= _2903;
        8:
            _2912 <= _2904;
        9:
            _2912 <= _2905;
        10:
            _2912 <= _2906;
        11:
            _2912 <= _2907;
        12:
            _2912 <= _2908;
        13:
            _2912 <= _2909;
        14:
            _2912 <= _2910;
        default:
            _2912 <= _2911;
        endcase
    end
    assign _2892 = 24'b000000000000000000000000;
    assign _2913 = { _2892,
                     _2912 };
    assign _2890 = f_sw_cnt == _1143;
    assign _2891 = ~ _2890;
    assign _2995 = _2891 ? _2994 : _2888;
    assign _2888 = _2883 ? _4614 : _2886;
    assign _2996 = f_sweeping ? _2995 : _2888;
    assign _119 = _2996;
    always @(posedge _326) begin
        if (_324)
            _2886 <= _4614;
        else
            _2886 <= _119;
    end
    assign _2914 = _2886 ^ _2913;
    assign _2915 = _2914[0:0];
    assign _2924 = _2915 ? _2923 : _2918;
    assign _2925 = _2924[0:0];
    assign _2934 = _2925 ? _2933 : _2928;
    assign _2935 = _2934[0:0];
    assign _2944 = _2935 ? _2943 : _2938;
    assign _2945 = _2944[0:0];
    assign _2954 = _2945 ? _2953 : _2948;
    assign _2955 = _2954[0:0];
    assign _2964 = _2955 ? _2963 : _2958;
    assign _2965 = _2964[0:0];
    assign _2974 = _2965 ? _2973 : _2968;
    assign _2975 = _2974[0:0];
    assign _2984 = _2975 ? _2983 : _2978;
    assign _2985 = _2984[0:0];
    assign _2994 = _2985 ? _2993 : _2988;
    assign _4615 = _2994 ^ _4614;
    assign f_sw_match = _4615 == _118;
    assign _4617 = f_sw_last ? f_sw_match : _4613;
    assign _4619 = _4601 ? _1128 : _4617;
    assign _1331 = ~ f_sweeping;
    assign _1330 = _124 & _1310;
    assign f_store_we = _1330 & _1331;
    assign _4609 = f_store_we | _122;
    assign _4611 = _4609 ? _1128 : f_image_valid;
    assign _4613 = _2883 ? _1128 : _4611;
    assign _4602 = 13'b1000000000000;
    assign _3000 = f_sw_cnt + _2893;
    assign _2998 = _2883 ? _1143 : f_sw_cnt;
    assign _3001 = f_sweeping ? _3000 : _2998;
    assign _120 = _3001;
    always @(posedge _326) begin
        if (_324)
            f_sw_cnt <= _1143;
        else
            f_sw_cnt <= _120;
    end
    assign f_sw_last = f_sw_cnt == _4602;
    assign _4605 = f_sw_last ? _1128 : _4598;
    assign _122 = host_crc_expect_we;
    assign _124 = host_rec_we;
    assign _4599 = _340 | _124;
    assign _4600 = _4599 | _122;
    assign _4601 = f_sweeping & _4600;
    assign _4607 = _4601 ? _1128 : _4605;
    assign _2882 = ~ f_sweeping;
    assign _4591 = _1860 ? _1277 : _348;
    assign _4587 = _3017 ? _1276 : _348;
    assign _2100 = 2'b11;
    assign _4578 = f_policy == _2100;
    assign _4580 = _4578 ? _2724 : _348;
    assign _4577 = f_policy == _1277;
    assign _4582 = _4577 ? _1276 : _4580;
    assign _4576 = f_policy == _2724;
    assign _4584 = _4576 ? _2724 : _4582;
    assign _4585 = f_viol_now ? _4584 : _348;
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
    assign _1233 = _1231 == _2123;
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
    assign _733 = _731 == _2123;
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
    assign _4561 = _415 + _1490;
    assign _1259 = 6'b000000;
    assign _126 = host_start_loc;
    assign _3018 = _3017 ? _3015 : _1260;
    assign _128 = host_recover_loc;
    assign _3005 = _2032 ? _128 : _3004;
    assign _129 = _3005;
    always @(posedge _326) begin
        if (_324)
            _3004 <= _1259;
        else
            _3004 <= _129;
    end
    assign _3008 = f_policy == _1277;
    assign _3009 = _3008 ? _3004 : _1260;
    assign _3010 = f_viol_now ? _3009 : _1260;
    assign _3019 = _1252 ? _3018 : _3010;
    assign _3006 = _348 == _1277;
    assign _3020 = _3006 ? _3019 : _1260;
    assign _3021 = _2032 ? _126 : _3020;
    assign _130 = _3021;
    always @(posedge _326) begin
        if (_324)
            _1260 <= _1259;
        else
            _1260 <= _130;
    end
    assign _3014 = _773[110:105];
    assign _3013 = _767[110:105];
    assign _3012 = _761[110:105];
    assign _3011 = _364[110:105];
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
    assign _3016 = _3015 == _1260;
    assign _3017 = ~ _3016;
    assign _4557 = _3017 ? _1136 : _415;
    assign _4552 = f_policy == _1277;
    assign _4554 = _4552 ? _1136 : _415;
    assign _2091 = f_changed_all & f_watch;
    assign _2093 = _2091 == _1285;
    assign _2094 = ~ _2093;
    assign _2089 = ~ _1252;
    assign _2090 = f_in_eval & _2089;
    assign f_unexp_now = _2090 & _2094;
    assign _3025 = ~ f_amb_now;
    assign _3026 = _2088 & _3025;
    assign _3028 = _3026 ? _1964 : _3024;
    assign _3029 = _1252 ? _3024 : _3028;
    assign _3024 = _1861 ? _1128 : _2086;
    assign _3022 = _348 == _1277;
    assign _3030 = _3022 ? _3029 : _3024;
    assign _131 = _3030;
    always @(posedge _326) begin
        if (_324)
            _2086 <= _1128;
        else
            _2086 <= _131;
    end
    assign _2087 = ~ _2086;
    assign _4543 = 16'b0000000000000001;
    assign _4544 = _399 + _4543;
    assign _4540 = _399 == _1125;
    assign _4541 = ~ _4540;
    assign _4542 = _4501 & _4541;
    assign _4545 = _4542 ? _4544 : _399;
    assign _4485 = _756[26:24];
    assign _4483 = _773[93:91];
    assign _4482 = _767[93:91];
    assign _4481 = _761[93:91];
    assign _4480 = _364[93:91];
    assign _1061 = f_chgmask2 & f_multi_eff;
    assign _1063 = _1061 == _1285;
    assign _1054 = _1011 == _1125;
    assign _1050 = _1011 == _1235;
    assign _1051 = _1050 & _1031;
    assign _1048 = _947 == _1007;
    assign _1052 = _1048 | _1051;
    assign _1055 = _946 ? _1054 : _1052;
    assign _1045 = _665[3:0];
    assign _1047 = _1045 == _2123;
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
    assign _1068 = f_fire2 ? _1277 : _2100;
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
    assign _3035 = _384 & f_chg_now;
    assign _3036 = _749 | _3035;
    assign _3032 = _348 == _1277;
    assign _3034 = _3032 ? _1285 : _749;
    assign _3031 = _348 == _1276;
    assign _3037 = _3031 ? _3036 : _3034;
    assign _3039 = _2032 ? _1285 : _3037;
    assign _132 = _3039;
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
    assign _909 = _907 == _2123;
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
    assign _3040 = _2032 ? _134 : _704;
    assign _135 = _3040;
    always @(posedge _326) begin
        if (_324)
            _704 <= _2724;
        else
            _704 <= _135;
    end
    assign _706 = _704 == _1277;
    assign _883 = ~ _706;
    assign _920 = _883 | _919;
    assign _880 = _761[62:62];
    assign _3044 = _1641 ? _1964 : _3042;
    assign _3042 = _1611 ? _1964 : _697;
    assign _3045 = _1596 ? _3044 : _3042;
    assign _3047 = _1501 ? _1128 : _3045;
    assign _3049 = _1499 ? _1128 : _3047;
    assign _136 = _3049;
    always @(posedge _326) begin
        if (_324)
            _697 <= _1128;
        else
            _697 <= _136;
    end
    assign _3056 = _3055 ^ _141;
    assign _3057 = _3056 & _139;
    assign _3059 = _3057 == _1235;
    assign _3050 = ~ _204;
    assign _3060 = _3050 & _3059;
    assign _3062 = _3060 ? _1964 : _694;
    assign _3063 = _1753 ? _3062 : _694;
    assign _3064 = _1641 ? _694 : _3063;
    assign _3065 = _1596 ? _3064 : _694;
    assign _3067 = _1501 ? _1128 : _3065;
    assign _3069 = _1499 ? _1128 : _3067;
    assign _137 = _3069;
    always @(posedge _326) begin
        if (_324)
            _694 <= _1128;
        else
            _694 <= _137;
    end
    assign _139 = host_lane1_sync_mask;
    assign _141 = host_lane1_sync;
    assign _3107 = g_crc[31:16];
    assign _3108 = _3107 ^ _141;
    assign _3109 = _3108 & _139;
    assign _3111 = _3109 == _1235;
    assign _3082 = _1632 == _3081;
    assign _3083 = ~ _3082;
    assign _3085 = _3076 ? _3084 : g_crc_bad;
    assign _3086 = _1753 ? _3085 : g_crc_bad;
    assign _3087 = _1641 ? g_crc_bad : _3086;
    assign _3088 = _1596 ? _3087 : g_crc_bad;
    assign _3090 = _1501 ? _1128 : _3088;
    assign _142 = _3090;
    always @(posedge _326) begin
        if (_324)
            g_crc_bad <= _1128;
        else
            g_crc_bad <= _142;
    end
    assign _3084 = g_crc_bad | _3083;
    assign _3101 = ~ _3084;
    assign _3099 = 6'b000001;
    assign _3100 = g_left == _3099;
    assign _3102 = _3100 ? _3101 : _691;
    assign _3103 = _3076 ? _3102 : _691;
    assign _3104 = _1753 ? _3103 : _691;
    assign _3105 = _1641 ? _691 : _3104;
    assign _3106 = _1596 ? _3105 : _691;
    assign _3094 = ~ _1499;
    assign _3092 = ~ _1501;
    assign _3091 = _1783 & _204;
    assign _3093 = _3091 & _3092;
    assign _3095 = _3093 & _3094;
    assign _143 = _3095;
    always @(posedge _326) begin
        if (_324)
            g_resid_chk <= _1128;
        else
            g_resid_chk <= _143;
    end
    assign _3112 = g_resid_chk ? _3111 : _3106;
    assign _3114 = _1501 ? _1128 : _3112;
    assign _3116 = _1499 ? _1128 : _3114;
    assign _144 = _3116;
    always @(posedge _326) begin
        if (_324)
            _691 <= _1128;
        else
            _691 <= _144;
    end
    assign _3120 = _1489 ? _1964 : _3118;
    assign _3118 = _1459 ? _1964 : _683;
    assign _3121 = _1444 ? _3120 : _3118;
    assign _3123 = _1349 ? _1128 : _3121;
    assign _3125 = _1347 ? _1128 : _3123;
    assign _145 = _3125;
    always @(posedge _326) begin
        if (_324)
            _683 <= _1128;
        else
            _683 <= _145;
    end
    assign _3132 = _3131 ^ _150;
    assign _3133 = _3132 & _148;
    assign _3135 = _3133 == _1235;
    assign _3126 = ~ _265;
    assign _3136 = _3126 & _3135;
    assign _3138 = _3136 ? _1964 : _680;
    assign _3139 = _1652 ? _3138 : _680;
    assign _3140 = _1489 ? _680 : _3139;
    assign _3141 = _1444 ? _3140 : _680;
    assign _3143 = _1349 ? _1128 : _3141;
    assign _3145 = _1347 ? _1128 : _3143;
    assign _146 = _3145;
    always @(posedge _326) begin
        if (_324)
            _680 <= _1128;
        else
            _680 <= _146;
    end
    assign _148 = host_lane0_sync_mask;
    assign _150 = host_lane0_sync;
    assign _3183 = g_crc_0[31:16];
    assign _3184 = _3183 ^ _150;
    assign _3185 = _3184 & _148;
    assign _3187 = _3185 == _1235;
    assign _3158 = _1480 == _3157;
    assign _3159 = ~ _3158;
    assign _3161 = _3152 ? _3160 : g_crc_bad_0;
    assign _3162 = _1652 ? _3161 : g_crc_bad_0;
    assign _3163 = _1489 ? g_crc_bad_0 : _3162;
    assign _3164 = _1444 ? _3163 : g_crc_bad_0;
    assign _3166 = _1349 ? _1128 : _3164;
    assign _151 = _3166;
    always @(posedge _326) begin
        if (_324)
            g_crc_bad_0 <= _1128;
        else
            g_crc_bad_0 <= _151;
    end
    assign _3160 = g_crc_bad_0 | _3159;
    assign _3177 = ~ _3160;
    assign _3176 = g_left_0 == _3099;
    assign _3178 = _3176 ? _3177 : _677;
    assign _3179 = _3152 ? _3178 : _677;
    assign _3180 = _1652 ? _3179 : _677;
    assign _3181 = _1489 ? _677 : _3180;
    assign _3182 = _1444 ? _3181 : _677;
    assign _3170 = ~ _1347;
    assign _3168 = ~ _1349;
    assign _3167 = _1682 & _265;
    assign _3169 = _3167 & _3168;
    assign _3171 = _3169 & _3170;
    assign _152 = _3171;
    always @(posedge _326) begin
        if (_324)
            g_resid_chk_0 <= _1128;
        else
            g_resid_chk_0 <= _152;
    end
    assign _3188 = g_resid_chk_0 ? _3187 : _3182;
    assign _3190 = _1349 ? _1128 : _3188;
    assign _3192 = _1347 ? _1128 : _3190;
    assign _153 = _3192;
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
    assign _3197 = _665[10:10];
    assign _3196 = _665[12:12];
    assign _3198 = _3196 ^ _3197;
    assign _3195 = _665[13:13];
    assign _3199 = _3195 ^ _3198;
    assign _3194 = _665[15:15];
    assign _3200 = _3194 ^ _3199;
    assign _3193 = _665[14:0];
    assign _3201 = { _3193,
                     _3200 };
    assign _156 = _3201;
    always @(posedge _326) begin
        if (_324)
            _665 <= _664;
        else
            _665 <= _156;
    end
    assign _666 = _665[0:0];
    assign _661 = 6'b100000;
    assign _3214 = _160 + _3099;
    assign _3212 = _160 - _3099;
    assign _3215 = _2513 ? _3214 : _3212;
    assign _2511 = _160 == _1259;
    assign _2520 = ~ _2511;
    assign _158 = host_rx_pop;
    assign _2521 = _158 & _2520;
    assign _2512 = ~ _662;
    assign _3208 = ~ _3207;
    assign _3204 = _1857 | f_eng_push;
    assign _3202 = _1752 | _1822;
    assign _3203 = _1721 | _3202;
    assign _3205 = _3203 | _3204;
    assign _3209 = _3205 & _3208;
    assign f_rx_push = _3209;
    assign _2513 = f_rx_push & _2512;
    assign _3210 = _2513 ^ _2521;
    assign _3216 = _3210 ? _3215 : _160;
    always @(posedge _326) begin
        if (_324)
            _3219 <= _1259;
        else
            _3219 <= _3216;
    end
    assign _160 = _3219;
    assign _662 = _160 == _661;
    assign _658 = _657[0:0];
    assign _4296 = _653[7:1];
    assign _4297 = { vdd,
                     _4296 };
    assign _4294 = _4286[7:7];
    assign _4293 = _4286[6:6];
    assign _4292 = _4286[5:5];
    assign _4291 = _4286[4:4];
    assign _4290 = _4286[3:3];
    assign _4289 = _4286[2:2];
    assign _4288 = _4286[1:1];
    assign _4287 = _4286[0:0];
    assign _4295 = { _4287,
                     _4288,
                     _4289,
                     _4290,
                     _4291,
                     _4292,
                     _4293,
                     _4294 };
    assign _4279 = _303 + _3099;
    assign _4277 = _303 - _3099;
    assign _4280 = _3236 ? _4279 : _4277;
    assign _1723 = _303 == _661;
    assign _3235 = ~ _1723;
    assign _3232 = ~ _301;
    assign _162 = host_tx_push;
    assign _3233 = _162 & _3232;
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
    always @(posedge _326) begin
        if (_324)
            _1720 <= _1128;
        else
            _1720 <= _1717;
    end
    assign _1681 = g_bitpos_0 == _2505;
    assign _1672 = g_cnt_0[5:0];
    assign _1673 = _1672 < _261;
    assign _1674 = ~ _1673;
    assign _1668 = g_cnt_0[15:6];
    assign _1670 = _1668 == _1140;
    assign _1671 = ~ _1670;
    assign _1675 = _1671 | _1674;
    assign _4267 = ~ _293;
    assign _4268 = _297 & _4267;
    assign _4271 = _4268 ? _1276 : _1277;
    assign _4260 = ~ _1703;
    assign _4261 = _1695 & _4260;
    assign _4262 = _674 | _4261;
    assign _4263 = _4262 | _4252;
    assign _4265 = _4263 ? _1277 : _4259;
    assign _4246 = g_run_0 + _1490;
    assign _4243 = g_run_0 + _1490;
    assign _4239 = vdd == g_last_0;
    assign _4237 = g_run_0 == _1136;
    assign _4238 = ~ _4237;
    assign _4240 = _4238 & _4239;
    assign _4244 = _4240 ? _4243 : _1490;
    assign _4235 = _275 == _1277;
    assign _4247 = _4235 ? _4246 : _4244;
    assign _4248 = _4247 == _165;
    assign _4229 = g_run_0 + _1490;
    assign _4225 = gnd == g_last_0;
    assign _4223 = g_run_0 == _1136;
    assign _4224 = ~ _4223;
    assign _4226 = _4224 & _4225;
    assign _4230 = _4226 ? _4229 : _1490;
    assign _4221 = _275 == _1277;
    assign _4232 = _4221 ? _1136 : _4230;
    assign _4233 = _4232 == _165;
    assign _4249 = _1480 ? _4248 : _4233;
    assign _4250 = _1469 & _4249;
    assign _4251 = ~ _4250;
    assign _4217 = g_left_0 == _3099;
    assign _4215 = g_left_0 == _1259;
    assign _4218 = _3152 ? _4217 : _4215;
    assign _4210 = g_cnt_0 + _4543;
    assign _4211 = _4210 == _1665;
    assign _4208 = g_cnt_0 == _1665;
    assign _4212 = _1667 ? _4211 : _4208;
    assign _4206 = ~ _1489;
    assign _4207 = _1444 & _4206;
    assign _4213 = _4207 & _4212;
    assign _4219 = _4213 & _4218;
    assign _4252 = _4219 & _4251;
    assign _4254 = _4252 ? _2100 : _4205;
    assign _4256 = _1489 ? _2724 : _4254;
    assign _4202 = _1703 ? _4200 : _2100;
    assign _4198 = _1373 & _1371;
    assign _4200 = _4198 ? _1277 : g_mode_0;
    assign _4203 = _1695 ? _4202 : _4200;
    assign _3455 = _1703 ? _3454 : _3222;
    assign _3456 = _1695 ? _3455 : _3222;
    assign _163 = _3456;
    always @(posedge _326) begin
        if (_324)
            _3222 <= _1128;
        else
            _3222 <= _163;
    end
    assign _4124 = ~ _3454;
    assign _4122 = ~ f_lane0_out;
    assign _4123 = _3454 ? f_lane0_out : _4122;
    always @* begin
        case (_291)
        0:
            _4125 <= _3454;
        1:
            _4125 <= _4123;
        2:
            _4125 <= _4124;
        default:
            _4125 <= _3454;
        endcase
    end
    assign _165 = host_lane0_stuff_len;
    assign _4106 = g_run_0 + _1490;
    assign _4107 = _1480 ? _4106 : _1136;
    assign _4102 = g_run_0 + _1490;
    assign _4098 = _1480 == g_last_0;
    assign _4096 = g_run_0 == _1136;
    assign _4097 = ~ _4096;
    assign _4099 = _4097 & _4098;
    assign _4103 = _4099 ? _4102 : _1490;
    assign _4094 = _275 == _1277;
    assign _4108 = _4094 ? _4107 : _4103;
    assign _4109 = _1489 ? _4092 : _4108;
    assign _4088 = g_run_0 + _1490;
    assign _4089 = _3454 ? _4088 : _1136;
    assign _4084 = g_run_0 + _1490;
    assign _3451 = _3443[7:7];
    assign _3450 = _3443[6:6];
    assign _3449 = _3443[5:5];
    assign _3448 = _3443[4:4];
    assign _3447 = _3443[3:3];
    assign _3446 = _3443[2:2];
    assign _3445 = _3443[1:1];
    assign _3441 = _3433[7:7];
    assign _3440 = _3433[6:6];
    assign _3439 = _3433[5:5];
    assign _3438 = _3433[4:4];
    assign _3437 = _3433[3:3];
    assign _3436 = _3433[2:2];
    assign _3435 = _3433[1:1];
    assign _3427 = _3239 == _2716;
    assign _3428 = _3236 & _3427;
    always @(posedge _326) begin
        if (_324)
            _3429 <= _1285;
        else
            if (_3428)
                _3429 <= _3229;
    end
    assign _3421 = _3239 == _2710;
    assign _3422 = _3236 & _3421;
    always @(posedge _326) begin
        if (_324)
            _3423 <= _1285;
        else
            if (_3422)
                _3423 <= _3229;
    end
    assign _3415 = _3239 == _2704;
    assign _3416 = _3236 & _3415;
    always @(posedge _326) begin
        if (_324)
            _3417 <= _1285;
        else
            if (_3416)
                _3417 <= _3229;
    end
    assign _3409 = _3239 == _2698;
    assign _3410 = _3236 & _3409;
    always @(posedge _326) begin
        if (_324)
            _3411 <= _1285;
        else
            if (_3410)
                _3411 <= _3229;
    end
    assign _3403 = _3239 == _2692;
    assign _3404 = _3236 & _3403;
    always @(posedge _326) begin
        if (_324)
            _3405 <= _1285;
        else
            if (_3404)
                _3405 <= _3229;
    end
    assign _3397 = _3239 == _2686;
    assign _3398 = _3236 & _3397;
    always @(posedge _326) begin
        if (_324)
            _3399 <= _1285;
        else
            if (_3398)
                _3399 <= _3229;
    end
    assign _3391 = _3239 == _2680;
    assign _3392 = _3236 & _3391;
    always @(posedge _326) begin
        if (_324)
            _3393 <= _1285;
        else
            if (_3392)
                _3393 <= _3229;
    end
    assign _3385 = _3239 == _2674;
    assign _3386 = _3236 & _3385;
    always @(posedge _326) begin
        if (_324)
            _3387 <= _1285;
        else
            if (_3386)
                _3387 <= _3229;
    end
    assign _3379 = _3239 == _2668;
    assign _3380 = _3236 & _3379;
    always @(posedge _326) begin
        if (_324)
            _3381 <= _1285;
        else
            if (_3380)
                _3381 <= _3229;
    end
    assign _3373 = _3239 == _2662;
    assign _3374 = _3236 & _3373;
    always @(posedge _326) begin
        if (_324)
            _3375 <= _1285;
        else
            if (_3374)
                _3375 <= _3229;
    end
    assign _3367 = _3239 == _2656;
    assign _3368 = _3236 & _3367;
    always @(posedge _326) begin
        if (_324)
            _3369 <= _1285;
        else
            if (_3368)
                _3369 <= _3229;
    end
    assign _3361 = _3239 == _2650;
    assign _3362 = _3236 & _3361;
    always @(posedge _326) begin
        if (_324)
            _3363 <= _1285;
        else
            if (_3362)
                _3363 <= _3229;
    end
    assign _3355 = _3239 == _2644;
    assign _3356 = _3236 & _3355;
    always @(posedge _326) begin
        if (_324)
            _3357 <= _1285;
        else
            if (_3356)
                _3357 <= _3229;
    end
    assign _3349 = _3239 == _2638;
    assign _3350 = _3236 & _3349;
    always @(posedge _326) begin
        if (_324)
            _3351 <= _1285;
        else
            if (_3350)
                _3351 <= _3229;
    end
    assign _3343 = _3239 == _2632;
    assign _3344 = _3236 & _3343;
    always @(posedge _326) begin
        if (_324)
            _3345 <= _1285;
        else
            if (_3344)
                _3345 <= _3229;
    end
    assign _3337 = _3239 == _2626;
    assign _3338 = _3236 & _3337;
    always @(posedge _326) begin
        if (_324)
            _3339 <= _1285;
        else
            if (_3338)
                _3339 <= _3229;
    end
    assign _3331 = _3239 == _2620;
    assign _3332 = _3236 & _3331;
    always @(posedge _326) begin
        if (_324)
            _3333 <= _1285;
        else
            if (_3332)
                _3333 <= _3229;
    end
    assign _3325 = _3239 == _2614;
    assign _3326 = _3236 & _3325;
    always @(posedge _326) begin
        if (_324)
            _3327 <= _1285;
        else
            if (_3326)
                _3327 <= _3229;
    end
    assign _3319 = _3239 == _2608;
    assign _3320 = _3236 & _3319;
    always @(posedge _326) begin
        if (_324)
            _3321 <= _1285;
        else
            if (_3320)
                _3321 <= _3229;
    end
    assign _3313 = _3239 == _2602;
    assign _3314 = _3236 & _3313;
    always @(posedge _326) begin
        if (_324)
            _3315 <= _1285;
        else
            if (_3314)
                _3315 <= _3229;
    end
    assign _3307 = _3239 == _2596;
    assign _3308 = _3236 & _3307;
    always @(posedge _326) begin
        if (_324)
            _3309 <= _1285;
        else
            if (_3308)
                _3309 <= _3229;
    end
    assign _3301 = _3239 == _2590;
    assign _3302 = _3236 & _3301;
    always @(posedge _326) begin
        if (_324)
            _3303 <= _1285;
        else
            if (_3302)
                _3303 <= _3229;
    end
    assign _3295 = _3239 == _2584;
    assign _3296 = _3236 & _3295;
    always @(posedge _326) begin
        if (_324)
            _3297 <= _1285;
        else
            if (_3296)
                _3297 <= _3229;
    end
    assign _3289 = _3239 == _2578;
    assign _3290 = _3236 & _3289;
    always @(posedge _326) begin
        if (_324)
            _3291 <= _1285;
        else
            if (_3290)
                _3291 <= _3229;
    end
    assign _3283 = _3239 == _2572;
    assign _3284 = _3236 & _3283;
    always @(posedge _326) begin
        if (_324)
            _3285 <= _1285;
        else
            if (_3284)
                _3285 <= _3229;
    end
    assign _3277 = _3239 == _2566;
    assign _3278 = _3236 & _3277;
    always @(posedge _326) begin
        if (_324)
            _3279 <= _1285;
        else
            if (_3278)
                _3279 <= _3229;
    end
    assign _3271 = _3239 == _2560;
    assign _3272 = _3236 & _3271;
    always @(posedge _326) begin
        if (_324)
            _3273 <= _1285;
        else
            if (_3272)
                _3273 <= _3229;
    end
    assign _3265 = _3239 == _2554;
    assign _3266 = _3236 & _3265;
    always @(posedge _326) begin
        if (_324)
            _3267 <= _1285;
        else
            if (_3266)
                _3267 <= _3229;
    end
    assign _3259 = _3239 == _2548;
    assign _3260 = _3236 & _3259;
    always @(posedge _326) begin
        if (_324)
            _3261 <= _1285;
        else
            if (_3260)
                _3261 <= _3229;
    end
    assign _3253 = _3239 == _2542;
    assign _3254 = _3236 & _3253;
    always @(posedge _326) begin
        if (_324)
            _3255 <= _1285;
        else
            if (_3254)
                _3255 <= _3229;
    end
    assign _3247 = _3239 == _2113;
    assign _3248 = _3236 & _3247;
    always @(posedge _326) begin
        if (_324)
            _3249 <= _1285;
        else
            if (_3248)
                _3249 <= _3229;
    end
    assign _3458 = _3239 + _2113;
    assign _3459 = _3236 ? _3458 : _3239;
    assign _166 = _3459;
    always @(posedge _326) begin
        if (_324)
            _3239 <= _2111;
        else
            _3239 <= _166;
    end
    assign _3241 = _3239 == _2111;
    assign _3242 = _3236 & _3241;
    assign _3525 = _1682 ? _3524 : g_byte_0;
    assign _3476 = _3475 ? _3473 : _3464;
    assign _3474 = _3461 ? _3473 : _3464;
    assign _3477 = _1826 ? _3476 : _3474;
    assign _167 = _3477;
    always @(posedge _326) begin
        if (_324)
            _3464 <= _1285;
        else
            _3464 <= _167;
    end
    assign _3473 = _1783 ? _3472 : g_byte;
    assign _3518 = _1752 ? _3464 : _3473;
    assign _3485 = _3484 ? _657 : _3482;
    assign _3483 = _3479 ? _657 : _3482;
    assign _3486 = _1881 ? _3485 : _3483;
    assign _168 = _3486;
    always @(posedge _326) begin
        if (_324)
            _3482 <= _1285;
        else
            _3482 <= _168;
    end
    assign _3503 = _657[6:0];
    assign _3504 = { _3503,
                     _3500 };
    assign _3501 = _657[7:1];
    assign _3499 = _371[7:7];
    assign _3498 = _371[6:6];
    assign _3497 = _371[5:5];
    assign _3496 = _371[4:4];
    assign _3495 = _371[3:3];
    assign _3494 = _371[2:2];
    assign _3493 = _371[1:1];
    assign _3492 = _371[0:0];
    assign _3490 = _773[102:100];
    assign _3489 = _767[102:100];
    assign _3488 = _761[102:100];
    assign _3487 = _364[102:100];
    always @* begin
        case (f_winner)
        0:
            _3491 <= _3487;
        1:
            _3491 <= _3488;
        2:
            _3491 <= _3489;
        default:
            _3491 <= _3490;
        endcase
    end
    always @* begin
        case (_3491)
        0:
            _3500 <= _3492;
        1:
            _3500 <= _3493;
        2:
            _3500 <= _3494;
        3:
            _3500 <= _3495;
        4:
            _3500 <= _3496;
        5:
            _3500 <= _3497;
        6:
            _3500 <= _3498;
        default:
            _3500 <= _3499;
        endcase
    end
    assign _3502 = { _3500,
                     _3501 };
    always @* begin
        case (_1868)
        0:
            _3505 <= _657;
        1:
            _3505 <= _3502;
        2:
            _3505 <= _3504;
        default:
            _3505 <= _657;
        endcase
    end
    assign _3506 = _1861 ? _3505 : _657;
    assign _169 = _3506;
    always @(posedge _326) begin
        if (_324)
            _657 <= _1285;
        else
            _657 <= _169;
    end
    assign _3484 = _1857 & f_eng_push;
    assign _3510 = _3484 ? _1857 : _1128;
    assign _3478 = ~ _1857;
    assign _3479 = _3478 & f_eng_push;
    assign _3508 = _3479 ? _1964 : _1857;
    assign _1865 = _773[97:96];
    assign _1864 = _767[97:96];
    assign _1863 = _761[97:96];
    assign _1862 = _364[97:96];
    always @* begin
        case (f_winner)
        0:
            _1866 <= _1862;
        1:
            _1866 <= _1863;
        2:
            _1866 <= _1864;
        default:
            _1866 <= _1865;
        endcase
    end
    assign _1868 = _1860 ? _2724 : _1866;
    assign _1870 = _1868 == _2100;
    assign _1871 = _1861 & _1870;
    always @(posedge _326) begin
        if (_324)
            f_eng_push <= _1128;
        else
            f_eng_push <= _1871;
    end
    assign _1880 = _1857 | f_eng_push;
    assign _1877 = _1752 | _1822;
    assign _1878 = ~ _1877;
    assign _1876 = ~ _1721;
    assign _1879 = _1876 & _1878;
    assign _1881 = _1879 & _1880;
    assign _3511 = _1881 ? _3510 : _3508;
    assign _170 = _3511;
    always @(posedge _326) begin
        if (_324)
            _1857 <= _1128;
        else
            _1857 <= _170;
    end
    assign _3517 = _1857 ? _3482 : _657;
    assign _3475 = _1752 & _1822;
    assign _3515 = _3475 ? _1752 : _1128;
    assign _1817 = ~ _1783;
    assign _1811 = g_bitpos + _1490;
    assign _1806 = ~ _1626;
    assign g_tx_bit_0 = _1796 & _1804;
    assign _1807 = g_tx_bit_0 & _1806;
    assign _1808 = _1807 & g_data_left;
    assign _1809 = _1777 | _1808;
    assign _1812 = _1809 ? _1811 : g_bitpos;
    assign _1814 = _1812 == _1136;
    assign _1815 = ~ _1814;
    assign _1786 = _1785 & _236;
    assign _1816 = _1786 & _1815;
    assign _1818 = _1816 & _1817;
    always @(posedge _326) begin
        if (_324)
            _1821 <= _1128;
        else
            _1821 <= _1818;
    end
    assign _1782 = g_bitpos == _2505;
    assign _1783 = _1777 & _1782;
    assign _1822 = _1783 | _1821;
    assign _3460 = ~ _1752;
    assign _3461 = _3460 & _1822;
    assign _3513 = _3461 ? _1964 : _1752;
    assign _3516 = _1826 ? _3515 : _3513;
    assign _171 = _3516;
    always @(posedge _326) begin
        if (_324)
            _1752 <= _1128;
        else
            _1752 <= _171;
    end
    assign _1825 = _1752 | _1822;
    assign _1824 = ~ _1721;
    assign _1826 = _1824 & _1825;
    assign _3519 = _1826 ? _3518 : _3517;
    assign _3526 = _1721 ? _3525 : _3519;
    assign _172 = _3526;
    assign _173 = _172;
    assign _175 = host_tx_data;
    assign _3229 = _302 ? _173 : _175;
    always @(posedge _326) begin
        if (_324)
            _3243 <= _1285;
        else
            if (_3242)
                _3243 <= _3229;
    end
    assign _3915 = _3228 + _2113;
    assign _3912 = ~ _660;
    assign _1957 = ~ _660;
    assign _1787 = ~ _236;
    assign _3902 = ~ _234;
    assign _3903 = _236 & _3902;
    assign _3906 = _3903 ? _1276 : _1277;
    assign _3895 = ~ _1804;
    assign _3896 = _1796 & _3895;
    assign _3897 = _688 | _3896;
    assign _3898 = _3897 | _3887;
    assign _3900 = _3898 ? _1277 : _3894;
    assign _3881 = g_run + _1490;
    assign _3878 = g_run + _1490;
    assign _3874 = vdd == g_last;
    assign _3872 = g_run == _1136;
    assign _3873 = ~ _3872;
    assign _3875 = _3873 & _3874;
    assign _3879 = _3875 ? _3878 : _1490;
    assign _3870 = _214 == _1277;
    assign _3882 = _3870 ? _3881 : _3879;
    assign _3883 = _3882 == _178;
    assign _3864 = g_run + _1490;
    assign _3860 = gnd == g_last;
    assign _3858 = g_run == _1136;
    assign _3859 = ~ _3858;
    assign _3861 = _3859 & _3860;
    assign _3865 = _3861 ? _3864 : _1490;
    assign _3856 = _214 == _1277;
    assign _3867 = _3856 ? _1136 : _3865;
    assign _3868 = _3867 == _178;
    assign _3884 = _1632 ? _3883 : _3868;
    assign _3885 = _1621 & _3884;
    assign _3886 = ~ _3885;
    assign _3852 = g_left == _3099;
    assign _3850 = g_left == _1259;
    assign _3853 = _3076 ? _3852 : _3850;
    assign _3845 = g_cnt + _4543;
    assign _3846 = _3845 == _1766;
    assign _3843 = g_cnt == _1766;
    assign _3847 = _1768 ? _3846 : _3843;
    assign _3841 = ~ _1641;
    assign _3842 = _1596 & _3841;
    assign _3848 = _3842 & _3847;
    assign _3854 = _3848 & _3853;
    assign _3887 = _3854 & _3886;
    assign _3889 = _3887 ? _2100 : _3840;
    assign _3891 = _1641 ? _2724 : _3889;
    assign _3837 = _1804 ? _3835 : _2100;
    assign _3833 = _1525 & _1523;
    assign _3835 = _3833 ? _1277 : g_mode;
    assign _3838 = _1796 ? _3837 : _3835;
    assign _3554 = _1804 ? _3553 : _3529;
    assign _3555 = _1796 ? _3554 : _3529;
    assign _176 = _3555;
    always @(posedge _326) begin
        if (_324)
            _3529 <= _1128;
        else
            _3529 <= _176;
    end
    assign _3763 = ~ _3553;
    assign _3761 = ~ f_lane1_out;
    assign _3762 = _3553 ? f_lane1_out : _3761;
    always @* begin
        case (_230)
        0:
            _3764 <= _3553;
        1:
            _3764 <= _3762;
        2:
            _3764 <= _3763;
        default:
            _3764 <= _3553;
        endcase
    end
    assign _178 = host_lane1_stuff_len;
    assign _3745 = g_run + _1490;
    assign _3746 = _1632 ? _3745 : _1136;
    assign _3741 = g_run + _1490;
    assign _3737 = _1632 == g_last;
    assign _3735 = g_run == _1136;
    assign _3736 = ~ _3735;
    assign _3738 = _3736 & _3737;
    assign _3742 = _3738 ? _3741 : _1490;
    assign _3733 = _214 == _1277;
    assign _3747 = _3733 ? _3746 : _3742;
    assign _3748 = _1641 ? _3731 : _3747;
    assign _3727 = g_run + _1490;
    assign _3728 = _3553 ? _3727 : _1136;
    assign _3723 = g_run + _1490;
    assign _3550 = _3542[7:7];
    assign _3549 = _3542[6:6];
    assign _3548 = _3542[5:5];
    assign _3547 = _3542[4:4];
    assign _3546 = _3542[3:3];
    assign _3545 = _3542[2:2];
    assign _3544 = _3542[1:1];
    assign _3540 = _3532[7:7];
    assign _3539 = _3532[6:6];
    assign _3538 = _3532[5:5];
    assign _3537 = _3532[4:4];
    assign _3536 = _3532[3:3];
    assign _3535 = _3532[2:2];
    assign _3534 = _3532[1:1];
    assign _3531 = _660 ? _1283 : _3430;
    assign _3470 = g_byte[7:1];
    assign _3471 = { _1632,
                     _3470 };
    assign _3468 = g_byte[6:0];
    assign _3469 = { _3468,
                     _1632 };
    assign _3472 = _181 ? _3471 : _3469;
    assign _3560 = _1777 ? _3472 : _3559;
    assign _3561 = _1768 ? _3560 : _3559;
    assign _3562 = _1753 ? _3561 : _3559;
    assign _3563 = _1641 ? _3559 : _3562;
    assign _3556 = g_data_left ? _3532 : g_byte;
    assign _3557 = _1626 ? g_byte : _3556;
    assign _3558 = _1804 ? _3557 : g_byte;
    assign _3559 = _1796 ? _3558 : g_byte;
    assign _3564 = _1596 ? _3563 : _3559;
    assign _179 = _3564;
    always @(posedge _326) begin
        if (_324)
            g_byte <= _1285;
        else
            g_byte <= _179;
    end
    assign _1954 = g_bitpos == _1136;
    assign _1951 = ~ _1626;
    assign _1952 = _1951 & g_data_left;
    assign _1955 = _1952 & _1954;
    assign _3532 = _1955 ? _3531 : g_byte;
    assign _3533 = _3532[0:0];
    assign _3541 = { _3533,
                     _3534,
                     _3535,
                     _3536,
                     _3537,
                     _3538,
                     _3539,
                     _3540 };
    assign _181 = host_lane1_lsb_first;
    assign _3542 = _181 ? _3532 : _3541;
    assign _3543 = _3542[0:0];
    assign _3572 = g_bitpos + _1490;
    assign _1773 = g_cnt[5:0];
    assign _1774 = _1773 < _200;
    assign _1775 = ~ _1774;
    assign _1769 = g_cnt[15:6];
    assign _1771 = _1769 == _1140;
    assign _1772 = ~ _1771;
    assign _1776 = _1772 | _1775;
    assign _1777 = _1768 & _1776;
    assign _3573 = _1777 ? _3572 : _3570;
    assign _3574 = _1768 ? _3573 : _3570;
    assign _3575 = _1753 ? _3574 : _3570;
    assign _3576 = _1641 ? _3570 : _3575;
    assign _3566 = g_bitpos + _1490;
    assign _3567 = g_data_left ? _3566 : g_bitpos;
    assign _3568 = _1626 ? g_bitpos : _3567;
    assign _3569 = _1804 ? _3568 : g_bitpos;
    assign _3570 = _1796 ? _3569 : g_bitpos;
    assign _3577 = _1596 ? _3576 : _3570;
    assign _3579 = _1501 ? _1136 : _3577;
    assign _182 = _3579;
    always @(posedge _326) begin
        if (_324)
            g_bitpos <= _1136;
        else
            g_bitpos <= _182;
    end
    always @* begin
        case (g_bitpos)
        0:
            _3551 <= _3543;
        1:
            _3551 <= _3544;
        2:
            _3551 <= _3545;
        3:
            _3551 <= _3546;
        4:
            _3551 <= _3547;
        5:
            _3551 <= _3548;
        6:
            _3551 <= _3549;
        default:
            _3551 <= _3550;
        endcase
    end
    assign _184 = host_lane1_crc_inv;
    assign _186 = host_lane1_init;
    assign _3632 = g_crc[30:0];
    assign _3634 = { _3632,
                     _1128 };
    assign _3625 = g_crc[31:31];
    assign _3626 = _1632 ^ _3625;
    assign _3628 = _3626 ? _191 : _2131;
    assign _3622 = g_crc[30:0];
    assign _3624 = { _3622,
                     _1128 };
    assign _3629 = _3624 ^ _3628;
    assign _3618 = g_cnt[5:0];
    assign _3619 = _3618 < _202;
    assign _3620 = ~ _3619;
    assign _3613 = g_cnt[15:6];
    assign _3615 = _3613 == _1140;
    assign _3616 = ~ _3615;
    assign _3612 = ~ _204;
    assign _3617 = _3612 | _3616;
    assign _3621 = _3617 | _3620;
    assign _3630 = _3621 ? _3629 : _3611;
    assign _3631 = _1768 ? _3630 : _3611;
    assign _188 = host_lane1_crc_width;
    assign _3589 = g_left - _3099;
    assign _3590 = _3076 ? _3589 : _3587;
    assign _3591 = _1753 ? _3590 : _3587;
    assign _3592 = _1641 ? _3587 : _3591;
    assign _3583 = g_left - _3099;
    assign _3584 = g_data_left ? g_left : _3583;
    assign _3585 = _1626 ? g_left : _3584;
    assign _3586 = _1804 ? _3585 : g_left;
    assign _3587 = _1796 ? _3586 : g_left;
    assign _3593 = _1596 ? _3592 : _3587;
    assign _3594 = _3581 ? _188 : _3593;
    assign _3596 = _1501 ? _1259 : _3594;
    assign _189 = _3596;
    always @(posedge _326) begin
        if (_324)
            g_left <= _1259;
        else
            g_left <= _189;
    end
    assign _1802 = g_left == _1259;
    assign _1803 = ~ _1802;
    assign _3074 = ~ g_data_left;
    assign _3073 = _1596 & _1753;
    assign _3075 = _3073 & _3074;
    assign _3076 = _3075 & _1803;
    assign _3635 = _3076 ? _3634 : _3631;
    assign _3636 = _1753 ? _3635 : _3611;
    assign _3637 = _1641 ? _3611 : _3636;
    assign _191 = host_lane1_poly;
    assign _3603 = g_crc[31:31];
    assign _3604 = _3553 ^ _3603;
    assign _3606 = _3604 ? _191 : _2131;
    assign _3600 = g_crc[30:0];
    assign _3602 = { _3600,
                     _1128 };
    assign _3607 = _3602 ^ _3606;
    assign _3597 = g_crc[30:0];
    assign _3599 = { _3597,
                     _1128 };
    assign _3608 = g_data_left ? _3607 : _3599;
    assign _3609 = _1626 ? g_crc : _3608;
    assign _3610 = _1804 ? _3609 : g_crc;
    assign _3611 = _1796 ? _3610 : g_crc;
    assign _3638 = _1596 ? _3637 : _3611;
    assign _3639 = _1501 ? _186 : _3638;
    assign _3641 = _1499 ? _2131 : _3639;
    assign _192 = _3641;
    always @(posedge _326) begin
        if (_324)
            g_crc <= _2131;
        else
            g_crc <= _192;
    end
    assign _3080 = g_crc[31:31];
    assign _3081 = _3080 ^ _184;
    assign _3657 = _3656 ? _3654 : g_lim;
    assign _3658 = g_len_cap ? _3657 : g_lim;
    assign _193 = _3658;
    always @(posedge _326) begin
        if (_324)
            g_lim <= _1285;
        else
            g_lim <= _193;
    end
    assign _1765 = { _1285,
                     g_lim };
    assign _195 = host_lane1_frame_bits;
    assign _3054 = g_sr[14:0];
    assign _3055 = { _3054,
                     _1632 };
    assign _3659 = _1753 ? _3055 : g_sr;
    assign _3660 = _1641 ? g_sr : _3659;
    assign _3661 = _1596 ? _3660 : g_sr;
    assign _3663 = _1501 ? _1235 : _3661;
    assign _196 = _3663;
    always @(posedge _326) begin
        if (_324)
            g_sr <= _1235;
        else
            g_sr <= _196;
    end
    assign _3649 = g_sr[3:0];
    assign _198 = host_lane1_len_max;
    assign _3650 = _198 < _3649;
    assign _3651 = _3650 ? _198 : _3649;
    assign _3653 = { _1128,
                     _3651,
                     _1136 };
    assign _200 = host_lane1_skip;
    assign _3647 = { _2724,
                     _200 };
    assign _3654 = _3647 + _3653;
    assign _3655 = { _1285,
                     _3654 };
    assign _3656 = _3655 < _195;
    assign _3684 = _3656 ? _1964 : g_len_known;
    assign _202 = host_lane1_len_pos;
    assign _3670 = g_cnt[5:0];
    assign _3671 = _3670 == _202;
    assign _3666 = g_cnt[15:6];
    assign _3668 = _3666 == _1140;
    assign _204 = host_lane1_crc_resid;
    assign _3664 = ~ _204;
    assign _206 = host_lane1_len_en;
    assign _3665 = _206 & _3664;
    assign _3669 = _3665 & _3668;
    assign _3672 = _3669 & _3671;
    assign _3674 = _3672 ? _1964 : g_len_cap;
    assign _3675 = _1768 ? _3674 : g_len_cap;
    assign _3676 = _1753 ? _3675 : g_len_cap;
    assign _3677 = _1641 ? g_len_cap : _3676;
    assign _3678 = _1596 ? _3677 : g_len_cap;
    assign _3680 = g_len_cap ? _1128 : _3678;
    assign _3682 = _1501 ? _1128 : _3680;
    assign _207 = _3682;
    always @(posedge _326) begin
        if (_324)
            g_len_cap <= _1128;
        else
            g_len_cap <= _207;
    end
    assign _3685 = g_len_cap ? _3684 : g_len_known;
    assign _3687 = _1501 ? _1128 : _3685;
    assign _208 = _3687;
    always @(posedge _326) begin
        if (_324)
            g_len_known <= _1128;
        else
            g_len_known <= _208;
    end
    assign _1766 = g_len_known ? _1765 : _195;
    assign _3707 = g_cnt + _4543;
    assign _1754 = _1596 & _1753;
    assign _1768 = _1754 & g_data_left;
    assign _3708 = _1768 ? _3707 : _3705;
    assign _1753 = ~ _1626;
    assign _3709 = _1753 ? _3708 : _3705;
    assign _3690 = _1641 ? _3689 : _1632;
    assign _3688 = _1804 ? _3553 : g_last;
    assign _3689 = _1796 ? _3688 : g_last;
    assign _3691 = _1596 ? _3690 : _3689;
    assign _3693 = _1501 ? _1964 : _3691;
    assign _209 = _3693;
    always @(posedge _326) begin
        if (_324)
            g_last <= vdd;
        else
            g_last <= _209;
    end
    assign _1637 = ~ g_last;
    assign _1634 = _214 == _1276;
    assign _1638 = _1634 ? _1637 : gnd;
    assign _3695 = _230 == _1276;
    assign _3696 = _3695 ? _1516 : g_prev;
    assign _3697 = _1596 ? _3696 : g_prev;
    assign _3699 = _1501 ? _1964 : _3697;
    assign _210 = _3699;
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
    assign _3710 = _1641 ? _3705 : _3709;
    assign _3701 = g_cnt + _4543;
    assign _3702 = g_data_left ? _3701 : g_cnt;
    assign _3703 = _1626 ? g_cnt : _3702;
    assign _3704 = _1804 ? _3703 : g_cnt;
    assign _3705 = _1796 ? _3704 : g_cnt;
    assign _3711 = _1596 ? _3710 : _3705;
    assign _3713 = _1501 ? _1235 : _3711;
    assign _211 = _3713;
    always @(posedge _326) begin
        if (_324)
            g_cnt <= _1235;
        else
            g_cnt <= _211;
    end
    assign g_data_left = g_cnt < _1766;
    assign _3552 = g_data_left ? _3551 : _3081;
    assign _3553 = _1626 ? _1638 : _3552;
    assign _3719 = _3553 == g_last;
    assign _3717 = g_run == _1136;
    assign _3718 = ~ _3717;
    assign _3720 = _3718 & _3719;
    assign _3724 = _3720 ? _3723 : _1490;
    assign _3715 = _214 == _1277;
    assign _3729 = _3715 ? _3728 : _3724;
    assign _3730 = _1804 ? _3729 : g_run;
    assign _3731 = _1796 ? _3730 : g_run;
    assign _3749 = _1596 ? _3748 : _3731;
    assign _3751 = _1501 ? _1136 : _3749;
    assign _212 = _3751;
    always @(posedge _326) begin
        if (_324)
            g_run <= _1136;
        else
            g_run <= _212;
    end
    assign _1625 = g_run == _178;
    assign _214 = host_lane1_stuff;
    assign _1620 = _214 == _2724;
    assign _1621 = ~ _1620;
    assign _1626 = _1621 & _1625;
    assign _1797 = _1626 | g_data_left;
    assign _1804 = _1797 | _1803;
    assign _3765 = _1804 ? _3764 : _1964;
    assign _3766 = _1796 ? _3765 : f_lane1_out;
    assign _1792 = _1569 == _1235;
    assign _1790 = _1534 == _1235;
    assign _1793 = _1562 ? _1792 : _1790;
    assign _1794 = _1530 ? vdd : _1793;
    assign _1795 = _234 ? _1594 : _1794;
    assign _3758 = ~ _1795;
    assign _3755 = _230 == _1277;
    assign _3752 = ~ _236;
    assign _3753 = _1503 & _3752;
    assign _3756 = _3753 & _3755;
    assign _3757 = _3756 & _1595;
    assign _3759 = _3757 & _3758;
    assign _3767 = _3759 ? _3529 : _3766;
    assign _3769 = _1611 ? _1964 : _3767;
    assign _3771 = _1785 ? _1964 : _3769;
    assign _3773 = _1501 ? _1964 : _3771;
    assign _3775 = _1499 ? _1964 : _3773;
    assign _215 = _3775;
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
    assign _3840 = _1611 ? _2724 : _3838;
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
    assign _1553 = { _2724,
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
    assign _1537 = { _2724,
                     _1536 };
    always @(posedge _326) begin
        if (_324)
            _1540 <= _1235;
        else
            _1540 <= _1537;
    end
    assign _3821 = ~ _1525;
    assign _3822 = _1560 & _3821;
    assign _3823 = _3822 ? _1569 : _1534;
    assign _3825 = _1530 ? _1235 : _3823;
    assign _3827 = _3825 + _4543;
    assign _3805 = _3799 == _1195;
    assign _1565 = _223[15:1];
    assign _1566 = { _1128,
                     _1565 };
    always @(posedge _326) begin
        if (_324)
            _1569 <= _1235;
        else
            _1569 <= _1566;
    end
    assign _3801 = { gnd,
                     _1569 };
    assign _3802 = _3801 == _3799;
    assign _3795 = { gnd,
                     _223 };
    always @(posedge _326) begin
        if (_324)
            _3798 <= _1195;
        else
            _3798 <= _3795;
    end
    assign _3790 = 17'b00000000000000001;
    assign _223 = host_lane1_div_int;
    assign _3789 = { gnd,
                     _223 };
    assign _3791 = _3789 - _3790;
    always @(posedge _326) begin
        if (_324)
            _3794 <= _1195;
        else
            _3794 <= _3791;
    end
    assign _225 = host_lane1_div_frac;
    assign _3809 = { gnd,
                     _225 };
    assign _3811 = _3810[7:0];
    assign _3812 = _3807 ? _3811 : _3783;
    assign _3813 = _3780 ? _3812 : _3783;
    assign _3815 = _1501 ? _1285 : _3813;
    assign _226 = _3815;
    always @(posedge _326) begin
        if (_324)
            _3783 <= _1285;
        else
            _3783 <= _226;
    end
    assign _3808 = { gnd,
                     _3783 };
    assign _3810 = _3808 + _3809;
    assign _3816 = _3810[8:8];
    assign _3817 = _3807 ? _3816 : _3788;
    assign _3818 = _3780 ? _3817 : _3788;
    assign _3820 = _1501 ? _1128 : _3818;
    assign _227 = _3820;
    always @(posedge _326) begin
        if (_324)
            _3788 <= _1128;
        else
            _3788 <= _227;
    end
    assign _3799 = _3788 ? _3798 : _3794;
    assign _3785 = { gnd,
                     _1534 };
    assign _3800 = _3785 == _3799;
    assign _3803 = _1562 ? _3802 : _3800;
    assign _3806 = _1530 ? _3805 : _3803;
    assign _3784 = ~ _234;
    assign _3807 = _3784 & _3806;
    assign _3829 = _3807 ? _1235 : _3827;
    assign _3779 = ~ _234;
    assign _3777 = _1525 & _1523;
    assign _688 = g_mode == _2100;
    assign _3776 = _1503 | _688;
    assign _3778 = _3776 | _3777;
    assign _3780 = _3778 & _3779;
    assign _3830 = _3780 ? _3829 : _1534;
    assign _3832 = _1501 ? _1235 : _3830;
    assign _228 = _3832;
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
    assign _3892 = _1596 ? _3891 : _3840;
    assign _1785 = _298 == _2000;
    assign _3894 = _1785 ? _2724 : _3892;
    assign _3581 = _298 == _2505;
    assign _3901 = _3581 ? _3900 : _3894;
    assign _1501 = _298 == _2001;
    assign _3907 = _1501 ? _3906 : _3901;
    assign _1498 = _298 == _1333;
    assign _1499 = _1498 | _333;
    assign _3909 = _1499 ? _2724 : _3907;
    assign _237 = _3909;
    always @(posedge _326) begin
        if (_324)
            g_mode <= _2724;
        else
            g_mode <= _237;
    end
    assign _1503 = g_mode == _1277;
    assign _1788 = _1503 & _1787;
    assign _1796 = _1788 & _1795;
    assign _1956 = _1796 & _1955;
    assign _1958 = _1956 & _1957;
    assign _1949 = ~ _660;
    assign _1948 = _1695 & _1947;
    assign _1950 = _1948 & _1949;
    assign _1959 = _1950 | _1958;
    assign _1940 = _1936 == _1277;
    assign _1938 = _1936 == _1276;
    assign _1941 = _1938 | _1940;
    assign _3910 = _1861 & _1941;
    assign _3911 = _3910 | _1959;
    assign _238 = _3911;
    assign _3913 = _238 & _3912;
    assign _3916 = _3913 ? _3915 : _3228;
    assign _239 = _3916;
    always @(posedge _326) begin
        if (_324)
            _3228 <= _2111;
        else
            _3228 <= _239;
    end
    always @* begin
        case (_3228)
        0:
            _3430 <= _3243;
        1:
            _3430 <= _3249;
        2:
            _3430 <= _3255;
        3:
            _3430 <= _3261;
        4:
            _3430 <= _3267;
        5:
            _3430 <= _3273;
        6:
            _3430 <= _3279;
        7:
            _3430 <= _3285;
        8:
            _3430 <= _3291;
        9:
            _3430 <= _3297;
        10:
            _3430 <= _3303;
        11:
            _3430 <= _3309;
        12:
            _3430 <= _3315;
        13:
            _3430 <= _3321;
        14:
            _3430 <= _3327;
        15:
            _3430 <= _3333;
        16:
            _3430 <= _3339;
        17:
            _3430 <= _3345;
        18:
            _3430 <= _3351;
        19:
            _3430 <= _3357;
        20:
            _3430 <= _3363;
        21:
            _3430 <= _3369;
        22:
            _3430 <= _3375;
        23:
            _3430 <= _3381;
        24:
            _3430 <= _3387;
        25:
            _3430 <= _3393;
        26:
            _3430 <= _3399;
        27:
            _3430 <= _3405;
        28:
            _3430 <= _3411;
        29:
            _3430 <= _3417;
        30:
            _3430 <= _3423;
        default:
            _3430 <= _3429;
        endcase
    end
    assign _3432 = _660 ? _1283 : _3430;
    assign _3522 = g_byte_0[7:1];
    assign _3523 = { _1480,
                     _3522 };
    assign _3520 = g_byte_0[6:0];
    assign _3521 = { _3520,
                     _1480 };
    assign _3524 = _242 ? _3523 : _3521;
    assign _3921 = _1676 ? _3524 : _3920;
    assign _3922 = _1667 ? _3921 : _3920;
    assign _3923 = _1652 ? _3922 : _3920;
    assign _3924 = _1489 ? _3920 : _3923;
    assign _3917 = g_data_left_0 ? _3433 : g_byte_0;
    assign _3918 = _1474 ? g_byte_0 : _3917;
    assign _3919 = _1703 ? _3918 : g_byte_0;
    assign _3920 = _1695 ? _3919 : g_byte_0;
    assign _3925 = _1444 ? _3924 : _3920;
    assign _240 = _3925;
    always @(posedge _326) begin
        if (_324)
            g_byte_0 <= _1285;
        else
            g_byte_0 <= _240;
    end
    assign _1946 = g_bitpos_0 == _1136;
    assign _1943 = ~ _1474;
    assign _1944 = _1943 & g_data_left_0;
    assign _1947 = _1944 & _1946;
    assign _3433 = _1947 ? _3432 : g_byte_0;
    assign _3434 = _3433[0:0];
    assign _3442 = { _3434,
                     _3435,
                     _3436,
                     _3437,
                     _3438,
                     _3439,
                     _3440,
                     _3441 };
    assign _242 = host_lane0_lsb_first;
    assign _3443 = _242 ? _3433 : _3442;
    assign _3444 = _3443[0:0];
    assign _3933 = g_bitpos_0 + _1490;
    assign _3934 = _1676 ? _3933 : _3931;
    assign _3935 = _1667 ? _3934 : _3931;
    assign _3936 = _1652 ? _3935 : _3931;
    assign _3937 = _1489 ? _3931 : _3936;
    assign _3927 = g_bitpos_0 + _1490;
    assign _3928 = g_data_left_0 ? _3927 : g_bitpos_0;
    assign _3929 = _1474 ? g_bitpos_0 : _3928;
    assign _3930 = _1703 ? _3929 : g_bitpos_0;
    assign _3931 = _1695 ? _3930 : g_bitpos_0;
    assign _3938 = _1444 ? _3937 : _3931;
    assign _3940 = _1349 ? _1136 : _3938;
    assign _243 = _3940;
    always @(posedge _326) begin
        if (_324)
            g_bitpos_0 <= _1136;
        else
            g_bitpos_0 <= _243;
    end
    always @* begin
        case (g_bitpos_0)
        0:
            _3452 <= _3444;
        1:
            _3452 <= _3445;
        2:
            _3452 <= _3446;
        3:
            _3452 <= _3447;
        4:
            _3452 <= _3448;
        5:
            _3452 <= _3449;
        6:
            _3452 <= _3450;
        default:
            _3452 <= _3451;
        endcase
    end
    assign _245 = host_lane0_crc_inv;
    assign _247 = host_lane0_init;
    assign _3993 = g_crc_0[30:0];
    assign _3995 = { _3993,
                     _1128 };
    assign _3986 = g_crc_0[31:31];
    assign _3987 = _1480 ^ _3986;
    assign _3989 = _3987 ? _252 : _2131;
    assign _3983 = g_crc_0[30:0];
    assign _3985 = { _3983,
                     _1128 };
    assign _3990 = _3985 ^ _3989;
    assign _3979 = g_cnt_0[5:0];
    assign _3980 = _3979 < _263;
    assign _3981 = ~ _3980;
    assign _3974 = g_cnt_0[15:6];
    assign _3976 = _3974 == _1140;
    assign _3977 = ~ _3976;
    assign _3973 = ~ _265;
    assign _3978 = _3973 | _3977;
    assign _3982 = _3978 | _3981;
    assign _3991 = _3982 ? _3990 : _3972;
    assign _3992 = _1667 ? _3991 : _3972;
    assign _249 = host_lane0_crc_width;
    assign _3950 = g_left_0 - _3099;
    assign _3951 = _3152 ? _3950 : _3948;
    assign _3952 = _1652 ? _3951 : _3948;
    assign _3953 = _1489 ? _3948 : _3952;
    assign _3944 = g_left_0 - _3099;
    assign _3945 = g_data_left_0 ? g_left_0 : _3944;
    assign _3946 = _1474 ? g_left_0 : _3945;
    assign _3947 = _1703 ? _3946 : g_left_0;
    assign _3948 = _1695 ? _3947 : g_left_0;
    assign _3954 = _1444 ? _3953 : _3948;
    assign _3955 = _3942 ? _249 : _3954;
    assign _3957 = _1349 ? _1259 : _3955;
    assign _250 = _3957;
    always @(posedge _326) begin
        if (_324)
            g_left_0 <= _1259;
        else
            g_left_0 <= _250;
    end
    assign _1701 = g_left_0 == _1259;
    assign _1702 = ~ _1701;
    assign _3150 = ~ g_data_left_0;
    assign _3149 = _1444 & _1652;
    assign _3151 = _3149 & _3150;
    assign _3152 = _3151 & _1702;
    assign _3996 = _3152 ? _3995 : _3992;
    assign _3997 = _1652 ? _3996 : _3972;
    assign _3998 = _1489 ? _3972 : _3997;
    assign _252 = host_lane0_poly;
    assign _3964 = g_crc_0[31:31];
    assign _3965 = _3454 ^ _3964;
    assign _3967 = _3965 ? _252 : _2131;
    assign _3961 = g_crc_0[30:0];
    assign _3963 = { _3961,
                     _1128 };
    assign _3968 = _3963 ^ _3967;
    assign _3958 = g_crc_0[30:0];
    assign _3960 = { _3958,
                     _1128 };
    assign _3969 = g_data_left_0 ? _3968 : _3960;
    assign _3970 = _1474 ? g_crc_0 : _3969;
    assign _3971 = _1703 ? _3970 : g_crc_0;
    assign _3972 = _1695 ? _3971 : g_crc_0;
    assign _3999 = _1444 ? _3998 : _3972;
    assign _4000 = _1349 ? _247 : _3999;
    assign _4002 = _1347 ? _2131 : _4000;
    assign _253 = _4002;
    always @(posedge _326) begin
        if (_324)
            g_crc_0 <= _2131;
        else
            g_crc_0 <= _253;
    end
    assign _3156 = g_crc_0[31:31];
    assign _3157 = _3156 ^ _245;
    assign _4018 = _4017 ? _4015 : g_lim_0;
    assign _4019 = g_len_cap_0 ? _4018 : g_lim_0;
    assign _254 = _4019;
    always @(posedge _326) begin
        if (_324)
            g_lim_0 <= _1285;
        else
            g_lim_0 <= _254;
    end
    assign _1664 = { _1285,
                     g_lim_0 };
    assign _256 = host_lane0_frame_bits;
    assign _3130 = g_sr_0[14:0];
    assign _3131 = { _3130,
                     _1480 };
    assign _4020 = _1652 ? _3131 : g_sr_0;
    assign _4021 = _1489 ? g_sr_0 : _4020;
    assign _4022 = _1444 ? _4021 : g_sr_0;
    assign _4024 = _1349 ? _1235 : _4022;
    assign _257 = _4024;
    always @(posedge _326) begin
        if (_324)
            g_sr_0 <= _1235;
        else
            g_sr_0 <= _257;
    end
    assign _4010 = g_sr_0[3:0];
    assign _259 = host_lane0_len_max;
    assign _4011 = _259 < _4010;
    assign _4012 = _4011 ? _259 : _4010;
    assign _4014 = { _1128,
                     _4012,
                     _1136 };
    assign _261 = host_lane0_skip;
    assign _4008 = { _2724,
                     _261 };
    assign _4015 = _4008 + _4014;
    assign _4016 = { _1285,
                     _4015 };
    assign _4017 = _4016 < _256;
    assign _4045 = _4017 ? _1964 : g_len_known_0;
    assign _263 = host_lane0_len_pos;
    assign _4031 = g_cnt_0[5:0];
    assign _4032 = _4031 == _263;
    assign _4027 = g_cnt_0[15:6];
    assign _4029 = _4027 == _1140;
    assign _265 = host_lane0_crc_resid;
    assign _4025 = ~ _265;
    assign _267 = host_lane0_len_en;
    assign _4026 = _267 & _4025;
    assign _4030 = _4026 & _4029;
    assign _4033 = _4030 & _4032;
    assign _4035 = _4033 ? _1964 : g_len_cap_0;
    assign _4036 = _1667 ? _4035 : g_len_cap_0;
    assign _4037 = _1652 ? _4036 : g_len_cap_0;
    assign _4038 = _1489 ? g_len_cap_0 : _4037;
    assign _4039 = _1444 ? _4038 : g_len_cap_0;
    assign _4041 = g_len_cap_0 ? _1128 : _4039;
    assign _4043 = _1349 ? _1128 : _4041;
    assign _268 = _4043;
    always @(posedge _326) begin
        if (_324)
            g_len_cap_0 <= _1128;
        else
            g_len_cap_0 <= _268;
    end
    assign _4046 = g_len_cap_0 ? _4045 : g_len_known_0;
    assign _4048 = _1349 ? _1128 : _4046;
    assign _269 = _4048;
    always @(posedge _326) begin
        if (_324)
            g_len_known_0 <= _1128;
        else
            g_len_known_0 <= _269;
    end
    assign _1665 = g_len_known_0 ? _1664 : _256;
    assign _4068 = g_cnt_0 + _4543;
    assign _4069 = _1667 ? _4068 : _4066;
    assign _1652 = ~ _1474;
    assign _4070 = _1652 ? _4069 : _4066;
    assign _4051 = _1489 ? _4050 : _1480;
    assign _4049 = _1703 ? _3454 : g_last_0;
    assign _4050 = _1695 ? _4049 : g_last_0;
    assign _4052 = _1444 ? _4051 : _4050;
    assign _4054 = _1349 ? _1964 : _4052;
    assign _270 = _4054;
    always @(posedge _326) begin
        if (_324)
            g_last_0 <= vdd;
        else
            g_last_0 <= _270;
    end
    assign _1485 = ~ g_last_0;
    assign _1482 = _275 == _1276;
    assign _1486 = _1482 ? _1485 : gnd;
    assign _4056 = _291 == _1276;
    assign _4057 = _4056 ? _1364 : g_prev_0;
    assign _4058 = _1444 ? _4057 : g_prev_0;
    assign _4060 = _1349 ? _1964 : _4058;
    assign _271 = _4060;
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
    assign _4071 = _1489 ? _4066 : _4070;
    assign _4062 = g_cnt_0 + _4543;
    assign _4063 = g_data_left_0 ? _4062 : g_cnt_0;
    assign _4064 = _1474 ? g_cnt_0 : _4063;
    assign _4065 = _1703 ? _4064 : g_cnt_0;
    assign _4066 = _1695 ? _4065 : g_cnt_0;
    assign _4072 = _1444 ? _4071 : _4066;
    assign _4074 = _1349 ? _1235 : _4072;
    assign _272 = _4074;
    always @(posedge _326) begin
        if (_324)
            g_cnt_0 <= _1235;
        else
            g_cnt_0 <= _272;
    end
    assign g_data_left_0 = g_cnt_0 < _1665;
    assign _3453 = g_data_left_0 ? _3452 : _3157;
    assign _3454 = _1474 ? _1486 : _3453;
    assign _4080 = _3454 == g_last_0;
    assign _4078 = g_run_0 == _1136;
    assign _4079 = ~ _4078;
    assign _4081 = _4079 & _4080;
    assign _4085 = _4081 ? _4084 : _1490;
    assign _4076 = _275 == _1277;
    assign _4090 = _4076 ? _4089 : _4085;
    assign _4091 = _1703 ? _4090 : g_run_0;
    assign _4092 = _1695 ? _4091 : g_run_0;
    assign _4110 = _1444 ? _4109 : _4092;
    assign _4112 = _1349 ? _1136 : _4110;
    assign _273 = _4112;
    always @(posedge _326) begin
        if (_324)
            g_run_0 <= _1136;
        else
            g_run_0 <= _273;
    end
    assign _1473 = g_run_0 == _165;
    assign _275 = host_lane0_stuff;
    assign _1468 = _275 == _2724;
    assign _1469 = ~ _1468;
    assign _1474 = _1469 & _1473;
    assign _1696 = _1474 | g_data_left_0;
    assign _1703 = _1696 | _1702;
    assign _4126 = _1703 ? _4125 : _1964;
    assign _1686 = ~ _297;
    assign _1687 = _1351 & _1686;
    assign _1695 = _1687 & _1694;
    assign _4127 = _1695 ? _4126 : f_lane0_out;
    assign _1691 = _1417 == _1235;
    assign _1689 = _1382 == _1235;
    assign _1692 = _1410 ? _1691 : _1689;
    assign _1693 = _1378 ? vdd : _1692;
    assign _1694 = _293 ? _1442 : _1693;
    assign _4119 = ~ _1694;
    assign _4116 = _291 == _1277;
    assign _4113 = ~ _297;
    assign _4114 = _1351 & _4113;
    assign _4117 = _4114 & _4116;
    assign _4118 = _4117 & _1443;
    assign _4120 = _4118 & _4119;
    assign _4128 = _4120 ? _3222 : _4127;
    assign _4130 = _1459 ? _1964 : _4128;
    assign _4132 = _1684 ? _1964 : _4130;
    assign _4134 = _1349 ? _1964 : _4132;
    assign _4136 = _1347 ? _1964 : _4134;
    assign _276 = _4136;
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
    assign _1401 = { _2724,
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
    assign _1385 = { _2724,
                     _1384 };
    always @(posedge _326) begin
        if (_324)
            _1388 <= _1235;
        else
            _1388 <= _1385;
    end
    assign _4182 = ~ _1373;
    assign _4183 = _1408 & _4182;
    assign _4184 = _4183 ? _1417 : _1382;
    assign _4186 = _1378 ? _1235 : _4184;
    assign _4188 = _4186 + _4543;
    assign _4166 = _4160 == _1195;
    assign _1413 = _282[15:1];
    assign _1414 = { _1128,
                     _1413 };
    always @(posedge _326) begin
        if (_324)
            _1417 <= _1235;
        else
            _1417 <= _1414;
    end
    assign _4162 = { gnd,
                     _1417 };
    assign _4163 = _4162 == _4160;
    assign _4156 = { gnd,
                     _282 };
    always @(posedge _326) begin
        if (_324)
            _4159 <= _1195;
        else
            _4159 <= _4156;
    end
    assign _282 = host_lane0_div_int;
    assign _4150 = { gnd,
                     _282 };
    assign _4152 = _4150 - _3790;
    always @(posedge _326) begin
        if (_324)
            _4155 <= _1195;
        else
            _4155 <= _4152;
    end
    assign _284 = host_lane0_div_frac;
    assign _4170 = { gnd,
                     _284 };
    assign _4172 = _4171[7:0];
    assign _4173 = _4168 ? _4172 : _4144;
    assign _4174 = _4141 ? _4173 : _4144;
    assign _4176 = _1349 ? _1285 : _4174;
    assign _285 = _4176;
    always @(posedge _326) begin
        if (_324)
            _4144 <= _1285;
        else
            _4144 <= _285;
    end
    assign _4169 = { gnd,
                     _4144 };
    assign _4171 = _4169 + _4170;
    assign _4177 = _4171[8:8];
    assign _4178 = _4168 ? _4177 : _4149;
    assign _4179 = _4141 ? _4178 : _4149;
    assign _4181 = _1349 ? _1128 : _4179;
    assign _286 = _4181;
    always @(posedge _326) begin
        if (_324)
            _4149 <= _1128;
        else
            _4149 <= _286;
    end
    assign _4160 = _4149 ? _4159 : _4155;
    assign _4146 = { gnd,
                     _1382 };
    assign _4161 = _4146 == _4160;
    assign _4164 = _1410 ? _4163 : _4161;
    assign _4167 = _1378 ? _4166 : _4164;
    assign _4145 = ~ _293;
    assign _4168 = _4145 & _4167;
    assign _4190 = _4168 ? _1235 : _4188;
    assign _4140 = ~ _293;
    assign _4138 = _1373 & _1371;
    assign _674 = g_mode_0 == _2100;
    assign _4137 = _1351 | _674;
    assign _4139 = _4137 | _4138;
    assign _4141 = _4139 & _4140;
    assign _4191 = _4141 ? _4190 : _1382;
    assign _4193 = _1349 ? _1235 : _4191;
    assign _287 = _4193;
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
    assign _4205 = _1459 ? _2724 : _4203;
    assign _4257 = _1444 ? _4256 : _4205;
    assign _1684 = _298 == _1463;
    assign _4259 = _1684 ? _2724 : _4257;
    assign _3942 = _298 == _2004;
    assign _4266 = _3942 ? _4265 : _4259;
    assign _1349 = _298 == _1490;
    assign _4272 = _1349 ? _4271 : _4266;
    assign _2774 = _773[90:88];
    assign _2773 = _767[90:88];
    assign _2772 = _761[90:88];
    assign _2771 = _364[90:88];
    always @* begin
        case (f_winner)
        0:
            _2775 <= _2771;
        1:
            _2775 <= _2772;
        2:
            _2775 <= _2773;
        default:
            _2775 <= _2774;
        endcase
    end
    assign _2767 = _773[87:87];
    assign _2766 = _767[87:87];
    assign _2765 = _761[87:87];
    assign _2764 = _364[87:87];
    always @* begin
        case (f_winner)
        0:
            _2768 <= _2764;
        1:
            _2768 <= _2765;
        2:
            _2768 <= _2766;
        default:
            _2768 <= _2767;
        endcase
    end
    assign _4194 = ~ _2768;
    assign _4195 = _1252 & _4194;
    assign _4197 = _4195 ? _2775 : _1136;
    assign _298 = _4197;
    assign _1346 = _298 == _1333;
    assign _1347 = _1346 | _333;
    assign _4274 = _1347 ? _2724 : _4272;
    assign _299 = _4274;
    always @(posedge _326) begin
        if (_324)
            g_mode_0 <= _2724;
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
    assign _1721 = _1682 | _1720;
    assign _3206 = _1721 | _1826;
    assign _301 = host_rx_to_tx;
    assign _3207 = _301 & _3206;
    assign _302 = _3207;
    assign _3234 = _302 | _3233;
    assign _3236 = _3234 & _3235;
    assign _4275 = _3236 ^ _3913;
    assign _4281 = _4275 ? _4280 : _303;
    always @(posedge _326) begin
        if (_324)
            _4284 <= _1259;
        else
            _4284 <= _4281;
    end
    assign _303 = _4284;
    assign _660 = _303 == _1259;
    assign _4286 = _660 ? _1283 : _3430;
    assign _1935 = _756[28:27];
    assign _1933 = _773[95:94];
    assign _1932 = _767[95:94];
    assign _1931 = _761[95:94];
    assign _1930 = _364[95:94];
    always @* begin
        case (f_winner)
        0:
            _1934 <= _1930;
        1:
            _1934 <= _1931;
        2:
            _1934 <= _1932;
        default:
            _1934 <= _1933;
        endcase
    end
    assign _1936 = _1860 ? _1935 : _1934;
    always @* begin
        case (_1936)
        0:
            _4298 <= _653;
        1:
            _4298 <= _4286;
        2:
            _4298 <= _4295;
        default:
            _4298 <= _4297;
        endcase
    end
    assign _4299 = _1861 ? _4298 : _653;
    assign _304 = _4299;
    always @(posedge _326) begin
        if (_324)
            _653 <= _1285;
        else
            _653 <= _304;
    end
    assign _654 = _653[0:0];
    assign _4310 = 8'b00001000;
    assign _4309 = 8'b00000111;
    assign _4308 = _648 - _1745;
    assign _4305 = _756[30:29];
    assign _773 = _363[511:400];
    assign _4303 = _773[99:98];
    assign _767 = _363[399:288];
    assign _4302 = _767[99:98];
    assign _4301 = _761[99:98];
    assign _4300 = _364[99:98];
    always @* begin
        case (f_winner)
        0:
            _4304 <= _4300;
        1:
            _4304 <= _4301;
        2:
            _4304 <= _4302;
        default:
            _4304 <= _4303;
        endcase
    end
    assign _4306 = _1860 ? _4305 : _4304;
    always @* begin
        case (_4306)
        0:
            _4311 <= _648;
        1:
            _4311 <= _4308;
        2:
            _4311 <= _4309;
        default:
            _4311 <= _4310;
        endcase
    end
    assign _4312 = _1861 ? _4311 : _648;
    assign _305 = _4312;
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
    assign _4327 = _604 + _1490;
    assign _4323 = _604 == _2505;
    assign _4324 = ~ _4323;
    assign _4321 = _384[0:0];
    assign _4325 = _4321 & _4324;
    assign _4328 = _4325 ? _4327 : _604;
    assign _4318 = _384[0:0];
    assign _4319 = ~ _4318;
    assign _4317 = f_chg_now[0:0];
    assign _4320 = _4317 & _4319;
    assign _4330 = _4320 ? _1490 : _4328;
    assign _4314 = _348 == _1277;
    assign _4316 = _4314 ? _1136 : _604;
    assign _4313 = _348 == _1276;
    assign _4331 = _4313 ? _4330 : _4316;
    assign _306 = _4331;
    always @(posedge _326) begin
        if (_324)
            _604 <= _1136;
        else
            _604 <= _306;
    end
    assign _606 = _604 == _2505;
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
    assign _4346 = _583 + _1490;
    assign _4342 = _583 == _2505;
    assign _4343 = ~ _4342;
    assign _4340 = _384[1:1];
    assign _4344 = _4340 & _4343;
    assign _4347 = _4344 ? _4346 : _583;
    assign _4337 = _384[1:1];
    assign _4338 = ~ _4337;
    assign _4336 = f_chg_now[1:1];
    assign _4339 = _4336 & _4338;
    assign _4349 = _4339 ? _1490 : _4347;
    assign _4333 = _348 == _1277;
    assign _4335 = _4333 ? _1136 : _583;
    assign _4332 = _348 == _1276;
    assign _4350 = _4332 ? _4349 : _4335;
    assign _307 = _4350;
    always @(posedge _326) begin
        if (_324)
            _583 <= _1136;
        else
            _583 <= _307;
    end
    assign _585 = _583 == _2505;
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
    assign _4365 = _560 + _1490;
    assign _4361 = _560 == _2505;
    assign _4362 = ~ _4361;
    assign _4359 = _384[2:2];
    assign _4363 = _4359 & _4362;
    assign _4366 = _4363 ? _4365 : _560;
    assign _4356 = _384[2:2];
    assign _4357 = ~ _4356;
    assign _4355 = f_chg_now[2:2];
    assign _4358 = _4355 & _4357;
    assign _4368 = _4358 ? _1490 : _4366;
    assign _4352 = _348 == _1277;
    assign _4354 = _4352 ? _1136 : _560;
    assign _4351 = _348 == _1276;
    assign _4369 = _4351 ? _4368 : _4354;
    assign _308 = _4369;
    always @(posedge _326) begin
        if (_324)
            _560 <= _1136;
        else
            _560 <= _308;
    end
    assign _562 = _560 == _2505;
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
    assign _4384 = _539 + _1490;
    assign _4380 = _539 == _2505;
    assign _4381 = ~ _4380;
    assign _4378 = _384[3:3];
    assign _4382 = _4378 & _4381;
    assign _4385 = _4382 ? _4384 : _539;
    assign _4375 = _384[3:3];
    assign _4376 = ~ _4375;
    assign _4374 = f_chg_now[3:3];
    assign _4377 = _4374 & _4376;
    assign _4387 = _4377 ? _1490 : _4385;
    assign _4371 = _348 == _1277;
    assign _4373 = _4371 ? _1136 : _539;
    assign _4370 = _348 == _1276;
    assign _4388 = _4370 ? _4387 : _4373;
    assign _309 = _4388;
    always @(posedge _326) begin
        if (_324)
            _539 <= _1136;
        else
            _539 <= _309;
    end
    assign _541 = _539 == _2505;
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
    assign _4403 = _514 + _1490;
    assign _4399 = _514 == _2505;
    assign _4400 = ~ _4399;
    assign _4397 = _384[4:4];
    assign _4401 = _4397 & _4400;
    assign _4404 = _4401 ? _4403 : _514;
    assign _4394 = _384[4:4];
    assign _4395 = ~ _4394;
    assign _4393 = f_chg_now[4:4];
    assign _4396 = _4393 & _4395;
    assign _4406 = _4396 ? _1490 : _4404;
    assign _4390 = _348 == _1277;
    assign _4392 = _4390 ? _1136 : _514;
    assign _4389 = _348 == _1276;
    assign _4407 = _4389 ? _4406 : _4392;
    assign _310 = _4407;
    always @(posedge _326) begin
        if (_324)
            _514 <= _1136;
        else
            _514 <= _310;
    end
    assign _516 = _514 == _2505;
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
    assign _4422 = _493 + _1490;
    assign _4418 = _493 == _2505;
    assign _4419 = ~ _4418;
    assign _4416 = _384[5:5];
    assign _4420 = _4416 & _4419;
    assign _4423 = _4420 ? _4422 : _493;
    assign _4413 = _384[5:5];
    assign _4414 = ~ _4413;
    assign _4412 = f_chg_now[5:5];
    assign _4415 = _4412 & _4414;
    assign _4425 = _4415 ? _1490 : _4423;
    assign _4409 = _348 == _1277;
    assign _4411 = _4409 ? _1136 : _493;
    assign _4408 = _348 == _1276;
    assign _4426 = _4408 ? _4425 : _4411;
    assign _311 = _4426;
    always @(posedge _326) begin
        if (_324)
            _493 <= _1136;
        else
            _493 <= _311;
    end
    assign _495 = _493 == _2505;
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
    assign _4441 = _470 + _1490;
    assign _4437 = _470 == _2505;
    assign _4438 = ~ _4437;
    assign _4435 = _384[6:6];
    assign _4439 = _4435 & _4438;
    assign _4442 = _4439 ? _4441 : _470;
    assign _4432 = _384[6:6];
    assign _4433 = ~ _4432;
    assign _4431 = f_chg_now[6:6];
    assign _4434 = _4431 & _4433;
    assign _4444 = _4434 ? _1490 : _4442;
    assign _4428 = _348 == _1277;
    assign _4430 = _4428 ? _1136 : _470;
    assign _4427 = _348 == _1276;
    assign _4445 = _4427 ? _4444 : _4430;
    assign _312 = _4445;
    always @(posedge _326) begin
        if (_324)
            _470 <= _1136;
        else
            _470 <= _312;
    end
    assign _472 = _470 == _2505;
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
    assign _4460 = _449 + _1490;
    assign _4456 = _449 == _2505;
    assign _4457 = ~ _4456;
    assign _4454 = _384[7:7];
    assign _4458 = _4454 & _4457;
    assign _4461 = _4458 ? _4460 : _449;
    assign _4451 = _384[7:7];
    assign _4452 = ~ _4451;
    assign _4450 = f_chg_now[7:7];
    assign _4453 = _4450 & _4452;
    assign _4463 = _4453 ? _1490 : _4461;
    assign _4447 = _348 == _1277;
    assign _4449 = _4447 ? _1136 : _449;
    assign _4446 = _348 == _1276;
    assign _4464 = _4446 ? _4463 : _4449;
    assign _313 = _4464;
    always @(posedge _326) begin
        if (_324)
            _449 <= _1136;
        else
            _449 <= _313;
    end
    assign _451 = _449 == _2505;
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
    assign _4467 = _415 == _1490;
    assign _4468 = _4467 ? _318 : _362;
    assign _4465 = _348 == _1276;
    assign _4469 = _4465 ? _4468 : _362;
    assign _314 = _4469;
    always @(posedge _326) begin
        if (_324)
            _362 <= _352;
        else
            _362 <= _314;
    end
    assign _429 = _415 == _1490;
    assign _430 = f_in_fetch & _429;
    assign _431 = _430 ? _318 : _362;
    assign _4472 = _415 == _1463;
    assign _4473 = _4472 ? _318 : _359;
    assign _4470 = _348 == _1276;
    assign _4474 = _4470 ? _4473 : _359;
    assign _315 = _4474;
    always @(posedge _326) begin
        if (_324)
            _359 <= _352;
        else
            _359 <= _315;
    end
    assign _425 = _415 == _1463;
    assign _426 = f_in_fetch & _425;
    assign _427 = _426 ? _318 : _359;
    assign _4477 = _415 == _2004;
    assign _4478 = _4477 ? _318 : _356;
    assign _4475 = _348 == _1276;
    assign _4479 = _4475 ? _4478 : _356;
    assign _316 = _4479;
    always @(posedge _326) begin
        if (_324)
            _356 <= _352;
        else
            _356 <= _316;
    end
    assign _421 = _415 == _2004;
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
    assign _4507 = _405 + _4543;
    assign _4503 = _405 == _1125;
    assign _4504 = ~ _4503;
    assign _4505 = _4501 & _4504;
    assign _4508 = _4505 ? _4507 : _405;
    assign _4487 = _4486[2:2];
    assign _4488 = _1861 & _4487;
    assign _4510 = _4488 ? _1235 : _4508;
    assign _4512 = _2032 ? _1235 : _4510;
    assign _319 = _4512;
    always @(posedge _326) begin
        if (_324)
            _405 <= _1235;
        else
            _405 <= _319;
    end
    assign _4524 = _402 + _4543;
    assign _4520 = _402 == _1125;
    assign _4521 = ~ _4520;
    assign _4499 = 9'b111111111;
    assign _4500 = _4492 == _4499;
    assign _4497 = 6'b111111;
    assign _4496 = _4492[5:0];
    assign _4498 = _4496 == _4497;
    assign _4491 = 9'b000000000;
    assign _4513 = 9'b000000001;
    assign _4514 = _4492 + _4513;
    assign _4516 = _2032 ? _4491 : _4514;
    assign _320 = _4516;
    always @(posedge _326) begin
        if (_324)
            _4492 <= _4491;
        else
            _4492 <= _320;
    end
    assign _4493 = _4492[2:0];
    assign _4495 = _4493 == _2505;
    assign _4489 = _756[63:62];
    always @* begin
        case (_4489)
        0:
            _4501 <= vdd;
        1:
            _4501 <= _4495;
        2:
            _4501 <= _4498;
        default:
            _4501 <= _4500;
        endcase
    end
    assign _4522 = _4501 & _4521;
    assign _4525 = _4522 ? _4524 : _402;
    assign _4517 = _4486[1:1];
    assign _4518 = _1861 & _4517;
    assign _4527 = _4518 ? _1235 : _4525;
    assign _4529 = _2032 ? _1235 : _4527;
    assign _321 = _4529;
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
    assign _4531 = _348 == _1277;
    assign _4533 = _4531 ? _1285 : _384;
    assign _4530 = _348 == _1276;
    assign _4534 = _4530 ? f_changed_all : _4533;
    assign _4536 = _2032 ? _1285 : _4534;
    assign _322 = _4536;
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
    assign f_winner = f_fire0 ? _2724 : _1070;
    always @* begin
        case (f_winner)
        0:
            _4484 <= _4480;
        1:
            _4484 <= _4481;
        2:
            _4484 <= _4482;
        default:
            _4484 <= _4483;
        endcase
    end
    assign _4486 = _1860 ? _4485 : _4484;
    assign _4537 = _4486[0:0];
    assign _1859 = _415 == _1333;
    assign f_in_fetch = _348 == _1276;
    assign _1860 = f_in_fetch & _1859;
    assign _1861 = _1860 | _1252;
    assign _4538 = _1861 & _4537;
    assign _4547 = _4538 ? _1235 : _4545;
    assign _4549 = _2032 ? _1235 : _4547;
    assign _329 = _4549;
    always @(posedge _326) begin
        if (_324)
            _399 <= _1235;
        else
            _399 <= _329;
    end
    assign _2080 = _756[33:32];
    always @* begin
        case (_2080)
        0:
            _2081 <= _399;
        1:
            _2081 <= _402;
        2:
            _2081 <= _405;
        default:
            _2081 <= _405;
        endcase
    end
    assign _2079 = _756[49:34];
    assign _2082 = _2079 < _2081;
    assign _756 = _363[63:0];
    assign _2077 = _756[31:31];
    assign _2075 = ~ _1252;
    assign _2076 = f_in_eval & _2075;
    assign _2078 = _2076 & _2077;
    assign _2083 = _2078 & _2082;
    assign _2088 = _2083 & _2087;
    assign _2096 = _2088 | f_unexp_now;
    assign f_viol_now = _2096 | f_amb_now;
    assign _4555 = f_viol_now ? _4554 : _415;
    assign _4558 = _1252 ? _4557 : _4555;
    assign _4551 = _348 == _1277;
    assign _4559 = _4551 ? _4558 : _415;
    assign _4550 = _348 == _1276;
    assign _4562 = _4550 ? _4561 : _4559;
    assign _4564 = _2032 ? _1136 : _4562;
    assign _330 = _4564;
    always @(posedge _326) begin
        if (_324)
            _415 <= _1136;
        else
            _415 <= _330;
    end
    assign _4567 = _415 == _1333;
    assign _4568 = _4567 ? _318 : _353;
    assign _4565 = _348 == _1276;
    assign _4569 = _4565 ? _4568 : _353;
    assign _331 = _4569;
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
    assign _4588 = _1252 ? _4587 : _4585;
    assign _4573 = _348 == _2100;
    assign _4575 = _4573 ? _2724 : _348;
    assign _4571 = _348 == _1277;
    assign _4589 = _4571 ? _4588 : _4575;
    assign _4570 = _348 == _1276;
    assign _4592 = _4570 ? _4591 : _4589;
    assign _333 = host_stop;
    assign _4594 = _333 ? _2724 : _4592;
    assign _4596 = _2032 ? _1276 : _4594;
    assign _334 = _4596;
    always @(posedge _326) begin
        if (_324)
            _348 <= _2724;
        else
            _348 <= _334;
    end
    assign _1310 = _348 == _2724;
    assign _336 = host_verify;
    assign _2881 = _336 & _1310;
    assign _2883 = _2881 & _2882;
    assign _4598 = _2883 ? _1964 : f_sweeping;
    assign _4608 = f_sweeping ? _4607 : _4598;
    assign _337 = _4608;
    always @(posedge _326) begin
        if (_324)
            f_sweeping <= _1128;
        else
            f_sweeping <= _337;
    end
    assign _4620 = f_sweeping ? _4619 : _4613;
    assign _338 = _4620;
    always @(posedge _326) begin
        if (_324)
            f_image_valid <= _1128;
        else
            f_image_valid <= _338;
    end
    assign _340 = host_start;
    assign _2032 = _340 & f_image_valid;
    assign _4644 = _2032 ? _1285 : _4642;
    assign _341 = _4644;
    always @(posedge _326) begin
        if (_324)
            f_pout <= _1285;
        else
            f_pout <= _341;
    end
    assign _2806 = f_pout[7:7];
    assign _343 = host_pin_src;
    assign _2802 = _343[23:21];
    always @* begin
        case (_2802)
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
    assign _2877 = { _2813,
                     _2822,
                     _2831,
                     _2840,
                     _2849,
                     _2858,
                     _2867,
                     _2876 };
    assign _4646 = _2877 & _4645;
    assign pins_out = _4646;
    assign pins_oe = _2880;
    assign st_running = _2737;
    assign st_in_entry = f_in_fetch;
    assign st_cur_loc = _1260;
    assign st_accepting = _2736;
    assign st_taken = _2734;
    assign st_taken_edge = _2731;
    assign st_viol = _2728;
    assign st_viol_kind = _2725;
    assign st_timestamp = ts_reg;
    assign st_tx_full = _1723;
    assign st_tx_empty = _660;
    assign st_rx_data = _2720;
    assign st_rx_empty = _2511;
    assign st_vlog_data = _2509;
    assign st_vlog_empty = _2124;
    assign st_cov_rdata = _2132;
    assign st_irq = _2128;
    assign st_halted_viol = _2061;
    assign st_rx_overflow = _2054;
    assign st_vlog_overflow = _2042;
    assign st_cov_overrun = _2035;
    assign st_host_err = _2017;
    assign st_host_err_cause = _2022;
    assign st_lane_active = _1973;
    assign st_image_valid = f_image_valid;
    assign st_verify_busy = f_sweeping;
    assign st_tx_collision = _1963;
    assign st_drops = _1929;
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
