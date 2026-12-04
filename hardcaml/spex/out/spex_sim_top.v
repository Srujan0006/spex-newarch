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
    pins_hn,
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
    input [7:0] pins_hn;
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

    wire [23:0] _416;
    wire [7:0] _421;
    wire [7:0] _443;
    wire [7:0] _3;
    reg [7:0] _422;
    wire [2:0] _731;
    wire [2:0] _773;
    wire [2:0] _774;
    wire [2:0] _734;
    wire [2:0] _733;
    wire [2:0] _735;
    wire [2:0] _736;
    wire [2:0] _775;
    wire [2:0] _777;
    wire [2:0] _779;
    wire [2:0] _6;
    reg [2:0] _732;
    wire [7:0] _1128;
    wire [2:0] _1103;
    wire [2:0] _1065;
    wire [2:0] _1066;
    wire [2:0] _1104;
    wire [2:0] _1106;
    wire [2:0] _1108;
    wire [2:0] _7;
    reg [2:0] _1062;
    wire [7:0] _1118;
    wire [15:0] _1129;
    wire [7:0] _1235;
    wire [7:0] _1236;
    wire [7:0] _1231;
    wire _1232;
    wire _1233;
    wire _1224;
    wire _1221;
    wire _1222;
    wire _1218;
    wire _1215;
    wire _1216;
    wire _1217;
    wire _1219;
    wire _1223;
    wire _1225;
    wire _1214;
    wire _1226;
    wire _1227;
    wire _1234;
    wire [7:0] _1237;
    wire [7:0] _1239;
    wire [7:0] _9;
    reg [7:0] _1230;
    wire [7:0] _1351;
    wire _1347;
    wire _1348;
    wire _1339;
    wire _1336;
    wire _1337;
    wire _1333;
    wire _1330;
    wire _1331;
    wire _1332;
    wire _1334;
    wire _1338;
    wire _1340;
    wire _1213;
    wire _1328;
    wire _1329;
    wire _1341;
    wire _1342;
    wire _1349;
    wire [7:0] _1352;
    wire [7:0] _1354;
    wire [7:0] _10;
    reg [7:0] _1345;
    wire [7:0] _2228;
    wire _2224;
    wire _2225;
    wire _2218;
    wire _2219;
    wire _2226;
    wire [7:0] _2229;
    wire [7:0] _2231;
    wire [7:0] _11;
    reg [7:0] _2222;
    wire [7:0] _2243;
    wire _2239;
    wire _2240;
    wire _2241;
    wire [7:0] _2244;
    wire [7:0] _2246;
    wire [7:0] _12;
    reg [7:0] _2237;
    wire [7:0] _2270;
    wire _2266;
    wire _2267;
    wire _2268;
    wire [7:0] _2271;
    wire _14;
    wire [7:0] _2273;
    wire [7:0] _15;
    reg [7:0] _2264;
    wire [39:0] _2274;
    wire _2323;
    wire _2325;
    wire _2287;
    wire _2321;
    wire _2326;
    wire _2328;
    wire _17;
    reg _2324;
    wire [1:0] _2337;
    wire [2:0] _2410;
    wire [2:0] _2412;
    wire [2:0] _22;
    reg [2:0] _2409;
    wire _2405;
    wire [2:0] _2395;
    wire [2:0] _2391;
    wire [2:0] _2392;
    wire [2:0] _2396;
    wire [2:0] _2387;
    wire [2:0] _2386;
    wire [2:0] _2388;
    wire [2:0] _2385;
    wire [2:0] _2389;
    wire [2:0] _2397;
    wire _2373;
    wire _2369;
    wire _2370;
    wire _2371;
    wire _2372;
    wire _2374;
    wire _2382;
    wire _2364;
    wire _2365;
    wire _2366;
    wire _2356;
    wire _2357;
    wire [1:0] _25;
    wire _2354;
    wire _2355;
    wire _2358;
    wire _2367;
    wire _2350;
    wire _2346;
    wire _2351;
    wire _2344;
    wire _27;
    wire _2343;
    wire _2345;
    wire _2352;
    wire _2341;
    wire _2338;
    wire _2342;
    wire _2353;
    wire _2368;
    wire _2383;
    wire [2:0] _2398;
    wire _2400;
    wire _2401;
    wire _2406;
    wire _2414;
    wire _29;
    wire _2416;
    wire _30;
    reg _2404;
    wire _2259;
    wire _2260;
    wire _2251;
    wire _2261;
    wire _2423;
    wire _2425;
    wire _32;
    reg _2421;
    wire _2234;
    wire _2430;
    wire _2432;
    wire _34;
    reg _2428;
    wire _2471;
    wire f_pkt_drop1;
    wire _36;
    wire _2495;
    wire f_pkt_drop0;
    wire _37;
    wire _2502;
    wire _2500;
    wire _2216;
    wire _2209;
    wire _2217;
    wire _1326;
    wire _1322;
    wire _1327;
    wire _2497;
    wire _38;
    wire _2498;
    wire _2499;
    wire _2501;
    wire _2503;
    wire _2508;
    wire _2510;
    wire _39;
    reg _2506;
    wire _2514;
    wire _2515;
    wire _2520;
    wire _43;
    wire _2522;
    wire _2524;
    wire _44;
    reg _2518;
    wire _2553;
    wire _2555;
    wire _2551;
    wire _2557;
    wire _2558;
    wire _2559;
    wire _2526;
    wire _2560;
    wire _2562;
    wire _45;
    reg _2513;
    wire _2577;
    wire [4:0] _47;
    wire [5:0] _2570;
    wire _2571;
    wire _2572;
    wire _49;
    wire _2573;
    wire [4:0] _2565;
    wire [4:0] _2563;
    wire [4:0] _51;
    wire _2564;
    wire [4:0] _2566;
    wire [5:0] _2567;
    wire _2568;
    wire _2569;
    wire _2574;
    wire _2578;
    wire _2579;
    wire _2580;
    wire _2682;
    wire _2681;
    wire _2683;
    wire [31:0] _2680;
    wire _2674;
    wire _2672;
    wire _2670;
    wire _54;
    wire _2669;
    wire _2671;
    wire _2673;
    wire f_host_cov_we;
    wire _2676;
    wire [11:0] _2663;
    wire _2660;
    wire _2661;
    wire [11:0] _2662;
    wire _2664;
    wire [11:0] _2665;
    wire [11:0] _2666;
    wire [11:0] _2652;
    wire [11:0] _2613;
    wire [11:0] _2610;
    wire [12:0] _2607;
    wire [9:0] _2604;
    wire [12:0] _2605;
    wire [12:0] _2606;
    reg [2:0] _2581;
    wire [2:0] _55;
    reg [2:0] _2601;
    wire [12:0] _2602;
    wire [12:0] _2587;
    wire [12:0] _2586;
    wire [15:0] _2582;
    wire _2585;
    wire [12:0] _2588;
    wire [12:0] _56;
    reg [12:0] _2597;
    wire _2603;
    wire [12:0] _2608;
    wire [12:0] _2594;
    wire _2609;
    wire [11:0] _2612;
    wire [15:0] _2589;
    wire _2590;
    wire _57;
    reg _2593;
    wire [11:0] _2614;
    wire [11:0] _58;
    reg [11:0] _2653;
    wire [11:0] _2617;
    reg [1:0] _2583;
    reg [15:0] _2584;
    wire [15:0] _2615;
    wire _2616;
    wire [11:0] _2619;
    wire [11:0] _59;
    reg [11:0] _2650;
    wire _2654;
    wire _2655;
    wire [11:0] _2656;
    wire [11:0] _2647;
    wire _2657;
    wire [11:0] _2658;
    wire _2646;
    wire [11:0] _2659;
    wire [7:0] _2642;
    wire [1:0] _2637;
    wire [1:0] _2636;
    wire _2621;
    wire _2620;
    wire _2622;
    wire _60;
    reg _2635;
    wire [1:0] _2638;
    wire [6:0] _2632;
    wire [8:0] _2639;
    wire [7:0] _2630;
    wire [8:0] _2631;
    wire [8:0] _2640;
    wire _2641;
    wire [7:0] _2644;
    wire [31:0] _2667;
    wire [31:0] _62;
    wire [31:0] _2668;
    reg [31:0] _2677[0:255];
    wire [7:0] _63;
    reg [7:0] _2628;
    wire [7:0] _2255;
    wire [7:0] _64;
    reg [7:0] _2258;
    wire [7:0] _66;
    wire [7:0] _2625;
    wire _2623;
    wire _68;
    wire _2247;
    wire _2624;
    wire _69;
    reg _2250;
    wire _70;
    reg _2349;
    wire [7:0] _2629;
    wire [31:0] _2678;
    reg [31:0] _2684;
    wire [31:0] _71;
    wire _2685;
    wire _2686;
    wire [31:0] _2688;
    wire _3062;
    wire _3063;
    wire [47:0] _3060;
    reg [47:0] _3064;
    wire _3056;
    wire _3057;
    reg [47:0] _3058;
    wire _3050;
    wire _3051;
    reg [47:0] _3052;
    wire _3044;
    wire _3045;
    reg [47:0] _3046;
    wire _3038;
    wire _3039;
    reg [47:0] _3040;
    wire _3032;
    wire _3033;
    reg [47:0] _3034;
    wire _3026;
    wire _3027;
    reg [47:0] _3028;
    wire [2:0] _2695;
    wire [2:0] _2696;
    wire [2:0] _74;
    reg [2:0] _2693;
    wire _3020;
    wire _3021;
    wire [2:0] _2987;
    wire [28:0] _2704;
    wire [28:0] _2703;
    wire [28:0] _2706;
    wire [28:0] _2707;
    wire [2:0] _2700;
    wire _2702;
    wire [28:0] _2708;
    wire [28:0] _75;
    reg [28:0] ts_hi_m1;
    wire [28:0] _2985;
    wire [2:0] _2726;
    wire _2722;
    wire _2723;
    wire _2720;
    wire _2724;
    wire [2:0] _2727;
    wire _2717;
    wire _2718;
    wire _2715;
    wire _2714;
    wire _2716;
    wire _2719;
    wire [2:0] _2729;
    wire _2710;
    wire [2:0] _2730;
    wire [2:0] _76;
    reg [2:0] _2713;
    wire _2976;
    wire [2:0] _2978;
    wire [2:0] _2747;
    wire _2743;
    wire _2744;
    wire _2741;
    wire _2745;
    wire [2:0] _2748;
    wire _2738;
    wire _2739;
    wire _2736;
    wire _2735;
    wire _2737;
    wire _2740;
    wire [2:0] _2750;
    wire _2731;
    wire [2:0] _2751;
    wire [2:0] _77;
    reg [2:0] _2734;
    wire _2973;
    wire [2:0] _2975;
    wire [2:0] _2979;
    wire [2:0] _2768;
    wire _2764;
    wire _2765;
    wire _2762;
    wire _2766;
    wire [2:0] _2769;
    wire _2759;
    wire _2760;
    wire _2757;
    wire _2756;
    wire _2758;
    wire _2761;
    wire [2:0] _2771;
    wire _2752;
    wire [2:0] _2772;
    wire [2:0] _78;
    reg [2:0] _2755;
    wire _2969;
    wire [2:0] _2971;
    wire [2:0] _2789;
    wire _2785;
    wire _2786;
    wire _2783;
    wire _2787;
    wire [2:0] _2790;
    wire _2780;
    wire _2781;
    wire _2778;
    wire _2777;
    wire _2779;
    wire _2782;
    wire [2:0] _2792;
    wire _2773;
    wire [2:0] _2793;
    wire [2:0] _79;
    reg [2:0] _2776;
    wire _2966;
    wire [2:0] _2968;
    wire [2:0] _2972;
    wire [2:0] _2980;
    wire [2:0] _2810;
    wire _2806;
    wire _2807;
    wire _2804;
    wire _2808;
    wire [2:0] _2811;
    wire _2801;
    wire _2802;
    wire _2799;
    wire _2798;
    wire _2800;
    wire _2803;
    wire [2:0] _2813;
    wire _2794;
    wire [2:0] _2814;
    wire [2:0] _80;
    reg [2:0] _2797;
    wire _2961;
    wire [2:0] _2963;
    wire [2:0] _2831;
    wire _2827;
    wire _2828;
    wire _2825;
    wire _2829;
    wire [2:0] _2832;
    wire _2822;
    wire _2823;
    wire _2820;
    wire _2819;
    wire _2821;
    wire _2824;
    wire [2:0] _2834;
    wire _2815;
    wire [2:0] _2835;
    wire [2:0] _81;
    reg [2:0] _2818;
    wire _2958;
    wire [2:0] _2960;
    wire [2:0] _2964;
    wire [2:0] _2852;
    wire _2848;
    wire _2849;
    wire _2846;
    wire _2850;
    wire [2:0] _2853;
    wire _2843;
    wire _2844;
    wire _2841;
    wire _2840;
    wire _2842;
    wire _2845;
    wire [2:0] _2855;
    wire _2836;
    wire [2:0] _2856;
    wire [2:0] _82;
    reg [2:0] _2839;
    wire _2954;
    wire [2:0] _2956;
    wire [2:0] _2873;
    wire _2869;
    wire _2870;
    wire _2867;
    wire _2871;
    wire [2:0] _2874;
    wire _2864;
    wire _2865;
    wire _2862;
    wire _2861;
    wire _2863;
    wire _2866;
    wire [2:0] _2876;
    wire _2857;
    wire [2:0] _2877;
    wire [2:0] _83;
    reg [2:0] _2860;
    wire _2951;
    wire [2:0] _2953;
    wire [2:0] _2957;
    wire [2:0] _2965;
    wire [2:0] _2981;
    wire _2946;
    wire _2945;
    wire _2947;
    wire _2943;
    wire _2942;
    wire _2944;
    wire _2948;
    wire _2939;
    wire _2938;
    wire _2940;
    wire _2936;
    wire _2935;
    wire _2937;
    wire _2941;
    wire _2949;
    wire [2:0] _2982;
    wire _2924;
    wire _2923;
    wire _2925;
    wire [2:0] _2927;
    wire _2919;
    wire _2918;
    wire _2920;
    wire [2:0] _2922;
    wire _2928;
    wire [2:0] _2929;
    wire _2912;
    wire _2911;
    wire _2913;
    wire [2:0] _2915;
    wire _2907;
    wire _2906;
    wire _2908;
    wire [2:0] _2910;
    wire _2916;
    wire [2:0] _2917;
    wire _2930;
    wire [2:0] _2931;
    wire _2898;
    wire _2897;
    wire _2899;
    wire [2:0] _2901;
    wire _2893;
    wire _2892;
    wire _2894;
    wire [2:0] _2896;
    wire _2902;
    wire [2:0] _2903;
    wire _2886;
    wire _2885;
    wire _2887;
    wire [2:0] _2889;
    wire _2881;
    wire _2880;
    wire _2882;
    wire [2:0] _2884;
    wire _2890;
    wire [2:0] _2891;
    wire _2904;
    wire [2:0] _2905;
    wire _2932;
    wire [2:0] _2933;
    wire [2:0] _2934;
    wire [2:0] _2983;
    wire [2:0] _2878;
    wire _2984;
    wire [28:0] _2986;
    wire [31:0] _2988;
    wire [47:0] _2992;
    reg [47:0] _2995;
    wire [47:0] _84;
    reg [47:0] _3022;
    wire [2:0] _3015;
    wire [3:0] _2575;
    wire [3:0] _3004;
    wire [3:0] _3005;
    wire [3:0] _3003;
    wire [3:0] _3006;
    wire [3:0] _2232;
    wire _2233;
    wire _2689;
    reg _2998;
    wire _85;
    wire _2690;
    wire _3001;
    wire [3:0] _3007;
    reg [3:0] _3010;
    wire [3:0] _86;
    wire _2576;
    wire _2999;
    wire _88;
    wire _3000;
    wire [2:0] _3016;
    wire [2:0] _89;
    reg [2:0] _3013;
    reg [47:0] _3065;
    wire [4:0] _3272;
    wire _3273;
    wire _3274;
    reg [7:0] _3275;
    wire [4:0] _3266;
    wire _3267;
    wire _3268;
    reg [7:0] _3269;
    wire [4:0] _3260;
    wire _3261;
    wire _3262;
    reg [7:0] _3263;
    wire [4:0] _3254;
    wire _3255;
    wire _3256;
    reg [7:0] _3257;
    wire [4:0] _3248;
    wire _3249;
    wire _3250;
    reg [7:0] _3251;
    wire [4:0] _3242;
    wire _3243;
    wire _3244;
    reg [7:0] _3245;
    wire [4:0] _3236;
    wire _3237;
    wire _3238;
    reg [7:0] _3239;
    wire [4:0] _3230;
    wire _3231;
    wire _3232;
    reg [7:0] _3233;
    wire [4:0] _3224;
    wire _3225;
    wire _3226;
    reg [7:0] _3227;
    wire [4:0] _3218;
    wire _3219;
    wire _3220;
    reg [7:0] _3221;
    wire [4:0] _3212;
    wire _3213;
    wire _3214;
    reg [7:0] _3215;
    wire [4:0] _3206;
    wire _3207;
    wire _3208;
    reg [7:0] _3209;
    wire [4:0] _3200;
    wire _3201;
    wire _3202;
    reg [7:0] _3203;
    wire [4:0] _3194;
    wire _3195;
    wire _3196;
    reg [7:0] _3197;
    wire [4:0] _3188;
    wire _3189;
    wire _3190;
    reg [7:0] _3191;
    wire [4:0] _3182;
    wire _3183;
    wire _3184;
    reg [7:0] _3185;
    wire [4:0] _3176;
    wire _3177;
    wire _3178;
    reg [7:0] _3179;
    wire [4:0] _3170;
    wire _3171;
    wire _3172;
    reg [7:0] _3173;
    wire [4:0] _3164;
    wire _3165;
    wire _3166;
    reg [7:0] _3167;
    wire [4:0] _3158;
    wire _3159;
    wire _3160;
    reg [7:0] _3161;
    wire [4:0] _3152;
    wire _3153;
    wire _3154;
    reg [7:0] _3155;
    wire [4:0] _3146;
    wire _3147;
    wire _3148;
    reg [7:0] _3149;
    wire [4:0] _3140;
    wire _3141;
    wire _3142;
    reg [7:0] _3143;
    wire [4:0] _3134;
    wire _3135;
    wire _3136;
    reg [7:0] _3137;
    wire [4:0] _3128;
    wire _3129;
    wire _3130;
    reg [7:0] _3131;
    wire [4:0] _3122;
    wire _3123;
    wire _3124;
    reg [7:0] _3125;
    wire [4:0] _3116;
    wire _3117;
    wire _3118;
    reg [7:0] _3119;
    wire [4:0] _3110;
    wire _3111;
    wire _3112;
    reg [7:0] _3113;
    wire [4:0] _3104;
    wire _3105;
    wire _3106;
    reg [7:0] _3107;
    wire [4:0] _3098;
    wire _3099;
    wire _3100;
    reg [7:0] _3101;
    wire _3093;
    wire _3094;
    reg [7:0] _3095;
    wire [4:0] _3074;
    wire [4:0] _3075;
    wire [4:0] _92;
    reg [4:0] _3072;
    wire _3087;
    wire _3088;
    reg [7:0] _3089;
    wire [4:0] _3082;
    wire [4:0] _3083;
    wire [4:0] _93;
    reg [4:0] _3080;
    reg [7:0] _3276;
    wire [31:0] _3277;
    wire [31:0] _3278;
    wire [31:0] _97;
    reg [31:0] ts_reg;
    wire [1:0] _3280;
    wire [1:0] _2989;
    wire [1:0] _2991;
    reg [1:0] _3281;
    reg _3284;
    reg [1:0] _3287;
    reg _3290;
    wire _3291;
    wire _3292;
    wire _3293;
    wire [7:0] _3434;
    wire [7:0] _3435;
    wire [7:0] _3315;
    wire [7:0] _3313;
    wire [7:0] _3312;
    wire [7:0] _3311;
    wire [7:0] _3310;
    reg [7:0] _3314;
    wire [7:0] _3316;
    wire [7:0] _3317;
    wire [7:0] _3308;
    wire [7:0] _3309;
    wire [7:0] _3318;
    wire [7:0] _3352;
    wire [7:0] _3353;
    wire [7:0] _3355;
    wire [7:0] _3357;
    wire [7:0] _107;
    reg [7:0] f_poe;
    wire [7:0] _3436;
    wire [7:0] _110;
    wire [7:0] _5598;
    wire _3431;
    wire _3430;
    wire _3428;
    wire _3429;
    wire _3427;
    wire _3426;
    wire _3425;
    wire [2:0] _3424;
    reg _3432;
    wire _3422;
    wire _3421;
    wire _3419;
    wire _3420;
    wire _3418;
    wire _3417;
    wire _3416;
    wire [2:0] _3415;
    reg _3423;
    wire _3413;
    wire _3412;
    wire _3410;
    wire _3411;
    wire _3409;
    wire _3408;
    wire _3407;
    wire [2:0] _3406;
    reg _3414;
    wire _3404;
    wire _3403;
    wire _3401;
    wire _3402;
    wire _3400;
    wire _3399;
    wire _3398;
    wire [2:0] _3397;
    reg _3405;
    wire _3395;
    wire _3394;
    wire _3392;
    wire _3393;
    wire _3391;
    wire _3390;
    wire _3389;
    wire [2:0] _3388;
    reg _3396;
    wire _3386;
    wire _3385;
    wire _3383;
    wire _3384;
    wire _3382;
    wire _3381;
    wire _3380;
    wire [2:0] _3379;
    reg _3387;
    wire _3377;
    wire _3376;
    wire _3374;
    wire _3375;
    wire _3373;
    wire _3372;
    wire _3371;
    wire [2:0] _3370;
    reg _3378;
    wire _3368;
    wire _3367;
    wire _3365;
    wire _3366;
    wire _3364;
    wire _3363;
    wire [2:0] _5590;
    wire _5587;
    wire [1:0] _5588;
    wire [3:0] _5589;
    wire [6:0] _5591;
    wire [7:0] _5592;
    wire [7:0] _5593;
    wire _3349;
    wire _3348;
    wire _3347;
    wire _3345;
    wire _3346;
    wire _3343;
    wire _3344;
    wire _3340;
    wire _3341;
    wire _3342;
    wire _3337;
    wire _3338;
    wire _3339;
    wire _3334;
    wire _3333;
    wire _3335;
    wire _3332;
    wire _3336;
    wire [7:0] _3350;
    wire _3319;
    wire _3325;
    wire [7:0] _3351;
    wire [7:0] _5585;
    wire [7:0] _5581;
    wire [7:0] _5579;
    wire [7:0] _5578;
    wire [7:0] _5577;
    wire [7:0] _5576;
    reg [7:0] _5580;
    wire [7:0] _5582;
    wire [7:0] _5583;
    wire [7:0] _3306;
    wire [7:0] _3304;
    wire [7:0] _3303;
    wire [7:0] _3302;
    wire [7:0] _3301;
    reg [7:0] _3305;
    wire [7:0] _3307;
    wire [7:0] _5574;
    wire [7:0] _5575;
    wire [7:0] _5584;
    wire [7:0] _5586;
    wire [7:0] _5594;
    wire _3295;
    wire _3296;
    wire _3297;
    wire [7:0] _5595;
    wire [6:0] _2361;
    wire _2362;
    wire [6:0] _2359;
    wire _2360;
    wire _2363;
    wire [31:0] _112;
    wire [31:0] _5567;
    wire [31:0] _3551;
    wire [30:0] _3549;
    wire [31:0] _3550;
    wire [31:0] _3552;
    wire [30:0] _3546;
    wire [31:0] _3547;
    wire [30:0] _3539;
    wire [31:0] _3540;
    wire [31:0] _3542;
    wire [30:0] _3536;
    wire [31:0] _3537;
    wire [30:0] _3529;
    wire [31:0] _3530;
    wire [31:0] _3532;
    wire [30:0] _3526;
    wire [31:0] _3527;
    wire [30:0] _3519;
    wire [31:0] _3520;
    wire [31:0] _3522;
    wire [30:0] _3516;
    wire [31:0] _3517;
    wire [30:0] _3509;
    wire [31:0] _3510;
    wire [31:0] _3512;
    wire [30:0] _3506;
    wire [31:0] _3507;
    wire [30:0] _3499;
    wire [31:0] _3500;
    wire [31:0] _3502;
    wire [30:0] _3496;
    wire [31:0] _3497;
    wire [30:0] _3489;
    wire [31:0] _3490;
    wire [31:0] _3492;
    wire [30:0] _3486;
    wire [31:0] _3487;
    wire [30:0] _3479;
    wire [31:0] _3480;
    wire [31:0] _3482;
    wire [30:0] _3476;
    wire [31:0] _3477;
    wire [7:0] _3470;
    wire [7:0] _3469;
    wire [7:0] _3468;
    wire [7:0] _3467;
    wire [7:0] _3466;
    wire [7:0] _3465;
    wire [7:0] _3464;
    wire [7:0] _3463;
    wire [7:0] _3462;
    wire [7:0] _3461;
    wire [7:0] _3460;
    wire [7:0] _3459;
    wire [7:0] _3458;
    wire [7:0] _3457;
    wire [7:0] _3456;
    wire [7:0] _3455;
    wire [12:0] _3452;
    wire [12:0] _3453;
    wire [3:0] _3454;
    reg [7:0] _3471;
    wire [23:0] _3451;
    wire [31:0] _3472;
    wire _3449;
    wire _3450;
    wire [31:0] _3554;
    wire [31:0] _3444;
    wire [31:0] _3555;
    wire [31:0] _113;
    reg [31:0] _3442;
    wire [31:0] _3473;
    wire _3474;
    wire [31:0] _3483;
    wire _3484;
    wire [31:0] _3493;
    wire _3494;
    wire [31:0] _3503;
    wire _3504;
    wire [31:0] _3513;
    wire _3514;
    wire [31:0] _3523;
    wire _3524;
    wire [31:0] _3533;
    wire _3534;
    wire [31:0] _3543;
    wire _3544;
    wire [31:0] _3553;
    wire [31:0] _5568;
    wire f_sw_match;
    wire _5570;
    wire _5572;
    wire _5561;
    wire _5562;
    wire _5564;
    wire _5566;
    wire f_sw_last;
    wire _5557;
    wire _115;
    wire _5551;
    wire _5552;
    wire _5553;
    wire _5554;
    wire _5559;
    wire _3438;
    wire [1:0] _5543;
    wire [1:0] _5539;
    wire [1:0] _2552;
    wire _5530;
    wire [1:0] _5532;
    wire _5529;
    wire [1:0] _5534;
    wire _5528;
    wire [1:0] _5536;
    wire [1:0] _5537;
    wire [7:0] _2182;
    wire _2184;
    wire _2175;
    wire [15:0] _2170;
    wire _2171;
    wire _2172;
    wire _2169;
    wire _2173;
    wire _2176;
    wire [3:0] _2166;
    wire _2168;
    wire _2177;
    wire _2164;
    wire _2160;
    wire _2161;
    wire _2158;
    wire _2162;
    wire _2165;
    wire _2156;
    reg [2:0] _2150;
    wire [15:0] _2151;
    wire _2152;
    wire _2146;
    wire _2153;
    wire _2144;
    wire _2154;
    wire _2157;
    wire [1:0] _2143;
    reg _2178;
    wire _2142;
    wire _2179;
    wire _2139;
    wire [3:0] _2137;
    reg _2138;
    wire _2140;
    wire [15:0] _2132;
    wire _2134;
    wire [16:0] _2127;
    wire [15:0] _2123;
    wire [16:0] _2124;
    wire [16:0] _2125;
    reg [16:0] _2128;
    wire _2129;
    wire _2130;
    wire [15:0] _2119;
    wire _2121;
    wire _2103;
    wire [2:0] _2105;
    wire _2100;
    wire [2:0] _2102;
    wire _2106;
    wire [2:0] _2107;
    wire _2095;
    wire [2:0] _2097;
    wire _2092;
    wire [2:0] _2094;
    wire _2098;
    wire [2:0] _2099;
    wire _2108;
    wire [2:0] _2109;
    wire _2085;
    wire [2:0] _2087;
    wire _2082;
    wire [2:0] _2084;
    wire _2088;
    wire [2:0] _2089;
    wire _2077;
    wire [2:0] _2079;
    wire [7:0] _2073;
    wire _2074;
    wire [2:0] _2076;
    wire _2080;
    wire [2:0] _2081;
    wire _2090;
    wire [2:0] _2091;
    wire _2110;
    wire [2:0] _2111;
    wire [13:0] _2072;
    wire [16:0] _2112;
    wire [111:0] _2069;
    wire [15:0] _2070;
    wire [16:0] _2071;
    wire [16:0] _2113;
    reg [16:0] _2116;
    wire [16:0] _2068;
    wire _2117;
    wire _2118;
    wire _2122;
    wire _2131;
    wire [1:0] _2064;
    reg [15:0] _2065;
    wire _2067;
    wire _2135;
    wire [7:0] _2058;
    wire _2060;
    wire _2061;
    wire _2057;
    wire _2062;
    wire [7:0] _2051;
    wire [7:0] _2049;
    wire [7:0] _2050;
    wire [7:0] _2052;
    wire _2054;
    wire _2055;
    wire _2063;
    wire _2136;
    wire _2141;
    wire _2180;
    wire _2181;
    wire _2185;
    wire f_fire3;
    wire [7:0] _1733;
    wire _1735;
    wire _1721;
    wire _1717;
    wire _1718;
    wire _1715;
    wire _1719;
    wire _1722;
    wire [3:0] _1712;
    wire _1714;
    wire _1723;
    wire _1710;
    wire _1706;
    wire _1707;
    wire _1704;
    wire _1708;
    wire _1711;
    wire _1702;
    reg [2:0] _1696;
    wire [15:0] _1697;
    wire _1698;
    wire _1692;
    wire _1699;
    wire _1690;
    wire _1700;
    wire _1703;
    wire [1:0] _1689;
    reg _1724;
    wire _1688;
    wire _1725;
    wire _1680;
    wire [3:0] _1656;
    reg _1679;
    wire _1681;
    wire [15:0] _1651;
    wire _1653;
    wire [15:0] _1642;
    wire [16:0] _1643;
    wire [16:0] _1644;
    reg [16:0] _1647;
    wire _1648;
    wire _1649;
    wire [15:0] _1638;
    wire _1640;
    wire _1604;
    wire [2:0] _1624;
    wire _1583;
    wire [2:0] _1603;
    wire _1625;
    wire [2:0] _1626;
    wire _1560;
    wire [2:0] _1580;
    wire _1539;
    wire [2:0] _1559;
    wire _1581;
    wire [2:0] _1582;
    wire _1627;
    wire [2:0] _1628;
    wire _1514;
    wire [2:0] _1534;
    wire _1493;
    wire [2:0] _1513;
    wire _1535;
    wire [2:0] _1536;
    wire _1470;
    wire [2:0] _1490;
    wire [7:0] _1448;
    wire _1449;
    wire [2:0] _1469;
    wire _1491;
    wire [2:0] _1492;
    wire _1537;
    wire [2:0] _1538;
    wire _1629;
    wire [2:0] _1630;
    wire [16:0] _1631;
    wire [111:0] _1444;
    wire [15:0] _1445;
    wire [16:0] _1446;
    wire [16:0] _1632;
    reg [16:0] _1635;
    wire [16:0] _1426;
    wire _1636;
    wire _1637;
    wire _1641;
    wire _1650;
    wire [1:0] _1413;
    reg [15:0] _1423;
    wire _1425;
    wire _1654;
    wire [7:0] _1407;
    wire _1409;
    wire _1410;
    wire _1398;
    wire _1411;
    wire [7:0] _1391;
    wire [7:0] _1389;
    wire [7:0] _1390;
    wire [7:0] _1392;
    wire _1394;
    wire [127:0] _1372;
    wire [2:0] _5513;
    wire [2:0] _5509;
    wire _5504;
    wire [2:0] _5506;
    wire [7:0] _2543;
    wire _2545;
    wire _2546;
    wire _2541;
    wire _2542;
    wire f_unexp_now;
    wire _3559;
    wire _3560;
    wire _3562;
    wire _3563;
    wire _3558;
    wire _3556;
    wire _3564;
    wire _116;
    reg _2538;
    wire _2539;
    wire [15:0] _5495;
    wire [15:0] _5496;
    wire _5492;
    wire _5493;
    wire _5494;
    wire [15:0] _5497;
    wire [2:0] _5437;
    wire [2:0] _5435;
    wire [2:0] _5434;
    wire [2:0] _5433;
    wire [2:0] _5432;
    wire [7:0] _2043;
    wire _2045;
    wire _2036;
    wire _2032;
    wire _2033;
    wire _2030;
    wire _2034;
    wire _2037;
    wire [3:0] _2027;
    wire _2029;
    wire _2038;
    wire _2025;
    wire _2021;
    wire _2022;
    wire _2019;
    wire _2023;
    wire _2026;
    wire _2017;
    reg [2:0] _2011;
    wire [15:0] _2012;
    wire _2013;
    wire _2007;
    wire _2014;
    wire _2005;
    wire _2015;
    wire _2018;
    wire [1:0] _2004;
    reg _2039;
    wire _2003;
    wire _2040;
    wire _2000;
    wire [3:0] _1998;
    reg _1999;
    wire _2001;
    wire [15:0] _1993;
    wire _1995;
    wire [15:0] _1984;
    wire [16:0] _1985;
    wire [16:0] _1986;
    reg [16:0] _1989;
    wire _1990;
    wire _1991;
    wire [15:0] _1980;
    wire _1982;
    wire _1964;
    wire [2:0] _1966;
    wire _1961;
    wire [2:0] _1963;
    wire _1967;
    wire [2:0] _1968;
    wire _1956;
    wire [2:0] _1958;
    wire _1953;
    wire [2:0] _1955;
    wire _1959;
    wire [2:0] _1960;
    wire _1969;
    wire [2:0] _1970;
    wire _1946;
    wire [2:0] _1948;
    wire _1943;
    wire [2:0] _1945;
    wire _1949;
    wire [2:0] _1950;
    wire _1938;
    wire [2:0] _1940;
    wire [7:0] _1934;
    wire _1935;
    wire [2:0] _1937;
    wire _1941;
    wire [2:0] _1942;
    wire _1951;
    wire [2:0] _1952;
    wire _1971;
    wire [2:0] _1972;
    wire [16:0] _1973;
    wire [111:0] _1930;
    wire [15:0] _1931;
    wire [16:0] _1932;
    wire [16:0] _1974;
    reg [16:0] _1977;
    wire [16:0] _1929;
    wire _1978;
    wire _1979;
    wire _1983;
    wire _1992;
    wire [1:0] _1925;
    reg [15:0] _1926;
    wire _1928;
    wire _1996;
    wire [7:0] _1919;
    wire _1921;
    wire _1922;
    wire _1918;
    wire _1923;
    wire [7:0] _1912;
    wire [7:0] _1910;
    wire [7:0] _1911;
    wire [7:0] _1913;
    wire _1915;
    wire _1916;
    wire _1924;
    wire _1997;
    wire _2002;
    wire _2041;
    wire _2042;
    wire _2046;
    wire f_fire2;
    wire [1:0] _2191;
    wire _1768;
    wire [7:0] f_chgmask3;
    wire f_valid3;
    wire [7:0] _1758;
    wire [7:0] f_chgmask2;
    wire f_valid2;
    wire [7:0] _1752;
    wire [7:0] _1746;
    wire [7:0] f_chgmask0;
    wire [7:0] _1740;
    wire [7:0] f_watch;
    wire [7:0] _1741;
    wire [7:0] _1747;
    wire [7:0] _1753;
    wire [7:0] f_relevant;
    wire [7:0] _1760;
    wire _1762;
    wire _1763;
    wire f_amb_now;
    wire _1765;
    wire _1769;
    wire [7:0] _1731;
    wire [7:0] _3569;
    wire [7:0] _3570;
    wire _3566;
    wire [7:0] _3568;
    wire _3565;
    wire [7:0] _3571;
    wire [7:0] _3573;
    wire [7:0] _117;
    reg [7:0] _1730;
    wire [7:0] f_multi_eff;
    wire [7:0] _1904;
    wire _1906;
    wire _1897;
    wire _1893;
    wire _1894;
    wire _1891;
    wire _1895;
    wire _1898;
    wire [3:0] _1888;
    wire _1890;
    wire _1899;
    wire _1886;
    wire _1882;
    wire _1883;
    wire _1880;
    wire _1884;
    wire _1887;
    wire _1878;
    reg [2:0] _1872;
    wire [15:0] _1873;
    wire _1874;
    wire _1868;
    wire _1875;
    wire _1866;
    wire _1876;
    wire _1879;
    wire [1:0] _1865;
    reg _1900;
    wire [1:0] _119;
    wire [1:0] _3574;
    wire [1:0] _120;
    reg [1:0] _1685;
    wire _1687;
    wire _1864;
    wire _1901;
    wire _1861;
    wire _3578;
    wire _3576;
    wire _3579;
    wire _3581;
    wire _3583;
    wire _121;
    reg _1117;
    wire [15:0] _3590;
    wire [15:0] _3591;
    wire _3593;
    wire _3584;
    wire _3594;
    wire _3596;
    wire _3597;
    wire _3598;
    wire _3599;
    wire _3601;
    wire _3603;
    wire _122;
    reg _1114;
    wire [15:0] _124;
    wire [15:0] _126;
    wire [15:0] _3641;
    wire [15:0] _3642;
    wire [15:0] _3643;
    wire _3645;
    wire _3616;
    wire _3617;
    wire _3619;
    wire _3620;
    wire _3621;
    wire _3622;
    wire _3624;
    wire _127;
    reg g_crc_bad;
    wire _3618;
    wire _3635;
    wire [5:0] _3633;
    wire _3634;
    wire _3636;
    wire _3637;
    wire _3638;
    wire _3639;
    wire _3640;
    wire _3628;
    wire _3626;
    wire _3625;
    wire _3627;
    wire _3629;
    wire _128;
    reg g_resid_chk;
    wire _3646;
    wire _3648;
    wire _3650;
    wire _129;
    reg _1111;
    wire _3654;
    wire _3652;
    wire _3655;
    wire _3657;
    wire _3659;
    wire _130;
    reg _1127;
    wire [15:0] _3666;
    wire [15:0] _3667;
    wire _3669;
    wire _3660;
    wire _3670;
    wire _3672;
    wire _3673;
    wire _3674;
    wire _3675;
    wire _3677;
    wire _3679;
    wire _131;
    reg _1124;
    wire [15:0] _133;
    wire [15:0] _135;
    wire [15:0] _3717;
    wire [15:0] _3718;
    wire [15:0] _3719;
    wire _3721;
    wire _3692;
    wire _3693;
    wire _3695;
    wire _3696;
    wire _3697;
    wire _3698;
    wire _3700;
    wire _136;
    reg g_crc_bad_0;
    wire _3694;
    wire _3711;
    wire _3710;
    wire _3712;
    wire _3713;
    wire _3714;
    wire _3715;
    wire _3716;
    wire _3704;
    wire _3702;
    wire _3701;
    wire _3703;
    wire _3705;
    wire _137;
    reg g_resid_chk_0;
    wire _3722;
    wire _3724;
    wire _3726;
    wire _138;
    reg _1121;
    wire [7:0] _140;
    wire [6:0] _1677;
    wire [6:0] _1676;
    wire _1678;
    wire [15:0] _1673;
    wire _3731;
    wire _3730;
    wire _3732;
    wire _3729;
    wire _3733;
    wire _3728;
    wire _3734;
    wire [14:0] _3727;
    wire [15:0] _3735;
    wire [15:0] _141;
    reg [15:0] _1674;
    wire _1675;
    wire [5:0] _1209;
    wire [5:0] _3752;
    wire [5:0] _3748;
    wire [5:0] _3746;
    wire [5:0] _3749;
    wire _3067;
    wire _3076;
    wire _143;
    wire _3077;
    wire _3068;
    wire _3742;
    wire _3738;
    wire _3736;
    wire _3737;
    wire _3739;
    wire _3743;
    wire f_rx_push;
    wire _3069;
    wire _3744;
    wire [5:0] _3750;
    reg [5:0] _3753;
    wire [5:0] _145;
    wire _1210;
    wire _1669;
    wire [6:0] _3970;
    wire [7:0] _3971;
    wire _3968;
    wire _3967;
    wire _3966;
    wire _3965;
    wire _3964;
    wire _3963;
    wire _3962;
    wire _3961;
    wire [7:0] _3969;
    wire [7:0] _3960;
    reg [7:0] _3972;
    wire [7:0] _3973;
    wire [7:0] _146;
    reg [7:0] _1664;
    wire _1665;
    wire [7:0] _3984;
    wire [7:0] _3983;
    wire [7:0] _3982;
    wire [1:0] _3979;
    wire [1:0] _3977;
    wire [1:0] _3976;
    wire [1:0] _3975;
    wire [1:0] _3974;
    reg [1:0] _3978;
    wire [1:0] _3980;
    reg [7:0] _3985;
    wire [7:0] _3986;
    wire [7:0] _147;
    reg [7:0] _1659;
    wire _1661;
    wire [3:0] _1859;
    reg _1860;
    wire _1862;
    wire [15:0] _1854;
    wire _1856;
    wire [15:0] _1845;
    wire [16:0] _1846;
    wire [16:0] _1847;
    reg [16:0] _1850;
    wire _1851;
    wire _1852;
    wire [15:0] _1841;
    wire _1843;
    wire [2:0] _1619;
    wire [2:0] _4001;
    wire _3997;
    wire _3998;
    wire _3995;
    wire _3999;
    wire [2:0] _4002;
    wire _3992;
    wire _3993;
    wire _3991;
    wire _3994;
    wire [2:0] _4004;
    wire _3988;
    wire [2:0] _3990;
    wire _3987;
    wire [2:0] _4005;
    wire [2:0] _148;
    reg [2:0] _1615;
    wire _1617;
    wire [2:0] _1620;
    wire _1610;
    wire _1611;
    wire _1609;
    wire _1612;
    wire [2:0] _1622;
    wire _1606;
    wire _1607;
    wire [2:0] _1623;
    wire _1825;
    wire [2:0] _1827;
    wire [2:0] _1598;
    wire [2:0] _4020;
    wire _4016;
    wire _4017;
    wire _4014;
    wire _4018;
    wire [2:0] _4021;
    wire _4011;
    wire _4012;
    wire _4010;
    wire _4013;
    wire [2:0] _4023;
    wire _4007;
    wire [2:0] _4009;
    wire _4006;
    wire [2:0] _4024;
    wire [2:0] _149;
    reg [2:0] _1594;
    wire _1596;
    wire [2:0] _1599;
    wire _1589;
    wire _1590;
    wire _1588;
    wire _1591;
    wire [2:0] _1601;
    wire _1585;
    wire _1586;
    wire [2:0] _1602;
    wire _1822;
    wire [2:0] _1824;
    wire _1828;
    wire [2:0] _1829;
    wire [2:0] _1575;
    wire [2:0] _4039;
    wire _4035;
    wire _4036;
    wire _4033;
    wire _4037;
    wire [2:0] _4040;
    wire _4030;
    wire _4031;
    wire _4029;
    wire _4032;
    wire [2:0] _4042;
    wire _4026;
    wire [2:0] _4028;
    wire _4025;
    wire [2:0] _4043;
    wire [2:0] _150;
    reg [2:0] _1571;
    wire _1573;
    wire [2:0] _1576;
    wire _1566;
    wire _1567;
    wire _1565;
    wire _1568;
    wire [2:0] _1578;
    wire _1562;
    wire _1563;
    wire [2:0] _1579;
    wire _1817;
    wire [2:0] _1819;
    wire [2:0] _1554;
    wire [2:0] _4058;
    wire _4054;
    wire _4055;
    wire _4052;
    wire _4056;
    wire [2:0] _4059;
    wire _4049;
    wire _4050;
    wire _4048;
    wire _4051;
    wire [2:0] _4061;
    wire _4045;
    wire [2:0] _4047;
    wire _4044;
    wire [2:0] _4062;
    wire [2:0] _151;
    reg [2:0] _1550;
    wire _1552;
    wire [2:0] _1555;
    wire _1545;
    wire _1546;
    wire _1544;
    wire _1547;
    wire [2:0] _1557;
    wire _1541;
    wire _1542;
    wire [2:0] _1558;
    wire _1814;
    wire [2:0] _1816;
    wire _1820;
    wire [2:0] _1821;
    wire _1830;
    wire [2:0] _1831;
    wire [2:0] _1529;
    wire [2:0] _4077;
    wire _4073;
    wire _4074;
    wire _4071;
    wire _4075;
    wire [2:0] _4078;
    wire _4068;
    wire _4069;
    wire _4067;
    wire _4070;
    wire [2:0] _4080;
    wire _4064;
    wire [2:0] _4066;
    wire _4063;
    wire [2:0] _4081;
    wire [2:0] _152;
    reg [2:0] _1525;
    wire _1527;
    wire [2:0] _1530;
    wire _1520;
    wire _1521;
    wire _1519;
    wire _1522;
    wire [2:0] _1532;
    wire _1516;
    wire _1517;
    wire [2:0] _1533;
    wire _1807;
    wire [2:0] _1809;
    wire [2:0] _1508;
    wire [2:0] _4096;
    wire _4092;
    wire _4093;
    wire _4090;
    wire _4094;
    wire [2:0] _4097;
    wire _4087;
    wire _4088;
    wire _4086;
    wire _4089;
    wire [2:0] _4099;
    wire _4083;
    wire [2:0] _4085;
    wire _4082;
    wire [2:0] _4100;
    wire [2:0] _153;
    reg [2:0] _1504;
    wire _1506;
    wire [2:0] _1509;
    wire _1499;
    wire _1500;
    wire _1498;
    wire _1501;
    wire [2:0] _1511;
    wire _1495;
    wire _1496;
    wire [2:0] _1512;
    wire _1804;
    wire [2:0] _1806;
    wire _1810;
    wire [2:0] _1811;
    wire [2:0] _1485;
    wire [2:0] _4115;
    wire _4111;
    wire _4112;
    wire _4109;
    wire _4113;
    wire [2:0] _4116;
    wire _4106;
    wire _4107;
    wire _4105;
    wire _4108;
    wire [2:0] _4118;
    wire _4102;
    wire [2:0] _4104;
    wire _4101;
    wire [2:0] _4119;
    wire [2:0] _154;
    reg [2:0] _1481;
    wire _1483;
    wire [2:0] _1486;
    wire _1476;
    wire _1477;
    wire _1475;
    wire _1478;
    wire [2:0] _1488;
    wire _1472;
    wire _1473;
    wire [2:0] _1489;
    wire _1799;
    wire [2:0] _1801;
    wire [2:0] _1464;
    wire [2:0] _4134;
    wire _4130;
    wire _4131;
    wire _4128;
    wire _4132;
    wire [2:0] _4135;
    wire _4125;
    wire _4126;
    wire _4124;
    wire _4127;
    wire [2:0] _4137;
    wire _4121;
    wire [2:0] _4123;
    wire _4120;
    wire [2:0] _4138;
    wire [2:0] _155;
    reg [2:0] _1460;
    wire _1462;
    wire [2:0] _1465;
    wire _1455;
    wire _1456;
    wire _1454;
    wire _1457;
    wire [2:0] _1467;
    wire _1451;
    wire _1452;
    wire [2:0] _1468;
    wire [7:0] _1795;
    wire _1796;
    wire [2:0] _1798;
    wire _1802;
    wire [2:0] _1803;
    wire _1812;
    wire [2:0] _1813;
    wire _1832;
    wire [2:0] _1833;
    wire [16:0] _1834;
    wire _4141;
    wire [127:0] _4142;
    wire _4139;
    wire [127:0] _4143;
    wire [127:0] _156;
    reg [127:0] _1382;
    wire _1440;
    wire _1441;
    wire [127:0] _1442;
    wire _4146;
    wire [127:0] _4147;
    wire _4144;
    wire [127:0] _4148;
    wire [127:0] _157;
    reg [127:0] _1379;
    wire _1436;
    wire _1437;
    wire [127:0] _1438;
    wire _4151;
    wire [127:0] _4152;
    wire _4149;
    wire [127:0] _4153;
    wire [127:0] _158;
    reg [127:0] _1376;
    wire _1432;
    wire _1433;
    wire [127:0] _1434;
    wire _5428;
    wire _5429;
    wire _5427;
    wire _5430;
    wire _5422;
    wire [127:0] _160;
    wire [7:0] _5418;
    wire [3:0] _5415;
    wire _5417;
    wire [7:0] _5419;
    wire [7:0] _5413;
    wire [3:0] _5410;
    wire _5412;
    wire [7:0] _5414;
    wire [7:0] _5408;
    wire [3:0] _5406;
    wire [3:0] _5405;
    wire _5407;
    wire [7:0] _5409;
    wire [7:0] _5403;
    wire [3:0] _5401;
    wire [3:0] _5400;
    wire _5402;
    wire [7:0] _5404;
    wire [7:0] _5398;
    wire [3:0] _5396;
    wire [3:0] _5395;
    wire _5397;
    wire [7:0] _5399;
    wire [7:0] _5393;
    wire [3:0] _5391;
    wire [3:0] _5390;
    wire _5392;
    wire [7:0] _5394;
    wire [7:0] _5388;
    wire [3:0] _5386;
    wire [3:0] _5385;
    wire _5387;
    wire [7:0] _5389;
    wire [7:0] _5383;
    wire [3:0] _5381;
    wire [3:0] _5380;
    wire _5382;
    wire [7:0] _5384;
    wire [7:0] _5378;
    wire [3:0] _5375;
    wire _5377;
    wire [7:0] _5379;
    wire [7:0] _5373;
    wire [3:0] _5371;
    wire [3:0] _5370;
    wire _5372;
    wire [7:0] _5374;
    wire [7:0] _5368;
    wire [3:0] _5366;
    wire [3:0] _5365;
    wire _5367;
    wire [7:0] _5369;
    wire [7:0] _5363;
    wire [3:0] _5361;
    wire [3:0] _5360;
    wire _5362;
    wire [7:0] _5364;
    wire [7:0] _5358;
    wire [3:0] _5356;
    wire [3:0] _5355;
    wire _5357;
    wire [7:0] _5359;
    wire [7:0] _5353;
    wire [3:0] _5351;
    wire [3:0] _5350;
    wire _5352;
    wire [7:0] _5354;
    wire [7:0] _5348;
    wire [3:0] _5346;
    wire [3:0] _5345;
    wire _5347;
    wire [7:0] _5349;
    wire [7:0] _162;
    wire [7:0] _4161;
    wire [7:0] _163;
    reg [7:0] _4160;
    wire [7:0] _4174;
    wire [7:0] _164;
    reg [7:0] f_pkt_wd1;
    wire [7:0] _4187;
    wire [7:0] _165;
    reg [7:0] f_pkt_wd0;
    reg [7:0] _5343;
    wire [7:0] _5342;
    wire [3:0] _5340;
    wire [3:0] _5339;
    wire _5341;
    wire [7:0] _5344;
    wire [127:0] _5420;
    wire [127:0] _5421;
    reg [127:0] _5423[0:255];
    wire [1:0] _5336;
    wire [5:0] _167;
    wire [5:0] _4200;
    wire [5:0] _4199;
    wire [5:0] _4198;
    wire [5:0] _4197;
    reg [5:0] _4201;
    wire _4202;
    wire _4203;
    wire [5:0] _4204;
    wire [5:0] _169;
    wire [5:0] _4191;
    wire [5:0] _170;
    reg [5:0] _4190;
    wire [1:0] f_policy;
    wire _4194;
    wire [5:0] _4195;
    wire [5:0] _4196;
    wire [5:0] _4205;
    wire _4192;
    wire [5:0] _4206;
    wire [5:0] _4207;
    wire [5:0] _171;
    reg [5:0] _2254;
    wire [7:0] _5337;
    wire [12:0] _4211;
    wire [12:0] _4209;
    wire [12:0] _4212;
    wire [12:0] _172;
    reg [12:0] f_sw_cnt;
    wire [7:0] _5334;
    wire [7:0] _174;
    reg [11:0] _4628;
    wire [11:0] _4625;
    wire [11:0] _4216;
    wire [11:0] _4217;
    wire [11:0] _175;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _4626;
    wire [11:0] _4622;
    wire [11:0] _4221;
    wire [11:0] _4222;
    wire [11:0] _176;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _4623;
    wire [11:0] _4226;
    wire [11:0] _177;
    reg [11:0] _4225;
    wire [11:0] _4624;
    wire [11:0] _4627;
    wire _2450;
    wire _4291;
    wire _4292;
    wire _4288;
    wire _4289;
    wire _4293;
    wire _4295;
    wire _4156;
    wire [11:0] _179;
    wire [12:0] _2375;
    wire _2378;
    wire _2379;
    wire _181;
    wire _4230;
    wire _182;
    reg _4229;
    wire _4284;
    wire _4285;
    wire _183;
    reg _419;
    wire _4286;
    wire _184;
    wire _2380;
    wire _2381;
    wire _4154;
    wire _186;
    wire _4155;
    wire _4157;
    wire _4297;
    wire _4299;
    wire _187;
    reg _4282;
    wire _4277;
    wire _4278;
    wire _4254;
    wire _4255;
    wire _4256;
    wire _4279;
    wire f_pkt_gh;
    wire _5328;
    wire _5326;
    wire _4249;
    wire _4244;
    wire _5308;
    wire _5309;
    wire _5310;
    wire [1:0] _5313;
    wire _5301;
    wire _5302;
    wire _5303;
    wire _5304;
    wire [1:0] _5306;
    wire [2:0] _5287;
    wire [2:0] _5284;
    wire _5280;
    wire _5278;
    wire _5279;
    wire _5281;
    wire [2:0] _5285;
    wire _5276;
    wire [2:0] _5288;
    wire _5289;
    wire [2:0] _5270;
    wire _5266;
    wire _5264;
    wire _5265;
    wire _5267;
    wire [2:0] _5271;
    wire _5262;
    wire [2:0] _5273;
    wire _5274;
    wire _5290;
    wire _5291;
    wire _5292;
    wire _5258;
    wire _5256;
    wire _5259;
    wire [15:0] _5251;
    wire _5252;
    wire _5249;
    wire _5253;
    wire _5247;
    wire _5248;
    wire _5254;
    wire _5260;
    wire _5293;
    wire [1:0] _5295;
    wire [1:0] _5297;
    wire [1:0] _5243;
    wire _5237;
    wire [1:0] _5239;
    wire [1:0] _5241;
    wire [1:0] _5244;
    wire _4330;
    wire _4331;
    wire _188;
    reg _4302;
    wire _4343;
    wire _4341;
    wire _4342;
    reg _4344;
    wire _4345;
    wire _4346;
    wire _4338;
    wire _4335;
    wire _4332;
    wire _4333;
    wire _4336;
    wire _4337;
    wire _4339;
    wire _4347;
    wire _4349;
    wire _4351;
    wire _4353;
    wire _4355;
    wire _189;
    reg f_lane0_out;
    wire _727;
    wire _728;
    wire _721;
    wire _722;
    wire _718;
    wire _191;
    wire _715;
    wire _716;
    wire _717;
    wire _719;
    wire _723;
    wire _724;
    wire _729;
    wire [1:0] _5246;
    wire _691;
    wire [13:0] _679;
    wire [15:0] _680;
    wire [14:0] _676;
    wire [15:0] _677;
    wire [15:0] _681;
    wire [14:0] _673;
    wire [15:0] _674;
    wire _671;
    wire [15:0] _682;
    wire [15:0] _684;
    reg [15:0] _687;
    wire _688;
    wire [13:0] _662;
    wire [15:0] _663;
    wire [14:0] _659;
    wire [15:0] _660;
    wire [15:0] _664;
    wire [14:0] _656;
    wire [15:0] _657;
    wire _654;
    wire [15:0] _665;
    reg [15:0] _668;
    wire _669;
    wire _653;
    wire _670;
    wire _645;
    wire [19:0] _613;
    wire [19:0] _611;
    wire [19:0] _610;
    wire [19:0] _612;
    wire [19:0] _614;
    wire [17:0] _615;
    wire [19:0] _616;
    wire [15:0] _617;
    reg [15:0] _620;
    wire _621;
    wire _622;
    wire [19:0] _598;
    wire [14:0] _591;
    wire [15:0] _592;
    wire [19:0] _593;
    wire [17:0] _594;
    wire [19:0] _596;
    wire [19:0] _599;
    wire [19:0] _601;
    wire [17:0] _602;
    wire [19:0] _603;
    wire [15:0] _604;
    reg [15:0] _607;
    wire _608;
    wire _623;
    wire [19:0] _573;
    wire [19:0] _575;
    wire [19:0] _577;
    wire [17:0] _578;
    wire [19:0] _579;
    wire [15:0] _580;
    reg [15:0] _583;
    wire _584;
    wire _585;
    wire [19:0] _561;
    wire [14:0] _554;
    wire [15:0] _555;
    wire [19:0] _556;
    wire [17:0] _557;
    wire [19:0] _559;
    wire [19:0] _562;
    wire [19:0] _564;
    wire [17:0] _565;
    wire [19:0] _566;
    wire [15:0] _567;
    reg [15:0] _570;
    wire _571;
    wire _586;
    wire [19:0] _538;
    wire [19:0] _537;
    wire [19:0] _539;
    wire [19:0] _541;
    wire [17:0] _542;
    wire [19:0] _543;
    wire [15:0] _544;
    reg [15:0] _547;
    wire _548;
    wire _549;
    wire [19:0] _522;
    wire [14:0] _515;
    wire [15:0] _516;
    wire [19:0] _517;
    wire [17:0] _518;
    wire [19:0] _520;
    wire [19:0] _523;
    wire [19:0] _525;
    wire [17:0] _526;
    wire [19:0] _527;
    wire [15:0] _528;
    reg [15:0] _531;
    wire _535;
    wire _550;
    wire _510;
    wire _511;
    wire _587;
    wire _5233;
    wire _503;
    wire _502;
    wire _501;
    wire _500;
    wire _499;
    wire _498;
    wire _497;
    wire _496;
    reg _504;
    reg _507;
    wire _508;
    wire _5230;
    wire _5231;
    wire _5232;
    wire [15:0] _636;
    wire [14:0] _634;
    wire [15:0] _635;
    wire [15:0] _637;
    reg [15:0] _640;
    wire _641;
    wire _642;
    wire [15:0] _5217;
    wire [15:0] _5214;
    wire [15:0] _5215;
    wire [15:0] _5218;
    wire [15:0] _5220;
    wire [15:0] _5222;
    wire _4387;
    wire [16:0] _4379;
    reg [16:0] _4382;
    wire [16:0] _4374;
    wire [16:0] _4373;
    wire [16:0] _4375;
    reg [16:0] _4378;
    wire [7:0] _193;
    wire [8:0] _4391;
    wire [7:0] _4393;
    wire [7:0] _4394;
    wire [7:0] _4395;
    wire [7:0] _4397;
    wire [7:0] _194;
    reg [7:0] _4364;
    wire [8:0] _4390;
    wire [8:0] _4392;
    wire _4398;
    wire _4399;
    wire _4400;
    wire _4402;
    wire _195;
    reg g_extra;
    wire [16:0] _4383;
    wire [16:0] _4369;
    wire _4384;
    wire _4367;
    wire _4366;
    wire _4368;
    wire _4385;
    wire _4388;
    wire _4365;
    wire _4389;
    wire [15:0] _5224;
    wire _4360;
    wire _5211;
    wire _5204;
    wire _2298;
    wire _2291;
    wire [2:0] _197;
    wire [2:0] _5193;
    wire [2:0] _5194;
    wire [2:0] _5189;
    wire _5185;
    wire _5183;
    wire _5184;
    wire _5186;
    wire [2:0] _5190;
    wire _5181;
    wire [2:0] _5195;
    wire [2:0] _5196;
    wire [2:0] _5175;
    wire [2:0] _5176;
    wire [2:0] _5171;
    wire _5167;
    wire _5165;
    wire _5166;
    wire _5168;
    wire [2:0] _5172;
    wire _5163;
    wire [2:0] _5177;
    wire [7:0] _4418;
    wire [7:0] _4419;
    wire [7:0] _198;
    reg [7:0] g_lim;
    wire [15:0] _1142;
    wire [15:0] _200;
    wire [14:0] _3664;
    wire [15:0] _3665;
    wire [15:0] _4420;
    wire [15:0] _4421;
    wire [15:0] _4422;
    wire [15:0] _4424;
    wire [15:0] _201;
    reg [15:0] g_sr;
    wire [3:0] _4410;
    wire [3:0] _203;
    wire _4411;
    wire [3:0] _4412;
    wire [7:0] _4414;
    wire [7:0] _4408;
    wire [7:0] _4415;
    wire [15:0] _4416;
    wire _4417;
    wire _4445;
    wire [5:0] _4431;
    wire _4432;
    wire [9:0] _4427;
    wire _4429;
    wire _4425;
    wire _205;
    wire _4426;
    wire _4430;
    wire _4433;
    wire _4435;
    wire _4436;
    wire _4437;
    wire _4438;
    wire _4439;
    wire _4441;
    wire _4443;
    wire _206;
    reg g_len_cap;
    wire _4446;
    wire _4448;
    wire _207;
    reg g_len_known;
    wire [15:0] _1143;
    wire [15:0] _5155;
    wire [15:0] _5156;
    wire [15:0] _5157;
    wire _5130;
    wire _4326;
    wire _4325;
    wire _4324;
    wire _4323;
    wire _4322;
    wire _4321;
    wire _4320;
    wire _4316;
    wire _4315;
    wire _4314;
    wire _4313;
    wire _4312;
    wire _4311;
    wire _4310;
    wire _4459;
    wire _4461;
    wire _4463;
    wire _208;
    reg _4248;
    wire [7:0] _4467;
    wire [7:0] _209;
    reg [7:0] _4466;
    wire [7:0] _210;
    wire _4303;
    wire _4304;
    wire [7:0] _4305;
    wire _211;
    wire _2296;
    wire [5:0] _5036;
    wire [5:0] _5034;
    wire [5:0] _5037;
    wire _1212;
    wire _3763;
    wire _3760;
    wire _213;
    wire _3761;
    wire _5030;
    wire _1319;
    wire _1320;
    wire _1313;
    wire [2:0] _1307;
    wire _1302;
    wire g_tx_bit;
    wire _1303;
    wire _1304;
    wire _1305;
    wire [2:0] _1308;
    wire _1310;
    wire _1311;
    wire _1276;
    wire _1312;
    wire _1314;
    reg _1317;
    wire _1272;
    wire [5:0] _1263;
    wire _1264;
    wire _1265;
    wire [9:0] _1259;
    wire _1261;
    wire _1262;
    wire _1266;
    wire _5018;
    wire _5019;
    wire _5020;
    wire [1:0] _5023;
    wire _5011;
    wire _5012;
    wire _5013;
    wire _5014;
    wire [1:0] _5016;
    wire [2:0] _4997;
    wire [2:0] _4994;
    wire _4990;
    wire _4988;
    wire _4989;
    wire _4991;
    wire [2:0] _4995;
    wire _4986;
    wire [2:0] _4998;
    wire _4999;
    wire [2:0] _4980;
    wire _4976;
    wire _4974;
    wire _4975;
    wire _4977;
    wire [2:0] _4981;
    wire _4972;
    wire [2:0] _4983;
    wire _4984;
    wire _5000;
    wire _5001;
    wire _5002;
    wire _4968;
    wire _4966;
    wire _4969;
    wire [15:0] _4961;
    wire _4962;
    wire _4959;
    wire _4963;
    wire _4957;
    wire _4958;
    wire _4964;
    wire _4970;
    wire _5003;
    wire [1:0] _5005;
    wire [1:0] _5007;
    wire [1:0] _4953;
    wire _4947;
    wire [1:0] _4949;
    wire [1:0] _4951;
    wire [1:0] _4954;
    wire _4498;
    wire _4499;
    wire _214;
    reg _4470;
    wire _4511;
    wire _4509;
    wire _4510;
    reg _4512;
    wire _4513;
    wire _4514;
    wire _4506;
    wire _4503;
    wire _4500;
    wire _4501;
    wire _4504;
    wire _4505;
    wire _4507;
    wire _4515;
    wire _4517;
    wire _4519;
    wire _4521;
    wire _4523;
    wire _215;
    reg f_lane1_out;
    wire _1057;
    wire _1058;
    wire _1021;
    wire [13:0] _1009;
    wire [15:0] _1010;
    wire [14:0] _1006;
    wire [15:0] _1007;
    wire [15:0] _1011;
    wire [14:0] _1003;
    wire [15:0] _1004;
    wire _1001;
    wire [15:0] _1012;
    wire [15:0] _1014;
    reg [15:0] _1017;
    wire _1018;
    wire [13:0] _992;
    wire [15:0] _993;
    wire [14:0] _989;
    wire [15:0] _990;
    wire [15:0] _994;
    wire [14:0] _986;
    wire [15:0] _987;
    wire _984;
    wire [15:0] _995;
    reg [15:0] _998;
    wire _999;
    wire _983;
    wire _1000;
    wire _975;
    wire [19:0] _940;
    wire [19:0] _942;
    wire [19:0] _944;
    wire [17:0] _945;
    wire [19:0] _946;
    wire [15:0] _947;
    reg [15:0] _950;
    wire _951;
    wire _952;
    wire [19:0] _928;
    wire [14:0] _921;
    wire [15:0] _922;
    wire [19:0] _923;
    wire [17:0] _924;
    wire [19:0] _926;
    wire [19:0] _929;
    wire [19:0] _931;
    wire [17:0] _932;
    wire [19:0] _933;
    wire [15:0] _934;
    reg [15:0] _937;
    wire _938;
    wire _953;
    wire [19:0] _903;
    wire [19:0] _905;
    wire [19:0] _907;
    wire [17:0] _908;
    wire [19:0] _909;
    wire [15:0] _910;
    reg [15:0] _913;
    wire _914;
    wire _915;
    wire [19:0] _891;
    wire [14:0] _884;
    wire [15:0] _885;
    wire [19:0] _886;
    wire [17:0] _887;
    wire [19:0] _889;
    wire [19:0] _892;
    wire [19:0] _894;
    wire [17:0] _895;
    wire [19:0] _896;
    wire [15:0] _897;
    reg [15:0] _900;
    wire _901;
    wire _916;
    wire [19:0] _867;
    wire [19:0] _869;
    wire [19:0] _871;
    wire [17:0] _872;
    wire [19:0] _873;
    wire [15:0] _874;
    reg [15:0] _877;
    wire _878;
    wire _879;
    wire [19:0] _852;
    wire [14:0] _845;
    wire [15:0] _846;
    wire [19:0] _847;
    wire [17:0] _848;
    wire [19:0] _850;
    wire [19:0] _853;
    wire [19:0] _855;
    wire [17:0] _856;
    wire [19:0] _857;
    wire [15:0] _858;
    reg [15:0] _861;
    wire _865;
    wire _880;
    wire _840;
    wire _841;
    wire _917;
    wire _4943;
    wire _833;
    wire _832;
    wire _831;
    wire _830;
    wire _829;
    wire _828;
    wire _827;
    wire [7:0] _217;
    reg [7:0] _495;
    wire _826;
    reg _834;
    reg _837;
    wire _838;
    wire _4940;
    wire _4941;
    wire _4942;
    wire [14:0] _964;
    wire [15:0] _965;
    wire [15:0] _967;
    reg [15:0] _970;
    wire _971;
    wire _972;
    wire [15:0] _4927;
    wire [15:0] _4924;
    wire [15:0] _4925;
    wire [15:0] _4928;
    wire [15:0] _4930;
    wire [15:0] _4932;
    wire _4555;
    wire [16:0] _4547;
    reg [16:0] _4550;
    wire [16:0] _4541;
    wire [16:0] _4543;
    reg [16:0] _4546;
    wire [7:0] _219;
    wire [8:0] _4559;
    wire [7:0] _4561;
    wire [7:0] _4562;
    wire [7:0] _4563;
    wire [7:0] _4565;
    wire [7:0] _220;
    reg [7:0] _4532;
    wire [8:0] _4558;
    wire [8:0] _4560;
    wire _4566;
    wire _4567;
    wire _4568;
    wire _4570;
    wire _221;
    reg g_extra_0;
    wire [16:0] _4551;
    wire [16:0] _4537;
    wire _4552;
    wire _4535;
    wire _4534;
    wire _4536;
    wire _4553;
    wire _4556;
    wire _4533;
    wire _4557;
    wire [15:0] _4934;
    wire _4528;
    wire _4921;
    wire _4914;
    wire _2314;
    wire _2307;
    wire [2:0] _223;
    wire [2:0] _4903;
    wire [2:0] _4904;
    wire [2:0] _4899;
    wire _4895;
    wire _4893;
    wire _4894;
    wire _4896;
    wire [2:0] _4900;
    wire _4891;
    wire [2:0] _4905;
    wire [2:0] _4906;
    wire [2:0] _4885;
    wire [2:0] _4886;
    wire [2:0] _4881;
    wire _4877;
    wire _4875;
    wire _4876;
    wire _4878;
    wire [2:0] _4882;
    wire _4873;
    wire [2:0] _4887;
    wire [7:0] _4586;
    wire [7:0] _4587;
    wire [7:0] _224;
    reg [7:0] g_lim_0;
    wire [15:0] _1255;
    wire [15:0] _226;
    wire [14:0] _3588;
    wire [15:0] _3589;
    wire [15:0] _4588;
    wire [15:0] _4589;
    wire [15:0] _4590;
    wire [15:0] _4592;
    wire [15:0] _227;
    reg [15:0] g_sr_0;
    wire [3:0] _4578;
    wire [3:0] _229;
    wire _4579;
    wire [3:0] _4580;
    wire [7:0] _4582;
    wire [5:0] _231;
    wire [7:0] _4576;
    wire [7:0] _4583;
    wire [15:0] _4584;
    wire _4585;
    wire _4613;
    wire [5:0] _4599;
    wire _4600;
    wire [9:0] _4595;
    wire _4597;
    wire _4593;
    wire _233;
    wire _4594;
    wire _4598;
    wire _4601;
    wire _4603;
    wire _4604;
    wire _4605;
    wire _4606;
    wire _4607;
    wire _4609;
    wire _4611;
    wire _234;
    reg g_len_cap_0;
    wire _4614;
    wire _4616;
    wire _235;
    reg g_len_known_0;
    wire [15:0] _1256;
    wire [15:0] _4865;
    wire [15:0] _4866;
    wire [15:0] _4867;
    wire _4840;
    wire _4494;
    wire _4493;
    wire _4492;
    wire _4491;
    wire _4490;
    wire _4489;
    wire _4488;
    wire _4484;
    wire _4483;
    wire _4482;
    wire _4481;
    wire _4480;
    wire _4479;
    wire _4478;
    wire [7:0] _441;
    wire [7:0] _440;
    wire [7:0] _439;
    wire [7:0] _438;
    wire [7:0] _437;
    wire [7:0] _436;
    wire [7:0] _435;
    wire [7:0] _434;
    wire [7:0] _433;
    wire [7:0] _432;
    wire [7:0] _431;
    wire [7:0] _430;
    wire [7:0] _429;
    wire [7:0] _428;
    wire [7:0] _427;
    wire [7:0] _426;
    wire [3:0] _4630;
    wire [3:0] _236;
    reg [3:0] _425;
    reg [7:0] _442;
    wire _4275;
    wire _4276;
    wire _2467;
    wire _2468;
    wire [12:0] _2462;
    wire [11:0] _238;
    wire [12:0] _2461;
    wire [12:0] f_pkt_addr1;
    wire _2464;
    wire _2465;
    wire [11:0] _240;
    wire [11:0] _4643;
    wire [11:0] _4644;
    wire [11:0] _4641;
    wire _4639;
    wire [11:0] _4642;
    wire _2456;
    wire f_pkt_wr1;
    wire _4632;
    wire _4634;
    wire _4636;
    wire _241;
    reg f_pkt_wv1;
    wire _2438;
    wire _2458;
    wire _2433;
    wire f_pkt_push1;
    wire _2459;
    wire f_pkt_acc1;
    wire [11:0] _4645;
    wire [11:0] _4647;
    wire [11:0] _242;
    reg [11:0] _412;
    wire _2460;
    wire _2466;
    wire _2469;
    wire _4272;
    wire _4267;
    wire _2335;
    wire _4655;
    wire _4657;
    wire _243;
    reg _4261;
    wire _4257;
    wire _4258;
    wire _4262;
    wire _4263;
    wire _4268;
    wire _4273;
    wire f_pkt_tx_req1;
    wire _4620;
    wire _4681;
    wire [6:0] _407;
    wire _4661;
    wire [6:0] _245;
    wire _4659;
    wire _4662;
    wire [6:0] _4664;
    wire [6:0] _4665;
    wire [6:0] _246;
    reg [6:0] _409;
    wire [12:0] _2377;
    wire _2491;
    wire _2492;
    wire [12:0] _2486;
    wire [11:0] _248;
    wire [12:0] _2485;
    wire [12:0] f_pkt_addr0;
    wire _2488;
    wire _2489;
    wire [11:0] _250;
    wire [11:0] _4671;
    wire [11:0] _4668;
    wire _4666;
    wire [11:0] _4669;
    wire [11:0] _4672;
    wire [11:0] _4674;
    wire [11:0] _251;
    reg [11:0] _415;
    wire _2484;
    wire _2490;
    wire _2493;
    wire [1:0] _4677;
    wire [1:0] _4679;
    wire [1:0] _252;
    reg [1:0] _2454;
    wire _2480;
    wire f_pkt_wr0;
    wire _2478;
    wire _2482;
    wire _2473;
    wire f_pkt_push0;
    wire _2483;
    wire f_pkt_acc0;
    wire _4683;
    wire _4685;
    wire _253;
    reg f_pkt_wv0;
    wire _4252;
    wire _4253;
    wire _4617;
    wire _4618;
    wire _4619;
    wire f_pkt_g1;
    wire _4686;
    wire _4688;
    wire _4690;
    wire _254;
    reg _4271;
    wire [7:0] _4694;
    wire [7:0] _255;
    reg [7:0] _4693;
    wire [7:0] _256;
    wire _3955;
    wire _3956;
    reg [7:0] _3957;
    wire _3949;
    wire _3950;
    reg [7:0] _3951;
    wire _3943;
    wire _3944;
    reg [7:0] _3945;
    wire _3937;
    wire _3938;
    reg [7:0] _3939;
    wire _3931;
    wire _3932;
    reg [7:0] _3933;
    wire _3925;
    wire _3926;
    reg [7:0] _3927;
    wire _3919;
    wire _3920;
    reg [7:0] _3921;
    wire _3913;
    wire _3914;
    reg [7:0] _3915;
    wire _3907;
    wire _3908;
    reg [7:0] _3909;
    wire _3901;
    wire _3902;
    reg [7:0] _3903;
    wire _3895;
    wire _3896;
    reg [7:0] _3897;
    wire _3889;
    wire _3890;
    reg [7:0] _3891;
    wire _3883;
    wire _3884;
    reg [7:0] _3885;
    wire _3877;
    wire _3878;
    reg [7:0] _3879;
    wire _3871;
    wire _3872;
    reg [7:0] _3873;
    wire _3865;
    wire _3866;
    reg [7:0] _3867;
    wire _3859;
    wire _3860;
    reg [7:0] _3861;
    wire _3853;
    wire _3854;
    reg [7:0] _3855;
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
    wire [4:0] _4696;
    wire [4:0] _4697;
    wire [4:0] _257;
    reg [4:0] _3767;
    wire _3769;
    wire _3770;
    wire [7:0] f_pkt_pd0;
    wire _4704;
    wire [7:0] _4705;
    wire [7:0] _4703;
    wire [7:0] _4706;
    wire [7:0] _258;
    reg [7:0] _4702;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _4742;
    wire [7:0] _4714;
    wire [7:0] _4712;
    wire [7:0] _4715;
    wire [7:0] _259;
    reg [7:0] _4711;
    wire [6:0] _4732;
    wire [7:0] _4733;
    wire [6:0] _4730;
    wire _4728;
    wire _4727;
    wire _4726;
    wire _4725;
    wire _4724;
    wire _4723;
    wire _4722;
    wire _4721;
    wire [2:0] _4719;
    wire [2:0] _4718;
    wire [2:0] _4717;
    wire [2:0] _4716;
    reg [2:0] _4720;
    reg _4729;
    wire [7:0] _4731;
    reg [7:0] _4734;
    wire [7:0] _4735;
    wire [7:0] _260;
    reg [7:0] _1668;
    wire _4713;
    wire _4739;
    wire _4707;
    wire _4708;
    wire _4737;
    wire [1:0] _2199;
    wire [1:0] _2198;
    wire [1:0] _2197;
    wire [1:0] _2196;
    reg [1:0] _2200;
    wire [1:0] _2202;
    wire _2204;
    wire _2205;
    reg f_eng_push;
    wire _2214;
    wire _2211;
    wire _2212;
    wire _2210;
    wire _2213;
    wire _2215;
    wire _4740;
    wire _261;
    reg _1357;
    wire [7:0] _4741;
    wire [7:0] _4743;
    wire [7:0] _4744;
    wire [7:0] _262;
    wire [7:0] _263;
    wire [7:0] _265;
    wire [7:0] _3757;
    reg [7:0] _3771;
    wire [4:0] _4750;
    wire _4747;
    wire _2316;
    wire _2317;
    wire _2318;
    wire _2319;
    wire _2300;
    wire _2301;
    wire _2302;
    wire _2303;
    wire _2320;
    wire _2285;
    wire [1:0] _2280;
    wire [1:0] _2278;
    wire [1:0] _2277;
    wire [1:0] _2276;
    wire [1:0] _2275;
    reg [1:0] _2279;
    wire [1:0] _2281;
    wire _2283;
    wire _2286;
    wire _4745;
    wire _4746;
    wire _266;
    wire _4748;
    wire [4:0] _4751;
    wire [4:0] _267;
    reg [4:0] _3756;
    reg [7:0] _3958;
    wire _4471;
    wire _4472;
    wire [7:0] _4473;
    wire _268;
    wire _2312;
    wire _2310;
    wire _2311;
    wire _2313;
    wire [7:0] _4475;
    wire [6:0] _4170;
    wire [7:0] _4171;
    wire [6:0] _4168;
    wire [7:0] _4169;
    wire [7:0] _4172;
    wire [7:0] _4756;
    wire [7:0] _4757;
    wire [7:0] _4758;
    wire [7:0] _4759;
    wire [7:0] _4752;
    wire [7:0] _4753;
    wire [7:0] _4754;
    wire [7:0] _4755;
    wire [7:0] _4760;
    wire [7:0] _269;
    reg [7:0] g_byte;
    wire [7:0] _4476;
    wire _4477;
    wire [7:0] _4485;
    wire _271;
    wire [7:0] _4486;
    wire _4487;
    wire [2:0] _4768;
    wire [2:0] _4769;
    wire [2:0] _4770;
    wire [2:0] _4771;
    wire [2:0] _4772;
    wire [2:0] _4762;
    wire [2:0] _4763;
    wire [2:0] _4764;
    wire [2:0] _4765;
    wire [2:0] _4766;
    wire [2:0] _4773;
    wire [2:0] _4775;
    wire [2:0] _272;
    reg [2:0] g_bitpos;
    reg _4495;
    wire _274;
    wire [31:0] _276;
    wire [30:0] _4828;
    wire [31:0] _4830;
    wire _4821;
    wire _4822;
    wire [31:0] _4824;
    wire [30:0] _4818;
    wire [31:0] _4820;
    wire [31:0] _4825;
    wire [5:0] _278;
    wire [5:0] _4814;
    wire _4815;
    wire _4816;
    wire [9:0] _4809;
    wire _4811;
    wire _4812;
    wire _280;
    wire _4808;
    wire _4813;
    wire _4817;
    wire [31:0] _4826;
    wire [31:0] _4827;
    wire [5:0] _282;
    wire [5:0] _4785;
    wire [5:0] _4786;
    wire [5:0] _4787;
    wire [5:0] _4788;
    wire [5:0] _4779;
    wire [5:0] _4780;
    wire [5:0] _4781;
    wire [5:0] _4782;
    wire [5:0] _4783;
    wire [5:0] _4789;
    wire [5:0] _4790;
    wire [5:0] _4792;
    wire [5:0] _283;
    reg [5:0] g_left;
    wire _1298;
    wire _1299;
    wire _3608;
    wire _3607;
    wire _3609;
    wire _3610;
    wire [31:0] _4831;
    wire _1243;
    wire [31:0] _4832;
    wire [31:0] _4833;
    wire [31:0] _285;
    wire _4799;
    wire _4800;
    wire [31:0] _4802;
    wire [30:0] _4796;
    wire [31:0] _4798;
    wire [31:0] _4803;
    wire [30:0] _4793;
    wire [31:0] _4795;
    wire [31:0] _4804;
    wire [31:0] _4805;
    wire [31:0] _4806;
    wire [31:0] _4807;
    wire [31:0] _4834;
    wire [31:0] _4835;
    wire [31:0] _4837;
    wire [31:0] _286;
    reg [31:0] g_crc;
    wire _3614;
    wire _3615;
    wire _4496;
    wire _4497;
    wire _4838;
    wire _4839;
    wire _4841;
    wire _4843;
    wire _287;
    reg g_last;
    wire _1097;
    wire _1094;
    wire _1098;
    wire _4845;
    wire _4846;
    wire _4847;
    wire _4849;
    wire _288;
    reg g_prev;
    wire _1091;
    wire _4850;
    wire _4851;
    wire _289;
    reg _1087;
    wire _1083;
    wire _4853;
    wire _4855;
    wire _4857;
    wire _290;
    reg _1081;
    wire _1077;
    wire _1078;
    wire _1082;
    wire _1084;
    wire _1088;
    wire _1076;
    wire _1092;
    wire _1099;
    wire _1100;
    wire _1101;
    wire [15:0] _4868;
    wire [15:0] _4859;
    wire [15:0] _4860;
    wire [15:0] _4861;
    wire [15:0] _4862;
    wire [15:0] _4863;
    wire [15:0] _4869;
    wire [15:0] _4871;
    wire [15:0] _291;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _1293;
    wire _1300;
    wire [2:0] _4888;
    wire [2:0] _4889;
    wire [2:0] _4907;
    wire [2:0] _4909;
    wire [2:0] _292;
    reg [2:0] g_run;
    wire _1073;
    wire [1:0] _294;
    wire _1068;
    wire _1069;
    wire _1074;
    wire _2304;
    wire _2305;
    wire _2308;
    wire _1040;
    wire _1041;
    reg _1037;
    wire _1038;
    wire _1030;
    wire _1029;
    wire _1028;
    wire _1027;
    wire _1026;
    wire _1025;
    wire _1024;
    wire _1023;
    wire [2:0] _296;
    reg _1031;
    reg _1034;
    wire _1039;
    wire _298;
    wire _1042;
    wire _1288;
    wire _978;
    wire _979;
    wire _977;
    wire _980;
    wire _981;
    wire _982;
    wire _1285;
    wire _1284;
    wire _1286;
    wire _1289;
    wire _1290;
    wire _1291;
    wire _1282;
    wire _1281;
    wire _1283;
    wire _1292;
    wire _2309;
    wire _2315;
    wire _4910;
    wire _4911;
    wire _4912;
    wire _4916;
    wire _4638;
    wire _4918;
    wire _4651;
    wire _4649;
    wire _4652;
    wire _4653;
    wire _4920;
    wire _299;
    reg _4266;
    wire _4922;
    wire _300;
    wire _1277;
    wire _302;
    wire _1278;
    wire _1279;
    wire _1280;
    wire _4525;
    wire _4524;
    wire _4526;
    wire _4527;
    wire _4529;
    wire [15:0] _4935;
    wire [15:0] _4937;
    wire [15:0] _303;
    reg [15:0] g_ph;
    wire [15:0] _305;
    wire [14:0] _957;
    wire [15:0] _958;
    reg [15:0] _961;
    wire _962;
    wire _973;
    wire _4938;
    wire _4939;
    wire _4944;
    wire _4946;
    wire _306;
    reg g_hoff;
    wire _825;
    wire _839;
    wire _954;
    wire _819;
    wire _820;
    wire _817;
    wire _821;
    wire _955;
    wire _974;
    wire _976;
    wire _1019;
    wire _813;
    wire _814;
    wire _811;
    wire _815;
    wire _808;
    reg _805;
    wire _798;
    wire _797;
    wire _796;
    wire _795;
    wire _794;
    wire _793;
    wire _792;
    wire _791;
    wire [2:0] _308;
    reg _799;
    reg _802;
    wire _806;
    wire _807;
    wire _809;
    wire _816;
    wire _1022;
    wire _1043;
    wire [1:0] _310;
    wire _1051;
    wire _1052;
    wire _312;
    wire _1048;
    wire _314;
    wire _316;
    wire _1045;
    wire _1046;
    wire _1047;
    wire _1049;
    wire _1053;
    wire _1054;
    wire _1059;
    wire [1:0] _4956;
    wire [1:0] _5008;
    wire _1275;
    wire [1:0] _5010;
    wire _4777;
    wire [1:0] _5017;
    wire _784;
    wire [1:0] _5024;
    wire _781;
    wire _782;
    wire [1:0] _5026;
    wire [1:0] _317;
    reg [1:0] g_mode;
    wire _789;
    wire _790;
    wire _1044;
    wire _1244;
    wire _1258;
    wire _1267;
    wire _1273;
    wire _1318;
    wire _1321;
    wire _4698;
    wire _4699;
    wire _5028;
    wire _5031;
    wire _318;
    reg _1242;
    wire _1324;
    wire _1323;
    wire _1325;
    wire _1206;
    wire _1207;
    wire _1200;
    wire [2:0] _1194;
    wire _1189;
    wire g_tx_bit_0;
    wire _1190;
    wire _1191;
    wire _1192;
    wire [2:0] _1195;
    wire _1197;
    wire _1198;
    wire _1163;
    wire _1199;
    wire _1201;
    reg _1204;
    wire _1159;
    wire _1160;
    wire _1205;
    wire _1208;
    wire _3740;
    wire _320;
    wire _3741;
    wire _321;
    wire _3762;
    wire _3764;
    wire _5032;
    wire [5:0] _5038;
    reg [5:0] _5041;
    wire [5:0] _322;
    wire _1671;
    wire _2294;
    wire _2295;
    wire _2297;
    wire [7:0] _4307;
    wire [6:0] _4183;
    wire [7:0] _4184;
    wire [6:0] _4181;
    wire [7:0] _4182;
    wire [7:0] _4185;
    wire [7:0] _5046;
    wire [7:0] _5047;
    wire [7:0] _5048;
    wire [7:0] _5049;
    wire [7:0] _5042;
    wire [7:0] _5043;
    wire [7:0] _5044;
    wire [7:0] _5045;
    wire [7:0] _5050;
    wire [7:0] _323;
    reg [7:0] g_byte_0;
    wire [7:0] _4308;
    wire _4309;
    wire [7:0] _4317;
    wire _325;
    wire [7:0] _4318;
    wire _4319;
    wire [2:0] _5058;
    wire [5:0] _327;
    wire [5:0] _1150;
    wire _1151;
    wire _1152;
    wire [9:0] _1146;
    wire _1148;
    wire _1149;
    wire _1153;
    wire _1154;
    wire [2:0] _5059;
    wire [2:0] _5060;
    wire [2:0] _5061;
    wire [2:0] _5062;
    wire [2:0] _5052;
    wire [2:0] _5053;
    wire [2:0] _5054;
    wire [2:0] _5055;
    wire [2:0] _5056;
    wire [2:0] _5063;
    wire [2:0] _5065;
    wire [2:0] _328;
    reg [2:0] g_bitpos_0;
    reg _4327;
    wire _330;
    wire [31:0] _332;
    wire [30:0] _5118;
    wire [31:0] _5120;
    wire _5111;
    wire _5112;
    wire [31:0] _5114;
    wire [30:0] _5108;
    wire [31:0] _5110;
    wire [31:0] _5115;
    wire [5:0] _334;
    wire [5:0] _5104;
    wire _5105;
    wire _5106;
    wire [9:0] _5099;
    wire _5101;
    wire _5102;
    wire _336;
    wire _5098;
    wire _5103;
    wire _5107;
    wire [31:0] _5116;
    wire _1131;
    wire _1145;
    wire [31:0] _5117;
    wire [5:0] _338;
    wire [5:0] _5075;
    wire [5:0] _5076;
    wire [5:0] _5077;
    wire [5:0] _5078;
    wire [5:0] _5069;
    wire [5:0] _5070;
    wire [5:0] _5071;
    wire [5:0] _5072;
    wire [5:0] _5073;
    wire [5:0] _5079;
    wire [5:0] _5080;
    wire [5:0] _5082;
    wire [5:0] _339;
    reg [5:0] g_left_0;
    wire _1185;
    wire _1186;
    wire _3684;
    wire _3683;
    wire _3685;
    wire _3686;
    wire [31:0] _5121;
    wire _1130;
    wire [31:0] _5122;
    wire [31:0] _5123;
    wire [31:0] _341;
    wire _5089;
    wire _5090;
    wire [31:0] _5092;
    wire [30:0] _5086;
    wire [31:0] _5088;
    wire [31:0] _5093;
    wire [30:0] _5083;
    wire [31:0] _5085;
    wire [31:0] _5094;
    wire [31:0] _5095;
    wire [31:0] _5096;
    wire [31:0] _5097;
    wire [31:0] _5124;
    wire [31:0] _5125;
    wire [31:0] _5127;
    wire [31:0] _342;
    reg [31:0] g_crc_0;
    wire _3690;
    wire _3691;
    wire _4328;
    wire _4329;
    wire _5128;
    wire _5129;
    wire _5131;
    wire _5133;
    wire _343;
    reg g_last_0;
    wire _768;
    wire _764;
    wire _769;
    wire _5135;
    wire _5136;
    wire _5137;
    wire _5139;
    wire _344;
    reg g_prev_0;
    wire _761;
    wire _5140;
    wire _5141;
    wire _345;
    reg _757;
    wire _753;
    wire _5143;
    wire _5145;
    wire _5147;
    wire _346;
    reg _751;
    wire _747;
    wire _748;
    wire _752;
    wire _754;
    wire _758;
    wire _746;
    wire _762;
    wire _770;
    wire _771;
    wire _772;
    wire [15:0] _5158;
    wire [15:0] _5149;
    wire [15:0] _5150;
    wire [15:0] _5151;
    wire [15:0] _5152;
    wire [15:0] _5153;
    wire [15:0] _5159;
    wire [15:0] _5161;
    wire [15:0] _347;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _1180;
    wire _1187;
    wire [2:0] _5178;
    wire [2:0] _5179;
    wire [2:0] _5197;
    wire [2:0] _5199;
    wire [2:0] _348;
    reg [2:0] g_run_0;
    wire _743;
    wire [1:0] _350;
    wire _738;
    wire _739;
    wire _744;
    wire _2288;
    wire _2289;
    wire _2292;
    wire _710;
    wire _711;
    reg _707;
    wire _708;
    wire _700;
    wire _699;
    wire _698;
    wire _697;
    wire _696;
    wire _695;
    wire _694;
    wire _693;
    wire [2:0] _352;
    reg _701;
    reg _704;
    wire _709;
    wire _354;
    wire _712;
    wire _1175;
    wire _648;
    wire _649;
    wire _647;
    wire _650;
    wire _651;
    wire _652;
    wire _1172;
    wire _1171;
    wire _1173;
    wire _1176;
    wire _1177;
    wire _1178;
    wire _1169;
    wire _1168;
    wire _1170;
    wire _1179;
    wire _2293;
    wire _2299;
    wire _5200;
    wire _5201;
    wire _5202;
    wire _5206;
    wire _5208;
    wire _5210;
    wire _355;
    reg _4243;
    wire _5212;
    wire _356;
    wire _1164;
    wire _1165;
    wire _1166;
    wire _1167;
    wire _4357;
    wire _4356;
    wire _4358;
    wire _4359;
    wire _4361;
    wire [15:0] _5225;
    wire [15:0] _5227;
    wire [15:0] _357;
    reg [15:0] g_ph_0;
    wire [15:0] _359;
    wire [14:0] _627;
    wire [15:0] _628;
    reg [15:0] _631;
    wire _632;
    wire _643;
    wire _5228;
    wire _5229;
    wire _5234;
    wire _5236;
    wire _360;
    reg g_hoff_0;
    wire _492;
    wire _509;
    wire _624;
    wire _486;
    wire _487;
    wire _484;
    wire _488;
    wire _625;
    wire _644;
    wire _646;
    wire _689;
    wire [1:0] _362;
    wire _480;
    wire _481;
    wire _482;
    wire _475;
    reg _472;
    wire _465;
    wire _464;
    wire _463;
    wire _462;
    wire _461;
    wire _460;
    wire _459;
    wire _458;
    wire [2:0] _364;
    reg _466;
    reg _469;
    wire _473;
    wire _474;
    wire _476;
    wire _483;
    wire _692;
    wire _366;
    wire _713;
    wire _453;
    wire _454;
    wire _714;
    wire [1:0] _5298;
    wire _1162;
    wire [1:0] _5300;
    wire _5067;
    wire [1:0] _5307;
    wire _448;
    wire [1:0] _5314;
    wire _445;
    wire _446;
    wire [1:0] _5316;
    wire [1:0] _367;
    reg [1:0] g_mode_0;
    wire _478;
    wire _2336;
    wire _4456;
    wire _5322;
    wire _4452;
    wire [2:0] _3330;
    wire [2:0] _3329;
    wire [2:0] _3328;
    wire [2:0] _3327;
    reg [2:0] _3331;
    wire [111:0] _1754;
    wire _3323;
    wire [111:0] _1748;
    wire _3322;
    wire _3321;
    wire _3320;
    reg _3324;
    wire _5317;
    wire _5318;
    wire [2:0] _5320;
    wire [2:0] _368;
    wire _4450;
    wire _4453;
    wire _4454;
    wire _5324;
    wire _369;
    reg _4238;
    wire _371;
    wire _4234;
    wire _373;
    wire _4235;
    wire _4239;
    wire _4240;
    wire _4245;
    wire _4250;
    wire f_pkt_tx_req0;
    wire _4457;
    wire _4232;
    wire _2445;
    wire _2449;
    wire _4231;
    wire _4233;
    wire f_pkt_g0;
    wire _5325;
    wire _5327;
    wire _5329;
    wire _375;
    wire f_spec_we;
    wire _5331;
    wire _376;
    reg _2441;
    wire f_rmw_go;
    wire [11:0] _4629;
    wire [7:0] _5332;
    wire _2447;
    wire _378;
    wire _2446;
    wire f_store_we;
    wire [7:0] _5333;
    wire [7:0] _5335;
    wire _2443;
    wire f_fetch_rd;
    wire [7:0] _5338;
    wire [127:0] _5424;
    reg [127:0] _5431;
    wire [127:0] _379;
    wire _1428;
    wire _1429;
    wire [127:0] _1430;
    wire [511:0] _1443;
    wire [111:0] _1791;
    wire [15:0] _1792;
    wire [16:0] _1793;
    wire [16:0] _1835;
    reg [16:0] _1838;
    wire gnd;
    wire [16:0] _1790;
    wire _1839;
    wire _1840;
    wire _1844;
    wire _1853;
    wire [15:0] _5459;
    wire _5455;
    wire _5456;
    wire _5457;
    wire [15:0] _5460;
    wire _5439;
    wire _5440;
    wire [15:0] _5462;
    wire [15:0] _5464;
    wire [15:0] _380;
    reg [15:0] _1422;
    wire [15:0] _5476;
    wire _5472;
    wire _5473;
    wire [8:0] _5451;
    wire _5452;
    wire [5:0] _5449;
    wire [5:0] _5448;
    wire _5450;
    wire [8:0] _5443;
    wire [8:0] _5465;
    wire [8:0] _5466;
    wire [8:0] _5468;
    wire [8:0] _381;
    reg [8:0] _5444;
    wire [2:0] _5445;
    wire _5447;
    wire [1:0] _5441;
    reg _5453;
    wire _5474;
    wire [15:0] _5477;
    wire _5469;
    wire _5470;
    wire [15:0] _5479;
    wire [15:0] _5481;
    wire [15:0] _382;
    reg [15:0] _1419;
    wire [1:0] _1786;
    reg [15:0] _1787;
    wire _1789;
    wire _1857;
    reg [7:0] _1404;
    wire [7:0] f_chg_now;
    wire _5483;
    wire [7:0] _5485;
    wire _5482;
    wire [7:0] _5486;
    wire [7:0] _5488;
    wire [7:0] _383;
    reg [7:0] _1401;
    wire [7:0] f_changed_all;
    wire [7:0] _1780;
    wire _1782;
    wire _1783;
    wire [7:0] f_chgmask1;
    wire _1779;
    wire _1784;
    wire [7:0] _1773;
    wire [7:0] _1771;
    wire vdd;
    wire _385;
    wire _387;
    wire [7:0] _389;
    reg [7:0] _457;
    reg [7:0] _1388;
    wire [7:0] _1772;
    wire [7:0] _1774;
    wire _1776;
    wire [111:0] _1742;
    wire f_valid1;
    wire _1777;
    wire _1785;
    wire _1858;
    wire _1863;
    wire _1902;
    wire _1903;
    wire _1907;
    wire f_fire1;
    wire [1:0] _2193;
    wire [1:0] f_winner;
    reg [2:0] _5436;
    wire [2:0] _5438;
    wire _5489;
    wire _1367;
    wire f_in_fetch;
    wire _1368;
    wire _2188;
    wire _5490;
    wire [15:0] _5499;
    wire [15:0] _5501;
    wire [15:0] _390;
    reg [15:0] _1416;
    wire [1:0] _2532;
    reg [15:0] _2533;
    wire [15:0] _2531;
    wire _2534;
    wire [63:0] _1737;
    wire _2529;
    wire _2527;
    wire _2528;
    wire _2530;
    wire _2535;
    wire _2540;
    wire _2548;
    wire f_viol_now;
    wire [2:0] _5507;
    wire [2:0] _5510;
    wire _5503;
    wire [2:0] _5511;
    wire _5502;
    wire [2:0] _5514;
    wire [2:0] _5516;
    wire [2:0] _391;
    reg [2:0] f_beat;
    wire _5519;
    wire [127:0] _5520;
    wire _5517;
    wire [127:0] _5521;
    wire [127:0] _392;
    reg [127:0] _1373;
    wire [511:0] _1383;
    wire [111:0] _1384;
    wire f_valid0;
    wire _1395;
    wire _1412;
    wire _1655;
    wire _1682;
    wire _1726;
    wire f_in_eval;
    wire _1727;
    wire _1736;
    wire f_fire0;
    wire _1909;
    wire _2048;
    wire _2187;
    wire [1:0] _5540;
    wire _5525;
    wire [1:0] _5527;
    wire _5523;
    wire [1:0] _5541;
    wire _5522;
    wire [1:0] _5544;
    wire _394;
    wire [1:0] _5546;
    wire [1:0] _5548;
    wire [1:0] _395;
    reg [1:0] _1360;
    wire _2340;
    wire _397;
    wire _3437;
    wire _3439;
    wire _5550;
    wire _5560;
    wire _398;
    reg f_sweeping;
    wire _5573;
    wire _399;
    reg f_image_valid;
    wire _401;
    wire _2417;
    wire _2418;
    wire [7:0] _5597;
    wire [7:0] _402;
    reg [7:0] f_pout;
    wire _3362;
    wire [23:0] _404;
    wire [2:0] _3358;
    reg _3369;
    wire [7:0] _3433;
    wire [7:0] _5599;
    assign _416 = { _412,
                    _415 };
    assign _421 = 8'b00000000;
    assign _443 = _419 ? _442 : _422;
    assign _3 = _443;
    always @(posedge _387) begin
        if (_385)
            _422 <= _421;
        else
            _422 <= _3;
    end
    assign _731 = 3'b000;
    assign _773 = 3'b001;
    assign _774 = _772 ? _773 : _736;
    assign _734 = 3'b100;
    assign _733 = 3'b010;
    assign _735 = f_lane0_out ? _734 : _733;
    assign _736 = _729 ? _735 : _732;
    assign _775 = _714 ? _774 : _736;
    assign _777 = _448 ? _731 : _775;
    assign _779 = _446 ? _731 : _777;
    assign _6 = _779;
    always @(posedge _387) begin
        if (_385)
            _732 <= _731;
        else
            _732 <= _6;
    end
    assign _1128 = { _486,
                     _1121,
                     _1124,
                     _1127,
                     gnd,
                     _732 };
    assign _1103 = _1101 ? _773 : _1066;
    assign _1065 = f_lane1_out ? _734 : _733;
    assign _1066 = _1059 ? _1065 : _1062;
    assign _1104 = _1044 ? _1103 : _1066;
    assign _1106 = _784 ? _731 : _1104;
    assign _1108 = _782 ? _731 : _1106;
    assign _7 = _1108;
    always @(posedge _387) begin
        if (_385)
            _1062 <= _731;
        else
            _1062 <= _7;
    end
    assign _1118 = { _819,
                     _1111,
                     _1114,
                     _1117,
                     gnd,
                     _1062 };
    assign _1129 = { _1118,
                     _1128 };
    assign _1235 = 8'b00000001;
    assign _1236 = _1230 + _1235;
    assign _1231 = 8'b11111111;
    assign _1232 = _1230 == _1231;
    assign _1233 = ~ _1232;
    assign _1224 = ~ _1160;
    assign _1221 = _1195 == _731;
    assign _1222 = ~ _1221;
    assign _1218 = _453 | _486;
    assign _1215 = ~ _1162;
    assign _1216 = _446 & _1215;
    assign _1217 = _1216 & _371;
    assign _1219 = _1217 & _1218;
    assign _1223 = _1219 & _1222;
    assign _1225 = _1223 & _1224;
    assign _1214 = _1208 & _1213;
    assign _1226 = _1214 | _1225;
    assign _1227 = _1226 | _37;
    assign _1234 = _1227 & _1233;
    assign _1237 = _1234 ? _1236 : _1230;
    assign _1239 = _14 ? _421 : _1237;
    assign _9 = _1239;
    always @(posedge _387) begin
        if (_385)
            _1230 <= _421;
        else
            _1230 <= _9;
    end
    assign _1351 = _1345 + _1235;
    assign _1347 = _1345 == _1231;
    assign _1348 = ~ _1347;
    assign _1339 = ~ _1273;
    assign _1336 = _1308 == _731;
    assign _1337 = ~ _1336;
    assign _1333 = _789 | _819;
    assign _1330 = ~ _1275;
    assign _1331 = _782 & _1330;
    assign _1332 = _1331 & _316;
    assign _1334 = _1332 & _1333;
    assign _1338 = _1334 & _1337;
    assign _1340 = _1338 & _1339;
    assign _1213 = _320 ? _1212 : _1210;
    assign _1328 = _1325 & _1213;
    assign _1329 = _1327 | _1328;
    assign _1341 = _1329 | _1340;
    assign _1342 = _1341 | _36;
    assign _1349 = _1342 & _1348;
    assign _1352 = _1349 ? _1351 : _1345;
    assign _1354 = _14 ? _421 : _1352;
    assign _10 = _1354;
    always @(posedge _387) begin
        if (_385)
            _1345 <= _421;
        else
            _1345 <= _10;
    end
    assign _2228 = _2222 + _1235;
    assign _2224 = _2222 == _1231;
    assign _2225 = ~ _2224;
    assign _2218 = _2215 & _1210;
    assign _2219 = _2217 | _2218;
    assign _2226 = _2219 & _2225;
    assign _2229 = _2226 ? _2228 : _2222;
    assign _2231 = _14 ? _421 : _2229;
    assign _11 = _2231;
    always @(posedge _387) begin
        if (_385)
            _2222 <= _421;
        else
            _2222 <= _11;
    end
    assign _2243 = _2237 + _1235;
    assign _2239 = _2237 == _1231;
    assign _2240 = ~ _2239;
    assign _2241 = _2234 & _2240;
    assign _2244 = _2241 ? _2243 : _2237;
    assign _2246 = _14 ? _421 : _2244;
    assign _12 = _2246;
    always @(posedge _387) begin
        if (_385)
            _2237 <= _421;
        else
            _2237 <= _12;
    end
    assign _2270 = _2264 + _1235;
    assign _2266 = _2264 == _1231;
    assign _2267 = ~ _2266;
    assign _2268 = _2261 & _2267;
    assign _2271 = _2268 ? _2270 : _2264;
    assign _14 = host_drop_clear;
    assign _2273 = _14 ? _421 : _2271;
    assign _15 = _2273;
    always @(posedge _387) begin
        if (_385)
            _2264 <= _421;
        else
            _2264 <= _15;
    end
    assign _2274 = { _2264,
                     _2237,
                     _2222,
                     _1345,
                     _1230 };
    assign _2323 = 1'b0;
    assign _2325 = 1'b1;
    assign _2287 = _2188 & _2286;
    assign _2321 = _2287 & _2320;
    assign _2326 = _2321 ? _2325 : _2324;
    assign _2328 = _29 ? _2323 : _2326;
    assign _17 = _2328;
    always @(posedge _387) begin
        if (_385)
            _2324 <= _2323;
        else
            _2324 <= _17;
    end
    assign _2337 = { _2335,
                     _2336 };
    assign _2410 = _2406 ? _2398 : _2409;
    assign _2412 = _29 ? _731 : _2410;
    assign _22 = _2412;
    always @(posedge _387) begin
        if (_385)
            _2409 <= _731;
        else
            _2409 <= _22;
    end
    assign _2405 = ~ _2404;
    assign _2395 = _2342 ? _773 : _733;
    assign _2391 = 3'b011;
    assign _2392 = _2358 ? _2391 : _734;
    assign _2396 = _2353 ? _2395 : _2392;
    assign _2387 = 3'b101;
    assign _2386 = 3'b110;
    assign _2388 = _2372 ? _2387 : _2386;
    assign _2385 = 3'b111;
    assign _2389 = _2374 ? _2388 : _2385;
    assign _2397 = _2368 ? _2396 : _2389;
    assign _2373 = _213 & _320;
    assign _2369 = _378 | _54;
    assign _2370 = _2369 | _27;
    assign _2371 = _2370 | _186;
    assign _2372 = f_sweeping & _2371;
    assign _2374 = _2372 | _2373;
    assign _2382 = _2374 | _2381;
    assign _2364 = f_image_valid & _2363;
    assign _2365 = ~ _2364;
    assign _2366 = _401 & _2365;
    assign _2356 = _25[1:1];
    assign _2357 = _2356 & _2335;
    assign _25 = host_lane_we;
    assign _2354 = _25[0:0];
    assign _2355 = _2354 & _2336;
    assign _2358 = _2355 | _2357;
    assign _2367 = _2358 | _2366;
    assign _2350 = _2250 | _2349;
    assign _2346 = _54 & _2340;
    assign _2351 = _2346 & _2350;
    assign _2344 = ~ _2340;
    assign _27 = host_cov_re;
    assign _2343 = _54 | _27;
    assign _2345 = _2343 & _2344;
    assign _2352 = _2345 | _2351;
    assign _2341 = ~ _2340;
    assign _2338 = _378 | _375;
    assign _2342 = _2338 & _2341;
    assign _2353 = _2342 | _2352;
    assign _2368 = _2353 | _2367;
    assign _2383 = _2368 | _2382;
    assign _2398 = _2383 ? _2397 : _731;
    assign _2400 = _2398 == _731;
    assign _2401 = ~ _2400;
    assign _2406 = _2401 & _2405;
    assign _2414 = _2406 ? _2325 : _2404;
    assign _29 = host_err_clear;
    assign _2416 = _29 ? _2323 : _2414;
    assign _30 = _2416;
    always @(posedge _387) begin
        if (_385)
            _2404 <= _2323;
        else
            _2404 <= _30;
    end
    assign _2259 = _2255 == _2258;
    assign _2260 = ~ _2259;
    assign _2251 = _2247 & _2250;
    assign _2261 = _2251 & _2260;
    assign _2423 = _2261 ? _2325 : _2421;
    assign _2425 = _2418 ? _2323 : _2423;
    assign _32 = _2425;
    always @(posedge _387) begin
        if (_385)
            _2421 <= _2323;
        else
            _2421 <= _32;
    end
    assign _2234 = _85 & _2233;
    assign _2430 = _2234 ? _2325 : _2428;
    assign _2432 = _2418 ? _2323 : _2430;
    assign _34 = _2432;
    always @(posedge _387) begin
        if (_385)
            _2428 <= _2323;
        else
            _2428 <= _34;
    end
    assign _2471 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _2471;
    assign _36 = f_pkt_drop1;
    assign _2495 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _2495;
    assign _37 = f_pkt_drop0;
    assign _2502 = _37 | _36;
    assign _2500 = _321 & _1212;
    assign _2216 = ~ _2215;
    assign _2209 = _1357 & f_eng_push;
    assign _2217 = _2209 & _2216;
    assign _1326 = ~ _1325;
    assign _1322 = _1242 & _1321;
    assign _1327 = _1322 & _1326;
    assign _2497 = _1327 | _2217;
    assign _38 = _2497;
    assign _2498 = f_rx_push & _1210;
    assign _2499 = _2498 | _38;
    assign _2501 = _2499 | _2500;
    assign _2503 = _2501 | _2502;
    assign _2508 = _2503 ? _2325 : _2506;
    assign _2510 = _2418 ? _2323 : _2508;
    assign _39 = _2510;
    always @(posedge _387) begin
        if (_385)
            _2506 <= _2323;
        else
            _2506 <= _39;
    end
    assign _2514 = _1737[61:61];
    assign _2515 = _1368 & _2514;
    assign _2520 = _2515 ? _2325 : _2518;
    assign _43 = host_irq_ack;
    assign _2522 = _43 ? _2323 : _2520;
    assign _2524 = _2418 ? _2323 : _2522;
    assign _44 = _2524;
    always @(posedge _387) begin
        if (_385)
            _2518 <= _2323;
        else
            _2518 <= _44;
    end
    assign _2553 = f_policy == _2552;
    assign _2555 = _2553 ? _2325 : _2513;
    assign _2551 = f_policy == _3280;
    assign _2557 = _2551 ? _2325 : _2555;
    assign _2558 = f_viol_now ? _2557 : _2513;
    assign _2559 = _2187 ? _2513 : _2558;
    assign _2526 = _1360 == _2637;
    assign _2560 = _2526 ? _2559 : _2513;
    assign _2562 = _2418 ? _2323 : _2560;
    assign _45 = _2562;
    always @(posedge _387) begin
        if (_385)
            _2513 <= _2323;
        else
            _2513 <= _45;
    end
    assign _2577 = ~ _2576;
    assign _47 = host_tx_wm;
    assign _2570 = { gnd,
                     _47 };
    assign _2571 = _2570 < _322;
    assign _2572 = ~ _2571;
    assign _49 = host_tx_wm_en;
    assign _2573 = _49 & _2572;
    assign _2565 = 5'b00001;
    assign _2563 = 5'b00000;
    assign _51 = host_rx_wm;
    assign _2564 = _51 == _2563;
    assign _2566 = _2564 ? _2565 : _51;
    assign _2567 = { gnd,
                     _2566 };
    assign _2568 = _145 < _2567;
    assign _2569 = ~ _2568;
    assign _2574 = _2569 | _2573;
    assign _2578 = _2574 | _2577;
    assign _2579 = _2578 | _2513;
    assign _2580 = _2579 | _2518;
    assign _2682 = ~ f_host_cov_we;
    assign _2681 = ~ _2349;
    assign _2683 = _2681 & _2682;
    assign _2680 = 32'b00000000000000000000000000000000;
    assign _2674 = ~ f_sweeping;
    assign _2672 = ~ _2250;
    assign _2670 = ~ _2349;
    assign _54 = host_cov_we;
    assign _2669 = _54 & _2340;
    assign _2671 = _2669 & _2670;
    assign _2673 = _2671 & _2672;
    assign f_host_cov_we = _2673 & _2674;
    assign _2676 = _2349 | f_host_cov_we;
    assign _2663 = _71[11:0];
    assign _2660 = _2653 < _2650;
    assign _2661 = _2635 & _2660;
    assign _2662 = _2661 ? _2650 : _2653;
    assign _2664 = _2662 < _2663;
    assign _2665 = _2664 ? _2663 : _2662;
    assign _2666 = _2646 ? _2662 : _2665;
    assign _2652 = 12'b000000000000;
    assign _2613 = 12'b111111111111;
    assign _2610 = _2608[11:0];
    assign _2607 = 13'b0000000000000;
    assign _2604 = 10'b0000000000;
    assign _2605 = { _2604,
                     _2601 };
    assign _2606 = _2597 - _2605;
    always @* begin
        case (f_winner)
        0:
            _2581 <= _1696;
        1:
            _2581 <= _1872;
        2:
            _2581 <= _2011;
        default:
            _2581 <= _2150;
        endcase
    end
    assign _55 = _2581;
    always @(posedge _387) begin
        if (_385)
            _2601 <= _731;
        else
            _2601 <= _55;
    end
    assign _2602 = { _2604,
                     _2601 };
    assign _2587 = 13'b1111111111111;
    assign _2586 = _2584[12:0];
    assign _2582 = 16'b0001111111111111;
    assign _2585 = _2582 < _2584;
    assign _2588 = _2585 ? _2587 : _2586;
    assign _56 = _2588;
    always @(posedge _387) begin
        if (_385)
            _2597 <= _2607;
        else
            _2597 <= _56;
    end
    assign _2603 = _2597 < _2602;
    assign _2608 = _2603 ? _2607 : _2606;
    assign _2594 = 13'b0111111111111;
    assign _2609 = _2594 < _2608;
    assign _2612 = _2609 ? _2613 : _2610;
    assign _2589 = 16'b1111111111111111;
    assign _2590 = _2584 == _2589;
    assign _57 = _2590;
    always @(posedge _387) begin
        if (_385)
            _2593 <= _2323;
        else
            _2593 <= _57;
    end
    assign _2614 = _2593 ? _2613 : _2612;
    assign _58 = _2614;
    always @(posedge _387) begin
        if (_385)
            _2653 <= _2652;
        else
            _2653 <= _58;
    end
    assign _2617 = _2584[11:0];
    always @* begin
        case (f_winner)
        0:
            _2583 <= _1413;
        1:
            _2583 <= _1786;
        2:
            _2583 <= _1925;
        default:
            _2583 <= _2064;
        endcase
    end
    always @* begin
        case (_2583)
        0:
            _2584 <= _1416;
        1:
            _2584 <= _1419;
        2:
            _2584 <= _1422;
        default:
            _2584 <= _1422;
        endcase
    end
    assign _2615 = 16'b0000111111111111;
    assign _2616 = _2615 < _2584;
    assign _2619 = _2616 ? _2613 : _2617;
    assign _59 = _2619;
    always @(posedge _387) begin
        if (_385)
            _2650 <= _2652;
        else
            _2650 <= _59;
    end
    assign _2654 = _2650 < _2653;
    assign _2655 = _2635 & _2654;
    assign _2656 = _2655 ? _2650 : _2653;
    assign _2647 = _71[23:12];
    assign _2657 = _2647 < _2656;
    assign _2658 = _2657 ? _2647 : _2656;
    assign _2646 = _2630 == _421;
    assign _2659 = _2646 ? _2656 : _2658;
    assign _2642 = _2640[7:0];
    assign _2637 = 2'b10;
    assign _2636 = 2'b01;
    assign _2621 = _2255 == _2258;
    assign _2620 = _2247 & _2250;
    assign _2622 = _2620 & _2621;
    assign _60 = _2622;
    always @(posedge _387) begin
        if (_385)
            _2635 <= _2323;
        else
            _2635 <= _60;
    end
    assign _2638 = _2635 ? _2637 : _2636;
    assign _2632 = 7'b0000000;
    assign _2639 = { _2632,
                     _2638 };
    assign _2630 = _71[31:24];
    assign _2631 = { gnd,
                     _2630 };
    assign _2640 = _2631 + _2639;
    assign _2641 = _2640[8:8];
    assign _2644 = _2641 ? _1231 : _2642;
    assign _2667 = { _2644,
                     _2659,
                     _2666 };
    assign _62 = host_cov_wdata;
    assign _2668 = _2349 ? _2667 : _62;
    always @(posedge _387) begin
        if (_2676)
            _2677[_2629] <= _2668;
    end
    assign _63 = _2258;
    always @(posedge _387) begin
        if (_385)
            _2628 <= _421;
        else
            _2628 <= _63;
    end
    assign _2255 = { _2254,
                     f_winner };
    assign _64 = _2255;
    always @(posedge _387) begin
        if (_385)
            _2258 <= _421;
        else
            _2258 <= _64;
    end
    assign _66 = host_cov_addr;
    assign _2625 = _2250 ? _2258 : _66;
    assign _2623 = ~ _2250;
    assign _68 = host_cover_en;
    assign _2247 = _2187 & _68;
    assign _2624 = _2247 & _2623;
    assign _69 = _2624;
    always @(posedge _387) begin
        if (_385)
            _2250 <= _2323;
        else
            _2250 <= _69;
    end
    assign _70 = _2250;
    always @(posedge _387) begin
        if (_385)
            _2349 <= _2323;
        else
            _2349 <= _70;
    end
    assign _2629 = _2349 ? _2628 : _2625;
    assign _2678 = _2677[_2629];
    always @(posedge _387) begin
        if (_2683)
            _2684 <= _2678;
    end
    assign _71 = _2684;
    assign _2685 = ~ f_sweeping;
    assign _2686 = _2340 & _2685;
    assign _2688 = _2686 ? _71 : _2680;
    assign _3062 = _2693 == _2385;
    assign _3063 = _2690 & _3062;
    assign _3060 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _387) begin
        if (_385)
            _3064 <= _3060;
        else
            if (_3063)
                _3064 <= _84;
    end
    assign _3056 = _2693 == _2386;
    assign _3057 = _2690 & _3056;
    always @(posedge _387) begin
        if (_385)
            _3058 <= _3060;
        else
            if (_3057)
                _3058 <= _84;
    end
    assign _3050 = _2693 == _2387;
    assign _3051 = _2690 & _3050;
    always @(posedge _387) begin
        if (_385)
            _3052 <= _3060;
        else
            if (_3051)
                _3052 <= _84;
    end
    assign _3044 = _2693 == _734;
    assign _3045 = _2690 & _3044;
    always @(posedge _387) begin
        if (_385)
            _3046 <= _3060;
        else
            if (_3045)
                _3046 <= _84;
    end
    assign _3038 = _2693 == _2391;
    assign _3039 = _2690 & _3038;
    always @(posedge _387) begin
        if (_385)
            _3040 <= _3060;
        else
            if (_3039)
                _3040 <= _84;
    end
    assign _3032 = _2693 == _733;
    assign _3033 = _2690 & _3032;
    always @(posedge _387) begin
        if (_385)
            _3034 <= _3060;
        else
            if (_3033)
                _3034 <= _84;
    end
    assign _3026 = _2693 == _773;
    assign _3027 = _2690 & _3026;
    always @(posedge _387) begin
        if (_385)
            _3028 <= _3060;
        else
            if (_3027)
                _3028 <= _84;
    end
    assign _2695 = _2693 + _773;
    assign _2696 = _2690 ? _2695 : _2693;
    assign _74 = _2696;
    always @(posedge _387) begin
        if (_385)
            _2693 <= _731;
        else
            _2693 <= _74;
    end
    assign _3020 = _2693 == _731;
    assign _3021 = _2690 & _3020;
    assign _2987 = _2878 - _2983;
    assign _2704 = 29'b11111111111111111111111111111;
    assign _2703 = 29'b00000000000000000000000000000;
    assign _2706 = 29'b00000000000000000000000000001;
    assign _2707 = ts_hi_m1 + _2706;
    assign _2700 = ts_reg[2:0];
    assign _2702 = _2700 == _2385;
    assign _2708 = _2702 ? _2707 : ts_hi_m1;
    assign _75 = _2708;
    always @(posedge _387) begin
        if (_385)
            ts_hi_m1 <= _2704;
        else
            ts_hi_m1 <= _75;
    end
    assign _2985 = ts_reg[31:3];
    assign _2726 = _2713 + _773;
    assign _2722 = _2713 == _2385;
    assign _2723 = ~ _2722;
    assign _2720 = _1730[0:0];
    assign _2724 = _2720 & _2723;
    assign _2727 = _2724 ? _2726 : _2713;
    assign _2717 = _1730[0:0];
    assign _2718 = ~ _2717;
    assign _2715 = _1401[0:0];
    assign _2714 = f_chg_now[0:0];
    assign _2716 = _2714 & _2715;
    assign _2719 = _2716 & _2718;
    assign _2729 = _2719 ? _773 : _2727;
    assign _2710 = _1360 == _2636;
    assign _2730 = _2710 ? _2729 : _2713;
    assign _76 = _2730;
    always @(posedge _387) begin
        if (_385)
            _2713 <= _731;
        else
            _2713 <= _76;
    end
    assign _2976 = _1730[0:0];
    assign _2978 = _2976 ? _2713 : _731;
    assign _2747 = _2734 + _773;
    assign _2743 = _2734 == _2385;
    assign _2744 = ~ _2743;
    assign _2741 = _1730[1:1];
    assign _2745 = _2741 & _2744;
    assign _2748 = _2745 ? _2747 : _2734;
    assign _2738 = _1730[1:1];
    assign _2739 = ~ _2738;
    assign _2736 = _1401[1:1];
    assign _2735 = f_chg_now[1:1];
    assign _2737 = _2735 & _2736;
    assign _2740 = _2737 & _2739;
    assign _2750 = _2740 ? _773 : _2748;
    assign _2731 = _1360 == _2636;
    assign _2751 = _2731 ? _2750 : _2734;
    assign _77 = _2751;
    always @(posedge _387) begin
        if (_385)
            _2734 <= _731;
        else
            _2734 <= _77;
    end
    assign _2973 = _1730[1:1];
    assign _2975 = _2973 ? _2734 : _731;
    assign _2979 = _2935 ? _2978 : _2975;
    assign _2768 = _2755 + _773;
    assign _2764 = _2755 == _2385;
    assign _2765 = ~ _2764;
    assign _2762 = _1730[2:2];
    assign _2766 = _2762 & _2765;
    assign _2769 = _2766 ? _2768 : _2755;
    assign _2759 = _1730[2:2];
    assign _2760 = ~ _2759;
    assign _2757 = _1401[2:2];
    assign _2756 = f_chg_now[2:2];
    assign _2758 = _2756 & _2757;
    assign _2761 = _2758 & _2760;
    assign _2771 = _2761 ? _773 : _2769;
    assign _2752 = _1360 == _2636;
    assign _2772 = _2752 ? _2771 : _2755;
    assign _78 = _2772;
    always @(posedge _387) begin
        if (_385)
            _2755 <= _731;
        else
            _2755 <= _78;
    end
    assign _2969 = _1730[2:2];
    assign _2971 = _2969 ? _2755 : _731;
    assign _2789 = _2776 + _773;
    assign _2785 = _2776 == _2385;
    assign _2786 = ~ _2785;
    assign _2783 = _1730[3:3];
    assign _2787 = _2783 & _2786;
    assign _2790 = _2787 ? _2789 : _2776;
    assign _2780 = _1730[3:3];
    assign _2781 = ~ _2780;
    assign _2778 = _1401[3:3];
    assign _2777 = f_chg_now[3:3];
    assign _2779 = _2777 & _2778;
    assign _2782 = _2779 & _2781;
    assign _2792 = _2782 ? _773 : _2790;
    assign _2773 = _1360 == _2636;
    assign _2793 = _2773 ? _2792 : _2776;
    assign _79 = _2793;
    always @(posedge _387) begin
        if (_385)
            _2776 <= _731;
        else
            _2776 <= _79;
    end
    assign _2966 = _1730[3:3];
    assign _2968 = _2966 ? _2776 : _731;
    assign _2972 = _2938 ? _2971 : _2968;
    assign _2980 = _2937 ? _2979 : _2972;
    assign _2810 = _2797 + _773;
    assign _2806 = _2797 == _2385;
    assign _2807 = ~ _2806;
    assign _2804 = _1730[4:4];
    assign _2808 = _2804 & _2807;
    assign _2811 = _2808 ? _2810 : _2797;
    assign _2801 = _1730[4:4];
    assign _2802 = ~ _2801;
    assign _2799 = _1401[4:4];
    assign _2798 = f_chg_now[4:4];
    assign _2800 = _2798 & _2799;
    assign _2803 = _2800 & _2802;
    assign _2813 = _2803 ? _773 : _2811;
    assign _2794 = _1360 == _2636;
    assign _2814 = _2794 ? _2813 : _2797;
    assign _80 = _2814;
    always @(posedge _387) begin
        if (_385)
            _2797 <= _731;
        else
            _2797 <= _80;
    end
    assign _2961 = _1730[4:4];
    assign _2963 = _2961 ? _2797 : _731;
    assign _2831 = _2818 + _773;
    assign _2827 = _2818 == _2385;
    assign _2828 = ~ _2827;
    assign _2825 = _1730[5:5];
    assign _2829 = _2825 & _2828;
    assign _2832 = _2829 ? _2831 : _2818;
    assign _2822 = _1730[5:5];
    assign _2823 = ~ _2822;
    assign _2820 = _1401[5:5];
    assign _2819 = f_chg_now[5:5];
    assign _2821 = _2819 & _2820;
    assign _2824 = _2821 & _2823;
    assign _2834 = _2824 ? _773 : _2832;
    assign _2815 = _1360 == _2636;
    assign _2835 = _2815 ? _2834 : _2818;
    assign _81 = _2835;
    always @(posedge _387) begin
        if (_385)
            _2818 <= _731;
        else
            _2818 <= _81;
    end
    assign _2958 = _1730[5:5];
    assign _2960 = _2958 ? _2818 : _731;
    assign _2964 = _2942 ? _2963 : _2960;
    assign _2852 = _2839 + _773;
    assign _2848 = _2839 == _2385;
    assign _2849 = ~ _2848;
    assign _2846 = _1730[6:6];
    assign _2850 = _2846 & _2849;
    assign _2853 = _2850 ? _2852 : _2839;
    assign _2843 = _1730[6:6];
    assign _2844 = ~ _2843;
    assign _2841 = _1401[6:6];
    assign _2840 = f_chg_now[6:6];
    assign _2842 = _2840 & _2841;
    assign _2845 = _2842 & _2844;
    assign _2855 = _2845 ? _773 : _2853;
    assign _2836 = _1360 == _2636;
    assign _2856 = _2836 ? _2855 : _2839;
    assign _82 = _2856;
    always @(posedge _387) begin
        if (_385)
            _2839 <= _731;
        else
            _2839 <= _82;
    end
    assign _2954 = _1730[6:6];
    assign _2956 = _2954 ? _2839 : _731;
    assign _2873 = _2860 + _773;
    assign _2869 = _2860 == _2385;
    assign _2870 = ~ _2869;
    assign _2867 = _1730[7:7];
    assign _2871 = _2867 & _2870;
    assign _2874 = _2871 ? _2873 : _2860;
    assign _2864 = _1730[7:7];
    assign _2865 = ~ _2864;
    assign _2862 = _1401[7:7];
    assign _2861 = f_chg_now[7:7];
    assign _2863 = _2861 & _2862;
    assign _2866 = _2863 & _2865;
    assign _2876 = _2866 ? _773 : _2874;
    assign _2857 = _1360 == _2636;
    assign _2877 = _2857 ? _2876 : _2860;
    assign _83 = _2877;
    always @(posedge _387) begin
        if (_385)
            _2860 <= _731;
        else
            _2860 <= _83;
    end
    assign _2951 = _1730[7:7];
    assign _2953 = _2951 ? _2860 : _731;
    assign _2957 = _2945 ? _2956 : _2953;
    assign _2965 = _2944 ? _2964 : _2957;
    assign _2981 = _2941 ? _2980 : _2965;
    assign _2946 = _1760[7:7];
    assign _2945 = _1760[6:6];
    assign _2947 = _2945 | _2946;
    assign _2943 = _1760[5:5];
    assign _2942 = _1760[4:4];
    assign _2944 = _2942 | _2943;
    assign _2948 = _2944 | _2947;
    assign _2939 = _1760[3:3];
    assign _2938 = _1760[2:2];
    assign _2940 = _2938 | _2939;
    assign _2936 = _1760[1:1];
    assign _2935 = _1760[0:0];
    assign _2937 = _2935 | _2936;
    assign _2941 = _2937 | _2940;
    assign _2949 = _2941 | _2948;
    assign _2982 = _2949 ? _2981 : _731;
    assign _2924 = f_watch[0:0];
    assign _2923 = _1401[0:0];
    assign _2925 = _2923 & _2924;
    assign _2927 = _2925 ? _1615 : _731;
    assign _2919 = f_watch[1:1];
    assign _2918 = _1401[1:1];
    assign _2920 = _2918 & _2919;
    assign _2922 = _2920 ? _1594 : _731;
    assign _2928 = _2922 < _2927;
    assign _2929 = _2928 ? _2927 : _2922;
    assign _2912 = f_watch[2:2];
    assign _2911 = _1401[2:2];
    assign _2913 = _2911 & _2912;
    assign _2915 = _2913 ? _1571 : _731;
    assign _2907 = f_watch[3:3];
    assign _2906 = _1401[3:3];
    assign _2908 = _2906 & _2907;
    assign _2910 = _2908 ? _1550 : _731;
    assign _2916 = _2910 < _2915;
    assign _2917 = _2916 ? _2915 : _2910;
    assign _2930 = _2917 < _2929;
    assign _2931 = _2930 ? _2929 : _2917;
    assign _2898 = f_watch[4:4];
    assign _2897 = _1401[4:4];
    assign _2899 = _2897 & _2898;
    assign _2901 = _2899 ? _1525 : _731;
    assign _2893 = f_watch[5:5];
    assign _2892 = _1401[5:5];
    assign _2894 = _2892 & _2893;
    assign _2896 = _2894 ? _1504 : _731;
    assign _2902 = _2896 < _2901;
    assign _2903 = _2902 ? _2901 : _2896;
    assign _2886 = f_watch[6:6];
    assign _2885 = _1401[6:6];
    assign _2887 = _2885 & _2886;
    assign _2889 = _2887 ? _1481 : _731;
    assign _2881 = f_watch[7:7];
    assign _2880 = _1401[7:7];
    assign _2882 = _2880 & _2881;
    assign _2884 = _2882 ? _1460 : _731;
    assign _2890 = _2884 < _2889;
    assign _2891 = _2890 ? _2889 : _2884;
    assign _2904 = _2891 < _2903;
    assign _2905 = _2904 ? _2903 : _2891;
    assign _2932 = _2905 < _2931;
    assign _2933 = _2932 ? _2931 : _2905;
    assign _2934 = f_unexp_now ? _2933 : _731;
    assign _2983 = f_amb_now ? _2982 : _2934;
    assign _2878 = ts_reg[2:0];
    assign _2984 = _2878 < _2983;
    assign _2986 = _2984 ? ts_hi_m1 : _2985;
    assign _2988 = { _2986,
                     _2987 };
    assign _2992 = { _2988,
                     _2254,
                     _2991,
                     _1388 };
    always @(posedge _387) begin
        if (_385)
            _2995 <= _3060;
        else
            _2995 <= _2992;
    end
    assign _84 = _2995;
    always @(posedge _387) begin
        if (_385)
            _3022 <= _3060;
        else
            if (_3021)
                _3022 <= _84;
    end
    assign _3015 = _3013 + _773;
    assign _2575 = 4'b0000;
    assign _3004 = 4'b0001;
    assign _3005 = _86 + _3004;
    assign _3003 = _86 - _3004;
    assign _3006 = _2690 ? _3005 : _3003;
    assign _2232 = 4'b1000;
    assign _2233 = _86 == _2232;
    assign _2689 = ~ _2233;
    always @(posedge _387) begin
        if (_385)
            _2998 <= _2323;
        else
            _2998 <= f_viol_now;
    end
    assign _85 = _2998;
    assign _2690 = _85 & _2689;
    assign _3001 = _2690 ^ _3000;
    assign _3007 = _3001 ? _3006 : _86;
    always @(posedge _387) begin
        if (_385)
            _3010 <= _2575;
        else
            _3010 <= _3007;
    end
    assign _86 = _3010;
    assign _2576 = _86 == _2575;
    assign _2999 = ~ _2576;
    assign _88 = host_vlog_pop;
    assign _3000 = _88 & _2999;
    assign _3016 = _3000 ? _3015 : _3013;
    assign _89 = _3016;
    always @(posedge _387) begin
        if (_385)
            _3013 <= _731;
        else
            _3013 <= _89;
    end
    always @* begin
        case (_3013)
        0:
            _3065 <= _3022;
        1:
            _3065 <= _3028;
        2:
            _3065 <= _3034;
        3:
            _3065 <= _3040;
        4:
            _3065 <= _3046;
        5:
            _3065 <= _3052;
        6:
            _3065 <= _3058;
        default:
            _3065 <= _3064;
        endcase
    end
    assign _3272 = 5'b11111;
    assign _3273 = _3072 == _3272;
    assign _3274 = _3069 & _3273;
    always @(posedge _387) begin
        if (_385)
            _3275 <= _421;
        else
            if (_3274)
                _3275 <= _262;
    end
    assign _3266 = 5'b11110;
    assign _3267 = _3072 == _3266;
    assign _3268 = _3069 & _3267;
    always @(posedge _387) begin
        if (_385)
            _3269 <= _421;
        else
            if (_3268)
                _3269 <= _262;
    end
    assign _3260 = 5'b11101;
    assign _3261 = _3072 == _3260;
    assign _3262 = _3069 & _3261;
    always @(posedge _387) begin
        if (_385)
            _3263 <= _421;
        else
            if (_3262)
                _3263 <= _262;
    end
    assign _3254 = 5'b11100;
    assign _3255 = _3072 == _3254;
    assign _3256 = _3069 & _3255;
    always @(posedge _387) begin
        if (_385)
            _3257 <= _421;
        else
            if (_3256)
                _3257 <= _262;
    end
    assign _3248 = 5'b11011;
    assign _3249 = _3072 == _3248;
    assign _3250 = _3069 & _3249;
    always @(posedge _387) begin
        if (_385)
            _3251 <= _421;
        else
            if (_3250)
                _3251 <= _262;
    end
    assign _3242 = 5'b11010;
    assign _3243 = _3072 == _3242;
    assign _3244 = _3069 & _3243;
    always @(posedge _387) begin
        if (_385)
            _3245 <= _421;
        else
            if (_3244)
                _3245 <= _262;
    end
    assign _3236 = 5'b11001;
    assign _3237 = _3072 == _3236;
    assign _3238 = _3069 & _3237;
    always @(posedge _387) begin
        if (_385)
            _3239 <= _421;
        else
            if (_3238)
                _3239 <= _262;
    end
    assign _3230 = 5'b11000;
    assign _3231 = _3072 == _3230;
    assign _3232 = _3069 & _3231;
    always @(posedge _387) begin
        if (_385)
            _3233 <= _421;
        else
            if (_3232)
                _3233 <= _262;
    end
    assign _3224 = 5'b10111;
    assign _3225 = _3072 == _3224;
    assign _3226 = _3069 & _3225;
    always @(posedge _387) begin
        if (_385)
            _3227 <= _421;
        else
            if (_3226)
                _3227 <= _262;
    end
    assign _3218 = 5'b10110;
    assign _3219 = _3072 == _3218;
    assign _3220 = _3069 & _3219;
    always @(posedge _387) begin
        if (_385)
            _3221 <= _421;
        else
            if (_3220)
                _3221 <= _262;
    end
    assign _3212 = 5'b10101;
    assign _3213 = _3072 == _3212;
    assign _3214 = _3069 & _3213;
    always @(posedge _387) begin
        if (_385)
            _3215 <= _421;
        else
            if (_3214)
                _3215 <= _262;
    end
    assign _3206 = 5'b10100;
    assign _3207 = _3072 == _3206;
    assign _3208 = _3069 & _3207;
    always @(posedge _387) begin
        if (_385)
            _3209 <= _421;
        else
            if (_3208)
                _3209 <= _262;
    end
    assign _3200 = 5'b10011;
    assign _3201 = _3072 == _3200;
    assign _3202 = _3069 & _3201;
    always @(posedge _387) begin
        if (_385)
            _3203 <= _421;
        else
            if (_3202)
                _3203 <= _262;
    end
    assign _3194 = 5'b10010;
    assign _3195 = _3072 == _3194;
    assign _3196 = _3069 & _3195;
    always @(posedge _387) begin
        if (_385)
            _3197 <= _421;
        else
            if (_3196)
                _3197 <= _262;
    end
    assign _3188 = 5'b10001;
    assign _3189 = _3072 == _3188;
    assign _3190 = _3069 & _3189;
    always @(posedge _387) begin
        if (_385)
            _3191 <= _421;
        else
            if (_3190)
                _3191 <= _262;
    end
    assign _3182 = 5'b10000;
    assign _3183 = _3072 == _3182;
    assign _3184 = _3069 & _3183;
    always @(posedge _387) begin
        if (_385)
            _3185 <= _421;
        else
            if (_3184)
                _3185 <= _262;
    end
    assign _3176 = 5'b01111;
    assign _3177 = _3072 == _3176;
    assign _3178 = _3069 & _3177;
    always @(posedge _387) begin
        if (_385)
            _3179 <= _421;
        else
            if (_3178)
                _3179 <= _262;
    end
    assign _3170 = 5'b01110;
    assign _3171 = _3072 == _3170;
    assign _3172 = _3069 & _3171;
    always @(posedge _387) begin
        if (_385)
            _3173 <= _421;
        else
            if (_3172)
                _3173 <= _262;
    end
    assign _3164 = 5'b01101;
    assign _3165 = _3072 == _3164;
    assign _3166 = _3069 & _3165;
    always @(posedge _387) begin
        if (_385)
            _3167 <= _421;
        else
            if (_3166)
                _3167 <= _262;
    end
    assign _3158 = 5'b01100;
    assign _3159 = _3072 == _3158;
    assign _3160 = _3069 & _3159;
    always @(posedge _387) begin
        if (_385)
            _3161 <= _421;
        else
            if (_3160)
                _3161 <= _262;
    end
    assign _3152 = 5'b01011;
    assign _3153 = _3072 == _3152;
    assign _3154 = _3069 & _3153;
    always @(posedge _387) begin
        if (_385)
            _3155 <= _421;
        else
            if (_3154)
                _3155 <= _262;
    end
    assign _3146 = 5'b01010;
    assign _3147 = _3072 == _3146;
    assign _3148 = _3069 & _3147;
    always @(posedge _387) begin
        if (_385)
            _3149 <= _421;
        else
            if (_3148)
                _3149 <= _262;
    end
    assign _3140 = 5'b01001;
    assign _3141 = _3072 == _3140;
    assign _3142 = _3069 & _3141;
    always @(posedge _387) begin
        if (_385)
            _3143 <= _421;
        else
            if (_3142)
                _3143 <= _262;
    end
    assign _3134 = 5'b01000;
    assign _3135 = _3072 == _3134;
    assign _3136 = _3069 & _3135;
    always @(posedge _387) begin
        if (_385)
            _3137 <= _421;
        else
            if (_3136)
                _3137 <= _262;
    end
    assign _3128 = 5'b00111;
    assign _3129 = _3072 == _3128;
    assign _3130 = _3069 & _3129;
    always @(posedge _387) begin
        if (_385)
            _3131 <= _421;
        else
            if (_3130)
                _3131 <= _262;
    end
    assign _3122 = 5'b00110;
    assign _3123 = _3072 == _3122;
    assign _3124 = _3069 & _3123;
    always @(posedge _387) begin
        if (_385)
            _3125 <= _421;
        else
            if (_3124)
                _3125 <= _262;
    end
    assign _3116 = 5'b00101;
    assign _3117 = _3072 == _3116;
    assign _3118 = _3069 & _3117;
    always @(posedge _387) begin
        if (_385)
            _3119 <= _421;
        else
            if (_3118)
                _3119 <= _262;
    end
    assign _3110 = 5'b00100;
    assign _3111 = _3072 == _3110;
    assign _3112 = _3069 & _3111;
    always @(posedge _387) begin
        if (_385)
            _3113 <= _421;
        else
            if (_3112)
                _3113 <= _262;
    end
    assign _3104 = 5'b00011;
    assign _3105 = _3072 == _3104;
    assign _3106 = _3069 & _3105;
    always @(posedge _387) begin
        if (_385)
            _3107 <= _421;
        else
            if (_3106)
                _3107 <= _262;
    end
    assign _3098 = 5'b00010;
    assign _3099 = _3072 == _3098;
    assign _3100 = _3069 & _3099;
    always @(posedge _387) begin
        if (_385)
            _3101 <= _421;
        else
            if (_3100)
                _3101 <= _262;
    end
    assign _3093 = _3072 == _2565;
    assign _3094 = _3069 & _3093;
    always @(posedge _387) begin
        if (_385)
            _3095 <= _421;
        else
            if (_3094)
                _3095 <= _262;
    end
    assign _3074 = _3072 + _2565;
    assign _3075 = _3069 ? _3074 : _3072;
    assign _92 = _3075;
    always @(posedge _387) begin
        if (_385)
            _3072 <= _2563;
        else
            _3072 <= _92;
    end
    assign _3087 = _3072 == _2563;
    assign _3088 = _3069 & _3087;
    always @(posedge _387) begin
        if (_385)
            _3089 <= _421;
        else
            if (_3088)
                _3089 <= _262;
    end
    assign _3082 = _3080 + _2565;
    assign _3083 = _3077 ? _3082 : _3080;
    assign _93 = _3083;
    always @(posedge _387) begin
        if (_385)
            _3080 <= _2563;
        else
            _3080 <= _93;
    end
    always @* begin
        case (_3080)
        0:
            _3276 <= _3089;
        1:
            _3276 <= _3095;
        2:
            _3276 <= _3101;
        3:
            _3276 <= _3107;
        4:
            _3276 <= _3113;
        5:
            _3276 <= _3119;
        6:
            _3276 <= _3125;
        7:
            _3276 <= _3131;
        8:
            _3276 <= _3137;
        9:
            _3276 <= _3143;
        10:
            _3276 <= _3149;
        11:
            _3276 <= _3155;
        12:
            _3276 <= _3161;
        13:
            _3276 <= _3167;
        14:
            _3276 <= _3173;
        15:
            _3276 <= _3179;
        16:
            _3276 <= _3185;
        17:
            _3276 <= _3191;
        18:
            _3276 <= _3197;
        19:
            _3276 <= _3203;
        20:
            _3276 <= _3209;
        21:
            _3276 <= _3215;
        22:
            _3276 <= _3221;
        23:
            _3276 <= _3227;
        24:
            _3276 <= _3233;
        25:
            _3276 <= _3239;
        26:
            _3276 <= _3245;
        27:
            _3276 <= _3251;
        28:
            _3276 <= _3257;
        29:
            _3276 <= _3263;
        30:
            _3276 <= _3269;
        default:
            _3276 <= _3275;
        endcase
    end
    assign _3277 = 32'b00000000000000000000000000000001;
    assign _3278 = ts_reg + _3277;
    assign _97 = _3278;
    always @(posedge _387) begin
        if (_385)
            ts_reg <= _2680;
        else
            ts_reg <= _97;
    end
    assign _3280 = 2'b00;
    assign _2989 = { _2540,
                     f_unexp_now };
    assign _2991 = f_amb_now ? _3280 : _2989;
    always @(posedge _387) begin
        if (_385)
            _3281 <= _3280;
        else
            _3281 <= _2991;
    end
    always @(posedge _387) begin
        if (_385)
            _3284 <= _2323;
        else
            _3284 <= f_viol_now;
    end
    always @(posedge _387) begin
        if (_385)
            _3287 <= _3280;
        else
            _3287 <= f_winner;
    end
    always @(posedge _387) begin
        if (_385)
            _3290 <= _2323;
        else
            _3290 <= _2187;
    end
    assign _3291 = _1737[60:60];
    assign _3292 = f_in_eval & _3291;
    assign _3293 = ~ _2340;
    assign _3434 = _110 & _3433;
    assign _3435 = ~ _3434;
    assign _3315 = _1737[23:16];
    assign _3313 = _1754[86:79];
    assign _3312 = _1748[86:79];
    assign _3311 = _1742[86:79];
    assign _3310 = _1384[86:79];
    always @* begin
        case (f_winner)
        0:
            _3314 <= _3310;
        1:
            _3314 <= _3311;
        2:
            _3314 <= _3312;
        default:
            _3314 <= _3313;
        endcase
    end
    assign _3316 = _1368 ? _3315 : _3314;
    assign _3317 = _3316 & _3307;
    assign _3308 = ~ _3307;
    assign _3309 = f_poe & _3308;
    assign _3318 = _3309 | _3317;
    assign _3352 = _3318 | _3351;
    assign _3353 = _3297 ? _3352 : f_poe;
    assign _3355 = _394 ? _421 : _3353;
    assign _3357 = _2418 ? _421 : _3355;
    assign _107 = _3357;
    always @(posedge _387) begin
        if (_385)
            f_poe <= _421;
        else
            f_poe <= _107;
    end
    assign _3436 = f_poe & _3435;
    assign _110 = host_open_drain;
    assign _5598 = ~ _110;
    assign _3431 = f_lane1_out & _3425;
    assign _3430 = ~ f_lane1_out;
    assign _3428 = ~ f_lane0_out;
    assign _3429 = _3428 & _3425;
    assign _3427 = f_lane0_out & _3425;
    assign _3426 = ~ f_lane0_out;
    assign _3425 = f_pout[0:0];
    assign _3424 = _404[2:0];
    always @* begin
        case (_3424)
        0:
            _3432 <= _3425;
        1:
            _3432 <= f_lane0_out;
        2:
            _3432 <= _3426;
        3:
            _3432 <= _3427;
        4:
            _3432 <= _3429;
        5:
            _3432 <= f_lane1_out;
        6:
            _3432 <= _3430;
        default:
            _3432 <= _3431;
        endcase
    end
    assign _3422 = f_lane1_out & _3416;
    assign _3421 = ~ f_lane1_out;
    assign _3419 = ~ f_lane0_out;
    assign _3420 = _3419 & _3416;
    assign _3418 = f_lane0_out & _3416;
    assign _3417 = ~ f_lane0_out;
    assign _3416 = f_pout[1:1];
    assign _3415 = _404[5:3];
    always @* begin
        case (_3415)
        0:
            _3423 <= _3416;
        1:
            _3423 <= f_lane0_out;
        2:
            _3423 <= _3417;
        3:
            _3423 <= _3418;
        4:
            _3423 <= _3420;
        5:
            _3423 <= f_lane1_out;
        6:
            _3423 <= _3421;
        default:
            _3423 <= _3422;
        endcase
    end
    assign _3413 = f_lane1_out & _3407;
    assign _3412 = ~ f_lane1_out;
    assign _3410 = ~ f_lane0_out;
    assign _3411 = _3410 & _3407;
    assign _3409 = f_lane0_out & _3407;
    assign _3408 = ~ f_lane0_out;
    assign _3407 = f_pout[2:2];
    assign _3406 = _404[8:6];
    always @* begin
        case (_3406)
        0:
            _3414 <= _3407;
        1:
            _3414 <= f_lane0_out;
        2:
            _3414 <= _3408;
        3:
            _3414 <= _3409;
        4:
            _3414 <= _3411;
        5:
            _3414 <= f_lane1_out;
        6:
            _3414 <= _3412;
        default:
            _3414 <= _3413;
        endcase
    end
    assign _3404 = f_lane1_out & _3398;
    assign _3403 = ~ f_lane1_out;
    assign _3401 = ~ f_lane0_out;
    assign _3402 = _3401 & _3398;
    assign _3400 = f_lane0_out & _3398;
    assign _3399 = ~ f_lane0_out;
    assign _3398 = f_pout[3:3];
    assign _3397 = _404[11:9];
    always @* begin
        case (_3397)
        0:
            _3405 <= _3398;
        1:
            _3405 <= f_lane0_out;
        2:
            _3405 <= _3399;
        3:
            _3405 <= _3400;
        4:
            _3405 <= _3402;
        5:
            _3405 <= f_lane1_out;
        6:
            _3405 <= _3403;
        default:
            _3405 <= _3404;
        endcase
    end
    assign _3395 = f_lane1_out & _3389;
    assign _3394 = ~ f_lane1_out;
    assign _3392 = ~ f_lane0_out;
    assign _3393 = _3392 & _3389;
    assign _3391 = f_lane0_out & _3389;
    assign _3390 = ~ f_lane0_out;
    assign _3389 = f_pout[4:4];
    assign _3388 = _404[14:12];
    always @* begin
        case (_3388)
        0:
            _3396 <= _3389;
        1:
            _3396 <= f_lane0_out;
        2:
            _3396 <= _3390;
        3:
            _3396 <= _3391;
        4:
            _3396 <= _3393;
        5:
            _3396 <= f_lane1_out;
        6:
            _3396 <= _3394;
        default:
            _3396 <= _3395;
        endcase
    end
    assign _3386 = f_lane1_out & _3380;
    assign _3385 = ~ f_lane1_out;
    assign _3383 = ~ f_lane0_out;
    assign _3384 = _3383 & _3380;
    assign _3382 = f_lane0_out & _3380;
    assign _3381 = ~ f_lane0_out;
    assign _3380 = f_pout[5:5];
    assign _3379 = _404[17:15];
    always @* begin
        case (_3379)
        0:
            _3387 <= _3380;
        1:
            _3387 <= f_lane0_out;
        2:
            _3387 <= _3381;
        3:
            _3387 <= _3382;
        4:
            _3387 <= _3384;
        5:
            _3387 <= f_lane1_out;
        6:
            _3387 <= _3385;
        default:
            _3387 <= _3386;
        endcase
    end
    assign _3377 = f_lane1_out & _3371;
    assign _3376 = ~ f_lane1_out;
    assign _3374 = ~ f_lane0_out;
    assign _3375 = _3374 & _3371;
    assign _3373 = f_lane0_out & _3371;
    assign _3372 = ~ f_lane0_out;
    assign _3371 = f_pout[6:6];
    assign _3370 = _404[20:18];
    always @* begin
        case (_3370)
        0:
            _3378 <= _3371;
        1:
            _3378 <= f_lane0_out;
        2:
            _3378 <= _3372;
        3:
            _3378 <= _3373;
        4:
            _3378 <= _3375;
        5:
            _3378 <= f_lane1_out;
        6:
            _3378 <= _3376;
        default:
            _3378 <= _3377;
        endcase
    end
    assign _3368 = f_lane1_out & _3362;
    assign _3367 = ~ f_lane1_out;
    assign _3365 = ~ f_lane0_out;
    assign _3366 = _3365 & _3362;
    assign _3364 = f_lane0_out & _3362;
    assign _3363 = ~ f_lane0_out;
    assign _5590 = { _5588,
                     _5587 };
    assign _5587 = _1664[0:0];
    assign _5588 = { _5587,
                     _5587 };
    assign _5589 = { _5588,
                     _5588 };
    assign _5591 = { _5589,
                     _5590 };
    assign _5592 = { _5591,
                     _5587 };
    assign _5593 = _5592 & _3351;
    assign _3349 = _3345 & _3343;
    assign _3348 = _3345 & _3341;
    assign _3347 = _3345 & _3338;
    assign _3345 = ~ _3332;
    assign _3346 = _3345 & _3335;
    assign _3343 = _3340 & _3337;
    assign _3344 = _3332 & _3343;
    assign _3340 = ~ _3333;
    assign _3341 = _3340 & _3334;
    assign _3342 = _3332 & _3341;
    assign _3337 = ~ _3334;
    assign _3338 = _3333 & _3337;
    assign _3339 = _3332 & _3338;
    assign _3334 = _3331[0:0];
    assign _3333 = _3331[1:1];
    assign _3335 = _3333 & _3334;
    assign _3332 = _3331[2:2];
    assign _3336 = _3332 & _3335;
    assign _3350 = { _3336,
                     _3339,
                     _3342,
                     _3344,
                     _3346,
                     _3347,
                     _3348,
                     _3349 };
    assign _3319 = ~ _1368;
    assign _3325 = _3319 & _3324;
    assign _3351 = _3325 ? _3350 : _421;
    assign _5585 = ~ _3351;
    assign _5581 = _1737[15:8];
    assign _5579 = _1754[78:71];
    assign _5578 = _1748[78:71];
    assign _5577 = _1742[78:71];
    assign _5576 = _1384[78:71];
    always @* begin
        case (f_winner)
        0:
            _5580 <= _5576;
        1:
            _5580 <= _5577;
        2:
            _5580 <= _5578;
        default:
            _5580 <= _5579;
        endcase
    end
    assign _5582 = _1368 ? _5581 : _5580;
    assign _5583 = _5582 & _3307;
    assign _3306 = _1737[7:0];
    assign _3304 = _1754[70:63];
    assign _3303 = _1748[70:63];
    assign _3302 = _1742[70:63];
    assign _3301 = _1384[70:63];
    always @* begin
        case (f_winner)
        0:
            _3305 <= _3301;
        1:
            _3305 <= _3302;
        2:
            _3305 <= _3303;
        default:
            _3305 <= _3304;
        endcase
    end
    assign _3307 = _1368 ? _3306 : _3305;
    assign _5574 = ~ _3307;
    assign _5575 = f_pout & _5574;
    assign _5584 = _5575 | _5583;
    assign _5586 = _5584 & _5585;
    assign _5594 = _5586 | _5593;
    assign _3295 = _1685 == _3280;
    assign _3296 = _3295 | _1687;
    assign _3297 = _2188 & _3296;
    assign _5595 = _3297 ? _5594 : f_pout;
    assign _2361 = { gnd,
                     _169 };
    assign _2362 = _2361 < _409;
    assign _2359 = { gnd,
                     _167 };
    assign _2360 = _2359 < _409;
    assign _2363 = _2360 & _2362;
    assign _112 = host_crc_expect;
    assign _5567 = 32'b11111111111111111111111111111111;
    assign _3551 = 32'b11101101101110001000001100100000;
    assign _3549 = _3543[31:1];
    assign _3550 = { _2323,
                     _3549 };
    assign _3552 = _3550 ^ _3551;
    assign _3546 = _3543[31:1];
    assign _3547 = { _2323,
                     _3546 };
    assign _3539 = _3533[31:1];
    assign _3540 = { _2323,
                     _3539 };
    assign _3542 = _3540 ^ _3551;
    assign _3536 = _3533[31:1];
    assign _3537 = { _2323,
                     _3536 };
    assign _3529 = _3523[31:1];
    assign _3530 = { _2323,
                     _3529 };
    assign _3532 = _3530 ^ _3551;
    assign _3526 = _3523[31:1];
    assign _3527 = { _2323,
                     _3526 };
    assign _3519 = _3513[31:1];
    assign _3520 = { _2323,
                     _3519 };
    assign _3522 = _3520 ^ _3551;
    assign _3516 = _3513[31:1];
    assign _3517 = { _2323,
                     _3516 };
    assign _3509 = _3503[31:1];
    assign _3510 = { _2323,
                     _3509 };
    assign _3512 = _3510 ^ _3551;
    assign _3506 = _3503[31:1];
    assign _3507 = { _2323,
                     _3506 };
    assign _3499 = _3493[31:1];
    assign _3500 = { _2323,
                     _3499 };
    assign _3502 = _3500 ^ _3551;
    assign _3496 = _3493[31:1];
    assign _3497 = { _2323,
                     _3496 };
    assign _3489 = _3483[31:1];
    assign _3490 = { _2323,
                     _3489 };
    assign _3492 = _3490 ^ _3551;
    assign _3486 = _3483[31:1];
    assign _3487 = { _2323,
                     _3486 };
    assign _3479 = _3473[31:1];
    assign _3480 = { _2323,
                     _3479 };
    assign _3482 = _3480 ^ _3551;
    assign _3476 = _3473[31:1];
    assign _3477 = { _2323,
                     _3476 };
    assign _3470 = _379[127:120];
    assign _3469 = _379[119:112];
    assign _3468 = _379[111:104];
    assign _3467 = _379[103:96];
    assign _3466 = _379[95:88];
    assign _3465 = _379[87:80];
    assign _3464 = _379[79:72];
    assign _3463 = _379[71:64];
    assign _3462 = _379[63:56];
    assign _3461 = _379[55:48];
    assign _3460 = _379[47:40];
    assign _3459 = _379[39:32];
    assign _3458 = _379[31:24];
    assign _3457 = _379[23:16];
    assign _3456 = _379[15:8];
    assign _3455 = _379[7:0];
    assign _3452 = 13'b0000000000001;
    assign _3453 = f_sw_cnt - _3452;
    assign _3454 = _3453[3:0];
    always @* begin
        case (_3454)
        0:
            _3471 <= _3455;
        1:
            _3471 <= _3456;
        2:
            _3471 <= _3457;
        3:
            _3471 <= _3458;
        4:
            _3471 <= _3459;
        5:
            _3471 <= _3460;
        6:
            _3471 <= _3461;
        7:
            _3471 <= _3462;
        8:
            _3471 <= _3463;
        9:
            _3471 <= _3464;
        10:
            _3471 <= _3465;
        11:
            _3471 <= _3466;
        12:
            _3471 <= _3467;
        13:
            _3471 <= _3468;
        14:
            _3471 <= _3469;
        default:
            _3471 <= _3470;
        endcase
    end
    assign _3451 = 24'b000000000000000000000000;
    assign _3472 = { _3451,
                     _3471 };
    assign _3449 = f_sw_cnt == _2607;
    assign _3450 = ~ _3449;
    assign _3554 = _3450 ? _3553 : _3444;
    assign _3444 = _3439 ? _5567 : _3442;
    assign _3555 = f_sweeping ? _3554 : _3444;
    assign _113 = _3555;
    always @(posedge _387) begin
        if (_385)
            _3442 <= _5567;
        else
            _3442 <= _113;
    end
    assign _3473 = _3442 ^ _3472;
    assign _3474 = _3473[0:0];
    assign _3483 = _3474 ? _3482 : _3477;
    assign _3484 = _3483[0:0];
    assign _3493 = _3484 ? _3492 : _3487;
    assign _3494 = _3493[0:0];
    assign _3503 = _3494 ? _3502 : _3497;
    assign _3504 = _3503[0:0];
    assign _3513 = _3504 ? _3512 : _3507;
    assign _3514 = _3513[0:0];
    assign _3523 = _3514 ? _3522 : _3517;
    assign _3524 = _3523[0:0];
    assign _3533 = _3524 ? _3532 : _3527;
    assign _3534 = _3533[0:0];
    assign _3543 = _3534 ? _3542 : _3537;
    assign _3544 = _3543[0:0];
    assign _3553 = _3544 ? _3552 : _3547;
    assign _5568 = _3553 ^ _5567;
    assign f_sw_match = _5568 == _112;
    assign _5570 = f_sw_last ? f_sw_match : _5566;
    assign _5572 = _5554 ? _2323 : _5570;
    assign _5561 = f_store_we | _115;
    assign _5562 = _5561 | f_spec_we;
    assign _5564 = _5562 ? _2323 : f_image_valid;
    assign _5566 = _3439 ? _2323 : _5564;
    assign f_sw_last = f_sw_cnt == _2377;
    assign _5557 = f_sw_last ? _2323 : _5550;
    assign _115 = host_crc_expect_we;
    assign _5551 = _401 | _378;
    assign _5552 = _5551 | _115;
    assign _5553 = _5552 | f_spec_we;
    assign _5554 = f_sweeping & _5553;
    assign _5559 = _5554 ? _2323 : _5557;
    assign _3438 = ~ f_sweeping;
    assign _5543 = _1368 ? _2637 : _1360;
    assign _5539 = _4203 ? _2636 : _1360;
    assign _2552 = 2'b11;
    assign _5530 = f_policy == _2552;
    assign _5532 = _5530 ? _3280 : _1360;
    assign _5529 = f_policy == _2637;
    assign _5534 = _5529 ? _2636 : _5532;
    assign _5528 = f_policy == _3280;
    assign _5536 = _5528 ? _3280 : _5534;
    assign _5537 = f_viol_now ? _5536 : _1360;
    assign _2182 = f_chgmask3 & f_multi_eff;
    assign _2184 = _2182 == _421;
    assign _2175 = _2132 == _2589;
    assign _2170 = 16'b0000000000000000;
    assign _2171 = _2132 == _2170;
    assign _2172 = _2171 & _2152;
    assign _2169 = _2068 == _2128;
    assign _2173 = _2169 | _2172;
    assign _2176 = _2067 ? _2175 : _2173;
    assign _2166 = _1674[3:0];
    assign _2168 = _2166 == _2575;
    assign _2177 = _2168 | _2176;
    assign _2164 = _2132 == _2589;
    assign _2160 = _2132 == _2170;
    assign _2161 = _2160 & _2152;
    assign _2158 = _2068 == _2128;
    assign _2162 = _2158 | _2161;
    assign _2165 = _2067 ? _2164 : _2162;
    assign _2156 = _2119 == _2589;
    always @(posedge _387) begin
        if (_385)
            _2150 <= _731;
        else
            _2150 <= _2111;
    end
    assign _2151 = { _2607,
                     _2150 };
    assign _2152 = _2065 < _2151;
    assign _2146 = _2119 == _2170;
    assign _2153 = _2146 & _2152;
    assign _2144 = _2068 == _2116;
    assign _2154 = _2144 | _2153;
    assign _2157 = _2067 ? _2156 : _2154;
    assign _2143 = _1754[104:103];
    always @* begin
        case (_2143)
        0:
            _2178 <= vdd;
        1:
            _2178 <= _2157;
        2:
            _2178 <= _2165;
        default:
            _2178 <= _2177;
        endcase
    end
    assign _2142 = ~ _1687;
    assign _2179 = _2142 | _2178;
    assign _2139 = _1754[62:62];
    assign _2137 = _1754[61:58];
    always @* begin
        case (_2137)
        0:
            _2138 <= vdd;
        1:
            _2138 <= _1661;
        2:
            _2138 <= _1665;
        3:
            _2138 <= _1669;
        4:
            _2138 <= _1671;
        5:
            _2138 <= _1210;
        6:
            _2138 <= _1675;
        7:
            _2138 <= _1678;
        8:
            _2138 <= _486;
        9:
            _2138 <= _1121;
        10:
            _2138 <= _1124;
        11:
            _2138 <= _1127;
        12:
            _2138 <= _819;
        13:
            _2138 <= _1111;
        14:
            _2138 <= _1114;
        default:
            _2138 <= _1117;
        endcase
    end
    assign _2140 = _2138 ^ _2139;
    assign _2132 = _1754[57:42];
    assign _2134 = _2132 == _2589;
    assign _2127 = 17'b00000000000000000;
    assign _2123 = _2069[57:42];
    assign _2124 = { gnd,
                     _2123 };
    assign _2125 = _2124 + _2112;
    always @(posedge _387) begin
        if (_385)
            _2128 <= _2127;
        else
            _2128 <= _2125;
    end
    assign _2129 = _2128 < _2068;
    assign _2130 = ~ _2129;
    assign _2119 = _1754[41:26];
    assign _2121 = _2119 == _2170;
    assign _2103 = _2073[0:0];
    assign _2105 = _2103 ? _1623 : _731;
    assign _2100 = _2073[1:1];
    assign _2102 = _2100 ? _1602 : _731;
    assign _2106 = _2102 < _2105;
    assign _2107 = _2106 ? _2105 : _2102;
    assign _2095 = _2073[2:2];
    assign _2097 = _2095 ? _1579 : _731;
    assign _2092 = _2073[3:3];
    assign _2094 = _2092 ? _1558 : _731;
    assign _2098 = _2094 < _2097;
    assign _2099 = _2098 ? _2097 : _2094;
    assign _2108 = _2099 < _2107;
    assign _2109 = _2108 ? _2107 : _2099;
    assign _2085 = _2073[4:4];
    assign _2087 = _2085 ? _1533 : _731;
    assign _2082 = _2073[5:5];
    assign _2084 = _2082 ? _1512 : _731;
    assign _2088 = _2084 < _2087;
    assign _2089 = _2088 ? _2087 : _2084;
    assign _2077 = _2073[6:6];
    assign _2079 = _2077 ? _1489 : _731;
    assign _2073 = _2069[23:16];
    assign _2074 = _2073[7:7];
    assign _2076 = _2074 ? _1468 : _731;
    assign _2080 = _2076 < _2079;
    assign _2081 = _2080 ? _2079 : _2076;
    assign _2090 = _2081 < _2089;
    assign _2091 = _2090 ? _2089 : _2081;
    assign _2110 = _2091 < _2109;
    assign _2111 = _2110 ? _2109 : _2091;
    assign _2072 = 14'b00000000000000;
    assign _2112 = { _2072,
                     _2111 };
    assign _2069 = _1443[511:400];
    assign _2070 = _2069[41:26];
    assign _2071 = { gnd,
                     _2070 };
    assign _2113 = _2071 + _2112;
    always @(posedge _387) begin
        if (_385)
            _2116 <= _2127;
        else
            _2116 <= _2113;
    end
    assign _2068 = { gnd,
                     _2065 };
    assign _2117 = _2068 < _2116;
    assign _2118 = ~ _2117;
    assign _2122 = _2118 | _2121;
    assign _2131 = _2122 & _2130;
    assign _2064 = _1754[25:24];
    always @* begin
        case (_2064)
        0:
            _2065 <= _1416;
        1:
            _2065 <= _1419;
        2:
            _2065 <= _1422;
        default:
            _2065 <= _1422;
        endcase
    end
    assign _2067 = _2065 == _2589;
    assign _2135 = _2067 ? _2134 : _2131;
    assign _2058 = f_changed_all & f_chgmask3;
    assign _2060 = _2058 == _421;
    assign _2061 = ~ _2060;
    assign _2057 = f_chgmask3 == _421;
    assign _2062 = _2057 | _2061;
    assign _2051 = _1754[7:0];
    assign _2049 = _1754[15:8];
    assign _2050 = _1388 ^ _2049;
    assign _2052 = _2050 & _2051;
    assign _2054 = _2052 == _421;
    assign _2055 = f_valid3 & _2054;
    assign _2063 = _2055 & _2062;
    assign _2136 = _2063 & _2135;
    assign _2141 = _2136 & _2140;
    assign _2180 = _2141 & _2179;
    assign _2181 = f_in_eval & _2180;
    assign _2185 = _2181 & _2184;
    assign f_fire3 = _2185 & _1769;
    assign _1733 = f_chgmask0 & f_multi_eff;
    assign _1735 = _1733 == _421;
    assign _1721 = _1651 == _2589;
    assign _1717 = _1651 == _2170;
    assign _1718 = _1717 & _1698;
    assign _1715 = _1426 == _1647;
    assign _1719 = _1715 | _1718;
    assign _1722 = _1425 ? _1721 : _1719;
    assign _1712 = _1674[3:0];
    assign _1714 = _1712 == _2575;
    assign _1723 = _1714 | _1722;
    assign _1710 = _1651 == _2589;
    assign _1706 = _1651 == _2170;
    assign _1707 = _1706 & _1698;
    assign _1704 = _1426 == _1647;
    assign _1708 = _1704 | _1707;
    assign _1711 = _1425 ? _1710 : _1708;
    assign _1702 = _1638 == _2589;
    always @(posedge _387) begin
        if (_385)
            _1696 <= _731;
        else
            _1696 <= _1630;
    end
    assign _1697 = { _2607,
                     _1696 };
    assign _1698 = _1423 < _1697;
    assign _1692 = _1638 == _2170;
    assign _1699 = _1692 & _1698;
    assign _1690 = _1426 == _1635;
    assign _1700 = _1690 | _1699;
    assign _1703 = _1425 ? _1702 : _1700;
    assign _1689 = _1384[104:103];
    always @* begin
        case (_1689)
        0:
            _1724 <= vdd;
        1:
            _1724 <= _1703;
        2:
            _1724 <= _1711;
        default:
            _1724 <= _1723;
        endcase
    end
    assign _1688 = ~ _1687;
    assign _1725 = _1688 | _1724;
    assign _1680 = _1384[62:62];
    assign _1656 = _1384[61:58];
    always @* begin
        case (_1656)
        0:
            _1679 <= vdd;
        1:
            _1679 <= _1661;
        2:
            _1679 <= _1665;
        3:
            _1679 <= _1669;
        4:
            _1679 <= _1671;
        5:
            _1679 <= _1210;
        6:
            _1679 <= _1675;
        7:
            _1679 <= _1678;
        8:
            _1679 <= _486;
        9:
            _1679 <= _1121;
        10:
            _1679 <= _1124;
        11:
            _1679 <= _1127;
        12:
            _1679 <= _819;
        13:
            _1679 <= _1111;
        14:
            _1679 <= _1114;
        default:
            _1679 <= _1117;
        endcase
    end
    assign _1681 = _1679 ^ _1680;
    assign _1651 = _1384[57:42];
    assign _1653 = _1651 == _2589;
    assign _1642 = _1444[57:42];
    assign _1643 = { gnd,
                     _1642 };
    assign _1644 = _1643 + _1631;
    always @(posedge _387) begin
        if (_385)
            _1647 <= _2127;
        else
            _1647 <= _1644;
    end
    assign _1648 = _1647 < _1426;
    assign _1649 = ~ _1648;
    assign _1638 = _1384[41:26];
    assign _1640 = _1638 == _2170;
    assign _1604 = _1448[0:0];
    assign _1624 = _1604 ? _1623 : _731;
    assign _1583 = _1448[1:1];
    assign _1603 = _1583 ? _1602 : _731;
    assign _1625 = _1603 < _1624;
    assign _1626 = _1625 ? _1624 : _1603;
    assign _1560 = _1448[2:2];
    assign _1580 = _1560 ? _1579 : _731;
    assign _1539 = _1448[3:3];
    assign _1559 = _1539 ? _1558 : _731;
    assign _1581 = _1559 < _1580;
    assign _1582 = _1581 ? _1580 : _1559;
    assign _1627 = _1582 < _1626;
    assign _1628 = _1627 ? _1626 : _1582;
    assign _1514 = _1448[4:4];
    assign _1534 = _1514 ? _1533 : _731;
    assign _1493 = _1448[5:5];
    assign _1513 = _1493 ? _1512 : _731;
    assign _1535 = _1513 < _1534;
    assign _1536 = _1535 ? _1534 : _1513;
    assign _1470 = _1448[6:6];
    assign _1490 = _1470 ? _1489 : _731;
    assign _1448 = _1444[23:16];
    assign _1449 = _1448[7:7];
    assign _1469 = _1449 ? _1468 : _731;
    assign _1491 = _1469 < _1490;
    assign _1492 = _1491 ? _1490 : _1469;
    assign _1537 = _1492 < _1536;
    assign _1538 = _1537 ? _1536 : _1492;
    assign _1629 = _1538 < _1628;
    assign _1630 = _1629 ? _1628 : _1538;
    assign _1631 = { _2072,
                     _1630 };
    assign _1444 = _1443[175:64];
    assign _1445 = _1444[41:26];
    assign _1446 = { gnd,
                     _1445 };
    assign _1632 = _1446 + _1631;
    always @(posedge _387) begin
        if (_385)
            _1635 <= _2127;
        else
            _1635 <= _1632;
    end
    assign _1426 = { gnd,
                     _1423 };
    assign _1636 = _1426 < _1635;
    assign _1637 = ~ _1636;
    assign _1641 = _1637 | _1640;
    assign _1650 = _1641 & _1649;
    assign _1413 = _1384[25:24];
    always @* begin
        case (_1413)
        0:
            _1423 <= _1416;
        1:
            _1423 <= _1419;
        2:
            _1423 <= _1422;
        default:
            _1423 <= _1422;
        endcase
    end
    assign _1425 = _1423 == _2589;
    assign _1654 = _1425 ? _1653 : _1650;
    assign _1407 = f_changed_all & f_chgmask0;
    assign _1409 = _1407 == _421;
    assign _1410 = ~ _1409;
    assign _1398 = f_chgmask0 == _421;
    assign _1411 = _1398 | _1410;
    assign _1391 = _1384[7:0];
    assign _1389 = _1384[15:8];
    assign _1390 = _1388 ^ _1389;
    assign _1392 = _1390 & _1391;
    assign _1394 = _1392 == _421;
    assign _1372 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    assign _5513 = f_beat + _773;
    assign _5509 = _4203 ? _731 : f_beat;
    assign _5504 = f_policy == _2637;
    assign _5506 = _5504 ? _731 : f_beat;
    assign _2543 = f_changed_all & f_watch;
    assign _2545 = _2543 == _421;
    assign _2546 = ~ _2545;
    assign _2541 = ~ _2187;
    assign _2542 = f_in_eval & _2541;
    assign f_unexp_now = _2542 & _2546;
    assign _3559 = ~ f_amb_now;
    assign _3560 = _2540 & _3559;
    assign _3562 = _3560 ? _2325 : _3558;
    assign _3563 = _2187 ? _3558 : _3562;
    assign _3558 = _2188 ? _2323 : _2538;
    assign _3556 = _1360 == _2637;
    assign _3564 = _3556 ? _3563 : _3558;
    assign _116 = _3564;
    always @(posedge _387) begin
        if (_385)
            _2538 <= _2323;
        else
            _2538 <= _116;
    end
    assign _2539 = ~ _2538;
    assign _5495 = 16'b0000000000000001;
    assign _5496 = _1416 + _5495;
    assign _5492 = _1416 == _2589;
    assign _5493 = ~ _5492;
    assign _5494 = _5453 & _5493;
    assign _5497 = _5494 ? _5496 : _1416;
    assign _5437 = _1737[26:24];
    assign _5435 = _1754[93:91];
    assign _5434 = _1748[93:91];
    assign _5433 = _1742[93:91];
    assign _5432 = _1384[93:91];
    assign _2043 = f_chgmask2 & f_multi_eff;
    assign _2045 = _2043 == _421;
    assign _2036 = _1993 == _2589;
    assign _2032 = _1993 == _2170;
    assign _2033 = _2032 & _2013;
    assign _2030 = _1929 == _1989;
    assign _2034 = _2030 | _2033;
    assign _2037 = _1928 ? _2036 : _2034;
    assign _2027 = _1674[3:0];
    assign _2029 = _2027 == _2575;
    assign _2038 = _2029 | _2037;
    assign _2025 = _1993 == _2589;
    assign _2021 = _1993 == _2170;
    assign _2022 = _2021 & _2013;
    assign _2019 = _1929 == _1989;
    assign _2023 = _2019 | _2022;
    assign _2026 = _1928 ? _2025 : _2023;
    assign _2017 = _1980 == _2589;
    always @(posedge _387) begin
        if (_385)
            _2011 <= _731;
        else
            _2011 <= _1972;
    end
    assign _2012 = { _2607,
                     _2011 };
    assign _2013 = _1926 < _2012;
    assign _2007 = _1980 == _2170;
    assign _2014 = _2007 & _2013;
    assign _2005 = _1929 == _1977;
    assign _2015 = _2005 | _2014;
    assign _2018 = _1928 ? _2017 : _2015;
    assign _2004 = _1748[104:103];
    always @* begin
        case (_2004)
        0:
            _2039 <= vdd;
        1:
            _2039 <= _2018;
        2:
            _2039 <= _2026;
        default:
            _2039 <= _2038;
        endcase
    end
    assign _2003 = ~ _1687;
    assign _2040 = _2003 | _2039;
    assign _2000 = _1748[62:62];
    assign _1998 = _1748[61:58];
    always @* begin
        case (_1998)
        0:
            _1999 <= vdd;
        1:
            _1999 <= _1661;
        2:
            _1999 <= _1665;
        3:
            _1999 <= _1669;
        4:
            _1999 <= _1671;
        5:
            _1999 <= _1210;
        6:
            _1999 <= _1675;
        7:
            _1999 <= _1678;
        8:
            _1999 <= _486;
        9:
            _1999 <= _1121;
        10:
            _1999 <= _1124;
        11:
            _1999 <= _1127;
        12:
            _1999 <= _819;
        13:
            _1999 <= _1111;
        14:
            _1999 <= _1114;
        default:
            _1999 <= _1117;
        endcase
    end
    assign _2001 = _1999 ^ _2000;
    assign _1993 = _1748[57:42];
    assign _1995 = _1993 == _2589;
    assign _1984 = _1930[57:42];
    assign _1985 = { gnd,
                     _1984 };
    assign _1986 = _1985 + _1973;
    always @(posedge _387) begin
        if (_385)
            _1989 <= _2127;
        else
            _1989 <= _1986;
    end
    assign _1990 = _1989 < _1929;
    assign _1991 = ~ _1990;
    assign _1980 = _1748[41:26];
    assign _1982 = _1980 == _2170;
    assign _1964 = _1934[0:0];
    assign _1966 = _1964 ? _1623 : _731;
    assign _1961 = _1934[1:1];
    assign _1963 = _1961 ? _1602 : _731;
    assign _1967 = _1963 < _1966;
    assign _1968 = _1967 ? _1966 : _1963;
    assign _1956 = _1934[2:2];
    assign _1958 = _1956 ? _1579 : _731;
    assign _1953 = _1934[3:3];
    assign _1955 = _1953 ? _1558 : _731;
    assign _1959 = _1955 < _1958;
    assign _1960 = _1959 ? _1958 : _1955;
    assign _1969 = _1960 < _1968;
    assign _1970 = _1969 ? _1968 : _1960;
    assign _1946 = _1934[4:4];
    assign _1948 = _1946 ? _1533 : _731;
    assign _1943 = _1934[5:5];
    assign _1945 = _1943 ? _1512 : _731;
    assign _1949 = _1945 < _1948;
    assign _1950 = _1949 ? _1948 : _1945;
    assign _1938 = _1934[6:6];
    assign _1940 = _1938 ? _1489 : _731;
    assign _1934 = _1930[23:16];
    assign _1935 = _1934[7:7];
    assign _1937 = _1935 ? _1468 : _731;
    assign _1941 = _1937 < _1940;
    assign _1942 = _1941 ? _1940 : _1937;
    assign _1951 = _1942 < _1950;
    assign _1952 = _1951 ? _1950 : _1942;
    assign _1971 = _1952 < _1970;
    assign _1972 = _1971 ? _1970 : _1952;
    assign _1973 = { _2072,
                     _1972 };
    assign _1930 = _1443[399:288];
    assign _1931 = _1930[41:26];
    assign _1932 = { gnd,
                     _1931 };
    assign _1974 = _1932 + _1973;
    always @(posedge _387) begin
        if (_385)
            _1977 <= _2127;
        else
            _1977 <= _1974;
    end
    assign _1929 = { gnd,
                     _1926 };
    assign _1978 = _1929 < _1977;
    assign _1979 = ~ _1978;
    assign _1983 = _1979 | _1982;
    assign _1992 = _1983 & _1991;
    assign _1925 = _1748[25:24];
    always @* begin
        case (_1925)
        0:
            _1926 <= _1416;
        1:
            _1926 <= _1419;
        2:
            _1926 <= _1422;
        default:
            _1926 <= _1422;
        endcase
    end
    assign _1928 = _1926 == _2589;
    assign _1996 = _1928 ? _1995 : _1992;
    assign _1919 = f_changed_all & f_chgmask2;
    assign _1921 = _1919 == _421;
    assign _1922 = ~ _1921;
    assign _1918 = f_chgmask2 == _421;
    assign _1923 = _1918 | _1922;
    assign _1912 = _1748[7:0];
    assign _1910 = _1748[15:8];
    assign _1911 = _1388 ^ _1910;
    assign _1913 = _1911 & _1912;
    assign _1915 = _1913 == _421;
    assign _1916 = f_valid2 & _1915;
    assign _1924 = _1916 & _1923;
    assign _1997 = _1924 & _1996;
    assign _2002 = _1997 & _2001;
    assign _2041 = _2002 & _2040;
    assign _2042 = f_in_eval & _2041;
    assign _2046 = _2042 & _2045;
    assign f_fire2 = _2046 & _1769;
    assign _2191 = f_fire2 ? _2637 : _2552;
    assign _1768 = f_policy == _2636;
    assign f_chgmask3 = _1754[23:16];
    assign f_valid3 = _1754[111:111];
    assign _1758 = f_valid3 ? f_chgmask3 : _421;
    assign f_chgmask2 = _1748[23:16];
    assign f_valid2 = _1748[111:111];
    assign _1752 = f_valid2 ? f_chgmask2 : _421;
    assign _1746 = f_valid1 ? f_chgmask1 : _421;
    assign f_chgmask0 = _1384[23:16];
    assign _1740 = f_valid0 ? f_chgmask0 : _421;
    assign f_watch = _1737[57:50];
    assign _1741 = f_watch | _1740;
    assign _1747 = _1741 | _1746;
    assign _1753 = _1747 | _1752;
    assign f_relevant = _1753 | _1758;
    assign _1760 = f_multi_eff & f_relevant;
    assign _1762 = _1760 == _421;
    assign _1763 = ~ _1762;
    assign f_amb_now = f_in_eval & _1763;
    assign _1765 = ~ f_amb_now;
    assign _1769 = _1765 | _1768;
    assign _1731 = _1401 & f_chg_now;
    assign _3569 = _1401 & f_chg_now;
    assign _3570 = _1730 | _3569;
    assign _3566 = _1360 == _2637;
    assign _3568 = _3566 ? _421 : _1730;
    assign _3565 = _1360 == _2636;
    assign _3571 = _3565 ? _3570 : _3568;
    assign _3573 = _2418 ? _421 : _3571;
    assign _117 = _3573;
    always @(posedge _387) begin
        if (_385)
            _1730 <= _421;
        else
            _1730 <= _117;
    end
    assign f_multi_eff = _1730 | _1731;
    assign _1904 = f_chgmask1 & f_multi_eff;
    assign _1906 = _1904 == _421;
    assign _1897 = _1854 == _2589;
    assign _1893 = _1854 == _2170;
    assign _1894 = _1893 & _1874;
    assign _1891 = _1790 == _1850;
    assign _1895 = _1891 | _1894;
    assign _1898 = _1789 ? _1897 : _1895;
    assign _1888 = _1674[3:0];
    assign _1890 = _1888 == _2575;
    assign _1899 = _1890 | _1898;
    assign _1886 = _1854 == _2589;
    assign _1882 = _1854 == _2170;
    assign _1883 = _1882 & _1874;
    assign _1880 = _1790 == _1850;
    assign _1884 = _1880 | _1883;
    assign _1887 = _1789 ? _1886 : _1884;
    assign _1878 = _1841 == _2589;
    always @(posedge _387) begin
        if (_385)
            _1872 <= _731;
        else
            _1872 <= _1833;
    end
    assign _1873 = { _2607,
                     _1872 };
    assign _1874 = _1787 < _1873;
    assign _1868 = _1841 == _2170;
    assign _1875 = _1868 & _1874;
    assign _1866 = _1790 == _1838;
    assign _1876 = _1866 | _1875;
    assign _1879 = _1789 ? _1878 : _1876;
    assign _1865 = _1742[104:103];
    always @* begin
        case (_1865)
        0:
            _1900 <= vdd;
        1:
            _1900 <= _1879;
        2:
            _1900 <= _1887;
        default:
            _1900 <= _1899;
        endcase
    end
    assign _119 = host_role;
    assign _3574 = _2418 ? _119 : _1685;
    assign _120 = _3574;
    always @(posedge _387) begin
        if (_385)
            _1685 <= _3280;
        else
            _1685 <= _120;
    end
    assign _1687 = _1685 == _2637;
    assign _1864 = ~ _1687;
    assign _1901 = _1864 | _1900;
    assign _1861 = _1742[62:62];
    assign _3578 = _1101 ? _2325 : _3576;
    assign _3576 = _1059 ? _2325 : _1117;
    assign _3579 = _1044 ? _3578 : _3576;
    assign _3581 = _784 ? _2323 : _3579;
    assign _3583 = _782 ? _2323 : _3581;
    assign _121 = _3583;
    always @(posedge _387) begin
        if (_385)
            _1117 <= _2323;
        else
            _1117 <= _121;
    end
    assign _3590 = _3589 ^ _126;
    assign _3591 = _3590 & _124;
    assign _3593 = _3591 == _2170;
    assign _3584 = ~ _280;
    assign _3594 = _3584 & _3593;
    assign _3596 = _3594 ? _2325 : _1114;
    assign _3597 = _1243 ? _3596 : _1114;
    assign _3598 = _1101 ? _1114 : _3597;
    assign _3599 = _1044 ? _3598 : _1114;
    assign _3601 = _784 ? _2323 : _3599;
    assign _3603 = _782 ? _2323 : _3601;
    assign _122 = _3603;
    always @(posedge _387) begin
        if (_385)
            _1114 <= _2323;
        else
            _1114 <= _122;
    end
    assign _124 = host_lane1_sync_mask;
    assign _126 = host_lane1_sync;
    assign _3641 = g_crc[31:16];
    assign _3642 = _3641 ^ _126;
    assign _3643 = _3642 & _124;
    assign _3645 = _3643 == _2170;
    assign _3616 = _1092 == _3615;
    assign _3617 = ~ _3616;
    assign _3619 = _3610 ? _3618 : g_crc_bad;
    assign _3620 = _1243 ? _3619 : g_crc_bad;
    assign _3621 = _1101 ? g_crc_bad : _3620;
    assign _3622 = _1044 ? _3621 : g_crc_bad;
    assign _3624 = _784 ? _2323 : _3622;
    assign _127 = _3624;
    always @(posedge _387) begin
        if (_385)
            g_crc_bad <= _2323;
        else
            g_crc_bad <= _127;
    end
    assign _3618 = g_crc_bad | _3617;
    assign _3635 = ~ _3618;
    assign _3633 = 6'b000001;
    assign _3634 = g_left == _3633;
    assign _3636 = _3634 ? _3635 : _1111;
    assign _3637 = _3610 ? _3636 : _1111;
    assign _3638 = _1243 ? _3637 : _1111;
    assign _3639 = _1101 ? _1111 : _3638;
    assign _3640 = _1044 ? _3639 : _1111;
    assign _3628 = ~ _782;
    assign _3626 = ~ _784;
    assign _3625 = _1273 & _280;
    assign _3627 = _3625 & _3626;
    assign _3629 = _3627 & _3628;
    assign _128 = _3629;
    always @(posedge _387) begin
        if (_385)
            g_resid_chk <= _2323;
        else
            g_resid_chk <= _128;
    end
    assign _3646 = g_resid_chk ? _3645 : _3640;
    assign _3648 = _784 ? _2323 : _3646;
    assign _3650 = _782 ? _2323 : _3648;
    assign _129 = _3650;
    always @(posedge _387) begin
        if (_385)
            _1111 <= _2323;
        else
            _1111 <= _129;
    end
    assign _3654 = _772 ? _2325 : _3652;
    assign _3652 = _729 ? _2325 : _1127;
    assign _3655 = _714 ? _3654 : _3652;
    assign _3657 = _448 ? _2323 : _3655;
    assign _3659 = _446 ? _2323 : _3657;
    assign _130 = _3659;
    always @(posedge _387) begin
        if (_385)
            _1127 <= _2323;
        else
            _1127 <= _130;
    end
    assign _3666 = _3665 ^ _135;
    assign _3667 = _3666 & _133;
    assign _3669 = _3667 == _2170;
    assign _3660 = ~ _336;
    assign _3670 = _3660 & _3669;
    assign _3672 = _3670 ? _2325 : _1124;
    assign _3673 = _1130 ? _3672 : _1124;
    assign _3674 = _772 ? _1124 : _3673;
    assign _3675 = _714 ? _3674 : _1124;
    assign _3677 = _448 ? _2323 : _3675;
    assign _3679 = _446 ? _2323 : _3677;
    assign _131 = _3679;
    always @(posedge _387) begin
        if (_385)
            _1124 <= _2323;
        else
            _1124 <= _131;
    end
    assign _133 = host_lane0_sync_mask;
    assign _135 = host_lane0_sync;
    assign _3717 = g_crc_0[31:16];
    assign _3718 = _3717 ^ _135;
    assign _3719 = _3718 & _133;
    assign _3721 = _3719 == _2170;
    assign _3692 = _762 == _3691;
    assign _3693 = ~ _3692;
    assign _3695 = _3686 ? _3694 : g_crc_bad_0;
    assign _3696 = _1130 ? _3695 : g_crc_bad_0;
    assign _3697 = _772 ? g_crc_bad_0 : _3696;
    assign _3698 = _714 ? _3697 : g_crc_bad_0;
    assign _3700 = _448 ? _2323 : _3698;
    assign _136 = _3700;
    always @(posedge _387) begin
        if (_385)
            g_crc_bad_0 <= _2323;
        else
            g_crc_bad_0 <= _136;
    end
    assign _3694 = g_crc_bad_0 | _3693;
    assign _3711 = ~ _3694;
    assign _3710 = g_left_0 == _3633;
    assign _3712 = _3710 ? _3711 : _1121;
    assign _3713 = _3686 ? _3712 : _1121;
    assign _3714 = _1130 ? _3713 : _1121;
    assign _3715 = _772 ? _1121 : _3714;
    assign _3716 = _714 ? _3715 : _1121;
    assign _3704 = ~ _446;
    assign _3702 = ~ _448;
    assign _3701 = _1160 & _336;
    assign _3703 = _3701 & _3702;
    assign _3705 = _3703 & _3704;
    assign _137 = _3705;
    always @(posedge _387) begin
        if (_385)
            g_resid_chk_0 <= _2323;
        else
            g_resid_chk_0 <= _137;
    end
    assign _3722 = g_resid_chk_0 ? _3721 : _3716;
    assign _3724 = _448 ? _2323 : _3722;
    assign _3726 = _446 ? _2323 : _3724;
    assign _138 = _3726;
    always @(posedge _387) begin
        if (_385)
            _1121 <= _2323;
        else
            _1121 <= _138;
    end
    assign _140 = host_match_addr;
    assign _1677 = _140[6:0];
    assign _1676 = _1668[7:1];
    assign _1678 = _1676 == _1677;
    assign _1673 = 16'b1010110011100001;
    assign _3731 = _1674[10:10];
    assign _3730 = _1674[12:12];
    assign _3732 = _3730 ^ _3731;
    assign _3729 = _1674[13:13];
    assign _3733 = _3729 ^ _3732;
    assign _3728 = _1674[15:15];
    assign _3734 = _3728 ^ _3733;
    assign _3727 = _1674[14:0];
    assign _3735 = { _3727,
                     _3734 };
    assign _141 = _3735;
    always @(posedge _387) begin
        if (_385)
            _1674 <= _1673;
        else
            _1674 <= _141;
    end
    assign _1675 = _1674[0:0];
    assign _1209 = 6'b100000;
    assign _3752 = 6'b000000;
    assign _3748 = _145 + _3633;
    assign _3746 = _145 - _3633;
    assign _3749 = _3069 ? _3748 : _3746;
    assign _3067 = _145 == _3752;
    assign _3076 = ~ _3067;
    assign _143 = host_rx_pop;
    assign _3077 = _143 & _3076;
    assign _3068 = ~ _1210;
    assign _3742 = ~ _3741;
    assign _3738 = _1357 | f_eng_push;
    assign _3736 = _1242 | _1321;
    assign _3737 = _1208 | _3736;
    assign _3739 = _3737 | _3738;
    assign _3743 = _3739 & _3742;
    assign f_rx_push = _3743;
    assign _3069 = f_rx_push & _3068;
    assign _3744 = _3069 ^ _3077;
    assign _3750 = _3744 ? _3749 : _145;
    always @(posedge _387) begin
        if (_385)
            _3753 <= _3752;
        else
            _3753 <= _3750;
    end
    assign _145 = _3753;
    assign _1210 = _145 == _1209;
    assign _1669 = _1668[0:0];
    assign _3970 = _1664[7:1];
    assign _3971 = { vdd,
                     _3970 };
    assign _3968 = _3960[7:7];
    assign _3967 = _3960[6:6];
    assign _3966 = _3960[5:5];
    assign _3965 = _3960[4:4];
    assign _3964 = _3960[3:3];
    assign _3963 = _3960[2:2];
    assign _3962 = _3960[1:1];
    assign _3961 = _3960[0:0];
    assign _3969 = { _3961,
                     _3962,
                     _3963,
                     _3964,
                     _3965,
                     _3966,
                     _3967,
                     _3968 };
    assign _3960 = _1671 ? _1231 : _3958;
    always @* begin
        case (_2281)
        0:
            _3972 <= _1664;
        1:
            _3972 <= _3960;
        2:
            _3972 <= _3969;
        default:
            _3972 <= _3971;
        endcase
    end
    assign _3973 = _2188 ? _3972 : _1664;
    assign _146 = _3973;
    always @(posedge _387) begin
        if (_385)
            _1664 <= _421;
        else
            _1664 <= _146;
    end
    assign _1665 = _1664[0:0];
    assign _3984 = 8'b00001000;
    assign _3983 = 8'b00000111;
    assign _3982 = _1659 - _1235;
    assign _3979 = _1737[30:29];
    assign _3977 = _1754[99:98];
    assign _3976 = _1748[99:98];
    assign _3975 = _1742[99:98];
    assign _3974 = _1384[99:98];
    always @* begin
        case (f_winner)
        0:
            _3978 <= _3974;
        1:
            _3978 <= _3975;
        2:
            _3978 <= _3976;
        default:
            _3978 <= _3977;
        endcase
    end
    assign _3980 = _1368 ? _3979 : _3978;
    always @* begin
        case (_3980)
        0:
            _3985 <= _1659;
        1:
            _3985 <= _3982;
        2:
            _3985 <= _3983;
        default:
            _3985 <= _3984;
        endcase
    end
    assign _3986 = _2188 ? _3985 : _1659;
    assign _147 = _3986;
    always @(posedge _387) begin
        if (_385)
            _1659 <= _421;
        else
            _1659 <= _147;
    end
    assign _1661 = _1659 == _421;
    assign _1859 = _1742[61:58];
    always @* begin
        case (_1859)
        0:
            _1860 <= vdd;
        1:
            _1860 <= _1661;
        2:
            _1860 <= _1665;
        3:
            _1860 <= _1669;
        4:
            _1860 <= _1671;
        5:
            _1860 <= _1210;
        6:
            _1860 <= _1675;
        7:
            _1860 <= _1678;
        8:
            _1860 <= _486;
        9:
            _1860 <= _1121;
        10:
            _1860 <= _1124;
        11:
            _1860 <= _1127;
        12:
            _1860 <= _819;
        13:
            _1860 <= _1111;
        14:
            _1860 <= _1114;
        default:
            _1860 <= _1117;
        endcase
    end
    assign _1862 = _1860 ^ _1861;
    assign _1854 = _1742[57:42];
    assign _1856 = _1854 == _2589;
    assign _1845 = _1791[57:42];
    assign _1846 = { gnd,
                     _1845 };
    assign _1847 = _1846 + _1834;
    always @(posedge _387) begin
        if (_385)
            _1850 <= _2127;
        else
            _1850 <= _1847;
    end
    assign _1851 = _1850 < _1790;
    assign _1852 = ~ _1851;
    assign _1841 = _1742[41:26];
    assign _1843 = _1841 == _2170;
    assign _1619 = _1615 + _773;
    assign _4001 = _1615 + _773;
    assign _3997 = _1615 == _2385;
    assign _3998 = ~ _3997;
    assign _3995 = _1401[0:0];
    assign _3999 = _3995 & _3998;
    assign _4002 = _3999 ? _4001 : _1615;
    assign _3992 = _1401[0:0];
    assign _3993 = ~ _3992;
    assign _3991 = f_chg_now[0:0];
    assign _3994 = _3991 & _3993;
    assign _4004 = _3994 ? _773 : _4002;
    assign _3988 = _1360 == _2637;
    assign _3990 = _3988 ? _731 : _1615;
    assign _3987 = _1360 == _2636;
    assign _4005 = _3987 ? _4004 : _3990;
    assign _148 = _4005;
    always @(posedge _387) begin
        if (_385)
            _1615 <= _731;
        else
            _1615 <= _148;
    end
    assign _1617 = _1615 == _2385;
    assign _1620 = _1617 ? _1615 : _1619;
    assign _1610 = _1401[0:0];
    assign _1611 = ~ _1610;
    assign _1609 = f_chg_now[0:0];
    assign _1612 = _1609 & _1611;
    assign _1622 = _1612 ? _773 : _1620;
    assign _1606 = f_changed_all[0:0];
    assign _1607 = f_in_fetch & _1606;
    assign _1623 = _1607 ? _1622 : _731;
    assign _1825 = _1795[0:0];
    assign _1827 = _1825 ? _1623 : _731;
    assign _1598 = _1594 + _773;
    assign _4020 = _1594 + _773;
    assign _4016 = _1594 == _2385;
    assign _4017 = ~ _4016;
    assign _4014 = _1401[1:1];
    assign _4018 = _4014 & _4017;
    assign _4021 = _4018 ? _4020 : _1594;
    assign _4011 = _1401[1:1];
    assign _4012 = ~ _4011;
    assign _4010 = f_chg_now[1:1];
    assign _4013 = _4010 & _4012;
    assign _4023 = _4013 ? _773 : _4021;
    assign _4007 = _1360 == _2637;
    assign _4009 = _4007 ? _731 : _1594;
    assign _4006 = _1360 == _2636;
    assign _4024 = _4006 ? _4023 : _4009;
    assign _149 = _4024;
    always @(posedge _387) begin
        if (_385)
            _1594 <= _731;
        else
            _1594 <= _149;
    end
    assign _1596 = _1594 == _2385;
    assign _1599 = _1596 ? _1594 : _1598;
    assign _1589 = _1401[1:1];
    assign _1590 = ~ _1589;
    assign _1588 = f_chg_now[1:1];
    assign _1591 = _1588 & _1590;
    assign _1601 = _1591 ? _773 : _1599;
    assign _1585 = f_changed_all[1:1];
    assign _1586 = f_in_fetch & _1585;
    assign _1602 = _1586 ? _1601 : _731;
    assign _1822 = _1795[1:1];
    assign _1824 = _1822 ? _1602 : _731;
    assign _1828 = _1824 < _1827;
    assign _1829 = _1828 ? _1827 : _1824;
    assign _1575 = _1571 + _773;
    assign _4039 = _1571 + _773;
    assign _4035 = _1571 == _2385;
    assign _4036 = ~ _4035;
    assign _4033 = _1401[2:2];
    assign _4037 = _4033 & _4036;
    assign _4040 = _4037 ? _4039 : _1571;
    assign _4030 = _1401[2:2];
    assign _4031 = ~ _4030;
    assign _4029 = f_chg_now[2:2];
    assign _4032 = _4029 & _4031;
    assign _4042 = _4032 ? _773 : _4040;
    assign _4026 = _1360 == _2637;
    assign _4028 = _4026 ? _731 : _1571;
    assign _4025 = _1360 == _2636;
    assign _4043 = _4025 ? _4042 : _4028;
    assign _150 = _4043;
    always @(posedge _387) begin
        if (_385)
            _1571 <= _731;
        else
            _1571 <= _150;
    end
    assign _1573 = _1571 == _2385;
    assign _1576 = _1573 ? _1571 : _1575;
    assign _1566 = _1401[2:2];
    assign _1567 = ~ _1566;
    assign _1565 = f_chg_now[2:2];
    assign _1568 = _1565 & _1567;
    assign _1578 = _1568 ? _773 : _1576;
    assign _1562 = f_changed_all[2:2];
    assign _1563 = f_in_fetch & _1562;
    assign _1579 = _1563 ? _1578 : _731;
    assign _1817 = _1795[2:2];
    assign _1819 = _1817 ? _1579 : _731;
    assign _1554 = _1550 + _773;
    assign _4058 = _1550 + _773;
    assign _4054 = _1550 == _2385;
    assign _4055 = ~ _4054;
    assign _4052 = _1401[3:3];
    assign _4056 = _4052 & _4055;
    assign _4059 = _4056 ? _4058 : _1550;
    assign _4049 = _1401[3:3];
    assign _4050 = ~ _4049;
    assign _4048 = f_chg_now[3:3];
    assign _4051 = _4048 & _4050;
    assign _4061 = _4051 ? _773 : _4059;
    assign _4045 = _1360 == _2637;
    assign _4047 = _4045 ? _731 : _1550;
    assign _4044 = _1360 == _2636;
    assign _4062 = _4044 ? _4061 : _4047;
    assign _151 = _4062;
    always @(posedge _387) begin
        if (_385)
            _1550 <= _731;
        else
            _1550 <= _151;
    end
    assign _1552 = _1550 == _2385;
    assign _1555 = _1552 ? _1550 : _1554;
    assign _1545 = _1401[3:3];
    assign _1546 = ~ _1545;
    assign _1544 = f_chg_now[3:3];
    assign _1547 = _1544 & _1546;
    assign _1557 = _1547 ? _773 : _1555;
    assign _1541 = f_changed_all[3:3];
    assign _1542 = f_in_fetch & _1541;
    assign _1558 = _1542 ? _1557 : _731;
    assign _1814 = _1795[3:3];
    assign _1816 = _1814 ? _1558 : _731;
    assign _1820 = _1816 < _1819;
    assign _1821 = _1820 ? _1819 : _1816;
    assign _1830 = _1821 < _1829;
    assign _1831 = _1830 ? _1829 : _1821;
    assign _1529 = _1525 + _773;
    assign _4077 = _1525 + _773;
    assign _4073 = _1525 == _2385;
    assign _4074 = ~ _4073;
    assign _4071 = _1401[4:4];
    assign _4075 = _4071 & _4074;
    assign _4078 = _4075 ? _4077 : _1525;
    assign _4068 = _1401[4:4];
    assign _4069 = ~ _4068;
    assign _4067 = f_chg_now[4:4];
    assign _4070 = _4067 & _4069;
    assign _4080 = _4070 ? _773 : _4078;
    assign _4064 = _1360 == _2637;
    assign _4066 = _4064 ? _731 : _1525;
    assign _4063 = _1360 == _2636;
    assign _4081 = _4063 ? _4080 : _4066;
    assign _152 = _4081;
    always @(posedge _387) begin
        if (_385)
            _1525 <= _731;
        else
            _1525 <= _152;
    end
    assign _1527 = _1525 == _2385;
    assign _1530 = _1527 ? _1525 : _1529;
    assign _1520 = _1401[4:4];
    assign _1521 = ~ _1520;
    assign _1519 = f_chg_now[4:4];
    assign _1522 = _1519 & _1521;
    assign _1532 = _1522 ? _773 : _1530;
    assign _1516 = f_changed_all[4:4];
    assign _1517 = f_in_fetch & _1516;
    assign _1533 = _1517 ? _1532 : _731;
    assign _1807 = _1795[4:4];
    assign _1809 = _1807 ? _1533 : _731;
    assign _1508 = _1504 + _773;
    assign _4096 = _1504 + _773;
    assign _4092 = _1504 == _2385;
    assign _4093 = ~ _4092;
    assign _4090 = _1401[5:5];
    assign _4094 = _4090 & _4093;
    assign _4097 = _4094 ? _4096 : _1504;
    assign _4087 = _1401[5:5];
    assign _4088 = ~ _4087;
    assign _4086 = f_chg_now[5:5];
    assign _4089 = _4086 & _4088;
    assign _4099 = _4089 ? _773 : _4097;
    assign _4083 = _1360 == _2637;
    assign _4085 = _4083 ? _731 : _1504;
    assign _4082 = _1360 == _2636;
    assign _4100 = _4082 ? _4099 : _4085;
    assign _153 = _4100;
    always @(posedge _387) begin
        if (_385)
            _1504 <= _731;
        else
            _1504 <= _153;
    end
    assign _1506 = _1504 == _2385;
    assign _1509 = _1506 ? _1504 : _1508;
    assign _1499 = _1401[5:5];
    assign _1500 = ~ _1499;
    assign _1498 = f_chg_now[5:5];
    assign _1501 = _1498 & _1500;
    assign _1511 = _1501 ? _773 : _1509;
    assign _1495 = f_changed_all[5:5];
    assign _1496 = f_in_fetch & _1495;
    assign _1512 = _1496 ? _1511 : _731;
    assign _1804 = _1795[5:5];
    assign _1806 = _1804 ? _1512 : _731;
    assign _1810 = _1806 < _1809;
    assign _1811 = _1810 ? _1809 : _1806;
    assign _1485 = _1481 + _773;
    assign _4115 = _1481 + _773;
    assign _4111 = _1481 == _2385;
    assign _4112 = ~ _4111;
    assign _4109 = _1401[6:6];
    assign _4113 = _4109 & _4112;
    assign _4116 = _4113 ? _4115 : _1481;
    assign _4106 = _1401[6:6];
    assign _4107 = ~ _4106;
    assign _4105 = f_chg_now[6:6];
    assign _4108 = _4105 & _4107;
    assign _4118 = _4108 ? _773 : _4116;
    assign _4102 = _1360 == _2637;
    assign _4104 = _4102 ? _731 : _1481;
    assign _4101 = _1360 == _2636;
    assign _4119 = _4101 ? _4118 : _4104;
    assign _154 = _4119;
    always @(posedge _387) begin
        if (_385)
            _1481 <= _731;
        else
            _1481 <= _154;
    end
    assign _1483 = _1481 == _2385;
    assign _1486 = _1483 ? _1481 : _1485;
    assign _1476 = _1401[6:6];
    assign _1477 = ~ _1476;
    assign _1475 = f_chg_now[6:6];
    assign _1478 = _1475 & _1477;
    assign _1488 = _1478 ? _773 : _1486;
    assign _1472 = f_changed_all[6:6];
    assign _1473 = f_in_fetch & _1472;
    assign _1489 = _1473 ? _1488 : _731;
    assign _1799 = _1795[6:6];
    assign _1801 = _1799 ? _1489 : _731;
    assign _1464 = _1460 + _773;
    assign _4134 = _1460 + _773;
    assign _4130 = _1460 == _2385;
    assign _4131 = ~ _4130;
    assign _4128 = _1401[7:7];
    assign _4132 = _4128 & _4131;
    assign _4135 = _4132 ? _4134 : _1460;
    assign _4125 = _1401[7:7];
    assign _4126 = ~ _4125;
    assign _4124 = f_chg_now[7:7];
    assign _4127 = _4124 & _4126;
    assign _4137 = _4127 ? _773 : _4135;
    assign _4121 = _1360 == _2637;
    assign _4123 = _4121 ? _731 : _1460;
    assign _4120 = _1360 == _2636;
    assign _4138 = _4120 ? _4137 : _4123;
    assign _155 = _4138;
    always @(posedge _387) begin
        if (_385)
            _1460 <= _731;
        else
            _1460 <= _155;
    end
    assign _1462 = _1460 == _2385;
    assign _1465 = _1462 ? _1460 : _1464;
    assign _1455 = _1401[7:7];
    assign _1456 = ~ _1455;
    assign _1454 = f_chg_now[7:7];
    assign _1457 = _1454 & _1456;
    assign _1467 = _1457 ? _773 : _1465;
    assign _1451 = f_changed_all[7:7];
    assign _1452 = f_in_fetch & _1451;
    assign _1468 = _1452 ? _1467 : _731;
    assign _1795 = _1791[23:16];
    assign _1796 = _1795[7:7];
    assign _1798 = _1796 ? _1468 : _731;
    assign _1802 = _1798 < _1801;
    assign _1803 = _1802 ? _1801 : _1798;
    assign _1812 = _1803 < _1811;
    assign _1813 = _1812 ? _1811 : _1803;
    assign _1832 = _1813 < _1831;
    assign _1833 = _1832 ? _1831 : _1813;
    assign _1834 = { _2072,
                     _1833 };
    assign _4141 = f_beat == _773;
    assign _4142 = _4141 ? _379 : _1382;
    assign _4139 = _1360 == _2636;
    assign _4143 = _4139 ? _4142 : _1382;
    assign _156 = _4143;
    always @(posedge _387) begin
        if (_385)
            _1382 <= _1372;
        else
            _1382 <= _156;
    end
    assign _1440 = f_beat == _773;
    assign _1441 = f_in_fetch & _1440;
    assign _1442 = _1441 ? _379 : _1382;
    assign _4146 = f_beat == _733;
    assign _4147 = _4146 ? _379 : _1379;
    assign _4144 = _1360 == _2636;
    assign _4148 = _4144 ? _4147 : _1379;
    assign _157 = _4148;
    always @(posedge _387) begin
        if (_385)
            _1379 <= _1372;
        else
            _1379 <= _157;
    end
    assign _1436 = f_beat == _733;
    assign _1437 = f_in_fetch & _1436;
    assign _1438 = _1437 ? _379 : _1379;
    assign _4151 = f_beat == _2391;
    assign _4152 = _4151 ? _379 : _1376;
    assign _4149 = _1360 == _2636;
    assign _4153 = _4149 ? _4152 : _1376;
    assign _158 = _4153;
    always @(posedge _387) begin
        if (_385)
            _1376 <= _1372;
        else
            _1376 <= _158;
    end
    assign _1432 = f_beat == _2391;
    assign _1433 = f_in_fetch & _1432;
    assign _1434 = _1433 ? _379 : _1376;
    assign _5428 = f_pkt_g0 | f_pkt_g1;
    assign _5429 = _5428 | f_pkt_gh;
    assign _5427 = f_fetch_rd | f_sweeping;
    assign _5430 = _5427 | _5429;
    assign _5422 = f_store_we | f_rmw_go;
    assign _160 = host_rec_wdata;
    assign _5418 = _379[7:0];
    assign _5415 = _4628[3:0];
    assign _5417 = _5415 == _2575;
    assign _5419 = _5417 ? _5343 : _5418;
    assign _5413 = _379[15:8];
    assign _5410 = _4628[3:0];
    assign _5412 = _5410 == _3004;
    assign _5414 = _5412 ? _5343 : _5413;
    assign _5408 = _379[23:16];
    assign _5406 = 4'b0010;
    assign _5405 = _4628[3:0];
    assign _5407 = _5405 == _5406;
    assign _5409 = _5407 ? _5343 : _5408;
    assign _5403 = _379[31:24];
    assign _5401 = 4'b0011;
    assign _5400 = _4628[3:0];
    assign _5402 = _5400 == _5401;
    assign _5404 = _5402 ? _5343 : _5403;
    assign _5398 = _379[39:32];
    assign _5396 = 4'b0100;
    assign _5395 = _4628[3:0];
    assign _5397 = _5395 == _5396;
    assign _5399 = _5397 ? _5343 : _5398;
    assign _5393 = _379[47:40];
    assign _5391 = 4'b0101;
    assign _5390 = _4628[3:0];
    assign _5392 = _5390 == _5391;
    assign _5394 = _5392 ? _5343 : _5393;
    assign _5388 = _379[55:48];
    assign _5386 = 4'b0110;
    assign _5385 = _4628[3:0];
    assign _5387 = _5385 == _5386;
    assign _5389 = _5387 ? _5343 : _5388;
    assign _5383 = _379[63:56];
    assign _5381 = 4'b0111;
    assign _5380 = _4628[3:0];
    assign _5382 = _5380 == _5381;
    assign _5384 = _5382 ? _5343 : _5383;
    assign _5378 = _379[71:64];
    assign _5375 = _4628[3:0];
    assign _5377 = _5375 == _2232;
    assign _5379 = _5377 ? _5343 : _5378;
    assign _5373 = _379[79:72];
    assign _5371 = 4'b1001;
    assign _5370 = _4628[3:0];
    assign _5372 = _5370 == _5371;
    assign _5374 = _5372 ? _5343 : _5373;
    assign _5368 = _379[87:80];
    assign _5366 = 4'b1010;
    assign _5365 = _4628[3:0];
    assign _5367 = _5365 == _5366;
    assign _5369 = _5367 ? _5343 : _5368;
    assign _5363 = _379[95:88];
    assign _5361 = 4'b1011;
    assign _5360 = _4628[3:0];
    assign _5362 = _5360 == _5361;
    assign _5364 = _5362 ? _5343 : _5363;
    assign _5358 = _379[103:96];
    assign _5356 = 4'b1100;
    assign _5355 = _4628[3:0];
    assign _5357 = _5355 == _5356;
    assign _5359 = _5357 ? _5343 : _5358;
    assign _5353 = _379[111:104];
    assign _5351 = 4'b1101;
    assign _5350 = _4628[3:0];
    assign _5352 = _5350 == _5351;
    assign _5354 = _5352 ? _5343 : _5353;
    assign _5348 = _379[119:112];
    assign _5346 = 4'b1110;
    assign _5345 = _4628[3:0];
    assign _5347 = _5345 == _5346;
    assign _5349 = _5347 ? _5343 : _5348;
    assign _162 = host_pkt_wdata;
    assign _4161 = _4157 ? _162 : _4160;
    assign _163 = _4161;
    always @(posedge _387) begin
        if (_385)
            _4160 <= _421;
        else
            _4160 <= _163;
    end
    assign _4174 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _164 = _4174;
    always @(posedge _387) begin
        if (_385)
            f_pkt_wd1 <= _421;
        else
            f_pkt_wd1 <= _164;
    end
    assign _4187 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _165 = _4187;
    always @(posedge _387) begin
        if (_385)
            f_pkt_wd0 <= _421;
        else
            f_pkt_wd0 <= _165;
    end
    always @* begin
        case (_2454)
        0:
            _5343 <= f_pkt_wd0;
        1:
            _5343 <= f_pkt_wd1;
        2:
            _5343 <= _4160;
        default:
            _5343 <= _4160;
        endcase
    end
    assign _5342 = _379[127:120];
    assign _5340 = 4'b1111;
    assign _5339 = _4628[3:0];
    assign _5341 = _5339 == _5340;
    assign _5344 = _5341 ? _5343 : _5342;
    assign _5420 = { _5344,
                     _5349,
                     _5354,
                     _5359,
                     _5364,
                     _5369,
                     _5374,
                     _5379,
                     _5384,
                     _5389,
                     _5394,
                     _5399,
                     _5404,
                     _5409,
                     _5414,
                     _5419 };
    assign _5421 = f_store_we ? _160 : _5420;
    always @(posedge _387) begin
        if (_5422)
            _5423[_5338] <= _5421;
    end
    assign _5336 = f_beat[1:0];
    assign _167 = host_start_loc;
    assign _4200 = _1754[110:105];
    assign _4199 = _1748[110:105];
    assign _4198 = _1742[110:105];
    assign _4197 = _1384[110:105];
    always @* begin
        case (f_winner)
        0:
            _4201 <= _4197;
        1:
            _4201 <= _4198;
        2:
            _4201 <= _4199;
        default:
            _4201 <= _4200;
        endcase
    end
    assign _4202 = _4201 == _2254;
    assign _4203 = ~ _4202;
    assign _4204 = _4203 ? _4201 : _2254;
    assign _169 = host_recover_loc;
    assign _4191 = _2418 ? _169 : _4190;
    assign _170 = _4191;
    always @(posedge _387) begin
        if (_385)
            _4190 <= _3752;
        else
            _4190 <= _170;
    end
    assign f_policy = _1737[59:58];
    assign _4194 = f_policy == _2637;
    assign _4195 = _4194 ? _4190 : _2254;
    assign _4196 = f_viol_now ? _4195 : _2254;
    assign _4205 = _2187 ? _4204 : _4196;
    assign _4192 = _1360 == _2637;
    assign _4206 = _4192 ? _4205 : _2254;
    assign _4207 = _2418 ? _167 : _4206;
    assign _171 = _4207;
    always @(posedge _387) begin
        if (_385)
            _2254 <= _3752;
        else
            _2254 <= _171;
    end
    assign _5337 = { _2254,
                     _5336 };
    assign _4211 = f_sw_cnt + _3452;
    assign _4209 = _3439 ? _2607 : f_sw_cnt;
    assign _4212 = f_sweeping ? _4211 : _4209;
    assign _172 = _4212;
    always @(posedge _387) begin
        if (_385)
            f_sw_cnt <= _2607;
        else
            f_sw_cnt <= _172;
    end
    assign _5334 = f_sw_cnt[11:4];
    assign _174 = host_rec_waddr;
    always @* begin
        case (_2454)
        0:
            _4628 <= f_pkt_wa0;
        1:
            _4628 <= f_pkt_wa1;
        2:
            _4628 <= _4225;
        default:
            _4628 <= _4225;
        endcase
    end
    assign _4625 = f_pkt_addr0[11:0];
    assign _4216 = f_pkt_addr0[11:0];
    assign _4217 = f_pkt_acc0 ? _4216 : f_pkt_wa0;
    assign _175 = _4217;
    always @(posedge _387) begin
        if (_385)
            f_pkt_wa0 <= _2652;
        else
            f_pkt_wa0 <= _175;
    end
    assign _4626 = f_pkt_tx_req0 ? _4625 : f_pkt_wa0;
    assign _4622 = f_pkt_addr1[11:0];
    assign _4221 = f_pkt_addr1[11:0];
    assign _4222 = f_pkt_acc1 ? _4221 : f_pkt_wa1;
    assign _176 = _4222;
    always @(posedge _387) begin
        if (_385)
            f_pkt_wa1 <= _2652;
        else
            f_pkt_wa1 <= _176;
    end
    assign _4623 = f_pkt_tx_req1 ? _4622 : f_pkt_wa1;
    assign _4226 = _4157 ? _179 : _4225;
    assign _177 = _4226;
    always @(posedge _387) begin
        if (_385)
            _4225 <= _2652;
        else
            _4225 <= _177;
    end
    assign _4624 = f_pkt_g1 ? _4623 : _4225;
    assign _4627 = f_pkt_g0 ? _4626 : _4624;
    assign _2450 = ~ _2449;
    assign _4291 = _2454 == _2637;
    assign _4292 = f_rmw_go & _4291;
    assign _4288 = ~ _4229;
    assign _4289 = f_pkt_gh & _4288;
    assign _4293 = _4289 | _4292;
    assign _4295 = _4293 ? _2323 : _4282;
    assign _4156 = ~ f_sweeping;
    assign _179 = host_pkt_addr;
    assign _2375 = { gnd,
                     _179 };
    assign _2378 = _2375 < _2377;
    assign _2379 = _181 & _2378;
    assign _181 = host_pkt_we;
    assign _4230 = _4157 ? _181 : _4229;
    assign _182 = _4230;
    always @(posedge _387) begin
        if (_385)
            _4229 <= _2323;
        else
            _4229 <= _182;
    end
    assign _4284 = ~ _4229;
    assign _4285 = f_pkt_gh & _4284;
    assign _183 = _4285;
    always @(posedge _387) begin
        if (_385)
            _419 <= _2323;
        else
            _419 <= _183;
    end
    assign _4286 = _4282 | _419;
    assign _184 = _4286;
    assign _2380 = _184 | _2379;
    assign _2381 = _186 & _2380;
    assign _4154 = ~ _2381;
    assign _186 = host_pkt_req;
    assign _4155 = _186 & _4154;
    assign _4157 = _4155 & _4156;
    assign _4297 = _4157 ? _2325 : _4295;
    assign _4299 = f_spec_we ? _2323 : _4297;
    assign _187 = _4299;
    always @(posedge _387) begin
        if (_385)
            _4282 <= _2323;
        else
            _4282 <= _187;
    end
    assign _4277 = f_pkt_tx_req1 | _4276;
    assign _4278 = ~ _4277;
    assign _4254 = f_pkt_tx_req0 | _4253;
    assign _4255 = ~ _4254;
    assign _4256 = _4233 & _4255;
    assign _4279 = _4256 & _4278;
    assign f_pkt_gh = _4279 & _4282;
    assign _5328 = f_pkt_gh & _4229;
    assign _5326 = f_pkt_g1 & _4276;
    assign _4249 = ~ _4248;
    assign _4244 = ~ _4243;
    assign _5308 = ~ _366;
    assign _5309 = _371 & _5308;
    assign _5310 = _5309 | _1165;
    assign _5313 = _5310 ? _2636 : _2637;
    assign _5301 = ~ _1187;
    assign _5302 = _1179 & _5301;
    assign _5303 = _486 | _5302;
    assign _5304 = _5303 | _5293;
    assign _5306 = _5304 ? _2637 : _5300;
    assign _5287 = g_run_0 + _773;
    assign _5284 = g_run_0 + _773;
    assign _5280 = vdd == g_last_0;
    assign _5278 = g_run_0 == _731;
    assign _5279 = ~ _5278;
    assign _5281 = _5279 & _5280;
    assign _5285 = _5281 ? _5284 : _773;
    assign _5276 = _350 == _2637;
    assign _5288 = _5276 ? _5287 : _5285;
    assign _5289 = _5288 == _197;
    assign _5270 = g_run_0 + _773;
    assign _5266 = gnd == g_last_0;
    assign _5264 = g_run_0 == _731;
    assign _5265 = ~ _5264;
    assign _5267 = _5265 & _5266;
    assign _5271 = _5267 ? _5270 : _773;
    assign _5262 = _350 == _2637;
    assign _5273 = _5262 ? _731 : _5271;
    assign _5274 = _5273 == _197;
    assign _5290 = _762 ? _5289 : _5274;
    assign _5291 = _739 & _5290;
    assign _5292 = ~ _5291;
    assign _5258 = g_left_0 == _3633;
    assign _5256 = g_left_0 == _3752;
    assign _5259 = _3686 ? _5258 : _5256;
    assign _5251 = g_cnt_0 + _5495;
    assign _5252 = _5251 == _1143;
    assign _5249 = g_cnt_0 == _1143;
    assign _5253 = _1145 ? _5252 : _5249;
    assign _5247 = ~ _772;
    assign _5248 = _714 & _5247;
    assign _5254 = _5248 & _5253;
    assign _5260 = _5254 & _5259;
    assign _5293 = _5260 & _5292;
    assign _5295 = _5293 ? _2552 : _5246;
    assign _5297 = _772 ? _3280 : _5295;
    assign _5243 = _1187 ? _5241 : _2552;
    assign _5237 = _478 & _476;
    assign _5239 = _5237 ? _2637 : g_mode_0;
    assign _5241 = _1167 ? _2637 : _5239;
    assign _5244 = _1179 ? _5243 : _5241;
    assign _4330 = _1187 ? _4329 : _4302;
    assign _4331 = _1179 ? _4330 : _4302;
    assign _188 = _4331;
    always @(posedge _387) begin
        if (_385)
            _4302 <= _2323;
        else
            _4302 <= _188;
    end
    assign _4343 = ~ _4329;
    assign _4341 = ~ f_lane0_out;
    assign _4342 = _4329 ? f_lane0_out : _4341;
    always @* begin
        case (_362)
        0:
            _4344 <= _4329;
        1:
            _4344 <= _4342;
        2:
            _4344 <= _4343;
        default:
            _4344 <= _4329;
        endcase
    end
    assign _4345 = _1187 ? _4344 : _2325;
    assign _4346 = _1179 ? _4345 : f_lane0_out;
    assign _4338 = ~ _1178;
    assign _4335 = _362 == _2637;
    assign _4332 = ~ _371;
    assign _4333 = _453 & _4332;
    assign _4336 = _4333 & _4335;
    assign _4337 = _4336 & _713;
    assign _4339 = _4337 & _4338;
    assign _4347 = _4339 ? _4302 : _4346;
    assign _4349 = _729 ? _2325 : _4347;
    assign _4351 = _1162 ? _2325 : _4349;
    assign _4353 = _448 ? _2325 : _4351;
    assign _4355 = _446 ? _2325 : _4353;
    assign _189 = _4355;
    always @(posedge _387) begin
        if (_385)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _189;
    end
    assign _727 = _469 == f_lane0_out;
    assign _728 = ~ _727;
    assign _721 = _362 == _2637;
    assign _722 = ~ _721;
    assign _718 = ~ _366;
    assign _191 = host_lane0_readback;
    assign _715 = ~ _371;
    assign _716 = _453 & _715;
    assign _717 = _716 & _191;
    assign _719 = _717 & _718;
    assign _723 = _719 & _722;
    assign _724 = _723 & _713;
    assign _729 = _724 & _728;
    assign _5246 = _729 ? _3280 : _5244;
    assign _691 = _668 == _2170;
    assign _679 = _359[15:2];
    assign _680 = { _3280,
                    _679 };
    assign _676 = _359[15:1];
    assign _677 = { _2323,
                    _676 };
    assign _681 = _677 + _680;
    assign _673 = _359[15:1];
    assign _674 = { _2323,
                    _673 };
    assign _671 = _371 & _480;
    assign _682 = _671 ? _681 : _674;
    assign _684 = _682 + _5495;
    always @(posedge _387) begin
        if (_385)
            _687 <= _2170;
        else
            _687 <= _684;
    end
    assign _688 = g_ph_0 == _687;
    assign _662 = _359[15:2];
    assign _663 = { _3280,
                    _662 };
    assign _659 = _359[15:1];
    assign _660 = { _2323,
                    _659 };
    assign _664 = _660 + _663;
    assign _656 = _359[15:1];
    assign _657 = { _2323,
                    _656 };
    assign _654 = _371 & _480;
    assign _665 = _654 ? _664 : _657;
    always @(posedge _387) begin
        if (_385)
            _668 <= _2170;
        else
            _668 <= _665;
    end
    assign _669 = g_ph_0 == _668;
    assign _653 = ~ _652;
    assign _670 = _653 & _669;
    assign _645 = ~ g_hoff_0;
    assign _613 = 20'b00000000000000000001;
    assign _611 = 20'b11111111111111111101;
    assign _610 = _596 + _598;
    assign _612 = _610 - _611;
    assign _614 = _612 - _613;
    assign _615 = _614[19:2];
    assign _616 = { _3280,
                    _615 };
    assign _617 = _616[15:0];
    always @(posedge _387) begin
        if (_385)
            _620 <= _2170;
        else
            _620 <= _617;
    end
    assign _621 = _620 < g_ph_0;
    assign _622 = ~ _621;
    assign _598 = { _2575,
                    _359 };
    assign _591 = _359[15:1];
    assign _592 = { _2323,
                    _591 };
    assign _593 = { _2575,
                    _592 };
    assign _594 = _593[17:0];
    assign _596 = { _594,
                    _3280 };
    assign _599 = _596 - _598;
    assign _601 = _599 - _611;
    assign _602 = _601[19:2];
    assign _603 = { _3280,
                    _602 };
    assign _604 = _603[15:0];
    always @(posedge _387) begin
        if (_385)
            _607 <= _2170;
        else
            _607 <= _604;
    end
    assign _608 = _607 < g_ph_0;
    assign _623 = _608 & _622;
    assign _573 = _559 + _561;
    assign _575 = _573 - _613;
    assign _577 = _575 - _613;
    assign _578 = _577[19:2];
    assign _579 = { _3280,
                    _578 };
    assign _580 = _579[15:0];
    always @(posedge _387) begin
        if (_385)
            _583 <= _2170;
        else
            _583 <= _580;
    end
    assign _584 = _583 < g_ph_0;
    assign _585 = ~ _584;
    assign _561 = { _2575,
                    _359 };
    assign _554 = _359[15:1];
    assign _555 = { _2323,
                    _554 };
    assign _556 = { _2575,
                    _555 };
    assign _557 = _556[17:0];
    assign _559 = { _557,
                    _3280 };
    assign _562 = _559 - _561;
    assign _564 = _562 - _613;
    assign _565 = _564[19:2];
    assign _566 = { _3280,
                    _565 };
    assign _567 = _566[15:0];
    always @(posedge _387) begin
        if (_385)
            _570 <= _2170;
        else
            _570 <= _567;
    end
    assign _571 = _570 < g_ph_0;
    assign _586 = _571 & _585;
    assign _538 = 20'b11111111111111111111;
    assign _537 = _520 + _522;
    assign _539 = _537 - _538;
    assign _541 = _539 - _613;
    assign _542 = _541[19:2];
    assign _543 = { _3280,
                    _542 };
    assign _544 = _543[15:0];
    always @(posedge _387) begin
        if (_385)
            _547 <= _2170;
        else
            _547 <= _544;
    end
    assign _548 = _547 < g_ph_0;
    assign _549 = ~ _548;
    assign _522 = { _2575,
                    _359 };
    assign _515 = _359[15:1];
    assign _516 = { _2323,
                    _515 };
    assign _517 = { _2575,
                    _516 };
    assign _518 = _517[17:0];
    assign _520 = { _518,
                    _3280 };
    assign _523 = _520 - _522;
    assign _525 = _523 - _538;
    assign _526 = _525[19:2];
    assign _527 = { _3280,
                    _526 };
    assign _528 = _527[15:0];
    always @(posedge _387) begin
        if (_385)
            _531 <= _2170;
        else
            _531 <= _528;
    end
    assign _535 = _531 < g_ph_0;
    assign _550 = _535 & _549;
    assign _510 = ~ _508;
    assign _511 = g_hoff_0 & _510;
    assign _587 = _511 ? _586 : _550;
    assign _5233 = ~ g_hoff_0;
    assign _503 = _495[7:7];
    assign _502 = _495[6:6];
    assign _501 = _495[5:5];
    assign _500 = _495[4:4];
    assign _499 = _495[3:3];
    assign _498 = _495[2:2];
    assign _497 = _495[1:1];
    assign _496 = _495[0:0];
    always @* begin
        case (_364)
        0:
            _504 <= _496;
        1:
            _504 <= _497;
        2:
            _504 <= _498;
        3:
            _504 <= _499;
        4:
            _504 <= _500;
        5:
            _504 <= _501;
        6:
            _504 <= _502;
        default:
            _504 <= _503;
        endcase
    end
    always @(posedge _387) begin
        if (_385)
            _507 <= _2323;
        else
            _507 <= _504;
    end
    assign _508 = _507 == _469;
    assign _5230 = _478 & _476;
    assign _5231 = _5230 & _480;
    assign _5232 = _5231 ? _508 : g_hoff_0;
    assign _636 = 16'b0000000000000010;
    assign _634 = _359[15:1];
    assign _635 = { _2323,
                    _634 };
    assign _637 = _635 + _636;
    always @(posedge _387) begin
        if (_385)
            _640 <= _2170;
        else
            _640 <= _637;
    end
    assign _641 = g_ph_0 < _640;
    assign _642 = ~ _641;
    assign _5217 = g_ph_0 - _5495;
    assign _5214 = g_ph_0 + _5495;
    assign _5215 = _652 ? _5214 : g_ph_0;
    assign _5218 = _646 ? _5217 : _5215;
    assign _5220 = _483 ? _2170 : _5218;
    assign _5222 = _5220 + _5495;
    assign _4387 = _4383 == _2127;
    assign _4379 = { gnd,
                     _359 };
    always @(posedge _387) begin
        if (_385)
            _4382 <= _2127;
        else
            _4382 <= _4379;
    end
    assign _4374 = 17'b00000000000000001;
    assign _4373 = { gnd,
                     _359 };
    assign _4375 = _4373 - _4374;
    always @(posedge _387) begin
        if (_385)
            _4378 <= _2127;
        else
            _4378 <= _4375;
    end
    assign _193 = host_lane0_div_frac;
    assign _4391 = { gnd,
                     _193 };
    assign _4393 = _4392[7:0];
    assign _4394 = _4389 ? _4393 : _4364;
    assign _4395 = _4361 ? _4394 : _4364;
    assign _4397 = _448 ? _421 : _4395;
    assign _194 = _4397;
    always @(posedge _387) begin
        if (_385)
            _4364 <= _421;
        else
            _4364 <= _194;
    end
    assign _4390 = { gnd,
                     _4364 };
    assign _4392 = _4390 + _4391;
    assign _4398 = _4392[8:8];
    assign _4399 = _4389 ? _4398 : g_extra;
    assign _4400 = _4361 ? _4399 : g_extra;
    assign _4402 = _448 ? _2323 : _4400;
    assign _195 = _4402;
    always @(posedge _387) begin
        if (_385)
            g_extra <= _2323;
        else
            g_extra <= _195;
    end
    assign _4383 = g_extra ? _4382 : _4378;
    assign _4369 = { gnd,
                     g_ph_0 };
    assign _4384 = _4369 == _4383;
    assign _4367 = ~ _652;
    assign _4366 = ~ _646;
    assign _4368 = _4366 & _4367;
    assign _4385 = _4368 & _4384;
    assign _4388 = _483 ? _4387 : _4385;
    assign _4365 = ~ _366;
    assign _4389 = _4365 & _4388;
    assign _5224 = _4389 ? _2170 : _5222;
    assign _4360 = ~ _366;
    assign _5211 = ~ _2493;
    assign _5204 = _4248 ? _2325 : _4243;
    assign _2298 = ~ _2297;
    assign _2291 = g_bitpos_0 == _731;
    assign _197 = host_lane0_stuff_len;
    assign _5193 = g_run_0 + _773;
    assign _5194 = _762 ? _5193 : _731;
    assign _5189 = g_run_0 + _773;
    assign _5185 = _762 == g_last_0;
    assign _5183 = g_run_0 == _731;
    assign _5184 = ~ _5183;
    assign _5186 = _5184 & _5185;
    assign _5190 = _5186 ? _5189 : _773;
    assign _5181 = _350 == _2637;
    assign _5195 = _5181 ? _5194 : _5190;
    assign _5196 = _772 ? _5179 : _5195;
    assign _5175 = g_run_0 + _773;
    assign _5176 = _4329 ? _5175 : _731;
    assign _5171 = g_run_0 + _773;
    assign _5167 = _4329 == g_last_0;
    assign _5165 = g_run_0 == _731;
    assign _5166 = ~ _5165;
    assign _5168 = _5166 & _5167;
    assign _5172 = _5168 ? _5171 : _773;
    assign _5163 = _350 == _2637;
    assign _5177 = _5163 ? _5176 : _5172;
    assign _4418 = _4417 ? _4415 : g_lim;
    assign _4419 = g_len_cap ? _4418 : g_lim;
    assign _198 = _4419;
    always @(posedge _387) begin
        if (_385)
            g_lim <= _421;
        else
            g_lim <= _198;
    end
    assign _1142 = { _421,
                     g_lim };
    assign _200 = host_lane0_frame_bits;
    assign _3664 = g_sr[14:0];
    assign _3665 = { _3664,
                     _762 };
    assign _4420 = _1130 ? _3665 : g_sr;
    assign _4421 = _772 ? g_sr : _4420;
    assign _4422 = _714 ? _4421 : g_sr;
    assign _4424 = _448 ? _2170 : _4422;
    assign _201 = _4424;
    always @(posedge _387) begin
        if (_385)
            g_sr <= _2170;
        else
            g_sr <= _201;
    end
    assign _4410 = g_sr[3:0];
    assign _203 = host_lane0_len_max;
    assign _4411 = _203 < _4410;
    assign _4412 = _4411 ? _203 : _4410;
    assign _4414 = { _2323,
                     _4412,
                     _731 };
    assign _4408 = { _3280,
                     _327 };
    assign _4415 = _4408 + _4414;
    assign _4416 = { _421,
                     _4415 };
    assign _4417 = _4416 < _200;
    assign _4445 = _4417 ? _2325 : g_len_known;
    assign _4431 = g_cnt_0[5:0];
    assign _4432 = _4431 == _334;
    assign _4427 = g_cnt_0[15:6];
    assign _4429 = _4427 == _2604;
    assign _4425 = ~ _336;
    assign _205 = host_lane0_len_en;
    assign _4426 = _205 & _4425;
    assign _4430 = _4426 & _4429;
    assign _4433 = _4430 & _4432;
    assign _4435 = _4433 ? _2325 : g_len_cap;
    assign _4436 = _1145 ? _4435 : g_len_cap;
    assign _4437 = _1130 ? _4436 : g_len_cap;
    assign _4438 = _772 ? g_len_cap : _4437;
    assign _4439 = _714 ? _4438 : g_len_cap;
    assign _4441 = g_len_cap ? _2323 : _4439;
    assign _4443 = _448 ? _2323 : _4441;
    assign _206 = _4443;
    always @(posedge _387) begin
        if (_385)
            g_len_cap <= _2323;
        else
            g_len_cap <= _206;
    end
    assign _4446 = g_len_cap ? _4445 : g_len_known;
    assign _4448 = _448 ? _2323 : _4446;
    assign _207 = _4448;
    always @(posedge _387) begin
        if (_385)
            g_len_known <= _2323;
        else
            g_len_known <= _207;
    end
    assign _1143 = g_len_known ? _1142 : _200;
    assign _5155 = g_cnt_0 + _5495;
    assign _5156 = _1145 ? _5155 : _5153;
    assign _5157 = _1130 ? _5156 : _5153;
    assign _5130 = _772 ? _5129 : _762;
    assign _4326 = _4318[7:7];
    assign _4325 = _4318[6:6];
    assign _4324 = _4318[5:5];
    assign _4323 = _4318[4:4];
    assign _4322 = _4318[3:3];
    assign _4321 = _4318[2:2];
    assign _4320 = _4318[1:1];
    assign _4316 = _4308[7:7];
    assign _4315 = _4308[6:6];
    assign _4314 = _4308[5:5];
    assign _4313 = _4308[4:4];
    assign _4312 = _4308[3:3];
    assign _4311 = _4308[2:2];
    assign _4310 = _4308[1:1];
    assign _4459 = f_pkt_g0 & f_pkt_tx_req0;
    assign _4461 = _4456 ? _2323 : _4459;
    assign _4463 = _4454 ? _2323 : _4461;
    assign _208 = _4463;
    always @(posedge _387) begin
        if (_385)
            _4248 <= _2323;
        else
            _4248 <= _208;
    end
    assign _4467 = _4248 ? _442 : _4466;
    assign _209 = _4467;
    always @(posedge _387) begin
        if (_385)
            _4466 <= _421;
        else
            _4466 <= _209;
    end
    assign _210 = _4466;
    assign _4303 = ~ _371;
    assign _4304 = _373 & _4303;
    assign _4305 = _4304 ? _210 : _3958;
    assign _211 = _4243;
    assign _2296 = ~ _211;
    assign _5036 = _322 + _3633;
    assign _5034 = _322 - _3633;
    assign _5037 = _3764 ? _5036 : _5034;
    assign _1212 = _322 == _1209;
    assign _3763 = ~ _1212;
    assign _3760 = ~ _320;
    assign _213 = host_tx_push;
    assign _3761 = _213 & _3760;
    assign _5030 = _4704 ? _1242 : _2323;
    assign _1319 = _302 & _316;
    assign _1320 = ~ _1319;
    assign _1313 = ~ _1273;
    assign _1307 = g_bitpos + _773;
    assign _1302 = ~ _1074;
    assign g_tx_bit = _1292 & _1300;
    assign _1303 = g_tx_bit & _1302;
    assign _1304 = _1303 & g_data_left;
    assign _1305 = _1267 | _1304;
    assign _1308 = _1305 ? _1307 : g_bitpos;
    assign _1310 = _1308 == _731;
    assign _1311 = ~ _1310;
    assign _1276 = _1275 & _316;
    assign _1312 = _1276 & _1311;
    assign _1314 = _1312 & _1313;
    always @(posedge _387) begin
        if (_385)
            _1317 <= _2323;
        else
            _1317 <= _1314;
    end
    assign _1272 = g_bitpos == _2385;
    assign _1263 = g_cnt[5:0];
    assign _1264 = _1263 < _231;
    assign _1265 = ~ _1264;
    assign _1259 = g_cnt[15:6];
    assign _1261 = _1259 == _2604;
    assign _1262 = ~ _1261;
    assign _1266 = _1262 | _1265;
    assign _5018 = ~ _312;
    assign _5019 = _316 & _5018;
    assign _5020 = _5019 | _1278;
    assign _5023 = _5020 ? _2636 : _2637;
    assign _5011 = ~ _1300;
    assign _5012 = _1292 & _5011;
    assign _5013 = _819 | _5012;
    assign _5014 = _5013 | _5003;
    assign _5016 = _5014 ? _2637 : _5010;
    assign _4997 = g_run + _773;
    assign _4994 = g_run + _773;
    assign _4990 = vdd == g_last;
    assign _4988 = g_run == _731;
    assign _4989 = ~ _4988;
    assign _4991 = _4989 & _4990;
    assign _4995 = _4991 ? _4994 : _773;
    assign _4986 = _294 == _2637;
    assign _4998 = _4986 ? _4997 : _4995;
    assign _4999 = _4998 == _223;
    assign _4980 = g_run + _773;
    assign _4976 = gnd == g_last;
    assign _4974 = g_run == _731;
    assign _4975 = ~ _4974;
    assign _4977 = _4975 & _4976;
    assign _4981 = _4977 ? _4980 : _773;
    assign _4972 = _294 == _2637;
    assign _4983 = _4972 ? _731 : _4981;
    assign _4984 = _4983 == _223;
    assign _5000 = _1092 ? _4999 : _4984;
    assign _5001 = _1069 & _5000;
    assign _5002 = ~ _5001;
    assign _4968 = g_left == _3633;
    assign _4966 = g_left == _3752;
    assign _4969 = _3610 ? _4968 : _4966;
    assign _4961 = g_cnt + _5495;
    assign _4962 = _4961 == _1256;
    assign _4959 = g_cnt == _1256;
    assign _4963 = _1258 ? _4962 : _4959;
    assign _4957 = ~ _1101;
    assign _4958 = _1044 & _4957;
    assign _4964 = _4958 & _4963;
    assign _4970 = _4964 & _4969;
    assign _5003 = _4970 & _5002;
    assign _5005 = _5003 ? _2552 : _4956;
    assign _5007 = _1101 ? _3280 : _5005;
    assign _4953 = _1300 ? _4951 : _2552;
    assign _4947 = _811 & _809;
    assign _4949 = _4947 ? _2637 : g_mode;
    assign _4951 = _1280 ? _2637 : _4949;
    assign _4954 = _1292 ? _4953 : _4951;
    assign _4498 = _1300 ? _4497 : _4470;
    assign _4499 = _1292 ? _4498 : _4470;
    assign _214 = _4499;
    always @(posedge _387) begin
        if (_385)
            _4470 <= _2323;
        else
            _4470 <= _214;
    end
    assign _4511 = ~ _4497;
    assign _4509 = ~ f_lane1_out;
    assign _4510 = _4497 ? f_lane1_out : _4509;
    always @* begin
        case (_310)
        0:
            _4512 <= _4497;
        1:
            _4512 <= _4510;
        2:
            _4512 <= _4511;
        default:
            _4512 <= _4497;
        endcase
    end
    assign _4513 = _1300 ? _4512 : _2325;
    assign _4514 = _1292 ? _4513 : f_lane1_out;
    assign _4506 = ~ _1291;
    assign _4503 = _310 == _2637;
    assign _4500 = ~ _316;
    assign _4501 = _789 & _4500;
    assign _4504 = _4501 & _4503;
    assign _4505 = _4504 & _1043;
    assign _4507 = _4505 & _4506;
    assign _4515 = _4507 ? _4470 : _4514;
    assign _4517 = _1059 ? _2325 : _4515;
    assign _4519 = _1275 ? _2325 : _4517;
    assign _4521 = _784 ? _2325 : _4519;
    assign _4523 = _782 ? _2325 : _4521;
    assign _215 = _4523;
    always @(posedge _387) begin
        if (_385)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _215;
    end
    assign _1057 = _802 == f_lane1_out;
    assign _1058 = ~ _1057;
    assign _1021 = _998 == _2170;
    assign _1009 = _305[15:2];
    assign _1010 = { _3280,
                     _1009 };
    assign _1006 = _305[15:1];
    assign _1007 = { _2323,
                     _1006 };
    assign _1011 = _1007 + _1010;
    assign _1003 = _305[15:1];
    assign _1004 = { _2323,
                     _1003 };
    assign _1001 = _316 & _813;
    assign _1012 = _1001 ? _1011 : _1004;
    assign _1014 = _1012 + _5495;
    always @(posedge _387) begin
        if (_385)
            _1017 <= _2170;
        else
            _1017 <= _1014;
    end
    assign _1018 = g_ph == _1017;
    assign _992 = _305[15:2];
    assign _993 = { _3280,
                    _992 };
    assign _989 = _305[15:1];
    assign _990 = { _2323,
                    _989 };
    assign _994 = _990 + _993;
    assign _986 = _305[15:1];
    assign _987 = { _2323,
                    _986 };
    assign _984 = _316 & _813;
    assign _995 = _984 ? _994 : _987;
    always @(posedge _387) begin
        if (_385)
            _998 <= _2170;
        else
            _998 <= _995;
    end
    assign _999 = g_ph == _998;
    assign _983 = ~ _982;
    assign _1000 = _983 & _999;
    assign _975 = ~ g_hoff;
    assign _940 = _926 + _928;
    assign _942 = _940 - _611;
    assign _944 = _942 - _613;
    assign _945 = _944[19:2];
    assign _946 = { _3280,
                    _945 };
    assign _947 = _946[15:0];
    always @(posedge _387) begin
        if (_385)
            _950 <= _2170;
        else
            _950 <= _947;
    end
    assign _951 = _950 < g_ph;
    assign _952 = ~ _951;
    assign _928 = { _2575,
                    _305 };
    assign _921 = _305[15:1];
    assign _922 = { _2323,
                    _921 };
    assign _923 = { _2575,
                    _922 };
    assign _924 = _923[17:0];
    assign _926 = { _924,
                    _3280 };
    assign _929 = _926 - _928;
    assign _931 = _929 - _611;
    assign _932 = _931[19:2];
    assign _933 = { _3280,
                    _932 };
    assign _934 = _933[15:0];
    always @(posedge _387) begin
        if (_385)
            _937 <= _2170;
        else
            _937 <= _934;
    end
    assign _938 = _937 < g_ph;
    assign _953 = _938 & _952;
    assign _903 = _889 + _891;
    assign _905 = _903 - _613;
    assign _907 = _905 - _613;
    assign _908 = _907[19:2];
    assign _909 = { _3280,
                    _908 };
    assign _910 = _909[15:0];
    always @(posedge _387) begin
        if (_385)
            _913 <= _2170;
        else
            _913 <= _910;
    end
    assign _914 = _913 < g_ph;
    assign _915 = ~ _914;
    assign _891 = { _2575,
                    _305 };
    assign _884 = _305[15:1];
    assign _885 = { _2323,
                    _884 };
    assign _886 = { _2575,
                    _885 };
    assign _887 = _886[17:0];
    assign _889 = { _887,
                    _3280 };
    assign _892 = _889 - _891;
    assign _894 = _892 - _613;
    assign _895 = _894[19:2];
    assign _896 = { _3280,
                    _895 };
    assign _897 = _896[15:0];
    always @(posedge _387) begin
        if (_385)
            _900 <= _2170;
        else
            _900 <= _897;
    end
    assign _901 = _900 < g_ph;
    assign _916 = _901 & _915;
    assign _867 = _850 + _852;
    assign _869 = _867 - _538;
    assign _871 = _869 - _613;
    assign _872 = _871[19:2];
    assign _873 = { _3280,
                    _872 };
    assign _874 = _873[15:0];
    always @(posedge _387) begin
        if (_385)
            _877 <= _2170;
        else
            _877 <= _874;
    end
    assign _878 = _877 < g_ph;
    assign _879 = ~ _878;
    assign _852 = { _2575,
                    _305 };
    assign _845 = _305[15:1];
    assign _846 = { _2323,
                    _845 };
    assign _847 = { _2575,
                    _846 };
    assign _848 = _847[17:0];
    assign _850 = { _848,
                    _3280 };
    assign _853 = _850 - _852;
    assign _855 = _853 - _538;
    assign _856 = _855[19:2];
    assign _857 = { _3280,
                    _856 };
    assign _858 = _857[15:0];
    always @(posedge _387) begin
        if (_385)
            _861 <= _2170;
        else
            _861 <= _858;
    end
    assign _865 = _861 < g_ph;
    assign _880 = _865 & _879;
    assign _840 = ~ _838;
    assign _841 = g_hoff & _840;
    assign _917 = _841 ? _916 : _880;
    assign _4943 = ~ g_hoff;
    assign _833 = _495[7:7];
    assign _832 = _495[6:6];
    assign _831 = _495[5:5];
    assign _830 = _495[4:4];
    assign _829 = _495[3:3];
    assign _828 = _495[2:2];
    assign _827 = _495[1:1];
    assign _217 = pins_hn;
    always @(posedge _387) begin
        if (_385)
            _495 <= _421;
        else
            _495 <= _217;
    end
    assign _826 = _495[0:0];
    always @* begin
        case (_308)
        0:
            _834 <= _826;
        1:
            _834 <= _827;
        2:
            _834 <= _828;
        3:
            _834 <= _829;
        4:
            _834 <= _830;
        5:
            _834 <= _831;
        6:
            _834 <= _832;
        default:
            _834 <= _833;
        endcase
    end
    always @(posedge _387) begin
        if (_385)
            _837 <= _2323;
        else
            _837 <= _834;
    end
    assign _838 = _837 == _802;
    assign _4940 = _811 & _809;
    assign _4941 = _4940 & _813;
    assign _4942 = _4941 ? _838 : g_hoff;
    assign _964 = _305[15:1];
    assign _965 = { _2323,
                    _964 };
    assign _967 = _965 + _636;
    always @(posedge _387) begin
        if (_385)
            _970 <= _2170;
        else
            _970 <= _967;
    end
    assign _971 = g_ph < _970;
    assign _972 = ~ _971;
    assign _4927 = g_ph - _5495;
    assign _4924 = g_ph + _5495;
    assign _4925 = _982 ? _4924 : g_ph;
    assign _4928 = _976 ? _4927 : _4925;
    assign _4930 = _816 ? _2170 : _4928;
    assign _4932 = _4930 + _5495;
    assign _4555 = _4551 == _2127;
    assign _4547 = { gnd,
                     _305 };
    always @(posedge _387) begin
        if (_385)
            _4550 <= _2127;
        else
            _4550 <= _4547;
    end
    assign _4541 = { gnd,
                     _305 };
    assign _4543 = _4541 - _4374;
    always @(posedge _387) begin
        if (_385)
            _4546 <= _2127;
        else
            _4546 <= _4543;
    end
    assign _219 = host_lane1_div_frac;
    assign _4559 = { gnd,
                     _219 };
    assign _4561 = _4560[7:0];
    assign _4562 = _4557 ? _4561 : _4532;
    assign _4563 = _4529 ? _4562 : _4532;
    assign _4565 = _784 ? _421 : _4563;
    assign _220 = _4565;
    always @(posedge _387) begin
        if (_385)
            _4532 <= _421;
        else
            _4532 <= _220;
    end
    assign _4558 = { gnd,
                     _4532 };
    assign _4560 = _4558 + _4559;
    assign _4566 = _4560[8:8];
    assign _4567 = _4557 ? _4566 : g_extra_0;
    assign _4568 = _4529 ? _4567 : g_extra_0;
    assign _4570 = _784 ? _2323 : _4568;
    assign _221 = _4570;
    always @(posedge _387) begin
        if (_385)
            g_extra_0 <= _2323;
        else
            g_extra_0 <= _221;
    end
    assign _4551 = g_extra_0 ? _4550 : _4546;
    assign _4537 = { gnd,
                     g_ph };
    assign _4552 = _4537 == _4551;
    assign _4535 = ~ _982;
    assign _4534 = ~ _976;
    assign _4536 = _4534 & _4535;
    assign _4553 = _4536 & _4552;
    assign _4556 = _816 ? _4555 : _4553;
    assign _4533 = ~ _312;
    assign _4557 = _4533 & _4556;
    assign _4934 = _4557 ? _2170 : _4932;
    assign _4528 = ~ _312;
    assign _4921 = ~ _2469;
    assign _4914 = _4271 ? _2325 : _4266;
    assign _2314 = ~ _2313;
    assign _2307 = g_bitpos == _731;
    assign _223 = host_lane1_stuff_len;
    assign _4903 = g_run + _773;
    assign _4904 = _1092 ? _4903 : _731;
    assign _4899 = g_run + _773;
    assign _4895 = _1092 == g_last;
    assign _4893 = g_run == _731;
    assign _4894 = ~ _4893;
    assign _4896 = _4894 & _4895;
    assign _4900 = _4896 ? _4899 : _773;
    assign _4891 = _294 == _2637;
    assign _4905 = _4891 ? _4904 : _4900;
    assign _4906 = _1101 ? _4889 : _4905;
    assign _4885 = g_run + _773;
    assign _4886 = _4497 ? _4885 : _731;
    assign _4881 = g_run + _773;
    assign _4877 = _4497 == g_last;
    assign _4875 = g_run == _731;
    assign _4876 = ~ _4875;
    assign _4878 = _4876 & _4877;
    assign _4882 = _4878 ? _4881 : _773;
    assign _4873 = _294 == _2637;
    assign _4887 = _4873 ? _4886 : _4882;
    assign _4586 = _4585 ? _4583 : g_lim_0;
    assign _4587 = g_len_cap_0 ? _4586 : g_lim_0;
    assign _224 = _4587;
    always @(posedge _387) begin
        if (_385)
            g_lim_0 <= _421;
        else
            g_lim_0 <= _224;
    end
    assign _1255 = { _421,
                     g_lim_0 };
    assign _226 = host_lane1_frame_bits;
    assign _3588 = g_sr_0[14:0];
    assign _3589 = { _3588,
                     _1092 };
    assign _4588 = _1243 ? _3589 : g_sr_0;
    assign _4589 = _1101 ? g_sr_0 : _4588;
    assign _4590 = _1044 ? _4589 : g_sr_0;
    assign _4592 = _784 ? _2170 : _4590;
    assign _227 = _4592;
    always @(posedge _387) begin
        if (_385)
            g_sr_0 <= _2170;
        else
            g_sr_0 <= _227;
    end
    assign _4578 = g_sr_0[3:0];
    assign _229 = host_lane1_len_max;
    assign _4579 = _229 < _4578;
    assign _4580 = _4579 ? _229 : _4578;
    assign _4582 = { _2323,
                     _4580,
                     _731 };
    assign _231 = host_lane1_skip;
    assign _4576 = { _3280,
                     _231 };
    assign _4583 = _4576 + _4582;
    assign _4584 = { _421,
                     _4583 };
    assign _4585 = _4584 < _226;
    assign _4613 = _4585 ? _2325 : g_len_known_0;
    assign _4599 = g_cnt[5:0];
    assign _4600 = _4599 == _278;
    assign _4595 = g_cnt[15:6];
    assign _4597 = _4595 == _2604;
    assign _4593 = ~ _280;
    assign _233 = host_lane1_len_en;
    assign _4594 = _233 & _4593;
    assign _4598 = _4594 & _4597;
    assign _4601 = _4598 & _4600;
    assign _4603 = _4601 ? _2325 : g_len_cap_0;
    assign _4604 = _1258 ? _4603 : g_len_cap_0;
    assign _4605 = _1243 ? _4604 : g_len_cap_0;
    assign _4606 = _1101 ? g_len_cap_0 : _4605;
    assign _4607 = _1044 ? _4606 : g_len_cap_0;
    assign _4609 = g_len_cap_0 ? _2323 : _4607;
    assign _4611 = _784 ? _2323 : _4609;
    assign _234 = _4611;
    always @(posedge _387) begin
        if (_385)
            g_len_cap_0 <= _2323;
        else
            g_len_cap_0 <= _234;
    end
    assign _4614 = g_len_cap_0 ? _4613 : g_len_known_0;
    assign _4616 = _784 ? _2323 : _4614;
    assign _235 = _4616;
    always @(posedge _387) begin
        if (_385)
            g_len_known_0 <= _2323;
        else
            g_len_known_0 <= _235;
    end
    assign _1256 = g_len_known_0 ? _1255 : _226;
    assign _4865 = g_cnt + _5495;
    assign _4866 = _1258 ? _4865 : _4863;
    assign _4867 = _1243 ? _4866 : _4863;
    assign _4840 = _1101 ? _4839 : _1092;
    assign _4494 = _4486[7:7];
    assign _4493 = _4486[6:6];
    assign _4492 = _4486[5:5];
    assign _4491 = _4486[4:4];
    assign _4490 = _4486[3:3];
    assign _4489 = _4486[2:2];
    assign _4488 = _4486[1:1];
    assign _4484 = _4476[7:7];
    assign _4483 = _4476[6:6];
    assign _4482 = _4476[5:5];
    assign _4481 = _4476[4:4];
    assign _4480 = _4476[3:3];
    assign _4479 = _4476[2:2];
    assign _4478 = _4476[1:1];
    assign _441 = _379[127:120];
    assign _440 = _379[119:112];
    assign _439 = _379[111:104];
    assign _438 = _379[103:96];
    assign _437 = _379[95:88];
    assign _436 = _379[87:80];
    assign _435 = _379[79:72];
    assign _434 = _379[71:64];
    assign _433 = _379[63:56];
    assign _432 = _379[55:48];
    assign _431 = _379[47:40];
    assign _430 = _379[39:32];
    assign _429 = _379[31:24];
    assign _428 = _379[23:16];
    assign _427 = _379[15:8];
    assign _426 = _379[7:0];
    assign _4630 = _4629[3:0];
    assign _236 = _4630;
    always @(posedge _387) begin
        if (_385)
            _425 <= _2575;
        else
            _425 <= _236;
    end
    always @* begin
        case (_425)
        0:
            _442 <= _426;
        1:
            _442 <= _427;
        2:
            _442 <= _428;
        3:
            _442 <= _429;
        4:
            _442 <= _430;
        5:
            _442 <= _431;
        6:
            _442 <= _432;
        7:
            _442 <= _433;
        8:
            _442 <= _434;
        9:
            _442 <= _435;
        10:
            _442 <= _436;
        11:
            _442 <= _437;
        12:
            _442 <= _438;
        13:
            _442 <= _439;
        14:
            _442 <= _440;
        default:
            _442 <= _441;
        endcase
    end
    assign _4275 = _302 & _316;
    assign _4276 = _4275 & f_pkt_wv1;
    assign _2467 = f_pkt_addr1 < _2377;
    assign _2468 = ~ _2467;
    assign _2462 = { gnd,
                     _412 };
    assign _238 = host_pkt1_start;
    assign _2461 = { gnd,
                     _238 };
    assign f_pkt_addr1 = _2461 + _2462;
    assign _2464 = f_pkt_addr1[12:12];
    assign _2465 = ~ _2464;
    assign _240 = host_pkt1_len;
    assign _4643 = 12'b000000000001;
    assign _4644 = _412 + _4643;
    assign _4641 = _412 + _4643;
    assign _4639 = f_pkt_g1 & f_pkt_tx_req1;
    assign _4642 = _4639 ? _4641 : _412;
    assign _2456 = _2454 == _2636;
    assign f_pkt_wr1 = f_rmw_go & _2456;
    assign _4632 = f_pkt_wr1 ? _2323 : f_pkt_wv1;
    assign _4634 = f_pkt_acc1 ? _2325 : _4632;
    assign _4636 = f_spec_we ? _2323 : _4634;
    assign _241 = _4636;
    always @(posedge _387) begin
        if (_385)
            f_pkt_wv1 <= _2323;
        else
            f_pkt_wv1 <= _241;
    end
    assign _2438 = ~ f_pkt_wv1;
    assign _2458 = _2438 | f_pkt_wr1;
    assign _2433 = _302 & _316;
    assign f_pkt_push1 = _1318 & _2433;
    assign _2459 = f_pkt_push1 & _2458;
    assign f_pkt_acc1 = _2459 & _2469;
    assign _4645 = f_pkt_acc1 ? _4644 : _4642;
    assign _4647 = _4638 ? _2652 : _4645;
    assign _242 = _4647;
    always @(posedge _387) begin
        if (_385)
            _412 <= _2652;
        else
            _412 <= _242;
    end
    assign _2460 = _412 < _240;
    assign _2466 = _2460 & _2465;
    assign _2469 = _2466 & _2468;
    assign _4272 = ~ _4271;
    assign _4267 = ~ _4266;
    assign _2335 = _811 | _789;
    assign _4655 = _4638 ? _2325 : _4261;
    assign _4657 = _4653 ? _2323 : _4655;
    assign _243 = _4657;
    always @(posedge _387) begin
        if (_385)
            _4261 <= _2323;
        else
            _4261 <= _243;
    end
    assign _4257 = ~ _316;
    assign _4258 = _302 & _4257;
    assign _4262 = _4258 & _4261;
    assign _4263 = _4262 & _2335;
    assign _4268 = _4263 & _4267;
    assign _4273 = _4268 & _4272;
    assign f_pkt_tx_req1 = _4273 & _2469;
    assign _4620 = f_pkt_tx_req1 | _4276;
    assign _4681 = f_pkt_wr0 ? _2323 : f_pkt_wv0;
    assign _407 = 7'b1000000;
    assign _4661 = _407 < _245;
    assign _245 = host_spec_locs;
    assign _4659 = _245 == _2632;
    assign _4662 = _4659 | _4661;
    assign _4664 = _4662 ? _407 : _245;
    assign _4665 = f_spec_we ? _4664 : _409;
    assign _246 = _4665;
    always @(posedge _387) begin
        if (_385)
            _409 <= _407;
        else
            _409 <= _246;
    end
    assign _2377 = { _409,
                     _3752 };
    assign _2491 = f_pkt_addr0 < _2377;
    assign _2492 = ~ _2491;
    assign _2486 = { gnd,
                     _415 };
    assign _248 = host_pkt0_start;
    assign _2485 = { gnd,
                     _248 };
    assign f_pkt_addr0 = _2485 + _2486;
    assign _2488 = f_pkt_addr0[12:12];
    assign _2489 = ~ _2488;
    assign _250 = host_pkt0_len;
    assign _4671 = _415 + _4643;
    assign _4668 = _415 + _4643;
    assign _4666 = f_pkt_g0 & f_pkt_tx_req0;
    assign _4669 = _4666 ? _4668 : _415;
    assign _4672 = f_pkt_acc0 ? _4671 : _4669;
    assign _4674 = _4456 ? _2652 : _4672;
    assign _251 = _4674;
    always @(posedge _387) begin
        if (_385)
            _415 <= _2652;
        else
            _415 <= _251;
    end
    assign _2484 = _415 < _250;
    assign _2490 = _2484 & _2489;
    assign _2493 = _2490 & _2492;
    assign _4677 = f_pkt_g1 ? _2636 : _2637;
    assign _4679 = f_pkt_g0 ? _3280 : _4677;
    assign _252 = _4679;
    always @(posedge _387) begin
        if (_385)
            _2454 <= _3280;
        else
            _2454 <= _252;
    end
    assign _2480 = _2454 == _3280;
    assign f_pkt_wr0 = f_rmw_go & _2480;
    assign _2478 = ~ f_pkt_wv0;
    assign _2482 = _2478 | f_pkt_wr0;
    assign _2473 = _373 & _371;
    assign f_pkt_push0 = _1205 & _2473;
    assign _2483 = f_pkt_push0 & _2482;
    assign f_pkt_acc0 = _2483 & _2493;
    assign _4683 = f_pkt_acc0 ? _2325 : _4681;
    assign _4685 = f_spec_we ? _2323 : _4683;
    assign _253 = _4685;
    always @(posedge _387) begin
        if (_385)
            f_pkt_wv0 <= _2323;
        else
            f_pkt_wv0 <= _253;
    end
    assign _4252 = _373 & _371;
    assign _4253 = _4252 & f_pkt_wv0;
    assign _4617 = f_pkt_tx_req0 | _4253;
    assign _4618 = ~ _4617;
    assign _4619 = _4233 & _4618;
    assign f_pkt_g1 = _4619 & _4620;
    assign _4686 = f_pkt_g1 & f_pkt_tx_req1;
    assign _4688 = _4638 ? _2323 : _4686;
    assign _4690 = _4653 ? _2323 : _4688;
    assign _254 = _4690;
    always @(posedge _387) begin
        if (_385)
            _4271 <= _2323;
        else
            _4271 <= _254;
    end
    assign _4694 = _4271 ? _442 : _4693;
    assign _255 = _4694;
    always @(posedge _387) begin
        if (_385)
            _4693 <= _421;
        else
            _4693 <= _255;
    end
    assign _256 = _4693;
    assign _3955 = _3767 == _3272;
    assign _3956 = _3764 & _3955;
    always @(posedge _387) begin
        if (_385)
            _3957 <= _421;
        else
            if (_3956)
                _3957 <= _3757;
    end
    assign _3949 = _3767 == _3266;
    assign _3950 = _3764 & _3949;
    always @(posedge _387) begin
        if (_385)
            _3951 <= _421;
        else
            if (_3950)
                _3951 <= _3757;
    end
    assign _3943 = _3767 == _3260;
    assign _3944 = _3764 & _3943;
    always @(posedge _387) begin
        if (_385)
            _3945 <= _421;
        else
            if (_3944)
                _3945 <= _3757;
    end
    assign _3937 = _3767 == _3254;
    assign _3938 = _3764 & _3937;
    always @(posedge _387) begin
        if (_385)
            _3939 <= _421;
        else
            if (_3938)
                _3939 <= _3757;
    end
    assign _3931 = _3767 == _3248;
    assign _3932 = _3764 & _3931;
    always @(posedge _387) begin
        if (_385)
            _3933 <= _421;
        else
            if (_3932)
                _3933 <= _3757;
    end
    assign _3925 = _3767 == _3242;
    assign _3926 = _3764 & _3925;
    always @(posedge _387) begin
        if (_385)
            _3927 <= _421;
        else
            if (_3926)
                _3927 <= _3757;
    end
    assign _3919 = _3767 == _3236;
    assign _3920 = _3764 & _3919;
    always @(posedge _387) begin
        if (_385)
            _3921 <= _421;
        else
            if (_3920)
                _3921 <= _3757;
    end
    assign _3913 = _3767 == _3230;
    assign _3914 = _3764 & _3913;
    always @(posedge _387) begin
        if (_385)
            _3915 <= _421;
        else
            if (_3914)
                _3915 <= _3757;
    end
    assign _3907 = _3767 == _3224;
    assign _3908 = _3764 & _3907;
    always @(posedge _387) begin
        if (_385)
            _3909 <= _421;
        else
            if (_3908)
                _3909 <= _3757;
    end
    assign _3901 = _3767 == _3218;
    assign _3902 = _3764 & _3901;
    always @(posedge _387) begin
        if (_385)
            _3903 <= _421;
        else
            if (_3902)
                _3903 <= _3757;
    end
    assign _3895 = _3767 == _3212;
    assign _3896 = _3764 & _3895;
    always @(posedge _387) begin
        if (_385)
            _3897 <= _421;
        else
            if (_3896)
                _3897 <= _3757;
    end
    assign _3889 = _3767 == _3206;
    assign _3890 = _3764 & _3889;
    always @(posedge _387) begin
        if (_385)
            _3891 <= _421;
        else
            if (_3890)
                _3891 <= _3757;
    end
    assign _3883 = _3767 == _3200;
    assign _3884 = _3764 & _3883;
    always @(posedge _387) begin
        if (_385)
            _3885 <= _421;
        else
            if (_3884)
                _3885 <= _3757;
    end
    assign _3877 = _3767 == _3194;
    assign _3878 = _3764 & _3877;
    always @(posedge _387) begin
        if (_385)
            _3879 <= _421;
        else
            if (_3878)
                _3879 <= _3757;
    end
    assign _3871 = _3767 == _3188;
    assign _3872 = _3764 & _3871;
    always @(posedge _387) begin
        if (_385)
            _3873 <= _421;
        else
            if (_3872)
                _3873 <= _3757;
    end
    assign _3865 = _3767 == _3182;
    assign _3866 = _3764 & _3865;
    always @(posedge _387) begin
        if (_385)
            _3867 <= _421;
        else
            if (_3866)
                _3867 <= _3757;
    end
    assign _3859 = _3767 == _3176;
    assign _3860 = _3764 & _3859;
    always @(posedge _387) begin
        if (_385)
            _3861 <= _421;
        else
            if (_3860)
                _3861 <= _3757;
    end
    assign _3853 = _3767 == _3170;
    assign _3854 = _3764 & _3853;
    always @(posedge _387) begin
        if (_385)
            _3855 <= _421;
        else
            if (_3854)
                _3855 <= _3757;
    end
    assign _3847 = _3767 == _3164;
    assign _3848 = _3764 & _3847;
    always @(posedge _387) begin
        if (_385)
            _3849 <= _421;
        else
            if (_3848)
                _3849 <= _3757;
    end
    assign _3841 = _3767 == _3158;
    assign _3842 = _3764 & _3841;
    always @(posedge _387) begin
        if (_385)
            _3843 <= _421;
        else
            if (_3842)
                _3843 <= _3757;
    end
    assign _3835 = _3767 == _3152;
    assign _3836 = _3764 & _3835;
    always @(posedge _387) begin
        if (_385)
            _3837 <= _421;
        else
            if (_3836)
                _3837 <= _3757;
    end
    assign _3829 = _3767 == _3146;
    assign _3830 = _3764 & _3829;
    always @(posedge _387) begin
        if (_385)
            _3831 <= _421;
        else
            if (_3830)
                _3831 <= _3757;
    end
    assign _3823 = _3767 == _3140;
    assign _3824 = _3764 & _3823;
    always @(posedge _387) begin
        if (_385)
            _3825 <= _421;
        else
            if (_3824)
                _3825 <= _3757;
    end
    assign _3817 = _3767 == _3134;
    assign _3818 = _3764 & _3817;
    always @(posedge _387) begin
        if (_385)
            _3819 <= _421;
        else
            if (_3818)
                _3819 <= _3757;
    end
    assign _3811 = _3767 == _3128;
    assign _3812 = _3764 & _3811;
    always @(posedge _387) begin
        if (_385)
            _3813 <= _421;
        else
            if (_3812)
                _3813 <= _3757;
    end
    assign _3805 = _3767 == _3122;
    assign _3806 = _3764 & _3805;
    always @(posedge _387) begin
        if (_385)
            _3807 <= _421;
        else
            if (_3806)
                _3807 <= _3757;
    end
    assign _3799 = _3767 == _3116;
    assign _3800 = _3764 & _3799;
    always @(posedge _387) begin
        if (_385)
            _3801 <= _421;
        else
            if (_3800)
                _3801 <= _3757;
    end
    assign _3793 = _3767 == _3110;
    assign _3794 = _3764 & _3793;
    always @(posedge _387) begin
        if (_385)
            _3795 <= _421;
        else
            if (_3794)
                _3795 <= _3757;
    end
    assign _3787 = _3767 == _3104;
    assign _3788 = _3764 & _3787;
    always @(posedge _387) begin
        if (_385)
            _3789 <= _421;
        else
            if (_3788)
                _3789 <= _3757;
    end
    assign _3781 = _3767 == _3098;
    assign _3782 = _3764 & _3781;
    always @(posedge _387) begin
        if (_385)
            _3783 <= _421;
        else
            if (_3782)
                _3783 <= _3757;
    end
    assign _3775 = _3767 == _2565;
    assign _3776 = _3764 & _3775;
    always @(posedge _387) begin
        if (_385)
            _3777 <= _421;
        else
            if (_3776)
                _3777 <= _3757;
    end
    assign _4696 = _3767 + _2565;
    assign _4697 = _3764 ? _4696 : _3767;
    assign _257 = _4697;
    always @(posedge _387) begin
        if (_385)
            _3767 <= _2563;
        else
            _3767 <= _257;
    end
    assign _3769 = _3767 == _2563;
    assign _3770 = _3764 & _3769;
    assign f_pkt_pd0 = _1160 ? _4185 : g_byte_0;
    assign _4704 = _1242 & _1321;
    assign _4705 = _4704 ? f_pkt_pd1 : _4702;
    assign _4703 = _4699 ? f_pkt_pd1 : _4702;
    assign _4706 = _1325 ? _4705 : _4703;
    assign _258 = _4706;
    always @(posedge _387) begin
        if (_385)
            _4702 <= _421;
        else
            _4702 <= _258;
    end
    assign f_pkt_pd1 = _1273 ? _4172 : g_byte;
    assign _4742 = _1242 ? _4702 : f_pkt_pd1;
    assign _4714 = _4713 ? _1668 : _4711;
    assign _4712 = _4708 ? _1668 : _4711;
    assign _4715 = _2215 ? _4714 : _4712;
    assign _259 = _4715;
    always @(posedge _387) begin
        if (_385)
            _4711 <= _421;
        else
            _4711 <= _259;
    end
    assign _4732 = _1668[6:0];
    assign _4733 = { _4732,
                     _4729 };
    assign _4730 = _1668[7:1];
    assign _4728 = _1388[7:7];
    assign _4727 = _1388[6:6];
    assign _4726 = _1388[5:5];
    assign _4725 = _1388[4:4];
    assign _4724 = _1388[3:3];
    assign _4723 = _1388[2:2];
    assign _4722 = _1388[1:1];
    assign _4721 = _1388[0:0];
    assign _4719 = _1754[102:100];
    assign _4718 = _1748[102:100];
    assign _4717 = _1742[102:100];
    assign _4716 = _1384[102:100];
    always @* begin
        case (f_winner)
        0:
            _4720 <= _4716;
        1:
            _4720 <= _4717;
        2:
            _4720 <= _4718;
        default:
            _4720 <= _4719;
        endcase
    end
    always @* begin
        case (_4720)
        0:
            _4729 <= _4721;
        1:
            _4729 <= _4722;
        2:
            _4729 <= _4723;
        3:
            _4729 <= _4724;
        4:
            _4729 <= _4725;
        5:
            _4729 <= _4726;
        6:
            _4729 <= _4727;
        default:
            _4729 <= _4728;
        endcase
    end
    assign _4731 = { _4729,
                     _4730 };
    always @* begin
        case (_2202)
        0:
            _4734 <= _1668;
        1:
            _4734 <= _4731;
        2:
            _4734 <= _4733;
        default:
            _4734 <= _1668;
        endcase
    end
    assign _4735 = _2188 ? _4734 : _1668;
    assign _260 = _4735;
    always @(posedge _387) begin
        if (_385)
            _1668 <= _421;
        else
            _1668 <= _260;
    end
    assign _4713 = _1357 & f_eng_push;
    assign _4739 = _4713 ? _1357 : _2323;
    assign _4707 = ~ _1357;
    assign _4708 = _4707 & f_eng_push;
    assign _4737 = _4708 ? _2325 : _1357;
    assign _2199 = _1754[97:96];
    assign _2198 = _1748[97:96];
    assign _2197 = _1742[97:96];
    assign _2196 = _1384[97:96];
    always @* begin
        case (f_winner)
        0:
            _2200 <= _2196;
        1:
            _2200 <= _2197;
        2:
            _2200 <= _2198;
        default:
            _2200 <= _2199;
        endcase
    end
    assign _2202 = _1368 ? _3280 : _2200;
    assign _2204 = _2202 == _2552;
    assign _2205 = _2188 & _2204;
    always @(posedge _387) begin
        if (_385)
            f_eng_push <= _2323;
        else
            f_eng_push <= _2205;
    end
    assign _2214 = _1357 | f_eng_push;
    assign _2211 = _1242 | _1321;
    assign _2212 = ~ _2211;
    assign _2210 = ~ _1208;
    assign _2213 = _2210 & _2212;
    assign _2215 = _2213 & _2214;
    assign _4740 = _2215 ? _4739 : _4737;
    assign _261 = _4740;
    always @(posedge _387) begin
        if (_385)
            _1357 <= _2323;
        else
            _1357 <= _261;
    end
    assign _4741 = _1357 ? _4711 : _1668;
    assign _4743 = _1325 ? _4742 : _4741;
    assign _4744 = _1208 ? f_pkt_pd0 : _4743;
    assign _262 = _4744;
    assign _263 = _262;
    assign _265 = host_tx_data;
    assign _3757 = _321 ? _263 : _265;
    always @(posedge _387) begin
        if (_385)
            _3771 <= _421;
        else
            if (_3770)
                _3771 <= _3757;
    end
    assign _4750 = _3756 + _2565;
    assign _4747 = ~ _1671;
    assign _2316 = ~ _316;
    assign _2317 = _302 & _2316;
    assign _2318 = ~ _2317;
    assign _2319 = _2315 & _2318;
    assign _2300 = ~ _371;
    assign _2301 = _373 & _2300;
    assign _2302 = ~ _2301;
    assign _2303 = _2299 & _2302;
    assign _2320 = _2303 | _2319;
    assign _2285 = _2281 == _2637;
    assign _2280 = _1737[28:27];
    assign _2278 = _1754[95:94];
    assign _2277 = _1748[95:94];
    assign _2276 = _1742[95:94];
    assign _2275 = _1384[95:94];
    always @* begin
        case (f_winner)
        0:
            _2279 <= _2275;
        1:
            _2279 <= _2276;
        2:
            _2279 <= _2277;
        default:
            _2279 <= _2278;
        endcase
    end
    assign _2281 = _1368 ? _2280 : _2279;
    assign _2283 = _2281 == _2636;
    assign _2286 = _2283 | _2285;
    assign _4745 = _2188 & _2286;
    assign _4746 = _4745 | _2320;
    assign _266 = _4746;
    assign _4748 = _266 & _4747;
    assign _4751 = _4748 ? _4750 : _3756;
    assign _267 = _4751;
    always @(posedge _387) begin
        if (_385)
            _3756 <= _2563;
        else
            _3756 <= _267;
    end
    always @* begin
        case (_3756)
        0:
            _3958 <= _3771;
        1:
            _3958 <= _3777;
        2:
            _3958 <= _3783;
        3:
            _3958 <= _3789;
        4:
            _3958 <= _3795;
        5:
            _3958 <= _3801;
        6:
            _3958 <= _3807;
        7:
            _3958 <= _3813;
        8:
            _3958 <= _3819;
        9:
            _3958 <= _3825;
        10:
            _3958 <= _3831;
        11:
            _3958 <= _3837;
        12:
            _3958 <= _3843;
        13:
            _3958 <= _3849;
        14:
            _3958 <= _3855;
        15:
            _3958 <= _3861;
        16:
            _3958 <= _3867;
        17:
            _3958 <= _3873;
        18:
            _3958 <= _3879;
        19:
            _3958 <= _3885;
        20:
            _3958 <= _3891;
        21:
            _3958 <= _3897;
        22:
            _3958 <= _3903;
        23:
            _3958 <= _3909;
        24:
            _3958 <= _3915;
        25:
            _3958 <= _3921;
        26:
            _3958 <= _3927;
        27:
            _3958 <= _3933;
        28:
            _3958 <= _3939;
        29:
            _3958 <= _3945;
        30:
            _3958 <= _3951;
        default:
            _3958 <= _3957;
        endcase
    end
    assign _4471 = ~ _316;
    assign _4472 = _302 & _4471;
    assign _4473 = _4472 ? _256 : _3958;
    assign _268 = _4266;
    assign _2312 = ~ _268;
    assign _2310 = ~ _316;
    assign _2311 = _302 & _2310;
    assign _2313 = _2311 ? _2312 : _1671;
    assign _4475 = _2313 ? _1231 : _4473;
    assign _4170 = g_byte[7:1];
    assign _4171 = { _1092,
                     _4170 };
    assign _4168 = g_byte[6:0];
    assign _4169 = { _4168,
                     _1092 };
    assign _4172 = _271 ? _4171 : _4169;
    assign _4756 = _1267 ? _4172 : _4755;
    assign _4757 = _1258 ? _4756 : _4755;
    assign _4758 = _1243 ? _4757 : _4755;
    assign _4759 = _1101 ? _4755 : _4758;
    assign _4752 = g_data_left ? _4476 : g_byte;
    assign _4753 = _1074 ? g_byte : _4752;
    assign _4754 = _1300 ? _4753 : g_byte;
    assign _4755 = _1292 ? _4754 : g_byte;
    assign _4760 = _1044 ? _4759 : _4755;
    assign _269 = _4760;
    always @(posedge _387) begin
        if (_385)
            g_byte <= _421;
        else
            g_byte <= _269;
    end
    assign _4476 = _2308 ? _4475 : g_byte;
    assign _4477 = _4476[0:0];
    assign _4485 = { _4477,
                     _4478,
                     _4479,
                     _4480,
                     _4481,
                     _4482,
                     _4483,
                     _4484 };
    assign _271 = host_lane1_lsb_first;
    assign _4486 = _271 ? _4476 : _4485;
    assign _4487 = _4486[0:0];
    assign _4768 = g_bitpos + _773;
    assign _4769 = _1267 ? _4768 : _4766;
    assign _4770 = _1258 ? _4769 : _4766;
    assign _4771 = _1243 ? _4770 : _4766;
    assign _4772 = _1101 ? _4766 : _4771;
    assign _4762 = g_bitpos + _773;
    assign _4763 = g_data_left ? _4762 : g_bitpos;
    assign _4764 = _1074 ? g_bitpos : _4763;
    assign _4765 = _1300 ? _4764 : g_bitpos;
    assign _4766 = _1292 ? _4765 : g_bitpos;
    assign _4773 = _1044 ? _4772 : _4766;
    assign _4775 = _784 ? _731 : _4773;
    assign _272 = _4775;
    always @(posedge _387) begin
        if (_385)
            g_bitpos <= _731;
        else
            g_bitpos <= _272;
    end
    always @* begin
        case (g_bitpos)
        0:
            _4495 <= _4487;
        1:
            _4495 <= _4488;
        2:
            _4495 <= _4489;
        3:
            _4495 <= _4490;
        4:
            _4495 <= _4491;
        5:
            _4495 <= _4492;
        6:
            _4495 <= _4493;
        default:
            _4495 <= _4494;
        endcase
    end
    assign _274 = host_lane1_crc_inv;
    assign _276 = host_lane1_init;
    assign _4828 = g_crc[30:0];
    assign _4830 = { _4828,
                     _2323 };
    assign _4821 = g_crc[31:31];
    assign _4822 = _1092 ^ _4821;
    assign _4824 = _4822 ? _285 : _2680;
    assign _4818 = g_crc[30:0];
    assign _4820 = { _4818,
                     _2323 };
    assign _4825 = _4820 ^ _4824;
    assign _278 = host_lane1_len_pos;
    assign _4814 = g_cnt[5:0];
    assign _4815 = _4814 < _278;
    assign _4816 = ~ _4815;
    assign _4809 = g_cnt[15:6];
    assign _4811 = _4809 == _2604;
    assign _4812 = ~ _4811;
    assign _280 = host_lane1_crc_resid;
    assign _4808 = ~ _280;
    assign _4813 = _4808 | _4812;
    assign _4817 = _4813 | _4816;
    assign _4826 = _4817 ? _4825 : _4807;
    assign _4827 = _1258 ? _4826 : _4807;
    assign _282 = host_lane1_crc_width;
    assign _4785 = g_left - _3633;
    assign _4786 = _3610 ? _4785 : _4783;
    assign _4787 = _1243 ? _4786 : _4783;
    assign _4788 = _1101 ? _4783 : _4787;
    assign _4779 = g_left - _3633;
    assign _4780 = g_data_left ? g_left : _4779;
    assign _4781 = _1074 ? g_left : _4780;
    assign _4782 = _1300 ? _4781 : g_left;
    assign _4783 = _1292 ? _4782 : g_left;
    assign _4789 = _1044 ? _4788 : _4783;
    assign _4790 = _4777 ? _282 : _4789;
    assign _4792 = _784 ? _3752 : _4790;
    assign _283 = _4792;
    always @(posedge _387) begin
        if (_385)
            g_left <= _3752;
        else
            g_left <= _283;
    end
    assign _1298 = g_left == _3752;
    assign _1299 = ~ _1298;
    assign _3608 = ~ g_data_left;
    assign _3607 = _1044 & _1243;
    assign _3609 = _3607 & _3608;
    assign _3610 = _3609 & _1299;
    assign _4831 = _3610 ? _4830 : _4827;
    assign _1243 = ~ _1074;
    assign _4832 = _1243 ? _4831 : _4807;
    assign _4833 = _1101 ? _4807 : _4832;
    assign _285 = host_lane1_poly;
    assign _4799 = g_crc[31:31];
    assign _4800 = _4497 ^ _4799;
    assign _4802 = _4800 ? _285 : _2680;
    assign _4796 = g_crc[30:0];
    assign _4798 = { _4796,
                     _2323 };
    assign _4803 = _4798 ^ _4802;
    assign _4793 = g_crc[30:0];
    assign _4795 = { _4793,
                     _2323 };
    assign _4804 = g_data_left ? _4803 : _4795;
    assign _4805 = _1074 ? g_crc : _4804;
    assign _4806 = _1300 ? _4805 : g_crc;
    assign _4807 = _1292 ? _4806 : g_crc;
    assign _4834 = _1044 ? _4833 : _4807;
    assign _4835 = _784 ? _276 : _4834;
    assign _4837 = _782 ? _2680 : _4835;
    assign _286 = _4837;
    always @(posedge _387) begin
        if (_385)
            g_crc <= _2680;
        else
            g_crc <= _286;
    end
    assign _3614 = g_crc[31:31];
    assign _3615 = _3614 ^ _274;
    assign _4496 = g_data_left ? _4495 : _3615;
    assign _4497 = _1074 ? _1098 : _4496;
    assign _4838 = _1300 ? _4497 : g_last;
    assign _4839 = _1292 ? _4838 : g_last;
    assign _4841 = _1044 ? _4840 : _4839;
    assign _4843 = _784 ? _2325 : _4841;
    assign _287 = _4843;
    always @(posedge _387) begin
        if (_385)
            g_last <= vdd;
        else
            g_last <= _287;
    end
    assign _1097 = ~ g_last;
    assign _1094 = _294 == _2636;
    assign _1098 = _1094 ? _1097 : gnd;
    assign _4845 = _310 == _2636;
    assign _4846 = _4845 ? _802 : g_prev;
    assign _4847 = _1044 ? _4846 : g_prev;
    assign _4849 = _784 ? _2325 : _4847;
    assign _288 = _4849;
    always @(posedge _387) begin
        if (_385)
            g_prev <= vdd;
        else
            g_prev <= _288;
    end
    assign _1091 = _802 == g_prev;
    assign _4850 = _955 ? _802 : _1087;
    assign _4851 = _1044 ? _1087 : _4850;
    assign _289 = _4851;
    always @(posedge _387) begin
        if (_385)
            _1087 <= _2323;
        else
            _1087 <= _289;
    end
    assign _1083 = ~ _955;
    assign _4853 = _955 ? _2325 : _1081;
    assign _4855 = _1044 ? _2323 : _4853;
    assign _4857 = _784 ? _2323 : _4855;
    assign _290 = _4857;
    always @(posedge _387) begin
        if (_385)
            _1081 <= _2323;
        else
            _1081 <= _290;
    end
    assign _1077 = ~ _312;
    assign _1078 = _813 & _1077;
    assign _1082 = _1078 & _1081;
    assign _1084 = _1082 & _1083;
    assign _1088 = _1084 ? _1087 : _802;
    assign _1076 = _310 == _2636;
    assign _1092 = _1076 ? _1091 : _1088;
    assign _1099 = _1092 == _1098;
    assign _1100 = ~ _1099;
    assign _1101 = _1074 & _1100;
    assign _4868 = _1101 ? _4863 : _4867;
    assign _4859 = g_cnt + _5495;
    assign _4860 = g_data_left ? _4859 : g_cnt;
    assign _4861 = _1074 ? g_cnt : _4860;
    assign _4862 = _1300 ? _4861 : g_cnt;
    assign _4863 = _1292 ? _4862 : g_cnt;
    assign _4869 = _1044 ? _4868 : _4863;
    assign _4871 = _784 ? _2170 : _4869;
    assign _291 = _4871;
    always @(posedge _387) begin
        if (_385)
            g_cnt <= _2170;
        else
            g_cnt <= _291;
    end
    assign g_data_left = g_cnt < _1256;
    assign _1293 = _1074 | g_data_left;
    assign _1300 = _1293 | _1299;
    assign _4888 = _1300 ? _4887 : g_run;
    assign _4889 = _1292 ? _4888 : g_run;
    assign _4907 = _1044 ? _4906 : _4889;
    assign _4909 = _784 ? _731 : _4907;
    assign _292 = _4909;
    always @(posedge _387) begin
        if (_385)
            g_run <= _731;
        else
            g_run <= _292;
    end
    assign _1073 = g_run == _223;
    assign _294 = host_lane1_stuff;
    assign _1068 = _294 == _3280;
    assign _1069 = ~ _1068;
    assign _1074 = _1069 & _1073;
    assign _2304 = ~ _1074;
    assign _2305 = _2304 & g_data_left;
    assign _2308 = _2305 & _2307;
    assign _1040 = ~ _1034;
    assign _1041 = _1037 & _1040;
    always @(posedge _387) begin
        if (_385)
            _1037 <= _2323;
        else
            _1037 <= _1034;
    end
    assign _1038 = ~ _1037;
    assign _1030 = _457[7:7];
    assign _1029 = _457[6:6];
    assign _1028 = _457[5:5];
    assign _1027 = _457[4:4];
    assign _1026 = _457[3:3];
    assign _1025 = _457[2:2];
    assign _1024 = _457[1:1];
    assign _1023 = _457[0:0];
    assign _296 = host_lane1_clk_pin;
    always @* begin
        case (_296)
        0:
            _1031 <= _1023;
        1:
            _1031 <= _1024;
        2:
            _1031 <= _1025;
        3:
            _1031 <= _1026;
        4:
            _1031 <= _1027;
        5:
            _1031 <= _1028;
        6:
            _1031 <= _1029;
        default:
            _1031 <= _1030;
        endcase
    end
    always @(posedge _387) begin
        if (_385)
            _1034 <= _2323;
        else
            _1034 <= _1031;
    end
    assign _1039 = _1034 & _1038;
    assign _298 = host_lane1_clk_edge;
    assign _1042 = _298 ? _1041 : _1039;
    assign _1288 = g_ph == _2170;
    assign _978 = _961 < g_ph;
    assign _979 = ~ _978;
    assign _977 = g_ph < _961;
    assign _980 = _839 ? _979 : _977;
    assign _981 = _955 & _980;
    assign _982 = _981 & g_hoff;
    assign _1285 = ~ _982;
    assign _1284 = ~ _976;
    assign _1286 = _1284 & _1285;
    assign _1289 = _1286 & _1288;
    assign _1290 = _816 ? vdd : _1289;
    assign _1291 = _312 ? _1042 : _1290;
    assign _1282 = ~ _316;
    assign _1281 = _789 | _1280;
    assign _1283 = _1281 & _1282;
    assign _1292 = _1283 & _1291;
    assign _2309 = _1292 & _2308;
    assign _2315 = _2309 & _2314;
    assign _4910 = ~ _316;
    assign _4911 = _302 & _4910;
    assign _4912 = _4911 & _2315;
    assign _4916 = _4912 ? _2323 : _4914;
    assign _4638 = _368 == _2387;
    assign _4918 = _4638 ? _2323 : _4916;
    assign _4651 = _368 == _734;
    assign _4649 = _368 == _2386;
    assign _4652 = _4649 | _4651;
    assign _4653 = _4652 | _394;
    assign _4920 = _4653 ? _2323 : _4918;
    assign _299 = _4920;
    always @(posedge _387) begin
        if (_385)
            _4266 <= _2323;
        else
            _4266 <= _299;
    end
    assign _4922 = _4266 | _4921;
    assign _300 = _4922;
    assign _1277 = ~ _316;
    assign _302 = host_pkt1_en;
    assign _1278 = _302 & _1277;
    assign _1279 = _811 & _1278;
    assign _1280 = _1279 & _300;
    assign _4525 = _811 & _809;
    assign _4524 = _789 | _819;
    assign _4526 = _4524 | _4525;
    assign _4527 = _4526 | _1280;
    assign _4529 = _4527 & _4528;
    assign _4935 = _4529 ? _4934 : g_ph;
    assign _4937 = _784 ? _2170 : _4935;
    assign _303 = _4937;
    always @(posedge _387) begin
        if (_385)
            g_ph <= _2170;
        else
            g_ph <= _303;
    end
    assign _305 = host_lane1_div_int;
    assign _957 = _305[15:1];
    assign _958 = { _2323,
                    _957 };
    always @(posedge _387) begin
        if (_385)
            _961 <= _2170;
        else
            _961 <= _958;
    end
    assign _962 = _961 < g_ph;
    assign _973 = _839 ? _972 : _962;
    assign _4938 = _973 | _980;
    assign _4939 = _955 & _4938;
    assign _4944 = _4939 ? _4943 : _4942;
    assign _4946 = _784 ? _2323 : _4944;
    assign _306 = _4946;
    always @(posedge _387) begin
        if (_385)
            g_hoff <= _2323;
        else
            g_hoff <= _306;
    end
    assign _825 = ~ g_hoff;
    assign _839 = _825 & _838;
    assign _954 = _839 ? _953 : _917;
    assign _819 = g_mode == _2552;
    assign _820 = _789 | _819;
    assign _817 = _809 & _813;
    assign _821 = _817 & _820;
    assign _955 = _821 & _954;
    assign _974 = _955 & _973;
    assign _976 = _974 & _975;
    assign _1019 = _976 ? _1018 : _1000;
    assign _813 = _310 == _2637;
    assign _814 = ~ _813;
    assign _811 = g_mode == _2636;
    assign _815 = _811 | _814;
    assign _808 = ~ _312;
    always @(posedge _387) begin
        if (_385)
            _805 <= _2323;
        else
            _805 <= _802;
    end
    assign _798 = _457[7:7];
    assign _797 = _457[6:6];
    assign _796 = _457[5:5];
    assign _795 = _457[4:4];
    assign _794 = _457[3:3];
    assign _793 = _457[2:2];
    assign _792 = _457[1:1];
    assign _791 = _457[0:0];
    assign _308 = host_lane1_data_pin;
    always @* begin
        case (_308)
        0:
            _799 <= _791;
        1:
            _799 <= _792;
        2:
            _799 <= _793;
        3:
            _799 <= _794;
        4:
            _799 <= _795;
        5:
            _799 <= _796;
        6:
            _799 <= _797;
        default:
            _799 <= _798;
        endcase
    end
    always @(posedge _387) begin
        if (_385)
            _802 <= _2323;
        else
            _802 <= _799;
    end
    assign _806 = _802 ^ _805;
    assign _807 = _316 & _806;
    assign _809 = _807 & _808;
    assign _816 = _809 & _815;
    assign _1022 = _816 ? _1021 : _1019;
    assign _1043 = _312 ? _1042 : _1022;
    assign _310 = host_lane1_code;
    assign _1051 = _310 == _2637;
    assign _1052 = ~ _1051;
    assign _312 = host_lane1_clk_pin_en;
    assign _1048 = ~ _312;
    assign _314 = host_lane1_readback;
    assign _316 = host_lane1_dir;
    assign _1045 = ~ _316;
    assign _1046 = _789 & _1045;
    assign _1047 = _1046 & _314;
    assign _1049 = _1047 & _1048;
    assign _1053 = _1049 & _1052;
    assign _1054 = _1053 & _1043;
    assign _1059 = _1054 & _1058;
    assign _4956 = _1059 ? _3280 : _4954;
    assign _5008 = _1044 ? _5007 : _4956;
    assign _1275 = _368 == _2386;
    assign _5010 = _1275 ? _3280 : _5008;
    assign _4777 = _368 == _2385;
    assign _5017 = _4777 ? _5016 : _5010;
    assign _784 = _368 == _2387;
    assign _5024 = _784 ? _5023 : _5017;
    assign _781 = _368 == _734;
    assign _782 = _781 | _394;
    assign _5026 = _782 ? _3280 : _5024;
    assign _317 = _5026;
    always @(posedge _387) begin
        if (_385)
            g_mode <= _3280;
        else
            g_mode <= _317;
    end
    assign _789 = g_mode == _2637;
    assign _790 = _789 & _316;
    assign _1044 = _790 & _1043;
    assign _1244 = _1044 & _1243;
    assign _1258 = _1244 & g_data_left;
    assign _1267 = _1258 & _1266;
    assign _1273 = _1267 & _1272;
    assign _1318 = _1273 | _1317;
    assign _1321 = _1318 & _1320;
    assign _4698 = ~ _1242;
    assign _4699 = _4698 & _1321;
    assign _5028 = _4699 ? _2325 : _1242;
    assign _5031 = _1325 ? _5030 : _5028;
    assign _318 = _5031;
    always @(posedge _387) begin
        if (_385)
            _1242 <= _2323;
        else
            _1242 <= _318;
    end
    assign _1324 = _1242 | _1321;
    assign _1323 = ~ _1208;
    assign _1325 = _1323 & _1324;
    assign _1206 = _373 & _371;
    assign _1207 = ~ _1206;
    assign _1200 = ~ _1160;
    assign _1194 = g_bitpos_0 + _773;
    assign _1189 = ~ _744;
    assign g_tx_bit_0 = _1179 & _1187;
    assign _1190 = g_tx_bit_0 & _1189;
    assign _1191 = _1190 & g_data_left_0;
    assign _1192 = _1154 | _1191;
    assign _1195 = _1192 ? _1194 : g_bitpos_0;
    assign _1197 = _1195 == _731;
    assign _1198 = ~ _1197;
    assign _1163 = _1162 & _371;
    assign _1199 = _1163 & _1198;
    assign _1201 = _1199 & _1200;
    always @(posedge _387) begin
        if (_385)
            _1204 <= _2323;
        else
            _1204 <= _1201;
    end
    assign _1159 = g_bitpos_0 == _2385;
    assign _1160 = _1154 & _1159;
    assign _1205 = _1160 | _1204;
    assign _1208 = _1205 & _1207;
    assign _3740 = _1208 | _1325;
    assign _320 = host_rx_to_tx;
    assign _3741 = _320 & _3740;
    assign _321 = _3741;
    assign _3762 = _321 | _3761;
    assign _3764 = _3762 & _3763;
    assign _5032 = _3764 ^ _4748;
    assign _5038 = _5032 ? _5037 : _322;
    always @(posedge _387) begin
        if (_385)
            _5041 <= _3752;
        else
            _5041 <= _5038;
    end
    assign _322 = _5041;
    assign _1671 = _322 == _3752;
    assign _2294 = ~ _371;
    assign _2295 = _373 & _2294;
    assign _2297 = _2295 ? _2296 : _1671;
    assign _4307 = _2297 ? _1231 : _4305;
    assign _4183 = g_byte_0[7:1];
    assign _4184 = { _762,
                     _4183 };
    assign _4181 = g_byte_0[6:0];
    assign _4182 = { _4181,
                     _762 };
    assign _4185 = _325 ? _4184 : _4182;
    assign _5046 = _1154 ? _4185 : _5045;
    assign _5047 = _1145 ? _5046 : _5045;
    assign _5048 = _1130 ? _5047 : _5045;
    assign _5049 = _772 ? _5045 : _5048;
    assign _5042 = g_data_left_0 ? _4308 : g_byte_0;
    assign _5043 = _744 ? g_byte_0 : _5042;
    assign _5044 = _1187 ? _5043 : g_byte_0;
    assign _5045 = _1179 ? _5044 : g_byte_0;
    assign _5050 = _714 ? _5049 : _5045;
    assign _323 = _5050;
    always @(posedge _387) begin
        if (_385)
            g_byte_0 <= _421;
        else
            g_byte_0 <= _323;
    end
    assign _4308 = _2292 ? _4307 : g_byte_0;
    assign _4309 = _4308[0:0];
    assign _4317 = { _4309,
                     _4310,
                     _4311,
                     _4312,
                     _4313,
                     _4314,
                     _4315,
                     _4316 };
    assign _325 = host_lane0_lsb_first;
    assign _4318 = _325 ? _4308 : _4317;
    assign _4319 = _4318[0:0];
    assign _5058 = g_bitpos_0 + _773;
    assign _327 = host_lane0_skip;
    assign _1150 = g_cnt_0[5:0];
    assign _1151 = _1150 < _327;
    assign _1152 = ~ _1151;
    assign _1146 = g_cnt_0[15:6];
    assign _1148 = _1146 == _2604;
    assign _1149 = ~ _1148;
    assign _1153 = _1149 | _1152;
    assign _1154 = _1145 & _1153;
    assign _5059 = _1154 ? _5058 : _5056;
    assign _5060 = _1145 ? _5059 : _5056;
    assign _5061 = _1130 ? _5060 : _5056;
    assign _5062 = _772 ? _5056 : _5061;
    assign _5052 = g_bitpos_0 + _773;
    assign _5053 = g_data_left_0 ? _5052 : g_bitpos_0;
    assign _5054 = _744 ? g_bitpos_0 : _5053;
    assign _5055 = _1187 ? _5054 : g_bitpos_0;
    assign _5056 = _1179 ? _5055 : g_bitpos_0;
    assign _5063 = _714 ? _5062 : _5056;
    assign _5065 = _448 ? _731 : _5063;
    assign _328 = _5065;
    always @(posedge _387) begin
        if (_385)
            g_bitpos_0 <= _731;
        else
            g_bitpos_0 <= _328;
    end
    always @* begin
        case (g_bitpos_0)
        0:
            _4327 <= _4319;
        1:
            _4327 <= _4320;
        2:
            _4327 <= _4321;
        3:
            _4327 <= _4322;
        4:
            _4327 <= _4323;
        5:
            _4327 <= _4324;
        6:
            _4327 <= _4325;
        default:
            _4327 <= _4326;
        endcase
    end
    assign _330 = host_lane0_crc_inv;
    assign _332 = host_lane0_init;
    assign _5118 = g_crc_0[30:0];
    assign _5120 = { _5118,
                     _2323 };
    assign _5111 = g_crc_0[31:31];
    assign _5112 = _762 ^ _5111;
    assign _5114 = _5112 ? _341 : _2680;
    assign _5108 = g_crc_0[30:0];
    assign _5110 = { _5108,
                     _2323 };
    assign _5115 = _5110 ^ _5114;
    assign _334 = host_lane0_len_pos;
    assign _5104 = g_cnt_0[5:0];
    assign _5105 = _5104 < _334;
    assign _5106 = ~ _5105;
    assign _5099 = g_cnt_0[15:6];
    assign _5101 = _5099 == _2604;
    assign _5102 = ~ _5101;
    assign _336 = host_lane0_crc_resid;
    assign _5098 = ~ _336;
    assign _5103 = _5098 | _5102;
    assign _5107 = _5103 | _5106;
    assign _5116 = _5107 ? _5115 : _5097;
    assign _1131 = _714 & _1130;
    assign _1145 = _1131 & g_data_left_0;
    assign _5117 = _1145 ? _5116 : _5097;
    assign _338 = host_lane0_crc_width;
    assign _5075 = g_left_0 - _3633;
    assign _5076 = _3686 ? _5075 : _5073;
    assign _5077 = _1130 ? _5076 : _5073;
    assign _5078 = _772 ? _5073 : _5077;
    assign _5069 = g_left_0 - _3633;
    assign _5070 = g_data_left_0 ? g_left_0 : _5069;
    assign _5071 = _744 ? g_left_0 : _5070;
    assign _5072 = _1187 ? _5071 : g_left_0;
    assign _5073 = _1179 ? _5072 : g_left_0;
    assign _5079 = _714 ? _5078 : _5073;
    assign _5080 = _5067 ? _338 : _5079;
    assign _5082 = _448 ? _3752 : _5080;
    assign _339 = _5082;
    always @(posedge _387) begin
        if (_385)
            g_left_0 <= _3752;
        else
            g_left_0 <= _339;
    end
    assign _1185 = g_left_0 == _3752;
    assign _1186 = ~ _1185;
    assign _3684 = ~ g_data_left_0;
    assign _3683 = _714 & _1130;
    assign _3685 = _3683 & _3684;
    assign _3686 = _3685 & _1186;
    assign _5121 = _3686 ? _5120 : _5117;
    assign _1130 = ~ _744;
    assign _5122 = _1130 ? _5121 : _5097;
    assign _5123 = _772 ? _5097 : _5122;
    assign _341 = host_lane0_poly;
    assign _5089 = g_crc_0[31:31];
    assign _5090 = _4329 ^ _5089;
    assign _5092 = _5090 ? _341 : _2680;
    assign _5086 = g_crc_0[30:0];
    assign _5088 = { _5086,
                     _2323 };
    assign _5093 = _5088 ^ _5092;
    assign _5083 = g_crc_0[30:0];
    assign _5085 = { _5083,
                     _2323 };
    assign _5094 = g_data_left_0 ? _5093 : _5085;
    assign _5095 = _744 ? g_crc_0 : _5094;
    assign _5096 = _1187 ? _5095 : g_crc_0;
    assign _5097 = _1179 ? _5096 : g_crc_0;
    assign _5124 = _714 ? _5123 : _5097;
    assign _5125 = _448 ? _332 : _5124;
    assign _5127 = _446 ? _2680 : _5125;
    assign _342 = _5127;
    always @(posedge _387) begin
        if (_385)
            g_crc_0 <= _2680;
        else
            g_crc_0 <= _342;
    end
    assign _3690 = g_crc_0[31:31];
    assign _3691 = _3690 ^ _330;
    assign _4328 = g_data_left_0 ? _4327 : _3691;
    assign _4329 = _744 ? _769 : _4328;
    assign _5128 = _1187 ? _4329 : g_last_0;
    assign _5129 = _1179 ? _5128 : g_last_0;
    assign _5131 = _714 ? _5130 : _5129;
    assign _5133 = _448 ? _2325 : _5131;
    assign _343 = _5133;
    always @(posedge _387) begin
        if (_385)
            g_last_0 <= vdd;
        else
            g_last_0 <= _343;
    end
    assign _768 = ~ g_last_0;
    assign _764 = _350 == _2636;
    assign _769 = _764 ? _768 : gnd;
    assign _5135 = _362 == _2636;
    assign _5136 = _5135 ? _469 : g_prev_0;
    assign _5137 = _714 ? _5136 : g_prev_0;
    assign _5139 = _448 ? _2325 : _5137;
    assign _344 = _5139;
    always @(posedge _387) begin
        if (_385)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _344;
    end
    assign _761 = _469 == g_prev_0;
    assign _5140 = _625 ? _469 : _757;
    assign _5141 = _714 ? _757 : _5140;
    assign _345 = _5141;
    always @(posedge _387) begin
        if (_385)
            _757 <= _2323;
        else
            _757 <= _345;
    end
    assign _753 = ~ _625;
    assign _5143 = _625 ? _2325 : _751;
    assign _5145 = _714 ? _2323 : _5143;
    assign _5147 = _448 ? _2323 : _5145;
    assign _346 = _5147;
    always @(posedge _387) begin
        if (_385)
            _751 <= _2323;
        else
            _751 <= _346;
    end
    assign _747 = ~ _366;
    assign _748 = _480 & _747;
    assign _752 = _748 & _751;
    assign _754 = _752 & _753;
    assign _758 = _754 ? _757 : _469;
    assign _746 = _362 == _2636;
    assign _762 = _746 ? _761 : _758;
    assign _770 = _762 == _769;
    assign _771 = ~ _770;
    assign _772 = _744 & _771;
    assign _5158 = _772 ? _5153 : _5157;
    assign _5149 = g_cnt_0 + _5495;
    assign _5150 = g_data_left_0 ? _5149 : g_cnt_0;
    assign _5151 = _744 ? g_cnt_0 : _5150;
    assign _5152 = _1187 ? _5151 : g_cnt_0;
    assign _5153 = _1179 ? _5152 : g_cnt_0;
    assign _5159 = _714 ? _5158 : _5153;
    assign _5161 = _448 ? _2170 : _5159;
    assign _347 = _5161;
    always @(posedge _387) begin
        if (_385)
            g_cnt_0 <= _2170;
        else
            g_cnt_0 <= _347;
    end
    assign g_data_left_0 = g_cnt_0 < _1143;
    assign _1180 = _744 | g_data_left_0;
    assign _1187 = _1180 | _1186;
    assign _5178 = _1187 ? _5177 : g_run_0;
    assign _5179 = _1179 ? _5178 : g_run_0;
    assign _5197 = _714 ? _5196 : _5179;
    assign _5199 = _448 ? _731 : _5197;
    assign _348 = _5199;
    always @(posedge _387) begin
        if (_385)
            g_run_0 <= _731;
        else
            g_run_0 <= _348;
    end
    assign _743 = g_run_0 == _197;
    assign _350 = host_lane0_stuff;
    assign _738 = _350 == _3280;
    assign _739 = ~ _738;
    assign _744 = _739 & _743;
    assign _2288 = ~ _744;
    assign _2289 = _2288 & g_data_left_0;
    assign _2292 = _2289 & _2291;
    assign _710 = ~ _704;
    assign _711 = _707 & _710;
    always @(posedge _387) begin
        if (_385)
            _707 <= _2323;
        else
            _707 <= _704;
    end
    assign _708 = ~ _707;
    assign _700 = _457[7:7];
    assign _699 = _457[6:6];
    assign _698 = _457[5:5];
    assign _697 = _457[4:4];
    assign _696 = _457[3:3];
    assign _695 = _457[2:2];
    assign _694 = _457[1:1];
    assign _693 = _457[0:0];
    assign _352 = host_lane0_clk_pin;
    always @* begin
        case (_352)
        0:
            _701 <= _693;
        1:
            _701 <= _694;
        2:
            _701 <= _695;
        3:
            _701 <= _696;
        4:
            _701 <= _697;
        5:
            _701 <= _698;
        6:
            _701 <= _699;
        default:
            _701 <= _700;
        endcase
    end
    always @(posedge _387) begin
        if (_385)
            _704 <= _2323;
        else
            _704 <= _701;
    end
    assign _709 = _704 & _708;
    assign _354 = host_lane0_clk_edge;
    assign _712 = _354 ? _711 : _709;
    assign _1175 = g_ph_0 == _2170;
    assign _648 = _631 < g_ph_0;
    assign _649 = ~ _648;
    assign _647 = g_ph_0 < _631;
    assign _650 = _509 ? _649 : _647;
    assign _651 = _625 & _650;
    assign _652 = _651 & g_hoff_0;
    assign _1172 = ~ _652;
    assign _1171 = ~ _646;
    assign _1173 = _1171 & _1172;
    assign _1176 = _1173 & _1175;
    assign _1177 = _483 ? vdd : _1176;
    assign _1178 = _366 ? _712 : _1177;
    assign _1169 = ~ _371;
    assign _1168 = _453 | _1167;
    assign _1170 = _1168 & _1169;
    assign _1179 = _1170 & _1178;
    assign _2293 = _1179 & _2292;
    assign _2299 = _2293 & _2298;
    assign _5200 = ~ _371;
    assign _5201 = _373 & _5200;
    assign _5202 = _5201 & _2299;
    assign _5206 = _5202 ? _2323 : _5204;
    assign _5208 = _4456 ? _2323 : _5206;
    assign _5210 = _4454 ? _2323 : _5208;
    assign _355 = _5210;
    always @(posedge _387) begin
        if (_385)
            _4243 <= _2323;
        else
            _4243 <= _355;
    end
    assign _5212 = _4243 | _5211;
    assign _356 = _5212;
    assign _1164 = ~ _371;
    assign _1165 = _373 & _1164;
    assign _1166 = _478 & _1165;
    assign _1167 = _1166 & _356;
    assign _4357 = _478 & _476;
    assign _4356 = _453 | _486;
    assign _4358 = _4356 | _4357;
    assign _4359 = _4358 | _1167;
    assign _4361 = _4359 & _4360;
    assign _5225 = _4361 ? _5224 : g_ph_0;
    assign _5227 = _448 ? _2170 : _5225;
    assign _357 = _5227;
    always @(posedge _387) begin
        if (_385)
            g_ph_0 <= _2170;
        else
            g_ph_0 <= _357;
    end
    assign _359 = host_lane0_div_int;
    assign _627 = _359[15:1];
    assign _628 = { _2323,
                    _627 };
    always @(posedge _387) begin
        if (_385)
            _631 <= _2170;
        else
            _631 <= _628;
    end
    assign _632 = _631 < g_ph_0;
    assign _643 = _509 ? _642 : _632;
    assign _5228 = _643 | _650;
    assign _5229 = _625 & _5228;
    assign _5234 = _5229 ? _5233 : _5232;
    assign _5236 = _448 ? _2323 : _5234;
    assign _360 = _5236;
    always @(posedge _387) begin
        if (_385)
            g_hoff_0 <= _2323;
        else
            g_hoff_0 <= _360;
    end
    assign _492 = ~ g_hoff_0;
    assign _509 = _492 & _508;
    assign _624 = _509 ? _623 : _587;
    assign _486 = g_mode_0 == _2552;
    assign _487 = _453 | _486;
    assign _484 = _476 & _480;
    assign _488 = _484 & _487;
    assign _625 = _488 & _624;
    assign _644 = _625 & _643;
    assign _646 = _644 & _645;
    assign _689 = _646 ? _688 : _670;
    assign _362 = host_lane0_code;
    assign _480 = _362 == _2637;
    assign _481 = ~ _480;
    assign _482 = _478 | _481;
    assign _475 = ~ _366;
    always @(posedge _387) begin
        if (_385)
            _472 <= _2323;
        else
            _472 <= _469;
    end
    assign _465 = _457[7:7];
    assign _464 = _457[6:6];
    assign _463 = _457[5:5];
    assign _462 = _457[4:4];
    assign _461 = _457[3:3];
    assign _460 = _457[2:2];
    assign _459 = _457[1:1];
    assign _458 = _457[0:0];
    assign _364 = host_lane0_data_pin;
    always @* begin
        case (_364)
        0:
            _466 <= _458;
        1:
            _466 <= _459;
        2:
            _466 <= _460;
        3:
            _466 <= _461;
        4:
            _466 <= _462;
        5:
            _466 <= _463;
        6:
            _466 <= _464;
        default:
            _466 <= _465;
        endcase
    end
    always @(posedge _387) begin
        if (_385)
            _469 <= _2323;
        else
            _469 <= _466;
    end
    assign _473 = _469 ^ _472;
    assign _474 = _371 & _473;
    assign _476 = _474 & _475;
    assign _483 = _476 & _482;
    assign _692 = _483 ? _691 : _689;
    assign _366 = host_lane0_clk_pin_en;
    assign _713 = _366 ? _712 : _692;
    assign _453 = g_mode_0 == _2637;
    assign _454 = _453 & _371;
    assign _714 = _454 & _713;
    assign _5298 = _714 ? _5297 : _5246;
    assign _1162 = _368 == _733;
    assign _5300 = _1162 ? _3280 : _5298;
    assign _5067 = _368 == _2391;
    assign _5307 = _5067 ? _5306 : _5300;
    assign _448 = _368 == _773;
    assign _5314 = _448 ? _5313 : _5307;
    assign _445 = _368 == _734;
    assign _446 = _445 | _394;
    assign _5316 = _446 ? _3280 : _5314;
    assign _367 = _5316;
    always @(posedge _387) begin
        if (_385)
            g_mode_0 <= _3280;
        else
            g_mode_0 <= _367;
    end
    assign _478 = g_mode_0 == _2636;
    assign _2336 = _478 | _453;
    assign _4456 = _368 == _773;
    assign _5322 = _4456 ? _2325 : _4238;
    assign _4452 = _368 == _734;
    assign _3330 = _1754[90:88];
    assign _3329 = _1748[90:88];
    assign _3328 = _1742[90:88];
    assign _3327 = _1384[90:88];
    always @* begin
        case (f_winner)
        0:
            _3331 <= _3327;
        1:
            _3331 <= _3328;
        2:
            _3331 <= _3329;
        default:
            _3331 <= _3330;
        endcase
    end
    assign _1754 = _1383[511:400];
    assign _3323 = _1754[87:87];
    assign _1748 = _1383[399:288];
    assign _3322 = _1748[87:87];
    assign _3321 = _1742[87:87];
    assign _3320 = _1384[87:87];
    always @* begin
        case (f_winner)
        0:
            _3324 <= _3320;
        1:
            _3324 <= _3321;
        2:
            _3324 <= _3322;
        default:
            _3324 <= _3323;
        endcase
    end
    assign _5317 = ~ _3324;
    assign _5318 = _2187 & _5317;
    assign _5320 = _5318 ? _3331 : _731;
    assign _368 = _5320;
    assign _4450 = _368 == _733;
    assign _4453 = _4450 | _4452;
    assign _4454 = _4453 | _394;
    assign _5324 = _4454 ? _2323 : _5322;
    assign _369 = _5324;
    always @(posedge _387) begin
        if (_385)
            _4238 <= _2323;
        else
            _4238 <= _369;
    end
    assign _371 = host_lane0_dir;
    assign _4234 = ~ _371;
    assign _373 = host_pkt0_en;
    assign _4235 = _373 & _4234;
    assign _4239 = _4235 & _4238;
    assign _4240 = _4239 & _2336;
    assign _4245 = _4240 & _4244;
    assign _4250 = _4245 & _4249;
    assign f_pkt_tx_req0 = _4250 & _2493;
    assign _4457 = f_pkt_tx_req0 | _4253;
    assign _4232 = ~ _2441;
    assign _2445 = f_fetch_rd | f_sweeping;
    assign _2449 = _2445 | f_store_we;
    assign _4231 = ~ _2449;
    assign _4233 = _4231 & _4232;
    assign f_pkt_g0 = _4233 & _4457;
    assign _5325 = f_pkt_g0 & _4253;
    assign _5327 = _5325 | _5326;
    assign _5329 = _5327 | _5328;
    assign _375 = host_spec_locs_we;
    assign f_spec_we = _375 & _2340;
    assign _5331 = f_spec_we ? _2323 : _5329;
    assign _376 = _5331;
    always @(posedge _387) begin
        if (_385)
            _2441 <= _2323;
        else
            _2441 <= _376;
    end
    assign f_rmw_go = _2441 & _2450;
    assign _4629 = f_rmw_go ? _4628 : _4627;
    assign _5332 = _4629[11:4];
    assign _2447 = ~ f_sweeping;
    assign _378 = host_rec_we;
    assign _2446 = _378 & _2340;
    assign f_store_we = _2446 & _2447;
    assign _5333 = f_store_we ? _174 : _5332;
    assign _5335 = f_sweeping ? _5334 : _5333;
    assign _2443 = f_beat < _734;
    assign f_fetch_rd = f_in_fetch & _2443;
    assign _5338 = f_fetch_rd ? _5337 : _5335;
    assign _5424 = _5423[_5338];
    always @(posedge _387) begin
        if (_5430)
            _5431 <= _5424;
    end
    assign _379 = _5431;
    assign _1428 = f_beat == _734;
    assign _1429 = f_in_fetch & _1428;
    assign _1430 = _1429 ? _379 : _1373;
    assign _1443 = { _1430,
                     _1434,
                     _1438,
                     _1442 };
    assign _1791 = _1443[287:176];
    assign _1792 = _1791[41:26];
    assign _1793 = { gnd,
                     _1792 };
    assign _1835 = _1793 + _1834;
    always @(posedge _387) begin
        if (_385)
            _1838 <= _2127;
        else
            _1838 <= _1835;
    end
    assign gnd = 1'b0;
    assign _1790 = { gnd,
                     _1787 };
    assign _1839 = _1790 < _1838;
    assign _1840 = ~ _1839;
    assign _1844 = _1840 | _1843;
    assign _1853 = _1844 & _1852;
    assign _5459 = _1422 + _5495;
    assign _5455 = _1422 == _2589;
    assign _5456 = ~ _5455;
    assign _5457 = _5453 & _5456;
    assign _5460 = _5457 ? _5459 : _1422;
    assign _5439 = _5438[2:2];
    assign _5440 = _2188 & _5439;
    assign _5462 = _5440 ? _2170 : _5460;
    assign _5464 = _2418 ? _2170 : _5462;
    assign _380 = _5464;
    always @(posedge _387) begin
        if (_385)
            _1422 <= _2170;
        else
            _1422 <= _380;
    end
    assign _5476 = _1419 + _5495;
    assign _5472 = _1419 == _2589;
    assign _5473 = ~ _5472;
    assign _5451 = 9'b111111111;
    assign _5452 = _5444 == _5451;
    assign _5449 = 6'b111111;
    assign _5448 = _5444[5:0];
    assign _5450 = _5448 == _5449;
    assign _5443 = 9'b000000000;
    assign _5465 = 9'b000000001;
    assign _5466 = _5444 + _5465;
    assign _5468 = _2418 ? _5443 : _5466;
    assign _381 = _5468;
    always @(posedge _387) begin
        if (_385)
            _5444 <= _5443;
        else
            _5444 <= _381;
    end
    assign _5445 = _5444[2:0];
    assign _5447 = _5445 == _2385;
    assign _5441 = _1737[63:62];
    always @* begin
        case (_5441)
        0:
            _5453 <= vdd;
        1:
            _5453 <= _5447;
        2:
            _5453 <= _5450;
        default:
            _5453 <= _5452;
        endcase
    end
    assign _5474 = _5453 & _5473;
    assign _5477 = _5474 ? _5476 : _1419;
    assign _5469 = _5438[1:1];
    assign _5470 = _2188 & _5469;
    assign _5479 = _5470 ? _2170 : _5477;
    assign _5481 = _2418 ? _2170 : _5479;
    assign _382 = _5481;
    always @(posedge _387) begin
        if (_385)
            _1419 <= _2170;
        else
            _1419 <= _382;
    end
    assign _1786 = _1742[25:24];
    always @* begin
        case (_1786)
        0:
            _1787 <= _1416;
        1:
            _1787 <= _1419;
        2:
            _1787 <= _1422;
        default:
            _1787 <= _1422;
        endcase
    end
    assign _1789 = _1787 == _2589;
    assign _1857 = _1789 ? _1856 : _1853;
    always @(posedge _387) begin
        if (_385)
            _1404 <= _421;
        else
            _1404 <= _1388;
    end
    assign f_chg_now = _1388 ^ _1404;
    assign _5483 = _1360 == _2637;
    assign _5485 = _5483 ? _421 : _1401;
    assign _5482 = _1360 == _2636;
    assign _5486 = _5482 ? f_changed_all : _5485;
    assign _5488 = _2418 ? _421 : _5486;
    assign _383 = _5488;
    always @(posedge _387) begin
        if (_385)
            _1401 <= _421;
        else
            _1401 <= _383;
    end
    assign f_changed_all = _1401 | f_chg_now;
    assign _1780 = f_changed_all & f_chgmask1;
    assign _1782 = _1780 == _421;
    assign _1783 = ~ _1782;
    assign f_chgmask1 = _1742[23:16];
    assign _1779 = f_chgmask1 == _421;
    assign _1784 = _1779 | _1783;
    assign _1773 = _1742[7:0];
    assign _1771 = _1742[15:8];
    assign vdd = 1'b1;
    assign _385 = clear;
    assign _387 = clock;
    assign _389 = pins_in;
    always @(posedge _387) begin
        if (_385)
            _457 <= _421;
        else
            _457 <= _389;
    end
    always @(posedge _387) begin
        if (_385)
            _1388 <= _421;
        else
            _1388 <= _457;
    end
    assign _1772 = _1388 ^ _1771;
    assign _1774 = _1772 & _1773;
    assign _1776 = _1774 == _421;
    assign _1742 = _1383[287:176];
    assign f_valid1 = _1742[111:111];
    assign _1777 = f_valid1 & _1776;
    assign _1785 = _1777 & _1784;
    assign _1858 = _1785 & _1857;
    assign _1863 = _1858 & _1862;
    assign _1902 = _1863 & _1901;
    assign _1903 = f_in_eval & _1902;
    assign _1907 = _1903 & _1906;
    assign f_fire1 = _1907 & _1769;
    assign _2193 = f_fire1 ? _2636 : _2191;
    assign f_winner = f_fire0 ? _3280 : _2193;
    always @* begin
        case (f_winner)
        0:
            _5436 <= _5432;
        1:
            _5436 <= _5433;
        2:
            _5436 <= _5434;
        default:
            _5436 <= _5435;
        endcase
    end
    assign _5438 = _1368 ? _5437 : _5436;
    assign _5489 = _5438[0:0];
    assign _1367 = f_beat == _734;
    assign f_in_fetch = _1360 == _2636;
    assign _1368 = f_in_fetch & _1367;
    assign _2188 = _1368 | _2187;
    assign _5490 = _2188 & _5489;
    assign _5499 = _5490 ? _2170 : _5497;
    assign _5501 = _2418 ? _2170 : _5499;
    assign _390 = _5501;
    always @(posedge _387) begin
        if (_385)
            _1416 <= _2170;
        else
            _1416 <= _390;
    end
    assign _2532 = _1737[33:32];
    always @* begin
        case (_2532)
        0:
            _2533 <= _1416;
        1:
            _2533 <= _1419;
        2:
            _2533 <= _1422;
        default:
            _2533 <= _1422;
        endcase
    end
    assign _2531 = _1737[49:34];
    assign _2534 = _2531 < _2533;
    assign _1737 = _1383[63:0];
    assign _2529 = _1737[31:31];
    assign _2527 = ~ _2187;
    assign _2528 = f_in_eval & _2527;
    assign _2530 = _2528 & _2529;
    assign _2535 = _2530 & _2534;
    assign _2540 = _2535 & _2539;
    assign _2548 = _2540 | f_unexp_now;
    assign f_viol_now = _2548 | f_amb_now;
    assign _5507 = f_viol_now ? _5506 : f_beat;
    assign _5510 = _2187 ? _5509 : _5507;
    assign _5503 = _1360 == _2637;
    assign _5511 = _5503 ? _5510 : f_beat;
    assign _5502 = _1360 == _2636;
    assign _5514 = _5502 ? _5513 : _5511;
    assign _5516 = _2418 ? _731 : _5514;
    assign _391 = _5516;
    always @(posedge _387) begin
        if (_385)
            f_beat <= _731;
        else
            f_beat <= _391;
    end
    assign _5519 = f_beat == _734;
    assign _5520 = _5519 ? _379 : _1373;
    assign _5517 = _1360 == _2636;
    assign _5521 = _5517 ? _5520 : _1373;
    assign _392 = _5521;
    always @(posedge _387) begin
        if (_385)
            _1373 <= _1372;
        else
            _1373 <= _392;
    end
    assign _1383 = { _1373,
                     _1376,
                     _1379,
                     _1382 };
    assign _1384 = _1383[175:64];
    assign f_valid0 = _1384[111:111];
    assign _1395 = f_valid0 & _1394;
    assign _1412 = _1395 & _1411;
    assign _1655 = _1412 & _1654;
    assign _1682 = _1655 & _1681;
    assign _1726 = _1682 & _1725;
    assign f_in_eval = _1360 == _2637;
    assign _1727 = f_in_eval & _1726;
    assign _1736 = _1727 & _1735;
    assign f_fire0 = _1736 & _1769;
    assign _1909 = f_fire0 | f_fire1;
    assign _2048 = _1909 | f_fire2;
    assign _2187 = _2048 | f_fire3;
    assign _5540 = _2187 ? _5539 : _5537;
    assign _5525 = _1360 == _2552;
    assign _5527 = _5525 ? _3280 : _1360;
    assign _5523 = _1360 == _2637;
    assign _5541 = _5523 ? _5540 : _5527;
    assign _5522 = _1360 == _2636;
    assign _5544 = _5522 ? _5543 : _5541;
    assign _394 = host_stop;
    assign _5546 = _394 ? _3280 : _5544;
    assign _5548 = _2418 ? _2636 : _5546;
    assign _395 = _5548;
    always @(posedge _387) begin
        if (_385)
            _1360 <= _3280;
        else
            _1360 <= _395;
    end
    assign _2340 = _1360 == _3280;
    assign _397 = host_verify;
    assign _3437 = _397 & _2340;
    assign _3439 = _3437 & _3438;
    assign _5550 = _3439 ? _2325 : f_sweeping;
    assign _5560 = f_sweeping ? _5559 : _5550;
    assign _398 = _5560;
    always @(posedge _387) begin
        if (_385)
            f_sweeping <= _2323;
        else
            f_sweeping <= _398;
    end
    assign _5573 = f_sweeping ? _5572 : _5566;
    assign _399 = _5573;
    always @(posedge _387) begin
        if (_385)
            f_image_valid <= _2323;
        else
            f_image_valid <= _399;
    end
    assign _401 = host_start;
    assign _2417 = _401 & f_image_valid;
    assign _2418 = _2417 & _2363;
    assign _5597 = _2418 ? _421 : _5595;
    assign _402 = _5597;
    always @(posedge _387) begin
        if (_385)
            f_pout <= _421;
        else
            f_pout <= _402;
    end
    assign _3362 = f_pout[7:7];
    assign _404 = host_pin_src;
    assign _3358 = _404[23:21];
    always @* begin
        case (_3358)
        0:
            _3369 <= _3362;
        1:
            _3369 <= f_lane0_out;
        2:
            _3369 <= _3363;
        3:
            _3369 <= _3364;
        4:
            _3369 <= _3366;
        5:
            _3369 <= f_lane1_out;
        6:
            _3369 <= _3367;
        default:
            _3369 <= _3368;
        endcase
    end
    assign _3433 = { _3369,
                     _3378,
                     _3387,
                     _3396,
                     _3405,
                     _3414,
                     _3423,
                     _3432 };
    assign _5599 = _3433 & _5598;
    assign pins_out = _5599;
    assign pins_oe = _3436;
    assign st_running = _3293;
    assign st_in_entry = f_in_fetch;
    assign st_cur_loc = _2254;
    assign st_accepting = _3292;
    assign st_taken = _3290;
    assign st_taken_edge = _3287;
    assign st_viol = _3284;
    assign st_viol_kind = _3281;
    assign st_timestamp = ts_reg;
    assign st_tx_full = _1212;
    assign st_tx_empty = _1671;
    assign st_rx_data = _3276;
    assign st_rx_empty = _3067;
    assign st_vlog_data = _3065;
    assign st_vlog_empty = _2576;
    assign st_cov_rdata = _2688;
    assign st_irq = _2580;
    assign st_halted_viol = _2513;
    assign st_rx_overflow = _2506;
    assign st_vlog_overflow = _2428;
    assign st_cov_overrun = _2421;
    assign st_host_err = _2404;
    assign st_host_err_cause = _2409;
    assign st_lane_active = _2337;
    assign st_image_valid = f_image_valid;
    assign st_verify_busy = f_sweeping;
    assign st_tx_collision = _2324;
    assign st_drops = _2274;
    assign st_lane_status = _1129;
    assign st_pkt_busy = _184;
    assign st_pkt_rdata = _422;
    assign st_pkt_cnt = _416;
    assign st_spec_locs = _409;

endmodule
