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
    ram_rec_be,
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
    output [15:0] ram_rec_be;
    output [7:0] ram_cov_addr;
    output ram_cov_re;
    output ram_cov_we;
    output [31:0] ram_cov_wdata;

    wire [11:0] _1356;
    wire _1353;
    wire _1354;
    wire [11:0] _1355;
    wire _1357;
    wire [11:0] _1358;
    wire [11:0] _1359;
    wire [11:0] _1345;
    wire [11:0] _1143;
    wire [11:0] _1140;
    wire [12:0] _1137;
    wire [9:0] _1134;
    wire [12:0] _1135;
    wire [12:0] _1136;
    wire [2:0] _1130;
    reg [2:0] _1110;
    wire [2:0] _1;
    reg [2:0] _1131;
    wire [12:0] _1132;
    wire [12:0] _1117;
    wire [12:0] _1116;
    wire [15:0] _1111;
    wire _1115;
    wire [12:0] _1118;
    wire [12:0] _2;
    reg [12:0] _1127;
    wire _1133;
    wire [12:0] _1138;
    wire [12:0] _1124;
    wire _1139;
    wire [11:0] _1142;
    wire _1122;
    wire [15:0] _1119;
    wire _1120;
    wire _3;
    reg _1123;
    wire [11:0] _1144;
    wire [11:0] _4;
    reg [11:0] _1346;
    wire [11:0] _1147;
    reg [1:0] _1113;
    reg [15:0] _1114;
    wire [15:0] _1145;
    wire _1146;
    wire [11:0] _1149;
    wire [11:0] _5;
    reg [11:0] _1343;
    wire _1347;
    wire _1348;
    wire [11:0] _1349;
    wire [11:0] _1340;
    wire _1350;
    wire [11:0] _1351;
    wire [7:0] _1338;
    wire _1339;
    wire [11:0] _1352;
    wire [7:0] _1336;
    wire [7:0] _1335;
    wire [1:0] _1330;
    wire [1:0] _1329;
    wire _1263;
    wire _1255;
    wire _1264;
    wire _6;
    reg _1328;
    wire [1:0] _1331;
    wire [6:0] _1325;
    wire [8:0] _1332;
    wire [7:0] _1323;
    wire [8:0] _1324;
    wire [8:0] _1333;
    wire _1334;
    wire [7:0] _1337;
    wire [31:0] _1360;
    wire [31:0] _1305;
    wire [23:0] _1317;
    wire [31:0] _1318;
    wire [31:0] _1319;
    wire [31:0] _7;
    reg [31:0] _1306;
    wire [31:0] _1361;
    wire _1377;
    wire _1375;
    wire _1370;
    wire _1368;
    wire _1367;
    wire _1369;
    wire _1371;
    wire f_host_cov_we;
    wire _1379;
    wire _1378;
    wire _1380;
    wire [7:0] _11;
    reg [7:0] _1398;
    wire [7:0] _1390;
    wire [7:0] _1391;
    wire [7:0] _1392;
    wire [7:0] _12;
    reg [7:0] _1383;
    wire [7:0] _1393;
    wire [7:0] _1394;
    wire [7:0] _1395;
    wire [7:0] _1399;
    wire _1621;
    wire _1620;
    wire _1619;
    wire _1618;
    wire _1617;
    wire _1616;
    wire _1615;
    wire _1613;
    wire _1614;
    wire _1611;
    wire _1612;
    wire _1609;
    wire _1610;
    wire _1607;
    wire _1608;
    wire _1604;
    wire _1605;
    wire _1606;
    wire _1601;
    wire _1602;
    wire _1603;
    wire _1597;
    wire _1598;
    wire _1599;
    wire _1600;
    wire _1593;
    wire _1594;
    wire _1595;
    wire _1596;
    wire _1589;
    wire _1588;
    wire _1590;
    wire _1587;
    wire _1591;
    wire [3:0] _1585;
    wire _1586;
    wire _1592;
    wire [15:0] _1622;
    wire _1568;
    wire _1569;
    wire [15:0] _1624;
    wire [127:0] _1629;
    wire [119:0] _1631;
    wire [127:0] _1632;
    wire [127:0] _1633;
    wire [127:0] _15;
    reg [127:0] _1630;
    wire [7:0] _1865;
    wire [7:0] _16;
    reg [7:0] f_pkt_wd0;
    wire [7:0] _2097;
    wire [7:0] _17;
    reg [7:0] f_pkt_wd1;
    wire [7:0] _2104;
    wire [7:0] _18;
    reg [7:0] _2103;
    wire [7:0] _2126;
    wire [7:0] _19;
    reg [7:0] _2125;
    wire [7:0] _2127;
    wire [7:0] _2128;
    wire [15:0] _2129;
    wire [31:0] _2130;
    wire [63:0] _2131;
    wire [127:0] _2132;
    wire [127:0] _2133;
    wire _1566;
    wire _1550;
    wire _1481;
    wire _1551;
    wire _1567;
    wire _2134;
    wire _2139;
    wire _2140;
    wire _2137;
    wire _2136;
    wire _2138;
    wire _2141;
    wire _2135;
    wire _2142;
    wire [1:0] _2163;
    wire [7:0] _2164;
    wire [7:0] _2161;
    wire [7:0] _2149;
    wire [7:0] _2150;
    wire [7:0] _2151;
    wire [7:0] _23;
    reg [7:0] _2145;
    wire [11:0] _1582;
    wire [11:0] _2152;
    wire [11:0] _2153;
    wire [11:0] _24;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _1583;
    wire [11:0] _1576;
    wire [11:0] _2154;
    wire [11:0] _2155;
    wire [11:0] _25;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _1577;
    wire [11:0] _1578;
    wire [11:0] _1584;
    wire [7:0] _2156;
    wire [7:0] _2157;
    wire [7:0] _2162;
    wire [7:0] _2165;
    wire [7:0] _2349;
    wire [7:0] _2350;
    wire [7:0] _2213;
    wire [7:0] _2211;
    wire [7:0] _2210;
    wire [7:0] _2209;
    wire [7:0] _2208;
    reg [7:0] _2212;
    wire [7:0] _2214;
    wire [7:0] _2215;
    wire [7:0] _2206;
    wire [7:0] _2207;
    wire [7:0] _2216;
    wire [7:0] _2250;
    wire [7:0] _2251;
    wire [7:0] _2253;
    wire [7:0] _2255;
    wire [7:0] _27;
    reg [7:0] f_poe;
    wire [7:0] _2351;
    wire [7:0] _2376;
    wire _2346;
    wire _2345;
    wire _2343;
    wire _2344;
    wire _2342;
    wire _2341;
    wire _2340;
    wire [2:0] _2339;
    reg _2347;
    wire _2337;
    wire _2336;
    wire _2334;
    wire _2335;
    wire _2333;
    wire _2332;
    wire _2331;
    wire [2:0] _2330;
    reg _2338;
    wire _2328;
    wire _2327;
    wire _2325;
    wire _2326;
    wire _2324;
    wire _2323;
    wire _2322;
    wire [2:0] _2321;
    reg _2329;
    wire _2319;
    wire _2318;
    wire _2316;
    wire _2317;
    wire _2315;
    wire _2314;
    wire _2313;
    wire [2:0] _2312;
    reg _2320;
    wire _2310;
    wire _2309;
    wire _2307;
    wire _2308;
    wire _2306;
    wire _2305;
    wire _2304;
    wire [2:0] _2303;
    reg _2311;
    wire _2301;
    wire _2300;
    wire _2298;
    wire _2299;
    wire _2297;
    wire _2296;
    wire _2295;
    wire [2:0] _2294;
    reg _2302;
    wire _2292;
    wire _2291;
    wire _2289;
    wire _2290;
    wire _2288;
    wire _2287;
    wire _2286;
    wire [2:0] _2285;
    reg _2293;
    wire _2283;
    wire _2282;
    wire _2278;
    wire _2279;
    wire _2277;
    wire _2276;
    wire [2:0] _2368;
    wire _2365;
    wire [1:0] _2366;
    wire [3:0] _2367;
    wire [6:0] _2369;
    wire [7:0] _2370;
    wire [7:0] _2371;
    wire _2247;
    wire _2246;
    wire _2245;
    wire _2243;
    wire _2244;
    wire _2241;
    wire _2242;
    wire _2238;
    wire _2239;
    wire _2240;
    wire _2235;
    wire _2236;
    wire _2237;
    wire _2232;
    wire _2231;
    wire _2233;
    wire _2230;
    wire _2234;
    wire [7:0] _2248;
    wire _2217;
    wire _2223;
    wire [7:0] _2249;
    wire [7:0] _2363;
    wire [7:0] _2359;
    wire [7:0] _2357;
    wire [7:0] _2356;
    wire [7:0] _2355;
    wire [7:0] _2354;
    reg [7:0] _2358;
    wire [7:0] _2360;
    wire [7:0] _2361;
    wire [7:0] _2204;
    wire [7:0] _2202;
    wire [7:0] _2201;
    wire [7:0] _2200;
    wire [7:0] _2199;
    reg [7:0] _2203;
    wire [7:0] _2205;
    wire [7:0] _2352;
    wire [7:0] _2353;
    wire [7:0] _2362;
    wire [7:0] _2364;
    wire [7:0] _2372;
    wire [1:0] _2192;
    wire _2193;
    wire _2194;
    wire _2195;
    wire [7:0] _2373;
    wire [7:0] _2375;
    wire [7:0] _29;
    reg [7:0] f_pout;
    wire _2273;
    wire [23:0] _2268;
    wire [2:0] _2269;
    reg _2284;
    wire [7:0] _2348;
    wire [7:0] _2377;
    reg [1:0] _2421;
    wire [3:0] _2428;
    reg _2387;
    wire [3:0] _2394;
    reg [1:0] _2383;
    wire [1:0] _2380;
    wire [3:0] _2384;
    wire [3:0] _2379;
    wire [1:0] _2378;
    reg [3:0] _2429;
    reg _2434;
    wire _6631;
    wire _6630;
    wire [7:0] _6632;
    wire [7:0] _2490;
    wire [7:0] _2489;
    wire [7:0] _2488;
    wire [7:0] _2487;
    wire [7:0] _2486;
    wire [7:0] _2485;
    wire [7:0] _2484;
    wire [7:0] _2483;
    wire [7:0] _2482;
    wire [7:0] _2481;
    wire [7:0] _2480;
    wire [7:0] _2479;
    wire [7:0] _2478;
    wire [7:0] _2477;
    wire [7:0] _2476;
    wire [7:0] _2475;
    wire [3:0] _2473;
    wire [11:0] _2464;
    wire [11:0] _35;
    reg [11:0] _1572;
    wire [3:0] _2465;
    wire [3:0] _36;
    reg [3:0] _2474;
    reg [7:0] _2491;
    wire [7:0] _2492;
    wire [7:0] _37;
    reg [7:0] _2471;
    wire [7:0] _38;
    wire [7:0] _6625;
    wire [4:0] _2702;
    wire _2703;
    wire _2704;
    reg [7:0] _2705;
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
    wire [4:0] _2516;
    wire [4:0] _2499;
    wire [4:0] _2500;
    wire [4:0] _39;
    reg [4:0] _2497;
    wire _2517;
    wire _2518;
    reg [7:0] _2519;
    wire [4:0] _2512;
    wire [4:0] _2513;
    wire [4:0] _40;
    reg [4:0] _2510;
    reg [7:0] _2706;
    wire [7:0] _41;
    wire [7:0] _6622;
    wire [7:0] _6616;
    wire [7:0] _6615;
    wire [7:0] _6614;
    wire [7:0] _6613;
    wire [7:0] _6612;
    wire [2:0] _3068;
    wire _3069;
    wire _3070;
    wire [47:0] _3067;
    reg [47:0] _3071;
    wire [2:0] _3062;
    wire _3063;
    wire _3064;
    reg [47:0] _3065;
    wire [2:0] _3056;
    wire _3057;
    wire _3058;
    reg [47:0] _3059;
    wire [2:0] _3050;
    wire _3051;
    wire _3052;
    reg [47:0] _3053;
    wire [2:0] _3044;
    wire _3045;
    wire _3046;
    reg [47:0] _3047;
    wire [2:0] _3038;
    wire _3039;
    wire _3040;
    reg [47:0] _3041;
    wire [2:0] _3032;
    wire _3033;
    wire _3034;
    reg [47:0] _3035;
    wire [2:0] _2715;
    wire [2:0] _2716;
    wire [2:0] _42;
    reg [2:0] _2713;
    wire _3027;
    wire _3028;
    wire [1:0] _2416;
    wire [1:0] _2418;
    wire [2:0] _3007;
    wire [28:0] _2724;
    wire [28:0] _2723;
    wire [28:0] _2726;
    wire [28:0] _2727;
    wire [2:0] _2720;
    wire _2722;
    wire [28:0] _2728;
    wire [28:0] _43;
    reg [28:0] ts_hi_m1;
    wire [28:0] _3005;
    wire [2:0] _2746;
    wire _2742;
    wire _2743;
    wire _2740;
    wire _2744;
    wire [2:0] _2747;
    wire _2737;
    wire _2738;
    wire _2735;
    wire _2734;
    wire _2736;
    wire _2739;
    wire [2:0] _2749;
    wire _2730;
    wire [2:0] _2750;
    wire [2:0] _44;
    reg [2:0] _2733;
    wire _2996;
    wire [2:0] _2998;
    wire [2:0] _2767;
    wire _2763;
    wire _2764;
    wire _2761;
    wire _2765;
    wire [2:0] _2768;
    wire _2758;
    wire _2759;
    wire _2756;
    wire _2755;
    wire _2757;
    wire _2760;
    wire [2:0] _2770;
    wire _2751;
    wire [2:0] _2771;
    wire [2:0] _45;
    reg [2:0] _2754;
    wire _2993;
    wire [2:0] _2995;
    wire [2:0] _2999;
    wire [2:0] _2788;
    wire _2784;
    wire _2785;
    wire _2782;
    wire _2786;
    wire [2:0] _2789;
    wire _2779;
    wire _2780;
    wire _2777;
    wire _2776;
    wire _2778;
    wire _2781;
    wire [2:0] _2791;
    wire _2772;
    wire [2:0] _2792;
    wire [2:0] _46;
    reg [2:0] _2775;
    wire _2989;
    wire [2:0] _2991;
    wire [2:0] _2809;
    wire _2805;
    wire _2806;
    wire _2803;
    wire _2807;
    wire [2:0] _2810;
    wire _2800;
    wire _2801;
    wire _2798;
    wire _2797;
    wire _2799;
    wire _2802;
    wire [2:0] _2812;
    wire _2793;
    wire [2:0] _2813;
    wire [2:0] _47;
    reg [2:0] _2796;
    wire _2986;
    wire [2:0] _2988;
    wire [2:0] _2992;
    wire [2:0] _3000;
    wire [2:0] _2830;
    wire _2826;
    wire _2827;
    wire _2824;
    wire _2828;
    wire [2:0] _2831;
    wire _2821;
    wire _2822;
    wire _2819;
    wire _2818;
    wire _2820;
    wire _2823;
    wire [2:0] _2833;
    wire _2814;
    wire [2:0] _2834;
    wire [2:0] _48;
    reg [2:0] _2817;
    wire _2981;
    wire [2:0] _2983;
    wire [2:0] _2851;
    wire _2847;
    wire _2848;
    wire _2845;
    wire _2849;
    wire [2:0] _2852;
    wire _2842;
    wire _2843;
    wire _2840;
    wire _2839;
    wire _2841;
    wire _2844;
    wire [2:0] _2854;
    wire _2835;
    wire [2:0] _2855;
    wire [2:0] _49;
    reg [2:0] _2838;
    wire _2978;
    wire [2:0] _2980;
    wire [2:0] _2984;
    wire [2:0] _2872;
    wire _2868;
    wire _2869;
    wire _2866;
    wire _2870;
    wire [2:0] _2873;
    wire _2863;
    wire _2864;
    wire _2861;
    wire _2860;
    wire _2862;
    wire _2865;
    wire [2:0] _2875;
    wire _2856;
    wire [2:0] _2876;
    wire [2:0] _50;
    reg [2:0] _2859;
    wire _2974;
    wire [2:0] _2976;
    wire [2:0] _2893;
    wire _2889;
    wire _2890;
    wire _2887;
    wire _2891;
    wire [2:0] _2894;
    wire _2884;
    wire _2885;
    wire _2882;
    wire _2881;
    wire _2883;
    wire _2886;
    wire [2:0] _2896;
    wire _2877;
    wire [2:0] _2897;
    wire [2:0] _51;
    reg [2:0] _2880;
    wire _2971;
    wire [2:0] _2973;
    wire [2:0] _2977;
    wire [2:0] _2985;
    wire [2:0] _3001;
    wire _2966;
    wire _2965;
    wire _2967;
    wire _2963;
    wire _2962;
    wire _2964;
    wire _2968;
    wire _2959;
    wire _2958;
    wire _2960;
    wire _2956;
    wire _2955;
    wire _2957;
    wire _2961;
    wire _2969;
    wire [2:0] _3002;
    wire _2944;
    wire _2943;
    wire _2945;
    wire [2:0] _2947;
    wire _2939;
    wire _2938;
    wire _2940;
    wire [2:0] _2942;
    wire _2948;
    wire [2:0] _2949;
    wire _2932;
    wire _2931;
    wire _2933;
    wire [2:0] _2935;
    wire _2927;
    wire _2926;
    wire _2928;
    wire [2:0] _2930;
    wire _2936;
    wire [2:0] _2937;
    wire _2950;
    wire [2:0] _2951;
    wire _2918;
    wire _2917;
    wire _2919;
    wire [2:0] _2921;
    wire _2913;
    wire _2912;
    wire _2914;
    wire [2:0] _2916;
    wire _2922;
    wire [2:0] _2923;
    wire _2906;
    wire _2905;
    wire _2907;
    wire [2:0] _2909;
    wire _2901;
    wire _2900;
    wire _2902;
    wire [2:0] _2904;
    wire _2910;
    wire [2:0] _2911;
    wire _2924;
    wire [2:0] _2925;
    wire _2952;
    wire [2:0] _2953;
    wire [2:0] _2954;
    wire [2:0] _3003;
    wire [2:0] _2898;
    wire _3004;
    wire [28:0] _3006;
    wire [31:0] _3008;
    wire [47:0] _3009;
    reg [47:0] _3012;
    wire [47:0] _52;
    reg [47:0] _3029;
    wire [2:0] _3022;
    wire [2:0] _3023;
    wire [2:0] _53;
    reg [2:0] _3020;
    reg [47:0] _3072;
    wire [47:0] _54;
    wire [7:0] _6611;
    wire [2:0] _6610;
    reg [7:0] _6617;
    wire [7:0] _6619;
    wire [7:0] _6608;
    wire [7:0] _6607;
    wire [7:0] _6606;
    wire [31:0] _56;
    wire _3073;
    wire _3074;
    wire [31:0] _3076;
    wire [31:0] _57;
    wire [7:0] _6605;
    wire [1:0] _6604;
    reg [7:0] _6609;
    wire [3:0] _6598;
    wire [7:0] _6599;
    wire [7:0] _6596;
    wire [3:0] _6594;
    wire [7:0] _6595;
    wire [23:0] _3077;
    wire [23:0] _58;
    wire [7:0] _6592;
    wire [7:0] _6591;
    wire [7:0] _6590;
    wire [7:0] _6589;
    wire [7:0] _6588;
    wire [7:0] _3112;
    wire [7:0] _3113;
    wire _3109;
    wire _3110;
    wire _3101;
    wire _3098;
    wire _3099;
    wire _3095;
    wire _3092;
    wire _3093;
    wire _3094;
    wire _3096;
    wire _3100;
    wire _3102;
    wire _3088;
    wire _3103;
    wire _3104;
    wire _3111;
    wire [7:0] _3114;
    wire [7:0] _3116;
    wire [7:0] _59;
    reg [7:0] _3107;
    wire [7:0] _3155;
    wire _3151;
    wire _3152;
    wire _3143;
    wire _3140;
    wire _3141;
    wire _3137;
    wire _3134;
    wire _3135;
    wire _3136;
    wire _3138;
    wire _3142;
    wire _3144;
    wire _3087;
    wire _3129;
    wire _3130;
    wire _3145;
    wire _3146;
    wire _3153;
    wire [7:0] _3156;
    wire [7:0] _3158;
    wire [7:0] _60;
    reg [7:0] _3149;
    wire [7:0] _3194;
    wire _3190;
    wire _3191;
    wire _3184;
    wire _3185;
    wire _3192;
    wire [7:0] _3195;
    wire [7:0] _3197;
    wire [7:0] _61;
    reg [7:0] _3188;
    wire [7:0] _3207;
    wire _3203;
    wire _3204;
    wire _3205;
    wire [7:0] _3208;
    wire [7:0] _3210;
    wire [7:0] _62;
    reg [7:0] _3201;
    wire [7:0] _3239;
    wire _3235;
    wire _3236;
    wire _3237;
    wire [7:0] _3240;
    wire _3224;
    wire _3223;
    wire _3225;
    wire _3226;
    wire _63;
    reg _3080;
    wire [7:0] _3242;
    wire [7:0] _64;
    reg [7:0] _3233;
    wire [39:0] _3243;
    wire [39:0] _65;
    wire [7:0] _6587;
    wire [3:0] _6586;
    reg [7:0] _6601;
    wire [6:0] _66;
    wire [7:0] _6582;
    wire [7:0] _6581;
    wire [4:0] _6578;
    wire _6576;
    wire [7:0] _6579;
    wire [7:0] _6575;
    wire [7:0] _6574;
    wire [7:0] _6573;
    wire _3297;
    wire _3259;
    wire _3293;
    wire _3298;
    wire _3300;
    wire _67;
    reg _3296;
    wire _68;
    wire _69;
    wire _70;
    wire [7:0] _6571;
    wire [3:0] _3310;
    wire [3:0] _3309;
    wire _3311;
    wire [7:0] _3312;
    wire [7:0] _3313;
    wire [7:0] _71;
    reg [7:0] _2261;
    wire [3:0] _3315;
    wire [3:0] _3314;
    wire _3316;
    wire [7:0] _3317;
    wire [7:0] _3318;
    wire [7:0] _72;
    reg [7:0] _2264;
    wire [3:0] _3319;
    wire _3321;
    wire [7:0] _3322;
    wire [7:0] _3323;
    wire [7:0] _73;
    reg [7:0] _2267;
    wire [3:0] _6569;
    reg [7:0] _6584;
    wire [7:0] _6565;
    wire [2:0] _3357;
    wire [2:0] _3345;
    wire [2:0] _3346;
    wire [2:0] _3358;
    wire [2:0] _3360;
    wire [2:0] _3362;
    wire [2:0] _74;
    reg [2:0] _3342;
    wire [7:0] _3403;
    wire [2:0] _3396;
    wire [2:0] _3384;
    wire [2:0] _3385;
    wire [2:0] _3397;
    wire [2:0] _3399;
    wire [2:0] _3401;
    wire [2:0] _75;
    reg [2:0] _3381;
    wire [7:0] _3402;
    wire [15:0] _3404;
    wire [15:0] _76;
    wire [7:0] _6564;
    wire [7:0] _6563;
    wire [7:0] _6562;
    wire [23:0] _3409;
    wire [23:0] _3421;
    wire [3:0] _3418;
    wire [3:0] _3417;
    wire _3419;
    wire _3415;
    wire _3413;
    wire _3416;
    wire _3420;
    wire [23:0] _3422;
    wire [23:0] _3423;
    wire [23:0] _3424;
    wire [23:0] _77;
    reg [23:0] _3410;
    wire [7:0] _6561;
    wire [31:0] _3425;
    wire [31:0] _3426;
    wire [31:0] _78;
    reg [31:0] ts_reg;
    wire [31:0] _79;
    wire [7:0] _6560;
    wire [5:0] _80;
    wire [7:0] _6559;
    wire [2:0] _3499;
    wire [2:0] _3501;
    wire [2:0] _81;
    reg [2:0] _3498;
    wire [2:0] _82;
    wire _3494;
    wire [2:0] _3484;
    wire [2:0] _3481;
    wire [2:0] _3485;
    wire [2:0] _3477;
    wire [2:0] _3478;
    wire [2:0] _3486;
    wire [11:0] _3527;
    wire [11:0] _3528;
    wire [11:0] _3529;
    wire [11:0] _3530;
    wire [11:0] _3516;
    wire [11:0] _3517;
    wire [11:0] _3531;
    wire [11:0] _83;
    reg [11:0] _3511;
    wire [11:0] _3535;
    wire [11:0] _3536;
    wire [7:0] _3512;
    wire [15:0] _3513;
    wire [11:0] _3514;
    wire [11:0] _3532;
    wire [11:0] _3533;
    wire [11:0] _3534;
    wire [11:0] _3537;
    wire [11:0] _84;
    reg [11:0] _2113;
    wire [12:0] _2114;
    wire _2115;
    wire _2116;
    wire _3543;
    wire _3544;
    wire _3539;
    wire _3541;
    wire _3545;
    wire _85;
    reg _2110;
    wire _3546;
    wire _86;
    reg _1565;
    wire _3547;
    wire _3548;
    wire _87;
    reg _2468;
    wire _1556;
    wire _1557;
    wire _1553;
    wire _1554;
    wire _1552;
    wire _1555;
    wire _1558;
    wire f_pkt_gh;
    wire _3550;
    wire _2121;
    wire _2119;
    wire _2120;
    wire _2122;
    wire _3552;
    wire _88;
    reg _1561;
    wire _3553;
    wire _89;
    wire _2117;
    wire _2118;
    wire _3469;
    wire _3557;
    wire _3558;
    wire _3555;
    wire _3559;
    wire _90;
    reg _3524;
    wire _3525;
    wire _3520;
    wire _3518;
    wire _3521;
    wire _3526;
    wire _3566;
    wire _3567;
    wire _2099;
    wire _2100;
    wire _3562;
    wire _3507;
    wire _3503;
    wire _3504;
    wire _3505;
    wire _3508;
    wire _3564;
    wire _3568;
    wire _91;
    reg _2107;
    wire _3462;
    wire _3463;
    wire _3464;
    wire _3465;
    wire _3470;
    wire _3471;
    wire _3457;
    wire _3458;
    wire _3459;
    wire _3454;
    wire _3455;
    wire _3576;
    wire _3578;
    wire [1:0] _3580;
    wire _3573;
    wire _3575;
    wire [1:0] _3582;
    wire [1:0] _3583;
    wire [1:0] _92;
    reg [1:0] _3451;
    wire _3452;
    wire _3453;
    wire _3456;
    wire _3460;
    wire _93;
    reg _1322;
    wire _3445;
    wire _3444;
    wire _3446;
    wire _3442;
    wire _3439;
    wire _3434;
    wire _3435;
    wire _3436;
    wire _3437;
    wire _3440;
    wire [1:0] _1388;
    wire [1:0] _1387;
    wire _1389;
    wire _3586;
    wire _1302;
    wire _1303;
    wire _3587;
    wire _94;
    reg _1364;
    wire _3441;
    wire _3443;
    wire _3447;
    wire _3431;
    wire _3430;
    wire _3432;
    wire _3448;
    wire _3461;
    wire _3472;
    wire [2:0] _3487;
    wire _3489;
    wire _3490;
    wire _3495;
    wire _3594;
    wire _3590;
    wire _3589;
    wire _3591;
    wire _3592;
    wire _95;
    reg _3246;
    wire _3596;
    wire _96;
    reg _3493;
    wire _97;
    wire _98;
    wire [7:0] _99;
    reg [7:0] _1262;
    wire [7:0] _1259;
    wire _3228;
    wire _3229;
    wire _3597;
    wire _3598;
    wire _100;
    reg _1254;
    wire _1250;
    wire _1251;
    wire _3227;
    wire _3230;
    wire _3600;
    wire _3602;
    wire _101;
    reg _2427;
    wire _102;
    wire _3198;
    wire _3607;
    wire _3609;
    wire _103;
    reg _3605;
    wire _104;
    wire _3610;
    wire f_pkt_drop1;
    wire _105;
    wire _3612;
    wire f_pkt_drop0;
    wire _106;
    wire _3619;
    wire _3617;
    wire _3182;
    wire _3175;
    wire _3183;
    wire _3127;
    wire _3123;
    wire _3128;
    wire _3614;
    wire _107;
    wire _3615;
    wire _3616;
    wire _3618;
    wire _3620;
    wire _3622;
    wire _3624;
    wire _108;
    reg _2424;
    wire _109;
    wire [7:0] _6557;
    wire [3:0] _3625;
    wire _3626;
    wire [7:0] _3627;
    wire [7:0] _3628;
    wire [7:0] _110;
    reg [7:0] _2258;
    wire [7:0] _6556;
    wire [7:0] _6554;
    wire [7:0] _6552;
    wire _111;
    wire _112;
    wire _113;
    wire _6549;
    wire _114;
    wire _6548;
    wire _2388;
    wire _2389;
    wire _115;
    wire _3637;
    wire _3638;
    wire _3640;
    wire _3631;
    wire _3630;
    wire _3632;
    wire _3633;
    wire _116;
    reg _3636;
    wire _3642;
    wire _3644;
    wire _117;
    reg _2462;
    wire [3:0] _3664;
    wire [3:0] _3662;
    wire [3:0] _3665;
    wire _3016;
    wire [2:0] _3650;
    wire _3652;
    wire _3648;
    wire _3649;
    wire _3653;
    wire _3656;
    wire _118;
    reg _3015;
    wire _3017;
    wire _2708;
    wire _2709;
    reg _3659;
    wire _119;
    wire _2710;
    wire _3660;
    wire [3:0] _3666;
    reg [3:0] _3669;
    wire [3:0] _120;
    wire _2456;
    wire _2457;
    wire [4:0] _3673;
    wire [3:0] _3671;
    wire [3:0] _3670;
    wire _3672;
    wire [4:0] _3674;
    wire [4:0] _3675;
    wire [4:0] _121;
    reg [4:0] _2449;
    wire [5:0] _2450;
    wire _2451;
    wire _2452;
    wire _2446;
    wire _2453;
    wire [5:0] _2436;
    wire [4:0] _3680;
    wire _3679;
    wire [5:0] _3681;
    wire [3:0] _3677;
    wire [3:0] _3676;
    wire _3678;
    wire [5:0] _3682;
    wire [5:0] _3683;
    wire [5:0] _122;
    reg [5:0] _2437;
    wire [4:0] _2438;
    wire _2440;
    wire [4:0] _2442;
    wire [5:0] _2443;
    wire _2444;
    wire _2445;
    wire _2454;
    wire _2458;
    wire _2459;
    wire _2463;
    wire _123;
    wire _3689;
    wire _3691;
    wire _3687;
    wire _3693;
    wire _3694;
    wire _3695;
    wire _3685;
    wire _3696;
    wire _3698;
    wire _124;
    reg _2393;
    wire _125;
    wire [1:0] _6481;
    wire [1:0] _6477;
    wire _6468;
    wire [1:0] _6470;
    wire _6467;
    wire [1:0] _6472;
    wire _6466;
    wire [1:0] _6474;
    wire [1:0] _6475;
    wire [7:0] _1241;
    wire _1243;
    wire _1234;
    wire [15:0] _1229;
    wire _1230;
    wire _1231;
    wire _1228;
    wire _1232;
    wire _1235;
    wire [3:0] _1225;
    wire _1227;
    wire _1236;
    wire _1223;
    wire _1219;
    wire _1220;
    wire _1217;
    wire _1221;
    wire _1224;
    wire _1215;
    reg [2:0] _1109;
    wire [15:0] _1210;
    wire _1211;
    wire _1208;
    wire _1212;
    wire _1206;
    wire _1213;
    wire _1216;
    wire [1:0] _1205;
    reg _1237;
    wire _1204;
    wire _1238;
    wire _1201;
    wire [3:0] _1199;
    reg _1200;
    wire _1202;
    wire [15:0] _1194;
    wire _1196;
    wire [16:0] _1189;
    wire [15:0] _1185;
    wire [16:0] _1186;
    wire [16:0] _1187;
    reg [16:0] _1190;
    wire _1191;
    wire _1192;
    wire [15:0] _1181;
    wire _1183;
    wire _1098;
    wire [2:0] _1100;
    wire _1095;
    wire [2:0] _1097;
    wire _1101;
    wire [2:0] _1102;
    wire _1090;
    wire [2:0] _1092;
    wire _1087;
    wire [2:0] _1089;
    wire _1093;
    wire [2:0] _1094;
    wire _1103;
    wire [2:0] _1104;
    wire _1080;
    wire [2:0] _1082;
    wire _1077;
    wire [2:0] _1079;
    wire _1083;
    wire [2:0] _1084;
    wire _1072;
    wire [2:0] _1074;
    wire [7:0] _1068;
    wire _1069;
    wire [2:0] _1071;
    wire _1075;
    wire [2:0] _1076;
    wire _1085;
    wire [2:0] _1086;
    wire _1105;
    wire [2:0] _1106;
    wire [13:0] _1173;
    wire [16:0] _1174;
    wire [111:0] _1067;
    wire [15:0] _1171;
    wire [16:0] _1172;
    wire [16:0] _1175;
    reg [16:0] _1178;
    wire [16:0] _1170;
    wire _1179;
    wire _1180;
    wire _1184;
    wire _1193;
    wire [1:0] _1112;
    reg [15:0] _1167;
    wire _1169;
    wire _1197;
    wire [7:0] _1161;
    wire _1163;
    wire _1164;
    wire _1160;
    wire _1165;
    wire [7:0] _1154;
    wire [7:0] _1152;
    wire [7:0] _1153;
    wire [7:0] _1155;
    wire _1157;
    wire _1158;
    wire _1166;
    wire _1198;
    wire _1203;
    wire _1239;
    wire _1240;
    wire _1244;
    wire f_fire3;
    wire [7:0] _746;
    wire _748;
    wire _734;
    wire _730;
    wire _731;
    wire _728;
    wire _732;
    wire _735;
    wire [3:0] _725;
    wire _727;
    wire _736;
    wire _723;
    wire _719;
    wire _720;
    wire _717;
    wire _721;
    wire _724;
    wire _715;
    reg [2:0] _709;
    wire [15:0] _710;
    wire _711;
    wire _705;
    wire _712;
    wire _703;
    wire _713;
    wire _716;
    wire [1:0] _702;
    reg _737;
    wire _701;
    wire _738;
    wire _693;
    wire [3:0] _636;
    reg _692;
    wire _694;
    wire [15:0] _631;
    wire _633;
    wire [15:0] _622;
    wire [16:0] _623;
    wire [16:0] _624;
    reg [16:0] _627;
    wire _628;
    wire _629;
    wire [15:0] _618;
    wire _620;
    wire _584;
    wire [2:0] _604;
    wire _563;
    wire [2:0] _583;
    wire _605;
    wire [2:0] _606;
    wire _540;
    wire [2:0] _560;
    wire _519;
    wire [2:0] _539;
    wire _561;
    wire [2:0] _562;
    wire _607;
    wire [2:0] _608;
    wire _494;
    wire [2:0] _514;
    wire _473;
    wire [2:0] _493;
    wire _515;
    wire [2:0] _516;
    wire _450;
    wire [2:0] _470;
    wire [7:0] _428;
    wire _429;
    wire [2:0] _449;
    wire _471;
    wire [2:0] _472;
    wire _517;
    wire [2:0] _518;
    wire _609;
    wire [2:0] _610;
    wire [16:0] _611;
    wire [111:0] _424;
    wire [15:0] _425;
    wire [16:0] _426;
    wire [16:0] _612;
    reg [16:0] _615;
    wire [16:0] _401;
    wire _616;
    wire _617;
    wire _621;
    wire _630;
    wire [1:0] _387;
    reg [15:0] _397;
    wire _399;
    wire _634;
    wire [7:0] _381;
    wire _383;
    wire _384;
    wire _372;
    wire _385;
    wire [7:0] _365;
    wire [7:0] _363;
    wire [7:0] _364;
    wire [7:0] _366;
    wire _368;
    wire [2:0] _6205;
    wire [5:0] _3715;
    wire [5:0] _3702;
    wire [5:0] _126;
    reg [5:0] _3701;
    wire _3705;
    wire [5:0] _3706;
    wire [5:0] _3707;
    wire [5:0] _3716;
    wire _3703;
    wire [5:0] _3717;
    wire [5:0] _3718;
    wire [5:0] _127;
    reg [5:0] _1258;
    wire [5:0] _3711;
    wire [5:0] _3710;
    wire [5:0] _3709;
    wire [5:0] _3708;
    reg [5:0] _3712;
    wire _3713;
    wire _3714;
    wire [2:0] _6201;
    wire _6196;
    wire [2:0] _6198;
    wire [7:0] _2411;
    wire _2413;
    wire _2414;
    wire _2409;
    wire _2410;
    wire f_unexp_now;
    wire _3722;
    wire _3723;
    wire _3725;
    wire _3726;
    wire _3721;
    wire _3719;
    wire _3727;
    wire _128;
    reg _2406;
    wire _2407;
    wire [15:0] _6187;
    wire [15:0] _6188;
    wire _6184;
    wire _6185;
    wire _6186;
    wire [15:0] _6189;
    wire [2:0] _6129;
    wire [2:0] _6127;
    wire [2:0] _6126;
    wire [2:0] _6125;
    wire [2:0] _6124;
    wire [7:0] _1055;
    wire _1057;
    wire _1048;
    wire _1044;
    wire _1045;
    wire _1042;
    wire _1046;
    wire _1049;
    wire [3:0] _1039;
    wire _1041;
    wire _1050;
    wire _1037;
    wire _1033;
    wire _1034;
    wire _1031;
    wire _1035;
    wire _1038;
    wire _1029;
    reg [2:0] _1023;
    wire [15:0] _1024;
    wire _1025;
    wire _1019;
    wire _1026;
    wire _1017;
    wire _1027;
    wire _1030;
    wire [1:0] _1016;
    reg _1051;
    wire _1015;
    wire _1052;
    wire _1012;
    wire [3:0] _1010;
    reg _1011;
    wire _1013;
    wire [15:0] _1005;
    wire _1007;
    wire [15:0] _996;
    wire [16:0] _997;
    wire [16:0] _998;
    reg [16:0] _1001;
    wire _1002;
    wire _1003;
    wire [15:0] _992;
    wire _994;
    wire _976;
    wire [2:0] _978;
    wire _973;
    wire [2:0] _975;
    wire _979;
    wire [2:0] _980;
    wire _968;
    wire [2:0] _970;
    wire _965;
    wire [2:0] _967;
    wire _971;
    wire [2:0] _972;
    wire _981;
    wire [2:0] _982;
    wire _958;
    wire [2:0] _960;
    wire _955;
    wire [2:0] _957;
    wire _961;
    wire [2:0] _962;
    wire _950;
    wire [2:0] _952;
    wire [7:0] _946;
    wire _947;
    wire [2:0] _949;
    wire _953;
    wire [2:0] _954;
    wire _963;
    wire [2:0] _964;
    wire _983;
    wire [2:0] _984;
    wire [16:0] _985;
    wire [111:0] _942;
    wire [15:0] _943;
    wire [16:0] _944;
    wire [16:0] _986;
    reg [16:0] _989;
    wire [16:0] _941;
    wire _990;
    wire _991;
    wire _995;
    wire _1004;
    wire [1:0] _937;
    reg [15:0] _938;
    wire _940;
    wire _1008;
    wire [7:0] _931;
    wire _933;
    wire _934;
    wire _930;
    wire _935;
    wire [7:0] _924;
    wire [7:0] _922;
    wire [7:0] _923;
    wire [7:0] _925;
    wire _927;
    wire _928;
    wire _936;
    wire _1009;
    wire _1014;
    wire _1053;
    wire _1054;
    wire _1058;
    wire f_fire2;
    wire [1:0] _1062;
    wire [1:0] f_policy;
    wire _781;
    wire [7:0] f_chgmask3;
    wire f_valid3;
    wire [7:0] _771;
    wire [7:0] f_chgmask2;
    wire f_valid2;
    wire [7:0] _765;
    wire [7:0] _759;
    wire [7:0] f_chgmask0;
    wire [7:0] _753;
    wire [7:0] f_watch;
    wire [7:0] _754;
    wire [7:0] _760;
    wire [7:0] _766;
    wire [7:0] f_relevant;
    wire [7:0] _773;
    wire _775;
    wire _776;
    wire f_amb_now;
    wire _778;
    wire _782;
    wire [7:0] _744;
    wire [7:0] _3732;
    wire [7:0] _3733;
    wire _3729;
    wire [7:0] _3731;
    wire _3728;
    wire [7:0] _3734;
    wire [7:0] _3736;
    wire [7:0] _129;
    reg [7:0] _743;
    wire [7:0] f_multi_eff;
    wire [7:0] _917;
    wire _919;
    wire _910;
    wire _906;
    wire _907;
    wire _904;
    wire _908;
    wire _911;
    wire [3:0] _901;
    wire _903;
    wire _912;
    wire _899;
    wire _895;
    wire _896;
    wire _893;
    wire _897;
    wire _900;
    wire _891;
    reg [2:0] _885;
    wire [15:0] _886;
    wire _887;
    wire _881;
    wire _888;
    wire _879;
    wire _889;
    wire _892;
    wire [1:0] _878;
    reg _913;
    wire [1:0] _3737;
    wire [1:0] _3738;
    wire [1:0] _130;
    reg [1:0] _698;
    wire _700;
    wire _877;
    wire _914;
    wire _874;
    wire _3742;
    wire _3740;
    wire _3743;
    wire _3745;
    wire _3747;
    wire _131;
    reg _691;
    wire [15:0] _3762;
    wire [15:0] _3770;
    wire _3772;
    wire _3749;
    wire _3773;
    wire _3775;
    wire _3776;
    wire _3777;
    wire _3778;
    wire _3780;
    wire _3782;
    wire _132;
    reg _688;
    wire _3790;
    wire _3791;
    wire [4:0] _3786;
    wire _3788;
    wire _3783;
    wire _3785;
    wire _3789;
    wire _3792;
    wire [7:0] _3793;
    wire [7:0] _3794;
    wire [7:0] _133;
    reg [7:0] _3768;
    wire _3802;
    wire _3803;
    wire [4:0] _3798;
    wire _3800;
    wire _3795;
    wire _3797;
    wire _3801;
    wire _3804;
    wire [7:0] _3805;
    wire [7:0] _3806;
    wire [7:0] _134;
    reg [7:0] _3765;
    wire [15:0] _3769;
    wire _3814;
    wire _3815;
    wire [4:0] _3810;
    wire _3812;
    wire _3807;
    wire _3809;
    wire _3813;
    wire _3816;
    wire [7:0] _3817;
    wire [7:0] _3818;
    wire [7:0] _135;
    reg [7:0] _3760;
    wire _3826;
    wire _3827;
    wire [4:0] _3822;
    wire _3824;
    wire _3819;
    wire _3821;
    wire _3825;
    wire _3828;
    wire [7:0] _3829;
    wire [7:0] _3830;
    wire [7:0] _136;
    reg [7:0] _3757;
    wire [15:0] _3761;
    wire [15:0] _3869;
    wire [15:0] _3870;
    wire [15:0] _3871;
    wire _3873;
    wire _3844;
    wire _3845;
    wire _3847;
    wire _3848;
    wire _3849;
    wire _3850;
    wire _3852;
    wire _137;
    reg g_crc_bad;
    wire _3846;
    wire _3863;
    wire [5:0] _3861;
    wire _3862;
    wire _3864;
    wire _3865;
    wire _3866;
    wire _3867;
    wire _3868;
    wire _3856;
    wire _3854;
    wire _3853;
    wire _3855;
    wire _3857;
    wire _138;
    reg g_resid_chk;
    wire _3874;
    wire _3876;
    wire _3878;
    wire _139;
    reg _685;
    wire _3882;
    wire _3880;
    wire _3883;
    wire _3885;
    wire _3887;
    wire _140;
    reg _677;
    wire [15:0] _3902;
    wire [15:0] _3910;
    wire _3912;
    wire _3889;
    wire _3913;
    wire _3915;
    wire _3916;
    wire _3917;
    wire _3918;
    wire _3920;
    wire _3922;
    wire _141;
    reg _674;
    wire _3930;
    wire _3931;
    wire [4:0] _3926;
    wire _3928;
    wire _3923;
    wire _3925;
    wire _3929;
    wire _3932;
    wire [7:0] _3933;
    wire [7:0] _3934;
    wire [7:0] _142;
    reg [7:0] _3908;
    wire _3942;
    wire _3943;
    wire [4:0] _3938;
    wire _3940;
    wire _3935;
    wire _3937;
    wire _3941;
    wire _3944;
    wire [7:0] _3945;
    wire [7:0] _3946;
    wire [7:0] _143;
    reg [7:0] _3905;
    wire [15:0] _3909;
    wire _3954;
    wire _3955;
    wire [4:0] _3950;
    wire _3952;
    wire _3947;
    wire _3949;
    wire _3953;
    wire _3956;
    wire [7:0] _3957;
    wire [7:0] _3958;
    wire [7:0] _144;
    reg [7:0] _3900;
    wire _3966;
    wire _3967;
    wire [4:0] _3962;
    wire _3964;
    wire _3959;
    wire _3961;
    wire _3965;
    wire _3968;
    wire [7:0] _3969;
    wire [7:0] _3970;
    wire [7:0] _145;
    reg [7:0] _3897;
    wire [15:0] _3901;
    wire [15:0] _4009;
    wire [15:0] _4010;
    wire [15:0] _4011;
    wire _4013;
    wire _3984;
    wire _3985;
    wire _3987;
    wire _3988;
    wire _3989;
    wire _3990;
    wire _3992;
    wire _146;
    reg g_crc_bad_0;
    wire _3986;
    wire _4003;
    wire _4002;
    wire _4004;
    wire _4005;
    wire _4006;
    wire _4007;
    wire _4008;
    wire _3996;
    wire _3994;
    wire _3993;
    wire _3995;
    wire _3997;
    wire _147;
    reg g_resid_chk_0;
    wire _4014;
    wire _4016;
    wire _4018;
    wire _148;
    reg _671;
    wire [3:0] _4019;
    wire _4020;
    wire [7:0] _4021;
    wire [7:0] _4022;
    wire [7:0] _149;
    reg [7:0] _661;
    wire [6:0] _662;
    wire [6:0] _658;
    wire _663;
    wire [15:0] _655;
    wire _4027;
    wire _4026;
    wire _4028;
    wire _4025;
    wire _4029;
    wire _4024;
    wire _4030;
    wire [14:0] _4023;
    wire [15:0] _4031;
    wire [15:0] _150;
    reg [15:0] _656;
    wire _657;
    wire [5:0] _652;
    wire [5:0] _4050;
    wire [5:0] _4048;
    wire [5:0] _4051;
    wire _2505;
    wire _2506;
    wire _4033;
    wire _3645;
    wire _3646;
    wire _4034;
    wire _4037;
    wire _151;
    reg _2503;
    wire _2507;
    wire _2493;
    wire _4044;
    wire _4040;
    wire _4038;
    wire _4039;
    wire _4041;
    wire _4045;
    wire f_rx_push;
    wire _2494;
    wire _4046;
    wire [5:0] _4052;
    reg [5:0] _4055;
    wire [5:0] _153;
    wire _653;
    wire _649;
    wire [6:0] _5940;
    wire [7:0] _5941;
    wire _5938;
    wire _5937;
    wire _5936;
    wire _5935;
    wire _5934;
    wire _5933;
    wire _5932;
    wire _5931;
    wire [7:0] _5939;
    wire [5:0] _5923;
    wire [5:0] _5921;
    wire [5:0] _5924;
    wire _3086;
    wire _4079;
    wire _4076;
    wire _4061;
    wire _154;
    reg _3468;
    wire _4077;
    wire _3081;
    wire _3082;
    wire _1833;
    wire [2:0] _1827;
    wire _1822;
    wire g_tx_bit;
    wire _1823;
    wire _1824;
    wire _1825;
    wire [2:0] _1828;
    wire _1830;
    wire _1831;
    wire _1797;
    wire _1832;
    wire _1834;
    reg _1837;
    wire _1793;
    wire [5:0] _1780;
    wire _1785;
    wire _1786;
    wire [9:0] _1776;
    wire _1778;
    wire _1779;
    wire _1787;
    wire _5905;
    wire _5906;
    wire _5907;
    wire [1:0] _5910;
    wire _5898;
    wire _5899;
    wire _5900;
    wire _5901;
    wire [1:0] _5903;
    wire [2:0] _5884;
    wire [2:0] _5881;
    wire _5877;
    wire _5875;
    wire _5876;
    wire _5878;
    wire [2:0] _5882;
    wire _5873;
    wire [2:0] _5885;
    wire _5886;
    wire [2:0] _5867;
    wire _5863;
    wire _5861;
    wire _5862;
    wire _5864;
    wire [2:0] _5868;
    wire _5859;
    wire [2:0] _5870;
    wire _5871;
    wire _5887;
    wire _5888;
    wire _5889;
    wire _5855;
    wire _5853;
    wire _5856;
    wire [15:0] _5848;
    wire _5849;
    wire _5846;
    wire _5850;
    wire _5844;
    wire _5845;
    wire _5851;
    wire _5857;
    wire _5890;
    wire [1:0] _5892;
    wire [1:0] _5894;
    wire [1:0] _5840;
    wire _5834;
    wire [1:0] _5836;
    wire [1:0] _5838;
    wire [1:0] _5841;
    wire _4300;
    wire _4301;
    wire _155;
    reg _4064;
    wire _4313;
    wire _4311;
    wire _4312;
    reg _4314;
    wire _4315;
    wire _4316;
    wire _4308;
    wire _4305;
    wire _4302;
    wire _4303;
    wire _4306;
    wire _4307;
    wire _4309;
    wire _4317;
    wire _4319;
    wire _4321;
    wire _4323;
    wire _4325;
    wire _156;
    reg f_lane0_out;
    wire _3337;
    wire _3338;
    wire _1714;
    wire _1711;
    wire _1704;
    wire _1712;
    wire _1715;
    wire _1738;
    wire _3333;
    wire _3334;
    wire _3330;
    wire _3328;
    wire _5808;
    wire _5809;
    wire _5810;
    wire [1:0] _5813;
    wire _5801;
    wire _5802;
    wire _5803;
    wire _5804;
    wire [1:0] _5806;
    wire [2:0] _5787;
    wire [2:0] _5784;
    wire _5780;
    wire _5778;
    wire _5779;
    wire _5781;
    wire [2:0] _5785;
    wire _5776;
    wire [2:0] _5788;
    wire _5789;
    wire [2:0] _5770;
    wire _5766;
    wire _5764;
    wire _5765;
    wire _5767;
    wire [2:0] _5771;
    wire _5762;
    wire [2:0] _5773;
    wire _5774;
    wire _5790;
    wire _5791;
    wire _5792;
    wire _5758;
    wire _5756;
    wire _5759;
    wire [15:0] _5751;
    wire _5752;
    wire _5749;
    wire _5753;
    wire _5747;
    wire _5748;
    wire _5754;
    wire _5760;
    wire _5793;
    wire [1:0] _5795;
    wire [1:0] _5797;
    wire [1:0] _5743;
    wire _5737;
    wire [1:0] _5739;
    wire [1:0] _5741;
    wire [1:0] _5744;
    wire _4356;
    wire _4357;
    wire _157;
    reg _4328;
    wire _4369;
    wire _4367;
    wire _4368;
    reg _4370;
    wire _4371;
    wire _4372;
    wire _4364;
    wire _4361;
    wire _4358;
    wire _4359;
    wire _4362;
    wire _4363;
    wire _4365;
    wire _4373;
    wire _4375;
    wire _4377;
    wire _4379;
    wire _4381;
    wire _158;
    reg f_lane1_out;
    wire _3376;
    wire _3377;
    wire _3372;
    wire _3373;
    wire _3369;
    wire _3367;
    wire _3365;
    wire _3366;
    wire _3368;
    wire _3370;
    wire _3374;
    wire _3375;
    wire _3378;
    wire [1:0] _5746;
    wire _1946;
    wire _1943;
    wire _1936;
    wire _1934;
    wire [13:0] _1925;
    wire [15:0] _1926;
    wire [14:0] _1922;
    wire [15:0] _1923;
    wire [15:0] _1927;
    wire [14:0] _1919;
    wire [15:0] _1920;
    wire _1917;
    wire [15:0] _1928;
    reg [15:0] _1931;
    wire _1932;
    wire [13:0] _1909;
    wire [15:0] _1910;
    reg [15:0] _1913;
    wire _5701;
    wire _5702;
    wire [15:0] _5703;
    wire [15:0] _5705;
    wire [15:0] _5707;
    wire _4427;
    wire [16:0] _4423;
    wire _4424;
    wire [16:0] _4417;
    reg [16:0] _4420;
    wire [16:0] _4412;
    wire [16:0] _4411;
    wire [16:0] _4413;
    reg [16:0] _4416;
    wire _4392;
    wire _4393;
    wire [4:0] _4388;
    wire _4390;
    wire _4385;
    wire _4387;
    wire _4391;
    wire _4394;
    wire [7:0] _4395;
    wire [7:0] _4396;
    wire [7:0] _159;
    reg [7:0] _4384;
    wire [8:0] _4431;
    wire [7:0] _4433;
    wire [7:0] _4434;
    wire [7:0] _4435;
    wire [7:0] _4437;
    wire [7:0] _160;
    reg [7:0] _4405;
    wire [8:0] _4430;
    wire [8:0] _4432;
    wire _4438;
    wire _4439;
    wire _4440;
    wire _4442;
    wire _161;
    reg _4410;
    wire [16:0] _4421;
    wire [16:0] _4407;
    wire _4422;
    wire _4425;
    wire _4428;
    wire _4406;
    wire _4429;
    wire [15:0] _5709;
    wire _4401;
    wire _5687;
    wire _5680;
    wire _3286;
    wire _3279;
    wire [2:0] _1982;
    wire [2:0] _5633;
    wire [2:0] _5634;
    wire [2:0] _5629;
    wire _5625;
    wire _5623;
    wire _5624;
    wire _5626;
    wire [2:0] _5630;
    wire _5621;
    wire [2:0] _5635;
    wire [2:0] _5636;
    wire [2:0] _5615;
    wire [2:0] _5616;
    wire [2:0] _5611;
    wire _5607;
    wire _5605;
    wire _5606;
    wire _5608;
    wire [2:0] _5612;
    wire _5603;
    wire [2:0] _5617;
    wire [7:0] _4462;
    wire [7:0] _4463;
    wire [7:0] _162;
    reg [7:0] g_lim;
    wire [15:0] _2004;
    wire _4471;
    wire _4472;
    wire [4:0] _4467;
    wire _4469;
    wire _4464;
    wire _4466;
    wire _4470;
    wire _4473;
    wire [7:0] _4474;
    wire [7:0] _4475;
    wire [7:0] _163;
    reg [7:0] _1998;
    wire _4483;
    wire _4484;
    wire [4:0] _4479;
    wire _4481;
    wire _4476;
    wire _4478;
    wire _4482;
    wire _4485;
    wire [7:0] _4486;
    wire [7:0] _4487;
    wire [7:0] _164;
    reg [7:0] _1995;
    wire [15:0] _1999;
    wire [14:0] _3753;
    wire [15:0] _3754;
    wire [15:0] _4488;
    wire [15:0] _4489;
    wire [15:0] _4490;
    wire [15:0] _4492;
    wire [15:0] _165;
    reg [15:0] g_sr;
    wire [3:0] _4454;
    wire _4500;
    wire _4501;
    wire [4:0] _4496;
    wire _4498;
    wire _4493;
    wire _4495;
    wire _4499;
    wire _4502;
    wire [7:0] _4503;
    wire [7:0] _4504;
    wire [7:0] _166;
    reg [7:0] _4452;
    wire [3:0] _4453;
    wire _4455;
    wire [3:0] _4456;
    wire [7:0] _4458;
    wire [7:0] _4448;
    wire [7:0] _4459;
    wire [15:0] _4460;
    wire _4461;
    wire _4530;
    wire [5:0] _4512;
    wire _4517;
    wire [9:0] _4508;
    wire _4510;
    wire _4506;
    wire _4505;
    wire _4507;
    wire _4511;
    wire _4518;
    wire _4520;
    wire _4521;
    wire _4522;
    wire _4523;
    wire _4524;
    wire _4526;
    wire _4528;
    wire _167;
    reg g_len_cap;
    wire _4531;
    wire _4533;
    wire _168;
    reg g_len_known;
    wire [15:0] _2005;
    wire [15:0] _5595;
    wire [15:0] _5596;
    wire [15:0] _5597;
    wire _5578;
    wire _4352;
    wire _4351;
    wire _4350;
    wire _4349;
    wire _4348;
    wire _4347;
    wire _4346;
    wire _4342;
    wire _4341;
    wire _4340;
    wire _4339;
    wire _4338;
    wire _4337;
    wire _4336;
    wire [7:0] _4622;
    wire [7:0] _4621;
    wire [7:0] _4620;
    wire [7:0] _4619;
    wire [7:0] _4618;
    wire [7:0] _4617;
    wire [7:0] _4616;
    wire [7:0] _4615;
    wire [7:0] _4614;
    wire [7:0] _4613;
    wire [7:0] _4612;
    wire [7:0] _4611;
    wire [7:0] _4610;
    wire [7:0] _4609;
    wire [7:0] _4608;
    wire [7:0] _4607;
    wire [3:0] _4534;
    wire [3:0] _169;
    reg [3:0] _4606;
    reg [7:0] _4623;
    wire _1539;
    wire _1540;
    wire [12:0] _1534;
    wire _4542;
    wire _4543;
    wire [4:0] _4538;
    wire _4540;
    wire _4535;
    wire _4537;
    wire _4541;
    wire _4544;
    wire [7:0] _4545;
    wire [7:0] _4546;
    wire [7:0] _170;
    reg [7:0] _1530;
    wire _4554;
    wire _4555;
    wire [4:0] _4550;
    wire _4552;
    wire _4547;
    wire _4549;
    wire _4553;
    wire _4556;
    wire [7:0] _4557;
    wire [7:0] _4558;
    wire [7:0] _171;
    reg [7:0] _1527;
    wire [15:0] _1531;
    wire [11:0] _1532;
    wire [12:0] _1533;
    wire [12:0] f_pkt_addr1;
    wire _1536;
    wire _1537;
    wire _4566;
    wire _4567;
    wire [4:0] _4562;
    wire _4564;
    wire _4559;
    wire _4561;
    wire _4565;
    wire _4568;
    wire [7:0] _4569;
    wire [7:0] _4570;
    wire [7:0] _172;
    reg [7:0] _1521;
    wire [15:0] _1522;
    wire [11:0] _1523;
    wire [11:0] _4582;
    wire [11:0] _4579;
    wire _4577;
    wire [11:0] _4580;
    wire _1543;
    wire _1547;
    wire _2074;
    wire _4572;
    wire _4574;
    wire _173;
    reg f_pkt_wv1;
    wire _2073;
    wire _2075;
    wire _2071;
    wire f_pkt_push1;
    wire _2076;
    wire f_pkt_acc1;
    wire [11:0] _4583;
    wire [11:0] _4585;
    wire [11:0] _174;
    reg [11:0] _1518;
    wire _1524;
    wire _1538;
    wire _1541;
    wire _1514;
    wire _1509;
    wire _4593;
    wire _4595;
    wire _175;
    reg _1498;
    wire _1494;
    wire _1495;
    wire _1499;
    wire _1505;
    wire _1510;
    wire _1515;
    wire f_pkt_tx_req1;
    wire _1548;
    wire _1483;
    wire _1484;
    wire _1482;
    wire _1485;
    wire f_pkt_g1;
    wire _4596;
    wire _4598;
    wire _4600;
    wire _176;
    reg _1513;
    wire [7:0] _4624;
    wire [7:0] _177;
    reg [7:0] _4603;
    wire [7:0] _178;
    wire _4271;
    wire _4272;
    reg [7:0] _4273;
    wire _4265;
    wire _4266;
    reg [7:0] _4267;
    wire _4259;
    wire _4260;
    reg [7:0] _4261;
    wire _4253;
    wire _4254;
    reg [7:0] _4255;
    wire _4247;
    wire _4248;
    reg [7:0] _4249;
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
    wire [4:0] _4626;
    wire [4:0] _4627;
    wire [4:0] _179;
    reg [4:0] _4083;
    wire _4085;
    wire _4086;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _4635;
    wire [7:0] _4633;
    wire [7:0] _4636;
    wire [7:0] _180;
    reg [7:0] _4632;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _4677;
    wire [7:0] _4644;
    wire [7:0] _4642;
    wire [7:0] _4645;
    wire [7:0] _181;
    reg [7:0] _4641;
    wire [6:0] _4662;
    wire [7:0] _4663;
    wire [6:0] _4660;
    wire _4658;
    wire _4657;
    wire _4656;
    wire _4655;
    wire _4654;
    wire _4653;
    wire _4652;
    wire _4651;
    wire [2:0] _4649;
    wire [2:0] _4648;
    wire [2:0] _4647;
    wire [2:0] _4646;
    reg [2:0] _4650;
    reg _4659;
    wire [7:0] _4661;
    reg [7:0] _4664;
    wire [7:0] _4665;
    wire [7:0] _182;
    reg [7:0] _648;
    wire _4643;
    wire _4669;
    wire _4637;
    wire _4638;
    wire _4667;
    wire [1:0] _3165;
    wire [1:0] _3164;
    wire [1:0] _3163;
    wire [1:0] _3162;
    reg [1:0] _3166;
    wire [1:0] _3168;
    wire _3170;
    wire _3171;
    reg f_eng_push;
    wire _3180;
    wire _3177;
    wire _3178;
    wire _3176;
    wire _3179;
    wire _3181;
    wire _4670;
    wire _183;
    reg _3161;
    wire [7:0] _4676;
    wire _4634;
    wire _4674;
    wire _3120;
    wire _3121;
    wire _2065;
    wire [2:0] _2059;
    wire _2054;
    wire g_tx_bit_0;
    wire _2055;
    wire _2056;
    wire _2057;
    wire [2:0] _2060;
    wire _2062;
    wire _2063;
    wire _2029;
    wire _2064;
    wire _2066;
    reg _2069;
    wire _2025;
    wire _2026;
    wire _2070;
    wire _3122;
    wire _4628;
    wire _4629;
    wire _4672;
    wire _4675;
    wire _184;
    reg _3119;
    wire _3125;
    wire _3124;
    wire _3126;
    wire [7:0] _4678;
    wire [7:0] _4679;
    wire [7:0] _185;
    wire [7:0] _186;
    wire _4057;
    wire _4058;
    wire [7:0] _4680;
    wire [7:0] _187;
    reg [7:0] _4072;
    wire [7:0] _4073;
    reg [7:0] _4087;
    wire [4:0] _5326;
    wire _5323;
    wire _3288;
    wire _3289;
    wire _3290;
    wire _3291;
    wire _3272;
    wire _3273;
    wire _3274;
    wire _3270;
    wire _3263;
    wire [2:0] _1750;
    wire [2:0] _5102;
    wire [2:0] _5103;
    wire [2:0] _5098;
    wire _5094;
    wire _5092;
    wire _5093;
    wire _5095;
    wire [2:0] _5099;
    wire _5090;
    wire [2:0] _5104;
    wire [2:0] _5105;
    wire [2:0] _5084;
    wire [2:0] _5085;
    wire [2:0] _5080;
    wire _5076;
    wire _5074;
    wire _5075;
    wire _5077;
    wire [2:0] _5081;
    wire _5072;
    wire [2:0] _5086;
    wire [7:0] _4700;
    wire [7:0] _4701;
    wire [7:0] _188;
    reg [7:0] g_lim_0;
    wire [15:0] _1772;
    wire _4709;
    wire _4710;
    wire [4:0] _4705;
    wire _4707;
    wire _4702;
    wire _4704;
    wire _4708;
    wire _4711;
    wire [7:0] _4712;
    wire [7:0] _4713;
    wire [7:0] _189;
    reg [7:0] _1766;
    wire _4721;
    wire _4722;
    wire [4:0] _4717;
    wire _4719;
    wire _4714;
    wire _4716;
    wire _4720;
    wire _4723;
    wire [7:0] _4724;
    wire [7:0] _4725;
    wire [7:0] _190;
    reg [7:0] _1763;
    wire [15:0] _1767;
    wire [14:0] _3893;
    wire [15:0] _3894;
    wire [15:0] _4726;
    wire [15:0] _4727;
    wire [15:0] _4728;
    wire [15:0] _4730;
    wire [15:0] _191;
    reg [15:0] g_sr_0;
    wire [3:0] _4692;
    wire _4738;
    wire _4739;
    wire [4:0] _4734;
    wire _4736;
    wire _4731;
    wire _4733;
    wire _4737;
    wire _4740;
    wire [7:0] _4741;
    wire [7:0] _4742;
    wire [7:0] _192;
    reg [7:0] _4690;
    wire [3:0] _4691;
    wire _4693;
    wire [3:0] _4694;
    wire [7:0] _4696;
    wire [5:0] _1784;
    wire [7:0] _4686;
    wire [7:0] _4697;
    wire [15:0] _4698;
    wire _4699;
    wire _4768;
    wire [5:0] _4750;
    wire _4755;
    wire [9:0] _4746;
    wire _4748;
    wire _4744;
    wire _4743;
    wire _4745;
    wire _4749;
    wire _4756;
    wire _4758;
    wire _4759;
    wire _4760;
    wire _4761;
    wire _4762;
    wire _4764;
    wire _4766;
    wire _193;
    reg g_len_cap_0;
    wire _4769;
    wire _4771;
    wire _194;
    reg g_len_known_0;
    wire [15:0] _1773;
    wire [15:0] _5064;
    wire [15:0] _5065;
    wire [15:0] _5066;
    wire _5047;
    wire _4296;
    wire _4295;
    wire _4294;
    wire _4293;
    wire _4292;
    wire _4291;
    wire _4290;
    wire _4286;
    wire _4285;
    wire _4284;
    wire _4283;
    wire _4282;
    wire _4281;
    wire _4280;
    wire [7:0] _4794;
    wire [7:0] _4793;
    wire [7:0] _4792;
    wire [7:0] _4791;
    wire [7:0] _4790;
    wire [7:0] _4789;
    wire [7:0] _4788;
    wire [7:0] _4787;
    wire [7:0] _4786;
    wire [7:0] _4785;
    wire [7:0] _4784;
    wire [7:0] _4783;
    wire [7:0] _4782;
    wire [7:0] _4781;
    wire [7:0] _4780;
    wire [7:0] _4779;
    wire [3:0] _4772;
    wire [3:0] _195;
    reg [3:0] _4778;
    reg [7:0] _4795;
    wire [7:0] _4796;
    wire [7:0] _196;
    reg [7:0] _4775;
    wire [7:0] _197;
    wire _4065;
    wire _4066;
    wire [7:0] _4275;
    wire _198;
    wire _3268;
    wire _3266;
    wire _3267;
    wire _3269;
    wire [7:0] _4277;
    wire [6:0] _1861;
    wire [7:0] _1862;
    wire [6:0] _1853;
    wire [7:0] _1860;
    wire [7:0] _1863;
    wire [7:0] _4801;
    wire [7:0] _4802;
    wire [7:0] _4803;
    wire [7:0] _4804;
    wire [7:0] _4797;
    wire [7:0] _4798;
    wire [7:0] _4799;
    wire [7:0] _4800;
    wire [7:0] _4805;
    wire [7:0] _199;
    reg [7:0] g_byte;
    wire [7:0] _4278;
    wire _4279;
    wire [7:0] _4287;
    wire _1852;
    wire [7:0] _4288;
    wire _4289;
    wire [2:0] _4813;
    wire [2:0] _4814;
    wire [2:0] _4815;
    wire [2:0] _4816;
    wire [2:0] _4817;
    wire [2:0] _4807;
    wire [2:0] _4808;
    wire [2:0] _4809;
    wire [2:0] _4810;
    wire [2:0] _4811;
    wire [2:0] _4818;
    wire [2:0] _4820;
    wire [2:0] _200;
    reg [2:0] g_bitpos;
    reg _4297;
    wire _3982;
    wire _4831;
    wire _4832;
    wire [4:0] _4827;
    wire _4829;
    wire _4824;
    wire _4826;
    wire _4830;
    wire _4833;
    wire [7:0] _4834;
    wire [7:0] _4835;
    wire [7:0] _201;
    reg [7:0] _4823;
    wire _4846;
    wire _4847;
    wire [4:0] _4842;
    wire _4844;
    wire _4839;
    wire _4841;
    wire _4845;
    wire _4848;
    wire [7:0] _4849;
    wire [7:0] _4850;
    wire [7:0] _202;
    reg [7:0] _4838;
    wire _4861;
    wire _4862;
    wire [4:0] _4857;
    wire _4859;
    wire _4854;
    wire _4856;
    wire _4860;
    wire _4863;
    wire [7:0] _4864;
    wire [7:0] _4865;
    wire [7:0] _203;
    reg [7:0] _4853;
    wire _4876;
    wire _4877;
    wire [4:0] _4872;
    wire _4874;
    wire _4869;
    wire _4871;
    wire _4875;
    wire _4878;
    wire [7:0] _4879;
    wire [7:0] _4880;
    wire [7:0] _204;
    reg [7:0] _4868;
    wire [31:0] _5041;
    wire [30:0] _5034;
    wire [31:0] _5036;
    wire _5027;
    wire _5028;
    wire [31:0] _5030;
    wire [30:0] _5024;
    wire [31:0] _5026;
    wire [31:0] _5031;
    wire _4888;
    wire _4889;
    wire [4:0] _4884;
    wire _4886;
    wire _4881;
    wire _4883;
    wire _4887;
    wire _4890;
    wire [7:0] _4891;
    wire [7:0] _4892;
    wire [7:0] _205;
    reg [7:0] _4753;
    wire [5:0] _4754;
    wire [5:0] _5020;
    wire _5021;
    wire _5022;
    wire [9:0] _5015;
    wire _5017;
    wire _5018;
    wire _4900;
    wire _4901;
    wire [4:0] _4896;
    wire _4898;
    wire _4893;
    wire _4895;
    wire _4899;
    wire _4902;
    wire [7:0] _4903;
    wire [7:0] _4904;
    wire [7:0] _206;
    reg [7:0] _1783;
    wire _3888;
    wire _5014;
    wire _5019;
    wire _5023;
    wire [31:0] _5032;
    wire [31:0] _5033;
    wire _4915;
    wire _4916;
    wire [4:0] _4911;
    wire _4913;
    wire _4908;
    wire _4910;
    wire _4914;
    wire _4917;
    wire [7:0] _4918;
    wire [7:0] _4919;
    wire [7:0] _207;
    reg [7:0] _4907;
    wire [5:0] _4934;
    wire [5:0] _4929;
    wire [5:0] _4930;
    wire [5:0] _4931;
    wire [5:0] _4932;
    wire [5:0] _4923;
    wire [5:0] _4924;
    wire [5:0] _4925;
    wire [5:0] _4926;
    wire [5:0] _4927;
    wire [5:0] _4933;
    wire [5:0] _4935;
    wire [5:0] _4937;
    wire [5:0] _208;
    reg [5:0] g_left;
    wire _1818;
    wire _1819;
    wire _3975;
    wire _3974;
    wire _3976;
    wire _3977;
    wire [31:0] _5037;
    wire _1753;
    wire [31:0] _5038;
    wire [31:0] _5039;
    wire _4948;
    wire _4949;
    wire [4:0] _4944;
    wire _4946;
    wire _4941;
    wire _4943;
    wire _4947;
    wire _4950;
    wire [7:0] _4951;
    wire [7:0] _4952;
    wire [7:0] _209;
    reg [7:0] _4940;
    wire _4963;
    wire _4964;
    wire [4:0] _4959;
    wire _4961;
    wire _4956;
    wire _4958;
    wire _4962;
    wire _4965;
    wire [7:0] _4966;
    wire [7:0] _4967;
    wire [7:0] _210;
    reg [7:0] _4955;
    wire _4978;
    wire _4979;
    wire [4:0] _4974;
    wire _4976;
    wire _4971;
    wire _4973;
    wire _4977;
    wire _4980;
    wire [7:0] _4981;
    wire [7:0] _4982;
    wire [7:0] _211;
    reg [7:0] _4970;
    wire _4993;
    wire _4994;
    wire [4:0] _4989;
    wire _4991;
    wire _4986;
    wire _4988;
    wire _4992;
    wire _4995;
    wire [7:0] _4996;
    wire [7:0] _4997;
    wire [7:0] _212;
    reg [7:0] _4985;
    wire [31:0] _5007;
    wire _5004;
    wire _5005;
    wire [31:0] _5008;
    wire [30:0] _5001;
    wire [31:0] _5003;
    wire [31:0] _5009;
    wire [30:0] _4998;
    wire [31:0] _5000;
    wire [31:0] _5010;
    wire [31:0] _5011;
    wire [31:0] _5012;
    wire [31:0] _5013;
    wire [31:0] _5040;
    wire [31:0] _5042;
    wire [31:0] _5044;
    wire [31:0] _213;
    reg [31:0] g_crc;
    wire _3981;
    wire _3983;
    wire _4298;
    wire _4299;
    wire _5045;
    wire _5046;
    wire _5048;
    wire _5050;
    wire _214;
    reg g_last;
    wire _3351;
    wire _3348;
    wire _3352;
    wire _5052;
    wire _5053;
    wire _5054;
    wire _5056;
    wire _215;
    reg g_prev;
    wire _1858;
    wire _1855;
    wire _1859;
    wire _3353;
    wire _3354;
    wire _3355;
    wire [15:0] _5067;
    wire [15:0] _5058;
    wire [15:0] _5059;
    wire [15:0] _5060;
    wire [15:0] _5061;
    wire [15:0] _5062;
    wire [15:0] _5068;
    wire [15:0] _5070;
    wire [15:0] _216;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _1813;
    wire _1820;
    wire [2:0] _5087;
    wire [2:0] _5088;
    wire [2:0] _5106;
    wire [2:0] _5108;
    wire [2:0] _217;
    reg [2:0] g_run;
    wire _1751;
    wire _5116;
    wire _5117;
    wire [4:0] _5112;
    wire _5114;
    wire _5109;
    wire _5111;
    wire _5115;
    wire _5118;
    wire [7:0] _5119;
    wire [7:0] _5120;
    wire [7:0] _218;
    reg [7:0] _1742;
    wire [1:0] _1743;
    wire _1745;
    wire _1746;
    wire _1752;
    wire _3260;
    wire _3261;
    wire _3264;
    wire _1735;
    wire _1736;
    reg _1732;
    wire _1733;
    wire _1725;
    wire _1724;
    wire _1723;
    wire _1722;
    wire _1721;
    wire _1720;
    wire _1719;
    wire _1718;
    wire [2:0] _1717;
    reg _1726;
    reg _1729;
    wire _1734;
    wire _1716;
    wire _1737;
    wire _1808;
    wire _1806;
    wire _1702;
    wire [13:0] _1693;
    wire [15:0] _1694;
    wire [14:0] _1690;
    wire [15:0] _1691;
    wire [15:0] _1695;
    wire [14:0] _1687;
    wire [15:0] _1688;
    wire _1685;
    wire [15:0] _1696;
    reg [15:0] _1699;
    wire _1700;
    wire [13:0] _1677;
    wire [15:0] _1678;
    reg [15:0] _1681;
    wire _5206;
    wire _5207;
    wire [15:0] _5208;
    wire [15:0] _5210;
    wire [15:0] _5212;
    wire _5190;
    wire [14:0] _1706;
    wire [15:0] _1707;
    reg [15:0] _1710;
    wire [16:0] _5186;
    wire _5187;
    wire [16:0] _5180;
    reg [16:0] _5183;
    wire _5128;
    wire _5129;
    wire [4:0] _5124;
    wire _5126;
    wire _5121;
    wire _5123;
    wire _5127;
    wire _5130;
    wire [7:0] _5131;
    wire [7:0] _5132;
    wire [7:0] _219;
    reg [7:0] _1675;
    wire _5140;
    wire _5141;
    wire [4:0] _5136;
    wire _5138;
    wire _5133;
    wire _5135;
    wire _5139;
    wire _5142;
    wire [7:0] _5143;
    wire [7:0] _5144;
    wire [7:0] _220;
    reg [7:0] _1672;
    wire [15:0] _1676;
    wire [16:0] _5174;
    wire [16:0] _5176;
    reg [16:0] _5179;
    wire _5155;
    wire _5156;
    wire [4:0] _5151;
    wire _5153;
    wire _5148;
    wire _5150;
    wire _5154;
    wire _5157;
    wire [7:0] _5158;
    wire [7:0] _5159;
    wire [7:0] _221;
    reg [7:0] _5147;
    wire [8:0] _5194;
    wire [7:0] _5196;
    wire [7:0] _5197;
    wire [7:0] _5198;
    wire [7:0] _5200;
    wire [7:0] _222;
    reg [7:0] _5168;
    wire [8:0] _5193;
    wire [8:0] _5195;
    wire _5201;
    wire _5202;
    wire _5203;
    wire _5205;
    wire _223;
    reg _5173;
    wire [16:0] _5184;
    wire [16:0] _5170;
    wire _5185;
    wire _5188;
    wire _5191;
    wire _5169;
    wire _5192;
    wire [15:0] _5214;
    wire _5164;
    wire _5161;
    wire _668;
    wire _5160;
    wire _5162;
    wire _5163;
    wire _5165;
    wire [15:0] _5215;
    wire [15:0] _5217;
    wire [15:0] _224;
    reg [15:0] _1668;
    wire _1682;
    wire _1683;
    wire _1665;
    wire _1684;
    wire _1701;
    wire _1703;
    wire _1809;
    wire [1:0] _1659;
    wire _1661;
    wire _1662;
    wire _1663;
    wire _1657;
    reg _1654;
    wire _1647;
    wire _1646;
    wire _1645;
    wire _1644;
    wire _1643;
    wire _1642;
    wire _1641;
    wire _1640;
    wire _5225;
    wire _5226;
    wire [4:0] _5221;
    wire _5223;
    wire _5218;
    wire _5220;
    wire _5224;
    wire _5227;
    wire [7:0] _5228;
    wire [7:0] _5229;
    wire [7:0] _225;
    reg [7:0] _1638;
    wire [2:0] _1639;
    reg _1648;
    reg _1651;
    wire _1655;
    wire _1656;
    wire _1658;
    wire _1664;
    wire _1810;
    wire _1635;
    wire _1811;
    wire _1803;
    wire _5307;
    wire _1470;
    wire _1471;
    wire [12:0] _1460;
    wire _5237;
    wire _5238;
    wire [4:0] _5233;
    wire _5235;
    wire _5230;
    wire _5232;
    wire _5236;
    wire _5239;
    wire [7:0] _5240;
    wire [7:0] _5241;
    wire [7:0] _226;
    reg [7:0] _1456;
    wire _5249;
    wire _5250;
    wire [4:0] _5245;
    wire _5247;
    wire _5242;
    wire _5244;
    wire _5248;
    wire _5251;
    wire [7:0] _5252;
    wire [7:0] _5253;
    wire [7:0] _227;
    reg [7:0] _1453;
    wire [15:0] _1457;
    wire [11:0] _1458;
    wire [12:0] _1459;
    wire [12:0] f_pkt_addr0;
    wire _1462;
    wire _1463;
    wire _5261;
    wire _5262;
    wire [4:0] _5257;
    wire _5259;
    wire _5254;
    wire _5256;
    wire _5260;
    wire _5263;
    wire [7:0] _5264;
    wire [7:0] _5265;
    wire [7:0] _228;
    reg [7:0] _1447;
    wire [15:0] _1448;
    wire [11:0] _1449;
    wire [11:0] _5277;
    wire [11:0] _5274;
    wire _5272;
    wire [11:0] _5275;
    wire _1474;
    wire _1478;
    wire _1842;
    wire _5267;
    wire _5269;
    wire _229;
    reg f_pkt_wv0;
    wire _1841;
    wire _1843;
    wire _1839;
    wire f_pkt_push0;
    wire _1844;
    wire f_pkt_acc0;
    wire [11:0] _5278;
    wire [11:0] _5280;
    wire [11:0] _230;
    reg [11:0] _1444;
    wire _1450;
    wire _1464;
    wire _1472;
    wire _1440;
    wire _1435;
    wire _1430;
    wire _5288;
    wire _5290;
    wire _231;
    reg _1424;
    wire _1420;
    wire _1421;
    wire _1425;
    wire _1431;
    wire _1436;
    wire _1441;
    wire f_pkt_tx_req0;
    wire _1479;
    wire _1407;
    wire f_fetch_rd;
    wire _1409;
    wire _1410;
    wire _1411;
    wire f_pkt_g0;
    wire _5291;
    wire _5293;
    wire _5295;
    wire _232;
    reg _1439;
    wire _5300;
    wire _5296;
    wire _5297;
    wire _5298;
    wire _5302;
    wire _5271;
    wire _5304;
    wire _5284;
    wire _5282;
    wire _5285;
    wire _5286;
    wire _5306;
    wire _233;
    reg _1434;
    wire _5308;
    wire _234;
    wire _1798;
    wire _5316;
    wire _5317;
    wire [4:0] _5312;
    wire _5314;
    wire _5309;
    wire _5311;
    wire _5315;
    wire _5318;
    wire [7:0] _5319;
    wire [7:0] _5320;
    wire [7:0] _235;
    reg [7:0] _1414;
    wire _1415;
    wire _1799;
    wire _1427;
    wire _1800;
    wire _1801;
    wire _1802;
    wire _1804;
    wire _1812;
    wire _3265;
    wire _3271;
    wire _3275;
    wire _3292;
    wire _3257;
    wire _3255;
    wire _3258;
    wire _5321;
    wire _5322;
    wire _236;
    wire _5324;
    wire [4:0] _5327;
    wire [4:0] _237;
    reg [4:0] _4069;
    reg [7:0] _4274;
    wire _4329;
    wire _4330;
    wire [7:0] _4331;
    wire _238;
    wire _3284;
    wire _3282;
    wire _3283;
    wire _3285;
    wire [7:0] _4333;
    wire [6:0] _2093;
    wire [7:0] _2094;
    wire [6:0] _2085;
    wire [7:0] _2092;
    wire [7:0] _2095;
    wire [7:0] _5332;
    wire [7:0] _5333;
    wire [7:0] _5334;
    wire [7:0] _5335;
    wire [7:0] _5328;
    wire [7:0] _5329;
    wire [7:0] _5330;
    wire [7:0] _5331;
    wire [7:0] _5336;
    wire [7:0] _239;
    reg [7:0] g_byte_0;
    wire [7:0] _4334;
    wire _4335;
    wire [7:0] _4343;
    wire _2084;
    wire [7:0] _4344;
    wire _4345;
    wire [2:0] _5344;
    wire [5:0] _2016;
    wire [5:0] _2012;
    wire _2017;
    wire _2018;
    wire [9:0] _2008;
    wire _2010;
    wire _2011;
    wire _2019;
    wire _2020;
    wire [2:0] _5345;
    wire [2:0] _5346;
    wire [2:0] _5347;
    wire [2:0] _5348;
    wire [2:0] _5338;
    wire [2:0] _5339;
    wire [2:0] _5340;
    wire [2:0] _5341;
    wire [2:0] _5342;
    wire [2:0] _5349;
    wire [2:0] _5351;
    wire [2:0] _240;
    reg [2:0] g_bitpos_0;
    reg _4353;
    wire _3842;
    wire _5362;
    wire _5363;
    wire [4:0] _5358;
    wire _5360;
    wire _5355;
    wire _5357;
    wire _5361;
    wire _5364;
    wire [7:0] _5365;
    wire [7:0] _5366;
    wire [7:0] _241;
    reg [7:0] _5354;
    wire _5377;
    wire _5378;
    wire [4:0] _5373;
    wire _5375;
    wire _5370;
    wire _5372;
    wire _5376;
    wire _5379;
    wire [7:0] _5380;
    wire [7:0] _5381;
    wire [7:0] _242;
    reg [7:0] _5369;
    wire _5392;
    wire _5393;
    wire [4:0] _5388;
    wire _5390;
    wire _5385;
    wire _5387;
    wire _5391;
    wire _5394;
    wire [7:0] _5395;
    wire [7:0] _5396;
    wire [7:0] _243;
    reg [7:0] _5384;
    wire _5407;
    wire _5408;
    wire [4:0] _5403;
    wire _5405;
    wire _5400;
    wire _5402;
    wire _5406;
    wire _5409;
    wire [7:0] _5410;
    wire [7:0] _5411;
    wire [7:0] _244;
    reg [7:0] _5399;
    wire [31:0] _5572;
    wire [30:0] _5565;
    wire [31:0] _5567;
    wire _5558;
    wire _5559;
    wire [31:0] _5561;
    wire [30:0] _5555;
    wire [31:0] _5557;
    wire [31:0] _5562;
    wire _5419;
    wire _5420;
    wire [4:0] _5415;
    wire _5417;
    wire _5412;
    wire _5414;
    wire _5418;
    wire _5421;
    wire [7:0] _5422;
    wire [7:0] _5423;
    wire [7:0] _245;
    reg [7:0] _4515;
    wire [5:0] _4516;
    wire [5:0] _5551;
    wire _5552;
    wire _5553;
    wire [9:0] _5546;
    wire _5548;
    wire _5549;
    wire _5431;
    wire _5432;
    wire [4:0] _5427;
    wire _5429;
    wire _5424;
    wire _5426;
    wire _5430;
    wire _5433;
    wire [7:0] _5434;
    wire [7:0] _5435;
    wire [7:0] _246;
    reg [7:0] _2015;
    wire _3748;
    wire _5545;
    wire _5550;
    wire _5554;
    wire [31:0] _5563;
    wire _1986;
    wire _2007;
    wire [31:0] _5564;
    wire _5446;
    wire _5447;
    wire [4:0] _5442;
    wire _5444;
    wire _5439;
    wire _5441;
    wire _5445;
    wire _5448;
    wire [7:0] _5449;
    wire [7:0] _5450;
    wire [7:0] _247;
    reg [7:0] _5438;
    wire [5:0] _5465;
    wire [5:0] _5460;
    wire [5:0] _5461;
    wire [5:0] _5462;
    wire [5:0] _5463;
    wire [5:0] _5454;
    wire [5:0] _5455;
    wire [5:0] _5456;
    wire [5:0] _5457;
    wire [5:0] _5458;
    wire [5:0] _5464;
    wire [5:0] _5466;
    wire [5:0] _5468;
    wire [5:0] _248;
    reg [5:0] g_left_0;
    wire _2050;
    wire _2051;
    wire _3835;
    wire _3834;
    wire _3836;
    wire _3837;
    wire [31:0] _5568;
    wire _1985;
    wire [31:0] _5569;
    wire [31:0] _5570;
    wire _5479;
    wire _5480;
    wire [4:0] _5475;
    wire _5477;
    wire _5472;
    wire _5474;
    wire _5478;
    wire _5481;
    wire [7:0] _5482;
    wire [7:0] _5483;
    wire [7:0] _249;
    reg [7:0] _5471;
    wire _5494;
    wire _5495;
    wire [4:0] _5490;
    wire _5492;
    wire _5487;
    wire _5489;
    wire _5493;
    wire _5496;
    wire [7:0] _5497;
    wire [7:0] _5498;
    wire [7:0] _250;
    reg [7:0] _5486;
    wire _5509;
    wire _5510;
    wire [4:0] _5505;
    wire _5507;
    wire _5502;
    wire _5504;
    wire _5508;
    wire _5511;
    wire [7:0] _5512;
    wire [7:0] _5513;
    wire [7:0] _251;
    reg [7:0] _5501;
    wire _5524;
    wire _5525;
    wire [4:0] _5520;
    wire _5522;
    wire _5517;
    wire _5519;
    wire _5523;
    wire _5526;
    wire [7:0] _5527;
    wire [7:0] _5528;
    wire [7:0] _252;
    reg [7:0] _5516;
    wire [31:0] _5538;
    wire _5535;
    wire _5536;
    wire [31:0] _5539;
    wire [30:0] _5532;
    wire [31:0] _5534;
    wire [31:0] _5540;
    wire [30:0] _5529;
    wire [31:0] _5531;
    wire [31:0] _5541;
    wire [31:0] _5542;
    wire [31:0] _5543;
    wire [31:0] _5544;
    wire [31:0] _5571;
    wire [31:0] _5573;
    wire [31:0] _5575;
    wire [31:0] _253;
    reg [31:0] g_crc_0;
    wire _3841;
    wire _3843;
    wire _4354;
    wire _4355;
    wire _5576;
    wire _5577;
    wire _5579;
    wire _5581;
    wire _254;
    reg g_last_0;
    wire _3390;
    wire _3387;
    wire _3391;
    wire _5583;
    wire _5584;
    wire _5585;
    wire _5587;
    wire _255;
    reg g_prev_0;
    wire _2090;
    wire _2087;
    wire _2091;
    wire _3392;
    wire _3393;
    wire _3394;
    wire [15:0] _5598;
    wire [15:0] _5589;
    wire [15:0] _5590;
    wire [15:0] _5591;
    wire [15:0] _5592;
    wire [15:0] _5593;
    wire [15:0] _5599;
    wire [15:0] _5601;
    wire [15:0] _256;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _2045;
    wire _2052;
    wire [2:0] _5618;
    wire [2:0] _5619;
    wire [2:0] _5637;
    wire [2:0] _5639;
    wire [2:0] _257;
    reg [2:0] g_run_0;
    wire _1983;
    wire _5647;
    wire _5648;
    wire [4:0] _5643;
    wire _5645;
    wire _5640;
    wire _5642;
    wire _5646;
    wire _5649;
    wire [7:0] _5650;
    wire [7:0] _5651;
    wire [7:0] _258;
    reg [7:0] _1974;
    wire [1:0] _1975;
    wire _1977;
    wire _1978;
    wire _1984;
    wire _3276;
    wire _3277;
    wire _3280;
    wire _1967;
    wire _1968;
    reg _1964;
    wire _1965;
    wire _1957;
    wire _1956;
    wire _1955;
    wire _1954;
    wire _1953;
    wire _1952;
    wire _1951;
    wire _1950;
    wire [2:0] _1949;
    reg _1958;
    reg _1961;
    wire _1966;
    wire _1948;
    wire _1969;
    wire _5659;
    wire _5660;
    wire [4:0] _5655;
    wire _5657;
    wire _5652;
    wire _5654;
    wire _5658;
    wire _5661;
    wire [7:0] _5662;
    wire [7:0] _5663;
    wire [7:0] _259;
    reg [7:0] _1907;
    wire _5671;
    wire _5672;
    wire [4:0] _5667;
    wire _5669;
    wire _5664;
    wire _5666;
    wire _5670;
    wire _5673;
    wire [7:0] _5674;
    wire [7:0] _5675;
    wire [7:0] _260;
    reg [7:0] _1904;
    wire [15:0] _1908;
    wire [14:0] _1938;
    wire [15:0] _1939;
    reg [15:0] _1942;
    wire _2040;
    wire _2038;
    wire _2041;
    wire _2042;
    wire _2043;
    wire _2035;
    wire _2034;
    wire _2036;
    wire _2044;
    wire _3281;
    wire _3287;
    wire _5676;
    wire _5677;
    wire _5678;
    wire _5682;
    wire _4576;
    wire _5684;
    wire _4589;
    wire _4587;
    wire _4590;
    wire _4591;
    wire _5686;
    wire _261;
    reg _1508;
    wire _5688;
    wire _262;
    wire _2030;
    wire _5696;
    wire _5697;
    wire [4:0] _5692;
    wire _5694;
    wire _5689;
    wire _5691;
    wire _5695;
    wire _5698;
    wire [7:0] _5699;
    wire [7:0] _5700;
    wire [7:0] _263;
    reg [7:0] _1488;
    wire _1489;
    wire _2031;
    wire _2032;
    wire _2033;
    wire _4398;
    wire _682;
    wire _4397;
    wire _4399;
    wire _4400;
    wire _4402;
    wire [15:0] _5710;
    wire [15:0] _5712;
    wire [15:0] _264;
    reg [15:0] _1900;
    wire _1914;
    wire _1915;
    wire _1897;
    wire _1916;
    wire _1933;
    wire _1935;
    wire _1944;
    wire [1:0] _1891;
    wire _1893;
    wire _1894;
    wire _1895;
    wire _1889;
    reg _1886;
    wire _1879;
    wire _1878;
    wire _1877;
    wire _1876;
    wire _1875;
    wire _1874;
    wire _1873;
    wire _1872;
    wire _5720;
    wire _5721;
    wire [4:0] _5716;
    wire _5718;
    wire _5713;
    wire _5715;
    wire _5719;
    wire _5722;
    wire [7:0] _5723;
    wire [7:0] _5724;
    wire [7:0] _265;
    reg [7:0] _1870;
    wire [2:0] _1871;
    reg _1880;
    reg _1883;
    wire _1887;
    wire _1888;
    wire _1890;
    wire _1896;
    wire _1947;
    wire _1867;
    wire _1970;
    wire _5732;
    wire _5733;
    wire [4:0] _5728;
    wire _5730;
    wire _5725;
    wire _5727;
    wire _5731;
    wire _5734;
    wire [7:0] _5735;
    wire [7:0] _5736;
    wire [7:0] _266;
    reg [7:0] _1492;
    wire _1493;
    wire _1503;
    wire _1866;
    wire _1971;
    wire [1:0] _5798;
    wire _2028;
    wire [1:0] _5800;
    wire _5452;
    wire [1:0] _5807;
    wire _3364;
    wire [1:0] _5814;
    wire _3132;
    wire _3133;
    wire [1:0] _5816;
    wire [1:0] _267;
    reg [1:0] g_mode;
    wire _1501;
    wire _1504;
    wire [1:0] _5817;
    wire [1:0] _268;
    wire _5825;
    wire _5826;
    wire [4:0] _5821;
    wire _5823;
    wire _5818;
    wire _5820;
    wire _5824;
    wire _5827;
    wire [7:0] _5828;
    wire _3570;
    wire _3571;
    wire [7:0] _5829;
    wire [7:0] _269;
    reg [7:0] _1418;
    wire _1419;
    wire _3326;
    wire _3327;
    wire _3329;
    wire _3331;
    wire _3335;
    wire _3336;
    wire _3339;
    wire [1:0] _5843;
    wire [1:0] _5895;
    wire _1796;
    wire [1:0] _5897;
    wire _4921;
    wire [1:0] _5904;
    wire _3325;
    wire [1:0] _5911;
    wire [2:0] _2228;
    wire [2:0] _2227;
    wire [2:0] _2226;
    wire [2:0] _2225;
    reg [2:0] _2229;
    wire _2221;
    wire _2220;
    wire _2219;
    wire _2218;
    reg _2222;
    wire _5830;
    wire _5831;
    wire [2:0] _5833;
    wire [2:0] _270;
    wire _3090;
    wire _3091;
    wire [1:0] _5913;
    wire [1:0] _271;
    reg [1:0] g_mode_0;
    wire _1429;
    wire _1634;
    wire _1739;
    wire _1754;
    wire _1775;
    wire _1788;
    wire _1794;
    wire _1838;
    wire _3083;
    wire _4042;
    wire [5:0] _5916;
    wire _5915;
    wire [5:0] _5917;
    wire [5:0] _5918;
    wire [5:0] _272;
    reg [5:0] _1249;
    wire _3084;
    wire _4043;
    wire _273;
    wire _4078;
    wire _4080;
    wire _5919;
    wire [5:0] _5925;
    reg [5:0] _5928;
    wire [5:0] _274;
    wire _651;
    wire [7:0] _5930;
    wire [1:0] _3252;
    wire [1:0] _3250;
    wire [1:0] _3249;
    wire [1:0] _3248;
    wire [1:0] _3247;
    reg [1:0] _3251;
    wire [1:0] _3253;
    reg [7:0] _5942;
    wire [7:0] _5943;
    wire [7:0] _275;
    reg [7:0] _644;
    wire _645;
    wire [7:0] _5954;
    wire [7:0] _5953;
    wire [7:0] _5952;
    wire [1:0] _5949;
    wire [111:0] _767;
    wire [1:0] _5947;
    wire [111:0] _761;
    wire [1:0] _5946;
    wire [1:0] _5945;
    wire [1:0] _5944;
    reg [1:0] _5948;
    wire [1:0] _5950;
    reg [7:0] _5955;
    wire [7:0] _5956;
    wire [7:0] _276;
    reg [7:0] _639;
    wire _641;
    wire [3:0] _872;
    reg _873;
    wire _875;
    wire [15:0] _867;
    wire _869;
    wire [15:0] _858;
    wire [16:0] _859;
    wire [16:0] _860;
    reg [16:0] _863;
    wire _864;
    wire _865;
    wire [15:0] _854;
    wire _856;
    wire [2:0] _599;
    wire [2:0] _5971;
    wire _5967;
    wire _5968;
    wire _5965;
    wire _5969;
    wire [2:0] _5972;
    wire _5962;
    wire _5963;
    wire _5961;
    wire _5964;
    wire [2:0] _5974;
    wire _5958;
    wire [2:0] _5960;
    wire _5957;
    wire [2:0] _5975;
    wire [2:0] _277;
    reg [2:0] _595;
    wire _597;
    wire [2:0] _600;
    wire _590;
    wire _591;
    wire _589;
    wire _592;
    wire [2:0] _602;
    wire _586;
    wire _587;
    wire [2:0] _603;
    wire _838;
    wire [2:0] _840;
    wire [2:0] _578;
    wire [2:0] _5990;
    wire _5986;
    wire _5987;
    wire _5984;
    wire _5988;
    wire [2:0] _5991;
    wire _5981;
    wire _5982;
    wire _5980;
    wire _5983;
    wire [2:0] _5993;
    wire _5977;
    wire [2:0] _5979;
    wire _5976;
    wire [2:0] _5994;
    wire [2:0] _278;
    reg [2:0] _574;
    wire _576;
    wire [2:0] _579;
    wire _569;
    wire _570;
    wire _568;
    wire _571;
    wire [2:0] _581;
    wire _565;
    wire _566;
    wire [2:0] _582;
    wire _835;
    wire [2:0] _837;
    wire _841;
    wire [2:0] _842;
    wire [2:0] _555;
    wire [2:0] _6009;
    wire _6005;
    wire _6006;
    wire _6003;
    wire _6007;
    wire [2:0] _6010;
    wire _6000;
    wire _6001;
    wire _5999;
    wire _6002;
    wire [2:0] _6012;
    wire _5996;
    wire [2:0] _5998;
    wire _5995;
    wire [2:0] _6013;
    wire [2:0] _279;
    reg [2:0] _551;
    wire _553;
    wire [2:0] _556;
    wire _546;
    wire _547;
    wire _545;
    wire _548;
    wire [2:0] _558;
    wire _542;
    wire _543;
    wire [2:0] _559;
    wire _830;
    wire [2:0] _832;
    wire [2:0] _534;
    wire [2:0] _6028;
    wire _6024;
    wire _6025;
    wire _6022;
    wire _6026;
    wire [2:0] _6029;
    wire _6019;
    wire _6020;
    wire _6018;
    wire _6021;
    wire [2:0] _6031;
    wire _6015;
    wire [2:0] _6017;
    wire _6014;
    wire [2:0] _6032;
    wire [2:0] _280;
    reg [2:0] _530;
    wire _532;
    wire [2:0] _535;
    wire _525;
    wire _526;
    wire _524;
    wire _527;
    wire [2:0] _537;
    wire _521;
    wire _522;
    wire [2:0] _538;
    wire _827;
    wire [2:0] _829;
    wire _833;
    wire [2:0] _834;
    wire _843;
    wire [2:0] _844;
    wire [2:0] _509;
    wire [2:0] _6047;
    wire _6043;
    wire _6044;
    wire _6041;
    wire _6045;
    wire [2:0] _6048;
    wire _6038;
    wire _6039;
    wire _6037;
    wire _6040;
    wire [2:0] _6050;
    wire _6034;
    wire [2:0] _6036;
    wire _6033;
    wire [2:0] _6051;
    wire [2:0] _281;
    reg [2:0] _505;
    wire _507;
    wire [2:0] _510;
    wire _500;
    wire _501;
    wire _499;
    wire _502;
    wire [2:0] _512;
    wire _496;
    wire _497;
    wire [2:0] _513;
    wire _820;
    wire [2:0] _822;
    wire [2:0] _488;
    wire [2:0] _6066;
    wire _6062;
    wire _6063;
    wire _6060;
    wire _6064;
    wire [2:0] _6067;
    wire _6057;
    wire _6058;
    wire _6056;
    wire _6059;
    wire [2:0] _6069;
    wire _6053;
    wire [2:0] _6055;
    wire _6052;
    wire [2:0] _6070;
    wire [2:0] _282;
    reg [2:0] _484;
    wire _486;
    wire [2:0] _489;
    wire _479;
    wire _480;
    wire _478;
    wire _481;
    wire [2:0] _491;
    wire _475;
    wire _476;
    wire [2:0] _492;
    wire _817;
    wire [2:0] _819;
    wire _823;
    wire [2:0] _824;
    wire [2:0] _465;
    wire [2:0] _6085;
    wire _6081;
    wire _6082;
    wire _6079;
    wire _6083;
    wire [2:0] _6086;
    wire _6076;
    wire _6077;
    wire _6075;
    wire _6078;
    wire [2:0] _6088;
    wire _6072;
    wire [2:0] _6074;
    wire _6071;
    wire [2:0] _6089;
    wire [2:0] _283;
    reg [2:0] _461;
    wire _463;
    wire [2:0] _466;
    wire _456;
    wire _457;
    wire _455;
    wire _458;
    wire [2:0] _468;
    wire _452;
    wire _453;
    wire [2:0] _469;
    wire _812;
    wire [2:0] _814;
    wire [2:0] _444;
    wire [2:0] _6104;
    wire _6100;
    wire _6101;
    wire _6098;
    wire _6102;
    wire [2:0] _6105;
    wire _6095;
    wire _6096;
    wire _6094;
    wire _6097;
    wire [2:0] _6107;
    wire _6091;
    wire [2:0] _6093;
    wire _6090;
    wire [2:0] _6108;
    wire [2:0] _284;
    reg [2:0] _440;
    wire _442;
    wire [2:0] _445;
    wire _435;
    wire _436;
    wire _434;
    wire _437;
    wire [2:0] _447;
    wire _431;
    wire _432;
    wire [2:0] _448;
    wire [7:0] _808;
    wire _809;
    wire [2:0] _811;
    wire _815;
    wire [2:0] _816;
    wire _825;
    wire [2:0] _826;
    wire _845;
    wire [2:0] _846;
    wire [16:0] _847;
    wire _6111;
    wire [127:0] _6112;
    wire _6109;
    wire [127:0] _6113;
    wire [127:0] _285;
    reg [127:0] _353;
    wire _420;
    wire _421;
    wire [127:0] _422;
    wire _6116;
    wire [127:0] _6117;
    wire _6114;
    wire [127:0] _6118;
    wire [127:0] _286;
    reg [127:0] _350;
    wire _416;
    wire _417;
    wire [127:0] _418;
    wire _6121;
    wire [127:0] _6122;
    wire _6119;
    wire [127:0] _6123;
    wire [127:0] _287;
    reg [127:0] _347;
    wire _412;
    wire _413;
    wire [127:0] _414;
    wire _408;
    wire _409;
    wire [127:0] _410;
    wire [511:0] _423;
    wire [111:0] _804;
    wire [15:0] _805;
    wire [16:0] _806;
    wire [16:0] _848;
    reg [16:0] _851;
    wire [16:0] _803;
    wire _852;
    wire _853;
    wire _857;
    wire _866;
    wire [15:0] _6151;
    wire _6147;
    wire _6148;
    wire _6149;
    wire [15:0] _6152;
    wire _6131;
    wire _6132;
    wire [15:0] _6154;
    wire [15:0] _6156;
    wire [15:0] _288;
    reg [15:0] _396;
    wire [15:0] _6168;
    wire _6164;
    wire _6165;
    wire [8:0] _6143;
    wire _6144;
    wire [5:0] _6141;
    wire [5:0] _6140;
    wire _6142;
    wire [8:0] _6135;
    wire [8:0] _6157;
    wire [8:0] _6158;
    wire [8:0] _6160;
    wire [8:0] _289;
    reg [8:0] _6136;
    wire [2:0] _6137;
    wire _6139;
    wire [1:0] _6133;
    reg _6145;
    wire _6166;
    wire [15:0] _6169;
    wire _6161;
    wire _6162;
    wire [15:0] _6171;
    wire [15:0] _6173;
    wire [15:0] _290;
    reg [15:0] _393;
    wire [1:0] _799;
    reg [15:0] _800;
    wire _802;
    wire _870;
    reg [7:0] _378;
    wire [7:0] f_chg_now;
    wire _6175;
    wire [7:0] _6177;
    wire _6174;
    wire [7:0] _6178;
    wire [7:0] _6180;
    wire [7:0] _291;
    reg [7:0] _375;
    wire [7:0] f_changed_all;
    wire [7:0] _793;
    wire _795;
    wire _796;
    wire [7:0] f_chgmask1;
    wire _792;
    wire _797;
    wire [7:0] _786;
    wire [7:0] _784;
    wire [7:0] _293;
    reg [7:0] _359;
    reg [7:0] _362;
    wire [7:0] _785;
    wire [7:0] _787;
    wire _789;
    wire [111:0] _755;
    wire f_valid1;
    wire _790;
    wire _798;
    wire _871;
    wire _876;
    wire _915;
    wire _916;
    wire _920;
    wire f_fire1;
    wire [1:0] _1064;
    wire [1:0] f_winner;
    reg [2:0] _6128;
    wire [2:0] _6130;
    wire _6181;
    wire _2189;
    wire f_in_fetch;
    wire _2190;
    wire _2191;
    wire _6182;
    wire [15:0] _6191;
    wire [15:0] _6193;
    wire [15:0] _294;
    reg [15:0] _390;
    wire [1:0] _2400;
    reg [15:0] _2401;
    wire [15:0] _2399;
    wire _2402;
    wire [63:0] _750;
    wire _2397;
    wire _2395;
    wire _2396;
    wire _2398;
    wire _2403;
    wire _2408;
    wire _2430;
    wire f_viol_now;
    wire [2:0] _6199;
    wire [2:0] _6202;
    wire _6195;
    wire [2:0] _6203;
    wire _6194;
    wire [2:0] _6206;
    wire [2:0] _6208;
    wire [2:0] _295;
    reg [2:0] f_beat;
    wire _6211;
    wire [127:0] _6212;
    wire _6209;
    wire [127:0] _6213;
    wire [127:0] _296;
    reg [127:0] _344;
    wire [511:0] _354;
    wire [111:0] _355;
    wire f_valid0;
    wire _369;
    wire _386;
    wire _635;
    wire _695;
    wire _739;
    wire f_in_eval;
    wire _740;
    wire _749;
    wire f_fire0;
    wire _1150;
    wire _1151;
    wire _1246;
    wire [1:0] _6478;
    wire _6463;
    wire [1:0] _6465;
    wire _6461;
    wire [1:0] _6479;
    wire _6460;
    wire [1:0] _6482;
    wire _6216;
    wire _6215;
    wire _6217;
    wire _6218;
    wire _297;
    reg _2187;
    wire [1:0] _6484;
    wire [5:0] _6221;
    wire [3:0] _6219;
    wire _6220;
    wire [5:0] _6222;
    wire [5:0] _6223;
    wire [5:0] _298;
    reg [5:0] _2180;
    wire [6:0] _2181;
    wire _2182;
    wire [5:0] _6226;
    wire _6225;
    wire [5:0] _6227;
    wire [5:0] _6228;
    wire [5:0] _299;
    reg [5:0] _2175;
    wire gnd;
    wire [6:0] _2176;
    wire _2177;
    wire _2183;
    wire [7:0] _6235;
    wire [7:0] _6236;
    wire [7:0] _300;
    reg [7:0] _6231;
    wire [7:0] _6243;
    wire [7:0] _6244;
    wire [7:0] _301;
    reg [7:0] _6239;
    wire [7:0] _6251;
    wire [7:0] _6252;
    wire [7:0] _302;
    reg [7:0] _6247;
    wire [7:0] _6259;
    wire [7:0] _6260;
    wire [7:0] _303;
    reg [7:0] _6255;
    wire [31:0] _6449;
    wire [31:0] _6447;
    wire [31:0] _6375;
    wire [30:0] _6373;
    wire [31:0] _6374;
    wire [31:0] _6376;
    wire [30:0] _6370;
    wire [31:0] _6371;
    wire [30:0] _6363;
    wire [31:0] _6364;
    wire [31:0] _6366;
    wire [30:0] _6360;
    wire [31:0] _6361;
    wire [30:0] _6353;
    wire [31:0] _6354;
    wire [31:0] _6356;
    wire [30:0] _6350;
    wire [31:0] _6351;
    wire [30:0] _6343;
    wire [31:0] _6344;
    wire [31:0] _6346;
    wire [30:0] _6340;
    wire [31:0] _6341;
    wire [30:0] _6333;
    wire [31:0] _6334;
    wire [31:0] _6336;
    wire [30:0] _6330;
    wire [31:0] _6331;
    wire [30:0] _6323;
    wire [31:0] _6324;
    wire [31:0] _6326;
    wire [30:0] _6320;
    wire [31:0] _6321;
    wire [30:0] _6313;
    wire [31:0] _6314;
    wire [31:0] _6316;
    wire [30:0] _6310;
    wire [31:0] _6311;
    wire [30:0] _6303;
    wire [31:0] _6304;
    wire [31:0] _6306;
    wire [30:0] _6300;
    wire [31:0] _6301;
    wire [7:0] _6294;
    wire [7:0] _6293;
    wire [7:0] _6292;
    wire [7:0] _6291;
    wire [7:0] _6290;
    wire [7:0] _6289;
    wire [7:0] _6288;
    wire [7:0] _6287;
    wire [7:0] _6286;
    wire [7:0] _6285;
    wire [7:0] _6284;
    wire [7:0] _6283;
    wire [7:0] _6282;
    wire [7:0] _6281;
    wire [7:0] _6280;
    wire [127:0] _305;
    wire [7:0] _6279;
    wire [12:0] _6276;
    wire [12:0] _6277;
    wire [3:0] _6278;
    reg [7:0] _6295;
    wire [31:0] _6296;
    wire _6273;
    wire _6274;
    wire [31:0] _6378;
    wire [31:0] _6271;
    wire [31:0] _6379;
    wire [31:0] _306;
    reg [31:0] _6269;
    wire [31:0] _6297;
    wire _6298;
    wire [31:0] _6307;
    wire _6308;
    wire [31:0] _6317;
    wire _6318;
    wire [31:0] _6327;
    wire _6328;
    wire [31:0] _6337;
    wire _6338;
    wire [31:0] _6347;
    wire _6348;
    wire [31:0] _6357;
    wire _6358;
    wire [31:0] _6367;
    wire _6368;
    wire [31:0] _6377;
    wire [31:0] _6448;
    wire f_sw_match;
    wire _6451;
    wire _6453;
    wire _1404;
    wire _1403;
    wire f_store_we;
    wire _6441;
    wire _6442;
    wire _6444;
    wire _6446;
    wire [6:0] _1466;
    wire _6393;
    wire [6:0] _6386;
    wire [6:0] _6387;
    wire [6:0] _6388;
    wire [6:0] _307;
    reg [6:0] _6382;
    wire _6391;
    wire _6394;
    wire [6:0] _6396;
    wire [6:0] _6397;
    wire [6:0] _308;
    reg [6:0] _1467;
    wire [12:0] _1469;
    wire [12:0] _6401;
    wire [12:0] _6399;
    wire [12:0] _6402;
    wire [12:0] _309;
    reg [12:0] f_sw_cnt;
    wire f_sw_last;
    wire _6437;
    wire [3:0] _6384;
    wire [3:0] _6383;
    wire _6385;
    wire _6405;
    wire _6406;
    wire _310;
    reg _3429;
    wire _6389;
    wire [3:0] _6232;
    wire _6234;
    wire _6409;
    wire [3:0] _6241;
    wire [3:0] _6240;
    wire _6242;
    wire _6411;
    wire [3:0] _6249;
    wire [3:0] _6248;
    wire _6250;
    wire _6413;
    wire [3:0] _6257;
    wire [3:0] _6256;
    wire _6258;
    wire _6415;
    wire _3307;
    wire _3304;
    wire _3305;
    wire _3302;
    wire _3303;
    wire _3306;
    wire _3308;
    wire _6416;
    wire _311;
    reg _6431;
    wire [3:0] _2147;
    wire [3:0] _2146;
    wire _2148;
    wire _6419;
    wire _1626;
    wire _1627;
    wire _6420;
    wire _312;
    reg _1402;
    wire _6428;
    wire _6432;
    wire _6433;
    wire _6434;
    wire _6439;
    wire _6265;
    wire _6423;
    wire _6422;
    wire _6424;
    wire _6425;
    wire _313;
    reg _6263;
    wire _6264;
    wire _6266;
    wire _6427;
    wire _6440;
    wire _314;
    reg f_sweeping;
    wire _6454;
    wire _315;
    reg f_image_valid;
    wire _6457;
    wire [3:0] _3221;
    wire _6456;
    wire _6458;
    wire _3217;
    wire _3218;
    wire _3214;
    wire _3215;
    wire _3212;
    wire _1298;
    wire _1293;
    wire _1299;
    wire _3213;
    wire _3216;
    wire _3219;
    wire _6459;
    wire _316;
    reg _2168;
    wire _2172;
    wire _2184;
    wire [1:0] _6486;
    wire [1:0] _317;
    reg [1:0] _339;
    wire _1366;
    wire _2390;
    wire _318;
    wire [7:0] _6550;
    wire [3:0] _6547;
    reg [7:0] _6568;
    wire _6546;
    wire [7:0] _6585;
    wire [12:0] _6505;
    wire [15:0] _6507;
    wire [15:0] _6504;
    wire [2:0] _6499;
    wire _6501;
    wire _6498;
    wire _6502;
    wire [15:0] _6508;
    wire [7:0] _6494;
    wire [15:0] _6495;
    wire [7:0] _6491;
    wire [15:0] _6492;
    wire _6490;
    wire [15:0] _6493;
    wire _6488;
    wire [15:0] _6496;
    wire [15:0] _6509;
    wire [15:0] _6510;
    wire [15:0] _319;
    reg [15:0] _1386;
    wire _6545;
    wire [7:0] _6602;
    wire [2:0] _1300;
    reg [7:0] _6626;
    wire _321;
    reg _1312;
    reg _1315;
    wire [6:0] _6511;
    wire [6:0] _6512;
    wire [6:0] _322;
    reg [6:0] _1309;
    wire [7:0] _1316;
    wire _6518;
    wire [7:0] _6519;
    wire [7:0] _6520;
    wire [7:0] _6522;
    wire [7:0] _323;
    reg [7:0] _1296;
    wire _1297;
    wire [1:0] _6527;
    wire _6524;
    wire _6525;
    wire [1:0] _6528;
    wire _1286;
    wire _1287;
    wire [1:0] _6529;
    wire [1:0] _6531;
    wire [1:0] _324;
    reg [1:0] _1290;
    wire _1292;
    wire _6543;
    wire [7:0] _6627;
    wire [6:0] _6540;
    wire [7:0] _6542;
    wire [2:0] _6533;
    wire _1280;
    wire _1276;
    wire _1281;
    wire [2:0] _6534;
    wire [2:0] _6536;
    wire [2:0] _325;
    reg [2:0] _1284;
    wire _3412;
    wire [7:0] _6628;
    reg _1279;
    wire _327;
    reg _1272;
    reg _1275;
    wire _3405;
    wire _3406;
    wire _3407;
    wire [7:0] _6629;
    wire _6515;
    reg _6514;
    wire _6516;
    wire [7:0] _6633;
    wire [7:0] _328;
    reg [7:0] _6539;
    wire _6634;
    wire vdd;
    wire _330;
    wire _332;
    wire _334;
    reg _1266;
    reg _1268;
    wire _1269;
    wire _6635;
    assign _1356 = _56[11:0];
    assign _1353 = _1346 < _1343;
    assign _1354 = _1328 & _1353;
    assign _1355 = _1354 ? _1343 : _1346;
    assign _1357 = _1355 < _1356;
    assign _1358 = _1357 ? _1356 : _1355;
    assign _1359 = _1339 ? _1355 : _1358;
    assign _1345 = 12'b000000000000;
    assign _1143 = 12'b111111111111;
    assign _1140 = _1138[11:0];
    assign _1137 = 13'b0000000000000;
    assign _1134 = 10'b0000000000;
    assign _1135 = { _1134,
                     _1131 };
    assign _1136 = _1127 - _1135;
    assign _1130 = 3'b000;
    always @* begin
        case (f_winner)
        0:
            _1110 <= _709;
        1:
            _1110 <= _885;
        2:
            _1110 <= _1023;
        default:
            _1110 <= _1109;
        endcase
    end
    assign _1 = _1110;
    always @(posedge _332) begin
        if (_330)
            _1131 <= _1130;
        else
            _1131 <= _1;
    end
    assign _1132 = { _1134,
                     _1131 };
    assign _1117 = 13'b1111111111111;
    assign _1116 = _1114[12:0];
    assign _1111 = 16'b0001111111111111;
    assign _1115 = _1111 < _1114;
    assign _1118 = _1115 ? _1117 : _1116;
    assign _2 = _1118;
    always @(posedge _332) begin
        if (_330)
            _1127 <= _1137;
        else
            _1127 <= _2;
    end
    assign _1133 = _1127 < _1132;
    assign _1138 = _1133 ? _1137 : _1136;
    assign _1124 = 13'b0111111111111;
    assign _1139 = _1124 < _1138;
    assign _1142 = _1139 ? _1143 : _1140;
    assign _1122 = 1'b0;
    assign _1119 = 16'b1111111111111111;
    assign _1120 = _1114 == _1119;
    assign _3 = _1120;
    always @(posedge _332) begin
        if (_330)
            _1123 <= _1122;
        else
            _1123 <= _3;
    end
    assign _1144 = _1123 ? _1143 : _1142;
    assign _4 = _1144;
    always @(posedge _332) begin
        if (_330)
            _1346 <= _1345;
        else
            _1346 <= _4;
    end
    assign _1147 = _1114[11:0];
    always @* begin
        case (f_winner)
        0:
            _1113 <= _387;
        1:
            _1113 <= _799;
        2:
            _1113 <= _937;
        default:
            _1113 <= _1112;
        endcase
    end
    always @* begin
        case (_1113)
        0:
            _1114 <= _390;
        1:
            _1114 <= _393;
        2:
            _1114 <= _396;
        default:
            _1114 <= _396;
        endcase
    end
    assign _1145 = 16'b0000111111111111;
    assign _1146 = _1145 < _1114;
    assign _1149 = _1146 ? _1143 : _1147;
    assign _5 = _1149;
    always @(posedge _332) begin
        if (_330)
            _1343 <= _1345;
        else
            _1343 <= _5;
    end
    assign _1347 = _1343 < _1346;
    assign _1348 = _1328 & _1347;
    assign _1349 = _1348 ? _1343 : _1346;
    assign _1340 = _56[23:12];
    assign _1350 = _1340 < _1349;
    assign _1351 = _1350 ? _1340 : _1349;
    assign _1338 = 8'b00000000;
    assign _1339 = _1323 == _1338;
    assign _1352 = _1339 ? _1349 : _1351;
    assign _1336 = 8'b11111111;
    assign _1335 = _1333[7:0];
    assign _1330 = 2'b10;
    assign _1329 = 2'b01;
    assign _1263 = _1259 == _1262;
    assign _1255 = _1251 & _1254;
    assign _1264 = _1255 & _1263;
    assign _6 = _1264;
    always @(posedge _332) begin
        if (_330)
            _1328 <= _1122;
        else
            _1328 <= _6;
    end
    assign _1331 = _1328 ? _1330 : _1329;
    assign _1325 = 7'b0000000;
    assign _1332 = { _1325,
                     _1331 };
    assign _1323 = _56[31:24];
    assign _1324 = { gnd,
                     _1323 };
    assign _1333 = _1324 + _1332;
    assign _1334 = _1333[8:8];
    assign _1337 = _1334 ? _1336 : _1335;
    assign _1360 = { _1337,
                     _1352,
                     _1359 };
    assign _1305 = 32'b00000000000000000000000000000000;
    assign _1317 = _1306[31:8];
    assign _1318 = { _1316,
                     _1317 };
    assign _1319 = _1303 ? _1318 : _1306;
    assign _7 = _1319;
    always @(posedge _332) begin
        if (_330)
            _1306 <= _1305;
        else
            _1306 <= _7;
    end
    assign _1361 = _1322 ? _1360 : _1306;
    assign _1377 = _1322 | f_host_cov_we;
    assign _1375 = ~ f_sweeping;
    assign _1370 = ~ _1254;
    assign _1368 = ~ _1322;
    assign _1367 = _1364 & _1366;
    assign _1369 = _1367 & _1368;
    assign _1371 = _1369 & _1370;
    assign f_host_cov_we = _1371 & _1375;
    assign _1379 = ~ f_host_cov_we;
    assign _1378 = ~ _1322;
    assign _1380 = _1378 & _1379;
    assign _11 = _1262;
    always @(posedge _332) begin
        if (_330)
            _1398 <= _1338;
        else
            _1398 <= _11;
    end
    assign _1390 = _1386[9:2];
    assign _1391 = _1389 ? _1390 : _1383;
    assign _1392 = _1303 ? _1391 : _1383;
    assign _12 = _1392;
    always @(posedge _332) begin
        if (_330)
            _1383 <= _1338;
        else
            _1383 <= _12;
    end
    assign _1393 = _1386[9:2];
    assign _1394 = _1364 ? _1383 : _1393;
    assign _1395 = _1254 ? _1262 : _1394;
    assign _1399 = _1322 ? _1398 : _1395;
    assign _1621 = _1613 & _1611;
    assign _1620 = _1613 & _1609;
    assign _1619 = _1613 & _1607;
    assign _1618 = _1613 & _1605;
    assign _1617 = _1613 & _1602;
    assign _1616 = _1613 & _1599;
    assign _1615 = _1613 & _1595;
    assign _1613 = ~ _1586;
    assign _1614 = _1613 & _1591;
    assign _1611 = _1604 & _1601;
    assign _1612 = _1586 & _1611;
    assign _1609 = _1604 & _1598;
    assign _1610 = _1586 & _1609;
    assign _1607 = _1604 & _1594;
    assign _1608 = _1586 & _1607;
    assign _1604 = ~ _1587;
    assign _1605 = _1604 & _1590;
    assign _1606 = _1586 & _1605;
    assign _1601 = _1597 & _1593;
    assign _1602 = _1587 & _1601;
    assign _1603 = _1586 & _1602;
    assign _1597 = ~ _1588;
    assign _1598 = _1597 & _1589;
    assign _1599 = _1587 & _1598;
    assign _1600 = _1586 & _1599;
    assign _1593 = ~ _1589;
    assign _1594 = _1588 & _1593;
    assign _1595 = _1587 & _1594;
    assign _1596 = _1586 & _1595;
    assign _1589 = _1585[0:0];
    assign _1588 = _1585[1:1];
    assign _1590 = _1588 & _1589;
    assign _1587 = _1585[2:2];
    assign _1591 = _1587 & _1590;
    assign _1585 = _1584[3:0];
    assign _1586 = _1585[3:3];
    assign _1592 = _1586 & _1591;
    assign _1622 = { _1592,
                     _1596,
                     _1600,
                     _1603,
                     _1606,
                     _1608,
                     _1610,
                     _1612,
                     _1614,
                     _1615,
                     _1616,
                     _1617,
                     _1618,
                     _1619,
                     _1620,
                     _1621 };
    assign _1568 = ~ _1567;
    assign _1569 = f_store_we | _1568;
    assign _1624 = _1569 ? _1119 : _1622;
    assign _1629 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    assign _1631 = _1630[127:8];
    assign _1632 = { _1316,
                     _1631 };
    assign _1633 = _1627 ? _1632 : _1630;
    assign _15 = _1633;
    always @(posedge _332) begin
        if (_330)
            _1630 <= _1629;
        else
            _1630 <= _15;
    end
    assign _1865 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _16 = _1865;
    always @(posedge _332) begin
        if (_330)
            f_pkt_wd0 <= _1338;
        else
            f_pkt_wd0 <= _16;
    end
    assign _2097 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _17 = _2097;
    always @(posedge _332) begin
        if (_330)
            f_pkt_wd1 <= _1338;
        else
            f_pkt_wd1 <= _17;
    end
    assign _2104 = _2100 ? _1316 : _2103;
    assign _18 = _2104;
    always @(posedge _332) begin
        if (_330)
            _2103 <= _1338;
        else
            _2103 <= _18;
    end
    assign _2126 = _2122 ? _2103 : _2125;
    assign _19 = _2126;
    always @(posedge _332) begin
        if (_330)
            _2125 <= _1338;
        else
            _2125 <= _19;
    end
    assign _2127 = f_pkt_g1 ? f_pkt_wd1 : _2125;
    assign _2128 = f_pkt_g0 ? f_pkt_wd0 : _2127;
    assign _2129 = { _2128,
                     _2128 };
    assign _2130 = { _2129,
                     _2129 };
    assign _2131 = { _2130,
                     _2130 };
    assign _2132 = { _2131,
                     _2131 };
    assign _2133 = f_store_we ? _1630 : _2132;
    assign _1566 = f_pkt_gh & _1565;
    assign _1550 = f_pkt_g1 & _1547;
    assign _1481 = f_pkt_g0 & _1478;
    assign _1551 = _1481 | _1550;
    assign _1567 = _1551 | _1566;
    assign _2134 = f_store_we | _1567;
    assign _2139 = ~ _1565;
    assign _2140 = f_pkt_gh & _2139;
    assign _2137 = f_pkt_g1 & f_pkt_tx_req1;
    assign _2136 = f_pkt_g0 & f_pkt_tx_req0;
    assign _2138 = _2136 | _2137;
    assign _2141 = _2138 | _2140;
    assign _2135 = f_fetch_rd | f_sweeping;
    assign _2142 = _2135 | _2141;
    assign _2163 = f_beat[1:0];
    assign _2164 = { _1258,
                     _2163 };
    assign _2161 = f_sw_cnt[11:4];
    assign _2149 = _1386[11:4];
    assign _2150 = _2148 ? _2149 : _2145;
    assign _2151 = _1627 ? _2150 : _2145;
    assign _23 = _2151;
    always @(posedge _332) begin
        if (_330)
            _2145 <= _1338;
        else
            _2145 <= _23;
    end
    assign _1582 = f_pkt_addr0[11:0];
    assign _2152 = f_pkt_addr0[11:0];
    assign _2153 = f_pkt_acc0 ? _2152 : f_pkt_wa0;
    assign _24 = _2153;
    always @(posedge _332) begin
        if (_330)
            f_pkt_wa0 <= _1345;
        else
            f_pkt_wa0 <= _24;
    end
    assign _1583 = f_pkt_tx_req0 ? _1582 : f_pkt_wa0;
    assign _1576 = f_pkt_addr1[11:0];
    assign _2154 = f_pkt_addr1[11:0];
    assign _2155 = f_pkt_acc1 ? _2154 : f_pkt_wa1;
    assign _25 = _2155;
    always @(posedge _332) begin
        if (_330)
            f_pkt_wa1 <= _1345;
        else
            f_pkt_wa1 <= _25;
    end
    assign _1577 = f_pkt_tx_req1 ? _1576 : f_pkt_wa1;
    assign _1578 = f_pkt_g1 ? _1577 : _1572;
    assign _1584 = f_pkt_g0 ? _1583 : _1578;
    assign _2156 = _1584[11:4];
    assign _2157 = f_store_we ? _2145 : _2156;
    assign _2162 = f_sweeping ? _2161 : _2157;
    assign _2165 = f_fetch_rd ? _2164 : _2162;
    assign _2349 = _2258 & _2348;
    assign _2350 = ~ _2349;
    assign _2213 = _750[23:16];
    assign _2211 = _767[86:79];
    assign _2210 = _761[86:79];
    assign _2209 = _755[86:79];
    assign _2208 = _355[86:79];
    always @* begin
        case (f_winner)
        0:
            _2212 <= _2208;
        1:
            _2212 <= _2209;
        2:
            _2212 <= _2210;
        default:
            _2212 <= _2211;
        endcase
    end
    assign _2214 = _2190 ? _2213 : _2212;
    assign _2215 = _2214 & _2205;
    assign _2206 = ~ _2205;
    assign _2207 = f_poe & _2206;
    assign _2216 = _2207 | _2215;
    assign _2250 = _2216 | _2249;
    assign _2251 = _2195 ? _2250 : f_poe;
    assign _2253 = _2187 ? _1338 : _2251;
    assign _2255 = _2184 ? _1338 : _2253;
    assign _27 = _2255;
    always @(posedge _332) begin
        if (_330)
            f_poe <= _1338;
        else
            f_poe <= _27;
    end
    assign _2351 = f_poe & _2350;
    assign _2376 = ~ _2258;
    assign _2346 = f_lane1_out & _2340;
    assign _2345 = ~ f_lane1_out;
    assign _2343 = ~ f_lane0_out;
    assign _2344 = _2343 & _2340;
    assign _2342 = f_lane0_out & _2340;
    assign _2341 = ~ f_lane0_out;
    assign _2340 = f_pout[0:0];
    assign _2339 = _2268[2:0];
    always @* begin
        case (_2339)
        0:
            _2347 <= _2340;
        1:
            _2347 <= f_lane0_out;
        2:
            _2347 <= _2341;
        3:
            _2347 <= _2342;
        4:
            _2347 <= _2344;
        5:
            _2347 <= f_lane1_out;
        6:
            _2347 <= _2345;
        default:
            _2347 <= _2346;
        endcase
    end
    assign _2337 = f_lane1_out & _2331;
    assign _2336 = ~ f_lane1_out;
    assign _2334 = ~ f_lane0_out;
    assign _2335 = _2334 & _2331;
    assign _2333 = f_lane0_out & _2331;
    assign _2332 = ~ f_lane0_out;
    assign _2331 = f_pout[1:1];
    assign _2330 = _2268[5:3];
    always @* begin
        case (_2330)
        0:
            _2338 <= _2331;
        1:
            _2338 <= f_lane0_out;
        2:
            _2338 <= _2332;
        3:
            _2338 <= _2333;
        4:
            _2338 <= _2335;
        5:
            _2338 <= f_lane1_out;
        6:
            _2338 <= _2336;
        default:
            _2338 <= _2337;
        endcase
    end
    assign _2328 = f_lane1_out & _2322;
    assign _2327 = ~ f_lane1_out;
    assign _2325 = ~ f_lane0_out;
    assign _2326 = _2325 & _2322;
    assign _2324 = f_lane0_out & _2322;
    assign _2323 = ~ f_lane0_out;
    assign _2322 = f_pout[2:2];
    assign _2321 = _2268[8:6];
    always @* begin
        case (_2321)
        0:
            _2329 <= _2322;
        1:
            _2329 <= f_lane0_out;
        2:
            _2329 <= _2323;
        3:
            _2329 <= _2324;
        4:
            _2329 <= _2326;
        5:
            _2329 <= f_lane1_out;
        6:
            _2329 <= _2327;
        default:
            _2329 <= _2328;
        endcase
    end
    assign _2319 = f_lane1_out & _2313;
    assign _2318 = ~ f_lane1_out;
    assign _2316 = ~ f_lane0_out;
    assign _2317 = _2316 & _2313;
    assign _2315 = f_lane0_out & _2313;
    assign _2314 = ~ f_lane0_out;
    assign _2313 = f_pout[3:3];
    assign _2312 = _2268[11:9];
    always @* begin
        case (_2312)
        0:
            _2320 <= _2313;
        1:
            _2320 <= f_lane0_out;
        2:
            _2320 <= _2314;
        3:
            _2320 <= _2315;
        4:
            _2320 <= _2317;
        5:
            _2320 <= f_lane1_out;
        6:
            _2320 <= _2318;
        default:
            _2320 <= _2319;
        endcase
    end
    assign _2310 = f_lane1_out & _2304;
    assign _2309 = ~ f_lane1_out;
    assign _2307 = ~ f_lane0_out;
    assign _2308 = _2307 & _2304;
    assign _2306 = f_lane0_out & _2304;
    assign _2305 = ~ f_lane0_out;
    assign _2304 = f_pout[4:4];
    assign _2303 = _2268[14:12];
    always @* begin
        case (_2303)
        0:
            _2311 <= _2304;
        1:
            _2311 <= f_lane0_out;
        2:
            _2311 <= _2305;
        3:
            _2311 <= _2306;
        4:
            _2311 <= _2308;
        5:
            _2311 <= f_lane1_out;
        6:
            _2311 <= _2309;
        default:
            _2311 <= _2310;
        endcase
    end
    assign _2301 = f_lane1_out & _2295;
    assign _2300 = ~ f_lane1_out;
    assign _2298 = ~ f_lane0_out;
    assign _2299 = _2298 & _2295;
    assign _2297 = f_lane0_out & _2295;
    assign _2296 = ~ f_lane0_out;
    assign _2295 = f_pout[5:5];
    assign _2294 = _2268[17:15];
    always @* begin
        case (_2294)
        0:
            _2302 <= _2295;
        1:
            _2302 <= f_lane0_out;
        2:
            _2302 <= _2296;
        3:
            _2302 <= _2297;
        4:
            _2302 <= _2299;
        5:
            _2302 <= f_lane1_out;
        6:
            _2302 <= _2300;
        default:
            _2302 <= _2301;
        endcase
    end
    assign _2292 = f_lane1_out & _2286;
    assign _2291 = ~ f_lane1_out;
    assign _2289 = ~ f_lane0_out;
    assign _2290 = _2289 & _2286;
    assign _2288 = f_lane0_out & _2286;
    assign _2287 = ~ f_lane0_out;
    assign _2286 = f_pout[6:6];
    assign _2285 = _2268[20:18];
    always @* begin
        case (_2285)
        0:
            _2293 <= _2286;
        1:
            _2293 <= f_lane0_out;
        2:
            _2293 <= _2287;
        3:
            _2293 <= _2288;
        4:
            _2293 <= _2290;
        5:
            _2293 <= f_lane1_out;
        6:
            _2293 <= _2291;
        default:
            _2293 <= _2292;
        endcase
    end
    assign _2283 = f_lane1_out & _2273;
    assign _2282 = ~ f_lane1_out;
    assign _2278 = ~ f_lane0_out;
    assign _2279 = _2278 & _2273;
    assign _2277 = f_lane0_out & _2273;
    assign _2276 = ~ f_lane0_out;
    assign _2368 = { _2366,
                     _2365 };
    assign _2365 = _644[0:0];
    assign _2366 = { _2365,
                     _2365 };
    assign _2367 = { _2366,
                     _2366 };
    assign _2369 = { _2367,
                     _2368 };
    assign _2370 = { _2369,
                     _2365 };
    assign _2371 = _2370 & _2249;
    assign _2247 = _2243 & _2241;
    assign _2246 = _2243 & _2239;
    assign _2245 = _2243 & _2236;
    assign _2243 = ~ _2230;
    assign _2244 = _2243 & _2233;
    assign _2241 = _2238 & _2235;
    assign _2242 = _2230 & _2241;
    assign _2238 = ~ _2231;
    assign _2239 = _2238 & _2232;
    assign _2240 = _2230 & _2239;
    assign _2235 = ~ _2232;
    assign _2236 = _2231 & _2235;
    assign _2237 = _2230 & _2236;
    assign _2232 = _2229[0:0];
    assign _2231 = _2229[1:1];
    assign _2233 = _2231 & _2232;
    assign _2230 = _2229[2:2];
    assign _2234 = _2230 & _2233;
    assign _2248 = { _2234,
                     _2237,
                     _2240,
                     _2242,
                     _2244,
                     _2245,
                     _2246,
                     _2247 };
    assign _2217 = ~ _2190;
    assign _2223 = _2217 & _2222;
    assign _2249 = _2223 ? _2248 : _1338;
    assign _2363 = ~ _2249;
    assign _2359 = _750[15:8];
    assign _2357 = _767[78:71];
    assign _2356 = _761[78:71];
    assign _2355 = _755[78:71];
    assign _2354 = _355[78:71];
    always @* begin
        case (f_winner)
        0:
            _2358 <= _2354;
        1:
            _2358 <= _2355;
        2:
            _2358 <= _2356;
        default:
            _2358 <= _2357;
        endcase
    end
    assign _2360 = _2190 ? _2359 : _2358;
    assign _2361 = _2360 & _2205;
    assign _2204 = _750[7:0];
    assign _2202 = _767[70:63];
    assign _2201 = _761[70:63];
    assign _2200 = _755[70:63];
    assign _2199 = _355[70:63];
    always @* begin
        case (f_winner)
        0:
            _2203 <= _2199;
        1:
            _2203 <= _2200;
        2:
            _2203 <= _2201;
        default:
            _2203 <= _2202;
        endcase
    end
    assign _2205 = _2190 ? _2204 : _2203;
    assign _2352 = ~ _2205;
    assign _2353 = f_pout & _2352;
    assign _2362 = _2353 | _2361;
    assign _2364 = _2362 & _2363;
    assign _2372 = _2364 | _2371;
    assign _2192 = 2'b00;
    assign _2193 = _698 == _2192;
    assign _2194 = _2193 | _700;
    assign _2195 = _2191 & _2194;
    assign _2373 = _2195 ? _2372 : f_pout;
    assign _2375 = _2184 ? _1338 : _2373;
    assign _29 = _2375;
    always @(posedge _332) begin
        if (_330)
            f_pout <= _1338;
        else
            f_pout <= _29;
    end
    assign _2273 = f_pout[7:7];
    assign _2268 = { _2261,
                     _2264,
                     _2267 };
    assign _2269 = _2268[23:21];
    always @* begin
        case (_2269)
        0:
            _2284 <= _2273;
        1:
            _2284 <= f_lane0_out;
        2:
            _2284 <= _2276;
        3:
            _2284 <= _2277;
        4:
            _2284 <= _2279;
        5:
            _2284 <= f_lane1_out;
        6:
            _2284 <= _2282;
        default:
            _2284 <= _2283;
        endcase
    end
    assign _2348 = { _2284,
                     _2293,
                     _2302,
                     _2311,
                     _2320,
                     _2329,
                     _2338,
                     _2347 };
    assign _2377 = _2348 & _2376;
    always @(posedge _332) begin
        if (_330)
            _2421 <= _2192;
        else
            _2421 <= _2418;
    end
    assign _2428 = { _2421,
                     _2424,
                     _2427 };
    always @(posedge _332) begin
        if (_330)
            _2387 <= _1122;
        else
            _2387 <= _1246;
    end
    assign _2394 = { _2387,
                     _2389,
                     _2390,
                     _2393 };
    always @(posedge _332) begin
        if (_330)
            _2383 <= _2192;
        else
            _2383 <= f_winner;
    end
    assign _2380 = _1258[5:4];
    assign _2384 = { _2380,
                     _2383 };
    assign _2379 = _1258[3:0];
    assign _2378 = _1249[5:4];
    always @* begin
        case (_2378)
        0:
            _2429 <= _2379;
        1:
            _2429 <= _2384;
        2:
            _2429 <= _2394;
        default:
            _2429 <= _2428;
        endcase
    end
    always @(posedge _332) begin
        if (_330)
            _2434 <= _1122;
        else
            _2434 <= f_viol_now;
    end
    assign _6631 = ~ _113;
    assign _6630 = ~ _114;
    assign _6632 = { _318,
                     _125,
                     _123,
                     _115,
                     _6630,
                     _6631,
                     _112,
                     _111 };
    assign _2490 = _305[127:120];
    assign _2489 = _305[119:112];
    assign _2488 = _305[111:104];
    assign _2487 = _305[103:96];
    assign _2486 = _305[95:88];
    assign _2485 = _305[87:80];
    assign _2484 = _305[79:72];
    assign _2483 = _305[71:64];
    assign _2482 = _305[63:56];
    assign _2481 = _305[55:48];
    assign _2480 = _305[47:40];
    assign _2479 = _305[39:32];
    assign _2478 = _305[31:24];
    assign _2477 = _305[23:16];
    assign _2476 = _305[15:8];
    assign _2475 = _305[7:0];
    assign _2473 = 4'b0000;
    assign _2464 = _2122 ? _2113 : _1572;
    assign _35 = _2464;
    always @(posedge _332) begin
        if (_330)
            _1572 <= _1345;
        else
            _1572 <= _35;
    end
    assign _2465 = _1572[3:0];
    assign _36 = _2465;
    always @(posedge _332) begin
        if (_330)
            _2474 <= _2473;
        else
            _2474 <= _36;
    end
    always @* begin
        case (_2474)
        0:
            _2491 <= _2475;
        1:
            _2491 <= _2476;
        2:
            _2491 <= _2477;
        3:
            _2491 <= _2478;
        4:
            _2491 <= _2479;
        5:
            _2491 <= _2480;
        6:
            _2491 <= _2481;
        7:
            _2491 <= _2482;
        8:
            _2491 <= _2483;
        9:
            _2491 <= _2484;
        10:
            _2491 <= _2485;
        11:
            _2491 <= _2486;
        12:
            _2491 <= _2487;
        13:
            _2491 <= _2488;
        14:
            _2491 <= _2489;
        default:
            _2491 <= _2490;
        endcase
    end
    assign _2492 = _2468 ? _2491 : _2471;
    assign _37 = _2492;
    always @(posedge _332) begin
        if (_330)
            _2471 <= _1338;
        else
            _2471 <= _37;
    end
    assign _38 = _2471;
    assign _6625 = _3524 ? _1338 : _38;
    assign _2702 = 5'b11111;
    assign _2703 = _2497 == _2702;
    assign _2704 = _2494 & _2703;
    always @(posedge _332) begin
        if (_330)
            _2705 <= _1338;
        else
            if (_2704)
                _2705 <= _185;
    end
    assign _2696 = 5'b11110;
    assign _2697 = _2497 == _2696;
    assign _2698 = _2494 & _2697;
    always @(posedge _332) begin
        if (_330)
            _2699 <= _1338;
        else
            if (_2698)
                _2699 <= _185;
    end
    assign _2690 = 5'b11101;
    assign _2691 = _2497 == _2690;
    assign _2692 = _2494 & _2691;
    always @(posedge _332) begin
        if (_330)
            _2693 <= _1338;
        else
            if (_2692)
                _2693 <= _185;
    end
    assign _2684 = 5'b11100;
    assign _2685 = _2497 == _2684;
    assign _2686 = _2494 & _2685;
    always @(posedge _332) begin
        if (_330)
            _2687 <= _1338;
        else
            if (_2686)
                _2687 <= _185;
    end
    assign _2678 = 5'b11011;
    assign _2679 = _2497 == _2678;
    assign _2680 = _2494 & _2679;
    always @(posedge _332) begin
        if (_330)
            _2681 <= _1338;
        else
            if (_2680)
                _2681 <= _185;
    end
    assign _2672 = 5'b11010;
    assign _2673 = _2497 == _2672;
    assign _2674 = _2494 & _2673;
    always @(posedge _332) begin
        if (_330)
            _2675 <= _1338;
        else
            if (_2674)
                _2675 <= _185;
    end
    assign _2666 = 5'b11001;
    assign _2667 = _2497 == _2666;
    assign _2668 = _2494 & _2667;
    always @(posedge _332) begin
        if (_330)
            _2669 <= _1338;
        else
            if (_2668)
                _2669 <= _185;
    end
    assign _2660 = 5'b11000;
    assign _2661 = _2497 == _2660;
    assign _2662 = _2494 & _2661;
    always @(posedge _332) begin
        if (_330)
            _2663 <= _1338;
        else
            if (_2662)
                _2663 <= _185;
    end
    assign _2654 = 5'b10111;
    assign _2655 = _2497 == _2654;
    assign _2656 = _2494 & _2655;
    always @(posedge _332) begin
        if (_330)
            _2657 <= _1338;
        else
            if (_2656)
                _2657 <= _185;
    end
    assign _2648 = 5'b10110;
    assign _2649 = _2497 == _2648;
    assign _2650 = _2494 & _2649;
    always @(posedge _332) begin
        if (_330)
            _2651 <= _1338;
        else
            if (_2650)
                _2651 <= _185;
    end
    assign _2642 = 5'b10101;
    assign _2643 = _2497 == _2642;
    assign _2644 = _2494 & _2643;
    always @(posedge _332) begin
        if (_330)
            _2645 <= _1338;
        else
            if (_2644)
                _2645 <= _185;
    end
    assign _2636 = 5'b10100;
    assign _2637 = _2497 == _2636;
    assign _2638 = _2494 & _2637;
    always @(posedge _332) begin
        if (_330)
            _2639 <= _1338;
        else
            if (_2638)
                _2639 <= _185;
    end
    assign _2630 = 5'b10011;
    assign _2631 = _2497 == _2630;
    assign _2632 = _2494 & _2631;
    always @(posedge _332) begin
        if (_330)
            _2633 <= _1338;
        else
            if (_2632)
                _2633 <= _185;
    end
    assign _2624 = 5'b10010;
    assign _2625 = _2497 == _2624;
    assign _2626 = _2494 & _2625;
    always @(posedge _332) begin
        if (_330)
            _2627 <= _1338;
        else
            if (_2626)
                _2627 <= _185;
    end
    assign _2618 = 5'b10001;
    assign _2619 = _2497 == _2618;
    assign _2620 = _2494 & _2619;
    always @(posedge _332) begin
        if (_330)
            _2621 <= _1338;
        else
            if (_2620)
                _2621 <= _185;
    end
    assign _2612 = 5'b10000;
    assign _2613 = _2497 == _2612;
    assign _2614 = _2494 & _2613;
    always @(posedge _332) begin
        if (_330)
            _2615 <= _1338;
        else
            if (_2614)
                _2615 <= _185;
    end
    assign _2606 = 5'b01111;
    assign _2607 = _2497 == _2606;
    assign _2608 = _2494 & _2607;
    always @(posedge _332) begin
        if (_330)
            _2609 <= _1338;
        else
            if (_2608)
                _2609 <= _185;
    end
    assign _2600 = 5'b01110;
    assign _2601 = _2497 == _2600;
    assign _2602 = _2494 & _2601;
    always @(posedge _332) begin
        if (_330)
            _2603 <= _1338;
        else
            if (_2602)
                _2603 <= _185;
    end
    assign _2594 = 5'b01101;
    assign _2595 = _2497 == _2594;
    assign _2596 = _2494 & _2595;
    always @(posedge _332) begin
        if (_330)
            _2597 <= _1338;
        else
            if (_2596)
                _2597 <= _185;
    end
    assign _2588 = 5'b01100;
    assign _2589 = _2497 == _2588;
    assign _2590 = _2494 & _2589;
    always @(posedge _332) begin
        if (_330)
            _2591 <= _1338;
        else
            if (_2590)
                _2591 <= _185;
    end
    assign _2582 = 5'b01011;
    assign _2583 = _2497 == _2582;
    assign _2584 = _2494 & _2583;
    always @(posedge _332) begin
        if (_330)
            _2585 <= _1338;
        else
            if (_2584)
                _2585 <= _185;
    end
    assign _2576 = 5'b01010;
    assign _2577 = _2497 == _2576;
    assign _2578 = _2494 & _2577;
    always @(posedge _332) begin
        if (_330)
            _2579 <= _1338;
        else
            if (_2578)
                _2579 <= _185;
    end
    assign _2570 = 5'b01001;
    assign _2571 = _2497 == _2570;
    assign _2572 = _2494 & _2571;
    always @(posedge _332) begin
        if (_330)
            _2573 <= _1338;
        else
            if (_2572)
                _2573 <= _185;
    end
    assign _2564 = 5'b01000;
    assign _2565 = _2497 == _2564;
    assign _2566 = _2494 & _2565;
    always @(posedge _332) begin
        if (_330)
            _2567 <= _1338;
        else
            if (_2566)
                _2567 <= _185;
    end
    assign _2558 = 5'b00111;
    assign _2559 = _2497 == _2558;
    assign _2560 = _2494 & _2559;
    always @(posedge _332) begin
        if (_330)
            _2561 <= _1338;
        else
            if (_2560)
                _2561 <= _185;
    end
    assign _2552 = 5'b00110;
    assign _2553 = _2497 == _2552;
    assign _2554 = _2494 & _2553;
    always @(posedge _332) begin
        if (_330)
            _2555 <= _1338;
        else
            if (_2554)
                _2555 <= _185;
    end
    assign _2546 = 5'b00101;
    assign _2547 = _2497 == _2546;
    assign _2548 = _2494 & _2547;
    always @(posedge _332) begin
        if (_330)
            _2549 <= _1338;
        else
            if (_2548)
                _2549 <= _185;
    end
    assign _2540 = 5'b00100;
    assign _2541 = _2497 == _2540;
    assign _2542 = _2494 & _2541;
    always @(posedge _332) begin
        if (_330)
            _2543 <= _1338;
        else
            if (_2542)
                _2543 <= _185;
    end
    assign _2534 = 5'b00011;
    assign _2535 = _2497 == _2534;
    assign _2536 = _2494 & _2535;
    always @(posedge _332) begin
        if (_330)
            _2537 <= _1338;
        else
            if (_2536)
                _2537 <= _185;
    end
    assign _2528 = 5'b00010;
    assign _2529 = _2497 == _2528;
    assign _2530 = _2494 & _2529;
    always @(posedge _332) begin
        if (_330)
            _2531 <= _1338;
        else
            if (_2530)
                _2531 <= _185;
    end
    assign _2522 = 5'b00001;
    assign _2523 = _2497 == _2522;
    assign _2524 = _2494 & _2523;
    always @(posedge _332) begin
        if (_330)
            _2525 <= _1338;
        else
            if (_2524)
                _2525 <= _185;
    end
    assign _2516 = 5'b00000;
    assign _2499 = _2497 + _2522;
    assign _2500 = _2494 ? _2499 : _2497;
    assign _39 = _2500;
    always @(posedge _332) begin
        if (_330)
            _2497 <= _2516;
        else
            _2497 <= _39;
    end
    assign _2517 = _2497 == _2516;
    assign _2518 = _2494 & _2517;
    always @(posedge _332) begin
        if (_330)
            _2519 <= _1338;
        else
            if (_2518)
                _2519 <= _185;
    end
    assign _2512 = _2510 + _2522;
    assign _2513 = _2507 ? _2512 : _2510;
    assign _40 = _2513;
    always @(posedge _332) begin
        if (_330)
            _2510 <= _2516;
        else
            _2510 <= _40;
    end
    always @* begin
        case (_2510)
        0:
            _2706 <= _2519;
        1:
            _2706 <= _2525;
        2:
            _2706 <= _2531;
        3:
            _2706 <= _2537;
        4:
            _2706 <= _2543;
        5:
            _2706 <= _2549;
        6:
            _2706 <= _2555;
        7:
            _2706 <= _2561;
        8:
            _2706 <= _2567;
        9:
            _2706 <= _2573;
        10:
            _2706 <= _2579;
        11:
            _2706 <= _2585;
        12:
            _2706 <= _2591;
        13:
            _2706 <= _2597;
        14:
            _2706 <= _2603;
        15:
            _2706 <= _2609;
        16:
            _2706 <= _2615;
        17:
            _2706 <= _2621;
        18:
            _2706 <= _2627;
        19:
            _2706 <= _2633;
        20:
            _2706 <= _2639;
        21:
            _2706 <= _2645;
        22:
            _2706 <= _2651;
        23:
            _2706 <= _2657;
        24:
            _2706 <= _2663;
        25:
            _2706 <= _2669;
        26:
            _2706 <= _2675;
        27:
            _2706 <= _2681;
        28:
            _2706 <= _2687;
        29:
            _2706 <= _2693;
        30:
            _2706 <= _2699;
        default:
            _2706 <= _2705;
        endcase
    end
    assign _41 = _2706;
    assign _6622 = _114 ? _1338 : _41;
    assign _6616 = _54[47:40];
    assign _6615 = _54[39:32];
    assign _6614 = _54[31:24];
    assign _6613 = _54[23:16];
    assign _6612 = _54[15:8];
    assign _3068 = 3'b111;
    assign _3069 = _2713 == _3068;
    assign _3070 = _2710 & _3069;
    assign _3067 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _332) begin
        if (_330)
            _3071 <= _3067;
        else
            if (_3070)
                _3071 <= _52;
    end
    assign _3062 = 3'b110;
    assign _3063 = _2713 == _3062;
    assign _3064 = _2710 & _3063;
    always @(posedge _332) begin
        if (_330)
            _3065 <= _3067;
        else
            if (_3064)
                _3065 <= _52;
    end
    assign _3056 = 3'b101;
    assign _3057 = _2713 == _3056;
    assign _3058 = _2710 & _3057;
    always @(posedge _332) begin
        if (_330)
            _3059 <= _3067;
        else
            if (_3058)
                _3059 <= _52;
    end
    assign _3050 = 3'b100;
    assign _3051 = _2713 == _3050;
    assign _3052 = _2710 & _3051;
    always @(posedge _332) begin
        if (_330)
            _3053 <= _3067;
        else
            if (_3052)
                _3053 <= _52;
    end
    assign _3044 = 3'b011;
    assign _3045 = _2713 == _3044;
    assign _3046 = _2710 & _3045;
    always @(posedge _332) begin
        if (_330)
            _3047 <= _3067;
        else
            if (_3046)
                _3047 <= _52;
    end
    assign _3038 = 3'b010;
    assign _3039 = _2713 == _3038;
    assign _3040 = _2710 & _3039;
    always @(posedge _332) begin
        if (_330)
            _3041 <= _3067;
        else
            if (_3040)
                _3041 <= _52;
    end
    assign _3032 = 3'b001;
    assign _3033 = _2713 == _3032;
    assign _3034 = _2710 & _3033;
    always @(posedge _332) begin
        if (_330)
            _3035 <= _3067;
        else
            if (_3034)
                _3035 <= _52;
    end
    assign _2715 = _2713 + _3032;
    assign _2716 = _2710 ? _2715 : _2713;
    assign _42 = _2716;
    always @(posedge _332) begin
        if (_330)
            _2713 <= _1130;
        else
            _2713 <= _42;
    end
    assign _3027 = _2713 == _1130;
    assign _3028 = _2710 & _3027;
    assign _2416 = { _2408,
                     f_unexp_now };
    assign _2418 = f_amb_now ? _2192 : _2416;
    assign _3007 = _2898 - _3003;
    assign _2724 = 29'b11111111111111111111111111111;
    assign _2723 = 29'b00000000000000000000000000000;
    assign _2726 = 29'b00000000000000000000000000001;
    assign _2727 = ts_hi_m1 + _2726;
    assign _2720 = ts_reg[2:0];
    assign _2722 = _2720 == _3068;
    assign _2728 = _2722 ? _2727 : ts_hi_m1;
    assign _43 = _2728;
    always @(posedge _332) begin
        if (_330)
            ts_hi_m1 <= _2724;
        else
            ts_hi_m1 <= _43;
    end
    assign _3005 = ts_reg[31:3];
    assign _2746 = _2733 + _3032;
    assign _2742 = _2733 == _3068;
    assign _2743 = ~ _2742;
    assign _2740 = _743[0:0];
    assign _2744 = _2740 & _2743;
    assign _2747 = _2744 ? _2746 : _2733;
    assign _2737 = _743[0:0];
    assign _2738 = ~ _2737;
    assign _2735 = _375[0:0];
    assign _2734 = f_chg_now[0:0];
    assign _2736 = _2734 & _2735;
    assign _2739 = _2736 & _2738;
    assign _2749 = _2739 ? _3032 : _2747;
    assign _2730 = _339 == _1329;
    assign _2750 = _2730 ? _2749 : _2733;
    assign _44 = _2750;
    always @(posedge _332) begin
        if (_330)
            _2733 <= _1130;
        else
            _2733 <= _44;
    end
    assign _2996 = _743[0:0];
    assign _2998 = _2996 ? _2733 : _1130;
    assign _2767 = _2754 + _3032;
    assign _2763 = _2754 == _3068;
    assign _2764 = ~ _2763;
    assign _2761 = _743[1:1];
    assign _2765 = _2761 & _2764;
    assign _2768 = _2765 ? _2767 : _2754;
    assign _2758 = _743[1:1];
    assign _2759 = ~ _2758;
    assign _2756 = _375[1:1];
    assign _2755 = f_chg_now[1:1];
    assign _2757 = _2755 & _2756;
    assign _2760 = _2757 & _2759;
    assign _2770 = _2760 ? _3032 : _2768;
    assign _2751 = _339 == _1329;
    assign _2771 = _2751 ? _2770 : _2754;
    assign _45 = _2771;
    always @(posedge _332) begin
        if (_330)
            _2754 <= _1130;
        else
            _2754 <= _45;
    end
    assign _2993 = _743[1:1];
    assign _2995 = _2993 ? _2754 : _1130;
    assign _2999 = _2955 ? _2998 : _2995;
    assign _2788 = _2775 + _3032;
    assign _2784 = _2775 == _3068;
    assign _2785 = ~ _2784;
    assign _2782 = _743[2:2];
    assign _2786 = _2782 & _2785;
    assign _2789 = _2786 ? _2788 : _2775;
    assign _2779 = _743[2:2];
    assign _2780 = ~ _2779;
    assign _2777 = _375[2:2];
    assign _2776 = f_chg_now[2:2];
    assign _2778 = _2776 & _2777;
    assign _2781 = _2778 & _2780;
    assign _2791 = _2781 ? _3032 : _2789;
    assign _2772 = _339 == _1329;
    assign _2792 = _2772 ? _2791 : _2775;
    assign _46 = _2792;
    always @(posedge _332) begin
        if (_330)
            _2775 <= _1130;
        else
            _2775 <= _46;
    end
    assign _2989 = _743[2:2];
    assign _2991 = _2989 ? _2775 : _1130;
    assign _2809 = _2796 + _3032;
    assign _2805 = _2796 == _3068;
    assign _2806 = ~ _2805;
    assign _2803 = _743[3:3];
    assign _2807 = _2803 & _2806;
    assign _2810 = _2807 ? _2809 : _2796;
    assign _2800 = _743[3:3];
    assign _2801 = ~ _2800;
    assign _2798 = _375[3:3];
    assign _2797 = f_chg_now[3:3];
    assign _2799 = _2797 & _2798;
    assign _2802 = _2799 & _2801;
    assign _2812 = _2802 ? _3032 : _2810;
    assign _2793 = _339 == _1329;
    assign _2813 = _2793 ? _2812 : _2796;
    assign _47 = _2813;
    always @(posedge _332) begin
        if (_330)
            _2796 <= _1130;
        else
            _2796 <= _47;
    end
    assign _2986 = _743[3:3];
    assign _2988 = _2986 ? _2796 : _1130;
    assign _2992 = _2958 ? _2991 : _2988;
    assign _3000 = _2957 ? _2999 : _2992;
    assign _2830 = _2817 + _3032;
    assign _2826 = _2817 == _3068;
    assign _2827 = ~ _2826;
    assign _2824 = _743[4:4];
    assign _2828 = _2824 & _2827;
    assign _2831 = _2828 ? _2830 : _2817;
    assign _2821 = _743[4:4];
    assign _2822 = ~ _2821;
    assign _2819 = _375[4:4];
    assign _2818 = f_chg_now[4:4];
    assign _2820 = _2818 & _2819;
    assign _2823 = _2820 & _2822;
    assign _2833 = _2823 ? _3032 : _2831;
    assign _2814 = _339 == _1329;
    assign _2834 = _2814 ? _2833 : _2817;
    assign _48 = _2834;
    always @(posedge _332) begin
        if (_330)
            _2817 <= _1130;
        else
            _2817 <= _48;
    end
    assign _2981 = _743[4:4];
    assign _2983 = _2981 ? _2817 : _1130;
    assign _2851 = _2838 + _3032;
    assign _2847 = _2838 == _3068;
    assign _2848 = ~ _2847;
    assign _2845 = _743[5:5];
    assign _2849 = _2845 & _2848;
    assign _2852 = _2849 ? _2851 : _2838;
    assign _2842 = _743[5:5];
    assign _2843 = ~ _2842;
    assign _2840 = _375[5:5];
    assign _2839 = f_chg_now[5:5];
    assign _2841 = _2839 & _2840;
    assign _2844 = _2841 & _2843;
    assign _2854 = _2844 ? _3032 : _2852;
    assign _2835 = _339 == _1329;
    assign _2855 = _2835 ? _2854 : _2838;
    assign _49 = _2855;
    always @(posedge _332) begin
        if (_330)
            _2838 <= _1130;
        else
            _2838 <= _49;
    end
    assign _2978 = _743[5:5];
    assign _2980 = _2978 ? _2838 : _1130;
    assign _2984 = _2962 ? _2983 : _2980;
    assign _2872 = _2859 + _3032;
    assign _2868 = _2859 == _3068;
    assign _2869 = ~ _2868;
    assign _2866 = _743[6:6];
    assign _2870 = _2866 & _2869;
    assign _2873 = _2870 ? _2872 : _2859;
    assign _2863 = _743[6:6];
    assign _2864 = ~ _2863;
    assign _2861 = _375[6:6];
    assign _2860 = f_chg_now[6:6];
    assign _2862 = _2860 & _2861;
    assign _2865 = _2862 & _2864;
    assign _2875 = _2865 ? _3032 : _2873;
    assign _2856 = _339 == _1329;
    assign _2876 = _2856 ? _2875 : _2859;
    assign _50 = _2876;
    always @(posedge _332) begin
        if (_330)
            _2859 <= _1130;
        else
            _2859 <= _50;
    end
    assign _2974 = _743[6:6];
    assign _2976 = _2974 ? _2859 : _1130;
    assign _2893 = _2880 + _3032;
    assign _2889 = _2880 == _3068;
    assign _2890 = ~ _2889;
    assign _2887 = _743[7:7];
    assign _2891 = _2887 & _2890;
    assign _2894 = _2891 ? _2893 : _2880;
    assign _2884 = _743[7:7];
    assign _2885 = ~ _2884;
    assign _2882 = _375[7:7];
    assign _2881 = f_chg_now[7:7];
    assign _2883 = _2881 & _2882;
    assign _2886 = _2883 & _2885;
    assign _2896 = _2886 ? _3032 : _2894;
    assign _2877 = _339 == _1329;
    assign _2897 = _2877 ? _2896 : _2880;
    assign _51 = _2897;
    always @(posedge _332) begin
        if (_330)
            _2880 <= _1130;
        else
            _2880 <= _51;
    end
    assign _2971 = _743[7:7];
    assign _2973 = _2971 ? _2880 : _1130;
    assign _2977 = _2965 ? _2976 : _2973;
    assign _2985 = _2964 ? _2984 : _2977;
    assign _3001 = _2961 ? _3000 : _2985;
    assign _2966 = _773[7:7];
    assign _2965 = _773[6:6];
    assign _2967 = _2965 | _2966;
    assign _2963 = _773[5:5];
    assign _2962 = _773[4:4];
    assign _2964 = _2962 | _2963;
    assign _2968 = _2964 | _2967;
    assign _2959 = _773[3:3];
    assign _2958 = _773[2:2];
    assign _2960 = _2958 | _2959;
    assign _2956 = _773[1:1];
    assign _2955 = _773[0:0];
    assign _2957 = _2955 | _2956;
    assign _2961 = _2957 | _2960;
    assign _2969 = _2961 | _2968;
    assign _3002 = _2969 ? _3001 : _1130;
    assign _2944 = f_watch[0:0];
    assign _2943 = _375[0:0];
    assign _2945 = _2943 & _2944;
    assign _2947 = _2945 ? _595 : _1130;
    assign _2939 = f_watch[1:1];
    assign _2938 = _375[1:1];
    assign _2940 = _2938 & _2939;
    assign _2942 = _2940 ? _574 : _1130;
    assign _2948 = _2942 < _2947;
    assign _2949 = _2948 ? _2947 : _2942;
    assign _2932 = f_watch[2:2];
    assign _2931 = _375[2:2];
    assign _2933 = _2931 & _2932;
    assign _2935 = _2933 ? _551 : _1130;
    assign _2927 = f_watch[3:3];
    assign _2926 = _375[3:3];
    assign _2928 = _2926 & _2927;
    assign _2930 = _2928 ? _530 : _1130;
    assign _2936 = _2930 < _2935;
    assign _2937 = _2936 ? _2935 : _2930;
    assign _2950 = _2937 < _2949;
    assign _2951 = _2950 ? _2949 : _2937;
    assign _2918 = f_watch[4:4];
    assign _2917 = _375[4:4];
    assign _2919 = _2917 & _2918;
    assign _2921 = _2919 ? _505 : _1130;
    assign _2913 = f_watch[5:5];
    assign _2912 = _375[5:5];
    assign _2914 = _2912 & _2913;
    assign _2916 = _2914 ? _484 : _1130;
    assign _2922 = _2916 < _2921;
    assign _2923 = _2922 ? _2921 : _2916;
    assign _2906 = f_watch[6:6];
    assign _2905 = _375[6:6];
    assign _2907 = _2905 & _2906;
    assign _2909 = _2907 ? _461 : _1130;
    assign _2901 = f_watch[7:7];
    assign _2900 = _375[7:7];
    assign _2902 = _2900 & _2901;
    assign _2904 = _2902 ? _440 : _1130;
    assign _2910 = _2904 < _2909;
    assign _2911 = _2910 ? _2909 : _2904;
    assign _2924 = _2911 < _2923;
    assign _2925 = _2924 ? _2923 : _2911;
    assign _2952 = _2925 < _2951;
    assign _2953 = _2952 ? _2951 : _2925;
    assign _2954 = f_unexp_now ? _2953 : _1130;
    assign _3003 = f_amb_now ? _3002 : _2954;
    assign _2898 = ts_reg[2:0];
    assign _3004 = _2898 < _3003;
    assign _3006 = _3004 ? ts_hi_m1 : _3005;
    assign _3008 = { _3006,
                     _3007 };
    assign _3009 = { _3008,
                     _1258,
                     _2418,
                     _362 };
    always @(posedge _332) begin
        if (_330)
            _3012 <= _3067;
        else
            _3012 <= _3009;
    end
    assign _52 = _3012;
    always @(posedge _332) begin
        if (_330)
            _3029 <= _3067;
        else
            if (_3028)
                _3029 <= _52;
    end
    assign _3022 = _3020 + _3032;
    assign _3023 = _3017 ? _3022 : _3020;
    assign _53 = _3023;
    always @(posedge _332) begin
        if (_330)
            _3020 <= _1130;
        else
            _3020 <= _53;
    end
    always @* begin
        case (_3020)
        0:
            _3072 <= _3029;
        1:
            _3072 <= _3035;
        2:
            _3072 <= _3041;
        3:
            _3072 <= _3047;
        4:
            _3072 <= _3053;
        5:
            _3072 <= _3059;
        6:
            _3072 <= _3065;
        default:
            _3072 <= _3071;
        endcase
    end
    assign _54 = _3072;
    assign _6611 = _54[7:0];
    assign _6610 = _1386[2:0];
    always @* begin
        case (_6610)
        0:
            _6617 <= _6611;
        1:
            _6617 <= _6612;
        2:
            _6617 <= _6613;
        3:
            _6617 <= _6614;
        4:
            _6617 <= _6615;
        default:
            _6617 <= _6616;
        endcase
    end
    assign _6619 = _113 ? _1338 : _6617;
    assign _6608 = _57[31:24];
    assign _6607 = _57[23:16];
    assign _6606 = _57[15:8];
    assign _56 = ram_cov_rdata;
    assign _3073 = ~ f_sweeping;
    assign _3074 = _1366 & _3073;
    assign _3076 = _3074 ? _56 : _1305;
    assign _57 = _3076;
    assign _6605 = _57[7:0];
    assign _6604 = _1386[1:0];
    always @* begin
        case (_6604)
        0:
            _6609 <= _6605;
        1:
            _6609 <= _6606;
        2:
            _6609 <= _6607;
        default:
            _6609 <= _6608;
        endcase
    end
    assign _6598 = _58[23:20];
    assign _6599 = { _2473,
                     _6598 };
    assign _6596 = _58[19:12];
    assign _6594 = _58[11:8];
    assign _6595 = { _2473,
                     _6594 };
    assign _3077 = { _1518,
                     _1444 };
    assign _58 = _3077;
    assign _6592 = _58[7:0];
    assign _6591 = _65[39:32];
    assign _6590 = _65[31:24];
    assign _6589 = _65[23:16];
    assign _6588 = _65[15:8];
    assign _3112 = 8'b00000001;
    assign _3113 = _3107 + _3112;
    assign _3109 = _3107 == _1336;
    assign _3110 = ~ _3109;
    assign _3101 = ~ _1794;
    assign _3098 = _1828 == _1130;
    assign _3099 = ~ _3098;
    assign _3095 = _1429 | _668;
    assign _3092 = ~ _1796;
    assign _3093 = _3091 & _3092;
    assign _3094 = _3093 & _1419;
    assign _3096 = _3094 & _3095;
    assign _3100 = _3096 & _3099;
    assign _3102 = _3100 & _3101;
    assign _3088 = _3083 & _3087;
    assign _3103 = _3088 | _3102;
    assign _3104 = _3103 | _106;
    assign _3111 = _3104 & _3110;
    assign _3114 = _3111 ? _3113 : _3107;
    assign _3116 = _3080 ? _1338 : _3114;
    assign _59 = _3116;
    always @(posedge _332) begin
        if (_330)
            _3107 <= _1338;
        else
            _3107 <= _59;
    end
    assign _3155 = _3149 + _3112;
    assign _3151 = _3149 == _1336;
    assign _3152 = ~ _3151;
    assign _3143 = ~ _2026;
    assign _3140 = _2060 == _1130;
    assign _3141 = ~ _3140;
    assign _3137 = _1503 | _682;
    assign _3134 = ~ _2028;
    assign _3135 = _3133 & _3134;
    assign _3136 = _3135 & _1493;
    assign _3138 = _3136 & _3137;
    assign _3142 = _3138 & _3141;
    assign _3144 = _3142 & _3143;
    assign _3087 = _3084 ? _3086 : _653;
    assign _3129 = _3126 & _3087;
    assign _3130 = _3128 | _3129;
    assign _3145 = _3130 | _3144;
    assign _3146 = _3145 | _105;
    assign _3153 = _3146 & _3152;
    assign _3156 = _3153 ? _3155 : _3149;
    assign _3158 = _3080 ? _1338 : _3156;
    assign _60 = _3158;
    always @(posedge _332) begin
        if (_330)
            _3149 <= _1338;
        else
            _3149 <= _60;
    end
    assign _3194 = _3188 + _3112;
    assign _3190 = _3188 == _1336;
    assign _3191 = ~ _3190;
    assign _3184 = _3181 & _653;
    assign _3185 = _3183 | _3184;
    assign _3192 = _3185 & _3191;
    assign _3195 = _3192 ? _3194 : _3188;
    assign _3197 = _3080 ? _1338 : _3195;
    assign _61 = _3197;
    always @(posedge _332) begin
        if (_330)
            _3188 <= _1338;
        else
            _3188 <= _61;
    end
    assign _3207 = _3201 + _3112;
    assign _3203 = _3201 == _1336;
    assign _3204 = ~ _3203;
    assign _3205 = _3198 & _3204;
    assign _3208 = _3205 ? _3207 : _3201;
    assign _3210 = _3080 ? _1338 : _3208;
    assign _62 = _3210;
    always @(posedge _332) begin
        if (_330)
            _3201 <= _1338;
        else
            _3201 <= _62;
    end
    assign _3239 = _3233 + _3112;
    assign _3235 = _3233 == _1336;
    assign _3236 = ~ _3235;
    assign _3237 = _3230 & _3236;
    assign _3240 = _3237 ? _3239 : _3233;
    assign _3224 = _1316[5:5];
    assign _3223 = _3221 == _2473;
    assign _3225 = _3223 ? _3224 : _1122;
    assign _3226 = _3219 ? _3225 : _1122;
    assign _63 = _3226;
    always @(posedge _332) begin
        if (_330)
            _3080 <= _1122;
        else
            _3080 <= _63;
    end
    assign _3242 = _3080 ? _1338 : _3240;
    assign _64 = _3242;
    always @(posedge _332) begin
        if (_330)
            _3233 <= _1338;
        else
            _3233 <= _64;
    end
    assign _3243 = { _3233,
                     _3201,
                     _3188,
                     _3149,
                     _3107 };
    assign _65 = _3243;
    assign _6587 = _65[7:0];
    assign _6586 = _1386[3:0];
    always @* begin
        case (_6586)
        0:
            _6601 <= _6587;
        1:
            _6601 <= _6588;
        2:
            _6601 <= _6589;
        3:
            _6601 <= _6590;
        4:
            _6601 <= _6591;
        5:
            _6601 <= _6592;
        6:
            _6601 <= _6595;
        7:
            _6601 <= _6596;
        8:
            _6601 <= _6599;
        default:
            _6601 <= _1338;
        endcase
    end
    assign _66 = _1467;
    assign _6582 = { gnd,
                     _66 };
    assign _6581 = { _1130,
                     _2449 };
    assign _6578 = _2437[4:0];
    assign _6576 = _2437[5:5];
    assign _6579 = { _6576,
                     _2192,
                     _6578 };
    assign _6575 = 8'b01000000;
    assign _6574 = 8'b00100000;
    assign _6573 = 8'b00100100;
    assign _3297 = 1'b1;
    assign _3259 = _2191 & _3258;
    assign _3293 = _3259 & _3292;
    assign _3298 = _3293 ? _3297 : _3296;
    assign _3300 = _3246 ? _1122 : _3298;
    assign _67 = _3300;
    always @(posedge _332) begin
        if (_330)
            _3296 <= _1122;
        else
            _3296 <= _67;
    end
    assign _68 = _3296;
    assign _69 = f_sweeping;
    assign _70 = f_image_valid;
    assign _6571 = { _70,
                     _69,
                     _68,
                     _2516 };
    assign _3310 = 4'b0010;
    assign _3309 = _1386[3:0];
    assign _3311 = _3309 == _3310;
    assign _3312 = _3311 ? _1316 : _2261;
    assign _3313 = _3308 ? _3312 : _2261;
    assign _71 = _3313;
    always @(posedge _332) begin
        if (_330)
            _2261 <= _1338;
        else
            _2261 <= _71;
    end
    assign _3315 = 4'b0001;
    assign _3314 = _1386[3:0];
    assign _3316 = _3314 == _3315;
    assign _3317 = _3316 ? _1316 : _2264;
    assign _3318 = _3308 ? _3317 : _2264;
    assign _72 = _3318;
    always @(posedge _332) begin
        if (_330)
            _2264 <= _1338;
        else
            _2264 <= _72;
    end
    assign _3319 = _1386[3:0];
    assign _3321 = _3319 == _2473;
    assign _3322 = _3321 ? _1316 : _2267;
    assign _3323 = _3308 ? _3322 : _2267;
    assign _73 = _3323;
    always @(posedge _332) begin
        if (_330)
            _2267 <= _1338;
        else
            _2267 <= _73;
    end
    assign _6569 = _1386[3:0];
    always @* begin
        case (_6569)
        0:
            _6584 <= _2267;
        1:
            _6584 <= _2264;
        2:
            _6584 <= _2261;
        3:
            _6584 <= _6571;
        4:
            _6584 <= _3112;
        5:
            _6584 <= _6573;
        6:
            _6584 <= _6574;
        7:
            _6584 <= _6575;
        8:
            _6584 <= _6231;
        9:
            _6584 <= _6239;
        10:
            _6584 <= _6247;
        11:
            _6584 <= _6255;
        12:
            _6584 <= _6579;
        13:
            _6584 <= _6581;
        14:
            _6584 <= _6582;
        default:
            _6584 <= _1338;
        endcase
    end
    assign _6565 = _76[15:8];
    assign _3357 = _3355 ? _3032 : _3346;
    assign _3345 = f_lane0_out ? _3050 : _3038;
    assign _3346 = _3339 ? _3345 : _3342;
    assign _3358 = _1739 ? _3357 : _3346;
    assign _3360 = _3325 ? _1130 : _3358;
    assign _3362 = _3091 ? _1130 : _3360;
    assign _74 = _3362;
    always @(posedge _332) begin
        if (_330)
            _3342 <= _1130;
        else
            _3342 <= _74;
    end
    assign _3403 = { _668,
                     _671,
                     _674,
                     _677,
                     gnd,
                     _3342 };
    assign _3396 = _3394 ? _3032 : _3385;
    assign _3384 = f_lane1_out ? _3050 : _3038;
    assign _3385 = _3378 ? _3384 : _3381;
    assign _3397 = _1971 ? _3396 : _3385;
    assign _3399 = _3364 ? _1130 : _3397;
    assign _3401 = _3133 ? _1130 : _3399;
    assign _75 = _3401;
    always @(posedge _332) begin
        if (_330)
            _3381 <= _1130;
        else
            _3381 <= _75;
    end
    assign _3402 = { _682,
                     _685,
                     _688,
                     _691,
                     gnd,
                     _3381 };
    assign _3404 = { _3402,
                     _3403 };
    assign _76 = _3404;
    assign _6564 = _76[7:0];
    assign _6563 = _3410[23:16];
    assign _6562 = _3410[15:8];
    assign _3409 = 24'b000000000000000000000000;
    assign _3421 = _79[31:8];
    assign _3418 = 4'b1000;
    assign _3417 = _1386[3:0];
    assign _3419 = _3417 == _3418;
    assign _3415 = _1300 == _1130;
    assign _3413 = _1292 & _1297;
    assign _3416 = _3413 & _3415;
    assign _3420 = _3416 & _3419;
    assign _3422 = _3420 ? _3421 : _3410;
    assign _3423 = _3412 ? _3422 : _3410;
    assign _3424 = _3407 ? _3423 : _3410;
    assign _77 = _3424;
    always @(posedge _332) begin
        if (_330)
            _3410 <= _3409;
        else
            _3410 <= _77;
    end
    assign _6561 = _3410[7:0];
    assign _3425 = 32'b00000000000000000000000000000001;
    assign _3426 = ts_reg + _3425;
    assign _78 = _3426;
    always @(posedge _332) begin
        if (_330)
            ts_reg <= _1305;
        else
            ts_reg <= _78;
    end
    assign _79 = ts_reg;
    assign _6560 = _79[7:0];
    assign _80 = _1258;
    assign _6559 = { _2192,
                     _80 };
    assign _3499 = _3495 ? _3487 : _3498;
    assign _3501 = _3246 ? _1130 : _3499;
    assign _81 = _3501;
    always @(posedge _332) begin
        if (_330)
            _3498 <= _1130;
        else
            _3498 <= _81;
    end
    assign _82 = _3498;
    assign _3494 = ~ _3493;
    assign _3484 = _3432 ? _3032 : _3038;
    assign _3481 = _3456 ? _3044 : _3050;
    assign _3485 = _3448 ? _3484 : _3481;
    assign _3477 = _3465 ? _3056 : _3062;
    assign _3478 = _3470 ? _3477 : _3068;
    assign _3486 = _3461 ? _3485 : _3478;
    assign _3527 = 12'b000000000001;
    assign _3528 = _3511 + _3527;
    assign _3529 = _3526 ? _3528 : _3517;
    assign _3530 = _3412 ? _3529 : _3517;
    assign _3516 = _3514 + _3527;
    assign _3517 = _3508 ? _3516 : _3511;
    assign _3531 = _3407 ? _3530 : _3517;
    assign _83 = _3531;
    always @(posedge _332) begin
        if (_330)
            _3511 <= _1345;
        else
            _3511 <= _83;
    end
    assign _3535 = _3526 ? _3511 : _3534;
    assign _3536 = _3412 ? _3535 : _3534;
    assign _3512 = _1386[15:8];
    assign _3513 = { _3512,
                     _1316 };
    assign _3514 = _3513[11:0];
    assign _3532 = _1386[11:0];
    assign _3533 = _2100 ? _3532 : _2113;
    assign _3534 = _3508 ? _3514 : _3533;
    assign _3537 = _3407 ? _3536 : _3534;
    assign _84 = _3537;
    always @(posedge _332) begin
        if (_330)
            _2113 <= _1345;
        else
            _2113 <= _84;
    end
    assign _2114 = { gnd,
                     _2113 };
    assign _2115 = _2114 < _1469;
    assign _2116 = _2110 & _2115;
    assign _3543 = _3526 ? _1122 : _3541;
    assign _3544 = _3412 ? _3543 : _3541;
    assign _3539 = _2100 ? _3297 : _2110;
    assign _3541 = _3508 ? _1122 : _3539;
    assign _3545 = _3407 ? _3544 : _3541;
    assign _85 = _3545;
    always @(posedge _332) begin
        if (_330)
            _2110 <= _1122;
        else
            _2110 <= _85;
    end
    assign _3546 = _2122 ? _2110 : _1565;
    assign _86 = _3546;
    always @(posedge _332) begin
        if (_330)
            _1565 <= _1122;
        else
            _1565 <= _86;
    end
    assign _3547 = ~ _1565;
    assign _3548 = f_pkt_gh & _3547;
    assign _87 = _3548;
    always @(posedge _332) begin
        if (_330)
            _2468 <= _1122;
        else
            _2468 <= _87;
    end
    assign _1556 = f_pkt_tx_req1 | _1547;
    assign _1557 = ~ _1556;
    assign _1553 = f_pkt_tx_req0 | _1478;
    assign _1554 = ~ _1553;
    assign _1552 = ~ _1410;
    assign _1555 = _1552 & _1554;
    assign _1558 = _1555 & _1557;
    assign f_pkt_gh = _1558 & _1561;
    assign _3550 = f_pkt_gh ? _1122 : _1561;
    assign _2121 = ~ f_sweeping;
    assign _2119 = ~ _2118;
    assign _2120 = _2107 & _2119;
    assign _2122 = _2120 & _2121;
    assign _3552 = _2122 ? _3297 : _3550;
    assign _88 = _3552;
    always @(posedge _332) begin
        if (_330)
            _1561 <= _1122;
        else
            _1561 <= _88;
    end
    assign _3553 = _1561 | _2468;
    assign _89 = _3553;
    assign _2117 = _89 | _2116;
    assign _2118 = _2107 & _2117;
    assign _3469 = _3468 & _3084;
    assign _3557 = _1292 ? _1122 : _3555;
    assign _3558 = _3412 ? _3557 : _3555;
    assign _3555 = _3508 ? _3297 : _3524;
    assign _3559 = _3407 ? _3558 : _3555;
    assign _90 = _3559;
    always @(posedge _332) begin
        if (_330)
            _3524 <= _1122;
        else
            _3524 <= _90;
    end
    assign _3525 = ~ _3524;
    assign _3520 = _1300 == _3068;
    assign _3518 = _1292 & _1297;
    assign _3521 = _3518 & _3520;
    assign _3526 = _3521 & _3525;
    assign _3566 = _3526 ? _3297 : _3564;
    assign _3567 = _3412 ? _3566 : _3564;
    assign _2099 = _1300 == _3068;
    assign _2100 = _1299 & _2099;
    assign _3562 = _2100 ? _3297 : _1122;
    assign _3507 = _1300 == _3068;
    assign _3503 = _1290 == _1330;
    assign _3504 = _1287 & _3503;
    assign _3505 = _3504 & _1297;
    assign _3508 = _3505 & _3507;
    assign _3564 = _3508 ? _3297 : _3562;
    assign _3568 = _3407 ? _3567 : _3564;
    assign _91 = _3568;
    always @(posedge _332) begin
        if (_330)
            _2107 <= _1122;
        else
            _2107 <= _91;
    end
    assign _3462 = _1402 | _1364;
    assign _3463 = _3462 | _3440;
    assign _3464 = _3463 | _2107;
    assign _3465 = f_sweeping & _3464;
    assign _3470 = _3465 | _3469;
    assign _3471 = _3470 | _2118;
    assign _3457 = f_image_valid & _2183;
    assign _3458 = ~ _3457;
    assign _3459 = _2168 & _3458;
    assign _3454 = _3451[1:1];
    assign _3455 = _3454 & _1504;
    assign _3576 = _1386[5:5];
    assign _3578 = _3576 == _1122;
    assign _3580 = _3578 ? _1329 : _2192;
    assign _3573 = _1386[5:5];
    assign _3575 = _3573 == _3297;
    assign _3582 = _3575 ? _1330 : _3580;
    assign _3583 = _3571 ? _3582 : _2192;
    assign _92 = _3583;
    always @(posedge _332) begin
        if (_330)
            _3451 <= _2192;
        else
            _3451 <= _92;
    end
    assign _3452 = _3451[0:0];
    assign _3453 = _3452 & _1430;
    assign _3456 = _3453 | _3455;
    assign _3460 = _3456 | _3459;
    assign _93 = _1254;
    always @(posedge _332) begin
        if (_330)
            _1322 <= _1122;
        else
            _1322 <= _93;
    end
    assign _3445 = _1254 | _1322;
    assign _3444 = _1364 & _1366;
    assign _3446 = _3444 & _3445;
    assign _3442 = ~ _1366;
    assign _3439 = _1300 == _3038;
    assign _3434 = _1284 == _1130;
    assign _3435 = _3407 & _3434;
    assign _3436 = _3435 & _1292;
    assign _3437 = _3436 & _1297;
    assign _3440 = _3437 & _3439;
    assign _1388 = 2'b11;
    assign _1387 = _1386[1:0];
    assign _1389 = _1387 == _1388;
    assign _3586 = _1389 ? _3297 : _1122;
    assign _1302 = _1300 == _3038;
    assign _1303 = _1299 & _1302;
    assign _3587 = _1303 ? _3586 : _1122;
    assign _94 = _3587;
    always @(posedge _332) begin
        if (_330)
            _1364 <= _1122;
        else
            _1364 <= _94;
    end
    assign _3441 = _1364 | _3440;
    assign _3443 = _3441 & _3442;
    assign _3447 = _3443 | _3446;
    assign _3431 = ~ _1366;
    assign _3430 = _1402 | _3429;
    assign _3432 = _3430 & _3431;
    assign _3448 = _3432 | _3447;
    assign _3461 = _3448 | _3460;
    assign _3472 = _3461 | _3471;
    assign _3487 = _3472 ? _3486 : _1130;
    assign _3489 = _3487 == _1130;
    assign _3490 = ~ _3489;
    assign _3495 = _3490 & _3494;
    assign _3594 = _3495 ? _3297 : _3493;
    assign _3590 = _1316[3:3];
    assign _3589 = _3221 == _2473;
    assign _3591 = _3589 ? _3590 : _1122;
    assign _3592 = _3219 ? _3591 : _1122;
    assign _95 = _3592;
    always @(posedge _332) begin
        if (_330)
            _3246 <= _1122;
        else
            _3246 <= _95;
    end
    assign _3596 = _3246 ? _1122 : _3594;
    assign _96 = _3596;
    always @(posedge _332) begin
        if (_330)
            _3493 <= _1122;
        else
            _3493 <= _96;
    end
    assign _97 = _3493;
    assign _98 = _651;
    assign _99 = _1259;
    always @(posedge _332) begin
        if (_330)
            _1262 <= _1338;
        else
            _1262 <= _99;
    end
    assign _1259 = { _1258,
                     f_winner };
    assign _3228 = _1259 == _1262;
    assign _3229 = ~ _3228;
    assign _3597 = ~ _1254;
    assign _3598 = _1251 & _3597;
    assign _100 = _3598;
    always @(posedge _332) begin
        if (_330)
            _1254 <= _1122;
        else
            _1254 <= _100;
    end
    assign _1250 = _1249[2:2];
    assign _1251 = _1246 & _1250;
    assign _3227 = _1251 & _1254;
    assign _3230 = _3227 & _3229;
    assign _3600 = _3230 ? _3297 : _2427;
    assign _3602 = _2184 ? _1122 : _3600;
    assign _101 = _3602;
    always @(posedge _332) begin
        if (_330)
            _2427 <= _1122;
        else
            _2427 <= _101;
    end
    assign _102 = _2427;
    assign _3198 = _119 & _2708;
    assign _3607 = _3198 ? _3297 : _3605;
    assign _3609 = _2184 ? _1122 : _3607;
    assign _103 = _3609;
    always @(posedge _332) begin
        if (_330)
            _3605 <= _1122;
        else
            _3605 <= _103;
    end
    assign _104 = _3605;
    assign _3610 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _3610;
    assign _105 = f_pkt_drop1;
    assign _3612 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _3612;
    assign _106 = f_pkt_drop0;
    assign _3619 = _106 | _105;
    assign _3617 = _273 & _3086;
    assign _3182 = ~ _3181;
    assign _3175 = _3161 & f_eng_push;
    assign _3183 = _3175 & _3182;
    assign _3127 = ~ _3126;
    assign _3123 = _3119 & _3122;
    assign _3128 = _3123 & _3127;
    assign _3614 = _3128 | _3183;
    assign _107 = _3614;
    assign _3615 = f_rx_push & _653;
    assign _3616 = _3615 | _107;
    assign _3618 = _3616 | _3617;
    assign _3620 = _3618 | _3619;
    assign _3622 = _3620 ? _3297 : _2424;
    assign _3624 = _2184 ? _1122 : _3622;
    assign _108 = _3624;
    always @(posedge _332) begin
        if (_330)
            _2424 <= _1122;
        else
            _2424 <= _108;
    end
    assign _109 = _2424;
    assign _6557 = { _109,
                     _104,
                     _102,
                     _98,
                     _97,
                     _82 };
    assign _3625 = 4'b0100;
    assign _3626 = _3221 == _3625;
    assign _3627 = _3626 ? _1316 : _2258;
    assign _3628 = _3219 ? _3627 : _2258;
    assign _110 = _3628;
    always @(posedge _332) begin
        if (_330)
            _2258 <= _1338;
        else
            _2258 <= _110;
    end
    assign _6556 = { _2192,
                     _2180 };
    assign _6554 = { _2192,
                     _2175 };
    assign _6552 = { _2192,
                     _1249 };
    assign _111 = f_in_fetch;
    assign _112 = _3086;
    assign _113 = _2456;
    assign _6549 = ~ _113;
    assign _114 = _2505;
    assign _6548 = ~ _114;
    assign _2388 = _750[60:60];
    assign _2389 = f_in_eval & _2388;
    assign _115 = _2389;
    assign _3637 = _750[61:61];
    assign _3638 = _2190 & _3637;
    assign _3640 = _3638 ? _3297 : _2462;
    assign _3631 = _1316[2:2];
    assign _3630 = _3221 == _2473;
    assign _3632 = _3630 ? _3631 : _1122;
    assign _3633 = _3219 ? _3632 : _1122;
    assign _116 = _3633;
    always @(posedge _332) begin
        if (_330)
            _3636 <= _1122;
        else
            _3636 <= _116;
    end
    assign _3642 = _3636 ? _1122 : _3640;
    assign _3644 = _2184 ? _1122 : _3642;
    assign _117 = _3644;
    always @(posedge _332) begin
        if (_330)
            _2462 <= _1122;
        else
            _2462 <= _117;
    end
    assign _3664 = _120 + _3315;
    assign _3662 = _120 - _3315;
    assign _3665 = _2710 ? _3664 : _3662;
    assign _3016 = ~ _2456;
    assign _3650 = _1386[2:0];
    assign _3652 = _3650 == _3056;
    assign _3648 = _1300 == _3044;
    assign _3649 = _3646 & _3648;
    assign _3653 = _3649 & _3652;
    assign _3656 = _3653 ? _3297 : _1122;
    assign _118 = _3656;
    always @(posedge _332) begin
        if (_330)
            _3015 <= _1122;
        else
            _3015 <= _118;
    end
    assign _3017 = _3015 & _3016;
    assign _2708 = _120 == _3418;
    assign _2709 = ~ _2708;
    always @(posedge _332) begin
        if (_330)
            _3659 <= _1122;
        else
            _3659 <= f_viol_now;
    end
    assign _119 = _3659;
    assign _2710 = _119 & _2709;
    assign _3660 = _2710 ^ _3017;
    assign _3666 = _3660 ? _3665 : _120;
    always @(posedge _332) begin
        if (_330)
            _3669 <= _2473;
        else
            _3669 <= _3666;
    end
    assign _120 = _3669;
    assign _2456 = _120 == _2473;
    assign _2457 = ~ _2456;
    assign _3673 = _1316[4:0];
    assign _3671 = 4'b1101;
    assign _3670 = _1386[3:0];
    assign _3672 = _3670 == _3671;
    assign _3674 = _3672 ? _3673 : _2449;
    assign _3675 = _3308 ? _3674 : _2449;
    assign _121 = _3675;
    always @(posedge _332) begin
        if (_330)
            _2449 <= _2516;
        else
            _2449 <= _121;
    end
    assign _2450 = { gnd,
                     _2449 };
    assign _2451 = _2450 < _274;
    assign _2452 = ~ _2451;
    assign _2446 = _2437[5:5];
    assign _2453 = _2446 & _2452;
    assign _2436 = 6'b000000;
    assign _3680 = _1316[4:0];
    assign _3679 = _1316[7:7];
    assign _3681 = { _3679,
                     _3680 };
    assign _3677 = 4'b1100;
    assign _3676 = _1386[3:0];
    assign _3678 = _3676 == _3677;
    assign _3682 = _3678 ? _3681 : _2437;
    assign _3683 = _3308 ? _3682 : _2437;
    assign _122 = _3683;
    always @(posedge _332) begin
        if (_330)
            _2437 <= _2436;
        else
            _2437 <= _122;
    end
    assign _2438 = _2437[4:0];
    assign _2440 = _2438 == _2516;
    assign _2442 = _2440 ? _2522 : _2438;
    assign _2443 = { gnd,
                     _2442 };
    assign _2444 = _153 < _2443;
    assign _2445 = ~ _2444;
    assign _2454 = _2445 | _2453;
    assign _2458 = _2454 | _2457;
    assign _2459 = _2458 | _2393;
    assign _2463 = _2459 | _2462;
    assign _123 = _2463;
    assign _3689 = f_policy == _1388;
    assign _3691 = _3689 ? _3297 : _2393;
    assign _3687 = f_policy == _2192;
    assign _3693 = _3687 ? _3297 : _3691;
    assign _3694 = f_viol_now ? _3693 : _2393;
    assign _3695 = _1246 ? _2393 : _3694;
    assign _3685 = _339 == _1330;
    assign _3696 = _3685 ? _3695 : _2393;
    assign _3698 = _2184 ? _1122 : _3696;
    assign _124 = _3698;
    always @(posedge _332) begin
        if (_330)
            _2393 <= _1122;
        else
            _2393 <= _124;
    end
    assign _125 = _2393;
    assign _6481 = _2190 ? _1330 : _339;
    assign _6477 = _3714 ? _1329 : _339;
    assign _6468 = f_policy == _1388;
    assign _6470 = _6468 ? _2192 : _339;
    assign _6467 = f_policy == _1330;
    assign _6472 = _6467 ? _1329 : _6470;
    assign _6466 = f_policy == _2192;
    assign _6474 = _6466 ? _2192 : _6472;
    assign _6475 = f_viol_now ? _6474 : _339;
    assign _1241 = f_chgmask3 & f_multi_eff;
    assign _1243 = _1241 == _1338;
    assign _1234 = _1194 == _1119;
    assign _1229 = 16'b0000000000000000;
    assign _1230 = _1194 == _1229;
    assign _1231 = _1230 & _1211;
    assign _1228 = _1170 == _1190;
    assign _1232 = _1228 | _1231;
    assign _1235 = _1169 ? _1234 : _1232;
    assign _1225 = _656[3:0];
    assign _1227 = _1225 == _2473;
    assign _1236 = _1227 | _1235;
    assign _1223 = _1194 == _1119;
    assign _1219 = _1194 == _1229;
    assign _1220 = _1219 & _1211;
    assign _1217 = _1170 == _1190;
    assign _1221 = _1217 | _1220;
    assign _1224 = _1169 ? _1223 : _1221;
    assign _1215 = _1181 == _1119;
    always @(posedge _332) begin
        if (_330)
            _1109 <= _1130;
        else
            _1109 <= _1106;
    end
    assign _1210 = { _1137,
                     _1109 };
    assign _1211 = _1167 < _1210;
    assign _1208 = _1181 == _1229;
    assign _1212 = _1208 & _1211;
    assign _1206 = _1170 == _1178;
    assign _1213 = _1206 | _1212;
    assign _1216 = _1169 ? _1215 : _1213;
    assign _1205 = _767[104:103];
    always @* begin
        case (_1205)
        0:
            _1237 <= vdd;
        1:
            _1237 <= _1216;
        2:
            _1237 <= _1224;
        default:
            _1237 <= _1236;
        endcase
    end
    assign _1204 = ~ _700;
    assign _1238 = _1204 | _1237;
    assign _1201 = _767[62:62];
    assign _1199 = _767[61:58];
    always @* begin
        case (_1199)
        0:
            _1200 <= vdd;
        1:
            _1200 <= _641;
        2:
            _1200 <= _645;
        3:
            _1200 <= _649;
        4:
            _1200 <= _651;
        5:
            _1200 <= _653;
        6:
            _1200 <= _657;
        7:
            _1200 <= _663;
        8:
            _1200 <= _668;
        9:
            _1200 <= _671;
        10:
            _1200 <= _674;
        11:
            _1200 <= _677;
        12:
            _1200 <= _682;
        13:
            _1200 <= _685;
        14:
            _1200 <= _688;
        default:
            _1200 <= _691;
        endcase
    end
    assign _1202 = _1200 ^ _1201;
    assign _1194 = _767[57:42];
    assign _1196 = _1194 == _1119;
    assign _1189 = 17'b00000000000000000;
    assign _1185 = _1067[57:42];
    assign _1186 = { gnd,
                     _1185 };
    assign _1187 = _1186 + _1174;
    always @(posedge _332) begin
        if (_330)
            _1190 <= _1189;
        else
            _1190 <= _1187;
    end
    assign _1191 = _1190 < _1170;
    assign _1192 = ~ _1191;
    assign _1181 = _767[41:26];
    assign _1183 = _1181 == _1229;
    assign _1098 = _1068[0:0];
    assign _1100 = _1098 ? _603 : _1130;
    assign _1095 = _1068[1:1];
    assign _1097 = _1095 ? _582 : _1130;
    assign _1101 = _1097 < _1100;
    assign _1102 = _1101 ? _1100 : _1097;
    assign _1090 = _1068[2:2];
    assign _1092 = _1090 ? _559 : _1130;
    assign _1087 = _1068[3:3];
    assign _1089 = _1087 ? _538 : _1130;
    assign _1093 = _1089 < _1092;
    assign _1094 = _1093 ? _1092 : _1089;
    assign _1103 = _1094 < _1102;
    assign _1104 = _1103 ? _1102 : _1094;
    assign _1080 = _1068[4:4];
    assign _1082 = _1080 ? _513 : _1130;
    assign _1077 = _1068[5:5];
    assign _1079 = _1077 ? _492 : _1130;
    assign _1083 = _1079 < _1082;
    assign _1084 = _1083 ? _1082 : _1079;
    assign _1072 = _1068[6:6];
    assign _1074 = _1072 ? _469 : _1130;
    assign _1068 = _1067[23:16];
    assign _1069 = _1068[7:7];
    assign _1071 = _1069 ? _448 : _1130;
    assign _1075 = _1071 < _1074;
    assign _1076 = _1075 ? _1074 : _1071;
    assign _1085 = _1076 < _1084;
    assign _1086 = _1085 ? _1084 : _1076;
    assign _1105 = _1086 < _1104;
    assign _1106 = _1105 ? _1104 : _1086;
    assign _1173 = 14'b00000000000000;
    assign _1174 = { _1173,
                     _1106 };
    assign _1067 = _423[511:400];
    assign _1171 = _1067[41:26];
    assign _1172 = { gnd,
                     _1171 };
    assign _1175 = _1172 + _1174;
    always @(posedge _332) begin
        if (_330)
            _1178 <= _1189;
        else
            _1178 <= _1175;
    end
    assign _1170 = { gnd,
                     _1167 };
    assign _1179 = _1170 < _1178;
    assign _1180 = ~ _1179;
    assign _1184 = _1180 | _1183;
    assign _1193 = _1184 & _1192;
    assign _1112 = _767[25:24];
    always @* begin
        case (_1112)
        0:
            _1167 <= _390;
        1:
            _1167 <= _393;
        2:
            _1167 <= _396;
        default:
            _1167 <= _396;
        endcase
    end
    assign _1169 = _1167 == _1119;
    assign _1197 = _1169 ? _1196 : _1193;
    assign _1161 = f_changed_all & f_chgmask3;
    assign _1163 = _1161 == _1338;
    assign _1164 = ~ _1163;
    assign _1160 = f_chgmask3 == _1338;
    assign _1165 = _1160 | _1164;
    assign _1154 = _767[7:0];
    assign _1152 = _767[15:8];
    assign _1153 = _362 ^ _1152;
    assign _1155 = _1153 & _1154;
    assign _1157 = _1155 == _1338;
    assign _1158 = f_valid3 & _1157;
    assign _1166 = _1158 & _1165;
    assign _1198 = _1166 & _1197;
    assign _1203 = _1198 & _1202;
    assign _1239 = _1203 & _1238;
    assign _1240 = f_in_eval & _1239;
    assign _1244 = _1240 & _1243;
    assign f_fire3 = _1244 & _782;
    assign _746 = f_chgmask0 & f_multi_eff;
    assign _748 = _746 == _1338;
    assign _734 = _631 == _1119;
    assign _730 = _631 == _1229;
    assign _731 = _730 & _711;
    assign _728 = _401 == _627;
    assign _732 = _728 | _731;
    assign _735 = _399 ? _734 : _732;
    assign _725 = _656[3:0];
    assign _727 = _725 == _2473;
    assign _736 = _727 | _735;
    assign _723 = _631 == _1119;
    assign _719 = _631 == _1229;
    assign _720 = _719 & _711;
    assign _717 = _401 == _627;
    assign _721 = _717 | _720;
    assign _724 = _399 ? _723 : _721;
    assign _715 = _618 == _1119;
    always @(posedge _332) begin
        if (_330)
            _709 <= _1130;
        else
            _709 <= _610;
    end
    assign _710 = { _1137,
                    _709 };
    assign _711 = _397 < _710;
    assign _705 = _618 == _1229;
    assign _712 = _705 & _711;
    assign _703 = _401 == _615;
    assign _713 = _703 | _712;
    assign _716 = _399 ? _715 : _713;
    assign _702 = _355[104:103];
    always @* begin
        case (_702)
        0:
            _737 <= vdd;
        1:
            _737 <= _716;
        2:
            _737 <= _724;
        default:
            _737 <= _736;
        endcase
    end
    assign _701 = ~ _700;
    assign _738 = _701 | _737;
    assign _693 = _355[62:62];
    assign _636 = _355[61:58];
    always @* begin
        case (_636)
        0:
            _692 <= vdd;
        1:
            _692 <= _641;
        2:
            _692 <= _645;
        3:
            _692 <= _649;
        4:
            _692 <= _651;
        5:
            _692 <= _653;
        6:
            _692 <= _657;
        7:
            _692 <= _663;
        8:
            _692 <= _668;
        9:
            _692 <= _671;
        10:
            _692 <= _674;
        11:
            _692 <= _677;
        12:
            _692 <= _682;
        13:
            _692 <= _685;
        14:
            _692 <= _688;
        default:
            _692 <= _691;
        endcase
    end
    assign _694 = _692 ^ _693;
    assign _631 = _355[57:42];
    assign _633 = _631 == _1119;
    assign _622 = _424[57:42];
    assign _623 = { gnd,
                    _622 };
    assign _624 = _623 + _611;
    always @(posedge _332) begin
        if (_330)
            _627 <= _1189;
        else
            _627 <= _624;
    end
    assign _628 = _627 < _401;
    assign _629 = ~ _628;
    assign _618 = _355[41:26];
    assign _620 = _618 == _1229;
    assign _584 = _428[0:0];
    assign _604 = _584 ? _603 : _1130;
    assign _563 = _428[1:1];
    assign _583 = _563 ? _582 : _1130;
    assign _605 = _583 < _604;
    assign _606 = _605 ? _604 : _583;
    assign _540 = _428[2:2];
    assign _560 = _540 ? _559 : _1130;
    assign _519 = _428[3:3];
    assign _539 = _519 ? _538 : _1130;
    assign _561 = _539 < _560;
    assign _562 = _561 ? _560 : _539;
    assign _607 = _562 < _606;
    assign _608 = _607 ? _606 : _562;
    assign _494 = _428[4:4];
    assign _514 = _494 ? _513 : _1130;
    assign _473 = _428[5:5];
    assign _493 = _473 ? _492 : _1130;
    assign _515 = _493 < _514;
    assign _516 = _515 ? _514 : _493;
    assign _450 = _428[6:6];
    assign _470 = _450 ? _469 : _1130;
    assign _428 = _424[23:16];
    assign _429 = _428[7:7];
    assign _449 = _429 ? _448 : _1130;
    assign _471 = _449 < _470;
    assign _472 = _471 ? _470 : _449;
    assign _517 = _472 < _516;
    assign _518 = _517 ? _516 : _472;
    assign _609 = _518 < _608;
    assign _610 = _609 ? _608 : _518;
    assign _611 = { _1173,
                    _610 };
    assign _424 = _423[175:64];
    assign _425 = _424[41:26];
    assign _426 = { gnd,
                    _425 };
    assign _612 = _426 + _611;
    always @(posedge _332) begin
        if (_330)
            _615 <= _1189;
        else
            _615 <= _612;
    end
    assign _401 = { gnd,
                    _397 };
    assign _616 = _401 < _615;
    assign _617 = ~ _616;
    assign _621 = _617 | _620;
    assign _630 = _621 & _629;
    assign _387 = _355[25:24];
    always @* begin
        case (_387)
        0:
            _397 <= _390;
        1:
            _397 <= _393;
        2:
            _397 <= _396;
        default:
            _397 <= _396;
        endcase
    end
    assign _399 = _397 == _1119;
    assign _634 = _399 ? _633 : _630;
    assign _381 = f_changed_all & f_chgmask0;
    assign _383 = _381 == _1338;
    assign _384 = ~ _383;
    assign _372 = f_chgmask0 == _1338;
    assign _385 = _372 | _384;
    assign _365 = _355[7:0];
    assign _363 = _355[15:8];
    assign _364 = _362 ^ _363;
    assign _366 = _364 & _365;
    assign _368 = _366 == _1338;
    assign _6205 = f_beat + _3032;
    assign _3715 = _3714 ? _3712 : _1258;
    assign _3702 = _2184 ? _2180 : _3701;
    assign _126 = _3702;
    always @(posedge _332) begin
        if (_330)
            _3701 <= _2436;
        else
            _3701 <= _126;
    end
    assign _3705 = f_policy == _1330;
    assign _3706 = _3705 ? _3701 : _1258;
    assign _3707 = f_viol_now ? _3706 : _1258;
    assign _3716 = _1246 ? _3715 : _3707;
    assign _3703 = _339 == _1330;
    assign _3717 = _3703 ? _3716 : _1258;
    assign _3718 = _2184 ? _2175 : _3717;
    assign _127 = _3718;
    always @(posedge _332) begin
        if (_330)
            _1258 <= _2436;
        else
            _1258 <= _127;
    end
    assign _3711 = _767[110:105];
    assign _3710 = _761[110:105];
    assign _3709 = _755[110:105];
    assign _3708 = _355[110:105];
    always @* begin
        case (f_winner)
        0:
            _3712 <= _3708;
        1:
            _3712 <= _3709;
        2:
            _3712 <= _3710;
        default:
            _3712 <= _3711;
        endcase
    end
    assign _3713 = _3712 == _1258;
    assign _3714 = ~ _3713;
    assign _6201 = _3714 ? _1130 : f_beat;
    assign _6196 = f_policy == _1330;
    assign _6198 = _6196 ? _1130 : f_beat;
    assign _2411 = f_changed_all & f_watch;
    assign _2413 = _2411 == _1338;
    assign _2414 = ~ _2413;
    assign _2409 = ~ _1246;
    assign _2410 = f_in_eval & _2409;
    assign f_unexp_now = _2410 & _2414;
    assign _3722 = ~ f_amb_now;
    assign _3723 = _2408 & _3722;
    assign _3725 = _3723 ? _3297 : _3721;
    assign _3726 = _1246 ? _3721 : _3725;
    assign _3721 = _2191 ? _1122 : _2406;
    assign _3719 = _339 == _1330;
    assign _3727 = _3719 ? _3726 : _3721;
    assign _128 = _3727;
    always @(posedge _332) begin
        if (_330)
            _2406 <= _1122;
        else
            _2406 <= _128;
    end
    assign _2407 = ~ _2406;
    assign _6187 = 16'b0000000000000001;
    assign _6188 = _390 + _6187;
    assign _6184 = _390 == _1119;
    assign _6185 = ~ _6184;
    assign _6186 = _6145 & _6185;
    assign _6189 = _6186 ? _6188 : _390;
    assign _6129 = _750[26:24];
    assign _6127 = _767[93:91];
    assign _6126 = _761[93:91];
    assign _6125 = _755[93:91];
    assign _6124 = _355[93:91];
    assign _1055 = f_chgmask2 & f_multi_eff;
    assign _1057 = _1055 == _1338;
    assign _1048 = _1005 == _1119;
    assign _1044 = _1005 == _1229;
    assign _1045 = _1044 & _1025;
    assign _1042 = _941 == _1001;
    assign _1046 = _1042 | _1045;
    assign _1049 = _940 ? _1048 : _1046;
    assign _1039 = _656[3:0];
    assign _1041 = _1039 == _2473;
    assign _1050 = _1041 | _1049;
    assign _1037 = _1005 == _1119;
    assign _1033 = _1005 == _1229;
    assign _1034 = _1033 & _1025;
    assign _1031 = _941 == _1001;
    assign _1035 = _1031 | _1034;
    assign _1038 = _940 ? _1037 : _1035;
    assign _1029 = _992 == _1119;
    always @(posedge _332) begin
        if (_330)
            _1023 <= _1130;
        else
            _1023 <= _984;
    end
    assign _1024 = { _1137,
                     _1023 };
    assign _1025 = _938 < _1024;
    assign _1019 = _992 == _1229;
    assign _1026 = _1019 & _1025;
    assign _1017 = _941 == _989;
    assign _1027 = _1017 | _1026;
    assign _1030 = _940 ? _1029 : _1027;
    assign _1016 = _761[104:103];
    always @* begin
        case (_1016)
        0:
            _1051 <= vdd;
        1:
            _1051 <= _1030;
        2:
            _1051 <= _1038;
        default:
            _1051 <= _1050;
        endcase
    end
    assign _1015 = ~ _700;
    assign _1052 = _1015 | _1051;
    assign _1012 = _761[62:62];
    assign _1010 = _761[61:58];
    always @* begin
        case (_1010)
        0:
            _1011 <= vdd;
        1:
            _1011 <= _641;
        2:
            _1011 <= _645;
        3:
            _1011 <= _649;
        4:
            _1011 <= _651;
        5:
            _1011 <= _653;
        6:
            _1011 <= _657;
        7:
            _1011 <= _663;
        8:
            _1011 <= _668;
        9:
            _1011 <= _671;
        10:
            _1011 <= _674;
        11:
            _1011 <= _677;
        12:
            _1011 <= _682;
        13:
            _1011 <= _685;
        14:
            _1011 <= _688;
        default:
            _1011 <= _691;
        endcase
    end
    assign _1013 = _1011 ^ _1012;
    assign _1005 = _761[57:42];
    assign _1007 = _1005 == _1119;
    assign _996 = _942[57:42];
    assign _997 = { gnd,
                    _996 };
    assign _998 = _997 + _985;
    always @(posedge _332) begin
        if (_330)
            _1001 <= _1189;
        else
            _1001 <= _998;
    end
    assign _1002 = _1001 < _941;
    assign _1003 = ~ _1002;
    assign _992 = _761[41:26];
    assign _994 = _992 == _1229;
    assign _976 = _946[0:0];
    assign _978 = _976 ? _603 : _1130;
    assign _973 = _946[1:1];
    assign _975 = _973 ? _582 : _1130;
    assign _979 = _975 < _978;
    assign _980 = _979 ? _978 : _975;
    assign _968 = _946[2:2];
    assign _970 = _968 ? _559 : _1130;
    assign _965 = _946[3:3];
    assign _967 = _965 ? _538 : _1130;
    assign _971 = _967 < _970;
    assign _972 = _971 ? _970 : _967;
    assign _981 = _972 < _980;
    assign _982 = _981 ? _980 : _972;
    assign _958 = _946[4:4];
    assign _960 = _958 ? _513 : _1130;
    assign _955 = _946[5:5];
    assign _957 = _955 ? _492 : _1130;
    assign _961 = _957 < _960;
    assign _962 = _961 ? _960 : _957;
    assign _950 = _946[6:6];
    assign _952 = _950 ? _469 : _1130;
    assign _946 = _942[23:16];
    assign _947 = _946[7:7];
    assign _949 = _947 ? _448 : _1130;
    assign _953 = _949 < _952;
    assign _954 = _953 ? _952 : _949;
    assign _963 = _954 < _962;
    assign _964 = _963 ? _962 : _954;
    assign _983 = _964 < _982;
    assign _984 = _983 ? _982 : _964;
    assign _985 = { _1173,
                    _984 };
    assign _942 = _423[399:288];
    assign _943 = _942[41:26];
    assign _944 = { gnd,
                    _943 };
    assign _986 = _944 + _985;
    always @(posedge _332) begin
        if (_330)
            _989 <= _1189;
        else
            _989 <= _986;
    end
    assign _941 = { gnd,
                    _938 };
    assign _990 = _941 < _989;
    assign _991 = ~ _990;
    assign _995 = _991 | _994;
    assign _1004 = _995 & _1003;
    assign _937 = _761[25:24];
    always @* begin
        case (_937)
        0:
            _938 <= _390;
        1:
            _938 <= _393;
        2:
            _938 <= _396;
        default:
            _938 <= _396;
        endcase
    end
    assign _940 = _938 == _1119;
    assign _1008 = _940 ? _1007 : _1004;
    assign _931 = f_changed_all & f_chgmask2;
    assign _933 = _931 == _1338;
    assign _934 = ~ _933;
    assign _930 = f_chgmask2 == _1338;
    assign _935 = _930 | _934;
    assign _924 = _761[7:0];
    assign _922 = _761[15:8];
    assign _923 = _362 ^ _922;
    assign _925 = _923 & _924;
    assign _927 = _925 == _1338;
    assign _928 = f_valid2 & _927;
    assign _936 = _928 & _935;
    assign _1009 = _936 & _1008;
    assign _1014 = _1009 & _1013;
    assign _1053 = _1014 & _1052;
    assign _1054 = f_in_eval & _1053;
    assign _1058 = _1054 & _1057;
    assign f_fire2 = _1058 & _782;
    assign _1062 = f_fire2 ? _1330 : _1388;
    assign f_policy = _750[59:58];
    assign _781 = f_policy == _1329;
    assign f_chgmask3 = _767[23:16];
    assign f_valid3 = _767[111:111];
    assign _771 = f_valid3 ? f_chgmask3 : _1338;
    assign f_chgmask2 = _761[23:16];
    assign f_valid2 = _761[111:111];
    assign _765 = f_valid2 ? f_chgmask2 : _1338;
    assign _759 = f_valid1 ? f_chgmask1 : _1338;
    assign f_chgmask0 = _355[23:16];
    assign _753 = f_valid0 ? f_chgmask0 : _1338;
    assign f_watch = _750[57:50];
    assign _754 = f_watch | _753;
    assign _760 = _754 | _759;
    assign _766 = _760 | _765;
    assign f_relevant = _766 | _771;
    assign _773 = f_multi_eff & f_relevant;
    assign _775 = _773 == _1338;
    assign _776 = ~ _775;
    assign f_amb_now = f_in_eval & _776;
    assign _778 = ~ f_amb_now;
    assign _782 = _778 | _781;
    assign _744 = _375 & f_chg_now;
    assign _3732 = _375 & f_chg_now;
    assign _3733 = _743 | _3732;
    assign _3729 = _339 == _1330;
    assign _3731 = _3729 ? _1338 : _743;
    assign _3728 = _339 == _1329;
    assign _3734 = _3728 ? _3733 : _3731;
    assign _3736 = _2184 ? _1338 : _3734;
    assign _129 = _3736;
    always @(posedge _332) begin
        if (_330)
            _743 <= _1338;
        else
            _743 <= _129;
    end
    assign f_multi_eff = _743 | _744;
    assign _917 = f_chgmask1 & f_multi_eff;
    assign _919 = _917 == _1338;
    assign _910 = _867 == _1119;
    assign _906 = _867 == _1229;
    assign _907 = _906 & _887;
    assign _904 = _803 == _863;
    assign _908 = _904 | _907;
    assign _911 = _802 ? _910 : _908;
    assign _901 = _656[3:0];
    assign _903 = _901 == _2473;
    assign _912 = _903 | _911;
    assign _899 = _867 == _1119;
    assign _895 = _867 == _1229;
    assign _896 = _895 & _887;
    assign _893 = _803 == _863;
    assign _897 = _893 | _896;
    assign _900 = _802 ? _899 : _897;
    assign _891 = _854 == _1119;
    always @(posedge _332) begin
        if (_330)
            _885 <= _1130;
        else
            _885 <= _846;
    end
    assign _886 = { _1137,
                    _885 };
    assign _887 = _800 < _886;
    assign _881 = _854 == _1229;
    assign _888 = _881 & _887;
    assign _879 = _803 == _851;
    assign _889 = _879 | _888;
    assign _892 = _802 ? _891 : _889;
    assign _878 = _755[104:103];
    always @* begin
        case (_878)
        0:
            _913 <= vdd;
        1:
            _913 <= _892;
        2:
            _913 <= _900;
        default:
            _913 <= _912;
        endcase
    end
    assign _3737 = _1249[1:0];
    assign _3738 = _2184 ? _3737 : _698;
    assign _130 = _3738;
    always @(posedge _332) begin
        if (_330)
            _698 <= _2192;
        else
            _698 <= _130;
    end
    assign _700 = _698 == _1330;
    assign _877 = ~ _700;
    assign _914 = _877 | _913;
    assign _874 = _755[62:62];
    assign _3742 = _3394 ? _3297 : _3740;
    assign _3740 = _3378 ? _3297 : _691;
    assign _3743 = _1971 ? _3742 : _3740;
    assign _3745 = _3364 ? _1122 : _3743;
    assign _3747 = _3133 ? _1122 : _3745;
    assign _131 = _3747;
    always @(posedge _332) begin
        if (_330)
            _691 <= _1122;
        else
            _691 <= _131;
    end
    assign _3762 = _3754 ^ _3761;
    assign _3770 = _3762 & _3769;
    assign _3772 = _3770 == _1229;
    assign _3749 = ~ _3748;
    assign _3773 = _3749 & _3772;
    assign _3775 = _3773 ? _3297 : _688;
    assign _3776 = _1985 ? _3775 : _688;
    assign _3777 = _3394 ? _688 : _3776;
    assign _3778 = _1971 ? _3777 : _688;
    assign _3780 = _3364 ? _1122 : _3778;
    assign _3782 = _3133 ? _1122 : _3780;
    assign _132 = _3782;
    always @(posedge _332) begin
        if (_330)
            _688 <= _1122;
        else
            _688 <= _132;
    end
    assign _3790 = _268[1:1];
    assign _3791 = ~ _3790;
    assign _3786 = _1386[4:0];
    assign _3788 = _3786 == _2624;
    assign _3783 = _1386[5:5];
    assign _3785 = _3783 == _3297;
    assign _3789 = _3785 & _3788;
    assign _3792 = _3789 & _3791;
    assign _3793 = _3792 ? _1316 : _3768;
    assign _3794 = _3571 ? _3793 : _3768;
    assign _133 = _3794;
    always @(posedge _332) begin
        if (_330)
            _3768 <= _1338;
        else
            _3768 <= _133;
    end
    assign _3802 = _268[1:1];
    assign _3803 = ~ _3802;
    assign _3798 = _1386[4:0];
    assign _3800 = _3798 == _2630;
    assign _3795 = _1386[5:5];
    assign _3797 = _3795 == _3297;
    assign _3801 = _3797 & _3800;
    assign _3804 = _3801 & _3803;
    assign _3805 = _3804 ? _1316 : _3765;
    assign _3806 = _3571 ? _3805 : _3765;
    assign _134 = _3806;
    always @(posedge _332) begin
        if (_330)
            _3765 <= _1338;
        else
            _3765 <= _134;
    end
    assign _3769 = { _3765,
                     _3768 };
    assign _3814 = _268[1:1];
    assign _3815 = ~ _3814;
    assign _3810 = _1386[4:0];
    assign _3812 = _3810 == _2612;
    assign _3807 = _1386[5:5];
    assign _3809 = _3807 == _3297;
    assign _3813 = _3809 & _3812;
    assign _3816 = _3813 & _3815;
    assign _3817 = _3816 ? _1316 : _3760;
    assign _3818 = _3571 ? _3817 : _3760;
    assign _135 = _3818;
    always @(posedge _332) begin
        if (_330)
            _3760 <= _1338;
        else
            _3760 <= _135;
    end
    assign _3826 = _268[1:1];
    assign _3827 = ~ _3826;
    assign _3822 = _1386[4:0];
    assign _3824 = _3822 == _2618;
    assign _3819 = _1386[5:5];
    assign _3821 = _3819 == _3297;
    assign _3825 = _3821 & _3824;
    assign _3828 = _3825 & _3827;
    assign _3829 = _3828 ? _1316 : _3757;
    assign _3830 = _3571 ? _3829 : _3757;
    assign _136 = _3830;
    always @(posedge _332) begin
        if (_330)
            _3757 <= _1338;
        else
            _3757 <= _136;
    end
    assign _3761 = { _3757,
                     _3760 };
    assign _3869 = g_crc_0[31:16];
    assign _3870 = _3869 ^ _3761;
    assign _3871 = _3870 & _3769;
    assign _3873 = _3871 == _1229;
    assign _3844 = _2091 == _3843;
    assign _3845 = ~ _3844;
    assign _3847 = _3837 ? _3846 : g_crc_bad;
    assign _3848 = _1985 ? _3847 : g_crc_bad;
    assign _3849 = _3394 ? g_crc_bad : _3848;
    assign _3850 = _1971 ? _3849 : g_crc_bad;
    assign _3852 = _3364 ? _1122 : _3850;
    assign _137 = _3852;
    always @(posedge _332) begin
        if (_330)
            g_crc_bad <= _1122;
        else
            g_crc_bad <= _137;
    end
    assign _3846 = g_crc_bad | _3845;
    assign _3863 = ~ _3846;
    assign _3861 = 6'b000001;
    assign _3862 = g_left_0 == _3861;
    assign _3864 = _3862 ? _3863 : _685;
    assign _3865 = _3837 ? _3864 : _685;
    assign _3866 = _1985 ? _3865 : _685;
    assign _3867 = _3394 ? _685 : _3866;
    assign _3868 = _1971 ? _3867 : _685;
    assign _3856 = ~ _3133;
    assign _3854 = ~ _3364;
    assign _3853 = _2026 & _3748;
    assign _3855 = _3853 & _3854;
    assign _3857 = _3855 & _3856;
    assign _138 = _3857;
    always @(posedge _332) begin
        if (_330)
            g_resid_chk <= _1122;
        else
            g_resid_chk <= _138;
    end
    assign _3874 = g_resid_chk ? _3873 : _3868;
    assign _3876 = _3364 ? _1122 : _3874;
    assign _3878 = _3133 ? _1122 : _3876;
    assign _139 = _3878;
    always @(posedge _332) begin
        if (_330)
            _685 <= _1122;
        else
            _685 <= _139;
    end
    assign _3882 = _3355 ? _3297 : _3880;
    assign _3880 = _3339 ? _3297 : _677;
    assign _3883 = _1739 ? _3882 : _3880;
    assign _3885 = _3325 ? _1122 : _3883;
    assign _3887 = _3091 ? _1122 : _3885;
    assign _140 = _3887;
    always @(posedge _332) begin
        if (_330)
            _677 <= _1122;
        else
            _677 <= _140;
    end
    assign _3902 = _3894 ^ _3901;
    assign _3910 = _3902 & _3909;
    assign _3912 = _3910 == _1229;
    assign _3889 = ~ _3888;
    assign _3913 = _3889 & _3912;
    assign _3915 = _3913 ? _3297 : _674;
    assign _3916 = _1753 ? _3915 : _674;
    assign _3917 = _3355 ? _674 : _3916;
    assign _3918 = _1739 ? _3917 : _674;
    assign _3920 = _3325 ? _1122 : _3918;
    assign _3922 = _3091 ? _1122 : _3920;
    assign _141 = _3922;
    always @(posedge _332) begin
        if (_330)
            _674 <= _1122;
        else
            _674 <= _141;
    end
    assign _3930 = _268[0:0];
    assign _3931 = ~ _3930;
    assign _3926 = _1386[4:0];
    assign _3928 = _3926 == _2624;
    assign _3923 = _1386[5:5];
    assign _3925 = _3923 == _1122;
    assign _3929 = _3925 & _3928;
    assign _3932 = _3929 & _3931;
    assign _3933 = _3932 ? _1316 : _3908;
    assign _3934 = _3571 ? _3933 : _3908;
    assign _142 = _3934;
    always @(posedge _332) begin
        if (_330)
            _3908 <= _1338;
        else
            _3908 <= _142;
    end
    assign _3942 = _268[0:0];
    assign _3943 = ~ _3942;
    assign _3938 = _1386[4:0];
    assign _3940 = _3938 == _2630;
    assign _3935 = _1386[5:5];
    assign _3937 = _3935 == _1122;
    assign _3941 = _3937 & _3940;
    assign _3944 = _3941 & _3943;
    assign _3945 = _3944 ? _1316 : _3905;
    assign _3946 = _3571 ? _3945 : _3905;
    assign _143 = _3946;
    always @(posedge _332) begin
        if (_330)
            _3905 <= _1338;
        else
            _3905 <= _143;
    end
    assign _3909 = { _3905,
                     _3908 };
    assign _3954 = _268[0:0];
    assign _3955 = ~ _3954;
    assign _3950 = _1386[4:0];
    assign _3952 = _3950 == _2612;
    assign _3947 = _1386[5:5];
    assign _3949 = _3947 == _1122;
    assign _3953 = _3949 & _3952;
    assign _3956 = _3953 & _3955;
    assign _3957 = _3956 ? _1316 : _3900;
    assign _3958 = _3571 ? _3957 : _3900;
    assign _144 = _3958;
    always @(posedge _332) begin
        if (_330)
            _3900 <= _1338;
        else
            _3900 <= _144;
    end
    assign _3966 = _268[0:0];
    assign _3967 = ~ _3966;
    assign _3962 = _1386[4:0];
    assign _3964 = _3962 == _2618;
    assign _3959 = _1386[5:5];
    assign _3961 = _3959 == _1122;
    assign _3965 = _3961 & _3964;
    assign _3968 = _3965 & _3967;
    assign _3969 = _3968 ? _1316 : _3897;
    assign _3970 = _3571 ? _3969 : _3897;
    assign _145 = _3970;
    always @(posedge _332) begin
        if (_330)
            _3897 <= _1338;
        else
            _3897 <= _145;
    end
    assign _3901 = { _3897,
                     _3900 };
    assign _4009 = g_crc[31:16];
    assign _4010 = _4009 ^ _3901;
    assign _4011 = _4010 & _3909;
    assign _4013 = _4011 == _1229;
    assign _3984 = _1859 == _3983;
    assign _3985 = ~ _3984;
    assign _3987 = _3977 ? _3986 : g_crc_bad_0;
    assign _3988 = _1753 ? _3987 : g_crc_bad_0;
    assign _3989 = _3355 ? g_crc_bad_0 : _3988;
    assign _3990 = _1739 ? _3989 : g_crc_bad_0;
    assign _3992 = _3325 ? _1122 : _3990;
    assign _146 = _3992;
    always @(posedge _332) begin
        if (_330)
            g_crc_bad_0 <= _1122;
        else
            g_crc_bad_0 <= _146;
    end
    assign _3986 = g_crc_bad_0 | _3985;
    assign _4003 = ~ _3986;
    assign _4002 = g_left == _3861;
    assign _4004 = _4002 ? _4003 : _671;
    assign _4005 = _3977 ? _4004 : _671;
    assign _4006 = _1753 ? _4005 : _671;
    assign _4007 = _3355 ? _671 : _4006;
    assign _4008 = _1739 ? _4007 : _671;
    assign _3996 = ~ _3091;
    assign _3994 = ~ _3325;
    assign _3993 = _1794 & _3888;
    assign _3995 = _3993 & _3994;
    assign _3997 = _3995 & _3996;
    assign _147 = _3997;
    always @(posedge _332) begin
        if (_330)
            g_resid_chk_0 <= _1122;
        else
            g_resid_chk_0 <= _147;
    end
    assign _4014 = g_resid_chk_0 ? _4013 : _4008;
    assign _4016 = _3325 ? _1122 : _4014;
    assign _4018 = _3091 ? _1122 : _4016;
    assign _148 = _4018;
    always @(posedge _332) begin
        if (_330)
            _671 <= _1122;
        else
            _671 <= _148;
    end
    assign _4019 = 4'b0101;
    assign _4020 = _3221 == _4019;
    assign _4021 = _4020 ? _1316 : _661;
    assign _4022 = _3219 ? _4021 : _661;
    assign _149 = _4022;
    always @(posedge _332) begin
        if (_330)
            _661 <= _1338;
        else
            _661 <= _149;
    end
    assign _662 = _661[6:0];
    assign _658 = _648[7:1];
    assign _663 = _658 == _662;
    assign _655 = 16'b1010110011100001;
    assign _4027 = _656[10:10];
    assign _4026 = _656[12:12];
    assign _4028 = _4026 ^ _4027;
    assign _4025 = _656[13:13];
    assign _4029 = _4025 ^ _4028;
    assign _4024 = _656[15:15];
    assign _4030 = _4024 ^ _4029;
    assign _4023 = _656[14:0];
    assign _4031 = { _4023,
                     _4030 };
    assign _150 = _4031;
    always @(posedge _332) begin
        if (_330)
            _656 <= _655;
        else
            _656 <= _150;
    end
    assign _657 = _656[0:0];
    assign _652 = 6'b100000;
    assign _4050 = _153 + _3861;
    assign _4048 = _153 - _3861;
    assign _4051 = _2494 ? _4050 : _4048;
    assign _2505 = _153 == _2436;
    assign _2506 = ~ _2505;
    assign _4033 = _1300 == _3056;
    assign _3645 = _1287 & _1292;
    assign _3646 = _3645 & _1297;
    assign _4034 = _3646 & _4033;
    assign _4037 = _4034 ? _3297 : _1122;
    assign _151 = _4037;
    always @(posedge _332) begin
        if (_330)
            _2503 <= _1122;
        else
            _2503 <= _151;
    end
    assign _2507 = _2503 & _2506;
    assign _2493 = ~ _653;
    assign _4044 = ~ _4043;
    assign _4040 = _3161 | f_eng_push;
    assign _4038 = _3119 | _3122;
    assign _4039 = _3083 | _4038;
    assign _4041 = _4039 | _4040;
    assign _4045 = _4041 & _4044;
    assign f_rx_push = _4045;
    assign _2494 = f_rx_push & _2493;
    assign _4046 = _2494 ^ _2507;
    assign _4052 = _4046 ? _4051 : _153;
    always @(posedge _332) begin
        if (_330)
            _4055 <= _2436;
        else
            _4055 <= _4052;
    end
    assign _153 = _4055;
    assign _653 = _153 == _652;
    assign _649 = _648[0:0];
    assign _5940 = _644[7:1];
    assign _5941 = { vdd,
                     _5940 };
    assign _5938 = _5930[7:7];
    assign _5937 = _5930[6:6];
    assign _5936 = _5930[5:5];
    assign _5935 = _5930[4:4];
    assign _5934 = _5930[3:3];
    assign _5933 = _5930[2:2];
    assign _5932 = _5930[1:1];
    assign _5931 = _5930[0:0];
    assign _5939 = { _5931,
                     _5932,
                     _5933,
                     _5934,
                     _5935,
                     _5936,
                     _5937,
                     _5938 };
    assign _5923 = _274 + _3861;
    assign _5921 = _274 - _3861;
    assign _5924 = _4080 ? _5923 : _5921;
    assign _3086 = _274 == _652;
    assign _4079 = ~ _3086;
    assign _4076 = ~ _3084;
    assign _4061 = _4058 ? _3297 : _1122;
    assign _154 = _4061;
    always @(posedge _332) begin
        if (_330)
            _3468 <= _1122;
        else
            _3468 <= _154;
    end
    assign _4077 = _3468 & _4076;
    assign _3081 = _1415 & _1419;
    assign _3082 = ~ _3081;
    assign _1833 = ~ _1794;
    assign _1827 = g_bitpos + _3032;
    assign _1822 = ~ _1752;
    assign g_tx_bit = _1812 & _1820;
    assign _1823 = g_tx_bit & _1822;
    assign _1824 = _1823 & g_data_left;
    assign _1825 = _1788 | _1824;
    assign _1828 = _1825 ? _1827 : g_bitpos;
    assign _1830 = _1828 == _1130;
    assign _1831 = ~ _1830;
    assign _1797 = _1796 & _1419;
    assign _1832 = _1797 & _1831;
    assign _1834 = _1832 & _1833;
    always @(posedge _332) begin
        if (_330)
            _1837 <= _1122;
        else
            _1837 <= _1834;
    end
    assign _1793 = g_bitpos == _3068;
    assign _1780 = g_cnt[5:0];
    assign _1785 = _1780 < _1784;
    assign _1786 = ~ _1785;
    assign _1776 = g_cnt[15:6];
    assign _1778 = _1776 == _1134;
    assign _1779 = ~ _1778;
    assign _1787 = _1779 | _1786;
    assign _5905 = ~ _1635;
    assign _5906 = _1419 & _5905;
    assign _5907 = _5906 | _1799;
    assign _5910 = _5907 ? _1329 : _1330;
    assign _5898 = ~ _1820;
    assign _5899 = _1812 & _5898;
    assign _5900 = _668 | _5899;
    assign _5901 = _5900 | _5890;
    assign _5903 = _5901 ? _1330 : _5897;
    assign _5884 = g_run + _3032;
    assign _5881 = g_run + _3032;
    assign _5877 = vdd == g_last;
    assign _5875 = g_run == _1130;
    assign _5876 = ~ _5875;
    assign _5878 = _5876 & _5877;
    assign _5882 = _5878 ? _5881 : _3032;
    assign _5873 = _1743 == _1330;
    assign _5885 = _5873 ? _5884 : _5882;
    assign _5886 = _5885 == _1750;
    assign _5867 = g_run + _3032;
    assign _5863 = gnd == g_last;
    assign _5861 = g_run == _1130;
    assign _5862 = ~ _5861;
    assign _5864 = _5862 & _5863;
    assign _5868 = _5864 ? _5867 : _3032;
    assign _5859 = _1743 == _1330;
    assign _5870 = _5859 ? _1130 : _5868;
    assign _5871 = _5870 == _1750;
    assign _5887 = _1859 ? _5886 : _5871;
    assign _5888 = _1746 & _5887;
    assign _5889 = ~ _5888;
    assign _5855 = g_left == _3861;
    assign _5853 = g_left == _2436;
    assign _5856 = _3977 ? _5855 : _5853;
    assign _5848 = g_cnt + _6187;
    assign _5849 = _5848 == _1773;
    assign _5846 = g_cnt == _1773;
    assign _5850 = _1775 ? _5849 : _5846;
    assign _5844 = ~ _3355;
    assign _5845 = _1739 & _5844;
    assign _5851 = _5845 & _5850;
    assign _5857 = _5851 & _5856;
    assign _5890 = _5857 & _5889;
    assign _5892 = _5890 ? _1388 : _5843;
    assign _5894 = _3355 ? _2192 : _5892;
    assign _5840 = _1820 ? _5838 : _1388;
    assign _5834 = _1427 & _1658;
    assign _5836 = _5834 ? _1330 : g_mode_0;
    assign _5838 = _1801 ? _1330 : _5836;
    assign _5841 = _1812 ? _5840 : _5838;
    assign _4300 = _1820 ? _4299 : _4064;
    assign _4301 = _1812 ? _4300 : _4064;
    assign _155 = _4301;
    always @(posedge _332) begin
        if (_330)
            _4064 <= _1122;
        else
            _4064 <= _155;
    end
    assign _4313 = ~ _4299;
    assign _4311 = ~ f_lane0_out;
    assign _4312 = _4299 ? f_lane0_out : _4311;
    always @* begin
        case (_1659)
        0:
            _4314 <= _4299;
        1:
            _4314 <= _4312;
        2:
            _4314 <= _4313;
        default:
            _4314 <= _4299;
        endcase
    end
    assign _4315 = _1820 ? _4314 : _3297;
    assign _4316 = _1812 ? _4315 : f_lane0_out;
    assign _4308 = ~ _1811;
    assign _4305 = _1659 == _1330;
    assign _4302 = ~ _1419;
    assign _4303 = _1429 & _4302;
    assign _4306 = _4303 & _4305;
    assign _4307 = _4306 & _1738;
    assign _4309 = _4307 & _4308;
    assign _4317 = _4309 ? _4064 : _4316;
    assign _4319 = _3339 ? _3297 : _4317;
    assign _4321 = _1796 ? _3297 : _4319;
    assign _4323 = _3325 ? _3297 : _4321;
    assign _4325 = _3091 ? _3297 : _4323;
    assign _156 = _4325;
    always @(posedge _332) begin
        if (_330)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _156;
    end
    assign _3337 = _1651 == f_lane0_out;
    assign _3338 = ~ _3337;
    assign _1714 = _1699 == _1229;
    assign _1711 = _1710 == _1699;
    assign _1704 = _1668 == _1699;
    assign _1712 = _1703 ? _1711 : _1704;
    assign _1715 = _1664 ? _1714 : _1712;
    assign _1738 = _1635 ? _1737 : _1715;
    assign _3333 = _1659 == _1330;
    assign _3334 = ~ _3333;
    assign _3330 = ~ _1635;
    assign _3328 = _1418[6:6];
    assign _5808 = ~ _1867;
    assign _5809 = _1493 & _5808;
    assign _5810 = _5809 | _2031;
    assign _5813 = _5810 ? _1329 : _1330;
    assign _5801 = ~ _2052;
    assign _5802 = _2044 & _5801;
    assign _5803 = _682 | _5802;
    assign _5804 = _5803 | _5793;
    assign _5806 = _5804 ? _1330 : _5800;
    assign _5787 = g_run_0 + _3032;
    assign _5784 = g_run_0 + _3032;
    assign _5780 = vdd == g_last_0;
    assign _5778 = g_run_0 == _1130;
    assign _5779 = ~ _5778;
    assign _5781 = _5779 & _5780;
    assign _5785 = _5781 ? _5784 : _3032;
    assign _5776 = _1975 == _1330;
    assign _5788 = _5776 ? _5787 : _5785;
    assign _5789 = _5788 == _1982;
    assign _5770 = g_run_0 + _3032;
    assign _5766 = gnd == g_last_0;
    assign _5764 = g_run_0 == _1130;
    assign _5765 = ~ _5764;
    assign _5767 = _5765 & _5766;
    assign _5771 = _5767 ? _5770 : _3032;
    assign _5762 = _1975 == _1330;
    assign _5773 = _5762 ? _1130 : _5771;
    assign _5774 = _5773 == _1982;
    assign _5790 = _2091 ? _5789 : _5774;
    assign _5791 = _1978 & _5790;
    assign _5792 = ~ _5791;
    assign _5758 = g_left_0 == _3861;
    assign _5756 = g_left_0 == _2436;
    assign _5759 = _3837 ? _5758 : _5756;
    assign _5751 = g_cnt_0 + _6187;
    assign _5752 = _5751 == _2005;
    assign _5749 = g_cnt_0 == _2005;
    assign _5753 = _2007 ? _5752 : _5749;
    assign _5747 = ~ _3394;
    assign _5748 = _1971 & _5747;
    assign _5754 = _5748 & _5753;
    assign _5760 = _5754 & _5759;
    assign _5793 = _5760 & _5792;
    assign _5795 = _5793 ? _1388 : _5746;
    assign _5797 = _3394 ? _2192 : _5795;
    assign _5743 = _2052 ? _5741 : _1388;
    assign _5737 = _1501 & _1890;
    assign _5739 = _5737 ? _1330 : g_mode;
    assign _5741 = _2033 ? _1330 : _5739;
    assign _5744 = _2044 ? _5743 : _5741;
    assign _4356 = _2052 ? _4355 : _4328;
    assign _4357 = _2044 ? _4356 : _4328;
    assign _157 = _4357;
    always @(posedge _332) begin
        if (_330)
            _4328 <= _1122;
        else
            _4328 <= _157;
    end
    assign _4369 = ~ _4355;
    assign _4367 = ~ f_lane1_out;
    assign _4368 = _4355 ? f_lane1_out : _4367;
    always @* begin
        case (_1891)
        0:
            _4370 <= _4355;
        1:
            _4370 <= _4368;
        2:
            _4370 <= _4369;
        default:
            _4370 <= _4355;
        endcase
    end
    assign _4371 = _2052 ? _4370 : _3297;
    assign _4372 = _2044 ? _4371 : f_lane1_out;
    assign _4364 = ~ _2043;
    assign _4361 = _1891 == _1330;
    assign _4358 = ~ _1493;
    assign _4359 = _1503 & _4358;
    assign _4362 = _4359 & _4361;
    assign _4363 = _4362 & _1970;
    assign _4365 = _4363 & _4364;
    assign _4373 = _4365 ? _4328 : _4372;
    assign _4375 = _3378 ? _3297 : _4373;
    assign _4377 = _2028 ? _3297 : _4375;
    assign _4379 = _3364 ? _3297 : _4377;
    assign _4381 = _3133 ? _3297 : _4379;
    assign _158 = _4381;
    always @(posedge _332) begin
        if (_330)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _158;
    end
    assign _3376 = _1883 == f_lane1_out;
    assign _3377 = ~ _3376;
    assign _3372 = _1891 == _1330;
    assign _3373 = ~ _3372;
    assign _3369 = ~ _1867;
    assign _3367 = _1492[6:6];
    assign _3365 = ~ _1493;
    assign _3366 = _1503 & _3365;
    assign _3368 = _3366 & _3367;
    assign _3370 = _3368 & _3369;
    assign _3374 = _3370 & _3373;
    assign _3375 = _3374 & _1970;
    assign _3378 = _3375 & _3377;
    assign _5746 = _3378 ? _2192 : _5744;
    assign _1946 = _1931 == _1229;
    assign _1943 = _1942 == _1931;
    assign _1936 = _1900 == _1931;
    assign _1934 = ~ _1501;
    assign _1925 = _1908[15:2];
    assign _1926 = { _2192,
                     _1925 };
    assign _1922 = _1908[15:1];
    assign _1923 = { _1122,
                     _1922 };
    assign _1927 = _1923 + _1926;
    assign _1919 = _1908[15:1];
    assign _1920 = { _1122,
                     _1919 };
    assign _1917 = _1493 & _1893;
    assign _1928 = _1917 ? _1927 : _1920;
    always @(posedge _332) begin
        if (_330)
            _1931 <= _1229;
        else
            _1931 <= _1928;
    end
    assign _1932 = _1900 < _1931;
    assign _1909 = _1908[15:2];
    assign _1910 = { _2192,
                     _1909 };
    always @(posedge _332) begin
        if (_330)
            _1913 <= _1229;
        else
            _1913 <= _1910;
    end
    assign _5701 = ~ _1501;
    assign _5702 = _1933 & _5701;
    assign _5703 = _5702 ? _1942 : _1900;
    assign _5705 = _1896 ? _1229 : _5703;
    assign _5707 = _5705 + _6187;
    assign _4427 = _4421 == _1189;
    assign _4423 = { gnd,
                     _1942 };
    assign _4424 = _4423 == _4421;
    assign _4417 = { gnd,
                     _1908 };
    always @(posedge _332) begin
        if (_330)
            _4420 <= _1189;
        else
            _4420 <= _4417;
    end
    assign _4412 = 17'b00000000000000001;
    assign _4411 = { gnd,
                     _1908 };
    assign _4413 = _4411 - _4412;
    always @(posedge _332) begin
        if (_330)
            _4416 <= _1189;
        else
            _4416 <= _4413;
    end
    assign _4392 = _268[1:1];
    assign _4393 = ~ _4392;
    assign _4388 = _1386[4:0];
    assign _4390 = _4388 == _2528;
    assign _4385 = _1386[5:5];
    assign _4387 = _4385 == _3297;
    assign _4391 = _4387 & _4390;
    assign _4394 = _4391 & _4393;
    assign _4395 = _4394 ? _1316 : _4384;
    assign _4396 = _3571 ? _4395 : _4384;
    assign _159 = _4396;
    always @(posedge _332) begin
        if (_330)
            _4384 <= _1338;
        else
            _4384 <= _159;
    end
    assign _4431 = { gnd,
                     _4384 };
    assign _4433 = _4432[7:0];
    assign _4434 = _4429 ? _4433 : _4405;
    assign _4435 = _4402 ? _4434 : _4405;
    assign _4437 = _3364 ? _1338 : _4435;
    assign _160 = _4437;
    always @(posedge _332) begin
        if (_330)
            _4405 <= _1338;
        else
            _4405 <= _160;
    end
    assign _4430 = { gnd,
                     _4405 };
    assign _4432 = _4430 + _4431;
    assign _4438 = _4432[8:8];
    assign _4439 = _4429 ? _4438 : _4410;
    assign _4440 = _4402 ? _4439 : _4410;
    assign _4442 = _3364 ? _1122 : _4440;
    assign _161 = _4442;
    always @(posedge _332) begin
        if (_330)
            _4410 <= _1122;
        else
            _4410 <= _161;
    end
    assign _4421 = _4410 ? _4420 : _4416;
    assign _4407 = { gnd,
                     _1900 };
    assign _4422 = _4407 == _4421;
    assign _4425 = _1935 ? _4424 : _4422;
    assign _4428 = _1896 ? _4427 : _4425;
    assign _4406 = ~ _1867;
    assign _4429 = _4406 & _4428;
    assign _5709 = _4429 ? _1229 : _5707;
    assign _4401 = ~ _1867;
    assign _5687 = ~ _1541;
    assign _5680 = _1513 ? _3297 : _1508;
    assign _3286 = ~ _3285;
    assign _3279 = g_bitpos_0 == _1130;
    assign _1982 = _1974[4:2];
    assign _5633 = g_run_0 + _3032;
    assign _5634 = _2091 ? _5633 : _1130;
    assign _5629 = g_run_0 + _3032;
    assign _5625 = _2091 == g_last_0;
    assign _5623 = g_run_0 == _1130;
    assign _5624 = ~ _5623;
    assign _5626 = _5624 & _5625;
    assign _5630 = _5626 ? _5629 : _3032;
    assign _5621 = _1975 == _1330;
    assign _5635 = _5621 ? _5634 : _5630;
    assign _5636 = _3394 ? _5619 : _5635;
    assign _5615 = g_run_0 + _3032;
    assign _5616 = _4355 ? _5615 : _1130;
    assign _5611 = g_run_0 + _3032;
    assign _5607 = _4355 == g_last_0;
    assign _5605 = g_run_0 == _1130;
    assign _5606 = ~ _5605;
    assign _5608 = _5606 & _5607;
    assign _5612 = _5608 ? _5611 : _3032;
    assign _5603 = _1975 == _1330;
    assign _5617 = _5603 ? _5616 : _5612;
    assign _4462 = _4461 ? _4459 : g_lim;
    assign _4463 = g_len_cap ? _4462 : g_lim;
    assign _162 = _4463;
    always @(posedge _332) begin
        if (_330)
            g_lim <= _1338;
        else
            g_lim <= _162;
    end
    assign _2004 = { _1338,
                     g_lim };
    assign _4471 = _268[1:1];
    assign _4472 = ~ _4471;
    assign _4467 = _1386[4:0];
    assign _4469 = _4467 == _2636;
    assign _4464 = _1386[5:5];
    assign _4466 = _4464 == _3297;
    assign _4470 = _4466 & _4469;
    assign _4473 = _4470 & _4472;
    assign _4474 = _4473 ? _1316 : _1998;
    assign _4475 = _3571 ? _4474 : _1998;
    assign _163 = _4475;
    always @(posedge _332) begin
        if (_330)
            _1998 <= _1338;
        else
            _1998 <= _163;
    end
    assign _4483 = _268[1:1];
    assign _4484 = ~ _4483;
    assign _4479 = _1386[4:0];
    assign _4481 = _4479 == _2642;
    assign _4476 = _1386[5:5];
    assign _4478 = _4476 == _3297;
    assign _4482 = _4478 & _4481;
    assign _4485 = _4482 & _4484;
    assign _4486 = _4485 ? _1316 : _1995;
    assign _4487 = _3571 ? _4486 : _1995;
    assign _164 = _4487;
    always @(posedge _332) begin
        if (_330)
            _1995 <= _1338;
        else
            _1995 <= _164;
    end
    assign _1999 = { _1995,
                     _1998 };
    assign _3753 = g_sr[14:0];
    assign _3754 = { _3753,
                     _2091 };
    assign _4488 = _1985 ? _3754 : g_sr;
    assign _4489 = _3394 ? g_sr : _4488;
    assign _4490 = _1971 ? _4489 : g_sr;
    assign _4492 = _3364 ? _1229 : _4490;
    assign _165 = _4492;
    always @(posedge _332) begin
        if (_330)
            g_sr <= _1229;
        else
            g_sr <= _165;
    end
    assign _4454 = g_sr[3:0];
    assign _4500 = _268[1:1];
    assign _4501 = ~ _4500;
    assign _4496 = _1386[4:0];
    assign _4498 = _4496 == _2654;
    assign _4493 = _1386[5:5];
    assign _4495 = _4493 == _3297;
    assign _4499 = _4495 & _4498;
    assign _4502 = _4499 & _4501;
    assign _4503 = _4502 ? _1316 : _4452;
    assign _4504 = _3571 ? _4503 : _4452;
    assign _166 = _4504;
    always @(posedge _332) begin
        if (_330)
            _4452 <= _1338;
        else
            _4452 <= _166;
    end
    assign _4453 = _4452[3:0];
    assign _4455 = _4453 < _4454;
    assign _4456 = _4455 ? _4453 : _4454;
    assign _4458 = { _1122,
                     _4456,
                     _1130 };
    assign _4448 = { _2192,
                     _2016 };
    assign _4459 = _4448 + _4458;
    assign _4460 = { _1338,
                     _4459 };
    assign _4461 = _4460 < _1999;
    assign _4530 = _4461 ? _3297 : g_len_known;
    assign _4512 = g_cnt_0[5:0];
    assign _4517 = _4512 == _4516;
    assign _4508 = g_cnt_0[15:6];
    assign _4510 = _4508 == _1134;
    assign _4506 = ~ _3748;
    assign _4505 = _2015[7:7];
    assign _4507 = _4505 & _4506;
    assign _4511 = _4507 & _4510;
    assign _4518 = _4511 & _4517;
    assign _4520 = _4518 ? _3297 : g_len_cap;
    assign _4521 = _2007 ? _4520 : g_len_cap;
    assign _4522 = _1985 ? _4521 : g_len_cap;
    assign _4523 = _3394 ? g_len_cap : _4522;
    assign _4524 = _1971 ? _4523 : g_len_cap;
    assign _4526 = g_len_cap ? _1122 : _4524;
    assign _4528 = _3364 ? _1122 : _4526;
    assign _167 = _4528;
    always @(posedge _332) begin
        if (_330)
            g_len_cap <= _1122;
        else
            g_len_cap <= _167;
    end
    assign _4531 = g_len_cap ? _4530 : g_len_known;
    assign _4533 = _3364 ? _1122 : _4531;
    assign _168 = _4533;
    always @(posedge _332) begin
        if (_330)
            g_len_known <= _1122;
        else
            g_len_known <= _168;
    end
    assign _2005 = g_len_known ? _2004 : _1999;
    assign _5595 = g_cnt_0 + _6187;
    assign _5596 = _2007 ? _5595 : _5593;
    assign _5597 = _1985 ? _5596 : _5593;
    assign _5578 = _3394 ? _5577 : _2091;
    assign _4352 = _4344[7:7];
    assign _4351 = _4344[6:6];
    assign _4350 = _4344[5:5];
    assign _4349 = _4344[4:4];
    assign _4348 = _4344[3:3];
    assign _4347 = _4344[2:2];
    assign _4346 = _4344[1:1];
    assign _4342 = _4334[7:7];
    assign _4341 = _4334[6:6];
    assign _4340 = _4334[5:5];
    assign _4339 = _4334[4:4];
    assign _4338 = _4334[3:3];
    assign _4337 = _4334[2:2];
    assign _4336 = _4334[1:1];
    assign _4622 = _305[127:120];
    assign _4621 = _305[119:112];
    assign _4620 = _305[111:104];
    assign _4619 = _305[103:96];
    assign _4618 = _305[95:88];
    assign _4617 = _305[87:80];
    assign _4616 = _305[79:72];
    assign _4615 = _305[71:64];
    assign _4614 = _305[63:56];
    assign _4613 = _305[55:48];
    assign _4612 = _305[47:40];
    assign _4611 = _305[39:32];
    assign _4610 = _305[31:24];
    assign _4609 = _305[23:16];
    assign _4608 = _305[15:8];
    assign _4607 = _305[7:0];
    assign _4534 = f_pkt_addr1[3:0];
    assign _169 = _4534;
    always @(posedge _332) begin
        if (_330)
            _4606 <= _2473;
        else
            _4606 <= _169;
    end
    always @* begin
        case (_4606)
        0:
            _4623 <= _4607;
        1:
            _4623 <= _4608;
        2:
            _4623 <= _4609;
        3:
            _4623 <= _4610;
        4:
            _4623 <= _4611;
        5:
            _4623 <= _4612;
        6:
            _4623 <= _4613;
        7:
            _4623 <= _4614;
        8:
            _4623 <= _4615;
        9:
            _4623 <= _4616;
        10:
            _4623 <= _4617;
        11:
            _4623 <= _4618;
        12:
            _4623 <= _4619;
        13:
            _4623 <= _4620;
        14:
            _4623 <= _4621;
        default:
            _4623 <= _4622;
        endcase
    end
    assign _1539 = f_pkt_addr1 < _1469;
    assign _1540 = ~ _1539;
    assign _1534 = { gnd,
                     _1518 };
    assign _4542 = _268[1:1];
    assign _4543 = ~ _4542;
    assign _4538 = _1386[4:0];
    assign _4540 = _4538 == _2660;
    assign _4535 = _1386[5:5];
    assign _4537 = _4535 == _3297;
    assign _4541 = _4537 & _4540;
    assign _4544 = _4541 & _4543;
    assign _4545 = _4544 ? _1316 : _1530;
    assign _4546 = _3571 ? _4545 : _1530;
    assign _170 = _4546;
    always @(posedge _332) begin
        if (_330)
            _1530 <= _1338;
        else
            _1530 <= _170;
    end
    assign _4554 = _268[1:1];
    assign _4555 = ~ _4554;
    assign _4550 = _1386[4:0];
    assign _4552 = _4550 == _2666;
    assign _4547 = _1386[5:5];
    assign _4549 = _4547 == _3297;
    assign _4553 = _4549 & _4552;
    assign _4556 = _4553 & _4555;
    assign _4557 = _4556 ? _1316 : _1527;
    assign _4558 = _3571 ? _4557 : _1527;
    assign _171 = _4558;
    always @(posedge _332) begin
        if (_330)
            _1527 <= _1338;
        else
            _1527 <= _171;
    end
    assign _1531 = { _1527,
                     _1530 };
    assign _1532 = _1531[11:0];
    assign _1533 = { gnd,
                     _1532 };
    assign f_pkt_addr1 = _1533 + _1534;
    assign _1536 = f_pkt_addr1[12:12];
    assign _1537 = ~ _1536;
    assign _4566 = _268[1:1];
    assign _4567 = ~ _4566;
    assign _4562 = _1386[4:0];
    assign _4564 = _4562 == _2672;
    assign _4559 = _1386[5:5];
    assign _4561 = _4559 == _3297;
    assign _4565 = _4561 & _4564;
    assign _4568 = _4565 & _4567;
    assign _4569 = _4568 ? _1316 : _1521;
    assign _4570 = _3571 ? _4569 : _1521;
    assign _172 = _4570;
    always @(posedge _332) begin
        if (_330)
            _1521 <= _1338;
        else
            _1521 <= _172;
    end
    assign _1522 = { _1488,
                     _1521 };
    assign _1523 = _1522[11:0];
    assign _4582 = _1518 + _3527;
    assign _4579 = _1518 + _3527;
    assign _4577 = f_pkt_g1 & f_pkt_tx_req1;
    assign _4580 = _4577 ? _4579 : _1518;
    assign _1543 = _1489 & _1493;
    assign _1547 = _1543 & f_pkt_wv1;
    assign _2074 = f_pkt_g1 & _1547;
    assign _4572 = _2074 ? _1122 : f_pkt_wv1;
    assign _4574 = f_pkt_acc1 ? _3297 : _4572;
    assign _173 = _4574;
    always @(posedge _332) begin
        if (_330)
            f_pkt_wv1 <= _1122;
        else
            f_pkt_wv1 <= _173;
    end
    assign _2073 = ~ f_pkt_wv1;
    assign _2075 = _2073 | _2074;
    assign _2071 = _1489 & _1493;
    assign f_pkt_push1 = _2070 & _2071;
    assign _2076 = f_pkt_push1 & _2075;
    assign f_pkt_acc1 = _2076 & _1541;
    assign _4583 = f_pkt_acc1 ? _4582 : _4580;
    assign _4585 = _4576 ? _1345 : _4583;
    assign _174 = _4585;
    always @(posedge _332) begin
        if (_330)
            _1518 <= _1345;
        else
            _1518 <= _174;
    end
    assign _1524 = _1518 < _1523;
    assign _1538 = _1524 & _1537;
    assign _1541 = _1538 & _1540;
    assign _1514 = ~ _1513;
    assign _1509 = ~ _1508;
    assign _4593 = _4576 ? _3297 : _1498;
    assign _4595 = _4591 ? _1122 : _4593;
    assign _175 = _4595;
    always @(posedge _332) begin
        if (_330)
            _1498 <= _1122;
        else
            _1498 <= _175;
    end
    assign _1494 = ~ _1493;
    assign _1495 = _1489 & _1494;
    assign _1499 = _1495 & _1498;
    assign _1505 = _1499 & _1504;
    assign _1510 = _1505 & _1509;
    assign _1515 = _1510 & _1514;
    assign f_pkt_tx_req1 = _1515 & _1541;
    assign _1548 = f_pkt_tx_req1 | _1547;
    assign _1483 = f_pkt_tx_req0 | _1478;
    assign _1484 = ~ _1483;
    assign _1482 = ~ _1410;
    assign _1485 = _1482 & _1484;
    assign f_pkt_g1 = _1485 & _1548;
    assign _4596 = f_pkt_g1 & f_pkt_tx_req1;
    assign _4598 = _4576 ? _1122 : _4596;
    assign _4600 = _4591 ? _1122 : _4598;
    assign _176 = _4600;
    always @(posedge _332) begin
        if (_330)
            _1513 <= _1122;
        else
            _1513 <= _176;
    end
    assign _4624 = _1513 ? _4623 : _4603;
    assign _177 = _4624;
    always @(posedge _332) begin
        if (_330)
            _4603 <= _1338;
        else
            _4603 <= _177;
    end
    assign _178 = _4603;
    assign _4271 = _4083 == _2702;
    assign _4272 = _4080 & _4271;
    always @(posedge _332) begin
        if (_330)
            _4273 <= _1338;
        else
            if (_4272)
                _4273 <= _4073;
    end
    assign _4265 = _4083 == _2696;
    assign _4266 = _4080 & _4265;
    always @(posedge _332) begin
        if (_330)
            _4267 <= _1338;
        else
            if (_4266)
                _4267 <= _4073;
    end
    assign _4259 = _4083 == _2690;
    assign _4260 = _4080 & _4259;
    always @(posedge _332) begin
        if (_330)
            _4261 <= _1338;
        else
            if (_4260)
                _4261 <= _4073;
    end
    assign _4253 = _4083 == _2684;
    assign _4254 = _4080 & _4253;
    always @(posedge _332) begin
        if (_330)
            _4255 <= _1338;
        else
            if (_4254)
                _4255 <= _4073;
    end
    assign _4247 = _4083 == _2678;
    assign _4248 = _4080 & _4247;
    always @(posedge _332) begin
        if (_330)
            _4249 <= _1338;
        else
            if (_4248)
                _4249 <= _4073;
    end
    assign _4241 = _4083 == _2672;
    assign _4242 = _4080 & _4241;
    always @(posedge _332) begin
        if (_330)
            _4243 <= _1338;
        else
            if (_4242)
                _4243 <= _4073;
    end
    assign _4235 = _4083 == _2666;
    assign _4236 = _4080 & _4235;
    always @(posedge _332) begin
        if (_330)
            _4237 <= _1338;
        else
            if (_4236)
                _4237 <= _4073;
    end
    assign _4229 = _4083 == _2660;
    assign _4230 = _4080 & _4229;
    always @(posedge _332) begin
        if (_330)
            _4231 <= _1338;
        else
            if (_4230)
                _4231 <= _4073;
    end
    assign _4223 = _4083 == _2654;
    assign _4224 = _4080 & _4223;
    always @(posedge _332) begin
        if (_330)
            _4225 <= _1338;
        else
            if (_4224)
                _4225 <= _4073;
    end
    assign _4217 = _4083 == _2648;
    assign _4218 = _4080 & _4217;
    always @(posedge _332) begin
        if (_330)
            _4219 <= _1338;
        else
            if (_4218)
                _4219 <= _4073;
    end
    assign _4211 = _4083 == _2642;
    assign _4212 = _4080 & _4211;
    always @(posedge _332) begin
        if (_330)
            _4213 <= _1338;
        else
            if (_4212)
                _4213 <= _4073;
    end
    assign _4205 = _4083 == _2636;
    assign _4206 = _4080 & _4205;
    always @(posedge _332) begin
        if (_330)
            _4207 <= _1338;
        else
            if (_4206)
                _4207 <= _4073;
    end
    assign _4199 = _4083 == _2630;
    assign _4200 = _4080 & _4199;
    always @(posedge _332) begin
        if (_330)
            _4201 <= _1338;
        else
            if (_4200)
                _4201 <= _4073;
    end
    assign _4193 = _4083 == _2624;
    assign _4194 = _4080 & _4193;
    always @(posedge _332) begin
        if (_330)
            _4195 <= _1338;
        else
            if (_4194)
                _4195 <= _4073;
    end
    assign _4187 = _4083 == _2618;
    assign _4188 = _4080 & _4187;
    always @(posedge _332) begin
        if (_330)
            _4189 <= _1338;
        else
            if (_4188)
                _4189 <= _4073;
    end
    assign _4181 = _4083 == _2612;
    assign _4182 = _4080 & _4181;
    always @(posedge _332) begin
        if (_330)
            _4183 <= _1338;
        else
            if (_4182)
                _4183 <= _4073;
    end
    assign _4175 = _4083 == _2606;
    assign _4176 = _4080 & _4175;
    always @(posedge _332) begin
        if (_330)
            _4177 <= _1338;
        else
            if (_4176)
                _4177 <= _4073;
    end
    assign _4169 = _4083 == _2600;
    assign _4170 = _4080 & _4169;
    always @(posedge _332) begin
        if (_330)
            _4171 <= _1338;
        else
            if (_4170)
                _4171 <= _4073;
    end
    assign _4163 = _4083 == _2594;
    assign _4164 = _4080 & _4163;
    always @(posedge _332) begin
        if (_330)
            _4165 <= _1338;
        else
            if (_4164)
                _4165 <= _4073;
    end
    assign _4157 = _4083 == _2588;
    assign _4158 = _4080 & _4157;
    always @(posedge _332) begin
        if (_330)
            _4159 <= _1338;
        else
            if (_4158)
                _4159 <= _4073;
    end
    assign _4151 = _4083 == _2582;
    assign _4152 = _4080 & _4151;
    always @(posedge _332) begin
        if (_330)
            _4153 <= _1338;
        else
            if (_4152)
                _4153 <= _4073;
    end
    assign _4145 = _4083 == _2576;
    assign _4146 = _4080 & _4145;
    always @(posedge _332) begin
        if (_330)
            _4147 <= _1338;
        else
            if (_4146)
                _4147 <= _4073;
    end
    assign _4139 = _4083 == _2570;
    assign _4140 = _4080 & _4139;
    always @(posedge _332) begin
        if (_330)
            _4141 <= _1338;
        else
            if (_4140)
                _4141 <= _4073;
    end
    assign _4133 = _4083 == _2564;
    assign _4134 = _4080 & _4133;
    always @(posedge _332) begin
        if (_330)
            _4135 <= _1338;
        else
            if (_4134)
                _4135 <= _4073;
    end
    assign _4127 = _4083 == _2558;
    assign _4128 = _4080 & _4127;
    always @(posedge _332) begin
        if (_330)
            _4129 <= _1338;
        else
            if (_4128)
                _4129 <= _4073;
    end
    assign _4121 = _4083 == _2552;
    assign _4122 = _4080 & _4121;
    always @(posedge _332) begin
        if (_330)
            _4123 <= _1338;
        else
            if (_4122)
                _4123 <= _4073;
    end
    assign _4115 = _4083 == _2546;
    assign _4116 = _4080 & _4115;
    always @(posedge _332) begin
        if (_330)
            _4117 <= _1338;
        else
            if (_4116)
                _4117 <= _4073;
    end
    assign _4109 = _4083 == _2540;
    assign _4110 = _4080 & _4109;
    always @(posedge _332) begin
        if (_330)
            _4111 <= _1338;
        else
            if (_4110)
                _4111 <= _4073;
    end
    assign _4103 = _4083 == _2534;
    assign _4104 = _4080 & _4103;
    always @(posedge _332) begin
        if (_330)
            _4105 <= _1338;
        else
            if (_4104)
                _4105 <= _4073;
    end
    assign _4097 = _4083 == _2528;
    assign _4098 = _4080 & _4097;
    always @(posedge _332) begin
        if (_330)
            _4099 <= _1338;
        else
            if (_4098)
                _4099 <= _4073;
    end
    assign _4091 = _4083 == _2522;
    assign _4092 = _4080 & _4091;
    always @(posedge _332) begin
        if (_330)
            _4093 <= _1338;
        else
            if (_4092)
                _4093 <= _4073;
    end
    assign _4626 = _4083 + _2522;
    assign _4627 = _4080 ? _4626 : _4083;
    assign _179 = _4627;
    always @(posedge _332) begin
        if (_330)
            _4083 <= _2516;
        else
            _4083 <= _179;
    end
    assign _4085 = _4083 == _2516;
    assign _4086 = _4080 & _4085;
    assign f_pkt_pd0 = _1794 ? _1863 : g_byte;
    assign _4635 = _4634 ? f_pkt_pd1 : _4632;
    assign _4633 = _4629 ? f_pkt_pd1 : _4632;
    assign _4636 = _3126 ? _4635 : _4633;
    assign _180 = _4636;
    always @(posedge _332) begin
        if (_330)
            _4632 <= _1338;
        else
            _4632 <= _180;
    end
    assign f_pkt_pd1 = _2026 ? _2095 : g_byte_0;
    assign _4677 = _3119 ? _4632 : f_pkt_pd1;
    assign _4644 = _4643 ? _648 : _4641;
    assign _4642 = _4638 ? _648 : _4641;
    assign _4645 = _3181 ? _4644 : _4642;
    assign _181 = _4645;
    always @(posedge _332) begin
        if (_330)
            _4641 <= _1338;
        else
            _4641 <= _181;
    end
    assign _4662 = _648[6:0];
    assign _4663 = { _4662,
                     _4659 };
    assign _4660 = _648[7:1];
    assign _4658 = _362[7:7];
    assign _4657 = _362[6:6];
    assign _4656 = _362[5:5];
    assign _4655 = _362[4:4];
    assign _4654 = _362[3:3];
    assign _4653 = _362[2:2];
    assign _4652 = _362[1:1];
    assign _4651 = _362[0:0];
    assign _4649 = _767[102:100];
    assign _4648 = _761[102:100];
    assign _4647 = _755[102:100];
    assign _4646 = _355[102:100];
    always @* begin
        case (f_winner)
        0:
            _4650 <= _4646;
        1:
            _4650 <= _4647;
        2:
            _4650 <= _4648;
        default:
            _4650 <= _4649;
        endcase
    end
    always @* begin
        case (_4650)
        0:
            _4659 <= _4651;
        1:
            _4659 <= _4652;
        2:
            _4659 <= _4653;
        3:
            _4659 <= _4654;
        4:
            _4659 <= _4655;
        5:
            _4659 <= _4656;
        6:
            _4659 <= _4657;
        default:
            _4659 <= _4658;
        endcase
    end
    assign _4661 = { _4659,
                     _4660 };
    always @* begin
        case (_3168)
        0:
            _4664 <= _648;
        1:
            _4664 <= _4661;
        2:
            _4664 <= _4663;
        default:
            _4664 <= _648;
        endcase
    end
    assign _4665 = _2191 ? _4664 : _648;
    assign _182 = _4665;
    always @(posedge _332) begin
        if (_330)
            _648 <= _1338;
        else
            _648 <= _182;
    end
    assign _4643 = _3161 & f_eng_push;
    assign _4669 = _4643 ? _3161 : _1122;
    assign _4637 = ~ _3161;
    assign _4638 = _4637 & f_eng_push;
    assign _4667 = _4638 ? _3297 : _3161;
    assign _3165 = _767[97:96];
    assign _3164 = _761[97:96];
    assign _3163 = _755[97:96];
    assign _3162 = _355[97:96];
    always @* begin
        case (f_winner)
        0:
            _3166 <= _3162;
        1:
            _3166 <= _3163;
        2:
            _3166 <= _3164;
        default:
            _3166 <= _3165;
        endcase
    end
    assign _3168 = _2190 ? _2192 : _3166;
    assign _3170 = _3168 == _1388;
    assign _3171 = _2191 & _3170;
    always @(posedge _332) begin
        if (_330)
            f_eng_push <= _1122;
        else
            f_eng_push <= _3171;
    end
    assign _3180 = _3161 | f_eng_push;
    assign _3177 = _3119 | _3122;
    assign _3178 = ~ _3177;
    assign _3176 = ~ _3083;
    assign _3179 = _3176 & _3178;
    assign _3181 = _3179 & _3180;
    assign _4670 = _3181 ? _4669 : _4667;
    assign _183 = _4670;
    always @(posedge _332) begin
        if (_330)
            _3161 <= _1122;
        else
            _3161 <= _183;
    end
    assign _4676 = _3161 ? _4641 : _648;
    assign _4634 = _3119 & _3122;
    assign _4674 = _4634 ? _3119 : _1122;
    assign _3120 = _1489 & _1493;
    assign _3121 = ~ _3120;
    assign _2065 = ~ _2026;
    assign _2059 = g_bitpos_0 + _3032;
    assign _2054 = ~ _1984;
    assign g_tx_bit_0 = _2044 & _2052;
    assign _2055 = g_tx_bit_0 & _2054;
    assign _2056 = _2055 & g_data_left_0;
    assign _2057 = _2020 | _2056;
    assign _2060 = _2057 ? _2059 : g_bitpos_0;
    assign _2062 = _2060 == _1130;
    assign _2063 = ~ _2062;
    assign _2029 = _2028 & _1493;
    assign _2064 = _2029 & _2063;
    assign _2066 = _2064 & _2065;
    always @(posedge _332) begin
        if (_330)
            _2069 <= _1122;
        else
            _2069 <= _2066;
    end
    assign _2025 = g_bitpos_0 == _3068;
    assign _2026 = _2020 & _2025;
    assign _2070 = _2026 | _2069;
    assign _3122 = _2070 & _3121;
    assign _4628 = ~ _3119;
    assign _4629 = _4628 & _3122;
    assign _4672 = _4629 ? _3297 : _3119;
    assign _4675 = _3126 ? _4674 : _4672;
    assign _184 = _4675;
    always @(posedge _332) begin
        if (_330)
            _3119 <= _1122;
        else
            _3119 <= _184;
    end
    assign _3125 = _3119 | _3122;
    assign _3124 = ~ _3083;
    assign _3126 = _3124 & _3125;
    assign _4678 = _3126 ? _4677 : _4676;
    assign _4679 = _3083 ? f_pkt_pd0 : _4678;
    assign _185 = _4679;
    assign _186 = _185;
    assign _4057 = _1300 == _3050;
    assign _4058 = _1299 & _4057;
    assign _4680 = _4058 ? _1316 : _4072;
    assign _187 = _4680;
    always @(posedge _332) begin
        if (_330)
            _4072 <= _1338;
        else
            _4072 <= _187;
    end
    assign _4073 = _273 ? _186 : _4072;
    always @(posedge _332) begin
        if (_330)
            _4087 <= _1338;
        else
            if (_4086)
                _4087 <= _4073;
    end
    assign _5326 = _4069 + _2522;
    assign _5323 = ~ _651;
    assign _3288 = ~ _1493;
    assign _3289 = _1489 & _3288;
    assign _3290 = ~ _3289;
    assign _3291 = _3287 & _3290;
    assign _3272 = ~ _1419;
    assign _3273 = _1415 & _3272;
    assign _3274 = ~ _3273;
    assign _3270 = ~ _3269;
    assign _3263 = g_bitpos == _1130;
    assign _1750 = _1742[4:2];
    assign _5102 = g_run + _3032;
    assign _5103 = _1859 ? _5102 : _1130;
    assign _5098 = g_run + _3032;
    assign _5094 = _1859 == g_last;
    assign _5092 = g_run == _1130;
    assign _5093 = ~ _5092;
    assign _5095 = _5093 & _5094;
    assign _5099 = _5095 ? _5098 : _3032;
    assign _5090 = _1743 == _1330;
    assign _5104 = _5090 ? _5103 : _5099;
    assign _5105 = _3355 ? _5088 : _5104;
    assign _5084 = g_run + _3032;
    assign _5085 = _4299 ? _5084 : _1130;
    assign _5080 = g_run + _3032;
    assign _5076 = _4299 == g_last;
    assign _5074 = g_run == _1130;
    assign _5075 = ~ _5074;
    assign _5077 = _5075 & _5076;
    assign _5081 = _5077 ? _5080 : _3032;
    assign _5072 = _1743 == _1330;
    assign _5086 = _5072 ? _5085 : _5081;
    assign _4700 = _4699 ? _4697 : g_lim_0;
    assign _4701 = g_len_cap_0 ? _4700 : g_lim_0;
    assign _188 = _4701;
    always @(posedge _332) begin
        if (_330)
            g_lim_0 <= _1338;
        else
            g_lim_0 <= _188;
    end
    assign _1772 = { _1338,
                     g_lim_0 };
    assign _4709 = _268[0:0];
    assign _4710 = ~ _4709;
    assign _4705 = _1386[4:0];
    assign _4707 = _4705 == _2636;
    assign _4702 = _1386[5:5];
    assign _4704 = _4702 == _1122;
    assign _4708 = _4704 & _4707;
    assign _4711 = _4708 & _4710;
    assign _4712 = _4711 ? _1316 : _1766;
    assign _4713 = _3571 ? _4712 : _1766;
    assign _189 = _4713;
    always @(posedge _332) begin
        if (_330)
            _1766 <= _1338;
        else
            _1766 <= _189;
    end
    assign _4721 = _268[0:0];
    assign _4722 = ~ _4721;
    assign _4717 = _1386[4:0];
    assign _4719 = _4717 == _2642;
    assign _4714 = _1386[5:5];
    assign _4716 = _4714 == _1122;
    assign _4720 = _4716 & _4719;
    assign _4723 = _4720 & _4722;
    assign _4724 = _4723 ? _1316 : _1763;
    assign _4725 = _3571 ? _4724 : _1763;
    assign _190 = _4725;
    always @(posedge _332) begin
        if (_330)
            _1763 <= _1338;
        else
            _1763 <= _190;
    end
    assign _1767 = { _1763,
                     _1766 };
    assign _3893 = g_sr_0[14:0];
    assign _3894 = { _3893,
                     _1859 };
    assign _4726 = _1753 ? _3894 : g_sr_0;
    assign _4727 = _3355 ? g_sr_0 : _4726;
    assign _4728 = _1739 ? _4727 : g_sr_0;
    assign _4730 = _3325 ? _1229 : _4728;
    assign _191 = _4730;
    always @(posedge _332) begin
        if (_330)
            g_sr_0 <= _1229;
        else
            g_sr_0 <= _191;
    end
    assign _4692 = g_sr_0[3:0];
    assign _4738 = _268[0:0];
    assign _4739 = ~ _4738;
    assign _4734 = _1386[4:0];
    assign _4736 = _4734 == _2654;
    assign _4731 = _1386[5:5];
    assign _4733 = _4731 == _1122;
    assign _4737 = _4733 & _4736;
    assign _4740 = _4737 & _4739;
    assign _4741 = _4740 ? _1316 : _4690;
    assign _4742 = _3571 ? _4741 : _4690;
    assign _192 = _4742;
    always @(posedge _332) begin
        if (_330)
            _4690 <= _1338;
        else
            _4690 <= _192;
    end
    assign _4691 = _4690[3:0];
    assign _4693 = _4691 < _4692;
    assign _4694 = _4693 ? _4691 : _4692;
    assign _4696 = { _1122,
                     _4694,
                     _1130 };
    assign _1784 = _1783[5:0];
    assign _4686 = { _2192,
                     _1784 };
    assign _4697 = _4686 + _4696;
    assign _4698 = { _1338,
                     _4697 };
    assign _4699 = _4698 < _1767;
    assign _4768 = _4699 ? _3297 : g_len_known_0;
    assign _4750 = g_cnt[5:0];
    assign _4755 = _4750 == _4754;
    assign _4746 = g_cnt[15:6];
    assign _4748 = _4746 == _1134;
    assign _4744 = ~ _3888;
    assign _4743 = _1783[7:7];
    assign _4745 = _4743 & _4744;
    assign _4749 = _4745 & _4748;
    assign _4756 = _4749 & _4755;
    assign _4758 = _4756 ? _3297 : g_len_cap_0;
    assign _4759 = _1775 ? _4758 : g_len_cap_0;
    assign _4760 = _1753 ? _4759 : g_len_cap_0;
    assign _4761 = _3355 ? g_len_cap_0 : _4760;
    assign _4762 = _1739 ? _4761 : g_len_cap_0;
    assign _4764 = g_len_cap_0 ? _1122 : _4762;
    assign _4766 = _3325 ? _1122 : _4764;
    assign _193 = _4766;
    always @(posedge _332) begin
        if (_330)
            g_len_cap_0 <= _1122;
        else
            g_len_cap_0 <= _193;
    end
    assign _4769 = g_len_cap_0 ? _4768 : g_len_known_0;
    assign _4771 = _3325 ? _1122 : _4769;
    assign _194 = _4771;
    always @(posedge _332) begin
        if (_330)
            g_len_known_0 <= _1122;
        else
            g_len_known_0 <= _194;
    end
    assign _1773 = g_len_known_0 ? _1772 : _1767;
    assign _5064 = g_cnt + _6187;
    assign _5065 = _1775 ? _5064 : _5062;
    assign _5066 = _1753 ? _5065 : _5062;
    assign _5047 = _3355 ? _5046 : _1859;
    assign _4296 = _4288[7:7];
    assign _4295 = _4288[6:6];
    assign _4294 = _4288[5:5];
    assign _4293 = _4288[4:4];
    assign _4292 = _4288[3:3];
    assign _4291 = _4288[2:2];
    assign _4290 = _4288[1:1];
    assign _4286 = _4278[7:7];
    assign _4285 = _4278[6:6];
    assign _4284 = _4278[5:5];
    assign _4283 = _4278[4:4];
    assign _4282 = _4278[3:3];
    assign _4281 = _4278[2:2];
    assign _4280 = _4278[1:1];
    assign _4794 = _305[127:120];
    assign _4793 = _305[119:112];
    assign _4792 = _305[111:104];
    assign _4791 = _305[103:96];
    assign _4790 = _305[95:88];
    assign _4789 = _305[87:80];
    assign _4788 = _305[79:72];
    assign _4787 = _305[71:64];
    assign _4786 = _305[63:56];
    assign _4785 = _305[55:48];
    assign _4784 = _305[47:40];
    assign _4783 = _305[39:32];
    assign _4782 = _305[31:24];
    assign _4781 = _305[23:16];
    assign _4780 = _305[15:8];
    assign _4779 = _305[7:0];
    assign _4772 = f_pkt_addr0[3:0];
    assign _195 = _4772;
    always @(posedge _332) begin
        if (_330)
            _4778 <= _2473;
        else
            _4778 <= _195;
    end
    always @* begin
        case (_4778)
        0:
            _4795 <= _4779;
        1:
            _4795 <= _4780;
        2:
            _4795 <= _4781;
        3:
            _4795 <= _4782;
        4:
            _4795 <= _4783;
        5:
            _4795 <= _4784;
        6:
            _4795 <= _4785;
        7:
            _4795 <= _4786;
        8:
            _4795 <= _4787;
        9:
            _4795 <= _4788;
        10:
            _4795 <= _4789;
        11:
            _4795 <= _4790;
        12:
            _4795 <= _4791;
        13:
            _4795 <= _4792;
        14:
            _4795 <= _4793;
        default:
            _4795 <= _4794;
        endcase
    end
    assign _4796 = _1439 ? _4795 : _4775;
    assign _196 = _4796;
    always @(posedge _332) begin
        if (_330)
            _4775 <= _1338;
        else
            _4775 <= _196;
    end
    assign _197 = _4775;
    assign _4065 = ~ _1419;
    assign _4066 = _1415 & _4065;
    assign _4275 = _4066 ? _197 : _4274;
    assign _198 = _1434;
    assign _3268 = ~ _198;
    assign _3266 = ~ _1419;
    assign _3267 = _1415 & _3266;
    assign _3269 = _3267 ? _3268 : _651;
    assign _4277 = _3269 ? _1336 : _4275;
    assign _1861 = g_byte[7:1];
    assign _1862 = { _1859,
                     _1861 };
    assign _1853 = g_byte[6:0];
    assign _1860 = { _1853,
                     _1859 };
    assign _1863 = _1852 ? _1862 : _1860;
    assign _4801 = _1788 ? _1863 : _4800;
    assign _4802 = _1775 ? _4801 : _4800;
    assign _4803 = _1753 ? _4802 : _4800;
    assign _4804 = _3355 ? _4800 : _4803;
    assign _4797 = g_data_left ? _4278 : g_byte;
    assign _4798 = _1752 ? g_byte : _4797;
    assign _4799 = _1820 ? _4798 : g_byte;
    assign _4800 = _1812 ? _4799 : g_byte;
    assign _4805 = _1739 ? _4804 : _4800;
    assign _199 = _4805;
    always @(posedge _332) begin
        if (_330)
            g_byte <= _1338;
        else
            g_byte <= _199;
    end
    assign _4278 = _3264 ? _4277 : g_byte;
    assign _4279 = _4278[0:0];
    assign _4287 = { _4279,
                     _4280,
                     _4281,
                     _4282,
                     _4283,
                     _4284,
                     _4285,
                     _4286 };
    assign _1852 = _1418[5:5];
    assign _4288 = _1852 ? _4278 : _4287;
    assign _4289 = _4288[0:0];
    assign _4813 = g_bitpos + _3032;
    assign _4814 = _1788 ? _4813 : _4811;
    assign _4815 = _1775 ? _4814 : _4811;
    assign _4816 = _1753 ? _4815 : _4811;
    assign _4817 = _3355 ? _4811 : _4816;
    assign _4807 = g_bitpos + _3032;
    assign _4808 = g_data_left ? _4807 : g_bitpos;
    assign _4809 = _1752 ? g_bitpos : _4808;
    assign _4810 = _1820 ? _4809 : g_bitpos;
    assign _4811 = _1812 ? _4810 : g_bitpos;
    assign _4818 = _1739 ? _4817 : _4811;
    assign _4820 = _3325 ? _1130 : _4818;
    assign _200 = _4820;
    always @(posedge _332) begin
        if (_330)
            g_bitpos <= _1130;
        else
            g_bitpos <= _200;
    end
    always @* begin
        case (g_bitpos)
        0:
            _4297 <= _4289;
        1:
            _4297 <= _4290;
        2:
            _4297 <= _4291;
        3:
            _4297 <= _4292;
        4:
            _4297 <= _4293;
        5:
            _4297 <= _4294;
        6:
            _4297 <= _4295;
        default:
            _4297 <= _4296;
        endcase
    end
    assign _3982 = _1418[7:7];
    assign _4831 = _268[0:0];
    assign _4832 = ~ _4831;
    assign _4827 = _1386[4:0];
    assign _4829 = _4827 == _2588;
    assign _4824 = _1386[5:5];
    assign _4826 = _4824 == _1122;
    assign _4830 = _4826 & _4829;
    assign _4833 = _4830 & _4832;
    assign _4834 = _4833 ? _1316 : _4823;
    assign _4835 = _3571 ? _4834 : _4823;
    assign _201 = _4835;
    always @(posedge _332) begin
        if (_330)
            _4823 <= _1338;
        else
            _4823 <= _201;
    end
    assign _4846 = _268[0:0];
    assign _4847 = ~ _4846;
    assign _4842 = _1386[4:0];
    assign _4844 = _4842 == _2594;
    assign _4839 = _1386[5:5];
    assign _4841 = _4839 == _1122;
    assign _4845 = _4841 & _4844;
    assign _4848 = _4845 & _4847;
    assign _4849 = _4848 ? _1316 : _4838;
    assign _4850 = _3571 ? _4849 : _4838;
    assign _202 = _4850;
    always @(posedge _332) begin
        if (_330)
            _4838 <= _1338;
        else
            _4838 <= _202;
    end
    assign _4861 = _268[0:0];
    assign _4862 = ~ _4861;
    assign _4857 = _1386[4:0];
    assign _4859 = _4857 == _2600;
    assign _4854 = _1386[5:5];
    assign _4856 = _4854 == _1122;
    assign _4860 = _4856 & _4859;
    assign _4863 = _4860 & _4862;
    assign _4864 = _4863 ? _1316 : _4853;
    assign _4865 = _3571 ? _4864 : _4853;
    assign _203 = _4865;
    always @(posedge _332) begin
        if (_330)
            _4853 <= _1338;
        else
            _4853 <= _203;
    end
    assign _4876 = _268[0:0];
    assign _4877 = ~ _4876;
    assign _4872 = _1386[4:0];
    assign _4874 = _4872 == _2606;
    assign _4869 = _1386[5:5];
    assign _4871 = _4869 == _1122;
    assign _4875 = _4871 & _4874;
    assign _4878 = _4875 & _4877;
    assign _4879 = _4878 ? _1316 : _4868;
    assign _4880 = _3571 ? _4879 : _4868;
    assign _204 = _4880;
    always @(posedge _332) begin
        if (_330)
            _4868 <= _1338;
        else
            _4868 <= _204;
    end
    assign _5041 = { _4868,
                     _4853,
                     _4838,
                     _4823 };
    assign _5034 = g_crc[30:0];
    assign _5036 = { _5034,
                     _1122 };
    assign _5027 = g_crc[31:31];
    assign _5028 = _1859 ^ _5027;
    assign _5030 = _5028 ? _5007 : _1305;
    assign _5024 = g_crc[30:0];
    assign _5026 = { _5024,
                     _1122 };
    assign _5031 = _5026 ^ _5030;
    assign _4888 = _268[0:0];
    assign _4889 = ~ _4888;
    assign _4884 = _1386[4:0];
    assign _4886 = _4884 == _2648;
    assign _4881 = _1386[5:5];
    assign _4883 = _4881 == _1122;
    assign _4887 = _4883 & _4886;
    assign _4890 = _4887 & _4889;
    assign _4891 = _4890 ? _1316 : _4753;
    assign _4892 = _3571 ? _4891 : _4753;
    assign _205 = _4892;
    always @(posedge _332) begin
        if (_330)
            _4753 <= _1338;
        else
            _4753 <= _205;
    end
    assign _4754 = _4753[5:0];
    assign _5020 = g_cnt[5:0];
    assign _5021 = _5020 < _4754;
    assign _5022 = ~ _5021;
    assign _5015 = g_cnt[15:6];
    assign _5017 = _5015 == _1134;
    assign _5018 = ~ _5017;
    assign _4900 = _268[0:0];
    assign _4901 = ~ _4900;
    assign _4896 = _1386[4:0];
    assign _4898 = _4896 == _2558;
    assign _4893 = _1386[5:5];
    assign _4895 = _4893 == _1122;
    assign _4899 = _4895 & _4898;
    assign _4902 = _4899 & _4901;
    assign _4903 = _4902 ? _1316 : _1783;
    assign _4904 = _3571 ? _4903 : _1783;
    assign _206 = _4904;
    always @(posedge _332) begin
        if (_330)
            _1783 <= _1338;
        else
            _1783 <= _206;
    end
    assign _3888 = _1783[6:6];
    assign _5014 = ~ _3888;
    assign _5019 = _5014 | _5018;
    assign _5023 = _5019 | _5022;
    assign _5032 = _5023 ? _5031 : _5013;
    assign _5033 = _1775 ? _5032 : _5013;
    assign _4915 = _268[0:0];
    assign _4916 = ~ _4915;
    assign _4911 = _1386[4:0];
    assign _4913 = _4911 == _2552;
    assign _4908 = _1386[5:5];
    assign _4910 = _4908 == _1122;
    assign _4914 = _4910 & _4913;
    assign _4917 = _4914 & _4916;
    assign _4918 = _4917 ? _1316 : _4907;
    assign _4919 = _3571 ? _4918 : _4907;
    assign _207 = _4919;
    always @(posedge _332) begin
        if (_330)
            _4907 <= _1338;
        else
            _4907 <= _207;
    end
    assign _4934 = _4907[5:0];
    assign _4929 = g_left - _3861;
    assign _4930 = _3977 ? _4929 : _4927;
    assign _4931 = _1753 ? _4930 : _4927;
    assign _4932 = _3355 ? _4927 : _4931;
    assign _4923 = g_left - _3861;
    assign _4924 = g_data_left ? g_left : _4923;
    assign _4925 = _1752 ? g_left : _4924;
    assign _4926 = _1820 ? _4925 : g_left;
    assign _4927 = _1812 ? _4926 : g_left;
    assign _4933 = _1739 ? _4932 : _4927;
    assign _4935 = _4921 ? _4934 : _4933;
    assign _4937 = _3325 ? _2436 : _4935;
    assign _208 = _4937;
    always @(posedge _332) begin
        if (_330)
            g_left <= _2436;
        else
            g_left <= _208;
    end
    assign _1818 = g_left == _2436;
    assign _1819 = ~ _1818;
    assign _3975 = ~ g_data_left;
    assign _3974 = _1739 & _1753;
    assign _3976 = _3974 & _3975;
    assign _3977 = _3976 & _1819;
    assign _5037 = _3977 ? _5036 : _5033;
    assign _1753 = ~ _1752;
    assign _5038 = _1753 ? _5037 : _5013;
    assign _5039 = _3355 ? _5013 : _5038;
    assign _4948 = _268[0:0];
    assign _4949 = ~ _4948;
    assign _4944 = _1386[4:0];
    assign _4946 = _4944 == _2564;
    assign _4941 = _1386[5:5];
    assign _4943 = _4941 == _1122;
    assign _4947 = _4943 & _4946;
    assign _4950 = _4947 & _4949;
    assign _4951 = _4950 ? _1316 : _4940;
    assign _4952 = _3571 ? _4951 : _4940;
    assign _209 = _4952;
    always @(posedge _332) begin
        if (_330)
            _4940 <= _1338;
        else
            _4940 <= _209;
    end
    assign _4963 = _268[0:0];
    assign _4964 = ~ _4963;
    assign _4959 = _1386[4:0];
    assign _4961 = _4959 == _2570;
    assign _4956 = _1386[5:5];
    assign _4958 = _4956 == _1122;
    assign _4962 = _4958 & _4961;
    assign _4965 = _4962 & _4964;
    assign _4966 = _4965 ? _1316 : _4955;
    assign _4967 = _3571 ? _4966 : _4955;
    assign _210 = _4967;
    always @(posedge _332) begin
        if (_330)
            _4955 <= _1338;
        else
            _4955 <= _210;
    end
    assign _4978 = _268[0:0];
    assign _4979 = ~ _4978;
    assign _4974 = _1386[4:0];
    assign _4976 = _4974 == _2576;
    assign _4971 = _1386[5:5];
    assign _4973 = _4971 == _1122;
    assign _4977 = _4973 & _4976;
    assign _4980 = _4977 & _4979;
    assign _4981 = _4980 ? _1316 : _4970;
    assign _4982 = _3571 ? _4981 : _4970;
    assign _211 = _4982;
    always @(posedge _332) begin
        if (_330)
            _4970 <= _1338;
        else
            _4970 <= _211;
    end
    assign _4993 = _268[0:0];
    assign _4994 = ~ _4993;
    assign _4989 = _1386[4:0];
    assign _4991 = _4989 == _2582;
    assign _4986 = _1386[5:5];
    assign _4988 = _4986 == _1122;
    assign _4992 = _4988 & _4991;
    assign _4995 = _4992 & _4994;
    assign _4996 = _4995 ? _1316 : _4985;
    assign _4997 = _3571 ? _4996 : _4985;
    assign _212 = _4997;
    always @(posedge _332) begin
        if (_330)
            _4985 <= _1338;
        else
            _4985 <= _212;
    end
    assign _5007 = { _4985,
                     _4970,
                     _4955,
                     _4940 };
    assign _5004 = g_crc[31:31];
    assign _5005 = _4299 ^ _5004;
    assign _5008 = _5005 ? _5007 : _1305;
    assign _5001 = g_crc[30:0];
    assign _5003 = { _5001,
                     _1122 };
    assign _5009 = _5003 ^ _5008;
    assign _4998 = g_crc[30:0];
    assign _5000 = { _4998,
                     _1122 };
    assign _5010 = g_data_left ? _5009 : _5000;
    assign _5011 = _1752 ? g_crc : _5010;
    assign _5012 = _1820 ? _5011 : g_crc;
    assign _5013 = _1812 ? _5012 : g_crc;
    assign _5040 = _1739 ? _5039 : _5013;
    assign _5042 = _3325 ? _5041 : _5040;
    assign _5044 = _3091 ? _1305 : _5042;
    assign _213 = _5044;
    always @(posedge _332) begin
        if (_330)
            g_crc <= _1305;
        else
            g_crc <= _213;
    end
    assign _3981 = g_crc[31:31];
    assign _3983 = _3981 ^ _3982;
    assign _4298 = g_data_left ? _4297 : _3983;
    assign _4299 = _1752 ? _3352 : _4298;
    assign _5045 = _1820 ? _4299 : g_last;
    assign _5046 = _1812 ? _5045 : g_last;
    assign _5048 = _1739 ? _5047 : _5046;
    assign _5050 = _3325 ? _3297 : _5048;
    assign _214 = _5050;
    always @(posedge _332) begin
        if (_330)
            g_last <= vdd;
        else
            g_last <= _214;
    end
    assign _3351 = ~ g_last;
    assign _3348 = _1743 == _1329;
    assign _3352 = _3348 ? _3351 : gnd;
    assign _5052 = _1659 == _1329;
    assign _5053 = _5052 ? _1651 : g_prev;
    assign _5054 = _1739 ? _5053 : g_prev;
    assign _5056 = _3325 ? _3297 : _5054;
    assign _215 = _5056;
    always @(posedge _332) begin
        if (_330)
            g_prev <= vdd;
        else
            g_prev <= _215;
    end
    assign _1858 = _1651 == g_prev;
    assign _1855 = _1659 == _1329;
    assign _1859 = _1855 ? _1858 : _1651;
    assign _3353 = _1859 == _3352;
    assign _3354 = ~ _3353;
    assign _3355 = _1752 & _3354;
    assign _5067 = _3355 ? _5062 : _5066;
    assign _5058 = g_cnt + _6187;
    assign _5059 = g_data_left ? _5058 : g_cnt;
    assign _5060 = _1752 ? g_cnt : _5059;
    assign _5061 = _1820 ? _5060 : g_cnt;
    assign _5062 = _1812 ? _5061 : g_cnt;
    assign _5068 = _1739 ? _5067 : _5062;
    assign _5070 = _3325 ? _1229 : _5068;
    assign _216 = _5070;
    always @(posedge _332) begin
        if (_330)
            g_cnt <= _1229;
        else
            g_cnt <= _216;
    end
    assign g_data_left = g_cnt < _1773;
    assign _1813 = _1752 | g_data_left;
    assign _1820 = _1813 | _1819;
    assign _5087 = _1820 ? _5086 : g_run;
    assign _5088 = _1812 ? _5087 : g_run;
    assign _5106 = _1739 ? _5105 : _5088;
    assign _5108 = _3325 ? _1130 : _5106;
    assign _217 = _5108;
    always @(posedge _332) begin
        if (_330)
            g_run <= _1130;
        else
            g_run <= _217;
    end
    assign _1751 = g_run == _1750;
    assign _5116 = _268[0:0];
    assign _5117 = ~ _5116;
    assign _5112 = _1386[4:0];
    assign _5114 = _5112 == _2546;
    assign _5109 = _1386[5:5];
    assign _5111 = _5109 == _1122;
    assign _5115 = _5111 & _5114;
    assign _5118 = _5115 & _5117;
    assign _5119 = _5118 ? _1316 : _1742;
    assign _5120 = _3571 ? _5119 : _1742;
    assign _218 = _5120;
    always @(posedge _332) begin
        if (_330)
            _1742 <= _1338;
        else
            _1742 <= _218;
    end
    assign _1743 = _1742[1:0];
    assign _1745 = _1743 == _2192;
    assign _1746 = ~ _1745;
    assign _1752 = _1746 & _1751;
    assign _3260 = ~ _1752;
    assign _3261 = _3260 & g_data_left;
    assign _3264 = _3261 & _3263;
    assign _1735 = ~ _1729;
    assign _1736 = _1732 & _1735;
    always @(posedge _332) begin
        if (_330)
            _1732 <= _1122;
        else
            _1732 <= _1729;
    end
    assign _1733 = ~ _1732;
    assign _1725 = _359[7:7];
    assign _1724 = _359[6:6];
    assign _1723 = _359[5:5];
    assign _1722 = _359[4:4];
    assign _1721 = _359[3:3];
    assign _1720 = _359[2:2];
    assign _1719 = _359[1:1];
    assign _1718 = _359[0:0];
    assign _1717 = _1638[2:0];
    always @* begin
        case (_1717)
        0:
            _1726 <= _1718;
        1:
            _1726 <= _1719;
        2:
            _1726 <= _1720;
        3:
            _1726 <= _1721;
        4:
            _1726 <= _1722;
        5:
            _1726 <= _1723;
        6:
            _1726 <= _1724;
        default:
            _1726 <= _1725;
        endcase
    end
    always @(posedge _332) begin
        if (_330)
            _1729 <= _1122;
        else
            _1729 <= _1726;
    end
    assign _1734 = _1729 & _1733;
    assign _1716 = _1418[2:2];
    assign _1737 = _1716 ? _1736 : _1734;
    assign _1808 = _1710 == _1229;
    assign _1806 = _1668 == _1229;
    assign _1702 = ~ _1427;
    assign _1693 = _1676[15:2];
    assign _1694 = { _2192,
                     _1693 };
    assign _1690 = _1676[15:1];
    assign _1691 = { _1122,
                     _1690 };
    assign _1695 = _1691 + _1694;
    assign _1687 = _1676[15:1];
    assign _1688 = { _1122,
                     _1687 };
    assign _1685 = _1419 & _1661;
    assign _1696 = _1685 ? _1695 : _1688;
    always @(posedge _332) begin
        if (_330)
            _1699 <= _1229;
        else
            _1699 <= _1696;
    end
    assign _1700 = _1668 < _1699;
    assign _1677 = _1676[15:2];
    assign _1678 = { _2192,
                     _1677 };
    always @(posedge _332) begin
        if (_330)
            _1681 <= _1229;
        else
            _1681 <= _1678;
    end
    assign _5206 = ~ _1427;
    assign _5207 = _1701 & _5206;
    assign _5208 = _5207 ? _1710 : _1668;
    assign _5210 = _1664 ? _1229 : _5208;
    assign _5212 = _5210 + _6187;
    assign _5190 = _5184 == _1189;
    assign _1706 = _1676[15:1];
    assign _1707 = { _1122,
                     _1706 };
    always @(posedge _332) begin
        if (_330)
            _1710 <= _1229;
        else
            _1710 <= _1707;
    end
    assign _5186 = { gnd,
                     _1710 };
    assign _5187 = _5186 == _5184;
    assign _5180 = { gnd,
                     _1676 };
    always @(posedge _332) begin
        if (_330)
            _5183 <= _1189;
        else
            _5183 <= _5180;
    end
    assign _5128 = _268[0:0];
    assign _5129 = ~ _5128;
    assign _5124 = _1386[4:0];
    assign _5126 = _5124 == _2516;
    assign _5121 = _1386[5:5];
    assign _5123 = _5121 == _1122;
    assign _5127 = _5123 & _5126;
    assign _5130 = _5127 & _5129;
    assign _5131 = _5130 ? _1316 : _1675;
    assign _5132 = _3571 ? _5131 : _1675;
    assign _219 = _5132;
    always @(posedge _332) begin
        if (_330)
            _1675 <= _1338;
        else
            _1675 <= _219;
    end
    assign _5140 = _268[0:0];
    assign _5141 = ~ _5140;
    assign _5136 = _1386[4:0];
    assign _5138 = _5136 == _2522;
    assign _5133 = _1386[5:5];
    assign _5135 = _5133 == _1122;
    assign _5139 = _5135 & _5138;
    assign _5142 = _5139 & _5141;
    assign _5143 = _5142 ? _1316 : _1672;
    assign _5144 = _3571 ? _5143 : _1672;
    assign _220 = _5144;
    always @(posedge _332) begin
        if (_330)
            _1672 <= _1338;
        else
            _1672 <= _220;
    end
    assign _1676 = { _1672,
                     _1675 };
    assign _5174 = { gnd,
                     _1676 };
    assign _5176 = _5174 - _4412;
    always @(posedge _332) begin
        if (_330)
            _5179 <= _1189;
        else
            _5179 <= _5176;
    end
    assign _5155 = _268[0:0];
    assign _5156 = ~ _5155;
    assign _5151 = _1386[4:0];
    assign _5153 = _5151 == _2528;
    assign _5148 = _1386[5:5];
    assign _5150 = _5148 == _1122;
    assign _5154 = _5150 & _5153;
    assign _5157 = _5154 & _5156;
    assign _5158 = _5157 ? _1316 : _5147;
    assign _5159 = _3571 ? _5158 : _5147;
    assign _221 = _5159;
    always @(posedge _332) begin
        if (_330)
            _5147 <= _1338;
        else
            _5147 <= _221;
    end
    assign _5194 = { gnd,
                     _5147 };
    assign _5196 = _5195[7:0];
    assign _5197 = _5192 ? _5196 : _5168;
    assign _5198 = _5165 ? _5197 : _5168;
    assign _5200 = _3325 ? _1338 : _5198;
    assign _222 = _5200;
    always @(posedge _332) begin
        if (_330)
            _5168 <= _1338;
        else
            _5168 <= _222;
    end
    assign _5193 = { gnd,
                     _5168 };
    assign _5195 = _5193 + _5194;
    assign _5201 = _5195[8:8];
    assign _5202 = _5192 ? _5201 : _5173;
    assign _5203 = _5165 ? _5202 : _5173;
    assign _5205 = _3325 ? _1122 : _5203;
    assign _223 = _5205;
    always @(posedge _332) begin
        if (_330)
            _5173 <= _1122;
        else
            _5173 <= _223;
    end
    assign _5184 = _5173 ? _5183 : _5179;
    assign _5170 = { gnd,
                     _1668 };
    assign _5185 = _5170 == _5184;
    assign _5188 = _1703 ? _5187 : _5185;
    assign _5191 = _1664 ? _5190 : _5188;
    assign _5169 = ~ _1635;
    assign _5192 = _5169 & _5191;
    assign _5214 = _5192 ? _1229 : _5212;
    assign _5164 = ~ _1635;
    assign _5161 = _1427 & _1658;
    assign _668 = g_mode_0 == _1388;
    assign _5160 = _1429 | _668;
    assign _5162 = _5160 | _5161;
    assign _5163 = _5162 | _1801;
    assign _5165 = _5163 & _5164;
    assign _5215 = _5165 ? _5214 : _1668;
    assign _5217 = _3325 ? _1229 : _5215;
    assign _224 = _5217;
    always @(posedge _332) begin
        if (_330)
            _1668 <= _1229;
        else
            _1668 <= _224;
    end
    assign _1682 = _1668 < _1681;
    assign _1683 = ~ _1682;
    assign _1665 = _1658 & _1661;
    assign _1684 = _1665 & _1683;
    assign _1701 = _1684 & _1700;
    assign _1703 = _1701 & _1702;
    assign _1809 = _1703 ? _1808 : _1806;
    assign _1659 = _1418[4:3];
    assign _1661 = _1659 == _1330;
    assign _1662 = ~ _1661;
    assign _1663 = _1427 | _1662;
    assign _1657 = ~ _1635;
    always @(posedge _332) begin
        if (_330)
            _1654 <= _1122;
        else
            _1654 <= _1651;
    end
    assign _1647 = _359[7:7];
    assign _1646 = _359[6:6];
    assign _1645 = _359[5:5];
    assign _1644 = _359[4:4];
    assign _1643 = _359[3:3];
    assign _1642 = _359[2:2];
    assign _1641 = _359[1:1];
    assign _1640 = _359[0:0];
    assign _5225 = _268[0:0];
    assign _5226 = ~ _5225;
    assign _5221 = _1386[4:0];
    assign _5223 = _5221 == _2540;
    assign _5218 = _1386[5:5];
    assign _5220 = _5218 == _1122;
    assign _5224 = _5220 & _5223;
    assign _5227 = _5224 & _5226;
    assign _5228 = _5227 ? _1316 : _1638;
    assign _5229 = _3571 ? _5228 : _1638;
    assign _225 = _5229;
    always @(posedge _332) begin
        if (_330)
            _1638 <= _1338;
        else
            _1638 <= _225;
    end
    assign _1639 = _1638[5:3];
    always @* begin
        case (_1639)
        0:
            _1648 <= _1640;
        1:
            _1648 <= _1641;
        2:
            _1648 <= _1642;
        3:
            _1648 <= _1643;
        4:
            _1648 <= _1644;
        5:
            _1648 <= _1645;
        6:
            _1648 <= _1646;
        default:
            _1648 <= _1647;
        endcase
    end
    always @(posedge _332) begin
        if (_330)
            _1651 <= _1122;
        else
            _1651 <= _1648;
    end
    assign _1655 = _1651 ^ _1654;
    assign _1656 = _1419 & _1655;
    assign _1658 = _1656 & _1657;
    assign _1664 = _1658 & _1663;
    assign _1810 = _1664 ? vdd : _1809;
    assign _1635 = _1418[1:1];
    assign _1811 = _1635 ? _1737 : _1810;
    assign _1803 = ~ _1419;
    assign _5307 = ~ _1472;
    assign _1470 = f_pkt_addr0 < _1469;
    assign _1471 = ~ _1470;
    assign _1460 = { gnd,
                     _1444 };
    assign _5237 = _268[0:0];
    assign _5238 = ~ _5237;
    assign _5233 = _1386[4:0];
    assign _5235 = _5233 == _2660;
    assign _5230 = _1386[5:5];
    assign _5232 = _5230 == _1122;
    assign _5236 = _5232 & _5235;
    assign _5239 = _5236 & _5238;
    assign _5240 = _5239 ? _1316 : _1456;
    assign _5241 = _3571 ? _5240 : _1456;
    assign _226 = _5241;
    always @(posedge _332) begin
        if (_330)
            _1456 <= _1338;
        else
            _1456 <= _226;
    end
    assign _5249 = _268[0:0];
    assign _5250 = ~ _5249;
    assign _5245 = _1386[4:0];
    assign _5247 = _5245 == _2666;
    assign _5242 = _1386[5:5];
    assign _5244 = _5242 == _1122;
    assign _5248 = _5244 & _5247;
    assign _5251 = _5248 & _5250;
    assign _5252 = _5251 ? _1316 : _1453;
    assign _5253 = _3571 ? _5252 : _1453;
    assign _227 = _5253;
    always @(posedge _332) begin
        if (_330)
            _1453 <= _1338;
        else
            _1453 <= _227;
    end
    assign _1457 = { _1453,
                     _1456 };
    assign _1458 = _1457[11:0];
    assign _1459 = { gnd,
                     _1458 };
    assign f_pkt_addr0 = _1459 + _1460;
    assign _1462 = f_pkt_addr0[12:12];
    assign _1463 = ~ _1462;
    assign _5261 = _268[0:0];
    assign _5262 = ~ _5261;
    assign _5257 = _1386[4:0];
    assign _5259 = _5257 == _2672;
    assign _5254 = _1386[5:5];
    assign _5256 = _5254 == _1122;
    assign _5260 = _5256 & _5259;
    assign _5263 = _5260 & _5262;
    assign _5264 = _5263 ? _1316 : _1447;
    assign _5265 = _3571 ? _5264 : _1447;
    assign _228 = _5265;
    always @(posedge _332) begin
        if (_330)
            _1447 <= _1338;
        else
            _1447 <= _228;
    end
    assign _1448 = { _1414,
                     _1447 };
    assign _1449 = _1448[11:0];
    assign _5277 = _1444 + _3527;
    assign _5274 = _1444 + _3527;
    assign _5272 = f_pkt_g0 & f_pkt_tx_req0;
    assign _5275 = _5272 ? _5274 : _1444;
    assign _1474 = _1415 & _1419;
    assign _1478 = _1474 & f_pkt_wv0;
    assign _1842 = f_pkt_g0 & _1478;
    assign _5267 = _1842 ? _1122 : f_pkt_wv0;
    assign _5269 = f_pkt_acc0 ? _3297 : _5267;
    assign _229 = _5269;
    always @(posedge _332) begin
        if (_330)
            f_pkt_wv0 <= _1122;
        else
            f_pkt_wv0 <= _229;
    end
    assign _1841 = ~ f_pkt_wv0;
    assign _1843 = _1841 | _1842;
    assign _1839 = _1415 & _1419;
    assign f_pkt_push0 = _1838 & _1839;
    assign _1844 = f_pkt_push0 & _1843;
    assign f_pkt_acc0 = _1844 & _1472;
    assign _5278 = f_pkt_acc0 ? _5277 : _5275;
    assign _5280 = _5271 ? _1345 : _5278;
    assign _230 = _5280;
    always @(posedge _332) begin
        if (_330)
            _1444 <= _1345;
        else
            _1444 <= _230;
    end
    assign _1450 = _1444 < _1449;
    assign _1464 = _1450 & _1463;
    assign _1472 = _1464 & _1471;
    assign _1440 = ~ _1439;
    assign _1435 = ~ _1434;
    assign _1430 = _1427 | _1429;
    assign _5288 = _5271 ? _3297 : _1424;
    assign _5290 = _5286 ? _1122 : _5288;
    assign _231 = _5290;
    always @(posedge _332) begin
        if (_330)
            _1424 <= _1122;
        else
            _1424 <= _231;
    end
    assign _1420 = ~ _1419;
    assign _1421 = _1415 & _1420;
    assign _1425 = _1421 & _1424;
    assign _1431 = _1425 & _1430;
    assign _1436 = _1431 & _1435;
    assign _1441 = _1436 & _1440;
    assign f_pkt_tx_req0 = _1441 & _1472;
    assign _1479 = f_pkt_tx_req0 | _1478;
    assign _1407 = f_beat < _3050;
    assign f_fetch_rd = f_in_fetch & _1407;
    assign _1409 = f_fetch_rd | f_sweeping;
    assign _1410 = _1409 | f_store_we;
    assign _1411 = ~ _1410;
    assign f_pkt_g0 = _1411 & _1479;
    assign _5291 = f_pkt_g0 & f_pkt_tx_req0;
    assign _5293 = _5271 ? _1122 : _5291;
    assign _5295 = _5286 ? _1122 : _5293;
    assign _232 = _5295;
    always @(posedge _332) begin
        if (_330)
            _1439 <= _1122;
        else
            _1439 <= _232;
    end
    assign _5300 = _1439 ? _3297 : _1434;
    assign _5296 = ~ _1419;
    assign _5297 = _1415 & _5296;
    assign _5298 = _5297 & _3271;
    assign _5302 = _5298 ? _1122 : _5300;
    assign _5271 = _270 == _3032;
    assign _5304 = _5271 ? _1122 : _5302;
    assign _5284 = _270 == _3050;
    assign _5282 = _270 == _3038;
    assign _5285 = _5282 | _5284;
    assign _5286 = _5285 | _2187;
    assign _5306 = _5286 ? _1122 : _5304;
    assign _233 = _5306;
    always @(posedge _332) begin
        if (_330)
            _1434 <= _1122;
        else
            _1434 <= _233;
    end
    assign _5308 = _1434 | _5307;
    assign _234 = _5308;
    assign _1798 = ~ _1419;
    assign _5316 = _268[0:0];
    assign _5317 = ~ _5316;
    assign _5312 = _1386[4:0];
    assign _5314 = _5312 == _2678;
    assign _5309 = _1386[5:5];
    assign _5311 = _5309 == _1122;
    assign _5315 = _5311 & _5314;
    assign _5318 = _5315 & _5317;
    assign _5319 = _5318 ? _1316 : _1414;
    assign _5320 = _3571 ? _5319 : _1414;
    assign _235 = _5320;
    always @(posedge _332) begin
        if (_330)
            _1414 <= _1338;
        else
            _1414 <= _235;
    end
    assign _1415 = _1414[7:7];
    assign _1799 = _1415 & _1798;
    assign _1427 = g_mode_0 == _1329;
    assign _1800 = _1427 & _1799;
    assign _1801 = _1800 & _234;
    assign _1802 = _1429 | _1801;
    assign _1804 = _1802 & _1803;
    assign _1812 = _1804 & _1811;
    assign _3265 = _1812 & _3264;
    assign _3271 = _3265 & _3270;
    assign _3275 = _3271 & _3274;
    assign _3292 = _3275 | _3291;
    assign _3257 = _3253 == _1330;
    assign _3255 = _3253 == _1329;
    assign _3258 = _3255 | _3257;
    assign _5321 = _2191 & _3258;
    assign _5322 = _5321 | _3292;
    assign _236 = _5322;
    assign _5324 = _236 & _5323;
    assign _5327 = _5324 ? _5326 : _4069;
    assign _237 = _5327;
    always @(posedge _332) begin
        if (_330)
            _4069 <= _2516;
        else
            _4069 <= _237;
    end
    always @* begin
        case (_4069)
        0:
            _4274 <= _4087;
        1:
            _4274 <= _4093;
        2:
            _4274 <= _4099;
        3:
            _4274 <= _4105;
        4:
            _4274 <= _4111;
        5:
            _4274 <= _4117;
        6:
            _4274 <= _4123;
        7:
            _4274 <= _4129;
        8:
            _4274 <= _4135;
        9:
            _4274 <= _4141;
        10:
            _4274 <= _4147;
        11:
            _4274 <= _4153;
        12:
            _4274 <= _4159;
        13:
            _4274 <= _4165;
        14:
            _4274 <= _4171;
        15:
            _4274 <= _4177;
        16:
            _4274 <= _4183;
        17:
            _4274 <= _4189;
        18:
            _4274 <= _4195;
        19:
            _4274 <= _4201;
        20:
            _4274 <= _4207;
        21:
            _4274 <= _4213;
        22:
            _4274 <= _4219;
        23:
            _4274 <= _4225;
        24:
            _4274 <= _4231;
        25:
            _4274 <= _4237;
        26:
            _4274 <= _4243;
        27:
            _4274 <= _4249;
        28:
            _4274 <= _4255;
        29:
            _4274 <= _4261;
        30:
            _4274 <= _4267;
        default:
            _4274 <= _4273;
        endcase
    end
    assign _4329 = ~ _1493;
    assign _4330 = _1489 & _4329;
    assign _4331 = _4330 ? _178 : _4274;
    assign _238 = _1508;
    assign _3284 = ~ _238;
    assign _3282 = ~ _1493;
    assign _3283 = _1489 & _3282;
    assign _3285 = _3283 ? _3284 : _651;
    assign _4333 = _3285 ? _1336 : _4331;
    assign _2093 = g_byte_0[7:1];
    assign _2094 = { _2091,
                     _2093 };
    assign _2085 = g_byte_0[6:0];
    assign _2092 = { _2085,
                     _2091 };
    assign _2095 = _2084 ? _2094 : _2092;
    assign _5332 = _2020 ? _2095 : _5331;
    assign _5333 = _2007 ? _5332 : _5331;
    assign _5334 = _1985 ? _5333 : _5331;
    assign _5335 = _3394 ? _5331 : _5334;
    assign _5328 = g_data_left_0 ? _4334 : g_byte_0;
    assign _5329 = _1984 ? g_byte_0 : _5328;
    assign _5330 = _2052 ? _5329 : g_byte_0;
    assign _5331 = _2044 ? _5330 : g_byte_0;
    assign _5336 = _1971 ? _5335 : _5331;
    assign _239 = _5336;
    always @(posedge _332) begin
        if (_330)
            g_byte_0 <= _1338;
        else
            g_byte_0 <= _239;
    end
    assign _4334 = _3280 ? _4333 : g_byte_0;
    assign _4335 = _4334[0:0];
    assign _4343 = { _4335,
                     _4336,
                     _4337,
                     _4338,
                     _4339,
                     _4340,
                     _4341,
                     _4342 };
    assign _2084 = _1492[5:5];
    assign _4344 = _2084 ? _4334 : _4343;
    assign _4345 = _4344[0:0];
    assign _5344 = g_bitpos_0 + _3032;
    assign _2016 = _2015[5:0];
    assign _2012 = g_cnt_0[5:0];
    assign _2017 = _2012 < _2016;
    assign _2018 = ~ _2017;
    assign _2008 = g_cnt_0[15:6];
    assign _2010 = _2008 == _1134;
    assign _2011 = ~ _2010;
    assign _2019 = _2011 | _2018;
    assign _2020 = _2007 & _2019;
    assign _5345 = _2020 ? _5344 : _5342;
    assign _5346 = _2007 ? _5345 : _5342;
    assign _5347 = _1985 ? _5346 : _5342;
    assign _5348 = _3394 ? _5342 : _5347;
    assign _5338 = g_bitpos_0 + _3032;
    assign _5339 = g_data_left_0 ? _5338 : g_bitpos_0;
    assign _5340 = _1984 ? g_bitpos_0 : _5339;
    assign _5341 = _2052 ? _5340 : g_bitpos_0;
    assign _5342 = _2044 ? _5341 : g_bitpos_0;
    assign _5349 = _1971 ? _5348 : _5342;
    assign _5351 = _3364 ? _1130 : _5349;
    assign _240 = _5351;
    always @(posedge _332) begin
        if (_330)
            g_bitpos_0 <= _1130;
        else
            g_bitpos_0 <= _240;
    end
    always @* begin
        case (g_bitpos_0)
        0:
            _4353 <= _4345;
        1:
            _4353 <= _4346;
        2:
            _4353 <= _4347;
        3:
            _4353 <= _4348;
        4:
            _4353 <= _4349;
        5:
            _4353 <= _4350;
        6:
            _4353 <= _4351;
        default:
            _4353 <= _4352;
        endcase
    end
    assign _3842 = _1492[7:7];
    assign _5362 = _268[1:1];
    assign _5363 = ~ _5362;
    assign _5358 = _1386[4:0];
    assign _5360 = _5358 == _2588;
    assign _5355 = _1386[5:5];
    assign _5357 = _5355 == _3297;
    assign _5361 = _5357 & _5360;
    assign _5364 = _5361 & _5363;
    assign _5365 = _5364 ? _1316 : _5354;
    assign _5366 = _3571 ? _5365 : _5354;
    assign _241 = _5366;
    always @(posedge _332) begin
        if (_330)
            _5354 <= _1338;
        else
            _5354 <= _241;
    end
    assign _5377 = _268[1:1];
    assign _5378 = ~ _5377;
    assign _5373 = _1386[4:0];
    assign _5375 = _5373 == _2594;
    assign _5370 = _1386[5:5];
    assign _5372 = _5370 == _3297;
    assign _5376 = _5372 & _5375;
    assign _5379 = _5376 & _5378;
    assign _5380 = _5379 ? _1316 : _5369;
    assign _5381 = _3571 ? _5380 : _5369;
    assign _242 = _5381;
    always @(posedge _332) begin
        if (_330)
            _5369 <= _1338;
        else
            _5369 <= _242;
    end
    assign _5392 = _268[1:1];
    assign _5393 = ~ _5392;
    assign _5388 = _1386[4:0];
    assign _5390 = _5388 == _2600;
    assign _5385 = _1386[5:5];
    assign _5387 = _5385 == _3297;
    assign _5391 = _5387 & _5390;
    assign _5394 = _5391 & _5393;
    assign _5395 = _5394 ? _1316 : _5384;
    assign _5396 = _3571 ? _5395 : _5384;
    assign _243 = _5396;
    always @(posedge _332) begin
        if (_330)
            _5384 <= _1338;
        else
            _5384 <= _243;
    end
    assign _5407 = _268[1:1];
    assign _5408 = ~ _5407;
    assign _5403 = _1386[4:0];
    assign _5405 = _5403 == _2606;
    assign _5400 = _1386[5:5];
    assign _5402 = _5400 == _3297;
    assign _5406 = _5402 & _5405;
    assign _5409 = _5406 & _5408;
    assign _5410 = _5409 ? _1316 : _5399;
    assign _5411 = _3571 ? _5410 : _5399;
    assign _244 = _5411;
    always @(posedge _332) begin
        if (_330)
            _5399 <= _1338;
        else
            _5399 <= _244;
    end
    assign _5572 = { _5399,
                     _5384,
                     _5369,
                     _5354 };
    assign _5565 = g_crc_0[30:0];
    assign _5567 = { _5565,
                     _1122 };
    assign _5558 = g_crc_0[31:31];
    assign _5559 = _2091 ^ _5558;
    assign _5561 = _5559 ? _5538 : _1305;
    assign _5555 = g_crc_0[30:0];
    assign _5557 = { _5555,
                     _1122 };
    assign _5562 = _5557 ^ _5561;
    assign _5419 = _268[1:1];
    assign _5420 = ~ _5419;
    assign _5415 = _1386[4:0];
    assign _5417 = _5415 == _2648;
    assign _5412 = _1386[5:5];
    assign _5414 = _5412 == _3297;
    assign _5418 = _5414 & _5417;
    assign _5421 = _5418 & _5420;
    assign _5422 = _5421 ? _1316 : _4515;
    assign _5423 = _3571 ? _5422 : _4515;
    assign _245 = _5423;
    always @(posedge _332) begin
        if (_330)
            _4515 <= _1338;
        else
            _4515 <= _245;
    end
    assign _4516 = _4515[5:0];
    assign _5551 = g_cnt_0[5:0];
    assign _5552 = _5551 < _4516;
    assign _5553 = ~ _5552;
    assign _5546 = g_cnt_0[15:6];
    assign _5548 = _5546 == _1134;
    assign _5549 = ~ _5548;
    assign _5431 = _268[1:1];
    assign _5432 = ~ _5431;
    assign _5427 = _1386[4:0];
    assign _5429 = _5427 == _2558;
    assign _5424 = _1386[5:5];
    assign _5426 = _5424 == _3297;
    assign _5430 = _5426 & _5429;
    assign _5433 = _5430 & _5432;
    assign _5434 = _5433 ? _1316 : _2015;
    assign _5435 = _3571 ? _5434 : _2015;
    assign _246 = _5435;
    always @(posedge _332) begin
        if (_330)
            _2015 <= _1338;
        else
            _2015 <= _246;
    end
    assign _3748 = _2015[6:6];
    assign _5545 = ~ _3748;
    assign _5550 = _5545 | _5549;
    assign _5554 = _5550 | _5553;
    assign _5563 = _5554 ? _5562 : _5544;
    assign _1986 = _1971 & _1985;
    assign _2007 = _1986 & g_data_left_0;
    assign _5564 = _2007 ? _5563 : _5544;
    assign _5446 = _268[1:1];
    assign _5447 = ~ _5446;
    assign _5442 = _1386[4:0];
    assign _5444 = _5442 == _2552;
    assign _5439 = _1386[5:5];
    assign _5441 = _5439 == _3297;
    assign _5445 = _5441 & _5444;
    assign _5448 = _5445 & _5447;
    assign _5449 = _5448 ? _1316 : _5438;
    assign _5450 = _3571 ? _5449 : _5438;
    assign _247 = _5450;
    always @(posedge _332) begin
        if (_330)
            _5438 <= _1338;
        else
            _5438 <= _247;
    end
    assign _5465 = _5438[5:0];
    assign _5460 = g_left_0 - _3861;
    assign _5461 = _3837 ? _5460 : _5458;
    assign _5462 = _1985 ? _5461 : _5458;
    assign _5463 = _3394 ? _5458 : _5462;
    assign _5454 = g_left_0 - _3861;
    assign _5455 = g_data_left_0 ? g_left_0 : _5454;
    assign _5456 = _1984 ? g_left_0 : _5455;
    assign _5457 = _2052 ? _5456 : g_left_0;
    assign _5458 = _2044 ? _5457 : g_left_0;
    assign _5464 = _1971 ? _5463 : _5458;
    assign _5466 = _5452 ? _5465 : _5464;
    assign _5468 = _3364 ? _2436 : _5466;
    assign _248 = _5468;
    always @(posedge _332) begin
        if (_330)
            g_left_0 <= _2436;
        else
            g_left_0 <= _248;
    end
    assign _2050 = g_left_0 == _2436;
    assign _2051 = ~ _2050;
    assign _3835 = ~ g_data_left_0;
    assign _3834 = _1971 & _1985;
    assign _3836 = _3834 & _3835;
    assign _3837 = _3836 & _2051;
    assign _5568 = _3837 ? _5567 : _5564;
    assign _1985 = ~ _1984;
    assign _5569 = _1985 ? _5568 : _5544;
    assign _5570 = _3394 ? _5544 : _5569;
    assign _5479 = _268[1:1];
    assign _5480 = ~ _5479;
    assign _5475 = _1386[4:0];
    assign _5477 = _5475 == _2564;
    assign _5472 = _1386[5:5];
    assign _5474 = _5472 == _3297;
    assign _5478 = _5474 & _5477;
    assign _5481 = _5478 & _5480;
    assign _5482 = _5481 ? _1316 : _5471;
    assign _5483 = _3571 ? _5482 : _5471;
    assign _249 = _5483;
    always @(posedge _332) begin
        if (_330)
            _5471 <= _1338;
        else
            _5471 <= _249;
    end
    assign _5494 = _268[1:1];
    assign _5495 = ~ _5494;
    assign _5490 = _1386[4:0];
    assign _5492 = _5490 == _2570;
    assign _5487 = _1386[5:5];
    assign _5489 = _5487 == _3297;
    assign _5493 = _5489 & _5492;
    assign _5496 = _5493 & _5495;
    assign _5497 = _5496 ? _1316 : _5486;
    assign _5498 = _3571 ? _5497 : _5486;
    assign _250 = _5498;
    always @(posedge _332) begin
        if (_330)
            _5486 <= _1338;
        else
            _5486 <= _250;
    end
    assign _5509 = _268[1:1];
    assign _5510 = ~ _5509;
    assign _5505 = _1386[4:0];
    assign _5507 = _5505 == _2576;
    assign _5502 = _1386[5:5];
    assign _5504 = _5502 == _3297;
    assign _5508 = _5504 & _5507;
    assign _5511 = _5508 & _5510;
    assign _5512 = _5511 ? _1316 : _5501;
    assign _5513 = _3571 ? _5512 : _5501;
    assign _251 = _5513;
    always @(posedge _332) begin
        if (_330)
            _5501 <= _1338;
        else
            _5501 <= _251;
    end
    assign _5524 = _268[1:1];
    assign _5525 = ~ _5524;
    assign _5520 = _1386[4:0];
    assign _5522 = _5520 == _2582;
    assign _5517 = _1386[5:5];
    assign _5519 = _5517 == _3297;
    assign _5523 = _5519 & _5522;
    assign _5526 = _5523 & _5525;
    assign _5527 = _5526 ? _1316 : _5516;
    assign _5528 = _3571 ? _5527 : _5516;
    assign _252 = _5528;
    always @(posedge _332) begin
        if (_330)
            _5516 <= _1338;
        else
            _5516 <= _252;
    end
    assign _5538 = { _5516,
                     _5501,
                     _5486,
                     _5471 };
    assign _5535 = g_crc_0[31:31];
    assign _5536 = _4355 ^ _5535;
    assign _5539 = _5536 ? _5538 : _1305;
    assign _5532 = g_crc_0[30:0];
    assign _5534 = { _5532,
                     _1122 };
    assign _5540 = _5534 ^ _5539;
    assign _5529 = g_crc_0[30:0];
    assign _5531 = { _5529,
                     _1122 };
    assign _5541 = g_data_left_0 ? _5540 : _5531;
    assign _5542 = _1984 ? g_crc_0 : _5541;
    assign _5543 = _2052 ? _5542 : g_crc_0;
    assign _5544 = _2044 ? _5543 : g_crc_0;
    assign _5571 = _1971 ? _5570 : _5544;
    assign _5573 = _3364 ? _5572 : _5571;
    assign _5575 = _3133 ? _1305 : _5573;
    assign _253 = _5575;
    always @(posedge _332) begin
        if (_330)
            g_crc_0 <= _1305;
        else
            g_crc_0 <= _253;
    end
    assign _3841 = g_crc_0[31:31];
    assign _3843 = _3841 ^ _3842;
    assign _4354 = g_data_left_0 ? _4353 : _3843;
    assign _4355 = _1984 ? _3391 : _4354;
    assign _5576 = _2052 ? _4355 : g_last_0;
    assign _5577 = _2044 ? _5576 : g_last_0;
    assign _5579 = _1971 ? _5578 : _5577;
    assign _5581 = _3364 ? _3297 : _5579;
    assign _254 = _5581;
    always @(posedge _332) begin
        if (_330)
            g_last_0 <= vdd;
        else
            g_last_0 <= _254;
    end
    assign _3390 = ~ g_last_0;
    assign _3387 = _1975 == _1329;
    assign _3391 = _3387 ? _3390 : gnd;
    assign _5583 = _1891 == _1329;
    assign _5584 = _5583 ? _1883 : g_prev_0;
    assign _5585 = _1971 ? _5584 : g_prev_0;
    assign _5587 = _3364 ? _3297 : _5585;
    assign _255 = _5587;
    always @(posedge _332) begin
        if (_330)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _255;
    end
    assign _2090 = _1883 == g_prev_0;
    assign _2087 = _1891 == _1329;
    assign _2091 = _2087 ? _2090 : _1883;
    assign _3392 = _2091 == _3391;
    assign _3393 = ~ _3392;
    assign _3394 = _1984 & _3393;
    assign _5598 = _3394 ? _5593 : _5597;
    assign _5589 = g_cnt_0 + _6187;
    assign _5590 = g_data_left_0 ? _5589 : g_cnt_0;
    assign _5591 = _1984 ? g_cnt_0 : _5590;
    assign _5592 = _2052 ? _5591 : g_cnt_0;
    assign _5593 = _2044 ? _5592 : g_cnt_0;
    assign _5599 = _1971 ? _5598 : _5593;
    assign _5601 = _3364 ? _1229 : _5599;
    assign _256 = _5601;
    always @(posedge _332) begin
        if (_330)
            g_cnt_0 <= _1229;
        else
            g_cnt_0 <= _256;
    end
    assign g_data_left_0 = g_cnt_0 < _2005;
    assign _2045 = _1984 | g_data_left_0;
    assign _2052 = _2045 | _2051;
    assign _5618 = _2052 ? _5617 : g_run_0;
    assign _5619 = _2044 ? _5618 : g_run_0;
    assign _5637 = _1971 ? _5636 : _5619;
    assign _5639 = _3364 ? _1130 : _5637;
    assign _257 = _5639;
    always @(posedge _332) begin
        if (_330)
            g_run_0 <= _1130;
        else
            g_run_0 <= _257;
    end
    assign _1983 = g_run_0 == _1982;
    assign _5647 = _268[1:1];
    assign _5648 = ~ _5647;
    assign _5643 = _1386[4:0];
    assign _5645 = _5643 == _2546;
    assign _5640 = _1386[5:5];
    assign _5642 = _5640 == _3297;
    assign _5646 = _5642 & _5645;
    assign _5649 = _5646 & _5648;
    assign _5650 = _5649 ? _1316 : _1974;
    assign _5651 = _3571 ? _5650 : _1974;
    assign _258 = _5651;
    always @(posedge _332) begin
        if (_330)
            _1974 <= _1338;
        else
            _1974 <= _258;
    end
    assign _1975 = _1974[1:0];
    assign _1977 = _1975 == _2192;
    assign _1978 = ~ _1977;
    assign _1984 = _1978 & _1983;
    assign _3276 = ~ _1984;
    assign _3277 = _3276 & g_data_left_0;
    assign _3280 = _3277 & _3279;
    assign _1967 = ~ _1961;
    assign _1968 = _1964 & _1967;
    always @(posedge _332) begin
        if (_330)
            _1964 <= _1122;
        else
            _1964 <= _1961;
    end
    assign _1965 = ~ _1964;
    assign _1957 = _359[7:7];
    assign _1956 = _359[6:6];
    assign _1955 = _359[5:5];
    assign _1954 = _359[4:4];
    assign _1953 = _359[3:3];
    assign _1952 = _359[2:2];
    assign _1951 = _359[1:1];
    assign _1950 = _359[0:0];
    assign _1949 = _1870[2:0];
    always @* begin
        case (_1949)
        0:
            _1958 <= _1950;
        1:
            _1958 <= _1951;
        2:
            _1958 <= _1952;
        3:
            _1958 <= _1953;
        4:
            _1958 <= _1954;
        5:
            _1958 <= _1955;
        6:
            _1958 <= _1956;
        default:
            _1958 <= _1957;
        endcase
    end
    always @(posedge _332) begin
        if (_330)
            _1961 <= _1122;
        else
            _1961 <= _1958;
    end
    assign _1966 = _1961 & _1965;
    assign _1948 = _1492[2:2];
    assign _1969 = _1948 ? _1968 : _1966;
    assign _5659 = _268[1:1];
    assign _5660 = ~ _5659;
    assign _5655 = _1386[4:0];
    assign _5657 = _5655 == _2516;
    assign _5652 = _1386[5:5];
    assign _5654 = _5652 == _3297;
    assign _5658 = _5654 & _5657;
    assign _5661 = _5658 & _5660;
    assign _5662 = _5661 ? _1316 : _1907;
    assign _5663 = _3571 ? _5662 : _1907;
    assign _259 = _5663;
    always @(posedge _332) begin
        if (_330)
            _1907 <= _1338;
        else
            _1907 <= _259;
    end
    assign _5671 = _268[1:1];
    assign _5672 = ~ _5671;
    assign _5667 = _1386[4:0];
    assign _5669 = _5667 == _2522;
    assign _5664 = _1386[5:5];
    assign _5666 = _5664 == _3297;
    assign _5670 = _5666 & _5669;
    assign _5673 = _5670 & _5672;
    assign _5674 = _5673 ? _1316 : _1904;
    assign _5675 = _3571 ? _5674 : _1904;
    assign _260 = _5675;
    always @(posedge _332) begin
        if (_330)
            _1904 <= _1338;
        else
            _1904 <= _260;
    end
    assign _1908 = { _1904,
                     _1907 };
    assign _1938 = _1908[15:1];
    assign _1939 = { _1122,
                     _1938 };
    always @(posedge _332) begin
        if (_330)
            _1942 <= _1229;
        else
            _1942 <= _1939;
    end
    assign _2040 = _1942 == _1229;
    assign _2038 = _1900 == _1229;
    assign _2041 = _1935 ? _2040 : _2038;
    assign _2042 = _1896 ? vdd : _2041;
    assign _2043 = _1867 ? _1969 : _2042;
    assign _2035 = ~ _1493;
    assign _2034 = _1503 | _2033;
    assign _2036 = _2034 & _2035;
    assign _2044 = _2036 & _2043;
    assign _3281 = _2044 & _3280;
    assign _3287 = _3281 & _3286;
    assign _5676 = ~ _1493;
    assign _5677 = _1489 & _5676;
    assign _5678 = _5677 & _3287;
    assign _5682 = _5678 ? _1122 : _5680;
    assign _4576 = _270 == _3056;
    assign _5684 = _4576 ? _1122 : _5682;
    assign _4589 = _270 == _3050;
    assign _4587 = _270 == _3062;
    assign _4590 = _4587 | _4589;
    assign _4591 = _4590 | _2187;
    assign _5686 = _4591 ? _1122 : _5684;
    assign _261 = _5686;
    always @(posedge _332) begin
        if (_330)
            _1508 <= _1122;
        else
            _1508 <= _261;
    end
    assign _5688 = _1508 | _5687;
    assign _262 = _5688;
    assign _2030 = ~ _1493;
    assign _5696 = _268[1:1];
    assign _5697 = ~ _5696;
    assign _5692 = _1386[4:0];
    assign _5694 = _5692 == _2678;
    assign _5689 = _1386[5:5];
    assign _5691 = _5689 == _3297;
    assign _5695 = _5691 & _5694;
    assign _5698 = _5695 & _5697;
    assign _5699 = _5698 ? _1316 : _1488;
    assign _5700 = _3571 ? _5699 : _1488;
    assign _263 = _5700;
    always @(posedge _332) begin
        if (_330)
            _1488 <= _1338;
        else
            _1488 <= _263;
    end
    assign _1489 = _1488[7:7];
    assign _2031 = _1489 & _2030;
    assign _2032 = _1501 & _2031;
    assign _2033 = _2032 & _262;
    assign _4398 = _1501 & _1890;
    assign _682 = g_mode == _1388;
    assign _4397 = _1503 | _682;
    assign _4399 = _4397 | _4398;
    assign _4400 = _4399 | _2033;
    assign _4402 = _4400 & _4401;
    assign _5710 = _4402 ? _5709 : _1900;
    assign _5712 = _3364 ? _1229 : _5710;
    assign _264 = _5712;
    always @(posedge _332) begin
        if (_330)
            _1900 <= _1229;
        else
            _1900 <= _264;
    end
    assign _1914 = _1900 < _1913;
    assign _1915 = ~ _1914;
    assign _1897 = _1890 & _1893;
    assign _1916 = _1897 & _1915;
    assign _1933 = _1916 & _1932;
    assign _1935 = _1933 & _1934;
    assign _1944 = _1935 ? _1943 : _1936;
    assign _1891 = _1492[4:3];
    assign _1893 = _1891 == _1330;
    assign _1894 = ~ _1893;
    assign _1895 = _1501 | _1894;
    assign _1889 = ~ _1867;
    always @(posedge _332) begin
        if (_330)
            _1886 <= _1122;
        else
            _1886 <= _1883;
    end
    assign _1879 = _359[7:7];
    assign _1878 = _359[6:6];
    assign _1877 = _359[5:5];
    assign _1876 = _359[4:4];
    assign _1875 = _359[3:3];
    assign _1874 = _359[2:2];
    assign _1873 = _359[1:1];
    assign _1872 = _359[0:0];
    assign _5720 = _268[1:1];
    assign _5721 = ~ _5720;
    assign _5716 = _1386[4:0];
    assign _5718 = _5716 == _2540;
    assign _5713 = _1386[5:5];
    assign _5715 = _5713 == _3297;
    assign _5719 = _5715 & _5718;
    assign _5722 = _5719 & _5721;
    assign _5723 = _5722 ? _1316 : _1870;
    assign _5724 = _3571 ? _5723 : _1870;
    assign _265 = _5724;
    always @(posedge _332) begin
        if (_330)
            _1870 <= _1338;
        else
            _1870 <= _265;
    end
    assign _1871 = _1870[5:3];
    always @* begin
        case (_1871)
        0:
            _1880 <= _1872;
        1:
            _1880 <= _1873;
        2:
            _1880 <= _1874;
        3:
            _1880 <= _1875;
        4:
            _1880 <= _1876;
        5:
            _1880 <= _1877;
        6:
            _1880 <= _1878;
        default:
            _1880 <= _1879;
        endcase
    end
    always @(posedge _332) begin
        if (_330)
            _1883 <= _1122;
        else
            _1883 <= _1880;
    end
    assign _1887 = _1883 ^ _1886;
    assign _1888 = _1493 & _1887;
    assign _1890 = _1888 & _1889;
    assign _1896 = _1890 & _1895;
    assign _1947 = _1896 ? _1946 : _1944;
    assign _1867 = _1492[1:1];
    assign _1970 = _1867 ? _1969 : _1947;
    assign _5732 = _268[1:1];
    assign _5733 = ~ _5732;
    assign _5728 = _1386[4:0];
    assign _5730 = _5728 == _2534;
    assign _5725 = _1386[5:5];
    assign _5727 = _5725 == _3297;
    assign _5731 = _5727 & _5730;
    assign _5734 = _5731 & _5733;
    assign _5735 = _5734 ? _1316 : _1492;
    assign _5736 = _3571 ? _5735 : _1492;
    assign _266 = _5736;
    always @(posedge _332) begin
        if (_330)
            _1492 <= _1338;
        else
            _1492 <= _266;
    end
    assign _1493 = _1492[0:0];
    assign _1503 = g_mode == _1330;
    assign _1866 = _1503 & _1493;
    assign _1971 = _1866 & _1970;
    assign _5798 = _1971 ? _5797 : _5746;
    assign _2028 = _270 == _3062;
    assign _5800 = _2028 ? _2192 : _5798;
    assign _5452 = _270 == _3068;
    assign _5807 = _5452 ? _5806 : _5800;
    assign _3364 = _270 == _3056;
    assign _5814 = _3364 ? _5813 : _5807;
    assign _3132 = _270 == _3050;
    assign _3133 = _3132 | _2187;
    assign _5816 = _3133 ? _2192 : _5814;
    assign _267 = _5816;
    always @(posedge _332) begin
        if (_330)
            g_mode <= _2192;
        else
            g_mode <= _267;
    end
    assign _1501 = g_mode == _1329;
    assign _1504 = _1501 | _1503;
    assign _5817 = { _1504,
                     _1430 };
    assign _268 = _5817;
    assign _5825 = _268[0:0];
    assign _5826 = ~ _5825;
    assign _5821 = _1386[4:0];
    assign _5823 = _5821 == _2534;
    assign _5818 = _1386[5:5];
    assign _5820 = _5818 == _1122;
    assign _5824 = _5820 & _5823;
    assign _5827 = _5824 & _5826;
    assign _5828 = _5827 ? _1316 : _1418;
    assign _3570 = _1300 == _3062;
    assign _3571 = _1299 & _3570;
    assign _5829 = _3571 ? _5828 : _1418;
    assign _269 = _5829;
    always @(posedge _332) begin
        if (_330)
            _1418 <= _1338;
        else
            _1418 <= _269;
    end
    assign _1419 = _1418[0:0];
    assign _3326 = ~ _1419;
    assign _3327 = _1429 & _3326;
    assign _3329 = _3327 & _3328;
    assign _3331 = _3329 & _3330;
    assign _3335 = _3331 & _3334;
    assign _3336 = _3335 & _1738;
    assign _3339 = _3336 & _3338;
    assign _5843 = _3339 ? _2192 : _5841;
    assign _5895 = _1739 ? _5894 : _5843;
    assign _1796 = _270 == _3038;
    assign _5897 = _1796 ? _2192 : _5895;
    assign _4921 = _270 == _3044;
    assign _5904 = _4921 ? _5903 : _5897;
    assign _3325 = _270 == _3032;
    assign _5911 = _3325 ? _5910 : _5904;
    assign _2228 = _767[90:88];
    assign _2227 = _761[90:88];
    assign _2226 = _755[90:88];
    assign _2225 = _355[90:88];
    always @* begin
        case (f_winner)
        0:
            _2229 <= _2225;
        1:
            _2229 <= _2226;
        2:
            _2229 <= _2227;
        default:
            _2229 <= _2228;
        endcase
    end
    assign _2221 = _767[87:87];
    assign _2220 = _761[87:87];
    assign _2219 = _755[87:87];
    assign _2218 = _355[87:87];
    always @* begin
        case (f_winner)
        0:
            _2222 <= _2218;
        1:
            _2222 <= _2219;
        2:
            _2222 <= _2220;
        default:
            _2222 <= _2221;
        endcase
    end
    assign _5830 = ~ _2222;
    assign _5831 = _1246 & _5830;
    assign _5833 = _5831 ? _2229 : _1130;
    assign _270 = _5833;
    assign _3090 = _270 == _3050;
    assign _3091 = _3090 | _2187;
    assign _5913 = _3091 ? _2192 : _5911;
    assign _271 = _5913;
    always @(posedge _332) begin
        if (_330)
            g_mode_0 <= _2192;
        else
            g_mode_0 <= _271;
    end
    assign _1429 = g_mode_0 == _1330;
    assign _1634 = _1429 & _1419;
    assign _1739 = _1634 & _1738;
    assign _1754 = _1739 & _1753;
    assign _1775 = _1754 & g_data_left;
    assign _1788 = _1775 & _1787;
    assign _1794 = _1788 & _1793;
    assign _1838 = _1794 | _1837;
    assign _3083 = _1838 & _3082;
    assign _4042 = _3083 | _3126;
    assign _5916 = _1316[5:0];
    assign _5915 = _3221 == _3315;
    assign _5917 = _5915 ? _5916 : _1249;
    assign _5918 = _3219 ? _5917 : _1249;
    assign _272 = _5918;
    always @(posedge _332) begin
        if (_330)
            _1249 <= _2436;
        else
            _1249 <= _272;
    end
    assign _3084 = _1249[3:3];
    assign _4043 = _3084 & _4042;
    assign _273 = _4043;
    assign _4078 = _273 | _4077;
    assign _4080 = _4078 & _4079;
    assign _5919 = _4080 ^ _5324;
    assign _5925 = _5919 ? _5924 : _274;
    always @(posedge _332) begin
        if (_330)
            _5928 <= _2436;
        else
            _5928 <= _5925;
    end
    assign _274 = _5928;
    assign _651 = _274 == _2436;
    assign _5930 = _651 ? _1336 : _4274;
    assign _3252 = _750[28:27];
    assign _3250 = _767[95:94];
    assign _3249 = _761[95:94];
    assign _3248 = _755[95:94];
    assign _3247 = _355[95:94];
    always @* begin
        case (f_winner)
        0:
            _3251 <= _3247;
        1:
            _3251 <= _3248;
        2:
            _3251 <= _3249;
        default:
            _3251 <= _3250;
        endcase
    end
    assign _3253 = _2190 ? _3252 : _3251;
    always @* begin
        case (_3253)
        0:
            _5942 <= _644;
        1:
            _5942 <= _5930;
        2:
            _5942 <= _5939;
        default:
            _5942 <= _5941;
        endcase
    end
    assign _5943 = _2191 ? _5942 : _644;
    assign _275 = _5943;
    always @(posedge _332) begin
        if (_330)
            _644 <= _1338;
        else
            _644 <= _275;
    end
    assign _645 = _644[0:0];
    assign _5954 = 8'b00001000;
    assign _5953 = 8'b00000111;
    assign _5952 = _639 - _3112;
    assign _5949 = _750[30:29];
    assign _767 = _354[511:400];
    assign _5947 = _767[99:98];
    assign _761 = _354[399:288];
    assign _5946 = _761[99:98];
    assign _5945 = _755[99:98];
    assign _5944 = _355[99:98];
    always @* begin
        case (f_winner)
        0:
            _5948 <= _5944;
        1:
            _5948 <= _5945;
        2:
            _5948 <= _5946;
        default:
            _5948 <= _5947;
        endcase
    end
    assign _5950 = _2190 ? _5949 : _5948;
    always @* begin
        case (_5950)
        0:
            _5955 <= _639;
        1:
            _5955 <= _5952;
        2:
            _5955 <= _5953;
        default:
            _5955 <= _5954;
        endcase
    end
    assign _5956 = _2191 ? _5955 : _639;
    assign _276 = _5956;
    always @(posedge _332) begin
        if (_330)
            _639 <= _1338;
        else
            _639 <= _276;
    end
    assign _641 = _639 == _1338;
    assign _872 = _755[61:58];
    always @* begin
        case (_872)
        0:
            _873 <= vdd;
        1:
            _873 <= _641;
        2:
            _873 <= _645;
        3:
            _873 <= _649;
        4:
            _873 <= _651;
        5:
            _873 <= _653;
        6:
            _873 <= _657;
        7:
            _873 <= _663;
        8:
            _873 <= _668;
        9:
            _873 <= _671;
        10:
            _873 <= _674;
        11:
            _873 <= _677;
        12:
            _873 <= _682;
        13:
            _873 <= _685;
        14:
            _873 <= _688;
        default:
            _873 <= _691;
        endcase
    end
    assign _875 = _873 ^ _874;
    assign _867 = _755[57:42];
    assign _869 = _867 == _1119;
    assign _858 = _804[57:42];
    assign _859 = { gnd,
                    _858 };
    assign _860 = _859 + _847;
    always @(posedge _332) begin
        if (_330)
            _863 <= _1189;
        else
            _863 <= _860;
    end
    assign _864 = _863 < _803;
    assign _865 = ~ _864;
    assign _854 = _755[41:26];
    assign _856 = _854 == _1229;
    assign _599 = _595 + _3032;
    assign _5971 = _595 + _3032;
    assign _5967 = _595 == _3068;
    assign _5968 = ~ _5967;
    assign _5965 = _375[0:0];
    assign _5969 = _5965 & _5968;
    assign _5972 = _5969 ? _5971 : _595;
    assign _5962 = _375[0:0];
    assign _5963 = ~ _5962;
    assign _5961 = f_chg_now[0:0];
    assign _5964 = _5961 & _5963;
    assign _5974 = _5964 ? _3032 : _5972;
    assign _5958 = _339 == _1330;
    assign _5960 = _5958 ? _1130 : _595;
    assign _5957 = _339 == _1329;
    assign _5975 = _5957 ? _5974 : _5960;
    assign _277 = _5975;
    always @(posedge _332) begin
        if (_330)
            _595 <= _1130;
        else
            _595 <= _277;
    end
    assign _597 = _595 == _3068;
    assign _600 = _597 ? _595 : _599;
    assign _590 = _375[0:0];
    assign _591 = ~ _590;
    assign _589 = f_chg_now[0:0];
    assign _592 = _589 & _591;
    assign _602 = _592 ? _3032 : _600;
    assign _586 = f_changed_all[0:0];
    assign _587 = f_in_fetch & _586;
    assign _603 = _587 ? _602 : _1130;
    assign _838 = _808[0:0];
    assign _840 = _838 ? _603 : _1130;
    assign _578 = _574 + _3032;
    assign _5990 = _574 + _3032;
    assign _5986 = _574 == _3068;
    assign _5987 = ~ _5986;
    assign _5984 = _375[1:1];
    assign _5988 = _5984 & _5987;
    assign _5991 = _5988 ? _5990 : _574;
    assign _5981 = _375[1:1];
    assign _5982 = ~ _5981;
    assign _5980 = f_chg_now[1:1];
    assign _5983 = _5980 & _5982;
    assign _5993 = _5983 ? _3032 : _5991;
    assign _5977 = _339 == _1330;
    assign _5979 = _5977 ? _1130 : _574;
    assign _5976 = _339 == _1329;
    assign _5994 = _5976 ? _5993 : _5979;
    assign _278 = _5994;
    always @(posedge _332) begin
        if (_330)
            _574 <= _1130;
        else
            _574 <= _278;
    end
    assign _576 = _574 == _3068;
    assign _579 = _576 ? _574 : _578;
    assign _569 = _375[1:1];
    assign _570 = ~ _569;
    assign _568 = f_chg_now[1:1];
    assign _571 = _568 & _570;
    assign _581 = _571 ? _3032 : _579;
    assign _565 = f_changed_all[1:1];
    assign _566 = f_in_fetch & _565;
    assign _582 = _566 ? _581 : _1130;
    assign _835 = _808[1:1];
    assign _837 = _835 ? _582 : _1130;
    assign _841 = _837 < _840;
    assign _842 = _841 ? _840 : _837;
    assign _555 = _551 + _3032;
    assign _6009 = _551 + _3032;
    assign _6005 = _551 == _3068;
    assign _6006 = ~ _6005;
    assign _6003 = _375[2:2];
    assign _6007 = _6003 & _6006;
    assign _6010 = _6007 ? _6009 : _551;
    assign _6000 = _375[2:2];
    assign _6001 = ~ _6000;
    assign _5999 = f_chg_now[2:2];
    assign _6002 = _5999 & _6001;
    assign _6012 = _6002 ? _3032 : _6010;
    assign _5996 = _339 == _1330;
    assign _5998 = _5996 ? _1130 : _551;
    assign _5995 = _339 == _1329;
    assign _6013 = _5995 ? _6012 : _5998;
    assign _279 = _6013;
    always @(posedge _332) begin
        if (_330)
            _551 <= _1130;
        else
            _551 <= _279;
    end
    assign _553 = _551 == _3068;
    assign _556 = _553 ? _551 : _555;
    assign _546 = _375[2:2];
    assign _547 = ~ _546;
    assign _545 = f_chg_now[2:2];
    assign _548 = _545 & _547;
    assign _558 = _548 ? _3032 : _556;
    assign _542 = f_changed_all[2:2];
    assign _543 = f_in_fetch & _542;
    assign _559 = _543 ? _558 : _1130;
    assign _830 = _808[2:2];
    assign _832 = _830 ? _559 : _1130;
    assign _534 = _530 + _3032;
    assign _6028 = _530 + _3032;
    assign _6024 = _530 == _3068;
    assign _6025 = ~ _6024;
    assign _6022 = _375[3:3];
    assign _6026 = _6022 & _6025;
    assign _6029 = _6026 ? _6028 : _530;
    assign _6019 = _375[3:3];
    assign _6020 = ~ _6019;
    assign _6018 = f_chg_now[3:3];
    assign _6021 = _6018 & _6020;
    assign _6031 = _6021 ? _3032 : _6029;
    assign _6015 = _339 == _1330;
    assign _6017 = _6015 ? _1130 : _530;
    assign _6014 = _339 == _1329;
    assign _6032 = _6014 ? _6031 : _6017;
    assign _280 = _6032;
    always @(posedge _332) begin
        if (_330)
            _530 <= _1130;
        else
            _530 <= _280;
    end
    assign _532 = _530 == _3068;
    assign _535 = _532 ? _530 : _534;
    assign _525 = _375[3:3];
    assign _526 = ~ _525;
    assign _524 = f_chg_now[3:3];
    assign _527 = _524 & _526;
    assign _537 = _527 ? _3032 : _535;
    assign _521 = f_changed_all[3:3];
    assign _522 = f_in_fetch & _521;
    assign _538 = _522 ? _537 : _1130;
    assign _827 = _808[3:3];
    assign _829 = _827 ? _538 : _1130;
    assign _833 = _829 < _832;
    assign _834 = _833 ? _832 : _829;
    assign _843 = _834 < _842;
    assign _844 = _843 ? _842 : _834;
    assign _509 = _505 + _3032;
    assign _6047 = _505 + _3032;
    assign _6043 = _505 == _3068;
    assign _6044 = ~ _6043;
    assign _6041 = _375[4:4];
    assign _6045 = _6041 & _6044;
    assign _6048 = _6045 ? _6047 : _505;
    assign _6038 = _375[4:4];
    assign _6039 = ~ _6038;
    assign _6037 = f_chg_now[4:4];
    assign _6040 = _6037 & _6039;
    assign _6050 = _6040 ? _3032 : _6048;
    assign _6034 = _339 == _1330;
    assign _6036 = _6034 ? _1130 : _505;
    assign _6033 = _339 == _1329;
    assign _6051 = _6033 ? _6050 : _6036;
    assign _281 = _6051;
    always @(posedge _332) begin
        if (_330)
            _505 <= _1130;
        else
            _505 <= _281;
    end
    assign _507 = _505 == _3068;
    assign _510 = _507 ? _505 : _509;
    assign _500 = _375[4:4];
    assign _501 = ~ _500;
    assign _499 = f_chg_now[4:4];
    assign _502 = _499 & _501;
    assign _512 = _502 ? _3032 : _510;
    assign _496 = f_changed_all[4:4];
    assign _497 = f_in_fetch & _496;
    assign _513 = _497 ? _512 : _1130;
    assign _820 = _808[4:4];
    assign _822 = _820 ? _513 : _1130;
    assign _488 = _484 + _3032;
    assign _6066 = _484 + _3032;
    assign _6062 = _484 == _3068;
    assign _6063 = ~ _6062;
    assign _6060 = _375[5:5];
    assign _6064 = _6060 & _6063;
    assign _6067 = _6064 ? _6066 : _484;
    assign _6057 = _375[5:5];
    assign _6058 = ~ _6057;
    assign _6056 = f_chg_now[5:5];
    assign _6059 = _6056 & _6058;
    assign _6069 = _6059 ? _3032 : _6067;
    assign _6053 = _339 == _1330;
    assign _6055 = _6053 ? _1130 : _484;
    assign _6052 = _339 == _1329;
    assign _6070 = _6052 ? _6069 : _6055;
    assign _282 = _6070;
    always @(posedge _332) begin
        if (_330)
            _484 <= _1130;
        else
            _484 <= _282;
    end
    assign _486 = _484 == _3068;
    assign _489 = _486 ? _484 : _488;
    assign _479 = _375[5:5];
    assign _480 = ~ _479;
    assign _478 = f_chg_now[5:5];
    assign _481 = _478 & _480;
    assign _491 = _481 ? _3032 : _489;
    assign _475 = f_changed_all[5:5];
    assign _476 = f_in_fetch & _475;
    assign _492 = _476 ? _491 : _1130;
    assign _817 = _808[5:5];
    assign _819 = _817 ? _492 : _1130;
    assign _823 = _819 < _822;
    assign _824 = _823 ? _822 : _819;
    assign _465 = _461 + _3032;
    assign _6085 = _461 + _3032;
    assign _6081 = _461 == _3068;
    assign _6082 = ~ _6081;
    assign _6079 = _375[6:6];
    assign _6083 = _6079 & _6082;
    assign _6086 = _6083 ? _6085 : _461;
    assign _6076 = _375[6:6];
    assign _6077 = ~ _6076;
    assign _6075 = f_chg_now[6:6];
    assign _6078 = _6075 & _6077;
    assign _6088 = _6078 ? _3032 : _6086;
    assign _6072 = _339 == _1330;
    assign _6074 = _6072 ? _1130 : _461;
    assign _6071 = _339 == _1329;
    assign _6089 = _6071 ? _6088 : _6074;
    assign _283 = _6089;
    always @(posedge _332) begin
        if (_330)
            _461 <= _1130;
        else
            _461 <= _283;
    end
    assign _463 = _461 == _3068;
    assign _466 = _463 ? _461 : _465;
    assign _456 = _375[6:6];
    assign _457 = ~ _456;
    assign _455 = f_chg_now[6:6];
    assign _458 = _455 & _457;
    assign _468 = _458 ? _3032 : _466;
    assign _452 = f_changed_all[6:6];
    assign _453 = f_in_fetch & _452;
    assign _469 = _453 ? _468 : _1130;
    assign _812 = _808[6:6];
    assign _814 = _812 ? _469 : _1130;
    assign _444 = _440 + _3032;
    assign _6104 = _440 + _3032;
    assign _6100 = _440 == _3068;
    assign _6101 = ~ _6100;
    assign _6098 = _375[7:7];
    assign _6102 = _6098 & _6101;
    assign _6105 = _6102 ? _6104 : _440;
    assign _6095 = _375[7:7];
    assign _6096 = ~ _6095;
    assign _6094 = f_chg_now[7:7];
    assign _6097 = _6094 & _6096;
    assign _6107 = _6097 ? _3032 : _6105;
    assign _6091 = _339 == _1330;
    assign _6093 = _6091 ? _1130 : _440;
    assign _6090 = _339 == _1329;
    assign _6108 = _6090 ? _6107 : _6093;
    assign _284 = _6108;
    always @(posedge _332) begin
        if (_330)
            _440 <= _1130;
        else
            _440 <= _284;
    end
    assign _442 = _440 == _3068;
    assign _445 = _442 ? _440 : _444;
    assign _435 = _375[7:7];
    assign _436 = ~ _435;
    assign _434 = f_chg_now[7:7];
    assign _437 = _434 & _436;
    assign _447 = _437 ? _3032 : _445;
    assign _431 = f_changed_all[7:7];
    assign _432 = f_in_fetch & _431;
    assign _448 = _432 ? _447 : _1130;
    assign _808 = _804[23:16];
    assign _809 = _808[7:7];
    assign _811 = _809 ? _448 : _1130;
    assign _815 = _811 < _814;
    assign _816 = _815 ? _814 : _811;
    assign _825 = _816 < _824;
    assign _826 = _825 ? _824 : _816;
    assign _845 = _826 < _844;
    assign _846 = _845 ? _844 : _826;
    assign _847 = { _1173,
                    _846 };
    assign _6111 = f_beat == _3032;
    assign _6112 = _6111 ? _305 : _353;
    assign _6109 = _339 == _1329;
    assign _6113 = _6109 ? _6112 : _353;
    assign _285 = _6113;
    always @(posedge _332) begin
        if (_330)
            _353 <= _1629;
        else
            _353 <= _285;
    end
    assign _420 = f_beat == _3032;
    assign _421 = f_in_fetch & _420;
    assign _422 = _421 ? _305 : _353;
    assign _6116 = f_beat == _3038;
    assign _6117 = _6116 ? _305 : _350;
    assign _6114 = _339 == _1329;
    assign _6118 = _6114 ? _6117 : _350;
    assign _286 = _6118;
    always @(posedge _332) begin
        if (_330)
            _350 <= _1629;
        else
            _350 <= _286;
    end
    assign _416 = f_beat == _3038;
    assign _417 = f_in_fetch & _416;
    assign _418 = _417 ? _305 : _350;
    assign _6121 = f_beat == _3044;
    assign _6122 = _6121 ? _305 : _347;
    assign _6119 = _339 == _1329;
    assign _6123 = _6119 ? _6122 : _347;
    assign _287 = _6123;
    always @(posedge _332) begin
        if (_330)
            _347 <= _1629;
        else
            _347 <= _287;
    end
    assign _412 = f_beat == _3044;
    assign _413 = f_in_fetch & _412;
    assign _414 = _413 ? _305 : _347;
    assign _408 = f_beat == _3050;
    assign _409 = f_in_fetch & _408;
    assign _410 = _409 ? _305 : _344;
    assign _423 = { _410,
                    _414,
                    _418,
                    _422 };
    assign _804 = _423[287:176];
    assign _805 = _804[41:26];
    assign _806 = { gnd,
                    _805 };
    assign _848 = _806 + _847;
    always @(posedge _332) begin
        if (_330)
            _851 <= _1189;
        else
            _851 <= _848;
    end
    assign _803 = { gnd,
                    _800 };
    assign _852 = _803 < _851;
    assign _853 = ~ _852;
    assign _857 = _853 | _856;
    assign _866 = _857 & _865;
    assign _6151 = _396 + _6187;
    assign _6147 = _396 == _1119;
    assign _6148 = ~ _6147;
    assign _6149 = _6145 & _6148;
    assign _6152 = _6149 ? _6151 : _396;
    assign _6131 = _6130[2:2];
    assign _6132 = _2191 & _6131;
    assign _6154 = _6132 ? _1229 : _6152;
    assign _6156 = _2184 ? _1229 : _6154;
    assign _288 = _6156;
    always @(posedge _332) begin
        if (_330)
            _396 <= _1229;
        else
            _396 <= _288;
    end
    assign _6168 = _393 + _6187;
    assign _6164 = _393 == _1119;
    assign _6165 = ~ _6164;
    assign _6143 = 9'b111111111;
    assign _6144 = _6136 == _6143;
    assign _6141 = 6'b111111;
    assign _6140 = _6136[5:0];
    assign _6142 = _6140 == _6141;
    assign _6135 = 9'b000000000;
    assign _6157 = 9'b000000001;
    assign _6158 = _6136 + _6157;
    assign _6160 = _2184 ? _6135 : _6158;
    assign _289 = _6160;
    always @(posedge _332) begin
        if (_330)
            _6136 <= _6135;
        else
            _6136 <= _289;
    end
    assign _6137 = _6136[2:0];
    assign _6139 = _6137 == _3068;
    assign _6133 = _750[63:62];
    always @* begin
        case (_6133)
        0:
            _6145 <= vdd;
        1:
            _6145 <= _6139;
        2:
            _6145 <= _6142;
        default:
            _6145 <= _6144;
        endcase
    end
    assign _6166 = _6145 & _6165;
    assign _6169 = _6166 ? _6168 : _393;
    assign _6161 = _6130[1:1];
    assign _6162 = _2191 & _6161;
    assign _6171 = _6162 ? _1229 : _6169;
    assign _6173 = _2184 ? _1229 : _6171;
    assign _290 = _6173;
    always @(posedge _332) begin
        if (_330)
            _393 <= _1229;
        else
            _393 <= _290;
    end
    assign _799 = _755[25:24];
    always @* begin
        case (_799)
        0:
            _800 <= _390;
        1:
            _800 <= _393;
        2:
            _800 <= _396;
        default:
            _800 <= _396;
        endcase
    end
    assign _802 = _800 == _1119;
    assign _870 = _802 ? _869 : _866;
    always @(posedge _332) begin
        if (_330)
            _378 <= _1338;
        else
            _378 <= _362;
    end
    assign f_chg_now = _362 ^ _378;
    assign _6175 = _339 == _1330;
    assign _6177 = _6175 ? _1338 : _375;
    assign _6174 = _339 == _1329;
    assign _6178 = _6174 ? f_changed_all : _6177;
    assign _6180 = _2184 ? _1338 : _6178;
    assign _291 = _6180;
    always @(posedge _332) begin
        if (_330)
            _375 <= _1338;
        else
            _375 <= _291;
    end
    assign f_changed_all = _375 | f_chg_now;
    assign _793 = f_changed_all & f_chgmask1;
    assign _795 = _793 == _1338;
    assign _796 = ~ _795;
    assign f_chgmask1 = _755[23:16];
    assign _792 = f_chgmask1 == _1338;
    assign _797 = _792 | _796;
    assign _786 = _755[7:0];
    assign _784 = _755[15:8];
    assign _293 = pins_in;
    always @(posedge _332) begin
        if (_330)
            _359 <= _1338;
        else
            _359 <= _293;
    end
    always @(posedge _332) begin
        if (_330)
            _362 <= _1338;
        else
            _362 <= _359;
    end
    assign _785 = _362 ^ _784;
    assign _787 = _785 & _786;
    assign _789 = _787 == _1338;
    assign _755 = _354[287:176];
    assign f_valid1 = _755[111:111];
    assign _790 = f_valid1 & _789;
    assign _798 = _790 & _797;
    assign _871 = _798 & _870;
    assign _876 = _871 & _875;
    assign _915 = _876 & _914;
    assign _916 = f_in_eval & _915;
    assign _920 = _916 & _919;
    assign f_fire1 = _920 & _782;
    assign _1064 = f_fire1 ? _1329 : _1062;
    assign f_winner = f_fire0 ? _2192 : _1064;
    always @* begin
        case (f_winner)
        0:
            _6128 <= _6124;
        1:
            _6128 <= _6125;
        2:
            _6128 <= _6126;
        default:
            _6128 <= _6127;
        endcase
    end
    assign _6130 = _2190 ? _6129 : _6128;
    assign _6181 = _6130[0:0];
    assign _2189 = f_beat == _3050;
    assign f_in_fetch = _339 == _1329;
    assign _2190 = f_in_fetch & _2189;
    assign _2191 = _2190 | _1246;
    assign _6182 = _2191 & _6181;
    assign _6191 = _6182 ? _1229 : _6189;
    assign _6193 = _2184 ? _1229 : _6191;
    assign _294 = _6193;
    always @(posedge _332) begin
        if (_330)
            _390 <= _1229;
        else
            _390 <= _294;
    end
    assign _2400 = _750[33:32];
    always @* begin
        case (_2400)
        0:
            _2401 <= _390;
        1:
            _2401 <= _393;
        2:
            _2401 <= _396;
        default:
            _2401 <= _396;
        endcase
    end
    assign _2399 = _750[49:34];
    assign _2402 = _2399 < _2401;
    assign _750 = _354[63:0];
    assign _2397 = _750[31:31];
    assign _2395 = ~ _1246;
    assign _2396 = f_in_eval & _2395;
    assign _2398 = _2396 & _2397;
    assign _2403 = _2398 & _2402;
    assign _2408 = _2403 & _2407;
    assign _2430 = _2408 | f_unexp_now;
    assign f_viol_now = _2430 | f_amb_now;
    assign _6199 = f_viol_now ? _6198 : f_beat;
    assign _6202 = _1246 ? _6201 : _6199;
    assign _6195 = _339 == _1330;
    assign _6203 = _6195 ? _6202 : f_beat;
    assign _6194 = _339 == _1329;
    assign _6206 = _6194 ? _6205 : _6203;
    assign _6208 = _2184 ? _1130 : _6206;
    assign _295 = _6208;
    always @(posedge _332) begin
        if (_330)
            f_beat <= _1130;
        else
            f_beat <= _295;
    end
    assign _6211 = f_beat == _3050;
    assign _6212 = _6211 ? _305 : _344;
    assign _6209 = _339 == _1329;
    assign _6213 = _6209 ? _6212 : _344;
    assign _296 = _6213;
    always @(posedge _332) begin
        if (_330)
            _344 <= _1629;
        else
            _344 <= _296;
    end
    assign _354 = { _344,
                    _347,
                    _350,
                    _353 };
    assign _355 = _354[175:64];
    assign f_valid0 = _355[111:111];
    assign _369 = f_valid0 & _368;
    assign _386 = _369 & _385;
    assign _635 = _386 & _634;
    assign _695 = _635 & _694;
    assign _739 = _695 & _738;
    assign f_in_eval = _339 == _1330;
    assign _740 = f_in_eval & _739;
    assign _749 = _740 & _748;
    assign f_fire0 = _749 & _782;
    assign _1150 = f_fire0 | f_fire1;
    assign _1151 = _1150 | f_fire2;
    assign _1246 = _1151 | f_fire3;
    assign _6478 = _1246 ? _6477 : _6475;
    assign _6463 = _339 == _1388;
    assign _6465 = _6463 ? _2192 : _339;
    assign _6461 = _339 == _1330;
    assign _6479 = _6461 ? _6478 : _6465;
    assign _6460 = _339 == _1329;
    assign _6482 = _6460 ? _6481 : _6479;
    assign _6216 = _1316[1:1];
    assign _6215 = _3221 == _2473;
    assign _6217 = _6215 ? _6216 : _1122;
    assign _6218 = _3219 ? _6217 : _1122;
    assign _297 = _6218;
    always @(posedge _332) begin
        if (_330)
            _2187 <= _1122;
        else
            _2187 <= _297;
    end
    assign _6484 = _2187 ? _2192 : _6482;
    assign _6221 = _1316[5:0];
    assign _6219 = 4'b0011;
    assign _6220 = _3221 == _6219;
    assign _6222 = _6220 ? _6221 : _2180;
    assign _6223 = _3219 ? _6222 : _2180;
    assign _298 = _6223;
    always @(posedge _332) begin
        if (_330)
            _2180 <= _2436;
        else
            _2180 <= _298;
    end
    assign _2181 = { gnd,
                     _2180 };
    assign _2182 = _2181 < _1467;
    assign _6226 = _1316[5:0];
    assign _6225 = _3221 == _3310;
    assign _6227 = _6225 ? _6226 : _2175;
    assign _6228 = _3219 ? _6227 : _2175;
    assign _299 = _6228;
    always @(posedge _332) begin
        if (_330)
            _2175 <= _2436;
        else
            _2175 <= _299;
    end
    assign gnd = 1'b0;
    assign _2176 = { gnd,
                     _2175 };
    assign _2177 = _2176 < _1467;
    assign _2183 = _2177 & _2182;
    assign _6235 = _6234 ? _1316 : _6231;
    assign _6236 = _3308 ? _6235 : _6231;
    assign _300 = _6236;
    always @(posedge _332) begin
        if (_330)
            _6231 <= _1338;
        else
            _6231 <= _300;
    end
    assign _6243 = _6242 ? _1316 : _6239;
    assign _6244 = _3308 ? _6243 : _6239;
    assign _301 = _6244;
    always @(posedge _332) begin
        if (_330)
            _6239 <= _1338;
        else
            _6239 <= _301;
    end
    assign _6251 = _6250 ? _1316 : _6247;
    assign _6252 = _3308 ? _6251 : _6247;
    assign _302 = _6252;
    always @(posedge _332) begin
        if (_330)
            _6247 <= _1338;
        else
            _6247 <= _302;
    end
    assign _6259 = _6258 ? _1316 : _6255;
    assign _6260 = _3308 ? _6259 : _6255;
    assign _303 = _6260;
    always @(posedge _332) begin
        if (_330)
            _6255 <= _1338;
        else
            _6255 <= _303;
    end
    assign _6449 = { _6255,
                     _6247,
                     _6239,
                     _6231 };
    assign _6447 = 32'b11111111111111111111111111111111;
    assign _6375 = 32'b11101101101110001000001100100000;
    assign _6373 = _6367[31:1];
    assign _6374 = { _1122,
                     _6373 };
    assign _6376 = _6374 ^ _6375;
    assign _6370 = _6367[31:1];
    assign _6371 = { _1122,
                     _6370 };
    assign _6363 = _6357[31:1];
    assign _6364 = { _1122,
                     _6363 };
    assign _6366 = _6364 ^ _6375;
    assign _6360 = _6357[31:1];
    assign _6361 = { _1122,
                     _6360 };
    assign _6353 = _6347[31:1];
    assign _6354 = { _1122,
                     _6353 };
    assign _6356 = _6354 ^ _6375;
    assign _6350 = _6347[31:1];
    assign _6351 = { _1122,
                     _6350 };
    assign _6343 = _6337[31:1];
    assign _6344 = { _1122,
                     _6343 };
    assign _6346 = _6344 ^ _6375;
    assign _6340 = _6337[31:1];
    assign _6341 = { _1122,
                     _6340 };
    assign _6333 = _6327[31:1];
    assign _6334 = { _1122,
                     _6333 };
    assign _6336 = _6334 ^ _6375;
    assign _6330 = _6327[31:1];
    assign _6331 = { _1122,
                     _6330 };
    assign _6323 = _6317[31:1];
    assign _6324 = { _1122,
                     _6323 };
    assign _6326 = _6324 ^ _6375;
    assign _6320 = _6317[31:1];
    assign _6321 = { _1122,
                     _6320 };
    assign _6313 = _6307[31:1];
    assign _6314 = { _1122,
                     _6313 };
    assign _6316 = _6314 ^ _6375;
    assign _6310 = _6307[31:1];
    assign _6311 = { _1122,
                     _6310 };
    assign _6303 = _6297[31:1];
    assign _6304 = { _1122,
                     _6303 };
    assign _6306 = _6304 ^ _6375;
    assign _6300 = _6297[31:1];
    assign _6301 = { _1122,
                     _6300 };
    assign _6294 = _305[127:120];
    assign _6293 = _305[119:112];
    assign _6292 = _305[111:104];
    assign _6291 = _305[103:96];
    assign _6290 = _305[95:88];
    assign _6289 = _305[87:80];
    assign _6288 = _305[79:72];
    assign _6287 = _305[71:64];
    assign _6286 = _305[63:56];
    assign _6285 = _305[55:48];
    assign _6284 = _305[47:40];
    assign _6283 = _305[39:32];
    assign _6282 = _305[31:24];
    assign _6281 = _305[23:16];
    assign _6280 = _305[15:8];
    assign _305 = ram_rec_rdata;
    assign _6279 = _305[7:0];
    assign _6276 = 13'b0000000000001;
    assign _6277 = f_sw_cnt - _6276;
    assign _6278 = _6277[3:0];
    always @* begin
        case (_6278)
        0:
            _6295 <= _6279;
        1:
            _6295 <= _6280;
        2:
            _6295 <= _6281;
        3:
            _6295 <= _6282;
        4:
            _6295 <= _6283;
        5:
            _6295 <= _6284;
        6:
            _6295 <= _6285;
        7:
            _6295 <= _6286;
        8:
            _6295 <= _6287;
        9:
            _6295 <= _6288;
        10:
            _6295 <= _6289;
        11:
            _6295 <= _6290;
        12:
            _6295 <= _6291;
        13:
            _6295 <= _6292;
        14:
            _6295 <= _6293;
        default:
            _6295 <= _6294;
        endcase
    end
    assign _6296 = { _3409,
                     _6295 };
    assign _6273 = f_sw_cnt == _1137;
    assign _6274 = ~ _6273;
    assign _6378 = _6274 ? _6377 : _6271;
    assign _6271 = _6266 ? _6447 : _6269;
    assign _6379 = f_sweeping ? _6378 : _6271;
    assign _306 = _6379;
    always @(posedge _332) begin
        if (_330)
            _6269 <= _6447;
        else
            _6269 <= _306;
    end
    assign _6297 = _6269 ^ _6296;
    assign _6298 = _6297[0:0];
    assign _6307 = _6298 ? _6306 : _6301;
    assign _6308 = _6307[0:0];
    assign _6317 = _6308 ? _6316 : _6311;
    assign _6318 = _6317[0:0];
    assign _6327 = _6318 ? _6326 : _6321;
    assign _6328 = _6327[0:0];
    assign _6337 = _6328 ? _6336 : _6331;
    assign _6338 = _6337[0:0];
    assign _6347 = _6338 ? _6346 : _6341;
    assign _6348 = _6347[0:0];
    assign _6357 = _6348 ? _6356 : _6351;
    assign _6358 = _6357[0:0];
    assign _6367 = _6358 ? _6366 : _6361;
    assign _6368 = _6367[0:0];
    assign _6377 = _6368 ? _6376 : _6371;
    assign _6448 = _6377 ^ _6447;
    assign f_sw_match = _6448 == _6449;
    assign _6451 = f_sw_last ? f_sw_match : _6446;
    assign _6453 = _6434 ? _1122 : _6451;
    assign _1404 = ~ f_sweeping;
    assign _1403 = _1402 & _1366;
    assign f_store_we = _1403 & _1404;
    assign _6441 = f_store_we | _6431;
    assign _6442 = _6441 | _6389;
    assign _6444 = _6442 ? _1122 : f_image_valid;
    assign _6446 = _6266 ? _1122 : _6444;
    assign _1466 = 7'b1000000;
    assign _6393 = _1466 < _6382;
    assign _6386 = _1316[6:0];
    assign _6387 = _6385 ? _6386 : _6382;
    assign _6388 = _3308 ? _6387 : _6382;
    assign _307 = _6388;
    always @(posedge _332) begin
        if (_330)
            _6382 <= _1325;
        else
            _6382 <= _307;
    end
    assign _6391 = _6382 == _1325;
    assign _6394 = _6391 | _6393;
    assign _6396 = _6394 ? _1466 : _6382;
    assign _6397 = _6389 ? _6396 : _1467;
    assign _308 = _6397;
    always @(posedge _332) begin
        if (_330)
            _1467 <= _1466;
        else
            _1467 <= _308;
    end
    assign _1469 = { _1467,
                     _2436 };
    assign _6401 = f_sw_cnt + _6276;
    assign _6399 = _6266 ? _1137 : f_sw_cnt;
    assign _6402 = f_sweeping ? _6401 : _6399;
    assign _309 = _6402;
    always @(posedge _332) begin
        if (_330)
            f_sw_cnt <= _1137;
        else
            f_sw_cnt <= _309;
    end
    assign f_sw_last = f_sw_cnt == _1469;
    assign _6437 = f_sw_last ? _1122 : _6427;
    assign _6384 = 4'b1110;
    assign _6383 = _1386[3:0];
    assign _6385 = _6383 == _6384;
    assign _6405 = _6385 ? _3297 : _1122;
    assign _6406 = _3308 ? _6405 : _1122;
    assign _310 = _6406;
    always @(posedge _332) begin
        if (_330)
            _3429 <= _1122;
        else
            _3429 <= _310;
    end
    assign _6389 = _3429 & _1366;
    assign _6232 = _1386[3:0];
    assign _6234 = _6232 == _3418;
    assign _6409 = _6234 ? _3297 : _1122;
    assign _6241 = 4'b1001;
    assign _6240 = _1386[3:0];
    assign _6242 = _6240 == _6241;
    assign _6411 = _6242 ? _3297 : _6409;
    assign _6249 = 4'b1010;
    assign _6248 = _1386[3:0];
    assign _6250 = _6248 == _6249;
    assign _6413 = _6250 ? _3297 : _6411;
    assign _6257 = 4'b1011;
    assign _6256 = _1386[3:0];
    assign _6258 = _6256 == _6257;
    assign _6415 = _6258 ? _3297 : _6413;
    assign _3307 = _1386[4:4];
    assign _3304 = _1386[5:5];
    assign _3305 = ~ _3304;
    assign _3302 = _1300 == _1130;
    assign _3303 = _1299 & _3302;
    assign _3306 = _3303 & _3305;
    assign _3308 = _3306 & _3307;
    assign _6416 = _3308 ? _6415 : _1122;
    assign _311 = _6416;
    always @(posedge _332) begin
        if (_330)
            _6431 <= _1122;
        else
            _6431 <= _311;
    end
    assign _2147 = 4'b1111;
    assign _2146 = _1386[3:0];
    assign _2148 = _2146 == _2147;
    assign _6419 = _2148 ? _3297 : _1122;
    assign _1626 = _1300 == _3032;
    assign _1627 = _1299 & _1626;
    assign _6420 = _1627 ? _6419 : _1122;
    assign _312 = _6420;
    always @(posedge _332) begin
        if (_330)
            _1402 <= _1122;
        else
            _1402 <= _312;
    end
    assign _6428 = _2168 | _1402;
    assign _6432 = _6428 | _6431;
    assign _6433 = _6432 | _6389;
    assign _6434 = f_sweeping & _6433;
    assign _6439 = _6434 ? _1122 : _6437;
    assign _6265 = ~ f_sweeping;
    assign _6423 = _1316[4:4];
    assign _6422 = _3221 == _2473;
    assign _6424 = _6422 ? _6423 : _1122;
    assign _6425 = _3219 ? _6424 : _1122;
    assign _313 = _6425;
    always @(posedge _332) begin
        if (_330)
            _6263 <= _1122;
        else
            _6263 <= _313;
    end
    assign _6264 = _6263 & _1366;
    assign _6266 = _6264 & _6265;
    assign _6427 = _6266 ? _3297 : f_sweeping;
    assign _6440 = f_sweeping ? _6439 : _6427;
    assign _314 = _6440;
    always @(posedge _332) begin
        if (_330)
            f_sweeping <= _1122;
        else
            f_sweeping <= _314;
    end
    assign _6454 = f_sweeping ? _6453 : _6446;
    assign _315 = _6454;
    always @(posedge _332) begin
        if (_330)
            f_image_valid <= _1122;
        else
            f_image_valid <= _315;
    end
    assign _6457 = _1316[0:0];
    assign _3221 = _1386[3:0];
    assign _6456 = _3221 == _2473;
    assign _6458 = _6456 ? _6457 : _1122;
    assign _3217 = _1386[4:4];
    assign _3218 = ~ _3217;
    assign _3214 = _1386[5:5];
    assign _3215 = ~ _3214;
    assign _3212 = _1300 == _1130;
    assign _1298 = ~ _1297;
    assign _1293 = _1287 & _1292;
    assign _1299 = _1293 & _1298;
    assign _3213 = _1299 & _3212;
    assign _3216 = _3213 & _3215;
    assign _3219 = _3216 & _3218;
    assign _6459 = _3219 ? _6458 : _1122;
    assign _316 = _6459;
    always @(posedge _332) begin
        if (_330)
            _2168 <= _1122;
        else
            _2168 <= _316;
    end
    assign _2172 = _2168 & f_image_valid;
    assign _2184 = _2172 & _2183;
    assign _6486 = _2184 ? _1329 : _6484;
    assign _317 = _6486;
    always @(posedge _332) begin
        if (_330)
            _339 <= _2192;
        else
            _339 <= _317;
    end
    assign _1366 = _339 == _2192;
    assign _2390 = ~ _1366;
    assign _318 = _2390;
    assign _6550 = { _318,
                     _125,
                     _123,
                     _115,
                     _6548,
                     _6549,
                     _112,
                     _111 };
    assign _6547 = _1386[3:0];
    always @* begin
        case (_6547)
        0:
            _6568 <= _6550;
        1:
            _6568 <= _6552;
        2:
            _6568 <= _6554;
        3:
            _6568 <= _6556;
        4:
            _6568 <= _2258;
        5:
            _6568 <= _661;
        6:
            _6568 <= _6557;
        7:
            _6568 <= _6559;
        8:
            _6568 <= _6560;
        9:
            _6568 <= _6561;
        10:
            _6568 <= _6562;
        11:
            _6568 <= _6563;
        12:
            _6568 <= _6564;
        13:
            _6568 <= _6565;
        14:
            _6568 <= _1338;
        default:
            _6568 <= _1338;
        endcase
    end
    assign _6546 = _1386[4:4];
    assign _6585 = _6546 ? _6584 : _6568;
    assign _6505 = _1386[15:3];
    assign _6507 = { _6505,
                     _1130 };
    assign _6504 = _1386 + _6187;
    assign _6499 = _1386[2:0];
    assign _6501 = _6499 == _3056;
    assign _6498 = _1300 == _3044;
    assign _6502 = _6498 & _6501;
    assign _6508 = _6502 ? _6507 : _6504;
    assign _6494 = _1386[15:8];
    assign _6495 = { _6494,
                     _1316 };
    assign _6491 = _1386[7:0];
    assign _6492 = { _1316,
                     _6491 };
    assign _6490 = _1290 == _1329;
    assign _6493 = _6490 ? _6492 : _1386;
    assign _6488 = _1290 == _1330;
    assign _6496 = _6488 ? _6495 : _6493;
    assign _6509 = _1292 ? _6508 : _6496;
    assign _6510 = _1287 ? _6509 : _1386;
    assign _319 = _6510;
    always @(posedge _332) begin
        if (_330)
            _1386 <= _1229;
        else
            _1386 <= _319;
    end
    assign _6545 = _1386[5:5];
    assign _6602 = _6545 ? _6601 : _6585;
    assign _1300 = _1296[2:0];
    always @* begin
        case (_1300)
        0:
            _6626 <= _6602;
        1:
            _6626 <= _1338;
        2:
            _6626 <= _6609;
        3:
            _6626 <= _6619;
        4:
            _6626 <= _1338;
        5:
            _6626 <= _6622;
        6:
            _6626 <= _1338;
        default:
            _6626 <= _6625;
        endcase
    end
    assign _321 = mosi;
    always @(posedge _332) begin
        if (_330)
            _1312 <= _1122;
        else
            _1312 <= _321;
    end
    always @(posedge _332) begin
        if (_330)
            _1315 <= _1122;
        else
            _1315 <= _1312;
    end
    assign _6511 = _1316[6:0];
    assign _6512 = _1281 ? _6511 : _1309;
    assign _322 = _6512;
    always @(posedge _332) begin
        if (_330)
            _1309 <= _1325;
        else
            _1309 <= _322;
    end
    assign _1316 = { _1309,
                     _1315 };
    assign _6518 = _1290 == _2192;
    assign _6519 = _6518 ? _1316 : _1296;
    assign _6520 = _1287 ? _6519 : _1296;
    assign _6522 = _6516 ? _1338 : _6520;
    assign _323 = _6522;
    always @(posedge _332) begin
        if (_330)
            _1296 <= _1338;
        else
            _1296 <= _323;
    end
    assign _1297 = _1296[7:7];
    assign _6527 = _1290 + _1329;
    assign _6524 = _1290 == _1388;
    assign _6525 = ~ _6524;
    assign _6528 = _6525 ? _6527 : _1290;
    assign _1286 = _1284 == _3068;
    assign _1287 = _1281 & _1286;
    assign _6529 = _1287 ? _6528 : _1290;
    assign _6531 = _6516 ? _2192 : _6529;
    assign _324 = _6531;
    always @(posedge _332) begin
        if (_330)
            _1290 <= _2192;
        else
            _1290 <= _324;
    end
    assign _1292 = _1290 == _1388;
    assign _6543 = _1292 & _1297;
    assign _6627 = _6543 ? _6626 : _1338;
    assign _6540 = _6539[6:0];
    assign _6542 = { _6540,
                     _1122 };
    assign _6533 = _1284 + _3032;
    assign _1280 = ~ _1279;
    assign _1276 = _1269 & _1275;
    assign _1281 = _1276 & _1280;
    assign _6534 = _1281 ? _6533 : _1284;
    assign _6536 = _6516 ? _1130 : _6534;
    assign _325 = _6536;
    always @(posedge _332) begin
        if (_330)
            _1284 <= _1130;
        else
            _1284 <= _325;
    end
    assign _3412 = _1284 == _1130;
    assign _6628 = _3412 ? _6627 : _6542;
    always @(posedge _332) begin
        if (_330)
            _1279 <= _1122;
        else
            _1279 <= _1275;
    end
    assign _327 = sck;
    always @(posedge _332) begin
        if (_330)
            _1272 <= _1122;
        else
            _1272 <= _327;
    end
    always @(posedge _332) begin
        if (_330)
            _1275 <= _1122;
        else
            _1275 <= _1272;
    end
    assign _3405 = ~ _1275;
    assign _3406 = _1269 & _3405;
    assign _3407 = _3406 & _1279;
    assign _6629 = _3407 ? _6628 : _6539;
    assign _6515 = ~ _1268;
    always @(posedge _332) begin
        if (_330)
            _6514 <= vdd;
        else
            _6514 <= _1268;
    end
    assign _6516 = _6514 & _6515;
    assign _6633 = _6516 ? _6632 : _6629;
    assign _328 = _6633;
    always @(posedge _332) begin
        if (_330)
            _6539 <= _1338;
        else
            _6539 <= _328;
    end
    assign _6634 = _6539[7:7];
    assign vdd = 1'b1;
    assign _330 = clear;
    assign _332 = clock;
    assign _334 = cs_n;
    always @(posedge _332) begin
        if (_330)
            _1266 <= vdd;
        else
            _1266 <= _334;
    end
    always @(posedge _332) begin
        if (_330)
            _1268 <= vdd;
        else
            _1268 <= _1266;
    end
    assign _1269 = ~ _1268;
    assign _6635 = _1269 & _6634;
    assign miso = _6635;
    assign irq = _2463;
    assign viol = _2434;
    assign entry = f_in_fetch;
    assign dbg = _2429;
    assign pins_out = _2377;
    assign pins_oe = _2351;
    assign ram_rec_addr = _2165;
    assign ram_rec_re = _2142;
    assign ram_rec_we = _2134;
    assign ram_rec_wdata = _2133;
    assign ram_rec_be = _1624;
    assign ram_cov_addr = _1399;
    assign ram_cov_re = _1380;
    assign ram_cov_we = _1377;
    assign ram_cov_wdata = _1361;

endmodule
