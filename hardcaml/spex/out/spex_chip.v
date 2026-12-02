module spex_chip (
    ram_cov_rdata,
    pins_in,
    ram_rec_rdata,
    mosi,
    sck,
    clear,
    clock,
    cs_n,
    miso,
    irq,
    viol,
    entry,
    dbg,
    pins_out,
    pins_oe,
    ram_rec_addr,
    ram_rec_re,
    ram_rec_we,
    ram_rec_wdata,
    ram_cov_addr,
    ram_cov_re,
    ram_cov_we,
    ram_cov_wdata
);

    input [31:0] ram_cov_rdata;
    input [7:0] pins_in;
    input [127:0] ram_rec_rdata;
    input mosi;
    input sck;
    input clear;
    input clock;
    input cs_n;
    output miso;
    output irq;
    output viol;
    output entry;
    output [3:0] dbg;
    output [7:0] pins_out;
    output [7:0] pins_oe;
    output [7:0] ram_rec_addr;
    output ram_rec_re;
    output ram_rec_we;
    output [127:0] ram_rec_wdata;
    output [7:0] ram_cov_addr;
    output ram_cov_re;
    output ram_cov_we;
    output [31:0] ram_cov_wdata;

    wire [11:0] _1357;
    wire _1354;
    wire _1355;
    wire [11:0] _1356;
    wire _1358;
    wire [11:0] _1359;
    wire [11:0] _1360;
    wire [11:0] _1346;
    wire [11:0] _1144;
    wire [11:0] _1141;
    wire [12:0] _1138;
    wire [9:0] _1135;
    wire [12:0] _1136;
    wire [12:0] _1137;
    wire [2:0] _1131;
    reg [2:0] _1111;
    wire [2:0] _1;
    reg [2:0] _1132;
    wire [12:0] _1133;
    wire [12:0] _1118;
    wire [12:0] _1117;
    wire [15:0] _1112;
    wire _1116;
    wire [12:0] _1119;
    wire [12:0] _2;
    reg [12:0] _1128;
    wire _1134;
    wire [12:0] _1139;
    wire [12:0] _1125;
    wire _1140;
    wire [11:0] _1143;
    wire _1123;
    wire [15:0] _1120;
    wire _1121;
    wire _3;
    reg _1124;
    wire [11:0] _1145;
    wire [11:0] _4;
    reg [11:0] _1347;
    wire [11:0] _1148;
    reg [1:0] _1114;
    reg [15:0] _1115;
    wire [15:0] _1146;
    wire _1147;
    wire [11:0] _1150;
    wire [11:0] _5;
    reg [11:0] _1344;
    wire _1348;
    wire _1349;
    wire [11:0] _1350;
    wire [11:0] _1341;
    wire _1351;
    wire [11:0] _1352;
    wire [7:0] _1339;
    wire _1340;
    wire [11:0] _1353;
    wire [7:0] _1337;
    wire [7:0] _1336;
    wire [1:0] _1331;
    wire [1:0] _1330;
    wire _1264;
    wire _1256;
    wire _1265;
    wire _6;
    reg _1329;
    wire [1:0] _1332;
    wire [6:0] _1326;
    wire [8:0] _1333;
    wire [7:0] _1324;
    wire [8:0] _1325;
    wire [8:0] _1334;
    wire _1335;
    wire [7:0] _1338;
    wire [31:0] _1361;
    wire [31:0] _1306;
    wire [23:0] _1318;
    wire [31:0] _1319;
    wire [31:0] _1320;
    wire [31:0] _7;
    reg [31:0] _1307;
    wire [31:0] _1362;
    wire _1378;
    wire _1376;
    wire _1371;
    wire _1369;
    wire _1368;
    wire _1370;
    wire _1372;
    wire f_host_cov_we;
    wire _1380;
    wire _1379;
    wire _1381;
    wire [7:0] _11;
    reg [7:0] _1399;
    wire [7:0] _1391;
    wire [7:0] _1392;
    wire [7:0] _1393;
    wire [7:0] _12;
    reg [7:0] _1384;
    wire [7:0] _1394;
    wire [7:0] _1395;
    wire [7:0] _1396;
    wire [7:0] _1400;
    wire [127:0] _1405;
    wire [119:0] _1407;
    wire [127:0] _1408;
    wire [127:0] _1409;
    wire [127:0] _14;
    reg [127:0] _1406;
    wire [7:0] _2102;
    wire [3:0] _2100;
    wire [3:0] _2099;
    wire _2101;
    wire [7:0] _2103;
    wire [7:0] _2097;
    wire [3:0] _2095;
    wire [3:0] _2094;
    wire _2096;
    wire [7:0] _2098;
    wire [7:0] _2092;
    wire [3:0] _2090;
    wire [3:0] _2089;
    wire _2091;
    wire [7:0] _2093;
    wire [7:0] _2087;
    wire [3:0] _2085;
    wire [3:0] _2084;
    wire _2086;
    wire [7:0] _2088;
    wire [7:0] _2082;
    wire [3:0] _2080;
    wire [3:0] _2079;
    wire _2081;
    wire [7:0] _2083;
    wire [7:0] _2077;
    wire [3:0] _2075;
    wire [3:0] _2074;
    wire _2076;
    wire [7:0] _2078;
    wire [7:0] _2072;
    wire [3:0] _2070;
    wire [3:0] _2069;
    wire _2071;
    wire [7:0] _2073;
    wire [7:0] _2067;
    wire [3:0] _2065;
    wire [3:0] _2064;
    wire _2066;
    wire [7:0] _2068;
    wire [7:0] _2062;
    wire [3:0] _2060;
    wire [3:0] _2059;
    wire _2061;
    wire [7:0] _2063;
    wire [7:0] _2057;
    wire [3:0] _2055;
    wire [3:0] _2054;
    wire _2056;
    wire [7:0] _2058;
    wire [7:0] _2052;
    wire [3:0] _2050;
    wire [3:0] _2049;
    wire _2051;
    wire [7:0] _2053;
    wire [7:0] _2047;
    wire [3:0] _2045;
    wire [3:0] _2044;
    wire _2046;
    wire [7:0] _2048;
    wire [7:0] _2042;
    wire [3:0] _2040;
    wire [3:0] _2039;
    wire _2041;
    wire [7:0] _2043;
    wire [7:0] _2037;
    wire [3:0] _2035;
    wire [3:0] _2034;
    wire _2036;
    wire [7:0] _2038;
    wire [7:0] _2032;
    wire [3:0] _2030;
    wire [3:0] _2029;
    wire _2031;
    wire [7:0] _2033;
    wire [7:0] _1416;
    wire [7:0] _15;
    reg [7:0] _1415;
    wire [7:0] _1443;
    wire [7:0] _16;
    reg [7:0] _1442;
    wire [7:0] _1737;
    wire [7:0] _17;
    reg [7:0] f_pkt_wd1;
    wire [7:0] _2012;
    wire [7:0] _18;
    reg [7:0] f_pkt_wd0;
    reg [7:0] _2027;
    wire [7:0] _2026;
    wire [3:0] _2024;
    wire [3:0] _2023;
    wire _2025;
    wire [7:0] _2028;
    wire [127:0] _2104;
    wire [127:0] _2105;
    wire _2106;
    wire _2160;
    wire _2171;
    wire _2107;
    wire _2172;
    wire [1:0] _2200;
    wire [7:0] _2201;
    wire [7:0] _2198;
    wire [7:0] _2179;
    wire [7:0] _2180;
    wire [7:0] _2181;
    wire [7:0] _22;
    reg [7:0] _2175;
    reg [11:0] _2022;
    wire [11:0] _2189;
    wire [11:0] _2182;
    wire [11:0] _2183;
    wire [11:0] _23;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _2190;
    wire [11:0] _2186;
    wire [11:0] _2184;
    wire [11:0] _2185;
    wire [11:0] _24;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _2187;
    wire [11:0] _2188;
    wire [11:0] _2191;
    wire [11:0] _2192;
    wire [7:0] _2193;
    wire [7:0] _2194;
    wire [7:0] _2199;
    wire [7:0] _2202;
    wire [7:0] _2386;
    wire [7:0] _2387;
    wire [7:0] _2250;
    wire [7:0] _2248;
    wire [7:0] _2247;
    wire [7:0] _2246;
    wire [7:0] _2245;
    reg [7:0] _2249;
    wire [7:0] _2251;
    wire [7:0] _2252;
    wire [7:0] _2243;
    wire [7:0] _2244;
    wire [7:0] _2253;
    wire [7:0] _2287;
    wire [7:0] _2288;
    wire [7:0] _2290;
    wire [7:0] _2292;
    wire [7:0] _26;
    reg [7:0] f_poe;
    wire [7:0] _2388;
    wire [7:0] _2413;
    wire _2383;
    wire _2382;
    wire _2380;
    wire _2381;
    wire _2379;
    wire _2378;
    wire _2377;
    wire [2:0] _2376;
    reg _2384;
    wire _2374;
    wire _2373;
    wire _2371;
    wire _2372;
    wire _2370;
    wire _2369;
    wire _2368;
    wire [2:0] _2367;
    reg _2375;
    wire _2365;
    wire _2364;
    wire _2362;
    wire _2363;
    wire _2361;
    wire _2360;
    wire _2359;
    wire [2:0] _2358;
    reg _2366;
    wire _2356;
    wire _2355;
    wire _2353;
    wire _2354;
    wire _2352;
    wire _2351;
    wire _2350;
    wire [2:0] _2349;
    reg _2357;
    wire _2347;
    wire _2346;
    wire _2344;
    wire _2345;
    wire _2343;
    wire _2342;
    wire _2341;
    wire [2:0] _2340;
    reg _2348;
    wire _2338;
    wire _2337;
    wire _2335;
    wire _2336;
    wire _2334;
    wire _2333;
    wire _2332;
    wire [2:0] _2331;
    reg _2339;
    wire _2329;
    wire _2328;
    wire _2326;
    wire _2327;
    wire _2325;
    wire _2324;
    wire _2323;
    wire [2:0] _2322;
    reg _2330;
    wire _2320;
    wire _2319;
    wire _2315;
    wire _2316;
    wire _2314;
    wire _2313;
    wire [2:0] _2405;
    wire _2402;
    wire [1:0] _2403;
    wire [3:0] _2404;
    wire [6:0] _2406;
    wire [7:0] _2407;
    wire [7:0] _2408;
    wire _2284;
    wire _2283;
    wire _2282;
    wire _2280;
    wire _2281;
    wire _2278;
    wire _2279;
    wire _2275;
    wire _2276;
    wire _2277;
    wire _2272;
    wire _2273;
    wire _2274;
    wire _2269;
    wire _2268;
    wire _2270;
    wire _2267;
    wire _2271;
    wire [7:0] _2285;
    wire _2254;
    wire _2260;
    wire [7:0] _2286;
    wire [7:0] _2400;
    wire [7:0] _2396;
    wire [7:0] _2394;
    wire [7:0] _2393;
    wire [7:0] _2392;
    wire [7:0] _2391;
    reg [7:0] _2395;
    wire [7:0] _2397;
    wire [7:0] _2398;
    wire [7:0] _2241;
    wire [7:0] _2239;
    wire [7:0] _2238;
    wire [7:0] _2237;
    wire [7:0] _2236;
    reg [7:0] _2240;
    wire [7:0] _2242;
    wire [7:0] _2389;
    wire [7:0] _2390;
    wire [7:0] _2399;
    wire [7:0] _2401;
    wire [7:0] _2409;
    wire [1:0] _2229;
    wire _2230;
    wire _2231;
    wire _2232;
    wire [7:0] _2410;
    wire [7:0] _2412;
    wire [7:0] _28;
    reg [7:0] f_pout;
    wire _2310;
    wire [23:0] _2305;
    wire [2:0] _2306;
    reg _2321;
    wire [7:0] _2385;
    wire [7:0] _2414;
    reg [1:0] _2458;
    wire [3:0] _2465;
    reg _2424;
    wire [3:0] _2431;
    reg [1:0] _2420;
    wire [1:0] _2417;
    wire [3:0] _2421;
    wire [3:0] _2416;
    wire [1:0] _2415;
    reg [3:0] _2466;
    reg _2471;
    wire _6695;
    wire _6694;
    wire [7:0] _6696;
    wire [7:0] _2527;
    wire [7:0] _2526;
    wire [7:0] _2525;
    wire [7:0] _2524;
    wire [7:0] _2523;
    wire [7:0] _2522;
    wire [7:0] _2521;
    wire [7:0] _2520;
    wire [7:0] _2519;
    wire [7:0] _2518;
    wire [7:0] _2517;
    wire [7:0] _2516;
    wire [7:0] _2515;
    wire [7:0] _2514;
    wire [7:0] _2513;
    wire [7:0] _2512;
    wire [11:0] _2501;
    wire [11:0] _34;
    reg [11:0] _2021;
    wire [3:0] _2502;
    wire [3:0] _35;
    reg [3:0] _2511;
    reg [7:0] _2528;
    wire [7:0] _2529;
    wire [7:0] _36;
    reg [7:0] _2508;
    wire [7:0] _37;
    wire [7:0] _6689;
    wire [4:0] _2739;
    wire _2740;
    wire _2741;
    reg [7:0] _2742;
    wire [4:0] _2733;
    wire _2734;
    wire _2735;
    reg [7:0] _2736;
    wire [4:0] _2727;
    wire _2728;
    wire _2729;
    reg [7:0] _2730;
    wire [4:0] _2721;
    wire _2722;
    wire _2723;
    reg [7:0] _2724;
    wire [4:0] _2715;
    wire _2716;
    wire _2717;
    reg [7:0] _2718;
    wire [4:0] _2709;
    wire _2710;
    wire _2711;
    reg [7:0] _2712;
    wire [4:0] _2703;
    wire _2704;
    wire _2705;
    reg [7:0] _2706;
    wire [4:0] _2697;
    wire _2698;
    wire _2699;
    reg [7:0] _2700;
    wire [4:0] _2691;
    wire _2692;
    wire _2693;
    reg [7:0] _2694;
    wire [4:0] _2685;
    wire _2686;
    wire _2687;
    reg [7:0] _2688;
    wire [4:0] _2679;
    wire _2680;
    wire _2681;
    reg [7:0] _2682;
    wire [4:0] _2673;
    wire _2674;
    wire _2675;
    reg [7:0] _2676;
    wire [4:0] _2667;
    wire _2668;
    wire _2669;
    reg [7:0] _2670;
    wire [4:0] _2661;
    wire _2662;
    wire _2663;
    reg [7:0] _2664;
    wire [4:0] _2655;
    wire _2656;
    wire _2657;
    reg [7:0] _2658;
    wire [4:0] _2649;
    wire _2650;
    wire _2651;
    reg [7:0] _2652;
    wire [4:0] _2643;
    wire _2644;
    wire _2645;
    reg [7:0] _2646;
    wire [4:0] _2637;
    wire _2638;
    wire _2639;
    reg [7:0] _2640;
    wire [4:0] _2631;
    wire _2632;
    wire _2633;
    reg [7:0] _2634;
    wire [4:0] _2625;
    wire _2626;
    wire _2627;
    reg [7:0] _2628;
    wire [4:0] _2619;
    wire _2620;
    wire _2621;
    reg [7:0] _2622;
    wire [4:0] _2613;
    wire _2614;
    wire _2615;
    reg [7:0] _2616;
    wire [4:0] _2607;
    wire _2608;
    wire _2609;
    reg [7:0] _2610;
    wire [4:0] _2601;
    wire _2602;
    wire _2603;
    reg [7:0] _2604;
    wire [4:0] _2595;
    wire _2596;
    wire _2597;
    reg [7:0] _2598;
    wire [4:0] _2589;
    wire _2590;
    wire _2591;
    reg [7:0] _2592;
    wire [4:0] _2583;
    wire _2584;
    wire _2585;
    reg [7:0] _2586;
    wire [4:0] _2577;
    wire _2578;
    wire _2579;
    reg [7:0] _2580;
    wire [4:0] _2571;
    wire _2572;
    wire _2573;
    reg [7:0] _2574;
    wire [4:0] _2565;
    wire _2566;
    wire _2567;
    reg [7:0] _2568;
    wire [4:0] _2559;
    wire _2560;
    wire _2561;
    reg [7:0] _2562;
    wire [4:0] _2553;
    wire [4:0] _2536;
    wire [4:0] _2537;
    wire [4:0] _38;
    reg [4:0] _2534;
    wire _2554;
    wire _2555;
    reg [7:0] _2556;
    wire [4:0] _2549;
    wire [4:0] _2550;
    wire [4:0] _39;
    reg [4:0] _2547;
    reg [7:0] _2743;
    wire [7:0] _40;
    wire [7:0] _6686;
    wire [7:0] _6680;
    wire [7:0] _6679;
    wire [7:0] _6678;
    wire [7:0] _6677;
    wire [7:0] _6676;
    wire [2:0] _3105;
    wire _3106;
    wire _3107;
    wire [47:0] _3104;
    reg [47:0] _3108;
    wire [2:0] _3099;
    wire _3100;
    wire _3101;
    reg [47:0] _3102;
    wire [2:0] _3093;
    wire _3094;
    wire _3095;
    reg [47:0] _3096;
    wire [2:0] _3087;
    wire _3088;
    wire _3089;
    reg [47:0] _3090;
    wire [2:0] _3081;
    wire _3082;
    wire _3083;
    reg [47:0] _3084;
    wire [2:0] _3075;
    wire _3076;
    wire _3077;
    reg [47:0] _3078;
    wire [2:0] _3069;
    wire _3070;
    wire _3071;
    reg [47:0] _3072;
    wire [2:0] _2752;
    wire [2:0] _2753;
    wire [2:0] _41;
    reg [2:0] _2750;
    wire _3064;
    wire _3065;
    wire [1:0] _2453;
    wire [1:0] _2455;
    wire [2:0] _3044;
    wire [28:0] _2761;
    wire [28:0] _2760;
    wire [28:0] _2763;
    wire [28:0] _2764;
    wire [2:0] _2757;
    wire _2759;
    wire [28:0] _2765;
    wire [28:0] _42;
    reg [28:0] ts_hi_m1;
    wire [28:0] _3042;
    wire [2:0] _2783;
    wire _2779;
    wire _2780;
    wire _2777;
    wire _2781;
    wire [2:0] _2784;
    wire _2774;
    wire _2775;
    wire _2772;
    wire _2771;
    wire _2773;
    wire _2776;
    wire [2:0] _2786;
    wire _2767;
    wire [2:0] _2787;
    wire [2:0] _43;
    reg [2:0] _2770;
    wire _3033;
    wire [2:0] _3035;
    wire [2:0] _2804;
    wire _2800;
    wire _2801;
    wire _2798;
    wire _2802;
    wire [2:0] _2805;
    wire _2795;
    wire _2796;
    wire _2793;
    wire _2792;
    wire _2794;
    wire _2797;
    wire [2:0] _2807;
    wire _2788;
    wire [2:0] _2808;
    wire [2:0] _44;
    reg [2:0] _2791;
    wire _3030;
    wire [2:0] _3032;
    wire [2:0] _3036;
    wire [2:0] _2825;
    wire _2821;
    wire _2822;
    wire _2819;
    wire _2823;
    wire [2:0] _2826;
    wire _2816;
    wire _2817;
    wire _2814;
    wire _2813;
    wire _2815;
    wire _2818;
    wire [2:0] _2828;
    wire _2809;
    wire [2:0] _2829;
    wire [2:0] _45;
    reg [2:0] _2812;
    wire _3026;
    wire [2:0] _3028;
    wire [2:0] _2846;
    wire _2842;
    wire _2843;
    wire _2840;
    wire _2844;
    wire [2:0] _2847;
    wire _2837;
    wire _2838;
    wire _2835;
    wire _2834;
    wire _2836;
    wire _2839;
    wire [2:0] _2849;
    wire _2830;
    wire [2:0] _2850;
    wire [2:0] _46;
    reg [2:0] _2833;
    wire _3023;
    wire [2:0] _3025;
    wire [2:0] _3029;
    wire [2:0] _3037;
    wire [2:0] _2867;
    wire _2863;
    wire _2864;
    wire _2861;
    wire _2865;
    wire [2:0] _2868;
    wire _2858;
    wire _2859;
    wire _2856;
    wire _2855;
    wire _2857;
    wire _2860;
    wire [2:0] _2870;
    wire _2851;
    wire [2:0] _2871;
    wire [2:0] _47;
    reg [2:0] _2854;
    wire _3018;
    wire [2:0] _3020;
    wire [2:0] _2888;
    wire _2884;
    wire _2885;
    wire _2882;
    wire _2886;
    wire [2:0] _2889;
    wire _2879;
    wire _2880;
    wire _2877;
    wire _2876;
    wire _2878;
    wire _2881;
    wire [2:0] _2891;
    wire _2872;
    wire [2:0] _2892;
    wire [2:0] _48;
    reg [2:0] _2875;
    wire _3015;
    wire [2:0] _3017;
    wire [2:0] _3021;
    wire [2:0] _2909;
    wire _2905;
    wire _2906;
    wire _2903;
    wire _2907;
    wire [2:0] _2910;
    wire _2900;
    wire _2901;
    wire _2898;
    wire _2897;
    wire _2899;
    wire _2902;
    wire [2:0] _2912;
    wire _2893;
    wire [2:0] _2913;
    wire [2:0] _49;
    reg [2:0] _2896;
    wire _3011;
    wire [2:0] _3013;
    wire [2:0] _2930;
    wire _2926;
    wire _2927;
    wire _2924;
    wire _2928;
    wire [2:0] _2931;
    wire _2921;
    wire _2922;
    wire _2919;
    wire _2918;
    wire _2920;
    wire _2923;
    wire [2:0] _2933;
    wire _2914;
    wire [2:0] _2934;
    wire [2:0] _50;
    reg [2:0] _2917;
    wire _3008;
    wire [2:0] _3010;
    wire [2:0] _3014;
    wire [2:0] _3022;
    wire [2:0] _3038;
    wire _3003;
    wire _3002;
    wire _3004;
    wire _3000;
    wire _2999;
    wire _3001;
    wire _3005;
    wire _2996;
    wire _2995;
    wire _2997;
    wire _2993;
    wire _2992;
    wire _2994;
    wire _2998;
    wire _3006;
    wire [2:0] _3039;
    wire _2981;
    wire _2980;
    wire _2982;
    wire [2:0] _2984;
    wire _2976;
    wire _2975;
    wire _2977;
    wire [2:0] _2979;
    wire _2985;
    wire [2:0] _2986;
    wire _2969;
    wire _2968;
    wire _2970;
    wire [2:0] _2972;
    wire _2964;
    wire _2963;
    wire _2965;
    wire [2:0] _2967;
    wire _2973;
    wire [2:0] _2974;
    wire _2987;
    wire [2:0] _2988;
    wire _2955;
    wire _2954;
    wire _2956;
    wire [2:0] _2958;
    wire _2950;
    wire _2949;
    wire _2951;
    wire [2:0] _2953;
    wire _2959;
    wire [2:0] _2960;
    wire _2943;
    wire _2942;
    wire _2944;
    wire [2:0] _2946;
    wire _2938;
    wire _2937;
    wire _2939;
    wire [2:0] _2941;
    wire _2947;
    wire [2:0] _2948;
    wire _2961;
    wire [2:0] _2962;
    wire _2989;
    wire [2:0] _2990;
    wire [2:0] _2991;
    wire [2:0] _3040;
    wire [2:0] _2935;
    wire _3041;
    wire [28:0] _3043;
    wire [31:0] _3045;
    wire [47:0] _3046;
    reg [47:0] _3049;
    wire [47:0] _51;
    reg [47:0] _3066;
    wire [2:0] _3059;
    wire [2:0] _3060;
    wire [2:0] _52;
    reg [2:0] _3057;
    reg [47:0] _3109;
    wire [47:0] _53;
    wire [7:0] _6675;
    wire [2:0] _6674;
    reg [7:0] _6681;
    wire [7:0] _6683;
    wire [7:0] _6672;
    wire [7:0] _6671;
    wire [7:0] _6670;
    wire [31:0] _55;
    wire _3110;
    wire _3111;
    wire [31:0] _3113;
    wire [31:0] _56;
    wire [7:0] _6669;
    wire [1:0] _6668;
    reg [7:0] _6673;
    wire [3:0] _6662;
    wire [7:0] _6663;
    wire [7:0] _6660;
    wire [3:0] _6658;
    wire [7:0] _6659;
    wire [23:0] _3114;
    wire [23:0] _57;
    wire [7:0] _6656;
    wire [7:0] _6655;
    wire [7:0] _6654;
    wire [7:0] _6653;
    wire [7:0] _6652;
    wire [7:0] _3149;
    wire [7:0] _3150;
    wire _3146;
    wire _3147;
    wire _3138;
    wire _3135;
    wire _3136;
    wire _3132;
    wire _3129;
    wire _3130;
    wire _3131;
    wire _3133;
    wire _3137;
    wire _3139;
    wire _3125;
    wire _3140;
    wire _3141;
    wire _3148;
    wire [7:0] _3151;
    wire [7:0] _3153;
    wire [7:0] _58;
    reg [7:0] _3144;
    wire [7:0] _3192;
    wire _3188;
    wire _3189;
    wire _3180;
    wire _3177;
    wire _3178;
    wire _3174;
    wire _3171;
    wire _3172;
    wire _3173;
    wire _3175;
    wire _3179;
    wire _3181;
    wire _3124;
    wire _3166;
    wire _3167;
    wire _3182;
    wire _3183;
    wire _3190;
    wire [7:0] _3193;
    wire [7:0] _3195;
    wire [7:0] _59;
    reg [7:0] _3186;
    wire [7:0] _3231;
    wire _3227;
    wire _3228;
    wire _3221;
    wire _3222;
    wire _3229;
    wire [7:0] _3232;
    wire [7:0] _3234;
    wire [7:0] _60;
    reg [7:0] _3225;
    wire [7:0] _3244;
    wire _3240;
    wire _3241;
    wire _3242;
    wire [7:0] _3245;
    wire [7:0] _3247;
    wire [7:0] _61;
    reg [7:0] _3238;
    wire [7:0] _3276;
    wire _3272;
    wire _3273;
    wire _3274;
    wire [7:0] _3277;
    wire _3261;
    wire _3260;
    wire _3262;
    wire _3263;
    wire _62;
    reg _3117;
    wire [7:0] _3279;
    wire [7:0] _63;
    reg [7:0] _3270;
    wire [39:0] _3280;
    wire [39:0] _64;
    wire [7:0] _6651;
    wire [3:0] _6650;
    reg [7:0] _6665;
    wire [6:0] _65;
    wire [7:0] _6646;
    wire [7:0] _6645;
    wire [4:0] _6642;
    wire _6640;
    wire [7:0] _6643;
    wire [7:0] _6639;
    wire [7:0] _6638;
    wire [7:0] _6637;
    wire [7:0] _6636;
    wire _3334;
    wire _3296;
    wire _3330;
    wire _3335;
    wire _3337;
    wire _66;
    reg _3333;
    wire _67;
    wire _68;
    wire _69;
    wire [7:0] _6635;
    wire [3:0] _3346;
    wire _3348;
    wire [7:0] _3349;
    wire [7:0] _3350;
    wire [7:0] _70;
    reg [7:0] _2298;
    wire [3:0] _3351;
    wire _3353;
    wire [7:0] _3354;
    wire [7:0] _3355;
    wire [7:0] _71;
    reg [7:0] _2301;
    wire [3:0] _3356;
    wire _3358;
    wire [7:0] _3359;
    wire [7:0] _3360;
    wire [7:0] _72;
    reg [7:0] _2304;
    wire [3:0] _6633;
    reg [7:0] _6648;
    wire [7:0] _6629;
    wire [2:0] _3394;
    wire [2:0] _3382;
    wire [2:0] _3383;
    wire [2:0] _3395;
    wire [2:0] _3397;
    wire [2:0] _3399;
    wire [2:0] _73;
    reg [2:0] _3379;
    wire [7:0] _3440;
    wire [2:0] _3433;
    wire [2:0] _3421;
    wire [2:0] _3422;
    wire [2:0] _3434;
    wire [2:0] _3436;
    wire [2:0] _3438;
    wire [2:0] _74;
    reg [2:0] _3418;
    wire [7:0] _3439;
    wire [15:0] _3441;
    wire [15:0] _75;
    wire [7:0] _6628;
    wire [7:0] _6627;
    wire [7:0] _6626;
    wire [23:0] _3446;
    wire [23:0] _3458;
    wire [3:0] _3454;
    wire _3456;
    wire _3452;
    wire _3450;
    wire _3453;
    wire _3457;
    wire [23:0] _3459;
    wire [23:0] _3460;
    wire [23:0] _3461;
    wire [23:0] _76;
    reg [23:0] _3447;
    wire [7:0] _6625;
    wire [31:0] _3462;
    wire [31:0] _3463;
    wire [31:0] _77;
    reg [31:0] ts_reg;
    wire [31:0] _78;
    wire [7:0] _6624;
    wire [5:0] _79;
    wire [7:0] _6623;
    wire [2:0] _3536;
    wire [2:0] _3538;
    wire [2:0] _80;
    reg [2:0] _3535;
    wire [2:0] _81;
    wire _3531;
    wire [2:0] _3521;
    wire [2:0] _3518;
    wire [2:0] _3522;
    wire [2:0] _3514;
    wire [2:0] _3515;
    wire [2:0] _3523;
    wire _3506;
    wire _3499;
    wire _3500;
    wire _3501;
    wire _3502;
    wire _3507;
    wire _3508;
    wire _3494;
    wire _3495;
    wire _3496;
    wire _3491;
    wire _3492;
    wire _3546;
    wire _3548;
    wire [1:0] _3550;
    wire _3543;
    wire _3545;
    wire [1:0] _3552;
    wire [1:0] _3553;
    wire [1:0] _82;
    reg [1:0] _3488;
    wire _3489;
    wire _3490;
    wire _3493;
    wire _3497;
    wire _83;
    reg _1323;
    wire _3482;
    wire _3481;
    wire _3483;
    wire _3479;
    wire _3476;
    wire _3471;
    wire _3472;
    wire _3473;
    wire _3474;
    wire _3477;
    wire [1:0] _1389;
    wire [1:0] _1388;
    wire _1390;
    wire _3556;
    wire _1303;
    wire _1304;
    wire _3557;
    wire _84;
    reg _1365;
    wire _3478;
    wire _3480;
    wire _3484;
    wire _3468;
    wire _3467;
    wire _3469;
    wire _3485;
    wire _3498;
    wire _3509;
    wire [2:0] _3524;
    wire _3526;
    wire _3527;
    wire _3532;
    wire _3564;
    wire _3560;
    wire _3559;
    wire _3561;
    wire _3562;
    wire _85;
    reg _3283;
    wire _3566;
    wire _86;
    reg _3530;
    wire _87;
    wire _88;
    wire [7:0] _89;
    reg [7:0] _1263;
    wire [7:0] _1260;
    wire _3265;
    wire _3266;
    wire _3567;
    wire _3568;
    wire _90;
    reg _1255;
    wire _1251;
    wire _1252;
    wire _3264;
    wire _3267;
    wire _3570;
    wire _3572;
    wire _91;
    reg _2464;
    wire _92;
    wire _3235;
    wire _3577;
    wire _3579;
    wire _93;
    reg _3575;
    wire _94;
    wire _3580;
    wire f_pkt_drop1;
    wire _95;
    wire _3582;
    wire f_pkt_drop0;
    wire _96;
    wire _3589;
    wire _3587;
    wire _3219;
    wire _3212;
    wire _3220;
    wire _3164;
    wire _3160;
    wire _3165;
    wire _3584;
    wire _97;
    wire _3585;
    wire _3586;
    wire _3588;
    wire _3590;
    wire _3592;
    wire _3594;
    wire _98;
    reg _2461;
    wire _99;
    wire [7:0] _6621;
    wire _3596;
    wire [7:0] _3597;
    wire [7:0] _3598;
    wire [7:0] _100;
    reg [7:0] _2295;
    wire [7:0] _6620;
    wire [7:0] _6618;
    wire [7:0] _6616;
    wire _101;
    wire _102;
    wire _103;
    wire _6613;
    wire _104;
    wire _6612;
    wire _2425;
    wire _2426;
    wire _105;
    wire _3607;
    wire _3608;
    wire _3610;
    wire _3601;
    wire _3600;
    wire _3602;
    wire _3603;
    wire _106;
    reg _3606;
    wire _3612;
    wire _3614;
    wire _107;
    reg _2499;
    wire [3:0] _3634;
    wire [3:0] _3632;
    wire [3:0] _3635;
    wire _3053;
    wire [2:0] _3620;
    wire _3622;
    wire _3618;
    wire _3619;
    wire _3623;
    wire _3626;
    wire _108;
    reg _3052;
    wire _3054;
    wire _2745;
    wire _2746;
    reg _3629;
    wire _109;
    wire _2747;
    wire _3630;
    wire [3:0] _3636;
    reg [3:0] _3639;
    wire [3:0] _110;
    wire _2493;
    wire _2494;
    wire [4:0] _3643;
    wire [3:0] _3640;
    wire _3642;
    wire [4:0] _3644;
    wire [4:0] _3645;
    wire [4:0] _111;
    reg [4:0] _2486;
    wire [5:0] _2487;
    wire _2488;
    wire _2489;
    wire _2483;
    wire _2490;
    wire [5:0] _2473;
    wire [4:0] _3650;
    wire _3649;
    wire [5:0] _3651;
    wire [3:0] _3646;
    wire _3648;
    wire [5:0] _3652;
    wire [5:0] _3653;
    wire [5:0] _112;
    reg [5:0] _2474;
    wire [4:0] _2475;
    wire _2477;
    wire [4:0] _2479;
    wire [5:0] _2480;
    wire _2481;
    wire _2482;
    wire _2491;
    wire _2495;
    wire _2496;
    wire _2500;
    wire _113;
    wire _3659;
    wire _3661;
    wire _3657;
    wire _3663;
    wire _3664;
    wire _3665;
    wire _3655;
    wire _3666;
    wire _3668;
    wire _114;
    reg _2430;
    wire _115;
    wire [1:0] _6545;
    wire [1:0] _6541;
    wire _6532;
    wire [1:0] _6534;
    wire _6531;
    wire [1:0] _6536;
    wire _6530;
    wire [1:0] _6538;
    wire [1:0] _6539;
    wire [7:0] _1242;
    wire _1244;
    wire _1235;
    wire [15:0] _1230;
    wire _1231;
    wire _1232;
    wire _1229;
    wire _1233;
    wire _1236;
    wire [3:0] _1226;
    wire _1228;
    wire _1237;
    wire _1224;
    wire _1220;
    wire _1221;
    wire _1218;
    wire _1222;
    wire _1225;
    wire _1216;
    reg [2:0] _1110;
    wire [15:0] _1211;
    wire _1212;
    wire _1209;
    wire _1213;
    wire _1207;
    wire _1214;
    wire _1217;
    wire [1:0] _1206;
    reg _1238;
    wire _1205;
    wire _1239;
    wire _1202;
    wire [3:0] _1200;
    reg _1201;
    wire _1203;
    wire [15:0] _1195;
    wire _1197;
    wire [16:0] _1190;
    wire [15:0] _1186;
    wire [16:0] _1187;
    wire [16:0] _1188;
    reg [16:0] _1191;
    wire _1192;
    wire _1193;
    wire [15:0] _1182;
    wire _1184;
    wire _1099;
    wire [2:0] _1101;
    wire _1096;
    wire [2:0] _1098;
    wire _1102;
    wire [2:0] _1103;
    wire _1091;
    wire [2:0] _1093;
    wire _1088;
    wire [2:0] _1090;
    wire _1094;
    wire [2:0] _1095;
    wire _1104;
    wire [2:0] _1105;
    wire _1081;
    wire [2:0] _1083;
    wire _1078;
    wire [2:0] _1080;
    wire _1084;
    wire [2:0] _1085;
    wire _1073;
    wire [2:0] _1075;
    wire [7:0] _1069;
    wire _1070;
    wire [2:0] _1072;
    wire _1076;
    wire [2:0] _1077;
    wire _1086;
    wire [2:0] _1087;
    wire _1106;
    wire [2:0] _1107;
    wire [13:0] _1174;
    wire [16:0] _1175;
    wire [111:0] _1068;
    wire [15:0] _1172;
    wire [16:0] _1173;
    wire [16:0] _1176;
    reg [16:0] _1179;
    wire [16:0] _1171;
    wire _1180;
    wire _1181;
    wire _1185;
    wire _1194;
    wire [1:0] _1113;
    reg [15:0] _1168;
    wire _1170;
    wire _1198;
    wire [7:0] _1162;
    wire _1164;
    wire _1165;
    wire _1161;
    wire _1166;
    wire [7:0] _1155;
    wire [7:0] _1153;
    wire [7:0] _1154;
    wire [7:0] _1156;
    wire _1158;
    wire _1159;
    wire _1167;
    wire _1199;
    wire _1204;
    wire _1240;
    wire _1241;
    wire _1245;
    wire f_fire3;
    wire [7:0] _747;
    wire _749;
    wire _735;
    wire _731;
    wire _732;
    wire _729;
    wire _733;
    wire _736;
    wire [3:0] _726;
    wire _728;
    wire _737;
    wire _724;
    wire _720;
    wire _721;
    wire _718;
    wire _722;
    wire _725;
    wire _716;
    reg [2:0] _710;
    wire [15:0] _711;
    wire _712;
    wire _706;
    wire _713;
    wire _704;
    wire _714;
    wire _717;
    wire [1:0] _703;
    reg _738;
    wire _702;
    wire _739;
    wire _694;
    wire [3:0] _637;
    reg _693;
    wire _695;
    wire [15:0] _632;
    wire _634;
    wire [15:0] _623;
    wire [16:0] _624;
    wire [16:0] _625;
    reg [16:0] _628;
    wire _629;
    wire _630;
    wire [15:0] _619;
    wire _621;
    wire _585;
    wire [2:0] _605;
    wire _564;
    wire [2:0] _584;
    wire _606;
    wire [2:0] _607;
    wire _541;
    wire [2:0] _561;
    wire _520;
    wire [2:0] _540;
    wire _562;
    wire [2:0] _563;
    wire _608;
    wire [2:0] _609;
    wire _495;
    wire [2:0] _515;
    wire _474;
    wire [2:0] _494;
    wire _516;
    wire [2:0] _517;
    wire _451;
    wire [2:0] _471;
    wire [7:0] _429;
    wire _430;
    wire [2:0] _450;
    wire _472;
    wire [2:0] _473;
    wire _518;
    wire [2:0] _519;
    wire _610;
    wire [2:0] _611;
    wire [16:0] _612;
    wire [111:0] _425;
    wire [15:0] _426;
    wire [16:0] _427;
    wire [16:0] _613;
    reg [16:0] _616;
    wire [16:0] _402;
    wire _617;
    wire _618;
    wire _622;
    wire _631;
    wire [1:0] _388;
    reg [15:0] _398;
    wire _400;
    wire _635;
    wire [7:0] _382;
    wire _384;
    wire _385;
    wire _373;
    wire _386;
    wire [7:0] _366;
    wire [7:0] _364;
    wire [7:0] _365;
    wire [7:0] _367;
    wire _369;
    wire [2:0] _6270;
    wire [5:0] _3685;
    wire [5:0] _3672;
    wire [5:0] _116;
    reg [5:0] _3671;
    wire _3675;
    wire [5:0] _3676;
    wire [5:0] _3677;
    wire [5:0] _3686;
    wire _3673;
    wire [5:0] _3687;
    wire [5:0] _3688;
    wire [5:0] _117;
    reg [5:0] _1259;
    wire [5:0] _3681;
    wire [5:0] _3680;
    wire [5:0] _3679;
    wire [5:0] _3678;
    reg [5:0] _3682;
    wire _3683;
    wire _3684;
    wire [2:0] _6266;
    wire _6261;
    wire [2:0] _6263;
    wire [7:0] _2448;
    wire _2450;
    wire _2451;
    wire _2446;
    wire _2447;
    wire f_unexp_now;
    wire _3692;
    wire _3693;
    wire _3695;
    wire _3696;
    wire _3691;
    wire _3689;
    wire _3697;
    wire _118;
    reg _2443;
    wire _2444;
    wire [15:0] _6252;
    wire [15:0] _6253;
    wire _6249;
    wire _6250;
    wire _6251;
    wire [15:0] _6254;
    wire [2:0] _6194;
    wire [2:0] _6192;
    wire [2:0] _6191;
    wire [2:0] _6190;
    wire [2:0] _6189;
    wire [7:0] _1056;
    wire _1058;
    wire _1049;
    wire _1045;
    wire _1046;
    wire _1043;
    wire _1047;
    wire _1050;
    wire [3:0] _1040;
    wire _1042;
    wire _1051;
    wire _1038;
    wire _1034;
    wire _1035;
    wire _1032;
    wire _1036;
    wire _1039;
    wire _1030;
    reg [2:0] _1024;
    wire [15:0] _1025;
    wire _1026;
    wire _1020;
    wire _1027;
    wire _1018;
    wire _1028;
    wire _1031;
    wire [1:0] _1017;
    reg _1052;
    wire _1016;
    wire _1053;
    wire _1013;
    wire [3:0] _1011;
    reg _1012;
    wire _1014;
    wire [15:0] _1006;
    wire _1008;
    wire [15:0] _997;
    wire [16:0] _998;
    wire [16:0] _999;
    reg [16:0] _1002;
    wire _1003;
    wire _1004;
    wire [15:0] _993;
    wire _995;
    wire _977;
    wire [2:0] _979;
    wire _974;
    wire [2:0] _976;
    wire _980;
    wire [2:0] _981;
    wire _969;
    wire [2:0] _971;
    wire _966;
    wire [2:0] _968;
    wire _972;
    wire [2:0] _973;
    wire _982;
    wire [2:0] _983;
    wire _959;
    wire [2:0] _961;
    wire _956;
    wire [2:0] _958;
    wire _962;
    wire [2:0] _963;
    wire _951;
    wire [2:0] _953;
    wire [7:0] _947;
    wire _948;
    wire [2:0] _950;
    wire _954;
    wire [2:0] _955;
    wire _964;
    wire [2:0] _965;
    wire _984;
    wire [2:0] _985;
    wire [16:0] _986;
    wire [111:0] _943;
    wire [15:0] _944;
    wire [16:0] _945;
    wire [16:0] _987;
    reg [16:0] _990;
    wire [16:0] _942;
    wire _991;
    wire _992;
    wire _996;
    wire _1005;
    wire [1:0] _938;
    reg [15:0] _939;
    wire _941;
    wire _1009;
    wire [7:0] _932;
    wire _934;
    wire _935;
    wire _931;
    wire _936;
    wire [7:0] _925;
    wire [7:0] _923;
    wire [7:0] _924;
    wire [7:0] _926;
    wire _928;
    wire _929;
    wire _937;
    wire _1010;
    wire _1015;
    wire _1054;
    wire _1055;
    wire _1059;
    wire f_fire2;
    wire [1:0] _1063;
    wire [1:0] f_policy;
    wire _782;
    wire [7:0] f_chgmask3;
    wire f_valid3;
    wire [7:0] _772;
    wire [7:0] f_chgmask2;
    wire f_valid2;
    wire [7:0] _766;
    wire [7:0] _760;
    wire [7:0] f_chgmask0;
    wire [7:0] _754;
    wire [7:0] f_watch;
    wire [7:0] _755;
    wire [7:0] _761;
    wire [7:0] _767;
    wire [7:0] f_relevant;
    wire [7:0] _774;
    wire _776;
    wire _777;
    wire f_amb_now;
    wire _779;
    wire _783;
    wire [7:0] _745;
    wire [7:0] _3702;
    wire [7:0] _3703;
    wire _3699;
    wire [7:0] _3701;
    wire _3698;
    wire [7:0] _3704;
    wire [7:0] _3706;
    wire [7:0] _119;
    reg [7:0] _744;
    wire [7:0] f_multi_eff;
    wire [7:0] _918;
    wire _920;
    wire _911;
    wire _907;
    wire _908;
    wire _905;
    wire _909;
    wire _912;
    wire [3:0] _902;
    wire _904;
    wire _913;
    wire _900;
    wire _896;
    wire _897;
    wire _894;
    wire _898;
    wire _901;
    wire _892;
    reg [2:0] _886;
    wire [15:0] _887;
    wire _888;
    wire _882;
    wire _889;
    wire _880;
    wire _890;
    wire _893;
    wire [1:0] _879;
    reg _914;
    wire [1:0] _3707;
    wire [1:0] _3708;
    wire [1:0] _120;
    reg [1:0] _699;
    wire _701;
    wire _878;
    wire _915;
    wire _875;
    wire _3712;
    wire _3710;
    wire _3713;
    wire _3715;
    wire _3717;
    wire _121;
    reg _692;
    wire [15:0] _3732;
    wire [15:0] _3740;
    wire _3742;
    wire _3719;
    wire _3743;
    wire _3745;
    wire _3746;
    wire _3747;
    wire _3748;
    wire _3750;
    wire _3752;
    wire _122;
    reg _689;
    wire _3760;
    wire _3761;
    wire [4:0] _3756;
    wire _3758;
    wire _3753;
    wire _3755;
    wire _3759;
    wire _3762;
    wire [7:0] _3763;
    wire [7:0] _3764;
    wire [7:0] _123;
    reg [7:0] _3738;
    wire _3772;
    wire _3773;
    wire [4:0] _3768;
    wire _3770;
    wire _3765;
    wire _3767;
    wire _3771;
    wire _3774;
    wire [7:0] _3775;
    wire [7:0] _3776;
    wire [7:0] _124;
    reg [7:0] _3735;
    wire [15:0] _3739;
    wire _3784;
    wire _3785;
    wire [4:0] _3780;
    wire _3782;
    wire _3777;
    wire _3779;
    wire _3783;
    wire _3786;
    wire [7:0] _3787;
    wire [7:0] _3788;
    wire [7:0] _125;
    reg [7:0] _3730;
    wire _3796;
    wire _3797;
    wire [4:0] _3792;
    wire _3794;
    wire _3789;
    wire _3791;
    wire _3795;
    wire _3798;
    wire [7:0] _3799;
    wire [7:0] _3800;
    wire [7:0] _126;
    reg [7:0] _3727;
    wire [15:0] _3731;
    wire [15:0] _3839;
    wire [15:0] _3840;
    wire [15:0] _3841;
    wire _3843;
    wire _3814;
    wire _3815;
    wire _3817;
    wire _3818;
    wire _3819;
    wire _3820;
    wire _3822;
    wire _127;
    reg g_crc_bad;
    wire _3816;
    wire _3833;
    wire [5:0] _3831;
    wire _3832;
    wire _3834;
    wire _3835;
    wire _3836;
    wire _3837;
    wire _3838;
    wire _3826;
    wire _3824;
    wire _3823;
    wire _3825;
    wire _3827;
    wire _128;
    reg g_resid_chk;
    wire _3844;
    wire _3846;
    wire _3848;
    wire _129;
    reg _686;
    wire _3852;
    wire _3850;
    wire _3853;
    wire _3855;
    wire _3857;
    wire _130;
    reg _678;
    wire [15:0] _3872;
    wire [15:0] _3880;
    wire _3882;
    wire _3859;
    wire _3883;
    wire _3885;
    wire _3886;
    wire _3887;
    wire _3888;
    wire _3890;
    wire _3892;
    wire _131;
    reg _675;
    wire _3900;
    wire _3901;
    wire [4:0] _3896;
    wire _3898;
    wire _3893;
    wire _3895;
    wire _3899;
    wire _3902;
    wire [7:0] _3903;
    wire [7:0] _3904;
    wire [7:0] _132;
    reg [7:0] _3878;
    wire _3912;
    wire _3913;
    wire [4:0] _3908;
    wire _3910;
    wire _3905;
    wire _3907;
    wire _3911;
    wire _3914;
    wire [7:0] _3915;
    wire [7:0] _3916;
    wire [7:0] _133;
    reg [7:0] _3875;
    wire [15:0] _3879;
    wire _3924;
    wire _3925;
    wire [4:0] _3920;
    wire _3922;
    wire _3917;
    wire _3919;
    wire _3923;
    wire _3926;
    wire [7:0] _3927;
    wire [7:0] _3928;
    wire [7:0] _134;
    reg [7:0] _3870;
    wire _3936;
    wire _3937;
    wire [4:0] _3932;
    wire _3934;
    wire _3929;
    wire _3931;
    wire _3935;
    wire _3938;
    wire [7:0] _3939;
    wire [7:0] _3940;
    wire [7:0] _135;
    reg [7:0] _3867;
    wire [15:0] _3871;
    wire [15:0] _3979;
    wire [15:0] _3980;
    wire [15:0] _3981;
    wire _3983;
    wire _3954;
    wire _3955;
    wire _3957;
    wire _3958;
    wire _3959;
    wire _3960;
    wire _3962;
    wire _136;
    reg g_crc_bad_0;
    wire _3956;
    wire _3973;
    wire _3972;
    wire _3974;
    wire _3975;
    wire _3976;
    wire _3977;
    wire _3978;
    wire _3966;
    wire _3964;
    wire _3963;
    wire _3965;
    wire _3967;
    wire _137;
    reg g_resid_chk_0;
    wire _3984;
    wire _3986;
    wire _3988;
    wire _138;
    reg _672;
    wire _3990;
    wire [7:0] _3991;
    wire [7:0] _3992;
    wire [7:0] _139;
    reg [7:0] _662;
    wire [6:0] _663;
    wire [6:0] _659;
    wire _664;
    wire [15:0] _656;
    wire _3997;
    wire _3996;
    wire _3998;
    wire _3995;
    wire _3999;
    wire _3994;
    wire _4000;
    wire [14:0] _3993;
    wire [15:0] _4001;
    wire [15:0] _140;
    reg [15:0] _657;
    wire _658;
    wire [5:0] _653;
    wire [5:0] _4020;
    wire [5:0] _4018;
    wire [5:0] _4021;
    wire _2542;
    wire _2543;
    wire _4003;
    wire _3615;
    wire _3616;
    wire _4004;
    wire _4007;
    wire _141;
    reg _2540;
    wire _2544;
    wire _2530;
    wire _4014;
    wire _4010;
    wire _4008;
    wire _4009;
    wire _4011;
    wire _4015;
    wire f_rx_push;
    wire _2531;
    wire _4016;
    wire [5:0] _4022;
    reg [5:0] _4025;
    wire [5:0] _143;
    wire _654;
    wire _650;
    wire [6:0] _6005;
    wire [7:0] _6006;
    wire _6003;
    wire _6002;
    wire _6001;
    wire _6000;
    wire _5999;
    wire _5998;
    wire _5997;
    wire _5996;
    wire [7:0] _6004;
    wire [5:0] _5988;
    wire [5:0] _5986;
    wire [5:0] _5989;
    wire _3123;
    wire _4049;
    wire _4046;
    wire _4031;
    wire _144;
    reg _3505;
    wire _4047;
    wire _3118;
    wire _3119;
    wire _1949;
    wire [2:0] _1943;
    wire _1938;
    wire g_tx_bit;
    wire _1939;
    wire _1940;
    wire _1941;
    wire [2:0] _1944;
    wire _1946;
    wire _1947;
    wire _1909;
    wire _1948;
    wire _1950;
    reg _1953;
    wire _1905;
    wire [5:0] _1892;
    wire _1897;
    wire _1898;
    wire [9:0] _1888;
    wire _1890;
    wire _1891;
    wire _1899;
    wire _5970;
    wire _5971;
    wire _5972;
    wire [1:0] _5975;
    wire _5963;
    wire _5964;
    wire _5965;
    wire _5966;
    wire [1:0] _5968;
    wire [2:0] _5949;
    wire [2:0] _5946;
    wire _5942;
    wire _5940;
    wire _5941;
    wire _5943;
    wire [2:0] _5947;
    wire _5938;
    wire [2:0] _5950;
    wire _5951;
    wire [2:0] _5932;
    wire _5928;
    wire _5926;
    wire _5927;
    wire _5929;
    wire [2:0] _5933;
    wire _5924;
    wire [2:0] _5935;
    wire _5936;
    wire _5952;
    wire _5953;
    wire _5954;
    wire _5920;
    wire _5918;
    wire _5921;
    wire [15:0] _5913;
    wire _5914;
    wire _5911;
    wire _5915;
    wire _5909;
    wire _5910;
    wire _5916;
    wire _5922;
    wire _5955;
    wire [1:0] _5957;
    wire [1:0] _5959;
    wire [1:0] _5905;
    wire _5899;
    wire [1:0] _5901;
    wire [1:0] _5903;
    wire [1:0] _5906;
    wire _4270;
    wire _4271;
    wire _145;
    reg _4034;
    wire _4283;
    wire _4281;
    wire _4282;
    reg _4284;
    wire _4285;
    wire _4286;
    wire _4278;
    wire _4275;
    wire _4272;
    wire _4273;
    wire _4276;
    wire _4277;
    wire _4279;
    wire _4287;
    wire _4289;
    wire _4291;
    wire _4293;
    wire _4295;
    wire _146;
    reg f_lane0_out;
    wire _3374;
    wire _3375;
    wire _1826;
    wire _1823;
    wire _1816;
    wire _1824;
    wire _1827;
    wire _1850;
    wire _3370;
    wire _3371;
    wire _3367;
    wire _3365;
    wire _5873;
    wire _5874;
    wire _5875;
    wire [1:0] _5878;
    wire _5866;
    wire _5867;
    wire _5868;
    wire _5869;
    wire [1:0] _5871;
    wire [2:0] _5852;
    wire [2:0] _5849;
    wire _5845;
    wire _5843;
    wire _5844;
    wire _5846;
    wire [2:0] _5850;
    wire _5841;
    wire [2:0] _5853;
    wire _5854;
    wire [2:0] _5835;
    wire _5831;
    wire _5829;
    wire _5830;
    wire _5832;
    wire [2:0] _5836;
    wire _5827;
    wire [2:0] _5838;
    wire _5839;
    wire _5855;
    wire _5856;
    wire _5857;
    wire _5823;
    wire _5821;
    wire _5824;
    wire [15:0] _5816;
    wire _5817;
    wire _5814;
    wire _5818;
    wire _5812;
    wire _5813;
    wire _5819;
    wire _5825;
    wire _5858;
    wire [1:0] _5860;
    wire [1:0] _5862;
    wire [1:0] _5808;
    wire _5802;
    wire [1:0] _5804;
    wire [1:0] _5806;
    wire [1:0] _5809;
    wire _4326;
    wire _4327;
    wire _147;
    reg _4298;
    wire _4339;
    wire _4337;
    wire _4338;
    reg _4340;
    wire _4341;
    wire _4342;
    wire _4334;
    wire _4331;
    wire _4328;
    wire _4329;
    wire _4332;
    wire _4333;
    wire _4335;
    wire _4343;
    wire _4345;
    wire _4347;
    wire _4349;
    wire _4351;
    wire _148;
    reg f_lane1_out;
    wire _3413;
    wire _3414;
    wire _3409;
    wire _3410;
    wire _3406;
    wire _3404;
    wire _3402;
    wire _3403;
    wire _3405;
    wire _3407;
    wire _3411;
    wire _3412;
    wire _3415;
    wire [1:0] _5811;
    wire _1532;
    wire _1529;
    wire _1522;
    wire _1520;
    wire [13:0] _1511;
    wire [15:0] _1512;
    wire [14:0] _1508;
    wire [15:0] _1509;
    wire [15:0] _1513;
    wire [14:0] _1505;
    wire [15:0] _1506;
    wire _1503;
    wire [15:0] _1514;
    reg [15:0] _1517;
    wire _1518;
    wire [13:0] _1495;
    wire [15:0] _1496;
    reg [15:0] _1499;
    wire _5766;
    wire _5767;
    wire [15:0] _5768;
    wire [15:0] _5770;
    wire [15:0] _5772;
    wire _4397;
    wire [16:0] _4393;
    wire _4394;
    wire [16:0] _4387;
    reg [16:0] _4390;
    wire [16:0] _4382;
    wire [16:0] _4381;
    wire [16:0] _4383;
    reg [16:0] _4386;
    wire _4362;
    wire _4363;
    wire [4:0] _4358;
    wire _4360;
    wire _4355;
    wire _4357;
    wire _4361;
    wire _4364;
    wire [7:0] _4365;
    wire [7:0] _4366;
    wire [7:0] _149;
    reg [7:0] _4354;
    wire [8:0] _4401;
    wire [7:0] _4403;
    wire [7:0] _4404;
    wire [7:0] _4405;
    wire [7:0] _4407;
    wire [7:0] _150;
    reg [7:0] _4375;
    wire [8:0] _4400;
    wire [8:0] _4402;
    wire _4408;
    wire _4409;
    wire _4410;
    wire _4412;
    wire _151;
    reg _4380;
    wire [16:0] _4391;
    wire [16:0] _4377;
    wire _4392;
    wire _4395;
    wire _4398;
    wire _4376;
    wire _4399;
    wire [15:0] _5774;
    wire _4371;
    wire _5752;
    wire _5745;
    wire _3323;
    wire _3316;
    wire [2:0] _1568;
    wire [2:0] _5698;
    wire [2:0] _5699;
    wire [2:0] _5694;
    wire _5690;
    wire _5688;
    wire _5689;
    wire _5691;
    wire [2:0] _5695;
    wire _5686;
    wire [2:0] _5700;
    wire [2:0] _5701;
    wire [2:0] _5680;
    wire [2:0] _5681;
    wire [2:0] _5676;
    wire _5672;
    wire _5670;
    wire _5671;
    wire _5673;
    wire [2:0] _5677;
    wire _5668;
    wire [2:0] _5682;
    wire [7:0] _4432;
    wire [7:0] _4433;
    wire [7:0] _152;
    reg [7:0] g_lim;
    wire [15:0] _1590;
    wire _4441;
    wire _4442;
    wire [4:0] _4437;
    wire _4439;
    wire _4434;
    wire _4436;
    wire _4440;
    wire _4443;
    wire [7:0] _4444;
    wire [7:0] _4445;
    wire [7:0] _153;
    reg [7:0] _1584;
    wire _4453;
    wire _4454;
    wire [4:0] _4449;
    wire _4451;
    wire _4446;
    wire _4448;
    wire _4452;
    wire _4455;
    wire [7:0] _4456;
    wire [7:0] _4457;
    wire [7:0] _154;
    reg [7:0] _1581;
    wire [15:0] _1585;
    wire [14:0] _3723;
    wire [15:0] _3724;
    wire [15:0] _4458;
    wire [15:0] _4459;
    wire [15:0] _4460;
    wire [15:0] _4462;
    wire [15:0] _155;
    reg [15:0] g_sr;
    wire [3:0] _4424;
    wire _4470;
    wire _4471;
    wire [4:0] _4466;
    wire _4468;
    wire _4463;
    wire _4465;
    wire _4469;
    wire _4472;
    wire [7:0] _4473;
    wire [7:0] _4474;
    wire [7:0] _156;
    reg [7:0] _4422;
    wire [3:0] _4423;
    wire _4425;
    wire [3:0] _4426;
    wire [7:0] _4428;
    wire [7:0] _4418;
    wire [7:0] _4429;
    wire [15:0] _4430;
    wire _4431;
    wire _4500;
    wire [5:0] _4482;
    wire _4487;
    wire [9:0] _4478;
    wire _4480;
    wire _4476;
    wire _4475;
    wire _4477;
    wire _4481;
    wire _4488;
    wire _4490;
    wire _4491;
    wire _4492;
    wire _4493;
    wire _4494;
    wire _4496;
    wire _4498;
    wire _157;
    reg g_len_cap;
    wire _4501;
    wire _4503;
    wire _158;
    reg g_len_known;
    wire [15:0] _1591;
    wire [15:0] _5660;
    wire [15:0] _5661;
    wire [15:0] _5662;
    wire _5643;
    wire _4322;
    wire _4321;
    wire _4320;
    wire _4319;
    wire _4318;
    wire _4317;
    wire _4316;
    wire _4312;
    wire _4311;
    wire _4310;
    wire _4309;
    wire _4308;
    wire _4307;
    wire _4306;
    wire [7:0] _4526;
    wire [7:0] _4525;
    wire [7:0] _4524;
    wire [7:0] _4523;
    wire [7:0] _4522;
    wire [7:0] _4521;
    wire [7:0] _4520;
    wire [7:0] _4519;
    wire [7:0] _4518;
    wire [7:0] _4517;
    wire [7:0] _4516;
    wire [7:0] _4515;
    wire [7:0] _4514;
    wire [7:0] _4513;
    wire [7:0] _4512;
    wire [7:0] _4511;
    wire [3:0] _4504;
    wire [3:0] _159;
    reg [3:0] _4510;
    reg [7:0] _4527;
    wire [7:0] _4528;
    wire [7:0] _160;
    reg [7:0] _4507;
    wire [7:0] _161;
    wire _4241;
    wire _4242;
    reg [7:0] _4243;
    wire _4235;
    wire _4236;
    reg [7:0] _4237;
    wire _4229;
    wire _4230;
    reg [7:0] _4231;
    wire _4223;
    wire _4224;
    reg [7:0] _4225;
    wire _4217;
    wire _4218;
    reg [7:0] _4219;
    wire _4211;
    wire _4212;
    reg [7:0] _4213;
    wire _4205;
    wire _4206;
    reg [7:0] _4207;
    wire _4199;
    wire _4200;
    reg [7:0] _4201;
    wire _4193;
    wire _4194;
    reg [7:0] _4195;
    wire _4187;
    wire _4188;
    reg [7:0] _4189;
    wire _4181;
    wire _4182;
    reg [7:0] _4183;
    wire _4175;
    wire _4176;
    reg [7:0] _4177;
    wire _4169;
    wire _4170;
    reg [7:0] _4171;
    wire _4163;
    wire _4164;
    reg [7:0] _4165;
    wire _4157;
    wire _4158;
    reg [7:0] _4159;
    wire _4151;
    wire _4152;
    reg [7:0] _4153;
    wire _4145;
    wire _4146;
    reg [7:0] _4147;
    wire _4139;
    wire _4140;
    reg [7:0] _4141;
    wire _4133;
    wire _4134;
    reg [7:0] _4135;
    wire _4127;
    wire _4128;
    reg [7:0] _4129;
    wire _4121;
    wire _4122;
    reg [7:0] _4123;
    wire _4115;
    wire _4116;
    reg [7:0] _4117;
    wire _4109;
    wire _4110;
    reg [7:0] _4111;
    wire _4103;
    wire _4104;
    reg [7:0] _4105;
    wire _4097;
    wire _4098;
    reg [7:0] _4099;
    wire _4091;
    wire _4092;
    reg [7:0] _4093;
    wire _4085;
    wire _4086;
    reg [7:0] _4087;
    wire _4079;
    wire _4080;
    reg [7:0] _4081;
    wire _4073;
    wire _4074;
    reg [7:0] _4075;
    wire _4067;
    wire _4068;
    reg [7:0] _4069;
    wire _4061;
    wire _4062;
    reg [7:0] _4063;
    wire [4:0] _4530;
    wire [4:0] _4531;
    wire [4:0] _162;
    reg [4:0] _4053;
    wire _4055;
    wire _4056;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _4539;
    wire [7:0] _4537;
    wire [7:0] _4540;
    wire [7:0] _163;
    reg [7:0] _4536;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _4581;
    wire [7:0] _4548;
    wire [7:0] _4546;
    wire [7:0] _4549;
    wire [7:0] _164;
    reg [7:0] _4545;
    wire [6:0] _4566;
    wire [7:0] _4567;
    wire [6:0] _4564;
    wire _4562;
    wire _4561;
    wire _4560;
    wire _4559;
    wire _4558;
    wire _4557;
    wire _4556;
    wire _4555;
    wire [2:0] _4553;
    wire [2:0] _4552;
    wire [2:0] _4551;
    wire [2:0] _4550;
    reg [2:0] _4554;
    reg _4563;
    wire [7:0] _4565;
    reg [7:0] _4568;
    wire [7:0] _4569;
    wire [7:0] _165;
    reg [7:0] _649;
    wire _4547;
    wire _4573;
    wire _4541;
    wire _4542;
    wire _4571;
    wire [1:0] _3202;
    wire [1:0] _3201;
    wire [1:0] _3200;
    wire [1:0] _3199;
    reg [1:0] _3203;
    wire [1:0] _3205;
    wire _3207;
    wire _3208;
    reg f_eng_push;
    wire _3217;
    wire _3214;
    wire _3215;
    wire _3213;
    wire _3216;
    wire _3218;
    wire _4574;
    wire _166;
    reg _3198;
    wire [7:0] _4580;
    wire _4538;
    wire _4578;
    wire _3157;
    wire _3158;
    wire _3159;
    wire _4532;
    wire _4533;
    wire _4576;
    wire _4579;
    wire _167;
    reg _3156;
    wire _3162;
    wire _3161;
    wire _3163;
    wire [7:0] _4582;
    wire [7:0] _4583;
    wire [7:0] _168;
    wire [7:0] _169;
    wire _4027;
    wire _4028;
    wire [7:0] _4584;
    wire [7:0] _170;
    reg [7:0] _4042;
    wire [7:0] _4043;
    reg [7:0] _4057;
    wire [4:0] _5391;
    wire _5388;
    wire _3325;
    wire _3326;
    wire _3327;
    wire _3328;
    wire _3309;
    wire _3310;
    wire _3311;
    wire _3307;
    wire _3300;
    wire [2:0] _1862;
    wire [2:0] _5006;
    wire [2:0] _5007;
    wire [2:0] _5002;
    wire _4998;
    wire _4996;
    wire _4997;
    wire _4999;
    wire [2:0] _5003;
    wire _4994;
    wire [2:0] _5008;
    wire [2:0] _5009;
    wire [2:0] _4988;
    wire [2:0] _4989;
    wire [2:0] _4984;
    wire _4980;
    wire _4978;
    wire _4979;
    wire _4981;
    wire [2:0] _4985;
    wire _4976;
    wire [2:0] _4990;
    wire [7:0] _4604;
    wire [7:0] _4605;
    wire [7:0] _171;
    reg [7:0] g_lim_0;
    wire [15:0] _1884;
    wire _4613;
    wire _4614;
    wire [4:0] _4609;
    wire _4611;
    wire _4606;
    wire _4608;
    wire _4612;
    wire _4615;
    wire [7:0] _4616;
    wire [7:0] _4617;
    wire [7:0] _172;
    reg [7:0] _1878;
    wire _4625;
    wire _4626;
    wire [4:0] _4621;
    wire _4623;
    wire _4618;
    wire _4620;
    wire _4624;
    wire _4627;
    wire [7:0] _4628;
    wire [7:0] _4629;
    wire [7:0] _173;
    reg [7:0] _1875;
    wire [15:0] _1879;
    wire [14:0] _3863;
    wire [15:0] _3864;
    wire [15:0] _4630;
    wire [15:0] _4631;
    wire [15:0] _4632;
    wire [15:0] _4634;
    wire [15:0] _174;
    reg [15:0] g_sr_0;
    wire [3:0] _4596;
    wire _4642;
    wire _4643;
    wire [4:0] _4638;
    wire _4640;
    wire _4635;
    wire _4637;
    wire _4641;
    wire _4644;
    wire [7:0] _4645;
    wire [7:0] _4646;
    wire [7:0] _175;
    reg [7:0] _4594;
    wire [3:0] _4595;
    wire _4597;
    wire [3:0] _4598;
    wire [7:0] _4600;
    wire [5:0] _1896;
    wire [7:0] _4590;
    wire [7:0] _4601;
    wire [15:0] _4602;
    wire _4603;
    wire _4672;
    wire [5:0] _4654;
    wire _4659;
    wire [9:0] _4650;
    wire _4652;
    wire _4648;
    wire _4647;
    wire _4649;
    wire _4653;
    wire _4660;
    wire _4662;
    wire _4663;
    wire _4664;
    wire _4665;
    wire _4666;
    wire _4668;
    wire _4670;
    wire _176;
    reg g_len_cap_0;
    wire _4673;
    wire _4675;
    wire _177;
    reg g_len_known_0;
    wire [15:0] _1885;
    wire [15:0] _4968;
    wire [15:0] _4969;
    wire [15:0] _4970;
    wire _4951;
    wire _4266;
    wire _4265;
    wire _4264;
    wire _4263;
    wire _4262;
    wire _4261;
    wire _4260;
    wire _4256;
    wire _4255;
    wire _4254;
    wire _4253;
    wire _4252;
    wire _4251;
    wire _4250;
    wire [7:0] _4698;
    wire [7:0] _4697;
    wire [7:0] _4696;
    wire [7:0] _4695;
    wire [7:0] _4694;
    wire [7:0] _4693;
    wire [7:0] _4692;
    wire [7:0] _4691;
    wire [7:0] _4690;
    wire [7:0] _4689;
    wire [7:0] _4688;
    wire [7:0] _4687;
    wire [7:0] _4686;
    wire [7:0] _4685;
    wire [7:0] _4684;
    wire [7:0] _4683;
    wire [3:0] _4676;
    wire [3:0] _178;
    reg [3:0] _4682;
    reg [7:0] _4699;
    wire [7:0] _4700;
    wire [7:0] _179;
    reg [7:0] _4679;
    wire [7:0] _180;
    wire _4035;
    wire _4036;
    wire [7:0] _4245;
    wire _181;
    wire _3305;
    wire _3303;
    wire _3304;
    wire _3306;
    wire [7:0] _4247;
    wire [6:0] _2008;
    wire [7:0] _2009;
    wire [6:0] _2000;
    wire [7:0] _2007;
    wire [7:0] _2010;
    wire [7:0] _4705;
    wire [7:0] _4706;
    wire [7:0] _4707;
    wire [7:0] _4708;
    wire [7:0] _4701;
    wire [7:0] _4702;
    wire [7:0] _4703;
    wire [7:0] _4704;
    wire [7:0] _4709;
    wire [7:0] _182;
    reg [7:0] g_byte;
    wire [7:0] _4248;
    wire _4249;
    wire [7:0] _4257;
    wire _1999;
    wire [7:0] _4258;
    wire _4259;
    wire [2:0] _4717;
    wire [2:0] _4718;
    wire [2:0] _4719;
    wire [2:0] _4720;
    wire [2:0] _4721;
    wire [2:0] _4711;
    wire [2:0] _4712;
    wire [2:0] _4713;
    wire [2:0] _4714;
    wire [2:0] _4715;
    wire [2:0] _4722;
    wire [2:0] _4724;
    wire [2:0] _183;
    reg [2:0] g_bitpos;
    reg _4267;
    wire _3952;
    wire _4735;
    wire _4736;
    wire [4:0] _4731;
    wire _4733;
    wire _4728;
    wire _4730;
    wire _4734;
    wire _4737;
    wire [7:0] _4738;
    wire [7:0] _4739;
    wire [7:0] _184;
    reg [7:0] _4727;
    wire _4750;
    wire _4751;
    wire [4:0] _4746;
    wire _4748;
    wire _4743;
    wire _4745;
    wire _4749;
    wire _4752;
    wire [7:0] _4753;
    wire [7:0] _4754;
    wire [7:0] _185;
    reg [7:0] _4742;
    wire _4765;
    wire _4766;
    wire [4:0] _4761;
    wire _4763;
    wire _4758;
    wire _4760;
    wire _4764;
    wire _4767;
    wire [7:0] _4768;
    wire [7:0] _4769;
    wire [7:0] _186;
    reg [7:0] _4757;
    wire _4780;
    wire _4781;
    wire [4:0] _4776;
    wire _4778;
    wire _4773;
    wire _4775;
    wire _4779;
    wire _4782;
    wire [7:0] _4783;
    wire [7:0] _4784;
    wire [7:0] _187;
    reg [7:0] _4772;
    wire [31:0] _4945;
    wire [30:0] _4938;
    wire [31:0] _4940;
    wire _4931;
    wire _4932;
    wire [31:0] _4934;
    wire [30:0] _4928;
    wire [31:0] _4930;
    wire [31:0] _4935;
    wire _4792;
    wire _4793;
    wire [4:0] _4788;
    wire _4790;
    wire _4785;
    wire _4787;
    wire _4791;
    wire _4794;
    wire [7:0] _4795;
    wire [7:0] _4796;
    wire [7:0] _188;
    reg [7:0] _4657;
    wire [5:0] _4658;
    wire [5:0] _4924;
    wire _4925;
    wire _4926;
    wire [9:0] _4919;
    wire _4921;
    wire _4922;
    wire _4804;
    wire _4805;
    wire [4:0] _4800;
    wire _4802;
    wire _4797;
    wire _4799;
    wire _4803;
    wire _4806;
    wire [7:0] _4807;
    wire [7:0] _4808;
    wire [7:0] _189;
    reg [7:0] _1895;
    wire _3858;
    wire _4918;
    wire _4923;
    wire _4927;
    wire [31:0] _4936;
    wire [31:0] _4937;
    wire _4819;
    wire _4820;
    wire [4:0] _4815;
    wire _4817;
    wire _4812;
    wire _4814;
    wire _4818;
    wire _4821;
    wire [7:0] _4822;
    wire [7:0] _4823;
    wire [7:0] _190;
    reg [7:0] _4811;
    wire [5:0] _4838;
    wire [5:0] _4833;
    wire [5:0] _4834;
    wire [5:0] _4835;
    wire [5:0] _4836;
    wire [5:0] _4827;
    wire [5:0] _4828;
    wire [5:0] _4829;
    wire [5:0] _4830;
    wire [5:0] _4831;
    wire [5:0] _4837;
    wire [5:0] _4839;
    wire [5:0] _4841;
    wire [5:0] _191;
    reg [5:0] g_left;
    wire _1934;
    wire _1935;
    wire _3945;
    wire _3944;
    wire _3946;
    wire _3947;
    wire [31:0] _4941;
    wire _1865;
    wire [31:0] _4942;
    wire [31:0] _4943;
    wire _4852;
    wire _4853;
    wire [4:0] _4848;
    wire _4850;
    wire _4845;
    wire _4847;
    wire _4851;
    wire _4854;
    wire [7:0] _4855;
    wire [7:0] _4856;
    wire [7:0] _192;
    reg [7:0] _4844;
    wire _4867;
    wire _4868;
    wire [4:0] _4863;
    wire _4865;
    wire _4860;
    wire _4862;
    wire _4866;
    wire _4869;
    wire [7:0] _4870;
    wire [7:0] _4871;
    wire [7:0] _193;
    reg [7:0] _4859;
    wire _4882;
    wire _4883;
    wire [4:0] _4878;
    wire _4880;
    wire _4875;
    wire _4877;
    wire _4881;
    wire _4884;
    wire [7:0] _4885;
    wire [7:0] _4886;
    wire [7:0] _194;
    reg [7:0] _4874;
    wire _4897;
    wire _4898;
    wire [4:0] _4893;
    wire _4895;
    wire _4890;
    wire _4892;
    wire _4896;
    wire _4899;
    wire [7:0] _4900;
    wire [7:0] _4901;
    wire [7:0] _195;
    reg [7:0] _4889;
    wire [31:0] _4911;
    wire _4908;
    wire _4909;
    wire [31:0] _4912;
    wire [30:0] _4905;
    wire [31:0] _4907;
    wire [31:0] _4913;
    wire [30:0] _4902;
    wire [31:0] _4904;
    wire [31:0] _4914;
    wire [31:0] _4915;
    wire [31:0] _4916;
    wire [31:0] _4917;
    wire [31:0] _4944;
    wire [31:0] _4946;
    wire [31:0] _4948;
    wire [31:0] _196;
    reg [31:0] g_crc;
    wire _3951;
    wire _3953;
    wire _4268;
    wire _4269;
    wire _4949;
    wire _4950;
    wire _4952;
    wire _4954;
    wire _197;
    reg g_last;
    wire _3388;
    wire _3385;
    wire _3389;
    wire _4956;
    wire _4957;
    wire _4958;
    wire _4960;
    wire _198;
    reg g_prev;
    wire _2005;
    wire _2002;
    wire _2006;
    wire _3390;
    wire _3391;
    wire _3392;
    wire [15:0] _4971;
    wire [15:0] _4962;
    wire [15:0] _4963;
    wire [15:0] _4964;
    wire [15:0] _4965;
    wire [15:0] _4966;
    wire [15:0] _4972;
    wire [15:0] _4974;
    wire [15:0] _199;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _1929;
    wire _1936;
    wire [2:0] _4991;
    wire [2:0] _4992;
    wire [2:0] _5010;
    wire [2:0] _5012;
    wire [2:0] _200;
    reg [2:0] g_run;
    wire _1863;
    wire _5020;
    wire _5021;
    wire [4:0] _5016;
    wire _5018;
    wire _5013;
    wire _5015;
    wire _5019;
    wire _5022;
    wire [7:0] _5023;
    wire [7:0] _5024;
    wire [7:0] _201;
    reg [7:0] _1854;
    wire [1:0] _1855;
    wire _1857;
    wire _1858;
    wire _1864;
    wire _3297;
    wire _3298;
    wire _3301;
    wire _1847;
    wire _1848;
    reg _1844;
    wire _1845;
    wire _1837;
    wire _1836;
    wire _1835;
    wire _1834;
    wire _1833;
    wire _1832;
    wire _1831;
    wire _1830;
    wire [2:0] _1829;
    reg _1838;
    reg _1841;
    wire _1846;
    wire _1828;
    wire _1849;
    wire _1924;
    wire _1922;
    wire _1814;
    wire [13:0] _1805;
    wire [15:0] _1806;
    wire [14:0] _1802;
    wire [15:0] _1803;
    wire [15:0] _1807;
    wire [14:0] _1799;
    wire [15:0] _1800;
    wire _1797;
    wire [15:0] _1808;
    reg [15:0] _1811;
    wire _1812;
    wire [13:0] _1789;
    wire [15:0] _1790;
    reg [15:0] _1793;
    wire _5110;
    wire _5111;
    wire [15:0] _5112;
    wire [15:0] _5114;
    wire [15:0] _5116;
    wire _5094;
    wire [14:0] _1818;
    wire [15:0] _1819;
    reg [15:0] _1822;
    wire [16:0] _5090;
    wire _5091;
    wire [16:0] _5084;
    reg [16:0] _5087;
    wire _5032;
    wire _5033;
    wire [4:0] _5028;
    wire _5030;
    wire _5025;
    wire _5027;
    wire _5031;
    wire _5034;
    wire [7:0] _5035;
    wire [7:0] _5036;
    wire [7:0] _202;
    reg [7:0] _1787;
    wire _5044;
    wire _5045;
    wire [4:0] _5040;
    wire _5042;
    wire _5037;
    wire _5039;
    wire _5043;
    wire _5046;
    wire [7:0] _5047;
    wire [7:0] _5048;
    wire [7:0] _203;
    reg [7:0] _1784;
    wire [15:0] _1788;
    wire [16:0] _5078;
    wire [16:0] _5080;
    reg [16:0] _5083;
    wire _5059;
    wire _5060;
    wire [4:0] _5055;
    wire _5057;
    wire _5052;
    wire _5054;
    wire _5058;
    wire _5061;
    wire [7:0] _5062;
    wire [7:0] _5063;
    wire [7:0] _204;
    reg [7:0] _5051;
    wire [8:0] _5098;
    wire [7:0] _5100;
    wire [7:0] _5101;
    wire [7:0] _5102;
    wire [7:0] _5104;
    wire [7:0] _205;
    reg [7:0] _5072;
    wire [8:0] _5097;
    wire [8:0] _5099;
    wire _5105;
    wire _5106;
    wire _5107;
    wire _5109;
    wire _206;
    reg _5077;
    wire [16:0] _5088;
    wire [16:0] _5074;
    wire _5089;
    wire _5092;
    wire _5095;
    wire _5073;
    wire _5096;
    wire [15:0] _5118;
    wire _5068;
    wire _5065;
    wire _669;
    wire _5064;
    wire _5066;
    wire _5067;
    wire _5069;
    wire [15:0] _5119;
    wire [15:0] _5121;
    wire [15:0] _207;
    reg [15:0] _1780;
    wire _1794;
    wire _1795;
    wire _1777;
    wire _1796;
    wire _1813;
    wire _1815;
    wire _1925;
    wire [1:0] _1771;
    wire _1773;
    wire _1774;
    wire _1775;
    wire _1767;
    reg _1764;
    wire _1757;
    wire _1756;
    wire _1755;
    wire _1754;
    wire _1753;
    wire _1752;
    wire _1751;
    wire _1750;
    wire _5129;
    wire _5130;
    wire [4:0] _5125;
    wire _5127;
    wire _5122;
    wire _5124;
    wire _5128;
    wire _5131;
    wire [7:0] _5132;
    wire [7:0] _5133;
    wire [7:0] _208;
    reg [7:0] _1748;
    wire [2:0] _1749;
    reg _1758;
    reg _1761;
    wire _1765;
    wire _1766;
    wire _1768;
    wire _1776;
    wire _1926;
    wire _1745;
    wire _1927;
    wire _1919;
    wire _5372;
    wire _2132;
    wire _5204;
    wire _5205;
    wire _5201;
    wire _5202;
    wire _5206;
    wire _5208;
    wire _1438;
    wire [11:0] _5159;
    wire [11:0] _5160;
    wire [11:0] _5161;
    wire [11:0] _5162;
    wire [11:0] _5148;
    wire [11:0] _5149;
    wire [11:0] _5163;
    wire [11:0] _209;
    reg [11:0] _5143;
    wire [11:0] _5167;
    wire [11:0] _5168;
    wire [7:0] _5144;
    wire [15:0] _5145;
    wire [11:0] _5146;
    wire [11:0] _5164;
    wire [11:0] _5165;
    wire [11:0] _5166;
    wire [11:0] _5169;
    wire [11:0] _210;
    reg [11:0] _1425;
    wire [12:0] _1426;
    wire _1432;
    wire _1433;
    wire _5175;
    wire _5176;
    wire _5171;
    wire _5173;
    wire _5177;
    wire _211;
    reg _1422;
    wire _5181;
    wire _212;
    reg _5180;
    wire _5182;
    wire _5183;
    wire _213;
    reg _2505;
    wire _5184;
    wire _214;
    wire _1434;
    wire _1435;
    wire _1436;
    wire _5188;
    wire _5189;
    wire _5186;
    wire _5190;
    wire _215;
    reg _5156;
    wire _5157;
    wire _5152;
    wire _5150;
    wire _5153;
    wire _5158;
    wire _5197;
    wire _5198;
    wire _1411;
    wire _1412;
    wire _5193;
    wire _5139;
    wire _5135;
    wire _5136;
    wire _5137;
    wire _5140;
    wire _5195;
    wire _5199;
    wire _216;
    reg _1419;
    wire _1437;
    wire _1439;
    wire _5210;
    wire _5212;
    wire _217;
    reg _2169;
    wire _2164;
    wire _2165;
    wire _2161;
    wire _2162;
    wire _2163;
    wire _2166;
    wire f_pkt_gh;
    wire _5352;
    wire _5350;
    wire _5344;
    wire _2156;
    wire _2157;
    wire _1714;
    wire _1715;
    wire [12:0] _1709;
    wire _5220;
    wire _5221;
    wire [4:0] _5216;
    wire _5218;
    wire _5213;
    wire _5215;
    wire _5219;
    wire _5222;
    wire [7:0] _5223;
    wire [7:0] _5224;
    wire [7:0] _218;
    reg [7:0] _1705;
    wire _5232;
    wire _5233;
    wire [4:0] _5228;
    wire _5230;
    wire _5225;
    wire _5227;
    wire _5231;
    wire _5234;
    wire [7:0] _5235;
    wire [7:0] _5236;
    wire [7:0] _219;
    reg [7:0] _1702;
    wire [15:0] _1706;
    wire [11:0] _1707;
    wire [12:0] _1708;
    wire [12:0] f_pkt_addr1;
    wire _1711;
    wire _1712;
    wire _5244;
    wire _5245;
    wire [4:0] _5240;
    wire _5242;
    wire _5237;
    wire _5239;
    wire _5243;
    wire _5246;
    wire [7:0] _5247;
    wire [7:0] _5248;
    wire [7:0] _220;
    reg [7:0] _1696;
    wire [15:0] _1697;
    wire [11:0] _1698;
    wire [11:0] _5262;
    wire [11:0] _5259;
    wire _5257;
    wire [11:0] _5260;
    wire _1687;
    wire f_pkt_wr1;
    wire _5250;
    wire _5252;
    wire _5254;
    wire _221;
    reg f_pkt_wv1;
    wire _1666;
    wire _1689;
    wire _1661;
    wire _1655;
    wire [2:0] _1649;
    wire _1644;
    wire g_tx_bit_0;
    wire _1645;
    wire _1646;
    wire _1647;
    wire [2:0] _1650;
    wire _1652;
    wire _1653;
    wire _1615;
    wire _1654;
    wire _1656;
    reg _1659;
    wire _1611;
    wire _1612;
    wire _1660;
    wire f_pkt_push1;
    wire _1690;
    wire f_pkt_acc1;
    wire [11:0] _5263;
    wire [11:0] _5265;
    wire [11:0] _222;
    reg [11:0] _1693;
    wire _1699;
    wire _1713;
    wire _1716;
    wire _5272;
    wire _5274;
    wire _5276;
    wire _223;
    reg _2152;
    wire _2153;
    wire _2148;
    wire _5278;
    wire _5280;
    wire _224;
    reg _2141;
    wire _2137;
    wire _2138;
    wire _2142;
    wire _2144;
    wire _2149;
    wire _2154;
    wire f_pkt_tx_req1;
    wire _2158;
    wire _1989;
    wire _1990;
    wire [12:0] _1984;
    wire _5288;
    wire _5289;
    wire [4:0] _5284;
    wire _5286;
    wire _5281;
    wire _5283;
    wire _5287;
    wire _5290;
    wire [7:0] _5291;
    wire [7:0] _5292;
    wire [7:0] _225;
    reg [7:0] _1980;
    wire _5300;
    wire _5301;
    wire [4:0] _5296;
    wire _5298;
    wire _5293;
    wire _5295;
    wire _5299;
    wire _5302;
    wire [7:0] _5303;
    wire [7:0] _5304;
    wire [7:0] _226;
    reg [7:0] _1977;
    wire [15:0] _1981;
    wire [11:0] _1982;
    wire [12:0] _1983;
    wire [12:0] f_pkt_addr0;
    wire _1986;
    wire _1987;
    wire _5312;
    wire _5313;
    wire [4:0] _5308;
    wire _5310;
    wire _5305;
    wire _5307;
    wire _5311;
    wire _5314;
    wire [7:0] _5315;
    wire [7:0] _5316;
    wire [7:0] _227;
    reg [7:0] _1971;
    wire [15:0] _1972;
    wire [11:0] _1973;
    wire [11:0] _5324;
    wire [11:0] _5321;
    wire _5319;
    wire [11:0] _5322;
    wire [11:0] _5325;
    wire [11:0] _5327;
    wire [11:0] _228;
    reg [11:0] _1968;
    wire _1974;
    wire _1988;
    wire _1991;
    wire _2127;
    wire _2122;
    wire _2117;
    wire _5335;
    wire _5337;
    wire _229;
    reg _2115;
    wire _2111;
    wire _2112;
    wire _2116;
    wire _2118;
    wire _2123;
    wire _2128;
    wire f_pkt_tx_req0;
    wire _2134;
    wire _2135;
    wire _2136;
    wire f_pkt_g1;
    wire [1:0] _5340;
    wire [1:0] _5342;
    wire [1:0] _230;
    reg [1:0] _1685;
    wire _1962;
    wire _1681;
    wire f_rmw_go;
    wire f_pkt_wr0;
    wire _1960;
    wire _1964;
    wire _1955;
    wire f_pkt_push0;
    wire _1965;
    wire f_pkt_acc0;
    wire _5346;
    wire _5348;
    wire _231;
    reg f_pkt_wv0;
    wire _2130;
    wire _2131;
    wire _5349;
    wire _5351;
    wire _5353;
    wire _5355;
    wire _232;
    reg _1669;
    wire _2109;
    wire _1671;
    wire f_fetch_rd;
    wire _1673;
    wire _1680;
    wire _2108;
    wire _2110;
    wire f_pkt_g0;
    wire _5356;
    wire _5358;
    wire _5360;
    wire _233;
    reg _2126;
    wire _5365;
    wire _5361;
    wire _5362;
    wire _5363;
    wire _5367;
    wire _5318;
    wire _5369;
    wire _5331;
    wire _5329;
    wire _5332;
    wire _5333;
    wire _5371;
    wire _234;
    reg _2121;
    wire _5373;
    wire _235;
    wire _1914;
    wire _5381;
    wire _5382;
    wire [4:0] _5377;
    wire _5379;
    wire _5374;
    wire _5376;
    wire _5380;
    wire _5383;
    wire [7:0] _5384;
    wire [7:0] _5385;
    wire [7:0] _236;
    reg [7:0] _1912;
    wire _1913;
    wire _1915;
    wire _1770;
    wire _1916;
    wire _1917;
    wire _1918;
    wire _1920;
    wire _1928;
    wire _3302;
    wire _3308;
    wire _3312;
    wire _3329;
    wire _3294;
    wire _3292;
    wire _3295;
    wire _5386;
    wire _5387;
    wire _237;
    wire _5389;
    wire [4:0] _5392;
    wire [4:0] _238;
    reg [4:0] _4039;
    reg [7:0] _4244;
    wire _4299;
    wire _4300;
    wire [7:0] _4301;
    wire _239;
    wire _3321;
    wire _3319;
    wire _3320;
    wire _3322;
    wire [7:0] _4303;
    wire [6:0] _1733;
    wire [7:0] _1734;
    wire [6:0] _1725;
    wire [7:0] _1732;
    wire [7:0] _1735;
    wire [7:0] _5397;
    wire [7:0] _5398;
    wire [7:0] _5399;
    wire [7:0] _5400;
    wire [7:0] _5393;
    wire [7:0] _5394;
    wire [7:0] _5395;
    wire [7:0] _5396;
    wire [7:0] _5401;
    wire [7:0] _240;
    reg [7:0] g_byte_0;
    wire [7:0] _4304;
    wire _4305;
    wire [7:0] _4313;
    wire _1724;
    wire [7:0] _4314;
    wire _4315;
    wire [2:0] _5409;
    wire [5:0] _1602;
    wire [5:0] _1598;
    wire _1603;
    wire _1604;
    wire [9:0] _1594;
    wire _1596;
    wire _1597;
    wire _1605;
    wire _1606;
    wire [2:0] _5410;
    wire [2:0] _5411;
    wire [2:0] _5412;
    wire [2:0] _5413;
    wire [2:0] _5403;
    wire [2:0] _5404;
    wire [2:0] _5405;
    wire [2:0] _5406;
    wire [2:0] _5407;
    wire [2:0] _5414;
    wire [2:0] _5416;
    wire [2:0] _241;
    reg [2:0] g_bitpos_0;
    reg _4323;
    wire _3812;
    wire _5427;
    wire _5428;
    wire [4:0] _5423;
    wire _5425;
    wire _5420;
    wire _5422;
    wire _5426;
    wire _5429;
    wire [7:0] _5430;
    wire [7:0] _5431;
    wire [7:0] _242;
    reg [7:0] _5419;
    wire _5442;
    wire _5443;
    wire [4:0] _5438;
    wire _5440;
    wire _5435;
    wire _5437;
    wire _5441;
    wire _5444;
    wire [7:0] _5445;
    wire [7:0] _5446;
    wire [7:0] _243;
    reg [7:0] _5434;
    wire _5457;
    wire _5458;
    wire [4:0] _5453;
    wire _5455;
    wire _5450;
    wire _5452;
    wire _5456;
    wire _5459;
    wire [7:0] _5460;
    wire [7:0] _5461;
    wire [7:0] _244;
    reg [7:0] _5449;
    wire _5472;
    wire _5473;
    wire [4:0] _5468;
    wire _5470;
    wire _5465;
    wire _5467;
    wire _5471;
    wire _5474;
    wire [7:0] _5475;
    wire [7:0] _5476;
    wire [7:0] _245;
    reg [7:0] _5464;
    wire [31:0] _5637;
    wire [30:0] _5630;
    wire [31:0] _5632;
    wire _5623;
    wire _5624;
    wire [31:0] _5626;
    wire [30:0] _5620;
    wire [31:0] _5622;
    wire [31:0] _5627;
    wire _5484;
    wire _5485;
    wire [4:0] _5480;
    wire _5482;
    wire _5477;
    wire _5479;
    wire _5483;
    wire _5486;
    wire [7:0] _5487;
    wire [7:0] _5488;
    wire [7:0] _246;
    reg [7:0] _4485;
    wire [5:0] _4486;
    wire [5:0] _5616;
    wire _5617;
    wire _5618;
    wire [9:0] _5611;
    wire _5613;
    wire _5614;
    wire _5496;
    wire _5497;
    wire [4:0] _5492;
    wire _5494;
    wire _5489;
    wire _5491;
    wire _5495;
    wire _5498;
    wire [7:0] _5499;
    wire [7:0] _5500;
    wire [7:0] _247;
    reg [7:0] _1601;
    wire _3718;
    wire _5610;
    wire _5615;
    wire _5619;
    wire [31:0] _5628;
    wire _1572;
    wire _1593;
    wire [31:0] _5629;
    wire _5511;
    wire _5512;
    wire [4:0] _5507;
    wire _5509;
    wire _5504;
    wire _5506;
    wire _5510;
    wire _5513;
    wire [7:0] _5514;
    wire [7:0] _5515;
    wire [7:0] _248;
    reg [7:0] _5503;
    wire [5:0] _5530;
    wire [5:0] _5525;
    wire [5:0] _5526;
    wire [5:0] _5527;
    wire [5:0] _5528;
    wire [5:0] _5519;
    wire [5:0] _5520;
    wire [5:0] _5521;
    wire [5:0] _5522;
    wire [5:0] _5523;
    wire [5:0] _5529;
    wire [5:0] _5531;
    wire [5:0] _5533;
    wire [5:0] _249;
    reg [5:0] g_left_0;
    wire _1640;
    wire _1641;
    wire _3805;
    wire _3804;
    wire _3806;
    wire _3807;
    wire [31:0] _5633;
    wire _1571;
    wire [31:0] _5634;
    wire [31:0] _5635;
    wire _5544;
    wire _5545;
    wire [4:0] _5540;
    wire _5542;
    wire _5537;
    wire _5539;
    wire _5543;
    wire _5546;
    wire [7:0] _5547;
    wire [7:0] _5548;
    wire [7:0] _250;
    reg [7:0] _5536;
    wire _5559;
    wire _5560;
    wire [4:0] _5555;
    wire _5557;
    wire _5552;
    wire _5554;
    wire _5558;
    wire _5561;
    wire [7:0] _5562;
    wire [7:0] _5563;
    wire [7:0] _251;
    reg [7:0] _5551;
    wire _5574;
    wire _5575;
    wire [4:0] _5570;
    wire _5572;
    wire _5567;
    wire _5569;
    wire _5573;
    wire _5576;
    wire [7:0] _5577;
    wire [7:0] _5578;
    wire [7:0] _252;
    reg [7:0] _5566;
    wire _5589;
    wire _5590;
    wire [4:0] _5585;
    wire _5587;
    wire _5582;
    wire _5584;
    wire _5588;
    wire _5591;
    wire [7:0] _5592;
    wire [7:0] _5593;
    wire [7:0] _253;
    reg [7:0] _5581;
    wire [31:0] _5603;
    wire _5600;
    wire _5601;
    wire [31:0] _5604;
    wire [30:0] _5597;
    wire [31:0] _5599;
    wire [31:0] _5605;
    wire [30:0] _5594;
    wire [31:0] _5596;
    wire [31:0] _5606;
    wire [31:0] _5607;
    wire [31:0] _5608;
    wire [31:0] _5609;
    wire [31:0] _5636;
    wire [31:0] _5638;
    wire [31:0] _5640;
    wire [31:0] _254;
    reg [31:0] g_crc_0;
    wire _3811;
    wire _3813;
    wire _4324;
    wire _4325;
    wire _5641;
    wire _5642;
    wire _5644;
    wire _5646;
    wire _255;
    reg g_last_0;
    wire _3427;
    wire _3424;
    wire _3428;
    wire _5648;
    wire _5649;
    wire _5650;
    wire _5652;
    wire _256;
    reg g_prev_0;
    wire _1730;
    wire _1727;
    wire _1731;
    wire _3429;
    wire _3430;
    wire _3431;
    wire [15:0] _5663;
    wire [15:0] _5654;
    wire [15:0] _5655;
    wire [15:0] _5656;
    wire [15:0] _5657;
    wire [15:0] _5658;
    wire [15:0] _5664;
    wire [15:0] _5666;
    wire [15:0] _257;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _1635;
    wire _1642;
    wire [2:0] _5683;
    wire [2:0] _5684;
    wire [2:0] _5702;
    wire [2:0] _5704;
    wire [2:0] _258;
    reg [2:0] g_run_0;
    wire _1569;
    wire _5712;
    wire _5713;
    wire [4:0] _5708;
    wire _5710;
    wire _5705;
    wire _5707;
    wire _5711;
    wire _5714;
    wire [7:0] _5715;
    wire [7:0] _5716;
    wire [7:0] _259;
    reg [7:0] _1560;
    wire [1:0] _1561;
    wire _1563;
    wire _1564;
    wire _1570;
    wire _3313;
    wire _3314;
    wire _3317;
    wire _1553;
    wire _1554;
    reg _1550;
    wire _1551;
    wire _1543;
    wire _1542;
    wire _1541;
    wire _1540;
    wire _1539;
    wire _1538;
    wire _1537;
    wire _1536;
    wire [2:0] _1535;
    reg _1544;
    reg _1547;
    wire _1552;
    wire _1534;
    wire _1555;
    wire _5724;
    wire _5725;
    wire [4:0] _5720;
    wire _5722;
    wire _5717;
    wire _5719;
    wire _5723;
    wire _5726;
    wire [7:0] _5727;
    wire [7:0] _5728;
    wire [7:0] _260;
    reg [7:0] _1493;
    wire _5736;
    wire _5737;
    wire [4:0] _5732;
    wire _5734;
    wire _5729;
    wire _5731;
    wire _5735;
    wire _5738;
    wire [7:0] _5739;
    wire [7:0] _5740;
    wire [7:0] _261;
    reg [7:0] _1490;
    wire [15:0] _1494;
    wire [14:0] _1524;
    wire [15:0] _1525;
    reg [15:0] _1528;
    wire _1630;
    wire _1628;
    wire _1631;
    wire _1632;
    wire _1633;
    wire _1625;
    wire _1624;
    wire _1626;
    wire _1634;
    wire _3318;
    wire _3324;
    wire _5741;
    wire _5742;
    wire _5743;
    wire _5747;
    wire _5256;
    wire _5749;
    wire _5269;
    wire _5267;
    wire _5270;
    wire _5271;
    wire _5751;
    wire _262;
    reg _2147;
    wire _5753;
    wire _263;
    wire _1620;
    wire _5761;
    wire _5762;
    wire [4:0] _5757;
    wire _5759;
    wire _5754;
    wire _5756;
    wire _5760;
    wire _5763;
    wire [7:0] _5764;
    wire [7:0] _5765;
    wire [7:0] _264;
    reg [7:0] _1618;
    wire _1619;
    wire _1621;
    wire _1622;
    wire _1623;
    wire _4368;
    wire _683;
    wire _4367;
    wire _4369;
    wire _4370;
    wire _4372;
    wire [15:0] _5775;
    wire [15:0] _5777;
    wire [15:0] _265;
    reg [15:0] _1486;
    wire _1500;
    wire _1501;
    wire _1483;
    wire _1502;
    wire _1519;
    wire _1521;
    wire _1530;
    wire [1:0] _1477;
    wire _1479;
    wire _1480;
    wire _1481;
    wire _1473;
    reg _1470;
    wire _1463;
    wire _1462;
    wire _1461;
    wire _1460;
    wire _1459;
    wire _1458;
    wire _1457;
    wire _1456;
    wire _5785;
    wire _5786;
    wire [4:0] _5781;
    wire _5783;
    wire _5778;
    wire _5780;
    wire _5784;
    wire _5787;
    wire [7:0] _5788;
    wire [7:0] _5789;
    wire [7:0] _266;
    reg [7:0] _1454;
    wire [2:0] _1455;
    reg _1464;
    reg _1467;
    wire _1471;
    wire _1472;
    wire _1474;
    wire _1482;
    wire _1533;
    wire _1451;
    wire _1556;
    wire _5797;
    wire _5798;
    wire [4:0] _5793;
    wire _5795;
    wire _5790;
    wire _5792;
    wire _5796;
    wire _5799;
    wire [7:0] _5800;
    wire [7:0] _5801;
    wire [7:0] _267;
    reg [7:0] _1448;
    wire _1449;
    wire _1445;
    wire _1450;
    wire _1557;
    wire [1:0] _5863;
    wire _1614;
    wire [1:0] _5865;
    wire _5517;
    wire [1:0] _5872;
    wire _3401;
    wire [1:0] _5879;
    wire _3169;
    wire _3170;
    wire [1:0] _5881;
    wire [1:0] _268;
    reg [1:0] g_mode;
    wire _1476;
    wire _2143;
    wire [1:0] _5882;
    wire [1:0] _269;
    wire _5890;
    wire _5891;
    wire [4:0] _5886;
    wire _5888;
    wire _5883;
    wire _5885;
    wire _5889;
    wire _5892;
    wire [7:0] _5893;
    wire _3540;
    wire _3541;
    wire [7:0] _5894;
    wire [7:0] _270;
    reg [7:0] _1742;
    wire _1743;
    wire _3363;
    wire _3364;
    wire _3366;
    wire _3368;
    wire _3372;
    wire _3373;
    wire _3376;
    wire [1:0] _5908;
    wire [1:0] _5960;
    wire _1908;
    wire [1:0] _5962;
    wire _4825;
    wire [1:0] _5969;
    wire _3362;
    wire [1:0] _5976;
    wire [2:0] _2265;
    wire [2:0] _2264;
    wire [2:0] _2263;
    wire [2:0] _2262;
    reg [2:0] _2266;
    wire _2258;
    wire _2257;
    wire _2256;
    wire _2255;
    reg _2259;
    wire _5895;
    wire _5896;
    wire [2:0] _5898;
    wire [2:0] _271;
    wire _3127;
    wire _3128;
    wire [1:0] _5978;
    wire [1:0] _272;
    reg [1:0] g_mode_0;
    wire _1739;
    wire _1744;
    wire _1851;
    wire _1866;
    wire _1887;
    wire _1900;
    wire _1906;
    wire _1954;
    wire _3120;
    wire _4012;
    wire [5:0] _5981;
    wire _5980;
    wire [5:0] _5982;
    wire [5:0] _5983;
    wire [5:0] _273;
    reg [5:0] _1250;
    wire _3121;
    wire _4013;
    wire _274;
    wire _4048;
    wire _4050;
    wire _5984;
    wire [5:0] _5990;
    reg [5:0] _5993;
    wire [5:0] _275;
    wire _652;
    wire [7:0] _5995;
    wire [1:0] _3289;
    wire [1:0] _3287;
    wire [1:0] _3286;
    wire [1:0] _3285;
    wire [1:0] _3284;
    reg [1:0] _3288;
    wire [1:0] _3290;
    reg [7:0] _6007;
    wire [7:0] _6008;
    wire [7:0] _276;
    reg [7:0] _645;
    wire _646;
    wire [7:0] _6019;
    wire [7:0] _6018;
    wire [7:0] _6017;
    wire [1:0] _6014;
    wire [111:0] _768;
    wire [1:0] _6012;
    wire [111:0] _762;
    wire [1:0] _6011;
    wire [1:0] _6010;
    wire [1:0] _6009;
    reg [1:0] _6013;
    wire [1:0] _6015;
    reg [7:0] _6020;
    wire [7:0] _6021;
    wire [7:0] _277;
    reg [7:0] _640;
    wire _642;
    wire [3:0] _873;
    reg _874;
    wire _876;
    wire [15:0] _868;
    wire _870;
    wire [15:0] _859;
    wire [16:0] _860;
    wire [16:0] _861;
    reg [16:0] _864;
    wire _865;
    wire _866;
    wire [15:0] _855;
    wire _857;
    wire [2:0] _600;
    wire [2:0] _6036;
    wire _6032;
    wire _6033;
    wire _6030;
    wire _6034;
    wire [2:0] _6037;
    wire _6027;
    wire _6028;
    wire _6026;
    wire _6029;
    wire [2:0] _6039;
    wire _6023;
    wire [2:0] _6025;
    wire _6022;
    wire [2:0] _6040;
    wire [2:0] _278;
    reg [2:0] _596;
    wire _598;
    wire [2:0] _601;
    wire _591;
    wire _592;
    wire _590;
    wire _593;
    wire [2:0] _603;
    wire _587;
    wire _588;
    wire [2:0] _604;
    wire _839;
    wire [2:0] _841;
    wire [2:0] _579;
    wire [2:0] _6055;
    wire _6051;
    wire _6052;
    wire _6049;
    wire _6053;
    wire [2:0] _6056;
    wire _6046;
    wire _6047;
    wire _6045;
    wire _6048;
    wire [2:0] _6058;
    wire _6042;
    wire [2:0] _6044;
    wire _6041;
    wire [2:0] _6059;
    wire [2:0] _279;
    reg [2:0] _575;
    wire _577;
    wire [2:0] _580;
    wire _570;
    wire _571;
    wire _569;
    wire _572;
    wire [2:0] _582;
    wire _566;
    wire _567;
    wire [2:0] _583;
    wire _836;
    wire [2:0] _838;
    wire _842;
    wire [2:0] _843;
    wire [2:0] _556;
    wire [2:0] _6074;
    wire _6070;
    wire _6071;
    wire _6068;
    wire _6072;
    wire [2:0] _6075;
    wire _6065;
    wire _6066;
    wire _6064;
    wire _6067;
    wire [2:0] _6077;
    wire _6061;
    wire [2:0] _6063;
    wire _6060;
    wire [2:0] _6078;
    wire [2:0] _280;
    reg [2:0] _552;
    wire _554;
    wire [2:0] _557;
    wire _547;
    wire _548;
    wire _546;
    wire _549;
    wire [2:0] _559;
    wire _543;
    wire _544;
    wire [2:0] _560;
    wire _831;
    wire [2:0] _833;
    wire [2:0] _535;
    wire [2:0] _6093;
    wire _6089;
    wire _6090;
    wire _6087;
    wire _6091;
    wire [2:0] _6094;
    wire _6084;
    wire _6085;
    wire _6083;
    wire _6086;
    wire [2:0] _6096;
    wire _6080;
    wire [2:0] _6082;
    wire _6079;
    wire [2:0] _6097;
    wire [2:0] _281;
    reg [2:0] _531;
    wire _533;
    wire [2:0] _536;
    wire _526;
    wire _527;
    wire _525;
    wire _528;
    wire [2:0] _538;
    wire _522;
    wire _523;
    wire [2:0] _539;
    wire _828;
    wire [2:0] _830;
    wire _834;
    wire [2:0] _835;
    wire _844;
    wire [2:0] _845;
    wire [2:0] _510;
    wire [2:0] _6112;
    wire _6108;
    wire _6109;
    wire _6106;
    wire _6110;
    wire [2:0] _6113;
    wire _6103;
    wire _6104;
    wire _6102;
    wire _6105;
    wire [2:0] _6115;
    wire _6099;
    wire [2:0] _6101;
    wire _6098;
    wire [2:0] _6116;
    wire [2:0] _282;
    reg [2:0] _506;
    wire _508;
    wire [2:0] _511;
    wire _501;
    wire _502;
    wire _500;
    wire _503;
    wire [2:0] _513;
    wire _497;
    wire _498;
    wire [2:0] _514;
    wire _821;
    wire [2:0] _823;
    wire [2:0] _489;
    wire [2:0] _6131;
    wire _6127;
    wire _6128;
    wire _6125;
    wire _6129;
    wire [2:0] _6132;
    wire _6122;
    wire _6123;
    wire _6121;
    wire _6124;
    wire [2:0] _6134;
    wire _6118;
    wire [2:0] _6120;
    wire _6117;
    wire [2:0] _6135;
    wire [2:0] _283;
    reg [2:0] _485;
    wire _487;
    wire [2:0] _490;
    wire _480;
    wire _481;
    wire _479;
    wire _482;
    wire [2:0] _492;
    wire _476;
    wire _477;
    wire [2:0] _493;
    wire _818;
    wire [2:0] _820;
    wire _824;
    wire [2:0] _825;
    wire [2:0] _466;
    wire [2:0] _6150;
    wire _6146;
    wire _6147;
    wire _6144;
    wire _6148;
    wire [2:0] _6151;
    wire _6141;
    wire _6142;
    wire _6140;
    wire _6143;
    wire [2:0] _6153;
    wire _6137;
    wire [2:0] _6139;
    wire _6136;
    wire [2:0] _6154;
    wire [2:0] _284;
    reg [2:0] _462;
    wire _464;
    wire [2:0] _467;
    wire _457;
    wire _458;
    wire _456;
    wire _459;
    wire [2:0] _469;
    wire _453;
    wire _454;
    wire [2:0] _470;
    wire _813;
    wire [2:0] _815;
    wire [2:0] _445;
    wire [2:0] _6169;
    wire _6165;
    wire _6166;
    wire _6163;
    wire _6167;
    wire [2:0] _6170;
    wire _6160;
    wire _6161;
    wire _6159;
    wire _6162;
    wire [2:0] _6172;
    wire _6156;
    wire [2:0] _6158;
    wire _6155;
    wire [2:0] _6173;
    wire [2:0] _285;
    reg [2:0] _441;
    wire _443;
    wire [2:0] _446;
    wire _436;
    wire _437;
    wire _435;
    wire _438;
    wire [2:0] _448;
    wire _432;
    wire _433;
    wire [2:0] _449;
    wire [7:0] _809;
    wire _810;
    wire [2:0] _812;
    wire _816;
    wire [2:0] _817;
    wire _826;
    wire [2:0] _827;
    wire _846;
    wire [2:0] _847;
    wire [16:0] _848;
    wire _6176;
    wire [127:0] _6177;
    wire _6174;
    wire [127:0] _6178;
    wire [127:0] _286;
    reg [127:0] _354;
    wire _421;
    wire _422;
    wire [127:0] _423;
    wire _6181;
    wire [127:0] _6182;
    wire _6179;
    wire [127:0] _6183;
    wire [127:0] _287;
    reg [127:0] _351;
    wire _417;
    wire _418;
    wire [127:0] _419;
    wire _6186;
    wire [127:0] _6187;
    wire _6184;
    wire [127:0] _6188;
    wire [127:0] _288;
    reg [127:0] _348;
    wire _413;
    wire _414;
    wire [127:0] _415;
    wire _409;
    wire _410;
    wire [127:0] _411;
    wire [511:0] _424;
    wire [111:0] _805;
    wire [15:0] _806;
    wire [16:0] _807;
    wire [16:0] _849;
    reg [16:0] _852;
    wire [16:0] _804;
    wire _853;
    wire _854;
    wire _858;
    wire _867;
    wire [15:0] _6216;
    wire _6212;
    wire _6213;
    wire _6214;
    wire [15:0] _6217;
    wire _6196;
    wire _6197;
    wire [15:0] _6219;
    wire [15:0] _6221;
    wire [15:0] _289;
    reg [15:0] _397;
    wire [15:0] _6233;
    wire _6229;
    wire _6230;
    wire [8:0] _6208;
    wire _6209;
    wire [5:0] _6206;
    wire [5:0] _6205;
    wire _6207;
    wire [8:0] _6200;
    wire [8:0] _6222;
    wire [8:0] _6223;
    wire [8:0] _6225;
    wire [8:0] _290;
    reg [8:0] _6201;
    wire [2:0] _6202;
    wire _6204;
    wire [1:0] _6198;
    reg _6210;
    wire _6231;
    wire [15:0] _6234;
    wire _6226;
    wire _6227;
    wire [15:0] _6236;
    wire [15:0] _6238;
    wire [15:0] _291;
    reg [15:0] _394;
    wire [1:0] _800;
    reg [15:0] _801;
    wire _803;
    wire _871;
    reg [7:0] _379;
    wire [7:0] f_chg_now;
    wire _6240;
    wire [7:0] _6242;
    wire _6239;
    wire [7:0] _6243;
    wire [7:0] _6245;
    wire [7:0] _292;
    reg [7:0] _376;
    wire [7:0] f_changed_all;
    wire [7:0] _794;
    wire _796;
    wire _797;
    wire [7:0] f_chgmask1;
    wire _793;
    wire _798;
    wire [7:0] _787;
    wire [7:0] _785;
    wire [7:0] _294;
    reg [7:0] _360;
    reg [7:0] _363;
    wire [7:0] _786;
    wire [7:0] _788;
    wire _790;
    wire [111:0] _756;
    wire f_valid1;
    wire _791;
    wire _799;
    wire _872;
    wire _877;
    wire _916;
    wire _917;
    wire _921;
    wire f_fire1;
    wire [1:0] _1065;
    wire [1:0] f_winner;
    reg [2:0] _6193;
    wire [2:0] _6195;
    wire _6246;
    wire _2226;
    wire f_in_fetch;
    wire _2227;
    wire _2228;
    wire _6247;
    wire [15:0] _6256;
    wire [15:0] _6258;
    wire [15:0] _295;
    reg [15:0] _391;
    wire [1:0] _2437;
    reg [15:0] _2438;
    wire [15:0] _2436;
    wire _2439;
    wire [63:0] _751;
    wire _2434;
    wire _2432;
    wire _2433;
    wire _2435;
    wire _2440;
    wire _2445;
    wire _2467;
    wire f_viol_now;
    wire [2:0] _6264;
    wire [2:0] _6267;
    wire _6260;
    wire [2:0] _6268;
    wire _6259;
    wire [2:0] _6271;
    wire [2:0] _6273;
    wire [2:0] _296;
    reg [2:0] f_beat;
    wire _6276;
    wire [127:0] _6277;
    wire _6274;
    wire [127:0] _6278;
    wire [127:0] _297;
    reg [127:0] _345;
    wire [511:0] _355;
    wire [111:0] _356;
    wire f_valid0;
    wire _370;
    wire _387;
    wire _636;
    wire _696;
    wire _740;
    wire f_in_eval;
    wire _741;
    wire _750;
    wire f_fire0;
    wire _1151;
    wire _1152;
    wire _1247;
    wire [1:0] _6542;
    wire _6527;
    wire [1:0] _6529;
    wire _6525;
    wire [1:0] _6543;
    wire _6524;
    wire [1:0] _6546;
    wire _6281;
    wire _6280;
    wire _6282;
    wire _6283;
    wire _298;
    reg _2224;
    wire [1:0] _6548;
    wire [5:0] _6286;
    wire _6285;
    wire [5:0] _6287;
    wire [5:0] _6288;
    wire [5:0] _299;
    reg [5:0] _2217;
    wire [6:0] _2218;
    wire _2219;
    wire [5:0] _6291;
    wire _6290;
    wire [5:0] _6292;
    wire [5:0] _6293;
    wire [5:0] _300;
    reg [5:0] _2212;
    wire gnd;
    wire [6:0] _2213;
    wire _2214;
    wire _2220;
    wire [7:0] _6300;
    wire [7:0] _6301;
    wire [7:0] _301;
    reg [7:0] _6296;
    wire [7:0] _6308;
    wire [7:0] _6309;
    wire [7:0] _302;
    reg [7:0] _6304;
    wire [7:0] _6316;
    wire [7:0] _6317;
    wire [7:0] _303;
    reg [7:0] _6312;
    wire [7:0] _6324;
    wire [7:0] _6325;
    wire [7:0] _304;
    reg [7:0] _6320;
    wire [31:0] _6513;
    wire [31:0] _6511;
    wire [31:0] _6440;
    wire [30:0] _6438;
    wire [31:0] _6439;
    wire [31:0] _6441;
    wire [30:0] _6435;
    wire [31:0] _6436;
    wire [30:0] _6428;
    wire [31:0] _6429;
    wire [31:0] _6431;
    wire [30:0] _6425;
    wire [31:0] _6426;
    wire [30:0] _6418;
    wire [31:0] _6419;
    wire [31:0] _6421;
    wire [30:0] _6415;
    wire [31:0] _6416;
    wire [30:0] _6408;
    wire [31:0] _6409;
    wire [31:0] _6411;
    wire [30:0] _6405;
    wire [31:0] _6406;
    wire [30:0] _6398;
    wire [31:0] _6399;
    wire [31:0] _6401;
    wire [30:0] _6395;
    wire [31:0] _6396;
    wire [30:0] _6388;
    wire [31:0] _6389;
    wire [31:0] _6391;
    wire [30:0] _6385;
    wire [31:0] _6386;
    wire [30:0] _6378;
    wire [31:0] _6379;
    wire [31:0] _6381;
    wire [30:0] _6375;
    wire [31:0] _6376;
    wire [30:0] _6368;
    wire [31:0] _6369;
    wire [31:0] _6371;
    wire [30:0] _6365;
    wire [31:0] _6366;
    wire [7:0] _6359;
    wire [7:0] _6358;
    wire [7:0] _6357;
    wire [7:0] _6356;
    wire [7:0] _6355;
    wire [7:0] _6354;
    wire [7:0] _6353;
    wire [7:0] _6352;
    wire [7:0] _6351;
    wire [7:0] _6350;
    wire [7:0] _6349;
    wire [7:0] _6348;
    wire [7:0] _6347;
    wire [7:0] _6346;
    wire [7:0] _6345;
    wire [127:0] _306;
    wire [7:0] _6344;
    wire [12:0] _6341;
    wire [12:0] _6342;
    wire [3:0] _6343;
    reg [7:0] _6360;
    wire [31:0] _6361;
    wire _6338;
    wire _6339;
    wire [31:0] _6443;
    wire [31:0] _6336;
    wire [31:0] _6444;
    wire [31:0] _307;
    reg [31:0] _6334;
    wire [31:0] _6362;
    wire _6363;
    wire [31:0] _6372;
    wire _6373;
    wire [31:0] _6382;
    wire _6383;
    wire [31:0] _6392;
    wire _6393;
    wire [31:0] _6402;
    wire _6403;
    wire [31:0] _6412;
    wire _6413;
    wire [31:0] _6422;
    wire _6423;
    wire [31:0] _6432;
    wire _6433;
    wire [31:0] _6442;
    wire [31:0] _6512;
    wire f_sw_match;
    wire _6515;
    wire _6517;
    wire _1678;
    wire _1677;
    wire f_store_we;
    wire _6505;
    wire _6506;
    wire _6508;
    wire _6510;
    wire [6:0] _1428;
    wire _6457;
    wire [6:0] _6451;
    wire [6:0] _6452;
    wire [6:0] _6453;
    wire [6:0] _308;
    reg [6:0] _6447;
    wire _6455;
    wire _6458;
    wire [6:0] _6460;
    wire [6:0] _6461;
    wire [6:0] _309;
    reg [6:0] _1429;
    wire [12:0] _1431;
    wire [12:0] _6465;
    wire [12:0] _6463;
    wire [12:0] _6466;
    wire [12:0] _310;
    reg [12:0] f_sw_cnt;
    wire f_sw_last;
    wire _6501;
    wire [3:0] _6448;
    wire _6450;
    wire _6469;
    wire _6470;
    wire _311;
    reg _3466;
    wire f_spec_we;
    wire [3:0] _6297;
    wire _6299;
    wire _6473;
    wire [3:0] _6305;
    wire _6307;
    wire _6475;
    wire [3:0] _6313;
    wire _6315;
    wire _6477;
    wire [3:0] _6321;
    wire _6323;
    wire _6479;
    wire _3344;
    wire _3341;
    wire _3342;
    wire _3339;
    wire _3340;
    wire _3343;
    wire _3345;
    wire _6480;
    wire _312;
    reg _6495;
    wire [3:0] _2176;
    wire _2178;
    wire _6483;
    wire _1402;
    wire _1403;
    wire _6484;
    wire _313;
    reg _1676;
    wire _6492;
    wire _6496;
    wire _6497;
    wire _6498;
    wire _6503;
    wire _6330;
    wire _6487;
    wire _6486;
    wire _6488;
    wire _6489;
    wire _314;
    reg _6328;
    wire _6329;
    wire _6331;
    wire _6491;
    wire _6504;
    wire _315;
    reg f_sweeping;
    wire _6518;
    wire _316;
    reg f_image_valid;
    wire _6521;
    wire [3:0] _3258;
    wire _6520;
    wire _6522;
    wire _3254;
    wire _3255;
    wire _3251;
    wire _3252;
    wire _3249;
    wire _1299;
    wire _1294;
    wire _1300;
    wire _3250;
    wire _3253;
    wire _3256;
    wire _6523;
    wire _317;
    reg _2205;
    wire _2209;
    wire _2221;
    wire [1:0] _6550;
    wire [1:0] _318;
    reg [1:0] _340;
    wire _1367;
    wire _2427;
    wire _319;
    wire [7:0] _6614;
    wire [3:0] _6611;
    reg [7:0] _6632;
    wire _6610;
    wire [7:0] _6649;
    wire [12:0] _6569;
    wire [15:0] _6571;
    wire [15:0] _6568;
    wire [2:0] _6563;
    wire _6565;
    wire _6562;
    wire _6566;
    wire [15:0] _6572;
    wire [7:0] _6558;
    wire [15:0] _6559;
    wire [7:0] _6555;
    wire [15:0] _6556;
    wire _6554;
    wire [15:0] _6557;
    wire _6552;
    wire [15:0] _6560;
    wire [15:0] _6573;
    wire [15:0] _6574;
    wire [15:0] _320;
    reg [15:0] _1387;
    wire _6609;
    wire [7:0] _6666;
    wire [2:0] _1301;
    reg [7:0] _6690;
    wire _322;
    reg _1313;
    reg _1316;
    wire [6:0] _6575;
    wire [6:0] _6576;
    wire [6:0] _323;
    reg [6:0] _1310;
    wire [7:0] _1317;
    wire _6582;
    wire [7:0] _6583;
    wire [7:0] _6584;
    wire [7:0] _6586;
    wire [7:0] _324;
    reg [7:0] _1297;
    wire _1298;
    wire [1:0] _6591;
    wire _6588;
    wire _6589;
    wire [1:0] _6592;
    wire _1287;
    wire _1288;
    wire [1:0] _6593;
    wire [1:0] _6595;
    wire [1:0] _325;
    reg [1:0] _1291;
    wire _1293;
    wire _6607;
    wire [7:0] _6691;
    wire [6:0] _6604;
    wire [7:0] _6606;
    wire [2:0] _6597;
    wire _1281;
    wire _1277;
    wire _1282;
    wire [2:0] _6598;
    wire [2:0] _6600;
    wire [2:0] _326;
    reg [2:0] _1285;
    wire _3449;
    wire [7:0] _6692;
    reg _1280;
    wire _328;
    reg _1273;
    reg _1276;
    wire _3442;
    wire _3443;
    wire _3444;
    wire [7:0] _6693;
    wire _6579;
    reg _6578;
    wire _6580;
    wire [7:0] _6697;
    wire [7:0] _329;
    reg [7:0] _6603;
    wire _6698;
    wire vdd;
    wire _331;
    wire _333;
    wire _335;
    reg _1267;
    reg _1269;
    wire _1270;
    wire _6699;
    assign _1357 = _55[11:0];
    assign _1354 = _1347 < _1344;
    assign _1355 = _1329 & _1354;
    assign _1356 = _1355 ? _1344 : _1347;
    assign _1358 = _1356 < _1357;
    assign _1359 = _1358 ? _1357 : _1356;
    assign _1360 = _1340 ? _1356 : _1359;
    assign _1346 = 12'b000000000000;
    assign _1144 = 12'b111111111111;
    assign _1141 = _1139[11:0];
    assign _1138 = 13'b0000000000000;
    assign _1135 = 10'b0000000000;
    assign _1136 = { _1135,
                     _1132 };
    assign _1137 = _1128 - _1136;
    assign _1131 = 3'b000;
    always @* begin
        case (f_winner)
        0:
            _1111 <= _710;
        1:
            _1111 <= _886;
        2:
            _1111 <= _1024;
        default:
            _1111 <= _1110;
        endcase
    end
    assign _1 = _1111;
    always @(posedge _333) begin
        if (_331)
            _1132 <= _1131;
        else
            _1132 <= _1;
    end
    assign _1133 = { _1135,
                     _1132 };
    assign _1118 = 13'b1111111111111;
    assign _1117 = _1115[12:0];
    assign _1112 = 16'b0001111111111111;
    assign _1116 = _1112 < _1115;
    assign _1119 = _1116 ? _1118 : _1117;
    assign _2 = _1119;
    always @(posedge _333) begin
        if (_331)
            _1128 <= _1138;
        else
            _1128 <= _2;
    end
    assign _1134 = _1128 < _1133;
    assign _1139 = _1134 ? _1138 : _1137;
    assign _1125 = 13'b0111111111111;
    assign _1140 = _1125 < _1139;
    assign _1143 = _1140 ? _1144 : _1141;
    assign _1123 = 1'b0;
    assign _1120 = 16'b1111111111111111;
    assign _1121 = _1115 == _1120;
    assign _3 = _1121;
    always @(posedge _333) begin
        if (_331)
            _1124 <= _1123;
        else
            _1124 <= _3;
    end
    assign _1145 = _1124 ? _1144 : _1143;
    assign _4 = _1145;
    always @(posedge _333) begin
        if (_331)
            _1347 <= _1346;
        else
            _1347 <= _4;
    end
    assign _1148 = _1115[11:0];
    always @* begin
        case (f_winner)
        0:
            _1114 <= _388;
        1:
            _1114 <= _800;
        2:
            _1114 <= _938;
        default:
            _1114 <= _1113;
        endcase
    end
    always @* begin
        case (_1114)
        0:
            _1115 <= _391;
        1:
            _1115 <= _394;
        2:
            _1115 <= _397;
        default:
            _1115 <= _397;
        endcase
    end
    assign _1146 = 16'b0000111111111111;
    assign _1147 = _1146 < _1115;
    assign _1150 = _1147 ? _1144 : _1148;
    assign _5 = _1150;
    always @(posedge _333) begin
        if (_331)
            _1344 <= _1346;
        else
            _1344 <= _5;
    end
    assign _1348 = _1344 < _1347;
    assign _1349 = _1329 & _1348;
    assign _1350 = _1349 ? _1344 : _1347;
    assign _1341 = _55[23:12];
    assign _1351 = _1341 < _1350;
    assign _1352 = _1351 ? _1341 : _1350;
    assign _1339 = 8'b00000000;
    assign _1340 = _1324 == _1339;
    assign _1353 = _1340 ? _1350 : _1352;
    assign _1337 = 8'b11111111;
    assign _1336 = _1334[7:0];
    assign _1331 = 2'b10;
    assign _1330 = 2'b01;
    assign _1264 = _1260 == _1263;
    assign _1256 = _1252 & _1255;
    assign _1265 = _1256 & _1264;
    assign _6 = _1265;
    always @(posedge _333) begin
        if (_331)
            _1329 <= _1123;
        else
            _1329 <= _6;
    end
    assign _1332 = _1329 ? _1331 : _1330;
    assign _1326 = 7'b0000000;
    assign _1333 = { _1326,
                     _1332 };
    assign _1324 = _55[31:24];
    assign _1325 = { gnd,
                     _1324 };
    assign _1334 = _1325 + _1333;
    assign _1335 = _1334[8:8];
    assign _1338 = _1335 ? _1337 : _1336;
    assign _1361 = { _1338,
                     _1353,
                     _1360 };
    assign _1306 = 32'b00000000000000000000000000000000;
    assign _1318 = _1307[31:8];
    assign _1319 = { _1317,
                     _1318 };
    assign _1320 = _1304 ? _1319 : _1307;
    assign _7 = _1320;
    always @(posedge _333) begin
        if (_331)
            _1307 <= _1306;
        else
            _1307 <= _7;
    end
    assign _1362 = _1323 ? _1361 : _1307;
    assign _1378 = _1323 | f_host_cov_we;
    assign _1376 = ~ f_sweeping;
    assign _1371 = ~ _1255;
    assign _1369 = ~ _1323;
    assign _1368 = _1365 & _1367;
    assign _1370 = _1368 & _1369;
    assign _1372 = _1370 & _1371;
    assign f_host_cov_we = _1372 & _1376;
    assign _1380 = ~ f_host_cov_we;
    assign _1379 = ~ _1323;
    assign _1381 = _1379 & _1380;
    assign _11 = _1263;
    always @(posedge _333) begin
        if (_331)
            _1399 <= _1339;
        else
            _1399 <= _11;
    end
    assign _1391 = _1387[9:2];
    assign _1392 = _1390 ? _1391 : _1384;
    assign _1393 = _1304 ? _1392 : _1384;
    assign _12 = _1393;
    always @(posedge _333) begin
        if (_331)
            _1384 <= _1339;
        else
            _1384 <= _12;
    end
    assign _1394 = _1387[9:2];
    assign _1395 = _1365 ? _1384 : _1394;
    assign _1396 = _1255 ? _1263 : _1395;
    assign _1400 = _1323 ? _1399 : _1396;
    assign _1405 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    assign _1407 = _1406[127:8];
    assign _1408 = { _1317,
                     _1407 };
    assign _1409 = _1403 ? _1408 : _1406;
    assign _14 = _1409;
    always @(posedge _333) begin
        if (_331)
            _1406 <= _1405;
        else
            _1406 <= _14;
    end
    assign _2102 = _306[7:0];
    assign _2100 = 4'b0000;
    assign _2099 = _2022[3:0];
    assign _2101 = _2099 == _2100;
    assign _2103 = _2101 ? _2027 : _2102;
    assign _2097 = _306[15:8];
    assign _2095 = 4'b0001;
    assign _2094 = _2022[3:0];
    assign _2096 = _2094 == _2095;
    assign _2098 = _2096 ? _2027 : _2097;
    assign _2092 = _306[23:16];
    assign _2090 = 4'b0010;
    assign _2089 = _2022[3:0];
    assign _2091 = _2089 == _2090;
    assign _2093 = _2091 ? _2027 : _2092;
    assign _2087 = _306[31:24];
    assign _2085 = 4'b0011;
    assign _2084 = _2022[3:0];
    assign _2086 = _2084 == _2085;
    assign _2088 = _2086 ? _2027 : _2087;
    assign _2082 = _306[39:32];
    assign _2080 = 4'b0100;
    assign _2079 = _2022[3:0];
    assign _2081 = _2079 == _2080;
    assign _2083 = _2081 ? _2027 : _2082;
    assign _2077 = _306[47:40];
    assign _2075 = 4'b0101;
    assign _2074 = _2022[3:0];
    assign _2076 = _2074 == _2075;
    assign _2078 = _2076 ? _2027 : _2077;
    assign _2072 = _306[55:48];
    assign _2070 = 4'b0110;
    assign _2069 = _2022[3:0];
    assign _2071 = _2069 == _2070;
    assign _2073 = _2071 ? _2027 : _2072;
    assign _2067 = _306[63:56];
    assign _2065 = 4'b0111;
    assign _2064 = _2022[3:0];
    assign _2066 = _2064 == _2065;
    assign _2068 = _2066 ? _2027 : _2067;
    assign _2062 = _306[71:64];
    assign _2060 = 4'b1000;
    assign _2059 = _2022[3:0];
    assign _2061 = _2059 == _2060;
    assign _2063 = _2061 ? _2027 : _2062;
    assign _2057 = _306[79:72];
    assign _2055 = 4'b1001;
    assign _2054 = _2022[3:0];
    assign _2056 = _2054 == _2055;
    assign _2058 = _2056 ? _2027 : _2057;
    assign _2052 = _306[87:80];
    assign _2050 = 4'b1010;
    assign _2049 = _2022[3:0];
    assign _2051 = _2049 == _2050;
    assign _2053 = _2051 ? _2027 : _2052;
    assign _2047 = _306[95:88];
    assign _2045 = 4'b1011;
    assign _2044 = _2022[3:0];
    assign _2046 = _2044 == _2045;
    assign _2048 = _2046 ? _2027 : _2047;
    assign _2042 = _306[103:96];
    assign _2040 = 4'b1100;
    assign _2039 = _2022[3:0];
    assign _2041 = _2039 == _2040;
    assign _2043 = _2041 ? _2027 : _2042;
    assign _2037 = _306[111:104];
    assign _2035 = 4'b1101;
    assign _2034 = _2022[3:0];
    assign _2036 = _2034 == _2035;
    assign _2038 = _2036 ? _2027 : _2037;
    assign _2032 = _306[119:112];
    assign _2030 = 4'b1110;
    assign _2029 = _2022[3:0];
    assign _2031 = _2029 == _2030;
    assign _2033 = _2031 ? _2027 : _2032;
    assign _1416 = _1412 ? _1317 : _1415;
    assign _15 = _1416;
    always @(posedge _333) begin
        if (_331)
            _1415 <= _1339;
        else
            _1415 <= _15;
    end
    assign _1443 = _1439 ? _1415 : _1442;
    assign _16 = _1443;
    always @(posedge _333) begin
        if (_331)
            _1442 <= _1339;
        else
            _1442 <= _16;
    end
    assign _1737 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _17 = _1737;
    always @(posedge _333) begin
        if (_331)
            f_pkt_wd1 <= _1339;
        else
            f_pkt_wd1 <= _17;
    end
    assign _2012 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _18 = _2012;
    always @(posedge _333) begin
        if (_331)
            f_pkt_wd0 <= _1339;
        else
            f_pkt_wd0 <= _18;
    end
    always @* begin
        case (_1685)
        0:
            _2027 <= f_pkt_wd0;
        1:
            _2027 <= f_pkt_wd1;
        2:
            _2027 <= _1442;
        default:
            _2027 <= _1442;
        endcase
    end
    assign _2026 = _306[127:120];
    assign _2024 = 4'b1111;
    assign _2023 = _2022[3:0];
    assign _2025 = _2023 == _2024;
    assign _2028 = _2025 ? _2027 : _2026;
    assign _2104 = { _2028,
                     _2033,
                     _2038,
                     _2043,
                     _2048,
                     _2053,
                     _2058,
                     _2063,
                     _2068,
                     _2073,
                     _2078,
                     _2083,
                     _2088,
                     _2093,
                     _2098,
                     _2103 };
    assign _2105 = f_store_we ? _1406 : _2104;
    assign _2106 = f_store_we | f_rmw_go;
    assign _2160 = f_pkt_g0 | f_pkt_g1;
    assign _2171 = _2160 | f_pkt_gh;
    assign _2107 = f_fetch_rd | f_sweeping;
    assign _2172 = _2107 | _2171;
    assign _2200 = f_beat[1:0];
    assign _2201 = { _1259,
                     _2200 };
    assign _2198 = f_sw_cnt[11:4];
    assign _2179 = _1387[11:4];
    assign _2180 = _2178 ? _2179 : _2175;
    assign _2181 = _1403 ? _2180 : _2175;
    assign _22 = _2181;
    always @(posedge _333) begin
        if (_331)
            _2175 <= _1339;
        else
            _2175 <= _22;
    end
    always @* begin
        case (_1685)
        0:
            _2022 <= f_pkt_wa0;
        1:
            _2022 <= f_pkt_wa1;
        2:
            _2022 <= _2021;
        default:
            _2022 <= _2021;
        endcase
    end
    assign _2189 = f_pkt_addr0[11:0];
    assign _2182 = f_pkt_addr0[11:0];
    assign _2183 = f_pkt_acc0 ? _2182 : f_pkt_wa0;
    assign _23 = _2183;
    always @(posedge _333) begin
        if (_331)
            f_pkt_wa0 <= _1346;
        else
            f_pkt_wa0 <= _23;
    end
    assign _2190 = f_pkt_tx_req0 ? _2189 : f_pkt_wa0;
    assign _2186 = f_pkt_addr1[11:0];
    assign _2184 = f_pkt_addr1[11:0];
    assign _2185 = f_pkt_acc1 ? _2184 : f_pkt_wa1;
    assign _24 = _2185;
    always @(posedge _333) begin
        if (_331)
            f_pkt_wa1 <= _1346;
        else
            f_pkt_wa1 <= _24;
    end
    assign _2187 = f_pkt_tx_req1 ? _2186 : f_pkt_wa1;
    assign _2188 = f_pkt_g1 ? _2187 : _2021;
    assign _2191 = f_pkt_g0 ? _2190 : _2188;
    assign _2192 = f_rmw_go ? _2022 : _2191;
    assign _2193 = _2192[11:4];
    assign _2194 = f_store_we ? _2175 : _2193;
    assign _2199 = f_sweeping ? _2198 : _2194;
    assign _2202 = f_fetch_rd ? _2201 : _2199;
    assign _2386 = _2295 & _2385;
    assign _2387 = ~ _2386;
    assign _2250 = _751[23:16];
    assign _2248 = _768[86:79];
    assign _2247 = _762[86:79];
    assign _2246 = _756[86:79];
    assign _2245 = _356[86:79];
    always @* begin
        case (f_winner)
        0:
            _2249 <= _2245;
        1:
            _2249 <= _2246;
        2:
            _2249 <= _2247;
        default:
            _2249 <= _2248;
        endcase
    end
    assign _2251 = _2227 ? _2250 : _2249;
    assign _2252 = _2251 & _2242;
    assign _2243 = ~ _2242;
    assign _2244 = f_poe & _2243;
    assign _2253 = _2244 | _2252;
    assign _2287 = _2253 | _2286;
    assign _2288 = _2232 ? _2287 : f_poe;
    assign _2290 = _2224 ? _1339 : _2288;
    assign _2292 = _2221 ? _1339 : _2290;
    assign _26 = _2292;
    always @(posedge _333) begin
        if (_331)
            f_poe <= _1339;
        else
            f_poe <= _26;
    end
    assign _2388 = f_poe & _2387;
    assign _2413 = ~ _2295;
    assign _2383 = f_lane1_out & _2377;
    assign _2382 = ~ f_lane1_out;
    assign _2380 = ~ f_lane0_out;
    assign _2381 = _2380 & _2377;
    assign _2379 = f_lane0_out & _2377;
    assign _2378 = ~ f_lane0_out;
    assign _2377 = f_pout[0:0];
    assign _2376 = _2305[2:0];
    always @* begin
        case (_2376)
        0:
            _2384 <= _2377;
        1:
            _2384 <= f_lane0_out;
        2:
            _2384 <= _2378;
        3:
            _2384 <= _2379;
        4:
            _2384 <= _2381;
        5:
            _2384 <= f_lane1_out;
        6:
            _2384 <= _2382;
        default:
            _2384 <= _2383;
        endcase
    end
    assign _2374 = f_lane1_out & _2368;
    assign _2373 = ~ f_lane1_out;
    assign _2371 = ~ f_lane0_out;
    assign _2372 = _2371 & _2368;
    assign _2370 = f_lane0_out & _2368;
    assign _2369 = ~ f_lane0_out;
    assign _2368 = f_pout[1:1];
    assign _2367 = _2305[5:3];
    always @* begin
        case (_2367)
        0:
            _2375 <= _2368;
        1:
            _2375 <= f_lane0_out;
        2:
            _2375 <= _2369;
        3:
            _2375 <= _2370;
        4:
            _2375 <= _2372;
        5:
            _2375 <= f_lane1_out;
        6:
            _2375 <= _2373;
        default:
            _2375 <= _2374;
        endcase
    end
    assign _2365 = f_lane1_out & _2359;
    assign _2364 = ~ f_lane1_out;
    assign _2362 = ~ f_lane0_out;
    assign _2363 = _2362 & _2359;
    assign _2361 = f_lane0_out & _2359;
    assign _2360 = ~ f_lane0_out;
    assign _2359 = f_pout[2:2];
    assign _2358 = _2305[8:6];
    always @* begin
        case (_2358)
        0:
            _2366 <= _2359;
        1:
            _2366 <= f_lane0_out;
        2:
            _2366 <= _2360;
        3:
            _2366 <= _2361;
        4:
            _2366 <= _2363;
        5:
            _2366 <= f_lane1_out;
        6:
            _2366 <= _2364;
        default:
            _2366 <= _2365;
        endcase
    end
    assign _2356 = f_lane1_out & _2350;
    assign _2355 = ~ f_lane1_out;
    assign _2353 = ~ f_lane0_out;
    assign _2354 = _2353 & _2350;
    assign _2352 = f_lane0_out & _2350;
    assign _2351 = ~ f_lane0_out;
    assign _2350 = f_pout[3:3];
    assign _2349 = _2305[11:9];
    always @* begin
        case (_2349)
        0:
            _2357 <= _2350;
        1:
            _2357 <= f_lane0_out;
        2:
            _2357 <= _2351;
        3:
            _2357 <= _2352;
        4:
            _2357 <= _2354;
        5:
            _2357 <= f_lane1_out;
        6:
            _2357 <= _2355;
        default:
            _2357 <= _2356;
        endcase
    end
    assign _2347 = f_lane1_out & _2341;
    assign _2346 = ~ f_lane1_out;
    assign _2344 = ~ f_lane0_out;
    assign _2345 = _2344 & _2341;
    assign _2343 = f_lane0_out & _2341;
    assign _2342 = ~ f_lane0_out;
    assign _2341 = f_pout[4:4];
    assign _2340 = _2305[14:12];
    always @* begin
        case (_2340)
        0:
            _2348 <= _2341;
        1:
            _2348 <= f_lane0_out;
        2:
            _2348 <= _2342;
        3:
            _2348 <= _2343;
        4:
            _2348 <= _2345;
        5:
            _2348 <= f_lane1_out;
        6:
            _2348 <= _2346;
        default:
            _2348 <= _2347;
        endcase
    end
    assign _2338 = f_lane1_out & _2332;
    assign _2337 = ~ f_lane1_out;
    assign _2335 = ~ f_lane0_out;
    assign _2336 = _2335 & _2332;
    assign _2334 = f_lane0_out & _2332;
    assign _2333 = ~ f_lane0_out;
    assign _2332 = f_pout[5:5];
    assign _2331 = _2305[17:15];
    always @* begin
        case (_2331)
        0:
            _2339 <= _2332;
        1:
            _2339 <= f_lane0_out;
        2:
            _2339 <= _2333;
        3:
            _2339 <= _2334;
        4:
            _2339 <= _2336;
        5:
            _2339 <= f_lane1_out;
        6:
            _2339 <= _2337;
        default:
            _2339 <= _2338;
        endcase
    end
    assign _2329 = f_lane1_out & _2323;
    assign _2328 = ~ f_lane1_out;
    assign _2326 = ~ f_lane0_out;
    assign _2327 = _2326 & _2323;
    assign _2325 = f_lane0_out & _2323;
    assign _2324 = ~ f_lane0_out;
    assign _2323 = f_pout[6:6];
    assign _2322 = _2305[20:18];
    always @* begin
        case (_2322)
        0:
            _2330 <= _2323;
        1:
            _2330 <= f_lane0_out;
        2:
            _2330 <= _2324;
        3:
            _2330 <= _2325;
        4:
            _2330 <= _2327;
        5:
            _2330 <= f_lane1_out;
        6:
            _2330 <= _2328;
        default:
            _2330 <= _2329;
        endcase
    end
    assign _2320 = f_lane1_out & _2310;
    assign _2319 = ~ f_lane1_out;
    assign _2315 = ~ f_lane0_out;
    assign _2316 = _2315 & _2310;
    assign _2314 = f_lane0_out & _2310;
    assign _2313 = ~ f_lane0_out;
    assign _2405 = { _2403,
                     _2402 };
    assign _2402 = _645[0:0];
    assign _2403 = { _2402,
                     _2402 };
    assign _2404 = { _2403,
                     _2403 };
    assign _2406 = { _2404,
                     _2405 };
    assign _2407 = { _2406,
                     _2402 };
    assign _2408 = _2407 & _2286;
    assign _2284 = _2280 & _2278;
    assign _2283 = _2280 & _2276;
    assign _2282 = _2280 & _2273;
    assign _2280 = ~ _2267;
    assign _2281 = _2280 & _2270;
    assign _2278 = _2275 & _2272;
    assign _2279 = _2267 & _2278;
    assign _2275 = ~ _2268;
    assign _2276 = _2275 & _2269;
    assign _2277 = _2267 & _2276;
    assign _2272 = ~ _2269;
    assign _2273 = _2268 & _2272;
    assign _2274 = _2267 & _2273;
    assign _2269 = _2266[0:0];
    assign _2268 = _2266[1:1];
    assign _2270 = _2268 & _2269;
    assign _2267 = _2266[2:2];
    assign _2271 = _2267 & _2270;
    assign _2285 = { _2271,
                     _2274,
                     _2277,
                     _2279,
                     _2281,
                     _2282,
                     _2283,
                     _2284 };
    assign _2254 = ~ _2227;
    assign _2260 = _2254 & _2259;
    assign _2286 = _2260 ? _2285 : _1339;
    assign _2400 = ~ _2286;
    assign _2396 = _751[15:8];
    assign _2394 = _768[78:71];
    assign _2393 = _762[78:71];
    assign _2392 = _756[78:71];
    assign _2391 = _356[78:71];
    always @* begin
        case (f_winner)
        0:
            _2395 <= _2391;
        1:
            _2395 <= _2392;
        2:
            _2395 <= _2393;
        default:
            _2395 <= _2394;
        endcase
    end
    assign _2397 = _2227 ? _2396 : _2395;
    assign _2398 = _2397 & _2242;
    assign _2241 = _751[7:0];
    assign _2239 = _768[70:63];
    assign _2238 = _762[70:63];
    assign _2237 = _756[70:63];
    assign _2236 = _356[70:63];
    always @* begin
        case (f_winner)
        0:
            _2240 <= _2236;
        1:
            _2240 <= _2237;
        2:
            _2240 <= _2238;
        default:
            _2240 <= _2239;
        endcase
    end
    assign _2242 = _2227 ? _2241 : _2240;
    assign _2389 = ~ _2242;
    assign _2390 = f_pout & _2389;
    assign _2399 = _2390 | _2398;
    assign _2401 = _2399 & _2400;
    assign _2409 = _2401 | _2408;
    assign _2229 = 2'b00;
    assign _2230 = _699 == _2229;
    assign _2231 = _2230 | _701;
    assign _2232 = _2228 & _2231;
    assign _2410 = _2232 ? _2409 : f_pout;
    assign _2412 = _2221 ? _1339 : _2410;
    assign _28 = _2412;
    always @(posedge _333) begin
        if (_331)
            f_pout <= _1339;
        else
            f_pout <= _28;
    end
    assign _2310 = f_pout[7:7];
    assign _2305 = { _2298,
                     _2301,
                     _2304 };
    assign _2306 = _2305[23:21];
    always @* begin
        case (_2306)
        0:
            _2321 <= _2310;
        1:
            _2321 <= f_lane0_out;
        2:
            _2321 <= _2313;
        3:
            _2321 <= _2314;
        4:
            _2321 <= _2316;
        5:
            _2321 <= f_lane1_out;
        6:
            _2321 <= _2319;
        default:
            _2321 <= _2320;
        endcase
    end
    assign _2385 = { _2321,
                     _2330,
                     _2339,
                     _2348,
                     _2357,
                     _2366,
                     _2375,
                     _2384 };
    assign _2414 = _2385 & _2413;
    always @(posedge _333) begin
        if (_331)
            _2458 <= _2229;
        else
            _2458 <= _2455;
    end
    assign _2465 = { _2458,
                     _2461,
                     _2464 };
    always @(posedge _333) begin
        if (_331)
            _2424 <= _1123;
        else
            _2424 <= _1247;
    end
    assign _2431 = { _2424,
                     _2426,
                     _2427,
                     _2430 };
    always @(posedge _333) begin
        if (_331)
            _2420 <= _2229;
        else
            _2420 <= f_winner;
    end
    assign _2417 = _1259[5:4];
    assign _2421 = { _2417,
                     _2420 };
    assign _2416 = _1259[3:0];
    assign _2415 = _1250[5:4];
    always @* begin
        case (_2415)
        0:
            _2466 <= _2416;
        1:
            _2466 <= _2421;
        2:
            _2466 <= _2431;
        default:
            _2466 <= _2465;
        endcase
    end
    always @(posedge _333) begin
        if (_331)
            _2471 <= _1123;
        else
            _2471 <= f_viol_now;
    end
    assign _6695 = ~ _103;
    assign _6694 = ~ _104;
    assign _6696 = { _319,
                     _115,
                     _113,
                     _105,
                     _6694,
                     _6695,
                     _102,
                     _101 };
    assign _2527 = _306[127:120];
    assign _2526 = _306[119:112];
    assign _2525 = _306[111:104];
    assign _2524 = _306[103:96];
    assign _2523 = _306[95:88];
    assign _2522 = _306[87:80];
    assign _2521 = _306[79:72];
    assign _2520 = _306[71:64];
    assign _2519 = _306[63:56];
    assign _2518 = _306[55:48];
    assign _2517 = _306[47:40];
    assign _2516 = _306[39:32];
    assign _2515 = _306[31:24];
    assign _2514 = _306[23:16];
    assign _2513 = _306[15:8];
    assign _2512 = _306[7:0];
    assign _2501 = _1439 ? _1425 : _2021;
    assign _34 = _2501;
    always @(posedge _333) begin
        if (_331)
            _2021 <= _1346;
        else
            _2021 <= _34;
    end
    assign _2502 = _2021[3:0];
    assign _35 = _2502;
    always @(posedge _333) begin
        if (_331)
            _2511 <= _2100;
        else
            _2511 <= _35;
    end
    always @* begin
        case (_2511)
        0:
            _2528 <= _2512;
        1:
            _2528 <= _2513;
        2:
            _2528 <= _2514;
        3:
            _2528 <= _2515;
        4:
            _2528 <= _2516;
        5:
            _2528 <= _2517;
        6:
            _2528 <= _2518;
        7:
            _2528 <= _2519;
        8:
            _2528 <= _2520;
        9:
            _2528 <= _2521;
        10:
            _2528 <= _2522;
        11:
            _2528 <= _2523;
        12:
            _2528 <= _2524;
        13:
            _2528 <= _2525;
        14:
            _2528 <= _2526;
        default:
            _2528 <= _2527;
        endcase
    end
    assign _2529 = _2505 ? _2528 : _2508;
    assign _36 = _2529;
    always @(posedge _333) begin
        if (_331)
            _2508 <= _1339;
        else
            _2508 <= _36;
    end
    assign _37 = _2508;
    assign _6689 = _5156 ? _1339 : _37;
    assign _2739 = 5'b11111;
    assign _2740 = _2534 == _2739;
    assign _2741 = _2531 & _2740;
    always @(posedge _333) begin
        if (_331)
            _2742 <= _1339;
        else
            if (_2741)
                _2742 <= _168;
    end
    assign _2733 = 5'b11110;
    assign _2734 = _2534 == _2733;
    assign _2735 = _2531 & _2734;
    always @(posedge _333) begin
        if (_331)
            _2736 <= _1339;
        else
            if (_2735)
                _2736 <= _168;
    end
    assign _2727 = 5'b11101;
    assign _2728 = _2534 == _2727;
    assign _2729 = _2531 & _2728;
    always @(posedge _333) begin
        if (_331)
            _2730 <= _1339;
        else
            if (_2729)
                _2730 <= _168;
    end
    assign _2721 = 5'b11100;
    assign _2722 = _2534 == _2721;
    assign _2723 = _2531 & _2722;
    always @(posedge _333) begin
        if (_331)
            _2724 <= _1339;
        else
            if (_2723)
                _2724 <= _168;
    end
    assign _2715 = 5'b11011;
    assign _2716 = _2534 == _2715;
    assign _2717 = _2531 & _2716;
    always @(posedge _333) begin
        if (_331)
            _2718 <= _1339;
        else
            if (_2717)
                _2718 <= _168;
    end
    assign _2709 = 5'b11010;
    assign _2710 = _2534 == _2709;
    assign _2711 = _2531 & _2710;
    always @(posedge _333) begin
        if (_331)
            _2712 <= _1339;
        else
            if (_2711)
                _2712 <= _168;
    end
    assign _2703 = 5'b11001;
    assign _2704 = _2534 == _2703;
    assign _2705 = _2531 & _2704;
    always @(posedge _333) begin
        if (_331)
            _2706 <= _1339;
        else
            if (_2705)
                _2706 <= _168;
    end
    assign _2697 = 5'b11000;
    assign _2698 = _2534 == _2697;
    assign _2699 = _2531 & _2698;
    always @(posedge _333) begin
        if (_331)
            _2700 <= _1339;
        else
            if (_2699)
                _2700 <= _168;
    end
    assign _2691 = 5'b10111;
    assign _2692 = _2534 == _2691;
    assign _2693 = _2531 & _2692;
    always @(posedge _333) begin
        if (_331)
            _2694 <= _1339;
        else
            if (_2693)
                _2694 <= _168;
    end
    assign _2685 = 5'b10110;
    assign _2686 = _2534 == _2685;
    assign _2687 = _2531 & _2686;
    always @(posedge _333) begin
        if (_331)
            _2688 <= _1339;
        else
            if (_2687)
                _2688 <= _168;
    end
    assign _2679 = 5'b10101;
    assign _2680 = _2534 == _2679;
    assign _2681 = _2531 & _2680;
    always @(posedge _333) begin
        if (_331)
            _2682 <= _1339;
        else
            if (_2681)
                _2682 <= _168;
    end
    assign _2673 = 5'b10100;
    assign _2674 = _2534 == _2673;
    assign _2675 = _2531 & _2674;
    always @(posedge _333) begin
        if (_331)
            _2676 <= _1339;
        else
            if (_2675)
                _2676 <= _168;
    end
    assign _2667 = 5'b10011;
    assign _2668 = _2534 == _2667;
    assign _2669 = _2531 & _2668;
    always @(posedge _333) begin
        if (_331)
            _2670 <= _1339;
        else
            if (_2669)
                _2670 <= _168;
    end
    assign _2661 = 5'b10010;
    assign _2662 = _2534 == _2661;
    assign _2663 = _2531 & _2662;
    always @(posedge _333) begin
        if (_331)
            _2664 <= _1339;
        else
            if (_2663)
                _2664 <= _168;
    end
    assign _2655 = 5'b10001;
    assign _2656 = _2534 == _2655;
    assign _2657 = _2531 & _2656;
    always @(posedge _333) begin
        if (_331)
            _2658 <= _1339;
        else
            if (_2657)
                _2658 <= _168;
    end
    assign _2649 = 5'b10000;
    assign _2650 = _2534 == _2649;
    assign _2651 = _2531 & _2650;
    always @(posedge _333) begin
        if (_331)
            _2652 <= _1339;
        else
            if (_2651)
                _2652 <= _168;
    end
    assign _2643 = 5'b01111;
    assign _2644 = _2534 == _2643;
    assign _2645 = _2531 & _2644;
    always @(posedge _333) begin
        if (_331)
            _2646 <= _1339;
        else
            if (_2645)
                _2646 <= _168;
    end
    assign _2637 = 5'b01110;
    assign _2638 = _2534 == _2637;
    assign _2639 = _2531 & _2638;
    always @(posedge _333) begin
        if (_331)
            _2640 <= _1339;
        else
            if (_2639)
                _2640 <= _168;
    end
    assign _2631 = 5'b01101;
    assign _2632 = _2534 == _2631;
    assign _2633 = _2531 & _2632;
    always @(posedge _333) begin
        if (_331)
            _2634 <= _1339;
        else
            if (_2633)
                _2634 <= _168;
    end
    assign _2625 = 5'b01100;
    assign _2626 = _2534 == _2625;
    assign _2627 = _2531 & _2626;
    always @(posedge _333) begin
        if (_331)
            _2628 <= _1339;
        else
            if (_2627)
                _2628 <= _168;
    end
    assign _2619 = 5'b01011;
    assign _2620 = _2534 == _2619;
    assign _2621 = _2531 & _2620;
    always @(posedge _333) begin
        if (_331)
            _2622 <= _1339;
        else
            if (_2621)
                _2622 <= _168;
    end
    assign _2613 = 5'b01010;
    assign _2614 = _2534 == _2613;
    assign _2615 = _2531 & _2614;
    always @(posedge _333) begin
        if (_331)
            _2616 <= _1339;
        else
            if (_2615)
                _2616 <= _168;
    end
    assign _2607 = 5'b01001;
    assign _2608 = _2534 == _2607;
    assign _2609 = _2531 & _2608;
    always @(posedge _333) begin
        if (_331)
            _2610 <= _1339;
        else
            if (_2609)
                _2610 <= _168;
    end
    assign _2601 = 5'b01000;
    assign _2602 = _2534 == _2601;
    assign _2603 = _2531 & _2602;
    always @(posedge _333) begin
        if (_331)
            _2604 <= _1339;
        else
            if (_2603)
                _2604 <= _168;
    end
    assign _2595 = 5'b00111;
    assign _2596 = _2534 == _2595;
    assign _2597 = _2531 & _2596;
    always @(posedge _333) begin
        if (_331)
            _2598 <= _1339;
        else
            if (_2597)
                _2598 <= _168;
    end
    assign _2589 = 5'b00110;
    assign _2590 = _2534 == _2589;
    assign _2591 = _2531 & _2590;
    always @(posedge _333) begin
        if (_331)
            _2592 <= _1339;
        else
            if (_2591)
                _2592 <= _168;
    end
    assign _2583 = 5'b00101;
    assign _2584 = _2534 == _2583;
    assign _2585 = _2531 & _2584;
    always @(posedge _333) begin
        if (_331)
            _2586 <= _1339;
        else
            if (_2585)
                _2586 <= _168;
    end
    assign _2577 = 5'b00100;
    assign _2578 = _2534 == _2577;
    assign _2579 = _2531 & _2578;
    always @(posedge _333) begin
        if (_331)
            _2580 <= _1339;
        else
            if (_2579)
                _2580 <= _168;
    end
    assign _2571 = 5'b00011;
    assign _2572 = _2534 == _2571;
    assign _2573 = _2531 & _2572;
    always @(posedge _333) begin
        if (_331)
            _2574 <= _1339;
        else
            if (_2573)
                _2574 <= _168;
    end
    assign _2565 = 5'b00010;
    assign _2566 = _2534 == _2565;
    assign _2567 = _2531 & _2566;
    always @(posedge _333) begin
        if (_331)
            _2568 <= _1339;
        else
            if (_2567)
                _2568 <= _168;
    end
    assign _2559 = 5'b00001;
    assign _2560 = _2534 == _2559;
    assign _2561 = _2531 & _2560;
    always @(posedge _333) begin
        if (_331)
            _2562 <= _1339;
        else
            if (_2561)
                _2562 <= _168;
    end
    assign _2553 = 5'b00000;
    assign _2536 = _2534 + _2559;
    assign _2537 = _2531 ? _2536 : _2534;
    assign _38 = _2537;
    always @(posedge _333) begin
        if (_331)
            _2534 <= _2553;
        else
            _2534 <= _38;
    end
    assign _2554 = _2534 == _2553;
    assign _2555 = _2531 & _2554;
    always @(posedge _333) begin
        if (_331)
            _2556 <= _1339;
        else
            if (_2555)
                _2556 <= _168;
    end
    assign _2549 = _2547 + _2559;
    assign _2550 = _2544 ? _2549 : _2547;
    assign _39 = _2550;
    always @(posedge _333) begin
        if (_331)
            _2547 <= _2553;
        else
            _2547 <= _39;
    end
    always @* begin
        case (_2547)
        0:
            _2743 <= _2556;
        1:
            _2743 <= _2562;
        2:
            _2743 <= _2568;
        3:
            _2743 <= _2574;
        4:
            _2743 <= _2580;
        5:
            _2743 <= _2586;
        6:
            _2743 <= _2592;
        7:
            _2743 <= _2598;
        8:
            _2743 <= _2604;
        9:
            _2743 <= _2610;
        10:
            _2743 <= _2616;
        11:
            _2743 <= _2622;
        12:
            _2743 <= _2628;
        13:
            _2743 <= _2634;
        14:
            _2743 <= _2640;
        15:
            _2743 <= _2646;
        16:
            _2743 <= _2652;
        17:
            _2743 <= _2658;
        18:
            _2743 <= _2664;
        19:
            _2743 <= _2670;
        20:
            _2743 <= _2676;
        21:
            _2743 <= _2682;
        22:
            _2743 <= _2688;
        23:
            _2743 <= _2694;
        24:
            _2743 <= _2700;
        25:
            _2743 <= _2706;
        26:
            _2743 <= _2712;
        27:
            _2743 <= _2718;
        28:
            _2743 <= _2724;
        29:
            _2743 <= _2730;
        30:
            _2743 <= _2736;
        default:
            _2743 <= _2742;
        endcase
    end
    assign _40 = _2743;
    assign _6686 = _104 ? _1339 : _40;
    assign _6680 = _53[47:40];
    assign _6679 = _53[39:32];
    assign _6678 = _53[31:24];
    assign _6677 = _53[23:16];
    assign _6676 = _53[15:8];
    assign _3105 = 3'b111;
    assign _3106 = _2750 == _3105;
    assign _3107 = _2747 & _3106;
    assign _3104 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _333) begin
        if (_331)
            _3108 <= _3104;
        else
            if (_3107)
                _3108 <= _51;
    end
    assign _3099 = 3'b110;
    assign _3100 = _2750 == _3099;
    assign _3101 = _2747 & _3100;
    always @(posedge _333) begin
        if (_331)
            _3102 <= _3104;
        else
            if (_3101)
                _3102 <= _51;
    end
    assign _3093 = 3'b101;
    assign _3094 = _2750 == _3093;
    assign _3095 = _2747 & _3094;
    always @(posedge _333) begin
        if (_331)
            _3096 <= _3104;
        else
            if (_3095)
                _3096 <= _51;
    end
    assign _3087 = 3'b100;
    assign _3088 = _2750 == _3087;
    assign _3089 = _2747 & _3088;
    always @(posedge _333) begin
        if (_331)
            _3090 <= _3104;
        else
            if (_3089)
                _3090 <= _51;
    end
    assign _3081 = 3'b011;
    assign _3082 = _2750 == _3081;
    assign _3083 = _2747 & _3082;
    always @(posedge _333) begin
        if (_331)
            _3084 <= _3104;
        else
            if (_3083)
                _3084 <= _51;
    end
    assign _3075 = 3'b010;
    assign _3076 = _2750 == _3075;
    assign _3077 = _2747 & _3076;
    always @(posedge _333) begin
        if (_331)
            _3078 <= _3104;
        else
            if (_3077)
                _3078 <= _51;
    end
    assign _3069 = 3'b001;
    assign _3070 = _2750 == _3069;
    assign _3071 = _2747 & _3070;
    always @(posedge _333) begin
        if (_331)
            _3072 <= _3104;
        else
            if (_3071)
                _3072 <= _51;
    end
    assign _2752 = _2750 + _3069;
    assign _2753 = _2747 ? _2752 : _2750;
    assign _41 = _2753;
    always @(posedge _333) begin
        if (_331)
            _2750 <= _1131;
        else
            _2750 <= _41;
    end
    assign _3064 = _2750 == _1131;
    assign _3065 = _2747 & _3064;
    assign _2453 = { _2445,
                     f_unexp_now };
    assign _2455 = f_amb_now ? _2229 : _2453;
    assign _3044 = _2935 - _3040;
    assign _2761 = 29'b11111111111111111111111111111;
    assign _2760 = 29'b00000000000000000000000000000;
    assign _2763 = 29'b00000000000000000000000000001;
    assign _2764 = ts_hi_m1 + _2763;
    assign _2757 = ts_reg[2:0];
    assign _2759 = _2757 == _3105;
    assign _2765 = _2759 ? _2764 : ts_hi_m1;
    assign _42 = _2765;
    always @(posedge _333) begin
        if (_331)
            ts_hi_m1 <= _2761;
        else
            ts_hi_m1 <= _42;
    end
    assign _3042 = ts_reg[31:3];
    assign _2783 = _2770 + _3069;
    assign _2779 = _2770 == _3105;
    assign _2780 = ~ _2779;
    assign _2777 = _744[0:0];
    assign _2781 = _2777 & _2780;
    assign _2784 = _2781 ? _2783 : _2770;
    assign _2774 = _744[0:0];
    assign _2775 = ~ _2774;
    assign _2772 = _376[0:0];
    assign _2771 = f_chg_now[0:0];
    assign _2773 = _2771 & _2772;
    assign _2776 = _2773 & _2775;
    assign _2786 = _2776 ? _3069 : _2784;
    assign _2767 = _340 == _1330;
    assign _2787 = _2767 ? _2786 : _2770;
    assign _43 = _2787;
    always @(posedge _333) begin
        if (_331)
            _2770 <= _1131;
        else
            _2770 <= _43;
    end
    assign _3033 = _744[0:0];
    assign _3035 = _3033 ? _2770 : _1131;
    assign _2804 = _2791 + _3069;
    assign _2800 = _2791 == _3105;
    assign _2801 = ~ _2800;
    assign _2798 = _744[1:1];
    assign _2802 = _2798 & _2801;
    assign _2805 = _2802 ? _2804 : _2791;
    assign _2795 = _744[1:1];
    assign _2796 = ~ _2795;
    assign _2793 = _376[1:1];
    assign _2792 = f_chg_now[1:1];
    assign _2794 = _2792 & _2793;
    assign _2797 = _2794 & _2796;
    assign _2807 = _2797 ? _3069 : _2805;
    assign _2788 = _340 == _1330;
    assign _2808 = _2788 ? _2807 : _2791;
    assign _44 = _2808;
    always @(posedge _333) begin
        if (_331)
            _2791 <= _1131;
        else
            _2791 <= _44;
    end
    assign _3030 = _744[1:1];
    assign _3032 = _3030 ? _2791 : _1131;
    assign _3036 = _2992 ? _3035 : _3032;
    assign _2825 = _2812 + _3069;
    assign _2821 = _2812 == _3105;
    assign _2822 = ~ _2821;
    assign _2819 = _744[2:2];
    assign _2823 = _2819 & _2822;
    assign _2826 = _2823 ? _2825 : _2812;
    assign _2816 = _744[2:2];
    assign _2817 = ~ _2816;
    assign _2814 = _376[2:2];
    assign _2813 = f_chg_now[2:2];
    assign _2815 = _2813 & _2814;
    assign _2818 = _2815 & _2817;
    assign _2828 = _2818 ? _3069 : _2826;
    assign _2809 = _340 == _1330;
    assign _2829 = _2809 ? _2828 : _2812;
    assign _45 = _2829;
    always @(posedge _333) begin
        if (_331)
            _2812 <= _1131;
        else
            _2812 <= _45;
    end
    assign _3026 = _744[2:2];
    assign _3028 = _3026 ? _2812 : _1131;
    assign _2846 = _2833 + _3069;
    assign _2842 = _2833 == _3105;
    assign _2843 = ~ _2842;
    assign _2840 = _744[3:3];
    assign _2844 = _2840 & _2843;
    assign _2847 = _2844 ? _2846 : _2833;
    assign _2837 = _744[3:3];
    assign _2838 = ~ _2837;
    assign _2835 = _376[3:3];
    assign _2834 = f_chg_now[3:3];
    assign _2836 = _2834 & _2835;
    assign _2839 = _2836 & _2838;
    assign _2849 = _2839 ? _3069 : _2847;
    assign _2830 = _340 == _1330;
    assign _2850 = _2830 ? _2849 : _2833;
    assign _46 = _2850;
    always @(posedge _333) begin
        if (_331)
            _2833 <= _1131;
        else
            _2833 <= _46;
    end
    assign _3023 = _744[3:3];
    assign _3025 = _3023 ? _2833 : _1131;
    assign _3029 = _2995 ? _3028 : _3025;
    assign _3037 = _2994 ? _3036 : _3029;
    assign _2867 = _2854 + _3069;
    assign _2863 = _2854 == _3105;
    assign _2864 = ~ _2863;
    assign _2861 = _744[4:4];
    assign _2865 = _2861 & _2864;
    assign _2868 = _2865 ? _2867 : _2854;
    assign _2858 = _744[4:4];
    assign _2859 = ~ _2858;
    assign _2856 = _376[4:4];
    assign _2855 = f_chg_now[4:4];
    assign _2857 = _2855 & _2856;
    assign _2860 = _2857 & _2859;
    assign _2870 = _2860 ? _3069 : _2868;
    assign _2851 = _340 == _1330;
    assign _2871 = _2851 ? _2870 : _2854;
    assign _47 = _2871;
    always @(posedge _333) begin
        if (_331)
            _2854 <= _1131;
        else
            _2854 <= _47;
    end
    assign _3018 = _744[4:4];
    assign _3020 = _3018 ? _2854 : _1131;
    assign _2888 = _2875 + _3069;
    assign _2884 = _2875 == _3105;
    assign _2885 = ~ _2884;
    assign _2882 = _744[5:5];
    assign _2886 = _2882 & _2885;
    assign _2889 = _2886 ? _2888 : _2875;
    assign _2879 = _744[5:5];
    assign _2880 = ~ _2879;
    assign _2877 = _376[5:5];
    assign _2876 = f_chg_now[5:5];
    assign _2878 = _2876 & _2877;
    assign _2881 = _2878 & _2880;
    assign _2891 = _2881 ? _3069 : _2889;
    assign _2872 = _340 == _1330;
    assign _2892 = _2872 ? _2891 : _2875;
    assign _48 = _2892;
    always @(posedge _333) begin
        if (_331)
            _2875 <= _1131;
        else
            _2875 <= _48;
    end
    assign _3015 = _744[5:5];
    assign _3017 = _3015 ? _2875 : _1131;
    assign _3021 = _2999 ? _3020 : _3017;
    assign _2909 = _2896 + _3069;
    assign _2905 = _2896 == _3105;
    assign _2906 = ~ _2905;
    assign _2903 = _744[6:6];
    assign _2907 = _2903 & _2906;
    assign _2910 = _2907 ? _2909 : _2896;
    assign _2900 = _744[6:6];
    assign _2901 = ~ _2900;
    assign _2898 = _376[6:6];
    assign _2897 = f_chg_now[6:6];
    assign _2899 = _2897 & _2898;
    assign _2902 = _2899 & _2901;
    assign _2912 = _2902 ? _3069 : _2910;
    assign _2893 = _340 == _1330;
    assign _2913 = _2893 ? _2912 : _2896;
    assign _49 = _2913;
    always @(posedge _333) begin
        if (_331)
            _2896 <= _1131;
        else
            _2896 <= _49;
    end
    assign _3011 = _744[6:6];
    assign _3013 = _3011 ? _2896 : _1131;
    assign _2930 = _2917 + _3069;
    assign _2926 = _2917 == _3105;
    assign _2927 = ~ _2926;
    assign _2924 = _744[7:7];
    assign _2928 = _2924 & _2927;
    assign _2931 = _2928 ? _2930 : _2917;
    assign _2921 = _744[7:7];
    assign _2922 = ~ _2921;
    assign _2919 = _376[7:7];
    assign _2918 = f_chg_now[7:7];
    assign _2920 = _2918 & _2919;
    assign _2923 = _2920 & _2922;
    assign _2933 = _2923 ? _3069 : _2931;
    assign _2914 = _340 == _1330;
    assign _2934 = _2914 ? _2933 : _2917;
    assign _50 = _2934;
    always @(posedge _333) begin
        if (_331)
            _2917 <= _1131;
        else
            _2917 <= _50;
    end
    assign _3008 = _744[7:7];
    assign _3010 = _3008 ? _2917 : _1131;
    assign _3014 = _3002 ? _3013 : _3010;
    assign _3022 = _3001 ? _3021 : _3014;
    assign _3038 = _2998 ? _3037 : _3022;
    assign _3003 = _774[7:7];
    assign _3002 = _774[6:6];
    assign _3004 = _3002 | _3003;
    assign _3000 = _774[5:5];
    assign _2999 = _774[4:4];
    assign _3001 = _2999 | _3000;
    assign _3005 = _3001 | _3004;
    assign _2996 = _774[3:3];
    assign _2995 = _774[2:2];
    assign _2997 = _2995 | _2996;
    assign _2993 = _774[1:1];
    assign _2992 = _774[0:0];
    assign _2994 = _2992 | _2993;
    assign _2998 = _2994 | _2997;
    assign _3006 = _2998 | _3005;
    assign _3039 = _3006 ? _3038 : _1131;
    assign _2981 = f_watch[0:0];
    assign _2980 = _376[0:0];
    assign _2982 = _2980 & _2981;
    assign _2984 = _2982 ? _596 : _1131;
    assign _2976 = f_watch[1:1];
    assign _2975 = _376[1:1];
    assign _2977 = _2975 & _2976;
    assign _2979 = _2977 ? _575 : _1131;
    assign _2985 = _2979 < _2984;
    assign _2986 = _2985 ? _2984 : _2979;
    assign _2969 = f_watch[2:2];
    assign _2968 = _376[2:2];
    assign _2970 = _2968 & _2969;
    assign _2972 = _2970 ? _552 : _1131;
    assign _2964 = f_watch[3:3];
    assign _2963 = _376[3:3];
    assign _2965 = _2963 & _2964;
    assign _2967 = _2965 ? _531 : _1131;
    assign _2973 = _2967 < _2972;
    assign _2974 = _2973 ? _2972 : _2967;
    assign _2987 = _2974 < _2986;
    assign _2988 = _2987 ? _2986 : _2974;
    assign _2955 = f_watch[4:4];
    assign _2954 = _376[4:4];
    assign _2956 = _2954 & _2955;
    assign _2958 = _2956 ? _506 : _1131;
    assign _2950 = f_watch[5:5];
    assign _2949 = _376[5:5];
    assign _2951 = _2949 & _2950;
    assign _2953 = _2951 ? _485 : _1131;
    assign _2959 = _2953 < _2958;
    assign _2960 = _2959 ? _2958 : _2953;
    assign _2943 = f_watch[6:6];
    assign _2942 = _376[6:6];
    assign _2944 = _2942 & _2943;
    assign _2946 = _2944 ? _462 : _1131;
    assign _2938 = f_watch[7:7];
    assign _2937 = _376[7:7];
    assign _2939 = _2937 & _2938;
    assign _2941 = _2939 ? _441 : _1131;
    assign _2947 = _2941 < _2946;
    assign _2948 = _2947 ? _2946 : _2941;
    assign _2961 = _2948 < _2960;
    assign _2962 = _2961 ? _2960 : _2948;
    assign _2989 = _2962 < _2988;
    assign _2990 = _2989 ? _2988 : _2962;
    assign _2991 = f_unexp_now ? _2990 : _1131;
    assign _3040 = f_amb_now ? _3039 : _2991;
    assign _2935 = ts_reg[2:0];
    assign _3041 = _2935 < _3040;
    assign _3043 = _3041 ? ts_hi_m1 : _3042;
    assign _3045 = { _3043,
                     _3044 };
    assign _3046 = { _3045,
                     _1259,
                     _2455,
                     _363 };
    always @(posedge _333) begin
        if (_331)
            _3049 <= _3104;
        else
            _3049 <= _3046;
    end
    assign _51 = _3049;
    always @(posedge _333) begin
        if (_331)
            _3066 <= _3104;
        else
            if (_3065)
                _3066 <= _51;
    end
    assign _3059 = _3057 + _3069;
    assign _3060 = _3054 ? _3059 : _3057;
    assign _52 = _3060;
    always @(posedge _333) begin
        if (_331)
            _3057 <= _1131;
        else
            _3057 <= _52;
    end
    always @* begin
        case (_3057)
        0:
            _3109 <= _3066;
        1:
            _3109 <= _3072;
        2:
            _3109 <= _3078;
        3:
            _3109 <= _3084;
        4:
            _3109 <= _3090;
        5:
            _3109 <= _3096;
        6:
            _3109 <= _3102;
        default:
            _3109 <= _3108;
        endcase
    end
    assign _53 = _3109;
    assign _6675 = _53[7:0];
    assign _6674 = _1387[2:0];
    always @* begin
        case (_6674)
        0:
            _6681 <= _6675;
        1:
            _6681 <= _6676;
        2:
            _6681 <= _6677;
        3:
            _6681 <= _6678;
        4:
            _6681 <= _6679;
        default:
            _6681 <= _6680;
        endcase
    end
    assign _6683 = _103 ? _1339 : _6681;
    assign _6672 = _56[31:24];
    assign _6671 = _56[23:16];
    assign _6670 = _56[15:8];
    assign _55 = ram_cov_rdata;
    assign _3110 = ~ f_sweeping;
    assign _3111 = _1367 & _3110;
    assign _3113 = _3111 ? _55 : _1306;
    assign _56 = _3113;
    assign _6669 = _56[7:0];
    assign _6668 = _1387[1:0];
    always @* begin
        case (_6668)
        0:
            _6673 <= _6669;
        1:
            _6673 <= _6670;
        2:
            _6673 <= _6671;
        default:
            _6673 <= _6672;
        endcase
    end
    assign _6662 = _57[23:20];
    assign _6663 = { _2100,
                     _6662 };
    assign _6660 = _57[19:12];
    assign _6658 = _57[11:8];
    assign _6659 = { _2100,
                     _6658 };
    assign _3114 = { _1693,
                     _1968 };
    assign _57 = _3114;
    assign _6656 = _57[7:0];
    assign _6655 = _64[39:32];
    assign _6654 = _64[31:24];
    assign _6653 = _64[23:16];
    assign _6652 = _64[15:8];
    assign _3149 = 8'b00000001;
    assign _3150 = _3144 + _3149;
    assign _3146 = _3144 == _1337;
    assign _3147 = ~ _3146;
    assign _3138 = ~ _1906;
    assign _3135 = _1944 == _1131;
    assign _3136 = ~ _3135;
    assign _3132 = _1739 | _669;
    assign _3129 = ~ _1908;
    assign _3130 = _3128 & _3129;
    assign _3131 = _3130 & _1743;
    assign _3133 = _3131 & _3132;
    assign _3137 = _3133 & _3136;
    assign _3139 = _3137 & _3138;
    assign _3125 = _3120 & _3124;
    assign _3140 = _3125 | _3139;
    assign _3141 = _3140 | _96;
    assign _3148 = _3141 & _3147;
    assign _3151 = _3148 ? _3150 : _3144;
    assign _3153 = _3117 ? _1339 : _3151;
    assign _58 = _3153;
    always @(posedge _333) begin
        if (_331)
            _3144 <= _1339;
        else
            _3144 <= _58;
    end
    assign _3192 = _3186 + _3149;
    assign _3188 = _3186 == _1337;
    assign _3189 = ~ _3188;
    assign _3180 = ~ _1612;
    assign _3177 = _1650 == _1131;
    assign _3178 = ~ _3177;
    assign _3174 = _1445 | _683;
    assign _3171 = ~ _1614;
    assign _3172 = _3170 & _3171;
    assign _3173 = _3172 & _1449;
    assign _3175 = _3173 & _3174;
    assign _3179 = _3175 & _3178;
    assign _3181 = _3179 & _3180;
    assign _3124 = _3121 ? _3123 : _654;
    assign _3166 = _3163 & _3124;
    assign _3167 = _3165 | _3166;
    assign _3182 = _3167 | _3181;
    assign _3183 = _3182 | _95;
    assign _3190 = _3183 & _3189;
    assign _3193 = _3190 ? _3192 : _3186;
    assign _3195 = _3117 ? _1339 : _3193;
    assign _59 = _3195;
    always @(posedge _333) begin
        if (_331)
            _3186 <= _1339;
        else
            _3186 <= _59;
    end
    assign _3231 = _3225 + _3149;
    assign _3227 = _3225 == _1337;
    assign _3228 = ~ _3227;
    assign _3221 = _3218 & _654;
    assign _3222 = _3220 | _3221;
    assign _3229 = _3222 & _3228;
    assign _3232 = _3229 ? _3231 : _3225;
    assign _3234 = _3117 ? _1339 : _3232;
    assign _60 = _3234;
    always @(posedge _333) begin
        if (_331)
            _3225 <= _1339;
        else
            _3225 <= _60;
    end
    assign _3244 = _3238 + _3149;
    assign _3240 = _3238 == _1337;
    assign _3241 = ~ _3240;
    assign _3242 = _3235 & _3241;
    assign _3245 = _3242 ? _3244 : _3238;
    assign _3247 = _3117 ? _1339 : _3245;
    assign _61 = _3247;
    always @(posedge _333) begin
        if (_331)
            _3238 <= _1339;
        else
            _3238 <= _61;
    end
    assign _3276 = _3270 + _3149;
    assign _3272 = _3270 == _1337;
    assign _3273 = ~ _3272;
    assign _3274 = _3267 & _3273;
    assign _3277 = _3274 ? _3276 : _3270;
    assign _3261 = _1317[5:5];
    assign _3260 = _3258 == _2100;
    assign _3262 = _3260 ? _3261 : _1123;
    assign _3263 = _3256 ? _3262 : _1123;
    assign _62 = _3263;
    always @(posedge _333) begin
        if (_331)
            _3117 <= _1123;
        else
            _3117 <= _62;
    end
    assign _3279 = _3117 ? _1339 : _3277;
    assign _63 = _3279;
    always @(posedge _333) begin
        if (_331)
            _3270 <= _1339;
        else
            _3270 <= _63;
    end
    assign _3280 = { _3270,
                     _3238,
                     _3225,
                     _3186,
                     _3144 };
    assign _64 = _3280;
    assign _6651 = _64[7:0];
    assign _6650 = _1387[3:0];
    always @* begin
        case (_6650)
        0:
            _6665 <= _6651;
        1:
            _6665 <= _6652;
        2:
            _6665 <= _6653;
        3:
            _6665 <= _6654;
        4:
            _6665 <= _6655;
        5:
            _6665 <= _6656;
        6:
            _6665 <= _6659;
        7:
            _6665 <= _6660;
        8:
            _6665 <= _6663;
        default:
            _6665 <= _1339;
        endcase
    end
    assign _65 = _1429;
    assign _6646 = { gnd,
                     _65 };
    assign _6645 = { _1131,
                     _2486 };
    assign _6642 = _2474[4:0];
    assign _6640 = _2474[5:5];
    assign _6643 = { _6640,
                     _2229,
                     _6642 };
    assign _6639 = 8'b01000000;
    assign _6638 = 8'b00100000;
    assign _6637 = 8'b00100100;
    assign _6636 = 8'b00000010;
    assign _3334 = 1'b1;
    assign _3296 = _2228 & _3295;
    assign _3330 = _3296 & _3329;
    assign _3335 = _3330 ? _3334 : _3333;
    assign _3337 = _3283 ? _1123 : _3335;
    assign _66 = _3337;
    always @(posedge _333) begin
        if (_331)
            _3333 <= _1123;
        else
            _3333 <= _66;
    end
    assign _67 = _3333;
    assign _68 = f_sweeping;
    assign _69 = f_image_valid;
    assign _6635 = { _69,
                     _68,
                     _67,
                     _2553 };
    assign _3346 = _1387[3:0];
    assign _3348 = _3346 == _2090;
    assign _3349 = _3348 ? _1317 : _2298;
    assign _3350 = _3345 ? _3349 : _2298;
    assign _70 = _3350;
    always @(posedge _333) begin
        if (_331)
            _2298 <= _1339;
        else
            _2298 <= _70;
    end
    assign _3351 = _1387[3:0];
    assign _3353 = _3351 == _2095;
    assign _3354 = _3353 ? _1317 : _2301;
    assign _3355 = _3345 ? _3354 : _2301;
    assign _71 = _3355;
    always @(posedge _333) begin
        if (_331)
            _2301 <= _1339;
        else
            _2301 <= _71;
    end
    assign _3356 = _1387[3:0];
    assign _3358 = _3356 == _2100;
    assign _3359 = _3358 ? _1317 : _2304;
    assign _3360 = _3345 ? _3359 : _2304;
    assign _72 = _3360;
    always @(posedge _333) begin
        if (_331)
            _2304 <= _1339;
        else
            _2304 <= _72;
    end
    assign _6633 = _1387[3:0];
    always @* begin
        case (_6633)
        0:
            _6648 <= _2304;
        1:
            _6648 <= _2301;
        2:
            _6648 <= _2298;
        3:
            _6648 <= _6635;
        4:
            _6648 <= _6636;
        5:
            _6648 <= _6637;
        6:
            _6648 <= _6638;
        7:
            _6648 <= _6639;
        8:
            _6648 <= _6296;
        9:
            _6648 <= _6304;
        10:
            _6648 <= _6312;
        11:
            _6648 <= _6320;
        12:
            _6648 <= _6643;
        13:
            _6648 <= _6645;
        14:
            _6648 <= _6646;
        default:
            _6648 <= _1339;
        endcase
    end
    assign _6629 = _75[15:8];
    assign _3394 = _3392 ? _3069 : _3383;
    assign _3382 = f_lane0_out ? _3087 : _3075;
    assign _3383 = _3376 ? _3382 : _3379;
    assign _3395 = _1851 ? _3394 : _3383;
    assign _3397 = _3362 ? _1131 : _3395;
    assign _3399 = _3128 ? _1131 : _3397;
    assign _73 = _3399;
    always @(posedge _333) begin
        if (_331)
            _3379 <= _1131;
        else
            _3379 <= _73;
    end
    assign _3440 = { _669,
                     _672,
                     _675,
                     _678,
                     gnd,
                     _3379 };
    assign _3433 = _3431 ? _3069 : _3422;
    assign _3421 = f_lane1_out ? _3087 : _3075;
    assign _3422 = _3415 ? _3421 : _3418;
    assign _3434 = _1557 ? _3433 : _3422;
    assign _3436 = _3401 ? _1131 : _3434;
    assign _3438 = _3170 ? _1131 : _3436;
    assign _74 = _3438;
    always @(posedge _333) begin
        if (_331)
            _3418 <= _1131;
        else
            _3418 <= _74;
    end
    assign _3439 = { _683,
                     _686,
                     _689,
                     _692,
                     gnd,
                     _3418 };
    assign _3441 = { _3439,
                     _3440 };
    assign _75 = _3441;
    assign _6628 = _75[7:0];
    assign _6627 = _3447[23:16];
    assign _6626 = _3447[15:8];
    assign _3446 = 24'b000000000000000000000000;
    assign _3458 = _78[31:8];
    assign _3454 = _1387[3:0];
    assign _3456 = _3454 == _2060;
    assign _3452 = _1301 == _1131;
    assign _3450 = _1293 & _1298;
    assign _3453 = _3450 & _3452;
    assign _3457 = _3453 & _3456;
    assign _3459 = _3457 ? _3458 : _3447;
    assign _3460 = _3449 ? _3459 : _3447;
    assign _3461 = _3444 ? _3460 : _3447;
    assign _76 = _3461;
    always @(posedge _333) begin
        if (_331)
            _3447 <= _3446;
        else
            _3447 <= _76;
    end
    assign _6625 = _3447[7:0];
    assign _3462 = 32'b00000000000000000000000000000001;
    assign _3463 = ts_reg + _3462;
    assign _77 = _3463;
    always @(posedge _333) begin
        if (_331)
            ts_reg <= _1306;
        else
            ts_reg <= _77;
    end
    assign _78 = ts_reg;
    assign _6624 = _78[7:0];
    assign _79 = _1259;
    assign _6623 = { _2229,
                     _79 };
    assign _3536 = _3532 ? _3524 : _3535;
    assign _3538 = _3283 ? _1131 : _3536;
    assign _80 = _3538;
    always @(posedge _333) begin
        if (_331)
            _3535 <= _1131;
        else
            _3535 <= _80;
    end
    assign _81 = _3535;
    assign _3531 = ~ _3530;
    assign _3521 = _3469 ? _3069 : _3075;
    assign _3518 = _3493 ? _3081 : _3087;
    assign _3522 = _3485 ? _3521 : _3518;
    assign _3514 = _3502 ? _3093 : _3099;
    assign _3515 = _3507 ? _3514 : _3105;
    assign _3523 = _3498 ? _3522 : _3515;
    assign _3506 = _3505 & _3121;
    assign _3499 = _1676 | _1365;
    assign _3500 = _3499 | _3477;
    assign _3501 = _3500 | _1419;
    assign _3502 = f_sweeping & _3501;
    assign _3507 = _3502 | _3506;
    assign _3508 = _3507 | _1435;
    assign _3494 = f_image_valid & _2220;
    assign _3495 = ~ _3494;
    assign _3496 = _2205 & _3495;
    assign _3491 = _3488[1:1];
    assign _3492 = _3491 & _2143;
    assign _3546 = _1387[5:5];
    assign _3548 = _3546 == _1123;
    assign _3550 = _3548 ? _1330 : _2229;
    assign _3543 = _1387[5:5];
    assign _3545 = _3543 == _3334;
    assign _3552 = _3545 ? _1331 : _3550;
    assign _3553 = _3541 ? _3552 : _2229;
    assign _82 = _3553;
    always @(posedge _333) begin
        if (_331)
            _3488 <= _2229;
        else
            _3488 <= _82;
    end
    assign _3489 = _3488[0:0];
    assign _3490 = _3489 & _2117;
    assign _3493 = _3490 | _3492;
    assign _3497 = _3493 | _3496;
    assign _83 = _1255;
    always @(posedge _333) begin
        if (_331)
            _1323 <= _1123;
        else
            _1323 <= _83;
    end
    assign _3482 = _1255 | _1323;
    assign _3481 = _1365 & _1367;
    assign _3483 = _3481 & _3482;
    assign _3479 = ~ _1367;
    assign _3476 = _1301 == _3075;
    assign _3471 = _1285 == _1131;
    assign _3472 = _3444 & _3471;
    assign _3473 = _3472 & _1293;
    assign _3474 = _3473 & _1298;
    assign _3477 = _3474 & _3476;
    assign _1389 = 2'b11;
    assign _1388 = _1387[1:0];
    assign _1390 = _1388 == _1389;
    assign _3556 = _1390 ? _3334 : _1123;
    assign _1303 = _1301 == _3075;
    assign _1304 = _1300 & _1303;
    assign _3557 = _1304 ? _3556 : _1123;
    assign _84 = _3557;
    always @(posedge _333) begin
        if (_331)
            _1365 <= _1123;
        else
            _1365 <= _84;
    end
    assign _3478 = _1365 | _3477;
    assign _3480 = _3478 & _3479;
    assign _3484 = _3480 | _3483;
    assign _3468 = ~ _1367;
    assign _3467 = _1676 | _3466;
    assign _3469 = _3467 & _3468;
    assign _3485 = _3469 | _3484;
    assign _3498 = _3485 | _3497;
    assign _3509 = _3498 | _3508;
    assign _3524 = _3509 ? _3523 : _1131;
    assign _3526 = _3524 == _1131;
    assign _3527 = ~ _3526;
    assign _3532 = _3527 & _3531;
    assign _3564 = _3532 ? _3334 : _3530;
    assign _3560 = _1317[3:3];
    assign _3559 = _3258 == _2100;
    assign _3561 = _3559 ? _3560 : _1123;
    assign _3562 = _3256 ? _3561 : _1123;
    assign _85 = _3562;
    always @(posedge _333) begin
        if (_331)
            _3283 <= _1123;
        else
            _3283 <= _85;
    end
    assign _3566 = _3283 ? _1123 : _3564;
    assign _86 = _3566;
    always @(posedge _333) begin
        if (_331)
            _3530 <= _1123;
        else
            _3530 <= _86;
    end
    assign _87 = _3530;
    assign _88 = _652;
    assign _89 = _1260;
    always @(posedge _333) begin
        if (_331)
            _1263 <= _1339;
        else
            _1263 <= _89;
    end
    assign _1260 = { _1259,
                     f_winner };
    assign _3265 = _1260 == _1263;
    assign _3266 = ~ _3265;
    assign _3567 = ~ _1255;
    assign _3568 = _1252 & _3567;
    assign _90 = _3568;
    always @(posedge _333) begin
        if (_331)
            _1255 <= _1123;
        else
            _1255 <= _90;
    end
    assign _1251 = _1250[2:2];
    assign _1252 = _1247 & _1251;
    assign _3264 = _1252 & _1255;
    assign _3267 = _3264 & _3266;
    assign _3570 = _3267 ? _3334 : _2464;
    assign _3572 = _2221 ? _1123 : _3570;
    assign _91 = _3572;
    always @(posedge _333) begin
        if (_331)
            _2464 <= _1123;
        else
            _2464 <= _91;
    end
    assign _92 = _2464;
    assign _3235 = _109 & _2745;
    assign _3577 = _3235 ? _3334 : _3575;
    assign _3579 = _2221 ? _1123 : _3577;
    assign _93 = _3579;
    always @(posedge _333) begin
        if (_331)
            _3575 <= _1123;
        else
            _3575 <= _93;
    end
    assign _94 = _3575;
    assign _3580 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _3580;
    assign _95 = f_pkt_drop1;
    assign _3582 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _3582;
    assign _96 = f_pkt_drop0;
    assign _3589 = _96 | _95;
    assign _3587 = _274 & _3123;
    assign _3219 = ~ _3218;
    assign _3212 = _3198 & f_eng_push;
    assign _3220 = _3212 & _3219;
    assign _3164 = ~ _3163;
    assign _3160 = _3156 & _3159;
    assign _3165 = _3160 & _3164;
    assign _3584 = _3165 | _3220;
    assign _97 = _3584;
    assign _3585 = f_rx_push & _654;
    assign _3586 = _3585 | _97;
    assign _3588 = _3586 | _3587;
    assign _3590 = _3588 | _3589;
    assign _3592 = _3590 ? _3334 : _2461;
    assign _3594 = _2221 ? _1123 : _3592;
    assign _98 = _3594;
    always @(posedge _333) begin
        if (_331)
            _2461 <= _1123;
        else
            _2461 <= _98;
    end
    assign _99 = _2461;
    assign _6621 = { _99,
                     _94,
                     _92,
                     _88,
                     _87,
                     _81 };
    assign _3596 = _3258 == _2080;
    assign _3597 = _3596 ? _1317 : _2295;
    assign _3598 = _3256 ? _3597 : _2295;
    assign _100 = _3598;
    always @(posedge _333) begin
        if (_331)
            _2295 <= _1339;
        else
            _2295 <= _100;
    end
    assign _6620 = { _2229,
                     _2217 };
    assign _6618 = { _2229,
                     _2212 };
    assign _6616 = { _2229,
                     _1250 };
    assign _101 = f_in_fetch;
    assign _102 = _3123;
    assign _103 = _2493;
    assign _6613 = ~ _103;
    assign _104 = _2542;
    assign _6612 = ~ _104;
    assign _2425 = _751[60:60];
    assign _2426 = f_in_eval & _2425;
    assign _105 = _2426;
    assign _3607 = _751[61:61];
    assign _3608 = _2227 & _3607;
    assign _3610 = _3608 ? _3334 : _2499;
    assign _3601 = _1317[2:2];
    assign _3600 = _3258 == _2100;
    assign _3602 = _3600 ? _3601 : _1123;
    assign _3603 = _3256 ? _3602 : _1123;
    assign _106 = _3603;
    always @(posedge _333) begin
        if (_331)
            _3606 <= _1123;
        else
            _3606 <= _106;
    end
    assign _3612 = _3606 ? _1123 : _3610;
    assign _3614 = _2221 ? _1123 : _3612;
    assign _107 = _3614;
    always @(posedge _333) begin
        if (_331)
            _2499 <= _1123;
        else
            _2499 <= _107;
    end
    assign _3634 = _110 + _2095;
    assign _3632 = _110 - _2095;
    assign _3635 = _2747 ? _3634 : _3632;
    assign _3053 = ~ _2493;
    assign _3620 = _1387[2:0];
    assign _3622 = _3620 == _3093;
    assign _3618 = _1301 == _3081;
    assign _3619 = _3616 & _3618;
    assign _3623 = _3619 & _3622;
    assign _3626 = _3623 ? _3334 : _1123;
    assign _108 = _3626;
    always @(posedge _333) begin
        if (_331)
            _3052 <= _1123;
        else
            _3052 <= _108;
    end
    assign _3054 = _3052 & _3053;
    assign _2745 = _110 == _2060;
    assign _2746 = ~ _2745;
    always @(posedge _333) begin
        if (_331)
            _3629 <= _1123;
        else
            _3629 <= f_viol_now;
    end
    assign _109 = _3629;
    assign _2747 = _109 & _2746;
    assign _3630 = _2747 ^ _3054;
    assign _3636 = _3630 ? _3635 : _110;
    always @(posedge _333) begin
        if (_331)
            _3639 <= _2100;
        else
            _3639 <= _3636;
    end
    assign _110 = _3639;
    assign _2493 = _110 == _2100;
    assign _2494 = ~ _2493;
    assign _3643 = _1317[4:0];
    assign _3640 = _1387[3:0];
    assign _3642 = _3640 == _2035;
    assign _3644 = _3642 ? _3643 : _2486;
    assign _3645 = _3345 ? _3644 : _2486;
    assign _111 = _3645;
    always @(posedge _333) begin
        if (_331)
            _2486 <= _2553;
        else
            _2486 <= _111;
    end
    assign _2487 = { gnd,
                     _2486 };
    assign _2488 = _2487 < _275;
    assign _2489 = ~ _2488;
    assign _2483 = _2474[5:5];
    assign _2490 = _2483 & _2489;
    assign _2473 = 6'b000000;
    assign _3650 = _1317[4:0];
    assign _3649 = _1317[7:7];
    assign _3651 = { _3649,
                     _3650 };
    assign _3646 = _1387[3:0];
    assign _3648 = _3646 == _2040;
    assign _3652 = _3648 ? _3651 : _2474;
    assign _3653 = _3345 ? _3652 : _2474;
    assign _112 = _3653;
    always @(posedge _333) begin
        if (_331)
            _2474 <= _2473;
        else
            _2474 <= _112;
    end
    assign _2475 = _2474[4:0];
    assign _2477 = _2475 == _2553;
    assign _2479 = _2477 ? _2559 : _2475;
    assign _2480 = { gnd,
                     _2479 };
    assign _2481 = _143 < _2480;
    assign _2482 = ~ _2481;
    assign _2491 = _2482 | _2490;
    assign _2495 = _2491 | _2494;
    assign _2496 = _2495 | _2430;
    assign _2500 = _2496 | _2499;
    assign _113 = _2500;
    assign _3659 = f_policy == _1389;
    assign _3661 = _3659 ? _3334 : _2430;
    assign _3657 = f_policy == _2229;
    assign _3663 = _3657 ? _3334 : _3661;
    assign _3664 = f_viol_now ? _3663 : _2430;
    assign _3665 = _1247 ? _2430 : _3664;
    assign _3655 = _340 == _1331;
    assign _3666 = _3655 ? _3665 : _2430;
    assign _3668 = _2221 ? _1123 : _3666;
    assign _114 = _3668;
    always @(posedge _333) begin
        if (_331)
            _2430 <= _1123;
        else
            _2430 <= _114;
    end
    assign _115 = _2430;
    assign _6545 = _2227 ? _1331 : _340;
    assign _6541 = _3684 ? _1330 : _340;
    assign _6532 = f_policy == _1389;
    assign _6534 = _6532 ? _2229 : _340;
    assign _6531 = f_policy == _1331;
    assign _6536 = _6531 ? _1330 : _6534;
    assign _6530 = f_policy == _2229;
    assign _6538 = _6530 ? _2229 : _6536;
    assign _6539 = f_viol_now ? _6538 : _340;
    assign _1242 = f_chgmask3 & f_multi_eff;
    assign _1244 = _1242 == _1339;
    assign _1235 = _1195 == _1120;
    assign _1230 = 16'b0000000000000000;
    assign _1231 = _1195 == _1230;
    assign _1232 = _1231 & _1212;
    assign _1229 = _1171 == _1191;
    assign _1233 = _1229 | _1232;
    assign _1236 = _1170 ? _1235 : _1233;
    assign _1226 = _657[3:0];
    assign _1228 = _1226 == _2100;
    assign _1237 = _1228 | _1236;
    assign _1224 = _1195 == _1120;
    assign _1220 = _1195 == _1230;
    assign _1221 = _1220 & _1212;
    assign _1218 = _1171 == _1191;
    assign _1222 = _1218 | _1221;
    assign _1225 = _1170 ? _1224 : _1222;
    assign _1216 = _1182 == _1120;
    always @(posedge _333) begin
        if (_331)
            _1110 <= _1131;
        else
            _1110 <= _1107;
    end
    assign _1211 = { _1138,
                     _1110 };
    assign _1212 = _1168 < _1211;
    assign _1209 = _1182 == _1230;
    assign _1213 = _1209 & _1212;
    assign _1207 = _1171 == _1179;
    assign _1214 = _1207 | _1213;
    assign _1217 = _1170 ? _1216 : _1214;
    assign _1206 = _768[104:103];
    always @* begin
        case (_1206)
        0:
            _1238 <= vdd;
        1:
            _1238 <= _1217;
        2:
            _1238 <= _1225;
        default:
            _1238 <= _1237;
        endcase
    end
    assign _1205 = ~ _701;
    assign _1239 = _1205 | _1238;
    assign _1202 = _768[62:62];
    assign _1200 = _768[61:58];
    always @* begin
        case (_1200)
        0:
            _1201 <= vdd;
        1:
            _1201 <= _642;
        2:
            _1201 <= _646;
        3:
            _1201 <= _650;
        4:
            _1201 <= _652;
        5:
            _1201 <= _654;
        6:
            _1201 <= _658;
        7:
            _1201 <= _664;
        8:
            _1201 <= _669;
        9:
            _1201 <= _672;
        10:
            _1201 <= _675;
        11:
            _1201 <= _678;
        12:
            _1201 <= _683;
        13:
            _1201 <= _686;
        14:
            _1201 <= _689;
        default:
            _1201 <= _692;
        endcase
    end
    assign _1203 = _1201 ^ _1202;
    assign _1195 = _768[57:42];
    assign _1197 = _1195 == _1120;
    assign _1190 = 17'b00000000000000000;
    assign _1186 = _1068[57:42];
    assign _1187 = { gnd,
                     _1186 };
    assign _1188 = _1187 + _1175;
    always @(posedge _333) begin
        if (_331)
            _1191 <= _1190;
        else
            _1191 <= _1188;
    end
    assign _1192 = _1191 < _1171;
    assign _1193 = ~ _1192;
    assign _1182 = _768[41:26];
    assign _1184 = _1182 == _1230;
    assign _1099 = _1069[0:0];
    assign _1101 = _1099 ? _604 : _1131;
    assign _1096 = _1069[1:1];
    assign _1098 = _1096 ? _583 : _1131;
    assign _1102 = _1098 < _1101;
    assign _1103 = _1102 ? _1101 : _1098;
    assign _1091 = _1069[2:2];
    assign _1093 = _1091 ? _560 : _1131;
    assign _1088 = _1069[3:3];
    assign _1090 = _1088 ? _539 : _1131;
    assign _1094 = _1090 < _1093;
    assign _1095 = _1094 ? _1093 : _1090;
    assign _1104 = _1095 < _1103;
    assign _1105 = _1104 ? _1103 : _1095;
    assign _1081 = _1069[4:4];
    assign _1083 = _1081 ? _514 : _1131;
    assign _1078 = _1069[5:5];
    assign _1080 = _1078 ? _493 : _1131;
    assign _1084 = _1080 < _1083;
    assign _1085 = _1084 ? _1083 : _1080;
    assign _1073 = _1069[6:6];
    assign _1075 = _1073 ? _470 : _1131;
    assign _1069 = _1068[23:16];
    assign _1070 = _1069[7:7];
    assign _1072 = _1070 ? _449 : _1131;
    assign _1076 = _1072 < _1075;
    assign _1077 = _1076 ? _1075 : _1072;
    assign _1086 = _1077 < _1085;
    assign _1087 = _1086 ? _1085 : _1077;
    assign _1106 = _1087 < _1105;
    assign _1107 = _1106 ? _1105 : _1087;
    assign _1174 = 14'b00000000000000;
    assign _1175 = { _1174,
                     _1107 };
    assign _1068 = _424[511:400];
    assign _1172 = _1068[41:26];
    assign _1173 = { gnd,
                     _1172 };
    assign _1176 = _1173 + _1175;
    always @(posedge _333) begin
        if (_331)
            _1179 <= _1190;
        else
            _1179 <= _1176;
    end
    assign _1171 = { gnd,
                     _1168 };
    assign _1180 = _1171 < _1179;
    assign _1181 = ~ _1180;
    assign _1185 = _1181 | _1184;
    assign _1194 = _1185 & _1193;
    assign _1113 = _768[25:24];
    always @* begin
        case (_1113)
        0:
            _1168 <= _391;
        1:
            _1168 <= _394;
        2:
            _1168 <= _397;
        default:
            _1168 <= _397;
        endcase
    end
    assign _1170 = _1168 == _1120;
    assign _1198 = _1170 ? _1197 : _1194;
    assign _1162 = f_changed_all & f_chgmask3;
    assign _1164 = _1162 == _1339;
    assign _1165 = ~ _1164;
    assign _1161 = f_chgmask3 == _1339;
    assign _1166 = _1161 | _1165;
    assign _1155 = _768[7:0];
    assign _1153 = _768[15:8];
    assign _1154 = _363 ^ _1153;
    assign _1156 = _1154 & _1155;
    assign _1158 = _1156 == _1339;
    assign _1159 = f_valid3 & _1158;
    assign _1167 = _1159 & _1166;
    assign _1199 = _1167 & _1198;
    assign _1204 = _1199 & _1203;
    assign _1240 = _1204 & _1239;
    assign _1241 = f_in_eval & _1240;
    assign _1245 = _1241 & _1244;
    assign f_fire3 = _1245 & _783;
    assign _747 = f_chgmask0 & f_multi_eff;
    assign _749 = _747 == _1339;
    assign _735 = _632 == _1120;
    assign _731 = _632 == _1230;
    assign _732 = _731 & _712;
    assign _729 = _402 == _628;
    assign _733 = _729 | _732;
    assign _736 = _400 ? _735 : _733;
    assign _726 = _657[3:0];
    assign _728 = _726 == _2100;
    assign _737 = _728 | _736;
    assign _724 = _632 == _1120;
    assign _720 = _632 == _1230;
    assign _721 = _720 & _712;
    assign _718 = _402 == _628;
    assign _722 = _718 | _721;
    assign _725 = _400 ? _724 : _722;
    assign _716 = _619 == _1120;
    always @(posedge _333) begin
        if (_331)
            _710 <= _1131;
        else
            _710 <= _611;
    end
    assign _711 = { _1138,
                    _710 };
    assign _712 = _398 < _711;
    assign _706 = _619 == _1230;
    assign _713 = _706 & _712;
    assign _704 = _402 == _616;
    assign _714 = _704 | _713;
    assign _717 = _400 ? _716 : _714;
    assign _703 = _356[104:103];
    always @* begin
        case (_703)
        0:
            _738 <= vdd;
        1:
            _738 <= _717;
        2:
            _738 <= _725;
        default:
            _738 <= _737;
        endcase
    end
    assign _702 = ~ _701;
    assign _739 = _702 | _738;
    assign _694 = _356[62:62];
    assign _637 = _356[61:58];
    always @* begin
        case (_637)
        0:
            _693 <= vdd;
        1:
            _693 <= _642;
        2:
            _693 <= _646;
        3:
            _693 <= _650;
        4:
            _693 <= _652;
        5:
            _693 <= _654;
        6:
            _693 <= _658;
        7:
            _693 <= _664;
        8:
            _693 <= _669;
        9:
            _693 <= _672;
        10:
            _693 <= _675;
        11:
            _693 <= _678;
        12:
            _693 <= _683;
        13:
            _693 <= _686;
        14:
            _693 <= _689;
        default:
            _693 <= _692;
        endcase
    end
    assign _695 = _693 ^ _694;
    assign _632 = _356[57:42];
    assign _634 = _632 == _1120;
    assign _623 = _425[57:42];
    assign _624 = { gnd,
                    _623 };
    assign _625 = _624 + _612;
    always @(posedge _333) begin
        if (_331)
            _628 <= _1190;
        else
            _628 <= _625;
    end
    assign _629 = _628 < _402;
    assign _630 = ~ _629;
    assign _619 = _356[41:26];
    assign _621 = _619 == _1230;
    assign _585 = _429[0:0];
    assign _605 = _585 ? _604 : _1131;
    assign _564 = _429[1:1];
    assign _584 = _564 ? _583 : _1131;
    assign _606 = _584 < _605;
    assign _607 = _606 ? _605 : _584;
    assign _541 = _429[2:2];
    assign _561 = _541 ? _560 : _1131;
    assign _520 = _429[3:3];
    assign _540 = _520 ? _539 : _1131;
    assign _562 = _540 < _561;
    assign _563 = _562 ? _561 : _540;
    assign _608 = _563 < _607;
    assign _609 = _608 ? _607 : _563;
    assign _495 = _429[4:4];
    assign _515 = _495 ? _514 : _1131;
    assign _474 = _429[5:5];
    assign _494 = _474 ? _493 : _1131;
    assign _516 = _494 < _515;
    assign _517 = _516 ? _515 : _494;
    assign _451 = _429[6:6];
    assign _471 = _451 ? _470 : _1131;
    assign _429 = _425[23:16];
    assign _430 = _429[7:7];
    assign _450 = _430 ? _449 : _1131;
    assign _472 = _450 < _471;
    assign _473 = _472 ? _471 : _450;
    assign _518 = _473 < _517;
    assign _519 = _518 ? _517 : _473;
    assign _610 = _519 < _609;
    assign _611 = _610 ? _609 : _519;
    assign _612 = { _1174,
                    _611 };
    assign _425 = _424[175:64];
    assign _426 = _425[41:26];
    assign _427 = { gnd,
                    _426 };
    assign _613 = _427 + _612;
    always @(posedge _333) begin
        if (_331)
            _616 <= _1190;
        else
            _616 <= _613;
    end
    assign _402 = { gnd,
                    _398 };
    assign _617 = _402 < _616;
    assign _618 = ~ _617;
    assign _622 = _618 | _621;
    assign _631 = _622 & _630;
    assign _388 = _356[25:24];
    always @* begin
        case (_388)
        0:
            _398 <= _391;
        1:
            _398 <= _394;
        2:
            _398 <= _397;
        default:
            _398 <= _397;
        endcase
    end
    assign _400 = _398 == _1120;
    assign _635 = _400 ? _634 : _631;
    assign _382 = f_changed_all & f_chgmask0;
    assign _384 = _382 == _1339;
    assign _385 = ~ _384;
    assign _373 = f_chgmask0 == _1339;
    assign _386 = _373 | _385;
    assign _366 = _356[7:0];
    assign _364 = _356[15:8];
    assign _365 = _363 ^ _364;
    assign _367 = _365 & _366;
    assign _369 = _367 == _1339;
    assign _6270 = f_beat + _3069;
    assign _3685 = _3684 ? _3682 : _1259;
    assign _3672 = _2221 ? _2217 : _3671;
    assign _116 = _3672;
    always @(posedge _333) begin
        if (_331)
            _3671 <= _2473;
        else
            _3671 <= _116;
    end
    assign _3675 = f_policy == _1331;
    assign _3676 = _3675 ? _3671 : _1259;
    assign _3677 = f_viol_now ? _3676 : _1259;
    assign _3686 = _1247 ? _3685 : _3677;
    assign _3673 = _340 == _1331;
    assign _3687 = _3673 ? _3686 : _1259;
    assign _3688 = _2221 ? _2212 : _3687;
    assign _117 = _3688;
    always @(posedge _333) begin
        if (_331)
            _1259 <= _2473;
        else
            _1259 <= _117;
    end
    assign _3681 = _768[110:105];
    assign _3680 = _762[110:105];
    assign _3679 = _756[110:105];
    assign _3678 = _356[110:105];
    always @* begin
        case (f_winner)
        0:
            _3682 <= _3678;
        1:
            _3682 <= _3679;
        2:
            _3682 <= _3680;
        default:
            _3682 <= _3681;
        endcase
    end
    assign _3683 = _3682 == _1259;
    assign _3684 = ~ _3683;
    assign _6266 = _3684 ? _1131 : f_beat;
    assign _6261 = f_policy == _1331;
    assign _6263 = _6261 ? _1131 : f_beat;
    assign _2448 = f_changed_all & f_watch;
    assign _2450 = _2448 == _1339;
    assign _2451 = ~ _2450;
    assign _2446 = ~ _1247;
    assign _2447 = f_in_eval & _2446;
    assign f_unexp_now = _2447 & _2451;
    assign _3692 = ~ f_amb_now;
    assign _3693 = _2445 & _3692;
    assign _3695 = _3693 ? _3334 : _3691;
    assign _3696 = _1247 ? _3691 : _3695;
    assign _3691 = _2228 ? _1123 : _2443;
    assign _3689 = _340 == _1331;
    assign _3697 = _3689 ? _3696 : _3691;
    assign _118 = _3697;
    always @(posedge _333) begin
        if (_331)
            _2443 <= _1123;
        else
            _2443 <= _118;
    end
    assign _2444 = ~ _2443;
    assign _6252 = 16'b0000000000000001;
    assign _6253 = _391 + _6252;
    assign _6249 = _391 == _1120;
    assign _6250 = ~ _6249;
    assign _6251 = _6210 & _6250;
    assign _6254 = _6251 ? _6253 : _391;
    assign _6194 = _751[26:24];
    assign _6192 = _768[93:91];
    assign _6191 = _762[93:91];
    assign _6190 = _756[93:91];
    assign _6189 = _356[93:91];
    assign _1056 = f_chgmask2 & f_multi_eff;
    assign _1058 = _1056 == _1339;
    assign _1049 = _1006 == _1120;
    assign _1045 = _1006 == _1230;
    assign _1046 = _1045 & _1026;
    assign _1043 = _942 == _1002;
    assign _1047 = _1043 | _1046;
    assign _1050 = _941 ? _1049 : _1047;
    assign _1040 = _657[3:0];
    assign _1042 = _1040 == _2100;
    assign _1051 = _1042 | _1050;
    assign _1038 = _1006 == _1120;
    assign _1034 = _1006 == _1230;
    assign _1035 = _1034 & _1026;
    assign _1032 = _942 == _1002;
    assign _1036 = _1032 | _1035;
    assign _1039 = _941 ? _1038 : _1036;
    assign _1030 = _993 == _1120;
    always @(posedge _333) begin
        if (_331)
            _1024 <= _1131;
        else
            _1024 <= _985;
    end
    assign _1025 = { _1138,
                     _1024 };
    assign _1026 = _939 < _1025;
    assign _1020 = _993 == _1230;
    assign _1027 = _1020 & _1026;
    assign _1018 = _942 == _990;
    assign _1028 = _1018 | _1027;
    assign _1031 = _941 ? _1030 : _1028;
    assign _1017 = _762[104:103];
    always @* begin
        case (_1017)
        0:
            _1052 <= vdd;
        1:
            _1052 <= _1031;
        2:
            _1052 <= _1039;
        default:
            _1052 <= _1051;
        endcase
    end
    assign _1016 = ~ _701;
    assign _1053 = _1016 | _1052;
    assign _1013 = _762[62:62];
    assign _1011 = _762[61:58];
    always @* begin
        case (_1011)
        0:
            _1012 <= vdd;
        1:
            _1012 <= _642;
        2:
            _1012 <= _646;
        3:
            _1012 <= _650;
        4:
            _1012 <= _652;
        5:
            _1012 <= _654;
        6:
            _1012 <= _658;
        7:
            _1012 <= _664;
        8:
            _1012 <= _669;
        9:
            _1012 <= _672;
        10:
            _1012 <= _675;
        11:
            _1012 <= _678;
        12:
            _1012 <= _683;
        13:
            _1012 <= _686;
        14:
            _1012 <= _689;
        default:
            _1012 <= _692;
        endcase
    end
    assign _1014 = _1012 ^ _1013;
    assign _1006 = _762[57:42];
    assign _1008 = _1006 == _1120;
    assign _997 = _943[57:42];
    assign _998 = { gnd,
                    _997 };
    assign _999 = _998 + _986;
    always @(posedge _333) begin
        if (_331)
            _1002 <= _1190;
        else
            _1002 <= _999;
    end
    assign _1003 = _1002 < _942;
    assign _1004 = ~ _1003;
    assign _993 = _762[41:26];
    assign _995 = _993 == _1230;
    assign _977 = _947[0:0];
    assign _979 = _977 ? _604 : _1131;
    assign _974 = _947[1:1];
    assign _976 = _974 ? _583 : _1131;
    assign _980 = _976 < _979;
    assign _981 = _980 ? _979 : _976;
    assign _969 = _947[2:2];
    assign _971 = _969 ? _560 : _1131;
    assign _966 = _947[3:3];
    assign _968 = _966 ? _539 : _1131;
    assign _972 = _968 < _971;
    assign _973 = _972 ? _971 : _968;
    assign _982 = _973 < _981;
    assign _983 = _982 ? _981 : _973;
    assign _959 = _947[4:4];
    assign _961 = _959 ? _514 : _1131;
    assign _956 = _947[5:5];
    assign _958 = _956 ? _493 : _1131;
    assign _962 = _958 < _961;
    assign _963 = _962 ? _961 : _958;
    assign _951 = _947[6:6];
    assign _953 = _951 ? _470 : _1131;
    assign _947 = _943[23:16];
    assign _948 = _947[7:7];
    assign _950 = _948 ? _449 : _1131;
    assign _954 = _950 < _953;
    assign _955 = _954 ? _953 : _950;
    assign _964 = _955 < _963;
    assign _965 = _964 ? _963 : _955;
    assign _984 = _965 < _983;
    assign _985 = _984 ? _983 : _965;
    assign _986 = { _1174,
                    _985 };
    assign _943 = _424[399:288];
    assign _944 = _943[41:26];
    assign _945 = { gnd,
                    _944 };
    assign _987 = _945 + _986;
    always @(posedge _333) begin
        if (_331)
            _990 <= _1190;
        else
            _990 <= _987;
    end
    assign _942 = { gnd,
                    _939 };
    assign _991 = _942 < _990;
    assign _992 = ~ _991;
    assign _996 = _992 | _995;
    assign _1005 = _996 & _1004;
    assign _938 = _762[25:24];
    always @* begin
        case (_938)
        0:
            _939 <= _391;
        1:
            _939 <= _394;
        2:
            _939 <= _397;
        default:
            _939 <= _397;
        endcase
    end
    assign _941 = _939 == _1120;
    assign _1009 = _941 ? _1008 : _1005;
    assign _932 = f_changed_all & f_chgmask2;
    assign _934 = _932 == _1339;
    assign _935 = ~ _934;
    assign _931 = f_chgmask2 == _1339;
    assign _936 = _931 | _935;
    assign _925 = _762[7:0];
    assign _923 = _762[15:8];
    assign _924 = _363 ^ _923;
    assign _926 = _924 & _925;
    assign _928 = _926 == _1339;
    assign _929 = f_valid2 & _928;
    assign _937 = _929 & _936;
    assign _1010 = _937 & _1009;
    assign _1015 = _1010 & _1014;
    assign _1054 = _1015 & _1053;
    assign _1055 = f_in_eval & _1054;
    assign _1059 = _1055 & _1058;
    assign f_fire2 = _1059 & _783;
    assign _1063 = f_fire2 ? _1331 : _1389;
    assign f_policy = _751[59:58];
    assign _782 = f_policy == _1330;
    assign f_chgmask3 = _768[23:16];
    assign f_valid3 = _768[111:111];
    assign _772 = f_valid3 ? f_chgmask3 : _1339;
    assign f_chgmask2 = _762[23:16];
    assign f_valid2 = _762[111:111];
    assign _766 = f_valid2 ? f_chgmask2 : _1339;
    assign _760 = f_valid1 ? f_chgmask1 : _1339;
    assign f_chgmask0 = _356[23:16];
    assign _754 = f_valid0 ? f_chgmask0 : _1339;
    assign f_watch = _751[57:50];
    assign _755 = f_watch | _754;
    assign _761 = _755 | _760;
    assign _767 = _761 | _766;
    assign f_relevant = _767 | _772;
    assign _774 = f_multi_eff & f_relevant;
    assign _776 = _774 == _1339;
    assign _777 = ~ _776;
    assign f_amb_now = f_in_eval & _777;
    assign _779 = ~ f_amb_now;
    assign _783 = _779 | _782;
    assign _745 = _376 & f_chg_now;
    assign _3702 = _376 & f_chg_now;
    assign _3703 = _744 | _3702;
    assign _3699 = _340 == _1331;
    assign _3701 = _3699 ? _1339 : _744;
    assign _3698 = _340 == _1330;
    assign _3704 = _3698 ? _3703 : _3701;
    assign _3706 = _2221 ? _1339 : _3704;
    assign _119 = _3706;
    always @(posedge _333) begin
        if (_331)
            _744 <= _1339;
        else
            _744 <= _119;
    end
    assign f_multi_eff = _744 | _745;
    assign _918 = f_chgmask1 & f_multi_eff;
    assign _920 = _918 == _1339;
    assign _911 = _868 == _1120;
    assign _907 = _868 == _1230;
    assign _908 = _907 & _888;
    assign _905 = _804 == _864;
    assign _909 = _905 | _908;
    assign _912 = _803 ? _911 : _909;
    assign _902 = _657[3:0];
    assign _904 = _902 == _2100;
    assign _913 = _904 | _912;
    assign _900 = _868 == _1120;
    assign _896 = _868 == _1230;
    assign _897 = _896 & _888;
    assign _894 = _804 == _864;
    assign _898 = _894 | _897;
    assign _901 = _803 ? _900 : _898;
    assign _892 = _855 == _1120;
    always @(posedge _333) begin
        if (_331)
            _886 <= _1131;
        else
            _886 <= _847;
    end
    assign _887 = { _1138,
                    _886 };
    assign _888 = _801 < _887;
    assign _882 = _855 == _1230;
    assign _889 = _882 & _888;
    assign _880 = _804 == _852;
    assign _890 = _880 | _889;
    assign _893 = _803 ? _892 : _890;
    assign _879 = _756[104:103];
    always @* begin
        case (_879)
        0:
            _914 <= vdd;
        1:
            _914 <= _893;
        2:
            _914 <= _901;
        default:
            _914 <= _913;
        endcase
    end
    assign _3707 = _1250[1:0];
    assign _3708 = _2221 ? _3707 : _699;
    assign _120 = _3708;
    always @(posedge _333) begin
        if (_331)
            _699 <= _2229;
        else
            _699 <= _120;
    end
    assign _701 = _699 == _1331;
    assign _878 = ~ _701;
    assign _915 = _878 | _914;
    assign _875 = _756[62:62];
    assign _3712 = _3431 ? _3334 : _3710;
    assign _3710 = _3415 ? _3334 : _692;
    assign _3713 = _1557 ? _3712 : _3710;
    assign _3715 = _3401 ? _1123 : _3713;
    assign _3717 = _3170 ? _1123 : _3715;
    assign _121 = _3717;
    always @(posedge _333) begin
        if (_331)
            _692 <= _1123;
        else
            _692 <= _121;
    end
    assign _3732 = _3724 ^ _3731;
    assign _3740 = _3732 & _3739;
    assign _3742 = _3740 == _1230;
    assign _3719 = ~ _3718;
    assign _3743 = _3719 & _3742;
    assign _3745 = _3743 ? _3334 : _689;
    assign _3746 = _1571 ? _3745 : _689;
    assign _3747 = _3431 ? _689 : _3746;
    assign _3748 = _1557 ? _3747 : _689;
    assign _3750 = _3401 ? _1123 : _3748;
    assign _3752 = _3170 ? _1123 : _3750;
    assign _122 = _3752;
    always @(posedge _333) begin
        if (_331)
            _689 <= _1123;
        else
            _689 <= _122;
    end
    assign _3760 = _269[1:1];
    assign _3761 = ~ _3760;
    assign _3756 = _1387[4:0];
    assign _3758 = _3756 == _2661;
    assign _3753 = _1387[5:5];
    assign _3755 = _3753 == _3334;
    assign _3759 = _3755 & _3758;
    assign _3762 = _3759 & _3761;
    assign _3763 = _3762 ? _1317 : _3738;
    assign _3764 = _3541 ? _3763 : _3738;
    assign _123 = _3764;
    always @(posedge _333) begin
        if (_331)
            _3738 <= _1339;
        else
            _3738 <= _123;
    end
    assign _3772 = _269[1:1];
    assign _3773 = ~ _3772;
    assign _3768 = _1387[4:0];
    assign _3770 = _3768 == _2667;
    assign _3765 = _1387[5:5];
    assign _3767 = _3765 == _3334;
    assign _3771 = _3767 & _3770;
    assign _3774 = _3771 & _3773;
    assign _3775 = _3774 ? _1317 : _3735;
    assign _3776 = _3541 ? _3775 : _3735;
    assign _124 = _3776;
    always @(posedge _333) begin
        if (_331)
            _3735 <= _1339;
        else
            _3735 <= _124;
    end
    assign _3739 = { _3735,
                     _3738 };
    assign _3784 = _269[1:1];
    assign _3785 = ~ _3784;
    assign _3780 = _1387[4:0];
    assign _3782 = _3780 == _2649;
    assign _3777 = _1387[5:5];
    assign _3779 = _3777 == _3334;
    assign _3783 = _3779 & _3782;
    assign _3786 = _3783 & _3785;
    assign _3787 = _3786 ? _1317 : _3730;
    assign _3788 = _3541 ? _3787 : _3730;
    assign _125 = _3788;
    always @(posedge _333) begin
        if (_331)
            _3730 <= _1339;
        else
            _3730 <= _125;
    end
    assign _3796 = _269[1:1];
    assign _3797 = ~ _3796;
    assign _3792 = _1387[4:0];
    assign _3794 = _3792 == _2655;
    assign _3789 = _1387[5:5];
    assign _3791 = _3789 == _3334;
    assign _3795 = _3791 & _3794;
    assign _3798 = _3795 & _3797;
    assign _3799 = _3798 ? _1317 : _3727;
    assign _3800 = _3541 ? _3799 : _3727;
    assign _126 = _3800;
    always @(posedge _333) begin
        if (_331)
            _3727 <= _1339;
        else
            _3727 <= _126;
    end
    assign _3731 = { _3727,
                     _3730 };
    assign _3839 = g_crc_0[31:16];
    assign _3840 = _3839 ^ _3731;
    assign _3841 = _3840 & _3739;
    assign _3843 = _3841 == _1230;
    assign _3814 = _1731 == _3813;
    assign _3815 = ~ _3814;
    assign _3817 = _3807 ? _3816 : g_crc_bad;
    assign _3818 = _1571 ? _3817 : g_crc_bad;
    assign _3819 = _3431 ? g_crc_bad : _3818;
    assign _3820 = _1557 ? _3819 : g_crc_bad;
    assign _3822 = _3401 ? _1123 : _3820;
    assign _127 = _3822;
    always @(posedge _333) begin
        if (_331)
            g_crc_bad <= _1123;
        else
            g_crc_bad <= _127;
    end
    assign _3816 = g_crc_bad | _3815;
    assign _3833 = ~ _3816;
    assign _3831 = 6'b000001;
    assign _3832 = g_left_0 == _3831;
    assign _3834 = _3832 ? _3833 : _686;
    assign _3835 = _3807 ? _3834 : _686;
    assign _3836 = _1571 ? _3835 : _686;
    assign _3837 = _3431 ? _686 : _3836;
    assign _3838 = _1557 ? _3837 : _686;
    assign _3826 = ~ _3170;
    assign _3824 = ~ _3401;
    assign _3823 = _1612 & _3718;
    assign _3825 = _3823 & _3824;
    assign _3827 = _3825 & _3826;
    assign _128 = _3827;
    always @(posedge _333) begin
        if (_331)
            g_resid_chk <= _1123;
        else
            g_resid_chk <= _128;
    end
    assign _3844 = g_resid_chk ? _3843 : _3838;
    assign _3846 = _3401 ? _1123 : _3844;
    assign _3848 = _3170 ? _1123 : _3846;
    assign _129 = _3848;
    always @(posedge _333) begin
        if (_331)
            _686 <= _1123;
        else
            _686 <= _129;
    end
    assign _3852 = _3392 ? _3334 : _3850;
    assign _3850 = _3376 ? _3334 : _678;
    assign _3853 = _1851 ? _3852 : _3850;
    assign _3855 = _3362 ? _1123 : _3853;
    assign _3857 = _3128 ? _1123 : _3855;
    assign _130 = _3857;
    always @(posedge _333) begin
        if (_331)
            _678 <= _1123;
        else
            _678 <= _130;
    end
    assign _3872 = _3864 ^ _3871;
    assign _3880 = _3872 & _3879;
    assign _3882 = _3880 == _1230;
    assign _3859 = ~ _3858;
    assign _3883 = _3859 & _3882;
    assign _3885 = _3883 ? _3334 : _675;
    assign _3886 = _1865 ? _3885 : _675;
    assign _3887 = _3392 ? _675 : _3886;
    assign _3888 = _1851 ? _3887 : _675;
    assign _3890 = _3362 ? _1123 : _3888;
    assign _3892 = _3128 ? _1123 : _3890;
    assign _131 = _3892;
    always @(posedge _333) begin
        if (_331)
            _675 <= _1123;
        else
            _675 <= _131;
    end
    assign _3900 = _269[0:0];
    assign _3901 = ~ _3900;
    assign _3896 = _1387[4:0];
    assign _3898 = _3896 == _2661;
    assign _3893 = _1387[5:5];
    assign _3895 = _3893 == _1123;
    assign _3899 = _3895 & _3898;
    assign _3902 = _3899 & _3901;
    assign _3903 = _3902 ? _1317 : _3878;
    assign _3904 = _3541 ? _3903 : _3878;
    assign _132 = _3904;
    always @(posedge _333) begin
        if (_331)
            _3878 <= _1339;
        else
            _3878 <= _132;
    end
    assign _3912 = _269[0:0];
    assign _3913 = ~ _3912;
    assign _3908 = _1387[4:0];
    assign _3910 = _3908 == _2667;
    assign _3905 = _1387[5:5];
    assign _3907 = _3905 == _1123;
    assign _3911 = _3907 & _3910;
    assign _3914 = _3911 & _3913;
    assign _3915 = _3914 ? _1317 : _3875;
    assign _3916 = _3541 ? _3915 : _3875;
    assign _133 = _3916;
    always @(posedge _333) begin
        if (_331)
            _3875 <= _1339;
        else
            _3875 <= _133;
    end
    assign _3879 = { _3875,
                     _3878 };
    assign _3924 = _269[0:0];
    assign _3925 = ~ _3924;
    assign _3920 = _1387[4:0];
    assign _3922 = _3920 == _2649;
    assign _3917 = _1387[5:5];
    assign _3919 = _3917 == _1123;
    assign _3923 = _3919 & _3922;
    assign _3926 = _3923 & _3925;
    assign _3927 = _3926 ? _1317 : _3870;
    assign _3928 = _3541 ? _3927 : _3870;
    assign _134 = _3928;
    always @(posedge _333) begin
        if (_331)
            _3870 <= _1339;
        else
            _3870 <= _134;
    end
    assign _3936 = _269[0:0];
    assign _3937 = ~ _3936;
    assign _3932 = _1387[4:0];
    assign _3934 = _3932 == _2655;
    assign _3929 = _1387[5:5];
    assign _3931 = _3929 == _1123;
    assign _3935 = _3931 & _3934;
    assign _3938 = _3935 & _3937;
    assign _3939 = _3938 ? _1317 : _3867;
    assign _3940 = _3541 ? _3939 : _3867;
    assign _135 = _3940;
    always @(posedge _333) begin
        if (_331)
            _3867 <= _1339;
        else
            _3867 <= _135;
    end
    assign _3871 = { _3867,
                     _3870 };
    assign _3979 = g_crc[31:16];
    assign _3980 = _3979 ^ _3871;
    assign _3981 = _3980 & _3879;
    assign _3983 = _3981 == _1230;
    assign _3954 = _2006 == _3953;
    assign _3955 = ~ _3954;
    assign _3957 = _3947 ? _3956 : g_crc_bad_0;
    assign _3958 = _1865 ? _3957 : g_crc_bad_0;
    assign _3959 = _3392 ? g_crc_bad_0 : _3958;
    assign _3960 = _1851 ? _3959 : g_crc_bad_0;
    assign _3962 = _3362 ? _1123 : _3960;
    assign _136 = _3962;
    always @(posedge _333) begin
        if (_331)
            g_crc_bad_0 <= _1123;
        else
            g_crc_bad_0 <= _136;
    end
    assign _3956 = g_crc_bad_0 | _3955;
    assign _3973 = ~ _3956;
    assign _3972 = g_left == _3831;
    assign _3974 = _3972 ? _3973 : _672;
    assign _3975 = _3947 ? _3974 : _672;
    assign _3976 = _1865 ? _3975 : _672;
    assign _3977 = _3392 ? _672 : _3976;
    assign _3978 = _1851 ? _3977 : _672;
    assign _3966 = ~ _3128;
    assign _3964 = ~ _3362;
    assign _3963 = _1906 & _3858;
    assign _3965 = _3963 & _3964;
    assign _3967 = _3965 & _3966;
    assign _137 = _3967;
    always @(posedge _333) begin
        if (_331)
            g_resid_chk_0 <= _1123;
        else
            g_resid_chk_0 <= _137;
    end
    assign _3984 = g_resid_chk_0 ? _3983 : _3978;
    assign _3986 = _3362 ? _1123 : _3984;
    assign _3988 = _3128 ? _1123 : _3986;
    assign _138 = _3988;
    always @(posedge _333) begin
        if (_331)
            _672 <= _1123;
        else
            _672 <= _138;
    end
    assign _3990 = _3258 == _2075;
    assign _3991 = _3990 ? _1317 : _662;
    assign _3992 = _3256 ? _3991 : _662;
    assign _139 = _3992;
    always @(posedge _333) begin
        if (_331)
            _662 <= _1339;
        else
            _662 <= _139;
    end
    assign _663 = _662[6:0];
    assign _659 = _649[7:1];
    assign _664 = _659 == _663;
    assign _656 = 16'b1010110011100001;
    assign _3997 = _657[10:10];
    assign _3996 = _657[12:12];
    assign _3998 = _3996 ^ _3997;
    assign _3995 = _657[13:13];
    assign _3999 = _3995 ^ _3998;
    assign _3994 = _657[15:15];
    assign _4000 = _3994 ^ _3999;
    assign _3993 = _657[14:0];
    assign _4001 = { _3993,
                     _4000 };
    assign _140 = _4001;
    always @(posedge _333) begin
        if (_331)
            _657 <= _656;
        else
            _657 <= _140;
    end
    assign _658 = _657[0:0];
    assign _653 = 6'b100000;
    assign _4020 = _143 + _3831;
    assign _4018 = _143 - _3831;
    assign _4021 = _2531 ? _4020 : _4018;
    assign _2542 = _143 == _2473;
    assign _2543 = ~ _2542;
    assign _4003 = _1301 == _3093;
    assign _3615 = _1288 & _1293;
    assign _3616 = _3615 & _1298;
    assign _4004 = _3616 & _4003;
    assign _4007 = _4004 ? _3334 : _1123;
    assign _141 = _4007;
    always @(posedge _333) begin
        if (_331)
            _2540 <= _1123;
        else
            _2540 <= _141;
    end
    assign _2544 = _2540 & _2543;
    assign _2530 = ~ _654;
    assign _4014 = ~ _4013;
    assign _4010 = _3198 | f_eng_push;
    assign _4008 = _3156 | _3159;
    assign _4009 = _3120 | _4008;
    assign _4011 = _4009 | _4010;
    assign _4015 = _4011 & _4014;
    assign f_rx_push = _4015;
    assign _2531 = f_rx_push & _2530;
    assign _4016 = _2531 ^ _2544;
    assign _4022 = _4016 ? _4021 : _143;
    always @(posedge _333) begin
        if (_331)
            _4025 <= _2473;
        else
            _4025 <= _4022;
    end
    assign _143 = _4025;
    assign _654 = _143 == _653;
    assign _650 = _649[0:0];
    assign _6005 = _645[7:1];
    assign _6006 = { vdd,
                     _6005 };
    assign _6003 = _5995[7:7];
    assign _6002 = _5995[6:6];
    assign _6001 = _5995[5:5];
    assign _6000 = _5995[4:4];
    assign _5999 = _5995[3:3];
    assign _5998 = _5995[2:2];
    assign _5997 = _5995[1:1];
    assign _5996 = _5995[0:0];
    assign _6004 = { _5996,
                     _5997,
                     _5998,
                     _5999,
                     _6000,
                     _6001,
                     _6002,
                     _6003 };
    assign _5988 = _275 + _3831;
    assign _5986 = _275 - _3831;
    assign _5989 = _4050 ? _5988 : _5986;
    assign _3123 = _275 == _653;
    assign _4049 = ~ _3123;
    assign _4046 = ~ _3121;
    assign _4031 = _4028 ? _3334 : _1123;
    assign _144 = _4031;
    always @(posedge _333) begin
        if (_331)
            _3505 <= _1123;
        else
            _3505 <= _144;
    end
    assign _4047 = _3505 & _4046;
    assign _3118 = _1913 & _1743;
    assign _3119 = ~ _3118;
    assign _1949 = ~ _1906;
    assign _1943 = g_bitpos + _3069;
    assign _1938 = ~ _1864;
    assign g_tx_bit = _1928 & _1936;
    assign _1939 = g_tx_bit & _1938;
    assign _1940 = _1939 & g_data_left;
    assign _1941 = _1900 | _1940;
    assign _1944 = _1941 ? _1943 : g_bitpos;
    assign _1946 = _1944 == _1131;
    assign _1947 = ~ _1946;
    assign _1909 = _1908 & _1743;
    assign _1948 = _1909 & _1947;
    assign _1950 = _1948 & _1949;
    always @(posedge _333) begin
        if (_331)
            _1953 <= _1123;
        else
            _1953 <= _1950;
    end
    assign _1905 = g_bitpos == _3105;
    assign _1892 = g_cnt[5:0];
    assign _1897 = _1892 < _1896;
    assign _1898 = ~ _1897;
    assign _1888 = g_cnt[15:6];
    assign _1890 = _1888 == _1135;
    assign _1891 = ~ _1890;
    assign _1899 = _1891 | _1898;
    assign _5970 = ~ _1745;
    assign _5971 = _1743 & _5970;
    assign _5972 = _5971 | _1915;
    assign _5975 = _5972 ? _1330 : _1331;
    assign _5963 = ~ _1936;
    assign _5964 = _1928 & _5963;
    assign _5965 = _669 | _5964;
    assign _5966 = _5965 | _5955;
    assign _5968 = _5966 ? _1331 : _5962;
    assign _5949 = g_run + _3069;
    assign _5946 = g_run + _3069;
    assign _5942 = vdd == g_last;
    assign _5940 = g_run == _1131;
    assign _5941 = ~ _5940;
    assign _5943 = _5941 & _5942;
    assign _5947 = _5943 ? _5946 : _3069;
    assign _5938 = _1855 == _1331;
    assign _5950 = _5938 ? _5949 : _5947;
    assign _5951 = _5950 == _1862;
    assign _5932 = g_run + _3069;
    assign _5928 = gnd == g_last;
    assign _5926 = g_run == _1131;
    assign _5927 = ~ _5926;
    assign _5929 = _5927 & _5928;
    assign _5933 = _5929 ? _5932 : _3069;
    assign _5924 = _1855 == _1331;
    assign _5935 = _5924 ? _1131 : _5933;
    assign _5936 = _5935 == _1862;
    assign _5952 = _2006 ? _5951 : _5936;
    assign _5953 = _1858 & _5952;
    assign _5954 = ~ _5953;
    assign _5920 = g_left == _3831;
    assign _5918 = g_left == _2473;
    assign _5921 = _3947 ? _5920 : _5918;
    assign _5913 = g_cnt + _6252;
    assign _5914 = _5913 == _1885;
    assign _5911 = g_cnt == _1885;
    assign _5915 = _1887 ? _5914 : _5911;
    assign _5909 = ~ _3392;
    assign _5910 = _1851 & _5909;
    assign _5916 = _5910 & _5915;
    assign _5922 = _5916 & _5921;
    assign _5955 = _5922 & _5954;
    assign _5957 = _5955 ? _1389 : _5908;
    assign _5959 = _3392 ? _2229 : _5957;
    assign _5905 = _1936 ? _5903 : _1389;
    assign _5899 = _1770 & _1768;
    assign _5901 = _5899 ? _1331 : g_mode_0;
    assign _5903 = _1917 ? _1331 : _5901;
    assign _5906 = _1928 ? _5905 : _5903;
    assign _4270 = _1936 ? _4269 : _4034;
    assign _4271 = _1928 ? _4270 : _4034;
    assign _145 = _4271;
    always @(posedge _333) begin
        if (_331)
            _4034 <= _1123;
        else
            _4034 <= _145;
    end
    assign _4283 = ~ _4269;
    assign _4281 = ~ f_lane0_out;
    assign _4282 = _4269 ? f_lane0_out : _4281;
    always @* begin
        case (_1771)
        0:
            _4284 <= _4269;
        1:
            _4284 <= _4282;
        2:
            _4284 <= _4283;
        default:
            _4284 <= _4269;
        endcase
    end
    assign _4285 = _1936 ? _4284 : _3334;
    assign _4286 = _1928 ? _4285 : f_lane0_out;
    assign _4278 = ~ _1927;
    assign _4275 = _1771 == _1331;
    assign _4272 = ~ _1743;
    assign _4273 = _1739 & _4272;
    assign _4276 = _4273 & _4275;
    assign _4277 = _4276 & _1850;
    assign _4279 = _4277 & _4278;
    assign _4287 = _4279 ? _4034 : _4286;
    assign _4289 = _3376 ? _3334 : _4287;
    assign _4291 = _1908 ? _3334 : _4289;
    assign _4293 = _3362 ? _3334 : _4291;
    assign _4295 = _3128 ? _3334 : _4293;
    assign _146 = _4295;
    always @(posedge _333) begin
        if (_331)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _146;
    end
    assign _3374 = _1761 == f_lane0_out;
    assign _3375 = ~ _3374;
    assign _1826 = _1811 == _1230;
    assign _1823 = _1822 == _1811;
    assign _1816 = _1780 == _1811;
    assign _1824 = _1815 ? _1823 : _1816;
    assign _1827 = _1776 ? _1826 : _1824;
    assign _1850 = _1745 ? _1849 : _1827;
    assign _3370 = _1771 == _1331;
    assign _3371 = ~ _3370;
    assign _3367 = ~ _1745;
    assign _3365 = _1742[6:6];
    assign _5873 = ~ _1451;
    assign _5874 = _1449 & _5873;
    assign _5875 = _5874 | _1621;
    assign _5878 = _5875 ? _1330 : _1331;
    assign _5866 = ~ _1642;
    assign _5867 = _1634 & _5866;
    assign _5868 = _683 | _5867;
    assign _5869 = _5868 | _5858;
    assign _5871 = _5869 ? _1331 : _5865;
    assign _5852 = g_run_0 + _3069;
    assign _5849 = g_run_0 + _3069;
    assign _5845 = vdd == g_last_0;
    assign _5843 = g_run_0 == _1131;
    assign _5844 = ~ _5843;
    assign _5846 = _5844 & _5845;
    assign _5850 = _5846 ? _5849 : _3069;
    assign _5841 = _1561 == _1331;
    assign _5853 = _5841 ? _5852 : _5850;
    assign _5854 = _5853 == _1568;
    assign _5835 = g_run_0 + _3069;
    assign _5831 = gnd == g_last_0;
    assign _5829 = g_run_0 == _1131;
    assign _5830 = ~ _5829;
    assign _5832 = _5830 & _5831;
    assign _5836 = _5832 ? _5835 : _3069;
    assign _5827 = _1561 == _1331;
    assign _5838 = _5827 ? _1131 : _5836;
    assign _5839 = _5838 == _1568;
    assign _5855 = _1731 ? _5854 : _5839;
    assign _5856 = _1564 & _5855;
    assign _5857 = ~ _5856;
    assign _5823 = g_left_0 == _3831;
    assign _5821 = g_left_0 == _2473;
    assign _5824 = _3807 ? _5823 : _5821;
    assign _5816 = g_cnt_0 + _6252;
    assign _5817 = _5816 == _1591;
    assign _5814 = g_cnt_0 == _1591;
    assign _5818 = _1593 ? _5817 : _5814;
    assign _5812 = ~ _3431;
    assign _5813 = _1557 & _5812;
    assign _5819 = _5813 & _5818;
    assign _5825 = _5819 & _5824;
    assign _5858 = _5825 & _5857;
    assign _5860 = _5858 ? _1389 : _5811;
    assign _5862 = _3431 ? _2229 : _5860;
    assign _5808 = _1642 ? _5806 : _1389;
    assign _5802 = _1476 & _1474;
    assign _5804 = _5802 ? _1331 : g_mode;
    assign _5806 = _1623 ? _1331 : _5804;
    assign _5809 = _1634 ? _5808 : _5806;
    assign _4326 = _1642 ? _4325 : _4298;
    assign _4327 = _1634 ? _4326 : _4298;
    assign _147 = _4327;
    always @(posedge _333) begin
        if (_331)
            _4298 <= _1123;
        else
            _4298 <= _147;
    end
    assign _4339 = ~ _4325;
    assign _4337 = ~ f_lane1_out;
    assign _4338 = _4325 ? f_lane1_out : _4337;
    always @* begin
        case (_1477)
        0:
            _4340 <= _4325;
        1:
            _4340 <= _4338;
        2:
            _4340 <= _4339;
        default:
            _4340 <= _4325;
        endcase
    end
    assign _4341 = _1642 ? _4340 : _3334;
    assign _4342 = _1634 ? _4341 : f_lane1_out;
    assign _4334 = ~ _1633;
    assign _4331 = _1477 == _1331;
    assign _4328 = ~ _1449;
    assign _4329 = _1445 & _4328;
    assign _4332 = _4329 & _4331;
    assign _4333 = _4332 & _1556;
    assign _4335 = _4333 & _4334;
    assign _4343 = _4335 ? _4298 : _4342;
    assign _4345 = _3415 ? _3334 : _4343;
    assign _4347 = _1614 ? _3334 : _4345;
    assign _4349 = _3401 ? _3334 : _4347;
    assign _4351 = _3170 ? _3334 : _4349;
    assign _148 = _4351;
    always @(posedge _333) begin
        if (_331)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _148;
    end
    assign _3413 = _1467 == f_lane1_out;
    assign _3414 = ~ _3413;
    assign _3409 = _1477 == _1331;
    assign _3410 = ~ _3409;
    assign _3406 = ~ _1451;
    assign _3404 = _1448[6:6];
    assign _3402 = ~ _1449;
    assign _3403 = _1445 & _3402;
    assign _3405 = _3403 & _3404;
    assign _3407 = _3405 & _3406;
    assign _3411 = _3407 & _3410;
    assign _3412 = _3411 & _1556;
    assign _3415 = _3412 & _3414;
    assign _5811 = _3415 ? _2229 : _5809;
    assign _1532 = _1517 == _1230;
    assign _1529 = _1528 == _1517;
    assign _1522 = _1486 == _1517;
    assign _1520 = ~ _1476;
    assign _1511 = _1494[15:2];
    assign _1512 = { _2229,
                     _1511 };
    assign _1508 = _1494[15:1];
    assign _1509 = { _1123,
                     _1508 };
    assign _1513 = _1509 + _1512;
    assign _1505 = _1494[15:1];
    assign _1506 = { _1123,
                     _1505 };
    assign _1503 = _1449 & _1479;
    assign _1514 = _1503 ? _1513 : _1506;
    always @(posedge _333) begin
        if (_331)
            _1517 <= _1230;
        else
            _1517 <= _1514;
    end
    assign _1518 = _1486 < _1517;
    assign _1495 = _1494[15:2];
    assign _1496 = { _2229,
                     _1495 };
    always @(posedge _333) begin
        if (_331)
            _1499 <= _1230;
        else
            _1499 <= _1496;
    end
    assign _5766 = ~ _1476;
    assign _5767 = _1519 & _5766;
    assign _5768 = _5767 ? _1528 : _1486;
    assign _5770 = _1482 ? _1230 : _5768;
    assign _5772 = _5770 + _6252;
    assign _4397 = _4391 == _1190;
    assign _4393 = { gnd,
                     _1528 };
    assign _4394 = _4393 == _4391;
    assign _4387 = { gnd,
                     _1494 };
    always @(posedge _333) begin
        if (_331)
            _4390 <= _1190;
        else
            _4390 <= _4387;
    end
    assign _4382 = 17'b00000000000000001;
    assign _4381 = { gnd,
                     _1494 };
    assign _4383 = _4381 - _4382;
    always @(posedge _333) begin
        if (_331)
            _4386 <= _1190;
        else
            _4386 <= _4383;
    end
    assign _4362 = _269[1:1];
    assign _4363 = ~ _4362;
    assign _4358 = _1387[4:0];
    assign _4360 = _4358 == _2565;
    assign _4355 = _1387[5:5];
    assign _4357 = _4355 == _3334;
    assign _4361 = _4357 & _4360;
    assign _4364 = _4361 & _4363;
    assign _4365 = _4364 ? _1317 : _4354;
    assign _4366 = _3541 ? _4365 : _4354;
    assign _149 = _4366;
    always @(posedge _333) begin
        if (_331)
            _4354 <= _1339;
        else
            _4354 <= _149;
    end
    assign _4401 = { gnd,
                     _4354 };
    assign _4403 = _4402[7:0];
    assign _4404 = _4399 ? _4403 : _4375;
    assign _4405 = _4372 ? _4404 : _4375;
    assign _4407 = _3401 ? _1339 : _4405;
    assign _150 = _4407;
    always @(posedge _333) begin
        if (_331)
            _4375 <= _1339;
        else
            _4375 <= _150;
    end
    assign _4400 = { gnd,
                     _4375 };
    assign _4402 = _4400 + _4401;
    assign _4408 = _4402[8:8];
    assign _4409 = _4399 ? _4408 : _4380;
    assign _4410 = _4372 ? _4409 : _4380;
    assign _4412 = _3401 ? _1123 : _4410;
    assign _151 = _4412;
    always @(posedge _333) begin
        if (_331)
            _4380 <= _1123;
        else
            _4380 <= _151;
    end
    assign _4391 = _4380 ? _4390 : _4386;
    assign _4377 = { gnd,
                     _1486 };
    assign _4392 = _4377 == _4391;
    assign _4395 = _1521 ? _4394 : _4392;
    assign _4398 = _1482 ? _4397 : _4395;
    assign _4376 = ~ _1451;
    assign _4399 = _4376 & _4398;
    assign _5774 = _4399 ? _1230 : _5772;
    assign _4371 = ~ _1451;
    assign _5752 = ~ _1716;
    assign _5745 = _2152 ? _3334 : _2147;
    assign _3323 = ~ _3322;
    assign _3316 = g_bitpos_0 == _1131;
    assign _1568 = _1560[4:2];
    assign _5698 = g_run_0 + _3069;
    assign _5699 = _1731 ? _5698 : _1131;
    assign _5694 = g_run_0 + _3069;
    assign _5690 = _1731 == g_last_0;
    assign _5688 = g_run_0 == _1131;
    assign _5689 = ~ _5688;
    assign _5691 = _5689 & _5690;
    assign _5695 = _5691 ? _5694 : _3069;
    assign _5686 = _1561 == _1331;
    assign _5700 = _5686 ? _5699 : _5695;
    assign _5701 = _3431 ? _5684 : _5700;
    assign _5680 = g_run_0 + _3069;
    assign _5681 = _4325 ? _5680 : _1131;
    assign _5676 = g_run_0 + _3069;
    assign _5672 = _4325 == g_last_0;
    assign _5670 = g_run_0 == _1131;
    assign _5671 = ~ _5670;
    assign _5673 = _5671 & _5672;
    assign _5677 = _5673 ? _5676 : _3069;
    assign _5668 = _1561 == _1331;
    assign _5682 = _5668 ? _5681 : _5677;
    assign _4432 = _4431 ? _4429 : g_lim;
    assign _4433 = g_len_cap ? _4432 : g_lim;
    assign _152 = _4433;
    always @(posedge _333) begin
        if (_331)
            g_lim <= _1339;
        else
            g_lim <= _152;
    end
    assign _1590 = { _1339,
                     g_lim };
    assign _4441 = _269[1:1];
    assign _4442 = ~ _4441;
    assign _4437 = _1387[4:0];
    assign _4439 = _4437 == _2673;
    assign _4434 = _1387[5:5];
    assign _4436 = _4434 == _3334;
    assign _4440 = _4436 & _4439;
    assign _4443 = _4440 & _4442;
    assign _4444 = _4443 ? _1317 : _1584;
    assign _4445 = _3541 ? _4444 : _1584;
    assign _153 = _4445;
    always @(posedge _333) begin
        if (_331)
            _1584 <= _1339;
        else
            _1584 <= _153;
    end
    assign _4453 = _269[1:1];
    assign _4454 = ~ _4453;
    assign _4449 = _1387[4:0];
    assign _4451 = _4449 == _2679;
    assign _4446 = _1387[5:5];
    assign _4448 = _4446 == _3334;
    assign _4452 = _4448 & _4451;
    assign _4455 = _4452 & _4454;
    assign _4456 = _4455 ? _1317 : _1581;
    assign _4457 = _3541 ? _4456 : _1581;
    assign _154 = _4457;
    always @(posedge _333) begin
        if (_331)
            _1581 <= _1339;
        else
            _1581 <= _154;
    end
    assign _1585 = { _1581,
                     _1584 };
    assign _3723 = g_sr[14:0];
    assign _3724 = { _3723,
                     _1731 };
    assign _4458 = _1571 ? _3724 : g_sr;
    assign _4459 = _3431 ? g_sr : _4458;
    assign _4460 = _1557 ? _4459 : g_sr;
    assign _4462 = _3401 ? _1230 : _4460;
    assign _155 = _4462;
    always @(posedge _333) begin
        if (_331)
            g_sr <= _1230;
        else
            g_sr <= _155;
    end
    assign _4424 = g_sr[3:0];
    assign _4470 = _269[1:1];
    assign _4471 = ~ _4470;
    assign _4466 = _1387[4:0];
    assign _4468 = _4466 == _2691;
    assign _4463 = _1387[5:5];
    assign _4465 = _4463 == _3334;
    assign _4469 = _4465 & _4468;
    assign _4472 = _4469 & _4471;
    assign _4473 = _4472 ? _1317 : _4422;
    assign _4474 = _3541 ? _4473 : _4422;
    assign _156 = _4474;
    always @(posedge _333) begin
        if (_331)
            _4422 <= _1339;
        else
            _4422 <= _156;
    end
    assign _4423 = _4422[3:0];
    assign _4425 = _4423 < _4424;
    assign _4426 = _4425 ? _4423 : _4424;
    assign _4428 = { _1123,
                     _4426,
                     _1131 };
    assign _4418 = { _2229,
                     _1602 };
    assign _4429 = _4418 + _4428;
    assign _4430 = { _1339,
                     _4429 };
    assign _4431 = _4430 < _1585;
    assign _4500 = _4431 ? _3334 : g_len_known;
    assign _4482 = g_cnt_0[5:0];
    assign _4487 = _4482 == _4486;
    assign _4478 = g_cnt_0[15:6];
    assign _4480 = _4478 == _1135;
    assign _4476 = ~ _3718;
    assign _4475 = _1601[7:7];
    assign _4477 = _4475 & _4476;
    assign _4481 = _4477 & _4480;
    assign _4488 = _4481 & _4487;
    assign _4490 = _4488 ? _3334 : g_len_cap;
    assign _4491 = _1593 ? _4490 : g_len_cap;
    assign _4492 = _1571 ? _4491 : g_len_cap;
    assign _4493 = _3431 ? g_len_cap : _4492;
    assign _4494 = _1557 ? _4493 : g_len_cap;
    assign _4496 = g_len_cap ? _1123 : _4494;
    assign _4498 = _3401 ? _1123 : _4496;
    assign _157 = _4498;
    always @(posedge _333) begin
        if (_331)
            g_len_cap <= _1123;
        else
            g_len_cap <= _157;
    end
    assign _4501 = g_len_cap ? _4500 : g_len_known;
    assign _4503 = _3401 ? _1123 : _4501;
    assign _158 = _4503;
    always @(posedge _333) begin
        if (_331)
            g_len_known <= _1123;
        else
            g_len_known <= _158;
    end
    assign _1591 = g_len_known ? _1590 : _1585;
    assign _5660 = g_cnt_0 + _6252;
    assign _5661 = _1593 ? _5660 : _5658;
    assign _5662 = _1571 ? _5661 : _5658;
    assign _5643 = _3431 ? _5642 : _1731;
    assign _4322 = _4314[7:7];
    assign _4321 = _4314[6:6];
    assign _4320 = _4314[5:5];
    assign _4319 = _4314[4:4];
    assign _4318 = _4314[3:3];
    assign _4317 = _4314[2:2];
    assign _4316 = _4314[1:1];
    assign _4312 = _4304[7:7];
    assign _4311 = _4304[6:6];
    assign _4310 = _4304[5:5];
    assign _4309 = _4304[4:4];
    assign _4308 = _4304[3:3];
    assign _4307 = _4304[2:2];
    assign _4306 = _4304[1:1];
    assign _4526 = _306[127:120];
    assign _4525 = _306[119:112];
    assign _4524 = _306[111:104];
    assign _4523 = _306[103:96];
    assign _4522 = _306[95:88];
    assign _4521 = _306[87:80];
    assign _4520 = _306[79:72];
    assign _4519 = _306[71:64];
    assign _4518 = _306[63:56];
    assign _4517 = _306[55:48];
    assign _4516 = _306[47:40];
    assign _4515 = _306[39:32];
    assign _4514 = _306[31:24];
    assign _4513 = _306[23:16];
    assign _4512 = _306[15:8];
    assign _4511 = _306[7:0];
    assign _4504 = f_pkt_addr1[3:0];
    assign _159 = _4504;
    always @(posedge _333) begin
        if (_331)
            _4510 <= _2100;
        else
            _4510 <= _159;
    end
    always @* begin
        case (_4510)
        0:
            _4527 <= _4511;
        1:
            _4527 <= _4512;
        2:
            _4527 <= _4513;
        3:
            _4527 <= _4514;
        4:
            _4527 <= _4515;
        5:
            _4527 <= _4516;
        6:
            _4527 <= _4517;
        7:
            _4527 <= _4518;
        8:
            _4527 <= _4519;
        9:
            _4527 <= _4520;
        10:
            _4527 <= _4521;
        11:
            _4527 <= _4522;
        12:
            _4527 <= _4523;
        13:
            _4527 <= _4524;
        14:
            _4527 <= _4525;
        default:
            _4527 <= _4526;
        endcase
    end
    assign _4528 = _2152 ? _4527 : _4507;
    assign _160 = _4528;
    always @(posedge _333) begin
        if (_331)
            _4507 <= _1339;
        else
            _4507 <= _160;
    end
    assign _161 = _4507;
    assign _4241 = _4053 == _2739;
    assign _4242 = _4050 & _4241;
    always @(posedge _333) begin
        if (_331)
            _4243 <= _1339;
        else
            if (_4242)
                _4243 <= _4043;
    end
    assign _4235 = _4053 == _2733;
    assign _4236 = _4050 & _4235;
    always @(posedge _333) begin
        if (_331)
            _4237 <= _1339;
        else
            if (_4236)
                _4237 <= _4043;
    end
    assign _4229 = _4053 == _2727;
    assign _4230 = _4050 & _4229;
    always @(posedge _333) begin
        if (_331)
            _4231 <= _1339;
        else
            if (_4230)
                _4231 <= _4043;
    end
    assign _4223 = _4053 == _2721;
    assign _4224 = _4050 & _4223;
    always @(posedge _333) begin
        if (_331)
            _4225 <= _1339;
        else
            if (_4224)
                _4225 <= _4043;
    end
    assign _4217 = _4053 == _2715;
    assign _4218 = _4050 & _4217;
    always @(posedge _333) begin
        if (_331)
            _4219 <= _1339;
        else
            if (_4218)
                _4219 <= _4043;
    end
    assign _4211 = _4053 == _2709;
    assign _4212 = _4050 & _4211;
    always @(posedge _333) begin
        if (_331)
            _4213 <= _1339;
        else
            if (_4212)
                _4213 <= _4043;
    end
    assign _4205 = _4053 == _2703;
    assign _4206 = _4050 & _4205;
    always @(posedge _333) begin
        if (_331)
            _4207 <= _1339;
        else
            if (_4206)
                _4207 <= _4043;
    end
    assign _4199 = _4053 == _2697;
    assign _4200 = _4050 & _4199;
    always @(posedge _333) begin
        if (_331)
            _4201 <= _1339;
        else
            if (_4200)
                _4201 <= _4043;
    end
    assign _4193 = _4053 == _2691;
    assign _4194 = _4050 & _4193;
    always @(posedge _333) begin
        if (_331)
            _4195 <= _1339;
        else
            if (_4194)
                _4195 <= _4043;
    end
    assign _4187 = _4053 == _2685;
    assign _4188 = _4050 & _4187;
    always @(posedge _333) begin
        if (_331)
            _4189 <= _1339;
        else
            if (_4188)
                _4189 <= _4043;
    end
    assign _4181 = _4053 == _2679;
    assign _4182 = _4050 & _4181;
    always @(posedge _333) begin
        if (_331)
            _4183 <= _1339;
        else
            if (_4182)
                _4183 <= _4043;
    end
    assign _4175 = _4053 == _2673;
    assign _4176 = _4050 & _4175;
    always @(posedge _333) begin
        if (_331)
            _4177 <= _1339;
        else
            if (_4176)
                _4177 <= _4043;
    end
    assign _4169 = _4053 == _2667;
    assign _4170 = _4050 & _4169;
    always @(posedge _333) begin
        if (_331)
            _4171 <= _1339;
        else
            if (_4170)
                _4171 <= _4043;
    end
    assign _4163 = _4053 == _2661;
    assign _4164 = _4050 & _4163;
    always @(posedge _333) begin
        if (_331)
            _4165 <= _1339;
        else
            if (_4164)
                _4165 <= _4043;
    end
    assign _4157 = _4053 == _2655;
    assign _4158 = _4050 & _4157;
    always @(posedge _333) begin
        if (_331)
            _4159 <= _1339;
        else
            if (_4158)
                _4159 <= _4043;
    end
    assign _4151 = _4053 == _2649;
    assign _4152 = _4050 & _4151;
    always @(posedge _333) begin
        if (_331)
            _4153 <= _1339;
        else
            if (_4152)
                _4153 <= _4043;
    end
    assign _4145 = _4053 == _2643;
    assign _4146 = _4050 & _4145;
    always @(posedge _333) begin
        if (_331)
            _4147 <= _1339;
        else
            if (_4146)
                _4147 <= _4043;
    end
    assign _4139 = _4053 == _2637;
    assign _4140 = _4050 & _4139;
    always @(posedge _333) begin
        if (_331)
            _4141 <= _1339;
        else
            if (_4140)
                _4141 <= _4043;
    end
    assign _4133 = _4053 == _2631;
    assign _4134 = _4050 & _4133;
    always @(posedge _333) begin
        if (_331)
            _4135 <= _1339;
        else
            if (_4134)
                _4135 <= _4043;
    end
    assign _4127 = _4053 == _2625;
    assign _4128 = _4050 & _4127;
    always @(posedge _333) begin
        if (_331)
            _4129 <= _1339;
        else
            if (_4128)
                _4129 <= _4043;
    end
    assign _4121 = _4053 == _2619;
    assign _4122 = _4050 & _4121;
    always @(posedge _333) begin
        if (_331)
            _4123 <= _1339;
        else
            if (_4122)
                _4123 <= _4043;
    end
    assign _4115 = _4053 == _2613;
    assign _4116 = _4050 & _4115;
    always @(posedge _333) begin
        if (_331)
            _4117 <= _1339;
        else
            if (_4116)
                _4117 <= _4043;
    end
    assign _4109 = _4053 == _2607;
    assign _4110 = _4050 & _4109;
    always @(posedge _333) begin
        if (_331)
            _4111 <= _1339;
        else
            if (_4110)
                _4111 <= _4043;
    end
    assign _4103 = _4053 == _2601;
    assign _4104 = _4050 & _4103;
    always @(posedge _333) begin
        if (_331)
            _4105 <= _1339;
        else
            if (_4104)
                _4105 <= _4043;
    end
    assign _4097 = _4053 == _2595;
    assign _4098 = _4050 & _4097;
    always @(posedge _333) begin
        if (_331)
            _4099 <= _1339;
        else
            if (_4098)
                _4099 <= _4043;
    end
    assign _4091 = _4053 == _2589;
    assign _4092 = _4050 & _4091;
    always @(posedge _333) begin
        if (_331)
            _4093 <= _1339;
        else
            if (_4092)
                _4093 <= _4043;
    end
    assign _4085 = _4053 == _2583;
    assign _4086 = _4050 & _4085;
    always @(posedge _333) begin
        if (_331)
            _4087 <= _1339;
        else
            if (_4086)
                _4087 <= _4043;
    end
    assign _4079 = _4053 == _2577;
    assign _4080 = _4050 & _4079;
    always @(posedge _333) begin
        if (_331)
            _4081 <= _1339;
        else
            if (_4080)
                _4081 <= _4043;
    end
    assign _4073 = _4053 == _2571;
    assign _4074 = _4050 & _4073;
    always @(posedge _333) begin
        if (_331)
            _4075 <= _1339;
        else
            if (_4074)
                _4075 <= _4043;
    end
    assign _4067 = _4053 == _2565;
    assign _4068 = _4050 & _4067;
    always @(posedge _333) begin
        if (_331)
            _4069 <= _1339;
        else
            if (_4068)
                _4069 <= _4043;
    end
    assign _4061 = _4053 == _2559;
    assign _4062 = _4050 & _4061;
    always @(posedge _333) begin
        if (_331)
            _4063 <= _1339;
        else
            if (_4062)
                _4063 <= _4043;
    end
    assign _4530 = _4053 + _2559;
    assign _4531 = _4050 ? _4530 : _4053;
    assign _162 = _4531;
    always @(posedge _333) begin
        if (_331)
            _4053 <= _2553;
        else
            _4053 <= _162;
    end
    assign _4055 = _4053 == _2553;
    assign _4056 = _4050 & _4055;
    assign f_pkt_pd0 = _1906 ? _2010 : g_byte;
    assign _4539 = _4538 ? f_pkt_pd1 : _4536;
    assign _4537 = _4533 ? f_pkt_pd1 : _4536;
    assign _4540 = _3163 ? _4539 : _4537;
    assign _163 = _4540;
    always @(posedge _333) begin
        if (_331)
            _4536 <= _1339;
        else
            _4536 <= _163;
    end
    assign f_pkt_pd1 = _1612 ? _1735 : g_byte_0;
    assign _4581 = _3156 ? _4536 : f_pkt_pd1;
    assign _4548 = _4547 ? _649 : _4545;
    assign _4546 = _4542 ? _649 : _4545;
    assign _4549 = _3218 ? _4548 : _4546;
    assign _164 = _4549;
    always @(posedge _333) begin
        if (_331)
            _4545 <= _1339;
        else
            _4545 <= _164;
    end
    assign _4566 = _649[6:0];
    assign _4567 = { _4566,
                     _4563 };
    assign _4564 = _649[7:1];
    assign _4562 = _363[7:7];
    assign _4561 = _363[6:6];
    assign _4560 = _363[5:5];
    assign _4559 = _363[4:4];
    assign _4558 = _363[3:3];
    assign _4557 = _363[2:2];
    assign _4556 = _363[1:1];
    assign _4555 = _363[0:0];
    assign _4553 = _768[102:100];
    assign _4552 = _762[102:100];
    assign _4551 = _756[102:100];
    assign _4550 = _356[102:100];
    always @* begin
        case (f_winner)
        0:
            _4554 <= _4550;
        1:
            _4554 <= _4551;
        2:
            _4554 <= _4552;
        default:
            _4554 <= _4553;
        endcase
    end
    always @* begin
        case (_4554)
        0:
            _4563 <= _4555;
        1:
            _4563 <= _4556;
        2:
            _4563 <= _4557;
        3:
            _4563 <= _4558;
        4:
            _4563 <= _4559;
        5:
            _4563 <= _4560;
        6:
            _4563 <= _4561;
        default:
            _4563 <= _4562;
        endcase
    end
    assign _4565 = { _4563,
                     _4564 };
    always @* begin
        case (_3205)
        0:
            _4568 <= _649;
        1:
            _4568 <= _4565;
        2:
            _4568 <= _4567;
        default:
            _4568 <= _649;
        endcase
    end
    assign _4569 = _2228 ? _4568 : _649;
    assign _165 = _4569;
    always @(posedge _333) begin
        if (_331)
            _649 <= _1339;
        else
            _649 <= _165;
    end
    assign _4547 = _3198 & f_eng_push;
    assign _4573 = _4547 ? _3198 : _1123;
    assign _4541 = ~ _3198;
    assign _4542 = _4541 & f_eng_push;
    assign _4571 = _4542 ? _3334 : _3198;
    assign _3202 = _768[97:96];
    assign _3201 = _762[97:96];
    assign _3200 = _756[97:96];
    assign _3199 = _356[97:96];
    always @* begin
        case (f_winner)
        0:
            _3203 <= _3199;
        1:
            _3203 <= _3200;
        2:
            _3203 <= _3201;
        default:
            _3203 <= _3202;
        endcase
    end
    assign _3205 = _2227 ? _2229 : _3203;
    assign _3207 = _3205 == _1389;
    assign _3208 = _2228 & _3207;
    always @(posedge _333) begin
        if (_331)
            f_eng_push <= _1123;
        else
            f_eng_push <= _3208;
    end
    assign _3217 = _3198 | f_eng_push;
    assign _3214 = _3156 | _3159;
    assign _3215 = ~ _3214;
    assign _3213 = ~ _3120;
    assign _3216 = _3213 & _3215;
    assign _3218 = _3216 & _3217;
    assign _4574 = _3218 ? _4573 : _4571;
    assign _166 = _4574;
    always @(posedge _333) begin
        if (_331)
            _3198 <= _1123;
        else
            _3198 <= _166;
    end
    assign _4580 = _3198 ? _4545 : _649;
    assign _4538 = _3156 & _3159;
    assign _4578 = _4538 ? _3156 : _1123;
    assign _3157 = _1619 & _1449;
    assign _3158 = ~ _3157;
    assign _3159 = _1660 & _3158;
    assign _4532 = ~ _3156;
    assign _4533 = _4532 & _3159;
    assign _4576 = _4533 ? _3334 : _3156;
    assign _4579 = _3163 ? _4578 : _4576;
    assign _167 = _4579;
    always @(posedge _333) begin
        if (_331)
            _3156 <= _1123;
        else
            _3156 <= _167;
    end
    assign _3162 = _3156 | _3159;
    assign _3161 = ~ _3120;
    assign _3163 = _3161 & _3162;
    assign _4582 = _3163 ? _4581 : _4580;
    assign _4583 = _3120 ? f_pkt_pd0 : _4582;
    assign _168 = _4583;
    assign _169 = _168;
    assign _4027 = _1301 == _3087;
    assign _4028 = _1300 & _4027;
    assign _4584 = _4028 ? _1317 : _4042;
    assign _170 = _4584;
    always @(posedge _333) begin
        if (_331)
            _4042 <= _1339;
        else
            _4042 <= _170;
    end
    assign _4043 = _274 ? _169 : _4042;
    always @(posedge _333) begin
        if (_331)
            _4057 <= _1339;
        else
            if (_4056)
                _4057 <= _4043;
    end
    assign _5391 = _4039 + _2559;
    assign _5388 = ~ _652;
    assign _3325 = ~ _1449;
    assign _3326 = _1619 & _3325;
    assign _3327 = ~ _3326;
    assign _3328 = _3324 & _3327;
    assign _3309 = ~ _1743;
    assign _3310 = _1913 & _3309;
    assign _3311 = ~ _3310;
    assign _3307 = ~ _3306;
    assign _3300 = g_bitpos == _1131;
    assign _1862 = _1854[4:2];
    assign _5006 = g_run + _3069;
    assign _5007 = _2006 ? _5006 : _1131;
    assign _5002 = g_run + _3069;
    assign _4998 = _2006 == g_last;
    assign _4996 = g_run == _1131;
    assign _4997 = ~ _4996;
    assign _4999 = _4997 & _4998;
    assign _5003 = _4999 ? _5002 : _3069;
    assign _4994 = _1855 == _1331;
    assign _5008 = _4994 ? _5007 : _5003;
    assign _5009 = _3392 ? _4992 : _5008;
    assign _4988 = g_run + _3069;
    assign _4989 = _4269 ? _4988 : _1131;
    assign _4984 = g_run + _3069;
    assign _4980 = _4269 == g_last;
    assign _4978 = g_run == _1131;
    assign _4979 = ~ _4978;
    assign _4981 = _4979 & _4980;
    assign _4985 = _4981 ? _4984 : _3069;
    assign _4976 = _1855 == _1331;
    assign _4990 = _4976 ? _4989 : _4985;
    assign _4604 = _4603 ? _4601 : g_lim_0;
    assign _4605 = g_len_cap_0 ? _4604 : g_lim_0;
    assign _171 = _4605;
    always @(posedge _333) begin
        if (_331)
            g_lim_0 <= _1339;
        else
            g_lim_0 <= _171;
    end
    assign _1884 = { _1339,
                     g_lim_0 };
    assign _4613 = _269[0:0];
    assign _4614 = ~ _4613;
    assign _4609 = _1387[4:0];
    assign _4611 = _4609 == _2673;
    assign _4606 = _1387[5:5];
    assign _4608 = _4606 == _1123;
    assign _4612 = _4608 & _4611;
    assign _4615 = _4612 & _4614;
    assign _4616 = _4615 ? _1317 : _1878;
    assign _4617 = _3541 ? _4616 : _1878;
    assign _172 = _4617;
    always @(posedge _333) begin
        if (_331)
            _1878 <= _1339;
        else
            _1878 <= _172;
    end
    assign _4625 = _269[0:0];
    assign _4626 = ~ _4625;
    assign _4621 = _1387[4:0];
    assign _4623 = _4621 == _2679;
    assign _4618 = _1387[5:5];
    assign _4620 = _4618 == _1123;
    assign _4624 = _4620 & _4623;
    assign _4627 = _4624 & _4626;
    assign _4628 = _4627 ? _1317 : _1875;
    assign _4629 = _3541 ? _4628 : _1875;
    assign _173 = _4629;
    always @(posedge _333) begin
        if (_331)
            _1875 <= _1339;
        else
            _1875 <= _173;
    end
    assign _1879 = { _1875,
                     _1878 };
    assign _3863 = g_sr_0[14:0];
    assign _3864 = { _3863,
                     _2006 };
    assign _4630 = _1865 ? _3864 : g_sr_0;
    assign _4631 = _3392 ? g_sr_0 : _4630;
    assign _4632 = _1851 ? _4631 : g_sr_0;
    assign _4634 = _3362 ? _1230 : _4632;
    assign _174 = _4634;
    always @(posedge _333) begin
        if (_331)
            g_sr_0 <= _1230;
        else
            g_sr_0 <= _174;
    end
    assign _4596 = g_sr_0[3:0];
    assign _4642 = _269[0:0];
    assign _4643 = ~ _4642;
    assign _4638 = _1387[4:0];
    assign _4640 = _4638 == _2691;
    assign _4635 = _1387[5:5];
    assign _4637 = _4635 == _1123;
    assign _4641 = _4637 & _4640;
    assign _4644 = _4641 & _4643;
    assign _4645 = _4644 ? _1317 : _4594;
    assign _4646 = _3541 ? _4645 : _4594;
    assign _175 = _4646;
    always @(posedge _333) begin
        if (_331)
            _4594 <= _1339;
        else
            _4594 <= _175;
    end
    assign _4595 = _4594[3:0];
    assign _4597 = _4595 < _4596;
    assign _4598 = _4597 ? _4595 : _4596;
    assign _4600 = { _1123,
                     _4598,
                     _1131 };
    assign _1896 = _1895[5:0];
    assign _4590 = { _2229,
                     _1896 };
    assign _4601 = _4590 + _4600;
    assign _4602 = { _1339,
                     _4601 };
    assign _4603 = _4602 < _1879;
    assign _4672 = _4603 ? _3334 : g_len_known_0;
    assign _4654 = g_cnt[5:0];
    assign _4659 = _4654 == _4658;
    assign _4650 = g_cnt[15:6];
    assign _4652 = _4650 == _1135;
    assign _4648 = ~ _3858;
    assign _4647 = _1895[7:7];
    assign _4649 = _4647 & _4648;
    assign _4653 = _4649 & _4652;
    assign _4660 = _4653 & _4659;
    assign _4662 = _4660 ? _3334 : g_len_cap_0;
    assign _4663 = _1887 ? _4662 : g_len_cap_0;
    assign _4664 = _1865 ? _4663 : g_len_cap_0;
    assign _4665 = _3392 ? g_len_cap_0 : _4664;
    assign _4666 = _1851 ? _4665 : g_len_cap_0;
    assign _4668 = g_len_cap_0 ? _1123 : _4666;
    assign _4670 = _3362 ? _1123 : _4668;
    assign _176 = _4670;
    always @(posedge _333) begin
        if (_331)
            g_len_cap_0 <= _1123;
        else
            g_len_cap_0 <= _176;
    end
    assign _4673 = g_len_cap_0 ? _4672 : g_len_known_0;
    assign _4675 = _3362 ? _1123 : _4673;
    assign _177 = _4675;
    always @(posedge _333) begin
        if (_331)
            g_len_known_0 <= _1123;
        else
            g_len_known_0 <= _177;
    end
    assign _1885 = g_len_known_0 ? _1884 : _1879;
    assign _4968 = g_cnt + _6252;
    assign _4969 = _1887 ? _4968 : _4966;
    assign _4970 = _1865 ? _4969 : _4966;
    assign _4951 = _3392 ? _4950 : _2006;
    assign _4266 = _4258[7:7];
    assign _4265 = _4258[6:6];
    assign _4264 = _4258[5:5];
    assign _4263 = _4258[4:4];
    assign _4262 = _4258[3:3];
    assign _4261 = _4258[2:2];
    assign _4260 = _4258[1:1];
    assign _4256 = _4248[7:7];
    assign _4255 = _4248[6:6];
    assign _4254 = _4248[5:5];
    assign _4253 = _4248[4:4];
    assign _4252 = _4248[3:3];
    assign _4251 = _4248[2:2];
    assign _4250 = _4248[1:1];
    assign _4698 = _306[127:120];
    assign _4697 = _306[119:112];
    assign _4696 = _306[111:104];
    assign _4695 = _306[103:96];
    assign _4694 = _306[95:88];
    assign _4693 = _306[87:80];
    assign _4692 = _306[79:72];
    assign _4691 = _306[71:64];
    assign _4690 = _306[63:56];
    assign _4689 = _306[55:48];
    assign _4688 = _306[47:40];
    assign _4687 = _306[39:32];
    assign _4686 = _306[31:24];
    assign _4685 = _306[23:16];
    assign _4684 = _306[15:8];
    assign _4683 = _306[7:0];
    assign _4676 = f_pkt_addr0[3:0];
    assign _178 = _4676;
    always @(posedge _333) begin
        if (_331)
            _4682 <= _2100;
        else
            _4682 <= _178;
    end
    always @* begin
        case (_4682)
        0:
            _4699 <= _4683;
        1:
            _4699 <= _4684;
        2:
            _4699 <= _4685;
        3:
            _4699 <= _4686;
        4:
            _4699 <= _4687;
        5:
            _4699 <= _4688;
        6:
            _4699 <= _4689;
        7:
            _4699 <= _4690;
        8:
            _4699 <= _4691;
        9:
            _4699 <= _4692;
        10:
            _4699 <= _4693;
        11:
            _4699 <= _4694;
        12:
            _4699 <= _4695;
        13:
            _4699 <= _4696;
        14:
            _4699 <= _4697;
        default:
            _4699 <= _4698;
        endcase
    end
    assign _4700 = _2126 ? _4699 : _4679;
    assign _179 = _4700;
    always @(posedge _333) begin
        if (_331)
            _4679 <= _1339;
        else
            _4679 <= _179;
    end
    assign _180 = _4679;
    assign _4035 = ~ _1743;
    assign _4036 = _1913 & _4035;
    assign _4245 = _4036 ? _180 : _4244;
    assign _181 = _2121;
    assign _3305 = ~ _181;
    assign _3303 = ~ _1743;
    assign _3304 = _1913 & _3303;
    assign _3306 = _3304 ? _3305 : _652;
    assign _4247 = _3306 ? _1337 : _4245;
    assign _2008 = g_byte[7:1];
    assign _2009 = { _2006,
                     _2008 };
    assign _2000 = g_byte[6:0];
    assign _2007 = { _2000,
                     _2006 };
    assign _2010 = _1999 ? _2009 : _2007;
    assign _4705 = _1900 ? _2010 : _4704;
    assign _4706 = _1887 ? _4705 : _4704;
    assign _4707 = _1865 ? _4706 : _4704;
    assign _4708 = _3392 ? _4704 : _4707;
    assign _4701 = g_data_left ? _4248 : g_byte;
    assign _4702 = _1864 ? g_byte : _4701;
    assign _4703 = _1936 ? _4702 : g_byte;
    assign _4704 = _1928 ? _4703 : g_byte;
    assign _4709 = _1851 ? _4708 : _4704;
    assign _182 = _4709;
    always @(posedge _333) begin
        if (_331)
            g_byte <= _1339;
        else
            g_byte <= _182;
    end
    assign _4248 = _3301 ? _4247 : g_byte;
    assign _4249 = _4248[0:0];
    assign _4257 = { _4249,
                     _4250,
                     _4251,
                     _4252,
                     _4253,
                     _4254,
                     _4255,
                     _4256 };
    assign _1999 = _1742[5:5];
    assign _4258 = _1999 ? _4248 : _4257;
    assign _4259 = _4258[0:0];
    assign _4717 = g_bitpos + _3069;
    assign _4718 = _1900 ? _4717 : _4715;
    assign _4719 = _1887 ? _4718 : _4715;
    assign _4720 = _1865 ? _4719 : _4715;
    assign _4721 = _3392 ? _4715 : _4720;
    assign _4711 = g_bitpos + _3069;
    assign _4712 = g_data_left ? _4711 : g_bitpos;
    assign _4713 = _1864 ? g_bitpos : _4712;
    assign _4714 = _1936 ? _4713 : g_bitpos;
    assign _4715 = _1928 ? _4714 : g_bitpos;
    assign _4722 = _1851 ? _4721 : _4715;
    assign _4724 = _3362 ? _1131 : _4722;
    assign _183 = _4724;
    always @(posedge _333) begin
        if (_331)
            g_bitpos <= _1131;
        else
            g_bitpos <= _183;
    end
    always @* begin
        case (g_bitpos)
        0:
            _4267 <= _4259;
        1:
            _4267 <= _4260;
        2:
            _4267 <= _4261;
        3:
            _4267 <= _4262;
        4:
            _4267 <= _4263;
        5:
            _4267 <= _4264;
        6:
            _4267 <= _4265;
        default:
            _4267 <= _4266;
        endcase
    end
    assign _3952 = _1742[7:7];
    assign _4735 = _269[0:0];
    assign _4736 = ~ _4735;
    assign _4731 = _1387[4:0];
    assign _4733 = _4731 == _2625;
    assign _4728 = _1387[5:5];
    assign _4730 = _4728 == _1123;
    assign _4734 = _4730 & _4733;
    assign _4737 = _4734 & _4736;
    assign _4738 = _4737 ? _1317 : _4727;
    assign _4739 = _3541 ? _4738 : _4727;
    assign _184 = _4739;
    always @(posedge _333) begin
        if (_331)
            _4727 <= _1339;
        else
            _4727 <= _184;
    end
    assign _4750 = _269[0:0];
    assign _4751 = ~ _4750;
    assign _4746 = _1387[4:0];
    assign _4748 = _4746 == _2631;
    assign _4743 = _1387[5:5];
    assign _4745 = _4743 == _1123;
    assign _4749 = _4745 & _4748;
    assign _4752 = _4749 & _4751;
    assign _4753 = _4752 ? _1317 : _4742;
    assign _4754 = _3541 ? _4753 : _4742;
    assign _185 = _4754;
    always @(posedge _333) begin
        if (_331)
            _4742 <= _1339;
        else
            _4742 <= _185;
    end
    assign _4765 = _269[0:0];
    assign _4766 = ~ _4765;
    assign _4761 = _1387[4:0];
    assign _4763 = _4761 == _2637;
    assign _4758 = _1387[5:5];
    assign _4760 = _4758 == _1123;
    assign _4764 = _4760 & _4763;
    assign _4767 = _4764 & _4766;
    assign _4768 = _4767 ? _1317 : _4757;
    assign _4769 = _3541 ? _4768 : _4757;
    assign _186 = _4769;
    always @(posedge _333) begin
        if (_331)
            _4757 <= _1339;
        else
            _4757 <= _186;
    end
    assign _4780 = _269[0:0];
    assign _4781 = ~ _4780;
    assign _4776 = _1387[4:0];
    assign _4778 = _4776 == _2643;
    assign _4773 = _1387[5:5];
    assign _4775 = _4773 == _1123;
    assign _4779 = _4775 & _4778;
    assign _4782 = _4779 & _4781;
    assign _4783 = _4782 ? _1317 : _4772;
    assign _4784 = _3541 ? _4783 : _4772;
    assign _187 = _4784;
    always @(posedge _333) begin
        if (_331)
            _4772 <= _1339;
        else
            _4772 <= _187;
    end
    assign _4945 = { _4772,
                     _4757,
                     _4742,
                     _4727 };
    assign _4938 = g_crc[30:0];
    assign _4940 = { _4938,
                     _1123 };
    assign _4931 = g_crc[31:31];
    assign _4932 = _2006 ^ _4931;
    assign _4934 = _4932 ? _4911 : _1306;
    assign _4928 = g_crc[30:0];
    assign _4930 = { _4928,
                     _1123 };
    assign _4935 = _4930 ^ _4934;
    assign _4792 = _269[0:0];
    assign _4793 = ~ _4792;
    assign _4788 = _1387[4:0];
    assign _4790 = _4788 == _2685;
    assign _4785 = _1387[5:5];
    assign _4787 = _4785 == _1123;
    assign _4791 = _4787 & _4790;
    assign _4794 = _4791 & _4793;
    assign _4795 = _4794 ? _1317 : _4657;
    assign _4796 = _3541 ? _4795 : _4657;
    assign _188 = _4796;
    always @(posedge _333) begin
        if (_331)
            _4657 <= _1339;
        else
            _4657 <= _188;
    end
    assign _4658 = _4657[5:0];
    assign _4924 = g_cnt[5:0];
    assign _4925 = _4924 < _4658;
    assign _4926 = ~ _4925;
    assign _4919 = g_cnt[15:6];
    assign _4921 = _4919 == _1135;
    assign _4922 = ~ _4921;
    assign _4804 = _269[0:0];
    assign _4805 = ~ _4804;
    assign _4800 = _1387[4:0];
    assign _4802 = _4800 == _2595;
    assign _4797 = _1387[5:5];
    assign _4799 = _4797 == _1123;
    assign _4803 = _4799 & _4802;
    assign _4806 = _4803 & _4805;
    assign _4807 = _4806 ? _1317 : _1895;
    assign _4808 = _3541 ? _4807 : _1895;
    assign _189 = _4808;
    always @(posedge _333) begin
        if (_331)
            _1895 <= _1339;
        else
            _1895 <= _189;
    end
    assign _3858 = _1895[6:6];
    assign _4918 = ~ _3858;
    assign _4923 = _4918 | _4922;
    assign _4927 = _4923 | _4926;
    assign _4936 = _4927 ? _4935 : _4917;
    assign _4937 = _1887 ? _4936 : _4917;
    assign _4819 = _269[0:0];
    assign _4820 = ~ _4819;
    assign _4815 = _1387[4:0];
    assign _4817 = _4815 == _2589;
    assign _4812 = _1387[5:5];
    assign _4814 = _4812 == _1123;
    assign _4818 = _4814 & _4817;
    assign _4821 = _4818 & _4820;
    assign _4822 = _4821 ? _1317 : _4811;
    assign _4823 = _3541 ? _4822 : _4811;
    assign _190 = _4823;
    always @(posedge _333) begin
        if (_331)
            _4811 <= _1339;
        else
            _4811 <= _190;
    end
    assign _4838 = _4811[5:0];
    assign _4833 = g_left - _3831;
    assign _4834 = _3947 ? _4833 : _4831;
    assign _4835 = _1865 ? _4834 : _4831;
    assign _4836 = _3392 ? _4831 : _4835;
    assign _4827 = g_left - _3831;
    assign _4828 = g_data_left ? g_left : _4827;
    assign _4829 = _1864 ? g_left : _4828;
    assign _4830 = _1936 ? _4829 : g_left;
    assign _4831 = _1928 ? _4830 : g_left;
    assign _4837 = _1851 ? _4836 : _4831;
    assign _4839 = _4825 ? _4838 : _4837;
    assign _4841 = _3362 ? _2473 : _4839;
    assign _191 = _4841;
    always @(posedge _333) begin
        if (_331)
            g_left <= _2473;
        else
            g_left <= _191;
    end
    assign _1934 = g_left == _2473;
    assign _1935 = ~ _1934;
    assign _3945 = ~ g_data_left;
    assign _3944 = _1851 & _1865;
    assign _3946 = _3944 & _3945;
    assign _3947 = _3946 & _1935;
    assign _4941 = _3947 ? _4940 : _4937;
    assign _1865 = ~ _1864;
    assign _4942 = _1865 ? _4941 : _4917;
    assign _4943 = _3392 ? _4917 : _4942;
    assign _4852 = _269[0:0];
    assign _4853 = ~ _4852;
    assign _4848 = _1387[4:0];
    assign _4850 = _4848 == _2601;
    assign _4845 = _1387[5:5];
    assign _4847 = _4845 == _1123;
    assign _4851 = _4847 & _4850;
    assign _4854 = _4851 & _4853;
    assign _4855 = _4854 ? _1317 : _4844;
    assign _4856 = _3541 ? _4855 : _4844;
    assign _192 = _4856;
    always @(posedge _333) begin
        if (_331)
            _4844 <= _1339;
        else
            _4844 <= _192;
    end
    assign _4867 = _269[0:0];
    assign _4868 = ~ _4867;
    assign _4863 = _1387[4:0];
    assign _4865 = _4863 == _2607;
    assign _4860 = _1387[5:5];
    assign _4862 = _4860 == _1123;
    assign _4866 = _4862 & _4865;
    assign _4869 = _4866 & _4868;
    assign _4870 = _4869 ? _1317 : _4859;
    assign _4871 = _3541 ? _4870 : _4859;
    assign _193 = _4871;
    always @(posedge _333) begin
        if (_331)
            _4859 <= _1339;
        else
            _4859 <= _193;
    end
    assign _4882 = _269[0:0];
    assign _4883 = ~ _4882;
    assign _4878 = _1387[4:0];
    assign _4880 = _4878 == _2613;
    assign _4875 = _1387[5:5];
    assign _4877 = _4875 == _1123;
    assign _4881 = _4877 & _4880;
    assign _4884 = _4881 & _4883;
    assign _4885 = _4884 ? _1317 : _4874;
    assign _4886 = _3541 ? _4885 : _4874;
    assign _194 = _4886;
    always @(posedge _333) begin
        if (_331)
            _4874 <= _1339;
        else
            _4874 <= _194;
    end
    assign _4897 = _269[0:0];
    assign _4898 = ~ _4897;
    assign _4893 = _1387[4:0];
    assign _4895 = _4893 == _2619;
    assign _4890 = _1387[5:5];
    assign _4892 = _4890 == _1123;
    assign _4896 = _4892 & _4895;
    assign _4899 = _4896 & _4898;
    assign _4900 = _4899 ? _1317 : _4889;
    assign _4901 = _3541 ? _4900 : _4889;
    assign _195 = _4901;
    always @(posedge _333) begin
        if (_331)
            _4889 <= _1339;
        else
            _4889 <= _195;
    end
    assign _4911 = { _4889,
                     _4874,
                     _4859,
                     _4844 };
    assign _4908 = g_crc[31:31];
    assign _4909 = _4269 ^ _4908;
    assign _4912 = _4909 ? _4911 : _1306;
    assign _4905 = g_crc[30:0];
    assign _4907 = { _4905,
                     _1123 };
    assign _4913 = _4907 ^ _4912;
    assign _4902 = g_crc[30:0];
    assign _4904 = { _4902,
                     _1123 };
    assign _4914 = g_data_left ? _4913 : _4904;
    assign _4915 = _1864 ? g_crc : _4914;
    assign _4916 = _1936 ? _4915 : g_crc;
    assign _4917 = _1928 ? _4916 : g_crc;
    assign _4944 = _1851 ? _4943 : _4917;
    assign _4946 = _3362 ? _4945 : _4944;
    assign _4948 = _3128 ? _1306 : _4946;
    assign _196 = _4948;
    always @(posedge _333) begin
        if (_331)
            g_crc <= _1306;
        else
            g_crc <= _196;
    end
    assign _3951 = g_crc[31:31];
    assign _3953 = _3951 ^ _3952;
    assign _4268 = g_data_left ? _4267 : _3953;
    assign _4269 = _1864 ? _3389 : _4268;
    assign _4949 = _1936 ? _4269 : g_last;
    assign _4950 = _1928 ? _4949 : g_last;
    assign _4952 = _1851 ? _4951 : _4950;
    assign _4954 = _3362 ? _3334 : _4952;
    assign _197 = _4954;
    always @(posedge _333) begin
        if (_331)
            g_last <= vdd;
        else
            g_last <= _197;
    end
    assign _3388 = ~ g_last;
    assign _3385 = _1855 == _1330;
    assign _3389 = _3385 ? _3388 : gnd;
    assign _4956 = _1771 == _1330;
    assign _4957 = _4956 ? _1761 : g_prev;
    assign _4958 = _1851 ? _4957 : g_prev;
    assign _4960 = _3362 ? _3334 : _4958;
    assign _198 = _4960;
    always @(posedge _333) begin
        if (_331)
            g_prev <= vdd;
        else
            g_prev <= _198;
    end
    assign _2005 = _1761 == g_prev;
    assign _2002 = _1771 == _1330;
    assign _2006 = _2002 ? _2005 : _1761;
    assign _3390 = _2006 == _3389;
    assign _3391 = ~ _3390;
    assign _3392 = _1864 & _3391;
    assign _4971 = _3392 ? _4966 : _4970;
    assign _4962 = g_cnt + _6252;
    assign _4963 = g_data_left ? _4962 : g_cnt;
    assign _4964 = _1864 ? g_cnt : _4963;
    assign _4965 = _1936 ? _4964 : g_cnt;
    assign _4966 = _1928 ? _4965 : g_cnt;
    assign _4972 = _1851 ? _4971 : _4966;
    assign _4974 = _3362 ? _1230 : _4972;
    assign _199 = _4974;
    always @(posedge _333) begin
        if (_331)
            g_cnt <= _1230;
        else
            g_cnt <= _199;
    end
    assign g_data_left = g_cnt < _1885;
    assign _1929 = _1864 | g_data_left;
    assign _1936 = _1929 | _1935;
    assign _4991 = _1936 ? _4990 : g_run;
    assign _4992 = _1928 ? _4991 : g_run;
    assign _5010 = _1851 ? _5009 : _4992;
    assign _5012 = _3362 ? _1131 : _5010;
    assign _200 = _5012;
    always @(posedge _333) begin
        if (_331)
            g_run <= _1131;
        else
            g_run <= _200;
    end
    assign _1863 = g_run == _1862;
    assign _5020 = _269[0:0];
    assign _5021 = ~ _5020;
    assign _5016 = _1387[4:0];
    assign _5018 = _5016 == _2583;
    assign _5013 = _1387[5:5];
    assign _5015 = _5013 == _1123;
    assign _5019 = _5015 & _5018;
    assign _5022 = _5019 & _5021;
    assign _5023 = _5022 ? _1317 : _1854;
    assign _5024 = _3541 ? _5023 : _1854;
    assign _201 = _5024;
    always @(posedge _333) begin
        if (_331)
            _1854 <= _1339;
        else
            _1854 <= _201;
    end
    assign _1855 = _1854[1:0];
    assign _1857 = _1855 == _2229;
    assign _1858 = ~ _1857;
    assign _1864 = _1858 & _1863;
    assign _3297 = ~ _1864;
    assign _3298 = _3297 & g_data_left;
    assign _3301 = _3298 & _3300;
    assign _1847 = ~ _1841;
    assign _1848 = _1844 & _1847;
    always @(posedge _333) begin
        if (_331)
            _1844 <= _1123;
        else
            _1844 <= _1841;
    end
    assign _1845 = ~ _1844;
    assign _1837 = _360[7:7];
    assign _1836 = _360[6:6];
    assign _1835 = _360[5:5];
    assign _1834 = _360[4:4];
    assign _1833 = _360[3:3];
    assign _1832 = _360[2:2];
    assign _1831 = _360[1:1];
    assign _1830 = _360[0:0];
    assign _1829 = _1748[2:0];
    always @* begin
        case (_1829)
        0:
            _1838 <= _1830;
        1:
            _1838 <= _1831;
        2:
            _1838 <= _1832;
        3:
            _1838 <= _1833;
        4:
            _1838 <= _1834;
        5:
            _1838 <= _1835;
        6:
            _1838 <= _1836;
        default:
            _1838 <= _1837;
        endcase
    end
    always @(posedge _333) begin
        if (_331)
            _1841 <= _1123;
        else
            _1841 <= _1838;
    end
    assign _1846 = _1841 & _1845;
    assign _1828 = _1742[2:2];
    assign _1849 = _1828 ? _1848 : _1846;
    assign _1924 = _1822 == _1230;
    assign _1922 = _1780 == _1230;
    assign _1814 = ~ _1770;
    assign _1805 = _1788[15:2];
    assign _1806 = { _2229,
                     _1805 };
    assign _1802 = _1788[15:1];
    assign _1803 = { _1123,
                     _1802 };
    assign _1807 = _1803 + _1806;
    assign _1799 = _1788[15:1];
    assign _1800 = { _1123,
                     _1799 };
    assign _1797 = _1743 & _1773;
    assign _1808 = _1797 ? _1807 : _1800;
    always @(posedge _333) begin
        if (_331)
            _1811 <= _1230;
        else
            _1811 <= _1808;
    end
    assign _1812 = _1780 < _1811;
    assign _1789 = _1788[15:2];
    assign _1790 = { _2229,
                     _1789 };
    always @(posedge _333) begin
        if (_331)
            _1793 <= _1230;
        else
            _1793 <= _1790;
    end
    assign _5110 = ~ _1770;
    assign _5111 = _1813 & _5110;
    assign _5112 = _5111 ? _1822 : _1780;
    assign _5114 = _1776 ? _1230 : _5112;
    assign _5116 = _5114 + _6252;
    assign _5094 = _5088 == _1190;
    assign _1818 = _1788[15:1];
    assign _1819 = { _1123,
                     _1818 };
    always @(posedge _333) begin
        if (_331)
            _1822 <= _1230;
        else
            _1822 <= _1819;
    end
    assign _5090 = { gnd,
                     _1822 };
    assign _5091 = _5090 == _5088;
    assign _5084 = { gnd,
                     _1788 };
    always @(posedge _333) begin
        if (_331)
            _5087 <= _1190;
        else
            _5087 <= _5084;
    end
    assign _5032 = _269[0:0];
    assign _5033 = ~ _5032;
    assign _5028 = _1387[4:0];
    assign _5030 = _5028 == _2553;
    assign _5025 = _1387[5:5];
    assign _5027 = _5025 == _1123;
    assign _5031 = _5027 & _5030;
    assign _5034 = _5031 & _5033;
    assign _5035 = _5034 ? _1317 : _1787;
    assign _5036 = _3541 ? _5035 : _1787;
    assign _202 = _5036;
    always @(posedge _333) begin
        if (_331)
            _1787 <= _1339;
        else
            _1787 <= _202;
    end
    assign _5044 = _269[0:0];
    assign _5045 = ~ _5044;
    assign _5040 = _1387[4:0];
    assign _5042 = _5040 == _2559;
    assign _5037 = _1387[5:5];
    assign _5039 = _5037 == _1123;
    assign _5043 = _5039 & _5042;
    assign _5046 = _5043 & _5045;
    assign _5047 = _5046 ? _1317 : _1784;
    assign _5048 = _3541 ? _5047 : _1784;
    assign _203 = _5048;
    always @(posedge _333) begin
        if (_331)
            _1784 <= _1339;
        else
            _1784 <= _203;
    end
    assign _1788 = { _1784,
                     _1787 };
    assign _5078 = { gnd,
                     _1788 };
    assign _5080 = _5078 - _4382;
    always @(posedge _333) begin
        if (_331)
            _5083 <= _1190;
        else
            _5083 <= _5080;
    end
    assign _5059 = _269[0:0];
    assign _5060 = ~ _5059;
    assign _5055 = _1387[4:0];
    assign _5057 = _5055 == _2565;
    assign _5052 = _1387[5:5];
    assign _5054 = _5052 == _1123;
    assign _5058 = _5054 & _5057;
    assign _5061 = _5058 & _5060;
    assign _5062 = _5061 ? _1317 : _5051;
    assign _5063 = _3541 ? _5062 : _5051;
    assign _204 = _5063;
    always @(posedge _333) begin
        if (_331)
            _5051 <= _1339;
        else
            _5051 <= _204;
    end
    assign _5098 = { gnd,
                     _5051 };
    assign _5100 = _5099[7:0];
    assign _5101 = _5096 ? _5100 : _5072;
    assign _5102 = _5069 ? _5101 : _5072;
    assign _5104 = _3362 ? _1339 : _5102;
    assign _205 = _5104;
    always @(posedge _333) begin
        if (_331)
            _5072 <= _1339;
        else
            _5072 <= _205;
    end
    assign _5097 = { gnd,
                     _5072 };
    assign _5099 = _5097 + _5098;
    assign _5105 = _5099[8:8];
    assign _5106 = _5096 ? _5105 : _5077;
    assign _5107 = _5069 ? _5106 : _5077;
    assign _5109 = _3362 ? _1123 : _5107;
    assign _206 = _5109;
    always @(posedge _333) begin
        if (_331)
            _5077 <= _1123;
        else
            _5077 <= _206;
    end
    assign _5088 = _5077 ? _5087 : _5083;
    assign _5074 = { gnd,
                     _1780 };
    assign _5089 = _5074 == _5088;
    assign _5092 = _1815 ? _5091 : _5089;
    assign _5095 = _1776 ? _5094 : _5092;
    assign _5073 = ~ _1745;
    assign _5096 = _5073 & _5095;
    assign _5118 = _5096 ? _1230 : _5116;
    assign _5068 = ~ _1745;
    assign _5065 = _1770 & _1768;
    assign _669 = g_mode_0 == _1389;
    assign _5064 = _1739 | _669;
    assign _5066 = _5064 | _5065;
    assign _5067 = _5066 | _1917;
    assign _5069 = _5067 & _5068;
    assign _5119 = _5069 ? _5118 : _1780;
    assign _5121 = _3362 ? _1230 : _5119;
    assign _207 = _5121;
    always @(posedge _333) begin
        if (_331)
            _1780 <= _1230;
        else
            _1780 <= _207;
    end
    assign _1794 = _1780 < _1793;
    assign _1795 = ~ _1794;
    assign _1777 = _1768 & _1773;
    assign _1796 = _1777 & _1795;
    assign _1813 = _1796 & _1812;
    assign _1815 = _1813 & _1814;
    assign _1925 = _1815 ? _1924 : _1922;
    assign _1771 = _1742[4:3];
    assign _1773 = _1771 == _1331;
    assign _1774 = ~ _1773;
    assign _1775 = _1770 | _1774;
    assign _1767 = ~ _1745;
    always @(posedge _333) begin
        if (_331)
            _1764 <= _1123;
        else
            _1764 <= _1761;
    end
    assign _1757 = _360[7:7];
    assign _1756 = _360[6:6];
    assign _1755 = _360[5:5];
    assign _1754 = _360[4:4];
    assign _1753 = _360[3:3];
    assign _1752 = _360[2:2];
    assign _1751 = _360[1:1];
    assign _1750 = _360[0:0];
    assign _5129 = _269[0:0];
    assign _5130 = ~ _5129;
    assign _5125 = _1387[4:0];
    assign _5127 = _5125 == _2577;
    assign _5122 = _1387[5:5];
    assign _5124 = _5122 == _1123;
    assign _5128 = _5124 & _5127;
    assign _5131 = _5128 & _5130;
    assign _5132 = _5131 ? _1317 : _1748;
    assign _5133 = _3541 ? _5132 : _1748;
    assign _208 = _5133;
    always @(posedge _333) begin
        if (_331)
            _1748 <= _1339;
        else
            _1748 <= _208;
    end
    assign _1749 = _1748[5:3];
    always @* begin
        case (_1749)
        0:
            _1758 <= _1750;
        1:
            _1758 <= _1751;
        2:
            _1758 <= _1752;
        3:
            _1758 <= _1753;
        4:
            _1758 <= _1754;
        5:
            _1758 <= _1755;
        6:
            _1758 <= _1756;
        default:
            _1758 <= _1757;
        endcase
    end
    always @(posedge _333) begin
        if (_331)
            _1761 <= _1123;
        else
            _1761 <= _1758;
    end
    assign _1765 = _1761 ^ _1764;
    assign _1766 = _1743 & _1765;
    assign _1768 = _1766 & _1767;
    assign _1776 = _1768 & _1775;
    assign _1926 = _1776 ? vdd : _1925;
    assign _1745 = _1742[1:1];
    assign _1927 = _1745 ? _1849 : _1926;
    assign _1919 = ~ _1743;
    assign _5372 = ~ _1991;
    assign _2132 = f_pkt_tx_req0 | _2131;
    assign _5204 = _1685 == _1331;
    assign _5205 = f_rmw_go & _5204;
    assign _5201 = ~ _5180;
    assign _5202 = f_pkt_gh & _5201;
    assign _5206 = _5202 | _5205;
    assign _5208 = _5206 ? _1123 : _2169;
    assign _1438 = ~ f_sweeping;
    assign _5159 = 12'b000000000001;
    assign _5160 = _5143 + _5159;
    assign _5161 = _5158 ? _5160 : _5149;
    assign _5162 = _3449 ? _5161 : _5149;
    assign _5148 = _5146 + _5159;
    assign _5149 = _5140 ? _5148 : _5143;
    assign _5163 = _3444 ? _5162 : _5149;
    assign _209 = _5163;
    always @(posedge _333) begin
        if (_331)
            _5143 <= _1346;
        else
            _5143 <= _209;
    end
    assign _5167 = _5158 ? _5143 : _5166;
    assign _5168 = _3449 ? _5167 : _5166;
    assign _5144 = _1387[15:8];
    assign _5145 = { _5144,
                     _1317 };
    assign _5146 = _5145[11:0];
    assign _5164 = _1387[11:0];
    assign _5165 = _1412 ? _5164 : _1425;
    assign _5166 = _5140 ? _5146 : _5165;
    assign _5169 = _3444 ? _5168 : _5166;
    assign _210 = _5169;
    always @(posedge _333) begin
        if (_331)
            _1425 <= _1346;
        else
            _1425 <= _210;
    end
    assign _1426 = { gnd,
                     _1425 };
    assign _1432 = _1426 < _1431;
    assign _1433 = _1422 & _1432;
    assign _5175 = _5158 ? _1123 : _5173;
    assign _5176 = _3449 ? _5175 : _5173;
    assign _5171 = _1412 ? _3334 : _1422;
    assign _5173 = _5140 ? _1123 : _5171;
    assign _5177 = _3444 ? _5176 : _5173;
    assign _211 = _5177;
    always @(posedge _333) begin
        if (_331)
            _1422 <= _1123;
        else
            _1422 <= _211;
    end
    assign _5181 = _1439 ? _1422 : _5180;
    assign _212 = _5181;
    always @(posedge _333) begin
        if (_331)
            _5180 <= _1123;
        else
            _5180 <= _212;
    end
    assign _5182 = ~ _5180;
    assign _5183 = f_pkt_gh & _5182;
    assign _213 = _5183;
    always @(posedge _333) begin
        if (_331)
            _2505 <= _1123;
        else
            _2505 <= _213;
    end
    assign _5184 = _2169 | _2505;
    assign _214 = _5184;
    assign _1434 = _214 | _1433;
    assign _1435 = _1419 & _1434;
    assign _1436 = ~ _1435;
    assign _5188 = _1293 ? _1123 : _5186;
    assign _5189 = _3449 ? _5188 : _5186;
    assign _5186 = _5140 ? _3334 : _5156;
    assign _5190 = _3444 ? _5189 : _5186;
    assign _215 = _5190;
    always @(posedge _333) begin
        if (_331)
            _5156 <= _1123;
        else
            _5156 <= _215;
    end
    assign _5157 = ~ _5156;
    assign _5152 = _1301 == _3105;
    assign _5150 = _1293 & _1298;
    assign _5153 = _5150 & _5152;
    assign _5158 = _5153 & _5157;
    assign _5197 = _5158 ? _3334 : _5195;
    assign _5198 = _3449 ? _5197 : _5195;
    assign _1411 = _1301 == _3105;
    assign _1412 = _1300 & _1411;
    assign _5193 = _1412 ? _3334 : _1123;
    assign _5139 = _1301 == _3105;
    assign _5135 = _1291 == _1331;
    assign _5136 = _1288 & _5135;
    assign _5137 = _5136 & _1298;
    assign _5140 = _5137 & _5139;
    assign _5195 = _5140 ? _3334 : _5193;
    assign _5199 = _3444 ? _5198 : _5195;
    assign _216 = _5199;
    always @(posedge _333) begin
        if (_331)
            _1419 <= _1123;
        else
            _1419 <= _216;
    end
    assign _1437 = _1419 & _1436;
    assign _1439 = _1437 & _1438;
    assign _5210 = _1439 ? _3334 : _5208;
    assign _5212 = f_spec_we ? _1123 : _5210;
    assign _217 = _5212;
    always @(posedge _333) begin
        if (_331)
            _2169 <= _1123;
        else
            _2169 <= _217;
    end
    assign _2164 = f_pkt_tx_req1 | _2157;
    assign _2165 = ~ _2164;
    assign _2161 = f_pkt_tx_req0 | _2131;
    assign _2162 = ~ _2161;
    assign _2163 = _2110 & _2162;
    assign _2166 = _2163 & _2165;
    assign f_pkt_gh = _2166 & _2169;
    assign _5352 = f_pkt_gh & _5180;
    assign _5350 = f_pkt_g1 & _2157;
    assign _5344 = f_pkt_wr0 ? _1123 : f_pkt_wv0;
    assign _2156 = _1619 & _1449;
    assign _2157 = _2156 & f_pkt_wv1;
    assign _1714 = f_pkt_addr1 < _1431;
    assign _1715 = ~ _1714;
    assign _1709 = { gnd,
                     _1693 };
    assign _5220 = _269[1:1];
    assign _5221 = ~ _5220;
    assign _5216 = _1387[4:0];
    assign _5218 = _5216 == _2697;
    assign _5213 = _1387[5:5];
    assign _5215 = _5213 == _3334;
    assign _5219 = _5215 & _5218;
    assign _5222 = _5219 & _5221;
    assign _5223 = _5222 ? _1317 : _1705;
    assign _5224 = _3541 ? _5223 : _1705;
    assign _218 = _5224;
    always @(posedge _333) begin
        if (_331)
            _1705 <= _1339;
        else
            _1705 <= _218;
    end
    assign _5232 = _269[1:1];
    assign _5233 = ~ _5232;
    assign _5228 = _1387[4:0];
    assign _5230 = _5228 == _2703;
    assign _5225 = _1387[5:5];
    assign _5227 = _5225 == _3334;
    assign _5231 = _5227 & _5230;
    assign _5234 = _5231 & _5233;
    assign _5235 = _5234 ? _1317 : _1702;
    assign _5236 = _3541 ? _5235 : _1702;
    assign _219 = _5236;
    always @(posedge _333) begin
        if (_331)
            _1702 <= _1339;
        else
            _1702 <= _219;
    end
    assign _1706 = { _1702,
                     _1705 };
    assign _1707 = _1706[11:0];
    assign _1708 = { gnd,
                     _1707 };
    assign f_pkt_addr1 = _1708 + _1709;
    assign _1711 = f_pkt_addr1[12:12];
    assign _1712 = ~ _1711;
    assign _5244 = _269[1:1];
    assign _5245 = ~ _5244;
    assign _5240 = _1387[4:0];
    assign _5242 = _5240 == _2709;
    assign _5237 = _1387[5:5];
    assign _5239 = _5237 == _3334;
    assign _5243 = _5239 & _5242;
    assign _5246 = _5243 & _5245;
    assign _5247 = _5246 ? _1317 : _1696;
    assign _5248 = _3541 ? _5247 : _1696;
    assign _220 = _5248;
    always @(posedge _333) begin
        if (_331)
            _1696 <= _1339;
        else
            _1696 <= _220;
    end
    assign _1697 = { _1618,
                     _1696 };
    assign _1698 = _1697[11:0];
    assign _5262 = _1693 + _5159;
    assign _5259 = _1693 + _5159;
    assign _5257 = f_pkt_g1 & f_pkt_tx_req1;
    assign _5260 = _5257 ? _5259 : _1693;
    assign _1687 = _1685 == _1330;
    assign f_pkt_wr1 = f_rmw_go & _1687;
    assign _5250 = f_pkt_wr1 ? _1123 : f_pkt_wv1;
    assign _5252 = f_pkt_acc1 ? _3334 : _5250;
    assign _5254 = f_spec_we ? _1123 : _5252;
    assign _221 = _5254;
    always @(posedge _333) begin
        if (_331)
            f_pkt_wv1 <= _1123;
        else
            f_pkt_wv1 <= _221;
    end
    assign _1666 = ~ f_pkt_wv1;
    assign _1689 = _1666 | f_pkt_wr1;
    assign _1661 = _1619 & _1449;
    assign _1655 = ~ _1612;
    assign _1649 = g_bitpos_0 + _3069;
    assign _1644 = ~ _1570;
    assign g_tx_bit_0 = _1634 & _1642;
    assign _1645 = g_tx_bit_0 & _1644;
    assign _1646 = _1645 & g_data_left_0;
    assign _1647 = _1606 | _1646;
    assign _1650 = _1647 ? _1649 : g_bitpos_0;
    assign _1652 = _1650 == _1131;
    assign _1653 = ~ _1652;
    assign _1615 = _1614 & _1449;
    assign _1654 = _1615 & _1653;
    assign _1656 = _1654 & _1655;
    always @(posedge _333) begin
        if (_331)
            _1659 <= _1123;
        else
            _1659 <= _1656;
    end
    assign _1611 = g_bitpos_0 == _3105;
    assign _1612 = _1606 & _1611;
    assign _1660 = _1612 | _1659;
    assign f_pkt_push1 = _1660 & _1661;
    assign _1690 = f_pkt_push1 & _1689;
    assign f_pkt_acc1 = _1690 & _1716;
    assign _5263 = f_pkt_acc1 ? _5262 : _5260;
    assign _5265 = _5256 ? _1346 : _5263;
    assign _222 = _5265;
    always @(posedge _333) begin
        if (_331)
            _1693 <= _1346;
        else
            _1693 <= _222;
    end
    assign _1699 = _1693 < _1698;
    assign _1713 = _1699 & _1712;
    assign _1716 = _1713 & _1715;
    assign _5272 = f_pkt_g1 & f_pkt_tx_req1;
    assign _5274 = _5256 ? _1123 : _5272;
    assign _5276 = _5271 ? _1123 : _5274;
    assign _223 = _5276;
    always @(posedge _333) begin
        if (_331)
            _2152 <= _1123;
        else
            _2152 <= _223;
    end
    assign _2153 = ~ _2152;
    assign _2148 = ~ _2147;
    assign _5278 = _5256 ? _3334 : _2141;
    assign _5280 = _5271 ? _1123 : _5278;
    assign _224 = _5280;
    always @(posedge _333) begin
        if (_331)
            _2141 <= _1123;
        else
            _2141 <= _224;
    end
    assign _2137 = ~ _1449;
    assign _2138 = _1619 & _2137;
    assign _2142 = _2138 & _2141;
    assign _2144 = _2142 & _2143;
    assign _2149 = _2144 & _2148;
    assign _2154 = _2149 & _2153;
    assign f_pkt_tx_req1 = _2154 & _1716;
    assign _2158 = f_pkt_tx_req1 | _2157;
    assign _1989 = f_pkt_addr0 < _1431;
    assign _1990 = ~ _1989;
    assign _1984 = { gnd,
                     _1968 };
    assign _5288 = _269[0:0];
    assign _5289 = ~ _5288;
    assign _5284 = _1387[4:0];
    assign _5286 = _5284 == _2697;
    assign _5281 = _1387[5:5];
    assign _5283 = _5281 == _1123;
    assign _5287 = _5283 & _5286;
    assign _5290 = _5287 & _5289;
    assign _5291 = _5290 ? _1317 : _1980;
    assign _5292 = _3541 ? _5291 : _1980;
    assign _225 = _5292;
    always @(posedge _333) begin
        if (_331)
            _1980 <= _1339;
        else
            _1980 <= _225;
    end
    assign _5300 = _269[0:0];
    assign _5301 = ~ _5300;
    assign _5296 = _1387[4:0];
    assign _5298 = _5296 == _2703;
    assign _5293 = _1387[5:5];
    assign _5295 = _5293 == _1123;
    assign _5299 = _5295 & _5298;
    assign _5302 = _5299 & _5301;
    assign _5303 = _5302 ? _1317 : _1977;
    assign _5304 = _3541 ? _5303 : _1977;
    assign _226 = _5304;
    always @(posedge _333) begin
        if (_331)
            _1977 <= _1339;
        else
            _1977 <= _226;
    end
    assign _1981 = { _1977,
                     _1980 };
    assign _1982 = _1981[11:0];
    assign _1983 = { gnd,
                     _1982 };
    assign f_pkt_addr0 = _1983 + _1984;
    assign _1986 = f_pkt_addr0[12:12];
    assign _1987 = ~ _1986;
    assign _5312 = _269[0:0];
    assign _5313 = ~ _5312;
    assign _5308 = _1387[4:0];
    assign _5310 = _5308 == _2709;
    assign _5305 = _1387[5:5];
    assign _5307 = _5305 == _1123;
    assign _5311 = _5307 & _5310;
    assign _5314 = _5311 & _5313;
    assign _5315 = _5314 ? _1317 : _1971;
    assign _5316 = _3541 ? _5315 : _1971;
    assign _227 = _5316;
    always @(posedge _333) begin
        if (_331)
            _1971 <= _1339;
        else
            _1971 <= _227;
    end
    assign _1972 = { _1912,
                     _1971 };
    assign _1973 = _1972[11:0];
    assign _5324 = _1968 + _5159;
    assign _5321 = _1968 + _5159;
    assign _5319 = f_pkt_g0 & f_pkt_tx_req0;
    assign _5322 = _5319 ? _5321 : _1968;
    assign _5325 = f_pkt_acc0 ? _5324 : _5322;
    assign _5327 = _5318 ? _1346 : _5325;
    assign _228 = _5327;
    always @(posedge _333) begin
        if (_331)
            _1968 <= _1346;
        else
            _1968 <= _228;
    end
    assign _1974 = _1968 < _1973;
    assign _1988 = _1974 & _1987;
    assign _1991 = _1988 & _1990;
    assign _2127 = ~ _2126;
    assign _2122 = ~ _2121;
    assign _2117 = _1770 | _1739;
    assign _5335 = _5318 ? _3334 : _2115;
    assign _5337 = _5333 ? _1123 : _5335;
    assign _229 = _5337;
    always @(posedge _333) begin
        if (_331)
            _2115 <= _1123;
        else
            _2115 <= _229;
    end
    assign _2111 = ~ _1743;
    assign _2112 = _1913 & _2111;
    assign _2116 = _2112 & _2115;
    assign _2118 = _2116 & _2117;
    assign _2123 = _2118 & _2122;
    assign _2128 = _2123 & _2127;
    assign f_pkt_tx_req0 = _2128 & _1991;
    assign _2134 = f_pkt_tx_req0 | _2131;
    assign _2135 = ~ _2134;
    assign _2136 = _2110 & _2135;
    assign f_pkt_g1 = _2136 & _2158;
    assign _5340 = f_pkt_g1 ? _1330 : _1331;
    assign _5342 = f_pkt_g0 ? _2229 : _5340;
    assign _230 = _5342;
    always @(posedge _333) begin
        if (_331)
            _1685 <= _2229;
        else
            _1685 <= _230;
    end
    assign _1962 = _1685 == _2229;
    assign _1681 = ~ _1680;
    assign f_rmw_go = _1669 & _1681;
    assign f_pkt_wr0 = f_rmw_go & _1962;
    assign _1960 = ~ f_pkt_wv0;
    assign _1964 = _1960 | f_pkt_wr0;
    assign _1955 = _1913 & _1743;
    assign f_pkt_push0 = _1954 & _1955;
    assign _1965 = f_pkt_push0 & _1964;
    assign f_pkt_acc0 = _1965 & _1991;
    assign _5346 = f_pkt_acc0 ? _3334 : _5344;
    assign _5348 = f_spec_we ? _1123 : _5346;
    assign _231 = _5348;
    always @(posedge _333) begin
        if (_331)
            f_pkt_wv0 <= _1123;
        else
            f_pkt_wv0 <= _231;
    end
    assign _2130 = _1913 & _1743;
    assign _2131 = _2130 & f_pkt_wv0;
    assign _5349 = f_pkt_g0 & _2131;
    assign _5351 = _5349 | _5350;
    assign _5353 = _5351 | _5352;
    assign _5355 = f_spec_we ? _1123 : _5353;
    assign _232 = _5355;
    always @(posedge _333) begin
        if (_331)
            _1669 <= _1123;
        else
            _1669 <= _232;
    end
    assign _2109 = ~ _1669;
    assign _1671 = f_beat < _3087;
    assign f_fetch_rd = f_in_fetch & _1671;
    assign _1673 = f_fetch_rd | f_sweeping;
    assign _1680 = _1673 | f_store_we;
    assign _2108 = ~ _1680;
    assign _2110 = _2108 & _2109;
    assign f_pkt_g0 = _2110 & _2132;
    assign _5356 = f_pkt_g0 & f_pkt_tx_req0;
    assign _5358 = _5318 ? _1123 : _5356;
    assign _5360 = _5333 ? _1123 : _5358;
    assign _233 = _5360;
    always @(posedge _333) begin
        if (_331)
            _2126 <= _1123;
        else
            _2126 <= _233;
    end
    assign _5365 = _2126 ? _3334 : _2121;
    assign _5361 = ~ _1743;
    assign _5362 = _1913 & _5361;
    assign _5363 = _5362 & _3308;
    assign _5367 = _5363 ? _1123 : _5365;
    assign _5318 = _271 == _3069;
    assign _5369 = _5318 ? _1123 : _5367;
    assign _5331 = _271 == _3087;
    assign _5329 = _271 == _3075;
    assign _5332 = _5329 | _5331;
    assign _5333 = _5332 | _2224;
    assign _5371 = _5333 ? _1123 : _5369;
    assign _234 = _5371;
    always @(posedge _333) begin
        if (_331)
            _2121 <= _1123;
        else
            _2121 <= _234;
    end
    assign _5373 = _2121 | _5372;
    assign _235 = _5373;
    assign _1914 = ~ _1743;
    assign _5381 = _269[0:0];
    assign _5382 = ~ _5381;
    assign _5377 = _1387[4:0];
    assign _5379 = _5377 == _2715;
    assign _5374 = _1387[5:5];
    assign _5376 = _5374 == _1123;
    assign _5380 = _5376 & _5379;
    assign _5383 = _5380 & _5382;
    assign _5384 = _5383 ? _1317 : _1912;
    assign _5385 = _3541 ? _5384 : _1912;
    assign _236 = _5385;
    always @(posedge _333) begin
        if (_331)
            _1912 <= _1339;
        else
            _1912 <= _236;
    end
    assign _1913 = _1912[7:7];
    assign _1915 = _1913 & _1914;
    assign _1770 = g_mode_0 == _1330;
    assign _1916 = _1770 & _1915;
    assign _1917 = _1916 & _235;
    assign _1918 = _1739 | _1917;
    assign _1920 = _1918 & _1919;
    assign _1928 = _1920 & _1927;
    assign _3302 = _1928 & _3301;
    assign _3308 = _3302 & _3307;
    assign _3312 = _3308 & _3311;
    assign _3329 = _3312 | _3328;
    assign _3294 = _3290 == _1331;
    assign _3292 = _3290 == _1330;
    assign _3295 = _3292 | _3294;
    assign _5386 = _2228 & _3295;
    assign _5387 = _5386 | _3329;
    assign _237 = _5387;
    assign _5389 = _237 & _5388;
    assign _5392 = _5389 ? _5391 : _4039;
    assign _238 = _5392;
    always @(posedge _333) begin
        if (_331)
            _4039 <= _2553;
        else
            _4039 <= _238;
    end
    always @* begin
        case (_4039)
        0:
            _4244 <= _4057;
        1:
            _4244 <= _4063;
        2:
            _4244 <= _4069;
        3:
            _4244 <= _4075;
        4:
            _4244 <= _4081;
        5:
            _4244 <= _4087;
        6:
            _4244 <= _4093;
        7:
            _4244 <= _4099;
        8:
            _4244 <= _4105;
        9:
            _4244 <= _4111;
        10:
            _4244 <= _4117;
        11:
            _4244 <= _4123;
        12:
            _4244 <= _4129;
        13:
            _4244 <= _4135;
        14:
            _4244 <= _4141;
        15:
            _4244 <= _4147;
        16:
            _4244 <= _4153;
        17:
            _4244 <= _4159;
        18:
            _4244 <= _4165;
        19:
            _4244 <= _4171;
        20:
            _4244 <= _4177;
        21:
            _4244 <= _4183;
        22:
            _4244 <= _4189;
        23:
            _4244 <= _4195;
        24:
            _4244 <= _4201;
        25:
            _4244 <= _4207;
        26:
            _4244 <= _4213;
        27:
            _4244 <= _4219;
        28:
            _4244 <= _4225;
        29:
            _4244 <= _4231;
        30:
            _4244 <= _4237;
        default:
            _4244 <= _4243;
        endcase
    end
    assign _4299 = ~ _1449;
    assign _4300 = _1619 & _4299;
    assign _4301 = _4300 ? _161 : _4244;
    assign _239 = _2147;
    assign _3321 = ~ _239;
    assign _3319 = ~ _1449;
    assign _3320 = _1619 & _3319;
    assign _3322 = _3320 ? _3321 : _652;
    assign _4303 = _3322 ? _1337 : _4301;
    assign _1733 = g_byte_0[7:1];
    assign _1734 = { _1731,
                     _1733 };
    assign _1725 = g_byte_0[6:0];
    assign _1732 = { _1725,
                     _1731 };
    assign _1735 = _1724 ? _1734 : _1732;
    assign _5397 = _1606 ? _1735 : _5396;
    assign _5398 = _1593 ? _5397 : _5396;
    assign _5399 = _1571 ? _5398 : _5396;
    assign _5400 = _3431 ? _5396 : _5399;
    assign _5393 = g_data_left_0 ? _4304 : g_byte_0;
    assign _5394 = _1570 ? g_byte_0 : _5393;
    assign _5395 = _1642 ? _5394 : g_byte_0;
    assign _5396 = _1634 ? _5395 : g_byte_0;
    assign _5401 = _1557 ? _5400 : _5396;
    assign _240 = _5401;
    always @(posedge _333) begin
        if (_331)
            g_byte_0 <= _1339;
        else
            g_byte_0 <= _240;
    end
    assign _4304 = _3317 ? _4303 : g_byte_0;
    assign _4305 = _4304[0:0];
    assign _4313 = { _4305,
                     _4306,
                     _4307,
                     _4308,
                     _4309,
                     _4310,
                     _4311,
                     _4312 };
    assign _1724 = _1448[5:5];
    assign _4314 = _1724 ? _4304 : _4313;
    assign _4315 = _4314[0:0];
    assign _5409 = g_bitpos_0 + _3069;
    assign _1602 = _1601[5:0];
    assign _1598 = g_cnt_0[5:0];
    assign _1603 = _1598 < _1602;
    assign _1604 = ~ _1603;
    assign _1594 = g_cnt_0[15:6];
    assign _1596 = _1594 == _1135;
    assign _1597 = ~ _1596;
    assign _1605 = _1597 | _1604;
    assign _1606 = _1593 & _1605;
    assign _5410 = _1606 ? _5409 : _5407;
    assign _5411 = _1593 ? _5410 : _5407;
    assign _5412 = _1571 ? _5411 : _5407;
    assign _5413 = _3431 ? _5407 : _5412;
    assign _5403 = g_bitpos_0 + _3069;
    assign _5404 = g_data_left_0 ? _5403 : g_bitpos_0;
    assign _5405 = _1570 ? g_bitpos_0 : _5404;
    assign _5406 = _1642 ? _5405 : g_bitpos_0;
    assign _5407 = _1634 ? _5406 : g_bitpos_0;
    assign _5414 = _1557 ? _5413 : _5407;
    assign _5416 = _3401 ? _1131 : _5414;
    assign _241 = _5416;
    always @(posedge _333) begin
        if (_331)
            g_bitpos_0 <= _1131;
        else
            g_bitpos_0 <= _241;
    end
    always @* begin
        case (g_bitpos_0)
        0:
            _4323 <= _4315;
        1:
            _4323 <= _4316;
        2:
            _4323 <= _4317;
        3:
            _4323 <= _4318;
        4:
            _4323 <= _4319;
        5:
            _4323 <= _4320;
        6:
            _4323 <= _4321;
        default:
            _4323 <= _4322;
        endcase
    end
    assign _3812 = _1448[7:7];
    assign _5427 = _269[1:1];
    assign _5428 = ~ _5427;
    assign _5423 = _1387[4:0];
    assign _5425 = _5423 == _2625;
    assign _5420 = _1387[5:5];
    assign _5422 = _5420 == _3334;
    assign _5426 = _5422 & _5425;
    assign _5429 = _5426 & _5428;
    assign _5430 = _5429 ? _1317 : _5419;
    assign _5431 = _3541 ? _5430 : _5419;
    assign _242 = _5431;
    always @(posedge _333) begin
        if (_331)
            _5419 <= _1339;
        else
            _5419 <= _242;
    end
    assign _5442 = _269[1:1];
    assign _5443 = ~ _5442;
    assign _5438 = _1387[4:0];
    assign _5440 = _5438 == _2631;
    assign _5435 = _1387[5:5];
    assign _5437 = _5435 == _3334;
    assign _5441 = _5437 & _5440;
    assign _5444 = _5441 & _5443;
    assign _5445 = _5444 ? _1317 : _5434;
    assign _5446 = _3541 ? _5445 : _5434;
    assign _243 = _5446;
    always @(posedge _333) begin
        if (_331)
            _5434 <= _1339;
        else
            _5434 <= _243;
    end
    assign _5457 = _269[1:1];
    assign _5458 = ~ _5457;
    assign _5453 = _1387[4:0];
    assign _5455 = _5453 == _2637;
    assign _5450 = _1387[5:5];
    assign _5452 = _5450 == _3334;
    assign _5456 = _5452 & _5455;
    assign _5459 = _5456 & _5458;
    assign _5460 = _5459 ? _1317 : _5449;
    assign _5461 = _3541 ? _5460 : _5449;
    assign _244 = _5461;
    always @(posedge _333) begin
        if (_331)
            _5449 <= _1339;
        else
            _5449 <= _244;
    end
    assign _5472 = _269[1:1];
    assign _5473 = ~ _5472;
    assign _5468 = _1387[4:0];
    assign _5470 = _5468 == _2643;
    assign _5465 = _1387[5:5];
    assign _5467 = _5465 == _3334;
    assign _5471 = _5467 & _5470;
    assign _5474 = _5471 & _5473;
    assign _5475 = _5474 ? _1317 : _5464;
    assign _5476 = _3541 ? _5475 : _5464;
    assign _245 = _5476;
    always @(posedge _333) begin
        if (_331)
            _5464 <= _1339;
        else
            _5464 <= _245;
    end
    assign _5637 = { _5464,
                     _5449,
                     _5434,
                     _5419 };
    assign _5630 = g_crc_0[30:0];
    assign _5632 = { _5630,
                     _1123 };
    assign _5623 = g_crc_0[31:31];
    assign _5624 = _1731 ^ _5623;
    assign _5626 = _5624 ? _5603 : _1306;
    assign _5620 = g_crc_0[30:0];
    assign _5622 = { _5620,
                     _1123 };
    assign _5627 = _5622 ^ _5626;
    assign _5484 = _269[1:1];
    assign _5485 = ~ _5484;
    assign _5480 = _1387[4:0];
    assign _5482 = _5480 == _2685;
    assign _5477 = _1387[5:5];
    assign _5479 = _5477 == _3334;
    assign _5483 = _5479 & _5482;
    assign _5486 = _5483 & _5485;
    assign _5487 = _5486 ? _1317 : _4485;
    assign _5488 = _3541 ? _5487 : _4485;
    assign _246 = _5488;
    always @(posedge _333) begin
        if (_331)
            _4485 <= _1339;
        else
            _4485 <= _246;
    end
    assign _4486 = _4485[5:0];
    assign _5616 = g_cnt_0[5:0];
    assign _5617 = _5616 < _4486;
    assign _5618 = ~ _5617;
    assign _5611 = g_cnt_0[15:6];
    assign _5613 = _5611 == _1135;
    assign _5614 = ~ _5613;
    assign _5496 = _269[1:1];
    assign _5497 = ~ _5496;
    assign _5492 = _1387[4:0];
    assign _5494 = _5492 == _2595;
    assign _5489 = _1387[5:5];
    assign _5491 = _5489 == _3334;
    assign _5495 = _5491 & _5494;
    assign _5498 = _5495 & _5497;
    assign _5499 = _5498 ? _1317 : _1601;
    assign _5500 = _3541 ? _5499 : _1601;
    assign _247 = _5500;
    always @(posedge _333) begin
        if (_331)
            _1601 <= _1339;
        else
            _1601 <= _247;
    end
    assign _3718 = _1601[6:6];
    assign _5610 = ~ _3718;
    assign _5615 = _5610 | _5614;
    assign _5619 = _5615 | _5618;
    assign _5628 = _5619 ? _5627 : _5609;
    assign _1572 = _1557 & _1571;
    assign _1593 = _1572 & g_data_left_0;
    assign _5629 = _1593 ? _5628 : _5609;
    assign _5511 = _269[1:1];
    assign _5512 = ~ _5511;
    assign _5507 = _1387[4:0];
    assign _5509 = _5507 == _2589;
    assign _5504 = _1387[5:5];
    assign _5506 = _5504 == _3334;
    assign _5510 = _5506 & _5509;
    assign _5513 = _5510 & _5512;
    assign _5514 = _5513 ? _1317 : _5503;
    assign _5515 = _3541 ? _5514 : _5503;
    assign _248 = _5515;
    always @(posedge _333) begin
        if (_331)
            _5503 <= _1339;
        else
            _5503 <= _248;
    end
    assign _5530 = _5503[5:0];
    assign _5525 = g_left_0 - _3831;
    assign _5526 = _3807 ? _5525 : _5523;
    assign _5527 = _1571 ? _5526 : _5523;
    assign _5528 = _3431 ? _5523 : _5527;
    assign _5519 = g_left_0 - _3831;
    assign _5520 = g_data_left_0 ? g_left_0 : _5519;
    assign _5521 = _1570 ? g_left_0 : _5520;
    assign _5522 = _1642 ? _5521 : g_left_0;
    assign _5523 = _1634 ? _5522 : g_left_0;
    assign _5529 = _1557 ? _5528 : _5523;
    assign _5531 = _5517 ? _5530 : _5529;
    assign _5533 = _3401 ? _2473 : _5531;
    assign _249 = _5533;
    always @(posedge _333) begin
        if (_331)
            g_left_0 <= _2473;
        else
            g_left_0 <= _249;
    end
    assign _1640 = g_left_0 == _2473;
    assign _1641 = ~ _1640;
    assign _3805 = ~ g_data_left_0;
    assign _3804 = _1557 & _1571;
    assign _3806 = _3804 & _3805;
    assign _3807 = _3806 & _1641;
    assign _5633 = _3807 ? _5632 : _5629;
    assign _1571 = ~ _1570;
    assign _5634 = _1571 ? _5633 : _5609;
    assign _5635 = _3431 ? _5609 : _5634;
    assign _5544 = _269[1:1];
    assign _5545 = ~ _5544;
    assign _5540 = _1387[4:0];
    assign _5542 = _5540 == _2601;
    assign _5537 = _1387[5:5];
    assign _5539 = _5537 == _3334;
    assign _5543 = _5539 & _5542;
    assign _5546 = _5543 & _5545;
    assign _5547 = _5546 ? _1317 : _5536;
    assign _5548 = _3541 ? _5547 : _5536;
    assign _250 = _5548;
    always @(posedge _333) begin
        if (_331)
            _5536 <= _1339;
        else
            _5536 <= _250;
    end
    assign _5559 = _269[1:1];
    assign _5560 = ~ _5559;
    assign _5555 = _1387[4:0];
    assign _5557 = _5555 == _2607;
    assign _5552 = _1387[5:5];
    assign _5554 = _5552 == _3334;
    assign _5558 = _5554 & _5557;
    assign _5561 = _5558 & _5560;
    assign _5562 = _5561 ? _1317 : _5551;
    assign _5563 = _3541 ? _5562 : _5551;
    assign _251 = _5563;
    always @(posedge _333) begin
        if (_331)
            _5551 <= _1339;
        else
            _5551 <= _251;
    end
    assign _5574 = _269[1:1];
    assign _5575 = ~ _5574;
    assign _5570 = _1387[4:0];
    assign _5572 = _5570 == _2613;
    assign _5567 = _1387[5:5];
    assign _5569 = _5567 == _3334;
    assign _5573 = _5569 & _5572;
    assign _5576 = _5573 & _5575;
    assign _5577 = _5576 ? _1317 : _5566;
    assign _5578 = _3541 ? _5577 : _5566;
    assign _252 = _5578;
    always @(posedge _333) begin
        if (_331)
            _5566 <= _1339;
        else
            _5566 <= _252;
    end
    assign _5589 = _269[1:1];
    assign _5590 = ~ _5589;
    assign _5585 = _1387[4:0];
    assign _5587 = _5585 == _2619;
    assign _5582 = _1387[5:5];
    assign _5584 = _5582 == _3334;
    assign _5588 = _5584 & _5587;
    assign _5591 = _5588 & _5590;
    assign _5592 = _5591 ? _1317 : _5581;
    assign _5593 = _3541 ? _5592 : _5581;
    assign _253 = _5593;
    always @(posedge _333) begin
        if (_331)
            _5581 <= _1339;
        else
            _5581 <= _253;
    end
    assign _5603 = { _5581,
                     _5566,
                     _5551,
                     _5536 };
    assign _5600 = g_crc_0[31:31];
    assign _5601 = _4325 ^ _5600;
    assign _5604 = _5601 ? _5603 : _1306;
    assign _5597 = g_crc_0[30:0];
    assign _5599 = { _5597,
                     _1123 };
    assign _5605 = _5599 ^ _5604;
    assign _5594 = g_crc_0[30:0];
    assign _5596 = { _5594,
                     _1123 };
    assign _5606 = g_data_left_0 ? _5605 : _5596;
    assign _5607 = _1570 ? g_crc_0 : _5606;
    assign _5608 = _1642 ? _5607 : g_crc_0;
    assign _5609 = _1634 ? _5608 : g_crc_0;
    assign _5636 = _1557 ? _5635 : _5609;
    assign _5638 = _3401 ? _5637 : _5636;
    assign _5640 = _3170 ? _1306 : _5638;
    assign _254 = _5640;
    always @(posedge _333) begin
        if (_331)
            g_crc_0 <= _1306;
        else
            g_crc_0 <= _254;
    end
    assign _3811 = g_crc_0[31:31];
    assign _3813 = _3811 ^ _3812;
    assign _4324 = g_data_left_0 ? _4323 : _3813;
    assign _4325 = _1570 ? _3428 : _4324;
    assign _5641 = _1642 ? _4325 : g_last_0;
    assign _5642 = _1634 ? _5641 : g_last_0;
    assign _5644 = _1557 ? _5643 : _5642;
    assign _5646 = _3401 ? _3334 : _5644;
    assign _255 = _5646;
    always @(posedge _333) begin
        if (_331)
            g_last_0 <= vdd;
        else
            g_last_0 <= _255;
    end
    assign _3427 = ~ g_last_0;
    assign _3424 = _1561 == _1330;
    assign _3428 = _3424 ? _3427 : gnd;
    assign _5648 = _1477 == _1330;
    assign _5649 = _5648 ? _1467 : g_prev_0;
    assign _5650 = _1557 ? _5649 : g_prev_0;
    assign _5652 = _3401 ? _3334 : _5650;
    assign _256 = _5652;
    always @(posedge _333) begin
        if (_331)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _256;
    end
    assign _1730 = _1467 == g_prev_0;
    assign _1727 = _1477 == _1330;
    assign _1731 = _1727 ? _1730 : _1467;
    assign _3429 = _1731 == _3428;
    assign _3430 = ~ _3429;
    assign _3431 = _1570 & _3430;
    assign _5663 = _3431 ? _5658 : _5662;
    assign _5654 = g_cnt_0 + _6252;
    assign _5655 = g_data_left_0 ? _5654 : g_cnt_0;
    assign _5656 = _1570 ? g_cnt_0 : _5655;
    assign _5657 = _1642 ? _5656 : g_cnt_0;
    assign _5658 = _1634 ? _5657 : g_cnt_0;
    assign _5664 = _1557 ? _5663 : _5658;
    assign _5666 = _3401 ? _1230 : _5664;
    assign _257 = _5666;
    always @(posedge _333) begin
        if (_331)
            g_cnt_0 <= _1230;
        else
            g_cnt_0 <= _257;
    end
    assign g_data_left_0 = g_cnt_0 < _1591;
    assign _1635 = _1570 | g_data_left_0;
    assign _1642 = _1635 | _1641;
    assign _5683 = _1642 ? _5682 : g_run_0;
    assign _5684 = _1634 ? _5683 : g_run_0;
    assign _5702 = _1557 ? _5701 : _5684;
    assign _5704 = _3401 ? _1131 : _5702;
    assign _258 = _5704;
    always @(posedge _333) begin
        if (_331)
            g_run_0 <= _1131;
        else
            g_run_0 <= _258;
    end
    assign _1569 = g_run_0 == _1568;
    assign _5712 = _269[1:1];
    assign _5713 = ~ _5712;
    assign _5708 = _1387[4:0];
    assign _5710 = _5708 == _2583;
    assign _5705 = _1387[5:5];
    assign _5707 = _5705 == _3334;
    assign _5711 = _5707 & _5710;
    assign _5714 = _5711 & _5713;
    assign _5715 = _5714 ? _1317 : _1560;
    assign _5716 = _3541 ? _5715 : _1560;
    assign _259 = _5716;
    always @(posedge _333) begin
        if (_331)
            _1560 <= _1339;
        else
            _1560 <= _259;
    end
    assign _1561 = _1560[1:0];
    assign _1563 = _1561 == _2229;
    assign _1564 = ~ _1563;
    assign _1570 = _1564 & _1569;
    assign _3313 = ~ _1570;
    assign _3314 = _3313 & g_data_left_0;
    assign _3317 = _3314 & _3316;
    assign _1553 = ~ _1547;
    assign _1554 = _1550 & _1553;
    always @(posedge _333) begin
        if (_331)
            _1550 <= _1123;
        else
            _1550 <= _1547;
    end
    assign _1551 = ~ _1550;
    assign _1543 = _360[7:7];
    assign _1542 = _360[6:6];
    assign _1541 = _360[5:5];
    assign _1540 = _360[4:4];
    assign _1539 = _360[3:3];
    assign _1538 = _360[2:2];
    assign _1537 = _360[1:1];
    assign _1536 = _360[0:0];
    assign _1535 = _1454[2:0];
    always @* begin
        case (_1535)
        0:
            _1544 <= _1536;
        1:
            _1544 <= _1537;
        2:
            _1544 <= _1538;
        3:
            _1544 <= _1539;
        4:
            _1544 <= _1540;
        5:
            _1544 <= _1541;
        6:
            _1544 <= _1542;
        default:
            _1544 <= _1543;
        endcase
    end
    always @(posedge _333) begin
        if (_331)
            _1547 <= _1123;
        else
            _1547 <= _1544;
    end
    assign _1552 = _1547 & _1551;
    assign _1534 = _1448[2:2];
    assign _1555 = _1534 ? _1554 : _1552;
    assign _5724 = _269[1:1];
    assign _5725 = ~ _5724;
    assign _5720 = _1387[4:0];
    assign _5722 = _5720 == _2553;
    assign _5717 = _1387[5:5];
    assign _5719 = _5717 == _3334;
    assign _5723 = _5719 & _5722;
    assign _5726 = _5723 & _5725;
    assign _5727 = _5726 ? _1317 : _1493;
    assign _5728 = _3541 ? _5727 : _1493;
    assign _260 = _5728;
    always @(posedge _333) begin
        if (_331)
            _1493 <= _1339;
        else
            _1493 <= _260;
    end
    assign _5736 = _269[1:1];
    assign _5737 = ~ _5736;
    assign _5732 = _1387[4:0];
    assign _5734 = _5732 == _2559;
    assign _5729 = _1387[5:5];
    assign _5731 = _5729 == _3334;
    assign _5735 = _5731 & _5734;
    assign _5738 = _5735 & _5737;
    assign _5739 = _5738 ? _1317 : _1490;
    assign _5740 = _3541 ? _5739 : _1490;
    assign _261 = _5740;
    always @(posedge _333) begin
        if (_331)
            _1490 <= _1339;
        else
            _1490 <= _261;
    end
    assign _1494 = { _1490,
                     _1493 };
    assign _1524 = _1494[15:1];
    assign _1525 = { _1123,
                     _1524 };
    always @(posedge _333) begin
        if (_331)
            _1528 <= _1230;
        else
            _1528 <= _1525;
    end
    assign _1630 = _1528 == _1230;
    assign _1628 = _1486 == _1230;
    assign _1631 = _1521 ? _1630 : _1628;
    assign _1632 = _1482 ? vdd : _1631;
    assign _1633 = _1451 ? _1555 : _1632;
    assign _1625 = ~ _1449;
    assign _1624 = _1445 | _1623;
    assign _1626 = _1624 & _1625;
    assign _1634 = _1626 & _1633;
    assign _3318 = _1634 & _3317;
    assign _3324 = _3318 & _3323;
    assign _5741 = ~ _1449;
    assign _5742 = _1619 & _5741;
    assign _5743 = _5742 & _3324;
    assign _5747 = _5743 ? _1123 : _5745;
    assign _5256 = _271 == _3093;
    assign _5749 = _5256 ? _1123 : _5747;
    assign _5269 = _271 == _3087;
    assign _5267 = _271 == _3099;
    assign _5270 = _5267 | _5269;
    assign _5271 = _5270 | _2224;
    assign _5751 = _5271 ? _1123 : _5749;
    assign _262 = _5751;
    always @(posedge _333) begin
        if (_331)
            _2147 <= _1123;
        else
            _2147 <= _262;
    end
    assign _5753 = _2147 | _5752;
    assign _263 = _5753;
    assign _1620 = ~ _1449;
    assign _5761 = _269[1:1];
    assign _5762 = ~ _5761;
    assign _5757 = _1387[4:0];
    assign _5759 = _5757 == _2715;
    assign _5754 = _1387[5:5];
    assign _5756 = _5754 == _3334;
    assign _5760 = _5756 & _5759;
    assign _5763 = _5760 & _5762;
    assign _5764 = _5763 ? _1317 : _1618;
    assign _5765 = _3541 ? _5764 : _1618;
    assign _264 = _5765;
    always @(posedge _333) begin
        if (_331)
            _1618 <= _1339;
        else
            _1618 <= _264;
    end
    assign _1619 = _1618[7:7];
    assign _1621 = _1619 & _1620;
    assign _1622 = _1476 & _1621;
    assign _1623 = _1622 & _263;
    assign _4368 = _1476 & _1474;
    assign _683 = g_mode == _1389;
    assign _4367 = _1445 | _683;
    assign _4369 = _4367 | _4368;
    assign _4370 = _4369 | _1623;
    assign _4372 = _4370 & _4371;
    assign _5775 = _4372 ? _5774 : _1486;
    assign _5777 = _3401 ? _1230 : _5775;
    assign _265 = _5777;
    always @(posedge _333) begin
        if (_331)
            _1486 <= _1230;
        else
            _1486 <= _265;
    end
    assign _1500 = _1486 < _1499;
    assign _1501 = ~ _1500;
    assign _1483 = _1474 & _1479;
    assign _1502 = _1483 & _1501;
    assign _1519 = _1502 & _1518;
    assign _1521 = _1519 & _1520;
    assign _1530 = _1521 ? _1529 : _1522;
    assign _1477 = _1448[4:3];
    assign _1479 = _1477 == _1331;
    assign _1480 = ~ _1479;
    assign _1481 = _1476 | _1480;
    assign _1473 = ~ _1451;
    always @(posedge _333) begin
        if (_331)
            _1470 <= _1123;
        else
            _1470 <= _1467;
    end
    assign _1463 = _360[7:7];
    assign _1462 = _360[6:6];
    assign _1461 = _360[5:5];
    assign _1460 = _360[4:4];
    assign _1459 = _360[3:3];
    assign _1458 = _360[2:2];
    assign _1457 = _360[1:1];
    assign _1456 = _360[0:0];
    assign _5785 = _269[1:1];
    assign _5786 = ~ _5785;
    assign _5781 = _1387[4:0];
    assign _5783 = _5781 == _2577;
    assign _5778 = _1387[5:5];
    assign _5780 = _5778 == _3334;
    assign _5784 = _5780 & _5783;
    assign _5787 = _5784 & _5786;
    assign _5788 = _5787 ? _1317 : _1454;
    assign _5789 = _3541 ? _5788 : _1454;
    assign _266 = _5789;
    always @(posedge _333) begin
        if (_331)
            _1454 <= _1339;
        else
            _1454 <= _266;
    end
    assign _1455 = _1454[5:3];
    always @* begin
        case (_1455)
        0:
            _1464 <= _1456;
        1:
            _1464 <= _1457;
        2:
            _1464 <= _1458;
        3:
            _1464 <= _1459;
        4:
            _1464 <= _1460;
        5:
            _1464 <= _1461;
        6:
            _1464 <= _1462;
        default:
            _1464 <= _1463;
        endcase
    end
    always @(posedge _333) begin
        if (_331)
            _1467 <= _1123;
        else
            _1467 <= _1464;
    end
    assign _1471 = _1467 ^ _1470;
    assign _1472 = _1449 & _1471;
    assign _1474 = _1472 & _1473;
    assign _1482 = _1474 & _1481;
    assign _1533 = _1482 ? _1532 : _1530;
    assign _1451 = _1448[1:1];
    assign _1556 = _1451 ? _1555 : _1533;
    assign _5797 = _269[1:1];
    assign _5798 = ~ _5797;
    assign _5793 = _1387[4:0];
    assign _5795 = _5793 == _2571;
    assign _5790 = _1387[5:5];
    assign _5792 = _5790 == _3334;
    assign _5796 = _5792 & _5795;
    assign _5799 = _5796 & _5798;
    assign _5800 = _5799 ? _1317 : _1448;
    assign _5801 = _3541 ? _5800 : _1448;
    assign _267 = _5801;
    always @(posedge _333) begin
        if (_331)
            _1448 <= _1339;
        else
            _1448 <= _267;
    end
    assign _1449 = _1448[0:0];
    assign _1445 = g_mode == _1331;
    assign _1450 = _1445 & _1449;
    assign _1557 = _1450 & _1556;
    assign _5863 = _1557 ? _5862 : _5811;
    assign _1614 = _271 == _3099;
    assign _5865 = _1614 ? _2229 : _5863;
    assign _5517 = _271 == _3105;
    assign _5872 = _5517 ? _5871 : _5865;
    assign _3401 = _271 == _3093;
    assign _5879 = _3401 ? _5878 : _5872;
    assign _3169 = _271 == _3087;
    assign _3170 = _3169 | _2224;
    assign _5881 = _3170 ? _2229 : _5879;
    assign _268 = _5881;
    always @(posedge _333) begin
        if (_331)
            g_mode <= _2229;
        else
            g_mode <= _268;
    end
    assign _1476 = g_mode == _1330;
    assign _2143 = _1476 | _1445;
    assign _5882 = { _2143,
                     _2117 };
    assign _269 = _5882;
    assign _5890 = _269[0:0];
    assign _5891 = ~ _5890;
    assign _5886 = _1387[4:0];
    assign _5888 = _5886 == _2571;
    assign _5883 = _1387[5:5];
    assign _5885 = _5883 == _1123;
    assign _5889 = _5885 & _5888;
    assign _5892 = _5889 & _5891;
    assign _5893 = _5892 ? _1317 : _1742;
    assign _3540 = _1301 == _3099;
    assign _3541 = _1300 & _3540;
    assign _5894 = _3541 ? _5893 : _1742;
    assign _270 = _5894;
    always @(posedge _333) begin
        if (_331)
            _1742 <= _1339;
        else
            _1742 <= _270;
    end
    assign _1743 = _1742[0:0];
    assign _3363 = ~ _1743;
    assign _3364 = _1739 & _3363;
    assign _3366 = _3364 & _3365;
    assign _3368 = _3366 & _3367;
    assign _3372 = _3368 & _3371;
    assign _3373 = _3372 & _1850;
    assign _3376 = _3373 & _3375;
    assign _5908 = _3376 ? _2229 : _5906;
    assign _5960 = _1851 ? _5959 : _5908;
    assign _1908 = _271 == _3075;
    assign _5962 = _1908 ? _2229 : _5960;
    assign _4825 = _271 == _3081;
    assign _5969 = _4825 ? _5968 : _5962;
    assign _3362 = _271 == _3069;
    assign _5976 = _3362 ? _5975 : _5969;
    assign _2265 = _768[90:88];
    assign _2264 = _762[90:88];
    assign _2263 = _756[90:88];
    assign _2262 = _356[90:88];
    always @* begin
        case (f_winner)
        0:
            _2266 <= _2262;
        1:
            _2266 <= _2263;
        2:
            _2266 <= _2264;
        default:
            _2266 <= _2265;
        endcase
    end
    assign _2258 = _768[87:87];
    assign _2257 = _762[87:87];
    assign _2256 = _756[87:87];
    assign _2255 = _356[87:87];
    always @* begin
        case (f_winner)
        0:
            _2259 <= _2255;
        1:
            _2259 <= _2256;
        2:
            _2259 <= _2257;
        default:
            _2259 <= _2258;
        endcase
    end
    assign _5895 = ~ _2259;
    assign _5896 = _1247 & _5895;
    assign _5898 = _5896 ? _2266 : _1131;
    assign _271 = _5898;
    assign _3127 = _271 == _3087;
    assign _3128 = _3127 | _2224;
    assign _5978 = _3128 ? _2229 : _5976;
    assign _272 = _5978;
    always @(posedge _333) begin
        if (_331)
            g_mode_0 <= _2229;
        else
            g_mode_0 <= _272;
    end
    assign _1739 = g_mode_0 == _1331;
    assign _1744 = _1739 & _1743;
    assign _1851 = _1744 & _1850;
    assign _1866 = _1851 & _1865;
    assign _1887 = _1866 & g_data_left;
    assign _1900 = _1887 & _1899;
    assign _1906 = _1900 & _1905;
    assign _1954 = _1906 | _1953;
    assign _3120 = _1954 & _3119;
    assign _4012 = _3120 | _3163;
    assign _5981 = _1317[5:0];
    assign _5980 = _3258 == _2095;
    assign _5982 = _5980 ? _5981 : _1250;
    assign _5983 = _3256 ? _5982 : _1250;
    assign _273 = _5983;
    always @(posedge _333) begin
        if (_331)
            _1250 <= _2473;
        else
            _1250 <= _273;
    end
    assign _3121 = _1250[3:3];
    assign _4013 = _3121 & _4012;
    assign _274 = _4013;
    assign _4048 = _274 | _4047;
    assign _4050 = _4048 & _4049;
    assign _5984 = _4050 ^ _5389;
    assign _5990 = _5984 ? _5989 : _275;
    always @(posedge _333) begin
        if (_331)
            _5993 <= _2473;
        else
            _5993 <= _5990;
    end
    assign _275 = _5993;
    assign _652 = _275 == _2473;
    assign _5995 = _652 ? _1337 : _4244;
    assign _3289 = _751[28:27];
    assign _3287 = _768[95:94];
    assign _3286 = _762[95:94];
    assign _3285 = _756[95:94];
    assign _3284 = _356[95:94];
    always @* begin
        case (f_winner)
        0:
            _3288 <= _3284;
        1:
            _3288 <= _3285;
        2:
            _3288 <= _3286;
        default:
            _3288 <= _3287;
        endcase
    end
    assign _3290 = _2227 ? _3289 : _3288;
    always @* begin
        case (_3290)
        0:
            _6007 <= _645;
        1:
            _6007 <= _5995;
        2:
            _6007 <= _6004;
        default:
            _6007 <= _6006;
        endcase
    end
    assign _6008 = _2228 ? _6007 : _645;
    assign _276 = _6008;
    always @(posedge _333) begin
        if (_331)
            _645 <= _1339;
        else
            _645 <= _276;
    end
    assign _646 = _645[0:0];
    assign _6019 = 8'b00001000;
    assign _6018 = 8'b00000111;
    assign _6017 = _640 - _3149;
    assign _6014 = _751[30:29];
    assign _768 = _355[511:400];
    assign _6012 = _768[99:98];
    assign _762 = _355[399:288];
    assign _6011 = _762[99:98];
    assign _6010 = _756[99:98];
    assign _6009 = _356[99:98];
    always @* begin
        case (f_winner)
        0:
            _6013 <= _6009;
        1:
            _6013 <= _6010;
        2:
            _6013 <= _6011;
        default:
            _6013 <= _6012;
        endcase
    end
    assign _6015 = _2227 ? _6014 : _6013;
    always @* begin
        case (_6015)
        0:
            _6020 <= _640;
        1:
            _6020 <= _6017;
        2:
            _6020 <= _6018;
        default:
            _6020 <= _6019;
        endcase
    end
    assign _6021 = _2228 ? _6020 : _640;
    assign _277 = _6021;
    always @(posedge _333) begin
        if (_331)
            _640 <= _1339;
        else
            _640 <= _277;
    end
    assign _642 = _640 == _1339;
    assign _873 = _756[61:58];
    always @* begin
        case (_873)
        0:
            _874 <= vdd;
        1:
            _874 <= _642;
        2:
            _874 <= _646;
        3:
            _874 <= _650;
        4:
            _874 <= _652;
        5:
            _874 <= _654;
        6:
            _874 <= _658;
        7:
            _874 <= _664;
        8:
            _874 <= _669;
        9:
            _874 <= _672;
        10:
            _874 <= _675;
        11:
            _874 <= _678;
        12:
            _874 <= _683;
        13:
            _874 <= _686;
        14:
            _874 <= _689;
        default:
            _874 <= _692;
        endcase
    end
    assign _876 = _874 ^ _875;
    assign _868 = _756[57:42];
    assign _870 = _868 == _1120;
    assign _859 = _805[57:42];
    assign _860 = { gnd,
                    _859 };
    assign _861 = _860 + _848;
    always @(posedge _333) begin
        if (_331)
            _864 <= _1190;
        else
            _864 <= _861;
    end
    assign _865 = _864 < _804;
    assign _866 = ~ _865;
    assign _855 = _756[41:26];
    assign _857 = _855 == _1230;
    assign _600 = _596 + _3069;
    assign _6036 = _596 + _3069;
    assign _6032 = _596 == _3105;
    assign _6033 = ~ _6032;
    assign _6030 = _376[0:0];
    assign _6034 = _6030 & _6033;
    assign _6037 = _6034 ? _6036 : _596;
    assign _6027 = _376[0:0];
    assign _6028 = ~ _6027;
    assign _6026 = f_chg_now[0:0];
    assign _6029 = _6026 & _6028;
    assign _6039 = _6029 ? _3069 : _6037;
    assign _6023 = _340 == _1331;
    assign _6025 = _6023 ? _1131 : _596;
    assign _6022 = _340 == _1330;
    assign _6040 = _6022 ? _6039 : _6025;
    assign _278 = _6040;
    always @(posedge _333) begin
        if (_331)
            _596 <= _1131;
        else
            _596 <= _278;
    end
    assign _598 = _596 == _3105;
    assign _601 = _598 ? _596 : _600;
    assign _591 = _376[0:0];
    assign _592 = ~ _591;
    assign _590 = f_chg_now[0:0];
    assign _593 = _590 & _592;
    assign _603 = _593 ? _3069 : _601;
    assign _587 = f_changed_all[0:0];
    assign _588 = f_in_fetch & _587;
    assign _604 = _588 ? _603 : _1131;
    assign _839 = _809[0:0];
    assign _841 = _839 ? _604 : _1131;
    assign _579 = _575 + _3069;
    assign _6055 = _575 + _3069;
    assign _6051 = _575 == _3105;
    assign _6052 = ~ _6051;
    assign _6049 = _376[1:1];
    assign _6053 = _6049 & _6052;
    assign _6056 = _6053 ? _6055 : _575;
    assign _6046 = _376[1:1];
    assign _6047 = ~ _6046;
    assign _6045 = f_chg_now[1:1];
    assign _6048 = _6045 & _6047;
    assign _6058 = _6048 ? _3069 : _6056;
    assign _6042 = _340 == _1331;
    assign _6044 = _6042 ? _1131 : _575;
    assign _6041 = _340 == _1330;
    assign _6059 = _6041 ? _6058 : _6044;
    assign _279 = _6059;
    always @(posedge _333) begin
        if (_331)
            _575 <= _1131;
        else
            _575 <= _279;
    end
    assign _577 = _575 == _3105;
    assign _580 = _577 ? _575 : _579;
    assign _570 = _376[1:1];
    assign _571 = ~ _570;
    assign _569 = f_chg_now[1:1];
    assign _572 = _569 & _571;
    assign _582 = _572 ? _3069 : _580;
    assign _566 = f_changed_all[1:1];
    assign _567 = f_in_fetch & _566;
    assign _583 = _567 ? _582 : _1131;
    assign _836 = _809[1:1];
    assign _838 = _836 ? _583 : _1131;
    assign _842 = _838 < _841;
    assign _843 = _842 ? _841 : _838;
    assign _556 = _552 + _3069;
    assign _6074 = _552 + _3069;
    assign _6070 = _552 == _3105;
    assign _6071 = ~ _6070;
    assign _6068 = _376[2:2];
    assign _6072 = _6068 & _6071;
    assign _6075 = _6072 ? _6074 : _552;
    assign _6065 = _376[2:2];
    assign _6066 = ~ _6065;
    assign _6064 = f_chg_now[2:2];
    assign _6067 = _6064 & _6066;
    assign _6077 = _6067 ? _3069 : _6075;
    assign _6061 = _340 == _1331;
    assign _6063 = _6061 ? _1131 : _552;
    assign _6060 = _340 == _1330;
    assign _6078 = _6060 ? _6077 : _6063;
    assign _280 = _6078;
    always @(posedge _333) begin
        if (_331)
            _552 <= _1131;
        else
            _552 <= _280;
    end
    assign _554 = _552 == _3105;
    assign _557 = _554 ? _552 : _556;
    assign _547 = _376[2:2];
    assign _548 = ~ _547;
    assign _546 = f_chg_now[2:2];
    assign _549 = _546 & _548;
    assign _559 = _549 ? _3069 : _557;
    assign _543 = f_changed_all[2:2];
    assign _544 = f_in_fetch & _543;
    assign _560 = _544 ? _559 : _1131;
    assign _831 = _809[2:2];
    assign _833 = _831 ? _560 : _1131;
    assign _535 = _531 + _3069;
    assign _6093 = _531 + _3069;
    assign _6089 = _531 == _3105;
    assign _6090 = ~ _6089;
    assign _6087 = _376[3:3];
    assign _6091 = _6087 & _6090;
    assign _6094 = _6091 ? _6093 : _531;
    assign _6084 = _376[3:3];
    assign _6085 = ~ _6084;
    assign _6083 = f_chg_now[3:3];
    assign _6086 = _6083 & _6085;
    assign _6096 = _6086 ? _3069 : _6094;
    assign _6080 = _340 == _1331;
    assign _6082 = _6080 ? _1131 : _531;
    assign _6079 = _340 == _1330;
    assign _6097 = _6079 ? _6096 : _6082;
    assign _281 = _6097;
    always @(posedge _333) begin
        if (_331)
            _531 <= _1131;
        else
            _531 <= _281;
    end
    assign _533 = _531 == _3105;
    assign _536 = _533 ? _531 : _535;
    assign _526 = _376[3:3];
    assign _527 = ~ _526;
    assign _525 = f_chg_now[3:3];
    assign _528 = _525 & _527;
    assign _538 = _528 ? _3069 : _536;
    assign _522 = f_changed_all[3:3];
    assign _523 = f_in_fetch & _522;
    assign _539 = _523 ? _538 : _1131;
    assign _828 = _809[3:3];
    assign _830 = _828 ? _539 : _1131;
    assign _834 = _830 < _833;
    assign _835 = _834 ? _833 : _830;
    assign _844 = _835 < _843;
    assign _845 = _844 ? _843 : _835;
    assign _510 = _506 + _3069;
    assign _6112 = _506 + _3069;
    assign _6108 = _506 == _3105;
    assign _6109 = ~ _6108;
    assign _6106 = _376[4:4];
    assign _6110 = _6106 & _6109;
    assign _6113 = _6110 ? _6112 : _506;
    assign _6103 = _376[4:4];
    assign _6104 = ~ _6103;
    assign _6102 = f_chg_now[4:4];
    assign _6105 = _6102 & _6104;
    assign _6115 = _6105 ? _3069 : _6113;
    assign _6099 = _340 == _1331;
    assign _6101 = _6099 ? _1131 : _506;
    assign _6098 = _340 == _1330;
    assign _6116 = _6098 ? _6115 : _6101;
    assign _282 = _6116;
    always @(posedge _333) begin
        if (_331)
            _506 <= _1131;
        else
            _506 <= _282;
    end
    assign _508 = _506 == _3105;
    assign _511 = _508 ? _506 : _510;
    assign _501 = _376[4:4];
    assign _502 = ~ _501;
    assign _500 = f_chg_now[4:4];
    assign _503 = _500 & _502;
    assign _513 = _503 ? _3069 : _511;
    assign _497 = f_changed_all[4:4];
    assign _498 = f_in_fetch & _497;
    assign _514 = _498 ? _513 : _1131;
    assign _821 = _809[4:4];
    assign _823 = _821 ? _514 : _1131;
    assign _489 = _485 + _3069;
    assign _6131 = _485 + _3069;
    assign _6127 = _485 == _3105;
    assign _6128 = ~ _6127;
    assign _6125 = _376[5:5];
    assign _6129 = _6125 & _6128;
    assign _6132 = _6129 ? _6131 : _485;
    assign _6122 = _376[5:5];
    assign _6123 = ~ _6122;
    assign _6121 = f_chg_now[5:5];
    assign _6124 = _6121 & _6123;
    assign _6134 = _6124 ? _3069 : _6132;
    assign _6118 = _340 == _1331;
    assign _6120 = _6118 ? _1131 : _485;
    assign _6117 = _340 == _1330;
    assign _6135 = _6117 ? _6134 : _6120;
    assign _283 = _6135;
    always @(posedge _333) begin
        if (_331)
            _485 <= _1131;
        else
            _485 <= _283;
    end
    assign _487 = _485 == _3105;
    assign _490 = _487 ? _485 : _489;
    assign _480 = _376[5:5];
    assign _481 = ~ _480;
    assign _479 = f_chg_now[5:5];
    assign _482 = _479 & _481;
    assign _492 = _482 ? _3069 : _490;
    assign _476 = f_changed_all[5:5];
    assign _477 = f_in_fetch & _476;
    assign _493 = _477 ? _492 : _1131;
    assign _818 = _809[5:5];
    assign _820 = _818 ? _493 : _1131;
    assign _824 = _820 < _823;
    assign _825 = _824 ? _823 : _820;
    assign _466 = _462 + _3069;
    assign _6150 = _462 + _3069;
    assign _6146 = _462 == _3105;
    assign _6147 = ~ _6146;
    assign _6144 = _376[6:6];
    assign _6148 = _6144 & _6147;
    assign _6151 = _6148 ? _6150 : _462;
    assign _6141 = _376[6:6];
    assign _6142 = ~ _6141;
    assign _6140 = f_chg_now[6:6];
    assign _6143 = _6140 & _6142;
    assign _6153 = _6143 ? _3069 : _6151;
    assign _6137 = _340 == _1331;
    assign _6139 = _6137 ? _1131 : _462;
    assign _6136 = _340 == _1330;
    assign _6154 = _6136 ? _6153 : _6139;
    assign _284 = _6154;
    always @(posedge _333) begin
        if (_331)
            _462 <= _1131;
        else
            _462 <= _284;
    end
    assign _464 = _462 == _3105;
    assign _467 = _464 ? _462 : _466;
    assign _457 = _376[6:6];
    assign _458 = ~ _457;
    assign _456 = f_chg_now[6:6];
    assign _459 = _456 & _458;
    assign _469 = _459 ? _3069 : _467;
    assign _453 = f_changed_all[6:6];
    assign _454 = f_in_fetch & _453;
    assign _470 = _454 ? _469 : _1131;
    assign _813 = _809[6:6];
    assign _815 = _813 ? _470 : _1131;
    assign _445 = _441 + _3069;
    assign _6169 = _441 + _3069;
    assign _6165 = _441 == _3105;
    assign _6166 = ~ _6165;
    assign _6163 = _376[7:7];
    assign _6167 = _6163 & _6166;
    assign _6170 = _6167 ? _6169 : _441;
    assign _6160 = _376[7:7];
    assign _6161 = ~ _6160;
    assign _6159 = f_chg_now[7:7];
    assign _6162 = _6159 & _6161;
    assign _6172 = _6162 ? _3069 : _6170;
    assign _6156 = _340 == _1331;
    assign _6158 = _6156 ? _1131 : _441;
    assign _6155 = _340 == _1330;
    assign _6173 = _6155 ? _6172 : _6158;
    assign _285 = _6173;
    always @(posedge _333) begin
        if (_331)
            _441 <= _1131;
        else
            _441 <= _285;
    end
    assign _443 = _441 == _3105;
    assign _446 = _443 ? _441 : _445;
    assign _436 = _376[7:7];
    assign _437 = ~ _436;
    assign _435 = f_chg_now[7:7];
    assign _438 = _435 & _437;
    assign _448 = _438 ? _3069 : _446;
    assign _432 = f_changed_all[7:7];
    assign _433 = f_in_fetch & _432;
    assign _449 = _433 ? _448 : _1131;
    assign _809 = _805[23:16];
    assign _810 = _809[7:7];
    assign _812 = _810 ? _449 : _1131;
    assign _816 = _812 < _815;
    assign _817 = _816 ? _815 : _812;
    assign _826 = _817 < _825;
    assign _827 = _826 ? _825 : _817;
    assign _846 = _827 < _845;
    assign _847 = _846 ? _845 : _827;
    assign _848 = { _1174,
                    _847 };
    assign _6176 = f_beat == _3069;
    assign _6177 = _6176 ? _306 : _354;
    assign _6174 = _340 == _1330;
    assign _6178 = _6174 ? _6177 : _354;
    assign _286 = _6178;
    always @(posedge _333) begin
        if (_331)
            _354 <= _1405;
        else
            _354 <= _286;
    end
    assign _421 = f_beat == _3069;
    assign _422 = f_in_fetch & _421;
    assign _423 = _422 ? _306 : _354;
    assign _6181 = f_beat == _3075;
    assign _6182 = _6181 ? _306 : _351;
    assign _6179 = _340 == _1330;
    assign _6183 = _6179 ? _6182 : _351;
    assign _287 = _6183;
    always @(posedge _333) begin
        if (_331)
            _351 <= _1405;
        else
            _351 <= _287;
    end
    assign _417 = f_beat == _3075;
    assign _418 = f_in_fetch & _417;
    assign _419 = _418 ? _306 : _351;
    assign _6186 = f_beat == _3081;
    assign _6187 = _6186 ? _306 : _348;
    assign _6184 = _340 == _1330;
    assign _6188 = _6184 ? _6187 : _348;
    assign _288 = _6188;
    always @(posedge _333) begin
        if (_331)
            _348 <= _1405;
        else
            _348 <= _288;
    end
    assign _413 = f_beat == _3081;
    assign _414 = f_in_fetch & _413;
    assign _415 = _414 ? _306 : _348;
    assign _409 = f_beat == _3087;
    assign _410 = f_in_fetch & _409;
    assign _411 = _410 ? _306 : _345;
    assign _424 = { _411,
                    _415,
                    _419,
                    _423 };
    assign _805 = _424[287:176];
    assign _806 = _805[41:26];
    assign _807 = { gnd,
                    _806 };
    assign _849 = _807 + _848;
    always @(posedge _333) begin
        if (_331)
            _852 <= _1190;
        else
            _852 <= _849;
    end
    assign _804 = { gnd,
                    _801 };
    assign _853 = _804 < _852;
    assign _854 = ~ _853;
    assign _858 = _854 | _857;
    assign _867 = _858 & _866;
    assign _6216 = _397 + _6252;
    assign _6212 = _397 == _1120;
    assign _6213 = ~ _6212;
    assign _6214 = _6210 & _6213;
    assign _6217 = _6214 ? _6216 : _397;
    assign _6196 = _6195[2:2];
    assign _6197 = _2228 & _6196;
    assign _6219 = _6197 ? _1230 : _6217;
    assign _6221 = _2221 ? _1230 : _6219;
    assign _289 = _6221;
    always @(posedge _333) begin
        if (_331)
            _397 <= _1230;
        else
            _397 <= _289;
    end
    assign _6233 = _394 + _6252;
    assign _6229 = _394 == _1120;
    assign _6230 = ~ _6229;
    assign _6208 = 9'b111111111;
    assign _6209 = _6201 == _6208;
    assign _6206 = 6'b111111;
    assign _6205 = _6201[5:0];
    assign _6207 = _6205 == _6206;
    assign _6200 = 9'b000000000;
    assign _6222 = 9'b000000001;
    assign _6223 = _6201 + _6222;
    assign _6225 = _2221 ? _6200 : _6223;
    assign _290 = _6225;
    always @(posedge _333) begin
        if (_331)
            _6201 <= _6200;
        else
            _6201 <= _290;
    end
    assign _6202 = _6201[2:0];
    assign _6204 = _6202 == _3105;
    assign _6198 = _751[63:62];
    always @* begin
        case (_6198)
        0:
            _6210 <= vdd;
        1:
            _6210 <= _6204;
        2:
            _6210 <= _6207;
        default:
            _6210 <= _6209;
        endcase
    end
    assign _6231 = _6210 & _6230;
    assign _6234 = _6231 ? _6233 : _394;
    assign _6226 = _6195[1:1];
    assign _6227 = _2228 & _6226;
    assign _6236 = _6227 ? _1230 : _6234;
    assign _6238 = _2221 ? _1230 : _6236;
    assign _291 = _6238;
    always @(posedge _333) begin
        if (_331)
            _394 <= _1230;
        else
            _394 <= _291;
    end
    assign _800 = _756[25:24];
    always @* begin
        case (_800)
        0:
            _801 <= _391;
        1:
            _801 <= _394;
        2:
            _801 <= _397;
        default:
            _801 <= _397;
        endcase
    end
    assign _803 = _801 == _1120;
    assign _871 = _803 ? _870 : _867;
    always @(posedge _333) begin
        if (_331)
            _379 <= _1339;
        else
            _379 <= _363;
    end
    assign f_chg_now = _363 ^ _379;
    assign _6240 = _340 == _1331;
    assign _6242 = _6240 ? _1339 : _376;
    assign _6239 = _340 == _1330;
    assign _6243 = _6239 ? f_changed_all : _6242;
    assign _6245 = _2221 ? _1339 : _6243;
    assign _292 = _6245;
    always @(posedge _333) begin
        if (_331)
            _376 <= _1339;
        else
            _376 <= _292;
    end
    assign f_changed_all = _376 | f_chg_now;
    assign _794 = f_changed_all & f_chgmask1;
    assign _796 = _794 == _1339;
    assign _797 = ~ _796;
    assign f_chgmask1 = _756[23:16];
    assign _793 = f_chgmask1 == _1339;
    assign _798 = _793 | _797;
    assign _787 = _756[7:0];
    assign _785 = _756[15:8];
    assign _294 = pins_in;
    always @(posedge _333) begin
        if (_331)
            _360 <= _1339;
        else
            _360 <= _294;
    end
    always @(posedge _333) begin
        if (_331)
            _363 <= _1339;
        else
            _363 <= _360;
    end
    assign _786 = _363 ^ _785;
    assign _788 = _786 & _787;
    assign _790 = _788 == _1339;
    assign _756 = _355[287:176];
    assign f_valid1 = _756[111:111];
    assign _791 = f_valid1 & _790;
    assign _799 = _791 & _798;
    assign _872 = _799 & _871;
    assign _877 = _872 & _876;
    assign _916 = _877 & _915;
    assign _917 = f_in_eval & _916;
    assign _921 = _917 & _920;
    assign f_fire1 = _921 & _783;
    assign _1065 = f_fire1 ? _1330 : _1063;
    assign f_winner = f_fire0 ? _2229 : _1065;
    always @* begin
        case (f_winner)
        0:
            _6193 <= _6189;
        1:
            _6193 <= _6190;
        2:
            _6193 <= _6191;
        default:
            _6193 <= _6192;
        endcase
    end
    assign _6195 = _2227 ? _6194 : _6193;
    assign _6246 = _6195[0:0];
    assign _2226 = f_beat == _3087;
    assign f_in_fetch = _340 == _1330;
    assign _2227 = f_in_fetch & _2226;
    assign _2228 = _2227 | _1247;
    assign _6247 = _2228 & _6246;
    assign _6256 = _6247 ? _1230 : _6254;
    assign _6258 = _2221 ? _1230 : _6256;
    assign _295 = _6258;
    always @(posedge _333) begin
        if (_331)
            _391 <= _1230;
        else
            _391 <= _295;
    end
    assign _2437 = _751[33:32];
    always @* begin
        case (_2437)
        0:
            _2438 <= _391;
        1:
            _2438 <= _394;
        2:
            _2438 <= _397;
        default:
            _2438 <= _397;
        endcase
    end
    assign _2436 = _751[49:34];
    assign _2439 = _2436 < _2438;
    assign _751 = _355[63:0];
    assign _2434 = _751[31:31];
    assign _2432 = ~ _1247;
    assign _2433 = f_in_eval & _2432;
    assign _2435 = _2433 & _2434;
    assign _2440 = _2435 & _2439;
    assign _2445 = _2440 & _2444;
    assign _2467 = _2445 | f_unexp_now;
    assign f_viol_now = _2467 | f_amb_now;
    assign _6264 = f_viol_now ? _6263 : f_beat;
    assign _6267 = _1247 ? _6266 : _6264;
    assign _6260 = _340 == _1331;
    assign _6268 = _6260 ? _6267 : f_beat;
    assign _6259 = _340 == _1330;
    assign _6271 = _6259 ? _6270 : _6268;
    assign _6273 = _2221 ? _1131 : _6271;
    assign _296 = _6273;
    always @(posedge _333) begin
        if (_331)
            f_beat <= _1131;
        else
            f_beat <= _296;
    end
    assign _6276 = f_beat == _3087;
    assign _6277 = _6276 ? _306 : _345;
    assign _6274 = _340 == _1330;
    assign _6278 = _6274 ? _6277 : _345;
    assign _297 = _6278;
    always @(posedge _333) begin
        if (_331)
            _345 <= _1405;
        else
            _345 <= _297;
    end
    assign _355 = { _345,
                    _348,
                    _351,
                    _354 };
    assign _356 = _355[175:64];
    assign f_valid0 = _356[111:111];
    assign _370 = f_valid0 & _369;
    assign _387 = _370 & _386;
    assign _636 = _387 & _635;
    assign _696 = _636 & _695;
    assign _740 = _696 & _739;
    assign f_in_eval = _340 == _1331;
    assign _741 = f_in_eval & _740;
    assign _750 = _741 & _749;
    assign f_fire0 = _750 & _783;
    assign _1151 = f_fire0 | f_fire1;
    assign _1152 = _1151 | f_fire2;
    assign _1247 = _1152 | f_fire3;
    assign _6542 = _1247 ? _6541 : _6539;
    assign _6527 = _340 == _1389;
    assign _6529 = _6527 ? _2229 : _340;
    assign _6525 = _340 == _1331;
    assign _6543 = _6525 ? _6542 : _6529;
    assign _6524 = _340 == _1330;
    assign _6546 = _6524 ? _6545 : _6543;
    assign _6281 = _1317[1:1];
    assign _6280 = _3258 == _2100;
    assign _6282 = _6280 ? _6281 : _1123;
    assign _6283 = _3256 ? _6282 : _1123;
    assign _298 = _6283;
    always @(posedge _333) begin
        if (_331)
            _2224 <= _1123;
        else
            _2224 <= _298;
    end
    assign _6548 = _2224 ? _2229 : _6546;
    assign _6286 = _1317[5:0];
    assign _6285 = _3258 == _2085;
    assign _6287 = _6285 ? _6286 : _2217;
    assign _6288 = _3256 ? _6287 : _2217;
    assign _299 = _6288;
    always @(posedge _333) begin
        if (_331)
            _2217 <= _2473;
        else
            _2217 <= _299;
    end
    assign _2218 = { gnd,
                     _2217 };
    assign _2219 = _2218 < _1429;
    assign _6291 = _1317[5:0];
    assign _6290 = _3258 == _2090;
    assign _6292 = _6290 ? _6291 : _2212;
    assign _6293 = _3256 ? _6292 : _2212;
    assign _300 = _6293;
    always @(posedge _333) begin
        if (_331)
            _2212 <= _2473;
        else
            _2212 <= _300;
    end
    assign gnd = 1'b0;
    assign _2213 = { gnd,
                     _2212 };
    assign _2214 = _2213 < _1429;
    assign _2220 = _2214 & _2219;
    assign _6300 = _6299 ? _1317 : _6296;
    assign _6301 = _3345 ? _6300 : _6296;
    assign _301 = _6301;
    always @(posedge _333) begin
        if (_331)
            _6296 <= _1339;
        else
            _6296 <= _301;
    end
    assign _6308 = _6307 ? _1317 : _6304;
    assign _6309 = _3345 ? _6308 : _6304;
    assign _302 = _6309;
    always @(posedge _333) begin
        if (_331)
            _6304 <= _1339;
        else
            _6304 <= _302;
    end
    assign _6316 = _6315 ? _1317 : _6312;
    assign _6317 = _3345 ? _6316 : _6312;
    assign _303 = _6317;
    always @(posedge _333) begin
        if (_331)
            _6312 <= _1339;
        else
            _6312 <= _303;
    end
    assign _6324 = _6323 ? _1317 : _6320;
    assign _6325 = _3345 ? _6324 : _6320;
    assign _304 = _6325;
    always @(posedge _333) begin
        if (_331)
            _6320 <= _1339;
        else
            _6320 <= _304;
    end
    assign _6513 = { _6320,
                     _6312,
                     _6304,
                     _6296 };
    assign _6511 = 32'b11111111111111111111111111111111;
    assign _6440 = 32'b11101101101110001000001100100000;
    assign _6438 = _6432[31:1];
    assign _6439 = { _1123,
                     _6438 };
    assign _6441 = _6439 ^ _6440;
    assign _6435 = _6432[31:1];
    assign _6436 = { _1123,
                     _6435 };
    assign _6428 = _6422[31:1];
    assign _6429 = { _1123,
                     _6428 };
    assign _6431 = _6429 ^ _6440;
    assign _6425 = _6422[31:1];
    assign _6426 = { _1123,
                     _6425 };
    assign _6418 = _6412[31:1];
    assign _6419 = { _1123,
                     _6418 };
    assign _6421 = _6419 ^ _6440;
    assign _6415 = _6412[31:1];
    assign _6416 = { _1123,
                     _6415 };
    assign _6408 = _6402[31:1];
    assign _6409 = { _1123,
                     _6408 };
    assign _6411 = _6409 ^ _6440;
    assign _6405 = _6402[31:1];
    assign _6406 = { _1123,
                     _6405 };
    assign _6398 = _6392[31:1];
    assign _6399 = { _1123,
                     _6398 };
    assign _6401 = _6399 ^ _6440;
    assign _6395 = _6392[31:1];
    assign _6396 = { _1123,
                     _6395 };
    assign _6388 = _6382[31:1];
    assign _6389 = { _1123,
                     _6388 };
    assign _6391 = _6389 ^ _6440;
    assign _6385 = _6382[31:1];
    assign _6386 = { _1123,
                     _6385 };
    assign _6378 = _6372[31:1];
    assign _6379 = { _1123,
                     _6378 };
    assign _6381 = _6379 ^ _6440;
    assign _6375 = _6372[31:1];
    assign _6376 = { _1123,
                     _6375 };
    assign _6368 = _6362[31:1];
    assign _6369 = { _1123,
                     _6368 };
    assign _6371 = _6369 ^ _6440;
    assign _6365 = _6362[31:1];
    assign _6366 = { _1123,
                     _6365 };
    assign _6359 = _306[127:120];
    assign _6358 = _306[119:112];
    assign _6357 = _306[111:104];
    assign _6356 = _306[103:96];
    assign _6355 = _306[95:88];
    assign _6354 = _306[87:80];
    assign _6353 = _306[79:72];
    assign _6352 = _306[71:64];
    assign _6351 = _306[63:56];
    assign _6350 = _306[55:48];
    assign _6349 = _306[47:40];
    assign _6348 = _306[39:32];
    assign _6347 = _306[31:24];
    assign _6346 = _306[23:16];
    assign _6345 = _306[15:8];
    assign _306 = ram_rec_rdata;
    assign _6344 = _306[7:0];
    assign _6341 = 13'b0000000000001;
    assign _6342 = f_sw_cnt - _6341;
    assign _6343 = _6342[3:0];
    always @* begin
        case (_6343)
        0:
            _6360 <= _6344;
        1:
            _6360 <= _6345;
        2:
            _6360 <= _6346;
        3:
            _6360 <= _6347;
        4:
            _6360 <= _6348;
        5:
            _6360 <= _6349;
        6:
            _6360 <= _6350;
        7:
            _6360 <= _6351;
        8:
            _6360 <= _6352;
        9:
            _6360 <= _6353;
        10:
            _6360 <= _6354;
        11:
            _6360 <= _6355;
        12:
            _6360 <= _6356;
        13:
            _6360 <= _6357;
        14:
            _6360 <= _6358;
        default:
            _6360 <= _6359;
        endcase
    end
    assign _6361 = { _3446,
                     _6360 };
    assign _6338 = f_sw_cnt == _1138;
    assign _6339 = ~ _6338;
    assign _6443 = _6339 ? _6442 : _6336;
    assign _6336 = _6331 ? _6511 : _6334;
    assign _6444 = f_sweeping ? _6443 : _6336;
    assign _307 = _6444;
    always @(posedge _333) begin
        if (_331)
            _6334 <= _6511;
        else
            _6334 <= _307;
    end
    assign _6362 = _6334 ^ _6361;
    assign _6363 = _6362[0:0];
    assign _6372 = _6363 ? _6371 : _6366;
    assign _6373 = _6372[0:0];
    assign _6382 = _6373 ? _6381 : _6376;
    assign _6383 = _6382[0:0];
    assign _6392 = _6383 ? _6391 : _6386;
    assign _6393 = _6392[0:0];
    assign _6402 = _6393 ? _6401 : _6396;
    assign _6403 = _6402[0:0];
    assign _6412 = _6403 ? _6411 : _6406;
    assign _6413 = _6412[0:0];
    assign _6422 = _6413 ? _6421 : _6416;
    assign _6423 = _6422[0:0];
    assign _6432 = _6423 ? _6431 : _6426;
    assign _6433 = _6432[0:0];
    assign _6442 = _6433 ? _6441 : _6436;
    assign _6512 = _6442 ^ _6511;
    assign f_sw_match = _6512 == _6513;
    assign _6515 = f_sw_last ? f_sw_match : _6510;
    assign _6517 = _6498 ? _1123 : _6515;
    assign _1678 = ~ f_sweeping;
    assign _1677 = _1676 & _1367;
    assign f_store_we = _1677 & _1678;
    assign _6505 = f_store_we | _6495;
    assign _6506 = _6505 | f_spec_we;
    assign _6508 = _6506 ? _1123 : f_image_valid;
    assign _6510 = _6331 ? _1123 : _6508;
    assign _1428 = 7'b1000000;
    assign _6457 = _1428 < _6447;
    assign _6451 = _1317[6:0];
    assign _6452 = _6450 ? _6451 : _6447;
    assign _6453 = _3345 ? _6452 : _6447;
    assign _308 = _6453;
    always @(posedge _333) begin
        if (_331)
            _6447 <= _1326;
        else
            _6447 <= _308;
    end
    assign _6455 = _6447 == _1326;
    assign _6458 = _6455 | _6457;
    assign _6460 = _6458 ? _1428 : _6447;
    assign _6461 = f_spec_we ? _6460 : _1429;
    assign _309 = _6461;
    always @(posedge _333) begin
        if (_331)
            _1429 <= _1428;
        else
            _1429 <= _309;
    end
    assign _1431 = { _1429,
                     _2473 };
    assign _6465 = f_sw_cnt + _6341;
    assign _6463 = _6331 ? _1138 : f_sw_cnt;
    assign _6466 = f_sweeping ? _6465 : _6463;
    assign _310 = _6466;
    always @(posedge _333) begin
        if (_331)
            f_sw_cnt <= _1138;
        else
            f_sw_cnt <= _310;
    end
    assign f_sw_last = f_sw_cnt == _1431;
    assign _6501 = f_sw_last ? _1123 : _6491;
    assign _6448 = _1387[3:0];
    assign _6450 = _6448 == _2030;
    assign _6469 = _6450 ? _3334 : _1123;
    assign _6470 = _3345 ? _6469 : _1123;
    assign _311 = _6470;
    always @(posedge _333) begin
        if (_331)
            _3466 <= _1123;
        else
            _3466 <= _311;
    end
    assign f_spec_we = _3466 & _1367;
    assign _6297 = _1387[3:0];
    assign _6299 = _6297 == _2060;
    assign _6473 = _6299 ? _3334 : _1123;
    assign _6305 = _1387[3:0];
    assign _6307 = _6305 == _2055;
    assign _6475 = _6307 ? _3334 : _6473;
    assign _6313 = _1387[3:0];
    assign _6315 = _6313 == _2050;
    assign _6477 = _6315 ? _3334 : _6475;
    assign _6321 = _1387[3:0];
    assign _6323 = _6321 == _2045;
    assign _6479 = _6323 ? _3334 : _6477;
    assign _3344 = _1387[4:4];
    assign _3341 = _1387[5:5];
    assign _3342 = ~ _3341;
    assign _3339 = _1301 == _1131;
    assign _3340 = _1300 & _3339;
    assign _3343 = _3340 & _3342;
    assign _3345 = _3343 & _3344;
    assign _6480 = _3345 ? _6479 : _1123;
    assign _312 = _6480;
    always @(posedge _333) begin
        if (_331)
            _6495 <= _1123;
        else
            _6495 <= _312;
    end
    assign _2176 = _1387[3:0];
    assign _2178 = _2176 == _2024;
    assign _6483 = _2178 ? _3334 : _1123;
    assign _1402 = _1301 == _3069;
    assign _1403 = _1300 & _1402;
    assign _6484 = _1403 ? _6483 : _1123;
    assign _313 = _6484;
    always @(posedge _333) begin
        if (_331)
            _1676 <= _1123;
        else
            _1676 <= _313;
    end
    assign _6492 = _2205 | _1676;
    assign _6496 = _6492 | _6495;
    assign _6497 = _6496 | f_spec_we;
    assign _6498 = f_sweeping & _6497;
    assign _6503 = _6498 ? _1123 : _6501;
    assign _6330 = ~ f_sweeping;
    assign _6487 = _1317[4:4];
    assign _6486 = _3258 == _2100;
    assign _6488 = _6486 ? _6487 : _1123;
    assign _6489 = _3256 ? _6488 : _1123;
    assign _314 = _6489;
    always @(posedge _333) begin
        if (_331)
            _6328 <= _1123;
        else
            _6328 <= _314;
    end
    assign _6329 = _6328 & _1367;
    assign _6331 = _6329 & _6330;
    assign _6491 = _6331 ? _3334 : f_sweeping;
    assign _6504 = f_sweeping ? _6503 : _6491;
    assign _315 = _6504;
    always @(posedge _333) begin
        if (_331)
            f_sweeping <= _1123;
        else
            f_sweeping <= _315;
    end
    assign _6518 = f_sweeping ? _6517 : _6510;
    assign _316 = _6518;
    always @(posedge _333) begin
        if (_331)
            f_image_valid <= _1123;
        else
            f_image_valid <= _316;
    end
    assign _6521 = _1317[0:0];
    assign _3258 = _1387[3:0];
    assign _6520 = _3258 == _2100;
    assign _6522 = _6520 ? _6521 : _1123;
    assign _3254 = _1387[4:4];
    assign _3255 = ~ _3254;
    assign _3251 = _1387[5:5];
    assign _3252 = ~ _3251;
    assign _3249 = _1301 == _1131;
    assign _1299 = ~ _1298;
    assign _1294 = _1288 & _1293;
    assign _1300 = _1294 & _1299;
    assign _3250 = _1300 & _3249;
    assign _3253 = _3250 & _3252;
    assign _3256 = _3253 & _3255;
    assign _6523 = _3256 ? _6522 : _1123;
    assign _317 = _6523;
    always @(posedge _333) begin
        if (_331)
            _2205 <= _1123;
        else
            _2205 <= _317;
    end
    assign _2209 = _2205 & f_image_valid;
    assign _2221 = _2209 & _2220;
    assign _6550 = _2221 ? _1330 : _6548;
    assign _318 = _6550;
    always @(posedge _333) begin
        if (_331)
            _340 <= _2229;
        else
            _340 <= _318;
    end
    assign _1367 = _340 == _2229;
    assign _2427 = ~ _1367;
    assign _319 = _2427;
    assign _6614 = { _319,
                     _115,
                     _113,
                     _105,
                     _6612,
                     _6613,
                     _102,
                     _101 };
    assign _6611 = _1387[3:0];
    always @* begin
        case (_6611)
        0:
            _6632 <= _6614;
        1:
            _6632 <= _6616;
        2:
            _6632 <= _6618;
        3:
            _6632 <= _6620;
        4:
            _6632 <= _2295;
        5:
            _6632 <= _662;
        6:
            _6632 <= _6621;
        7:
            _6632 <= _6623;
        8:
            _6632 <= _6624;
        9:
            _6632 <= _6625;
        10:
            _6632 <= _6626;
        11:
            _6632 <= _6627;
        12:
            _6632 <= _6628;
        13:
            _6632 <= _6629;
        14:
            _6632 <= _1339;
        default:
            _6632 <= _1339;
        endcase
    end
    assign _6610 = _1387[4:4];
    assign _6649 = _6610 ? _6648 : _6632;
    assign _6569 = _1387[15:3];
    assign _6571 = { _6569,
                     _1131 };
    assign _6568 = _1387 + _6252;
    assign _6563 = _1387[2:0];
    assign _6565 = _6563 == _3093;
    assign _6562 = _1301 == _3081;
    assign _6566 = _6562 & _6565;
    assign _6572 = _6566 ? _6571 : _6568;
    assign _6558 = _1387[15:8];
    assign _6559 = { _6558,
                     _1317 };
    assign _6555 = _1387[7:0];
    assign _6556 = { _1317,
                     _6555 };
    assign _6554 = _1291 == _1330;
    assign _6557 = _6554 ? _6556 : _1387;
    assign _6552 = _1291 == _1331;
    assign _6560 = _6552 ? _6559 : _6557;
    assign _6573 = _1293 ? _6572 : _6560;
    assign _6574 = _1288 ? _6573 : _1387;
    assign _320 = _6574;
    always @(posedge _333) begin
        if (_331)
            _1387 <= _1230;
        else
            _1387 <= _320;
    end
    assign _6609 = _1387[5:5];
    assign _6666 = _6609 ? _6665 : _6649;
    assign _1301 = _1297[2:0];
    always @* begin
        case (_1301)
        0:
            _6690 <= _6666;
        1:
            _6690 <= _1339;
        2:
            _6690 <= _6673;
        3:
            _6690 <= _6683;
        4:
            _6690 <= _1339;
        5:
            _6690 <= _6686;
        6:
            _6690 <= _1339;
        default:
            _6690 <= _6689;
        endcase
    end
    assign _322 = mosi;
    always @(posedge _333) begin
        if (_331)
            _1313 <= _1123;
        else
            _1313 <= _322;
    end
    always @(posedge _333) begin
        if (_331)
            _1316 <= _1123;
        else
            _1316 <= _1313;
    end
    assign _6575 = _1317[6:0];
    assign _6576 = _1282 ? _6575 : _1310;
    assign _323 = _6576;
    always @(posedge _333) begin
        if (_331)
            _1310 <= _1326;
        else
            _1310 <= _323;
    end
    assign _1317 = { _1310,
                     _1316 };
    assign _6582 = _1291 == _2229;
    assign _6583 = _6582 ? _1317 : _1297;
    assign _6584 = _1288 ? _6583 : _1297;
    assign _6586 = _6580 ? _1339 : _6584;
    assign _324 = _6586;
    always @(posedge _333) begin
        if (_331)
            _1297 <= _1339;
        else
            _1297 <= _324;
    end
    assign _1298 = _1297[7:7];
    assign _6591 = _1291 + _1330;
    assign _6588 = _1291 == _1389;
    assign _6589 = ~ _6588;
    assign _6592 = _6589 ? _6591 : _1291;
    assign _1287 = _1285 == _3105;
    assign _1288 = _1282 & _1287;
    assign _6593 = _1288 ? _6592 : _1291;
    assign _6595 = _6580 ? _2229 : _6593;
    assign _325 = _6595;
    always @(posedge _333) begin
        if (_331)
            _1291 <= _2229;
        else
            _1291 <= _325;
    end
    assign _1293 = _1291 == _1389;
    assign _6607 = _1293 & _1298;
    assign _6691 = _6607 ? _6690 : _1339;
    assign _6604 = _6603[6:0];
    assign _6606 = { _6604,
                     _1123 };
    assign _6597 = _1285 + _3069;
    assign _1281 = ~ _1280;
    assign _1277 = _1270 & _1276;
    assign _1282 = _1277 & _1281;
    assign _6598 = _1282 ? _6597 : _1285;
    assign _6600 = _6580 ? _1131 : _6598;
    assign _326 = _6600;
    always @(posedge _333) begin
        if (_331)
            _1285 <= _1131;
        else
            _1285 <= _326;
    end
    assign _3449 = _1285 == _1131;
    assign _6692 = _3449 ? _6691 : _6606;
    always @(posedge _333) begin
        if (_331)
            _1280 <= _1123;
        else
            _1280 <= _1276;
    end
    assign _328 = sck;
    always @(posedge _333) begin
        if (_331)
            _1273 <= _1123;
        else
            _1273 <= _328;
    end
    always @(posedge _333) begin
        if (_331)
            _1276 <= _1123;
        else
            _1276 <= _1273;
    end
    assign _3442 = ~ _1276;
    assign _3443 = _1270 & _3442;
    assign _3444 = _3443 & _1280;
    assign _6693 = _3444 ? _6692 : _6603;
    assign _6579 = ~ _1269;
    always @(posedge _333) begin
        if (_331)
            _6578 <= vdd;
        else
            _6578 <= _1269;
    end
    assign _6580 = _6578 & _6579;
    assign _6697 = _6580 ? _6696 : _6693;
    assign _329 = _6697;
    always @(posedge _333) begin
        if (_331)
            _6603 <= _1339;
        else
            _6603 <= _329;
    end
    assign _6698 = _6603[7:7];
    assign vdd = 1'b1;
    assign _331 = clear;
    assign _333 = clock;
    assign _335 = cs_n;
    always @(posedge _333) begin
        if (_331)
            _1267 <= vdd;
        else
            _1267 <= _335;
    end
    always @(posedge _333) begin
        if (_331)
            _1269 <= vdd;
        else
            _1269 <= _1267;
    end
    assign _1270 = ~ _1269;
    assign _6699 = _1270 & _6698;
    assign miso = _6699;
    assign irq = _2500;
    assign viol = _2471;
    assign entry = f_in_fetch;
    assign dbg = _2466;
    assign pins_out = _2414;
    assign pins_oe = _2388;
    assign ram_rec_addr = _2202;
    assign ram_rec_re = _2172;
    assign ram_rec_we = _2106;
    assign ram_rec_wdata = _2105;
    assign ram_cov_addr = _1400;
    assign ram_cov_re = _1381;
    assign ram_cov_we = _1378;
    assign ram_cov_wdata = _1362;

endmodule
