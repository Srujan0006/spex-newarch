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
    host_pkt_addr,
    host_pkt_we,
    host_pkt_req,
    host_lane1_stuff_len,
    host_lane1_frame_bits,
    host_lane1_len_max,
    host_lane1_skip,
    host_lane1_len_en,
    host_pkt1_len,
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
    input [11:0] host_pkt_addr;
    input host_pkt_we;
    input host_pkt_req;
    input [2:0] host_lane1_stuff_len;
    input [15:0] host_lane1_frame_bits;
    input [3:0] host_lane1_len_max;
    input [5:0] host_lane1_skip;
    input host_lane1_len_en;
    input [11:0] host_pkt1_len;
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
    output [7:0] ram_cov_addr;
    output ram_cov_re;
    output ram_cov_we;
    output [31:0] ram_cov_wdata;

    wire [11:0] _1368;
    wire _1365;
    wire _1366;
    wire [11:0] _1367;
    wire _1369;
    wire [11:0] _1370;
    wire [11:0] _1371;
    wire [11:0] _1357;
    wire [11:0] _1214;
    wire [11:0] _1211;
    wire [12:0] _1208;
    wire [9:0] _1205;
    wire [12:0] _1206;
    wire [12:0] _1207;
    wire [2:0] _1201;
    reg [2:0] _1181;
    wire [2:0] _1;
    reg [2:0] _1202;
    wire [12:0] _1203;
    wire [12:0] _1188;
    wire [12:0] _1187;
    wire [15:0] _1182;
    wire _1186;
    wire [12:0] _1189;
    wire [12:0] _2;
    reg [12:0] _1198;
    wire _1204;
    wire [12:0] _1209;
    wire [12:0] _1195;
    wire _1210;
    wire [11:0] _1213;
    wire _1193;
    wire [15:0] _1190;
    wire _1191;
    wire _3;
    reg _1194;
    wire [11:0] _1215;
    wire [11:0] _4;
    reg [11:0] _1358;
    wire [11:0] _1218;
    reg [1:0] _1184;
    reg [15:0] _1185;
    wire [15:0] _1216;
    wire _1217;
    wire [11:0] _1220;
    wire [11:0] _5;
    reg [11:0] _1355;
    wire _1359;
    wire _1360;
    wire [11:0] _1361;
    wire [11:0] _1352;
    wire _1362;
    wire [11:0] _1363;
    wire [7:0] _1350;
    wire _1351;
    wire [11:0] _1364;
    wire [7:0] _1348;
    wire [7:0] _1347;
    wire [1:0] _1342;
    wire [1:0] _1341;
    wire _1330;
    wire _1322;
    wire _1331;
    wire _6;
    reg _1340;
    wire [1:0] _1343;
    wire [6:0] _1337;
    wire [8:0] _1344;
    wire [7:0] _1335;
    wire [8:0] _1336;
    wire [8:0] _1345;
    wire _1346;
    wire [7:0] _1349;
    wire [31:0] _1372;
    wire [31:0] _8;
    wire [31:0] _1373;
    wire _1386;
    wire _1384;
    wire _1379;
    wire _1377;
    wire _1376;
    wire _1378;
    wire _1380;
    wire f_host_cov_we;
    wire _1388;
    wire _1387;
    wire _1389;
    wire [7:0] _12;
    reg [7:0] _1393;
    wire [7:0] _14;
    wire [7:0] _1390;
    wire [7:0] _1394;
    wire [127:0] _17;
    wire [7:0] _1962;
    wire [3:0] _1960;
    wire [3:0] _1959;
    wire _1961;
    wire [7:0] _1963;
    wire [7:0] _1957;
    wire [3:0] _1955;
    wire [3:0] _1954;
    wire _1956;
    wire [7:0] _1958;
    wire [7:0] _1952;
    wire [3:0] _1950;
    wire [3:0] _1949;
    wire _1951;
    wire [7:0] _1953;
    wire [7:0] _1947;
    wire [3:0] _1945;
    wire [3:0] _1944;
    wire _1946;
    wire [7:0] _1948;
    wire [7:0] _1942;
    wire [3:0] _1940;
    wire [3:0] _1939;
    wire _1941;
    wire [7:0] _1943;
    wire [7:0] _1937;
    wire [3:0] _1935;
    wire [3:0] _1934;
    wire _1936;
    wire [7:0] _1938;
    wire [7:0] _1932;
    wire [3:0] _1930;
    wire [3:0] _1929;
    wire _1931;
    wire [7:0] _1933;
    wire [7:0] _1927;
    wire [3:0] _1925;
    wire [3:0] _1924;
    wire _1926;
    wire [7:0] _1928;
    wire [7:0] _1922;
    wire [3:0] _1920;
    wire [3:0] _1919;
    wire _1921;
    wire [7:0] _1923;
    wire [7:0] _1917;
    wire [3:0] _1915;
    wire [3:0] _1914;
    wire _1916;
    wire [7:0] _1918;
    wire [7:0] _1912;
    wire [3:0] _1910;
    wire [3:0] _1909;
    wire _1911;
    wire [7:0] _1913;
    wire [7:0] _1907;
    wire [3:0] _1905;
    wire [3:0] _1904;
    wire _1906;
    wire [7:0] _1908;
    wire [7:0] _1902;
    wire [3:0] _1900;
    wire [3:0] _1899;
    wire _1901;
    wire [7:0] _1903;
    wire [7:0] _1897;
    wire [3:0] _1895;
    wire [3:0] _1894;
    wire _1896;
    wire [7:0] _1898;
    wire [7:0] _1892;
    wire [3:0] _1890;
    wire [3:0] _1889;
    wire _1891;
    wire [7:0] _1893;
    wire [7:0] _19;
    wire [7:0] _1412;
    wire [7:0] _20;
    reg [7:0] _1411;
    wire [7:0] _1650;
    wire [7:0] _21;
    reg [7:0] f_pkt_wd1;
    wire [7:0] _1872;
    wire [7:0] _22;
    reg [7:0] f_pkt_wd0;
    reg [7:0] _1887;
    wire [7:0] _1886;
    wire [3:0] _1884;
    wire [3:0] _1883;
    wire _1885;
    wire [7:0] _1888;
    wire [127:0] _1964;
    wire [127:0] _1965;
    wire _1966;
    wire _2020;
    wire _2031;
    wire _1967;
    wire _2032;
    wire [1:0] _2051;
    wire [7:0] _2052;
    wire [7:0] _2049;
    wire [7:0] _27;
    reg [11:0] _1882;
    wire [11:0] _2040;
    wire [11:0] _2033;
    wire [11:0] _2034;
    wire [11:0] _28;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _2041;
    wire [11:0] _2037;
    wire [11:0] _2035;
    wire [11:0] _2036;
    wire [11:0] _29;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _2038;
    wire [11:0] _2039;
    wire [11:0] _2042;
    wire [11:0] _2043;
    wire [7:0] _2044;
    wire [7:0] _2045;
    wire [7:0] _2050;
    wire [7:0] _2053;
    wire [23:0] _2054;
    wire [7:0] _2081;
    wire [7:0] _2080;
    wire [7:0] _2079;
    wire [7:0] _2078;
    wire [7:0] _2077;
    wire [7:0] _2076;
    wire [7:0] _2075;
    wire [7:0] _2074;
    wire [7:0] _2073;
    wire [7:0] _2072;
    wire [7:0] _2071;
    wire [7:0] _2070;
    wire [7:0] _2069;
    wire [7:0] _2068;
    wire [7:0] _2067;
    wire [7:0] _2066;
    wire [11:0] _2055;
    wire [11:0] _33;
    reg [11:0] _1881;
    wire [3:0] _2056;
    wire [3:0] _34;
    reg [3:0] _2065;
    reg [7:0] _2082;
    wire [7:0] _2083;
    wire [7:0] _35;
    reg [7:0] _2062;
    wire [2:0] _2120;
    wire [2:0] _2121;
    wire [2:0] _2108;
    wire [2:0] _2107;
    wire [2:0] _2109;
    wire [2:0] _2110;
    wire [2:0] _2122;
    wire [2:0] _2124;
    wire [2:0] _2126;
    wire [2:0] _38;
    reg [2:0] _2106;
    wire [7:0] _2171;
    wire [2:0] _2164;
    wire [2:0] _2152;
    wire [2:0] _2153;
    wire [2:0] _2165;
    wire [2:0] _2167;
    wire [2:0] _2169;
    wire [2:0] _39;
    reg [2:0] _2149;
    wire [7:0] _2170;
    wire [15:0] _2172;
    wire [7:0] _2200;
    wire [7:0] _2201;
    wire _2197;
    wire _2198;
    wire _2189;
    wire _2186;
    wire _2187;
    wire _2183;
    wire _2180;
    wire _2181;
    wire _2182;
    wire _2184;
    wire _2188;
    wire _2190;
    wire _2179;
    wire _2191;
    wire _2192;
    wire _2199;
    wire [7:0] _2202;
    wire [7:0] _2204;
    wire [7:0] _41;
    reg [7:0] _2195;
    wire [7:0] _2240;
    wire _2236;
    wire _2237;
    wire _2228;
    wire _2225;
    wire _2226;
    wire _2222;
    wire _2219;
    wire _2220;
    wire _2221;
    wire _2223;
    wire _2227;
    wire _2229;
    wire _2178;
    wire _2217;
    wire _2218;
    wire _2230;
    wire _2231;
    wire _2238;
    wire [7:0] _2241;
    wire [7:0] _2243;
    wire [7:0] _42;
    reg [7:0] _2234;
    wire [7:0] _2283;
    wire _2279;
    wire _2280;
    wire _2273;
    wire _2274;
    wire _2281;
    wire [7:0] _2284;
    wire [7:0] _2286;
    wire [7:0] _43;
    reg [7:0] _2277;
    wire [7:0] _2298;
    wire _2294;
    wire _2295;
    wire _2296;
    wire [7:0] _2299;
    wire [7:0] _2301;
    wire [7:0] _44;
    reg [7:0] _2292;
    wire [7:0] _2314;
    wire _2310;
    wire _2311;
    wire _2312;
    wire [7:0] _2315;
    wire _46;
    wire [7:0] _2317;
    wire [7:0] _47;
    reg [7:0] _2308;
    wire [39:0] _2318;
    wire _2369;
    wire _2331;
    wire _2365;
    wire _2370;
    wire _2372;
    wire _49;
    reg _2368;
    wire [1:0] _2376;
    wire [2:0] _2437;
    wire [2:0] _2439;
    wire [2:0] _54;
    reg [2:0] _2436;
    wire _2432;
    wire [2:0] _2422;
    wire [2:0] _2418;
    wire [2:0] _2419;
    wire [2:0] _2423;
    wire [2:0] _2414;
    wire [2:0] _2413;
    wire [2:0] _2415;
    wire [2:0] _2412;
    wire [2:0] _2416;
    wire [2:0] _2424;
    wire _2407;
    wire _2403;
    wire _2404;
    wire _2405;
    wire _2406;
    wire _2408;
    wire _2409;
    wire _2398;
    wire _2399;
    wire _2400;
    wire _2390;
    wire _2391;
    wire [1:0] _57;
    wire _2388;
    wire _2389;
    wire _2392;
    wire _2401;
    wire _58;
    reg _1334;
    wire _2384;
    wire _2383;
    wire _2385;
    wire _2381;
    wire _60;
    wire _62;
    wire _2380;
    wire _2382;
    wire _2386;
    wire _2378;
    wire _2377;
    wire _2379;
    wire _2387;
    wire _2402;
    wire _2410;
    wire [2:0] _2425;
    wire _2427;
    wire _2428;
    wire _2433;
    wire _2441;
    wire _64;
    wire _2443;
    wire _65;
    reg _2431;
    wire [7:0] _67;
    reg [7:0] _1329;
    wire [7:0] _1326;
    wire _2303;
    wire _2304;
    wire _2444;
    wire _2445;
    wire _68;
    reg _1321;
    wire _70;
    wire _1318;
    wire _2302;
    wire _2305;
    wire _2452;
    wire _2454;
    wire _71;
    reg _2450;
    wire _2289;
    wire _2459;
    wire _2461;
    wire _73;
    reg _2457;
    wire _2462;
    wire f_pkt_drop1;
    wire _75;
    wire _2464;
    wire f_pkt_drop0;
    wire _76;
    wire _2471;
    wire _2469;
    wire _2271;
    wire _2264;
    wire _2272;
    wire _2215;
    wire _2211;
    wire _2216;
    wire _2466;
    wire _77;
    wire _2467;
    wire _2468;
    wire _2470;
    wire _2472;
    wire _2477;
    wire _2479;
    wire _78;
    reg _2475;
    wire _2483;
    wire _2484;
    wire _2489;
    wire _82;
    wire _2491;
    wire _2493;
    wire _83;
    reg _2487;
    wire _2522;
    wire _2524;
    wire _2520;
    wire _2526;
    wire _2527;
    wire _2528;
    wire _2495;
    wire _2529;
    wire _2531;
    wire _84;
    reg _2482;
    wire _2546;
    wire [4:0] _86;
    wire [5:0] _2539;
    wire _2540;
    wire _2541;
    wire _88;
    wire _2542;
    wire [4:0] _2534;
    wire [4:0] _2532;
    wire [4:0] _90;
    wire _2533;
    wire [4:0] _2535;
    wire [5:0] _2536;
    wire _2537;
    wire _2538;
    wire _2543;
    wire _2547;
    wire _2548;
    wire _2549;
    wire [31:0] _93;
    wire [31:0] _2552;
    wire _2550;
    wire _2551;
    wire [31:0] _2553;
    wire _2927;
    wire _2928;
    wire [47:0] _2925;
    reg [47:0] _2929;
    wire _2921;
    wire _2922;
    reg [47:0] _2923;
    wire _2915;
    wire _2916;
    reg [47:0] _2917;
    wire _2909;
    wire _2910;
    reg [47:0] _2911;
    wire _2903;
    wire _2904;
    reg [47:0] _2905;
    wire _2897;
    wire _2898;
    reg [47:0] _2899;
    wire _2891;
    wire _2892;
    reg [47:0] _2893;
    wire [2:0] _2560;
    wire [2:0] _2561;
    wire [2:0] _96;
    reg [2:0] _2558;
    wire _2885;
    wire _2886;
    wire [2:0] _2852;
    wire [28:0] _2569;
    wire [28:0] _2568;
    wire [28:0] _2571;
    wire [28:0] _2572;
    wire [2:0] _2565;
    wire _2567;
    wire [28:0] _2573;
    wire [28:0] _97;
    reg [28:0] ts_hi_m1;
    wire [28:0] _2850;
    wire [2:0] _2591;
    wire _2587;
    wire _2588;
    wire _2585;
    wire _2589;
    wire [2:0] _2592;
    wire _2582;
    wire _2583;
    wire _2580;
    wire _2579;
    wire _2581;
    wire _2584;
    wire [2:0] _2594;
    wire _2575;
    wire [2:0] _2595;
    wire [2:0] _98;
    reg [2:0] _2578;
    wire _2841;
    wire [2:0] _2843;
    wire [2:0] _2612;
    wire _2608;
    wire _2609;
    wire _2606;
    wire _2610;
    wire [2:0] _2613;
    wire _2603;
    wire _2604;
    wire _2601;
    wire _2600;
    wire _2602;
    wire _2605;
    wire [2:0] _2615;
    wire _2596;
    wire [2:0] _2616;
    wire [2:0] _99;
    reg [2:0] _2599;
    wire _2838;
    wire [2:0] _2840;
    wire [2:0] _2844;
    wire [2:0] _2633;
    wire _2629;
    wire _2630;
    wire _2627;
    wire _2631;
    wire [2:0] _2634;
    wire _2624;
    wire _2625;
    wire _2622;
    wire _2621;
    wire _2623;
    wire _2626;
    wire [2:0] _2636;
    wire _2617;
    wire [2:0] _2637;
    wire [2:0] _100;
    reg [2:0] _2620;
    wire _2834;
    wire [2:0] _2836;
    wire [2:0] _2654;
    wire _2650;
    wire _2651;
    wire _2648;
    wire _2652;
    wire [2:0] _2655;
    wire _2645;
    wire _2646;
    wire _2643;
    wire _2642;
    wire _2644;
    wire _2647;
    wire [2:0] _2657;
    wire _2638;
    wire [2:0] _2658;
    wire [2:0] _101;
    reg [2:0] _2641;
    wire _2831;
    wire [2:0] _2833;
    wire [2:0] _2837;
    wire [2:0] _2845;
    wire [2:0] _2675;
    wire _2671;
    wire _2672;
    wire _2669;
    wire _2673;
    wire [2:0] _2676;
    wire _2666;
    wire _2667;
    wire _2664;
    wire _2663;
    wire _2665;
    wire _2668;
    wire [2:0] _2678;
    wire _2659;
    wire [2:0] _2679;
    wire [2:0] _102;
    reg [2:0] _2662;
    wire _2826;
    wire [2:0] _2828;
    wire [2:0] _2696;
    wire _2692;
    wire _2693;
    wire _2690;
    wire _2694;
    wire [2:0] _2697;
    wire _2687;
    wire _2688;
    wire _2685;
    wire _2684;
    wire _2686;
    wire _2689;
    wire [2:0] _2699;
    wire _2680;
    wire [2:0] _2700;
    wire [2:0] _103;
    reg [2:0] _2683;
    wire _2823;
    wire [2:0] _2825;
    wire [2:0] _2829;
    wire [2:0] _2717;
    wire _2713;
    wire _2714;
    wire _2711;
    wire _2715;
    wire [2:0] _2718;
    wire _2708;
    wire _2709;
    wire _2706;
    wire _2705;
    wire _2707;
    wire _2710;
    wire [2:0] _2720;
    wire _2701;
    wire [2:0] _2721;
    wire [2:0] _104;
    reg [2:0] _2704;
    wire _2819;
    wire [2:0] _2821;
    wire [2:0] _2738;
    wire _2734;
    wire _2735;
    wire _2732;
    wire _2736;
    wire [2:0] _2739;
    wire _2729;
    wire _2730;
    wire _2727;
    wire _2726;
    wire _2728;
    wire _2731;
    wire [2:0] _2741;
    wire _2722;
    wire [2:0] _2742;
    wire [2:0] _105;
    reg [2:0] _2725;
    wire _2816;
    wire [2:0] _2818;
    wire [2:0] _2822;
    wire [2:0] _2830;
    wire [2:0] _2846;
    wire _2811;
    wire _2810;
    wire _2812;
    wire _2808;
    wire _2807;
    wire _2809;
    wire _2813;
    wire _2804;
    wire _2803;
    wire _2805;
    wire _2801;
    wire _2800;
    wire _2802;
    wire _2806;
    wire _2814;
    wire [2:0] _2847;
    wire _2789;
    wire _2788;
    wire _2790;
    wire [2:0] _2792;
    wire _2784;
    wire _2783;
    wire _2785;
    wire [2:0] _2787;
    wire _2793;
    wire [2:0] _2794;
    wire _2777;
    wire _2776;
    wire _2778;
    wire [2:0] _2780;
    wire _2772;
    wire _2771;
    wire _2773;
    wire [2:0] _2775;
    wire _2781;
    wire [2:0] _2782;
    wire _2795;
    wire [2:0] _2796;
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
    wire _2797;
    wire [2:0] _2798;
    wire [2:0] _2799;
    wire [2:0] _2848;
    wire [2:0] _2743;
    wire _2849;
    wire [28:0] _2851;
    wire [31:0] _2853;
    wire [47:0] _2857;
    reg [47:0] _2860;
    wire [47:0] _106;
    reg [47:0] _2887;
    wire [2:0] _2880;
    wire [3:0] _2870;
    wire [3:0] _2868;
    wire [3:0] _2871;
    wire _2288;
    wire _2554;
    reg _2863;
    wire _107;
    wire _2555;
    wire _2866;
    wire [3:0] _2872;
    reg [3:0] _2875;
    wire [3:0] _108;
    wire _2545;
    wire _2864;
    wire _110;
    wire _2865;
    wire [2:0] _2881;
    wire [2:0] _111;
    reg [2:0] _2878;
    reg [47:0] _2930;
    wire [4:0] _3137;
    wire _3138;
    wire _3139;
    reg [7:0] _3140;
    wire [4:0] _3131;
    wire _3132;
    wire _3133;
    reg [7:0] _3134;
    wire [4:0] _3125;
    wire _3126;
    wire _3127;
    reg [7:0] _3128;
    wire [4:0] _3119;
    wire _3120;
    wire _3121;
    reg [7:0] _3122;
    wire [4:0] _3113;
    wire _3114;
    wire _3115;
    reg [7:0] _3116;
    wire [4:0] _3107;
    wire _3108;
    wire _3109;
    reg [7:0] _3110;
    wire [4:0] _3101;
    wire _3102;
    wire _3103;
    reg [7:0] _3104;
    wire [4:0] _3095;
    wire _3096;
    wire _3097;
    reg [7:0] _3098;
    wire [4:0] _3089;
    wire _3090;
    wire _3091;
    reg [7:0] _3092;
    wire [4:0] _3083;
    wire _3084;
    wire _3085;
    reg [7:0] _3086;
    wire [4:0] _3077;
    wire _3078;
    wire _3079;
    reg [7:0] _3080;
    wire [4:0] _3071;
    wire _3072;
    wire _3073;
    reg [7:0] _3074;
    wire [4:0] _3065;
    wire _3066;
    wire _3067;
    reg [7:0] _3068;
    wire [4:0] _3059;
    wire _3060;
    wire _3061;
    reg [7:0] _3062;
    wire [4:0] _3053;
    wire _3054;
    wire _3055;
    reg [7:0] _3056;
    wire [4:0] _3047;
    wire _3048;
    wire _3049;
    reg [7:0] _3050;
    wire [4:0] _3041;
    wire _3042;
    wire _3043;
    reg [7:0] _3044;
    wire [4:0] _3035;
    wire _3036;
    wire _3037;
    reg [7:0] _3038;
    wire [4:0] _3029;
    wire _3030;
    wire _3031;
    reg [7:0] _3032;
    wire [4:0] _3023;
    wire _3024;
    wire _3025;
    reg [7:0] _3026;
    wire [4:0] _3017;
    wire _3018;
    wire _3019;
    reg [7:0] _3020;
    wire [4:0] _3011;
    wire _3012;
    wire _3013;
    reg [7:0] _3014;
    wire [4:0] _3005;
    wire _3006;
    wire _3007;
    reg [7:0] _3008;
    wire [4:0] _2999;
    wire _3000;
    wire _3001;
    reg [7:0] _3002;
    wire [4:0] _2993;
    wire _2994;
    wire _2995;
    reg [7:0] _2996;
    wire [4:0] _2987;
    wire _2988;
    wire _2989;
    reg [7:0] _2990;
    wire [4:0] _2981;
    wire _2982;
    wire _2983;
    reg [7:0] _2984;
    wire [4:0] _2975;
    wire _2976;
    wire _2977;
    reg [7:0] _2978;
    wire [4:0] _2969;
    wire _2970;
    wire _2971;
    reg [7:0] _2972;
    wire [4:0] _2963;
    wire _2964;
    wire _2965;
    reg [7:0] _2966;
    wire _2958;
    wire _2959;
    reg [7:0] _2960;
    wire [4:0] _2939;
    wire [4:0] _2940;
    wire [4:0] _114;
    reg [4:0] _2937;
    wire _2952;
    wire _2953;
    reg [7:0] _2954;
    wire [4:0] _2947;
    wire [4:0] _2948;
    wire [4:0] _115;
    reg [4:0] _2945;
    reg [7:0] _3141;
    wire [31:0] _3142;
    wire [31:0] _3143;
    wire [31:0] _119;
    reg [31:0] ts_reg;
    wire [1:0] _3145;
    wire [1:0] _2854;
    wire [1:0] _2856;
    reg [1:0] _3146;
    reg _3149;
    reg [1:0] _3152;
    reg _3155;
    wire _3156;
    wire _3157;
    wire _3158;
    wire [7:0] _3299;
    wire [7:0] _3300;
    wire [7:0] _3180;
    wire [7:0] _3178;
    wire [7:0] _3177;
    wire [7:0] _3176;
    wire [7:0] _3175;
    reg [7:0] _3179;
    wire [7:0] _3181;
    wire [7:0] _3182;
    wire [7:0] _3173;
    wire [7:0] _3174;
    wire [7:0] _3183;
    wire [7:0] _3217;
    wire [7:0] _3218;
    wire [7:0] _3220;
    wire [7:0] _3222;
    wire [7:0] _129;
    reg [7:0] f_poe;
    wire [7:0] _3301;
    wire [7:0] _132;
    wire [7:0] _5243;
    wire _3296;
    wire _3295;
    wire _3293;
    wire _3294;
    wire _3292;
    wire _3291;
    wire _3290;
    wire [2:0] _3289;
    reg _3297;
    wire _3287;
    wire _3286;
    wire _3284;
    wire _3285;
    wire _3283;
    wire _3282;
    wire _3281;
    wire [2:0] _3280;
    reg _3288;
    wire _3278;
    wire _3277;
    wire _3275;
    wire _3276;
    wire _3274;
    wire _3273;
    wire _3272;
    wire [2:0] _3271;
    reg _3279;
    wire _3269;
    wire _3268;
    wire _3266;
    wire _3267;
    wire _3265;
    wire _3264;
    wire _3263;
    wire [2:0] _3262;
    reg _3270;
    wire _3260;
    wire _3259;
    wire _3257;
    wire _3258;
    wire _3256;
    wire _3255;
    wire _3254;
    wire [2:0] _3253;
    reg _3261;
    wire _3251;
    wire _3250;
    wire _3248;
    wire _3249;
    wire _3247;
    wire _3246;
    wire _3245;
    wire [2:0] _3244;
    reg _3252;
    wire _3242;
    wire _3241;
    wire _3239;
    wire _3240;
    wire _3238;
    wire _3237;
    wire _3236;
    wire [2:0] _3235;
    reg _3243;
    wire _3233;
    wire _3232;
    wire _3230;
    wire _3231;
    wire _3229;
    wire _3228;
    wire [2:0] _5235;
    wire _5232;
    wire [1:0] _5233;
    wire [3:0] _5234;
    wire [6:0] _5236;
    wire [7:0] _5237;
    wire [7:0] _5238;
    wire _3214;
    wire _3213;
    wire _3212;
    wire _3210;
    wire _3211;
    wire _3208;
    wire _3209;
    wire _3205;
    wire _3206;
    wire _3207;
    wire _3202;
    wire _3203;
    wire _3204;
    wire _3199;
    wire _3198;
    wire _3200;
    wire _3197;
    wire _3201;
    wire [7:0] _3215;
    wire _3184;
    wire _3190;
    wire [7:0] _3216;
    wire [7:0] _5230;
    wire [7:0] _5226;
    wire [7:0] _5224;
    wire [7:0] _5223;
    wire [7:0] _5222;
    wire [7:0] _5221;
    reg [7:0] _5225;
    wire [7:0] _5227;
    wire [7:0] _5228;
    wire [7:0] _3171;
    wire [7:0] _3169;
    wire [7:0] _3168;
    wire [7:0] _3167;
    wire [7:0] _3166;
    reg [7:0] _3170;
    wire [7:0] _3172;
    wire [7:0] _5219;
    wire [7:0] _5220;
    wire [7:0] _5229;
    wire [7:0] _5231;
    wire [7:0] _5239;
    wire _3160;
    wire _3161;
    wire _3162;
    wire [7:0] _5240;
    wire [6:0] _2395;
    wire _2396;
    wire [6:0] _2393;
    wire _2394;
    wire _2397;
    wire [31:0] _134;
    wire [31:0] _5212;
    wire [31:0] _3413;
    wire [30:0] _3411;
    wire [31:0] _3412;
    wire [31:0] _3414;
    wire [30:0] _3408;
    wire [31:0] _3409;
    wire [30:0] _3401;
    wire [31:0] _3402;
    wire [31:0] _3404;
    wire [30:0] _3398;
    wire [31:0] _3399;
    wire [30:0] _3391;
    wire [31:0] _3392;
    wire [31:0] _3394;
    wire [30:0] _3388;
    wire [31:0] _3389;
    wire [30:0] _3381;
    wire [31:0] _3382;
    wire [31:0] _3384;
    wire [30:0] _3378;
    wire [31:0] _3379;
    wire [30:0] _3371;
    wire [31:0] _3372;
    wire [31:0] _3374;
    wire [30:0] _3368;
    wire [31:0] _3369;
    wire [30:0] _3361;
    wire [31:0] _3362;
    wire [31:0] _3364;
    wire [30:0] _3358;
    wire [31:0] _3359;
    wire [30:0] _3351;
    wire [31:0] _3352;
    wire [31:0] _3354;
    wire [30:0] _3348;
    wire [31:0] _3349;
    wire [30:0] _3341;
    wire [31:0] _3342;
    wire [31:0] _3344;
    wire [30:0] _3338;
    wire [31:0] _3339;
    wire [7:0] _3332;
    wire [7:0] _3331;
    wire [7:0] _3330;
    wire [7:0] _3329;
    wire [7:0] _3328;
    wire [7:0] _3327;
    wire [7:0] _3326;
    wire [7:0] _3325;
    wire [7:0] _3324;
    wire [7:0] _3323;
    wire [7:0] _3322;
    wire [7:0] _3321;
    wire [7:0] _3320;
    wire [7:0] _3319;
    wire [7:0] _3318;
    wire [7:0] _3317;
    wire [12:0] _3314;
    wire [12:0] _3315;
    wire [3:0] _3316;
    reg [7:0] _3333;
    wire [23:0] _3313;
    wire [31:0] _3334;
    wire _3311;
    wire _3312;
    wire [31:0] _3416;
    wire [31:0] _3309;
    wire [31:0] _3417;
    wire [31:0] _135;
    reg [31:0] _3307;
    wire [31:0] _3335;
    wire _3336;
    wire [31:0] _3345;
    wire _3346;
    wire [31:0] _3355;
    wire _3356;
    wire [31:0] _3365;
    wire _3366;
    wire [31:0] _3375;
    wire _3376;
    wire [31:0] _3385;
    wire _3386;
    wire [31:0] _3395;
    wire _3396;
    wire [31:0] _3405;
    wire _3406;
    wire [31:0] _3415;
    wire [31:0] _5213;
    wire f_sw_match;
    wire _5215;
    wire _5217;
    wire _5206;
    wire _5207;
    wire _5209;
    wire _5211;
    wire [12:0] _3421;
    wire [12:0] _3419;
    wire [12:0] _3422;
    wire [12:0] _136;
    reg [12:0] f_sw_cnt;
    wire f_sw_last;
    wire _5202;
    wire _138;
    wire _5196;
    wire _5197;
    wire _5198;
    wire _5199;
    wire _5204;
    wire _3303;
    wire [1:0] _5188;
    wire [1:0] _5184;
    wire [1:0] _2521;
    wire _5175;
    wire [1:0] _5177;
    wire _5174;
    wire [1:0] _5179;
    wire _5173;
    wire [1:0] _5181;
    wire [1:0] _5182;
    wire [7:0] _1312;
    wire _1314;
    wire _1305;
    wire [15:0] _1300;
    wire _1301;
    wire _1302;
    wire _1299;
    wire _1303;
    wire _1306;
    wire [3:0] _1296;
    wire _1298;
    wire _1307;
    wire _1294;
    wire _1290;
    wire _1291;
    wire _1288;
    wire _1292;
    wire _1295;
    wire _1286;
    reg [2:0] _1180;
    wire [15:0] _1281;
    wire _1282;
    wire _1279;
    wire _1283;
    wire _1277;
    wire _1284;
    wire _1287;
    wire [1:0] _1276;
    reg _1308;
    wire _1275;
    wire _1309;
    wire _1272;
    wire [3:0] _1270;
    reg _1271;
    wire _1273;
    wire [15:0] _1265;
    wire _1267;
    wire [16:0] _1260;
    wire [15:0] _1256;
    wire [16:0] _1257;
    wire [16:0] _1258;
    reg [16:0] _1261;
    wire _1262;
    wire _1263;
    wire [15:0] _1252;
    wire _1254;
    wire _1169;
    wire [2:0] _1171;
    wire _1166;
    wire [2:0] _1168;
    wire _1172;
    wire [2:0] _1173;
    wire _1161;
    wire [2:0] _1163;
    wire _1158;
    wire [2:0] _1160;
    wire _1164;
    wire [2:0] _1165;
    wire _1174;
    wire [2:0] _1175;
    wire _1151;
    wire [2:0] _1153;
    wire _1148;
    wire [2:0] _1150;
    wire _1154;
    wire [2:0] _1155;
    wire _1143;
    wire [2:0] _1145;
    wire [7:0] _1139;
    wire _1140;
    wire [2:0] _1142;
    wire _1146;
    wire [2:0] _1147;
    wire _1156;
    wire [2:0] _1157;
    wire _1176;
    wire [2:0] _1177;
    wire [13:0] _1244;
    wire [16:0] _1245;
    wire [111:0] _1138;
    wire [15:0] _1242;
    wire [16:0] _1243;
    wire [16:0] _1246;
    reg [16:0] _1249;
    wire [16:0] _1241;
    wire _1250;
    wire _1251;
    wire _1255;
    wire _1264;
    wire [1:0] _1183;
    reg [15:0] _1238;
    wire _1240;
    wire _1268;
    wire [7:0] _1232;
    wire _1234;
    wire _1235;
    wire _1231;
    wire _1236;
    wire [7:0] _1225;
    wire [7:0] _1223;
    wire [7:0] _1224;
    wire [7:0] _1226;
    wire _1228;
    wire _1229;
    wire _1237;
    wire _1269;
    wire _1274;
    wire _1310;
    wire _1311;
    wire _1315;
    wire f_fire3;
    wire [7:0] _817;
    wire _819;
    wire _805;
    wire _801;
    wire _802;
    wire _799;
    wire _803;
    wire _806;
    wire [3:0] _796;
    wire _798;
    wire _807;
    wire _794;
    wire _790;
    wire _791;
    wire _788;
    wire _792;
    wire _795;
    wire _786;
    reg [2:0] _780;
    wire [15:0] _781;
    wire _782;
    wire _776;
    wire _783;
    wire _774;
    wire _784;
    wire _787;
    wire [1:0] _773;
    reg _808;
    wire _772;
    wire _809;
    wire _764;
    wire [3:0] _710;
    reg _763;
    wire _765;
    wire [15:0] _705;
    wire _707;
    wire [15:0] _696;
    wire [16:0] _697;
    wire [16:0] _698;
    reg [16:0] _701;
    wire _702;
    wire _703;
    wire [15:0] _692;
    wire _694;
    wire _658;
    wire [2:0] _678;
    wire _637;
    wire [2:0] _657;
    wire _679;
    wire [2:0] _680;
    wire _614;
    wire [2:0] _634;
    wire _593;
    wire [2:0] _613;
    wire _635;
    wire [2:0] _636;
    wire _681;
    wire [2:0] _682;
    wire _568;
    wire [2:0] _588;
    wire _547;
    wire [2:0] _567;
    wire _589;
    wire [2:0] _590;
    wire _524;
    wire [2:0] _544;
    wire [7:0] _502;
    wire _503;
    wire [2:0] _523;
    wire _545;
    wire [2:0] _546;
    wire _591;
    wire [2:0] _592;
    wire _683;
    wire [2:0] _684;
    wire [16:0] _685;
    wire [111:0] _498;
    wire [15:0] _499;
    wire [16:0] _500;
    wire [16:0] _686;
    reg [16:0] _689;
    wire [16:0] _475;
    wire _690;
    wire _691;
    wire _695;
    wire _704;
    wire [1:0] _461;
    reg [15:0] _471;
    wire _473;
    wire _708;
    wire [7:0] _455;
    wire _457;
    wire _458;
    wire _446;
    wire _459;
    wire [7:0] _439;
    wire [7:0] _437;
    wire [7:0] _438;
    wire [7:0] _440;
    wire _442;
    wire [127:0] _417;
    wire [2:0] _5158;
    wire [5:0] _1324;
    wire [5:0] _140;
    wire [5:0] _3439;
    wire [5:0] _142;
    wire [5:0] _3426;
    wire [5:0] _143;
    reg [5:0] _3425;
    wire _3429;
    wire [5:0] _3430;
    wire [5:0] _3431;
    wire [5:0] _3440;
    wire _3427;
    wire [5:0] _3441;
    wire [5:0] _3442;
    wire [5:0] _144;
    reg [5:0] _1325;
    wire [5:0] _3435;
    wire [5:0] _3434;
    wire [5:0] _3433;
    wire [5:0] _3432;
    reg [5:0] _3436;
    wire _3437;
    wire _3438;
    wire [2:0] _5154;
    wire _5149;
    wire [2:0] _5151;
    wire [7:0] _2512;
    wire _2514;
    wire _2515;
    wire _2510;
    wire _2511;
    wire f_unexp_now;
    wire _3446;
    wire _3447;
    wire _3449;
    wire _3450;
    wire _3445;
    wire _3443;
    wire _3451;
    wire _145;
    reg _2507;
    wire _2508;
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
    wire [7:0] _1126;
    wire _1128;
    wire _1119;
    wire _1115;
    wire _1116;
    wire _1113;
    wire _1117;
    wire _1120;
    wire [3:0] _1110;
    wire _1112;
    wire _1121;
    wire _1108;
    wire _1104;
    wire _1105;
    wire _1102;
    wire _1106;
    wire _1109;
    wire _1100;
    reg [2:0] _1094;
    wire [15:0] _1095;
    wire _1096;
    wire _1090;
    wire _1097;
    wire _1088;
    wire _1098;
    wire _1101;
    wire [1:0] _1087;
    reg _1122;
    wire _1086;
    wire _1123;
    wire _1083;
    wire [3:0] _1081;
    reg _1082;
    wire _1084;
    wire [15:0] _1076;
    wire _1078;
    wire [15:0] _1067;
    wire [16:0] _1068;
    wire [16:0] _1069;
    reg [16:0] _1072;
    wire _1073;
    wire _1074;
    wire [15:0] _1063;
    wire _1065;
    wire _1047;
    wire [2:0] _1049;
    wire _1044;
    wire [2:0] _1046;
    wire _1050;
    wire [2:0] _1051;
    wire _1039;
    wire [2:0] _1041;
    wire _1036;
    wire [2:0] _1038;
    wire _1042;
    wire [2:0] _1043;
    wire _1052;
    wire [2:0] _1053;
    wire _1029;
    wire [2:0] _1031;
    wire _1026;
    wire [2:0] _1028;
    wire _1032;
    wire [2:0] _1033;
    wire _1021;
    wire [2:0] _1023;
    wire [7:0] _1017;
    wire _1018;
    wire [2:0] _1020;
    wire _1024;
    wire [2:0] _1025;
    wire _1034;
    wire [2:0] _1035;
    wire _1054;
    wire [2:0] _1055;
    wire [16:0] _1056;
    wire [111:0] _1013;
    wire [15:0] _1014;
    wire [16:0] _1015;
    wire [16:0] _1057;
    reg [16:0] _1060;
    wire [16:0] _1012;
    wire _1061;
    wire _1062;
    wire _1066;
    wire _1075;
    wire [1:0] _1008;
    reg [15:0] _1009;
    wire _1011;
    wire _1079;
    wire [7:0] _1002;
    wire _1004;
    wire _1005;
    wire _1001;
    wire _1006;
    wire [7:0] _995;
    wire [7:0] _993;
    wire [7:0] _994;
    wire [7:0] _996;
    wire _998;
    wire _999;
    wire _1007;
    wire _1080;
    wire _1085;
    wire _1124;
    wire _1125;
    wire _1129;
    wire f_fire2;
    wire [1:0] _1133;
    wire [1:0] f_policy;
    wire _852;
    wire [7:0] f_chgmask3;
    wire f_valid3;
    wire [7:0] _842;
    wire [7:0] f_chgmask2;
    wire f_valid2;
    wire [7:0] _836;
    wire [7:0] _830;
    wire [7:0] f_chgmask0;
    wire [7:0] _824;
    wire [7:0] f_watch;
    wire [7:0] _825;
    wire [7:0] _831;
    wire [7:0] _837;
    wire [7:0] f_relevant;
    wire [7:0] _844;
    wire _846;
    wire _847;
    wire f_amb_now;
    wire _849;
    wire _853;
    wire [7:0] _815;
    wire [7:0] _3456;
    wire [7:0] _3457;
    wire _3453;
    wire [7:0] _3455;
    wire _3452;
    wire [7:0] _3458;
    wire [7:0] _3460;
    wire [7:0] _146;
    reg [7:0] _814;
    wire [7:0] f_multi_eff;
    wire [7:0] _988;
    wire _990;
    wire _981;
    wire _977;
    wire _978;
    wire _975;
    wire _979;
    wire _982;
    wire [3:0] _972;
    wire _974;
    wire _983;
    wire _970;
    wire _966;
    wire _967;
    wire _964;
    wire _968;
    wire _971;
    wire _962;
    reg [2:0] _956;
    wire [15:0] _957;
    wire _958;
    wire _952;
    wire _959;
    wire _950;
    wire _960;
    wire _963;
    wire [1:0] _949;
    reg _984;
    wire [1:0] _148;
    wire [1:0] _3461;
    wire [1:0] _149;
    reg [1:0] _769;
    wire _771;
    wire _948;
    wire _985;
    wire _945;
    wire _3465;
    wire _3463;
    wire _3466;
    wire _3468;
    wire _3470;
    wire _150;
    reg _762;
    wire [15:0] _3477;
    wire [15:0] _3478;
    wire _3480;
    wire _3471;
    wire _3481;
    wire _3483;
    wire _3484;
    wire _3485;
    wire _3486;
    wire _3488;
    wire _3490;
    wire _151;
    reg _759;
    wire [15:0] _153;
    wire [15:0] _155;
    wire [15:0] _3528;
    wire [15:0] _3529;
    wire [15:0] _3530;
    wire _3532;
    wire _3503;
    wire _3504;
    wire _3506;
    wire _3507;
    wire _3508;
    wire _3509;
    wire _3511;
    wire _156;
    reg g_crc_bad;
    wire _3505;
    wire _3522;
    wire [5:0] _3520;
    wire _3521;
    wire _3523;
    wire _3524;
    wire _3525;
    wire _3526;
    wire _3527;
    wire _3515;
    wire _3513;
    wire _3512;
    wire _3514;
    wire _3516;
    wire _157;
    reg g_resid_chk;
    wire _3533;
    wire _3535;
    wire _3537;
    wire _158;
    reg _756;
    wire _3541;
    wire _3539;
    wire _3542;
    wire _3544;
    wire _3546;
    wire _159;
    reg _748;
    wire [15:0] _3553;
    wire [15:0] _3554;
    wire _3556;
    wire _3547;
    wire _3557;
    wire _3559;
    wire _3560;
    wire _3561;
    wire _3562;
    wire _3564;
    wire _3566;
    wire _160;
    reg _745;
    wire [15:0] _162;
    wire [15:0] _164;
    wire [15:0] _3604;
    wire [15:0] _3605;
    wire [15:0] _3606;
    wire _3608;
    wire _3579;
    wire _3580;
    wire _3582;
    wire _3583;
    wire _3584;
    wire _3585;
    wire _3587;
    wire _165;
    reg g_crc_bad_0;
    wire _3581;
    wire _3598;
    wire _3597;
    wire _3599;
    wire _3600;
    wire _3601;
    wire _3602;
    wire _3603;
    wire _3591;
    wire _3589;
    wire _3588;
    wire _3590;
    wire _3592;
    wire _166;
    reg g_resid_chk_0;
    wire _3609;
    wire _3611;
    wire _3613;
    wire _167;
    reg _742;
    wire [7:0] _169;
    wire [6:0] _733;
    wire [6:0] _732;
    wire _734;
    wire [15:0] _729;
    wire _3618;
    wire _3617;
    wire _3619;
    wire _3616;
    wire _3620;
    wire _3615;
    wire _3621;
    wire [14:0] _3614;
    wire [15:0] _3622;
    wire [15:0] _170;
    reg [15:0] _730;
    wire _731;
    wire [5:0] _726;
    wire [5:0] _3635;
    wire [5:0] _3633;
    wire [5:0] _3636;
    wire _2932;
    wire _2941;
    wire _172;
    wire _2942;
    wire _2933;
    wire _3629;
    wire _3625;
    wire _3623;
    wire _3624;
    wire _3626;
    wire _3630;
    wire f_rx_push;
    wire _2934;
    wire _3631;
    wire [5:0] _3637;
    reg [5:0] _3640;
    wire [5:0] _174;
    wire _727;
    wire _723;
    wire [6:0] _4893;
    wire [7:0] _4894;
    wire _4891;
    wire _4890;
    wire _4889;
    wire _4888;
    wire _4887;
    wire _4886;
    wire _4885;
    wire _4884;
    wire [7:0] _4892;
    wire [5:0] _4876;
    wire [5:0] _4874;
    wire [5:0] _4877;
    wire _2177;
    wire _3655;
    wire _3652;
    wire _176;
    wire _3653;
    wire _2173;
    wire _2174;
    wire _1823;
    wire [2:0] _1817;
    wire _1812;
    wire g_tx_bit;
    wire _1813;
    wire _1814;
    wire _1815;
    wire [2:0] _1818;
    wire _1820;
    wire _1821;
    wire _1787;
    wire _1822;
    wire _1824;
    reg _1827;
    wire _1783;
    wire [5:0] _1774;
    wire _1775;
    wire _1776;
    wire [9:0] _1770;
    wire _1772;
    wire _1773;
    wire _1777;
    wire _4863;
    wire _4864;
    wire _4865;
    wire [1:0] _4868;
    wire _4856;
    wire _4857;
    wire _4858;
    wire _4859;
    wire [1:0] _4861;
    wire [2:0] _4842;
    wire [2:0] _4839;
    wire _4835;
    wire _4833;
    wire _4834;
    wire _4836;
    wire [2:0] _4840;
    wire _4831;
    wire [2:0] _4843;
    wire _4844;
    wire [2:0] _4825;
    wire _4821;
    wire _4819;
    wire _4820;
    wire _4822;
    wire [2:0] _4826;
    wire _4817;
    wire [2:0] _4828;
    wire _4829;
    wire _4845;
    wire _4846;
    wire _4847;
    wire _4813;
    wire _4811;
    wire _4814;
    wire [15:0] _4806;
    wire _4807;
    wire _4804;
    wire _4808;
    wire _4802;
    wire _4803;
    wire _4809;
    wire _4815;
    wire _4848;
    wire [1:0] _4850;
    wire [1:0] _4852;
    wire [1:0] _4798;
    wire _4792;
    wire [1:0] _4794;
    wire [1:0] _4796;
    wire [1:0] _4799;
    wire _3876;
    wire _3877;
    wire _177;
    reg _3643;
    wire _3889;
    wire _3887;
    wire _3888;
    reg _3890;
    wire _3891;
    wire _3892;
    wire _3884;
    wire _3881;
    wire _3878;
    wire _3879;
    wire _3882;
    wire _3883;
    wire _3885;
    wire _3893;
    wire _3895;
    wire _3897;
    wire _3899;
    wire _3901;
    wire _178;
    reg f_lane0_out;
    wire _2101;
    wire _2102;
    wire _1722;
    wire _1719;
    wire _1712;
    wire _1710;
    wire [13:0] _1701;
    wire [15:0] _1702;
    wire [14:0] _1698;
    wire [15:0] _1699;
    wire [15:0] _1703;
    wire [14:0] _1695;
    wire [15:0] _1696;
    wire _1693;
    wire [15:0] _1704;
    reg [15:0] _1707;
    wire _1708;
    wire [13:0] _1685;
    wire [15:0] _1686;
    reg [15:0] _1689;
    wire _4776;
    wire _4777;
    wire [15:0] _4778;
    wire [15:0] _4780;
    wire [15:0] _4782;
    wire _3932;
    wire [16:0] _3928;
    wire _3929;
    wire [16:0] _3922;
    reg [16:0] _3925;
    wire [16:0] _3917;
    wire [16:0] _3916;
    wire [16:0] _3918;
    reg [16:0] _3921;
    wire [7:0] _180;
    wire [8:0] _3936;
    wire [7:0] _3938;
    wire [7:0] _3939;
    wire [7:0] _3940;
    wire [7:0] _3942;
    wire [7:0] _181;
    reg [7:0] _3910;
    wire [8:0] _3935;
    wire [8:0] _3937;
    wire _3943;
    wire _3944;
    wire _3945;
    wire _3947;
    wire _182;
    reg _3915;
    wire [16:0] _3926;
    wire [16:0] _3912;
    wire _3927;
    wire _3930;
    wire _3933;
    wire _3911;
    wire _3934;
    wire [15:0] _4784;
    wire _3906;
    wire _4774;
    wire _4767;
    wire _2342;
    wire _2335;
    wire [2:0] _184;
    wire [2:0] _4756;
    wire [2:0] _4757;
    wire [2:0] _4752;
    wire _4748;
    wire _4746;
    wire _4747;
    wire _4749;
    wire [2:0] _4753;
    wire _4744;
    wire [2:0] _4758;
    wire [2:0] _4759;
    wire [2:0] _4738;
    wire [2:0] _4739;
    wire [2:0] _4734;
    wire _4730;
    wire _4728;
    wire _4729;
    wire _4731;
    wire [2:0] _4735;
    wire _4726;
    wire [2:0] _4740;
    wire [7:0] _3963;
    wire [7:0] _3964;
    wire [7:0] _185;
    reg [7:0] g_lim;
    wire [15:0] _1766;
    wire [15:0] _187;
    wire [14:0] _3551;
    wire [15:0] _3552;
    wire [15:0] _3965;
    wire [15:0] _3966;
    wire [15:0] _3967;
    wire [15:0] _3969;
    wire [15:0] _188;
    reg [15:0] g_sr;
    wire [3:0] _3955;
    wire [3:0] _190;
    wire _3956;
    wire [3:0] _3957;
    wire [7:0] _3959;
    wire [5:0] _192;
    wire [7:0] _3953;
    wire [7:0] _3960;
    wire [15:0] _3961;
    wire _3962;
    wire _3990;
    wire [5:0] _3976;
    wire _3977;
    wire [9:0] _3972;
    wire _3974;
    wire _3970;
    wire _194;
    wire _3971;
    wire _3975;
    wire _3978;
    wire _3980;
    wire _3981;
    wire _3982;
    wire _3983;
    wire _3984;
    wire _3986;
    wire _3988;
    wire _195;
    reg g_len_cap;
    wire _3991;
    wire _3993;
    wire _196;
    reg g_len_known;
    wire [15:0] _1767;
    wire [15:0] _4718;
    wire [15:0] _4719;
    wire [15:0] _4720;
    wire _4701;
    wire _3872;
    wire _3871;
    wire _3870;
    wire _3869;
    wire _3868;
    wire _3867;
    wire _3866;
    wire _3862;
    wire _3861;
    wire _3860;
    wire _3859;
    wire _3858;
    wire _3857;
    wire _3856;
    wire [7:0] _4016;
    wire [7:0] _4015;
    wire [7:0] _4014;
    wire [7:0] _4013;
    wire [7:0] _4012;
    wire [7:0] _4011;
    wire [7:0] _4010;
    wire [7:0] _4009;
    wire [7:0] _4008;
    wire [7:0] _4007;
    wire [7:0] _4006;
    wire [7:0] _4005;
    wire [7:0] _4004;
    wire [7:0] _4003;
    wire [7:0] _4002;
    wire [7:0] _4001;
    wire [3:0] _3994;
    wire [3:0] _197;
    reg [3:0] _4000;
    reg [7:0] _4017;
    wire [7:0] _4018;
    wire [7:0] _198;
    reg [7:0] _3997;
    wire [7:0] _199;
    wire _3847;
    wire _3848;
    reg [7:0] _3849;
    wire _3841;
    wire _3842;
    reg [7:0] _3843;
    wire _3835;
    wire _3836;
    reg [7:0] _3837;
    wire _3829;
    wire _3830;
    reg [7:0] _3831;
    wire _3823;
    wire _3824;
    reg [7:0] _3825;
    wire _3817;
    wire _3818;
    reg [7:0] _3819;
    wire _3811;
    wire _3812;
    reg [7:0] _3813;
    wire _3805;
    wire _3806;
    reg [7:0] _3807;
    wire _3799;
    wire _3800;
    reg [7:0] _3801;
    wire _3793;
    wire _3794;
    reg [7:0] _3795;
    wire _3787;
    wire _3788;
    reg [7:0] _3789;
    wire _3781;
    wire _3782;
    reg [7:0] _3783;
    wire _3775;
    wire _3776;
    reg [7:0] _3777;
    wire _3769;
    wire _3770;
    reg [7:0] _3771;
    wire _3763;
    wire _3764;
    reg [7:0] _3765;
    wire _3757;
    wire _3758;
    reg [7:0] _3759;
    wire _3751;
    wire _3752;
    reg [7:0] _3753;
    wire _3745;
    wire _3746;
    reg [7:0] _3747;
    wire _3739;
    wire _3740;
    reg [7:0] _3741;
    wire _3733;
    wire _3734;
    reg [7:0] _3735;
    wire _3727;
    wire _3728;
    reg [7:0] _3729;
    wire _3721;
    wire _3722;
    reg [7:0] _3723;
    wire _3715;
    wire _3716;
    reg [7:0] _3717;
    wire _3709;
    wire _3710;
    reg [7:0] _3711;
    wire _3703;
    wire _3704;
    reg [7:0] _3705;
    wire _3697;
    wire _3698;
    reg [7:0] _3699;
    wire _3691;
    wire _3692;
    reg [7:0] _3693;
    wire _3685;
    wire _3686;
    reg [7:0] _3687;
    wire _3679;
    wire _3680;
    reg [7:0] _3681;
    wire _3673;
    wire _3674;
    reg [7:0] _3675;
    wire _3667;
    wire _3668;
    reg [7:0] _3669;
    wire [4:0] _4020;
    wire [4:0] _4021;
    wire [4:0] _200;
    reg [4:0] _3659;
    wire _3661;
    wire _3662;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _4029;
    wire [7:0] _4027;
    wire [7:0] _4030;
    wire [7:0] _201;
    reg [7:0] _4026;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _4071;
    wire [7:0] _4038;
    wire [7:0] _4036;
    wire [7:0] _4039;
    wire [7:0] _202;
    reg [7:0] _4035;
    wire [6:0] _4056;
    wire [7:0] _4057;
    wire [6:0] _4054;
    wire _4052;
    wire _4051;
    wire _4050;
    wire _4049;
    wire _4048;
    wire _4047;
    wire _4046;
    wire _4045;
    wire [2:0] _4043;
    wire [2:0] _4042;
    wire [2:0] _4041;
    wire [2:0] _4040;
    reg [2:0] _4044;
    reg _4053;
    wire [7:0] _4055;
    reg [7:0] _4058;
    wire [7:0] _4059;
    wire [7:0] _203;
    reg [7:0] _722;
    wire _4037;
    wire _4063;
    wire _4031;
    wire _4032;
    wire _4061;
    wire [1:0] _2254;
    wire [1:0] _2253;
    wire [1:0] _2252;
    wire [1:0] _2251;
    reg [1:0] _2255;
    wire [1:0] _2257;
    wire _2259;
    wire _2260;
    reg f_eng_push;
    wire _2269;
    wire _2266;
    wire _2267;
    wire _2265;
    wire _2268;
    wire _2270;
    wire _4064;
    wire _204;
    reg _2246;
    wire [7:0] _4070;
    wire _4028;
    wire _4068;
    wire _2208;
    wire _2209;
    wire _2210;
    wire _4022;
    wire _4023;
    wire _4066;
    wire _4069;
    wire _205;
    reg _2207;
    wire _2213;
    wire _2212;
    wire _2214;
    wire [7:0] _4072;
    wire [7:0] _4073;
    wire [7:0] _206;
    wire [7:0] _207;
    wire [7:0] _209;
    wire [7:0] _3649;
    reg [7:0] _3663;
    wire [4:0] _4611;
    wire _4608;
    wire _2360;
    wire _2361;
    wire _2362;
    wire _2358;
    wire _1555;
    wire _4597;
    wire _4598;
    wire _4599;
    wire [1:0] _4602;
    wire _4590;
    wire _4591;
    wire _4592;
    wire _4593;
    wire [1:0] _4595;
    wire [2:0] _4576;
    wire [2:0] _4573;
    wire _4569;
    wire _4567;
    wire _4568;
    wire _4570;
    wire [2:0] _4574;
    wire _4565;
    wire [2:0] _4577;
    wire _4578;
    wire [2:0] _4559;
    wire _4555;
    wire _4553;
    wire _4554;
    wire _4556;
    wire [2:0] _4560;
    wire _4551;
    wire [2:0] _4562;
    wire _4563;
    wire _4579;
    wire _4580;
    wire _4581;
    wire _4547;
    wire _4545;
    wire _4548;
    wire [15:0] _4540;
    wire _4541;
    wire _4538;
    wire _4542;
    wire _4536;
    wire _4537;
    wire _4543;
    wire _4549;
    wire _4582;
    wire [1:0] _4584;
    wire [1:0] _4586;
    wire [1:0] _4532;
    wire _4526;
    wire [1:0] _4528;
    wire [1:0] _4530;
    wire [1:0] _4533;
    wire _4104;
    wire _4105;
    wire _210;
    reg _4076;
    wire _4117;
    wire _4115;
    wire _4116;
    reg _4118;
    wire _4119;
    wire _4120;
    wire _1560;
    wire _1558;
    wire _1561;
    wire _1562;
    wire _1563;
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
    wire _211;
    reg f_lane1_out;
    wire _2144;
    wire _2145;
    wire _2138;
    wire _2139;
    wire _2135;
    wire _213;
    wire _2132;
    wire _2133;
    wire _2134;
    wire _2136;
    wire _2140;
    wire _2141;
    wire _2146;
    wire [1:0] _4535;
    wire _1503;
    wire _1504;
    reg _1500;
    wire _1501;
    wire _1493;
    wire _1492;
    wire _1491;
    wire _1490;
    wire _1489;
    wire _1488;
    wire _1487;
    wire _1486;
    wire [2:0] _215;
    reg _1494;
    reg _1497;
    wire _1502;
    wire _217;
    wire _1505;
    wire _1484;
    wire _1481;
    wire _1474;
    wire _1472;
    wire [13:0] _1463;
    wire [15:0] _1464;
    wire [14:0] _1460;
    wire [15:0] _1461;
    wire [15:0] _1465;
    wire [14:0] _1457;
    wire [15:0] _1458;
    wire _1455;
    wire [15:0] _1466;
    reg [15:0] _1469;
    wire _1470;
    wire [13:0] _1447;
    wire [15:0] _1448;
    reg [15:0] _1451;
    wire _4514;
    wire _4515;
    wire [15:0] _4516;
    wire [15:0] _4518;
    wire [15:0] _4520;
    wire _4160;
    wire [14:0] _1476;
    wire [15:0] _1477;
    reg [15:0] _1480;
    wire [16:0] _4156;
    wire _4157;
    wire [16:0] _4150;
    reg [16:0] _4153;
    wire [15:0] _219;
    wire [16:0] _4144;
    wire [16:0] _4146;
    reg [16:0] _4149;
    wire [7:0] _221;
    wire [8:0] _4164;
    wire [7:0] _4166;
    wire [7:0] _4167;
    wire [7:0] _4168;
    wire [7:0] _4170;
    wire [7:0] _222;
    reg [7:0] _4138;
    wire [8:0] _4163;
    wire [8:0] _4165;
    wire _4171;
    wire _4172;
    wire _4173;
    wire _4175;
    wire _223;
    reg _4143;
    wire [16:0] _4154;
    wire [16:0] _4140;
    wire _4155;
    wire _4158;
    wire _4161;
    wire _4139;
    wire _4162;
    wire [15:0] _4522;
    wire _4134;
    wire _4512;
    wire _2018;
    wire _1994;
    wire _1995;
    wire _4187;
    wire _4188;
    wire _4184;
    wire _4185;
    wire _4189;
    wire _4191;
    wire _1407;
    wire [11:0] _225;
    wire [12:0] _1395;
    wire _1401;
    wire _1402;
    wire _227;
    wire _4179;
    wire _228;
    reg _4178;
    wire _4180;
    wire _4181;
    wire _229;
    reg _2059;
    wire _4182;
    wire _230;
    wire _1403;
    wire _1404;
    wire _1405;
    wire _232;
    wire _1406;
    wire _1408;
    wire _4193;
    wire _4195;
    wire _233;
    reg _2029;
    wire _2024;
    wire _2025;
    wire _2021;
    wire _2022;
    wire _2023;
    wire _2026;
    wire f_pkt_gh;
    wire _4492;
    wire _4439;
    wire _1614;
    wire f_pkt_wr1;
    wire _1596;
    wire _1616;
    wire _1591;
    wire _1585;
    wire [2:0] _1579;
    wire _1574;
    wire g_tx_bit_0;
    wire _1575;
    wire _1576;
    wire _1577;
    wire [2:0] _1580;
    wire _1582;
    wire _1583;
    wire _1549;
    wire _1584;
    wire _1586;
    reg _1589;
    wire _1545;
    wire [5:0] _1536;
    wire _1537;
    wire _1538;
    wire [9:0] _1532;
    wire _1534;
    wire _1535;
    wire _1539;
    wire [2:0] _235;
    wire [2:0] _4431;
    wire [2:0] _4432;
    wire [2:0] _4427;
    wire _4423;
    wire _4421;
    wire _4422;
    wire _4424;
    wire [2:0] _4428;
    wire _4419;
    wire [2:0] _4433;
    wire [2:0] _4434;
    wire [2:0] _4413;
    wire [2:0] _4414;
    wire [2:0] _4409;
    wire _4405;
    wire _4403;
    wire _4404;
    wire _4406;
    wire [2:0] _4410;
    wire _4401;
    wire [2:0] _4415;
    wire [7:0] _4211;
    wire [7:0] _4212;
    wire [7:0] _236;
    reg [7:0] g_lim_0;
    wire [15:0] _1528;
    wire [15:0] _238;
    wire [14:0] _3475;
    wire [15:0] _3476;
    wire [15:0] _4213;
    wire [15:0] _4214;
    wire [15:0] _4215;
    wire [15:0] _4217;
    wire [15:0] _239;
    reg [15:0] g_sr_0;
    wire [3:0] _4203;
    wire [3:0] _241;
    wire _4204;
    wire [3:0] _4205;
    wire [7:0] _4207;
    wire [5:0] _243;
    wire [7:0] _4201;
    wire [7:0] _4208;
    wire [15:0] _4209;
    wire _4210;
    wire _4238;
    wire [5:0] _4224;
    wire _4225;
    wire [9:0] _4220;
    wire _4222;
    wire _4218;
    wire _245;
    wire _4219;
    wire _4223;
    wire _4226;
    wire _4228;
    wire _4229;
    wire _4230;
    wire _4231;
    wire _4232;
    wire _4234;
    wire _4236;
    wire _246;
    reg g_len_cap_0;
    wire _4239;
    wire _4241;
    wire _247;
    reg g_len_known_0;
    wire [15:0] _1529;
    wire [15:0] _4393;
    wire [15:0] _4394;
    wire [15:0] _4395;
    wire _4376;
    wire _4100;
    wire _4099;
    wire _4098;
    wire _4097;
    wire _4096;
    wire _4095;
    wire _4094;
    wire _4090;
    wire _4089;
    wire _4088;
    wire _4087;
    wire _4086;
    wire _4085;
    wire _4084;
    wire [7:0] _4285;
    wire [7:0] _4284;
    wire [7:0] _4283;
    wire [7:0] _4282;
    wire [7:0] _4281;
    wire [7:0] _4280;
    wire [7:0] _4279;
    wire [7:0] _4278;
    wire [7:0] _4277;
    wire [7:0] _4276;
    wire [7:0] _4275;
    wire [7:0] _4274;
    wire [7:0] _4273;
    wire [7:0] _4272;
    wire [7:0] _4271;
    wire [7:0] _4270;
    wire [11:0] _4258;
    wire [11:0] _4259;
    wire [11:0] _4256;
    wire _1628;
    wire _1629;
    wire _1625;
    wire _1626;
    wire [11:0] _249;
    wire _1621;
    wire _1627;
    wire _1630;
    wire _2013;
    wire _2008;
    wire _2003;
    wire _4251;
    wire _4253;
    wire _250;
    reg _2001;
    wire _1997;
    wire _1998;
    wire _2002;
    wire _2004;
    wire _2009;
    wire _2014;
    wire f_pkt_tx_req1;
    wire _4254;
    wire [11:0] _4257;
    wire [11:0] _4260;
    wire [11:0] _4262;
    wire [11:0] _251;
    reg [11:0] _1620;
    wire [12:0] _1623;
    wire [11:0] _253;
    wire [12:0] _1622;
    wire [12:0] f_pkt_addr1;
    wire [3:0] _4263;
    wire [3:0] _254;
    reg [3:0] _4269;
    reg [7:0] _4286;
    wire [7:0] _4287;
    wire [7:0] _255;
    reg [7:0] _4266;
    wire [7:0] _256;
    wire _4077;
    wire _4078;
    wire [7:0] _4079;
    wire _257;
    wire _2356;
    wire _2354;
    wire _2355;
    wire _2357;
    wire [7:0] _4081;
    wire [6:0] _1646;
    wire [7:0] _1647;
    wire [6:0] _1638;
    wire [7:0] _1645;
    wire [7:0] _1648;
    wire [7:0] _4292;
    wire [7:0] _4293;
    wire [7:0] _4294;
    wire [7:0] _4295;
    wire [7:0] _4288;
    wire [7:0] _4289;
    wire [7:0] _4290;
    wire [7:0] _4291;
    wire [7:0] _4296;
    wire [7:0] _258;
    reg [7:0] g_byte;
    wire _2351;
    wire _2348;
    wire _2349;
    wire _2352;
    wire [7:0] _4082;
    wire _4083;
    wire [7:0] _4091;
    wire _260;
    wire [7:0] _4092;
    wire _4093;
    wire [2:0] _4304;
    wire [2:0] _4305;
    wire [2:0] _4306;
    wire [2:0] _4307;
    wire [2:0] _4308;
    wire [2:0] _4298;
    wire [2:0] _4299;
    wire [2:0] _4300;
    wire [2:0] _4301;
    wire [2:0] _4302;
    wire [2:0] _4309;
    wire [2:0] _4311;
    wire [2:0] _261;
    reg [2:0] g_bitpos;
    reg _4101;
    wire _263;
    wire [31:0] _265;
    wire [30:0] _4364;
    wire [31:0] _4366;
    wire _4357;
    wire _4358;
    wire [31:0] _4360;
    wire [30:0] _4354;
    wire [31:0] _4356;
    wire [31:0] _4361;
    wire [5:0] _267;
    wire [5:0] _4350;
    wire _4351;
    wire _4352;
    wire [9:0] _4345;
    wire _4347;
    wire _4348;
    wire _269;
    wire _4344;
    wire _4349;
    wire _4353;
    wire [31:0] _4362;
    wire [31:0] _4363;
    wire [5:0] _271;
    wire [5:0] _4321;
    wire [5:0] _4322;
    wire [5:0] _4323;
    wire [5:0] _4324;
    wire [5:0] _4315;
    wire [5:0] _4316;
    wire [5:0] _4317;
    wire [5:0] _4318;
    wire [5:0] _4319;
    wire [5:0] _4325;
    wire [5:0] _4326;
    wire [5:0] _4328;
    wire [5:0] _272;
    reg [5:0] g_left;
    wire _1570;
    wire _1571;
    wire _3495;
    wire _3494;
    wire _3496;
    wire _3497;
    wire [31:0] _4367;
    wire [31:0] _4368;
    wire [31:0] _4369;
    wire [31:0] _274;
    wire _4335;
    wire _4336;
    wire [31:0] _4338;
    wire [30:0] _4332;
    wire [31:0] _4334;
    wire [31:0] _4339;
    wire [30:0] _4329;
    wire [31:0] _4331;
    wire [31:0] _4340;
    wire [31:0] _4341;
    wire [31:0] _4342;
    wire [31:0] _4343;
    wire [31:0] _4370;
    wire [31:0] _4371;
    wire [31:0] _4373;
    wire [31:0] _275;
    reg [31:0] g_crc;
    wire _3501;
    wire _3502;
    wire _4102;
    wire _4103;
    wire _4374;
    wire _4375;
    wire _4377;
    wire _4379;
    wire _276;
    reg g_last;
    wire _2158;
    wire _2155;
    wire _2159;
    wire _4381;
    wire _4382;
    wire _4383;
    wire _4385;
    wire _277;
    reg g_prev;
    wire _1643;
    wire _1640;
    wire _1644;
    wire _2160;
    wire _2161;
    wire _2162;
    wire [15:0] _4396;
    wire [15:0] _4387;
    wire [15:0] _4388;
    wire [15:0] _4389;
    wire [15:0] _4390;
    wire [15:0] _4391;
    wire [15:0] _4397;
    wire [15:0] _4399;
    wire [15:0] _278;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _1565;
    wire _1572;
    wire [2:0] _4416;
    wire [2:0] _4417;
    wire [2:0] _4435;
    wire [2:0] _4437;
    wire [2:0] _279;
    reg [2:0] g_run;
    wire _1514;
    wire [1:0] _281;
    wire _1509;
    wire _1510;
    wire _1515;
    wire _1516;
    wire _1517;
    wire _1531;
    wire _1540;
    wire _1546;
    wire _1590;
    wire f_pkt_push1;
    wire _1617;
    wire f_pkt_acc1;
    wire _4441;
    wire _4443;
    wire _282;
    reg f_pkt_wv1;
    wire _2016;
    wire _2017;
    wire _4490;
    wire _1990;
    wire _1991;
    wire [6:0] _1397;
    wire _4447;
    wire [6:0] _284;
    wire _4445;
    wire _4448;
    wire [6:0] _4450;
    wire [6:0] _4451;
    wire [6:0] _285;
    reg [6:0] _1398;
    wire [12:0] _1400;
    wire _1850;
    wire _1851;
    wire [12:0] _1845;
    wire [11:0] _287;
    wire [12:0] _1844;
    wire [12:0] f_pkt_addr0;
    wire _1847;
    wire _1848;
    wire [11:0] _289;
    wire [11:0] _4470;
    wire [11:0] _4467;
    wire _4465;
    wire [11:0] _4468;
    wire [1:0] _4454;
    wire [1:0] _4456;
    wire [1:0] _290;
    reg [1:0] _1612;
    wire _1836;
    wire _1608;
    wire f_rmw_go;
    wire f_pkt_wr0;
    wire _4458;
    wire _4460;
    wire _4462;
    wire _291;
    reg f_pkt_wv0;
    wire _1834;
    wire _1838;
    wire _1829;
    wire f_pkt_push0;
    wire _1839;
    wire f_pkt_acc0;
    wire [11:0] _4471;
    wire [11:0] _4473;
    wire [11:0] _292;
    reg [11:0] _1842;
    wire _1843;
    wire _1849;
    wire _1852;
    wire _4480;
    wire _4482;
    wire _4484;
    wire _293;
    reg _1986;
    wire _1987;
    wire _1982;
    wire _1977;
    wire _4486;
    wire _4488;
    wire _294;
    reg _1975;
    wire _1971;
    wire _1972;
    wire _1976;
    wire _1978;
    wire _1983;
    wire _1988;
    wire f_pkt_tx_req0;
    wire _1992;
    wire f_pkt_g0;
    wire _4489;
    wire _4491;
    wire _4493;
    wire _296;
    wire f_spec_we;
    wire _4495;
    wire _297;
    reg _1599;
    wire _1969;
    wire _1605;
    wire _299;
    wire _1604;
    wire f_store_we;
    wire _1601;
    wire f_fetch_rd;
    wire _1603;
    wire _1607;
    wire _1968;
    wire _1970;
    wire _1996;
    wire f_pkt_g1;
    wire _4496;
    wire _4498;
    wire _4500;
    wire _300;
    reg _2012;
    wire _4505;
    wire _4501;
    wire _4502;
    wire _4503;
    wire _4507;
    wire _4249;
    wire _4509;
    wire _4245;
    wire _4243;
    wire _4246;
    wire _4247;
    wire _4511;
    wire _301;
    reg _2007;
    wire _4513;
    wire _302;
    wire _1550;
    wire _304;
    wire _1551;
    wire _1552;
    wire _1553;
    wire _4131;
    wire _753;
    wire _4130;
    wire _4132;
    wire _4133;
    wire _4135;
    wire [15:0] _4523;
    wire [15:0] _4525;
    wire [15:0] _305;
    reg [15:0] _1445;
    wire _1452;
    wire _1453;
    wire _1442;
    wire _1454;
    wire _1471;
    wire _1473;
    wire _1482;
    wire [1:0] _307;
    wire _1438;
    wire _1439;
    wire _1436;
    wire _1440;
    wire _1433;
    reg _1430;
    wire _1423;
    wire _1422;
    wire _1421;
    wire _1420;
    wire _1419;
    wire _1418;
    wire _1417;
    wire _1416;
    wire [2:0] _309;
    reg _1424;
    reg _1427;
    wire _1431;
    wire _1432;
    wire _1434;
    wire _1441;
    wire _1485;
    wire _311;
    wire _1506;
    wire _313;
    wire _1415;
    wire _1507;
    wire [1:0] _4587;
    wire _1548;
    wire [1:0] _4589;
    wire _4313;
    wire [1:0] _4596;
    wire _2131;
    wire [1:0] _4603;
    wire _2128;
    wire _2129;
    wire [1:0] _4605;
    wire [1:0] _314;
    reg [1:0] g_mode;
    wire _1414;
    wire _1554;
    wire _1556;
    wire _1564;
    wire _2353;
    wire _2359;
    wire _2363;
    wire _2344;
    wire _2345;
    wire _2346;
    wire _2347;
    wire _2364;
    wire _2329;
    wire _2327;
    wire _2330;
    wire _4606;
    wire _4607;
    wire _315;
    wire _4609;
    wire [4:0] _4612;
    wire [4:0] _316;
    reg [4:0] _3648;
    reg [7:0] _3850;
    wire _3644;
    wire _3645;
    wire [7:0] _3851;
    wire _317;
    wire _2340;
    wire _2338;
    wire _2339;
    wire _2341;
    wire [7:0] _3853;
    wire [6:0] _1868;
    wire [7:0] _1869;
    wire [6:0] _1860;
    wire [7:0] _1867;
    wire [7:0] _1870;
    wire [7:0] _4617;
    wire [7:0] _4618;
    wire [7:0] _4619;
    wire [7:0] _4620;
    wire [7:0] _4613;
    wire [7:0] _4614;
    wire [7:0] _4615;
    wire [7:0] _4616;
    wire [7:0] _4621;
    wire [7:0] _318;
    reg [7:0] g_byte_0;
    wire [7:0] _3854;
    wire _3855;
    wire [7:0] _3863;
    wire _320;
    wire [7:0] _3864;
    wire _3865;
    wire [2:0] _4629;
    wire [2:0] _4630;
    wire [2:0] _4631;
    wire [2:0] _4632;
    wire [2:0] _4633;
    wire [2:0] _4623;
    wire [2:0] _4624;
    wire [2:0] _4625;
    wire [2:0] _4626;
    wire [2:0] _4627;
    wire [2:0] _4634;
    wire [2:0] _4636;
    wire [2:0] _321;
    reg [2:0] g_bitpos_0;
    reg _3873;
    wire _323;
    wire [31:0] _325;
    wire [30:0] _4689;
    wire [31:0] _4691;
    wire _4682;
    wire _4683;
    wire [31:0] _4685;
    wire [30:0] _4679;
    wire [31:0] _4681;
    wire [31:0] _4686;
    wire [5:0] _327;
    wire [5:0] _4675;
    wire _4676;
    wire _4677;
    wire [9:0] _4670;
    wire _4672;
    wire _4673;
    wire _329;
    wire _4669;
    wire _4674;
    wire _4678;
    wire [31:0] _4687;
    wire [31:0] _4688;
    wire [5:0] _331;
    wire [5:0] _4646;
    wire [5:0] _4647;
    wire [5:0] _4648;
    wire [5:0] _4649;
    wire [5:0] _4640;
    wire [5:0] _4641;
    wire [5:0] _4642;
    wire [5:0] _4643;
    wire [5:0] _4644;
    wire [5:0] _4650;
    wire [5:0] _4651;
    wire [5:0] _4653;
    wire [5:0] _332;
    reg [5:0] g_left_0;
    wire _1808;
    wire _1809;
    wire _3571;
    wire _3570;
    wire _3572;
    wire _3573;
    wire [31:0] _4692;
    wire _1754;
    wire [31:0] _4693;
    wire [31:0] _4694;
    wire [31:0] _334;
    wire _4660;
    wire _4661;
    wire [31:0] _4663;
    wire [30:0] _4657;
    wire [31:0] _4659;
    wire [31:0] _4664;
    wire [30:0] _4654;
    wire [31:0] _4656;
    wire [31:0] _4665;
    wire [31:0] _4666;
    wire [31:0] _4667;
    wire [31:0] _4668;
    wire [31:0] _4695;
    wire [31:0] _4696;
    wire [31:0] _4698;
    wire [31:0] _335;
    reg [31:0] g_crc_0;
    wire _3577;
    wire _3578;
    wire _3874;
    wire _3875;
    wire _4699;
    wire _4700;
    wire _4702;
    wire _4704;
    wire _336;
    reg g_last_0;
    wire _2115;
    wire _2112;
    wire _2116;
    wire _4706;
    wire _4707;
    wire _4708;
    wire _4710;
    wire _337;
    reg g_prev_0;
    wire _1865;
    wire _1862;
    wire _1866;
    wire _2117;
    wire _2118;
    wire _2119;
    wire [15:0] _4721;
    wire [15:0] _4712;
    wire [15:0] _4713;
    wire [15:0] _4714;
    wire [15:0] _4715;
    wire [15:0] _4716;
    wire [15:0] _4722;
    wire [15:0] _4724;
    wire [15:0] _338;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _1803;
    wire _1810;
    wire [2:0] _4741;
    wire [2:0] _4742;
    wire [2:0] _4760;
    wire [2:0] _4762;
    wire [2:0] _339;
    reg [2:0] g_run_0;
    wire _1752;
    wire [1:0] _341;
    wire _1747;
    wire _1748;
    wire _1753;
    wire _2332;
    wire _2333;
    wire _2336;
    wire _1741;
    wire _1742;
    reg _1738;
    wire _1739;
    wire _1731;
    wire _1730;
    wire _1729;
    wire _1728;
    wire _1727;
    wire _1726;
    wire _1725;
    wire _1724;
    wire [2:0] _343;
    reg _1732;
    reg _1735;
    wire _1740;
    wire _345;
    wire _1743;
    wire [15:0] _347;
    wire [14:0] _1714;
    wire [15:0] _1715;
    reg [15:0] _1718;
    wire _1798;
    wire _1796;
    wire _1799;
    wire _1800;
    wire _1801;
    wire _1793;
    wire _1792;
    wire _1794;
    wire _1802;
    wire _2337;
    wire _2343;
    wire _4763;
    wire _4764;
    wire _4765;
    wire _4769;
    wire _4464;
    wire _4771;
    wire _4477;
    wire _4475;
    wire _4478;
    wire _4479;
    wire _4773;
    wire _348;
    reg _1981;
    wire _4775;
    wire _349;
    wire _1788;
    wire _351;
    wire _1789;
    wire _1790;
    wire _1791;
    wire _3903;
    wire _739;
    wire _3902;
    wire _3904;
    wire _3905;
    wire _3907;
    wire [15:0] _4785;
    wire [15:0] _4787;
    wire [15:0] _352;
    reg [15:0] _1683;
    wire _1690;
    wire _1691;
    wire _1680;
    wire _1692;
    wire _1709;
    wire _1711;
    wire _1720;
    wire _1676;
    wire _1677;
    wire _1674;
    wire _1678;
    wire _1671;
    reg _1668;
    wire _1661;
    wire _1660;
    wire _1659;
    wire _1658;
    wire _1657;
    wire _1656;
    wire _1655;
    wire _1654;
    wire [2:0] _354;
    reg _1662;
    reg _1665;
    wire _1669;
    wire _1670;
    wire _1672;
    wire _1679;
    wire _1723;
    wire _1744;
    wire [1:0] _356;
    wire _2095;
    wire _2096;
    wire _358;
    wire _2092;
    wire _360;
    wire _362;
    wire _2089;
    wire _2090;
    wire _2091;
    wire _2093;
    wire _2097;
    wire _2098;
    wire _2103;
    wire [1:0] _4801;
    wire [1:0] _4853;
    wire _1786;
    wire [1:0] _4855;
    wire _4638;
    wire [1:0] _4862;
    wire _2088;
    wire [1:0] _4869;
    wire [2:0] _3195;
    wire [2:0] _3194;
    wire [2:0] _3193;
    wire [2:0] _3192;
    reg [2:0] _3196;
    wire _3188;
    wire _3187;
    wire _3186;
    wire _3185;
    reg _3189;
    wire _4788;
    wire _4789;
    wire [2:0] _4791;
    wire [2:0] _363;
    wire _2085;
    wire _2086;
    wire [1:0] _4871;
    wire [1:0] _364;
    reg [1:0] g_mode_0;
    wire _1652;
    wire _1653;
    wire _1745;
    wire _1755;
    wire _1769;
    wire _1778;
    wire _1784;
    wire _1828;
    wire _2175;
    wire _3627;
    wire _366;
    wire _3628;
    wire _367;
    wire _3654;
    wire _3656;
    wire _4872;
    wire [5:0] _4878;
    reg [5:0] _4881;
    wire [5:0] _368;
    wire _725;
    wire [7:0] _4883;
    wire [1:0] _2324;
    wire [1:0] _2322;
    wire [1:0] _2321;
    wire [1:0] _2320;
    wire [1:0] _2319;
    reg [1:0] _2323;
    wire [1:0] _2325;
    reg [7:0] _4895;
    wire [7:0] _4896;
    wire [7:0] _369;
    reg [7:0] _718;
    wire _719;
    wire [7:0] _4907;
    wire [7:0] _4906;
    wire [7:0] _4905;
    wire [1:0] _4902;
    wire [111:0] _838;
    wire [1:0] _4900;
    wire [111:0] _832;
    wire [1:0] _4899;
    wire [1:0] _4898;
    wire [1:0] _4897;
    reg [1:0] _4901;
    wire [1:0] _4903;
    reg [7:0] _4908;
    wire [7:0] _4909;
    wire [7:0] _370;
    reg [7:0] _713;
    wire _715;
    wire [3:0] _943;
    reg _944;
    wire _946;
    wire [15:0] _938;
    wire _940;
    wire [15:0] _929;
    wire [16:0] _930;
    wire [16:0] _931;
    reg [16:0] _934;
    wire _935;
    wire _936;
    wire [15:0] _925;
    wire _927;
    wire [2:0] _673;
    wire [2:0] _4924;
    wire _4920;
    wire _4921;
    wire _4918;
    wire _4922;
    wire [2:0] _4925;
    wire _4915;
    wire _4916;
    wire _4914;
    wire _4917;
    wire [2:0] _4927;
    wire _4911;
    wire [2:0] _4913;
    wire _4910;
    wire [2:0] _4928;
    wire [2:0] _371;
    reg [2:0] _669;
    wire _671;
    wire [2:0] _674;
    wire _664;
    wire _665;
    wire _663;
    wire _666;
    wire [2:0] _676;
    wire _660;
    wire _661;
    wire [2:0] _677;
    wire _909;
    wire [2:0] _911;
    wire [2:0] _652;
    wire [2:0] _4943;
    wire _4939;
    wire _4940;
    wire _4937;
    wire _4941;
    wire [2:0] _4944;
    wire _4934;
    wire _4935;
    wire _4933;
    wire _4936;
    wire [2:0] _4946;
    wire _4930;
    wire [2:0] _4932;
    wire _4929;
    wire [2:0] _4947;
    wire [2:0] _372;
    reg [2:0] _648;
    wire _650;
    wire [2:0] _653;
    wire _643;
    wire _644;
    wire _642;
    wire _645;
    wire [2:0] _655;
    wire _639;
    wire _640;
    wire [2:0] _656;
    wire _906;
    wire [2:0] _908;
    wire _912;
    wire [2:0] _913;
    wire [2:0] _629;
    wire [2:0] _4962;
    wire _4958;
    wire _4959;
    wire _4956;
    wire _4960;
    wire [2:0] _4963;
    wire _4953;
    wire _4954;
    wire _4952;
    wire _4955;
    wire [2:0] _4965;
    wire _4949;
    wire [2:0] _4951;
    wire _4948;
    wire [2:0] _4966;
    wire [2:0] _373;
    reg [2:0] _625;
    wire _627;
    wire [2:0] _630;
    wire _620;
    wire _621;
    wire _619;
    wire _622;
    wire [2:0] _632;
    wire _616;
    wire _617;
    wire [2:0] _633;
    wire _901;
    wire [2:0] _903;
    wire [2:0] _608;
    wire [2:0] _4981;
    wire _4977;
    wire _4978;
    wire _4975;
    wire _4979;
    wire [2:0] _4982;
    wire _4972;
    wire _4973;
    wire _4971;
    wire _4974;
    wire [2:0] _4984;
    wire _4968;
    wire [2:0] _4970;
    wire _4967;
    wire [2:0] _4985;
    wire [2:0] _374;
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
    wire _898;
    wire [2:0] _900;
    wire _904;
    wire [2:0] _905;
    wire _914;
    wire [2:0] _915;
    wire [2:0] _583;
    wire [2:0] _5000;
    wire _4996;
    wire _4997;
    wire _4994;
    wire _4998;
    wire [2:0] _5001;
    wire _4991;
    wire _4992;
    wire _4990;
    wire _4993;
    wire [2:0] _5003;
    wire _4987;
    wire [2:0] _4989;
    wire _4986;
    wire [2:0] _5004;
    wire [2:0] _375;
    reg [2:0] _579;
    wire _581;
    wire [2:0] _584;
    wire _574;
    wire _575;
    wire _573;
    wire _576;
    wire [2:0] _586;
    wire _570;
    wire _571;
    wire [2:0] _587;
    wire _891;
    wire [2:0] _893;
    wire [2:0] _562;
    wire [2:0] _5019;
    wire _5015;
    wire _5016;
    wire _5013;
    wire _5017;
    wire [2:0] _5020;
    wire _5010;
    wire _5011;
    wire _5009;
    wire _5012;
    wire [2:0] _5022;
    wire _5006;
    wire [2:0] _5008;
    wire _5005;
    wire [2:0] _5023;
    wire [2:0] _376;
    reg [2:0] _558;
    wire _560;
    wire [2:0] _563;
    wire _553;
    wire _554;
    wire _552;
    wire _555;
    wire [2:0] _565;
    wire _549;
    wire _550;
    wire [2:0] _566;
    wire _888;
    wire [2:0] _890;
    wire _894;
    wire [2:0] _895;
    wire [2:0] _539;
    wire [2:0] _5038;
    wire _5034;
    wire _5035;
    wire _5032;
    wire _5036;
    wire [2:0] _5039;
    wire _5029;
    wire _5030;
    wire _5028;
    wire _5031;
    wire [2:0] _5041;
    wire _5025;
    wire [2:0] _5027;
    wire _5024;
    wire [2:0] _5042;
    wire [2:0] _377;
    reg [2:0] _535;
    wire _537;
    wire [2:0] _540;
    wire _530;
    wire _531;
    wire _529;
    wire _532;
    wire [2:0] _542;
    wire _526;
    wire _527;
    wire [2:0] _543;
    wire _883;
    wire [2:0] _885;
    wire [2:0] _518;
    wire [2:0] _5057;
    wire _5053;
    wire _5054;
    wire _5051;
    wire _5055;
    wire [2:0] _5058;
    wire _5048;
    wire _5049;
    wire _5047;
    wire _5050;
    wire [2:0] _5060;
    wire _5044;
    wire [2:0] _5046;
    wire _5043;
    wire [2:0] _5061;
    wire [2:0] _378;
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
    wire [7:0] _879;
    wire _880;
    wire [2:0] _882;
    wire _886;
    wire [2:0] _887;
    wire _896;
    wire [2:0] _897;
    wire _916;
    wire [2:0] _917;
    wire [16:0] _918;
    wire _5064;
    wire [127:0] _5065;
    wire _5062;
    wire [127:0] _5066;
    wire [127:0] _379;
    reg [127:0] _427;
    wire _494;
    wire _495;
    wire [127:0] _496;
    wire _5069;
    wire [127:0] _5070;
    wire _5067;
    wire [127:0] _5071;
    wire [127:0] _380;
    reg [127:0] _424;
    wire _490;
    wire _491;
    wire [127:0] _492;
    wire _5074;
    wire [127:0] _5075;
    wire _5072;
    wire [127:0] _5076;
    wire [127:0] _381;
    reg [127:0] _421;
    wire _486;
    wire _487;
    wire [127:0] _488;
    wire [127:0] _383;
    wire _482;
    wire _483;
    wire [127:0] _484;
    wire [511:0] _497;
    wire [111:0] _875;
    wire [15:0] _876;
    wire [16:0] _877;
    wire [16:0] _919;
    reg [16:0] _922;
    wire gnd;
    wire [16:0] _874;
    wire _923;
    wire _924;
    wire _928;
    wire _937;
    wire [15:0] _5104;
    wire _5100;
    wire _5101;
    wire _5102;
    wire [15:0] _5105;
    wire _5084;
    wire _5085;
    wire [15:0] _5107;
    wire [15:0] _5109;
    wire [15:0] _384;
    reg [15:0] _470;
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
    wire [8:0] _385;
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
    wire [15:0] _386;
    reg [15:0] _467;
    wire [1:0] _870;
    reg [15:0] _871;
    wire _873;
    wire _941;
    reg [7:0] _452;
    wire [7:0] f_chg_now;
    wire _5128;
    wire [7:0] _5130;
    wire _5127;
    wire [7:0] _5131;
    wire [7:0] _5133;
    wire [7:0] _387;
    reg [7:0] _449;
    wire [7:0] f_changed_all;
    wire [7:0] _864;
    wire _866;
    wire _867;
    wire [7:0] f_chgmask1;
    wire _863;
    wire _868;
    wire [7:0] _857;
    wire [7:0] _855;
    wire vdd;
    wire _389;
    wire _391;
    wire [7:0] _393;
    reg [7:0] _433;
    reg [7:0] _436;
    wire [7:0] _856;
    wire [7:0] _858;
    wire _860;
    wire [111:0] _826;
    wire f_valid1;
    wire _861;
    wire _869;
    wire _942;
    wire _947;
    wire _986;
    wire _987;
    wire _991;
    wire f_fire1;
    wire [1:0] _1135;
    wire [1:0] f_winner;
    reg [2:0] _5081;
    wire [2:0] _5083;
    wire _5134;
    wire _2248;
    wire f_in_fetch;
    wire _2249;
    wire _2250;
    wire _5135;
    wire [15:0] _5144;
    wire [15:0] _5146;
    wire [15:0] _394;
    reg [15:0] _464;
    wire [1:0] _2501;
    reg [15:0] _2502;
    wire [15:0] _2500;
    wire _2503;
    wire [63:0] _821;
    wire _2498;
    wire _2496;
    wire _2497;
    wire _2499;
    wire _2504;
    wire _2509;
    wire _2517;
    wire f_viol_now;
    wire [2:0] _5152;
    wire [2:0] _5155;
    wire _5148;
    wire [2:0] _5156;
    wire _5147;
    wire [2:0] _5159;
    wire [2:0] _5161;
    wire [2:0] _395;
    reg [2:0] f_beat;
    wire _5164;
    wire [127:0] _5165;
    wire _5162;
    wire [127:0] _5166;
    wire [127:0] _396;
    reg [127:0] _418;
    wire [511:0] _428;
    wire [111:0] _429;
    wire f_valid0;
    wire _443;
    wire _460;
    wire _709;
    wire _766;
    wire _810;
    wire f_in_eval;
    wire _811;
    wire _820;
    wire f_fire0;
    wire _1221;
    wire _1222;
    wire _1317;
    wire [1:0] _5185;
    wire _5170;
    wire [1:0] _5172;
    wire _5168;
    wire [1:0] _5186;
    wire _5167;
    wire [1:0] _5189;
    wire _398;
    wire [1:0] _5191;
    wire [1:0] _5193;
    wire [1:0] _399;
    reg [1:0] _413;
    wire _1375;
    wire _401;
    wire _3302;
    wire _3304;
    wire _5195;
    wire _5205;
    wire _402;
    reg f_sweeping;
    wire _5218;
    wire _403;
    reg f_image_valid;
    wire _405;
    wire _2446;
    wire _2447;
    wire [7:0] _5242;
    wire [7:0] _406;
    reg [7:0] f_pout;
    wire _3227;
    wire [23:0] _408;
    wire [2:0] _3223;
    reg _3234;
    wire [7:0] _3298;
    wire [7:0] _5244;
    assign _1368 = _93[11:0];
    assign _1365 = _1358 < _1355;
    assign _1366 = _1340 & _1365;
    assign _1367 = _1366 ? _1355 : _1358;
    assign _1369 = _1367 < _1368;
    assign _1370 = _1369 ? _1368 : _1367;
    assign _1371 = _1351 ? _1367 : _1370;
    assign _1357 = 12'b000000000000;
    assign _1214 = 12'b111111111111;
    assign _1211 = _1209[11:0];
    assign _1208 = 13'b0000000000000;
    assign _1205 = 10'b0000000000;
    assign _1206 = { _1205,
                     _1202 };
    assign _1207 = _1198 - _1206;
    assign _1201 = 3'b000;
    always @* begin
        case (f_winner)
        0:
            _1181 <= _780;
        1:
            _1181 <= _956;
        2:
            _1181 <= _1094;
        default:
            _1181 <= _1180;
        endcase
    end
    assign _1 = _1181;
    always @(posedge _391) begin
        if (_389)
            _1202 <= _1201;
        else
            _1202 <= _1;
    end
    assign _1203 = { _1205,
                     _1202 };
    assign _1188 = 13'b1111111111111;
    assign _1187 = _1185[12:0];
    assign _1182 = 16'b0001111111111111;
    assign _1186 = _1182 < _1185;
    assign _1189 = _1186 ? _1188 : _1187;
    assign _2 = _1189;
    always @(posedge _391) begin
        if (_389)
            _1198 <= _1208;
        else
            _1198 <= _2;
    end
    assign _1204 = _1198 < _1203;
    assign _1209 = _1204 ? _1208 : _1207;
    assign _1195 = 13'b0111111111111;
    assign _1210 = _1195 < _1209;
    assign _1213 = _1210 ? _1214 : _1211;
    assign _1193 = 1'b0;
    assign _1190 = 16'b1111111111111111;
    assign _1191 = _1185 == _1190;
    assign _3 = _1191;
    always @(posedge _391) begin
        if (_389)
            _1194 <= _1193;
        else
            _1194 <= _3;
    end
    assign _1215 = _1194 ? _1214 : _1213;
    assign _4 = _1215;
    always @(posedge _391) begin
        if (_389)
            _1358 <= _1357;
        else
            _1358 <= _4;
    end
    assign _1218 = _1185[11:0];
    always @* begin
        case (f_winner)
        0:
            _1184 <= _461;
        1:
            _1184 <= _870;
        2:
            _1184 <= _1008;
        default:
            _1184 <= _1183;
        endcase
    end
    always @* begin
        case (_1184)
        0:
            _1185 <= _464;
        1:
            _1185 <= _467;
        2:
            _1185 <= _470;
        default:
            _1185 <= _470;
        endcase
    end
    assign _1216 = 16'b0000111111111111;
    assign _1217 = _1216 < _1185;
    assign _1220 = _1217 ? _1214 : _1218;
    assign _5 = _1220;
    always @(posedge _391) begin
        if (_389)
            _1355 <= _1357;
        else
            _1355 <= _5;
    end
    assign _1359 = _1355 < _1358;
    assign _1360 = _1340 & _1359;
    assign _1361 = _1360 ? _1355 : _1358;
    assign _1352 = _93[23:12];
    assign _1362 = _1352 < _1361;
    assign _1363 = _1362 ? _1352 : _1361;
    assign _1350 = 8'b00000000;
    assign _1351 = _1335 == _1350;
    assign _1364 = _1351 ? _1361 : _1363;
    assign _1348 = 8'b11111111;
    assign _1347 = _1345[7:0];
    assign _1342 = 2'b10;
    assign _1341 = 2'b01;
    assign _1330 = _1326 == _1329;
    assign _1322 = _1318 & _1321;
    assign _1331 = _1322 & _1330;
    assign _6 = _1331;
    always @(posedge _391) begin
        if (_389)
            _1340 <= _1193;
        else
            _1340 <= _6;
    end
    assign _1343 = _1340 ? _1342 : _1341;
    assign _1337 = 7'b0000000;
    assign _1344 = { _1337,
                     _1343 };
    assign _1335 = _93[31:24];
    assign _1336 = { gnd,
                     _1335 };
    assign _1345 = _1336 + _1344;
    assign _1346 = _1345[8:8];
    assign _1349 = _1346 ? _1348 : _1347;
    assign _1372 = { _1349,
                     _1364,
                     _1371 };
    assign _8 = host_cov_wdata;
    assign _1373 = _1334 ? _1372 : _8;
    assign _1386 = _1334 | f_host_cov_we;
    assign _1384 = ~ f_sweeping;
    assign _1379 = ~ _1321;
    assign _1377 = ~ _1334;
    assign _1376 = _62 & _1375;
    assign _1378 = _1376 & _1377;
    assign _1380 = _1378 & _1379;
    assign f_host_cov_we = _1380 & _1384;
    assign _1388 = ~ f_host_cov_we;
    assign _1387 = ~ _1334;
    assign _1389 = _1387 & _1388;
    assign _12 = _1329;
    always @(posedge _391) begin
        if (_389)
            _1393 <= _1350;
        else
            _1393 <= _12;
    end
    assign _14 = host_cov_addr;
    assign _1390 = _1321 ? _1329 : _14;
    assign _1394 = _1334 ? _1393 : _1390;
    assign _17 = host_rec_wdata;
    assign _1962 = _383[7:0];
    assign _1960 = 4'b0000;
    assign _1959 = _1882[3:0];
    assign _1961 = _1959 == _1960;
    assign _1963 = _1961 ? _1887 : _1962;
    assign _1957 = _383[15:8];
    assign _1955 = 4'b0001;
    assign _1954 = _1882[3:0];
    assign _1956 = _1954 == _1955;
    assign _1958 = _1956 ? _1887 : _1957;
    assign _1952 = _383[23:16];
    assign _1950 = 4'b0010;
    assign _1949 = _1882[3:0];
    assign _1951 = _1949 == _1950;
    assign _1953 = _1951 ? _1887 : _1952;
    assign _1947 = _383[31:24];
    assign _1945 = 4'b0011;
    assign _1944 = _1882[3:0];
    assign _1946 = _1944 == _1945;
    assign _1948 = _1946 ? _1887 : _1947;
    assign _1942 = _383[39:32];
    assign _1940 = 4'b0100;
    assign _1939 = _1882[3:0];
    assign _1941 = _1939 == _1940;
    assign _1943 = _1941 ? _1887 : _1942;
    assign _1937 = _383[47:40];
    assign _1935 = 4'b0101;
    assign _1934 = _1882[3:0];
    assign _1936 = _1934 == _1935;
    assign _1938 = _1936 ? _1887 : _1937;
    assign _1932 = _383[55:48];
    assign _1930 = 4'b0110;
    assign _1929 = _1882[3:0];
    assign _1931 = _1929 == _1930;
    assign _1933 = _1931 ? _1887 : _1932;
    assign _1927 = _383[63:56];
    assign _1925 = 4'b0111;
    assign _1924 = _1882[3:0];
    assign _1926 = _1924 == _1925;
    assign _1928 = _1926 ? _1887 : _1927;
    assign _1922 = _383[71:64];
    assign _1920 = 4'b1000;
    assign _1919 = _1882[3:0];
    assign _1921 = _1919 == _1920;
    assign _1923 = _1921 ? _1887 : _1922;
    assign _1917 = _383[79:72];
    assign _1915 = 4'b1001;
    assign _1914 = _1882[3:0];
    assign _1916 = _1914 == _1915;
    assign _1918 = _1916 ? _1887 : _1917;
    assign _1912 = _383[87:80];
    assign _1910 = 4'b1010;
    assign _1909 = _1882[3:0];
    assign _1911 = _1909 == _1910;
    assign _1913 = _1911 ? _1887 : _1912;
    assign _1907 = _383[95:88];
    assign _1905 = 4'b1011;
    assign _1904 = _1882[3:0];
    assign _1906 = _1904 == _1905;
    assign _1908 = _1906 ? _1887 : _1907;
    assign _1902 = _383[103:96];
    assign _1900 = 4'b1100;
    assign _1899 = _1882[3:0];
    assign _1901 = _1899 == _1900;
    assign _1903 = _1901 ? _1887 : _1902;
    assign _1897 = _383[111:104];
    assign _1895 = 4'b1101;
    assign _1894 = _1882[3:0];
    assign _1896 = _1894 == _1895;
    assign _1898 = _1896 ? _1887 : _1897;
    assign _1892 = _383[119:112];
    assign _1890 = 4'b1110;
    assign _1889 = _1882[3:0];
    assign _1891 = _1889 == _1890;
    assign _1893 = _1891 ? _1887 : _1892;
    assign _19 = host_pkt_wdata;
    assign _1412 = _1408 ? _19 : _1411;
    assign _20 = _1412;
    always @(posedge _391) begin
        if (_389)
            _1411 <= _1350;
        else
            _1411 <= _20;
    end
    assign _1650 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _21 = _1650;
    always @(posedge _391) begin
        if (_389)
            f_pkt_wd1 <= _1350;
        else
            f_pkt_wd1 <= _21;
    end
    assign _1872 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _22 = _1872;
    always @(posedge _391) begin
        if (_389)
            f_pkt_wd0 <= _1350;
        else
            f_pkt_wd0 <= _22;
    end
    always @* begin
        case (_1612)
        0:
            _1887 <= f_pkt_wd0;
        1:
            _1887 <= f_pkt_wd1;
        2:
            _1887 <= _1411;
        default:
            _1887 <= _1411;
        endcase
    end
    assign _1886 = _383[127:120];
    assign _1884 = 4'b1111;
    assign _1883 = _1882[3:0];
    assign _1885 = _1883 == _1884;
    assign _1888 = _1885 ? _1887 : _1886;
    assign _1964 = { _1888,
                     _1893,
                     _1898,
                     _1903,
                     _1908,
                     _1913,
                     _1918,
                     _1923,
                     _1928,
                     _1933,
                     _1938,
                     _1943,
                     _1948,
                     _1953,
                     _1958,
                     _1963 };
    assign _1965 = f_store_we ? _17 : _1964;
    assign _1966 = f_store_we | f_rmw_go;
    assign _2020 = f_pkt_g0 | f_pkt_g1;
    assign _2031 = _2020 | f_pkt_gh;
    assign _1967 = f_fetch_rd | f_sweeping;
    assign _2032 = _1967 | _2031;
    assign _2051 = f_beat[1:0];
    assign _2052 = { _1325,
                     _2051 };
    assign _2049 = f_sw_cnt[11:4];
    assign _27 = host_rec_waddr;
    always @* begin
        case (_1612)
        0:
            _1882 <= f_pkt_wa0;
        1:
            _1882 <= f_pkt_wa1;
        2:
            _1882 <= _1881;
        default:
            _1882 <= _1881;
        endcase
    end
    assign _2040 = f_pkt_addr0[11:0];
    assign _2033 = f_pkt_addr0[11:0];
    assign _2034 = f_pkt_acc0 ? _2033 : f_pkt_wa0;
    assign _28 = _2034;
    always @(posedge _391) begin
        if (_389)
            f_pkt_wa0 <= _1357;
        else
            f_pkt_wa0 <= _28;
    end
    assign _2041 = f_pkt_tx_req0 ? _2040 : f_pkt_wa0;
    assign _2037 = f_pkt_addr1[11:0];
    assign _2035 = f_pkt_addr1[11:0];
    assign _2036 = f_pkt_acc1 ? _2035 : f_pkt_wa1;
    assign _29 = _2036;
    always @(posedge _391) begin
        if (_389)
            f_pkt_wa1 <= _1357;
        else
            f_pkt_wa1 <= _29;
    end
    assign _2038 = f_pkt_tx_req1 ? _2037 : f_pkt_wa1;
    assign _2039 = f_pkt_g1 ? _2038 : _1881;
    assign _2042 = f_pkt_g0 ? _2041 : _2039;
    assign _2043 = f_rmw_go ? _1882 : _2042;
    assign _2044 = _2043[11:4];
    assign _2045 = f_store_we ? _27 : _2044;
    assign _2050 = f_sweeping ? _2049 : _2045;
    assign _2053 = f_fetch_rd ? _2052 : _2050;
    assign _2054 = { _1620,
                     _1842 };
    assign _2081 = _383[127:120];
    assign _2080 = _383[119:112];
    assign _2079 = _383[111:104];
    assign _2078 = _383[103:96];
    assign _2077 = _383[95:88];
    assign _2076 = _383[87:80];
    assign _2075 = _383[79:72];
    assign _2074 = _383[71:64];
    assign _2073 = _383[63:56];
    assign _2072 = _383[55:48];
    assign _2071 = _383[47:40];
    assign _2070 = _383[39:32];
    assign _2069 = _383[31:24];
    assign _2068 = _383[23:16];
    assign _2067 = _383[15:8];
    assign _2066 = _383[7:0];
    assign _2055 = _1408 ? _225 : _1881;
    assign _33 = _2055;
    always @(posedge _391) begin
        if (_389)
            _1881 <= _1357;
        else
            _1881 <= _33;
    end
    assign _2056 = _1881[3:0];
    assign _34 = _2056;
    always @(posedge _391) begin
        if (_389)
            _2065 <= _1960;
        else
            _2065 <= _34;
    end
    always @* begin
        case (_2065)
        0:
            _2082 <= _2066;
        1:
            _2082 <= _2067;
        2:
            _2082 <= _2068;
        3:
            _2082 <= _2069;
        4:
            _2082 <= _2070;
        5:
            _2082 <= _2071;
        6:
            _2082 <= _2072;
        7:
            _2082 <= _2073;
        8:
            _2082 <= _2074;
        9:
            _2082 <= _2075;
        10:
            _2082 <= _2076;
        11:
            _2082 <= _2077;
        12:
            _2082 <= _2078;
        13:
            _2082 <= _2079;
        14:
            _2082 <= _2080;
        default:
            _2082 <= _2081;
        endcase
    end
    assign _2083 = _2059 ? _2082 : _2062;
    assign _35 = _2083;
    always @(posedge _391) begin
        if (_389)
            _2062 <= _1350;
        else
            _2062 <= _35;
    end
    assign _2120 = 3'b001;
    assign _2121 = _2119 ? _2120 : _2110;
    assign _2108 = 3'b100;
    assign _2107 = 3'b010;
    assign _2109 = f_lane0_out ? _2108 : _2107;
    assign _2110 = _2103 ? _2109 : _2106;
    assign _2122 = _1745 ? _2121 : _2110;
    assign _2124 = _2088 ? _1201 : _2122;
    assign _2126 = _2086 ? _1201 : _2124;
    assign _38 = _2126;
    always @(posedge _391) begin
        if (_389)
            _2106 <= _1201;
        else
            _2106 <= _38;
    end
    assign _2171 = { _739,
                     _742,
                     _745,
                     _748,
                     gnd,
                     _2106 };
    assign _2164 = _2162 ? _2120 : _2153;
    assign _2152 = f_lane1_out ? _2108 : _2107;
    assign _2153 = _2146 ? _2152 : _2149;
    assign _2165 = _1507 ? _2164 : _2153;
    assign _2167 = _2131 ? _1201 : _2165;
    assign _2169 = _2129 ? _1201 : _2167;
    assign _39 = _2169;
    always @(posedge _391) begin
        if (_389)
            _2149 <= _1201;
        else
            _2149 <= _39;
    end
    assign _2170 = { _753,
                     _756,
                     _759,
                     _762,
                     gnd,
                     _2149 };
    assign _2172 = { _2170,
                     _2171 };
    assign _2200 = 8'b00000001;
    assign _2201 = _2195 + _2200;
    assign _2197 = _2195 == _1348;
    assign _2198 = ~ _2197;
    assign _2189 = ~ _1784;
    assign _2186 = _1818 == _1201;
    assign _2187 = ~ _2186;
    assign _2183 = _1652 | _739;
    assign _2180 = ~ _1786;
    assign _2181 = _2086 & _2180;
    assign _2182 = _2181 & _362;
    assign _2184 = _2182 & _2183;
    assign _2188 = _2184 & _2187;
    assign _2190 = _2188 & _2189;
    assign _2179 = _2175 & _2178;
    assign _2191 = _2179 | _2190;
    assign _2192 = _2191 | _76;
    assign _2199 = _2192 & _2198;
    assign _2202 = _2199 ? _2201 : _2195;
    assign _2204 = _46 ? _1350 : _2202;
    assign _41 = _2204;
    always @(posedge _391) begin
        if (_389)
            _2195 <= _1350;
        else
            _2195 <= _41;
    end
    assign _2240 = _2234 + _2200;
    assign _2236 = _2234 == _1348;
    assign _2237 = ~ _2236;
    assign _2228 = ~ _1546;
    assign _2225 = _1580 == _1201;
    assign _2226 = ~ _2225;
    assign _2222 = _1414 | _753;
    assign _2219 = ~ _1548;
    assign _2220 = _2129 & _2219;
    assign _2221 = _2220 & _313;
    assign _2223 = _2221 & _2222;
    assign _2227 = _2223 & _2226;
    assign _2229 = _2227 & _2228;
    assign _2178 = _366 ? _2177 : _727;
    assign _2217 = _2214 & _2178;
    assign _2218 = _2216 | _2217;
    assign _2230 = _2218 | _2229;
    assign _2231 = _2230 | _75;
    assign _2238 = _2231 & _2237;
    assign _2241 = _2238 ? _2240 : _2234;
    assign _2243 = _46 ? _1350 : _2241;
    assign _42 = _2243;
    always @(posedge _391) begin
        if (_389)
            _2234 <= _1350;
        else
            _2234 <= _42;
    end
    assign _2283 = _2277 + _2200;
    assign _2279 = _2277 == _1348;
    assign _2280 = ~ _2279;
    assign _2273 = _2270 & _727;
    assign _2274 = _2272 | _2273;
    assign _2281 = _2274 & _2280;
    assign _2284 = _2281 ? _2283 : _2277;
    assign _2286 = _46 ? _1350 : _2284;
    assign _43 = _2286;
    always @(posedge _391) begin
        if (_389)
            _2277 <= _1350;
        else
            _2277 <= _43;
    end
    assign _2298 = _2292 + _2200;
    assign _2294 = _2292 == _1348;
    assign _2295 = ~ _2294;
    assign _2296 = _2289 & _2295;
    assign _2299 = _2296 ? _2298 : _2292;
    assign _2301 = _46 ? _1350 : _2299;
    assign _44 = _2301;
    always @(posedge _391) begin
        if (_389)
            _2292 <= _1350;
        else
            _2292 <= _44;
    end
    assign _2314 = _2308 + _2200;
    assign _2310 = _2308 == _1348;
    assign _2311 = ~ _2310;
    assign _2312 = _2305 & _2311;
    assign _2315 = _2312 ? _2314 : _2308;
    assign _46 = host_drop_clear;
    assign _2317 = _46 ? _1350 : _2315;
    assign _47 = _2317;
    always @(posedge _391) begin
        if (_389)
            _2308 <= _1350;
        else
            _2308 <= _47;
    end
    assign _2318 = { _2308,
                     _2292,
                     _2277,
                     _2234,
                     _2195 };
    assign _2369 = 1'b1;
    assign _2331 = _2250 & _2330;
    assign _2365 = _2331 & _2364;
    assign _2370 = _2365 ? _2369 : _2368;
    assign _2372 = _64 ? _1193 : _2370;
    assign _49 = _2372;
    always @(posedge _391) begin
        if (_389)
            _2368 <= _1193;
        else
            _2368 <= _49;
    end
    assign _2376 = { _2003,
                     _1977 };
    assign _2437 = _2433 ? _2425 : _2436;
    assign _2439 = _64 ? _1201 : _2437;
    assign _54 = _2439;
    always @(posedge _391) begin
        if (_389)
            _2436 <= _1201;
        else
            _2436 <= _54;
    end
    assign _2432 = ~ _2431;
    assign _2422 = _2379 ? _2120 : _2107;
    assign _2418 = 3'b011;
    assign _2419 = _2392 ? _2418 : _2108;
    assign _2423 = _2387 ? _2422 : _2419;
    assign _2414 = 3'b101;
    assign _2413 = 3'b110;
    assign _2415 = _2406 ? _2414 : _2413;
    assign _2412 = 3'b111;
    assign _2416 = _2408 ? _2415 : _2412;
    assign _2424 = _2402 ? _2423 : _2416;
    assign _2407 = _176 & _366;
    assign _2403 = _299 | _62;
    assign _2404 = _2403 | _60;
    assign _2405 = _2404 | _232;
    assign _2406 = f_sweeping & _2405;
    assign _2408 = _2406 | _2407;
    assign _2409 = _2408 | _1404;
    assign _2398 = f_image_valid & _2397;
    assign _2399 = ~ _2398;
    assign _2400 = _405 & _2399;
    assign _2390 = _57[1:1];
    assign _2391 = _2390 & _2003;
    assign _57 = host_lane_we;
    assign _2388 = _57[0:0];
    assign _2389 = _2388 & _1977;
    assign _2392 = _2389 | _2391;
    assign _2401 = _2392 | _2400;
    assign _58 = _1321;
    always @(posedge _391) begin
        if (_389)
            _1334 <= _1193;
        else
            _1334 <= _58;
    end
    assign _2384 = _1321 | _1334;
    assign _2383 = _62 & _1375;
    assign _2385 = _2383 & _2384;
    assign _2381 = ~ _1375;
    assign _60 = host_cov_re;
    assign _62 = host_cov_we;
    assign _2380 = _62 | _60;
    assign _2382 = _2380 & _2381;
    assign _2386 = _2382 | _2385;
    assign _2378 = ~ _1375;
    assign _2377 = _299 | _296;
    assign _2379 = _2377 & _2378;
    assign _2387 = _2379 | _2386;
    assign _2402 = _2387 | _2401;
    assign _2410 = _2402 | _2409;
    assign _2425 = _2410 ? _2424 : _1201;
    assign _2427 = _2425 == _1201;
    assign _2428 = ~ _2427;
    assign _2433 = _2428 & _2432;
    assign _2441 = _2433 ? _2369 : _2431;
    assign _64 = host_err_clear;
    assign _2443 = _64 ? _1193 : _2441;
    assign _65 = _2443;
    always @(posedge _391) begin
        if (_389)
            _2431 <= _1193;
        else
            _2431 <= _65;
    end
    assign _67 = _1326;
    always @(posedge _391) begin
        if (_389)
            _1329 <= _1350;
        else
            _1329 <= _67;
    end
    assign _1326 = { _1325,
                     f_winner };
    assign _2303 = _1326 == _1329;
    assign _2304 = ~ _2303;
    assign _2444 = ~ _1321;
    assign _2445 = _1318 & _2444;
    assign _68 = _2445;
    always @(posedge _391) begin
        if (_389)
            _1321 <= _1193;
        else
            _1321 <= _68;
    end
    assign _70 = host_cover_en;
    assign _1318 = _1317 & _70;
    assign _2302 = _1318 & _1321;
    assign _2305 = _2302 & _2304;
    assign _2452 = _2305 ? _2369 : _2450;
    assign _2454 = _2447 ? _1193 : _2452;
    assign _71 = _2454;
    always @(posedge _391) begin
        if (_389)
            _2450 <= _1193;
        else
            _2450 <= _71;
    end
    assign _2289 = _107 & _2288;
    assign _2459 = _2289 ? _2369 : _2457;
    assign _2461 = _2447 ? _1193 : _2459;
    assign _73 = _2461;
    always @(posedge _391) begin
        if (_389)
            _2457 <= _1193;
        else
            _2457 <= _73;
    end
    assign _2462 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _2462;
    assign _75 = f_pkt_drop1;
    assign _2464 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _2464;
    assign _76 = f_pkt_drop0;
    assign _2471 = _76 | _75;
    assign _2469 = _367 & _2177;
    assign _2271 = ~ _2270;
    assign _2264 = _2246 & f_eng_push;
    assign _2272 = _2264 & _2271;
    assign _2215 = ~ _2214;
    assign _2211 = _2207 & _2210;
    assign _2216 = _2211 & _2215;
    assign _2466 = _2216 | _2272;
    assign _77 = _2466;
    assign _2467 = f_rx_push & _727;
    assign _2468 = _2467 | _77;
    assign _2470 = _2468 | _2469;
    assign _2472 = _2470 | _2471;
    assign _2477 = _2472 ? _2369 : _2475;
    assign _2479 = _2447 ? _1193 : _2477;
    assign _78 = _2479;
    always @(posedge _391) begin
        if (_389)
            _2475 <= _1193;
        else
            _2475 <= _78;
    end
    assign _2483 = _821[61:61];
    assign _2484 = _2249 & _2483;
    assign _2489 = _2484 ? _2369 : _2487;
    assign _82 = host_irq_ack;
    assign _2491 = _82 ? _1193 : _2489;
    assign _2493 = _2447 ? _1193 : _2491;
    assign _83 = _2493;
    always @(posedge _391) begin
        if (_389)
            _2487 <= _1193;
        else
            _2487 <= _83;
    end
    assign _2522 = f_policy == _2521;
    assign _2524 = _2522 ? _2369 : _2482;
    assign _2520 = f_policy == _3145;
    assign _2526 = _2520 ? _2369 : _2524;
    assign _2527 = f_viol_now ? _2526 : _2482;
    assign _2528 = _1317 ? _2482 : _2527;
    assign _2495 = _413 == _1342;
    assign _2529 = _2495 ? _2528 : _2482;
    assign _2531 = _2447 ? _1193 : _2529;
    assign _84 = _2531;
    always @(posedge _391) begin
        if (_389)
            _2482 <= _1193;
        else
            _2482 <= _84;
    end
    assign _2546 = ~ _2545;
    assign _86 = host_tx_wm;
    assign _2539 = { gnd,
                     _86 };
    assign _2540 = _2539 < _368;
    assign _2541 = ~ _2540;
    assign _88 = host_tx_wm_en;
    assign _2542 = _88 & _2541;
    assign _2534 = 5'b00001;
    assign _2532 = 5'b00000;
    assign _90 = host_rx_wm;
    assign _2533 = _90 == _2532;
    assign _2535 = _2533 ? _2534 : _90;
    assign _2536 = { gnd,
                     _2535 };
    assign _2537 = _174 < _2536;
    assign _2538 = ~ _2537;
    assign _2543 = _2538 | _2542;
    assign _2547 = _2543 | _2546;
    assign _2548 = _2547 | _2482;
    assign _2549 = _2548 | _2487;
    assign _93 = ram_cov_rdata;
    assign _2552 = 32'b00000000000000000000000000000000;
    assign _2550 = ~ f_sweeping;
    assign _2551 = _1375 & _2550;
    assign _2553 = _2551 ? _93 : _2552;
    assign _2927 = _2558 == _2412;
    assign _2928 = _2555 & _2927;
    assign _2925 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _391) begin
        if (_389)
            _2929 <= _2925;
        else
            if (_2928)
                _2929 <= _106;
    end
    assign _2921 = _2558 == _2413;
    assign _2922 = _2555 & _2921;
    always @(posedge _391) begin
        if (_389)
            _2923 <= _2925;
        else
            if (_2922)
                _2923 <= _106;
    end
    assign _2915 = _2558 == _2414;
    assign _2916 = _2555 & _2915;
    always @(posedge _391) begin
        if (_389)
            _2917 <= _2925;
        else
            if (_2916)
                _2917 <= _106;
    end
    assign _2909 = _2558 == _2108;
    assign _2910 = _2555 & _2909;
    always @(posedge _391) begin
        if (_389)
            _2911 <= _2925;
        else
            if (_2910)
                _2911 <= _106;
    end
    assign _2903 = _2558 == _2418;
    assign _2904 = _2555 & _2903;
    always @(posedge _391) begin
        if (_389)
            _2905 <= _2925;
        else
            if (_2904)
                _2905 <= _106;
    end
    assign _2897 = _2558 == _2107;
    assign _2898 = _2555 & _2897;
    always @(posedge _391) begin
        if (_389)
            _2899 <= _2925;
        else
            if (_2898)
                _2899 <= _106;
    end
    assign _2891 = _2558 == _2120;
    assign _2892 = _2555 & _2891;
    always @(posedge _391) begin
        if (_389)
            _2893 <= _2925;
        else
            if (_2892)
                _2893 <= _106;
    end
    assign _2560 = _2558 + _2120;
    assign _2561 = _2555 ? _2560 : _2558;
    assign _96 = _2561;
    always @(posedge _391) begin
        if (_389)
            _2558 <= _1201;
        else
            _2558 <= _96;
    end
    assign _2885 = _2558 == _1201;
    assign _2886 = _2555 & _2885;
    assign _2852 = _2743 - _2848;
    assign _2569 = 29'b11111111111111111111111111111;
    assign _2568 = 29'b00000000000000000000000000000;
    assign _2571 = 29'b00000000000000000000000000001;
    assign _2572 = ts_hi_m1 + _2571;
    assign _2565 = ts_reg[2:0];
    assign _2567 = _2565 == _2412;
    assign _2573 = _2567 ? _2572 : ts_hi_m1;
    assign _97 = _2573;
    always @(posedge _391) begin
        if (_389)
            ts_hi_m1 <= _2569;
        else
            ts_hi_m1 <= _97;
    end
    assign _2850 = ts_reg[31:3];
    assign _2591 = _2578 + _2120;
    assign _2587 = _2578 == _2412;
    assign _2588 = ~ _2587;
    assign _2585 = _814[0:0];
    assign _2589 = _2585 & _2588;
    assign _2592 = _2589 ? _2591 : _2578;
    assign _2582 = _814[0:0];
    assign _2583 = ~ _2582;
    assign _2580 = _449[0:0];
    assign _2579 = f_chg_now[0:0];
    assign _2581 = _2579 & _2580;
    assign _2584 = _2581 & _2583;
    assign _2594 = _2584 ? _2120 : _2592;
    assign _2575 = _413 == _1341;
    assign _2595 = _2575 ? _2594 : _2578;
    assign _98 = _2595;
    always @(posedge _391) begin
        if (_389)
            _2578 <= _1201;
        else
            _2578 <= _98;
    end
    assign _2841 = _814[0:0];
    assign _2843 = _2841 ? _2578 : _1201;
    assign _2612 = _2599 + _2120;
    assign _2608 = _2599 == _2412;
    assign _2609 = ~ _2608;
    assign _2606 = _814[1:1];
    assign _2610 = _2606 & _2609;
    assign _2613 = _2610 ? _2612 : _2599;
    assign _2603 = _814[1:1];
    assign _2604 = ~ _2603;
    assign _2601 = _449[1:1];
    assign _2600 = f_chg_now[1:1];
    assign _2602 = _2600 & _2601;
    assign _2605 = _2602 & _2604;
    assign _2615 = _2605 ? _2120 : _2613;
    assign _2596 = _413 == _1341;
    assign _2616 = _2596 ? _2615 : _2599;
    assign _99 = _2616;
    always @(posedge _391) begin
        if (_389)
            _2599 <= _1201;
        else
            _2599 <= _99;
    end
    assign _2838 = _814[1:1];
    assign _2840 = _2838 ? _2599 : _1201;
    assign _2844 = _2800 ? _2843 : _2840;
    assign _2633 = _2620 + _2120;
    assign _2629 = _2620 == _2412;
    assign _2630 = ~ _2629;
    assign _2627 = _814[2:2];
    assign _2631 = _2627 & _2630;
    assign _2634 = _2631 ? _2633 : _2620;
    assign _2624 = _814[2:2];
    assign _2625 = ~ _2624;
    assign _2622 = _449[2:2];
    assign _2621 = f_chg_now[2:2];
    assign _2623 = _2621 & _2622;
    assign _2626 = _2623 & _2625;
    assign _2636 = _2626 ? _2120 : _2634;
    assign _2617 = _413 == _1341;
    assign _2637 = _2617 ? _2636 : _2620;
    assign _100 = _2637;
    always @(posedge _391) begin
        if (_389)
            _2620 <= _1201;
        else
            _2620 <= _100;
    end
    assign _2834 = _814[2:2];
    assign _2836 = _2834 ? _2620 : _1201;
    assign _2654 = _2641 + _2120;
    assign _2650 = _2641 == _2412;
    assign _2651 = ~ _2650;
    assign _2648 = _814[3:3];
    assign _2652 = _2648 & _2651;
    assign _2655 = _2652 ? _2654 : _2641;
    assign _2645 = _814[3:3];
    assign _2646 = ~ _2645;
    assign _2643 = _449[3:3];
    assign _2642 = f_chg_now[3:3];
    assign _2644 = _2642 & _2643;
    assign _2647 = _2644 & _2646;
    assign _2657 = _2647 ? _2120 : _2655;
    assign _2638 = _413 == _1341;
    assign _2658 = _2638 ? _2657 : _2641;
    assign _101 = _2658;
    always @(posedge _391) begin
        if (_389)
            _2641 <= _1201;
        else
            _2641 <= _101;
    end
    assign _2831 = _814[3:3];
    assign _2833 = _2831 ? _2641 : _1201;
    assign _2837 = _2803 ? _2836 : _2833;
    assign _2845 = _2802 ? _2844 : _2837;
    assign _2675 = _2662 + _2120;
    assign _2671 = _2662 == _2412;
    assign _2672 = ~ _2671;
    assign _2669 = _814[4:4];
    assign _2673 = _2669 & _2672;
    assign _2676 = _2673 ? _2675 : _2662;
    assign _2666 = _814[4:4];
    assign _2667 = ~ _2666;
    assign _2664 = _449[4:4];
    assign _2663 = f_chg_now[4:4];
    assign _2665 = _2663 & _2664;
    assign _2668 = _2665 & _2667;
    assign _2678 = _2668 ? _2120 : _2676;
    assign _2659 = _413 == _1341;
    assign _2679 = _2659 ? _2678 : _2662;
    assign _102 = _2679;
    always @(posedge _391) begin
        if (_389)
            _2662 <= _1201;
        else
            _2662 <= _102;
    end
    assign _2826 = _814[4:4];
    assign _2828 = _2826 ? _2662 : _1201;
    assign _2696 = _2683 + _2120;
    assign _2692 = _2683 == _2412;
    assign _2693 = ~ _2692;
    assign _2690 = _814[5:5];
    assign _2694 = _2690 & _2693;
    assign _2697 = _2694 ? _2696 : _2683;
    assign _2687 = _814[5:5];
    assign _2688 = ~ _2687;
    assign _2685 = _449[5:5];
    assign _2684 = f_chg_now[5:5];
    assign _2686 = _2684 & _2685;
    assign _2689 = _2686 & _2688;
    assign _2699 = _2689 ? _2120 : _2697;
    assign _2680 = _413 == _1341;
    assign _2700 = _2680 ? _2699 : _2683;
    assign _103 = _2700;
    always @(posedge _391) begin
        if (_389)
            _2683 <= _1201;
        else
            _2683 <= _103;
    end
    assign _2823 = _814[5:5];
    assign _2825 = _2823 ? _2683 : _1201;
    assign _2829 = _2807 ? _2828 : _2825;
    assign _2717 = _2704 + _2120;
    assign _2713 = _2704 == _2412;
    assign _2714 = ~ _2713;
    assign _2711 = _814[6:6];
    assign _2715 = _2711 & _2714;
    assign _2718 = _2715 ? _2717 : _2704;
    assign _2708 = _814[6:6];
    assign _2709 = ~ _2708;
    assign _2706 = _449[6:6];
    assign _2705 = f_chg_now[6:6];
    assign _2707 = _2705 & _2706;
    assign _2710 = _2707 & _2709;
    assign _2720 = _2710 ? _2120 : _2718;
    assign _2701 = _413 == _1341;
    assign _2721 = _2701 ? _2720 : _2704;
    assign _104 = _2721;
    always @(posedge _391) begin
        if (_389)
            _2704 <= _1201;
        else
            _2704 <= _104;
    end
    assign _2819 = _814[6:6];
    assign _2821 = _2819 ? _2704 : _1201;
    assign _2738 = _2725 + _2120;
    assign _2734 = _2725 == _2412;
    assign _2735 = ~ _2734;
    assign _2732 = _814[7:7];
    assign _2736 = _2732 & _2735;
    assign _2739 = _2736 ? _2738 : _2725;
    assign _2729 = _814[7:7];
    assign _2730 = ~ _2729;
    assign _2727 = _449[7:7];
    assign _2726 = f_chg_now[7:7];
    assign _2728 = _2726 & _2727;
    assign _2731 = _2728 & _2730;
    assign _2741 = _2731 ? _2120 : _2739;
    assign _2722 = _413 == _1341;
    assign _2742 = _2722 ? _2741 : _2725;
    assign _105 = _2742;
    always @(posedge _391) begin
        if (_389)
            _2725 <= _1201;
        else
            _2725 <= _105;
    end
    assign _2816 = _814[7:7];
    assign _2818 = _2816 ? _2725 : _1201;
    assign _2822 = _2810 ? _2821 : _2818;
    assign _2830 = _2809 ? _2829 : _2822;
    assign _2846 = _2806 ? _2845 : _2830;
    assign _2811 = _844[7:7];
    assign _2810 = _844[6:6];
    assign _2812 = _2810 | _2811;
    assign _2808 = _844[5:5];
    assign _2807 = _844[4:4];
    assign _2809 = _2807 | _2808;
    assign _2813 = _2809 | _2812;
    assign _2804 = _844[3:3];
    assign _2803 = _844[2:2];
    assign _2805 = _2803 | _2804;
    assign _2801 = _844[1:1];
    assign _2800 = _844[0:0];
    assign _2802 = _2800 | _2801;
    assign _2806 = _2802 | _2805;
    assign _2814 = _2806 | _2813;
    assign _2847 = _2814 ? _2846 : _1201;
    assign _2789 = f_watch[0:0];
    assign _2788 = _449[0:0];
    assign _2790 = _2788 & _2789;
    assign _2792 = _2790 ? _669 : _1201;
    assign _2784 = f_watch[1:1];
    assign _2783 = _449[1:1];
    assign _2785 = _2783 & _2784;
    assign _2787 = _2785 ? _648 : _1201;
    assign _2793 = _2787 < _2792;
    assign _2794 = _2793 ? _2792 : _2787;
    assign _2777 = f_watch[2:2];
    assign _2776 = _449[2:2];
    assign _2778 = _2776 & _2777;
    assign _2780 = _2778 ? _625 : _1201;
    assign _2772 = f_watch[3:3];
    assign _2771 = _449[3:3];
    assign _2773 = _2771 & _2772;
    assign _2775 = _2773 ? _604 : _1201;
    assign _2781 = _2775 < _2780;
    assign _2782 = _2781 ? _2780 : _2775;
    assign _2795 = _2782 < _2794;
    assign _2796 = _2795 ? _2794 : _2782;
    assign _2763 = f_watch[4:4];
    assign _2762 = _449[4:4];
    assign _2764 = _2762 & _2763;
    assign _2766 = _2764 ? _579 : _1201;
    assign _2758 = f_watch[5:5];
    assign _2757 = _449[5:5];
    assign _2759 = _2757 & _2758;
    assign _2761 = _2759 ? _558 : _1201;
    assign _2767 = _2761 < _2766;
    assign _2768 = _2767 ? _2766 : _2761;
    assign _2751 = f_watch[6:6];
    assign _2750 = _449[6:6];
    assign _2752 = _2750 & _2751;
    assign _2754 = _2752 ? _535 : _1201;
    assign _2746 = f_watch[7:7];
    assign _2745 = _449[7:7];
    assign _2747 = _2745 & _2746;
    assign _2749 = _2747 ? _514 : _1201;
    assign _2755 = _2749 < _2754;
    assign _2756 = _2755 ? _2754 : _2749;
    assign _2769 = _2756 < _2768;
    assign _2770 = _2769 ? _2768 : _2756;
    assign _2797 = _2770 < _2796;
    assign _2798 = _2797 ? _2796 : _2770;
    assign _2799 = f_unexp_now ? _2798 : _1201;
    assign _2848 = f_amb_now ? _2847 : _2799;
    assign _2743 = ts_reg[2:0];
    assign _2849 = _2743 < _2848;
    assign _2851 = _2849 ? ts_hi_m1 : _2850;
    assign _2853 = { _2851,
                     _2852 };
    assign _2857 = { _2853,
                     _1325,
                     _2856,
                     _436 };
    always @(posedge _391) begin
        if (_389)
            _2860 <= _2925;
        else
            _2860 <= _2857;
    end
    assign _106 = _2860;
    always @(posedge _391) begin
        if (_389)
            _2887 <= _2925;
        else
            if (_2886)
                _2887 <= _106;
    end
    assign _2880 = _2878 + _2120;
    assign _2870 = _108 + _1955;
    assign _2868 = _108 - _1955;
    assign _2871 = _2555 ? _2870 : _2868;
    assign _2288 = _108 == _1920;
    assign _2554 = ~ _2288;
    always @(posedge _391) begin
        if (_389)
            _2863 <= _1193;
        else
            _2863 <= f_viol_now;
    end
    assign _107 = _2863;
    assign _2555 = _107 & _2554;
    assign _2866 = _2555 ^ _2865;
    assign _2872 = _2866 ? _2871 : _108;
    always @(posedge _391) begin
        if (_389)
            _2875 <= _1960;
        else
            _2875 <= _2872;
    end
    assign _108 = _2875;
    assign _2545 = _108 == _1960;
    assign _2864 = ~ _2545;
    assign _110 = host_vlog_pop;
    assign _2865 = _110 & _2864;
    assign _2881 = _2865 ? _2880 : _2878;
    assign _111 = _2881;
    always @(posedge _391) begin
        if (_389)
            _2878 <= _1201;
        else
            _2878 <= _111;
    end
    always @* begin
        case (_2878)
        0:
            _2930 <= _2887;
        1:
            _2930 <= _2893;
        2:
            _2930 <= _2899;
        3:
            _2930 <= _2905;
        4:
            _2930 <= _2911;
        5:
            _2930 <= _2917;
        6:
            _2930 <= _2923;
        default:
            _2930 <= _2929;
        endcase
    end
    assign _3137 = 5'b11111;
    assign _3138 = _2937 == _3137;
    assign _3139 = _2934 & _3138;
    always @(posedge _391) begin
        if (_389)
            _3140 <= _1350;
        else
            if (_3139)
                _3140 <= _206;
    end
    assign _3131 = 5'b11110;
    assign _3132 = _2937 == _3131;
    assign _3133 = _2934 & _3132;
    always @(posedge _391) begin
        if (_389)
            _3134 <= _1350;
        else
            if (_3133)
                _3134 <= _206;
    end
    assign _3125 = 5'b11101;
    assign _3126 = _2937 == _3125;
    assign _3127 = _2934 & _3126;
    always @(posedge _391) begin
        if (_389)
            _3128 <= _1350;
        else
            if (_3127)
                _3128 <= _206;
    end
    assign _3119 = 5'b11100;
    assign _3120 = _2937 == _3119;
    assign _3121 = _2934 & _3120;
    always @(posedge _391) begin
        if (_389)
            _3122 <= _1350;
        else
            if (_3121)
                _3122 <= _206;
    end
    assign _3113 = 5'b11011;
    assign _3114 = _2937 == _3113;
    assign _3115 = _2934 & _3114;
    always @(posedge _391) begin
        if (_389)
            _3116 <= _1350;
        else
            if (_3115)
                _3116 <= _206;
    end
    assign _3107 = 5'b11010;
    assign _3108 = _2937 == _3107;
    assign _3109 = _2934 & _3108;
    always @(posedge _391) begin
        if (_389)
            _3110 <= _1350;
        else
            if (_3109)
                _3110 <= _206;
    end
    assign _3101 = 5'b11001;
    assign _3102 = _2937 == _3101;
    assign _3103 = _2934 & _3102;
    always @(posedge _391) begin
        if (_389)
            _3104 <= _1350;
        else
            if (_3103)
                _3104 <= _206;
    end
    assign _3095 = 5'b11000;
    assign _3096 = _2937 == _3095;
    assign _3097 = _2934 & _3096;
    always @(posedge _391) begin
        if (_389)
            _3098 <= _1350;
        else
            if (_3097)
                _3098 <= _206;
    end
    assign _3089 = 5'b10111;
    assign _3090 = _2937 == _3089;
    assign _3091 = _2934 & _3090;
    always @(posedge _391) begin
        if (_389)
            _3092 <= _1350;
        else
            if (_3091)
                _3092 <= _206;
    end
    assign _3083 = 5'b10110;
    assign _3084 = _2937 == _3083;
    assign _3085 = _2934 & _3084;
    always @(posedge _391) begin
        if (_389)
            _3086 <= _1350;
        else
            if (_3085)
                _3086 <= _206;
    end
    assign _3077 = 5'b10101;
    assign _3078 = _2937 == _3077;
    assign _3079 = _2934 & _3078;
    always @(posedge _391) begin
        if (_389)
            _3080 <= _1350;
        else
            if (_3079)
                _3080 <= _206;
    end
    assign _3071 = 5'b10100;
    assign _3072 = _2937 == _3071;
    assign _3073 = _2934 & _3072;
    always @(posedge _391) begin
        if (_389)
            _3074 <= _1350;
        else
            if (_3073)
                _3074 <= _206;
    end
    assign _3065 = 5'b10011;
    assign _3066 = _2937 == _3065;
    assign _3067 = _2934 & _3066;
    always @(posedge _391) begin
        if (_389)
            _3068 <= _1350;
        else
            if (_3067)
                _3068 <= _206;
    end
    assign _3059 = 5'b10010;
    assign _3060 = _2937 == _3059;
    assign _3061 = _2934 & _3060;
    always @(posedge _391) begin
        if (_389)
            _3062 <= _1350;
        else
            if (_3061)
                _3062 <= _206;
    end
    assign _3053 = 5'b10001;
    assign _3054 = _2937 == _3053;
    assign _3055 = _2934 & _3054;
    always @(posedge _391) begin
        if (_389)
            _3056 <= _1350;
        else
            if (_3055)
                _3056 <= _206;
    end
    assign _3047 = 5'b10000;
    assign _3048 = _2937 == _3047;
    assign _3049 = _2934 & _3048;
    always @(posedge _391) begin
        if (_389)
            _3050 <= _1350;
        else
            if (_3049)
                _3050 <= _206;
    end
    assign _3041 = 5'b01111;
    assign _3042 = _2937 == _3041;
    assign _3043 = _2934 & _3042;
    always @(posedge _391) begin
        if (_389)
            _3044 <= _1350;
        else
            if (_3043)
                _3044 <= _206;
    end
    assign _3035 = 5'b01110;
    assign _3036 = _2937 == _3035;
    assign _3037 = _2934 & _3036;
    always @(posedge _391) begin
        if (_389)
            _3038 <= _1350;
        else
            if (_3037)
                _3038 <= _206;
    end
    assign _3029 = 5'b01101;
    assign _3030 = _2937 == _3029;
    assign _3031 = _2934 & _3030;
    always @(posedge _391) begin
        if (_389)
            _3032 <= _1350;
        else
            if (_3031)
                _3032 <= _206;
    end
    assign _3023 = 5'b01100;
    assign _3024 = _2937 == _3023;
    assign _3025 = _2934 & _3024;
    always @(posedge _391) begin
        if (_389)
            _3026 <= _1350;
        else
            if (_3025)
                _3026 <= _206;
    end
    assign _3017 = 5'b01011;
    assign _3018 = _2937 == _3017;
    assign _3019 = _2934 & _3018;
    always @(posedge _391) begin
        if (_389)
            _3020 <= _1350;
        else
            if (_3019)
                _3020 <= _206;
    end
    assign _3011 = 5'b01010;
    assign _3012 = _2937 == _3011;
    assign _3013 = _2934 & _3012;
    always @(posedge _391) begin
        if (_389)
            _3014 <= _1350;
        else
            if (_3013)
                _3014 <= _206;
    end
    assign _3005 = 5'b01001;
    assign _3006 = _2937 == _3005;
    assign _3007 = _2934 & _3006;
    always @(posedge _391) begin
        if (_389)
            _3008 <= _1350;
        else
            if (_3007)
                _3008 <= _206;
    end
    assign _2999 = 5'b01000;
    assign _3000 = _2937 == _2999;
    assign _3001 = _2934 & _3000;
    always @(posedge _391) begin
        if (_389)
            _3002 <= _1350;
        else
            if (_3001)
                _3002 <= _206;
    end
    assign _2993 = 5'b00111;
    assign _2994 = _2937 == _2993;
    assign _2995 = _2934 & _2994;
    always @(posedge _391) begin
        if (_389)
            _2996 <= _1350;
        else
            if (_2995)
                _2996 <= _206;
    end
    assign _2987 = 5'b00110;
    assign _2988 = _2937 == _2987;
    assign _2989 = _2934 & _2988;
    always @(posedge _391) begin
        if (_389)
            _2990 <= _1350;
        else
            if (_2989)
                _2990 <= _206;
    end
    assign _2981 = 5'b00101;
    assign _2982 = _2937 == _2981;
    assign _2983 = _2934 & _2982;
    always @(posedge _391) begin
        if (_389)
            _2984 <= _1350;
        else
            if (_2983)
                _2984 <= _206;
    end
    assign _2975 = 5'b00100;
    assign _2976 = _2937 == _2975;
    assign _2977 = _2934 & _2976;
    always @(posedge _391) begin
        if (_389)
            _2978 <= _1350;
        else
            if (_2977)
                _2978 <= _206;
    end
    assign _2969 = 5'b00011;
    assign _2970 = _2937 == _2969;
    assign _2971 = _2934 & _2970;
    always @(posedge _391) begin
        if (_389)
            _2972 <= _1350;
        else
            if (_2971)
                _2972 <= _206;
    end
    assign _2963 = 5'b00010;
    assign _2964 = _2937 == _2963;
    assign _2965 = _2934 & _2964;
    always @(posedge _391) begin
        if (_389)
            _2966 <= _1350;
        else
            if (_2965)
                _2966 <= _206;
    end
    assign _2958 = _2937 == _2534;
    assign _2959 = _2934 & _2958;
    always @(posedge _391) begin
        if (_389)
            _2960 <= _1350;
        else
            if (_2959)
                _2960 <= _206;
    end
    assign _2939 = _2937 + _2534;
    assign _2940 = _2934 ? _2939 : _2937;
    assign _114 = _2940;
    always @(posedge _391) begin
        if (_389)
            _2937 <= _2532;
        else
            _2937 <= _114;
    end
    assign _2952 = _2937 == _2532;
    assign _2953 = _2934 & _2952;
    always @(posedge _391) begin
        if (_389)
            _2954 <= _1350;
        else
            if (_2953)
                _2954 <= _206;
    end
    assign _2947 = _2945 + _2534;
    assign _2948 = _2942 ? _2947 : _2945;
    assign _115 = _2948;
    always @(posedge _391) begin
        if (_389)
            _2945 <= _2532;
        else
            _2945 <= _115;
    end
    always @* begin
        case (_2945)
        0:
            _3141 <= _2954;
        1:
            _3141 <= _2960;
        2:
            _3141 <= _2966;
        3:
            _3141 <= _2972;
        4:
            _3141 <= _2978;
        5:
            _3141 <= _2984;
        6:
            _3141 <= _2990;
        7:
            _3141 <= _2996;
        8:
            _3141 <= _3002;
        9:
            _3141 <= _3008;
        10:
            _3141 <= _3014;
        11:
            _3141 <= _3020;
        12:
            _3141 <= _3026;
        13:
            _3141 <= _3032;
        14:
            _3141 <= _3038;
        15:
            _3141 <= _3044;
        16:
            _3141 <= _3050;
        17:
            _3141 <= _3056;
        18:
            _3141 <= _3062;
        19:
            _3141 <= _3068;
        20:
            _3141 <= _3074;
        21:
            _3141 <= _3080;
        22:
            _3141 <= _3086;
        23:
            _3141 <= _3092;
        24:
            _3141 <= _3098;
        25:
            _3141 <= _3104;
        26:
            _3141 <= _3110;
        27:
            _3141 <= _3116;
        28:
            _3141 <= _3122;
        29:
            _3141 <= _3128;
        30:
            _3141 <= _3134;
        default:
            _3141 <= _3140;
        endcase
    end
    assign _3142 = 32'b00000000000000000000000000000001;
    assign _3143 = ts_reg + _3142;
    assign _119 = _3143;
    always @(posedge _391) begin
        if (_389)
            ts_reg <= _2552;
        else
            ts_reg <= _119;
    end
    assign _3145 = 2'b00;
    assign _2854 = { _2509,
                     f_unexp_now };
    assign _2856 = f_amb_now ? _3145 : _2854;
    always @(posedge _391) begin
        if (_389)
            _3146 <= _3145;
        else
            _3146 <= _2856;
    end
    always @(posedge _391) begin
        if (_389)
            _3149 <= _1193;
        else
            _3149 <= f_viol_now;
    end
    always @(posedge _391) begin
        if (_389)
            _3152 <= _3145;
        else
            _3152 <= f_winner;
    end
    always @(posedge _391) begin
        if (_389)
            _3155 <= _1193;
        else
            _3155 <= _1317;
    end
    assign _3156 = _821[60:60];
    assign _3157 = f_in_eval & _3156;
    assign _3158 = ~ _1375;
    assign _3299 = _132 & _3298;
    assign _3300 = ~ _3299;
    assign _3180 = _821[23:16];
    assign _3178 = _838[86:79];
    assign _3177 = _832[86:79];
    assign _3176 = _826[86:79];
    assign _3175 = _429[86:79];
    always @* begin
        case (f_winner)
        0:
            _3179 <= _3175;
        1:
            _3179 <= _3176;
        2:
            _3179 <= _3177;
        default:
            _3179 <= _3178;
        endcase
    end
    assign _3181 = _2249 ? _3180 : _3179;
    assign _3182 = _3181 & _3172;
    assign _3173 = ~ _3172;
    assign _3174 = f_poe & _3173;
    assign _3183 = _3174 | _3182;
    assign _3217 = _3183 | _3216;
    assign _3218 = _3162 ? _3217 : f_poe;
    assign _3220 = _398 ? _1350 : _3218;
    assign _3222 = _2447 ? _1350 : _3220;
    assign _129 = _3222;
    always @(posedge _391) begin
        if (_389)
            f_poe <= _1350;
        else
            f_poe <= _129;
    end
    assign _3301 = f_poe & _3300;
    assign _132 = host_open_drain;
    assign _5243 = ~ _132;
    assign _3296 = f_lane1_out & _3290;
    assign _3295 = ~ f_lane1_out;
    assign _3293 = ~ f_lane0_out;
    assign _3294 = _3293 & _3290;
    assign _3292 = f_lane0_out & _3290;
    assign _3291 = ~ f_lane0_out;
    assign _3290 = f_pout[0:0];
    assign _3289 = _408[2:0];
    always @* begin
        case (_3289)
        0:
            _3297 <= _3290;
        1:
            _3297 <= f_lane0_out;
        2:
            _3297 <= _3291;
        3:
            _3297 <= _3292;
        4:
            _3297 <= _3294;
        5:
            _3297 <= f_lane1_out;
        6:
            _3297 <= _3295;
        default:
            _3297 <= _3296;
        endcase
    end
    assign _3287 = f_lane1_out & _3281;
    assign _3286 = ~ f_lane1_out;
    assign _3284 = ~ f_lane0_out;
    assign _3285 = _3284 & _3281;
    assign _3283 = f_lane0_out & _3281;
    assign _3282 = ~ f_lane0_out;
    assign _3281 = f_pout[1:1];
    assign _3280 = _408[5:3];
    always @* begin
        case (_3280)
        0:
            _3288 <= _3281;
        1:
            _3288 <= f_lane0_out;
        2:
            _3288 <= _3282;
        3:
            _3288 <= _3283;
        4:
            _3288 <= _3285;
        5:
            _3288 <= f_lane1_out;
        6:
            _3288 <= _3286;
        default:
            _3288 <= _3287;
        endcase
    end
    assign _3278 = f_lane1_out & _3272;
    assign _3277 = ~ f_lane1_out;
    assign _3275 = ~ f_lane0_out;
    assign _3276 = _3275 & _3272;
    assign _3274 = f_lane0_out & _3272;
    assign _3273 = ~ f_lane0_out;
    assign _3272 = f_pout[2:2];
    assign _3271 = _408[8:6];
    always @* begin
        case (_3271)
        0:
            _3279 <= _3272;
        1:
            _3279 <= f_lane0_out;
        2:
            _3279 <= _3273;
        3:
            _3279 <= _3274;
        4:
            _3279 <= _3276;
        5:
            _3279 <= f_lane1_out;
        6:
            _3279 <= _3277;
        default:
            _3279 <= _3278;
        endcase
    end
    assign _3269 = f_lane1_out & _3263;
    assign _3268 = ~ f_lane1_out;
    assign _3266 = ~ f_lane0_out;
    assign _3267 = _3266 & _3263;
    assign _3265 = f_lane0_out & _3263;
    assign _3264 = ~ f_lane0_out;
    assign _3263 = f_pout[3:3];
    assign _3262 = _408[11:9];
    always @* begin
        case (_3262)
        0:
            _3270 <= _3263;
        1:
            _3270 <= f_lane0_out;
        2:
            _3270 <= _3264;
        3:
            _3270 <= _3265;
        4:
            _3270 <= _3267;
        5:
            _3270 <= f_lane1_out;
        6:
            _3270 <= _3268;
        default:
            _3270 <= _3269;
        endcase
    end
    assign _3260 = f_lane1_out & _3254;
    assign _3259 = ~ f_lane1_out;
    assign _3257 = ~ f_lane0_out;
    assign _3258 = _3257 & _3254;
    assign _3256 = f_lane0_out & _3254;
    assign _3255 = ~ f_lane0_out;
    assign _3254 = f_pout[4:4];
    assign _3253 = _408[14:12];
    always @* begin
        case (_3253)
        0:
            _3261 <= _3254;
        1:
            _3261 <= f_lane0_out;
        2:
            _3261 <= _3255;
        3:
            _3261 <= _3256;
        4:
            _3261 <= _3258;
        5:
            _3261 <= f_lane1_out;
        6:
            _3261 <= _3259;
        default:
            _3261 <= _3260;
        endcase
    end
    assign _3251 = f_lane1_out & _3245;
    assign _3250 = ~ f_lane1_out;
    assign _3248 = ~ f_lane0_out;
    assign _3249 = _3248 & _3245;
    assign _3247 = f_lane0_out & _3245;
    assign _3246 = ~ f_lane0_out;
    assign _3245 = f_pout[5:5];
    assign _3244 = _408[17:15];
    always @* begin
        case (_3244)
        0:
            _3252 <= _3245;
        1:
            _3252 <= f_lane0_out;
        2:
            _3252 <= _3246;
        3:
            _3252 <= _3247;
        4:
            _3252 <= _3249;
        5:
            _3252 <= f_lane1_out;
        6:
            _3252 <= _3250;
        default:
            _3252 <= _3251;
        endcase
    end
    assign _3242 = f_lane1_out & _3236;
    assign _3241 = ~ f_lane1_out;
    assign _3239 = ~ f_lane0_out;
    assign _3240 = _3239 & _3236;
    assign _3238 = f_lane0_out & _3236;
    assign _3237 = ~ f_lane0_out;
    assign _3236 = f_pout[6:6];
    assign _3235 = _408[20:18];
    always @* begin
        case (_3235)
        0:
            _3243 <= _3236;
        1:
            _3243 <= f_lane0_out;
        2:
            _3243 <= _3237;
        3:
            _3243 <= _3238;
        4:
            _3243 <= _3240;
        5:
            _3243 <= f_lane1_out;
        6:
            _3243 <= _3241;
        default:
            _3243 <= _3242;
        endcase
    end
    assign _3233 = f_lane1_out & _3227;
    assign _3232 = ~ f_lane1_out;
    assign _3230 = ~ f_lane0_out;
    assign _3231 = _3230 & _3227;
    assign _3229 = f_lane0_out & _3227;
    assign _3228 = ~ f_lane0_out;
    assign _5235 = { _5233,
                     _5232 };
    assign _5232 = _718[0:0];
    assign _5233 = { _5232,
                     _5232 };
    assign _5234 = { _5233,
                     _5233 };
    assign _5236 = { _5234,
                     _5235 };
    assign _5237 = { _5236,
                     _5232 };
    assign _5238 = _5237 & _3216;
    assign _3214 = _3210 & _3208;
    assign _3213 = _3210 & _3206;
    assign _3212 = _3210 & _3203;
    assign _3210 = ~ _3197;
    assign _3211 = _3210 & _3200;
    assign _3208 = _3205 & _3202;
    assign _3209 = _3197 & _3208;
    assign _3205 = ~ _3198;
    assign _3206 = _3205 & _3199;
    assign _3207 = _3197 & _3206;
    assign _3202 = ~ _3199;
    assign _3203 = _3198 & _3202;
    assign _3204 = _3197 & _3203;
    assign _3199 = _3196[0:0];
    assign _3198 = _3196[1:1];
    assign _3200 = _3198 & _3199;
    assign _3197 = _3196[2:2];
    assign _3201 = _3197 & _3200;
    assign _3215 = { _3201,
                     _3204,
                     _3207,
                     _3209,
                     _3211,
                     _3212,
                     _3213,
                     _3214 };
    assign _3184 = ~ _2249;
    assign _3190 = _3184 & _3189;
    assign _3216 = _3190 ? _3215 : _1350;
    assign _5230 = ~ _3216;
    assign _5226 = _821[15:8];
    assign _5224 = _838[78:71];
    assign _5223 = _832[78:71];
    assign _5222 = _826[78:71];
    assign _5221 = _429[78:71];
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
    assign _5227 = _2249 ? _5226 : _5225;
    assign _5228 = _5227 & _3172;
    assign _3171 = _821[7:0];
    assign _3169 = _838[70:63];
    assign _3168 = _832[70:63];
    assign _3167 = _826[70:63];
    assign _3166 = _429[70:63];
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
    assign _3172 = _2249 ? _3171 : _3170;
    assign _5219 = ~ _3172;
    assign _5220 = f_pout & _5219;
    assign _5229 = _5220 | _5228;
    assign _5231 = _5229 & _5230;
    assign _5239 = _5231 | _5238;
    assign _3160 = _769 == _3145;
    assign _3161 = _3160 | _771;
    assign _3162 = _2250 & _3161;
    assign _5240 = _3162 ? _5239 : f_pout;
    assign _2395 = { gnd,
                     _142 };
    assign _2396 = _2395 < _1398;
    assign _2393 = { gnd,
                     _140 };
    assign _2394 = _2393 < _1398;
    assign _2397 = _2394 & _2396;
    assign _134 = host_crc_expect;
    assign _5212 = 32'b11111111111111111111111111111111;
    assign _3413 = 32'b11101101101110001000001100100000;
    assign _3411 = _3405[31:1];
    assign _3412 = { _1193,
                     _3411 };
    assign _3414 = _3412 ^ _3413;
    assign _3408 = _3405[31:1];
    assign _3409 = { _1193,
                     _3408 };
    assign _3401 = _3395[31:1];
    assign _3402 = { _1193,
                     _3401 };
    assign _3404 = _3402 ^ _3413;
    assign _3398 = _3395[31:1];
    assign _3399 = { _1193,
                     _3398 };
    assign _3391 = _3385[31:1];
    assign _3392 = { _1193,
                     _3391 };
    assign _3394 = _3392 ^ _3413;
    assign _3388 = _3385[31:1];
    assign _3389 = { _1193,
                     _3388 };
    assign _3381 = _3375[31:1];
    assign _3382 = { _1193,
                     _3381 };
    assign _3384 = _3382 ^ _3413;
    assign _3378 = _3375[31:1];
    assign _3379 = { _1193,
                     _3378 };
    assign _3371 = _3365[31:1];
    assign _3372 = { _1193,
                     _3371 };
    assign _3374 = _3372 ^ _3413;
    assign _3368 = _3365[31:1];
    assign _3369 = { _1193,
                     _3368 };
    assign _3361 = _3355[31:1];
    assign _3362 = { _1193,
                     _3361 };
    assign _3364 = _3362 ^ _3413;
    assign _3358 = _3355[31:1];
    assign _3359 = { _1193,
                     _3358 };
    assign _3351 = _3345[31:1];
    assign _3352 = { _1193,
                     _3351 };
    assign _3354 = _3352 ^ _3413;
    assign _3348 = _3345[31:1];
    assign _3349 = { _1193,
                     _3348 };
    assign _3341 = _3335[31:1];
    assign _3342 = { _1193,
                     _3341 };
    assign _3344 = _3342 ^ _3413;
    assign _3338 = _3335[31:1];
    assign _3339 = { _1193,
                     _3338 };
    assign _3332 = _383[127:120];
    assign _3331 = _383[119:112];
    assign _3330 = _383[111:104];
    assign _3329 = _383[103:96];
    assign _3328 = _383[95:88];
    assign _3327 = _383[87:80];
    assign _3326 = _383[79:72];
    assign _3325 = _383[71:64];
    assign _3324 = _383[63:56];
    assign _3323 = _383[55:48];
    assign _3322 = _383[47:40];
    assign _3321 = _383[39:32];
    assign _3320 = _383[31:24];
    assign _3319 = _383[23:16];
    assign _3318 = _383[15:8];
    assign _3317 = _383[7:0];
    assign _3314 = 13'b0000000000001;
    assign _3315 = f_sw_cnt - _3314;
    assign _3316 = _3315[3:0];
    always @* begin
        case (_3316)
        0:
            _3333 <= _3317;
        1:
            _3333 <= _3318;
        2:
            _3333 <= _3319;
        3:
            _3333 <= _3320;
        4:
            _3333 <= _3321;
        5:
            _3333 <= _3322;
        6:
            _3333 <= _3323;
        7:
            _3333 <= _3324;
        8:
            _3333 <= _3325;
        9:
            _3333 <= _3326;
        10:
            _3333 <= _3327;
        11:
            _3333 <= _3328;
        12:
            _3333 <= _3329;
        13:
            _3333 <= _3330;
        14:
            _3333 <= _3331;
        default:
            _3333 <= _3332;
        endcase
    end
    assign _3313 = 24'b000000000000000000000000;
    assign _3334 = { _3313,
                     _3333 };
    assign _3311 = f_sw_cnt == _1208;
    assign _3312 = ~ _3311;
    assign _3416 = _3312 ? _3415 : _3309;
    assign _3309 = _3304 ? _5212 : _3307;
    assign _3417 = f_sweeping ? _3416 : _3309;
    assign _135 = _3417;
    always @(posedge _391) begin
        if (_389)
            _3307 <= _5212;
        else
            _3307 <= _135;
    end
    assign _3335 = _3307 ^ _3334;
    assign _3336 = _3335[0:0];
    assign _3345 = _3336 ? _3344 : _3339;
    assign _3346 = _3345[0:0];
    assign _3355 = _3346 ? _3354 : _3349;
    assign _3356 = _3355[0:0];
    assign _3365 = _3356 ? _3364 : _3359;
    assign _3366 = _3365[0:0];
    assign _3375 = _3366 ? _3374 : _3369;
    assign _3376 = _3375[0:0];
    assign _3385 = _3376 ? _3384 : _3379;
    assign _3386 = _3385[0:0];
    assign _3395 = _3386 ? _3394 : _3389;
    assign _3396 = _3395[0:0];
    assign _3405 = _3396 ? _3404 : _3399;
    assign _3406 = _3405[0:0];
    assign _3415 = _3406 ? _3414 : _3409;
    assign _5213 = _3415 ^ _5212;
    assign f_sw_match = _5213 == _134;
    assign _5215 = f_sw_last ? f_sw_match : _5211;
    assign _5217 = _5199 ? _1193 : _5215;
    assign _5206 = f_store_we | _138;
    assign _5207 = _5206 | f_spec_we;
    assign _5209 = _5207 ? _1193 : f_image_valid;
    assign _5211 = _3304 ? _1193 : _5209;
    assign _3421 = f_sw_cnt + _3314;
    assign _3419 = _3304 ? _1208 : f_sw_cnt;
    assign _3422 = f_sweeping ? _3421 : _3419;
    assign _136 = _3422;
    always @(posedge _391) begin
        if (_389)
            f_sw_cnt <= _1208;
        else
            f_sw_cnt <= _136;
    end
    assign f_sw_last = f_sw_cnt == _1400;
    assign _5202 = f_sw_last ? _1193 : _5195;
    assign _138 = host_crc_expect_we;
    assign _5196 = _405 | _299;
    assign _5197 = _5196 | _138;
    assign _5198 = _5197 | f_spec_we;
    assign _5199 = f_sweeping & _5198;
    assign _5204 = _5199 ? _1193 : _5202;
    assign _3303 = ~ f_sweeping;
    assign _5188 = _2249 ? _1342 : _413;
    assign _5184 = _3438 ? _1341 : _413;
    assign _2521 = 2'b11;
    assign _5175 = f_policy == _2521;
    assign _5177 = _5175 ? _3145 : _413;
    assign _5174 = f_policy == _1342;
    assign _5179 = _5174 ? _1341 : _5177;
    assign _5173 = f_policy == _3145;
    assign _5181 = _5173 ? _3145 : _5179;
    assign _5182 = f_viol_now ? _5181 : _413;
    assign _1312 = f_chgmask3 & f_multi_eff;
    assign _1314 = _1312 == _1350;
    assign _1305 = _1265 == _1190;
    assign _1300 = 16'b0000000000000000;
    assign _1301 = _1265 == _1300;
    assign _1302 = _1301 & _1282;
    assign _1299 = _1241 == _1261;
    assign _1303 = _1299 | _1302;
    assign _1306 = _1240 ? _1305 : _1303;
    assign _1296 = _730[3:0];
    assign _1298 = _1296 == _1960;
    assign _1307 = _1298 | _1306;
    assign _1294 = _1265 == _1190;
    assign _1290 = _1265 == _1300;
    assign _1291 = _1290 & _1282;
    assign _1288 = _1241 == _1261;
    assign _1292 = _1288 | _1291;
    assign _1295 = _1240 ? _1294 : _1292;
    assign _1286 = _1252 == _1190;
    always @(posedge _391) begin
        if (_389)
            _1180 <= _1201;
        else
            _1180 <= _1177;
    end
    assign _1281 = { _1208,
                     _1180 };
    assign _1282 = _1238 < _1281;
    assign _1279 = _1252 == _1300;
    assign _1283 = _1279 & _1282;
    assign _1277 = _1241 == _1249;
    assign _1284 = _1277 | _1283;
    assign _1287 = _1240 ? _1286 : _1284;
    assign _1276 = _838[104:103];
    always @* begin
        case (_1276)
        0:
            _1308 <= vdd;
        1:
            _1308 <= _1287;
        2:
            _1308 <= _1295;
        default:
            _1308 <= _1307;
        endcase
    end
    assign _1275 = ~ _771;
    assign _1309 = _1275 | _1308;
    assign _1272 = _838[62:62];
    assign _1270 = _838[61:58];
    always @* begin
        case (_1270)
        0:
            _1271 <= vdd;
        1:
            _1271 <= _715;
        2:
            _1271 <= _719;
        3:
            _1271 <= _723;
        4:
            _1271 <= _725;
        5:
            _1271 <= _727;
        6:
            _1271 <= _731;
        7:
            _1271 <= _734;
        8:
            _1271 <= _739;
        9:
            _1271 <= _742;
        10:
            _1271 <= _745;
        11:
            _1271 <= _748;
        12:
            _1271 <= _753;
        13:
            _1271 <= _756;
        14:
            _1271 <= _759;
        default:
            _1271 <= _762;
        endcase
    end
    assign _1273 = _1271 ^ _1272;
    assign _1265 = _838[57:42];
    assign _1267 = _1265 == _1190;
    assign _1260 = 17'b00000000000000000;
    assign _1256 = _1138[57:42];
    assign _1257 = { gnd,
                     _1256 };
    assign _1258 = _1257 + _1245;
    always @(posedge _391) begin
        if (_389)
            _1261 <= _1260;
        else
            _1261 <= _1258;
    end
    assign _1262 = _1261 < _1241;
    assign _1263 = ~ _1262;
    assign _1252 = _838[41:26];
    assign _1254 = _1252 == _1300;
    assign _1169 = _1139[0:0];
    assign _1171 = _1169 ? _677 : _1201;
    assign _1166 = _1139[1:1];
    assign _1168 = _1166 ? _656 : _1201;
    assign _1172 = _1168 < _1171;
    assign _1173 = _1172 ? _1171 : _1168;
    assign _1161 = _1139[2:2];
    assign _1163 = _1161 ? _633 : _1201;
    assign _1158 = _1139[3:3];
    assign _1160 = _1158 ? _612 : _1201;
    assign _1164 = _1160 < _1163;
    assign _1165 = _1164 ? _1163 : _1160;
    assign _1174 = _1165 < _1173;
    assign _1175 = _1174 ? _1173 : _1165;
    assign _1151 = _1139[4:4];
    assign _1153 = _1151 ? _587 : _1201;
    assign _1148 = _1139[5:5];
    assign _1150 = _1148 ? _566 : _1201;
    assign _1154 = _1150 < _1153;
    assign _1155 = _1154 ? _1153 : _1150;
    assign _1143 = _1139[6:6];
    assign _1145 = _1143 ? _543 : _1201;
    assign _1139 = _1138[23:16];
    assign _1140 = _1139[7:7];
    assign _1142 = _1140 ? _522 : _1201;
    assign _1146 = _1142 < _1145;
    assign _1147 = _1146 ? _1145 : _1142;
    assign _1156 = _1147 < _1155;
    assign _1157 = _1156 ? _1155 : _1147;
    assign _1176 = _1157 < _1175;
    assign _1177 = _1176 ? _1175 : _1157;
    assign _1244 = 14'b00000000000000;
    assign _1245 = { _1244,
                     _1177 };
    assign _1138 = _497[511:400];
    assign _1242 = _1138[41:26];
    assign _1243 = { gnd,
                     _1242 };
    assign _1246 = _1243 + _1245;
    always @(posedge _391) begin
        if (_389)
            _1249 <= _1260;
        else
            _1249 <= _1246;
    end
    assign _1241 = { gnd,
                     _1238 };
    assign _1250 = _1241 < _1249;
    assign _1251 = ~ _1250;
    assign _1255 = _1251 | _1254;
    assign _1264 = _1255 & _1263;
    assign _1183 = _838[25:24];
    always @* begin
        case (_1183)
        0:
            _1238 <= _464;
        1:
            _1238 <= _467;
        2:
            _1238 <= _470;
        default:
            _1238 <= _470;
        endcase
    end
    assign _1240 = _1238 == _1190;
    assign _1268 = _1240 ? _1267 : _1264;
    assign _1232 = f_changed_all & f_chgmask3;
    assign _1234 = _1232 == _1350;
    assign _1235 = ~ _1234;
    assign _1231 = f_chgmask3 == _1350;
    assign _1236 = _1231 | _1235;
    assign _1225 = _838[7:0];
    assign _1223 = _838[15:8];
    assign _1224 = _436 ^ _1223;
    assign _1226 = _1224 & _1225;
    assign _1228 = _1226 == _1350;
    assign _1229 = f_valid3 & _1228;
    assign _1237 = _1229 & _1236;
    assign _1269 = _1237 & _1268;
    assign _1274 = _1269 & _1273;
    assign _1310 = _1274 & _1309;
    assign _1311 = f_in_eval & _1310;
    assign _1315 = _1311 & _1314;
    assign f_fire3 = _1315 & _853;
    assign _817 = f_chgmask0 & f_multi_eff;
    assign _819 = _817 == _1350;
    assign _805 = _705 == _1190;
    assign _801 = _705 == _1300;
    assign _802 = _801 & _782;
    assign _799 = _475 == _701;
    assign _803 = _799 | _802;
    assign _806 = _473 ? _805 : _803;
    assign _796 = _730[3:0];
    assign _798 = _796 == _1960;
    assign _807 = _798 | _806;
    assign _794 = _705 == _1190;
    assign _790 = _705 == _1300;
    assign _791 = _790 & _782;
    assign _788 = _475 == _701;
    assign _792 = _788 | _791;
    assign _795 = _473 ? _794 : _792;
    assign _786 = _692 == _1190;
    always @(posedge _391) begin
        if (_389)
            _780 <= _1201;
        else
            _780 <= _684;
    end
    assign _781 = { _1208,
                    _780 };
    assign _782 = _471 < _781;
    assign _776 = _692 == _1300;
    assign _783 = _776 & _782;
    assign _774 = _475 == _689;
    assign _784 = _774 | _783;
    assign _787 = _473 ? _786 : _784;
    assign _773 = _429[104:103];
    always @* begin
        case (_773)
        0:
            _808 <= vdd;
        1:
            _808 <= _787;
        2:
            _808 <= _795;
        default:
            _808 <= _807;
        endcase
    end
    assign _772 = ~ _771;
    assign _809 = _772 | _808;
    assign _764 = _429[62:62];
    assign _710 = _429[61:58];
    always @* begin
        case (_710)
        0:
            _763 <= vdd;
        1:
            _763 <= _715;
        2:
            _763 <= _719;
        3:
            _763 <= _723;
        4:
            _763 <= _725;
        5:
            _763 <= _727;
        6:
            _763 <= _731;
        7:
            _763 <= _734;
        8:
            _763 <= _739;
        9:
            _763 <= _742;
        10:
            _763 <= _745;
        11:
            _763 <= _748;
        12:
            _763 <= _753;
        13:
            _763 <= _756;
        14:
            _763 <= _759;
        default:
            _763 <= _762;
        endcase
    end
    assign _765 = _763 ^ _764;
    assign _705 = _429[57:42];
    assign _707 = _705 == _1190;
    assign _696 = _498[57:42];
    assign _697 = { gnd,
                    _696 };
    assign _698 = _697 + _685;
    always @(posedge _391) begin
        if (_389)
            _701 <= _1260;
        else
            _701 <= _698;
    end
    assign _702 = _701 < _475;
    assign _703 = ~ _702;
    assign _692 = _429[41:26];
    assign _694 = _692 == _1300;
    assign _658 = _502[0:0];
    assign _678 = _658 ? _677 : _1201;
    assign _637 = _502[1:1];
    assign _657 = _637 ? _656 : _1201;
    assign _679 = _657 < _678;
    assign _680 = _679 ? _678 : _657;
    assign _614 = _502[2:2];
    assign _634 = _614 ? _633 : _1201;
    assign _593 = _502[3:3];
    assign _613 = _593 ? _612 : _1201;
    assign _635 = _613 < _634;
    assign _636 = _635 ? _634 : _613;
    assign _681 = _636 < _680;
    assign _682 = _681 ? _680 : _636;
    assign _568 = _502[4:4];
    assign _588 = _568 ? _587 : _1201;
    assign _547 = _502[5:5];
    assign _567 = _547 ? _566 : _1201;
    assign _589 = _567 < _588;
    assign _590 = _589 ? _588 : _567;
    assign _524 = _502[6:6];
    assign _544 = _524 ? _543 : _1201;
    assign _502 = _498[23:16];
    assign _503 = _502[7:7];
    assign _523 = _503 ? _522 : _1201;
    assign _545 = _523 < _544;
    assign _546 = _545 ? _544 : _523;
    assign _591 = _546 < _590;
    assign _592 = _591 ? _590 : _546;
    assign _683 = _592 < _682;
    assign _684 = _683 ? _682 : _592;
    assign _685 = { _1244,
                    _684 };
    assign _498 = _497[175:64];
    assign _499 = _498[41:26];
    assign _500 = { gnd,
                    _499 };
    assign _686 = _500 + _685;
    always @(posedge _391) begin
        if (_389)
            _689 <= _1260;
        else
            _689 <= _686;
    end
    assign _475 = { gnd,
                    _471 };
    assign _690 = _475 < _689;
    assign _691 = ~ _690;
    assign _695 = _691 | _694;
    assign _704 = _695 & _703;
    assign _461 = _429[25:24];
    always @* begin
        case (_461)
        0:
            _471 <= _464;
        1:
            _471 <= _467;
        2:
            _471 <= _470;
        default:
            _471 <= _470;
        endcase
    end
    assign _473 = _471 == _1190;
    assign _708 = _473 ? _707 : _704;
    assign _455 = f_changed_all & f_chgmask0;
    assign _457 = _455 == _1350;
    assign _458 = ~ _457;
    assign _446 = f_chgmask0 == _1350;
    assign _459 = _446 | _458;
    assign _439 = _429[7:0];
    assign _437 = _429[15:8];
    assign _438 = _436 ^ _437;
    assign _440 = _438 & _439;
    assign _442 = _440 == _1350;
    assign _417 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    assign _5158 = f_beat + _2120;
    assign _1324 = 6'b000000;
    assign _140 = host_start_loc;
    assign _3439 = _3438 ? _3436 : _1325;
    assign _142 = host_recover_loc;
    assign _3426 = _2447 ? _142 : _3425;
    assign _143 = _3426;
    always @(posedge _391) begin
        if (_389)
            _3425 <= _1324;
        else
            _3425 <= _143;
    end
    assign _3429 = f_policy == _1342;
    assign _3430 = _3429 ? _3425 : _1325;
    assign _3431 = f_viol_now ? _3430 : _1325;
    assign _3440 = _1317 ? _3439 : _3431;
    assign _3427 = _413 == _1342;
    assign _3441 = _3427 ? _3440 : _1325;
    assign _3442 = _2447 ? _140 : _3441;
    assign _144 = _3442;
    always @(posedge _391) begin
        if (_389)
            _1325 <= _1324;
        else
            _1325 <= _144;
    end
    assign _3435 = _838[110:105];
    assign _3434 = _832[110:105];
    assign _3433 = _826[110:105];
    assign _3432 = _429[110:105];
    always @* begin
        case (f_winner)
        0:
            _3436 <= _3432;
        1:
            _3436 <= _3433;
        2:
            _3436 <= _3434;
        default:
            _3436 <= _3435;
        endcase
    end
    assign _3437 = _3436 == _1325;
    assign _3438 = ~ _3437;
    assign _5154 = _3438 ? _1201 : f_beat;
    assign _5149 = f_policy == _1342;
    assign _5151 = _5149 ? _1201 : f_beat;
    assign _2512 = f_changed_all & f_watch;
    assign _2514 = _2512 == _1350;
    assign _2515 = ~ _2514;
    assign _2510 = ~ _1317;
    assign _2511 = f_in_eval & _2510;
    assign f_unexp_now = _2511 & _2515;
    assign _3446 = ~ f_amb_now;
    assign _3447 = _2509 & _3446;
    assign _3449 = _3447 ? _2369 : _3445;
    assign _3450 = _1317 ? _3445 : _3449;
    assign _3445 = _2250 ? _1193 : _2507;
    assign _3443 = _413 == _1342;
    assign _3451 = _3443 ? _3450 : _3445;
    assign _145 = _3451;
    always @(posedge _391) begin
        if (_389)
            _2507 <= _1193;
        else
            _2507 <= _145;
    end
    assign _2508 = ~ _2507;
    assign _5140 = 16'b0000000000000001;
    assign _5141 = _464 + _5140;
    assign _5137 = _464 == _1190;
    assign _5138 = ~ _5137;
    assign _5139 = _5098 & _5138;
    assign _5142 = _5139 ? _5141 : _464;
    assign _5082 = _821[26:24];
    assign _5080 = _838[93:91];
    assign _5079 = _832[93:91];
    assign _5078 = _826[93:91];
    assign _5077 = _429[93:91];
    assign _1126 = f_chgmask2 & f_multi_eff;
    assign _1128 = _1126 == _1350;
    assign _1119 = _1076 == _1190;
    assign _1115 = _1076 == _1300;
    assign _1116 = _1115 & _1096;
    assign _1113 = _1012 == _1072;
    assign _1117 = _1113 | _1116;
    assign _1120 = _1011 ? _1119 : _1117;
    assign _1110 = _730[3:0];
    assign _1112 = _1110 == _1960;
    assign _1121 = _1112 | _1120;
    assign _1108 = _1076 == _1190;
    assign _1104 = _1076 == _1300;
    assign _1105 = _1104 & _1096;
    assign _1102 = _1012 == _1072;
    assign _1106 = _1102 | _1105;
    assign _1109 = _1011 ? _1108 : _1106;
    assign _1100 = _1063 == _1190;
    always @(posedge _391) begin
        if (_389)
            _1094 <= _1201;
        else
            _1094 <= _1055;
    end
    assign _1095 = { _1208,
                     _1094 };
    assign _1096 = _1009 < _1095;
    assign _1090 = _1063 == _1300;
    assign _1097 = _1090 & _1096;
    assign _1088 = _1012 == _1060;
    assign _1098 = _1088 | _1097;
    assign _1101 = _1011 ? _1100 : _1098;
    assign _1087 = _832[104:103];
    always @* begin
        case (_1087)
        0:
            _1122 <= vdd;
        1:
            _1122 <= _1101;
        2:
            _1122 <= _1109;
        default:
            _1122 <= _1121;
        endcase
    end
    assign _1086 = ~ _771;
    assign _1123 = _1086 | _1122;
    assign _1083 = _832[62:62];
    assign _1081 = _832[61:58];
    always @* begin
        case (_1081)
        0:
            _1082 <= vdd;
        1:
            _1082 <= _715;
        2:
            _1082 <= _719;
        3:
            _1082 <= _723;
        4:
            _1082 <= _725;
        5:
            _1082 <= _727;
        6:
            _1082 <= _731;
        7:
            _1082 <= _734;
        8:
            _1082 <= _739;
        9:
            _1082 <= _742;
        10:
            _1082 <= _745;
        11:
            _1082 <= _748;
        12:
            _1082 <= _753;
        13:
            _1082 <= _756;
        14:
            _1082 <= _759;
        default:
            _1082 <= _762;
        endcase
    end
    assign _1084 = _1082 ^ _1083;
    assign _1076 = _832[57:42];
    assign _1078 = _1076 == _1190;
    assign _1067 = _1013[57:42];
    assign _1068 = { gnd,
                     _1067 };
    assign _1069 = _1068 + _1056;
    always @(posedge _391) begin
        if (_389)
            _1072 <= _1260;
        else
            _1072 <= _1069;
    end
    assign _1073 = _1072 < _1012;
    assign _1074 = ~ _1073;
    assign _1063 = _832[41:26];
    assign _1065 = _1063 == _1300;
    assign _1047 = _1017[0:0];
    assign _1049 = _1047 ? _677 : _1201;
    assign _1044 = _1017[1:1];
    assign _1046 = _1044 ? _656 : _1201;
    assign _1050 = _1046 < _1049;
    assign _1051 = _1050 ? _1049 : _1046;
    assign _1039 = _1017[2:2];
    assign _1041 = _1039 ? _633 : _1201;
    assign _1036 = _1017[3:3];
    assign _1038 = _1036 ? _612 : _1201;
    assign _1042 = _1038 < _1041;
    assign _1043 = _1042 ? _1041 : _1038;
    assign _1052 = _1043 < _1051;
    assign _1053 = _1052 ? _1051 : _1043;
    assign _1029 = _1017[4:4];
    assign _1031 = _1029 ? _587 : _1201;
    assign _1026 = _1017[5:5];
    assign _1028 = _1026 ? _566 : _1201;
    assign _1032 = _1028 < _1031;
    assign _1033 = _1032 ? _1031 : _1028;
    assign _1021 = _1017[6:6];
    assign _1023 = _1021 ? _543 : _1201;
    assign _1017 = _1013[23:16];
    assign _1018 = _1017[7:7];
    assign _1020 = _1018 ? _522 : _1201;
    assign _1024 = _1020 < _1023;
    assign _1025 = _1024 ? _1023 : _1020;
    assign _1034 = _1025 < _1033;
    assign _1035 = _1034 ? _1033 : _1025;
    assign _1054 = _1035 < _1053;
    assign _1055 = _1054 ? _1053 : _1035;
    assign _1056 = { _1244,
                     _1055 };
    assign _1013 = _497[399:288];
    assign _1014 = _1013[41:26];
    assign _1015 = { gnd,
                     _1014 };
    assign _1057 = _1015 + _1056;
    always @(posedge _391) begin
        if (_389)
            _1060 <= _1260;
        else
            _1060 <= _1057;
    end
    assign _1012 = { gnd,
                     _1009 };
    assign _1061 = _1012 < _1060;
    assign _1062 = ~ _1061;
    assign _1066 = _1062 | _1065;
    assign _1075 = _1066 & _1074;
    assign _1008 = _832[25:24];
    always @* begin
        case (_1008)
        0:
            _1009 <= _464;
        1:
            _1009 <= _467;
        2:
            _1009 <= _470;
        default:
            _1009 <= _470;
        endcase
    end
    assign _1011 = _1009 == _1190;
    assign _1079 = _1011 ? _1078 : _1075;
    assign _1002 = f_changed_all & f_chgmask2;
    assign _1004 = _1002 == _1350;
    assign _1005 = ~ _1004;
    assign _1001 = f_chgmask2 == _1350;
    assign _1006 = _1001 | _1005;
    assign _995 = _832[7:0];
    assign _993 = _832[15:8];
    assign _994 = _436 ^ _993;
    assign _996 = _994 & _995;
    assign _998 = _996 == _1350;
    assign _999 = f_valid2 & _998;
    assign _1007 = _999 & _1006;
    assign _1080 = _1007 & _1079;
    assign _1085 = _1080 & _1084;
    assign _1124 = _1085 & _1123;
    assign _1125 = f_in_eval & _1124;
    assign _1129 = _1125 & _1128;
    assign f_fire2 = _1129 & _853;
    assign _1133 = f_fire2 ? _1342 : _2521;
    assign f_policy = _821[59:58];
    assign _852 = f_policy == _1341;
    assign f_chgmask3 = _838[23:16];
    assign f_valid3 = _838[111:111];
    assign _842 = f_valid3 ? f_chgmask3 : _1350;
    assign f_chgmask2 = _832[23:16];
    assign f_valid2 = _832[111:111];
    assign _836 = f_valid2 ? f_chgmask2 : _1350;
    assign _830 = f_valid1 ? f_chgmask1 : _1350;
    assign f_chgmask0 = _429[23:16];
    assign _824 = f_valid0 ? f_chgmask0 : _1350;
    assign f_watch = _821[57:50];
    assign _825 = f_watch | _824;
    assign _831 = _825 | _830;
    assign _837 = _831 | _836;
    assign f_relevant = _837 | _842;
    assign _844 = f_multi_eff & f_relevant;
    assign _846 = _844 == _1350;
    assign _847 = ~ _846;
    assign f_amb_now = f_in_eval & _847;
    assign _849 = ~ f_amb_now;
    assign _853 = _849 | _852;
    assign _815 = _449 & f_chg_now;
    assign _3456 = _449 & f_chg_now;
    assign _3457 = _814 | _3456;
    assign _3453 = _413 == _1342;
    assign _3455 = _3453 ? _1350 : _814;
    assign _3452 = _413 == _1341;
    assign _3458 = _3452 ? _3457 : _3455;
    assign _3460 = _2447 ? _1350 : _3458;
    assign _146 = _3460;
    always @(posedge _391) begin
        if (_389)
            _814 <= _1350;
        else
            _814 <= _146;
    end
    assign f_multi_eff = _814 | _815;
    assign _988 = f_chgmask1 & f_multi_eff;
    assign _990 = _988 == _1350;
    assign _981 = _938 == _1190;
    assign _977 = _938 == _1300;
    assign _978 = _977 & _958;
    assign _975 = _874 == _934;
    assign _979 = _975 | _978;
    assign _982 = _873 ? _981 : _979;
    assign _972 = _730[3:0];
    assign _974 = _972 == _1960;
    assign _983 = _974 | _982;
    assign _970 = _938 == _1190;
    assign _966 = _938 == _1300;
    assign _967 = _966 & _958;
    assign _964 = _874 == _934;
    assign _968 = _964 | _967;
    assign _971 = _873 ? _970 : _968;
    assign _962 = _925 == _1190;
    always @(posedge _391) begin
        if (_389)
            _956 <= _1201;
        else
            _956 <= _917;
    end
    assign _957 = { _1208,
                    _956 };
    assign _958 = _871 < _957;
    assign _952 = _925 == _1300;
    assign _959 = _952 & _958;
    assign _950 = _874 == _922;
    assign _960 = _950 | _959;
    assign _963 = _873 ? _962 : _960;
    assign _949 = _826[104:103];
    always @* begin
        case (_949)
        0:
            _984 <= vdd;
        1:
            _984 <= _963;
        2:
            _984 <= _971;
        default:
            _984 <= _983;
        endcase
    end
    assign _148 = host_role;
    assign _3461 = _2447 ? _148 : _769;
    assign _149 = _3461;
    always @(posedge _391) begin
        if (_389)
            _769 <= _3145;
        else
            _769 <= _149;
    end
    assign _771 = _769 == _1342;
    assign _948 = ~ _771;
    assign _985 = _948 | _984;
    assign _945 = _826[62:62];
    assign _3465 = _2162 ? _2369 : _3463;
    assign _3463 = _2146 ? _2369 : _762;
    assign _3466 = _1507 ? _3465 : _3463;
    assign _3468 = _2131 ? _1193 : _3466;
    assign _3470 = _2129 ? _1193 : _3468;
    assign _150 = _3470;
    always @(posedge _391) begin
        if (_389)
            _762 <= _1193;
        else
            _762 <= _150;
    end
    assign _3477 = _3476 ^ _155;
    assign _3478 = _3477 & _153;
    assign _3480 = _3478 == _1300;
    assign _3471 = ~ _269;
    assign _3481 = _3471 & _3480;
    assign _3483 = _3481 ? _2369 : _759;
    assign _3484 = _1516 ? _3483 : _759;
    assign _3485 = _2162 ? _759 : _3484;
    assign _3486 = _1507 ? _3485 : _759;
    assign _3488 = _2131 ? _1193 : _3486;
    assign _3490 = _2129 ? _1193 : _3488;
    assign _151 = _3490;
    always @(posedge _391) begin
        if (_389)
            _759 <= _1193;
        else
            _759 <= _151;
    end
    assign _153 = host_lane1_sync_mask;
    assign _155 = host_lane1_sync;
    assign _3528 = g_crc[31:16];
    assign _3529 = _3528 ^ _155;
    assign _3530 = _3529 & _153;
    assign _3532 = _3530 == _1300;
    assign _3503 = _1644 == _3502;
    assign _3504 = ~ _3503;
    assign _3506 = _3497 ? _3505 : g_crc_bad;
    assign _3507 = _1516 ? _3506 : g_crc_bad;
    assign _3508 = _2162 ? g_crc_bad : _3507;
    assign _3509 = _1507 ? _3508 : g_crc_bad;
    assign _3511 = _2131 ? _1193 : _3509;
    assign _156 = _3511;
    always @(posedge _391) begin
        if (_389)
            g_crc_bad <= _1193;
        else
            g_crc_bad <= _156;
    end
    assign _3505 = g_crc_bad | _3504;
    assign _3522 = ~ _3505;
    assign _3520 = 6'b000001;
    assign _3521 = g_left == _3520;
    assign _3523 = _3521 ? _3522 : _756;
    assign _3524 = _3497 ? _3523 : _756;
    assign _3525 = _1516 ? _3524 : _756;
    assign _3526 = _2162 ? _756 : _3525;
    assign _3527 = _1507 ? _3526 : _756;
    assign _3515 = ~ _2129;
    assign _3513 = ~ _2131;
    assign _3512 = _1546 & _269;
    assign _3514 = _3512 & _3513;
    assign _3516 = _3514 & _3515;
    assign _157 = _3516;
    always @(posedge _391) begin
        if (_389)
            g_resid_chk <= _1193;
        else
            g_resid_chk <= _157;
    end
    assign _3533 = g_resid_chk ? _3532 : _3527;
    assign _3535 = _2131 ? _1193 : _3533;
    assign _3537 = _2129 ? _1193 : _3535;
    assign _158 = _3537;
    always @(posedge _391) begin
        if (_389)
            _756 <= _1193;
        else
            _756 <= _158;
    end
    assign _3541 = _2119 ? _2369 : _3539;
    assign _3539 = _2103 ? _2369 : _748;
    assign _3542 = _1745 ? _3541 : _3539;
    assign _3544 = _2088 ? _1193 : _3542;
    assign _3546 = _2086 ? _1193 : _3544;
    assign _159 = _3546;
    always @(posedge _391) begin
        if (_389)
            _748 <= _1193;
        else
            _748 <= _159;
    end
    assign _3553 = _3552 ^ _164;
    assign _3554 = _3553 & _162;
    assign _3556 = _3554 == _1300;
    assign _3547 = ~ _329;
    assign _3557 = _3547 & _3556;
    assign _3559 = _3557 ? _2369 : _745;
    assign _3560 = _1754 ? _3559 : _745;
    assign _3561 = _2119 ? _745 : _3560;
    assign _3562 = _1745 ? _3561 : _745;
    assign _3564 = _2088 ? _1193 : _3562;
    assign _3566 = _2086 ? _1193 : _3564;
    assign _160 = _3566;
    always @(posedge _391) begin
        if (_389)
            _745 <= _1193;
        else
            _745 <= _160;
    end
    assign _162 = host_lane0_sync_mask;
    assign _164 = host_lane0_sync;
    assign _3604 = g_crc_0[31:16];
    assign _3605 = _3604 ^ _164;
    assign _3606 = _3605 & _162;
    assign _3608 = _3606 == _1300;
    assign _3579 = _1866 == _3578;
    assign _3580 = ~ _3579;
    assign _3582 = _3573 ? _3581 : g_crc_bad_0;
    assign _3583 = _1754 ? _3582 : g_crc_bad_0;
    assign _3584 = _2119 ? g_crc_bad_0 : _3583;
    assign _3585 = _1745 ? _3584 : g_crc_bad_0;
    assign _3587 = _2088 ? _1193 : _3585;
    assign _165 = _3587;
    always @(posedge _391) begin
        if (_389)
            g_crc_bad_0 <= _1193;
        else
            g_crc_bad_0 <= _165;
    end
    assign _3581 = g_crc_bad_0 | _3580;
    assign _3598 = ~ _3581;
    assign _3597 = g_left_0 == _3520;
    assign _3599 = _3597 ? _3598 : _742;
    assign _3600 = _3573 ? _3599 : _742;
    assign _3601 = _1754 ? _3600 : _742;
    assign _3602 = _2119 ? _742 : _3601;
    assign _3603 = _1745 ? _3602 : _742;
    assign _3591 = ~ _2086;
    assign _3589 = ~ _2088;
    assign _3588 = _1784 & _329;
    assign _3590 = _3588 & _3589;
    assign _3592 = _3590 & _3591;
    assign _166 = _3592;
    always @(posedge _391) begin
        if (_389)
            g_resid_chk_0 <= _1193;
        else
            g_resid_chk_0 <= _166;
    end
    assign _3609 = g_resid_chk_0 ? _3608 : _3603;
    assign _3611 = _2088 ? _1193 : _3609;
    assign _3613 = _2086 ? _1193 : _3611;
    assign _167 = _3613;
    always @(posedge _391) begin
        if (_389)
            _742 <= _1193;
        else
            _742 <= _167;
    end
    assign _169 = host_match_addr;
    assign _733 = _169[6:0];
    assign _732 = _722[7:1];
    assign _734 = _732 == _733;
    assign _729 = 16'b1010110011100001;
    assign _3618 = _730[10:10];
    assign _3617 = _730[12:12];
    assign _3619 = _3617 ^ _3618;
    assign _3616 = _730[13:13];
    assign _3620 = _3616 ^ _3619;
    assign _3615 = _730[15:15];
    assign _3621 = _3615 ^ _3620;
    assign _3614 = _730[14:0];
    assign _3622 = { _3614,
                     _3621 };
    assign _170 = _3622;
    always @(posedge _391) begin
        if (_389)
            _730 <= _729;
        else
            _730 <= _170;
    end
    assign _731 = _730[0:0];
    assign _726 = 6'b100000;
    assign _3635 = _174 + _3520;
    assign _3633 = _174 - _3520;
    assign _3636 = _2934 ? _3635 : _3633;
    assign _2932 = _174 == _1324;
    assign _2941 = ~ _2932;
    assign _172 = host_rx_pop;
    assign _2942 = _172 & _2941;
    assign _2933 = ~ _727;
    assign _3629 = ~ _3628;
    assign _3625 = _2246 | f_eng_push;
    assign _3623 = _2207 | _2210;
    assign _3624 = _2175 | _3623;
    assign _3626 = _3624 | _3625;
    assign _3630 = _3626 & _3629;
    assign f_rx_push = _3630;
    assign _2934 = f_rx_push & _2933;
    assign _3631 = _2934 ^ _2942;
    assign _3637 = _3631 ? _3636 : _174;
    always @(posedge _391) begin
        if (_389)
            _3640 <= _1324;
        else
            _3640 <= _3637;
    end
    assign _174 = _3640;
    assign _727 = _174 == _726;
    assign _723 = _722[0:0];
    assign _4893 = _718[7:1];
    assign _4894 = { vdd,
                     _4893 };
    assign _4891 = _4883[7:7];
    assign _4890 = _4883[6:6];
    assign _4889 = _4883[5:5];
    assign _4888 = _4883[4:4];
    assign _4887 = _4883[3:3];
    assign _4886 = _4883[2:2];
    assign _4885 = _4883[1:1];
    assign _4884 = _4883[0:0];
    assign _4892 = { _4884,
                     _4885,
                     _4886,
                     _4887,
                     _4888,
                     _4889,
                     _4890,
                     _4891 };
    assign _4876 = _368 + _3520;
    assign _4874 = _368 - _3520;
    assign _4877 = _3656 ? _4876 : _4874;
    assign _2177 = _368 == _726;
    assign _3655 = ~ _2177;
    assign _3652 = ~ _366;
    assign _176 = host_tx_push;
    assign _3653 = _176 & _3652;
    assign _2173 = _351 & _362;
    assign _2174 = ~ _2173;
    assign _1823 = ~ _1784;
    assign _1817 = g_bitpos_0 + _2120;
    assign _1812 = ~ _1753;
    assign g_tx_bit = _1802 & _1810;
    assign _1813 = g_tx_bit & _1812;
    assign _1814 = _1813 & g_data_left_0;
    assign _1815 = _1778 | _1814;
    assign _1818 = _1815 ? _1817 : g_bitpos_0;
    assign _1820 = _1818 == _1201;
    assign _1821 = ~ _1820;
    assign _1787 = _1786 & _362;
    assign _1822 = _1787 & _1821;
    assign _1824 = _1822 & _1823;
    always @(posedge _391) begin
        if (_389)
            _1827 <= _1193;
        else
            _1827 <= _1824;
    end
    assign _1783 = g_bitpos_0 == _2412;
    assign _1774 = g_cnt_0[5:0];
    assign _1775 = _1774 < _192;
    assign _1776 = ~ _1775;
    assign _1770 = g_cnt_0[15:6];
    assign _1772 = _1770 == _1205;
    assign _1773 = ~ _1772;
    assign _1777 = _1773 | _1776;
    assign _4863 = ~ _358;
    assign _4864 = _362 & _4863;
    assign _4865 = _4864 | _1789;
    assign _4868 = _4865 ? _1341 : _1342;
    assign _4856 = ~ _1810;
    assign _4857 = _1802 & _4856;
    assign _4858 = _739 | _4857;
    assign _4859 = _4858 | _4848;
    assign _4861 = _4859 ? _1342 : _4855;
    assign _4842 = g_run_0 + _2120;
    assign _4839 = g_run_0 + _2120;
    assign _4835 = vdd == g_last_0;
    assign _4833 = g_run_0 == _1201;
    assign _4834 = ~ _4833;
    assign _4836 = _4834 & _4835;
    assign _4840 = _4836 ? _4839 : _2120;
    assign _4831 = _341 == _1342;
    assign _4843 = _4831 ? _4842 : _4840;
    assign _4844 = _4843 == _184;
    assign _4825 = g_run_0 + _2120;
    assign _4821 = gnd == g_last_0;
    assign _4819 = g_run_0 == _1201;
    assign _4820 = ~ _4819;
    assign _4822 = _4820 & _4821;
    assign _4826 = _4822 ? _4825 : _2120;
    assign _4817 = _341 == _1342;
    assign _4828 = _4817 ? _1201 : _4826;
    assign _4829 = _4828 == _184;
    assign _4845 = _1866 ? _4844 : _4829;
    assign _4846 = _1748 & _4845;
    assign _4847 = ~ _4846;
    assign _4813 = g_left_0 == _3520;
    assign _4811 = g_left_0 == _1324;
    assign _4814 = _3573 ? _4813 : _4811;
    assign _4806 = g_cnt_0 + _5140;
    assign _4807 = _4806 == _1767;
    assign _4804 = g_cnt_0 == _1767;
    assign _4808 = _1769 ? _4807 : _4804;
    assign _4802 = ~ _2119;
    assign _4803 = _1745 & _4802;
    assign _4809 = _4803 & _4808;
    assign _4815 = _4809 & _4814;
    assign _4848 = _4815 & _4847;
    assign _4850 = _4848 ? _2521 : _4801;
    assign _4852 = _2119 ? _3145 : _4850;
    assign _4798 = _1810 ? _4796 : _2521;
    assign _4792 = _1674 & _1672;
    assign _4794 = _4792 ? _1342 : g_mode_0;
    assign _4796 = _1791 ? _1342 : _4794;
    assign _4799 = _1802 ? _4798 : _4796;
    assign _3876 = _1810 ? _3875 : _3643;
    assign _3877 = _1802 ? _3876 : _3643;
    assign _177 = _3877;
    always @(posedge _391) begin
        if (_389)
            _3643 <= _1193;
        else
            _3643 <= _177;
    end
    assign _3889 = ~ _3875;
    assign _3887 = ~ f_lane0_out;
    assign _3888 = _3875 ? f_lane0_out : _3887;
    always @* begin
        case (_356)
        0:
            _3890 <= _3875;
        1:
            _3890 <= _3888;
        2:
            _3890 <= _3889;
        default:
            _3890 <= _3875;
        endcase
    end
    assign _3891 = _1810 ? _3890 : _2369;
    assign _3892 = _1802 ? _3891 : f_lane0_out;
    assign _3884 = ~ _1801;
    assign _3881 = _356 == _1342;
    assign _3878 = ~ _362;
    assign _3879 = _1652 & _3878;
    assign _3882 = _3879 & _3881;
    assign _3883 = _3882 & _1744;
    assign _3885 = _3883 & _3884;
    assign _3893 = _3885 ? _3643 : _3892;
    assign _3895 = _2103 ? _2369 : _3893;
    assign _3897 = _1786 ? _2369 : _3895;
    assign _3899 = _2088 ? _2369 : _3897;
    assign _3901 = _2086 ? _2369 : _3899;
    assign _178 = _3901;
    always @(posedge _391) begin
        if (_389)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _178;
    end
    assign _2101 = _1665 == f_lane0_out;
    assign _2102 = ~ _2101;
    assign _1722 = _1707 == _1300;
    assign _1719 = _1718 == _1707;
    assign _1712 = _1683 == _1707;
    assign _1710 = ~ _1674;
    assign _1701 = _347[15:2];
    assign _1702 = { _3145,
                     _1701 };
    assign _1698 = _347[15:1];
    assign _1699 = { _1193,
                     _1698 };
    assign _1703 = _1699 + _1702;
    assign _1695 = _347[15:1];
    assign _1696 = { _1193,
                     _1695 };
    assign _1693 = _362 & _1676;
    assign _1704 = _1693 ? _1703 : _1696;
    always @(posedge _391) begin
        if (_389)
            _1707 <= _1300;
        else
            _1707 <= _1704;
    end
    assign _1708 = _1683 < _1707;
    assign _1685 = _347[15:2];
    assign _1686 = { _3145,
                     _1685 };
    always @(posedge _391) begin
        if (_389)
            _1689 <= _1300;
        else
            _1689 <= _1686;
    end
    assign _4776 = ~ _1674;
    assign _4777 = _1709 & _4776;
    assign _4778 = _4777 ? _1718 : _1683;
    assign _4780 = _1679 ? _1300 : _4778;
    assign _4782 = _4780 + _5140;
    assign _3932 = _3926 == _1260;
    assign _3928 = { gnd,
                     _1718 };
    assign _3929 = _3928 == _3926;
    assign _3922 = { gnd,
                     _347 };
    always @(posedge _391) begin
        if (_389)
            _3925 <= _1260;
        else
            _3925 <= _3922;
    end
    assign _3917 = 17'b00000000000000001;
    assign _3916 = { gnd,
                     _347 };
    assign _3918 = _3916 - _3917;
    always @(posedge _391) begin
        if (_389)
            _3921 <= _1260;
        else
            _3921 <= _3918;
    end
    assign _180 = host_lane0_div_frac;
    assign _3936 = { gnd,
                     _180 };
    assign _3938 = _3937[7:0];
    assign _3939 = _3934 ? _3938 : _3910;
    assign _3940 = _3907 ? _3939 : _3910;
    assign _3942 = _2088 ? _1350 : _3940;
    assign _181 = _3942;
    always @(posedge _391) begin
        if (_389)
            _3910 <= _1350;
        else
            _3910 <= _181;
    end
    assign _3935 = { gnd,
                     _3910 };
    assign _3937 = _3935 + _3936;
    assign _3943 = _3937[8:8];
    assign _3944 = _3934 ? _3943 : _3915;
    assign _3945 = _3907 ? _3944 : _3915;
    assign _3947 = _2088 ? _1193 : _3945;
    assign _182 = _3947;
    always @(posedge _391) begin
        if (_389)
            _3915 <= _1193;
        else
            _3915 <= _182;
    end
    assign _3926 = _3915 ? _3925 : _3921;
    assign _3912 = { gnd,
                     _1683 };
    assign _3927 = _3912 == _3926;
    assign _3930 = _1711 ? _3929 : _3927;
    assign _3933 = _1679 ? _3932 : _3930;
    assign _3911 = ~ _358;
    assign _3934 = _3911 & _3933;
    assign _4784 = _3934 ? _1300 : _4782;
    assign _3906 = ~ _358;
    assign _4774 = ~ _1852;
    assign _4767 = _1986 ? _2369 : _1981;
    assign _2342 = ~ _2341;
    assign _2335 = g_bitpos_0 == _1201;
    assign _184 = host_lane0_stuff_len;
    assign _4756 = g_run_0 + _2120;
    assign _4757 = _1866 ? _4756 : _1201;
    assign _4752 = g_run_0 + _2120;
    assign _4748 = _1866 == g_last_0;
    assign _4746 = g_run_0 == _1201;
    assign _4747 = ~ _4746;
    assign _4749 = _4747 & _4748;
    assign _4753 = _4749 ? _4752 : _2120;
    assign _4744 = _341 == _1342;
    assign _4758 = _4744 ? _4757 : _4753;
    assign _4759 = _2119 ? _4742 : _4758;
    assign _4738 = g_run_0 + _2120;
    assign _4739 = _3875 ? _4738 : _1201;
    assign _4734 = g_run_0 + _2120;
    assign _4730 = _3875 == g_last_0;
    assign _4728 = g_run_0 == _1201;
    assign _4729 = ~ _4728;
    assign _4731 = _4729 & _4730;
    assign _4735 = _4731 ? _4734 : _2120;
    assign _4726 = _341 == _1342;
    assign _4740 = _4726 ? _4739 : _4735;
    assign _3963 = _3962 ? _3960 : g_lim;
    assign _3964 = g_len_cap ? _3963 : g_lim;
    assign _185 = _3964;
    always @(posedge _391) begin
        if (_389)
            g_lim <= _1350;
        else
            g_lim <= _185;
    end
    assign _1766 = { _1350,
                     g_lim };
    assign _187 = host_lane0_frame_bits;
    assign _3551 = g_sr[14:0];
    assign _3552 = { _3551,
                     _1866 };
    assign _3965 = _1754 ? _3552 : g_sr;
    assign _3966 = _2119 ? g_sr : _3965;
    assign _3967 = _1745 ? _3966 : g_sr;
    assign _3969 = _2088 ? _1300 : _3967;
    assign _188 = _3969;
    always @(posedge _391) begin
        if (_389)
            g_sr <= _1300;
        else
            g_sr <= _188;
    end
    assign _3955 = g_sr[3:0];
    assign _190 = host_lane0_len_max;
    assign _3956 = _190 < _3955;
    assign _3957 = _3956 ? _190 : _3955;
    assign _3959 = { _1193,
                     _3957,
                     _1201 };
    assign _192 = host_lane0_skip;
    assign _3953 = { _3145,
                     _192 };
    assign _3960 = _3953 + _3959;
    assign _3961 = { _1350,
                     _3960 };
    assign _3962 = _3961 < _187;
    assign _3990 = _3962 ? _2369 : g_len_known;
    assign _3976 = g_cnt_0[5:0];
    assign _3977 = _3976 == _327;
    assign _3972 = g_cnt_0[15:6];
    assign _3974 = _3972 == _1205;
    assign _3970 = ~ _329;
    assign _194 = host_lane0_len_en;
    assign _3971 = _194 & _3970;
    assign _3975 = _3971 & _3974;
    assign _3978 = _3975 & _3977;
    assign _3980 = _3978 ? _2369 : g_len_cap;
    assign _3981 = _1769 ? _3980 : g_len_cap;
    assign _3982 = _1754 ? _3981 : g_len_cap;
    assign _3983 = _2119 ? g_len_cap : _3982;
    assign _3984 = _1745 ? _3983 : g_len_cap;
    assign _3986 = g_len_cap ? _1193 : _3984;
    assign _3988 = _2088 ? _1193 : _3986;
    assign _195 = _3988;
    always @(posedge _391) begin
        if (_389)
            g_len_cap <= _1193;
        else
            g_len_cap <= _195;
    end
    assign _3991 = g_len_cap ? _3990 : g_len_known;
    assign _3993 = _2088 ? _1193 : _3991;
    assign _196 = _3993;
    always @(posedge _391) begin
        if (_389)
            g_len_known <= _1193;
        else
            g_len_known <= _196;
    end
    assign _1767 = g_len_known ? _1766 : _187;
    assign _4718 = g_cnt_0 + _5140;
    assign _4719 = _1769 ? _4718 : _4716;
    assign _4720 = _1754 ? _4719 : _4716;
    assign _4701 = _2119 ? _4700 : _1866;
    assign _3872 = _3864[7:7];
    assign _3871 = _3864[6:6];
    assign _3870 = _3864[5:5];
    assign _3869 = _3864[4:4];
    assign _3868 = _3864[3:3];
    assign _3867 = _3864[2:2];
    assign _3866 = _3864[1:1];
    assign _3862 = _3854[7:7];
    assign _3861 = _3854[6:6];
    assign _3860 = _3854[5:5];
    assign _3859 = _3854[4:4];
    assign _3858 = _3854[3:3];
    assign _3857 = _3854[2:2];
    assign _3856 = _3854[1:1];
    assign _4016 = _383[127:120];
    assign _4015 = _383[119:112];
    assign _4014 = _383[111:104];
    assign _4013 = _383[103:96];
    assign _4012 = _383[95:88];
    assign _4011 = _383[87:80];
    assign _4010 = _383[79:72];
    assign _4009 = _383[71:64];
    assign _4008 = _383[63:56];
    assign _4007 = _383[55:48];
    assign _4006 = _383[47:40];
    assign _4005 = _383[39:32];
    assign _4004 = _383[31:24];
    assign _4003 = _383[23:16];
    assign _4002 = _383[15:8];
    assign _4001 = _383[7:0];
    assign _3994 = f_pkt_addr0[3:0];
    assign _197 = _3994;
    always @(posedge _391) begin
        if (_389)
            _4000 <= _1960;
        else
            _4000 <= _197;
    end
    always @* begin
        case (_4000)
        0:
            _4017 <= _4001;
        1:
            _4017 <= _4002;
        2:
            _4017 <= _4003;
        3:
            _4017 <= _4004;
        4:
            _4017 <= _4005;
        5:
            _4017 <= _4006;
        6:
            _4017 <= _4007;
        7:
            _4017 <= _4008;
        8:
            _4017 <= _4009;
        9:
            _4017 <= _4010;
        10:
            _4017 <= _4011;
        11:
            _4017 <= _4012;
        12:
            _4017 <= _4013;
        13:
            _4017 <= _4014;
        14:
            _4017 <= _4015;
        default:
            _4017 <= _4016;
        endcase
    end
    assign _4018 = _1986 ? _4017 : _3997;
    assign _198 = _4018;
    always @(posedge _391) begin
        if (_389)
            _3997 <= _1350;
        else
            _3997 <= _198;
    end
    assign _199 = _3997;
    assign _3847 = _3659 == _3137;
    assign _3848 = _3656 & _3847;
    always @(posedge _391) begin
        if (_389)
            _3849 <= _1350;
        else
            if (_3848)
                _3849 <= _3649;
    end
    assign _3841 = _3659 == _3131;
    assign _3842 = _3656 & _3841;
    always @(posedge _391) begin
        if (_389)
            _3843 <= _1350;
        else
            if (_3842)
                _3843 <= _3649;
    end
    assign _3835 = _3659 == _3125;
    assign _3836 = _3656 & _3835;
    always @(posedge _391) begin
        if (_389)
            _3837 <= _1350;
        else
            if (_3836)
                _3837 <= _3649;
    end
    assign _3829 = _3659 == _3119;
    assign _3830 = _3656 & _3829;
    always @(posedge _391) begin
        if (_389)
            _3831 <= _1350;
        else
            if (_3830)
                _3831 <= _3649;
    end
    assign _3823 = _3659 == _3113;
    assign _3824 = _3656 & _3823;
    always @(posedge _391) begin
        if (_389)
            _3825 <= _1350;
        else
            if (_3824)
                _3825 <= _3649;
    end
    assign _3817 = _3659 == _3107;
    assign _3818 = _3656 & _3817;
    always @(posedge _391) begin
        if (_389)
            _3819 <= _1350;
        else
            if (_3818)
                _3819 <= _3649;
    end
    assign _3811 = _3659 == _3101;
    assign _3812 = _3656 & _3811;
    always @(posedge _391) begin
        if (_389)
            _3813 <= _1350;
        else
            if (_3812)
                _3813 <= _3649;
    end
    assign _3805 = _3659 == _3095;
    assign _3806 = _3656 & _3805;
    always @(posedge _391) begin
        if (_389)
            _3807 <= _1350;
        else
            if (_3806)
                _3807 <= _3649;
    end
    assign _3799 = _3659 == _3089;
    assign _3800 = _3656 & _3799;
    always @(posedge _391) begin
        if (_389)
            _3801 <= _1350;
        else
            if (_3800)
                _3801 <= _3649;
    end
    assign _3793 = _3659 == _3083;
    assign _3794 = _3656 & _3793;
    always @(posedge _391) begin
        if (_389)
            _3795 <= _1350;
        else
            if (_3794)
                _3795 <= _3649;
    end
    assign _3787 = _3659 == _3077;
    assign _3788 = _3656 & _3787;
    always @(posedge _391) begin
        if (_389)
            _3789 <= _1350;
        else
            if (_3788)
                _3789 <= _3649;
    end
    assign _3781 = _3659 == _3071;
    assign _3782 = _3656 & _3781;
    always @(posedge _391) begin
        if (_389)
            _3783 <= _1350;
        else
            if (_3782)
                _3783 <= _3649;
    end
    assign _3775 = _3659 == _3065;
    assign _3776 = _3656 & _3775;
    always @(posedge _391) begin
        if (_389)
            _3777 <= _1350;
        else
            if (_3776)
                _3777 <= _3649;
    end
    assign _3769 = _3659 == _3059;
    assign _3770 = _3656 & _3769;
    always @(posedge _391) begin
        if (_389)
            _3771 <= _1350;
        else
            if (_3770)
                _3771 <= _3649;
    end
    assign _3763 = _3659 == _3053;
    assign _3764 = _3656 & _3763;
    always @(posedge _391) begin
        if (_389)
            _3765 <= _1350;
        else
            if (_3764)
                _3765 <= _3649;
    end
    assign _3757 = _3659 == _3047;
    assign _3758 = _3656 & _3757;
    always @(posedge _391) begin
        if (_389)
            _3759 <= _1350;
        else
            if (_3758)
                _3759 <= _3649;
    end
    assign _3751 = _3659 == _3041;
    assign _3752 = _3656 & _3751;
    always @(posedge _391) begin
        if (_389)
            _3753 <= _1350;
        else
            if (_3752)
                _3753 <= _3649;
    end
    assign _3745 = _3659 == _3035;
    assign _3746 = _3656 & _3745;
    always @(posedge _391) begin
        if (_389)
            _3747 <= _1350;
        else
            if (_3746)
                _3747 <= _3649;
    end
    assign _3739 = _3659 == _3029;
    assign _3740 = _3656 & _3739;
    always @(posedge _391) begin
        if (_389)
            _3741 <= _1350;
        else
            if (_3740)
                _3741 <= _3649;
    end
    assign _3733 = _3659 == _3023;
    assign _3734 = _3656 & _3733;
    always @(posedge _391) begin
        if (_389)
            _3735 <= _1350;
        else
            if (_3734)
                _3735 <= _3649;
    end
    assign _3727 = _3659 == _3017;
    assign _3728 = _3656 & _3727;
    always @(posedge _391) begin
        if (_389)
            _3729 <= _1350;
        else
            if (_3728)
                _3729 <= _3649;
    end
    assign _3721 = _3659 == _3011;
    assign _3722 = _3656 & _3721;
    always @(posedge _391) begin
        if (_389)
            _3723 <= _1350;
        else
            if (_3722)
                _3723 <= _3649;
    end
    assign _3715 = _3659 == _3005;
    assign _3716 = _3656 & _3715;
    always @(posedge _391) begin
        if (_389)
            _3717 <= _1350;
        else
            if (_3716)
                _3717 <= _3649;
    end
    assign _3709 = _3659 == _2999;
    assign _3710 = _3656 & _3709;
    always @(posedge _391) begin
        if (_389)
            _3711 <= _1350;
        else
            if (_3710)
                _3711 <= _3649;
    end
    assign _3703 = _3659 == _2993;
    assign _3704 = _3656 & _3703;
    always @(posedge _391) begin
        if (_389)
            _3705 <= _1350;
        else
            if (_3704)
                _3705 <= _3649;
    end
    assign _3697 = _3659 == _2987;
    assign _3698 = _3656 & _3697;
    always @(posedge _391) begin
        if (_389)
            _3699 <= _1350;
        else
            if (_3698)
                _3699 <= _3649;
    end
    assign _3691 = _3659 == _2981;
    assign _3692 = _3656 & _3691;
    always @(posedge _391) begin
        if (_389)
            _3693 <= _1350;
        else
            if (_3692)
                _3693 <= _3649;
    end
    assign _3685 = _3659 == _2975;
    assign _3686 = _3656 & _3685;
    always @(posedge _391) begin
        if (_389)
            _3687 <= _1350;
        else
            if (_3686)
                _3687 <= _3649;
    end
    assign _3679 = _3659 == _2969;
    assign _3680 = _3656 & _3679;
    always @(posedge _391) begin
        if (_389)
            _3681 <= _1350;
        else
            if (_3680)
                _3681 <= _3649;
    end
    assign _3673 = _3659 == _2963;
    assign _3674 = _3656 & _3673;
    always @(posedge _391) begin
        if (_389)
            _3675 <= _1350;
        else
            if (_3674)
                _3675 <= _3649;
    end
    assign _3667 = _3659 == _2534;
    assign _3668 = _3656 & _3667;
    always @(posedge _391) begin
        if (_389)
            _3669 <= _1350;
        else
            if (_3668)
                _3669 <= _3649;
    end
    assign _4020 = _3659 + _2534;
    assign _4021 = _3656 ? _4020 : _3659;
    assign _200 = _4021;
    always @(posedge _391) begin
        if (_389)
            _3659 <= _2532;
        else
            _3659 <= _200;
    end
    assign _3661 = _3659 == _2532;
    assign _3662 = _3656 & _3661;
    assign f_pkt_pd0 = _1784 ? _1870 : g_byte_0;
    assign _4029 = _4028 ? f_pkt_pd1 : _4026;
    assign _4027 = _4023 ? f_pkt_pd1 : _4026;
    assign _4030 = _2214 ? _4029 : _4027;
    assign _201 = _4030;
    always @(posedge _391) begin
        if (_389)
            _4026 <= _1350;
        else
            _4026 <= _201;
    end
    assign f_pkt_pd1 = _1546 ? _1648 : g_byte;
    assign _4071 = _2207 ? _4026 : f_pkt_pd1;
    assign _4038 = _4037 ? _722 : _4035;
    assign _4036 = _4032 ? _722 : _4035;
    assign _4039 = _2270 ? _4038 : _4036;
    assign _202 = _4039;
    always @(posedge _391) begin
        if (_389)
            _4035 <= _1350;
        else
            _4035 <= _202;
    end
    assign _4056 = _722[6:0];
    assign _4057 = { _4056,
                     _4053 };
    assign _4054 = _722[7:1];
    assign _4052 = _436[7:7];
    assign _4051 = _436[6:6];
    assign _4050 = _436[5:5];
    assign _4049 = _436[4:4];
    assign _4048 = _436[3:3];
    assign _4047 = _436[2:2];
    assign _4046 = _436[1:1];
    assign _4045 = _436[0:0];
    assign _4043 = _838[102:100];
    assign _4042 = _832[102:100];
    assign _4041 = _826[102:100];
    assign _4040 = _429[102:100];
    always @* begin
        case (f_winner)
        0:
            _4044 <= _4040;
        1:
            _4044 <= _4041;
        2:
            _4044 <= _4042;
        default:
            _4044 <= _4043;
        endcase
    end
    always @* begin
        case (_4044)
        0:
            _4053 <= _4045;
        1:
            _4053 <= _4046;
        2:
            _4053 <= _4047;
        3:
            _4053 <= _4048;
        4:
            _4053 <= _4049;
        5:
            _4053 <= _4050;
        6:
            _4053 <= _4051;
        default:
            _4053 <= _4052;
        endcase
    end
    assign _4055 = { _4053,
                     _4054 };
    always @* begin
        case (_2257)
        0:
            _4058 <= _722;
        1:
            _4058 <= _4055;
        2:
            _4058 <= _4057;
        default:
            _4058 <= _722;
        endcase
    end
    assign _4059 = _2250 ? _4058 : _722;
    assign _203 = _4059;
    always @(posedge _391) begin
        if (_389)
            _722 <= _1350;
        else
            _722 <= _203;
    end
    assign _4037 = _2246 & f_eng_push;
    assign _4063 = _4037 ? _2246 : _1193;
    assign _4031 = ~ _2246;
    assign _4032 = _4031 & f_eng_push;
    assign _4061 = _4032 ? _2369 : _2246;
    assign _2254 = _838[97:96];
    assign _2253 = _832[97:96];
    assign _2252 = _826[97:96];
    assign _2251 = _429[97:96];
    always @* begin
        case (f_winner)
        0:
            _2255 <= _2251;
        1:
            _2255 <= _2252;
        2:
            _2255 <= _2253;
        default:
            _2255 <= _2254;
        endcase
    end
    assign _2257 = _2249 ? _3145 : _2255;
    assign _2259 = _2257 == _2521;
    assign _2260 = _2250 & _2259;
    always @(posedge _391) begin
        if (_389)
            f_eng_push <= _1193;
        else
            f_eng_push <= _2260;
    end
    assign _2269 = _2246 | f_eng_push;
    assign _2266 = _2207 | _2210;
    assign _2267 = ~ _2266;
    assign _2265 = ~ _2175;
    assign _2268 = _2265 & _2267;
    assign _2270 = _2268 & _2269;
    assign _4064 = _2270 ? _4063 : _4061;
    assign _204 = _4064;
    always @(posedge _391) begin
        if (_389)
            _2246 <= _1193;
        else
            _2246 <= _204;
    end
    assign _4070 = _2246 ? _4035 : _722;
    assign _4028 = _2207 & _2210;
    assign _4068 = _4028 ? _2207 : _1193;
    assign _2208 = _304 & _313;
    assign _2209 = ~ _2208;
    assign _2210 = _1590 & _2209;
    assign _4022 = ~ _2207;
    assign _4023 = _4022 & _2210;
    assign _4066 = _4023 ? _2369 : _2207;
    assign _4069 = _2214 ? _4068 : _4066;
    assign _205 = _4069;
    always @(posedge _391) begin
        if (_389)
            _2207 <= _1193;
        else
            _2207 <= _205;
    end
    assign _2213 = _2207 | _2210;
    assign _2212 = ~ _2175;
    assign _2214 = _2212 & _2213;
    assign _4072 = _2214 ? _4071 : _4070;
    assign _4073 = _2175 ? f_pkt_pd0 : _4072;
    assign _206 = _4073;
    assign _207 = _206;
    assign _209 = host_tx_data;
    assign _3649 = _367 ? _207 : _209;
    always @(posedge _391) begin
        if (_389)
            _3663 <= _1350;
        else
            if (_3662)
                _3663 <= _3649;
    end
    assign _4611 = _3648 + _2534;
    assign _4608 = ~ _725;
    assign _2360 = ~ _313;
    assign _2361 = _304 & _2360;
    assign _2362 = ~ _2361;
    assign _2358 = ~ _2357;
    assign _1555 = ~ _313;
    assign _4597 = ~ _311;
    assign _4598 = _313 & _4597;
    assign _4599 = _4598 | _1551;
    assign _4602 = _4599 ? _1341 : _1342;
    assign _4590 = ~ _1572;
    assign _4591 = _1564 & _4590;
    assign _4592 = _753 | _4591;
    assign _4593 = _4592 | _4582;
    assign _4595 = _4593 ? _1342 : _4589;
    assign _4576 = g_run + _2120;
    assign _4573 = g_run + _2120;
    assign _4569 = vdd == g_last;
    assign _4567 = g_run == _1201;
    assign _4568 = ~ _4567;
    assign _4570 = _4568 & _4569;
    assign _4574 = _4570 ? _4573 : _2120;
    assign _4565 = _281 == _1342;
    assign _4577 = _4565 ? _4576 : _4574;
    assign _4578 = _4577 == _235;
    assign _4559 = g_run + _2120;
    assign _4555 = gnd == g_last;
    assign _4553 = g_run == _1201;
    assign _4554 = ~ _4553;
    assign _4556 = _4554 & _4555;
    assign _4560 = _4556 ? _4559 : _2120;
    assign _4551 = _281 == _1342;
    assign _4562 = _4551 ? _1201 : _4560;
    assign _4563 = _4562 == _235;
    assign _4579 = _1644 ? _4578 : _4563;
    assign _4580 = _1510 & _4579;
    assign _4581 = ~ _4580;
    assign _4547 = g_left == _3520;
    assign _4545 = g_left == _1324;
    assign _4548 = _3497 ? _4547 : _4545;
    assign _4540 = g_cnt + _5140;
    assign _4541 = _4540 == _1529;
    assign _4538 = g_cnt == _1529;
    assign _4542 = _1531 ? _4541 : _4538;
    assign _4536 = ~ _2162;
    assign _4537 = _1507 & _4536;
    assign _4543 = _4537 & _4542;
    assign _4549 = _4543 & _4548;
    assign _4582 = _4549 & _4581;
    assign _4584 = _4582 ? _2521 : _4535;
    assign _4586 = _2162 ? _3145 : _4584;
    assign _4532 = _1572 ? _4530 : _2521;
    assign _4526 = _1436 & _1434;
    assign _4528 = _4526 ? _1342 : g_mode;
    assign _4530 = _1553 ? _1342 : _4528;
    assign _4533 = _1564 ? _4532 : _4530;
    assign _4104 = _1572 ? _4103 : _4076;
    assign _4105 = _1564 ? _4104 : _4076;
    assign _210 = _4105;
    always @(posedge _391) begin
        if (_389)
            _4076 <= _1193;
        else
            _4076 <= _210;
    end
    assign _4117 = ~ _4103;
    assign _4115 = ~ f_lane1_out;
    assign _4116 = _4103 ? f_lane1_out : _4115;
    always @* begin
        case (_307)
        0:
            _4118 <= _4103;
        1:
            _4118 <= _4116;
        2:
            _4118 <= _4117;
        default:
            _4118 <= _4103;
        endcase
    end
    assign _4119 = _1572 ? _4118 : _2369;
    assign _4120 = _1564 ? _4119 : f_lane1_out;
    assign _1560 = _1480 == _1300;
    assign _1558 = _1445 == _1300;
    assign _1561 = _1473 ? _1560 : _1558;
    assign _1562 = _1441 ? vdd : _1561;
    assign _1563 = _311 ? _1505 : _1562;
    assign _4112 = ~ _1563;
    assign _4109 = _307 == _1342;
    assign _4106 = ~ _313;
    assign _4107 = _1414 & _4106;
    assign _4110 = _4107 & _4109;
    assign _4111 = _4110 & _1506;
    assign _4113 = _4111 & _4112;
    assign _4121 = _4113 ? _4076 : _4120;
    assign _4123 = _2146 ? _2369 : _4121;
    assign _4125 = _1548 ? _2369 : _4123;
    assign _4127 = _2131 ? _2369 : _4125;
    assign _4129 = _2129 ? _2369 : _4127;
    assign _211 = _4129;
    always @(posedge _391) begin
        if (_389)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _211;
    end
    assign _2144 = _1427 == f_lane1_out;
    assign _2145 = ~ _2144;
    assign _2138 = _307 == _1342;
    assign _2139 = ~ _2138;
    assign _2135 = ~ _311;
    assign _213 = host_lane1_readback;
    assign _2132 = ~ _313;
    assign _2133 = _1414 & _2132;
    assign _2134 = _2133 & _213;
    assign _2136 = _2134 & _2135;
    assign _2140 = _2136 & _2139;
    assign _2141 = _2140 & _1506;
    assign _2146 = _2141 & _2145;
    assign _4535 = _2146 ? _3145 : _4533;
    assign _1503 = ~ _1497;
    assign _1504 = _1500 & _1503;
    always @(posedge _391) begin
        if (_389)
            _1500 <= _1193;
        else
            _1500 <= _1497;
    end
    assign _1501 = ~ _1500;
    assign _1493 = _433[7:7];
    assign _1492 = _433[6:6];
    assign _1491 = _433[5:5];
    assign _1490 = _433[4:4];
    assign _1489 = _433[3:3];
    assign _1488 = _433[2:2];
    assign _1487 = _433[1:1];
    assign _1486 = _433[0:0];
    assign _215 = host_lane1_clk_pin;
    always @* begin
        case (_215)
        0:
            _1494 <= _1486;
        1:
            _1494 <= _1487;
        2:
            _1494 <= _1488;
        3:
            _1494 <= _1489;
        4:
            _1494 <= _1490;
        5:
            _1494 <= _1491;
        6:
            _1494 <= _1492;
        default:
            _1494 <= _1493;
        endcase
    end
    always @(posedge _391) begin
        if (_389)
            _1497 <= _1193;
        else
            _1497 <= _1494;
    end
    assign _1502 = _1497 & _1501;
    assign _217 = host_lane1_clk_edge;
    assign _1505 = _217 ? _1504 : _1502;
    assign _1484 = _1469 == _1300;
    assign _1481 = _1480 == _1469;
    assign _1474 = _1445 == _1469;
    assign _1472 = ~ _1436;
    assign _1463 = _219[15:2];
    assign _1464 = { _3145,
                     _1463 };
    assign _1460 = _219[15:1];
    assign _1461 = { _1193,
                     _1460 };
    assign _1465 = _1461 + _1464;
    assign _1457 = _219[15:1];
    assign _1458 = { _1193,
                     _1457 };
    assign _1455 = _313 & _1438;
    assign _1466 = _1455 ? _1465 : _1458;
    always @(posedge _391) begin
        if (_389)
            _1469 <= _1300;
        else
            _1469 <= _1466;
    end
    assign _1470 = _1445 < _1469;
    assign _1447 = _219[15:2];
    assign _1448 = { _3145,
                     _1447 };
    always @(posedge _391) begin
        if (_389)
            _1451 <= _1300;
        else
            _1451 <= _1448;
    end
    assign _4514 = ~ _1436;
    assign _4515 = _1471 & _4514;
    assign _4516 = _4515 ? _1480 : _1445;
    assign _4518 = _1441 ? _1300 : _4516;
    assign _4520 = _4518 + _5140;
    assign _4160 = _4154 == _1260;
    assign _1476 = _219[15:1];
    assign _1477 = { _1193,
                     _1476 };
    always @(posedge _391) begin
        if (_389)
            _1480 <= _1300;
        else
            _1480 <= _1477;
    end
    assign _4156 = { gnd,
                     _1480 };
    assign _4157 = _4156 == _4154;
    assign _4150 = { gnd,
                     _219 };
    always @(posedge _391) begin
        if (_389)
            _4153 <= _1260;
        else
            _4153 <= _4150;
    end
    assign _219 = host_lane1_div_int;
    assign _4144 = { gnd,
                     _219 };
    assign _4146 = _4144 - _3917;
    always @(posedge _391) begin
        if (_389)
            _4149 <= _1260;
        else
            _4149 <= _4146;
    end
    assign _221 = host_lane1_div_frac;
    assign _4164 = { gnd,
                     _221 };
    assign _4166 = _4165[7:0];
    assign _4167 = _4162 ? _4166 : _4138;
    assign _4168 = _4135 ? _4167 : _4138;
    assign _4170 = _2131 ? _1350 : _4168;
    assign _222 = _4170;
    always @(posedge _391) begin
        if (_389)
            _4138 <= _1350;
        else
            _4138 <= _222;
    end
    assign _4163 = { gnd,
                     _4138 };
    assign _4165 = _4163 + _4164;
    assign _4171 = _4165[8:8];
    assign _4172 = _4162 ? _4171 : _4143;
    assign _4173 = _4135 ? _4172 : _4143;
    assign _4175 = _2131 ? _1193 : _4173;
    assign _223 = _4175;
    always @(posedge _391) begin
        if (_389)
            _4143 <= _1193;
        else
            _4143 <= _223;
    end
    assign _4154 = _4143 ? _4153 : _4149;
    assign _4140 = { gnd,
                     _1445 };
    assign _4155 = _4140 == _4154;
    assign _4158 = _1473 ? _4157 : _4155;
    assign _4161 = _1441 ? _4160 : _4158;
    assign _4139 = ~ _311;
    assign _4162 = _4139 & _4161;
    assign _4522 = _4162 ? _1300 : _4520;
    assign _4134 = ~ _311;
    assign _4512 = ~ _1630;
    assign _2018 = f_pkt_tx_req1 | _2017;
    assign _1994 = f_pkt_tx_req0 | _1991;
    assign _1995 = ~ _1994;
    assign _4187 = _1612 == _1342;
    assign _4188 = f_rmw_go & _4187;
    assign _4184 = ~ _4178;
    assign _4185 = f_pkt_gh & _4184;
    assign _4189 = _4185 | _4188;
    assign _4191 = _4189 ? _1193 : _2029;
    assign _1407 = ~ f_sweeping;
    assign _225 = host_pkt_addr;
    assign _1395 = { gnd,
                     _225 };
    assign _1401 = _1395 < _1400;
    assign _1402 = _227 & _1401;
    assign _227 = host_pkt_we;
    assign _4179 = _1408 ? _227 : _4178;
    assign _228 = _4179;
    always @(posedge _391) begin
        if (_389)
            _4178 <= _1193;
        else
            _4178 <= _228;
    end
    assign _4180 = ~ _4178;
    assign _4181 = f_pkt_gh & _4180;
    assign _229 = _4181;
    always @(posedge _391) begin
        if (_389)
            _2059 <= _1193;
        else
            _2059 <= _229;
    end
    assign _4182 = _2029 | _2059;
    assign _230 = _4182;
    assign _1403 = _230 | _1402;
    assign _1404 = _232 & _1403;
    assign _1405 = ~ _1404;
    assign _232 = host_pkt_req;
    assign _1406 = _232 & _1405;
    assign _1408 = _1406 & _1407;
    assign _4193 = _1408 ? _2369 : _4191;
    assign _4195 = f_spec_we ? _1193 : _4193;
    assign _233 = _4195;
    always @(posedge _391) begin
        if (_389)
            _2029 <= _1193;
        else
            _2029 <= _233;
    end
    assign _2024 = f_pkt_tx_req1 | _2017;
    assign _2025 = ~ _2024;
    assign _2021 = f_pkt_tx_req0 | _1991;
    assign _2022 = ~ _2021;
    assign _2023 = _1970 & _2022;
    assign _2026 = _2023 & _2025;
    assign f_pkt_gh = _2026 & _2029;
    assign _4492 = f_pkt_gh & _4178;
    assign _4439 = f_pkt_wr1 ? _1193 : f_pkt_wv1;
    assign _1614 = _1612 == _1341;
    assign f_pkt_wr1 = f_rmw_go & _1614;
    assign _1596 = ~ f_pkt_wv1;
    assign _1616 = _1596 | f_pkt_wr1;
    assign _1591 = _304 & _313;
    assign _1585 = ~ _1546;
    assign _1579 = g_bitpos + _2120;
    assign _1574 = ~ _1515;
    assign g_tx_bit_0 = _1564 & _1572;
    assign _1575 = g_tx_bit_0 & _1574;
    assign _1576 = _1575 & g_data_left;
    assign _1577 = _1540 | _1576;
    assign _1580 = _1577 ? _1579 : g_bitpos;
    assign _1582 = _1580 == _1201;
    assign _1583 = ~ _1582;
    assign _1549 = _1548 & _313;
    assign _1584 = _1549 & _1583;
    assign _1586 = _1584 & _1585;
    always @(posedge _391) begin
        if (_389)
            _1589 <= _1193;
        else
            _1589 <= _1586;
    end
    assign _1545 = g_bitpos == _2412;
    assign _1536 = g_cnt[5:0];
    assign _1537 = _1536 < _243;
    assign _1538 = ~ _1537;
    assign _1532 = g_cnt[15:6];
    assign _1534 = _1532 == _1205;
    assign _1535 = ~ _1534;
    assign _1539 = _1535 | _1538;
    assign _235 = host_lane1_stuff_len;
    assign _4431 = g_run + _2120;
    assign _4432 = _1644 ? _4431 : _1201;
    assign _4427 = g_run + _2120;
    assign _4423 = _1644 == g_last;
    assign _4421 = g_run == _1201;
    assign _4422 = ~ _4421;
    assign _4424 = _4422 & _4423;
    assign _4428 = _4424 ? _4427 : _2120;
    assign _4419 = _281 == _1342;
    assign _4433 = _4419 ? _4432 : _4428;
    assign _4434 = _2162 ? _4417 : _4433;
    assign _4413 = g_run + _2120;
    assign _4414 = _4103 ? _4413 : _1201;
    assign _4409 = g_run + _2120;
    assign _4405 = _4103 == g_last;
    assign _4403 = g_run == _1201;
    assign _4404 = ~ _4403;
    assign _4406 = _4404 & _4405;
    assign _4410 = _4406 ? _4409 : _2120;
    assign _4401 = _281 == _1342;
    assign _4415 = _4401 ? _4414 : _4410;
    assign _4211 = _4210 ? _4208 : g_lim_0;
    assign _4212 = g_len_cap_0 ? _4211 : g_lim_0;
    assign _236 = _4212;
    always @(posedge _391) begin
        if (_389)
            g_lim_0 <= _1350;
        else
            g_lim_0 <= _236;
    end
    assign _1528 = { _1350,
                     g_lim_0 };
    assign _238 = host_lane1_frame_bits;
    assign _3475 = g_sr_0[14:0];
    assign _3476 = { _3475,
                     _1644 };
    assign _4213 = _1516 ? _3476 : g_sr_0;
    assign _4214 = _2162 ? g_sr_0 : _4213;
    assign _4215 = _1507 ? _4214 : g_sr_0;
    assign _4217 = _2131 ? _1300 : _4215;
    assign _239 = _4217;
    always @(posedge _391) begin
        if (_389)
            g_sr_0 <= _1300;
        else
            g_sr_0 <= _239;
    end
    assign _4203 = g_sr_0[3:0];
    assign _241 = host_lane1_len_max;
    assign _4204 = _241 < _4203;
    assign _4205 = _4204 ? _241 : _4203;
    assign _4207 = { _1193,
                     _4205,
                     _1201 };
    assign _243 = host_lane1_skip;
    assign _4201 = { _3145,
                     _243 };
    assign _4208 = _4201 + _4207;
    assign _4209 = { _1350,
                     _4208 };
    assign _4210 = _4209 < _238;
    assign _4238 = _4210 ? _2369 : g_len_known_0;
    assign _4224 = g_cnt[5:0];
    assign _4225 = _4224 == _267;
    assign _4220 = g_cnt[15:6];
    assign _4222 = _4220 == _1205;
    assign _4218 = ~ _269;
    assign _245 = host_lane1_len_en;
    assign _4219 = _245 & _4218;
    assign _4223 = _4219 & _4222;
    assign _4226 = _4223 & _4225;
    assign _4228 = _4226 ? _2369 : g_len_cap_0;
    assign _4229 = _1531 ? _4228 : g_len_cap_0;
    assign _4230 = _1516 ? _4229 : g_len_cap_0;
    assign _4231 = _2162 ? g_len_cap_0 : _4230;
    assign _4232 = _1507 ? _4231 : g_len_cap_0;
    assign _4234 = g_len_cap_0 ? _1193 : _4232;
    assign _4236 = _2131 ? _1193 : _4234;
    assign _246 = _4236;
    always @(posedge _391) begin
        if (_389)
            g_len_cap_0 <= _1193;
        else
            g_len_cap_0 <= _246;
    end
    assign _4239 = g_len_cap_0 ? _4238 : g_len_known_0;
    assign _4241 = _2131 ? _1193 : _4239;
    assign _247 = _4241;
    always @(posedge _391) begin
        if (_389)
            g_len_known_0 <= _1193;
        else
            g_len_known_0 <= _247;
    end
    assign _1529 = g_len_known_0 ? _1528 : _238;
    assign _4393 = g_cnt + _5140;
    assign _4394 = _1531 ? _4393 : _4391;
    assign _4395 = _1516 ? _4394 : _4391;
    assign _4376 = _2162 ? _4375 : _1644;
    assign _4100 = _4092[7:7];
    assign _4099 = _4092[6:6];
    assign _4098 = _4092[5:5];
    assign _4097 = _4092[4:4];
    assign _4096 = _4092[3:3];
    assign _4095 = _4092[2:2];
    assign _4094 = _4092[1:1];
    assign _4090 = _4082[7:7];
    assign _4089 = _4082[6:6];
    assign _4088 = _4082[5:5];
    assign _4087 = _4082[4:4];
    assign _4086 = _4082[3:3];
    assign _4085 = _4082[2:2];
    assign _4084 = _4082[1:1];
    assign _4285 = _383[127:120];
    assign _4284 = _383[119:112];
    assign _4283 = _383[111:104];
    assign _4282 = _383[103:96];
    assign _4281 = _383[95:88];
    assign _4280 = _383[87:80];
    assign _4279 = _383[79:72];
    assign _4278 = _383[71:64];
    assign _4277 = _383[63:56];
    assign _4276 = _383[55:48];
    assign _4275 = _383[47:40];
    assign _4274 = _383[39:32];
    assign _4273 = _383[31:24];
    assign _4272 = _383[23:16];
    assign _4271 = _383[15:8];
    assign _4270 = _383[7:0];
    assign _4258 = 12'b000000000001;
    assign _4259 = _1620 + _4258;
    assign _4256 = _1620 + _4258;
    assign _1628 = f_pkt_addr1 < _1400;
    assign _1629 = ~ _1628;
    assign _1625 = f_pkt_addr1[12:12];
    assign _1626 = ~ _1625;
    assign _249 = host_pkt1_len;
    assign _1621 = _1620 < _249;
    assign _1627 = _1621 & _1626;
    assign _1630 = _1627 & _1629;
    assign _2013 = ~ _2012;
    assign _2008 = ~ _2007;
    assign _2003 = _1436 | _1414;
    assign _4251 = _4249 ? _2369 : _2001;
    assign _4253 = _4247 ? _1193 : _4251;
    assign _250 = _4253;
    always @(posedge _391) begin
        if (_389)
            _2001 <= _1193;
        else
            _2001 <= _250;
    end
    assign _1997 = ~ _313;
    assign _1998 = _304 & _1997;
    assign _2002 = _1998 & _2001;
    assign _2004 = _2002 & _2003;
    assign _2009 = _2004 & _2008;
    assign _2014 = _2009 & _2013;
    assign f_pkt_tx_req1 = _2014 & _1630;
    assign _4254 = f_pkt_g1 & f_pkt_tx_req1;
    assign _4257 = _4254 ? _4256 : _1620;
    assign _4260 = f_pkt_acc1 ? _4259 : _4257;
    assign _4262 = _4249 ? _1357 : _4260;
    assign _251 = _4262;
    always @(posedge _391) begin
        if (_389)
            _1620 <= _1357;
        else
            _1620 <= _251;
    end
    assign _1623 = { gnd,
                     _1620 };
    assign _253 = host_pkt1_start;
    assign _1622 = { gnd,
                     _253 };
    assign f_pkt_addr1 = _1622 + _1623;
    assign _4263 = f_pkt_addr1[3:0];
    assign _254 = _4263;
    always @(posedge _391) begin
        if (_389)
            _4269 <= _1960;
        else
            _4269 <= _254;
    end
    always @* begin
        case (_4269)
        0:
            _4286 <= _4270;
        1:
            _4286 <= _4271;
        2:
            _4286 <= _4272;
        3:
            _4286 <= _4273;
        4:
            _4286 <= _4274;
        5:
            _4286 <= _4275;
        6:
            _4286 <= _4276;
        7:
            _4286 <= _4277;
        8:
            _4286 <= _4278;
        9:
            _4286 <= _4279;
        10:
            _4286 <= _4280;
        11:
            _4286 <= _4281;
        12:
            _4286 <= _4282;
        13:
            _4286 <= _4283;
        14:
            _4286 <= _4284;
        default:
            _4286 <= _4285;
        endcase
    end
    assign _4287 = _2012 ? _4286 : _4266;
    assign _255 = _4287;
    always @(posedge _391) begin
        if (_389)
            _4266 <= _1350;
        else
            _4266 <= _255;
    end
    assign _256 = _4266;
    assign _4077 = ~ _313;
    assign _4078 = _304 & _4077;
    assign _4079 = _4078 ? _256 : _3850;
    assign _257 = _2007;
    assign _2356 = ~ _257;
    assign _2354 = ~ _313;
    assign _2355 = _304 & _2354;
    assign _2357 = _2355 ? _2356 : _725;
    assign _4081 = _2357 ? _1348 : _4079;
    assign _1646 = g_byte[7:1];
    assign _1647 = { _1644,
                     _1646 };
    assign _1638 = g_byte[6:0];
    assign _1645 = { _1638,
                     _1644 };
    assign _1648 = _260 ? _1647 : _1645;
    assign _4292 = _1540 ? _1648 : _4291;
    assign _4293 = _1531 ? _4292 : _4291;
    assign _4294 = _1516 ? _4293 : _4291;
    assign _4295 = _2162 ? _4291 : _4294;
    assign _4288 = g_data_left ? _4082 : g_byte;
    assign _4289 = _1515 ? g_byte : _4288;
    assign _4290 = _1572 ? _4289 : g_byte;
    assign _4291 = _1564 ? _4290 : g_byte;
    assign _4296 = _1507 ? _4295 : _4291;
    assign _258 = _4296;
    always @(posedge _391) begin
        if (_389)
            g_byte <= _1350;
        else
            g_byte <= _258;
    end
    assign _2351 = g_bitpos == _1201;
    assign _2348 = ~ _1515;
    assign _2349 = _2348 & g_data_left;
    assign _2352 = _2349 & _2351;
    assign _4082 = _2352 ? _4081 : g_byte;
    assign _4083 = _4082[0:0];
    assign _4091 = { _4083,
                     _4084,
                     _4085,
                     _4086,
                     _4087,
                     _4088,
                     _4089,
                     _4090 };
    assign _260 = host_lane1_lsb_first;
    assign _4092 = _260 ? _4082 : _4091;
    assign _4093 = _4092[0:0];
    assign _4304 = g_bitpos + _2120;
    assign _4305 = _1540 ? _4304 : _4302;
    assign _4306 = _1531 ? _4305 : _4302;
    assign _4307 = _1516 ? _4306 : _4302;
    assign _4308 = _2162 ? _4302 : _4307;
    assign _4298 = g_bitpos + _2120;
    assign _4299 = g_data_left ? _4298 : g_bitpos;
    assign _4300 = _1515 ? g_bitpos : _4299;
    assign _4301 = _1572 ? _4300 : g_bitpos;
    assign _4302 = _1564 ? _4301 : g_bitpos;
    assign _4309 = _1507 ? _4308 : _4302;
    assign _4311 = _2131 ? _1201 : _4309;
    assign _261 = _4311;
    always @(posedge _391) begin
        if (_389)
            g_bitpos <= _1201;
        else
            g_bitpos <= _261;
    end
    always @* begin
        case (g_bitpos)
        0:
            _4101 <= _4093;
        1:
            _4101 <= _4094;
        2:
            _4101 <= _4095;
        3:
            _4101 <= _4096;
        4:
            _4101 <= _4097;
        5:
            _4101 <= _4098;
        6:
            _4101 <= _4099;
        default:
            _4101 <= _4100;
        endcase
    end
    assign _263 = host_lane1_crc_inv;
    assign _265 = host_lane1_init;
    assign _4364 = g_crc[30:0];
    assign _4366 = { _4364,
                     _1193 };
    assign _4357 = g_crc[31:31];
    assign _4358 = _1644 ^ _4357;
    assign _4360 = _4358 ? _274 : _2552;
    assign _4354 = g_crc[30:0];
    assign _4356 = { _4354,
                     _1193 };
    assign _4361 = _4356 ^ _4360;
    assign _267 = host_lane1_len_pos;
    assign _4350 = g_cnt[5:0];
    assign _4351 = _4350 < _267;
    assign _4352 = ~ _4351;
    assign _4345 = g_cnt[15:6];
    assign _4347 = _4345 == _1205;
    assign _4348 = ~ _4347;
    assign _269 = host_lane1_crc_resid;
    assign _4344 = ~ _269;
    assign _4349 = _4344 | _4348;
    assign _4353 = _4349 | _4352;
    assign _4362 = _4353 ? _4361 : _4343;
    assign _4363 = _1531 ? _4362 : _4343;
    assign _271 = host_lane1_crc_width;
    assign _4321 = g_left - _3520;
    assign _4322 = _3497 ? _4321 : _4319;
    assign _4323 = _1516 ? _4322 : _4319;
    assign _4324 = _2162 ? _4319 : _4323;
    assign _4315 = g_left - _3520;
    assign _4316 = g_data_left ? g_left : _4315;
    assign _4317 = _1515 ? g_left : _4316;
    assign _4318 = _1572 ? _4317 : g_left;
    assign _4319 = _1564 ? _4318 : g_left;
    assign _4325 = _1507 ? _4324 : _4319;
    assign _4326 = _4313 ? _271 : _4325;
    assign _4328 = _2131 ? _1324 : _4326;
    assign _272 = _4328;
    always @(posedge _391) begin
        if (_389)
            g_left <= _1324;
        else
            g_left <= _272;
    end
    assign _1570 = g_left == _1324;
    assign _1571 = ~ _1570;
    assign _3495 = ~ g_data_left;
    assign _3494 = _1507 & _1516;
    assign _3496 = _3494 & _3495;
    assign _3497 = _3496 & _1571;
    assign _4367 = _3497 ? _4366 : _4363;
    assign _4368 = _1516 ? _4367 : _4343;
    assign _4369 = _2162 ? _4343 : _4368;
    assign _274 = host_lane1_poly;
    assign _4335 = g_crc[31:31];
    assign _4336 = _4103 ^ _4335;
    assign _4338 = _4336 ? _274 : _2552;
    assign _4332 = g_crc[30:0];
    assign _4334 = { _4332,
                     _1193 };
    assign _4339 = _4334 ^ _4338;
    assign _4329 = g_crc[30:0];
    assign _4331 = { _4329,
                     _1193 };
    assign _4340 = g_data_left ? _4339 : _4331;
    assign _4341 = _1515 ? g_crc : _4340;
    assign _4342 = _1572 ? _4341 : g_crc;
    assign _4343 = _1564 ? _4342 : g_crc;
    assign _4370 = _1507 ? _4369 : _4343;
    assign _4371 = _2131 ? _265 : _4370;
    assign _4373 = _2129 ? _2552 : _4371;
    assign _275 = _4373;
    always @(posedge _391) begin
        if (_389)
            g_crc <= _2552;
        else
            g_crc <= _275;
    end
    assign _3501 = g_crc[31:31];
    assign _3502 = _3501 ^ _263;
    assign _4102 = g_data_left ? _4101 : _3502;
    assign _4103 = _1515 ? _2159 : _4102;
    assign _4374 = _1572 ? _4103 : g_last;
    assign _4375 = _1564 ? _4374 : g_last;
    assign _4377 = _1507 ? _4376 : _4375;
    assign _4379 = _2131 ? _2369 : _4377;
    assign _276 = _4379;
    always @(posedge _391) begin
        if (_389)
            g_last <= vdd;
        else
            g_last <= _276;
    end
    assign _2158 = ~ g_last;
    assign _2155 = _281 == _1341;
    assign _2159 = _2155 ? _2158 : gnd;
    assign _4381 = _307 == _1341;
    assign _4382 = _4381 ? _1427 : g_prev;
    assign _4383 = _1507 ? _4382 : g_prev;
    assign _4385 = _2131 ? _2369 : _4383;
    assign _277 = _4385;
    always @(posedge _391) begin
        if (_389)
            g_prev <= vdd;
        else
            g_prev <= _277;
    end
    assign _1643 = _1427 == g_prev;
    assign _1640 = _307 == _1341;
    assign _1644 = _1640 ? _1643 : _1427;
    assign _2160 = _1644 == _2159;
    assign _2161 = ~ _2160;
    assign _2162 = _1515 & _2161;
    assign _4396 = _2162 ? _4391 : _4395;
    assign _4387 = g_cnt + _5140;
    assign _4388 = g_data_left ? _4387 : g_cnt;
    assign _4389 = _1515 ? g_cnt : _4388;
    assign _4390 = _1572 ? _4389 : g_cnt;
    assign _4391 = _1564 ? _4390 : g_cnt;
    assign _4397 = _1507 ? _4396 : _4391;
    assign _4399 = _2131 ? _1300 : _4397;
    assign _278 = _4399;
    always @(posedge _391) begin
        if (_389)
            g_cnt <= _1300;
        else
            g_cnt <= _278;
    end
    assign g_data_left = g_cnt < _1529;
    assign _1565 = _1515 | g_data_left;
    assign _1572 = _1565 | _1571;
    assign _4416 = _1572 ? _4415 : g_run;
    assign _4417 = _1564 ? _4416 : g_run;
    assign _4435 = _1507 ? _4434 : _4417;
    assign _4437 = _2131 ? _1201 : _4435;
    assign _279 = _4437;
    always @(posedge _391) begin
        if (_389)
            g_run <= _1201;
        else
            g_run <= _279;
    end
    assign _1514 = g_run == _235;
    assign _281 = host_lane1_stuff;
    assign _1509 = _281 == _3145;
    assign _1510 = ~ _1509;
    assign _1515 = _1510 & _1514;
    assign _1516 = ~ _1515;
    assign _1517 = _1507 & _1516;
    assign _1531 = _1517 & g_data_left;
    assign _1540 = _1531 & _1539;
    assign _1546 = _1540 & _1545;
    assign _1590 = _1546 | _1589;
    assign f_pkt_push1 = _1590 & _1591;
    assign _1617 = f_pkt_push1 & _1616;
    assign f_pkt_acc1 = _1617 & _1630;
    assign _4441 = f_pkt_acc1 ? _2369 : _4439;
    assign _4443 = f_spec_we ? _1193 : _4441;
    assign _282 = _4443;
    always @(posedge _391) begin
        if (_389)
            f_pkt_wv1 <= _1193;
        else
            f_pkt_wv1 <= _282;
    end
    assign _2016 = _304 & _313;
    assign _2017 = _2016 & f_pkt_wv1;
    assign _4490 = f_pkt_g1 & _2017;
    assign _1990 = _351 & _362;
    assign _1991 = _1990 & f_pkt_wv0;
    assign _1397 = 7'b1000000;
    assign _4447 = _1397 < _284;
    assign _284 = host_spec_locs;
    assign _4445 = _284 == _1337;
    assign _4448 = _4445 | _4447;
    assign _4450 = _4448 ? _1397 : _284;
    assign _4451 = f_spec_we ? _4450 : _1398;
    assign _285 = _4451;
    always @(posedge _391) begin
        if (_389)
            _1398 <= _1397;
        else
            _1398 <= _285;
    end
    assign _1400 = { _1398,
                     _1324 };
    assign _1850 = f_pkt_addr0 < _1400;
    assign _1851 = ~ _1850;
    assign _1845 = { gnd,
                     _1842 };
    assign _287 = host_pkt0_start;
    assign _1844 = { gnd,
                     _287 };
    assign f_pkt_addr0 = _1844 + _1845;
    assign _1847 = f_pkt_addr0[12:12];
    assign _1848 = ~ _1847;
    assign _289 = host_pkt0_len;
    assign _4470 = _1842 + _4258;
    assign _4467 = _1842 + _4258;
    assign _4465 = f_pkt_g0 & f_pkt_tx_req0;
    assign _4468 = _4465 ? _4467 : _1842;
    assign _4454 = f_pkt_g1 ? _1341 : _1342;
    assign _4456 = f_pkt_g0 ? _3145 : _4454;
    assign _290 = _4456;
    always @(posedge _391) begin
        if (_389)
            _1612 <= _3145;
        else
            _1612 <= _290;
    end
    assign _1836 = _1612 == _3145;
    assign _1608 = ~ _1607;
    assign f_rmw_go = _1599 & _1608;
    assign f_pkt_wr0 = f_rmw_go & _1836;
    assign _4458 = f_pkt_wr0 ? _1193 : f_pkt_wv0;
    assign _4460 = f_pkt_acc0 ? _2369 : _4458;
    assign _4462 = f_spec_we ? _1193 : _4460;
    assign _291 = _4462;
    always @(posedge _391) begin
        if (_389)
            f_pkt_wv0 <= _1193;
        else
            f_pkt_wv0 <= _291;
    end
    assign _1834 = ~ f_pkt_wv0;
    assign _1838 = _1834 | f_pkt_wr0;
    assign _1829 = _351 & _362;
    assign f_pkt_push0 = _1828 & _1829;
    assign _1839 = f_pkt_push0 & _1838;
    assign f_pkt_acc0 = _1839 & _1852;
    assign _4471 = f_pkt_acc0 ? _4470 : _4468;
    assign _4473 = _4464 ? _1357 : _4471;
    assign _292 = _4473;
    always @(posedge _391) begin
        if (_389)
            _1842 <= _1357;
        else
            _1842 <= _292;
    end
    assign _1843 = _1842 < _289;
    assign _1849 = _1843 & _1848;
    assign _1852 = _1849 & _1851;
    assign _4480 = f_pkt_g0 & f_pkt_tx_req0;
    assign _4482 = _4464 ? _1193 : _4480;
    assign _4484 = _4479 ? _1193 : _4482;
    assign _293 = _4484;
    always @(posedge _391) begin
        if (_389)
            _1986 <= _1193;
        else
            _1986 <= _293;
    end
    assign _1987 = ~ _1986;
    assign _1982 = ~ _1981;
    assign _1977 = _1674 | _1652;
    assign _4486 = _4464 ? _2369 : _1975;
    assign _4488 = _4479 ? _1193 : _4486;
    assign _294 = _4488;
    always @(posedge _391) begin
        if (_389)
            _1975 <= _1193;
        else
            _1975 <= _294;
    end
    assign _1971 = ~ _362;
    assign _1972 = _351 & _1971;
    assign _1976 = _1972 & _1975;
    assign _1978 = _1976 & _1977;
    assign _1983 = _1978 & _1982;
    assign _1988 = _1983 & _1987;
    assign f_pkt_tx_req0 = _1988 & _1852;
    assign _1992 = f_pkt_tx_req0 | _1991;
    assign f_pkt_g0 = _1970 & _1992;
    assign _4489 = f_pkt_g0 & _1991;
    assign _4491 = _4489 | _4490;
    assign _4493 = _4491 | _4492;
    assign _296 = host_spec_locs_we;
    assign f_spec_we = _296 & _1375;
    assign _4495 = f_spec_we ? _1193 : _4493;
    assign _297 = _4495;
    always @(posedge _391) begin
        if (_389)
            _1599 <= _1193;
        else
            _1599 <= _297;
    end
    assign _1969 = ~ _1599;
    assign _1605 = ~ f_sweeping;
    assign _299 = host_rec_we;
    assign _1604 = _299 & _1375;
    assign f_store_we = _1604 & _1605;
    assign _1601 = f_beat < _2108;
    assign f_fetch_rd = f_in_fetch & _1601;
    assign _1603 = f_fetch_rd | f_sweeping;
    assign _1607 = _1603 | f_store_we;
    assign _1968 = ~ _1607;
    assign _1970 = _1968 & _1969;
    assign _1996 = _1970 & _1995;
    assign f_pkt_g1 = _1996 & _2018;
    assign _4496 = f_pkt_g1 & f_pkt_tx_req1;
    assign _4498 = _4249 ? _1193 : _4496;
    assign _4500 = _4247 ? _1193 : _4498;
    assign _300 = _4500;
    always @(posedge _391) begin
        if (_389)
            _2012 <= _1193;
        else
            _2012 <= _300;
    end
    assign _4505 = _2012 ? _2369 : _2007;
    assign _4501 = ~ _313;
    assign _4502 = _304 & _4501;
    assign _4503 = _4502 & _2359;
    assign _4507 = _4503 ? _1193 : _4505;
    assign _4249 = _363 == _2414;
    assign _4509 = _4249 ? _1193 : _4507;
    assign _4245 = _363 == _2108;
    assign _4243 = _363 == _2413;
    assign _4246 = _4243 | _4245;
    assign _4247 = _4246 | _398;
    assign _4511 = _4247 ? _1193 : _4509;
    assign _301 = _4511;
    always @(posedge _391) begin
        if (_389)
            _2007 <= _1193;
        else
            _2007 <= _301;
    end
    assign _4513 = _2007 | _4512;
    assign _302 = _4513;
    assign _1550 = ~ _313;
    assign _304 = host_pkt1_en;
    assign _1551 = _304 & _1550;
    assign _1552 = _1436 & _1551;
    assign _1553 = _1552 & _302;
    assign _4131 = _1436 & _1434;
    assign _753 = g_mode == _2521;
    assign _4130 = _1414 | _753;
    assign _4132 = _4130 | _4131;
    assign _4133 = _4132 | _1553;
    assign _4135 = _4133 & _4134;
    assign _4523 = _4135 ? _4522 : _1445;
    assign _4525 = _2131 ? _1300 : _4523;
    assign _305 = _4525;
    always @(posedge _391) begin
        if (_389)
            _1445 <= _1300;
        else
            _1445 <= _305;
    end
    assign _1452 = _1445 < _1451;
    assign _1453 = ~ _1452;
    assign _1442 = _1434 & _1438;
    assign _1454 = _1442 & _1453;
    assign _1471 = _1454 & _1470;
    assign _1473 = _1471 & _1472;
    assign _1482 = _1473 ? _1481 : _1474;
    assign _307 = host_lane1_code;
    assign _1438 = _307 == _1342;
    assign _1439 = ~ _1438;
    assign _1436 = g_mode == _1341;
    assign _1440 = _1436 | _1439;
    assign _1433 = ~ _311;
    always @(posedge _391) begin
        if (_389)
            _1430 <= _1193;
        else
            _1430 <= _1427;
    end
    assign _1423 = _433[7:7];
    assign _1422 = _433[6:6];
    assign _1421 = _433[5:5];
    assign _1420 = _433[4:4];
    assign _1419 = _433[3:3];
    assign _1418 = _433[2:2];
    assign _1417 = _433[1:1];
    assign _1416 = _433[0:0];
    assign _309 = host_lane1_data_pin;
    always @* begin
        case (_309)
        0:
            _1424 <= _1416;
        1:
            _1424 <= _1417;
        2:
            _1424 <= _1418;
        3:
            _1424 <= _1419;
        4:
            _1424 <= _1420;
        5:
            _1424 <= _1421;
        6:
            _1424 <= _1422;
        default:
            _1424 <= _1423;
        endcase
    end
    always @(posedge _391) begin
        if (_389)
            _1427 <= _1193;
        else
            _1427 <= _1424;
    end
    assign _1431 = _1427 ^ _1430;
    assign _1432 = _313 & _1431;
    assign _1434 = _1432 & _1433;
    assign _1441 = _1434 & _1440;
    assign _1485 = _1441 ? _1484 : _1482;
    assign _311 = host_lane1_clk_pin_en;
    assign _1506 = _311 ? _1505 : _1485;
    assign _313 = host_lane1_dir;
    assign _1415 = _1414 & _313;
    assign _1507 = _1415 & _1506;
    assign _4587 = _1507 ? _4586 : _4535;
    assign _1548 = _363 == _2413;
    assign _4589 = _1548 ? _3145 : _4587;
    assign _4313 = _363 == _2412;
    assign _4596 = _4313 ? _4595 : _4589;
    assign _2131 = _363 == _2414;
    assign _4603 = _2131 ? _4602 : _4596;
    assign _2128 = _363 == _2108;
    assign _2129 = _2128 | _398;
    assign _4605 = _2129 ? _3145 : _4603;
    assign _314 = _4605;
    always @(posedge _391) begin
        if (_389)
            g_mode <= _3145;
        else
            g_mode <= _314;
    end
    assign _1414 = g_mode == _1342;
    assign _1554 = _1414 | _1553;
    assign _1556 = _1554 & _1555;
    assign _1564 = _1556 & _1563;
    assign _2353 = _1564 & _2352;
    assign _2359 = _2353 & _2358;
    assign _2363 = _2359 & _2362;
    assign _2344 = ~ _362;
    assign _2345 = _351 & _2344;
    assign _2346 = ~ _2345;
    assign _2347 = _2343 & _2346;
    assign _2364 = _2347 | _2363;
    assign _2329 = _2325 == _1342;
    assign _2327 = _2325 == _1341;
    assign _2330 = _2327 | _2329;
    assign _4606 = _2250 & _2330;
    assign _4607 = _4606 | _2364;
    assign _315 = _4607;
    assign _4609 = _315 & _4608;
    assign _4612 = _4609 ? _4611 : _3648;
    assign _316 = _4612;
    always @(posedge _391) begin
        if (_389)
            _3648 <= _2532;
        else
            _3648 <= _316;
    end
    always @* begin
        case (_3648)
        0:
            _3850 <= _3663;
        1:
            _3850 <= _3669;
        2:
            _3850 <= _3675;
        3:
            _3850 <= _3681;
        4:
            _3850 <= _3687;
        5:
            _3850 <= _3693;
        6:
            _3850 <= _3699;
        7:
            _3850 <= _3705;
        8:
            _3850 <= _3711;
        9:
            _3850 <= _3717;
        10:
            _3850 <= _3723;
        11:
            _3850 <= _3729;
        12:
            _3850 <= _3735;
        13:
            _3850 <= _3741;
        14:
            _3850 <= _3747;
        15:
            _3850 <= _3753;
        16:
            _3850 <= _3759;
        17:
            _3850 <= _3765;
        18:
            _3850 <= _3771;
        19:
            _3850 <= _3777;
        20:
            _3850 <= _3783;
        21:
            _3850 <= _3789;
        22:
            _3850 <= _3795;
        23:
            _3850 <= _3801;
        24:
            _3850 <= _3807;
        25:
            _3850 <= _3813;
        26:
            _3850 <= _3819;
        27:
            _3850 <= _3825;
        28:
            _3850 <= _3831;
        29:
            _3850 <= _3837;
        30:
            _3850 <= _3843;
        default:
            _3850 <= _3849;
        endcase
    end
    assign _3644 = ~ _362;
    assign _3645 = _351 & _3644;
    assign _3851 = _3645 ? _199 : _3850;
    assign _317 = _1981;
    assign _2340 = ~ _317;
    assign _2338 = ~ _362;
    assign _2339 = _351 & _2338;
    assign _2341 = _2339 ? _2340 : _725;
    assign _3853 = _2341 ? _1348 : _3851;
    assign _1868 = g_byte_0[7:1];
    assign _1869 = { _1866,
                     _1868 };
    assign _1860 = g_byte_0[6:0];
    assign _1867 = { _1860,
                     _1866 };
    assign _1870 = _320 ? _1869 : _1867;
    assign _4617 = _1778 ? _1870 : _4616;
    assign _4618 = _1769 ? _4617 : _4616;
    assign _4619 = _1754 ? _4618 : _4616;
    assign _4620 = _2119 ? _4616 : _4619;
    assign _4613 = g_data_left_0 ? _3854 : g_byte_0;
    assign _4614 = _1753 ? g_byte_0 : _4613;
    assign _4615 = _1810 ? _4614 : g_byte_0;
    assign _4616 = _1802 ? _4615 : g_byte_0;
    assign _4621 = _1745 ? _4620 : _4616;
    assign _318 = _4621;
    always @(posedge _391) begin
        if (_389)
            g_byte_0 <= _1350;
        else
            g_byte_0 <= _318;
    end
    assign _3854 = _2336 ? _3853 : g_byte_0;
    assign _3855 = _3854[0:0];
    assign _3863 = { _3855,
                     _3856,
                     _3857,
                     _3858,
                     _3859,
                     _3860,
                     _3861,
                     _3862 };
    assign _320 = host_lane0_lsb_first;
    assign _3864 = _320 ? _3854 : _3863;
    assign _3865 = _3864[0:0];
    assign _4629 = g_bitpos_0 + _2120;
    assign _4630 = _1778 ? _4629 : _4627;
    assign _4631 = _1769 ? _4630 : _4627;
    assign _4632 = _1754 ? _4631 : _4627;
    assign _4633 = _2119 ? _4627 : _4632;
    assign _4623 = g_bitpos_0 + _2120;
    assign _4624 = g_data_left_0 ? _4623 : g_bitpos_0;
    assign _4625 = _1753 ? g_bitpos_0 : _4624;
    assign _4626 = _1810 ? _4625 : g_bitpos_0;
    assign _4627 = _1802 ? _4626 : g_bitpos_0;
    assign _4634 = _1745 ? _4633 : _4627;
    assign _4636 = _2088 ? _1201 : _4634;
    assign _321 = _4636;
    always @(posedge _391) begin
        if (_389)
            g_bitpos_0 <= _1201;
        else
            g_bitpos_0 <= _321;
    end
    always @* begin
        case (g_bitpos_0)
        0:
            _3873 <= _3865;
        1:
            _3873 <= _3866;
        2:
            _3873 <= _3867;
        3:
            _3873 <= _3868;
        4:
            _3873 <= _3869;
        5:
            _3873 <= _3870;
        6:
            _3873 <= _3871;
        default:
            _3873 <= _3872;
        endcase
    end
    assign _323 = host_lane0_crc_inv;
    assign _325 = host_lane0_init;
    assign _4689 = g_crc_0[30:0];
    assign _4691 = { _4689,
                     _1193 };
    assign _4682 = g_crc_0[31:31];
    assign _4683 = _1866 ^ _4682;
    assign _4685 = _4683 ? _334 : _2552;
    assign _4679 = g_crc_0[30:0];
    assign _4681 = { _4679,
                     _1193 };
    assign _4686 = _4681 ^ _4685;
    assign _327 = host_lane0_len_pos;
    assign _4675 = g_cnt_0[5:0];
    assign _4676 = _4675 < _327;
    assign _4677 = ~ _4676;
    assign _4670 = g_cnt_0[15:6];
    assign _4672 = _4670 == _1205;
    assign _4673 = ~ _4672;
    assign _329 = host_lane0_crc_resid;
    assign _4669 = ~ _329;
    assign _4674 = _4669 | _4673;
    assign _4678 = _4674 | _4677;
    assign _4687 = _4678 ? _4686 : _4668;
    assign _4688 = _1769 ? _4687 : _4668;
    assign _331 = host_lane0_crc_width;
    assign _4646 = g_left_0 - _3520;
    assign _4647 = _3573 ? _4646 : _4644;
    assign _4648 = _1754 ? _4647 : _4644;
    assign _4649 = _2119 ? _4644 : _4648;
    assign _4640 = g_left_0 - _3520;
    assign _4641 = g_data_left_0 ? g_left_0 : _4640;
    assign _4642 = _1753 ? g_left_0 : _4641;
    assign _4643 = _1810 ? _4642 : g_left_0;
    assign _4644 = _1802 ? _4643 : g_left_0;
    assign _4650 = _1745 ? _4649 : _4644;
    assign _4651 = _4638 ? _331 : _4650;
    assign _4653 = _2088 ? _1324 : _4651;
    assign _332 = _4653;
    always @(posedge _391) begin
        if (_389)
            g_left_0 <= _1324;
        else
            g_left_0 <= _332;
    end
    assign _1808 = g_left_0 == _1324;
    assign _1809 = ~ _1808;
    assign _3571 = ~ g_data_left_0;
    assign _3570 = _1745 & _1754;
    assign _3572 = _3570 & _3571;
    assign _3573 = _3572 & _1809;
    assign _4692 = _3573 ? _4691 : _4688;
    assign _1754 = ~ _1753;
    assign _4693 = _1754 ? _4692 : _4668;
    assign _4694 = _2119 ? _4668 : _4693;
    assign _334 = host_lane0_poly;
    assign _4660 = g_crc_0[31:31];
    assign _4661 = _3875 ^ _4660;
    assign _4663 = _4661 ? _334 : _2552;
    assign _4657 = g_crc_0[30:0];
    assign _4659 = { _4657,
                     _1193 };
    assign _4664 = _4659 ^ _4663;
    assign _4654 = g_crc_0[30:0];
    assign _4656 = { _4654,
                     _1193 };
    assign _4665 = g_data_left_0 ? _4664 : _4656;
    assign _4666 = _1753 ? g_crc_0 : _4665;
    assign _4667 = _1810 ? _4666 : g_crc_0;
    assign _4668 = _1802 ? _4667 : g_crc_0;
    assign _4695 = _1745 ? _4694 : _4668;
    assign _4696 = _2088 ? _325 : _4695;
    assign _4698 = _2086 ? _2552 : _4696;
    assign _335 = _4698;
    always @(posedge _391) begin
        if (_389)
            g_crc_0 <= _2552;
        else
            g_crc_0 <= _335;
    end
    assign _3577 = g_crc_0[31:31];
    assign _3578 = _3577 ^ _323;
    assign _3874 = g_data_left_0 ? _3873 : _3578;
    assign _3875 = _1753 ? _2116 : _3874;
    assign _4699 = _1810 ? _3875 : g_last_0;
    assign _4700 = _1802 ? _4699 : g_last_0;
    assign _4702 = _1745 ? _4701 : _4700;
    assign _4704 = _2088 ? _2369 : _4702;
    assign _336 = _4704;
    always @(posedge _391) begin
        if (_389)
            g_last_0 <= vdd;
        else
            g_last_0 <= _336;
    end
    assign _2115 = ~ g_last_0;
    assign _2112 = _341 == _1341;
    assign _2116 = _2112 ? _2115 : gnd;
    assign _4706 = _356 == _1341;
    assign _4707 = _4706 ? _1665 : g_prev_0;
    assign _4708 = _1745 ? _4707 : g_prev_0;
    assign _4710 = _2088 ? _2369 : _4708;
    assign _337 = _4710;
    always @(posedge _391) begin
        if (_389)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _337;
    end
    assign _1865 = _1665 == g_prev_0;
    assign _1862 = _356 == _1341;
    assign _1866 = _1862 ? _1865 : _1665;
    assign _2117 = _1866 == _2116;
    assign _2118 = ~ _2117;
    assign _2119 = _1753 & _2118;
    assign _4721 = _2119 ? _4716 : _4720;
    assign _4712 = g_cnt_0 + _5140;
    assign _4713 = g_data_left_0 ? _4712 : g_cnt_0;
    assign _4714 = _1753 ? g_cnt_0 : _4713;
    assign _4715 = _1810 ? _4714 : g_cnt_0;
    assign _4716 = _1802 ? _4715 : g_cnt_0;
    assign _4722 = _1745 ? _4721 : _4716;
    assign _4724 = _2088 ? _1300 : _4722;
    assign _338 = _4724;
    always @(posedge _391) begin
        if (_389)
            g_cnt_0 <= _1300;
        else
            g_cnt_0 <= _338;
    end
    assign g_data_left_0 = g_cnt_0 < _1767;
    assign _1803 = _1753 | g_data_left_0;
    assign _1810 = _1803 | _1809;
    assign _4741 = _1810 ? _4740 : g_run_0;
    assign _4742 = _1802 ? _4741 : g_run_0;
    assign _4760 = _1745 ? _4759 : _4742;
    assign _4762 = _2088 ? _1201 : _4760;
    assign _339 = _4762;
    always @(posedge _391) begin
        if (_389)
            g_run_0 <= _1201;
        else
            g_run_0 <= _339;
    end
    assign _1752 = g_run_0 == _184;
    assign _341 = host_lane0_stuff;
    assign _1747 = _341 == _3145;
    assign _1748 = ~ _1747;
    assign _1753 = _1748 & _1752;
    assign _2332 = ~ _1753;
    assign _2333 = _2332 & g_data_left_0;
    assign _2336 = _2333 & _2335;
    assign _1741 = ~ _1735;
    assign _1742 = _1738 & _1741;
    always @(posedge _391) begin
        if (_389)
            _1738 <= _1193;
        else
            _1738 <= _1735;
    end
    assign _1739 = ~ _1738;
    assign _1731 = _433[7:7];
    assign _1730 = _433[6:6];
    assign _1729 = _433[5:5];
    assign _1728 = _433[4:4];
    assign _1727 = _433[3:3];
    assign _1726 = _433[2:2];
    assign _1725 = _433[1:1];
    assign _1724 = _433[0:0];
    assign _343 = host_lane0_clk_pin;
    always @* begin
        case (_343)
        0:
            _1732 <= _1724;
        1:
            _1732 <= _1725;
        2:
            _1732 <= _1726;
        3:
            _1732 <= _1727;
        4:
            _1732 <= _1728;
        5:
            _1732 <= _1729;
        6:
            _1732 <= _1730;
        default:
            _1732 <= _1731;
        endcase
    end
    always @(posedge _391) begin
        if (_389)
            _1735 <= _1193;
        else
            _1735 <= _1732;
    end
    assign _1740 = _1735 & _1739;
    assign _345 = host_lane0_clk_edge;
    assign _1743 = _345 ? _1742 : _1740;
    assign _347 = host_lane0_div_int;
    assign _1714 = _347[15:1];
    assign _1715 = { _1193,
                     _1714 };
    always @(posedge _391) begin
        if (_389)
            _1718 <= _1300;
        else
            _1718 <= _1715;
    end
    assign _1798 = _1718 == _1300;
    assign _1796 = _1683 == _1300;
    assign _1799 = _1711 ? _1798 : _1796;
    assign _1800 = _1679 ? vdd : _1799;
    assign _1801 = _358 ? _1743 : _1800;
    assign _1793 = ~ _362;
    assign _1792 = _1652 | _1791;
    assign _1794 = _1792 & _1793;
    assign _1802 = _1794 & _1801;
    assign _2337 = _1802 & _2336;
    assign _2343 = _2337 & _2342;
    assign _4763 = ~ _362;
    assign _4764 = _351 & _4763;
    assign _4765 = _4764 & _2343;
    assign _4769 = _4765 ? _1193 : _4767;
    assign _4464 = _363 == _2120;
    assign _4771 = _4464 ? _1193 : _4769;
    assign _4477 = _363 == _2108;
    assign _4475 = _363 == _2107;
    assign _4478 = _4475 | _4477;
    assign _4479 = _4478 | _398;
    assign _4773 = _4479 ? _1193 : _4771;
    assign _348 = _4773;
    always @(posedge _391) begin
        if (_389)
            _1981 <= _1193;
        else
            _1981 <= _348;
    end
    assign _4775 = _1981 | _4774;
    assign _349 = _4775;
    assign _1788 = ~ _362;
    assign _351 = host_pkt0_en;
    assign _1789 = _351 & _1788;
    assign _1790 = _1674 & _1789;
    assign _1791 = _1790 & _349;
    assign _3903 = _1674 & _1672;
    assign _739 = g_mode_0 == _2521;
    assign _3902 = _1652 | _739;
    assign _3904 = _3902 | _3903;
    assign _3905 = _3904 | _1791;
    assign _3907 = _3905 & _3906;
    assign _4785 = _3907 ? _4784 : _1683;
    assign _4787 = _2088 ? _1300 : _4785;
    assign _352 = _4787;
    always @(posedge _391) begin
        if (_389)
            _1683 <= _1300;
        else
            _1683 <= _352;
    end
    assign _1690 = _1683 < _1689;
    assign _1691 = ~ _1690;
    assign _1680 = _1672 & _1676;
    assign _1692 = _1680 & _1691;
    assign _1709 = _1692 & _1708;
    assign _1711 = _1709 & _1710;
    assign _1720 = _1711 ? _1719 : _1712;
    assign _1676 = _356 == _1342;
    assign _1677 = ~ _1676;
    assign _1674 = g_mode_0 == _1341;
    assign _1678 = _1674 | _1677;
    assign _1671 = ~ _358;
    always @(posedge _391) begin
        if (_389)
            _1668 <= _1193;
        else
            _1668 <= _1665;
    end
    assign _1661 = _433[7:7];
    assign _1660 = _433[6:6];
    assign _1659 = _433[5:5];
    assign _1658 = _433[4:4];
    assign _1657 = _433[3:3];
    assign _1656 = _433[2:2];
    assign _1655 = _433[1:1];
    assign _1654 = _433[0:0];
    assign _354 = host_lane0_data_pin;
    always @* begin
        case (_354)
        0:
            _1662 <= _1654;
        1:
            _1662 <= _1655;
        2:
            _1662 <= _1656;
        3:
            _1662 <= _1657;
        4:
            _1662 <= _1658;
        5:
            _1662 <= _1659;
        6:
            _1662 <= _1660;
        default:
            _1662 <= _1661;
        endcase
    end
    always @(posedge _391) begin
        if (_389)
            _1665 <= _1193;
        else
            _1665 <= _1662;
    end
    assign _1669 = _1665 ^ _1668;
    assign _1670 = _362 & _1669;
    assign _1672 = _1670 & _1671;
    assign _1679 = _1672 & _1678;
    assign _1723 = _1679 ? _1722 : _1720;
    assign _1744 = _358 ? _1743 : _1723;
    assign _356 = host_lane0_code;
    assign _2095 = _356 == _1342;
    assign _2096 = ~ _2095;
    assign _358 = host_lane0_clk_pin_en;
    assign _2092 = ~ _358;
    assign _360 = host_lane0_readback;
    assign _362 = host_lane0_dir;
    assign _2089 = ~ _362;
    assign _2090 = _1652 & _2089;
    assign _2091 = _2090 & _360;
    assign _2093 = _2091 & _2092;
    assign _2097 = _2093 & _2096;
    assign _2098 = _2097 & _1744;
    assign _2103 = _2098 & _2102;
    assign _4801 = _2103 ? _3145 : _4799;
    assign _4853 = _1745 ? _4852 : _4801;
    assign _1786 = _363 == _2107;
    assign _4855 = _1786 ? _3145 : _4853;
    assign _4638 = _363 == _2418;
    assign _4862 = _4638 ? _4861 : _4855;
    assign _2088 = _363 == _2120;
    assign _4869 = _2088 ? _4868 : _4862;
    assign _3195 = _838[90:88];
    assign _3194 = _832[90:88];
    assign _3193 = _826[90:88];
    assign _3192 = _429[90:88];
    always @* begin
        case (f_winner)
        0:
            _3196 <= _3192;
        1:
            _3196 <= _3193;
        2:
            _3196 <= _3194;
        default:
            _3196 <= _3195;
        endcase
    end
    assign _3188 = _838[87:87];
    assign _3187 = _832[87:87];
    assign _3186 = _826[87:87];
    assign _3185 = _429[87:87];
    always @* begin
        case (f_winner)
        0:
            _3189 <= _3185;
        1:
            _3189 <= _3186;
        2:
            _3189 <= _3187;
        default:
            _3189 <= _3188;
        endcase
    end
    assign _4788 = ~ _3189;
    assign _4789 = _1317 & _4788;
    assign _4791 = _4789 ? _3196 : _1201;
    assign _363 = _4791;
    assign _2085 = _363 == _2108;
    assign _2086 = _2085 | _398;
    assign _4871 = _2086 ? _3145 : _4869;
    assign _364 = _4871;
    always @(posedge _391) begin
        if (_389)
            g_mode_0 <= _3145;
        else
            g_mode_0 <= _364;
    end
    assign _1652 = g_mode_0 == _1342;
    assign _1653 = _1652 & _362;
    assign _1745 = _1653 & _1744;
    assign _1755 = _1745 & _1754;
    assign _1769 = _1755 & g_data_left_0;
    assign _1778 = _1769 & _1777;
    assign _1784 = _1778 & _1783;
    assign _1828 = _1784 | _1827;
    assign _2175 = _1828 & _2174;
    assign _3627 = _2175 | _2214;
    assign _366 = host_rx_to_tx;
    assign _3628 = _366 & _3627;
    assign _367 = _3628;
    assign _3654 = _367 | _3653;
    assign _3656 = _3654 & _3655;
    assign _4872 = _3656 ^ _4609;
    assign _4878 = _4872 ? _4877 : _368;
    always @(posedge _391) begin
        if (_389)
            _4881 <= _1324;
        else
            _4881 <= _4878;
    end
    assign _368 = _4881;
    assign _725 = _368 == _1324;
    assign _4883 = _725 ? _1348 : _3850;
    assign _2324 = _821[28:27];
    assign _2322 = _838[95:94];
    assign _2321 = _832[95:94];
    assign _2320 = _826[95:94];
    assign _2319 = _429[95:94];
    always @* begin
        case (f_winner)
        0:
            _2323 <= _2319;
        1:
            _2323 <= _2320;
        2:
            _2323 <= _2321;
        default:
            _2323 <= _2322;
        endcase
    end
    assign _2325 = _2249 ? _2324 : _2323;
    always @* begin
        case (_2325)
        0:
            _4895 <= _718;
        1:
            _4895 <= _4883;
        2:
            _4895 <= _4892;
        default:
            _4895 <= _4894;
        endcase
    end
    assign _4896 = _2250 ? _4895 : _718;
    assign _369 = _4896;
    always @(posedge _391) begin
        if (_389)
            _718 <= _1350;
        else
            _718 <= _369;
    end
    assign _719 = _718[0:0];
    assign _4907 = 8'b00001000;
    assign _4906 = 8'b00000111;
    assign _4905 = _713 - _2200;
    assign _4902 = _821[30:29];
    assign _838 = _428[511:400];
    assign _4900 = _838[99:98];
    assign _832 = _428[399:288];
    assign _4899 = _832[99:98];
    assign _4898 = _826[99:98];
    assign _4897 = _429[99:98];
    always @* begin
        case (f_winner)
        0:
            _4901 <= _4897;
        1:
            _4901 <= _4898;
        2:
            _4901 <= _4899;
        default:
            _4901 <= _4900;
        endcase
    end
    assign _4903 = _2249 ? _4902 : _4901;
    always @* begin
        case (_4903)
        0:
            _4908 <= _713;
        1:
            _4908 <= _4905;
        2:
            _4908 <= _4906;
        default:
            _4908 <= _4907;
        endcase
    end
    assign _4909 = _2250 ? _4908 : _713;
    assign _370 = _4909;
    always @(posedge _391) begin
        if (_389)
            _713 <= _1350;
        else
            _713 <= _370;
    end
    assign _715 = _713 == _1350;
    assign _943 = _826[61:58];
    always @* begin
        case (_943)
        0:
            _944 <= vdd;
        1:
            _944 <= _715;
        2:
            _944 <= _719;
        3:
            _944 <= _723;
        4:
            _944 <= _725;
        5:
            _944 <= _727;
        6:
            _944 <= _731;
        7:
            _944 <= _734;
        8:
            _944 <= _739;
        9:
            _944 <= _742;
        10:
            _944 <= _745;
        11:
            _944 <= _748;
        12:
            _944 <= _753;
        13:
            _944 <= _756;
        14:
            _944 <= _759;
        default:
            _944 <= _762;
        endcase
    end
    assign _946 = _944 ^ _945;
    assign _938 = _826[57:42];
    assign _940 = _938 == _1190;
    assign _929 = _875[57:42];
    assign _930 = { gnd,
                    _929 };
    assign _931 = _930 + _918;
    always @(posedge _391) begin
        if (_389)
            _934 <= _1260;
        else
            _934 <= _931;
    end
    assign _935 = _934 < _874;
    assign _936 = ~ _935;
    assign _925 = _826[41:26];
    assign _927 = _925 == _1300;
    assign _673 = _669 + _2120;
    assign _4924 = _669 + _2120;
    assign _4920 = _669 == _2412;
    assign _4921 = ~ _4920;
    assign _4918 = _449[0:0];
    assign _4922 = _4918 & _4921;
    assign _4925 = _4922 ? _4924 : _669;
    assign _4915 = _449[0:0];
    assign _4916 = ~ _4915;
    assign _4914 = f_chg_now[0:0];
    assign _4917 = _4914 & _4916;
    assign _4927 = _4917 ? _2120 : _4925;
    assign _4911 = _413 == _1342;
    assign _4913 = _4911 ? _1201 : _669;
    assign _4910 = _413 == _1341;
    assign _4928 = _4910 ? _4927 : _4913;
    assign _371 = _4928;
    always @(posedge _391) begin
        if (_389)
            _669 <= _1201;
        else
            _669 <= _371;
    end
    assign _671 = _669 == _2412;
    assign _674 = _671 ? _669 : _673;
    assign _664 = _449[0:0];
    assign _665 = ~ _664;
    assign _663 = f_chg_now[0:0];
    assign _666 = _663 & _665;
    assign _676 = _666 ? _2120 : _674;
    assign _660 = f_changed_all[0:0];
    assign _661 = f_in_fetch & _660;
    assign _677 = _661 ? _676 : _1201;
    assign _909 = _879[0:0];
    assign _911 = _909 ? _677 : _1201;
    assign _652 = _648 + _2120;
    assign _4943 = _648 + _2120;
    assign _4939 = _648 == _2412;
    assign _4940 = ~ _4939;
    assign _4937 = _449[1:1];
    assign _4941 = _4937 & _4940;
    assign _4944 = _4941 ? _4943 : _648;
    assign _4934 = _449[1:1];
    assign _4935 = ~ _4934;
    assign _4933 = f_chg_now[1:1];
    assign _4936 = _4933 & _4935;
    assign _4946 = _4936 ? _2120 : _4944;
    assign _4930 = _413 == _1342;
    assign _4932 = _4930 ? _1201 : _648;
    assign _4929 = _413 == _1341;
    assign _4947 = _4929 ? _4946 : _4932;
    assign _372 = _4947;
    always @(posedge _391) begin
        if (_389)
            _648 <= _1201;
        else
            _648 <= _372;
    end
    assign _650 = _648 == _2412;
    assign _653 = _650 ? _648 : _652;
    assign _643 = _449[1:1];
    assign _644 = ~ _643;
    assign _642 = f_chg_now[1:1];
    assign _645 = _642 & _644;
    assign _655 = _645 ? _2120 : _653;
    assign _639 = f_changed_all[1:1];
    assign _640 = f_in_fetch & _639;
    assign _656 = _640 ? _655 : _1201;
    assign _906 = _879[1:1];
    assign _908 = _906 ? _656 : _1201;
    assign _912 = _908 < _911;
    assign _913 = _912 ? _911 : _908;
    assign _629 = _625 + _2120;
    assign _4962 = _625 + _2120;
    assign _4958 = _625 == _2412;
    assign _4959 = ~ _4958;
    assign _4956 = _449[2:2];
    assign _4960 = _4956 & _4959;
    assign _4963 = _4960 ? _4962 : _625;
    assign _4953 = _449[2:2];
    assign _4954 = ~ _4953;
    assign _4952 = f_chg_now[2:2];
    assign _4955 = _4952 & _4954;
    assign _4965 = _4955 ? _2120 : _4963;
    assign _4949 = _413 == _1342;
    assign _4951 = _4949 ? _1201 : _625;
    assign _4948 = _413 == _1341;
    assign _4966 = _4948 ? _4965 : _4951;
    assign _373 = _4966;
    always @(posedge _391) begin
        if (_389)
            _625 <= _1201;
        else
            _625 <= _373;
    end
    assign _627 = _625 == _2412;
    assign _630 = _627 ? _625 : _629;
    assign _620 = _449[2:2];
    assign _621 = ~ _620;
    assign _619 = f_chg_now[2:2];
    assign _622 = _619 & _621;
    assign _632 = _622 ? _2120 : _630;
    assign _616 = f_changed_all[2:2];
    assign _617 = f_in_fetch & _616;
    assign _633 = _617 ? _632 : _1201;
    assign _901 = _879[2:2];
    assign _903 = _901 ? _633 : _1201;
    assign _608 = _604 + _2120;
    assign _4981 = _604 + _2120;
    assign _4977 = _604 == _2412;
    assign _4978 = ~ _4977;
    assign _4975 = _449[3:3];
    assign _4979 = _4975 & _4978;
    assign _4982 = _4979 ? _4981 : _604;
    assign _4972 = _449[3:3];
    assign _4973 = ~ _4972;
    assign _4971 = f_chg_now[3:3];
    assign _4974 = _4971 & _4973;
    assign _4984 = _4974 ? _2120 : _4982;
    assign _4968 = _413 == _1342;
    assign _4970 = _4968 ? _1201 : _604;
    assign _4967 = _413 == _1341;
    assign _4985 = _4967 ? _4984 : _4970;
    assign _374 = _4985;
    always @(posedge _391) begin
        if (_389)
            _604 <= _1201;
        else
            _604 <= _374;
    end
    assign _606 = _604 == _2412;
    assign _609 = _606 ? _604 : _608;
    assign _599 = _449[3:3];
    assign _600 = ~ _599;
    assign _598 = f_chg_now[3:3];
    assign _601 = _598 & _600;
    assign _611 = _601 ? _2120 : _609;
    assign _595 = f_changed_all[3:3];
    assign _596 = f_in_fetch & _595;
    assign _612 = _596 ? _611 : _1201;
    assign _898 = _879[3:3];
    assign _900 = _898 ? _612 : _1201;
    assign _904 = _900 < _903;
    assign _905 = _904 ? _903 : _900;
    assign _914 = _905 < _913;
    assign _915 = _914 ? _913 : _905;
    assign _583 = _579 + _2120;
    assign _5000 = _579 + _2120;
    assign _4996 = _579 == _2412;
    assign _4997 = ~ _4996;
    assign _4994 = _449[4:4];
    assign _4998 = _4994 & _4997;
    assign _5001 = _4998 ? _5000 : _579;
    assign _4991 = _449[4:4];
    assign _4992 = ~ _4991;
    assign _4990 = f_chg_now[4:4];
    assign _4993 = _4990 & _4992;
    assign _5003 = _4993 ? _2120 : _5001;
    assign _4987 = _413 == _1342;
    assign _4989 = _4987 ? _1201 : _579;
    assign _4986 = _413 == _1341;
    assign _5004 = _4986 ? _5003 : _4989;
    assign _375 = _5004;
    always @(posedge _391) begin
        if (_389)
            _579 <= _1201;
        else
            _579 <= _375;
    end
    assign _581 = _579 == _2412;
    assign _584 = _581 ? _579 : _583;
    assign _574 = _449[4:4];
    assign _575 = ~ _574;
    assign _573 = f_chg_now[4:4];
    assign _576 = _573 & _575;
    assign _586 = _576 ? _2120 : _584;
    assign _570 = f_changed_all[4:4];
    assign _571 = f_in_fetch & _570;
    assign _587 = _571 ? _586 : _1201;
    assign _891 = _879[4:4];
    assign _893 = _891 ? _587 : _1201;
    assign _562 = _558 + _2120;
    assign _5019 = _558 + _2120;
    assign _5015 = _558 == _2412;
    assign _5016 = ~ _5015;
    assign _5013 = _449[5:5];
    assign _5017 = _5013 & _5016;
    assign _5020 = _5017 ? _5019 : _558;
    assign _5010 = _449[5:5];
    assign _5011 = ~ _5010;
    assign _5009 = f_chg_now[5:5];
    assign _5012 = _5009 & _5011;
    assign _5022 = _5012 ? _2120 : _5020;
    assign _5006 = _413 == _1342;
    assign _5008 = _5006 ? _1201 : _558;
    assign _5005 = _413 == _1341;
    assign _5023 = _5005 ? _5022 : _5008;
    assign _376 = _5023;
    always @(posedge _391) begin
        if (_389)
            _558 <= _1201;
        else
            _558 <= _376;
    end
    assign _560 = _558 == _2412;
    assign _563 = _560 ? _558 : _562;
    assign _553 = _449[5:5];
    assign _554 = ~ _553;
    assign _552 = f_chg_now[5:5];
    assign _555 = _552 & _554;
    assign _565 = _555 ? _2120 : _563;
    assign _549 = f_changed_all[5:5];
    assign _550 = f_in_fetch & _549;
    assign _566 = _550 ? _565 : _1201;
    assign _888 = _879[5:5];
    assign _890 = _888 ? _566 : _1201;
    assign _894 = _890 < _893;
    assign _895 = _894 ? _893 : _890;
    assign _539 = _535 + _2120;
    assign _5038 = _535 + _2120;
    assign _5034 = _535 == _2412;
    assign _5035 = ~ _5034;
    assign _5032 = _449[6:6];
    assign _5036 = _5032 & _5035;
    assign _5039 = _5036 ? _5038 : _535;
    assign _5029 = _449[6:6];
    assign _5030 = ~ _5029;
    assign _5028 = f_chg_now[6:6];
    assign _5031 = _5028 & _5030;
    assign _5041 = _5031 ? _2120 : _5039;
    assign _5025 = _413 == _1342;
    assign _5027 = _5025 ? _1201 : _535;
    assign _5024 = _413 == _1341;
    assign _5042 = _5024 ? _5041 : _5027;
    assign _377 = _5042;
    always @(posedge _391) begin
        if (_389)
            _535 <= _1201;
        else
            _535 <= _377;
    end
    assign _537 = _535 == _2412;
    assign _540 = _537 ? _535 : _539;
    assign _530 = _449[6:6];
    assign _531 = ~ _530;
    assign _529 = f_chg_now[6:6];
    assign _532 = _529 & _531;
    assign _542 = _532 ? _2120 : _540;
    assign _526 = f_changed_all[6:6];
    assign _527 = f_in_fetch & _526;
    assign _543 = _527 ? _542 : _1201;
    assign _883 = _879[6:6];
    assign _885 = _883 ? _543 : _1201;
    assign _518 = _514 + _2120;
    assign _5057 = _514 + _2120;
    assign _5053 = _514 == _2412;
    assign _5054 = ~ _5053;
    assign _5051 = _449[7:7];
    assign _5055 = _5051 & _5054;
    assign _5058 = _5055 ? _5057 : _514;
    assign _5048 = _449[7:7];
    assign _5049 = ~ _5048;
    assign _5047 = f_chg_now[7:7];
    assign _5050 = _5047 & _5049;
    assign _5060 = _5050 ? _2120 : _5058;
    assign _5044 = _413 == _1342;
    assign _5046 = _5044 ? _1201 : _514;
    assign _5043 = _413 == _1341;
    assign _5061 = _5043 ? _5060 : _5046;
    assign _378 = _5061;
    always @(posedge _391) begin
        if (_389)
            _514 <= _1201;
        else
            _514 <= _378;
    end
    assign _516 = _514 == _2412;
    assign _519 = _516 ? _514 : _518;
    assign _509 = _449[7:7];
    assign _510 = ~ _509;
    assign _508 = f_chg_now[7:7];
    assign _511 = _508 & _510;
    assign _521 = _511 ? _2120 : _519;
    assign _505 = f_changed_all[7:7];
    assign _506 = f_in_fetch & _505;
    assign _522 = _506 ? _521 : _1201;
    assign _879 = _875[23:16];
    assign _880 = _879[7:7];
    assign _882 = _880 ? _522 : _1201;
    assign _886 = _882 < _885;
    assign _887 = _886 ? _885 : _882;
    assign _896 = _887 < _895;
    assign _897 = _896 ? _895 : _887;
    assign _916 = _897 < _915;
    assign _917 = _916 ? _915 : _897;
    assign _918 = { _1244,
                    _917 };
    assign _5064 = f_beat == _2120;
    assign _5065 = _5064 ? _383 : _427;
    assign _5062 = _413 == _1341;
    assign _5066 = _5062 ? _5065 : _427;
    assign _379 = _5066;
    always @(posedge _391) begin
        if (_389)
            _427 <= _417;
        else
            _427 <= _379;
    end
    assign _494 = f_beat == _2120;
    assign _495 = f_in_fetch & _494;
    assign _496 = _495 ? _383 : _427;
    assign _5069 = f_beat == _2107;
    assign _5070 = _5069 ? _383 : _424;
    assign _5067 = _413 == _1341;
    assign _5071 = _5067 ? _5070 : _424;
    assign _380 = _5071;
    always @(posedge _391) begin
        if (_389)
            _424 <= _417;
        else
            _424 <= _380;
    end
    assign _490 = f_beat == _2107;
    assign _491 = f_in_fetch & _490;
    assign _492 = _491 ? _383 : _424;
    assign _5074 = f_beat == _2418;
    assign _5075 = _5074 ? _383 : _421;
    assign _5072 = _413 == _1341;
    assign _5076 = _5072 ? _5075 : _421;
    assign _381 = _5076;
    always @(posedge _391) begin
        if (_389)
            _421 <= _417;
        else
            _421 <= _381;
    end
    assign _486 = f_beat == _2418;
    assign _487 = f_in_fetch & _486;
    assign _488 = _487 ? _383 : _421;
    assign _383 = ram_rec_rdata;
    assign _482 = f_beat == _2108;
    assign _483 = f_in_fetch & _482;
    assign _484 = _483 ? _383 : _418;
    assign _497 = { _484,
                    _488,
                    _492,
                    _496 };
    assign _875 = _497[287:176];
    assign _876 = _875[41:26];
    assign _877 = { gnd,
                    _876 };
    assign _919 = _877 + _918;
    always @(posedge _391) begin
        if (_389)
            _922 <= _1260;
        else
            _922 <= _919;
    end
    assign gnd = 1'b0;
    assign _874 = { gnd,
                    _871 };
    assign _923 = _874 < _922;
    assign _924 = ~ _923;
    assign _928 = _924 | _927;
    assign _937 = _928 & _936;
    assign _5104 = _470 + _5140;
    assign _5100 = _470 == _1190;
    assign _5101 = ~ _5100;
    assign _5102 = _5098 & _5101;
    assign _5105 = _5102 ? _5104 : _470;
    assign _5084 = _5083[2:2];
    assign _5085 = _2250 & _5084;
    assign _5107 = _5085 ? _1300 : _5105;
    assign _5109 = _2447 ? _1300 : _5107;
    assign _384 = _5109;
    always @(posedge _391) begin
        if (_389)
            _470 <= _1300;
        else
            _470 <= _384;
    end
    assign _5121 = _467 + _5140;
    assign _5117 = _467 == _1190;
    assign _5118 = ~ _5117;
    assign _5096 = 9'b111111111;
    assign _5097 = _5089 == _5096;
    assign _5094 = 6'b111111;
    assign _5093 = _5089[5:0];
    assign _5095 = _5093 == _5094;
    assign _5088 = 9'b000000000;
    assign _5110 = 9'b000000001;
    assign _5111 = _5089 + _5110;
    assign _5113 = _2447 ? _5088 : _5111;
    assign _385 = _5113;
    always @(posedge _391) begin
        if (_389)
            _5089 <= _5088;
        else
            _5089 <= _385;
    end
    assign _5090 = _5089[2:0];
    assign _5092 = _5090 == _2412;
    assign _5086 = _821[63:62];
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
    assign _5122 = _5119 ? _5121 : _467;
    assign _5114 = _5083[1:1];
    assign _5115 = _2250 & _5114;
    assign _5124 = _5115 ? _1300 : _5122;
    assign _5126 = _2447 ? _1300 : _5124;
    assign _386 = _5126;
    always @(posedge _391) begin
        if (_389)
            _467 <= _1300;
        else
            _467 <= _386;
    end
    assign _870 = _826[25:24];
    always @* begin
        case (_870)
        0:
            _871 <= _464;
        1:
            _871 <= _467;
        2:
            _871 <= _470;
        default:
            _871 <= _470;
        endcase
    end
    assign _873 = _871 == _1190;
    assign _941 = _873 ? _940 : _937;
    always @(posedge _391) begin
        if (_389)
            _452 <= _1350;
        else
            _452 <= _436;
    end
    assign f_chg_now = _436 ^ _452;
    assign _5128 = _413 == _1342;
    assign _5130 = _5128 ? _1350 : _449;
    assign _5127 = _413 == _1341;
    assign _5131 = _5127 ? f_changed_all : _5130;
    assign _5133 = _2447 ? _1350 : _5131;
    assign _387 = _5133;
    always @(posedge _391) begin
        if (_389)
            _449 <= _1350;
        else
            _449 <= _387;
    end
    assign f_changed_all = _449 | f_chg_now;
    assign _864 = f_changed_all & f_chgmask1;
    assign _866 = _864 == _1350;
    assign _867 = ~ _866;
    assign f_chgmask1 = _826[23:16];
    assign _863 = f_chgmask1 == _1350;
    assign _868 = _863 | _867;
    assign _857 = _826[7:0];
    assign _855 = _826[15:8];
    assign vdd = 1'b1;
    assign _389 = clear;
    assign _391 = clock;
    assign _393 = pins_in;
    always @(posedge _391) begin
        if (_389)
            _433 <= _1350;
        else
            _433 <= _393;
    end
    always @(posedge _391) begin
        if (_389)
            _436 <= _1350;
        else
            _436 <= _433;
    end
    assign _856 = _436 ^ _855;
    assign _858 = _856 & _857;
    assign _860 = _858 == _1350;
    assign _826 = _428[287:176];
    assign f_valid1 = _826[111:111];
    assign _861 = f_valid1 & _860;
    assign _869 = _861 & _868;
    assign _942 = _869 & _941;
    assign _947 = _942 & _946;
    assign _986 = _947 & _985;
    assign _987 = f_in_eval & _986;
    assign _991 = _987 & _990;
    assign f_fire1 = _991 & _853;
    assign _1135 = f_fire1 ? _1341 : _1133;
    assign f_winner = f_fire0 ? _3145 : _1135;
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
    assign _5083 = _2249 ? _5082 : _5081;
    assign _5134 = _5083[0:0];
    assign _2248 = f_beat == _2108;
    assign f_in_fetch = _413 == _1341;
    assign _2249 = f_in_fetch & _2248;
    assign _2250 = _2249 | _1317;
    assign _5135 = _2250 & _5134;
    assign _5144 = _5135 ? _1300 : _5142;
    assign _5146 = _2447 ? _1300 : _5144;
    assign _394 = _5146;
    always @(posedge _391) begin
        if (_389)
            _464 <= _1300;
        else
            _464 <= _394;
    end
    assign _2501 = _821[33:32];
    always @* begin
        case (_2501)
        0:
            _2502 <= _464;
        1:
            _2502 <= _467;
        2:
            _2502 <= _470;
        default:
            _2502 <= _470;
        endcase
    end
    assign _2500 = _821[49:34];
    assign _2503 = _2500 < _2502;
    assign _821 = _428[63:0];
    assign _2498 = _821[31:31];
    assign _2496 = ~ _1317;
    assign _2497 = f_in_eval & _2496;
    assign _2499 = _2497 & _2498;
    assign _2504 = _2499 & _2503;
    assign _2509 = _2504 & _2508;
    assign _2517 = _2509 | f_unexp_now;
    assign f_viol_now = _2517 | f_amb_now;
    assign _5152 = f_viol_now ? _5151 : f_beat;
    assign _5155 = _1317 ? _5154 : _5152;
    assign _5148 = _413 == _1342;
    assign _5156 = _5148 ? _5155 : f_beat;
    assign _5147 = _413 == _1341;
    assign _5159 = _5147 ? _5158 : _5156;
    assign _5161 = _2447 ? _1201 : _5159;
    assign _395 = _5161;
    always @(posedge _391) begin
        if (_389)
            f_beat <= _1201;
        else
            f_beat <= _395;
    end
    assign _5164 = f_beat == _2108;
    assign _5165 = _5164 ? _383 : _418;
    assign _5162 = _413 == _1341;
    assign _5166 = _5162 ? _5165 : _418;
    assign _396 = _5166;
    always @(posedge _391) begin
        if (_389)
            _418 <= _417;
        else
            _418 <= _396;
    end
    assign _428 = { _418,
                    _421,
                    _424,
                    _427 };
    assign _429 = _428[175:64];
    assign f_valid0 = _429[111:111];
    assign _443 = f_valid0 & _442;
    assign _460 = _443 & _459;
    assign _709 = _460 & _708;
    assign _766 = _709 & _765;
    assign _810 = _766 & _809;
    assign f_in_eval = _413 == _1342;
    assign _811 = f_in_eval & _810;
    assign _820 = _811 & _819;
    assign f_fire0 = _820 & _853;
    assign _1221 = f_fire0 | f_fire1;
    assign _1222 = _1221 | f_fire2;
    assign _1317 = _1222 | f_fire3;
    assign _5185 = _1317 ? _5184 : _5182;
    assign _5170 = _413 == _2521;
    assign _5172 = _5170 ? _3145 : _413;
    assign _5168 = _413 == _1342;
    assign _5186 = _5168 ? _5185 : _5172;
    assign _5167 = _413 == _1341;
    assign _5189 = _5167 ? _5188 : _5186;
    assign _398 = host_stop;
    assign _5191 = _398 ? _3145 : _5189;
    assign _5193 = _2447 ? _1341 : _5191;
    assign _399 = _5193;
    always @(posedge _391) begin
        if (_389)
            _413 <= _3145;
        else
            _413 <= _399;
    end
    assign _1375 = _413 == _3145;
    assign _401 = host_verify;
    assign _3302 = _401 & _1375;
    assign _3304 = _3302 & _3303;
    assign _5195 = _3304 ? _2369 : f_sweeping;
    assign _5205 = f_sweeping ? _5204 : _5195;
    assign _402 = _5205;
    always @(posedge _391) begin
        if (_389)
            f_sweeping <= _1193;
        else
            f_sweeping <= _402;
    end
    assign _5218 = f_sweeping ? _5217 : _5211;
    assign _403 = _5218;
    always @(posedge _391) begin
        if (_389)
            f_image_valid <= _1193;
        else
            f_image_valid <= _403;
    end
    assign _405 = host_start;
    assign _2446 = _405 & f_image_valid;
    assign _2447 = _2446 & _2397;
    assign _5242 = _2447 ? _1350 : _5240;
    assign _406 = _5242;
    always @(posedge _391) begin
        if (_389)
            f_pout <= _1350;
        else
            f_pout <= _406;
    end
    assign _3227 = f_pout[7:7];
    assign _408 = host_pin_src;
    assign _3223 = _408[23:21];
    always @* begin
        case (_3223)
        0:
            _3234 <= _3227;
        1:
            _3234 <= f_lane0_out;
        2:
            _3234 <= _3228;
        3:
            _3234 <= _3229;
        4:
            _3234 <= _3231;
        5:
            _3234 <= f_lane1_out;
        6:
            _3234 <= _3232;
        default:
            _3234 <= _3233;
        endcase
    end
    assign _3298 = { _3234,
                     _3243,
                     _3252,
                     _3261,
                     _3270,
                     _3279,
                     _3288,
                     _3297 };
    assign _5244 = _3298 & _5243;
    assign pins_out = _5244;
    assign pins_oe = _3301;
    assign st_running = _3158;
    assign st_in_entry = f_in_fetch;
    assign st_cur_loc = _1325;
    assign st_accepting = _3157;
    assign st_taken = _3155;
    assign st_taken_edge = _3152;
    assign st_viol = _3149;
    assign st_viol_kind = _3146;
    assign st_timestamp = ts_reg;
    assign st_tx_full = _2177;
    assign st_tx_empty = _725;
    assign st_rx_data = _3141;
    assign st_rx_empty = _2932;
    assign st_vlog_data = _2930;
    assign st_vlog_empty = _2545;
    assign st_cov_rdata = _2553;
    assign st_irq = _2549;
    assign st_halted_viol = _2482;
    assign st_rx_overflow = _2475;
    assign st_vlog_overflow = _2457;
    assign st_cov_overrun = _2450;
    assign st_host_err = _2431;
    assign st_host_err_cause = _2436;
    assign st_lane_active = _2376;
    assign st_image_valid = f_image_valid;
    assign st_verify_busy = f_sweeping;
    assign st_tx_collision = _2368;
    assign st_drops = _2318;
    assign st_lane_status = _2172;
    assign st_pkt_busy = _230;
    assign st_pkt_rdata = _2062;
    assign st_pkt_cnt = _2054;
    assign st_spec_locs = _1398;
    assign ram_rec_addr = _2053;
    assign ram_rec_re = _2032;
    assign ram_rec_we = _1966;
    assign ram_rec_wdata = _1965;
    assign ram_cov_addr = _1394;
    assign ram_cov_re = _1389;
    assign ram_cov_we = _1386;
    assign ram_cov_wdata = _1373;

endmodule
