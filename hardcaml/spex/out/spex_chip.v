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

    wire [11:0] _1355;
    wire _1352;
    wire _1353;
    wire [11:0] _1354;
    wire _1356;
    wire [11:0] _1357;
    wire [11:0] _1358;
    wire [11:0] _1344;
    wire [11:0] _1142;
    wire [11:0] _1139;
    wire [12:0] _1136;
    wire [9:0] _1133;
    wire [12:0] _1134;
    wire [12:0] _1135;
    wire [2:0] _1129;
    reg [2:0] _1109;
    wire [2:0] _1;
    reg [2:0] _1130;
    wire [12:0] _1131;
    wire [12:0] _1116;
    wire [12:0] _1115;
    wire [15:0] _1110;
    wire _1114;
    wire [12:0] _1117;
    wire [12:0] _2;
    reg [12:0] _1126;
    wire _1132;
    wire [12:0] _1137;
    wire [12:0] _1123;
    wire _1138;
    wire [11:0] _1141;
    wire _1121;
    wire [15:0] _1118;
    wire _1119;
    wire _3;
    reg _1122;
    wire [11:0] _1143;
    wire [11:0] _4;
    reg [11:0] _1345;
    wire [11:0] _1146;
    reg [1:0] _1112;
    reg [15:0] _1113;
    wire [15:0] _1144;
    wire _1145;
    wire [11:0] _1148;
    wire [11:0] _5;
    reg [11:0] _1342;
    wire _1346;
    wire _1347;
    wire [11:0] _1348;
    wire [11:0] _1339;
    wire _1349;
    wire [11:0] _1350;
    wire [7:0] _1337;
    wire _1338;
    wire [11:0] _1351;
    wire [7:0] _1335;
    wire [7:0] _1334;
    wire [1:0] _1329;
    wire [1:0] _1328;
    wire _1262;
    wire _1254;
    wire _1263;
    wire _6;
    reg _1327;
    wire [1:0] _1330;
    wire [6:0] _1324;
    wire [8:0] _1331;
    wire [7:0] _1322;
    wire [8:0] _1323;
    wire [8:0] _1332;
    wire _1333;
    wire [7:0] _1336;
    wire [31:0] _1359;
    wire [31:0] _1304;
    wire [23:0] _1316;
    wire [31:0] _1317;
    wire [31:0] _1318;
    wire [31:0] _7;
    reg [31:0] _1305;
    wire [31:0] _1360;
    wire _1376;
    wire _1374;
    wire _1369;
    wire _1367;
    wire _1366;
    wire _1368;
    wire _1370;
    wire f_host_cov_we;
    wire _1378;
    wire _1377;
    wire _1379;
    wire [7:0] _11;
    reg [7:0] _1397;
    wire [7:0] _1389;
    wire [7:0] _1390;
    wire [7:0] _1391;
    wire [7:0] _12;
    reg [7:0] _1382;
    wire [7:0] _1392;
    wire [7:0] _1393;
    wire [7:0] _1394;
    wire [7:0] _1398;
    wire [127:0] _1403;
    wire [119:0] _1405;
    wire [127:0] _1406;
    wire [127:0] _1407;
    wire [127:0] _14;
    reg [127:0] _1404;
    wire [7:0] _2100;
    wire [3:0] _2098;
    wire [3:0] _2097;
    wire _2099;
    wire [7:0] _2101;
    wire [7:0] _2095;
    wire [3:0] _2093;
    wire [3:0] _2092;
    wire _2094;
    wire [7:0] _2096;
    wire [7:0] _2090;
    wire [3:0] _2088;
    wire [3:0] _2087;
    wire _2089;
    wire [7:0] _2091;
    wire [7:0] _2085;
    wire [3:0] _2083;
    wire [3:0] _2082;
    wire _2084;
    wire [7:0] _2086;
    wire [7:0] _2080;
    wire [3:0] _2078;
    wire [3:0] _2077;
    wire _2079;
    wire [7:0] _2081;
    wire [7:0] _2075;
    wire [3:0] _2073;
    wire [3:0] _2072;
    wire _2074;
    wire [7:0] _2076;
    wire [7:0] _2070;
    wire [3:0] _2068;
    wire [3:0] _2067;
    wire _2069;
    wire [7:0] _2071;
    wire [7:0] _2065;
    wire [3:0] _2063;
    wire [3:0] _2062;
    wire _2064;
    wire [7:0] _2066;
    wire [7:0] _2060;
    wire [3:0] _2058;
    wire [3:0] _2057;
    wire _2059;
    wire [7:0] _2061;
    wire [7:0] _2055;
    wire [3:0] _2053;
    wire [3:0] _2052;
    wire _2054;
    wire [7:0] _2056;
    wire [7:0] _2050;
    wire [3:0] _2048;
    wire [3:0] _2047;
    wire _2049;
    wire [7:0] _2051;
    wire [7:0] _2045;
    wire [3:0] _2043;
    wire [3:0] _2042;
    wire _2044;
    wire [7:0] _2046;
    wire [7:0] _2040;
    wire [3:0] _2038;
    wire [3:0] _2037;
    wire _2039;
    wire [7:0] _2041;
    wire [7:0] _2035;
    wire [3:0] _2033;
    wire [3:0] _2032;
    wire _2034;
    wire [7:0] _2036;
    wire [7:0] _2030;
    wire [3:0] _2028;
    wire [3:0] _2027;
    wire _2029;
    wire [7:0] _2031;
    wire [7:0] _1414;
    wire [7:0] _15;
    reg [7:0] _1413;
    wire [7:0] _1441;
    wire [7:0] _16;
    reg [7:0] _1440;
    wire [7:0] _1735;
    wire [7:0] _17;
    reg [7:0] f_pkt_wd1;
    wire [7:0] _2010;
    wire [7:0] _18;
    reg [7:0] f_pkt_wd0;
    reg [7:0] _2025;
    wire [7:0] _2024;
    wire [3:0] _2022;
    wire [3:0] _2021;
    wire _2023;
    wire [7:0] _2026;
    wire [127:0] _2102;
    wire [127:0] _2103;
    wire _2104;
    wire _2158;
    wire _2169;
    wire _2105;
    wire _2170;
    wire [1:0] _2194;
    wire [7:0] _2195;
    wire [7:0] _2192;
    wire [7:0] _2177;
    wire [7:0] _2178;
    wire [7:0] _2179;
    wire [7:0] _22;
    reg [7:0] _2173;
    wire [7:0] _2187;
    wire [7:0] _2188;
    wire [7:0] _2193;
    wire [7:0] _2196;
    wire [7:0] _2380;
    wire [7:0] _2381;
    wire [7:0] _2244;
    wire [7:0] _2242;
    wire [7:0] _2241;
    wire [7:0] _2240;
    wire [7:0] _2239;
    reg [7:0] _2243;
    wire [7:0] _2245;
    wire [7:0] _2246;
    wire [7:0] _2237;
    wire [7:0] _2238;
    wire [7:0] _2247;
    wire [7:0] _2281;
    wire [7:0] _2282;
    wire [7:0] _2284;
    wire [7:0] _2286;
    wire [7:0] _24;
    reg [7:0] f_poe;
    wire [7:0] _2382;
    wire [7:0] _2407;
    wire _2377;
    wire _2376;
    wire _2374;
    wire _2375;
    wire _2373;
    wire _2372;
    wire _2371;
    wire [2:0] _2370;
    reg _2378;
    wire _2368;
    wire _2367;
    wire _2365;
    wire _2366;
    wire _2364;
    wire _2363;
    wire _2362;
    wire [2:0] _2361;
    reg _2369;
    wire _2359;
    wire _2358;
    wire _2356;
    wire _2357;
    wire _2355;
    wire _2354;
    wire _2353;
    wire [2:0] _2352;
    reg _2360;
    wire _2350;
    wire _2349;
    wire _2347;
    wire _2348;
    wire _2346;
    wire _2345;
    wire _2344;
    wire [2:0] _2343;
    reg _2351;
    wire _2341;
    wire _2340;
    wire _2338;
    wire _2339;
    wire _2337;
    wire _2336;
    wire _2335;
    wire [2:0] _2334;
    reg _2342;
    wire _2332;
    wire _2331;
    wire _2329;
    wire _2330;
    wire _2328;
    wire _2327;
    wire _2326;
    wire [2:0] _2325;
    reg _2333;
    wire _2323;
    wire _2322;
    wire _2320;
    wire _2321;
    wire _2319;
    wire _2318;
    wire _2317;
    wire [2:0] _2316;
    reg _2324;
    wire _2314;
    wire _2313;
    wire _2309;
    wire _2310;
    wire _2308;
    wire _2307;
    wire [2:0] _2399;
    wire _2396;
    wire [1:0] _2397;
    wire [3:0] _2398;
    wire [6:0] _2400;
    wire [7:0] _2401;
    wire [7:0] _2402;
    wire _2278;
    wire _2277;
    wire _2276;
    wire _2274;
    wire _2275;
    wire _2272;
    wire _2273;
    wire _2269;
    wire _2270;
    wire _2271;
    wire _2266;
    wire _2267;
    wire _2268;
    wire _2263;
    wire _2262;
    wire _2264;
    wire _2261;
    wire _2265;
    wire [7:0] _2279;
    wire _2248;
    wire _2254;
    wire [7:0] _2280;
    wire [7:0] _2394;
    wire [7:0] _2390;
    wire [7:0] _2388;
    wire [7:0] _2387;
    wire [7:0] _2386;
    wire [7:0] _2385;
    reg [7:0] _2389;
    wire [7:0] _2391;
    wire [7:0] _2392;
    wire [7:0] _2235;
    wire [7:0] _2233;
    wire [7:0] _2232;
    wire [7:0] _2231;
    wire [7:0] _2230;
    reg [7:0] _2234;
    wire [7:0] _2236;
    wire [7:0] _2383;
    wire [7:0] _2384;
    wire [7:0] _2393;
    wire [7:0] _2395;
    wire [7:0] _2403;
    wire [1:0] _2223;
    wire _2224;
    wire _2225;
    wire _2226;
    wire [7:0] _2404;
    wire [7:0] _2406;
    wire [7:0] _26;
    reg [7:0] f_pout;
    wire _2304;
    wire [23:0] _2299;
    wire [2:0] _2300;
    reg _2315;
    wire [7:0] _2379;
    wire [7:0] _2408;
    reg [1:0] _2452;
    wire [3:0] _2459;
    reg _2418;
    wire [3:0] _2425;
    reg [1:0] _2414;
    wire [1:0] _2411;
    wire [3:0] _2415;
    wire [3:0] _2410;
    wire [1:0] _2409;
    reg [3:0] _2460;
    reg _2465;
    wire _6651;
    wire _6650;
    wire [7:0] _6652;
    wire [7:0] _2521;
    wire [7:0] _32;
    reg [7:0] _2500;
    wire [7:0] _33;
    wire [7:0] _6645;
    wire [4:0] _2731;
    wire _2732;
    wire _2733;
    reg [7:0] _2734;
    wire [4:0] _2725;
    wire _2726;
    wire _2727;
    reg [7:0] _2728;
    wire [4:0] _2719;
    wire _2720;
    wire _2721;
    reg [7:0] _2722;
    wire [4:0] _2713;
    wire _2714;
    wire _2715;
    reg [7:0] _2716;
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
    wire [4:0] _2528;
    wire [4:0] _2529;
    wire [4:0] _34;
    reg [4:0] _2526;
    wire _2546;
    wire _2547;
    reg [7:0] _2548;
    wire [4:0] _2541;
    wire [4:0] _2542;
    wire [4:0] _35;
    reg [4:0] _2539;
    reg [7:0] _2735;
    wire [7:0] _36;
    wire [7:0] _6642;
    wire [7:0] _6636;
    wire [7:0] _6635;
    wire [7:0] _6634;
    wire [7:0] _6633;
    wire [7:0] _6632;
    wire [2:0] _3097;
    wire _3098;
    wire _3099;
    wire [47:0] _3096;
    reg [47:0] _3100;
    wire [2:0] _3091;
    wire _3092;
    wire _3093;
    reg [47:0] _3094;
    wire [2:0] _3085;
    wire _3086;
    wire _3087;
    reg [47:0] _3088;
    wire [2:0] _3079;
    wire _3080;
    wire _3081;
    reg [47:0] _3082;
    wire [2:0] _3073;
    wire _3074;
    wire _3075;
    reg [47:0] _3076;
    wire [2:0] _3067;
    wire _3068;
    wire _3069;
    reg [47:0] _3070;
    wire [2:0] _3061;
    wire _3062;
    wire _3063;
    reg [47:0] _3064;
    wire [2:0] _2744;
    wire [2:0] _2745;
    wire [2:0] _37;
    reg [2:0] _2742;
    wire _3056;
    wire _3057;
    wire [1:0] _2447;
    wire [1:0] _2449;
    wire [2:0] _3036;
    wire [28:0] _2753;
    wire [28:0] _2752;
    wire [28:0] _2755;
    wire [28:0] _2756;
    wire [2:0] _2749;
    wire _2751;
    wire [28:0] _2757;
    wire [28:0] _38;
    reg [28:0] ts_hi_m1;
    wire [28:0] _3034;
    wire [2:0] _2775;
    wire _2771;
    wire _2772;
    wire _2769;
    wire _2773;
    wire [2:0] _2776;
    wire _2766;
    wire _2767;
    wire _2764;
    wire _2763;
    wire _2765;
    wire _2768;
    wire [2:0] _2778;
    wire _2759;
    wire [2:0] _2779;
    wire [2:0] _39;
    reg [2:0] _2762;
    wire _3025;
    wire [2:0] _3027;
    wire [2:0] _2796;
    wire _2792;
    wire _2793;
    wire _2790;
    wire _2794;
    wire [2:0] _2797;
    wire _2787;
    wire _2788;
    wire _2785;
    wire _2784;
    wire _2786;
    wire _2789;
    wire [2:0] _2799;
    wire _2780;
    wire [2:0] _2800;
    wire [2:0] _40;
    reg [2:0] _2783;
    wire _3022;
    wire [2:0] _3024;
    wire [2:0] _3028;
    wire [2:0] _2817;
    wire _2813;
    wire _2814;
    wire _2811;
    wire _2815;
    wire [2:0] _2818;
    wire _2808;
    wire _2809;
    wire _2806;
    wire _2805;
    wire _2807;
    wire _2810;
    wire [2:0] _2820;
    wire _2801;
    wire [2:0] _2821;
    wire [2:0] _41;
    reg [2:0] _2804;
    wire _3018;
    wire [2:0] _3020;
    wire [2:0] _2838;
    wire _2834;
    wire _2835;
    wire _2832;
    wire _2836;
    wire [2:0] _2839;
    wire _2829;
    wire _2830;
    wire _2827;
    wire _2826;
    wire _2828;
    wire _2831;
    wire [2:0] _2841;
    wire _2822;
    wire [2:0] _2842;
    wire [2:0] _42;
    reg [2:0] _2825;
    wire _3015;
    wire [2:0] _3017;
    wire [2:0] _3021;
    wire [2:0] _3029;
    wire [2:0] _2859;
    wire _2855;
    wire _2856;
    wire _2853;
    wire _2857;
    wire [2:0] _2860;
    wire _2850;
    wire _2851;
    wire _2848;
    wire _2847;
    wire _2849;
    wire _2852;
    wire [2:0] _2862;
    wire _2843;
    wire [2:0] _2863;
    wire [2:0] _43;
    reg [2:0] _2846;
    wire _3010;
    wire [2:0] _3012;
    wire [2:0] _2880;
    wire _2876;
    wire _2877;
    wire _2874;
    wire _2878;
    wire [2:0] _2881;
    wire _2871;
    wire _2872;
    wire _2869;
    wire _2868;
    wire _2870;
    wire _2873;
    wire [2:0] _2883;
    wire _2864;
    wire [2:0] _2884;
    wire [2:0] _44;
    reg [2:0] _2867;
    wire _3007;
    wire [2:0] _3009;
    wire [2:0] _3013;
    wire [2:0] _2901;
    wire _2897;
    wire _2898;
    wire _2895;
    wire _2899;
    wire [2:0] _2902;
    wire _2892;
    wire _2893;
    wire _2890;
    wire _2889;
    wire _2891;
    wire _2894;
    wire [2:0] _2904;
    wire _2885;
    wire [2:0] _2905;
    wire [2:0] _45;
    reg [2:0] _2888;
    wire _3003;
    wire [2:0] _3005;
    wire [2:0] _2922;
    wire _2918;
    wire _2919;
    wire _2916;
    wire _2920;
    wire [2:0] _2923;
    wire _2913;
    wire _2914;
    wire _2911;
    wire _2910;
    wire _2912;
    wire _2915;
    wire [2:0] _2925;
    wire _2906;
    wire [2:0] _2926;
    wire [2:0] _46;
    reg [2:0] _2909;
    wire _3000;
    wire [2:0] _3002;
    wire [2:0] _3006;
    wire [2:0] _3014;
    wire [2:0] _3030;
    wire _2995;
    wire _2994;
    wire _2996;
    wire _2992;
    wire _2991;
    wire _2993;
    wire _2997;
    wire _2988;
    wire _2987;
    wire _2989;
    wire _2985;
    wire _2984;
    wire _2986;
    wire _2990;
    wire _2998;
    wire [2:0] _3031;
    wire _2973;
    wire _2972;
    wire _2974;
    wire [2:0] _2976;
    wire _2968;
    wire _2967;
    wire _2969;
    wire [2:0] _2971;
    wire _2977;
    wire [2:0] _2978;
    wire _2961;
    wire _2960;
    wire _2962;
    wire [2:0] _2964;
    wire _2956;
    wire _2955;
    wire _2957;
    wire [2:0] _2959;
    wire _2965;
    wire [2:0] _2966;
    wire _2979;
    wire [2:0] _2980;
    wire _2947;
    wire _2946;
    wire _2948;
    wire [2:0] _2950;
    wire _2942;
    wire _2941;
    wire _2943;
    wire [2:0] _2945;
    wire _2951;
    wire [2:0] _2952;
    wire _2935;
    wire _2934;
    wire _2936;
    wire [2:0] _2938;
    wire _2930;
    wire _2929;
    wire _2931;
    wire [2:0] _2933;
    wire _2939;
    wire [2:0] _2940;
    wire _2953;
    wire [2:0] _2954;
    wire _2981;
    wire [2:0] _2982;
    wire [2:0] _2983;
    wire [2:0] _3032;
    wire [2:0] _2927;
    wire _3033;
    wire [28:0] _3035;
    wire [31:0] _3037;
    wire [47:0] _3038;
    reg [47:0] _3041;
    wire [47:0] _47;
    reg [47:0] _3058;
    wire [2:0] _3051;
    wire [2:0] _3052;
    wire [2:0] _48;
    reg [2:0] _3049;
    reg [47:0] _3101;
    wire [47:0] _49;
    wire [7:0] _6631;
    wire [2:0] _6630;
    reg [7:0] _6637;
    wire [7:0] _6639;
    wire [7:0] _6628;
    wire [7:0] _6627;
    wire [7:0] _6626;
    wire [31:0] _51;
    wire _3102;
    wire _3103;
    wire [31:0] _3105;
    wire [31:0] _52;
    wire [7:0] _6625;
    wire [1:0] _6624;
    reg [7:0] _6629;
    wire [3:0] _6618;
    wire [7:0] _6619;
    wire [7:0] _6616;
    wire [3:0] _6614;
    wire [7:0] _6615;
    wire [23:0] _3106;
    wire [23:0] _53;
    wire [7:0] _6612;
    wire [7:0] _6611;
    wire [7:0] _6610;
    wire [7:0] _6609;
    wire [7:0] _6608;
    wire [7:0] _3141;
    wire [7:0] _3142;
    wire _3138;
    wire _3139;
    wire _3130;
    wire _3127;
    wire _3128;
    wire _3124;
    wire _3121;
    wire _3122;
    wire _3123;
    wire _3125;
    wire _3129;
    wire _3131;
    wire _3117;
    wire _3132;
    wire _3133;
    wire _3140;
    wire [7:0] _3143;
    wire [7:0] _3145;
    wire [7:0] _54;
    reg [7:0] _3136;
    wire [7:0] _3184;
    wire _3180;
    wire _3181;
    wire _3172;
    wire _3169;
    wire _3170;
    wire _3166;
    wire _3163;
    wire _3164;
    wire _3165;
    wire _3167;
    wire _3171;
    wire _3173;
    wire _3116;
    wire _3158;
    wire _3159;
    wire _3174;
    wire _3175;
    wire _3182;
    wire [7:0] _3185;
    wire [7:0] _3187;
    wire [7:0] _55;
    reg [7:0] _3178;
    wire [7:0] _3223;
    wire _3219;
    wire _3220;
    wire _3213;
    wire _3214;
    wire _3221;
    wire [7:0] _3224;
    wire [7:0] _3226;
    wire [7:0] _56;
    reg [7:0] _3217;
    wire [7:0] _3236;
    wire _3232;
    wire _3233;
    wire _3234;
    wire [7:0] _3237;
    wire [7:0] _3239;
    wire [7:0] _57;
    reg [7:0] _3230;
    wire [7:0] _3268;
    wire _3264;
    wire _3265;
    wire _3266;
    wire [7:0] _3269;
    wire _3253;
    wire _3252;
    wire _3254;
    wire _3255;
    wire _58;
    reg _3109;
    wire [7:0] _3271;
    wire [7:0] _59;
    reg [7:0] _3262;
    wire [39:0] _3272;
    wire [39:0] _60;
    wire [7:0] _6607;
    wire [3:0] _6606;
    reg [7:0] _6621;
    wire [6:0] _61;
    wire [7:0] _6602;
    wire [7:0] _6601;
    wire [4:0] _6598;
    wire _6596;
    wire [7:0] _6599;
    wire [7:0] _6595;
    wire [7:0] _6594;
    wire [7:0] _6593;
    wire [7:0] _6592;
    wire _3326;
    wire _3288;
    wire _3322;
    wire _3327;
    wire _3329;
    wire _62;
    reg _3325;
    wire _63;
    wire _64;
    wire _65;
    wire [7:0] _6591;
    wire [3:0] _3338;
    wire _3340;
    wire [7:0] _3341;
    wire [7:0] _3342;
    wire [7:0] _66;
    reg [7:0] _2292;
    wire [3:0] _3343;
    wire _3345;
    wire [7:0] _3346;
    wire [7:0] _3347;
    wire [7:0] _67;
    reg [7:0] _2295;
    wire [3:0] _3348;
    wire _3350;
    wire [7:0] _3351;
    wire [7:0] _3352;
    wire [7:0] _68;
    reg [7:0] _2298;
    wire [3:0] _6589;
    reg [7:0] _6604;
    wire [7:0] _6585;
    wire [2:0] _3386;
    wire [2:0] _3374;
    wire [2:0] _3375;
    wire [2:0] _3387;
    wire [2:0] _3389;
    wire [2:0] _3391;
    wire [2:0] _69;
    reg [2:0] _3371;
    wire [7:0] _3432;
    wire [2:0] _3425;
    wire [2:0] _3413;
    wire [2:0] _3414;
    wire [2:0] _3426;
    wire [2:0] _3428;
    wire [2:0] _3430;
    wire [2:0] _70;
    reg [2:0] _3410;
    wire [7:0] _3431;
    wire [15:0] _3433;
    wire [15:0] _71;
    wire [7:0] _6584;
    wire [7:0] _6583;
    wire [7:0] _6582;
    wire [23:0] _3438;
    wire [23:0] _3450;
    wire [3:0] _3446;
    wire _3448;
    wire _3444;
    wire _3442;
    wire _3445;
    wire _3449;
    wire [23:0] _3451;
    wire [23:0] _3452;
    wire [23:0] _3453;
    wire [23:0] _72;
    reg [23:0] _3439;
    wire [7:0] _6581;
    wire [31:0] _3454;
    wire [31:0] _3455;
    wire [31:0] _73;
    reg [31:0] ts_reg;
    wire [31:0] _74;
    wire [7:0] _6580;
    wire [5:0] _75;
    wire [7:0] _6579;
    wire [2:0] _3528;
    wire [2:0] _3530;
    wire [2:0] _76;
    reg [2:0] _3527;
    wire [2:0] _77;
    wire _3523;
    wire [2:0] _3513;
    wire [2:0] _3510;
    wire [2:0] _3514;
    wire [2:0] _3506;
    wire [2:0] _3507;
    wire [2:0] _3515;
    wire _3498;
    wire _3491;
    wire _3492;
    wire _3493;
    wire _3494;
    wire _3499;
    wire _3500;
    wire _3486;
    wire _3487;
    wire _3488;
    wire _3483;
    wire _3484;
    wire _3538;
    wire _3540;
    wire [1:0] _3542;
    wire _3535;
    wire _3537;
    wire [1:0] _3544;
    wire [1:0] _3545;
    wire [1:0] _78;
    reg [1:0] _3480;
    wire _3481;
    wire _3482;
    wire _3485;
    wire _3489;
    wire _79;
    reg _1321;
    wire _3474;
    wire _3473;
    wire _3475;
    wire _3471;
    wire _3468;
    wire _3463;
    wire _3464;
    wire _3465;
    wire _3466;
    wire _3469;
    wire [1:0] _1387;
    wire [1:0] _1386;
    wire _1388;
    wire _3548;
    wire _1301;
    wire _1302;
    wire _3549;
    wire _80;
    reg _1363;
    wire _3470;
    wire _3472;
    wire _3476;
    wire _3460;
    wire _3459;
    wire _3461;
    wire _3477;
    wire _3490;
    wire _3501;
    wire [2:0] _3516;
    wire _3518;
    wire _3519;
    wire _3524;
    wire _3556;
    wire _3552;
    wire _3551;
    wire _3553;
    wire _3554;
    wire _81;
    reg _3275;
    wire _3558;
    wire _82;
    reg _3522;
    wire _83;
    wire _84;
    wire [7:0] _85;
    reg [7:0] _1261;
    wire [7:0] _1258;
    wire _3257;
    wire _3258;
    wire _3559;
    wire _3560;
    wire _86;
    reg _1253;
    wire _1249;
    wire _1250;
    wire _3256;
    wire _3259;
    wire _3562;
    wire _3564;
    wire _87;
    reg _2458;
    wire _88;
    wire _3227;
    wire _3569;
    wire _3571;
    wire _89;
    reg _3567;
    wire _90;
    wire _3572;
    wire f_pkt_drop1;
    wire _91;
    wire _3574;
    wire f_pkt_drop0;
    wire _92;
    wire _3581;
    wire _3579;
    wire _3211;
    wire _3204;
    wire _3212;
    wire _3156;
    wire _3152;
    wire _3157;
    wire _3576;
    wire _93;
    wire _3577;
    wire _3578;
    wire _3580;
    wire _3582;
    wire _3584;
    wire _3586;
    wire _94;
    reg _2455;
    wire _95;
    wire [7:0] _6577;
    wire _3588;
    wire [7:0] _3589;
    wire [7:0] _3590;
    wire [7:0] _96;
    reg [7:0] _2289;
    wire [7:0] _6576;
    wire [7:0] _6574;
    wire [7:0] _6572;
    wire _97;
    wire _98;
    wire _99;
    wire _6569;
    wire _100;
    wire _6568;
    wire _2419;
    wire _2420;
    wire _101;
    wire _3599;
    wire _3600;
    wire _3602;
    wire _3593;
    wire _3592;
    wire _3594;
    wire _3595;
    wire _102;
    reg _3598;
    wire _3604;
    wire _3606;
    wire _103;
    reg _2493;
    wire [3:0] _3626;
    wire [3:0] _3624;
    wire [3:0] _3627;
    wire _3045;
    wire [2:0] _3612;
    wire _3614;
    wire _3610;
    wire _3611;
    wire _3615;
    wire _3618;
    wire _104;
    reg _3044;
    wire _3046;
    wire _2737;
    wire _2738;
    reg _3621;
    wire _105;
    wire _2739;
    wire _3622;
    wire [3:0] _3628;
    reg [3:0] _3631;
    wire [3:0] _106;
    wire _2487;
    wire _2488;
    wire [4:0] _3635;
    wire [3:0] _3632;
    wire _3634;
    wire [4:0] _3636;
    wire [4:0] _3637;
    wire [4:0] _107;
    reg [4:0] _2480;
    wire [5:0] _2481;
    wire _2482;
    wire _2483;
    wire _2477;
    wire _2484;
    wire [5:0] _2467;
    wire [4:0] _3642;
    wire _3641;
    wire [5:0] _3643;
    wire [3:0] _3638;
    wire _3640;
    wire [5:0] _3644;
    wire [5:0] _3645;
    wire [5:0] _108;
    reg [5:0] _2468;
    wire [4:0] _2469;
    wire _2471;
    wire [4:0] _2473;
    wire [5:0] _2474;
    wire _2475;
    wire _2476;
    wire _2485;
    wire _2489;
    wire _2490;
    wire _2494;
    wire _109;
    wire _3651;
    wire _3653;
    wire _3649;
    wire _3655;
    wire _3656;
    wire _3657;
    wire _3647;
    wire _3658;
    wire _3660;
    wire _110;
    reg _2424;
    wire _111;
    wire [1:0] _6501;
    wire [1:0] _6497;
    wire _6488;
    wire [1:0] _6490;
    wire _6487;
    wire [1:0] _6492;
    wire _6486;
    wire [1:0] _6494;
    wire [1:0] _6495;
    wire [7:0] _1240;
    wire _1242;
    wire _1233;
    wire [15:0] _1228;
    wire _1229;
    wire _1230;
    wire _1227;
    wire _1231;
    wire _1234;
    wire [3:0] _1224;
    wire _1226;
    wire _1235;
    wire _1222;
    wire _1218;
    wire _1219;
    wire _1216;
    wire _1220;
    wire _1223;
    wire _1214;
    reg [2:0] _1108;
    wire [15:0] _1209;
    wire _1210;
    wire _1207;
    wire _1211;
    wire _1205;
    wire _1212;
    wire _1215;
    wire [1:0] _1204;
    reg _1236;
    wire _1203;
    wire _1237;
    wire _1200;
    wire [3:0] _1198;
    reg _1199;
    wire _1201;
    wire [15:0] _1193;
    wire _1195;
    wire [16:0] _1188;
    wire [15:0] _1184;
    wire [16:0] _1185;
    wire [16:0] _1186;
    reg [16:0] _1189;
    wire _1190;
    wire _1191;
    wire [15:0] _1180;
    wire _1182;
    wire _1097;
    wire [2:0] _1099;
    wire _1094;
    wire [2:0] _1096;
    wire _1100;
    wire [2:0] _1101;
    wire _1089;
    wire [2:0] _1091;
    wire _1086;
    wire [2:0] _1088;
    wire _1092;
    wire [2:0] _1093;
    wire _1102;
    wire [2:0] _1103;
    wire _1079;
    wire [2:0] _1081;
    wire _1076;
    wire [2:0] _1078;
    wire _1082;
    wire [2:0] _1083;
    wire _1071;
    wire [2:0] _1073;
    wire [7:0] _1067;
    wire _1068;
    wire [2:0] _1070;
    wire _1074;
    wire [2:0] _1075;
    wire _1084;
    wire [2:0] _1085;
    wire _1104;
    wire [2:0] _1105;
    wire [13:0] _1172;
    wire [16:0] _1173;
    wire [111:0] _1066;
    wire [15:0] _1170;
    wire [16:0] _1171;
    wire [16:0] _1174;
    reg [16:0] _1177;
    wire [16:0] _1169;
    wire _1178;
    wire _1179;
    wire _1183;
    wire _1192;
    wire [1:0] _1111;
    reg [15:0] _1166;
    wire _1168;
    wire _1196;
    wire [7:0] _1160;
    wire _1162;
    wire _1163;
    wire _1159;
    wire _1164;
    wire [7:0] _1153;
    wire [7:0] _1151;
    wire [7:0] _1152;
    wire [7:0] _1154;
    wire _1156;
    wire _1157;
    wire _1165;
    wire _1197;
    wire _1202;
    wire _1238;
    wire _1239;
    wire _1243;
    wire f_fire3;
    wire [7:0] _745;
    wire _747;
    wire _733;
    wire _729;
    wire _730;
    wire _727;
    wire _731;
    wire _734;
    wire [3:0] _724;
    wire _726;
    wire _735;
    wire _722;
    wire _718;
    wire _719;
    wire _716;
    wire _720;
    wire _723;
    wire _714;
    reg [2:0] _708;
    wire [15:0] _709;
    wire _710;
    wire _704;
    wire _711;
    wire _702;
    wire _712;
    wire _715;
    wire [1:0] _701;
    reg _736;
    wire _700;
    wire _737;
    wire _692;
    wire [3:0] _635;
    reg _691;
    wire _693;
    wire [15:0] _630;
    wire _632;
    wire [15:0] _621;
    wire [16:0] _622;
    wire [16:0] _623;
    reg [16:0] _626;
    wire _627;
    wire _628;
    wire [15:0] _617;
    wire _619;
    wire _583;
    wire [2:0] _603;
    wire _562;
    wire [2:0] _582;
    wire _604;
    wire [2:0] _605;
    wire _539;
    wire [2:0] _559;
    wire _518;
    wire [2:0] _538;
    wire _560;
    wire [2:0] _561;
    wire _606;
    wire [2:0] _607;
    wire _493;
    wire [2:0] _513;
    wire _472;
    wire [2:0] _492;
    wire _514;
    wire [2:0] _515;
    wire _449;
    wire [2:0] _469;
    wire [7:0] _427;
    wire _428;
    wire [2:0] _448;
    wire _470;
    wire [2:0] _471;
    wire _516;
    wire [2:0] _517;
    wire _608;
    wire [2:0] _609;
    wire [16:0] _610;
    wire [111:0] _423;
    wire [15:0] _424;
    wire [16:0] _425;
    wire [16:0] _611;
    reg [16:0] _614;
    wire [16:0] _400;
    wire _615;
    wire _616;
    wire _620;
    wire _629;
    wire [1:0] _386;
    reg [15:0] _396;
    wire _398;
    wire _633;
    wire [7:0] _380;
    wire _382;
    wire _383;
    wire _371;
    wire _384;
    wire [7:0] _364;
    wire [7:0] _362;
    wire [7:0] _363;
    wire [7:0] _365;
    wire _367;
    wire [2:0] _6226;
    wire [5:0] _3677;
    wire [5:0] _3664;
    wire [5:0] _112;
    reg [5:0] _3663;
    wire _3667;
    wire [5:0] _3668;
    wire [5:0] _3669;
    wire [5:0] _3678;
    wire _3665;
    wire [5:0] _3679;
    wire [5:0] _3680;
    wire [5:0] _113;
    reg [5:0] _1257;
    wire [5:0] _3673;
    wire [5:0] _3672;
    wire [5:0] _3671;
    wire [5:0] _3670;
    reg [5:0] _3674;
    wire _3675;
    wire _3676;
    wire [2:0] _6222;
    wire _6217;
    wire [2:0] _6219;
    wire [7:0] _2442;
    wire _2444;
    wire _2445;
    wire _2440;
    wire _2441;
    wire f_unexp_now;
    wire _3684;
    wire _3685;
    wire _3687;
    wire _3688;
    wire _3683;
    wire _3681;
    wire _3689;
    wire _114;
    reg _2437;
    wire _2438;
    wire [15:0] _6208;
    wire [15:0] _6209;
    wire _6205;
    wire _6206;
    wire _6207;
    wire [15:0] _6210;
    wire [2:0] _6150;
    wire [2:0] _6148;
    wire [2:0] _6147;
    wire [2:0] _6146;
    wire [2:0] _6145;
    wire [7:0] _1054;
    wire _1056;
    wire _1047;
    wire _1043;
    wire _1044;
    wire _1041;
    wire _1045;
    wire _1048;
    wire [3:0] _1038;
    wire _1040;
    wire _1049;
    wire _1036;
    wire _1032;
    wire _1033;
    wire _1030;
    wire _1034;
    wire _1037;
    wire _1028;
    reg [2:0] _1022;
    wire [15:0] _1023;
    wire _1024;
    wire _1018;
    wire _1025;
    wire _1016;
    wire _1026;
    wire _1029;
    wire [1:0] _1015;
    reg _1050;
    wire _1014;
    wire _1051;
    wire _1011;
    wire [3:0] _1009;
    reg _1010;
    wire _1012;
    wire [15:0] _1004;
    wire _1006;
    wire [15:0] _995;
    wire [16:0] _996;
    wire [16:0] _997;
    reg [16:0] _1000;
    wire _1001;
    wire _1002;
    wire [15:0] _991;
    wire _993;
    wire _975;
    wire [2:0] _977;
    wire _972;
    wire [2:0] _974;
    wire _978;
    wire [2:0] _979;
    wire _967;
    wire [2:0] _969;
    wire _964;
    wire [2:0] _966;
    wire _970;
    wire [2:0] _971;
    wire _980;
    wire [2:0] _981;
    wire _957;
    wire [2:0] _959;
    wire _954;
    wire [2:0] _956;
    wire _960;
    wire [2:0] _961;
    wire _949;
    wire [2:0] _951;
    wire [7:0] _945;
    wire _946;
    wire [2:0] _948;
    wire _952;
    wire [2:0] _953;
    wire _962;
    wire [2:0] _963;
    wire _982;
    wire [2:0] _983;
    wire [16:0] _984;
    wire [111:0] _941;
    wire [15:0] _942;
    wire [16:0] _943;
    wire [16:0] _985;
    reg [16:0] _988;
    wire [16:0] _940;
    wire _989;
    wire _990;
    wire _994;
    wire _1003;
    wire [1:0] _936;
    reg [15:0] _937;
    wire _939;
    wire _1007;
    wire [7:0] _930;
    wire _932;
    wire _933;
    wire _929;
    wire _934;
    wire [7:0] _923;
    wire [7:0] _921;
    wire [7:0] _922;
    wire [7:0] _924;
    wire _926;
    wire _927;
    wire _935;
    wire _1008;
    wire _1013;
    wire _1052;
    wire _1053;
    wire _1057;
    wire f_fire2;
    wire [1:0] _1061;
    wire [1:0] f_policy;
    wire _780;
    wire [7:0] f_chgmask3;
    wire f_valid3;
    wire [7:0] _770;
    wire [7:0] f_chgmask2;
    wire f_valid2;
    wire [7:0] _764;
    wire [7:0] _758;
    wire [7:0] f_chgmask0;
    wire [7:0] _752;
    wire [7:0] f_watch;
    wire [7:0] _753;
    wire [7:0] _759;
    wire [7:0] _765;
    wire [7:0] f_relevant;
    wire [7:0] _772;
    wire _774;
    wire _775;
    wire f_amb_now;
    wire _777;
    wire _781;
    wire [7:0] _743;
    wire [7:0] _3694;
    wire [7:0] _3695;
    wire _3691;
    wire [7:0] _3693;
    wire _3690;
    wire [7:0] _3696;
    wire [7:0] _3698;
    wire [7:0] _115;
    reg [7:0] _742;
    wire [7:0] f_multi_eff;
    wire [7:0] _916;
    wire _918;
    wire _909;
    wire _905;
    wire _906;
    wire _903;
    wire _907;
    wire _910;
    wire [3:0] _900;
    wire _902;
    wire _911;
    wire _898;
    wire _894;
    wire _895;
    wire _892;
    wire _896;
    wire _899;
    wire _890;
    reg [2:0] _884;
    wire [15:0] _885;
    wire _886;
    wire _880;
    wire _887;
    wire _878;
    wire _888;
    wire _891;
    wire [1:0] _877;
    reg _912;
    wire [1:0] _3699;
    wire [1:0] _3700;
    wire [1:0] _116;
    reg [1:0] _697;
    wire _699;
    wire _876;
    wire _913;
    wire _873;
    wire _3704;
    wire _3702;
    wire _3705;
    wire _3707;
    wire _3709;
    wire _117;
    reg _690;
    wire [15:0] _3724;
    wire [15:0] _3732;
    wire _3734;
    wire _3711;
    wire _3735;
    wire _3737;
    wire _3738;
    wire _3739;
    wire _3740;
    wire _3742;
    wire _3744;
    wire _118;
    reg _687;
    wire _3752;
    wire _3753;
    wire [4:0] _3748;
    wire _3750;
    wire _3745;
    wire _3747;
    wire _3751;
    wire _3754;
    wire [7:0] _3755;
    wire [7:0] _3756;
    wire [7:0] _119;
    reg [7:0] _3730;
    wire _3764;
    wire _3765;
    wire [4:0] _3760;
    wire _3762;
    wire _3757;
    wire _3759;
    wire _3763;
    wire _3766;
    wire [7:0] _3767;
    wire [7:0] _3768;
    wire [7:0] _120;
    reg [7:0] _3727;
    wire [15:0] _3731;
    wire _3776;
    wire _3777;
    wire [4:0] _3772;
    wire _3774;
    wire _3769;
    wire _3771;
    wire _3775;
    wire _3778;
    wire [7:0] _3779;
    wire [7:0] _3780;
    wire [7:0] _121;
    reg [7:0] _3722;
    wire _3788;
    wire _3789;
    wire [4:0] _3784;
    wire _3786;
    wire _3781;
    wire _3783;
    wire _3787;
    wire _3790;
    wire [7:0] _3791;
    wire [7:0] _3792;
    wire [7:0] _122;
    reg [7:0] _3719;
    wire [15:0] _3723;
    wire [15:0] _3831;
    wire [15:0] _3832;
    wire [15:0] _3833;
    wire _3835;
    wire _3806;
    wire _3807;
    wire _3809;
    wire _3810;
    wire _3811;
    wire _3812;
    wire _3814;
    wire _123;
    reg g_crc_bad;
    wire _3808;
    wire _3825;
    wire [5:0] _3823;
    wire _3824;
    wire _3826;
    wire _3827;
    wire _3828;
    wire _3829;
    wire _3830;
    wire _3818;
    wire _3816;
    wire _3815;
    wire _3817;
    wire _3819;
    wire _124;
    reg g_resid_chk;
    wire _3836;
    wire _3838;
    wire _3840;
    wire _125;
    reg _684;
    wire _3844;
    wire _3842;
    wire _3845;
    wire _3847;
    wire _3849;
    wire _126;
    reg _676;
    wire [15:0] _3864;
    wire [15:0] _3872;
    wire _3874;
    wire _3851;
    wire _3875;
    wire _3877;
    wire _3878;
    wire _3879;
    wire _3880;
    wire _3882;
    wire _3884;
    wire _127;
    reg _673;
    wire _3892;
    wire _3893;
    wire [4:0] _3888;
    wire _3890;
    wire _3885;
    wire _3887;
    wire _3891;
    wire _3894;
    wire [7:0] _3895;
    wire [7:0] _3896;
    wire [7:0] _128;
    reg [7:0] _3870;
    wire _3904;
    wire _3905;
    wire [4:0] _3900;
    wire _3902;
    wire _3897;
    wire _3899;
    wire _3903;
    wire _3906;
    wire [7:0] _3907;
    wire [7:0] _3908;
    wire [7:0] _129;
    reg [7:0] _3867;
    wire [15:0] _3871;
    wire _3916;
    wire _3917;
    wire [4:0] _3912;
    wire _3914;
    wire _3909;
    wire _3911;
    wire _3915;
    wire _3918;
    wire [7:0] _3919;
    wire [7:0] _3920;
    wire [7:0] _130;
    reg [7:0] _3862;
    wire _3928;
    wire _3929;
    wire [4:0] _3924;
    wire _3926;
    wire _3921;
    wire _3923;
    wire _3927;
    wire _3930;
    wire [7:0] _3931;
    wire [7:0] _3932;
    wire [7:0] _131;
    reg [7:0] _3859;
    wire [15:0] _3863;
    wire [15:0] _3971;
    wire [15:0] _3972;
    wire [15:0] _3973;
    wire _3975;
    wire _3946;
    wire _3947;
    wire _3949;
    wire _3950;
    wire _3951;
    wire _3952;
    wire _3954;
    wire _132;
    reg g_crc_bad_0;
    wire _3948;
    wire _3965;
    wire _3964;
    wire _3966;
    wire _3967;
    wire _3968;
    wire _3969;
    wire _3970;
    wire _3958;
    wire _3956;
    wire _3955;
    wire _3957;
    wire _3959;
    wire _133;
    reg g_resid_chk_0;
    wire _3976;
    wire _3978;
    wire _3980;
    wire _134;
    reg _670;
    wire _3982;
    wire [7:0] _3983;
    wire [7:0] _3984;
    wire [7:0] _135;
    reg [7:0] _660;
    wire [6:0] _661;
    wire [6:0] _657;
    wire _662;
    wire [15:0] _654;
    wire _3989;
    wire _3988;
    wire _3990;
    wire _3987;
    wire _3991;
    wire _3986;
    wire _3992;
    wire [14:0] _3985;
    wire [15:0] _3993;
    wire [15:0] _136;
    reg [15:0] _655;
    wire _656;
    wire [5:0] _651;
    wire [5:0] _4012;
    wire [5:0] _4010;
    wire [5:0] _4013;
    wire _2534;
    wire _2535;
    wire _3995;
    wire _3607;
    wire _3608;
    wire _3996;
    wire _3999;
    wire _137;
    reg _2532;
    wire _2536;
    wire _2522;
    wire _4006;
    wire _4002;
    wire _4000;
    wire _4001;
    wire _4003;
    wire _4007;
    wire f_rx_push;
    wire _2523;
    wire _4008;
    wire [5:0] _4014;
    reg [5:0] _4017;
    wire [5:0] _139;
    wire _652;
    wire _648;
    wire [6:0] _5961;
    wire [7:0] _5962;
    wire _5959;
    wire _5958;
    wire _5957;
    wire _5956;
    wire _5955;
    wire _5954;
    wire _5953;
    wire _5952;
    wire [7:0] _5960;
    wire [5:0] _5944;
    wire [5:0] _5942;
    wire [5:0] _5945;
    wire _3115;
    wire _4041;
    wire _4038;
    wire _4023;
    wire _140;
    reg _3497;
    wire _4039;
    wire _3110;
    wire _3111;
    wire _1947;
    wire [2:0] _1941;
    wire _1936;
    wire g_tx_bit;
    wire _1937;
    wire _1938;
    wire _1939;
    wire [2:0] _1942;
    wire _1944;
    wire _1945;
    wire _1907;
    wire _1946;
    wire _1948;
    reg _1951;
    wire _1903;
    wire [5:0] _1890;
    wire _1895;
    wire _1896;
    wire [9:0] _1886;
    wire _1888;
    wire _1889;
    wire _1897;
    wire _5926;
    wire _5927;
    wire _5928;
    wire [1:0] _5931;
    wire _5919;
    wire _5920;
    wire _5921;
    wire _5922;
    wire [1:0] _5924;
    wire [2:0] _5905;
    wire [2:0] _5902;
    wire _5898;
    wire _5896;
    wire _5897;
    wire _5899;
    wire [2:0] _5903;
    wire _5894;
    wire [2:0] _5906;
    wire _5907;
    wire [2:0] _5888;
    wire _5884;
    wire _5882;
    wire _5883;
    wire _5885;
    wire [2:0] _5889;
    wire _5880;
    wire [2:0] _5891;
    wire _5892;
    wire _5908;
    wire _5909;
    wire _5910;
    wire _5876;
    wire _5874;
    wire _5877;
    wire [15:0] _5869;
    wire _5870;
    wire _5867;
    wire _5871;
    wire _5865;
    wire _5866;
    wire _5872;
    wire _5878;
    wire _5911;
    wire [1:0] _5913;
    wire [1:0] _5915;
    wire [1:0] _5861;
    wire _5855;
    wire [1:0] _5857;
    wire [1:0] _5859;
    wire [1:0] _5862;
    wire _4262;
    wire _4263;
    wire _141;
    reg _4026;
    wire _4275;
    wire _4273;
    wire _4274;
    reg _4276;
    wire _4277;
    wire _4278;
    wire _4270;
    wire _4267;
    wire _4264;
    wire _4265;
    wire _4268;
    wire _4269;
    wire _4271;
    wire _4279;
    wire _4281;
    wire _4283;
    wire _4285;
    wire _4287;
    wire _142;
    reg f_lane0_out;
    wire _3366;
    wire _3367;
    wire _1824;
    wire _1821;
    wire _1814;
    wire _1822;
    wire _1825;
    wire _1848;
    wire _3362;
    wire _3363;
    wire _3359;
    wire _3357;
    wire _5829;
    wire _5830;
    wire _5831;
    wire [1:0] _5834;
    wire _5822;
    wire _5823;
    wire _5824;
    wire _5825;
    wire [1:0] _5827;
    wire [2:0] _5808;
    wire [2:0] _5805;
    wire _5801;
    wire _5799;
    wire _5800;
    wire _5802;
    wire [2:0] _5806;
    wire _5797;
    wire [2:0] _5809;
    wire _5810;
    wire [2:0] _5791;
    wire _5787;
    wire _5785;
    wire _5786;
    wire _5788;
    wire [2:0] _5792;
    wire _5783;
    wire [2:0] _5794;
    wire _5795;
    wire _5811;
    wire _5812;
    wire _5813;
    wire _5779;
    wire _5777;
    wire _5780;
    wire [15:0] _5772;
    wire _5773;
    wire _5770;
    wire _5774;
    wire _5768;
    wire _5769;
    wire _5775;
    wire _5781;
    wire _5814;
    wire [1:0] _5816;
    wire [1:0] _5818;
    wire [1:0] _5764;
    wire _5758;
    wire [1:0] _5760;
    wire [1:0] _5762;
    wire [1:0] _5765;
    wire _4318;
    wire _4319;
    wire _143;
    reg _4290;
    wire _4331;
    wire _4329;
    wire _4330;
    reg _4332;
    wire _4333;
    wire _4334;
    wire _4326;
    wire _4323;
    wire _4320;
    wire _4321;
    wire _4324;
    wire _4325;
    wire _4327;
    wire _4335;
    wire _4337;
    wire _4339;
    wire _4341;
    wire _4343;
    wire _144;
    reg f_lane1_out;
    wire _3405;
    wire _3406;
    wire _3401;
    wire _3402;
    wire _3398;
    wire _3396;
    wire _3394;
    wire _3395;
    wire _3397;
    wire _3399;
    wire _3403;
    wire _3404;
    wire _3407;
    wire [1:0] _5767;
    wire _1530;
    wire _1527;
    wire _1520;
    wire _1518;
    wire [13:0] _1509;
    wire [15:0] _1510;
    wire [14:0] _1506;
    wire [15:0] _1507;
    wire [15:0] _1511;
    wire [14:0] _1503;
    wire [15:0] _1504;
    wire _1501;
    wire [15:0] _1512;
    reg [15:0] _1515;
    wire _1516;
    wire [13:0] _1493;
    wire [15:0] _1494;
    reg [15:0] _1497;
    wire _5722;
    wire _5723;
    wire [15:0] _5724;
    wire [15:0] _5726;
    wire [15:0] _5728;
    wire _4389;
    wire [16:0] _4385;
    wire _4386;
    wire [16:0] _4379;
    reg [16:0] _4382;
    wire [16:0] _4374;
    wire [16:0] _4373;
    wire [16:0] _4375;
    reg [16:0] _4378;
    wire _4354;
    wire _4355;
    wire [4:0] _4350;
    wire _4352;
    wire _4347;
    wire _4349;
    wire _4353;
    wire _4356;
    wire [7:0] _4357;
    wire [7:0] _4358;
    wire [7:0] _145;
    reg [7:0] _4346;
    wire [8:0] _4393;
    wire [7:0] _4395;
    wire [7:0] _4396;
    wire [7:0] _4397;
    wire [7:0] _4399;
    wire [7:0] _146;
    reg [7:0] _4367;
    wire [8:0] _4392;
    wire [8:0] _4394;
    wire _4400;
    wire _4401;
    wire _4402;
    wire _4404;
    wire _147;
    reg _4372;
    wire [16:0] _4383;
    wire [16:0] _4369;
    wire _4384;
    wire _4387;
    wire _4390;
    wire _4368;
    wire _4391;
    wire [15:0] _5730;
    wire _4363;
    wire _5708;
    wire _5701;
    wire _3315;
    wire _3308;
    wire [2:0] _1566;
    wire [2:0] _5654;
    wire [2:0] _5655;
    wire [2:0] _5650;
    wire _5646;
    wire _5644;
    wire _5645;
    wire _5647;
    wire [2:0] _5651;
    wire _5642;
    wire [2:0] _5656;
    wire [2:0] _5657;
    wire [2:0] _5636;
    wire [2:0] _5637;
    wire [2:0] _5632;
    wire _5628;
    wire _5626;
    wire _5627;
    wire _5629;
    wire [2:0] _5633;
    wire _5624;
    wire [2:0] _5638;
    wire [7:0] _4424;
    wire [7:0] _4425;
    wire [7:0] _148;
    reg [7:0] g_lim;
    wire [15:0] _1588;
    wire _4433;
    wire _4434;
    wire [4:0] _4429;
    wire _4431;
    wire _4426;
    wire _4428;
    wire _4432;
    wire _4435;
    wire [7:0] _4436;
    wire [7:0] _4437;
    wire [7:0] _149;
    reg [7:0] _1582;
    wire _4445;
    wire _4446;
    wire [4:0] _4441;
    wire _4443;
    wire _4438;
    wire _4440;
    wire _4444;
    wire _4447;
    wire [7:0] _4448;
    wire [7:0] _4449;
    wire [7:0] _150;
    reg [7:0] _1579;
    wire [15:0] _1583;
    wire [14:0] _3715;
    wire [15:0] _3716;
    wire [15:0] _4450;
    wire [15:0] _4451;
    wire [15:0] _4452;
    wire [15:0] _4454;
    wire [15:0] _151;
    reg [15:0] g_sr;
    wire [3:0] _4416;
    wire _4462;
    wire _4463;
    wire [4:0] _4458;
    wire _4460;
    wire _4455;
    wire _4457;
    wire _4461;
    wire _4464;
    wire [7:0] _4465;
    wire [7:0] _4466;
    wire [7:0] _152;
    reg [7:0] _4414;
    wire [3:0] _4415;
    wire _4417;
    wire [3:0] _4418;
    wire [7:0] _4420;
    wire [7:0] _4410;
    wire [7:0] _4421;
    wire [15:0] _4422;
    wire _4423;
    wire _4492;
    wire [5:0] _4474;
    wire _4479;
    wire [9:0] _4470;
    wire _4472;
    wire _4468;
    wire _4467;
    wire _4469;
    wire _4473;
    wire _4480;
    wire _4482;
    wire _4483;
    wire _4484;
    wire _4485;
    wire _4486;
    wire _4488;
    wire _4490;
    wire _153;
    reg g_len_cap;
    wire _4493;
    wire _4495;
    wire _154;
    reg g_len_known;
    wire [15:0] _1589;
    wire [15:0] _5616;
    wire [15:0] _5617;
    wire [15:0] _5618;
    wire _5599;
    wire _4314;
    wire _4313;
    wire _4312;
    wire _4311;
    wire _4310;
    wire _4309;
    wire _4308;
    wire _4304;
    wire _4303;
    wire _4302;
    wire _4301;
    wire _4300;
    wire _4299;
    wire _4298;
    wire [7:0] _4499;
    wire [7:0] _155;
    reg [7:0] _4498;
    wire [7:0] _156;
    wire _4233;
    wire _4234;
    reg [7:0] _4235;
    wire _4227;
    wire _4228;
    reg [7:0] _4229;
    wire _4221;
    wire _4222;
    reg [7:0] _4223;
    wire _4215;
    wire _4216;
    reg [7:0] _4217;
    wire _4209;
    wire _4210;
    reg [7:0] _4211;
    wire _4203;
    wire _4204;
    reg [7:0] _4205;
    wire _4197;
    wire _4198;
    reg [7:0] _4199;
    wire _4191;
    wire _4192;
    reg [7:0] _4193;
    wire _4185;
    wire _4186;
    reg [7:0] _4187;
    wire _4179;
    wire _4180;
    reg [7:0] _4181;
    wire _4173;
    wire _4174;
    reg [7:0] _4175;
    wire _4167;
    wire _4168;
    reg [7:0] _4169;
    wire _4161;
    wire _4162;
    reg [7:0] _4163;
    wire _4155;
    wire _4156;
    reg [7:0] _4157;
    wire _4149;
    wire _4150;
    reg [7:0] _4151;
    wire _4143;
    wire _4144;
    reg [7:0] _4145;
    wire _4137;
    wire _4138;
    reg [7:0] _4139;
    wire _4131;
    wire _4132;
    reg [7:0] _4133;
    wire _4125;
    wire _4126;
    reg [7:0] _4127;
    wire _4119;
    wire _4120;
    reg [7:0] _4121;
    wire _4113;
    wire _4114;
    reg [7:0] _4115;
    wire _4107;
    wire _4108;
    reg [7:0] _4109;
    wire _4101;
    wire _4102;
    reg [7:0] _4103;
    wire _4095;
    wire _4096;
    reg [7:0] _4097;
    wire _4089;
    wire _4090;
    reg [7:0] _4091;
    wire _4083;
    wire _4084;
    reg [7:0] _4085;
    wire _4077;
    wire _4078;
    reg [7:0] _4079;
    wire _4071;
    wire _4072;
    reg [7:0] _4073;
    wire _4065;
    wire _4066;
    reg [7:0] _4067;
    wire _4059;
    wire _4060;
    reg [7:0] _4061;
    wire _4053;
    wire _4054;
    reg [7:0] _4055;
    wire [4:0] _4501;
    wire [4:0] _4502;
    wire [4:0] _157;
    reg [4:0] _4045;
    wire _4047;
    wire _4048;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _4510;
    wire [7:0] _4508;
    wire [7:0] _4511;
    wire [7:0] _158;
    reg [7:0] _4507;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _4552;
    wire [7:0] _4519;
    wire [7:0] _4517;
    wire [7:0] _4520;
    wire [7:0] _159;
    reg [7:0] _4516;
    wire [6:0] _4537;
    wire [7:0] _4538;
    wire [6:0] _4535;
    wire _4533;
    wire _4532;
    wire _4531;
    wire _4530;
    wire _4529;
    wire _4528;
    wire _4527;
    wire _4526;
    wire [2:0] _4524;
    wire [2:0] _4523;
    wire [2:0] _4522;
    wire [2:0] _4521;
    reg [2:0] _4525;
    reg _4534;
    wire [7:0] _4536;
    reg [7:0] _4539;
    wire [7:0] _4540;
    wire [7:0] _160;
    reg [7:0] _647;
    wire _4518;
    wire _4544;
    wire _4512;
    wire _4513;
    wire _4542;
    wire [1:0] _3194;
    wire [1:0] _3193;
    wire [1:0] _3192;
    wire [1:0] _3191;
    reg [1:0] _3195;
    wire [1:0] _3197;
    wire _3199;
    wire _3200;
    reg f_eng_push;
    wire _3209;
    wire _3206;
    wire _3207;
    wire _3205;
    wire _3208;
    wire _3210;
    wire _4545;
    wire _161;
    reg _3190;
    wire [7:0] _4551;
    wire _4509;
    wire _4549;
    wire _3149;
    wire _3150;
    wire _3151;
    wire _4503;
    wire _4504;
    wire _4547;
    wire _4550;
    wire _162;
    reg _3148;
    wire _3154;
    wire _3153;
    wire _3155;
    wire [7:0] _4553;
    wire [7:0] _4554;
    wire [7:0] _163;
    wire [7:0] _164;
    wire _4019;
    wire _4020;
    wire [7:0] _4555;
    wire [7:0] _165;
    reg [7:0] _4034;
    wire [7:0] _4035;
    reg [7:0] _4049;
    wire [4:0] _5347;
    wire _5344;
    wire _3317;
    wire _3318;
    wire _3319;
    wire _3320;
    wire _3301;
    wire _3302;
    wire _3303;
    wire _3299;
    wire _3292;
    wire [2:0] _1860;
    wire [2:0] _4962;
    wire [2:0] _4963;
    wire [2:0] _4958;
    wire _4954;
    wire _4952;
    wire _4953;
    wire _4955;
    wire [2:0] _4959;
    wire _4950;
    wire [2:0] _4964;
    wire [2:0] _4965;
    wire [2:0] _4944;
    wire [2:0] _4945;
    wire [2:0] _4940;
    wire _4936;
    wire _4934;
    wire _4935;
    wire _4937;
    wire [2:0] _4941;
    wire _4932;
    wire [2:0] _4946;
    wire [7:0] _4575;
    wire [7:0] _4576;
    wire [7:0] _166;
    reg [7:0] g_lim_0;
    wire [15:0] _1882;
    wire _4584;
    wire _4585;
    wire [4:0] _4580;
    wire _4582;
    wire _4577;
    wire _4579;
    wire _4583;
    wire _4586;
    wire [7:0] _4587;
    wire [7:0] _4588;
    wire [7:0] _167;
    reg [7:0] _1876;
    wire _4596;
    wire _4597;
    wire [4:0] _4592;
    wire _4594;
    wire _4589;
    wire _4591;
    wire _4595;
    wire _4598;
    wire [7:0] _4599;
    wire [7:0] _4600;
    wire [7:0] _168;
    reg [7:0] _1873;
    wire [15:0] _1877;
    wire [14:0] _3855;
    wire [15:0] _3856;
    wire [15:0] _4601;
    wire [15:0] _4602;
    wire [15:0] _4603;
    wire [15:0] _4605;
    wire [15:0] _169;
    reg [15:0] g_sr_0;
    wire [3:0] _4567;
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
    wire [7:0] _170;
    reg [7:0] _4565;
    wire [3:0] _4566;
    wire _4568;
    wire [3:0] _4569;
    wire [7:0] _4571;
    wire [5:0] _1894;
    wire [7:0] _4561;
    wire [7:0] _4572;
    wire [15:0] _4573;
    wire _4574;
    wire _4643;
    wire [5:0] _4625;
    wire _4630;
    wire [9:0] _4621;
    wire _4623;
    wire _4619;
    wire _4618;
    wire _4620;
    wire _4624;
    wire _4631;
    wire _4633;
    wire _4634;
    wire _4635;
    wire _4636;
    wire _4637;
    wire _4639;
    wire _4641;
    wire _171;
    reg g_len_cap_0;
    wire _4644;
    wire _4646;
    wire _172;
    reg g_len_known_0;
    wire [15:0] _1883;
    wire [15:0] _4924;
    wire [15:0] _4925;
    wire [15:0] _4926;
    wire _4907;
    wire _4258;
    wire _4257;
    wire _4256;
    wire _4255;
    wire _4254;
    wire _4253;
    wire _4252;
    wire _4248;
    wire _4247;
    wire _4246;
    wire _4245;
    wire _4244;
    wire _4243;
    wire _4242;
    wire [7:0] _2519;
    wire [7:0] _2518;
    wire [7:0] _2517;
    wire [7:0] _2516;
    wire [7:0] _2515;
    wire [7:0] _2514;
    wire [7:0] _2513;
    wire [7:0] _2512;
    wire [7:0] _2511;
    wire [7:0] _2510;
    wire [7:0] _2509;
    wire [7:0] _2508;
    wire [7:0] _2507;
    wire [7:0] _2506;
    wire [7:0] _2505;
    wire [7:0] _2504;
    reg [11:0] _2020;
    wire [11:0] _2183;
    wire [11:0] _4647;
    wire [11:0] _4648;
    wire [11:0] _173;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _2184;
    wire [11:0] _2180;
    wire [11:0] _4649;
    wire [11:0] _4650;
    wire [11:0] _174;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _2181;
    wire [11:0] _4651;
    wire [11:0] _175;
    reg [11:0] _2019;
    wire [11:0] _2182;
    wire [11:0] _2185;
    wire [11:0] _2186;
    wire [3:0] _4652;
    wire [3:0] _176;
    reg [3:0] _2503;
    reg [7:0] _2520;
    wire [7:0] _4656;
    wire [7:0] _177;
    reg [7:0] _4655;
    wire [7:0] _178;
    wire _4027;
    wire _4028;
    wire [7:0] _4237;
    wire _179;
    wire _3297;
    wire _3295;
    wire _3296;
    wire _3298;
    wire [7:0] _4239;
    wire [6:0] _2006;
    wire [7:0] _2007;
    wire [6:0] _1998;
    wire [7:0] _2005;
    wire [7:0] _2008;
    wire [7:0] _4661;
    wire [7:0] _4662;
    wire [7:0] _4663;
    wire [7:0] _4664;
    wire [7:0] _4657;
    wire [7:0] _4658;
    wire [7:0] _4659;
    wire [7:0] _4660;
    wire [7:0] _4665;
    wire [7:0] _180;
    reg [7:0] g_byte;
    wire [7:0] _4240;
    wire _4241;
    wire [7:0] _4249;
    wire _1997;
    wire [7:0] _4250;
    wire _4251;
    wire [2:0] _4673;
    wire [2:0] _4674;
    wire [2:0] _4675;
    wire [2:0] _4676;
    wire [2:0] _4677;
    wire [2:0] _4667;
    wire [2:0] _4668;
    wire [2:0] _4669;
    wire [2:0] _4670;
    wire [2:0] _4671;
    wire [2:0] _4678;
    wire [2:0] _4680;
    wire [2:0] _181;
    reg [2:0] g_bitpos;
    reg _4259;
    wire _3944;
    wire _4691;
    wire _4692;
    wire [4:0] _4687;
    wire _4689;
    wire _4684;
    wire _4686;
    wire _4690;
    wire _4693;
    wire [7:0] _4694;
    wire [7:0] _4695;
    wire [7:0] _182;
    reg [7:0] _4683;
    wire _4706;
    wire _4707;
    wire [4:0] _4702;
    wire _4704;
    wire _4699;
    wire _4701;
    wire _4705;
    wire _4708;
    wire [7:0] _4709;
    wire [7:0] _4710;
    wire [7:0] _183;
    reg [7:0] _4698;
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
    wire [7:0] _184;
    reg [7:0] _4713;
    wire _4736;
    wire _4737;
    wire [4:0] _4732;
    wire _4734;
    wire _4729;
    wire _4731;
    wire _4735;
    wire _4738;
    wire [7:0] _4739;
    wire [7:0] _4740;
    wire [7:0] _185;
    reg [7:0] _4728;
    wire [31:0] _4901;
    wire [30:0] _4894;
    wire [31:0] _4896;
    wire _4887;
    wire _4888;
    wire [31:0] _4890;
    wire [30:0] _4884;
    wire [31:0] _4886;
    wire [31:0] _4891;
    wire _4748;
    wire _4749;
    wire [4:0] _4744;
    wire _4746;
    wire _4741;
    wire _4743;
    wire _4747;
    wire _4750;
    wire [7:0] _4751;
    wire [7:0] _4752;
    wire [7:0] _186;
    reg [7:0] _4628;
    wire [5:0] _4629;
    wire [5:0] _4880;
    wire _4881;
    wire _4882;
    wire [9:0] _4875;
    wire _4877;
    wire _4878;
    wire _4760;
    wire _4761;
    wire [4:0] _4756;
    wire _4758;
    wire _4753;
    wire _4755;
    wire _4759;
    wire _4762;
    wire [7:0] _4763;
    wire [7:0] _4764;
    wire [7:0] _187;
    reg [7:0] _1893;
    wire _3850;
    wire _4874;
    wire _4879;
    wire _4883;
    wire [31:0] _4892;
    wire [31:0] _4893;
    wire _4775;
    wire _4776;
    wire [4:0] _4771;
    wire _4773;
    wire _4768;
    wire _4770;
    wire _4774;
    wire _4777;
    wire [7:0] _4778;
    wire [7:0] _4779;
    wire [7:0] _188;
    reg [7:0] _4767;
    wire [5:0] _4794;
    wire [5:0] _4789;
    wire [5:0] _4790;
    wire [5:0] _4791;
    wire [5:0] _4792;
    wire [5:0] _4783;
    wire [5:0] _4784;
    wire [5:0] _4785;
    wire [5:0] _4786;
    wire [5:0] _4787;
    wire [5:0] _4793;
    wire [5:0] _4795;
    wire [5:0] _4797;
    wire [5:0] _189;
    reg [5:0] g_left;
    wire _1932;
    wire _1933;
    wire _3937;
    wire _3936;
    wire _3938;
    wire _3939;
    wire [31:0] _4897;
    wire _1863;
    wire [31:0] _4898;
    wire [31:0] _4899;
    wire _4808;
    wire _4809;
    wire [4:0] _4804;
    wire _4806;
    wire _4801;
    wire _4803;
    wire _4807;
    wire _4810;
    wire [7:0] _4811;
    wire [7:0] _4812;
    wire [7:0] _190;
    reg [7:0] _4800;
    wire _4823;
    wire _4824;
    wire [4:0] _4819;
    wire _4821;
    wire _4816;
    wire _4818;
    wire _4822;
    wire _4825;
    wire [7:0] _4826;
    wire [7:0] _4827;
    wire [7:0] _191;
    reg [7:0] _4815;
    wire _4838;
    wire _4839;
    wire [4:0] _4834;
    wire _4836;
    wire _4831;
    wire _4833;
    wire _4837;
    wire _4840;
    wire [7:0] _4841;
    wire [7:0] _4842;
    wire [7:0] _192;
    reg [7:0] _4830;
    wire _4853;
    wire _4854;
    wire [4:0] _4849;
    wire _4851;
    wire _4846;
    wire _4848;
    wire _4852;
    wire _4855;
    wire [7:0] _4856;
    wire [7:0] _4857;
    wire [7:0] _193;
    reg [7:0] _4845;
    wire [31:0] _4867;
    wire _4864;
    wire _4865;
    wire [31:0] _4868;
    wire [30:0] _4861;
    wire [31:0] _4863;
    wire [31:0] _4869;
    wire [30:0] _4858;
    wire [31:0] _4860;
    wire [31:0] _4870;
    wire [31:0] _4871;
    wire [31:0] _4872;
    wire [31:0] _4873;
    wire [31:0] _4900;
    wire [31:0] _4902;
    wire [31:0] _4904;
    wire [31:0] _194;
    reg [31:0] g_crc;
    wire _3943;
    wire _3945;
    wire _4260;
    wire _4261;
    wire _4905;
    wire _4906;
    wire _4908;
    wire _4910;
    wire _195;
    reg g_last;
    wire _3380;
    wire _3377;
    wire _3381;
    wire _4912;
    wire _4913;
    wire _4914;
    wire _4916;
    wire _196;
    reg g_prev;
    wire _2003;
    wire _2000;
    wire _2004;
    wire _3382;
    wire _3383;
    wire _3384;
    wire [15:0] _4927;
    wire [15:0] _4918;
    wire [15:0] _4919;
    wire [15:0] _4920;
    wire [15:0] _4921;
    wire [15:0] _4922;
    wire [15:0] _4928;
    wire [15:0] _4930;
    wire [15:0] _197;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _1927;
    wire _1934;
    wire [2:0] _4947;
    wire [2:0] _4948;
    wire [2:0] _4966;
    wire [2:0] _4968;
    wire [2:0] _198;
    reg [2:0] g_run;
    wire _1861;
    wire _4976;
    wire _4977;
    wire [4:0] _4972;
    wire _4974;
    wire _4969;
    wire _4971;
    wire _4975;
    wire _4978;
    wire [7:0] _4979;
    wire [7:0] _4980;
    wire [7:0] _199;
    reg [7:0] _1852;
    wire [1:0] _1853;
    wire _1855;
    wire _1856;
    wire _1862;
    wire _3289;
    wire _3290;
    wire _3293;
    wire _1845;
    wire _1846;
    reg _1842;
    wire _1843;
    wire _1835;
    wire _1834;
    wire _1833;
    wire _1832;
    wire _1831;
    wire _1830;
    wire _1829;
    wire _1828;
    wire [2:0] _1827;
    reg _1836;
    reg _1839;
    wire _1844;
    wire _1826;
    wire _1847;
    wire _1922;
    wire _1920;
    wire _1812;
    wire [13:0] _1803;
    wire [15:0] _1804;
    wire [14:0] _1800;
    wire [15:0] _1801;
    wire [15:0] _1805;
    wire [14:0] _1797;
    wire [15:0] _1798;
    wire _1795;
    wire [15:0] _1806;
    reg [15:0] _1809;
    wire _1810;
    wire [13:0] _1787;
    wire [15:0] _1788;
    reg [15:0] _1791;
    wire _5066;
    wire _5067;
    wire [15:0] _5068;
    wire [15:0] _5070;
    wire [15:0] _5072;
    wire _5050;
    wire [14:0] _1816;
    wire [15:0] _1817;
    reg [15:0] _1820;
    wire [16:0] _5046;
    wire _5047;
    wire [16:0] _5040;
    reg [16:0] _5043;
    wire _4988;
    wire _4989;
    wire [4:0] _4984;
    wire _4986;
    wire _4981;
    wire _4983;
    wire _4987;
    wire _4990;
    wire [7:0] _4991;
    wire [7:0] _4992;
    wire [7:0] _200;
    reg [7:0] _1785;
    wire _5000;
    wire _5001;
    wire [4:0] _4996;
    wire _4998;
    wire _4993;
    wire _4995;
    wire _4999;
    wire _5002;
    wire [7:0] _5003;
    wire [7:0] _5004;
    wire [7:0] _201;
    reg [7:0] _1782;
    wire [15:0] _1786;
    wire [16:0] _5034;
    wire [16:0] _5036;
    reg [16:0] _5039;
    wire _5015;
    wire _5016;
    wire [4:0] _5011;
    wire _5013;
    wire _5008;
    wire _5010;
    wire _5014;
    wire _5017;
    wire [7:0] _5018;
    wire [7:0] _5019;
    wire [7:0] _202;
    reg [7:0] _5007;
    wire [8:0] _5054;
    wire [7:0] _5056;
    wire [7:0] _5057;
    wire [7:0] _5058;
    wire [7:0] _5060;
    wire [7:0] _203;
    reg [7:0] _5028;
    wire [8:0] _5053;
    wire [8:0] _5055;
    wire _5061;
    wire _5062;
    wire _5063;
    wire _5065;
    wire _204;
    reg _5033;
    wire [16:0] _5044;
    wire [16:0] _5030;
    wire _5045;
    wire _5048;
    wire _5051;
    wire _5029;
    wire _5052;
    wire [15:0] _5074;
    wire _5024;
    wire _5021;
    wire _667;
    wire _5020;
    wire _5022;
    wire _5023;
    wire _5025;
    wire [15:0] _5075;
    wire [15:0] _5077;
    wire [15:0] _205;
    reg [15:0] _1778;
    wire _1792;
    wire _1793;
    wire _1775;
    wire _1794;
    wire _1811;
    wire _1813;
    wire _1923;
    wire [1:0] _1769;
    wire _1771;
    wire _1772;
    wire _1773;
    wire _1765;
    reg _1762;
    wire _1755;
    wire _1754;
    wire _1753;
    wire _1752;
    wire _1751;
    wire _1750;
    wire _1749;
    wire _1748;
    wire _5085;
    wire _5086;
    wire [4:0] _5081;
    wire _5083;
    wire _5078;
    wire _5080;
    wire _5084;
    wire _5087;
    wire [7:0] _5088;
    wire [7:0] _5089;
    wire [7:0] _206;
    reg [7:0] _1746;
    wire [2:0] _1747;
    reg _1756;
    reg _1759;
    wire _1763;
    wire _1764;
    wire _1766;
    wire _1774;
    wire _1924;
    wire _1743;
    wire _1925;
    wire _1917;
    wire _5328;
    wire _2130;
    wire _5160;
    wire _5161;
    wire _5157;
    wire _5158;
    wire _5162;
    wire _5164;
    wire _1436;
    wire [11:0] _5115;
    wire [11:0] _5116;
    wire [11:0] _5117;
    wire [11:0] _5118;
    wire [11:0] _5104;
    wire [11:0] _5105;
    wire [11:0] _5119;
    wire [11:0] _207;
    reg [11:0] _5099;
    wire [11:0] _5123;
    wire [11:0] _5124;
    wire [7:0] _5100;
    wire [15:0] _5101;
    wire [11:0] _5102;
    wire [11:0] _5120;
    wire [11:0] _5121;
    wire [11:0] _5122;
    wire [11:0] _5125;
    wire [11:0] _208;
    reg [11:0] _1423;
    wire [12:0] _1424;
    wire _1430;
    wire _1431;
    wire _5131;
    wire _5132;
    wire _5127;
    wire _5129;
    wire _5133;
    wire _209;
    reg _1420;
    wire _5137;
    wire _210;
    reg _5136;
    wire _5138;
    wire _5139;
    wire _211;
    reg _2497;
    wire _5140;
    wire _212;
    wire _1432;
    wire _1433;
    wire _1434;
    wire _5144;
    wire _5145;
    wire _5142;
    wire _5146;
    wire _213;
    reg _5112;
    wire _5113;
    wire _5108;
    wire _5106;
    wire _5109;
    wire _5114;
    wire _5153;
    wire _5154;
    wire _1409;
    wire _1410;
    wire _5149;
    wire _5095;
    wire _5091;
    wire _5092;
    wire _5093;
    wire _5096;
    wire _5151;
    wire _5155;
    wire _214;
    reg _1417;
    wire _1435;
    wire _1437;
    wire _5166;
    wire _5168;
    wire _215;
    reg _2167;
    wire _2162;
    wire _2163;
    wire _2159;
    wire _2160;
    wire _2161;
    wire _2164;
    wire f_pkt_gh;
    wire _5308;
    wire _5306;
    wire _5300;
    wire _2154;
    wire _2155;
    wire _1712;
    wire _1713;
    wire [12:0] _1707;
    wire _5176;
    wire _5177;
    wire [4:0] _5172;
    wire _5174;
    wire _5169;
    wire _5171;
    wire _5175;
    wire _5178;
    wire [7:0] _5179;
    wire [7:0] _5180;
    wire [7:0] _216;
    reg [7:0] _1703;
    wire _5188;
    wire _5189;
    wire [4:0] _5184;
    wire _5186;
    wire _5181;
    wire _5183;
    wire _5187;
    wire _5190;
    wire [7:0] _5191;
    wire [7:0] _5192;
    wire [7:0] _217;
    reg [7:0] _1700;
    wire [15:0] _1704;
    wire [11:0] _1705;
    wire [12:0] _1706;
    wire [12:0] f_pkt_addr1;
    wire _1709;
    wire _1710;
    wire _5200;
    wire _5201;
    wire [4:0] _5196;
    wire _5198;
    wire _5193;
    wire _5195;
    wire _5199;
    wire _5202;
    wire [7:0] _5203;
    wire [7:0] _5204;
    wire [7:0] _218;
    reg [7:0] _1694;
    wire [15:0] _1695;
    wire [11:0] _1696;
    wire [11:0] _5218;
    wire [11:0] _5215;
    wire _5213;
    wire [11:0] _5216;
    wire _1685;
    wire f_pkt_wr1;
    wire _5206;
    wire _5208;
    wire _5210;
    wire _219;
    reg f_pkt_wv1;
    wire _1664;
    wire _1687;
    wire _1659;
    wire _1653;
    wire [2:0] _1647;
    wire _1642;
    wire g_tx_bit_0;
    wire _1643;
    wire _1644;
    wire _1645;
    wire [2:0] _1648;
    wire _1650;
    wire _1651;
    wire _1613;
    wire _1652;
    wire _1654;
    reg _1657;
    wire _1609;
    wire _1610;
    wire _1658;
    wire f_pkt_push1;
    wire _1688;
    wire f_pkt_acc1;
    wire [11:0] _5219;
    wire [11:0] _5221;
    wire [11:0] _220;
    reg [11:0] _1691;
    wire _1697;
    wire _1711;
    wire _1714;
    wire _5228;
    wire _5230;
    wire _5232;
    wire _221;
    reg _2150;
    wire _2151;
    wire _2146;
    wire _5234;
    wire _5236;
    wire _222;
    reg _2139;
    wire _2135;
    wire _2136;
    wire _2140;
    wire _2142;
    wire _2147;
    wire _2152;
    wire f_pkt_tx_req1;
    wire _2156;
    wire _1987;
    wire _1988;
    wire [12:0] _1982;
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
    wire [7:0] _223;
    reg [7:0] _1978;
    wire _5256;
    wire _5257;
    wire [4:0] _5252;
    wire _5254;
    wire _5249;
    wire _5251;
    wire _5255;
    wire _5258;
    wire [7:0] _5259;
    wire [7:0] _5260;
    wire [7:0] _224;
    reg [7:0] _1975;
    wire [15:0] _1979;
    wire [11:0] _1980;
    wire [12:0] _1981;
    wire [12:0] f_pkt_addr0;
    wire _1984;
    wire _1985;
    wire _5268;
    wire _5269;
    wire [4:0] _5264;
    wire _5266;
    wire _5261;
    wire _5263;
    wire _5267;
    wire _5270;
    wire [7:0] _5271;
    wire [7:0] _5272;
    wire [7:0] _225;
    reg [7:0] _1969;
    wire [15:0] _1970;
    wire [11:0] _1971;
    wire [11:0] _5280;
    wire [11:0] _5277;
    wire _5275;
    wire [11:0] _5278;
    wire [11:0] _5281;
    wire [11:0] _5283;
    wire [11:0] _226;
    reg [11:0] _1966;
    wire _1972;
    wire _1986;
    wire _1989;
    wire _2125;
    wire _2120;
    wire _2115;
    wire _5291;
    wire _5293;
    wire _227;
    reg _2113;
    wire _2109;
    wire _2110;
    wire _2114;
    wire _2116;
    wire _2121;
    wire _2126;
    wire f_pkt_tx_req0;
    wire _2132;
    wire _2133;
    wire _2134;
    wire f_pkt_g1;
    wire [1:0] _5296;
    wire [1:0] _5298;
    wire [1:0] _228;
    reg [1:0] _1683;
    wire _1960;
    wire _1679;
    wire f_rmw_go;
    wire f_pkt_wr0;
    wire _1958;
    wire _1962;
    wire _1953;
    wire f_pkt_push0;
    wire _1963;
    wire f_pkt_acc0;
    wire _5302;
    wire _5304;
    wire _229;
    reg f_pkt_wv0;
    wire _2128;
    wire _2129;
    wire _5305;
    wire _5307;
    wire _5309;
    wire _5311;
    wire _230;
    reg _1667;
    wire _2107;
    wire _1669;
    wire f_fetch_rd;
    wire _1671;
    wire _1678;
    wire _2106;
    wire _2108;
    wire f_pkt_g0;
    wire _5312;
    wire _5314;
    wire _5316;
    wire _231;
    reg _2124;
    wire _5321;
    wire _5317;
    wire _5318;
    wire _5319;
    wire _5323;
    wire _5274;
    wire _5325;
    wire _5287;
    wire _5285;
    wire _5288;
    wire _5289;
    wire _5327;
    wire _232;
    reg _2119;
    wire _5329;
    wire _233;
    wire _1912;
    wire _5337;
    wire _5338;
    wire [4:0] _5333;
    wire _5335;
    wire _5330;
    wire _5332;
    wire _5336;
    wire _5339;
    wire [7:0] _5340;
    wire [7:0] _5341;
    wire [7:0] _234;
    reg [7:0] _1910;
    wire _1911;
    wire _1913;
    wire _1768;
    wire _1914;
    wire _1915;
    wire _1916;
    wire _1918;
    wire _1926;
    wire _3294;
    wire _3300;
    wire _3304;
    wire _3321;
    wire _3286;
    wire _3284;
    wire _3287;
    wire _5342;
    wire _5343;
    wire _235;
    wire _5345;
    wire [4:0] _5348;
    wire [4:0] _236;
    reg [4:0] _4031;
    reg [7:0] _4236;
    wire _4291;
    wire _4292;
    wire [7:0] _4293;
    wire _237;
    wire _3313;
    wire _3311;
    wire _3312;
    wire _3314;
    wire [7:0] _4295;
    wire [6:0] _1731;
    wire [7:0] _1732;
    wire [6:0] _1723;
    wire [7:0] _1730;
    wire [7:0] _1733;
    wire [7:0] _5353;
    wire [7:0] _5354;
    wire [7:0] _5355;
    wire [7:0] _5356;
    wire [7:0] _5349;
    wire [7:0] _5350;
    wire [7:0] _5351;
    wire [7:0] _5352;
    wire [7:0] _5357;
    wire [7:0] _238;
    reg [7:0] g_byte_0;
    wire [7:0] _4296;
    wire _4297;
    wire [7:0] _4305;
    wire _1722;
    wire [7:0] _4306;
    wire _4307;
    wire [2:0] _5365;
    wire [5:0] _1600;
    wire [5:0] _1596;
    wire _1601;
    wire _1602;
    wire [9:0] _1592;
    wire _1594;
    wire _1595;
    wire _1603;
    wire _1604;
    wire [2:0] _5366;
    wire [2:0] _5367;
    wire [2:0] _5368;
    wire [2:0] _5369;
    wire [2:0] _5359;
    wire [2:0] _5360;
    wire [2:0] _5361;
    wire [2:0] _5362;
    wire [2:0] _5363;
    wire [2:0] _5370;
    wire [2:0] _5372;
    wire [2:0] _239;
    reg [2:0] g_bitpos_0;
    reg _4315;
    wire _3804;
    wire _5383;
    wire _5384;
    wire [4:0] _5379;
    wire _5381;
    wire _5376;
    wire _5378;
    wire _5382;
    wire _5385;
    wire [7:0] _5386;
    wire [7:0] _5387;
    wire [7:0] _240;
    reg [7:0] _5375;
    wire _5398;
    wire _5399;
    wire [4:0] _5394;
    wire _5396;
    wire _5391;
    wire _5393;
    wire _5397;
    wire _5400;
    wire [7:0] _5401;
    wire [7:0] _5402;
    wire [7:0] _241;
    reg [7:0] _5390;
    wire _5413;
    wire _5414;
    wire [4:0] _5409;
    wire _5411;
    wire _5406;
    wire _5408;
    wire _5412;
    wire _5415;
    wire [7:0] _5416;
    wire [7:0] _5417;
    wire [7:0] _242;
    reg [7:0] _5405;
    wire _5428;
    wire _5429;
    wire [4:0] _5424;
    wire _5426;
    wire _5421;
    wire _5423;
    wire _5427;
    wire _5430;
    wire [7:0] _5431;
    wire [7:0] _5432;
    wire [7:0] _243;
    reg [7:0] _5420;
    wire [31:0] _5593;
    wire [30:0] _5586;
    wire [31:0] _5588;
    wire _5579;
    wire _5580;
    wire [31:0] _5582;
    wire [30:0] _5576;
    wire [31:0] _5578;
    wire [31:0] _5583;
    wire _5440;
    wire _5441;
    wire [4:0] _5436;
    wire _5438;
    wire _5433;
    wire _5435;
    wire _5439;
    wire _5442;
    wire [7:0] _5443;
    wire [7:0] _5444;
    wire [7:0] _244;
    reg [7:0] _4477;
    wire [5:0] _4478;
    wire [5:0] _5572;
    wire _5573;
    wire _5574;
    wire [9:0] _5567;
    wire _5569;
    wire _5570;
    wire _5452;
    wire _5453;
    wire [4:0] _5448;
    wire _5450;
    wire _5445;
    wire _5447;
    wire _5451;
    wire _5454;
    wire [7:0] _5455;
    wire [7:0] _5456;
    wire [7:0] _245;
    reg [7:0] _1599;
    wire _3710;
    wire _5566;
    wire _5571;
    wire _5575;
    wire [31:0] _5584;
    wire _1570;
    wire _1591;
    wire [31:0] _5585;
    wire _5467;
    wire _5468;
    wire [4:0] _5463;
    wire _5465;
    wire _5460;
    wire _5462;
    wire _5466;
    wire _5469;
    wire [7:0] _5470;
    wire [7:0] _5471;
    wire [7:0] _246;
    reg [7:0] _5459;
    wire [5:0] _5486;
    wire [5:0] _5481;
    wire [5:0] _5482;
    wire [5:0] _5483;
    wire [5:0] _5484;
    wire [5:0] _5475;
    wire [5:0] _5476;
    wire [5:0] _5477;
    wire [5:0] _5478;
    wire [5:0] _5479;
    wire [5:0] _5485;
    wire [5:0] _5487;
    wire [5:0] _5489;
    wire [5:0] _247;
    reg [5:0] g_left_0;
    wire _1638;
    wire _1639;
    wire _3797;
    wire _3796;
    wire _3798;
    wire _3799;
    wire [31:0] _5589;
    wire _1569;
    wire [31:0] _5590;
    wire [31:0] _5591;
    wire _5500;
    wire _5501;
    wire [4:0] _5496;
    wire _5498;
    wire _5493;
    wire _5495;
    wire _5499;
    wire _5502;
    wire [7:0] _5503;
    wire [7:0] _5504;
    wire [7:0] _248;
    reg [7:0] _5492;
    wire _5515;
    wire _5516;
    wire [4:0] _5511;
    wire _5513;
    wire _5508;
    wire _5510;
    wire _5514;
    wire _5517;
    wire [7:0] _5518;
    wire [7:0] _5519;
    wire [7:0] _249;
    reg [7:0] _5507;
    wire _5530;
    wire _5531;
    wire [4:0] _5526;
    wire _5528;
    wire _5523;
    wire _5525;
    wire _5529;
    wire _5532;
    wire [7:0] _5533;
    wire [7:0] _5534;
    wire [7:0] _250;
    reg [7:0] _5522;
    wire _5545;
    wire _5546;
    wire [4:0] _5541;
    wire _5543;
    wire _5538;
    wire _5540;
    wire _5544;
    wire _5547;
    wire [7:0] _5548;
    wire [7:0] _5549;
    wire [7:0] _251;
    reg [7:0] _5537;
    wire [31:0] _5559;
    wire _5556;
    wire _5557;
    wire [31:0] _5560;
    wire [30:0] _5553;
    wire [31:0] _5555;
    wire [31:0] _5561;
    wire [30:0] _5550;
    wire [31:0] _5552;
    wire [31:0] _5562;
    wire [31:0] _5563;
    wire [31:0] _5564;
    wire [31:0] _5565;
    wire [31:0] _5592;
    wire [31:0] _5594;
    wire [31:0] _5596;
    wire [31:0] _252;
    reg [31:0] g_crc_0;
    wire _3803;
    wire _3805;
    wire _4316;
    wire _4317;
    wire _5597;
    wire _5598;
    wire _5600;
    wire _5602;
    wire _253;
    reg g_last_0;
    wire _3419;
    wire _3416;
    wire _3420;
    wire _5604;
    wire _5605;
    wire _5606;
    wire _5608;
    wire _254;
    reg g_prev_0;
    wire _1728;
    wire _1725;
    wire _1729;
    wire _3421;
    wire _3422;
    wire _3423;
    wire [15:0] _5619;
    wire [15:0] _5610;
    wire [15:0] _5611;
    wire [15:0] _5612;
    wire [15:0] _5613;
    wire [15:0] _5614;
    wire [15:0] _5620;
    wire [15:0] _5622;
    wire [15:0] _255;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _1633;
    wire _1640;
    wire [2:0] _5639;
    wire [2:0] _5640;
    wire [2:0] _5658;
    wire [2:0] _5660;
    wire [2:0] _256;
    reg [2:0] g_run_0;
    wire _1567;
    wire _5668;
    wire _5669;
    wire [4:0] _5664;
    wire _5666;
    wire _5661;
    wire _5663;
    wire _5667;
    wire _5670;
    wire [7:0] _5671;
    wire [7:0] _5672;
    wire [7:0] _257;
    reg [7:0] _1558;
    wire [1:0] _1559;
    wire _1561;
    wire _1562;
    wire _1568;
    wire _3305;
    wire _3306;
    wire _3309;
    wire _1551;
    wire _1552;
    reg _1548;
    wire _1549;
    wire _1541;
    wire _1540;
    wire _1539;
    wire _1538;
    wire _1537;
    wire _1536;
    wire _1535;
    wire _1534;
    wire [2:0] _1533;
    reg _1542;
    reg _1545;
    wire _1550;
    wire _1532;
    wire _1553;
    wire _5680;
    wire _5681;
    wire [4:0] _5676;
    wire _5678;
    wire _5673;
    wire _5675;
    wire _5679;
    wire _5682;
    wire [7:0] _5683;
    wire [7:0] _5684;
    wire [7:0] _258;
    reg [7:0] _1491;
    wire _5692;
    wire _5693;
    wire [4:0] _5688;
    wire _5690;
    wire _5685;
    wire _5687;
    wire _5691;
    wire _5694;
    wire [7:0] _5695;
    wire [7:0] _5696;
    wire [7:0] _259;
    reg [7:0] _1488;
    wire [15:0] _1492;
    wire [14:0] _1522;
    wire [15:0] _1523;
    reg [15:0] _1526;
    wire _1628;
    wire _1626;
    wire _1629;
    wire _1630;
    wire _1631;
    wire _1623;
    wire _1622;
    wire _1624;
    wire _1632;
    wire _3310;
    wire _3316;
    wire _5697;
    wire _5698;
    wire _5699;
    wire _5703;
    wire _5212;
    wire _5705;
    wire _5225;
    wire _5223;
    wire _5226;
    wire _5227;
    wire _5707;
    wire _260;
    reg _2145;
    wire _5709;
    wire _261;
    wire _1618;
    wire _5717;
    wire _5718;
    wire [4:0] _5713;
    wire _5715;
    wire _5710;
    wire _5712;
    wire _5716;
    wire _5719;
    wire [7:0] _5720;
    wire [7:0] _5721;
    wire [7:0] _262;
    reg [7:0] _1616;
    wire _1617;
    wire _1619;
    wire _1620;
    wire _1621;
    wire _4360;
    wire _681;
    wire _4359;
    wire _4361;
    wire _4362;
    wire _4364;
    wire [15:0] _5731;
    wire [15:0] _5733;
    wire [15:0] _263;
    reg [15:0] _1484;
    wire _1498;
    wire _1499;
    wire _1481;
    wire _1500;
    wire _1517;
    wire _1519;
    wire _1528;
    wire [1:0] _1475;
    wire _1477;
    wire _1478;
    wire _1479;
    wire _1471;
    reg _1468;
    wire _1461;
    wire _1460;
    wire _1459;
    wire _1458;
    wire _1457;
    wire _1456;
    wire _1455;
    wire _1454;
    wire _5741;
    wire _5742;
    wire [4:0] _5737;
    wire _5739;
    wire _5734;
    wire _5736;
    wire _5740;
    wire _5743;
    wire [7:0] _5744;
    wire [7:0] _5745;
    wire [7:0] _264;
    reg [7:0] _1452;
    wire [2:0] _1453;
    reg _1462;
    reg _1465;
    wire _1469;
    wire _1470;
    wire _1472;
    wire _1480;
    wire _1531;
    wire _1449;
    wire _1554;
    wire _5753;
    wire _5754;
    wire [4:0] _5749;
    wire _5751;
    wire _5746;
    wire _5748;
    wire _5752;
    wire _5755;
    wire [7:0] _5756;
    wire [7:0] _5757;
    wire [7:0] _265;
    reg [7:0] _1446;
    wire _1447;
    wire _1443;
    wire _1448;
    wire _1555;
    wire [1:0] _5819;
    wire _1612;
    wire [1:0] _5821;
    wire _5473;
    wire [1:0] _5828;
    wire _3393;
    wire [1:0] _5835;
    wire _3161;
    wire _3162;
    wire [1:0] _5837;
    wire [1:0] _266;
    reg [1:0] g_mode;
    wire _1474;
    wire _2141;
    wire [1:0] _5838;
    wire [1:0] _267;
    wire _5846;
    wire _5847;
    wire [4:0] _5842;
    wire _5844;
    wire _5839;
    wire _5841;
    wire _5845;
    wire _5848;
    wire [7:0] _5849;
    wire _3532;
    wire _3533;
    wire [7:0] _5850;
    wire [7:0] _268;
    reg [7:0] _1740;
    wire _1741;
    wire _3355;
    wire _3356;
    wire _3358;
    wire _3360;
    wire _3364;
    wire _3365;
    wire _3368;
    wire [1:0] _5864;
    wire [1:0] _5916;
    wire _1906;
    wire [1:0] _5918;
    wire _4781;
    wire [1:0] _5925;
    wire _3354;
    wire [1:0] _5932;
    wire [2:0] _2259;
    wire [2:0] _2258;
    wire [2:0] _2257;
    wire [2:0] _2256;
    reg [2:0] _2260;
    wire _2252;
    wire _2251;
    wire _2250;
    wire _2249;
    reg _2253;
    wire _5851;
    wire _5852;
    wire [2:0] _5854;
    wire [2:0] _269;
    wire _3119;
    wire _3120;
    wire [1:0] _5934;
    wire [1:0] _270;
    reg [1:0] g_mode_0;
    wire _1737;
    wire _1742;
    wire _1849;
    wire _1864;
    wire _1885;
    wire _1898;
    wire _1904;
    wire _1952;
    wire _3112;
    wire _4004;
    wire [5:0] _5937;
    wire _5936;
    wire [5:0] _5938;
    wire [5:0] _5939;
    wire [5:0] _271;
    reg [5:0] _1248;
    wire _3113;
    wire _4005;
    wire _272;
    wire _4040;
    wire _4042;
    wire _5940;
    wire [5:0] _5946;
    reg [5:0] _5949;
    wire [5:0] _273;
    wire _650;
    wire [7:0] _5951;
    wire [1:0] _3281;
    wire [1:0] _3279;
    wire [1:0] _3278;
    wire [1:0] _3277;
    wire [1:0] _3276;
    reg [1:0] _3280;
    wire [1:0] _3282;
    reg [7:0] _5963;
    wire [7:0] _5964;
    wire [7:0] _274;
    reg [7:0] _643;
    wire _644;
    wire [7:0] _5975;
    wire [7:0] _5974;
    wire [7:0] _5973;
    wire [1:0] _5970;
    wire [111:0] _766;
    wire [1:0] _5968;
    wire [111:0] _760;
    wire [1:0] _5967;
    wire [1:0] _5966;
    wire [1:0] _5965;
    reg [1:0] _5969;
    wire [1:0] _5971;
    reg [7:0] _5976;
    wire [7:0] _5977;
    wire [7:0] _275;
    reg [7:0] _638;
    wire _640;
    wire [3:0] _871;
    reg _872;
    wire _874;
    wire [15:0] _866;
    wire _868;
    wire [15:0] _857;
    wire [16:0] _858;
    wire [16:0] _859;
    reg [16:0] _862;
    wire _863;
    wire _864;
    wire [15:0] _853;
    wire _855;
    wire [2:0] _598;
    wire [2:0] _5992;
    wire _5988;
    wire _5989;
    wire _5986;
    wire _5990;
    wire [2:0] _5993;
    wire _5983;
    wire _5984;
    wire _5982;
    wire _5985;
    wire [2:0] _5995;
    wire _5979;
    wire [2:0] _5981;
    wire _5978;
    wire [2:0] _5996;
    wire [2:0] _276;
    reg [2:0] _594;
    wire _596;
    wire [2:0] _599;
    wire _589;
    wire _590;
    wire _588;
    wire _591;
    wire [2:0] _601;
    wire _585;
    wire _586;
    wire [2:0] _602;
    wire _837;
    wire [2:0] _839;
    wire [2:0] _577;
    wire [2:0] _6011;
    wire _6007;
    wire _6008;
    wire _6005;
    wire _6009;
    wire [2:0] _6012;
    wire _6002;
    wire _6003;
    wire _6001;
    wire _6004;
    wire [2:0] _6014;
    wire _5998;
    wire [2:0] _6000;
    wire _5997;
    wire [2:0] _6015;
    wire [2:0] _277;
    reg [2:0] _573;
    wire _575;
    wire [2:0] _578;
    wire _568;
    wire _569;
    wire _567;
    wire _570;
    wire [2:0] _580;
    wire _564;
    wire _565;
    wire [2:0] _581;
    wire _834;
    wire [2:0] _836;
    wire _840;
    wire [2:0] _841;
    wire [2:0] _554;
    wire [2:0] _6030;
    wire _6026;
    wire _6027;
    wire _6024;
    wire _6028;
    wire [2:0] _6031;
    wire _6021;
    wire _6022;
    wire _6020;
    wire _6023;
    wire [2:0] _6033;
    wire _6017;
    wire [2:0] _6019;
    wire _6016;
    wire [2:0] _6034;
    wire [2:0] _278;
    reg [2:0] _550;
    wire _552;
    wire [2:0] _555;
    wire _545;
    wire _546;
    wire _544;
    wire _547;
    wire [2:0] _557;
    wire _541;
    wire _542;
    wire [2:0] _558;
    wire _829;
    wire [2:0] _831;
    wire [2:0] _533;
    wire [2:0] _6049;
    wire _6045;
    wire _6046;
    wire _6043;
    wire _6047;
    wire [2:0] _6050;
    wire _6040;
    wire _6041;
    wire _6039;
    wire _6042;
    wire [2:0] _6052;
    wire _6036;
    wire [2:0] _6038;
    wire _6035;
    wire [2:0] _6053;
    wire [2:0] _279;
    reg [2:0] _529;
    wire _531;
    wire [2:0] _534;
    wire _524;
    wire _525;
    wire _523;
    wire _526;
    wire [2:0] _536;
    wire _520;
    wire _521;
    wire [2:0] _537;
    wire _826;
    wire [2:0] _828;
    wire _832;
    wire [2:0] _833;
    wire _842;
    wire [2:0] _843;
    wire [2:0] _508;
    wire [2:0] _6068;
    wire _6064;
    wire _6065;
    wire _6062;
    wire _6066;
    wire [2:0] _6069;
    wire _6059;
    wire _6060;
    wire _6058;
    wire _6061;
    wire [2:0] _6071;
    wire _6055;
    wire [2:0] _6057;
    wire _6054;
    wire [2:0] _6072;
    wire [2:0] _280;
    reg [2:0] _504;
    wire _506;
    wire [2:0] _509;
    wire _499;
    wire _500;
    wire _498;
    wire _501;
    wire [2:0] _511;
    wire _495;
    wire _496;
    wire [2:0] _512;
    wire _819;
    wire [2:0] _821;
    wire [2:0] _487;
    wire [2:0] _6087;
    wire _6083;
    wire _6084;
    wire _6081;
    wire _6085;
    wire [2:0] _6088;
    wire _6078;
    wire _6079;
    wire _6077;
    wire _6080;
    wire [2:0] _6090;
    wire _6074;
    wire [2:0] _6076;
    wire _6073;
    wire [2:0] _6091;
    wire [2:0] _281;
    reg [2:0] _483;
    wire _485;
    wire [2:0] _488;
    wire _478;
    wire _479;
    wire _477;
    wire _480;
    wire [2:0] _490;
    wire _474;
    wire _475;
    wire [2:0] _491;
    wire _816;
    wire [2:0] _818;
    wire _822;
    wire [2:0] _823;
    wire [2:0] _464;
    wire [2:0] _6106;
    wire _6102;
    wire _6103;
    wire _6100;
    wire _6104;
    wire [2:0] _6107;
    wire _6097;
    wire _6098;
    wire _6096;
    wire _6099;
    wire [2:0] _6109;
    wire _6093;
    wire [2:0] _6095;
    wire _6092;
    wire [2:0] _6110;
    wire [2:0] _282;
    reg [2:0] _460;
    wire _462;
    wire [2:0] _465;
    wire _455;
    wire _456;
    wire _454;
    wire _457;
    wire [2:0] _467;
    wire _451;
    wire _452;
    wire [2:0] _468;
    wire _811;
    wire [2:0] _813;
    wire [2:0] _443;
    wire [2:0] _6125;
    wire _6121;
    wire _6122;
    wire _6119;
    wire _6123;
    wire [2:0] _6126;
    wire _6116;
    wire _6117;
    wire _6115;
    wire _6118;
    wire [2:0] _6128;
    wire _6112;
    wire [2:0] _6114;
    wire _6111;
    wire [2:0] _6129;
    wire [2:0] _283;
    reg [2:0] _439;
    wire _441;
    wire [2:0] _444;
    wire _434;
    wire _435;
    wire _433;
    wire _436;
    wire [2:0] _446;
    wire _430;
    wire _431;
    wire [2:0] _447;
    wire [7:0] _807;
    wire _808;
    wire [2:0] _810;
    wire _814;
    wire [2:0] _815;
    wire _824;
    wire [2:0] _825;
    wire _844;
    wire [2:0] _845;
    wire [16:0] _846;
    wire _6132;
    wire [127:0] _6133;
    wire _6130;
    wire [127:0] _6134;
    wire [127:0] _284;
    reg [127:0] _352;
    wire _419;
    wire _420;
    wire [127:0] _421;
    wire _6137;
    wire [127:0] _6138;
    wire _6135;
    wire [127:0] _6139;
    wire [127:0] _285;
    reg [127:0] _349;
    wire _415;
    wire _416;
    wire [127:0] _417;
    wire _6142;
    wire [127:0] _6143;
    wire _6140;
    wire [127:0] _6144;
    wire [127:0] _286;
    reg [127:0] _346;
    wire _411;
    wire _412;
    wire [127:0] _413;
    wire _407;
    wire _408;
    wire [127:0] _409;
    wire [511:0] _422;
    wire [111:0] _803;
    wire [15:0] _804;
    wire [16:0] _805;
    wire [16:0] _847;
    reg [16:0] _850;
    wire [16:0] _802;
    wire _851;
    wire _852;
    wire _856;
    wire _865;
    wire [15:0] _6172;
    wire _6168;
    wire _6169;
    wire _6170;
    wire [15:0] _6173;
    wire _6152;
    wire _6153;
    wire [15:0] _6175;
    wire [15:0] _6177;
    wire [15:0] _287;
    reg [15:0] _395;
    wire [15:0] _6189;
    wire _6185;
    wire _6186;
    wire [8:0] _6164;
    wire _6165;
    wire [5:0] _6162;
    wire [5:0] _6161;
    wire _6163;
    wire [8:0] _6156;
    wire [8:0] _6178;
    wire [8:0] _6179;
    wire [8:0] _6181;
    wire [8:0] _288;
    reg [8:0] _6157;
    wire [2:0] _6158;
    wire _6160;
    wire [1:0] _6154;
    reg _6166;
    wire _6187;
    wire [15:0] _6190;
    wire _6182;
    wire _6183;
    wire [15:0] _6192;
    wire [15:0] _6194;
    wire [15:0] _289;
    reg [15:0] _392;
    wire [1:0] _798;
    reg [15:0] _799;
    wire _801;
    wire _869;
    reg [7:0] _377;
    wire [7:0] f_chg_now;
    wire _6196;
    wire [7:0] _6198;
    wire _6195;
    wire [7:0] _6199;
    wire [7:0] _6201;
    wire [7:0] _290;
    reg [7:0] _374;
    wire [7:0] f_changed_all;
    wire [7:0] _792;
    wire _794;
    wire _795;
    wire [7:0] f_chgmask1;
    wire _791;
    wire _796;
    wire [7:0] _785;
    wire [7:0] _783;
    wire [7:0] _292;
    reg [7:0] _358;
    reg [7:0] _361;
    wire [7:0] _784;
    wire [7:0] _786;
    wire _788;
    wire [111:0] _754;
    wire f_valid1;
    wire _789;
    wire _797;
    wire _870;
    wire _875;
    wire _914;
    wire _915;
    wire _919;
    wire f_fire1;
    wire [1:0] _1063;
    wire [1:0] f_winner;
    reg [2:0] _6149;
    wire [2:0] _6151;
    wire _6202;
    wire _2220;
    wire f_in_fetch;
    wire _2221;
    wire _2222;
    wire _6203;
    wire [15:0] _6212;
    wire [15:0] _6214;
    wire [15:0] _293;
    reg [15:0] _389;
    wire [1:0] _2431;
    reg [15:0] _2432;
    wire [15:0] _2430;
    wire _2433;
    wire [63:0] _749;
    wire _2428;
    wire _2426;
    wire _2427;
    wire _2429;
    wire _2434;
    wire _2439;
    wire _2461;
    wire f_viol_now;
    wire [2:0] _6220;
    wire [2:0] _6223;
    wire _6216;
    wire [2:0] _6224;
    wire _6215;
    wire [2:0] _6227;
    wire [2:0] _6229;
    wire [2:0] _294;
    reg [2:0] f_beat;
    wire _6232;
    wire [127:0] _6233;
    wire _6230;
    wire [127:0] _6234;
    wire [127:0] _295;
    reg [127:0] _343;
    wire [511:0] _353;
    wire [111:0] _354;
    wire f_valid0;
    wire _368;
    wire _385;
    wire _634;
    wire _694;
    wire _738;
    wire f_in_eval;
    wire _739;
    wire _748;
    wire f_fire0;
    wire _1149;
    wire _1150;
    wire _1245;
    wire [1:0] _6498;
    wire _6483;
    wire [1:0] _6485;
    wire _6481;
    wire [1:0] _6499;
    wire _6480;
    wire [1:0] _6502;
    wire _6237;
    wire _6236;
    wire _6238;
    wire _6239;
    wire _296;
    reg _2218;
    wire [1:0] _6504;
    wire [5:0] _6242;
    wire _6241;
    wire [5:0] _6243;
    wire [5:0] _6244;
    wire [5:0] _297;
    reg [5:0] _2211;
    wire [6:0] _2212;
    wire _2213;
    wire [5:0] _6247;
    wire _6246;
    wire [5:0] _6248;
    wire [5:0] _6249;
    wire [5:0] _298;
    reg [5:0] _2206;
    wire gnd;
    wire [6:0] _2207;
    wire _2208;
    wire _2214;
    wire [7:0] _6256;
    wire [7:0] _6257;
    wire [7:0] _299;
    reg [7:0] _6252;
    wire [7:0] _6264;
    wire [7:0] _6265;
    wire [7:0] _300;
    reg [7:0] _6260;
    wire [7:0] _6272;
    wire [7:0] _6273;
    wire [7:0] _301;
    reg [7:0] _6268;
    wire [7:0] _6280;
    wire [7:0] _6281;
    wire [7:0] _302;
    reg [7:0] _6276;
    wire [31:0] _6469;
    wire [31:0] _6467;
    wire [31:0] _6396;
    wire [30:0] _6394;
    wire [31:0] _6395;
    wire [31:0] _6397;
    wire [30:0] _6391;
    wire [31:0] _6392;
    wire [30:0] _6384;
    wire [31:0] _6385;
    wire [31:0] _6387;
    wire [30:0] _6381;
    wire [31:0] _6382;
    wire [30:0] _6374;
    wire [31:0] _6375;
    wire [31:0] _6377;
    wire [30:0] _6371;
    wire [31:0] _6372;
    wire [30:0] _6364;
    wire [31:0] _6365;
    wire [31:0] _6367;
    wire [30:0] _6361;
    wire [31:0] _6362;
    wire [30:0] _6354;
    wire [31:0] _6355;
    wire [31:0] _6357;
    wire [30:0] _6351;
    wire [31:0] _6352;
    wire [30:0] _6344;
    wire [31:0] _6345;
    wire [31:0] _6347;
    wire [30:0] _6341;
    wire [31:0] _6342;
    wire [30:0] _6334;
    wire [31:0] _6335;
    wire [31:0] _6337;
    wire [30:0] _6331;
    wire [31:0] _6332;
    wire [30:0] _6324;
    wire [31:0] _6325;
    wire [31:0] _6327;
    wire [30:0] _6321;
    wire [31:0] _6322;
    wire [7:0] _6315;
    wire [7:0] _6314;
    wire [7:0] _6313;
    wire [7:0] _6312;
    wire [7:0] _6311;
    wire [7:0] _6310;
    wire [7:0] _6309;
    wire [7:0] _6308;
    wire [7:0] _6307;
    wire [7:0] _6306;
    wire [7:0] _6305;
    wire [7:0] _6304;
    wire [7:0] _6303;
    wire [7:0] _6302;
    wire [7:0] _6301;
    wire [127:0] _304;
    wire [7:0] _6300;
    wire [12:0] _6297;
    wire [12:0] _6298;
    wire [3:0] _6299;
    reg [7:0] _6316;
    wire [31:0] _6317;
    wire _6294;
    wire _6295;
    wire [31:0] _6399;
    wire [31:0] _6292;
    wire [31:0] _6400;
    wire [31:0] _305;
    reg [31:0] _6290;
    wire [31:0] _6318;
    wire _6319;
    wire [31:0] _6328;
    wire _6329;
    wire [31:0] _6338;
    wire _6339;
    wire [31:0] _6348;
    wire _6349;
    wire [31:0] _6358;
    wire _6359;
    wire [31:0] _6368;
    wire _6369;
    wire [31:0] _6378;
    wire _6379;
    wire [31:0] _6388;
    wire _6389;
    wire [31:0] _6398;
    wire [31:0] _6468;
    wire f_sw_match;
    wire _6471;
    wire _6473;
    wire _1676;
    wire _1675;
    wire f_store_we;
    wire _6461;
    wire _6462;
    wire _6464;
    wire _6466;
    wire [6:0] _1426;
    wire _6413;
    wire [6:0] _6407;
    wire [6:0] _6408;
    wire [6:0] _6409;
    wire [6:0] _306;
    reg [6:0] _6403;
    wire _6411;
    wire _6414;
    wire [6:0] _6416;
    wire [6:0] _6417;
    wire [6:0] _307;
    reg [6:0] _1427;
    wire [12:0] _1429;
    wire [12:0] _6421;
    wire [12:0] _6419;
    wire [12:0] _6422;
    wire [12:0] _308;
    reg [12:0] f_sw_cnt;
    wire f_sw_last;
    wire _6457;
    wire [3:0] _6404;
    wire _6406;
    wire _6425;
    wire _6426;
    wire _309;
    reg _3458;
    wire f_spec_we;
    wire [3:0] _6253;
    wire _6255;
    wire _6429;
    wire [3:0] _6261;
    wire _6263;
    wire _6431;
    wire [3:0] _6269;
    wire _6271;
    wire _6433;
    wire [3:0] _6277;
    wire _6279;
    wire _6435;
    wire _3336;
    wire _3333;
    wire _3334;
    wire _3331;
    wire _3332;
    wire _3335;
    wire _3337;
    wire _6436;
    wire _310;
    reg _6451;
    wire [3:0] _2174;
    wire _2176;
    wire _6439;
    wire _1400;
    wire _1401;
    wire _6440;
    wire _311;
    reg _1674;
    wire _6448;
    wire _6452;
    wire _6453;
    wire _6454;
    wire _6459;
    wire _6286;
    wire _6443;
    wire _6442;
    wire _6444;
    wire _6445;
    wire _312;
    reg _6284;
    wire _6285;
    wire _6287;
    wire _6447;
    wire _6460;
    wire _313;
    reg f_sweeping;
    wire _6474;
    wire _314;
    reg f_image_valid;
    wire _6477;
    wire [3:0] _3250;
    wire _6476;
    wire _6478;
    wire _3246;
    wire _3247;
    wire _3243;
    wire _3244;
    wire _3241;
    wire _1297;
    wire _1292;
    wire _1298;
    wire _3242;
    wire _3245;
    wire _3248;
    wire _6479;
    wire _315;
    reg _2199;
    wire _2203;
    wire _2215;
    wire [1:0] _6506;
    wire [1:0] _316;
    reg [1:0] _338;
    wire _1365;
    wire _2421;
    wire _317;
    wire [7:0] _6570;
    wire [3:0] _6567;
    reg [7:0] _6588;
    wire _6566;
    wire [7:0] _6605;
    wire [12:0] _6525;
    wire [15:0] _6527;
    wire [15:0] _6524;
    wire [2:0] _6519;
    wire _6521;
    wire _6518;
    wire _6522;
    wire [15:0] _6528;
    wire [7:0] _6514;
    wire [15:0] _6515;
    wire [7:0] _6511;
    wire [15:0] _6512;
    wire _6510;
    wire [15:0] _6513;
    wire _6508;
    wire [15:0] _6516;
    wire [15:0] _6529;
    wire [15:0] _6530;
    wire [15:0] _318;
    reg [15:0] _1385;
    wire _6565;
    wire [7:0] _6622;
    wire [2:0] _1299;
    reg [7:0] _6646;
    wire _320;
    reg _1311;
    reg _1314;
    wire [6:0] _6531;
    wire [6:0] _6532;
    wire [6:0] _321;
    reg [6:0] _1308;
    wire [7:0] _1315;
    wire _6538;
    wire [7:0] _6539;
    wire [7:0] _6540;
    wire [7:0] _6542;
    wire [7:0] _322;
    reg [7:0] _1295;
    wire _1296;
    wire [1:0] _6547;
    wire _6544;
    wire _6545;
    wire [1:0] _6548;
    wire _1285;
    wire _1286;
    wire [1:0] _6549;
    wire [1:0] _6551;
    wire [1:0] _323;
    reg [1:0] _1289;
    wire _1291;
    wire _6563;
    wire [7:0] _6647;
    wire [6:0] _6560;
    wire [7:0] _6562;
    wire [2:0] _6553;
    wire _1279;
    wire _1275;
    wire _1280;
    wire [2:0] _6554;
    wire [2:0] _6556;
    wire [2:0] _324;
    reg [2:0] _1283;
    wire _3441;
    wire [7:0] _6648;
    reg _1278;
    wire _326;
    reg _1271;
    reg _1274;
    wire _3434;
    wire _3435;
    wire _3436;
    wire [7:0] _6649;
    wire _6535;
    reg _6534;
    wire _6536;
    wire [7:0] _6653;
    wire [7:0] _327;
    reg [7:0] _6559;
    wire _6654;
    wire vdd;
    wire _329;
    wire _331;
    wire _333;
    reg _1265;
    reg _1267;
    wire _1268;
    wire _6655;
    assign _1355 = _51[11:0];
    assign _1352 = _1345 < _1342;
    assign _1353 = _1327 & _1352;
    assign _1354 = _1353 ? _1342 : _1345;
    assign _1356 = _1354 < _1355;
    assign _1357 = _1356 ? _1355 : _1354;
    assign _1358 = _1338 ? _1354 : _1357;
    assign _1344 = 12'b000000000000;
    assign _1142 = 12'b111111111111;
    assign _1139 = _1137[11:0];
    assign _1136 = 13'b0000000000000;
    assign _1133 = 10'b0000000000;
    assign _1134 = { _1133,
                     _1130 };
    assign _1135 = _1126 - _1134;
    assign _1129 = 3'b000;
    always @* begin
        case (f_winner)
        0:
            _1109 <= _708;
        1:
            _1109 <= _884;
        2:
            _1109 <= _1022;
        default:
            _1109 <= _1108;
        endcase
    end
    assign _1 = _1109;
    always @(posedge _331) begin
        if (_329)
            _1130 <= _1129;
        else
            _1130 <= _1;
    end
    assign _1131 = { _1133,
                     _1130 };
    assign _1116 = 13'b1111111111111;
    assign _1115 = _1113[12:0];
    assign _1110 = 16'b0001111111111111;
    assign _1114 = _1110 < _1113;
    assign _1117 = _1114 ? _1116 : _1115;
    assign _2 = _1117;
    always @(posedge _331) begin
        if (_329)
            _1126 <= _1136;
        else
            _1126 <= _2;
    end
    assign _1132 = _1126 < _1131;
    assign _1137 = _1132 ? _1136 : _1135;
    assign _1123 = 13'b0111111111111;
    assign _1138 = _1123 < _1137;
    assign _1141 = _1138 ? _1142 : _1139;
    assign _1121 = 1'b0;
    assign _1118 = 16'b1111111111111111;
    assign _1119 = _1113 == _1118;
    assign _3 = _1119;
    always @(posedge _331) begin
        if (_329)
            _1122 <= _1121;
        else
            _1122 <= _3;
    end
    assign _1143 = _1122 ? _1142 : _1141;
    assign _4 = _1143;
    always @(posedge _331) begin
        if (_329)
            _1345 <= _1344;
        else
            _1345 <= _4;
    end
    assign _1146 = _1113[11:0];
    always @* begin
        case (f_winner)
        0:
            _1112 <= _386;
        1:
            _1112 <= _798;
        2:
            _1112 <= _936;
        default:
            _1112 <= _1111;
        endcase
    end
    always @* begin
        case (_1112)
        0:
            _1113 <= _389;
        1:
            _1113 <= _392;
        2:
            _1113 <= _395;
        default:
            _1113 <= _395;
        endcase
    end
    assign _1144 = 16'b0000111111111111;
    assign _1145 = _1144 < _1113;
    assign _1148 = _1145 ? _1142 : _1146;
    assign _5 = _1148;
    always @(posedge _331) begin
        if (_329)
            _1342 <= _1344;
        else
            _1342 <= _5;
    end
    assign _1346 = _1342 < _1345;
    assign _1347 = _1327 & _1346;
    assign _1348 = _1347 ? _1342 : _1345;
    assign _1339 = _51[23:12];
    assign _1349 = _1339 < _1348;
    assign _1350 = _1349 ? _1339 : _1348;
    assign _1337 = 8'b00000000;
    assign _1338 = _1322 == _1337;
    assign _1351 = _1338 ? _1348 : _1350;
    assign _1335 = 8'b11111111;
    assign _1334 = _1332[7:0];
    assign _1329 = 2'b10;
    assign _1328 = 2'b01;
    assign _1262 = _1258 == _1261;
    assign _1254 = _1250 & _1253;
    assign _1263 = _1254 & _1262;
    assign _6 = _1263;
    always @(posedge _331) begin
        if (_329)
            _1327 <= _1121;
        else
            _1327 <= _6;
    end
    assign _1330 = _1327 ? _1329 : _1328;
    assign _1324 = 7'b0000000;
    assign _1331 = { _1324,
                     _1330 };
    assign _1322 = _51[31:24];
    assign _1323 = { gnd,
                     _1322 };
    assign _1332 = _1323 + _1331;
    assign _1333 = _1332[8:8];
    assign _1336 = _1333 ? _1335 : _1334;
    assign _1359 = { _1336,
                     _1351,
                     _1358 };
    assign _1304 = 32'b00000000000000000000000000000000;
    assign _1316 = _1305[31:8];
    assign _1317 = { _1315,
                     _1316 };
    assign _1318 = _1302 ? _1317 : _1305;
    assign _7 = _1318;
    always @(posedge _331) begin
        if (_329)
            _1305 <= _1304;
        else
            _1305 <= _7;
    end
    assign _1360 = _1321 ? _1359 : _1305;
    assign _1376 = _1321 | f_host_cov_we;
    assign _1374 = ~ f_sweeping;
    assign _1369 = ~ _1253;
    assign _1367 = ~ _1321;
    assign _1366 = _1363 & _1365;
    assign _1368 = _1366 & _1367;
    assign _1370 = _1368 & _1369;
    assign f_host_cov_we = _1370 & _1374;
    assign _1378 = ~ f_host_cov_we;
    assign _1377 = ~ _1321;
    assign _1379 = _1377 & _1378;
    assign _11 = _1261;
    always @(posedge _331) begin
        if (_329)
            _1397 <= _1337;
        else
            _1397 <= _11;
    end
    assign _1389 = _1385[9:2];
    assign _1390 = _1388 ? _1389 : _1382;
    assign _1391 = _1302 ? _1390 : _1382;
    assign _12 = _1391;
    always @(posedge _331) begin
        if (_329)
            _1382 <= _1337;
        else
            _1382 <= _12;
    end
    assign _1392 = _1385[9:2];
    assign _1393 = _1363 ? _1382 : _1392;
    assign _1394 = _1253 ? _1261 : _1393;
    assign _1398 = _1321 ? _1397 : _1394;
    assign _1403 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    assign _1405 = _1404[127:8];
    assign _1406 = { _1315,
                     _1405 };
    assign _1407 = _1401 ? _1406 : _1404;
    assign _14 = _1407;
    always @(posedge _331) begin
        if (_329)
            _1404 <= _1403;
        else
            _1404 <= _14;
    end
    assign _2100 = _304[7:0];
    assign _2098 = 4'b0000;
    assign _2097 = _2020[3:0];
    assign _2099 = _2097 == _2098;
    assign _2101 = _2099 ? _2025 : _2100;
    assign _2095 = _304[15:8];
    assign _2093 = 4'b0001;
    assign _2092 = _2020[3:0];
    assign _2094 = _2092 == _2093;
    assign _2096 = _2094 ? _2025 : _2095;
    assign _2090 = _304[23:16];
    assign _2088 = 4'b0010;
    assign _2087 = _2020[3:0];
    assign _2089 = _2087 == _2088;
    assign _2091 = _2089 ? _2025 : _2090;
    assign _2085 = _304[31:24];
    assign _2083 = 4'b0011;
    assign _2082 = _2020[3:0];
    assign _2084 = _2082 == _2083;
    assign _2086 = _2084 ? _2025 : _2085;
    assign _2080 = _304[39:32];
    assign _2078 = 4'b0100;
    assign _2077 = _2020[3:0];
    assign _2079 = _2077 == _2078;
    assign _2081 = _2079 ? _2025 : _2080;
    assign _2075 = _304[47:40];
    assign _2073 = 4'b0101;
    assign _2072 = _2020[3:0];
    assign _2074 = _2072 == _2073;
    assign _2076 = _2074 ? _2025 : _2075;
    assign _2070 = _304[55:48];
    assign _2068 = 4'b0110;
    assign _2067 = _2020[3:0];
    assign _2069 = _2067 == _2068;
    assign _2071 = _2069 ? _2025 : _2070;
    assign _2065 = _304[63:56];
    assign _2063 = 4'b0111;
    assign _2062 = _2020[3:0];
    assign _2064 = _2062 == _2063;
    assign _2066 = _2064 ? _2025 : _2065;
    assign _2060 = _304[71:64];
    assign _2058 = 4'b1000;
    assign _2057 = _2020[3:0];
    assign _2059 = _2057 == _2058;
    assign _2061 = _2059 ? _2025 : _2060;
    assign _2055 = _304[79:72];
    assign _2053 = 4'b1001;
    assign _2052 = _2020[3:0];
    assign _2054 = _2052 == _2053;
    assign _2056 = _2054 ? _2025 : _2055;
    assign _2050 = _304[87:80];
    assign _2048 = 4'b1010;
    assign _2047 = _2020[3:0];
    assign _2049 = _2047 == _2048;
    assign _2051 = _2049 ? _2025 : _2050;
    assign _2045 = _304[95:88];
    assign _2043 = 4'b1011;
    assign _2042 = _2020[3:0];
    assign _2044 = _2042 == _2043;
    assign _2046 = _2044 ? _2025 : _2045;
    assign _2040 = _304[103:96];
    assign _2038 = 4'b1100;
    assign _2037 = _2020[3:0];
    assign _2039 = _2037 == _2038;
    assign _2041 = _2039 ? _2025 : _2040;
    assign _2035 = _304[111:104];
    assign _2033 = 4'b1101;
    assign _2032 = _2020[3:0];
    assign _2034 = _2032 == _2033;
    assign _2036 = _2034 ? _2025 : _2035;
    assign _2030 = _304[119:112];
    assign _2028 = 4'b1110;
    assign _2027 = _2020[3:0];
    assign _2029 = _2027 == _2028;
    assign _2031 = _2029 ? _2025 : _2030;
    assign _1414 = _1410 ? _1315 : _1413;
    assign _15 = _1414;
    always @(posedge _331) begin
        if (_329)
            _1413 <= _1337;
        else
            _1413 <= _15;
    end
    assign _1441 = _1437 ? _1413 : _1440;
    assign _16 = _1441;
    always @(posedge _331) begin
        if (_329)
            _1440 <= _1337;
        else
            _1440 <= _16;
    end
    assign _1735 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _17 = _1735;
    always @(posedge _331) begin
        if (_329)
            f_pkt_wd1 <= _1337;
        else
            f_pkt_wd1 <= _17;
    end
    assign _2010 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _18 = _2010;
    always @(posedge _331) begin
        if (_329)
            f_pkt_wd0 <= _1337;
        else
            f_pkt_wd0 <= _18;
    end
    always @* begin
        case (_1683)
        0:
            _2025 <= f_pkt_wd0;
        1:
            _2025 <= f_pkt_wd1;
        2:
            _2025 <= _1440;
        default:
            _2025 <= _1440;
        endcase
    end
    assign _2024 = _304[127:120];
    assign _2022 = 4'b1111;
    assign _2021 = _2020[3:0];
    assign _2023 = _2021 == _2022;
    assign _2026 = _2023 ? _2025 : _2024;
    assign _2102 = { _2026,
                     _2031,
                     _2036,
                     _2041,
                     _2046,
                     _2051,
                     _2056,
                     _2061,
                     _2066,
                     _2071,
                     _2076,
                     _2081,
                     _2086,
                     _2091,
                     _2096,
                     _2101 };
    assign _2103 = f_store_we ? _1404 : _2102;
    assign _2104 = f_store_we | f_rmw_go;
    assign _2158 = f_pkt_g0 | f_pkt_g1;
    assign _2169 = _2158 | f_pkt_gh;
    assign _2105 = f_fetch_rd | f_sweeping;
    assign _2170 = _2105 | _2169;
    assign _2194 = f_beat[1:0];
    assign _2195 = { _1257,
                     _2194 };
    assign _2192 = f_sw_cnt[11:4];
    assign _2177 = _1385[11:4];
    assign _2178 = _2176 ? _2177 : _2173;
    assign _2179 = _1401 ? _2178 : _2173;
    assign _22 = _2179;
    always @(posedge _331) begin
        if (_329)
            _2173 <= _1337;
        else
            _2173 <= _22;
    end
    assign _2187 = _2186[11:4];
    assign _2188 = f_store_we ? _2173 : _2187;
    assign _2193 = f_sweeping ? _2192 : _2188;
    assign _2196 = f_fetch_rd ? _2195 : _2193;
    assign _2380 = _2289 & _2379;
    assign _2381 = ~ _2380;
    assign _2244 = _749[23:16];
    assign _2242 = _766[86:79];
    assign _2241 = _760[86:79];
    assign _2240 = _754[86:79];
    assign _2239 = _354[86:79];
    always @* begin
        case (f_winner)
        0:
            _2243 <= _2239;
        1:
            _2243 <= _2240;
        2:
            _2243 <= _2241;
        default:
            _2243 <= _2242;
        endcase
    end
    assign _2245 = _2221 ? _2244 : _2243;
    assign _2246 = _2245 & _2236;
    assign _2237 = ~ _2236;
    assign _2238 = f_poe & _2237;
    assign _2247 = _2238 | _2246;
    assign _2281 = _2247 | _2280;
    assign _2282 = _2226 ? _2281 : f_poe;
    assign _2284 = _2218 ? _1337 : _2282;
    assign _2286 = _2215 ? _1337 : _2284;
    assign _24 = _2286;
    always @(posedge _331) begin
        if (_329)
            f_poe <= _1337;
        else
            f_poe <= _24;
    end
    assign _2382 = f_poe & _2381;
    assign _2407 = ~ _2289;
    assign _2377 = f_lane1_out & _2371;
    assign _2376 = ~ f_lane1_out;
    assign _2374 = ~ f_lane0_out;
    assign _2375 = _2374 & _2371;
    assign _2373 = f_lane0_out & _2371;
    assign _2372 = ~ f_lane0_out;
    assign _2371 = f_pout[0:0];
    assign _2370 = _2299[2:0];
    always @* begin
        case (_2370)
        0:
            _2378 <= _2371;
        1:
            _2378 <= f_lane0_out;
        2:
            _2378 <= _2372;
        3:
            _2378 <= _2373;
        4:
            _2378 <= _2375;
        5:
            _2378 <= f_lane1_out;
        6:
            _2378 <= _2376;
        default:
            _2378 <= _2377;
        endcase
    end
    assign _2368 = f_lane1_out & _2362;
    assign _2367 = ~ f_lane1_out;
    assign _2365 = ~ f_lane0_out;
    assign _2366 = _2365 & _2362;
    assign _2364 = f_lane0_out & _2362;
    assign _2363 = ~ f_lane0_out;
    assign _2362 = f_pout[1:1];
    assign _2361 = _2299[5:3];
    always @* begin
        case (_2361)
        0:
            _2369 <= _2362;
        1:
            _2369 <= f_lane0_out;
        2:
            _2369 <= _2363;
        3:
            _2369 <= _2364;
        4:
            _2369 <= _2366;
        5:
            _2369 <= f_lane1_out;
        6:
            _2369 <= _2367;
        default:
            _2369 <= _2368;
        endcase
    end
    assign _2359 = f_lane1_out & _2353;
    assign _2358 = ~ f_lane1_out;
    assign _2356 = ~ f_lane0_out;
    assign _2357 = _2356 & _2353;
    assign _2355 = f_lane0_out & _2353;
    assign _2354 = ~ f_lane0_out;
    assign _2353 = f_pout[2:2];
    assign _2352 = _2299[8:6];
    always @* begin
        case (_2352)
        0:
            _2360 <= _2353;
        1:
            _2360 <= f_lane0_out;
        2:
            _2360 <= _2354;
        3:
            _2360 <= _2355;
        4:
            _2360 <= _2357;
        5:
            _2360 <= f_lane1_out;
        6:
            _2360 <= _2358;
        default:
            _2360 <= _2359;
        endcase
    end
    assign _2350 = f_lane1_out & _2344;
    assign _2349 = ~ f_lane1_out;
    assign _2347 = ~ f_lane0_out;
    assign _2348 = _2347 & _2344;
    assign _2346 = f_lane0_out & _2344;
    assign _2345 = ~ f_lane0_out;
    assign _2344 = f_pout[3:3];
    assign _2343 = _2299[11:9];
    always @* begin
        case (_2343)
        0:
            _2351 <= _2344;
        1:
            _2351 <= f_lane0_out;
        2:
            _2351 <= _2345;
        3:
            _2351 <= _2346;
        4:
            _2351 <= _2348;
        5:
            _2351 <= f_lane1_out;
        6:
            _2351 <= _2349;
        default:
            _2351 <= _2350;
        endcase
    end
    assign _2341 = f_lane1_out & _2335;
    assign _2340 = ~ f_lane1_out;
    assign _2338 = ~ f_lane0_out;
    assign _2339 = _2338 & _2335;
    assign _2337 = f_lane0_out & _2335;
    assign _2336 = ~ f_lane0_out;
    assign _2335 = f_pout[4:4];
    assign _2334 = _2299[14:12];
    always @* begin
        case (_2334)
        0:
            _2342 <= _2335;
        1:
            _2342 <= f_lane0_out;
        2:
            _2342 <= _2336;
        3:
            _2342 <= _2337;
        4:
            _2342 <= _2339;
        5:
            _2342 <= f_lane1_out;
        6:
            _2342 <= _2340;
        default:
            _2342 <= _2341;
        endcase
    end
    assign _2332 = f_lane1_out & _2326;
    assign _2331 = ~ f_lane1_out;
    assign _2329 = ~ f_lane0_out;
    assign _2330 = _2329 & _2326;
    assign _2328 = f_lane0_out & _2326;
    assign _2327 = ~ f_lane0_out;
    assign _2326 = f_pout[5:5];
    assign _2325 = _2299[17:15];
    always @* begin
        case (_2325)
        0:
            _2333 <= _2326;
        1:
            _2333 <= f_lane0_out;
        2:
            _2333 <= _2327;
        3:
            _2333 <= _2328;
        4:
            _2333 <= _2330;
        5:
            _2333 <= f_lane1_out;
        6:
            _2333 <= _2331;
        default:
            _2333 <= _2332;
        endcase
    end
    assign _2323 = f_lane1_out & _2317;
    assign _2322 = ~ f_lane1_out;
    assign _2320 = ~ f_lane0_out;
    assign _2321 = _2320 & _2317;
    assign _2319 = f_lane0_out & _2317;
    assign _2318 = ~ f_lane0_out;
    assign _2317 = f_pout[6:6];
    assign _2316 = _2299[20:18];
    always @* begin
        case (_2316)
        0:
            _2324 <= _2317;
        1:
            _2324 <= f_lane0_out;
        2:
            _2324 <= _2318;
        3:
            _2324 <= _2319;
        4:
            _2324 <= _2321;
        5:
            _2324 <= f_lane1_out;
        6:
            _2324 <= _2322;
        default:
            _2324 <= _2323;
        endcase
    end
    assign _2314 = f_lane1_out & _2304;
    assign _2313 = ~ f_lane1_out;
    assign _2309 = ~ f_lane0_out;
    assign _2310 = _2309 & _2304;
    assign _2308 = f_lane0_out & _2304;
    assign _2307 = ~ f_lane0_out;
    assign _2399 = { _2397,
                     _2396 };
    assign _2396 = _643[0:0];
    assign _2397 = { _2396,
                     _2396 };
    assign _2398 = { _2397,
                     _2397 };
    assign _2400 = { _2398,
                     _2399 };
    assign _2401 = { _2400,
                     _2396 };
    assign _2402 = _2401 & _2280;
    assign _2278 = _2274 & _2272;
    assign _2277 = _2274 & _2270;
    assign _2276 = _2274 & _2267;
    assign _2274 = ~ _2261;
    assign _2275 = _2274 & _2264;
    assign _2272 = _2269 & _2266;
    assign _2273 = _2261 & _2272;
    assign _2269 = ~ _2262;
    assign _2270 = _2269 & _2263;
    assign _2271 = _2261 & _2270;
    assign _2266 = ~ _2263;
    assign _2267 = _2262 & _2266;
    assign _2268 = _2261 & _2267;
    assign _2263 = _2260[0:0];
    assign _2262 = _2260[1:1];
    assign _2264 = _2262 & _2263;
    assign _2261 = _2260[2:2];
    assign _2265 = _2261 & _2264;
    assign _2279 = { _2265,
                     _2268,
                     _2271,
                     _2273,
                     _2275,
                     _2276,
                     _2277,
                     _2278 };
    assign _2248 = ~ _2221;
    assign _2254 = _2248 & _2253;
    assign _2280 = _2254 ? _2279 : _1337;
    assign _2394 = ~ _2280;
    assign _2390 = _749[15:8];
    assign _2388 = _766[78:71];
    assign _2387 = _760[78:71];
    assign _2386 = _754[78:71];
    assign _2385 = _354[78:71];
    always @* begin
        case (f_winner)
        0:
            _2389 <= _2385;
        1:
            _2389 <= _2386;
        2:
            _2389 <= _2387;
        default:
            _2389 <= _2388;
        endcase
    end
    assign _2391 = _2221 ? _2390 : _2389;
    assign _2392 = _2391 & _2236;
    assign _2235 = _749[7:0];
    assign _2233 = _766[70:63];
    assign _2232 = _760[70:63];
    assign _2231 = _754[70:63];
    assign _2230 = _354[70:63];
    always @* begin
        case (f_winner)
        0:
            _2234 <= _2230;
        1:
            _2234 <= _2231;
        2:
            _2234 <= _2232;
        default:
            _2234 <= _2233;
        endcase
    end
    assign _2236 = _2221 ? _2235 : _2234;
    assign _2383 = ~ _2236;
    assign _2384 = f_pout & _2383;
    assign _2393 = _2384 | _2392;
    assign _2395 = _2393 & _2394;
    assign _2403 = _2395 | _2402;
    assign _2223 = 2'b00;
    assign _2224 = _697 == _2223;
    assign _2225 = _2224 | _699;
    assign _2226 = _2222 & _2225;
    assign _2404 = _2226 ? _2403 : f_pout;
    assign _2406 = _2215 ? _1337 : _2404;
    assign _26 = _2406;
    always @(posedge _331) begin
        if (_329)
            f_pout <= _1337;
        else
            f_pout <= _26;
    end
    assign _2304 = f_pout[7:7];
    assign _2299 = { _2292,
                     _2295,
                     _2298 };
    assign _2300 = _2299[23:21];
    always @* begin
        case (_2300)
        0:
            _2315 <= _2304;
        1:
            _2315 <= f_lane0_out;
        2:
            _2315 <= _2307;
        3:
            _2315 <= _2308;
        4:
            _2315 <= _2310;
        5:
            _2315 <= f_lane1_out;
        6:
            _2315 <= _2313;
        default:
            _2315 <= _2314;
        endcase
    end
    assign _2379 = { _2315,
                     _2324,
                     _2333,
                     _2342,
                     _2351,
                     _2360,
                     _2369,
                     _2378 };
    assign _2408 = _2379 & _2407;
    always @(posedge _331) begin
        if (_329)
            _2452 <= _2223;
        else
            _2452 <= _2449;
    end
    assign _2459 = { _2452,
                     _2455,
                     _2458 };
    always @(posedge _331) begin
        if (_329)
            _2418 <= _1121;
        else
            _2418 <= _1245;
    end
    assign _2425 = { _2418,
                     _2420,
                     _2421,
                     _2424 };
    always @(posedge _331) begin
        if (_329)
            _2414 <= _2223;
        else
            _2414 <= f_winner;
    end
    assign _2411 = _1257[5:4];
    assign _2415 = { _2411,
                     _2414 };
    assign _2410 = _1257[3:0];
    assign _2409 = _1248[5:4];
    always @* begin
        case (_2409)
        0:
            _2460 <= _2410;
        1:
            _2460 <= _2415;
        2:
            _2460 <= _2425;
        default:
            _2460 <= _2459;
        endcase
    end
    always @(posedge _331) begin
        if (_329)
            _2465 <= _1121;
        else
            _2465 <= f_viol_now;
    end
    assign _6651 = ~ _99;
    assign _6650 = ~ _100;
    assign _6652 = { _317,
                     _111,
                     _109,
                     _101,
                     _6650,
                     _6651,
                     _98,
                     _97 };
    assign _2521 = _2497 ? _2520 : _2500;
    assign _32 = _2521;
    always @(posedge _331) begin
        if (_329)
            _2500 <= _1337;
        else
            _2500 <= _32;
    end
    assign _33 = _2500;
    assign _6645 = _5112 ? _1337 : _33;
    assign _2731 = 5'b11111;
    assign _2732 = _2526 == _2731;
    assign _2733 = _2523 & _2732;
    always @(posedge _331) begin
        if (_329)
            _2734 <= _1337;
        else
            if (_2733)
                _2734 <= _163;
    end
    assign _2725 = 5'b11110;
    assign _2726 = _2526 == _2725;
    assign _2727 = _2523 & _2726;
    always @(posedge _331) begin
        if (_329)
            _2728 <= _1337;
        else
            if (_2727)
                _2728 <= _163;
    end
    assign _2719 = 5'b11101;
    assign _2720 = _2526 == _2719;
    assign _2721 = _2523 & _2720;
    always @(posedge _331) begin
        if (_329)
            _2722 <= _1337;
        else
            if (_2721)
                _2722 <= _163;
    end
    assign _2713 = 5'b11100;
    assign _2714 = _2526 == _2713;
    assign _2715 = _2523 & _2714;
    always @(posedge _331) begin
        if (_329)
            _2716 <= _1337;
        else
            if (_2715)
                _2716 <= _163;
    end
    assign _2707 = 5'b11011;
    assign _2708 = _2526 == _2707;
    assign _2709 = _2523 & _2708;
    always @(posedge _331) begin
        if (_329)
            _2710 <= _1337;
        else
            if (_2709)
                _2710 <= _163;
    end
    assign _2701 = 5'b11010;
    assign _2702 = _2526 == _2701;
    assign _2703 = _2523 & _2702;
    always @(posedge _331) begin
        if (_329)
            _2704 <= _1337;
        else
            if (_2703)
                _2704 <= _163;
    end
    assign _2695 = 5'b11001;
    assign _2696 = _2526 == _2695;
    assign _2697 = _2523 & _2696;
    always @(posedge _331) begin
        if (_329)
            _2698 <= _1337;
        else
            if (_2697)
                _2698 <= _163;
    end
    assign _2689 = 5'b11000;
    assign _2690 = _2526 == _2689;
    assign _2691 = _2523 & _2690;
    always @(posedge _331) begin
        if (_329)
            _2692 <= _1337;
        else
            if (_2691)
                _2692 <= _163;
    end
    assign _2683 = 5'b10111;
    assign _2684 = _2526 == _2683;
    assign _2685 = _2523 & _2684;
    always @(posedge _331) begin
        if (_329)
            _2686 <= _1337;
        else
            if (_2685)
                _2686 <= _163;
    end
    assign _2677 = 5'b10110;
    assign _2678 = _2526 == _2677;
    assign _2679 = _2523 & _2678;
    always @(posedge _331) begin
        if (_329)
            _2680 <= _1337;
        else
            if (_2679)
                _2680 <= _163;
    end
    assign _2671 = 5'b10101;
    assign _2672 = _2526 == _2671;
    assign _2673 = _2523 & _2672;
    always @(posedge _331) begin
        if (_329)
            _2674 <= _1337;
        else
            if (_2673)
                _2674 <= _163;
    end
    assign _2665 = 5'b10100;
    assign _2666 = _2526 == _2665;
    assign _2667 = _2523 & _2666;
    always @(posedge _331) begin
        if (_329)
            _2668 <= _1337;
        else
            if (_2667)
                _2668 <= _163;
    end
    assign _2659 = 5'b10011;
    assign _2660 = _2526 == _2659;
    assign _2661 = _2523 & _2660;
    always @(posedge _331) begin
        if (_329)
            _2662 <= _1337;
        else
            if (_2661)
                _2662 <= _163;
    end
    assign _2653 = 5'b10010;
    assign _2654 = _2526 == _2653;
    assign _2655 = _2523 & _2654;
    always @(posedge _331) begin
        if (_329)
            _2656 <= _1337;
        else
            if (_2655)
                _2656 <= _163;
    end
    assign _2647 = 5'b10001;
    assign _2648 = _2526 == _2647;
    assign _2649 = _2523 & _2648;
    always @(posedge _331) begin
        if (_329)
            _2650 <= _1337;
        else
            if (_2649)
                _2650 <= _163;
    end
    assign _2641 = 5'b10000;
    assign _2642 = _2526 == _2641;
    assign _2643 = _2523 & _2642;
    always @(posedge _331) begin
        if (_329)
            _2644 <= _1337;
        else
            if (_2643)
                _2644 <= _163;
    end
    assign _2635 = 5'b01111;
    assign _2636 = _2526 == _2635;
    assign _2637 = _2523 & _2636;
    always @(posedge _331) begin
        if (_329)
            _2638 <= _1337;
        else
            if (_2637)
                _2638 <= _163;
    end
    assign _2629 = 5'b01110;
    assign _2630 = _2526 == _2629;
    assign _2631 = _2523 & _2630;
    always @(posedge _331) begin
        if (_329)
            _2632 <= _1337;
        else
            if (_2631)
                _2632 <= _163;
    end
    assign _2623 = 5'b01101;
    assign _2624 = _2526 == _2623;
    assign _2625 = _2523 & _2624;
    always @(posedge _331) begin
        if (_329)
            _2626 <= _1337;
        else
            if (_2625)
                _2626 <= _163;
    end
    assign _2617 = 5'b01100;
    assign _2618 = _2526 == _2617;
    assign _2619 = _2523 & _2618;
    always @(posedge _331) begin
        if (_329)
            _2620 <= _1337;
        else
            if (_2619)
                _2620 <= _163;
    end
    assign _2611 = 5'b01011;
    assign _2612 = _2526 == _2611;
    assign _2613 = _2523 & _2612;
    always @(posedge _331) begin
        if (_329)
            _2614 <= _1337;
        else
            if (_2613)
                _2614 <= _163;
    end
    assign _2605 = 5'b01010;
    assign _2606 = _2526 == _2605;
    assign _2607 = _2523 & _2606;
    always @(posedge _331) begin
        if (_329)
            _2608 <= _1337;
        else
            if (_2607)
                _2608 <= _163;
    end
    assign _2599 = 5'b01001;
    assign _2600 = _2526 == _2599;
    assign _2601 = _2523 & _2600;
    always @(posedge _331) begin
        if (_329)
            _2602 <= _1337;
        else
            if (_2601)
                _2602 <= _163;
    end
    assign _2593 = 5'b01000;
    assign _2594 = _2526 == _2593;
    assign _2595 = _2523 & _2594;
    always @(posedge _331) begin
        if (_329)
            _2596 <= _1337;
        else
            if (_2595)
                _2596 <= _163;
    end
    assign _2587 = 5'b00111;
    assign _2588 = _2526 == _2587;
    assign _2589 = _2523 & _2588;
    always @(posedge _331) begin
        if (_329)
            _2590 <= _1337;
        else
            if (_2589)
                _2590 <= _163;
    end
    assign _2581 = 5'b00110;
    assign _2582 = _2526 == _2581;
    assign _2583 = _2523 & _2582;
    always @(posedge _331) begin
        if (_329)
            _2584 <= _1337;
        else
            if (_2583)
                _2584 <= _163;
    end
    assign _2575 = 5'b00101;
    assign _2576 = _2526 == _2575;
    assign _2577 = _2523 & _2576;
    always @(posedge _331) begin
        if (_329)
            _2578 <= _1337;
        else
            if (_2577)
                _2578 <= _163;
    end
    assign _2569 = 5'b00100;
    assign _2570 = _2526 == _2569;
    assign _2571 = _2523 & _2570;
    always @(posedge _331) begin
        if (_329)
            _2572 <= _1337;
        else
            if (_2571)
                _2572 <= _163;
    end
    assign _2563 = 5'b00011;
    assign _2564 = _2526 == _2563;
    assign _2565 = _2523 & _2564;
    always @(posedge _331) begin
        if (_329)
            _2566 <= _1337;
        else
            if (_2565)
                _2566 <= _163;
    end
    assign _2557 = 5'b00010;
    assign _2558 = _2526 == _2557;
    assign _2559 = _2523 & _2558;
    always @(posedge _331) begin
        if (_329)
            _2560 <= _1337;
        else
            if (_2559)
                _2560 <= _163;
    end
    assign _2551 = 5'b00001;
    assign _2552 = _2526 == _2551;
    assign _2553 = _2523 & _2552;
    always @(posedge _331) begin
        if (_329)
            _2554 <= _1337;
        else
            if (_2553)
                _2554 <= _163;
    end
    assign _2545 = 5'b00000;
    assign _2528 = _2526 + _2551;
    assign _2529 = _2523 ? _2528 : _2526;
    assign _34 = _2529;
    always @(posedge _331) begin
        if (_329)
            _2526 <= _2545;
        else
            _2526 <= _34;
    end
    assign _2546 = _2526 == _2545;
    assign _2547 = _2523 & _2546;
    always @(posedge _331) begin
        if (_329)
            _2548 <= _1337;
        else
            if (_2547)
                _2548 <= _163;
    end
    assign _2541 = _2539 + _2551;
    assign _2542 = _2536 ? _2541 : _2539;
    assign _35 = _2542;
    always @(posedge _331) begin
        if (_329)
            _2539 <= _2545;
        else
            _2539 <= _35;
    end
    always @* begin
        case (_2539)
        0:
            _2735 <= _2548;
        1:
            _2735 <= _2554;
        2:
            _2735 <= _2560;
        3:
            _2735 <= _2566;
        4:
            _2735 <= _2572;
        5:
            _2735 <= _2578;
        6:
            _2735 <= _2584;
        7:
            _2735 <= _2590;
        8:
            _2735 <= _2596;
        9:
            _2735 <= _2602;
        10:
            _2735 <= _2608;
        11:
            _2735 <= _2614;
        12:
            _2735 <= _2620;
        13:
            _2735 <= _2626;
        14:
            _2735 <= _2632;
        15:
            _2735 <= _2638;
        16:
            _2735 <= _2644;
        17:
            _2735 <= _2650;
        18:
            _2735 <= _2656;
        19:
            _2735 <= _2662;
        20:
            _2735 <= _2668;
        21:
            _2735 <= _2674;
        22:
            _2735 <= _2680;
        23:
            _2735 <= _2686;
        24:
            _2735 <= _2692;
        25:
            _2735 <= _2698;
        26:
            _2735 <= _2704;
        27:
            _2735 <= _2710;
        28:
            _2735 <= _2716;
        29:
            _2735 <= _2722;
        30:
            _2735 <= _2728;
        default:
            _2735 <= _2734;
        endcase
    end
    assign _36 = _2735;
    assign _6642 = _100 ? _1337 : _36;
    assign _6636 = _49[47:40];
    assign _6635 = _49[39:32];
    assign _6634 = _49[31:24];
    assign _6633 = _49[23:16];
    assign _6632 = _49[15:8];
    assign _3097 = 3'b111;
    assign _3098 = _2742 == _3097;
    assign _3099 = _2739 & _3098;
    assign _3096 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _331) begin
        if (_329)
            _3100 <= _3096;
        else
            if (_3099)
                _3100 <= _47;
    end
    assign _3091 = 3'b110;
    assign _3092 = _2742 == _3091;
    assign _3093 = _2739 & _3092;
    always @(posedge _331) begin
        if (_329)
            _3094 <= _3096;
        else
            if (_3093)
                _3094 <= _47;
    end
    assign _3085 = 3'b101;
    assign _3086 = _2742 == _3085;
    assign _3087 = _2739 & _3086;
    always @(posedge _331) begin
        if (_329)
            _3088 <= _3096;
        else
            if (_3087)
                _3088 <= _47;
    end
    assign _3079 = 3'b100;
    assign _3080 = _2742 == _3079;
    assign _3081 = _2739 & _3080;
    always @(posedge _331) begin
        if (_329)
            _3082 <= _3096;
        else
            if (_3081)
                _3082 <= _47;
    end
    assign _3073 = 3'b011;
    assign _3074 = _2742 == _3073;
    assign _3075 = _2739 & _3074;
    always @(posedge _331) begin
        if (_329)
            _3076 <= _3096;
        else
            if (_3075)
                _3076 <= _47;
    end
    assign _3067 = 3'b010;
    assign _3068 = _2742 == _3067;
    assign _3069 = _2739 & _3068;
    always @(posedge _331) begin
        if (_329)
            _3070 <= _3096;
        else
            if (_3069)
                _3070 <= _47;
    end
    assign _3061 = 3'b001;
    assign _3062 = _2742 == _3061;
    assign _3063 = _2739 & _3062;
    always @(posedge _331) begin
        if (_329)
            _3064 <= _3096;
        else
            if (_3063)
                _3064 <= _47;
    end
    assign _2744 = _2742 + _3061;
    assign _2745 = _2739 ? _2744 : _2742;
    assign _37 = _2745;
    always @(posedge _331) begin
        if (_329)
            _2742 <= _1129;
        else
            _2742 <= _37;
    end
    assign _3056 = _2742 == _1129;
    assign _3057 = _2739 & _3056;
    assign _2447 = { _2439,
                     f_unexp_now };
    assign _2449 = f_amb_now ? _2223 : _2447;
    assign _3036 = _2927 - _3032;
    assign _2753 = 29'b11111111111111111111111111111;
    assign _2752 = 29'b00000000000000000000000000000;
    assign _2755 = 29'b00000000000000000000000000001;
    assign _2756 = ts_hi_m1 + _2755;
    assign _2749 = ts_reg[2:0];
    assign _2751 = _2749 == _3097;
    assign _2757 = _2751 ? _2756 : ts_hi_m1;
    assign _38 = _2757;
    always @(posedge _331) begin
        if (_329)
            ts_hi_m1 <= _2753;
        else
            ts_hi_m1 <= _38;
    end
    assign _3034 = ts_reg[31:3];
    assign _2775 = _2762 + _3061;
    assign _2771 = _2762 == _3097;
    assign _2772 = ~ _2771;
    assign _2769 = _742[0:0];
    assign _2773 = _2769 & _2772;
    assign _2776 = _2773 ? _2775 : _2762;
    assign _2766 = _742[0:0];
    assign _2767 = ~ _2766;
    assign _2764 = _374[0:0];
    assign _2763 = f_chg_now[0:0];
    assign _2765 = _2763 & _2764;
    assign _2768 = _2765 & _2767;
    assign _2778 = _2768 ? _3061 : _2776;
    assign _2759 = _338 == _1328;
    assign _2779 = _2759 ? _2778 : _2762;
    assign _39 = _2779;
    always @(posedge _331) begin
        if (_329)
            _2762 <= _1129;
        else
            _2762 <= _39;
    end
    assign _3025 = _742[0:0];
    assign _3027 = _3025 ? _2762 : _1129;
    assign _2796 = _2783 + _3061;
    assign _2792 = _2783 == _3097;
    assign _2793 = ~ _2792;
    assign _2790 = _742[1:1];
    assign _2794 = _2790 & _2793;
    assign _2797 = _2794 ? _2796 : _2783;
    assign _2787 = _742[1:1];
    assign _2788 = ~ _2787;
    assign _2785 = _374[1:1];
    assign _2784 = f_chg_now[1:1];
    assign _2786 = _2784 & _2785;
    assign _2789 = _2786 & _2788;
    assign _2799 = _2789 ? _3061 : _2797;
    assign _2780 = _338 == _1328;
    assign _2800 = _2780 ? _2799 : _2783;
    assign _40 = _2800;
    always @(posedge _331) begin
        if (_329)
            _2783 <= _1129;
        else
            _2783 <= _40;
    end
    assign _3022 = _742[1:1];
    assign _3024 = _3022 ? _2783 : _1129;
    assign _3028 = _2984 ? _3027 : _3024;
    assign _2817 = _2804 + _3061;
    assign _2813 = _2804 == _3097;
    assign _2814 = ~ _2813;
    assign _2811 = _742[2:2];
    assign _2815 = _2811 & _2814;
    assign _2818 = _2815 ? _2817 : _2804;
    assign _2808 = _742[2:2];
    assign _2809 = ~ _2808;
    assign _2806 = _374[2:2];
    assign _2805 = f_chg_now[2:2];
    assign _2807 = _2805 & _2806;
    assign _2810 = _2807 & _2809;
    assign _2820 = _2810 ? _3061 : _2818;
    assign _2801 = _338 == _1328;
    assign _2821 = _2801 ? _2820 : _2804;
    assign _41 = _2821;
    always @(posedge _331) begin
        if (_329)
            _2804 <= _1129;
        else
            _2804 <= _41;
    end
    assign _3018 = _742[2:2];
    assign _3020 = _3018 ? _2804 : _1129;
    assign _2838 = _2825 + _3061;
    assign _2834 = _2825 == _3097;
    assign _2835 = ~ _2834;
    assign _2832 = _742[3:3];
    assign _2836 = _2832 & _2835;
    assign _2839 = _2836 ? _2838 : _2825;
    assign _2829 = _742[3:3];
    assign _2830 = ~ _2829;
    assign _2827 = _374[3:3];
    assign _2826 = f_chg_now[3:3];
    assign _2828 = _2826 & _2827;
    assign _2831 = _2828 & _2830;
    assign _2841 = _2831 ? _3061 : _2839;
    assign _2822 = _338 == _1328;
    assign _2842 = _2822 ? _2841 : _2825;
    assign _42 = _2842;
    always @(posedge _331) begin
        if (_329)
            _2825 <= _1129;
        else
            _2825 <= _42;
    end
    assign _3015 = _742[3:3];
    assign _3017 = _3015 ? _2825 : _1129;
    assign _3021 = _2987 ? _3020 : _3017;
    assign _3029 = _2986 ? _3028 : _3021;
    assign _2859 = _2846 + _3061;
    assign _2855 = _2846 == _3097;
    assign _2856 = ~ _2855;
    assign _2853 = _742[4:4];
    assign _2857 = _2853 & _2856;
    assign _2860 = _2857 ? _2859 : _2846;
    assign _2850 = _742[4:4];
    assign _2851 = ~ _2850;
    assign _2848 = _374[4:4];
    assign _2847 = f_chg_now[4:4];
    assign _2849 = _2847 & _2848;
    assign _2852 = _2849 & _2851;
    assign _2862 = _2852 ? _3061 : _2860;
    assign _2843 = _338 == _1328;
    assign _2863 = _2843 ? _2862 : _2846;
    assign _43 = _2863;
    always @(posedge _331) begin
        if (_329)
            _2846 <= _1129;
        else
            _2846 <= _43;
    end
    assign _3010 = _742[4:4];
    assign _3012 = _3010 ? _2846 : _1129;
    assign _2880 = _2867 + _3061;
    assign _2876 = _2867 == _3097;
    assign _2877 = ~ _2876;
    assign _2874 = _742[5:5];
    assign _2878 = _2874 & _2877;
    assign _2881 = _2878 ? _2880 : _2867;
    assign _2871 = _742[5:5];
    assign _2872 = ~ _2871;
    assign _2869 = _374[5:5];
    assign _2868 = f_chg_now[5:5];
    assign _2870 = _2868 & _2869;
    assign _2873 = _2870 & _2872;
    assign _2883 = _2873 ? _3061 : _2881;
    assign _2864 = _338 == _1328;
    assign _2884 = _2864 ? _2883 : _2867;
    assign _44 = _2884;
    always @(posedge _331) begin
        if (_329)
            _2867 <= _1129;
        else
            _2867 <= _44;
    end
    assign _3007 = _742[5:5];
    assign _3009 = _3007 ? _2867 : _1129;
    assign _3013 = _2991 ? _3012 : _3009;
    assign _2901 = _2888 + _3061;
    assign _2897 = _2888 == _3097;
    assign _2898 = ~ _2897;
    assign _2895 = _742[6:6];
    assign _2899 = _2895 & _2898;
    assign _2902 = _2899 ? _2901 : _2888;
    assign _2892 = _742[6:6];
    assign _2893 = ~ _2892;
    assign _2890 = _374[6:6];
    assign _2889 = f_chg_now[6:6];
    assign _2891 = _2889 & _2890;
    assign _2894 = _2891 & _2893;
    assign _2904 = _2894 ? _3061 : _2902;
    assign _2885 = _338 == _1328;
    assign _2905 = _2885 ? _2904 : _2888;
    assign _45 = _2905;
    always @(posedge _331) begin
        if (_329)
            _2888 <= _1129;
        else
            _2888 <= _45;
    end
    assign _3003 = _742[6:6];
    assign _3005 = _3003 ? _2888 : _1129;
    assign _2922 = _2909 + _3061;
    assign _2918 = _2909 == _3097;
    assign _2919 = ~ _2918;
    assign _2916 = _742[7:7];
    assign _2920 = _2916 & _2919;
    assign _2923 = _2920 ? _2922 : _2909;
    assign _2913 = _742[7:7];
    assign _2914 = ~ _2913;
    assign _2911 = _374[7:7];
    assign _2910 = f_chg_now[7:7];
    assign _2912 = _2910 & _2911;
    assign _2915 = _2912 & _2914;
    assign _2925 = _2915 ? _3061 : _2923;
    assign _2906 = _338 == _1328;
    assign _2926 = _2906 ? _2925 : _2909;
    assign _46 = _2926;
    always @(posedge _331) begin
        if (_329)
            _2909 <= _1129;
        else
            _2909 <= _46;
    end
    assign _3000 = _742[7:7];
    assign _3002 = _3000 ? _2909 : _1129;
    assign _3006 = _2994 ? _3005 : _3002;
    assign _3014 = _2993 ? _3013 : _3006;
    assign _3030 = _2990 ? _3029 : _3014;
    assign _2995 = _772[7:7];
    assign _2994 = _772[6:6];
    assign _2996 = _2994 | _2995;
    assign _2992 = _772[5:5];
    assign _2991 = _772[4:4];
    assign _2993 = _2991 | _2992;
    assign _2997 = _2993 | _2996;
    assign _2988 = _772[3:3];
    assign _2987 = _772[2:2];
    assign _2989 = _2987 | _2988;
    assign _2985 = _772[1:1];
    assign _2984 = _772[0:0];
    assign _2986 = _2984 | _2985;
    assign _2990 = _2986 | _2989;
    assign _2998 = _2990 | _2997;
    assign _3031 = _2998 ? _3030 : _1129;
    assign _2973 = f_watch[0:0];
    assign _2972 = _374[0:0];
    assign _2974 = _2972 & _2973;
    assign _2976 = _2974 ? _594 : _1129;
    assign _2968 = f_watch[1:1];
    assign _2967 = _374[1:1];
    assign _2969 = _2967 & _2968;
    assign _2971 = _2969 ? _573 : _1129;
    assign _2977 = _2971 < _2976;
    assign _2978 = _2977 ? _2976 : _2971;
    assign _2961 = f_watch[2:2];
    assign _2960 = _374[2:2];
    assign _2962 = _2960 & _2961;
    assign _2964 = _2962 ? _550 : _1129;
    assign _2956 = f_watch[3:3];
    assign _2955 = _374[3:3];
    assign _2957 = _2955 & _2956;
    assign _2959 = _2957 ? _529 : _1129;
    assign _2965 = _2959 < _2964;
    assign _2966 = _2965 ? _2964 : _2959;
    assign _2979 = _2966 < _2978;
    assign _2980 = _2979 ? _2978 : _2966;
    assign _2947 = f_watch[4:4];
    assign _2946 = _374[4:4];
    assign _2948 = _2946 & _2947;
    assign _2950 = _2948 ? _504 : _1129;
    assign _2942 = f_watch[5:5];
    assign _2941 = _374[5:5];
    assign _2943 = _2941 & _2942;
    assign _2945 = _2943 ? _483 : _1129;
    assign _2951 = _2945 < _2950;
    assign _2952 = _2951 ? _2950 : _2945;
    assign _2935 = f_watch[6:6];
    assign _2934 = _374[6:6];
    assign _2936 = _2934 & _2935;
    assign _2938 = _2936 ? _460 : _1129;
    assign _2930 = f_watch[7:7];
    assign _2929 = _374[7:7];
    assign _2931 = _2929 & _2930;
    assign _2933 = _2931 ? _439 : _1129;
    assign _2939 = _2933 < _2938;
    assign _2940 = _2939 ? _2938 : _2933;
    assign _2953 = _2940 < _2952;
    assign _2954 = _2953 ? _2952 : _2940;
    assign _2981 = _2954 < _2980;
    assign _2982 = _2981 ? _2980 : _2954;
    assign _2983 = f_unexp_now ? _2982 : _1129;
    assign _3032 = f_amb_now ? _3031 : _2983;
    assign _2927 = ts_reg[2:0];
    assign _3033 = _2927 < _3032;
    assign _3035 = _3033 ? ts_hi_m1 : _3034;
    assign _3037 = { _3035,
                     _3036 };
    assign _3038 = { _3037,
                     _1257,
                     _2449,
                     _361 };
    always @(posedge _331) begin
        if (_329)
            _3041 <= _3096;
        else
            _3041 <= _3038;
    end
    assign _47 = _3041;
    always @(posedge _331) begin
        if (_329)
            _3058 <= _3096;
        else
            if (_3057)
                _3058 <= _47;
    end
    assign _3051 = _3049 + _3061;
    assign _3052 = _3046 ? _3051 : _3049;
    assign _48 = _3052;
    always @(posedge _331) begin
        if (_329)
            _3049 <= _1129;
        else
            _3049 <= _48;
    end
    always @* begin
        case (_3049)
        0:
            _3101 <= _3058;
        1:
            _3101 <= _3064;
        2:
            _3101 <= _3070;
        3:
            _3101 <= _3076;
        4:
            _3101 <= _3082;
        5:
            _3101 <= _3088;
        6:
            _3101 <= _3094;
        default:
            _3101 <= _3100;
        endcase
    end
    assign _49 = _3101;
    assign _6631 = _49[7:0];
    assign _6630 = _1385[2:0];
    always @* begin
        case (_6630)
        0:
            _6637 <= _6631;
        1:
            _6637 <= _6632;
        2:
            _6637 <= _6633;
        3:
            _6637 <= _6634;
        4:
            _6637 <= _6635;
        default:
            _6637 <= _6636;
        endcase
    end
    assign _6639 = _99 ? _1337 : _6637;
    assign _6628 = _52[31:24];
    assign _6627 = _52[23:16];
    assign _6626 = _52[15:8];
    assign _51 = ram_cov_rdata;
    assign _3102 = ~ f_sweeping;
    assign _3103 = _1365 & _3102;
    assign _3105 = _3103 ? _51 : _1304;
    assign _52 = _3105;
    assign _6625 = _52[7:0];
    assign _6624 = _1385[1:0];
    always @* begin
        case (_6624)
        0:
            _6629 <= _6625;
        1:
            _6629 <= _6626;
        2:
            _6629 <= _6627;
        default:
            _6629 <= _6628;
        endcase
    end
    assign _6618 = _53[23:20];
    assign _6619 = { _2098,
                     _6618 };
    assign _6616 = _53[19:12];
    assign _6614 = _53[11:8];
    assign _6615 = { _2098,
                     _6614 };
    assign _3106 = { _1691,
                     _1966 };
    assign _53 = _3106;
    assign _6612 = _53[7:0];
    assign _6611 = _60[39:32];
    assign _6610 = _60[31:24];
    assign _6609 = _60[23:16];
    assign _6608 = _60[15:8];
    assign _3141 = 8'b00000001;
    assign _3142 = _3136 + _3141;
    assign _3138 = _3136 == _1335;
    assign _3139 = ~ _3138;
    assign _3130 = ~ _1904;
    assign _3127 = _1942 == _1129;
    assign _3128 = ~ _3127;
    assign _3124 = _1737 | _667;
    assign _3121 = ~ _1906;
    assign _3122 = _3120 & _3121;
    assign _3123 = _3122 & _1741;
    assign _3125 = _3123 & _3124;
    assign _3129 = _3125 & _3128;
    assign _3131 = _3129 & _3130;
    assign _3117 = _3112 & _3116;
    assign _3132 = _3117 | _3131;
    assign _3133 = _3132 | _92;
    assign _3140 = _3133 & _3139;
    assign _3143 = _3140 ? _3142 : _3136;
    assign _3145 = _3109 ? _1337 : _3143;
    assign _54 = _3145;
    always @(posedge _331) begin
        if (_329)
            _3136 <= _1337;
        else
            _3136 <= _54;
    end
    assign _3184 = _3178 + _3141;
    assign _3180 = _3178 == _1335;
    assign _3181 = ~ _3180;
    assign _3172 = ~ _1610;
    assign _3169 = _1648 == _1129;
    assign _3170 = ~ _3169;
    assign _3166 = _1443 | _681;
    assign _3163 = ~ _1612;
    assign _3164 = _3162 & _3163;
    assign _3165 = _3164 & _1447;
    assign _3167 = _3165 & _3166;
    assign _3171 = _3167 & _3170;
    assign _3173 = _3171 & _3172;
    assign _3116 = _3113 ? _3115 : _652;
    assign _3158 = _3155 & _3116;
    assign _3159 = _3157 | _3158;
    assign _3174 = _3159 | _3173;
    assign _3175 = _3174 | _91;
    assign _3182 = _3175 & _3181;
    assign _3185 = _3182 ? _3184 : _3178;
    assign _3187 = _3109 ? _1337 : _3185;
    assign _55 = _3187;
    always @(posedge _331) begin
        if (_329)
            _3178 <= _1337;
        else
            _3178 <= _55;
    end
    assign _3223 = _3217 + _3141;
    assign _3219 = _3217 == _1335;
    assign _3220 = ~ _3219;
    assign _3213 = _3210 & _652;
    assign _3214 = _3212 | _3213;
    assign _3221 = _3214 & _3220;
    assign _3224 = _3221 ? _3223 : _3217;
    assign _3226 = _3109 ? _1337 : _3224;
    assign _56 = _3226;
    always @(posedge _331) begin
        if (_329)
            _3217 <= _1337;
        else
            _3217 <= _56;
    end
    assign _3236 = _3230 + _3141;
    assign _3232 = _3230 == _1335;
    assign _3233 = ~ _3232;
    assign _3234 = _3227 & _3233;
    assign _3237 = _3234 ? _3236 : _3230;
    assign _3239 = _3109 ? _1337 : _3237;
    assign _57 = _3239;
    always @(posedge _331) begin
        if (_329)
            _3230 <= _1337;
        else
            _3230 <= _57;
    end
    assign _3268 = _3262 + _3141;
    assign _3264 = _3262 == _1335;
    assign _3265 = ~ _3264;
    assign _3266 = _3259 & _3265;
    assign _3269 = _3266 ? _3268 : _3262;
    assign _3253 = _1315[5:5];
    assign _3252 = _3250 == _2098;
    assign _3254 = _3252 ? _3253 : _1121;
    assign _3255 = _3248 ? _3254 : _1121;
    assign _58 = _3255;
    always @(posedge _331) begin
        if (_329)
            _3109 <= _1121;
        else
            _3109 <= _58;
    end
    assign _3271 = _3109 ? _1337 : _3269;
    assign _59 = _3271;
    always @(posedge _331) begin
        if (_329)
            _3262 <= _1337;
        else
            _3262 <= _59;
    end
    assign _3272 = { _3262,
                     _3230,
                     _3217,
                     _3178,
                     _3136 };
    assign _60 = _3272;
    assign _6607 = _60[7:0];
    assign _6606 = _1385[3:0];
    always @* begin
        case (_6606)
        0:
            _6621 <= _6607;
        1:
            _6621 <= _6608;
        2:
            _6621 <= _6609;
        3:
            _6621 <= _6610;
        4:
            _6621 <= _6611;
        5:
            _6621 <= _6612;
        6:
            _6621 <= _6615;
        7:
            _6621 <= _6616;
        8:
            _6621 <= _6619;
        default:
            _6621 <= _1337;
        endcase
    end
    assign _61 = _1427;
    assign _6602 = { gnd,
                     _61 };
    assign _6601 = { _1129,
                     _2480 };
    assign _6598 = _2468[4:0];
    assign _6596 = _2468[5:5];
    assign _6599 = { _6596,
                     _2223,
                     _6598 };
    assign _6595 = 8'b01000000;
    assign _6594 = 8'b00100000;
    assign _6593 = 8'b00100100;
    assign _6592 = 8'b00000010;
    assign _3326 = 1'b1;
    assign _3288 = _2222 & _3287;
    assign _3322 = _3288 & _3321;
    assign _3327 = _3322 ? _3326 : _3325;
    assign _3329 = _3275 ? _1121 : _3327;
    assign _62 = _3329;
    always @(posedge _331) begin
        if (_329)
            _3325 <= _1121;
        else
            _3325 <= _62;
    end
    assign _63 = _3325;
    assign _64 = f_sweeping;
    assign _65 = f_image_valid;
    assign _6591 = { _65,
                     _64,
                     _63,
                     _2545 };
    assign _3338 = _1385[3:0];
    assign _3340 = _3338 == _2088;
    assign _3341 = _3340 ? _1315 : _2292;
    assign _3342 = _3337 ? _3341 : _2292;
    assign _66 = _3342;
    always @(posedge _331) begin
        if (_329)
            _2292 <= _1337;
        else
            _2292 <= _66;
    end
    assign _3343 = _1385[3:0];
    assign _3345 = _3343 == _2093;
    assign _3346 = _3345 ? _1315 : _2295;
    assign _3347 = _3337 ? _3346 : _2295;
    assign _67 = _3347;
    always @(posedge _331) begin
        if (_329)
            _2295 <= _1337;
        else
            _2295 <= _67;
    end
    assign _3348 = _1385[3:0];
    assign _3350 = _3348 == _2098;
    assign _3351 = _3350 ? _1315 : _2298;
    assign _3352 = _3337 ? _3351 : _2298;
    assign _68 = _3352;
    always @(posedge _331) begin
        if (_329)
            _2298 <= _1337;
        else
            _2298 <= _68;
    end
    assign _6589 = _1385[3:0];
    always @* begin
        case (_6589)
        0:
            _6604 <= _2298;
        1:
            _6604 <= _2295;
        2:
            _6604 <= _2292;
        3:
            _6604 <= _6591;
        4:
            _6604 <= _6592;
        5:
            _6604 <= _6593;
        6:
            _6604 <= _6594;
        7:
            _6604 <= _6595;
        8:
            _6604 <= _6252;
        9:
            _6604 <= _6260;
        10:
            _6604 <= _6268;
        11:
            _6604 <= _6276;
        12:
            _6604 <= _6599;
        13:
            _6604 <= _6601;
        14:
            _6604 <= _6602;
        default:
            _6604 <= _1337;
        endcase
    end
    assign _6585 = _71[15:8];
    assign _3386 = _3384 ? _3061 : _3375;
    assign _3374 = f_lane0_out ? _3079 : _3067;
    assign _3375 = _3368 ? _3374 : _3371;
    assign _3387 = _1849 ? _3386 : _3375;
    assign _3389 = _3354 ? _1129 : _3387;
    assign _3391 = _3120 ? _1129 : _3389;
    assign _69 = _3391;
    always @(posedge _331) begin
        if (_329)
            _3371 <= _1129;
        else
            _3371 <= _69;
    end
    assign _3432 = { _667,
                     _670,
                     _673,
                     _676,
                     gnd,
                     _3371 };
    assign _3425 = _3423 ? _3061 : _3414;
    assign _3413 = f_lane1_out ? _3079 : _3067;
    assign _3414 = _3407 ? _3413 : _3410;
    assign _3426 = _1555 ? _3425 : _3414;
    assign _3428 = _3393 ? _1129 : _3426;
    assign _3430 = _3162 ? _1129 : _3428;
    assign _70 = _3430;
    always @(posedge _331) begin
        if (_329)
            _3410 <= _1129;
        else
            _3410 <= _70;
    end
    assign _3431 = { _681,
                     _684,
                     _687,
                     _690,
                     gnd,
                     _3410 };
    assign _3433 = { _3431,
                     _3432 };
    assign _71 = _3433;
    assign _6584 = _71[7:0];
    assign _6583 = _3439[23:16];
    assign _6582 = _3439[15:8];
    assign _3438 = 24'b000000000000000000000000;
    assign _3450 = _74[31:8];
    assign _3446 = _1385[3:0];
    assign _3448 = _3446 == _2058;
    assign _3444 = _1299 == _1129;
    assign _3442 = _1291 & _1296;
    assign _3445 = _3442 & _3444;
    assign _3449 = _3445 & _3448;
    assign _3451 = _3449 ? _3450 : _3439;
    assign _3452 = _3441 ? _3451 : _3439;
    assign _3453 = _3436 ? _3452 : _3439;
    assign _72 = _3453;
    always @(posedge _331) begin
        if (_329)
            _3439 <= _3438;
        else
            _3439 <= _72;
    end
    assign _6581 = _3439[7:0];
    assign _3454 = 32'b00000000000000000000000000000001;
    assign _3455 = ts_reg + _3454;
    assign _73 = _3455;
    always @(posedge _331) begin
        if (_329)
            ts_reg <= _1304;
        else
            ts_reg <= _73;
    end
    assign _74 = ts_reg;
    assign _6580 = _74[7:0];
    assign _75 = _1257;
    assign _6579 = { _2223,
                     _75 };
    assign _3528 = _3524 ? _3516 : _3527;
    assign _3530 = _3275 ? _1129 : _3528;
    assign _76 = _3530;
    always @(posedge _331) begin
        if (_329)
            _3527 <= _1129;
        else
            _3527 <= _76;
    end
    assign _77 = _3527;
    assign _3523 = ~ _3522;
    assign _3513 = _3461 ? _3061 : _3067;
    assign _3510 = _3485 ? _3073 : _3079;
    assign _3514 = _3477 ? _3513 : _3510;
    assign _3506 = _3494 ? _3085 : _3091;
    assign _3507 = _3499 ? _3506 : _3097;
    assign _3515 = _3490 ? _3514 : _3507;
    assign _3498 = _3497 & _3113;
    assign _3491 = _1674 | _1363;
    assign _3492 = _3491 | _3469;
    assign _3493 = _3492 | _1417;
    assign _3494 = f_sweeping & _3493;
    assign _3499 = _3494 | _3498;
    assign _3500 = _3499 | _1433;
    assign _3486 = f_image_valid & _2214;
    assign _3487 = ~ _3486;
    assign _3488 = _2199 & _3487;
    assign _3483 = _3480[1:1];
    assign _3484 = _3483 & _2141;
    assign _3538 = _1385[5:5];
    assign _3540 = _3538 == _1121;
    assign _3542 = _3540 ? _1328 : _2223;
    assign _3535 = _1385[5:5];
    assign _3537 = _3535 == _3326;
    assign _3544 = _3537 ? _1329 : _3542;
    assign _3545 = _3533 ? _3544 : _2223;
    assign _78 = _3545;
    always @(posedge _331) begin
        if (_329)
            _3480 <= _2223;
        else
            _3480 <= _78;
    end
    assign _3481 = _3480[0:0];
    assign _3482 = _3481 & _2115;
    assign _3485 = _3482 | _3484;
    assign _3489 = _3485 | _3488;
    assign _79 = _1253;
    always @(posedge _331) begin
        if (_329)
            _1321 <= _1121;
        else
            _1321 <= _79;
    end
    assign _3474 = _1253 | _1321;
    assign _3473 = _1363 & _1365;
    assign _3475 = _3473 & _3474;
    assign _3471 = ~ _1365;
    assign _3468 = _1299 == _3067;
    assign _3463 = _1283 == _1129;
    assign _3464 = _3436 & _3463;
    assign _3465 = _3464 & _1291;
    assign _3466 = _3465 & _1296;
    assign _3469 = _3466 & _3468;
    assign _1387 = 2'b11;
    assign _1386 = _1385[1:0];
    assign _1388 = _1386 == _1387;
    assign _3548 = _1388 ? _3326 : _1121;
    assign _1301 = _1299 == _3067;
    assign _1302 = _1298 & _1301;
    assign _3549 = _1302 ? _3548 : _1121;
    assign _80 = _3549;
    always @(posedge _331) begin
        if (_329)
            _1363 <= _1121;
        else
            _1363 <= _80;
    end
    assign _3470 = _1363 | _3469;
    assign _3472 = _3470 & _3471;
    assign _3476 = _3472 | _3475;
    assign _3460 = ~ _1365;
    assign _3459 = _1674 | _3458;
    assign _3461 = _3459 & _3460;
    assign _3477 = _3461 | _3476;
    assign _3490 = _3477 | _3489;
    assign _3501 = _3490 | _3500;
    assign _3516 = _3501 ? _3515 : _1129;
    assign _3518 = _3516 == _1129;
    assign _3519 = ~ _3518;
    assign _3524 = _3519 & _3523;
    assign _3556 = _3524 ? _3326 : _3522;
    assign _3552 = _1315[3:3];
    assign _3551 = _3250 == _2098;
    assign _3553 = _3551 ? _3552 : _1121;
    assign _3554 = _3248 ? _3553 : _1121;
    assign _81 = _3554;
    always @(posedge _331) begin
        if (_329)
            _3275 <= _1121;
        else
            _3275 <= _81;
    end
    assign _3558 = _3275 ? _1121 : _3556;
    assign _82 = _3558;
    always @(posedge _331) begin
        if (_329)
            _3522 <= _1121;
        else
            _3522 <= _82;
    end
    assign _83 = _3522;
    assign _84 = _650;
    assign _85 = _1258;
    always @(posedge _331) begin
        if (_329)
            _1261 <= _1337;
        else
            _1261 <= _85;
    end
    assign _1258 = { _1257,
                     f_winner };
    assign _3257 = _1258 == _1261;
    assign _3258 = ~ _3257;
    assign _3559 = ~ _1253;
    assign _3560 = _1250 & _3559;
    assign _86 = _3560;
    always @(posedge _331) begin
        if (_329)
            _1253 <= _1121;
        else
            _1253 <= _86;
    end
    assign _1249 = _1248[2:2];
    assign _1250 = _1245 & _1249;
    assign _3256 = _1250 & _1253;
    assign _3259 = _3256 & _3258;
    assign _3562 = _3259 ? _3326 : _2458;
    assign _3564 = _2215 ? _1121 : _3562;
    assign _87 = _3564;
    always @(posedge _331) begin
        if (_329)
            _2458 <= _1121;
        else
            _2458 <= _87;
    end
    assign _88 = _2458;
    assign _3227 = _105 & _2737;
    assign _3569 = _3227 ? _3326 : _3567;
    assign _3571 = _2215 ? _1121 : _3569;
    assign _89 = _3571;
    always @(posedge _331) begin
        if (_329)
            _3567 <= _1121;
        else
            _3567 <= _89;
    end
    assign _90 = _3567;
    assign _3572 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _3572;
    assign _91 = f_pkt_drop1;
    assign _3574 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _3574;
    assign _92 = f_pkt_drop0;
    assign _3581 = _92 | _91;
    assign _3579 = _272 & _3115;
    assign _3211 = ~ _3210;
    assign _3204 = _3190 & f_eng_push;
    assign _3212 = _3204 & _3211;
    assign _3156 = ~ _3155;
    assign _3152 = _3148 & _3151;
    assign _3157 = _3152 & _3156;
    assign _3576 = _3157 | _3212;
    assign _93 = _3576;
    assign _3577 = f_rx_push & _652;
    assign _3578 = _3577 | _93;
    assign _3580 = _3578 | _3579;
    assign _3582 = _3580 | _3581;
    assign _3584 = _3582 ? _3326 : _2455;
    assign _3586 = _2215 ? _1121 : _3584;
    assign _94 = _3586;
    always @(posedge _331) begin
        if (_329)
            _2455 <= _1121;
        else
            _2455 <= _94;
    end
    assign _95 = _2455;
    assign _6577 = { _95,
                     _90,
                     _88,
                     _84,
                     _83,
                     _77 };
    assign _3588 = _3250 == _2078;
    assign _3589 = _3588 ? _1315 : _2289;
    assign _3590 = _3248 ? _3589 : _2289;
    assign _96 = _3590;
    always @(posedge _331) begin
        if (_329)
            _2289 <= _1337;
        else
            _2289 <= _96;
    end
    assign _6576 = { _2223,
                     _2211 };
    assign _6574 = { _2223,
                     _2206 };
    assign _6572 = { _2223,
                     _1248 };
    assign _97 = f_in_fetch;
    assign _98 = _3115;
    assign _99 = _2487;
    assign _6569 = ~ _99;
    assign _100 = _2534;
    assign _6568 = ~ _100;
    assign _2419 = _749[60:60];
    assign _2420 = f_in_eval & _2419;
    assign _101 = _2420;
    assign _3599 = _749[61:61];
    assign _3600 = _2221 & _3599;
    assign _3602 = _3600 ? _3326 : _2493;
    assign _3593 = _1315[2:2];
    assign _3592 = _3250 == _2098;
    assign _3594 = _3592 ? _3593 : _1121;
    assign _3595 = _3248 ? _3594 : _1121;
    assign _102 = _3595;
    always @(posedge _331) begin
        if (_329)
            _3598 <= _1121;
        else
            _3598 <= _102;
    end
    assign _3604 = _3598 ? _1121 : _3602;
    assign _3606 = _2215 ? _1121 : _3604;
    assign _103 = _3606;
    always @(posedge _331) begin
        if (_329)
            _2493 <= _1121;
        else
            _2493 <= _103;
    end
    assign _3626 = _106 + _2093;
    assign _3624 = _106 - _2093;
    assign _3627 = _2739 ? _3626 : _3624;
    assign _3045 = ~ _2487;
    assign _3612 = _1385[2:0];
    assign _3614 = _3612 == _3085;
    assign _3610 = _1299 == _3073;
    assign _3611 = _3608 & _3610;
    assign _3615 = _3611 & _3614;
    assign _3618 = _3615 ? _3326 : _1121;
    assign _104 = _3618;
    always @(posedge _331) begin
        if (_329)
            _3044 <= _1121;
        else
            _3044 <= _104;
    end
    assign _3046 = _3044 & _3045;
    assign _2737 = _106 == _2058;
    assign _2738 = ~ _2737;
    always @(posedge _331) begin
        if (_329)
            _3621 <= _1121;
        else
            _3621 <= f_viol_now;
    end
    assign _105 = _3621;
    assign _2739 = _105 & _2738;
    assign _3622 = _2739 ^ _3046;
    assign _3628 = _3622 ? _3627 : _106;
    always @(posedge _331) begin
        if (_329)
            _3631 <= _2098;
        else
            _3631 <= _3628;
    end
    assign _106 = _3631;
    assign _2487 = _106 == _2098;
    assign _2488 = ~ _2487;
    assign _3635 = _1315[4:0];
    assign _3632 = _1385[3:0];
    assign _3634 = _3632 == _2033;
    assign _3636 = _3634 ? _3635 : _2480;
    assign _3637 = _3337 ? _3636 : _2480;
    assign _107 = _3637;
    always @(posedge _331) begin
        if (_329)
            _2480 <= _2545;
        else
            _2480 <= _107;
    end
    assign _2481 = { gnd,
                     _2480 };
    assign _2482 = _2481 < _273;
    assign _2483 = ~ _2482;
    assign _2477 = _2468[5:5];
    assign _2484 = _2477 & _2483;
    assign _2467 = 6'b000000;
    assign _3642 = _1315[4:0];
    assign _3641 = _1315[7:7];
    assign _3643 = { _3641,
                     _3642 };
    assign _3638 = _1385[3:0];
    assign _3640 = _3638 == _2038;
    assign _3644 = _3640 ? _3643 : _2468;
    assign _3645 = _3337 ? _3644 : _2468;
    assign _108 = _3645;
    always @(posedge _331) begin
        if (_329)
            _2468 <= _2467;
        else
            _2468 <= _108;
    end
    assign _2469 = _2468[4:0];
    assign _2471 = _2469 == _2545;
    assign _2473 = _2471 ? _2551 : _2469;
    assign _2474 = { gnd,
                     _2473 };
    assign _2475 = _139 < _2474;
    assign _2476 = ~ _2475;
    assign _2485 = _2476 | _2484;
    assign _2489 = _2485 | _2488;
    assign _2490 = _2489 | _2424;
    assign _2494 = _2490 | _2493;
    assign _109 = _2494;
    assign _3651 = f_policy == _1387;
    assign _3653 = _3651 ? _3326 : _2424;
    assign _3649 = f_policy == _2223;
    assign _3655 = _3649 ? _3326 : _3653;
    assign _3656 = f_viol_now ? _3655 : _2424;
    assign _3657 = _1245 ? _2424 : _3656;
    assign _3647 = _338 == _1329;
    assign _3658 = _3647 ? _3657 : _2424;
    assign _3660 = _2215 ? _1121 : _3658;
    assign _110 = _3660;
    always @(posedge _331) begin
        if (_329)
            _2424 <= _1121;
        else
            _2424 <= _110;
    end
    assign _111 = _2424;
    assign _6501 = _2221 ? _1329 : _338;
    assign _6497 = _3676 ? _1328 : _338;
    assign _6488 = f_policy == _1387;
    assign _6490 = _6488 ? _2223 : _338;
    assign _6487 = f_policy == _1329;
    assign _6492 = _6487 ? _1328 : _6490;
    assign _6486 = f_policy == _2223;
    assign _6494 = _6486 ? _2223 : _6492;
    assign _6495 = f_viol_now ? _6494 : _338;
    assign _1240 = f_chgmask3 & f_multi_eff;
    assign _1242 = _1240 == _1337;
    assign _1233 = _1193 == _1118;
    assign _1228 = 16'b0000000000000000;
    assign _1229 = _1193 == _1228;
    assign _1230 = _1229 & _1210;
    assign _1227 = _1169 == _1189;
    assign _1231 = _1227 | _1230;
    assign _1234 = _1168 ? _1233 : _1231;
    assign _1224 = _655[3:0];
    assign _1226 = _1224 == _2098;
    assign _1235 = _1226 | _1234;
    assign _1222 = _1193 == _1118;
    assign _1218 = _1193 == _1228;
    assign _1219 = _1218 & _1210;
    assign _1216 = _1169 == _1189;
    assign _1220 = _1216 | _1219;
    assign _1223 = _1168 ? _1222 : _1220;
    assign _1214 = _1180 == _1118;
    always @(posedge _331) begin
        if (_329)
            _1108 <= _1129;
        else
            _1108 <= _1105;
    end
    assign _1209 = { _1136,
                     _1108 };
    assign _1210 = _1166 < _1209;
    assign _1207 = _1180 == _1228;
    assign _1211 = _1207 & _1210;
    assign _1205 = _1169 == _1177;
    assign _1212 = _1205 | _1211;
    assign _1215 = _1168 ? _1214 : _1212;
    assign _1204 = _766[104:103];
    always @* begin
        case (_1204)
        0:
            _1236 <= vdd;
        1:
            _1236 <= _1215;
        2:
            _1236 <= _1223;
        default:
            _1236 <= _1235;
        endcase
    end
    assign _1203 = ~ _699;
    assign _1237 = _1203 | _1236;
    assign _1200 = _766[62:62];
    assign _1198 = _766[61:58];
    always @* begin
        case (_1198)
        0:
            _1199 <= vdd;
        1:
            _1199 <= _640;
        2:
            _1199 <= _644;
        3:
            _1199 <= _648;
        4:
            _1199 <= _650;
        5:
            _1199 <= _652;
        6:
            _1199 <= _656;
        7:
            _1199 <= _662;
        8:
            _1199 <= _667;
        9:
            _1199 <= _670;
        10:
            _1199 <= _673;
        11:
            _1199 <= _676;
        12:
            _1199 <= _681;
        13:
            _1199 <= _684;
        14:
            _1199 <= _687;
        default:
            _1199 <= _690;
        endcase
    end
    assign _1201 = _1199 ^ _1200;
    assign _1193 = _766[57:42];
    assign _1195 = _1193 == _1118;
    assign _1188 = 17'b00000000000000000;
    assign _1184 = _1066[57:42];
    assign _1185 = { gnd,
                     _1184 };
    assign _1186 = _1185 + _1173;
    always @(posedge _331) begin
        if (_329)
            _1189 <= _1188;
        else
            _1189 <= _1186;
    end
    assign _1190 = _1189 < _1169;
    assign _1191 = ~ _1190;
    assign _1180 = _766[41:26];
    assign _1182 = _1180 == _1228;
    assign _1097 = _1067[0:0];
    assign _1099 = _1097 ? _602 : _1129;
    assign _1094 = _1067[1:1];
    assign _1096 = _1094 ? _581 : _1129;
    assign _1100 = _1096 < _1099;
    assign _1101 = _1100 ? _1099 : _1096;
    assign _1089 = _1067[2:2];
    assign _1091 = _1089 ? _558 : _1129;
    assign _1086 = _1067[3:3];
    assign _1088 = _1086 ? _537 : _1129;
    assign _1092 = _1088 < _1091;
    assign _1093 = _1092 ? _1091 : _1088;
    assign _1102 = _1093 < _1101;
    assign _1103 = _1102 ? _1101 : _1093;
    assign _1079 = _1067[4:4];
    assign _1081 = _1079 ? _512 : _1129;
    assign _1076 = _1067[5:5];
    assign _1078 = _1076 ? _491 : _1129;
    assign _1082 = _1078 < _1081;
    assign _1083 = _1082 ? _1081 : _1078;
    assign _1071 = _1067[6:6];
    assign _1073 = _1071 ? _468 : _1129;
    assign _1067 = _1066[23:16];
    assign _1068 = _1067[7:7];
    assign _1070 = _1068 ? _447 : _1129;
    assign _1074 = _1070 < _1073;
    assign _1075 = _1074 ? _1073 : _1070;
    assign _1084 = _1075 < _1083;
    assign _1085 = _1084 ? _1083 : _1075;
    assign _1104 = _1085 < _1103;
    assign _1105 = _1104 ? _1103 : _1085;
    assign _1172 = 14'b00000000000000;
    assign _1173 = { _1172,
                     _1105 };
    assign _1066 = _422[511:400];
    assign _1170 = _1066[41:26];
    assign _1171 = { gnd,
                     _1170 };
    assign _1174 = _1171 + _1173;
    always @(posedge _331) begin
        if (_329)
            _1177 <= _1188;
        else
            _1177 <= _1174;
    end
    assign _1169 = { gnd,
                     _1166 };
    assign _1178 = _1169 < _1177;
    assign _1179 = ~ _1178;
    assign _1183 = _1179 | _1182;
    assign _1192 = _1183 & _1191;
    assign _1111 = _766[25:24];
    always @* begin
        case (_1111)
        0:
            _1166 <= _389;
        1:
            _1166 <= _392;
        2:
            _1166 <= _395;
        default:
            _1166 <= _395;
        endcase
    end
    assign _1168 = _1166 == _1118;
    assign _1196 = _1168 ? _1195 : _1192;
    assign _1160 = f_changed_all & f_chgmask3;
    assign _1162 = _1160 == _1337;
    assign _1163 = ~ _1162;
    assign _1159 = f_chgmask3 == _1337;
    assign _1164 = _1159 | _1163;
    assign _1153 = _766[7:0];
    assign _1151 = _766[15:8];
    assign _1152 = _361 ^ _1151;
    assign _1154 = _1152 & _1153;
    assign _1156 = _1154 == _1337;
    assign _1157 = f_valid3 & _1156;
    assign _1165 = _1157 & _1164;
    assign _1197 = _1165 & _1196;
    assign _1202 = _1197 & _1201;
    assign _1238 = _1202 & _1237;
    assign _1239 = f_in_eval & _1238;
    assign _1243 = _1239 & _1242;
    assign f_fire3 = _1243 & _781;
    assign _745 = f_chgmask0 & f_multi_eff;
    assign _747 = _745 == _1337;
    assign _733 = _630 == _1118;
    assign _729 = _630 == _1228;
    assign _730 = _729 & _710;
    assign _727 = _400 == _626;
    assign _731 = _727 | _730;
    assign _734 = _398 ? _733 : _731;
    assign _724 = _655[3:0];
    assign _726 = _724 == _2098;
    assign _735 = _726 | _734;
    assign _722 = _630 == _1118;
    assign _718 = _630 == _1228;
    assign _719 = _718 & _710;
    assign _716 = _400 == _626;
    assign _720 = _716 | _719;
    assign _723 = _398 ? _722 : _720;
    assign _714 = _617 == _1118;
    always @(posedge _331) begin
        if (_329)
            _708 <= _1129;
        else
            _708 <= _609;
    end
    assign _709 = { _1136,
                    _708 };
    assign _710 = _396 < _709;
    assign _704 = _617 == _1228;
    assign _711 = _704 & _710;
    assign _702 = _400 == _614;
    assign _712 = _702 | _711;
    assign _715 = _398 ? _714 : _712;
    assign _701 = _354[104:103];
    always @* begin
        case (_701)
        0:
            _736 <= vdd;
        1:
            _736 <= _715;
        2:
            _736 <= _723;
        default:
            _736 <= _735;
        endcase
    end
    assign _700 = ~ _699;
    assign _737 = _700 | _736;
    assign _692 = _354[62:62];
    assign _635 = _354[61:58];
    always @* begin
        case (_635)
        0:
            _691 <= vdd;
        1:
            _691 <= _640;
        2:
            _691 <= _644;
        3:
            _691 <= _648;
        4:
            _691 <= _650;
        5:
            _691 <= _652;
        6:
            _691 <= _656;
        7:
            _691 <= _662;
        8:
            _691 <= _667;
        9:
            _691 <= _670;
        10:
            _691 <= _673;
        11:
            _691 <= _676;
        12:
            _691 <= _681;
        13:
            _691 <= _684;
        14:
            _691 <= _687;
        default:
            _691 <= _690;
        endcase
    end
    assign _693 = _691 ^ _692;
    assign _630 = _354[57:42];
    assign _632 = _630 == _1118;
    assign _621 = _423[57:42];
    assign _622 = { gnd,
                    _621 };
    assign _623 = _622 + _610;
    always @(posedge _331) begin
        if (_329)
            _626 <= _1188;
        else
            _626 <= _623;
    end
    assign _627 = _626 < _400;
    assign _628 = ~ _627;
    assign _617 = _354[41:26];
    assign _619 = _617 == _1228;
    assign _583 = _427[0:0];
    assign _603 = _583 ? _602 : _1129;
    assign _562 = _427[1:1];
    assign _582 = _562 ? _581 : _1129;
    assign _604 = _582 < _603;
    assign _605 = _604 ? _603 : _582;
    assign _539 = _427[2:2];
    assign _559 = _539 ? _558 : _1129;
    assign _518 = _427[3:3];
    assign _538 = _518 ? _537 : _1129;
    assign _560 = _538 < _559;
    assign _561 = _560 ? _559 : _538;
    assign _606 = _561 < _605;
    assign _607 = _606 ? _605 : _561;
    assign _493 = _427[4:4];
    assign _513 = _493 ? _512 : _1129;
    assign _472 = _427[5:5];
    assign _492 = _472 ? _491 : _1129;
    assign _514 = _492 < _513;
    assign _515 = _514 ? _513 : _492;
    assign _449 = _427[6:6];
    assign _469 = _449 ? _468 : _1129;
    assign _427 = _423[23:16];
    assign _428 = _427[7:7];
    assign _448 = _428 ? _447 : _1129;
    assign _470 = _448 < _469;
    assign _471 = _470 ? _469 : _448;
    assign _516 = _471 < _515;
    assign _517 = _516 ? _515 : _471;
    assign _608 = _517 < _607;
    assign _609 = _608 ? _607 : _517;
    assign _610 = { _1172,
                    _609 };
    assign _423 = _422[175:64];
    assign _424 = _423[41:26];
    assign _425 = { gnd,
                    _424 };
    assign _611 = _425 + _610;
    always @(posedge _331) begin
        if (_329)
            _614 <= _1188;
        else
            _614 <= _611;
    end
    assign _400 = { gnd,
                    _396 };
    assign _615 = _400 < _614;
    assign _616 = ~ _615;
    assign _620 = _616 | _619;
    assign _629 = _620 & _628;
    assign _386 = _354[25:24];
    always @* begin
        case (_386)
        0:
            _396 <= _389;
        1:
            _396 <= _392;
        2:
            _396 <= _395;
        default:
            _396 <= _395;
        endcase
    end
    assign _398 = _396 == _1118;
    assign _633 = _398 ? _632 : _629;
    assign _380 = f_changed_all & f_chgmask0;
    assign _382 = _380 == _1337;
    assign _383 = ~ _382;
    assign _371 = f_chgmask0 == _1337;
    assign _384 = _371 | _383;
    assign _364 = _354[7:0];
    assign _362 = _354[15:8];
    assign _363 = _361 ^ _362;
    assign _365 = _363 & _364;
    assign _367 = _365 == _1337;
    assign _6226 = f_beat + _3061;
    assign _3677 = _3676 ? _3674 : _1257;
    assign _3664 = _2215 ? _2211 : _3663;
    assign _112 = _3664;
    always @(posedge _331) begin
        if (_329)
            _3663 <= _2467;
        else
            _3663 <= _112;
    end
    assign _3667 = f_policy == _1329;
    assign _3668 = _3667 ? _3663 : _1257;
    assign _3669 = f_viol_now ? _3668 : _1257;
    assign _3678 = _1245 ? _3677 : _3669;
    assign _3665 = _338 == _1329;
    assign _3679 = _3665 ? _3678 : _1257;
    assign _3680 = _2215 ? _2206 : _3679;
    assign _113 = _3680;
    always @(posedge _331) begin
        if (_329)
            _1257 <= _2467;
        else
            _1257 <= _113;
    end
    assign _3673 = _766[110:105];
    assign _3672 = _760[110:105];
    assign _3671 = _754[110:105];
    assign _3670 = _354[110:105];
    always @* begin
        case (f_winner)
        0:
            _3674 <= _3670;
        1:
            _3674 <= _3671;
        2:
            _3674 <= _3672;
        default:
            _3674 <= _3673;
        endcase
    end
    assign _3675 = _3674 == _1257;
    assign _3676 = ~ _3675;
    assign _6222 = _3676 ? _1129 : f_beat;
    assign _6217 = f_policy == _1329;
    assign _6219 = _6217 ? _1129 : f_beat;
    assign _2442 = f_changed_all & f_watch;
    assign _2444 = _2442 == _1337;
    assign _2445 = ~ _2444;
    assign _2440 = ~ _1245;
    assign _2441 = f_in_eval & _2440;
    assign f_unexp_now = _2441 & _2445;
    assign _3684 = ~ f_amb_now;
    assign _3685 = _2439 & _3684;
    assign _3687 = _3685 ? _3326 : _3683;
    assign _3688 = _1245 ? _3683 : _3687;
    assign _3683 = _2222 ? _1121 : _2437;
    assign _3681 = _338 == _1329;
    assign _3689 = _3681 ? _3688 : _3683;
    assign _114 = _3689;
    always @(posedge _331) begin
        if (_329)
            _2437 <= _1121;
        else
            _2437 <= _114;
    end
    assign _2438 = ~ _2437;
    assign _6208 = 16'b0000000000000001;
    assign _6209 = _389 + _6208;
    assign _6205 = _389 == _1118;
    assign _6206 = ~ _6205;
    assign _6207 = _6166 & _6206;
    assign _6210 = _6207 ? _6209 : _389;
    assign _6150 = _749[26:24];
    assign _6148 = _766[93:91];
    assign _6147 = _760[93:91];
    assign _6146 = _754[93:91];
    assign _6145 = _354[93:91];
    assign _1054 = f_chgmask2 & f_multi_eff;
    assign _1056 = _1054 == _1337;
    assign _1047 = _1004 == _1118;
    assign _1043 = _1004 == _1228;
    assign _1044 = _1043 & _1024;
    assign _1041 = _940 == _1000;
    assign _1045 = _1041 | _1044;
    assign _1048 = _939 ? _1047 : _1045;
    assign _1038 = _655[3:0];
    assign _1040 = _1038 == _2098;
    assign _1049 = _1040 | _1048;
    assign _1036 = _1004 == _1118;
    assign _1032 = _1004 == _1228;
    assign _1033 = _1032 & _1024;
    assign _1030 = _940 == _1000;
    assign _1034 = _1030 | _1033;
    assign _1037 = _939 ? _1036 : _1034;
    assign _1028 = _991 == _1118;
    always @(posedge _331) begin
        if (_329)
            _1022 <= _1129;
        else
            _1022 <= _983;
    end
    assign _1023 = { _1136,
                     _1022 };
    assign _1024 = _937 < _1023;
    assign _1018 = _991 == _1228;
    assign _1025 = _1018 & _1024;
    assign _1016 = _940 == _988;
    assign _1026 = _1016 | _1025;
    assign _1029 = _939 ? _1028 : _1026;
    assign _1015 = _760[104:103];
    always @* begin
        case (_1015)
        0:
            _1050 <= vdd;
        1:
            _1050 <= _1029;
        2:
            _1050 <= _1037;
        default:
            _1050 <= _1049;
        endcase
    end
    assign _1014 = ~ _699;
    assign _1051 = _1014 | _1050;
    assign _1011 = _760[62:62];
    assign _1009 = _760[61:58];
    always @* begin
        case (_1009)
        0:
            _1010 <= vdd;
        1:
            _1010 <= _640;
        2:
            _1010 <= _644;
        3:
            _1010 <= _648;
        4:
            _1010 <= _650;
        5:
            _1010 <= _652;
        6:
            _1010 <= _656;
        7:
            _1010 <= _662;
        8:
            _1010 <= _667;
        9:
            _1010 <= _670;
        10:
            _1010 <= _673;
        11:
            _1010 <= _676;
        12:
            _1010 <= _681;
        13:
            _1010 <= _684;
        14:
            _1010 <= _687;
        default:
            _1010 <= _690;
        endcase
    end
    assign _1012 = _1010 ^ _1011;
    assign _1004 = _760[57:42];
    assign _1006 = _1004 == _1118;
    assign _995 = _941[57:42];
    assign _996 = { gnd,
                    _995 };
    assign _997 = _996 + _984;
    always @(posedge _331) begin
        if (_329)
            _1000 <= _1188;
        else
            _1000 <= _997;
    end
    assign _1001 = _1000 < _940;
    assign _1002 = ~ _1001;
    assign _991 = _760[41:26];
    assign _993 = _991 == _1228;
    assign _975 = _945[0:0];
    assign _977 = _975 ? _602 : _1129;
    assign _972 = _945[1:1];
    assign _974 = _972 ? _581 : _1129;
    assign _978 = _974 < _977;
    assign _979 = _978 ? _977 : _974;
    assign _967 = _945[2:2];
    assign _969 = _967 ? _558 : _1129;
    assign _964 = _945[3:3];
    assign _966 = _964 ? _537 : _1129;
    assign _970 = _966 < _969;
    assign _971 = _970 ? _969 : _966;
    assign _980 = _971 < _979;
    assign _981 = _980 ? _979 : _971;
    assign _957 = _945[4:4];
    assign _959 = _957 ? _512 : _1129;
    assign _954 = _945[5:5];
    assign _956 = _954 ? _491 : _1129;
    assign _960 = _956 < _959;
    assign _961 = _960 ? _959 : _956;
    assign _949 = _945[6:6];
    assign _951 = _949 ? _468 : _1129;
    assign _945 = _941[23:16];
    assign _946 = _945[7:7];
    assign _948 = _946 ? _447 : _1129;
    assign _952 = _948 < _951;
    assign _953 = _952 ? _951 : _948;
    assign _962 = _953 < _961;
    assign _963 = _962 ? _961 : _953;
    assign _982 = _963 < _981;
    assign _983 = _982 ? _981 : _963;
    assign _984 = { _1172,
                    _983 };
    assign _941 = _422[399:288];
    assign _942 = _941[41:26];
    assign _943 = { gnd,
                    _942 };
    assign _985 = _943 + _984;
    always @(posedge _331) begin
        if (_329)
            _988 <= _1188;
        else
            _988 <= _985;
    end
    assign _940 = { gnd,
                    _937 };
    assign _989 = _940 < _988;
    assign _990 = ~ _989;
    assign _994 = _990 | _993;
    assign _1003 = _994 & _1002;
    assign _936 = _760[25:24];
    always @* begin
        case (_936)
        0:
            _937 <= _389;
        1:
            _937 <= _392;
        2:
            _937 <= _395;
        default:
            _937 <= _395;
        endcase
    end
    assign _939 = _937 == _1118;
    assign _1007 = _939 ? _1006 : _1003;
    assign _930 = f_changed_all & f_chgmask2;
    assign _932 = _930 == _1337;
    assign _933 = ~ _932;
    assign _929 = f_chgmask2 == _1337;
    assign _934 = _929 | _933;
    assign _923 = _760[7:0];
    assign _921 = _760[15:8];
    assign _922 = _361 ^ _921;
    assign _924 = _922 & _923;
    assign _926 = _924 == _1337;
    assign _927 = f_valid2 & _926;
    assign _935 = _927 & _934;
    assign _1008 = _935 & _1007;
    assign _1013 = _1008 & _1012;
    assign _1052 = _1013 & _1051;
    assign _1053 = f_in_eval & _1052;
    assign _1057 = _1053 & _1056;
    assign f_fire2 = _1057 & _781;
    assign _1061 = f_fire2 ? _1329 : _1387;
    assign f_policy = _749[59:58];
    assign _780 = f_policy == _1328;
    assign f_chgmask3 = _766[23:16];
    assign f_valid3 = _766[111:111];
    assign _770 = f_valid3 ? f_chgmask3 : _1337;
    assign f_chgmask2 = _760[23:16];
    assign f_valid2 = _760[111:111];
    assign _764 = f_valid2 ? f_chgmask2 : _1337;
    assign _758 = f_valid1 ? f_chgmask1 : _1337;
    assign f_chgmask0 = _354[23:16];
    assign _752 = f_valid0 ? f_chgmask0 : _1337;
    assign f_watch = _749[57:50];
    assign _753 = f_watch | _752;
    assign _759 = _753 | _758;
    assign _765 = _759 | _764;
    assign f_relevant = _765 | _770;
    assign _772 = f_multi_eff & f_relevant;
    assign _774 = _772 == _1337;
    assign _775 = ~ _774;
    assign f_amb_now = f_in_eval & _775;
    assign _777 = ~ f_amb_now;
    assign _781 = _777 | _780;
    assign _743 = _374 & f_chg_now;
    assign _3694 = _374 & f_chg_now;
    assign _3695 = _742 | _3694;
    assign _3691 = _338 == _1329;
    assign _3693 = _3691 ? _1337 : _742;
    assign _3690 = _338 == _1328;
    assign _3696 = _3690 ? _3695 : _3693;
    assign _3698 = _2215 ? _1337 : _3696;
    assign _115 = _3698;
    always @(posedge _331) begin
        if (_329)
            _742 <= _1337;
        else
            _742 <= _115;
    end
    assign f_multi_eff = _742 | _743;
    assign _916 = f_chgmask1 & f_multi_eff;
    assign _918 = _916 == _1337;
    assign _909 = _866 == _1118;
    assign _905 = _866 == _1228;
    assign _906 = _905 & _886;
    assign _903 = _802 == _862;
    assign _907 = _903 | _906;
    assign _910 = _801 ? _909 : _907;
    assign _900 = _655[3:0];
    assign _902 = _900 == _2098;
    assign _911 = _902 | _910;
    assign _898 = _866 == _1118;
    assign _894 = _866 == _1228;
    assign _895 = _894 & _886;
    assign _892 = _802 == _862;
    assign _896 = _892 | _895;
    assign _899 = _801 ? _898 : _896;
    assign _890 = _853 == _1118;
    always @(posedge _331) begin
        if (_329)
            _884 <= _1129;
        else
            _884 <= _845;
    end
    assign _885 = { _1136,
                    _884 };
    assign _886 = _799 < _885;
    assign _880 = _853 == _1228;
    assign _887 = _880 & _886;
    assign _878 = _802 == _850;
    assign _888 = _878 | _887;
    assign _891 = _801 ? _890 : _888;
    assign _877 = _754[104:103];
    always @* begin
        case (_877)
        0:
            _912 <= vdd;
        1:
            _912 <= _891;
        2:
            _912 <= _899;
        default:
            _912 <= _911;
        endcase
    end
    assign _3699 = _1248[1:0];
    assign _3700 = _2215 ? _3699 : _697;
    assign _116 = _3700;
    always @(posedge _331) begin
        if (_329)
            _697 <= _2223;
        else
            _697 <= _116;
    end
    assign _699 = _697 == _1329;
    assign _876 = ~ _699;
    assign _913 = _876 | _912;
    assign _873 = _754[62:62];
    assign _3704 = _3423 ? _3326 : _3702;
    assign _3702 = _3407 ? _3326 : _690;
    assign _3705 = _1555 ? _3704 : _3702;
    assign _3707 = _3393 ? _1121 : _3705;
    assign _3709 = _3162 ? _1121 : _3707;
    assign _117 = _3709;
    always @(posedge _331) begin
        if (_329)
            _690 <= _1121;
        else
            _690 <= _117;
    end
    assign _3724 = _3716 ^ _3723;
    assign _3732 = _3724 & _3731;
    assign _3734 = _3732 == _1228;
    assign _3711 = ~ _3710;
    assign _3735 = _3711 & _3734;
    assign _3737 = _3735 ? _3326 : _687;
    assign _3738 = _1569 ? _3737 : _687;
    assign _3739 = _3423 ? _687 : _3738;
    assign _3740 = _1555 ? _3739 : _687;
    assign _3742 = _3393 ? _1121 : _3740;
    assign _3744 = _3162 ? _1121 : _3742;
    assign _118 = _3744;
    always @(posedge _331) begin
        if (_329)
            _687 <= _1121;
        else
            _687 <= _118;
    end
    assign _3752 = _267[1:1];
    assign _3753 = ~ _3752;
    assign _3748 = _1385[4:0];
    assign _3750 = _3748 == _2653;
    assign _3745 = _1385[5:5];
    assign _3747 = _3745 == _3326;
    assign _3751 = _3747 & _3750;
    assign _3754 = _3751 & _3753;
    assign _3755 = _3754 ? _1315 : _3730;
    assign _3756 = _3533 ? _3755 : _3730;
    assign _119 = _3756;
    always @(posedge _331) begin
        if (_329)
            _3730 <= _1337;
        else
            _3730 <= _119;
    end
    assign _3764 = _267[1:1];
    assign _3765 = ~ _3764;
    assign _3760 = _1385[4:0];
    assign _3762 = _3760 == _2659;
    assign _3757 = _1385[5:5];
    assign _3759 = _3757 == _3326;
    assign _3763 = _3759 & _3762;
    assign _3766 = _3763 & _3765;
    assign _3767 = _3766 ? _1315 : _3727;
    assign _3768 = _3533 ? _3767 : _3727;
    assign _120 = _3768;
    always @(posedge _331) begin
        if (_329)
            _3727 <= _1337;
        else
            _3727 <= _120;
    end
    assign _3731 = { _3727,
                     _3730 };
    assign _3776 = _267[1:1];
    assign _3777 = ~ _3776;
    assign _3772 = _1385[4:0];
    assign _3774 = _3772 == _2641;
    assign _3769 = _1385[5:5];
    assign _3771 = _3769 == _3326;
    assign _3775 = _3771 & _3774;
    assign _3778 = _3775 & _3777;
    assign _3779 = _3778 ? _1315 : _3722;
    assign _3780 = _3533 ? _3779 : _3722;
    assign _121 = _3780;
    always @(posedge _331) begin
        if (_329)
            _3722 <= _1337;
        else
            _3722 <= _121;
    end
    assign _3788 = _267[1:1];
    assign _3789 = ~ _3788;
    assign _3784 = _1385[4:0];
    assign _3786 = _3784 == _2647;
    assign _3781 = _1385[5:5];
    assign _3783 = _3781 == _3326;
    assign _3787 = _3783 & _3786;
    assign _3790 = _3787 & _3789;
    assign _3791 = _3790 ? _1315 : _3719;
    assign _3792 = _3533 ? _3791 : _3719;
    assign _122 = _3792;
    always @(posedge _331) begin
        if (_329)
            _3719 <= _1337;
        else
            _3719 <= _122;
    end
    assign _3723 = { _3719,
                     _3722 };
    assign _3831 = g_crc_0[31:16];
    assign _3832 = _3831 ^ _3723;
    assign _3833 = _3832 & _3731;
    assign _3835 = _3833 == _1228;
    assign _3806 = _1729 == _3805;
    assign _3807 = ~ _3806;
    assign _3809 = _3799 ? _3808 : g_crc_bad;
    assign _3810 = _1569 ? _3809 : g_crc_bad;
    assign _3811 = _3423 ? g_crc_bad : _3810;
    assign _3812 = _1555 ? _3811 : g_crc_bad;
    assign _3814 = _3393 ? _1121 : _3812;
    assign _123 = _3814;
    always @(posedge _331) begin
        if (_329)
            g_crc_bad <= _1121;
        else
            g_crc_bad <= _123;
    end
    assign _3808 = g_crc_bad | _3807;
    assign _3825 = ~ _3808;
    assign _3823 = 6'b000001;
    assign _3824 = g_left_0 == _3823;
    assign _3826 = _3824 ? _3825 : _684;
    assign _3827 = _3799 ? _3826 : _684;
    assign _3828 = _1569 ? _3827 : _684;
    assign _3829 = _3423 ? _684 : _3828;
    assign _3830 = _1555 ? _3829 : _684;
    assign _3818 = ~ _3162;
    assign _3816 = ~ _3393;
    assign _3815 = _1610 & _3710;
    assign _3817 = _3815 & _3816;
    assign _3819 = _3817 & _3818;
    assign _124 = _3819;
    always @(posedge _331) begin
        if (_329)
            g_resid_chk <= _1121;
        else
            g_resid_chk <= _124;
    end
    assign _3836 = g_resid_chk ? _3835 : _3830;
    assign _3838 = _3393 ? _1121 : _3836;
    assign _3840 = _3162 ? _1121 : _3838;
    assign _125 = _3840;
    always @(posedge _331) begin
        if (_329)
            _684 <= _1121;
        else
            _684 <= _125;
    end
    assign _3844 = _3384 ? _3326 : _3842;
    assign _3842 = _3368 ? _3326 : _676;
    assign _3845 = _1849 ? _3844 : _3842;
    assign _3847 = _3354 ? _1121 : _3845;
    assign _3849 = _3120 ? _1121 : _3847;
    assign _126 = _3849;
    always @(posedge _331) begin
        if (_329)
            _676 <= _1121;
        else
            _676 <= _126;
    end
    assign _3864 = _3856 ^ _3863;
    assign _3872 = _3864 & _3871;
    assign _3874 = _3872 == _1228;
    assign _3851 = ~ _3850;
    assign _3875 = _3851 & _3874;
    assign _3877 = _3875 ? _3326 : _673;
    assign _3878 = _1863 ? _3877 : _673;
    assign _3879 = _3384 ? _673 : _3878;
    assign _3880 = _1849 ? _3879 : _673;
    assign _3882 = _3354 ? _1121 : _3880;
    assign _3884 = _3120 ? _1121 : _3882;
    assign _127 = _3884;
    always @(posedge _331) begin
        if (_329)
            _673 <= _1121;
        else
            _673 <= _127;
    end
    assign _3892 = _267[0:0];
    assign _3893 = ~ _3892;
    assign _3888 = _1385[4:0];
    assign _3890 = _3888 == _2653;
    assign _3885 = _1385[5:5];
    assign _3887 = _3885 == _1121;
    assign _3891 = _3887 & _3890;
    assign _3894 = _3891 & _3893;
    assign _3895 = _3894 ? _1315 : _3870;
    assign _3896 = _3533 ? _3895 : _3870;
    assign _128 = _3896;
    always @(posedge _331) begin
        if (_329)
            _3870 <= _1337;
        else
            _3870 <= _128;
    end
    assign _3904 = _267[0:0];
    assign _3905 = ~ _3904;
    assign _3900 = _1385[4:0];
    assign _3902 = _3900 == _2659;
    assign _3897 = _1385[5:5];
    assign _3899 = _3897 == _1121;
    assign _3903 = _3899 & _3902;
    assign _3906 = _3903 & _3905;
    assign _3907 = _3906 ? _1315 : _3867;
    assign _3908 = _3533 ? _3907 : _3867;
    assign _129 = _3908;
    always @(posedge _331) begin
        if (_329)
            _3867 <= _1337;
        else
            _3867 <= _129;
    end
    assign _3871 = { _3867,
                     _3870 };
    assign _3916 = _267[0:0];
    assign _3917 = ~ _3916;
    assign _3912 = _1385[4:0];
    assign _3914 = _3912 == _2641;
    assign _3909 = _1385[5:5];
    assign _3911 = _3909 == _1121;
    assign _3915 = _3911 & _3914;
    assign _3918 = _3915 & _3917;
    assign _3919 = _3918 ? _1315 : _3862;
    assign _3920 = _3533 ? _3919 : _3862;
    assign _130 = _3920;
    always @(posedge _331) begin
        if (_329)
            _3862 <= _1337;
        else
            _3862 <= _130;
    end
    assign _3928 = _267[0:0];
    assign _3929 = ~ _3928;
    assign _3924 = _1385[4:0];
    assign _3926 = _3924 == _2647;
    assign _3921 = _1385[5:5];
    assign _3923 = _3921 == _1121;
    assign _3927 = _3923 & _3926;
    assign _3930 = _3927 & _3929;
    assign _3931 = _3930 ? _1315 : _3859;
    assign _3932 = _3533 ? _3931 : _3859;
    assign _131 = _3932;
    always @(posedge _331) begin
        if (_329)
            _3859 <= _1337;
        else
            _3859 <= _131;
    end
    assign _3863 = { _3859,
                     _3862 };
    assign _3971 = g_crc[31:16];
    assign _3972 = _3971 ^ _3863;
    assign _3973 = _3972 & _3871;
    assign _3975 = _3973 == _1228;
    assign _3946 = _2004 == _3945;
    assign _3947 = ~ _3946;
    assign _3949 = _3939 ? _3948 : g_crc_bad_0;
    assign _3950 = _1863 ? _3949 : g_crc_bad_0;
    assign _3951 = _3384 ? g_crc_bad_0 : _3950;
    assign _3952 = _1849 ? _3951 : g_crc_bad_0;
    assign _3954 = _3354 ? _1121 : _3952;
    assign _132 = _3954;
    always @(posedge _331) begin
        if (_329)
            g_crc_bad_0 <= _1121;
        else
            g_crc_bad_0 <= _132;
    end
    assign _3948 = g_crc_bad_0 | _3947;
    assign _3965 = ~ _3948;
    assign _3964 = g_left == _3823;
    assign _3966 = _3964 ? _3965 : _670;
    assign _3967 = _3939 ? _3966 : _670;
    assign _3968 = _1863 ? _3967 : _670;
    assign _3969 = _3384 ? _670 : _3968;
    assign _3970 = _1849 ? _3969 : _670;
    assign _3958 = ~ _3120;
    assign _3956 = ~ _3354;
    assign _3955 = _1904 & _3850;
    assign _3957 = _3955 & _3956;
    assign _3959 = _3957 & _3958;
    assign _133 = _3959;
    always @(posedge _331) begin
        if (_329)
            g_resid_chk_0 <= _1121;
        else
            g_resid_chk_0 <= _133;
    end
    assign _3976 = g_resid_chk_0 ? _3975 : _3970;
    assign _3978 = _3354 ? _1121 : _3976;
    assign _3980 = _3120 ? _1121 : _3978;
    assign _134 = _3980;
    always @(posedge _331) begin
        if (_329)
            _670 <= _1121;
        else
            _670 <= _134;
    end
    assign _3982 = _3250 == _2073;
    assign _3983 = _3982 ? _1315 : _660;
    assign _3984 = _3248 ? _3983 : _660;
    assign _135 = _3984;
    always @(posedge _331) begin
        if (_329)
            _660 <= _1337;
        else
            _660 <= _135;
    end
    assign _661 = _660[6:0];
    assign _657 = _647[7:1];
    assign _662 = _657 == _661;
    assign _654 = 16'b1010110011100001;
    assign _3989 = _655[10:10];
    assign _3988 = _655[12:12];
    assign _3990 = _3988 ^ _3989;
    assign _3987 = _655[13:13];
    assign _3991 = _3987 ^ _3990;
    assign _3986 = _655[15:15];
    assign _3992 = _3986 ^ _3991;
    assign _3985 = _655[14:0];
    assign _3993 = { _3985,
                     _3992 };
    assign _136 = _3993;
    always @(posedge _331) begin
        if (_329)
            _655 <= _654;
        else
            _655 <= _136;
    end
    assign _656 = _655[0:0];
    assign _651 = 6'b100000;
    assign _4012 = _139 + _3823;
    assign _4010 = _139 - _3823;
    assign _4013 = _2523 ? _4012 : _4010;
    assign _2534 = _139 == _2467;
    assign _2535 = ~ _2534;
    assign _3995 = _1299 == _3085;
    assign _3607 = _1286 & _1291;
    assign _3608 = _3607 & _1296;
    assign _3996 = _3608 & _3995;
    assign _3999 = _3996 ? _3326 : _1121;
    assign _137 = _3999;
    always @(posedge _331) begin
        if (_329)
            _2532 <= _1121;
        else
            _2532 <= _137;
    end
    assign _2536 = _2532 & _2535;
    assign _2522 = ~ _652;
    assign _4006 = ~ _4005;
    assign _4002 = _3190 | f_eng_push;
    assign _4000 = _3148 | _3151;
    assign _4001 = _3112 | _4000;
    assign _4003 = _4001 | _4002;
    assign _4007 = _4003 & _4006;
    assign f_rx_push = _4007;
    assign _2523 = f_rx_push & _2522;
    assign _4008 = _2523 ^ _2536;
    assign _4014 = _4008 ? _4013 : _139;
    always @(posedge _331) begin
        if (_329)
            _4017 <= _2467;
        else
            _4017 <= _4014;
    end
    assign _139 = _4017;
    assign _652 = _139 == _651;
    assign _648 = _647[0:0];
    assign _5961 = _643[7:1];
    assign _5962 = { vdd,
                     _5961 };
    assign _5959 = _5951[7:7];
    assign _5958 = _5951[6:6];
    assign _5957 = _5951[5:5];
    assign _5956 = _5951[4:4];
    assign _5955 = _5951[3:3];
    assign _5954 = _5951[2:2];
    assign _5953 = _5951[1:1];
    assign _5952 = _5951[0:0];
    assign _5960 = { _5952,
                     _5953,
                     _5954,
                     _5955,
                     _5956,
                     _5957,
                     _5958,
                     _5959 };
    assign _5944 = _273 + _3823;
    assign _5942 = _273 - _3823;
    assign _5945 = _4042 ? _5944 : _5942;
    assign _3115 = _273 == _651;
    assign _4041 = ~ _3115;
    assign _4038 = ~ _3113;
    assign _4023 = _4020 ? _3326 : _1121;
    assign _140 = _4023;
    always @(posedge _331) begin
        if (_329)
            _3497 <= _1121;
        else
            _3497 <= _140;
    end
    assign _4039 = _3497 & _4038;
    assign _3110 = _1911 & _1741;
    assign _3111 = ~ _3110;
    assign _1947 = ~ _1904;
    assign _1941 = g_bitpos + _3061;
    assign _1936 = ~ _1862;
    assign g_tx_bit = _1926 & _1934;
    assign _1937 = g_tx_bit & _1936;
    assign _1938 = _1937 & g_data_left;
    assign _1939 = _1898 | _1938;
    assign _1942 = _1939 ? _1941 : g_bitpos;
    assign _1944 = _1942 == _1129;
    assign _1945 = ~ _1944;
    assign _1907 = _1906 & _1741;
    assign _1946 = _1907 & _1945;
    assign _1948 = _1946 & _1947;
    always @(posedge _331) begin
        if (_329)
            _1951 <= _1121;
        else
            _1951 <= _1948;
    end
    assign _1903 = g_bitpos == _3097;
    assign _1890 = g_cnt[5:0];
    assign _1895 = _1890 < _1894;
    assign _1896 = ~ _1895;
    assign _1886 = g_cnt[15:6];
    assign _1888 = _1886 == _1133;
    assign _1889 = ~ _1888;
    assign _1897 = _1889 | _1896;
    assign _5926 = ~ _1743;
    assign _5927 = _1741 & _5926;
    assign _5928 = _5927 | _1913;
    assign _5931 = _5928 ? _1328 : _1329;
    assign _5919 = ~ _1934;
    assign _5920 = _1926 & _5919;
    assign _5921 = _667 | _5920;
    assign _5922 = _5921 | _5911;
    assign _5924 = _5922 ? _1329 : _5918;
    assign _5905 = g_run + _3061;
    assign _5902 = g_run + _3061;
    assign _5898 = vdd == g_last;
    assign _5896 = g_run == _1129;
    assign _5897 = ~ _5896;
    assign _5899 = _5897 & _5898;
    assign _5903 = _5899 ? _5902 : _3061;
    assign _5894 = _1853 == _1329;
    assign _5906 = _5894 ? _5905 : _5903;
    assign _5907 = _5906 == _1860;
    assign _5888 = g_run + _3061;
    assign _5884 = gnd == g_last;
    assign _5882 = g_run == _1129;
    assign _5883 = ~ _5882;
    assign _5885 = _5883 & _5884;
    assign _5889 = _5885 ? _5888 : _3061;
    assign _5880 = _1853 == _1329;
    assign _5891 = _5880 ? _1129 : _5889;
    assign _5892 = _5891 == _1860;
    assign _5908 = _2004 ? _5907 : _5892;
    assign _5909 = _1856 & _5908;
    assign _5910 = ~ _5909;
    assign _5876 = g_left == _3823;
    assign _5874 = g_left == _2467;
    assign _5877 = _3939 ? _5876 : _5874;
    assign _5869 = g_cnt + _6208;
    assign _5870 = _5869 == _1883;
    assign _5867 = g_cnt == _1883;
    assign _5871 = _1885 ? _5870 : _5867;
    assign _5865 = ~ _3384;
    assign _5866 = _1849 & _5865;
    assign _5872 = _5866 & _5871;
    assign _5878 = _5872 & _5877;
    assign _5911 = _5878 & _5910;
    assign _5913 = _5911 ? _1387 : _5864;
    assign _5915 = _3384 ? _2223 : _5913;
    assign _5861 = _1934 ? _5859 : _1387;
    assign _5855 = _1768 & _1766;
    assign _5857 = _5855 ? _1329 : g_mode_0;
    assign _5859 = _1915 ? _1329 : _5857;
    assign _5862 = _1926 ? _5861 : _5859;
    assign _4262 = _1934 ? _4261 : _4026;
    assign _4263 = _1926 ? _4262 : _4026;
    assign _141 = _4263;
    always @(posedge _331) begin
        if (_329)
            _4026 <= _1121;
        else
            _4026 <= _141;
    end
    assign _4275 = ~ _4261;
    assign _4273 = ~ f_lane0_out;
    assign _4274 = _4261 ? f_lane0_out : _4273;
    always @* begin
        case (_1769)
        0:
            _4276 <= _4261;
        1:
            _4276 <= _4274;
        2:
            _4276 <= _4275;
        default:
            _4276 <= _4261;
        endcase
    end
    assign _4277 = _1934 ? _4276 : _3326;
    assign _4278 = _1926 ? _4277 : f_lane0_out;
    assign _4270 = ~ _1925;
    assign _4267 = _1769 == _1329;
    assign _4264 = ~ _1741;
    assign _4265 = _1737 & _4264;
    assign _4268 = _4265 & _4267;
    assign _4269 = _4268 & _1848;
    assign _4271 = _4269 & _4270;
    assign _4279 = _4271 ? _4026 : _4278;
    assign _4281 = _3368 ? _3326 : _4279;
    assign _4283 = _1906 ? _3326 : _4281;
    assign _4285 = _3354 ? _3326 : _4283;
    assign _4287 = _3120 ? _3326 : _4285;
    assign _142 = _4287;
    always @(posedge _331) begin
        if (_329)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _142;
    end
    assign _3366 = _1759 == f_lane0_out;
    assign _3367 = ~ _3366;
    assign _1824 = _1809 == _1228;
    assign _1821 = _1820 == _1809;
    assign _1814 = _1778 == _1809;
    assign _1822 = _1813 ? _1821 : _1814;
    assign _1825 = _1774 ? _1824 : _1822;
    assign _1848 = _1743 ? _1847 : _1825;
    assign _3362 = _1769 == _1329;
    assign _3363 = ~ _3362;
    assign _3359 = ~ _1743;
    assign _3357 = _1740[6:6];
    assign _5829 = ~ _1449;
    assign _5830 = _1447 & _5829;
    assign _5831 = _5830 | _1619;
    assign _5834 = _5831 ? _1328 : _1329;
    assign _5822 = ~ _1640;
    assign _5823 = _1632 & _5822;
    assign _5824 = _681 | _5823;
    assign _5825 = _5824 | _5814;
    assign _5827 = _5825 ? _1329 : _5821;
    assign _5808 = g_run_0 + _3061;
    assign _5805 = g_run_0 + _3061;
    assign _5801 = vdd == g_last_0;
    assign _5799 = g_run_0 == _1129;
    assign _5800 = ~ _5799;
    assign _5802 = _5800 & _5801;
    assign _5806 = _5802 ? _5805 : _3061;
    assign _5797 = _1559 == _1329;
    assign _5809 = _5797 ? _5808 : _5806;
    assign _5810 = _5809 == _1566;
    assign _5791 = g_run_0 + _3061;
    assign _5787 = gnd == g_last_0;
    assign _5785 = g_run_0 == _1129;
    assign _5786 = ~ _5785;
    assign _5788 = _5786 & _5787;
    assign _5792 = _5788 ? _5791 : _3061;
    assign _5783 = _1559 == _1329;
    assign _5794 = _5783 ? _1129 : _5792;
    assign _5795 = _5794 == _1566;
    assign _5811 = _1729 ? _5810 : _5795;
    assign _5812 = _1562 & _5811;
    assign _5813 = ~ _5812;
    assign _5779 = g_left_0 == _3823;
    assign _5777 = g_left_0 == _2467;
    assign _5780 = _3799 ? _5779 : _5777;
    assign _5772 = g_cnt_0 + _6208;
    assign _5773 = _5772 == _1589;
    assign _5770 = g_cnt_0 == _1589;
    assign _5774 = _1591 ? _5773 : _5770;
    assign _5768 = ~ _3423;
    assign _5769 = _1555 & _5768;
    assign _5775 = _5769 & _5774;
    assign _5781 = _5775 & _5780;
    assign _5814 = _5781 & _5813;
    assign _5816 = _5814 ? _1387 : _5767;
    assign _5818 = _3423 ? _2223 : _5816;
    assign _5764 = _1640 ? _5762 : _1387;
    assign _5758 = _1474 & _1472;
    assign _5760 = _5758 ? _1329 : g_mode;
    assign _5762 = _1621 ? _1329 : _5760;
    assign _5765 = _1632 ? _5764 : _5762;
    assign _4318 = _1640 ? _4317 : _4290;
    assign _4319 = _1632 ? _4318 : _4290;
    assign _143 = _4319;
    always @(posedge _331) begin
        if (_329)
            _4290 <= _1121;
        else
            _4290 <= _143;
    end
    assign _4331 = ~ _4317;
    assign _4329 = ~ f_lane1_out;
    assign _4330 = _4317 ? f_lane1_out : _4329;
    always @* begin
        case (_1475)
        0:
            _4332 <= _4317;
        1:
            _4332 <= _4330;
        2:
            _4332 <= _4331;
        default:
            _4332 <= _4317;
        endcase
    end
    assign _4333 = _1640 ? _4332 : _3326;
    assign _4334 = _1632 ? _4333 : f_lane1_out;
    assign _4326 = ~ _1631;
    assign _4323 = _1475 == _1329;
    assign _4320 = ~ _1447;
    assign _4321 = _1443 & _4320;
    assign _4324 = _4321 & _4323;
    assign _4325 = _4324 & _1554;
    assign _4327 = _4325 & _4326;
    assign _4335 = _4327 ? _4290 : _4334;
    assign _4337 = _3407 ? _3326 : _4335;
    assign _4339 = _1612 ? _3326 : _4337;
    assign _4341 = _3393 ? _3326 : _4339;
    assign _4343 = _3162 ? _3326 : _4341;
    assign _144 = _4343;
    always @(posedge _331) begin
        if (_329)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _144;
    end
    assign _3405 = _1465 == f_lane1_out;
    assign _3406 = ~ _3405;
    assign _3401 = _1475 == _1329;
    assign _3402 = ~ _3401;
    assign _3398 = ~ _1449;
    assign _3396 = _1446[6:6];
    assign _3394 = ~ _1447;
    assign _3395 = _1443 & _3394;
    assign _3397 = _3395 & _3396;
    assign _3399 = _3397 & _3398;
    assign _3403 = _3399 & _3402;
    assign _3404 = _3403 & _1554;
    assign _3407 = _3404 & _3406;
    assign _5767 = _3407 ? _2223 : _5765;
    assign _1530 = _1515 == _1228;
    assign _1527 = _1526 == _1515;
    assign _1520 = _1484 == _1515;
    assign _1518 = ~ _1474;
    assign _1509 = _1492[15:2];
    assign _1510 = { _2223,
                     _1509 };
    assign _1506 = _1492[15:1];
    assign _1507 = { _1121,
                     _1506 };
    assign _1511 = _1507 + _1510;
    assign _1503 = _1492[15:1];
    assign _1504 = { _1121,
                     _1503 };
    assign _1501 = _1447 & _1477;
    assign _1512 = _1501 ? _1511 : _1504;
    always @(posedge _331) begin
        if (_329)
            _1515 <= _1228;
        else
            _1515 <= _1512;
    end
    assign _1516 = _1484 < _1515;
    assign _1493 = _1492[15:2];
    assign _1494 = { _2223,
                     _1493 };
    always @(posedge _331) begin
        if (_329)
            _1497 <= _1228;
        else
            _1497 <= _1494;
    end
    assign _5722 = ~ _1474;
    assign _5723 = _1517 & _5722;
    assign _5724 = _5723 ? _1526 : _1484;
    assign _5726 = _1480 ? _1228 : _5724;
    assign _5728 = _5726 + _6208;
    assign _4389 = _4383 == _1188;
    assign _4385 = { gnd,
                     _1526 };
    assign _4386 = _4385 == _4383;
    assign _4379 = { gnd,
                     _1492 };
    always @(posedge _331) begin
        if (_329)
            _4382 <= _1188;
        else
            _4382 <= _4379;
    end
    assign _4374 = 17'b00000000000000001;
    assign _4373 = { gnd,
                     _1492 };
    assign _4375 = _4373 - _4374;
    always @(posedge _331) begin
        if (_329)
            _4378 <= _1188;
        else
            _4378 <= _4375;
    end
    assign _4354 = _267[1:1];
    assign _4355 = ~ _4354;
    assign _4350 = _1385[4:0];
    assign _4352 = _4350 == _2557;
    assign _4347 = _1385[5:5];
    assign _4349 = _4347 == _3326;
    assign _4353 = _4349 & _4352;
    assign _4356 = _4353 & _4355;
    assign _4357 = _4356 ? _1315 : _4346;
    assign _4358 = _3533 ? _4357 : _4346;
    assign _145 = _4358;
    always @(posedge _331) begin
        if (_329)
            _4346 <= _1337;
        else
            _4346 <= _145;
    end
    assign _4393 = { gnd,
                     _4346 };
    assign _4395 = _4394[7:0];
    assign _4396 = _4391 ? _4395 : _4367;
    assign _4397 = _4364 ? _4396 : _4367;
    assign _4399 = _3393 ? _1337 : _4397;
    assign _146 = _4399;
    always @(posedge _331) begin
        if (_329)
            _4367 <= _1337;
        else
            _4367 <= _146;
    end
    assign _4392 = { gnd,
                     _4367 };
    assign _4394 = _4392 + _4393;
    assign _4400 = _4394[8:8];
    assign _4401 = _4391 ? _4400 : _4372;
    assign _4402 = _4364 ? _4401 : _4372;
    assign _4404 = _3393 ? _1121 : _4402;
    assign _147 = _4404;
    always @(posedge _331) begin
        if (_329)
            _4372 <= _1121;
        else
            _4372 <= _147;
    end
    assign _4383 = _4372 ? _4382 : _4378;
    assign _4369 = { gnd,
                     _1484 };
    assign _4384 = _4369 == _4383;
    assign _4387 = _1519 ? _4386 : _4384;
    assign _4390 = _1480 ? _4389 : _4387;
    assign _4368 = ~ _1449;
    assign _4391 = _4368 & _4390;
    assign _5730 = _4391 ? _1228 : _5728;
    assign _4363 = ~ _1449;
    assign _5708 = ~ _1714;
    assign _5701 = _2150 ? _3326 : _2145;
    assign _3315 = ~ _3314;
    assign _3308 = g_bitpos_0 == _1129;
    assign _1566 = _1558[4:2];
    assign _5654 = g_run_0 + _3061;
    assign _5655 = _1729 ? _5654 : _1129;
    assign _5650 = g_run_0 + _3061;
    assign _5646 = _1729 == g_last_0;
    assign _5644 = g_run_0 == _1129;
    assign _5645 = ~ _5644;
    assign _5647 = _5645 & _5646;
    assign _5651 = _5647 ? _5650 : _3061;
    assign _5642 = _1559 == _1329;
    assign _5656 = _5642 ? _5655 : _5651;
    assign _5657 = _3423 ? _5640 : _5656;
    assign _5636 = g_run_0 + _3061;
    assign _5637 = _4317 ? _5636 : _1129;
    assign _5632 = g_run_0 + _3061;
    assign _5628 = _4317 == g_last_0;
    assign _5626 = g_run_0 == _1129;
    assign _5627 = ~ _5626;
    assign _5629 = _5627 & _5628;
    assign _5633 = _5629 ? _5632 : _3061;
    assign _5624 = _1559 == _1329;
    assign _5638 = _5624 ? _5637 : _5633;
    assign _4424 = _4423 ? _4421 : g_lim;
    assign _4425 = g_len_cap ? _4424 : g_lim;
    assign _148 = _4425;
    always @(posedge _331) begin
        if (_329)
            g_lim <= _1337;
        else
            g_lim <= _148;
    end
    assign _1588 = { _1337,
                     g_lim };
    assign _4433 = _267[1:1];
    assign _4434 = ~ _4433;
    assign _4429 = _1385[4:0];
    assign _4431 = _4429 == _2665;
    assign _4426 = _1385[5:5];
    assign _4428 = _4426 == _3326;
    assign _4432 = _4428 & _4431;
    assign _4435 = _4432 & _4434;
    assign _4436 = _4435 ? _1315 : _1582;
    assign _4437 = _3533 ? _4436 : _1582;
    assign _149 = _4437;
    always @(posedge _331) begin
        if (_329)
            _1582 <= _1337;
        else
            _1582 <= _149;
    end
    assign _4445 = _267[1:1];
    assign _4446 = ~ _4445;
    assign _4441 = _1385[4:0];
    assign _4443 = _4441 == _2671;
    assign _4438 = _1385[5:5];
    assign _4440 = _4438 == _3326;
    assign _4444 = _4440 & _4443;
    assign _4447 = _4444 & _4446;
    assign _4448 = _4447 ? _1315 : _1579;
    assign _4449 = _3533 ? _4448 : _1579;
    assign _150 = _4449;
    always @(posedge _331) begin
        if (_329)
            _1579 <= _1337;
        else
            _1579 <= _150;
    end
    assign _1583 = { _1579,
                     _1582 };
    assign _3715 = g_sr[14:0];
    assign _3716 = { _3715,
                     _1729 };
    assign _4450 = _1569 ? _3716 : g_sr;
    assign _4451 = _3423 ? g_sr : _4450;
    assign _4452 = _1555 ? _4451 : g_sr;
    assign _4454 = _3393 ? _1228 : _4452;
    assign _151 = _4454;
    always @(posedge _331) begin
        if (_329)
            g_sr <= _1228;
        else
            g_sr <= _151;
    end
    assign _4416 = g_sr[3:0];
    assign _4462 = _267[1:1];
    assign _4463 = ~ _4462;
    assign _4458 = _1385[4:0];
    assign _4460 = _4458 == _2683;
    assign _4455 = _1385[5:5];
    assign _4457 = _4455 == _3326;
    assign _4461 = _4457 & _4460;
    assign _4464 = _4461 & _4463;
    assign _4465 = _4464 ? _1315 : _4414;
    assign _4466 = _3533 ? _4465 : _4414;
    assign _152 = _4466;
    always @(posedge _331) begin
        if (_329)
            _4414 <= _1337;
        else
            _4414 <= _152;
    end
    assign _4415 = _4414[3:0];
    assign _4417 = _4415 < _4416;
    assign _4418 = _4417 ? _4415 : _4416;
    assign _4420 = { _1121,
                     _4418,
                     _1129 };
    assign _4410 = { _2223,
                     _1600 };
    assign _4421 = _4410 + _4420;
    assign _4422 = { _1337,
                     _4421 };
    assign _4423 = _4422 < _1583;
    assign _4492 = _4423 ? _3326 : g_len_known;
    assign _4474 = g_cnt_0[5:0];
    assign _4479 = _4474 == _4478;
    assign _4470 = g_cnt_0[15:6];
    assign _4472 = _4470 == _1133;
    assign _4468 = ~ _3710;
    assign _4467 = _1599[7:7];
    assign _4469 = _4467 & _4468;
    assign _4473 = _4469 & _4472;
    assign _4480 = _4473 & _4479;
    assign _4482 = _4480 ? _3326 : g_len_cap;
    assign _4483 = _1591 ? _4482 : g_len_cap;
    assign _4484 = _1569 ? _4483 : g_len_cap;
    assign _4485 = _3423 ? g_len_cap : _4484;
    assign _4486 = _1555 ? _4485 : g_len_cap;
    assign _4488 = g_len_cap ? _1121 : _4486;
    assign _4490 = _3393 ? _1121 : _4488;
    assign _153 = _4490;
    always @(posedge _331) begin
        if (_329)
            g_len_cap <= _1121;
        else
            g_len_cap <= _153;
    end
    assign _4493 = g_len_cap ? _4492 : g_len_known;
    assign _4495 = _3393 ? _1121 : _4493;
    assign _154 = _4495;
    always @(posedge _331) begin
        if (_329)
            g_len_known <= _1121;
        else
            g_len_known <= _154;
    end
    assign _1589 = g_len_known ? _1588 : _1583;
    assign _5616 = g_cnt_0 + _6208;
    assign _5617 = _1591 ? _5616 : _5614;
    assign _5618 = _1569 ? _5617 : _5614;
    assign _5599 = _3423 ? _5598 : _1729;
    assign _4314 = _4306[7:7];
    assign _4313 = _4306[6:6];
    assign _4312 = _4306[5:5];
    assign _4311 = _4306[4:4];
    assign _4310 = _4306[3:3];
    assign _4309 = _4306[2:2];
    assign _4308 = _4306[1:1];
    assign _4304 = _4296[7:7];
    assign _4303 = _4296[6:6];
    assign _4302 = _4296[5:5];
    assign _4301 = _4296[4:4];
    assign _4300 = _4296[3:3];
    assign _4299 = _4296[2:2];
    assign _4298 = _4296[1:1];
    assign _4499 = _2150 ? _2520 : _4498;
    assign _155 = _4499;
    always @(posedge _331) begin
        if (_329)
            _4498 <= _1337;
        else
            _4498 <= _155;
    end
    assign _156 = _4498;
    assign _4233 = _4045 == _2731;
    assign _4234 = _4042 & _4233;
    always @(posedge _331) begin
        if (_329)
            _4235 <= _1337;
        else
            if (_4234)
                _4235 <= _4035;
    end
    assign _4227 = _4045 == _2725;
    assign _4228 = _4042 & _4227;
    always @(posedge _331) begin
        if (_329)
            _4229 <= _1337;
        else
            if (_4228)
                _4229 <= _4035;
    end
    assign _4221 = _4045 == _2719;
    assign _4222 = _4042 & _4221;
    always @(posedge _331) begin
        if (_329)
            _4223 <= _1337;
        else
            if (_4222)
                _4223 <= _4035;
    end
    assign _4215 = _4045 == _2713;
    assign _4216 = _4042 & _4215;
    always @(posedge _331) begin
        if (_329)
            _4217 <= _1337;
        else
            if (_4216)
                _4217 <= _4035;
    end
    assign _4209 = _4045 == _2707;
    assign _4210 = _4042 & _4209;
    always @(posedge _331) begin
        if (_329)
            _4211 <= _1337;
        else
            if (_4210)
                _4211 <= _4035;
    end
    assign _4203 = _4045 == _2701;
    assign _4204 = _4042 & _4203;
    always @(posedge _331) begin
        if (_329)
            _4205 <= _1337;
        else
            if (_4204)
                _4205 <= _4035;
    end
    assign _4197 = _4045 == _2695;
    assign _4198 = _4042 & _4197;
    always @(posedge _331) begin
        if (_329)
            _4199 <= _1337;
        else
            if (_4198)
                _4199 <= _4035;
    end
    assign _4191 = _4045 == _2689;
    assign _4192 = _4042 & _4191;
    always @(posedge _331) begin
        if (_329)
            _4193 <= _1337;
        else
            if (_4192)
                _4193 <= _4035;
    end
    assign _4185 = _4045 == _2683;
    assign _4186 = _4042 & _4185;
    always @(posedge _331) begin
        if (_329)
            _4187 <= _1337;
        else
            if (_4186)
                _4187 <= _4035;
    end
    assign _4179 = _4045 == _2677;
    assign _4180 = _4042 & _4179;
    always @(posedge _331) begin
        if (_329)
            _4181 <= _1337;
        else
            if (_4180)
                _4181 <= _4035;
    end
    assign _4173 = _4045 == _2671;
    assign _4174 = _4042 & _4173;
    always @(posedge _331) begin
        if (_329)
            _4175 <= _1337;
        else
            if (_4174)
                _4175 <= _4035;
    end
    assign _4167 = _4045 == _2665;
    assign _4168 = _4042 & _4167;
    always @(posedge _331) begin
        if (_329)
            _4169 <= _1337;
        else
            if (_4168)
                _4169 <= _4035;
    end
    assign _4161 = _4045 == _2659;
    assign _4162 = _4042 & _4161;
    always @(posedge _331) begin
        if (_329)
            _4163 <= _1337;
        else
            if (_4162)
                _4163 <= _4035;
    end
    assign _4155 = _4045 == _2653;
    assign _4156 = _4042 & _4155;
    always @(posedge _331) begin
        if (_329)
            _4157 <= _1337;
        else
            if (_4156)
                _4157 <= _4035;
    end
    assign _4149 = _4045 == _2647;
    assign _4150 = _4042 & _4149;
    always @(posedge _331) begin
        if (_329)
            _4151 <= _1337;
        else
            if (_4150)
                _4151 <= _4035;
    end
    assign _4143 = _4045 == _2641;
    assign _4144 = _4042 & _4143;
    always @(posedge _331) begin
        if (_329)
            _4145 <= _1337;
        else
            if (_4144)
                _4145 <= _4035;
    end
    assign _4137 = _4045 == _2635;
    assign _4138 = _4042 & _4137;
    always @(posedge _331) begin
        if (_329)
            _4139 <= _1337;
        else
            if (_4138)
                _4139 <= _4035;
    end
    assign _4131 = _4045 == _2629;
    assign _4132 = _4042 & _4131;
    always @(posedge _331) begin
        if (_329)
            _4133 <= _1337;
        else
            if (_4132)
                _4133 <= _4035;
    end
    assign _4125 = _4045 == _2623;
    assign _4126 = _4042 & _4125;
    always @(posedge _331) begin
        if (_329)
            _4127 <= _1337;
        else
            if (_4126)
                _4127 <= _4035;
    end
    assign _4119 = _4045 == _2617;
    assign _4120 = _4042 & _4119;
    always @(posedge _331) begin
        if (_329)
            _4121 <= _1337;
        else
            if (_4120)
                _4121 <= _4035;
    end
    assign _4113 = _4045 == _2611;
    assign _4114 = _4042 & _4113;
    always @(posedge _331) begin
        if (_329)
            _4115 <= _1337;
        else
            if (_4114)
                _4115 <= _4035;
    end
    assign _4107 = _4045 == _2605;
    assign _4108 = _4042 & _4107;
    always @(posedge _331) begin
        if (_329)
            _4109 <= _1337;
        else
            if (_4108)
                _4109 <= _4035;
    end
    assign _4101 = _4045 == _2599;
    assign _4102 = _4042 & _4101;
    always @(posedge _331) begin
        if (_329)
            _4103 <= _1337;
        else
            if (_4102)
                _4103 <= _4035;
    end
    assign _4095 = _4045 == _2593;
    assign _4096 = _4042 & _4095;
    always @(posedge _331) begin
        if (_329)
            _4097 <= _1337;
        else
            if (_4096)
                _4097 <= _4035;
    end
    assign _4089 = _4045 == _2587;
    assign _4090 = _4042 & _4089;
    always @(posedge _331) begin
        if (_329)
            _4091 <= _1337;
        else
            if (_4090)
                _4091 <= _4035;
    end
    assign _4083 = _4045 == _2581;
    assign _4084 = _4042 & _4083;
    always @(posedge _331) begin
        if (_329)
            _4085 <= _1337;
        else
            if (_4084)
                _4085 <= _4035;
    end
    assign _4077 = _4045 == _2575;
    assign _4078 = _4042 & _4077;
    always @(posedge _331) begin
        if (_329)
            _4079 <= _1337;
        else
            if (_4078)
                _4079 <= _4035;
    end
    assign _4071 = _4045 == _2569;
    assign _4072 = _4042 & _4071;
    always @(posedge _331) begin
        if (_329)
            _4073 <= _1337;
        else
            if (_4072)
                _4073 <= _4035;
    end
    assign _4065 = _4045 == _2563;
    assign _4066 = _4042 & _4065;
    always @(posedge _331) begin
        if (_329)
            _4067 <= _1337;
        else
            if (_4066)
                _4067 <= _4035;
    end
    assign _4059 = _4045 == _2557;
    assign _4060 = _4042 & _4059;
    always @(posedge _331) begin
        if (_329)
            _4061 <= _1337;
        else
            if (_4060)
                _4061 <= _4035;
    end
    assign _4053 = _4045 == _2551;
    assign _4054 = _4042 & _4053;
    always @(posedge _331) begin
        if (_329)
            _4055 <= _1337;
        else
            if (_4054)
                _4055 <= _4035;
    end
    assign _4501 = _4045 + _2551;
    assign _4502 = _4042 ? _4501 : _4045;
    assign _157 = _4502;
    always @(posedge _331) begin
        if (_329)
            _4045 <= _2545;
        else
            _4045 <= _157;
    end
    assign _4047 = _4045 == _2545;
    assign _4048 = _4042 & _4047;
    assign f_pkt_pd0 = _1904 ? _2008 : g_byte;
    assign _4510 = _4509 ? f_pkt_pd1 : _4507;
    assign _4508 = _4504 ? f_pkt_pd1 : _4507;
    assign _4511 = _3155 ? _4510 : _4508;
    assign _158 = _4511;
    always @(posedge _331) begin
        if (_329)
            _4507 <= _1337;
        else
            _4507 <= _158;
    end
    assign f_pkt_pd1 = _1610 ? _1733 : g_byte_0;
    assign _4552 = _3148 ? _4507 : f_pkt_pd1;
    assign _4519 = _4518 ? _647 : _4516;
    assign _4517 = _4513 ? _647 : _4516;
    assign _4520 = _3210 ? _4519 : _4517;
    assign _159 = _4520;
    always @(posedge _331) begin
        if (_329)
            _4516 <= _1337;
        else
            _4516 <= _159;
    end
    assign _4537 = _647[6:0];
    assign _4538 = { _4537,
                     _4534 };
    assign _4535 = _647[7:1];
    assign _4533 = _361[7:7];
    assign _4532 = _361[6:6];
    assign _4531 = _361[5:5];
    assign _4530 = _361[4:4];
    assign _4529 = _361[3:3];
    assign _4528 = _361[2:2];
    assign _4527 = _361[1:1];
    assign _4526 = _361[0:0];
    assign _4524 = _766[102:100];
    assign _4523 = _760[102:100];
    assign _4522 = _754[102:100];
    assign _4521 = _354[102:100];
    always @* begin
        case (f_winner)
        0:
            _4525 <= _4521;
        1:
            _4525 <= _4522;
        2:
            _4525 <= _4523;
        default:
            _4525 <= _4524;
        endcase
    end
    always @* begin
        case (_4525)
        0:
            _4534 <= _4526;
        1:
            _4534 <= _4527;
        2:
            _4534 <= _4528;
        3:
            _4534 <= _4529;
        4:
            _4534 <= _4530;
        5:
            _4534 <= _4531;
        6:
            _4534 <= _4532;
        default:
            _4534 <= _4533;
        endcase
    end
    assign _4536 = { _4534,
                     _4535 };
    always @* begin
        case (_3197)
        0:
            _4539 <= _647;
        1:
            _4539 <= _4536;
        2:
            _4539 <= _4538;
        default:
            _4539 <= _647;
        endcase
    end
    assign _4540 = _2222 ? _4539 : _647;
    assign _160 = _4540;
    always @(posedge _331) begin
        if (_329)
            _647 <= _1337;
        else
            _647 <= _160;
    end
    assign _4518 = _3190 & f_eng_push;
    assign _4544 = _4518 ? _3190 : _1121;
    assign _4512 = ~ _3190;
    assign _4513 = _4512 & f_eng_push;
    assign _4542 = _4513 ? _3326 : _3190;
    assign _3194 = _766[97:96];
    assign _3193 = _760[97:96];
    assign _3192 = _754[97:96];
    assign _3191 = _354[97:96];
    always @* begin
        case (f_winner)
        0:
            _3195 <= _3191;
        1:
            _3195 <= _3192;
        2:
            _3195 <= _3193;
        default:
            _3195 <= _3194;
        endcase
    end
    assign _3197 = _2221 ? _2223 : _3195;
    assign _3199 = _3197 == _1387;
    assign _3200 = _2222 & _3199;
    always @(posedge _331) begin
        if (_329)
            f_eng_push <= _1121;
        else
            f_eng_push <= _3200;
    end
    assign _3209 = _3190 | f_eng_push;
    assign _3206 = _3148 | _3151;
    assign _3207 = ~ _3206;
    assign _3205 = ~ _3112;
    assign _3208 = _3205 & _3207;
    assign _3210 = _3208 & _3209;
    assign _4545 = _3210 ? _4544 : _4542;
    assign _161 = _4545;
    always @(posedge _331) begin
        if (_329)
            _3190 <= _1121;
        else
            _3190 <= _161;
    end
    assign _4551 = _3190 ? _4516 : _647;
    assign _4509 = _3148 & _3151;
    assign _4549 = _4509 ? _3148 : _1121;
    assign _3149 = _1617 & _1447;
    assign _3150 = ~ _3149;
    assign _3151 = _1658 & _3150;
    assign _4503 = ~ _3148;
    assign _4504 = _4503 & _3151;
    assign _4547 = _4504 ? _3326 : _3148;
    assign _4550 = _3155 ? _4549 : _4547;
    assign _162 = _4550;
    always @(posedge _331) begin
        if (_329)
            _3148 <= _1121;
        else
            _3148 <= _162;
    end
    assign _3154 = _3148 | _3151;
    assign _3153 = ~ _3112;
    assign _3155 = _3153 & _3154;
    assign _4553 = _3155 ? _4552 : _4551;
    assign _4554 = _3112 ? f_pkt_pd0 : _4553;
    assign _163 = _4554;
    assign _164 = _163;
    assign _4019 = _1299 == _3079;
    assign _4020 = _1298 & _4019;
    assign _4555 = _4020 ? _1315 : _4034;
    assign _165 = _4555;
    always @(posedge _331) begin
        if (_329)
            _4034 <= _1337;
        else
            _4034 <= _165;
    end
    assign _4035 = _272 ? _164 : _4034;
    always @(posedge _331) begin
        if (_329)
            _4049 <= _1337;
        else
            if (_4048)
                _4049 <= _4035;
    end
    assign _5347 = _4031 + _2551;
    assign _5344 = ~ _650;
    assign _3317 = ~ _1447;
    assign _3318 = _1617 & _3317;
    assign _3319 = ~ _3318;
    assign _3320 = _3316 & _3319;
    assign _3301 = ~ _1741;
    assign _3302 = _1911 & _3301;
    assign _3303 = ~ _3302;
    assign _3299 = ~ _3298;
    assign _3292 = g_bitpos == _1129;
    assign _1860 = _1852[4:2];
    assign _4962 = g_run + _3061;
    assign _4963 = _2004 ? _4962 : _1129;
    assign _4958 = g_run + _3061;
    assign _4954 = _2004 == g_last;
    assign _4952 = g_run == _1129;
    assign _4953 = ~ _4952;
    assign _4955 = _4953 & _4954;
    assign _4959 = _4955 ? _4958 : _3061;
    assign _4950 = _1853 == _1329;
    assign _4964 = _4950 ? _4963 : _4959;
    assign _4965 = _3384 ? _4948 : _4964;
    assign _4944 = g_run + _3061;
    assign _4945 = _4261 ? _4944 : _1129;
    assign _4940 = g_run + _3061;
    assign _4936 = _4261 == g_last;
    assign _4934 = g_run == _1129;
    assign _4935 = ~ _4934;
    assign _4937 = _4935 & _4936;
    assign _4941 = _4937 ? _4940 : _3061;
    assign _4932 = _1853 == _1329;
    assign _4946 = _4932 ? _4945 : _4941;
    assign _4575 = _4574 ? _4572 : g_lim_0;
    assign _4576 = g_len_cap_0 ? _4575 : g_lim_0;
    assign _166 = _4576;
    always @(posedge _331) begin
        if (_329)
            g_lim_0 <= _1337;
        else
            g_lim_0 <= _166;
    end
    assign _1882 = { _1337,
                     g_lim_0 };
    assign _4584 = _267[0:0];
    assign _4585 = ~ _4584;
    assign _4580 = _1385[4:0];
    assign _4582 = _4580 == _2665;
    assign _4577 = _1385[5:5];
    assign _4579 = _4577 == _1121;
    assign _4583 = _4579 & _4582;
    assign _4586 = _4583 & _4585;
    assign _4587 = _4586 ? _1315 : _1876;
    assign _4588 = _3533 ? _4587 : _1876;
    assign _167 = _4588;
    always @(posedge _331) begin
        if (_329)
            _1876 <= _1337;
        else
            _1876 <= _167;
    end
    assign _4596 = _267[0:0];
    assign _4597 = ~ _4596;
    assign _4592 = _1385[4:0];
    assign _4594 = _4592 == _2671;
    assign _4589 = _1385[5:5];
    assign _4591 = _4589 == _1121;
    assign _4595 = _4591 & _4594;
    assign _4598 = _4595 & _4597;
    assign _4599 = _4598 ? _1315 : _1873;
    assign _4600 = _3533 ? _4599 : _1873;
    assign _168 = _4600;
    always @(posedge _331) begin
        if (_329)
            _1873 <= _1337;
        else
            _1873 <= _168;
    end
    assign _1877 = { _1873,
                     _1876 };
    assign _3855 = g_sr_0[14:0];
    assign _3856 = { _3855,
                     _2004 };
    assign _4601 = _1863 ? _3856 : g_sr_0;
    assign _4602 = _3384 ? g_sr_0 : _4601;
    assign _4603 = _1849 ? _4602 : g_sr_0;
    assign _4605 = _3354 ? _1228 : _4603;
    assign _169 = _4605;
    always @(posedge _331) begin
        if (_329)
            g_sr_0 <= _1228;
        else
            g_sr_0 <= _169;
    end
    assign _4567 = g_sr_0[3:0];
    assign _4613 = _267[0:0];
    assign _4614 = ~ _4613;
    assign _4609 = _1385[4:0];
    assign _4611 = _4609 == _2683;
    assign _4606 = _1385[5:5];
    assign _4608 = _4606 == _1121;
    assign _4612 = _4608 & _4611;
    assign _4615 = _4612 & _4614;
    assign _4616 = _4615 ? _1315 : _4565;
    assign _4617 = _3533 ? _4616 : _4565;
    assign _170 = _4617;
    always @(posedge _331) begin
        if (_329)
            _4565 <= _1337;
        else
            _4565 <= _170;
    end
    assign _4566 = _4565[3:0];
    assign _4568 = _4566 < _4567;
    assign _4569 = _4568 ? _4566 : _4567;
    assign _4571 = { _1121,
                     _4569,
                     _1129 };
    assign _1894 = _1893[5:0];
    assign _4561 = { _2223,
                     _1894 };
    assign _4572 = _4561 + _4571;
    assign _4573 = { _1337,
                     _4572 };
    assign _4574 = _4573 < _1877;
    assign _4643 = _4574 ? _3326 : g_len_known_0;
    assign _4625 = g_cnt[5:0];
    assign _4630 = _4625 == _4629;
    assign _4621 = g_cnt[15:6];
    assign _4623 = _4621 == _1133;
    assign _4619 = ~ _3850;
    assign _4618 = _1893[7:7];
    assign _4620 = _4618 & _4619;
    assign _4624 = _4620 & _4623;
    assign _4631 = _4624 & _4630;
    assign _4633 = _4631 ? _3326 : g_len_cap_0;
    assign _4634 = _1885 ? _4633 : g_len_cap_0;
    assign _4635 = _1863 ? _4634 : g_len_cap_0;
    assign _4636 = _3384 ? g_len_cap_0 : _4635;
    assign _4637 = _1849 ? _4636 : g_len_cap_0;
    assign _4639 = g_len_cap_0 ? _1121 : _4637;
    assign _4641 = _3354 ? _1121 : _4639;
    assign _171 = _4641;
    always @(posedge _331) begin
        if (_329)
            g_len_cap_0 <= _1121;
        else
            g_len_cap_0 <= _171;
    end
    assign _4644 = g_len_cap_0 ? _4643 : g_len_known_0;
    assign _4646 = _3354 ? _1121 : _4644;
    assign _172 = _4646;
    always @(posedge _331) begin
        if (_329)
            g_len_known_0 <= _1121;
        else
            g_len_known_0 <= _172;
    end
    assign _1883 = g_len_known_0 ? _1882 : _1877;
    assign _4924 = g_cnt + _6208;
    assign _4925 = _1885 ? _4924 : _4922;
    assign _4926 = _1863 ? _4925 : _4922;
    assign _4907 = _3384 ? _4906 : _2004;
    assign _4258 = _4250[7:7];
    assign _4257 = _4250[6:6];
    assign _4256 = _4250[5:5];
    assign _4255 = _4250[4:4];
    assign _4254 = _4250[3:3];
    assign _4253 = _4250[2:2];
    assign _4252 = _4250[1:1];
    assign _4248 = _4240[7:7];
    assign _4247 = _4240[6:6];
    assign _4246 = _4240[5:5];
    assign _4245 = _4240[4:4];
    assign _4244 = _4240[3:3];
    assign _4243 = _4240[2:2];
    assign _4242 = _4240[1:1];
    assign _2519 = _304[127:120];
    assign _2518 = _304[119:112];
    assign _2517 = _304[111:104];
    assign _2516 = _304[103:96];
    assign _2515 = _304[95:88];
    assign _2514 = _304[87:80];
    assign _2513 = _304[79:72];
    assign _2512 = _304[71:64];
    assign _2511 = _304[63:56];
    assign _2510 = _304[55:48];
    assign _2509 = _304[47:40];
    assign _2508 = _304[39:32];
    assign _2507 = _304[31:24];
    assign _2506 = _304[23:16];
    assign _2505 = _304[15:8];
    assign _2504 = _304[7:0];
    always @* begin
        case (_1683)
        0:
            _2020 <= f_pkt_wa0;
        1:
            _2020 <= f_pkt_wa1;
        2:
            _2020 <= _2019;
        default:
            _2020 <= _2019;
        endcase
    end
    assign _2183 = f_pkt_addr0[11:0];
    assign _4647 = f_pkt_addr0[11:0];
    assign _4648 = f_pkt_acc0 ? _4647 : f_pkt_wa0;
    assign _173 = _4648;
    always @(posedge _331) begin
        if (_329)
            f_pkt_wa0 <= _1344;
        else
            f_pkt_wa0 <= _173;
    end
    assign _2184 = f_pkt_tx_req0 ? _2183 : f_pkt_wa0;
    assign _2180 = f_pkt_addr1[11:0];
    assign _4649 = f_pkt_addr1[11:0];
    assign _4650 = f_pkt_acc1 ? _4649 : f_pkt_wa1;
    assign _174 = _4650;
    always @(posedge _331) begin
        if (_329)
            f_pkt_wa1 <= _1344;
        else
            f_pkt_wa1 <= _174;
    end
    assign _2181 = f_pkt_tx_req1 ? _2180 : f_pkt_wa1;
    assign _4651 = _1437 ? _1423 : _2019;
    assign _175 = _4651;
    always @(posedge _331) begin
        if (_329)
            _2019 <= _1344;
        else
            _2019 <= _175;
    end
    assign _2182 = f_pkt_g1 ? _2181 : _2019;
    assign _2185 = f_pkt_g0 ? _2184 : _2182;
    assign _2186 = f_rmw_go ? _2020 : _2185;
    assign _4652 = _2186[3:0];
    assign _176 = _4652;
    always @(posedge _331) begin
        if (_329)
            _2503 <= _2098;
        else
            _2503 <= _176;
    end
    always @* begin
        case (_2503)
        0:
            _2520 <= _2504;
        1:
            _2520 <= _2505;
        2:
            _2520 <= _2506;
        3:
            _2520 <= _2507;
        4:
            _2520 <= _2508;
        5:
            _2520 <= _2509;
        6:
            _2520 <= _2510;
        7:
            _2520 <= _2511;
        8:
            _2520 <= _2512;
        9:
            _2520 <= _2513;
        10:
            _2520 <= _2514;
        11:
            _2520 <= _2515;
        12:
            _2520 <= _2516;
        13:
            _2520 <= _2517;
        14:
            _2520 <= _2518;
        default:
            _2520 <= _2519;
        endcase
    end
    assign _4656 = _2124 ? _2520 : _4655;
    assign _177 = _4656;
    always @(posedge _331) begin
        if (_329)
            _4655 <= _1337;
        else
            _4655 <= _177;
    end
    assign _178 = _4655;
    assign _4027 = ~ _1741;
    assign _4028 = _1911 & _4027;
    assign _4237 = _4028 ? _178 : _4236;
    assign _179 = _2119;
    assign _3297 = ~ _179;
    assign _3295 = ~ _1741;
    assign _3296 = _1911 & _3295;
    assign _3298 = _3296 ? _3297 : _650;
    assign _4239 = _3298 ? _1335 : _4237;
    assign _2006 = g_byte[7:1];
    assign _2007 = { _2004,
                     _2006 };
    assign _1998 = g_byte[6:0];
    assign _2005 = { _1998,
                     _2004 };
    assign _2008 = _1997 ? _2007 : _2005;
    assign _4661 = _1898 ? _2008 : _4660;
    assign _4662 = _1885 ? _4661 : _4660;
    assign _4663 = _1863 ? _4662 : _4660;
    assign _4664 = _3384 ? _4660 : _4663;
    assign _4657 = g_data_left ? _4240 : g_byte;
    assign _4658 = _1862 ? g_byte : _4657;
    assign _4659 = _1934 ? _4658 : g_byte;
    assign _4660 = _1926 ? _4659 : g_byte;
    assign _4665 = _1849 ? _4664 : _4660;
    assign _180 = _4665;
    always @(posedge _331) begin
        if (_329)
            g_byte <= _1337;
        else
            g_byte <= _180;
    end
    assign _4240 = _3293 ? _4239 : g_byte;
    assign _4241 = _4240[0:0];
    assign _4249 = { _4241,
                     _4242,
                     _4243,
                     _4244,
                     _4245,
                     _4246,
                     _4247,
                     _4248 };
    assign _1997 = _1740[5:5];
    assign _4250 = _1997 ? _4240 : _4249;
    assign _4251 = _4250[0:0];
    assign _4673 = g_bitpos + _3061;
    assign _4674 = _1898 ? _4673 : _4671;
    assign _4675 = _1885 ? _4674 : _4671;
    assign _4676 = _1863 ? _4675 : _4671;
    assign _4677 = _3384 ? _4671 : _4676;
    assign _4667 = g_bitpos + _3061;
    assign _4668 = g_data_left ? _4667 : g_bitpos;
    assign _4669 = _1862 ? g_bitpos : _4668;
    assign _4670 = _1934 ? _4669 : g_bitpos;
    assign _4671 = _1926 ? _4670 : g_bitpos;
    assign _4678 = _1849 ? _4677 : _4671;
    assign _4680 = _3354 ? _1129 : _4678;
    assign _181 = _4680;
    always @(posedge _331) begin
        if (_329)
            g_bitpos <= _1129;
        else
            g_bitpos <= _181;
    end
    always @* begin
        case (g_bitpos)
        0:
            _4259 <= _4251;
        1:
            _4259 <= _4252;
        2:
            _4259 <= _4253;
        3:
            _4259 <= _4254;
        4:
            _4259 <= _4255;
        5:
            _4259 <= _4256;
        6:
            _4259 <= _4257;
        default:
            _4259 <= _4258;
        endcase
    end
    assign _3944 = _1740[7:7];
    assign _4691 = _267[0:0];
    assign _4692 = ~ _4691;
    assign _4687 = _1385[4:0];
    assign _4689 = _4687 == _2617;
    assign _4684 = _1385[5:5];
    assign _4686 = _4684 == _1121;
    assign _4690 = _4686 & _4689;
    assign _4693 = _4690 & _4692;
    assign _4694 = _4693 ? _1315 : _4683;
    assign _4695 = _3533 ? _4694 : _4683;
    assign _182 = _4695;
    always @(posedge _331) begin
        if (_329)
            _4683 <= _1337;
        else
            _4683 <= _182;
    end
    assign _4706 = _267[0:0];
    assign _4707 = ~ _4706;
    assign _4702 = _1385[4:0];
    assign _4704 = _4702 == _2623;
    assign _4699 = _1385[5:5];
    assign _4701 = _4699 == _1121;
    assign _4705 = _4701 & _4704;
    assign _4708 = _4705 & _4707;
    assign _4709 = _4708 ? _1315 : _4698;
    assign _4710 = _3533 ? _4709 : _4698;
    assign _183 = _4710;
    always @(posedge _331) begin
        if (_329)
            _4698 <= _1337;
        else
            _4698 <= _183;
    end
    assign _4721 = _267[0:0];
    assign _4722 = ~ _4721;
    assign _4717 = _1385[4:0];
    assign _4719 = _4717 == _2629;
    assign _4714 = _1385[5:5];
    assign _4716 = _4714 == _1121;
    assign _4720 = _4716 & _4719;
    assign _4723 = _4720 & _4722;
    assign _4724 = _4723 ? _1315 : _4713;
    assign _4725 = _3533 ? _4724 : _4713;
    assign _184 = _4725;
    always @(posedge _331) begin
        if (_329)
            _4713 <= _1337;
        else
            _4713 <= _184;
    end
    assign _4736 = _267[0:0];
    assign _4737 = ~ _4736;
    assign _4732 = _1385[4:0];
    assign _4734 = _4732 == _2635;
    assign _4729 = _1385[5:5];
    assign _4731 = _4729 == _1121;
    assign _4735 = _4731 & _4734;
    assign _4738 = _4735 & _4737;
    assign _4739 = _4738 ? _1315 : _4728;
    assign _4740 = _3533 ? _4739 : _4728;
    assign _185 = _4740;
    always @(posedge _331) begin
        if (_329)
            _4728 <= _1337;
        else
            _4728 <= _185;
    end
    assign _4901 = { _4728,
                     _4713,
                     _4698,
                     _4683 };
    assign _4894 = g_crc[30:0];
    assign _4896 = { _4894,
                     _1121 };
    assign _4887 = g_crc[31:31];
    assign _4888 = _2004 ^ _4887;
    assign _4890 = _4888 ? _4867 : _1304;
    assign _4884 = g_crc[30:0];
    assign _4886 = { _4884,
                     _1121 };
    assign _4891 = _4886 ^ _4890;
    assign _4748 = _267[0:0];
    assign _4749 = ~ _4748;
    assign _4744 = _1385[4:0];
    assign _4746 = _4744 == _2677;
    assign _4741 = _1385[5:5];
    assign _4743 = _4741 == _1121;
    assign _4747 = _4743 & _4746;
    assign _4750 = _4747 & _4749;
    assign _4751 = _4750 ? _1315 : _4628;
    assign _4752 = _3533 ? _4751 : _4628;
    assign _186 = _4752;
    always @(posedge _331) begin
        if (_329)
            _4628 <= _1337;
        else
            _4628 <= _186;
    end
    assign _4629 = _4628[5:0];
    assign _4880 = g_cnt[5:0];
    assign _4881 = _4880 < _4629;
    assign _4882 = ~ _4881;
    assign _4875 = g_cnt[15:6];
    assign _4877 = _4875 == _1133;
    assign _4878 = ~ _4877;
    assign _4760 = _267[0:0];
    assign _4761 = ~ _4760;
    assign _4756 = _1385[4:0];
    assign _4758 = _4756 == _2587;
    assign _4753 = _1385[5:5];
    assign _4755 = _4753 == _1121;
    assign _4759 = _4755 & _4758;
    assign _4762 = _4759 & _4761;
    assign _4763 = _4762 ? _1315 : _1893;
    assign _4764 = _3533 ? _4763 : _1893;
    assign _187 = _4764;
    always @(posedge _331) begin
        if (_329)
            _1893 <= _1337;
        else
            _1893 <= _187;
    end
    assign _3850 = _1893[6:6];
    assign _4874 = ~ _3850;
    assign _4879 = _4874 | _4878;
    assign _4883 = _4879 | _4882;
    assign _4892 = _4883 ? _4891 : _4873;
    assign _4893 = _1885 ? _4892 : _4873;
    assign _4775 = _267[0:0];
    assign _4776 = ~ _4775;
    assign _4771 = _1385[4:0];
    assign _4773 = _4771 == _2581;
    assign _4768 = _1385[5:5];
    assign _4770 = _4768 == _1121;
    assign _4774 = _4770 & _4773;
    assign _4777 = _4774 & _4776;
    assign _4778 = _4777 ? _1315 : _4767;
    assign _4779 = _3533 ? _4778 : _4767;
    assign _188 = _4779;
    always @(posedge _331) begin
        if (_329)
            _4767 <= _1337;
        else
            _4767 <= _188;
    end
    assign _4794 = _4767[5:0];
    assign _4789 = g_left - _3823;
    assign _4790 = _3939 ? _4789 : _4787;
    assign _4791 = _1863 ? _4790 : _4787;
    assign _4792 = _3384 ? _4787 : _4791;
    assign _4783 = g_left - _3823;
    assign _4784 = g_data_left ? g_left : _4783;
    assign _4785 = _1862 ? g_left : _4784;
    assign _4786 = _1934 ? _4785 : g_left;
    assign _4787 = _1926 ? _4786 : g_left;
    assign _4793 = _1849 ? _4792 : _4787;
    assign _4795 = _4781 ? _4794 : _4793;
    assign _4797 = _3354 ? _2467 : _4795;
    assign _189 = _4797;
    always @(posedge _331) begin
        if (_329)
            g_left <= _2467;
        else
            g_left <= _189;
    end
    assign _1932 = g_left == _2467;
    assign _1933 = ~ _1932;
    assign _3937 = ~ g_data_left;
    assign _3936 = _1849 & _1863;
    assign _3938 = _3936 & _3937;
    assign _3939 = _3938 & _1933;
    assign _4897 = _3939 ? _4896 : _4893;
    assign _1863 = ~ _1862;
    assign _4898 = _1863 ? _4897 : _4873;
    assign _4899 = _3384 ? _4873 : _4898;
    assign _4808 = _267[0:0];
    assign _4809 = ~ _4808;
    assign _4804 = _1385[4:0];
    assign _4806 = _4804 == _2593;
    assign _4801 = _1385[5:5];
    assign _4803 = _4801 == _1121;
    assign _4807 = _4803 & _4806;
    assign _4810 = _4807 & _4809;
    assign _4811 = _4810 ? _1315 : _4800;
    assign _4812 = _3533 ? _4811 : _4800;
    assign _190 = _4812;
    always @(posedge _331) begin
        if (_329)
            _4800 <= _1337;
        else
            _4800 <= _190;
    end
    assign _4823 = _267[0:0];
    assign _4824 = ~ _4823;
    assign _4819 = _1385[4:0];
    assign _4821 = _4819 == _2599;
    assign _4816 = _1385[5:5];
    assign _4818 = _4816 == _1121;
    assign _4822 = _4818 & _4821;
    assign _4825 = _4822 & _4824;
    assign _4826 = _4825 ? _1315 : _4815;
    assign _4827 = _3533 ? _4826 : _4815;
    assign _191 = _4827;
    always @(posedge _331) begin
        if (_329)
            _4815 <= _1337;
        else
            _4815 <= _191;
    end
    assign _4838 = _267[0:0];
    assign _4839 = ~ _4838;
    assign _4834 = _1385[4:0];
    assign _4836 = _4834 == _2605;
    assign _4831 = _1385[5:5];
    assign _4833 = _4831 == _1121;
    assign _4837 = _4833 & _4836;
    assign _4840 = _4837 & _4839;
    assign _4841 = _4840 ? _1315 : _4830;
    assign _4842 = _3533 ? _4841 : _4830;
    assign _192 = _4842;
    always @(posedge _331) begin
        if (_329)
            _4830 <= _1337;
        else
            _4830 <= _192;
    end
    assign _4853 = _267[0:0];
    assign _4854 = ~ _4853;
    assign _4849 = _1385[4:0];
    assign _4851 = _4849 == _2611;
    assign _4846 = _1385[5:5];
    assign _4848 = _4846 == _1121;
    assign _4852 = _4848 & _4851;
    assign _4855 = _4852 & _4854;
    assign _4856 = _4855 ? _1315 : _4845;
    assign _4857 = _3533 ? _4856 : _4845;
    assign _193 = _4857;
    always @(posedge _331) begin
        if (_329)
            _4845 <= _1337;
        else
            _4845 <= _193;
    end
    assign _4867 = { _4845,
                     _4830,
                     _4815,
                     _4800 };
    assign _4864 = g_crc[31:31];
    assign _4865 = _4261 ^ _4864;
    assign _4868 = _4865 ? _4867 : _1304;
    assign _4861 = g_crc[30:0];
    assign _4863 = { _4861,
                     _1121 };
    assign _4869 = _4863 ^ _4868;
    assign _4858 = g_crc[30:0];
    assign _4860 = { _4858,
                     _1121 };
    assign _4870 = g_data_left ? _4869 : _4860;
    assign _4871 = _1862 ? g_crc : _4870;
    assign _4872 = _1934 ? _4871 : g_crc;
    assign _4873 = _1926 ? _4872 : g_crc;
    assign _4900 = _1849 ? _4899 : _4873;
    assign _4902 = _3354 ? _4901 : _4900;
    assign _4904 = _3120 ? _1304 : _4902;
    assign _194 = _4904;
    always @(posedge _331) begin
        if (_329)
            g_crc <= _1304;
        else
            g_crc <= _194;
    end
    assign _3943 = g_crc[31:31];
    assign _3945 = _3943 ^ _3944;
    assign _4260 = g_data_left ? _4259 : _3945;
    assign _4261 = _1862 ? _3381 : _4260;
    assign _4905 = _1934 ? _4261 : g_last;
    assign _4906 = _1926 ? _4905 : g_last;
    assign _4908 = _1849 ? _4907 : _4906;
    assign _4910 = _3354 ? _3326 : _4908;
    assign _195 = _4910;
    always @(posedge _331) begin
        if (_329)
            g_last <= vdd;
        else
            g_last <= _195;
    end
    assign _3380 = ~ g_last;
    assign _3377 = _1853 == _1328;
    assign _3381 = _3377 ? _3380 : gnd;
    assign _4912 = _1769 == _1328;
    assign _4913 = _4912 ? _1759 : g_prev;
    assign _4914 = _1849 ? _4913 : g_prev;
    assign _4916 = _3354 ? _3326 : _4914;
    assign _196 = _4916;
    always @(posedge _331) begin
        if (_329)
            g_prev <= vdd;
        else
            g_prev <= _196;
    end
    assign _2003 = _1759 == g_prev;
    assign _2000 = _1769 == _1328;
    assign _2004 = _2000 ? _2003 : _1759;
    assign _3382 = _2004 == _3381;
    assign _3383 = ~ _3382;
    assign _3384 = _1862 & _3383;
    assign _4927 = _3384 ? _4922 : _4926;
    assign _4918 = g_cnt + _6208;
    assign _4919 = g_data_left ? _4918 : g_cnt;
    assign _4920 = _1862 ? g_cnt : _4919;
    assign _4921 = _1934 ? _4920 : g_cnt;
    assign _4922 = _1926 ? _4921 : g_cnt;
    assign _4928 = _1849 ? _4927 : _4922;
    assign _4930 = _3354 ? _1228 : _4928;
    assign _197 = _4930;
    always @(posedge _331) begin
        if (_329)
            g_cnt <= _1228;
        else
            g_cnt <= _197;
    end
    assign g_data_left = g_cnt < _1883;
    assign _1927 = _1862 | g_data_left;
    assign _1934 = _1927 | _1933;
    assign _4947 = _1934 ? _4946 : g_run;
    assign _4948 = _1926 ? _4947 : g_run;
    assign _4966 = _1849 ? _4965 : _4948;
    assign _4968 = _3354 ? _1129 : _4966;
    assign _198 = _4968;
    always @(posedge _331) begin
        if (_329)
            g_run <= _1129;
        else
            g_run <= _198;
    end
    assign _1861 = g_run == _1860;
    assign _4976 = _267[0:0];
    assign _4977 = ~ _4976;
    assign _4972 = _1385[4:0];
    assign _4974 = _4972 == _2575;
    assign _4969 = _1385[5:5];
    assign _4971 = _4969 == _1121;
    assign _4975 = _4971 & _4974;
    assign _4978 = _4975 & _4977;
    assign _4979 = _4978 ? _1315 : _1852;
    assign _4980 = _3533 ? _4979 : _1852;
    assign _199 = _4980;
    always @(posedge _331) begin
        if (_329)
            _1852 <= _1337;
        else
            _1852 <= _199;
    end
    assign _1853 = _1852[1:0];
    assign _1855 = _1853 == _2223;
    assign _1856 = ~ _1855;
    assign _1862 = _1856 & _1861;
    assign _3289 = ~ _1862;
    assign _3290 = _3289 & g_data_left;
    assign _3293 = _3290 & _3292;
    assign _1845 = ~ _1839;
    assign _1846 = _1842 & _1845;
    always @(posedge _331) begin
        if (_329)
            _1842 <= _1121;
        else
            _1842 <= _1839;
    end
    assign _1843 = ~ _1842;
    assign _1835 = _358[7:7];
    assign _1834 = _358[6:6];
    assign _1833 = _358[5:5];
    assign _1832 = _358[4:4];
    assign _1831 = _358[3:3];
    assign _1830 = _358[2:2];
    assign _1829 = _358[1:1];
    assign _1828 = _358[0:0];
    assign _1827 = _1746[2:0];
    always @* begin
        case (_1827)
        0:
            _1836 <= _1828;
        1:
            _1836 <= _1829;
        2:
            _1836 <= _1830;
        3:
            _1836 <= _1831;
        4:
            _1836 <= _1832;
        5:
            _1836 <= _1833;
        6:
            _1836 <= _1834;
        default:
            _1836 <= _1835;
        endcase
    end
    always @(posedge _331) begin
        if (_329)
            _1839 <= _1121;
        else
            _1839 <= _1836;
    end
    assign _1844 = _1839 & _1843;
    assign _1826 = _1740[2:2];
    assign _1847 = _1826 ? _1846 : _1844;
    assign _1922 = _1820 == _1228;
    assign _1920 = _1778 == _1228;
    assign _1812 = ~ _1768;
    assign _1803 = _1786[15:2];
    assign _1804 = { _2223,
                     _1803 };
    assign _1800 = _1786[15:1];
    assign _1801 = { _1121,
                     _1800 };
    assign _1805 = _1801 + _1804;
    assign _1797 = _1786[15:1];
    assign _1798 = { _1121,
                     _1797 };
    assign _1795 = _1741 & _1771;
    assign _1806 = _1795 ? _1805 : _1798;
    always @(posedge _331) begin
        if (_329)
            _1809 <= _1228;
        else
            _1809 <= _1806;
    end
    assign _1810 = _1778 < _1809;
    assign _1787 = _1786[15:2];
    assign _1788 = { _2223,
                     _1787 };
    always @(posedge _331) begin
        if (_329)
            _1791 <= _1228;
        else
            _1791 <= _1788;
    end
    assign _5066 = ~ _1768;
    assign _5067 = _1811 & _5066;
    assign _5068 = _5067 ? _1820 : _1778;
    assign _5070 = _1774 ? _1228 : _5068;
    assign _5072 = _5070 + _6208;
    assign _5050 = _5044 == _1188;
    assign _1816 = _1786[15:1];
    assign _1817 = { _1121,
                     _1816 };
    always @(posedge _331) begin
        if (_329)
            _1820 <= _1228;
        else
            _1820 <= _1817;
    end
    assign _5046 = { gnd,
                     _1820 };
    assign _5047 = _5046 == _5044;
    assign _5040 = { gnd,
                     _1786 };
    always @(posedge _331) begin
        if (_329)
            _5043 <= _1188;
        else
            _5043 <= _5040;
    end
    assign _4988 = _267[0:0];
    assign _4989 = ~ _4988;
    assign _4984 = _1385[4:0];
    assign _4986 = _4984 == _2545;
    assign _4981 = _1385[5:5];
    assign _4983 = _4981 == _1121;
    assign _4987 = _4983 & _4986;
    assign _4990 = _4987 & _4989;
    assign _4991 = _4990 ? _1315 : _1785;
    assign _4992 = _3533 ? _4991 : _1785;
    assign _200 = _4992;
    always @(posedge _331) begin
        if (_329)
            _1785 <= _1337;
        else
            _1785 <= _200;
    end
    assign _5000 = _267[0:0];
    assign _5001 = ~ _5000;
    assign _4996 = _1385[4:0];
    assign _4998 = _4996 == _2551;
    assign _4993 = _1385[5:5];
    assign _4995 = _4993 == _1121;
    assign _4999 = _4995 & _4998;
    assign _5002 = _4999 & _5001;
    assign _5003 = _5002 ? _1315 : _1782;
    assign _5004 = _3533 ? _5003 : _1782;
    assign _201 = _5004;
    always @(posedge _331) begin
        if (_329)
            _1782 <= _1337;
        else
            _1782 <= _201;
    end
    assign _1786 = { _1782,
                     _1785 };
    assign _5034 = { gnd,
                     _1786 };
    assign _5036 = _5034 - _4374;
    always @(posedge _331) begin
        if (_329)
            _5039 <= _1188;
        else
            _5039 <= _5036;
    end
    assign _5015 = _267[0:0];
    assign _5016 = ~ _5015;
    assign _5011 = _1385[4:0];
    assign _5013 = _5011 == _2557;
    assign _5008 = _1385[5:5];
    assign _5010 = _5008 == _1121;
    assign _5014 = _5010 & _5013;
    assign _5017 = _5014 & _5016;
    assign _5018 = _5017 ? _1315 : _5007;
    assign _5019 = _3533 ? _5018 : _5007;
    assign _202 = _5019;
    always @(posedge _331) begin
        if (_329)
            _5007 <= _1337;
        else
            _5007 <= _202;
    end
    assign _5054 = { gnd,
                     _5007 };
    assign _5056 = _5055[7:0];
    assign _5057 = _5052 ? _5056 : _5028;
    assign _5058 = _5025 ? _5057 : _5028;
    assign _5060 = _3354 ? _1337 : _5058;
    assign _203 = _5060;
    always @(posedge _331) begin
        if (_329)
            _5028 <= _1337;
        else
            _5028 <= _203;
    end
    assign _5053 = { gnd,
                     _5028 };
    assign _5055 = _5053 + _5054;
    assign _5061 = _5055[8:8];
    assign _5062 = _5052 ? _5061 : _5033;
    assign _5063 = _5025 ? _5062 : _5033;
    assign _5065 = _3354 ? _1121 : _5063;
    assign _204 = _5065;
    always @(posedge _331) begin
        if (_329)
            _5033 <= _1121;
        else
            _5033 <= _204;
    end
    assign _5044 = _5033 ? _5043 : _5039;
    assign _5030 = { gnd,
                     _1778 };
    assign _5045 = _5030 == _5044;
    assign _5048 = _1813 ? _5047 : _5045;
    assign _5051 = _1774 ? _5050 : _5048;
    assign _5029 = ~ _1743;
    assign _5052 = _5029 & _5051;
    assign _5074 = _5052 ? _1228 : _5072;
    assign _5024 = ~ _1743;
    assign _5021 = _1768 & _1766;
    assign _667 = g_mode_0 == _1387;
    assign _5020 = _1737 | _667;
    assign _5022 = _5020 | _5021;
    assign _5023 = _5022 | _1915;
    assign _5025 = _5023 & _5024;
    assign _5075 = _5025 ? _5074 : _1778;
    assign _5077 = _3354 ? _1228 : _5075;
    assign _205 = _5077;
    always @(posedge _331) begin
        if (_329)
            _1778 <= _1228;
        else
            _1778 <= _205;
    end
    assign _1792 = _1778 < _1791;
    assign _1793 = ~ _1792;
    assign _1775 = _1766 & _1771;
    assign _1794 = _1775 & _1793;
    assign _1811 = _1794 & _1810;
    assign _1813 = _1811 & _1812;
    assign _1923 = _1813 ? _1922 : _1920;
    assign _1769 = _1740[4:3];
    assign _1771 = _1769 == _1329;
    assign _1772 = ~ _1771;
    assign _1773 = _1768 | _1772;
    assign _1765 = ~ _1743;
    always @(posedge _331) begin
        if (_329)
            _1762 <= _1121;
        else
            _1762 <= _1759;
    end
    assign _1755 = _358[7:7];
    assign _1754 = _358[6:6];
    assign _1753 = _358[5:5];
    assign _1752 = _358[4:4];
    assign _1751 = _358[3:3];
    assign _1750 = _358[2:2];
    assign _1749 = _358[1:1];
    assign _1748 = _358[0:0];
    assign _5085 = _267[0:0];
    assign _5086 = ~ _5085;
    assign _5081 = _1385[4:0];
    assign _5083 = _5081 == _2569;
    assign _5078 = _1385[5:5];
    assign _5080 = _5078 == _1121;
    assign _5084 = _5080 & _5083;
    assign _5087 = _5084 & _5086;
    assign _5088 = _5087 ? _1315 : _1746;
    assign _5089 = _3533 ? _5088 : _1746;
    assign _206 = _5089;
    always @(posedge _331) begin
        if (_329)
            _1746 <= _1337;
        else
            _1746 <= _206;
    end
    assign _1747 = _1746[5:3];
    always @* begin
        case (_1747)
        0:
            _1756 <= _1748;
        1:
            _1756 <= _1749;
        2:
            _1756 <= _1750;
        3:
            _1756 <= _1751;
        4:
            _1756 <= _1752;
        5:
            _1756 <= _1753;
        6:
            _1756 <= _1754;
        default:
            _1756 <= _1755;
        endcase
    end
    always @(posedge _331) begin
        if (_329)
            _1759 <= _1121;
        else
            _1759 <= _1756;
    end
    assign _1763 = _1759 ^ _1762;
    assign _1764 = _1741 & _1763;
    assign _1766 = _1764 & _1765;
    assign _1774 = _1766 & _1773;
    assign _1924 = _1774 ? vdd : _1923;
    assign _1743 = _1740[1:1];
    assign _1925 = _1743 ? _1847 : _1924;
    assign _1917 = ~ _1741;
    assign _5328 = ~ _1989;
    assign _2130 = f_pkt_tx_req0 | _2129;
    assign _5160 = _1683 == _1329;
    assign _5161 = f_rmw_go & _5160;
    assign _5157 = ~ _5136;
    assign _5158 = f_pkt_gh & _5157;
    assign _5162 = _5158 | _5161;
    assign _5164 = _5162 ? _1121 : _2167;
    assign _1436 = ~ f_sweeping;
    assign _5115 = 12'b000000000001;
    assign _5116 = _5099 + _5115;
    assign _5117 = _5114 ? _5116 : _5105;
    assign _5118 = _3441 ? _5117 : _5105;
    assign _5104 = _5102 + _5115;
    assign _5105 = _5096 ? _5104 : _5099;
    assign _5119 = _3436 ? _5118 : _5105;
    assign _207 = _5119;
    always @(posedge _331) begin
        if (_329)
            _5099 <= _1344;
        else
            _5099 <= _207;
    end
    assign _5123 = _5114 ? _5099 : _5122;
    assign _5124 = _3441 ? _5123 : _5122;
    assign _5100 = _1385[15:8];
    assign _5101 = { _5100,
                     _1315 };
    assign _5102 = _5101[11:0];
    assign _5120 = _1385[11:0];
    assign _5121 = _1410 ? _5120 : _1423;
    assign _5122 = _5096 ? _5102 : _5121;
    assign _5125 = _3436 ? _5124 : _5122;
    assign _208 = _5125;
    always @(posedge _331) begin
        if (_329)
            _1423 <= _1344;
        else
            _1423 <= _208;
    end
    assign _1424 = { gnd,
                     _1423 };
    assign _1430 = _1424 < _1429;
    assign _1431 = _1420 & _1430;
    assign _5131 = _5114 ? _1121 : _5129;
    assign _5132 = _3441 ? _5131 : _5129;
    assign _5127 = _1410 ? _3326 : _1420;
    assign _5129 = _5096 ? _1121 : _5127;
    assign _5133 = _3436 ? _5132 : _5129;
    assign _209 = _5133;
    always @(posedge _331) begin
        if (_329)
            _1420 <= _1121;
        else
            _1420 <= _209;
    end
    assign _5137 = _1437 ? _1420 : _5136;
    assign _210 = _5137;
    always @(posedge _331) begin
        if (_329)
            _5136 <= _1121;
        else
            _5136 <= _210;
    end
    assign _5138 = ~ _5136;
    assign _5139 = f_pkt_gh & _5138;
    assign _211 = _5139;
    always @(posedge _331) begin
        if (_329)
            _2497 <= _1121;
        else
            _2497 <= _211;
    end
    assign _5140 = _2167 | _2497;
    assign _212 = _5140;
    assign _1432 = _212 | _1431;
    assign _1433 = _1417 & _1432;
    assign _1434 = ~ _1433;
    assign _5144 = _1291 ? _1121 : _5142;
    assign _5145 = _3441 ? _5144 : _5142;
    assign _5142 = _5096 ? _3326 : _5112;
    assign _5146 = _3436 ? _5145 : _5142;
    assign _213 = _5146;
    always @(posedge _331) begin
        if (_329)
            _5112 <= _1121;
        else
            _5112 <= _213;
    end
    assign _5113 = ~ _5112;
    assign _5108 = _1299 == _3097;
    assign _5106 = _1291 & _1296;
    assign _5109 = _5106 & _5108;
    assign _5114 = _5109 & _5113;
    assign _5153 = _5114 ? _3326 : _5151;
    assign _5154 = _3441 ? _5153 : _5151;
    assign _1409 = _1299 == _3097;
    assign _1410 = _1298 & _1409;
    assign _5149 = _1410 ? _3326 : _1121;
    assign _5095 = _1299 == _3097;
    assign _5091 = _1289 == _1329;
    assign _5092 = _1286 & _5091;
    assign _5093 = _5092 & _1296;
    assign _5096 = _5093 & _5095;
    assign _5151 = _5096 ? _3326 : _5149;
    assign _5155 = _3436 ? _5154 : _5151;
    assign _214 = _5155;
    always @(posedge _331) begin
        if (_329)
            _1417 <= _1121;
        else
            _1417 <= _214;
    end
    assign _1435 = _1417 & _1434;
    assign _1437 = _1435 & _1436;
    assign _5166 = _1437 ? _3326 : _5164;
    assign _5168 = f_spec_we ? _1121 : _5166;
    assign _215 = _5168;
    always @(posedge _331) begin
        if (_329)
            _2167 <= _1121;
        else
            _2167 <= _215;
    end
    assign _2162 = f_pkt_tx_req1 | _2155;
    assign _2163 = ~ _2162;
    assign _2159 = f_pkt_tx_req0 | _2129;
    assign _2160 = ~ _2159;
    assign _2161 = _2108 & _2160;
    assign _2164 = _2161 & _2163;
    assign f_pkt_gh = _2164 & _2167;
    assign _5308 = f_pkt_gh & _5136;
    assign _5306 = f_pkt_g1 & _2155;
    assign _5300 = f_pkt_wr0 ? _1121 : f_pkt_wv0;
    assign _2154 = _1617 & _1447;
    assign _2155 = _2154 & f_pkt_wv1;
    assign _1712 = f_pkt_addr1 < _1429;
    assign _1713 = ~ _1712;
    assign _1707 = { gnd,
                     _1691 };
    assign _5176 = _267[1:1];
    assign _5177 = ~ _5176;
    assign _5172 = _1385[4:0];
    assign _5174 = _5172 == _2689;
    assign _5169 = _1385[5:5];
    assign _5171 = _5169 == _3326;
    assign _5175 = _5171 & _5174;
    assign _5178 = _5175 & _5177;
    assign _5179 = _5178 ? _1315 : _1703;
    assign _5180 = _3533 ? _5179 : _1703;
    assign _216 = _5180;
    always @(posedge _331) begin
        if (_329)
            _1703 <= _1337;
        else
            _1703 <= _216;
    end
    assign _5188 = _267[1:1];
    assign _5189 = ~ _5188;
    assign _5184 = _1385[4:0];
    assign _5186 = _5184 == _2695;
    assign _5181 = _1385[5:5];
    assign _5183 = _5181 == _3326;
    assign _5187 = _5183 & _5186;
    assign _5190 = _5187 & _5189;
    assign _5191 = _5190 ? _1315 : _1700;
    assign _5192 = _3533 ? _5191 : _1700;
    assign _217 = _5192;
    always @(posedge _331) begin
        if (_329)
            _1700 <= _1337;
        else
            _1700 <= _217;
    end
    assign _1704 = { _1700,
                     _1703 };
    assign _1705 = _1704[11:0];
    assign _1706 = { gnd,
                     _1705 };
    assign f_pkt_addr1 = _1706 + _1707;
    assign _1709 = f_pkt_addr1[12:12];
    assign _1710 = ~ _1709;
    assign _5200 = _267[1:1];
    assign _5201 = ~ _5200;
    assign _5196 = _1385[4:0];
    assign _5198 = _5196 == _2701;
    assign _5193 = _1385[5:5];
    assign _5195 = _5193 == _3326;
    assign _5199 = _5195 & _5198;
    assign _5202 = _5199 & _5201;
    assign _5203 = _5202 ? _1315 : _1694;
    assign _5204 = _3533 ? _5203 : _1694;
    assign _218 = _5204;
    always @(posedge _331) begin
        if (_329)
            _1694 <= _1337;
        else
            _1694 <= _218;
    end
    assign _1695 = { _1616,
                     _1694 };
    assign _1696 = _1695[11:0];
    assign _5218 = _1691 + _5115;
    assign _5215 = _1691 + _5115;
    assign _5213 = f_pkt_g1 & f_pkt_tx_req1;
    assign _5216 = _5213 ? _5215 : _1691;
    assign _1685 = _1683 == _1328;
    assign f_pkt_wr1 = f_rmw_go & _1685;
    assign _5206 = f_pkt_wr1 ? _1121 : f_pkt_wv1;
    assign _5208 = f_pkt_acc1 ? _3326 : _5206;
    assign _5210 = f_spec_we ? _1121 : _5208;
    assign _219 = _5210;
    always @(posedge _331) begin
        if (_329)
            f_pkt_wv1 <= _1121;
        else
            f_pkt_wv1 <= _219;
    end
    assign _1664 = ~ f_pkt_wv1;
    assign _1687 = _1664 | f_pkt_wr1;
    assign _1659 = _1617 & _1447;
    assign _1653 = ~ _1610;
    assign _1647 = g_bitpos_0 + _3061;
    assign _1642 = ~ _1568;
    assign g_tx_bit_0 = _1632 & _1640;
    assign _1643 = g_tx_bit_0 & _1642;
    assign _1644 = _1643 & g_data_left_0;
    assign _1645 = _1604 | _1644;
    assign _1648 = _1645 ? _1647 : g_bitpos_0;
    assign _1650 = _1648 == _1129;
    assign _1651 = ~ _1650;
    assign _1613 = _1612 & _1447;
    assign _1652 = _1613 & _1651;
    assign _1654 = _1652 & _1653;
    always @(posedge _331) begin
        if (_329)
            _1657 <= _1121;
        else
            _1657 <= _1654;
    end
    assign _1609 = g_bitpos_0 == _3097;
    assign _1610 = _1604 & _1609;
    assign _1658 = _1610 | _1657;
    assign f_pkt_push1 = _1658 & _1659;
    assign _1688 = f_pkt_push1 & _1687;
    assign f_pkt_acc1 = _1688 & _1714;
    assign _5219 = f_pkt_acc1 ? _5218 : _5216;
    assign _5221 = _5212 ? _1344 : _5219;
    assign _220 = _5221;
    always @(posedge _331) begin
        if (_329)
            _1691 <= _1344;
        else
            _1691 <= _220;
    end
    assign _1697 = _1691 < _1696;
    assign _1711 = _1697 & _1710;
    assign _1714 = _1711 & _1713;
    assign _5228 = f_pkt_g1 & f_pkt_tx_req1;
    assign _5230 = _5212 ? _1121 : _5228;
    assign _5232 = _5227 ? _1121 : _5230;
    assign _221 = _5232;
    always @(posedge _331) begin
        if (_329)
            _2150 <= _1121;
        else
            _2150 <= _221;
    end
    assign _2151 = ~ _2150;
    assign _2146 = ~ _2145;
    assign _5234 = _5212 ? _3326 : _2139;
    assign _5236 = _5227 ? _1121 : _5234;
    assign _222 = _5236;
    always @(posedge _331) begin
        if (_329)
            _2139 <= _1121;
        else
            _2139 <= _222;
    end
    assign _2135 = ~ _1447;
    assign _2136 = _1617 & _2135;
    assign _2140 = _2136 & _2139;
    assign _2142 = _2140 & _2141;
    assign _2147 = _2142 & _2146;
    assign _2152 = _2147 & _2151;
    assign f_pkt_tx_req1 = _2152 & _1714;
    assign _2156 = f_pkt_tx_req1 | _2155;
    assign _1987 = f_pkt_addr0 < _1429;
    assign _1988 = ~ _1987;
    assign _1982 = { gnd,
                     _1966 };
    assign _5244 = _267[0:0];
    assign _5245 = ~ _5244;
    assign _5240 = _1385[4:0];
    assign _5242 = _5240 == _2689;
    assign _5237 = _1385[5:5];
    assign _5239 = _5237 == _1121;
    assign _5243 = _5239 & _5242;
    assign _5246 = _5243 & _5245;
    assign _5247 = _5246 ? _1315 : _1978;
    assign _5248 = _3533 ? _5247 : _1978;
    assign _223 = _5248;
    always @(posedge _331) begin
        if (_329)
            _1978 <= _1337;
        else
            _1978 <= _223;
    end
    assign _5256 = _267[0:0];
    assign _5257 = ~ _5256;
    assign _5252 = _1385[4:0];
    assign _5254 = _5252 == _2695;
    assign _5249 = _1385[5:5];
    assign _5251 = _5249 == _1121;
    assign _5255 = _5251 & _5254;
    assign _5258 = _5255 & _5257;
    assign _5259 = _5258 ? _1315 : _1975;
    assign _5260 = _3533 ? _5259 : _1975;
    assign _224 = _5260;
    always @(posedge _331) begin
        if (_329)
            _1975 <= _1337;
        else
            _1975 <= _224;
    end
    assign _1979 = { _1975,
                     _1978 };
    assign _1980 = _1979[11:0];
    assign _1981 = { gnd,
                     _1980 };
    assign f_pkt_addr0 = _1981 + _1982;
    assign _1984 = f_pkt_addr0[12:12];
    assign _1985 = ~ _1984;
    assign _5268 = _267[0:0];
    assign _5269 = ~ _5268;
    assign _5264 = _1385[4:0];
    assign _5266 = _5264 == _2701;
    assign _5261 = _1385[5:5];
    assign _5263 = _5261 == _1121;
    assign _5267 = _5263 & _5266;
    assign _5270 = _5267 & _5269;
    assign _5271 = _5270 ? _1315 : _1969;
    assign _5272 = _3533 ? _5271 : _1969;
    assign _225 = _5272;
    always @(posedge _331) begin
        if (_329)
            _1969 <= _1337;
        else
            _1969 <= _225;
    end
    assign _1970 = { _1910,
                     _1969 };
    assign _1971 = _1970[11:0];
    assign _5280 = _1966 + _5115;
    assign _5277 = _1966 + _5115;
    assign _5275 = f_pkt_g0 & f_pkt_tx_req0;
    assign _5278 = _5275 ? _5277 : _1966;
    assign _5281 = f_pkt_acc0 ? _5280 : _5278;
    assign _5283 = _5274 ? _1344 : _5281;
    assign _226 = _5283;
    always @(posedge _331) begin
        if (_329)
            _1966 <= _1344;
        else
            _1966 <= _226;
    end
    assign _1972 = _1966 < _1971;
    assign _1986 = _1972 & _1985;
    assign _1989 = _1986 & _1988;
    assign _2125 = ~ _2124;
    assign _2120 = ~ _2119;
    assign _2115 = _1768 | _1737;
    assign _5291 = _5274 ? _3326 : _2113;
    assign _5293 = _5289 ? _1121 : _5291;
    assign _227 = _5293;
    always @(posedge _331) begin
        if (_329)
            _2113 <= _1121;
        else
            _2113 <= _227;
    end
    assign _2109 = ~ _1741;
    assign _2110 = _1911 & _2109;
    assign _2114 = _2110 & _2113;
    assign _2116 = _2114 & _2115;
    assign _2121 = _2116 & _2120;
    assign _2126 = _2121 & _2125;
    assign f_pkt_tx_req0 = _2126 & _1989;
    assign _2132 = f_pkt_tx_req0 | _2129;
    assign _2133 = ~ _2132;
    assign _2134 = _2108 & _2133;
    assign f_pkt_g1 = _2134 & _2156;
    assign _5296 = f_pkt_g1 ? _1328 : _1329;
    assign _5298 = f_pkt_g0 ? _2223 : _5296;
    assign _228 = _5298;
    always @(posedge _331) begin
        if (_329)
            _1683 <= _2223;
        else
            _1683 <= _228;
    end
    assign _1960 = _1683 == _2223;
    assign _1679 = ~ _1678;
    assign f_rmw_go = _1667 & _1679;
    assign f_pkt_wr0 = f_rmw_go & _1960;
    assign _1958 = ~ f_pkt_wv0;
    assign _1962 = _1958 | f_pkt_wr0;
    assign _1953 = _1911 & _1741;
    assign f_pkt_push0 = _1952 & _1953;
    assign _1963 = f_pkt_push0 & _1962;
    assign f_pkt_acc0 = _1963 & _1989;
    assign _5302 = f_pkt_acc0 ? _3326 : _5300;
    assign _5304 = f_spec_we ? _1121 : _5302;
    assign _229 = _5304;
    always @(posedge _331) begin
        if (_329)
            f_pkt_wv0 <= _1121;
        else
            f_pkt_wv0 <= _229;
    end
    assign _2128 = _1911 & _1741;
    assign _2129 = _2128 & f_pkt_wv0;
    assign _5305 = f_pkt_g0 & _2129;
    assign _5307 = _5305 | _5306;
    assign _5309 = _5307 | _5308;
    assign _5311 = f_spec_we ? _1121 : _5309;
    assign _230 = _5311;
    always @(posedge _331) begin
        if (_329)
            _1667 <= _1121;
        else
            _1667 <= _230;
    end
    assign _2107 = ~ _1667;
    assign _1669 = f_beat < _3079;
    assign f_fetch_rd = f_in_fetch & _1669;
    assign _1671 = f_fetch_rd | f_sweeping;
    assign _1678 = _1671 | f_store_we;
    assign _2106 = ~ _1678;
    assign _2108 = _2106 & _2107;
    assign f_pkt_g0 = _2108 & _2130;
    assign _5312 = f_pkt_g0 & f_pkt_tx_req0;
    assign _5314 = _5274 ? _1121 : _5312;
    assign _5316 = _5289 ? _1121 : _5314;
    assign _231 = _5316;
    always @(posedge _331) begin
        if (_329)
            _2124 <= _1121;
        else
            _2124 <= _231;
    end
    assign _5321 = _2124 ? _3326 : _2119;
    assign _5317 = ~ _1741;
    assign _5318 = _1911 & _5317;
    assign _5319 = _5318 & _3300;
    assign _5323 = _5319 ? _1121 : _5321;
    assign _5274 = _269 == _3061;
    assign _5325 = _5274 ? _1121 : _5323;
    assign _5287 = _269 == _3079;
    assign _5285 = _269 == _3067;
    assign _5288 = _5285 | _5287;
    assign _5289 = _5288 | _2218;
    assign _5327 = _5289 ? _1121 : _5325;
    assign _232 = _5327;
    always @(posedge _331) begin
        if (_329)
            _2119 <= _1121;
        else
            _2119 <= _232;
    end
    assign _5329 = _2119 | _5328;
    assign _233 = _5329;
    assign _1912 = ~ _1741;
    assign _5337 = _267[0:0];
    assign _5338 = ~ _5337;
    assign _5333 = _1385[4:0];
    assign _5335 = _5333 == _2707;
    assign _5330 = _1385[5:5];
    assign _5332 = _5330 == _1121;
    assign _5336 = _5332 & _5335;
    assign _5339 = _5336 & _5338;
    assign _5340 = _5339 ? _1315 : _1910;
    assign _5341 = _3533 ? _5340 : _1910;
    assign _234 = _5341;
    always @(posedge _331) begin
        if (_329)
            _1910 <= _1337;
        else
            _1910 <= _234;
    end
    assign _1911 = _1910[7:7];
    assign _1913 = _1911 & _1912;
    assign _1768 = g_mode_0 == _1328;
    assign _1914 = _1768 & _1913;
    assign _1915 = _1914 & _233;
    assign _1916 = _1737 | _1915;
    assign _1918 = _1916 & _1917;
    assign _1926 = _1918 & _1925;
    assign _3294 = _1926 & _3293;
    assign _3300 = _3294 & _3299;
    assign _3304 = _3300 & _3303;
    assign _3321 = _3304 | _3320;
    assign _3286 = _3282 == _1329;
    assign _3284 = _3282 == _1328;
    assign _3287 = _3284 | _3286;
    assign _5342 = _2222 & _3287;
    assign _5343 = _5342 | _3321;
    assign _235 = _5343;
    assign _5345 = _235 & _5344;
    assign _5348 = _5345 ? _5347 : _4031;
    assign _236 = _5348;
    always @(posedge _331) begin
        if (_329)
            _4031 <= _2545;
        else
            _4031 <= _236;
    end
    always @* begin
        case (_4031)
        0:
            _4236 <= _4049;
        1:
            _4236 <= _4055;
        2:
            _4236 <= _4061;
        3:
            _4236 <= _4067;
        4:
            _4236 <= _4073;
        5:
            _4236 <= _4079;
        6:
            _4236 <= _4085;
        7:
            _4236 <= _4091;
        8:
            _4236 <= _4097;
        9:
            _4236 <= _4103;
        10:
            _4236 <= _4109;
        11:
            _4236 <= _4115;
        12:
            _4236 <= _4121;
        13:
            _4236 <= _4127;
        14:
            _4236 <= _4133;
        15:
            _4236 <= _4139;
        16:
            _4236 <= _4145;
        17:
            _4236 <= _4151;
        18:
            _4236 <= _4157;
        19:
            _4236 <= _4163;
        20:
            _4236 <= _4169;
        21:
            _4236 <= _4175;
        22:
            _4236 <= _4181;
        23:
            _4236 <= _4187;
        24:
            _4236 <= _4193;
        25:
            _4236 <= _4199;
        26:
            _4236 <= _4205;
        27:
            _4236 <= _4211;
        28:
            _4236 <= _4217;
        29:
            _4236 <= _4223;
        30:
            _4236 <= _4229;
        default:
            _4236 <= _4235;
        endcase
    end
    assign _4291 = ~ _1447;
    assign _4292 = _1617 & _4291;
    assign _4293 = _4292 ? _156 : _4236;
    assign _237 = _2145;
    assign _3313 = ~ _237;
    assign _3311 = ~ _1447;
    assign _3312 = _1617 & _3311;
    assign _3314 = _3312 ? _3313 : _650;
    assign _4295 = _3314 ? _1335 : _4293;
    assign _1731 = g_byte_0[7:1];
    assign _1732 = { _1729,
                     _1731 };
    assign _1723 = g_byte_0[6:0];
    assign _1730 = { _1723,
                     _1729 };
    assign _1733 = _1722 ? _1732 : _1730;
    assign _5353 = _1604 ? _1733 : _5352;
    assign _5354 = _1591 ? _5353 : _5352;
    assign _5355 = _1569 ? _5354 : _5352;
    assign _5356 = _3423 ? _5352 : _5355;
    assign _5349 = g_data_left_0 ? _4296 : g_byte_0;
    assign _5350 = _1568 ? g_byte_0 : _5349;
    assign _5351 = _1640 ? _5350 : g_byte_0;
    assign _5352 = _1632 ? _5351 : g_byte_0;
    assign _5357 = _1555 ? _5356 : _5352;
    assign _238 = _5357;
    always @(posedge _331) begin
        if (_329)
            g_byte_0 <= _1337;
        else
            g_byte_0 <= _238;
    end
    assign _4296 = _3309 ? _4295 : g_byte_0;
    assign _4297 = _4296[0:0];
    assign _4305 = { _4297,
                     _4298,
                     _4299,
                     _4300,
                     _4301,
                     _4302,
                     _4303,
                     _4304 };
    assign _1722 = _1446[5:5];
    assign _4306 = _1722 ? _4296 : _4305;
    assign _4307 = _4306[0:0];
    assign _5365 = g_bitpos_0 + _3061;
    assign _1600 = _1599[5:0];
    assign _1596 = g_cnt_0[5:0];
    assign _1601 = _1596 < _1600;
    assign _1602 = ~ _1601;
    assign _1592 = g_cnt_0[15:6];
    assign _1594 = _1592 == _1133;
    assign _1595 = ~ _1594;
    assign _1603 = _1595 | _1602;
    assign _1604 = _1591 & _1603;
    assign _5366 = _1604 ? _5365 : _5363;
    assign _5367 = _1591 ? _5366 : _5363;
    assign _5368 = _1569 ? _5367 : _5363;
    assign _5369 = _3423 ? _5363 : _5368;
    assign _5359 = g_bitpos_0 + _3061;
    assign _5360 = g_data_left_0 ? _5359 : g_bitpos_0;
    assign _5361 = _1568 ? g_bitpos_0 : _5360;
    assign _5362 = _1640 ? _5361 : g_bitpos_0;
    assign _5363 = _1632 ? _5362 : g_bitpos_0;
    assign _5370 = _1555 ? _5369 : _5363;
    assign _5372 = _3393 ? _1129 : _5370;
    assign _239 = _5372;
    always @(posedge _331) begin
        if (_329)
            g_bitpos_0 <= _1129;
        else
            g_bitpos_0 <= _239;
    end
    always @* begin
        case (g_bitpos_0)
        0:
            _4315 <= _4307;
        1:
            _4315 <= _4308;
        2:
            _4315 <= _4309;
        3:
            _4315 <= _4310;
        4:
            _4315 <= _4311;
        5:
            _4315 <= _4312;
        6:
            _4315 <= _4313;
        default:
            _4315 <= _4314;
        endcase
    end
    assign _3804 = _1446[7:7];
    assign _5383 = _267[1:1];
    assign _5384 = ~ _5383;
    assign _5379 = _1385[4:0];
    assign _5381 = _5379 == _2617;
    assign _5376 = _1385[5:5];
    assign _5378 = _5376 == _3326;
    assign _5382 = _5378 & _5381;
    assign _5385 = _5382 & _5384;
    assign _5386 = _5385 ? _1315 : _5375;
    assign _5387 = _3533 ? _5386 : _5375;
    assign _240 = _5387;
    always @(posedge _331) begin
        if (_329)
            _5375 <= _1337;
        else
            _5375 <= _240;
    end
    assign _5398 = _267[1:1];
    assign _5399 = ~ _5398;
    assign _5394 = _1385[4:0];
    assign _5396 = _5394 == _2623;
    assign _5391 = _1385[5:5];
    assign _5393 = _5391 == _3326;
    assign _5397 = _5393 & _5396;
    assign _5400 = _5397 & _5399;
    assign _5401 = _5400 ? _1315 : _5390;
    assign _5402 = _3533 ? _5401 : _5390;
    assign _241 = _5402;
    always @(posedge _331) begin
        if (_329)
            _5390 <= _1337;
        else
            _5390 <= _241;
    end
    assign _5413 = _267[1:1];
    assign _5414 = ~ _5413;
    assign _5409 = _1385[4:0];
    assign _5411 = _5409 == _2629;
    assign _5406 = _1385[5:5];
    assign _5408 = _5406 == _3326;
    assign _5412 = _5408 & _5411;
    assign _5415 = _5412 & _5414;
    assign _5416 = _5415 ? _1315 : _5405;
    assign _5417 = _3533 ? _5416 : _5405;
    assign _242 = _5417;
    always @(posedge _331) begin
        if (_329)
            _5405 <= _1337;
        else
            _5405 <= _242;
    end
    assign _5428 = _267[1:1];
    assign _5429 = ~ _5428;
    assign _5424 = _1385[4:0];
    assign _5426 = _5424 == _2635;
    assign _5421 = _1385[5:5];
    assign _5423 = _5421 == _3326;
    assign _5427 = _5423 & _5426;
    assign _5430 = _5427 & _5429;
    assign _5431 = _5430 ? _1315 : _5420;
    assign _5432 = _3533 ? _5431 : _5420;
    assign _243 = _5432;
    always @(posedge _331) begin
        if (_329)
            _5420 <= _1337;
        else
            _5420 <= _243;
    end
    assign _5593 = { _5420,
                     _5405,
                     _5390,
                     _5375 };
    assign _5586 = g_crc_0[30:0];
    assign _5588 = { _5586,
                     _1121 };
    assign _5579 = g_crc_0[31:31];
    assign _5580 = _1729 ^ _5579;
    assign _5582 = _5580 ? _5559 : _1304;
    assign _5576 = g_crc_0[30:0];
    assign _5578 = { _5576,
                     _1121 };
    assign _5583 = _5578 ^ _5582;
    assign _5440 = _267[1:1];
    assign _5441 = ~ _5440;
    assign _5436 = _1385[4:0];
    assign _5438 = _5436 == _2677;
    assign _5433 = _1385[5:5];
    assign _5435 = _5433 == _3326;
    assign _5439 = _5435 & _5438;
    assign _5442 = _5439 & _5441;
    assign _5443 = _5442 ? _1315 : _4477;
    assign _5444 = _3533 ? _5443 : _4477;
    assign _244 = _5444;
    always @(posedge _331) begin
        if (_329)
            _4477 <= _1337;
        else
            _4477 <= _244;
    end
    assign _4478 = _4477[5:0];
    assign _5572 = g_cnt_0[5:0];
    assign _5573 = _5572 < _4478;
    assign _5574 = ~ _5573;
    assign _5567 = g_cnt_0[15:6];
    assign _5569 = _5567 == _1133;
    assign _5570 = ~ _5569;
    assign _5452 = _267[1:1];
    assign _5453 = ~ _5452;
    assign _5448 = _1385[4:0];
    assign _5450 = _5448 == _2587;
    assign _5445 = _1385[5:5];
    assign _5447 = _5445 == _3326;
    assign _5451 = _5447 & _5450;
    assign _5454 = _5451 & _5453;
    assign _5455 = _5454 ? _1315 : _1599;
    assign _5456 = _3533 ? _5455 : _1599;
    assign _245 = _5456;
    always @(posedge _331) begin
        if (_329)
            _1599 <= _1337;
        else
            _1599 <= _245;
    end
    assign _3710 = _1599[6:6];
    assign _5566 = ~ _3710;
    assign _5571 = _5566 | _5570;
    assign _5575 = _5571 | _5574;
    assign _5584 = _5575 ? _5583 : _5565;
    assign _1570 = _1555 & _1569;
    assign _1591 = _1570 & g_data_left_0;
    assign _5585 = _1591 ? _5584 : _5565;
    assign _5467 = _267[1:1];
    assign _5468 = ~ _5467;
    assign _5463 = _1385[4:0];
    assign _5465 = _5463 == _2581;
    assign _5460 = _1385[5:5];
    assign _5462 = _5460 == _3326;
    assign _5466 = _5462 & _5465;
    assign _5469 = _5466 & _5468;
    assign _5470 = _5469 ? _1315 : _5459;
    assign _5471 = _3533 ? _5470 : _5459;
    assign _246 = _5471;
    always @(posedge _331) begin
        if (_329)
            _5459 <= _1337;
        else
            _5459 <= _246;
    end
    assign _5486 = _5459[5:0];
    assign _5481 = g_left_0 - _3823;
    assign _5482 = _3799 ? _5481 : _5479;
    assign _5483 = _1569 ? _5482 : _5479;
    assign _5484 = _3423 ? _5479 : _5483;
    assign _5475 = g_left_0 - _3823;
    assign _5476 = g_data_left_0 ? g_left_0 : _5475;
    assign _5477 = _1568 ? g_left_0 : _5476;
    assign _5478 = _1640 ? _5477 : g_left_0;
    assign _5479 = _1632 ? _5478 : g_left_0;
    assign _5485 = _1555 ? _5484 : _5479;
    assign _5487 = _5473 ? _5486 : _5485;
    assign _5489 = _3393 ? _2467 : _5487;
    assign _247 = _5489;
    always @(posedge _331) begin
        if (_329)
            g_left_0 <= _2467;
        else
            g_left_0 <= _247;
    end
    assign _1638 = g_left_0 == _2467;
    assign _1639 = ~ _1638;
    assign _3797 = ~ g_data_left_0;
    assign _3796 = _1555 & _1569;
    assign _3798 = _3796 & _3797;
    assign _3799 = _3798 & _1639;
    assign _5589 = _3799 ? _5588 : _5585;
    assign _1569 = ~ _1568;
    assign _5590 = _1569 ? _5589 : _5565;
    assign _5591 = _3423 ? _5565 : _5590;
    assign _5500 = _267[1:1];
    assign _5501 = ~ _5500;
    assign _5496 = _1385[4:0];
    assign _5498 = _5496 == _2593;
    assign _5493 = _1385[5:5];
    assign _5495 = _5493 == _3326;
    assign _5499 = _5495 & _5498;
    assign _5502 = _5499 & _5501;
    assign _5503 = _5502 ? _1315 : _5492;
    assign _5504 = _3533 ? _5503 : _5492;
    assign _248 = _5504;
    always @(posedge _331) begin
        if (_329)
            _5492 <= _1337;
        else
            _5492 <= _248;
    end
    assign _5515 = _267[1:1];
    assign _5516 = ~ _5515;
    assign _5511 = _1385[4:0];
    assign _5513 = _5511 == _2599;
    assign _5508 = _1385[5:5];
    assign _5510 = _5508 == _3326;
    assign _5514 = _5510 & _5513;
    assign _5517 = _5514 & _5516;
    assign _5518 = _5517 ? _1315 : _5507;
    assign _5519 = _3533 ? _5518 : _5507;
    assign _249 = _5519;
    always @(posedge _331) begin
        if (_329)
            _5507 <= _1337;
        else
            _5507 <= _249;
    end
    assign _5530 = _267[1:1];
    assign _5531 = ~ _5530;
    assign _5526 = _1385[4:0];
    assign _5528 = _5526 == _2605;
    assign _5523 = _1385[5:5];
    assign _5525 = _5523 == _3326;
    assign _5529 = _5525 & _5528;
    assign _5532 = _5529 & _5531;
    assign _5533 = _5532 ? _1315 : _5522;
    assign _5534 = _3533 ? _5533 : _5522;
    assign _250 = _5534;
    always @(posedge _331) begin
        if (_329)
            _5522 <= _1337;
        else
            _5522 <= _250;
    end
    assign _5545 = _267[1:1];
    assign _5546 = ~ _5545;
    assign _5541 = _1385[4:0];
    assign _5543 = _5541 == _2611;
    assign _5538 = _1385[5:5];
    assign _5540 = _5538 == _3326;
    assign _5544 = _5540 & _5543;
    assign _5547 = _5544 & _5546;
    assign _5548 = _5547 ? _1315 : _5537;
    assign _5549 = _3533 ? _5548 : _5537;
    assign _251 = _5549;
    always @(posedge _331) begin
        if (_329)
            _5537 <= _1337;
        else
            _5537 <= _251;
    end
    assign _5559 = { _5537,
                     _5522,
                     _5507,
                     _5492 };
    assign _5556 = g_crc_0[31:31];
    assign _5557 = _4317 ^ _5556;
    assign _5560 = _5557 ? _5559 : _1304;
    assign _5553 = g_crc_0[30:0];
    assign _5555 = { _5553,
                     _1121 };
    assign _5561 = _5555 ^ _5560;
    assign _5550 = g_crc_0[30:0];
    assign _5552 = { _5550,
                     _1121 };
    assign _5562 = g_data_left_0 ? _5561 : _5552;
    assign _5563 = _1568 ? g_crc_0 : _5562;
    assign _5564 = _1640 ? _5563 : g_crc_0;
    assign _5565 = _1632 ? _5564 : g_crc_0;
    assign _5592 = _1555 ? _5591 : _5565;
    assign _5594 = _3393 ? _5593 : _5592;
    assign _5596 = _3162 ? _1304 : _5594;
    assign _252 = _5596;
    always @(posedge _331) begin
        if (_329)
            g_crc_0 <= _1304;
        else
            g_crc_0 <= _252;
    end
    assign _3803 = g_crc_0[31:31];
    assign _3805 = _3803 ^ _3804;
    assign _4316 = g_data_left_0 ? _4315 : _3805;
    assign _4317 = _1568 ? _3420 : _4316;
    assign _5597 = _1640 ? _4317 : g_last_0;
    assign _5598 = _1632 ? _5597 : g_last_0;
    assign _5600 = _1555 ? _5599 : _5598;
    assign _5602 = _3393 ? _3326 : _5600;
    assign _253 = _5602;
    always @(posedge _331) begin
        if (_329)
            g_last_0 <= vdd;
        else
            g_last_0 <= _253;
    end
    assign _3419 = ~ g_last_0;
    assign _3416 = _1559 == _1328;
    assign _3420 = _3416 ? _3419 : gnd;
    assign _5604 = _1475 == _1328;
    assign _5605 = _5604 ? _1465 : g_prev_0;
    assign _5606 = _1555 ? _5605 : g_prev_0;
    assign _5608 = _3393 ? _3326 : _5606;
    assign _254 = _5608;
    always @(posedge _331) begin
        if (_329)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _254;
    end
    assign _1728 = _1465 == g_prev_0;
    assign _1725 = _1475 == _1328;
    assign _1729 = _1725 ? _1728 : _1465;
    assign _3421 = _1729 == _3420;
    assign _3422 = ~ _3421;
    assign _3423 = _1568 & _3422;
    assign _5619 = _3423 ? _5614 : _5618;
    assign _5610 = g_cnt_0 + _6208;
    assign _5611 = g_data_left_0 ? _5610 : g_cnt_0;
    assign _5612 = _1568 ? g_cnt_0 : _5611;
    assign _5613 = _1640 ? _5612 : g_cnt_0;
    assign _5614 = _1632 ? _5613 : g_cnt_0;
    assign _5620 = _1555 ? _5619 : _5614;
    assign _5622 = _3393 ? _1228 : _5620;
    assign _255 = _5622;
    always @(posedge _331) begin
        if (_329)
            g_cnt_0 <= _1228;
        else
            g_cnt_0 <= _255;
    end
    assign g_data_left_0 = g_cnt_0 < _1589;
    assign _1633 = _1568 | g_data_left_0;
    assign _1640 = _1633 | _1639;
    assign _5639 = _1640 ? _5638 : g_run_0;
    assign _5640 = _1632 ? _5639 : g_run_0;
    assign _5658 = _1555 ? _5657 : _5640;
    assign _5660 = _3393 ? _1129 : _5658;
    assign _256 = _5660;
    always @(posedge _331) begin
        if (_329)
            g_run_0 <= _1129;
        else
            g_run_0 <= _256;
    end
    assign _1567 = g_run_0 == _1566;
    assign _5668 = _267[1:1];
    assign _5669 = ~ _5668;
    assign _5664 = _1385[4:0];
    assign _5666 = _5664 == _2575;
    assign _5661 = _1385[5:5];
    assign _5663 = _5661 == _3326;
    assign _5667 = _5663 & _5666;
    assign _5670 = _5667 & _5669;
    assign _5671 = _5670 ? _1315 : _1558;
    assign _5672 = _3533 ? _5671 : _1558;
    assign _257 = _5672;
    always @(posedge _331) begin
        if (_329)
            _1558 <= _1337;
        else
            _1558 <= _257;
    end
    assign _1559 = _1558[1:0];
    assign _1561 = _1559 == _2223;
    assign _1562 = ~ _1561;
    assign _1568 = _1562 & _1567;
    assign _3305 = ~ _1568;
    assign _3306 = _3305 & g_data_left_0;
    assign _3309 = _3306 & _3308;
    assign _1551 = ~ _1545;
    assign _1552 = _1548 & _1551;
    always @(posedge _331) begin
        if (_329)
            _1548 <= _1121;
        else
            _1548 <= _1545;
    end
    assign _1549 = ~ _1548;
    assign _1541 = _358[7:7];
    assign _1540 = _358[6:6];
    assign _1539 = _358[5:5];
    assign _1538 = _358[4:4];
    assign _1537 = _358[3:3];
    assign _1536 = _358[2:2];
    assign _1535 = _358[1:1];
    assign _1534 = _358[0:0];
    assign _1533 = _1452[2:0];
    always @* begin
        case (_1533)
        0:
            _1542 <= _1534;
        1:
            _1542 <= _1535;
        2:
            _1542 <= _1536;
        3:
            _1542 <= _1537;
        4:
            _1542 <= _1538;
        5:
            _1542 <= _1539;
        6:
            _1542 <= _1540;
        default:
            _1542 <= _1541;
        endcase
    end
    always @(posedge _331) begin
        if (_329)
            _1545 <= _1121;
        else
            _1545 <= _1542;
    end
    assign _1550 = _1545 & _1549;
    assign _1532 = _1446[2:2];
    assign _1553 = _1532 ? _1552 : _1550;
    assign _5680 = _267[1:1];
    assign _5681 = ~ _5680;
    assign _5676 = _1385[4:0];
    assign _5678 = _5676 == _2545;
    assign _5673 = _1385[5:5];
    assign _5675 = _5673 == _3326;
    assign _5679 = _5675 & _5678;
    assign _5682 = _5679 & _5681;
    assign _5683 = _5682 ? _1315 : _1491;
    assign _5684 = _3533 ? _5683 : _1491;
    assign _258 = _5684;
    always @(posedge _331) begin
        if (_329)
            _1491 <= _1337;
        else
            _1491 <= _258;
    end
    assign _5692 = _267[1:1];
    assign _5693 = ~ _5692;
    assign _5688 = _1385[4:0];
    assign _5690 = _5688 == _2551;
    assign _5685 = _1385[5:5];
    assign _5687 = _5685 == _3326;
    assign _5691 = _5687 & _5690;
    assign _5694 = _5691 & _5693;
    assign _5695 = _5694 ? _1315 : _1488;
    assign _5696 = _3533 ? _5695 : _1488;
    assign _259 = _5696;
    always @(posedge _331) begin
        if (_329)
            _1488 <= _1337;
        else
            _1488 <= _259;
    end
    assign _1492 = { _1488,
                     _1491 };
    assign _1522 = _1492[15:1];
    assign _1523 = { _1121,
                     _1522 };
    always @(posedge _331) begin
        if (_329)
            _1526 <= _1228;
        else
            _1526 <= _1523;
    end
    assign _1628 = _1526 == _1228;
    assign _1626 = _1484 == _1228;
    assign _1629 = _1519 ? _1628 : _1626;
    assign _1630 = _1480 ? vdd : _1629;
    assign _1631 = _1449 ? _1553 : _1630;
    assign _1623 = ~ _1447;
    assign _1622 = _1443 | _1621;
    assign _1624 = _1622 & _1623;
    assign _1632 = _1624 & _1631;
    assign _3310 = _1632 & _3309;
    assign _3316 = _3310 & _3315;
    assign _5697 = ~ _1447;
    assign _5698 = _1617 & _5697;
    assign _5699 = _5698 & _3316;
    assign _5703 = _5699 ? _1121 : _5701;
    assign _5212 = _269 == _3085;
    assign _5705 = _5212 ? _1121 : _5703;
    assign _5225 = _269 == _3079;
    assign _5223 = _269 == _3091;
    assign _5226 = _5223 | _5225;
    assign _5227 = _5226 | _2218;
    assign _5707 = _5227 ? _1121 : _5705;
    assign _260 = _5707;
    always @(posedge _331) begin
        if (_329)
            _2145 <= _1121;
        else
            _2145 <= _260;
    end
    assign _5709 = _2145 | _5708;
    assign _261 = _5709;
    assign _1618 = ~ _1447;
    assign _5717 = _267[1:1];
    assign _5718 = ~ _5717;
    assign _5713 = _1385[4:0];
    assign _5715 = _5713 == _2707;
    assign _5710 = _1385[5:5];
    assign _5712 = _5710 == _3326;
    assign _5716 = _5712 & _5715;
    assign _5719 = _5716 & _5718;
    assign _5720 = _5719 ? _1315 : _1616;
    assign _5721 = _3533 ? _5720 : _1616;
    assign _262 = _5721;
    always @(posedge _331) begin
        if (_329)
            _1616 <= _1337;
        else
            _1616 <= _262;
    end
    assign _1617 = _1616[7:7];
    assign _1619 = _1617 & _1618;
    assign _1620 = _1474 & _1619;
    assign _1621 = _1620 & _261;
    assign _4360 = _1474 & _1472;
    assign _681 = g_mode == _1387;
    assign _4359 = _1443 | _681;
    assign _4361 = _4359 | _4360;
    assign _4362 = _4361 | _1621;
    assign _4364 = _4362 & _4363;
    assign _5731 = _4364 ? _5730 : _1484;
    assign _5733 = _3393 ? _1228 : _5731;
    assign _263 = _5733;
    always @(posedge _331) begin
        if (_329)
            _1484 <= _1228;
        else
            _1484 <= _263;
    end
    assign _1498 = _1484 < _1497;
    assign _1499 = ~ _1498;
    assign _1481 = _1472 & _1477;
    assign _1500 = _1481 & _1499;
    assign _1517 = _1500 & _1516;
    assign _1519 = _1517 & _1518;
    assign _1528 = _1519 ? _1527 : _1520;
    assign _1475 = _1446[4:3];
    assign _1477 = _1475 == _1329;
    assign _1478 = ~ _1477;
    assign _1479 = _1474 | _1478;
    assign _1471 = ~ _1449;
    always @(posedge _331) begin
        if (_329)
            _1468 <= _1121;
        else
            _1468 <= _1465;
    end
    assign _1461 = _358[7:7];
    assign _1460 = _358[6:6];
    assign _1459 = _358[5:5];
    assign _1458 = _358[4:4];
    assign _1457 = _358[3:3];
    assign _1456 = _358[2:2];
    assign _1455 = _358[1:1];
    assign _1454 = _358[0:0];
    assign _5741 = _267[1:1];
    assign _5742 = ~ _5741;
    assign _5737 = _1385[4:0];
    assign _5739 = _5737 == _2569;
    assign _5734 = _1385[5:5];
    assign _5736 = _5734 == _3326;
    assign _5740 = _5736 & _5739;
    assign _5743 = _5740 & _5742;
    assign _5744 = _5743 ? _1315 : _1452;
    assign _5745 = _3533 ? _5744 : _1452;
    assign _264 = _5745;
    always @(posedge _331) begin
        if (_329)
            _1452 <= _1337;
        else
            _1452 <= _264;
    end
    assign _1453 = _1452[5:3];
    always @* begin
        case (_1453)
        0:
            _1462 <= _1454;
        1:
            _1462 <= _1455;
        2:
            _1462 <= _1456;
        3:
            _1462 <= _1457;
        4:
            _1462 <= _1458;
        5:
            _1462 <= _1459;
        6:
            _1462 <= _1460;
        default:
            _1462 <= _1461;
        endcase
    end
    always @(posedge _331) begin
        if (_329)
            _1465 <= _1121;
        else
            _1465 <= _1462;
    end
    assign _1469 = _1465 ^ _1468;
    assign _1470 = _1447 & _1469;
    assign _1472 = _1470 & _1471;
    assign _1480 = _1472 & _1479;
    assign _1531 = _1480 ? _1530 : _1528;
    assign _1449 = _1446[1:1];
    assign _1554 = _1449 ? _1553 : _1531;
    assign _5753 = _267[1:1];
    assign _5754 = ~ _5753;
    assign _5749 = _1385[4:0];
    assign _5751 = _5749 == _2563;
    assign _5746 = _1385[5:5];
    assign _5748 = _5746 == _3326;
    assign _5752 = _5748 & _5751;
    assign _5755 = _5752 & _5754;
    assign _5756 = _5755 ? _1315 : _1446;
    assign _5757 = _3533 ? _5756 : _1446;
    assign _265 = _5757;
    always @(posedge _331) begin
        if (_329)
            _1446 <= _1337;
        else
            _1446 <= _265;
    end
    assign _1447 = _1446[0:0];
    assign _1443 = g_mode == _1329;
    assign _1448 = _1443 & _1447;
    assign _1555 = _1448 & _1554;
    assign _5819 = _1555 ? _5818 : _5767;
    assign _1612 = _269 == _3091;
    assign _5821 = _1612 ? _2223 : _5819;
    assign _5473 = _269 == _3097;
    assign _5828 = _5473 ? _5827 : _5821;
    assign _3393 = _269 == _3085;
    assign _5835 = _3393 ? _5834 : _5828;
    assign _3161 = _269 == _3079;
    assign _3162 = _3161 | _2218;
    assign _5837 = _3162 ? _2223 : _5835;
    assign _266 = _5837;
    always @(posedge _331) begin
        if (_329)
            g_mode <= _2223;
        else
            g_mode <= _266;
    end
    assign _1474 = g_mode == _1328;
    assign _2141 = _1474 | _1443;
    assign _5838 = { _2141,
                     _2115 };
    assign _267 = _5838;
    assign _5846 = _267[0:0];
    assign _5847 = ~ _5846;
    assign _5842 = _1385[4:0];
    assign _5844 = _5842 == _2563;
    assign _5839 = _1385[5:5];
    assign _5841 = _5839 == _1121;
    assign _5845 = _5841 & _5844;
    assign _5848 = _5845 & _5847;
    assign _5849 = _5848 ? _1315 : _1740;
    assign _3532 = _1299 == _3091;
    assign _3533 = _1298 & _3532;
    assign _5850 = _3533 ? _5849 : _1740;
    assign _268 = _5850;
    always @(posedge _331) begin
        if (_329)
            _1740 <= _1337;
        else
            _1740 <= _268;
    end
    assign _1741 = _1740[0:0];
    assign _3355 = ~ _1741;
    assign _3356 = _1737 & _3355;
    assign _3358 = _3356 & _3357;
    assign _3360 = _3358 & _3359;
    assign _3364 = _3360 & _3363;
    assign _3365 = _3364 & _1848;
    assign _3368 = _3365 & _3367;
    assign _5864 = _3368 ? _2223 : _5862;
    assign _5916 = _1849 ? _5915 : _5864;
    assign _1906 = _269 == _3067;
    assign _5918 = _1906 ? _2223 : _5916;
    assign _4781 = _269 == _3073;
    assign _5925 = _4781 ? _5924 : _5918;
    assign _3354 = _269 == _3061;
    assign _5932 = _3354 ? _5931 : _5925;
    assign _2259 = _766[90:88];
    assign _2258 = _760[90:88];
    assign _2257 = _754[90:88];
    assign _2256 = _354[90:88];
    always @* begin
        case (f_winner)
        0:
            _2260 <= _2256;
        1:
            _2260 <= _2257;
        2:
            _2260 <= _2258;
        default:
            _2260 <= _2259;
        endcase
    end
    assign _2252 = _766[87:87];
    assign _2251 = _760[87:87];
    assign _2250 = _754[87:87];
    assign _2249 = _354[87:87];
    always @* begin
        case (f_winner)
        0:
            _2253 <= _2249;
        1:
            _2253 <= _2250;
        2:
            _2253 <= _2251;
        default:
            _2253 <= _2252;
        endcase
    end
    assign _5851 = ~ _2253;
    assign _5852 = _1245 & _5851;
    assign _5854 = _5852 ? _2260 : _1129;
    assign _269 = _5854;
    assign _3119 = _269 == _3079;
    assign _3120 = _3119 | _2218;
    assign _5934 = _3120 ? _2223 : _5932;
    assign _270 = _5934;
    always @(posedge _331) begin
        if (_329)
            g_mode_0 <= _2223;
        else
            g_mode_0 <= _270;
    end
    assign _1737 = g_mode_0 == _1329;
    assign _1742 = _1737 & _1741;
    assign _1849 = _1742 & _1848;
    assign _1864 = _1849 & _1863;
    assign _1885 = _1864 & g_data_left;
    assign _1898 = _1885 & _1897;
    assign _1904 = _1898 & _1903;
    assign _1952 = _1904 | _1951;
    assign _3112 = _1952 & _3111;
    assign _4004 = _3112 | _3155;
    assign _5937 = _1315[5:0];
    assign _5936 = _3250 == _2093;
    assign _5938 = _5936 ? _5937 : _1248;
    assign _5939 = _3248 ? _5938 : _1248;
    assign _271 = _5939;
    always @(posedge _331) begin
        if (_329)
            _1248 <= _2467;
        else
            _1248 <= _271;
    end
    assign _3113 = _1248[3:3];
    assign _4005 = _3113 & _4004;
    assign _272 = _4005;
    assign _4040 = _272 | _4039;
    assign _4042 = _4040 & _4041;
    assign _5940 = _4042 ^ _5345;
    assign _5946 = _5940 ? _5945 : _273;
    always @(posedge _331) begin
        if (_329)
            _5949 <= _2467;
        else
            _5949 <= _5946;
    end
    assign _273 = _5949;
    assign _650 = _273 == _2467;
    assign _5951 = _650 ? _1335 : _4236;
    assign _3281 = _749[28:27];
    assign _3279 = _766[95:94];
    assign _3278 = _760[95:94];
    assign _3277 = _754[95:94];
    assign _3276 = _354[95:94];
    always @* begin
        case (f_winner)
        0:
            _3280 <= _3276;
        1:
            _3280 <= _3277;
        2:
            _3280 <= _3278;
        default:
            _3280 <= _3279;
        endcase
    end
    assign _3282 = _2221 ? _3281 : _3280;
    always @* begin
        case (_3282)
        0:
            _5963 <= _643;
        1:
            _5963 <= _5951;
        2:
            _5963 <= _5960;
        default:
            _5963 <= _5962;
        endcase
    end
    assign _5964 = _2222 ? _5963 : _643;
    assign _274 = _5964;
    always @(posedge _331) begin
        if (_329)
            _643 <= _1337;
        else
            _643 <= _274;
    end
    assign _644 = _643[0:0];
    assign _5975 = 8'b00001000;
    assign _5974 = 8'b00000111;
    assign _5973 = _638 - _3141;
    assign _5970 = _749[30:29];
    assign _766 = _353[511:400];
    assign _5968 = _766[99:98];
    assign _760 = _353[399:288];
    assign _5967 = _760[99:98];
    assign _5966 = _754[99:98];
    assign _5965 = _354[99:98];
    always @* begin
        case (f_winner)
        0:
            _5969 <= _5965;
        1:
            _5969 <= _5966;
        2:
            _5969 <= _5967;
        default:
            _5969 <= _5968;
        endcase
    end
    assign _5971 = _2221 ? _5970 : _5969;
    always @* begin
        case (_5971)
        0:
            _5976 <= _638;
        1:
            _5976 <= _5973;
        2:
            _5976 <= _5974;
        default:
            _5976 <= _5975;
        endcase
    end
    assign _5977 = _2222 ? _5976 : _638;
    assign _275 = _5977;
    always @(posedge _331) begin
        if (_329)
            _638 <= _1337;
        else
            _638 <= _275;
    end
    assign _640 = _638 == _1337;
    assign _871 = _754[61:58];
    always @* begin
        case (_871)
        0:
            _872 <= vdd;
        1:
            _872 <= _640;
        2:
            _872 <= _644;
        3:
            _872 <= _648;
        4:
            _872 <= _650;
        5:
            _872 <= _652;
        6:
            _872 <= _656;
        7:
            _872 <= _662;
        8:
            _872 <= _667;
        9:
            _872 <= _670;
        10:
            _872 <= _673;
        11:
            _872 <= _676;
        12:
            _872 <= _681;
        13:
            _872 <= _684;
        14:
            _872 <= _687;
        default:
            _872 <= _690;
        endcase
    end
    assign _874 = _872 ^ _873;
    assign _866 = _754[57:42];
    assign _868 = _866 == _1118;
    assign _857 = _803[57:42];
    assign _858 = { gnd,
                    _857 };
    assign _859 = _858 + _846;
    always @(posedge _331) begin
        if (_329)
            _862 <= _1188;
        else
            _862 <= _859;
    end
    assign _863 = _862 < _802;
    assign _864 = ~ _863;
    assign _853 = _754[41:26];
    assign _855 = _853 == _1228;
    assign _598 = _594 + _3061;
    assign _5992 = _594 + _3061;
    assign _5988 = _594 == _3097;
    assign _5989 = ~ _5988;
    assign _5986 = _374[0:0];
    assign _5990 = _5986 & _5989;
    assign _5993 = _5990 ? _5992 : _594;
    assign _5983 = _374[0:0];
    assign _5984 = ~ _5983;
    assign _5982 = f_chg_now[0:0];
    assign _5985 = _5982 & _5984;
    assign _5995 = _5985 ? _3061 : _5993;
    assign _5979 = _338 == _1329;
    assign _5981 = _5979 ? _1129 : _594;
    assign _5978 = _338 == _1328;
    assign _5996 = _5978 ? _5995 : _5981;
    assign _276 = _5996;
    always @(posedge _331) begin
        if (_329)
            _594 <= _1129;
        else
            _594 <= _276;
    end
    assign _596 = _594 == _3097;
    assign _599 = _596 ? _594 : _598;
    assign _589 = _374[0:0];
    assign _590 = ~ _589;
    assign _588 = f_chg_now[0:0];
    assign _591 = _588 & _590;
    assign _601 = _591 ? _3061 : _599;
    assign _585 = f_changed_all[0:0];
    assign _586 = f_in_fetch & _585;
    assign _602 = _586 ? _601 : _1129;
    assign _837 = _807[0:0];
    assign _839 = _837 ? _602 : _1129;
    assign _577 = _573 + _3061;
    assign _6011 = _573 + _3061;
    assign _6007 = _573 == _3097;
    assign _6008 = ~ _6007;
    assign _6005 = _374[1:1];
    assign _6009 = _6005 & _6008;
    assign _6012 = _6009 ? _6011 : _573;
    assign _6002 = _374[1:1];
    assign _6003 = ~ _6002;
    assign _6001 = f_chg_now[1:1];
    assign _6004 = _6001 & _6003;
    assign _6014 = _6004 ? _3061 : _6012;
    assign _5998 = _338 == _1329;
    assign _6000 = _5998 ? _1129 : _573;
    assign _5997 = _338 == _1328;
    assign _6015 = _5997 ? _6014 : _6000;
    assign _277 = _6015;
    always @(posedge _331) begin
        if (_329)
            _573 <= _1129;
        else
            _573 <= _277;
    end
    assign _575 = _573 == _3097;
    assign _578 = _575 ? _573 : _577;
    assign _568 = _374[1:1];
    assign _569 = ~ _568;
    assign _567 = f_chg_now[1:1];
    assign _570 = _567 & _569;
    assign _580 = _570 ? _3061 : _578;
    assign _564 = f_changed_all[1:1];
    assign _565 = f_in_fetch & _564;
    assign _581 = _565 ? _580 : _1129;
    assign _834 = _807[1:1];
    assign _836 = _834 ? _581 : _1129;
    assign _840 = _836 < _839;
    assign _841 = _840 ? _839 : _836;
    assign _554 = _550 + _3061;
    assign _6030 = _550 + _3061;
    assign _6026 = _550 == _3097;
    assign _6027 = ~ _6026;
    assign _6024 = _374[2:2];
    assign _6028 = _6024 & _6027;
    assign _6031 = _6028 ? _6030 : _550;
    assign _6021 = _374[2:2];
    assign _6022 = ~ _6021;
    assign _6020 = f_chg_now[2:2];
    assign _6023 = _6020 & _6022;
    assign _6033 = _6023 ? _3061 : _6031;
    assign _6017 = _338 == _1329;
    assign _6019 = _6017 ? _1129 : _550;
    assign _6016 = _338 == _1328;
    assign _6034 = _6016 ? _6033 : _6019;
    assign _278 = _6034;
    always @(posedge _331) begin
        if (_329)
            _550 <= _1129;
        else
            _550 <= _278;
    end
    assign _552 = _550 == _3097;
    assign _555 = _552 ? _550 : _554;
    assign _545 = _374[2:2];
    assign _546 = ~ _545;
    assign _544 = f_chg_now[2:2];
    assign _547 = _544 & _546;
    assign _557 = _547 ? _3061 : _555;
    assign _541 = f_changed_all[2:2];
    assign _542 = f_in_fetch & _541;
    assign _558 = _542 ? _557 : _1129;
    assign _829 = _807[2:2];
    assign _831 = _829 ? _558 : _1129;
    assign _533 = _529 + _3061;
    assign _6049 = _529 + _3061;
    assign _6045 = _529 == _3097;
    assign _6046 = ~ _6045;
    assign _6043 = _374[3:3];
    assign _6047 = _6043 & _6046;
    assign _6050 = _6047 ? _6049 : _529;
    assign _6040 = _374[3:3];
    assign _6041 = ~ _6040;
    assign _6039 = f_chg_now[3:3];
    assign _6042 = _6039 & _6041;
    assign _6052 = _6042 ? _3061 : _6050;
    assign _6036 = _338 == _1329;
    assign _6038 = _6036 ? _1129 : _529;
    assign _6035 = _338 == _1328;
    assign _6053 = _6035 ? _6052 : _6038;
    assign _279 = _6053;
    always @(posedge _331) begin
        if (_329)
            _529 <= _1129;
        else
            _529 <= _279;
    end
    assign _531 = _529 == _3097;
    assign _534 = _531 ? _529 : _533;
    assign _524 = _374[3:3];
    assign _525 = ~ _524;
    assign _523 = f_chg_now[3:3];
    assign _526 = _523 & _525;
    assign _536 = _526 ? _3061 : _534;
    assign _520 = f_changed_all[3:3];
    assign _521 = f_in_fetch & _520;
    assign _537 = _521 ? _536 : _1129;
    assign _826 = _807[3:3];
    assign _828 = _826 ? _537 : _1129;
    assign _832 = _828 < _831;
    assign _833 = _832 ? _831 : _828;
    assign _842 = _833 < _841;
    assign _843 = _842 ? _841 : _833;
    assign _508 = _504 + _3061;
    assign _6068 = _504 + _3061;
    assign _6064 = _504 == _3097;
    assign _6065 = ~ _6064;
    assign _6062 = _374[4:4];
    assign _6066 = _6062 & _6065;
    assign _6069 = _6066 ? _6068 : _504;
    assign _6059 = _374[4:4];
    assign _6060 = ~ _6059;
    assign _6058 = f_chg_now[4:4];
    assign _6061 = _6058 & _6060;
    assign _6071 = _6061 ? _3061 : _6069;
    assign _6055 = _338 == _1329;
    assign _6057 = _6055 ? _1129 : _504;
    assign _6054 = _338 == _1328;
    assign _6072 = _6054 ? _6071 : _6057;
    assign _280 = _6072;
    always @(posedge _331) begin
        if (_329)
            _504 <= _1129;
        else
            _504 <= _280;
    end
    assign _506 = _504 == _3097;
    assign _509 = _506 ? _504 : _508;
    assign _499 = _374[4:4];
    assign _500 = ~ _499;
    assign _498 = f_chg_now[4:4];
    assign _501 = _498 & _500;
    assign _511 = _501 ? _3061 : _509;
    assign _495 = f_changed_all[4:4];
    assign _496 = f_in_fetch & _495;
    assign _512 = _496 ? _511 : _1129;
    assign _819 = _807[4:4];
    assign _821 = _819 ? _512 : _1129;
    assign _487 = _483 + _3061;
    assign _6087 = _483 + _3061;
    assign _6083 = _483 == _3097;
    assign _6084 = ~ _6083;
    assign _6081 = _374[5:5];
    assign _6085 = _6081 & _6084;
    assign _6088 = _6085 ? _6087 : _483;
    assign _6078 = _374[5:5];
    assign _6079 = ~ _6078;
    assign _6077 = f_chg_now[5:5];
    assign _6080 = _6077 & _6079;
    assign _6090 = _6080 ? _3061 : _6088;
    assign _6074 = _338 == _1329;
    assign _6076 = _6074 ? _1129 : _483;
    assign _6073 = _338 == _1328;
    assign _6091 = _6073 ? _6090 : _6076;
    assign _281 = _6091;
    always @(posedge _331) begin
        if (_329)
            _483 <= _1129;
        else
            _483 <= _281;
    end
    assign _485 = _483 == _3097;
    assign _488 = _485 ? _483 : _487;
    assign _478 = _374[5:5];
    assign _479 = ~ _478;
    assign _477 = f_chg_now[5:5];
    assign _480 = _477 & _479;
    assign _490 = _480 ? _3061 : _488;
    assign _474 = f_changed_all[5:5];
    assign _475 = f_in_fetch & _474;
    assign _491 = _475 ? _490 : _1129;
    assign _816 = _807[5:5];
    assign _818 = _816 ? _491 : _1129;
    assign _822 = _818 < _821;
    assign _823 = _822 ? _821 : _818;
    assign _464 = _460 + _3061;
    assign _6106 = _460 + _3061;
    assign _6102 = _460 == _3097;
    assign _6103 = ~ _6102;
    assign _6100 = _374[6:6];
    assign _6104 = _6100 & _6103;
    assign _6107 = _6104 ? _6106 : _460;
    assign _6097 = _374[6:6];
    assign _6098 = ~ _6097;
    assign _6096 = f_chg_now[6:6];
    assign _6099 = _6096 & _6098;
    assign _6109 = _6099 ? _3061 : _6107;
    assign _6093 = _338 == _1329;
    assign _6095 = _6093 ? _1129 : _460;
    assign _6092 = _338 == _1328;
    assign _6110 = _6092 ? _6109 : _6095;
    assign _282 = _6110;
    always @(posedge _331) begin
        if (_329)
            _460 <= _1129;
        else
            _460 <= _282;
    end
    assign _462 = _460 == _3097;
    assign _465 = _462 ? _460 : _464;
    assign _455 = _374[6:6];
    assign _456 = ~ _455;
    assign _454 = f_chg_now[6:6];
    assign _457 = _454 & _456;
    assign _467 = _457 ? _3061 : _465;
    assign _451 = f_changed_all[6:6];
    assign _452 = f_in_fetch & _451;
    assign _468 = _452 ? _467 : _1129;
    assign _811 = _807[6:6];
    assign _813 = _811 ? _468 : _1129;
    assign _443 = _439 + _3061;
    assign _6125 = _439 + _3061;
    assign _6121 = _439 == _3097;
    assign _6122 = ~ _6121;
    assign _6119 = _374[7:7];
    assign _6123 = _6119 & _6122;
    assign _6126 = _6123 ? _6125 : _439;
    assign _6116 = _374[7:7];
    assign _6117 = ~ _6116;
    assign _6115 = f_chg_now[7:7];
    assign _6118 = _6115 & _6117;
    assign _6128 = _6118 ? _3061 : _6126;
    assign _6112 = _338 == _1329;
    assign _6114 = _6112 ? _1129 : _439;
    assign _6111 = _338 == _1328;
    assign _6129 = _6111 ? _6128 : _6114;
    assign _283 = _6129;
    always @(posedge _331) begin
        if (_329)
            _439 <= _1129;
        else
            _439 <= _283;
    end
    assign _441 = _439 == _3097;
    assign _444 = _441 ? _439 : _443;
    assign _434 = _374[7:7];
    assign _435 = ~ _434;
    assign _433 = f_chg_now[7:7];
    assign _436 = _433 & _435;
    assign _446 = _436 ? _3061 : _444;
    assign _430 = f_changed_all[7:7];
    assign _431 = f_in_fetch & _430;
    assign _447 = _431 ? _446 : _1129;
    assign _807 = _803[23:16];
    assign _808 = _807[7:7];
    assign _810 = _808 ? _447 : _1129;
    assign _814 = _810 < _813;
    assign _815 = _814 ? _813 : _810;
    assign _824 = _815 < _823;
    assign _825 = _824 ? _823 : _815;
    assign _844 = _825 < _843;
    assign _845 = _844 ? _843 : _825;
    assign _846 = { _1172,
                    _845 };
    assign _6132 = f_beat == _3061;
    assign _6133 = _6132 ? _304 : _352;
    assign _6130 = _338 == _1328;
    assign _6134 = _6130 ? _6133 : _352;
    assign _284 = _6134;
    always @(posedge _331) begin
        if (_329)
            _352 <= _1403;
        else
            _352 <= _284;
    end
    assign _419 = f_beat == _3061;
    assign _420 = f_in_fetch & _419;
    assign _421 = _420 ? _304 : _352;
    assign _6137 = f_beat == _3067;
    assign _6138 = _6137 ? _304 : _349;
    assign _6135 = _338 == _1328;
    assign _6139 = _6135 ? _6138 : _349;
    assign _285 = _6139;
    always @(posedge _331) begin
        if (_329)
            _349 <= _1403;
        else
            _349 <= _285;
    end
    assign _415 = f_beat == _3067;
    assign _416 = f_in_fetch & _415;
    assign _417 = _416 ? _304 : _349;
    assign _6142 = f_beat == _3073;
    assign _6143 = _6142 ? _304 : _346;
    assign _6140 = _338 == _1328;
    assign _6144 = _6140 ? _6143 : _346;
    assign _286 = _6144;
    always @(posedge _331) begin
        if (_329)
            _346 <= _1403;
        else
            _346 <= _286;
    end
    assign _411 = f_beat == _3073;
    assign _412 = f_in_fetch & _411;
    assign _413 = _412 ? _304 : _346;
    assign _407 = f_beat == _3079;
    assign _408 = f_in_fetch & _407;
    assign _409 = _408 ? _304 : _343;
    assign _422 = { _409,
                    _413,
                    _417,
                    _421 };
    assign _803 = _422[287:176];
    assign _804 = _803[41:26];
    assign _805 = { gnd,
                    _804 };
    assign _847 = _805 + _846;
    always @(posedge _331) begin
        if (_329)
            _850 <= _1188;
        else
            _850 <= _847;
    end
    assign _802 = { gnd,
                    _799 };
    assign _851 = _802 < _850;
    assign _852 = ~ _851;
    assign _856 = _852 | _855;
    assign _865 = _856 & _864;
    assign _6172 = _395 + _6208;
    assign _6168 = _395 == _1118;
    assign _6169 = ~ _6168;
    assign _6170 = _6166 & _6169;
    assign _6173 = _6170 ? _6172 : _395;
    assign _6152 = _6151[2:2];
    assign _6153 = _2222 & _6152;
    assign _6175 = _6153 ? _1228 : _6173;
    assign _6177 = _2215 ? _1228 : _6175;
    assign _287 = _6177;
    always @(posedge _331) begin
        if (_329)
            _395 <= _1228;
        else
            _395 <= _287;
    end
    assign _6189 = _392 + _6208;
    assign _6185 = _392 == _1118;
    assign _6186 = ~ _6185;
    assign _6164 = 9'b111111111;
    assign _6165 = _6157 == _6164;
    assign _6162 = 6'b111111;
    assign _6161 = _6157[5:0];
    assign _6163 = _6161 == _6162;
    assign _6156 = 9'b000000000;
    assign _6178 = 9'b000000001;
    assign _6179 = _6157 + _6178;
    assign _6181 = _2215 ? _6156 : _6179;
    assign _288 = _6181;
    always @(posedge _331) begin
        if (_329)
            _6157 <= _6156;
        else
            _6157 <= _288;
    end
    assign _6158 = _6157[2:0];
    assign _6160 = _6158 == _3097;
    assign _6154 = _749[63:62];
    always @* begin
        case (_6154)
        0:
            _6166 <= vdd;
        1:
            _6166 <= _6160;
        2:
            _6166 <= _6163;
        default:
            _6166 <= _6165;
        endcase
    end
    assign _6187 = _6166 & _6186;
    assign _6190 = _6187 ? _6189 : _392;
    assign _6182 = _6151[1:1];
    assign _6183 = _2222 & _6182;
    assign _6192 = _6183 ? _1228 : _6190;
    assign _6194 = _2215 ? _1228 : _6192;
    assign _289 = _6194;
    always @(posedge _331) begin
        if (_329)
            _392 <= _1228;
        else
            _392 <= _289;
    end
    assign _798 = _754[25:24];
    always @* begin
        case (_798)
        0:
            _799 <= _389;
        1:
            _799 <= _392;
        2:
            _799 <= _395;
        default:
            _799 <= _395;
        endcase
    end
    assign _801 = _799 == _1118;
    assign _869 = _801 ? _868 : _865;
    always @(posedge _331) begin
        if (_329)
            _377 <= _1337;
        else
            _377 <= _361;
    end
    assign f_chg_now = _361 ^ _377;
    assign _6196 = _338 == _1329;
    assign _6198 = _6196 ? _1337 : _374;
    assign _6195 = _338 == _1328;
    assign _6199 = _6195 ? f_changed_all : _6198;
    assign _6201 = _2215 ? _1337 : _6199;
    assign _290 = _6201;
    always @(posedge _331) begin
        if (_329)
            _374 <= _1337;
        else
            _374 <= _290;
    end
    assign f_changed_all = _374 | f_chg_now;
    assign _792 = f_changed_all & f_chgmask1;
    assign _794 = _792 == _1337;
    assign _795 = ~ _794;
    assign f_chgmask1 = _754[23:16];
    assign _791 = f_chgmask1 == _1337;
    assign _796 = _791 | _795;
    assign _785 = _754[7:0];
    assign _783 = _754[15:8];
    assign _292 = pins_in;
    always @(posedge _331) begin
        if (_329)
            _358 <= _1337;
        else
            _358 <= _292;
    end
    always @(posedge _331) begin
        if (_329)
            _361 <= _1337;
        else
            _361 <= _358;
    end
    assign _784 = _361 ^ _783;
    assign _786 = _784 & _785;
    assign _788 = _786 == _1337;
    assign _754 = _353[287:176];
    assign f_valid1 = _754[111:111];
    assign _789 = f_valid1 & _788;
    assign _797 = _789 & _796;
    assign _870 = _797 & _869;
    assign _875 = _870 & _874;
    assign _914 = _875 & _913;
    assign _915 = f_in_eval & _914;
    assign _919 = _915 & _918;
    assign f_fire1 = _919 & _781;
    assign _1063 = f_fire1 ? _1328 : _1061;
    assign f_winner = f_fire0 ? _2223 : _1063;
    always @* begin
        case (f_winner)
        0:
            _6149 <= _6145;
        1:
            _6149 <= _6146;
        2:
            _6149 <= _6147;
        default:
            _6149 <= _6148;
        endcase
    end
    assign _6151 = _2221 ? _6150 : _6149;
    assign _6202 = _6151[0:0];
    assign _2220 = f_beat == _3079;
    assign f_in_fetch = _338 == _1328;
    assign _2221 = f_in_fetch & _2220;
    assign _2222 = _2221 | _1245;
    assign _6203 = _2222 & _6202;
    assign _6212 = _6203 ? _1228 : _6210;
    assign _6214 = _2215 ? _1228 : _6212;
    assign _293 = _6214;
    always @(posedge _331) begin
        if (_329)
            _389 <= _1228;
        else
            _389 <= _293;
    end
    assign _2431 = _749[33:32];
    always @* begin
        case (_2431)
        0:
            _2432 <= _389;
        1:
            _2432 <= _392;
        2:
            _2432 <= _395;
        default:
            _2432 <= _395;
        endcase
    end
    assign _2430 = _749[49:34];
    assign _2433 = _2430 < _2432;
    assign _749 = _353[63:0];
    assign _2428 = _749[31:31];
    assign _2426 = ~ _1245;
    assign _2427 = f_in_eval & _2426;
    assign _2429 = _2427 & _2428;
    assign _2434 = _2429 & _2433;
    assign _2439 = _2434 & _2438;
    assign _2461 = _2439 | f_unexp_now;
    assign f_viol_now = _2461 | f_amb_now;
    assign _6220 = f_viol_now ? _6219 : f_beat;
    assign _6223 = _1245 ? _6222 : _6220;
    assign _6216 = _338 == _1329;
    assign _6224 = _6216 ? _6223 : f_beat;
    assign _6215 = _338 == _1328;
    assign _6227 = _6215 ? _6226 : _6224;
    assign _6229 = _2215 ? _1129 : _6227;
    assign _294 = _6229;
    always @(posedge _331) begin
        if (_329)
            f_beat <= _1129;
        else
            f_beat <= _294;
    end
    assign _6232 = f_beat == _3079;
    assign _6233 = _6232 ? _304 : _343;
    assign _6230 = _338 == _1328;
    assign _6234 = _6230 ? _6233 : _343;
    assign _295 = _6234;
    always @(posedge _331) begin
        if (_329)
            _343 <= _1403;
        else
            _343 <= _295;
    end
    assign _353 = { _343,
                    _346,
                    _349,
                    _352 };
    assign _354 = _353[175:64];
    assign f_valid0 = _354[111:111];
    assign _368 = f_valid0 & _367;
    assign _385 = _368 & _384;
    assign _634 = _385 & _633;
    assign _694 = _634 & _693;
    assign _738 = _694 & _737;
    assign f_in_eval = _338 == _1329;
    assign _739 = f_in_eval & _738;
    assign _748 = _739 & _747;
    assign f_fire0 = _748 & _781;
    assign _1149 = f_fire0 | f_fire1;
    assign _1150 = _1149 | f_fire2;
    assign _1245 = _1150 | f_fire3;
    assign _6498 = _1245 ? _6497 : _6495;
    assign _6483 = _338 == _1387;
    assign _6485 = _6483 ? _2223 : _338;
    assign _6481 = _338 == _1329;
    assign _6499 = _6481 ? _6498 : _6485;
    assign _6480 = _338 == _1328;
    assign _6502 = _6480 ? _6501 : _6499;
    assign _6237 = _1315[1:1];
    assign _6236 = _3250 == _2098;
    assign _6238 = _6236 ? _6237 : _1121;
    assign _6239 = _3248 ? _6238 : _1121;
    assign _296 = _6239;
    always @(posedge _331) begin
        if (_329)
            _2218 <= _1121;
        else
            _2218 <= _296;
    end
    assign _6504 = _2218 ? _2223 : _6502;
    assign _6242 = _1315[5:0];
    assign _6241 = _3250 == _2083;
    assign _6243 = _6241 ? _6242 : _2211;
    assign _6244 = _3248 ? _6243 : _2211;
    assign _297 = _6244;
    always @(posedge _331) begin
        if (_329)
            _2211 <= _2467;
        else
            _2211 <= _297;
    end
    assign _2212 = { gnd,
                     _2211 };
    assign _2213 = _2212 < _1427;
    assign _6247 = _1315[5:0];
    assign _6246 = _3250 == _2088;
    assign _6248 = _6246 ? _6247 : _2206;
    assign _6249 = _3248 ? _6248 : _2206;
    assign _298 = _6249;
    always @(posedge _331) begin
        if (_329)
            _2206 <= _2467;
        else
            _2206 <= _298;
    end
    assign gnd = 1'b0;
    assign _2207 = { gnd,
                     _2206 };
    assign _2208 = _2207 < _1427;
    assign _2214 = _2208 & _2213;
    assign _6256 = _6255 ? _1315 : _6252;
    assign _6257 = _3337 ? _6256 : _6252;
    assign _299 = _6257;
    always @(posedge _331) begin
        if (_329)
            _6252 <= _1337;
        else
            _6252 <= _299;
    end
    assign _6264 = _6263 ? _1315 : _6260;
    assign _6265 = _3337 ? _6264 : _6260;
    assign _300 = _6265;
    always @(posedge _331) begin
        if (_329)
            _6260 <= _1337;
        else
            _6260 <= _300;
    end
    assign _6272 = _6271 ? _1315 : _6268;
    assign _6273 = _3337 ? _6272 : _6268;
    assign _301 = _6273;
    always @(posedge _331) begin
        if (_329)
            _6268 <= _1337;
        else
            _6268 <= _301;
    end
    assign _6280 = _6279 ? _1315 : _6276;
    assign _6281 = _3337 ? _6280 : _6276;
    assign _302 = _6281;
    always @(posedge _331) begin
        if (_329)
            _6276 <= _1337;
        else
            _6276 <= _302;
    end
    assign _6469 = { _6276,
                     _6268,
                     _6260,
                     _6252 };
    assign _6467 = 32'b11111111111111111111111111111111;
    assign _6396 = 32'b11101101101110001000001100100000;
    assign _6394 = _6388[31:1];
    assign _6395 = { _1121,
                     _6394 };
    assign _6397 = _6395 ^ _6396;
    assign _6391 = _6388[31:1];
    assign _6392 = { _1121,
                     _6391 };
    assign _6384 = _6378[31:1];
    assign _6385 = { _1121,
                     _6384 };
    assign _6387 = _6385 ^ _6396;
    assign _6381 = _6378[31:1];
    assign _6382 = { _1121,
                     _6381 };
    assign _6374 = _6368[31:1];
    assign _6375 = { _1121,
                     _6374 };
    assign _6377 = _6375 ^ _6396;
    assign _6371 = _6368[31:1];
    assign _6372 = { _1121,
                     _6371 };
    assign _6364 = _6358[31:1];
    assign _6365 = { _1121,
                     _6364 };
    assign _6367 = _6365 ^ _6396;
    assign _6361 = _6358[31:1];
    assign _6362 = { _1121,
                     _6361 };
    assign _6354 = _6348[31:1];
    assign _6355 = { _1121,
                     _6354 };
    assign _6357 = _6355 ^ _6396;
    assign _6351 = _6348[31:1];
    assign _6352 = { _1121,
                     _6351 };
    assign _6344 = _6338[31:1];
    assign _6345 = { _1121,
                     _6344 };
    assign _6347 = _6345 ^ _6396;
    assign _6341 = _6338[31:1];
    assign _6342 = { _1121,
                     _6341 };
    assign _6334 = _6328[31:1];
    assign _6335 = { _1121,
                     _6334 };
    assign _6337 = _6335 ^ _6396;
    assign _6331 = _6328[31:1];
    assign _6332 = { _1121,
                     _6331 };
    assign _6324 = _6318[31:1];
    assign _6325 = { _1121,
                     _6324 };
    assign _6327 = _6325 ^ _6396;
    assign _6321 = _6318[31:1];
    assign _6322 = { _1121,
                     _6321 };
    assign _6315 = _304[127:120];
    assign _6314 = _304[119:112];
    assign _6313 = _304[111:104];
    assign _6312 = _304[103:96];
    assign _6311 = _304[95:88];
    assign _6310 = _304[87:80];
    assign _6309 = _304[79:72];
    assign _6308 = _304[71:64];
    assign _6307 = _304[63:56];
    assign _6306 = _304[55:48];
    assign _6305 = _304[47:40];
    assign _6304 = _304[39:32];
    assign _6303 = _304[31:24];
    assign _6302 = _304[23:16];
    assign _6301 = _304[15:8];
    assign _304 = ram_rec_rdata;
    assign _6300 = _304[7:0];
    assign _6297 = 13'b0000000000001;
    assign _6298 = f_sw_cnt - _6297;
    assign _6299 = _6298[3:0];
    always @* begin
        case (_6299)
        0:
            _6316 <= _6300;
        1:
            _6316 <= _6301;
        2:
            _6316 <= _6302;
        3:
            _6316 <= _6303;
        4:
            _6316 <= _6304;
        5:
            _6316 <= _6305;
        6:
            _6316 <= _6306;
        7:
            _6316 <= _6307;
        8:
            _6316 <= _6308;
        9:
            _6316 <= _6309;
        10:
            _6316 <= _6310;
        11:
            _6316 <= _6311;
        12:
            _6316 <= _6312;
        13:
            _6316 <= _6313;
        14:
            _6316 <= _6314;
        default:
            _6316 <= _6315;
        endcase
    end
    assign _6317 = { _3438,
                     _6316 };
    assign _6294 = f_sw_cnt == _1136;
    assign _6295 = ~ _6294;
    assign _6399 = _6295 ? _6398 : _6292;
    assign _6292 = _6287 ? _6467 : _6290;
    assign _6400 = f_sweeping ? _6399 : _6292;
    assign _305 = _6400;
    always @(posedge _331) begin
        if (_329)
            _6290 <= _6467;
        else
            _6290 <= _305;
    end
    assign _6318 = _6290 ^ _6317;
    assign _6319 = _6318[0:0];
    assign _6328 = _6319 ? _6327 : _6322;
    assign _6329 = _6328[0:0];
    assign _6338 = _6329 ? _6337 : _6332;
    assign _6339 = _6338[0:0];
    assign _6348 = _6339 ? _6347 : _6342;
    assign _6349 = _6348[0:0];
    assign _6358 = _6349 ? _6357 : _6352;
    assign _6359 = _6358[0:0];
    assign _6368 = _6359 ? _6367 : _6362;
    assign _6369 = _6368[0:0];
    assign _6378 = _6369 ? _6377 : _6372;
    assign _6379 = _6378[0:0];
    assign _6388 = _6379 ? _6387 : _6382;
    assign _6389 = _6388[0:0];
    assign _6398 = _6389 ? _6397 : _6392;
    assign _6468 = _6398 ^ _6467;
    assign f_sw_match = _6468 == _6469;
    assign _6471 = f_sw_last ? f_sw_match : _6466;
    assign _6473 = _6454 ? _1121 : _6471;
    assign _1676 = ~ f_sweeping;
    assign _1675 = _1674 & _1365;
    assign f_store_we = _1675 & _1676;
    assign _6461 = f_store_we | _6451;
    assign _6462 = _6461 | f_spec_we;
    assign _6464 = _6462 ? _1121 : f_image_valid;
    assign _6466 = _6287 ? _1121 : _6464;
    assign _1426 = 7'b1000000;
    assign _6413 = _1426 < _6403;
    assign _6407 = _1315[6:0];
    assign _6408 = _6406 ? _6407 : _6403;
    assign _6409 = _3337 ? _6408 : _6403;
    assign _306 = _6409;
    always @(posedge _331) begin
        if (_329)
            _6403 <= _1324;
        else
            _6403 <= _306;
    end
    assign _6411 = _6403 == _1324;
    assign _6414 = _6411 | _6413;
    assign _6416 = _6414 ? _1426 : _6403;
    assign _6417 = f_spec_we ? _6416 : _1427;
    assign _307 = _6417;
    always @(posedge _331) begin
        if (_329)
            _1427 <= _1426;
        else
            _1427 <= _307;
    end
    assign _1429 = { _1427,
                     _2467 };
    assign _6421 = f_sw_cnt + _6297;
    assign _6419 = _6287 ? _1136 : f_sw_cnt;
    assign _6422 = f_sweeping ? _6421 : _6419;
    assign _308 = _6422;
    always @(posedge _331) begin
        if (_329)
            f_sw_cnt <= _1136;
        else
            f_sw_cnt <= _308;
    end
    assign f_sw_last = f_sw_cnt == _1429;
    assign _6457 = f_sw_last ? _1121 : _6447;
    assign _6404 = _1385[3:0];
    assign _6406 = _6404 == _2028;
    assign _6425 = _6406 ? _3326 : _1121;
    assign _6426 = _3337 ? _6425 : _1121;
    assign _309 = _6426;
    always @(posedge _331) begin
        if (_329)
            _3458 <= _1121;
        else
            _3458 <= _309;
    end
    assign f_spec_we = _3458 & _1365;
    assign _6253 = _1385[3:0];
    assign _6255 = _6253 == _2058;
    assign _6429 = _6255 ? _3326 : _1121;
    assign _6261 = _1385[3:0];
    assign _6263 = _6261 == _2053;
    assign _6431 = _6263 ? _3326 : _6429;
    assign _6269 = _1385[3:0];
    assign _6271 = _6269 == _2048;
    assign _6433 = _6271 ? _3326 : _6431;
    assign _6277 = _1385[3:0];
    assign _6279 = _6277 == _2043;
    assign _6435 = _6279 ? _3326 : _6433;
    assign _3336 = _1385[4:4];
    assign _3333 = _1385[5:5];
    assign _3334 = ~ _3333;
    assign _3331 = _1299 == _1129;
    assign _3332 = _1298 & _3331;
    assign _3335 = _3332 & _3334;
    assign _3337 = _3335 & _3336;
    assign _6436 = _3337 ? _6435 : _1121;
    assign _310 = _6436;
    always @(posedge _331) begin
        if (_329)
            _6451 <= _1121;
        else
            _6451 <= _310;
    end
    assign _2174 = _1385[3:0];
    assign _2176 = _2174 == _2022;
    assign _6439 = _2176 ? _3326 : _1121;
    assign _1400 = _1299 == _3061;
    assign _1401 = _1298 & _1400;
    assign _6440 = _1401 ? _6439 : _1121;
    assign _311 = _6440;
    always @(posedge _331) begin
        if (_329)
            _1674 <= _1121;
        else
            _1674 <= _311;
    end
    assign _6448 = _2199 | _1674;
    assign _6452 = _6448 | _6451;
    assign _6453 = _6452 | f_spec_we;
    assign _6454 = f_sweeping & _6453;
    assign _6459 = _6454 ? _1121 : _6457;
    assign _6286 = ~ f_sweeping;
    assign _6443 = _1315[4:4];
    assign _6442 = _3250 == _2098;
    assign _6444 = _6442 ? _6443 : _1121;
    assign _6445 = _3248 ? _6444 : _1121;
    assign _312 = _6445;
    always @(posedge _331) begin
        if (_329)
            _6284 <= _1121;
        else
            _6284 <= _312;
    end
    assign _6285 = _6284 & _1365;
    assign _6287 = _6285 & _6286;
    assign _6447 = _6287 ? _3326 : f_sweeping;
    assign _6460 = f_sweeping ? _6459 : _6447;
    assign _313 = _6460;
    always @(posedge _331) begin
        if (_329)
            f_sweeping <= _1121;
        else
            f_sweeping <= _313;
    end
    assign _6474 = f_sweeping ? _6473 : _6466;
    assign _314 = _6474;
    always @(posedge _331) begin
        if (_329)
            f_image_valid <= _1121;
        else
            f_image_valid <= _314;
    end
    assign _6477 = _1315[0:0];
    assign _3250 = _1385[3:0];
    assign _6476 = _3250 == _2098;
    assign _6478 = _6476 ? _6477 : _1121;
    assign _3246 = _1385[4:4];
    assign _3247 = ~ _3246;
    assign _3243 = _1385[5:5];
    assign _3244 = ~ _3243;
    assign _3241 = _1299 == _1129;
    assign _1297 = ~ _1296;
    assign _1292 = _1286 & _1291;
    assign _1298 = _1292 & _1297;
    assign _3242 = _1298 & _3241;
    assign _3245 = _3242 & _3244;
    assign _3248 = _3245 & _3247;
    assign _6479 = _3248 ? _6478 : _1121;
    assign _315 = _6479;
    always @(posedge _331) begin
        if (_329)
            _2199 <= _1121;
        else
            _2199 <= _315;
    end
    assign _2203 = _2199 & f_image_valid;
    assign _2215 = _2203 & _2214;
    assign _6506 = _2215 ? _1328 : _6504;
    assign _316 = _6506;
    always @(posedge _331) begin
        if (_329)
            _338 <= _2223;
        else
            _338 <= _316;
    end
    assign _1365 = _338 == _2223;
    assign _2421 = ~ _1365;
    assign _317 = _2421;
    assign _6570 = { _317,
                     _111,
                     _109,
                     _101,
                     _6568,
                     _6569,
                     _98,
                     _97 };
    assign _6567 = _1385[3:0];
    always @* begin
        case (_6567)
        0:
            _6588 <= _6570;
        1:
            _6588 <= _6572;
        2:
            _6588 <= _6574;
        3:
            _6588 <= _6576;
        4:
            _6588 <= _2289;
        5:
            _6588 <= _660;
        6:
            _6588 <= _6577;
        7:
            _6588 <= _6579;
        8:
            _6588 <= _6580;
        9:
            _6588 <= _6581;
        10:
            _6588 <= _6582;
        11:
            _6588 <= _6583;
        12:
            _6588 <= _6584;
        13:
            _6588 <= _6585;
        14:
            _6588 <= _1337;
        default:
            _6588 <= _1337;
        endcase
    end
    assign _6566 = _1385[4:4];
    assign _6605 = _6566 ? _6604 : _6588;
    assign _6525 = _1385[15:3];
    assign _6527 = { _6525,
                     _1129 };
    assign _6524 = _1385 + _6208;
    assign _6519 = _1385[2:0];
    assign _6521 = _6519 == _3085;
    assign _6518 = _1299 == _3073;
    assign _6522 = _6518 & _6521;
    assign _6528 = _6522 ? _6527 : _6524;
    assign _6514 = _1385[15:8];
    assign _6515 = { _6514,
                     _1315 };
    assign _6511 = _1385[7:0];
    assign _6512 = { _1315,
                     _6511 };
    assign _6510 = _1289 == _1328;
    assign _6513 = _6510 ? _6512 : _1385;
    assign _6508 = _1289 == _1329;
    assign _6516 = _6508 ? _6515 : _6513;
    assign _6529 = _1291 ? _6528 : _6516;
    assign _6530 = _1286 ? _6529 : _1385;
    assign _318 = _6530;
    always @(posedge _331) begin
        if (_329)
            _1385 <= _1228;
        else
            _1385 <= _318;
    end
    assign _6565 = _1385[5:5];
    assign _6622 = _6565 ? _6621 : _6605;
    assign _1299 = _1295[2:0];
    always @* begin
        case (_1299)
        0:
            _6646 <= _6622;
        1:
            _6646 <= _1337;
        2:
            _6646 <= _6629;
        3:
            _6646 <= _6639;
        4:
            _6646 <= _1337;
        5:
            _6646 <= _6642;
        6:
            _6646 <= _1337;
        default:
            _6646 <= _6645;
        endcase
    end
    assign _320 = mosi;
    always @(posedge _331) begin
        if (_329)
            _1311 <= _1121;
        else
            _1311 <= _320;
    end
    always @(posedge _331) begin
        if (_329)
            _1314 <= _1121;
        else
            _1314 <= _1311;
    end
    assign _6531 = _1315[6:0];
    assign _6532 = _1280 ? _6531 : _1308;
    assign _321 = _6532;
    always @(posedge _331) begin
        if (_329)
            _1308 <= _1324;
        else
            _1308 <= _321;
    end
    assign _1315 = { _1308,
                     _1314 };
    assign _6538 = _1289 == _2223;
    assign _6539 = _6538 ? _1315 : _1295;
    assign _6540 = _1286 ? _6539 : _1295;
    assign _6542 = _6536 ? _1337 : _6540;
    assign _322 = _6542;
    always @(posedge _331) begin
        if (_329)
            _1295 <= _1337;
        else
            _1295 <= _322;
    end
    assign _1296 = _1295[7:7];
    assign _6547 = _1289 + _1328;
    assign _6544 = _1289 == _1387;
    assign _6545 = ~ _6544;
    assign _6548 = _6545 ? _6547 : _1289;
    assign _1285 = _1283 == _3097;
    assign _1286 = _1280 & _1285;
    assign _6549 = _1286 ? _6548 : _1289;
    assign _6551 = _6536 ? _2223 : _6549;
    assign _323 = _6551;
    always @(posedge _331) begin
        if (_329)
            _1289 <= _2223;
        else
            _1289 <= _323;
    end
    assign _1291 = _1289 == _1387;
    assign _6563 = _1291 & _1296;
    assign _6647 = _6563 ? _6646 : _1337;
    assign _6560 = _6559[6:0];
    assign _6562 = { _6560,
                     _1121 };
    assign _6553 = _1283 + _3061;
    assign _1279 = ~ _1278;
    assign _1275 = _1268 & _1274;
    assign _1280 = _1275 & _1279;
    assign _6554 = _1280 ? _6553 : _1283;
    assign _6556 = _6536 ? _1129 : _6554;
    assign _324 = _6556;
    always @(posedge _331) begin
        if (_329)
            _1283 <= _1129;
        else
            _1283 <= _324;
    end
    assign _3441 = _1283 == _1129;
    assign _6648 = _3441 ? _6647 : _6562;
    always @(posedge _331) begin
        if (_329)
            _1278 <= _1121;
        else
            _1278 <= _1274;
    end
    assign _326 = sck;
    always @(posedge _331) begin
        if (_329)
            _1271 <= _1121;
        else
            _1271 <= _326;
    end
    always @(posedge _331) begin
        if (_329)
            _1274 <= _1121;
        else
            _1274 <= _1271;
    end
    assign _3434 = ~ _1274;
    assign _3435 = _1268 & _3434;
    assign _3436 = _3435 & _1278;
    assign _6649 = _3436 ? _6648 : _6559;
    assign _6535 = ~ _1267;
    always @(posedge _331) begin
        if (_329)
            _6534 <= vdd;
        else
            _6534 <= _1267;
    end
    assign _6536 = _6534 & _6535;
    assign _6653 = _6536 ? _6652 : _6649;
    assign _327 = _6653;
    always @(posedge _331) begin
        if (_329)
            _6559 <= _1337;
        else
            _6559 <= _327;
    end
    assign _6654 = _6559[7:7];
    assign vdd = 1'b1;
    assign _329 = clear;
    assign _331 = clock;
    assign _333 = cs_n;
    always @(posedge _331) begin
        if (_329)
            _1265 <= vdd;
        else
            _1265 <= _333;
    end
    always @(posedge _331) begin
        if (_329)
            _1267 <= vdd;
        else
            _1267 <= _1265;
    end
    assign _1268 = ~ _1267;
    assign _6655 = _1268 & _6654;
    assign miso = _6655;
    assign irq = _2494;
    assign viol = _2465;
    assign entry = f_in_fetch;
    assign dbg = _2460;
    assign pins_out = _2408;
    assign pins_oe = _2382;
    assign ram_rec_addr = _2196;
    assign ram_rec_re = _2170;
    assign ram_rec_we = _2104;
    assign ram_rec_wdata = _2103;
    assign ram_cov_addr = _1398;
    assign ram_cov_re = _1379;
    assign ram_cov_we = _1376;
    assign ram_cov_wdata = _1360;

endmodule
