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

    wire [23:0] _426;
    wire [7:0] _431;
    wire [7:0] _453;
    wire [7:0] _3;
    reg [7:0] _432;
    wire [2:0] _668;
    wire [2:0] _709;
    wire [2:0] _710;
    wire [2:0] _671;
    wire [2:0] _670;
    wire [2:0] _672;
    wire [2:0] _673;
    wire [2:0] _711;
    wire [2:0] _713;
    wire [2:0] _715;
    wire [2:0] _6;
    reg [2:0] _669;
    wire [7:0] _990;
    wire [2:0] _965;
    wire [2:0] _927;
    wire [2:0] _928;
    wire [2:0] _966;
    wire [2:0] _968;
    wire [2:0] _970;
    wire [2:0] _7;
    reg [2:0] _924;
    wire [7:0] _980;
    wire [15:0] _991;
    wire [7:0] _1097;
    wire [7:0] _1098;
    wire [7:0] _1093;
    wire _1094;
    wire _1095;
    wire _1086;
    wire _1083;
    wire _1084;
    wire _1080;
    wire _1077;
    wire _1078;
    wire _1079;
    wire _1081;
    wire _1085;
    wire _1087;
    wire _1076;
    wire _1088;
    wire _1089;
    wire _1096;
    wire [7:0] _1099;
    wire [7:0] _1101;
    wire [7:0] _9;
    reg [7:0] _1092;
    wire [7:0] _1213;
    wire _1209;
    wire _1210;
    wire _1201;
    wire _1198;
    wire _1199;
    wire _1195;
    wire _1192;
    wire _1193;
    wire _1194;
    wire _1196;
    wire _1200;
    wire _1202;
    wire _1075;
    wire _1190;
    wire _1191;
    wire _1203;
    wire _1204;
    wire _1211;
    wire [7:0] _1214;
    wire [7:0] _1216;
    wire [7:0] _10;
    reg [7:0] _1207;
    wire [7:0] _2174;
    wire _2170;
    wire _2171;
    wire _2164;
    wire _2165;
    wire _2172;
    wire [7:0] _2175;
    wire [7:0] _2177;
    wire [7:0] _11;
    reg [7:0] _2168;
    wire [7:0] _2189;
    wire _2185;
    wire _2186;
    wire _2187;
    wire [7:0] _2190;
    wire [7:0] _2192;
    wire [7:0] _12;
    reg [7:0] _2183;
    wire [7:0] _2216;
    wire _2212;
    wire _2213;
    wire _2214;
    wire [7:0] _2217;
    wire _14;
    wire [7:0] _2219;
    wire [7:0] _15;
    reg [7:0] _2210;
    wire [39:0] _2220;
    wire _2269;
    wire _2271;
    wire _2233;
    wire _2267;
    wire _2272;
    wire _2274;
    wire _17;
    reg _2270;
    wire [1:0] _2283;
    wire [2:0] _2356;
    wire [2:0] _2358;
    wire [2:0] _22;
    reg [2:0] _2355;
    wire _2351;
    wire [2:0] _2341;
    wire [2:0] _2337;
    wire [2:0] _2338;
    wire [2:0] _2342;
    wire [2:0] _2333;
    wire [2:0] _2332;
    wire [2:0] _2334;
    wire [2:0] _2331;
    wire [2:0] _2335;
    wire [2:0] _2343;
    wire _2319;
    wire _2315;
    wire _2316;
    wire _2317;
    wire _2318;
    wire _2320;
    wire _2328;
    wire _2310;
    wire _2311;
    wire _2312;
    wire _2302;
    wire _2303;
    wire [1:0] _25;
    wire _2300;
    wire _2301;
    wire _2304;
    wire _2313;
    wire _2296;
    wire _2292;
    wire _2297;
    wire _2290;
    wire _27;
    wire _2289;
    wire _2291;
    wire _2298;
    wire _2287;
    wire _2284;
    wire _2288;
    wire _2299;
    wire _2314;
    wire _2329;
    wire [2:0] _2344;
    wire _2346;
    wire _2347;
    wire _2352;
    wire _2360;
    wire _29;
    wire _2362;
    wire _30;
    reg _2350;
    wire _2205;
    wire _2206;
    wire _2197;
    wire _2207;
    wire _2369;
    wire _2371;
    wire _32;
    reg _2367;
    wire _2180;
    wire _2376;
    wire _2378;
    wire _34;
    reg _2374;
    wire _2417;
    wire f_pkt_drop1;
    wire _36;
    wire _2441;
    wire f_pkt_drop0;
    wire _37;
    wire _2448;
    wire _2446;
    wire _2162;
    wire _2155;
    wire _2163;
    wire _1188;
    wire _1184;
    wire _1189;
    wire _2443;
    wire _38;
    wire _2444;
    wire _2445;
    wire _2447;
    wire _2449;
    wire _2454;
    wire _2456;
    wire _39;
    reg _2452;
    wire _2460;
    wire _2461;
    wire _2466;
    wire _43;
    wire _2468;
    wire _2470;
    wire _44;
    reg _2464;
    wire _2499;
    wire _2501;
    wire _2497;
    wire _2503;
    wire _2504;
    wire _2505;
    wire _2472;
    wire _2506;
    wire _2508;
    wire _45;
    reg _2459;
    wire _2523;
    wire [4:0] _47;
    wire [5:0] _2516;
    wire _2517;
    wire _2518;
    wire _49;
    wire _2519;
    wire [4:0] _2511;
    wire [4:0] _2509;
    wire [4:0] _51;
    wire _2510;
    wire [4:0] _2512;
    wire [5:0] _2513;
    wire _2514;
    wire _2515;
    wire _2520;
    wire _2524;
    wire _2525;
    wire _2526;
    wire _2628;
    wire _2627;
    wire _2629;
    wire [31:0] _2626;
    wire _2620;
    wire _2618;
    wire _2616;
    wire _54;
    wire _2615;
    wire _2617;
    wire _2619;
    wire f_host_cov_we;
    wire _2622;
    wire [11:0] _2609;
    wire _2606;
    wire _2607;
    wire [11:0] _2608;
    wire _2610;
    wire [11:0] _2611;
    wire [11:0] _2612;
    wire [11:0] _2598;
    wire [11:0] _2559;
    wire [11:0] _2556;
    wire [12:0] _2553;
    wire [9:0] _2550;
    wire [12:0] _2551;
    wire [12:0] _2552;
    reg [2:0] _2527;
    wire [2:0] _55;
    reg [2:0] _2547;
    wire [12:0] _2548;
    wire [12:0] _2533;
    wire [12:0] _2532;
    wire [15:0] _2528;
    wire _2531;
    wire [12:0] _2534;
    wire [12:0] _56;
    reg [12:0] _2543;
    wire _2549;
    wire [12:0] _2554;
    wire [12:0] _2540;
    wire _2555;
    wire [11:0] _2558;
    wire [15:0] _2535;
    wire _2536;
    wire _57;
    reg _2539;
    wire [11:0] _2560;
    wire [11:0] _58;
    reg [11:0] _2599;
    wire [11:0] _2563;
    reg [1:0] _2529;
    reg [15:0] _2530;
    wire [15:0] _2561;
    wire _2562;
    wire [11:0] _2565;
    wire [11:0] _59;
    reg [11:0] _2596;
    wire _2600;
    wire _2601;
    wire [11:0] _2602;
    wire [11:0] _2593;
    wire _2603;
    wire [11:0] _2604;
    wire _2592;
    wire [11:0] _2605;
    wire [7:0] _2588;
    wire [1:0] _2583;
    wire [1:0] _2582;
    wire _2567;
    wire _2566;
    wire _2568;
    wire _60;
    reg _2581;
    wire [1:0] _2584;
    wire [6:0] _2578;
    wire [8:0] _2585;
    wire [7:0] _2576;
    wire [8:0] _2577;
    wire [8:0] _2586;
    wire _2587;
    wire [7:0] _2590;
    wire [31:0] _2613;
    wire [31:0] _62;
    wire [31:0] _2614;
    reg [31:0] _2623[0:255];
    wire [7:0] _63;
    reg [7:0] _2574;
    wire [7:0] _2201;
    wire [7:0] _64;
    reg [7:0] _2204;
    wire [7:0] _66;
    wire [7:0] _2571;
    wire _2569;
    wire _68;
    wire _2193;
    wire _2570;
    wire _69;
    reg _2196;
    wire _70;
    reg _2295;
    wire [7:0] _2575;
    wire [31:0] _2624;
    reg [31:0] _2630;
    wire [31:0] _71;
    wire _2631;
    wire _2632;
    wire [31:0] _2634;
    wire _3184;
    wire _3185;
    wire [47:0] _3182;
    reg [47:0] _3186;
    wire _3178;
    wire _3179;
    reg [47:0] _3180;
    wire _3172;
    wire _3173;
    reg [47:0] _3174;
    wire _3166;
    wire _3167;
    reg [47:0] _3168;
    wire _3160;
    wire _3161;
    reg [47:0] _3162;
    wire _3154;
    wire _3155;
    reg [47:0] _3156;
    wire _3148;
    wire _3149;
    reg [47:0] _3150;
    wire [2:0] _2641;
    wire [2:0] _2642;
    wire [2:0] _74;
    reg [2:0] _2639;
    wire _3142;
    wire _3143;
    wire [2:0] _3109;
    wire [28:0] _2650;
    wire [28:0] _2649;
    wire [28:0] _2652;
    wire [28:0] _2653;
    wire [2:0] _2646;
    wire _2648;
    wire [28:0] _2654;
    wire [28:0] _75;
    reg [28:0] ts_hi_m1;
    wire [28:0] _3107;
    wire [2:0] _2672;
    wire _2668;
    wire _2669;
    wire _2666;
    wire _2670;
    wire [2:0] _2673;
    wire _2663;
    wire _2664;
    wire _2661;
    wire _2660;
    wire _2662;
    wire _2665;
    wire [2:0] _2675;
    wire _2656;
    wire [2:0] _2676;
    wire [2:0] _76;
    reg [2:0] _2659;
    wire _3098;
    wire [2:0] _3100;
    wire [2:0] _2693;
    wire _2689;
    wire _2690;
    wire _2687;
    wire _2691;
    wire [2:0] _2694;
    wire _2684;
    wire _2685;
    wire _2682;
    wire _2681;
    wire _2683;
    wire _2686;
    wire [2:0] _2696;
    wire _2677;
    wire [2:0] _2697;
    wire [2:0] _77;
    reg [2:0] _2680;
    wire _3095;
    wire [2:0] _3097;
    wire [2:0] _3101;
    wire [2:0] _2714;
    wire _2710;
    wire _2711;
    wire _2708;
    wire _2712;
    wire [2:0] _2715;
    wire _2705;
    wire _2706;
    wire _2703;
    wire _2702;
    wire _2704;
    wire _2707;
    wire [2:0] _2717;
    wire _2698;
    wire [2:0] _2718;
    wire [2:0] _78;
    reg [2:0] _2701;
    wire _3091;
    wire [2:0] _3093;
    wire [2:0] _2735;
    wire _2731;
    wire _2732;
    wire _2729;
    wire _2733;
    wire [2:0] _2736;
    wire _2726;
    wire _2727;
    wire _2724;
    wire _2723;
    wire _2725;
    wire _2728;
    wire [2:0] _2738;
    wire _2719;
    wire [2:0] _2739;
    wire [2:0] _79;
    reg [2:0] _2722;
    wire _3088;
    wire [2:0] _3090;
    wire [2:0] _3094;
    wire [2:0] _3102;
    wire [2:0] _2756;
    wire _2752;
    wire _2753;
    wire _2750;
    wire _2754;
    wire [2:0] _2757;
    wire _2747;
    wire _2748;
    wire _2745;
    wire _2744;
    wire _2746;
    wire _2749;
    wire [2:0] _2759;
    wire _2740;
    wire [2:0] _2760;
    wire [2:0] _80;
    reg [2:0] _2743;
    wire _3083;
    wire [2:0] _3085;
    wire [2:0] _2777;
    wire _2773;
    wire _2774;
    wire _2771;
    wire _2775;
    wire [2:0] _2778;
    wire _2768;
    wire _2769;
    wire _2766;
    wire _2765;
    wire _2767;
    wire _2770;
    wire [2:0] _2780;
    wire _2761;
    wire [2:0] _2781;
    wire [2:0] _81;
    reg [2:0] _2764;
    wire _3080;
    wire [2:0] _3082;
    wire [2:0] _3086;
    wire [2:0] _2798;
    wire _2794;
    wire _2795;
    wire _2792;
    wire _2796;
    wire [2:0] _2799;
    wire _2789;
    wire _2790;
    wire _2787;
    wire _2786;
    wire _2788;
    wire _2791;
    wire [2:0] _2801;
    wire _2782;
    wire [2:0] _2802;
    wire [2:0] _82;
    reg [2:0] _2785;
    wire _3076;
    wire [2:0] _3078;
    wire [2:0] _2819;
    wire _2815;
    wire _2816;
    wire _2813;
    wire _2817;
    wire [2:0] _2820;
    wire _2810;
    wire _2811;
    wire _2808;
    wire _2807;
    wire _2809;
    wire _2812;
    wire [2:0] _2822;
    wire _2803;
    wire [2:0] _2823;
    wire [2:0] _83;
    reg [2:0] _2806;
    wire _3073;
    wire [2:0] _3075;
    wire [2:0] _3079;
    wire [2:0] _3087;
    wire [2:0] _3103;
    wire _3068;
    wire _3067;
    wire _3069;
    wire _3065;
    wire _3064;
    wire _3066;
    wire _3070;
    wire _3061;
    wire _3060;
    wire _3062;
    wire _3058;
    wire _3057;
    wire _3059;
    wire _3063;
    wire _3071;
    wire [2:0] _3104;
    wire [2:0] _2841;
    wire _2837;
    wire _2838;
    wire _2835;
    wire _2839;
    wire [2:0] _2842;
    wire _2832;
    wire _2833;
    wire _2831;
    wire _2834;
    wire [2:0] _2844;
    wire _2825;
    wire [2:0] _2830;
    wire _2824;
    wire [2:0] _2845;
    wire [2:0] _84;
    reg [2:0] _2828;
    wire _3046;
    wire _3045;
    wire _3047;
    wire [2:0] _3049;
    wire [2:0] _2863;
    wire _2859;
    wire _2860;
    wire _2857;
    wire _2861;
    wire [2:0] _2864;
    wire _2854;
    wire _2855;
    wire _2853;
    wire _2856;
    wire [2:0] _2866;
    wire _2847;
    wire [2:0] _2852;
    wire _2846;
    wire [2:0] _2867;
    wire [2:0] _85;
    reg [2:0] _2850;
    wire _3041;
    wire _3040;
    wire _3042;
    wire [2:0] _3044;
    wire _3050;
    wire [2:0] _3051;
    wire [2:0] _2885;
    wire _2881;
    wire _2882;
    wire _2879;
    wire _2883;
    wire [2:0] _2886;
    wire _2876;
    wire _2877;
    wire _2875;
    wire _2878;
    wire [2:0] _2888;
    wire _2869;
    wire [2:0] _2874;
    wire _2868;
    wire [2:0] _2889;
    wire [2:0] _86;
    reg [2:0] _2872;
    wire _3034;
    wire _3033;
    wire _3035;
    wire [2:0] _3037;
    wire [2:0] _2907;
    wire _2903;
    wire _2904;
    wire _2901;
    wire _2905;
    wire [2:0] _2908;
    wire _2898;
    wire _2899;
    wire _2897;
    wire _2900;
    wire [2:0] _2910;
    wire _2891;
    wire [2:0] _2896;
    wire _2890;
    wire [2:0] _2911;
    wire [2:0] _87;
    reg [2:0] _2894;
    wire _3029;
    wire _3028;
    wire _3030;
    wire [2:0] _3032;
    wire _3038;
    wire [2:0] _3039;
    wire _3052;
    wire [2:0] _3053;
    wire [2:0] _2929;
    wire _2925;
    wire _2926;
    wire _2923;
    wire _2927;
    wire [2:0] _2930;
    wire _2920;
    wire _2921;
    wire _2919;
    wire _2922;
    wire [2:0] _2932;
    wire _2913;
    wire [2:0] _2918;
    wire _2912;
    wire [2:0] _2933;
    wire [2:0] _88;
    reg [2:0] _2916;
    wire _3020;
    wire _3019;
    wire _3021;
    wire [2:0] _3023;
    wire [2:0] _2951;
    wire _2947;
    wire _2948;
    wire _2945;
    wire _2949;
    wire [2:0] _2952;
    wire _2942;
    wire _2943;
    wire _2941;
    wire _2944;
    wire [2:0] _2954;
    wire _2935;
    wire [2:0] _2940;
    wire _2934;
    wire [2:0] _2955;
    wire [2:0] _89;
    reg [2:0] _2938;
    wire _3015;
    wire _3014;
    wire _3016;
    wire [2:0] _3018;
    wire _3024;
    wire [2:0] _3025;
    wire [2:0] _2973;
    wire _2969;
    wire _2970;
    wire _2967;
    wire _2971;
    wire [2:0] _2974;
    wire _2964;
    wire _2965;
    wire _2963;
    wire _2966;
    wire [2:0] _2976;
    wire _2957;
    wire [2:0] _2962;
    wire _2956;
    wire [2:0] _2977;
    wire [2:0] _90;
    reg [2:0] _2960;
    wire _3008;
    wire _3007;
    wire _3009;
    wire [2:0] _3011;
    wire [2:0] _2995;
    wire _2991;
    wire _2992;
    wire _2989;
    wire _2993;
    wire [2:0] _2996;
    wire _2986;
    wire _2987;
    wire _2985;
    wire _2988;
    wire [2:0] _2998;
    wire _2979;
    wire [2:0] _2984;
    wire _2978;
    wire [2:0] _2999;
    wire [2:0] _91;
    reg [2:0] _2982;
    wire _3003;
    wire _3002;
    wire _3004;
    wire [2:0] _3006;
    wire _3012;
    wire [2:0] _3013;
    wire _3026;
    wire [2:0] _3027;
    wire _3054;
    wire [2:0] _3055;
    wire [2:0] _3056;
    wire [2:0] _3105;
    wire [2:0] _3000;
    wire _3106;
    wire [28:0] _3108;
    wire [31:0] _3110;
    wire [47:0] _3114;
    reg [47:0] _3117;
    wire [47:0] _92;
    reg [47:0] _3144;
    wire [2:0] _3137;
    wire [3:0] _2521;
    wire [3:0] _3126;
    wire [3:0] _3127;
    wire [3:0] _3125;
    wire [3:0] _3128;
    wire [3:0] _2178;
    wire _2179;
    wire _2635;
    reg _3120;
    wire _93;
    wire _2636;
    wire _3123;
    wire [3:0] _3129;
    reg [3:0] _3132;
    wire [3:0] _94;
    wire _2522;
    wire _3121;
    wire _96;
    wire _3122;
    wire [2:0] _3138;
    wire [2:0] _97;
    reg [2:0] _3135;
    reg [47:0] _3187;
    wire [4:0] _3394;
    wire _3395;
    wire _3396;
    reg [7:0] _3397;
    wire [4:0] _3388;
    wire _3389;
    wire _3390;
    reg [7:0] _3391;
    wire [4:0] _3382;
    wire _3383;
    wire _3384;
    reg [7:0] _3385;
    wire [4:0] _3376;
    wire _3377;
    wire _3378;
    reg [7:0] _3379;
    wire [4:0] _3370;
    wire _3371;
    wire _3372;
    reg [7:0] _3373;
    wire [4:0] _3364;
    wire _3365;
    wire _3366;
    reg [7:0] _3367;
    wire [4:0] _3358;
    wire _3359;
    wire _3360;
    reg [7:0] _3361;
    wire [4:0] _3352;
    wire _3353;
    wire _3354;
    reg [7:0] _3355;
    wire [4:0] _3346;
    wire _3347;
    wire _3348;
    reg [7:0] _3349;
    wire [4:0] _3340;
    wire _3341;
    wire _3342;
    reg [7:0] _3343;
    wire [4:0] _3334;
    wire _3335;
    wire _3336;
    reg [7:0] _3337;
    wire [4:0] _3328;
    wire _3329;
    wire _3330;
    reg [7:0] _3331;
    wire [4:0] _3322;
    wire _3323;
    wire _3324;
    reg [7:0] _3325;
    wire [4:0] _3316;
    wire _3317;
    wire _3318;
    reg [7:0] _3319;
    wire [4:0] _3310;
    wire _3311;
    wire _3312;
    reg [7:0] _3313;
    wire [4:0] _3304;
    wire _3305;
    wire _3306;
    reg [7:0] _3307;
    wire [4:0] _3298;
    wire _3299;
    wire _3300;
    reg [7:0] _3301;
    wire [4:0] _3292;
    wire _3293;
    wire _3294;
    reg [7:0] _3295;
    wire [4:0] _3286;
    wire _3287;
    wire _3288;
    reg [7:0] _3289;
    wire [4:0] _3280;
    wire _3281;
    wire _3282;
    reg [7:0] _3283;
    wire [4:0] _3274;
    wire _3275;
    wire _3276;
    reg [7:0] _3277;
    wire [4:0] _3268;
    wire _3269;
    wire _3270;
    reg [7:0] _3271;
    wire [4:0] _3262;
    wire _3263;
    wire _3264;
    reg [7:0] _3265;
    wire [4:0] _3256;
    wire _3257;
    wire _3258;
    reg [7:0] _3259;
    wire [4:0] _3250;
    wire _3251;
    wire _3252;
    reg [7:0] _3253;
    wire [4:0] _3244;
    wire _3245;
    wire _3246;
    reg [7:0] _3247;
    wire [4:0] _3238;
    wire _3239;
    wire _3240;
    reg [7:0] _3241;
    wire [4:0] _3232;
    wire _3233;
    wire _3234;
    reg [7:0] _3235;
    wire [4:0] _3226;
    wire _3227;
    wire _3228;
    reg [7:0] _3229;
    wire [4:0] _3220;
    wire _3221;
    wire _3222;
    reg [7:0] _3223;
    wire _3215;
    wire _3216;
    reg [7:0] _3217;
    wire [4:0] _3196;
    wire [4:0] _3197;
    wire [4:0] _100;
    reg [4:0] _3194;
    wire _3209;
    wire _3210;
    reg [7:0] _3211;
    wire [4:0] _3204;
    wire [4:0] _3205;
    wire [4:0] _101;
    reg [4:0] _3202;
    reg [7:0] _3398;
    wire [31:0] _3399;
    wire [31:0] _3400;
    wire [31:0] _105;
    reg [31:0] ts_reg;
    wire [1:0] _3402;
    wire [1:0] _3111;
    wire [1:0] _3113;
    reg [1:0] _3403;
    reg _3406;
    reg [1:0] _3409;
    reg _3412;
    wire _3413;
    wire _3414;
    wire _3415;
    wire [7:0] _3556;
    wire [7:0] _3557;
    wire [7:0] _3437;
    wire [7:0] _3435;
    wire [7:0] _3434;
    wire [7:0] _3433;
    wire [7:0] _3432;
    reg [7:0] _3436;
    wire [7:0] _3438;
    wire [7:0] _3439;
    wire [7:0] _3430;
    wire [7:0] _3431;
    wire [7:0] _3440;
    wire [7:0] _3474;
    wire [7:0] _3475;
    wire [7:0] _3477;
    wire [7:0] _3479;
    wire [7:0] _115;
    reg [7:0] f_poe;
    wire [7:0] _3558;
    wire [7:0] _118;
    wire [7:0] _5683;
    wire _3553;
    wire _3552;
    wire _3550;
    wire _3551;
    wire _3549;
    wire _3548;
    wire _3547;
    wire [2:0] _3546;
    reg _3554;
    wire _3544;
    wire _3543;
    wire _3541;
    wire _3542;
    wire _3540;
    wire _3539;
    wire _3538;
    wire [2:0] _3537;
    reg _3545;
    wire _3535;
    wire _3534;
    wire _3532;
    wire _3533;
    wire _3531;
    wire _3530;
    wire _3529;
    wire [2:0] _3528;
    reg _3536;
    wire _3526;
    wire _3525;
    wire _3523;
    wire _3524;
    wire _3522;
    wire _3521;
    wire _3520;
    wire [2:0] _3519;
    reg _3527;
    wire _3517;
    wire _3516;
    wire _3514;
    wire _3515;
    wire _3513;
    wire _3512;
    wire _3511;
    wire [2:0] _3510;
    reg _3518;
    wire _3508;
    wire _3507;
    wire _3505;
    wire _3506;
    wire _3504;
    wire _3503;
    wire _3502;
    wire [2:0] _3501;
    reg _3509;
    wire _3499;
    wire _3498;
    wire _3496;
    wire _3497;
    wire _3495;
    wire _3494;
    wire _3493;
    wire [2:0] _3492;
    reg _3500;
    wire _3490;
    wire _3489;
    wire _3487;
    wire _3488;
    wire _3486;
    wire _3485;
    wire [2:0] _5675;
    wire _5672;
    wire [1:0] _5673;
    wire [3:0] _5674;
    wire [6:0] _5676;
    wire [7:0] _5677;
    wire [7:0] _5678;
    wire _3471;
    wire _3470;
    wire _3469;
    wire _3467;
    wire _3468;
    wire _3465;
    wire _3466;
    wire _3462;
    wire _3463;
    wire _3464;
    wire _3459;
    wire _3460;
    wire _3461;
    wire _3456;
    wire _3455;
    wire _3457;
    wire _3454;
    wire _3458;
    wire [7:0] _3472;
    wire _3441;
    wire _3447;
    wire [7:0] _3473;
    wire [7:0] _5670;
    wire [7:0] _5666;
    wire [7:0] _5664;
    wire [7:0] _5663;
    wire [7:0] _5662;
    wire [7:0] _5661;
    reg [7:0] _5665;
    wire [7:0] _5667;
    wire [7:0] _5668;
    wire [7:0] _3428;
    wire [7:0] _3426;
    wire [7:0] _3425;
    wire [7:0] _3424;
    wire [7:0] _3423;
    reg [7:0] _3427;
    wire [7:0] _3429;
    wire [7:0] _5659;
    wire [7:0] _5660;
    wire [7:0] _5669;
    wire [7:0] _5671;
    wire [7:0] _5679;
    wire _3417;
    wire _3418;
    wire _3419;
    wire [7:0] _5680;
    wire [6:0] _2307;
    wire _2308;
    wire [6:0] _2305;
    wire _2306;
    wire _2309;
    wire [31:0] _120;
    wire [31:0] _5652;
    wire [31:0] _3673;
    wire [30:0] _3671;
    wire [31:0] _3672;
    wire [31:0] _3674;
    wire [30:0] _3668;
    wire [31:0] _3669;
    wire [30:0] _3661;
    wire [31:0] _3662;
    wire [31:0] _3664;
    wire [30:0] _3658;
    wire [31:0] _3659;
    wire [30:0] _3651;
    wire [31:0] _3652;
    wire [31:0] _3654;
    wire [30:0] _3648;
    wire [31:0] _3649;
    wire [30:0] _3641;
    wire [31:0] _3642;
    wire [31:0] _3644;
    wire [30:0] _3638;
    wire [31:0] _3639;
    wire [30:0] _3631;
    wire [31:0] _3632;
    wire [31:0] _3634;
    wire [30:0] _3628;
    wire [31:0] _3629;
    wire [30:0] _3621;
    wire [31:0] _3622;
    wire [31:0] _3624;
    wire [30:0] _3618;
    wire [31:0] _3619;
    wire [30:0] _3611;
    wire [31:0] _3612;
    wire [31:0] _3614;
    wire [30:0] _3608;
    wire [31:0] _3609;
    wire [30:0] _3601;
    wire [31:0] _3602;
    wire [31:0] _3604;
    wire [30:0] _3598;
    wire [31:0] _3599;
    wire [7:0] _3592;
    wire [7:0] _3591;
    wire [7:0] _3590;
    wire [7:0] _3589;
    wire [7:0] _3588;
    wire [7:0] _3587;
    wire [7:0] _3586;
    wire [7:0] _3585;
    wire [7:0] _3584;
    wire [7:0] _3583;
    wire [7:0] _3582;
    wire [7:0] _3581;
    wire [7:0] _3580;
    wire [7:0] _3579;
    wire [7:0] _3578;
    wire [7:0] _3577;
    wire [12:0] _3574;
    wire [12:0] _3575;
    wire [3:0] _3576;
    reg [7:0] _3593;
    wire [23:0] _3573;
    wire [31:0] _3594;
    wire _3571;
    wire _3572;
    wire [31:0] _3676;
    wire [31:0] _3566;
    wire [31:0] _3677;
    wire [31:0] _121;
    reg [31:0] _3564;
    wire [31:0] _3595;
    wire _3596;
    wire [31:0] _3605;
    wire _3606;
    wire [31:0] _3615;
    wire _3616;
    wire [31:0] _3625;
    wire _3626;
    wire [31:0] _3635;
    wire _3636;
    wire [31:0] _3645;
    wire _3646;
    wire [31:0] _3655;
    wire _3656;
    wire [31:0] _3665;
    wire _3666;
    wire [31:0] _3675;
    wire [31:0] _5653;
    wire f_sw_match;
    wire _5655;
    wire _5657;
    wire _5646;
    wire _5647;
    wire _5649;
    wire _5651;
    wire f_sw_last;
    wire _5642;
    wire _123;
    wire _5636;
    wire _5637;
    wire _5638;
    wire _5639;
    wire _5644;
    wire _3560;
    wire [1:0] _5628;
    wire [1:0] _5624;
    wire [1:0] _2498;
    wire _5615;
    wire [1:0] _5617;
    wire _5614;
    wire [1:0] _5619;
    wire _5613;
    wire [1:0] _5621;
    wire [1:0] _5622;
    wire [7:0] _2111;
    wire _2113;
    wire _2104;
    wire [15:0] _2099;
    wire _2100;
    wire _2101;
    wire _2098;
    wire _2102;
    wire _2105;
    wire [3:0] _2095;
    wire _2097;
    wire _2106;
    wire _2093;
    wire _2089;
    wire _2090;
    wire _2087;
    wire _2091;
    wire _2094;
    wire _2085;
    wire [15:0] _2080;
    wire _2081;
    wire _2075;
    wire _2082;
    wire _2073;
    wire _2083;
    wire _2086;
    wire [1:0] _2072;
    reg _2107;
    wire _2071;
    wire _2108;
    wire _2068;
    wire [3:0] _2066;
    reg _2067;
    wire _2069;
    wire [15:0] _2061;
    wire _2063;
    wire [16:0] _2056;
    wire [15:0] _2052;
    wire [16:0] _2053;
    wire [16:0] _2054;
    reg [16:0] _2057;
    wire _2058;
    wire _2059;
    wire [15:0] _2048;
    wire _2050;
    wire [13:0] _2001;
    wire [16:0] _2041;
    wire [15:0] _1999;
    wire [16:0] _2000;
    wire [16:0] _2042;
    reg [16:0] _2045;
    wire [16:0] _1997;
    wire _2046;
    wire _2047;
    wire _2051;
    wire _2060;
    wire [1:0] _1993;
    reg [15:0] _1994;
    wire _1996;
    wire _2064;
    wire [7:0] _1987;
    wire _1989;
    wire _1990;
    wire _1986;
    wire _1991;
    wire [7:0] _1980;
    wire [7:0] _1978;
    wire [7:0] _1979;
    wire [7:0] _1981;
    wire _1983;
    wire _1984;
    wire _1992;
    wire _2065;
    wire _2070;
    wire _2109;
    wire _2110;
    wire _2114;
    wire f_fire3;
    wire [7:0] _1663;
    wire _1665;
    wire _1651;
    wire _1647;
    wire _1648;
    wire _1645;
    wire _1649;
    wire _1652;
    wire [3:0] _1642;
    wire _1644;
    wire _1653;
    wire _1637;
    wire _1633;
    wire _1634;
    wire _1631;
    wire _1635;
    wire _1638;
    wire _1629;
    wire [15:0] _1624;
    wire _1625;
    wire _1619;
    wire _1626;
    wire _1617;
    wire _1627;
    wire _1630;
    wire [1:0] _1616;
    reg _1654;
    wire _1615;
    wire _1655;
    wire _1607;
    wire [3:0] _1572;
    reg _1606;
    wire _1608;
    wire [15:0] _1567;
    wire _1569;
    wire [15:0] _1558;
    wire [16:0] _1559;
    wire [16:0] _1560;
    reg [16:0] _1563;
    wire _1564;
    wire _1565;
    wire [15:0] _1554;
    wire _1556;
    wire [16:0] _1547;
    wire [15:0] _1307;
    wire [16:0] _1308;
    wire [16:0] _1548;
    reg [16:0] _1551;
    wire [16:0] _1288;
    wire _1552;
    wire _1553;
    wire _1557;
    wire _1566;
    wire [1:0] _1275;
    reg [15:0] _1285;
    wire _1287;
    wire _1570;
    wire [7:0] _1269;
    wire _1271;
    wire _1272;
    wire _1260;
    wire _1273;
    wire [7:0] _1253;
    wire [7:0] _1251;
    wire [7:0] _1252;
    wire [7:0] _1254;
    wire _1256;
    wire [127:0] _1234;
    wire [2:0] _5598;
    wire [2:0] _5594;
    wire _5589;
    wire [2:0] _5591;
    wire [7:0] _2489;
    wire _2491;
    wire _2492;
    wire _2487;
    wire _2488;
    wire f_unexp_now;
    wire _3681;
    wire _3682;
    wire _3684;
    wire _3685;
    wire _3680;
    wire _3678;
    wire _3686;
    wire _124;
    reg _2484;
    wire _2485;
    wire [15:0] _5583;
    wire [15:0] _5579;
    wire [15:0] _5580;
    wire _5576;
    wire _5577;
    wire _5578;
    wire [15:0] _5581;
    wire [2:0] _4114;
    wire [2:0] _4112;
    wire [2:0] _4111;
    wire [2:0] _4110;
    wire [2:0] _4109;
    wire [7:0] _1972;
    wire _1974;
    wire _1965;
    wire _1961;
    wire _1962;
    wire _1959;
    wire _1963;
    wire _1966;
    wire [3:0] _1956;
    wire _1958;
    wire _1967;
    wire _1954;
    wire _1950;
    wire _1951;
    wire _1948;
    wire _1952;
    wire _1955;
    wire _1946;
    wire [15:0] _1941;
    wire _1942;
    wire _1936;
    wire _1943;
    wire _1934;
    wire _1944;
    wire _1947;
    wire [1:0] _1933;
    reg _1968;
    wire _1932;
    wire _1969;
    wire _1929;
    wire [3:0] _1927;
    reg _1928;
    wire _1930;
    wire [15:0] _1922;
    wire _1924;
    wire [15:0] _1913;
    wire [16:0] _1914;
    wire [16:0] _1915;
    reg [16:0] _1918;
    wire _1919;
    wire _1920;
    wire [15:0] _1909;
    wire _1911;
    wire [16:0] _1902;
    wire [15:0] _1860;
    wire [16:0] _1861;
    wire [16:0] _1903;
    reg [16:0] _1906;
    wire [16:0] _1858;
    wire _1907;
    wire _1908;
    wire _1912;
    wire _1921;
    wire [1:0] _1854;
    reg [15:0] _1855;
    wire _1857;
    wire _1925;
    wire [7:0] _1848;
    wire _1850;
    wire _1851;
    wire _1847;
    wire _1852;
    wire [7:0] _1841;
    wire [7:0] _1839;
    wire [7:0] _1840;
    wire [7:0] _1842;
    wire _1844;
    wire _1845;
    wire _1853;
    wire _1926;
    wire _1931;
    wire _1970;
    wire _1971;
    wire _1975;
    wire f_fire2;
    wire [1:0] _2120;
    wire _1697;
    wire [7:0] f_chgmask3;
    wire f_valid3;
    wire [7:0] _1687;
    wire [7:0] f_chgmask2;
    wire f_valid2;
    wire [7:0] _1681;
    wire [7:0] _1675;
    wire [7:0] f_chgmask0;
    wire [7:0] _1669;
    wire [7:0] f_watch;
    wire [7:0] _1670;
    wire [7:0] _1676;
    wire [7:0] _1682;
    wire [7:0] f_relevant;
    wire [7:0] _1689;
    wire _1691;
    wire _1692;
    wire f_amb_now;
    wire _1694;
    wire _1698;
    wire [7:0] _1661;
    wire [7:0] _3691;
    wire [7:0] _3692;
    wire _3688;
    wire [7:0] _3690;
    wire _3687;
    wire [7:0] _3693;
    wire [7:0] _3695;
    wire [7:0] _125;
    reg [7:0] _1660;
    wire [7:0] f_multi_eff;
    wire [7:0] _1833;
    wire _1835;
    wire _1826;
    wire _1822;
    wire _1823;
    wire _1820;
    wire _1824;
    wire _1827;
    wire [15:0] _1640;
    wire _3700;
    wire _3699;
    wire _3701;
    wire _3698;
    wire _3702;
    wire _3697;
    wire _3703;
    wire [14:0] _3696;
    wire [15:0] _3704;
    wire [15:0] _126;
    reg [15:0] _1641;
    wire [3:0] _1817;
    wire _1819;
    wire _1828;
    wire _1815;
    wire _1811;
    wire _1812;
    wire _1809;
    wire _1813;
    wire _1816;
    wire _1807;
    wire [15:0] _1802;
    wire _1803;
    wire _1797;
    wire _1804;
    wire _1795;
    wire _1805;
    wire _1808;
    wire [1:0] _1794;
    reg _1829;
    wire [1:0] _128;
    wire [1:0] _3705;
    wire [1:0] _129;
    reg [1:0] _1612;
    wire _1614;
    wire _1793;
    wire _1830;
    wire _1790;
    wire _3709;
    wire _3707;
    wire _3710;
    wire _3712;
    wire _3714;
    wire _130;
    reg _979;
    wire [15:0] _3721;
    wire [15:0] _3722;
    wire _3724;
    wire _3715;
    wire _3725;
    wire _3727;
    wire _3728;
    wire _3729;
    wire _3730;
    wire _3732;
    wire _3734;
    wire _131;
    reg _976;
    wire [15:0] _133;
    wire [15:0] _135;
    wire [15:0] _3772;
    wire [15:0] _3773;
    wire [15:0] _3774;
    wire _3776;
    wire _3747;
    wire _3748;
    wire _3750;
    wire _3751;
    wire _3752;
    wire _3753;
    wire _3755;
    wire _136;
    reg g_crc_bad;
    wire _3749;
    wire _3766;
    wire [5:0] _3764;
    wire _3765;
    wire _3767;
    wire _3768;
    wire _3769;
    wire _3770;
    wire _3771;
    wire _3759;
    wire _3757;
    wire _3756;
    wire _3758;
    wire _3760;
    wire _137;
    reg g_resid_chk;
    wire _3777;
    wire _3779;
    wire _3781;
    wire _138;
    reg _973;
    wire _3785;
    wire _3783;
    wire _3786;
    wire _3788;
    wire _3790;
    wire _139;
    reg _989;
    wire [15:0] _3797;
    wire [15:0] _3798;
    wire _3800;
    wire _3791;
    wire _3801;
    wire _3803;
    wire _3804;
    wire _3805;
    wire _3806;
    wire _3808;
    wire _3810;
    wire _140;
    reg _986;
    wire [15:0] _142;
    wire [15:0] _144;
    wire [15:0] _3848;
    wire [15:0] _3849;
    wire [15:0] _3850;
    wire _3852;
    wire _3823;
    wire _3824;
    wire _3826;
    wire _3827;
    wire _3828;
    wire _3829;
    wire _3831;
    wire _145;
    reg g_crc_bad_0;
    wire _3825;
    wire _3842;
    wire _3841;
    wire _3843;
    wire _3844;
    wire _3845;
    wire _3846;
    wire _3847;
    wire _3835;
    wire _3833;
    wire _3832;
    wire _3834;
    wire _3836;
    wire _146;
    reg g_resid_chk_0;
    wire _3853;
    wire _3855;
    wire _3857;
    wire _147;
    reg _983;
    wire [7:0] _149;
    wire [6:0] _1604;
    wire [6:0] _1603;
    wire _1605;
    wire _1601;
    wire _1599;
    wire _1597;
    wire _1595;
    wire _1593;
    wire _1591;
    wire _1589;
    wire _1588;
    wire _1590;
    wire _1592;
    wire _1594;
    wire _1596;
    wire _1598;
    wire _1600;
    wire f_flag6;
    wire [5:0] _1071;
    wire [5:0] _3874;
    wire [5:0] _3870;
    wire [5:0] _3868;
    wire [5:0] _3871;
    wire _3189;
    wire _3198;
    wire _151;
    wire _3199;
    wire _3190;
    wire _3864;
    wire _3860;
    wire _3858;
    wire _3859;
    wire _3861;
    wire _3865;
    wire f_rx_push;
    wire _3191;
    wire _3866;
    wire [5:0] _3872;
    reg [5:0] _3875;
    wire [5:0] _153;
    wire _1072;
    wire _1585;
    wire [6:0] _4092;
    wire [7:0] _4093;
    wire _4090;
    wire _4089;
    wire _4088;
    wire _4087;
    wire _4086;
    wire _4085;
    wire _4084;
    wire _4083;
    wire [7:0] _4091;
    wire [7:0] _4082;
    reg [7:0] _4094;
    wire [7:0] _4095;
    wire [7:0] _154;
    reg [7:0] _1580;
    wire _1581;
    wire [7:0] _4106;
    wire [7:0] _4105;
    wire [7:0] _4104;
    wire [1:0] _4101;
    wire [1:0] _4099;
    wire [1:0] _4098;
    wire [1:0] _4097;
    wire [1:0] _4096;
    reg [1:0] _4100;
    wire [1:0] _4102;
    reg [7:0] _4107;
    wire [7:0] _4108;
    wire [7:0] _155;
    reg [7:0] _1575;
    wire _1577;
    wire [3:0] _1788;
    reg _1789;
    wire _1791;
    wire [15:0] _1783;
    wire _1785;
    wire [15:0] _1774;
    wire [16:0] _1775;
    wire [16:0] _1776;
    reg [16:0] _1779;
    wire _1780;
    wire _1781;
    wire [15:0] _1770;
    wire _1772;
    wire [16:0] _1763;
    wire [15:0] _1721;
    wire [16:0] _1722;
    wire [16:0] _1764;
    reg [16:0] _1767;
    wire [16:0] _1719;
    wire _1768;
    wire _1769;
    wire _1773;
    wire _1782;
    wire [15:0] _4129;
    wire [15:0] _4123;
    wire _4119;
    wire _4120;
    wire _4121;
    wire [15:0] _4124;
    wire _4116;
    wire _4117;
    wire [15:0] _4130;
    wire [15:0] _4132;
    wire [15:0] _156;
    reg [15:0] _1284;
    wire _2032;
    wire [2:0] _2034;
    wire _2029;
    wire [2:0] _2031;
    wire _2035;
    wire [2:0] _2036;
    wire _2024;
    wire [2:0] _2026;
    wire _2021;
    wire [2:0] _2023;
    wire _2027;
    wire [2:0] _2028;
    wire _2037;
    wire [2:0] _2038;
    wire _2014;
    wire [2:0] _2016;
    wire _2011;
    wire [2:0] _2013;
    wire _2017;
    wire [2:0] _2018;
    wire _2006;
    wire [2:0] _2008;
    wire [111:0] _1998;
    wire [7:0] _2002;
    wire _2003;
    wire [2:0] _2005;
    wire _2009;
    wire [2:0] _2010;
    wire _2019;
    wire [2:0] _2020;
    wire _2039;
    wire [2:0] _2040;
    reg [2:0] f_adjage3;
    wire _1893;
    wire [2:0] _1895;
    wire _1890;
    wire [2:0] _1892;
    wire _1896;
    wire [2:0] _1897;
    wire _1885;
    wire [2:0] _1887;
    wire _1882;
    wire [2:0] _1884;
    wire _1888;
    wire [2:0] _1889;
    wire _1898;
    wire [2:0] _1899;
    wire _1875;
    wire [2:0] _1877;
    wire _1872;
    wire [2:0] _1874;
    wire _1878;
    wire [2:0] _1879;
    wire _1867;
    wire [2:0] _1869;
    wire [111:0] _1859;
    wire [7:0] _1863;
    wire _1864;
    wire [2:0] _1866;
    wire _1870;
    wire [2:0] _1871;
    wire _1880;
    wire [2:0] _1881;
    wire _1900;
    wire [2:0] _1901;
    reg [2:0] f_adjage2;
    wire _1754;
    wire [2:0] _1756;
    wire _1751;
    wire [2:0] _1753;
    wire _1757;
    wire [2:0] _1758;
    wire _1746;
    wire [2:0] _1748;
    wire _1743;
    wire [2:0] _1745;
    wire _1749;
    wire [2:0] _1750;
    wire _1759;
    wire [2:0] _1760;
    wire _1736;
    wire [2:0] _1738;
    wire _1733;
    wire [2:0] _1735;
    wire _1739;
    wire [2:0] _1740;
    wire _1728;
    wire [2:0] _1730;
    wire [111:0] _1720;
    wire [7:0] _1724;
    wire _1725;
    wire [2:0] _1727;
    wire _1731;
    wire [2:0] _1732;
    wire _1741;
    wire [2:0] _1742;
    wire _1761;
    wire [2:0] _1762;
    reg [2:0] f_adjage1;
    wire [2:0] _1537;
    wire [2:0] _1534;
    wire _4134;
    wire [2:0] _4136;
    wire _4133;
    wire [2:0] _4137;
    wire [2:0] _157;
    reg [2:0] f_tage0;
    wire _1529;
    wire _1530;
    wire _1524;
    wire _1531;
    wire _1532;
    wire [2:0] _1535;
    wire _1521;
    wire _1522;
    wire _1520;
    wire _1523;
    wire [2:0] _1538;
    wire _1517;
    wire _1518;
    wire [2:0] _1539;
    wire _1515;
    wire [2:0] _1540;
    wire [2:0] _1511;
    wire [2:0] _1508;
    wire _4139;
    wire [2:0] _4141;
    wire _4138;
    wire [2:0] _4142;
    wire [2:0] _158;
    reg [2:0] f_tage1;
    wire _1503;
    wire _1504;
    wire _1498;
    wire _1505;
    wire _1506;
    wire [2:0] _1509;
    wire _1495;
    wire _1496;
    wire _1494;
    wire _1497;
    wire [2:0] _1512;
    wire _1491;
    wire _1492;
    wire [2:0] _1513;
    wire _1489;
    wire [2:0] _1514;
    wire _1541;
    wire [2:0] _1542;
    wire [2:0] _1483;
    wire [2:0] _1480;
    wire _4144;
    wire [2:0] _4146;
    wire _4143;
    wire [2:0] _4147;
    wire [2:0] _159;
    reg [2:0] f_tage2;
    wire _1475;
    wire _1476;
    wire _1470;
    wire _1477;
    wire _1478;
    wire [2:0] _1481;
    wire _1467;
    wire _1468;
    wire _1466;
    wire _1469;
    wire [2:0] _1484;
    wire _1463;
    wire _1464;
    wire [2:0] _1485;
    wire _1461;
    wire [2:0] _1486;
    wire [2:0] _1457;
    wire [2:0] _1454;
    wire _4149;
    wire [2:0] _4151;
    wire _4148;
    wire [2:0] _4152;
    wire [2:0] _160;
    reg [2:0] f_tage3;
    wire _1449;
    wire _1450;
    wire _1444;
    wire _1451;
    wire _1452;
    wire [2:0] _1455;
    wire _1441;
    wire _1442;
    wire _1440;
    wire _1443;
    wire [2:0] _1458;
    wire _1437;
    wire _1438;
    wire [2:0] _1459;
    wire _1435;
    wire [2:0] _1460;
    wire _1487;
    wire [2:0] _1488;
    wire _1543;
    wire [2:0] _1544;
    wire [2:0] _1427;
    wire [2:0] _1424;
    wire _4154;
    wire [2:0] _4156;
    wire _4153;
    wire [2:0] _4157;
    wire [2:0] _161;
    reg [2:0] f_tage4;
    wire _1419;
    wire _1420;
    wire _1414;
    wire _1421;
    wire _1422;
    wire [2:0] _1425;
    wire _1411;
    wire _1412;
    wire _1410;
    wire _1413;
    wire [2:0] _1428;
    wire _1407;
    wire _1408;
    wire [2:0] _1429;
    wire _1405;
    wire [2:0] _1430;
    wire [2:0] _1401;
    wire [2:0] _1398;
    wire _4159;
    wire [2:0] _4161;
    wire _4158;
    wire [2:0] _4162;
    wire [2:0] _162;
    reg [2:0] f_tage5;
    wire _1393;
    wire _1394;
    wire _1388;
    wire _1395;
    wire _1396;
    wire [2:0] _1399;
    wire _1385;
    wire _1386;
    wire _1384;
    wire _1387;
    wire [2:0] _1402;
    wire _1381;
    wire _1382;
    wire [2:0] _1403;
    wire _1379;
    wire [2:0] _1404;
    wire _1431;
    wire [2:0] _1432;
    wire [2:0] _1373;
    wire [2:0] _1370;
    wire _4164;
    wire [2:0] _4166;
    wire _4163;
    wire [2:0] _4167;
    wire [2:0] _163;
    reg [2:0] f_tage6;
    wire _1365;
    wire _1366;
    wire _1360;
    wire _1367;
    wire _1368;
    wire [2:0] _1371;
    wire _1357;
    wire _1358;
    wire _1356;
    wire _1359;
    wire [2:0] _1374;
    wire _1353;
    wire _1354;
    wire [2:0] _1375;
    wire _1351;
    wire [2:0] _1376;
    wire [2:0] _1347;
    wire [2:0] _1344;
    wire _4169;
    wire [2:0] _4171;
    wire _4168;
    wire [2:0] _4172;
    wire [2:0] _164;
    reg [2:0] f_tage7;
    wire _1325;
    wire _1326;
    wire _1320;
    wire _1327;
    wire _1342;
    wire [2:0] _1345;
    wire _1317;
    wire _1318;
    wire _1316;
    wire _1319;
    wire [2:0] _1348;
    wire _1313;
    wire _1314;
    wire [2:0] _1349;
    wire _4175;
    wire [127:0] _4176;
    wire _4173;
    wire [127:0] _4177;
    wire [127:0] _165;
    reg [127:0] _1244;
    wire _1302;
    wire _1303;
    wire [127:0] _1304;
    wire _4180;
    wire [127:0] _4181;
    wire _4178;
    wire [127:0] _4182;
    wire [127:0] _166;
    reg [127:0] _1241;
    wire _1298;
    wire _1299;
    wire [127:0] _1300;
    wire _4185;
    wire [127:0] _4186;
    wire _4183;
    wire [127:0] _4187;
    wire [127:0] _167;
    reg [127:0] _1238;
    wire _1294;
    wire _1295;
    wire [127:0] _1296;
    wire _5544;
    wire _5545;
    wire _5543;
    wire _5546;
    wire _5538;
    wire [127:0] _169;
    wire [7:0] _5534;
    wire [3:0] _5531;
    wire _5533;
    wire [7:0] _5535;
    wire [7:0] _5529;
    wire [3:0] _5526;
    wire _5528;
    wire [7:0] _5530;
    wire [7:0] _5524;
    wire [3:0] _5522;
    wire [3:0] _5521;
    wire _5523;
    wire [7:0] _5525;
    wire [7:0] _5519;
    wire [3:0] _5517;
    wire [3:0] _5516;
    wire _5518;
    wire [7:0] _5520;
    wire [7:0] _5514;
    wire [3:0] _5512;
    wire [3:0] _5511;
    wire _5513;
    wire [7:0] _5515;
    wire [7:0] _5509;
    wire [3:0] _5507;
    wire [3:0] _5506;
    wire _5508;
    wire [7:0] _5510;
    wire [7:0] _5504;
    wire [3:0] _5502;
    wire [3:0] _5501;
    wire _5503;
    wire [7:0] _5505;
    wire [7:0] _5499;
    wire [3:0] _5497;
    wire [3:0] _5496;
    wire _5498;
    wire [7:0] _5500;
    wire [7:0] _5494;
    wire [3:0] _5491;
    wire _5493;
    wire [7:0] _5495;
    wire [7:0] _5489;
    wire [3:0] _5487;
    wire [3:0] _5486;
    wire _5488;
    wire [7:0] _5490;
    wire [7:0] _5484;
    wire [3:0] _5482;
    wire [3:0] _5481;
    wire _5483;
    wire [7:0] _5485;
    wire [7:0] _5479;
    wire [3:0] _5477;
    wire [3:0] _5476;
    wire _5478;
    wire [7:0] _5480;
    wire [7:0] _5474;
    wire [3:0] _5472;
    wire [3:0] _5471;
    wire _5473;
    wire [7:0] _5475;
    wire [7:0] _5469;
    wire [3:0] _5467;
    wire [3:0] _5466;
    wire _5468;
    wire [7:0] _5470;
    wire [7:0] _5464;
    wire [3:0] _5462;
    wire [3:0] _5461;
    wire _5463;
    wire [7:0] _5465;
    wire [7:0] _171;
    wire [7:0] _4195;
    wire [7:0] _172;
    reg [7:0] _4194;
    wire [7:0] _4208;
    wire [7:0] _173;
    reg [7:0] f_pkt_wd1;
    wire [7:0] _4221;
    wire [7:0] _174;
    reg [7:0] f_pkt_wd0;
    reg [7:0] _5459;
    wire [7:0] _5458;
    wire [3:0] _5456;
    wire [3:0] _5455;
    wire _5457;
    wire [7:0] _5460;
    wire [127:0] _5536;
    wire [127:0] _5537;
    reg [127:0] _5539[0:255];
    wire [1:0] _5452;
    wire [5:0] _176;
    wire [5:0] _4234;
    wire [5:0] _4233;
    wire [5:0] _4232;
    wire [5:0] _4231;
    reg [5:0] _4235;
    wire _4236;
    wire _4237;
    wire [5:0] _4238;
    wire [5:0] _178;
    wire [5:0] _4225;
    wire [5:0] _179;
    reg [5:0] _4224;
    wire [1:0] f_policy;
    wire _4228;
    wire [5:0] _4229;
    wire [5:0] _4230;
    wire [5:0] _4239;
    wire _4226;
    wire [5:0] _4240;
    wire [5:0] _4241;
    wire [5:0] _180;
    reg [5:0] _2200;
    wire [7:0] _5453;
    wire [12:0] _4245;
    wire [12:0] _4243;
    wire [12:0] _4246;
    wire [12:0] _181;
    reg [12:0] f_sw_cnt;
    wire [7:0] _5450;
    wire [7:0] _183;
    reg [11:0] _4662;
    wire [11:0] _4659;
    wire [11:0] _4250;
    wire [11:0] _4251;
    wire [11:0] _184;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _4660;
    wire [11:0] _4656;
    wire [11:0] _4255;
    wire [11:0] _4256;
    wire [11:0] _185;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _4657;
    wire [11:0] _4260;
    wire [11:0] _186;
    reg [11:0] _4259;
    wire [11:0] _4658;
    wire [11:0] _4661;
    wire _2396;
    wire _4325;
    wire _4326;
    wire _4322;
    wire _4323;
    wire _4327;
    wire _4329;
    wire _4190;
    wire [11:0] _188;
    wire [12:0] _2321;
    wire _2324;
    wire _2325;
    wire _190;
    wire _4264;
    wire _191;
    reg _4263;
    wire _4318;
    wire _4319;
    wire _192;
    reg _429;
    wire _4320;
    wire _193;
    wire _2326;
    wire _2327;
    wire _4188;
    wire _195;
    wire _4189;
    wire _4191;
    wire _4331;
    wire _4333;
    wire _196;
    reg _4316;
    wire _4311;
    wire _4312;
    wire _4288;
    wire _4289;
    wire _4290;
    wire _4313;
    wire f_pkt_gh;
    wire _5444;
    wire _5442;
    wire _4283;
    wire _4278;
    wire _5424;
    wire _5425;
    wire _5426;
    wire [1:0] _5429;
    wire _5417;
    wire _5418;
    wire _5419;
    wire _5420;
    wire [1:0] _5422;
    wire [2:0] _5403;
    wire [2:0] _5400;
    wire _5396;
    wire _5394;
    wire _5395;
    wire _5397;
    wire [2:0] _5401;
    wire _5392;
    wire [2:0] _5404;
    wire _5405;
    wire [2:0] _5386;
    wire _5382;
    wire _5380;
    wire _5381;
    wire _5383;
    wire [2:0] _5387;
    wire _5378;
    wire [2:0] _5389;
    wire _5390;
    wire _5406;
    wire _5407;
    wire _5408;
    wire _5374;
    wire _5372;
    wire _5375;
    wire [15:0] _5367;
    wire _5368;
    wire _5365;
    wire _5369;
    wire _5363;
    wire _5364;
    wire _5370;
    wire _5376;
    wire _5409;
    wire [1:0] _5411;
    wire [1:0] _5413;
    wire [1:0] _5359;
    wire _5353;
    wire [1:0] _5355;
    wire [1:0] _5357;
    wire [1:0] _5360;
    wire _4364;
    wire _4365;
    wire _197;
    reg _4336;
    wire _4377;
    wire _4375;
    wire _4376;
    reg _4378;
    wire _4379;
    wire _4380;
    wire _4372;
    wire _4369;
    wire _4366;
    wire _4367;
    wire _4370;
    wire _4371;
    wire _4373;
    wire _4381;
    wire _4383;
    wire _4385;
    wire _4387;
    wire _4389;
    wire _198;
    reg f_lane0_out;
    wire _664;
    wire _665;
    wire _658;
    wire _659;
    wire _655;
    wire _200;
    wire _652;
    wire _653;
    wire _654;
    wire _656;
    wire _660;
    wire _661;
    wire _666;
    wire [1:0] _5362;
    wire _628;
    wire _625;
    wire [13:0] _616;
    wire [15:0] _617;
    wire [14:0] _613;
    wire [15:0] _614;
    wire [15:0] _618;
    wire [14:0] _610;
    wire [15:0] _611;
    wire _608;
    wire [15:0] _619;
    reg [15:0] _622;
    wire _623;
    wire _607;
    wire _624;
    wire _599;
    wire [17:0] _576;
    wire [18:0] _572;
    wire [18:0] _570;
    reg [18:0] _573;
    wire _574;
    wire _575;
    wire [18:0] _577;
    wire [17:0] _568;
    wire _566;
    wire _567;
    wire [18:0] _569;
    wire _578;
    wire [17:0] _563;
    wire _558;
    wire _557;
    wire _559;
    wire [16:0] _553;
    wire _546;
    wire [1:0] _547;
    wire [3:0] _548;
    wire [7:0] _549;
    wire [15:0] _550;
    wire [16:0] _551;
    wire [16:0] _544;
    wire [16:0] _552;
    wire _536;
    wire _5349;
    wire _5346;
    wire _5347;
    wire _5348;
    wire _602;
    wire _603;
    wire [15:0] _543;
    wire [15:0] _5332;
    wire [15:0] _5333;
    wire [15:0] _5334;
    wire [15:0] _5336;
    wire [15:0] _5338;
    wire _4421;
    wire [16:0] _4413;
    reg [16:0] _4416;
    wire [16:0] _4408;
    wire [16:0] _4407;
    wire [16:0] _4409;
    reg [16:0] _4412;
    wire [7:0] _202;
    wire [8:0] _4425;
    wire [7:0] _4427;
    wire [7:0] _4428;
    wire [7:0] _4429;
    wire [7:0] _4431;
    wire [7:0] _203;
    reg [7:0] _4398;
    wire [8:0] _4424;
    wire [8:0] _4426;
    wire _4432;
    wire _4433;
    wire _4434;
    wire _4436;
    wire _204;
    reg g_extra;
    wire [16:0] _4417;
    wire [16:0] _4403;
    wire _4418;
    wire _4401;
    wire _4400;
    wire _4402;
    wire _4419;
    wire _4422;
    wire _4399;
    wire _4423;
    wire [15:0] _5340;
    wire _4394;
    wire _5329;
    wire _5322;
    wire _2244;
    wire _2237;
    wire [2:0] _206;
    wire [2:0] _5311;
    wire [2:0] _5312;
    wire [2:0] _5307;
    wire _5303;
    wire _5301;
    wire _5302;
    wire _5304;
    wire [2:0] _5308;
    wire _5299;
    wire [2:0] _5313;
    wire [2:0] _5314;
    wire [2:0] _5293;
    wire [2:0] _5294;
    wire [2:0] _5289;
    wire _5285;
    wire _5283;
    wire _5284;
    wire _5286;
    wire [2:0] _5290;
    wire _5281;
    wire [2:0] _5295;
    wire [7:0] _4452;
    wire [7:0] _4453;
    wire [7:0] _207;
    reg [7:0] g_lim;
    wire [15:0] _1004;
    wire [15:0] _209;
    wire [14:0] _3795;
    wire [15:0] _3796;
    wire [15:0] _4454;
    wire [15:0] _4455;
    wire [15:0] _4456;
    wire [15:0] _4458;
    wire [15:0] _210;
    reg [15:0] g_sr;
    wire [3:0] _4444;
    wire [3:0] _212;
    wire _4445;
    wire [3:0] _4446;
    wire [7:0] _4448;
    wire [7:0] _4442;
    wire [7:0] _4449;
    wire [15:0] _4450;
    wire _4451;
    wire _4479;
    wire [5:0] _4465;
    wire _4466;
    wire [9:0] _4461;
    wire _4463;
    wire _4459;
    wire _214;
    wire _4460;
    wire _4464;
    wire _4467;
    wire _4469;
    wire _4470;
    wire _4471;
    wire _4472;
    wire _4473;
    wire _4475;
    wire _4477;
    wire _215;
    reg g_len_cap;
    wire _4480;
    wire _4482;
    wire _216;
    reg g_len_known;
    wire [15:0] _1005;
    wire [15:0] _5273;
    wire [15:0] _5274;
    wire [15:0] _5275;
    wire _5248;
    wire _4360;
    wire _4359;
    wire _4358;
    wire _4357;
    wire _4356;
    wire _4355;
    wire _4354;
    wire _4350;
    wire _4349;
    wire _4348;
    wire _4347;
    wire _4346;
    wire _4345;
    wire _4344;
    wire _4493;
    wire _4495;
    wire _4497;
    wire _217;
    reg _4282;
    wire [7:0] _4501;
    wire [7:0] _218;
    reg [7:0] _4500;
    wire [7:0] _219;
    wire _4337;
    wire _4338;
    wire [7:0] _4339;
    wire _220;
    wire _2242;
    wire [5:0] _5154;
    wire [5:0] _5152;
    wire [5:0] _5155;
    wire _1074;
    wire _3885;
    wire _3882;
    wire _222;
    wire _3883;
    wire _5148;
    wire _1181;
    wire _1182;
    wire _1175;
    wire [2:0] _1169;
    wire _1164;
    wire g_tx_bit;
    wire _1165;
    wire _1166;
    wire _1167;
    wire [2:0] _1170;
    wire _1172;
    wire _1173;
    wire _1138;
    wire _1174;
    wire _1176;
    reg _1179;
    wire _1134;
    wire [5:0] _1125;
    wire _1126;
    wire _1127;
    wire [9:0] _1121;
    wire _1123;
    wire _1124;
    wire _1128;
    wire _5136;
    wire _5137;
    wire _5138;
    wire [1:0] _5141;
    wire _5129;
    wire _5130;
    wire _5131;
    wire _5132;
    wire [1:0] _5134;
    wire [2:0] _5115;
    wire [2:0] _5112;
    wire _5108;
    wire _5106;
    wire _5107;
    wire _5109;
    wire [2:0] _5113;
    wire _5104;
    wire [2:0] _5116;
    wire _5117;
    wire [2:0] _5098;
    wire _5094;
    wire _5092;
    wire _5093;
    wire _5095;
    wire [2:0] _5099;
    wire _5090;
    wire [2:0] _5101;
    wire _5102;
    wire _5118;
    wire _5119;
    wire _5120;
    wire _5086;
    wire _5084;
    wire _5087;
    wire [15:0] _5079;
    wire _5080;
    wire _5077;
    wire _5081;
    wire _5075;
    wire _5076;
    wire _5082;
    wire _5088;
    wire _5121;
    wire [1:0] _5123;
    wire [1:0] _5125;
    wire [1:0] _5071;
    wire _5065;
    wire [1:0] _5067;
    wire [1:0] _5069;
    wire [1:0] _5072;
    wire _4532;
    wire _4533;
    wire _223;
    reg _4504;
    wire _4545;
    wire _4543;
    wire _4544;
    reg _4546;
    wire _4547;
    wire _4548;
    wire _4540;
    wire _4537;
    wire _4534;
    wire _4535;
    wire _4538;
    wire _4539;
    wire _4541;
    wire _4549;
    wire _4551;
    wire _4553;
    wire _4555;
    wire _4557;
    wire _224;
    reg f_lane1_out;
    wire _919;
    wire _920;
    wire _883;
    wire _880;
    wire [13:0] _871;
    wire [15:0] _872;
    wire [14:0] _868;
    wire [15:0] _869;
    wire [15:0] _873;
    wire [14:0] _865;
    wire [15:0] _866;
    wire _863;
    wire [15:0] _874;
    reg [15:0] _877;
    wire _878;
    wire _862;
    wire _879;
    wire _854;
    wire [17:0] _831;
    wire [18:0] _825;
    reg [18:0] _828;
    wire _829;
    wire _830;
    wire [18:0] _832;
    wire [17:0] _823;
    wire _821;
    wire _822;
    wire [18:0] _824;
    wire _833;
    wire [17:0] _818;
    wire _813;
    wire _812;
    wire _814;
    wire [16:0] _808;
    wire _801;
    wire [1:0] _802;
    wire [3:0] _803;
    wire [7:0] _804;
    wire [15:0] _805;
    wire [16:0] _806;
    wire [16:0] _799;
    wire [16:0] _807;
    wire _792;
    wire _5061;
    wire _5058;
    wire _5059;
    wire _5060;
    wire _857;
    wire _858;
    wire [15:0] _798;
    wire [15:0] _5044;
    wire [15:0] _5045;
    wire [15:0] _5046;
    wire [15:0] _5048;
    wire [15:0] _5050;
    wire _4589;
    wire [16:0] _4581;
    reg [16:0] _4584;
    wire [16:0] _4575;
    wire [16:0] _4577;
    reg [16:0] _4580;
    wire [7:0] _226;
    wire [8:0] _4593;
    wire [7:0] _4595;
    wire [7:0] _4596;
    wire [7:0] _4597;
    wire [7:0] _4599;
    wire [7:0] _227;
    reg [7:0] _4566;
    wire [8:0] _4592;
    wire [8:0] _4594;
    wire _4600;
    wire _4601;
    wire _4602;
    wire _4604;
    wire _228;
    reg g_extra_0;
    wire [16:0] _4585;
    wire [16:0] _4571;
    wire _4586;
    wire _4569;
    wire _4568;
    wire _4570;
    wire _4587;
    wire _4590;
    wire _4567;
    wire _4591;
    wire [15:0] _5052;
    wire _4562;
    wire _5041;
    wire _5034;
    wire _2260;
    wire _2253;
    wire [2:0] _230;
    wire [2:0] _5023;
    wire [2:0] _5024;
    wire [2:0] _5019;
    wire _5015;
    wire _5013;
    wire _5014;
    wire _5016;
    wire [2:0] _5020;
    wire _5011;
    wire [2:0] _5025;
    wire [2:0] _5026;
    wire [2:0] _5005;
    wire [2:0] _5006;
    wire [2:0] _5001;
    wire _4997;
    wire _4995;
    wire _4996;
    wire _4998;
    wire [2:0] _5002;
    wire _4993;
    wire [2:0] _5007;
    wire [7:0] _4620;
    wire [7:0] _4621;
    wire [7:0] _231;
    reg [7:0] g_lim_0;
    wire [15:0] _1117;
    wire [15:0] _233;
    wire [14:0] _3719;
    wire [15:0] _3720;
    wire [15:0] _4622;
    wire [15:0] _4623;
    wire [15:0] _4624;
    wire [15:0] _4626;
    wire [15:0] _234;
    reg [15:0] g_sr_0;
    wire [3:0] _4612;
    wire [3:0] _236;
    wire _4613;
    wire [3:0] _4614;
    wire [7:0] _4616;
    wire [5:0] _238;
    wire [7:0] _4610;
    wire [7:0] _4617;
    wire [15:0] _4618;
    wire _4619;
    wire _4647;
    wire [5:0] _4633;
    wire _4634;
    wire [9:0] _4629;
    wire _4631;
    wire _4627;
    wire _240;
    wire _4628;
    wire _4632;
    wire _4635;
    wire _4637;
    wire _4638;
    wire _4639;
    wire _4640;
    wire _4641;
    wire _4643;
    wire _4645;
    wire _241;
    reg g_len_cap_0;
    wire _4648;
    wire _4650;
    wire _242;
    reg g_len_known_0;
    wire [15:0] _1118;
    wire [15:0] _4985;
    wire [15:0] _4986;
    wire [15:0] _4987;
    wire _4960;
    wire _4528;
    wire _4527;
    wire _4526;
    wire _4525;
    wire _4524;
    wire _4523;
    wire _4522;
    wire _4518;
    wire _4517;
    wire _4516;
    wire _4515;
    wire _4514;
    wire _4513;
    wire _4512;
    wire [7:0] _451;
    wire [7:0] _450;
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
    wire [3:0] _4664;
    wire [3:0] _243;
    reg [3:0] _435;
    reg [7:0] _452;
    wire _4309;
    wire _4310;
    wire _2413;
    wire _2414;
    wire [12:0] _2408;
    wire [11:0] _245;
    wire [12:0] _2407;
    wire [12:0] f_pkt_addr1;
    wire _2410;
    wire _2411;
    wire [11:0] _247;
    wire [11:0] _4677;
    wire [11:0] _4678;
    wire [11:0] _4675;
    wire _4673;
    wire [11:0] _4676;
    wire _2402;
    wire f_pkt_wr1;
    wire _4666;
    wire _4668;
    wire _4670;
    wire _248;
    reg f_pkt_wv1;
    wire _2384;
    wire _2404;
    wire _2379;
    wire f_pkt_push1;
    wire _2405;
    wire f_pkt_acc1;
    wire [11:0] _4679;
    wire [11:0] _4681;
    wire [11:0] _249;
    reg [11:0] _422;
    wire _2406;
    wire _2412;
    wire _2415;
    wire _4306;
    wire _4301;
    wire _2281;
    wire _4689;
    wire _4691;
    wire _250;
    reg _4295;
    wire _4291;
    wire _4292;
    wire _4296;
    wire _4297;
    wire _4302;
    wire _4307;
    wire f_pkt_tx_req1;
    wire _4654;
    wire _4715;
    wire [6:0] _417;
    wire _4695;
    wire [6:0] _252;
    wire _4693;
    wire _4696;
    wire [6:0] _4698;
    wire [6:0] _4699;
    wire [6:0] _253;
    reg [6:0] _419;
    wire [12:0] _2323;
    wire _2437;
    wire _2438;
    wire [12:0] _2432;
    wire [11:0] _255;
    wire [12:0] _2431;
    wire [12:0] f_pkt_addr0;
    wire _2434;
    wire _2435;
    wire [11:0] _257;
    wire [11:0] _4705;
    wire [11:0] _4702;
    wire _4700;
    wire [11:0] _4703;
    wire [11:0] _4706;
    wire [11:0] _4708;
    wire [11:0] _258;
    reg [11:0] _425;
    wire _2430;
    wire _2436;
    wire _2439;
    wire [1:0] _4711;
    wire [1:0] _4713;
    wire [1:0] _259;
    reg [1:0] _2400;
    wire _2426;
    wire f_pkt_wr0;
    wire _2424;
    wire _2428;
    wire _2419;
    wire f_pkt_push0;
    wire _2429;
    wire f_pkt_acc0;
    wire _4717;
    wire _4719;
    wire _260;
    reg f_pkt_wv0;
    wire _4286;
    wire _4287;
    wire _4651;
    wire _4652;
    wire _4653;
    wire f_pkt_g1;
    wire _4720;
    wire _4722;
    wire _4724;
    wire _261;
    reg _4305;
    wire [7:0] _4728;
    wire [7:0] _262;
    reg [7:0] _4727;
    wire [7:0] _263;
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
    wire _4047;
    wire _4048;
    reg [7:0] _4049;
    wire _4041;
    wire _4042;
    reg [7:0] _4043;
    wire _4035;
    wire _4036;
    reg [7:0] _4037;
    wire _4029;
    wire _4030;
    reg [7:0] _4031;
    wire _4023;
    wire _4024;
    reg [7:0] _4025;
    wire _4017;
    wire _4018;
    reg [7:0] _4019;
    wire _4011;
    wire _4012;
    reg [7:0] _4013;
    wire _4005;
    wire _4006;
    reg [7:0] _4007;
    wire _3999;
    wire _4000;
    reg [7:0] _4001;
    wire _3993;
    wire _3994;
    reg [7:0] _3995;
    wire _3987;
    wire _3988;
    reg [7:0] _3989;
    wire _3981;
    wire _3982;
    reg [7:0] _3983;
    wire _3975;
    wire _3976;
    reg [7:0] _3977;
    wire _3969;
    wire _3970;
    reg [7:0] _3971;
    wire _3963;
    wire _3964;
    reg [7:0] _3965;
    wire _3957;
    wire _3958;
    reg [7:0] _3959;
    wire _3951;
    wire _3952;
    reg [7:0] _3953;
    wire _3945;
    wire _3946;
    reg [7:0] _3947;
    wire _3939;
    wire _3940;
    reg [7:0] _3941;
    wire _3933;
    wire _3934;
    reg [7:0] _3935;
    wire _3927;
    wire _3928;
    reg [7:0] _3929;
    wire _3921;
    wire _3922;
    reg [7:0] _3923;
    wire _3915;
    wire _3916;
    reg [7:0] _3917;
    wire _3909;
    wire _3910;
    reg [7:0] _3911;
    wire _3903;
    wire _3904;
    reg [7:0] _3905;
    wire _3897;
    wire _3898;
    reg [7:0] _3899;
    wire [4:0] _4730;
    wire [4:0] _4731;
    wire [4:0] _264;
    reg [4:0] _3889;
    wire _3891;
    wire _3892;
    wire [7:0] f_pkt_pd0;
    wire _4738;
    wire [7:0] _4739;
    wire [7:0] _4737;
    wire [7:0] _4740;
    wire [7:0] _265;
    reg [7:0] _4736;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _4862;
    wire [7:0] _4809;
    wire [7:0] _4807;
    wire [7:0] _4810;
    wire [7:0] _266;
    reg [7:0] _4745;
    wire _4798;
    wire [7:0] _4800;
    wire _4796;
    wire [7:0] _4797;
    wire [7:0] _4801;
    wire [1:0] _4791;
    wire [7:0] _4793;
    wire [1:0] _4789;
    wire [7:0] _4790;
    wire [7:0] _4794;
    wire [2:0] _4784;
    wire [7:0] _4786;
    wire [2:0] _4782;
    wire [7:0] _4783;
    wire [7:0] _4787;
    wire [3:0] _4777;
    wire [7:0] _4779;
    wire [3:0] _4775;
    wire [7:0] _4776;
    wire [7:0] _4780;
    wire [4:0] _4770;
    wire [7:0] _4772;
    wire [4:0] _4768;
    wire [7:0] _4769;
    wire [7:0] _4773;
    wire [5:0] _4763;
    wire [7:0] _4765;
    wire [5:0] _4761;
    wire [7:0] _4762;
    wire [7:0] _4766;
    wire [6:0] _4756;
    wire [7:0] _4758;
    wire [6:0] _4754;
    wire [7:0] _4755;
    wire [7:0] _4759;
    wire _4814;
    wire _4816;
    wire _4812;
    wire _4818;
    wire _4819;
    wire _267;
    reg f_rx_msb;
    wire [7:0] _4752;
    wire [3:0] _4747;
    wire [2:0] _4748;
    reg [7:0] _4802;
    wire [6:0] _4831;
    wire [7:0] _4832;
    wire [6:0] _4829;
    wire _4827;
    wire _4826;
    wire _4825;
    wire _4824;
    wire _4823;
    wire _4822;
    wire _4821;
    wire _4820;
    reg _4828;
    wire [7:0] _4830;
    reg [7:0] _4833;
    wire [7:0] _4834;
    wire [7:0] _268;
    reg [7:0] f_rx_sr;
    wire [7:0] _4803;
    reg [7:0] f_eng_d;
    wire _4808;
    wire _4859;
    wire _4741;
    wire _4742;
    wire _4857;
    wire [3:0] _4852;
    wire _4849;
    wire _4850;
    wire [3:0] _4853;
    wire [3:0] _4845;
    wire _4842;
    wire _4843;
    wire [3:0] _4846;
    wire _4838;
    wire [3:0] _4840;
    wire _4836;
    wire [3:0] _4847;
    wire _4835;
    wire [3:0] _4854;
    wire [3:0] _4855;
    wire [3:0] _269;
    reg [3:0] f_rx_n;
    wire _2148;
    wire _2149;
    wire [2:0] _2139;
    wire [2:0] _2138;
    wire [2:0] _2137;
    wire [2:0] _2136;
    reg [2:0] _2140;
    wire _2141;
    wire _2135;
    wire f_partial;
    wire _2143;
    wire _2150;
    wire [1:0] _2128;
    wire [1:0] _2127;
    wire [1:0] _2126;
    wire [1:0] _2125;
    reg [1:0] _2129;
    wire [1:0] f_a_rx_op;
    wire _2133;
    wire _2134;
    wire _2151;
    reg f_eng_push;
    wire _2160;
    wire _2157;
    wire _2158;
    wire _2156;
    wire _2159;
    wire _2161;
    wire _4860;
    wire _270;
    reg _1219;
    wire [7:0] _4861;
    wire [7:0] _4863;
    wire [7:0] _4864;
    wire [7:0] _271;
    wire [7:0] _272;
    wire [7:0] _274;
    wire [7:0] _3879;
    reg [7:0] _3893;
    wire [4:0] _4870;
    wire _4867;
    wire _2262;
    wire _2263;
    wire _2264;
    wire _2265;
    wire _2246;
    wire _2247;
    wire _2248;
    wire _2249;
    wire _2266;
    wire _2231;
    wire [1:0] _2226;
    wire [1:0] _2224;
    wire [1:0] _2223;
    wire [1:0] _2222;
    wire [1:0] _2221;
    reg [1:0] _2225;
    wire [1:0] _2227;
    wire _2229;
    wire _2232;
    wire _4865;
    wire _4866;
    wire _275;
    wire _4868;
    wire [4:0] _4871;
    wire [4:0] _276;
    reg [4:0] _3878;
    reg [7:0] _4080;
    wire _4505;
    wire _4506;
    wire [7:0] _4507;
    wire _277;
    wire _2258;
    wire _2256;
    wire _2257;
    wire _2259;
    wire [7:0] _4509;
    wire [6:0] _4204;
    wire [7:0] _4205;
    wire [6:0] _4202;
    wire [7:0] _4203;
    wire [7:0] _4206;
    wire [7:0] _4876;
    wire [7:0] _4877;
    wire [7:0] _4878;
    wire [7:0] _4879;
    wire [7:0] _4872;
    wire [7:0] _4873;
    wire [7:0] _4874;
    wire [7:0] _4875;
    wire [7:0] _4880;
    wire [7:0] _278;
    reg [7:0] g_byte;
    wire [7:0] _4510;
    wire _4511;
    wire [7:0] _4519;
    wire _280;
    wire [7:0] _4520;
    wire _4521;
    wire [2:0] _4888;
    wire [2:0] _4889;
    wire [2:0] _4890;
    wire [2:0] _4891;
    wire [2:0] _4892;
    wire [2:0] _4882;
    wire [2:0] _4883;
    wire [2:0] _4884;
    wire [2:0] _4885;
    wire [2:0] _4886;
    wire [2:0] _4893;
    wire [2:0] _4895;
    wire [2:0] _281;
    reg [2:0] g_bitpos;
    reg _4529;
    wire _283;
    wire [31:0] _285;
    wire [30:0] _4948;
    wire [31:0] _4950;
    wire _4941;
    wire _4942;
    wire [31:0] _4944;
    wire [30:0] _4938;
    wire [31:0] _4940;
    wire [31:0] _4945;
    wire [5:0] _287;
    wire [5:0] _4934;
    wire _4935;
    wire _4936;
    wire [9:0] _4929;
    wire _4931;
    wire _4932;
    wire _289;
    wire _4928;
    wire _4933;
    wire _4937;
    wire [31:0] _4946;
    wire [31:0] _4947;
    wire [5:0] _291;
    wire [5:0] _4905;
    wire [5:0] _4906;
    wire [5:0] _4907;
    wire [5:0] _4908;
    wire [5:0] _4899;
    wire [5:0] _4900;
    wire [5:0] _4901;
    wire [5:0] _4902;
    wire [5:0] _4903;
    wire [5:0] _4909;
    wire [5:0] _4910;
    wire [5:0] _4912;
    wire [5:0] _292;
    reg [5:0] g_left;
    wire _1160;
    wire _1161;
    wire _3739;
    wire _3738;
    wire _3740;
    wire _3741;
    wire [31:0] _4951;
    wire _1105;
    wire [31:0] _4952;
    wire [31:0] _4953;
    wire [31:0] _294;
    wire _4919;
    wire _4920;
    wire [31:0] _4922;
    wire [30:0] _4916;
    wire [31:0] _4918;
    wire [31:0] _4923;
    wire [30:0] _4913;
    wire [31:0] _4915;
    wire [31:0] _4924;
    wire [31:0] _4925;
    wire [31:0] _4926;
    wire [31:0] _4927;
    wire [31:0] _4954;
    wire [31:0] _4955;
    wire [31:0] _4957;
    wire [31:0] _295;
    reg [31:0] g_crc;
    wire _3745;
    wire _3746;
    wire _4530;
    wire _4531;
    wire _4958;
    wire _4959;
    wire _4961;
    wire _4963;
    wire _296;
    reg g_last;
    wire _959;
    wire _956;
    wire _960;
    wire _4965;
    wire _4966;
    wire _4967;
    wire _4969;
    wire _297;
    reg g_prev;
    wire _953;
    wire _4970;
    wire _4971;
    wire _298;
    reg _949;
    wire _945;
    wire _4973;
    wire _4975;
    wire _4977;
    wire _299;
    reg _943;
    wire _939;
    wire _940;
    wire _944;
    wire _946;
    wire _950;
    wire _938;
    wire _954;
    wire _961;
    wire _962;
    wire _963;
    wire [15:0] _4988;
    wire [15:0] _4979;
    wire [15:0] _4980;
    wire [15:0] _4981;
    wire [15:0] _4982;
    wire [15:0] _4983;
    wire [15:0] _4989;
    wire [15:0] _4991;
    wire [15:0] _300;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _1155;
    wire _1162;
    wire [2:0] _5008;
    wire [2:0] _5009;
    wire [2:0] _5027;
    wire [2:0] _5029;
    wire [2:0] _301;
    reg [2:0] g_run;
    wire _935;
    wire [1:0] _303;
    wire _930;
    wire _931;
    wire _936;
    wire _2250;
    wire _2251;
    wire _2254;
    wire _902;
    wire _903;
    reg _899;
    wire _900;
    wire _892;
    wire _891;
    wire _890;
    wire _889;
    wire _888;
    wire _887;
    wire _886;
    wire _885;
    wire [2:0] _305;
    reg _893;
    reg _896;
    wire _901;
    wire _307;
    wire _904;
    wire _1150;
    wire _860;
    wire _861;
    wire _1147;
    wire _1146;
    wire _1148;
    wire _1151;
    wire _1152;
    wire _1153;
    wire _1144;
    wire _1143;
    wire _1145;
    wire _1154;
    wire _2255;
    wire _2261;
    wire _5030;
    wire _5031;
    wire _5032;
    wire _5036;
    wire _4672;
    wire _5038;
    wire _4685;
    wire _4683;
    wire _4686;
    wire _4687;
    wire _5040;
    wire _308;
    reg _4300;
    wire _5042;
    wire _309;
    wire _1139;
    wire _311;
    wire _1140;
    wire _1141;
    wire _1142;
    wire _4559;
    wire _4558;
    wire _4560;
    wire _4561;
    wire _4563;
    wire [15:0] _5053;
    wire [15:0] _5055;
    wire [15:0] _312;
    reg [15:0] g_ph;
    wire _856;
    wire _786;
    wire _785;
    wire _784;
    wire _783;
    wire _782;
    wire _781;
    wire _780;
    wire _779;
    reg _787;
    reg _790;
    wire _791;
    wire _810;
    wire _811;
    wire _859;
    wire [17:0] _850;
    wire _848;
    wire _849;
    wire [18:0] _851;
    wire [17:0] _846;
    wire [14:0] _837;
    wire [15:0] _838;
    reg [15:0] _841;
    wire [18:0] _843;
    wire _844;
    wire _845;
    wire [18:0] _847;
    wire _852;
    wire _5056;
    wire _5057;
    wire _5062;
    wire _5064;
    wire _313;
    reg g_hoff;
    wire _793;
    wire [16:0] _809;
    wire [18:0] _815;
    wire _816;
    wire _817;
    wire [18:0] _819;
    wire [17:0] _774;
    wire [18:0] _767;
    wire [15:0] _315;
    wire [14:0] _760;
    wire [15:0] _761;
    wire [18:0] _762;
    wire [16:0] _763;
    wire [18:0] _765;
    wire [18:0] _768;
    reg [18:0] _771;
    wire _772;
    wire _773;
    wire [18:0] _775;
    wire _820;
    wire _834;
    wire _755;
    wire _756;
    wire _753;
    wire _757;
    wire _835;
    wire _853;
    wire _855;
    wire _881;
    wire _749;
    wire _750;
    wire _747;
    wire _751;
    wire _744;
    reg _741;
    wire _734;
    wire _733;
    wire _732;
    wire _731;
    wire _730;
    wire _729;
    wire _728;
    wire _727;
    wire [2:0] _317;
    reg _735;
    reg _738;
    wire _742;
    wire _743;
    wire _745;
    wire _752;
    wire _884;
    wire _905;
    wire [1:0] _319;
    wire _913;
    wire _914;
    wire _321;
    wire _910;
    wire _323;
    wire _325;
    wire _907;
    wire _908;
    wire _909;
    wire _911;
    wire _915;
    wire _916;
    wire _921;
    wire [1:0] _5074;
    wire [1:0] _5126;
    wire _1137;
    wire [1:0] _5128;
    wire _4897;
    wire [1:0] _5135;
    wire _720;
    wire [1:0] _5142;
    wire _717;
    wire _718;
    wire [1:0] _5144;
    wire [1:0] _326;
    reg [1:0] g_mode;
    wire _725;
    wire _726;
    wire _906;
    wire _1106;
    wire _1120;
    wire _1129;
    wire _1135;
    wire _1180;
    wire _1183;
    wire _4732;
    wire _4733;
    wire _5146;
    wire _5149;
    wire _327;
    reg _1104;
    wire _1186;
    wire _1185;
    wire _1187;
    wire _1068;
    wire _1069;
    wire _1062;
    wire [2:0] _1056;
    wire _1051;
    wire g_tx_bit_0;
    wire _1052;
    wire _1053;
    wire _1054;
    wire [2:0] _1057;
    wire _1059;
    wire _1060;
    wire _1025;
    wire _1061;
    wire _1063;
    reg _1066;
    wire _1021;
    wire _1022;
    wire _1067;
    wire _1070;
    wire _3862;
    wire _329;
    wire _3863;
    wire _330;
    wire _3884;
    wire _3886;
    wire _5150;
    wire [5:0] _5156;
    reg [5:0] _5159;
    wire [5:0] _331;
    wire _1587;
    wire _2240;
    wire _2241;
    wire _2243;
    wire [7:0] _4341;
    wire [6:0] _4217;
    wire [7:0] _4218;
    wire [6:0] _4215;
    wire [7:0] _4216;
    wire [7:0] _4219;
    wire [7:0] _5164;
    wire [7:0] _5165;
    wire [7:0] _5166;
    wire [7:0] _5167;
    wire [7:0] _5160;
    wire [7:0] _5161;
    wire [7:0] _5162;
    wire [7:0] _5163;
    wire [7:0] _5168;
    wire [7:0] _332;
    reg [7:0] g_byte_0;
    wire [7:0] _4342;
    wire _4343;
    wire [7:0] _4351;
    wire _334;
    wire [7:0] _4352;
    wire _4353;
    wire [2:0] _5176;
    wire [5:0] _336;
    wire [5:0] _1012;
    wire _1013;
    wire _1014;
    wire [9:0] _1008;
    wire _1010;
    wire _1011;
    wire _1015;
    wire _1016;
    wire [2:0] _5177;
    wire [2:0] _5178;
    wire [2:0] _5179;
    wire [2:0] _5180;
    wire [2:0] _5170;
    wire [2:0] _5171;
    wire [2:0] _5172;
    wire [2:0] _5173;
    wire [2:0] _5174;
    wire [2:0] _5181;
    wire [2:0] _5183;
    wire [2:0] _337;
    reg [2:0] g_bitpos_0;
    reg _4361;
    wire _339;
    wire [31:0] _341;
    wire [30:0] _5236;
    wire [31:0] _5238;
    wire _5229;
    wire _5230;
    wire [31:0] _5232;
    wire [30:0] _5226;
    wire [31:0] _5228;
    wire [31:0] _5233;
    wire [5:0] _343;
    wire [5:0] _5222;
    wire _5223;
    wire _5224;
    wire [9:0] _5217;
    wire _5219;
    wire _5220;
    wire _345;
    wire _5216;
    wire _5221;
    wire _5225;
    wire [31:0] _5234;
    wire _993;
    wire _1007;
    wire [31:0] _5235;
    wire [5:0] _347;
    wire [5:0] _5193;
    wire [5:0] _5194;
    wire [5:0] _5195;
    wire [5:0] _5196;
    wire [5:0] _5187;
    wire [5:0] _5188;
    wire [5:0] _5189;
    wire [5:0] _5190;
    wire [5:0] _5191;
    wire [5:0] _5197;
    wire [5:0] _5198;
    wire [5:0] _5200;
    wire [5:0] _348;
    reg [5:0] g_left_0;
    wire _1047;
    wire _1048;
    wire _3815;
    wire _3814;
    wire _3816;
    wire _3817;
    wire [31:0] _5239;
    wire _992;
    wire [31:0] _5240;
    wire [31:0] _5241;
    wire [31:0] _350;
    wire _5207;
    wire _5208;
    wire [31:0] _5210;
    wire [30:0] _5204;
    wire [31:0] _5206;
    wire [31:0] _5211;
    wire [30:0] _5201;
    wire [31:0] _5203;
    wire [31:0] _5212;
    wire [31:0] _5213;
    wire [31:0] _5214;
    wire [31:0] _5215;
    wire [31:0] _5242;
    wire [31:0] _5243;
    wire [31:0] _5245;
    wire [31:0] _351;
    reg [31:0] g_crc_0;
    wire _3821;
    wire _3822;
    wire _4362;
    wire _4363;
    wire _5246;
    wire _5247;
    wire _5249;
    wire _5251;
    wire _352;
    reg g_last_0;
    wire _704;
    wire _701;
    wire _705;
    wire _5253;
    wire _5254;
    wire _5255;
    wire _5257;
    wire _353;
    reg g_prev_0;
    wire _698;
    wire _5258;
    wire _5259;
    wire _354;
    reg _694;
    wire _690;
    wire _5261;
    wire _5263;
    wire _5265;
    wire _355;
    reg _688;
    wire _684;
    wire _685;
    wire _689;
    wire _691;
    wire _695;
    wire _683;
    wire _699;
    wire _706;
    wire _707;
    wire _708;
    wire [15:0] _5276;
    wire [15:0] _5267;
    wire [15:0] _5268;
    wire [15:0] _5269;
    wire [15:0] _5270;
    wire [15:0] _5271;
    wire [15:0] _5277;
    wire [15:0] _5279;
    wire [15:0] _356;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _1042;
    wire _1049;
    wire [2:0] _5296;
    wire [2:0] _5297;
    wire [2:0] _5315;
    wire [2:0] _5317;
    wire [2:0] _357;
    reg [2:0] g_run_0;
    wire _680;
    wire [1:0] _359;
    wire _675;
    wire _676;
    wire _681;
    wire _2234;
    wire _2235;
    wire _2238;
    wire _647;
    wire _648;
    reg _644;
    wire _645;
    wire _637;
    wire _636;
    wire _635;
    wire _634;
    wire _633;
    wire _632;
    wire _631;
    wire _630;
    wire [2:0] _361;
    reg _638;
    reg _641;
    wire _646;
    wire _363;
    wire _649;
    wire _1037;
    wire _605;
    wire _606;
    wire _1034;
    wire _1033;
    wire _1035;
    wire _1038;
    wire _1039;
    wire _1040;
    wire _1031;
    wire _1030;
    wire _1032;
    wire _1041;
    wire _2239;
    wire _2245;
    wire _5318;
    wire _5319;
    wire _5320;
    wire _5324;
    wire _5326;
    wire _5328;
    wire _364;
    reg _4277;
    wire _5330;
    wire _365;
    wire _1026;
    wire _1027;
    wire _1028;
    wire _1029;
    wire _4391;
    wire _4390;
    wire _4392;
    wire _4393;
    wire _4395;
    wire [15:0] _5341;
    wire [15:0] _5343;
    wire [15:0] _366;
    reg [15:0] g_ph_0;
    wire _601;
    wire _530;
    wire _529;
    wire _528;
    wire _527;
    wire _526;
    wire _525;
    wire _524;
    wire [7:0] _368;
    reg [7:0] _522;
    wire _523;
    reg _531;
    reg _534;
    wire _535;
    wire _555;
    wire _556;
    wire _604;
    wire [17:0] _595;
    wire _593;
    wire _594;
    wire [18:0] _596;
    wire [17:0] _591;
    wire [14:0] _582;
    wire [15:0] _583;
    reg [15:0] _586;
    wire gnd;
    wire [18:0] _588;
    wire _589;
    wire _590;
    wire [18:0] _592;
    wire _597;
    wire _5344;
    wire _5345;
    wire _5350;
    wire _5352;
    wire _369;
    reg g_hoff_0;
    wire _537;
    wire [16:0] _554;
    wire [18:0] _560;
    wire _561;
    wire _562;
    wire [18:0] _564;
    wire [17:0] _515;
    wire [18:0] _508;
    wire [15:0] _371;
    wire [14:0] _501;
    wire [15:0] _502;
    wire [18:0] _503;
    wire [16:0] _504;
    wire [18:0] _506;
    wire [18:0] _509;
    reg [18:0] _512;
    wire _513;
    wire _514;
    wire [18:0] _516;
    wire _565;
    wire _579;
    wire _496;
    wire _497;
    wire _494;
    wire _498;
    wire _580;
    wire _598;
    wire _600;
    wire _626;
    wire [1:0] _373;
    wire _490;
    wire _491;
    wire _492;
    wire _485;
    reg _482;
    wire _475;
    wire _474;
    wire _473;
    wire _472;
    wire _471;
    wire _470;
    wire _469;
    wire _468;
    wire [2:0] _375;
    reg _476;
    reg _479;
    wire _483;
    wire _484;
    wire _486;
    wire _493;
    wire _629;
    wire _377;
    wire _650;
    wire _463;
    wire _464;
    wire _651;
    wire [1:0] _5414;
    wire _1024;
    wire [1:0] _5416;
    wire _5185;
    wire [1:0] _5423;
    wire _458;
    wire [1:0] _5430;
    wire _455;
    wire _456;
    wire [1:0] _5432;
    wire [1:0] _378;
    reg [1:0] g_mode_0;
    wire _488;
    wire _2282;
    wire _4490;
    wire _5438;
    wire _4486;
    wire [2:0] _3452;
    wire [2:0] _3451;
    wire [2:0] _3450;
    wire [2:0] _3449;
    reg [2:0] _3453;
    wire [111:0] _1683;
    wire _3445;
    wire [111:0] _1677;
    wire _3444;
    wire _3443;
    wire _3442;
    reg _3446;
    wire _5433;
    wire _5434;
    wire [2:0] _5436;
    wire [2:0] _379;
    wire _4484;
    wire _4487;
    wire _4488;
    wire _5440;
    wire _380;
    reg _4272;
    wire _382;
    wire _4268;
    wire _384;
    wire _4269;
    wire _4273;
    wire _4274;
    wire _4279;
    wire _4284;
    wire f_pkt_tx_req0;
    wire _4491;
    wire _4266;
    wire _2391;
    wire _2395;
    wire _4265;
    wire _4267;
    wire f_pkt_g0;
    wire _5441;
    wire _5443;
    wire _5445;
    wire _386;
    wire f_spec_we;
    wire _5447;
    wire _387;
    reg _2387;
    wire f_rmw_go;
    wire [11:0] _4663;
    wire [7:0] _5448;
    wire _2393;
    wire _389;
    wire _2392;
    wire f_store_we;
    wire [7:0] _5449;
    wire [7:0] _5451;
    wire _2389;
    wire f_fetch_rd;
    wire [7:0] _5454;
    wire [127:0] _5540;
    reg [127:0] _5547;
    wire [127:0] _390;
    wire _1290;
    wire _1291;
    wire [127:0] _1292;
    wire [511:0] _1305;
    wire [111:0] _1306;
    wire [7:0] _1310;
    wire _1311;
    wire [2:0] _1350;
    wire _1377;
    wire [2:0] _1378;
    wire _1433;
    wire [2:0] _1434;
    wire _1545;
    wire [2:0] _1546;
    reg [2:0] f_adjage0;
    reg [2:0] _4126;
    wire [2:0] _4128;
    wire [15:0] _5562;
    wire [15:0] _5559;
    wire _5555;
    wire _5556;
    wire [8:0] _1339;
    wire _1340;
    wire [5:0] _1337;
    wire [5:0] _1336;
    wire _1338;
    wire [8:0] _1331;
    wire [8:0] _5548;
    wire [8:0] _5549;
    wire [8:0] _5551;
    wire [8:0] _391;
    reg [8:0] _1332;
    wire [2:0] _1333;
    wire _1335;
    wire [1:0] _1329;
    reg f_tick;
    wire _5557;
    wire [15:0] _5560;
    wire _5552;
    wire _5553;
    wire [15:0] _5563;
    wire [15:0] _5565;
    wire [15:0] _392;
    reg [15:0] _1281;
    wire [1:0] _1715;
    reg [15:0] _1716;
    wire _1718;
    wire _1786;
    reg [7:0] _1266;
    wire [7:0] f_chg_now;
    wire _5567;
    wire [7:0] _5569;
    wire _5566;
    wire [7:0] _5570;
    wire [7:0] _5572;
    wire [7:0] _393;
    reg [7:0] f_changed;
    wire [7:0] f_changed_all;
    wire [7:0] _1709;
    wire _1711;
    wire _1712;
    wire [7:0] f_chgmask1;
    wire _1708;
    wire _1713;
    wire [7:0] _1702;
    wire [7:0] _1700;
    wire vdd;
    wire _395;
    wire _397;
    wire [7:0] _399;
    reg [7:0] _467;
    reg [7:0] _1250;
    wire [7:0] _1701;
    wire [7:0] _1703;
    wire _1705;
    wire [111:0] _1671;
    wire f_valid1;
    wire _1706;
    wire _1714;
    wire _1787;
    wire _1792;
    wire _1831;
    wire _1832;
    wire _1836;
    wire f_fire1;
    wire [1:0] _2122;
    wire [1:0] f_winner;
    reg [2:0] _4113;
    wire [2:0] f_a_rst;
    wire _5573;
    wire _1229;
    wire f_in_fetch;
    wire f_entry_now;
    wire f_act_en;
    wire _5574;
    wire [15:0] _5584;
    wire [15:0] _5586;
    wire [15:0] _400;
    reg [15:0] f_clk0;
    wire [1:0] _2478;
    reg [15:0] _2479;
    wire [15:0] _2477;
    wire _2480;
    wire [63:0] _1328;
    wire _2475;
    wire _2473;
    wire _2474;
    wire _2476;
    wire _2481;
    wire _2486;
    wire _2494;
    wire f_viol_now;
    wire [2:0] _5592;
    wire [2:0] _5595;
    wire _5588;
    wire [2:0] _5596;
    wire _5587;
    wire [2:0] _5599;
    wire [2:0] _5601;
    wire [2:0] _401;
    reg [2:0] f_beat;
    wire _5604;
    wire [127:0] _5605;
    wire _5602;
    wire [127:0] _5606;
    wire [127:0] _402;
    reg [127:0] _1235;
    wire [511:0] _1245;
    wire [111:0] _1246;
    wire f_valid0;
    wire _1257;
    wire _1274;
    wire _1571;
    wire _1609;
    wire _1656;
    wire f_in_eval;
    wire _1657;
    wire _1666;
    wire f_fire0;
    wire _1838;
    wire _1977;
    wire _2116;
    wire [1:0] _5625;
    wire _5610;
    wire [1:0] _5612;
    wire _5608;
    wire [1:0] _5626;
    wire _5607;
    wire [1:0] _5629;
    wire _404;
    wire [1:0] _5631;
    wire [1:0] _5633;
    wire [1:0] _405;
    reg [1:0] _1222;
    wire _2286;
    wire _407;
    wire _3559;
    wire _3561;
    wire _5635;
    wire _5645;
    wire _408;
    reg f_sweeping;
    wire _5658;
    wire _409;
    reg f_image_valid;
    wire _411;
    wire _2363;
    wire _2364;
    wire [7:0] _5682;
    wire [7:0] _412;
    reg [7:0] f_pout;
    wire _3484;
    wire [23:0] _414;
    wire [2:0] _3480;
    reg _3491;
    wire [7:0] _3555;
    wire [7:0] _5684;
    assign _426 = { _422,
                    _425 };
    assign _431 = 8'b00000000;
    assign _453 = _429 ? _452 : _432;
    assign _3 = _453;
    always @(posedge _397) begin
        if (_395)
            _432 <= _431;
        else
            _432 <= _3;
    end
    assign _668 = 3'b000;
    assign _709 = 3'b001;
    assign _710 = _708 ? _709 : _673;
    assign _671 = 3'b100;
    assign _670 = 3'b010;
    assign _672 = f_lane0_out ? _671 : _670;
    assign _673 = _666 ? _672 : _669;
    assign _711 = _651 ? _710 : _673;
    assign _713 = _458 ? _668 : _711;
    assign _715 = _456 ? _668 : _713;
    assign _6 = _715;
    always @(posedge _397) begin
        if (_395)
            _669 <= _668;
        else
            _669 <= _6;
    end
    assign _990 = { _496,
                    _983,
                    _986,
                    _989,
                    gnd,
                    _669 };
    assign _965 = _963 ? _709 : _928;
    assign _927 = f_lane1_out ? _671 : _670;
    assign _928 = _921 ? _927 : _924;
    assign _966 = _906 ? _965 : _928;
    assign _968 = _720 ? _668 : _966;
    assign _970 = _718 ? _668 : _968;
    assign _7 = _970;
    always @(posedge _397) begin
        if (_395)
            _924 <= _668;
        else
            _924 <= _7;
    end
    assign _980 = { _755,
                    _973,
                    _976,
                    _979,
                    gnd,
                    _924 };
    assign _991 = { _980,
                    _990 };
    assign _1097 = 8'b00000001;
    assign _1098 = _1092 + _1097;
    assign _1093 = 8'b11111111;
    assign _1094 = _1092 == _1093;
    assign _1095 = ~ _1094;
    assign _1086 = ~ _1022;
    assign _1083 = _1057 == _668;
    assign _1084 = ~ _1083;
    assign _1080 = _463 | _496;
    assign _1077 = ~ _1024;
    assign _1078 = _456 & _1077;
    assign _1079 = _1078 & _382;
    assign _1081 = _1079 & _1080;
    assign _1085 = _1081 & _1084;
    assign _1087 = _1085 & _1086;
    assign _1076 = _1070 & _1075;
    assign _1088 = _1076 | _1087;
    assign _1089 = _1088 | _37;
    assign _1096 = _1089 & _1095;
    assign _1099 = _1096 ? _1098 : _1092;
    assign _1101 = _14 ? _431 : _1099;
    assign _9 = _1101;
    always @(posedge _397) begin
        if (_395)
            _1092 <= _431;
        else
            _1092 <= _9;
    end
    assign _1213 = _1207 + _1097;
    assign _1209 = _1207 == _1093;
    assign _1210 = ~ _1209;
    assign _1201 = ~ _1135;
    assign _1198 = _1170 == _668;
    assign _1199 = ~ _1198;
    assign _1195 = _725 | _755;
    assign _1192 = ~ _1137;
    assign _1193 = _718 & _1192;
    assign _1194 = _1193 & _325;
    assign _1196 = _1194 & _1195;
    assign _1200 = _1196 & _1199;
    assign _1202 = _1200 & _1201;
    assign _1075 = _329 ? _1074 : _1072;
    assign _1190 = _1187 & _1075;
    assign _1191 = _1189 | _1190;
    assign _1203 = _1191 | _1202;
    assign _1204 = _1203 | _36;
    assign _1211 = _1204 & _1210;
    assign _1214 = _1211 ? _1213 : _1207;
    assign _1216 = _14 ? _431 : _1214;
    assign _10 = _1216;
    always @(posedge _397) begin
        if (_395)
            _1207 <= _431;
        else
            _1207 <= _10;
    end
    assign _2174 = _2168 + _1097;
    assign _2170 = _2168 == _1093;
    assign _2171 = ~ _2170;
    assign _2164 = _2161 & _1072;
    assign _2165 = _2163 | _2164;
    assign _2172 = _2165 & _2171;
    assign _2175 = _2172 ? _2174 : _2168;
    assign _2177 = _14 ? _431 : _2175;
    assign _11 = _2177;
    always @(posedge _397) begin
        if (_395)
            _2168 <= _431;
        else
            _2168 <= _11;
    end
    assign _2189 = _2183 + _1097;
    assign _2185 = _2183 == _1093;
    assign _2186 = ~ _2185;
    assign _2187 = _2180 & _2186;
    assign _2190 = _2187 ? _2189 : _2183;
    assign _2192 = _14 ? _431 : _2190;
    assign _12 = _2192;
    always @(posedge _397) begin
        if (_395)
            _2183 <= _431;
        else
            _2183 <= _12;
    end
    assign _2216 = _2210 + _1097;
    assign _2212 = _2210 == _1093;
    assign _2213 = ~ _2212;
    assign _2214 = _2207 & _2213;
    assign _2217 = _2214 ? _2216 : _2210;
    assign _14 = host_drop_clear;
    assign _2219 = _14 ? _431 : _2217;
    assign _15 = _2219;
    always @(posedge _397) begin
        if (_395)
            _2210 <= _431;
        else
            _2210 <= _15;
    end
    assign _2220 = { _2210,
                     _2183,
                     _2168,
                     _1207,
                     _1092 };
    assign _2269 = 1'b0;
    assign _2271 = 1'b1;
    assign _2233 = f_act_en & _2232;
    assign _2267 = _2233 & _2266;
    assign _2272 = _2267 ? _2271 : _2270;
    assign _2274 = _29 ? _2269 : _2272;
    assign _17 = _2274;
    always @(posedge _397) begin
        if (_395)
            _2270 <= _2269;
        else
            _2270 <= _17;
    end
    assign _2283 = { _2281,
                     _2282 };
    assign _2356 = _2352 ? _2344 : _2355;
    assign _2358 = _29 ? _668 : _2356;
    assign _22 = _2358;
    always @(posedge _397) begin
        if (_395)
            _2355 <= _668;
        else
            _2355 <= _22;
    end
    assign _2351 = ~ _2350;
    assign _2341 = _2288 ? _709 : _670;
    assign _2337 = 3'b011;
    assign _2338 = _2304 ? _2337 : _671;
    assign _2342 = _2299 ? _2341 : _2338;
    assign _2333 = 3'b101;
    assign _2332 = 3'b110;
    assign _2334 = _2318 ? _2333 : _2332;
    assign _2331 = 3'b111;
    assign _2335 = _2320 ? _2334 : _2331;
    assign _2343 = _2314 ? _2342 : _2335;
    assign _2319 = _222 & _329;
    assign _2315 = _389 | _54;
    assign _2316 = _2315 | _27;
    assign _2317 = _2316 | _195;
    assign _2318 = f_sweeping & _2317;
    assign _2320 = _2318 | _2319;
    assign _2328 = _2320 | _2327;
    assign _2310 = f_image_valid & _2309;
    assign _2311 = ~ _2310;
    assign _2312 = _411 & _2311;
    assign _2302 = _25[1:1];
    assign _2303 = _2302 & _2281;
    assign _25 = host_lane_we;
    assign _2300 = _25[0:0];
    assign _2301 = _2300 & _2282;
    assign _2304 = _2301 | _2303;
    assign _2313 = _2304 | _2312;
    assign _2296 = _2196 | _2295;
    assign _2292 = _54 & _2286;
    assign _2297 = _2292 & _2296;
    assign _2290 = ~ _2286;
    assign _27 = host_cov_re;
    assign _2289 = _54 | _27;
    assign _2291 = _2289 & _2290;
    assign _2298 = _2291 | _2297;
    assign _2287 = ~ _2286;
    assign _2284 = _389 | _386;
    assign _2288 = _2284 & _2287;
    assign _2299 = _2288 | _2298;
    assign _2314 = _2299 | _2313;
    assign _2329 = _2314 | _2328;
    assign _2344 = _2329 ? _2343 : _668;
    assign _2346 = _2344 == _668;
    assign _2347 = ~ _2346;
    assign _2352 = _2347 & _2351;
    assign _2360 = _2352 ? _2271 : _2350;
    assign _29 = host_err_clear;
    assign _2362 = _29 ? _2269 : _2360;
    assign _30 = _2362;
    always @(posedge _397) begin
        if (_395)
            _2350 <= _2269;
        else
            _2350 <= _30;
    end
    assign _2205 = _2201 == _2204;
    assign _2206 = ~ _2205;
    assign _2197 = _2193 & _2196;
    assign _2207 = _2197 & _2206;
    assign _2369 = _2207 ? _2271 : _2367;
    assign _2371 = _2364 ? _2269 : _2369;
    assign _32 = _2371;
    always @(posedge _397) begin
        if (_395)
            _2367 <= _2269;
        else
            _2367 <= _32;
    end
    assign _2180 = _93 & _2179;
    assign _2376 = _2180 ? _2271 : _2374;
    assign _2378 = _2364 ? _2269 : _2376;
    assign _34 = _2378;
    always @(posedge _397) begin
        if (_395)
            _2374 <= _2269;
        else
            _2374 <= _34;
    end
    assign _2417 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _2417;
    assign _36 = f_pkt_drop1;
    assign _2441 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _2441;
    assign _37 = f_pkt_drop0;
    assign _2448 = _37 | _36;
    assign _2446 = _330 & _1074;
    assign _2162 = ~ _2161;
    assign _2155 = _1219 & f_eng_push;
    assign _2163 = _2155 & _2162;
    assign _1188 = ~ _1187;
    assign _1184 = _1104 & _1183;
    assign _1189 = _1184 & _1188;
    assign _2443 = _1189 | _2163;
    assign _38 = _2443;
    assign _2444 = f_rx_push & _1072;
    assign _2445 = _2444 | _38;
    assign _2447 = _2445 | _2446;
    assign _2449 = _2447 | _2448;
    assign _2454 = _2449 ? _2271 : _2452;
    assign _2456 = _2364 ? _2269 : _2454;
    assign _39 = _2456;
    always @(posedge _397) begin
        if (_395)
            _2452 <= _2269;
        else
            _2452 <= _39;
    end
    assign _2460 = _1328[61:61];
    assign _2461 = f_entry_now & _2460;
    assign _2466 = _2461 ? _2271 : _2464;
    assign _43 = host_irq_ack;
    assign _2468 = _43 ? _2269 : _2466;
    assign _2470 = _2364 ? _2269 : _2468;
    assign _44 = _2470;
    always @(posedge _397) begin
        if (_395)
            _2464 <= _2269;
        else
            _2464 <= _44;
    end
    assign _2499 = f_policy == _2498;
    assign _2501 = _2499 ? _2271 : _2459;
    assign _2497 = f_policy == _3402;
    assign _2503 = _2497 ? _2271 : _2501;
    assign _2504 = f_viol_now ? _2503 : _2459;
    assign _2505 = _2116 ? _2459 : _2504;
    assign _2472 = _1222 == _2583;
    assign _2506 = _2472 ? _2505 : _2459;
    assign _2508 = _2364 ? _2269 : _2506;
    assign _45 = _2508;
    always @(posedge _397) begin
        if (_395)
            _2459 <= _2269;
        else
            _2459 <= _45;
    end
    assign _2523 = ~ _2522;
    assign _47 = host_tx_wm;
    assign _2516 = { gnd,
                     _47 };
    assign _2517 = _2516 < _331;
    assign _2518 = ~ _2517;
    assign _49 = host_tx_wm_en;
    assign _2519 = _49 & _2518;
    assign _2511 = 5'b00001;
    assign _2509 = 5'b00000;
    assign _51 = host_rx_wm;
    assign _2510 = _51 == _2509;
    assign _2512 = _2510 ? _2511 : _51;
    assign _2513 = { gnd,
                     _2512 };
    assign _2514 = _153 < _2513;
    assign _2515 = ~ _2514;
    assign _2520 = _2515 | _2519;
    assign _2524 = _2520 | _2523;
    assign _2525 = _2524 | _2459;
    assign _2526 = _2525 | _2464;
    assign _2628 = ~ f_host_cov_we;
    assign _2627 = ~ _2295;
    assign _2629 = _2627 & _2628;
    assign _2626 = 32'b00000000000000000000000000000000;
    assign _2620 = ~ f_sweeping;
    assign _2618 = ~ _2196;
    assign _2616 = ~ _2295;
    assign _54 = host_cov_we;
    assign _2615 = _54 & _2286;
    assign _2617 = _2615 & _2616;
    assign _2619 = _2617 & _2618;
    assign f_host_cov_we = _2619 & _2620;
    assign _2622 = _2295 | f_host_cov_we;
    assign _2609 = _71[11:0];
    assign _2606 = _2599 < _2596;
    assign _2607 = _2581 & _2606;
    assign _2608 = _2607 ? _2596 : _2599;
    assign _2610 = _2608 < _2609;
    assign _2611 = _2610 ? _2609 : _2608;
    assign _2612 = _2592 ? _2608 : _2611;
    assign _2598 = 12'b000000000000;
    assign _2559 = 12'b111111111111;
    assign _2556 = _2554[11:0];
    assign _2553 = 13'b0000000000000;
    assign _2550 = 10'b0000000000;
    assign _2551 = { _2550,
                     _2547 };
    assign _2552 = _2543 - _2551;
    always @* begin
        case (f_winner)
        0:
            _2527 <= f_adjage0;
        1:
            _2527 <= f_adjage1;
        2:
            _2527 <= f_adjage2;
        default:
            _2527 <= f_adjage3;
        endcase
    end
    assign _55 = _2527;
    always @(posedge _397) begin
        if (_395)
            _2547 <= _668;
        else
            _2547 <= _55;
    end
    assign _2548 = { _2550,
                     _2547 };
    assign _2533 = 13'b1111111111111;
    assign _2532 = _2530[12:0];
    assign _2528 = 16'b0001111111111111;
    assign _2531 = _2528 < _2530;
    assign _2534 = _2531 ? _2533 : _2532;
    assign _56 = _2534;
    always @(posedge _397) begin
        if (_395)
            _2543 <= _2553;
        else
            _2543 <= _56;
    end
    assign _2549 = _2543 < _2548;
    assign _2554 = _2549 ? _2553 : _2552;
    assign _2540 = 13'b0111111111111;
    assign _2555 = _2540 < _2554;
    assign _2558 = _2555 ? _2559 : _2556;
    assign _2535 = 16'b1111111111111111;
    assign _2536 = _2530 == _2535;
    assign _57 = _2536;
    always @(posedge _397) begin
        if (_395)
            _2539 <= _2269;
        else
            _2539 <= _57;
    end
    assign _2560 = _2539 ? _2559 : _2558;
    assign _58 = _2560;
    always @(posedge _397) begin
        if (_395)
            _2599 <= _2598;
        else
            _2599 <= _58;
    end
    assign _2563 = _2530[11:0];
    always @* begin
        case (f_winner)
        0:
            _2529 <= _1275;
        1:
            _2529 <= _1715;
        2:
            _2529 <= _1854;
        default:
            _2529 <= _1993;
        endcase
    end
    always @* begin
        case (_2529)
        0:
            _2530 <= f_clk0;
        1:
            _2530 <= _1281;
        2:
            _2530 <= _1284;
        default:
            _2530 <= _1284;
        endcase
    end
    assign _2561 = 16'b0000111111111111;
    assign _2562 = _2561 < _2530;
    assign _2565 = _2562 ? _2559 : _2563;
    assign _59 = _2565;
    always @(posedge _397) begin
        if (_395)
            _2596 <= _2598;
        else
            _2596 <= _59;
    end
    assign _2600 = _2596 < _2599;
    assign _2601 = _2581 & _2600;
    assign _2602 = _2601 ? _2596 : _2599;
    assign _2593 = _71[23:12];
    assign _2603 = _2593 < _2602;
    assign _2604 = _2603 ? _2593 : _2602;
    assign _2592 = _2576 == _431;
    assign _2605 = _2592 ? _2602 : _2604;
    assign _2588 = _2586[7:0];
    assign _2583 = 2'b10;
    assign _2582 = 2'b01;
    assign _2567 = _2201 == _2204;
    assign _2566 = _2193 & _2196;
    assign _2568 = _2566 & _2567;
    assign _60 = _2568;
    always @(posedge _397) begin
        if (_395)
            _2581 <= _2269;
        else
            _2581 <= _60;
    end
    assign _2584 = _2581 ? _2583 : _2582;
    assign _2578 = 7'b0000000;
    assign _2585 = { _2578,
                     _2584 };
    assign _2576 = _71[31:24];
    assign _2577 = { gnd,
                     _2576 };
    assign _2586 = _2577 + _2585;
    assign _2587 = _2586[8:8];
    assign _2590 = _2587 ? _1093 : _2588;
    assign _2613 = { _2590,
                     _2605,
                     _2612 };
    assign _62 = host_cov_wdata;
    assign _2614 = _2295 ? _2613 : _62;
    always @(posedge _397) begin
        if (_2622)
            _2623[_2575] <= _2614;
    end
    assign _63 = _2204;
    always @(posedge _397) begin
        if (_395)
            _2574 <= _431;
        else
            _2574 <= _63;
    end
    assign _2201 = { _2200,
                     f_winner };
    assign _64 = _2201;
    always @(posedge _397) begin
        if (_395)
            _2204 <= _431;
        else
            _2204 <= _64;
    end
    assign _66 = host_cov_addr;
    assign _2571 = _2196 ? _2204 : _66;
    assign _2569 = ~ _2196;
    assign _68 = host_cover_en;
    assign _2193 = _2116 & _68;
    assign _2570 = _2193 & _2569;
    assign _69 = _2570;
    always @(posedge _397) begin
        if (_395)
            _2196 <= _2269;
        else
            _2196 <= _69;
    end
    assign _70 = _2196;
    always @(posedge _397) begin
        if (_395)
            _2295 <= _2269;
        else
            _2295 <= _70;
    end
    assign _2575 = _2295 ? _2574 : _2571;
    assign _2624 = _2623[_2575];
    always @(posedge _397) begin
        if (_2629)
            _2630 <= _2624;
    end
    assign _71 = _2630;
    assign _2631 = ~ f_sweeping;
    assign _2632 = _2286 & _2631;
    assign _2634 = _2632 ? _71 : _2626;
    assign _3184 = _2639 == _2331;
    assign _3185 = _2636 & _3184;
    assign _3182 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _397) begin
        if (_395)
            _3186 <= _3182;
        else
            if (_3185)
                _3186 <= _92;
    end
    assign _3178 = _2639 == _2332;
    assign _3179 = _2636 & _3178;
    always @(posedge _397) begin
        if (_395)
            _3180 <= _3182;
        else
            if (_3179)
                _3180 <= _92;
    end
    assign _3172 = _2639 == _2333;
    assign _3173 = _2636 & _3172;
    always @(posedge _397) begin
        if (_395)
            _3174 <= _3182;
        else
            if (_3173)
                _3174 <= _92;
    end
    assign _3166 = _2639 == _671;
    assign _3167 = _2636 & _3166;
    always @(posedge _397) begin
        if (_395)
            _3168 <= _3182;
        else
            if (_3167)
                _3168 <= _92;
    end
    assign _3160 = _2639 == _2337;
    assign _3161 = _2636 & _3160;
    always @(posedge _397) begin
        if (_395)
            _3162 <= _3182;
        else
            if (_3161)
                _3162 <= _92;
    end
    assign _3154 = _2639 == _670;
    assign _3155 = _2636 & _3154;
    always @(posedge _397) begin
        if (_395)
            _3156 <= _3182;
        else
            if (_3155)
                _3156 <= _92;
    end
    assign _3148 = _2639 == _709;
    assign _3149 = _2636 & _3148;
    always @(posedge _397) begin
        if (_395)
            _3150 <= _3182;
        else
            if (_3149)
                _3150 <= _92;
    end
    assign _2641 = _2639 + _709;
    assign _2642 = _2636 ? _2641 : _2639;
    assign _74 = _2642;
    always @(posedge _397) begin
        if (_395)
            _2639 <= _668;
        else
            _2639 <= _74;
    end
    assign _3142 = _2639 == _668;
    assign _3143 = _2636 & _3142;
    assign _3109 = _3000 - _3105;
    assign _2650 = 29'b11111111111111111111111111111;
    assign _2649 = 29'b00000000000000000000000000000;
    assign _2652 = 29'b00000000000000000000000000001;
    assign _2653 = ts_hi_m1 + _2652;
    assign _2646 = ts_reg[2:0];
    assign _2648 = _2646 == _2331;
    assign _2654 = _2648 ? _2653 : ts_hi_m1;
    assign _75 = _2654;
    always @(posedge _397) begin
        if (_395)
            ts_hi_m1 <= _2650;
        else
            ts_hi_m1 <= _75;
    end
    assign _3107 = ts_reg[31:3];
    assign _2672 = _2659 + _709;
    assign _2668 = _2659 == _2331;
    assign _2669 = ~ _2668;
    assign _2666 = _1660[0:0];
    assign _2670 = _2666 & _2669;
    assign _2673 = _2670 ? _2672 : _2659;
    assign _2663 = _1660[0:0];
    assign _2664 = ~ _2663;
    assign _2661 = f_changed[0:0];
    assign _2660 = f_chg_now[0:0];
    assign _2662 = _2660 & _2661;
    assign _2665 = _2662 & _2664;
    assign _2675 = _2665 ? _709 : _2673;
    assign _2656 = _1222 == _2582;
    assign _2676 = _2656 ? _2675 : _2659;
    assign _76 = _2676;
    always @(posedge _397) begin
        if (_395)
            _2659 <= _668;
        else
            _2659 <= _76;
    end
    assign _3098 = _1660[0:0];
    assign _3100 = _3098 ? _2659 : _668;
    assign _2693 = _2680 + _709;
    assign _2689 = _2680 == _2331;
    assign _2690 = ~ _2689;
    assign _2687 = _1660[1:1];
    assign _2691 = _2687 & _2690;
    assign _2694 = _2691 ? _2693 : _2680;
    assign _2684 = _1660[1:1];
    assign _2685 = ~ _2684;
    assign _2682 = f_changed[1:1];
    assign _2681 = f_chg_now[1:1];
    assign _2683 = _2681 & _2682;
    assign _2686 = _2683 & _2685;
    assign _2696 = _2686 ? _709 : _2694;
    assign _2677 = _1222 == _2582;
    assign _2697 = _2677 ? _2696 : _2680;
    assign _77 = _2697;
    always @(posedge _397) begin
        if (_395)
            _2680 <= _668;
        else
            _2680 <= _77;
    end
    assign _3095 = _1660[1:1];
    assign _3097 = _3095 ? _2680 : _668;
    assign _3101 = _3057 ? _3100 : _3097;
    assign _2714 = _2701 + _709;
    assign _2710 = _2701 == _2331;
    assign _2711 = ~ _2710;
    assign _2708 = _1660[2:2];
    assign _2712 = _2708 & _2711;
    assign _2715 = _2712 ? _2714 : _2701;
    assign _2705 = _1660[2:2];
    assign _2706 = ~ _2705;
    assign _2703 = f_changed[2:2];
    assign _2702 = f_chg_now[2:2];
    assign _2704 = _2702 & _2703;
    assign _2707 = _2704 & _2706;
    assign _2717 = _2707 ? _709 : _2715;
    assign _2698 = _1222 == _2582;
    assign _2718 = _2698 ? _2717 : _2701;
    assign _78 = _2718;
    always @(posedge _397) begin
        if (_395)
            _2701 <= _668;
        else
            _2701 <= _78;
    end
    assign _3091 = _1660[2:2];
    assign _3093 = _3091 ? _2701 : _668;
    assign _2735 = _2722 + _709;
    assign _2731 = _2722 == _2331;
    assign _2732 = ~ _2731;
    assign _2729 = _1660[3:3];
    assign _2733 = _2729 & _2732;
    assign _2736 = _2733 ? _2735 : _2722;
    assign _2726 = _1660[3:3];
    assign _2727 = ~ _2726;
    assign _2724 = f_changed[3:3];
    assign _2723 = f_chg_now[3:3];
    assign _2725 = _2723 & _2724;
    assign _2728 = _2725 & _2727;
    assign _2738 = _2728 ? _709 : _2736;
    assign _2719 = _1222 == _2582;
    assign _2739 = _2719 ? _2738 : _2722;
    assign _79 = _2739;
    always @(posedge _397) begin
        if (_395)
            _2722 <= _668;
        else
            _2722 <= _79;
    end
    assign _3088 = _1660[3:3];
    assign _3090 = _3088 ? _2722 : _668;
    assign _3094 = _3060 ? _3093 : _3090;
    assign _3102 = _3059 ? _3101 : _3094;
    assign _2756 = _2743 + _709;
    assign _2752 = _2743 == _2331;
    assign _2753 = ~ _2752;
    assign _2750 = _1660[4:4];
    assign _2754 = _2750 & _2753;
    assign _2757 = _2754 ? _2756 : _2743;
    assign _2747 = _1660[4:4];
    assign _2748 = ~ _2747;
    assign _2745 = f_changed[4:4];
    assign _2744 = f_chg_now[4:4];
    assign _2746 = _2744 & _2745;
    assign _2749 = _2746 & _2748;
    assign _2759 = _2749 ? _709 : _2757;
    assign _2740 = _1222 == _2582;
    assign _2760 = _2740 ? _2759 : _2743;
    assign _80 = _2760;
    always @(posedge _397) begin
        if (_395)
            _2743 <= _668;
        else
            _2743 <= _80;
    end
    assign _3083 = _1660[4:4];
    assign _3085 = _3083 ? _2743 : _668;
    assign _2777 = _2764 + _709;
    assign _2773 = _2764 == _2331;
    assign _2774 = ~ _2773;
    assign _2771 = _1660[5:5];
    assign _2775 = _2771 & _2774;
    assign _2778 = _2775 ? _2777 : _2764;
    assign _2768 = _1660[5:5];
    assign _2769 = ~ _2768;
    assign _2766 = f_changed[5:5];
    assign _2765 = f_chg_now[5:5];
    assign _2767 = _2765 & _2766;
    assign _2770 = _2767 & _2769;
    assign _2780 = _2770 ? _709 : _2778;
    assign _2761 = _1222 == _2582;
    assign _2781 = _2761 ? _2780 : _2764;
    assign _81 = _2781;
    always @(posedge _397) begin
        if (_395)
            _2764 <= _668;
        else
            _2764 <= _81;
    end
    assign _3080 = _1660[5:5];
    assign _3082 = _3080 ? _2764 : _668;
    assign _3086 = _3064 ? _3085 : _3082;
    assign _2798 = _2785 + _709;
    assign _2794 = _2785 == _2331;
    assign _2795 = ~ _2794;
    assign _2792 = _1660[6:6];
    assign _2796 = _2792 & _2795;
    assign _2799 = _2796 ? _2798 : _2785;
    assign _2789 = _1660[6:6];
    assign _2790 = ~ _2789;
    assign _2787 = f_changed[6:6];
    assign _2786 = f_chg_now[6:6];
    assign _2788 = _2786 & _2787;
    assign _2791 = _2788 & _2790;
    assign _2801 = _2791 ? _709 : _2799;
    assign _2782 = _1222 == _2582;
    assign _2802 = _2782 ? _2801 : _2785;
    assign _82 = _2802;
    always @(posedge _397) begin
        if (_395)
            _2785 <= _668;
        else
            _2785 <= _82;
    end
    assign _3076 = _1660[6:6];
    assign _3078 = _3076 ? _2785 : _668;
    assign _2819 = _2806 + _709;
    assign _2815 = _2806 == _2331;
    assign _2816 = ~ _2815;
    assign _2813 = _1660[7:7];
    assign _2817 = _2813 & _2816;
    assign _2820 = _2817 ? _2819 : _2806;
    assign _2810 = _1660[7:7];
    assign _2811 = ~ _2810;
    assign _2808 = f_changed[7:7];
    assign _2807 = f_chg_now[7:7];
    assign _2809 = _2807 & _2808;
    assign _2812 = _2809 & _2811;
    assign _2822 = _2812 ? _709 : _2820;
    assign _2803 = _1222 == _2582;
    assign _2823 = _2803 ? _2822 : _2806;
    assign _83 = _2823;
    always @(posedge _397) begin
        if (_395)
            _2806 <= _668;
        else
            _2806 <= _83;
    end
    assign _3073 = _1660[7:7];
    assign _3075 = _3073 ? _2806 : _668;
    assign _3079 = _3067 ? _3078 : _3075;
    assign _3087 = _3066 ? _3086 : _3079;
    assign _3103 = _3063 ? _3102 : _3087;
    assign _3068 = _1689[7:7];
    assign _3067 = _1689[6:6];
    assign _3069 = _3067 | _3068;
    assign _3065 = _1689[5:5];
    assign _3064 = _1689[4:4];
    assign _3066 = _3064 | _3065;
    assign _3070 = _3066 | _3069;
    assign _3061 = _1689[3:3];
    assign _3060 = _1689[2:2];
    assign _3062 = _3060 | _3061;
    assign _3058 = _1689[1:1];
    assign _3057 = _1689[0:0];
    assign _3059 = _3057 | _3058;
    assign _3063 = _3059 | _3062;
    assign _3071 = _3063 | _3070;
    assign _3104 = _3071 ? _3103 : _668;
    assign _2841 = _2828 + _709;
    assign _2837 = _2828 == _2331;
    assign _2838 = ~ _2837;
    assign _2835 = f_changed[0:0];
    assign _2839 = _2835 & _2838;
    assign _2842 = _2839 ? _2841 : _2828;
    assign _2832 = f_changed[0:0];
    assign _2833 = ~ _2832;
    assign _2831 = f_chg_now[0:0];
    assign _2834 = _2831 & _2833;
    assign _2844 = _2834 ? _709 : _2842;
    assign _2825 = _1222 == _2583;
    assign _2830 = _2825 ? _668 : _2828;
    assign _2824 = _1222 == _2582;
    assign _2845 = _2824 ? _2844 : _2830;
    assign _84 = _2845;
    always @(posedge _397) begin
        if (_395)
            _2828 <= _668;
        else
            _2828 <= _84;
    end
    assign _3046 = f_watch[0:0];
    assign _3045 = f_changed[0:0];
    assign _3047 = _3045 & _3046;
    assign _3049 = _3047 ? _2828 : _668;
    assign _2863 = _2850 + _709;
    assign _2859 = _2850 == _2331;
    assign _2860 = ~ _2859;
    assign _2857 = f_changed[1:1];
    assign _2861 = _2857 & _2860;
    assign _2864 = _2861 ? _2863 : _2850;
    assign _2854 = f_changed[1:1];
    assign _2855 = ~ _2854;
    assign _2853 = f_chg_now[1:1];
    assign _2856 = _2853 & _2855;
    assign _2866 = _2856 ? _709 : _2864;
    assign _2847 = _1222 == _2583;
    assign _2852 = _2847 ? _668 : _2850;
    assign _2846 = _1222 == _2582;
    assign _2867 = _2846 ? _2866 : _2852;
    assign _85 = _2867;
    always @(posedge _397) begin
        if (_395)
            _2850 <= _668;
        else
            _2850 <= _85;
    end
    assign _3041 = f_watch[1:1];
    assign _3040 = f_changed[1:1];
    assign _3042 = _3040 & _3041;
    assign _3044 = _3042 ? _2850 : _668;
    assign _3050 = _3044 < _3049;
    assign _3051 = _3050 ? _3049 : _3044;
    assign _2885 = _2872 + _709;
    assign _2881 = _2872 == _2331;
    assign _2882 = ~ _2881;
    assign _2879 = f_changed[2:2];
    assign _2883 = _2879 & _2882;
    assign _2886 = _2883 ? _2885 : _2872;
    assign _2876 = f_changed[2:2];
    assign _2877 = ~ _2876;
    assign _2875 = f_chg_now[2:2];
    assign _2878 = _2875 & _2877;
    assign _2888 = _2878 ? _709 : _2886;
    assign _2869 = _1222 == _2583;
    assign _2874 = _2869 ? _668 : _2872;
    assign _2868 = _1222 == _2582;
    assign _2889 = _2868 ? _2888 : _2874;
    assign _86 = _2889;
    always @(posedge _397) begin
        if (_395)
            _2872 <= _668;
        else
            _2872 <= _86;
    end
    assign _3034 = f_watch[2:2];
    assign _3033 = f_changed[2:2];
    assign _3035 = _3033 & _3034;
    assign _3037 = _3035 ? _2872 : _668;
    assign _2907 = _2894 + _709;
    assign _2903 = _2894 == _2331;
    assign _2904 = ~ _2903;
    assign _2901 = f_changed[3:3];
    assign _2905 = _2901 & _2904;
    assign _2908 = _2905 ? _2907 : _2894;
    assign _2898 = f_changed[3:3];
    assign _2899 = ~ _2898;
    assign _2897 = f_chg_now[3:3];
    assign _2900 = _2897 & _2899;
    assign _2910 = _2900 ? _709 : _2908;
    assign _2891 = _1222 == _2583;
    assign _2896 = _2891 ? _668 : _2894;
    assign _2890 = _1222 == _2582;
    assign _2911 = _2890 ? _2910 : _2896;
    assign _87 = _2911;
    always @(posedge _397) begin
        if (_395)
            _2894 <= _668;
        else
            _2894 <= _87;
    end
    assign _3029 = f_watch[3:3];
    assign _3028 = f_changed[3:3];
    assign _3030 = _3028 & _3029;
    assign _3032 = _3030 ? _2894 : _668;
    assign _3038 = _3032 < _3037;
    assign _3039 = _3038 ? _3037 : _3032;
    assign _3052 = _3039 < _3051;
    assign _3053 = _3052 ? _3051 : _3039;
    assign _2929 = _2916 + _709;
    assign _2925 = _2916 == _2331;
    assign _2926 = ~ _2925;
    assign _2923 = f_changed[4:4];
    assign _2927 = _2923 & _2926;
    assign _2930 = _2927 ? _2929 : _2916;
    assign _2920 = f_changed[4:4];
    assign _2921 = ~ _2920;
    assign _2919 = f_chg_now[4:4];
    assign _2922 = _2919 & _2921;
    assign _2932 = _2922 ? _709 : _2930;
    assign _2913 = _1222 == _2583;
    assign _2918 = _2913 ? _668 : _2916;
    assign _2912 = _1222 == _2582;
    assign _2933 = _2912 ? _2932 : _2918;
    assign _88 = _2933;
    always @(posedge _397) begin
        if (_395)
            _2916 <= _668;
        else
            _2916 <= _88;
    end
    assign _3020 = f_watch[4:4];
    assign _3019 = f_changed[4:4];
    assign _3021 = _3019 & _3020;
    assign _3023 = _3021 ? _2916 : _668;
    assign _2951 = _2938 + _709;
    assign _2947 = _2938 == _2331;
    assign _2948 = ~ _2947;
    assign _2945 = f_changed[5:5];
    assign _2949 = _2945 & _2948;
    assign _2952 = _2949 ? _2951 : _2938;
    assign _2942 = f_changed[5:5];
    assign _2943 = ~ _2942;
    assign _2941 = f_chg_now[5:5];
    assign _2944 = _2941 & _2943;
    assign _2954 = _2944 ? _709 : _2952;
    assign _2935 = _1222 == _2583;
    assign _2940 = _2935 ? _668 : _2938;
    assign _2934 = _1222 == _2582;
    assign _2955 = _2934 ? _2954 : _2940;
    assign _89 = _2955;
    always @(posedge _397) begin
        if (_395)
            _2938 <= _668;
        else
            _2938 <= _89;
    end
    assign _3015 = f_watch[5:5];
    assign _3014 = f_changed[5:5];
    assign _3016 = _3014 & _3015;
    assign _3018 = _3016 ? _2938 : _668;
    assign _3024 = _3018 < _3023;
    assign _3025 = _3024 ? _3023 : _3018;
    assign _2973 = _2960 + _709;
    assign _2969 = _2960 == _2331;
    assign _2970 = ~ _2969;
    assign _2967 = f_changed[6:6];
    assign _2971 = _2967 & _2970;
    assign _2974 = _2971 ? _2973 : _2960;
    assign _2964 = f_changed[6:6];
    assign _2965 = ~ _2964;
    assign _2963 = f_chg_now[6:6];
    assign _2966 = _2963 & _2965;
    assign _2976 = _2966 ? _709 : _2974;
    assign _2957 = _1222 == _2583;
    assign _2962 = _2957 ? _668 : _2960;
    assign _2956 = _1222 == _2582;
    assign _2977 = _2956 ? _2976 : _2962;
    assign _90 = _2977;
    always @(posedge _397) begin
        if (_395)
            _2960 <= _668;
        else
            _2960 <= _90;
    end
    assign _3008 = f_watch[6:6];
    assign _3007 = f_changed[6:6];
    assign _3009 = _3007 & _3008;
    assign _3011 = _3009 ? _2960 : _668;
    assign _2995 = _2982 + _709;
    assign _2991 = _2982 == _2331;
    assign _2992 = ~ _2991;
    assign _2989 = f_changed[7:7];
    assign _2993 = _2989 & _2992;
    assign _2996 = _2993 ? _2995 : _2982;
    assign _2986 = f_changed[7:7];
    assign _2987 = ~ _2986;
    assign _2985 = f_chg_now[7:7];
    assign _2988 = _2985 & _2987;
    assign _2998 = _2988 ? _709 : _2996;
    assign _2979 = _1222 == _2583;
    assign _2984 = _2979 ? _668 : _2982;
    assign _2978 = _1222 == _2582;
    assign _2999 = _2978 ? _2998 : _2984;
    assign _91 = _2999;
    always @(posedge _397) begin
        if (_395)
            _2982 <= _668;
        else
            _2982 <= _91;
    end
    assign _3003 = f_watch[7:7];
    assign _3002 = f_changed[7:7];
    assign _3004 = _3002 & _3003;
    assign _3006 = _3004 ? _2982 : _668;
    assign _3012 = _3006 < _3011;
    assign _3013 = _3012 ? _3011 : _3006;
    assign _3026 = _3013 < _3025;
    assign _3027 = _3026 ? _3025 : _3013;
    assign _3054 = _3027 < _3053;
    assign _3055 = _3054 ? _3053 : _3027;
    assign _3056 = f_unexp_now ? _3055 : _668;
    assign _3105 = f_amb_now ? _3104 : _3056;
    assign _3000 = ts_reg[2:0];
    assign _3106 = _3000 < _3105;
    assign _3108 = _3106 ? ts_hi_m1 : _3107;
    assign _3110 = { _3108,
                     _3109 };
    assign _3114 = { _3110,
                     _2200,
                     _3113,
                     _1250 };
    always @(posedge _397) begin
        if (_395)
            _3117 <= _3182;
        else
            _3117 <= _3114;
    end
    assign _92 = _3117;
    always @(posedge _397) begin
        if (_395)
            _3144 <= _3182;
        else
            if (_3143)
                _3144 <= _92;
    end
    assign _3137 = _3135 + _709;
    assign _2521 = 4'b0000;
    assign _3126 = 4'b0001;
    assign _3127 = _94 + _3126;
    assign _3125 = _94 - _3126;
    assign _3128 = _2636 ? _3127 : _3125;
    assign _2178 = 4'b1000;
    assign _2179 = _94 == _2178;
    assign _2635 = ~ _2179;
    always @(posedge _397) begin
        if (_395)
            _3120 <= _2269;
        else
            _3120 <= f_viol_now;
    end
    assign _93 = _3120;
    assign _2636 = _93 & _2635;
    assign _3123 = _2636 ^ _3122;
    assign _3129 = _3123 ? _3128 : _94;
    always @(posedge _397) begin
        if (_395)
            _3132 <= _2521;
        else
            _3132 <= _3129;
    end
    assign _94 = _3132;
    assign _2522 = _94 == _2521;
    assign _3121 = ~ _2522;
    assign _96 = host_vlog_pop;
    assign _3122 = _96 & _3121;
    assign _3138 = _3122 ? _3137 : _3135;
    assign _97 = _3138;
    always @(posedge _397) begin
        if (_395)
            _3135 <= _668;
        else
            _3135 <= _97;
    end
    always @* begin
        case (_3135)
        0:
            _3187 <= _3144;
        1:
            _3187 <= _3150;
        2:
            _3187 <= _3156;
        3:
            _3187 <= _3162;
        4:
            _3187 <= _3168;
        5:
            _3187 <= _3174;
        6:
            _3187 <= _3180;
        default:
            _3187 <= _3186;
        endcase
    end
    assign _3394 = 5'b11111;
    assign _3395 = _3194 == _3394;
    assign _3396 = _3191 & _3395;
    always @(posedge _397) begin
        if (_395)
            _3397 <= _431;
        else
            if (_3396)
                _3397 <= _271;
    end
    assign _3388 = 5'b11110;
    assign _3389 = _3194 == _3388;
    assign _3390 = _3191 & _3389;
    always @(posedge _397) begin
        if (_395)
            _3391 <= _431;
        else
            if (_3390)
                _3391 <= _271;
    end
    assign _3382 = 5'b11101;
    assign _3383 = _3194 == _3382;
    assign _3384 = _3191 & _3383;
    always @(posedge _397) begin
        if (_395)
            _3385 <= _431;
        else
            if (_3384)
                _3385 <= _271;
    end
    assign _3376 = 5'b11100;
    assign _3377 = _3194 == _3376;
    assign _3378 = _3191 & _3377;
    always @(posedge _397) begin
        if (_395)
            _3379 <= _431;
        else
            if (_3378)
                _3379 <= _271;
    end
    assign _3370 = 5'b11011;
    assign _3371 = _3194 == _3370;
    assign _3372 = _3191 & _3371;
    always @(posedge _397) begin
        if (_395)
            _3373 <= _431;
        else
            if (_3372)
                _3373 <= _271;
    end
    assign _3364 = 5'b11010;
    assign _3365 = _3194 == _3364;
    assign _3366 = _3191 & _3365;
    always @(posedge _397) begin
        if (_395)
            _3367 <= _431;
        else
            if (_3366)
                _3367 <= _271;
    end
    assign _3358 = 5'b11001;
    assign _3359 = _3194 == _3358;
    assign _3360 = _3191 & _3359;
    always @(posedge _397) begin
        if (_395)
            _3361 <= _431;
        else
            if (_3360)
                _3361 <= _271;
    end
    assign _3352 = 5'b11000;
    assign _3353 = _3194 == _3352;
    assign _3354 = _3191 & _3353;
    always @(posedge _397) begin
        if (_395)
            _3355 <= _431;
        else
            if (_3354)
                _3355 <= _271;
    end
    assign _3346 = 5'b10111;
    assign _3347 = _3194 == _3346;
    assign _3348 = _3191 & _3347;
    always @(posedge _397) begin
        if (_395)
            _3349 <= _431;
        else
            if (_3348)
                _3349 <= _271;
    end
    assign _3340 = 5'b10110;
    assign _3341 = _3194 == _3340;
    assign _3342 = _3191 & _3341;
    always @(posedge _397) begin
        if (_395)
            _3343 <= _431;
        else
            if (_3342)
                _3343 <= _271;
    end
    assign _3334 = 5'b10101;
    assign _3335 = _3194 == _3334;
    assign _3336 = _3191 & _3335;
    always @(posedge _397) begin
        if (_395)
            _3337 <= _431;
        else
            if (_3336)
                _3337 <= _271;
    end
    assign _3328 = 5'b10100;
    assign _3329 = _3194 == _3328;
    assign _3330 = _3191 & _3329;
    always @(posedge _397) begin
        if (_395)
            _3331 <= _431;
        else
            if (_3330)
                _3331 <= _271;
    end
    assign _3322 = 5'b10011;
    assign _3323 = _3194 == _3322;
    assign _3324 = _3191 & _3323;
    always @(posedge _397) begin
        if (_395)
            _3325 <= _431;
        else
            if (_3324)
                _3325 <= _271;
    end
    assign _3316 = 5'b10010;
    assign _3317 = _3194 == _3316;
    assign _3318 = _3191 & _3317;
    always @(posedge _397) begin
        if (_395)
            _3319 <= _431;
        else
            if (_3318)
                _3319 <= _271;
    end
    assign _3310 = 5'b10001;
    assign _3311 = _3194 == _3310;
    assign _3312 = _3191 & _3311;
    always @(posedge _397) begin
        if (_395)
            _3313 <= _431;
        else
            if (_3312)
                _3313 <= _271;
    end
    assign _3304 = 5'b10000;
    assign _3305 = _3194 == _3304;
    assign _3306 = _3191 & _3305;
    always @(posedge _397) begin
        if (_395)
            _3307 <= _431;
        else
            if (_3306)
                _3307 <= _271;
    end
    assign _3298 = 5'b01111;
    assign _3299 = _3194 == _3298;
    assign _3300 = _3191 & _3299;
    always @(posedge _397) begin
        if (_395)
            _3301 <= _431;
        else
            if (_3300)
                _3301 <= _271;
    end
    assign _3292 = 5'b01110;
    assign _3293 = _3194 == _3292;
    assign _3294 = _3191 & _3293;
    always @(posedge _397) begin
        if (_395)
            _3295 <= _431;
        else
            if (_3294)
                _3295 <= _271;
    end
    assign _3286 = 5'b01101;
    assign _3287 = _3194 == _3286;
    assign _3288 = _3191 & _3287;
    always @(posedge _397) begin
        if (_395)
            _3289 <= _431;
        else
            if (_3288)
                _3289 <= _271;
    end
    assign _3280 = 5'b01100;
    assign _3281 = _3194 == _3280;
    assign _3282 = _3191 & _3281;
    always @(posedge _397) begin
        if (_395)
            _3283 <= _431;
        else
            if (_3282)
                _3283 <= _271;
    end
    assign _3274 = 5'b01011;
    assign _3275 = _3194 == _3274;
    assign _3276 = _3191 & _3275;
    always @(posedge _397) begin
        if (_395)
            _3277 <= _431;
        else
            if (_3276)
                _3277 <= _271;
    end
    assign _3268 = 5'b01010;
    assign _3269 = _3194 == _3268;
    assign _3270 = _3191 & _3269;
    always @(posedge _397) begin
        if (_395)
            _3271 <= _431;
        else
            if (_3270)
                _3271 <= _271;
    end
    assign _3262 = 5'b01001;
    assign _3263 = _3194 == _3262;
    assign _3264 = _3191 & _3263;
    always @(posedge _397) begin
        if (_395)
            _3265 <= _431;
        else
            if (_3264)
                _3265 <= _271;
    end
    assign _3256 = 5'b01000;
    assign _3257 = _3194 == _3256;
    assign _3258 = _3191 & _3257;
    always @(posedge _397) begin
        if (_395)
            _3259 <= _431;
        else
            if (_3258)
                _3259 <= _271;
    end
    assign _3250 = 5'b00111;
    assign _3251 = _3194 == _3250;
    assign _3252 = _3191 & _3251;
    always @(posedge _397) begin
        if (_395)
            _3253 <= _431;
        else
            if (_3252)
                _3253 <= _271;
    end
    assign _3244 = 5'b00110;
    assign _3245 = _3194 == _3244;
    assign _3246 = _3191 & _3245;
    always @(posedge _397) begin
        if (_395)
            _3247 <= _431;
        else
            if (_3246)
                _3247 <= _271;
    end
    assign _3238 = 5'b00101;
    assign _3239 = _3194 == _3238;
    assign _3240 = _3191 & _3239;
    always @(posedge _397) begin
        if (_395)
            _3241 <= _431;
        else
            if (_3240)
                _3241 <= _271;
    end
    assign _3232 = 5'b00100;
    assign _3233 = _3194 == _3232;
    assign _3234 = _3191 & _3233;
    always @(posedge _397) begin
        if (_395)
            _3235 <= _431;
        else
            if (_3234)
                _3235 <= _271;
    end
    assign _3226 = 5'b00011;
    assign _3227 = _3194 == _3226;
    assign _3228 = _3191 & _3227;
    always @(posedge _397) begin
        if (_395)
            _3229 <= _431;
        else
            if (_3228)
                _3229 <= _271;
    end
    assign _3220 = 5'b00010;
    assign _3221 = _3194 == _3220;
    assign _3222 = _3191 & _3221;
    always @(posedge _397) begin
        if (_395)
            _3223 <= _431;
        else
            if (_3222)
                _3223 <= _271;
    end
    assign _3215 = _3194 == _2511;
    assign _3216 = _3191 & _3215;
    always @(posedge _397) begin
        if (_395)
            _3217 <= _431;
        else
            if (_3216)
                _3217 <= _271;
    end
    assign _3196 = _3194 + _2511;
    assign _3197 = _3191 ? _3196 : _3194;
    assign _100 = _3197;
    always @(posedge _397) begin
        if (_395)
            _3194 <= _2509;
        else
            _3194 <= _100;
    end
    assign _3209 = _3194 == _2509;
    assign _3210 = _3191 & _3209;
    always @(posedge _397) begin
        if (_395)
            _3211 <= _431;
        else
            if (_3210)
                _3211 <= _271;
    end
    assign _3204 = _3202 + _2511;
    assign _3205 = _3199 ? _3204 : _3202;
    assign _101 = _3205;
    always @(posedge _397) begin
        if (_395)
            _3202 <= _2509;
        else
            _3202 <= _101;
    end
    always @* begin
        case (_3202)
        0:
            _3398 <= _3211;
        1:
            _3398 <= _3217;
        2:
            _3398 <= _3223;
        3:
            _3398 <= _3229;
        4:
            _3398 <= _3235;
        5:
            _3398 <= _3241;
        6:
            _3398 <= _3247;
        7:
            _3398 <= _3253;
        8:
            _3398 <= _3259;
        9:
            _3398 <= _3265;
        10:
            _3398 <= _3271;
        11:
            _3398 <= _3277;
        12:
            _3398 <= _3283;
        13:
            _3398 <= _3289;
        14:
            _3398 <= _3295;
        15:
            _3398 <= _3301;
        16:
            _3398 <= _3307;
        17:
            _3398 <= _3313;
        18:
            _3398 <= _3319;
        19:
            _3398 <= _3325;
        20:
            _3398 <= _3331;
        21:
            _3398 <= _3337;
        22:
            _3398 <= _3343;
        23:
            _3398 <= _3349;
        24:
            _3398 <= _3355;
        25:
            _3398 <= _3361;
        26:
            _3398 <= _3367;
        27:
            _3398 <= _3373;
        28:
            _3398 <= _3379;
        29:
            _3398 <= _3385;
        30:
            _3398 <= _3391;
        default:
            _3398 <= _3397;
        endcase
    end
    assign _3399 = 32'b00000000000000000000000000000001;
    assign _3400 = ts_reg + _3399;
    assign _105 = _3400;
    always @(posedge _397) begin
        if (_395)
            ts_reg <= _2626;
        else
            ts_reg <= _105;
    end
    assign _3402 = 2'b00;
    assign _3111 = { _2486,
                     f_unexp_now };
    assign _3113 = f_amb_now ? _3402 : _3111;
    always @(posedge _397) begin
        if (_395)
            _3403 <= _3402;
        else
            _3403 <= _3113;
    end
    always @(posedge _397) begin
        if (_395)
            _3406 <= _2269;
        else
            _3406 <= f_viol_now;
    end
    always @(posedge _397) begin
        if (_395)
            _3409 <= _3402;
        else
            _3409 <= f_winner;
    end
    always @(posedge _397) begin
        if (_395)
            _3412 <= _2269;
        else
            _3412 <= _2116;
    end
    assign _3413 = _1328[60:60];
    assign _3414 = f_in_eval & _3413;
    assign _3415 = ~ _2286;
    assign _3556 = _118 & _3555;
    assign _3557 = ~ _3556;
    assign _3437 = _1328[23:16];
    assign _3435 = _1683[86:79];
    assign _3434 = _1677[86:79];
    assign _3433 = _1671[86:79];
    assign _3432 = _1246[86:79];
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
    assign _3438 = f_entry_now ? _3437 : _3436;
    assign _3439 = _3438 & _3429;
    assign _3430 = ~ _3429;
    assign _3431 = f_poe & _3430;
    assign _3440 = _3431 | _3439;
    assign _3474 = _3440 | _3473;
    assign _3475 = _3419 ? _3474 : f_poe;
    assign _3477 = _404 ? _431 : _3475;
    assign _3479 = _2364 ? _431 : _3477;
    assign _115 = _3479;
    always @(posedge _397) begin
        if (_395)
            f_poe <= _431;
        else
            f_poe <= _115;
    end
    assign _3558 = f_poe & _3557;
    assign _118 = host_open_drain;
    assign _5683 = ~ _118;
    assign _3553 = f_lane1_out & _3547;
    assign _3552 = ~ f_lane1_out;
    assign _3550 = ~ f_lane0_out;
    assign _3551 = _3550 & _3547;
    assign _3549 = f_lane0_out & _3547;
    assign _3548 = ~ f_lane0_out;
    assign _3547 = f_pout[0:0];
    assign _3546 = _414[2:0];
    always @* begin
        case (_3546)
        0:
            _3554 <= _3547;
        1:
            _3554 <= f_lane0_out;
        2:
            _3554 <= _3548;
        3:
            _3554 <= _3549;
        4:
            _3554 <= _3551;
        5:
            _3554 <= f_lane1_out;
        6:
            _3554 <= _3552;
        default:
            _3554 <= _3553;
        endcase
    end
    assign _3544 = f_lane1_out & _3538;
    assign _3543 = ~ f_lane1_out;
    assign _3541 = ~ f_lane0_out;
    assign _3542 = _3541 & _3538;
    assign _3540 = f_lane0_out & _3538;
    assign _3539 = ~ f_lane0_out;
    assign _3538 = f_pout[1:1];
    assign _3537 = _414[5:3];
    always @* begin
        case (_3537)
        0:
            _3545 <= _3538;
        1:
            _3545 <= f_lane0_out;
        2:
            _3545 <= _3539;
        3:
            _3545 <= _3540;
        4:
            _3545 <= _3542;
        5:
            _3545 <= f_lane1_out;
        6:
            _3545 <= _3543;
        default:
            _3545 <= _3544;
        endcase
    end
    assign _3535 = f_lane1_out & _3529;
    assign _3534 = ~ f_lane1_out;
    assign _3532 = ~ f_lane0_out;
    assign _3533 = _3532 & _3529;
    assign _3531 = f_lane0_out & _3529;
    assign _3530 = ~ f_lane0_out;
    assign _3529 = f_pout[2:2];
    assign _3528 = _414[8:6];
    always @* begin
        case (_3528)
        0:
            _3536 <= _3529;
        1:
            _3536 <= f_lane0_out;
        2:
            _3536 <= _3530;
        3:
            _3536 <= _3531;
        4:
            _3536 <= _3533;
        5:
            _3536 <= f_lane1_out;
        6:
            _3536 <= _3534;
        default:
            _3536 <= _3535;
        endcase
    end
    assign _3526 = f_lane1_out & _3520;
    assign _3525 = ~ f_lane1_out;
    assign _3523 = ~ f_lane0_out;
    assign _3524 = _3523 & _3520;
    assign _3522 = f_lane0_out & _3520;
    assign _3521 = ~ f_lane0_out;
    assign _3520 = f_pout[3:3];
    assign _3519 = _414[11:9];
    always @* begin
        case (_3519)
        0:
            _3527 <= _3520;
        1:
            _3527 <= f_lane0_out;
        2:
            _3527 <= _3521;
        3:
            _3527 <= _3522;
        4:
            _3527 <= _3524;
        5:
            _3527 <= f_lane1_out;
        6:
            _3527 <= _3525;
        default:
            _3527 <= _3526;
        endcase
    end
    assign _3517 = f_lane1_out & _3511;
    assign _3516 = ~ f_lane1_out;
    assign _3514 = ~ f_lane0_out;
    assign _3515 = _3514 & _3511;
    assign _3513 = f_lane0_out & _3511;
    assign _3512 = ~ f_lane0_out;
    assign _3511 = f_pout[4:4];
    assign _3510 = _414[14:12];
    always @* begin
        case (_3510)
        0:
            _3518 <= _3511;
        1:
            _3518 <= f_lane0_out;
        2:
            _3518 <= _3512;
        3:
            _3518 <= _3513;
        4:
            _3518 <= _3515;
        5:
            _3518 <= f_lane1_out;
        6:
            _3518 <= _3516;
        default:
            _3518 <= _3517;
        endcase
    end
    assign _3508 = f_lane1_out & _3502;
    assign _3507 = ~ f_lane1_out;
    assign _3505 = ~ f_lane0_out;
    assign _3506 = _3505 & _3502;
    assign _3504 = f_lane0_out & _3502;
    assign _3503 = ~ f_lane0_out;
    assign _3502 = f_pout[5:5];
    assign _3501 = _414[17:15];
    always @* begin
        case (_3501)
        0:
            _3509 <= _3502;
        1:
            _3509 <= f_lane0_out;
        2:
            _3509 <= _3503;
        3:
            _3509 <= _3504;
        4:
            _3509 <= _3506;
        5:
            _3509 <= f_lane1_out;
        6:
            _3509 <= _3507;
        default:
            _3509 <= _3508;
        endcase
    end
    assign _3499 = f_lane1_out & _3493;
    assign _3498 = ~ f_lane1_out;
    assign _3496 = ~ f_lane0_out;
    assign _3497 = _3496 & _3493;
    assign _3495 = f_lane0_out & _3493;
    assign _3494 = ~ f_lane0_out;
    assign _3493 = f_pout[6:6];
    assign _3492 = _414[20:18];
    always @* begin
        case (_3492)
        0:
            _3500 <= _3493;
        1:
            _3500 <= f_lane0_out;
        2:
            _3500 <= _3494;
        3:
            _3500 <= _3495;
        4:
            _3500 <= _3497;
        5:
            _3500 <= f_lane1_out;
        6:
            _3500 <= _3498;
        default:
            _3500 <= _3499;
        endcase
    end
    assign _3490 = f_lane1_out & _3484;
    assign _3489 = ~ f_lane1_out;
    assign _3487 = ~ f_lane0_out;
    assign _3488 = _3487 & _3484;
    assign _3486 = f_lane0_out & _3484;
    assign _3485 = ~ f_lane0_out;
    assign _5675 = { _5673,
                     _5672 };
    assign _5672 = _1580[0:0];
    assign _5673 = { _5672,
                     _5672 };
    assign _5674 = { _5673,
                     _5673 };
    assign _5676 = { _5674,
                     _5675 };
    assign _5677 = { _5676,
                     _5672 };
    assign _5678 = _5677 & _3473;
    assign _3471 = _3467 & _3465;
    assign _3470 = _3467 & _3463;
    assign _3469 = _3467 & _3460;
    assign _3467 = ~ _3454;
    assign _3468 = _3467 & _3457;
    assign _3465 = _3462 & _3459;
    assign _3466 = _3454 & _3465;
    assign _3462 = ~ _3455;
    assign _3463 = _3462 & _3456;
    assign _3464 = _3454 & _3463;
    assign _3459 = ~ _3456;
    assign _3460 = _3455 & _3459;
    assign _3461 = _3454 & _3460;
    assign _3456 = _3453[0:0];
    assign _3455 = _3453[1:1];
    assign _3457 = _3455 & _3456;
    assign _3454 = _3453[2:2];
    assign _3458 = _3454 & _3457;
    assign _3472 = { _3458,
                     _3461,
                     _3464,
                     _3466,
                     _3468,
                     _3469,
                     _3470,
                     _3471 };
    assign _3441 = ~ f_entry_now;
    assign _3447 = _3441 & _3446;
    assign _3473 = _3447 ? _3472 : _431;
    assign _5670 = ~ _3473;
    assign _5666 = _1328[15:8];
    assign _5664 = _1683[78:71];
    assign _5663 = _1677[78:71];
    assign _5662 = _1671[78:71];
    assign _5661 = _1246[78:71];
    always @* begin
        case (f_winner)
        0:
            _5665 <= _5661;
        1:
            _5665 <= _5662;
        2:
            _5665 <= _5663;
        default:
            _5665 <= _5664;
        endcase
    end
    assign _5667 = f_entry_now ? _5666 : _5665;
    assign _5668 = _5667 & _3429;
    assign _3428 = _1328[7:0];
    assign _3426 = _1683[70:63];
    assign _3425 = _1677[70:63];
    assign _3424 = _1671[70:63];
    assign _3423 = _1246[70:63];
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
    assign _3429 = f_entry_now ? _3428 : _3427;
    assign _5659 = ~ _3429;
    assign _5660 = f_pout & _5659;
    assign _5669 = _5660 | _5668;
    assign _5671 = _5669 & _5670;
    assign _5679 = _5671 | _5678;
    assign _3417 = _1612 == _3402;
    assign _3418 = _3417 | _1614;
    assign _3419 = f_act_en & _3418;
    assign _5680 = _3419 ? _5679 : f_pout;
    assign _2307 = { gnd,
                     _178 };
    assign _2308 = _2307 < _419;
    assign _2305 = { gnd,
                     _176 };
    assign _2306 = _2305 < _419;
    assign _2309 = _2306 & _2308;
    assign _120 = host_crc_expect;
    assign _5652 = 32'b11111111111111111111111111111111;
    assign _3673 = 32'b11101101101110001000001100100000;
    assign _3671 = _3665[31:1];
    assign _3672 = { _2269,
                     _3671 };
    assign _3674 = _3672 ^ _3673;
    assign _3668 = _3665[31:1];
    assign _3669 = { _2269,
                     _3668 };
    assign _3661 = _3655[31:1];
    assign _3662 = { _2269,
                     _3661 };
    assign _3664 = _3662 ^ _3673;
    assign _3658 = _3655[31:1];
    assign _3659 = { _2269,
                     _3658 };
    assign _3651 = _3645[31:1];
    assign _3652 = { _2269,
                     _3651 };
    assign _3654 = _3652 ^ _3673;
    assign _3648 = _3645[31:1];
    assign _3649 = { _2269,
                     _3648 };
    assign _3641 = _3635[31:1];
    assign _3642 = { _2269,
                     _3641 };
    assign _3644 = _3642 ^ _3673;
    assign _3638 = _3635[31:1];
    assign _3639 = { _2269,
                     _3638 };
    assign _3631 = _3625[31:1];
    assign _3632 = { _2269,
                     _3631 };
    assign _3634 = _3632 ^ _3673;
    assign _3628 = _3625[31:1];
    assign _3629 = { _2269,
                     _3628 };
    assign _3621 = _3615[31:1];
    assign _3622 = { _2269,
                     _3621 };
    assign _3624 = _3622 ^ _3673;
    assign _3618 = _3615[31:1];
    assign _3619 = { _2269,
                     _3618 };
    assign _3611 = _3605[31:1];
    assign _3612 = { _2269,
                     _3611 };
    assign _3614 = _3612 ^ _3673;
    assign _3608 = _3605[31:1];
    assign _3609 = { _2269,
                     _3608 };
    assign _3601 = _3595[31:1];
    assign _3602 = { _2269,
                     _3601 };
    assign _3604 = _3602 ^ _3673;
    assign _3598 = _3595[31:1];
    assign _3599 = { _2269,
                     _3598 };
    assign _3592 = _390[127:120];
    assign _3591 = _390[119:112];
    assign _3590 = _390[111:104];
    assign _3589 = _390[103:96];
    assign _3588 = _390[95:88];
    assign _3587 = _390[87:80];
    assign _3586 = _390[79:72];
    assign _3585 = _390[71:64];
    assign _3584 = _390[63:56];
    assign _3583 = _390[55:48];
    assign _3582 = _390[47:40];
    assign _3581 = _390[39:32];
    assign _3580 = _390[31:24];
    assign _3579 = _390[23:16];
    assign _3578 = _390[15:8];
    assign _3577 = _390[7:0];
    assign _3574 = 13'b0000000000001;
    assign _3575 = f_sw_cnt - _3574;
    assign _3576 = _3575[3:0];
    always @* begin
        case (_3576)
        0:
            _3593 <= _3577;
        1:
            _3593 <= _3578;
        2:
            _3593 <= _3579;
        3:
            _3593 <= _3580;
        4:
            _3593 <= _3581;
        5:
            _3593 <= _3582;
        6:
            _3593 <= _3583;
        7:
            _3593 <= _3584;
        8:
            _3593 <= _3585;
        9:
            _3593 <= _3586;
        10:
            _3593 <= _3587;
        11:
            _3593 <= _3588;
        12:
            _3593 <= _3589;
        13:
            _3593 <= _3590;
        14:
            _3593 <= _3591;
        default:
            _3593 <= _3592;
        endcase
    end
    assign _3573 = 24'b000000000000000000000000;
    assign _3594 = { _3573,
                     _3593 };
    assign _3571 = f_sw_cnt == _2553;
    assign _3572 = ~ _3571;
    assign _3676 = _3572 ? _3675 : _3566;
    assign _3566 = _3561 ? _5652 : _3564;
    assign _3677 = f_sweeping ? _3676 : _3566;
    assign _121 = _3677;
    always @(posedge _397) begin
        if (_395)
            _3564 <= _5652;
        else
            _3564 <= _121;
    end
    assign _3595 = _3564 ^ _3594;
    assign _3596 = _3595[0:0];
    assign _3605 = _3596 ? _3604 : _3599;
    assign _3606 = _3605[0:0];
    assign _3615 = _3606 ? _3614 : _3609;
    assign _3616 = _3615[0:0];
    assign _3625 = _3616 ? _3624 : _3619;
    assign _3626 = _3625[0:0];
    assign _3635 = _3626 ? _3634 : _3629;
    assign _3636 = _3635[0:0];
    assign _3645 = _3636 ? _3644 : _3639;
    assign _3646 = _3645[0:0];
    assign _3655 = _3646 ? _3654 : _3649;
    assign _3656 = _3655[0:0];
    assign _3665 = _3656 ? _3664 : _3659;
    assign _3666 = _3665[0:0];
    assign _3675 = _3666 ? _3674 : _3669;
    assign _5653 = _3675 ^ _5652;
    assign f_sw_match = _5653 == _120;
    assign _5655 = f_sw_last ? f_sw_match : _5651;
    assign _5657 = _5639 ? _2269 : _5655;
    assign _5646 = f_store_we | _123;
    assign _5647 = _5646 | f_spec_we;
    assign _5649 = _5647 ? _2269 : f_image_valid;
    assign _5651 = _3561 ? _2269 : _5649;
    assign f_sw_last = f_sw_cnt == _2323;
    assign _5642 = f_sw_last ? _2269 : _5635;
    assign _123 = host_crc_expect_we;
    assign _5636 = _411 | _389;
    assign _5637 = _5636 | _123;
    assign _5638 = _5637 | f_spec_we;
    assign _5639 = f_sweeping & _5638;
    assign _5644 = _5639 ? _2269 : _5642;
    assign _3560 = ~ f_sweeping;
    assign _5628 = f_entry_now ? _2583 : _1222;
    assign _5624 = _4237 ? _2582 : _1222;
    assign _2498 = 2'b11;
    assign _5615 = f_policy == _2498;
    assign _5617 = _5615 ? _3402 : _1222;
    assign _5614 = f_policy == _2583;
    assign _5619 = _5614 ? _2582 : _5617;
    assign _5613 = f_policy == _3402;
    assign _5621 = _5613 ? _3402 : _5619;
    assign _5622 = f_viol_now ? _5621 : _1222;
    assign _2111 = f_chgmask3 & f_multi_eff;
    assign _2113 = _2111 == _431;
    assign _2104 = _2061 == _2535;
    assign _2099 = 16'b0000000000000000;
    assign _2100 = _2061 == _2099;
    assign _2101 = _2100 & _2081;
    assign _2098 = _1997 == _2057;
    assign _2102 = _2098 | _2101;
    assign _2105 = _1996 ? _2104 : _2102;
    assign _2095 = _1641[3:0];
    assign _2097 = _2095 == _2521;
    assign _2106 = _2097 | _2105;
    assign _2093 = _2061 == _2535;
    assign _2089 = _2061 == _2099;
    assign _2090 = _2089 & _2081;
    assign _2087 = _1997 == _2057;
    assign _2091 = _2087 | _2090;
    assign _2094 = _1996 ? _2093 : _2091;
    assign _2085 = _2048 == _2535;
    assign _2080 = { _2553,
                     f_adjage3 };
    assign _2081 = _1994 < _2080;
    assign _2075 = _2048 == _2099;
    assign _2082 = _2075 & _2081;
    assign _2073 = _1997 == _2045;
    assign _2083 = _2073 | _2082;
    assign _2086 = _1996 ? _2085 : _2083;
    assign _2072 = _1683[104:103];
    always @* begin
        case (_2072)
        0:
            _2107 <= vdd;
        1:
            _2107 <= _2086;
        2:
            _2107 <= _2094;
        default:
            _2107 <= _2106;
        endcase
    end
    assign _2071 = ~ _1614;
    assign _2108 = _2071 | _2107;
    assign _2068 = _1683[62:62];
    assign _2066 = _1683[61:58];
    always @* begin
        case (_2066)
        0:
            _2067 <= vdd;
        1:
            _2067 <= _1577;
        2:
            _2067 <= _1581;
        3:
            _2067 <= _1585;
        4:
            _2067 <= _1587;
        5:
            _2067 <= _1072;
        6:
            _2067 <= f_flag6;
        7:
            _2067 <= _1605;
        8:
            _2067 <= _496;
        9:
            _2067 <= _983;
        10:
            _2067 <= _986;
        11:
            _2067 <= _989;
        12:
            _2067 <= _755;
        13:
            _2067 <= _973;
        14:
            _2067 <= _976;
        default:
            _2067 <= _979;
        endcase
    end
    assign _2069 = _2067 ^ _2068;
    assign _2061 = _1683[57:42];
    assign _2063 = _2061 == _2535;
    assign _2056 = 17'b00000000000000000;
    assign _2052 = _1998[57:42];
    assign _2053 = { gnd,
                     _2052 };
    assign _2054 = _2053 + _2041;
    always @(posedge _397) begin
        if (_395)
            _2057 <= _2056;
        else
            _2057 <= _2054;
    end
    assign _2058 = _2057 < _1997;
    assign _2059 = ~ _2058;
    assign _2048 = _1683[41:26];
    assign _2050 = _2048 == _2099;
    assign _2001 = 14'b00000000000000;
    assign _2041 = { _2001,
                     _2040 };
    assign _1999 = _1998[41:26];
    assign _2000 = { gnd,
                     _1999 };
    assign _2042 = _2000 + _2041;
    always @(posedge _397) begin
        if (_395)
            _2045 <= _2056;
        else
            _2045 <= _2042;
    end
    assign _1997 = { gnd,
                     _1994 };
    assign _2046 = _1997 < _2045;
    assign _2047 = ~ _2046;
    assign _2051 = _2047 | _2050;
    assign _2060 = _2051 & _2059;
    assign _1993 = _1683[25:24];
    always @* begin
        case (_1993)
        0:
            _1994 <= f_clk0;
        1:
            _1994 <= _1281;
        2:
            _1994 <= _1284;
        default:
            _1994 <= _1284;
        endcase
    end
    assign _1996 = _1994 == _2535;
    assign _2064 = _1996 ? _2063 : _2060;
    assign _1987 = f_changed_all & f_chgmask3;
    assign _1989 = _1987 == _431;
    assign _1990 = ~ _1989;
    assign _1986 = f_chgmask3 == _431;
    assign _1991 = _1986 | _1990;
    assign _1980 = _1683[7:0];
    assign _1978 = _1683[15:8];
    assign _1979 = _1250 ^ _1978;
    assign _1981 = _1979 & _1980;
    assign _1983 = _1981 == _431;
    assign _1984 = f_valid3 & _1983;
    assign _1992 = _1984 & _1991;
    assign _2065 = _1992 & _2064;
    assign _2070 = _2065 & _2069;
    assign _2109 = _2070 & _2108;
    assign _2110 = f_in_eval & _2109;
    assign _2114 = _2110 & _2113;
    assign f_fire3 = _2114 & _1698;
    assign _1663 = f_chgmask0 & f_multi_eff;
    assign _1665 = _1663 == _431;
    assign _1651 = _1567 == _2535;
    assign _1647 = _1567 == _2099;
    assign _1648 = _1647 & _1625;
    assign _1645 = _1288 == _1563;
    assign _1649 = _1645 | _1648;
    assign _1652 = _1287 ? _1651 : _1649;
    assign _1642 = _1641[3:0];
    assign _1644 = _1642 == _2521;
    assign _1653 = _1644 | _1652;
    assign _1637 = _1567 == _2535;
    assign _1633 = _1567 == _2099;
    assign _1634 = _1633 & _1625;
    assign _1631 = _1288 == _1563;
    assign _1635 = _1631 | _1634;
    assign _1638 = _1287 ? _1637 : _1635;
    assign _1629 = _1554 == _2535;
    assign _1624 = { _2553,
                     f_adjage0 };
    assign _1625 = _1285 < _1624;
    assign _1619 = _1554 == _2099;
    assign _1626 = _1619 & _1625;
    assign _1617 = _1288 == _1551;
    assign _1627 = _1617 | _1626;
    assign _1630 = _1287 ? _1629 : _1627;
    assign _1616 = _1246[104:103];
    always @* begin
        case (_1616)
        0:
            _1654 <= vdd;
        1:
            _1654 <= _1630;
        2:
            _1654 <= _1638;
        default:
            _1654 <= _1653;
        endcase
    end
    assign _1615 = ~ _1614;
    assign _1655 = _1615 | _1654;
    assign _1607 = _1246[62:62];
    assign _1572 = _1246[61:58];
    always @* begin
        case (_1572)
        0:
            _1606 <= vdd;
        1:
            _1606 <= _1577;
        2:
            _1606 <= _1581;
        3:
            _1606 <= _1585;
        4:
            _1606 <= _1587;
        5:
            _1606 <= _1072;
        6:
            _1606 <= f_flag6;
        7:
            _1606 <= _1605;
        8:
            _1606 <= _496;
        9:
            _1606 <= _983;
        10:
            _1606 <= _986;
        11:
            _1606 <= _989;
        12:
            _1606 <= _755;
        13:
            _1606 <= _973;
        14:
            _1606 <= _976;
        default:
            _1606 <= _979;
        endcase
    end
    assign _1608 = _1606 ^ _1607;
    assign _1567 = _1246[57:42];
    assign _1569 = _1567 == _2535;
    assign _1558 = _1306[57:42];
    assign _1559 = { gnd,
                     _1558 };
    assign _1560 = _1559 + _1547;
    always @(posedge _397) begin
        if (_395)
            _1563 <= _2056;
        else
            _1563 <= _1560;
    end
    assign _1564 = _1563 < _1288;
    assign _1565 = ~ _1564;
    assign _1554 = _1246[41:26];
    assign _1556 = _1554 == _2099;
    assign _1547 = { _2001,
                     _1546 };
    assign _1307 = _1306[41:26];
    assign _1308 = { gnd,
                     _1307 };
    assign _1548 = _1308 + _1547;
    always @(posedge _397) begin
        if (_395)
            _1551 <= _2056;
        else
            _1551 <= _1548;
    end
    assign _1288 = { gnd,
                     _1285 };
    assign _1552 = _1288 < _1551;
    assign _1553 = ~ _1552;
    assign _1557 = _1553 | _1556;
    assign _1566 = _1557 & _1565;
    assign _1275 = _1246[25:24];
    always @* begin
        case (_1275)
        0:
            _1285 <= f_clk0;
        1:
            _1285 <= _1281;
        2:
            _1285 <= _1284;
        default:
            _1285 <= _1284;
        endcase
    end
    assign _1287 = _1285 == _2535;
    assign _1570 = _1287 ? _1569 : _1566;
    assign _1269 = f_changed_all & f_chgmask0;
    assign _1271 = _1269 == _431;
    assign _1272 = ~ _1271;
    assign _1260 = f_chgmask0 == _431;
    assign _1273 = _1260 | _1272;
    assign _1253 = _1246[7:0];
    assign _1251 = _1246[15:8];
    assign _1252 = _1250 ^ _1251;
    assign _1254 = _1252 & _1253;
    assign _1256 = _1254 == _431;
    assign _1234 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    assign _5598 = f_beat + _709;
    assign _5594 = _4237 ? _668 : f_beat;
    assign _5589 = f_policy == _2583;
    assign _5591 = _5589 ? _668 : f_beat;
    assign _2489 = f_changed_all & f_watch;
    assign _2491 = _2489 == _431;
    assign _2492 = ~ _2491;
    assign _2487 = ~ _2116;
    assign _2488 = f_in_eval & _2487;
    assign f_unexp_now = _2488 & _2492;
    assign _3681 = ~ f_amb_now;
    assign _3682 = _2486 & _3681;
    assign _3684 = _3682 ? _2271 : _3680;
    assign _3685 = _2116 ? _3680 : _3684;
    assign _3680 = f_act_en ? _2269 : _2484;
    assign _3678 = _1222 == _2583;
    assign _3686 = _3678 ? _3685 : _3680;
    assign _124 = _3686;
    always @(posedge _397) begin
        if (_395)
            _2484 <= _2269;
        else
            _2484 <= _124;
    end
    assign _2485 = ~ _2484;
    assign _5583 = { _2553,
                     _4128 };
    assign _5579 = 16'b0000000000000001;
    assign _5580 = f_clk0 + _5579;
    assign _5576 = f_clk0 == _2535;
    assign _5577 = ~ _5576;
    assign _5578 = f_tick & _5577;
    assign _5581 = _5578 ? _5580 : f_clk0;
    assign _4114 = _1328[26:24];
    assign _4112 = _1683[93:91];
    assign _4111 = _1677[93:91];
    assign _4110 = _1671[93:91];
    assign _4109 = _1246[93:91];
    assign _1972 = f_chgmask2 & f_multi_eff;
    assign _1974 = _1972 == _431;
    assign _1965 = _1922 == _2535;
    assign _1961 = _1922 == _2099;
    assign _1962 = _1961 & _1942;
    assign _1959 = _1858 == _1918;
    assign _1963 = _1959 | _1962;
    assign _1966 = _1857 ? _1965 : _1963;
    assign _1956 = _1641[3:0];
    assign _1958 = _1956 == _2521;
    assign _1967 = _1958 | _1966;
    assign _1954 = _1922 == _2535;
    assign _1950 = _1922 == _2099;
    assign _1951 = _1950 & _1942;
    assign _1948 = _1858 == _1918;
    assign _1952 = _1948 | _1951;
    assign _1955 = _1857 ? _1954 : _1952;
    assign _1946 = _1909 == _2535;
    assign _1941 = { _2553,
                     f_adjage2 };
    assign _1942 = _1855 < _1941;
    assign _1936 = _1909 == _2099;
    assign _1943 = _1936 & _1942;
    assign _1934 = _1858 == _1906;
    assign _1944 = _1934 | _1943;
    assign _1947 = _1857 ? _1946 : _1944;
    assign _1933 = _1677[104:103];
    always @* begin
        case (_1933)
        0:
            _1968 <= vdd;
        1:
            _1968 <= _1947;
        2:
            _1968 <= _1955;
        default:
            _1968 <= _1967;
        endcase
    end
    assign _1932 = ~ _1614;
    assign _1969 = _1932 | _1968;
    assign _1929 = _1677[62:62];
    assign _1927 = _1677[61:58];
    always @* begin
        case (_1927)
        0:
            _1928 <= vdd;
        1:
            _1928 <= _1577;
        2:
            _1928 <= _1581;
        3:
            _1928 <= _1585;
        4:
            _1928 <= _1587;
        5:
            _1928 <= _1072;
        6:
            _1928 <= f_flag6;
        7:
            _1928 <= _1605;
        8:
            _1928 <= _496;
        9:
            _1928 <= _983;
        10:
            _1928 <= _986;
        11:
            _1928 <= _989;
        12:
            _1928 <= _755;
        13:
            _1928 <= _973;
        14:
            _1928 <= _976;
        default:
            _1928 <= _979;
        endcase
    end
    assign _1930 = _1928 ^ _1929;
    assign _1922 = _1677[57:42];
    assign _1924 = _1922 == _2535;
    assign _1913 = _1859[57:42];
    assign _1914 = { gnd,
                     _1913 };
    assign _1915 = _1914 + _1902;
    always @(posedge _397) begin
        if (_395)
            _1918 <= _2056;
        else
            _1918 <= _1915;
    end
    assign _1919 = _1918 < _1858;
    assign _1920 = ~ _1919;
    assign _1909 = _1677[41:26];
    assign _1911 = _1909 == _2099;
    assign _1902 = { _2001,
                     _1901 };
    assign _1860 = _1859[41:26];
    assign _1861 = { gnd,
                     _1860 };
    assign _1903 = _1861 + _1902;
    always @(posedge _397) begin
        if (_395)
            _1906 <= _2056;
        else
            _1906 <= _1903;
    end
    assign _1858 = { gnd,
                     _1855 };
    assign _1907 = _1858 < _1906;
    assign _1908 = ~ _1907;
    assign _1912 = _1908 | _1911;
    assign _1921 = _1912 & _1920;
    assign _1854 = _1677[25:24];
    always @* begin
        case (_1854)
        0:
            _1855 <= f_clk0;
        1:
            _1855 <= _1281;
        2:
            _1855 <= _1284;
        default:
            _1855 <= _1284;
        endcase
    end
    assign _1857 = _1855 == _2535;
    assign _1925 = _1857 ? _1924 : _1921;
    assign _1848 = f_changed_all & f_chgmask2;
    assign _1850 = _1848 == _431;
    assign _1851 = ~ _1850;
    assign _1847 = f_chgmask2 == _431;
    assign _1852 = _1847 | _1851;
    assign _1841 = _1677[7:0];
    assign _1839 = _1677[15:8];
    assign _1840 = _1250 ^ _1839;
    assign _1842 = _1840 & _1841;
    assign _1844 = _1842 == _431;
    assign _1845 = f_valid2 & _1844;
    assign _1853 = _1845 & _1852;
    assign _1926 = _1853 & _1925;
    assign _1931 = _1926 & _1930;
    assign _1970 = _1931 & _1969;
    assign _1971 = f_in_eval & _1970;
    assign _1975 = _1971 & _1974;
    assign f_fire2 = _1975 & _1698;
    assign _2120 = f_fire2 ? _2583 : _2498;
    assign _1697 = f_policy == _2582;
    assign f_chgmask3 = _1683[23:16];
    assign f_valid3 = _1683[111:111];
    assign _1687 = f_valid3 ? f_chgmask3 : _431;
    assign f_chgmask2 = _1677[23:16];
    assign f_valid2 = _1677[111:111];
    assign _1681 = f_valid2 ? f_chgmask2 : _431;
    assign _1675 = f_valid1 ? f_chgmask1 : _431;
    assign f_chgmask0 = _1246[23:16];
    assign _1669 = f_valid0 ? f_chgmask0 : _431;
    assign f_watch = _1328[57:50];
    assign _1670 = f_watch | _1669;
    assign _1676 = _1670 | _1675;
    assign _1682 = _1676 | _1681;
    assign f_relevant = _1682 | _1687;
    assign _1689 = f_multi_eff & f_relevant;
    assign _1691 = _1689 == _431;
    assign _1692 = ~ _1691;
    assign f_amb_now = f_in_eval & _1692;
    assign _1694 = ~ f_amb_now;
    assign _1698 = _1694 | _1697;
    assign _1661 = f_changed & f_chg_now;
    assign _3691 = f_changed & f_chg_now;
    assign _3692 = _1660 | _3691;
    assign _3688 = _1222 == _2583;
    assign _3690 = _3688 ? _431 : _1660;
    assign _3687 = _1222 == _2582;
    assign _3693 = _3687 ? _3692 : _3690;
    assign _3695 = _2364 ? _431 : _3693;
    assign _125 = _3695;
    always @(posedge _397) begin
        if (_395)
            _1660 <= _431;
        else
            _1660 <= _125;
    end
    assign f_multi_eff = _1660 | _1661;
    assign _1833 = f_chgmask1 & f_multi_eff;
    assign _1835 = _1833 == _431;
    assign _1826 = _1783 == _2535;
    assign _1822 = _1783 == _2099;
    assign _1823 = _1822 & _1803;
    assign _1820 = _1719 == _1779;
    assign _1824 = _1820 | _1823;
    assign _1827 = _1718 ? _1826 : _1824;
    assign _1640 = 16'b1010110011100001;
    assign _3700 = _1641[10:10];
    assign _3699 = _1641[12:12];
    assign _3701 = _3699 ^ _3700;
    assign _3698 = _1641[13:13];
    assign _3702 = _3698 ^ _3701;
    assign _3697 = _1641[15:15];
    assign _3703 = _3697 ^ _3702;
    assign _3696 = _1641[14:0];
    assign _3704 = { _3696,
                     _3703 };
    assign _126 = _3704;
    always @(posedge _397) begin
        if (_395)
            _1641 <= _1640;
        else
            _1641 <= _126;
    end
    assign _1817 = _1641[3:0];
    assign _1819 = _1817 == _2521;
    assign _1828 = _1819 | _1827;
    assign _1815 = _1783 == _2535;
    assign _1811 = _1783 == _2099;
    assign _1812 = _1811 & _1803;
    assign _1809 = _1719 == _1779;
    assign _1813 = _1809 | _1812;
    assign _1816 = _1718 ? _1815 : _1813;
    assign _1807 = _1770 == _2535;
    assign _1802 = { _2553,
                     f_adjage1 };
    assign _1803 = _1716 < _1802;
    assign _1797 = _1770 == _2099;
    assign _1804 = _1797 & _1803;
    assign _1795 = _1719 == _1767;
    assign _1805 = _1795 | _1804;
    assign _1808 = _1718 ? _1807 : _1805;
    assign _1794 = _1671[104:103];
    always @* begin
        case (_1794)
        0:
            _1829 <= vdd;
        1:
            _1829 <= _1808;
        2:
            _1829 <= _1816;
        default:
            _1829 <= _1828;
        endcase
    end
    assign _128 = host_role;
    assign _3705 = _2364 ? _128 : _1612;
    assign _129 = _3705;
    always @(posedge _397) begin
        if (_395)
            _1612 <= _3402;
        else
            _1612 <= _129;
    end
    assign _1614 = _1612 == _2583;
    assign _1793 = ~ _1614;
    assign _1830 = _1793 | _1829;
    assign _1790 = _1671[62:62];
    assign _3709 = _963 ? _2271 : _3707;
    assign _3707 = _921 ? _2271 : _979;
    assign _3710 = _906 ? _3709 : _3707;
    assign _3712 = _720 ? _2269 : _3710;
    assign _3714 = _718 ? _2269 : _3712;
    assign _130 = _3714;
    always @(posedge _397) begin
        if (_395)
            _979 <= _2269;
        else
            _979 <= _130;
    end
    assign _3721 = _3720 ^ _135;
    assign _3722 = _3721 & _133;
    assign _3724 = _3722 == _2099;
    assign _3715 = ~ _289;
    assign _3725 = _3715 & _3724;
    assign _3727 = _3725 ? _2271 : _976;
    assign _3728 = _1105 ? _3727 : _976;
    assign _3729 = _963 ? _976 : _3728;
    assign _3730 = _906 ? _3729 : _976;
    assign _3732 = _720 ? _2269 : _3730;
    assign _3734 = _718 ? _2269 : _3732;
    assign _131 = _3734;
    always @(posedge _397) begin
        if (_395)
            _976 <= _2269;
        else
            _976 <= _131;
    end
    assign _133 = host_lane1_sync_mask;
    assign _135 = host_lane1_sync;
    assign _3772 = g_crc[31:16];
    assign _3773 = _3772 ^ _135;
    assign _3774 = _3773 & _133;
    assign _3776 = _3774 == _2099;
    assign _3747 = _954 == _3746;
    assign _3748 = ~ _3747;
    assign _3750 = _3741 ? _3749 : g_crc_bad;
    assign _3751 = _1105 ? _3750 : g_crc_bad;
    assign _3752 = _963 ? g_crc_bad : _3751;
    assign _3753 = _906 ? _3752 : g_crc_bad;
    assign _3755 = _720 ? _2269 : _3753;
    assign _136 = _3755;
    always @(posedge _397) begin
        if (_395)
            g_crc_bad <= _2269;
        else
            g_crc_bad <= _136;
    end
    assign _3749 = g_crc_bad | _3748;
    assign _3766 = ~ _3749;
    assign _3764 = 6'b000001;
    assign _3765 = g_left == _3764;
    assign _3767 = _3765 ? _3766 : _973;
    assign _3768 = _3741 ? _3767 : _973;
    assign _3769 = _1105 ? _3768 : _973;
    assign _3770 = _963 ? _973 : _3769;
    assign _3771 = _906 ? _3770 : _973;
    assign _3759 = ~ _718;
    assign _3757 = ~ _720;
    assign _3756 = _1135 & _289;
    assign _3758 = _3756 & _3757;
    assign _3760 = _3758 & _3759;
    assign _137 = _3760;
    always @(posedge _397) begin
        if (_395)
            g_resid_chk <= _2269;
        else
            g_resid_chk <= _137;
    end
    assign _3777 = g_resid_chk ? _3776 : _3771;
    assign _3779 = _720 ? _2269 : _3777;
    assign _3781 = _718 ? _2269 : _3779;
    assign _138 = _3781;
    always @(posedge _397) begin
        if (_395)
            _973 <= _2269;
        else
            _973 <= _138;
    end
    assign _3785 = _708 ? _2271 : _3783;
    assign _3783 = _666 ? _2271 : _989;
    assign _3786 = _651 ? _3785 : _3783;
    assign _3788 = _458 ? _2269 : _3786;
    assign _3790 = _456 ? _2269 : _3788;
    assign _139 = _3790;
    always @(posedge _397) begin
        if (_395)
            _989 <= _2269;
        else
            _989 <= _139;
    end
    assign _3797 = _3796 ^ _144;
    assign _3798 = _3797 & _142;
    assign _3800 = _3798 == _2099;
    assign _3791 = ~ _345;
    assign _3801 = _3791 & _3800;
    assign _3803 = _3801 ? _2271 : _986;
    assign _3804 = _992 ? _3803 : _986;
    assign _3805 = _708 ? _986 : _3804;
    assign _3806 = _651 ? _3805 : _986;
    assign _3808 = _458 ? _2269 : _3806;
    assign _3810 = _456 ? _2269 : _3808;
    assign _140 = _3810;
    always @(posedge _397) begin
        if (_395)
            _986 <= _2269;
        else
            _986 <= _140;
    end
    assign _142 = host_lane0_sync_mask;
    assign _144 = host_lane0_sync;
    assign _3848 = g_crc_0[31:16];
    assign _3849 = _3848 ^ _144;
    assign _3850 = _3849 & _142;
    assign _3852 = _3850 == _2099;
    assign _3823 = _699 == _3822;
    assign _3824 = ~ _3823;
    assign _3826 = _3817 ? _3825 : g_crc_bad_0;
    assign _3827 = _992 ? _3826 : g_crc_bad_0;
    assign _3828 = _708 ? g_crc_bad_0 : _3827;
    assign _3829 = _651 ? _3828 : g_crc_bad_0;
    assign _3831 = _458 ? _2269 : _3829;
    assign _145 = _3831;
    always @(posedge _397) begin
        if (_395)
            g_crc_bad_0 <= _2269;
        else
            g_crc_bad_0 <= _145;
    end
    assign _3825 = g_crc_bad_0 | _3824;
    assign _3842 = ~ _3825;
    assign _3841 = g_left_0 == _3764;
    assign _3843 = _3841 ? _3842 : _983;
    assign _3844 = _3817 ? _3843 : _983;
    assign _3845 = _992 ? _3844 : _983;
    assign _3846 = _708 ? _983 : _3845;
    assign _3847 = _651 ? _3846 : _983;
    assign _3835 = ~ _456;
    assign _3833 = ~ _458;
    assign _3832 = _1022 & _345;
    assign _3834 = _3832 & _3833;
    assign _3836 = _3834 & _3835;
    assign _146 = _3836;
    always @(posedge _397) begin
        if (_395)
            g_resid_chk_0 <= _2269;
        else
            g_resid_chk_0 <= _146;
    end
    assign _3853 = g_resid_chk_0 ? _3852 : _3847;
    assign _3855 = _458 ? _2269 : _3853;
    assign _3857 = _456 ? _2269 : _3855;
    assign _147 = _3857;
    always @(posedge _397) begin
        if (_395)
            _983 <= _2269;
        else
            _983 <= _147;
    end
    assign _149 = host_match_addr;
    assign _1604 = _149[6:0];
    assign _1603 = f_rx_sr[7:1];
    assign _1605 = _1603 == _1604;
    assign _1601 = f_rx_sr[7:7];
    assign _1599 = f_rx_sr[6:6];
    assign _1597 = f_rx_sr[5:5];
    assign _1595 = f_rx_sr[4:4];
    assign _1593 = f_rx_sr[3:3];
    assign _1591 = f_rx_sr[2:2];
    assign _1589 = f_rx_sr[1:1];
    assign _1588 = f_rx_sr[0:0];
    assign _1590 = _1588 ^ _1589;
    assign _1592 = _1590 ^ _1591;
    assign _1594 = _1592 ^ _1593;
    assign _1596 = _1594 ^ _1595;
    assign _1598 = _1596 ^ _1597;
    assign _1600 = _1598 ^ _1599;
    assign f_flag6 = _1600 ^ _1601;
    assign _1071 = 6'b100000;
    assign _3874 = 6'b000000;
    assign _3870 = _153 + _3764;
    assign _3868 = _153 - _3764;
    assign _3871 = _3191 ? _3870 : _3868;
    assign _3189 = _153 == _3874;
    assign _3198 = ~ _3189;
    assign _151 = host_rx_pop;
    assign _3199 = _151 & _3198;
    assign _3190 = ~ _1072;
    assign _3864 = ~ _3863;
    assign _3860 = _1219 | f_eng_push;
    assign _3858 = _1104 | _1183;
    assign _3859 = _1070 | _3858;
    assign _3861 = _3859 | _3860;
    assign _3865 = _3861 & _3864;
    assign f_rx_push = _3865;
    assign _3191 = f_rx_push & _3190;
    assign _3866 = _3191 ^ _3199;
    assign _3872 = _3866 ? _3871 : _153;
    always @(posedge _397) begin
        if (_395)
            _3875 <= _3874;
        else
            _3875 <= _3872;
    end
    assign _153 = _3875;
    assign _1072 = _153 == _1071;
    assign _1585 = f_rx_sr[0:0];
    assign _4092 = _1580[7:1];
    assign _4093 = { vdd,
                     _4092 };
    assign _4090 = _4082[7:7];
    assign _4089 = _4082[6:6];
    assign _4088 = _4082[5:5];
    assign _4087 = _4082[4:4];
    assign _4086 = _4082[3:3];
    assign _4085 = _4082[2:2];
    assign _4084 = _4082[1:1];
    assign _4083 = _4082[0:0];
    assign _4091 = { _4083,
                     _4084,
                     _4085,
                     _4086,
                     _4087,
                     _4088,
                     _4089,
                     _4090 };
    assign _4082 = _1587 ? _1093 : _4080;
    always @* begin
        case (_2227)
        0:
            _4094 <= _1580;
        1:
            _4094 <= _4082;
        2:
            _4094 <= _4091;
        default:
            _4094 <= _4093;
        endcase
    end
    assign _4095 = f_act_en ? _4094 : _1580;
    assign _154 = _4095;
    always @(posedge _397) begin
        if (_395)
            _1580 <= _431;
        else
            _1580 <= _154;
    end
    assign _1581 = _1580[0:0];
    assign _4106 = 8'b00001000;
    assign _4105 = 8'b00000111;
    assign _4104 = _1575 - _1097;
    assign _4101 = _1328[30:29];
    assign _4099 = _1683[99:98];
    assign _4098 = _1677[99:98];
    assign _4097 = _1671[99:98];
    assign _4096 = _1246[99:98];
    always @* begin
        case (f_winner)
        0:
            _4100 <= _4096;
        1:
            _4100 <= _4097;
        2:
            _4100 <= _4098;
        default:
            _4100 <= _4099;
        endcase
    end
    assign _4102 = f_entry_now ? _4101 : _4100;
    always @* begin
        case (_4102)
        0:
            _4107 <= _1575;
        1:
            _4107 <= _4104;
        2:
            _4107 <= _4105;
        default:
            _4107 <= _4106;
        endcase
    end
    assign _4108 = f_act_en ? _4107 : _1575;
    assign _155 = _4108;
    always @(posedge _397) begin
        if (_395)
            _1575 <= _431;
        else
            _1575 <= _155;
    end
    assign _1577 = _1575 == _431;
    assign _1788 = _1671[61:58];
    always @* begin
        case (_1788)
        0:
            _1789 <= vdd;
        1:
            _1789 <= _1577;
        2:
            _1789 <= _1581;
        3:
            _1789 <= _1585;
        4:
            _1789 <= _1587;
        5:
            _1789 <= _1072;
        6:
            _1789 <= f_flag6;
        7:
            _1789 <= _1605;
        8:
            _1789 <= _496;
        9:
            _1789 <= _983;
        10:
            _1789 <= _986;
        11:
            _1789 <= _989;
        12:
            _1789 <= _755;
        13:
            _1789 <= _973;
        14:
            _1789 <= _976;
        default:
            _1789 <= _979;
        endcase
    end
    assign _1791 = _1789 ^ _1790;
    assign _1783 = _1671[57:42];
    assign _1785 = _1783 == _2535;
    assign _1774 = _1720[57:42];
    assign _1775 = { gnd,
                     _1774 };
    assign _1776 = _1775 + _1763;
    always @(posedge _397) begin
        if (_395)
            _1779 <= _2056;
        else
            _1779 <= _1776;
    end
    assign _1780 = _1779 < _1719;
    assign _1781 = ~ _1780;
    assign _1770 = _1671[41:26];
    assign _1772 = _1770 == _2099;
    assign _1763 = { _2001,
                     _1762 };
    assign _1721 = _1720[41:26];
    assign _1722 = { gnd,
                     _1721 };
    assign _1764 = _1722 + _1763;
    always @(posedge _397) begin
        if (_395)
            _1767 <= _2056;
        else
            _1767 <= _1764;
    end
    assign _1719 = { gnd,
                     _1716 };
    assign _1768 = _1719 < _1767;
    assign _1769 = ~ _1768;
    assign _1773 = _1769 | _1772;
    assign _1782 = _1773 & _1781;
    assign _4129 = { _2553,
                     _4128 };
    assign _4123 = _1284 + _5579;
    assign _4119 = _1284 == _2535;
    assign _4120 = ~ _4119;
    assign _4121 = f_tick & _4120;
    assign _4124 = _4121 ? _4123 : _1284;
    assign _4116 = f_a_rst[2:2];
    assign _4117 = f_act_en & _4116;
    assign _4130 = _4117 ? _4129 : _4124;
    assign _4132 = _2364 ? _2099 : _4130;
    assign _156 = _4132;
    always @(posedge _397) begin
        if (_395)
            _1284 <= _2099;
        else
            _1284 <= _156;
    end
    assign _2032 = _2002[0:0];
    assign _2034 = _2032 ? _1539 : _668;
    assign _2029 = _2002[1:1];
    assign _2031 = _2029 ? _1513 : _668;
    assign _2035 = _2031 < _2034;
    assign _2036 = _2035 ? _2034 : _2031;
    assign _2024 = _2002[2:2];
    assign _2026 = _2024 ? _1485 : _668;
    assign _2021 = _2002[3:3];
    assign _2023 = _2021 ? _1459 : _668;
    assign _2027 = _2023 < _2026;
    assign _2028 = _2027 ? _2026 : _2023;
    assign _2037 = _2028 < _2036;
    assign _2038 = _2037 ? _2036 : _2028;
    assign _2014 = _2002[4:4];
    assign _2016 = _2014 ? _1429 : _668;
    assign _2011 = _2002[5:5];
    assign _2013 = _2011 ? _1403 : _668;
    assign _2017 = _2013 < _2016;
    assign _2018 = _2017 ? _2016 : _2013;
    assign _2006 = _2002[6:6];
    assign _2008 = _2006 ? _1375 : _668;
    assign _1998 = _1305[511:400];
    assign _2002 = _1998[23:16];
    assign _2003 = _2002[7:7];
    assign _2005 = _2003 ? _1349 : _668;
    assign _2009 = _2005 < _2008;
    assign _2010 = _2009 ? _2008 : _2005;
    assign _2019 = _2010 < _2018;
    assign _2020 = _2019 ? _2018 : _2010;
    assign _2039 = _2020 < _2038;
    assign _2040 = _2039 ? _2038 : _2020;
    always @(posedge _397) begin
        if (_395)
            f_adjage3 <= _668;
        else
            f_adjage3 <= _2040;
    end
    assign _1893 = _1863[0:0];
    assign _1895 = _1893 ? _1539 : _668;
    assign _1890 = _1863[1:1];
    assign _1892 = _1890 ? _1513 : _668;
    assign _1896 = _1892 < _1895;
    assign _1897 = _1896 ? _1895 : _1892;
    assign _1885 = _1863[2:2];
    assign _1887 = _1885 ? _1485 : _668;
    assign _1882 = _1863[3:3];
    assign _1884 = _1882 ? _1459 : _668;
    assign _1888 = _1884 < _1887;
    assign _1889 = _1888 ? _1887 : _1884;
    assign _1898 = _1889 < _1897;
    assign _1899 = _1898 ? _1897 : _1889;
    assign _1875 = _1863[4:4];
    assign _1877 = _1875 ? _1429 : _668;
    assign _1872 = _1863[5:5];
    assign _1874 = _1872 ? _1403 : _668;
    assign _1878 = _1874 < _1877;
    assign _1879 = _1878 ? _1877 : _1874;
    assign _1867 = _1863[6:6];
    assign _1869 = _1867 ? _1375 : _668;
    assign _1859 = _1305[399:288];
    assign _1863 = _1859[23:16];
    assign _1864 = _1863[7:7];
    assign _1866 = _1864 ? _1349 : _668;
    assign _1870 = _1866 < _1869;
    assign _1871 = _1870 ? _1869 : _1866;
    assign _1880 = _1871 < _1879;
    assign _1881 = _1880 ? _1879 : _1871;
    assign _1900 = _1881 < _1899;
    assign _1901 = _1900 ? _1899 : _1881;
    always @(posedge _397) begin
        if (_395)
            f_adjage2 <= _668;
        else
            f_adjage2 <= _1901;
    end
    assign _1754 = _1724[0:0];
    assign _1756 = _1754 ? _1539 : _668;
    assign _1751 = _1724[1:1];
    assign _1753 = _1751 ? _1513 : _668;
    assign _1757 = _1753 < _1756;
    assign _1758 = _1757 ? _1756 : _1753;
    assign _1746 = _1724[2:2];
    assign _1748 = _1746 ? _1485 : _668;
    assign _1743 = _1724[3:3];
    assign _1745 = _1743 ? _1459 : _668;
    assign _1749 = _1745 < _1748;
    assign _1750 = _1749 ? _1748 : _1745;
    assign _1759 = _1750 < _1758;
    assign _1760 = _1759 ? _1758 : _1750;
    assign _1736 = _1724[4:4];
    assign _1738 = _1736 ? _1429 : _668;
    assign _1733 = _1724[5:5];
    assign _1735 = _1733 ? _1403 : _668;
    assign _1739 = _1735 < _1738;
    assign _1740 = _1739 ? _1738 : _1735;
    assign _1728 = _1724[6:6];
    assign _1730 = _1728 ? _1375 : _668;
    assign _1720 = _1305[287:176];
    assign _1724 = _1720[23:16];
    assign _1725 = _1724[7:7];
    assign _1727 = _1725 ? _1349 : _668;
    assign _1731 = _1727 < _1730;
    assign _1732 = _1731 ? _1730 : _1727;
    assign _1741 = _1732 < _1740;
    assign _1742 = _1741 ? _1740 : _1732;
    assign _1761 = _1742 < _1760;
    assign _1762 = _1761 ? _1760 : _1742;
    always @(posedge _397) begin
        if (_395)
            f_adjage1 <= _668;
        else
            f_adjage1 <= _1762;
    end
    assign _1537 = { _3402,
                     f_tick };
    assign _1534 = f_tage0 + _709;
    assign _4134 = _1222 == _2583;
    assign _4136 = _4134 ? _668 : f_tage0;
    assign _4133 = _1222 == _2582;
    assign _4137 = _4133 ? _1538 : _4136;
    assign _157 = _4137;
    always @(posedge _397) begin
        if (_395)
            f_tage0 <= _668;
        else
            f_tage0 <= _157;
    end
    assign _1529 = f_tage0 == _2331;
    assign _1530 = ~ _1529;
    assign _1524 = f_changed[0:0];
    assign _1531 = _1524 & _1530;
    assign _1532 = _1531 & f_tick;
    assign _1535 = _1532 ? _1534 : f_tage0;
    assign _1521 = f_changed[0:0];
    assign _1522 = ~ _1521;
    assign _1520 = f_chg_now[0:0];
    assign _1523 = _1520 & _1522;
    assign _1538 = _1523 ? _1537 : _1535;
    assign _1517 = f_changed_all[0:0];
    assign _1518 = f_in_fetch & _1517;
    assign _1539 = _1518 ? _1538 : _668;
    assign _1515 = _1310[0:0];
    assign _1540 = _1515 ? _1539 : _668;
    assign _1511 = { _3402,
                     f_tick };
    assign _1508 = f_tage1 + _709;
    assign _4139 = _1222 == _2583;
    assign _4141 = _4139 ? _668 : f_tage1;
    assign _4138 = _1222 == _2582;
    assign _4142 = _4138 ? _1512 : _4141;
    assign _158 = _4142;
    always @(posedge _397) begin
        if (_395)
            f_tage1 <= _668;
        else
            f_tage1 <= _158;
    end
    assign _1503 = f_tage1 == _2331;
    assign _1504 = ~ _1503;
    assign _1498 = f_changed[1:1];
    assign _1505 = _1498 & _1504;
    assign _1506 = _1505 & f_tick;
    assign _1509 = _1506 ? _1508 : f_tage1;
    assign _1495 = f_changed[1:1];
    assign _1496 = ~ _1495;
    assign _1494 = f_chg_now[1:1];
    assign _1497 = _1494 & _1496;
    assign _1512 = _1497 ? _1511 : _1509;
    assign _1491 = f_changed_all[1:1];
    assign _1492 = f_in_fetch & _1491;
    assign _1513 = _1492 ? _1512 : _668;
    assign _1489 = _1310[1:1];
    assign _1514 = _1489 ? _1513 : _668;
    assign _1541 = _1514 < _1540;
    assign _1542 = _1541 ? _1540 : _1514;
    assign _1483 = { _3402,
                     f_tick };
    assign _1480 = f_tage2 + _709;
    assign _4144 = _1222 == _2583;
    assign _4146 = _4144 ? _668 : f_tage2;
    assign _4143 = _1222 == _2582;
    assign _4147 = _4143 ? _1484 : _4146;
    assign _159 = _4147;
    always @(posedge _397) begin
        if (_395)
            f_tage2 <= _668;
        else
            f_tage2 <= _159;
    end
    assign _1475 = f_tage2 == _2331;
    assign _1476 = ~ _1475;
    assign _1470 = f_changed[2:2];
    assign _1477 = _1470 & _1476;
    assign _1478 = _1477 & f_tick;
    assign _1481 = _1478 ? _1480 : f_tage2;
    assign _1467 = f_changed[2:2];
    assign _1468 = ~ _1467;
    assign _1466 = f_chg_now[2:2];
    assign _1469 = _1466 & _1468;
    assign _1484 = _1469 ? _1483 : _1481;
    assign _1463 = f_changed_all[2:2];
    assign _1464 = f_in_fetch & _1463;
    assign _1485 = _1464 ? _1484 : _668;
    assign _1461 = _1310[2:2];
    assign _1486 = _1461 ? _1485 : _668;
    assign _1457 = { _3402,
                     f_tick };
    assign _1454 = f_tage3 + _709;
    assign _4149 = _1222 == _2583;
    assign _4151 = _4149 ? _668 : f_tage3;
    assign _4148 = _1222 == _2582;
    assign _4152 = _4148 ? _1458 : _4151;
    assign _160 = _4152;
    always @(posedge _397) begin
        if (_395)
            f_tage3 <= _668;
        else
            f_tage3 <= _160;
    end
    assign _1449 = f_tage3 == _2331;
    assign _1450 = ~ _1449;
    assign _1444 = f_changed[3:3];
    assign _1451 = _1444 & _1450;
    assign _1452 = _1451 & f_tick;
    assign _1455 = _1452 ? _1454 : f_tage3;
    assign _1441 = f_changed[3:3];
    assign _1442 = ~ _1441;
    assign _1440 = f_chg_now[3:3];
    assign _1443 = _1440 & _1442;
    assign _1458 = _1443 ? _1457 : _1455;
    assign _1437 = f_changed_all[3:3];
    assign _1438 = f_in_fetch & _1437;
    assign _1459 = _1438 ? _1458 : _668;
    assign _1435 = _1310[3:3];
    assign _1460 = _1435 ? _1459 : _668;
    assign _1487 = _1460 < _1486;
    assign _1488 = _1487 ? _1486 : _1460;
    assign _1543 = _1488 < _1542;
    assign _1544 = _1543 ? _1542 : _1488;
    assign _1427 = { _3402,
                     f_tick };
    assign _1424 = f_tage4 + _709;
    assign _4154 = _1222 == _2583;
    assign _4156 = _4154 ? _668 : f_tage4;
    assign _4153 = _1222 == _2582;
    assign _4157 = _4153 ? _1428 : _4156;
    assign _161 = _4157;
    always @(posedge _397) begin
        if (_395)
            f_tage4 <= _668;
        else
            f_tage4 <= _161;
    end
    assign _1419 = f_tage4 == _2331;
    assign _1420 = ~ _1419;
    assign _1414 = f_changed[4:4];
    assign _1421 = _1414 & _1420;
    assign _1422 = _1421 & f_tick;
    assign _1425 = _1422 ? _1424 : f_tage4;
    assign _1411 = f_changed[4:4];
    assign _1412 = ~ _1411;
    assign _1410 = f_chg_now[4:4];
    assign _1413 = _1410 & _1412;
    assign _1428 = _1413 ? _1427 : _1425;
    assign _1407 = f_changed_all[4:4];
    assign _1408 = f_in_fetch & _1407;
    assign _1429 = _1408 ? _1428 : _668;
    assign _1405 = _1310[4:4];
    assign _1430 = _1405 ? _1429 : _668;
    assign _1401 = { _3402,
                     f_tick };
    assign _1398 = f_tage5 + _709;
    assign _4159 = _1222 == _2583;
    assign _4161 = _4159 ? _668 : f_tage5;
    assign _4158 = _1222 == _2582;
    assign _4162 = _4158 ? _1402 : _4161;
    assign _162 = _4162;
    always @(posedge _397) begin
        if (_395)
            f_tage5 <= _668;
        else
            f_tage5 <= _162;
    end
    assign _1393 = f_tage5 == _2331;
    assign _1394 = ~ _1393;
    assign _1388 = f_changed[5:5];
    assign _1395 = _1388 & _1394;
    assign _1396 = _1395 & f_tick;
    assign _1399 = _1396 ? _1398 : f_tage5;
    assign _1385 = f_changed[5:5];
    assign _1386 = ~ _1385;
    assign _1384 = f_chg_now[5:5];
    assign _1387 = _1384 & _1386;
    assign _1402 = _1387 ? _1401 : _1399;
    assign _1381 = f_changed_all[5:5];
    assign _1382 = f_in_fetch & _1381;
    assign _1403 = _1382 ? _1402 : _668;
    assign _1379 = _1310[5:5];
    assign _1404 = _1379 ? _1403 : _668;
    assign _1431 = _1404 < _1430;
    assign _1432 = _1431 ? _1430 : _1404;
    assign _1373 = { _3402,
                     f_tick };
    assign _1370 = f_tage6 + _709;
    assign _4164 = _1222 == _2583;
    assign _4166 = _4164 ? _668 : f_tage6;
    assign _4163 = _1222 == _2582;
    assign _4167 = _4163 ? _1374 : _4166;
    assign _163 = _4167;
    always @(posedge _397) begin
        if (_395)
            f_tage6 <= _668;
        else
            f_tage6 <= _163;
    end
    assign _1365 = f_tage6 == _2331;
    assign _1366 = ~ _1365;
    assign _1360 = f_changed[6:6];
    assign _1367 = _1360 & _1366;
    assign _1368 = _1367 & f_tick;
    assign _1371 = _1368 ? _1370 : f_tage6;
    assign _1357 = f_changed[6:6];
    assign _1358 = ~ _1357;
    assign _1356 = f_chg_now[6:6];
    assign _1359 = _1356 & _1358;
    assign _1374 = _1359 ? _1373 : _1371;
    assign _1353 = f_changed_all[6:6];
    assign _1354 = f_in_fetch & _1353;
    assign _1375 = _1354 ? _1374 : _668;
    assign _1351 = _1310[6:6];
    assign _1376 = _1351 ? _1375 : _668;
    assign _1347 = { _3402,
                     f_tick };
    assign _1344 = f_tage7 + _709;
    assign _4169 = _1222 == _2583;
    assign _4171 = _4169 ? _668 : f_tage7;
    assign _4168 = _1222 == _2582;
    assign _4172 = _4168 ? _1348 : _4171;
    assign _164 = _4172;
    always @(posedge _397) begin
        if (_395)
            f_tage7 <= _668;
        else
            f_tage7 <= _164;
    end
    assign _1325 = f_tage7 == _2331;
    assign _1326 = ~ _1325;
    assign _1320 = f_changed[7:7];
    assign _1327 = _1320 & _1326;
    assign _1342 = _1327 & f_tick;
    assign _1345 = _1342 ? _1344 : f_tage7;
    assign _1317 = f_changed[7:7];
    assign _1318 = ~ _1317;
    assign _1316 = f_chg_now[7:7];
    assign _1319 = _1316 & _1318;
    assign _1348 = _1319 ? _1347 : _1345;
    assign _1313 = f_changed_all[7:7];
    assign _1314 = f_in_fetch & _1313;
    assign _1349 = _1314 ? _1348 : _668;
    assign _4175 = f_beat == _709;
    assign _4176 = _4175 ? _390 : _1244;
    assign _4173 = _1222 == _2582;
    assign _4177 = _4173 ? _4176 : _1244;
    assign _165 = _4177;
    always @(posedge _397) begin
        if (_395)
            _1244 <= _1234;
        else
            _1244 <= _165;
    end
    assign _1302 = f_beat == _709;
    assign _1303 = f_in_fetch & _1302;
    assign _1304 = _1303 ? _390 : _1244;
    assign _4180 = f_beat == _670;
    assign _4181 = _4180 ? _390 : _1241;
    assign _4178 = _1222 == _2582;
    assign _4182 = _4178 ? _4181 : _1241;
    assign _166 = _4182;
    always @(posedge _397) begin
        if (_395)
            _1241 <= _1234;
        else
            _1241 <= _166;
    end
    assign _1298 = f_beat == _670;
    assign _1299 = f_in_fetch & _1298;
    assign _1300 = _1299 ? _390 : _1241;
    assign _4185 = f_beat == _2337;
    assign _4186 = _4185 ? _390 : _1238;
    assign _4183 = _1222 == _2582;
    assign _4187 = _4183 ? _4186 : _1238;
    assign _167 = _4187;
    always @(posedge _397) begin
        if (_395)
            _1238 <= _1234;
        else
            _1238 <= _167;
    end
    assign _1294 = f_beat == _2337;
    assign _1295 = f_in_fetch & _1294;
    assign _1296 = _1295 ? _390 : _1238;
    assign _5544 = f_pkt_g0 | f_pkt_g1;
    assign _5545 = _5544 | f_pkt_gh;
    assign _5543 = f_fetch_rd | f_sweeping;
    assign _5546 = _5543 | _5545;
    assign _5538 = f_store_we | f_rmw_go;
    assign _169 = host_rec_wdata;
    assign _5534 = _390[7:0];
    assign _5531 = _4662[3:0];
    assign _5533 = _5531 == _2521;
    assign _5535 = _5533 ? _5459 : _5534;
    assign _5529 = _390[15:8];
    assign _5526 = _4662[3:0];
    assign _5528 = _5526 == _3126;
    assign _5530 = _5528 ? _5459 : _5529;
    assign _5524 = _390[23:16];
    assign _5522 = 4'b0010;
    assign _5521 = _4662[3:0];
    assign _5523 = _5521 == _5522;
    assign _5525 = _5523 ? _5459 : _5524;
    assign _5519 = _390[31:24];
    assign _5517 = 4'b0011;
    assign _5516 = _4662[3:0];
    assign _5518 = _5516 == _5517;
    assign _5520 = _5518 ? _5459 : _5519;
    assign _5514 = _390[39:32];
    assign _5512 = 4'b0100;
    assign _5511 = _4662[3:0];
    assign _5513 = _5511 == _5512;
    assign _5515 = _5513 ? _5459 : _5514;
    assign _5509 = _390[47:40];
    assign _5507 = 4'b0101;
    assign _5506 = _4662[3:0];
    assign _5508 = _5506 == _5507;
    assign _5510 = _5508 ? _5459 : _5509;
    assign _5504 = _390[55:48];
    assign _5502 = 4'b0110;
    assign _5501 = _4662[3:0];
    assign _5503 = _5501 == _5502;
    assign _5505 = _5503 ? _5459 : _5504;
    assign _5499 = _390[63:56];
    assign _5497 = 4'b0111;
    assign _5496 = _4662[3:0];
    assign _5498 = _5496 == _5497;
    assign _5500 = _5498 ? _5459 : _5499;
    assign _5494 = _390[71:64];
    assign _5491 = _4662[3:0];
    assign _5493 = _5491 == _2178;
    assign _5495 = _5493 ? _5459 : _5494;
    assign _5489 = _390[79:72];
    assign _5487 = 4'b1001;
    assign _5486 = _4662[3:0];
    assign _5488 = _5486 == _5487;
    assign _5490 = _5488 ? _5459 : _5489;
    assign _5484 = _390[87:80];
    assign _5482 = 4'b1010;
    assign _5481 = _4662[3:0];
    assign _5483 = _5481 == _5482;
    assign _5485 = _5483 ? _5459 : _5484;
    assign _5479 = _390[95:88];
    assign _5477 = 4'b1011;
    assign _5476 = _4662[3:0];
    assign _5478 = _5476 == _5477;
    assign _5480 = _5478 ? _5459 : _5479;
    assign _5474 = _390[103:96];
    assign _5472 = 4'b1100;
    assign _5471 = _4662[3:0];
    assign _5473 = _5471 == _5472;
    assign _5475 = _5473 ? _5459 : _5474;
    assign _5469 = _390[111:104];
    assign _5467 = 4'b1101;
    assign _5466 = _4662[3:0];
    assign _5468 = _5466 == _5467;
    assign _5470 = _5468 ? _5459 : _5469;
    assign _5464 = _390[119:112];
    assign _5462 = 4'b1110;
    assign _5461 = _4662[3:0];
    assign _5463 = _5461 == _5462;
    assign _5465 = _5463 ? _5459 : _5464;
    assign _171 = host_pkt_wdata;
    assign _4195 = _4191 ? _171 : _4194;
    assign _172 = _4195;
    always @(posedge _397) begin
        if (_395)
            _4194 <= _431;
        else
            _4194 <= _172;
    end
    assign _4208 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _173 = _4208;
    always @(posedge _397) begin
        if (_395)
            f_pkt_wd1 <= _431;
        else
            f_pkt_wd1 <= _173;
    end
    assign _4221 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _174 = _4221;
    always @(posedge _397) begin
        if (_395)
            f_pkt_wd0 <= _431;
        else
            f_pkt_wd0 <= _174;
    end
    always @* begin
        case (_2400)
        0:
            _5459 <= f_pkt_wd0;
        1:
            _5459 <= f_pkt_wd1;
        2:
            _5459 <= _4194;
        default:
            _5459 <= _4194;
        endcase
    end
    assign _5458 = _390[127:120];
    assign _5456 = 4'b1111;
    assign _5455 = _4662[3:0];
    assign _5457 = _5455 == _5456;
    assign _5460 = _5457 ? _5459 : _5458;
    assign _5536 = { _5460,
                     _5465,
                     _5470,
                     _5475,
                     _5480,
                     _5485,
                     _5490,
                     _5495,
                     _5500,
                     _5505,
                     _5510,
                     _5515,
                     _5520,
                     _5525,
                     _5530,
                     _5535 };
    assign _5537 = f_store_we ? _169 : _5536;
    always @(posedge _397) begin
        if (_5538)
            _5539[_5454] <= _5537;
    end
    assign _5452 = f_beat[1:0];
    assign _176 = host_start_loc;
    assign _4234 = _1683[110:105];
    assign _4233 = _1677[110:105];
    assign _4232 = _1671[110:105];
    assign _4231 = _1246[110:105];
    always @* begin
        case (f_winner)
        0:
            _4235 <= _4231;
        1:
            _4235 <= _4232;
        2:
            _4235 <= _4233;
        default:
            _4235 <= _4234;
        endcase
    end
    assign _4236 = _4235 == _2200;
    assign _4237 = ~ _4236;
    assign _4238 = _4237 ? _4235 : _2200;
    assign _178 = host_recover_loc;
    assign _4225 = _2364 ? _178 : _4224;
    assign _179 = _4225;
    always @(posedge _397) begin
        if (_395)
            _4224 <= _3874;
        else
            _4224 <= _179;
    end
    assign f_policy = _1328[59:58];
    assign _4228 = f_policy == _2583;
    assign _4229 = _4228 ? _4224 : _2200;
    assign _4230 = f_viol_now ? _4229 : _2200;
    assign _4239 = _2116 ? _4238 : _4230;
    assign _4226 = _1222 == _2583;
    assign _4240 = _4226 ? _4239 : _2200;
    assign _4241 = _2364 ? _176 : _4240;
    assign _180 = _4241;
    always @(posedge _397) begin
        if (_395)
            _2200 <= _3874;
        else
            _2200 <= _180;
    end
    assign _5453 = { _2200,
                     _5452 };
    assign _4245 = f_sw_cnt + _3574;
    assign _4243 = _3561 ? _2553 : f_sw_cnt;
    assign _4246 = f_sweeping ? _4245 : _4243;
    assign _181 = _4246;
    always @(posedge _397) begin
        if (_395)
            f_sw_cnt <= _2553;
        else
            f_sw_cnt <= _181;
    end
    assign _5450 = f_sw_cnt[11:4];
    assign _183 = host_rec_waddr;
    always @* begin
        case (_2400)
        0:
            _4662 <= f_pkt_wa0;
        1:
            _4662 <= f_pkt_wa1;
        2:
            _4662 <= _4259;
        default:
            _4662 <= _4259;
        endcase
    end
    assign _4659 = f_pkt_addr0[11:0];
    assign _4250 = f_pkt_addr0[11:0];
    assign _4251 = f_pkt_acc0 ? _4250 : f_pkt_wa0;
    assign _184 = _4251;
    always @(posedge _397) begin
        if (_395)
            f_pkt_wa0 <= _2598;
        else
            f_pkt_wa0 <= _184;
    end
    assign _4660 = f_pkt_tx_req0 ? _4659 : f_pkt_wa0;
    assign _4656 = f_pkt_addr1[11:0];
    assign _4255 = f_pkt_addr1[11:0];
    assign _4256 = f_pkt_acc1 ? _4255 : f_pkt_wa1;
    assign _185 = _4256;
    always @(posedge _397) begin
        if (_395)
            f_pkt_wa1 <= _2598;
        else
            f_pkt_wa1 <= _185;
    end
    assign _4657 = f_pkt_tx_req1 ? _4656 : f_pkt_wa1;
    assign _4260 = _4191 ? _188 : _4259;
    assign _186 = _4260;
    always @(posedge _397) begin
        if (_395)
            _4259 <= _2598;
        else
            _4259 <= _186;
    end
    assign _4658 = f_pkt_g1 ? _4657 : _4259;
    assign _4661 = f_pkt_g0 ? _4660 : _4658;
    assign _2396 = ~ _2395;
    assign _4325 = _2400 == _2583;
    assign _4326 = f_rmw_go & _4325;
    assign _4322 = ~ _4263;
    assign _4323 = f_pkt_gh & _4322;
    assign _4327 = _4323 | _4326;
    assign _4329 = _4327 ? _2269 : _4316;
    assign _4190 = ~ f_sweeping;
    assign _188 = host_pkt_addr;
    assign _2321 = { gnd,
                     _188 };
    assign _2324 = _2321 < _2323;
    assign _2325 = _190 & _2324;
    assign _190 = host_pkt_we;
    assign _4264 = _4191 ? _190 : _4263;
    assign _191 = _4264;
    always @(posedge _397) begin
        if (_395)
            _4263 <= _2269;
        else
            _4263 <= _191;
    end
    assign _4318 = ~ _4263;
    assign _4319 = f_pkt_gh & _4318;
    assign _192 = _4319;
    always @(posedge _397) begin
        if (_395)
            _429 <= _2269;
        else
            _429 <= _192;
    end
    assign _4320 = _4316 | _429;
    assign _193 = _4320;
    assign _2326 = _193 | _2325;
    assign _2327 = _195 & _2326;
    assign _4188 = ~ _2327;
    assign _195 = host_pkt_req;
    assign _4189 = _195 & _4188;
    assign _4191 = _4189 & _4190;
    assign _4331 = _4191 ? _2271 : _4329;
    assign _4333 = f_spec_we ? _2269 : _4331;
    assign _196 = _4333;
    always @(posedge _397) begin
        if (_395)
            _4316 <= _2269;
        else
            _4316 <= _196;
    end
    assign _4311 = f_pkt_tx_req1 | _4310;
    assign _4312 = ~ _4311;
    assign _4288 = f_pkt_tx_req0 | _4287;
    assign _4289 = ~ _4288;
    assign _4290 = _4267 & _4289;
    assign _4313 = _4290 & _4312;
    assign f_pkt_gh = _4313 & _4316;
    assign _5444 = f_pkt_gh & _4263;
    assign _5442 = f_pkt_g1 & _4310;
    assign _4283 = ~ _4282;
    assign _4278 = ~ _4277;
    assign _5424 = ~ _377;
    assign _5425 = _382 & _5424;
    assign _5426 = _5425 | _1027;
    assign _5429 = _5426 ? _2582 : _2583;
    assign _5417 = ~ _1049;
    assign _5418 = _1041 & _5417;
    assign _5419 = _496 | _5418;
    assign _5420 = _5419 | _5409;
    assign _5422 = _5420 ? _2583 : _5416;
    assign _5403 = g_run_0 + _709;
    assign _5400 = g_run_0 + _709;
    assign _5396 = vdd == g_last_0;
    assign _5394 = g_run_0 == _668;
    assign _5395 = ~ _5394;
    assign _5397 = _5395 & _5396;
    assign _5401 = _5397 ? _5400 : _709;
    assign _5392 = _359 == _2583;
    assign _5404 = _5392 ? _5403 : _5401;
    assign _5405 = _5404 == _206;
    assign _5386 = g_run_0 + _709;
    assign _5382 = gnd == g_last_0;
    assign _5380 = g_run_0 == _668;
    assign _5381 = ~ _5380;
    assign _5383 = _5381 & _5382;
    assign _5387 = _5383 ? _5386 : _709;
    assign _5378 = _359 == _2583;
    assign _5389 = _5378 ? _668 : _5387;
    assign _5390 = _5389 == _206;
    assign _5406 = _699 ? _5405 : _5390;
    assign _5407 = _676 & _5406;
    assign _5408 = ~ _5407;
    assign _5374 = g_left_0 == _3764;
    assign _5372 = g_left_0 == _3874;
    assign _5375 = _3817 ? _5374 : _5372;
    assign _5367 = g_cnt_0 + _5579;
    assign _5368 = _5367 == _1005;
    assign _5365 = g_cnt_0 == _1005;
    assign _5369 = _1007 ? _5368 : _5365;
    assign _5363 = ~ _708;
    assign _5364 = _651 & _5363;
    assign _5370 = _5364 & _5369;
    assign _5376 = _5370 & _5375;
    assign _5409 = _5376 & _5408;
    assign _5411 = _5409 ? _2498 : _5362;
    assign _5413 = _708 ? _3402 : _5411;
    assign _5359 = _1049 ? _5357 : _2498;
    assign _5353 = _488 & _486;
    assign _5355 = _5353 ? _2583 : g_mode_0;
    assign _5357 = _1029 ? _2583 : _5355;
    assign _5360 = _1041 ? _5359 : _5357;
    assign _4364 = _1049 ? _4363 : _4336;
    assign _4365 = _1041 ? _4364 : _4336;
    assign _197 = _4365;
    always @(posedge _397) begin
        if (_395)
            _4336 <= _2269;
        else
            _4336 <= _197;
    end
    assign _4377 = ~ _4363;
    assign _4375 = ~ f_lane0_out;
    assign _4376 = _4363 ? f_lane0_out : _4375;
    always @* begin
        case (_373)
        0:
            _4378 <= _4363;
        1:
            _4378 <= _4376;
        2:
            _4378 <= _4377;
        default:
            _4378 <= _4363;
        endcase
    end
    assign _4379 = _1049 ? _4378 : _2271;
    assign _4380 = _1041 ? _4379 : f_lane0_out;
    assign _4372 = ~ _1040;
    assign _4369 = _373 == _2583;
    assign _4366 = ~ _382;
    assign _4367 = _463 & _4366;
    assign _4370 = _4367 & _4369;
    assign _4371 = _4370 & _650;
    assign _4373 = _4371 & _4372;
    assign _4381 = _4373 ? _4336 : _4380;
    assign _4383 = _666 ? _2271 : _4381;
    assign _4385 = _1024 ? _2271 : _4383;
    assign _4387 = _458 ? _2271 : _4385;
    assign _4389 = _456 ? _2271 : _4387;
    assign _198 = _4389;
    always @(posedge _397) begin
        if (_395)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _198;
    end
    assign _664 = _479 == f_lane0_out;
    assign _665 = ~ _664;
    assign _658 = _373 == _2583;
    assign _659 = ~ _658;
    assign _655 = ~ _377;
    assign _200 = host_lane0_readback;
    assign _652 = ~ _382;
    assign _653 = _463 & _652;
    assign _654 = _653 & _200;
    assign _656 = _654 & _655;
    assign _660 = _656 & _659;
    assign _661 = _660 & _650;
    assign _666 = _661 & _665;
    assign _5362 = _666 ? _3402 : _5360;
    assign _628 = _622 == _2099;
    assign _625 = _543 == _622;
    assign _616 = _371[15:2];
    assign _617 = { _3402,
                    _616 };
    assign _613 = _371[15:1];
    assign _614 = { _2269,
                    _613 };
    assign _618 = _614 + _617;
    assign _610 = _371[15:1];
    assign _611 = { _2269,
                    _610 };
    assign _608 = _382 & _490;
    assign _619 = _608 ? _618 : _611;
    always @(posedge _397) begin
        if (_395)
            _622 <= _2099;
        else
            _622 <= _619;
    end
    assign _623 = g_ph_0 == _622;
    assign _607 = ~ _606;
    assign _624 = _607 & _623;
    assign _599 = ~ g_hoff_0;
    assign _576 = _573[17:0];
    assign _572 = 19'b0000000000000000000;
    assign _570 = _506 + _508;
    always @(posedge _397) begin
        if (_395)
            _573 <= _572;
        else
            _573 <= _570;
    end
    assign _574 = _573[18:18];
    assign _575 = ~ _574;
    assign _577 = { _575,
                    _576 };
    assign _568 = _560[17:0];
    assign _566 = _560[18:18];
    assign _567 = ~ _566;
    assign _569 = { _567,
                    _568 };
    assign _578 = _569 < _577;
    assign _563 = _560[17:0];
    assign _558 = ~ _537;
    assign _557 = ~ _556;
    assign _559 = _557 & _558;
    assign _553 = { gnd,
                    g_ph_0 };
    assign _546 = g_ph_0 == _2099;
    assign _547 = { _546,
                    _546 };
    assign _548 = { _547,
                    _547 };
    assign _549 = { _548,
                    _548 };
    assign _550 = { _549,
                    _549 };
    assign _551 = { _550,
                    _546 };
    assign _544 = { gnd,
                    _543 };
    assign _552 = _544 | _551;
    assign _536 = ~ _535;
    assign _5349 = ~ g_hoff_0;
    assign _5346 = _488 & _486;
    assign _5347 = _5346 & _490;
    assign _5348 = _5347 ? _535 : g_hoff_0;
    assign _602 = _586 < g_ph_0;
    assign _603 = ~ _602;
    assign _543 = g_ph_0 - _5579;
    assign _5332 = g_ph_0 + _5579;
    assign _5333 = _606 ? _5332 : g_ph_0;
    assign _5334 = _600 ? _543 : _5333;
    assign _5336 = _493 ? _2099 : _5334;
    assign _5338 = _5336 + _5579;
    assign _4421 = _4417 == _2056;
    assign _4413 = { gnd,
                     _371 };
    always @(posedge _397) begin
        if (_395)
            _4416 <= _2056;
        else
            _4416 <= _4413;
    end
    assign _4408 = 17'b00000000000000001;
    assign _4407 = { gnd,
                     _371 };
    assign _4409 = _4407 - _4408;
    always @(posedge _397) begin
        if (_395)
            _4412 <= _2056;
        else
            _4412 <= _4409;
    end
    assign _202 = host_lane0_div_frac;
    assign _4425 = { gnd,
                     _202 };
    assign _4427 = _4426[7:0];
    assign _4428 = _4423 ? _4427 : _4398;
    assign _4429 = _4395 ? _4428 : _4398;
    assign _4431 = _458 ? _431 : _4429;
    assign _203 = _4431;
    always @(posedge _397) begin
        if (_395)
            _4398 <= _431;
        else
            _4398 <= _203;
    end
    assign _4424 = { gnd,
                     _4398 };
    assign _4426 = _4424 + _4425;
    assign _4432 = _4426[8:8];
    assign _4433 = _4423 ? _4432 : g_extra;
    assign _4434 = _4395 ? _4433 : g_extra;
    assign _4436 = _458 ? _2269 : _4434;
    assign _204 = _4436;
    always @(posedge _397) begin
        if (_395)
            g_extra <= _2269;
        else
            g_extra <= _204;
    end
    assign _4417 = g_extra ? _4416 : _4412;
    assign _4403 = { gnd,
                     g_ph_0 };
    assign _4418 = _4403 == _4417;
    assign _4401 = ~ _606;
    assign _4400 = ~ _600;
    assign _4402 = _4400 & _4401;
    assign _4419 = _4402 & _4418;
    assign _4422 = _493 ? _4421 : _4419;
    assign _4399 = ~ _377;
    assign _4423 = _4399 & _4422;
    assign _5340 = _4423 ? _2099 : _5338;
    assign _4394 = ~ _377;
    assign _5329 = ~ _2439;
    assign _5322 = _4282 ? _2271 : _4277;
    assign _2244 = ~ _2243;
    assign _2237 = g_bitpos_0 == _668;
    assign _206 = host_lane0_stuff_len;
    assign _5311 = g_run_0 + _709;
    assign _5312 = _699 ? _5311 : _668;
    assign _5307 = g_run_0 + _709;
    assign _5303 = _699 == g_last_0;
    assign _5301 = g_run_0 == _668;
    assign _5302 = ~ _5301;
    assign _5304 = _5302 & _5303;
    assign _5308 = _5304 ? _5307 : _709;
    assign _5299 = _359 == _2583;
    assign _5313 = _5299 ? _5312 : _5308;
    assign _5314 = _708 ? _5297 : _5313;
    assign _5293 = g_run_0 + _709;
    assign _5294 = _4363 ? _5293 : _668;
    assign _5289 = g_run_0 + _709;
    assign _5285 = _4363 == g_last_0;
    assign _5283 = g_run_0 == _668;
    assign _5284 = ~ _5283;
    assign _5286 = _5284 & _5285;
    assign _5290 = _5286 ? _5289 : _709;
    assign _5281 = _359 == _2583;
    assign _5295 = _5281 ? _5294 : _5290;
    assign _4452 = _4451 ? _4449 : g_lim;
    assign _4453 = g_len_cap ? _4452 : g_lim;
    assign _207 = _4453;
    always @(posedge _397) begin
        if (_395)
            g_lim <= _431;
        else
            g_lim <= _207;
    end
    assign _1004 = { _431,
                     g_lim };
    assign _209 = host_lane0_frame_bits;
    assign _3795 = g_sr[14:0];
    assign _3796 = { _3795,
                     _699 };
    assign _4454 = _992 ? _3796 : g_sr;
    assign _4455 = _708 ? g_sr : _4454;
    assign _4456 = _651 ? _4455 : g_sr;
    assign _4458 = _458 ? _2099 : _4456;
    assign _210 = _4458;
    always @(posedge _397) begin
        if (_395)
            g_sr <= _2099;
        else
            g_sr <= _210;
    end
    assign _4444 = g_sr[3:0];
    assign _212 = host_lane0_len_max;
    assign _4445 = _212 < _4444;
    assign _4446 = _4445 ? _212 : _4444;
    assign _4448 = { _2269,
                     _4446,
                     _668 };
    assign _4442 = { _3402,
                     _336 };
    assign _4449 = _4442 + _4448;
    assign _4450 = { _431,
                     _4449 };
    assign _4451 = _4450 < _209;
    assign _4479 = _4451 ? _2271 : g_len_known;
    assign _4465 = g_cnt_0[5:0];
    assign _4466 = _4465 == _343;
    assign _4461 = g_cnt_0[15:6];
    assign _4463 = _4461 == _2550;
    assign _4459 = ~ _345;
    assign _214 = host_lane0_len_en;
    assign _4460 = _214 & _4459;
    assign _4464 = _4460 & _4463;
    assign _4467 = _4464 & _4466;
    assign _4469 = _4467 ? _2271 : g_len_cap;
    assign _4470 = _1007 ? _4469 : g_len_cap;
    assign _4471 = _992 ? _4470 : g_len_cap;
    assign _4472 = _708 ? g_len_cap : _4471;
    assign _4473 = _651 ? _4472 : g_len_cap;
    assign _4475 = g_len_cap ? _2269 : _4473;
    assign _4477 = _458 ? _2269 : _4475;
    assign _215 = _4477;
    always @(posedge _397) begin
        if (_395)
            g_len_cap <= _2269;
        else
            g_len_cap <= _215;
    end
    assign _4480 = g_len_cap ? _4479 : g_len_known;
    assign _4482 = _458 ? _2269 : _4480;
    assign _216 = _4482;
    always @(posedge _397) begin
        if (_395)
            g_len_known <= _2269;
        else
            g_len_known <= _216;
    end
    assign _1005 = g_len_known ? _1004 : _209;
    assign _5273 = g_cnt_0 + _5579;
    assign _5274 = _1007 ? _5273 : _5271;
    assign _5275 = _992 ? _5274 : _5271;
    assign _5248 = _708 ? _5247 : _699;
    assign _4360 = _4352[7:7];
    assign _4359 = _4352[6:6];
    assign _4358 = _4352[5:5];
    assign _4357 = _4352[4:4];
    assign _4356 = _4352[3:3];
    assign _4355 = _4352[2:2];
    assign _4354 = _4352[1:1];
    assign _4350 = _4342[7:7];
    assign _4349 = _4342[6:6];
    assign _4348 = _4342[5:5];
    assign _4347 = _4342[4:4];
    assign _4346 = _4342[3:3];
    assign _4345 = _4342[2:2];
    assign _4344 = _4342[1:1];
    assign _4493 = f_pkt_g0 & f_pkt_tx_req0;
    assign _4495 = _4490 ? _2269 : _4493;
    assign _4497 = _4488 ? _2269 : _4495;
    assign _217 = _4497;
    always @(posedge _397) begin
        if (_395)
            _4282 <= _2269;
        else
            _4282 <= _217;
    end
    assign _4501 = _4282 ? _452 : _4500;
    assign _218 = _4501;
    always @(posedge _397) begin
        if (_395)
            _4500 <= _431;
        else
            _4500 <= _218;
    end
    assign _219 = _4500;
    assign _4337 = ~ _382;
    assign _4338 = _384 & _4337;
    assign _4339 = _4338 ? _219 : _4080;
    assign _220 = _4277;
    assign _2242 = ~ _220;
    assign _5154 = _331 + _3764;
    assign _5152 = _331 - _3764;
    assign _5155 = _3886 ? _5154 : _5152;
    assign _1074 = _331 == _1071;
    assign _3885 = ~ _1074;
    assign _3882 = ~ _329;
    assign _222 = host_tx_push;
    assign _3883 = _222 & _3882;
    assign _5148 = _4738 ? _1104 : _2269;
    assign _1181 = _311 & _325;
    assign _1182 = ~ _1181;
    assign _1175 = ~ _1135;
    assign _1169 = g_bitpos + _709;
    assign _1164 = ~ _936;
    assign g_tx_bit = _1154 & _1162;
    assign _1165 = g_tx_bit & _1164;
    assign _1166 = _1165 & g_data_left;
    assign _1167 = _1129 | _1166;
    assign _1170 = _1167 ? _1169 : g_bitpos;
    assign _1172 = _1170 == _668;
    assign _1173 = ~ _1172;
    assign _1138 = _1137 & _325;
    assign _1174 = _1138 & _1173;
    assign _1176 = _1174 & _1175;
    always @(posedge _397) begin
        if (_395)
            _1179 <= _2269;
        else
            _1179 <= _1176;
    end
    assign _1134 = g_bitpos == _2331;
    assign _1125 = g_cnt[5:0];
    assign _1126 = _1125 < _238;
    assign _1127 = ~ _1126;
    assign _1121 = g_cnt[15:6];
    assign _1123 = _1121 == _2550;
    assign _1124 = ~ _1123;
    assign _1128 = _1124 | _1127;
    assign _5136 = ~ _321;
    assign _5137 = _325 & _5136;
    assign _5138 = _5137 | _1140;
    assign _5141 = _5138 ? _2582 : _2583;
    assign _5129 = ~ _1162;
    assign _5130 = _1154 & _5129;
    assign _5131 = _755 | _5130;
    assign _5132 = _5131 | _5121;
    assign _5134 = _5132 ? _2583 : _5128;
    assign _5115 = g_run + _709;
    assign _5112 = g_run + _709;
    assign _5108 = vdd == g_last;
    assign _5106 = g_run == _668;
    assign _5107 = ~ _5106;
    assign _5109 = _5107 & _5108;
    assign _5113 = _5109 ? _5112 : _709;
    assign _5104 = _303 == _2583;
    assign _5116 = _5104 ? _5115 : _5113;
    assign _5117 = _5116 == _230;
    assign _5098 = g_run + _709;
    assign _5094 = gnd == g_last;
    assign _5092 = g_run == _668;
    assign _5093 = ~ _5092;
    assign _5095 = _5093 & _5094;
    assign _5099 = _5095 ? _5098 : _709;
    assign _5090 = _303 == _2583;
    assign _5101 = _5090 ? _668 : _5099;
    assign _5102 = _5101 == _230;
    assign _5118 = _954 ? _5117 : _5102;
    assign _5119 = _931 & _5118;
    assign _5120 = ~ _5119;
    assign _5086 = g_left == _3764;
    assign _5084 = g_left == _3874;
    assign _5087 = _3741 ? _5086 : _5084;
    assign _5079 = g_cnt + _5579;
    assign _5080 = _5079 == _1118;
    assign _5077 = g_cnt == _1118;
    assign _5081 = _1120 ? _5080 : _5077;
    assign _5075 = ~ _963;
    assign _5076 = _906 & _5075;
    assign _5082 = _5076 & _5081;
    assign _5088 = _5082 & _5087;
    assign _5121 = _5088 & _5120;
    assign _5123 = _5121 ? _2498 : _5074;
    assign _5125 = _963 ? _3402 : _5123;
    assign _5071 = _1162 ? _5069 : _2498;
    assign _5065 = _747 & _745;
    assign _5067 = _5065 ? _2583 : g_mode;
    assign _5069 = _1142 ? _2583 : _5067;
    assign _5072 = _1154 ? _5071 : _5069;
    assign _4532 = _1162 ? _4531 : _4504;
    assign _4533 = _1154 ? _4532 : _4504;
    assign _223 = _4533;
    always @(posedge _397) begin
        if (_395)
            _4504 <= _2269;
        else
            _4504 <= _223;
    end
    assign _4545 = ~ _4531;
    assign _4543 = ~ f_lane1_out;
    assign _4544 = _4531 ? f_lane1_out : _4543;
    always @* begin
        case (_319)
        0:
            _4546 <= _4531;
        1:
            _4546 <= _4544;
        2:
            _4546 <= _4545;
        default:
            _4546 <= _4531;
        endcase
    end
    assign _4547 = _1162 ? _4546 : _2271;
    assign _4548 = _1154 ? _4547 : f_lane1_out;
    assign _4540 = ~ _1153;
    assign _4537 = _319 == _2583;
    assign _4534 = ~ _325;
    assign _4535 = _725 & _4534;
    assign _4538 = _4535 & _4537;
    assign _4539 = _4538 & _905;
    assign _4541 = _4539 & _4540;
    assign _4549 = _4541 ? _4504 : _4548;
    assign _4551 = _921 ? _2271 : _4549;
    assign _4553 = _1137 ? _2271 : _4551;
    assign _4555 = _720 ? _2271 : _4553;
    assign _4557 = _718 ? _2271 : _4555;
    assign _224 = _4557;
    always @(posedge _397) begin
        if (_395)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _224;
    end
    assign _919 = _738 == f_lane1_out;
    assign _920 = ~ _919;
    assign _883 = _877 == _2099;
    assign _880 = _798 == _877;
    assign _871 = _315[15:2];
    assign _872 = { _3402,
                    _871 };
    assign _868 = _315[15:1];
    assign _869 = { _2269,
                    _868 };
    assign _873 = _869 + _872;
    assign _865 = _315[15:1];
    assign _866 = { _2269,
                    _865 };
    assign _863 = _325 & _749;
    assign _874 = _863 ? _873 : _866;
    always @(posedge _397) begin
        if (_395)
            _877 <= _2099;
        else
            _877 <= _874;
    end
    assign _878 = g_ph == _877;
    assign _862 = ~ _861;
    assign _879 = _862 & _878;
    assign _854 = ~ g_hoff;
    assign _831 = _828[17:0];
    assign _825 = _765 + _767;
    always @(posedge _397) begin
        if (_395)
            _828 <= _572;
        else
            _828 <= _825;
    end
    assign _829 = _828[18:18];
    assign _830 = ~ _829;
    assign _832 = { _830,
                    _831 };
    assign _823 = _815[17:0];
    assign _821 = _815[18:18];
    assign _822 = ~ _821;
    assign _824 = { _822,
                    _823 };
    assign _833 = _824 < _832;
    assign _818 = _815[17:0];
    assign _813 = ~ _793;
    assign _812 = ~ _811;
    assign _814 = _812 & _813;
    assign _808 = { gnd,
                    g_ph };
    assign _801 = g_ph == _2099;
    assign _802 = { _801,
                    _801 };
    assign _803 = { _802,
                    _802 };
    assign _804 = { _803,
                    _803 };
    assign _805 = { _804,
                    _804 };
    assign _806 = { _805,
                    _801 };
    assign _799 = { gnd,
                    _798 };
    assign _807 = _799 | _806;
    assign _792 = ~ _791;
    assign _5061 = ~ g_hoff;
    assign _5058 = _747 & _745;
    assign _5059 = _5058 & _749;
    assign _5060 = _5059 ? _791 : g_hoff;
    assign _857 = _841 < g_ph;
    assign _858 = ~ _857;
    assign _798 = g_ph - _5579;
    assign _5044 = g_ph + _5579;
    assign _5045 = _861 ? _5044 : g_ph;
    assign _5046 = _855 ? _798 : _5045;
    assign _5048 = _752 ? _2099 : _5046;
    assign _5050 = _5048 + _5579;
    assign _4589 = _4585 == _2056;
    assign _4581 = { gnd,
                     _315 };
    always @(posedge _397) begin
        if (_395)
            _4584 <= _2056;
        else
            _4584 <= _4581;
    end
    assign _4575 = { gnd,
                     _315 };
    assign _4577 = _4575 - _4408;
    always @(posedge _397) begin
        if (_395)
            _4580 <= _2056;
        else
            _4580 <= _4577;
    end
    assign _226 = host_lane1_div_frac;
    assign _4593 = { gnd,
                     _226 };
    assign _4595 = _4594[7:0];
    assign _4596 = _4591 ? _4595 : _4566;
    assign _4597 = _4563 ? _4596 : _4566;
    assign _4599 = _720 ? _431 : _4597;
    assign _227 = _4599;
    always @(posedge _397) begin
        if (_395)
            _4566 <= _431;
        else
            _4566 <= _227;
    end
    assign _4592 = { gnd,
                     _4566 };
    assign _4594 = _4592 + _4593;
    assign _4600 = _4594[8:8];
    assign _4601 = _4591 ? _4600 : g_extra_0;
    assign _4602 = _4563 ? _4601 : g_extra_0;
    assign _4604 = _720 ? _2269 : _4602;
    assign _228 = _4604;
    always @(posedge _397) begin
        if (_395)
            g_extra_0 <= _2269;
        else
            g_extra_0 <= _228;
    end
    assign _4585 = g_extra_0 ? _4584 : _4580;
    assign _4571 = { gnd,
                     g_ph };
    assign _4586 = _4571 == _4585;
    assign _4569 = ~ _861;
    assign _4568 = ~ _855;
    assign _4570 = _4568 & _4569;
    assign _4587 = _4570 & _4586;
    assign _4590 = _752 ? _4589 : _4587;
    assign _4567 = ~ _321;
    assign _4591 = _4567 & _4590;
    assign _5052 = _4591 ? _2099 : _5050;
    assign _4562 = ~ _321;
    assign _5041 = ~ _2415;
    assign _5034 = _4305 ? _2271 : _4300;
    assign _2260 = ~ _2259;
    assign _2253 = g_bitpos == _668;
    assign _230 = host_lane1_stuff_len;
    assign _5023 = g_run + _709;
    assign _5024 = _954 ? _5023 : _668;
    assign _5019 = g_run + _709;
    assign _5015 = _954 == g_last;
    assign _5013 = g_run == _668;
    assign _5014 = ~ _5013;
    assign _5016 = _5014 & _5015;
    assign _5020 = _5016 ? _5019 : _709;
    assign _5011 = _303 == _2583;
    assign _5025 = _5011 ? _5024 : _5020;
    assign _5026 = _963 ? _5009 : _5025;
    assign _5005 = g_run + _709;
    assign _5006 = _4531 ? _5005 : _668;
    assign _5001 = g_run + _709;
    assign _4997 = _4531 == g_last;
    assign _4995 = g_run == _668;
    assign _4996 = ~ _4995;
    assign _4998 = _4996 & _4997;
    assign _5002 = _4998 ? _5001 : _709;
    assign _4993 = _303 == _2583;
    assign _5007 = _4993 ? _5006 : _5002;
    assign _4620 = _4619 ? _4617 : g_lim_0;
    assign _4621 = g_len_cap_0 ? _4620 : g_lim_0;
    assign _231 = _4621;
    always @(posedge _397) begin
        if (_395)
            g_lim_0 <= _431;
        else
            g_lim_0 <= _231;
    end
    assign _1117 = { _431,
                     g_lim_0 };
    assign _233 = host_lane1_frame_bits;
    assign _3719 = g_sr_0[14:0];
    assign _3720 = { _3719,
                     _954 };
    assign _4622 = _1105 ? _3720 : g_sr_0;
    assign _4623 = _963 ? g_sr_0 : _4622;
    assign _4624 = _906 ? _4623 : g_sr_0;
    assign _4626 = _720 ? _2099 : _4624;
    assign _234 = _4626;
    always @(posedge _397) begin
        if (_395)
            g_sr_0 <= _2099;
        else
            g_sr_0 <= _234;
    end
    assign _4612 = g_sr_0[3:0];
    assign _236 = host_lane1_len_max;
    assign _4613 = _236 < _4612;
    assign _4614 = _4613 ? _236 : _4612;
    assign _4616 = { _2269,
                     _4614,
                     _668 };
    assign _238 = host_lane1_skip;
    assign _4610 = { _3402,
                     _238 };
    assign _4617 = _4610 + _4616;
    assign _4618 = { _431,
                     _4617 };
    assign _4619 = _4618 < _233;
    assign _4647 = _4619 ? _2271 : g_len_known_0;
    assign _4633 = g_cnt[5:0];
    assign _4634 = _4633 == _287;
    assign _4629 = g_cnt[15:6];
    assign _4631 = _4629 == _2550;
    assign _4627 = ~ _289;
    assign _240 = host_lane1_len_en;
    assign _4628 = _240 & _4627;
    assign _4632 = _4628 & _4631;
    assign _4635 = _4632 & _4634;
    assign _4637 = _4635 ? _2271 : g_len_cap_0;
    assign _4638 = _1120 ? _4637 : g_len_cap_0;
    assign _4639 = _1105 ? _4638 : g_len_cap_0;
    assign _4640 = _963 ? g_len_cap_0 : _4639;
    assign _4641 = _906 ? _4640 : g_len_cap_0;
    assign _4643 = g_len_cap_0 ? _2269 : _4641;
    assign _4645 = _720 ? _2269 : _4643;
    assign _241 = _4645;
    always @(posedge _397) begin
        if (_395)
            g_len_cap_0 <= _2269;
        else
            g_len_cap_0 <= _241;
    end
    assign _4648 = g_len_cap_0 ? _4647 : g_len_known_0;
    assign _4650 = _720 ? _2269 : _4648;
    assign _242 = _4650;
    always @(posedge _397) begin
        if (_395)
            g_len_known_0 <= _2269;
        else
            g_len_known_0 <= _242;
    end
    assign _1118 = g_len_known_0 ? _1117 : _233;
    assign _4985 = g_cnt + _5579;
    assign _4986 = _1120 ? _4985 : _4983;
    assign _4987 = _1105 ? _4986 : _4983;
    assign _4960 = _963 ? _4959 : _954;
    assign _4528 = _4520[7:7];
    assign _4527 = _4520[6:6];
    assign _4526 = _4520[5:5];
    assign _4525 = _4520[4:4];
    assign _4524 = _4520[3:3];
    assign _4523 = _4520[2:2];
    assign _4522 = _4520[1:1];
    assign _4518 = _4510[7:7];
    assign _4517 = _4510[6:6];
    assign _4516 = _4510[5:5];
    assign _4515 = _4510[4:4];
    assign _4514 = _4510[3:3];
    assign _4513 = _4510[2:2];
    assign _4512 = _4510[1:1];
    assign _451 = _390[127:120];
    assign _450 = _390[119:112];
    assign _449 = _390[111:104];
    assign _448 = _390[103:96];
    assign _447 = _390[95:88];
    assign _446 = _390[87:80];
    assign _445 = _390[79:72];
    assign _444 = _390[71:64];
    assign _443 = _390[63:56];
    assign _442 = _390[55:48];
    assign _441 = _390[47:40];
    assign _440 = _390[39:32];
    assign _439 = _390[31:24];
    assign _438 = _390[23:16];
    assign _437 = _390[15:8];
    assign _436 = _390[7:0];
    assign _4664 = _4663[3:0];
    assign _243 = _4664;
    always @(posedge _397) begin
        if (_395)
            _435 <= _2521;
        else
            _435 <= _243;
    end
    always @* begin
        case (_435)
        0:
            _452 <= _436;
        1:
            _452 <= _437;
        2:
            _452 <= _438;
        3:
            _452 <= _439;
        4:
            _452 <= _440;
        5:
            _452 <= _441;
        6:
            _452 <= _442;
        7:
            _452 <= _443;
        8:
            _452 <= _444;
        9:
            _452 <= _445;
        10:
            _452 <= _446;
        11:
            _452 <= _447;
        12:
            _452 <= _448;
        13:
            _452 <= _449;
        14:
            _452 <= _450;
        default:
            _452 <= _451;
        endcase
    end
    assign _4309 = _311 & _325;
    assign _4310 = _4309 & f_pkt_wv1;
    assign _2413 = f_pkt_addr1 < _2323;
    assign _2414 = ~ _2413;
    assign _2408 = { gnd,
                     _422 };
    assign _245 = host_pkt1_start;
    assign _2407 = { gnd,
                     _245 };
    assign f_pkt_addr1 = _2407 + _2408;
    assign _2410 = f_pkt_addr1[12:12];
    assign _2411 = ~ _2410;
    assign _247 = host_pkt1_len;
    assign _4677 = 12'b000000000001;
    assign _4678 = _422 + _4677;
    assign _4675 = _422 + _4677;
    assign _4673 = f_pkt_g1 & f_pkt_tx_req1;
    assign _4676 = _4673 ? _4675 : _422;
    assign _2402 = _2400 == _2582;
    assign f_pkt_wr1 = f_rmw_go & _2402;
    assign _4666 = f_pkt_wr1 ? _2269 : f_pkt_wv1;
    assign _4668 = f_pkt_acc1 ? _2271 : _4666;
    assign _4670 = f_spec_we ? _2269 : _4668;
    assign _248 = _4670;
    always @(posedge _397) begin
        if (_395)
            f_pkt_wv1 <= _2269;
        else
            f_pkt_wv1 <= _248;
    end
    assign _2384 = ~ f_pkt_wv1;
    assign _2404 = _2384 | f_pkt_wr1;
    assign _2379 = _311 & _325;
    assign f_pkt_push1 = _1180 & _2379;
    assign _2405 = f_pkt_push1 & _2404;
    assign f_pkt_acc1 = _2405 & _2415;
    assign _4679 = f_pkt_acc1 ? _4678 : _4676;
    assign _4681 = _4672 ? _2598 : _4679;
    assign _249 = _4681;
    always @(posedge _397) begin
        if (_395)
            _422 <= _2598;
        else
            _422 <= _249;
    end
    assign _2406 = _422 < _247;
    assign _2412 = _2406 & _2411;
    assign _2415 = _2412 & _2414;
    assign _4306 = ~ _4305;
    assign _4301 = ~ _4300;
    assign _2281 = _747 | _725;
    assign _4689 = _4672 ? _2271 : _4295;
    assign _4691 = _4687 ? _2269 : _4689;
    assign _250 = _4691;
    always @(posedge _397) begin
        if (_395)
            _4295 <= _2269;
        else
            _4295 <= _250;
    end
    assign _4291 = ~ _325;
    assign _4292 = _311 & _4291;
    assign _4296 = _4292 & _4295;
    assign _4297 = _4296 & _2281;
    assign _4302 = _4297 & _4301;
    assign _4307 = _4302 & _4306;
    assign f_pkt_tx_req1 = _4307 & _2415;
    assign _4654 = f_pkt_tx_req1 | _4310;
    assign _4715 = f_pkt_wr0 ? _2269 : f_pkt_wv0;
    assign _417 = 7'b1000000;
    assign _4695 = _417 < _252;
    assign _252 = host_spec_locs;
    assign _4693 = _252 == _2578;
    assign _4696 = _4693 | _4695;
    assign _4698 = _4696 ? _417 : _252;
    assign _4699 = f_spec_we ? _4698 : _419;
    assign _253 = _4699;
    always @(posedge _397) begin
        if (_395)
            _419 <= _417;
        else
            _419 <= _253;
    end
    assign _2323 = { _419,
                     _3874 };
    assign _2437 = f_pkt_addr0 < _2323;
    assign _2438 = ~ _2437;
    assign _2432 = { gnd,
                     _425 };
    assign _255 = host_pkt0_start;
    assign _2431 = { gnd,
                     _255 };
    assign f_pkt_addr0 = _2431 + _2432;
    assign _2434 = f_pkt_addr0[12:12];
    assign _2435 = ~ _2434;
    assign _257 = host_pkt0_len;
    assign _4705 = _425 + _4677;
    assign _4702 = _425 + _4677;
    assign _4700 = f_pkt_g0 & f_pkt_tx_req0;
    assign _4703 = _4700 ? _4702 : _425;
    assign _4706 = f_pkt_acc0 ? _4705 : _4703;
    assign _4708 = _4490 ? _2598 : _4706;
    assign _258 = _4708;
    always @(posedge _397) begin
        if (_395)
            _425 <= _2598;
        else
            _425 <= _258;
    end
    assign _2430 = _425 < _257;
    assign _2436 = _2430 & _2435;
    assign _2439 = _2436 & _2438;
    assign _4711 = f_pkt_g1 ? _2582 : _2583;
    assign _4713 = f_pkt_g0 ? _3402 : _4711;
    assign _259 = _4713;
    always @(posedge _397) begin
        if (_395)
            _2400 <= _3402;
        else
            _2400 <= _259;
    end
    assign _2426 = _2400 == _3402;
    assign f_pkt_wr0 = f_rmw_go & _2426;
    assign _2424 = ~ f_pkt_wv0;
    assign _2428 = _2424 | f_pkt_wr0;
    assign _2419 = _384 & _382;
    assign f_pkt_push0 = _1067 & _2419;
    assign _2429 = f_pkt_push0 & _2428;
    assign f_pkt_acc0 = _2429 & _2439;
    assign _4717 = f_pkt_acc0 ? _2271 : _4715;
    assign _4719 = f_spec_we ? _2269 : _4717;
    assign _260 = _4719;
    always @(posedge _397) begin
        if (_395)
            f_pkt_wv0 <= _2269;
        else
            f_pkt_wv0 <= _260;
    end
    assign _4286 = _384 & _382;
    assign _4287 = _4286 & f_pkt_wv0;
    assign _4651 = f_pkt_tx_req0 | _4287;
    assign _4652 = ~ _4651;
    assign _4653 = _4267 & _4652;
    assign f_pkt_g1 = _4653 & _4654;
    assign _4720 = f_pkt_g1 & f_pkt_tx_req1;
    assign _4722 = _4672 ? _2269 : _4720;
    assign _4724 = _4687 ? _2269 : _4722;
    assign _261 = _4724;
    always @(posedge _397) begin
        if (_395)
            _4305 <= _2269;
        else
            _4305 <= _261;
    end
    assign _4728 = _4305 ? _452 : _4727;
    assign _262 = _4728;
    always @(posedge _397) begin
        if (_395)
            _4727 <= _431;
        else
            _4727 <= _262;
    end
    assign _263 = _4727;
    assign _4077 = _3889 == _3394;
    assign _4078 = _3886 & _4077;
    always @(posedge _397) begin
        if (_395)
            _4079 <= _431;
        else
            if (_4078)
                _4079 <= _3879;
    end
    assign _4071 = _3889 == _3388;
    assign _4072 = _3886 & _4071;
    always @(posedge _397) begin
        if (_395)
            _4073 <= _431;
        else
            if (_4072)
                _4073 <= _3879;
    end
    assign _4065 = _3889 == _3382;
    assign _4066 = _3886 & _4065;
    always @(posedge _397) begin
        if (_395)
            _4067 <= _431;
        else
            if (_4066)
                _4067 <= _3879;
    end
    assign _4059 = _3889 == _3376;
    assign _4060 = _3886 & _4059;
    always @(posedge _397) begin
        if (_395)
            _4061 <= _431;
        else
            if (_4060)
                _4061 <= _3879;
    end
    assign _4053 = _3889 == _3370;
    assign _4054 = _3886 & _4053;
    always @(posedge _397) begin
        if (_395)
            _4055 <= _431;
        else
            if (_4054)
                _4055 <= _3879;
    end
    assign _4047 = _3889 == _3364;
    assign _4048 = _3886 & _4047;
    always @(posedge _397) begin
        if (_395)
            _4049 <= _431;
        else
            if (_4048)
                _4049 <= _3879;
    end
    assign _4041 = _3889 == _3358;
    assign _4042 = _3886 & _4041;
    always @(posedge _397) begin
        if (_395)
            _4043 <= _431;
        else
            if (_4042)
                _4043 <= _3879;
    end
    assign _4035 = _3889 == _3352;
    assign _4036 = _3886 & _4035;
    always @(posedge _397) begin
        if (_395)
            _4037 <= _431;
        else
            if (_4036)
                _4037 <= _3879;
    end
    assign _4029 = _3889 == _3346;
    assign _4030 = _3886 & _4029;
    always @(posedge _397) begin
        if (_395)
            _4031 <= _431;
        else
            if (_4030)
                _4031 <= _3879;
    end
    assign _4023 = _3889 == _3340;
    assign _4024 = _3886 & _4023;
    always @(posedge _397) begin
        if (_395)
            _4025 <= _431;
        else
            if (_4024)
                _4025 <= _3879;
    end
    assign _4017 = _3889 == _3334;
    assign _4018 = _3886 & _4017;
    always @(posedge _397) begin
        if (_395)
            _4019 <= _431;
        else
            if (_4018)
                _4019 <= _3879;
    end
    assign _4011 = _3889 == _3328;
    assign _4012 = _3886 & _4011;
    always @(posedge _397) begin
        if (_395)
            _4013 <= _431;
        else
            if (_4012)
                _4013 <= _3879;
    end
    assign _4005 = _3889 == _3322;
    assign _4006 = _3886 & _4005;
    always @(posedge _397) begin
        if (_395)
            _4007 <= _431;
        else
            if (_4006)
                _4007 <= _3879;
    end
    assign _3999 = _3889 == _3316;
    assign _4000 = _3886 & _3999;
    always @(posedge _397) begin
        if (_395)
            _4001 <= _431;
        else
            if (_4000)
                _4001 <= _3879;
    end
    assign _3993 = _3889 == _3310;
    assign _3994 = _3886 & _3993;
    always @(posedge _397) begin
        if (_395)
            _3995 <= _431;
        else
            if (_3994)
                _3995 <= _3879;
    end
    assign _3987 = _3889 == _3304;
    assign _3988 = _3886 & _3987;
    always @(posedge _397) begin
        if (_395)
            _3989 <= _431;
        else
            if (_3988)
                _3989 <= _3879;
    end
    assign _3981 = _3889 == _3298;
    assign _3982 = _3886 & _3981;
    always @(posedge _397) begin
        if (_395)
            _3983 <= _431;
        else
            if (_3982)
                _3983 <= _3879;
    end
    assign _3975 = _3889 == _3292;
    assign _3976 = _3886 & _3975;
    always @(posedge _397) begin
        if (_395)
            _3977 <= _431;
        else
            if (_3976)
                _3977 <= _3879;
    end
    assign _3969 = _3889 == _3286;
    assign _3970 = _3886 & _3969;
    always @(posedge _397) begin
        if (_395)
            _3971 <= _431;
        else
            if (_3970)
                _3971 <= _3879;
    end
    assign _3963 = _3889 == _3280;
    assign _3964 = _3886 & _3963;
    always @(posedge _397) begin
        if (_395)
            _3965 <= _431;
        else
            if (_3964)
                _3965 <= _3879;
    end
    assign _3957 = _3889 == _3274;
    assign _3958 = _3886 & _3957;
    always @(posedge _397) begin
        if (_395)
            _3959 <= _431;
        else
            if (_3958)
                _3959 <= _3879;
    end
    assign _3951 = _3889 == _3268;
    assign _3952 = _3886 & _3951;
    always @(posedge _397) begin
        if (_395)
            _3953 <= _431;
        else
            if (_3952)
                _3953 <= _3879;
    end
    assign _3945 = _3889 == _3262;
    assign _3946 = _3886 & _3945;
    always @(posedge _397) begin
        if (_395)
            _3947 <= _431;
        else
            if (_3946)
                _3947 <= _3879;
    end
    assign _3939 = _3889 == _3256;
    assign _3940 = _3886 & _3939;
    always @(posedge _397) begin
        if (_395)
            _3941 <= _431;
        else
            if (_3940)
                _3941 <= _3879;
    end
    assign _3933 = _3889 == _3250;
    assign _3934 = _3886 & _3933;
    always @(posedge _397) begin
        if (_395)
            _3935 <= _431;
        else
            if (_3934)
                _3935 <= _3879;
    end
    assign _3927 = _3889 == _3244;
    assign _3928 = _3886 & _3927;
    always @(posedge _397) begin
        if (_395)
            _3929 <= _431;
        else
            if (_3928)
                _3929 <= _3879;
    end
    assign _3921 = _3889 == _3238;
    assign _3922 = _3886 & _3921;
    always @(posedge _397) begin
        if (_395)
            _3923 <= _431;
        else
            if (_3922)
                _3923 <= _3879;
    end
    assign _3915 = _3889 == _3232;
    assign _3916 = _3886 & _3915;
    always @(posedge _397) begin
        if (_395)
            _3917 <= _431;
        else
            if (_3916)
                _3917 <= _3879;
    end
    assign _3909 = _3889 == _3226;
    assign _3910 = _3886 & _3909;
    always @(posedge _397) begin
        if (_395)
            _3911 <= _431;
        else
            if (_3910)
                _3911 <= _3879;
    end
    assign _3903 = _3889 == _3220;
    assign _3904 = _3886 & _3903;
    always @(posedge _397) begin
        if (_395)
            _3905 <= _431;
        else
            if (_3904)
                _3905 <= _3879;
    end
    assign _3897 = _3889 == _2511;
    assign _3898 = _3886 & _3897;
    always @(posedge _397) begin
        if (_395)
            _3899 <= _431;
        else
            if (_3898)
                _3899 <= _3879;
    end
    assign _4730 = _3889 + _2511;
    assign _4731 = _3886 ? _4730 : _3889;
    assign _264 = _4731;
    always @(posedge _397) begin
        if (_395)
            _3889 <= _2509;
        else
            _3889 <= _264;
    end
    assign _3891 = _3889 == _2509;
    assign _3892 = _3886 & _3891;
    assign f_pkt_pd0 = _1022 ? _4219 : g_byte_0;
    assign _4738 = _1104 & _1183;
    assign _4739 = _4738 ? f_pkt_pd1 : _4736;
    assign _4737 = _4733 ? f_pkt_pd1 : _4736;
    assign _4740 = _1187 ? _4739 : _4737;
    assign _265 = _4740;
    always @(posedge _397) begin
        if (_395)
            _4736 <= _431;
        else
            _4736 <= _265;
    end
    assign f_pkt_pd1 = _1135 ? _4206 : g_byte;
    assign _4862 = _1104 ? _4736 : f_pkt_pd1;
    assign _4809 = _4808 ? f_eng_d : _4745;
    assign _4807 = _4742 ? f_eng_d : _4745;
    assign _4810 = _2161 ? _4809 : _4807;
    assign _266 = _4810;
    always @(posedge _397) begin
        if (_395)
            _4745 <= _431;
        else
            _4745 <= _266;
    end
    assign _4798 = f_rx_sr[0:0];
    assign _4800 = { _4798,
                     _2578 };
    assign _4796 = f_rx_sr[7:7];
    assign _4797 = { _2578,
                     _4796 };
    assign _4801 = f_rx_msb ? _4800 : _4797;
    assign _4791 = f_rx_sr[1:0];
    assign _4793 = { _4791,
                     _3874 };
    assign _4789 = f_rx_sr[7:6];
    assign _4790 = { _3874,
                     _4789 };
    assign _4794 = f_rx_msb ? _4793 : _4790;
    assign _4784 = f_rx_sr[2:0];
    assign _4786 = { _4784,
                     _2509 };
    assign _4782 = f_rx_sr[7:5];
    assign _4783 = { _2509,
                     _4782 };
    assign _4787 = f_rx_msb ? _4786 : _4783;
    assign _4777 = f_rx_sr[3:0];
    assign _4779 = { _4777,
                     _2521 };
    assign _4775 = f_rx_sr[7:4];
    assign _4776 = { _2521,
                     _4775 };
    assign _4780 = f_rx_msb ? _4779 : _4776;
    assign _4770 = f_rx_sr[4:0];
    assign _4772 = { _4770,
                     _668 };
    assign _4768 = f_rx_sr[7:3];
    assign _4769 = { _668,
                     _4768 };
    assign _4773 = f_rx_msb ? _4772 : _4769;
    assign _4763 = f_rx_sr[5:0];
    assign _4765 = { _4763,
                     _3402 };
    assign _4761 = f_rx_sr[7:2];
    assign _4762 = { _3402,
                     _4761 };
    assign _4766 = f_rx_msb ? _4765 : _4762;
    assign _4756 = f_rx_sr[6:0];
    assign _4758 = { _4756,
                     _2269 };
    assign _4754 = f_rx_sr[7:1];
    assign _4755 = { _2269,
                     _4754 };
    assign _4759 = f_rx_msb ? _4758 : _4755;
    assign _4814 = f_a_rx_op == _2583;
    assign _4816 = _4814 ? _2271 : f_rx_msb;
    assign _4812 = f_a_rx_op == _2582;
    assign _4818 = _4812 ? _2269 : _4816;
    assign _4819 = f_act_en ? _4818 : f_rx_msb;
    assign _267 = _4819;
    always @(posedge _397) begin
        if (_395)
            f_rx_msb <= _2269;
        else
            f_rx_msb <= _267;
    end
    assign _4752 = f_rx_msb ? f_rx_sr : f_rx_sr;
    assign _4747 = _2178 - f_rx_n;
    assign _4748 = _4747[2:0];
    always @* begin
        case (_4748)
        0:
            _4802 <= _4752;
        1:
            _4802 <= _4759;
        2:
            _4802 <= _4766;
        3:
            _4802 <= _4773;
        4:
            _4802 <= _4780;
        5:
            _4802 <= _4787;
        6:
            _4802 <= _4794;
        default:
            _4802 <= _4801;
        endcase
    end
    assign _4831 = f_rx_sr[6:0];
    assign _4832 = { _4831,
                     _4828 };
    assign _4829 = f_rx_sr[7:1];
    assign _4827 = _1250[7:7];
    assign _4826 = _1250[6:6];
    assign _4825 = _1250[5:5];
    assign _4824 = _1250[4:4];
    assign _4823 = _1250[3:3];
    assign _4822 = _1250[2:2];
    assign _4821 = _1250[1:1];
    assign _4820 = _1250[0:0];
    always @* begin
        case (_2140)
        0:
            _4828 <= _4820;
        1:
            _4828 <= _4821;
        2:
            _4828 <= _4822;
        3:
            _4828 <= _4823;
        4:
            _4828 <= _4824;
        5:
            _4828 <= _4825;
        6:
            _4828 <= _4826;
        default:
            _4828 <= _4827;
        endcase
    end
    assign _4830 = { _4828,
                     _4829 };
    always @* begin
        case (f_a_rx_op)
        0:
            _4833 <= f_rx_sr;
        1:
            _4833 <= _4830;
        2:
            _4833 <= _4832;
        default:
            _4833 <= f_rx_sr;
        endcase
    end
    assign _4834 = f_act_en ? _4833 : f_rx_sr;
    assign _268 = _4834;
    always @(posedge _397) begin
        if (_395)
            f_rx_sr <= _431;
        else
            f_rx_sr <= _268;
    end
    assign _4803 = f_partial ? _4802 : f_rx_sr;
    always @(posedge _397) begin
        if (_395)
            f_eng_d <= _431;
        else
            f_eng_d <= _4803;
    end
    assign _4808 = _1219 & f_eng_push;
    assign _4859 = _4808 ? _1219 : _2269;
    assign _4741 = ~ _1219;
    assign _4742 = _4741 & f_eng_push;
    assign _4857 = _4742 ? _2271 : _1219;
    assign _4852 = f_rx_n + _3126;
    assign _4849 = f_rx_n == _2178;
    assign _4850 = ~ _4849;
    assign _4853 = _4850 ? _4852 : f_rx_n;
    assign _4845 = f_rx_n + _3126;
    assign _4842 = f_rx_n == _2178;
    assign _4843 = ~ _4842;
    assign _4846 = _4843 ? _4845 : f_rx_n;
    assign _4838 = f_a_rx_op == _2498;
    assign _4840 = _4838 ? _2521 : f_rx_n;
    assign _4836 = f_a_rx_op == _2583;
    assign _4847 = _4836 ? _4846 : _4840;
    assign _4835 = f_a_rx_op == _2582;
    assign _4854 = _4835 ? _4853 : _4847;
    assign _4855 = f_act_en ? _4854 : f_rx_n;
    assign _269 = _4855;
    always @(posedge _397) begin
        if (_395)
            f_rx_n <= _2521;
        else
            f_rx_n <= _269;
    end
    assign _2148 = f_rx_n == _2521;
    assign _2149 = ~ _2148;
    assign _2139 = _1683[102:100];
    assign _2138 = _1677[102:100];
    assign _2137 = _1671[102:100];
    assign _2136 = _1246[102:100];
    always @* begin
        case (f_winner)
        0:
            _2140 <= _2136;
        1:
            _2140 <= _2137;
        2:
            _2140 <= _2138;
        default:
            _2140 <= _2139;
        endcase
    end
    assign _2141 = _2140[0:0];
    assign _2135 = ~ f_entry_now;
    assign f_partial = _2135 & _2141;
    assign _2143 = ~ f_partial;
    assign _2150 = _2143 | _2149;
    assign _2128 = _1683[97:96];
    assign _2127 = _1677[97:96];
    assign _2126 = _1671[97:96];
    assign _2125 = _1246[97:96];
    always @* begin
        case (f_winner)
        0:
            _2129 <= _2125;
        1:
            _2129 <= _2126;
        2:
            _2129 <= _2127;
        default:
            _2129 <= _2128;
        endcase
    end
    assign f_a_rx_op = f_entry_now ? _3402 : _2129;
    assign _2133 = f_a_rx_op == _2498;
    assign _2134 = f_act_en & _2133;
    assign _2151 = _2134 & _2150;
    always @(posedge _397) begin
        if (_395)
            f_eng_push <= _2269;
        else
            f_eng_push <= _2151;
    end
    assign _2160 = _1219 | f_eng_push;
    assign _2157 = _1104 | _1183;
    assign _2158 = ~ _2157;
    assign _2156 = ~ _1070;
    assign _2159 = _2156 & _2158;
    assign _2161 = _2159 & _2160;
    assign _4860 = _2161 ? _4859 : _4857;
    assign _270 = _4860;
    always @(posedge _397) begin
        if (_395)
            _1219 <= _2269;
        else
            _1219 <= _270;
    end
    assign _4861 = _1219 ? _4745 : f_eng_d;
    assign _4863 = _1187 ? _4862 : _4861;
    assign _4864 = _1070 ? f_pkt_pd0 : _4863;
    assign _271 = _4864;
    assign _272 = _271;
    assign _274 = host_tx_data;
    assign _3879 = _330 ? _272 : _274;
    always @(posedge _397) begin
        if (_395)
            _3893 <= _431;
        else
            if (_3892)
                _3893 <= _3879;
    end
    assign _4870 = _3878 + _2511;
    assign _4867 = ~ _1587;
    assign _2262 = ~ _325;
    assign _2263 = _311 & _2262;
    assign _2264 = ~ _2263;
    assign _2265 = _2261 & _2264;
    assign _2246 = ~ _382;
    assign _2247 = _384 & _2246;
    assign _2248 = ~ _2247;
    assign _2249 = _2245 & _2248;
    assign _2266 = _2249 | _2265;
    assign _2231 = _2227 == _2583;
    assign _2226 = _1328[28:27];
    assign _2224 = _1683[95:94];
    assign _2223 = _1677[95:94];
    assign _2222 = _1671[95:94];
    assign _2221 = _1246[95:94];
    always @* begin
        case (f_winner)
        0:
            _2225 <= _2221;
        1:
            _2225 <= _2222;
        2:
            _2225 <= _2223;
        default:
            _2225 <= _2224;
        endcase
    end
    assign _2227 = f_entry_now ? _2226 : _2225;
    assign _2229 = _2227 == _2582;
    assign _2232 = _2229 | _2231;
    assign _4865 = f_act_en & _2232;
    assign _4866 = _4865 | _2266;
    assign _275 = _4866;
    assign _4868 = _275 & _4867;
    assign _4871 = _4868 ? _4870 : _3878;
    assign _276 = _4871;
    always @(posedge _397) begin
        if (_395)
            _3878 <= _2509;
        else
            _3878 <= _276;
    end
    always @* begin
        case (_3878)
        0:
            _4080 <= _3893;
        1:
            _4080 <= _3899;
        2:
            _4080 <= _3905;
        3:
            _4080 <= _3911;
        4:
            _4080 <= _3917;
        5:
            _4080 <= _3923;
        6:
            _4080 <= _3929;
        7:
            _4080 <= _3935;
        8:
            _4080 <= _3941;
        9:
            _4080 <= _3947;
        10:
            _4080 <= _3953;
        11:
            _4080 <= _3959;
        12:
            _4080 <= _3965;
        13:
            _4080 <= _3971;
        14:
            _4080 <= _3977;
        15:
            _4080 <= _3983;
        16:
            _4080 <= _3989;
        17:
            _4080 <= _3995;
        18:
            _4080 <= _4001;
        19:
            _4080 <= _4007;
        20:
            _4080 <= _4013;
        21:
            _4080 <= _4019;
        22:
            _4080 <= _4025;
        23:
            _4080 <= _4031;
        24:
            _4080 <= _4037;
        25:
            _4080 <= _4043;
        26:
            _4080 <= _4049;
        27:
            _4080 <= _4055;
        28:
            _4080 <= _4061;
        29:
            _4080 <= _4067;
        30:
            _4080 <= _4073;
        default:
            _4080 <= _4079;
        endcase
    end
    assign _4505 = ~ _325;
    assign _4506 = _311 & _4505;
    assign _4507 = _4506 ? _263 : _4080;
    assign _277 = _4300;
    assign _2258 = ~ _277;
    assign _2256 = ~ _325;
    assign _2257 = _311 & _2256;
    assign _2259 = _2257 ? _2258 : _1587;
    assign _4509 = _2259 ? _1093 : _4507;
    assign _4204 = g_byte[7:1];
    assign _4205 = { _954,
                     _4204 };
    assign _4202 = g_byte[6:0];
    assign _4203 = { _4202,
                     _954 };
    assign _4206 = _280 ? _4205 : _4203;
    assign _4876 = _1129 ? _4206 : _4875;
    assign _4877 = _1120 ? _4876 : _4875;
    assign _4878 = _1105 ? _4877 : _4875;
    assign _4879 = _963 ? _4875 : _4878;
    assign _4872 = g_data_left ? _4510 : g_byte;
    assign _4873 = _936 ? g_byte : _4872;
    assign _4874 = _1162 ? _4873 : g_byte;
    assign _4875 = _1154 ? _4874 : g_byte;
    assign _4880 = _906 ? _4879 : _4875;
    assign _278 = _4880;
    always @(posedge _397) begin
        if (_395)
            g_byte <= _431;
        else
            g_byte <= _278;
    end
    assign _4510 = _2254 ? _4509 : g_byte;
    assign _4511 = _4510[0:0];
    assign _4519 = { _4511,
                     _4512,
                     _4513,
                     _4514,
                     _4515,
                     _4516,
                     _4517,
                     _4518 };
    assign _280 = host_lane1_lsb_first;
    assign _4520 = _280 ? _4510 : _4519;
    assign _4521 = _4520[0:0];
    assign _4888 = g_bitpos + _709;
    assign _4889 = _1129 ? _4888 : _4886;
    assign _4890 = _1120 ? _4889 : _4886;
    assign _4891 = _1105 ? _4890 : _4886;
    assign _4892 = _963 ? _4886 : _4891;
    assign _4882 = g_bitpos + _709;
    assign _4883 = g_data_left ? _4882 : g_bitpos;
    assign _4884 = _936 ? g_bitpos : _4883;
    assign _4885 = _1162 ? _4884 : g_bitpos;
    assign _4886 = _1154 ? _4885 : g_bitpos;
    assign _4893 = _906 ? _4892 : _4886;
    assign _4895 = _720 ? _668 : _4893;
    assign _281 = _4895;
    always @(posedge _397) begin
        if (_395)
            g_bitpos <= _668;
        else
            g_bitpos <= _281;
    end
    always @* begin
        case (g_bitpos)
        0:
            _4529 <= _4521;
        1:
            _4529 <= _4522;
        2:
            _4529 <= _4523;
        3:
            _4529 <= _4524;
        4:
            _4529 <= _4525;
        5:
            _4529 <= _4526;
        6:
            _4529 <= _4527;
        default:
            _4529 <= _4528;
        endcase
    end
    assign _283 = host_lane1_crc_inv;
    assign _285 = host_lane1_init;
    assign _4948 = g_crc[30:0];
    assign _4950 = { _4948,
                     _2269 };
    assign _4941 = g_crc[31:31];
    assign _4942 = _954 ^ _4941;
    assign _4944 = _4942 ? _294 : _2626;
    assign _4938 = g_crc[30:0];
    assign _4940 = { _4938,
                     _2269 };
    assign _4945 = _4940 ^ _4944;
    assign _287 = host_lane1_len_pos;
    assign _4934 = g_cnt[5:0];
    assign _4935 = _4934 < _287;
    assign _4936 = ~ _4935;
    assign _4929 = g_cnt[15:6];
    assign _4931 = _4929 == _2550;
    assign _4932 = ~ _4931;
    assign _289 = host_lane1_crc_resid;
    assign _4928 = ~ _289;
    assign _4933 = _4928 | _4932;
    assign _4937 = _4933 | _4936;
    assign _4946 = _4937 ? _4945 : _4927;
    assign _4947 = _1120 ? _4946 : _4927;
    assign _291 = host_lane1_crc_width;
    assign _4905 = g_left - _3764;
    assign _4906 = _3741 ? _4905 : _4903;
    assign _4907 = _1105 ? _4906 : _4903;
    assign _4908 = _963 ? _4903 : _4907;
    assign _4899 = g_left - _3764;
    assign _4900 = g_data_left ? g_left : _4899;
    assign _4901 = _936 ? g_left : _4900;
    assign _4902 = _1162 ? _4901 : g_left;
    assign _4903 = _1154 ? _4902 : g_left;
    assign _4909 = _906 ? _4908 : _4903;
    assign _4910 = _4897 ? _291 : _4909;
    assign _4912 = _720 ? _3874 : _4910;
    assign _292 = _4912;
    always @(posedge _397) begin
        if (_395)
            g_left <= _3874;
        else
            g_left <= _292;
    end
    assign _1160 = g_left == _3874;
    assign _1161 = ~ _1160;
    assign _3739 = ~ g_data_left;
    assign _3738 = _906 & _1105;
    assign _3740 = _3738 & _3739;
    assign _3741 = _3740 & _1161;
    assign _4951 = _3741 ? _4950 : _4947;
    assign _1105 = ~ _936;
    assign _4952 = _1105 ? _4951 : _4927;
    assign _4953 = _963 ? _4927 : _4952;
    assign _294 = host_lane1_poly;
    assign _4919 = g_crc[31:31];
    assign _4920 = _4531 ^ _4919;
    assign _4922 = _4920 ? _294 : _2626;
    assign _4916 = g_crc[30:0];
    assign _4918 = { _4916,
                     _2269 };
    assign _4923 = _4918 ^ _4922;
    assign _4913 = g_crc[30:0];
    assign _4915 = { _4913,
                     _2269 };
    assign _4924 = g_data_left ? _4923 : _4915;
    assign _4925 = _936 ? g_crc : _4924;
    assign _4926 = _1162 ? _4925 : g_crc;
    assign _4927 = _1154 ? _4926 : g_crc;
    assign _4954 = _906 ? _4953 : _4927;
    assign _4955 = _720 ? _285 : _4954;
    assign _4957 = _718 ? _2626 : _4955;
    assign _295 = _4957;
    always @(posedge _397) begin
        if (_395)
            g_crc <= _2626;
        else
            g_crc <= _295;
    end
    assign _3745 = g_crc[31:31];
    assign _3746 = _3745 ^ _283;
    assign _4530 = g_data_left ? _4529 : _3746;
    assign _4531 = _936 ? _960 : _4530;
    assign _4958 = _1162 ? _4531 : g_last;
    assign _4959 = _1154 ? _4958 : g_last;
    assign _4961 = _906 ? _4960 : _4959;
    assign _4963 = _720 ? _2271 : _4961;
    assign _296 = _4963;
    always @(posedge _397) begin
        if (_395)
            g_last <= vdd;
        else
            g_last <= _296;
    end
    assign _959 = ~ g_last;
    assign _956 = _303 == _2582;
    assign _960 = _956 ? _959 : gnd;
    assign _4965 = _319 == _2582;
    assign _4966 = _4965 ? _738 : g_prev;
    assign _4967 = _906 ? _4966 : g_prev;
    assign _4969 = _720 ? _2271 : _4967;
    assign _297 = _4969;
    always @(posedge _397) begin
        if (_395)
            g_prev <= vdd;
        else
            g_prev <= _297;
    end
    assign _953 = _738 == g_prev;
    assign _4970 = _835 ? _738 : _949;
    assign _4971 = _906 ? _949 : _4970;
    assign _298 = _4971;
    always @(posedge _397) begin
        if (_395)
            _949 <= _2269;
        else
            _949 <= _298;
    end
    assign _945 = ~ _835;
    assign _4973 = _835 ? _2271 : _943;
    assign _4975 = _906 ? _2269 : _4973;
    assign _4977 = _720 ? _2269 : _4975;
    assign _299 = _4977;
    always @(posedge _397) begin
        if (_395)
            _943 <= _2269;
        else
            _943 <= _299;
    end
    assign _939 = ~ _321;
    assign _940 = _749 & _939;
    assign _944 = _940 & _943;
    assign _946 = _944 & _945;
    assign _950 = _946 ? _949 : _738;
    assign _938 = _319 == _2582;
    assign _954 = _938 ? _953 : _950;
    assign _961 = _954 == _960;
    assign _962 = ~ _961;
    assign _963 = _936 & _962;
    assign _4988 = _963 ? _4983 : _4987;
    assign _4979 = g_cnt + _5579;
    assign _4980 = g_data_left ? _4979 : g_cnt;
    assign _4981 = _936 ? g_cnt : _4980;
    assign _4982 = _1162 ? _4981 : g_cnt;
    assign _4983 = _1154 ? _4982 : g_cnt;
    assign _4989 = _906 ? _4988 : _4983;
    assign _4991 = _720 ? _2099 : _4989;
    assign _300 = _4991;
    always @(posedge _397) begin
        if (_395)
            g_cnt <= _2099;
        else
            g_cnt <= _300;
    end
    assign g_data_left = g_cnt < _1118;
    assign _1155 = _936 | g_data_left;
    assign _1162 = _1155 | _1161;
    assign _5008 = _1162 ? _5007 : g_run;
    assign _5009 = _1154 ? _5008 : g_run;
    assign _5027 = _906 ? _5026 : _5009;
    assign _5029 = _720 ? _668 : _5027;
    assign _301 = _5029;
    always @(posedge _397) begin
        if (_395)
            g_run <= _668;
        else
            g_run <= _301;
    end
    assign _935 = g_run == _230;
    assign _303 = host_lane1_stuff;
    assign _930 = _303 == _3402;
    assign _931 = ~ _930;
    assign _936 = _931 & _935;
    assign _2250 = ~ _936;
    assign _2251 = _2250 & g_data_left;
    assign _2254 = _2251 & _2253;
    assign _902 = ~ _896;
    assign _903 = _899 & _902;
    always @(posedge _397) begin
        if (_395)
            _899 <= _2269;
        else
            _899 <= _896;
    end
    assign _900 = ~ _899;
    assign _892 = _467[7:7];
    assign _891 = _467[6:6];
    assign _890 = _467[5:5];
    assign _889 = _467[4:4];
    assign _888 = _467[3:3];
    assign _887 = _467[2:2];
    assign _886 = _467[1:1];
    assign _885 = _467[0:0];
    assign _305 = host_lane1_clk_pin;
    always @* begin
        case (_305)
        0:
            _893 <= _885;
        1:
            _893 <= _886;
        2:
            _893 <= _887;
        3:
            _893 <= _888;
        4:
            _893 <= _889;
        5:
            _893 <= _890;
        6:
            _893 <= _891;
        default:
            _893 <= _892;
        endcase
    end
    always @(posedge _397) begin
        if (_395)
            _896 <= _2269;
        else
            _896 <= _893;
    end
    assign _901 = _896 & _900;
    assign _307 = host_lane1_clk_edge;
    assign _904 = _307 ? _903 : _901;
    assign _1150 = g_ph == _2099;
    assign _860 = _835 & _859;
    assign _861 = _860 & g_hoff;
    assign _1147 = ~ _861;
    assign _1146 = ~ _855;
    assign _1148 = _1146 & _1147;
    assign _1151 = _1148 & _1150;
    assign _1152 = _752 ? vdd : _1151;
    assign _1153 = _321 ? _904 : _1152;
    assign _1144 = ~ _325;
    assign _1143 = _725 | _1142;
    assign _1145 = _1143 & _1144;
    assign _1154 = _1145 & _1153;
    assign _2255 = _1154 & _2254;
    assign _2261 = _2255 & _2260;
    assign _5030 = ~ _325;
    assign _5031 = _311 & _5030;
    assign _5032 = _5031 & _2261;
    assign _5036 = _5032 ? _2269 : _5034;
    assign _4672 = _379 == _2333;
    assign _5038 = _4672 ? _2269 : _5036;
    assign _4685 = _379 == _671;
    assign _4683 = _379 == _2332;
    assign _4686 = _4683 | _4685;
    assign _4687 = _4686 | _404;
    assign _5040 = _4687 ? _2269 : _5038;
    assign _308 = _5040;
    always @(posedge _397) begin
        if (_395)
            _4300 <= _2269;
        else
            _4300 <= _308;
    end
    assign _5042 = _4300 | _5041;
    assign _309 = _5042;
    assign _1139 = ~ _325;
    assign _311 = host_pkt1_en;
    assign _1140 = _311 & _1139;
    assign _1141 = _747 & _1140;
    assign _1142 = _1141 & _309;
    assign _4559 = _747 & _745;
    assign _4558 = _725 | _755;
    assign _4560 = _4558 | _4559;
    assign _4561 = _4560 | _1142;
    assign _4563 = _4561 & _4562;
    assign _5053 = _4563 ? _5052 : g_ph;
    assign _5055 = _720 ? _2099 : _5053;
    assign _312 = _5055;
    always @(posedge _397) begin
        if (_395)
            g_ph <= _2099;
        else
            g_ph <= _312;
    end
    assign _856 = g_ph < _841;
    assign _786 = _522[7:7];
    assign _785 = _522[6:6];
    assign _784 = _522[5:5];
    assign _783 = _522[4:4];
    assign _782 = _522[3:3];
    assign _781 = _522[2:2];
    assign _780 = _522[1:1];
    assign _779 = _522[0:0];
    always @* begin
        case (_317)
        0:
            _787 <= _779;
        1:
            _787 <= _780;
        2:
            _787 <= _781;
        3:
            _787 <= _782;
        4:
            _787 <= _783;
        5:
            _787 <= _784;
        6:
            _787 <= _785;
        default:
            _787 <= _786;
        endcase
    end
    always @(posedge _397) begin
        if (_395)
            _790 <= _2269;
        else
            _790 <= _787;
    end
    assign _791 = _790 == _738;
    assign _810 = ~ g_hoff;
    assign _811 = _810 & _791;
    assign _859 = _811 ? _858 : _856;
    assign _850 = _815[17:0];
    assign _848 = _815[18:18];
    assign _849 = ~ _848;
    assign _851 = { _849,
                    _850 };
    assign _846 = _843[17:0];
    assign _837 = _315[15:1];
    assign _838 = { _2269,
                    _837 };
    always @(posedge _397) begin
        if (_395)
            _841 <= _2099;
        else
            _841 <= _838;
    end
    assign _843 = { gnd,
                    _841,
                    _2582 };
    assign _844 = _843[18:18];
    assign _845 = ~ _844;
    assign _847 = { _845,
                    _846 };
    assign _852 = _847 < _851;
    assign _5056 = _852 | _859;
    assign _5057 = _835 & _5056;
    assign _5062 = _5057 ? _5061 : _5060;
    assign _5064 = _720 ? _2269 : _5062;
    assign _313 = _5064;
    always @(posedge _397) begin
        if (_395)
            g_hoff <= _2269;
        else
            g_hoff <= _313;
    end
    assign _793 = g_hoff & _792;
    assign _809 = _793 ? _808 : _807;
    assign _815 = { _809,
                    _814,
                    vdd };
    assign _816 = _815[18:18];
    assign _817 = ~ _816;
    assign _819 = { _817,
                    _818 };
    assign _774 = _771[17:0];
    assign _767 = { _668,
                    _315 };
    assign _315 = host_lane1_div_int;
    assign _760 = _315[15:1];
    assign _761 = { _2269,
                    _760 };
    assign _762 = { _668,
                    _761 };
    assign _763 = _762[16:0];
    assign _765 = { _763,
                    _3402 };
    assign _768 = _765 - _767;
    always @(posedge _397) begin
        if (_395)
            _771 <= _572;
        else
            _771 <= _768;
    end
    assign _772 = _771[18:18];
    assign _773 = ~ _772;
    assign _775 = { _773,
                    _774 };
    assign _820 = _775 < _819;
    assign _834 = _820 & _833;
    assign _755 = g_mode == _2498;
    assign _756 = _725 | _755;
    assign _753 = _745 & _749;
    assign _757 = _753 & _756;
    assign _835 = _757 & _834;
    assign _853 = _835 & _852;
    assign _855 = _853 & _854;
    assign _881 = _855 ? _880 : _879;
    assign _749 = _319 == _2583;
    assign _750 = ~ _749;
    assign _747 = g_mode == _2582;
    assign _751 = _747 | _750;
    assign _744 = ~ _321;
    always @(posedge _397) begin
        if (_395)
            _741 <= _2269;
        else
            _741 <= _738;
    end
    assign _734 = _467[7:7];
    assign _733 = _467[6:6];
    assign _732 = _467[5:5];
    assign _731 = _467[4:4];
    assign _730 = _467[3:3];
    assign _729 = _467[2:2];
    assign _728 = _467[1:1];
    assign _727 = _467[0:0];
    assign _317 = host_lane1_data_pin;
    always @* begin
        case (_317)
        0:
            _735 <= _727;
        1:
            _735 <= _728;
        2:
            _735 <= _729;
        3:
            _735 <= _730;
        4:
            _735 <= _731;
        5:
            _735 <= _732;
        6:
            _735 <= _733;
        default:
            _735 <= _734;
        endcase
    end
    always @(posedge _397) begin
        if (_395)
            _738 <= _2269;
        else
            _738 <= _735;
    end
    assign _742 = _738 ^ _741;
    assign _743 = _325 & _742;
    assign _745 = _743 & _744;
    assign _752 = _745 & _751;
    assign _884 = _752 ? _883 : _881;
    assign _905 = _321 ? _904 : _884;
    assign _319 = host_lane1_code;
    assign _913 = _319 == _2583;
    assign _914 = ~ _913;
    assign _321 = host_lane1_clk_pin_en;
    assign _910 = ~ _321;
    assign _323 = host_lane1_readback;
    assign _325 = host_lane1_dir;
    assign _907 = ~ _325;
    assign _908 = _725 & _907;
    assign _909 = _908 & _323;
    assign _911 = _909 & _910;
    assign _915 = _911 & _914;
    assign _916 = _915 & _905;
    assign _921 = _916 & _920;
    assign _5074 = _921 ? _3402 : _5072;
    assign _5126 = _906 ? _5125 : _5074;
    assign _1137 = _379 == _2332;
    assign _5128 = _1137 ? _3402 : _5126;
    assign _4897 = _379 == _2331;
    assign _5135 = _4897 ? _5134 : _5128;
    assign _720 = _379 == _2333;
    assign _5142 = _720 ? _5141 : _5135;
    assign _717 = _379 == _671;
    assign _718 = _717 | _404;
    assign _5144 = _718 ? _3402 : _5142;
    assign _326 = _5144;
    always @(posedge _397) begin
        if (_395)
            g_mode <= _3402;
        else
            g_mode <= _326;
    end
    assign _725 = g_mode == _2583;
    assign _726 = _725 & _325;
    assign _906 = _726 & _905;
    assign _1106 = _906 & _1105;
    assign _1120 = _1106 & g_data_left;
    assign _1129 = _1120 & _1128;
    assign _1135 = _1129 & _1134;
    assign _1180 = _1135 | _1179;
    assign _1183 = _1180 & _1182;
    assign _4732 = ~ _1104;
    assign _4733 = _4732 & _1183;
    assign _5146 = _4733 ? _2271 : _1104;
    assign _5149 = _1187 ? _5148 : _5146;
    assign _327 = _5149;
    always @(posedge _397) begin
        if (_395)
            _1104 <= _2269;
        else
            _1104 <= _327;
    end
    assign _1186 = _1104 | _1183;
    assign _1185 = ~ _1070;
    assign _1187 = _1185 & _1186;
    assign _1068 = _384 & _382;
    assign _1069 = ~ _1068;
    assign _1062 = ~ _1022;
    assign _1056 = g_bitpos_0 + _709;
    assign _1051 = ~ _681;
    assign g_tx_bit_0 = _1041 & _1049;
    assign _1052 = g_tx_bit_0 & _1051;
    assign _1053 = _1052 & g_data_left_0;
    assign _1054 = _1016 | _1053;
    assign _1057 = _1054 ? _1056 : g_bitpos_0;
    assign _1059 = _1057 == _668;
    assign _1060 = ~ _1059;
    assign _1025 = _1024 & _382;
    assign _1061 = _1025 & _1060;
    assign _1063 = _1061 & _1062;
    always @(posedge _397) begin
        if (_395)
            _1066 <= _2269;
        else
            _1066 <= _1063;
    end
    assign _1021 = g_bitpos_0 == _2331;
    assign _1022 = _1016 & _1021;
    assign _1067 = _1022 | _1066;
    assign _1070 = _1067 & _1069;
    assign _3862 = _1070 | _1187;
    assign _329 = host_rx_to_tx;
    assign _3863 = _329 & _3862;
    assign _330 = _3863;
    assign _3884 = _330 | _3883;
    assign _3886 = _3884 & _3885;
    assign _5150 = _3886 ^ _4868;
    assign _5156 = _5150 ? _5155 : _331;
    always @(posedge _397) begin
        if (_395)
            _5159 <= _3874;
        else
            _5159 <= _5156;
    end
    assign _331 = _5159;
    assign _1587 = _331 == _3874;
    assign _2240 = ~ _382;
    assign _2241 = _384 & _2240;
    assign _2243 = _2241 ? _2242 : _1587;
    assign _4341 = _2243 ? _1093 : _4339;
    assign _4217 = g_byte_0[7:1];
    assign _4218 = { _699,
                     _4217 };
    assign _4215 = g_byte_0[6:0];
    assign _4216 = { _4215,
                     _699 };
    assign _4219 = _334 ? _4218 : _4216;
    assign _5164 = _1016 ? _4219 : _5163;
    assign _5165 = _1007 ? _5164 : _5163;
    assign _5166 = _992 ? _5165 : _5163;
    assign _5167 = _708 ? _5163 : _5166;
    assign _5160 = g_data_left_0 ? _4342 : g_byte_0;
    assign _5161 = _681 ? g_byte_0 : _5160;
    assign _5162 = _1049 ? _5161 : g_byte_0;
    assign _5163 = _1041 ? _5162 : g_byte_0;
    assign _5168 = _651 ? _5167 : _5163;
    assign _332 = _5168;
    always @(posedge _397) begin
        if (_395)
            g_byte_0 <= _431;
        else
            g_byte_0 <= _332;
    end
    assign _4342 = _2238 ? _4341 : g_byte_0;
    assign _4343 = _4342[0:0];
    assign _4351 = { _4343,
                     _4344,
                     _4345,
                     _4346,
                     _4347,
                     _4348,
                     _4349,
                     _4350 };
    assign _334 = host_lane0_lsb_first;
    assign _4352 = _334 ? _4342 : _4351;
    assign _4353 = _4352[0:0];
    assign _5176 = g_bitpos_0 + _709;
    assign _336 = host_lane0_skip;
    assign _1012 = g_cnt_0[5:0];
    assign _1013 = _1012 < _336;
    assign _1014 = ~ _1013;
    assign _1008 = g_cnt_0[15:6];
    assign _1010 = _1008 == _2550;
    assign _1011 = ~ _1010;
    assign _1015 = _1011 | _1014;
    assign _1016 = _1007 & _1015;
    assign _5177 = _1016 ? _5176 : _5174;
    assign _5178 = _1007 ? _5177 : _5174;
    assign _5179 = _992 ? _5178 : _5174;
    assign _5180 = _708 ? _5174 : _5179;
    assign _5170 = g_bitpos_0 + _709;
    assign _5171 = g_data_left_0 ? _5170 : g_bitpos_0;
    assign _5172 = _681 ? g_bitpos_0 : _5171;
    assign _5173 = _1049 ? _5172 : g_bitpos_0;
    assign _5174 = _1041 ? _5173 : g_bitpos_0;
    assign _5181 = _651 ? _5180 : _5174;
    assign _5183 = _458 ? _668 : _5181;
    assign _337 = _5183;
    always @(posedge _397) begin
        if (_395)
            g_bitpos_0 <= _668;
        else
            g_bitpos_0 <= _337;
    end
    always @* begin
        case (g_bitpos_0)
        0:
            _4361 <= _4353;
        1:
            _4361 <= _4354;
        2:
            _4361 <= _4355;
        3:
            _4361 <= _4356;
        4:
            _4361 <= _4357;
        5:
            _4361 <= _4358;
        6:
            _4361 <= _4359;
        default:
            _4361 <= _4360;
        endcase
    end
    assign _339 = host_lane0_crc_inv;
    assign _341 = host_lane0_init;
    assign _5236 = g_crc_0[30:0];
    assign _5238 = { _5236,
                     _2269 };
    assign _5229 = g_crc_0[31:31];
    assign _5230 = _699 ^ _5229;
    assign _5232 = _5230 ? _350 : _2626;
    assign _5226 = g_crc_0[30:0];
    assign _5228 = { _5226,
                     _2269 };
    assign _5233 = _5228 ^ _5232;
    assign _343 = host_lane0_len_pos;
    assign _5222 = g_cnt_0[5:0];
    assign _5223 = _5222 < _343;
    assign _5224 = ~ _5223;
    assign _5217 = g_cnt_0[15:6];
    assign _5219 = _5217 == _2550;
    assign _5220 = ~ _5219;
    assign _345 = host_lane0_crc_resid;
    assign _5216 = ~ _345;
    assign _5221 = _5216 | _5220;
    assign _5225 = _5221 | _5224;
    assign _5234 = _5225 ? _5233 : _5215;
    assign _993 = _651 & _992;
    assign _1007 = _993 & g_data_left_0;
    assign _5235 = _1007 ? _5234 : _5215;
    assign _347 = host_lane0_crc_width;
    assign _5193 = g_left_0 - _3764;
    assign _5194 = _3817 ? _5193 : _5191;
    assign _5195 = _992 ? _5194 : _5191;
    assign _5196 = _708 ? _5191 : _5195;
    assign _5187 = g_left_0 - _3764;
    assign _5188 = g_data_left_0 ? g_left_0 : _5187;
    assign _5189 = _681 ? g_left_0 : _5188;
    assign _5190 = _1049 ? _5189 : g_left_0;
    assign _5191 = _1041 ? _5190 : g_left_0;
    assign _5197 = _651 ? _5196 : _5191;
    assign _5198 = _5185 ? _347 : _5197;
    assign _5200 = _458 ? _3874 : _5198;
    assign _348 = _5200;
    always @(posedge _397) begin
        if (_395)
            g_left_0 <= _3874;
        else
            g_left_0 <= _348;
    end
    assign _1047 = g_left_0 == _3874;
    assign _1048 = ~ _1047;
    assign _3815 = ~ g_data_left_0;
    assign _3814 = _651 & _992;
    assign _3816 = _3814 & _3815;
    assign _3817 = _3816 & _1048;
    assign _5239 = _3817 ? _5238 : _5235;
    assign _992 = ~ _681;
    assign _5240 = _992 ? _5239 : _5215;
    assign _5241 = _708 ? _5215 : _5240;
    assign _350 = host_lane0_poly;
    assign _5207 = g_crc_0[31:31];
    assign _5208 = _4363 ^ _5207;
    assign _5210 = _5208 ? _350 : _2626;
    assign _5204 = g_crc_0[30:0];
    assign _5206 = { _5204,
                     _2269 };
    assign _5211 = _5206 ^ _5210;
    assign _5201 = g_crc_0[30:0];
    assign _5203 = { _5201,
                     _2269 };
    assign _5212 = g_data_left_0 ? _5211 : _5203;
    assign _5213 = _681 ? g_crc_0 : _5212;
    assign _5214 = _1049 ? _5213 : g_crc_0;
    assign _5215 = _1041 ? _5214 : g_crc_0;
    assign _5242 = _651 ? _5241 : _5215;
    assign _5243 = _458 ? _341 : _5242;
    assign _5245 = _456 ? _2626 : _5243;
    assign _351 = _5245;
    always @(posedge _397) begin
        if (_395)
            g_crc_0 <= _2626;
        else
            g_crc_0 <= _351;
    end
    assign _3821 = g_crc_0[31:31];
    assign _3822 = _3821 ^ _339;
    assign _4362 = g_data_left_0 ? _4361 : _3822;
    assign _4363 = _681 ? _705 : _4362;
    assign _5246 = _1049 ? _4363 : g_last_0;
    assign _5247 = _1041 ? _5246 : g_last_0;
    assign _5249 = _651 ? _5248 : _5247;
    assign _5251 = _458 ? _2271 : _5249;
    assign _352 = _5251;
    always @(posedge _397) begin
        if (_395)
            g_last_0 <= vdd;
        else
            g_last_0 <= _352;
    end
    assign _704 = ~ g_last_0;
    assign _701 = _359 == _2582;
    assign _705 = _701 ? _704 : gnd;
    assign _5253 = _373 == _2582;
    assign _5254 = _5253 ? _479 : g_prev_0;
    assign _5255 = _651 ? _5254 : g_prev_0;
    assign _5257 = _458 ? _2271 : _5255;
    assign _353 = _5257;
    always @(posedge _397) begin
        if (_395)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _353;
    end
    assign _698 = _479 == g_prev_0;
    assign _5258 = _580 ? _479 : _694;
    assign _5259 = _651 ? _694 : _5258;
    assign _354 = _5259;
    always @(posedge _397) begin
        if (_395)
            _694 <= _2269;
        else
            _694 <= _354;
    end
    assign _690 = ~ _580;
    assign _5261 = _580 ? _2271 : _688;
    assign _5263 = _651 ? _2269 : _5261;
    assign _5265 = _458 ? _2269 : _5263;
    assign _355 = _5265;
    always @(posedge _397) begin
        if (_395)
            _688 <= _2269;
        else
            _688 <= _355;
    end
    assign _684 = ~ _377;
    assign _685 = _490 & _684;
    assign _689 = _685 & _688;
    assign _691 = _689 & _690;
    assign _695 = _691 ? _694 : _479;
    assign _683 = _373 == _2582;
    assign _699 = _683 ? _698 : _695;
    assign _706 = _699 == _705;
    assign _707 = ~ _706;
    assign _708 = _681 & _707;
    assign _5276 = _708 ? _5271 : _5275;
    assign _5267 = g_cnt_0 + _5579;
    assign _5268 = g_data_left_0 ? _5267 : g_cnt_0;
    assign _5269 = _681 ? g_cnt_0 : _5268;
    assign _5270 = _1049 ? _5269 : g_cnt_0;
    assign _5271 = _1041 ? _5270 : g_cnt_0;
    assign _5277 = _651 ? _5276 : _5271;
    assign _5279 = _458 ? _2099 : _5277;
    assign _356 = _5279;
    always @(posedge _397) begin
        if (_395)
            g_cnt_0 <= _2099;
        else
            g_cnt_0 <= _356;
    end
    assign g_data_left_0 = g_cnt_0 < _1005;
    assign _1042 = _681 | g_data_left_0;
    assign _1049 = _1042 | _1048;
    assign _5296 = _1049 ? _5295 : g_run_0;
    assign _5297 = _1041 ? _5296 : g_run_0;
    assign _5315 = _651 ? _5314 : _5297;
    assign _5317 = _458 ? _668 : _5315;
    assign _357 = _5317;
    always @(posedge _397) begin
        if (_395)
            g_run_0 <= _668;
        else
            g_run_0 <= _357;
    end
    assign _680 = g_run_0 == _206;
    assign _359 = host_lane0_stuff;
    assign _675 = _359 == _3402;
    assign _676 = ~ _675;
    assign _681 = _676 & _680;
    assign _2234 = ~ _681;
    assign _2235 = _2234 & g_data_left_0;
    assign _2238 = _2235 & _2237;
    assign _647 = ~ _641;
    assign _648 = _644 & _647;
    always @(posedge _397) begin
        if (_395)
            _644 <= _2269;
        else
            _644 <= _641;
    end
    assign _645 = ~ _644;
    assign _637 = _467[7:7];
    assign _636 = _467[6:6];
    assign _635 = _467[5:5];
    assign _634 = _467[4:4];
    assign _633 = _467[3:3];
    assign _632 = _467[2:2];
    assign _631 = _467[1:1];
    assign _630 = _467[0:0];
    assign _361 = host_lane0_clk_pin;
    always @* begin
        case (_361)
        0:
            _638 <= _630;
        1:
            _638 <= _631;
        2:
            _638 <= _632;
        3:
            _638 <= _633;
        4:
            _638 <= _634;
        5:
            _638 <= _635;
        6:
            _638 <= _636;
        default:
            _638 <= _637;
        endcase
    end
    always @(posedge _397) begin
        if (_395)
            _641 <= _2269;
        else
            _641 <= _638;
    end
    assign _646 = _641 & _645;
    assign _363 = host_lane0_clk_edge;
    assign _649 = _363 ? _648 : _646;
    assign _1037 = g_ph_0 == _2099;
    assign _605 = _580 & _604;
    assign _606 = _605 & g_hoff_0;
    assign _1034 = ~ _606;
    assign _1033 = ~ _600;
    assign _1035 = _1033 & _1034;
    assign _1038 = _1035 & _1037;
    assign _1039 = _493 ? vdd : _1038;
    assign _1040 = _377 ? _649 : _1039;
    assign _1031 = ~ _382;
    assign _1030 = _463 | _1029;
    assign _1032 = _1030 & _1031;
    assign _1041 = _1032 & _1040;
    assign _2239 = _1041 & _2238;
    assign _2245 = _2239 & _2244;
    assign _5318 = ~ _382;
    assign _5319 = _384 & _5318;
    assign _5320 = _5319 & _2245;
    assign _5324 = _5320 ? _2269 : _5322;
    assign _5326 = _4490 ? _2269 : _5324;
    assign _5328 = _4488 ? _2269 : _5326;
    assign _364 = _5328;
    always @(posedge _397) begin
        if (_395)
            _4277 <= _2269;
        else
            _4277 <= _364;
    end
    assign _5330 = _4277 | _5329;
    assign _365 = _5330;
    assign _1026 = ~ _382;
    assign _1027 = _384 & _1026;
    assign _1028 = _488 & _1027;
    assign _1029 = _1028 & _365;
    assign _4391 = _488 & _486;
    assign _4390 = _463 | _496;
    assign _4392 = _4390 | _4391;
    assign _4393 = _4392 | _1029;
    assign _4395 = _4393 & _4394;
    assign _5341 = _4395 ? _5340 : g_ph_0;
    assign _5343 = _458 ? _2099 : _5341;
    assign _366 = _5343;
    always @(posedge _397) begin
        if (_395)
            g_ph_0 <= _2099;
        else
            g_ph_0 <= _366;
    end
    assign _601 = g_ph_0 < _586;
    assign _530 = _522[7:7];
    assign _529 = _522[6:6];
    assign _528 = _522[5:5];
    assign _527 = _522[4:4];
    assign _526 = _522[3:3];
    assign _525 = _522[2:2];
    assign _524 = _522[1:1];
    assign _368 = pins_hn;
    always @(posedge _397) begin
        if (_395)
            _522 <= _431;
        else
            _522 <= _368;
    end
    assign _523 = _522[0:0];
    always @* begin
        case (_375)
        0:
            _531 <= _523;
        1:
            _531 <= _524;
        2:
            _531 <= _525;
        3:
            _531 <= _526;
        4:
            _531 <= _527;
        5:
            _531 <= _528;
        6:
            _531 <= _529;
        default:
            _531 <= _530;
        endcase
    end
    always @(posedge _397) begin
        if (_395)
            _534 <= _2269;
        else
            _534 <= _531;
    end
    assign _535 = _534 == _479;
    assign _555 = ~ g_hoff_0;
    assign _556 = _555 & _535;
    assign _604 = _556 ? _603 : _601;
    assign _595 = _560[17:0];
    assign _593 = _560[18:18];
    assign _594 = ~ _593;
    assign _596 = { _594,
                    _595 };
    assign _591 = _588[17:0];
    assign _582 = _371[15:1];
    assign _583 = { _2269,
                    _582 };
    always @(posedge _397) begin
        if (_395)
            _586 <= _2099;
        else
            _586 <= _583;
    end
    assign gnd = 1'b0;
    assign _588 = { gnd,
                    _586,
                    _2582 };
    assign _589 = _588[18:18];
    assign _590 = ~ _589;
    assign _592 = { _590,
                    _591 };
    assign _597 = _592 < _596;
    assign _5344 = _597 | _604;
    assign _5345 = _580 & _5344;
    assign _5350 = _5345 ? _5349 : _5348;
    assign _5352 = _458 ? _2269 : _5350;
    assign _369 = _5352;
    always @(posedge _397) begin
        if (_395)
            g_hoff_0 <= _2269;
        else
            g_hoff_0 <= _369;
    end
    assign _537 = g_hoff_0 & _536;
    assign _554 = _537 ? _553 : _552;
    assign _560 = { _554,
                    _559,
                    vdd };
    assign _561 = _560[18:18];
    assign _562 = ~ _561;
    assign _564 = { _562,
                    _563 };
    assign _515 = _512[17:0];
    assign _508 = { _668,
                    _371 };
    assign _371 = host_lane0_div_int;
    assign _501 = _371[15:1];
    assign _502 = { _2269,
                    _501 };
    assign _503 = { _668,
                    _502 };
    assign _504 = _503[16:0];
    assign _506 = { _504,
                    _3402 };
    assign _509 = _506 - _508;
    always @(posedge _397) begin
        if (_395)
            _512 <= _572;
        else
            _512 <= _509;
    end
    assign _513 = _512[18:18];
    assign _514 = ~ _513;
    assign _516 = { _514,
                    _515 };
    assign _565 = _516 < _564;
    assign _579 = _565 & _578;
    assign _496 = g_mode_0 == _2498;
    assign _497 = _463 | _496;
    assign _494 = _486 & _490;
    assign _498 = _494 & _497;
    assign _580 = _498 & _579;
    assign _598 = _580 & _597;
    assign _600 = _598 & _599;
    assign _626 = _600 ? _625 : _624;
    assign _373 = host_lane0_code;
    assign _490 = _373 == _2583;
    assign _491 = ~ _490;
    assign _492 = _488 | _491;
    assign _485 = ~ _377;
    always @(posedge _397) begin
        if (_395)
            _482 <= _2269;
        else
            _482 <= _479;
    end
    assign _475 = _467[7:7];
    assign _474 = _467[6:6];
    assign _473 = _467[5:5];
    assign _472 = _467[4:4];
    assign _471 = _467[3:3];
    assign _470 = _467[2:2];
    assign _469 = _467[1:1];
    assign _468 = _467[0:0];
    assign _375 = host_lane0_data_pin;
    always @* begin
        case (_375)
        0:
            _476 <= _468;
        1:
            _476 <= _469;
        2:
            _476 <= _470;
        3:
            _476 <= _471;
        4:
            _476 <= _472;
        5:
            _476 <= _473;
        6:
            _476 <= _474;
        default:
            _476 <= _475;
        endcase
    end
    always @(posedge _397) begin
        if (_395)
            _479 <= _2269;
        else
            _479 <= _476;
    end
    assign _483 = _479 ^ _482;
    assign _484 = _382 & _483;
    assign _486 = _484 & _485;
    assign _493 = _486 & _492;
    assign _629 = _493 ? _628 : _626;
    assign _377 = host_lane0_clk_pin_en;
    assign _650 = _377 ? _649 : _629;
    assign _463 = g_mode_0 == _2583;
    assign _464 = _463 & _382;
    assign _651 = _464 & _650;
    assign _5414 = _651 ? _5413 : _5362;
    assign _1024 = _379 == _670;
    assign _5416 = _1024 ? _3402 : _5414;
    assign _5185 = _379 == _2337;
    assign _5423 = _5185 ? _5422 : _5416;
    assign _458 = _379 == _709;
    assign _5430 = _458 ? _5429 : _5423;
    assign _455 = _379 == _671;
    assign _456 = _455 | _404;
    assign _5432 = _456 ? _3402 : _5430;
    assign _378 = _5432;
    always @(posedge _397) begin
        if (_395)
            g_mode_0 <= _3402;
        else
            g_mode_0 <= _378;
    end
    assign _488 = g_mode_0 == _2582;
    assign _2282 = _488 | _463;
    assign _4490 = _379 == _709;
    assign _5438 = _4490 ? _2271 : _4272;
    assign _4486 = _379 == _671;
    assign _3452 = _1683[90:88];
    assign _3451 = _1677[90:88];
    assign _3450 = _1671[90:88];
    assign _3449 = _1246[90:88];
    always @* begin
        case (f_winner)
        0:
            _3453 <= _3449;
        1:
            _3453 <= _3450;
        2:
            _3453 <= _3451;
        default:
            _3453 <= _3452;
        endcase
    end
    assign _1683 = _1245[511:400];
    assign _3445 = _1683[87:87];
    assign _1677 = _1245[399:288];
    assign _3444 = _1677[87:87];
    assign _3443 = _1671[87:87];
    assign _3442 = _1246[87:87];
    always @* begin
        case (f_winner)
        0:
            _3446 <= _3442;
        1:
            _3446 <= _3443;
        2:
            _3446 <= _3444;
        default:
            _3446 <= _3445;
        endcase
    end
    assign _5433 = ~ _3446;
    assign _5434 = _2116 & _5433;
    assign _5436 = _5434 ? _3453 : _668;
    assign _379 = _5436;
    assign _4484 = _379 == _670;
    assign _4487 = _4484 | _4486;
    assign _4488 = _4487 | _404;
    assign _5440 = _4488 ? _2269 : _5438;
    assign _380 = _5440;
    always @(posedge _397) begin
        if (_395)
            _4272 <= _2269;
        else
            _4272 <= _380;
    end
    assign _382 = host_lane0_dir;
    assign _4268 = ~ _382;
    assign _384 = host_pkt0_en;
    assign _4269 = _384 & _4268;
    assign _4273 = _4269 & _4272;
    assign _4274 = _4273 & _2282;
    assign _4279 = _4274 & _4278;
    assign _4284 = _4279 & _4283;
    assign f_pkt_tx_req0 = _4284 & _2439;
    assign _4491 = f_pkt_tx_req0 | _4287;
    assign _4266 = ~ _2387;
    assign _2391 = f_fetch_rd | f_sweeping;
    assign _2395 = _2391 | f_store_we;
    assign _4265 = ~ _2395;
    assign _4267 = _4265 & _4266;
    assign f_pkt_g0 = _4267 & _4491;
    assign _5441 = f_pkt_g0 & _4287;
    assign _5443 = _5441 | _5442;
    assign _5445 = _5443 | _5444;
    assign _386 = host_spec_locs_we;
    assign f_spec_we = _386 & _2286;
    assign _5447 = f_spec_we ? _2269 : _5445;
    assign _387 = _5447;
    always @(posedge _397) begin
        if (_395)
            _2387 <= _2269;
        else
            _2387 <= _387;
    end
    assign f_rmw_go = _2387 & _2396;
    assign _4663 = f_rmw_go ? _4662 : _4661;
    assign _5448 = _4663[11:4];
    assign _2393 = ~ f_sweeping;
    assign _389 = host_rec_we;
    assign _2392 = _389 & _2286;
    assign f_store_we = _2392 & _2393;
    assign _5449 = f_store_we ? _183 : _5448;
    assign _5451 = f_sweeping ? _5450 : _5449;
    assign _2389 = f_beat < _671;
    assign f_fetch_rd = f_in_fetch & _2389;
    assign _5454 = f_fetch_rd ? _5453 : _5451;
    assign _5540 = _5539[_5454];
    always @(posedge _397) begin
        if (_5546)
            _5547 <= _5540;
    end
    assign _390 = _5547;
    assign _1290 = f_beat == _671;
    assign _1291 = f_in_fetch & _1290;
    assign _1292 = _1291 ? _390 : _1235;
    assign _1305 = { _1292,
                     _1296,
                     _1300,
                     _1304 };
    assign _1306 = _1305[175:64];
    assign _1310 = _1306[23:16];
    assign _1311 = _1310[7:7];
    assign _1350 = _1311 ? _1349 : _668;
    assign _1377 = _1350 < _1376;
    assign _1378 = _1377 ? _1376 : _1350;
    assign _1433 = _1378 < _1432;
    assign _1434 = _1433 ? _1432 : _1378;
    assign _1545 = _1434 < _1544;
    assign _1546 = _1545 ? _1544 : _1434;
    always @(posedge _397) begin
        if (_395)
            f_adjage0 <= _668;
        else
            f_adjage0 <= _1546;
    end
    always @* begin
        case (f_winner)
        0:
            _4126 <= f_adjage0;
        1:
            _4126 <= f_adjage1;
        2:
            _4126 <= f_adjage2;
        default:
            _4126 <= f_adjage3;
        endcase
    end
    assign _4128 = f_entry_now ? _668 : _4126;
    assign _5562 = { _2553,
                     _4128 };
    assign _5559 = _1281 + _5579;
    assign _5555 = _1281 == _2535;
    assign _5556 = ~ _5555;
    assign _1339 = 9'b111111111;
    assign _1340 = _1332 == _1339;
    assign _1337 = 6'b111111;
    assign _1336 = _1332[5:0];
    assign _1338 = _1336 == _1337;
    assign _1331 = 9'b000000000;
    assign _5548 = 9'b000000001;
    assign _5549 = _1332 + _5548;
    assign _5551 = _2364 ? _1331 : _5549;
    assign _391 = _5551;
    always @(posedge _397) begin
        if (_395)
            _1332 <= _1331;
        else
            _1332 <= _391;
    end
    assign _1333 = _1332[2:0];
    assign _1335 = _1333 == _2331;
    assign _1329 = _1328[63:62];
    always @* begin
        case (_1329)
        0:
            f_tick <= vdd;
        1:
            f_tick <= _1335;
        2:
            f_tick <= _1338;
        default:
            f_tick <= _1340;
        endcase
    end
    assign _5557 = f_tick & _5556;
    assign _5560 = _5557 ? _5559 : _1281;
    assign _5552 = f_a_rst[1:1];
    assign _5553 = f_act_en & _5552;
    assign _5563 = _5553 ? _5562 : _5560;
    assign _5565 = _2364 ? _2099 : _5563;
    assign _392 = _5565;
    always @(posedge _397) begin
        if (_395)
            _1281 <= _2099;
        else
            _1281 <= _392;
    end
    assign _1715 = _1671[25:24];
    always @* begin
        case (_1715)
        0:
            _1716 <= f_clk0;
        1:
            _1716 <= _1281;
        2:
            _1716 <= _1284;
        default:
            _1716 <= _1284;
        endcase
    end
    assign _1718 = _1716 == _2535;
    assign _1786 = _1718 ? _1785 : _1782;
    always @(posedge _397) begin
        if (_395)
            _1266 <= _431;
        else
            _1266 <= _1250;
    end
    assign f_chg_now = _1250 ^ _1266;
    assign _5567 = _1222 == _2583;
    assign _5569 = _5567 ? _431 : f_changed;
    assign _5566 = _1222 == _2582;
    assign _5570 = _5566 ? f_changed_all : _5569;
    assign _5572 = _2364 ? _431 : _5570;
    assign _393 = _5572;
    always @(posedge _397) begin
        if (_395)
            f_changed <= _431;
        else
            f_changed <= _393;
    end
    assign f_changed_all = f_changed | f_chg_now;
    assign _1709 = f_changed_all & f_chgmask1;
    assign _1711 = _1709 == _431;
    assign _1712 = ~ _1711;
    assign f_chgmask1 = _1671[23:16];
    assign _1708 = f_chgmask1 == _431;
    assign _1713 = _1708 | _1712;
    assign _1702 = _1671[7:0];
    assign _1700 = _1671[15:8];
    assign vdd = 1'b1;
    assign _395 = clear;
    assign _397 = clock;
    assign _399 = pins_in;
    always @(posedge _397) begin
        if (_395)
            _467 <= _431;
        else
            _467 <= _399;
    end
    always @(posedge _397) begin
        if (_395)
            _1250 <= _431;
        else
            _1250 <= _467;
    end
    assign _1701 = _1250 ^ _1700;
    assign _1703 = _1701 & _1702;
    assign _1705 = _1703 == _431;
    assign _1671 = _1245[287:176];
    assign f_valid1 = _1671[111:111];
    assign _1706 = f_valid1 & _1705;
    assign _1714 = _1706 & _1713;
    assign _1787 = _1714 & _1786;
    assign _1792 = _1787 & _1791;
    assign _1831 = _1792 & _1830;
    assign _1832 = f_in_eval & _1831;
    assign _1836 = _1832 & _1835;
    assign f_fire1 = _1836 & _1698;
    assign _2122 = f_fire1 ? _2582 : _2120;
    assign f_winner = f_fire0 ? _3402 : _2122;
    always @* begin
        case (f_winner)
        0:
            _4113 <= _4109;
        1:
            _4113 <= _4110;
        2:
            _4113 <= _4111;
        default:
            _4113 <= _4112;
        endcase
    end
    assign f_a_rst = f_entry_now ? _4114 : _4113;
    assign _5573 = f_a_rst[0:0];
    assign _1229 = f_beat == _671;
    assign f_in_fetch = _1222 == _2582;
    assign f_entry_now = f_in_fetch & _1229;
    assign f_act_en = f_entry_now | _2116;
    assign _5574 = f_act_en & _5573;
    assign _5584 = _5574 ? _5583 : _5581;
    assign _5586 = _2364 ? _2099 : _5584;
    assign _400 = _5586;
    always @(posedge _397) begin
        if (_395)
            f_clk0 <= _2099;
        else
            f_clk0 <= _400;
    end
    assign _2478 = _1328[33:32];
    always @* begin
        case (_2478)
        0:
            _2479 <= f_clk0;
        1:
            _2479 <= _1281;
        2:
            _2479 <= _1284;
        default:
            _2479 <= _1284;
        endcase
    end
    assign _2477 = _1328[49:34];
    assign _2480 = _2477 < _2479;
    assign _1328 = _1245[63:0];
    assign _2475 = _1328[31:31];
    assign _2473 = ~ _2116;
    assign _2474 = f_in_eval & _2473;
    assign _2476 = _2474 & _2475;
    assign _2481 = _2476 & _2480;
    assign _2486 = _2481 & _2485;
    assign _2494 = _2486 | f_unexp_now;
    assign f_viol_now = _2494 | f_amb_now;
    assign _5592 = f_viol_now ? _5591 : f_beat;
    assign _5595 = _2116 ? _5594 : _5592;
    assign _5588 = _1222 == _2583;
    assign _5596 = _5588 ? _5595 : f_beat;
    assign _5587 = _1222 == _2582;
    assign _5599 = _5587 ? _5598 : _5596;
    assign _5601 = _2364 ? _668 : _5599;
    assign _401 = _5601;
    always @(posedge _397) begin
        if (_395)
            f_beat <= _668;
        else
            f_beat <= _401;
    end
    assign _5604 = f_beat == _671;
    assign _5605 = _5604 ? _390 : _1235;
    assign _5602 = _1222 == _2582;
    assign _5606 = _5602 ? _5605 : _1235;
    assign _402 = _5606;
    always @(posedge _397) begin
        if (_395)
            _1235 <= _1234;
        else
            _1235 <= _402;
    end
    assign _1245 = { _1235,
                     _1238,
                     _1241,
                     _1244 };
    assign _1246 = _1245[175:64];
    assign f_valid0 = _1246[111:111];
    assign _1257 = f_valid0 & _1256;
    assign _1274 = _1257 & _1273;
    assign _1571 = _1274 & _1570;
    assign _1609 = _1571 & _1608;
    assign _1656 = _1609 & _1655;
    assign f_in_eval = _1222 == _2583;
    assign _1657 = f_in_eval & _1656;
    assign _1666 = _1657 & _1665;
    assign f_fire0 = _1666 & _1698;
    assign _1838 = f_fire0 | f_fire1;
    assign _1977 = _1838 | f_fire2;
    assign _2116 = _1977 | f_fire3;
    assign _5625 = _2116 ? _5624 : _5622;
    assign _5610 = _1222 == _2498;
    assign _5612 = _5610 ? _3402 : _1222;
    assign _5608 = _1222 == _2583;
    assign _5626 = _5608 ? _5625 : _5612;
    assign _5607 = _1222 == _2582;
    assign _5629 = _5607 ? _5628 : _5626;
    assign _404 = host_stop;
    assign _5631 = _404 ? _3402 : _5629;
    assign _5633 = _2364 ? _2582 : _5631;
    assign _405 = _5633;
    always @(posedge _397) begin
        if (_395)
            _1222 <= _3402;
        else
            _1222 <= _405;
    end
    assign _2286 = _1222 == _3402;
    assign _407 = host_verify;
    assign _3559 = _407 & _2286;
    assign _3561 = _3559 & _3560;
    assign _5635 = _3561 ? _2271 : f_sweeping;
    assign _5645 = f_sweeping ? _5644 : _5635;
    assign _408 = _5645;
    always @(posedge _397) begin
        if (_395)
            f_sweeping <= _2269;
        else
            f_sweeping <= _408;
    end
    assign _5658 = f_sweeping ? _5657 : _5651;
    assign _409 = _5658;
    always @(posedge _397) begin
        if (_395)
            f_image_valid <= _2269;
        else
            f_image_valid <= _409;
    end
    assign _411 = host_start;
    assign _2363 = _411 & f_image_valid;
    assign _2364 = _2363 & _2309;
    assign _5682 = _2364 ? _431 : _5680;
    assign _412 = _5682;
    always @(posedge _397) begin
        if (_395)
            f_pout <= _431;
        else
            f_pout <= _412;
    end
    assign _3484 = f_pout[7:7];
    assign _414 = host_pin_src;
    assign _3480 = _414[23:21];
    always @* begin
        case (_3480)
        0:
            _3491 <= _3484;
        1:
            _3491 <= f_lane0_out;
        2:
            _3491 <= _3485;
        3:
            _3491 <= _3486;
        4:
            _3491 <= _3488;
        5:
            _3491 <= f_lane1_out;
        6:
            _3491 <= _3489;
        default:
            _3491 <= _3490;
        endcase
    end
    assign _3555 = { _3491,
                     _3500,
                     _3509,
                     _3518,
                     _3527,
                     _3536,
                     _3545,
                     _3554 };
    assign _5684 = _3555 & _5683;
    assign pins_out = _5684;
    assign pins_oe = _3558;
    assign st_running = _3415;
    assign st_in_entry = f_in_fetch;
    assign st_cur_loc = _2200;
    assign st_accepting = _3414;
    assign st_taken = _3412;
    assign st_taken_edge = _3409;
    assign st_viol = _3406;
    assign st_viol_kind = _3403;
    assign st_timestamp = ts_reg;
    assign st_tx_full = _1074;
    assign st_tx_empty = _1587;
    assign st_rx_data = _3398;
    assign st_rx_empty = _3189;
    assign st_vlog_data = _3187;
    assign st_vlog_empty = _2522;
    assign st_cov_rdata = _2634;
    assign st_irq = _2526;
    assign st_halted_viol = _2459;
    assign st_rx_overflow = _2452;
    assign st_vlog_overflow = _2374;
    assign st_cov_overrun = _2367;
    assign st_host_err = _2350;
    assign st_host_err_cause = _2355;
    assign st_lane_active = _2283;
    assign st_image_valid = f_image_valid;
    assign st_verify_busy = f_sweeping;
    assign st_tx_collision = _2270;
    assign st_drops = _2220;
    assign st_lane_status = _991;
    assign st_pkt_busy = _193;
    assign st_pkt_rdata = _432;
    assign st_pkt_cnt = _426;
    assign st_spec_locs = _419;

endmodule
