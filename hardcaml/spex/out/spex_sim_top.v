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
    wire [7:0] _761;
    wire [7:0] _767;
    wire [7:0] _768;
    wire [7:0] _763;
    wire _764;
    wire _765;
    wire _757;
    wire _754;
    wire _755;
    wire _751;
    wire _748;
    wire _749;
    wire _750;
    wire _752;
    wire _756;
    wire _758;
    wire _747;
    wire _759;
    wire _766;
    wire [7:0] _769;
    wire [7:0] _771;
    wire [7:0] _4;
    reg [7:0] _762;
    wire [7:0] _870;
    wire _866;
    wire _867;
    wire _859;
    wire _856;
    wire _857;
    wire _853;
    wire _850;
    wire _851;
    wire _852;
    wire _854;
    wire _858;
    wire _860;
    wire _746;
    wire _848;
    wire _849;
    wire _861;
    wire _868;
    wire [7:0] _871;
    wire [7:0] _873;
    wire [7:0] _5;
    reg [7:0] _864;
    wire [7:0] _1747;
    wire _1743;
    wire _1744;
    wire _1737;
    wire _1738;
    wire _1745;
    wire [7:0] _1748;
    wire [7:0] _1750;
    wire [7:0] _6;
    reg [7:0] _1741;
    wire [7:0] _1762;
    wire _1758;
    wire _1759;
    wire _1760;
    wire [7:0] _1763;
    wire [7:0] _1765;
    wire [7:0] _7;
    reg [7:0] _1756;
    wire [7:0] _1789;
    wire _1785;
    wire _1786;
    wire _1787;
    wire [7:0] _1790;
    wire _9;
    wire [7:0] _1792;
    wire [7:0] _10;
    reg [7:0] _1783;
    wire [39:0] _1793;
    wire _1826;
    wire _1828;
    wire _1806;
    wire _1824;
    wire _1829;
    wire _1831;
    wire _12;
    reg _1827;
    wire [1:0] _1840;
    wire [2:0] _1895;
    wire [2:0] _1897;
    wire [2:0] _17;
    reg [2:0] _1894;
    wire _1890;
    wire [2:0] _1880;
    wire [2:0] _1876;
    wire [2:0] _1877;
    wire [2:0] _1881;
    wire [2:0] _1873;
    wire [2:0] _1872;
    wire [2:0] _1874;
    wire [2:0] _1882;
    wire _1868;
    wire _1865;
    wire _1866;
    wire _1867;
    wire _1869;
    wire _1861;
    wire _1862;
    wire _1838;
    wire _1858;
    wire _1859;
    wire _1839;
    wire [1:0] _20;
    wire _1856;
    wire _1857;
    wire _1860;
    wire _1863;
    wire _1852;
    wire _1848;
    wire _1853;
    wire _1846;
    wire _22;
    wire _1845;
    wire _1847;
    wire _1854;
    wire _1843;
    wire _1844;
    wire _1855;
    wire _1864;
    wire _1870;
    wire [2:0] _1883;
    wire _1885;
    wire _1886;
    wire _1891;
    wire _1899;
    wire _24;
    wire _1901;
    wire _25;
    reg _1889;
    wire _1778;
    wire _1779;
    wire _1770;
    wire _1780;
    wire _1907;
    wire _1909;
    wire _27;
    reg _1905;
    wire _1753;
    wire _1914;
    wire _1916;
    wire _29;
    reg _1912;
    wire _1920;
    wire _1735;
    wire _1728;
    wire _1736;
    wire _846;
    wire _842;
    wire _847;
    wire _1917;
    wire _31;
    wire _1918;
    wire _1919;
    wire _1921;
    wire _1926;
    wire _1928;
    wire _32;
    reg _1924;
    wire _1932;
    wire _1933;
    wire _1938;
    wire _36;
    wire _1940;
    wire _1942;
    wire _37;
    reg _1936;
    wire _1971;
    wire _1973;
    wire _1969;
    wire _1975;
    wire _1976;
    wire _1977;
    wire _1944;
    wire _1978;
    wire _1980;
    wire _38;
    reg _1931;
    wire _1995;
    wire [4:0] _40;
    wire [5:0] _1988;
    wire _1989;
    wire _1990;
    wire _42;
    wire _1991;
    wire [4:0] _1983;
    wire [4:0] _1981;
    wire [4:0] _44;
    wire _1982;
    wire [4:0] _1984;
    wire [5:0] _1985;
    wire _1986;
    wire _1987;
    wire _1992;
    wire _1996;
    wire _1997;
    wire _1998;
    wire _2100;
    wire _2099;
    wire _2101;
    wire [31:0] _2098;
    wire _2092;
    wire _2090;
    wire _2088;
    wire _47;
    wire _2087;
    wire _2089;
    wire _2091;
    wire f_host_cov_we;
    wire _2094;
    wire [11:0] _2081;
    wire _2078;
    wire _2079;
    wire [11:0] _2080;
    wire _2082;
    wire [11:0] _2083;
    wire [11:0] _2084;
    wire [11:0] _2070;
    wire [11:0] _2031;
    wire [11:0] _2028;
    wire [12:0] _2025;
    wire [9:0] _2022;
    wire [12:0] _2023;
    wire [12:0] _2024;
    reg [2:0] _1999;
    wire [2:0] _48;
    reg [2:0] _2019;
    wire [12:0] _2020;
    wire [12:0] _2005;
    wire [12:0] _2004;
    wire [15:0] _2000;
    wire _2003;
    wire [12:0] _2006;
    wire [12:0] _49;
    reg [12:0] _2015;
    wire _2021;
    wire [12:0] _2026;
    wire [12:0] _2012;
    wire _2027;
    wire [11:0] _2030;
    wire [15:0] _2007;
    wire _2008;
    wire _50;
    reg _2011;
    wire [11:0] _2032;
    wire [11:0] _51;
    reg [11:0] _2071;
    wire [11:0] _2035;
    reg [1:0] _2001;
    reg [15:0] _2002;
    wire [15:0] _2033;
    wire _2034;
    wire [11:0] _2037;
    wire [11:0] _52;
    reg [11:0] _2068;
    wire _2072;
    wire _2073;
    wire [11:0] _2074;
    wire [11:0] _2065;
    wire _2075;
    wire [11:0] _2076;
    wire _2064;
    wire [11:0] _2077;
    wire [7:0] _2060;
    wire [1:0] _2055;
    wire [1:0] _2054;
    wire _2039;
    wire _2038;
    wire _2040;
    wire _53;
    reg _2053;
    wire [1:0] _2056;
    wire [6:0] _2050;
    wire [8:0] _2057;
    wire [7:0] _2048;
    wire [8:0] _2049;
    wire [8:0] _2058;
    wire _2059;
    wire [7:0] _2062;
    wire [31:0] _2085;
    wire [31:0] _55;
    wire [31:0] _2086;
    reg [31:0] _2095[0:255];
    wire [7:0] _56;
    reg [7:0] _2046;
    wire [7:0] _1774;
    wire [7:0] _57;
    reg [7:0] _1777;
    wire [7:0] _59;
    wire [7:0] _2043;
    wire _2041;
    wire _61;
    wire _1766;
    wire _2042;
    wire _62;
    reg _1769;
    wire _63;
    reg _1851;
    wire [7:0] _2047;
    wire [31:0] _2096;
    reg [31:0] _2102;
    wire [31:0] _64;
    wire _2103;
    wire _2104;
    wire [31:0] _2106;
    wire [2:0] _2479;
    wire _2480;
    wire _2481;
    wire [47:0] _2478;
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
    wire _2444;
    wire _2445;
    reg [47:0] _2446;
    wire [2:0] _2113;
    wire [2:0] _2114;
    wire [2:0] _67;
    reg [2:0] _2111;
    wire _2438;
    wire _2439;
    wire [2:0] _2405;
    wire [28:0] _2122;
    wire [28:0] _2121;
    wire [28:0] _2124;
    wire [28:0] _2125;
    wire [2:0] _2118;
    wire _2120;
    wire [28:0] _2126;
    wire [28:0] _68;
    reg [28:0] ts_hi_m1;
    wire [28:0] _2403;
    wire [2:0] _2144;
    wire _2140;
    wire _2141;
    wire _2138;
    wire _2142;
    wire [2:0] _2145;
    wire _2135;
    wire _2136;
    wire _2133;
    wire _2132;
    wire _2134;
    wire _2137;
    wire [2:0] _2147;
    wire _2128;
    wire [2:0] _2148;
    wire [2:0] _69;
    reg [2:0] _2131;
    wire _2394;
    wire [2:0] _2396;
    wire [2:0] _2165;
    wire _2161;
    wire _2162;
    wire _2159;
    wire _2163;
    wire [2:0] _2166;
    wire _2156;
    wire _2157;
    wire _2154;
    wire _2153;
    wire _2155;
    wire _2158;
    wire [2:0] _2168;
    wire _2149;
    wire [2:0] _2169;
    wire [2:0] _70;
    reg [2:0] _2152;
    wire _2391;
    wire [2:0] _2393;
    wire [2:0] _2397;
    wire [2:0] _2186;
    wire _2182;
    wire _2183;
    wire _2180;
    wire _2184;
    wire [2:0] _2187;
    wire _2177;
    wire _2178;
    wire _2175;
    wire _2174;
    wire _2176;
    wire _2179;
    wire [2:0] _2189;
    wire _2170;
    wire [2:0] _2190;
    wire [2:0] _71;
    reg [2:0] _2173;
    wire _2387;
    wire [2:0] _2389;
    wire [2:0] _2207;
    wire _2203;
    wire _2204;
    wire _2201;
    wire _2205;
    wire [2:0] _2208;
    wire _2198;
    wire _2199;
    wire _2196;
    wire _2195;
    wire _2197;
    wire _2200;
    wire [2:0] _2210;
    wire _2191;
    wire [2:0] _2211;
    wire [2:0] _72;
    reg [2:0] _2194;
    wire _2384;
    wire [2:0] _2386;
    wire [2:0] _2390;
    wire [2:0] _2398;
    wire [2:0] _2228;
    wire _2224;
    wire _2225;
    wire _2222;
    wire _2226;
    wire [2:0] _2229;
    wire _2219;
    wire _2220;
    wire _2217;
    wire _2216;
    wire _2218;
    wire _2221;
    wire [2:0] _2231;
    wire _2212;
    wire [2:0] _2232;
    wire [2:0] _73;
    reg [2:0] _2215;
    wire _2379;
    wire [2:0] _2381;
    wire [2:0] _2249;
    wire _2245;
    wire _2246;
    wire _2243;
    wire _2247;
    wire [2:0] _2250;
    wire _2240;
    wire _2241;
    wire _2238;
    wire _2237;
    wire _2239;
    wire _2242;
    wire [2:0] _2252;
    wire _2233;
    wire [2:0] _2253;
    wire [2:0] _74;
    reg [2:0] _2236;
    wire _2376;
    wire [2:0] _2378;
    wire [2:0] _2382;
    wire [2:0] _2270;
    wire _2266;
    wire _2267;
    wire _2264;
    wire _2268;
    wire [2:0] _2271;
    wire _2261;
    wire _2262;
    wire _2259;
    wire _2258;
    wire _2260;
    wire _2263;
    wire [2:0] _2273;
    wire _2254;
    wire [2:0] _2274;
    wire [2:0] _75;
    reg [2:0] _2257;
    wire _2372;
    wire [2:0] _2374;
    wire [2:0] _2291;
    wire _2287;
    wire _2288;
    wire _2285;
    wire _2289;
    wire [2:0] _2292;
    wire _2282;
    wire _2283;
    wire _2280;
    wire _2279;
    wire _2281;
    wire _2284;
    wire [2:0] _2294;
    wire _2275;
    wire [2:0] _2295;
    wire [2:0] _76;
    reg [2:0] _2278;
    wire _2369;
    wire [2:0] _2371;
    wire [2:0] _2375;
    wire [2:0] _2383;
    wire [2:0] _2399;
    wire _2364;
    wire _2363;
    wire _2365;
    wire _2361;
    wire _2360;
    wire _2362;
    wire _2366;
    wire _2357;
    wire _2356;
    wire _2358;
    wire _2354;
    wire _2353;
    wire _2355;
    wire _2359;
    wire _2367;
    wire [2:0] _2400;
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
    wire _2316;
    wire _2315;
    wire _2317;
    wire [2:0] _2319;
    wire _2311;
    wire _2310;
    wire _2312;
    wire [2:0] _2314;
    wire _2320;
    wire [2:0] _2321;
    wire _2304;
    wire _2303;
    wire _2305;
    wire [2:0] _2307;
    wire _2299;
    wire _2298;
    wire _2300;
    wire [2:0] _2302;
    wire _2308;
    wire [2:0] _2309;
    wire _2322;
    wire [2:0] _2323;
    wire _2350;
    wire [2:0] _2351;
    wire [2:0] _2352;
    wire [2:0] _2401;
    wire [2:0] _2296;
    wire _2402;
    wire [28:0] _2404;
    wire [31:0] _2406;
    wire [47:0] _2410;
    reg [47:0] _2413;
    wire [47:0] _77;
    reg [47:0] _2440;
    wire [2:0] _2433;
    wire [3:0] _1993;
    wire [3:0] _2422;
    wire [3:0] _2423;
    wire [3:0] _2421;
    wire [3:0] _2424;
    wire [3:0] _1751;
    wire _1752;
    wire _2107;
    reg _2416;
    wire _78;
    wire _2108;
    wire _2419;
    wire [3:0] _2425;
    reg [3:0] _2428;
    wire [3:0] _79;
    wire _1994;
    wire _2417;
    wire _81;
    wire _2418;
    wire [2:0] _2434;
    wire [2:0] _82;
    reg [2:0] _2431;
    reg [47:0] _2483;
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
    wire [4:0] _2516;
    wire _2517;
    wire _2518;
    reg [7:0] _2519;
    wire _2511;
    wire _2512;
    reg [7:0] _2513;
    wire [4:0] _2492;
    wire [4:0] _2493;
    wire [4:0] _85;
    reg [4:0] _2490;
    wire _2505;
    wire _2506;
    reg [7:0] _2507;
    wire [4:0] _2500;
    wire [4:0] _2501;
    wire [4:0] _86;
    reg [4:0] _2498;
    reg [7:0] _2694;
    wire [31:0] _2695;
    wire [31:0] _2696;
    wire [31:0] _90;
    reg [31:0] ts_reg;
    wire [1:0] _2698;
    wire [1:0] _2407;
    wire [1:0] _2409;
    reg [1:0] _2699;
    reg _2702;
    reg [1:0] _2705;
    reg _2708;
    wire _2709;
    wire _2710;
    wire _2711;
    wire [7:0] _2852;
    wire [7:0] _2853;
    wire [7:0] _2733;
    wire [7:0] _2731;
    wire [7:0] _2730;
    wire [7:0] _2729;
    wire [7:0] _2728;
    reg [7:0] _2732;
    wire [7:0] _2734;
    wire [7:0] _2735;
    wire [7:0] _2726;
    wire [7:0] _2727;
    wire [7:0] _2736;
    wire [7:0] _2770;
    wire [7:0] _2771;
    wire [7:0] _2773;
    wire [7:0] _2775;
    wire [7:0] _100;
    reg [7:0] f_poe;
    wire [7:0] _2854;
    wire [7:0] _103;
    wire [7:0] _4641;
    wire _2849;
    wire _2848;
    wire _2846;
    wire _2847;
    wire _2845;
    wire _2844;
    wire _2843;
    wire [2:0] _2842;
    reg _2850;
    wire _2840;
    wire _2839;
    wire _2837;
    wire _2838;
    wire _2836;
    wire _2835;
    wire _2834;
    wire [2:0] _2833;
    reg _2841;
    wire _2831;
    wire _2830;
    wire _2828;
    wire _2829;
    wire _2827;
    wire _2826;
    wire _2825;
    wire [2:0] _2824;
    reg _2832;
    wire _2822;
    wire _2821;
    wire _2819;
    wire _2820;
    wire _2818;
    wire _2817;
    wire _2816;
    wire [2:0] _2815;
    reg _2823;
    wire _2813;
    wire _2812;
    wire _2810;
    wire _2811;
    wire _2809;
    wire _2808;
    wire _2807;
    wire [2:0] _2806;
    reg _2814;
    wire _2804;
    wire _2803;
    wire _2801;
    wire _2802;
    wire _2800;
    wire _2799;
    wire _2798;
    wire [2:0] _2797;
    reg _2805;
    wire _2795;
    wire _2794;
    wire _2792;
    wire _2793;
    wire _2791;
    wire _2790;
    wire _2789;
    wire [2:0] _2788;
    reg _2796;
    wire _2786;
    wire _2785;
    wire _2783;
    wire _2784;
    wire _2782;
    wire _2781;
    wire [2:0] _4633;
    wire _4630;
    wire [1:0] _4631;
    wire [3:0] _4632;
    wire [6:0] _4634;
    wire [7:0] _4635;
    wire [7:0] _4636;
    wire _2767;
    wire _2766;
    wire _2765;
    wire _2763;
    wire _2764;
    wire _2761;
    wire _2762;
    wire _2758;
    wire _2759;
    wire _2760;
    wire _2755;
    wire _2756;
    wire _2757;
    wire _2752;
    wire _2751;
    wire _2753;
    wire _2750;
    wire _2754;
    wire [7:0] _2768;
    wire _2737;
    wire _2743;
    wire [7:0] _2769;
    wire [7:0] _4628;
    wire [7:0] _4624;
    wire [7:0] _4622;
    wire [7:0] _4621;
    wire [7:0] _4620;
    wire [7:0] _4619;
    reg [7:0] _4623;
    wire [7:0] _4625;
    wire [7:0] _4626;
    wire [7:0] _2724;
    wire [7:0] _2722;
    wire [7:0] _2721;
    wire [7:0] _2720;
    wire [7:0] _2719;
    reg [7:0] _2723;
    wire [7:0] _2725;
    wire [7:0] _4617;
    wire [7:0] _4618;
    wire [7:0] _4627;
    wire [7:0] _4629;
    wire [7:0] _4637;
    wire _2713;
    wire _2714;
    wire _2715;
    wire [7:0] _4638;
    wire [31:0] _105;
    wire [31:0] _4610;
    wire [31:0] _2969;
    wire [30:0] _2967;
    wire [31:0] _2968;
    wire [31:0] _2970;
    wire [30:0] _2964;
    wire [31:0] _2965;
    wire [30:0] _2957;
    wire [31:0] _2958;
    wire [31:0] _2960;
    wire [30:0] _2954;
    wire [31:0] _2955;
    wire [30:0] _2947;
    wire [31:0] _2948;
    wire [31:0] _2950;
    wire [30:0] _2944;
    wire [31:0] _2945;
    wire [30:0] _2937;
    wire [31:0] _2938;
    wire [31:0] _2940;
    wire [30:0] _2934;
    wire [31:0] _2935;
    wire [30:0] _2927;
    wire [31:0] _2928;
    wire [31:0] _2930;
    wire [30:0] _2924;
    wire [31:0] _2925;
    wire [30:0] _2917;
    wire [31:0] _2918;
    wire [31:0] _2920;
    wire [30:0] _2914;
    wire [31:0] _2915;
    wire [30:0] _2907;
    wire [31:0] _2908;
    wire [31:0] _2910;
    wire [30:0] _2904;
    wire [31:0] _2905;
    wire [30:0] _2897;
    wire [31:0] _2898;
    wire [31:0] _2900;
    wire [30:0] _2894;
    wire [31:0] _2895;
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
    wire [7:0] _2878;
    wire [7:0] _2877;
    wire [7:0] _2876;
    wire [7:0] _2875;
    wire [7:0] _2874;
    wire [7:0] _2873;
    wire [12:0] _2870;
    wire [12:0] _2871;
    wire [3:0] _2872;
    reg [7:0] _2889;
    wire [23:0] _2869;
    wire [31:0] _2890;
    wire _2867;
    wire _2868;
    wire [31:0] _2972;
    wire [31:0] _2862;
    wire [31:0] _2973;
    wire [31:0] _106;
    reg [31:0] _2860;
    wire [31:0] _2891;
    wire _2892;
    wire [31:0] _2901;
    wire _2902;
    wire [31:0] _2911;
    wire _2912;
    wire [31:0] _2921;
    wire _2922;
    wire [31:0] _2931;
    wire _2932;
    wire [31:0] _2941;
    wire _2942;
    wire [31:0] _2951;
    wire _2952;
    wire [31:0] _2961;
    wire _2962;
    wire [31:0] _2971;
    wire [31:0] _4611;
    wire f_sw_match;
    wire _4613;
    wire _4615;
    wire _4605;
    wire _4607;
    wire _4609;
    wire [12:0] _4598;
    wire f_sw_last;
    wire _4601;
    wire _108;
    wire _4595;
    wire _4596;
    wire _4597;
    wire _4603;
    wire _2856;
    wire [1:0] _4587;
    wire [1:0] _4583;
    wire [1:0] _1970;
    wire _4574;
    wire [1:0] _4576;
    wire _4573;
    wire [1:0] _4578;
    wire _4572;
    wire [1:0] _4580;
    wire [1:0] _4581;
    wire [7:0] _1701;
    wire _1703;
    wire _1694;
    wire [15:0] _1689;
    wire _1690;
    wire _1691;
    wire _1688;
    wire _1692;
    wire _1695;
    wire [3:0] _1685;
    wire _1687;
    wire _1696;
    wire _1683;
    wire _1679;
    wire _1680;
    wire _1677;
    wire _1681;
    wire _1684;
    wire _1675;
    reg [2:0] _1669;
    wire [15:0] _1670;
    wire _1671;
    wire _1665;
    wire _1672;
    wire _1663;
    wire _1673;
    wire _1676;
    wire [1:0] _1662;
    reg _1697;
    wire _1661;
    wire _1698;
    wire _1658;
    wire [3:0] _1656;
    reg _1657;
    wire _1659;
    wire [15:0] _1651;
    wire _1653;
    wire [16:0] _1646;
    wire [15:0] _1642;
    wire [16:0] _1643;
    wire [16:0] _1644;
    reg [16:0] _1647;
    wire _1648;
    wire _1649;
    wire [15:0] _1638;
    wire _1640;
    wire _1622;
    wire [2:0] _1624;
    wire _1619;
    wire [2:0] _1621;
    wire _1625;
    wire [2:0] _1626;
    wire _1614;
    wire [2:0] _1616;
    wire _1611;
    wire [2:0] _1613;
    wire _1617;
    wire [2:0] _1618;
    wire _1627;
    wire [2:0] _1628;
    wire _1604;
    wire [2:0] _1606;
    wire _1601;
    wire [2:0] _1603;
    wire _1607;
    wire [2:0] _1608;
    wire _1596;
    wire [2:0] _1598;
    wire [7:0] _1592;
    wire _1593;
    wire [2:0] _1595;
    wire _1599;
    wire [2:0] _1600;
    wire _1609;
    wire [2:0] _1610;
    wire _1629;
    wire [2:0] _1630;
    wire [13:0] _1591;
    wire [16:0] _1631;
    wire [111:0] _1588;
    wire [15:0] _1589;
    wire [16:0] _1590;
    wire [16:0] _1632;
    reg [16:0] _1635;
    wire [16:0] _1587;
    wire _1636;
    wire _1637;
    wire _1641;
    wire _1650;
    wire [1:0] _1583;
    reg [15:0] _1584;
    wire _1586;
    wire _1654;
    wire [7:0] _1577;
    wire _1579;
    wire _1580;
    wire _1576;
    wire _1581;
    wire [7:0] _1570;
    wire [7:0] _1568;
    wire [7:0] _1569;
    wire [7:0] _1571;
    wire _1573;
    wire _1574;
    wire _1582;
    wire _1655;
    wire _1660;
    wire _1699;
    wire _1700;
    wire _1704;
    wire f_fire3;
    wire [7:0] _1252;
    wire _1254;
    wire _1240;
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
    reg [2:0] _1215;
    wire [15:0] _1216;
    wire _1217;
    wire _1211;
    wire _1218;
    wire _1209;
    wire _1219;
    wire _1222;
    wire [1:0] _1208;
    reg _1243;
    wire _1207;
    wire _1244;
    wire _1199;
    wire [3:0] _1175;
    reg _1198;
    wire _1200;
    wire [15:0] _1170;
    wire _1172;
    wire [15:0] _1161;
    wire [16:0] _1162;
    wire [16:0] _1163;
    reg [16:0] _1166;
    wire _1167;
    wire _1168;
    wire [15:0] _1157;
    wire _1159;
    wire _1123;
    wire [2:0] _1143;
    wire _1102;
    wire [2:0] _1122;
    wire _1144;
    wire [2:0] _1145;
    wire _1079;
    wire [2:0] _1099;
    wire _1058;
    wire [2:0] _1078;
    wire _1100;
    wire [2:0] _1101;
    wire _1146;
    wire [2:0] _1147;
    wire _1033;
    wire [2:0] _1053;
    wire _1012;
    wire [2:0] _1032;
    wire _1054;
    wire [2:0] _1055;
    wire _989;
    wire [2:0] _1009;
    wire [7:0] _967;
    wire _968;
    wire [2:0] _988;
    wire _1010;
    wire [2:0] _1011;
    wire _1056;
    wire [2:0] _1057;
    wire _1148;
    wire [2:0] _1149;
    wire [16:0] _1150;
    wire [111:0] _963;
    wire [15:0] _964;
    wire [16:0] _965;
    wire [16:0] _1151;
    reg [16:0] _1154;
    wire [16:0] _945;
    wire _1155;
    wire _1156;
    wire _1160;
    wire _1169;
    wire [1:0] _932;
    reg [15:0] _942;
    wire _944;
    wire _1173;
    wire [7:0] _926;
    wire _928;
    wire _929;
    wire _917;
    wire _930;
    wire [7:0] _910;
    wire [7:0] _908;
    wire [7:0] _909;
    wire [7:0] _911;
    wire _913;
    wire [127:0] _891;
    wire [2:0] _4557;
    wire [2:0] _4553;
    wire _4548;
    wire [2:0] _4550;
    wire [7:0] _1961;
    wire _1963;
    wire _1964;
    wire _1959;
    wire _1960;
    wire f_unexp_now;
    wire _2977;
    wire _2978;
    wire _2980;
    wire _2981;
    wire _2976;
    wire _2974;
    wire _2982;
    wire _109;
    reg _1956;
    wire _1957;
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
    wire [7:0] _1562;
    wire _1564;
    wire _1555;
    wire _1551;
    wire _1552;
    wire _1549;
    wire _1553;
    wire _1556;
    wire [3:0] _1546;
    wire _1548;
    wire _1557;
    wire _1544;
    wire _1540;
    wire _1541;
    wire _1538;
    wire _1542;
    wire _1545;
    wire _1536;
    reg [2:0] _1530;
    wire [15:0] _1531;
    wire _1532;
    wire _1526;
    wire _1533;
    wire _1524;
    wire _1534;
    wire _1537;
    wire [1:0] _1523;
    reg _1558;
    wire _1522;
    wire _1559;
    wire _1519;
    wire [3:0] _1517;
    reg _1518;
    wire _1520;
    wire [15:0] _1512;
    wire _1514;
    wire [15:0] _1503;
    wire [16:0] _1504;
    wire [16:0] _1505;
    reg [16:0] _1508;
    wire _1509;
    wire _1510;
    wire [15:0] _1499;
    wire _1501;
    wire _1483;
    wire [2:0] _1485;
    wire _1480;
    wire [2:0] _1482;
    wire _1486;
    wire [2:0] _1487;
    wire _1475;
    wire [2:0] _1477;
    wire _1472;
    wire [2:0] _1474;
    wire _1478;
    wire [2:0] _1479;
    wire _1488;
    wire [2:0] _1489;
    wire _1465;
    wire [2:0] _1467;
    wire _1462;
    wire [2:0] _1464;
    wire _1468;
    wire [2:0] _1469;
    wire _1457;
    wire [2:0] _1459;
    wire [7:0] _1453;
    wire _1454;
    wire [2:0] _1456;
    wire _1460;
    wire [2:0] _1461;
    wire _1470;
    wire [2:0] _1471;
    wire _1490;
    wire [2:0] _1491;
    wire [16:0] _1492;
    wire [111:0] _1449;
    wire [15:0] _1450;
    wire [16:0] _1451;
    wire [16:0] _1493;
    reg [16:0] _1496;
    wire [16:0] _1448;
    wire _1497;
    wire _1498;
    wire _1502;
    wire _1511;
    wire [1:0] _1444;
    reg [15:0] _1445;
    wire _1447;
    wire _1515;
    wire [7:0] _1438;
    wire _1440;
    wire _1441;
    wire _1437;
    wire _1442;
    wire [7:0] _1431;
    wire [7:0] _1429;
    wire [7:0] _1430;
    wire [7:0] _1432;
    wire _1434;
    wire _1435;
    wire _1443;
    wire _1516;
    wire _1521;
    wire _1560;
    wire _1561;
    wire _1565;
    wire f_fire2;
    wire [1:0] _1710;
    wire _1287;
    wire [7:0] f_chgmask3;
    wire f_valid3;
    wire [7:0] _1277;
    wire [7:0] f_chgmask2;
    wire f_valid2;
    wire [7:0] _1271;
    wire [7:0] _1265;
    wire [7:0] f_chgmask0;
    wire [7:0] _1259;
    wire [7:0] f_watch;
    wire [7:0] _1260;
    wire [7:0] _1266;
    wire [7:0] _1272;
    wire [7:0] f_relevant;
    wire [7:0] _1279;
    wire _1281;
    wire _1282;
    wire f_amb_now;
    wire _1284;
    wire _1288;
    wire [7:0] _1250;
    wire [7:0] _2987;
    wire [7:0] _2988;
    wire _2984;
    wire [7:0] _2986;
    wire _2983;
    wire [7:0] _2989;
    wire [7:0] _2991;
    wire [7:0] _110;
    reg [7:0] _1249;
    wire [7:0] f_multi_eff;
    wire [7:0] _1423;
    wire _1425;
    wire _1416;
    wire _1412;
    wire _1413;
    wire _1410;
    wire _1414;
    wire _1417;
    wire [3:0] _1407;
    wire _1409;
    wire _1418;
    wire _1405;
    wire _1401;
    wire _1402;
    wire _1399;
    wire _1403;
    wire _1406;
    wire _1397;
    reg [2:0] _1391;
    wire [15:0] _1392;
    wire _1393;
    wire _1387;
    wire _1394;
    wire _1385;
    wire _1395;
    wire _1398;
    wire [1:0] _1384;
    reg _1419;
    wire [1:0] _112;
    wire [1:0] _2992;
    wire [1:0] _113;
    reg [1:0] _1204;
    wire _1206;
    wire _1383;
    wire _1420;
    wire _1380;
    wire _2996;
    wire _2994;
    wire _2997;
    wire _2999;
    wire _3001;
    wire _114;
    reg _660;
    wire [15:0] _3008;
    wire [15:0] _3009;
    wire _3011;
    wire _3002;
    wire _3012;
    wire _3014;
    wire _3015;
    wire _3016;
    wire _3017;
    wire _3019;
    wire _3021;
    wire _115;
    reg _657;
    wire [15:0] _117;
    wire [15:0] _119;
    wire [15:0] _3059;
    wire [15:0] _3060;
    wire [15:0] _3061;
    wire _3063;
    wire _3034;
    wire _3035;
    wire _3037;
    wire _3038;
    wire _3039;
    wire _3040;
    wire _3042;
    wire _120;
    reg g_crc_bad;
    wire _3036;
    wire _3053;
    wire [5:0] _3051;
    wire _3052;
    wire _3054;
    wire _3055;
    wire _3056;
    wire _3057;
    wire _3058;
    wire _3046;
    wire _3044;
    wire _3043;
    wire _3045;
    wire _3047;
    wire _121;
    reg g_resid_chk;
    wire _3064;
    wire _3066;
    wire _3068;
    wire _122;
    reg _654;
    wire _3072;
    wire _3070;
    wire _3073;
    wire _3075;
    wire _3077;
    wire _123;
    reg _672;
    wire [15:0] _3084;
    wire [15:0] _3085;
    wire _3087;
    wire _3078;
    wire _3088;
    wire _3090;
    wire _3091;
    wire _3092;
    wire _3093;
    wire _3095;
    wire _3097;
    wire _124;
    reg _669;
    wire [15:0] _126;
    wire [15:0] _128;
    wire [15:0] _3135;
    wire [15:0] _3136;
    wire [15:0] _3137;
    wire _3139;
    wire _3110;
    wire _3111;
    wire _3113;
    wire _3114;
    wire _3115;
    wire _3116;
    wire _3118;
    wire _129;
    reg g_crc_bad_0;
    wire _3112;
    wire _3129;
    wire _3128;
    wire _3130;
    wire _3131;
    wire _3132;
    wire _3133;
    wire _3134;
    wire _3122;
    wire _3120;
    wire _3119;
    wire _3121;
    wire _3123;
    wire _130;
    reg g_resid_chk_0;
    wire _3140;
    wire _3142;
    wire _3144;
    wire _131;
    reg _666;
    wire [7:0] _133;
    wire [6:0] _1196;
    wire [6:0] _1195;
    wire _1197;
    wire [15:0] _1192;
    wire _3149;
    wire _3148;
    wire _3150;
    wire _3147;
    wire _3151;
    wire _3146;
    wire _3152;
    wire [14:0] _3145;
    wire [15:0] _3153;
    wire [15:0] _134;
    reg [15:0] _1193;
    wire _1194;
    wire [5:0] _742;
    wire [5:0] _3170;
    wire [5:0] _3166;
    wire [5:0] _3164;
    wire [5:0] _3167;
    wire _2485;
    wire _2494;
    wire _136;
    wire _2495;
    wire _2486;
    wire _3160;
    wire _3156;
    wire _3154;
    wire _3155;
    wire _3157;
    wire _3161;
    wire f_rx_push;
    wire _2487;
    wire _3162;
    wire [5:0] _3168;
    reg [5:0] _3171;
    wire [5:0] _138;
    wire _743;
    wire _1188;
    wire [6:0] _4250;
    wire [7:0] _4251;
    wire _4248;
    wire _4247;
    wire _4246;
    wire _4245;
    wire _4244;
    wire _4243;
    wire _4242;
    wire _4241;
    wire [7:0] _4249;
    wire [5:0] _4233;
    wire [5:0] _4231;
    wire [5:0] _4234;
    wire _745;
    wire _3187;
    wire _3184;
    wire _140;
    wire _3185;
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
    wire _704;
    wire [5:0] _695;
    wire _696;
    wire _697;
    wire [9:0] _691;
    wire _693;
    wire _694;
    wire _698;
    wire _4221;
    wire _4222;
    wire [1:0] _4225;
    wire _4214;
    wire _4215;
    wire _4216;
    wire _4217;
    wire [1:0] _4219;
    wire [2:0] _4200;
    wire [2:0] _4197;
    wire _4193;
    wire _4191;
    wire _4192;
    wire _4194;
    wire [2:0] _4198;
    wire _4189;
    wire [2:0] _4201;
    wire _4202;
    wire [2:0] _4183;
    wire _4179;
    wire _4177;
    wire _4178;
    wire _4180;
    wire [2:0] _4184;
    wire _4175;
    wire [2:0] _4186;
    wire _4187;
    wire _4203;
    wire _4204;
    wire _4205;
    wire _4171;
    wire _4169;
    wire _4172;
    wire [15:0] _4164;
    wire _4165;
    wire _4162;
    wire _4166;
    wire _4160;
    wire _4161;
    wire _4167;
    wire _4173;
    wire _4206;
    wire [1:0] _4208;
    wire [1:0] _4210;
    wire [1:0] _4156;
    wire _4152;
    wire [1:0] _4154;
    wire [1:0] _4157;
    wire _3407;
    wire _3408;
    wire _141;
    reg _3174;
    wire _4078;
    wire _4076;
    wire _4077;
    reg _4079;
    wire [2:0] _143;
    wire [2:0] _4060;
    wire [2:0] _4061;
    wire [2:0] _4056;
    wire _4052;
    wire _4050;
    wire _4051;
    wire _4053;
    wire [2:0] _4057;
    wire _4048;
    wire [2:0] _4062;
    wire [2:0] _4063;
    wire [2:0] _4042;
    wire [2:0] _4043;
    wire [2:0] _4038;
    wire _3403;
    wire _3402;
    wire _3401;
    wire _3400;
    wire _3399;
    wire _3398;
    wire _3397;
    wire _3393;
    wire _3392;
    wire _3391;
    wire _3390;
    wire _3389;
    wire _3388;
    wire _3387;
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
    wire _3199;
    wire _3200;
    reg [7:0] _3201;
    wire [4:0] _3410;
    wire [4:0] _3411;
    wire [4:0] _144;
    reg [4:0] _3191;
    wire _3193;
    wire _3194;
    wire [7:0] _3478;
    wire [7:0] _3479;
    wire [7:0] _3429;
    wire [7:0] _3427;
    wire [7:0] _3430;
    wire [7:0] _145;
    reg [7:0] _3416;
    wire [7:0] _3425;
    wire [7:0] _3426;
    wire [7:0] _3471;
    wire [7:0] _3438;
    wire [7:0] _3436;
    wire [7:0] _3439;
    wire [7:0] _146;
    reg [7:0] _3435;
    wire [6:0] _3456;
    wire [7:0] _3457;
    wire [6:0] _3454;
    wire _3452;
    wire _3451;
    wire _3450;
    wire _3449;
    wire _3448;
    wire _3447;
    wire _3446;
    wire _3445;
    wire [2:0] _3443;
    wire [2:0] _3442;
    wire [2:0] _3441;
    wire [2:0] _3440;
    reg [2:0] _3444;
    reg _3453;
    wire [7:0] _3455;
    reg [7:0] _3458;
    wire [7:0] _3459;
    wire [7:0] _147;
    reg [7:0] _1187;
    wire _3437;
    wire _3463;
    wire _3431;
    wire _3432;
    wire _3461;
    wire [1:0] _1718;
    wire [1:0] _1717;
    wire [1:0] _1716;
    wire [1:0] _1715;
    reg [1:0] _1719;
    wire [1:0] _1721;
    wire _1723;
    wire _1724;
    reg f_eng_push;
    wire _1733;
    wire _1730;
    wire _1731;
    wire _1729;
    wire _1732;
    wire _1734;
    wire _3464;
    wire _148;
    reg _876;
    wire [7:0] _3470;
    wire _3428;
    wire _3468;
    wire _839;
    wire [2:0] _833;
    wire _828;
    wire g_tx_bit_0;
    wire _829;
    wire _830;
    wire _831;
    wire [2:0] _834;
    wire _836;
    wire _837;
    wire _808;
    wire _838;
    wire _840;
    wire _804;
    wire _805;
    wire _841;
    wire _3412;
    wire _3413;
    wire _3466;
    wire _3469;
    wire _149;
    reg _774;
    wire _844;
    wire _843;
    wire _845;
    wire [7:0] _3472;
    wire [7:0] _3480;
    wire [7:0] _150;
    wire [7:0] _151;
    wire [7:0] _153;
    wire [7:0] _3181;
    reg [7:0] _3195;
    wire [4:0] _3869;
    wire _3866;
    wire _1821;
    wire _809;
    wire _3856;
    wire _3857;
    wire [1:0] _3860;
    wire _3849;
    wire _3850;
    wire _3851;
    wire _3852;
    wire [1:0] _3854;
    wire [2:0] _3835;
    wire [2:0] _3832;
    wire _3828;
    wire _3826;
    wire _3827;
    wire _3829;
    wire [2:0] _3833;
    wire _3824;
    wire [2:0] _3836;
    wire _3837;
    wire [2:0] _3818;
    wire _3814;
    wire _3812;
    wire _3813;
    wire _3815;
    wire [2:0] _3819;
    wire _3810;
    wire [2:0] _3821;
    wire _3822;
    wire _3838;
    wire _3839;
    wire _3840;
    wire _3806;
    wire _3804;
    wire _3807;
    wire [15:0] _3799;
    wire _3800;
    wire _3797;
    wire _3801;
    wire _3795;
    wire _3796;
    wire _3802;
    wire _3808;
    wire _3841;
    wire [1:0] _3843;
    wire [1:0] _3845;
    wire [1:0] _3791;
    wire _3787;
    wire [1:0] _3789;
    wire [1:0] _3792;
    wire _3508;
    wire _3509;
    wire _154;
    reg _3483;
    wire _3717;
    wire _3715;
    wire _3716;
    reg _3718;
    wire [2:0] _156;
    wire [2:0] _3699;
    wire [2:0] _3700;
    wire [2:0] _3695;
    wire _3691;
    wire _3689;
    wire _3690;
    wire _3692;
    wire [2:0] _3696;
    wire _3687;
    wire [2:0] _3701;
    wire [2:0] _3702;
    wire [2:0] _3681;
    wire [2:0] _3682;
    wire [2:0] _3677;
    wire _3504;
    wire _3503;
    wire _3502;
    wire _3501;
    wire _3500;
    wire _3499;
    wire _3498;
    wire _3494;
    wire _3493;
    wire _3492;
    wire _3491;
    wire _3490;
    wire _3489;
    wire _3488;
    wire [7:0] _3485;
    wire [6:0] _3422;
    wire [7:0] _3423;
    wire [6:0] _3420;
    wire [7:0] _3421;
    wire [7:0] _3424;
    wire [7:0] _3514;
    wire [7:0] _3515;
    wire [7:0] _3516;
    wire [7:0] _3517;
    wire [7:0] _3510;
    wire [7:0] _3511;
    wire [7:0] _3512;
    wire [7:0] _3513;
    wire [7:0] _3518;
    wire [7:0] _157;
    reg [7:0] g_byte;
    wire _1818;
    wire _1815;
    wire _1816;
    wire _1819;
    wire [7:0] _3486;
    wire _3487;
    wire [7:0] _3495;
    wire _159;
    wire [7:0] _3496;
    wire _3497;
    wire [2:0] _3526;
    wire [5:0] _795;
    wire _796;
    wire _797;
    wire [9:0] _791;
    wire _793;
    wire _794;
    wire _798;
    wire _799;
    wire [2:0] _3527;
    wire [2:0] _3528;
    wire [2:0] _3529;
    wire [2:0] _3530;
    wire [2:0] _3520;
    wire [2:0] _3521;
    wire [2:0] _3522;
    wire [2:0] _3523;
    wire [2:0] _3524;
    wire [2:0] _3531;
    wire [2:0] _3533;
    wire [2:0] _160;
    reg [2:0] g_bitpos;
    reg _3505;
    wire _162;
    wire [31:0] _164;
    wire [30:0] _3586;
    wire [31:0] _3588;
    wire _3579;
    wire _3580;
    wire [31:0] _3582;
    wire [30:0] _3576;
    wire [31:0] _3578;
    wire [31:0] _3583;
    wire [5:0] _3572;
    wire _3573;
    wire _3574;
    wire [9:0] _3567;
    wire _3569;
    wire _3570;
    wire _3566;
    wire _3571;
    wire _3575;
    wire [31:0] _3584;
    wire [31:0] _3585;
    wire [5:0] _166;
    wire [5:0] _3543;
    wire [5:0] _3544;
    wire [5:0] _3545;
    wire [5:0] _3546;
    wire [5:0] _3537;
    wire [5:0] _3538;
    wire [5:0] _3539;
    wire [5:0] _3540;
    wire [5:0] _3541;
    wire [5:0] _3547;
    wire [5:0] _3548;
    wire [5:0] _3550;
    wire [5:0] _167;
    reg [5:0] g_left;
    wire _824;
    wire _825;
    wire _3026;
    wire _3025;
    wire _3027;
    wire _3028;
    wire [31:0] _3589;
    wire [31:0] _3590;
    wire [31:0] _3591;
    wire [31:0] _169;
    wire _3557;
    wire _3558;
    wire [31:0] _3560;
    wire [30:0] _3554;
    wire [31:0] _3556;
    wire [31:0] _3561;
    wire [30:0] _3551;
    wire [31:0] _3553;
    wire [31:0] _3562;
    wire [31:0] _3563;
    wire [31:0] _3564;
    wire [31:0] _3565;
    wire [31:0] _3592;
    wire [31:0] _3593;
    wire [31:0] _3595;
    wire [31:0] _170;
    reg [31:0] g_crc;
    wire _3032;
    wire _3033;
    wire [7:0] _3611;
    wire [7:0] _3612;
    wire [7:0] _171;
    reg [7:0] g_lim;
    wire [15:0] _787;
    wire [15:0] _173;
    wire [14:0] _3006;
    wire [15:0] _3007;
    wire [15:0] _3613;
    wire [15:0] _3614;
    wire [15:0] _3615;
    wire [15:0] _3617;
    wire [15:0] _174;
    reg [15:0] g_sr;
    wire [3:0] _3603;
    wire [3:0] _176;
    wire _3604;
    wire [3:0] _3605;
    wire [7:0] _3607;
    wire [5:0] _178;
    wire [7:0] _3601;
    wire [7:0] _3608;
    wire [15:0] _3609;
    wire _3610;
    wire _3638;
    wire [5:0] _180;
    wire [5:0] _3624;
    wire _3625;
    wire [9:0] _3620;
    wire _3622;
    wire _182;
    wire _3618;
    wire _184;
    wire _3619;
    wire _3623;
    wire _3626;
    wire _3628;
    wire _3629;
    wire _3630;
    wire _3631;
    wire _3632;
    wire _3634;
    wire _3636;
    wire _185;
    reg g_len_cap;
    wire _3639;
    wire _3641;
    wire _186;
    reg g_len_known;
    wire [15:0] _788;
    wire [15:0] _3661;
    wire _776;
    wire _790;
    wire [15:0] _3662;
    wire _775;
    wire [15:0] _3663;
    wire _3644;
    wire _3642;
    wire _3643;
    wire _3645;
    wire _3647;
    wire _187;
    reg g_last;
    wire _638;
    wire _635;
    wire _639;
    wire _3649;
    wire _3650;
    wire _3651;
    wire _3653;
    wire _188;
    reg g_prev;
    wire _632;
    wire _629;
    wire _633;
    wire _640;
    wire _641;
    wire _642;
    wire [15:0] _3664;
    wire [15:0] _3655;
    wire [15:0] _3656;
    wire [15:0] _3657;
    wire [15:0] _3658;
    wire [15:0] _3659;
    wire [15:0] _3665;
    wire [15:0] _3667;
    wire [15:0] _189;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _3506;
    wire _3507;
    wire _3673;
    wire _3671;
    wire _3672;
    wire _3674;
    wire [2:0] _3678;
    wire _3669;
    wire [2:0] _3683;
    wire [2:0] _3684;
    wire [2:0] _3685;
    wire [2:0] _3703;
    wire [2:0] _3705;
    wire [2:0] _190;
    reg [2:0] g_run;
    wire _626;
    wire [1:0] _192;
    wire _621;
    wire _622;
    wire _627;
    wire _819;
    wire _826;
    wire _3719;
    wire _3720;
    wire _814;
    wire _812;
    wire _815;
    wire _816;
    wire _817;
    wire _3712;
    wire _3709;
    wire _3706;
    wire _3707;
    wire _3710;
    wire _3711;
    wire _3713;
    wire _3721;
    wire _3723;
    wire _3725;
    wire _3727;
    wire _3729;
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
    wire [1:0] _3794;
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
    wire _3775;
    wire _3776;
    wire [15:0] _3777;
    wire [15:0] _3779;
    wire [15:0] _3781;
    wire _3759;
    wire [14:0] _566;
    wire [15:0] _567;
    reg [15:0] _570;
    wire [16:0] _3755;
    wire _3756;
    wire [16:0] _3749;
    reg [16:0] _3752;
    wire [16:0] _3744;
    wire [15:0] _201;
    wire [16:0] _3743;
    wire [16:0] _3745;
    reg [16:0] _3748;
    wire [7:0] _203;
    wire [8:0] _3763;
    wire [7:0] _3765;
    wire [7:0] _3766;
    wire [7:0] _3767;
    wire [7:0] _3769;
    wire [7:0] _204;
    reg [7:0] _3737;
    wire [8:0] _3762;
    wire [8:0] _3764;
    wire _3770;
    wire _3771;
    wire _3772;
    wire _3774;
    wire _205;
    reg _3742;
    wire [16:0] _3753;
    wire [16:0] _3739;
    wire _3754;
    wire _3757;
    wire _3760;
    wire _3738;
    wire _3761;
    wire [15:0] _3783;
    wire _3733;
    wire _3731;
    wire _651;
    wire _3730;
    wire _3732;
    wire _3734;
    wire [15:0] _3784;
    wire [15:0] _3786;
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
    wire [1:0] _3846;
    wire _807;
    wire [1:0] _3848;
    wire _3535;
    wire [1:0] _3855;
    wire _499;
    wire [1:0] _3861;
    wire _496;
    wire _497;
    wire [1:0] _3863;
    wire [1:0] _215;
    reg [1:0] g_mode;
    wire _504;
    wire _810;
    wire _818;
    wire _1820;
    wire _1822;
    wire _1813;
    wire _1812;
    wire _1814;
    wire _1823;
    wire _1804;
    wire _1802;
    wire _1805;
    wire _3864;
    wire _3865;
    wire _216;
    wire _3867;
    wire [4:0] _3870;
    wire [4:0] _217;
    reg [4:0] _3180;
    reg [7:0] _3382;
    wire [7:0] _3384;
    wire [6:0] _3475;
    wire [7:0] _3476;
    wire [6:0] _3473;
    wire [7:0] _3474;
    wire [7:0] _3477;
    wire [7:0] _3875;
    wire [7:0] _3876;
    wire [7:0] _3877;
    wire [7:0] _3878;
    wire [7:0] _3871;
    wire [7:0] _3872;
    wire [7:0] _3873;
    wire [7:0] _3874;
    wire [7:0] _3879;
    wire [7:0] _218;
    reg [7:0] g_byte_0;
    wire _1810;
    wire _1807;
    wire _1808;
    wire _1811;
    wire [7:0] _3385;
    wire _3386;
    wire [7:0] _3394;
    wire _220;
    wire [7:0] _3395;
    wire _3396;
    wire [2:0] _3887;
    wire [2:0] _3888;
    wire [2:0] _3889;
    wire [2:0] _3890;
    wire [2:0] _3891;
    wire [2:0] _3881;
    wire [2:0] _3882;
    wire [2:0] _3883;
    wire [2:0] _3884;
    wire [2:0] _3885;
    wire [2:0] _3892;
    wire [2:0] _3894;
    wire [2:0] _221;
    reg [2:0] g_bitpos_0;
    reg _3404;
    wire _223;
    wire [31:0] _225;
    wire [30:0] _3947;
    wire [31:0] _3949;
    wire _3940;
    wire _3941;
    wire [31:0] _3943;
    wire [30:0] _3937;
    wire [31:0] _3939;
    wire [31:0] _3944;
    wire [5:0] _3933;
    wire _3934;
    wire _3935;
    wire [9:0] _3928;
    wire _3930;
    wire _3931;
    wire _3927;
    wire _3932;
    wire _3936;
    wire [31:0] _3945;
    wire [31:0] _3946;
    wire [5:0] _227;
    wire [5:0] _3904;
    wire [5:0] _3905;
    wire [5:0] _3906;
    wire [5:0] _3907;
    wire [5:0] _3898;
    wire [5:0] _3899;
    wire [5:0] _3900;
    wire [5:0] _3901;
    wire [5:0] _3902;
    wire [5:0] _3908;
    wire [5:0] _3909;
    wire [5:0] _3911;
    wire [5:0] _228;
    reg [5:0] g_left_0;
    wire _724;
    wire _725;
    wire _3102;
    wire _3101;
    wire _3103;
    wire _3104;
    wire [31:0] _3950;
    wire [31:0] _3951;
    wire [31:0] _3952;
    wire [31:0] _230;
    wire _3918;
    wire _3919;
    wire [31:0] _3921;
    wire [30:0] _3915;
    wire [31:0] _3917;
    wire [31:0] _3922;
    wire [30:0] _3912;
    wire [31:0] _3914;
    wire [31:0] _3923;
    wire [31:0] _3924;
    wire [31:0] _3925;
    wire [31:0] _3926;
    wire [31:0] _3953;
    wire [31:0] _3954;
    wire [31:0] _3956;
    wire [31:0] _231;
    reg [31:0] g_crc_0;
    wire _3108;
    wire _3109;
    wire [7:0] _3972;
    wire [7:0] _3973;
    wire [7:0] _232;
    reg [7:0] g_lim_0;
    wire [15:0] _687;
    wire [15:0] _234;
    wire [14:0] _3082;
    wire [15:0] _3083;
    wire [15:0] _3974;
    wire [15:0] _3975;
    wire [15:0] _3976;
    wire [15:0] _3978;
    wire [15:0] _235;
    reg [15:0] g_sr_0;
    wire [3:0] _3964;
    wire [3:0] _237;
    wire _3965;
    wire [3:0] _3966;
    wire [7:0] _3968;
    wire [5:0] _239;
    wire [7:0] _3962;
    wire [7:0] _3969;
    wire [15:0] _3970;
    wire _3971;
    wire _3999;
    wire [5:0] _241;
    wire [5:0] _3985;
    wire _3986;
    wire [9:0] _3981;
    wire _3983;
    wire _243;
    wire _3979;
    wire _245;
    wire _3980;
    wire _3984;
    wire _3987;
    wire _3989;
    wire _3990;
    wire _3991;
    wire _3992;
    wire _3993;
    wire _3995;
    wire _3997;
    wire _246;
    reg g_len_cap_0;
    wire _4000;
    wire _4002;
    wire _247;
    reg g_len_known_0;
    wire [15:0] _688;
    wire [15:0] _4022;
    wire [15:0] _4023;
    wire _675;
    wire [15:0] _4024;
    wire _4005;
    wire _4003;
    wire _4004;
    wire _4006;
    wire _4008;
    wire _248;
    reg g_last_0;
    wire _483;
    wire _479;
    wire _484;
    wire _4010;
    wire _4011;
    wire _4012;
    wire _4014;
    wire _249;
    reg g_prev_0;
    wire _476;
    wire _473;
    wire _477;
    wire _485;
    wire _486;
    wire _487;
    wire [15:0] _4025;
    wire [15:0] _4016;
    wire [15:0] _4017;
    wire [15:0] _4018;
    wire [15:0] _4019;
    wire [15:0] _4020;
    wire [15:0] _4026;
    wire [15:0] _4028;
    wire [15:0] _250;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _3405;
    wire _3406;
    wire _4034;
    wire _4032;
    wire _4033;
    wire _4035;
    wire [2:0] _4039;
    wire _4030;
    wire [2:0] _4044;
    wire [2:0] _4045;
    wire [2:0] _4046;
    wire [2:0] _4064;
    wire [2:0] _4066;
    wire [2:0] _251;
    reg [2:0] g_run_0;
    wire _470;
    wire [1:0] _253;
    wire _465;
    wire _466;
    wire _471;
    wire _719;
    wire _726;
    wire _4080;
    wire _709;
    wire _710;
    wire _718;
    wire _4081;
    wire _714;
    wire _712;
    wire _715;
    wire _716;
    wire _717;
    wire _4073;
    wire _4070;
    wire _4067;
    wire _4068;
    wire _4071;
    wire _4072;
    wire _4074;
    wire _4082;
    wire _4084;
    wire _4086;
    wire _4088;
    wire _4090;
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
    wire _4136;
    wire _4137;
    wire [15:0] _4138;
    wire [15:0] _4140;
    wire [15:0] _4142;
    wire _4120;
    wire [14:0] _410;
    wire [15:0] _411;
    reg [15:0] _414;
    wire [16:0] _4116;
    wire _4117;
    wire [16:0] _4110;
    reg [16:0] _4113;
    wire [15:0] _260;
    wire [16:0] _4104;
    wire [16:0] _4106;
    reg [16:0] _4109;
    wire [7:0] _262;
    wire [8:0] _4124;
    wire [7:0] _4126;
    wire [7:0] _4127;
    wire [7:0] _4128;
    wire [7:0] _4130;
    wire [7:0] _263;
    reg [7:0] _4098;
    wire [8:0] _4123;
    wire [8:0] _4125;
    wire _4131;
    wire _4132;
    wire _4133;
    wire _4135;
    wire _264;
    reg _4103;
    wire [16:0] _4114;
    wire [16:0] _4100;
    wire _4115;
    wire _4118;
    wire _4121;
    wire _4099;
    wire _4122;
    wire [15:0] _4144;
    wire _4094;
    wire _4092;
    wire _663;
    wire _4091;
    wire _4093;
    wire _4095;
    wire [15:0] _4145;
    wire [15:0] _4147;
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
    wire [1:0] _4159;
    wire [1:0] _4211;
    wire _707;
    wire [1:0] _4213;
    wire _3896;
    wire [1:0] _4220;
    wire _339;
    wire [1:0] _4226;
    wire [2:0] _2748;
    wire [2:0] _2747;
    wire [2:0] _2746;
    wire [2:0] _2745;
    reg [2:0] _2749;
    wire _2741;
    wire _2740;
    wire _2739;
    wire _2738;
    reg _2742;
    wire _4148;
    wire _4149;
    wire [2:0] _4151;
    wire [2:0] _276;
    wire _336;
    wire _337;
    wire [1:0] _4228;
    wire [1:0] _277;
    reg [1:0] g_mode_0;
    wire _345;
    wire _346;
    wire _441;
    wire _676;
    wire _690;
    wire _699;
    wire _705;
    wire _741;
    wire _3158;
    wire _279;
    wire _3159;
    wire _280;
    wire _3186;
    wire _3188;
    wire _4229;
    wire [5:0] _4235;
    reg [5:0] _4238;
    wire [5:0] _281;
    wire _1190;
    wire [7:0] _4240;
    wire [1:0] _1799;
    wire [1:0] _1797;
    wire [1:0] _1796;
    wire [1:0] _1795;
    wire [1:0] _1794;
    reg [1:0] _1798;
    wire [1:0] _1800;
    reg [7:0] _4252;
    wire [7:0] _4253;
    wire [7:0] _282;
    reg [7:0] _1183;
    wire _1184;
    wire [7:0] _4264;
    wire [7:0] _4263;
    wire [7:0] _4262;
    wire [1:0] _4259;
    wire [1:0] _4257;
    wire [1:0] _4256;
    wire [1:0] _4255;
    wire [1:0] _4254;
    reg [1:0] _4258;
    wire [1:0] _4260;
    reg [7:0] _4265;
    wire [7:0] _4266;
    wire [7:0] _283;
    reg [7:0] _1178;
    wire _1180;
    wire [3:0] _1378;
    reg _1379;
    wire _1381;
    wire [15:0] _1373;
    wire _1375;
    wire [15:0] _1364;
    wire [16:0] _1365;
    wire [16:0] _1366;
    reg [16:0] _1369;
    wire _1370;
    wire _1371;
    wire [15:0] _1360;
    wire _1362;
    wire [2:0] _1138;
    wire [2:0] _4281;
    wire _4277;
    wire _4278;
    wire _4275;
    wire _4279;
    wire [2:0] _4282;
    wire _4272;
    wire _4273;
    wire _4271;
    wire _4274;
    wire [2:0] _4284;
    wire _4268;
    wire [2:0] _4270;
    wire _4267;
    wire [2:0] _4285;
    wire [2:0] _284;
    reg [2:0] _1134;
    wire _1136;
    wire [2:0] _1139;
    wire _1129;
    wire _1130;
    wire _1128;
    wire _1131;
    wire [2:0] _1141;
    wire _1125;
    wire _1126;
    wire [2:0] _1142;
    wire _1344;
    wire [2:0] _1346;
    wire [2:0] _1117;
    wire [2:0] _4300;
    wire _4296;
    wire _4297;
    wire _4294;
    wire _4298;
    wire [2:0] _4301;
    wire _4291;
    wire _4292;
    wire _4290;
    wire _4293;
    wire [2:0] _4303;
    wire _4287;
    wire [2:0] _4289;
    wire _4286;
    wire [2:0] _4304;
    wire [2:0] _285;
    reg [2:0] _1113;
    wire _1115;
    wire [2:0] _1118;
    wire _1108;
    wire _1109;
    wire _1107;
    wire _1110;
    wire [2:0] _1120;
    wire _1104;
    wire _1105;
    wire [2:0] _1121;
    wire _1341;
    wire [2:0] _1343;
    wire _1347;
    wire [2:0] _1348;
    wire [2:0] _1094;
    wire [2:0] _4319;
    wire _4315;
    wire _4316;
    wire _4313;
    wire _4317;
    wire [2:0] _4320;
    wire _4310;
    wire _4311;
    wire _4309;
    wire _4312;
    wire [2:0] _4322;
    wire _4306;
    wire [2:0] _4308;
    wire _4305;
    wire [2:0] _4323;
    wire [2:0] _286;
    reg [2:0] _1090;
    wire _1092;
    wire [2:0] _1095;
    wire _1085;
    wire _1086;
    wire _1084;
    wire _1087;
    wire [2:0] _1097;
    wire _1081;
    wire _1082;
    wire [2:0] _1098;
    wire _1336;
    wire [2:0] _1338;
    wire [2:0] _1073;
    wire [2:0] _4338;
    wire _4334;
    wire _4335;
    wire _4332;
    wire _4336;
    wire [2:0] _4339;
    wire _4329;
    wire _4330;
    wire _4328;
    wire _4331;
    wire [2:0] _4341;
    wire _4325;
    wire [2:0] _4327;
    wire _4324;
    wire [2:0] _4342;
    wire [2:0] _287;
    reg [2:0] _1069;
    wire _1071;
    wire [2:0] _1074;
    wire _1064;
    wire _1065;
    wire _1063;
    wire _1066;
    wire [2:0] _1076;
    wire _1060;
    wire _1061;
    wire [2:0] _1077;
    wire _1333;
    wire [2:0] _1335;
    wire _1339;
    wire [2:0] _1340;
    wire _1349;
    wire [2:0] _1350;
    wire [2:0] _1048;
    wire [2:0] _4357;
    wire _4353;
    wire _4354;
    wire _4351;
    wire _4355;
    wire [2:0] _4358;
    wire _4348;
    wire _4349;
    wire _4347;
    wire _4350;
    wire [2:0] _4360;
    wire _4344;
    wire [2:0] _4346;
    wire _4343;
    wire [2:0] _4361;
    wire [2:0] _288;
    reg [2:0] _1044;
    wire _1046;
    wire [2:0] _1049;
    wire _1039;
    wire _1040;
    wire _1038;
    wire _1041;
    wire [2:0] _1051;
    wire _1035;
    wire _1036;
    wire [2:0] _1052;
    wire _1326;
    wire [2:0] _1328;
    wire [2:0] _1027;
    wire [2:0] _4376;
    wire _4372;
    wire _4373;
    wire _4370;
    wire _4374;
    wire [2:0] _4377;
    wire _4367;
    wire _4368;
    wire _4366;
    wire _4369;
    wire [2:0] _4379;
    wire _4363;
    wire [2:0] _4365;
    wire _4362;
    wire [2:0] _4380;
    wire [2:0] _289;
    reg [2:0] _1023;
    wire _1025;
    wire [2:0] _1028;
    wire _1018;
    wire _1019;
    wire _1017;
    wire _1020;
    wire [2:0] _1030;
    wire _1014;
    wire _1015;
    wire [2:0] _1031;
    wire _1323;
    wire [2:0] _1325;
    wire _1329;
    wire [2:0] _1330;
    wire [2:0] _1004;
    wire [2:0] _4395;
    wire _4391;
    wire _4392;
    wire _4389;
    wire _4393;
    wire [2:0] _4396;
    wire _4386;
    wire _4387;
    wire _4385;
    wire _4388;
    wire [2:0] _4398;
    wire _4382;
    wire [2:0] _4384;
    wire _4381;
    wire [2:0] _4399;
    wire [2:0] _290;
    reg [2:0] _1000;
    wire _1002;
    wire [2:0] _1005;
    wire _995;
    wire _996;
    wire _994;
    wire _997;
    wire [2:0] _1007;
    wire _991;
    wire _992;
    wire [2:0] _1008;
    wire _1318;
    wire [2:0] _1320;
    wire [2:0] _983;
    wire [2:0] _4414;
    wire _4410;
    wire _4411;
    wire _4408;
    wire _4412;
    wire [2:0] _4415;
    wire _4405;
    wire _4406;
    wire _4404;
    wire _4407;
    wire [2:0] _4417;
    wire _4401;
    wire [2:0] _4403;
    wire _4400;
    wire [2:0] _4418;
    wire [2:0] _291;
    reg [2:0] _979;
    wire _981;
    wire [2:0] _984;
    wire _974;
    wire _975;
    wire _973;
    wire _976;
    wire [2:0] _986;
    wire _970;
    wire _971;
    wire [2:0] _987;
    wire [7:0] _1314;
    wire _1315;
    wire [2:0] _1317;
    wire _1321;
    wire [2:0] _1322;
    wire _1331;
    wire [2:0] _1332;
    wire _1351;
    wire [2:0] _1352;
    wire [16:0] _1353;
    wire _4421;
    wire [127:0] _4422;
    wire _4419;
    wire [127:0] _4423;
    wire [127:0] _292;
    reg [127:0] _901;
    wire _959;
    wire _960;
    wire [127:0] _961;
    wire _4426;
    wire [127:0] _4427;
    wire _4424;
    wire [127:0] _4428;
    wire [127:0] _293;
    reg [127:0] _898;
    wire _955;
    wire _956;
    wire [127:0] _957;
    wire _4431;
    wire [127:0] _4432;
    wire _4429;
    wire [127:0] _4433;
    wire [127:0] _294;
    reg [127:0] _895;
    wire _951;
    wire _952;
    wire [127:0] _953;
    wire _4474;
    wire _4468;
    wire _296;
    wire _4467;
    wire f_store_we;
    wire [127:0] _298;
    reg [127:0] _4470[0:255];
    wire [1:0] _4464;
    wire [5:0] _300;
    wire [111:0] _1273;
    wire [5:0] _4446;
    wire [111:0] _1267;
    wire [5:0] _4445;
    wire [5:0] _4444;
    wire [5:0] _4443;
    reg [5:0] _4447;
    wire _4448;
    wire _4449;
    wire [5:0] _4450;
    wire [5:0] _302;
    wire [5:0] _4437;
    wire [5:0] _303;
    reg [5:0] _4436;
    wire [1:0] f_policy;
    wire _4440;
    wire [5:0] _4441;
    wire [5:0] _4442;
    wire [5:0] _4451;
    wire _4438;
    wire [5:0] _4452;
    wire [5:0] _4453;
    wire [5:0] _304;
    reg [5:0] _1773;
    wire [7:0] _4465;
    wire [12:0] _4457;
    wire [12:0] _4455;
    wire [12:0] _4458;
    wire [12:0] _305;
    reg [12:0] f_sw_cnt;
    wire [7:0] _4462;
    wire [7:0] _307;
    wire [7:0] _4463;
    wire _4460;
    wire _4461;
    wire [7:0] _4466;
    wire [127:0] _4471;
    reg [127:0] _4475;
    wire [127:0] _308;
    wire _947;
    wire _948;
    wire [127:0] _949;
    wire [511:0] _962;
    wire [111:0] _1310;
    wire [15:0] _1311;
    wire [16:0] _1312;
    wire [16:0] _1354;
    reg [16:0] _1357;
    wire gnd;
    wire [16:0] _1309;
    wire _1358;
    wire _1359;
    wire _1363;
    wire _1372;
    wire [15:0] _4503;
    wire _4499;
    wire _4500;
    wire _4501;
    wire [15:0] _4504;
    wire _4483;
    wire _4484;
    wire [15:0] _4506;
    wire [15:0] _4508;
    wire [15:0] _309;
    reg [15:0] _941;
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
    wire [8:0] _310;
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
    wire [15:0] _311;
    reg [15:0] _938;
    wire [1:0] _1305;
    reg [15:0] _1306;
    wire _1308;
    wire _1376;
    reg [7:0] _923;
    wire [7:0] f_chg_now;
    wire _4527;
    wire [7:0] _4529;
    wire _4526;
    wire [7:0] _4530;
    wire [7:0] _4532;
    wire [7:0] _312;
    reg [7:0] _920;
    wire [7:0] f_changed_all;
    wire [7:0] _1299;
    wire _1301;
    wire _1302;
    wire [7:0] f_chgmask1;
    wire _1298;
    wire _1303;
    wire [7:0] _1292;
    wire [7:0] _1290;
    wire vdd;
    wire _314;
    wire _316;
    wire [7:0] _318;
    reg [7:0] _349;
    reg [7:0] _907;
    wire [7:0] _1291;
    wire [7:0] _1293;
    wire _1295;
    wire [111:0] _1261;
    wire f_valid1;
    wire _1296;
    wire _1304;
    wire _1377;
    wire _1382;
    wire _1421;
    wire _1422;
    wire _1426;
    wire f_fire1;
    wire [1:0] _1712;
    wire [1:0] f_winner;
    reg [2:0] _4480;
    wire [2:0] _4482;
    wire _4533;
    wire _886;
    wire f_in_fetch;
    wire _887;
    wire _1707;
    wire _4534;
    wire [15:0] _4543;
    wire [15:0] _4545;
    wire [15:0] _319;
    reg [15:0] _935;
    wire [1:0] _1950;
    reg [15:0] _1951;
    wire [15:0] _1949;
    wire _1952;
    wire [63:0] _1256;
    wire _1947;
    wire _1945;
    wire _1946;
    wire _1948;
    wire _1953;
    wire _1958;
    wire _1966;
    wire f_viol_now;
    wire [2:0] _4551;
    wire [2:0] _4554;
    wire _4547;
    wire [2:0] _4555;
    wire _4546;
    wire [2:0] _4558;
    wire [2:0] _4560;
    wire [2:0] _320;
    reg [2:0] _884;
    wire _4563;
    wire [127:0] _4564;
    wire _4561;
    wire [127:0] _4565;
    wire [127:0] _321;
    reg [127:0] _892;
    wire [511:0] _902;
    wire [111:0] _903;
    wire f_valid0;
    wire _914;
    wire _931;
    wire _1174;
    wire _1201;
    wire _1245;
    wire f_in_eval;
    wire _1246;
    wire _1255;
    wire f_fire0;
    wire _1428;
    wire _1567;
    wire _1706;
    wire [1:0] _4584;
    wire _4569;
    wire [1:0] _4571;
    wire _4567;
    wire [1:0] _4585;
    wire _4566;
    wire [1:0] _4588;
    wire _323;
    wire [1:0] _4590;
    wire [1:0] _4592;
    wire [1:0] _324;
    reg [1:0] _879;
    wire _1842;
    wire _326;
    wire _2855;
    wire _2857;
    wire _4594;
    wire _4604;
    wire _327;
    reg f_sweeping;
    wire _4616;
    wire _328;
    reg f_image_valid;
    wire _330;
    wire _1902;
    wire [7:0] _4640;
    wire [7:0] _331;
    reg [7:0] f_pout;
    wire _2780;
    wire [23:0] _333;
    wire [2:0] _2776;
    reg _2787;
    wire [7:0] _2851;
    wire [7:0] _4642;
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
    assign _761 = 8'b00000000;
    assign _767 = 8'b00000001;
    assign _768 = _762 + _767;
    assign _763 = 8'b11111111;
    assign _764 = _762 == _763;
    assign _765 = ~ _764;
    assign _757 = ~ _705;
    assign _754 = _734 == _458;
    assign _755 = ~ _754;
    assign _751 = _345 | _663;
    assign _748 = ~ _707;
    assign _749 = _337 & _748;
    assign _750 = _749 & _275;
    assign _752 = _750 & _751;
    assign _756 = _752 & _755;
    assign _758 = _756 & _757;
    assign _747 = _741 & _746;
    assign _759 = _747 | _758;
    assign _766 = _759 & _765;
    assign _769 = _766 ? _768 : _762;
    assign _771 = _9 ? _761 : _769;
    assign _4 = _771;
    always @(posedge _316) begin
        if (_314)
            _762 <= _761;
        else
            _762 <= _4;
    end
    assign _870 = _864 + _767;
    assign _866 = _864 == _763;
    assign _867 = ~ _866;
    assign _859 = ~ _805;
    assign _856 = _834 == _458;
    assign _857 = ~ _856;
    assign _853 = _504 | _651;
    assign _850 = ~ _807;
    assign _851 = _497 & _850;
    assign _852 = _851 & _214;
    assign _854 = _852 & _853;
    assign _858 = _854 & _857;
    assign _860 = _858 & _859;
    assign _746 = _279 ? _745 : _743;
    assign _848 = _845 & _746;
    assign _849 = _847 | _848;
    assign _861 = _849 | _860;
    assign _868 = _861 & _867;
    assign _871 = _868 ? _870 : _864;
    assign _873 = _9 ? _761 : _871;
    assign _5 = _873;
    always @(posedge _316) begin
        if (_314)
            _864 <= _761;
        else
            _864 <= _5;
    end
    assign _1747 = _1741 + _767;
    assign _1743 = _1741 == _763;
    assign _1744 = ~ _1743;
    assign _1737 = _1734 & _743;
    assign _1738 = _1736 | _1737;
    assign _1745 = _1738 & _1744;
    assign _1748 = _1745 ? _1747 : _1741;
    assign _1750 = _9 ? _761 : _1748;
    assign _6 = _1750;
    always @(posedge _316) begin
        if (_314)
            _1741 <= _761;
        else
            _1741 <= _6;
    end
    assign _1762 = _1756 + _767;
    assign _1758 = _1756 == _763;
    assign _1759 = ~ _1758;
    assign _1760 = _1753 & _1759;
    assign _1763 = _1760 ? _1762 : _1756;
    assign _1765 = _9 ? _761 : _1763;
    assign _7 = _1765;
    always @(posedge _316) begin
        if (_314)
            _1756 <= _761;
        else
            _1756 <= _7;
    end
    assign _1789 = _1783 + _767;
    assign _1785 = _1783 == _763;
    assign _1786 = ~ _1785;
    assign _1787 = _1780 & _1786;
    assign _1790 = _1787 ? _1789 : _1783;
    assign _9 = host_drop_clear;
    assign _1792 = _9 ? _761 : _1790;
    assign _10 = _1792;
    always @(posedge _316) begin
        if (_314)
            _1783 <= _761;
        else
            _1783 <= _10;
    end
    assign _1793 = { _1783,
                     _1756,
                     _1741,
                     _864,
                     _762 };
    assign _1826 = 1'b0;
    assign _1828 = 1'b1;
    assign _1806 = _1707 & _1805;
    assign _1824 = _1806 & _1823;
    assign _1829 = _1824 ? _1828 : _1827;
    assign _1831 = _24 ? _1826 : _1829;
    assign _12 = _1831;
    always @(posedge _316) begin
        if (_314)
            _1827 <= _1826;
        else
            _1827 <= _12;
    end
    assign _1840 = { _1838,
                     _1839 };
    assign _1895 = _1891 ? _1883 : _1894;
    assign _1897 = _24 ? _458 : _1895;
    assign _17 = _1897;
    always @(posedge _316) begin
        if (_314)
            _1894 <= _458;
        else
            _1894 <= _17;
    end
    assign _1890 = ~ _1889;
    assign _1880 = _1844 ? _488 : _460;
    assign _1876 = 3'b011;
    assign _1877 = _1860 ? _1876 : _461;
    assign _1881 = _1855 ? _1880 : _1877;
    assign _1873 = 3'b101;
    assign _1872 = 3'b110;
    assign _1874 = _1867 ? _1873 : _1872;
    assign _1882 = _1864 ? _1881 : _1874;
    assign _1868 = _140 & _279;
    assign _1865 = _296 | _47;
    assign _1866 = _1865 | _22;
    assign _1867 = f_sweeping & _1866;
    assign _1869 = _1867 | _1868;
    assign _1861 = ~ f_image_valid;
    assign _1862 = _330 & _1861;
    assign _1838 = _526 | _504;
    assign _1858 = _20[1:1];
    assign _1859 = _1858 & _1838;
    assign _1839 = _370 | _345;
    assign _20 = host_lane_we;
    assign _1856 = _20[0:0];
    assign _1857 = _1856 & _1839;
    assign _1860 = _1857 | _1859;
    assign _1863 = _1860 | _1862;
    assign _1852 = _1769 | _1851;
    assign _1848 = _47 & _1842;
    assign _1853 = _1848 & _1852;
    assign _1846 = ~ _1842;
    assign _22 = host_cov_re;
    assign _1845 = _47 | _22;
    assign _1847 = _1845 & _1846;
    assign _1854 = _1847 | _1853;
    assign _1843 = ~ _1842;
    assign _1844 = _296 & _1843;
    assign _1855 = _1844 | _1854;
    assign _1864 = _1855 | _1863;
    assign _1870 = _1864 | _1869;
    assign _1883 = _1870 ? _1882 : _458;
    assign _1885 = _1883 == _458;
    assign _1886 = ~ _1885;
    assign _1891 = _1886 & _1890;
    assign _1899 = _1891 ? _1828 : _1889;
    assign _24 = host_err_clear;
    assign _1901 = _24 ? _1826 : _1899;
    assign _25 = _1901;
    always @(posedge _316) begin
        if (_314)
            _1889 <= _1826;
        else
            _1889 <= _25;
    end
    assign _1778 = _1774 == _1777;
    assign _1779 = ~ _1778;
    assign _1770 = _1766 & _1769;
    assign _1780 = _1770 & _1779;
    assign _1907 = _1780 ? _1828 : _1905;
    assign _1909 = _1902 ? _1826 : _1907;
    assign _27 = _1909;
    always @(posedge _316) begin
        if (_314)
            _1905 <= _1826;
        else
            _1905 <= _27;
    end
    assign _1753 = _78 & _1752;
    assign _1914 = _1753 ? _1828 : _1912;
    assign _1916 = _1902 ? _1826 : _1914;
    assign _29 = _1916;
    always @(posedge _316) begin
        if (_314)
            _1912 <= _1826;
        else
            _1912 <= _29;
    end
    assign _1920 = _280 & _745;
    assign _1735 = ~ _1734;
    assign _1728 = _876 & f_eng_push;
    assign _1736 = _1728 & _1735;
    assign _846 = ~ _845;
    assign _842 = _774 & _841;
    assign _847 = _842 & _846;
    assign _1917 = _847 | _1736;
    assign _31 = _1917;
    assign _1918 = f_rx_push & _743;
    assign _1919 = _1918 | _31;
    assign _1921 = _1919 | _1920;
    assign _1926 = _1921 ? _1828 : _1924;
    assign _1928 = _1902 ? _1826 : _1926;
    assign _32 = _1928;
    always @(posedge _316) begin
        if (_314)
            _1924 <= _1826;
        else
            _1924 <= _32;
    end
    assign _1932 = _1256[61:61];
    assign _1933 = _887 & _1932;
    assign _1938 = _1933 ? _1828 : _1936;
    assign _36 = host_irq_ack;
    assign _1940 = _36 ? _1826 : _1938;
    assign _1942 = _1902 ? _1826 : _1940;
    assign _37 = _1942;
    always @(posedge _316) begin
        if (_314)
            _1936 <= _1826;
        else
            _1936 <= _37;
    end
    assign _1971 = f_policy == _1970;
    assign _1973 = _1971 ? _1828 : _1931;
    assign _1969 = f_policy == _2698;
    assign _1975 = _1969 ? _1828 : _1973;
    assign _1976 = f_viol_now ? _1975 : _1931;
    assign _1977 = _1706 ? _1931 : _1976;
    assign _1944 = _879 == _2055;
    assign _1978 = _1944 ? _1977 : _1931;
    assign _1980 = _1902 ? _1826 : _1978;
    assign _38 = _1980;
    always @(posedge _316) begin
        if (_314)
            _1931 <= _1826;
        else
            _1931 <= _38;
    end
    assign _1995 = ~ _1994;
    assign _40 = host_tx_wm;
    assign _1988 = { gnd,
                     _40 };
    assign _1989 = _1988 < _281;
    assign _1990 = ~ _1989;
    assign _42 = host_tx_wm_en;
    assign _1991 = _42 & _1990;
    assign _1983 = 5'b00001;
    assign _1981 = 5'b00000;
    assign _44 = host_rx_wm;
    assign _1982 = _44 == _1981;
    assign _1984 = _1982 ? _1983 : _44;
    assign _1985 = { gnd,
                     _1984 };
    assign _1986 = _138 < _1985;
    assign _1987 = ~ _1986;
    assign _1992 = _1987 | _1991;
    assign _1996 = _1992 | _1995;
    assign _1997 = _1996 | _1931;
    assign _1998 = _1997 | _1936;
    assign _2100 = ~ f_host_cov_we;
    assign _2099 = ~ _1851;
    assign _2101 = _2099 & _2100;
    assign _2098 = 32'b00000000000000000000000000000000;
    assign _2092 = ~ f_sweeping;
    assign _2090 = ~ _1769;
    assign _2088 = ~ _1851;
    assign _47 = host_cov_we;
    assign _2087 = _47 & _1842;
    assign _2089 = _2087 & _2088;
    assign _2091 = _2089 & _2090;
    assign f_host_cov_we = _2091 & _2092;
    assign _2094 = _1851 | f_host_cov_we;
    assign _2081 = _64[11:0];
    assign _2078 = _2071 < _2068;
    assign _2079 = _2053 & _2078;
    assign _2080 = _2079 ? _2068 : _2071;
    assign _2082 = _2080 < _2081;
    assign _2083 = _2082 ? _2081 : _2080;
    assign _2084 = _2064 ? _2080 : _2083;
    assign _2070 = 12'b000000000000;
    assign _2031 = 12'b111111111111;
    assign _2028 = _2026[11:0];
    assign _2025 = 13'b0000000000000;
    assign _2022 = 10'b0000000000;
    assign _2023 = { _2022,
                     _2019 };
    assign _2024 = _2015 - _2023;
    always @* begin
        case (f_winner)
        0:
            _1999 <= _1215;
        1:
            _1999 <= _1391;
        2:
            _1999 <= _1530;
        default:
            _1999 <= _1669;
        endcase
    end
    assign _48 = _1999;
    always @(posedge _316) begin
        if (_314)
            _2019 <= _458;
        else
            _2019 <= _48;
    end
    assign _2020 = { _2022,
                     _2019 };
    assign _2005 = 13'b1111111111111;
    assign _2004 = _2002[12:0];
    assign _2000 = 16'b0001111111111111;
    assign _2003 = _2000 < _2002;
    assign _2006 = _2003 ? _2005 : _2004;
    assign _49 = _2006;
    always @(posedge _316) begin
        if (_314)
            _2015 <= _2025;
        else
            _2015 <= _49;
    end
    assign _2021 = _2015 < _2020;
    assign _2026 = _2021 ? _2025 : _2024;
    assign _2012 = 13'b0111111111111;
    assign _2027 = _2012 < _2026;
    assign _2030 = _2027 ? _2031 : _2028;
    assign _2007 = 16'b1111111111111111;
    assign _2008 = _2002 == _2007;
    assign _50 = _2008;
    always @(posedge _316) begin
        if (_314)
            _2011 <= _1826;
        else
            _2011 <= _50;
    end
    assign _2032 = _2011 ? _2031 : _2030;
    assign _51 = _2032;
    always @(posedge _316) begin
        if (_314)
            _2071 <= _2070;
        else
            _2071 <= _51;
    end
    assign _2035 = _2002[11:0];
    always @* begin
        case (f_winner)
        0:
            _2001 <= _932;
        1:
            _2001 <= _1305;
        2:
            _2001 <= _1444;
        default:
            _2001 <= _1583;
        endcase
    end
    always @* begin
        case (_2001)
        0:
            _2002 <= _935;
        1:
            _2002 <= _938;
        2:
            _2002 <= _941;
        default:
            _2002 <= _941;
        endcase
    end
    assign _2033 = 16'b0000111111111111;
    assign _2034 = _2033 < _2002;
    assign _2037 = _2034 ? _2031 : _2035;
    assign _52 = _2037;
    always @(posedge _316) begin
        if (_314)
            _2068 <= _2070;
        else
            _2068 <= _52;
    end
    assign _2072 = _2068 < _2071;
    assign _2073 = _2053 & _2072;
    assign _2074 = _2073 ? _2068 : _2071;
    assign _2065 = _64[23:12];
    assign _2075 = _2065 < _2074;
    assign _2076 = _2075 ? _2065 : _2074;
    assign _2064 = _2048 == _761;
    assign _2077 = _2064 ? _2074 : _2076;
    assign _2060 = _2058[7:0];
    assign _2055 = 2'b10;
    assign _2054 = 2'b01;
    assign _2039 = _1774 == _1777;
    assign _2038 = _1766 & _1769;
    assign _2040 = _2038 & _2039;
    assign _53 = _2040;
    always @(posedge _316) begin
        if (_314)
            _2053 <= _1826;
        else
            _2053 <= _53;
    end
    assign _2056 = _2053 ? _2055 : _2054;
    assign _2050 = 7'b0000000;
    assign _2057 = { _2050,
                     _2056 };
    assign _2048 = _64[31:24];
    assign _2049 = { gnd,
                     _2048 };
    assign _2058 = _2049 + _2057;
    assign _2059 = _2058[8:8];
    assign _2062 = _2059 ? _763 : _2060;
    assign _2085 = { _2062,
                     _2077,
                     _2084 };
    assign _55 = host_cov_wdata;
    assign _2086 = _1851 ? _2085 : _55;
    always @(posedge _316) begin
        if (_2094)
            _2095[_2047] <= _2086;
    end
    assign _56 = _1777;
    always @(posedge _316) begin
        if (_314)
            _2046 <= _761;
        else
            _2046 <= _56;
    end
    assign _1774 = { _1773,
                     f_winner };
    assign _57 = _1774;
    always @(posedge _316) begin
        if (_314)
            _1777 <= _761;
        else
            _1777 <= _57;
    end
    assign _59 = host_cov_addr;
    assign _2043 = _1769 ? _1777 : _59;
    assign _2041 = ~ _1769;
    assign _61 = host_cover_en;
    assign _1766 = _1706 & _61;
    assign _2042 = _1766 & _2041;
    assign _62 = _2042;
    always @(posedge _316) begin
        if (_314)
            _1769 <= _1826;
        else
            _1769 <= _62;
    end
    assign _63 = _1769;
    always @(posedge _316) begin
        if (_314)
            _1851 <= _1826;
        else
            _1851 <= _63;
    end
    assign _2047 = _1851 ? _2046 : _2043;
    assign _2096 = _2095[_2047];
    always @(posedge _316) begin
        if (_2101)
            _2102 <= _2096;
    end
    assign _64 = _2102;
    assign _2103 = ~ f_sweeping;
    assign _2104 = _1842 & _2103;
    assign _2106 = _2104 ? _64 : _2098;
    assign _2479 = 3'b111;
    assign _2480 = _2111 == _2479;
    assign _2481 = _2108 & _2480;
    assign _2478 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _316) begin
        if (_314)
            _2482 <= _2478;
        else
            if (_2481)
                _2482 <= _77;
    end
    assign _2474 = _2111 == _1872;
    assign _2475 = _2108 & _2474;
    always @(posedge _316) begin
        if (_314)
            _2476 <= _2478;
        else
            if (_2475)
                _2476 <= _77;
    end
    assign _2468 = _2111 == _1873;
    assign _2469 = _2108 & _2468;
    always @(posedge _316) begin
        if (_314)
            _2470 <= _2478;
        else
            if (_2469)
                _2470 <= _77;
    end
    assign _2462 = _2111 == _461;
    assign _2463 = _2108 & _2462;
    always @(posedge _316) begin
        if (_314)
            _2464 <= _2478;
        else
            if (_2463)
                _2464 <= _77;
    end
    assign _2456 = _2111 == _1876;
    assign _2457 = _2108 & _2456;
    always @(posedge _316) begin
        if (_314)
            _2458 <= _2478;
        else
            if (_2457)
                _2458 <= _77;
    end
    assign _2450 = _2111 == _460;
    assign _2451 = _2108 & _2450;
    always @(posedge _316) begin
        if (_314)
            _2452 <= _2478;
        else
            if (_2451)
                _2452 <= _77;
    end
    assign _2444 = _2111 == _488;
    assign _2445 = _2108 & _2444;
    always @(posedge _316) begin
        if (_314)
            _2446 <= _2478;
        else
            if (_2445)
                _2446 <= _77;
    end
    assign _2113 = _2111 + _488;
    assign _2114 = _2108 ? _2113 : _2111;
    assign _67 = _2114;
    always @(posedge _316) begin
        if (_314)
            _2111 <= _458;
        else
            _2111 <= _67;
    end
    assign _2438 = _2111 == _458;
    assign _2439 = _2108 & _2438;
    assign _2405 = _2296 - _2401;
    assign _2122 = 29'b11111111111111111111111111111;
    assign _2121 = 29'b00000000000000000000000000000;
    assign _2124 = 29'b00000000000000000000000000001;
    assign _2125 = ts_hi_m1 + _2124;
    assign _2118 = ts_reg[2:0];
    assign _2120 = _2118 == _2479;
    assign _2126 = _2120 ? _2125 : ts_hi_m1;
    assign _68 = _2126;
    always @(posedge _316) begin
        if (_314)
            ts_hi_m1 <= _2122;
        else
            ts_hi_m1 <= _68;
    end
    assign _2403 = ts_reg[31:3];
    assign _2144 = _2131 + _488;
    assign _2140 = _2131 == _2479;
    assign _2141 = ~ _2140;
    assign _2138 = _1249[0:0];
    assign _2142 = _2138 & _2141;
    assign _2145 = _2142 ? _2144 : _2131;
    assign _2135 = _1249[0:0];
    assign _2136 = ~ _2135;
    assign _2133 = _920[0:0];
    assign _2132 = f_chg_now[0:0];
    assign _2134 = _2132 & _2133;
    assign _2137 = _2134 & _2136;
    assign _2147 = _2137 ? _488 : _2145;
    assign _2128 = _879 == _2054;
    assign _2148 = _2128 ? _2147 : _2131;
    assign _69 = _2148;
    always @(posedge _316) begin
        if (_314)
            _2131 <= _458;
        else
            _2131 <= _69;
    end
    assign _2394 = _1249[0:0];
    assign _2396 = _2394 ? _2131 : _458;
    assign _2165 = _2152 + _488;
    assign _2161 = _2152 == _2479;
    assign _2162 = ~ _2161;
    assign _2159 = _1249[1:1];
    assign _2163 = _2159 & _2162;
    assign _2166 = _2163 ? _2165 : _2152;
    assign _2156 = _1249[1:1];
    assign _2157 = ~ _2156;
    assign _2154 = _920[1:1];
    assign _2153 = f_chg_now[1:1];
    assign _2155 = _2153 & _2154;
    assign _2158 = _2155 & _2157;
    assign _2168 = _2158 ? _488 : _2166;
    assign _2149 = _879 == _2054;
    assign _2169 = _2149 ? _2168 : _2152;
    assign _70 = _2169;
    always @(posedge _316) begin
        if (_314)
            _2152 <= _458;
        else
            _2152 <= _70;
    end
    assign _2391 = _1249[1:1];
    assign _2393 = _2391 ? _2152 : _458;
    assign _2397 = _2353 ? _2396 : _2393;
    assign _2186 = _2173 + _488;
    assign _2182 = _2173 == _2479;
    assign _2183 = ~ _2182;
    assign _2180 = _1249[2:2];
    assign _2184 = _2180 & _2183;
    assign _2187 = _2184 ? _2186 : _2173;
    assign _2177 = _1249[2:2];
    assign _2178 = ~ _2177;
    assign _2175 = _920[2:2];
    assign _2174 = f_chg_now[2:2];
    assign _2176 = _2174 & _2175;
    assign _2179 = _2176 & _2178;
    assign _2189 = _2179 ? _488 : _2187;
    assign _2170 = _879 == _2054;
    assign _2190 = _2170 ? _2189 : _2173;
    assign _71 = _2190;
    always @(posedge _316) begin
        if (_314)
            _2173 <= _458;
        else
            _2173 <= _71;
    end
    assign _2387 = _1249[2:2];
    assign _2389 = _2387 ? _2173 : _458;
    assign _2207 = _2194 + _488;
    assign _2203 = _2194 == _2479;
    assign _2204 = ~ _2203;
    assign _2201 = _1249[3:3];
    assign _2205 = _2201 & _2204;
    assign _2208 = _2205 ? _2207 : _2194;
    assign _2198 = _1249[3:3];
    assign _2199 = ~ _2198;
    assign _2196 = _920[3:3];
    assign _2195 = f_chg_now[3:3];
    assign _2197 = _2195 & _2196;
    assign _2200 = _2197 & _2199;
    assign _2210 = _2200 ? _488 : _2208;
    assign _2191 = _879 == _2054;
    assign _2211 = _2191 ? _2210 : _2194;
    assign _72 = _2211;
    always @(posedge _316) begin
        if (_314)
            _2194 <= _458;
        else
            _2194 <= _72;
    end
    assign _2384 = _1249[3:3];
    assign _2386 = _2384 ? _2194 : _458;
    assign _2390 = _2356 ? _2389 : _2386;
    assign _2398 = _2355 ? _2397 : _2390;
    assign _2228 = _2215 + _488;
    assign _2224 = _2215 == _2479;
    assign _2225 = ~ _2224;
    assign _2222 = _1249[4:4];
    assign _2226 = _2222 & _2225;
    assign _2229 = _2226 ? _2228 : _2215;
    assign _2219 = _1249[4:4];
    assign _2220 = ~ _2219;
    assign _2217 = _920[4:4];
    assign _2216 = f_chg_now[4:4];
    assign _2218 = _2216 & _2217;
    assign _2221 = _2218 & _2220;
    assign _2231 = _2221 ? _488 : _2229;
    assign _2212 = _879 == _2054;
    assign _2232 = _2212 ? _2231 : _2215;
    assign _73 = _2232;
    always @(posedge _316) begin
        if (_314)
            _2215 <= _458;
        else
            _2215 <= _73;
    end
    assign _2379 = _1249[4:4];
    assign _2381 = _2379 ? _2215 : _458;
    assign _2249 = _2236 + _488;
    assign _2245 = _2236 == _2479;
    assign _2246 = ~ _2245;
    assign _2243 = _1249[5:5];
    assign _2247 = _2243 & _2246;
    assign _2250 = _2247 ? _2249 : _2236;
    assign _2240 = _1249[5:5];
    assign _2241 = ~ _2240;
    assign _2238 = _920[5:5];
    assign _2237 = f_chg_now[5:5];
    assign _2239 = _2237 & _2238;
    assign _2242 = _2239 & _2241;
    assign _2252 = _2242 ? _488 : _2250;
    assign _2233 = _879 == _2054;
    assign _2253 = _2233 ? _2252 : _2236;
    assign _74 = _2253;
    always @(posedge _316) begin
        if (_314)
            _2236 <= _458;
        else
            _2236 <= _74;
    end
    assign _2376 = _1249[5:5];
    assign _2378 = _2376 ? _2236 : _458;
    assign _2382 = _2360 ? _2381 : _2378;
    assign _2270 = _2257 + _488;
    assign _2266 = _2257 == _2479;
    assign _2267 = ~ _2266;
    assign _2264 = _1249[6:6];
    assign _2268 = _2264 & _2267;
    assign _2271 = _2268 ? _2270 : _2257;
    assign _2261 = _1249[6:6];
    assign _2262 = ~ _2261;
    assign _2259 = _920[6:6];
    assign _2258 = f_chg_now[6:6];
    assign _2260 = _2258 & _2259;
    assign _2263 = _2260 & _2262;
    assign _2273 = _2263 ? _488 : _2271;
    assign _2254 = _879 == _2054;
    assign _2274 = _2254 ? _2273 : _2257;
    assign _75 = _2274;
    always @(posedge _316) begin
        if (_314)
            _2257 <= _458;
        else
            _2257 <= _75;
    end
    assign _2372 = _1249[6:6];
    assign _2374 = _2372 ? _2257 : _458;
    assign _2291 = _2278 + _488;
    assign _2287 = _2278 == _2479;
    assign _2288 = ~ _2287;
    assign _2285 = _1249[7:7];
    assign _2289 = _2285 & _2288;
    assign _2292 = _2289 ? _2291 : _2278;
    assign _2282 = _1249[7:7];
    assign _2283 = ~ _2282;
    assign _2280 = _920[7:7];
    assign _2279 = f_chg_now[7:7];
    assign _2281 = _2279 & _2280;
    assign _2284 = _2281 & _2283;
    assign _2294 = _2284 ? _488 : _2292;
    assign _2275 = _879 == _2054;
    assign _2295 = _2275 ? _2294 : _2278;
    assign _76 = _2295;
    always @(posedge _316) begin
        if (_314)
            _2278 <= _458;
        else
            _2278 <= _76;
    end
    assign _2369 = _1249[7:7];
    assign _2371 = _2369 ? _2278 : _458;
    assign _2375 = _2363 ? _2374 : _2371;
    assign _2383 = _2362 ? _2382 : _2375;
    assign _2399 = _2359 ? _2398 : _2383;
    assign _2364 = _1279[7:7];
    assign _2363 = _1279[6:6];
    assign _2365 = _2363 | _2364;
    assign _2361 = _1279[5:5];
    assign _2360 = _1279[4:4];
    assign _2362 = _2360 | _2361;
    assign _2366 = _2362 | _2365;
    assign _2357 = _1279[3:3];
    assign _2356 = _1279[2:2];
    assign _2358 = _2356 | _2357;
    assign _2354 = _1279[1:1];
    assign _2353 = _1279[0:0];
    assign _2355 = _2353 | _2354;
    assign _2359 = _2355 | _2358;
    assign _2367 = _2359 | _2366;
    assign _2400 = _2367 ? _2399 : _458;
    assign _2342 = f_watch[0:0];
    assign _2341 = _920[0:0];
    assign _2343 = _2341 & _2342;
    assign _2345 = _2343 ? _1134 : _458;
    assign _2337 = f_watch[1:1];
    assign _2336 = _920[1:1];
    assign _2338 = _2336 & _2337;
    assign _2340 = _2338 ? _1113 : _458;
    assign _2346 = _2340 < _2345;
    assign _2347 = _2346 ? _2345 : _2340;
    assign _2330 = f_watch[2:2];
    assign _2329 = _920[2:2];
    assign _2331 = _2329 & _2330;
    assign _2333 = _2331 ? _1090 : _458;
    assign _2325 = f_watch[3:3];
    assign _2324 = _920[3:3];
    assign _2326 = _2324 & _2325;
    assign _2328 = _2326 ? _1069 : _458;
    assign _2334 = _2328 < _2333;
    assign _2335 = _2334 ? _2333 : _2328;
    assign _2348 = _2335 < _2347;
    assign _2349 = _2348 ? _2347 : _2335;
    assign _2316 = f_watch[4:4];
    assign _2315 = _920[4:4];
    assign _2317 = _2315 & _2316;
    assign _2319 = _2317 ? _1044 : _458;
    assign _2311 = f_watch[5:5];
    assign _2310 = _920[5:5];
    assign _2312 = _2310 & _2311;
    assign _2314 = _2312 ? _1023 : _458;
    assign _2320 = _2314 < _2319;
    assign _2321 = _2320 ? _2319 : _2314;
    assign _2304 = f_watch[6:6];
    assign _2303 = _920[6:6];
    assign _2305 = _2303 & _2304;
    assign _2307 = _2305 ? _1000 : _458;
    assign _2299 = f_watch[7:7];
    assign _2298 = _920[7:7];
    assign _2300 = _2298 & _2299;
    assign _2302 = _2300 ? _979 : _458;
    assign _2308 = _2302 < _2307;
    assign _2309 = _2308 ? _2307 : _2302;
    assign _2322 = _2309 < _2321;
    assign _2323 = _2322 ? _2321 : _2309;
    assign _2350 = _2323 < _2349;
    assign _2351 = _2350 ? _2349 : _2323;
    assign _2352 = f_unexp_now ? _2351 : _458;
    assign _2401 = f_amb_now ? _2400 : _2352;
    assign _2296 = ts_reg[2:0];
    assign _2402 = _2296 < _2401;
    assign _2404 = _2402 ? ts_hi_m1 : _2403;
    assign _2406 = { _2404,
                     _2405 };
    assign _2410 = { _2406,
                     _1773,
                     _2409,
                     _907 };
    always @(posedge _316) begin
        if (_314)
            _2413 <= _2478;
        else
            _2413 <= _2410;
    end
    assign _77 = _2413;
    always @(posedge _316) begin
        if (_314)
            _2440 <= _2478;
        else
            if (_2439)
                _2440 <= _77;
    end
    assign _2433 = _2431 + _488;
    assign _1993 = 4'b0000;
    assign _2422 = 4'b0001;
    assign _2423 = _79 + _2422;
    assign _2421 = _79 - _2422;
    assign _2424 = _2108 ? _2423 : _2421;
    assign _1751 = 4'b1000;
    assign _1752 = _79 == _1751;
    assign _2107 = ~ _1752;
    always @(posedge _316) begin
        if (_314)
            _2416 <= _1826;
        else
            _2416 <= f_viol_now;
    end
    assign _78 = _2416;
    assign _2108 = _78 & _2107;
    assign _2419 = _2108 ^ _2418;
    assign _2425 = _2419 ? _2424 : _79;
    always @(posedge _316) begin
        if (_314)
            _2428 <= _1993;
        else
            _2428 <= _2425;
    end
    assign _79 = _2428;
    assign _1994 = _79 == _1993;
    assign _2417 = ~ _1994;
    assign _81 = host_vlog_pop;
    assign _2418 = _81 & _2417;
    assign _2434 = _2418 ? _2433 : _2431;
    assign _82 = _2434;
    always @(posedge _316) begin
        if (_314)
            _2431 <= _458;
        else
            _2431 <= _82;
    end
    always @* begin
        case (_2431)
        0:
            _2483 <= _2440;
        1:
            _2483 <= _2446;
        2:
            _2483 <= _2452;
        3:
            _2483 <= _2458;
        4:
            _2483 <= _2464;
        5:
            _2483 <= _2470;
        6:
            _2483 <= _2476;
        default:
            _2483 <= _2482;
        endcase
    end
    assign _2690 = 5'b11111;
    assign _2691 = _2490 == _2690;
    assign _2692 = _2487 & _2691;
    always @(posedge _316) begin
        if (_314)
            _2693 <= _761;
        else
            if (_2692)
                _2693 <= _150;
    end
    assign _2684 = 5'b11110;
    assign _2685 = _2490 == _2684;
    assign _2686 = _2487 & _2685;
    always @(posedge _316) begin
        if (_314)
            _2687 <= _761;
        else
            if (_2686)
                _2687 <= _150;
    end
    assign _2678 = 5'b11101;
    assign _2679 = _2490 == _2678;
    assign _2680 = _2487 & _2679;
    always @(posedge _316) begin
        if (_314)
            _2681 <= _761;
        else
            if (_2680)
                _2681 <= _150;
    end
    assign _2672 = 5'b11100;
    assign _2673 = _2490 == _2672;
    assign _2674 = _2487 & _2673;
    always @(posedge _316) begin
        if (_314)
            _2675 <= _761;
        else
            if (_2674)
                _2675 <= _150;
    end
    assign _2666 = 5'b11011;
    assign _2667 = _2490 == _2666;
    assign _2668 = _2487 & _2667;
    always @(posedge _316) begin
        if (_314)
            _2669 <= _761;
        else
            if (_2668)
                _2669 <= _150;
    end
    assign _2660 = 5'b11010;
    assign _2661 = _2490 == _2660;
    assign _2662 = _2487 & _2661;
    always @(posedge _316) begin
        if (_314)
            _2663 <= _761;
        else
            if (_2662)
                _2663 <= _150;
    end
    assign _2654 = 5'b11001;
    assign _2655 = _2490 == _2654;
    assign _2656 = _2487 & _2655;
    always @(posedge _316) begin
        if (_314)
            _2657 <= _761;
        else
            if (_2656)
                _2657 <= _150;
    end
    assign _2648 = 5'b11000;
    assign _2649 = _2490 == _2648;
    assign _2650 = _2487 & _2649;
    always @(posedge _316) begin
        if (_314)
            _2651 <= _761;
        else
            if (_2650)
                _2651 <= _150;
    end
    assign _2642 = 5'b10111;
    assign _2643 = _2490 == _2642;
    assign _2644 = _2487 & _2643;
    always @(posedge _316) begin
        if (_314)
            _2645 <= _761;
        else
            if (_2644)
                _2645 <= _150;
    end
    assign _2636 = 5'b10110;
    assign _2637 = _2490 == _2636;
    assign _2638 = _2487 & _2637;
    always @(posedge _316) begin
        if (_314)
            _2639 <= _761;
        else
            if (_2638)
                _2639 <= _150;
    end
    assign _2630 = 5'b10101;
    assign _2631 = _2490 == _2630;
    assign _2632 = _2487 & _2631;
    always @(posedge _316) begin
        if (_314)
            _2633 <= _761;
        else
            if (_2632)
                _2633 <= _150;
    end
    assign _2624 = 5'b10100;
    assign _2625 = _2490 == _2624;
    assign _2626 = _2487 & _2625;
    always @(posedge _316) begin
        if (_314)
            _2627 <= _761;
        else
            if (_2626)
                _2627 <= _150;
    end
    assign _2618 = 5'b10011;
    assign _2619 = _2490 == _2618;
    assign _2620 = _2487 & _2619;
    always @(posedge _316) begin
        if (_314)
            _2621 <= _761;
        else
            if (_2620)
                _2621 <= _150;
    end
    assign _2612 = 5'b10010;
    assign _2613 = _2490 == _2612;
    assign _2614 = _2487 & _2613;
    always @(posedge _316) begin
        if (_314)
            _2615 <= _761;
        else
            if (_2614)
                _2615 <= _150;
    end
    assign _2606 = 5'b10001;
    assign _2607 = _2490 == _2606;
    assign _2608 = _2487 & _2607;
    always @(posedge _316) begin
        if (_314)
            _2609 <= _761;
        else
            if (_2608)
                _2609 <= _150;
    end
    assign _2600 = 5'b10000;
    assign _2601 = _2490 == _2600;
    assign _2602 = _2487 & _2601;
    always @(posedge _316) begin
        if (_314)
            _2603 <= _761;
        else
            if (_2602)
                _2603 <= _150;
    end
    assign _2594 = 5'b01111;
    assign _2595 = _2490 == _2594;
    assign _2596 = _2487 & _2595;
    always @(posedge _316) begin
        if (_314)
            _2597 <= _761;
        else
            if (_2596)
                _2597 <= _150;
    end
    assign _2588 = 5'b01110;
    assign _2589 = _2490 == _2588;
    assign _2590 = _2487 & _2589;
    always @(posedge _316) begin
        if (_314)
            _2591 <= _761;
        else
            if (_2590)
                _2591 <= _150;
    end
    assign _2582 = 5'b01101;
    assign _2583 = _2490 == _2582;
    assign _2584 = _2487 & _2583;
    always @(posedge _316) begin
        if (_314)
            _2585 <= _761;
        else
            if (_2584)
                _2585 <= _150;
    end
    assign _2576 = 5'b01100;
    assign _2577 = _2490 == _2576;
    assign _2578 = _2487 & _2577;
    always @(posedge _316) begin
        if (_314)
            _2579 <= _761;
        else
            if (_2578)
                _2579 <= _150;
    end
    assign _2570 = 5'b01011;
    assign _2571 = _2490 == _2570;
    assign _2572 = _2487 & _2571;
    always @(posedge _316) begin
        if (_314)
            _2573 <= _761;
        else
            if (_2572)
                _2573 <= _150;
    end
    assign _2564 = 5'b01010;
    assign _2565 = _2490 == _2564;
    assign _2566 = _2487 & _2565;
    always @(posedge _316) begin
        if (_314)
            _2567 <= _761;
        else
            if (_2566)
                _2567 <= _150;
    end
    assign _2558 = 5'b01001;
    assign _2559 = _2490 == _2558;
    assign _2560 = _2487 & _2559;
    always @(posedge _316) begin
        if (_314)
            _2561 <= _761;
        else
            if (_2560)
                _2561 <= _150;
    end
    assign _2552 = 5'b01000;
    assign _2553 = _2490 == _2552;
    assign _2554 = _2487 & _2553;
    always @(posedge _316) begin
        if (_314)
            _2555 <= _761;
        else
            if (_2554)
                _2555 <= _150;
    end
    assign _2546 = 5'b00111;
    assign _2547 = _2490 == _2546;
    assign _2548 = _2487 & _2547;
    always @(posedge _316) begin
        if (_314)
            _2549 <= _761;
        else
            if (_2548)
                _2549 <= _150;
    end
    assign _2540 = 5'b00110;
    assign _2541 = _2490 == _2540;
    assign _2542 = _2487 & _2541;
    always @(posedge _316) begin
        if (_314)
            _2543 <= _761;
        else
            if (_2542)
                _2543 <= _150;
    end
    assign _2534 = 5'b00101;
    assign _2535 = _2490 == _2534;
    assign _2536 = _2487 & _2535;
    always @(posedge _316) begin
        if (_314)
            _2537 <= _761;
        else
            if (_2536)
                _2537 <= _150;
    end
    assign _2528 = 5'b00100;
    assign _2529 = _2490 == _2528;
    assign _2530 = _2487 & _2529;
    always @(posedge _316) begin
        if (_314)
            _2531 <= _761;
        else
            if (_2530)
                _2531 <= _150;
    end
    assign _2522 = 5'b00011;
    assign _2523 = _2490 == _2522;
    assign _2524 = _2487 & _2523;
    always @(posedge _316) begin
        if (_314)
            _2525 <= _761;
        else
            if (_2524)
                _2525 <= _150;
    end
    assign _2516 = 5'b00010;
    assign _2517 = _2490 == _2516;
    assign _2518 = _2487 & _2517;
    always @(posedge _316) begin
        if (_314)
            _2519 <= _761;
        else
            if (_2518)
                _2519 <= _150;
    end
    assign _2511 = _2490 == _1983;
    assign _2512 = _2487 & _2511;
    always @(posedge _316) begin
        if (_314)
            _2513 <= _761;
        else
            if (_2512)
                _2513 <= _150;
    end
    assign _2492 = _2490 + _1983;
    assign _2493 = _2487 ? _2492 : _2490;
    assign _85 = _2493;
    always @(posedge _316) begin
        if (_314)
            _2490 <= _1981;
        else
            _2490 <= _85;
    end
    assign _2505 = _2490 == _1981;
    assign _2506 = _2487 & _2505;
    always @(posedge _316) begin
        if (_314)
            _2507 <= _761;
        else
            if (_2506)
                _2507 <= _150;
    end
    assign _2500 = _2498 + _1983;
    assign _2501 = _2495 ? _2500 : _2498;
    assign _86 = _2501;
    always @(posedge _316) begin
        if (_314)
            _2498 <= _1981;
        else
            _2498 <= _86;
    end
    always @* begin
        case (_2498)
        0:
            _2694 <= _2507;
        1:
            _2694 <= _2513;
        2:
            _2694 <= _2519;
        3:
            _2694 <= _2525;
        4:
            _2694 <= _2531;
        5:
            _2694 <= _2537;
        6:
            _2694 <= _2543;
        7:
            _2694 <= _2549;
        8:
            _2694 <= _2555;
        9:
            _2694 <= _2561;
        10:
            _2694 <= _2567;
        11:
            _2694 <= _2573;
        12:
            _2694 <= _2579;
        13:
            _2694 <= _2585;
        14:
            _2694 <= _2591;
        15:
            _2694 <= _2597;
        16:
            _2694 <= _2603;
        17:
            _2694 <= _2609;
        18:
            _2694 <= _2615;
        19:
            _2694 <= _2621;
        20:
            _2694 <= _2627;
        21:
            _2694 <= _2633;
        22:
            _2694 <= _2639;
        23:
            _2694 <= _2645;
        24:
            _2694 <= _2651;
        25:
            _2694 <= _2657;
        26:
            _2694 <= _2663;
        27:
            _2694 <= _2669;
        28:
            _2694 <= _2675;
        29:
            _2694 <= _2681;
        30:
            _2694 <= _2687;
        default:
            _2694 <= _2693;
        endcase
    end
    assign _2695 = 32'b00000000000000000000000000000001;
    assign _2696 = ts_reg + _2695;
    assign _90 = _2696;
    always @(posedge _316) begin
        if (_314)
            ts_reg <= _2098;
        else
            ts_reg <= _90;
    end
    assign _2698 = 2'b00;
    assign _2407 = { _1958,
                     f_unexp_now };
    assign _2409 = f_amb_now ? _2698 : _2407;
    always @(posedge _316) begin
        if (_314)
            _2699 <= _2698;
        else
            _2699 <= _2409;
    end
    always @(posedge _316) begin
        if (_314)
            _2702 <= _1826;
        else
            _2702 <= f_viol_now;
    end
    always @(posedge _316) begin
        if (_314)
            _2705 <= _2698;
        else
            _2705 <= f_winner;
    end
    always @(posedge _316) begin
        if (_314)
            _2708 <= _1826;
        else
            _2708 <= _1706;
    end
    assign _2709 = _1256[60:60];
    assign _2710 = f_in_eval & _2709;
    assign _2711 = ~ _1842;
    assign _2852 = _103 & _2851;
    assign _2853 = ~ _2852;
    assign _2733 = _1256[23:16];
    assign _2731 = _1273[86:79];
    assign _2730 = _1267[86:79];
    assign _2729 = _1261[86:79];
    assign _2728 = _903[86:79];
    always @* begin
        case (f_winner)
        0:
            _2732 <= _2728;
        1:
            _2732 <= _2729;
        2:
            _2732 <= _2730;
        default:
            _2732 <= _2731;
        endcase
    end
    assign _2734 = _887 ? _2733 : _2732;
    assign _2735 = _2734 & _2725;
    assign _2726 = ~ _2725;
    assign _2727 = f_poe & _2726;
    assign _2736 = _2727 | _2735;
    assign _2770 = _2736 | _2769;
    assign _2771 = _2715 ? _2770 : f_poe;
    assign _2773 = _323 ? _761 : _2771;
    assign _2775 = _1902 ? _761 : _2773;
    assign _100 = _2775;
    always @(posedge _316) begin
        if (_314)
            f_poe <= _761;
        else
            f_poe <= _100;
    end
    assign _2854 = f_poe & _2853;
    assign _103 = host_open_drain;
    assign _4641 = ~ _103;
    assign _2849 = f_lane1_out & _2843;
    assign _2848 = ~ f_lane1_out;
    assign _2846 = ~ f_lane0_out;
    assign _2847 = _2846 & _2843;
    assign _2845 = f_lane0_out & _2843;
    assign _2844 = ~ f_lane0_out;
    assign _2843 = f_pout[0:0];
    assign _2842 = _333[2:0];
    always @* begin
        case (_2842)
        0:
            _2850 <= _2843;
        1:
            _2850 <= f_lane0_out;
        2:
            _2850 <= _2844;
        3:
            _2850 <= _2845;
        4:
            _2850 <= _2847;
        5:
            _2850 <= f_lane1_out;
        6:
            _2850 <= _2848;
        default:
            _2850 <= _2849;
        endcase
    end
    assign _2840 = f_lane1_out & _2834;
    assign _2839 = ~ f_lane1_out;
    assign _2837 = ~ f_lane0_out;
    assign _2838 = _2837 & _2834;
    assign _2836 = f_lane0_out & _2834;
    assign _2835 = ~ f_lane0_out;
    assign _2834 = f_pout[1:1];
    assign _2833 = _333[5:3];
    always @* begin
        case (_2833)
        0:
            _2841 <= _2834;
        1:
            _2841 <= f_lane0_out;
        2:
            _2841 <= _2835;
        3:
            _2841 <= _2836;
        4:
            _2841 <= _2838;
        5:
            _2841 <= f_lane1_out;
        6:
            _2841 <= _2839;
        default:
            _2841 <= _2840;
        endcase
    end
    assign _2831 = f_lane1_out & _2825;
    assign _2830 = ~ f_lane1_out;
    assign _2828 = ~ f_lane0_out;
    assign _2829 = _2828 & _2825;
    assign _2827 = f_lane0_out & _2825;
    assign _2826 = ~ f_lane0_out;
    assign _2825 = f_pout[2:2];
    assign _2824 = _333[8:6];
    always @* begin
        case (_2824)
        0:
            _2832 <= _2825;
        1:
            _2832 <= f_lane0_out;
        2:
            _2832 <= _2826;
        3:
            _2832 <= _2827;
        4:
            _2832 <= _2829;
        5:
            _2832 <= f_lane1_out;
        6:
            _2832 <= _2830;
        default:
            _2832 <= _2831;
        endcase
    end
    assign _2822 = f_lane1_out & _2816;
    assign _2821 = ~ f_lane1_out;
    assign _2819 = ~ f_lane0_out;
    assign _2820 = _2819 & _2816;
    assign _2818 = f_lane0_out & _2816;
    assign _2817 = ~ f_lane0_out;
    assign _2816 = f_pout[3:3];
    assign _2815 = _333[11:9];
    always @* begin
        case (_2815)
        0:
            _2823 <= _2816;
        1:
            _2823 <= f_lane0_out;
        2:
            _2823 <= _2817;
        3:
            _2823 <= _2818;
        4:
            _2823 <= _2820;
        5:
            _2823 <= f_lane1_out;
        6:
            _2823 <= _2821;
        default:
            _2823 <= _2822;
        endcase
    end
    assign _2813 = f_lane1_out & _2807;
    assign _2812 = ~ f_lane1_out;
    assign _2810 = ~ f_lane0_out;
    assign _2811 = _2810 & _2807;
    assign _2809 = f_lane0_out & _2807;
    assign _2808 = ~ f_lane0_out;
    assign _2807 = f_pout[4:4];
    assign _2806 = _333[14:12];
    always @* begin
        case (_2806)
        0:
            _2814 <= _2807;
        1:
            _2814 <= f_lane0_out;
        2:
            _2814 <= _2808;
        3:
            _2814 <= _2809;
        4:
            _2814 <= _2811;
        5:
            _2814 <= f_lane1_out;
        6:
            _2814 <= _2812;
        default:
            _2814 <= _2813;
        endcase
    end
    assign _2804 = f_lane1_out & _2798;
    assign _2803 = ~ f_lane1_out;
    assign _2801 = ~ f_lane0_out;
    assign _2802 = _2801 & _2798;
    assign _2800 = f_lane0_out & _2798;
    assign _2799 = ~ f_lane0_out;
    assign _2798 = f_pout[5:5];
    assign _2797 = _333[17:15];
    always @* begin
        case (_2797)
        0:
            _2805 <= _2798;
        1:
            _2805 <= f_lane0_out;
        2:
            _2805 <= _2799;
        3:
            _2805 <= _2800;
        4:
            _2805 <= _2802;
        5:
            _2805 <= f_lane1_out;
        6:
            _2805 <= _2803;
        default:
            _2805 <= _2804;
        endcase
    end
    assign _2795 = f_lane1_out & _2789;
    assign _2794 = ~ f_lane1_out;
    assign _2792 = ~ f_lane0_out;
    assign _2793 = _2792 & _2789;
    assign _2791 = f_lane0_out & _2789;
    assign _2790 = ~ f_lane0_out;
    assign _2789 = f_pout[6:6];
    assign _2788 = _333[20:18];
    always @* begin
        case (_2788)
        0:
            _2796 <= _2789;
        1:
            _2796 <= f_lane0_out;
        2:
            _2796 <= _2790;
        3:
            _2796 <= _2791;
        4:
            _2796 <= _2793;
        5:
            _2796 <= f_lane1_out;
        6:
            _2796 <= _2794;
        default:
            _2796 <= _2795;
        endcase
    end
    assign _2786 = f_lane1_out & _2780;
    assign _2785 = ~ f_lane1_out;
    assign _2783 = ~ f_lane0_out;
    assign _2784 = _2783 & _2780;
    assign _2782 = f_lane0_out & _2780;
    assign _2781 = ~ f_lane0_out;
    assign _4633 = { _4631,
                     _4630 };
    assign _4630 = _1183[0:0];
    assign _4631 = { _4630,
                     _4630 };
    assign _4632 = { _4631,
                     _4631 };
    assign _4634 = { _4632,
                     _4633 };
    assign _4635 = { _4634,
                     _4630 };
    assign _4636 = _4635 & _2769;
    assign _2767 = _2763 & _2761;
    assign _2766 = _2763 & _2759;
    assign _2765 = _2763 & _2756;
    assign _2763 = ~ _2750;
    assign _2764 = _2763 & _2753;
    assign _2761 = _2758 & _2755;
    assign _2762 = _2750 & _2761;
    assign _2758 = ~ _2751;
    assign _2759 = _2758 & _2752;
    assign _2760 = _2750 & _2759;
    assign _2755 = ~ _2752;
    assign _2756 = _2751 & _2755;
    assign _2757 = _2750 & _2756;
    assign _2752 = _2749[0:0];
    assign _2751 = _2749[1:1];
    assign _2753 = _2751 & _2752;
    assign _2750 = _2749[2:2];
    assign _2754 = _2750 & _2753;
    assign _2768 = { _2754,
                     _2757,
                     _2760,
                     _2762,
                     _2764,
                     _2765,
                     _2766,
                     _2767 };
    assign _2737 = ~ _887;
    assign _2743 = _2737 & _2742;
    assign _2769 = _2743 ? _2768 : _761;
    assign _4628 = ~ _2769;
    assign _4624 = _1256[15:8];
    assign _4622 = _1273[78:71];
    assign _4621 = _1267[78:71];
    assign _4620 = _1261[78:71];
    assign _4619 = _903[78:71];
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
    assign _4625 = _887 ? _4624 : _4623;
    assign _4626 = _4625 & _2725;
    assign _2724 = _1256[7:0];
    assign _2722 = _1273[70:63];
    assign _2721 = _1267[70:63];
    assign _2720 = _1261[70:63];
    assign _2719 = _903[70:63];
    always @* begin
        case (f_winner)
        0:
            _2723 <= _2719;
        1:
            _2723 <= _2720;
        2:
            _2723 <= _2721;
        default:
            _2723 <= _2722;
        endcase
    end
    assign _2725 = _887 ? _2724 : _2723;
    assign _4617 = ~ _2725;
    assign _4618 = f_pout & _4617;
    assign _4627 = _4618 | _4626;
    assign _4629 = _4627 & _4628;
    assign _4637 = _4629 | _4636;
    assign _2713 = _1204 == _2698;
    assign _2714 = _2713 | _1206;
    assign _2715 = _1707 & _2714;
    assign _4638 = _2715 ? _4637 : f_pout;
    assign _105 = host_crc_expect;
    assign _4610 = 32'b11111111111111111111111111111111;
    assign _2969 = 32'b11101101101110001000001100100000;
    assign _2967 = _2961[31:1];
    assign _2968 = { _1826,
                     _2967 };
    assign _2970 = _2968 ^ _2969;
    assign _2964 = _2961[31:1];
    assign _2965 = { _1826,
                     _2964 };
    assign _2957 = _2951[31:1];
    assign _2958 = { _1826,
                     _2957 };
    assign _2960 = _2958 ^ _2969;
    assign _2954 = _2951[31:1];
    assign _2955 = { _1826,
                     _2954 };
    assign _2947 = _2941[31:1];
    assign _2948 = { _1826,
                     _2947 };
    assign _2950 = _2948 ^ _2969;
    assign _2944 = _2941[31:1];
    assign _2945 = { _1826,
                     _2944 };
    assign _2937 = _2931[31:1];
    assign _2938 = { _1826,
                     _2937 };
    assign _2940 = _2938 ^ _2969;
    assign _2934 = _2931[31:1];
    assign _2935 = { _1826,
                     _2934 };
    assign _2927 = _2921[31:1];
    assign _2928 = { _1826,
                     _2927 };
    assign _2930 = _2928 ^ _2969;
    assign _2924 = _2921[31:1];
    assign _2925 = { _1826,
                     _2924 };
    assign _2917 = _2911[31:1];
    assign _2918 = { _1826,
                     _2917 };
    assign _2920 = _2918 ^ _2969;
    assign _2914 = _2911[31:1];
    assign _2915 = { _1826,
                     _2914 };
    assign _2907 = _2901[31:1];
    assign _2908 = { _1826,
                     _2907 };
    assign _2910 = _2908 ^ _2969;
    assign _2904 = _2901[31:1];
    assign _2905 = { _1826,
                     _2904 };
    assign _2897 = _2891[31:1];
    assign _2898 = { _1826,
                     _2897 };
    assign _2900 = _2898 ^ _2969;
    assign _2894 = _2891[31:1];
    assign _2895 = { _1826,
                     _2894 };
    assign _2888 = _308[127:120];
    assign _2887 = _308[119:112];
    assign _2886 = _308[111:104];
    assign _2885 = _308[103:96];
    assign _2884 = _308[95:88];
    assign _2883 = _308[87:80];
    assign _2882 = _308[79:72];
    assign _2881 = _308[71:64];
    assign _2880 = _308[63:56];
    assign _2879 = _308[55:48];
    assign _2878 = _308[47:40];
    assign _2877 = _308[39:32];
    assign _2876 = _308[31:24];
    assign _2875 = _308[23:16];
    assign _2874 = _308[15:8];
    assign _2873 = _308[7:0];
    assign _2870 = 13'b0000000000001;
    assign _2871 = f_sw_cnt - _2870;
    assign _2872 = _2871[3:0];
    always @* begin
        case (_2872)
        0:
            _2889 <= _2873;
        1:
            _2889 <= _2874;
        2:
            _2889 <= _2875;
        3:
            _2889 <= _2876;
        4:
            _2889 <= _2877;
        5:
            _2889 <= _2878;
        6:
            _2889 <= _2879;
        7:
            _2889 <= _2880;
        8:
            _2889 <= _2881;
        9:
            _2889 <= _2882;
        10:
            _2889 <= _2883;
        11:
            _2889 <= _2884;
        12:
            _2889 <= _2885;
        13:
            _2889 <= _2886;
        14:
            _2889 <= _2887;
        default:
            _2889 <= _2888;
        endcase
    end
    assign _2869 = 24'b000000000000000000000000;
    assign _2890 = { _2869,
                     _2889 };
    assign _2867 = f_sw_cnt == _2025;
    assign _2868 = ~ _2867;
    assign _2972 = _2868 ? _2971 : _2862;
    assign _2862 = _2857 ? _4610 : _2860;
    assign _2973 = f_sweeping ? _2972 : _2862;
    assign _106 = _2973;
    always @(posedge _316) begin
        if (_314)
            _2860 <= _4610;
        else
            _2860 <= _106;
    end
    assign _2891 = _2860 ^ _2890;
    assign _2892 = _2891[0:0];
    assign _2901 = _2892 ? _2900 : _2895;
    assign _2902 = _2901[0:0];
    assign _2911 = _2902 ? _2910 : _2905;
    assign _2912 = _2911[0:0];
    assign _2921 = _2912 ? _2920 : _2915;
    assign _2922 = _2921[0:0];
    assign _2931 = _2922 ? _2930 : _2925;
    assign _2932 = _2931[0:0];
    assign _2941 = _2932 ? _2940 : _2935;
    assign _2942 = _2941[0:0];
    assign _2951 = _2942 ? _2950 : _2945;
    assign _2952 = _2951[0:0];
    assign _2961 = _2952 ? _2960 : _2955;
    assign _2962 = _2961[0:0];
    assign _2971 = _2962 ? _2970 : _2965;
    assign _4611 = _2971 ^ _4610;
    assign f_sw_match = _4611 == _105;
    assign _4613 = f_sw_last ? f_sw_match : _4609;
    assign _4615 = _4597 ? _1826 : _4613;
    assign _4605 = f_store_we | _108;
    assign _4607 = _4605 ? _1826 : f_image_valid;
    assign _4609 = _2857 ? _1826 : _4607;
    assign _4598 = 13'b1000000000000;
    assign f_sw_last = f_sw_cnt == _4598;
    assign _4601 = f_sw_last ? _1826 : _4594;
    assign _108 = host_crc_expect_we;
    assign _4595 = _330 | _296;
    assign _4596 = _4595 | _108;
    assign _4597 = f_sweeping & _4596;
    assign _4603 = _4597 ? _1826 : _4601;
    assign _2856 = ~ f_sweeping;
    assign _4587 = _887 ? _2055 : _879;
    assign _4583 = _4449 ? _2054 : _879;
    assign _1970 = 2'b11;
    assign _4574 = f_policy == _1970;
    assign _4576 = _4574 ? _2698 : _879;
    assign _4573 = f_policy == _2055;
    assign _4578 = _4573 ? _2054 : _4576;
    assign _4572 = f_policy == _2698;
    assign _4580 = _4572 ? _2698 : _4578;
    assign _4581 = f_viol_now ? _4580 : _879;
    assign _1701 = f_chgmask3 & f_multi_eff;
    assign _1703 = _1701 == _761;
    assign _1694 = _1651 == _2007;
    assign _1689 = 16'b0000000000000000;
    assign _1690 = _1651 == _1689;
    assign _1691 = _1690 & _1671;
    assign _1688 = _1587 == _1647;
    assign _1692 = _1688 | _1691;
    assign _1695 = _1586 ? _1694 : _1692;
    assign _1685 = _1193[3:0];
    assign _1687 = _1685 == _1993;
    assign _1696 = _1687 | _1695;
    assign _1683 = _1651 == _2007;
    assign _1679 = _1651 == _1689;
    assign _1680 = _1679 & _1671;
    assign _1677 = _1587 == _1647;
    assign _1681 = _1677 | _1680;
    assign _1684 = _1586 ? _1683 : _1681;
    assign _1675 = _1638 == _2007;
    always @(posedge _316) begin
        if (_314)
            _1669 <= _458;
        else
            _1669 <= _1630;
    end
    assign _1670 = { _2025,
                     _1669 };
    assign _1671 = _1584 < _1670;
    assign _1665 = _1638 == _1689;
    assign _1672 = _1665 & _1671;
    assign _1663 = _1587 == _1635;
    assign _1673 = _1663 | _1672;
    assign _1676 = _1586 ? _1675 : _1673;
    assign _1662 = _1273[104:103];
    always @* begin
        case (_1662)
        0:
            _1697 <= vdd;
        1:
            _1697 <= _1676;
        2:
            _1697 <= _1684;
        default:
            _1697 <= _1696;
        endcase
    end
    assign _1661 = ~ _1206;
    assign _1698 = _1661 | _1697;
    assign _1658 = _1273[62:62];
    assign _1656 = _1273[61:58];
    always @* begin
        case (_1656)
        0:
            _1657 <= vdd;
        1:
            _1657 <= _1180;
        2:
            _1657 <= _1184;
        3:
            _1657 <= _1188;
        4:
            _1657 <= _1190;
        5:
            _1657 <= _743;
        6:
            _1657 <= _1194;
        7:
            _1657 <= _1197;
        8:
            _1657 <= _663;
        9:
            _1657 <= _666;
        10:
            _1657 <= _669;
        11:
            _1657 <= _672;
        12:
            _1657 <= _651;
        13:
            _1657 <= _654;
        14:
            _1657 <= _657;
        default:
            _1657 <= _660;
        endcase
    end
    assign _1659 = _1657 ^ _1658;
    assign _1651 = _1273[57:42];
    assign _1653 = _1651 == _2007;
    assign _1646 = 17'b00000000000000000;
    assign _1642 = _1588[57:42];
    assign _1643 = { gnd,
                     _1642 };
    assign _1644 = _1643 + _1631;
    always @(posedge _316) begin
        if (_314)
            _1647 <= _1646;
        else
            _1647 <= _1644;
    end
    assign _1648 = _1647 < _1587;
    assign _1649 = ~ _1648;
    assign _1638 = _1273[41:26];
    assign _1640 = _1638 == _1689;
    assign _1622 = _1592[0:0];
    assign _1624 = _1622 ? _1142 : _458;
    assign _1619 = _1592[1:1];
    assign _1621 = _1619 ? _1121 : _458;
    assign _1625 = _1621 < _1624;
    assign _1626 = _1625 ? _1624 : _1621;
    assign _1614 = _1592[2:2];
    assign _1616 = _1614 ? _1098 : _458;
    assign _1611 = _1592[3:3];
    assign _1613 = _1611 ? _1077 : _458;
    assign _1617 = _1613 < _1616;
    assign _1618 = _1617 ? _1616 : _1613;
    assign _1627 = _1618 < _1626;
    assign _1628 = _1627 ? _1626 : _1618;
    assign _1604 = _1592[4:4];
    assign _1606 = _1604 ? _1052 : _458;
    assign _1601 = _1592[5:5];
    assign _1603 = _1601 ? _1031 : _458;
    assign _1607 = _1603 < _1606;
    assign _1608 = _1607 ? _1606 : _1603;
    assign _1596 = _1592[6:6];
    assign _1598 = _1596 ? _1008 : _458;
    assign _1592 = _1588[23:16];
    assign _1593 = _1592[7:7];
    assign _1595 = _1593 ? _987 : _458;
    assign _1599 = _1595 < _1598;
    assign _1600 = _1599 ? _1598 : _1595;
    assign _1609 = _1600 < _1608;
    assign _1610 = _1609 ? _1608 : _1600;
    assign _1629 = _1610 < _1628;
    assign _1630 = _1629 ? _1628 : _1610;
    assign _1591 = 14'b00000000000000;
    assign _1631 = { _1591,
                     _1630 };
    assign _1588 = _962[511:400];
    assign _1589 = _1588[41:26];
    assign _1590 = { gnd,
                     _1589 };
    assign _1632 = _1590 + _1631;
    always @(posedge _316) begin
        if (_314)
            _1635 <= _1646;
        else
            _1635 <= _1632;
    end
    assign _1587 = { gnd,
                     _1584 };
    assign _1636 = _1587 < _1635;
    assign _1637 = ~ _1636;
    assign _1641 = _1637 | _1640;
    assign _1650 = _1641 & _1649;
    assign _1583 = _1273[25:24];
    always @* begin
        case (_1583)
        0:
            _1584 <= _935;
        1:
            _1584 <= _938;
        2:
            _1584 <= _941;
        default:
            _1584 <= _941;
        endcase
    end
    assign _1586 = _1584 == _2007;
    assign _1654 = _1586 ? _1653 : _1650;
    assign _1577 = f_changed_all & f_chgmask3;
    assign _1579 = _1577 == _761;
    assign _1580 = ~ _1579;
    assign _1576 = f_chgmask3 == _761;
    assign _1581 = _1576 | _1580;
    assign _1570 = _1273[7:0];
    assign _1568 = _1273[15:8];
    assign _1569 = _907 ^ _1568;
    assign _1571 = _1569 & _1570;
    assign _1573 = _1571 == _761;
    assign _1574 = f_valid3 & _1573;
    assign _1582 = _1574 & _1581;
    assign _1655 = _1582 & _1654;
    assign _1660 = _1655 & _1659;
    assign _1699 = _1660 & _1698;
    assign _1700 = f_in_eval & _1699;
    assign _1704 = _1700 & _1703;
    assign f_fire3 = _1704 & _1288;
    assign _1252 = f_chgmask0 & f_multi_eff;
    assign _1254 = _1252 == _761;
    assign _1240 = _1170 == _2007;
    assign _1236 = _1170 == _1689;
    assign _1237 = _1236 & _1217;
    assign _1234 = _945 == _1166;
    assign _1238 = _1234 | _1237;
    assign _1241 = _944 ? _1240 : _1238;
    assign _1231 = _1193[3:0];
    assign _1233 = _1231 == _1993;
    assign _1242 = _1233 | _1241;
    assign _1229 = _1170 == _2007;
    assign _1225 = _1170 == _1689;
    assign _1226 = _1225 & _1217;
    assign _1223 = _945 == _1166;
    assign _1227 = _1223 | _1226;
    assign _1230 = _944 ? _1229 : _1227;
    assign _1221 = _1157 == _2007;
    always @(posedge _316) begin
        if (_314)
            _1215 <= _458;
        else
            _1215 <= _1149;
    end
    assign _1216 = { _2025,
                     _1215 };
    assign _1217 = _942 < _1216;
    assign _1211 = _1157 == _1689;
    assign _1218 = _1211 & _1217;
    assign _1209 = _945 == _1154;
    assign _1219 = _1209 | _1218;
    assign _1222 = _944 ? _1221 : _1219;
    assign _1208 = _903[104:103];
    always @* begin
        case (_1208)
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
    assign _1207 = ~ _1206;
    assign _1244 = _1207 | _1243;
    assign _1199 = _903[62:62];
    assign _1175 = _903[61:58];
    always @* begin
        case (_1175)
        0:
            _1198 <= vdd;
        1:
            _1198 <= _1180;
        2:
            _1198 <= _1184;
        3:
            _1198 <= _1188;
        4:
            _1198 <= _1190;
        5:
            _1198 <= _743;
        6:
            _1198 <= _1194;
        7:
            _1198 <= _1197;
        8:
            _1198 <= _663;
        9:
            _1198 <= _666;
        10:
            _1198 <= _669;
        11:
            _1198 <= _672;
        12:
            _1198 <= _651;
        13:
            _1198 <= _654;
        14:
            _1198 <= _657;
        default:
            _1198 <= _660;
        endcase
    end
    assign _1200 = _1198 ^ _1199;
    assign _1170 = _903[57:42];
    assign _1172 = _1170 == _2007;
    assign _1161 = _963[57:42];
    assign _1162 = { gnd,
                     _1161 };
    assign _1163 = _1162 + _1150;
    always @(posedge _316) begin
        if (_314)
            _1166 <= _1646;
        else
            _1166 <= _1163;
    end
    assign _1167 = _1166 < _945;
    assign _1168 = ~ _1167;
    assign _1157 = _903[41:26];
    assign _1159 = _1157 == _1689;
    assign _1123 = _967[0:0];
    assign _1143 = _1123 ? _1142 : _458;
    assign _1102 = _967[1:1];
    assign _1122 = _1102 ? _1121 : _458;
    assign _1144 = _1122 < _1143;
    assign _1145 = _1144 ? _1143 : _1122;
    assign _1079 = _967[2:2];
    assign _1099 = _1079 ? _1098 : _458;
    assign _1058 = _967[3:3];
    assign _1078 = _1058 ? _1077 : _458;
    assign _1100 = _1078 < _1099;
    assign _1101 = _1100 ? _1099 : _1078;
    assign _1146 = _1101 < _1145;
    assign _1147 = _1146 ? _1145 : _1101;
    assign _1033 = _967[4:4];
    assign _1053 = _1033 ? _1052 : _458;
    assign _1012 = _967[5:5];
    assign _1032 = _1012 ? _1031 : _458;
    assign _1054 = _1032 < _1053;
    assign _1055 = _1054 ? _1053 : _1032;
    assign _989 = _967[6:6];
    assign _1009 = _989 ? _1008 : _458;
    assign _967 = _963[23:16];
    assign _968 = _967[7:7];
    assign _988 = _968 ? _987 : _458;
    assign _1010 = _988 < _1009;
    assign _1011 = _1010 ? _1009 : _988;
    assign _1056 = _1011 < _1055;
    assign _1057 = _1056 ? _1055 : _1011;
    assign _1148 = _1057 < _1147;
    assign _1149 = _1148 ? _1147 : _1057;
    assign _1150 = { _1591,
                     _1149 };
    assign _963 = _962[175:64];
    assign _964 = _963[41:26];
    assign _965 = { gnd,
                    _964 };
    assign _1151 = _965 + _1150;
    always @(posedge _316) begin
        if (_314)
            _1154 <= _1646;
        else
            _1154 <= _1151;
    end
    assign _945 = { gnd,
                    _942 };
    assign _1155 = _945 < _1154;
    assign _1156 = ~ _1155;
    assign _1160 = _1156 | _1159;
    assign _1169 = _1160 & _1168;
    assign _932 = _903[25:24];
    always @* begin
        case (_932)
        0:
            _942 <= _935;
        1:
            _942 <= _938;
        2:
            _942 <= _941;
        default:
            _942 <= _941;
        endcase
    end
    assign _944 = _942 == _2007;
    assign _1173 = _944 ? _1172 : _1169;
    assign _926 = f_changed_all & f_chgmask0;
    assign _928 = _926 == _761;
    assign _929 = ~ _928;
    assign _917 = f_chgmask0 == _761;
    assign _930 = _917 | _929;
    assign _910 = _903[7:0];
    assign _908 = _903[15:8];
    assign _909 = _907 ^ _908;
    assign _911 = _909 & _910;
    assign _913 = _911 == _761;
    assign _891 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    assign _4557 = _884 + _488;
    assign _4553 = _4449 ? _458 : _884;
    assign _4548 = f_policy == _2055;
    assign _4550 = _4548 ? _458 : _884;
    assign _1961 = f_changed_all & f_watch;
    assign _1963 = _1961 == _761;
    assign _1964 = ~ _1963;
    assign _1959 = ~ _1706;
    assign _1960 = f_in_eval & _1959;
    assign f_unexp_now = _1960 & _1964;
    assign _2977 = ~ f_amb_now;
    assign _2978 = _1958 & _2977;
    assign _2980 = _2978 ? _1828 : _2976;
    assign _2981 = _1706 ? _2976 : _2980;
    assign _2976 = _1707 ? _1826 : _1956;
    assign _2974 = _879 == _2055;
    assign _2982 = _2974 ? _2981 : _2976;
    assign _109 = _2982;
    always @(posedge _316) begin
        if (_314)
            _1956 <= _1826;
        else
            _1956 <= _109;
    end
    assign _1957 = ~ _1956;
    assign _4539 = 16'b0000000000000001;
    assign _4540 = _935 + _4539;
    assign _4536 = _935 == _2007;
    assign _4537 = ~ _4536;
    assign _4538 = _4497 & _4537;
    assign _4541 = _4538 ? _4540 : _935;
    assign _4481 = _1256[26:24];
    assign _4479 = _1273[93:91];
    assign _4478 = _1267[93:91];
    assign _4477 = _1261[93:91];
    assign _4476 = _903[93:91];
    assign _1562 = f_chgmask2 & f_multi_eff;
    assign _1564 = _1562 == _761;
    assign _1555 = _1512 == _2007;
    assign _1551 = _1512 == _1689;
    assign _1552 = _1551 & _1532;
    assign _1549 = _1448 == _1508;
    assign _1553 = _1549 | _1552;
    assign _1556 = _1447 ? _1555 : _1553;
    assign _1546 = _1193[3:0];
    assign _1548 = _1546 == _1993;
    assign _1557 = _1548 | _1556;
    assign _1544 = _1512 == _2007;
    assign _1540 = _1512 == _1689;
    assign _1541 = _1540 & _1532;
    assign _1538 = _1448 == _1508;
    assign _1542 = _1538 | _1541;
    assign _1545 = _1447 ? _1544 : _1542;
    assign _1536 = _1499 == _2007;
    always @(posedge _316) begin
        if (_314)
            _1530 <= _458;
        else
            _1530 <= _1491;
    end
    assign _1531 = { _2025,
                     _1530 };
    assign _1532 = _1445 < _1531;
    assign _1526 = _1499 == _1689;
    assign _1533 = _1526 & _1532;
    assign _1524 = _1448 == _1496;
    assign _1534 = _1524 | _1533;
    assign _1537 = _1447 ? _1536 : _1534;
    assign _1523 = _1267[104:103];
    always @* begin
        case (_1523)
        0:
            _1558 <= vdd;
        1:
            _1558 <= _1537;
        2:
            _1558 <= _1545;
        default:
            _1558 <= _1557;
        endcase
    end
    assign _1522 = ~ _1206;
    assign _1559 = _1522 | _1558;
    assign _1519 = _1267[62:62];
    assign _1517 = _1267[61:58];
    always @* begin
        case (_1517)
        0:
            _1518 <= vdd;
        1:
            _1518 <= _1180;
        2:
            _1518 <= _1184;
        3:
            _1518 <= _1188;
        4:
            _1518 <= _1190;
        5:
            _1518 <= _743;
        6:
            _1518 <= _1194;
        7:
            _1518 <= _1197;
        8:
            _1518 <= _663;
        9:
            _1518 <= _666;
        10:
            _1518 <= _669;
        11:
            _1518 <= _672;
        12:
            _1518 <= _651;
        13:
            _1518 <= _654;
        14:
            _1518 <= _657;
        default:
            _1518 <= _660;
        endcase
    end
    assign _1520 = _1518 ^ _1519;
    assign _1512 = _1267[57:42];
    assign _1514 = _1512 == _2007;
    assign _1503 = _1449[57:42];
    assign _1504 = { gnd,
                     _1503 };
    assign _1505 = _1504 + _1492;
    always @(posedge _316) begin
        if (_314)
            _1508 <= _1646;
        else
            _1508 <= _1505;
    end
    assign _1509 = _1508 < _1448;
    assign _1510 = ~ _1509;
    assign _1499 = _1267[41:26];
    assign _1501 = _1499 == _1689;
    assign _1483 = _1453[0:0];
    assign _1485 = _1483 ? _1142 : _458;
    assign _1480 = _1453[1:1];
    assign _1482 = _1480 ? _1121 : _458;
    assign _1486 = _1482 < _1485;
    assign _1487 = _1486 ? _1485 : _1482;
    assign _1475 = _1453[2:2];
    assign _1477 = _1475 ? _1098 : _458;
    assign _1472 = _1453[3:3];
    assign _1474 = _1472 ? _1077 : _458;
    assign _1478 = _1474 < _1477;
    assign _1479 = _1478 ? _1477 : _1474;
    assign _1488 = _1479 < _1487;
    assign _1489 = _1488 ? _1487 : _1479;
    assign _1465 = _1453[4:4];
    assign _1467 = _1465 ? _1052 : _458;
    assign _1462 = _1453[5:5];
    assign _1464 = _1462 ? _1031 : _458;
    assign _1468 = _1464 < _1467;
    assign _1469 = _1468 ? _1467 : _1464;
    assign _1457 = _1453[6:6];
    assign _1459 = _1457 ? _1008 : _458;
    assign _1453 = _1449[23:16];
    assign _1454 = _1453[7:7];
    assign _1456 = _1454 ? _987 : _458;
    assign _1460 = _1456 < _1459;
    assign _1461 = _1460 ? _1459 : _1456;
    assign _1470 = _1461 < _1469;
    assign _1471 = _1470 ? _1469 : _1461;
    assign _1490 = _1471 < _1489;
    assign _1491 = _1490 ? _1489 : _1471;
    assign _1492 = { _1591,
                     _1491 };
    assign _1449 = _962[399:288];
    assign _1450 = _1449[41:26];
    assign _1451 = { gnd,
                     _1450 };
    assign _1493 = _1451 + _1492;
    always @(posedge _316) begin
        if (_314)
            _1496 <= _1646;
        else
            _1496 <= _1493;
    end
    assign _1448 = { gnd,
                     _1445 };
    assign _1497 = _1448 < _1496;
    assign _1498 = ~ _1497;
    assign _1502 = _1498 | _1501;
    assign _1511 = _1502 & _1510;
    assign _1444 = _1267[25:24];
    always @* begin
        case (_1444)
        0:
            _1445 <= _935;
        1:
            _1445 <= _938;
        2:
            _1445 <= _941;
        default:
            _1445 <= _941;
        endcase
    end
    assign _1447 = _1445 == _2007;
    assign _1515 = _1447 ? _1514 : _1511;
    assign _1438 = f_changed_all & f_chgmask2;
    assign _1440 = _1438 == _761;
    assign _1441 = ~ _1440;
    assign _1437 = f_chgmask2 == _761;
    assign _1442 = _1437 | _1441;
    assign _1431 = _1267[7:0];
    assign _1429 = _1267[15:8];
    assign _1430 = _907 ^ _1429;
    assign _1432 = _1430 & _1431;
    assign _1434 = _1432 == _761;
    assign _1435 = f_valid2 & _1434;
    assign _1443 = _1435 & _1442;
    assign _1516 = _1443 & _1515;
    assign _1521 = _1516 & _1520;
    assign _1560 = _1521 & _1559;
    assign _1561 = f_in_eval & _1560;
    assign _1565 = _1561 & _1564;
    assign f_fire2 = _1565 & _1288;
    assign _1710 = f_fire2 ? _2055 : _1970;
    assign _1287 = f_policy == _2054;
    assign f_chgmask3 = _1273[23:16];
    assign f_valid3 = _1273[111:111];
    assign _1277 = f_valid3 ? f_chgmask3 : _761;
    assign f_chgmask2 = _1267[23:16];
    assign f_valid2 = _1267[111:111];
    assign _1271 = f_valid2 ? f_chgmask2 : _761;
    assign _1265 = f_valid1 ? f_chgmask1 : _761;
    assign f_chgmask0 = _903[23:16];
    assign _1259 = f_valid0 ? f_chgmask0 : _761;
    assign f_watch = _1256[57:50];
    assign _1260 = f_watch | _1259;
    assign _1266 = _1260 | _1265;
    assign _1272 = _1266 | _1271;
    assign f_relevant = _1272 | _1277;
    assign _1279 = f_multi_eff & f_relevant;
    assign _1281 = _1279 == _761;
    assign _1282 = ~ _1281;
    assign f_amb_now = f_in_eval & _1282;
    assign _1284 = ~ f_amb_now;
    assign _1288 = _1284 | _1287;
    assign _1250 = _920 & f_chg_now;
    assign _2987 = _920 & f_chg_now;
    assign _2988 = _1249 | _2987;
    assign _2984 = _879 == _2055;
    assign _2986 = _2984 ? _761 : _1249;
    assign _2983 = _879 == _2054;
    assign _2989 = _2983 ? _2988 : _2986;
    assign _2991 = _1902 ? _761 : _2989;
    assign _110 = _2991;
    always @(posedge _316) begin
        if (_314)
            _1249 <= _761;
        else
            _1249 <= _110;
    end
    assign f_multi_eff = _1249 | _1250;
    assign _1423 = f_chgmask1 & f_multi_eff;
    assign _1425 = _1423 == _761;
    assign _1416 = _1373 == _2007;
    assign _1412 = _1373 == _1689;
    assign _1413 = _1412 & _1393;
    assign _1410 = _1309 == _1369;
    assign _1414 = _1410 | _1413;
    assign _1417 = _1308 ? _1416 : _1414;
    assign _1407 = _1193[3:0];
    assign _1409 = _1407 == _1993;
    assign _1418 = _1409 | _1417;
    assign _1405 = _1373 == _2007;
    assign _1401 = _1373 == _1689;
    assign _1402 = _1401 & _1393;
    assign _1399 = _1309 == _1369;
    assign _1403 = _1399 | _1402;
    assign _1406 = _1308 ? _1405 : _1403;
    assign _1397 = _1360 == _2007;
    always @(posedge _316) begin
        if (_314)
            _1391 <= _458;
        else
            _1391 <= _1352;
    end
    assign _1392 = { _2025,
                     _1391 };
    assign _1393 = _1306 < _1392;
    assign _1387 = _1360 == _1689;
    assign _1394 = _1387 & _1393;
    assign _1385 = _1309 == _1357;
    assign _1395 = _1385 | _1394;
    assign _1398 = _1308 ? _1397 : _1395;
    assign _1384 = _1261[104:103];
    always @* begin
        case (_1384)
        0:
            _1419 <= vdd;
        1:
            _1419 <= _1398;
        2:
            _1419 <= _1406;
        default:
            _1419 <= _1418;
        endcase
    end
    assign _112 = host_role;
    assign _2992 = _1902 ? _112 : _1204;
    assign _113 = _2992;
    always @(posedge _316) begin
        if (_314)
            _1204 <= _2698;
        else
            _1204 <= _113;
    end
    assign _1206 = _1204 == _2055;
    assign _1383 = ~ _1206;
    assign _1420 = _1383 | _1419;
    assign _1380 = _1261[62:62];
    assign _2996 = _642 ? _1828 : _2994;
    assign _2994 = _612 ? _1828 : _660;
    assign _2997 = _597 ? _2996 : _2994;
    assign _2999 = _499 ? _1826 : _2997;
    assign _3001 = _497 ? _1826 : _2999;
    assign _114 = _3001;
    always @(posedge _316) begin
        if (_314)
            _660 <= _1826;
        else
            _660 <= _114;
    end
    assign _3008 = _3007 ^ _119;
    assign _3009 = _3008 & _117;
    assign _3011 = _3009 == _1689;
    assign _3002 = ~ _182;
    assign _3012 = _3002 & _3011;
    assign _3014 = _3012 ? _1828 : _657;
    assign _3015 = _775 ? _3014 : _657;
    assign _3016 = _642 ? _657 : _3015;
    assign _3017 = _597 ? _3016 : _657;
    assign _3019 = _499 ? _1826 : _3017;
    assign _3021 = _497 ? _1826 : _3019;
    assign _115 = _3021;
    always @(posedge _316) begin
        if (_314)
            _657 <= _1826;
        else
            _657 <= _115;
    end
    assign _117 = host_lane1_sync_mask;
    assign _119 = host_lane1_sync;
    assign _3059 = g_crc[31:16];
    assign _3060 = _3059 ^ _119;
    assign _3061 = _3060 & _117;
    assign _3063 = _3061 == _1689;
    assign _3034 = _633 == _3033;
    assign _3035 = ~ _3034;
    assign _3037 = _3028 ? _3036 : g_crc_bad;
    assign _3038 = _775 ? _3037 : g_crc_bad;
    assign _3039 = _642 ? g_crc_bad : _3038;
    assign _3040 = _597 ? _3039 : g_crc_bad;
    assign _3042 = _499 ? _1826 : _3040;
    assign _120 = _3042;
    always @(posedge _316) begin
        if (_314)
            g_crc_bad <= _1826;
        else
            g_crc_bad <= _120;
    end
    assign _3036 = g_crc_bad | _3035;
    assign _3053 = ~ _3036;
    assign _3051 = 6'b000001;
    assign _3052 = g_left == _3051;
    assign _3054 = _3052 ? _3053 : _654;
    assign _3055 = _3028 ? _3054 : _654;
    assign _3056 = _775 ? _3055 : _654;
    assign _3057 = _642 ? _654 : _3056;
    assign _3058 = _597 ? _3057 : _654;
    assign _3046 = ~ _497;
    assign _3044 = ~ _499;
    assign _3043 = _805 & _182;
    assign _3045 = _3043 & _3044;
    assign _3047 = _3045 & _3046;
    assign _121 = _3047;
    always @(posedge _316) begin
        if (_314)
            g_resid_chk <= _1826;
        else
            g_resid_chk <= _121;
    end
    assign _3064 = g_resid_chk ? _3063 : _3058;
    assign _3066 = _499 ? _1826 : _3064;
    assign _3068 = _497 ? _1826 : _3066;
    assign _122 = _3068;
    always @(posedge _316) begin
        if (_314)
            _654 <= _1826;
        else
            _654 <= _122;
    end
    assign _3072 = _487 ? _1828 : _3070;
    assign _3070 = _456 ? _1828 : _672;
    assign _3073 = _441 ? _3072 : _3070;
    assign _3075 = _339 ? _1826 : _3073;
    assign _3077 = _337 ? _1826 : _3075;
    assign _123 = _3077;
    always @(posedge _316) begin
        if (_314)
            _672 <= _1826;
        else
            _672 <= _123;
    end
    assign _3084 = _3083 ^ _128;
    assign _3085 = _3084 & _126;
    assign _3087 = _3085 == _1689;
    assign _3078 = ~ _243;
    assign _3088 = _3078 & _3087;
    assign _3090 = _3088 ? _1828 : _669;
    assign _3091 = _675 ? _3090 : _669;
    assign _3092 = _487 ? _669 : _3091;
    assign _3093 = _441 ? _3092 : _669;
    assign _3095 = _339 ? _1826 : _3093;
    assign _3097 = _337 ? _1826 : _3095;
    assign _124 = _3097;
    always @(posedge _316) begin
        if (_314)
            _669 <= _1826;
        else
            _669 <= _124;
    end
    assign _126 = host_lane0_sync_mask;
    assign _128 = host_lane0_sync;
    assign _3135 = g_crc_0[31:16];
    assign _3136 = _3135 ^ _128;
    assign _3137 = _3136 & _126;
    assign _3139 = _3137 == _1689;
    assign _3110 = _477 == _3109;
    assign _3111 = ~ _3110;
    assign _3113 = _3104 ? _3112 : g_crc_bad_0;
    assign _3114 = _675 ? _3113 : g_crc_bad_0;
    assign _3115 = _487 ? g_crc_bad_0 : _3114;
    assign _3116 = _441 ? _3115 : g_crc_bad_0;
    assign _3118 = _339 ? _1826 : _3116;
    assign _129 = _3118;
    always @(posedge _316) begin
        if (_314)
            g_crc_bad_0 <= _1826;
        else
            g_crc_bad_0 <= _129;
    end
    assign _3112 = g_crc_bad_0 | _3111;
    assign _3129 = ~ _3112;
    assign _3128 = g_left_0 == _3051;
    assign _3130 = _3128 ? _3129 : _666;
    assign _3131 = _3104 ? _3130 : _666;
    assign _3132 = _675 ? _3131 : _666;
    assign _3133 = _487 ? _666 : _3132;
    assign _3134 = _441 ? _3133 : _666;
    assign _3122 = ~ _337;
    assign _3120 = ~ _339;
    assign _3119 = _705 & _243;
    assign _3121 = _3119 & _3120;
    assign _3123 = _3121 & _3122;
    assign _130 = _3123;
    always @(posedge _316) begin
        if (_314)
            g_resid_chk_0 <= _1826;
        else
            g_resid_chk_0 <= _130;
    end
    assign _3140 = g_resid_chk_0 ? _3139 : _3134;
    assign _3142 = _339 ? _1826 : _3140;
    assign _3144 = _337 ? _1826 : _3142;
    assign _131 = _3144;
    always @(posedge _316) begin
        if (_314)
            _666 <= _1826;
        else
            _666 <= _131;
    end
    assign _133 = host_match_addr;
    assign _1196 = _133[6:0];
    assign _1195 = _1187[7:1];
    assign _1197 = _1195 == _1196;
    assign _1192 = 16'b1010110011100001;
    assign _3149 = _1193[10:10];
    assign _3148 = _1193[12:12];
    assign _3150 = _3148 ^ _3149;
    assign _3147 = _1193[13:13];
    assign _3151 = _3147 ^ _3150;
    assign _3146 = _1193[15:15];
    assign _3152 = _3146 ^ _3151;
    assign _3145 = _1193[14:0];
    assign _3153 = { _3145,
                     _3152 };
    assign _134 = _3153;
    always @(posedge _316) begin
        if (_314)
            _1193 <= _1192;
        else
            _1193 <= _134;
    end
    assign _1194 = _1193[0:0];
    assign _742 = 6'b100000;
    assign _3170 = 6'b000000;
    assign _3166 = _138 + _3051;
    assign _3164 = _138 - _3051;
    assign _3167 = _2487 ? _3166 : _3164;
    assign _2485 = _138 == _3170;
    assign _2494 = ~ _2485;
    assign _136 = host_rx_pop;
    assign _2495 = _136 & _2494;
    assign _2486 = ~ _743;
    assign _3160 = ~ _3159;
    assign _3156 = _876 | f_eng_push;
    assign _3154 = _774 | _841;
    assign _3155 = _741 | _3154;
    assign _3157 = _3155 | _3156;
    assign _3161 = _3157 & _3160;
    assign f_rx_push = _3161;
    assign _2487 = f_rx_push & _2486;
    assign _3162 = _2487 ^ _2495;
    assign _3168 = _3162 ? _3167 : _138;
    always @(posedge _316) begin
        if (_314)
            _3171 <= _3170;
        else
            _3171 <= _3168;
    end
    assign _138 = _3171;
    assign _743 = _138 == _742;
    assign _1188 = _1187[0:0];
    assign _4250 = _1183[7:1];
    assign _4251 = { vdd,
                     _4250 };
    assign _4248 = _4240[7:7];
    assign _4247 = _4240[6:6];
    assign _4246 = _4240[5:5];
    assign _4245 = _4240[4:4];
    assign _4244 = _4240[3:3];
    assign _4243 = _4240[2:2];
    assign _4242 = _4240[1:1];
    assign _4241 = _4240[0:0];
    assign _4249 = { _4241,
                     _4242,
                     _4243,
                     _4244,
                     _4245,
                     _4246,
                     _4247,
                     _4248 };
    assign _4233 = _281 + _3051;
    assign _4231 = _281 - _3051;
    assign _4234 = _3188 ? _4233 : _4231;
    assign _745 = _281 == _742;
    assign _3187 = ~ _745;
    assign _3184 = ~ _279;
    assign _140 = host_tx_push;
    assign _3185 = _140 & _3184;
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
    assign _704 = g_bitpos_0 == _2479;
    assign _695 = g_cnt_0[5:0];
    assign _696 = _695 < _239;
    assign _697 = ~ _696;
    assign _691 = g_cnt_0[15:6];
    assign _693 = _691 == _2022;
    assign _694 = ~ _693;
    assign _698 = _694 | _697;
    assign _4221 = ~ _271;
    assign _4222 = _275 & _4221;
    assign _4225 = _4222 ? _2054 : _2055;
    assign _4214 = ~ _726;
    assign _4215 = _718 & _4214;
    assign _4216 = _663 | _4215;
    assign _4217 = _4216 | _4206;
    assign _4219 = _4217 ? _2055 : _4213;
    assign _4200 = g_run_0 + _488;
    assign _4197 = g_run_0 + _488;
    assign _4193 = vdd == g_last_0;
    assign _4191 = g_run_0 == _458;
    assign _4192 = ~ _4191;
    assign _4194 = _4192 & _4193;
    assign _4198 = _4194 ? _4197 : _488;
    assign _4189 = _253 == _2055;
    assign _4201 = _4189 ? _4200 : _4198;
    assign _4202 = _4201 == _143;
    assign _4183 = g_run_0 + _488;
    assign _4179 = gnd == g_last_0;
    assign _4177 = g_run_0 == _458;
    assign _4178 = ~ _4177;
    assign _4180 = _4178 & _4179;
    assign _4184 = _4180 ? _4183 : _488;
    assign _4175 = _253 == _2055;
    assign _4186 = _4175 ? _458 : _4184;
    assign _4187 = _4186 == _143;
    assign _4203 = _477 ? _4202 : _4187;
    assign _4204 = _466 & _4203;
    assign _4205 = ~ _4204;
    assign _4171 = g_left_0 == _3051;
    assign _4169 = g_left_0 == _3170;
    assign _4172 = _3104 ? _4171 : _4169;
    assign _4164 = g_cnt_0 + _4539;
    assign _4165 = _4164 == _688;
    assign _4162 = g_cnt_0 == _688;
    assign _4166 = _690 ? _4165 : _4162;
    assign _4160 = ~ _487;
    assign _4161 = _441 & _4160;
    assign _4167 = _4161 & _4166;
    assign _4173 = _4167 & _4172;
    assign _4206 = _4173 & _4205;
    assign _4208 = _4206 ? _1970 : _4159;
    assign _4210 = _487 ? _2698 : _4208;
    assign _4156 = _726 ? _4154 : _1970;
    assign _4152 = _370 & _368;
    assign _4154 = _4152 ? _2055 : g_mode_0;
    assign _4157 = _718 ? _4156 : _4154;
    assign _3407 = _726 ? _3406 : _3174;
    assign _3408 = _718 ? _3407 : _3174;
    assign _141 = _3408;
    always @(posedge _316) begin
        if (_314)
            _3174 <= _1826;
        else
            _3174 <= _141;
    end
    assign _4078 = ~ _3406;
    assign _4076 = ~ f_lane0_out;
    assign _4077 = _3406 ? f_lane0_out : _4076;
    always @* begin
        case (_269)
        0:
            _4079 <= _3406;
        1:
            _4079 <= _4077;
        2:
            _4079 <= _4078;
        default:
            _4079 <= _3406;
        endcase
    end
    assign _143 = host_lane0_stuff_len;
    assign _4060 = g_run_0 + _488;
    assign _4061 = _477 ? _4060 : _458;
    assign _4056 = g_run_0 + _488;
    assign _4052 = _477 == g_last_0;
    assign _4050 = g_run_0 == _458;
    assign _4051 = ~ _4050;
    assign _4053 = _4051 & _4052;
    assign _4057 = _4053 ? _4056 : _488;
    assign _4048 = _253 == _2055;
    assign _4062 = _4048 ? _4061 : _4057;
    assign _4063 = _487 ? _4046 : _4062;
    assign _4042 = g_run_0 + _488;
    assign _4043 = _3406 ? _4042 : _458;
    assign _4038 = g_run_0 + _488;
    assign _3403 = _3395[7:7];
    assign _3402 = _3395[6:6];
    assign _3401 = _3395[5:5];
    assign _3400 = _3395[4:4];
    assign _3399 = _3395[3:3];
    assign _3398 = _3395[2:2];
    assign _3397 = _3395[1:1];
    assign _3393 = _3385[7:7];
    assign _3392 = _3385[6:6];
    assign _3391 = _3385[5:5];
    assign _3390 = _3385[4:4];
    assign _3389 = _3385[3:3];
    assign _3388 = _3385[2:2];
    assign _3387 = _3385[1:1];
    assign _3379 = _3191 == _2690;
    assign _3380 = _3188 & _3379;
    always @(posedge _316) begin
        if (_314)
            _3381 <= _761;
        else
            if (_3380)
                _3381 <= _3181;
    end
    assign _3373 = _3191 == _2684;
    assign _3374 = _3188 & _3373;
    always @(posedge _316) begin
        if (_314)
            _3375 <= _761;
        else
            if (_3374)
                _3375 <= _3181;
    end
    assign _3367 = _3191 == _2678;
    assign _3368 = _3188 & _3367;
    always @(posedge _316) begin
        if (_314)
            _3369 <= _761;
        else
            if (_3368)
                _3369 <= _3181;
    end
    assign _3361 = _3191 == _2672;
    assign _3362 = _3188 & _3361;
    always @(posedge _316) begin
        if (_314)
            _3363 <= _761;
        else
            if (_3362)
                _3363 <= _3181;
    end
    assign _3355 = _3191 == _2666;
    assign _3356 = _3188 & _3355;
    always @(posedge _316) begin
        if (_314)
            _3357 <= _761;
        else
            if (_3356)
                _3357 <= _3181;
    end
    assign _3349 = _3191 == _2660;
    assign _3350 = _3188 & _3349;
    always @(posedge _316) begin
        if (_314)
            _3351 <= _761;
        else
            if (_3350)
                _3351 <= _3181;
    end
    assign _3343 = _3191 == _2654;
    assign _3344 = _3188 & _3343;
    always @(posedge _316) begin
        if (_314)
            _3345 <= _761;
        else
            if (_3344)
                _3345 <= _3181;
    end
    assign _3337 = _3191 == _2648;
    assign _3338 = _3188 & _3337;
    always @(posedge _316) begin
        if (_314)
            _3339 <= _761;
        else
            if (_3338)
                _3339 <= _3181;
    end
    assign _3331 = _3191 == _2642;
    assign _3332 = _3188 & _3331;
    always @(posedge _316) begin
        if (_314)
            _3333 <= _761;
        else
            if (_3332)
                _3333 <= _3181;
    end
    assign _3325 = _3191 == _2636;
    assign _3326 = _3188 & _3325;
    always @(posedge _316) begin
        if (_314)
            _3327 <= _761;
        else
            if (_3326)
                _3327 <= _3181;
    end
    assign _3319 = _3191 == _2630;
    assign _3320 = _3188 & _3319;
    always @(posedge _316) begin
        if (_314)
            _3321 <= _761;
        else
            if (_3320)
                _3321 <= _3181;
    end
    assign _3313 = _3191 == _2624;
    assign _3314 = _3188 & _3313;
    always @(posedge _316) begin
        if (_314)
            _3315 <= _761;
        else
            if (_3314)
                _3315 <= _3181;
    end
    assign _3307 = _3191 == _2618;
    assign _3308 = _3188 & _3307;
    always @(posedge _316) begin
        if (_314)
            _3309 <= _761;
        else
            if (_3308)
                _3309 <= _3181;
    end
    assign _3301 = _3191 == _2612;
    assign _3302 = _3188 & _3301;
    always @(posedge _316) begin
        if (_314)
            _3303 <= _761;
        else
            if (_3302)
                _3303 <= _3181;
    end
    assign _3295 = _3191 == _2606;
    assign _3296 = _3188 & _3295;
    always @(posedge _316) begin
        if (_314)
            _3297 <= _761;
        else
            if (_3296)
                _3297 <= _3181;
    end
    assign _3289 = _3191 == _2600;
    assign _3290 = _3188 & _3289;
    always @(posedge _316) begin
        if (_314)
            _3291 <= _761;
        else
            if (_3290)
                _3291 <= _3181;
    end
    assign _3283 = _3191 == _2594;
    assign _3284 = _3188 & _3283;
    always @(posedge _316) begin
        if (_314)
            _3285 <= _761;
        else
            if (_3284)
                _3285 <= _3181;
    end
    assign _3277 = _3191 == _2588;
    assign _3278 = _3188 & _3277;
    always @(posedge _316) begin
        if (_314)
            _3279 <= _761;
        else
            if (_3278)
                _3279 <= _3181;
    end
    assign _3271 = _3191 == _2582;
    assign _3272 = _3188 & _3271;
    always @(posedge _316) begin
        if (_314)
            _3273 <= _761;
        else
            if (_3272)
                _3273 <= _3181;
    end
    assign _3265 = _3191 == _2576;
    assign _3266 = _3188 & _3265;
    always @(posedge _316) begin
        if (_314)
            _3267 <= _761;
        else
            if (_3266)
                _3267 <= _3181;
    end
    assign _3259 = _3191 == _2570;
    assign _3260 = _3188 & _3259;
    always @(posedge _316) begin
        if (_314)
            _3261 <= _761;
        else
            if (_3260)
                _3261 <= _3181;
    end
    assign _3253 = _3191 == _2564;
    assign _3254 = _3188 & _3253;
    always @(posedge _316) begin
        if (_314)
            _3255 <= _761;
        else
            if (_3254)
                _3255 <= _3181;
    end
    assign _3247 = _3191 == _2558;
    assign _3248 = _3188 & _3247;
    always @(posedge _316) begin
        if (_314)
            _3249 <= _761;
        else
            if (_3248)
                _3249 <= _3181;
    end
    assign _3241 = _3191 == _2552;
    assign _3242 = _3188 & _3241;
    always @(posedge _316) begin
        if (_314)
            _3243 <= _761;
        else
            if (_3242)
                _3243 <= _3181;
    end
    assign _3235 = _3191 == _2546;
    assign _3236 = _3188 & _3235;
    always @(posedge _316) begin
        if (_314)
            _3237 <= _761;
        else
            if (_3236)
                _3237 <= _3181;
    end
    assign _3229 = _3191 == _2540;
    assign _3230 = _3188 & _3229;
    always @(posedge _316) begin
        if (_314)
            _3231 <= _761;
        else
            if (_3230)
                _3231 <= _3181;
    end
    assign _3223 = _3191 == _2534;
    assign _3224 = _3188 & _3223;
    always @(posedge _316) begin
        if (_314)
            _3225 <= _761;
        else
            if (_3224)
                _3225 <= _3181;
    end
    assign _3217 = _3191 == _2528;
    assign _3218 = _3188 & _3217;
    always @(posedge _316) begin
        if (_314)
            _3219 <= _761;
        else
            if (_3218)
                _3219 <= _3181;
    end
    assign _3211 = _3191 == _2522;
    assign _3212 = _3188 & _3211;
    always @(posedge _316) begin
        if (_314)
            _3213 <= _761;
        else
            if (_3212)
                _3213 <= _3181;
    end
    assign _3205 = _3191 == _2516;
    assign _3206 = _3188 & _3205;
    always @(posedge _316) begin
        if (_314)
            _3207 <= _761;
        else
            if (_3206)
                _3207 <= _3181;
    end
    assign _3199 = _3191 == _1983;
    assign _3200 = _3188 & _3199;
    always @(posedge _316) begin
        if (_314)
            _3201 <= _761;
        else
            if (_3200)
                _3201 <= _3181;
    end
    assign _3410 = _3191 + _1983;
    assign _3411 = _3188 ? _3410 : _3191;
    assign _144 = _3411;
    always @(posedge _316) begin
        if (_314)
            _3191 <= _1981;
        else
            _3191 <= _144;
    end
    assign _3193 = _3191 == _1981;
    assign _3194 = _3188 & _3193;
    assign _3478 = _699 ? _3477 : g_byte_0;
    assign _3479 = _705 ? _3477 : _3478;
    assign _3429 = _3428 ? _3426 : _3416;
    assign _3427 = _3413 ? _3426 : _3416;
    assign _3430 = _845 ? _3429 : _3427;
    assign _145 = _3430;
    always @(posedge _316) begin
        if (_314)
            _3416 <= _761;
        else
            _3416 <= _145;
    end
    assign _3425 = _799 ? _3424 : g_byte;
    assign _3426 = _805 ? _3424 : _3425;
    assign _3471 = _774 ? _3416 : _3426;
    assign _3438 = _3437 ? _1187 : _3435;
    assign _3436 = _3432 ? _1187 : _3435;
    assign _3439 = _1734 ? _3438 : _3436;
    assign _146 = _3439;
    always @(posedge _316) begin
        if (_314)
            _3435 <= _761;
        else
            _3435 <= _146;
    end
    assign _3456 = _1187[6:0];
    assign _3457 = { _3456,
                     _3453 };
    assign _3454 = _1187[7:1];
    assign _3452 = _907[7:7];
    assign _3451 = _907[6:6];
    assign _3450 = _907[5:5];
    assign _3449 = _907[4:4];
    assign _3448 = _907[3:3];
    assign _3447 = _907[2:2];
    assign _3446 = _907[1:1];
    assign _3445 = _907[0:0];
    assign _3443 = _1273[102:100];
    assign _3442 = _1267[102:100];
    assign _3441 = _1261[102:100];
    assign _3440 = _903[102:100];
    always @* begin
        case (f_winner)
        0:
            _3444 <= _3440;
        1:
            _3444 <= _3441;
        2:
            _3444 <= _3442;
        default:
            _3444 <= _3443;
        endcase
    end
    always @* begin
        case (_3444)
        0:
            _3453 <= _3445;
        1:
            _3453 <= _3446;
        2:
            _3453 <= _3447;
        3:
            _3453 <= _3448;
        4:
            _3453 <= _3449;
        5:
            _3453 <= _3450;
        6:
            _3453 <= _3451;
        default:
            _3453 <= _3452;
        endcase
    end
    assign _3455 = { _3453,
                     _3454 };
    always @* begin
        case (_1721)
        0:
            _3458 <= _1187;
        1:
            _3458 <= _3455;
        2:
            _3458 <= _3457;
        default:
            _3458 <= _1187;
        endcase
    end
    assign _3459 = _1707 ? _3458 : _1187;
    assign _147 = _3459;
    always @(posedge _316) begin
        if (_314)
            _1187 <= _761;
        else
            _1187 <= _147;
    end
    assign _3437 = _876 & f_eng_push;
    assign _3463 = _3437 ? _876 : _1826;
    assign _3431 = ~ _876;
    assign _3432 = _3431 & f_eng_push;
    assign _3461 = _3432 ? _1828 : _876;
    assign _1718 = _1273[97:96];
    assign _1717 = _1267[97:96];
    assign _1716 = _1261[97:96];
    assign _1715 = _903[97:96];
    always @* begin
        case (f_winner)
        0:
            _1719 <= _1715;
        1:
            _1719 <= _1716;
        2:
            _1719 <= _1717;
        default:
            _1719 <= _1718;
        endcase
    end
    assign _1721 = _887 ? _2698 : _1719;
    assign _1723 = _1721 == _1970;
    assign _1724 = _1707 & _1723;
    always @(posedge _316) begin
        if (_314)
            f_eng_push <= _1826;
        else
            f_eng_push <= _1724;
    end
    assign _1733 = _876 | f_eng_push;
    assign _1730 = _774 | _841;
    assign _1731 = ~ _1730;
    assign _1729 = ~ _741;
    assign _1732 = _1729 & _1731;
    assign _1734 = _1732 & _1733;
    assign _3464 = _1734 ? _3463 : _3461;
    assign _148 = _3464;
    always @(posedge _316) begin
        if (_314)
            _876 <= _1826;
        else
            _876 <= _148;
    end
    assign _3470 = _876 ? _3435 : _1187;
    assign _3428 = _774 & _841;
    assign _3468 = _3428 ? _774 : _1826;
    assign _839 = ~ _805;
    assign _833 = g_bitpos + _488;
    assign _828 = ~ _627;
    assign g_tx_bit_0 = _818 & _826;
    assign _829 = g_tx_bit_0 & _828;
    assign _830 = _829 & g_data_left;
    assign _831 = _799 | _830;
    assign _834 = _831 ? _833 : g_bitpos;
    assign _836 = _834 == _458;
    assign _837 = ~ _836;
    assign _808 = _807 & _214;
    assign _838 = _808 & _837;
    assign _840 = _838 & _839;
    assign _804 = g_bitpos == _2479;
    assign _805 = _799 & _804;
    assign _841 = _805 | _840;
    assign _3412 = ~ _774;
    assign _3413 = _3412 & _841;
    assign _3466 = _3413 ? _1828 : _774;
    assign _3469 = _845 ? _3468 : _3466;
    assign _149 = _3469;
    always @(posedge _316) begin
        if (_314)
            _774 <= _1826;
        else
            _774 <= _149;
    end
    assign _844 = _774 | _841;
    assign _843 = ~ _741;
    assign _845 = _843 & _844;
    assign _3472 = _845 ? _3471 : _3470;
    assign _3480 = _741 ? _3479 : _3472;
    assign _150 = _3480;
    assign _151 = _150;
    assign _153 = host_tx_data;
    assign _3181 = _280 ? _151 : _153;
    always @(posedge _316) begin
        if (_314)
            _3195 <= _761;
        else
            if (_3194)
                _3195 <= _3181;
    end
    assign _3869 = _3180 + _1983;
    assign _3866 = ~ _1190;
    assign _1821 = ~ _1190;
    assign _809 = ~ _214;
    assign _3856 = ~ _212;
    assign _3857 = _214 & _3856;
    assign _3860 = _3857 ? _2054 : _2055;
    assign _3849 = ~ _826;
    assign _3850 = _818 & _3849;
    assign _3851 = _651 | _3850;
    assign _3852 = _3851 | _3841;
    assign _3854 = _3852 ? _2055 : _3848;
    assign _3835 = g_run + _488;
    assign _3832 = g_run + _488;
    assign _3828 = vdd == g_last;
    assign _3826 = g_run == _458;
    assign _3827 = ~ _3826;
    assign _3829 = _3827 & _3828;
    assign _3833 = _3829 ? _3832 : _488;
    assign _3824 = _192 == _2055;
    assign _3836 = _3824 ? _3835 : _3833;
    assign _3837 = _3836 == _156;
    assign _3818 = g_run + _488;
    assign _3814 = gnd == g_last;
    assign _3812 = g_run == _458;
    assign _3813 = ~ _3812;
    assign _3815 = _3813 & _3814;
    assign _3819 = _3815 ? _3818 : _488;
    assign _3810 = _192 == _2055;
    assign _3821 = _3810 ? _458 : _3819;
    assign _3822 = _3821 == _156;
    assign _3838 = _633 ? _3837 : _3822;
    assign _3839 = _622 & _3838;
    assign _3840 = ~ _3839;
    assign _3806 = g_left == _3051;
    assign _3804 = g_left == _3170;
    assign _3807 = _3028 ? _3806 : _3804;
    assign _3799 = g_cnt + _4539;
    assign _3800 = _3799 == _788;
    assign _3797 = g_cnt == _788;
    assign _3801 = _790 ? _3800 : _3797;
    assign _3795 = ~ _642;
    assign _3796 = _597 & _3795;
    assign _3802 = _3796 & _3801;
    assign _3808 = _3802 & _3807;
    assign _3841 = _3808 & _3840;
    assign _3843 = _3841 ? _1970 : _3794;
    assign _3845 = _642 ? _2698 : _3843;
    assign _3791 = _826 ? _3789 : _1970;
    assign _3787 = _526 & _524;
    assign _3789 = _3787 ? _2055 : g_mode;
    assign _3792 = _818 ? _3791 : _3789;
    assign _3508 = _826 ? _3507 : _3483;
    assign _3509 = _818 ? _3508 : _3483;
    assign _154 = _3509;
    always @(posedge _316) begin
        if (_314)
            _3483 <= _1826;
        else
            _3483 <= _154;
    end
    assign _3717 = ~ _3507;
    assign _3715 = ~ f_lane1_out;
    assign _3716 = _3507 ? f_lane1_out : _3715;
    always @* begin
        case (_208)
        0:
            _3718 <= _3507;
        1:
            _3718 <= _3716;
        2:
            _3718 <= _3717;
        default:
            _3718 <= _3507;
        endcase
    end
    assign _156 = host_lane1_stuff_len;
    assign _3699 = g_run + _488;
    assign _3700 = _633 ? _3699 : _458;
    assign _3695 = g_run + _488;
    assign _3691 = _633 == g_last;
    assign _3689 = g_run == _458;
    assign _3690 = ~ _3689;
    assign _3692 = _3690 & _3691;
    assign _3696 = _3692 ? _3695 : _488;
    assign _3687 = _192 == _2055;
    assign _3701 = _3687 ? _3700 : _3696;
    assign _3702 = _642 ? _3685 : _3701;
    assign _3681 = g_run + _488;
    assign _3682 = _3507 ? _3681 : _458;
    assign _3677 = g_run + _488;
    assign _3504 = _3496[7:7];
    assign _3503 = _3496[6:6];
    assign _3502 = _3496[5:5];
    assign _3501 = _3496[4:4];
    assign _3500 = _3496[3:3];
    assign _3499 = _3496[2:2];
    assign _3498 = _3496[1:1];
    assign _3494 = _3486[7:7];
    assign _3493 = _3486[6:6];
    assign _3492 = _3486[5:5];
    assign _3491 = _3486[4:4];
    assign _3490 = _3486[3:3];
    assign _3489 = _3486[2:2];
    assign _3488 = _3486[1:1];
    assign _3485 = _1190 ? _763 : _3382;
    assign _3422 = g_byte[7:1];
    assign _3423 = { _633,
                     _3422 };
    assign _3420 = g_byte[6:0];
    assign _3421 = { _3420,
                     _633 };
    assign _3424 = _159 ? _3423 : _3421;
    assign _3514 = _799 ? _3424 : _3513;
    assign _3515 = _790 ? _3514 : _3513;
    assign _3516 = _775 ? _3515 : _3513;
    assign _3517 = _642 ? _3513 : _3516;
    assign _3510 = g_data_left ? _3486 : g_byte;
    assign _3511 = _627 ? g_byte : _3510;
    assign _3512 = _826 ? _3511 : g_byte;
    assign _3513 = _818 ? _3512 : g_byte;
    assign _3518 = _597 ? _3517 : _3513;
    assign _157 = _3518;
    always @(posedge _316) begin
        if (_314)
            g_byte <= _761;
        else
            g_byte <= _157;
    end
    assign _1818 = g_bitpos == _458;
    assign _1815 = ~ _627;
    assign _1816 = _1815 & g_data_left;
    assign _1819 = _1816 & _1818;
    assign _3486 = _1819 ? _3485 : g_byte;
    assign _3487 = _3486[0:0];
    assign _3495 = { _3487,
                     _3488,
                     _3489,
                     _3490,
                     _3491,
                     _3492,
                     _3493,
                     _3494 };
    assign _159 = host_lane1_lsb_first;
    assign _3496 = _159 ? _3486 : _3495;
    assign _3497 = _3496[0:0];
    assign _3526 = g_bitpos + _488;
    assign _795 = g_cnt[5:0];
    assign _796 = _795 < _178;
    assign _797 = ~ _796;
    assign _791 = g_cnt[15:6];
    assign _793 = _791 == _2022;
    assign _794 = ~ _793;
    assign _798 = _794 | _797;
    assign _799 = _790 & _798;
    assign _3527 = _799 ? _3526 : _3524;
    assign _3528 = _790 ? _3527 : _3524;
    assign _3529 = _775 ? _3528 : _3524;
    assign _3530 = _642 ? _3524 : _3529;
    assign _3520 = g_bitpos + _488;
    assign _3521 = g_data_left ? _3520 : g_bitpos;
    assign _3522 = _627 ? g_bitpos : _3521;
    assign _3523 = _826 ? _3522 : g_bitpos;
    assign _3524 = _818 ? _3523 : g_bitpos;
    assign _3531 = _597 ? _3530 : _3524;
    assign _3533 = _499 ? _458 : _3531;
    assign _160 = _3533;
    always @(posedge _316) begin
        if (_314)
            g_bitpos <= _458;
        else
            g_bitpos <= _160;
    end
    always @* begin
        case (g_bitpos)
        0:
            _3505 <= _3497;
        1:
            _3505 <= _3498;
        2:
            _3505 <= _3499;
        3:
            _3505 <= _3500;
        4:
            _3505 <= _3501;
        5:
            _3505 <= _3502;
        6:
            _3505 <= _3503;
        default:
            _3505 <= _3504;
        endcase
    end
    assign _162 = host_lane1_crc_inv;
    assign _164 = host_lane1_init;
    assign _3586 = g_crc[30:0];
    assign _3588 = { _3586,
                     _1826 };
    assign _3579 = g_crc[31:31];
    assign _3580 = _633 ^ _3579;
    assign _3582 = _3580 ? _169 : _2098;
    assign _3576 = g_crc[30:0];
    assign _3578 = { _3576,
                     _1826 };
    assign _3583 = _3578 ^ _3582;
    assign _3572 = g_cnt[5:0];
    assign _3573 = _3572 < _180;
    assign _3574 = ~ _3573;
    assign _3567 = g_cnt[15:6];
    assign _3569 = _3567 == _2022;
    assign _3570 = ~ _3569;
    assign _3566 = ~ _182;
    assign _3571 = _3566 | _3570;
    assign _3575 = _3571 | _3574;
    assign _3584 = _3575 ? _3583 : _3565;
    assign _3585 = _790 ? _3584 : _3565;
    assign _166 = host_lane1_crc_width;
    assign _3543 = g_left - _3051;
    assign _3544 = _3028 ? _3543 : _3541;
    assign _3545 = _775 ? _3544 : _3541;
    assign _3546 = _642 ? _3541 : _3545;
    assign _3537 = g_left - _3051;
    assign _3538 = g_data_left ? g_left : _3537;
    assign _3539 = _627 ? g_left : _3538;
    assign _3540 = _826 ? _3539 : g_left;
    assign _3541 = _818 ? _3540 : g_left;
    assign _3547 = _597 ? _3546 : _3541;
    assign _3548 = _3535 ? _166 : _3547;
    assign _3550 = _499 ? _3170 : _3548;
    assign _167 = _3550;
    always @(posedge _316) begin
        if (_314)
            g_left <= _3170;
        else
            g_left <= _167;
    end
    assign _824 = g_left == _3170;
    assign _825 = ~ _824;
    assign _3026 = ~ g_data_left;
    assign _3025 = _597 & _775;
    assign _3027 = _3025 & _3026;
    assign _3028 = _3027 & _825;
    assign _3589 = _3028 ? _3588 : _3585;
    assign _3590 = _775 ? _3589 : _3565;
    assign _3591 = _642 ? _3565 : _3590;
    assign _169 = host_lane1_poly;
    assign _3557 = g_crc[31:31];
    assign _3558 = _3507 ^ _3557;
    assign _3560 = _3558 ? _169 : _2098;
    assign _3554 = g_crc[30:0];
    assign _3556 = { _3554,
                     _1826 };
    assign _3561 = _3556 ^ _3560;
    assign _3551 = g_crc[30:0];
    assign _3553 = { _3551,
                     _1826 };
    assign _3562 = g_data_left ? _3561 : _3553;
    assign _3563 = _627 ? g_crc : _3562;
    assign _3564 = _826 ? _3563 : g_crc;
    assign _3565 = _818 ? _3564 : g_crc;
    assign _3592 = _597 ? _3591 : _3565;
    assign _3593 = _499 ? _164 : _3592;
    assign _3595 = _497 ? _2098 : _3593;
    assign _170 = _3595;
    always @(posedge _316) begin
        if (_314)
            g_crc <= _2098;
        else
            g_crc <= _170;
    end
    assign _3032 = g_crc[31:31];
    assign _3033 = _3032 ^ _162;
    assign _3611 = _3610 ? _3608 : g_lim;
    assign _3612 = g_len_cap ? _3611 : g_lim;
    assign _171 = _3612;
    always @(posedge _316) begin
        if (_314)
            g_lim <= _761;
        else
            g_lim <= _171;
    end
    assign _787 = { _761,
                    g_lim };
    assign _173 = host_lane1_frame_bits;
    assign _3006 = g_sr[14:0];
    assign _3007 = { _3006,
                     _633 };
    assign _3613 = _775 ? _3007 : g_sr;
    assign _3614 = _642 ? g_sr : _3613;
    assign _3615 = _597 ? _3614 : g_sr;
    assign _3617 = _499 ? _1689 : _3615;
    assign _174 = _3617;
    always @(posedge _316) begin
        if (_314)
            g_sr <= _1689;
        else
            g_sr <= _174;
    end
    assign _3603 = g_sr[3:0];
    assign _176 = host_lane1_len_max;
    assign _3604 = _176 < _3603;
    assign _3605 = _3604 ? _176 : _3603;
    assign _3607 = { _1826,
                     _3605,
                     _458 };
    assign _178 = host_lane1_skip;
    assign _3601 = { _2698,
                     _178 };
    assign _3608 = _3601 + _3607;
    assign _3609 = { _761,
                     _3608 };
    assign _3610 = _3609 < _173;
    assign _3638 = _3610 ? _1828 : g_len_known;
    assign _180 = host_lane1_len_pos;
    assign _3624 = g_cnt[5:0];
    assign _3625 = _3624 == _180;
    assign _3620 = g_cnt[15:6];
    assign _3622 = _3620 == _2022;
    assign _182 = host_lane1_crc_resid;
    assign _3618 = ~ _182;
    assign _184 = host_lane1_len_en;
    assign _3619 = _184 & _3618;
    assign _3623 = _3619 & _3622;
    assign _3626 = _3623 & _3625;
    assign _3628 = _3626 ? _1828 : g_len_cap;
    assign _3629 = _790 ? _3628 : g_len_cap;
    assign _3630 = _775 ? _3629 : g_len_cap;
    assign _3631 = _642 ? g_len_cap : _3630;
    assign _3632 = _597 ? _3631 : g_len_cap;
    assign _3634 = g_len_cap ? _1826 : _3632;
    assign _3636 = _499 ? _1826 : _3634;
    assign _185 = _3636;
    always @(posedge _316) begin
        if (_314)
            g_len_cap <= _1826;
        else
            g_len_cap <= _185;
    end
    assign _3639 = g_len_cap ? _3638 : g_len_known;
    assign _3641 = _499 ? _1826 : _3639;
    assign _186 = _3641;
    always @(posedge _316) begin
        if (_314)
            g_len_known <= _1826;
        else
            g_len_known <= _186;
    end
    assign _788 = g_len_known ? _787 : _173;
    assign _3661 = g_cnt + _4539;
    assign _776 = _597 & _775;
    assign _790 = _776 & g_data_left;
    assign _3662 = _790 ? _3661 : _3659;
    assign _775 = ~ _627;
    assign _3663 = _775 ? _3662 : _3659;
    assign _3644 = _642 ? _3643 : _633;
    assign _3642 = _826 ? _3507 : g_last;
    assign _3643 = _818 ? _3642 : g_last;
    assign _3645 = _597 ? _3644 : _3643;
    assign _3647 = _499 ? _1828 : _3645;
    assign _187 = _3647;
    always @(posedge _316) begin
        if (_314)
            g_last <= vdd;
        else
            g_last <= _187;
    end
    assign _638 = ~ g_last;
    assign _635 = _192 == _2054;
    assign _639 = _635 ? _638 : gnd;
    assign _3649 = _208 == _2054;
    assign _3650 = _3649 ? _517 : g_prev;
    assign _3651 = _597 ? _3650 : g_prev;
    assign _3653 = _499 ? _1828 : _3651;
    assign _188 = _3653;
    always @(posedge _316) begin
        if (_314)
            g_prev <= vdd;
        else
            g_prev <= _188;
    end
    assign _632 = _517 == g_prev;
    assign _629 = _208 == _2054;
    assign _633 = _629 ? _632 : _517;
    assign _640 = _633 == _639;
    assign _641 = ~ _640;
    assign _642 = _627 & _641;
    assign _3664 = _642 ? _3659 : _3663;
    assign _3655 = g_cnt + _4539;
    assign _3656 = g_data_left ? _3655 : g_cnt;
    assign _3657 = _627 ? g_cnt : _3656;
    assign _3658 = _826 ? _3657 : g_cnt;
    assign _3659 = _818 ? _3658 : g_cnt;
    assign _3665 = _597 ? _3664 : _3659;
    assign _3667 = _499 ? _1689 : _3665;
    assign _189 = _3667;
    always @(posedge _316) begin
        if (_314)
            g_cnt <= _1689;
        else
            g_cnt <= _189;
    end
    assign g_data_left = g_cnt < _788;
    assign _3506 = g_data_left ? _3505 : _3033;
    assign _3507 = _627 ? _639 : _3506;
    assign _3673 = _3507 == g_last;
    assign _3671 = g_run == _458;
    assign _3672 = ~ _3671;
    assign _3674 = _3672 & _3673;
    assign _3678 = _3674 ? _3677 : _488;
    assign _3669 = _192 == _2055;
    assign _3683 = _3669 ? _3682 : _3678;
    assign _3684 = _826 ? _3683 : g_run;
    assign _3685 = _818 ? _3684 : g_run;
    assign _3703 = _597 ? _3702 : _3685;
    assign _3705 = _499 ? _458 : _3703;
    assign _190 = _3705;
    always @(posedge _316) begin
        if (_314)
            g_run <= _458;
        else
            g_run <= _190;
    end
    assign _626 = g_run == _156;
    assign _192 = host_lane1_stuff;
    assign _621 = _192 == _2698;
    assign _622 = ~ _621;
    assign _627 = _622 & _626;
    assign _819 = _627 | g_data_left;
    assign _826 = _819 | _825;
    assign _3719 = _826 ? _3718 : _1828;
    assign _3720 = _818 ? _3719 : f_lane1_out;
    assign _814 = _570 == _1689;
    assign _812 = _535 == _1689;
    assign _815 = _563 ? _814 : _812;
    assign _816 = _531 ? vdd : _815;
    assign _817 = _212 ? _595 : _816;
    assign _3712 = ~ _817;
    assign _3709 = _208 == _2055;
    assign _3706 = ~ _214;
    assign _3707 = _504 & _3706;
    assign _3710 = _3707 & _3709;
    assign _3711 = _3710 & _596;
    assign _3713 = _3711 & _3712;
    assign _3721 = _3713 ? _3483 : _3720;
    assign _3723 = _612 ? _1828 : _3721;
    assign _3725 = _807 ? _1828 : _3723;
    assign _3727 = _499 ? _1828 : _3725;
    assign _3729 = _497 ? _1828 : _3727;
    assign _193 = _3729;
    always @(posedge _316) begin
        if (_314)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _193;
    end
    assign _610 = _517 == f_lane1_out;
    assign _611 = ~ _610;
    assign _604 = _208 == _2055;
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
    assign _3794 = _612 ? _2698 : _3792;
    assign _593 = ~ _587;
    assign _594 = _590 & _593;
    always @(posedge _316) begin
        if (_314)
            _590 <= _1826;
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
            _587 <= _1826;
        else
            _587 <= _584;
    end
    assign _592 = _587 & _591;
    assign _199 = host_lane1_clk_edge;
    assign _595 = _199 ? _594 : _592;
    assign _574 = _559 == _1689;
    assign _571 = _570 == _559;
    assign _564 = _535 == _559;
    assign _562 = ~ _526;
    assign _553 = _201[15:2];
    assign _554 = { _2698,
                    _553 };
    assign _550 = _201[15:1];
    assign _551 = { _1826,
                    _550 };
    assign _555 = _551 + _554;
    assign _547 = _201[15:1];
    assign _548 = { _1826,
                    _547 };
    assign _545 = _214 & _528;
    assign _556 = _545 ? _555 : _548;
    always @(posedge _316) begin
        if (_314)
            _559 <= _1689;
        else
            _559 <= _556;
    end
    assign _560 = _535 < _559;
    assign _537 = _201[15:2];
    assign _538 = { _2698,
                    _537 };
    always @(posedge _316) begin
        if (_314)
            _541 <= _1689;
        else
            _541 <= _538;
    end
    assign _3775 = ~ _526;
    assign _3776 = _561 & _3775;
    assign _3777 = _3776 ? _570 : _535;
    assign _3779 = _531 ? _1689 : _3777;
    assign _3781 = _3779 + _4539;
    assign _3759 = _3753 == _1646;
    assign _566 = _201[15:1];
    assign _567 = { _1826,
                    _566 };
    always @(posedge _316) begin
        if (_314)
            _570 <= _1689;
        else
            _570 <= _567;
    end
    assign _3755 = { gnd,
                     _570 };
    assign _3756 = _3755 == _3753;
    assign _3749 = { gnd,
                     _201 };
    always @(posedge _316) begin
        if (_314)
            _3752 <= _1646;
        else
            _3752 <= _3749;
    end
    assign _3744 = 17'b00000000000000001;
    assign _201 = host_lane1_div_int;
    assign _3743 = { gnd,
                     _201 };
    assign _3745 = _3743 - _3744;
    always @(posedge _316) begin
        if (_314)
            _3748 <= _1646;
        else
            _3748 <= _3745;
    end
    assign _203 = host_lane1_div_frac;
    assign _3763 = { gnd,
                     _203 };
    assign _3765 = _3764[7:0];
    assign _3766 = _3761 ? _3765 : _3737;
    assign _3767 = _3734 ? _3766 : _3737;
    assign _3769 = _499 ? _761 : _3767;
    assign _204 = _3769;
    always @(posedge _316) begin
        if (_314)
            _3737 <= _761;
        else
            _3737 <= _204;
    end
    assign _3762 = { gnd,
                     _3737 };
    assign _3764 = _3762 + _3763;
    assign _3770 = _3764[8:8];
    assign _3771 = _3761 ? _3770 : _3742;
    assign _3772 = _3734 ? _3771 : _3742;
    assign _3774 = _499 ? _1826 : _3772;
    assign _205 = _3774;
    always @(posedge _316) begin
        if (_314)
            _3742 <= _1826;
        else
            _3742 <= _205;
    end
    assign _3753 = _3742 ? _3752 : _3748;
    assign _3739 = { gnd,
                     _535 };
    assign _3754 = _3739 == _3753;
    assign _3757 = _563 ? _3756 : _3754;
    assign _3760 = _531 ? _3759 : _3757;
    assign _3738 = ~ _212;
    assign _3761 = _3738 & _3760;
    assign _3783 = _3761 ? _1689 : _3781;
    assign _3733 = ~ _212;
    assign _3731 = _526 & _524;
    assign _651 = g_mode == _1970;
    assign _3730 = _504 | _651;
    assign _3732 = _3730 | _3731;
    assign _3734 = _3732 & _3733;
    assign _3784 = _3734 ? _3783 : _535;
    assign _3786 = _499 ? _1689 : _3784;
    assign _206 = _3786;
    always @(posedge _316) begin
        if (_314)
            _535 <= _1689;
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
    assign _528 = _208 == _2055;
    assign _529 = ~ _528;
    assign _526 = g_mode == _2054;
    assign _530 = _526 | _529;
    assign _523 = ~ _212;
    always @(posedge _316) begin
        if (_314)
            _520 <= _1826;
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
            _517 <= _1826;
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
    assign _3846 = _597 ? _3845 : _3794;
    assign _807 = _276 == _1872;
    assign _3848 = _807 ? _2698 : _3846;
    assign _3535 = _276 == _2479;
    assign _3855 = _3535 ? _3854 : _3848;
    assign _499 = _276 == _1873;
    assign _3861 = _499 ? _3860 : _3855;
    assign _496 = _276 == _461;
    assign _497 = _496 | _323;
    assign _3863 = _497 ? _2698 : _3861;
    assign _215 = _3863;
    always @(posedge _316) begin
        if (_314)
            g_mode <= _2698;
        else
            g_mode <= _215;
    end
    assign _504 = g_mode == _2055;
    assign _810 = _504 & _809;
    assign _818 = _810 & _817;
    assign _1820 = _818 & _1819;
    assign _1822 = _1820 & _1821;
    assign _1813 = ~ _1190;
    assign _1812 = _718 & _1811;
    assign _1814 = _1812 & _1813;
    assign _1823 = _1814 | _1822;
    assign _1804 = _1800 == _2055;
    assign _1802 = _1800 == _2054;
    assign _1805 = _1802 | _1804;
    assign _3864 = _1707 & _1805;
    assign _3865 = _3864 | _1823;
    assign _216 = _3865;
    assign _3867 = _216 & _3866;
    assign _3870 = _3867 ? _3869 : _3180;
    assign _217 = _3870;
    always @(posedge _316) begin
        if (_314)
            _3180 <= _1981;
        else
            _3180 <= _217;
    end
    always @* begin
        case (_3180)
        0:
            _3382 <= _3195;
        1:
            _3382 <= _3201;
        2:
            _3382 <= _3207;
        3:
            _3382 <= _3213;
        4:
            _3382 <= _3219;
        5:
            _3382 <= _3225;
        6:
            _3382 <= _3231;
        7:
            _3382 <= _3237;
        8:
            _3382 <= _3243;
        9:
            _3382 <= _3249;
        10:
            _3382 <= _3255;
        11:
            _3382 <= _3261;
        12:
            _3382 <= _3267;
        13:
            _3382 <= _3273;
        14:
            _3382 <= _3279;
        15:
            _3382 <= _3285;
        16:
            _3382 <= _3291;
        17:
            _3382 <= _3297;
        18:
            _3382 <= _3303;
        19:
            _3382 <= _3309;
        20:
            _3382 <= _3315;
        21:
            _3382 <= _3321;
        22:
            _3382 <= _3327;
        23:
            _3382 <= _3333;
        24:
            _3382 <= _3339;
        25:
            _3382 <= _3345;
        26:
            _3382 <= _3351;
        27:
            _3382 <= _3357;
        28:
            _3382 <= _3363;
        29:
            _3382 <= _3369;
        30:
            _3382 <= _3375;
        default:
            _3382 <= _3381;
        endcase
    end
    assign _3384 = _1190 ? _763 : _3382;
    assign _3475 = g_byte_0[7:1];
    assign _3476 = { _477,
                     _3475 };
    assign _3473 = g_byte_0[6:0];
    assign _3474 = { _3473,
                     _477 };
    assign _3477 = _220 ? _3476 : _3474;
    assign _3875 = _699 ? _3477 : _3874;
    assign _3876 = _690 ? _3875 : _3874;
    assign _3877 = _675 ? _3876 : _3874;
    assign _3878 = _487 ? _3874 : _3877;
    assign _3871 = g_data_left_0 ? _3385 : g_byte_0;
    assign _3872 = _471 ? g_byte_0 : _3871;
    assign _3873 = _726 ? _3872 : g_byte_0;
    assign _3874 = _718 ? _3873 : g_byte_0;
    assign _3879 = _441 ? _3878 : _3874;
    assign _218 = _3879;
    always @(posedge _316) begin
        if (_314)
            g_byte_0 <= _761;
        else
            g_byte_0 <= _218;
    end
    assign _1810 = g_bitpos_0 == _458;
    assign _1807 = ~ _471;
    assign _1808 = _1807 & g_data_left_0;
    assign _1811 = _1808 & _1810;
    assign _3385 = _1811 ? _3384 : g_byte_0;
    assign _3386 = _3385[0:0];
    assign _3394 = { _3386,
                     _3387,
                     _3388,
                     _3389,
                     _3390,
                     _3391,
                     _3392,
                     _3393 };
    assign _220 = host_lane0_lsb_first;
    assign _3395 = _220 ? _3385 : _3394;
    assign _3396 = _3395[0:0];
    assign _3887 = g_bitpos_0 + _488;
    assign _3888 = _699 ? _3887 : _3885;
    assign _3889 = _690 ? _3888 : _3885;
    assign _3890 = _675 ? _3889 : _3885;
    assign _3891 = _487 ? _3885 : _3890;
    assign _3881 = g_bitpos_0 + _488;
    assign _3882 = g_data_left_0 ? _3881 : g_bitpos_0;
    assign _3883 = _471 ? g_bitpos_0 : _3882;
    assign _3884 = _726 ? _3883 : g_bitpos_0;
    assign _3885 = _718 ? _3884 : g_bitpos_0;
    assign _3892 = _441 ? _3891 : _3885;
    assign _3894 = _339 ? _458 : _3892;
    assign _221 = _3894;
    always @(posedge _316) begin
        if (_314)
            g_bitpos_0 <= _458;
        else
            g_bitpos_0 <= _221;
    end
    always @* begin
        case (g_bitpos_0)
        0:
            _3404 <= _3396;
        1:
            _3404 <= _3397;
        2:
            _3404 <= _3398;
        3:
            _3404 <= _3399;
        4:
            _3404 <= _3400;
        5:
            _3404 <= _3401;
        6:
            _3404 <= _3402;
        default:
            _3404 <= _3403;
        endcase
    end
    assign _223 = host_lane0_crc_inv;
    assign _225 = host_lane0_init;
    assign _3947 = g_crc_0[30:0];
    assign _3949 = { _3947,
                     _1826 };
    assign _3940 = g_crc_0[31:31];
    assign _3941 = _477 ^ _3940;
    assign _3943 = _3941 ? _230 : _2098;
    assign _3937 = g_crc_0[30:0];
    assign _3939 = { _3937,
                     _1826 };
    assign _3944 = _3939 ^ _3943;
    assign _3933 = g_cnt_0[5:0];
    assign _3934 = _3933 < _241;
    assign _3935 = ~ _3934;
    assign _3928 = g_cnt_0[15:6];
    assign _3930 = _3928 == _2022;
    assign _3931 = ~ _3930;
    assign _3927 = ~ _243;
    assign _3932 = _3927 | _3931;
    assign _3936 = _3932 | _3935;
    assign _3945 = _3936 ? _3944 : _3926;
    assign _3946 = _690 ? _3945 : _3926;
    assign _227 = host_lane0_crc_width;
    assign _3904 = g_left_0 - _3051;
    assign _3905 = _3104 ? _3904 : _3902;
    assign _3906 = _675 ? _3905 : _3902;
    assign _3907 = _487 ? _3902 : _3906;
    assign _3898 = g_left_0 - _3051;
    assign _3899 = g_data_left_0 ? g_left_0 : _3898;
    assign _3900 = _471 ? g_left_0 : _3899;
    assign _3901 = _726 ? _3900 : g_left_0;
    assign _3902 = _718 ? _3901 : g_left_0;
    assign _3908 = _441 ? _3907 : _3902;
    assign _3909 = _3896 ? _227 : _3908;
    assign _3911 = _339 ? _3170 : _3909;
    assign _228 = _3911;
    always @(posedge _316) begin
        if (_314)
            g_left_0 <= _3170;
        else
            g_left_0 <= _228;
    end
    assign _724 = g_left_0 == _3170;
    assign _725 = ~ _724;
    assign _3102 = ~ g_data_left_0;
    assign _3101 = _441 & _675;
    assign _3103 = _3101 & _3102;
    assign _3104 = _3103 & _725;
    assign _3950 = _3104 ? _3949 : _3946;
    assign _3951 = _675 ? _3950 : _3926;
    assign _3952 = _487 ? _3926 : _3951;
    assign _230 = host_lane0_poly;
    assign _3918 = g_crc_0[31:31];
    assign _3919 = _3406 ^ _3918;
    assign _3921 = _3919 ? _230 : _2098;
    assign _3915 = g_crc_0[30:0];
    assign _3917 = { _3915,
                     _1826 };
    assign _3922 = _3917 ^ _3921;
    assign _3912 = g_crc_0[30:0];
    assign _3914 = { _3912,
                     _1826 };
    assign _3923 = g_data_left_0 ? _3922 : _3914;
    assign _3924 = _471 ? g_crc_0 : _3923;
    assign _3925 = _726 ? _3924 : g_crc_0;
    assign _3926 = _718 ? _3925 : g_crc_0;
    assign _3953 = _441 ? _3952 : _3926;
    assign _3954 = _339 ? _225 : _3953;
    assign _3956 = _337 ? _2098 : _3954;
    assign _231 = _3956;
    always @(posedge _316) begin
        if (_314)
            g_crc_0 <= _2098;
        else
            g_crc_0 <= _231;
    end
    assign _3108 = g_crc_0[31:31];
    assign _3109 = _3108 ^ _223;
    assign _3972 = _3971 ? _3969 : g_lim_0;
    assign _3973 = g_len_cap_0 ? _3972 : g_lim_0;
    assign _232 = _3973;
    always @(posedge _316) begin
        if (_314)
            g_lim_0 <= _761;
        else
            g_lim_0 <= _232;
    end
    assign _687 = { _761,
                    g_lim_0 };
    assign _234 = host_lane0_frame_bits;
    assign _3082 = g_sr_0[14:0];
    assign _3083 = { _3082,
                     _477 };
    assign _3974 = _675 ? _3083 : g_sr_0;
    assign _3975 = _487 ? g_sr_0 : _3974;
    assign _3976 = _441 ? _3975 : g_sr_0;
    assign _3978 = _339 ? _1689 : _3976;
    assign _235 = _3978;
    always @(posedge _316) begin
        if (_314)
            g_sr_0 <= _1689;
        else
            g_sr_0 <= _235;
    end
    assign _3964 = g_sr_0[3:0];
    assign _237 = host_lane0_len_max;
    assign _3965 = _237 < _3964;
    assign _3966 = _3965 ? _237 : _3964;
    assign _3968 = { _1826,
                     _3966,
                     _458 };
    assign _239 = host_lane0_skip;
    assign _3962 = { _2698,
                     _239 };
    assign _3969 = _3962 + _3968;
    assign _3970 = { _761,
                     _3969 };
    assign _3971 = _3970 < _234;
    assign _3999 = _3971 ? _1828 : g_len_known_0;
    assign _241 = host_lane0_len_pos;
    assign _3985 = g_cnt_0[5:0];
    assign _3986 = _3985 == _241;
    assign _3981 = g_cnt_0[15:6];
    assign _3983 = _3981 == _2022;
    assign _243 = host_lane0_crc_resid;
    assign _3979 = ~ _243;
    assign _245 = host_lane0_len_en;
    assign _3980 = _245 & _3979;
    assign _3984 = _3980 & _3983;
    assign _3987 = _3984 & _3986;
    assign _3989 = _3987 ? _1828 : g_len_cap_0;
    assign _3990 = _690 ? _3989 : g_len_cap_0;
    assign _3991 = _675 ? _3990 : g_len_cap_0;
    assign _3992 = _487 ? g_len_cap_0 : _3991;
    assign _3993 = _441 ? _3992 : g_len_cap_0;
    assign _3995 = g_len_cap_0 ? _1826 : _3993;
    assign _3997 = _339 ? _1826 : _3995;
    assign _246 = _3997;
    always @(posedge _316) begin
        if (_314)
            g_len_cap_0 <= _1826;
        else
            g_len_cap_0 <= _246;
    end
    assign _4000 = g_len_cap_0 ? _3999 : g_len_known_0;
    assign _4002 = _339 ? _1826 : _4000;
    assign _247 = _4002;
    always @(posedge _316) begin
        if (_314)
            g_len_known_0 <= _1826;
        else
            g_len_known_0 <= _247;
    end
    assign _688 = g_len_known_0 ? _687 : _234;
    assign _4022 = g_cnt_0 + _4539;
    assign _4023 = _690 ? _4022 : _4020;
    assign _675 = ~ _471;
    assign _4024 = _675 ? _4023 : _4020;
    assign _4005 = _487 ? _4004 : _477;
    assign _4003 = _726 ? _3406 : g_last_0;
    assign _4004 = _718 ? _4003 : g_last_0;
    assign _4006 = _441 ? _4005 : _4004;
    assign _4008 = _339 ? _1828 : _4006;
    assign _248 = _4008;
    always @(posedge _316) begin
        if (_314)
            g_last_0 <= vdd;
        else
            g_last_0 <= _248;
    end
    assign _483 = ~ g_last_0;
    assign _479 = _253 == _2054;
    assign _484 = _479 ? _483 : gnd;
    assign _4010 = _269 == _2054;
    assign _4011 = _4010 ? _361 : g_prev_0;
    assign _4012 = _441 ? _4011 : g_prev_0;
    assign _4014 = _339 ? _1828 : _4012;
    assign _249 = _4014;
    always @(posedge _316) begin
        if (_314)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _249;
    end
    assign _476 = _361 == g_prev_0;
    assign _473 = _269 == _2054;
    assign _477 = _473 ? _476 : _361;
    assign _485 = _477 == _484;
    assign _486 = ~ _485;
    assign _487 = _471 & _486;
    assign _4025 = _487 ? _4020 : _4024;
    assign _4016 = g_cnt_0 + _4539;
    assign _4017 = g_data_left_0 ? _4016 : g_cnt_0;
    assign _4018 = _471 ? g_cnt_0 : _4017;
    assign _4019 = _726 ? _4018 : g_cnt_0;
    assign _4020 = _718 ? _4019 : g_cnt_0;
    assign _4026 = _441 ? _4025 : _4020;
    assign _4028 = _339 ? _1689 : _4026;
    assign _250 = _4028;
    always @(posedge _316) begin
        if (_314)
            g_cnt_0 <= _1689;
        else
            g_cnt_0 <= _250;
    end
    assign g_data_left_0 = g_cnt_0 < _688;
    assign _3405 = g_data_left_0 ? _3404 : _3109;
    assign _3406 = _471 ? _484 : _3405;
    assign _4034 = _3406 == g_last_0;
    assign _4032 = g_run_0 == _458;
    assign _4033 = ~ _4032;
    assign _4035 = _4033 & _4034;
    assign _4039 = _4035 ? _4038 : _488;
    assign _4030 = _253 == _2055;
    assign _4044 = _4030 ? _4043 : _4039;
    assign _4045 = _726 ? _4044 : g_run_0;
    assign _4046 = _718 ? _4045 : g_run_0;
    assign _4064 = _441 ? _4063 : _4046;
    assign _4066 = _339 ? _458 : _4064;
    assign _251 = _4066;
    always @(posedge _316) begin
        if (_314)
            g_run_0 <= _458;
        else
            g_run_0 <= _251;
    end
    assign _470 = g_run_0 == _143;
    assign _253 = host_lane0_stuff;
    assign _465 = _253 == _2698;
    assign _466 = ~ _465;
    assign _471 = _466 & _470;
    assign _719 = _471 | g_data_left_0;
    assign _726 = _719 | _725;
    assign _4080 = _726 ? _4079 : _1828;
    assign _709 = ~ _275;
    assign _710 = _345 & _709;
    assign _718 = _710 & _717;
    assign _4081 = _718 ? _4080 : f_lane0_out;
    assign _714 = _414 == _1689;
    assign _712 = _379 == _1689;
    assign _715 = _407 ? _714 : _712;
    assign _716 = _375 ? vdd : _715;
    assign _717 = _271 ? _439 : _716;
    assign _4073 = ~ _717;
    assign _4070 = _269 == _2055;
    assign _4067 = ~ _275;
    assign _4068 = _345 & _4067;
    assign _4071 = _4068 & _4070;
    assign _4072 = _4071 & _440;
    assign _4074 = _4072 & _4073;
    assign _4082 = _4074 ? _3174 : _4081;
    assign _4084 = _456 ? _1828 : _4082;
    assign _4086 = _707 ? _1828 : _4084;
    assign _4088 = _339 ? _1828 : _4086;
    assign _4090 = _337 ? _1828 : _4088;
    assign _254 = _4090;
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
            _434 <= _1826;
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
            _431 <= _1826;
        else
            _431 <= _428;
    end
    assign _436 = _431 & _435;
    assign _258 = host_lane0_clk_edge;
    assign _439 = _258 ? _438 : _436;
    assign _418 = _403 == _1689;
    assign _415 = _414 == _403;
    assign _408 = _379 == _403;
    assign _406 = ~ _370;
    assign _397 = _260[15:2];
    assign _398 = { _2698,
                    _397 };
    assign _394 = _260[15:1];
    assign _395 = { _1826,
                    _394 };
    assign _399 = _395 + _398;
    assign _391 = _260[15:1];
    assign _392 = { _1826,
                    _391 };
    assign _389 = _275 & _372;
    assign _400 = _389 ? _399 : _392;
    always @(posedge _316) begin
        if (_314)
            _403 <= _1689;
        else
            _403 <= _400;
    end
    assign _404 = _379 < _403;
    assign _381 = _260[15:2];
    assign _382 = { _2698,
                    _381 };
    always @(posedge _316) begin
        if (_314)
            _385 <= _1689;
        else
            _385 <= _382;
    end
    assign _4136 = ~ _370;
    assign _4137 = _405 & _4136;
    assign _4138 = _4137 ? _414 : _379;
    assign _4140 = _375 ? _1689 : _4138;
    assign _4142 = _4140 + _4539;
    assign _4120 = _4114 == _1646;
    assign _410 = _260[15:1];
    assign _411 = { _1826,
                    _410 };
    always @(posedge _316) begin
        if (_314)
            _414 <= _1689;
        else
            _414 <= _411;
    end
    assign _4116 = { gnd,
                     _414 };
    assign _4117 = _4116 == _4114;
    assign _4110 = { gnd,
                     _260 };
    always @(posedge _316) begin
        if (_314)
            _4113 <= _1646;
        else
            _4113 <= _4110;
    end
    assign _260 = host_lane0_div_int;
    assign _4104 = { gnd,
                     _260 };
    assign _4106 = _4104 - _3744;
    always @(posedge _316) begin
        if (_314)
            _4109 <= _1646;
        else
            _4109 <= _4106;
    end
    assign _262 = host_lane0_div_frac;
    assign _4124 = { gnd,
                     _262 };
    assign _4126 = _4125[7:0];
    assign _4127 = _4122 ? _4126 : _4098;
    assign _4128 = _4095 ? _4127 : _4098;
    assign _4130 = _339 ? _761 : _4128;
    assign _263 = _4130;
    always @(posedge _316) begin
        if (_314)
            _4098 <= _761;
        else
            _4098 <= _263;
    end
    assign _4123 = { gnd,
                     _4098 };
    assign _4125 = _4123 + _4124;
    assign _4131 = _4125[8:8];
    assign _4132 = _4122 ? _4131 : _4103;
    assign _4133 = _4095 ? _4132 : _4103;
    assign _4135 = _339 ? _1826 : _4133;
    assign _264 = _4135;
    always @(posedge _316) begin
        if (_314)
            _4103 <= _1826;
        else
            _4103 <= _264;
    end
    assign _4114 = _4103 ? _4113 : _4109;
    assign _4100 = { gnd,
                     _379 };
    assign _4115 = _4100 == _4114;
    assign _4118 = _407 ? _4117 : _4115;
    assign _4121 = _375 ? _4120 : _4118;
    assign _4099 = ~ _271;
    assign _4122 = _4099 & _4121;
    assign _4144 = _4122 ? _1689 : _4142;
    assign _4094 = ~ _271;
    assign _4092 = _370 & _368;
    assign _663 = g_mode_0 == _1970;
    assign _4091 = _345 | _663;
    assign _4093 = _4091 | _4092;
    assign _4095 = _4093 & _4094;
    assign _4145 = _4095 ? _4144 : _379;
    assign _4147 = _339 ? _1689 : _4145;
    assign _265 = _4147;
    always @(posedge _316) begin
        if (_314)
            _379 <= _1689;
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
    assign _372 = _269 == _2055;
    assign _373 = ~ _372;
    assign _370 = g_mode_0 == _2054;
    assign _374 = _370 | _373;
    assign _367 = ~ _271;
    always @(posedge _316) begin
        if (_314)
            _364 <= _1826;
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
            _361 <= _1826;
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
    assign _448 = _269 == _2055;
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
    assign _4159 = _456 ? _2698 : _4157;
    assign _4211 = _441 ? _4210 : _4159;
    assign _707 = _276 == _460;
    assign _4213 = _707 ? _2698 : _4211;
    assign _3896 = _276 == _1876;
    assign _4220 = _3896 ? _4219 : _4213;
    assign _339 = _276 == _488;
    assign _4226 = _339 ? _4225 : _4220;
    assign _2748 = _1273[90:88];
    assign _2747 = _1267[90:88];
    assign _2746 = _1261[90:88];
    assign _2745 = _903[90:88];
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
    assign _2741 = _1273[87:87];
    assign _2740 = _1267[87:87];
    assign _2739 = _1261[87:87];
    assign _2738 = _903[87:87];
    always @* begin
        case (f_winner)
        0:
            _2742 <= _2738;
        1:
            _2742 <= _2739;
        2:
            _2742 <= _2740;
        default:
            _2742 <= _2741;
        endcase
    end
    assign _4148 = ~ _2742;
    assign _4149 = _1706 & _4148;
    assign _4151 = _4149 ? _2749 : _458;
    assign _276 = _4151;
    assign _336 = _276 == _461;
    assign _337 = _336 | _323;
    assign _4228 = _337 ? _2698 : _4226;
    assign _277 = _4228;
    always @(posedge _316) begin
        if (_314)
            g_mode_0 <= _2698;
        else
            g_mode_0 <= _277;
    end
    assign _345 = g_mode_0 == _2055;
    assign _346 = _345 & _275;
    assign _441 = _346 & _440;
    assign _676 = _441 & _675;
    assign _690 = _676 & g_data_left_0;
    assign _699 = _690 & _698;
    assign _705 = _699 & _704;
    assign _741 = _705 | _740;
    assign _3158 = _741 | _845;
    assign _279 = host_rx_to_tx;
    assign _3159 = _279 & _3158;
    assign _280 = _3159;
    assign _3186 = _280 | _3185;
    assign _3188 = _3186 & _3187;
    assign _4229 = _3188 ^ _3867;
    assign _4235 = _4229 ? _4234 : _281;
    always @(posedge _316) begin
        if (_314)
            _4238 <= _3170;
        else
            _4238 <= _4235;
    end
    assign _281 = _4238;
    assign _1190 = _281 == _3170;
    assign _4240 = _1190 ? _763 : _3382;
    assign _1799 = _1256[28:27];
    assign _1797 = _1273[95:94];
    assign _1796 = _1267[95:94];
    assign _1795 = _1261[95:94];
    assign _1794 = _903[95:94];
    always @* begin
        case (f_winner)
        0:
            _1798 <= _1794;
        1:
            _1798 <= _1795;
        2:
            _1798 <= _1796;
        default:
            _1798 <= _1797;
        endcase
    end
    assign _1800 = _887 ? _1799 : _1798;
    always @* begin
        case (_1800)
        0:
            _4252 <= _1183;
        1:
            _4252 <= _4240;
        2:
            _4252 <= _4249;
        default:
            _4252 <= _4251;
        endcase
    end
    assign _4253 = _1707 ? _4252 : _1183;
    assign _282 = _4253;
    always @(posedge _316) begin
        if (_314)
            _1183 <= _761;
        else
            _1183 <= _282;
    end
    assign _1184 = _1183[0:0];
    assign _4264 = 8'b00001000;
    assign _4263 = 8'b00000111;
    assign _4262 = _1178 - _767;
    assign _4259 = _1256[30:29];
    assign _4257 = _1273[99:98];
    assign _4256 = _1267[99:98];
    assign _4255 = _1261[99:98];
    assign _4254 = _903[99:98];
    always @* begin
        case (f_winner)
        0:
            _4258 <= _4254;
        1:
            _4258 <= _4255;
        2:
            _4258 <= _4256;
        default:
            _4258 <= _4257;
        endcase
    end
    assign _4260 = _887 ? _4259 : _4258;
    always @* begin
        case (_4260)
        0:
            _4265 <= _1178;
        1:
            _4265 <= _4262;
        2:
            _4265 <= _4263;
        default:
            _4265 <= _4264;
        endcase
    end
    assign _4266 = _1707 ? _4265 : _1178;
    assign _283 = _4266;
    always @(posedge _316) begin
        if (_314)
            _1178 <= _761;
        else
            _1178 <= _283;
    end
    assign _1180 = _1178 == _761;
    assign _1378 = _1261[61:58];
    always @* begin
        case (_1378)
        0:
            _1379 <= vdd;
        1:
            _1379 <= _1180;
        2:
            _1379 <= _1184;
        3:
            _1379 <= _1188;
        4:
            _1379 <= _1190;
        5:
            _1379 <= _743;
        6:
            _1379 <= _1194;
        7:
            _1379 <= _1197;
        8:
            _1379 <= _663;
        9:
            _1379 <= _666;
        10:
            _1379 <= _669;
        11:
            _1379 <= _672;
        12:
            _1379 <= _651;
        13:
            _1379 <= _654;
        14:
            _1379 <= _657;
        default:
            _1379 <= _660;
        endcase
    end
    assign _1381 = _1379 ^ _1380;
    assign _1373 = _1261[57:42];
    assign _1375 = _1373 == _2007;
    assign _1364 = _1310[57:42];
    assign _1365 = { gnd,
                     _1364 };
    assign _1366 = _1365 + _1353;
    always @(posedge _316) begin
        if (_314)
            _1369 <= _1646;
        else
            _1369 <= _1366;
    end
    assign _1370 = _1369 < _1309;
    assign _1371 = ~ _1370;
    assign _1360 = _1261[41:26];
    assign _1362 = _1360 == _1689;
    assign _1138 = _1134 + _488;
    assign _4281 = _1134 + _488;
    assign _4277 = _1134 == _2479;
    assign _4278 = ~ _4277;
    assign _4275 = _920[0:0];
    assign _4279 = _4275 & _4278;
    assign _4282 = _4279 ? _4281 : _1134;
    assign _4272 = _920[0:0];
    assign _4273 = ~ _4272;
    assign _4271 = f_chg_now[0:0];
    assign _4274 = _4271 & _4273;
    assign _4284 = _4274 ? _488 : _4282;
    assign _4268 = _879 == _2055;
    assign _4270 = _4268 ? _458 : _1134;
    assign _4267 = _879 == _2054;
    assign _4285 = _4267 ? _4284 : _4270;
    assign _284 = _4285;
    always @(posedge _316) begin
        if (_314)
            _1134 <= _458;
        else
            _1134 <= _284;
    end
    assign _1136 = _1134 == _2479;
    assign _1139 = _1136 ? _1134 : _1138;
    assign _1129 = _920[0:0];
    assign _1130 = ~ _1129;
    assign _1128 = f_chg_now[0:0];
    assign _1131 = _1128 & _1130;
    assign _1141 = _1131 ? _488 : _1139;
    assign _1125 = f_changed_all[0:0];
    assign _1126 = f_in_fetch & _1125;
    assign _1142 = _1126 ? _1141 : _458;
    assign _1344 = _1314[0:0];
    assign _1346 = _1344 ? _1142 : _458;
    assign _1117 = _1113 + _488;
    assign _4300 = _1113 + _488;
    assign _4296 = _1113 == _2479;
    assign _4297 = ~ _4296;
    assign _4294 = _920[1:1];
    assign _4298 = _4294 & _4297;
    assign _4301 = _4298 ? _4300 : _1113;
    assign _4291 = _920[1:1];
    assign _4292 = ~ _4291;
    assign _4290 = f_chg_now[1:1];
    assign _4293 = _4290 & _4292;
    assign _4303 = _4293 ? _488 : _4301;
    assign _4287 = _879 == _2055;
    assign _4289 = _4287 ? _458 : _1113;
    assign _4286 = _879 == _2054;
    assign _4304 = _4286 ? _4303 : _4289;
    assign _285 = _4304;
    always @(posedge _316) begin
        if (_314)
            _1113 <= _458;
        else
            _1113 <= _285;
    end
    assign _1115 = _1113 == _2479;
    assign _1118 = _1115 ? _1113 : _1117;
    assign _1108 = _920[1:1];
    assign _1109 = ~ _1108;
    assign _1107 = f_chg_now[1:1];
    assign _1110 = _1107 & _1109;
    assign _1120 = _1110 ? _488 : _1118;
    assign _1104 = f_changed_all[1:1];
    assign _1105 = f_in_fetch & _1104;
    assign _1121 = _1105 ? _1120 : _458;
    assign _1341 = _1314[1:1];
    assign _1343 = _1341 ? _1121 : _458;
    assign _1347 = _1343 < _1346;
    assign _1348 = _1347 ? _1346 : _1343;
    assign _1094 = _1090 + _488;
    assign _4319 = _1090 + _488;
    assign _4315 = _1090 == _2479;
    assign _4316 = ~ _4315;
    assign _4313 = _920[2:2];
    assign _4317 = _4313 & _4316;
    assign _4320 = _4317 ? _4319 : _1090;
    assign _4310 = _920[2:2];
    assign _4311 = ~ _4310;
    assign _4309 = f_chg_now[2:2];
    assign _4312 = _4309 & _4311;
    assign _4322 = _4312 ? _488 : _4320;
    assign _4306 = _879 == _2055;
    assign _4308 = _4306 ? _458 : _1090;
    assign _4305 = _879 == _2054;
    assign _4323 = _4305 ? _4322 : _4308;
    assign _286 = _4323;
    always @(posedge _316) begin
        if (_314)
            _1090 <= _458;
        else
            _1090 <= _286;
    end
    assign _1092 = _1090 == _2479;
    assign _1095 = _1092 ? _1090 : _1094;
    assign _1085 = _920[2:2];
    assign _1086 = ~ _1085;
    assign _1084 = f_chg_now[2:2];
    assign _1087 = _1084 & _1086;
    assign _1097 = _1087 ? _488 : _1095;
    assign _1081 = f_changed_all[2:2];
    assign _1082 = f_in_fetch & _1081;
    assign _1098 = _1082 ? _1097 : _458;
    assign _1336 = _1314[2:2];
    assign _1338 = _1336 ? _1098 : _458;
    assign _1073 = _1069 + _488;
    assign _4338 = _1069 + _488;
    assign _4334 = _1069 == _2479;
    assign _4335 = ~ _4334;
    assign _4332 = _920[3:3];
    assign _4336 = _4332 & _4335;
    assign _4339 = _4336 ? _4338 : _1069;
    assign _4329 = _920[3:3];
    assign _4330 = ~ _4329;
    assign _4328 = f_chg_now[3:3];
    assign _4331 = _4328 & _4330;
    assign _4341 = _4331 ? _488 : _4339;
    assign _4325 = _879 == _2055;
    assign _4327 = _4325 ? _458 : _1069;
    assign _4324 = _879 == _2054;
    assign _4342 = _4324 ? _4341 : _4327;
    assign _287 = _4342;
    always @(posedge _316) begin
        if (_314)
            _1069 <= _458;
        else
            _1069 <= _287;
    end
    assign _1071 = _1069 == _2479;
    assign _1074 = _1071 ? _1069 : _1073;
    assign _1064 = _920[3:3];
    assign _1065 = ~ _1064;
    assign _1063 = f_chg_now[3:3];
    assign _1066 = _1063 & _1065;
    assign _1076 = _1066 ? _488 : _1074;
    assign _1060 = f_changed_all[3:3];
    assign _1061 = f_in_fetch & _1060;
    assign _1077 = _1061 ? _1076 : _458;
    assign _1333 = _1314[3:3];
    assign _1335 = _1333 ? _1077 : _458;
    assign _1339 = _1335 < _1338;
    assign _1340 = _1339 ? _1338 : _1335;
    assign _1349 = _1340 < _1348;
    assign _1350 = _1349 ? _1348 : _1340;
    assign _1048 = _1044 + _488;
    assign _4357 = _1044 + _488;
    assign _4353 = _1044 == _2479;
    assign _4354 = ~ _4353;
    assign _4351 = _920[4:4];
    assign _4355 = _4351 & _4354;
    assign _4358 = _4355 ? _4357 : _1044;
    assign _4348 = _920[4:4];
    assign _4349 = ~ _4348;
    assign _4347 = f_chg_now[4:4];
    assign _4350 = _4347 & _4349;
    assign _4360 = _4350 ? _488 : _4358;
    assign _4344 = _879 == _2055;
    assign _4346 = _4344 ? _458 : _1044;
    assign _4343 = _879 == _2054;
    assign _4361 = _4343 ? _4360 : _4346;
    assign _288 = _4361;
    always @(posedge _316) begin
        if (_314)
            _1044 <= _458;
        else
            _1044 <= _288;
    end
    assign _1046 = _1044 == _2479;
    assign _1049 = _1046 ? _1044 : _1048;
    assign _1039 = _920[4:4];
    assign _1040 = ~ _1039;
    assign _1038 = f_chg_now[4:4];
    assign _1041 = _1038 & _1040;
    assign _1051 = _1041 ? _488 : _1049;
    assign _1035 = f_changed_all[4:4];
    assign _1036 = f_in_fetch & _1035;
    assign _1052 = _1036 ? _1051 : _458;
    assign _1326 = _1314[4:4];
    assign _1328 = _1326 ? _1052 : _458;
    assign _1027 = _1023 + _488;
    assign _4376 = _1023 + _488;
    assign _4372 = _1023 == _2479;
    assign _4373 = ~ _4372;
    assign _4370 = _920[5:5];
    assign _4374 = _4370 & _4373;
    assign _4377 = _4374 ? _4376 : _1023;
    assign _4367 = _920[5:5];
    assign _4368 = ~ _4367;
    assign _4366 = f_chg_now[5:5];
    assign _4369 = _4366 & _4368;
    assign _4379 = _4369 ? _488 : _4377;
    assign _4363 = _879 == _2055;
    assign _4365 = _4363 ? _458 : _1023;
    assign _4362 = _879 == _2054;
    assign _4380 = _4362 ? _4379 : _4365;
    assign _289 = _4380;
    always @(posedge _316) begin
        if (_314)
            _1023 <= _458;
        else
            _1023 <= _289;
    end
    assign _1025 = _1023 == _2479;
    assign _1028 = _1025 ? _1023 : _1027;
    assign _1018 = _920[5:5];
    assign _1019 = ~ _1018;
    assign _1017 = f_chg_now[5:5];
    assign _1020 = _1017 & _1019;
    assign _1030 = _1020 ? _488 : _1028;
    assign _1014 = f_changed_all[5:5];
    assign _1015 = f_in_fetch & _1014;
    assign _1031 = _1015 ? _1030 : _458;
    assign _1323 = _1314[5:5];
    assign _1325 = _1323 ? _1031 : _458;
    assign _1329 = _1325 < _1328;
    assign _1330 = _1329 ? _1328 : _1325;
    assign _1004 = _1000 + _488;
    assign _4395 = _1000 + _488;
    assign _4391 = _1000 == _2479;
    assign _4392 = ~ _4391;
    assign _4389 = _920[6:6];
    assign _4393 = _4389 & _4392;
    assign _4396 = _4393 ? _4395 : _1000;
    assign _4386 = _920[6:6];
    assign _4387 = ~ _4386;
    assign _4385 = f_chg_now[6:6];
    assign _4388 = _4385 & _4387;
    assign _4398 = _4388 ? _488 : _4396;
    assign _4382 = _879 == _2055;
    assign _4384 = _4382 ? _458 : _1000;
    assign _4381 = _879 == _2054;
    assign _4399 = _4381 ? _4398 : _4384;
    assign _290 = _4399;
    always @(posedge _316) begin
        if (_314)
            _1000 <= _458;
        else
            _1000 <= _290;
    end
    assign _1002 = _1000 == _2479;
    assign _1005 = _1002 ? _1000 : _1004;
    assign _995 = _920[6:6];
    assign _996 = ~ _995;
    assign _994 = f_chg_now[6:6];
    assign _997 = _994 & _996;
    assign _1007 = _997 ? _488 : _1005;
    assign _991 = f_changed_all[6:6];
    assign _992 = f_in_fetch & _991;
    assign _1008 = _992 ? _1007 : _458;
    assign _1318 = _1314[6:6];
    assign _1320 = _1318 ? _1008 : _458;
    assign _983 = _979 + _488;
    assign _4414 = _979 + _488;
    assign _4410 = _979 == _2479;
    assign _4411 = ~ _4410;
    assign _4408 = _920[7:7];
    assign _4412 = _4408 & _4411;
    assign _4415 = _4412 ? _4414 : _979;
    assign _4405 = _920[7:7];
    assign _4406 = ~ _4405;
    assign _4404 = f_chg_now[7:7];
    assign _4407 = _4404 & _4406;
    assign _4417 = _4407 ? _488 : _4415;
    assign _4401 = _879 == _2055;
    assign _4403 = _4401 ? _458 : _979;
    assign _4400 = _879 == _2054;
    assign _4418 = _4400 ? _4417 : _4403;
    assign _291 = _4418;
    always @(posedge _316) begin
        if (_314)
            _979 <= _458;
        else
            _979 <= _291;
    end
    assign _981 = _979 == _2479;
    assign _984 = _981 ? _979 : _983;
    assign _974 = _920[7:7];
    assign _975 = ~ _974;
    assign _973 = f_chg_now[7:7];
    assign _976 = _973 & _975;
    assign _986 = _976 ? _488 : _984;
    assign _970 = f_changed_all[7:7];
    assign _971 = f_in_fetch & _970;
    assign _987 = _971 ? _986 : _458;
    assign _1314 = _1310[23:16];
    assign _1315 = _1314[7:7];
    assign _1317 = _1315 ? _987 : _458;
    assign _1321 = _1317 < _1320;
    assign _1322 = _1321 ? _1320 : _1317;
    assign _1331 = _1322 < _1330;
    assign _1332 = _1331 ? _1330 : _1322;
    assign _1351 = _1332 < _1350;
    assign _1352 = _1351 ? _1350 : _1332;
    assign _1353 = { _1591,
                     _1352 };
    assign _4421 = _884 == _488;
    assign _4422 = _4421 ? _308 : _901;
    assign _4419 = _879 == _2054;
    assign _4423 = _4419 ? _4422 : _901;
    assign _292 = _4423;
    always @(posedge _316) begin
        if (_314)
            _901 <= _891;
        else
            _901 <= _292;
    end
    assign _959 = _884 == _488;
    assign _960 = f_in_fetch & _959;
    assign _961 = _960 ? _308 : _901;
    assign _4426 = _884 == _460;
    assign _4427 = _4426 ? _308 : _898;
    assign _4424 = _879 == _2054;
    assign _4428 = _4424 ? _4427 : _898;
    assign _293 = _4428;
    always @(posedge _316) begin
        if (_314)
            _898 <= _891;
        else
            _898 <= _293;
    end
    assign _955 = _884 == _460;
    assign _956 = f_in_fetch & _955;
    assign _957 = _956 ? _308 : _898;
    assign _4431 = _884 == _1876;
    assign _4432 = _4431 ? _308 : _895;
    assign _4429 = _879 == _2054;
    assign _4433 = _4429 ? _4432 : _895;
    assign _294 = _4433;
    always @(posedge _316) begin
        if (_314)
            _895 <= _891;
        else
            _895 <= _294;
    end
    assign _951 = _884 == _1876;
    assign _952 = f_in_fetch & _951;
    assign _953 = _952 ? _308 : _895;
    assign _4474 = _4461 | f_sweeping;
    assign _4468 = ~ f_sweeping;
    assign _296 = host_rec_we;
    assign _4467 = _296 & _1842;
    assign f_store_we = _4467 & _4468;
    assign _298 = host_rec_wdata;
    always @(posedge _316) begin
        if (f_store_we)
            _4470[_4466] <= _298;
    end
    assign _4464 = _884[1:0];
    assign _300 = host_start_loc;
    assign _1273 = _902[511:400];
    assign _4446 = _1273[110:105];
    assign _1267 = _902[399:288];
    assign _4445 = _1267[110:105];
    assign _4444 = _1261[110:105];
    assign _4443 = _903[110:105];
    always @* begin
        case (f_winner)
        0:
            _4447 <= _4443;
        1:
            _4447 <= _4444;
        2:
            _4447 <= _4445;
        default:
            _4447 <= _4446;
        endcase
    end
    assign _4448 = _4447 == _1773;
    assign _4449 = ~ _4448;
    assign _4450 = _4449 ? _4447 : _1773;
    assign _302 = host_recover_loc;
    assign _4437 = _1902 ? _302 : _4436;
    assign _303 = _4437;
    always @(posedge _316) begin
        if (_314)
            _4436 <= _3170;
        else
            _4436 <= _303;
    end
    assign f_policy = _1256[59:58];
    assign _4440 = f_policy == _2055;
    assign _4441 = _4440 ? _4436 : _1773;
    assign _4442 = f_viol_now ? _4441 : _1773;
    assign _4451 = _1706 ? _4450 : _4442;
    assign _4438 = _879 == _2055;
    assign _4452 = _4438 ? _4451 : _1773;
    assign _4453 = _1902 ? _300 : _4452;
    assign _304 = _4453;
    always @(posedge _316) begin
        if (_314)
            _1773 <= _3170;
        else
            _1773 <= _304;
    end
    assign _4465 = { _1773,
                     _4464 };
    assign _4457 = f_sw_cnt + _2870;
    assign _4455 = _2857 ? _2025 : f_sw_cnt;
    assign _4458 = f_sweeping ? _4457 : _4455;
    assign _305 = _4458;
    always @(posedge _316) begin
        if (_314)
            f_sw_cnt <= _2025;
        else
            f_sw_cnt <= _305;
    end
    assign _4462 = f_sw_cnt[11:4];
    assign _307 = host_rec_waddr;
    assign _4463 = f_sweeping ? _4462 : _307;
    assign _4460 = _884 < _461;
    assign _4461 = f_in_fetch & _4460;
    assign _4466 = _4461 ? _4465 : _4463;
    assign _4471 = _4470[_4466];
    always @(posedge _316) begin
        if (_4474)
            _4475 <= _4471;
    end
    assign _308 = _4475;
    assign _947 = _884 == _461;
    assign _948 = f_in_fetch & _947;
    assign _949 = _948 ? _308 : _892;
    assign _962 = { _949,
                    _953,
                    _957,
                    _961 };
    assign _1310 = _962[287:176];
    assign _1311 = _1310[41:26];
    assign _1312 = { gnd,
                     _1311 };
    assign _1354 = _1312 + _1353;
    always @(posedge _316) begin
        if (_314)
            _1357 <= _1646;
        else
            _1357 <= _1354;
    end
    assign gnd = 1'b0;
    assign _1309 = { gnd,
                     _1306 };
    assign _1358 = _1309 < _1357;
    assign _1359 = ~ _1358;
    assign _1363 = _1359 | _1362;
    assign _1372 = _1363 & _1371;
    assign _4503 = _941 + _4539;
    assign _4499 = _941 == _2007;
    assign _4500 = ~ _4499;
    assign _4501 = _4497 & _4500;
    assign _4504 = _4501 ? _4503 : _941;
    assign _4483 = _4482[2:2];
    assign _4484 = _1707 & _4483;
    assign _4506 = _4484 ? _1689 : _4504;
    assign _4508 = _1902 ? _1689 : _4506;
    assign _309 = _4508;
    always @(posedge _316) begin
        if (_314)
            _941 <= _1689;
        else
            _941 <= _309;
    end
    assign _4520 = _938 + _4539;
    assign _4516 = _938 == _2007;
    assign _4517 = ~ _4516;
    assign _4495 = 9'b111111111;
    assign _4496 = _4488 == _4495;
    assign _4493 = 6'b111111;
    assign _4492 = _4488[5:0];
    assign _4494 = _4492 == _4493;
    assign _4487 = 9'b000000000;
    assign _4509 = 9'b000000001;
    assign _4510 = _4488 + _4509;
    assign _4512 = _1902 ? _4487 : _4510;
    assign _310 = _4512;
    always @(posedge _316) begin
        if (_314)
            _4488 <= _4487;
        else
            _4488 <= _310;
    end
    assign _4489 = _4488[2:0];
    assign _4491 = _4489 == _2479;
    assign _4485 = _1256[63:62];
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
    assign _4521 = _4518 ? _4520 : _938;
    assign _4513 = _4482[1:1];
    assign _4514 = _1707 & _4513;
    assign _4523 = _4514 ? _1689 : _4521;
    assign _4525 = _1902 ? _1689 : _4523;
    assign _311 = _4525;
    always @(posedge _316) begin
        if (_314)
            _938 <= _1689;
        else
            _938 <= _311;
    end
    assign _1305 = _1261[25:24];
    always @* begin
        case (_1305)
        0:
            _1306 <= _935;
        1:
            _1306 <= _938;
        2:
            _1306 <= _941;
        default:
            _1306 <= _941;
        endcase
    end
    assign _1308 = _1306 == _2007;
    assign _1376 = _1308 ? _1375 : _1372;
    always @(posedge _316) begin
        if (_314)
            _923 <= _761;
        else
            _923 <= _907;
    end
    assign f_chg_now = _907 ^ _923;
    assign _4527 = _879 == _2055;
    assign _4529 = _4527 ? _761 : _920;
    assign _4526 = _879 == _2054;
    assign _4530 = _4526 ? f_changed_all : _4529;
    assign _4532 = _1902 ? _761 : _4530;
    assign _312 = _4532;
    always @(posedge _316) begin
        if (_314)
            _920 <= _761;
        else
            _920 <= _312;
    end
    assign f_changed_all = _920 | f_chg_now;
    assign _1299 = f_changed_all & f_chgmask1;
    assign _1301 = _1299 == _761;
    assign _1302 = ~ _1301;
    assign f_chgmask1 = _1261[23:16];
    assign _1298 = f_chgmask1 == _761;
    assign _1303 = _1298 | _1302;
    assign _1292 = _1261[7:0];
    assign _1290 = _1261[15:8];
    assign vdd = 1'b1;
    assign _314 = clear;
    assign _316 = clock;
    assign _318 = pins_in;
    always @(posedge _316) begin
        if (_314)
            _349 <= _761;
        else
            _349 <= _318;
    end
    always @(posedge _316) begin
        if (_314)
            _907 <= _761;
        else
            _907 <= _349;
    end
    assign _1291 = _907 ^ _1290;
    assign _1293 = _1291 & _1292;
    assign _1295 = _1293 == _761;
    assign _1261 = _902[287:176];
    assign f_valid1 = _1261[111:111];
    assign _1296 = f_valid1 & _1295;
    assign _1304 = _1296 & _1303;
    assign _1377 = _1304 & _1376;
    assign _1382 = _1377 & _1381;
    assign _1421 = _1382 & _1420;
    assign _1422 = f_in_eval & _1421;
    assign _1426 = _1422 & _1425;
    assign f_fire1 = _1426 & _1288;
    assign _1712 = f_fire1 ? _2054 : _1710;
    assign f_winner = f_fire0 ? _2698 : _1712;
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
    assign _4482 = _887 ? _4481 : _4480;
    assign _4533 = _4482[0:0];
    assign _886 = _884 == _461;
    assign f_in_fetch = _879 == _2054;
    assign _887 = f_in_fetch & _886;
    assign _1707 = _887 | _1706;
    assign _4534 = _1707 & _4533;
    assign _4543 = _4534 ? _1689 : _4541;
    assign _4545 = _1902 ? _1689 : _4543;
    assign _319 = _4545;
    always @(posedge _316) begin
        if (_314)
            _935 <= _1689;
        else
            _935 <= _319;
    end
    assign _1950 = _1256[33:32];
    always @* begin
        case (_1950)
        0:
            _1951 <= _935;
        1:
            _1951 <= _938;
        2:
            _1951 <= _941;
        default:
            _1951 <= _941;
        endcase
    end
    assign _1949 = _1256[49:34];
    assign _1952 = _1949 < _1951;
    assign _1256 = _902[63:0];
    assign _1947 = _1256[31:31];
    assign _1945 = ~ _1706;
    assign _1946 = f_in_eval & _1945;
    assign _1948 = _1946 & _1947;
    assign _1953 = _1948 & _1952;
    assign _1958 = _1953 & _1957;
    assign _1966 = _1958 | f_unexp_now;
    assign f_viol_now = _1966 | f_amb_now;
    assign _4551 = f_viol_now ? _4550 : _884;
    assign _4554 = _1706 ? _4553 : _4551;
    assign _4547 = _879 == _2055;
    assign _4555 = _4547 ? _4554 : _884;
    assign _4546 = _879 == _2054;
    assign _4558 = _4546 ? _4557 : _4555;
    assign _4560 = _1902 ? _458 : _4558;
    assign _320 = _4560;
    always @(posedge _316) begin
        if (_314)
            _884 <= _458;
        else
            _884 <= _320;
    end
    assign _4563 = _884 == _461;
    assign _4564 = _4563 ? _308 : _892;
    assign _4561 = _879 == _2054;
    assign _4565 = _4561 ? _4564 : _892;
    assign _321 = _4565;
    always @(posedge _316) begin
        if (_314)
            _892 <= _891;
        else
            _892 <= _321;
    end
    assign _902 = { _892,
                    _895,
                    _898,
                    _901 };
    assign _903 = _902[175:64];
    assign f_valid0 = _903[111:111];
    assign _914 = f_valid0 & _913;
    assign _931 = _914 & _930;
    assign _1174 = _931 & _1173;
    assign _1201 = _1174 & _1200;
    assign _1245 = _1201 & _1244;
    assign f_in_eval = _879 == _2055;
    assign _1246 = f_in_eval & _1245;
    assign _1255 = _1246 & _1254;
    assign f_fire0 = _1255 & _1288;
    assign _1428 = f_fire0 | f_fire1;
    assign _1567 = _1428 | f_fire2;
    assign _1706 = _1567 | f_fire3;
    assign _4584 = _1706 ? _4583 : _4581;
    assign _4569 = _879 == _1970;
    assign _4571 = _4569 ? _2698 : _879;
    assign _4567 = _879 == _2055;
    assign _4585 = _4567 ? _4584 : _4571;
    assign _4566 = _879 == _2054;
    assign _4588 = _4566 ? _4587 : _4585;
    assign _323 = host_stop;
    assign _4590 = _323 ? _2698 : _4588;
    assign _4592 = _1902 ? _2054 : _4590;
    assign _324 = _4592;
    always @(posedge _316) begin
        if (_314)
            _879 <= _2698;
        else
            _879 <= _324;
    end
    assign _1842 = _879 == _2698;
    assign _326 = host_verify;
    assign _2855 = _326 & _1842;
    assign _2857 = _2855 & _2856;
    assign _4594 = _2857 ? _1828 : f_sweeping;
    assign _4604 = f_sweeping ? _4603 : _4594;
    assign _327 = _4604;
    always @(posedge _316) begin
        if (_314)
            f_sweeping <= _1826;
        else
            f_sweeping <= _327;
    end
    assign _4616 = f_sweeping ? _4615 : _4609;
    assign _328 = _4616;
    always @(posedge _316) begin
        if (_314)
            f_image_valid <= _1826;
        else
            f_image_valid <= _328;
    end
    assign _330 = host_start;
    assign _1902 = _330 & f_image_valid;
    assign _4640 = _1902 ? _761 : _4638;
    assign _331 = _4640;
    always @(posedge _316) begin
        if (_314)
            f_pout <= _761;
        else
            f_pout <= _331;
    end
    assign _2780 = f_pout[7:7];
    assign _333 = host_pin_src;
    assign _2776 = _333[23:21];
    always @* begin
        case (_2776)
        0:
            _2787 <= _2780;
        1:
            _2787 <= f_lane0_out;
        2:
            _2787 <= _2781;
        3:
            _2787 <= _2782;
        4:
            _2787 <= _2784;
        5:
            _2787 <= f_lane1_out;
        6:
            _2787 <= _2785;
        default:
            _2787 <= _2786;
        endcase
    end
    assign _2851 = { _2787,
                     _2796,
                     _2805,
                     _2814,
                     _2823,
                     _2832,
                     _2841,
                     _2850 };
    assign _4642 = _2851 & _4641;
    assign pins_out = _4642;
    assign pins_oe = _2854;
    assign st_running = _2711;
    assign st_in_entry = f_in_fetch;
    assign st_cur_loc = _1773;
    assign st_accepting = _2710;
    assign st_taken = _2708;
    assign st_taken_edge = _2705;
    assign st_viol = _2702;
    assign st_viol_kind = _2699;
    assign st_timestamp = ts_reg;
    assign st_tx_full = _745;
    assign st_tx_empty = _1190;
    assign st_rx_data = _2694;
    assign st_rx_empty = _2485;
    assign st_vlog_data = _2483;
    assign st_vlog_empty = _1994;
    assign st_cov_rdata = _2106;
    assign st_irq = _1998;
    assign st_halted_viol = _1931;
    assign st_rx_overflow = _1924;
    assign st_vlog_overflow = _1912;
    assign st_cov_overrun = _1905;
    assign st_host_err = _1889;
    assign st_host_err_cause = _1894;
    assign st_lane_active = _1840;
    assign st_image_valid = f_image_valid;
    assign st_verify_busy = f_sweeping;
    assign st_tx_collision = _1827;
    assign st_drops = _1793;
    assign st_lane_status = _674;

endmodule
