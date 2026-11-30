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
    host_rec_we,
    host_rec_wdata,
    host_start_loc,
    host_recover_loc,
    host_rec_waddr,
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
    st_lane_status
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
    input host_rec_we;
    input [127:0] host_rec_wdata;
    input [5:0] host_start_loc;
    input [5:0] host_recover_loc;
    input [7:0] host_rec_waddr;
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

    wire [2:0] _458;
    wire [2:0] _488;
    wire [2:0] _489;
    wire [2:0] _461;
    wire [2:0] _460;
    wire [2:0] _462;
    wire [2:0] _463;
    wire [2:0] _490;
    wire [2:0] _492;
    wire [2:0] _494;
    wire [2:0] _1;
    reg [2:0] _459;
    wire [7:0] _673;
    wire [2:0] _644;
    wire [2:0] _618;
    wire [2:0] _619;
    wire [2:0] _645;
    wire [2:0] _647;
    wire [2:0] _649;
    wire [2:0] _2;
    reg [2:0] _615;
    wire [7:0] _661;
    wire [15:0] _674;
    wire [7:0] _764;
    wire [7:0] _770;
    wire [7:0] _771;
    wire [7:0] _766;
    wire _767;
    wire _768;
    wire _760;
    wire _757;
    wire _758;
    wire _754;
    wire _751;
    wire _752;
    wire _753;
    wire _755;
    wire _759;
    wire _761;
    wire _750;
    wire _762;
    wire _769;
    wire [7:0] _772;
    wire [7:0] _774;
    wire [7:0] _4;
    reg [7:0] _765;
    wire [7:0] _876;
    wire _872;
    wire _873;
    wire _865;
    wire _862;
    wire _863;
    wire _859;
    wire _856;
    wire _857;
    wire _858;
    wire _860;
    wire _864;
    wire _866;
    wire _749;
    wire _854;
    wire _855;
    wire _867;
    wire _874;
    wire [7:0] _877;
    wire [7:0] _879;
    wire [7:0] _5;
    reg [7:0] _870;
    wire [7:0] _1753;
    wire _1749;
    wire _1750;
    wire _1743;
    wire _1744;
    wire _1751;
    wire [7:0] _1754;
    wire [7:0] _1756;
    wire [7:0] _6;
    reg [7:0] _1747;
    wire [7:0] _1768;
    wire _1764;
    wire _1765;
    wire _1766;
    wire [7:0] _1769;
    wire [7:0] _1771;
    wire [7:0] _7;
    reg [7:0] _1762;
    wire [7:0] _1795;
    wire _1791;
    wire _1792;
    wire _1793;
    wire [7:0] _1796;
    wire _9;
    wire [7:0] _1798;
    wire [7:0] _10;
    reg [7:0] _1789;
    wire [39:0] _1799;
    wire _1832;
    wire _1834;
    wire _1812;
    wire _1830;
    wire _1835;
    wire _1837;
    wire _12;
    reg _1833;
    wire [1:0] _1846;
    wire [2:0] _1901;
    wire [2:0] _1903;
    wire [2:0] _17;
    reg [2:0] _1900;
    wire _1896;
    wire [2:0] _1886;
    wire [2:0] _1882;
    wire [2:0] _1883;
    wire [2:0] _1887;
    wire [2:0] _1879;
    wire [2:0] _1878;
    wire [2:0] _1880;
    wire [2:0] _1888;
    wire _1874;
    wire _1871;
    wire _1872;
    wire _1873;
    wire _1875;
    wire _1867;
    wire _1868;
    wire _1844;
    wire _1864;
    wire _1865;
    wire _1845;
    wire [1:0] _20;
    wire _1862;
    wire _1863;
    wire _1866;
    wire _1869;
    wire _1858;
    wire _1854;
    wire _1859;
    wire _1852;
    wire _22;
    wire _1851;
    wire _1853;
    wire _1860;
    wire _1849;
    wire _1850;
    wire _1861;
    wire _1870;
    wire _1876;
    wire [2:0] _1889;
    wire _1891;
    wire _1892;
    wire _1897;
    wire _1905;
    wire _24;
    wire _1907;
    wire _25;
    reg _1895;
    wire _1784;
    wire _1785;
    wire _1776;
    wire _1786;
    wire _1913;
    wire _1915;
    wire _27;
    reg _1911;
    wire _1759;
    wire _1920;
    wire _1922;
    wire _29;
    reg _1918;
    wire _1926;
    wire _1741;
    wire _1734;
    wire _1742;
    wire _852;
    wire _848;
    wire _853;
    wire _1923;
    wire _31;
    wire _1924;
    wire _1925;
    wire _1927;
    wire _1932;
    wire _1934;
    wire _32;
    reg _1930;
    wire _1938;
    wire _1939;
    wire _1944;
    wire _36;
    wire _1946;
    wire _1948;
    wire _37;
    reg _1942;
    wire _1977;
    wire _1979;
    wire _1975;
    wire _1981;
    wire _1982;
    wire _1983;
    wire _1950;
    wire _1984;
    wire _1986;
    wire _38;
    reg _1937;
    wire _2001;
    wire [4:0] _40;
    wire [5:0] _1994;
    wire _1995;
    wire _1996;
    wire _42;
    wire _1997;
    wire [4:0] _1989;
    wire [4:0] _1987;
    wire [4:0] _44;
    wire _1988;
    wire [4:0] _1990;
    wire [5:0] _1991;
    wire _1992;
    wire _1993;
    wire _1998;
    wire _2002;
    wire _2003;
    wire _2004;
    wire _2106;
    wire _2105;
    wire _2107;
    wire [31:0] _2104;
    wire _2098;
    wire _2096;
    wire _2094;
    wire _47;
    wire _2093;
    wire _2095;
    wire _2097;
    wire f_host_cov_we;
    wire _2100;
    wire [11:0] _2087;
    wire _2084;
    wire _2085;
    wire [11:0] _2086;
    wire _2088;
    wire [11:0] _2089;
    wire [11:0] _2090;
    wire [11:0] _2076;
    wire [11:0] _2037;
    wire [11:0] _2034;
    wire [12:0] _2031;
    wire [9:0] _2028;
    wire [12:0] _2029;
    wire [12:0] _2030;
    reg [2:0] _2005;
    wire [2:0] _48;
    reg [2:0] _2025;
    wire [12:0] _2026;
    wire [12:0] _2011;
    wire [12:0] _2010;
    wire [15:0] _2006;
    wire _2009;
    wire [12:0] _2012;
    wire [12:0] _49;
    reg [12:0] _2021;
    wire _2027;
    wire [12:0] _2032;
    wire [12:0] _2018;
    wire _2033;
    wire [11:0] _2036;
    wire [15:0] _2013;
    wire _2014;
    wire _50;
    reg _2017;
    wire [11:0] _2038;
    wire [11:0] _51;
    reg [11:0] _2077;
    wire [11:0] _2041;
    reg [1:0] _2007;
    reg [15:0] _2008;
    wire [15:0] _2039;
    wire _2040;
    wire [11:0] _2043;
    wire [11:0] _52;
    reg [11:0] _2074;
    wire _2078;
    wire _2079;
    wire [11:0] _2080;
    wire [11:0] _2071;
    wire _2081;
    wire [11:0] _2082;
    wire _2070;
    wire [11:0] _2083;
    wire [7:0] _2066;
    wire [1:0] _2061;
    wire [1:0] _2060;
    wire _2045;
    wire _2044;
    wire _2046;
    wire _53;
    reg _2059;
    wire [1:0] _2062;
    wire [6:0] _2056;
    wire [8:0] _2063;
    wire [7:0] _2054;
    wire [8:0] _2055;
    wire [8:0] _2064;
    wire _2065;
    wire [7:0] _2068;
    wire [31:0] _2091;
    wire [31:0] _55;
    wire [31:0] _2092;
    reg [31:0] _2101[0:255];
    wire [7:0] _56;
    reg [7:0] _2052;
    wire [7:0] _1780;
    wire [7:0] _57;
    reg [7:0] _1783;
    wire [7:0] _59;
    wire [7:0] _2049;
    wire _2047;
    wire _61;
    wire _1772;
    wire _2048;
    wire _62;
    reg _1775;
    wire _63;
    reg _1857;
    wire [7:0] _2053;
    wire [31:0] _2102;
    reg [31:0] _2108;
    wire [31:0] _64;
    wire _2109;
    wire _2110;
    wire [31:0] _2112;
    wire [2:0] _2485;
    wire _2486;
    wire _2487;
    wire [47:0] _2484;
    reg [47:0] _2488;
    wire _2480;
    wire _2481;
    reg [47:0] _2482;
    wire _2474;
    wire _2475;
    reg [47:0] _2476;
    wire _2468;
    wire _2469;
    reg [47:0] _2470;
    wire _2462;
    wire _2463;
    reg [47:0] _2464;
    wire _2456;
    wire _2457;
    reg [47:0] _2458;
    wire _2450;
    wire _2451;
    reg [47:0] _2452;
    wire [2:0] _2119;
    wire [2:0] _2120;
    wire [2:0] _67;
    reg [2:0] _2117;
    wire _2444;
    wire _2445;
    wire [2:0] _2411;
    wire [28:0] _2128;
    wire [28:0] _2127;
    wire [28:0] _2130;
    wire [28:0] _2131;
    wire [2:0] _2124;
    wire _2126;
    wire [28:0] _2132;
    wire [28:0] _68;
    reg [28:0] ts_hi_m1;
    wire [28:0] _2409;
    wire [2:0] _2150;
    wire _2146;
    wire _2147;
    wire _2144;
    wire _2148;
    wire [2:0] _2151;
    wire _2141;
    wire _2142;
    wire _2139;
    wire _2138;
    wire _2140;
    wire _2143;
    wire [2:0] _2153;
    wire _2134;
    wire [2:0] _2154;
    wire [2:0] _69;
    reg [2:0] _2137;
    wire _2400;
    wire [2:0] _2402;
    wire [2:0] _2171;
    wire _2167;
    wire _2168;
    wire _2165;
    wire _2169;
    wire [2:0] _2172;
    wire _2162;
    wire _2163;
    wire _2160;
    wire _2159;
    wire _2161;
    wire _2164;
    wire [2:0] _2174;
    wire _2155;
    wire [2:0] _2175;
    wire [2:0] _70;
    reg [2:0] _2158;
    wire _2397;
    wire [2:0] _2399;
    wire [2:0] _2403;
    wire [2:0] _2192;
    wire _2188;
    wire _2189;
    wire _2186;
    wire _2190;
    wire [2:0] _2193;
    wire _2183;
    wire _2184;
    wire _2181;
    wire _2180;
    wire _2182;
    wire _2185;
    wire [2:0] _2195;
    wire _2176;
    wire [2:0] _2196;
    wire [2:0] _71;
    reg [2:0] _2179;
    wire _2393;
    wire [2:0] _2395;
    wire [2:0] _2213;
    wire _2209;
    wire _2210;
    wire _2207;
    wire _2211;
    wire [2:0] _2214;
    wire _2204;
    wire _2205;
    wire _2202;
    wire _2201;
    wire _2203;
    wire _2206;
    wire [2:0] _2216;
    wire _2197;
    wire [2:0] _2217;
    wire [2:0] _72;
    reg [2:0] _2200;
    wire _2390;
    wire [2:0] _2392;
    wire [2:0] _2396;
    wire [2:0] _2404;
    wire [2:0] _2234;
    wire _2230;
    wire _2231;
    wire _2228;
    wire _2232;
    wire [2:0] _2235;
    wire _2225;
    wire _2226;
    wire _2223;
    wire _2222;
    wire _2224;
    wire _2227;
    wire [2:0] _2237;
    wire _2218;
    wire [2:0] _2238;
    wire [2:0] _73;
    reg [2:0] _2221;
    wire _2385;
    wire [2:0] _2387;
    wire [2:0] _2255;
    wire _2251;
    wire _2252;
    wire _2249;
    wire _2253;
    wire [2:0] _2256;
    wire _2246;
    wire _2247;
    wire _2244;
    wire _2243;
    wire _2245;
    wire _2248;
    wire [2:0] _2258;
    wire _2239;
    wire [2:0] _2259;
    wire [2:0] _74;
    reg [2:0] _2242;
    wire _2382;
    wire [2:0] _2384;
    wire [2:0] _2388;
    wire [2:0] _2276;
    wire _2272;
    wire _2273;
    wire _2270;
    wire _2274;
    wire [2:0] _2277;
    wire _2267;
    wire _2268;
    wire _2265;
    wire _2264;
    wire _2266;
    wire _2269;
    wire [2:0] _2279;
    wire _2260;
    wire [2:0] _2280;
    wire [2:0] _75;
    reg [2:0] _2263;
    wire _2378;
    wire [2:0] _2380;
    wire [2:0] _2297;
    wire _2293;
    wire _2294;
    wire _2291;
    wire _2295;
    wire [2:0] _2298;
    wire _2288;
    wire _2289;
    wire _2286;
    wire _2285;
    wire _2287;
    wire _2290;
    wire [2:0] _2300;
    wire _2281;
    wire [2:0] _2301;
    wire [2:0] _76;
    reg [2:0] _2284;
    wire _2375;
    wire [2:0] _2377;
    wire [2:0] _2381;
    wire [2:0] _2389;
    wire [2:0] _2405;
    wire _2370;
    wire _2369;
    wire _2371;
    wire _2367;
    wire _2366;
    wire _2368;
    wire _2372;
    wire _2363;
    wire _2362;
    wire _2364;
    wire _2360;
    wire _2359;
    wire _2361;
    wire _2365;
    wire _2373;
    wire [2:0] _2406;
    wire _2348;
    wire _2347;
    wire _2349;
    wire [2:0] _2351;
    wire _2343;
    wire _2342;
    wire _2344;
    wire [2:0] _2346;
    wire _2352;
    wire [2:0] _2353;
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
    wire _2354;
    wire [2:0] _2355;
    wire _2322;
    wire _2321;
    wire _2323;
    wire [2:0] _2325;
    wire _2317;
    wire _2316;
    wire _2318;
    wire [2:0] _2320;
    wire _2326;
    wire [2:0] _2327;
    wire _2310;
    wire _2309;
    wire _2311;
    wire [2:0] _2313;
    wire _2305;
    wire _2304;
    wire _2306;
    wire [2:0] _2308;
    wire _2314;
    wire [2:0] _2315;
    wire _2328;
    wire [2:0] _2329;
    wire _2356;
    wire [2:0] _2357;
    wire [2:0] _2358;
    wire [2:0] _2407;
    wire [2:0] _2302;
    wire _2408;
    wire [28:0] _2410;
    wire [31:0] _2412;
    wire [47:0] _2416;
    reg [47:0] _2419;
    wire [47:0] _77;
    reg [47:0] _2446;
    wire [2:0] _2439;
    wire [3:0] _1999;
    wire [3:0] _2428;
    wire [3:0] _2429;
    wire [3:0] _2427;
    wire [3:0] _2430;
    wire [3:0] _1757;
    wire _1758;
    wire _2113;
    reg _2422;
    wire _78;
    wire _2114;
    wire _2425;
    wire [3:0] _2431;
    reg [3:0] _2434;
    wire [3:0] _79;
    wire _2000;
    wire _2423;
    wire _81;
    wire _2424;
    wire [2:0] _2440;
    wire [2:0] _82;
    reg [2:0] _2437;
    reg [47:0] _2489;
    wire [4:0] _2696;
    wire _2697;
    wire _2698;
    reg [7:0] _2699;
    wire [4:0] _2690;
    wire _2691;
    wire _2692;
    reg [7:0] _2693;
    wire [4:0] _2684;
    wire _2685;
    wire _2686;
    reg [7:0] _2687;
    wire [4:0] _2678;
    wire _2679;
    wire _2680;
    reg [7:0] _2681;
    wire [4:0] _2672;
    wire _2673;
    wire _2674;
    reg [7:0] _2675;
    wire [4:0] _2666;
    wire _2667;
    wire _2668;
    reg [7:0] _2669;
    wire [4:0] _2660;
    wire _2661;
    wire _2662;
    reg [7:0] _2663;
    wire [4:0] _2654;
    wire _2655;
    wire _2656;
    reg [7:0] _2657;
    wire [4:0] _2648;
    wire _2649;
    wire _2650;
    reg [7:0] _2651;
    wire [4:0] _2642;
    wire _2643;
    wire _2644;
    reg [7:0] _2645;
    wire [4:0] _2636;
    wire _2637;
    wire _2638;
    reg [7:0] _2639;
    wire [4:0] _2630;
    wire _2631;
    wire _2632;
    reg [7:0] _2633;
    wire [4:0] _2624;
    wire _2625;
    wire _2626;
    reg [7:0] _2627;
    wire [4:0] _2618;
    wire _2619;
    wire _2620;
    reg [7:0] _2621;
    wire [4:0] _2612;
    wire _2613;
    wire _2614;
    reg [7:0] _2615;
    wire [4:0] _2606;
    wire _2607;
    wire _2608;
    reg [7:0] _2609;
    wire [4:0] _2600;
    wire _2601;
    wire _2602;
    reg [7:0] _2603;
    wire [4:0] _2594;
    wire _2595;
    wire _2596;
    reg [7:0] _2597;
    wire [4:0] _2588;
    wire _2589;
    wire _2590;
    reg [7:0] _2591;
    wire [4:0] _2582;
    wire _2583;
    wire _2584;
    reg [7:0] _2585;
    wire [4:0] _2576;
    wire _2577;
    wire _2578;
    reg [7:0] _2579;
    wire [4:0] _2570;
    wire _2571;
    wire _2572;
    reg [7:0] _2573;
    wire [4:0] _2564;
    wire _2565;
    wire _2566;
    reg [7:0] _2567;
    wire [4:0] _2558;
    wire _2559;
    wire _2560;
    reg [7:0] _2561;
    wire [4:0] _2552;
    wire _2553;
    wire _2554;
    reg [7:0] _2555;
    wire [4:0] _2546;
    wire _2547;
    wire _2548;
    reg [7:0] _2549;
    wire [4:0] _2540;
    wire _2541;
    wire _2542;
    reg [7:0] _2543;
    wire [4:0] _2534;
    wire _2535;
    wire _2536;
    reg [7:0] _2537;
    wire [4:0] _2528;
    wire _2529;
    wire _2530;
    reg [7:0] _2531;
    wire [4:0] _2522;
    wire _2523;
    wire _2524;
    reg [7:0] _2525;
    wire _2517;
    wire _2518;
    reg [7:0] _2519;
    wire [4:0] _2498;
    wire [4:0] _2499;
    wire [4:0] _85;
    reg [4:0] _2496;
    wire _2511;
    wire _2512;
    reg [7:0] _2513;
    wire [4:0] _2506;
    wire [4:0] _2507;
    wire [4:0] _86;
    reg [4:0] _2504;
    reg [7:0] _2700;
    wire [31:0] _2701;
    wire [31:0] _2702;
    wire [31:0] _90;
    reg [31:0] ts_reg;
    wire [1:0] _2704;
    wire [1:0] _2413;
    wire [1:0] _2415;
    reg [1:0] _2705;
    reg _2708;
    reg [1:0] _2711;
    reg _2714;
    wire _2715;
    wire _2716;
    wire _2717;
    wire [7:0] _2858;
    wire [7:0] _2859;
    wire [7:0] _2739;
    wire [7:0] _2737;
    wire [7:0] _2736;
    wire [7:0] _2735;
    wire [7:0] _2734;
    reg [7:0] _2738;
    wire [7:0] _2740;
    wire [7:0] _2741;
    wire [7:0] _2732;
    wire [7:0] _2733;
    wire [7:0] _2742;
    wire [7:0] _2776;
    wire [7:0] _2777;
    wire [7:0] _2779;
    wire [7:0] _2781;
    wire [7:0] _100;
    reg [7:0] f_poe;
    wire [7:0] _2860;
    wire [7:0] _103;
    wire [7:0] _4645;
    wire _2855;
    wire _2854;
    wire _2852;
    wire _2853;
    wire _2851;
    wire _2850;
    wire _2849;
    wire [2:0] _2848;
    reg _2856;
    wire _2846;
    wire _2845;
    wire _2843;
    wire _2844;
    wire _2842;
    wire _2841;
    wire _2840;
    wire [2:0] _2839;
    reg _2847;
    wire _2837;
    wire _2836;
    wire _2834;
    wire _2835;
    wire _2833;
    wire _2832;
    wire _2831;
    wire [2:0] _2830;
    reg _2838;
    wire _2828;
    wire _2827;
    wire _2825;
    wire _2826;
    wire _2824;
    wire _2823;
    wire _2822;
    wire [2:0] _2821;
    reg _2829;
    wire _2819;
    wire _2818;
    wire _2816;
    wire _2817;
    wire _2815;
    wire _2814;
    wire _2813;
    wire [2:0] _2812;
    reg _2820;
    wire _2810;
    wire _2809;
    wire _2807;
    wire _2808;
    wire _2806;
    wire _2805;
    wire _2804;
    wire [2:0] _2803;
    reg _2811;
    wire _2801;
    wire _2800;
    wire _2798;
    wire _2799;
    wire _2797;
    wire _2796;
    wire _2795;
    wire [2:0] _2794;
    reg _2802;
    wire _2792;
    wire _2791;
    wire _2789;
    wire _2790;
    wire _2788;
    wire _2787;
    wire [2:0] _4637;
    wire _4634;
    wire [1:0] _4635;
    wire [3:0] _4636;
    wire [6:0] _4638;
    wire [7:0] _4639;
    wire [7:0] _4640;
    wire _2773;
    wire _2772;
    wire _2771;
    wire _2769;
    wire _2770;
    wire _2767;
    wire _2768;
    wire _2764;
    wire _2765;
    wire _2766;
    wire _2761;
    wire _2762;
    wire _2763;
    wire _2758;
    wire _2757;
    wire _2759;
    wire _2756;
    wire _2760;
    wire [7:0] _2774;
    wire _2743;
    wire _2749;
    wire [7:0] _2775;
    wire [7:0] _4632;
    wire [7:0] _4628;
    wire [7:0] _4626;
    wire [7:0] _4625;
    wire [7:0] _4624;
    wire [7:0] _4623;
    reg [7:0] _4627;
    wire [7:0] _4629;
    wire [7:0] _4630;
    wire [7:0] _2730;
    wire [7:0] _2728;
    wire [7:0] _2727;
    wire [7:0] _2726;
    wire [7:0] _2725;
    reg [7:0] _2729;
    wire [7:0] _2731;
    wire [7:0] _4621;
    wire [7:0] _4622;
    wire [7:0] _4631;
    wire [7:0] _4633;
    wire [7:0] _4641;
    wire _2719;
    wire _2720;
    wire _2721;
    wire [7:0] _4642;
    wire [31:0] _105;
    wire [31:0] _4614;
    wire [31:0] _2975;
    wire [30:0] _2973;
    wire [31:0] _2974;
    wire [31:0] _2976;
    wire [30:0] _2970;
    wire [31:0] _2971;
    wire [30:0] _2963;
    wire [31:0] _2964;
    wire [31:0] _2966;
    wire [30:0] _2960;
    wire [31:0] _2961;
    wire [30:0] _2953;
    wire [31:0] _2954;
    wire [31:0] _2956;
    wire [30:0] _2950;
    wire [31:0] _2951;
    wire [30:0] _2943;
    wire [31:0] _2944;
    wire [31:0] _2946;
    wire [30:0] _2940;
    wire [31:0] _2941;
    wire [30:0] _2933;
    wire [31:0] _2934;
    wire [31:0] _2936;
    wire [30:0] _2930;
    wire [31:0] _2931;
    wire [30:0] _2923;
    wire [31:0] _2924;
    wire [31:0] _2926;
    wire [30:0] _2920;
    wire [31:0] _2921;
    wire [30:0] _2913;
    wire [31:0] _2914;
    wire [31:0] _2916;
    wire [30:0] _2910;
    wire [31:0] _2911;
    wire [30:0] _2903;
    wire [31:0] _2904;
    wire [31:0] _2906;
    wire [30:0] _2900;
    wire [31:0] _2901;
    wire [7:0] _2894;
    wire [7:0] _2893;
    wire [7:0] _2892;
    wire [7:0] _2891;
    wire [7:0] _2890;
    wire [7:0] _2889;
    wire [7:0] _2888;
    wire [7:0] _2887;
    wire [7:0] _2886;
    wire [7:0] _2885;
    wire [7:0] _2884;
    wire [7:0] _2883;
    wire [7:0] _2882;
    wire [7:0] _2881;
    wire [7:0] _2880;
    wire [7:0] _2879;
    wire [12:0] _2876;
    wire [12:0] _2877;
    wire [3:0] _2878;
    reg [7:0] _2895;
    wire [23:0] _2875;
    wire [31:0] _2896;
    wire _2873;
    wire _2874;
    wire [31:0] _2978;
    wire [31:0] _2868;
    wire [31:0] _2979;
    wire [31:0] _106;
    reg [31:0] _2866;
    wire [31:0] _2897;
    wire _2898;
    wire [31:0] _2907;
    wire _2908;
    wire [31:0] _2917;
    wire _2918;
    wire [31:0] _2927;
    wire _2928;
    wire [31:0] _2937;
    wire _2938;
    wire [31:0] _2947;
    wire _2948;
    wire [31:0] _2957;
    wire _2958;
    wire [31:0] _2967;
    wire _2968;
    wire [31:0] _2977;
    wire [31:0] _4615;
    wire f_sw_match;
    wire _4617;
    wire _4619;
    wire _4609;
    wire _4611;
    wire _4613;
    wire [12:0] _4602;
    wire f_sw_last;
    wire _4605;
    wire _108;
    wire _4599;
    wire _4600;
    wire _4601;
    wire _4607;
    wire _2862;
    wire [1:0] _4591;
    wire [1:0] _4587;
    wire [1:0] _1976;
    wire _4578;
    wire [1:0] _4580;
    wire _4577;
    wire [1:0] _4582;
    wire _4576;
    wire [1:0] _4584;
    wire [1:0] _4585;
    wire [7:0] _1707;
    wire _1709;
    wire _1700;
    wire [15:0] _1695;
    wire _1696;
    wire _1697;
    wire _1694;
    wire _1698;
    wire _1701;
    wire [3:0] _1691;
    wire _1693;
    wire _1702;
    wire _1689;
    wire _1685;
    wire _1686;
    wire _1683;
    wire _1687;
    wire _1690;
    wire _1681;
    reg [2:0] _1675;
    wire [15:0] _1676;
    wire _1677;
    wire _1671;
    wire _1678;
    wire _1669;
    wire _1679;
    wire _1682;
    wire [1:0] _1668;
    reg _1703;
    wire _1667;
    wire _1704;
    wire _1664;
    wire [3:0] _1662;
    reg _1663;
    wire _1665;
    wire [15:0] _1657;
    wire _1659;
    wire [16:0] _1652;
    wire [15:0] _1648;
    wire [16:0] _1649;
    wire [16:0] _1650;
    reg [16:0] _1653;
    wire _1654;
    wire _1655;
    wire [15:0] _1644;
    wire _1646;
    wire _1628;
    wire [2:0] _1630;
    wire _1625;
    wire [2:0] _1627;
    wire _1631;
    wire [2:0] _1632;
    wire _1620;
    wire [2:0] _1622;
    wire _1617;
    wire [2:0] _1619;
    wire _1623;
    wire [2:0] _1624;
    wire _1633;
    wire [2:0] _1634;
    wire _1610;
    wire [2:0] _1612;
    wire _1607;
    wire [2:0] _1609;
    wire _1613;
    wire [2:0] _1614;
    wire _1602;
    wire [2:0] _1604;
    wire [7:0] _1598;
    wire _1599;
    wire [2:0] _1601;
    wire _1605;
    wire [2:0] _1606;
    wire _1615;
    wire [2:0] _1616;
    wire _1635;
    wire [2:0] _1636;
    wire [13:0] _1597;
    wire [16:0] _1637;
    wire [111:0] _1594;
    wire [15:0] _1595;
    wire [16:0] _1596;
    wire [16:0] _1638;
    reg [16:0] _1641;
    wire [16:0] _1593;
    wire _1642;
    wire _1643;
    wire _1647;
    wire _1656;
    wire [1:0] _1589;
    reg [15:0] _1590;
    wire _1592;
    wire _1660;
    wire [7:0] _1583;
    wire _1585;
    wire _1586;
    wire _1582;
    wire _1587;
    wire [7:0] _1576;
    wire [7:0] _1574;
    wire [7:0] _1575;
    wire [7:0] _1577;
    wire _1579;
    wire _1580;
    wire _1588;
    wire _1661;
    wire _1666;
    wire _1705;
    wire _1706;
    wire _1710;
    wire f_fire3;
    wire [7:0] _1258;
    wire _1260;
    wire _1246;
    wire _1242;
    wire _1243;
    wire _1240;
    wire _1244;
    wire _1247;
    wire [3:0] _1237;
    wire _1239;
    wire _1248;
    wire _1235;
    wire _1231;
    wire _1232;
    wire _1229;
    wire _1233;
    wire _1236;
    wire _1227;
    reg [2:0] _1221;
    wire [15:0] _1222;
    wire _1223;
    wire _1217;
    wire _1224;
    wire _1215;
    wire _1225;
    wire _1228;
    wire [1:0] _1214;
    reg _1249;
    wire _1213;
    wire _1250;
    wire _1205;
    wire [3:0] _1181;
    reg _1204;
    wire _1206;
    wire [15:0] _1176;
    wire _1178;
    wire [15:0] _1167;
    wire [16:0] _1168;
    wire [16:0] _1169;
    reg [16:0] _1172;
    wire _1173;
    wire _1174;
    wire [15:0] _1163;
    wire _1165;
    wire _1129;
    wire [2:0] _1149;
    wire _1108;
    wire [2:0] _1128;
    wire _1150;
    wire [2:0] _1151;
    wire _1085;
    wire [2:0] _1105;
    wire _1064;
    wire [2:0] _1084;
    wire _1106;
    wire [2:0] _1107;
    wire _1152;
    wire [2:0] _1153;
    wire _1039;
    wire [2:0] _1059;
    wire _1018;
    wire [2:0] _1038;
    wire _1060;
    wire [2:0] _1061;
    wire _995;
    wire [2:0] _1015;
    wire [7:0] _973;
    wire _974;
    wire [2:0] _994;
    wire _1016;
    wire [2:0] _1017;
    wire _1062;
    wire [2:0] _1063;
    wire _1154;
    wire [2:0] _1155;
    wire [16:0] _1156;
    wire [111:0] _969;
    wire [15:0] _970;
    wire [16:0] _971;
    wire [16:0] _1157;
    reg [16:0] _1160;
    wire [16:0] _951;
    wire _1161;
    wire _1162;
    wire _1166;
    wire _1175;
    wire [1:0] _938;
    reg [15:0] _948;
    wire _950;
    wire _1179;
    wire [7:0] _932;
    wire _934;
    wire _935;
    wire _923;
    wire _936;
    wire [7:0] _916;
    wire [7:0] _914;
    wire [7:0] _915;
    wire [7:0] _917;
    wire _919;
    wire [127:0] _897;
    wire [2:0] _4561;
    wire [2:0] _4557;
    wire _4552;
    wire [2:0] _4554;
    wire [7:0] _1967;
    wire _1969;
    wire _1970;
    wire _1965;
    wire _1966;
    wire f_unexp_now;
    wire _2983;
    wire _2984;
    wire _2986;
    wire _2987;
    wire _2982;
    wire _2980;
    wire _2988;
    wire _109;
    reg _1962;
    wire _1963;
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
    wire [7:0] _1568;
    wire _1570;
    wire _1561;
    wire _1557;
    wire _1558;
    wire _1555;
    wire _1559;
    wire _1562;
    wire [3:0] _1552;
    wire _1554;
    wire _1563;
    wire _1550;
    wire _1546;
    wire _1547;
    wire _1544;
    wire _1548;
    wire _1551;
    wire _1542;
    reg [2:0] _1536;
    wire [15:0] _1537;
    wire _1538;
    wire _1532;
    wire _1539;
    wire _1530;
    wire _1540;
    wire _1543;
    wire [1:0] _1529;
    reg _1564;
    wire _1528;
    wire _1565;
    wire _1525;
    wire [3:0] _1523;
    reg _1524;
    wire _1526;
    wire [15:0] _1518;
    wire _1520;
    wire [15:0] _1509;
    wire [16:0] _1510;
    wire [16:0] _1511;
    reg [16:0] _1514;
    wire _1515;
    wire _1516;
    wire [15:0] _1505;
    wire _1507;
    wire _1489;
    wire [2:0] _1491;
    wire _1486;
    wire [2:0] _1488;
    wire _1492;
    wire [2:0] _1493;
    wire _1481;
    wire [2:0] _1483;
    wire _1478;
    wire [2:0] _1480;
    wire _1484;
    wire [2:0] _1485;
    wire _1494;
    wire [2:0] _1495;
    wire _1471;
    wire [2:0] _1473;
    wire _1468;
    wire [2:0] _1470;
    wire _1474;
    wire [2:0] _1475;
    wire _1463;
    wire [2:0] _1465;
    wire [7:0] _1459;
    wire _1460;
    wire [2:0] _1462;
    wire _1466;
    wire [2:0] _1467;
    wire _1476;
    wire [2:0] _1477;
    wire _1496;
    wire [2:0] _1497;
    wire [16:0] _1498;
    wire [111:0] _1455;
    wire [15:0] _1456;
    wire [16:0] _1457;
    wire [16:0] _1499;
    reg [16:0] _1502;
    wire [16:0] _1454;
    wire _1503;
    wire _1504;
    wire _1508;
    wire _1517;
    wire [1:0] _1450;
    reg [15:0] _1451;
    wire _1453;
    wire _1521;
    wire [7:0] _1444;
    wire _1446;
    wire _1447;
    wire _1443;
    wire _1448;
    wire [7:0] _1437;
    wire [7:0] _1435;
    wire [7:0] _1436;
    wire [7:0] _1438;
    wire _1440;
    wire _1441;
    wire _1449;
    wire _1522;
    wire _1527;
    wire _1566;
    wire _1567;
    wire _1571;
    wire f_fire2;
    wire [1:0] _1716;
    wire _1293;
    wire [7:0] f_chgmask3;
    wire f_valid3;
    wire [7:0] _1283;
    wire [7:0] f_chgmask2;
    wire f_valid2;
    wire [7:0] _1277;
    wire [7:0] _1271;
    wire [7:0] f_chgmask0;
    wire [7:0] _1265;
    wire [7:0] f_watch;
    wire [7:0] _1266;
    wire [7:0] _1272;
    wire [7:0] _1278;
    wire [7:0] f_relevant;
    wire [7:0] _1285;
    wire _1287;
    wire _1288;
    wire f_amb_now;
    wire _1290;
    wire _1294;
    wire [7:0] _1256;
    wire [7:0] _2993;
    wire [7:0] _2994;
    wire _2990;
    wire [7:0] _2992;
    wire _2989;
    wire [7:0] _2995;
    wire [7:0] _2997;
    wire [7:0] _110;
    reg [7:0] _1255;
    wire [7:0] f_multi_eff;
    wire [7:0] _1429;
    wire _1431;
    wire _1422;
    wire _1418;
    wire _1419;
    wire _1416;
    wire _1420;
    wire _1423;
    wire [3:0] _1413;
    wire _1415;
    wire _1424;
    wire _1411;
    wire _1407;
    wire _1408;
    wire _1405;
    wire _1409;
    wire _1412;
    wire _1403;
    reg [2:0] _1397;
    wire [15:0] _1398;
    wire _1399;
    wire _1393;
    wire _1400;
    wire _1391;
    wire _1401;
    wire _1404;
    wire [1:0] _1390;
    reg _1425;
    wire [1:0] _112;
    wire [1:0] _2998;
    wire [1:0] _113;
    reg [1:0] _1210;
    wire _1212;
    wire _1389;
    wire _1426;
    wire _1386;
    wire _3002;
    wire _3000;
    wire _3003;
    wire _3005;
    wire _3007;
    wire _114;
    reg _660;
    wire [15:0] _3014;
    wire [15:0] _3015;
    wire _3017;
    wire _3008;
    wire _3018;
    wire _3020;
    wire _3021;
    wire _3022;
    wire _3023;
    wire _3025;
    wire _3027;
    wire _115;
    reg _657;
    wire [15:0] _117;
    wire [15:0] _119;
    wire [15:0] _3065;
    wire [15:0] _3066;
    wire [15:0] _3067;
    wire _3069;
    wire _3040;
    wire _3041;
    wire _3043;
    wire _3044;
    wire _3045;
    wire _3046;
    wire _3048;
    wire _120;
    reg g_crc_bad;
    wire _3042;
    wire _3059;
    wire [5:0] _3057;
    wire _3058;
    wire _3060;
    wire _3061;
    wire _3062;
    wire _3063;
    wire _3064;
    wire _3052;
    wire _3050;
    wire _3049;
    wire _3051;
    wire _3053;
    wire _121;
    reg g_resid_chk;
    wire _3070;
    wire _3072;
    wire _3074;
    wire _122;
    reg _654;
    wire _3078;
    wire _3076;
    wire _3079;
    wire _3081;
    wire _3083;
    wire _123;
    reg _672;
    wire [15:0] _3090;
    wire [15:0] _3091;
    wire _3093;
    wire _3084;
    wire _3094;
    wire _3096;
    wire _3097;
    wire _3098;
    wire _3099;
    wire _3101;
    wire _3103;
    wire _124;
    reg _669;
    wire [15:0] _126;
    wire [15:0] _128;
    wire [15:0] _3141;
    wire [15:0] _3142;
    wire [15:0] _3143;
    wire _3145;
    wire _3116;
    wire _3117;
    wire _3119;
    wire _3120;
    wire _3121;
    wire _3122;
    wire _3124;
    wire _129;
    reg g_crc_bad_0;
    wire _3118;
    wire _3135;
    wire _3134;
    wire _3136;
    wire _3137;
    wire _3138;
    wire _3139;
    wire _3140;
    wire _3128;
    wire _3126;
    wire _3125;
    wire _3127;
    wire _3129;
    wire _130;
    reg g_resid_chk_0;
    wire _3146;
    wire _3148;
    wire _3150;
    wire _131;
    reg _666;
    wire [7:0] _133;
    wire [6:0] _1202;
    wire [6:0] _1201;
    wire _1203;
    wire [15:0] _1198;
    wire _3155;
    wire _3154;
    wire _3156;
    wire _3153;
    wire _3157;
    wire _3152;
    wire _3158;
    wire [14:0] _3151;
    wire [15:0] _3159;
    wire [15:0] _134;
    reg [15:0] _1199;
    wire _1200;
    wire [5:0] _745;
    wire [5:0] _3176;
    wire [5:0] _3172;
    wire [5:0] _3170;
    wire [5:0] _3173;
    wire _2491;
    wire _2500;
    wire _136;
    wire _2501;
    wire _2492;
    wire _3166;
    wire _3162;
    wire _3160;
    wire _3161;
    wire _3163;
    wire _3167;
    wire f_rx_push;
    wire _2493;
    wire _3168;
    wire [5:0] _3174;
    reg [5:0] _3177;
    wire [5:0] _138;
    wire _746;
    wire _1194;
    wire [6:0] _4254;
    wire [7:0] _4255;
    wire _4252;
    wire _4251;
    wire _4250;
    wire _4249;
    wire _4248;
    wire _4247;
    wire _4246;
    wire _4245;
    wire [7:0] _4253;
    wire [5:0] _4237;
    wire [5:0] _4235;
    wire [5:0] _4238;
    wire _748;
    wire _3193;
    wire _3190;
    wire _140;
    wire _3191;
    wire _739;
    wire [2:0] _733;
    wire _728;
    wire g_tx_bit;
    wire _729;
    wire _730;
    wire _731;
    wire [2:0] _734;
    wire _736;
    wire _737;
    wire _708;
    wire _738;
    wire _740;
    reg _743;
    wire _704;
    wire [5:0] _695;
    wire _696;
    wire _697;
    wire [9:0] _691;
    wire _693;
    wire _694;
    wire _698;
    wire _4225;
    wire _4226;
    wire [1:0] _4229;
    wire _4218;
    wire _4219;
    wire _4220;
    wire _4221;
    wire [1:0] _4223;
    wire [2:0] _4204;
    wire [2:0] _4201;
    wire _4197;
    wire _4195;
    wire _4196;
    wire _4198;
    wire [2:0] _4202;
    wire _4193;
    wire [2:0] _4205;
    wire _4206;
    wire [2:0] _4187;
    wire _4183;
    wire _4181;
    wire _4182;
    wire _4184;
    wire [2:0] _4188;
    wire _4179;
    wire [2:0] _4190;
    wire _4191;
    wire _4207;
    wire _4208;
    wire _4209;
    wire _4175;
    wire _4173;
    wire _4176;
    wire [15:0] _4168;
    wire _4169;
    wire _4166;
    wire _4170;
    wire _4164;
    wire _4165;
    wire _4171;
    wire _4177;
    wire _4210;
    wire [1:0] _4212;
    wire [1:0] _4214;
    wire [1:0] _4160;
    wire _4156;
    wire [1:0] _4158;
    wire [1:0] _4161;
    wire _3413;
    wire _3414;
    wire _141;
    reg _3180;
    wire _4082;
    wire _4080;
    wire _4081;
    reg _4083;
    wire [2:0] _143;
    wire [2:0] _4064;
    wire [2:0] _4065;
    wire [2:0] _4060;
    wire _4056;
    wire _4054;
    wire _4055;
    wire _4057;
    wire [2:0] _4061;
    wire _4052;
    wire [2:0] _4066;
    wire [2:0] _4067;
    wire [2:0] _4046;
    wire [2:0] _4047;
    wire [2:0] _4042;
    wire _3409;
    wire _3408;
    wire _3407;
    wire _3406;
    wire _3405;
    wire _3404;
    wire _3403;
    wire _3399;
    wire _3398;
    wire _3397;
    wire _3396;
    wire _3395;
    wire _3394;
    wire _3393;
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
    wire _3235;
    wire _3236;
    reg [7:0] _3237;
    wire _3229;
    wire _3230;
    reg [7:0] _3231;
    wire _3223;
    wire _3224;
    reg [7:0] _3225;
    wire _3217;
    wire _3218;
    reg [7:0] _3219;
    wire _3211;
    wire _3212;
    reg [7:0] _3213;
    wire _3205;
    wire _3206;
    reg [7:0] _3207;
    wire [4:0] _3416;
    wire [4:0] _3417;
    wire [4:0] _144;
    reg [4:0] _3197;
    wire _3199;
    wire _3200;
    wire [7:0] _3483;
    wire [7:0] _3434;
    wire [7:0] _3432;
    wire [7:0] _3435;
    wire [7:0] _145;
    reg [7:0] _3422;
    wire [7:0] _3431;
    wire [7:0] _3476;
    wire [7:0] _3443;
    wire [7:0] _3441;
    wire [7:0] _3444;
    wire [7:0] _146;
    reg [7:0] _3440;
    wire [6:0] _3461;
    wire [7:0] _3462;
    wire [6:0] _3459;
    wire _3457;
    wire _3456;
    wire _3455;
    wire _3454;
    wire _3453;
    wire _3452;
    wire _3451;
    wire _3450;
    wire [2:0] _3448;
    wire [2:0] _3447;
    wire [2:0] _3446;
    wire [2:0] _3445;
    reg [2:0] _3449;
    reg _3458;
    wire [7:0] _3460;
    reg [7:0] _3463;
    wire [7:0] _3464;
    wire [7:0] _147;
    reg [7:0] _1193;
    wire _3442;
    wire _3468;
    wire _3436;
    wire _3437;
    wire _3466;
    wire [1:0] _1724;
    wire [1:0] _1723;
    wire [1:0] _1722;
    wire [1:0] _1721;
    reg [1:0] _1725;
    wire [1:0] _1727;
    wire _1729;
    wire _1730;
    reg f_eng_push;
    wire _1739;
    wire _1736;
    wire _1737;
    wire _1735;
    wire _1738;
    wire _1740;
    wire _3469;
    wire _148;
    reg _882;
    wire [7:0] _3475;
    wire _3433;
    wire _3473;
    wire _842;
    wire [2:0] _836;
    wire _831;
    wire g_tx_bit_0;
    wire _832;
    wire _833;
    wire _834;
    wire [2:0] _837;
    wire _839;
    wire _840;
    wire _811;
    wire _841;
    wire _843;
    reg _846;
    wire _807;
    wire _808;
    wire _847;
    wire _3418;
    wire _3419;
    wire _3471;
    wire _3474;
    wire _149;
    reg _777;
    wire _850;
    wire _849;
    wire _851;
    wire [7:0] _3477;
    wire [7:0] _3484;
    wire [7:0] _150;
    wire [7:0] _151;
    wire [7:0] _153;
    wire [7:0] _3187;
    reg [7:0] _3201;
    wire [4:0] _3873;
    wire _3870;
    wire _1827;
    wire _812;
    wire _3860;
    wire _3861;
    wire [1:0] _3864;
    wire _3853;
    wire _3854;
    wire _3855;
    wire _3856;
    wire [1:0] _3858;
    wire [2:0] _3839;
    wire [2:0] _3836;
    wire _3832;
    wire _3830;
    wire _3831;
    wire _3833;
    wire [2:0] _3837;
    wire _3828;
    wire [2:0] _3840;
    wire _3841;
    wire [2:0] _3822;
    wire _3818;
    wire _3816;
    wire _3817;
    wire _3819;
    wire [2:0] _3823;
    wire _3814;
    wire [2:0] _3825;
    wire _3826;
    wire _3842;
    wire _3843;
    wire _3844;
    wire _3810;
    wire _3808;
    wire _3811;
    wire [15:0] _3803;
    wire _3804;
    wire _3801;
    wire _3805;
    wire _3799;
    wire _3800;
    wire _3806;
    wire _3812;
    wire _3845;
    wire [1:0] _3847;
    wire [1:0] _3849;
    wire [1:0] _3795;
    wire _3791;
    wire [1:0] _3793;
    wire [1:0] _3796;
    wire _3512;
    wire _3513;
    wire _154;
    reg _3487;
    wire _3721;
    wire _3719;
    wire _3720;
    reg _3722;
    wire [2:0] _156;
    wire [2:0] _3703;
    wire [2:0] _3704;
    wire [2:0] _3699;
    wire _3695;
    wire _3693;
    wire _3694;
    wire _3696;
    wire [2:0] _3700;
    wire _3691;
    wire [2:0] _3705;
    wire [2:0] _3706;
    wire [2:0] _3685;
    wire [2:0] _3686;
    wire [2:0] _3681;
    wire _3508;
    wire _3507;
    wire _3506;
    wire _3505;
    wire _3504;
    wire _3503;
    wire _3502;
    wire _3498;
    wire _3497;
    wire _3496;
    wire _3495;
    wire _3494;
    wire _3493;
    wire _3492;
    wire [7:0] _3489;
    wire [6:0] _3428;
    wire [7:0] _3429;
    wire [6:0] _3426;
    wire [7:0] _3427;
    wire [7:0] _3430;
    wire [7:0] _3518;
    wire [7:0] _3519;
    wire [7:0] _3520;
    wire [7:0] _3521;
    wire [7:0] _3514;
    wire [7:0] _3515;
    wire [7:0] _3516;
    wire [7:0] _3517;
    wire [7:0] _3522;
    wire [7:0] _157;
    reg [7:0] g_byte;
    wire _1824;
    wire _1821;
    wire _1822;
    wire _1825;
    wire [7:0] _3490;
    wire _3491;
    wire [7:0] _3499;
    wire _159;
    wire [7:0] _3500;
    wire _3501;
    wire [2:0] _3530;
    wire [5:0] _798;
    wire _799;
    wire _800;
    wire [9:0] _794;
    wire _796;
    wire _797;
    wire _801;
    wire _802;
    wire [2:0] _3531;
    wire [2:0] _3532;
    wire [2:0] _3533;
    wire [2:0] _3534;
    wire [2:0] _3524;
    wire [2:0] _3525;
    wire [2:0] _3526;
    wire [2:0] _3527;
    wire [2:0] _3528;
    wire [2:0] _3535;
    wire [2:0] _3537;
    wire [2:0] _160;
    reg [2:0] g_bitpos;
    reg _3509;
    wire _162;
    wire [31:0] _164;
    wire [30:0] _3590;
    wire [31:0] _3592;
    wire _3583;
    wire _3584;
    wire [31:0] _3586;
    wire [30:0] _3580;
    wire [31:0] _3582;
    wire [31:0] _3587;
    wire [5:0] _3576;
    wire _3577;
    wire _3578;
    wire [9:0] _3571;
    wire _3573;
    wire _3574;
    wire _3570;
    wire _3575;
    wire _3579;
    wire [31:0] _3588;
    wire [31:0] _3589;
    wire [5:0] _166;
    wire [5:0] _3547;
    wire [5:0] _3548;
    wire [5:0] _3549;
    wire [5:0] _3550;
    wire [5:0] _3541;
    wire [5:0] _3542;
    wire [5:0] _3543;
    wire [5:0] _3544;
    wire [5:0] _3545;
    wire [5:0] _3551;
    wire [5:0] _3552;
    wire [5:0] _3554;
    wire [5:0] _167;
    reg [5:0] g_left;
    wire _827;
    wire _828;
    wire _3032;
    wire _3031;
    wire _3033;
    wire _3034;
    wire [31:0] _3593;
    wire [31:0] _3594;
    wire [31:0] _3595;
    wire [31:0] _169;
    wire _3561;
    wire _3562;
    wire [31:0] _3564;
    wire [30:0] _3558;
    wire [31:0] _3560;
    wire [31:0] _3565;
    wire [30:0] _3555;
    wire [31:0] _3557;
    wire [31:0] _3566;
    wire [31:0] _3567;
    wire [31:0] _3568;
    wire [31:0] _3569;
    wire [31:0] _3596;
    wire [31:0] _3597;
    wire [31:0] _3599;
    wire [31:0] _170;
    reg [31:0] g_crc;
    wire _3038;
    wire _3039;
    wire [7:0] _3615;
    wire [7:0] _3616;
    wire [7:0] _171;
    reg [7:0] g_lim;
    wire [15:0] _790;
    wire [15:0] _173;
    wire [14:0] _3012;
    wire [15:0] _3013;
    wire [15:0] _3617;
    wire [15:0] _3618;
    wire [15:0] _3619;
    wire [15:0] _3621;
    wire [15:0] _174;
    reg [15:0] g_sr;
    wire [3:0] _3607;
    wire [3:0] _176;
    wire _3608;
    wire [3:0] _3609;
    wire [7:0] _3611;
    wire [5:0] _178;
    wire [7:0] _3605;
    wire [7:0] _3612;
    wire [15:0] _3613;
    wire _3614;
    wire _3642;
    wire [5:0] _180;
    wire [5:0] _3628;
    wire _3629;
    wire [9:0] _3624;
    wire _3626;
    wire _182;
    wire _3622;
    wire _184;
    wire _3623;
    wire _3627;
    wire _3630;
    wire _3632;
    wire _3633;
    wire _3634;
    wire _3635;
    wire _3636;
    wire _3638;
    wire _3640;
    wire _185;
    reg g_len_cap;
    wire _3643;
    wire _3645;
    wire _186;
    reg g_len_known;
    wire [15:0] _791;
    wire [15:0] _3665;
    wire _779;
    wire _793;
    wire [15:0] _3666;
    wire _778;
    wire [15:0] _3667;
    wire _3648;
    wire _3646;
    wire _3647;
    wire _3649;
    wire _3651;
    wire _187;
    reg g_last;
    wire _638;
    wire _635;
    wire _639;
    wire _3653;
    wire _3654;
    wire _3655;
    wire _3657;
    wire _188;
    reg g_prev;
    wire _632;
    wire _629;
    wire _633;
    wire _640;
    wire _641;
    wire _642;
    wire [15:0] _3668;
    wire [15:0] _3659;
    wire [15:0] _3660;
    wire [15:0] _3661;
    wire [15:0] _3662;
    wire [15:0] _3663;
    wire [15:0] _3669;
    wire [15:0] _3671;
    wire [15:0] _189;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _3510;
    wire _3511;
    wire _3677;
    wire _3675;
    wire _3676;
    wire _3678;
    wire [2:0] _3682;
    wire _3673;
    wire [2:0] _3687;
    wire [2:0] _3688;
    wire [2:0] _3689;
    wire [2:0] _3707;
    wire [2:0] _3709;
    wire [2:0] _190;
    reg [2:0] g_run;
    wire _626;
    wire [1:0] _192;
    wire _621;
    wire _622;
    wire _627;
    wire _822;
    wire _829;
    wire _3723;
    wire _3724;
    wire _817;
    wire _815;
    wire _818;
    wire _819;
    wire _820;
    wire _3716;
    wire _3713;
    wire _3710;
    wire _3711;
    wire _3714;
    wire _3715;
    wire _3717;
    wire _3725;
    wire _3727;
    wire _3729;
    wire _3731;
    wire _3733;
    wire _193;
    reg f_lane1_out;
    wire _610;
    wire _611;
    wire _604;
    wire _605;
    wire _601;
    wire _195;
    wire _598;
    wire _599;
    wire _600;
    wire _602;
    wire _606;
    wire _607;
    wire _612;
    wire [1:0] _3798;
    wire _593;
    wire _594;
    reg _590;
    wire _591;
    wire _583;
    wire _582;
    wire _581;
    wire _580;
    wire _579;
    wire _578;
    wire _577;
    wire _576;
    wire [2:0] _197;
    reg _584;
    reg _587;
    wire _592;
    wire _199;
    wire _595;
    wire _574;
    wire _571;
    wire _564;
    wire _562;
    wire [13:0] _553;
    wire [15:0] _554;
    wire [14:0] _550;
    wire [15:0] _551;
    wire [15:0] _555;
    wire [14:0] _547;
    wire [15:0] _548;
    wire _545;
    wire [15:0] _556;
    reg [15:0] _559;
    wire _560;
    wire [13:0] _537;
    wire [15:0] _538;
    reg [15:0] _541;
    wire _3779;
    wire _3780;
    wire [15:0] _3781;
    wire [15:0] _3783;
    wire [15:0] _3785;
    wire _3763;
    wire [14:0] _566;
    wire [15:0] _567;
    reg [15:0] _570;
    wire [16:0] _3759;
    wire _3760;
    wire [16:0] _3753;
    reg [16:0] _3756;
    wire [16:0] _3748;
    wire [15:0] _201;
    wire [16:0] _3747;
    wire [16:0] _3749;
    reg [16:0] _3752;
    wire [7:0] _203;
    wire [8:0] _3767;
    wire [7:0] _3769;
    wire [7:0] _3770;
    wire [7:0] _3771;
    wire [7:0] _3773;
    wire [7:0] _204;
    reg [7:0] _3741;
    wire [8:0] _3766;
    wire [8:0] _3768;
    wire _3774;
    wire _3775;
    wire _3776;
    wire _3778;
    wire _205;
    reg _3746;
    wire [16:0] _3757;
    wire [16:0] _3743;
    wire _3758;
    wire _3761;
    wire _3764;
    wire _3742;
    wire _3765;
    wire [15:0] _3787;
    wire _3737;
    wire _3735;
    wire _651;
    wire _3734;
    wire _3736;
    wire _3738;
    wire [15:0] _3788;
    wire [15:0] _3790;
    wire [15:0] _206;
    reg [15:0] _535;
    wire _542;
    wire _543;
    wire _532;
    wire _544;
    wire _561;
    wire _563;
    wire _572;
    wire [1:0] _208;
    wire _528;
    wire _529;
    wire _526;
    wire _530;
    wire _523;
    reg _520;
    wire _513;
    wire _512;
    wire _511;
    wire _510;
    wire _509;
    wire _508;
    wire _507;
    wire _506;
    wire [2:0] _210;
    reg _514;
    reg _517;
    wire _521;
    wire _522;
    wire _524;
    wire _531;
    wire _575;
    wire _212;
    wire _596;
    wire _214;
    wire _505;
    wire _597;
    wire [1:0] _3850;
    wire _810;
    wire [1:0] _3852;
    wire _3539;
    wire [1:0] _3859;
    wire _499;
    wire [1:0] _3865;
    wire _496;
    wire _497;
    wire [1:0] _3867;
    wire [1:0] _215;
    reg [1:0] g_mode;
    wire _504;
    wire _813;
    wire _821;
    wire _1826;
    wire _1828;
    wire _1819;
    wire _1818;
    wire _1820;
    wire _1829;
    wire _1810;
    wire _1808;
    wire _1811;
    wire _3868;
    wire _3869;
    wire _216;
    wire _3871;
    wire [4:0] _3874;
    wire [4:0] _217;
    reg [4:0] _3186;
    reg [7:0] _3388;
    wire [7:0] _3390;
    wire [6:0] _3480;
    wire [7:0] _3481;
    wire [6:0] _3478;
    wire [7:0] _3479;
    wire [7:0] _3482;
    wire [7:0] _3879;
    wire [7:0] _3880;
    wire [7:0] _3881;
    wire [7:0] _3882;
    wire [7:0] _3875;
    wire [7:0] _3876;
    wire [7:0] _3877;
    wire [7:0] _3878;
    wire [7:0] _3883;
    wire [7:0] _218;
    reg [7:0] g_byte_0;
    wire _1816;
    wire _1813;
    wire _1814;
    wire _1817;
    wire [7:0] _3391;
    wire _3392;
    wire [7:0] _3400;
    wire _220;
    wire [7:0] _3401;
    wire _3402;
    wire [2:0] _3891;
    wire [2:0] _3892;
    wire [2:0] _3893;
    wire [2:0] _3894;
    wire [2:0] _3895;
    wire [2:0] _3885;
    wire [2:0] _3886;
    wire [2:0] _3887;
    wire [2:0] _3888;
    wire [2:0] _3889;
    wire [2:0] _3896;
    wire [2:0] _3898;
    wire [2:0] _221;
    reg [2:0] g_bitpos_0;
    reg _3410;
    wire _223;
    wire [31:0] _225;
    wire [30:0] _3951;
    wire [31:0] _3953;
    wire _3944;
    wire _3945;
    wire [31:0] _3947;
    wire [30:0] _3941;
    wire [31:0] _3943;
    wire [31:0] _3948;
    wire [5:0] _3937;
    wire _3938;
    wire _3939;
    wire [9:0] _3932;
    wire _3934;
    wire _3935;
    wire _3931;
    wire _3936;
    wire _3940;
    wire [31:0] _3949;
    wire [31:0] _3950;
    wire [5:0] _227;
    wire [5:0] _3908;
    wire [5:0] _3909;
    wire [5:0] _3910;
    wire [5:0] _3911;
    wire [5:0] _3902;
    wire [5:0] _3903;
    wire [5:0] _3904;
    wire [5:0] _3905;
    wire [5:0] _3906;
    wire [5:0] _3912;
    wire [5:0] _3913;
    wire [5:0] _3915;
    wire [5:0] _228;
    reg [5:0] g_left_0;
    wire _724;
    wire _725;
    wire _3108;
    wire _3107;
    wire _3109;
    wire _3110;
    wire [31:0] _3954;
    wire [31:0] _3955;
    wire [31:0] _3956;
    wire [31:0] _230;
    wire _3922;
    wire _3923;
    wire [31:0] _3925;
    wire [30:0] _3919;
    wire [31:0] _3921;
    wire [31:0] _3926;
    wire [30:0] _3916;
    wire [31:0] _3918;
    wire [31:0] _3927;
    wire [31:0] _3928;
    wire [31:0] _3929;
    wire [31:0] _3930;
    wire [31:0] _3957;
    wire [31:0] _3958;
    wire [31:0] _3960;
    wire [31:0] _231;
    reg [31:0] g_crc_0;
    wire _3114;
    wire _3115;
    wire [7:0] _3976;
    wire [7:0] _3977;
    wire [7:0] _232;
    reg [7:0] g_lim_0;
    wire [15:0] _687;
    wire [15:0] _234;
    wire [14:0] _3088;
    wire [15:0] _3089;
    wire [15:0] _3978;
    wire [15:0] _3979;
    wire [15:0] _3980;
    wire [15:0] _3982;
    wire [15:0] _235;
    reg [15:0] g_sr_0;
    wire [3:0] _3968;
    wire [3:0] _237;
    wire _3969;
    wire [3:0] _3970;
    wire [7:0] _3972;
    wire [5:0] _239;
    wire [7:0] _3966;
    wire [7:0] _3973;
    wire [15:0] _3974;
    wire _3975;
    wire _4003;
    wire [5:0] _241;
    wire [5:0] _3989;
    wire _3990;
    wire [9:0] _3985;
    wire _3987;
    wire _243;
    wire _3983;
    wire _245;
    wire _3984;
    wire _3988;
    wire _3991;
    wire _3993;
    wire _3994;
    wire _3995;
    wire _3996;
    wire _3997;
    wire _3999;
    wire _4001;
    wire _246;
    reg g_len_cap_0;
    wire _4004;
    wire _4006;
    wire _247;
    reg g_len_known_0;
    wire [15:0] _688;
    wire [15:0] _4026;
    wire [15:0] _4027;
    wire _675;
    wire [15:0] _4028;
    wire _4009;
    wire _4007;
    wire _4008;
    wire _4010;
    wire _4012;
    wire _248;
    reg g_last_0;
    wire _483;
    wire _479;
    wire _484;
    wire _4014;
    wire _4015;
    wire _4016;
    wire _4018;
    wire _249;
    reg g_prev_0;
    wire _476;
    wire _473;
    wire _477;
    wire _485;
    wire _486;
    wire _487;
    wire [15:0] _4029;
    wire [15:0] _4020;
    wire [15:0] _4021;
    wire [15:0] _4022;
    wire [15:0] _4023;
    wire [15:0] _4024;
    wire [15:0] _4030;
    wire [15:0] _4032;
    wire [15:0] _250;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _3411;
    wire _3412;
    wire _4038;
    wire _4036;
    wire _4037;
    wire _4039;
    wire [2:0] _4043;
    wire _4034;
    wire [2:0] _4048;
    wire [2:0] _4049;
    wire [2:0] _4050;
    wire [2:0] _4068;
    wire [2:0] _4070;
    wire [2:0] _251;
    reg [2:0] g_run_0;
    wire _470;
    wire [1:0] _253;
    wire _465;
    wire _466;
    wire _471;
    wire _719;
    wire _726;
    wire _4084;
    wire _709;
    wire _710;
    wire _718;
    wire _4085;
    wire _714;
    wire _712;
    wire _715;
    wire _716;
    wire _717;
    wire _4077;
    wire _4074;
    wire _4071;
    wire _4072;
    wire _4075;
    wire _4076;
    wire _4078;
    wire _4086;
    wire _4088;
    wire _4090;
    wire _4092;
    wire _4094;
    wire _254;
    reg f_lane0_out;
    wire _454;
    wire _455;
    wire _437;
    wire _438;
    reg _434;
    wire _435;
    wire _427;
    wire _426;
    wire _425;
    wire _424;
    wire _423;
    wire _422;
    wire _421;
    wire _420;
    wire [2:0] _256;
    reg _428;
    reg _431;
    wire _436;
    wire _258;
    wire _439;
    wire _418;
    wire _415;
    wire _408;
    wire _406;
    wire [13:0] _397;
    wire [15:0] _398;
    wire [14:0] _394;
    wire [15:0] _395;
    wire [15:0] _399;
    wire [14:0] _391;
    wire [15:0] _392;
    wire _389;
    wire [15:0] _400;
    reg [15:0] _403;
    wire _404;
    wire [13:0] _381;
    wire [15:0] _382;
    reg [15:0] _385;
    wire _4140;
    wire _4141;
    wire [15:0] _4142;
    wire [15:0] _4144;
    wire [15:0] _4146;
    wire _4124;
    wire [14:0] _410;
    wire [15:0] _411;
    reg [15:0] _414;
    wire [16:0] _4120;
    wire _4121;
    wire [16:0] _4114;
    reg [16:0] _4117;
    wire [15:0] _260;
    wire [16:0] _4108;
    wire [16:0] _4110;
    reg [16:0] _4113;
    wire [7:0] _262;
    wire [8:0] _4128;
    wire [7:0] _4130;
    wire [7:0] _4131;
    wire [7:0] _4132;
    wire [7:0] _4134;
    wire [7:0] _263;
    reg [7:0] _4102;
    wire [8:0] _4127;
    wire [8:0] _4129;
    wire _4135;
    wire _4136;
    wire _4137;
    wire _4139;
    wire _264;
    reg _4107;
    wire [16:0] _4118;
    wire [16:0] _4104;
    wire _4119;
    wire _4122;
    wire _4125;
    wire _4103;
    wire _4126;
    wire [15:0] _4148;
    wire _4098;
    wire _4096;
    wire _663;
    wire _4095;
    wire _4097;
    wire _4099;
    wire [15:0] _4149;
    wire [15:0] _4151;
    wire [15:0] _265;
    reg [15:0] _379;
    wire _386;
    wire _387;
    wire _376;
    wire _388;
    wire _405;
    wire _407;
    wire _416;
    wire _372;
    wire _373;
    wire _370;
    wire _374;
    wire _367;
    reg _364;
    wire _357;
    wire _356;
    wire _355;
    wire _354;
    wire _353;
    wire _352;
    wire _351;
    wire _350;
    wire [2:0] _267;
    reg _358;
    reg _361;
    wire _365;
    wire _366;
    wire _368;
    wire _375;
    wire _419;
    wire _440;
    wire [1:0] _269;
    wire _448;
    wire _449;
    wire _271;
    wire _445;
    wire _273;
    wire _275;
    wire _442;
    wire _443;
    wire _444;
    wire _446;
    wire _450;
    wire _451;
    wire _456;
    wire [1:0] _4163;
    wire [1:0] _4215;
    wire _707;
    wire [1:0] _4217;
    wire _3900;
    wire [1:0] _4224;
    wire _339;
    wire [1:0] _4230;
    wire [2:0] _2754;
    wire [2:0] _2753;
    wire [2:0] _2752;
    wire [2:0] _2751;
    reg [2:0] _2755;
    wire _2747;
    wire _2746;
    wire _2745;
    wire _2744;
    reg _2748;
    wire _4152;
    wire _4153;
    wire [2:0] _4155;
    wire [2:0] _276;
    wire _336;
    wire _337;
    wire [1:0] _4232;
    wire [1:0] _277;
    reg [1:0] g_mode_0;
    wire _345;
    wire _346;
    wire _441;
    wire _676;
    wire _690;
    wire _699;
    wire _705;
    wire _744;
    wire _3164;
    wire _279;
    wire _3165;
    wire _280;
    wire _3192;
    wire _3194;
    wire _4233;
    wire [5:0] _4239;
    reg [5:0] _4242;
    wire [5:0] _281;
    wire _1196;
    wire [7:0] _4244;
    wire [1:0] _1805;
    wire [1:0] _1803;
    wire [1:0] _1802;
    wire [1:0] _1801;
    wire [1:0] _1800;
    reg [1:0] _1804;
    wire [1:0] _1806;
    reg [7:0] _4256;
    wire [7:0] _4257;
    wire [7:0] _282;
    reg [7:0] _1189;
    wire _1190;
    wire [7:0] _4268;
    wire [7:0] _4267;
    wire [7:0] _4266;
    wire [1:0] _4263;
    wire [1:0] _4261;
    wire [1:0] _4260;
    wire [1:0] _4259;
    wire [1:0] _4258;
    reg [1:0] _4262;
    wire [1:0] _4264;
    reg [7:0] _4269;
    wire [7:0] _4270;
    wire [7:0] _283;
    reg [7:0] _1184;
    wire _1186;
    wire [3:0] _1384;
    reg _1385;
    wire _1387;
    wire [15:0] _1379;
    wire _1381;
    wire [15:0] _1370;
    wire [16:0] _1371;
    wire [16:0] _1372;
    reg [16:0] _1375;
    wire _1376;
    wire _1377;
    wire [15:0] _1366;
    wire _1368;
    wire [2:0] _1144;
    wire [2:0] _4285;
    wire _4281;
    wire _4282;
    wire _4279;
    wire _4283;
    wire [2:0] _4286;
    wire _4276;
    wire _4277;
    wire _4275;
    wire _4278;
    wire [2:0] _4288;
    wire _4272;
    wire [2:0] _4274;
    wire _4271;
    wire [2:0] _4289;
    wire [2:0] _284;
    reg [2:0] _1140;
    wire _1142;
    wire [2:0] _1145;
    wire _1135;
    wire _1136;
    wire _1134;
    wire _1137;
    wire [2:0] _1147;
    wire _1131;
    wire _1132;
    wire [2:0] _1148;
    wire _1350;
    wire [2:0] _1352;
    wire [2:0] _1123;
    wire [2:0] _4304;
    wire _4300;
    wire _4301;
    wire _4298;
    wire _4302;
    wire [2:0] _4305;
    wire _4295;
    wire _4296;
    wire _4294;
    wire _4297;
    wire [2:0] _4307;
    wire _4291;
    wire [2:0] _4293;
    wire _4290;
    wire [2:0] _4308;
    wire [2:0] _285;
    reg [2:0] _1119;
    wire _1121;
    wire [2:0] _1124;
    wire _1114;
    wire _1115;
    wire _1113;
    wire _1116;
    wire [2:0] _1126;
    wire _1110;
    wire _1111;
    wire [2:0] _1127;
    wire _1347;
    wire [2:0] _1349;
    wire _1353;
    wire [2:0] _1354;
    wire [2:0] _1100;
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
    wire [2:0] _286;
    reg [2:0] _1096;
    wire _1098;
    wire [2:0] _1101;
    wire _1091;
    wire _1092;
    wire _1090;
    wire _1093;
    wire [2:0] _1103;
    wire _1087;
    wire _1088;
    wire [2:0] _1104;
    wire _1342;
    wire [2:0] _1344;
    wire [2:0] _1079;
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
    wire [2:0] _287;
    reg [2:0] _1075;
    wire _1077;
    wire [2:0] _1080;
    wire _1070;
    wire _1071;
    wire _1069;
    wire _1072;
    wire [2:0] _1082;
    wire _1066;
    wire _1067;
    wire [2:0] _1083;
    wire _1339;
    wire [2:0] _1341;
    wire _1345;
    wire [2:0] _1346;
    wire _1355;
    wire [2:0] _1356;
    wire [2:0] _1054;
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
    wire [2:0] _288;
    reg [2:0] _1050;
    wire _1052;
    wire [2:0] _1055;
    wire _1045;
    wire _1046;
    wire _1044;
    wire _1047;
    wire [2:0] _1057;
    wire _1041;
    wire _1042;
    wire [2:0] _1058;
    wire _1332;
    wire [2:0] _1334;
    wire [2:0] _1033;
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
    wire [2:0] _289;
    reg [2:0] _1029;
    wire _1031;
    wire [2:0] _1034;
    wire _1024;
    wire _1025;
    wire _1023;
    wire _1026;
    wire [2:0] _1036;
    wire _1020;
    wire _1021;
    wire [2:0] _1037;
    wire _1329;
    wire [2:0] _1331;
    wire _1335;
    wire [2:0] _1336;
    wire [2:0] _1010;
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
    wire [2:0] _290;
    reg [2:0] _1006;
    wire _1008;
    wire [2:0] _1011;
    wire _1001;
    wire _1002;
    wire _1000;
    wire _1003;
    wire [2:0] _1013;
    wire _997;
    wire _998;
    wire [2:0] _1014;
    wire _1324;
    wire [2:0] _1326;
    wire [2:0] _989;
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
    wire [2:0] _291;
    reg [2:0] _985;
    wire _987;
    wire [2:0] _990;
    wire _980;
    wire _981;
    wire _979;
    wire _982;
    wire [2:0] _992;
    wire _976;
    wire _977;
    wire [2:0] _993;
    wire [7:0] _1320;
    wire _1321;
    wire [2:0] _1323;
    wire _1327;
    wire [2:0] _1328;
    wire _1337;
    wire [2:0] _1338;
    wire _1357;
    wire [2:0] _1358;
    wire [16:0] _1359;
    wire _4425;
    wire [127:0] _4426;
    wire _4423;
    wire [127:0] _4427;
    wire [127:0] _292;
    reg [127:0] _907;
    wire _965;
    wire _966;
    wire [127:0] _967;
    wire _4430;
    wire [127:0] _4431;
    wire _4428;
    wire [127:0] _4432;
    wire [127:0] _293;
    reg [127:0] _904;
    wire _961;
    wire _962;
    wire [127:0] _963;
    wire _4435;
    wire [127:0] _4436;
    wire _4433;
    wire [127:0] _4437;
    wire [127:0] _294;
    reg [127:0] _901;
    wire _957;
    wire _958;
    wire [127:0] _959;
    wire _4478;
    wire _4472;
    wire _296;
    wire _4471;
    wire f_store_we;
    wire [127:0] _298;
    reg [127:0] _4474[0:255];
    wire [1:0] _4468;
    wire [5:0] _300;
    wire [111:0] _1279;
    wire [5:0] _4450;
    wire [111:0] _1273;
    wire [5:0] _4449;
    wire [5:0] _4448;
    wire [5:0] _4447;
    reg [5:0] _4451;
    wire _4452;
    wire _4453;
    wire [5:0] _4454;
    wire [5:0] _302;
    wire [5:0] _4441;
    wire [5:0] _303;
    reg [5:0] _4440;
    wire [1:0] f_policy;
    wire _4444;
    wire [5:0] _4445;
    wire [5:0] _4446;
    wire [5:0] _4455;
    wire _4442;
    wire [5:0] _4456;
    wire [5:0] _4457;
    wire [5:0] _304;
    reg [5:0] _1779;
    wire [7:0] _4469;
    wire [12:0] _4461;
    wire [12:0] _4459;
    wire [12:0] _4462;
    wire [12:0] _305;
    reg [12:0] f_sw_cnt;
    wire [7:0] _4466;
    wire [7:0] _307;
    wire [7:0] _4467;
    wire _4464;
    wire _4465;
    wire [7:0] _4470;
    wire [127:0] _4475;
    reg [127:0] _4479;
    wire [127:0] _308;
    wire _953;
    wire _954;
    wire [127:0] _955;
    wire [511:0] _968;
    wire [111:0] _1316;
    wire [15:0] _1317;
    wire [16:0] _1318;
    wire [16:0] _1360;
    reg [16:0] _1363;
    wire gnd;
    wire [16:0] _1315;
    wire _1364;
    wire _1365;
    wire _1369;
    wire _1378;
    wire [15:0] _4507;
    wire _4503;
    wire _4504;
    wire _4505;
    wire [15:0] _4508;
    wire _4487;
    wire _4488;
    wire [15:0] _4510;
    wire [15:0] _4512;
    wire [15:0] _309;
    reg [15:0] _947;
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
    wire [8:0] _310;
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
    wire [15:0] _311;
    reg [15:0] _944;
    wire [1:0] _1311;
    reg [15:0] _1312;
    wire _1314;
    wire _1382;
    reg [7:0] _929;
    wire [7:0] f_chg_now;
    wire _4531;
    wire [7:0] _4533;
    wire _4530;
    wire [7:0] _4534;
    wire [7:0] _4536;
    wire [7:0] _312;
    reg [7:0] _926;
    wire [7:0] f_changed_all;
    wire [7:0] _1305;
    wire _1307;
    wire _1308;
    wire [7:0] f_chgmask1;
    wire _1304;
    wire _1309;
    wire [7:0] _1298;
    wire [7:0] _1296;
    wire vdd;
    wire _314;
    wire _316;
    wire [7:0] _318;
    reg [7:0] _349;
    reg [7:0] _913;
    wire [7:0] _1297;
    wire [7:0] _1299;
    wire _1301;
    wire [111:0] _1267;
    wire f_valid1;
    wire _1302;
    wire _1310;
    wire _1383;
    wire _1388;
    wire _1427;
    wire _1428;
    wire _1432;
    wire f_fire1;
    wire [1:0] _1718;
    wire [1:0] f_winner;
    reg [2:0] _4484;
    wire [2:0] _4486;
    wire _4537;
    wire _892;
    wire f_in_fetch;
    wire _893;
    wire _1713;
    wire _4538;
    wire [15:0] _4547;
    wire [15:0] _4549;
    wire [15:0] _319;
    reg [15:0] _941;
    wire [1:0] _1956;
    reg [15:0] _1957;
    wire [15:0] _1955;
    wire _1958;
    wire [63:0] _1262;
    wire _1953;
    wire _1951;
    wire _1952;
    wire _1954;
    wire _1959;
    wire _1964;
    wire _1972;
    wire f_viol_now;
    wire [2:0] _4555;
    wire [2:0] _4558;
    wire _4551;
    wire [2:0] _4559;
    wire _4550;
    wire [2:0] _4562;
    wire [2:0] _4564;
    wire [2:0] _320;
    reg [2:0] _890;
    wire _4567;
    wire [127:0] _4568;
    wire _4565;
    wire [127:0] _4569;
    wire [127:0] _321;
    reg [127:0] _898;
    wire [511:0] _908;
    wire [111:0] _909;
    wire f_valid0;
    wire _920;
    wire _937;
    wire _1180;
    wire _1207;
    wire _1251;
    wire f_in_eval;
    wire _1252;
    wire _1261;
    wire f_fire0;
    wire _1434;
    wire _1573;
    wire _1712;
    wire [1:0] _4588;
    wire _4573;
    wire [1:0] _4575;
    wire _4571;
    wire [1:0] _4589;
    wire _4570;
    wire [1:0] _4592;
    wire _323;
    wire [1:0] _4594;
    wire [1:0] _4596;
    wire [1:0] _324;
    reg [1:0] _885;
    wire _1848;
    wire _326;
    wire _2861;
    wire _2863;
    wire _4598;
    wire _4608;
    wire _327;
    reg f_sweeping;
    wire _4620;
    wire _328;
    reg f_image_valid;
    wire _330;
    wire _1908;
    wire [7:0] _4644;
    wire [7:0] _331;
    reg [7:0] f_pout;
    wire _2786;
    wire [23:0] _333;
    wire [2:0] _2782;
    reg _2793;
    wire [7:0] _2857;
    wire [7:0] _4646;
    assign _458 = 3'b000;
    assign _488 = 3'b001;
    assign _489 = _487 ? _488 : _463;
    assign _461 = 3'b100;
    assign _460 = 3'b010;
    assign _462 = f_lane0_out ? _461 : _460;
    assign _463 = _456 ? _462 : _459;
    assign _490 = _441 ? _489 : _463;
    assign _492 = _339 ? _458 : _490;
    assign _494 = _337 ? _458 : _492;
    assign _1 = _494;
    always @(posedge _316) begin
        if (_314)
            _459 <= _458;
        else
            _459 <= _1;
    end
    assign _673 = { _663,
                    _666,
                    _669,
                    _672,
                    gnd,
                    _459 };
    assign _644 = _642 ? _488 : _619;
    assign _618 = f_lane1_out ? _461 : _460;
    assign _619 = _612 ? _618 : _615;
    assign _645 = _597 ? _644 : _619;
    assign _647 = _499 ? _458 : _645;
    assign _649 = _497 ? _458 : _647;
    assign _2 = _649;
    always @(posedge _316) begin
        if (_314)
            _615 <= _458;
        else
            _615 <= _2;
    end
    assign _661 = { _651,
                    _654,
                    _657,
                    _660,
                    gnd,
                    _615 };
    assign _674 = { _661,
                    _673 };
    assign _764 = 8'b00000000;
    assign _770 = 8'b00000001;
    assign _771 = _765 + _770;
    assign _766 = 8'b11111111;
    assign _767 = _765 == _766;
    assign _768 = ~ _767;
    assign _760 = ~ _705;
    assign _757 = _734 == _458;
    assign _758 = ~ _757;
    assign _754 = _345 | _663;
    assign _751 = ~ _707;
    assign _752 = _337 & _751;
    assign _753 = _752 & _275;
    assign _755 = _753 & _754;
    assign _759 = _755 & _758;
    assign _761 = _759 & _760;
    assign _750 = _744 & _749;
    assign _762 = _750 | _761;
    assign _769 = _762 & _768;
    assign _772 = _769 ? _771 : _765;
    assign _774 = _9 ? _764 : _772;
    assign _4 = _774;
    always @(posedge _316) begin
        if (_314)
            _765 <= _764;
        else
            _765 <= _4;
    end
    assign _876 = _870 + _770;
    assign _872 = _870 == _766;
    assign _873 = ~ _872;
    assign _865 = ~ _808;
    assign _862 = _837 == _458;
    assign _863 = ~ _862;
    assign _859 = _504 | _651;
    assign _856 = ~ _810;
    assign _857 = _497 & _856;
    assign _858 = _857 & _214;
    assign _860 = _858 & _859;
    assign _864 = _860 & _863;
    assign _866 = _864 & _865;
    assign _749 = _279 ? _748 : _746;
    assign _854 = _851 & _749;
    assign _855 = _853 | _854;
    assign _867 = _855 | _866;
    assign _874 = _867 & _873;
    assign _877 = _874 ? _876 : _870;
    assign _879 = _9 ? _764 : _877;
    assign _5 = _879;
    always @(posedge _316) begin
        if (_314)
            _870 <= _764;
        else
            _870 <= _5;
    end
    assign _1753 = _1747 + _770;
    assign _1749 = _1747 == _766;
    assign _1750 = ~ _1749;
    assign _1743 = _1740 & _746;
    assign _1744 = _1742 | _1743;
    assign _1751 = _1744 & _1750;
    assign _1754 = _1751 ? _1753 : _1747;
    assign _1756 = _9 ? _764 : _1754;
    assign _6 = _1756;
    always @(posedge _316) begin
        if (_314)
            _1747 <= _764;
        else
            _1747 <= _6;
    end
    assign _1768 = _1762 + _770;
    assign _1764 = _1762 == _766;
    assign _1765 = ~ _1764;
    assign _1766 = _1759 & _1765;
    assign _1769 = _1766 ? _1768 : _1762;
    assign _1771 = _9 ? _764 : _1769;
    assign _7 = _1771;
    always @(posedge _316) begin
        if (_314)
            _1762 <= _764;
        else
            _1762 <= _7;
    end
    assign _1795 = _1789 + _770;
    assign _1791 = _1789 == _766;
    assign _1792 = ~ _1791;
    assign _1793 = _1786 & _1792;
    assign _1796 = _1793 ? _1795 : _1789;
    assign _9 = host_drop_clear;
    assign _1798 = _9 ? _764 : _1796;
    assign _10 = _1798;
    always @(posedge _316) begin
        if (_314)
            _1789 <= _764;
        else
            _1789 <= _10;
    end
    assign _1799 = { _1789,
                     _1762,
                     _1747,
                     _870,
                     _765 };
    assign _1832 = 1'b0;
    assign _1834 = 1'b1;
    assign _1812 = _1713 & _1811;
    assign _1830 = _1812 & _1829;
    assign _1835 = _1830 ? _1834 : _1833;
    assign _1837 = _24 ? _1832 : _1835;
    assign _12 = _1837;
    always @(posedge _316) begin
        if (_314)
            _1833 <= _1832;
        else
            _1833 <= _12;
    end
    assign _1846 = { _1844,
                     _1845 };
    assign _1901 = _1897 ? _1889 : _1900;
    assign _1903 = _24 ? _458 : _1901;
    assign _17 = _1903;
    always @(posedge _316) begin
        if (_314)
            _1900 <= _458;
        else
            _1900 <= _17;
    end
    assign _1896 = ~ _1895;
    assign _1886 = _1850 ? _488 : _460;
    assign _1882 = 3'b011;
    assign _1883 = _1866 ? _1882 : _461;
    assign _1887 = _1861 ? _1886 : _1883;
    assign _1879 = 3'b101;
    assign _1878 = 3'b110;
    assign _1880 = _1873 ? _1879 : _1878;
    assign _1888 = _1870 ? _1887 : _1880;
    assign _1874 = _140 & _279;
    assign _1871 = _296 | _47;
    assign _1872 = _1871 | _22;
    assign _1873 = f_sweeping & _1872;
    assign _1875 = _1873 | _1874;
    assign _1867 = ~ f_image_valid;
    assign _1868 = _330 & _1867;
    assign _1844 = _526 | _504;
    assign _1864 = _20[1:1];
    assign _1865 = _1864 & _1844;
    assign _1845 = _370 | _345;
    assign _20 = host_lane_we;
    assign _1862 = _20[0:0];
    assign _1863 = _1862 & _1845;
    assign _1866 = _1863 | _1865;
    assign _1869 = _1866 | _1868;
    assign _1858 = _1775 | _1857;
    assign _1854 = _47 & _1848;
    assign _1859 = _1854 & _1858;
    assign _1852 = ~ _1848;
    assign _22 = host_cov_re;
    assign _1851 = _47 | _22;
    assign _1853 = _1851 & _1852;
    assign _1860 = _1853 | _1859;
    assign _1849 = ~ _1848;
    assign _1850 = _296 & _1849;
    assign _1861 = _1850 | _1860;
    assign _1870 = _1861 | _1869;
    assign _1876 = _1870 | _1875;
    assign _1889 = _1876 ? _1888 : _458;
    assign _1891 = _1889 == _458;
    assign _1892 = ~ _1891;
    assign _1897 = _1892 & _1896;
    assign _1905 = _1897 ? _1834 : _1895;
    assign _24 = host_err_clear;
    assign _1907 = _24 ? _1832 : _1905;
    assign _25 = _1907;
    always @(posedge _316) begin
        if (_314)
            _1895 <= _1832;
        else
            _1895 <= _25;
    end
    assign _1784 = _1780 == _1783;
    assign _1785 = ~ _1784;
    assign _1776 = _1772 & _1775;
    assign _1786 = _1776 & _1785;
    assign _1913 = _1786 ? _1834 : _1911;
    assign _1915 = _1908 ? _1832 : _1913;
    assign _27 = _1915;
    always @(posedge _316) begin
        if (_314)
            _1911 <= _1832;
        else
            _1911 <= _27;
    end
    assign _1759 = _78 & _1758;
    assign _1920 = _1759 ? _1834 : _1918;
    assign _1922 = _1908 ? _1832 : _1920;
    assign _29 = _1922;
    always @(posedge _316) begin
        if (_314)
            _1918 <= _1832;
        else
            _1918 <= _29;
    end
    assign _1926 = _280 & _748;
    assign _1741 = ~ _1740;
    assign _1734 = _882 & f_eng_push;
    assign _1742 = _1734 & _1741;
    assign _852 = ~ _851;
    assign _848 = _777 & _847;
    assign _853 = _848 & _852;
    assign _1923 = _853 | _1742;
    assign _31 = _1923;
    assign _1924 = f_rx_push & _746;
    assign _1925 = _1924 | _31;
    assign _1927 = _1925 | _1926;
    assign _1932 = _1927 ? _1834 : _1930;
    assign _1934 = _1908 ? _1832 : _1932;
    assign _32 = _1934;
    always @(posedge _316) begin
        if (_314)
            _1930 <= _1832;
        else
            _1930 <= _32;
    end
    assign _1938 = _1262[61:61];
    assign _1939 = _893 & _1938;
    assign _1944 = _1939 ? _1834 : _1942;
    assign _36 = host_irq_ack;
    assign _1946 = _36 ? _1832 : _1944;
    assign _1948 = _1908 ? _1832 : _1946;
    assign _37 = _1948;
    always @(posedge _316) begin
        if (_314)
            _1942 <= _1832;
        else
            _1942 <= _37;
    end
    assign _1977 = f_policy == _1976;
    assign _1979 = _1977 ? _1834 : _1937;
    assign _1975 = f_policy == _2704;
    assign _1981 = _1975 ? _1834 : _1979;
    assign _1982 = f_viol_now ? _1981 : _1937;
    assign _1983 = _1712 ? _1937 : _1982;
    assign _1950 = _885 == _2061;
    assign _1984 = _1950 ? _1983 : _1937;
    assign _1986 = _1908 ? _1832 : _1984;
    assign _38 = _1986;
    always @(posedge _316) begin
        if (_314)
            _1937 <= _1832;
        else
            _1937 <= _38;
    end
    assign _2001 = ~ _2000;
    assign _40 = host_tx_wm;
    assign _1994 = { gnd,
                     _40 };
    assign _1995 = _1994 < _281;
    assign _1996 = ~ _1995;
    assign _42 = host_tx_wm_en;
    assign _1997 = _42 & _1996;
    assign _1989 = 5'b00001;
    assign _1987 = 5'b00000;
    assign _44 = host_rx_wm;
    assign _1988 = _44 == _1987;
    assign _1990 = _1988 ? _1989 : _44;
    assign _1991 = { gnd,
                     _1990 };
    assign _1992 = _138 < _1991;
    assign _1993 = ~ _1992;
    assign _1998 = _1993 | _1997;
    assign _2002 = _1998 | _2001;
    assign _2003 = _2002 | _1937;
    assign _2004 = _2003 | _1942;
    assign _2106 = ~ f_host_cov_we;
    assign _2105 = ~ _1857;
    assign _2107 = _2105 & _2106;
    assign _2104 = 32'b00000000000000000000000000000000;
    assign _2098 = ~ f_sweeping;
    assign _2096 = ~ _1775;
    assign _2094 = ~ _1857;
    assign _47 = host_cov_we;
    assign _2093 = _47 & _1848;
    assign _2095 = _2093 & _2094;
    assign _2097 = _2095 & _2096;
    assign f_host_cov_we = _2097 & _2098;
    assign _2100 = _1857 | f_host_cov_we;
    assign _2087 = _64[11:0];
    assign _2084 = _2077 < _2074;
    assign _2085 = _2059 & _2084;
    assign _2086 = _2085 ? _2074 : _2077;
    assign _2088 = _2086 < _2087;
    assign _2089 = _2088 ? _2087 : _2086;
    assign _2090 = _2070 ? _2086 : _2089;
    assign _2076 = 12'b000000000000;
    assign _2037 = 12'b111111111111;
    assign _2034 = _2032[11:0];
    assign _2031 = 13'b0000000000000;
    assign _2028 = 10'b0000000000;
    assign _2029 = { _2028,
                     _2025 };
    assign _2030 = _2021 - _2029;
    always @* begin
        case (f_winner)
        0:
            _2005 <= _1221;
        1:
            _2005 <= _1397;
        2:
            _2005 <= _1536;
        default:
            _2005 <= _1675;
        endcase
    end
    assign _48 = _2005;
    always @(posedge _316) begin
        if (_314)
            _2025 <= _458;
        else
            _2025 <= _48;
    end
    assign _2026 = { _2028,
                     _2025 };
    assign _2011 = 13'b1111111111111;
    assign _2010 = _2008[12:0];
    assign _2006 = 16'b0001111111111111;
    assign _2009 = _2006 < _2008;
    assign _2012 = _2009 ? _2011 : _2010;
    assign _49 = _2012;
    always @(posedge _316) begin
        if (_314)
            _2021 <= _2031;
        else
            _2021 <= _49;
    end
    assign _2027 = _2021 < _2026;
    assign _2032 = _2027 ? _2031 : _2030;
    assign _2018 = 13'b0111111111111;
    assign _2033 = _2018 < _2032;
    assign _2036 = _2033 ? _2037 : _2034;
    assign _2013 = 16'b1111111111111111;
    assign _2014 = _2008 == _2013;
    assign _50 = _2014;
    always @(posedge _316) begin
        if (_314)
            _2017 <= _1832;
        else
            _2017 <= _50;
    end
    assign _2038 = _2017 ? _2037 : _2036;
    assign _51 = _2038;
    always @(posedge _316) begin
        if (_314)
            _2077 <= _2076;
        else
            _2077 <= _51;
    end
    assign _2041 = _2008[11:0];
    always @* begin
        case (f_winner)
        0:
            _2007 <= _938;
        1:
            _2007 <= _1311;
        2:
            _2007 <= _1450;
        default:
            _2007 <= _1589;
        endcase
    end
    always @* begin
        case (_2007)
        0:
            _2008 <= _941;
        1:
            _2008 <= _944;
        2:
            _2008 <= _947;
        default:
            _2008 <= _947;
        endcase
    end
    assign _2039 = 16'b0000111111111111;
    assign _2040 = _2039 < _2008;
    assign _2043 = _2040 ? _2037 : _2041;
    assign _52 = _2043;
    always @(posedge _316) begin
        if (_314)
            _2074 <= _2076;
        else
            _2074 <= _52;
    end
    assign _2078 = _2074 < _2077;
    assign _2079 = _2059 & _2078;
    assign _2080 = _2079 ? _2074 : _2077;
    assign _2071 = _64[23:12];
    assign _2081 = _2071 < _2080;
    assign _2082 = _2081 ? _2071 : _2080;
    assign _2070 = _2054 == _764;
    assign _2083 = _2070 ? _2080 : _2082;
    assign _2066 = _2064[7:0];
    assign _2061 = 2'b10;
    assign _2060 = 2'b01;
    assign _2045 = _1780 == _1783;
    assign _2044 = _1772 & _1775;
    assign _2046 = _2044 & _2045;
    assign _53 = _2046;
    always @(posedge _316) begin
        if (_314)
            _2059 <= _1832;
        else
            _2059 <= _53;
    end
    assign _2062 = _2059 ? _2061 : _2060;
    assign _2056 = 7'b0000000;
    assign _2063 = { _2056,
                     _2062 };
    assign _2054 = _64[31:24];
    assign _2055 = { gnd,
                     _2054 };
    assign _2064 = _2055 + _2063;
    assign _2065 = _2064[8:8];
    assign _2068 = _2065 ? _766 : _2066;
    assign _2091 = { _2068,
                     _2083,
                     _2090 };
    assign _55 = host_cov_wdata;
    assign _2092 = _1857 ? _2091 : _55;
    always @(posedge _316) begin
        if (_2100)
            _2101[_2053] <= _2092;
    end
    assign _56 = _1783;
    always @(posedge _316) begin
        if (_314)
            _2052 <= _764;
        else
            _2052 <= _56;
    end
    assign _1780 = { _1779,
                     f_winner };
    assign _57 = _1780;
    always @(posedge _316) begin
        if (_314)
            _1783 <= _764;
        else
            _1783 <= _57;
    end
    assign _59 = host_cov_addr;
    assign _2049 = _1775 ? _1783 : _59;
    assign _2047 = ~ _1775;
    assign _61 = host_cover_en;
    assign _1772 = _1712 & _61;
    assign _2048 = _1772 & _2047;
    assign _62 = _2048;
    always @(posedge _316) begin
        if (_314)
            _1775 <= _1832;
        else
            _1775 <= _62;
    end
    assign _63 = _1775;
    always @(posedge _316) begin
        if (_314)
            _1857 <= _1832;
        else
            _1857 <= _63;
    end
    assign _2053 = _1857 ? _2052 : _2049;
    assign _2102 = _2101[_2053];
    always @(posedge _316) begin
        if (_2107)
            _2108 <= _2102;
    end
    assign _64 = _2108;
    assign _2109 = ~ f_sweeping;
    assign _2110 = _1848 & _2109;
    assign _2112 = _2110 ? _64 : _2104;
    assign _2485 = 3'b111;
    assign _2486 = _2117 == _2485;
    assign _2487 = _2114 & _2486;
    assign _2484 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _316) begin
        if (_314)
            _2488 <= _2484;
        else
            if (_2487)
                _2488 <= _77;
    end
    assign _2480 = _2117 == _1878;
    assign _2481 = _2114 & _2480;
    always @(posedge _316) begin
        if (_314)
            _2482 <= _2484;
        else
            if (_2481)
                _2482 <= _77;
    end
    assign _2474 = _2117 == _1879;
    assign _2475 = _2114 & _2474;
    always @(posedge _316) begin
        if (_314)
            _2476 <= _2484;
        else
            if (_2475)
                _2476 <= _77;
    end
    assign _2468 = _2117 == _461;
    assign _2469 = _2114 & _2468;
    always @(posedge _316) begin
        if (_314)
            _2470 <= _2484;
        else
            if (_2469)
                _2470 <= _77;
    end
    assign _2462 = _2117 == _1882;
    assign _2463 = _2114 & _2462;
    always @(posedge _316) begin
        if (_314)
            _2464 <= _2484;
        else
            if (_2463)
                _2464 <= _77;
    end
    assign _2456 = _2117 == _460;
    assign _2457 = _2114 & _2456;
    always @(posedge _316) begin
        if (_314)
            _2458 <= _2484;
        else
            if (_2457)
                _2458 <= _77;
    end
    assign _2450 = _2117 == _488;
    assign _2451 = _2114 & _2450;
    always @(posedge _316) begin
        if (_314)
            _2452 <= _2484;
        else
            if (_2451)
                _2452 <= _77;
    end
    assign _2119 = _2117 + _488;
    assign _2120 = _2114 ? _2119 : _2117;
    assign _67 = _2120;
    always @(posedge _316) begin
        if (_314)
            _2117 <= _458;
        else
            _2117 <= _67;
    end
    assign _2444 = _2117 == _458;
    assign _2445 = _2114 & _2444;
    assign _2411 = _2302 - _2407;
    assign _2128 = 29'b11111111111111111111111111111;
    assign _2127 = 29'b00000000000000000000000000000;
    assign _2130 = 29'b00000000000000000000000000001;
    assign _2131 = ts_hi_m1 + _2130;
    assign _2124 = ts_reg[2:0];
    assign _2126 = _2124 == _2485;
    assign _2132 = _2126 ? _2131 : ts_hi_m1;
    assign _68 = _2132;
    always @(posedge _316) begin
        if (_314)
            ts_hi_m1 <= _2128;
        else
            ts_hi_m1 <= _68;
    end
    assign _2409 = ts_reg[31:3];
    assign _2150 = _2137 + _488;
    assign _2146 = _2137 == _2485;
    assign _2147 = ~ _2146;
    assign _2144 = _1255[0:0];
    assign _2148 = _2144 & _2147;
    assign _2151 = _2148 ? _2150 : _2137;
    assign _2141 = _1255[0:0];
    assign _2142 = ~ _2141;
    assign _2139 = _926[0:0];
    assign _2138 = f_chg_now[0:0];
    assign _2140 = _2138 & _2139;
    assign _2143 = _2140 & _2142;
    assign _2153 = _2143 ? _488 : _2151;
    assign _2134 = _885 == _2060;
    assign _2154 = _2134 ? _2153 : _2137;
    assign _69 = _2154;
    always @(posedge _316) begin
        if (_314)
            _2137 <= _458;
        else
            _2137 <= _69;
    end
    assign _2400 = _1255[0:0];
    assign _2402 = _2400 ? _2137 : _458;
    assign _2171 = _2158 + _488;
    assign _2167 = _2158 == _2485;
    assign _2168 = ~ _2167;
    assign _2165 = _1255[1:1];
    assign _2169 = _2165 & _2168;
    assign _2172 = _2169 ? _2171 : _2158;
    assign _2162 = _1255[1:1];
    assign _2163 = ~ _2162;
    assign _2160 = _926[1:1];
    assign _2159 = f_chg_now[1:1];
    assign _2161 = _2159 & _2160;
    assign _2164 = _2161 & _2163;
    assign _2174 = _2164 ? _488 : _2172;
    assign _2155 = _885 == _2060;
    assign _2175 = _2155 ? _2174 : _2158;
    assign _70 = _2175;
    always @(posedge _316) begin
        if (_314)
            _2158 <= _458;
        else
            _2158 <= _70;
    end
    assign _2397 = _1255[1:1];
    assign _2399 = _2397 ? _2158 : _458;
    assign _2403 = _2359 ? _2402 : _2399;
    assign _2192 = _2179 + _488;
    assign _2188 = _2179 == _2485;
    assign _2189 = ~ _2188;
    assign _2186 = _1255[2:2];
    assign _2190 = _2186 & _2189;
    assign _2193 = _2190 ? _2192 : _2179;
    assign _2183 = _1255[2:2];
    assign _2184 = ~ _2183;
    assign _2181 = _926[2:2];
    assign _2180 = f_chg_now[2:2];
    assign _2182 = _2180 & _2181;
    assign _2185 = _2182 & _2184;
    assign _2195 = _2185 ? _488 : _2193;
    assign _2176 = _885 == _2060;
    assign _2196 = _2176 ? _2195 : _2179;
    assign _71 = _2196;
    always @(posedge _316) begin
        if (_314)
            _2179 <= _458;
        else
            _2179 <= _71;
    end
    assign _2393 = _1255[2:2];
    assign _2395 = _2393 ? _2179 : _458;
    assign _2213 = _2200 + _488;
    assign _2209 = _2200 == _2485;
    assign _2210 = ~ _2209;
    assign _2207 = _1255[3:3];
    assign _2211 = _2207 & _2210;
    assign _2214 = _2211 ? _2213 : _2200;
    assign _2204 = _1255[3:3];
    assign _2205 = ~ _2204;
    assign _2202 = _926[3:3];
    assign _2201 = f_chg_now[3:3];
    assign _2203 = _2201 & _2202;
    assign _2206 = _2203 & _2205;
    assign _2216 = _2206 ? _488 : _2214;
    assign _2197 = _885 == _2060;
    assign _2217 = _2197 ? _2216 : _2200;
    assign _72 = _2217;
    always @(posedge _316) begin
        if (_314)
            _2200 <= _458;
        else
            _2200 <= _72;
    end
    assign _2390 = _1255[3:3];
    assign _2392 = _2390 ? _2200 : _458;
    assign _2396 = _2362 ? _2395 : _2392;
    assign _2404 = _2361 ? _2403 : _2396;
    assign _2234 = _2221 + _488;
    assign _2230 = _2221 == _2485;
    assign _2231 = ~ _2230;
    assign _2228 = _1255[4:4];
    assign _2232 = _2228 & _2231;
    assign _2235 = _2232 ? _2234 : _2221;
    assign _2225 = _1255[4:4];
    assign _2226 = ~ _2225;
    assign _2223 = _926[4:4];
    assign _2222 = f_chg_now[4:4];
    assign _2224 = _2222 & _2223;
    assign _2227 = _2224 & _2226;
    assign _2237 = _2227 ? _488 : _2235;
    assign _2218 = _885 == _2060;
    assign _2238 = _2218 ? _2237 : _2221;
    assign _73 = _2238;
    always @(posedge _316) begin
        if (_314)
            _2221 <= _458;
        else
            _2221 <= _73;
    end
    assign _2385 = _1255[4:4];
    assign _2387 = _2385 ? _2221 : _458;
    assign _2255 = _2242 + _488;
    assign _2251 = _2242 == _2485;
    assign _2252 = ~ _2251;
    assign _2249 = _1255[5:5];
    assign _2253 = _2249 & _2252;
    assign _2256 = _2253 ? _2255 : _2242;
    assign _2246 = _1255[5:5];
    assign _2247 = ~ _2246;
    assign _2244 = _926[5:5];
    assign _2243 = f_chg_now[5:5];
    assign _2245 = _2243 & _2244;
    assign _2248 = _2245 & _2247;
    assign _2258 = _2248 ? _488 : _2256;
    assign _2239 = _885 == _2060;
    assign _2259 = _2239 ? _2258 : _2242;
    assign _74 = _2259;
    always @(posedge _316) begin
        if (_314)
            _2242 <= _458;
        else
            _2242 <= _74;
    end
    assign _2382 = _1255[5:5];
    assign _2384 = _2382 ? _2242 : _458;
    assign _2388 = _2366 ? _2387 : _2384;
    assign _2276 = _2263 + _488;
    assign _2272 = _2263 == _2485;
    assign _2273 = ~ _2272;
    assign _2270 = _1255[6:6];
    assign _2274 = _2270 & _2273;
    assign _2277 = _2274 ? _2276 : _2263;
    assign _2267 = _1255[6:6];
    assign _2268 = ~ _2267;
    assign _2265 = _926[6:6];
    assign _2264 = f_chg_now[6:6];
    assign _2266 = _2264 & _2265;
    assign _2269 = _2266 & _2268;
    assign _2279 = _2269 ? _488 : _2277;
    assign _2260 = _885 == _2060;
    assign _2280 = _2260 ? _2279 : _2263;
    assign _75 = _2280;
    always @(posedge _316) begin
        if (_314)
            _2263 <= _458;
        else
            _2263 <= _75;
    end
    assign _2378 = _1255[6:6];
    assign _2380 = _2378 ? _2263 : _458;
    assign _2297 = _2284 + _488;
    assign _2293 = _2284 == _2485;
    assign _2294 = ~ _2293;
    assign _2291 = _1255[7:7];
    assign _2295 = _2291 & _2294;
    assign _2298 = _2295 ? _2297 : _2284;
    assign _2288 = _1255[7:7];
    assign _2289 = ~ _2288;
    assign _2286 = _926[7:7];
    assign _2285 = f_chg_now[7:7];
    assign _2287 = _2285 & _2286;
    assign _2290 = _2287 & _2289;
    assign _2300 = _2290 ? _488 : _2298;
    assign _2281 = _885 == _2060;
    assign _2301 = _2281 ? _2300 : _2284;
    assign _76 = _2301;
    always @(posedge _316) begin
        if (_314)
            _2284 <= _458;
        else
            _2284 <= _76;
    end
    assign _2375 = _1255[7:7];
    assign _2377 = _2375 ? _2284 : _458;
    assign _2381 = _2369 ? _2380 : _2377;
    assign _2389 = _2368 ? _2388 : _2381;
    assign _2405 = _2365 ? _2404 : _2389;
    assign _2370 = _1285[7:7];
    assign _2369 = _1285[6:6];
    assign _2371 = _2369 | _2370;
    assign _2367 = _1285[5:5];
    assign _2366 = _1285[4:4];
    assign _2368 = _2366 | _2367;
    assign _2372 = _2368 | _2371;
    assign _2363 = _1285[3:3];
    assign _2362 = _1285[2:2];
    assign _2364 = _2362 | _2363;
    assign _2360 = _1285[1:1];
    assign _2359 = _1285[0:0];
    assign _2361 = _2359 | _2360;
    assign _2365 = _2361 | _2364;
    assign _2373 = _2365 | _2372;
    assign _2406 = _2373 ? _2405 : _458;
    assign _2348 = f_watch[0:0];
    assign _2347 = _926[0:0];
    assign _2349 = _2347 & _2348;
    assign _2351 = _2349 ? _1140 : _458;
    assign _2343 = f_watch[1:1];
    assign _2342 = _926[1:1];
    assign _2344 = _2342 & _2343;
    assign _2346 = _2344 ? _1119 : _458;
    assign _2352 = _2346 < _2351;
    assign _2353 = _2352 ? _2351 : _2346;
    assign _2336 = f_watch[2:2];
    assign _2335 = _926[2:2];
    assign _2337 = _2335 & _2336;
    assign _2339 = _2337 ? _1096 : _458;
    assign _2331 = f_watch[3:3];
    assign _2330 = _926[3:3];
    assign _2332 = _2330 & _2331;
    assign _2334 = _2332 ? _1075 : _458;
    assign _2340 = _2334 < _2339;
    assign _2341 = _2340 ? _2339 : _2334;
    assign _2354 = _2341 < _2353;
    assign _2355 = _2354 ? _2353 : _2341;
    assign _2322 = f_watch[4:4];
    assign _2321 = _926[4:4];
    assign _2323 = _2321 & _2322;
    assign _2325 = _2323 ? _1050 : _458;
    assign _2317 = f_watch[5:5];
    assign _2316 = _926[5:5];
    assign _2318 = _2316 & _2317;
    assign _2320 = _2318 ? _1029 : _458;
    assign _2326 = _2320 < _2325;
    assign _2327 = _2326 ? _2325 : _2320;
    assign _2310 = f_watch[6:6];
    assign _2309 = _926[6:6];
    assign _2311 = _2309 & _2310;
    assign _2313 = _2311 ? _1006 : _458;
    assign _2305 = f_watch[7:7];
    assign _2304 = _926[7:7];
    assign _2306 = _2304 & _2305;
    assign _2308 = _2306 ? _985 : _458;
    assign _2314 = _2308 < _2313;
    assign _2315 = _2314 ? _2313 : _2308;
    assign _2328 = _2315 < _2327;
    assign _2329 = _2328 ? _2327 : _2315;
    assign _2356 = _2329 < _2355;
    assign _2357 = _2356 ? _2355 : _2329;
    assign _2358 = f_unexp_now ? _2357 : _458;
    assign _2407 = f_amb_now ? _2406 : _2358;
    assign _2302 = ts_reg[2:0];
    assign _2408 = _2302 < _2407;
    assign _2410 = _2408 ? ts_hi_m1 : _2409;
    assign _2412 = { _2410,
                     _2411 };
    assign _2416 = { _2412,
                     _1779,
                     _2415,
                     _913 };
    always @(posedge _316) begin
        if (_314)
            _2419 <= _2484;
        else
            _2419 <= _2416;
    end
    assign _77 = _2419;
    always @(posedge _316) begin
        if (_314)
            _2446 <= _2484;
        else
            if (_2445)
                _2446 <= _77;
    end
    assign _2439 = _2437 + _488;
    assign _1999 = 4'b0000;
    assign _2428 = 4'b0001;
    assign _2429 = _79 + _2428;
    assign _2427 = _79 - _2428;
    assign _2430 = _2114 ? _2429 : _2427;
    assign _1757 = 4'b1000;
    assign _1758 = _79 == _1757;
    assign _2113 = ~ _1758;
    always @(posedge _316) begin
        if (_314)
            _2422 <= _1832;
        else
            _2422 <= f_viol_now;
    end
    assign _78 = _2422;
    assign _2114 = _78 & _2113;
    assign _2425 = _2114 ^ _2424;
    assign _2431 = _2425 ? _2430 : _79;
    always @(posedge _316) begin
        if (_314)
            _2434 <= _1999;
        else
            _2434 <= _2431;
    end
    assign _79 = _2434;
    assign _2000 = _79 == _1999;
    assign _2423 = ~ _2000;
    assign _81 = host_vlog_pop;
    assign _2424 = _81 & _2423;
    assign _2440 = _2424 ? _2439 : _2437;
    assign _82 = _2440;
    always @(posedge _316) begin
        if (_314)
            _2437 <= _458;
        else
            _2437 <= _82;
    end
    always @* begin
        case (_2437)
        0:
            _2489 <= _2446;
        1:
            _2489 <= _2452;
        2:
            _2489 <= _2458;
        3:
            _2489 <= _2464;
        4:
            _2489 <= _2470;
        5:
            _2489 <= _2476;
        6:
            _2489 <= _2482;
        default:
            _2489 <= _2488;
        endcase
    end
    assign _2696 = 5'b11111;
    assign _2697 = _2496 == _2696;
    assign _2698 = _2493 & _2697;
    always @(posedge _316) begin
        if (_314)
            _2699 <= _764;
        else
            if (_2698)
                _2699 <= _150;
    end
    assign _2690 = 5'b11110;
    assign _2691 = _2496 == _2690;
    assign _2692 = _2493 & _2691;
    always @(posedge _316) begin
        if (_314)
            _2693 <= _764;
        else
            if (_2692)
                _2693 <= _150;
    end
    assign _2684 = 5'b11101;
    assign _2685 = _2496 == _2684;
    assign _2686 = _2493 & _2685;
    always @(posedge _316) begin
        if (_314)
            _2687 <= _764;
        else
            if (_2686)
                _2687 <= _150;
    end
    assign _2678 = 5'b11100;
    assign _2679 = _2496 == _2678;
    assign _2680 = _2493 & _2679;
    always @(posedge _316) begin
        if (_314)
            _2681 <= _764;
        else
            if (_2680)
                _2681 <= _150;
    end
    assign _2672 = 5'b11011;
    assign _2673 = _2496 == _2672;
    assign _2674 = _2493 & _2673;
    always @(posedge _316) begin
        if (_314)
            _2675 <= _764;
        else
            if (_2674)
                _2675 <= _150;
    end
    assign _2666 = 5'b11010;
    assign _2667 = _2496 == _2666;
    assign _2668 = _2493 & _2667;
    always @(posedge _316) begin
        if (_314)
            _2669 <= _764;
        else
            if (_2668)
                _2669 <= _150;
    end
    assign _2660 = 5'b11001;
    assign _2661 = _2496 == _2660;
    assign _2662 = _2493 & _2661;
    always @(posedge _316) begin
        if (_314)
            _2663 <= _764;
        else
            if (_2662)
                _2663 <= _150;
    end
    assign _2654 = 5'b11000;
    assign _2655 = _2496 == _2654;
    assign _2656 = _2493 & _2655;
    always @(posedge _316) begin
        if (_314)
            _2657 <= _764;
        else
            if (_2656)
                _2657 <= _150;
    end
    assign _2648 = 5'b10111;
    assign _2649 = _2496 == _2648;
    assign _2650 = _2493 & _2649;
    always @(posedge _316) begin
        if (_314)
            _2651 <= _764;
        else
            if (_2650)
                _2651 <= _150;
    end
    assign _2642 = 5'b10110;
    assign _2643 = _2496 == _2642;
    assign _2644 = _2493 & _2643;
    always @(posedge _316) begin
        if (_314)
            _2645 <= _764;
        else
            if (_2644)
                _2645 <= _150;
    end
    assign _2636 = 5'b10101;
    assign _2637 = _2496 == _2636;
    assign _2638 = _2493 & _2637;
    always @(posedge _316) begin
        if (_314)
            _2639 <= _764;
        else
            if (_2638)
                _2639 <= _150;
    end
    assign _2630 = 5'b10100;
    assign _2631 = _2496 == _2630;
    assign _2632 = _2493 & _2631;
    always @(posedge _316) begin
        if (_314)
            _2633 <= _764;
        else
            if (_2632)
                _2633 <= _150;
    end
    assign _2624 = 5'b10011;
    assign _2625 = _2496 == _2624;
    assign _2626 = _2493 & _2625;
    always @(posedge _316) begin
        if (_314)
            _2627 <= _764;
        else
            if (_2626)
                _2627 <= _150;
    end
    assign _2618 = 5'b10010;
    assign _2619 = _2496 == _2618;
    assign _2620 = _2493 & _2619;
    always @(posedge _316) begin
        if (_314)
            _2621 <= _764;
        else
            if (_2620)
                _2621 <= _150;
    end
    assign _2612 = 5'b10001;
    assign _2613 = _2496 == _2612;
    assign _2614 = _2493 & _2613;
    always @(posedge _316) begin
        if (_314)
            _2615 <= _764;
        else
            if (_2614)
                _2615 <= _150;
    end
    assign _2606 = 5'b10000;
    assign _2607 = _2496 == _2606;
    assign _2608 = _2493 & _2607;
    always @(posedge _316) begin
        if (_314)
            _2609 <= _764;
        else
            if (_2608)
                _2609 <= _150;
    end
    assign _2600 = 5'b01111;
    assign _2601 = _2496 == _2600;
    assign _2602 = _2493 & _2601;
    always @(posedge _316) begin
        if (_314)
            _2603 <= _764;
        else
            if (_2602)
                _2603 <= _150;
    end
    assign _2594 = 5'b01110;
    assign _2595 = _2496 == _2594;
    assign _2596 = _2493 & _2595;
    always @(posedge _316) begin
        if (_314)
            _2597 <= _764;
        else
            if (_2596)
                _2597 <= _150;
    end
    assign _2588 = 5'b01101;
    assign _2589 = _2496 == _2588;
    assign _2590 = _2493 & _2589;
    always @(posedge _316) begin
        if (_314)
            _2591 <= _764;
        else
            if (_2590)
                _2591 <= _150;
    end
    assign _2582 = 5'b01100;
    assign _2583 = _2496 == _2582;
    assign _2584 = _2493 & _2583;
    always @(posedge _316) begin
        if (_314)
            _2585 <= _764;
        else
            if (_2584)
                _2585 <= _150;
    end
    assign _2576 = 5'b01011;
    assign _2577 = _2496 == _2576;
    assign _2578 = _2493 & _2577;
    always @(posedge _316) begin
        if (_314)
            _2579 <= _764;
        else
            if (_2578)
                _2579 <= _150;
    end
    assign _2570 = 5'b01010;
    assign _2571 = _2496 == _2570;
    assign _2572 = _2493 & _2571;
    always @(posedge _316) begin
        if (_314)
            _2573 <= _764;
        else
            if (_2572)
                _2573 <= _150;
    end
    assign _2564 = 5'b01001;
    assign _2565 = _2496 == _2564;
    assign _2566 = _2493 & _2565;
    always @(posedge _316) begin
        if (_314)
            _2567 <= _764;
        else
            if (_2566)
                _2567 <= _150;
    end
    assign _2558 = 5'b01000;
    assign _2559 = _2496 == _2558;
    assign _2560 = _2493 & _2559;
    always @(posedge _316) begin
        if (_314)
            _2561 <= _764;
        else
            if (_2560)
                _2561 <= _150;
    end
    assign _2552 = 5'b00111;
    assign _2553 = _2496 == _2552;
    assign _2554 = _2493 & _2553;
    always @(posedge _316) begin
        if (_314)
            _2555 <= _764;
        else
            if (_2554)
                _2555 <= _150;
    end
    assign _2546 = 5'b00110;
    assign _2547 = _2496 == _2546;
    assign _2548 = _2493 & _2547;
    always @(posedge _316) begin
        if (_314)
            _2549 <= _764;
        else
            if (_2548)
                _2549 <= _150;
    end
    assign _2540 = 5'b00101;
    assign _2541 = _2496 == _2540;
    assign _2542 = _2493 & _2541;
    always @(posedge _316) begin
        if (_314)
            _2543 <= _764;
        else
            if (_2542)
                _2543 <= _150;
    end
    assign _2534 = 5'b00100;
    assign _2535 = _2496 == _2534;
    assign _2536 = _2493 & _2535;
    always @(posedge _316) begin
        if (_314)
            _2537 <= _764;
        else
            if (_2536)
                _2537 <= _150;
    end
    assign _2528 = 5'b00011;
    assign _2529 = _2496 == _2528;
    assign _2530 = _2493 & _2529;
    always @(posedge _316) begin
        if (_314)
            _2531 <= _764;
        else
            if (_2530)
                _2531 <= _150;
    end
    assign _2522 = 5'b00010;
    assign _2523 = _2496 == _2522;
    assign _2524 = _2493 & _2523;
    always @(posedge _316) begin
        if (_314)
            _2525 <= _764;
        else
            if (_2524)
                _2525 <= _150;
    end
    assign _2517 = _2496 == _1989;
    assign _2518 = _2493 & _2517;
    always @(posedge _316) begin
        if (_314)
            _2519 <= _764;
        else
            if (_2518)
                _2519 <= _150;
    end
    assign _2498 = _2496 + _1989;
    assign _2499 = _2493 ? _2498 : _2496;
    assign _85 = _2499;
    always @(posedge _316) begin
        if (_314)
            _2496 <= _1987;
        else
            _2496 <= _85;
    end
    assign _2511 = _2496 == _1987;
    assign _2512 = _2493 & _2511;
    always @(posedge _316) begin
        if (_314)
            _2513 <= _764;
        else
            if (_2512)
                _2513 <= _150;
    end
    assign _2506 = _2504 + _1989;
    assign _2507 = _2501 ? _2506 : _2504;
    assign _86 = _2507;
    always @(posedge _316) begin
        if (_314)
            _2504 <= _1987;
        else
            _2504 <= _86;
    end
    always @* begin
        case (_2504)
        0:
            _2700 <= _2513;
        1:
            _2700 <= _2519;
        2:
            _2700 <= _2525;
        3:
            _2700 <= _2531;
        4:
            _2700 <= _2537;
        5:
            _2700 <= _2543;
        6:
            _2700 <= _2549;
        7:
            _2700 <= _2555;
        8:
            _2700 <= _2561;
        9:
            _2700 <= _2567;
        10:
            _2700 <= _2573;
        11:
            _2700 <= _2579;
        12:
            _2700 <= _2585;
        13:
            _2700 <= _2591;
        14:
            _2700 <= _2597;
        15:
            _2700 <= _2603;
        16:
            _2700 <= _2609;
        17:
            _2700 <= _2615;
        18:
            _2700 <= _2621;
        19:
            _2700 <= _2627;
        20:
            _2700 <= _2633;
        21:
            _2700 <= _2639;
        22:
            _2700 <= _2645;
        23:
            _2700 <= _2651;
        24:
            _2700 <= _2657;
        25:
            _2700 <= _2663;
        26:
            _2700 <= _2669;
        27:
            _2700 <= _2675;
        28:
            _2700 <= _2681;
        29:
            _2700 <= _2687;
        30:
            _2700 <= _2693;
        default:
            _2700 <= _2699;
        endcase
    end
    assign _2701 = 32'b00000000000000000000000000000001;
    assign _2702 = ts_reg + _2701;
    assign _90 = _2702;
    always @(posedge _316) begin
        if (_314)
            ts_reg <= _2104;
        else
            ts_reg <= _90;
    end
    assign _2704 = 2'b00;
    assign _2413 = { _1964,
                     f_unexp_now };
    assign _2415 = f_amb_now ? _2704 : _2413;
    always @(posedge _316) begin
        if (_314)
            _2705 <= _2704;
        else
            _2705 <= _2415;
    end
    always @(posedge _316) begin
        if (_314)
            _2708 <= _1832;
        else
            _2708 <= f_viol_now;
    end
    always @(posedge _316) begin
        if (_314)
            _2711 <= _2704;
        else
            _2711 <= f_winner;
    end
    always @(posedge _316) begin
        if (_314)
            _2714 <= _1832;
        else
            _2714 <= _1712;
    end
    assign _2715 = _1262[60:60];
    assign _2716 = f_in_eval & _2715;
    assign _2717 = ~ _1848;
    assign _2858 = _103 & _2857;
    assign _2859 = ~ _2858;
    assign _2739 = _1262[23:16];
    assign _2737 = _1279[86:79];
    assign _2736 = _1273[86:79];
    assign _2735 = _1267[86:79];
    assign _2734 = _909[86:79];
    always @* begin
        case (f_winner)
        0:
            _2738 <= _2734;
        1:
            _2738 <= _2735;
        2:
            _2738 <= _2736;
        default:
            _2738 <= _2737;
        endcase
    end
    assign _2740 = _893 ? _2739 : _2738;
    assign _2741 = _2740 & _2731;
    assign _2732 = ~ _2731;
    assign _2733 = f_poe & _2732;
    assign _2742 = _2733 | _2741;
    assign _2776 = _2742 | _2775;
    assign _2777 = _2721 ? _2776 : f_poe;
    assign _2779 = _323 ? _764 : _2777;
    assign _2781 = _1908 ? _764 : _2779;
    assign _100 = _2781;
    always @(posedge _316) begin
        if (_314)
            f_poe <= _764;
        else
            f_poe <= _100;
    end
    assign _2860 = f_poe & _2859;
    assign _103 = host_open_drain;
    assign _4645 = ~ _103;
    assign _2855 = f_lane1_out & _2849;
    assign _2854 = ~ f_lane1_out;
    assign _2852 = ~ f_lane0_out;
    assign _2853 = _2852 & _2849;
    assign _2851 = f_lane0_out & _2849;
    assign _2850 = ~ f_lane0_out;
    assign _2849 = f_pout[0:0];
    assign _2848 = _333[2:0];
    always @* begin
        case (_2848)
        0:
            _2856 <= _2849;
        1:
            _2856 <= f_lane0_out;
        2:
            _2856 <= _2850;
        3:
            _2856 <= _2851;
        4:
            _2856 <= _2853;
        5:
            _2856 <= f_lane1_out;
        6:
            _2856 <= _2854;
        default:
            _2856 <= _2855;
        endcase
    end
    assign _2846 = f_lane1_out & _2840;
    assign _2845 = ~ f_lane1_out;
    assign _2843 = ~ f_lane0_out;
    assign _2844 = _2843 & _2840;
    assign _2842 = f_lane0_out & _2840;
    assign _2841 = ~ f_lane0_out;
    assign _2840 = f_pout[1:1];
    assign _2839 = _333[5:3];
    always @* begin
        case (_2839)
        0:
            _2847 <= _2840;
        1:
            _2847 <= f_lane0_out;
        2:
            _2847 <= _2841;
        3:
            _2847 <= _2842;
        4:
            _2847 <= _2844;
        5:
            _2847 <= f_lane1_out;
        6:
            _2847 <= _2845;
        default:
            _2847 <= _2846;
        endcase
    end
    assign _2837 = f_lane1_out & _2831;
    assign _2836 = ~ f_lane1_out;
    assign _2834 = ~ f_lane0_out;
    assign _2835 = _2834 & _2831;
    assign _2833 = f_lane0_out & _2831;
    assign _2832 = ~ f_lane0_out;
    assign _2831 = f_pout[2:2];
    assign _2830 = _333[8:6];
    always @* begin
        case (_2830)
        0:
            _2838 <= _2831;
        1:
            _2838 <= f_lane0_out;
        2:
            _2838 <= _2832;
        3:
            _2838 <= _2833;
        4:
            _2838 <= _2835;
        5:
            _2838 <= f_lane1_out;
        6:
            _2838 <= _2836;
        default:
            _2838 <= _2837;
        endcase
    end
    assign _2828 = f_lane1_out & _2822;
    assign _2827 = ~ f_lane1_out;
    assign _2825 = ~ f_lane0_out;
    assign _2826 = _2825 & _2822;
    assign _2824 = f_lane0_out & _2822;
    assign _2823 = ~ f_lane0_out;
    assign _2822 = f_pout[3:3];
    assign _2821 = _333[11:9];
    always @* begin
        case (_2821)
        0:
            _2829 <= _2822;
        1:
            _2829 <= f_lane0_out;
        2:
            _2829 <= _2823;
        3:
            _2829 <= _2824;
        4:
            _2829 <= _2826;
        5:
            _2829 <= f_lane1_out;
        6:
            _2829 <= _2827;
        default:
            _2829 <= _2828;
        endcase
    end
    assign _2819 = f_lane1_out & _2813;
    assign _2818 = ~ f_lane1_out;
    assign _2816 = ~ f_lane0_out;
    assign _2817 = _2816 & _2813;
    assign _2815 = f_lane0_out & _2813;
    assign _2814 = ~ f_lane0_out;
    assign _2813 = f_pout[4:4];
    assign _2812 = _333[14:12];
    always @* begin
        case (_2812)
        0:
            _2820 <= _2813;
        1:
            _2820 <= f_lane0_out;
        2:
            _2820 <= _2814;
        3:
            _2820 <= _2815;
        4:
            _2820 <= _2817;
        5:
            _2820 <= f_lane1_out;
        6:
            _2820 <= _2818;
        default:
            _2820 <= _2819;
        endcase
    end
    assign _2810 = f_lane1_out & _2804;
    assign _2809 = ~ f_lane1_out;
    assign _2807 = ~ f_lane0_out;
    assign _2808 = _2807 & _2804;
    assign _2806 = f_lane0_out & _2804;
    assign _2805 = ~ f_lane0_out;
    assign _2804 = f_pout[5:5];
    assign _2803 = _333[17:15];
    always @* begin
        case (_2803)
        0:
            _2811 <= _2804;
        1:
            _2811 <= f_lane0_out;
        2:
            _2811 <= _2805;
        3:
            _2811 <= _2806;
        4:
            _2811 <= _2808;
        5:
            _2811 <= f_lane1_out;
        6:
            _2811 <= _2809;
        default:
            _2811 <= _2810;
        endcase
    end
    assign _2801 = f_lane1_out & _2795;
    assign _2800 = ~ f_lane1_out;
    assign _2798 = ~ f_lane0_out;
    assign _2799 = _2798 & _2795;
    assign _2797 = f_lane0_out & _2795;
    assign _2796 = ~ f_lane0_out;
    assign _2795 = f_pout[6:6];
    assign _2794 = _333[20:18];
    always @* begin
        case (_2794)
        0:
            _2802 <= _2795;
        1:
            _2802 <= f_lane0_out;
        2:
            _2802 <= _2796;
        3:
            _2802 <= _2797;
        4:
            _2802 <= _2799;
        5:
            _2802 <= f_lane1_out;
        6:
            _2802 <= _2800;
        default:
            _2802 <= _2801;
        endcase
    end
    assign _2792 = f_lane1_out & _2786;
    assign _2791 = ~ f_lane1_out;
    assign _2789 = ~ f_lane0_out;
    assign _2790 = _2789 & _2786;
    assign _2788 = f_lane0_out & _2786;
    assign _2787 = ~ f_lane0_out;
    assign _4637 = { _4635,
                     _4634 };
    assign _4634 = _1189[0:0];
    assign _4635 = { _4634,
                     _4634 };
    assign _4636 = { _4635,
                     _4635 };
    assign _4638 = { _4636,
                     _4637 };
    assign _4639 = { _4638,
                     _4634 };
    assign _4640 = _4639 & _2775;
    assign _2773 = _2769 & _2767;
    assign _2772 = _2769 & _2765;
    assign _2771 = _2769 & _2762;
    assign _2769 = ~ _2756;
    assign _2770 = _2769 & _2759;
    assign _2767 = _2764 & _2761;
    assign _2768 = _2756 & _2767;
    assign _2764 = ~ _2757;
    assign _2765 = _2764 & _2758;
    assign _2766 = _2756 & _2765;
    assign _2761 = ~ _2758;
    assign _2762 = _2757 & _2761;
    assign _2763 = _2756 & _2762;
    assign _2758 = _2755[0:0];
    assign _2757 = _2755[1:1];
    assign _2759 = _2757 & _2758;
    assign _2756 = _2755[2:2];
    assign _2760 = _2756 & _2759;
    assign _2774 = { _2760,
                     _2763,
                     _2766,
                     _2768,
                     _2770,
                     _2771,
                     _2772,
                     _2773 };
    assign _2743 = ~ _893;
    assign _2749 = _2743 & _2748;
    assign _2775 = _2749 ? _2774 : _764;
    assign _4632 = ~ _2775;
    assign _4628 = _1262[15:8];
    assign _4626 = _1279[78:71];
    assign _4625 = _1273[78:71];
    assign _4624 = _1267[78:71];
    assign _4623 = _909[78:71];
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
    assign _4629 = _893 ? _4628 : _4627;
    assign _4630 = _4629 & _2731;
    assign _2730 = _1262[7:0];
    assign _2728 = _1279[70:63];
    assign _2727 = _1273[70:63];
    assign _2726 = _1267[70:63];
    assign _2725 = _909[70:63];
    always @* begin
        case (f_winner)
        0:
            _2729 <= _2725;
        1:
            _2729 <= _2726;
        2:
            _2729 <= _2727;
        default:
            _2729 <= _2728;
        endcase
    end
    assign _2731 = _893 ? _2730 : _2729;
    assign _4621 = ~ _2731;
    assign _4622 = f_pout & _4621;
    assign _4631 = _4622 | _4630;
    assign _4633 = _4631 & _4632;
    assign _4641 = _4633 | _4640;
    assign _2719 = _1210 == _2704;
    assign _2720 = _2719 | _1212;
    assign _2721 = _1713 & _2720;
    assign _4642 = _2721 ? _4641 : f_pout;
    assign _105 = host_crc_expect;
    assign _4614 = 32'b11111111111111111111111111111111;
    assign _2975 = 32'b11101101101110001000001100100000;
    assign _2973 = _2967[31:1];
    assign _2974 = { _1832,
                     _2973 };
    assign _2976 = _2974 ^ _2975;
    assign _2970 = _2967[31:1];
    assign _2971 = { _1832,
                     _2970 };
    assign _2963 = _2957[31:1];
    assign _2964 = { _1832,
                     _2963 };
    assign _2966 = _2964 ^ _2975;
    assign _2960 = _2957[31:1];
    assign _2961 = { _1832,
                     _2960 };
    assign _2953 = _2947[31:1];
    assign _2954 = { _1832,
                     _2953 };
    assign _2956 = _2954 ^ _2975;
    assign _2950 = _2947[31:1];
    assign _2951 = { _1832,
                     _2950 };
    assign _2943 = _2937[31:1];
    assign _2944 = { _1832,
                     _2943 };
    assign _2946 = _2944 ^ _2975;
    assign _2940 = _2937[31:1];
    assign _2941 = { _1832,
                     _2940 };
    assign _2933 = _2927[31:1];
    assign _2934 = { _1832,
                     _2933 };
    assign _2936 = _2934 ^ _2975;
    assign _2930 = _2927[31:1];
    assign _2931 = { _1832,
                     _2930 };
    assign _2923 = _2917[31:1];
    assign _2924 = { _1832,
                     _2923 };
    assign _2926 = _2924 ^ _2975;
    assign _2920 = _2917[31:1];
    assign _2921 = { _1832,
                     _2920 };
    assign _2913 = _2907[31:1];
    assign _2914 = { _1832,
                     _2913 };
    assign _2916 = _2914 ^ _2975;
    assign _2910 = _2907[31:1];
    assign _2911 = { _1832,
                     _2910 };
    assign _2903 = _2897[31:1];
    assign _2904 = { _1832,
                     _2903 };
    assign _2906 = _2904 ^ _2975;
    assign _2900 = _2897[31:1];
    assign _2901 = { _1832,
                     _2900 };
    assign _2894 = _308[127:120];
    assign _2893 = _308[119:112];
    assign _2892 = _308[111:104];
    assign _2891 = _308[103:96];
    assign _2890 = _308[95:88];
    assign _2889 = _308[87:80];
    assign _2888 = _308[79:72];
    assign _2887 = _308[71:64];
    assign _2886 = _308[63:56];
    assign _2885 = _308[55:48];
    assign _2884 = _308[47:40];
    assign _2883 = _308[39:32];
    assign _2882 = _308[31:24];
    assign _2881 = _308[23:16];
    assign _2880 = _308[15:8];
    assign _2879 = _308[7:0];
    assign _2876 = 13'b0000000000001;
    assign _2877 = f_sw_cnt - _2876;
    assign _2878 = _2877[3:0];
    always @* begin
        case (_2878)
        0:
            _2895 <= _2879;
        1:
            _2895 <= _2880;
        2:
            _2895 <= _2881;
        3:
            _2895 <= _2882;
        4:
            _2895 <= _2883;
        5:
            _2895 <= _2884;
        6:
            _2895 <= _2885;
        7:
            _2895 <= _2886;
        8:
            _2895 <= _2887;
        9:
            _2895 <= _2888;
        10:
            _2895 <= _2889;
        11:
            _2895 <= _2890;
        12:
            _2895 <= _2891;
        13:
            _2895 <= _2892;
        14:
            _2895 <= _2893;
        default:
            _2895 <= _2894;
        endcase
    end
    assign _2875 = 24'b000000000000000000000000;
    assign _2896 = { _2875,
                     _2895 };
    assign _2873 = f_sw_cnt == _2031;
    assign _2874 = ~ _2873;
    assign _2978 = _2874 ? _2977 : _2868;
    assign _2868 = _2863 ? _4614 : _2866;
    assign _2979 = f_sweeping ? _2978 : _2868;
    assign _106 = _2979;
    always @(posedge _316) begin
        if (_314)
            _2866 <= _4614;
        else
            _2866 <= _106;
    end
    assign _2897 = _2866 ^ _2896;
    assign _2898 = _2897[0:0];
    assign _2907 = _2898 ? _2906 : _2901;
    assign _2908 = _2907[0:0];
    assign _2917 = _2908 ? _2916 : _2911;
    assign _2918 = _2917[0:0];
    assign _2927 = _2918 ? _2926 : _2921;
    assign _2928 = _2927[0:0];
    assign _2937 = _2928 ? _2936 : _2931;
    assign _2938 = _2937[0:0];
    assign _2947 = _2938 ? _2946 : _2941;
    assign _2948 = _2947[0:0];
    assign _2957 = _2948 ? _2956 : _2951;
    assign _2958 = _2957[0:0];
    assign _2967 = _2958 ? _2966 : _2961;
    assign _2968 = _2967[0:0];
    assign _2977 = _2968 ? _2976 : _2971;
    assign _4615 = _2977 ^ _4614;
    assign f_sw_match = _4615 == _105;
    assign _4617 = f_sw_last ? f_sw_match : _4613;
    assign _4619 = _4601 ? _1832 : _4617;
    assign _4609 = f_store_we | _108;
    assign _4611 = _4609 ? _1832 : f_image_valid;
    assign _4613 = _2863 ? _1832 : _4611;
    assign _4602 = 13'b1000000000000;
    assign f_sw_last = f_sw_cnt == _4602;
    assign _4605 = f_sw_last ? _1832 : _4598;
    assign _108 = host_crc_expect_we;
    assign _4599 = _330 | _296;
    assign _4600 = _4599 | _108;
    assign _4601 = f_sweeping & _4600;
    assign _4607 = _4601 ? _1832 : _4605;
    assign _2862 = ~ f_sweeping;
    assign _4591 = _893 ? _2061 : _885;
    assign _4587 = _4453 ? _2060 : _885;
    assign _1976 = 2'b11;
    assign _4578 = f_policy == _1976;
    assign _4580 = _4578 ? _2704 : _885;
    assign _4577 = f_policy == _2061;
    assign _4582 = _4577 ? _2060 : _4580;
    assign _4576 = f_policy == _2704;
    assign _4584 = _4576 ? _2704 : _4582;
    assign _4585 = f_viol_now ? _4584 : _885;
    assign _1707 = f_chgmask3 & f_multi_eff;
    assign _1709 = _1707 == _764;
    assign _1700 = _1657 == _2013;
    assign _1695 = 16'b0000000000000000;
    assign _1696 = _1657 == _1695;
    assign _1697 = _1696 & _1677;
    assign _1694 = _1593 == _1653;
    assign _1698 = _1694 | _1697;
    assign _1701 = _1592 ? _1700 : _1698;
    assign _1691 = _1199[3:0];
    assign _1693 = _1691 == _1999;
    assign _1702 = _1693 | _1701;
    assign _1689 = _1657 == _2013;
    assign _1685 = _1657 == _1695;
    assign _1686 = _1685 & _1677;
    assign _1683 = _1593 == _1653;
    assign _1687 = _1683 | _1686;
    assign _1690 = _1592 ? _1689 : _1687;
    assign _1681 = _1644 == _2013;
    always @(posedge _316) begin
        if (_314)
            _1675 <= _458;
        else
            _1675 <= _1636;
    end
    assign _1676 = { _2031,
                     _1675 };
    assign _1677 = _1590 < _1676;
    assign _1671 = _1644 == _1695;
    assign _1678 = _1671 & _1677;
    assign _1669 = _1593 == _1641;
    assign _1679 = _1669 | _1678;
    assign _1682 = _1592 ? _1681 : _1679;
    assign _1668 = _1279[104:103];
    always @* begin
        case (_1668)
        0:
            _1703 <= vdd;
        1:
            _1703 <= _1682;
        2:
            _1703 <= _1690;
        default:
            _1703 <= _1702;
        endcase
    end
    assign _1667 = ~ _1212;
    assign _1704 = _1667 | _1703;
    assign _1664 = _1279[62:62];
    assign _1662 = _1279[61:58];
    always @* begin
        case (_1662)
        0:
            _1663 <= vdd;
        1:
            _1663 <= _1186;
        2:
            _1663 <= _1190;
        3:
            _1663 <= _1194;
        4:
            _1663 <= _1196;
        5:
            _1663 <= _746;
        6:
            _1663 <= _1200;
        7:
            _1663 <= _1203;
        8:
            _1663 <= _663;
        9:
            _1663 <= _666;
        10:
            _1663 <= _669;
        11:
            _1663 <= _672;
        12:
            _1663 <= _651;
        13:
            _1663 <= _654;
        14:
            _1663 <= _657;
        default:
            _1663 <= _660;
        endcase
    end
    assign _1665 = _1663 ^ _1664;
    assign _1657 = _1279[57:42];
    assign _1659 = _1657 == _2013;
    assign _1652 = 17'b00000000000000000;
    assign _1648 = _1594[57:42];
    assign _1649 = { gnd,
                     _1648 };
    assign _1650 = _1649 + _1637;
    always @(posedge _316) begin
        if (_314)
            _1653 <= _1652;
        else
            _1653 <= _1650;
    end
    assign _1654 = _1653 < _1593;
    assign _1655 = ~ _1654;
    assign _1644 = _1279[41:26];
    assign _1646 = _1644 == _1695;
    assign _1628 = _1598[0:0];
    assign _1630 = _1628 ? _1148 : _458;
    assign _1625 = _1598[1:1];
    assign _1627 = _1625 ? _1127 : _458;
    assign _1631 = _1627 < _1630;
    assign _1632 = _1631 ? _1630 : _1627;
    assign _1620 = _1598[2:2];
    assign _1622 = _1620 ? _1104 : _458;
    assign _1617 = _1598[3:3];
    assign _1619 = _1617 ? _1083 : _458;
    assign _1623 = _1619 < _1622;
    assign _1624 = _1623 ? _1622 : _1619;
    assign _1633 = _1624 < _1632;
    assign _1634 = _1633 ? _1632 : _1624;
    assign _1610 = _1598[4:4];
    assign _1612 = _1610 ? _1058 : _458;
    assign _1607 = _1598[5:5];
    assign _1609 = _1607 ? _1037 : _458;
    assign _1613 = _1609 < _1612;
    assign _1614 = _1613 ? _1612 : _1609;
    assign _1602 = _1598[6:6];
    assign _1604 = _1602 ? _1014 : _458;
    assign _1598 = _1594[23:16];
    assign _1599 = _1598[7:7];
    assign _1601 = _1599 ? _993 : _458;
    assign _1605 = _1601 < _1604;
    assign _1606 = _1605 ? _1604 : _1601;
    assign _1615 = _1606 < _1614;
    assign _1616 = _1615 ? _1614 : _1606;
    assign _1635 = _1616 < _1634;
    assign _1636 = _1635 ? _1634 : _1616;
    assign _1597 = 14'b00000000000000;
    assign _1637 = { _1597,
                     _1636 };
    assign _1594 = _968[511:400];
    assign _1595 = _1594[41:26];
    assign _1596 = { gnd,
                     _1595 };
    assign _1638 = _1596 + _1637;
    always @(posedge _316) begin
        if (_314)
            _1641 <= _1652;
        else
            _1641 <= _1638;
    end
    assign _1593 = { gnd,
                     _1590 };
    assign _1642 = _1593 < _1641;
    assign _1643 = ~ _1642;
    assign _1647 = _1643 | _1646;
    assign _1656 = _1647 & _1655;
    assign _1589 = _1279[25:24];
    always @* begin
        case (_1589)
        0:
            _1590 <= _941;
        1:
            _1590 <= _944;
        2:
            _1590 <= _947;
        default:
            _1590 <= _947;
        endcase
    end
    assign _1592 = _1590 == _2013;
    assign _1660 = _1592 ? _1659 : _1656;
    assign _1583 = f_changed_all & f_chgmask3;
    assign _1585 = _1583 == _764;
    assign _1586 = ~ _1585;
    assign _1582 = f_chgmask3 == _764;
    assign _1587 = _1582 | _1586;
    assign _1576 = _1279[7:0];
    assign _1574 = _1279[15:8];
    assign _1575 = _913 ^ _1574;
    assign _1577 = _1575 & _1576;
    assign _1579 = _1577 == _764;
    assign _1580 = f_valid3 & _1579;
    assign _1588 = _1580 & _1587;
    assign _1661 = _1588 & _1660;
    assign _1666 = _1661 & _1665;
    assign _1705 = _1666 & _1704;
    assign _1706 = f_in_eval & _1705;
    assign _1710 = _1706 & _1709;
    assign f_fire3 = _1710 & _1294;
    assign _1258 = f_chgmask0 & f_multi_eff;
    assign _1260 = _1258 == _764;
    assign _1246 = _1176 == _2013;
    assign _1242 = _1176 == _1695;
    assign _1243 = _1242 & _1223;
    assign _1240 = _951 == _1172;
    assign _1244 = _1240 | _1243;
    assign _1247 = _950 ? _1246 : _1244;
    assign _1237 = _1199[3:0];
    assign _1239 = _1237 == _1999;
    assign _1248 = _1239 | _1247;
    assign _1235 = _1176 == _2013;
    assign _1231 = _1176 == _1695;
    assign _1232 = _1231 & _1223;
    assign _1229 = _951 == _1172;
    assign _1233 = _1229 | _1232;
    assign _1236 = _950 ? _1235 : _1233;
    assign _1227 = _1163 == _2013;
    always @(posedge _316) begin
        if (_314)
            _1221 <= _458;
        else
            _1221 <= _1155;
    end
    assign _1222 = { _2031,
                     _1221 };
    assign _1223 = _948 < _1222;
    assign _1217 = _1163 == _1695;
    assign _1224 = _1217 & _1223;
    assign _1215 = _951 == _1160;
    assign _1225 = _1215 | _1224;
    assign _1228 = _950 ? _1227 : _1225;
    assign _1214 = _909[104:103];
    always @* begin
        case (_1214)
        0:
            _1249 <= vdd;
        1:
            _1249 <= _1228;
        2:
            _1249 <= _1236;
        default:
            _1249 <= _1248;
        endcase
    end
    assign _1213 = ~ _1212;
    assign _1250 = _1213 | _1249;
    assign _1205 = _909[62:62];
    assign _1181 = _909[61:58];
    always @* begin
        case (_1181)
        0:
            _1204 <= vdd;
        1:
            _1204 <= _1186;
        2:
            _1204 <= _1190;
        3:
            _1204 <= _1194;
        4:
            _1204 <= _1196;
        5:
            _1204 <= _746;
        6:
            _1204 <= _1200;
        7:
            _1204 <= _1203;
        8:
            _1204 <= _663;
        9:
            _1204 <= _666;
        10:
            _1204 <= _669;
        11:
            _1204 <= _672;
        12:
            _1204 <= _651;
        13:
            _1204 <= _654;
        14:
            _1204 <= _657;
        default:
            _1204 <= _660;
        endcase
    end
    assign _1206 = _1204 ^ _1205;
    assign _1176 = _909[57:42];
    assign _1178 = _1176 == _2013;
    assign _1167 = _969[57:42];
    assign _1168 = { gnd,
                     _1167 };
    assign _1169 = _1168 + _1156;
    always @(posedge _316) begin
        if (_314)
            _1172 <= _1652;
        else
            _1172 <= _1169;
    end
    assign _1173 = _1172 < _951;
    assign _1174 = ~ _1173;
    assign _1163 = _909[41:26];
    assign _1165 = _1163 == _1695;
    assign _1129 = _973[0:0];
    assign _1149 = _1129 ? _1148 : _458;
    assign _1108 = _973[1:1];
    assign _1128 = _1108 ? _1127 : _458;
    assign _1150 = _1128 < _1149;
    assign _1151 = _1150 ? _1149 : _1128;
    assign _1085 = _973[2:2];
    assign _1105 = _1085 ? _1104 : _458;
    assign _1064 = _973[3:3];
    assign _1084 = _1064 ? _1083 : _458;
    assign _1106 = _1084 < _1105;
    assign _1107 = _1106 ? _1105 : _1084;
    assign _1152 = _1107 < _1151;
    assign _1153 = _1152 ? _1151 : _1107;
    assign _1039 = _973[4:4];
    assign _1059 = _1039 ? _1058 : _458;
    assign _1018 = _973[5:5];
    assign _1038 = _1018 ? _1037 : _458;
    assign _1060 = _1038 < _1059;
    assign _1061 = _1060 ? _1059 : _1038;
    assign _995 = _973[6:6];
    assign _1015 = _995 ? _1014 : _458;
    assign _973 = _969[23:16];
    assign _974 = _973[7:7];
    assign _994 = _974 ? _993 : _458;
    assign _1016 = _994 < _1015;
    assign _1017 = _1016 ? _1015 : _994;
    assign _1062 = _1017 < _1061;
    assign _1063 = _1062 ? _1061 : _1017;
    assign _1154 = _1063 < _1153;
    assign _1155 = _1154 ? _1153 : _1063;
    assign _1156 = { _1597,
                     _1155 };
    assign _969 = _968[175:64];
    assign _970 = _969[41:26];
    assign _971 = { gnd,
                    _970 };
    assign _1157 = _971 + _1156;
    always @(posedge _316) begin
        if (_314)
            _1160 <= _1652;
        else
            _1160 <= _1157;
    end
    assign _951 = { gnd,
                    _948 };
    assign _1161 = _951 < _1160;
    assign _1162 = ~ _1161;
    assign _1166 = _1162 | _1165;
    assign _1175 = _1166 & _1174;
    assign _938 = _909[25:24];
    always @* begin
        case (_938)
        0:
            _948 <= _941;
        1:
            _948 <= _944;
        2:
            _948 <= _947;
        default:
            _948 <= _947;
        endcase
    end
    assign _950 = _948 == _2013;
    assign _1179 = _950 ? _1178 : _1175;
    assign _932 = f_changed_all & f_chgmask0;
    assign _934 = _932 == _764;
    assign _935 = ~ _934;
    assign _923 = f_chgmask0 == _764;
    assign _936 = _923 | _935;
    assign _916 = _909[7:0];
    assign _914 = _909[15:8];
    assign _915 = _913 ^ _914;
    assign _917 = _915 & _916;
    assign _919 = _917 == _764;
    assign _897 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    assign _4561 = _890 + _488;
    assign _4557 = _4453 ? _458 : _890;
    assign _4552 = f_policy == _2061;
    assign _4554 = _4552 ? _458 : _890;
    assign _1967 = f_changed_all & f_watch;
    assign _1969 = _1967 == _764;
    assign _1970 = ~ _1969;
    assign _1965 = ~ _1712;
    assign _1966 = f_in_eval & _1965;
    assign f_unexp_now = _1966 & _1970;
    assign _2983 = ~ f_amb_now;
    assign _2984 = _1964 & _2983;
    assign _2986 = _2984 ? _1834 : _2982;
    assign _2987 = _1712 ? _2982 : _2986;
    assign _2982 = _1713 ? _1832 : _1962;
    assign _2980 = _885 == _2061;
    assign _2988 = _2980 ? _2987 : _2982;
    assign _109 = _2988;
    always @(posedge _316) begin
        if (_314)
            _1962 <= _1832;
        else
            _1962 <= _109;
    end
    assign _1963 = ~ _1962;
    assign _4543 = 16'b0000000000000001;
    assign _4544 = _941 + _4543;
    assign _4540 = _941 == _2013;
    assign _4541 = ~ _4540;
    assign _4542 = _4501 & _4541;
    assign _4545 = _4542 ? _4544 : _941;
    assign _4485 = _1262[26:24];
    assign _4483 = _1279[93:91];
    assign _4482 = _1273[93:91];
    assign _4481 = _1267[93:91];
    assign _4480 = _909[93:91];
    assign _1568 = f_chgmask2 & f_multi_eff;
    assign _1570 = _1568 == _764;
    assign _1561 = _1518 == _2013;
    assign _1557 = _1518 == _1695;
    assign _1558 = _1557 & _1538;
    assign _1555 = _1454 == _1514;
    assign _1559 = _1555 | _1558;
    assign _1562 = _1453 ? _1561 : _1559;
    assign _1552 = _1199[3:0];
    assign _1554 = _1552 == _1999;
    assign _1563 = _1554 | _1562;
    assign _1550 = _1518 == _2013;
    assign _1546 = _1518 == _1695;
    assign _1547 = _1546 & _1538;
    assign _1544 = _1454 == _1514;
    assign _1548 = _1544 | _1547;
    assign _1551 = _1453 ? _1550 : _1548;
    assign _1542 = _1505 == _2013;
    always @(posedge _316) begin
        if (_314)
            _1536 <= _458;
        else
            _1536 <= _1497;
    end
    assign _1537 = { _2031,
                     _1536 };
    assign _1538 = _1451 < _1537;
    assign _1532 = _1505 == _1695;
    assign _1539 = _1532 & _1538;
    assign _1530 = _1454 == _1502;
    assign _1540 = _1530 | _1539;
    assign _1543 = _1453 ? _1542 : _1540;
    assign _1529 = _1273[104:103];
    always @* begin
        case (_1529)
        0:
            _1564 <= vdd;
        1:
            _1564 <= _1543;
        2:
            _1564 <= _1551;
        default:
            _1564 <= _1563;
        endcase
    end
    assign _1528 = ~ _1212;
    assign _1565 = _1528 | _1564;
    assign _1525 = _1273[62:62];
    assign _1523 = _1273[61:58];
    always @* begin
        case (_1523)
        0:
            _1524 <= vdd;
        1:
            _1524 <= _1186;
        2:
            _1524 <= _1190;
        3:
            _1524 <= _1194;
        4:
            _1524 <= _1196;
        5:
            _1524 <= _746;
        6:
            _1524 <= _1200;
        7:
            _1524 <= _1203;
        8:
            _1524 <= _663;
        9:
            _1524 <= _666;
        10:
            _1524 <= _669;
        11:
            _1524 <= _672;
        12:
            _1524 <= _651;
        13:
            _1524 <= _654;
        14:
            _1524 <= _657;
        default:
            _1524 <= _660;
        endcase
    end
    assign _1526 = _1524 ^ _1525;
    assign _1518 = _1273[57:42];
    assign _1520 = _1518 == _2013;
    assign _1509 = _1455[57:42];
    assign _1510 = { gnd,
                     _1509 };
    assign _1511 = _1510 + _1498;
    always @(posedge _316) begin
        if (_314)
            _1514 <= _1652;
        else
            _1514 <= _1511;
    end
    assign _1515 = _1514 < _1454;
    assign _1516 = ~ _1515;
    assign _1505 = _1273[41:26];
    assign _1507 = _1505 == _1695;
    assign _1489 = _1459[0:0];
    assign _1491 = _1489 ? _1148 : _458;
    assign _1486 = _1459[1:1];
    assign _1488 = _1486 ? _1127 : _458;
    assign _1492 = _1488 < _1491;
    assign _1493 = _1492 ? _1491 : _1488;
    assign _1481 = _1459[2:2];
    assign _1483 = _1481 ? _1104 : _458;
    assign _1478 = _1459[3:3];
    assign _1480 = _1478 ? _1083 : _458;
    assign _1484 = _1480 < _1483;
    assign _1485 = _1484 ? _1483 : _1480;
    assign _1494 = _1485 < _1493;
    assign _1495 = _1494 ? _1493 : _1485;
    assign _1471 = _1459[4:4];
    assign _1473 = _1471 ? _1058 : _458;
    assign _1468 = _1459[5:5];
    assign _1470 = _1468 ? _1037 : _458;
    assign _1474 = _1470 < _1473;
    assign _1475 = _1474 ? _1473 : _1470;
    assign _1463 = _1459[6:6];
    assign _1465 = _1463 ? _1014 : _458;
    assign _1459 = _1455[23:16];
    assign _1460 = _1459[7:7];
    assign _1462 = _1460 ? _993 : _458;
    assign _1466 = _1462 < _1465;
    assign _1467 = _1466 ? _1465 : _1462;
    assign _1476 = _1467 < _1475;
    assign _1477 = _1476 ? _1475 : _1467;
    assign _1496 = _1477 < _1495;
    assign _1497 = _1496 ? _1495 : _1477;
    assign _1498 = { _1597,
                     _1497 };
    assign _1455 = _968[399:288];
    assign _1456 = _1455[41:26];
    assign _1457 = { gnd,
                     _1456 };
    assign _1499 = _1457 + _1498;
    always @(posedge _316) begin
        if (_314)
            _1502 <= _1652;
        else
            _1502 <= _1499;
    end
    assign _1454 = { gnd,
                     _1451 };
    assign _1503 = _1454 < _1502;
    assign _1504 = ~ _1503;
    assign _1508 = _1504 | _1507;
    assign _1517 = _1508 & _1516;
    assign _1450 = _1273[25:24];
    always @* begin
        case (_1450)
        0:
            _1451 <= _941;
        1:
            _1451 <= _944;
        2:
            _1451 <= _947;
        default:
            _1451 <= _947;
        endcase
    end
    assign _1453 = _1451 == _2013;
    assign _1521 = _1453 ? _1520 : _1517;
    assign _1444 = f_changed_all & f_chgmask2;
    assign _1446 = _1444 == _764;
    assign _1447 = ~ _1446;
    assign _1443 = f_chgmask2 == _764;
    assign _1448 = _1443 | _1447;
    assign _1437 = _1273[7:0];
    assign _1435 = _1273[15:8];
    assign _1436 = _913 ^ _1435;
    assign _1438 = _1436 & _1437;
    assign _1440 = _1438 == _764;
    assign _1441 = f_valid2 & _1440;
    assign _1449 = _1441 & _1448;
    assign _1522 = _1449 & _1521;
    assign _1527 = _1522 & _1526;
    assign _1566 = _1527 & _1565;
    assign _1567 = f_in_eval & _1566;
    assign _1571 = _1567 & _1570;
    assign f_fire2 = _1571 & _1294;
    assign _1716 = f_fire2 ? _2061 : _1976;
    assign _1293 = f_policy == _2060;
    assign f_chgmask3 = _1279[23:16];
    assign f_valid3 = _1279[111:111];
    assign _1283 = f_valid3 ? f_chgmask3 : _764;
    assign f_chgmask2 = _1273[23:16];
    assign f_valid2 = _1273[111:111];
    assign _1277 = f_valid2 ? f_chgmask2 : _764;
    assign _1271 = f_valid1 ? f_chgmask1 : _764;
    assign f_chgmask0 = _909[23:16];
    assign _1265 = f_valid0 ? f_chgmask0 : _764;
    assign f_watch = _1262[57:50];
    assign _1266 = f_watch | _1265;
    assign _1272 = _1266 | _1271;
    assign _1278 = _1272 | _1277;
    assign f_relevant = _1278 | _1283;
    assign _1285 = f_multi_eff & f_relevant;
    assign _1287 = _1285 == _764;
    assign _1288 = ~ _1287;
    assign f_amb_now = f_in_eval & _1288;
    assign _1290 = ~ f_amb_now;
    assign _1294 = _1290 | _1293;
    assign _1256 = _926 & f_chg_now;
    assign _2993 = _926 & f_chg_now;
    assign _2994 = _1255 | _2993;
    assign _2990 = _885 == _2061;
    assign _2992 = _2990 ? _764 : _1255;
    assign _2989 = _885 == _2060;
    assign _2995 = _2989 ? _2994 : _2992;
    assign _2997 = _1908 ? _764 : _2995;
    assign _110 = _2997;
    always @(posedge _316) begin
        if (_314)
            _1255 <= _764;
        else
            _1255 <= _110;
    end
    assign f_multi_eff = _1255 | _1256;
    assign _1429 = f_chgmask1 & f_multi_eff;
    assign _1431 = _1429 == _764;
    assign _1422 = _1379 == _2013;
    assign _1418 = _1379 == _1695;
    assign _1419 = _1418 & _1399;
    assign _1416 = _1315 == _1375;
    assign _1420 = _1416 | _1419;
    assign _1423 = _1314 ? _1422 : _1420;
    assign _1413 = _1199[3:0];
    assign _1415 = _1413 == _1999;
    assign _1424 = _1415 | _1423;
    assign _1411 = _1379 == _2013;
    assign _1407 = _1379 == _1695;
    assign _1408 = _1407 & _1399;
    assign _1405 = _1315 == _1375;
    assign _1409 = _1405 | _1408;
    assign _1412 = _1314 ? _1411 : _1409;
    assign _1403 = _1366 == _2013;
    always @(posedge _316) begin
        if (_314)
            _1397 <= _458;
        else
            _1397 <= _1358;
    end
    assign _1398 = { _2031,
                     _1397 };
    assign _1399 = _1312 < _1398;
    assign _1393 = _1366 == _1695;
    assign _1400 = _1393 & _1399;
    assign _1391 = _1315 == _1363;
    assign _1401 = _1391 | _1400;
    assign _1404 = _1314 ? _1403 : _1401;
    assign _1390 = _1267[104:103];
    always @* begin
        case (_1390)
        0:
            _1425 <= vdd;
        1:
            _1425 <= _1404;
        2:
            _1425 <= _1412;
        default:
            _1425 <= _1424;
        endcase
    end
    assign _112 = host_role;
    assign _2998 = _1908 ? _112 : _1210;
    assign _113 = _2998;
    always @(posedge _316) begin
        if (_314)
            _1210 <= _2704;
        else
            _1210 <= _113;
    end
    assign _1212 = _1210 == _2061;
    assign _1389 = ~ _1212;
    assign _1426 = _1389 | _1425;
    assign _1386 = _1267[62:62];
    assign _3002 = _642 ? _1834 : _3000;
    assign _3000 = _612 ? _1834 : _660;
    assign _3003 = _597 ? _3002 : _3000;
    assign _3005 = _499 ? _1832 : _3003;
    assign _3007 = _497 ? _1832 : _3005;
    assign _114 = _3007;
    always @(posedge _316) begin
        if (_314)
            _660 <= _1832;
        else
            _660 <= _114;
    end
    assign _3014 = _3013 ^ _119;
    assign _3015 = _3014 & _117;
    assign _3017 = _3015 == _1695;
    assign _3008 = ~ _182;
    assign _3018 = _3008 & _3017;
    assign _3020 = _3018 ? _1834 : _657;
    assign _3021 = _778 ? _3020 : _657;
    assign _3022 = _642 ? _657 : _3021;
    assign _3023 = _597 ? _3022 : _657;
    assign _3025 = _499 ? _1832 : _3023;
    assign _3027 = _497 ? _1832 : _3025;
    assign _115 = _3027;
    always @(posedge _316) begin
        if (_314)
            _657 <= _1832;
        else
            _657 <= _115;
    end
    assign _117 = host_lane1_sync_mask;
    assign _119 = host_lane1_sync;
    assign _3065 = g_crc[31:16];
    assign _3066 = _3065 ^ _119;
    assign _3067 = _3066 & _117;
    assign _3069 = _3067 == _1695;
    assign _3040 = _633 == _3039;
    assign _3041 = ~ _3040;
    assign _3043 = _3034 ? _3042 : g_crc_bad;
    assign _3044 = _778 ? _3043 : g_crc_bad;
    assign _3045 = _642 ? g_crc_bad : _3044;
    assign _3046 = _597 ? _3045 : g_crc_bad;
    assign _3048 = _499 ? _1832 : _3046;
    assign _120 = _3048;
    always @(posedge _316) begin
        if (_314)
            g_crc_bad <= _1832;
        else
            g_crc_bad <= _120;
    end
    assign _3042 = g_crc_bad | _3041;
    assign _3059 = ~ _3042;
    assign _3057 = 6'b000001;
    assign _3058 = g_left == _3057;
    assign _3060 = _3058 ? _3059 : _654;
    assign _3061 = _3034 ? _3060 : _654;
    assign _3062 = _778 ? _3061 : _654;
    assign _3063 = _642 ? _654 : _3062;
    assign _3064 = _597 ? _3063 : _654;
    assign _3052 = ~ _497;
    assign _3050 = ~ _499;
    assign _3049 = _808 & _182;
    assign _3051 = _3049 & _3050;
    assign _3053 = _3051 & _3052;
    assign _121 = _3053;
    always @(posedge _316) begin
        if (_314)
            g_resid_chk <= _1832;
        else
            g_resid_chk <= _121;
    end
    assign _3070 = g_resid_chk ? _3069 : _3064;
    assign _3072 = _499 ? _1832 : _3070;
    assign _3074 = _497 ? _1832 : _3072;
    assign _122 = _3074;
    always @(posedge _316) begin
        if (_314)
            _654 <= _1832;
        else
            _654 <= _122;
    end
    assign _3078 = _487 ? _1834 : _3076;
    assign _3076 = _456 ? _1834 : _672;
    assign _3079 = _441 ? _3078 : _3076;
    assign _3081 = _339 ? _1832 : _3079;
    assign _3083 = _337 ? _1832 : _3081;
    assign _123 = _3083;
    always @(posedge _316) begin
        if (_314)
            _672 <= _1832;
        else
            _672 <= _123;
    end
    assign _3090 = _3089 ^ _128;
    assign _3091 = _3090 & _126;
    assign _3093 = _3091 == _1695;
    assign _3084 = ~ _243;
    assign _3094 = _3084 & _3093;
    assign _3096 = _3094 ? _1834 : _669;
    assign _3097 = _675 ? _3096 : _669;
    assign _3098 = _487 ? _669 : _3097;
    assign _3099 = _441 ? _3098 : _669;
    assign _3101 = _339 ? _1832 : _3099;
    assign _3103 = _337 ? _1832 : _3101;
    assign _124 = _3103;
    always @(posedge _316) begin
        if (_314)
            _669 <= _1832;
        else
            _669 <= _124;
    end
    assign _126 = host_lane0_sync_mask;
    assign _128 = host_lane0_sync;
    assign _3141 = g_crc_0[31:16];
    assign _3142 = _3141 ^ _128;
    assign _3143 = _3142 & _126;
    assign _3145 = _3143 == _1695;
    assign _3116 = _477 == _3115;
    assign _3117 = ~ _3116;
    assign _3119 = _3110 ? _3118 : g_crc_bad_0;
    assign _3120 = _675 ? _3119 : g_crc_bad_0;
    assign _3121 = _487 ? g_crc_bad_0 : _3120;
    assign _3122 = _441 ? _3121 : g_crc_bad_0;
    assign _3124 = _339 ? _1832 : _3122;
    assign _129 = _3124;
    always @(posedge _316) begin
        if (_314)
            g_crc_bad_0 <= _1832;
        else
            g_crc_bad_0 <= _129;
    end
    assign _3118 = g_crc_bad_0 | _3117;
    assign _3135 = ~ _3118;
    assign _3134 = g_left_0 == _3057;
    assign _3136 = _3134 ? _3135 : _666;
    assign _3137 = _3110 ? _3136 : _666;
    assign _3138 = _675 ? _3137 : _666;
    assign _3139 = _487 ? _666 : _3138;
    assign _3140 = _441 ? _3139 : _666;
    assign _3128 = ~ _337;
    assign _3126 = ~ _339;
    assign _3125 = _705 & _243;
    assign _3127 = _3125 & _3126;
    assign _3129 = _3127 & _3128;
    assign _130 = _3129;
    always @(posedge _316) begin
        if (_314)
            g_resid_chk_0 <= _1832;
        else
            g_resid_chk_0 <= _130;
    end
    assign _3146 = g_resid_chk_0 ? _3145 : _3140;
    assign _3148 = _339 ? _1832 : _3146;
    assign _3150 = _337 ? _1832 : _3148;
    assign _131 = _3150;
    always @(posedge _316) begin
        if (_314)
            _666 <= _1832;
        else
            _666 <= _131;
    end
    assign _133 = host_match_addr;
    assign _1202 = _133[6:0];
    assign _1201 = _1193[7:1];
    assign _1203 = _1201 == _1202;
    assign _1198 = 16'b1010110011100001;
    assign _3155 = _1199[10:10];
    assign _3154 = _1199[12:12];
    assign _3156 = _3154 ^ _3155;
    assign _3153 = _1199[13:13];
    assign _3157 = _3153 ^ _3156;
    assign _3152 = _1199[15:15];
    assign _3158 = _3152 ^ _3157;
    assign _3151 = _1199[14:0];
    assign _3159 = { _3151,
                     _3158 };
    assign _134 = _3159;
    always @(posedge _316) begin
        if (_314)
            _1199 <= _1198;
        else
            _1199 <= _134;
    end
    assign _1200 = _1199[0:0];
    assign _745 = 6'b100000;
    assign _3176 = 6'b000000;
    assign _3172 = _138 + _3057;
    assign _3170 = _138 - _3057;
    assign _3173 = _2493 ? _3172 : _3170;
    assign _2491 = _138 == _3176;
    assign _2500 = ~ _2491;
    assign _136 = host_rx_pop;
    assign _2501 = _136 & _2500;
    assign _2492 = ~ _746;
    assign _3166 = ~ _3165;
    assign _3162 = _882 | f_eng_push;
    assign _3160 = _777 | _847;
    assign _3161 = _744 | _3160;
    assign _3163 = _3161 | _3162;
    assign _3167 = _3163 & _3166;
    assign f_rx_push = _3167;
    assign _2493 = f_rx_push & _2492;
    assign _3168 = _2493 ^ _2501;
    assign _3174 = _3168 ? _3173 : _138;
    always @(posedge _316) begin
        if (_314)
            _3177 <= _3176;
        else
            _3177 <= _3174;
    end
    assign _138 = _3177;
    assign _746 = _138 == _745;
    assign _1194 = _1193[0:0];
    assign _4254 = _1189[7:1];
    assign _4255 = { vdd,
                     _4254 };
    assign _4252 = _4244[7:7];
    assign _4251 = _4244[6:6];
    assign _4250 = _4244[5:5];
    assign _4249 = _4244[4:4];
    assign _4248 = _4244[3:3];
    assign _4247 = _4244[2:2];
    assign _4246 = _4244[1:1];
    assign _4245 = _4244[0:0];
    assign _4253 = { _4245,
                     _4246,
                     _4247,
                     _4248,
                     _4249,
                     _4250,
                     _4251,
                     _4252 };
    assign _4237 = _281 + _3057;
    assign _4235 = _281 - _3057;
    assign _4238 = _3194 ? _4237 : _4235;
    assign _748 = _281 == _745;
    assign _3193 = ~ _748;
    assign _3190 = ~ _279;
    assign _140 = host_tx_push;
    assign _3191 = _140 & _3190;
    assign _739 = ~ _705;
    assign _733 = g_bitpos_0 + _488;
    assign _728 = ~ _471;
    assign g_tx_bit = _718 & _726;
    assign _729 = g_tx_bit & _728;
    assign _730 = _729 & g_data_left_0;
    assign _731 = _699 | _730;
    assign _734 = _731 ? _733 : g_bitpos_0;
    assign _736 = _734 == _458;
    assign _737 = ~ _736;
    assign _708 = _707 & _275;
    assign _738 = _708 & _737;
    assign _740 = _738 & _739;
    always @(posedge _316) begin
        if (_314)
            _743 <= _1832;
        else
            _743 <= _740;
    end
    assign _704 = g_bitpos_0 == _2485;
    assign _695 = g_cnt_0[5:0];
    assign _696 = _695 < _239;
    assign _697 = ~ _696;
    assign _691 = g_cnt_0[15:6];
    assign _693 = _691 == _2028;
    assign _694 = ~ _693;
    assign _698 = _694 | _697;
    assign _4225 = ~ _271;
    assign _4226 = _275 & _4225;
    assign _4229 = _4226 ? _2060 : _2061;
    assign _4218 = ~ _726;
    assign _4219 = _718 & _4218;
    assign _4220 = _663 | _4219;
    assign _4221 = _4220 | _4210;
    assign _4223 = _4221 ? _2061 : _4217;
    assign _4204 = g_run_0 + _488;
    assign _4201 = g_run_0 + _488;
    assign _4197 = vdd == g_last_0;
    assign _4195 = g_run_0 == _458;
    assign _4196 = ~ _4195;
    assign _4198 = _4196 & _4197;
    assign _4202 = _4198 ? _4201 : _488;
    assign _4193 = _253 == _2061;
    assign _4205 = _4193 ? _4204 : _4202;
    assign _4206 = _4205 == _143;
    assign _4187 = g_run_0 + _488;
    assign _4183 = gnd == g_last_0;
    assign _4181 = g_run_0 == _458;
    assign _4182 = ~ _4181;
    assign _4184 = _4182 & _4183;
    assign _4188 = _4184 ? _4187 : _488;
    assign _4179 = _253 == _2061;
    assign _4190 = _4179 ? _458 : _4188;
    assign _4191 = _4190 == _143;
    assign _4207 = _477 ? _4206 : _4191;
    assign _4208 = _466 & _4207;
    assign _4209 = ~ _4208;
    assign _4175 = g_left_0 == _3057;
    assign _4173 = g_left_0 == _3176;
    assign _4176 = _3110 ? _4175 : _4173;
    assign _4168 = g_cnt_0 + _4543;
    assign _4169 = _4168 == _688;
    assign _4166 = g_cnt_0 == _688;
    assign _4170 = _690 ? _4169 : _4166;
    assign _4164 = ~ _487;
    assign _4165 = _441 & _4164;
    assign _4171 = _4165 & _4170;
    assign _4177 = _4171 & _4176;
    assign _4210 = _4177 & _4209;
    assign _4212 = _4210 ? _1976 : _4163;
    assign _4214 = _487 ? _2704 : _4212;
    assign _4160 = _726 ? _4158 : _1976;
    assign _4156 = _370 & _368;
    assign _4158 = _4156 ? _2061 : g_mode_0;
    assign _4161 = _718 ? _4160 : _4158;
    assign _3413 = _726 ? _3412 : _3180;
    assign _3414 = _718 ? _3413 : _3180;
    assign _141 = _3414;
    always @(posedge _316) begin
        if (_314)
            _3180 <= _1832;
        else
            _3180 <= _141;
    end
    assign _4082 = ~ _3412;
    assign _4080 = ~ f_lane0_out;
    assign _4081 = _3412 ? f_lane0_out : _4080;
    always @* begin
        case (_269)
        0:
            _4083 <= _3412;
        1:
            _4083 <= _4081;
        2:
            _4083 <= _4082;
        default:
            _4083 <= _3412;
        endcase
    end
    assign _143 = host_lane0_stuff_len;
    assign _4064 = g_run_0 + _488;
    assign _4065 = _477 ? _4064 : _458;
    assign _4060 = g_run_0 + _488;
    assign _4056 = _477 == g_last_0;
    assign _4054 = g_run_0 == _458;
    assign _4055 = ~ _4054;
    assign _4057 = _4055 & _4056;
    assign _4061 = _4057 ? _4060 : _488;
    assign _4052 = _253 == _2061;
    assign _4066 = _4052 ? _4065 : _4061;
    assign _4067 = _487 ? _4050 : _4066;
    assign _4046 = g_run_0 + _488;
    assign _4047 = _3412 ? _4046 : _458;
    assign _4042 = g_run_0 + _488;
    assign _3409 = _3401[7:7];
    assign _3408 = _3401[6:6];
    assign _3407 = _3401[5:5];
    assign _3406 = _3401[4:4];
    assign _3405 = _3401[3:3];
    assign _3404 = _3401[2:2];
    assign _3403 = _3401[1:1];
    assign _3399 = _3391[7:7];
    assign _3398 = _3391[6:6];
    assign _3397 = _3391[5:5];
    assign _3396 = _3391[4:4];
    assign _3395 = _3391[3:3];
    assign _3394 = _3391[2:2];
    assign _3393 = _3391[1:1];
    assign _3385 = _3197 == _2696;
    assign _3386 = _3194 & _3385;
    always @(posedge _316) begin
        if (_314)
            _3387 <= _764;
        else
            if (_3386)
                _3387 <= _3187;
    end
    assign _3379 = _3197 == _2690;
    assign _3380 = _3194 & _3379;
    always @(posedge _316) begin
        if (_314)
            _3381 <= _764;
        else
            if (_3380)
                _3381 <= _3187;
    end
    assign _3373 = _3197 == _2684;
    assign _3374 = _3194 & _3373;
    always @(posedge _316) begin
        if (_314)
            _3375 <= _764;
        else
            if (_3374)
                _3375 <= _3187;
    end
    assign _3367 = _3197 == _2678;
    assign _3368 = _3194 & _3367;
    always @(posedge _316) begin
        if (_314)
            _3369 <= _764;
        else
            if (_3368)
                _3369 <= _3187;
    end
    assign _3361 = _3197 == _2672;
    assign _3362 = _3194 & _3361;
    always @(posedge _316) begin
        if (_314)
            _3363 <= _764;
        else
            if (_3362)
                _3363 <= _3187;
    end
    assign _3355 = _3197 == _2666;
    assign _3356 = _3194 & _3355;
    always @(posedge _316) begin
        if (_314)
            _3357 <= _764;
        else
            if (_3356)
                _3357 <= _3187;
    end
    assign _3349 = _3197 == _2660;
    assign _3350 = _3194 & _3349;
    always @(posedge _316) begin
        if (_314)
            _3351 <= _764;
        else
            if (_3350)
                _3351 <= _3187;
    end
    assign _3343 = _3197 == _2654;
    assign _3344 = _3194 & _3343;
    always @(posedge _316) begin
        if (_314)
            _3345 <= _764;
        else
            if (_3344)
                _3345 <= _3187;
    end
    assign _3337 = _3197 == _2648;
    assign _3338 = _3194 & _3337;
    always @(posedge _316) begin
        if (_314)
            _3339 <= _764;
        else
            if (_3338)
                _3339 <= _3187;
    end
    assign _3331 = _3197 == _2642;
    assign _3332 = _3194 & _3331;
    always @(posedge _316) begin
        if (_314)
            _3333 <= _764;
        else
            if (_3332)
                _3333 <= _3187;
    end
    assign _3325 = _3197 == _2636;
    assign _3326 = _3194 & _3325;
    always @(posedge _316) begin
        if (_314)
            _3327 <= _764;
        else
            if (_3326)
                _3327 <= _3187;
    end
    assign _3319 = _3197 == _2630;
    assign _3320 = _3194 & _3319;
    always @(posedge _316) begin
        if (_314)
            _3321 <= _764;
        else
            if (_3320)
                _3321 <= _3187;
    end
    assign _3313 = _3197 == _2624;
    assign _3314 = _3194 & _3313;
    always @(posedge _316) begin
        if (_314)
            _3315 <= _764;
        else
            if (_3314)
                _3315 <= _3187;
    end
    assign _3307 = _3197 == _2618;
    assign _3308 = _3194 & _3307;
    always @(posedge _316) begin
        if (_314)
            _3309 <= _764;
        else
            if (_3308)
                _3309 <= _3187;
    end
    assign _3301 = _3197 == _2612;
    assign _3302 = _3194 & _3301;
    always @(posedge _316) begin
        if (_314)
            _3303 <= _764;
        else
            if (_3302)
                _3303 <= _3187;
    end
    assign _3295 = _3197 == _2606;
    assign _3296 = _3194 & _3295;
    always @(posedge _316) begin
        if (_314)
            _3297 <= _764;
        else
            if (_3296)
                _3297 <= _3187;
    end
    assign _3289 = _3197 == _2600;
    assign _3290 = _3194 & _3289;
    always @(posedge _316) begin
        if (_314)
            _3291 <= _764;
        else
            if (_3290)
                _3291 <= _3187;
    end
    assign _3283 = _3197 == _2594;
    assign _3284 = _3194 & _3283;
    always @(posedge _316) begin
        if (_314)
            _3285 <= _764;
        else
            if (_3284)
                _3285 <= _3187;
    end
    assign _3277 = _3197 == _2588;
    assign _3278 = _3194 & _3277;
    always @(posedge _316) begin
        if (_314)
            _3279 <= _764;
        else
            if (_3278)
                _3279 <= _3187;
    end
    assign _3271 = _3197 == _2582;
    assign _3272 = _3194 & _3271;
    always @(posedge _316) begin
        if (_314)
            _3273 <= _764;
        else
            if (_3272)
                _3273 <= _3187;
    end
    assign _3265 = _3197 == _2576;
    assign _3266 = _3194 & _3265;
    always @(posedge _316) begin
        if (_314)
            _3267 <= _764;
        else
            if (_3266)
                _3267 <= _3187;
    end
    assign _3259 = _3197 == _2570;
    assign _3260 = _3194 & _3259;
    always @(posedge _316) begin
        if (_314)
            _3261 <= _764;
        else
            if (_3260)
                _3261 <= _3187;
    end
    assign _3253 = _3197 == _2564;
    assign _3254 = _3194 & _3253;
    always @(posedge _316) begin
        if (_314)
            _3255 <= _764;
        else
            if (_3254)
                _3255 <= _3187;
    end
    assign _3247 = _3197 == _2558;
    assign _3248 = _3194 & _3247;
    always @(posedge _316) begin
        if (_314)
            _3249 <= _764;
        else
            if (_3248)
                _3249 <= _3187;
    end
    assign _3241 = _3197 == _2552;
    assign _3242 = _3194 & _3241;
    always @(posedge _316) begin
        if (_314)
            _3243 <= _764;
        else
            if (_3242)
                _3243 <= _3187;
    end
    assign _3235 = _3197 == _2546;
    assign _3236 = _3194 & _3235;
    always @(posedge _316) begin
        if (_314)
            _3237 <= _764;
        else
            if (_3236)
                _3237 <= _3187;
    end
    assign _3229 = _3197 == _2540;
    assign _3230 = _3194 & _3229;
    always @(posedge _316) begin
        if (_314)
            _3231 <= _764;
        else
            if (_3230)
                _3231 <= _3187;
    end
    assign _3223 = _3197 == _2534;
    assign _3224 = _3194 & _3223;
    always @(posedge _316) begin
        if (_314)
            _3225 <= _764;
        else
            if (_3224)
                _3225 <= _3187;
    end
    assign _3217 = _3197 == _2528;
    assign _3218 = _3194 & _3217;
    always @(posedge _316) begin
        if (_314)
            _3219 <= _764;
        else
            if (_3218)
                _3219 <= _3187;
    end
    assign _3211 = _3197 == _2522;
    assign _3212 = _3194 & _3211;
    always @(posedge _316) begin
        if (_314)
            _3213 <= _764;
        else
            if (_3212)
                _3213 <= _3187;
    end
    assign _3205 = _3197 == _1989;
    assign _3206 = _3194 & _3205;
    always @(posedge _316) begin
        if (_314)
            _3207 <= _764;
        else
            if (_3206)
                _3207 <= _3187;
    end
    assign _3416 = _3197 + _1989;
    assign _3417 = _3194 ? _3416 : _3197;
    assign _144 = _3417;
    always @(posedge _316) begin
        if (_314)
            _3197 <= _1987;
        else
            _3197 <= _144;
    end
    assign _3199 = _3197 == _1987;
    assign _3200 = _3194 & _3199;
    assign _3483 = _705 ? _3482 : g_byte_0;
    assign _3434 = _3433 ? _3431 : _3422;
    assign _3432 = _3419 ? _3431 : _3422;
    assign _3435 = _851 ? _3434 : _3432;
    assign _145 = _3435;
    always @(posedge _316) begin
        if (_314)
            _3422 <= _764;
        else
            _3422 <= _145;
    end
    assign _3431 = _808 ? _3430 : g_byte;
    assign _3476 = _777 ? _3422 : _3431;
    assign _3443 = _3442 ? _1193 : _3440;
    assign _3441 = _3437 ? _1193 : _3440;
    assign _3444 = _1740 ? _3443 : _3441;
    assign _146 = _3444;
    always @(posedge _316) begin
        if (_314)
            _3440 <= _764;
        else
            _3440 <= _146;
    end
    assign _3461 = _1193[6:0];
    assign _3462 = { _3461,
                     _3458 };
    assign _3459 = _1193[7:1];
    assign _3457 = _913[7:7];
    assign _3456 = _913[6:6];
    assign _3455 = _913[5:5];
    assign _3454 = _913[4:4];
    assign _3453 = _913[3:3];
    assign _3452 = _913[2:2];
    assign _3451 = _913[1:1];
    assign _3450 = _913[0:0];
    assign _3448 = _1279[102:100];
    assign _3447 = _1273[102:100];
    assign _3446 = _1267[102:100];
    assign _3445 = _909[102:100];
    always @* begin
        case (f_winner)
        0:
            _3449 <= _3445;
        1:
            _3449 <= _3446;
        2:
            _3449 <= _3447;
        default:
            _3449 <= _3448;
        endcase
    end
    always @* begin
        case (_3449)
        0:
            _3458 <= _3450;
        1:
            _3458 <= _3451;
        2:
            _3458 <= _3452;
        3:
            _3458 <= _3453;
        4:
            _3458 <= _3454;
        5:
            _3458 <= _3455;
        6:
            _3458 <= _3456;
        default:
            _3458 <= _3457;
        endcase
    end
    assign _3460 = { _3458,
                     _3459 };
    always @* begin
        case (_1727)
        0:
            _3463 <= _1193;
        1:
            _3463 <= _3460;
        2:
            _3463 <= _3462;
        default:
            _3463 <= _1193;
        endcase
    end
    assign _3464 = _1713 ? _3463 : _1193;
    assign _147 = _3464;
    always @(posedge _316) begin
        if (_314)
            _1193 <= _764;
        else
            _1193 <= _147;
    end
    assign _3442 = _882 & f_eng_push;
    assign _3468 = _3442 ? _882 : _1832;
    assign _3436 = ~ _882;
    assign _3437 = _3436 & f_eng_push;
    assign _3466 = _3437 ? _1834 : _882;
    assign _1724 = _1279[97:96];
    assign _1723 = _1273[97:96];
    assign _1722 = _1267[97:96];
    assign _1721 = _909[97:96];
    always @* begin
        case (f_winner)
        0:
            _1725 <= _1721;
        1:
            _1725 <= _1722;
        2:
            _1725 <= _1723;
        default:
            _1725 <= _1724;
        endcase
    end
    assign _1727 = _893 ? _2704 : _1725;
    assign _1729 = _1727 == _1976;
    assign _1730 = _1713 & _1729;
    always @(posedge _316) begin
        if (_314)
            f_eng_push <= _1832;
        else
            f_eng_push <= _1730;
    end
    assign _1739 = _882 | f_eng_push;
    assign _1736 = _777 | _847;
    assign _1737 = ~ _1736;
    assign _1735 = ~ _744;
    assign _1738 = _1735 & _1737;
    assign _1740 = _1738 & _1739;
    assign _3469 = _1740 ? _3468 : _3466;
    assign _148 = _3469;
    always @(posedge _316) begin
        if (_314)
            _882 <= _1832;
        else
            _882 <= _148;
    end
    assign _3475 = _882 ? _3440 : _1193;
    assign _3433 = _777 & _847;
    assign _3473 = _3433 ? _777 : _1832;
    assign _842 = ~ _808;
    assign _836 = g_bitpos + _488;
    assign _831 = ~ _627;
    assign g_tx_bit_0 = _821 & _829;
    assign _832 = g_tx_bit_0 & _831;
    assign _833 = _832 & g_data_left;
    assign _834 = _802 | _833;
    assign _837 = _834 ? _836 : g_bitpos;
    assign _839 = _837 == _458;
    assign _840 = ~ _839;
    assign _811 = _810 & _214;
    assign _841 = _811 & _840;
    assign _843 = _841 & _842;
    always @(posedge _316) begin
        if (_314)
            _846 <= _1832;
        else
            _846 <= _843;
    end
    assign _807 = g_bitpos == _2485;
    assign _808 = _802 & _807;
    assign _847 = _808 | _846;
    assign _3418 = ~ _777;
    assign _3419 = _3418 & _847;
    assign _3471 = _3419 ? _1834 : _777;
    assign _3474 = _851 ? _3473 : _3471;
    assign _149 = _3474;
    always @(posedge _316) begin
        if (_314)
            _777 <= _1832;
        else
            _777 <= _149;
    end
    assign _850 = _777 | _847;
    assign _849 = ~ _744;
    assign _851 = _849 & _850;
    assign _3477 = _851 ? _3476 : _3475;
    assign _3484 = _744 ? _3483 : _3477;
    assign _150 = _3484;
    assign _151 = _150;
    assign _153 = host_tx_data;
    assign _3187 = _280 ? _151 : _153;
    always @(posedge _316) begin
        if (_314)
            _3201 <= _764;
        else
            if (_3200)
                _3201 <= _3187;
    end
    assign _3873 = _3186 + _1989;
    assign _3870 = ~ _1196;
    assign _1827 = ~ _1196;
    assign _812 = ~ _214;
    assign _3860 = ~ _212;
    assign _3861 = _214 & _3860;
    assign _3864 = _3861 ? _2060 : _2061;
    assign _3853 = ~ _829;
    assign _3854 = _821 & _3853;
    assign _3855 = _651 | _3854;
    assign _3856 = _3855 | _3845;
    assign _3858 = _3856 ? _2061 : _3852;
    assign _3839 = g_run + _488;
    assign _3836 = g_run + _488;
    assign _3832 = vdd == g_last;
    assign _3830 = g_run == _458;
    assign _3831 = ~ _3830;
    assign _3833 = _3831 & _3832;
    assign _3837 = _3833 ? _3836 : _488;
    assign _3828 = _192 == _2061;
    assign _3840 = _3828 ? _3839 : _3837;
    assign _3841 = _3840 == _156;
    assign _3822 = g_run + _488;
    assign _3818 = gnd == g_last;
    assign _3816 = g_run == _458;
    assign _3817 = ~ _3816;
    assign _3819 = _3817 & _3818;
    assign _3823 = _3819 ? _3822 : _488;
    assign _3814 = _192 == _2061;
    assign _3825 = _3814 ? _458 : _3823;
    assign _3826 = _3825 == _156;
    assign _3842 = _633 ? _3841 : _3826;
    assign _3843 = _622 & _3842;
    assign _3844 = ~ _3843;
    assign _3810 = g_left == _3057;
    assign _3808 = g_left == _3176;
    assign _3811 = _3034 ? _3810 : _3808;
    assign _3803 = g_cnt + _4543;
    assign _3804 = _3803 == _791;
    assign _3801 = g_cnt == _791;
    assign _3805 = _793 ? _3804 : _3801;
    assign _3799 = ~ _642;
    assign _3800 = _597 & _3799;
    assign _3806 = _3800 & _3805;
    assign _3812 = _3806 & _3811;
    assign _3845 = _3812 & _3844;
    assign _3847 = _3845 ? _1976 : _3798;
    assign _3849 = _642 ? _2704 : _3847;
    assign _3795 = _829 ? _3793 : _1976;
    assign _3791 = _526 & _524;
    assign _3793 = _3791 ? _2061 : g_mode;
    assign _3796 = _821 ? _3795 : _3793;
    assign _3512 = _829 ? _3511 : _3487;
    assign _3513 = _821 ? _3512 : _3487;
    assign _154 = _3513;
    always @(posedge _316) begin
        if (_314)
            _3487 <= _1832;
        else
            _3487 <= _154;
    end
    assign _3721 = ~ _3511;
    assign _3719 = ~ f_lane1_out;
    assign _3720 = _3511 ? f_lane1_out : _3719;
    always @* begin
        case (_208)
        0:
            _3722 <= _3511;
        1:
            _3722 <= _3720;
        2:
            _3722 <= _3721;
        default:
            _3722 <= _3511;
        endcase
    end
    assign _156 = host_lane1_stuff_len;
    assign _3703 = g_run + _488;
    assign _3704 = _633 ? _3703 : _458;
    assign _3699 = g_run + _488;
    assign _3695 = _633 == g_last;
    assign _3693 = g_run == _458;
    assign _3694 = ~ _3693;
    assign _3696 = _3694 & _3695;
    assign _3700 = _3696 ? _3699 : _488;
    assign _3691 = _192 == _2061;
    assign _3705 = _3691 ? _3704 : _3700;
    assign _3706 = _642 ? _3689 : _3705;
    assign _3685 = g_run + _488;
    assign _3686 = _3511 ? _3685 : _458;
    assign _3681 = g_run + _488;
    assign _3508 = _3500[7:7];
    assign _3507 = _3500[6:6];
    assign _3506 = _3500[5:5];
    assign _3505 = _3500[4:4];
    assign _3504 = _3500[3:3];
    assign _3503 = _3500[2:2];
    assign _3502 = _3500[1:1];
    assign _3498 = _3490[7:7];
    assign _3497 = _3490[6:6];
    assign _3496 = _3490[5:5];
    assign _3495 = _3490[4:4];
    assign _3494 = _3490[3:3];
    assign _3493 = _3490[2:2];
    assign _3492 = _3490[1:1];
    assign _3489 = _1196 ? _766 : _3388;
    assign _3428 = g_byte[7:1];
    assign _3429 = { _633,
                     _3428 };
    assign _3426 = g_byte[6:0];
    assign _3427 = { _3426,
                     _633 };
    assign _3430 = _159 ? _3429 : _3427;
    assign _3518 = _802 ? _3430 : _3517;
    assign _3519 = _793 ? _3518 : _3517;
    assign _3520 = _778 ? _3519 : _3517;
    assign _3521 = _642 ? _3517 : _3520;
    assign _3514 = g_data_left ? _3490 : g_byte;
    assign _3515 = _627 ? g_byte : _3514;
    assign _3516 = _829 ? _3515 : g_byte;
    assign _3517 = _821 ? _3516 : g_byte;
    assign _3522 = _597 ? _3521 : _3517;
    assign _157 = _3522;
    always @(posedge _316) begin
        if (_314)
            g_byte <= _764;
        else
            g_byte <= _157;
    end
    assign _1824 = g_bitpos == _458;
    assign _1821 = ~ _627;
    assign _1822 = _1821 & g_data_left;
    assign _1825 = _1822 & _1824;
    assign _3490 = _1825 ? _3489 : g_byte;
    assign _3491 = _3490[0:0];
    assign _3499 = { _3491,
                     _3492,
                     _3493,
                     _3494,
                     _3495,
                     _3496,
                     _3497,
                     _3498 };
    assign _159 = host_lane1_lsb_first;
    assign _3500 = _159 ? _3490 : _3499;
    assign _3501 = _3500[0:0];
    assign _3530 = g_bitpos + _488;
    assign _798 = g_cnt[5:0];
    assign _799 = _798 < _178;
    assign _800 = ~ _799;
    assign _794 = g_cnt[15:6];
    assign _796 = _794 == _2028;
    assign _797 = ~ _796;
    assign _801 = _797 | _800;
    assign _802 = _793 & _801;
    assign _3531 = _802 ? _3530 : _3528;
    assign _3532 = _793 ? _3531 : _3528;
    assign _3533 = _778 ? _3532 : _3528;
    assign _3534 = _642 ? _3528 : _3533;
    assign _3524 = g_bitpos + _488;
    assign _3525 = g_data_left ? _3524 : g_bitpos;
    assign _3526 = _627 ? g_bitpos : _3525;
    assign _3527 = _829 ? _3526 : g_bitpos;
    assign _3528 = _821 ? _3527 : g_bitpos;
    assign _3535 = _597 ? _3534 : _3528;
    assign _3537 = _499 ? _458 : _3535;
    assign _160 = _3537;
    always @(posedge _316) begin
        if (_314)
            g_bitpos <= _458;
        else
            g_bitpos <= _160;
    end
    always @* begin
        case (g_bitpos)
        0:
            _3509 <= _3501;
        1:
            _3509 <= _3502;
        2:
            _3509 <= _3503;
        3:
            _3509 <= _3504;
        4:
            _3509 <= _3505;
        5:
            _3509 <= _3506;
        6:
            _3509 <= _3507;
        default:
            _3509 <= _3508;
        endcase
    end
    assign _162 = host_lane1_crc_inv;
    assign _164 = host_lane1_init;
    assign _3590 = g_crc[30:0];
    assign _3592 = { _3590,
                     _1832 };
    assign _3583 = g_crc[31:31];
    assign _3584 = _633 ^ _3583;
    assign _3586 = _3584 ? _169 : _2104;
    assign _3580 = g_crc[30:0];
    assign _3582 = { _3580,
                     _1832 };
    assign _3587 = _3582 ^ _3586;
    assign _3576 = g_cnt[5:0];
    assign _3577 = _3576 < _180;
    assign _3578 = ~ _3577;
    assign _3571 = g_cnt[15:6];
    assign _3573 = _3571 == _2028;
    assign _3574 = ~ _3573;
    assign _3570 = ~ _182;
    assign _3575 = _3570 | _3574;
    assign _3579 = _3575 | _3578;
    assign _3588 = _3579 ? _3587 : _3569;
    assign _3589 = _793 ? _3588 : _3569;
    assign _166 = host_lane1_crc_width;
    assign _3547 = g_left - _3057;
    assign _3548 = _3034 ? _3547 : _3545;
    assign _3549 = _778 ? _3548 : _3545;
    assign _3550 = _642 ? _3545 : _3549;
    assign _3541 = g_left - _3057;
    assign _3542 = g_data_left ? g_left : _3541;
    assign _3543 = _627 ? g_left : _3542;
    assign _3544 = _829 ? _3543 : g_left;
    assign _3545 = _821 ? _3544 : g_left;
    assign _3551 = _597 ? _3550 : _3545;
    assign _3552 = _3539 ? _166 : _3551;
    assign _3554 = _499 ? _3176 : _3552;
    assign _167 = _3554;
    always @(posedge _316) begin
        if (_314)
            g_left <= _3176;
        else
            g_left <= _167;
    end
    assign _827 = g_left == _3176;
    assign _828 = ~ _827;
    assign _3032 = ~ g_data_left;
    assign _3031 = _597 & _778;
    assign _3033 = _3031 & _3032;
    assign _3034 = _3033 & _828;
    assign _3593 = _3034 ? _3592 : _3589;
    assign _3594 = _778 ? _3593 : _3569;
    assign _3595 = _642 ? _3569 : _3594;
    assign _169 = host_lane1_poly;
    assign _3561 = g_crc[31:31];
    assign _3562 = _3511 ^ _3561;
    assign _3564 = _3562 ? _169 : _2104;
    assign _3558 = g_crc[30:0];
    assign _3560 = { _3558,
                     _1832 };
    assign _3565 = _3560 ^ _3564;
    assign _3555 = g_crc[30:0];
    assign _3557 = { _3555,
                     _1832 };
    assign _3566 = g_data_left ? _3565 : _3557;
    assign _3567 = _627 ? g_crc : _3566;
    assign _3568 = _829 ? _3567 : g_crc;
    assign _3569 = _821 ? _3568 : g_crc;
    assign _3596 = _597 ? _3595 : _3569;
    assign _3597 = _499 ? _164 : _3596;
    assign _3599 = _497 ? _2104 : _3597;
    assign _170 = _3599;
    always @(posedge _316) begin
        if (_314)
            g_crc <= _2104;
        else
            g_crc <= _170;
    end
    assign _3038 = g_crc[31:31];
    assign _3039 = _3038 ^ _162;
    assign _3615 = _3614 ? _3612 : g_lim;
    assign _3616 = g_len_cap ? _3615 : g_lim;
    assign _171 = _3616;
    always @(posedge _316) begin
        if (_314)
            g_lim <= _764;
        else
            g_lim <= _171;
    end
    assign _790 = { _764,
                    g_lim };
    assign _173 = host_lane1_frame_bits;
    assign _3012 = g_sr[14:0];
    assign _3013 = { _3012,
                     _633 };
    assign _3617 = _778 ? _3013 : g_sr;
    assign _3618 = _642 ? g_sr : _3617;
    assign _3619 = _597 ? _3618 : g_sr;
    assign _3621 = _499 ? _1695 : _3619;
    assign _174 = _3621;
    always @(posedge _316) begin
        if (_314)
            g_sr <= _1695;
        else
            g_sr <= _174;
    end
    assign _3607 = g_sr[3:0];
    assign _176 = host_lane1_len_max;
    assign _3608 = _176 < _3607;
    assign _3609 = _3608 ? _176 : _3607;
    assign _3611 = { _1832,
                     _3609,
                     _458 };
    assign _178 = host_lane1_skip;
    assign _3605 = { _2704,
                     _178 };
    assign _3612 = _3605 + _3611;
    assign _3613 = { _764,
                     _3612 };
    assign _3614 = _3613 < _173;
    assign _3642 = _3614 ? _1834 : g_len_known;
    assign _180 = host_lane1_len_pos;
    assign _3628 = g_cnt[5:0];
    assign _3629 = _3628 == _180;
    assign _3624 = g_cnt[15:6];
    assign _3626 = _3624 == _2028;
    assign _182 = host_lane1_crc_resid;
    assign _3622 = ~ _182;
    assign _184 = host_lane1_len_en;
    assign _3623 = _184 & _3622;
    assign _3627 = _3623 & _3626;
    assign _3630 = _3627 & _3629;
    assign _3632 = _3630 ? _1834 : g_len_cap;
    assign _3633 = _793 ? _3632 : g_len_cap;
    assign _3634 = _778 ? _3633 : g_len_cap;
    assign _3635 = _642 ? g_len_cap : _3634;
    assign _3636 = _597 ? _3635 : g_len_cap;
    assign _3638 = g_len_cap ? _1832 : _3636;
    assign _3640 = _499 ? _1832 : _3638;
    assign _185 = _3640;
    always @(posedge _316) begin
        if (_314)
            g_len_cap <= _1832;
        else
            g_len_cap <= _185;
    end
    assign _3643 = g_len_cap ? _3642 : g_len_known;
    assign _3645 = _499 ? _1832 : _3643;
    assign _186 = _3645;
    always @(posedge _316) begin
        if (_314)
            g_len_known <= _1832;
        else
            g_len_known <= _186;
    end
    assign _791 = g_len_known ? _790 : _173;
    assign _3665 = g_cnt + _4543;
    assign _779 = _597 & _778;
    assign _793 = _779 & g_data_left;
    assign _3666 = _793 ? _3665 : _3663;
    assign _778 = ~ _627;
    assign _3667 = _778 ? _3666 : _3663;
    assign _3648 = _642 ? _3647 : _633;
    assign _3646 = _829 ? _3511 : g_last;
    assign _3647 = _821 ? _3646 : g_last;
    assign _3649 = _597 ? _3648 : _3647;
    assign _3651 = _499 ? _1834 : _3649;
    assign _187 = _3651;
    always @(posedge _316) begin
        if (_314)
            g_last <= vdd;
        else
            g_last <= _187;
    end
    assign _638 = ~ g_last;
    assign _635 = _192 == _2060;
    assign _639 = _635 ? _638 : gnd;
    assign _3653 = _208 == _2060;
    assign _3654 = _3653 ? _517 : g_prev;
    assign _3655 = _597 ? _3654 : g_prev;
    assign _3657 = _499 ? _1834 : _3655;
    assign _188 = _3657;
    always @(posedge _316) begin
        if (_314)
            g_prev <= vdd;
        else
            g_prev <= _188;
    end
    assign _632 = _517 == g_prev;
    assign _629 = _208 == _2060;
    assign _633 = _629 ? _632 : _517;
    assign _640 = _633 == _639;
    assign _641 = ~ _640;
    assign _642 = _627 & _641;
    assign _3668 = _642 ? _3663 : _3667;
    assign _3659 = g_cnt + _4543;
    assign _3660 = g_data_left ? _3659 : g_cnt;
    assign _3661 = _627 ? g_cnt : _3660;
    assign _3662 = _829 ? _3661 : g_cnt;
    assign _3663 = _821 ? _3662 : g_cnt;
    assign _3669 = _597 ? _3668 : _3663;
    assign _3671 = _499 ? _1695 : _3669;
    assign _189 = _3671;
    always @(posedge _316) begin
        if (_314)
            g_cnt <= _1695;
        else
            g_cnt <= _189;
    end
    assign g_data_left = g_cnt < _791;
    assign _3510 = g_data_left ? _3509 : _3039;
    assign _3511 = _627 ? _639 : _3510;
    assign _3677 = _3511 == g_last;
    assign _3675 = g_run == _458;
    assign _3676 = ~ _3675;
    assign _3678 = _3676 & _3677;
    assign _3682 = _3678 ? _3681 : _488;
    assign _3673 = _192 == _2061;
    assign _3687 = _3673 ? _3686 : _3682;
    assign _3688 = _829 ? _3687 : g_run;
    assign _3689 = _821 ? _3688 : g_run;
    assign _3707 = _597 ? _3706 : _3689;
    assign _3709 = _499 ? _458 : _3707;
    assign _190 = _3709;
    always @(posedge _316) begin
        if (_314)
            g_run <= _458;
        else
            g_run <= _190;
    end
    assign _626 = g_run == _156;
    assign _192 = host_lane1_stuff;
    assign _621 = _192 == _2704;
    assign _622 = ~ _621;
    assign _627 = _622 & _626;
    assign _822 = _627 | g_data_left;
    assign _829 = _822 | _828;
    assign _3723 = _829 ? _3722 : _1834;
    assign _3724 = _821 ? _3723 : f_lane1_out;
    assign _817 = _570 == _1695;
    assign _815 = _535 == _1695;
    assign _818 = _563 ? _817 : _815;
    assign _819 = _531 ? vdd : _818;
    assign _820 = _212 ? _595 : _819;
    assign _3716 = ~ _820;
    assign _3713 = _208 == _2061;
    assign _3710 = ~ _214;
    assign _3711 = _504 & _3710;
    assign _3714 = _3711 & _3713;
    assign _3715 = _3714 & _596;
    assign _3717 = _3715 & _3716;
    assign _3725 = _3717 ? _3487 : _3724;
    assign _3727 = _612 ? _1834 : _3725;
    assign _3729 = _810 ? _1834 : _3727;
    assign _3731 = _499 ? _1834 : _3729;
    assign _3733 = _497 ? _1834 : _3731;
    assign _193 = _3733;
    always @(posedge _316) begin
        if (_314)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _193;
    end
    assign _610 = _517 == f_lane1_out;
    assign _611 = ~ _610;
    assign _604 = _208 == _2061;
    assign _605 = ~ _604;
    assign _601 = ~ _212;
    assign _195 = host_lane1_readback;
    assign _598 = ~ _214;
    assign _599 = _504 & _598;
    assign _600 = _599 & _195;
    assign _602 = _600 & _601;
    assign _606 = _602 & _605;
    assign _607 = _606 & _596;
    assign _612 = _607 & _611;
    assign _3798 = _612 ? _2704 : _3796;
    assign _593 = ~ _587;
    assign _594 = _590 & _593;
    always @(posedge _316) begin
        if (_314)
            _590 <= _1832;
        else
            _590 <= _587;
    end
    assign _591 = ~ _590;
    assign _583 = _349[7:7];
    assign _582 = _349[6:6];
    assign _581 = _349[5:5];
    assign _580 = _349[4:4];
    assign _579 = _349[3:3];
    assign _578 = _349[2:2];
    assign _577 = _349[1:1];
    assign _576 = _349[0:0];
    assign _197 = host_lane1_clk_pin;
    always @* begin
        case (_197)
        0:
            _584 <= _576;
        1:
            _584 <= _577;
        2:
            _584 <= _578;
        3:
            _584 <= _579;
        4:
            _584 <= _580;
        5:
            _584 <= _581;
        6:
            _584 <= _582;
        default:
            _584 <= _583;
        endcase
    end
    always @(posedge _316) begin
        if (_314)
            _587 <= _1832;
        else
            _587 <= _584;
    end
    assign _592 = _587 & _591;
    assign _199 = host_lane1_clk_edge;
    assign _595 = _199 ? _594 : _592;
    assign _574 = _559 == _1695;
    assign _571 = _570 == _559;
    assign _564 = _535 == _559;
    assign _562 = ~ _526;
    assign _553 = _201[15:2];
    assign _554 = { _2704,
                    _553 };
    assign _550 = _201[15:1];
    assign _551 = { _1832,
                    _550 };
    assign _555 = _551 + _554;
    assign _547 = _201[15:1];
    assign _548 = { _1832,
                    _547 };
    assign _545 = _214 & _528;
    assign _556 = _545 ? _555 : _548;
    always @(posedge _316) begin
        if (_314)
            _559 <= _1695;
        else
            _559 <= _556;
    end
    assign _560 = _535 < _559;
    assign _537 = _201[15:2];
    assign _538 = { _2704,
                    _537 };
    always @(posedge _316) begin
        if (_314)
            _541 <= _1695;
        else
            _541 <= _538;
    end
    assign _3779 = ~ _526;
    assign _3780 = _561 & _3779;
    assign _3781 = _3780 ? _570 : _535;
    assign _3783 = _531 ? _1695 : _3781;
    assign _3785 = _3783 + _4543;
    assign _3763 = _3757 == _1652;
    assign _566 = _201[15:1];
    assign _567 = { _1832,
                    _566 };
    always @(posedge _316) begin
        if (_314)
            _570 <= _1695;
        else
            _570 <= _567;
    end
    assign _3759 = { gnd,
                     _570 };
    assign _3760 = _3759 == _3757;
    assign _3753 = { gnd,
                     _201 };
    always @(posedge _316) begin
        if (_314)
            _3756 <= _1652;
        else
            _3756 <= _3753;
    end
    assign _3748 = 17'b00000000000000001;
    assign _201 = host_lane1_div_int;
    assign _3747 = { gnd,
                     _201 };
    assign _3749 = _3747 - _3748;
    always @(posedge _316) begin
        if (_314)
            _3752 <= _1652;
        else
            _3752 <= _3749;
    end
    assign _203 = host_lane1_div_frac;
    assign _3767 = { gnd,
                     _203 };
    assign _3769 = _3768[7:0];
    assign _3770 = _3765 ? _3769 : _3741;
    assign _3771 = _3738 ? _3770 : _3741;
    assign _3773 = _499 ? _764 : _3771;
    assign _204 = _3773;
    always @(posedge _316) begin
        if (_314)
            _3741 <= _764;
        else
            _3741 <= _204;
    end
    assign _3766 = { gnd,
                     _3741 };
    assign _3768 = _3766 + _3767;
    assign _3774 = _3768[8:8];
    assign _3775 = _3765 ? _3774 : _3746;
    assign _3776 = _3738 ? _3775 : _3746;
    assign _3778 = _499 ? _1832 : _3776;
    assign _205 = _3778;
    always @(posedge _316) begin
        if (_314)
            _3746 <= _1832;
        else
            _3746 <= _205;
    end
    assign _3757 = _3746 ? _3756 : _3752;
    assign _3743 = { gnd,
                     _535 };
    assign _3758 = _3743 == _3757;
    assign _3761 = _563 ? _3760 : _3758;
    assign _3764 = _531 ? _3763 : _3761;
    assign _3742 = ~ _212;
    assign _3765 = _3742 & _3764;
    assign _3787 = _3765 ? _1695 : _3785;
    assign _3737 = ~ _212;
    assign _3735 = _526 & _524;
    assign _651 = g_mode == _1976;
    assign _3734 = _504 | _651;
    assign _3736 = _3734 | _3735;
    assign _3738 = _3736 & _3737;
    assign _3788 = _3738 ? _3787 : _535;
    assign _3790 = _499 ? _1695 : _3788;
    assign _206 = _3790;
    always @(posedge _316) begin
        if (_314)
            _535 <= _1695;
        else
            _535 <= _206;
    end
    assign _542 = _535 < _541;
    assign _543 = ~ _542;
    assign _532 = _524 & _528;
    assign _544 = _532 & _543;
    assign _561 = _544 & _560;
    assign _563 = _561 & _562;
    assign _572 = _563 ? _571 : _564;
    assign _208 = host_lane1_code;
    assign _528 = _208 == _2061;
    assign _529 = ~ _528;
    assign _526 = g_mode == _2060;
    assign _530 = _526 | _529;
    assign _523 = ~ _212;
    always @(posedge _316) begin
        if (_314)
            _520 <= _1832;
        else
            _520 <= _517;
    end
    assign _513 = _349[7:7];
    assign _512 = _349[6:6];
    assign _511 = _349[5:5];
    assign _510 = _349[4:4];
    assign _509 = _349[3:3];
    assign _508 = _349[2:2];
    assign _507 = _349[1:1];
    assign _506 = _349[0:0];
    assign _210 = host_lane1_data_pin;
    always @* begin
        case (_210)
        0:
            _514 <= _506;
        1:
            _514 <= _507;
        2:
            _514 <= _508;
        3:
            _514 <= _509;
        4:
            _514 <= _510;
        5:
            _514 <= _511;
        6:
            _514 <= _512;
        default:
            _514 <= _513;
        endcase
    end
    always @(posedge _316) begin
        if (_314)
            _517 <= _1832;
        else
            _517 <= _514;
    end
    assign _521 = _517 ^ _520;
    assign _522 = _214 & _521;
    assign _524 = _522 & _523;
    assign _531 = _524 & _530;
    assign _575 = _531 ? _574 : _572;
    assign _212 = host_lane1_clk_pin_en;
    assign _596 = _212 ? _595 : _575;
    assign _214 = host_lane1_dir;
    assign _505 = _504 & _214;
    assign _597 = _505 & _596;
    assign _3850 = _597 ? _3849 : _3798;
    assign _810 = _276 == _1878;
    assign _3852 = _810 ? _2704 : _3850;
    assign _3539 = _276 == _2485;
    assign _3859 = _3539 ? _3858 : _3852;
    assign _499 = _276 == _1879;
    assign _3865 = _499 ? _3864 : _3859;
    assign _496 = _276 == _461;
    assign _497 = _496 | _323;
    assign _3867 = _497 ? _2704 : _3865;
    assign _215 = _3867;
    always @(posedge _316) begin
        if (_314)
            g_mode <= _2704;
        else
            g_mode <= _215;
    end
    assign _504 = g_mode == _2061;
    assign _813 = _504 & _812;
    assign _821 = _813 & _820;
    assign _1826 = _821 & _1825;
    assign _1828 = _1826 & _1827;
    assign _1819 = ~ _1196;
    assign _1818 = _718 & _1817;
    assign _1820 = _1818 & _1819;
    assign _1829 = _1820 | _1828;
    assign _1810 = _1806 == _2061;
    assign _1808 = _1806 == _2060;
    assign _1811 = _1808 | _1810;
    assign _3868 = _1713 & _1811;
    assign _3869 = _3868 | _1829;
    assign _216 = _3869;
    assign _3871 = _216 & _3870;
    assign _3874 = _3871 ? _3873 : _3186;
    assign _217 = _3874;
    always @(posedge _316) begin
        if (_314)
            _3186 <= _1987;
        else
            _3186 <= _217;
    end
    always @* begin
        case (_3186)
        0:
            _3388 <= _3201;
        1:
            _3388 <= _3207;
        2:
            _3388 <= _3213;
        3:
            _3388 <= _3219;
        4:
            _3388 <= _3225;
        5:
            _3388 <= _3231;
        6:
            _3388 <= _3237;
        7:
            _3388 <= _3243;
        8:
            _3388 <= _3249;
        9:
            _3388 <= _3255;
        10:
            _3388 <= _3261;
        11:
            _3388 <= _3267;
        12:
            _3388 <= _3273;
        13:
            _3388 <= _3279;
        14:
            _3388 <= _3285;
        15:
            _3388 <= _3291;
        16:
            _3388 <= _3297;
        17:
            _3388 <= _3303;
        18:
            _3388 <= _3309;
        19:
            _3388 <= _3315;
        20:
            _3388 <= _3321;
        21:
            _3388 <= _3327;
        22:
            _3388 <= _3333;
        23:
            _3388 <= _3339;
        24:
            _3388 <= _3345;
        25:
            _3388 <= _3351;
        26:
            _3388 <= _3357;
        27:
            _3388 <= _3363;
        28:
            _3388 <= _3369;
        29:
            _3388 <= _3375;
        30:
            _3388 <= _3381;
        default:
            _3388 <= _3387;
        endcase
    end
    assign _3390 = _1196 ? _766 : _3388;
    assign _3480 = g_byte_0[7:1];
    assign _3481 = { _477,
                     _3480 };
    assign _3478 = g_byte_0[6:0];
    assign _3479 = { _3478,
                     _477 };
    assign _3482 = _220 ? _3481 : _3479;
    assign _3879 = _699 ? _3482 : _3878;
    assign _3880 = _690 ? _3879 : _3878;
    assign _3881 = _675 ? _3880 : _3878;
    assign _3882 = _487 ? _3878 : _3881;
    assign _3875 = g_data_left_0 ? _3391 : g_byte_0;
    assign _3876 = _471 ? g_byte_0 : _3875;
    assign _3877 = _726 ? _3876 : g_byte_0;
    assign _3878 = _718 ? _3877 : g_byte_0;
    assign _3883 = _441 ? _3882 : _3878;
    assign _218 = _3883;
    always @(posedge _316) begin
        if (_314)
            g_byte_0 <= _764;
        else
            g_byte_0 <= _218;
    end
    assign _1816 = g_bitpos_0 == _458;
    assign _1813 = ~ _471;
    assign _1814 = _1813 & g_data_left_0;
    assign _1817 = _1814 & _1816;
    assign _3391 = _1817 ? _3390 : g_byte_0;
    assign _3392 = _3391[0:0];
    assign _3400 = { _3392,
                     _3393,
                     _3394,
                     _3395,
                     _3396,
                     _3397,
                     _3398,
                     _3399 };
    assign _220 = host_lane0_lsb_first;
    assign _3401 = _220 ? _3391 : _3400;
    assign _3402 = _3401[0:0];
    assign _3891 = g_bitpos_0 + _488;
    assign _3892 = _699 ? _3891 : _3889;
    assign _3893 = _690 ? _3892 : _3889;
    assign _3894 = _675 ? _3893 : _3889;
    assign _3895 = _487 ? _3889 : _3894;
    assign _3885 = g_bitpos_0 + _488;
    assign _3886 = g_data_left_0 ? _3885 : g_bitpos_0;
    assign _3887 = _471 ? g_bitpos_0 : _3886;
    assign _3888 = _726 ? _3887 : g_bitpos_0;
    assign _3889 = _718 ? _3888 : g_bitpos_0;
    assign _3896 = _441 ? _3895 : _3889;
    assign _3898 = _339 ? _458 : _3896;
    assign _221 = _3898;
    always @(posedge _316) begin
        if (_314)
            g_bitpos_0 <= _458;
        else
            g_bitpos_0 <= _221;
    end
    always @* begin
        case (g_bitpos_0)
        0:
            _3410 <= _3402;
        1:
            _3410 <= _3403;
        2:
            _3410 <= _3404;
        3:
            _3410 <= _3405;
        4:
            _3410 <= _3406;
        5:
            _3410 <= _3407;
        6:
            _3410 <= _3408;
        default:
            _3410 <= _3409;
        endcase
    end
    assign _223 = host_lane0_crc_inv;
    assign _225 = host_lane0_init;
    assign _3951 = g_crc_0[30:0];
    assign _3953 = { _3951,
                     _1832 };
    assign _3944 = g_crc_0[31:31];
    assign _3945 = _477 ^ _3944;
    assign _3947 = _3945 ? _230 : _2104;
    assign _3941 = g_crc_0[30:0];
    assign _3943 = { _3941,
                     _1832 };
    assign _3948 = _3943 ^ _3947;
    assign _3937 = g_cnt_0[5:0];
    assign _3938 = _3937 < _241;
    assign _3939 = ~ _3938;
    assign _3932 = g_cnt_0[15:6];
    assign _3934 = _3932 == _2028;
    assign _3935 = ~ _3934;
    assign _3931 = ~ _243;
    assign _3936 = _3931 | _3935;
    assign _3940 = _3936 | _3939;
    assign _3949 = _3940 ? _3948 : _3930;
    assign _3950 = _690 ? _3949 : _3930;
    assign _227 = host_lane0_crc_width;
    assign _3908 = g_left_0 - _3057;
    assign _3909 = _3110 ? _3908 : _3906;
    assign _3910 = _675 ? _3909 : _3906;
    assign _3911 = _487 ? _3906 : _3910;
    assign _3902 = g_left_0 - _3057;
    assign _3903 = g_data_left_0 ? g_left_0 : _3902;
    assign _3904 = _471 ? g_left_0 : _3903;
    assign _3905 = _726 ? _3904 : g_left_0;
    assign _3906 = _718 ? _3905 : g_left_0;
    assign _3912 = _441 ? _3911 : _3906;
    assign _3913 = _3900 ? _227 : _3912;
    assign _3915 = _339 ? _3176 : _3913;
    assign _228 = _3915;
    always @(posedge _316) begin
        if (_314)
            g_left_0 <= _3176;
        else
            g_left_0 <= _228;
    end
    assign _724 = g_left_0 == _3176;
    assign _725 = ~ _724;
    assign _3108 = ~ g_data_left_0;
    assign _3107 = _441 & _675;
    assign _3109 = _3107 & _3108;
    assign _3110 = _3109 & _725;
    assign _3954 = _3110 ? _3953 : _3950;
    assign _3955 = _675 ? _3954 : _3930;
    assign _3956 = _487 ? _3930 : _3955;
    assign _230 = host_lane0_poly;
    assign _3922 = g_crc_0[31:31];
    assign _3923 = _3412 ^ _3922;
    assign _3925 = _3923 ? _230 : _2104;
    assign _3919 = g_crc_0[30:0];
    assign _3921 = { _3919,
                     _1832 };
    assign _3926 = _3921 ^ _3925;
    assign _3916 = g_crc_0[30:0];
    assign _3918 = { _3916,
                     _1832 };
    assign _3927 = g_data_left_0 ? _3926 : _3918;
    assign _3928 = _471 ? g_crc_0 : _3927;
    assign _3929 = _726 ? _3928 : g_crc_0;
    assign _3930 = _718 ? _3929 : g_crc_0;
    assign _3957 = _441 ? _3956 : _3930;
    assign _3958 = _339 ? _225 : _3957;
    assign _3960 = _337 ? _2104 : _3958;
    assign _231 = _3960;
    always @(posedge _316) begin
        if (_314)
            g_crc_0 <= _2104;
        else
            g_crc_0 <= _231;
    end
    assign _3114 = g_crc_0[31:31];
    assign _3115 = _3114 ^ _223;
    assign _3976 = _3975 ? _3973 : g_lim_0;
    assign _3977 = g_len_cap_0 ? _3976 : g_lim_0;
    assign _232 = _3977;
    always @(posedge _316) begin
        if (_314)
            g_lim_0 <= _764;
        else
            g_lim_0 <= _232;
    end
    assign _687 = { _764,
                    g_lim_0 };
    assign _234 = host_lane0_frame_bits;
    assign _3088 = g_sr_0[14:0];
    assign _3089 = { _3088,
                     _477 };
    assign _3978 = _675 ? _3089 : g_sr_0;
    assign _3979 = _487 ? g_sr_0 : _3978;
    assign _3980 = _441 ? _3979 : g_sr_0;
    assign _3982 = _339 ? _1695 : _3980;
    assign _235 = _3982;
    always @(posedge _316) begin
        if (_314)
            g_sr_0 <= _1695;
        else
            g_sr_0 <= _235;
    end
    assign _3968 = g_sr_0[3:0];
    assign _237 = host_lane0_len_max;
    assign _3969 = _237 < _3968;
    assign _3970 = _3969 ? _237 : _3968;
    assign _3972 = { _1832,
                     _3970,
                     _458 };
    assign _239 = host_lane0_skip;
    assign _3966 = { _2704,
                     _239 };
    assign _3973 = _3966 + _3972;
    assign _3974 = { _764,
                     _3973 };
    assign _3975 = _3974 < _234;
    assign _4003 = _3975 ? _1834 : g_len_known_0;
    assign _241 = host_lane0_len_pos;
    assign _3989 = g_cnt_0[5:0];
    assign _3990 = _3989 == _241;
    assign _3985 = g_cnt_0[15:6];
    assign _3987 = _3985 == _2028;
    assign _243 = host_lane0_crc_resid;
    assign _3983 = ~ _243;
    assign _245 = host_lane0_len_en;
    assign _3984 = _245 & _3983;
    assign _3988 = _3984 & _3987;
    assign _3991 = _3988 & _3990;
    assign _3993 = _3991 ? _1834 : g_len_cap_0;
    assign _3994 = _690 ? _3993 : g_len_cap_0;
    assign _3995 = _675 ? _3994 : g_len_cap_0;
    assign _3996 = _487 ? g_len_cap_0 : _3995;
    assign _3997 = _441 ? _3996 : g_len_cap_0;
    assign _3999 = g_len_cap_0 ? _1832 : _3997;
    assign _4001 = _339 ? _1832 : _3999;
    assign _246 = _4001;
    always @(posedge _316) begin
        if (_314)
            g_len_cap_0 <= _1832;
        else
            g_len_cap_0 <= _246;
    end
    assign _4004 = g_len_cap_0 ? _4003 : g_len_known_0;
    assign _4006 = _339 ? _1832 : _4004;
    assign _247 = _4006;
    always @(posedge _316) begin
        if (_314)
            g_len_known_0 <= _1832;
        else
            g_len_known_0 <= _247;
    end
    assign _688 = g_len_known_0 ? _687 : _234;
    assign _4026 = g_cnt_0 + _4543;
    assign _4027 = _690 ? _4026 : _4024;
    assign _675 = ~ _471;
    assign _4028 = _675 ? _4027 : _4024;
    assign _4009 = _487 ? _4008 : _477;
    assign _4007 = _726 ? _3412 : g_last_0;
    assign _4008 = _718 ? _4007 : g_last_0;
    assign _4010 = _441 ? _4009 : _4008;
    assign _4012 = _339 ? _1834 : _4010;
    assign _248 = _4012;
    always @(posedge _316) begin
        if (_314)
            g_last_0 <= vdd;
        else
            g_last_0 <= _248;
    end
    assign _483 = ~ g_last_0;
    assign _479 = _253 == _2060;
    assign _484 = _479 ? _483 : gnd;
    assign _4014 = _269 == _2060;
    assign _4015 = _4014 ? _361 : g_prev_0;
    assign _4016 = _441 ? _4015 : g_prev_0;
    assign _4018 = _339 ? _1834 : _4016;
    assign _249 = _4018;
    always @(posedge _316) begin
        if (_314)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _249;
    end
    assign _476 = _361 == g_prev_0;
    assign _473 = _269 == _2060;
    assign _477 = _473 ? _476 : _361;
    assign _485 = _477 == _484;
    assign _486 = ~ _485;
    assign _487 = _471 & _486;
    assign _4029 = _487 ? _4024 : _4028;
    assign _4020 = g_cnt_0 + _4543;
    assign _4021 = g_data_left_0 ? _4020 : g_cnt_0;
    assign _4022 = _471 ? g_cnt_0 : _4021;
    assign _4023 = _726 ? _4022 : g_cnt_0;
    assign _4024 = _718 ? _4023 : g_cnt_0;
    assign _4030 = _441 ? _4029 : _4024;
    assign _4032 = _339 ? _1695 : _4030;
    assign _250 = _4032;
    always @(posedge _316) begin
        if (_314)
            g_cnt_0 <= _1695;
        else
            g_cnt_0 <= _250;
    end
    assign g_data_left_0 = g_cnt_0 < _688;
    assign _3411 = g_data_left_0 ? _3410 : _3115;
    assign _3412 = _471 ? _484 : _3411;
    assign _4038 = _3412 == g_last_0;
    assign _4036 = g_run_0 == _458;
    assign _4037 = ~ _4036;
    assign _4039 = _4037 & _4038;
    assign _4043 = _4039 ? _4042 : _488;
    assign _4034 = _253 == _2061;
    assign _4048 = _4034 ? _4047 : _4043;
    assign _4049 = _726 ? _4048 : g_run_0;
    assign _4050 = _718 ? _4049 : g_run_0;
    assign _4068 = _441 ? _4067 : _4050;
    assign _4070 = _339 ? _458 : _4068;
    assign _251 = _4070;
    always @(posedge _316) begin
        if (_314)
            g_run_0 <= _458;
        else
            g_run_0 <= _251;
    end
    assign _470 = g_run_0 == _143;
    assign _253 = host_lane0_stuff;
    assign _465 = _253 == _2704;
    assign _466 = ~ _465;
    assign _471 = _466 & _470;
    assign _719 = _471 | g_data_left_0;
    assign _726 = _719 | _725;
    assign _4084 = _726 ? _4083 : _1834;
    assign _709 = ~ _275;
    assign _710 = _345 & _709;
    assign _718 = _710 & _717;
    assign _4085 = _718 ? _4084 : f_lane0_out;
    assign _714 = _414 == _1695;
    assign _712 = _379 == _1695;
    assign _715 = _407 ? _714 : _712;
    assign _716 = _375 ? vdd : _715;
    assign _717 = _271 ? _439 : _716;
    assign _4077 = ~ _717;
    assign _4074 = _269 == _2061;
    assign _4071 = ~ _275;
    assign _4072 = _345 & _4071;
    assign _4075 = _4072 & _4074;
    assign _4076 = _4075 & _440;
    assign _4078 = _4076 & _4077;
    assign _4086 = _4078 ? _3180 : _4085;
    assign _4088 = _456 ? _1834 : _4086;
    assign _4090 = _707 ? _1834 : _4088;
    assign _4092 = _339 ? _1834 : _4090;
    assign _4094 = _337 ? _1834 : _4092;
    assign _254 = _4094;
    always @(posedge _316) begin
        if (_314)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _254;
    end
    assign _454 = _361 == f_lane0_out;
    assign _455 = ~ _454;
    assign _437 = ~ _431;
    assign _438 = _434 & _437;
    always @(posedge _316) begin
        if (_314)
            _434 <= _1832;
        else
            _434 <= _431;
    end
    assign _435 = ~ _434;
    assign _427 = _349[7:7];
    assign _426 = _349[6:6];
    assign _425 = _349[5:5];
    assign _424 = _349[4:4];
    assign _423 = _349[3:3];
    assign _422 = _349[2:2];
    assign _421 = _349[1:1];
    assign _420 = _349[0:0];
    assign _256 = host_lane0_clk_pin;
    always @* begin
        case (_256)
        0:
            _428 <= _420;
        1:
            _428 <= _421;
        2:
            _428 <= _422;
        3:
            _428 <= _423;
        4:
            _428 <= _424;
        5:
            _428 <= _425;
        6:
            _428 <= _426;
        default:
            _428 <= _427;
        endcase
    end
    always @(posedge _316) begin
        if (_314)
            _431 <= _1832;
        else
            _431 <= _428;
    end
    assign _436 = _431 & _435;
    assign _258 = host_lane0_clk_edge;
    assign _439 = _258 ? _438 : _436;
    assign _418 = _403 == _1695;
    assign _415 = _414 == _403;
    assign _408 = _379 == _403;
    assign _406 = ~ _370;
    assign _397 = _260[15:2];
    assign _398 = { _2704,
                    _397 };
    assign _394 = _260[15:1];
    assign _395 = { _1832,
                    _394 };
    assign _399 = _395 + _398;
    assign _391 = _260[15:1];
    assign _392 = { _1832,
                    _391 };
    assign _389 = _275 & _372;
    assign _400 = _389 ? _399 : _392;
    always @(posedge _316) begin
        if (_314)
            _403 <= _1695;
        else
            _403 <= _400;
    end
    assign _404 = _379 < _403;
    assign _381 = _260[15:2];
    assign _382 = { _2704,
                    _381 };
    always @(posedge _316) begin
        if (_314)
            _385 <= _1695;
        else
            _385 <= _382;
    end
    assign _4140 = ~ _370;
    assign _4141 = _405 & _4140;
    assign _4142 = _4141 ? _414 : _379;
    assign _4144 = _375 ? _1695 : _4142;
    assign _4146 = _4144 + _4543;
    assign _4124 = _4118 == _1652;
    assign _410 = _260[15:1];
    assign _411 = { _1832,
                    _410 };
    always @(posedge _316) begin
        if (_314)
            _414 <= _1695;
        else
            _414 <= _411;
    end
    assign _4120 = { gnd,
                     _414 };
    assign _4121 = _4120 == _4118;
    assign _4114 = { gnd,
                     _260 };
    always @(posedge _316) begin
        if (_314)
            _4117 <= _1652;
        else
            _4117 <= _4114;
    end
    assign _260 = host_lane0_div_int;
    assign _4108 = { gnd,
                     _260 };
    assign _4110 = _4108 - _3748;
    always @(posedge _316) begin
        if (_314)
            _4113 <= _1652;
        else
            _4113 <= _4110;
    end
    assign _262 = host_lane0_div_frac;
    assign _4128 = { gnd,
                     _262 };
    assign _4130 = _4129[7:0];
    assign _4131 = _4126 ? _4130 : _4102;
    assign _4132 = _4099 ? _4131 : _4102;
    assign _4134 = _339 ? _764 : _4132;
    assign _263 = _4134;
    always @(posedge _316) begin
        if (_314)
            _4102 <= _764;
        else
            _4102 <= _263;
    end
    assign _4127 = { gnd,
                     _4102 };
    assign _4129 = _4127 + _4128;
    assign _4135 = _4129[8:8];
    assign _4136 = _4126 ? _4135 : _4107;
    assign _4137 = _4099 ? _4136 : _4107;
    assign _4139 = _339 ? _1832 : _4137;
    assign _264 = _4139;
    always @(posedge _316) begin
        if (_314)
            _4107 <= _1832;
        else
            _4107 <= _264;
    end
    assign _4118 = _4107 ? _4117 : _4113;
    assign _4104 = { gnd,
                     _379 };
    assign _4119 = _4104 == _4118;
    assign _4122 = _407 ? _4121 : _4119;
    assign _4125 = _375 ? _4124 : _4122;
    assign _4103 = ~ _271;
    assign _4126 = _4103 & _4125;
    assign _4148 = _4126 ? _1695 : _4146;
    assign _4098 = ~ _271;
    assign _4096 = _370 & _368;
    assign _663 = g_mode_0 == _1976;
    assign _4095 = _345 | _663;
    assign _4097 = _4095 | _4096;
    assign _4099 = _4097 & _4098;
    assign _4149 = _4099 ? _4148 : _379;
    assign _4151 = _339 ? _1695 : _4149;
    assign _265 = _4151;
    always @(posedge _316) begin
        if (_314)
            _379 <= _1695;
        else
            _379 <= _265;
    end
    assign _386 = _379 < _385;
    assign _387 = ~ _386;
    assign _376 = _368 & _372;
    assign _388 = _376 & _387;
    assign _405 = _388 & _404;
    assign _407 = _405 & _406;
    assign _416 = _407 ? _415 : _408;
    assign _372 = _269 == _2061;
    assign _373 = ~ _372;
    assign _370 = g_mode_0 == _2060;
    assign _374 = _370 | _373;
    assign _367 = ~ _271;
    always @(posedge _316) begin
        if (_314)
            _364 <= _1832;
        else
            _364 <= _361;
    end
    assign _357 = _349[7:7];
    assign _356 = _349[6:6];
    assign _355 = _349[5:5];
    assign _354 = _349[4:4];
    assign _353 = _349[3:3];
    assign _352 = _349[2:2];
    assign _351 = _349[1:1];
    assign _350 = _349[0:0];
    assign _267 = host_lane0_data_pin;
    always @* begin
        case (_267)
        0:
            _358 <= _350;
        1:
            _358 <= _351;
        2:
            _358 <= _352;
        3:
            _358 <= _353;
        4:
            _358 <= _354;
        5:
            _358 <= _355;
        6:
            _358 <= _356;
        default:
            _358 <= _357;
        endcase
    end
    always @(posedge _316) begin
        if (_314)
            _361 <= _1832;
        else
            _361 <= _358;
    end
    assign _365 = _361 ^ _364;
    assign _366 = _275 & _365;
    assign _368 = _366 & _367;
    assign _375 = _368 & _374;
    assign _419 = _375 ? _418 : _416;
    assign _440 = _271 ? _439 : _419;
    assign _269 = host_lane0_code;
    assign _448 = _269 == _2061;
    assign _449 = ~ _448;
    assign _271 = host_lane0_clk_pin_en;
    assign _445 = ~ _271;
    assign _273 = host_lane0_readback;
    assign _275 = host_lane0_dir;
    assign _442 = ~ _275;
    assign _443 = _345 & _442;
    assign _444 = _443 & _273;
    assign _446 = _444 & _445;
    assign _450 = _446 & _449;
    assign _451 = _450 & _440;
    assign _456 = _451 & _455;
    assign _4163 = _456 ? _2704 : _4161;
    assign _4215 = _441 ? _4214 : _4163;
    assign _707 = _276 == _460;
    assign _4217 = _707 ? _2704 : _4215;
    assign _3900 = _276 == _1882;
    assign _4224 = _3900 ? _4223 : _4217;
    assign _339 = _276 == _488;
    assign _4230 = _339 ? _4229 : _4224;
    assign _2754 = _1279[90:88];
    assign _2753 = _1273[90:88];
    assign _2752 = _1267[90:88];
    assign _2751 = _909[90:88];
    always @* begin
        case (f_winner)
        0:
            _2755 <= _2751;
        1:
            _2755 <= _2752;
        2:
            _2755 <= _2753;
        default:
            _2755 <= _2754;
        endcase
    end
    assign _2747 = _1279[87:87];
    assign _2746 = _1273[87:87];
    assign _2745 = _1267[87:87];
    assign _2744 = _909[87:87];
    always @* begin
        case (f_winner)
        0:
            _2748 <= _2744;
        1:
            _2748 <= _2745;
        2:
            _2748 <= _2746;
        default:
            _2748 <= _2747;
        endcase
    end
    assign _4152 = ~ _2748;
    assign _4153 = _1712 & _4152;
    assign _4155 = _4153 ? _2755 : _458;
    assign _276 = _4155;
    assign _336 = _276 == _461;
    assign _337 = _336 | _323;
    assign _4232 = _337 ? _2704 : _4230;
    assign _277 = _4232;
    always @(posedge _316) begin
        if (_314)
            g_mode_0 <= _2704;
        else
            g_mode_0 <= _277;
    end
    assign _345 = g_mode_0 == _2061;
    assign _346 = _345 & _275;
    assign _441 = _346 & _440;
    assign _676 = _441 & _675;
    assign _690 = _676 & g_data_left_0;
    assign _699 = _690 & _698;
    assign _705 = _699 & _704;
    assign _744 = _705 | _743;
    assign _3164 = _744 | _851;
    assign _279 = host_rx_to_tx;
    assign _3165 = _279 & _3164;
    assign _280 = _3165;
    assign _3192 = _280 | _3191;
    assign _3194 = _3192 & _3193;
    assign _4233 = _3194 ^ _3871;
    assign _4239 = _4233 ? _4238 : _281;
    always @(posedge _316) begin
        if (_314)
            _4242 <= _3176;
        else
            _4242 <= _4239;
    end
    assign _281 = _4242;
    assign _1196 = _281 == _3176;
    assign _4244 = _1196 ? _766 : _3388;
    assign _1805 = _1262[28:27];
    assign _1803 = _1279[95:94];
    assign _1802 = _1273[95:94];
    assign _1801 = _1267[95:94];
    assign _1800 = _909[95:94];
    always @* begin
        case (f_winner)
        0:
            _1804 <= _1800;
        1:
            _1804 <= _1801;
        2:
            _1804 <= _1802;
        default:
            _1804 <= _1803;
        endcase
    end
    assign _1806 = _893 ? _1805 : _1804;
    always @* begin
        case (_1806)
        0:
            _4256 <= _1189;
        1:
            _4256 <= _4244;
        2:
            _4256 <= _4253;
        default:
            _4256 <= _4255;
        endcase
    end
    assign _4257 = _1713 ? _4256 : _1189;
    assign _282 = _4257;
    always @(posedge _316) begin
        if (_314)
            _1189 <= _764;
        else
            _1189 <= _282;
    end
    assign _1190 = _1189[0:0];
    assign _4268 = 8'b00001000;
    assign _4267 = 8'b00000111;
    assign _4266 = _1184 - _770;
    assign _4263 = _1262[30:29];
    assign _4261 = _1279[99:98];
    assign _4260 = _1273[99:98];
    assign _4259 = _1267[99:98];
    assign _4258 = _909[99:98];
    always @* begin
        case (f_winner)
        0:
            _4262 <= _4258;
        1:
            _4262 <= _4259;
        2:
            _4262 <= _4260;
        default:
            _4262 <= _4261;
        endcase
    end
    assign _4264 = _893 ? _4263 : _4262;
    always @* begin
        case (_4264)
        0:
            _4269 <= _1184;
        1:
            _4269 <= _4266;
        2:
            _4269 <= _4267;
        default:
            _4269 <= _4268;
        endcase
    end
    assign _4270 = _1713 ? _4269 : _1184;
    assign _283 = _4270;
    always @(posedge _316) begin
        if (_314)
            _1184 <= _764;
        else
            _1184 <= _283;
    end
    assign _1186 = _1184 == _764;
    assign _1384 = _1267[61:58];
    always @* begin
        case (_1384)
        0:
            _1385 <= vdd;
        1:
            _1385 <= _1186;
        2:
            _1385 <= _1190;
        3:
            _1385 <= _1194;
        4:
            _1385 <= _1196;
        5:
            _1385 <= _746;
        6:
            _1385 <= _1200;
        7:
            _1385 <= _1203;
        8:
            _1385 <= _663;
        9:
            _1385 <= _666;
        10:
            _1385 <= _669;
        11:
            _1385 <= _672;
        12:
            _1385 <= _651;
        13:
            _1385 <= _654;
        14:
            _1385 <= _657;
        default:
            _1385 <= _660;
        endcase
    end
    assign _1387 = _1385 ^ _1386;
    assign _1379 = _1267[57:42];
    assign _1381 = _1379 == _2013;
    assign _1370 = _1316[57:42];
    assign _1371 = { gnd,
                     _1370 };
    assign _1372 = _1371 + _1359;
    always @(posedge _316) begin
        if (_314)
            _1375 <= _1652;
        else
            _1375 <= _1372;
    end
    assign _1376 = _1375 < _1315;
    assign _1377 = ~ _1376;
    assign _1366 = _1267[41:26];
    assign _1368 = _1366 == _1695;
    assign _1144 = _1140 + _488;
    assign _4285 = _1140 + _488;
    assign _4281 = _1140 == _2485;
    assign _4282 = ~ _4281;
    assign _4279 = _926[0:0];
    assign _4283 = _4279 & _4282;
    assign _4286 = _4283 ? _4285 : _1140;
    assign _4276 = _926[0:0];
    assign _4277 = ~ _4276;
    assign _4275 = f_chg_now[0:0];
    assign _4278 = _4275 & _4277;
    assign _4288 = _4278 ? _488 : _4286;
    assign _4272 = _885 == _2061;
    assign _4274 = _4272 ? _458 : _1140;
    assign _4271 = _885 == _2060;
    assign _4289 = _4271 ? _4288 : _4274;
    assign _284 = _4289;
    always @(posedge _316) begin
        if (_314)
            _1140 <= _458;
        else
            _1140 <= _284;
    end
    assign _1142 = _1140 == _2485;
    assign _1145 = _1142 ? _1140 : _1144;
    assign _1135 = _926[0:0];
    assign _1136 = ~ _1135;
    assign _1134 = f_chg_now[0:0];
    assign _1137 = _1134 & _1136;
    assign _1147 = _1137 ? _488 : _1145;
    assign _1131 = f_changed_all[0:0];
    assign _1132 = f_in_fetch & _1131;
    assign _1148 = _1132 ? _1147 : _458;
    assign _1350 = _1320[0:0];
    assign _1352 = _1350 ? _1148 : _458;
    assign _1123 = _1119 + _488;
    assign _4304 = _1119 + _488;
    assign _4300 = _1119 == _2485;
    assign _4301 = ~ _4300;
    assign _4298 = _926[1:1];
    assign _4302 = _4298 & _4301;
    assign _4305 = _4302 ? _4304 : _1119;
    assign _4295 = _926[1:1];
    assign _4296 = ~ _4295;
    assign _4294 = f_chg_now[1:1];
    assign _4297 = _4294 & _4296;
    assign _4307 = _4297 ? _488 : _4305;
    assign _4291 = _885 == _2061;
    assign _4293 = _4291 ? _458 : _1119;
    assign _4290 = _885 == _2060;
    assign _4308 = _4290 ? _4307 : _4293;
    assign _285 = _4308;
    always @(posedge _316) begin
        if (_314)
            _1119 <= _458;
        else
            _1119 <= _285;
    end
    assign _1121 = _1119 == _2485;
    assign _1124 = _1121 ? _1119 : _1123;
    assign _1114 = _926[1:1];
    assign _1115 = ~ _1114;
    assign _1113 = f_chg_now[1:1];
    assign _1116 = _1113 & _1115;
    assign _1126 = _1116 ? _488 : _1124;
    assign _1110 = f_changed_all[1:1];
    assign _1111 = f_in_fetch & _1110;
    assign _1127 = _1111 ? _1126 : _458;
    assign _1347 = _1320[1:1];
    assign _1349 = _1347 ? _1127 : _458;
    assign _1353 = _1349 < _1352;
    assign _1354 = _1353 ? _1352 : _1349;
    assign _1100 = _1096 + _488;
    assign _4323 = _1096 + _488;
    assign _4319 = _1096 == _2485;
    assign _4320 = ~ _4319;
    assign _4317 = _926[2:2];
    assign _4321 = _4317 & _4320;
    assign _4324 = _4321 ? _4323 : _1096;
    assign _4314 = _926[2:2];
    assign _4315 = ~ _4314;
    assign _4313 = f_chg_now[2:2];
    assign _4316 = _4313 & _4315;
    assign _4326 = _4316 ? _488 : _4324;
    assign _4310 = _885 == _2061;
    assign _4312 = _4310 ? _458 : _1096;
    assign _4309 = _885 == _2060;
    assign _4327 = _4309 ? _4326 : _4312;
    assign _286 = _4327;
    always @(posedge _316) begin
        if (_314)
            _1096 <= _458;
        else
            _1096 <= _286;
    end
    assign _1098 = _1096 == _2485;
    assign _1101 = _1098 ? _1096 : _1100;
    assign _1091 = _926[2:2];
    assign _1092 = ~ _1091;
    assign _1090 = f_chg_now[2:2];
    assign _1093 = _1090 & _1092;
    assign _1103 = _1093 ? _488 : _1101;
    assign _1087 = f_changed_all[2:2];
    assign _1088 = f_in_fetch & _1087;
    assign _1104 = _1088 ? _1103 : _458;
    assign _1342 = _1320[2:2];
    assign _1344 = _1342 ? _1104 : _458;
    assign _1079 = _1075 + _488;
    assign _4342 = _1075 + _488;
    assign _4338 = _1075 == _2485;
    assign _4339 = ~ _4338;
    assign _4336 = _926[3:3];
    assign _4340 = _4336 & _4339;
    assign _4343 = _4340 ? _4342 : _1075;
    assign _4333 = _926[3:3];
    assign _4334 = ~ _4333;
    assign _4332 = f_chg_now[3:3];
    assign _4335 = _4332 & _4334;
    assign _4345 = _4335 ? _488 : _4343;
    assign _4329 = _885 == _2061;
    assign _4331 = _4329 ? _458 : _1075;
    assign _4328 = _885 == _2060;
    assign _4346 = _4328 ? _4345 : _4331;
    assign _287 = _4346;
    always @(posedge _316) begin
        if (_314)
            _1075 <= _458;
        else
            _1075 <= _287;
    end
    assign _1077 = _1075 == _2485;
    assign _1080 = _1077 ? _1075 : _1079;
    assign _1070 = _926[3:3];
    assign _1071 = ~ _1070;
    assign _1069 = f_chg_now[3:3];
    assign _1072 = _1069 & _1071;
    assign _1082 = _1072 ? _488 : _1080;
    assign _1066 = f_changed_all[3:3];
    assign _1067 = f_in_fetch & _1066;
    assign _1083 = _1067 ? _1082 : _458;
    assign _1339 = _1320[3:3];
    assign _1341 = _1339 ? _1083 : _458;
    assign _1345 = _1341 < _1344;
    assign _1346 = _1345 ? _1344 : _1341;
    assign _1355 = _1346 < _1354;
    assign _1356 = _1355 ? _1354 : _1346;
    assign _1054 = _1050 + _488;
    assign _4361 = _1050 + _488;
    assign _4357 = _1050 == _2485;
    assign _4358 = ~ _4357;
    assign _4355 = _926[4:4];
    assign _4359 = _4355 & _4358;
    assign _4362 = _4359 ? _4361 : _1050;
    assign _4352 = _926[4:4];
    assign _4353 = ~ _4352;
    assign _4351 = f_chg_now[4:4];
    assign _4354 = _4351 & _4353;
    assign _4364 = _4354 ? _488 : _4362;
    assign _4348 = _885 == _2061;
    assign _4350 = _4348 ? _458 : _1050;
    assign _4347 = _885 == _2060;
    assign _4365 = _4347 ? _4364 : _4350;
    assign _288 = _4365;
    always @(posedge _316) begin
        if (_314)
            _1050 <= _458;
        else
            _1050 <= _288;
    end
    assign _1052 = _1050 == _2485;
    assign _1055 = _1052 ? _1050 : _1054;
    assign _1045 = _926[4:4];
    assign _1046 = ~ _1045;
    assign _1044 = f_chg_now[4:4];
    assign _1047 = _1044 & _1046;
    assign _1057 = _1047 ? _488 : _1055;
    assign _1041 = f_changed_all[4:4];
    assign _1042 = f_in_fetch & _1041;
    assign _1058 = _1042 ? _1057 : _458;
    assign _1332 = _1320[4:4];
    assign _1334 = _1332 ? _1058 : _458;
    assign _1033 = _1029 + _488;
    assign _4380 = _1029 + _488;
    assign _4376 = _1029 == _2485;
    assign _4377 = ~ _4376;
    assign _4374 = _926[5:5];
    assign _4378 = _4374 & _4377;
    assign _4381 = _4378 ? _4380 : _1029;
    assign _4371 = _926[5:5];
    assign _4372 = ~ _4371;
    assign _4370 = f_chg_now[5:5];
    assign _4373 = _4370 & _4372;
    assign _4383 = _4373 ? _488 : _4381;
    assign _4367 = _885 == _2061;
    assign _4369 = _4367 ? _458 : _1029;
    assign _4366 = _885 == _2060;
    assign _4384 = _4366 ? _4383 : _4369;
    assign _289 = _4384;
    always @(posedge _316) begin
        if (_314)
            _1029 <= _458;
        else
            _1029 <= _289;
    end
    assign _1031 = _1029 == _2485;
    assign _1034 = _1031 ? _1029 : _1033;
    assign _1024 = _926[5:5];
    assign _1025 = ~ _1024;
    assign _1023 = f_chg_now[5:5];
    assign _1026 = _1023 & _1025;
    assign _1036 = _1026 ? _488 : _1034;
    assign _1020 = f_changed_all[5:5];
    assign _1021 = f_in_fetch & _1020;
    assign _1037 = _1021 ? _1036 : _458;
    assign _1329 = _1320[5:5];
    assign _1331 = _1329 ? _1037 : _458;
    assign _1335 = _1331 < _1334;
    assign _1336 = _1335 ? _1334 : _1331;
    assign _1010 = _1006 + _488;
    assign _4399 = _1006 + _488;
    assign _4395 = _1006 == _2485;
    assign _4396 = ~ _4395;
    assign _4393 = _926[6:6];
    assign _4397 = _4393 & _4396;
    assign _4400 = _4397 ? _4399 : _1006;
    assign _4390 = _926[6:6];
    assign _4391 = ~ _4390;
    assign _4389 = f_chg_now[6:6];
    assign _4392 = _4389 & _4391;
    assign _4402 = _4392 ? _488 : _4400;
    assign _4386 = _885 == _2061;
    assign _4388 = _4386 ? _458 : _1006;
    assign _4385 = _885 == _2060;
    assign _4403 = _4385 ? _4402 : _4388;
    assign _290 = _4403;
    always @(posedge _316) begin
        if (_314)
            _1006 <= _458;
        else
            _1006 <= _290;
    end
    assign _1008 = _1006 == _2485;
    assign _1011 = _1008 ? _1006 : _1010;
    assign _1001 = _926[6:6];
    assign _1002 = ~ _1001;
    assign _1000 = f_chg_now[6:6];
    assign _1003 = _1000 & _1002;
    assign _1013 = _1003 ? _488 : _1011;
    assign _997 = f_changed_all[6:6];
    assign _998 = f_in_fetch & _997;
    assign _1014 = _998 ? _1013 : _458;
    assign _1324 = _1320[6:6];
    assign _1326 = _1324 ? _1014 : _458;
    assign _989 = _985 + _488;
    assign _4418 = _985 + _488;
    assign _4414 = _985 == _2485;
    assign _4415 = ~ _4414;
    assign _4412 = _926[7:7];
    assign _4416 = _4412 & _4415;
    assign _4419 = _4416 ? _4418 : _985;
    assign _4409 = _926[7:7];
    assign _4410 = ~ _4409;
    assign _4408 = f_chg_now[7:7];
    assign _4411 = _4408 & _4410;
    assign _4421 = _4411 ? _488 : _4419;
    assign _4405 = _885 == _2061;
    assign _4407 = _4405 ? _458 : _985;
    assign _4404 = _885 == _2060;
    assign _4422 = _4404 ? _4421 : _4407;
    assign _291 = _4422;
    always @(posedge _316) begin
        if (_314)
            _985 <= _458;
        else
            _985 <= _291;
    end
    assign _987 = _985 == _2485;
    assign _990 = _987 ? _985 : _989;
    assign _980 = _926[7:7];
    assign _981 = ~ _980;
    assign _979 = f_chg_now[7:7];
    assign _982 = _979 & _981;
    assign _992 = _982 ? _488 : _990;
    assign _976 = f_changed_all[7:7];
    assign _977 = f_in_fetch & _976;
    assign _993 = _977 ? _992 : _458;
    assign _1320 = _1316[23:16];
    assign _1321 = _1320[7:7];
    assign _1323 = _1321 ? _993 : _458;
    assign _1327 = _1323 < _1326;
    assign _1328 = _1327 ? _1326 : _1323;
    assign _1337 = _1328 < _1336;
    assign _1338 = _1337 ? _1336 : _1328;
    assign _1357 = _1338 < _1356;
    assign _1358 = _1357 ? _1356 : _1338;
    assign _1359 = { _1597,
                     _1358 };
    assign _4425 = _890 == _488;
    assign _4426 = _4425 ? _308 : _907;
    assign _4423 = _885 == _2060;
    assign _4427 = _4423 ? _4426 : _907;
    assign _292 = _4427;
    always @(posedge _316) begin
        if (_314)
            _907 <= _897;
        else
            _907 <= _292;
    end
    assign _965 = _890 == _488;
    assign _966 = f_in_fetch & _965;
    assign _967 = _966 ? _308 : _907;
    assign _4430 = _890 == _460;
    assign _4431 = _4430 ? _308 : _904;
    assign _4428 = _885 == _2060;
    assign _4432 = _4428 ? _4431 : _904;
    assign _293 = _4432;
    always @(posedge _316) begin
        if (_314)
            _904 <= _897;
        else
            _904 <= _293;
    end
    assign _961 = _890 == _460;
    assign _962 = f_in_fetch & _961;
    assign _963 = _962 ? _308 : _904;
    assign _4435 = _890 == _1882;
    assign _4436 = _4435 ? _308 : _901;
    assign _4433 = _885 == _2060;
    assign _4437 = _4433 ? _4436 : _901;
    assign _294 = _4437;
    always @(posedge _316) begin
        if (_314)
            _901 <= _897;
        else
            _901 <= _294;
    end
    assign _957 = _890 == _1882;
    assign _958 = f_in_fetch & _957;
    assign _959 = _958 ? _308 : _901;
    assign _4478 = _4465 | f_sweeping;
    assign _4472 = ~ f_sweeping;
    assign _296 = host_rec_we;
    assign _4471 = _296 & _1848;
    assign f_store_we = _4471 & _4472;
    assign _298 = host_rec_wdata;
    always @(posedge _316) begin
        if (f_store_we)
            _4474[_4470] <= _298;
    end
    assign _4468 = _890[1:0];
    assign _300 = host_start_loc;
    assign _1279 = _908[511:400];
    assign _4450 = _1279[110:105];
    assign _1273 = _908[399:288];
    assign _4449 = _1273[110:105];
    assign _4448 = _1267[110:105];
    assign _4447 = _909[110:105];
    always @* begin
        case (f_winner)
        0:
            _4451 <= _4447;
        1:
            _4451 <= _4448;
        2:
            _4451 <= _4449;
        default:
            _4451 <= _4450;
        endcase
    end
    assign _4452 = _4451 == _1779;
    assign _4453 = ~ _4452;
    assign _4454 = _4453 ? _4451 : _1779;
    assign _302 = host_recover_loc;
    assign _4441 = _1908 ? _302 : _4440;
    assign _303 = _4441;
    always @(posedge _316) begin
        if (_314)
            _4440 <= _3176;
        else
            _4440 <= _303;
    end
    assign f_policy = _1262[59:58];
    assign _4444 = f_policy == _2061;
    assign _4445 = _4444 ? _4440 : _1779;
    assign _4446 = f_viol_now ? _4445 : _1779;
    assign _4455 = _1712 ? _4454 : _4446;
    assign _4442 = _885 == _2061;
    assign _4456 = _4442 ? _4455 : _1779;
    assign _4457 = _1908 ? _300 : _4456;
    assign _304 = _4457;
    always @(posedge _316) begin
        if (_314)
            _1779 <= _3176;
        else
            _1779 <= _304;
    end
    assign _4469 = { _1779,
                     _4468 };
    assign _4461 = f_sw_cnt + _2876;
    assign _4459 = _2863 ? _2031 : f_sw_cnt;
    assign _4462 = f_sweeping ? _4461 : _4459;
    assign _305 = _4462;
    always @(posedge _316) begin
        if (_314)
            f_sw_cnt <= _2031;
        else
            f_sw_cnt <= _305;
    end
    assign _4466 = f_sw_cnt[11:4];
    assign _307 = host_rec_waddr;
    assign _4467 = f_sweeping ? _4466 : _307;
    assign _4464 = _890 < _461;
    assign _4465 = f_in_fetch & _4464;
    assign _4470 = _4465 ? _4469 : _4467;
    assign _4475 = _4474[_4470];
    always @(posedge _316) begin
        if (_4478)
            _4479 <= _4475;
    end
    assign _308 = _4479;
    assign _953 = _890 == _461;
    assign _954 = f_in_fetch & _953;
    assign _955 = _954 ? _308 : _898;
    assign _968 = { _955,
                    _959,
                    _963,
                    _967 };
    assign _1316 = _968[287:176];
    assign _1317 = _1316[41:26];
    assign _1318 = { gnd,
                     _1317 };
    assign _1360 = _1318 + _1359;
    always @(posedge _316) begin
        if (_314)
            _1363 <= _1652;
        else
            _1363 <= _1360;
    end
    assign gnd = 1'b0;
    assign _1315 = { gnd,
                     _1312 };
    assign _1364 = _1315 < _1363;
    assign _1365 = ~ _1364;
    assign _1369 = _1365 | _1368;
    assign _1378 = _1369 & _1377;
    assign _4507 = _947 + _4543;
    assign _4503 = _947 == _2013;
    assign _4504 = ~ _4503;
    assign _4505 = _4501 & _4504;
    assign _4508 = _4505 ? _4507 : _947;
    assign _4487 = _4486[2:2];
    assign _4488 = _1713 & _4487;
    assign _4510 = _4488 ? _1695 : _4508;
    assign _4512 = _1908 ? _1695 : _4510;
    assign _309 = _4512;
    always @(posedge _316) begin
        if (_314)
            _947 <= _1695;
        else
            _947 <= _309;
    end
    assign _4524 = _944 + _4543;
    assign _4520 = _944 == _2013;
    assign _4521 = ~ _4520;
    assign _4499 = 9'b111111111;
    assign _4500 = _4492 == _4499;
    assign _4497 = 6'b111111;
    assign _4496 = _4492[5:0];
    assign _4498 = _4496 == _4497;
    assign _4491 = 9'b000000000;
    assign _4513 = 9'b000000001;
    assign _4514 = _4492 + _4513;
    assign _4516 = _1908 ? _4491 : _4514;
    assign _310 = _4516;
    always @(posedge _316) begin
        if (_314)
            _4492 <= _4491;
        else
            _4492 <= _310;
    end
    assign _4493 = _4492[2:0];
    assign _4495 = _4493 == _2485;
    assign _4489 = _1262[63:62];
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
    assign _4525 = _4522 ? _4524 : _944;
    assign _4517 = _4486[1:1];
    assign _4518 = _1713 & _4517;
    assign _4527 = _4518 ? _1695 : _4525;
    assign _4529 = _1908 ? _1695 : _4527;
    assign _311 = _4529;
    always @(posedge _316) begin
        if (_314)
            _944 <= _1695;
        else
            _944 <= _311;
    end
    assign _1311 = _1267[25:24];
    always @* begin
        case (_1311)
        0:
            _1312 <= _941;
        1:
            _1312 <= _944;
        2:
            _1312 <= _947;
        default:
            _1312 <= _947;
        endcase
    end
    assign _1314 = _1312 == _2013;
    assign _1382 = _1314 ? _1381 : _1378;
    always @(posedge _316) begin
        if (_314)
            _929 <= _764;
        else
            _929 <= _913;
    end
    assign f_chg_now = _913 ^ _929;
    assign _4531 = _885 == _2061;
    assign _4533 = _4531 ? _764 : _926;
    assign _4530 = _885 == _2060;
    assign _4534 = _4530 ? f_changed_all : _4533;
    assign _4536 = _1908 ? _764 : _4534;
    assign _312 = _4536;
    always @(posedge _316) begin
        if (_314)
            _926 <= _764;
        else
            _926 <= _312;
    end
    assign f_changed_all = _926 | f_chg_now;
    assign _1305 = f_changed_all & f_chgmask1;
    assign _1307 = _1305 == _764;
    assign _1308 = ~ _1307;
    assign f_chgmask1 = _1267[23:16];
    assign _1304 = f_chgmask1 == _764;
    assign _1309 = _1304 | _1308;
    assign _1298 = _1267[7:0];
    assign _1296 = _1267[15:8];
    assign vdd = 1'b1;
    assign _314 = clear;
    assign _316 = clock;
    assign _318 = pins_in;
    always @(posedge _316) begin
        if (_314)
            _349 <= _764;
        else
            _349 <= _318;
    end
    always @(posedge _316) begin
        if (_314)
            _913 <= _764;
        else
            _913 <= _349;
    end
    assign _1297 = _913 ^ _1296;
    assign _1299 = _1297 & _1298;
    assign _1301 = _1299 == _764;
    assign _1267 = _908[287:176];
    assign f_valid1 = _1267[111:111];
    assign _1302 = f_valid1 & _1301;
    assign _1310 = _1302 & _1309;
    assign _1383 = _1310 & _1382;
    assign _1388 = _1383 & _1387;
    assign _1427 = _1388 & _1426;
    assign _1428 = f_in_eval & _1427;
    assign _1432 = _1428 & _1431;
    assign f_fire1 = _1432 & _1294;
    assign _1718 = f_fire1 ? _2060 : _1716;
    assign f_winner = f_fire0 ? _2704 : _1718;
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
    assign _4486 = _893 ? _4485 : _4484;
    assign _4537 = _4486[0:0];
    assign _892 = _890 == _461;
    assign f_in_fetch = _885 == _2060;
    assign _893 = f_in_fetch & _892;
    assign _1713 = _893 | _1712;
    assign _4538 = _1713 & _4537;
    assign _4547 = _4538 ? _1695 : _4545;
    assign _4549 = _1908 ? _1695 : _4547;
    assign _319 = _4549;
    always @(posedge _316) begin
        if (_314)
            _941 <= _1695;
        else
            _941 <= _319;
    end
    assign _1956 = _1262[33:32];
    always @* begin
        case (_1956)
        0:
            _1957 <= _941;
        1:
            _1957 <= _944;
        2:
            _1957 <= _947;
        default:
            _1957 <= _947;
        endcase
    end
    assign _1955 = _1262[49:34];
    assign _1958 = _1955 < _1957;
    assign _1262 = _908[63:0];
    assign _1953 = _1262[31:31];
    assign _1951 = ~ _1712;
    assign _1952 = f_in_eval & _1951;
    assign _1954 = _1952 & _1953;
    assign _1959 = _1954 & _1958;
    assign _1964 = _1959 & _1963;
    assign _1972 = _1964 | f_unexp_now;
    assign f_viol_now = _1972 | f_amb_now;
    assign _4555 = f_viol_now ? _4554 : _890;
    assign _4558 = _1712 ? _4557 : _4555;
    assign _4551 = _885 == _2061;
    assign _4559 = _4551 ? _4558 : _890;
    assign _4550 = _885 == _2060;
    assign _4562 = _4550 ? _4561 : _4559;
    assign _4564 = _1908 ? _458 : _4562;
    assign _320 = _4564;
    always @(posedge _316) begin
        if (_314)
            _890 <= _458;
        else
            _890 <= _320;
    end
    assign _4567 = _890 == _461;
    assign _4568 = _4567 ? _308 : _898;
    assign _4565 = _885 == _2060;
    assign _4569 = _4565 ? _4568 : _898;
    assign _321 = _4569;
    always @(posedge _316) begin
        if (_314)
            _898 <= _897;
        else
            _898 <= _321;
    end
    assign _908 = { _898,
                    _901,
                    _904,
                    _907 };
    assign _909 = _908[175:64];
    assign f_valid0 = _909[111:111];
    assign _920 = f_valid0 & _919;
    assign _937 = _920 & _936;
    assign _1180 = _937 & _1179;
    assign _1207 = _1180 & _1206;
    assign _1251 = _1207 & _1250;
    assign f_in_eval = _885 == _2061;
    assign _1252 = f_in_eval & _1251;
    assign _1261 = _1252 & _1260;
    assign f_fire0 = _1261 & _1294;
    assign _1434 = f_fire0 | f_fire1;
    assign _1573 = _1434 | f_fire2;
    assign _1712 = _1573 | f_fire3;
    assign _4588 = _1712 ? _4587 : _4585;
    assign _4573 = _885 == _1976;
    assign _4575 = _4573 ? _2704 : _885;
    assign _4571 = _885 == _2061;
    assign _4589 = _4571 ? _4588 : _4575;
    assign _4570 = _885 == _2060;
    assign _4592 = _4570 ? _4591 : _4589;
    assign _323 = host_stop;
    assign _4594 = _323 ? _2704 : _4592;
    assign _4596 = _1908 ? _2060 : _4594;
    assign _324 = _4596;
    always @(posedge _316) begin
        if (_314)
            _885 <= _2704;
        else
            _885 <= _324;
    end
    assign _1848 = _885 == _2704;
    assign _326 = host_verify;
    assign _2861 = _326 & _1848;
    assign _2863 = _2861 & _2862;
    assign _4598 = _2863 ? _1834 : f_sweeping;
    assign _4608 = f_sweeping ? _4607 : _4598;
    assign _327 = _4608;
    always @(posedge _316) begin
        if (_314)
            f_sweeping <= _1832;
        else
            f_sweeping <= _327;
    end
    assign _4620 = f_sweeping ? _4619 : _4613;
    assign _328 = _4620;
    always @(posedge _316) begin
        if (_314)
            f_image_valid <= _1832;
        else
            f_image_valid <= _328;
    end
    assign _330 = host_start;
    assign _1908 = _330 & f_image_valid;
    assign _4644 = _1908 ? _764 : _4642;
    assign _331 = _4644;
    always @(posedge _316) begin
        if (_314)
            f_pout <= _764;
        else
            f_pout <= _331;
    end
    assign _2786 = f_pout[7:7];
    assign _333 = host_pin_src;
    assign _2782 = _333[23:21];
    always @* begin
        case (_2782)
        0:
            _2793 <= _2786;
        1:
            _2793 <= f_lane0_out;
        2:
            _2793 <= _2787;
        3:
            _2793 <= _2788;
        4:
            _2793 <= _2790;
        5:
            _2793 <= f_lane1_out;
        6:
            _2793 <= _2791;
        default:
            _2793 <= _2792;
        endcase
    end
    assign _2857 = { _2793,
                     _2802,
                     _2811,
                     _2820,
                     _2829,
                     _2838,
                     _2847,
                     _2856 };
    assign _4646 = _2857 & _4645;
    assign pins_out = _4646;
    assign pins_oe = _2860;
    assign st_running = _2717;
    assign st_in_entry = f_in_fetch;
    assign st_cur_loc = _1779;
    assign st_accepting = _2716;
    assign st_taken = _2714;
    assign st_taken_edge = _2711;
    assign st_viol = _2708;
    assign st_viol_kind = _2705;
    assign st_timestamp = ts_reg;
    assign st_tx_full = _748;
    assign st_tx_empty = _1196;
    assign st_rx_data = _2700;
    assign st_rx_empty = _2491;
    assign st_vlog_data = _2489;
    assign st_vlog_empty = _2000;
    assign st_cov_rdata = _2112;
    assign st_irq = _2004;
    assign st_halted_viol = _1937;
    assign st_rx_overflow = _1930;
    assign st_vlog_overflow = _1918;
    assign st_cov_overrun = _1911;
    assign st_host_err = _1895;
    assign st_host_err_cause = _1900;
    assign st_lane_active = _1846;
    assign st_image_valid = f_image_valid;
    assign st_verify_busy = f_sweeping;
    assign st_tx_collision = _1833;
    assign st_drops = _1799;
    assign st_lane_status = _674;

endmodule
