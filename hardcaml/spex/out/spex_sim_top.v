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
    host_rec_wdata,
    host_pkt_wdata,
    host_start_loc,
    host_recover_loc,
    host_rec_waddr,
    host_pkt_addr,
    host_pkt_we,
    host_pkt_req,
    host_lane0_readback,
    host_lane0_div_frac,
    host_lane0_stuff_len,
    host_lane0_frame_bits,
    host_lane0_len_max,
    host_lane0_len_en,
    host_tx_push,
    host_lane1_div_frac,
    host_lane1_stuff_len,
    host_lane1_frame_bits,
    host_lane1_len_max,
    host_lane1_skip,
    host_lane1_len_en,
    host_pkt1_start,
    host_pkt1_len,
    host_spec_locs,
    host_pkt0_start,
    host_pkt0_len,
    host_tx_data,
    host_lane1_lsb_first,
    host_lane1_crc_inv,
    host_lane1_init,
    host_lane1_len_pos,
    host_lane1_crc_resid,
    host_lane1_crc_width,
    host_lane1_poly,
    host_lane1_stuff,
    host_lane1_clk_pin,
    host_lane1_clk_edge,
    host_pkt1_en,
    host_lane1_div_int,
    host_lane1_data_pin,
    host_lane1_code,
    host_lane1_clk_pin_en,
    host_lane1_readback,
    host_lane1_dir,
    host_rx_to_tx,
    host_lane0_lsb_first,
    host_lane0_skip,
    host_lane0_crc_inv,
    host_lane0_init,
    host_lane0_len_pos,
    host_lane0_crc_resid,
    host_lane0_crc_width,
    host_lane0_poly,
    host_lane0_stuff,
    host_lane0_clk_pin,
    host_lane0_clk_edge,
    pins_hn,
    host_lane0_div_int,
    host_lane0_code,
    host_lane0_data_pin,
    host_lane0_clk_pin_en,
    host_lane0_dir,
    host_pkt0_en,
    host_spec_locs_we,
    host_rec_we,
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
    st_spec_locs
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
    input [127:0] host_rec_wdata;
    input [7:0] host_pkt_wdata;
    input [5:0] host_start_loc;
    input [5:0] host_recover_loc;
    input [7:0] host_rec_waddr;
    input [11:0] host_pkt_addr;
    input host_pkt_we;
    input host_pkt_req;
    input host_lane0_readback;
    input [7:0] host_lane0_div_frac;
    input [2:0] host_lane0_stuff_len;
    input [15:0] host_lane0_frame_bits;
    input [3:0] host_lane0_len_max;
    input host_lane0_len_en;
    input host_tx_push;
    input [7:0] host_lane1_div_frac;
    input [2:0] host_lane1_stuff_len;
    input [15:0] host_lane1_frame_bits;
    input [3:0] host_lane1_len_max;
    input [5:0] host_lane1_skip;
    input host_lane1_len_en;
    input [11:0] host_pkt1_start;
    input [11:0] host_pkt1_len;
    input [6:0] host_spec_locs;
    input [11:0] host_pkt0_start;
    input [11:0] host_pkt0_len;
    input [7:0] host_tx_data;
    input host_lane1_lsb_first;
    input host_lane1_crc_inv;
    input [31:0] host_lane1_init;
    input [5:0] host_lane1_len_pos;
    input host_lane1_crc_resid;
    input [5:0] host_lane1_crc_width;
    input [31:0] host_lane1_poly;
    input [1:0] host_lane1_stuff;
    input [2:0] host_lane1_clk_pin;
    input host_lane1_clk_edge;
    input host_pkt1_en;
    input [15:0] host_lane1_div_int;
    input [2:0] host_lane1_data_pin;
    input [1:0] host_lane1_code;
    input host_lane1_clk_pin_en;
    input host_lane1_readback;
    input host_lane1_dir;
    input host_rx_to_tx;
    input host_lane0_lsb_first;
    input [5:0] host_lane0_skip;
    input host_lane0_crc_inv;
    input [31:0] host_lane0_init;
    input [5:0] host_lane0_len_pos;
    input host_lane0_crc_resid;
    input [5:0] host_lane0_crc_width;
    input [31:0] host_lane0_poly;
    input [1:0] host_lane0_stuff;
    input [2:0] host_lane0_clk_pin;
    input host_lane0_clk_edge;
    input [7:0] pins_hn;
    input [15:0] host_lane0_div_int;
    input [1:0] host_lane0_code;
    input [2:0] host_lane0_data_pin;
    input host_lane0_clk_pin_en;
    input host_lane0_dir;
    input host_pkt0_en;
    input host_spec_locs_we;
    input host_rec_we;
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

    wire [23:0] _424;
    wire [7:0] _429;
    wire [7:0] _451;
    wire [7:0] _3;
    reg [7:0] _430;
    wire [2:0] _666;
    wire [2:0] _707;
    wire [2:0] _708;
    wire [2:0] _669;
    wire [2:0] _668;
    wire [2:0] _670;
    wire [2:0] _671;
    wire [2:0] _709;
    wire [2:0] _711;
    wire [2:0] _713;
    wire [2:0] _6;
    reg [2:0] _667;
    wire [7:0] _988;
    wire [2:0] _963;
    wire [2:0] _925;
    wire [2:0] _926;
    wire [2:0] _964;
    wire [2:0] _966;
    wire [2:0] _968;
    wire [2:0] _7;
    reg [2:0] _922;
    wire [7:0] _978;
    wire [15:0] _989;
    wire [7:0] _1095;
    wire [7:0] _1096;
    wire [7:0] _1091;
    wire _1092;
    wire _1093;
    wire _1084;
    wire _1081;
    wire _1082;
    wire _1078;
    wire _1075;
    wire _1076;
    wire _1077;
    wire _1079;
    wire _1083;
    wire _1085;
    wire _1074;
    wire _1086;
    wire _1087;
    wire _1094;
    wire [7:0] _1097;
    wire [7:0] _1099;
    wire [7:0] _9;
    reg [7:0] _1090;
    wire [7:0] _1211;
    wire _1207;
    wire _1208;
    wire _1199;
    wire _1196;
    wire _1197;
    wire _1193;
    wire _1190;
    wire _1191;
    wire _1192;
    wire _1194;
    wire _1198;
    wire _1200;
    wire _1073;
    wire _1188;
    wire _1189;
    wire _1201;
    wire _1202;
    wire _1209;
    wire [7:0] _1212;
    wire [7:0] _1214;
    wire [7:0] _10;
    reg [7:0] _1205;
    wire [7:0] _2155;
    wire _2151;
    wire _2152;
    wire _2145;
    wire _2146;
    wire _2153;
    wire [7:0] _2156;
    wire [7:0] _2158;
    wire [7:0] _11;
    reg [7:0] _2149;
    wire [7:0] _2170;
    wire _2166;
    wire _2167;
    wire _2168;
    wire [7:0] _2171;
    wire [7:0] _2173;
    wire [7:0] _12;
    reg [7:0] _2164;
    wire [7:0] _2197;
    wire _2193;
    wire _2194;
    wire _2195;
    wire [7:0] _2198;
    wire _14;
    wire [7:0] _2200;
    wire [7:0] _15;
    reg [7:0] _2191;
    wire [39:0] _2201;
    wire _2250;
    wire _2252;
    wire _2214;
    wire _2248;
    wire _2253;
    wire _2255;
    wire _17;
    reg _2251;
    wire [1:0] _2264;
    wire [2:0] _2337;
    wire [2:0] _2339;
    wire [2:0] _22;
    reg [2:0] _2336;
    wire _2332;
    wire [2:0] _2322;
    wire [2:0] _2318;
    wire [2:0] _2319;
    wire [2:0] _2323;
    wire [2:0] _2314;
    wire [2:0] _2313;
    wire [2:0] _2315;
    wire [2:0] _2312;
    wire [2:0] _2316;
    wire [2:0] _2324;
    wire _2300;
    wire _2296;
    wire _2297;
    wire _2298;
    wire _2299;
    wire _2301;
    wire _2309;
    wire _2291;
    wire _2292;
    wire _2293;
    wire _2283;
    wire _2284;
    wire [1:0] _25;
    wire _2281;
    wire _2282;
    wire _2285;
    wire _2294;
    wire _2277;
    wire _2273;
    wire _2278;
    wire _2271;
    wire _27;
    wire _2270;
    wire _2272;
    wire _2279;
    wire _2268;
    wire _2265;
    wire _2269;
    wire _2280;
    wire _2295;
    wire _2310;
    wire [2:0] _2325;
    wire _2327;
    wire _2328;
    wire _2333;
    wire _2341;
    wire _29;
    wire _2343;
    wire _30;
    reg _2331;
    wire _2186;
    wire _2187;
    wire _2178;
    wire _2188;
    wire _2350;
    wire _2352;
    wire _32;
    reg _2348;
    wire _2161;
    wire _2357;
    wire _2359;
    wire _34;
    reg _2355;
    wire _2398;
    wire f_pkt_drop1;
    wire _36;
    wire _2422;
    wire f_pkt_drop0;
    wire _37;
    wire _2429;
    wire _2427;
    wire _2143;
    wire _2136;
    wire _2144;
    wire _1186;
    wire _1182;
    wire _1187;
    wire _2424;
    wire _38;
    wire _2425;
    wire _2426;
    wire _2428;
    wire _2430;
    wire _2435;
    wire _2437;
    wire _39;
    reg _2433;
    wire _2441;
    wire _2442;
    wire _2447;
    wire _43;
    wire _2449;
    wire _2451;
    wire _44;
    reg _2445;
    wire _2480;
    wire _2482;
    wire _2478;
    wire _2484;
    wire _2485;
    wire _2486;
    wire _2453;
    wire _2487;
    wire _2489;
    wire _45;
    reg _2440;
    wire _2504;
    wire [4:0] _47;
    wire [5:0] _2497;
    wire _2498;
    wire _2499;
    wire _49;
    wire _2500;
    wire [4:0] _2492;
    wire [4:0] _2490;
    wire [4:0] _51;
    wire _2491;
    wire [4:0] _2493;
    wire [5:0] _2494;
    wire _2495;
    wire _2496;
    wire _2501;
    wire _2505;
    wire _2506;
    wire _2507;
    wire _2609;
    wire _2608;
    wire _2610;
    wire [31:0] _2607;
    wire _2601;
    wire _2599;
    wire _2597;
    wire _54;
    wire _2596;
    wire _2598;
    wire _2600;
    wire f_host_cov_we;
    wire _2603;
    wire [11:0] _2590;
    wire _2587;
    wire _2588;
    wire [11:0] _2589;
    wire _2591;
    wire [11:0] _2592;
    wire [11:0] _2593;
    wire [11:0] _2579;
    wire [11:0] _2540;
    wire [11:0] _2537;
    wire [12:0] _2534;
    wire [9:0] _2531;
    wire [12:0] _2532;
    wire [12:0] _2533;
    reg [2:0] _2508;
    wire [2:0] _55;
    reg [2:0] _2528;
    wire [12:0] _2529;
    wire [12:0] _2514;
    wire [12:0] _2513;
    wire [15:0] _2509;
    wire _2512;
    wire [12:0] _2515;
    wire [12:0] _56;
    reg [12:0] _2524;
    wire _2530;
    wire [12:0] _2535;
    wire [12:0] _2521;
    wire _2536;
    wire [11:0] _2539;
    wire [15:0] _2516;
    wire _2517;
    wire _57;
    reg _2520;
    wire [11:0] _2541;
    wire [11:0] _58;
    reg [11:0] _2580;
    wire [11:0] _2544;
    reg [1:0] _2510;
    reg [15:0] _2511;
    wire [15:0] _2542;
    wire _2543;
    wire [11:0] _2546;
    wire [11:0] _59;
    reg [11:0] _2577;
    wire _2581;
    wire _2582;
    wire [11:0] _2583;
    wire [11:0] _2574;
    wire _2584;
    wire [11:0] _2585;
    wire _2573;
    wire [11:0] _2586;
    wire [7:0] _2569;
    wire [1:0] _2564;
    wire [1:0] _2563;
    wire _2548;
    wire _2547;
    wire _2549;
    wire _60;
    reg _2562;
    wire [1:0] _2565;
    wire [6:0] _2559;
    wire [8:0] _2566;
    wire [7:0] _2557;
    wire [8:0] _2558;
    wire [8:0] _2567;
    wire _2568;
    wire [7:0] _2571;
    wire [31:0] _2594;
    wire [31:0] _62;
    wire [31:0] _2595;
    reg [31:0] _2604[0:255];
    wire [7:0] _63;
    reg [7:0] _2555;
    wire [7:0] _2182;
    wire [7:0] _64;
    reg [7:0] _2185;
    wire [7:0] _66;
    wire [7:0] _2552;
    wire _2550;
    wire _68;
    wire _2174;
    wire _2551;
    wire _69;
    reg _2177;
    wire _70;
    reg _2276;
    wire [7:0] _2556;
    wire [31:0] _2605;
    reg [31:0] _2611;
    wire [31:0] _71;
    wire _2612;
    wire _2613;
    wire [31:0] _2615;
    wire _3165;
    wire _3166;
    wire [47:0] _3163;
    reg [47:0] _3167;
    wire _3159;
    wire _3160;
    reg [47:0] _3161;
    wire _3153;
    wire _3154;
    reg [47:0] _3155;
    wire _3147;
    wire _3148;
    reg [47:0] _3149;
    wire _3141;
    wire _3142;
    reg [47:0] _3143;
    wire _3135;
    wire _3136;
    reg [47:0] _3137;
    wire _3129;
    wire _3130;
    reg [47:0] _3131;
    wire [2:0] _2622;
    wire [2:0] _2623;
    wire [2:0] _74;
    reg [2:0] _2620;
    wire _3123;
    wire _3124;
    wire [2:0] _3090;
    wire [28:0] _2631;
    wire [28:0] _2630;
    wire [28:0] _2633;
    wire [28:0] _2634;
    wire [2:0] _2627;
    wire _2629;
    wire [28:0] _2635;
    wire [28:0] _75;
    reg [28:0] ts_hi_m1;
    wire [28:0] _3088;
    wire [2:0] _2653;
    wire _2649;
    wire _2650;
    wire _2647;
    wire _2651;
    wire [2:0] _2654;
    wire _2644;
    wire _2645;
    wire _2642;
    wire _2641;
    wire _2643;
    wire _2646;
    wire [2:0] _2656;
    wire _2637;
    wire [2:0] _2657;
    wire [2:0] _76;
    reg [2:0] _2640;
    wire _3079;
    wire [2:0] _3081;
    wire [2:0] _2674;
    wire _2670;
    wire _2671;
    wire _2668;
    wire _2672;
    wire [2:0] _2675;
    wire _2665;
    wire _2666;
    wire _2663;
    wire _2662;
    wire _2664;
    wire _2667;
    wire [2:0] _2677;
    wire _2658;
    wire [2:0] _2678;
    wire [2:0] _77;
    reg [2:0] _2661;
    wire _3076;
    wire [2:0] _3078;
    wire [2:0] _3082;
    wire [2:0] _2695;
    wire _2691;
    wire _2692;
    wire _2689;
    wire _2693;
    wire [2:0] _2696;
    wire _2686;
    wire _2687;
    wire _2684;
    wire _2683;
    wire _2685;
    wire _2688;
    wire [2:0] _2698;
    wire _2679;
    wire [2:0] _2699;
    wire [2:0] _78;
    reg [2:0] _2682;
    wire _3072;
    wire [2:0] _3074;
    wire [2:0] _2716;
    wire _2712;
    wire _2713;
    wire _2710;
    wire _2714;
    wire [2:0] _2717;
    wire _2707;
    wire _2708;
    wire _2705;
    wire _2704;
    wire _2706;
    wire _2709;
    wire [2:0] _2719;
    wire _2700;
    wire [2:0] _2720;
    wire [2:0] _79;
    reg [2:0] _2703;
    wire _3069;
    wire [2:0] _3071;
    wire [2:0] _3075;
    wire [2:0] _3083;
    wire [2:0] _2737;
    wire _2733;
    wire _2734;
    wire _2731;
    wire _2735;
    wire [2:0] _2738;
    wire _2728;
    wire _2729;
    wire _2726;
    wire _2725;
    wire _2727;
    wire _2730;
    wire [2:0] _2740;
    wire _2721;
    wire [2:0] _2741;
    wire [2:0] _80;
    reg [2:0] _2724;
    wire _3064;
    wire [2:0] _3066;
    wire [2:0] _2758;
    wire _2754;
    wire _2755;
    wire _2752;
    wire _2756;
    wire [2:0] _2759;
    wire _2749;
    wire _2750;
    wire _2747;
    wire _2746;
    wire _2748;
    wire _2751;
    wire [2:0] _2761;
    wire _2742;
    wire [2:0] _2762;
    wire [2:0] _81;
    reg [2:0] _2745;
    wire _3061;
    wire [2:0] _3063;
    wire [2:0] _3067;
    wire [2:0] _2779;
    wire _2775;
    wire _2776;
    wire _2773;
    wire _2777;
    wire [2:0] _2780;
    wire _2770;
    wire _2771;
    wire _2768;
    wire _2767;
    wire _2769;
    wire _2772;
    wire [2:0] _2782;
    wire _2763;
    wire [2:0] _2783;
    wire [2:0] _82;
    reg [2:0] _2766;
    wire _3057;
    wire [2:0] _3059;
    wire [2:0] _2800;
    wire _2796;
    wire _2797;
    wire _2794;
    wire _2798;
    wire [2:0] _2801;
    wire _2791;
    wire _2792;
    wire _2789;
    wire _2788;
    wire _2790;
    wire _2793;
    wire [2:0] _2803;
    wire _2784;
    wire [2:0] _2804;
    wire [2:0] _83;
    reg [2:0] _2787;
    wire _3054;
    wire [2:0] _3056;
    wire [2:0] _3060;
    wire [2:0] _3068;
    wire [2:0] _3084;
    wire _3049;
    wire _3048;
    wire _3050;
    wire _3046;
    wire _3045;
    wire _3047;
    wire _3051;
    wire _3042;
    wire _3041;
    wire _3043;
    wire _3039;
    wire _3038;
    wire _3040;
    wire _3044;
    wire _3052;
    wire [2:0] _3085;
    wire [2:0] _2822;
    wire _2818;
    wire _2819;
    wire _2816;
    wire _2820;
    wire [2:0] _2823;
    wire _2813;
    wire _2814;
    wire _2812;
    wire _2815;
    wire [2:0] _2825;
    wire _2806;
    wire [2:0] _2811;
    wire _2805;
    wire [2:0] _2826;
    wire [2:0] _84;
    reg [2:0] _2809;
    wire _3027;
    wire _3026;
    wire _3028;
    wire [2:0] _3030;
    wire [2:0] _2844;
    wire _2840;
    wire _2841;
    wire _2838;
    wire _2842;
    wire [2:0] _2845;
    wire _2835;
    wire _2836;
    wire _2834;
    wire _2837;
    wire [2:0] _2847;
    wire _2828;
    wire [2:0] _2833;
    wire _2827;
    wire [2:0] _2848;
    wire [2:0] _85;
    reg [2:0] _2831;
    wire _3022;
    wire _3021;
    wire _3023;
    wire [2:0] _3025;
    wire _3031;
    wire [2:0] _3032;
    wire [2:0] _2866;
    wire _2862;
    wire _2863;
    wire _2860;
    wire _2864;
    wire [2:0] _2867;
    wire _2857;
    wire _2858;
    wire _2856;
    wire _2859;
    wire [2:0] _2869;
    wire _2850;
    wire [2:0] _2855;
    wire _2849;
    wire [2:0] _2870;
    wire [2:0] _86;
    reg [2:0] _2853;
    wire _3015;
    wire _3014;
    wire _3016;
    wire [2:0] _3018;
    wire [2:0] _2888;
    wire _2884;
    wire _2885;
    wire _2882;
    wire _2886;
    wire [2:0] _2889;
    wire _2879;
    wire _2880;
    wire _2878;
    wire _2881;
    wire [2:0] _2891;
    wire _2872;
    wire [2:0] _2877;
    wire _2871;
    wire [2:0] _2892;
    wire [2:0] _87;
    reg [2:0] _2875;
    wire _3010;
    wire _3009;
    wire _3011;
    wire [2:0] _3013;
    wire _3019;
    wire [2:0] _3020;
    wire _3033;
    wire [2:0] _3034;
    wire [2:0] _2910;
    wire _2906;
    wire _2907;
    wire _2904;
    wire _2908;
    wire [2:0] _2911;
    wire _2901;
    wire _2902;
    wire _2900;
    wire _2903;
    wire [2:0] _2913;
    wire _2894;
    wire [2:0] _2899;
    wire _2893;
    wire [2:0] _2914;
    wire [2:0] _88;
    reg [2:0] _2897;
    wire _3001;
    wire _3000;
    wire _3002;
    wire [2:0] _3004;
    wire [2:0] _2932;
    wire _2928;
    wire _2929;
    wire _2926;
    wire _2930;
    wire [2:0] _2933;
    wire _2923;
    wire _2924;
    wire _2922;
    wire _2925;
    wire [2:0] _2935;
    wire _2916;
    wire [2:0] _2921;
    wire _2915;
    wire [2:0] _2936;
    wire [2:0] _89;
    reg [2:0] _2919;
    wire _2996;
    wire _2995;
    wire _2997;
    wire [2:0] _2999;
    wire _3005;
    wire [2:0] _3006;
    wire [2:0] _2954;
    wire _2950;
    wire _2951;
    wire _2948;
    wire _2952;
    wire [2:0] _2955;
    wire _2945;
    wire _2946;
    wire _2944;
    wire _2947;
    wire [2:0] _2957;
    wire _2938;
    wire [2:0] _2943;
    wire _2937;
    wire [2:0] _2958;
    wire [2:0] _90;
    reg [2:0] _2941;
    wire _2989;
    wire _2988;
    wire _2990;
    wire [2:0] _2992;
    wire [2:0] _2976;
    wire _2972;
    wire _2973;
    wire _2970;
    wire _2974;
    wire [2:0] _2977;
    wire _2967;
    wire _2968;
    wire _2966;
    wire _2969;
    wire [2:0] _2979;
    wire _2960;
    wire [2:0] _2965;
    wire _2959;
    wire [2:0] _2980;
    wire [2:0] _91;
    reg [2:0] _2963;
    wire _2984;
    wire _2983;
    wire _2985;
    wire [2:0] _2987;
    wire _2993;
    wire [2:0] _2994;
    wire _3007;
    wire [2:0] _3008;
    wire _3035;
    wire [2:0] _3036;
    wire [2:0] _3037;
    wire [2:0] _3086;
    wire [2:0] _2981;
    wire _3087;
    wire [28:0] _3089;
    wire [31:0] _3091;
    wire [47:0] _3095;
    reg [47:0] _3098;
    wire [47:0] _92;
    reg [47:0] _3125;
    wire [2:0] _3118;
    wire [3:0] _2502;
    wire [3:0] _3107;
    wire [3:0] _3108;
    wire [3:0] _3106;
    wire [3:0] _3109;
    wire [3:0] _2159;
    wire _2160;
    wire _2616;
    reg _3101;
    wire _93;
    wire _2617;
    wire _3104;
    wire [3:0] _3110;
    reg [3:0] _3113;
    wire [3:0] _94;
    wire _2503;
    wire _3102;
    wire _96;
    wire _3103;
    wire [2:0] _3119;
    wire [2:0] _97;
    reg [2:0] _3116;
    reg [47:0] _3168;
    wire [4:0] _3375;
    wire _3376;
    wire _3377;
    reg [7:0] _3378;
    wire [4:0] _3369;
    wire _3370;
    wire _3371;
    reg [7:0] _3372;
    wire [4:0] _3363;
    wire _3364;
    wire _3365;
    reg [7:0] _3366;
    wire [4:0] _3357;
    wire _3358;
    wire _3359;
    reg [7:0] _3360;
    wire [4:0] _3351;
    wire _3352;
    wire _3353;
    reg [7:0] _3354;
    wire [4:0] _3345;
    wire _3346;
    wire _3347;
    reg [7:0] _3348;
    wire [4:0] _3339;
    wire _3340;
    wire _3341;
    reg [7:0] _3342;
    wire [4:0] _3333;
    wire _3334;
    wire _3335;
    reg [7:0] _3336;
    wire [4:0] _3327;
    wire _3328;
    wire _3329;
    reg [7:0] _3330;
    wire [4:0] _3321;
    wire _3322;
    wire _3323;
    reg [7:0] _3324;
    wire [4:0] _3315;
    wire _3316;
    wire _3317;
    reg [7:0] _3318;
    wire [4:0] _3309;
    wire _3310;
    wire _3311;
    reg [7:0] _3312;
    wire [4:0] _3303;
    wire _3304;
    wire _3305;
    reg [7:0] _3306;
    wire [4:0] _3297;
    wire _3298;
    wire _3299;
    reg [7:0] _3300;
    wire [4:0] _3291;
    wire _3292;
    wire _3293;
    reg [7:0] _3294;
    wire [4:0] _3285;
    wire _3286;
    wire _3287;
    reg [7:0] _3288;
    wire [4:0] _3279;
    wire _3280;
    wire _3281;
    reg [7:0] _3282;
    wire [4:0] _3273;
    wire _3274;
    wire _3275;
    reg [7:0] _3276;
    wire [4:0] _3267;
    wire _3268;
    wire _3269;
    reg [7:0] _3270;
    wire [4:0] _3261;
    wire _3262;
    wire _3263;
    reg [7:0] _3264;
    wire [4:0] _3255;
    wire _3256;
    wire _3257;
    reg [7:0] _3258;
    wire [4:0] _3249;
    wire _3250;
    wire _3251;
    reg [7:0] _3252;
    wire [4:0] _3243;
    wire _3244;
    wire _3245;
    reg [7:0] _3246;
    wire [4:0] _3237;
    wire _3238;
    wire _3239;
    reg [7:0] _3240;
    wire [4:0] _3231;
    wire _3232;
    wire _3233;
    reg [7:0] _3234;
    wire [4:0] _3225;
    wire _3226;
    wire _3227;
    reg [7:0] _3228;
    wire [4:0] _3219;
    wire _3220;
    wire _3221;
    reg [7:0] _3222;
    wire [4:0] _3213;
    wire _3214;
    wire _3215;
    reg [7:0] _3216;
    wire [4:0] _3207;
    wire _3208;
    wire _3209;
    reg [7:0] _3210;
    wire [4:0] _3201;
    wire _3202;
    wire _3203;
    reg [7:0] _3204;
    wire _3196;
    wire _3197;
    reg [7:0] _3198;
    wire [4:0] _3177;
    wire [4:0] _3178;
    wire [4:0] _100;
    reg [4:0] _3175;
    wire _3190;
    wire _3191;
    reg [7:0] _3192;
    wire [4:0] _3185;
    wire [4:0] _3186;
    wire [4:0] _101;
    reg [4:0] _3183;
    reg [7:0] _3379;
    wire [31:0] _3380;
    wire [31:0] _3381;
    wire [31:0] _105;
    reg [31:0] ts_reg;
    wire [1:0] _3383;
    wire [1:0] _3092;
    wire [1:0] _3094;
    reg [1:0] _3384;
    reg _3387;
    reg [1:0] _3390;
    reg _3393;
    wire _3394;
    wire _3395;
    wire _3396;
    wire [7:0] _3537;
    wire [7:0] _3538;
    wire [7:0] _3418;
    wire [7:0] _3416;
    wire [7:0] _3415;
    wire [7:0] _3414;
    wire [7:0] _3413;
    reg [7:0] _3417;
    wire [7:0] _3419;
    wire [7:0] _3420;
    wire [7:0] _3411;
    wire [7:0] _3412;
    wire [7:0] _3421;
    wire [7:0] _3455;
    wire [7:0] _3456;
    wire [7:0] _3458;
    wire [7:0] _3460;
    wire [7:0] _115;
    reg [7:0] f_poe;
    wire [7:0] _3539;
    wire [7:0] _118;
    wire [7:0] _5578;
    wire _3534;
    wire _3533;
    wire _3531;
    wire _3532;
    wire _3530;
    wire _3529;
    wire _3528;
    wire [2:0] _3527;
    reg _3535;
    wire _3525;
    wire _3524;
    wire _3522;
    wire _3523;
    wire _3521;
    wire _3520;
    wire _3519;
    wire [2:0] _3518;
    reg _3526;
    wire _3516;
    wire _3515;
    wire _3513;
    wire _3514;
    wire _3512;
    wire _3511;
    wire _3510;
    wire [2:0] _3509;
    reg _3517;
    wire _3507;
    wire _3506;
    wire _3504;
    wire _3505;
    wire _3503;
    wire _3502;
    wire _3501;
    wire [2:0] _3500;
    reg _3508;
    wire _3498;
    wire _3497;
    wire _3495;
    wire _3496;
    wire _3494;
    wire _3493;
    wire _3492;
    wire [2:0] _3491;
    reg _3499;
    wire _3489;
    wire _3488;
    wire _3486;
    wire _3487;
    wire _3485;
    wire _3484;
    wire _3483;
    wire [2:0] _3482;
    reg _3490;
    wire _3480;
    wire _3479;
    wire _3477;
    wire _3478;
    wire _3476;
    wire _3475;
    wire _3474;
    wire [2:0] _3473;
    reg _3481;
    wire _3471;
    wire _3470;
    wire _3468;
    wire _3469;
    wire _3467;
    wire _3466;
    wire [2:0] _5570;
    wire _5567;
    wire [1:0] _5568;
    wire [3:0] _5569;
    wire [6:0] _5571;
    wire [7:0] _5572;
    wire [7:0] _5573;
    wire _3452;
    wire _3451;
    wire _3450;
    wire _3448;
    wire _3449;
    wire _3446;
    wire _3447;
    wire _3443;
    wire _3444;
    wire _3445;
    wire _3440;
    wire _3441;
    wire _3442;
    wire _3437;
    wire _3436;
    wire _3438;
    wire _3435;
    wire _3439;
    wire [7:0] _3453;
    wire _3422;
    wire _3428;
    wire [7:0] _3454;
    wire [7:0] _5565;
    wire [7:0] _5561;
    wire [7:0] _5559;
    wire [7:0] _5558;
    wire [7:0] _5557;
    wire [7:0] _5556;
    reg [7:0] _5560;
    wire [7:0] _5562;
    wire [7:0] _5563;
    wire [7:0] _3409;
    wire [7:0] _3407;
    wire [7:0] _3406;
    wire [7:0] _3405;
    wire [7:0] _3404;
    reg [7:0] _3408;
    wire [7:0] _3410;
    wire [7:0] _5554;
    wire [7:0] _5555;
    wire [7:0] _5564;
    wire [7:0] _5566;
    wire [7:0] _5574;
    wire _3398;
    wire _3399;
    wire _3400;
    wire [7:0] _5575;
    wire [6:0] _2288;
    wire _2289;
    wire [6:0] _2286;
    wire _2287;
    wire _2290;
    wire [31:0] _120;
    wire [31:0] _5547;
    wire [31:0] _3654;
    wire [30:0] _3652;
    wire [31:0] _3653;
    wire [31:0] _3655;
    wire [30:0] _3649;
    wire [31:0] _3650;
    wire [30:0] _3642;
    wire [31:0] _3643;
    wire [31:0] _3645;
    wire [30:0] _3639;
    wire [31:0] _3640;
    wire [30:0] _3632;
    wire [31:0] _3633;
    wire [31:0] _3635;
    wire [30:0] _3629;
    wire [31:0] _3630;
    wire [30:0] _3622;
    wire [31:0] _3623;
    wire [31:0] _3625;
    wire [30:0] _3619;
    wire [31:0] _3620;
    wire [30:0] _3612;
    wire [31:0] _3613;
    wire [31:0] _3615;
    wire [30:0] _3609;
    wire [31:0] _3610;
    wire [30:0] _3602;
    wire [31:0] _3603;
    wire [31:0] _3605;
    wire [30:0] _3599;
    wire [31:0] _3600;
    wire [30:0] _3592;
    wire [31:0] _3593;
    wire [31:0] _3595;
    wire [30:0] _3589;
    wire [31:0] _3590;
    wire [30:0] _3582;
    wire [31:0] _3583;
    wire [31:0] _3585;
    wire [30:0] _3579;
    wire [31:0] _3580;
    wire [7:0] _3573;
    wire [7:0] _3572;
    wire [7:0] _3571;
    wire [7:0] _3570;
    wire [7:0] _3569;
    wire [7:0] _3568;
    wire [7:0] _3567;
    wire [7:0] _3566;
    wire [7:0] _3565;
    wire [7:0] _3564;
    wire [7:0] _3563;
    wire [7:0] _3562;
    wire [7:0] _3561;
    wire [7:0] _3560;
    wire [7:0] _3559;
    wire [7:0] _3558;
    wire [12:0] _3555;
    wire [12:0] _3556;
    wire [3:0] _3557;
    reg [7:0] _3574;
    wire [23:0] _3554;
    wire [31:0] _3575;
    wire _3552;
    wire _3553;
    wire [31:0] _3657;
    wire [31:0] _3547;
    wire [31:0] _3658;
    wire [31:0] _121;
    reg [31:0] _3545;
    wire [31:0] _3576;
    wire _3577;
    wire [31:0] _3586;
    wire _3587;
    wire [31:0] _3596;
    wire _3597;
    wire [31:0] _3606;
    wire _3607;
    wire [31:0] _3616;
    wire _3617;
    wire [31:0] _3626;
    wire _3627;
    wire [31:0] _3636;
    wire _3637;
    wire [31:0] _3646;
    wire _3647;
    wire [31:0] _3656;
    wire [31:0] _5548;
    wire f_sw_match;
    wire _5550;
    wire _5552;
    wire _5541;
    wire _5542;
    wire _5544;
    wire _5546;
    wire f_sw_last;
    wire _5537;
    wire _123;
    wire _5531;
    wire _5532;
    wire _5533;
    wire _5534;
    wire _5539;
    wire _3541;
    wire [1:0] _5523;
    wire [1:0] _5519;
    wire [1:0] _2479;
    wire _5510;
    wire [1:0] _5512;
    wire _5509;
    wire [1:0] _5514;
    wire _5508;
    wire [1:0] _5516;
    wire [1:0] _5517;
    wire [7:0] _2109;
    wire _2111;
    wire _2102;
    wire [15:0] _2097;
    wire _2098;
    wire _2099;
    wire _2096;
    wire _2100;
    wire _2103;
    wire [3:0] _2093;
    wire _2095;
    wire _2104;
    wire _2091;
    wire _2087;
    wire _2088;
    wire _2085;
    wire _2089;
    wire _2092;
    wire _2083;
    wire [15:0] _2078;
    wire _2079;
    wire _2073;
    wire _2080;
    wire _2071;
    wire _2081;
    wire _2084;
    wire [1:0] _2070;
    reg _2105;
    wire _2069;
    wire _2106;
    wire _2066;
    wire [3:0] _2064;
    reg _2065;
    wire _2067;
    wire [15:0] _2059;
    wire _2061;
    wire [16:0] _2054;
    wire [15:0] _2050;
    wire [16:0] _2051;
    wire [16:0] _2052;
    reg [16:0] _2055;
    wire _2056;
    wire _2057;
    wire [15:0] _2046;
    wire _2048;
    wire [13:0] _1999;
    wire [16:0] _2039;
    wire [15:0] _1997;
    wire [16:0] _1998;
    wire [16:0] _2040;
    reg [16:0] _2043;
    wire [16:0] _1995;
    wire _2044;
    wire _2045;
    wire _2049;
    wire _2058;
    wire [1:0] _1991;
    reg [15:0] _1992;
    wire _1994;
    wire _2062;
    wire [7:0] _1985;
    wire _1987;
    wire _1988;
    wire _1984;
    wire _1989;
    wire [7:0] _1978;
    wire [7:0] _1976;
    wire [7:0] _1977;
    wire [7:0] _1979;
    wire _1981;
    wire _1982;
    wire _1990;
    wire _2063;
    wire _2068;
    wire _2107;
    wire _2108;
    wire _2112;
    wire f_fire3;
    wire [7:0] _1661;
    wire _1663;
    wire _1649;
    wire _1645;
    wire _1646;
    wire _1643;
    wire _1647;
    wire _1650;
    wire [3:0] _1640;
    wire _1642;
    wire _1651;
    wire _1635;
    wire _1631;
    wire _1632;
    wire _1629;
    wire _1633;
    wire _1636;
    wire _1627;
    wire [15:0] _1622;
    wire _1623;
    wire _1617;
    wire _1624;
    wire _1615;
    wire _1625;
    wire _1628;
    wire [1:0] _1614;
    reg _1652;
    wire _1613;
    wire _1653;
    wire _1605;
    wire [3:0] _1570;
    reg _1604;
    wire _1606;
    wire [15:0] _1565;
    wire _1567;
    wire [15:0] _1556;
    wire [16:0] _1557;
    wire [16:0] _1558;
    reg [16:0] _1561;
    wire _1562;
    wire _1563;
    wire [15:0] _1552;
    wire _1554;
    wire [16:0] _1545;
    wire [15:0] _1305;
    wire [16:0] _1306;
    wire [16:0] _1546;
    reg [16:0] _1549;
    wire [16:0] _1286;
    wire _1550;
    wire _1551;
    wire _1555;
    wire _1564;
    wire [1:0] _1273;
    reg [15:0] _1283;
    wire _1285;
    wire _1568;
    wire [7:0] _1267;
    wire _1269;
    wire _1270;
    wire _1258;
    wire _1271;
    wire [7:0] _1251;
    wire [7:0] _1249;
    wire [7:0] _1250;
    wire [7:0] _1252;
    wire _1254;
    wire [127:0] _1232;
    wire [2:0] _5493;
    wire [2:0] _5489;
    wire _5484;
    wire [2:0] _5486;
    wire [7:0] _2470;
    wire _2472;
    wire _2473;
    wire _2468;
    wire _2469;
    wire f_unexp_now;
    wire _3662;
    wire _3663;
    wire _3665;
    wire _3666;
    wire _3661;
    wire _3659;
    wire _3667;
    wire _124;
    reg _2465;
    wire _2466;
    wire [15:0] _5478;
    wire [15:0] _5474;
    wire [15:0] _5475;
    wire _5471;
    wire _5472;
    wire _5473;
    wire [15:0] _5476;
    wire [2:0] _4095;
    wire [2:0] _4093;
    wire [2:0] _4092;
    wire [2:0] _4091;
    wire [2:0] _4090;
    wire [7:0] _1970;
    wire _1972;
    wire _1963;
    wire _1959;
    wire _1960;
    wire _1957;
    wire _1961;
    wire _1964;
    wire [3:0] _1954;
    wire _1956;
    wire _1965;
    wire _1952;
    wire _1948;
    wire _1949;
    wire _1946;
    wire _1950;
    wire _1953;
    wire _1944;
    wire [15:0] _1939;
    wire _1940;
    wire _1934;
    wire _1941;
    wire _1932;
    wire _1942;
    wire _1945;
    wire [1:0] _1931;
    reg _1966;
    wire _1930;
    wire _1967;
    wire _1927;
    wire [3:0] _1925;
    reg _1926;
    wire _1928;
    wire [15:0] _1920;
    wire _1922;
    wire [15:0] _1911;
    wire [16:0] _1912;
    wire [16:0] _1913;
    reg [16:0] _1916;
    wire _1917;
    wire _1918;
    wire [15:0] _1907;
    wire _1909;
    wire [16:0] _1900;
    wire [15:0] _1858;
    wire [16:0] _1859;
    wire [16:0] _1901;
    reg [16:0] _1904;
    wire [16:0] _1856;
    wire _1905;
    wire _1906;
    wire _1910;
    wire _1919;
    wire [1:0] _1852;
    reg [15:0] _1853;
    wire _1855;
    wire _1923;
    wire [7:0] _1846;
    wire _1848;
    wire _1849;
    wire _1845;
    wire _1850;
    wire [7:0] _1839;
    wire [7:0] _1837;
    wire [7:0] _1838;
    wire [7:0] _1840;
    wire _1842;
    wire _1843;
    wire _1851;
    wire _1924;
    wire _1929;
    wire _1968;
    wire _1969;
    wire _1973;
    wire f_fire2;
    wire [1:0] _2118;
    wire _1695;
    wire [7:0] f_chgmask3;
    wire f_valid3;
    wire [7:0] _1685;
    wire [7:0] f_chgmask2;
    wire f_valid2;
    wire [7:0] _1679;
    wire [7:0] _1673;
    wire [7:0] f_chgmask0;
    wire [7:0] _1667;
    wire [7:0] f_watch;
    wire [7:0] _1668;
    wire [7:0] _1674;
    wire [7:0] _1680;
    wire [7:0] f_relevant;
    wire [7:0] _1687;
    wire _1689;
    wire _1690;
    wire f_amb_now;
    wire _1692;
    wire _1696;
    wire [7:0] _1659;
    wire [7:0] _3672;
    wire [7:0] _3673;
    wire _3669;
    wire [7:0] _3671;
    wire _3668;
    wire [7:0] _3674;
    wire [7:0] _3676;
    wire [7:0] _125;
    reg [7:0] _1658;
    wire [7:0] f_multi_eff;
    wire [7:0] _1831;
    wire _1833;
    wire _1824;
    wire _1820;
    wire _1821;
    wire _1818;
    wire _1822;
    wire _1825;
    wire [15:0] _1638;
    wire _3681;
    wire _3680;
    wire _3682;
    wire _3679;
    wire _3683;
    wire _3678;
    wire _3684;
    wire [14:0] _3677;
    wire [15:0] _3685;
    wire [15:0] _126;
    reg [15:0] _1639;
    wire [3:0] _1815;
    wire _1817;
    wire _1826;
    wire _1813;
    wire _1809;
    wire _1810;
    wire _1807;
    wire _1811;
    wire _1814;
    wire _1805;
    wire [15:0] _1800;
    wire _1801;
    wire _1795;
    wire _1802;
    wire _1793;
    wire _1803;
    wire _1806;
    wire [1:0] _1792;
    reg _1827;
    wire [1:0] _128;
    wire [1:0] _3686;
    wire [1:0] _129;
    reg [1:0] _1610;
    wire _1612;
    wire _1791;
    wire _1828;
    wire _1788;
    wire _3690;
    wire _3688;
    wire _3691;
    wire _3693;
    wire _3695;
    wire _130;
    reg _977;
    wire [15:0] _3702;
    wire [15:0] _3703;
    wire _3705;
    wire _3696;
    wire _3706;
    wire _3708;
    wire _3709;
    wire _3710;
    wire _3711;
    wire _3713;
    wire _3715;
    wire _131;
    reg _974;
    wire [15:0] _133;
    wire [15:0] _135;
    wire [15:0] _3753;
    wire [15:0] _3754;
    wire [15:0] _3755;
    wire _3757;
    wire _3728;
    wire _3729;
    wire _3731;
    wire _3732;
    wire _3733;
    wire _3734;
    wire _3736;
    wire _136;
    reg g_crc_bad;
    wire _3730;
    wire _3747;
    wire [5:0] _3745;
    wire _3746;
    wire _3748;
    wire _3749;
    wire _3750;
    wire _3751;
    wire _3752;
    wire _3740;
    wire _3738;
    wire _3737;
    wire _3739;
    wire _3741;
    wire _137;
    reg g_resid_chk;
    wire _3758;
    wire _3760;
    wire _3762;
    wire _138;
    reg _971;
    wire _3766;
    wire _3764;
    wire _3767;
    wire _3769;
    wire _3771;
    wire _139;
    reg _987;
    wire [15:0] _3778;
    wire [15:0] _3779;
    wire _3781;
    wire _3772;
    wire _3782;
    wire _3784;
    wire _3785;
    wire _3786;
    wire _3787;
    wire _3789;
    wire _3791;
    wire _140;
    reg _984;
    wire [15:0] _142;
    wire [15:0] _144;
    wire [15:0] _3829;
    wire [15:0] _3830;
    wire [15:0] _3831;
    wire _3833;
    wire _3804;
    wire _3805;
    wire _3807;
    wire _3808;
    wire _3809;
    wire _3810;
    wire _3812;
    wire _145;
    reg g_crc_bad_0;
    wire _3806;
    wire _3823;
    wire _3822;
    wire _3824;
    wire _3825;
    wire _3826;
    wire _3827;
    wire _3828;
    wire _3816;
    wire _3814;
    wire _3813;
    wire _3815;
    wire _3817;
    wire _146;
    reg g_resid_chk_0;
    wire _3834;
    wire _3836;
    wire _3838;
    wire _147;
    reg _981;
    wire [7:0] _149;
    wire [6:0] _1602;
    wire [6:0] _1601;
    wire _1603;
    wire _1599;
    wire _1597;
    wire _1595;
    wire _1593;
    wire _1591;
    wire _1589;
    wire _1587;
    wire _1586;
    wire _1588;
    wire _1590;
    wire _1592;
    wire _1594;
    wire _1596;
    wire _1598;
    wire f_flag6;
    wire [5:0] _1069;
    wire [5:0] _3855;
    wire [5:0] _3851;
    wire [5:0] _3849;
    wire [5:0] _3852;
    wire _3170;
    wire _3179;
    wire _151;
    wire _3180;
    wire _3171;
    wire _3845;
    wire _3841;
    wire _3839;
    wire _3840;
    wire _3842;
    wire _3846;
    wire f_rx_push;
    wire _3172;
    wire _3847;
    wire [5:0] _3853;
    reg [5:0] _3856;
    wire [5:0] _153;
    wire _1070;
    wire _1583;
    wire [6:0] _4073;
    wire [7:0] _4074;
    wire _4071;
    wire _4070;
    wire _4069;
    wire _4068;
    wire _4067;
    wire _4066;
    wire _4065;
    wire _4064;
    wire [7:0] _4072;
    wire [7:0] _4063;
    reg [7:0] _4075;
    wire [7:0] _4076;
    wire [7:0] _154;
    reg [7:0] _1578;
    wire _1579;
    wire [7:0] _4087;
    wire [7:0] _4086;
    wire [7:0] _4085;
    wire [1:0] _4082;
    wire [1:0] _4080;
    wire [1:0] _4079;
    wire [1:0] _4078;
    wire [1:0] _4077;
    reg [1:0] _4081;
    wire [1:0] _4083;
    reg [7:0] _4088;
    wire [7:0] _4089;
    wire [7:0] _155;
    reg [7:0] _1573;
    wire _1575;
    wire [3:0] _1786;
    reg _1787;
    wire _1789;
    wire [15:0] _1781;
    wire _1783;
    wire [15:0] _1772;
    wire [16:0] _1773;
    wire [16:0] _1774;
    reg [16:0] _1777;
    wire _1778;
    wire _1779;
    wire [15:0] _1768;
    wire _1770;
    wire [16:0] _1761;
    wire [15:0] _1719;
    wire [16:0] _1720;
    wire [16:0] _1762;
    reg [16:0] _1765;
    wire [16:0] _1717;
    wire _1766;
    wire _1767;
    wire _1771;
    wire _1780;
    wire [15:0] _4110;
    wire [15:0] _4104;
    wire _4100;
    wire _4101;
    wire _4102;
    wire [15:0] _4105;
    wire _4097;
    wire _4098;
    wire [15:0] _4111;
    wire [15:0] _4113;
    wire [15:0] _156;
    reg [15:0] _1282;
    wire _2030;
    wire [2:0] _2032;
    wire _2027;
    wire [2:0] _2029;
    wire _2033;
    wire [2:0] _2034;
    wire _2022;
    wire [2:0] _2024;
    wire _2019;
    wire [2:0] _2021;
    wire _2025;
    wire [2:0] _2026;
    wire _2035;
    wire [2:0] _2036;
    wire _2012;
    wire [2:0] _2014;
    wire _2009;
    wire [2:0] _2011;
    wire _2015;
    wire [2:0] _2016;
    wire _2004;
    wire [2:0] _2006;
    wire [111:0] _1996;
    wire [7:0] _2000;
    wire _2001;
    wire [2:0] _2003;
    wire _2007;
    wire [2:0] _2008;
    wire _2017;
    wire [2:0] _2018;
    wire _2037;
    wire [2:0] _2038;
    reg [2:0] _2077;
    wire _1891;
    wire [2:0] _1893;
    wire _1888;
    wire [2:0] _1890;
    wire _1894;
    wire [2:0] _1895;
    wire _1883;
    wire [2:0] _1885;
    wire _1880;
    wire [2:0] _1882;
    wire _1886;
    wire [2:0] _1887;
    wire _1896;
    wire [2:0] _1897;
    wire _1873;
    wire [2:0] _1875;
    wire _1870;
    wire [2:0] _1872;
    wire _1876;
    wire [2:0] _1877;
    wire _1865;
    wire [2:0] _1867;
    wire [111:0] _1857;
    wire [7:0] _1861;
    wire _1862;
    wire [2:0] _1864;
    wire _1868;
    wire [2:0] _1869;
    wire _1878;
    wire [2:0] _1879;
    wire _1898;
    wire [2:0] _1899;
    reg [2:0] _1938;
    wire _1752;
    wire [2:0] _1754;
    wire _1749;
    wire [2:0] _1751;
    wire _1755;
    wire [2:0] _1756;
    wire _1744;
    wire [2:0] _1746;
    wire _1741;
    wire [2:0] _1743;
    wire _1747;
    wire [2:0] _1748;
    wire _1757;
    wire [2:0] _1758;
    wire _1734;
    wire [2:0] _1736;
    wire _1731;
    wire [2:0] _1733;
    wire _1737;
    wire [2:0] _1738;
    wire _1726;
    wire [2:0] _1728;
    wire [111:0] _1718;
    wire [7:0] _1722;
    wire _1723;
    wire [2:0] _1725;
    wire _1729;
    wire [2:0] _1730;
    wire _1739;
    wire [2:0] _1740;
    wire _1759;
    wire [2:0] _1760;
    reg [2:0] _1799;
    wire [2:0] _1535;
    wire [2:0] _1532;
    wire _4115;
    wire [2:0] _4117;
    wire _4114;
    wire [2:0] _4118;
    wire [2:0] _157;
    reg [2:0] f_tage0;
    wire _1527;
    wire _1528;
    wire _1522;
    wire _1529;
    wire _1530;
    wire [2:0] _1533;
    wire _1519;
    wire _1520;
    wire _1518;
    wire _1521;
    wire [2:0] _1536;
    wire _1515;
    wire _1516;
    wire [2:0] _1537;
    wire _1513;
    wire [2:0] _1538;
    wire [2:0] _1509;
    wire [2:0] _1506;
    wire _4120;
    wire [2:0] _4122;
    wire _4119;
    wire [2:0] _4123;
    wire [2:0] _158;
    reg [2:0] f_tage1;
    wire _1501;
    wire _1502;
    wire _1496;
    wire _1503;
    wire _1504;
    wire [2:0] _1507;
    wire _1493;
    wire _1494;
    wire _1492;
    wire _1495;
    wire [2:0] _1510;
    wire _1489;
    wire _1490;
    wire [2:0] _1511;
    wire _1487;
    wire [2:0] _1512;
    wire _1539;
    wire [2:0] _1540;
    wire [2:0] _1481;
    wire [2:0] _1478;
    wire _4125;
    wire [2:0] _4127;
    wire _4124;
    wire [2:0] _4128;
    wire [2:0] _159;
    reg [2:0] f_tage2;
    wire _1473;
    wire _1474;
    wire _1468;
    wire _1475;
    wire _1476;
    wire [2:0] _1479;
    wire _1465;
    wire _1466;
    wire _1464;
    wire _1467;
    wire [2:0] _1482;
    wire _1461;
    wire _1462;
    wire [2:0] _1483;
    wire _1459;
    wire [2:0] _1484;
    wire [2:0] _1455;
    wire [2:0] _1452;
    wire _4130;
    wire [2:0] _4132;
    wire _4129;
    wire [2:0] _4133;
    wire [2:0] _160;
    reg [2:0] f_tage3;
    wire _1447;
    wire _1448;
    wire _1442;
    wire _1449;
    wire _1450;
    wire [2:0] _1453;
    wire _1439;
    wire _1440;
    wire _1438;
    wire _1441;
    wire [2:0] _1456;
    wire _1435;
    wire _1436;
    wire [2:0] _1457;
    wire _1433;
    wire [2:0] _1458;
    wire _1485;
    wire [2:0] _1486;
    wire _1541;
    wire [2:0] _1542;
    wire [2:0] _1425;
    wire [2:0] _1422;
    wire _4135;
    wire [2:0] _4137;
    wire _4134;
    wire [2:0] _4138;
    wire [2:0] _161;
    reg [2:0] f_tage4;
    wire _1417;
    wire _1418;
    wire _1412;
    wire _1419;
    wire _1420;
    wire [2:0] _1423;
    wire _1409;
    wire _1410;
    wire _1408;
    wire _1411;
    wire [2:0] _1426;
    wire _1405;
    wire _1406;
    wire [2:0] _1427;
    wire _1403;
    wire [2:0] _1428;
    wire [2:0] _1399;
    wire [2:0] _1396;
    wire _4140;
    wire [2:0] _4142;
    wire _4139;
    wire [2:0] _4143;
    wire [2:0] _162;
    reg [2:0] f_tage5;
    wire _1391;
    wire _1392;
    wire _1386;
    wire _1393;
    wire _1394;
    wire [2:0] _1397;
    wire _1383;
    wire _1384;
    wire _1382;
    wire _1385;
    wire [2:0] _1400;
    wire _1379;
    wire _1380;
    wire [2:0] _1401;
    wire _1377;
    wire [2:0] _1402;
    wire _1429;
    wire [2:0] _1430;
    wire [2:0] _1371;
    wire [2:0] _1368;
    wire _4145;
    wire [2:0] _4147;
    wire _4144;
    wire [2:0] _4148;
    wire [2:0] _163;
    reg [2:0] f_tage6;
    wire _1363;
    wire _1364;
    wire _1358;
    wire _1365;
    wire _1366;
    wire [2:0] _1369;
    wire _1355;
    wire _1356;
    wire _1354;
    wire _1357;
    wire [2:0] _1372;
    wire _1351;
    wire _1352;
    wire [2:0] _1373;
    wire _1349;
    wire [2:0] _1374;
    wire [2:0] _1345;
    wire [2:0] _1342;
    wire _4150;
    wire [2:0] _4152;
    wire _4149;
    wire [2:0] _4153;
    wire [2:0] _164;
    reg [2:0] f_tage7;
    wire _1323;
    wire _1324;
    wire _1318;
    wire _1325;
    wire _1340;
    wire [2:0] _1343;
    wire _1315;
    wire _1316;
    wire _1314;
    wire _1317;
    wire [2:0] _1346;
    wire _1311;
    wire _1312;
    wire [2:0] _1347;
    wire _4156;
    wire [127:0] _4157;
    wire _4154;
    wire [127:0] _4158;
    wire [127:0] _165;
    reg [127:0] _1242;
    wire _1300;
    wire _1301;
    wire [127:0] _1302;
    wire _4161;
    wire [127:0] _4162;
    wire _4159;
    wire [127:0] _4163;
    wire [127:0] _166;
    reg [127:0] _1239;
    wire _1296;
    wire _1297;
    wire [127:0] _1298;
    wire _4166;
    wire [127:0] _4167;
    wire _4164;
    wire [127:0] _4168;
    wire [127:0] _167;
    reg [127:0] _1236;
    wire _1292;
    wire _1293;
    wire [127:0] _1294;
    wire _5439;
    wire _5440;
    wire _5438;
    wire _5441;
    wire _5433;
    wire [127:0] _169;
    wire [7:0] _5429;
    wire [3:0] _5426;
    wire _5428;
    wire [7:0] _5430;
    wire [7:0] _5424;
    wire [3:0] _5421;
    wire _5423;
    wire [7:0] _5425;
    wire [7:0] _5419;
    wire [3:0] _5417;
    wire [3:0] _5416;
    wire _5418;
    wire [7:0] _5420;
    wire [7:0] _5414;
    wire [3:0] _5412;
    wire [3:0] _5411;
    wire _5413;
    wire [7:0] _5415;
    wire [7:0] _5409;
    wire [3:0] _5407;
    wire [3:0] _5406;
    wire _5408;
    wire [7:0] _5410;
    wire [7:0] _5404;
    wire [3:0] _5402;
    wire [3:0] _5401;
    wire _5403;
    wire [7:0] _5405;
    wire [7:0] _5399;
    wire [3:0] _5397;
    wire [3:0] _5396;
    wire _5398;
    wire [7:0] _5400;
    wire [7:0] _5394;
    wire [3:0] _5392;
    wire [3:0] _5391;
    wire _5393;
    wire [7:0] _5395;
    wire [7:0] _5389;
    wire [3:0] _5386;
    wire _5388;
    wire [7:0] _5390;
    wire [7:0] _5384;
    wire [3:0] _5382;
    wire [3:0] _5381;
    wire _5383;
    wire [7:0] _5385;
    wire [7:0] _5379;
    wire [3:0] _5377;
    wire [3:0] _5376;
    wire _5378;
    wire [7:0] _5380;
    wire [7:0] _5374;
    wire [3:0] _5372;
    wire [3:0] _5371;
    wire _5373;
    wire [7:0] _5375;
    wire [7:0] _5369;
    wire [3:0] _5367;
    wire [3:0] _5366;
    wire _5368;
    wire [7:0] _5370;
    wire [7:0] _5364;
    wire [3:0] _5362;
    wire [3:0] _5361;
    wire _5363;
    wire [7:0] _5365;
    wire [7:0] _5359;
    wire [3:0] _5357;
    wire [3:0] _5356;
    wire _5358;
    wire [7:0] _5360;
    wire [7:0] _171;
    wire [7:0] _4176;
    wire [7:0] _172;
    reg [7:0] _4175;
    wire [7:0] _4189;
    wire [7:0] _173;
    reg [7:0] f_pkt_wd1;
    wire [7:0] _4202;
    wire [7:0] _174;
    reg [7:0] f_pkt_wd0;
    reg [7:0] _5354;
    wire [7:0] _5353;
    wire [3:0] _5351;
    wire [3:0] _5350;
    wire _5352;
    wire [7:0] _5355;
    wire [127:0] _5431;
    wire [127:0] _5432;
    reg [127:0] _5434[0:255];
    wire [1:0] _5347;
    wire [5:0] _176;
    wire [5:0] _4215;
    wire [5:0] _4214;
    wire [5:0] _4213;
    wire [5:0] _4212;
    reg [5:0] _4216;
    wire _4217;
    wire _4218;
    wire [5:0] _4219;
    wire [5:0] _178;
    wire [5:0] _4206;
    wire [5:0] _179;
    reg [5:0] _4205;
    wire [1:0] f_policy;
    wire _4209;
    wire [5:0] _4210;
    wire [5:0] _4211;
    wire [5:0] _4220;
    wire _4207;
    wire [5:0] _4221;
    wire [5:0] _4222;
    wire [5:0] _180;
    reg [5:0] _2181;
    wire [7:0] _5348;
    wire [12:0] _4226;
    wire [12:0] _4224;
    wire [12:0] _4227;
    wire [12:0] _181;
    reg [12:0] f_sw_cnt;
    wire [7:0] _5345;
    wire [7:0] _183;
    reg [11:0] _4643;
    wire [11:0] _4640;
    wire [11:0] _4231;
    wire [11:0] _4232;
    wire [11:0] _184;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _4641;
    wire [11:0] _4637;
    wire [11:0] _4236;
    wire [11:0] _4237;
    wire [11:0] _185;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _4638;
    wire [11:0] _4241;
    wire [11:0] _186;
    reg [11:0] _4240;
    wire [11:0] _4639;
    wire [11:0] _4642;
    wire _2377;
    wire _4306;
    wire _4307;
    wire _4303;
    wire _4304;
    wire _4308;
    wire _4310;
    wire _4171;
    wire [11:0] _188;
    wire [12:0] _2302;
    wire _2305;
    wire _2306;
    wire _190;
    wire _4245;
    wire _191;
    reg _4244;
    wire _4299;
    wire _4300;
    wire _192;
    reg _427;
    wire _4301;
    wire _193;
    wire _2307;
    wire _2308;
    wire _4169;
    wire _195;
    wire _4170;
    wire _4172;
    wire _4312;
    wire _4314;
    wire _196;
    reg _4297;
    wire _4292;
    wire _4293;
    wire _4269;
    wire _4270;
    wire _4271;
    wire _4294;
    wire f_pkt_gh;
    wire _5339;
    wire _5337;
    wire _4264;
    wire _4259;
    wire _5319;
    wire _5320;
    wire _5321;
    wire [1:0] _5324;
    wire _5312;
    wire _5313;
    wire _5314;
    wire _5315;
    wire [1:0] _5317;
    wire [2:0] _5298;
    wire [2:0] _5295;
    wire _5291;
    wire _5289;
    wire _5290;
    wire _5292;
    wire [2:0] _5296;
    wire _5287;
    wire [2:0] _5299;
    wire _5300;
    wire [2:0] _5281;
    wire _5277;
    wire _5275;
    wire _5276;
    wire _5278;
    wire [2:0] _5282;
    wire _5273;
    wire [2:0] _5284;
    wire _5285;
    wire _5301;
    wire _5302;
    wire _5303;
    wire _5269;
    wire _5267;
    wire _5270;
    wire [15:0] _5262;
    wire _5263;
    wire _5260;
    wire _5264;
    wire _5258;
    wire _5259;
    wire _5265;
    wire _5271;
    wire _5304;
    wire [1:0] _5306;
    wire [1:0] _5308;
    wire [1:0] _5254;
    wire _5248;
    wire [1:0] _5250;
    wire [1:0] _5252;
    wire [1:0] _5255;
    wire _4345;
    wire _4346;
    wire _197;
    reg _4317;
    wire _4358;
    wire _4356;
    wire _4357;
    reg _4359;
    wire _4360;
    wire _4361;
    wire _4353;
    wire _4350;
    wire _4347;
    wire _4348;
    wire _4351;
    wire _4352;
    wire _4354;
    wire _4362;
    wire _4364;
    wire _4366;
    wire _4368;
    wire _4370;
    wire _198;
    reg f_lane0_out;
    wire _662;
    wire _663;
    wire _656;
    wire _657;
    wire _653;
    wire _200;
    wire _650;
    wire _651;
    wire _652;
    wire _654;
    wire _658;
    wire _659;
    wire _664;
    wire [1:0] _5257;
    wire _626;
    wire _623;
    wire [13:0] _614;
    wire [15:0] _615;
    wire [14:0] _611;
    wire [15:0] _612;
    wire [15:0] _616;
    wire [14:0] _608;
    wire [15:0] _609;
    wire _606;
    wire [15:0] _617;
    reg [15:0] _620;
    wire _621;
    wire _605;
    wire _622;
    wire _597;
    wire [17:0] _574;
    wire [18:0] _570;
    wire [18:0] _568;
    reg [18:0] _571;
    wire _572;
    wire _573;
    wire [18:0] _575;
    wire [17:0] _566;
    wire _564;
    wire _565;
    wire [18:0] _567;
    wire _576;
    wire [17:0] _561;
    wire _556;
    wire _555;
    wire _557;
    wire [16:0] _551;
    wire _544;
    wire [1:0] _545;
    wire [3:0] _546;
    wire [7:0] _547;
    wire [15:0] _548;
    wire [16:0] _549;
    wire [16:0] _542;
    wire [16:0] _550;
    wire _534;
    wire _5244;
    wire _5241;
    wire _5242;
    wire _5243;
    wire _600;
    wire _601;
    wire [15:0] _541;
    wire [15:0] _5227;
    wire [15:0] _5228;
    wire [15:0] _5229;
    wire [15:0] _5231;
    wire [15:0] _5233;
    wire _4402;
    wire [16:0] _4394;
    reg [16:0] _4397;
    wire [16:0] _4389;
    wire [16:0] _4388;
    wire [16:0] _4390;
    reg [16:0] _4393;
    wire [7:0] _202;
    wire [8:0] _4406;
    wire [7:0] _4408;
    wire [7:0] _4409;
    wire [7:0] _4410;
    wire [7:0] _4412;
    wire [7:0] _203;
    reg [7:0] _4379;
    wire [8:0] _4405;
    wire [8:0] _4407;
    wire _4413;
    wire _4414;
    wire _4415;
    wire _4417;
    wire _204;
    reg g_extra;
    wire [16:0] _4398;
    wire [16:0] _4384;
    wire _4399;
    wire _4382;
    wire _4381;
    wire _4383;
    wire _4400;
    wire _4403;
    wire _4380;
    wire _4404;
    wire [15:0] _5235;
    wire _4375;
    wire _5224;
    wire _5217;
    wire _2225;
    wire _2218;
    wire [2:0] _206;
    wire [2:0] _5206;
    wire [2:0] _5207;
    wire [2:0] _5202;
    wire _5198;
    wire _5196;
    wire _5197;
    wire _5199;
    wire [2:0] _5203;
    wire _5194;
    wire [2:0] _5208;
    wire [2:0] _5209;
    wire [2:0] _5188;
    wire [2:0] _5189;
    wire [2:0] _5184;
    wire _5180;
    wire _5178;
    wire _5179;
    wire _5181;
    wire [2:0] _5185;
    wire _5176;
    wire [2:0] _5190;
    wire [7:0] _4433;
    wire [7:0] _4434;
    wire [7:0] _207;
    reg [7:0] g_lim;
    wire [15:0] _1002;
    wire [15:0] _209;
    wire [14:0] _3776;
    wire [15:0] _3777;
    wire [15:0] _4435;
    wire [15:0] _4436;
    wire [15:0] _4437;
    wire [15:0] _4439;
    wire [15:0] _210;
    reg [15:0] g_sr;
    wire [3:0] _4425;
    wire [3:0] _212;
    wire _4426;
    wire [3:0] _4427;
    wire [7:0] _4429;
    wire [7:0] _4423;
    wire [7:0] _4430;
    wire [15:0] _4431;
    wire _4432;
    wire _4460;
    wire [5:0] _4446;
    wire _4447;
    wire [9:0] _4442;
    wire _4444;
    wire _4440;
    wire _214;
    wire _4441;
    wire _4445;
    wire _4448;
    wire _4450;
    wire _4451;
    wire _4452;
    wire _4453;
    wire _4454;
    wire _4456;
    wire _4458;
    wire _215;
    reg g_len_cap;
    wire _4461;
    wire _4463;
    wire _216;
    reg g_len_known;
    wire [15:0] _1003;
    wire [15:0] _5168;
    wire [15:0] _5169;
    wire [15:0] _5170;
    wire _5143;
    wire _4341;
    wire _4340;
    wire _4339;
    wire _4338;
    wire _4337;
    wire _4336;
    wire _4335;
    wire _4331;
    wire _4330;
    wire _4329;
    wire _4328;
    wire _4327;
    wire _4326;
    wire _4325;
    wire _4474;
    wire _4476;
    wire _4478;
    wire _217;
    reg _4263;
    wire [7:0] _4482;
    wire [7:0] _218;
    reg [7:0] _4481;
    wire [7:0] _219;
    wire _4318;
    wire _4319;
    wire [7:0] _4320;
    wire _220;
    wire _2223;
    wire [5:0] _5049;
    wire [5:0] _5047;
    wire [5:0] _5050;
    wire _1072;
    wire _3866;
    wire _3863;
    wire _222;
    wire _3864;
    wire _5043;
    wire _1179;
    wire _1180;
    wire _1173;
    wire [2:0] _1167;
    wire _1162;
    wire g_tx_bit;
    wire _1163;
    wire _1164;
    wire _1165;
    wire [2:0] _1168;
    wire _1170;
    wire _1171;
    wire _1136;
    wire _1172;
    wire _1174;
    reg _1177;
    wire _1132;
    wire [5:0] _1123;
    wire _1124;
    wire _1125;
    wire [9:0] _1119;
    wire _1121;
    wire _1122;
    wire _1126;
    wire _5031;
    wire _5032;
    wire _5033;
    wire [1:0] _5036;
    wire _5024;
    wire _5025;
    wire _5026;
    wire _5027;
    wire [1:0] _5029;
    wire [2:0] _5010;
    wire [2:0] _5007;
    wire _5003;
    wire _5001;
    wire _5002;
    wire _5004;
    wire [2:0] _5008;
    wire _4999;
    wire [2:0] _5011;
    wire _5012;
    wire [2:0] _4993;
    wire _4989;
    wire _4987;
    wire _4988;
    wire _4990;
    wire [2:0] _4994;
    wire _4985;
    wire [2:0] _4996;
    wire _4997;
    wire _5013;
    wire _5014;
    wire _5015;
    wire _4981;
    wire _4979;
    wire _4982;
    wire [15:0] _4974;
    wire _4975;
    wire _4972;
    wire _4976;
    wire _4970;
    wire _4971;
    wire _4977;
    wire _4983;
    wire _5016;
    wire [1:0] _5018;
    wire [1:0] _5020;
    wire [1:0] _4966;
    wire _4960;
    wire [1:0] _4962;
    wire [1:0] _4964;
    wire [1:0] _4967;
    wire _4513;
    wire _4514;
    wire _223;
    reg _4485;
    wire _4526;
    wire _4524;
    wire _4525;
    reg _4527;
    wire _4528;
    wire _4529;
    wire _4521;
    wire _4518;
    wire _4515;
    wire _4516;
    wire _4519;
    wire _4520;
    wire _4522;
    wire _4530;
    wire _4532;
    wire _4534;
    wire _4536;
    wire _4538;
    wire _224;
    reg f_lane1_out;
    wire _917;
    wire _918;
    wire _881;
    wire _878;
    wire [13:0] _869;
    wire [15:0] _870;
    wire [14:0] _866;
    wire [15:0] _867;
    wire [15:0] _871;
    wire [14:0] _863;
    wire [15:0] _864;
    wire _861;
    wire [15:0] _872;
    reg [15:0] _875;
    wire _876;
    wire _860;
    wire _877;
    wire _852;
    wire [17:0] _829;
    wire [18:0] _823;
    reg [18:0] _826;
    wire _827;
    wire _828;
    wire [18:0] _830;
    wire [17:0] _821;
    wire _819;
    wire _820;
    wire [18:0] _822;
    wire _831;
    wire [17:0] _816;
    wire _811;
    wire _810;
    wire _812;
    wire [16:0] _806;
    wire _799;
    wire [1:0] _800;
    wire [3:0] _801;
    wire [7:0] _802;
    wire [15:0] _803;
    wire [16:0] _804;
    wire [16:0] _797;
    wire [16:0] _805;
    wire _790;
    wire _4956;
    wire _4953;
    wire _4954;
    wire _4955;
    wire _855;
    wire _856;
    wire [15:0] _796;
    wire [15:0] _4939;
    wire [15:0] _4940;
    wire [15:0] _4941;
    wire [15:0] _4943;
    wire [15:0] _4945;
    wire _4570;
    wire [16:0] _4562;
    reg [16:0] _4565;
    wire [16:0] _4556;
    wire [16:0] _4558;
    reg [16:0] _4561;
    wire [7:0] _226;
    wire [8:0] _4574;
    wire [7:0] _4576;
    wire [7:0] _4577;
    wire [7:0] _4578;
    wire [7:0] _4580;
    wire [7:0] _227;
    reg [7:0] _4547;
    wire [8:0] _4573;
    wire [8:0] _4575;
    wire _4581;
    wire _4582;
    wire _4583;
    wire _4585;
    wire _228;
    reg g_extra_0;
    wire [16:0] _4566;
    wire [16:0] _4552;
    wire _4567;
    wire _4550;
    wire _4549;
    wire _4551;
    wire _4568;
    wire _4571;
    wire _4548;
    wire _4572;
    wire [15:0] _4947;
    wire _4543;
    wire _4936;
    wire _4929;
    wire _2241;
    wire _2234;
    wire [2:0] _230;
    wire [2:0] _4918;
    wire [2:0] _4919;
    wire [2:0] _4914;
    wire _4910;
    wire _4908;
    wire _4909;
    wire _4911;
    wire [2:0] _4915;
    wire _4906;
    wire [2:0] _4920;
    wire [2:0] _4921;
    wire [2:0] _4900;
    wire [2:0] _4901;
    wire [2:0] _4896;
    wire _4892;
    wire _4890;
    wire _4891;
    wire _4893;
    wire [2:0] _4897;
    wire _4888;
    wire [2:0] _4902;
    wire [7:0] _4601;
    wire [7:0] _4602;
    wire [7:0] _231;
    reg [7:0] g_lim_0;
    wire [15:0] _1115;
    wire [15:0] _233;
    wire [14:0] _3700;
    wire [15:0] _3701;
    wire [15:0] _4603;
    wire [15:0] _4604;
    wire [15:0] _4605;
    wire [15:0] _4607;
    wire [15:0] _234;
    reg [15:0] g_sr_0;
    wire [3:0] _4593;
    wire [3:0] _236;
    wire _4594;
    wire [3:0] _4595;
    wire [7:0] _4597;
    wire [5:0] _238;
    wire [7:0] _4591;
    wire [7:0] _4598;
    wire [15:0] _4599;
    wire _4600;
    wire _4628;
    wire [5:0] _4614;
    wire _4615;
    wire [9:0] _4610;
    wire _4612;
    wire _4608;
    wire _240;
    wire _4609;
    wire _4613;
    wire _4616;
    wire _4618;
    wire _4619;
    wire _4620;
    wire _4621;
    wire _4622;
    wire _4624;
    wire _4626;
    wire _241;
    reg g_len_cap_0;
    wire _4629;
    wire _4631;
    wire _242;
    reg g_len_known_0;
    wire [15:0] _1116;
    wire [15:0] _4880;
    wire [15:0] _4881;
    wire [15:0] _4882;
    wire _4855;
    wire _4509;
    wire _4508;
    wire _4507;
    wire _4506;
    wire _4505;
    wire _4504;
    wire _4503;
    wire _4499;
    wire _4498;
    wire _4497;
    wire _4496;
    wire _4495;
    wire _4494;
    wire _4493;
    wire [7:0] _449;
    wire [7:0] _448;
    wire [7:0] _447;
    wire [7:0] _446;
    wire [7:0] _445;
    wire [7:0] _444;
    wire [7:0] _443;
    wire [7:0] _442;
    wire [7:0] _441;
    wire [7:0] _440;
    wire [7:0] _439;
    wire [7:0] _438;
    wire [7:0] _437;
    wire [7:0] _436;
    wire [7:0] _435;
    wire [7:0] _434;
    wire [3:0] _4645;
    wire [3:0] _243;
    reg [3:0] _433;
    reg [7:0] _450;
    wire _4290;
    wire _4291;
    wire _2394;
    wire _2395;
    wire [12:0] _2389;
    wire [11:0] _245;
    wire [12:0] _2388;
    wire [12:0] f_pkt_addr1;
    wire _2391;
    wire _2392;
    wire [11:0] _247;
    wire [11:0] _4658;
    wire [11:0] _4659;
    wire [11:0] _4656;
    wire _4654;
    wire [11:0] _4657;
    wire _2383;
    wire f_pkt_wr1;
    wire _4647;
    wire _4649;
    wire _4651;
    wire _248;
    reg f_pkt_wv1;
    wire _2365;
    wire _2385;
    wire _2360;
    wire f_pkt_push1;
    wire _2386;
    wire f_pkt_acc1;
    wire [11:0] _4660;
    wire [11:0] _4662;
    wire [11:0] _249;
    reg [11:0] _420;
    wire _2387;
    wire _2393;
    wire _2396;
    wire _4287;
    wire _4282;
    wire _2262;
    wire _4670;
    wire _4672;
    wire _250;
    reg _4276;
    wire _4272;
    wire _4273;
    wire _4277;
    wire _4278;
    wire _4283;
    wire _4288;
    wire f_pkt_tx_req1;
    wire _4635;
    wire _4696;
    wire [6:0] _415;
    wire _4676;
    wire [6:0] _252;
    wire _4674;
    wire _4677;
    wire [6:0] _4679;
    wire [6:0] _4680;
    wire [6:0] _253;
    reg [6:0] _417;
    wire [12:0] _2304;
    wire _2418;
    wire _2419;
    wire [12:0] _2413;
    wire [11:0] _255;
    wire [12:0] _2412;
    wire [12:0] f_pkt_addr0;
    wire _2415;
    wire _2416;
    wire [11:0] _257;
    wire [11:0] _4686;
    wire [11:0] _4683;
    wire _4681;
    wire [11:0] _4684;
    wire [11:0] _4687;
    wire [11:0] _4689;
    wire [11:0] _258;
    reg [11:0] _423;
    wire _2411;
    wire _2417;
    wire _2420;
    wire [1:0] _4692;
    wire [1:0] _4694;
    wire [1:0] _259;
    reg [1:0] _2381;
    wire _2407;
    wire f_pkt_wr0;
    wire _2405;
    wire _2409;
    wire _2400;
    wire f_pkt_push0;
    wire _2410;
    wire f_pkt_acc0;
    wire _4698;
    wire _4700;
    wire _260;
    reg f_pkt_wv0;
    wire _4267;
    wire _4268;
    wire _4632;
    wire _4633;
    wire _4634;
    wire f_pkt_g1;
    wire _4701;
    wire _4703;
    wire _4705;
    wire _261;
    reg _4286;
    wire [7:0] _4709;
    wire [7:0] _262;
    reg [7:0] _4708;
    wire [7:0] _263;
    wire _4058;
    wire _4059;
    reg [7:0] _4060;
    wire _4052;
    wire _4053;
    reg [7:0] _4054;
    wire _4046;
    wire _4047;
    reg [7:0] _4048;
    wire _4040;
    wire _4041;
    reg [7:0] _4042;
    wire _4034;
    wire _4035;
    reg [7:0] _4036;
    wire _4028;
    wire _4029;
    reg [7:0] _4030;
    wire _4022;
    wire _4023;
    reg [7:0] _4024;
    wire _4016;
    wire _4017;
    reg [7:0] _4018;
    wire _4010;
    wire _4011;
    reg [7:0] _4012;
    wire _4004;
    wire _4005;
    reg [7:0] _4006;
    wire _3998;
    wire _3999;
    reg [7:0] _4000;
    wire _3992;
    wire _3993;
    reg [7:0] _3994;
    wire _3986;
    wire _3987;
    reg [7:0] _3988;
    wire _3980;
    wire _3981;
    reg [7:0] _3982;
    wire _3974;
    wire _3975;
    reg [7:0] _3976;
    wire _3968;
    wire _3969;
    reg [7:0] _3970;
    wire _3962;
    wire _3963;
    reg [7:0] _3964;
    wire _3956;
    wire _3957;
    reg [7:0] _3958;
    wire _3950;
    wire _3951;
    reg [7:0] _3952;
    wire _3944;
    wire _3945;
    reg [7:0] _3946;
    wire _3938;
    wire _3939;
    reg [7:0] _3940;
    wire _3932;
    wire _3933;
    reg [7:0] _3934;
    wire _3926;
    wire _3927;
    reg [7:0] _3928;
    wire _3920;
    wire _3921;
    reg [7:0] _3922;
    wire _3914;
    wire _3915;
    reg [7:0] _3916;
    wire _3908;
    wire _3909;
    reg [7:0] _3910;
    wire _3902;
    wire _3903;
    reg [7:0] _3904;
    wire _3896;
    wire _3897;
    reg [7:0] _3898;
    wire _3890;
    wire _3891;
    reg [7:0] _3892;
    wire _3884;
    wire _3885;
    reg [7:0] _3886;
    wire _3878;
    wire _3879;
    reg [7:0] _3880;
    wire [4:0] _4711;
    wire [4:0] _4712;
    wire [4:0] _264;
    reg [4:0] _3870;
    wire _3872;
    wire _3873;
    wire [7:0] f_pkt_pd0;
    wire _4719;
    wire [7:0] _4720;
    wire [7:0] _4718;
    wire [7:0] _4721;
    wire [7:0] _265;
    reg [7:0] _4717;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _4757;
    wire [7:0] _4729;
    wire [7:0] _4727;
    wire [7:0] _4730;
    wire [7:0] _266;
    reg [7:0] _4726;
    wire [6:0] _4747;
    wire [7:0] _4748;
    wire [6:0] _4745;
    wire _4743;
    wire _4742;
    wire _4741;
    wire _4740;
    wire _4739;
    wire _4738;
    wire _4737;
    wire _4736;
    wire [2:0] _4734;
    wire [2:0] _4733;
    wire [2:0] _4732;
    wire [2:0] _4731;
    reg [2:0] _4735;
    reg _4744;
    wire [7:0] _4746;
    reg [7:0] _4749;
    wire [7:0] _4750;
    wire [7:0] _267;
    reg [7:0] f_rx_sr;
    wire _4728;
    wire _4754;
    wire _4722;
    wire _4723;
    wire _4752;
    wire [1:0] _2126;
    wire [1:0] _2125;
    wire [1:0] _2124;
    wire [1:0] _2123;
    reg [1:0] _2127;
    wire [1:0] _2129;
    wire _2131;
    wire _2132;
    reg f_eng_push;
    wire _2141;
    wire _2138;
    wire _2139;
    wire _2137;
    wire _2140;
    wire _2142;
    wire _4755;
    wire _268;
    reg _1217;
    wire [7:0] _4756;
    wire [7:0] _4758;
    wire [7:0] _4759;
    wire [7:0] _269;
    wire [7:0] _270;
    wire [7:0] _272;
    wire [7:0] _3860;
    reg [7:0] _3874;
    wire [4:0] _4765;
    wire _4762;
    wire _2243;
    wire _2244;
    wire _2245;
    wire _2246;
    wire _2227;
    wire _2228;
    wire _2229;
    wire _2230;
    wire _2247;
    wire _2212;
    wire [1:0] _2207;
    wire [1:0] _2205;
    wire [1:0] _2204;
    wire [1:0] _2203;
    wire [1:0] _2202;
    reg [1:0] _2206;
    wire [1:0] _2208;
    wire _2210;
    wire _2213;
    wire _4760;
    wire _4761;
    wire _273;
    wire _4763;
    wire [4:0] _4766;
    wire [4:0] _274;
    reg [4:0] _3859;
    reg [7:0] _4061;
    wire _4486;
    wire _4487;
    wire [7:0] _4488;
    wire _275;
    wire _2239;
    wire _2237;
    wire _2238;
    wire _2240;
    wire [7:0] _4490;
    wire [6:0] _4185;
    wire [7:0] _4186;
    wire [6:0] _4183;
    wire [7:0] _4184;
    wire [7:0] _4187;
    wire [7:0] _4771;
    wire [7:0] _4772;
    wire [7:0] _4773;
    wire [7:0] _4774;
    wire [7:0] _4767;
    wire [7:0] _4768;
    wire [7:0] _4769;
    wire [7:0] _4770;
    wire [7:0] _4775;
    wire [7:0] _276;
    reg [7:0] g_byte;
    wire [7:0] _4491;
    wire _4492;
    wire [7:0] _4500;
    wire _278;
    wire [7:0] _4501;
    wire _4502;
    wire [2:0] _4783;
    wire [2:0] _4784;
    wire [2:0] _4785;
    wire [2:0] _4786;
    wire [2:0] _4787;
    wire [2:0] _4777;
    wire [2:0] _4778;
    wire [2:0] _4779;
    wire [2:0] _4780;
    wire [2:0] _4781;
    wire [2:0] _4788;
    wire [2:0] _4790;
    wire [2:0] _279;
    reg [2:0] g_bitpos;
    reg _4510;
    wire _281;
    wire [31:0] _283;
    wire [30:0] _4843;
    wire [31:0] _4845;
    wire _4836;
    wire _4837;
    wire [31:0] _4839;
    wire [30:0] _4833;
    wire [31:0] _4835;
    wire [31:0] _4840;
    wire [5:0] _285;
    wire [5:0] _4829;
    wire _4830;
    wire _4831;
    wire [9:0] _4824;
    wire _4826;
    wire _4827;
    wire _287;
    wire _4823;
    wire _4828;
    wire _4832;
    wire [31:0] _4841;
    wire [31:0] _4842;
    wire [5:0] _289;
    wire [5:0] _4800;
    wire [5:0] _4801;
    wire [5:0] _4802;
    wire [5:0] _4803;
    wire [5:0] _4794;
    wire [5:0] _4795;
    wire [5:0] _4796;
    wire [5:0] _4797;
    wire [5:0] _4798;
    wire [5:0] _4804;
    wire [5:0] _4805;
    wire [5:0] _4807;
    wire [5:0] _290;
    reg [5:0] g_left;
    wire _1158;
    wire _1159;
    wire _3720;
    wire _3719;
    wire _3721;
    wire _3722;
    wire [31:0] _4846;
    wire _1103;
    wire [31:0] _4847;
    wire [31:0] _4848;
    wire [31:0] _292;
    wire _4814;
    wire _4815;
    wire [31:0] _4817;
    wire [30:0] _4811;
    wire [31:0] _4813;
    wire [31:0] _4818;
    wire [30:0] _4808;
    wire [31:0] _4810;
    wire [31:0] _4819;
    wire [31:0] _4820;
    wire [31:0] _4821;
    wire [31:0] _4822;
    wire [31:0] _4849;
    wire [31:0] _4850;
    wire [31:0] _4852;
    wire [31:0] _293;
    reg [31:0] g_crc;
    wire _3726;
    wire _3727;
    wire _4511;
    wire _4512;
    wire _4853;
    wire _4854;
    wire _4856;
    wire _4858;
    wire _294;
    reg g_last;
    wire _957;
    wire _954;
    wire _958;
    wire _4860;
    wire _4861;
    wire _4862;
    wire _4864;
    wire _295;
    reg g_prev;
    wire _951;
    wire _4865;
    wire _4866;
    wire _296;
    reg _947;
    wire _943;
    wire _4868;
    wire _4870;
    wire _4872;
    wire _297;
    reg _941;
    wire _937;
    wire _938;
    wire _942;
    wire _944;
    wire _948;
    wire _936;
    wire _952;
    wire _959;
    wire _960;
    wire _961;
    wire [15:0] _4883;
    wire [15:0] _4874;
    wire [15:0] _4875;
    wire [15:0] _4876;
    wire [15:0] _4877;
    wire [15:0] _4878;
    wire [15:0] _4884;
    wire [15:0] _4886;
    wire [15:0] _298;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _1153;
    wire _1160;
    wire [2:0] _4903;
    wire [2:0] _4904;
    wire [2:0] _4922;
    wire [2:0] _4924;
    wire [2:0] _299;
    reg [2:0] g_run;
    wire _933;
    wire [1:0] _301;
    wire _928;
    wire _929;
    wire _934;
    wire _2231;
    wire _2232;
    wire _2235;
    wire _900;
    wire _901;
    reg _897;
    wire _898;
    wire _890;
    wire _889;
    wire _888;
    wire _887;
    wire _886;
    wire _885;
    wire _884;
    wire _883;
    wire [2:0] _303;
    reg _891;
    reg _894;
    wire _899;
    wire _305;
    wire _902;
    wire _1148;
    wire _858;
    wire _859;
    wire _1145;
    wire _1144;
    wire _1146;
    wire _1149;
    wire _1150;
    wire _1151;
    wire _1142;
    wire _1141;
    wire _1143;
    wire _1152;
    wire _2236;
    wire _2242;
    wire _4925;
    wire _4926;
    wire _4927;
    wire _4931;
    wire _4653;
    wire _4933;
    wire _4666;
    wire _4664;
    wire _4667;
    wire _4668;
    wire _4935;
    wire _306;
    reg _4281;
    wire _4937;
    wire _307;
    wire _1137;
    wire _309;
    wire _1138;
    wire _1139;
    wire _1140;
    wire _4540;
    wire _4539;
    wire _4541;
    wire _4542;
    wire _4544;
    wire [15:0] _4948;
    wire [15:0] _4950;
    wire [15:0] _310;
    reg [15:0] g_ph;
    wire _854;
    wire _784;
    wire _783;
    wire _782;
    wire _781;
    wire _780;
    wire _779;
    wire _778;
    wire _777;
    reg _785;
    reg _788;
    wire _789;
    wire _808;
    wire _809;
    wire _857;
    wire [17:0] _848;
    wire _846;
    wire _847;
    wire [18:0] _849;
    wire [17:0] _844;
    wire [14:0] _835;
    wire [15:0] _836;
    reg [15:0] _839;
    wire [18:0] _841;
    wire _842;
    wire _843;
    wire [18:0] _845;
    wire _850;
    wire _4951;
    wire _4952;
    wire _4957;
    wire _4959;
    wire _311;
    reg g_hoff;
    wire _791;
    wire [16:0] _807;
    wire [18:0] _813;
    wire _814;
    wire _815;
    wire [18:0] _817;
    wire [17:0] _772;
    wire [18:0] _765;
    wire [15:0] _313;
    wire [14:0] _758;
    wire [15:0] _759;
    wire [18:0] _760;
    wire [16:0] _761;
    wire [18:0] _763;
    wire [18:0] _766;
    reg [18:0] _769;
    wire _770;
    wire _771;
    wire [18:0] _773;
    wire _818;
    wire _832;
    wire _753;
    wire _754;
    wire _751;
    wire _755;
    wire _833;
    wire _851;
    wire _853;
    wire _879;
    wire _747;
    wire _748;
    wire _745;
    wire _749;
    wire _742;
    reg _739;
    wire _732;
    wire _731;
    wire _730;
    wire _729;
    wire _728;
    wire _727;
    wire _726;
    wire _725;
    wire [2:0] _315;
    reg _733;
    reg _736;
    wire _740;
    wire _741;
    wire _743;
    wire _750;
    wire _882;
    wire _903;
    wire [1:0] _317;
    wire _911;
    wire _912;
    wire _319;
    wire _908;
    wire _321;
    wire _323;
    wire _905;
    wire _906;
    wire _907;
    wire _909;
    wire _913;
    wire _914;
    wire _919;
    wire [1:0] _4969;
    wire [1:0] _5021;
    wire _1135;
    wire [1:0] _5023;
    wire _4792;
    wire [1:0] _5030;
    wire _718;
    wire [1:0] _5037;
    wire _715;
    wire _716;
    wire [1:0] _5039;
    wire [1:0] _324;
    reg [1:0] g_mode;
    wire _723;
    wire _724;
    wire _904;
    wire _1104;
    wire _1118;
    wire _1127;
    wire _1133;
    wire _1178;
    wire _1181;
    wire _4713;
    wire _4714;
    wire _5041;
    wire _5044;
    wire _325;
    reg _1102;
    wire _1184;
    wire _1183;
    wire _1185;
    wire _1066;
    wire _1067;
    wire _1060;
    wire [2:0] _1054;
    wire _1049;
    wire g_tx_bit_0;
    wire _1050;
    wire _1051;
    wire _1052;
    wire [2:0] _1055;
    wire _1057;
    wire _1058;
    wire _1023;
    wire _1059;
    wire _1061;
    reg _1064;
    wire _1019;
    wire _1020;
    wire _1065;
    wire _1068;
    wire _3843;
    wire _327;
    wire _3844;
    wire _328;
    wire _3865;
    wire _3867;
    wire _5045;
    wire [5:0] _5051;
    reg [5:0] _5054;
    wire [5:0] _329;
    wire _1585;
    wire _2221;
    wire _2222;
    wire _2224;
    wire [7:0] _4322;
    wire [6:0] _4198;
    wire [7:0] _4199;
    wire [6:0] _4196;
    wire [7:0] _4197;
    wire [7:0] _4200;
    wire [7:0] _5059;
    wire [7:0] _5060;
    wire [7:0] _5061;
    wire [7:0] _5062;
    wire [7:0] _5055;
    wire [7:0] _5056;
    wire [7:0] _5057;
    wire [7:0] _5058;
    wire [7:0] _5063;
    wire [7:0] _330;
    reg [7:0] g_byte_0;
    wire [7:0] _4323;
    wire _4324;
    wire [7:0] _4332;
    wire _332;
    wire [7:0] _4333;
    wire _4334;
    wire [2:0] _5071;
    wire [5:0] _334;
    wire [5:0] _1010;
    wire _1011;
    wire _1012;
    wire [9:0] _1006;
    wire _1008;
    wire _1009;
    wire _1013;
    wire _1014;
    wire [2:0] _5072;
    wire [2:0] _5073;
    wire [2:0] _5074;
    wire [2:0] _5075;
    wire [2:0] _5065;
    wire [2:0] _5066;
    wire [2:0] _5067;
    wire [2:0] _5068;
    wire [2:0] _5069;
    wire [2:0] _5076;
    wire [2:0] _5078;
    wire [2:0] _335;
    reg [2:0] g_bitpos_0;
    reg _4342;
    wire _337;
    wire [31:0] _339;
    wire [30:0] _5131;
    wire [31:0] _5133;
    wire _5124;
    wire _5125;
    wire [31:0] _5127;
    wire [30:0] _5121;
    wire [31:0] _5123;
    wire [31:0] _5128;
    wire [5:0] _341;
    wire [5:0] _5117;
    wire _5118;
    wire _5119;
    wire [9:0] _5112;
    wire _5114;
    wire _5115;
    wire _343;
    wire _5111;
    wire _5116;
    wire _5120;
    wire [31:0] _5129;
    wire _991;
    wire _1005;
    wire [31:0] _5130;
    wire [5:0] _345;
    wire [5:0] _5088;
    wire [5:0] _5089;
    wire [5:0] _5090;
    wire [5:0] _5091;
    wire [5:0] _5082;
    wire [5:0] _5083;
    wire [5:0] _5084;
    wire [5:0] _5085;
    wire [5:0] _5086;
    wire [5:0] _5092;
    wire [5:0] _5093;
    wire [5:0] _5095;
    wire [5:0] _346;
    reg [5:0] g_left_0;
    wire _1045;
    wire _1046;
    wire _3796;
    wire _3795;
    wire _3797;
    wire _3798;
    wire [31:0] _5134;
    wire _990;
    wire [31:0] _5135;
    wire [31:0] _5136;
    wire [31:0] _348;
    wire _5102;
    wire _5103;
    wire [31:0] _5105;
    wire [30:0] _5099;
    wire [31:0] _5101;
    wire [31:0] _5106;
    wire [30:0] _5096;
    wire [31:0] _5098;
    wire [31:0] _5107;
    wire [31:0] _5108;
    wire [31:0] _5109;
    wire [31:0] _5110;
    wire [31:0] _5137;
    wire [31:0] _5138;
    wire [31:0] _5140;
    wire [31:0] _349;
    reg [31:0] g_crc_0;
    wire _3802;
    wire _3803;
    wire _4343;
    wire _4344;
    wire _5141;
    wire _5142;
    wire _5144;
    wire _5146;
    wire _350;
    reg g_last_0;
    wire _702;
    wire _699;
    wire _703;
    wire _5148;
    wire _5149;
    wire _5150;
    wire _5152;
    wire _351;
    reg g_prev_0;
    wire _696;
    wire _5153;
    wire _5154;
    wire _352;
    reg _692;
    wire _688;
    wire _5156;
    wire _5158;
    wire _5160;
    wire _353;
    reg _686;
    wire _682;
    wire _683;
    wire _687;
    wire _689;
    wire _693;
    wire _681;
    wire _697;
    wire _704;
    wire _705;
    wire _706;
    wire [15:0] _5171;
    wire [15:0] _5162;
    wire [15:0] _5163;
    wire [15:0] _5164;
    wire [15:0] _5165;
    wire [15:0] _5166;
    wire [15:0] _5172;
    wire [15:0] _5174;
    wire [15:0] _354;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _1040;
    wire _1047;
    wire [2:0] _5191;
    wire [2:0] _5192;
    wire [2:0] _5210;
    wire [2:0] _5212;
    wire [2:0] _355;
    reg [2:0] g_run_0;
    wire _678;
    wire [1:0] _357;
    wire _673;
    wire _674;
    wire _679;
    wire _2215;
    wire _2216;
    wire _2219;
    wire _645;
    wire _646;
    reg _642;
    wire _643;
    wire _635;
    wire _634;
    wire _633;
    wire _632;
    wire _631;
    wire _630;
    wire _629;
    wire _628;
    wire [2:0] _359;
    reg _636;
    reg _639;
    wire _644;
    wire _361;
    wire _647;
    wire _1035;
    wire _603;
    wire _604;
    wire _1032;
    wire _1031;
    wire _1033;
    wire _1036;
    wire _1037;
    wire _1038;
    wire _1029;
    wire _1028;
    wire _1030;
    wire _1039;
    wire _2220;
    wire _2226;
    wire _5213;
    wire _5214;
    wire _5215;
    wire _5219;
    wire _5221;
    wire _5223;
    wire _362;
    reg _4258;
    wire _5225;
    wire _363;
    wire _1024;
    wire _1025;
    wire _1026;
    wire _1027;
    wire _4372;
    wire _4371;
    wire _4373;
    wire _4374;
    wire _4376;
    wire [15:0] _5236;
    wire [15:0] _5238;
    wire [15:0] _364;
    reg [15:0] g_ph_0;
    wire _599;
    wire _528;
    wire _527;
    wire _526;
    wire _525;
    wire _524;
    wire _523;
    wire _522;
    wire [7:0] _366;
    reg [7:0] _520;
    wire _521;
    reg _529;
    reg _532;
    wire _533;
    wire _553;
    wire _554;
    wire _602;
    wire [17:0] _593;
    wire _591;
    wire _592;
    wire [18:0] _594;
    wire [17:0] _589;
    wire [14:0] _580;
    wire [15:0] _581;
    reg [15:0] _584;
    wire gnd;
    wire [18:0] _586;
    wire _587;
    wire _588;
    wire [18:0] _590;
    wire _595;
    wire _5239;
    wire _5240;
    wire _5245;
    wire _5247;
    wire _367;
    reg g_hoff_0;
    wire _535;
    wire [16:0] _552;
    wire [18:0] _558;
    wire _559;
    wire _560;
    wire [18:0] _562;
    wire [17:0] _513;
    wire [18:0] _506;
    wire [15:0] _369;
    wire [14:0] _499;
    wire [15:0] _500;
    wire [18:0] _501;
    wire [16:0] _502;
    wire [18:0] _504;
    wire [18:0] _507;
    reg [18:0] _510;
    wire _511;
    wire _512;
    wire [18:0] _514;
    wire _563;
    wire _577;
    wire _494;
    wire _495;
    wire _492;
    wire _496;
    wire _578;
    wire _596;
    wire _598;
    wire _624;
    wire [1:0] _371;
    wire _488;
    wire _489;
    wire _490;
    wire _483;
    reg _480;
    wire _473;
    wire _472;
    wire _471;
    wire _470;
    wire _469;
    wire _468;
    wire _467;
    wire _466;
    wire [2:0] _373;
    reg _474;
    reg _477;
    wire _481;
    wire _482;
    wire _484;
    wire _491;
    wire _627;
    wire _375;
    wire _648;
    wire _461;
    wire _462;
    wire _649;
    wire [1:0] _5309;
    wire _1022;
    wire [1:0] _5311;
    wire _5080;
    wire [1:0] _5318;
    wire _456;
    wire [1:0] _5325;
    wire _453;
    wire _454;
    wire [1:0] _5327;
    wire [1:0] _376;
    reg [1:0] g_mode_0;
    wire _486;
    wire _2263;
    wire _4471;
    wire _5333;
    wire _4467;
    wire [2:0] _3433;
    wire [2:0] _3432;
    wire [2:0] _3431;
    wire [2:0] _3430;
    reg [2:0] _3434;
    wire [111:0] _1681;
    wire _3426;
    wire [111:0] _1675;
    wire _3425;
    wire _3424;
    wire _3423;
    reg _3427;
    wire _5328;
    wire _5329;
    wire [2:0] _5331;
    wire [2:0] _377;
    wire _4465;
    wire _4468;
    wire _4469;
    wire _5335;
    wire _378;
    reg _4253;
    wire _380;
    wire _4249;
    wire _382;
    wire _4250;
    wire _4254;
    wire _4255;
    wire _4260;
    wire _4265;
    wire f_pkt_tx_req0;
    wire _4472;
    wire _4247;
    wire _2372;
    wire _2376;
    wire _4246;
    wire _4248;
    wire f_pkt_g0;
    wire _5336;
    wire _5338;
    wire _5340;
    wire _384;
    wire f_spec_we;
    wire _5342;
    wire _385;
    reg _2368;
    wire f_rmw_go;
    wire [11:0] _4644;
    wire [7:0] _5343;
    wire _2374;
    wire _387;
    wire _2373;
    wire f_store_we;
    wire [7:0] _5344;
    wire [7:0] _5346;
    wire _2370;
    wire f_fetch_rd;
    wire [7:0] _5349;
    wire [127:0] _5435;
    reg [127:0] _5442;
    wire [127:0] _388;
    wire _1288;
    wire _1289;
    wire [127:0] _1290;
    wire [511:0] _1303;
    wire [111:0] _1304;
    wire [7:0] _1308;
    wire _1309;
    wire [2:0] _1348;
    wire _1375;
    wire [2:0] _1376;
    wire _1431;
    wire [2:0] _1432;
    wire _1543;
    wire [2:0] _1544;
    reg [2:0] _1621;
    reg [2:0] _4107;
    wire [2:0] _4109;
    wire [15:0] _5457;
    wire [15:0] _5454;
    wire _5450;
    wire _5451;
    wire [8:0] _1337;
    wire _1338;
    wire [5:0] _1335;
    wire [5:0] _1334;
    wire _1336;
    wire [8:0] _1329;
    wire [8:0] _5443;
    wire [8:0] _5444;
    wire [8:0] _5446;
    wire [8:0] _389;
    reg [8:0] _1330;
    wire [2:0] _1331;
    wire _1333;
    wire [1:0] _1327;
    reg f_tick;
    wire _5452;
    wire [15:0] _5455;
    wire _5447;
    wire _5448;
    wire [15:0] _5458;
    wire [15:0] _5460;
    wire [15:0] _390;
    reg [15:0] _1279;
    wire [1:0] _1713;
    reg [15:0] _1714;
    wire _1716;
    wire _1784;
    reg [7:0] _1264;
    wire [7:0] f_chg_now;
    wire _5462;
    wire [7:0] _5464;
    wire _5461;
    wire [7:0] _5465;
    wire [7:0] _5467;
    wire [7:0] _391;
    reg [7:0] f_changed;
    wire [7:0] f_changed_all;
    wire [7:0] _1707;
    wire _1709;
    wire _1710;
    wire [7:0] f_chgmask1;
    wire _1706;
    wire _1711;
    wire [7:0] _1700;
    wire [7:0] _1698;
    wire vdd;
    wire _393;
    wire _395;
    wire [7:0] _397;
    reg [7:0] _465;
    reg [7:0] _1248;
    wire [7:0] _1699;
    wire [7:0] _1701;
    wire _1703;
    wire [111:0] _1669;
    wire f_valid1;
    wire _1704;
    wire _1712;
    wire _1785;
    wire _1790;
    wire _1829;
    wire _1830;
    wire _1834;
    wire f_fire1;
    wire [1:0] _2120;
    wire [1:0] f_winner;
    reg [2:0] _4094;
    wire [2:0] f_a_rst;
    wire _5468;
    wire _1227;
    wire f_in_fetch;
    wire f_entry_now;
    wire f_act_en;
    wire _5469;
    wire [15:0] _5479;
    wire [15:0] _5481;
    wire [15:0] _398;
    reg [15:0] f_clk0;
    wire [1:0] _2459;
    reg [15:0] _2460;
    wire [15:0] _2458;
    wire _2461;
    wire [63:0] _1326;
    wire _2456;
    wire _2454;
    wire _2455;
    wire _2457;
    wire _2462;
    wire _2467;
    wire _2475;
    wire f_viol_now;
    wire [2:0] _5487;
    wire [2:0] _5490;
    wire _5483;
    wire [2:0] _5491;
    wire _5482;
    wire [2:0] _5494;
    wire [2:0] _5496;
    wire [2:0] _399;
    reg [2:0] f_beat;
    wire _5499;
    wire [127:0] _5500;
    wire _5497;
    wire [127:0] _5501;
    wire [127:0] _400;
    reg [127:0] _1233;
    wire [511:0] _1243;
    wire [111:0] _1244;
    wire f_valid0;
    wire _1255;
    wire _1272;
    wire _1569;
    wire _1607;
    wire _1654;
    wire f_in_eval;
    wire _1655;
    wire _1664;
    wire f_fire0;
    wire _1836;
    wire _1975;
    wire _2114;
    wire [1:0] _5520;
    wire _5505;
    wire [1:0] _5507;
    wire _5503;
    wire [1:0] _5521;
    wire _5502;
    wire [1:0] _5524;
    wire _402;
    wire [1:0] _5526;
    wire [1:0] _5528;
    wire [1:0] _403;
    reg [1:0] _1220;
    wire _2267;
    wire _405;
    wire _3540;
    wire _3542;
    wire _5530;
    wire _5540;
    wire _406;
    reg f_sweeping;
    wire _5553;
    wire _407;
    reg f_image_valid;
    wire _409;
    wire _2344;
    wire _2345;
    wire [7:0] _5577;
    wire [7:0] _410;
    reg [7:0] f_pout;
    wire _3465;
    wire [23:0] _412;
    wire [2:0] _3461;
    reg _3472;
    wire [7:0] _3536;
    wire [7:0] _5579;
    assign _424 = { _420,
                    _423 };
    assign _429 = 8'b00000000;
    assign _451 = _427 ? _450 : _430;
    assign _3 = _451;
    always @(posedge _395) begin
        if (_393)
            _430 <= _429;
        else
            _430 <= _3;
    end
    assign _666 = 3'b000;
    assign _707 = 3'b001;
    assign _708 = _706 ? _707 : _671;
    assign _669 = 3'b100;
    assign _668 = 3'b010;
    assign _670 = f_lane0_out ? _669 : _668;
    assign _671 = _664 ? _670 : _667;
    assign _709 = _649 ? _708 : _671;
    assign _711 = _456 ? _666 : _709;
    assign _713 = _454 ? _666 : _711;
    assign _6 = _713;
    always @(posedge _395) begin
        if (_393)
            _667 <= _666;
        else
            _667 <= _6;
    end
    assign _988 = { _494,
                    _981,
                    _984,
                    _987,
                    gnd,
                    _667 };
    assign _963 = _961 ? _707 : _926;
    assign _925 = f_lane1_out ? _669 : _668;
    assign _926 = _919 ? _925 : _922;
    assign _964 = _904 ? _963 : _926;
    assign _966 = _718 ? _666 : _964;
    assign _968 = _716 ? _666 : _966;
    assign _7 = _968;
    always @(posedge _395) begin
        if (_393)
            _922 <= _666;
        else
            _922 <= _7;
    end
    assign _978 = { _753,
                    _971,
                    _974,
                    _977,
                    gnd,
                    _922 };
    assign _989 = { _978,
                    _988 };
    assign _1095 = 8'b00000001;
    assign _1096 = _1090 + _1095;
    assign _1091 = 8'b11111111;
    assign _1092 = _1090 == _1091;
    assign _1093 = ~ _1092;
    assign _1084 = ~ _1020;
    assign _1081 = _1055 == _666;
    assign _1082 = ~ _1081;
    assign _1078 = _461 | _494;
    assign _1075 = ~ _1022;
    assign _1076 = _454 & _1075;
    assign _1077 = _1076 & _380;
    assign _1079 = _1077 & _1078;
    assign _1083 = _1079 & _1082;
    assign _1085 = _1083 & _1084;
    assign _1074 = _1068 & _1073;
    assign _1086 = _1074 | _1085;
    assign _1087 = _1086 | _37;
    assign _1094 = _1087 & _1093;
    assign _1097 = _1094 ? _1096 : _1090;
    assign _1099 = _14 ? _429 : _1097;
    assign _9 = _1099;
    always @(posedge _395) begin
        if (_393)
            _1090 <= _429;
        else
            _1090 <= _9;
    end
    assign _1211 = _1205 + _1095;
    assign _1207 = _1205 == _1091;
    assign _1208 = ~ _1207;
    assign _1199 = ~ _1133;
    assign _1196 = _1168 == _666;
    assign _1197 = ~ _1196;
    assign _1193 = _723 | _753;
    assign _1190 = ~ _1135;
    assign _1191 = _716 & _1190;
    assign _1192 = _1191 & _323;
    assign _1194 = _1192 & _1193;
    assign _1198 = _1194 & _1197;
    assign _1200 = _1198 & _1199;
    assign _1073 = _327 ? _1072 : _1070;
    assign _1188 = _1185 & _1073;
    assign _1189 = _1187 | _1188;
    assign _1201 = _1189 | _1200;
    assign _1202 = _1201 | _36;
    assign _1209 = _1202 & _1208;
    assign _1212 = _1209 ? _1211 : _1205;
    assign _1214 = _14 ? _429 : _1212;
    assign _10 = _1214;
    always @(posedge _395) begin
        if (_393)
            _1205 <= _429;
        else
            _1205 <= _10;
    end
    assign _2155 = _2149 + _1095;
    assign _2151 = _2149 == _1091;
    assign _2152 = ~ _2151;
    assign _2145 = _2142 & _1070;
    assign _2146 = _2144 | _2145;
    assign _2153 = _2146 & _2152;
    assign _2156 = _2153 ? _2155 : _2149;
    assign _2158 = _14 ? _429 : _2156;
    assign _11 = _2158;
    always @(posedge _395) begin
        if (_393)
            _2149 <= _429;
        else
            _2149 <= _11;
    end
    assign _2170 = _2164 + _1095;
    assign _2166 = _2164 == _1091;
    assign _2167 = ~ _2166;
    assign _2168 = _2161 & _2167;
    assign _2171 = _2168 ? _2170 : _2164;
    assign _2173 = _14 ? _429 : _2171;
    assign _12 = _2173;
    always @(posedge _395) begin
        if (_393)
            _2164 <= _429;
        else
            _2164 <= _12;
    end
    assign _2197 = _2191 + _1095;
    assign _2193 = _2191 == _1091;
    assign _2194 = ~ _2193;
    assign _2195 = _2188 & _2194;
    assign _2198 = _2195 ? _2197 : _2191;
    assign _14 = host_drop_clear;
    assign _2200 = _14 ? _429 : _2198;
    assign _15 = _2200;
    always @(posedge _395) begin
        if (_393)
            _2191 <= _429;
        else
            _2191 <= _15;
    end
    assign _2201 = { _2191,
                     _2164,
                     _2149,
                     _1205,
                     _1090 };
    assign _2250 = 1'b0;
    assign _2252 = 1'b1;
    assign _2214 = f_act_en & _2213;
    assign _2248 = _2214 & _2247;
    assign _2253 = _2248 ? _2252 : _2251;
    assign _2255 = _29 ? _2250 : _2253;
    assign _17 = _2255;
    always @(posedge _395) begin
        if (_393)
            _2251 <= _2250;
        else
            _2251 <= _17;
    end
    assign _2264 = { _2262,
                     _2263 };
    assign _2337 = _2333 ? _2325 : _2336;
    assign _2339 = _29 ? _666 : _2337;
    assign _22 = _2339;
    always @(posedge _395) begin
        if (_393)
            _2336 <= _666;
        else
            _2336 <= _22;
    end
    assign _2332 = ~ _2331;
    assign _2322 = _2269 ? _707 : _668;
    assign _2318 = 3'b011;
    assign _2319 = _2285 ? _2318 : _669;
    assign _2323 = _2280 ? _2322 : _2319;
    assign _2314 = 3'b101;
    assign _2313 = 3'b110;
    assign _2315 = _2299 ? _2314 : _2313;
    assign _2312 = 3'b111;
    assign _2316 = _2301 ? _2315 : _2312;
    assign _2324 = _2295 ? _2323 : _2316;
    assign _2300 = _222 & _327;
    assign _2296 = _387 | _54;
    assign _2297 = _2296 | _27;
    assign _2298 = _2297 | _195;
    assign _2299 = f_sweeping & _2298;
    assign _2301 = _2299 | _2300;
    assign _2309 = _2301 | _2308;
    assign _2291 = f_image_valid & _2290;
    assign _2292 = ~ _2291;
    assign _2293 = _409 & _2292;
    assign _2283 = _25[1:1];
    assign _2284 = _2283 & _2262;
    assign _25 = host_lane_we;
    assign _2281 = _25[0:0];
    assign _2282 = _2281 & _2263;
    assign _2285 = _2282 | _2284;
    assign _2294 = _2285 | _2293;
    assign _2277 = _2177 | _2276;
    assign _2273 = _54 & _2267;
    assign _2278 = _2273 & _2277;
    assign _2271 = ~ _2267;
    assign _27 = host_cov_re;
    assign _2270 = _54 | _27;
    assign _2272 = _2270 & _2271;
    assign _2279 = _2272 | _2278;
    assign _2268 = ~ _2267;
    assign _2265 = _387 | _384;
    assign _2269 = _2265 & _2268;
    assign _2280 = _2269 | _2279;
    assign _2295 = _2280 | _2294;
    assign _2310 = _2295 | _2309;
    assign _2325 = _2310 ? _2324 : _666;
    assign _2327 = _2325 == _666;
    assign _2328 = ~ _2327;
    assign _2333 = _2328 & _2332;
    assign _2341 = _2333 ? _2252 : _2331;
    assign _29 = host_err_clear;
    assign _2343 = _29 ? _2250 : _2341;
    assign _30 = _2343;
    always @(posedge _395) begin
        if (_393)
            _2331 <= _2250;
        else
            _2331 <= _30;
    end
    assign _2186 = _2182 == _2185;
    assign _2187 = ~ _2186;
    assign _2178 = _2174 & _2177;
    assign _2188 = _2178 & _2187;
    assign _2350 = _2188 ? _2252 : _2348;
    assign _2352 = _2345 ? _2250 : _2350;
    assign _32 = _2352;
    always @(posedge _395) begin
        if (_393)
            _2348 <= _2250;
        else
            _2348 <= _32;
    end
    assign _2161 = _93 & _2160;
    assign _2357 = _2161 ? _2252 : _2355;
    assign _2359 = _2345 ? _2250 : _2357;
    assign _34 = _2359;
    always @(posedge _395) begin
        if (_393)
            _2355 <= _2250;
        else
            _2355 <= _34;
    end
    assign _2398 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _2398;
    assign _36 = f_pkt_drop1;
    assign _2422 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _2422;
    assign _37 = f_pkt_drop0;
    assign _2429 = _37 | _36;
    assign _2427 = _328 & _1072;
    assign _2143 = ~ _2142;
    assign _2136 = _1217 & f_eng_push;
    assign _2144 = _2136 & _2143;
    assign _1186 = ~ _1185;
    assign _1182 = _1102 & _1181;
    assign _1187 = _1182 & _1186;
    assign _2424 = _1187 | _2144;
    assign _38 = _2424;
    assign _2425 = f_rx_push & _1070;
    assign _2426 = _2425 | _38;
    assign _2428 = _2426 | _2427;
    assign _2430 = _2428 | _2429;
    assign _2435 = _2430 ? _2252 : _2433;
    assign _2437 = _2345 ? _2250 : _2435;
    assign _39 = _2437;
    always @(posedge _395) begin
        if (_393)
            _2433 <= _2250;
        else
            _2433 <= _39;
    end
    assign _2441 = _1326[61:61];
    assign _2442 = f_entry_now & _2441;
    assign _2447 = _2442 ? _2252 : _2445;
    assign _43 = host_irq_ack;
    assign _2449 = _43 ? _2250 : _2447;
    assign _2451 = _2345 ? _2250 : _2449;
    assign _44 = _2451;
    always @(posedge _395) begin
        if (_393)
            _2445 <= _2250;
        else
            _2445 <= _44;
    end
    assign _2480 = f_policy == _2479;
    assign _2482 = _2480 ? _2252 : _2440;
    assign _2478 = f_policy == _3383;
    assign _2484 = _2478 ? _2252 : _2482;
    assign _2485 = f_viol_now ? _2484 : _2440;
    assign _2486 = _2114 ? _2440 : _2485;
    assign _2453 = _1220 == _2564;
    assign _2487 = _2453 ? _2486 : _2440;
    assign _2489 = _2345 ? _2250 : _2487;
    assign _45 = _2489;
    always @(posedge _395) begin
        if (_393)
            _2440 <= _2250;
        else
            _2440 <= _45;
    end
    assign _2504 = ~ _2503;
    assign _47 = host_tx_wm;
    assign _2497 = { gnd,
                     _47 };
    assign _2498 = _2497 < _329;
    assign _2499 = ~ _2498;
    assign _49 = host_tx_wm_en;
    assign _2500 = _49 & _2499;
    assign _2492 = 5'b00001;
    assign _2490 = 5'b00000;
    assign _51 = host_rx_wm;
    assign _2491 = _51 == _2490;
    assign _2493 = _2491 ? _2492 : _51;
    assign _2494 = { gnd,
                     _2493 };
    assign _2495 = _153 < _2494;
    assign _2496 = ~ _2495;
    assign _2501 = _2496 | _2500;
    assign _2505 = _2501 | _2504;
    assign _2506 = _2505 | _2440;
    assign _2507 = _2506 | _2445;
    assign _2609 = ~ f_host_cov_we;
    assign _2608 = ~ _2276;
    assign _2610 = _2608 & _2609;
    assign _2607 = 32'b00000000000000000000000000000000;
    assign _2601 = ~ f_sweeping;
    assign _2599 = ~ _2177;
    assign _2597 = ~ _2276;
    assign _54 = host_cov_we;
    assign _2596 = _54 & _2267;
    assign _2598 = _2596 & _2597;
    assign _2600 = _2598 & _2599;
    assign f_host_cov_we = _2600 & _2601;
    assign _2603 = _2276 | f_host_cov_we;
    assign _2590 = _71[11:0];
    assign _2587 = _2580 < _2577;
    assign _2588 = _2562 & _2587;
    assign _2589 = _2588 ? _2577 : _2580;
    assign _2591 = _2589 < _2590;
    assign _2592 = _2591 ? _2590 : _2589;
    assign _2593 = _2573 ? _2589 : _2592;
    assign _2579 = 12'b000000000000;
    assign _2540 = 12'b111111111111;
    assign _2537 = _2535[11:0];
    assign _2534 = 13'b0000000000000;
    assign _2531 = 10'b0000000000;
    assign _2532 = { _2531,
                     _2528 };
    assign _2533 = _2524 - _2532;
    always @* begin
        case (f_winner)
        0:
            _2508 <= _1621;
        1:
            _2508 <= _1799;
        2:
            _2508 <= _1938;
        default:
            _2508 <= _2077;
        endcase
    end
    assign _55 = _2508;
    always @(posedge _395) begin
        if (_393)
            _2528 <= _666;
        else
            _2528 <= _55;
    end
    assign _2529 = { _2531,
                     _2528 };
    assign _2514 = 13'b1111111111111;
    assign _2513 = _2511[12:0];
    assign _2509 = 16'b0001111111111111;
    assign _2512 = _2509 < _2511;
    assign _2515 = _2512 ? _2514 : _2513;
    assign _56 = _2515;
    always @(posedge _395) begin
        if (_393)
            _2524 <= _2534;
        else
            _2524 <= _56;
    end
    assign _2530 = _2524 < _2529;
    assign _2535 = _2530 ? _2534 : _2533;
    assign _2521 = 13'b0111111111111;
    assign _2536 = _2521 < _2535;
    assign _2539 = _2536 ? _2540 : _2537;
    assign _2516 = 16'b1111111111111111;
    assign _2517 = _2511 == _2516;
    assign _57 = _2517;
    always @(posedge _395) begin
        if (_393)
            _2520 <= _2250;
        else
            _2520 <= _57;
    end
    assign _2541 = _2520 ? _2540 : _2539;
    assign _58 = _2541;
    always @(posedge _395) begin
        if (_393)
            _2580 <= _2579;
        else
            _2580 <= _58;
    end
    assign _2544 = _2511[11:0];
    always @* begin
        case (f_winner)
        0:
            _2510 <= _1273;
        1:
            _2510 <= _1713;
        2:
            _2510 <= _1852;
        default:
            _2510 <= _1991;
        endcase
    end
    always @* begin
        case (_2510)
        0:
            _2511 <= f_clk0;
        1:
            _2511 <= _1279;
        2:
            _2511 <= _1282;
        default:
            _2511 <= _1282;
        endcase
    end
    assign _2542 = 16'b0000111111111111;
    assign _2543 = _2542 < _2511;
    assign _2546 = _2543 ? _2540 : _2544;
    assign _59 = _2546;
    always @(posedge _395) begin
        if (_393)
            _2577 <= _2579;
        else
            _2577 <= _59;
    end
    assign _2581 = _2577 < _2580;
    assign _2582 = _2562 & _2581;
    assign _2583 = _2582 ? _2577 : _2580;
    assign _2574 = _71[23:12];
    assign _2584 = _2574 < _2583;
    assign _2585 = _2584 ? _2574 : _2583;
    assign _2573 = _2557 == _429;
    assign _2586 = _2573 ? _2583 : _2585;
    assign _2569 = _2567[7:0];
    assign _2564 = 2'b10;
    assign _2563 = 2'b01;
    assign _2548 = _2182 == _2185;
    assign _2547 = _2174 & _2177;
    assign _2549 = _2547 & _2548;
    assign _60 = _2549;
    always @(posedge _395) begin
        if (_393)
            _2562 <= _2250;
        else
            _2562 <= _60;
    end
    assign _2565 = _2562 ? _2564 : _2563;
    assign _2559 = 7'b0000000;
    assign _2566 = { _2559,
                     _2565 };
    assign _2557 = _71[31:24];
    assign _2558 = { gnd,
                     _2557 };
    assign _2567 = _2558 + _2566;
    assign _2568 = _2567[8:8];
    assign _2571 = _2568 ? _1091 : _2569;
    assign _2594 = { _2571,
                     _2586,
                     _2593 };
    assign _62 = host_cov_wdata;
    assign _2595 = _2276 ? _2594 : _62;
    always @(posedge _395) begin
        if (_2603)
            _2604[_2556] <= _2595;
    end
    assign _63 = _2185;
    always @(posedge _395) begin
        if (_393)
            _2555 <= _429;
        else
            _2555 <= _63;
    end
    assign _2182 = { _2181,
                     f_winner };
    assign _64 = _2182;
    always @(posedge _395) begin
        if (_393)
            _2185 <= _429;
        else
            _2185 <= _64;
    end
    assign _66 = host_cov_addr;
    assign _2552 = _2177 ? _2185 : _66;
    assign _2550 = ~ _2177;
    assign _68 = host_cover_en;
    assign _2174 = _2114 & _68;
    assign _2551 = _2174 & _2550;
    assign _69 = _2551;
    always @(posedge _395) begin
        if (_393)
            _2177 <= _2250;
        else
            _2177 <= _69;
    end
    assign _70 = _2177;
    always @(posedge _395) begin
        if (_393)
            _2276 <= _2250;
        else
            _2276 <= _70;
    end
    assign _2556 = _2276 ? _2555 : _2552;
    assign _2605 = _2604[_2556];
    always @(posedge _395) begin
        if (_2610)
            _2611 <= _2605;
    end
    assign _71 = _2611;
    assign _2612 = ~ f_sweeping;
    assign _2613 = _2267 & _2612;
    assign _2615 = _2613 ? _71 : _2607;
    assign _3165 = _2620 == _2312;
    assign _3166 = _2617 & _3165;
    assign _3163 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _395) begin
        if (_393)
            _3167 <= _3163;
        else
            if (_3166)
                _3167 <= _92;
    end
    assign _3159 = _2620 == _2313;
    assign _3160 = _2617 & _3159;
    always @(posedge _395) begin
        if (_393)
            _3161 <= _3163;
        else
            if (_3160)
                _3161 <= _92;
    end
    assign _3153 = _2620 == _2314;
    assign _3154 = _2617 & _3153;
    always @(posedge _395) begin
        if (_393)
            _3155 <= _3163;
        else
            if (_3154)
                _3155 <= _92;
    end
    assign _3147 = _2620 == _669;
    assign _3148 = _2617 & _3147;
    always @(posedge _395) begin
        if (_393)
            _3149 <= _3163;
        else
            if (_3148)
                _3149 <= _92;
    end
    assign _3141 = _2620 == _2318;
    assign _3142 = _2617 & _3141;
    always @(posedge _395) begin
        if (_393)
            _3143 <= _3163;
        else
            if (_3142)
                _3143 <= _92;
    end
    assign _3135 = _2620 == _668;
    assign _3136 = _2617 & _3135;
    always @(posedge _395) begin
        if (_393)
            _3137 <= _3163;
        else
            if (_3136)
                _3137 <= _92;
    end
    assign _3129 = _2620 == _707;
    assign _3130 = _2617 & _3129;
    always @(posedge _395) begin
        if (_393)
            _3131 <= _3163;
        else
            if (_3130)
                _3131 <= _92;
    end
    assign _2622 = _2620 + _707;
    assign _2623 = _2617 ? _2622 : _2620;
    assign _74 = _2623;
    always @(posedge _395) begin
        if (_393)
            _2620 <= _666;
        else
            _2620 <= _74;
    end
    assign _3123 = _2620 == _666;
    assign _3124 = _2617 & _3123;
    assign _3090 = _2981 - _3086;
    assign _2631 = 29'b11111111111111111111111111111;
    assign _2630 = 29'b00000000000000000000000000000;
    assign _2633 = 29'b00000000000000000000000000001;
    assign _2634 = ts_hi_m1 + _2633;
    assign _2627 = ts_reg[2:0];
    assign _2629 = _2627 == _2312;
    assign _2635 = _2629 ? _2634 : ts_hi_m1;
    assign _75 = _2635;
    always @(posedge _395) begin
        if (_393)
            ts_hi_m1 <= _2631;
        else
            ts_hi_m1 <= _75;
    end
    assign _3088 = ts_reg[31:3];
    assign _2653 = _2640 + _707;
    assign _2649 = _2640 == _2312;
    assign _2650 = ~ _2649;
    assign _2647 = _1658[0:0];
    assign _2651 = _2647 & _2650;
    assign _2654 = _2651 ? _2653 : _2640;
    assign _2644 = _1658[0:0];
    assign _2645 = ~ _2644;
    assign _2642 = f_changed[0:0];
    assign _2641 = f_chg_now[0:0];
    assign _2643 = _2641 & _2642;
    assign _2646 = _2643 & _2645;
    assign _2656 = _2646 ? _707 : _2654;
    assign _2637 = _1220 == _2563;
    assign _2657 = _2637 ? _2656 : _2640;
    assign _76 = _2657;
    always @(posedge _395) begin
        if (_393)
            _2640 <= _666;
        else
            _2640 <= _76;
    end
    assign _3079 = _1658[0:0];
    assign _3081 = _3079 ? _2640 : _666;
    assign _2674 = _2661 + _707;
    assign _2670 = _2661 == _2312;
    assign _2671 = ~ _2670;
    assign _2668 = _1658[1:1];
    assign _2672 = _2668 & _2671;
    assign _2675 = _2672 ? _2674 : _2661;
    assign _2665 = _1658[1:1];
    assign _2666 = ~ _2665;
    assign _2663 = f_changed[1:1];
    assign _2662 = f_chg_now[1:1];
    assign _2664 = _2662 & _2663;
    assign _2667 = _2664 & _2666;
    assign _2677 = _2667 ? _707 : _2675;
    assign _2658 = _1220 == _2563;
    assign _2678 = _2658 ? _2677 : _2661;
    assign _77 = _2678;
    always @(posedge _395) begin
        if (_393)
            _2661 <= _666;
        else
            _2661 <= _77;
    end
    assign _3076 = _1658[1:1];
    assign _3078 = _3076 ? _2661 : _666;
    assign _3082 = _3038 ? _3081 : _3078;
    assign _2695 = _2682 + _707;
    assign _2691 = _2682 == _2312;
    assign _2692 = ~ _2691;
    assign _2689 = _1658[2:2];
    assign _2693 = _2689 & _2692;
    assign _2696 = _2693 ? _2695 : _2682;
    assign _2686 = _1658[2:2];
    assign _2687 = ~ _2686;
    assign _2684 = f_changed[2:2];
    assign _2683 = f_chg_now[2:2];
    assign _2685 = _2683 & _2684;
    assign _2688 = _2685 & _2687;
    assign _2698 = _2688 ? _707 : _2696;
    assign _2679 = _1220 == _2563;
    assign _2699 = _2679 ? _2698 : _2682;
    assign _78 = _2699;
    always @(posedge _395) begin
        if (_393)
            _2682 <= _666;
        else
            _2682 <= _78;
    end
    assign _3072 = _1658[2:2];
    assign _3074 = _3072 ? _2682 : _666;
    assign _2716 = _2703 + _707;
    assign _2712 = _2703 == _2312;
    assign _2713 = ~ _2712;
    assign _2710 = _1658[3:3];
    assign _2714 = _2710 & _2713;
    assign _2717 = _2714 ? _2716 : _2703;
    assign _2707 = _1658[3:3];
    assign _2708 = ~ _2707;
    assign _2705 = f_changed[3:3];
    assign _2704 = f_chg_now[3:3];
    assign _2706 = _2704 & _2705;
    assign _2709 = _2706 & _2708;
    assign _2719 = _2709 ? _707 : _2717;
    assign _2700 = _1220 == _2563;
    assign _2720 = _2700 ? _2719 : _2703;
    assign _79 = _2720;
    always @(posedge _395) begin
        if (_393)
            _2703 <= _666;
        else
            _2703 <= _79;
    end
    assign _3069 = _1658[3:3];
    assign _3071 = _3069 ? _2703 : _666;
    assign _3075 = _3041 ? _3074 : _3071;
    assign _3083 = _3040 ? _3082 : _3075;
    assign _2737 = _2724 + _707;
    assign _2733 = _2724 == _2312;
    assign _2734 = ~ _2733;
    assign _2731 = _1658[4:4];
    assign _2735 = _2731 & _2734;
    assign _2738 = _2735 ? _2737 : _2724;
    assign _2728 = _1658[4:4];
    assign _2729 = ~ _2728;
    assign _2726 = f_changed[4:4];
    assign _2725 = f_chg_now[4:4];
    assign _2727 = _2725 & _2726;
    assign _2730 = _2727 & _2729;
    assign _2740 = _2730 ? _707 : _2738;
    assign _2721 = _1220 == _2563;
    assign _2741 = _2721 ? _2740 : _2724;
    assign _80 = _2741;
    always @(posedge _395) begin
        if (_393)
            _2724 <= _666;
        else
            _2724 <= _80;
    end
    assign _3064 = _1658[4:4];
    assign _3066 = _3064 ? _2724 : _666;
    assign _2758 = _2745 + _707;
    assign _2754 = _2745 == _2312;
    assign _2755 = ~ _2754;
    assign _2752 = _1658[5:5];
    assign _2756 = _2752 & _2755;
    assign _2759 = _2756 ? _2758 : _2745;
    assign _2749 = _1658[5:5];
    assign _2750 = ~ _2749;
    assign _2747 = f_changed[5:5];
    assign _2746 = f_chg_now[5:5];
    assign _2748 = _2746 & _2747;
    assign _2751 = _2748 & _2750;
    assign _2761 = _2751 ? _707 : _2759;
    assign _2742 = _1220 == _2563;
    assign _2762 = _2742 ? _2761 : _2745;
    assign _81 = _2762;
    always @(posedge _395) begin
        if (_393)
            _2745 <= _666;
        else
            _2745 <= _81;
    end
    assign _3061 = _1658[5:5];
    assign _3063 = _3061 ? _2745 : _666;
    assign _3067 = _3045 ? _3066 : _3063;
    assign _2779 = _2766 + _707;
    assign _2775 = _2766 == _2312;
    assign _2776 = ~ _2775;
    assign _2773 = _1658[6:6];
    assign _2777 = _2773 & _2776;
    assign _2780 = _2777 ? _2779 : _2766;
    assign _2770 = _1658[6:6];
    assign _2771 = ~ _2770;
    assign _2768 = f_changed[6:6];
    assign _2767 = f_chg_now[6:6];
    assign _2769 = _2767 & _2768;
    assign _2772 = _2769 & _2771;
    assign _2782 = _2772 ? _707 : _2780;
    assign _2763 = _1220 == _2563;
    assign _2783 = _2763 ? _2782 : _2766;
    assign _82 = _2783;
    always @(posedge _395) begin
        if (_393)
            _2766 <= _666;
        else
            _2766 <= _82;
    end
    assign _3057 = _1658[6:6];
    assign _3059 = _3057 ? _2766 : _666;
    assign _2800 = _2787 + _707;
    assign _2796 = _2787 == _2312;
    assign _2797 = ~ _2796;
    assign _2794 = _1658[7:7];
    assign _2798 = _2794 & _2797;
    assign _2801 = _2798 ? _2800 : _2787;
    assign _2791 = _1658[7:7];
    assign _2792 = ~ _2791;
    assign _2789 = f_changed[7:7];
    assign _2788 = f_chg_now[7:7];
    assign _2790 = _2788 & _2789;
    assign _2793 = _2790 & _2792;
    assign _2803 = _2793 ? _707 : _2801;
    assign _2784 = _1220 == _2563;
    assign _2804 = _2784 ? _2803 : _2787;
    assign _83 = _2804;
    always @(posedge _395) begin
        if (_393)
            _2787 <= _666;
        else
            _2787 <= _83;
    end
    assign _3054 = _1658[7:7];
    assign _3056 = _3054 ? _2787 : _666;
    assign _3060 = _3048 ? _3059 : _3056;
    assign _3068 = _3047 ? _3067 : _3060;
    assign _3084 = _3044 ? _3083 : _3068;
    assign _3049 = _1687[7:7];
    assign _3048 = _1687[6:6];
    assign _3050 = _3048 | _3049;
    assign _3046 = _1687[5:5];
    assign _3045 = _1687[4:4];
    assign _3047 = _3045 | _3046;
    assign _3051 = _3047 | _3050;
    assign _3042 = _1687[3:3];
    assign _3041 = _1687[2:2];
    assign _3043 = _3041 | _3042;
    assign _3039 = _1687[1:1];
    assign _3038 = _1687[0:0];
    assign _3040 = _3038 | _3039;
    assign _3044 = _3040 | _3043;
    assign _3052 = _3044 | _3051;
    assign _3085 = _3052 ? _3084 : _666;
    assign _2822 = _2809 + _707;
    assign _2818 = _2809 == _2312;
    assign _2819 = ~ _2818;
    assign _2816 = f_changed[0:0];
    assign _2820 = _2816 & _2819;
    assign _2823 = _2820 ? _2822 : _2809;
    assign _2813 = f_changed[0:0];
    assign _2814 = ~ _2813;
    assign _2812 = f_chg_now[0:0];
    assign _2815 = _2812 & _2814;
    assign _2825 = _2815 ? _707 : _2823;
    assign _2806 = _1220 == _2564;
    assign _2811 = _2806 ? _666 : _2809;
    assign _2805 = _1220 == _2563;
    assign _2826 = _2805 ? _2825 : _2811;
    assign _84 = _2826;
    always @(posedge _395) begin
        if (_393)
            _2809 <= _666;
        else
            _2809 <= _84;
    end
    assign _3027 = f_watch[0:0];
    assign _3026 = f_changed[0:0];
    assign _3028 = _3026 & _3027;
    assign _3030 = _3028 ? _2809 : _666;
    assign _2844 = _2831 + _707;
    assign _2840 = _2831 == _2312;
    assign _2841 = ~ _2840;
    assign _2838 = f_changed[1:1];
    assign _2842 = _2838 & _2841;
    assign _2845 = _2842 ? _2844 : _2831;
    assign _2835 = f_changed[1:1];
    assign _2836 = ~ _2835;
    assign _2834 = f_chg_now[1:1];
    assign _2837 = _2834 & _2836;
    assign _2847 = _2837 ? _707 : _2845;
    assign _2828 = _1220 == _2564;
    assign _2833 = _2828 ? _666 : _2831;
    assign _2827 = _1220 == _2563;
    assign _2848 = _2827 ? _2847 : _2833;
    assign _85 = _2848;
    always @(posedge _395) begin
        if (_393)
            _2831 <= _666;
        else
            _2831 <= _85;
    end
    assign _3022 = f_watch[1:1];
    assign _3021 = f_changed[1:1];
    assign _3023 = _3021 & _3022;
    assign _3025 = _3023 ? _2831 : _666;
    assign _3031 = _3025 < _3030;
    assign _3032 = _3031 ? _3030 : _3025;
    assign _2866 = _2853 + _707;
    assign _2862 = _2853 == _2312;
    assign _2863 = ~ _2862;
    assign _2860 = f_changed[2:2];
    assign _2864 = _2860 & _2863;
    assign _2867 = _2864 ? _2866 : _2853;
    assign _2857 = f_changed[2:2];
    assign _2858 = ~ _2857;
    assign _2856 = f_chg_now[2:2];
    assign _2859 = _2856 & _2858;
    assign _2869 = _2859 ? _707 : _2867;
    assign _2850 = _1220 == _2564;
    assign _2855 = _2850 ? _666 : _2853;
    assign _2849 = _1220 == _2563;
    assign _2870 = _2849 ? _2869 : _2855;
    assign _86 = _2870;
    always @(posedge _395) begin
        if (_393)
            _2853 <= _666;
        else
            _2853 <= _86;
    end
    assign _3015 = f_watch[2:2];
    assign _3014 = f_changed[2:2];
    assign _3016 = _3014 & _3015;
    assign _3018 = _3016 ? _2853 : _666;
    assign _2888 = _2875 + _707;
    assign _2884 = _2875 == _2312;
    assign _2885 = ~ _2884;
    assign _2882 = f_changed[3:3];
    assign _2886 = _2882 & _2885;
    assign _2889 = _2886 ? _2888 : _2875;
    assign _2879 = f_changed[3:3];
    assign _2880 = ~ _2879;
    assign _2878 = f_chg_now[3:3];
    assign _2881 = _2878 & _2880;
    assign _2891 = _2881 ? _707 : _2889;
    assign _2872 = _1220 == _2564;
    assign _2877 = _2872 ? _666 : _2875;
    assign _2871 = _1220 == _2563;
    assign _2892 = _2871 ? _2891 : _2877;
    assign _87 = _2892;
    always @(posedge _395) begin
        if (_393)
            _2875 <= _666;
        else
            _2875 <= _87;
    end
    assign _3010 = f_watch[3:3];
    assign _3009 = f_changed[3:3];
    assign _3011 = _3009 & _3010;
    assign _3013 = _3011 ? _2875 : _666;
    assign _3019 = _3013 < _3018;
    assign _3020 = _3019 ? _3018 : _3013;
    assign _3033 = _3020 < _3032;
    assign _3034 = _3033 ? _3032 : _3020;
    assign _2910 = _2897 + _707;
    assign _2906 = _2897 == _2312;
    assign _2907 = ~ _2906;
    assign _2904 = f_changed[4:4];
    assign _2908 = _2904 & _2907;
    assign _2911 = _2908 ? _2910 : _2897;
    assign _2901 = f_changed[4:4];
    assign _2902 = ~ _2901;
    assign _2900 = f_chg_now[4:4];
    assign _2903 = _2900 & _2902;
    assign _2913 = _2903 ? _707 : _2911;
    assign _2894 = _1220 == _2564;
    assign _2899 = _2894 ? _666 : _2897;
    assign _2893 = _1220 == _2563;
    assign _2914 = _2893 ? _2913 : _2899;
    assign _88 = _2914;
    always @(posedge _395) begin
        if (_393)
            _2897 <= _666;
        else
            _2897 <= _88;
    end
    assign _3001 = f_watch[4:4];
    assign _3000 = f_changed[4:4];
    assign _3002 = _3000 & _3001;
    assign _3004 = _3002 ? _2897 : _666;
    assign _2932 = _2919 + _707;
    assign _2928 = _2919 == _2312;
    assign _2929 = ~ _2928;
    assign _2926 = f_changed[5:5];
    assign _2930 = _2926 & _2929;
    assign _2933 = _2930 ? _2932 : _2919;
    assign _2923 = f_changed[5:5];
    assign _2924 = ~ _2923;
    assign _2922 = f_chg_now[5:5];
    assign _2925 = _2922 & _2924;
    assign _2935 = _2925 ? _707 : _2933;
    assign _2916 = _1220 == _2564;
    assign _2921 = _2916 ? _666 : _2919;
    assign _2915 = _1220 == _2563;
    assign _2936 = _2915 ? _2935 : _2921;
    assign _89 = _2936;
    always @(posedge _395) begin
        if (_393)
            _2919 <= _666;
        else
            _2919 <= _89;
    end
    assign _2996 = f_watch[5:5];
    assign _2995 = f_changed[5:5];
    assign _2997 = _2995 & _2996;
    assign _2999 = _2997 ? _2919 : _666;
    assign _3005 = _2999 < _3004;
    assign _3006 = _3005 ? _3004 : _2999;
    assign _2954 = _2941 + _707;
    assign _2950 = _2941 == _2312;
    assign _2951 = ~ _2950;
    assign _2948 = f_changed[6:6];
    assign _2952 = _2948 & _2951;
    assign _2955 = _2952 ? _2954 : _2941;
    assign _2945 = f_changed[6:6];
    assign _2946 = ~ _2945;
    assign _2944 = f_chg_now[6:6];
    assign _2947 = _2944 & _2946;
    assign _2957 = _2947 ? _707 : _2955;
    assign _2938 = _1220 == _2564;
    assign _2943 = _2938 ? _666 : _2941;
    assign _2937 = _1220 == _2563;
    assign _2958 = _2937 ? _2957 : _2943;
    assign _90 = _2958;
    always @(posedge _395) begin
        if (_393)
            _2941 <= _666;
        else
            _2941 <= _90;
    end
    assign _2989 = f_watch[6:6];
    assign _2988 = f_changed[6:6];
    assign _2990 = _2988 & _2989;
    assign _2992 = _2990 ? _2941 : _666;
    assign _2976 = _2963 + _707;
    assign _2972 = _2963 == _2312;
    assign _2973 = ~ _2972;
    assign _2970 = f_changed[7:7];
    assign _2974 = _2970 & _2973;
    assign _2977 = _2974 ? _2976 : _2963;
    assign _2967 = f_changed[7:7];
    assign _2968 = ~ _2967;
    assign _2966 = f_chg_now[7:7];
    assign _2969 = _2966 & _2968;
    assign _2979 = _2969 ? _707 : _2977;
    assign _2960 = _1220 == _2564;
    assign _2965 = _2960 ? _666 : _2963;
    assign _2959 = _1220 == _2563;
    assign _2980 = _2959 ? _2979 : _2965;
    assign _91 = _2980;
    always @(posedge _395) begin
        if (_393)
            _2963 <= _666;
        else
            _2963 <= _91;
    end
    assign _2984 = f_watch[7:7];
    assign _2983 = f_changed[7:7];
    assign _2985 = _2983 & _2984;
    assign _2987 = _2985 ? _2963 : _666;
    assign _2993 = _2987 < _2992;
    assign _2994 = _2993 ? _2992 : _2987;
    assign _3007 = _2994 < _3006;
    assign _3008 = _3007 ? _3006 : _2994;
    assign _3035 = _3008 < _3034;
    assign _3036 = _3035 ? _3034 : _3008;
    assign _3037 = f_unexp_now ? _3036 : _666;
    assign _3086 = f_amb_now ? _3085 : _3037;
    assign _2981 = ts_reg[2:0];
    assign _3087 = _2981 < _3086;
    assign _3089 = _3087 ? ts_hi_m1 : _3088;
    assign _3091 = { _3089,
                     _3090 };
    assign _3095 = { _3091,
                     _2181,
                     _3094,
                     _1248 };
    always @(posedge _395) begin
        if (_393)
            _3098 <= _3163;
        else
            _3098 <= _3095;
    end
    assign _92 = _3098;
    always @(posedge _395) begin
        if (_393)
            _3125 <= _3163;
        else
            if (_3124)
                _3125 <= _92;
    end
    assign _3118 = _3116 + _707;
    assign _2502 = 4'b0000;
    assign _3107 = 4'b0001;
    assign _3108 = _94 + _3107;
    assign _3106 = _94 - _3107;
    assign _3109 = _2617 ? _3108 : _3106;
    assign _2159 = 4'b1000;
    assign _2160 = _94 == _2159;
    assign _2616 = ~ _2160;
    always @(posedge _395) begin
        if (_393)
            _3101 <= _2250;
        else
            _3101 <= f_viol_now;
    end
    assign _93 = _3101;
    assign _2617 = _93 & _2616;
    assign _3104 = _2617 ^ _3103;
    assign _3110 = _3104 ? _3109 : _94;
    always @(posedge _395) begin
        if (_393)
            _3113 <= _2502;
        else
            _3113 <= _3110;
    end
    assign _94 = _3113;
    assign _2503 = _94 == _2502;
    assign _3102 = ~ _2503;
    assign _96 = host_vlog_pop;
    assign _3103 = _96 & _3102;
    assign _3119 = _3103 ? _3118 : _3116;
    assign _97 = _3119;
    always @(posedge _395) begin
        if (_393)
            _3116 <= _666;
        else
            _3116 <= _97;
    end
    always @* begin
        case (_3116)
        0:
            _3168 <= _3125;
        1:
            _3168 <= _3131;
        2:
            _3168 <= _3137;
        3:
            _3168 <= _3143;
        4:
            _3168 <= _3149;
        5:
            _3168 <= _3155;
        6:
            _3168 <= _3161;
        default:
            _3168 <= _3167;
        endcase
    end
    assign _3375 = 5'b11111;
    assign _3376 = _3175 == _3375;
    assign _3377 = _3172 & _3376;
    always @(posedge _395) begin
        if (_393)
            _3378 <= _429;
        else
            if (_3377)
                _3378 <= _269;
    end
    assign _3369 = 5'b11110;
    assign _3370 = _3175 == _3369;
    assign _3371 = _3172 & _3370;
    always @(posedge _395) begin
        if (_393)
            _3372 <= _429;
        else
            if (_3371)
                _3372 <= _269;
    end
    assign _3363 = 5'b11101;
    assign _3364 = _3175 == _3363;
    assign _3365 = _3172 & _3364;
    always @(posedge _395) begin
        if (_393)
            _3366 <= _429;
        else
            if (_3365)
                _3366 <= _269;
    end
    assign _3357 = 5'b11100;
    assign _3358 = _3175 == _3357;
    assign _3359 = _3172 & _3358;
    always @(posedge _395) begin
        if (_393)
            _3360 <= _429;
        else
            if (_3359)
                _3360 <= _269;
    end
    assign _3351 = 5'b11011;
    assign _3352 = _3175 == _3351;
    assign _3353 = _3172 & _3352;
    always @(posedge _395) begin
        if (_393)
            _3354 <= _429;
        else
            if (_3353)
                _3354 <= _269;
    end
    assign _3345 = 5'b11010;
    assign _3346 = _3175 == _3345;
    assign _3347 = _3172 & _3346;
    always @(posedge _395) begin
        if (_393)
            _3348 <= _429;
        else
            if (_3347)
                _3348 <= _269;
    end
    assign _3339 = 5'b11001;
    assign _3340 = _3175 == _3339;
    assign _3341 = _3172 & _3340;
    always @(posedge _395) begin
        if (_393)
            _3342 <= _429;
        else
            if (_3341)
                _3342 <= _269;
    end
    assign _3333 = 5'b11000;
    assign _3334 = _3175 == _3333;
    assign _3335 = _3172 & _3334;
    always @(posedge _395) begin
        if (_393)
            _3336 <= _429;
        else
            if (_3335)
                _3336 <= _269;
    end
    assign _3327 = 5'b10111;
    assign _3328 = _3175 == _3327;
    assign _3329 = _3172 & _3328;
    always @(posedge _395) begin
        if (_393)
            _3330 <= _429;
        else
            if (_3329)
                _3330 <= _269;
    end
    assign _3321 = 5'b10110;
    assign _3322 = _3175 == _3321;
    assign _3323 = _3172 & _3322;
    always @(posedge _395) begin
        if (_393)
            _3324 <= _429;
        else
            if (_3323)
                _3324 <= _269;
    end
    assign _3315 = 5'b10101;
    assign _3316 = _3175 == _3315;
    assign _3317 = _3172 & _3316;
    always @(posedge _395) begin
        if (_393)
            _3318 <= _429;
        else
            if (_3317)
                _3318 <= _269;
    end
    assign _3309 = 5'b10100;
    assign _3310 = _3175 == _3309;
    assign _3311 = _3172 & _3310;
    always @(posedge _395) begin
        if (_393)
            _3312 <= _429;
        else
            if (_3311)
                _3312 <= _269;
    end
    assign _3303 = 5'b10011;
    assign _3304 = _3175 == _3303;
    assign _3305 = _3172 & _3304;
    always @(posedge _395) begin
        if (_393)
            _3306 <= _429;
        else
            if (_3305)
                _3306 <= _269;
    end
    assign _3297 = 5'b10010;
    assign _3298 = _3175 == _3297;
    assign _3299 = _3172 & _3298;
    always @(posedge _395) begin
        if (_393)
            _3300 <= _429;
        else
            if (_3299)
                _3300 <= _269;
    end
    assign _3291 = 5'b10001;
    assign _3292 = _3175 == _3291;
    assign _3293 = _3172 & _3292;
    always @(posedge _395) begin
        if (_393)
            _3294 <= _429;
        else
            if (_3293)
                _3294 <= _269;
    end
    assign _3285 = 5'b10000;
    assign _3286 = _3175 == _3285;
    assign _3287 = _3172 & _3286;
    always @(posedge _395) begin
        if (_393)
            _3288 <= _429;
        else
            if (_3287)
                _3288 <= _269;
    end
    assign _3279 = 5'b01111;
    assign _3280 = _3175 == _3279;
    assign _3281 = _3172 & _3280;
    always @(posedge _395) begin
        if (_393)
            _3282 <= _429;
        else
            if (_3281)
                _3282 <= _269;
    end
    assign _3273 = 5'b01110;
    assign _3274 = _3175 == _3273;
    assign _3275 = _3172 & _3274;
    always @(posedge _395) begin
        if (_393)
            _3276 <= _429;
        else
            if (_3275)
                _3276 <= _269;
    end
    assign _3267 = 5'b01101;
    assign _3268 = _3175 == _3267;
    assign _3269 = _3172 & _3268;
    always @(posedge _395) begin
        if (_393)
            _3270 <= _429;
        else
            if (_3269)
                _3270 <= _269;
    end
    assign _3261 = 5'b01100;
    assign _3262 = _3175 == _3261;
    assign _3263 = _3172 & _3262;
    always @(posedge _395) begin
        if (_393)
            _3264 <= _429;
        else
            if (_3263)
                _3264 <= _269;
    end
    assign _3255 = 5'b01011;
    assign _3256 = _3175 == _3255;
    assign _3257 = _3172 & _3256;
    always @(posedge _395) begin
        if (_393)
            _3258 <= _429;
        else
            if (_3257)
                _3258 <= _269;
    end
    assign _3249 = 5'b01010;
    assign _3250 = _3175 == _3249;
    assign _3251 = _3172 & _3250;
    always @(posedge _395) begin
        if (_393)
            _3252 <= _429;
        else
            if (_3251)
                _3252 <= _269;
    end
    assign _3243 = 5'b01001;
    assign _3244 = _3175 == _3243;
    assign _3245 = _3172 & _3244;
    always @(posedge _395) begin
        if (_393)
            _3246 <= _429;
        else
            if (_3245)
                _3246 <= _269;
    end
    assign _3237 = 5'b01000;
    assign _3238 = _3175 == _3237;
    assign _3239 = _3172 & _3238;
    always @(posedge _395) begin
        if (_393)
            _3240 <= _429;
        else
            if (_3239)
                _3240 <= _269;
    end
    assign _3231 = 5'b00111;
    assign _3232 = _3175 == _3231;
    assign _3233 = _3172 & _3232;
    always @(posedge _395) begin
        if (_393)
            _3234 <= _429;
        else
            if (_3233)
                _3234 <= _269;
    end
    assign _3225 = 5'b00110;
    assign _3226 = _3175 == _3225;
    assign _3227 = _3172 & _3226;
    always @(posedge _395) begin
        if (_393)
            _3228 <= _429;
        else
            if (_3227)
                _3228 <= _269;
    end
    assign _3219 = 5'b00101;
    assign _3220 = _3175 == _3219;
    assign _3221 = _3172 & _3220;
    always @(posedge _395) begin
        if (_393)
            _3222 <= _429;
        else
            if (_3221)
                _3222 <= _269;
    end
    assign _3213 = 5'b00100;
    assign _3214 = _3175 == _3213;
    assign _3215 = _3172 & _3214;
    always @(posedge _395) begin
        if (_393)
            _3216 <= _429;
        else
            if (_3215)
                _3216 <= _269;
    end
    assign _3207 = 5'b00011;
    assign _3208 = _3175 == _3207;
    assign _3209 = _3172 & _3208;
    always @(posedge _395) begin
        if (_393)
            _3210 <= _429;
        else
            if (_3209)
                _3210 <= _269;
    end
    assign _3201 = 5'b00010;
    assign _3202 = _3175 == _3201;
    assign _3203 = _3172 & _3202;
    always @(posedge _395) begin
        if (_393)
            _3204 <= _429;
        else
            if (_3203)
                _3204 <= _269;
    end
    assign _3196 = _3175 == _2492;
    assign _3197 = _3172 & _3196;
    always @(posedge _395) begin
        if (_393)
            _3198 <= _429;
        else
            if (_3197)
                _3198 <= _269;
    end
    assign _3177 = _3175 + _2492;
    assign _3178 = _3172 ? _3177 : _3175;
    assign _100 = _3178;
    always @(posedge _395) begin
        if (_393)
            _3175 <= _2490;
        else
            _3175 <= _100;
    end
    assign _3190 = _3175 == _2490;
    assign _3191 = _3172 & _3190;
    always @(posedge _395) begin
        if (_393)
            _3192 <= _429;
        else
            if (_3191)
                _3192 <= _269;
    end
    assign _3185 = _3183 + _2492;
    assign _3186 = _3180 ? _3185 : _3183;
    assign _101 = _3186;
    always @(posedge _395) begin
        if (_393)
            _3183 <= _2490;
        else
            _3183 <= _101;
    end
    always @* begin
        case (_3183)
        0:
            _3379 <= _3192;
        1:
            _3379 <= _3198;
        2:
            _3379 <= _3204;
        3:
            _3379 <= _3210;
        4:
            _3379 <= _3216;
        5:
            _3379 <= _3222;
        6:
            _3379 <= _3228;
        7:
            _3379 <= _3234;
        8:
            _3379 <= _3240;
        9:
            _3379 <= _3246;
        10:
            _3379 <= _3252;
        11:
            _3379 <= _3258;
        12:
            _3379 <= _3264;
        13:
            _3379 <= _3270;
        14:
            _3379 <= _3276;
        15:
            _3379 <= _3282;
        16:
            _3379 <= _3288;
        17:
            _3379 <= _3294;
        18:
            _3379 <= _3300;
        19:
            _3379 <= _3306;
        20:
            _3379 <= _3312;
        21:
            _3379 <= _3318;
        22:
            _3379 <= _3324;
        23:
            _3379 <= _3330;
        24:
            _3379 <= _3336;
        25:
            _3379 <= _3342;
        26:
            _3379 <= _3348;
        27:
            _3379 <= _3354;
        28:
            _3379 <= _3360;
        29:
            _3379 <= _3366;
        30:
            _3379 <= _3372;
        default:
            _3379 <= _3378;
        endcase
    end
    assign _3380 = 32'b00000000000000000000000000000001;
    assign _3381 = ts_reg + _3380;
    assign _105 = _3381;
    always @(posedge _395) begin
        if (_393)
            ts_reg <= _2607;
        else
            ts_reg <= _105;
    end
    assign _3383 = 2'b00;
    assign _3092 = { _2467,
                     f_unexp_now };
    assign _3094 = f_amb_now ? _3383 : _3092;
    always @(posedge _395) begin
        if (_393)
            _3384 <= _3383;
        else
            _3384 <= _3094;
    end
    always @(posedge _395) begin
        if (_393)
            _3387 <= _2250;
        else
            _3387 <= f_viol_now;
    end
    always @(posedge _395) begin
        if (_393)
            _3390 <= _3383;
        else
            _3390 <= f_winner;
    end
    always @(posedge _395) begin
        if (_393)
            _3393 <= _2250;
        else
            _3393 <= _2114;
    end
    assign _3394 = _1326[60:60];
    assign _3395 = f_in_eval & _3394;
    assign _3396 = ~ _2267;
    assign _3537 = _118 & _3536;
    assign _3538 = ~ _3537;
    assign _3418 = _1326[23:16];
    assign _3416 = _1681[86:79];
    assign _3415 = _1675[86:79];
    assign _3414 = _1669[86:79];
    assign _3413 = _1244[86:79];
    always @* begin
        case (f_winner)
        0:
            _3417 <= _3413;
        1:
            _3417 <= _3414;
        2:
            _3417 <= _3415;
        default:
            _3417 <= _3416;
        endcase
    end
    assign _3419 = f_entry_now ? _3418 : _3417;
    assign _3420 = _3419 & _3410;
    assign _3411 = ~ _3410;
    assign _3412 = f_poe & _3411;
    assign _3421 = _3412 | _3420;
    assign _3455 = _3421 | _3454;
    assign _3456 = _3400 ? _3455 : f_poe;
    assign _3458 = _402 ? _429 : _3456;
    assign _3460 = _2345 ? _429 : _3458;
    assign _115 = _3460;
    always @(posedge _395) begin
        if (_393)
            f_poe <= _429;
        else
            f_poe <= _115;
    end
    assign _3539 = f_poe & _3538;
    assign _118 = host_open_drain;
    assign _5578 = ~ _118;
    assign _3534 = f_lane1_out & _3528;
    assign _3533 = ~ f_lane1_out;
    assign _3531 = ~ f_lane0_out;
    assign _3532 = _3531 & _3528;
    assign _3530 = f_lane0_out & _3528;
    assign _3529 = ~ f_lane0_out;
    assign _3528 = f_pout[0:0];
    assign _3527 = _412[2:0];
    always @* begin
        case (_3527)
        0:
            _3535 <= _3528;
        1:
            _3535 <= f_lane0_out;
        2:
            _3535 <= _3529;
        3:
            _3535 <= _3530;
        4:
            _3535 <= _3532;
        5:
            _3535 <= f_lane1_out;
        6:
            _3535 <= _3533;
        default:
            _3535 <= _3534;
        endcase
    end
    assign _3525 = f_lane1_out & _3519;
    assign _3524 = ~ f_lane1_out;
    assign _3522 = ~ f_lane0_out;
    assign _3523 = _3522 & _3519;
    assign _3521 = f_lane0_out & _3519;
    assign _3520 = ~ f_lane0_out;
    assign _3519 = f_pout[1:1];
    assign _3518 = _412[5:3];
    always @* begin
        case (_3518)
        0:
            _3526 <= _3519;
        1:
            _3526 <= f_lane0_out;
        2:
            _3526 <= _3520;
        3:
            _3526 <= _3521;
        4:
            _3526 <= _3523;
        5:
            _3526 <= f_lane1_out;
        6:
            _3526 <= _3524;
        default:
            _3526 <= _3525;
        endcase
    end
    assign _3516 = f_lane1_out & _3510;
    assign _3515 = ~ f_lane1_out;
    assign _3513 = ~ f_lane0_out;
    assign _3514 = _3513 & _3510;
    assign _3512 = f_lane0_out & _3510;
    assign _3511 = ~ f_lane0_out;
    assign _3510 = f_pout[2:2];
    assign _3509 = _412[8:6];
    always @* begin
        case (_3509)
        0:
            _3517 <= _3510;
        1:
            _3517 <= f_lane0_out;
        2:
            _3517 <= _3511;
        3:
            _3517 <= _3512;
        4:
            _3517 <= _3514;
        5:
            _3517 <= f_lane1_out;
        6:
            _3517 <= _3515;
        default:
            _3517 <= _3516;
        endcase
    end
    assign _3507 = f_lane1_out & _3501;
    assign _3506 = ~ f_lane1_out;
    assign _3504 = ~ f_lane0_out;
    assign _3505 = _3504 & _3501;
    assign _3503 = f_lane0_out & _3501;
    assign _3502 = ~ f_lane0_out;
    assign _3501 = f_pout[3:3];
    assign _3500 = _412[11:9];
    always @* begin
        case (_3500)
        0:
            _3508 <= _3501;
        1:
            _3508 <= f_lane0_out;
        2:
            _3508 <= _3502;
        3:
            _3508 <= _3503;
        4:
            _3508 <= _3505;
        5:
            _3508 <= f_lane1_out;
        6:
            _3508 <= _3506;
        default:
            _3508 <= _3507;
        endcase
    end
    assign _3498 = f_lane1_out & _3492;
    assign _3497 = ~ f_lane1_out;
    assign _3495 = ~ f_lane0_out;
    assign _3496 = _3495 & _3492;
    assign _3494 = f_lane0_out & _3492;
    assign _3493 = ~ f_lane0_out;
    assign _3492 = f_pout[4:4];
    assign _3491 = _412[14:12];
    always @* begin
        case (_3491)
        0:
            _3499 <= _3492;
        1:
            _3499 <= f_lane0_out;
        2:
            _3499 <= _3493;
        3:
            _3499 <= _3494;
        4:
            _3499 <= _3496;
        5:
            _3499 <= f_lane1_out;
        6:
            _3499 <= _3497;
        default:
            _3499 <= _3498;
        endcase
    end
    assign _3489 = f_lane1_out & _3483;
    assign _3488 = ~ f_lane1_out;
    assign _3486 = ~ f_lane0_out;
    assign _3487 = _3486 & _3483;
    assign _3485 = f_lane0_out & _3483;
    assign _3484 = ~ f_lane0_out;
    assign _3483 = f_pout[5:5];
    assign _3482 = _412[17:15];
    always @* begin
        case (_3482)
        0:
            _3490 <= _3483;
        1:
            _3490 <= f_lane0_out;
        2:
            _3490 <= _3484;
        3:
            _3490 <= _3485;
        4:
            _3490 <= _3487;
        5:
            _3490 <= f_lane1_out;
        6:
            _3490 <= _3488;
        default:
            _3490 <= _3489;
        endcase
    end
    assign _3480 = f_lane1_out & _3474;
    assign _3479 = ~ f_lane1_out;
    assign _3477 = ~ f_lane0_out;
    assign _3478 = _3477 & _3474;
    assign _3476 = f_lane0_out & _3474;
    assign _3475 = ~ f_lane0_out;
    assign _3474 = f_pout[6:6];
    assign _3473 = _412[20:18];
    always @* begin
        case (_3473)
        0:
            _3481 <= _3474;
        1:
            _3481 <= f_lane0_out;
        2:
            _3481 <= _3475;
        3:
            _3481 <= _3476;
        4:
            _3481 <= _3478;
        5:
            _3481 <= f_lane1_out;
        6:
            _3481 <= _3479;
        default:
            _3481 <= _3480;
        endcase
    end
    assign _3471 = f_lane1_out & _3465;
    assign _3470 = ~ f_lane1_out;
    assign _3468 = ~ f_lane0_out;
    assign _3469 = _3468 & _3465;
    assign _3467 = f_lane0_out & _3465;
    assign _3466 = ~ f_lane0_out;
    assign _5570 = { _5568,
                     _5567 };
    assign _5567 = _1578[0:0];
    assign _5568 = { _5567,
                     _5567 };
    assign _5569 = { _5568,
                     _5568 };
    assign _5571 = { _5569,
                     _5570 };
    assign _5572 = { _5571,
                     _5567 };
    assign _5573 = _5572 & _3454;
    assign _3452 = _3448 & _3446;
    assign _3451 = _3448 & _3444;
    assign _3450 = _3448 & _3441;
    assign _3448 = ~ _3435;
    assign _3449 = _3448 & _3438;
    assign _3446 = _3443 & _3440;
    assign _3447 = _3435 & _3446;
    assign _3443 = ~ _3436;
    assign _3444 = _3443 & _3437;
    assign _3445 = _3435 & _3444;
    assign _3440 = ~ _3437;
    assign _3441 = _3436 & _3440;
    assign _3442 = _3435 & _3441;
    assign _3437 = _3434[0:0];
    assign _3436 = _3434[1:1];
    assign _3438 = _3436 & _3437;
    assign _3435 = _3434[2:2];
    assign _3439 = _3435 & _3438;
    assign _3453 = { _3439,
                     _3442,
                     _3445,
                     _3447,
                     _3449,
                     _3450,
                     _3451,
                     _3452 };
    assign _3422 = ~ f_entry_now;
    assign _3428 = _3422 & _3427;
    assign _3454 = _3428 ? _3453 : _429;
    assign _5565 = ~ _3454;
    assign _5561 = _1326[15:8];
    assign _5559 = _1681[78:71];
    assign _5558 = _1675[78:71];
    assign _5557 = _1669[78:71];
    assign _5556 = _1244[78:71];
    always @* begin
        case (f_winner)
        0:
            _5560 <= _5556;
        1:
            _5560 <= _5557;
        2:
            _5560 <= _5558;
        default:
            _5560 <= _5559;
        endcase
    end
    assign _5562 = f_entry_now ? _5561 : _5560;
    assign _5563 = _5562 & _3410;
    assign _3409 = _1326[7:0];
    assign _3407 = _1681[70:63];
    assign _3406 = _1675[70:63];
    assign _3405 = _1669[70:63];
    assign _3404 = _1244[70:63];
    always @* begin
        case (f_winner)
        0:
            _3408 <= _3404;
        1:
            _3408 <= _3405;
        2:
            _3408 <= _3406;
        default:
            _3408 <= _3407;
        endcase
    end
    assign _3410 = f_entry_now ? _3409 : _3408;
    assign _5554 = ~ _3410;
    assign _5555 = f_pout & _5554;
    assign _5564 = _5555 | _5563;
    assign _5566 = _5564 & _5565;
    assign _5574 = _5566 | _5573;
    assign _3398 = _1610 == _3383;
    assign _3399 = _3398 | _1612;
    assign _3400 = f_act_en & _3399;
    assign _5575 = _3400 ? _5574 : f_pout;
    assign _2288 = { gnd,
                     _178 };
    assign _2289 = _2288 < _417;
    assign _2286 = { gnd,
                     _176 };
    assign _2287 = _2286 < _417;
    assign _2290 = _2287 & _2289;
    assign _120 = host_crc_expect;
    assign _5547 = 32'b11111111111111111111111111111111;
    assign _3654 = 32'b11101101101110001000001100100000;
    assign _3652 = _3646[31:1];
    assign _3653 = { _2250,
                     _3652 };
    assign _3655 = _3653 ^ _3654;
    assign _3649 = _3646[31:1];
    assign _3650 = { _2250,
                     _3649 };
    assign _3642 = _3636[31:1];
    assign _3643 = { _2250,
                     _3642 };
    assign _3645 = _3643 ^ _3654;
    assign _3639 = _3636[31:1];
    assign _3640 = { _2250,
                     _3639 };
    assign _3632 = _3626[31:1];
    assign _3633 = { _2250,
                     _3632 };
    assign _3635 = _3633 ^ _3654;
    assign _3629 = _3626[31:1];
    assign _3630 = { _2250,
                     _3629 };
    assign _3622 = _3616[31:1];
    assign _3623 = { _2250,
                     _3622 };
    assign _3625 = _3623 ^ _3654;
    assign _3619 = _3616[31:1];
    assign _3620 = { _2250,
                     _3619 };
    assign _3612 = _3606[31:1];
    assign _3613 = { _2250,
                     _3612 };
    assign _3615 = _3613 ^ _3654;
    assign _3609 = _3606[31:1];
    assign _3610 = { _2250,
                     _3609 };
    assign _3602 = _3596[31:1];
    assign _3603 = { _2250,
                     _3602 };
    assign _3605 = _3603 ^ _3654;
    assign _3599 = _3596[31:1];
    assign _3600 = { _2250,
                     _3599 };
    assign _3592 = _3586[31:1];
    assign _3593 = { _2250,
                     _3592 };
    assign _3595 = _3593 ^ _3654;
    assign _3589 = _3586[31:1];
    assign _3590 = { _2250,
                     _3589 };
    assign _3582 = _3576[31:1];
    assign _3583 = { _2250,
                     _3582 };
    assign _3585 = _3583 ^ _3654;
    assign _3579 = _3576[31:1];
    assign _3580 = { _2250,
                     _3579 };
    assign _3573 = _388[127:120];
    assign _3572 = _388[119:112];
    assign _3571 = _388[111:104];
    assign _3570 = _388[103:96];
    assign _3569 = _388[95:88];
    assign _3568 = _388[87:80];
    assign _3567 = _388[79:72];
    assign _3566 = _388[71:64];
    assign _3565 = _388[63:56];
    assign _3564 = _388[55:48];
    assign _3563 = _388[47:40];
    assign _3562 = _388[39:32];
    assign _3561 = _388[31:24];
    assign _3560 = _388[23:16];
    assign _3559 = _388[15:8];
    assign _3558 = _388[7:0];
    assign _3555 = 13'b0000000000001;
    assign _3556 = f_sw_cnt - _3555;
    assign _3557 = _3556[3:0];
    always @* begin
        case (_3557)
        0:
            _3574 <= _3558;
        1:
            _3574 <= _3559;
        2:
            _3574 <= _3560;
        3:
            _3574 <= _3561;
        4:
            _3574 <= _3562;
        5:
            _3574 <= _3563;
        6:
            _3574 <= _3564;
        7:
            _3574 <= _3565;
        8:
            _3574 <= _3566;
        9:
            _3574 <= _3567;
        10:
            _3574 <= _3568;
        11:
            _3574 <= _3569;
        12:
            _3574 <= _3570;
        13:
            _3574 <= _3571;
        14:
            _3574 <= _3572;
        default:
            _3574 <= _3573;
        endcase
    end
    assign _3554 = 24'b000000000000000000000000;
    assign _3575 = { _3554,
                     _3574 };
    assign _3552 = f_sw_cnt == _2534;
    assign _3553 = ~ _3552;
    assign _3657 = _3553 ? _3656 : _3547;
    assign _3547 = _3542 ? _5547 : _3545;
    assign _3658 = f_sweeping ? _3657 : _3547;
    assign _121 = _3658;
    always @(posedge _395) begin
        if (_393)
            _3545 <= _5547;
        else
            _3545 <= _121;
    end
    assign _3576 = _3545 ^ _3575;
    assign _3577 = _3576[0:0];
    assign _3586 = _3577 ? _3585 : _3580;
    assign _3587 = _3586[0:0];
    assign _3596 = _3587 ? _3595 : _3590;
    assign _3597 = _3596[0:0];
    assign _3606 = _3597 ? _3605 : _3600;
    assign _3607 = _3606[0:0];
    assign _3616 = _3607 ? _3615 : _3610;
    assign _3617 = _3616[0:0];
    assign _3626 = _3617 ? _3625 : _3620;
    assign _3627 = _3626[0:0];
    assign _3636 = _3627 ? _3635 : _3630;
    assign _3637 = _3636[0:0];
    assign _3646 = _3637 ? _3645 : _3640;
    assign _3647 = _3646[0:0];
    assign _3656 = _3647 ? _3655 : _3650;
    assign _5548 = _3656 ^ _5547;
    assign f_sw_match = _5548 == _120;
    assign _5550 = f_sw_last ? f_sw_match : _5546;
    assign _5552 = _5534 ? _2250 : _5550;
    assign _5541 = f_store_we | _123;
    assign _5542 = _5541 | f_spec_we;
    assign _5544 = _5542 ? _2250 : f_image_valid;
    assign _5546 = _3542 ? _2250 : _5544;
    assign f_sw_last = f_sw_cnt == _2304;
    assign _5537 = f_sw_last ? _2250 : _5530;
    assign _123 = host_crc_expect_we;
    assign _5531 = _409 | _387;
    assign _5532 = _5531 | _123;
    assign _5533 = _5532 | f_spec_we;
    assign _5534 = f_sweeping & _5533;
    assign _5539 = _5534 ? _2250 : _5537;
    assign _3541 = ~ f_sweeping;
    assign _5523 = f_entry_now ? _2564 : _1220;
    assign _5519 = _4218 ? _2563 : _1220;
    assign _2479 = 2'b11;
    assign _5510 = f_policy == _2479;
    assign _5512 = _5510 ? _3383 : _1220;
    assign _5509 = f_policy == _2564;
    assign _5514 = _5509 ? _2563 : _5512;
    assign _5508 = f_policy == _3383;
    assign _5516 = _5508 ? _3383 : _5514;
    assign _5517 = f_viol_now ? _5516 : _1220;
    assign _2109 = f_chgmask3 & f_multi_eff;
    assign _2111 = _2109 == _429;
    assign _2102 = _2059 == _2516;
    assign _2097 = 16'b0000000000000000;
    assign _2098 = _2059 == _2097;
    assign _2099 = _2098 & _2079;
    assign _2096 = _1995 == _2055;
    assign _2100 = _2096 | _2099;
    assign _2103 = _1994 ? _2102 : _2100;
    assign _2093 = _1639[3:0];
    assign _2095 = _2093 == _2502;
    assign _2104 = _2095 | _2103;
    assign _2091 = _2059 == _2516;
    assign _2087 = _2059 == _2097;
    assign _2088 = _2087 & _2079;
    assign _2085 = _1995 == _2055;
    assign _2089 = _2085 | _2088;
    assign _2092 = _1994 ? _2091 : _2089;
    assign _2083 = _2046 == _2516;
    assign _2078 = { _2534,
                     _2077 };
    assign _2079 = _1992 < _2078;
    assign _2073 = _2046 == _2097;
    assign _2080 = _2073 & _2079;
    assign _2071 = _1995 == _2043;
    assign _2081 = _2071 | _2080;
    assign _2084 = _1994 ? _2083 : _2081;
    assign _2070 = _1681[104:103];
    always @* begin
        case (_2070)
        0:
            _2105 <= vdd;
        1:
            _2105 <= _2084;
        2:
            _2105 <= _2092;
        default:
            _2105 <= _2104;
        endcase
    end
    assign _2069 = ~ _1612;
    assign _2106 = _2069 | _2105;
    assign _2066 = _1681[62:62];
    assign _2064 = _1681[61:58];
    always @* begin
        case (_2064)
        0:
            _2065 <= vdd;
        1:
            _2065 <= _1575;
        2:
            _2065 <= _1579;
        3:
            _2065 <= _1583;
        4:
            _2065 <= _1585;
        5:
            _2065 <= _1070;
        6:
            _2065 <= f_flag6;
        7:
            _2065 <= _1603;
        8:
            _2065 <= _494;
        9:
            _2065 <= _981;
        10:
            _2065 <= _984;
        11:
            _2065 <= _987;
        12:
            _2065 <= _753;
        13:
            _2065 <= _971;
        14:
            _2065 <= _974;
        default:
            _2065 <= _977;
        endcase
    end
    assign _2067 = _2065 ^ _2066;
    assign _2059 = _1681[57:42];
    assign _2061 = _2059 == _2516;
    assign _2054 = 17'b00000000000000000;
    assign _2050 = _1996[57:42];
    assign _2051 = { gnd,
                     _2050 };
    assign _2052 = _2051 + _2039;
    always @(posedge _395) begin
        if (_393)
            _2055 <= _2054;
        else
            _2055 <= _2052;
    end
    assign _2056 = _2055 < _1995;
    assign _2057 = ~ _2056;
    assign _2046 = _1681[41:26];
    assign _2048 = _2046 == _2097;
    assign _1999 = 14'b00000000000000;
    assign _2039 = { _1999,
                     _2038 };
    assign _1997 = _1996[41:26];
    assign _1998 = { gnd,
                     _1997 };
    assign _2040 = _1998 + _2039;
    always @(posedge _395) begin
        if (_393)
            _2043 <= _2054;
        else
            _2043 <= _2040;
    end
    assign _1995 = { gnd,
                     _1992 };
    assign _2044 = _1995 < _2043;
    assign _2045 = ~ _2044;
    assign _2049 = _2045 | _2048;
    assign _2058 = _2049 & _2057;
    assign _1991 = _1681[25:24];
    always @* begin
        case (_1991)
        0:
            _1992 <= f_clk0;
        1:
            _1992 <= _1279;
        2:
            _1992 <= _1282;
        default:
            _1992 <= _1282;
        endcase
    end
    assign _1994 = _1992 == _2516;
    assign _2062 = _1994 ? _2061 : _2058;
    assign _1985 = f_changed_all & f_chgmask3;
    assign _1987 = _1985 == _429;
    assign _1988 = ~ _1987;
    assign _1984 = f_chgmask3 == _429;
    assign _1989 = _1984 | _1988;
    assign _1978 = _1681[7:0];
    assign _1976 = _1681[15:8];
    assign _1977 = _1248 ^ _1976;
    assign _1979 = _1977 & _1978;
    assign _1981 = _1979 == _429;
    assign _1982 = f_valid3 & _1981;
    assign _1990 = _1982 & _1989;
    assign _2063 = _1990 & _2062;
    assign _2068 = _2063 & _2067;
    assign _2107 = _2068 & _2106;
    assign _2108 = f_in_eval & _2107;
    assign _2112 = _2108 & _2111;
    assign f_fire3 = _2112 & _1696;
    assign _1661 = f_chgmask0 & f_multi_eff;
    assign _1663 = _1661 == _429;
    assign _1649 = _1565 == _2516;
    assign _1645 = _1565 == _2097;
    assign _1646 = _1645 & _1623;
    assign _1643 = _1286 == _1561;
    assign _1647 = _1643 | _1646;
    assign _1650 = _1285 ? _1649 : _1647;
    assign _1640 = _1639[3:0];
    assign _1642 = _1640 == _2502;
    assign _1651 = _1642 | _1650;
    assign _1635 = _1565 == _2516;
    assign _1631 = _1565 == _2097;
    assign _1632 = _1631 & _1623;
    assign _1629 = _1286 == _1561;
    assign _1633 = _1629 | _1632;
    assign _1636 = _1285 ? _1635 : _1633;
    assign _1627 = _1552 == _2516;
    assign _1622 = { _2534,
                     _1621 };
    assign _1623 = _1283 < _1622;
    assign _1617 = _1552 == _2097;
    assign _1624 = _1617 & _1623;
    assign _1615 = _1286 == _1549;
    assign _1625 = _1615 | _1624;
    assign _1628 = _1285 ? _1627 : _1625;
    assign _1614 = _1244[104:103];
    always @* begin
        case (_1614)
        0:
            _1652 <= vdd;
        1:
            _1652 <= _1628;
        2:
            _1652 <= _1636;
        default:
            _1652 <= _1651;
        endcase
    end
    assign _1613 = ~ _1612;
    assign _1653 = _1613 | _1652;
    assign _1605 = _1244[62:62];
    assign _1570 = _1244[61:58];
    always @* begin
        case (_1570)
        0:
            _1604 <= vdd;
        1:
            _1604 <= _1575;
        2:
            _1604 <= _1579;
        3:
            _1604 <= _1583;
        4:
            _1604 <= _1585;
        5:
            _1604 <= _1070;
        6:
            _1604 <= f_flag6;
        7:
            _1604 <= _1603;
        8:
            _1604 <= _494;
        9:
            _1604 <= _981;
        10:
            _1604 <= _984;
        11:
            _1604 <= _987;
        12:
            _1604 <= _753;
        13:
            _1604 <= _971;
        14:
            _1604 <= _974;
        default:
            _1604 <= _977;
        endcase
    end
    assign _1606 = _1604 ^ _1605;
    assign _1565 = _1244[57:42];
    assign _1567 = _1565 == _2516;
    assign _1556 = _1304[57:42];
    assign _1557 = { gnd,
                     _1556 };
    assign _1558 = _1557 + _1545;
    always @(posedge _395) begin
        if (_393)
            _1561 <= _2054;
        else
            _1561 <= _1558;
    end
    assign _1562 = _1561 < _1286;
    assign _1563 = ~ _1562;
    assign _1552 = _1244[41:26];
    assign _1554 = _1552 == _2097;
    assign _1545 = { _1999,
                     _1544 };
    assign _1305 = _1304[41:26];
    assign _1306 = { gnd,
                     _1305 };
    assign _1546 = _1306 + _1545;
    always @(posedge _395) begin
        if (_393)
            _1549 <= _2054;
        else
            _1549 <= _1546;
    end
    assign _1286 = { gnd,
                     _1283 };
    assign _1550 = _1286 < _1549;
    assign _1551 = ~ _1550;
    assign _1555 = _1551 | _1554;
    assign _1564 = _1555 & _1563;
    assign _1273 = _1244[25:24];
    always @* begin
        case (_1273)
        0:
            _1283 <= f_clk0;
        1:
            _1283 <= _1279;
        2:
            _1283 <= _1282;
        default:
            _1283 <= _1282;
        endcase
    end
    assign _1285 = _1283 == _2516;
    assign _1568 = _1285 ? _1567 : _1564;
    assign _1267 = f_changed_all & f_chgmask0;
    assign _1269 = _1267 == _429;
    assign _1270 = ~ _1269;
    assign _1258 = f_chgmask0 == _429;
    assign _1271 = _1258 | _1270;
    assign _1251 = _1244[7:0];
    assign _1249 = _1244[15:8];
    assign _1250 = _1248 ^ _1249;
    assign _1252 = _1250 & _1251;
    assign _1254 = _1252 == _429;
    assign _1232 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    assign _5493 = f_beat + _707;
    assign _5489 = _4218 ? _666 : f_beat;
    assign _5484 = f_policy == _2564;
    assign _5486 = _5484 ? _666 : f_beat;
    assign _2470 = f_changed_all & f_watch;
    assign _2472 = _2470 == _429;
    assign _2473 = ~ _2472;
    assign _2468 = ~ _2114;
    assign _2469 = f_in_eval & _2468;
    assign f_unexp_now = _2469 & _2473;
    assign _3662 = ~ f_amb_now;
    assign _3663 = _2467 & _3662;
    assign _3665 = _3663 ? _2252 : _3661;
    assign _3666 = _2114 ? _3661 : _3665;
    assign _3661 = f_act_en ? _2250 : _2465;
    assign _3659 = _1220 == _2564;
    assign _3667 = _3659 ? _3666 : _3661;
    assign _124 = _3667;
    always @(posedge _395) begin
        if (_393)
            _2465 <= _2250;
        else
            _2465 <= _124;
    end
    assign _2466 = ~ _2465;
    assign _5478 = { _2534,
                     _4109 };
    assign _5474 = 16'b0000000000000001;
    assign _5475 = f_clk0 + _5474;
    assign _5471 = f_clk0 == _2516;
    assign _5472 = ~ _5471;
    assign _5473 = f_tick & _5472;
    assign _5476 = _5473 ? _5475 : f_clk0;
    assign _4095 = _1326[26:24];
    assign _4093 = _1681[93:91];
    assign _4092 = _1675[93:91];
    assign _4091 = _1669[93:91];
    assign _4090 = _1244[93:91];
    assign _1970 = f_chgmask2 & f_multi_eff;
    assign _1972 = _1970 == _429;
    assign _1963 = _1920 == _2516;
    assign _1959 = _1920 == _2097;
    assign _1960 = _1959 & _1940;
    assign _1957 = _1856 == _1916;
    assign _1961 = _1957 | _1960;
    assign _1964 = _1855 ? _1963 : _1961;
    assign _1954 = _1639[3:0];
    assign _1956 = _1954 == _2502;
    assign _1965 = _1956 | _1964;
    assign _1952 = _1920 == _2516;
    assign _1948 = _1920 == _2097;
    assign _1949 = _1948 & _1940;
    assign _1946 = _1856 == _1916;
    assign _1950 = _1946 | _1949;
    assign _1953 = _1855 ? _1952 : _1950;
    assign _1944 = _1907 == _2516;
    assign _1939 = { _2534,
                     _1938 };
    assign _1940 = _1853 < _1939;
    assign _1934 = _1907 == _2097;
    assign _1941 = _1934 & _1940;
    assign _1932 = _1856 == _1904;
    assign _1942 = _1932 | _1941;
    assign _1945 = _1855 ? _1944 : _1942;
    assign _1931 = _1675[104:103];
    always @* begin
        case (_1931)
        0:
            _1966 <= vdd;
        1:
            _1966 <= _1945;
        2:
            _1966 <= _1953;
        default:
            _1966 <= _1965;
        endcase
    end
    assign _1930 = ~ _1612;
    assign _1967 = _1930 | _1966;
    assign _1927 = _1675[62:62];
    assign _1925 = _1675[61:58];
    always @* begin
        case (_1925)
        0:
            _1926 <= vdd;
        1:
            _1926 <= _1575;
        2:
            _1926 <= _1579;
        3:
            _1926 <= _1583;
        4:
            _1926 <= _1585;
        5:
            _1926 <= _1070;
        6:
            _1926 <= f_flag6;
        7:
            _1926 <= _1603;
        8:
            _1926 <= _494;
        9:
            _1926 <= _981;
        10:
            _1926 <= _984;
        11:
            _1926 <= _987;
        12:
            _1926 <= _753;
        13:
            _1926 <= _971;
        14:
            _1926 <= _974;
        default:
            _1926 <= _977;
        endcase
    end
    assign _1928 = _1926 ^ _1927;
    assign _1920 = _1675[57:42];
    assign _1922 = _1920 == _2516;
    assign _1911 = _1857[57:42];
    assign _1912 = { gnd,
                     _1911 };
    assign _1913 = _1912 + _1900;
    always @(posedge _395) begin
        if (_393)
            _1916 <= _2054;
        else
            _1916 <= _1913;
    end
    assign _1917 = _1916 < _1856;
    assign _1918 = ~ _1917;
    assign _1907 = _1675[41:26];
    assign _1909 = _1907 == _2097;
    assign _1900 = { _1999,
                     _1899 };
    assign _1858 = _1857[41:26];
    assign _1859 = { gnd,
                     _1858 };
    assign _1901 = _1859 + _1900;
    always @(posedge _395) begin
        if (_393)
            _1904 <= _2054;
        else
            _1904 <= _1901;
    end
    assign _1856 = { gnd,
                     _1853 };
    assign _1905 = _1856 < _1904;
    assign _1906 = ~ _1905;
    assign _1910 = _1906 | _1909;
    assign _1919 = _1910 & _1918;
    assign _1852 = _1675[25:24];
    always @* begin
        case (_1852)
        0:
            _1853 <= f_clk0;
        1:
            _1853 <= _1279;
        2:
            _1853 <= _1282;
        default:
            _1853 <= _1282;
        endcase
    end
    assign _1855 = _1853 == _2516;
    assign _1923 = _1855 ? _1922 : _1919;
    assign _1846 = f_changed_all & f_chgmask2;
    assign _1848 = _1846 == _429;
    assign _1849 = ~ _1848;
    assign _1845 = f_chgmask2 == _429;
    assign _1850 = _1845 | _1849;
    assign _1839 = _1675[7:0];
    assign _1837 = _1675[15:8];
    assign _1838 = _1248 ^ _1837;
    assign _1840 = _1838 & _1839;
    assign _1842 = _1840 == _429;
    assign _1843 = f_valid2 & _1842;
    assign _1851 = _1843 & _1850;
    assign _1924 = _1851 & _1923;
    assign _1929 = _1924 & _1928;
    assign _1968 = _1929 & _1967;
    assign _1969 = f_in_eval & _1968;
    assign _1973 = _1969 & _1972;
    assign f_fire2 = _1973 & _1696;
    assign _2118 = f_fire2 ? _2564 : _2479;
    assign _1695 = f_policy == _2563;
    assign f_chgmask3 = _1681[23:16];
    assign f_valid3 = _1681[111:111];
    assign _1685 = f_valid3 ? f_chgmask3 : _429;
    assign f_chgmask2 = _1675[23:16];
    assign f_valid2 = _1675[111:111];
    assign _1679 = f_valid2 ? f_chgmask2 : _429;
    assign _1673 = f_valid1 ? f_chgmask1 : _429;
    assign f_chgmask0 = _1244[23:16];
    assign _1667 = f_valid0 ? f_chgmask0 : _429;
    assign f_watch = _1326[57:50];
    assign _1668 = f_watch | _1667;
    assign _1674 = _1668 | _1673;
    assign _1680 = _1674 | _1679;
    assign f_relevant = _1680 | _1685;
    assign _1687 = f_multi_eff & f_relevant;
    assign _1689 = _1687 == _429;
    assign _1690 = ~ _1689;
    assign f_amb_now = f_in_eval & _1690;
    assign _1692 = ~ f_amb_now;
    assign _1696 = _1692 | _1695;
    assign _1659 = f_changed & f_chg_now;
    assign _3672 = f_changed & f_chg_now;
    assign _3673 = _1658 | _3672;
    assign _3669 = _1220 == _2564;
    assign _3671 = _3669 ? _429 : _1658;
    assign _3668 = _1220 == _2563;
    assign _3674 = _3668 ? _3673 : _3671;
    assign _3676 = _2345 ? _429 : _3674;
    assign _125 = _3676;
    always @(posedge _395) begin
        if (_393)
            _1658 <= _429;
        else
            _1658 <= _125;
    end
    assign f_multi_eff = _1658 | _1659;
    assign _1831 = f_chgmask1 & f_multi_eff;
    assign _1833 = _1831 == _429;
    assign _1824 = _1781 == _2516;
    assign _1820 = _1781 == _2097;
    assign _1821 = _1820 & _1801;
    assign _1818 = _1717 == _1777;
    assign _1822 = _1818 | _1821;
    assign _1825 = _1716 ? _1824 : _1822;
    assign _1638 = 16'b1010110011100001;
    assign _3681 = _1639[10:10];
    assign _3680 = _1639[12:12];
    assign _3682 = _3680 ^ _3681;
    assign _3679 = _1639[13:13];
    assign _3683 = _3679 ^ _3682;
    assign _3678 = _1639[15:15];
    assign _3684 = _3678 ^ _3683;
    assign _3677 = _1639[14:0];
    assign _3685 = { _3677,
                     _3684 };
    assign _126 = _3685;
    always @(posedge _395) begin
        if (_393)
            _1639 <= _1638;
        else
            _1639 <= _126;
    end
    assign _1815 = _1639[3:0];
    assign _1817 = _1815 == _2502;
    assign _1826 = _1817 | _1825;
    assign _1813 = _1781 == _2516;
    assign _1809 = _1781 == _2097;
    assign _1810 = _1809 & _1801;
    assign _1807 = _1717 == _1777;
    assign _1811 = _1807 | _1810;
    assign _1814 = _1716 ? _1813 : _1811;
    assign _1805 = _1768 == _2516;
    assign _1800 = { _2534,
                     _1799 };
    assign _1801 = _1714 < _1800;
    assign _1795 = _1768 == _2097;
    assign _1802 = _1795 & _1801;
    assign _1793 = _1717 == _1765;
    assign _1803 = _1793 | _1802;
    assign _1806 = _1716 ? _1805 : _1803;
    assign _1792 = _1669[104:103];
    always @* begin
        case (_1792)
        0:
            _1827 <= vdd;
        1:
            _1827 <= _1806;
        2:
            _1827 <= _1814;
        default:
            _1827 <= _1826;
        endcase
    end
    assign _128 = host_role;
    assign _3686 = _2345 ? _128 : _1610;
    assign _129 = _3686;
    always @(posedge _395) begin
        if (_393)
            _1610 <= _3383;
        else
            _1610 <= _129;
    end
    assign _1612 = _1610 == _2564;
    assign _1791 = ~ _1612;
    assign _1828 = _1791 | _1827;
    assign _1788 = _1669[62:62];
    assign _3690 = _961 ? _2252 : _3688;
    assign _3688 = _919 ? _2252 : _977;
    assign _3691 = _904 ? _3690 : _3688;
    assign _3693 = _718 ? _2250 : _3691;
    assign _3695 = _716 ? _2250 : _3693;
    assign _130 = _3695;
    always @(posedge _395) begin
        if (_393)
            _977 <= _2250;
        else
            _977 <= _130;
    end
    assign _3702 = _3701 ^ _135;
    assign _3703 = _3702 & _133;
    assign _3705 = _3703 == _2097;
    assign _3696 = ~ _287;
    assign _3706 = _3696 & _3705;
    assign _3708 = _3706 ? _2252 : _974;
    assign _3709 = _1103 ? _3708 : _974;
    assign _3710 = _961 ? _974 : _3709;
    assign _3711 = _904 ? _3710 : _974;
    assign _3713 = _718 ? _2250 : _3711;
    assign _3715 = _716 ? _2250 : _3713;
    assign _131 = _3715;
    always @(posedge _395) begin
        if (_393)
            _974 <= _2250;
        else
            _974 <= _131;
    end
    assign _133 = host_lane1_sync_mask;
    assign _135 = host_lane1_sync;
    assign _3753 = g_crc[31:16];
    assign _3754 = _3753 ^ _135;
    assign _3755 = _3754 & _133;
    assign _3757 = _3755 == _2097;
    assign _3728 = _952 == _3727;
    assign _3729 = ~ _3728;
    assign _3731 = _3722 ? _3730 : g_crc_bad;
    assign _3732 = _1103 ? _3731 : g_crc_bad;
    assign _3733 = _961 ? g_crc_bad : _3732;
    assign _3734 = _904 ? _3733 : g_crc_bad;
    assign _3736 = _718 ? _2250 : _3734;
    assign _136 = _3736;
    always @(posedge _395) begin
        if (_393)
            g_crc_bad <= _2250;
        else
            g_crc_bad <= _136;
    end
    assign _3730 = g_crc_bad | _3729;
    assign _3747 = ~ _3730;
    assign _3745 = 6'b000001;
    assign _3746 = g_left == _3745;
    assign _3748 = _3746 ? _3747 : _971;
    assign _3749 = _3722 ? _3748 : _971;
    assign _3750 = _1103 ? _3749 : _971;
    assign _3751 = _961 ? _971 : _3750;
    assign _3752 = _904 ? _3751 : _971;
    assign _3740 = ~ _716;
    assign _3738 = ~ _718;
    assign _3737 = _1133 & _287;
    assign _3739 = _3737 & _3738;
    assign _3741 = _3739 & _3740;
    assign _137 = _3741;
    always @(posedge _395) begin
        if (_393)
            g_resid_chk <= _2250;
        else
            g_resid_chk <= _137;
    end
    assign _3758 = g_resid_chk ? _3757 : _3752;
    assign _3760 = _718 ? _2250 : _3758;
    assign _3762 = _716 ? _2250 : _3760;
    assign _138 = _3762;
    always @(posedge _395) begin
        if (_393)
            _971 <= _2250;
        else
            _971 <= _138;
    end
    assign _3766 = _706 ? _2252 : _3764;
    assign _3764 = _664 ? _2252 : _987;
    assign _3767 = _649 ? _3766 : _3764;
    assign _3769 = _456 ? _2250 : _3767;
    assign _3771 = _454 ? _2250 : _3769;
    assign _139 = _3771;
    always @(posedge _395) begin
        if (_393)
            _987 <= _2250;
        else
            _987 <= _139;
    end
    assign _3778 = _3777 ^ _144;
    assign _3779 = _3778 & _142;
    assign _3781 = _3779 == _2097;
    assign _3772 = ~ _343;
    assign _3782 = _3772 & _3781;
    assign _3784 = _3782 ? _2252 : _984;
    assign _3785 = _990 ? _3784 : _984;
    assign _3786 = _706 ? _984 : _3785;
    assign _3787 = _649 ? _3786 : _984;
    assign _3789 = _456 ? _2250 : _3787;
    assign _3791 = _454 ? _2250 : _3789;
    assign _140 = _3791;
    always @(posedge _395) begin
        if (_393)
            _984 <= _2250;
        else
            _984 <= _140;
    end
    assign _142 = host_lane0_sync_mask;
    assign _144 = host_lane0_sync;
    assign _3829 = g_crc_0[31:16];
    assign _3830 = _3829 ^ _144;
    assign _3831 = _3830 & _142;
    assign _3833 = _3831 == _2097;
    assign _3804 = _697 == _3803;
    assign _3805 = ~ _3804;
    assign _3807 = _3798 ? _3806 : g_crc_bad_0;
    assign _3808 = _990 ? _3807 : g_crc_bad_0;
    assign _3809 = _706 ? g_crc_bad_0 : _3808;
    assign _3810 = _649 ? _3809 : g_crc_bad_0;
    assign _3812 = _456 ? _2250 : _3810;
    assign _145 = _3812;
    always @(posedge _395) begin
        if (_393)
            g_crc_bad_0 <= _2250;
        else
            g_crc_bad_0 <= _145;
    end
    assign _3806 = g_crc_bad_0 | _3805;
    assign _3823 = ~ _3806;
    assign _3822 = g_left_0 == _3745;
    assign _3824 = _3822 ? _3823 : _981;
    assign _3825 = _3798 ? _3824 : _981;
    assign _3826 = _990 ? _3825 : _981;
    assign _3827 = _706 ? _981 : _3826;
    assign _3828 = _649 ? _3827 : _981;
    assign _3816 = ~ _454;
    assign _3814 = ~ _456;
    assign _3813 = _1020 & _343;
    assign _3815 = _3813 & _3814;
    assign _3817 = _3815 & _3816;
    assign _146 = _3817;
    always @(posedge _395) begin
        if (_393)
            g_resid_chk_0 <= _2250;
        else
            g_resid_chk_0 <= _146;
    end
    assign _3834 = g_resid_chk_0 ? _3833 : _3828;
    assign _3836 = _456 ? _2250 : _3834;
    assign _3838 = _454 ? _2250 : _3836;
    assign _147 = _3838;
    always @(posedge _395) begin
        if (_393)
            _981 <= _2250;
        else
            _981 <= _147;
    end
    assign _149 = host_match_addr;
    assign _1602 = _149[6:0];
    assign _1601 = f_rx_sr[7:1];
    assign _1603 = _1601 == _1602;
    assign _1599 = f_rx_sr[7:7];
    assign _1597 = f_rx_sr[6:6];
    assign _1595 = f_rx_sr[5:5];
    assign _1593 = f_rx_sr[4:4];
    assign _1591 = f_rx_sr[3:3];
    assign _1589 = f_rx_sr[2:2];
    assign _1587 = f_rx_sr[1:1];
    assign _1586 = f_rx_sr[0:0];
    assign _1588 = _1586 ^ _1587;
    assign _1590 = _1588 ^ _1589;
    assign _1592 = _1590 ^ _1591;
    assign _1594 = _1592 ^ _1593;
    assign _1596 = _1594 ^ _1595;
    assign _1598 = _1596 ^ _1597;
    assign f_flag6 = _1598 ^ _1599;
    assign _1069 = 6'b100000;
    assign _3855 = 6'b000000;
    assign _3851 = _153 + _3745;
    assign _3849 = _153 - _3745;
    assign _3852 = _3172 ? _3851 : _3849;
    assign _3170 = _153 == _3855;
    assign _3179 = ~ _3170;
    assign _151 = host_rx_pop;
    assign _3180 = _151 & _3179;
    assign _3171 = ~ _1070;
    assign _3845 = ~ _3844;
    assign _3841 = _1217 | f_eng_push;
    assign _3839 = _1102 | _1181;
    assign _3840 = _1068 | _3839;
    assign _3842 = _3840 | _3841;
    assign _3846 = _3842 & _3845;
    assign f_rx_push = _3846;
    assign _3172 = f_rx_push & _3171;
    assign _3847 = _3172 ^ _3180;
    assign _3853 = _3847 ? _3852 : _153;
    always @(posedge _395) begin
        if (_393)
            _3856 <= _3855;
        else
            _3856 <= _3853;
    end
    assign _153 = _3856;
    assign _1070 = _153 == _1069;
    assign _1583 = f_rx_sr[0:0];
    assign _4073 = _1578[7:1];
    assign _4074 = { vdd,
                     _4073 };
    assign _4071 = _4063[7:7];
    assign _4070 = _4063[6:6];
    assign _4069 = _4063[5:5];
    assign _4068 = _4063[4:4];
    assign _4067 = _4063[3:3];
    assign _4066 = _4063[2:2];
    assign _4065 = _4063[1:1];
    assign _4064 = _4063[0:0];
    assign _4072 = { _4064,
                     _4065,
                     _4066,
                     _4067,
                     _4068,
                     _4069,
                     _4070,
                     _4071 };
    assign _4063 = _1585 ? _1091 : _4061;
    always @* begin
        case (_2208)
        0:
            _4075 <= _1578;
        1:
            _4075 <= _4063;
        2:
            _4075 <= _4072;
        default:
            _4075 <= _4074;
        endcase
    end
    assign _4076 = f_act_en ? _4075 : _1578;
    assign _154 = _4076;
    always @(posedge _395) begin
        if (_393)
            _1578 <= _429;
        else
            _1578 <= _154;
    end
    assign _1579 = _1578[0:0];
    assign _4087 = 8'b00001000;
    assign _4086 = 8'b00000111;
    assign _4085 = _1573 - _1095;
    assign _4082 = _1326[30:29];
    assign _4080 = _1681[99:98];
    assign _4079 = _1675[99:98];
    assign _4078 = _1669[99:98];
    assign _4077 = _1244[99:98];
    always @* begin
        case (f_winner)
        0:
            _4081 <= _4077;
        1:
            _4081 <= _4078;
        2:
            _4081 <= _4079;
        default:
            _4081 <= _4080;
        endcase
    end
    assign _4083 = f_entry_now ? _4082 : _4081;
    always @* begin
        case (_4083)
        0:
            _4088 <= _1573;
        1:
            _4088 <= _4085;
        2:
            _4088 <= _4086;
        default:
            _4088 <= _4087;
        endcase
    end
    assign _4089 = f_act_en ? _4088 : _1573;
    assign _155 = _4089;
    always @(posedge _395) begin
        if (_393)
            _1573 <= _429;
        else
            _1573 <= _155;
    end
    assign _1575 = _1573 == _429;
    assign _1786 = _1669[61:58];
    always @* begin
        case (_1786)
        0:
            _1787 <= vdd;
        1:
            _1787 <= _1575;
        2:
            _1787 <= _1579;
        3:
            _1787 <= _1583;
        4:
            _1787 <= _1585;
        5:
            _1787 <= _1070;
        6:
            _1787 <= f_flag6;
        7:
            _1787 <= _1603;
        8:
            _1787 <= _494;
        9:
            _1787 <= _981;
        10:
            _1787 <= _984;
        11:
            _1787 <= _987;
        12:
            _1787 <= _753;
        13:
            _1787 <= _971;
        14:
            _1787 <= _974;
        default:
            _1787 <= _977;
        endcase
    end
    assign _1789 = _1787 ^ _1788;
    assign _1781 = _1669[57:42];
    assign _1783 = _1781 == _2516;
    assign _1772 = _1718[57:42];
    assign _1773 = { gnd,
                     _1772 };
    assign _1774 = _1773 + _1761;
    always @(posedge _395) begin
        if (_393)
            _1777 <= _2054;
        else
            _1777 <= _1774;
    end
    assign _1778 = _1777 < _1717;
    assign _1779 = ~ _1778;
    assign _1768 = _1669[41:26];
    assign _1770 = _1768 == _2097;
    assign _1761 = { _1999,
                     _1760 };
    assign _1719 = _1718[41:26];
    assign _1720 = { gnd,
                     _1719 };
    assign _1762 = _1720 + _1761;
    always @(posedge _395) begin
        if (_393)
            _1765 <= _2054;
        else
            _1765 <= _1762;
    end
    assign _1717 = { gnd,
                     _1714 };
    assign _1766 = _1717 < _1765;
    assign _1767 = ~ _1766;
    assign _1771 = _1767 | _1770;
    assign _1780 = _1771 & _1779;
    assign _4110 = { _2534,
                     _4109 };
    assign _4104 = _1282 + _5474;
    assign _4100 = _1282 == _2516;
    assign _4101 = ~ _4100;
    assign _4102 = f_tick & _4101;
    assign _4105 = _4102 ? _4104 : _1282;
    assign _4097 = f_a_rst[2:2];
    assign _4098 = f_act_en & _4097;
    assign _4111 = _4098 ? _4110 : _4105;
    assign _4113 = _2345 ? _2097 : _4111;
    assign _156 = _4113;
    always @(posedge _395) begin
        if (_393)
            _1282 <= _2097;
        else
            _1282 <= _156;
    end
    assign _2030 = _2000[0:0];
    assign _2032 = _2030 ? _1537 : _666;
    assign _2027 = _2000[1:1];
    assign _2029 = _2027 ? _1511 : _666;
    assign _2033 = _2029 < _2032;
    assign _2034 = _2033 ? _2032 : _2029;
    assign _2022 = _2000[2:2];
    assign _2024 = _2022 ? _1483 : _666;
    assign _2019 = _2000[3:3];
    assign _2021 = _2019 ? _1457 : _666;
    assign _2025 = _2021 < _2024;
    assign _2026 = _2025 ? _2024 : _2021;
    assign _2035 = _2026 < _2034;
    assign _2036 = _2035 ? _2034 : _2026;
    assign _2012 = _2000[4:4];
    assign _2014 = _2012 ? _1427 : _666;
    assign _2009 = _2000[5:5];
    assign _2011 = _2009 ? _1401 : _666;
    assign _2015 = _2011 < _2014;
    assign _2016 = _2015 ? _2014 : _2011;
    assign _2004 = _2000[6:6];
    assign _2006 = _2004 ? _1373 : _666;
    assign _1996 = _1303[511:400];
    assign _2000 = _1996[23:16];
    assign _2001 = _2000[7:7];
    assign _2003 = _2001 ? _1347 : _666;
    assign _2007 = _2003 < _2006;
    assign _2008 = _2007 ? _2006 : _2003;
    assign _2017 = _2008 < _2016;
    assign _2018 = _2017 ? _2016 : _2008;
    assign _2037 = _2018 < _2036;
    assign _2038 = _2037 ? _2036 : _2018;
    always @(posedge _395) begin
        if (_393)
            _2077 <= _666;
        else
            _2077 <= _2038;
    end
    assign _1891 = _1861[0:0];
    assign _1893 = _1891 ? _1537 : _666;
    assign _1888 = _1861[1:1];
    assign _1890 = _1888 ? _1511 : _666;
    assign _1894 = _1890 < _1893;
    assign _1895 = _1894 ? _1893 : _1890;
    assign _1883 = _1861[2:2];
    assign _1885 = _1883 ? _1483 : _666;
    assign _1880 = _1861[3:3];
    assign _1882 = _1880 ? _1457 : _666;
    assign _1886 = _1882 < _1885;
    assign _1887 = _1886 ? _1885 : _1882;
    assign _1896 = _1887 < _1895;
    assign _1897 = _1896 ? _1895 : _1887;
    assign _1873 = _1861[4:4];
    assign _1875 = _1873 ? _1427 : _666;
    assign _1870 = _1861[5:5];
    assign _1872 = _1870 ? _1401 : _666;
    assign _1876 = _1872 < _1875;
    assign _1877 = _1876 ? _1875 : _1872;
    assign _1865 = _1861[6:6];
    assign _1867 = _1865 ? _1373 : _666;
    assign _1857 = _1303[399:288];
    assign _1861 = _1857[23:16];
    assign _1862 = _1861[7:7];
    assign _1864 = _1862 ? _1347 : _666;
    assign _1868 = _1864 < _1867;
    assign _1869 = _1868 ? _1867 : _1864;
    assign _1878 = _1869 < _1877;
    assign _1879 = _1878 ? _1877 : _1869;
    assign _1898 = _1879 < _1897;
    assign _1899 = _1898 ? _1897 : _1879;
    always @(posedge _395) begin
        if (_393)
            _1938 <= _666;
        else
            _1938 <= _1899;
    end
    assign _1752 = _1722[0:0];
    assign _1754 = _1752 ? _1537 : _666;
    assign _1749 = _1722[1:1];
    assign _1751 = _1749 ? _1511 : _666;
    assign _1755 = _1751 < _1754;
    assign _1756 = _1755 ? _1754 : _1751;
    assign _1744 = _1722[2:2];
    assign _1746 = _1744 ? _1483 : _666;
    assign _1741 = _1722[3:3];
    assign _1743 = _1741 ? _1457 : _666;
    assign _1747 = _1743 < _1746;
    assign _1748 = _1747 ? _1746 : _1743;
    assign _1757 = _1748 < _1756;
    assign _1758 = _1757 ? _1756 : _1748;
    assign _1734 = _1722[4:4];
    assign _1736 = _1734 ? _1427 : _666;
    assign _1731 = _1722[5:5];
    assign _1733 = _1731 ? _1401 : _666;
    assign _1737 = _1733 < _1736;
    assign _1738 = _1737 ? _1736 : _1733;
    assign _1726 = _1722[6:6];
    assign _1728 = _1726 ? _1373 : _666;
    assign _1718 = _1303[287:176];
    assign _1722 = _1718[23:16];
    assign _1723 = _1722[7:7];
    assign _1725 = _1723 ? _1347 : _666;
    assign _1729 = _1725 < _1728;
    assign _1730 = _1729 ? _1728 : _1725;
    assign _1739 = _1730 < _1738;
    assign _1740 = _1739 ? _1738 : _1730;
    assign _1759 = _1740 < _1758;
    assign _1760 = _1759 ? _1758 : _1740;
    always @(posedge _395) begin
        if (_393)
            _1799 <= _666;
        else
            _1799 <= _1760;
    end
    assign _1535 = { _3383,
                     f_tick };
    assign _1532 = f_tage0 + _707;
    assign _4115 = _1220 == _2564;
    assign _4117 = _4115 ? _666 : f_tage0;
    assign _4114 = _1220 == _2563;
    assign _4118 = _4114 ? _1536 : _4117;
    assign _157 = _4118;
    always @(posedge _395) begin
        if (_393)
            f_tage0 <= _666;
        else
            f_tage0 <= _157;
    end
    assign _1527 = f_tage0 == _2312;
    assign _1528 = ~ _1527;
    assign _1522 = f_changed[0:0];
    assign _1529 = _1522 & _1528;
    assign _1530 = _1529 & f_tick;
    assign _1533 = _1530 ? _1532 : f_tage0;
    assign _1519 = f_changed[0:0];
    assign _1520 = ~ _1519;
    assign _1518 = f_chg_now[0:0];
    assign _1521 = _1518 & _1520;
    assign _1536 = _1521 ? _1535 : _1533;
    assign _1515 = f_changed_all[0:0];
    assign _1516 = f_in_fetch & _1515;
    assign _1537 = _1516 ? _1536 : _666;
    assign _1513 = _1308[0:0];
    assign _1538 = _1513 ? _1537 : _666;
    assign _1509 = { _3383,
                     f_tick };
    assign _1506 = f_tage1 + _707;
    assign _4120 = _1220 == _2564;
    assign _4122 = _4120 ? _666 : f_tage1;
    assign _4119 = _1220 == _2563;
    assign _4123 = _4119 ? _1510 : _4122;
    assign _158 = _4123;
    always @(posedge _395) begin
        if (_393)
            f_tage1 <= _666;
        else
            f_tage1 <= _158;
    end
    assign _1501 = f_tage1 == _2312;
    assign _1502 = ~ _1501;
    assign _1496 = f_changed[1:1];
    assign _1503 = _1496 & _1502;
    assign _1504 = _1503 & f_tick;
    assign _1507 = _1504 ? _1506 : f_tage1;
    assign _1493 = f_changed[1:1];
    assign _1494 = ~ _1493;
    assign _1492 = f_chg_now[1:1];
    assign _1495 = _1492 & _1494;
    assign _1510 = _1495 ? _1509 : _1507;
    assign _1489 = f_changed_all[1:1];
    assign _1490 = f_in_fetch & _1489;
    assign _1511 = _1490 ? _1510 : _666;
    assign _1487 = _1308[1:1];
    assign _1512 = _1487 ? _1511 : _666;
    assign _1539 = _1512 < _1538;
    assign _1540 = _1539 ? _1538 : _1512;
    assign _1481 = { _3383,
                     f_tick };
    assign _1478 = f_tage2 + _707;
    assign _4125 = _1220 == _2564;
    assign _4127 = _4125 ? _666 : f_tage2;
    assign _4124 = _1220 == _2563;
    assign _4128 = _4124 ? _1482 : _4127;
    assign _159 = _4128;
    always @(posedge _395) begin
        if (_393)
            f_tage2 <= _666;
        else
            f_tage2 <= _159;
    end
    assign _1473 = f_tage2 == _2312;
    assign _1474 = ~ _1473;
    assign _1468 = f_changed[2:2];
    assign _1475 = _1468 & _1474;
    assign _1476 = _1475 & f_tick;
    assign _1479 = _1476 ? _1478 : f_tage2;
    assign _1465 = f_changed[2:2];
    assign _1466 = ~ _1465;
    assign _1464 = f_chg_now[2:2];
    assign _1467 = _1464 & _1466;
    assign _1482 = _1467 ? _1481 : _1479;
    assign _1461 = f_changed_all[2:2];
    assign _1462 = f_in_fetch & _1461;
    assign _1483 = _1462 ? _1482 : _666;
    assign _1459 = _1308[2:2];
    assign _1484 = _1459 ? _1483 : _666;
    assign _1455 = { _3383,
                     f_tick };
    assign _1452 = f_tage3 + _707;
    assign _4130 = _1220 == _2564;
    assign _4132 = _4130 ? _666 : f_tage3;
    assign _4129 = _1220 == _2563;
    assign _4133 = _4129 ? _1456 : _4132;
    assign _160 = _4133;
    always @(posedge _395) begin
        if (_393)
            f_tage3 <= _666;
        else
            f_tage3 <= _160;
    end
    assign _1447 = f_tage3 == _2312;
    assign _1448 = ~ _1447;
    assign _1442 = f_changed[3:3];
    assign _1449 = _1442 & _1448;
    assign _1450 = _1449 & f_tick;
    assign _1453 = _1450 ? _1452 : f_tage3;
    assign _1439 = f_changed[3:3];
    assign _1440 = ~ _1439;
    assign _1438 = f_chg_now[3:3];
    assign _1441 = _1438 & _1440;
    assign _1456 = _1441 ? _1455 : _1453;
    assign _1435 = f_changed_all[3:3];
    assign _1436 = f_in_fetch & _1435;
    assign _1457 = _1436 ? _1456 : _666;
    assign _1433 = _1308[3:3];
    assign _1458 = _1433 ? _1457 : _666;
    assign _1485 = _1458 < _1484;
    assign _1486 = _1485 ? _1484 : _1458;
    assign _1541 = _1486 < _1540;
    assign _1542 = _1541 ? _1540 : _1486;
    assign _1425 = { _3383,
                     f_tick };
    assign _1422 = f_tage4 + _707;
    assign _4135 = _1220 == _2564;
    assign _4137 = _4135 ? _666 : f_tage4;
    assign _4134 = _1220 == _2563;
    assign _4138 = _4134 ? _1426 : _4137;
    assign _161 = _4138;
    always @(posedge _395) begin
        if (_393)
            f_tage4 <= _666;
        else
            f_tage4 <= _161;
    end
    assign _1417 = f_tage4 == _2312;
    assign _1418 = ~ _1417;
    assign _1412 = f_changed[4:4];
    assign _1419 = _1412 & _1418;
    assign _1420 = _1419 & f_tick;
    assign _1423 = _1420 ? _1422 : f_tage4;
    assign _1409 = f_changed[4:4];
    assign _1410 = ~ _1409;
    assign _1408 = f_chg_now[4:4];
    assign _1411 = _1408 & _1410;
    assign _1426 = _1411 ? _1425 : _1423;
    assign _1405 = f_changed_all[4:4];
    assign _1406 = f_in_fetch & _1405;
    assign _1427 = _1406 ? _1426 : _666;
    assign _1403 = _1308[4:4];
    assign _1428 = _1403 ? _1427 : _666;
    assign _1399 = { _3383,
                     f_tick };
    assign _1396 = f_tage5 + _707;
    assign _4140 = _1220 == _2564;
    assign _4142 = _4140 ? _666 : f_tage5;
    assign _4139 = _1220 == _2563;
    assign _4143 = _4139 ? _1400 : _4142;
    assign _162 = _4143;
    always @(posedge _395) begin
        if (_393)
            f_tage5 <= _666;
        else
            f_tage5 <= _162;
    end
    assign _1391 = f_tage5 == _2312;
    assign _1392 = ~ _1391;
    assign _1386 = f_changed[5:5];
    assign _1393 = _1386 & _1392;
    assign _1394 = _1393 & f_tick;
    assign _1397 = _1394 ? _1396 : f_tage5;
    assign _1383 = f_changed[5:5];
    assign _1384 = ~ _1383;
    assign _1382 = f_chg_now[5:5];
    assign _1385 = _1382 & _1384;
    assign _1400 = _1385 ? _1399 : _1397;
    assign _1379 = f_changed_all[5:5];
    assign _1380 = f_in_fetch & _1379;
    assign _1401 = _1380 ? _1400 : _666;
    assign _1377 = _1308[5:5];
    assign _1402 = _1377 ? _1401 : _666;
    assign _1429 = _1402 < _1428;
    assign _1430 = _1429 ? _1428 : _1402;
    assign _1371 = { _3383,
                     f_tick };
    assign _1368 = f_tage6 + _707;
    assign _4145 = _1220 == _2564;
    assign _4147 = _4145 ? _666 : f_tage6;
    assign _4144 = _1220 == _2563;
    assign _4148 = _4144 ? _1372 : _4147;
    assign _163 = _4148;
    always @(posedge _395) begin
        if (_393)
            f_tage6 <= _666;
        else
            f_tage6 <= _163;
    end
    assign _1363 = f_tage6 == _2312;
    assign _1364 = ~ _1363;
    assign _1358 = f_changed[6:6];
    assign _1365 = _1358 & _1364;
    assign _1366 = _1365 & f_tick;
    assign _1369 = _1366 ? _1368 : f_tage6;
    assign _1355 = f_changed[6:6];
    assign _1356 = ~ _1355;
    assign _1354 = f_chg_now[6:6];
    assign _1357 = _1354 & _1356;
    assign _1372 = _1357 ? _1371 : _1369;
    assign _1351 = f_changed_all[6:6];
    assign _1352 = f_in_fetch & _1351;
    assign _1373 = _1352 ? _1372 : _666;
    assign _1349 = _1308[6:6];
    assign _1374 = _1349 ? _1373 : _666;
    assign _1345 = { _3383,
                     f_tick };
    assign _1342 = f_tage7 + _707;
    assign _4150 = _1220 == _2564;
    assign _4152 = _4150 ? _666 : f_tage7;
    assign _4149 = _1220 == _2563;
    assign _4153 = _4149 ? _1346 : _4152;
    assign _164 = _4153;
    always @(posedge _395) begin
        if (_393)
            f_tage7 <= _666;
        else
            f_tage7 <= _164;
    end
    assign _1323 = f_tage7 == _2312;
    assign _1324 = ~ _1323;
    assign _1318 = f_changed[7:7];
    assign _1325 = _1318 & _1324;
    assign _1340 = _1325 & f_tick;
    assign _1343 = _1340 ? _1342 : f_tage7;
    assign _1315 = f_changed[7:7];
    assign _1316 = ~ _1315;
    assign _1314 = f_chg_now[7:7];
    assign _1317 = _1314 & _1316;
    assign _1346 = _1317 ? _1345 : _1343;
    assign _1311 = f_changed_all[7:7];
    assign _1312 = f_in_fetch & _1311;
    assign _1347 = _1312 ? _1346 : _666;
    assign _4156 = f_beat == _707;
    assign _4157 = _4156 ? _388 : _1242;
    assign _4154 = _1220 == _2563;
    assign _4158 = _4154 ? _4157 : _1242;
    assign _165 = _4158;
    always @(posedge _395) begin
        if (_393)
            _1242 <= _1232;
        else
            _1242 <= _165;
    end
    assign _1300 = f_beat == _707;
    assign _1301 = f_in_fetch & _1300;
    assign _1302 = _1301 ? _388 : _1242;
    assign _4161 = f_beat == _668;
    assign _4162 = _4161 ? _388 : _1239;
    assign _4159 = _1220 == _2563;
    assign _4163 = _4159 ? _4162 : _1239;
    assign _166 = _4163;
    always @(posedge _395) begin
        if (_393)
            _1239 <= _1232;
        else
            _1239 <= _166;
    end
    assign _1296 = f_beat == _668;
    assign _1297 = f_in_fetch & _1296;
    assign _1298 = _1297 ? _388 : _1239;
    assign _4166 = f_beat == _2318;
    assign _4167 = _4166 ? _388 : _1236;
    assign _4164 = _1220 == _2563;
    assign _4168 = _4164 ? _4167 : _1236;
    assign _167 = _4168;
    always @(posedge _395) begin
        if (_393)
            _1236 <= _1232;
        else
            _1236 <= _167;
    end
    assign _1292 = f_beat == _2318;
    assign _1293 = f_in_fetch & _1292;
    assign _1294 = _1293 ? _388 : _1236;
    assign _5439 = f_pkt_g0 | f_pkt_g1;
    assign _5440 = _5439 | f_pkt_gh;
    assign _5438 = f_fetch_rd | f_sweeping;
    assign _5441 = _5438 | _5440;
    assign _5433 = f_store_we | f_rmw_go;
    assign _169 = host_rec_wdata;
    assign _5429 = _388[7:0];
    assign _5426 = _4643[3:0];
    assign _5428 = _5426 == _2502;
    assign _5430 = _5428 ? _5354 : _5429;
    assign _5424 = _388[15:8];
    assign _5421 = _4643[3:0];
    assign _5423 = _5421 == _3107;
    assign _5425 = _5423 ? _5354 : _5424;
    assign _5419 = _388[23:16];
    assign _5417 = 4'b0010;
    assign _5416 = _4643[3:0];
    assign _5418 = _5416 == _5417;
    assign _5420 = _5418 ? _5354 : _5419;
    assign _5414 = _388[31:24];
    assign _5412 = 4'b0011;
    assign _5411 = _4643[3:0];
    assign _5413 = _5411 == _5412;
    assign _5415 = _5413 ? _5354 : _5414;
    assign _5409 = _388[39:32];
    assign _5407 = 4'b0100;
    assign _5406 = _4643[3:0];
    assign _5408 = _5406 == _5407;
    assign _5410 = _5408 ? _5354 : _5409;
    assign _5404 = _388[47:40];
    assign _5402 = 4'b0101;
    assign _5401 = _4643[3:0];
    assign _5403 = _5401 == _5402;
    assign _5405 = _5403 ? _5354 : _5404;
    assign _5399 = _388[55:48];
    assign _5397 = 4'b0110;
    assign _5396 = _4643[3:0];
    assign _5398 = _5396 == _5397;
    assign _5400 = _5398 ? _5354 : _5399;
    assign _5394 = _388[63:56];
    assign _5392 = 4'b0111;
    assign _5391 = _4643[3:0];
    assign _5393 = _5391 == _5392;
    assign _5395 = _5393 ? _5354 : _5394;
    assign _5389 = _388[71:64];
    assign _5386 = _4643[3:0];
    assign _5388 = _5386 == _2159;
    assign _5390 = _5388 ? _5354 : _5389;
    assign _5384 = _388[79:72];
    assign _5382 = 4'b1001;
    assign _5381 = _4643[3:0];
    assign _5383 = _5381 == _5382;
    assign _5385 = _5383 ? _5354 : _5384;
    assign _5379 = _388[87:80];
    assign _5377 = 4'b1010;
    assign _5376 = _4643[3:0];
    assign _5378 = _5376 == _5377;
    assign _5380 = _5378 ? _5354 : _5379;
    assign _5374 = _388[95:88];
    assign _5372 = 4'b1011;
    assign _5371 = _4643[3:0];
    assign _5373 = _5371 == _5372;
    assign _5375 = _5373 ? _5354 : _5374;
    assign _5369 = _388[103:96];
    assign _5367 = 4'b1100;
    assign _5366 = _4643[3:0];
    assign _5368 = _5366 == _5367;
    assign _5370 = _5368 ? _5354 : _5369;
    assign _5364 = _388[111:104];
    assign _5362 = 4'b1101;
    assign _5361 = _4643[3:0];
    assign _5363 = _5361 == _5362;
    assign _5365 = _5363 ? _5354 : _5364;
    assign _5359 = _388[119:112];
    assign _5357 = 4'b1110;
    assign _5356 = _4643[3:0];
    assign _5358 = _5356 == _5357;
    assign _5360 = _5358 ? _5354 : _5359;
    assign _171 = host_pkt_wdata;
    assign _4176 = _4172 ? _171 : _4175;
    assign _172 = _4176;
    always @(posedge _395) begin
        if (_393)
            _4175 <= _429;
        else
            _4175 <= _172;
    end
    assign _4189 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _173 = _4189;
    always @(posedge _395) begin
        if (_393)
            f_pkt_wd1 <= _429;
        else
            f_pkt_wd1 <= _173;
    end
    assign _4202 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _174 = _4202;
    always @(posedge _395) begin
        if (_393)
            f_pkt_wd0 <= _429;
        else
            f_pkt_wd0 <= _174;
    end
    always @* begin
        case (_2381)
        0:
            _5354 <= f_pkt_wd0;
        1:
            _5354 <= f_pkt_wd1;
        2:
            _5354 <= _4175;
        default:
            _5354 <= _4175;
        endcase
    end
    assign _5353 = _388[127:120];
    assign _5351 = 4'b1111;
    assign _5350 = _4643[3:0];
    assign _5352 = _5350 == _5351;
    assign _5355 = _5352 ? _5354 : _5353;
    assign _5431 = { _5355,
                     _5360,
                     _5365,
                     _5370,
                     _5375,
                     _5380,
                     _5385,
                     _5390,
                     _5395,
                     _5400,
                     _5405,
                     _5410,
                     _5415,
                     _5420,
                     _5425,
                     _5430 };
    assign _5432 = f_store_we ? _169 : _5431;
    always @(posedge _395) begin
        if (_5433)
            _5434[_5349] <= _5432;
    end
    assign _5347 = f_beat[1:0];
    assign _176 = host_start_loc;
    assign _4215 = _1681[110:105];
    assign _4214 = _1675[110:105];
    assign _4213 = _1669[110:105];
    assign _4212 = _1244[110:105];
    always @* begin
        case (f_winner)
        0:
            _4216 <= _4212;
        1:
            _4216 <= _4213;
        2:
            _4216 <= _4214;
        default:
            _4216 <= _4215;
        endcase
    end
    assign _4217 = _4216 == _2181;
    assign _4218 = ~ _4217;
    assign _4219 = _4218 ? _4216 : _2181;
    assign _178 = host_recover_loc;
    assign _4206 = _2345 ? _178 : _4205;
    assign _179 = _4206;
    always @(posedge _395) begin
        if (_393)
            _4205 <= _3855;
        else
            _4205 <= _179;
    end
    assign f_policy = _1326[59:58];
    assign _4209 = f_policy == _2564;
    assign _4210 = _4209 ? _4205 : _2181;
    assign _4211 = f_viol_now ? _4210 : _2181;
    assign _4220 = _2114 ? _4219 : _4211;
    assign _4207 = _1220 == _2564;
    assign _4221 = _4207 ? _4220 : _2181;
    assign _4222 = _2345 ? _176 : _4221;
    assign _180 = _4222;
    always @(posedge _395) begin
        if (_393)
            _2181 <= _3855;
        else
            _2181 <= _180;
    end
    assign _5348 = { _2181,
                     _5347 };
    assign _4226 = f_sw_cnt + _3555;
    assign _4224 = _3542 ? _2534 : f_sw_cnt;
    assign _4227 = f_sweeping ? _4226 : _4224;
    assign _181 = _4227;
    always @(posedge _395) begin
        if (_393)
            f_sw_cnt <= _2534;
        else
            f_sw_cnt <= _181;
    end
    assign _5345 = f_sw_cnt[11:4];
    assign _183 = host_rec_waddr;
    always @* begin
        case (_2381)
        0:
            _4643 <= f_pkt_wa0;
        1:
            _4643 <= f_pkt_wa1;
        2:
            _4643 <= _4240;
        default:
            _4643 <= _4240;
        endcase
    end
    assign _4640 = f_pkt_addr0[11:0];
    assign _4231 = f_pkt_addr0[11:0];
    assign _4232 = f_pkt_acc0 ? _4231 : f_pkt_wa0;
    assign _184 = _4232;
    always @(posedge _395) begin
        if (_393)
            f_pkt_wa0 <= _2579;
        else
            f_pkt_wa0 <= _184;
    end
    assign _4641 = f_pkt_tx_req0 ? _4640 : f_pkt_wa0;
    assign _4637 = f_pkt_addr1[11:0];
    assign _4236 = f_pkt_addr1[11:0];
    assign _4237 = f_pkt_acc1 ? _4236 : f_pkt_wa1;
    assign _185 = _4237;
    always @(posedge _395) begin
        if (_393)
            f_pkt_wa1 <= _2579;
        else
            f_pkt_wa1 <= _185;
    end
    assign _4638 = f_pkt_tx_req1 ? _4637 : f_pkt_wa1;
    assign _4241 = _4172 ? _188 : _4240;
    assign _186 = _4241;
    always @(posedge _395) begin
        if (_393)
            _4240 <= _2579;
        else
            _4240 <= _186;
    end
    assign _4639 = f_pkt_g1 ? _4638 : _4240;
    assign _4642 = f_pkt_g0 ? _4641 : _4639;
    assign _2377 = ~ _2376;
    assign _4306 = _2381 == _2564;
    assign _4307 = f_rmw_go & _4306;
    assign _4303 = ~ _4244;
    assign _4304 = f_pkt_gh & _4303;
    assign _4308 = _4304 | _4307;
    assign _4310 = _4308 ? _2250 : _4297;
    assign _4171 = ~ f_sweeping;
    assign _188 = host_pkt_addr;
    assign _2302 = { gnd,
                     _188 };
    assign _2305 = _2302 < _2304;
    assign _2306 = _190 & _2305;
    assign _190 = host_pkt_we;
    assign _4245 = _4172 ? _190 : _4244;
    assign _191 = _4245;
    always @(posedge _395) begin
        if (_393)
            _4244 <= _2250;
        else
            _4244 <= _191;
    end
    assign _4299 = ~ _4244;
    assign _4300 = f_pkt_gh & _4299;
    assign _192 = _4300;
    always @(posedge _395) begin
        if (_393)
            _427 <= _2250;
        else
            _427 <= _192;
    end
    assign _4301 = _4297 | _427;
    assign _193 = _4301;
    assign _2307 = _193 | _2306;
    assign _2308 = _195 & _2307;
    assign _4169 = ~ _2308;
    assign _195 = host_pkt_req;
    assign _4170 = _195 & _4169;
    assign _4172 = _4170 & _4171;
    assign _4312 = _4172 ? _2252 : _4310;
    assign _4314 = f_spec_we ? _2250 : _4312;
    assign _196 = _4314;
    always @(posedge _395) begin
        if (_393)
            _4297 <= _2250;
        else
            _4297 <= _196;
    end
    assign _4292 = f_pkt_tx_req1 | _4291;
    assign _4293 = ~ _4292;
    assign _4269 = f_pkt_tx_req0 | _4268;
    assign _4270 = ~ _4269;
    assign _4271 = _4248 & _4270;
    assign _4294 = _4271 & _4293;
    assign f_pkt_gh = _4294 & _4297;
    assign _5339 = f_pkt_gh & _4244;
    assign _5337 = f_pkt_g1 & _4291;
    assign _4264 = ~ _4263;
    assign _4259 = ~ _4258;
    assign _5319 = ~ _375;
    assign _5320 = _380 & _5319;
    assign _5321 = _5320 | _1025;
    assign _5324 = _5321 ? _2563 : _2564;
    assign _5312 = ~ _1047;
    assign _5313 = _1039 & _5312;
    assign _5314 = _494 | _5313;
    assign _5315 = _5314 | _5304;
    assign _5317 = _5315 ? _2564 : _5311;
    assign _5298 = g_run_0 + _707;
    assign _5295 = g_run_0 + _707;
    assign _5291 = vdd == g_last_0;
    assign _5289 = g_run_0 == _666;
    assign _5290 = ~ _5289;
    assign _5292 = _5290 & _5291;
    assign _5296 = _5292 ? _5295 : _707;
    assign _5287 = _357 == _2564;
    assign _5299 = _5287 ? _5298 : _5296;
    assign _5300 = _5299 == _206;
    assign _5281 = g_run_0 + _707;
    assign _5277 = gnd == g_last_0;
    assign _5275 = g_run_0 == _666;
    assign _5276 = ~ _5275;
    assign _5278 = _5276 & _5277;
    assign _5282 = _5278 ? _5281 : _707;
    assign _5273 = _357 == _2564;
    assign _5284 = _5273 ? _666 : _5282;
    assign _5285 = _5284 == _206;
    assign _5301 = _697 ? _5300 : _5285;
    assign _5302 = _674 & _5301;
    assign _5303 = ~ _5302;
    assign _5269 = g_left_0 == _3745;
    assign _5267 = g_left_0 == _3855;
    assign _5270 = _3798 ? _5269 : _5267;
    assign _5262 = g_cnt_0 + _5474;
    assign _5263 = _5262 == _1003;
    assign _5260 = g_cnt_0 == _1003;
    assign _5264 = _1005 ? _5263 : _5260;
    assign _5258 = ~ _706;
    assign _5259 = _649 & _5258;
    assign _5265 = _5259 & _5264;
    assign _5271 = _5265 & _5270;
    assign _5304 = _5271 & _5303;
    assign _5306 = _5304 ? _2479 : _5257;
    assign _5308 = _706 ? _3383 : _5306;
    assign _5254 = _1047 ? _5252 : _2479;
    assign _5248 = _486 & _484;
    assign _5250 = _5248 ? _2564 : g_mode_0;
    assign _5252 = _1027 ? _2564 : _5250;
    assign _5255 = _1039 ? _5254 : _5252;
    assign _4345 = _1047 ? _4344 : _4317;
    assign _4346 = _1039 ? _4345 : _4317;
    assign _197 = _4346;
    always @(posedge _395) begin
        if (_393)
            _4317 <= _2250;
        else
            _4317 <= _197;
    end
    assign _4358 = ~ _4344;
    assign _4356 = ~ f_lane0_out;
    assign _4357 = _4344 ? f_lane0_out : _4356;
    always @* begin
        case (_371)
        0:
            _4359 <= _4344;
        1:
            _4359 <= _4357;
        2:
            _4359 <= _4358;
        default:
            _4359 <= _4344;
        endcase
    end
    assign _4360 = _1047 ? _4359 : _2252;
    assign _4361 = _1039 ? _4360 : f_lane0_out;
    assign _4353 = ~ _1038;
    assign _4350 = _371 == _2564;
    assign _4347 = ~ _380;
    assign _4348 = _461 & _4347;
    assign _4351 = _4348 & _4350;
    assign _4352 = _4351 & _648;
    assign _4354 = _4352 & _4353;
    assign _4362 = _4354 ? _4317 : _4361;
    assign _4364 = _664 ? _2252 : _4362;
    assign _4366 = _1022 ? _2252 : _4364;
    assign _4368 = _456 ? _2252 : _4366;
    assign _4370 = _454 ? _2252 : _4368;
    assign _198 = _4370;
    always @(posedge _395) begin
        if (_393)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _198;
    end
    assign _662 = _477 == f_lane0_out;
    assign _663 = ~ _662;
    assign _656 = _371 == _2564;
    assign _657 = ~ _656;
    assign _653 = ~ _375;
    assign _200 = host_lane0_readback;
    assign _650 = ~ _380;
    assign _651 = _461 & _650;
    assign _652 = _651 & _200;
    assign _654 = _652 & _653;
    assign _658 = _654 & _657;
    assign _659 = _658 & _648;
    assign _664 = _659 & _663;
    assign _5257 = _664 ? _3383 : _5255;
    assign _626 = _620 == _2097;
    assign _623 = _541 == _620;
    assign _614 = _369[15:2];
    assign _615 = { _3383,
                    _614 };
    assign _611 = _369[15:1];
    assign _612 = { _2250,
                    _611 };
    assign _616 = _612 + _615;
    assign _608 = _369[15:1];
    assign _609 = { _2250,
                    _608 };
    assign _606 = _380 & _488;
    assign _617 = _606 ? _616 : _609;
    always @(posedge _395) begin
        if (_393)
            _620 <= _2097;
        else
            _620 <= _617;
    end
    assign _621 = g_ph_0 == _620;
    assign _605 = ~ _604;
    assign _622 = _605 & _621;
    assign _597 = ~ g_hoff_0;
    assign _574 = _571[17:0];
    assign _570 = 19'b0000000000000000000;
    assign _568 = _504 + _506;
    always @(posedge _395) begin
        if (_393)
            _571 <= _570;
        else
            _571 <= _568;
    end
    assign _572 = _571[18:18];
    assign _573 = ~ _572;
    assign _575 = { _573,
                    _574 };
    assign _566 = _558[17:0];
    assign _564 = _558[18:18];
    assign _565 = ~ _564;
    assign _567 = { _565,
                    _566 };
    assign _576 = _567 < _575;
    assign _561 = _558[17:0];
    assign _556 = ~ _535;
    assign _555 = ~ _554;
    assign _557 = _555 & _556;
    assign _551 = { gnd,
                    g_ph_0 };
    assign _544 = g_ph_0 == _2097;
    assign _545 = { _544,
                    _544 };
    assign _546 = { _545,
                    _545 };
    assign _547 = { _546,
                    _546 };
    assign _548 = { _547,
                    _547 };
    assign _549 = { _548,
                    _544 };
    assign _542 = { gnd,
                    _541 };
    assign _550 = _542 | _549;
    assign _534 = ~ _533;
    assign _5244 = ~ g_hoff_0;
    assign _5241 = _486 & _484;
    assign _5242 = _5241 & _488;
    assign _5243 = _5242 ? _533 : g_hoff_0;
    assign _600 = _584 < g_ph_0;
    assign _601 = ~ _600;
    assign _541 = g_ph_0 - _5474;
    assign _5227 = g_ph_0 + _5474;
    assign _5228 = _604 ? _5227 : g_ph_0;
    assign _5229 = _598 ? _541 : _5228;
    assign _5231 = _491 ? _2097 : _5229;
    assign _5233 = _5231 + _5474;
    assign _4402 = _4398 == _2054;
    assign _4394 = { gnd,
                     _369 };
    always @(posedge _395) begin
        if (_393)
            _4397 <= _2054;
        else
            _4397 <= _4394;
    end
    assign _4389 = 17'b00000000000000001;
    assign _4388 = { gnd,
                     _369 };
    assign _4390 = _4388 - _4389;
    always @(posedge _395) begin
        if (_393)
            _4393 <= _2054;
        else
            _4393 <= _4390;
    end
    assign _202 = host_lane0_div_frac;
    assign _4406 = { gnd,
                     _202 };
    assign _4408 = _4407[7:0];
    assign _4409 = _4404 ? _4408 : _4379;
    assign _4410 = _4376 ? _4409 : _4379;
    assign _4412 = _456 ? _429 : _4410;
    assign _203 = _4412;
    always @(posedge _395) begin
        if (_393)
            _4379 <= _429;
        else
            _4379 <= _203;
    end
    assign _4405 = { gnd,
                     _4379 };
    assign _4407 = _4405 + _4406;
    assign _4413 = _4407[8:8];
    assign _4414 = _4404 ? _4413 : g_extra;
    assign _4415 = _4376 ? _4414 : g_extra;
    assign _4417 = _456 ? _2250 : _4415;
    assign _204 = _4417;
    always @(posedge _395) begin
        if (_393)
            g_extra <= _2250;
        else
            g_extra <= _204;
    end
    assign _4398 = g_extra ? _4397 : _4393;
    assign _4384 = { gnd,
                     g_ph_0 };
    assign _4399 = _4384 == _4398;
    assign _4382 = ~ _604;
    assign _4381 = ~ _598;
    assign _4383 = _4381 & _4382;
    assign _4400 = _4383 & _4399;
    assign _4403 = _491 ? _4402 : _4400;
    assign _4380 = ~ _375;
    assign _4404 = _4380 & _4403;
    assign _5235 = _4404 ? _2097 : _5233;
    assign _4375 = ~ _375;
    assign _5224 = ~ _2420;
    assign _5217 = _4263 ? _2252 : _4258;
    assign _2225 = ~ _2224;
    assign _2218 = g_bitpos_0 == _666;
    assign _206 = host_lane0_stuff_len;
    assign _5206 = g_run_0 + _707;
    assign _5207 = _697 ? _5206 : _666;
    assign _5202 = g_run_0 + _707;
    assign _5198 = _697 == g_last_0;
    assign _5196 = g_run_0 == _666;
    assign _5197 = ~ _5196;
    assign _5199 = _5197 & _5198;
    assign _5203 = _5199 ? _5202 : _707;
    assign _5194 = _357 == _2564;
    assign _5208 = _5194 ? _5207 : _5203;
    assign _5209 = _706 ? _5192 : _5208;
    assign _5188 = g_run_0 + _707;
    assign _5189 = _4344 ? _5188 : _666;
    assign _5184 = g_run_0 + _707;
    assign _5180 = _4344 == g_last_0;
    assign _5178 = g_run_0 == _666;
    assign _5179 = ~ _5178;
    assign _5181 = _5179 & _5180;
    assign _5185 = _5181 ? _5184 : _707;
    assign _5176 = _357 == _2564;
    assign _5190 = _5176 ? _5189 : _5185;
    assign _4433 = _4432 ? _4430 : g_lim;
    assign _4434 = g_len_cap ? _4433 : g_lim;
    assign _207 = _4434;
    always @(posedge _395) begin
        if (_393)
            g_lim <= _429;
        else
            g_lim <= _207;
    end
    assign _1002 = { _429,
                     g_lim };
    assign _209 = host_lane0_frame_bits;
    assign _3776 = g_sr[14:0];
    assign _3777 = { _3776,
                     _697 };
    assign _4435 = _990 ? _3777 : g_sr;
    assign _4436 = _706 ? g_sr : _4435;
    assign _4437 = _649 ? _4436 : g_sr;
    assign _4439 = _456 ? _2097 : _4437;
    assign _210 = _4439;
    always @(posedge _395) begin
        if (_393)
            g_sr <= _2097;
        else
            g_sr <= _210;
    end
    assign _4425 = g_sr[3:0];
    assign _212 = host_lane0_len_max;
    assign _4426 = _212 < _4425;
    assign _4427 = _4426 ? _212 : _4425;
    assign _4429 = { _2250,
                     _4427,
                     _666 };
    assign _4423 = { _3383,
                     _334 };
    assign _4430 = _4423 + _4429;
    assign _4431 = { _429,
                     _4430 };
    assign _4432 = _4431 < _209;
    assign _4460 = _4432 ? _2252 : g_len_known;
    assign _4446 = g_cnt_0[5:0];
    assign _4447 = _4446 == _341;
    assign _4442 = g_cnt_0[15:6];
    assign _4444 = _4442 == _2531;
    assign _4440 = ~ _343;
    assign _214 = host_lane0_len_en;
    assign _4441 = _214 & _4440;
    assign _4445 = _4441 & _4444;
    assign _4448 = _4445 & _4447;
    assign _4450 = _4448 ? _2252 : g_len_cap;
    assign _4451 = _1005 ? _4450 : g_len_cap;
    assign _4452 = _990 ? _4451 : g_len_cap;
    assign _4453 = _706 ? g_len_cap : _4452;
    assign _4454 = _649 ? _4453 : g_len_cap;
    assign _4456 = g_len_cap ? _2250 : _4454;
    assign _4458 = _456 ? _2250 : _4456;
    assign _215 = _4458;
    always @(posedge _395) begin
        if (_393)
            g_len_cap <= _2250;
        else
            g_len_cap <= _215;
    end
    assign _4461 = g_len_cap ? _4460 : g_len_known;
    assign _4463 = _456 ? _2250 : _4461;
    assign _216 = _4463;
    always @(posedge _395) begin
        if (_393)
            g_len_known <= _2250;
        else
            g_len_known <= _216;
    end
    assign _1003 = g_len_known ? _1002 : _209;
    assign _5168 = g_cnt_0 + _5474;
    assign _5169 = _1005 ? _5168 : _5166;
    assign _5170 = _990 ? _5169 : _5166;
    assign _5143 = _706 ? _5142 : _697;
    assign _4341 = _4333[7:7];
    assign _4340 = _4333[6:6];
    assign _4339 = _4333[5:5];
    assign _4338 = _4333[4:4];
    assign _4337 = _4333[3:3];
    assign _4336 = _4333[2:2];
    assign _4335 = _4333[1:1];
    assign _4331 = _4323[7:7];
    assign _4330 = _4323[6:6];
    assign _4329 = _4323[5:5];
    assign _4328 = _4323[4:4];
    assign _4327 = _4323[3:3];
    assign _4326 = _4323[2:2];
    assign _4325 = _4323[1:1];
    assign _4474 = f_pkt_g0 & f_pkt_tx_req0;
    assign _4476 = _4471 ? _2250 : _4474;
    assign _4478 = _4469 ? _2250 : _4476;
    assign _217 = _4478;
    always @(posedge _395) begin
        if (_393)
            _4263 <= _2250;
        else
            _4263 <= _217;
    end
    assign _4482 = _4263 ? _450 : _4481;
    assign _218 = _4482;
    always @(posedge _395) begin
        if (_393)
            _4481 <= _429;
        else
            _4481 <= _218;
    end
    assign _219 = _4481;
    assign _4318 = ~ _380;
    assign _4319 = _382 & _4318;
    assign _4320 = _4319 ? _219 : _4061;
    assign _220 = _4258;
    assign _2223 = ~ _220;
    assign _5049 = _329 + _3745;
    assign _5047 = _329 - _3745;
    assign _5050 = _3867 ? _5049 : _5047;
    assign _1072 = _329 == _1069;
    assign _3866 = ~ _1072;
    assign _3863 = ~ _327;
    assign _222 = host_tx_push;
    assign _3864 = _222 & _3863;
    assign _5043 = _4719 ? _1102 : _2250;
    assign _1179 = _309 & _323;
    assign _1180 = ~ _1179;
    assign _1173 = ~ _1133;
    assign _1167 = g_bitpos + _707;
    assign _1162 = ~ _934;
    assign g_tx_bit = _1152 & _1160;
    assign _1163 = g_tx_bit & _1162;
    assign _1164 = _1163 & g_data_left;
    assign _1165 = _1127 | _1164;
    assign _1168 = _1165 ? _1167 : g_bitpos;
    assign _1170 = _1168 == _666;
    assign _1171 = ~ _1170;
    assign _1136 = _1135 & _323;
    assign _1172 = _1136 & _1171;
    assign _1174 = _1172 & _1173;
    always @(posedge _395) begin
        if (_393)
            _1177 <= _2250;
        else
            _1177 <= _1174;
    end
    assign _1132 = g_bitpos == _2312;
    assign _1123 = g_cnt[5:0];
    assign _1124 = _1123 < _238;
    assign _1125 = ~ _1124;
    assign _1119 = g_cnt[15:6];
    assign _1121 = _1119 == _2531;
    assign _1122 = ~ _1121;
    assign _1126 = _1122 | _1125;
    assign _5031 = ~ _319;
    assign _5032 = _323 & _5031;
    assign _5033 = _5032 | _1138;
    assign _5036 = _5033 ? _2563 : _2564;
    assign _5024 = ~ _1160;
    assign _5025 = _1152 & _5024;
    assign _5026 = _753 | _5025;
    assign _5027 = _5026 | _5016;
    assign _5029 = _5027 ? _2564 : _5023;
    assign _5010 = g_run + _707;
    assign _5007 = g_run + _707;
    assign _5003 = vdd == g_last;
    assign _5001 = g_run == _666;
    assign _5002 = ~ _5001;
    assign _5004 = _5002 & _5003;
    assign _5008 = _5004 ? _5007 : _707;
    assign _4999 = _301 == _2564;
    assign _5011 = _4999 ? _5010 : _5008;
    assign _5012 = _5011 == _230;
    assign _4993 = g_run + _707;
    assign _4989 = gnd == g_last;
    assign _4987 = g_run == _666;
    assign _4988 = ~ _4987;
    assign _4990 = _4988 & _4989;
    assign _4994 = _4990 ? _4993 : _707;
    assign _4985 = _301 == _2564;
    assign _4996 = _4985 ? _666 : _4994;
    assign _4997 = _4996 == _230;
    assign _5013 = _952 ? _5012 : _4997;
    assign _5014 = _929 & _5013;
    assign _5015 = ~ _5014;
    assign _4981 = g_left == _3745;
    assign _4979 = g_left == _3855;
    assign _4982 = _3722 ? _4981 : _4979;
    assign _4974 = g_cnt + _5474;
    assign _4975 = _4974 == _1116;
    assign _4972 = g_cnt == _1116;
    assign _4976 = _1118 ? _4975 : _4972;
    assign _4970 = ~ _961;
    assign _4971 = _904 & _4970;
    assign _4977 = _4971 & _4976;
    assign _4983 = _4977 & _4982;
    assign _5016 = _4983 & _5015;
    assign _5018 = _5016 ? _2479 : _4969;
    assign _5020 = _961 ? _3383 : _5018;
    assign _4966 = _1160 ? _4964 : _2479;
    assign _4960 = _745 & _743;
    assign _4962 = _4960 ? _2564 : g_mode;
    assign _4964 = _1140 ? _2564 : _4962;
    assign _4967 = _1152 ? _4966 : _4964;
    assign _4513 = _1160 ? _4512 : _4485;
    assign _4514 = _1152 ? _4513 : _4485;
    assign _223 = _4514;
    always @(posedge _395) begin
        if (_393)
            _4485 <= _2250;
        else
            _4485 <= _223;
    end
    assign _4526 = ~ _4512;
    assign _4524 = ~ f_lane1_out;
    assign _4525 = _4512 ? f_lane1_out : _4524;
    always @* begin
        case (_317)
        0:
            _4527 <= _4512;
        1:
            _4527 <= _4525;
        2:
            _4527 <= _4526;
        default:
            _4527 <= _4512;
        endcase
    end
    assign _4528 = _1160 ? _4527 : _2252;
    assign _4529 = _1152 ? _4528 : f_lane1_out;
    assign _4521 = ~ _1151;
    assign _4518 = _317 == _2564;
    assign _4515 = ~ _323;
    assign _4516 = _723 & _4515;
    assign _4519 = _4516 & _4518;
    assign _4520 = _4519 & _903;
    assign _4522 = _4520 & _4521;
    assign _4530 = _4522 ? _4485 : _4529;
    assign _4532 = _919 ? _2252 : _4530;
    assign _4534 = _1135 ? _2252 : _4532;
    assign _4536 = _718 ? _2252 : _4534;
    assign _4538 = _716 ? _2252 : _4536;
    assign _224 = _4538;
    always @(posedge _395) begin
        if (_393)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _224;
    end
    assign _917 = _736 == f_lane1_out;
    assign _918 = ~ _917;
    assign _881 = _875 == _2097;
    assign _878 = _796 == _875;
    assign _869 = _313[15:2];
    assign _870 = { _3383,
                    _869 };
    assign _866 = _313[15:1];
    assign _867 = { _2250,
                    _866 };
    assign _871 = _867 + _870;
    assign _863 = _313[15:1];
    assign _864 = { _2250,
                    _863 };
    assign _861 = _323 & _747;
    assign _872 = _861 ? _871 : _864;
    always @(posedge _395) begin
        if (_393)
            _875 <= _2097;
        else
            _875 <= _872;
    end
    assign _876 = g_ph == _875;
    assign _860 = ~ _859;
    assign _877 = _860 & _876;
    assign _852 = ~ g_hoff;
    assign _829 = _826[17:0];
    assign _823 = _763 + _765;
    always @(posedge _395) begin
        if (_393)
            _826 <= _570;
        else
            _826 <= _823;
    end
    assign _827 = _826[18:18];
    assign _828 = ~ _827;
    assign _830 = { _828,
                    _829 };
    assign _821 = _813[17:0];
    assign _819 = _813[18:18];
    assign _820 = ~ _819;
    assign _822 = { _820,
                    _821 };
    assign _831 = _822 < _830;
    assign _816 = _813[17:0];
    assign _811 = ~ _791;
    assign _810 = ~ _809;
    assign _812 = _810 & _811;
    assign _806 = { gnd,
                    g_ph };
    assign _799 = g_ph == _2097;
    assign _800 = { _799,
                    _799 };
    assign _801 = { _800,
                    _800 };
    assign _802 = { _801,
                    _801 };
    assign _803 = { _802,
                    _802 };
    assign _804 = { _803,
                    _799 };
    assign _797 = { gnd,
                    _796 };
    assign _805 = _797 | _804;
    assign _790 = ~ _789;
    assign _4956 = ~ g_hoff;
    assign _4953 = _745 & _743;
    assign _4954 = _4953 & _747;
    assign _4955 = _4954 ? _789 : g_hoff;
    assign _855 = _839 < g_ph;
    assign _856 = ~ _855;
    assign _796 = g_ph - _5474;
    assign _4939 = g_ph + _5474;
    assign _4940 = _859 ? _4939 : g_ph;
    assign _4941 = _853 ? _796 : _4940;
    assign _4943 = _750 ? _2097 : _4941;
    assign _4945 = _4943 + _5474;
    assign _4570 = _4566 == _2054;
    assign _4562 = { gnd,
                     _313 };
    always @(posedge _395) begin
        if (_393)
            _4565 <= _2054;
        else
            _4565 <= _4562;
    end
    assign _4556 = { gnd,
                     _313 };
    assign _4558 = _4556 - _4389;
    always @(posedge _395) begin
        if (_393)
            _4561 <= _2054;
        else
            _4561 <= _4558;
    end
    assign _226 = host_lane1_div_frac;
    assign _4574 = { gnd,
                     _226 };
    assign _4576 = _4575[7:0];
    assign _4577 = _4572 ? _4576 : _4547;
    assign _4578 = _4544 ? _4577 : _4547;
    assign _4580 = _718 ? _429 : _4578;
    assign _227 = _4580;
    always @(posedge _395) begin
        if (_393)
            _4547 <= _429;
        else
            _4547 <= _227;
    end
    assign _4573 = { gnd,
                     _4547 };
    assign _4575 = _4573 + _4574;
    assign _4581 = _4575[8:8];
    assign _4582 = _4572 ? _4581 : g_extra_0;
    assign _4583 = _4544 ? _4582 : g_extra_0;
    assign _4585 = _718 ? _2250 : _4583;
    assign _228 = _4585;
    always @(posedge _395) begin
        if (_393)
            g_extra_0 <= _2250;
        else
            g_extra_0 <= _228;
    end
    assign _4566 = g_extra_0 ? _4565 : _4561;
    assign _4552 = { gnd,
                     g_ph };
    assign _4567 = _4552 == _4566;
    assign _4550 = ~ _859;
    assign _4549 = ~ _853;
    assign _4551 = _4549 & _4550;
    assign _4568 = _4551 & _4567;
    assign _4571 = _750 ? _4570 : _4568;
    assign _4548 = ~ _319;
    assign _4572 = _4548 & _4571;
    assign _4947 = _4572 ? _2097 : _4945;
    assign _4543 = ~ _319;
    assign _4936 = ~ _2396;
    assign _4929 = _4286 ? _2252 : _4281;
    assign _2241 = ~ _2240;
    assign _2234 = g_bitpos == _666;
    assign _230 = host_lane1_stuff_len;
    assign _4918 = g_run + _707;
    assign _4919 = _952 ? _4918 : _666;
    assign _4914 = g_run + _707;
    assign _4910 = _952 == g_last;
    assign _4908 = g_run == _666;
    assign _4909 = ~ _4908;
    assign _4911 = _4909 & _4910;
    assign _4915 = _4911 ? _4914 : _707;
    assign _4906 = _301 == _2564;
    assign _4920 = _4906 ? _4919 : _4915;
    assign _4921 = _961 ? _4904 : _4920;
    assign _4900 = g_run + _707;
    assign _4901 = _4512 ? _4900 : _666;
    assign _4896 = g_run + _707;
    assign _4892 = _4512 == g_last;
    assign _4890 = g_run == _666;
    assign _4891 = ~ _4890;
    assign _4893 = _4891 & _4892;
    assign _4897 = _4893 ? _4896 : _707;
    assign _4888 = _301 == _2564;
    assign _4902 = _4888 ? _4901 : _4897;
    assign _4601 = _4600 ? _4598 : g_lim_0;
    assign _4602 = g_len_cap_0 ? _4601 : g_lim_0;
    assign _231 = _4602;
    always @(posedge _395) begin
        if (_393)
            g_lim_0 <= _429;
        else
            g_lim_0 <= _231;
    end
    assign _1115 = { _429,
                     g_lim_0 };
    assign _233 = host_lane1_frame_bits;
    assign _3700 = g_sr_0[14:0];
    assign _3701 = { _3700,
                     _952 };
    assign _4603 = _1103 ? _3701 : g_sr_0;
    assign _4604 = _961 ? g_sr_0 : _4603;
    assign _4605 = _904 ? _4604 : g_sr_0;
    assign _4607 = _718 ? _2097 : _4605;
    assign _234 = _4607;
    always @(posedge _395) begin
        if (_393)
            g_sr_0 <= _2097;
        else
            g_sr_0 <= _234;
    end
    assign _4593 = g_sr_0[3:0];
    assign _236 = host_lane1_len_max;
    assign _4594 = _236 < _4593;
    assign _4595 = _4594 ? _236 : _4593;
    assign _4597 = { _2250,
                     _4595,
                     _666 };
    assign _238 = host_lane1_skip;
    assign _4591 = { _3383,
                     _238 };
    assign _4598 = _4591 + _4597;
    assign _4599 = { _429,
                     _4598 };
    assign _4600 = _4599 < _233;
    assign _4628 = _4600 ? _2252 : g_len_known_0;
    assign _4614 = g_cnt[5:0];
    assign _4615 = _4614 == _285;
    assign _4610 = g_cnt[15:6];
    assign _4612 = _4610 == _2531;
    assign _4608 = ~ _287;
    assign _240 = host_lane1_len_en;
    assign _4609 = _240 & _4608;
    assign _4613 = _4609 & _4612;
    assign _4616 = _4613 & _4615;
    assign _4618 = _4616 ? _2252 : g_len_cap_0;
    assign _4619 = _1118 ? _4618 : g_len_cap_0;
    assign _4620 = _1103 ? _4619 : g_len_cap_0;
    assign _4621 = _961 ? g_len_cap_0 : _4620;
    assign _4622 = _904 ? _4621 : g_len_cap_0;
    assign _4624 = g_len_cap_0 ? _2250 : _4622;
    assign _4626 = _718 ? _2250 : _4624;
    assign _241 = _4626;
    always @(posedge _395) begin
        if (_393)
            g_len_cap_0 <= _2250;
        else
            g_len_cap_0 <= _241;
    end
    assign _4629 = g_len_cap_0 ? _4628 : g_len_known_0;
    assign _4631 = _718 ? _2250 : _4629;
    assign _242 = _4631;
    always @(posedge _395) begin
        if (_393)
            g_len_known_0 <= _2250;
        else
            g_len_known_0 <= _242;
    end
    assign _1116 = g_len_known_0 ? _1115 : _233;
    assign _4880 = g_cnt + _5474;
    assign _4881 = _1118 ? _4880 : _4878;
    assign _4882 = _1103 ? _4881 : _4878;
    assign _4855 = _961 ? _4854 : _952;
    assign _4509 = _4501[7:7];
    assign _4508 = _4501[6:6];
    assign _4507 = _4501[5:5];
    assign _4506 = _4501[4:4];
    assign _4505 = _4501[3:3];
    assign _4504 = _4501[2:2];
    assign _4503 = _4501[1:1];
    assign _4499 = _4491[7:7];
    assign _4498 = _4491[6:6];
    assign _4497 = _4491[5:5];
    assign _4496 = _4491[4:4];
    assign _4495 = _4491[3:3];
    assign _4494 = _4491[2:2];
    assign _4493 = _4491[1:1];
    assign _449 = _388[127:120];
    assign _448 = _388[119:112];
    assign _447 = _388[111:104];
    assign _446 = _388[103:96];
    assign _445 = _388[95:88];
    assign _444 = _388[87:80];
    assign _443 = _388[79:72];
    assign _442 = _388[71:64];
    assign _441 = _388[63:56];
    assign _440 = _388[55:48];
    assign _439 = _388[47:40];
    assign _438 = _388[39:32];
    assign _437 = _388[31:24];
    assign _436 = _388[23:16];
    assign _435 = _388[15:8];
    assign _434 = _388[7:0];
    assign _4645 = _4644[3:0];
    assign _243 = _4645;
    always @(posedge _395) begin
        if (_393)
            _433 <= _2502;
        else
            _433 <= _243;
    end
    always @* begin
        case (_433)
        0:
            _450 <= _434;
        1:
            _450 <= _435;
        2:
            _450 <= _436;
        3:
            _450 <= _437;
        4:
            _450 <= _438;
        5:
            _450 <= _439;
        6:
            _450 <= _440;
        7:
            _450 <= _441;
        8:
            _450 <= _442;
        9:
            _450 <= _443;
        10:
            _450 <= _444;
        11:
            _450 <= _445;
        12:
            _450 <= _446;
        13:
            _450 <= _447;
        14:
            _450 <= _448;
        default:
            _450 <= _449;
        endcase
    end
    assign _4290 = _309 & _323;
    assign _4291 = _4290 & f_pkt_wv1;
    assign _2394 = f_pkt_addr1 < _2304;
    assign _2395 = ~ _2394;
    assign _2389 = { gnd,
                     _420 };
    assign _245 = host_pkt1_start;
    assign _2388 = { gnd,
                     _245 };
    assign f_pkt_addr1 = _2388 + _2389;
    assign _2391 = f_pkt_addr1[12:12];
    assign _2392 = ~ _2391;
    assign _247 = host_pkt1_len;
    assign _4658 = 12'b000000000001;
    assign _4659 = _420 + _4658;
    assign _4656 = _420 + _4658;
    assign _4654 = f_pkt_g1 & f_pkt_tx_req1;
    assign _4657 = _4654 ? _4656 : _420;
    assign _2383 = _2381 == _2563;
    assign f_pkt_wr1 = f_rmw_go & _2383;
    assign _4647 = f_pkt_wr1 ? _2250 : f_pkt_wv1;
    assign _4649 = f_pkt_acc1 ? _2252 : _4647;
    assign _4651 = f_spec_we ? _2250 : _4649;
    assign _248 = _4651;
    always @(posedge _395) begin
        if (_393)
            f_pkt_wv1 <= _2250;
        else
            f_pkt_wv1 <= _248;
    end
    assign _2365 = ~ f_pkt_wv1;
    assign _2385 = _2365 | f_pkt_wr1;
    assign _2360 = _309 & _323;
    assign f_pkt_push1 = _1178 & _2360;
    assign _2386 = f_pkt_push1 & _2385;
    assign f_pkt_acc1 = _2386 & _2396;
    assign _4660 = f_pkt_acc1 ? _4659 : _4657;
    assign _4662 = _4653 ? _2579 : _4660;
    assign _249 = _4662;
    always @(posedge _395) begin
        if (_393)
            _420 <= _2579;
        else
            _420 <= _249;
    end
    assign _2387 = _420 < _247;
    assign _2393 = _2387 & _2392;
    assign _2396 = _2393 & _2395;
    assign _4287 = ~ _4286;
    assign _4282 = ~ _4281;
    assign _2262 = _745 | _723;
    assign _4670 = _4653 ? _2252 : _4276;
    assign _4672 = _4668 ? _2250 : _4670;
    assign _250 = _4672;
    always @(posedge _395) begin
        if (_393)
            _4276 <= _2250;
        else
            _4276 <= _250;
    end
    assign _4272 = ~ _323;
    assign _4273 = _309 & _4272;
    assign _4277 = _4273 & _4276;
    assign _4278 = _4277 & _2262;
    assign _4283 = _4278 & _4282;
    assign _4288 = _4283 & _4287;
    assign f_pkt_tx_req1 = _4288 & _2396;
    assign _4635 = f_pkt_tx_req1 | _4291;
    assign _4696 = f_pkt_wr0 ? _2250 : f_pkt_wv0;
    assign _415 = 7'b1000000;
    assign _4676 = _415 < _252;
    assign _252 = host_spec_locs;
    assign _4674 = _252 == _2559;
    assign _4677 = _4674 | _4676;
    assign _4679 = _4677 ? _415 : _252;
    assign _4680 = f_spec_we ? _4679 : _417;
    assign _253 = _4680;
    always @(posedge _395) begin
        if (_393)
            _417 <= _415;
        else
            _417 <= _253;
    end
    assign _2304 = { _417,
                     _3855 };
    assign _2418 = f_pkt_addr0 < _2304;
    assign _2419 = ~ _2418;
    assign _2413 = { gnd,
                     _423 };
    assign _255 = host_pkt0_start;
    assign _2412 = { gnd,
                     _255 };
    assign f_pkt_addr0 = _2412 + _2413;
    assign _2415 = f_pkt_addr0[12:12];
    assign _2416 = ~ _2415;
    assign _257 = host_pkt0_len;
    assign _4686 = _423 + _4658;
    assign _4683 = _423 + _4658;
    assign _4681 = f_pkt_g0 & f_pkt_tx_req0;
    assign _4684 = _4681 ? _4683 : _423;
    assign _4687 = f_pkt_acc0 ? _4686 : _4684;
    assign _4689 = _4471 ? _2579 : _4687;
    assign _258 = _4689;
    always @(posedge _395) begin
        if (_393)
            _423 <= _2579;
        else
            _423 <= _258;
    end
    assign _2411 = _423 < _257;
    assign _2417 = _2411 & _2416;
    assign _2420 = _2417 & _2419;
    assign _4692 = f_pkt_g1 ? _2563 : _2564;
    assign _4694 = f_pkt_g0 ? _3383 : _4692;
    assign _259 = _4694;
    always @(posedge _395) begin
        if (_393)
            _2381 <= _3383;
        else
            _2381 <= _259;
    end
    assign _2407 = _2381 == _3383;
    assign f_pkt_wr0 = f_rmw_go & _2407;
    assign _2405 = ~ f_pkt_wv0;
    assign _2409 = _2405 | f_pkt_wr0;
    assign _2400 = _382 & _380;
    assign f_pkt_push0 = _1065 & _2400;
    assign _2410 = f_pkt_push0 & _2409;
    assign f_pkt_acc0 = _2410 & _2420;
    assign _4698 = f_pkt_acc0 ? _2252 : _4696;
    assign _4700 = f_spec_we ? _2250 : _4698;
    assign _260 = _4700;
    always @(posedge _395) begin
        if (_393)
            f_pkt_wv0 <= _2250;
        else
            f_pkt_wv0 <= _260;
    end
    assign _4267 = _382 & _380;
    assign _4268 = _4267 & f_pkt_wv0;
    assign _4632 = f_pkt_tx_req0 | _4268;
    assign _4633 = ~ _4632;
    assign _4634 = _4248 & _4633;
    assign f_pkt_g1 = _4634 & _4635;
    assign _4701 = f_pkt_g1 & f_pkt_tx_req1;
    assign _4703 = _4653 ? _2250 : _4701;
    assign _4705 = _4668 ? _2250 : _4703;
    assign _261 = _4705;
    always @(posedge _395) begin
        if (_393)
            _4286 <= _2250;
        else
            _4286 <= _261;
    end
    assign _4709 = _4286 ? _450 : _4708;
    assign _262 = _4709;
    always @(posedge _395) begin
        if (_393)
            _4708 <= _429;
        else
            _4708 <= _262;
    end
    assign _263 = _4708;
    assign _4058 = _3870 == _3375;
    assign _4059 = _3867 & _4058;
    always @(posedge _395) begin
        if (_393)
            _4060 <= _429;
        else
            if (_4059)
                _4060 <= _3860;
    end
    assign _4052 = _3870 == _3369;
    assign _4053 = _3867 & _4052;
    always @(posedge _395) begin
        if (_393)
            _4054 <= _429;
        else
            if (_4053)
                _4054 <= _3860;
    end
    assign _4046 = _3870 == _3363;
    assign _4047 = _3867 & _4046;
    always @(posedge _395) begin
        if (_393)
            _4048 <= _429;
        else
            if (_4047)
                _4048 <= _3860;
    end
    assign _4040 = _3870 == _3357;
    assign _4041 = _3867 & _4040;
    always @(posedge _395) begin
        if (_393)
            _4042 <= _429;
        else
            if (_4041)
                _4042 <= _3860;
    end
    assign _4034 = _3870 == _3351;
    assign _4035 = _3867 & _4034;
    always @(posedge _395) begin
        if (_393)
            _4036 <= _429;
        else
            if (_4035)
                _4036 <= _3860;
    end
    assign _4028 = _3870 == _3345;
    assign _4029 = _3867 & _4028;
    always @(posedge _395) begin
        if (_393)
            _4030 <= _429;
        else
            if (_4029)
                _4030 <= _3860;
    end
    assign _4022 = _3870 == _3339;
    assign _4023 = _3867 & _4022;
    always @(posedge _395) begin
        if (_393)
            _4024 <= _429;
        else
            if (_4023)
                _4024 <= _3860;
    end
    assign _4016 = _3870 == _3333;
    assign _4017 = _3867 & _4016;
    always @(posedge _395) begin
        if (_393)
            _4018 <= _429;
        else
            if (_4017)
                _4018 <= _3860;
    end
    assign _4010 = _3870 == _3327;
    assign _4011 = _3867 & _4010;
    always @(posedge _395) begin
        if (_393)
            _4012 <= _429;
        else
            if (_4011)
                _4012 <= _3860;
    end
    assign _4004 = _3870 == _3321;
    assign _4005 = _3867 & _4004;
    always @(posedge _395) begin
        if (_393)
            _4006 <= _429;
        else
            if (_4005)
                _4006 <= _3860;
    end
    assign _3998 = _3870 == _3315;
    assign _3999 = _3867 & _3998;
    always @(posedge _395) begin
        if (_393)
            _4000 <= _429;
        else
            if (_3999)
                _4000 <= _3860;
    end
    assign _3992 = _3870 == _3309;
    assign _3993 = _3867 & _3992;
    always @(posedge _395) begin
        if (_393)
            _3994 <= _429;
        else
            if (_3993)
                _3994 <= _3860;
    end
    assign _3986 = _3870 == _3303;
    assign _3987 = _3867 & _3986;
    always @(posedge _395) begin
        if (_393)
            _3988 <= _429;
        else
            if (_3987)
                _3988 <= _3860;
    end
    assign _3980 = _3870 == _3297;
    assign _3981 = _3867 & _3980;
    always @(posedge _395) begin
        if (_393)
            _3982 <= _429;
        else
            if (_3981)
                _3982 <= _3860;
    end
    assign _3974 = _3870 == _3291;
    assign _3975 = _3867 & _3974;
    always @(posedge _395) begin
        if (_393)
            _3976 <= _429;
        else
            if (_3975)
                _3976 <= _3860;
    end
    assign _3968 = _3870 == _3285;
    assign _3969 = _3867 & _3968;
    always @(posedge _395) begin
        if (_393)
            _3970 <= _429;
        else
            if (_3969)
                _3970 <= _3860;
    end
    assign _3962 = _3870 == _3279;
    assign _3963 = _3867 & _3962;
    always @(posedge _395) begin
        if (_393)
            _3964 <= _429;
        else
            if (_3963)
                _3964 <= _3860;
    end
    assign _3956 = _3870 == _3273;
    assign _3957 = _3867 & _3956;
    always @(posedge _395) begin
        if (_393)
            _3958 <= _429;
        else
            if (_3957)
                _3958 <= _3860;
    end
    assign _3950 = _3870 == _3267;
    assign _3951 = _3867 & _3950;
    always @(posedge _395) begin
        if (_393)
            _3952 <= _429;
        else
            if (_3951)
                _3952 <= _3860;
    end
    assign _3944 = _3870 == _3261;
    assign _3945 = _3867 & _3944;
    always @(posedge _395) begin
        if (_393)
            _3946 <= _429;
        else
            if (_3945)
                _3946 <= _3860;
    end
    assign _3938 = _3870 == _3255;
    assign _3939 = _3867 & _3938;
    always @(posedge _395) begin
        if (_393)
            _3940 <= _429;
        else
            if (_3939)
                _3940 <= _3860;
    end
    assign _3932 = _3870 == _3249;
    assign _3933 = _3867 & _3932;
    always @(posedge _395) begin
        if (_393)
            _3934 <= _429;
        else
            if (_3933)
                _3934 <= _3860;
    end
    assign _3926 = _3870 == _3243;
    assign _3927 = _3867 & _3926;
    always @(posedge _395) begin
        if (_393)
            _3928 <= _429;
        else
            if (_3927)
                _3928 <= _3860;
    end
    assign _3920 = _3870 == _3237;
    assign _3921 = _3867 & _3920;
    always @(posedge _395) begin
        if (_393)
            _3922 <= _429;
        else
            if (_3921)
                _3922 <= _3860;
    end
    assign _3914 = _3870 == _3231;
    assign _3915 = _3867 & _3914;
    always @(posedge _395) begin
        if (_393)
            _3916 <= _429;
        else
            if (_3915)
                _3916 <= _3860;
    end
    assign _3908 = _3870 == _3225;
    assign _3909 = _3867 & _3908;
    always @(posedge _395) begin
        if (_393)
            _3910 <= _429;
        else
            if (_3909)
                _3910 <= _3860;
    end
    assign _3902 = _3870 == _3219;
    assign _3903 = _3867 & _3902;
    always @(posedge _395) begin
        if (_393)
            _3904 <= _429;
        else
            if (_3903)
                _3904 <= _3860;
    end
    assign _3896 = _3870 == _3213;
    assign _3897 = _3867 & _3896;
    always @(posedge _395) begin
        if (_393)
            _3898 <= _429;
        else
            if (_3897)
                _3898 <= _3860;
    end
    assign _3890 = _3870 == _3207;
    assign _3891 = _3867 & _3890;
    always @(posedge _395) begin
        if (_393)
            _3892 <= _429;
        else
            if (_3891)
                _3892 <= _3860;
    end
    assign _3884 = _3870 == _3201;
    assign _3885 = _3867 & _3884;
    always @(posedge _395) begin
        if (_393)
            _3886 <= _429;
        else
            if (_3885)
                _3886 <= _3860;
    end
    assign _3878 = _3870 == _2492;
    assign _3879 = _3867 & _3878;
    always @(posedge _395) begin
        if (_393)
            _3880 <= _429;
        else
            if (_3879)
                _3880 <= _3860;
    end
    assign _4711 = _3870 + _2492;
    assign _4712 = _3867 ? _4711 : _3870;
    assign _264 = _4712;
    always @(posedge _395) begin
        if (_393)
            _3870 <= _2490;
        else
            _3870 <= _264;
    end
    assign _3872 = _3870 == _2490;
    assign _3873 = _3867 & _3872;
    assign f_pkt_pd0 = _1020 ? _4200 : g_byte_0;
    assign _4719 = _1102 & _1181;
    assign _4720 = _4719 ? f_pkt_pd1 : _4717;
    assign _4718 = _4714 ? f_pkt_pd1 : _4717;
    assign _4721 = _1185 ? _4720 : _4718;
    assign _265 = _4721;
    always @(posedge _395) begin
        if (_393)
            _4717 <= _429;
        else
            _4717 <= _265;
    end
    assign f_pkt_pd1 = _1133 ? _4187 : g_byte;
    assign _4757 = _1102 ? _4717 : f_pkt_pd1;
    assign _4729 = _4728 ? f_rx_sr : _4726;
    assign _4727 = _4723 ? f_rx_sr : _4726;
    assign _4730 = _2142 ? _4729 : _4727;
    assign _266 = _4730;
    always @(posedge _395) begin
        if (_393)
            _4726 <= _429;
        else
            _4726 <= _266;
    end
    assign _4747 = f_rx_sr[6:0];
    assign _4748 = { _4747,
                     _4744 };
    assign _4745 = f_rx_sr[7:1];
    assign _4743 = _1248[7:7];
    assign _4742 = _1248[6:6];
    assign _4741 = _1248[5:5];
    assign _4740 = _1248[4:4];
    assign _4739 = _1248[3:3];
    assign _4738 = _1248[2:2];
    assign _4737 = _1248[1:1];
    assign _4736 = _1248[0:0];
    assign _4734 = _1681[102:100];
    assign _4733 = _1675[102:100];
    assign _4732 = _1669[102:100];
    assign _4731 = _1244[102:100];
    always @* begin
        case (f_winner)
        0:
            _4735 <= _4731;
        1:
            _4735 <= _4732;
        2:
            _4735 <= _4733;
        default:
            _4735 <= _4734;
        endcase
    end
    always @* begin
        case (_4735)
        0:
            _4744 <= _4736;
        1:
            _4744 <= _4737;
        2:
            _4744 <= _4738;
        3:
            _4744 <= _4739;
        4:
            _4744 <= _4740;
        5:
            _4744 <= _4741;
        6:
            _4744 <= _4742;
        default:
            _4744 <= _4743;
        endcase
    end
    assign _4746 = { _4744,
                     _4745 };
    always @* begin
        case (_2129)
        0:
            _4749 <= f_rx_sr;
        1:
            _4749 <= _4746;
        2:
            _4749 <= _4748;
        default:
            _4749 <= f_rx_sr;
        endcase
    end
    assign _4750 = f_act_en ? _4749 : f_rx_sr;
    assign _267 = _4750;
    always @(posedge _395) begin
        if (_393)
            f_rx_sr <= _429;
        else
            f_rx_sr <= _267;
    end
    assign _4728 = _1217 & f_eng_push;
    assign _4754 = _4728 ? _1217 : _2250;
    assign _4722 = ~ _1217;
    assign _4723 = _4722 & f_eng_push;
    assign _4752 = _4723 ? _2252 : _1217;
    assign _2126 = _1681[97:96];
    assign _2125 = _1675[97:96];
    assign _2124 = _1669[97:96];
    assign _2123 = _1244[97:96];
    always @* begin
        case (f_winner)
        0:
            _2127 <= _2123;
        1:
            _2127 <= _2124;
        2:
            _2127 <= _2125;
        default:
            _2127 <= _2126;
        endcase
    end
    assign _2129 = f_entry_now ? _3383 : _2127;
    assign _2131 = _2129 == _2479;
    assign _2132 = f_act_en & _2131;
    always @(posedge _395) begin
        if (_393)
            f_eng_push <= _2250;
        else
            f_eng_push <= _2132;
    end
    assign _2141 = _1217 | f_eng_push;
    assign _2138 = _1102 | _1181;
    assign _2139 = ~ _2138;
    assign _2137 = ~ _1068;
    assign _2140 = _2137 & _2139;
    assign _2142 = _2140 & _2141;
    assign _4755 = _2142 ? _4754 : _4752;
    assign _268 = _4755;
    always @(posedge _395) begin
        if (_393)
            _1217 <= _2250;
        else
            _1217 <= _268;
    end
    assign _4756 = _1217 ? _4726 : f_rx_sr;
    assign _4758 = _1185 ? _4757 : _4756;
    assign _4759 = _1068 ? f_pkt_pd0 : _4758;
    assign _269 = _4759;
    assign _270 = _269;
    assign _272 = host_tx_data;
    assign _3860 = _328 ? _270 : _272;
    always @(posedge _395) begin
        if (_393)
            _3874 <= _429;
        else
            if (_3873)
                _3874 <= _3860;
    end
    assign _4765 = _3859 + _2492;
    assign _4762 = ~ _1585;
    assign _2243 = ~ _323;
    assign _2244 = _309 & _2243;
    assign _2245 = ~ _2244;
    assign _2246 = _2242 & _2245;
    assign _2227 = ~ _380;
    assign _2228 = _382 & _2227;
    assign _2229 = ~ _2228;
    assign _2230 = _2226 & _2229;
    assign _2247 = _2230 | _2246;
    assign _2212 = _2208 == _2564;
    assign _2207 = _1326[28:27];
    assign _2205 = _1681[95:94];
    assign _2204 = _1675[95:94];
    assign _2203 = _1669[95:94];
    assign _2202 = _1244[95:94];
    always @* begin
        case (f_winner)
        0:
            _2206 <= _2202;
        1:
            _2206 <= _2203;
        2:
            _2206 <= _2204;
        default:
            _2206 <= _2205;
        endcase
    end
    assign _2208 = f_entry_now ? _2207 : _2206;
    assign _2210 = _2208 == _2563;
    assign _2213 = _2210 | _2212;
    assign _4760 = f_act_en & _2213;
    assign _4761 = _4760 | _2247;
    assign _273 = _4761;
    assign _4763 = _273 & _4762;
    assign _4766 = _4763 ? _4765 : _3859;
    assign _274 = _4766;
    always @(posedge _395) begin
        if (_393)
            _3859 <= _2490;
        else
            _3859 <= _274;
    end
    always @* begin
        case (_3859)
        0:
            _4061 <= _3874;
        1:
            _4061 <= _3880;
        2:
            _4061 <= _3886;
        3:
            _4061 <= _3892;
        4:
            _4061 <= _3898;
        5:
            _4061 <= _3904;
        6:
            _4061 <= _3910;
        7:
            _4061 <= _3916;
        8:
            _4061 <= _3922;
        9:
            _4061 <= _3928;
        10:
            _4061 <= _3934;
        11:
            _4061 <= _3940;
        12:
            _4061 <= _3946;
        13:
            _4061 <= _3952;
        14:
            _4061 <= _3958;
        15:
            _4061 <= _3964;
        16:
            _4061 <= _3970;
        17:
            _4061 <= _3976;
        18:
            _4061 <= _3982;
        19:
            _4061 <= _3988;
        20:
            _4061 <= _3994;
        21:
            _4061 <= _4000;
        22:
            _4061 <= _4006;
        23:
            _4061 <= _4012;
        24:
            _4061 <= _4018;
        25:
            _4061 <= _4024;
        26:
            _4061 <= _4030;
        27:
            _4061 <= _4036;
        28:
            _4061 <= _4042;
        29:
            _4061 <= _4048;
        30:
            _4061 <= _4054;
        default:
            _4061 <= _4060;
        endcase
    end
    assign _4486 = ~ _323;
    assign _4487 = _309 & _4486;
    assign _4488 = _4487 ? _263 : _4061;
    assign _275 = _4281;
    assign _2239 = ~ _275;
    assign _2237 = ~ _323;
    assign _2238 = _309 & _2237;
    assign _2240 = _2238 ? _2239 : _1585;
    assign _4490 = _2240 ? _1091 : _4488;
    assign _4185 = g_byte[7:1];
    assign _4186 = { _952,
                     _4185 };
    assign _4183 = g_byte[6:0];
    assign _4184 = { _4183,
                     _952 };
    assign _4187 = _278 ? _4186 : _4184;
    assign _4771 = _1127 ? _4187 : _4770;
    assign _4772 = _1118 ? _4771 : _4770;
    assign _4773 = _1103 ? _4772 : _4770;
    assign _4774 = _961 ? _4770 : _4773;
    assign _4767 = g_data_left ? _4491 : g_byte;
    assign _4768 = _934 ? g_byte : _4767;
    assign _4769 = _1160 ? _4768 : g_byte;
    assign _4770 = _1152 ? _4769 : g_byte;
    assign _4775 = _904 ? _4774 : _4770;
    assign _276 = _4775;
    always @(posedge _395) begin
        if (_393)
            g_byte <= _429;
        else
            g_byte <= _276;
    end
    assign _4491 = _2235 ? _4490 : g_byte;
    assign _4492 = _4491[0:0];
    assign _4500 = { _4492,
                     _4493,
                     _4494,
                     _4495,
                     _4496,
                     _4497,
                     _4498,
                     _4499 };
    assign _278 = host_lane1_lsb_first;
    assign _4501 = _278 ? _4491 : _4500;
    assign _4502 = _4501[0:0];
    assign _4783 = g_bitpos + _707;
    assign _4784 = _1127 ? _4783 : _4781;
    assign _4785 = _1118 ? _4784 : _4781;
    assign _4786 = _1103 ? _4785 : _4781;
    assign _4787 = _961 ? _4781 : _4786;
    assign _4777 = g_bitpos + _707;
    assign _4778 = g_data_left ? _4777 : g_bitpos;
    assign _4779 = _934 ? g_bitpos : _4778;
    assign _4780 = _1160 ? _4779 : g_bitpos;
    assign _4781 = _1152 ? _4780 : g_bitpos;
    assign _4788 = _904 ? _4787 : _4781;
    assign _4790 = _718 ? _666 : _4788;
    assign _279 = _4790;
    always @(posedge _395) begin
        if (_393)
            g_bitpos <= _666;
        else
            g_bitpos <= _279;
    end
    always @* begin
        case (g_bitpos)
        0:
            _4510 <= _4502;
        1:
            _4510 <= _4503;
        2:
            _4510 <= _4504;
        3:
            _4510 <= _4505;
        4:
            _4510 <= _4506;
        5:
            _4510 <= _4507;
        6:
            _4510 <= _4508;
        default:
            _4510 <= _4509;
        endcase
    end
    assign _281 = host_lane1_crc_inv;
    assign _283 = host_lane1_init;
    assign _4843 = g_crc[30:0];
    assign _4845 = { _4843,
                     _2250 };
    assign _4836 = g_crc[31:31];
    assign _4837 = _952 ^ _4836;
    assign _4839 = _4837 ? _292 : _2607;
    assign _4833 = g_crc[30:0];
    assign _4835 = { _4833,
                     _2250 };
    assign _4840 = _4835 ^ _4839;
    assign _285 = host_lane1_len_pos;
    assign _4829 = g_cnt[5:0];
    assign _4830 = _4829 < _285;
    assign _4831 = ~ _4830;
    assign _4824 = g_cnt[15:6];
    assign _4826 = _4824 == _2531;
    assign _4827 = ~ _4826;
    assign _287 = host_lane1_crc_resid;
    assign _4823 = ~ _287;
    assign _4828 = _4823 | _4827;
    assign _4832 = _4828 | _4831;
    assign _4841 = _4832 ? _4840 : _4822;
    assign _4842 = _1118 ? _4841 : _4822;
    assign _289 = host_lane1_crc_width;
    assign _4800 = g_left - _3745;
    assign _4801 = _3722 ? _4800 : _4798;
    assign _4802 = _1103 ? _4801 : _4798;
    assign _4803 = _961 ? _4798 : _4802;
    assign _4794 = g_left - _3745;
    assign _4795 = g_data_left ? g_left : _4794;
    assign _4796 = _934 ? g_left : _4795;
    assign _4797 = _1160 ? _4796 : g_left;
    assign _4798 = _1152 ? _4797 : g_left;
    assign _4804 = _904 ? _4803 : _4798;
    assign _4805 = _4792 ? _289 : _4804;
    assign _4807 = _718 ? _3855 : _4805;
    assign _290 = _4807;
    always @(posedge _395) begin
        if (_393)
            g_left <= _3855;
        else
            g_left <= _290;
    end
    assign _1158 = g_left == _3855;
    assign _1159 = ~ _1158;
    assign _3720 = ~ g_data_left;
    assign _3719 = _904 & _1103;
    assign _3721 = _3719 & _3720;
    assign _3722 = _3721 & _1159;
    assign _4846 = _3722 ? _4845 : _4842;
    assign _1103 = ~ _934;
    assign _4847 = _1103 ? _4846 : _4822;
    assign _4848 = _961 ? _4822 : _4847;
    assign _292 = host_lane1_poly;
    assign _4814 = g_crc[31:31];
    assign _4815 = _4512 ^ _4814;
    assign _4817 = _4815 ? _292 : _2607;
    assign _4811 = g_crc[30:0];
    assign _4813 = { _4811,
                     _2250 };
    assign _4818 = _4813 ^ _4817;
    assign _4808 = g_crc[30:0];
    assign _4810 = { _4808,
                     _2250 };
    assign _4819 = g_data_left ? _4818 : _4810;
    assign _4820 = _934 ? g_crc : _4819;
    assign _4821 = _1160 ? _4820 : g_crc;
    assign _4822 = _1152 ? _4821 : g_crc;
    assign _4849 = _904 ? _4848 : _4822;
    assign _4850 = _718 ? _283 : _4849;
    assign _4852 = _716 ? _2607 : _4850;
    assign _293 = _4852;
    always @(posedge _395) begin
        if (_393)
            g_crc <= _2607;
        else
            g_crc <= _293;
    end
    assign _3726 = g_crc[31:31];
    assign _3727 = _3726 ^ _281;
    assign _4511 = g_data_left ? _4510 : _3727;
    assign _4512 = _934 ? _958 : _4511;
    assign _4853 = _1160 ? _4512 : g_last;
    assign _4854 = _1152 ? _4853 : g_last;
    assign _4856 = _904 ? _4855 : _4854;
    assign _4858 = _718 ? _2252 : _4856;
    assign _294 = _4858;
    always @(posedge _395) begin
        if (_393)
            g_last <= vdd;
        else
            g_last <= _294;
    end
    assign _957 = ~ g_last;
    assign _954 = _301 == _2563;
    assign _958 = _954 ? _957 : gnd;
    assign _4860 = _317 == _2563;
    assign _4861 = _4860 ? _736 : g_prev;
    assign _4862 = _904 ? _4861 : g_prev;
    assign _4864 = _718 ? _2252 : _4862;
    assign _295 = _4864;
    always @(posedge _395) begin
        if (_393)
            g_prev <= vdd;
        else
            g_prev <= _295;
    end
    assign _951 = _736 == g_prev;
    assign _4865 = _833 ? _736 : _947;
    assign _4866 = _904 ? _947 : _4865;
    assign _296 = _4866;
    always @(posedge _395) begin
        if (_393)
            _947 <= _2250;
        else
            _947 <= _296;
    end
    assign _943 = ~ _833;
    assign _4868 = _833 ? _2252 : _941;
    assign _4870 = _904 ? _2250 : _4868;
    assign _4872 = _718 ? _2250 : _4870;
    assign _297 = _4872;
    always @(posedge _395) begin
        if (_393)
            _941 <= _2250;
        else
            _941 <= _297;
    end
    assign _937 = ~ _319;
    assign _938 = _747 & _937;
    assign _942 = _938 & _941;
    assign _944 = _942 & _943;
    assign _948 = _944 ? _947 : _736;
    assign _936 = _317 == _2563;
    assign _952 = _936 ? _951 : _948;
    assign _959 = _952 == _958;
    assign _960 = ~ _959;
    assign _961 = _934 & _960;
    assign _4883 = _961 ? _4878 : _4882;
    assign _4874 = g_cnt + _5474;
    assign _4875 = g_data_left ? _4874 : g_cnt;
    assign _4876 = _934 ? g_cnt : _4875;
    assign _4877 = _1160 ? _4876 : g_cnt;
    assign _4878 = _1152 ? _4877 : g_cnt;
    assign _4884 = _904 ? _4883 : _4878;
    assign _4886 = _718 ? _2097 : _4884;
    assign _298 = _4886;
    always @(posedge _395) begin
        if (_393)
            g_cnt <= _2097;
        else
            g_cnt <= _298;
    end
    assign g_data_left = g_cnt < _1116;
    assign _1153 = _934 | g_data_left;
    assign _1160 = _1153 | _1159;
    assign _4903 = _1160 ? _4902 : g_run;
    assign _4904 = _1152 ? _4903 : g_run;
    assign _4922 = _904 ? _4921 : _4904;
    assign _4924 = _718 ? _666 : _4922;
    assign _299 = _4924;
    always @(posedge _395) begin
        if (_393)
            g_run <= _666;
        else
            g_run <= _299;
    end
    assign _933 = g_run == _230;
    assign _301 = host_lane1_stuff;
    assign _928 = _301 == _3383;
    assign _929 = ~ _928;
    assign _934 = _929 & _933;
    assign _2231 = ~ _934;
    assign _2232 = _2231 & g_data_left;
    assign _2235 = _2232 & _2234;
    assign _900 = ~ _894;
    assign _901 = _897 & _900;
    always @(posedge _395) begin
        if (_393)
            _897 <= _2250;
        else
            _897 <= _894;
    end
    assign _898 = ~ _897;
    assign _890 = _465[7:7];
    assign _889 = _465[6:6];
    assign _888 = _465[5:5];
    assign _887 = _465[4:4];
    assign _886 = _465[3:3];
    assign _885 = _465[2:2];
    assign _884 = _465[1:1];
    assign _883 = _465[0:0];
    assign _303 = host_lane1_clk_pin;
    always @* begin
        case (_303)
        0:
            _891 <= _883;
        1:
            _891 <= _884;
        2:
            _891 <= _885;
        3:
            _891 <= _886;
        4:
            _891 <= _887;
        5:
            _891 <= _888;
        6:
            _891 <= _889;
        default:
            _891 <= _890;
        endcase
    end
    always @(posedge _395) begin
        if (_393)
            _894 <= _2250;
        else
            _894 <= _891;
    end
    assign _899 = _894 & _898;
    assign _305 = host_lane1_clk_edge;
    assign _902 = _305 ? _901 : _899;
    assign _1148 = g_ph == _2097;
    assign _858 = _833 & _857;
    assign _859 = _858 & g_hoff;
    assign _1145 = ~ _859;
    assign _1144 = ~ _853;
    assign _1146 = _1144 & _1145;
    assign _1149 = _1146 & _1148;
    assign _1150 = _750 ? vdd : _1149;
    assign _1151 = _319 ? _902 : _1150;
    assign _1142 = ~ _323;
    assign _1141 = _723 | _1140;
    assign _1143 = _1141 & _1142;
    assign _1152 = _1143 & _1151;
    assign _2236 = _1152 & _2235;
    assign _2242 = _2236 & _2241;
    assign _4925 = ~ _323;
    assign _4926 = _309 & _4925;
    assign _4927 = _4926 & _2242;
    assign _4931 = _4927 ? _2250 : _4929;
    assign _4653 = _377 == _2314;
    assign _4933 = _4653 ? _2250 : _4931;
    assign _4666 = _377 == _669;
    assign _4664 = _377 == _2313;
    assign _4667 = _4664 | _4666;
    assign _4668 = _4667 | _402;
    assign _4935 = _4668 ? _2250 : _4933;
    assign _306 = _4935;
    always @(posedge _395) begin
        if (_393)
            _4281 <= _2250;
        else
            _4281 <= _306;
    end
    assign _4937 = _4281 | _4936;
    assign _307 = _4937;
    assign _1137 = ~ _323;
    assign _309 = host_pkt1_en;
    assign _1138 = _309 & _1137;
    assign _1139 = _745 & _1138;
    assign _1140 = _1139 & _307;
    assign _4540 = _745 & _743;
    assign _4539 = _723 | _753;
    assign _4541 = _4539 | _4540;
    assign _4542 = _4541 | _1140;
    assign _4544 = _4542 & _4543;
    assign _4948 = _4544 ? _4947 : g_ph;
    assign _4950 = _718 ? _2097 : _4948;
    assign _310 = _4950;
    always @(posedge _395) begin
        if (_393)
            g_ph <= _2097;
        else
            g_ph <= _310;
    end
    assign _854 = g_ph < _839;
    assign _784 = _520[7:7];
    assign _783 = _520[6:6];
    assign _782 = _520[5:5];
    assign _781 = _520[4:4];
    assign _780 = _520[3:3];
    assign _779 = _520[2:2];
    assign _778 = _520[1:1];
    assign _777 = _520[0:0];
    always @* begin
        case (_315)
        0:
            _785 <= _777;
        1:
            _785 <= _778;
        2:
            _785 <= _779;
        3:
            _785 <= _780;
        4:
            _785 <= _781;
        5:
            _785 <= _782;
        6:
            _785 <= _783;
        default:
            _785 <= _784;
        endcase
    end
    always @(posedge _395) begin
        if (_393)
            _788 <= _2250;
        else
            _788 <= _785;
    end
    assign _789 = _788 == _736;
    assign _808 = ~ g_hoff;
    assign _809 = _808 & _789;
    assign _857 = _809 ? _856 : _854;
    assign _848 = _813[17:0];
    assign _846 = _813[18:18];
    assign _847 = ~ _846;
    assign _849 = { _847,
                    _848 };
    assign _844 = _841[17:0];
    assign _835 = _313[15:1];
    assign _836 = { _2250,
                    _835 };
    always @(posedge _395) begin
        if (_393)
            _839 <= _2097;
        else
            _839 <= _836;
    end
    assign _841 = { gnd,
                    _839,
                    _2563 };
    assign _842 = _841[18:18];
    assign _843 = ~ _842;
    assign _845 = { _843,
                    _844 };
    assign _850 = _845 < _849;
    assign _4951 = _850 | _857;
    assign _4952 = _833 & _4951;
    assign _4957 = _4952 ? _4956 : _4955;
    assign _4959 = _718 ? _2250 : _4957;
    assign _311 = _4959;
    always @(posedge _395) begin
        if (_393)
            g_hoff <= _2250;
        else
            g_hoff <= _311;
    end
    assign _791 = g_hoff & _790;
    assign _807 = _791 ? _806 : _805;
    assign _813 = { _807,
                    _812,
                    vdd };
    assign _814 = _813[18:18];
    assign _815 = ~ _814;
    assign _817 = { _815,
                    _816 };
    assign _772 = _769[17:0];
    assign _765 = { _666,
                    _313 };
    assign _313 = host_lane1_div_int;
    assign _758 = _313[15:1];
    assign _759 = { _2250,
                    _758 };
    assign _760 = { _666,
                    _759 };
    assign _761 = _760[16:0];
    assign _763 = { _761,
                    _3383 };
    assign _766 = _763 - _765;
    always @(posedge _395) begin
        if (_393)
            _769 <= _570;
        else
            _769 <= _766;
    end
    assign _770 = _769[18:18];
    assign _771 = ~ _770;
    assign _773 = { _771,
                    _772 };
    assign _818 = _773 < _817;
    assign _832 = _818 & _831;
    assign _753 = g_mode == _2479;
    assign _754 = _723 | _753;
    assign _751 = _743 & _747;
    assign _755 = _751 & _754;
    assign _833 = _755 & _832;
    assign _851 = _833 & _850;
    assign _853 = _851 & _852;
    assign _879 = _853 ? _878 : _877;
    assign _747 = _317 == _2564;
    assign _748 = ~ _747;
    assign _745 = g_mode == _2563;
    assign _749 = _745 | _748;
    assign _742 = ~ _319;
    always @(posedge _395) begin
        if (_393)
            _739 <= _2250;
        else
            _739 <= _736;
    end
    assign _732 = _465[7:7];
    assign _731 = _465[6:6];
    assign _730 = _465[5:5];
    assign _729 = _465[4:4];
    assign _728 = _465[3:3];
    assign _727 = _465[2:2];
    assign _726 = _465[1:1];
    assign _725 = _465[0:0];
    assign _315 = host_lane1_data_pin;
    always @* begin
        case (_315)
        0:
            _733 <= _725;
        1:
            _733 <= _726;
        2:
            _733 <= _727;
        3:
            _733 <= _728;
        4:
            _733 <= _729;
        5:
            _733 <= _730;
        6:
            _733 <= _731;
        default:
            _733 <= _732;
        endcase
    end
    always @(posedge _395) begin
        if (_393)
            _736 <= _2250;
        else
            _736 <= _733;
    end
    assign _740 = _736 ^ _739;
    assign _741 = _323 & _740;
    assign _743 = _741 & _742;
    assign _750 = _743 & _749;
    assign _882 = _750 ? _881 : _879;
    assign _903 = _319 ? _902 : _882;
    assign _317 = host_lane1_code;
    assign _911 = _317 == _2564;
    assign _912 = ~ _911;
    assign _319 = host_lane1_clk_pin_en;
    assign _908 = ~ _319;
    assign _321 = host_lane1_readback;
    assign _323 = host_lane1_dir;
    assign _905 = ~ _323;
    assign _906 = _723 & _905;
    assign _907 = _906 & _321;
    assign _909 = _907 & _908;
    assign _913 = _909 & _912;
    assign _914 = _913 & _903;
    assign _919 = _914 & _918;
    assign _4969 = _919 ? _3383 : _4967;
    assign _5021 = _904 ? _5020 : _4969;
    assign _1135 = _377 == _2313;
    assign _5023 = _1135 ? _3383 : _5021;
    assign _4792 = _377 == _2312;
    assign _5030 = _4792 ? _5029 : _5023;
    assign _718 = _377 == _2314;
    assign _5037 = _718 ? _5036 : _5030;
    assign _715 = _377 == _669;
    assign _716 = _715 | _402;
    assign _5039 = _716 ? _3383 : _5037;
    assign _324 = _5039;
    always @(posedge _395) begin
        if (_393)
            g_mode <= _3383;
        else
            g_mode <= _324;
    end
    assign _723 = g_mode == _2564;
    assign _724 = _723 & _323;
    assign _904 = _724 & _903;
    assign _1104 = _904 & _1103;
    assign _1118 = _1104 & g_data_left;
    assign _1127 = _1118 & _1126;
    assign _1133 = _1127 & _1132;
    assign _1178 = _1133 | _1177;
    assign _1181 = _1178 & _1180;
    assign _4713 = ~ _1102;
    assign _4714 = _4713 & _1181;
    assign _5041 = _4714 ? _2252 : _1102;
    assign _5044 = _1185 ? _5043 : _5041;
    assign _325 = _5044;
    always @(posedge _395) begin
        if (_393)
            _1102 <= _2250;
        else
            _1102 <= _325;
    end
    assign _1184 = _1102 | _1181;
    assign _1183 = ~ _1068;
    assign _1185 = _1183 & _1184;
    assign _1066 = _382 & _380;
    assign _1067 = ~ _1066;
    assign _1060 = ~ _1020;
    assign _1054 = g_bitpos_0 + _707;
    assign _1049 = ~ _679;
    assign g_tx_bit_0 = _1039 & _1047;
    assign _1050 = g_tx_bit_0 & _1049;
    assign _1051 = _1050 & g_data_left_0;
    assign _1052 = _1014 | _1051;
    assign _1055 = _1052 ? _1054 : g_bitpos_0;
    assign _1057 = _1055 == _666;
    assign _1058 = ~ _1057;
    assign _1023 = _1022 & _380;
    assign _1059 = _1023 & _1058;
    assign _1061 = _1059 & _1060;
    always @(posedge _395) begin
        if (_393)
            _1064 <= _2250;
        else
            _1064 <= _1061;
    end
    assign _1019 = g_bitpos_0 == _2312;
    assign _1020 = _1014 & _1019;
    assign _1065 = _1020 | _1064;
    assign _1068 = _1065 & _1067;
    assign _3843 = _1068 | _1185;
    assign _327 = host_rx_to_tx;
    assign _3844 = _327 & _3843;
    assign _328 = _3844;
    assign _3865 = _328 | _3864;
    assign _3867 = _3865 & _3866;
    assign _5045 = _3867 ^ _4763;
    assign _5051 = _5045 ? _5050 : _329;
    always @(posedge _395) begin
        if (_393)
            _5054 <= _3855;
        else
            _5054 <= _5051;
    end
    assign _329 = _5054;
    assign _1585 = _329 == _3855;
    assign _2221 = ~ _380;
    assign _2222 = _382 & _2221;
    assign _2224 = _2222 ? _2223 : _1585;
    assign _4322 = _2224 ? _1091 : _4320;
    assign _4198 = g_byte_0[7:1];
    assign _4199 = { _697,
                     _4198 };
    assign _4196 = g_byte_0[6:0];
    assign _4197 = { _4196,
                     _697 };
    assign _4200 = _332 ? _4199 : _4197;
    assign _5059 = _1014 ? _4200 : _5058;
    assign _5060 = _1005 ? _5059 : _5058;
    assign _5061 = _990 ? _5060 : _5058;
    assign _5062 = _706 ? _5058 : _5061;
    assign _5055 = g_data_left_0 ? _4323 : g_byte_0;
    assign _5056 = _679 ? g_byte_0 : _5055;
    assign _5057 = _1047 ? _5056 : g_byte_0;
    assign _5058 = _1039 ? _5057 : g_byte_0;
    assign _5063 = _649 ? _5062 : _5058;
    assign _330 = _5063;
    always @(posedge _395) begin
        if (_393)
            g_byte_0 <= _429;
        else
            g_byte_0 <= _330;
    end
    assign _4323 = _2219 ? _4322 : g_byte_0;
    assign _4324 = _4323[0:0];
    assign _4332 = { _4324,
                     _4325,
                     _4326,
                     _4327,
                     _4328,
                     _4329,
                     _4330,
                     _4331 };
    assign _332 = host_lane0_lsb_first;
    assign _4333 = _332 ? _4323 : _4332;
    assign _4334 = _4333[0:0];
    assign _5071 = g_bitpos_0 + _707;
    assign _334 = host_lane0_skip;
    assign _1010 = g_cnt_0[5:0];
    assign _1011 = _1010 < _334;
    assign _1012 = ~ _1011;
    assign _1006 = g_cnt_0[15:6];
    assign _1008 = _1006 == _2531;
    assign _1009 = ~ _1008;
    assign _1013 = _1009 | _1012;
    assign _1014 = _1005 & _1013;
    assign _5072 = _1014 ? _5071 : _5069;
    assign _5073 = _1005 ? _5072 : _5069;
    assign _5074 = _990 ? _5073 : _5069;
    assign _5075 = _706 ? _5069 : _5074;
    assign _5065 = g_bitpos_0 + _707;
    assign _5066 = g_data_left_0 ? _5065 : g_bitpos_0;
    assign _5067 = _679 ? g_bitpos_0 : _5066;
    assign _5068 = _1047 ? _5067 : g_bitpos_0;
    assign _5069 = _1039 ? _5068 : g_bitpos_0;
    assign _5076 = _649 ? _5075 : _5069;
    assign _5078 = _456 ? _666 : _5076;
    assign _335 = _5078;
    always @(posedge _395) begin
        if (_393)
            g_bitpos_0 <= _666;
        else
            g_bitpos_0 <= _335;
    end
    always @* begin
        case (g_bitpos_0)
        0:
            _4342 <= _4334;
        1:
            _4342 <= _4335;
        2:
            _4342 <= _4336;
        3:
            _4342 <= _4337;
        4:
            _4342 <= _4338;
        5:
            _4342 <= _4339;
        6:
            _4342 <= _4340;
        default:
            _4342 <= _4341;
        endcase
    end
    assign _337 = host_lane0_crc_inv;
    assign _339 = host_lane0_init;
    assign _5131 = g_crc_0[30:0];
    assign _5133 = { _5131,
                     _2250 };
    assign _5124 = g_crc_0[31:31];
    assign _5125 = _697 ^ _5124;
    assign _5127 = _5125 ? _348 : _2607;
    assign _5121 = g_crc_0[30:0];
    assign _5123 = { _5121,
                     _2250 };
    assign _5128 = _5123 ^ _5127;
    assign _341 = host_lane0_len_pos;
    assign _5117 = g_cnt_0[5:0];
    assign _5118 = _5117 < _341;
    assign _5119 = ~ _5118;
    assign _5112 = g_cnt_0[15:6];
    assign _5114 = _5112 == _2531;
    assign _5115 = ~ _5114;
    assign _343 = host_lane0_crc_resid;
    assign _5111 = ~ _343;
    assign _5116 = _5111 | _5115;
    assign _5120 = _5116 | _5119;
    assign _5129 = _5120 ? _5128 : _5110;
    assign _991 = _649 & _990;
    assign _1005 = _991 & g_data_left_0;
    assign _5130 = _1005 ? _5129 : _5110;
    assign _345 = host_lane0_crc_width;
    assign _5088 = g_left_0 - _3745;
    assign _5089 = _3798 ? _5088 : _5086;
    assign _5090 = _990 ? _5089 : _5086;
    assign _5091 = _706 ? _5086 : _5090;
    assign _5082 = g_left_0 - _3745;
    assign _5083 = g_data_left_0 ? g_left_0 : _5082;
    assign _5084 = _679 ? g_left_0 : _5083;
    assign _5085 = _1047 ? _5084 : g_left_0;
    assign _5086 = _1039 ? _5085 : g_left_0;
    assign _5092 = _649 ? _5091 : _5086;
    assign _5093 = _5080 ? _345 : _5092;
    assign _5095 = _456 ? _3855 : _5093;
    assign _346 = _5095;
    always @(posedge _395) begin
        if (_393)
            g_left_0 <= _3855;
        else
            g_left_0 <= _346;
    end
    assign _1045 = g_left_0 == _3855;
    assign _1046 = ~ _1045;
    assign _3796 = ~ g_data_left_0;
    assign _3795 = _649 & _990;
    assign _3797 = _3795 & _3796;
    assign _3798 = _3797 & _1046;
    assign _5134 = _3798 ? _5133 : _5130;
    assign _990 = ~ _679;
    assign _5135 = _990 ? _5134 : _5110;
    assign _5136 = _706 ? _5110 : _5135;
    assign _348 = host_lane0_poly;
    assign _5102 = g_crc_0[31:31];
    assign _5103 = _4344 ^ _5102;
    assign _5105 = _5103 ? _348 : _2607;
    assign _5099 = g_crc_0[30:0];
    assign _5101 = { _5099,
                     _2250 };
    assign _5106 = _5101 ^ _5105;
    assign _5096 = g_crc_0[30:0];
    assign _5098 = { _5096,
                     _2250 };
    assign _5107 = g_data_left_0 ? _5106 : _5098;
    assign _5108 = _679 ? g_crc_0 : _5107;
    assign _5109 = _1047 ? _5108 : g_crc_0;
    assign _5110 = _1039 ? _5109 : g_crc_0;
    assign _5137 = _649 ? _5136 : _5110;
    assign _5138 = _456 ? _339 : _5137;
    assign _5140 = _454 ? _2607 : _5138;
    assign _349 = _5140;
    always @(posedge _395) begin
        if (_393)
            g_crc_0 <= _2607;
        else
            g_crc_0 <= _349;
    end
    assign _3802 = g_crc_0[31:31];
    assign _3803 = _3802 ^ _337;
    assign _4343 = g_data_left_0 ? _4342 : _3803;
    assign _4344 = _679 ? _703 : _4343;
    assign _5141 = _1047 ? _4344 : g_last_0;
    assign _5142 = _1039 ? _5141 : g_last_0;
    assign _5144 = _649 ? _5143 : _5142;
    assign _5146 = _456 ? _2252 : _5144;
    assign _350 = _5146;
    always @(posedge _395) begin
        if (_393)
            g_last_0 <= vdd;
        else
            g_last_0 <= _350;
    end
    assign _702 = ~ g_last_0;
    assign _699 = _357 == _2563;
    assign _703 = _699 ? _702 : gnd;
    assign _5148 = _371 == _2563;
    assign _5149 = _5148 ? _477 : g_prev_0;
    assign _5150 = _649 ? _5149 : g_prev_0;
    assign _5152 = _456 ? _2252 : _5150;
    assign _351 = _5152;
    always @(posedge _395) begin
        if (_393)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _351;
    end
    assign _696 = _477 == g_prev_0;
    assign _5153 = _578 ? _477 : _692;
    assign _5154 = _649 ? _692 : _5153;
    assign _352 = _5154;
    always @(posedge _395) begin
        if (_393)
            _692 <= _2250;
        else
            _692 <= _352;
    end
    assign _688 = ~ _578;
    assign _5156 = _578 ? _2252 : _686;
    assign _5158 = _649 ? _2250 : _5156;
    assign _5160 = _456 ? _2250 : _5158;
    assign _353 = _5160;
    always @(posedge _395) begin
        if (_393)
            _686 <= _2250;
        else
            _686 <= _353;
    end
    assign _682 = ~ _375;
    assign _683 = _488 & _682;
    assign _687 = _683 & _686;
    assign _689 = _687 & _688;
    assign _693 = _689 ? _692 : _477;
    assign _681 = _371 == _2563;
    assign _697 = _681 ? _696 : _693;
    assign _704 = _697 == _703;
    assign _705 = ~ _704;
    assign _706 = _679 & _705;
    assign _5171 = _706 ? _5166 : _5170;
    assign _5162 = g_cnt_0 + _5474;
    assign _5163 = g_data_left_0 ? _5162 : g_cnt_0;
    assign _5164 = _679 ? g_cnt_0 : _5163;
    assign _5165 = _1047 ? _5164 : g_cnt_0;
    assign _5166 = _1039 ? _5165 : g_cnt_0;
    assign _5172 = _649 ? _5171 : _5166;
    assign _5174 = _456 ? _2097 : _5172;
    assign _354 = _5174;
    always @(posedge _395) begin
        if (_393)
            g_cnt_0 <= _2097;
        else
            g_cnt_0 <= _354;
    end
    assign g_data_left_0 = g_cnt_0 < _1003;
    assign _1040 = _679 | g_data_left_0;
    assign _1047 = _1040 | _1046;
    assign _5191 = _1047 ? _5190 : g_run_0;
    assign _5192 = _1039 ? _5191 : g_run_0;
    assign _5210 = _649 ? _5209 : _5192;
    assign _5212 = _456 ? _666 : _5210;
    assign _355 = _5212;
    always @(posedge _395) begin
        if (_393)
            g_run_0 <= _666;
        else
            g_run_0 <= _355;
    end
    assign _678 = g_run_0 == _206;
    assign _357 = host_lane0_stuff;
    assign _673 = _357 == _3383;
    assign _674 = ~ _673;
    assign _679 = _674 & _678;
    assign _2215 = ~ _679;
    assign _2216 = _2215 & g_data_left_0;
    assign _2219 = _2216 & _2218;
    assign _645 = ~ _639;
    assign _646 = _642 & _645;
    always @(posedge _395) begin
        if (_393)
            _642 <= _2250;
        else
            _642 <= _639;
    end
    assign _643 = ~ _642;
    assign _635 = _465[7:7];
    assign _634 = _465[6:6];
    assign _633 = _465[5:5];
    assign _632 = _465[4:4];
    assign _631 = _465[3:3];
    assign _630 = _465[2:2];
    assign _629 = _465[1:1];
    assign _628 = _465[0:0];
    assign _359 = host_lane0_clk_pin;
    always @* begin
        case (_359)
        0:
            _636 <= _628;
        1:
            _636 <= _629;
        2:
            _636 <= _630;
        3:
            _636 <= _631;
        4:
            _636 <= _632;
        5:
            _636 <= _633;
        6:
            _636 <= _634;
        default:
            _636 <= _635;
        endcase
    end
    always @(posedge _395) begin
        if (_393)
            _639 <= _2250;
        else
            _639 <= _636;
    end
    assign _644 = _639 & _643;
    assign _361 = host_lane0_clk_edge;
    assign _647 = _361 ? _646 : _644;
    assign _1035 = g_ph_0 == _2097;
    assign _603 = _578 & _602;
    assign _604 = _603 & g_hoff_0;
    assign _1032 = ~ _604;
    assign _1031 = ~ _598;
    assign _1033 = _1031 & _1032;
    assign _1036 = _1033 & _1035;
    assign _1037 = _491 ? vdd : _1036;
    assign _1038 = _375 ? _647 : _1037;
    assign _1029 = ~ _380;
    assign _1028 = _461 | _1027;
    assign _1030 = _1028 & _1029;
    assign _1039 = _1030 & _1038;
    assign _2220 = _1039 & _2219;
    assign _2226 = _2220 & _2225;
    assign _5213 = ~ _380;
    assign _5214 = _382 & _5213;
    assign _5215 = _5214 & _2226;
    assign _5219 = _5215 ? _2250 : _5217;
    assign _5221 = _4471 ? _2250 : _5219;
    assign _5223 = _4469 ? _2250 : _5221;
    assign _362 = _5223;
    always @(posedge _395) begin
        if (_393)
            _4258 <= _2250;
        else
            _4258 <= _362;
    end
    assign _5225 = _4258 | _5224;
    assign _363 = _5225;
    assign _1024 = ~ _380;
    assign _1025 = _382 & _1024;
    assign _1026 = _486 & _1025;
    assign _1027 = _1026 & _363;
    assign _4372 = _486 & _484;
    assign _4371 = _461 | _494;
    assign _4373 = _4371 | _4372;
    assign _4374 = _4373 | _1027;
    assign _4376 = _4374 & _4375;
    assign _5236 = _4376 ? _5235 : g_ph_0;
    assign _5238 = _456 ? _2097 : _5236;
    assign _364 = _5238;
    always @(posedge _395) begin
        if (_393)
            g_ph_0 <= _2097;
        else
            g_ph_0 <= _364;
    end
    assign _599 = g_ph_0 < _584;
    assign _528 = _520[7:7];
    assign _527 = _520[6:6];
    assign _526 = _520[5:5];
    assign _525 = _520[4:4];
    assign _524 = _520[3:3];
    assign _523 = _520[2:2];
    assign _522 = _520[1:1];
    assign _366 = pins_hn;
    always @(posedge _395) begin
        if (_393)
            _520 <= _429;
        else
            _520 <= _366;
    end
    assign _521 = _520[0:0];
    always @* begin
        case (_373)
        0:
            _529 <= _521;
        1:
            _529 <= _522;
        2:
            _529 <= _523;
        3:
            _529 <= _524;
        4:
            _529 <= _525;
        5:
            _529 <= _526;
        6:
            _529 <= _527;
        default:
            _529 <= _528;
        endcase
    end
    always @(posedge _395) begin
        if (_393)
            _532 <= _2250;
        else
            _532 <= _529;
    end
    assign _533 = _532 == _477;
    assign _553 = ~ g_hoff_0;
    assign _554 = _553 & _533;
    assign _602 = _554 ? _601 : _599;
    assign _593 = _558[17:0];
    assign _591 = _558[18:18];
    assign _592 = ~ _591;
    assign _594 = { _592,
                    _593 };
    assign _589 = _586[17:0];
    assign _580 = _369[15:1];
    assign _581 = { _2250,
                    _580 };
    always @(posedge _395) begin
        if (_393)
            _584 <= _2097;
        else
            _584 <= _581;
    end
    assign gnd = 1'b0;
    assign _586 = { gnd,
                    _584,
                    _2563 };
    assign _587 = _586[18:18];
    assign _588 = ~ _587;
    assign _590 = { _588,
                    _589 };
    assign _595 = _590 < _594;
    assign _5239 = _595 | _602;
    assign _5240 = _578 & _5239;
    assign _5245 = _5240 ? _5244 : _5243;
    assign _5247 = _456 ? _2250 : _5245;
    assign _367 = _5247;
    always @(posedge _395) begin
        if (_393)
            g_hoff_0 <= _2250;
        else
            g_hoff_0 <= _367;
    end
    assign _535 = g_hoff_0 & _534;
    assign _552 = _535 ? _551 : _550;
    assign _558 = { _552,
                    _557,
                    vdd };
    assign _559 = _558[18:18];
    assign _560 = ~ _559;
    assign _562 = { _560,
                    _561 };
    assign _513 = _510[17:0];
    assign _506 = { _666,
                    _369 };
    assign _369 = host_lane0_div_int;
    assign _499 = _369[15:1];
    assign _500 = { _2250,
                    _499 };
    assign _501 = { _666,
                    _500 };
    assign _502 = _501[16:0];
    assign _504 = { _502,
                    _3383 };
    assign _507 = _504 - _506;
    always @(posedge _395) begin
        if (_393)
            _510 <= _570;
        else
            _510 <= _507;
    end
    assign _511 = _510[18:18];
    assign _512 = ~ _511;
    assign _514 = { _512,
                    _513 };
    assign _563 = _514 < _562;
    assign _577 = _563 & _576;
    assign _494 = g_mode_0 == _2479;
    assign _495 = _461 | _494;
    assign _492 = _484 & _488;
    assign _496 = _492 & _495;
    assign _578 = _496 & _577;
    assign _596 = _578 & _595;
    assign _598 = _596 & _597;
    assign _624 = _598 ? _623 : _622;
    assign _371 = host_lane0_code;
    assign _488 = _371 == _2564;
    assign _489 = ~ _488;
    assign _490 = _486 | _489;
    assign _483 = ~ _375;
    always @(posedge _395) begin
        if (_393)
            _480 <= _2250;
        else
            _480 <= _477;
    end
    assign _473 = _465[7:7];
    assign _472 = _465[6:6];
    assign _471 = _465[5:5];
    assign _470 = _465[4:4];
    assign _469 = _465[3:3];
    assign _468 = _465[2:2];
    assign _467 = _465[1:1];
    assign _466 = _465[0:0];
    assign _373 = host_lane0_data_pin;
    always @* begin
        case (_373)
        0:
            _474 <= _466;
        1:
            _474 <= _467;
        2:
            _474 <= _468;
        3:
            _474 <= _469;
        4:
            _474 <= _470;
        5:
            _474 <= _471;
        6:
            _474 <= _472;
        default:
            _474 <= _473;
        endcase
    end
    always @(posedge _395) begin
        if (_393)
            _477 <= _2250;
        else
            _477 <= _474;
    end
    assign _481 = _477 ^ _480;
    assign _482 = _380 & _481;
    assign _484 = _482 & _483;
    assign _491 = _484 & _490;
    assign _627 = _491 ? _626 : _624;
    assign _375 = host_lane0_clk_pin_en;
    assign _648 = _375 ? _647 : _627;
    assign _461 = g_mode_0 == _2564;
    assign _462 = _461 & _380;
    assign _649 = _462 & _648;
    assign _5309 = _649 ? _5308 : _5257;
    assign _1022 = _377 == _668;
    assign _5311 = _1022 ? _3383 : _5309;
    assign _5080 = _377 == _2318;
    assign _5318 = _5080 ? _5317 : _5311;
    assign _456 = _377 == _707;
    assign _5325 = _456 ? _5324 : _5318;
    assign _453 = _377 == _669;
    assign _454 = _453 | _402;
    assign _5327 = _454 ? _3383 : _5325;
    assign _376 = _5327;
    always @(posedge _395) begin
        if (_393)
            g_mode_0 <= _3383;
        else
            g_mode_0 <= _376;
    end
    assign _486 = g_mode_0 == _2563;
    assign _2263 = _486 | _461;
    assign _4471 = _377 == _707;
    assign _5333 = _4471 ? _2252 : _4253;
    assign _4467 = _377 == _669;
    assign _3433 = _1681[90:88];
    assign _3432 = _1675[90:88];
    assign _3431 = _1669[90:88];
    assign _3430 = _1244[90:88];
    always @* begin
        case (f_winner)
        0:
            _3434 <= _3430;
        1:
            _3434 <= _3431;
        2:
            _3434 <= _3432;
        default:
            _3434 <= _3433;
        endcase
    end
    assign _1681 = _1243[511:400];
    assign _3426 = _1681[87:87];
    assign _1675 = _1243[399:288];
    assign _3425 = _1675[87:87];
    assign _3424 = _1669[87:87];
    assign _3423 = _1244[87:87];
    always @* begin
        case (f_winner)
        0:
            _3427 <= _3423;
        1:
            _3427 <= _3424;
        2:
            _3427 <= _3425;
        default:
            _3427 <= _3426;
        endcase
    end
    assign _5328 = ~ _3427;
    assign _5329 = _2114 & _5328;
    assign _5331 = _5329 ? _3434 : _666;
    assign _377 = _5331;
    assign _4465 = _377 == _668;
    assign _4468 = _4465 | _4467;
    assign _4469 = _4468 | _402;
    assign _5335 = _4469 ? _2250 : _5333;
    assign _378 = _5335;
    always @(posedge _395) begin
        if (_393)
            _4253 <= _2250;
        else
            _4253 <= _378;
    end
    assign _380 = host_lane0_dir;
    assign _4249 = ~ _380;
    assign _382 = host_pkt0_en;
    assign _4250 = _382 & _4249;
    assign _4254 = _4250 & _4253;
    assign _4255 = _4254 & _2263;
    assign _4260 = _4255 & _4259;
    assign _4265 = _4260 & _4264;
    assign f_pkt_tx_req0 = _4265 & _2420;
    assign _4472 = f_pkt_tx_req0 | _4268;
    assign _4247 = ~ _2368;
    assign _2372 = f_fetch_rd | f_sweeping;
    assign _2376 = _2372 | f_store_we;
    assign _4246 = ~ _2376;
    assign _4248 = _4246 & _4247;
    assign f_pkt_g0 = _4248 & _4472;
    assign _5336 = f_pkt_g0 & _4268;
    assign _5338 = _5336 | _5337;
    assign _5340 = _5338 | _5339;
    assign _384 = host_spec_locs_we;
    assign f_spec_we = _384 & _2267;
    assign _5342 = f_spec_we ? _2250 : _5340;
    assign _385 = _5342;
    always @(posedge _395) begin
        if (_393)
            _2368 <= _2250;
        else
            _2368 <= _385;
    end
    assign f_rmw_go = _2368 & _2377;
    assign _4644 = f_rmw_go ? _4643 : _4642;
    assign _5343 = _4644[11:4];
    assign _2374 = ~ f_sweeping;
    assign _387 = host_rec_we;
    assign _2373 = _387 & _2267;
    assign f_store_we = _2373 & _2374;
    assign _5344 = f_store_we ? _183 : _5343;
    assign _5346 = f_sweeping ? _5345 : _5344;
    assign _2370 = f_beat < _669;
    assign f_fetch_rd = f_in_fetch & _2370;
    assign _5349 = f_fetch_rd ? _5348 : _5346;
    assign _5435 = _5434[_5349];
    always @(posedge _395) begin
        if (_5441)
            _5442 <= _5435;
    end
    assign _388 = _5442;
    assign _1288 = f_beat == _669;
    assign _1289 = f_in_fetch & _1288;
    assign _1290 = _1289 ? _388 : _1233;
    assign _1303 = { _1290,
                     _1294,
                     _1298,
                     _1302 };
    assign _1304 = _1303[175:64];
    assign _1308 = _1304[23:16];
    assign _1309 = _1308[7:7];
    assign _1348 = _1309 ? _1347 : _666;
    assign _1375 = _1348 < _1374;
    assign _1376 = _1375 ? _1374 : _1348;
    assign _1431 = _1376 < _1430;
    assign _1432 = _1431 ? _1430 : _1376;
    assign _1543 = _1432 < _1542;
    assign _1544 = _1543 ? _1542 : _1432;
    always @(posedge _395) begin
        if (_393)
            _1621 <= _666;
        else
            _1621 <= _1544;
    end
    always @* begin
        case (f_winner)
        0:
            _4107 <= _1621;
        1:
            _4107 <= _1799;
        2:
            _4107 <= _1938;
        default:
            _4107 <= _2077;
        endcase
    end
    assign _4109 = f_entry_now ? _666 : _4107;
    assign _5457 = { _2534,
                     _4109 };
    assign _5454 = _1279 + _5474;
    assign _5450 = _1279 == _2516;
    assign _5451 = ~ _5450;
    assign _1337 = 9'b111111111;
    assign _1338 = _1330 == _1337;
    assign _1335 = 6'b111111;
    assign _1334 = _1330[5:0];
    assign _1336 = _1334 == _1335;
    assign _1329 = 9'b000000000;
    assign _5443 = 9'b000000001;
    assign _5444 = _1330 + _5443;
    assign _5446 = _2345 ? _1329 : _5444;
    assign _389 = _5446;
    always @(posedge _395) begin
        if (_393)
            _1330 <= _1329;
        else
            _1330 <= _389;
    end
    assign _1331 = _1330[2:0];
    assign _1333 = _1331 == _2312;
    assign _1327 = _1326[63:62];
    always @* begin
        case (_1327)
        0:
            f_tick <= vdd;
        1:
            f_tick <= _1333;
        2:
            f_tick <= _1336;
        default:
            f_tick <= _1338;
        endcase
    end
    assign _5452 = f_tick & _5451;
    assign _5455 = _5452 ? _5454 : _1279;
    assign _5447 = f_a_rst[1:1];
    assign _5448 = f_act_en & _5447;
    assign _5458 = _5448 ? _5457 : _5455;
    assign _5460 = _2345 ? _2097 : _5458;
    assign _390 = _5460;
    always @(posedge _395) begin
        if (_393)
            _1279 <= _2097;
        else
            _1279 <= _390;
    end
    assign _1713 = _1669[25:24];
    always @* begin
        case (_1713)
        0:
            _1714 <= f_clk0;
        1:
            _1714 <= _1279;
        2:
            _1714 <= _1282;
        default:
            _1714 <= _1282;
        endcase
    end
    assign _1716 = _1714 == _2516;
    assign _1784 = _1716 ? _1783 : _1780;
    always @(posedge _395) begin
        if (_393)
            _1264 <= _429;
        else
            _1264 <= _1248;
    end
    assign f_chg_now = _1248 ^ _1264;
    assign _5462 = _1220 == _2564;
    assign _5464 = _5462 ? _429 : f_changed;
    assign _5461 = _1220 == _2563;
    assign _5465 = _5461 ? f_changed_all : _5464;
    assign _5467 = _2345 ? _429 : _5465;
    assign _391 = _5467;
    always @(posedge _395) begin
        if (_393)
            f_changed <= _429;
        else
            f_changed <= _391;
    end
    assign f_changed_all = f_changed | f_chg_now;
    assign _1707 = f_changed_all & f_chgmask1;
    assign _1709 = _1707 == _429;
    assign _1710 = ~ _1709;
    assign f_chgmask1 = _1669[23:16];
    assign _1706 = f_chgmask1 == _429;
    assign _1711 = _1706 | _1710;
    assign _1700 = _1669[7:0];
    assign _1698 = _1669[15:8];
    assign vdd = 1'b1;
    assign _393 = clear;
    assign _395 = clock;
    assign _397 = pins_in;
    always @(posedge _395) begin
        if (_393)
            _465 <= _429;
        else
            _465 <= _397;
    end
    always @(posedge _395) begin
        if (_393)
            _1248 <= _429;
        else
            _1248 <= _465;
    end
    assign _1699 = _1248 ^ _1698;
    assign _1701 = _1699 & _1700;
    assign _1703 = _1701 == _429;
    assign _1669 = _1243[287:176];
    assign f_valid1 = _1669[111:111];
    assign _1704 = f_valid1 & _1703;
    assign _1712 = _1704 & _1711;
    assign _1785 = _1712 & _1784;
    assign _1790 = _1785 & _1789;
    assign _1829 = _1790 & _1828;
    assign _1830 = f_in_eval & _1829;
    assign _1834 = _1830 & _1833;
    assign f_fire1 = _1834 & _1696;
    assign _2120 = f_fire1 ? _2563 : _2118;
    assign f_winner = f_fire0 ? _3383 : _2120;
    always @* begin
        case (f_winner)
        0:
            _4094 <= _4090;
        1:
            _4094 <= _4091;
        2:
            _4094 <= _4092;
        default:
            _4094 <= _4093;
        endcase
    end
    assign f_a_rst = f_entry_now ? _4095 : _4094;
    assign _5468 = f_a_rst[0:0];
    assign _1227 = f_beat == _669;
    assign f_in_fetch = _1220 == _2563;
    assign f_entry_now = f_in_fetch & _1227;
    assign f_act_en = f_entry_now | _2114;
    assign _5469 = f_act_en & _5468;
    assign _5479 = _5469 ? _5478 : _5476;
    assign _5481 = _2345 ? _2097 : _5479;
    assign _398 = _5481;
    always @(posedge _395) begin
        if (_393)
            f_clk0 <= _2097;
        else
            f_clk0 <= _398;
    end
    assign _2459 = _1326[33:32];
    always @* begin
        case (_2459)
        0:
            _2460 <= f_clk0;
        1:
            _2460 <= _1279;
        2:
            _2460 <= _1282;
        default:
            _2460 <= _1282;
        endcase
    end
    assign _2458 = _1326[49:34];
    assign _2461 = _2458 < _2460;
    assign _1326 = _1243[63:0];
    assign _2456 = _1326[31:31];
    assign _2454 = ~ _2114;
    assign _2455 = f_in_eval & _2454;
    assign _2457 = _2455 & _2456;
    assign _2462 = _2457 & _2461;
    assign _2467 = _2462 & _2466;
    assign _2475 = _2467 | f_unexp_now;
    assign f_viol_now = _2475 | f_amb_now;
    assign _5487 = f_viol_now ? _5486 : f_beat;
    assign _5490 = _2114 ? _5489 : _5487;
    assign _5483 = _1220 == _2564;
    assign _5491 = _5483 ? _5490 : f_beat;
    assign _5482 = _1220 == _2563;
    assign _5494 = _5482 ? _5493 : _5491;
    assign _5496 = _2345 ? _666 : _5494;
    assign _399 = _5496;
    always @(posedge _395) begin
        if (_393)
            f_beat <= _666;
        else
            f_beat <= _399;
    end
    assign _5499 = f_beat == _669;
    assign _5500 = _5499 ? _388 : _1233;
    assign _5497 = _1220 == _2563;
    assign _5501 = _5497 ? _5500 : _1233;
    assign _400 = _5501;
    always @(posedge _395) begin
        if (_393)
            _1233 <= _1232;
        else
            _1233 <= _400;
    end
    assign _1243 = { _1233,
                     _1236,
                     _1239,
                     _1242 };
    assign _1244 = _1243[175:64];
    assign f_valid0 = _1244[111:111];
    assign _1255 = f_valid0 & _1254;
    assign _1272 = _1255 & _1271;
    assign _1569 = _1272 & _1568;
    assign _1607 = _1569 & _1606;
    assign _1654 = _1607 & _1653;
    assign f_in_eval = _1220 == _2564;
    assign _1655 = f_in_eval & _1654;
    assign _1664 = _1655 & _1663;
    assign f_fire0 = _1664 & _1696;
    assign _1836 = f_fire0 | f_fire1;
    assign _1975 = _1836 | f_fire2;
    assign _2114 = _1975 | f_fire3;
    assign _5520 = _2114 ? _5519 : _5517;
    assign _5505 = _1220 == _2479;
    assign _5507 = _5505 ? _3383 : _1220;
    assign _5503 = _1220 == _2564;
    assign _5521 = _5503 ? _5520 : _5507;
    assign _5502 = _1220 == _2563;
    assign _5524 = _5502 ? _5523 : _5521;
    assign _402 = host_stop;
    assign _5526 = _402 ? _3383 : _5524;
    assign _5528 = _2345 ? _2563 : _5526;
    assign _403 = _5528;
    always @(posedge _395) begin
        if (_393)
            _1220 <= _3383;
        else
            _1220 <= _403;
    end
    assign _2267 = _1220 == _3383;
    assign _405 = host_verify;
    assign _3540 = _405 & _2267;
    assign _3542 = _3540 & _3541;
    assign _5530 = _3542 ? _2252 : f_sweeping;
    assign _5540 = f_sweeping ? _5539 : _5530;
    assign _406 = _5540;
    always @(posedge _395) begin
        if (_393)
            f_sweeping <= _2250;
        else
            f_sweeping <= _406;
    end
    assign _5553 = f_sweeping ? _5552 : _5546;
    assign _407 = _5553;
    always @(posedge _395) begin
        if (_393)
            f_image_valid <= _2250;
        else
            f_image_valid <= _407;
    end
    assign _409 = host_start;
    assign _2344 = _409 & f_image_valid;
    assign _2345 = _2344 & _2290;
    assign _5577 = _2345 ? _429 : _5575;
    assign _410 = _5577;
    always @(posedge _395) begin
        if (_393)
            f_pout <= _429;
        else
            f_pout <= _410;
    end
    assign _3465 = f_pout[7:7];
    assign _412 = host_pin_src;
    assign _3461 = _412[23:21];
    always @* begin
        case (_3461)
        0:
            _3472 <= _3465;
        1:
            _3472 <= f_lane0_out;
        2:
            _3472 <= _3466;
        3:
            _3472 <= _3467;
        4:
            _3472 <= _3469;
        5:
            _3472 <= f_lane1_out;
        6:
            _3472 <= _3470;
        default:
            _3472 <= _3471;
        endcase
    end
    assign _3536 = { _3472,
                     _3481,
                     _3490,
                     _3499,
                     _3508,
                     _3517,
                     _3526,
                     _3535 };
    assign _5579 = _3536 & _5578;
    assign pins_out = _5579;
    assign pins_oe = _3539;
    assign st_running = _3396;
    assign st_in_entry = f_in_fetch;
    assign st_cur_loc = _2181;
    assign st_accepting = _3395;
    assign st_taken = _3393;
    assign st_taken_edge = _3390;
    assign st_viol = _3387;
    assign st_viol_kind = _3384;
    assign st_timestamp = ts_reg;
    assign st_tx_full = _1072;
    assign st_tx_empty = _1585;
    assign st_rx_data = _3379;
    assign st_rx_empty = _3170;
    assign st_vlog_data = _3168;
    assign st_vlog_empty = _2503;
    assign st_cov_rdata = _2615;
    assign st_irq = _2507;
    assign st_halted_viol = _2440;
    assign st_rx_overflow = _2433;
    assign st_vlog_overflow = _2355;
    assign st_cov_overrun = _2348;
    assign st_host_err = _2331;
    assign st_host_err_cause = _2336;
    assign st_lane_active = _2264;
    assign st_image_valid = f_image_valid;
    assign st_verify_busy = f_sweeping;
    assign st_tx_collision = _2251;
    assign st_drops = _2201;
    assign st_lane_status = _989;
    assign st_pkt_busy = _193;
    assign st_pkt_rdata = _430;
    assign st_pkt_cnt = _424;
    assign st_spec_locs = _417;

endmodule
