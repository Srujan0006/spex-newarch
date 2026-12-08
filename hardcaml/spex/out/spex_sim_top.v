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
    host_tx_mark,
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
    input host_tx_mark;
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

    wire [23:0] _431;
    wire [7:0] _436;
    wire [7:0] _458;
    wire [7:0] _3;
    reg [7:0] _437;
    wire [2:0] _673;
    wire [2:0] _714;
    wire [2:0] _715;
    wire [2:0] _676;
    wire [2:0] _675;
    wire [2:0] _677;
    wire [2:0] _678;
    wire [2:0] _716;
    wire [2:0] _718;
    wire [2:0] _720;
    wire [2:0] _6;
    reg [2:0] _674;
    wire [7:0] _995;
    wire [2:0] _970;
    wire [2:0] _932;
    wire [2:0] _933;
    wire [2:0] _971;
    wire [2:0] _973;
    wire [2:0] _975;
    wire [2:0] _7;
    reg [2:0] _929;
    wire [7:0] _985;
    wire [15:0] _996;
    wire [7:0] _1105;
    wire [7:0] _1106;
    wire [7:0] _1101;
    wire _1102;
    wire _1103;
    wire _1094;
    wire _1091;
    wire _1092;
    wire _1088;
    wire _1085;
    wire _1086;
    wire _1087;
    wire _1089;
    wire _1093;
    wire _1095;
    wire _1084;
    wire _1096;
    wire _1097;
    wire _1104;
    wire [7:0] _1107;
    wire [7:0] _1109;
    wire [7:0] _9;
    reg [7:0] _1100;
    wire [7:0] _1224;
    wire _1220;
    wire _1221;
    wire _1212;
    wire _1209;
    wire _1210;
    wire _1206;
    wire _1203;
    wire _1204;
    wire _1205;
    wire _1207;
    wire _1211;
    wire _1213;
    wire _1083;
    wire _1201;
    wire _1202;
    wire _1214;
    wire _1215;
    wire _1222;
    wire [7:0] _1225;
    wire [7:0] _1227;
    wire [7:0] _10;
    reg [7:0] _1218;
    wire [7:0] _2208;
    wire _2204;
    wire _2205;
    wire _2198;
    wire _2199;
    wire _2206;
    wire [7:0] _2209;
    wire [7:0] _2211;
    wire [7:0] _11;
    reg [7:0] _2202;
    wire [7:0] _2223;
    wire _2219;
    wire _2220;
    wire _2221;
    wire [7:0] _2224;
    wire [7:0] _2226;
    wire [7:0] _12;
    reg [7:0] _2217;
    wire [7:0] _2250;
    wire _2246;
    wire _2247;
    wire _2248;
    wire [7:0] _2251;
    wire _14;
    wire [7:0] _2253;
    wire [7:0] _15;
    reg [7:0] _2244;
    wire [39:0] _2254;
    wire _2303;
    wire _2305;
    wire _2267;
    wire _2301;
    wire _2306;
    wire _2308;
    wire _17;
    reg _2304;
    wire [1:0] _2317;
    wire [2:0] _2390;
    wire [2:0] _2392;
    wire [2:0] _22;
    reg [2:0] _2389;
    wire _2385;
    wire [2:0] _2375;
    wire [2:0] _2371;
    wire [2:0] _2372;
    wire [2:0] _2376;
    wire [2:0] _2367;
    wire [2:0] _2366;
    wire [2:0] _2368;
    wire [2:0] _2365;
    wire [2:0] _2369;
    wire [2:0] _2377;
    wire _2353;
    wire _2349;
    wire _2350;
    wire _2351;
    wire _2352;
    wire _2354;
    wire _2362;
    wire _2344;
    wire _2345;
    wire _2346;
    wire _2336;
    wire _2337;
    wire [1:0] _25;
    wire _2334;
    wire _2335;
    wire _2338;
    wire _2347;
    wire _2330;
    wire _2326;
    wire _2331;
    wire _2324;
    wire _27;
    wire _2323;
    wire _2325;
    wire _2332;
    wire _2321;
    wire _2318;
    wire _2322;
    wire _2333;
    wire _2348;
    wire _2363;
    wire [2:0] _2378;
    wire _2380;
    wire _2381;
    wire _2386;
    wire _2394;
    wire _29;
    wire _2396;
    wire _30;
    reg _2384;
    wire _2239;
    wire _2240;
    wire _2231;
    wire _2241;
    wire _2403;
    wire _2405;
    wire _32;
    reg _2401;
    wire _2214;
    wire _2410;
    wire _2412;
    wire _34;
    reg _2408;
    wire _2451;
    wire f_pkt_drop1;
    wire _36;
    wire _2475;
    wire f_pkt_drop0;
    wire _37;
    wire _2482;
    wire _2480;
    wire _2196;
    wire _2189;
    wire _2197;
    wire _1199;
    wire _1195;
    wire _1200;
    wire _2477;
    wire _38;
    wire _2478;
    wire _2479;
    wire _2481;
    wire _2483;
    wire _2488;
    wire _2490;
    wire _39;
    reg _2486;
    wire _2494;
    wire _2495;
    wire _2500;
    wire _43;
    wire _2502;
    wire _2504;
    wire _44;
    reg _2498;
    wire _2533;
    wire _2535;
    wire _2531;
    wire _2537;
    wire _2538;
    wire _2539;
    wire _2506;
    wire _2540;
    wire _2542;
    wire _45;
    reg _2493;
    wire _2557;
    wire [4:0] _47;
    wire [5:0] _2550;
    wire _2551;
    wire _2552;
    wire _49;
    wire _2553;
    wire [4:0] _2545;
    wire [4:0] _2543;
    wire [4:0] _51;
    wire _2544;
    wire [4:0] _2546;
    wire [5:0] _2547;
    wire _2548;
    wire _2549;
    wire _2554;
    wire _2558;
    wire _2559;
    wire _2560;
    wire _2662;
    wire _2661;
    wire _2663;
    wire [31:0] _2660;
    wire _2654;
    wire _2652;
    wire _2650;
    wire _54;
    wire _2649;
    wire _2651;
    wire _2653;
    wire f_host_cov_we;
    wire _2656;
    wire [11:0] _2643;
    wire _2640;
    wire _2641;
    wire [11:0] _2642;
    wire _2644;
    wire [11:0] _2645;
    wire [11:0] _2646;
    wire [11:0] _2632;
    wire [11:0] _2593;
    wire [11:0] _2590;
    wire [12:0] _2587;
    wire [9:0] _2584;
    wire [12:0] _2585;
    wire [12:0] _2586;
    reg [2:0] _2561;
    wire [2:0] _55;
    reg [2:0] _2581;
    wire [12:0] _2582;
    wire [12:0] _2567;
    wire [12:0] _2566;
    wire [15:0] _2562;
    wire _2565;
    wire [12:0] _2568;
    wire [12:0] _56;
    reg [12:0] _2577;
    wire _2583;
    wire [12:0] _2588;
    wire [12:0] _2574;
    wire _2589;
    wire [11:0] _2592;
    wire [15:0] _2569;
    wire _2570;
    wire _57;
    reg _2573;
    wire [11:0] _2594;
    wire [11:0] _58;
    reg [11:0] _2633;
    wire [11:0] _2597;
    reg [1:0] _2563;
    reg [15:0] _2564;
    wire [15:0] _2595;
    wire _2596;
    wire [11:0] _2599;
    wire [11:0] _59;
    reg [11:0] _2630;
    wire _2634;
    wire _2635;
    wire [11:0] _2636;
    wire [11:0] _2627;
    wire _2637;
    wire [11:0] _2638;
    wire _2626;
    wire [11:0] _2639;
    wire [7:0] _2622;
    wire [1:0] _2617;
    wire [1:0] _2616;
    wire _2601;
    wire _2600;
    wire _2602;
    wire _60;
    reg _2615;
    wire [1:0] _2618;
    wire [6:0] _2612;
    wire [8:0] _2619;
    wire [7:0] _2610;
    wire [8:0] _2611;
    wire [8:0] _2620;
    wire _2621;
    wire [7:0] _2624;
    wire [31:0] _2647;
    wire [31:0] _62;
    wire [31:0] _2648;
    reg [31:0] _2657[0:255];
    wire [7:0] _63;
    reg [7:0] _2608;
    wire [7:0] _2235;
    wire [7:0] _64;
    reg [7:0] _2238;
    wire [7:0] _66;
    wire [7:0] _2605;
    wire _2603;
    wire _68;
    wire _2227;
    wire _2604;
    wire _69;
    reg _2230;
    wire _70;
    reg _2329;
    wire [7:0] _2609;
    wire [31:0] _2658;
    reg [31:0] _2664;
    wire [31:0] _71;
    wire _2665;
    wire _2666;
    wire [31:0] _2668;
    wire _3218;
    wire _3219;
    wire [47:0] _3216;
    reg [47:0] _3220;
    wire _3212;
    wire _3213;
    reg [47:0] _3214;
    wire _3206;
    wire _3207;
    reg [47:0] _3208;
    wire _3200;
    wire _3201;
    reg [47:0] _3202;
    wire _3194;
    wire _3195;
    reg [47:0] _3196;
    wire _3188;
    wire _3189;
    reg [47:0] _3190;
    wire _3182;
    wire _3183;
    reg [47:0] _3184;
    wire [2:0] _2675;
    wire [2:0] _2676;
    wire [2:0] _74;
    reg [2:0] _2673;
    wire _3176;
    wire _3177;
    wire [2:0] _3143;
    wire [28:0] _2684;
    wire [28:0] _2683;
    wire [28:0] _2686;
    wire [28:0] _2687;
    wire [2:0] _2680;
    wire _2682;
    wire [28:0] _2688;
    wire [28:0] _75;
    reg [28:0] ts_hi_m1;
    wire [28:0] _3141;
    wire [2:0] _2706;
    wire _2702;
    wire _2703;
    wire _2700;
    wire _2704;
    wire [2:0] _2707;
    wire _2697;
    wire _2698;
    wire _2695;
    wire _2694;
    wire _2696;
    wire _2699;
    wire [2:0] _2709;
    wire _2690;
    wire [2:0] _2710;
    wire [2:0] _76;
    reg [2:0] _2693;
    wire _3132;
    wire [2:0] _3134;
    wire [2:0] _2727;
    wire _2723;
    wire _2724;
    wire _2721;
    wire _2725;
    wire [2:0] _2728;
    wire _2718;
    wire _2719;
    wire _2716;
    wire _2715;
    wire _2717;
    wire _2720;
    wire [2:0] _2730;
    wire _2711;
    wire [2:0] _2731;
    wire [2:0] _77;
    reg [2:0] _2714;
    wire _3129;
    wire [2:0] _3131;
    wire [2:0] _3135;
    wire [2:0] _2748;
    wire _2744;
    wire _2745;
    wire _2742;
    wire _2746;
    wire [2:0] _2749;
    wire _2739;
    wire _2740;
    wire _2737;
    wire _2736;
    wire _2738;
    wire _2741;
    wire [2:0] _2751;
    wire _2732;
    wire [2:0] _2752;
    wire [2:0] _78;
    reg [2:0] _2735;
    wire _3125;
    wire [2:0] _3127;
    wire [2:0] _2769;
    wire _2765;
    wire _2766;
    wire _2763;
    wire _2767;
    wire [2:0] _2770;
    wire _2760;
    wire _2761;
    wire _2758;
    wire _2757;
    wire _2759;
    wire _2762;
    wire [2:0] _2772;
    wire _2753;
    wire [2:0] _2773;
    wire [2:0] _79;
    reg [2:0] _2756;
    wire _3122;
    wire [2:0] _3124;
    wire [2:0] _3128;
    wire [2:0] _3136;
    wire [2:0] _2790;
    wire _2786;
    wire _2787;
    wire _2784;
    wire _2788;
    wire [2:0] _2791;
    wire _2781;
    wire _2782;
    wire _2779;
    wire _2778;
    wire _2780;
    wire _2783;
    wire [2:0] _2793;
    wire _2774;
    wire [2:0] _2794;
    wire [2:0] _80;
    reg [2:0] _2777;
    wire _3117;
    wire [2:0] _3119;
    wire [2:0] _2811;
    wire _2807;
    wire _2808;
    wire _2805;
    wire _2809;
    wire [2:0] _2812;
    wire _2802;
    wire _2803;
    wire _2800;
    wire _2799;
    wire _2801;
    wire _2804;
    wire [2:0] _2814;
    wire _2795;
    wire [2:0] _2815;
    wire [2:0] _81;
    reg [2:0] _2798;
    wire _3114;
    wire [2:0] _3116;
    wire [2:0] _3120;
    wire [2:0] _2832;
    wire _2828;
    wire _2829;
    wire _2826;
    wire _2830;
    wire [2:0] _2833;
    wire _2823;
    wire _2824;
    wire _2821;
    wire _2820;
    wire _2822;
    wire _2825;
    wire [2:0] _2835;
    wire _2816;
    wire [2:0] _2836;
    wire [2:0] _82;
    reg [2:0] _2819;
    wire _3110;
    wire [2:0] _3112;
    wire [2:0] _2853;
    wire _2849;
    wire _2850;
    wire _2847;
    wire _2851;
    wire [2:0] _2854;
    wire _2844;
    wire _2845;
    wire _2842;
    wire _2841;
    wire _2843;
    wire _2846;
    wire [2:0] _2856;
    wire _2837;
    wire [2:0] _2857;
    wire [2:0] _83;
    reg [2:0] _2840;
    wire _3107;
    wire [2:0] _3109;
    wire [2:0] _3113;
    wire [2:0] _3121;
    wire [2:0] _3137;
    wire _3102;
    wire _3101;
    wire _3103;
    wire _3099;
    wire _3098;
    wire _3100;
    wire _3104;
    wire _3095;
    wire _3094;
    wire _3096;
    wire _3092;
    wire _3091;
    wire _3093;
    wire _3097;
    wire _3105;
    wire [2:0] _3138;
    wire [2:0] _2875;
    wire _2871;
    wire _2872;
    wire _2869;
    wire _2873;
    wire [2:0] _2876;
    wire _2866;
    wire _2867;
    wire _2865;
    wire _2868;
    wire [2:0] _2878;
    wire _2859;
    wire [2:0] _2864;
    wire _2858;
    wire [2:0] _2879;
    wire [2:0] _84;
    reg [2:0] _2862;
    wire _3080;
    wire _3079;
    wire _3081;
    wire [2:0] _3083;
    wire [2:0] _2897;
    wire _2893;
    wire _2894;
    wire _2891;
    wire _2895;
    wire [2:0] _2898;
    wire _2888;
    wire _2889;
    wire _2887;
    wire _2890;
    wire [2:0] _2900;
    wire _2881;
    wire [2:0] _2886;
    wire _2880;
    wire [2:0] _2901;
    wire [2:0] _85;
    reg [2:0] _2884;
    wire _3075;
    wire _3074;
    wire _3076;
    wire [2:0] _3078;
    wire _3084;
    wire [2:0] _3085;
    wire [2:0] _2919;
    wire _2915;
    wire _2916;
    wire _2913;
    wire _2917;
    wire [2:0] _2920;
    wire _2910;
    wire _2911;
    wire _2909;
    wire _2912;
    wire [2:0] _2922;
    wire _2903;
    wire [2:0] _2908;
    wire _2902;
    wire [2:0] _2923;
    wire [2:0] _86;
    reg [2:0] _2906;
    wire _3068;
    wire _3067;
    wire _3069;
    wire [2:0] _3071;
    wire [2:0] _2941;
    wire _2937;
    wire _2938;
    wire _2935;
    wire _2939;
    wire [2:0] _2942;
    wire _2932;
    wire _2933;
    wire _2931;
    wire _2934;
    wire [2:0] _2944;
    wire _2925;
    wire [2:0] _2930;
    wire _2924;
    wire [2:0] _2945;
    wire [2:0] _87;
    reg [2:0] _2928;
    wire _3063;
    wire _3062;
    wire _3064;
    wire [2:0] _3066;
    wire _3072;
    wire [2:0] _3073;
    wire _3086;
    wire [2:0] _3087;
    wire [2:0] _2963;
    wire _2959;
    wire _2960;
    wire _2957;
    wire _2961;
    wire [2:0] _2964;
    wire _2954;
    wire _2955;
    wire _2953;
    wire _2956;
    wire [2:0] _2966;
    wire _2947;
    wire [2:0] _2952;
    wire _2946;
    wire [2:0] _2967;
    wire [2:0] _88;
    reg [2:0] _2950;
    wire _3054;
    wire _3053;
    wire _3055;
    wire [2:0] _3057;
    wire [2:0] _2985;
    wire _2981;
    wire _2982;
    wire _2979;
    wire _2983;
    wire [2:0] _2986;
    wire _2976;
    wire _2977;
    wire _2975;
    wire _2978;
    wire [2:0] _2988;
    wire _2969;
    wire [2:0] _2974;
    wire _2968;
    wire [2:0] _2989;
    wire [2:0] _89;
    reg [2:0] _2972;
    wire _3049;
    wire _3048;
    wire _3050;
    wire [2:0] _3052;
    wire _3058;
    wire [2:0] _3059;
    wire [2:0] _3007;
    wire _3003;
    wire _3004;
    wire _3001;
    wire _3005;
    wire [2:0] _3008;
    wire _2998;
    wire _2999;
    wire _2997;
    wire _3000;
    wire [2:0] _3010;
    wire _2991;
    wire [2:0] _2996;
    wire _2990;
    wire [2:0] _3011;
    wire [2:0] _90;
    reg [2:0] _2994;
    wire _3042;
    wire _3041;
    wire _3043;
    wire [2:0] _3045;
    wire [2:0] _3029;
    wire _3025;
    wire _3026;
    wire _3023;
    wire _3027;
    wire [2:0] _3030;
    wire _3020;
    wire _3021;
    wire _3019;
    wire _3022;
    wire [2:0] _3032;
    wire _3013;
    wire [2:0] _3018;
    wire _3012;
    wire [2:0] _3033;
    wire [2:0] _91;
    reg [2:0] _3016;
    wire _3037;
    wire _3036;
    wire _3038;
    wire [2:0] _3040;
    wire _3046;
    wire [2:0] _3047;
    wire _3060;
    wire [2:0] _3061;
    wire _3088;
    wire [2:0] _3089;
    wire [2:0] _3090;
    wire [2:0] _3139;
    wire [2:0] _3034;
    wire _3140;
    wire [28:0] _3142;
    wire [31:0] _3144;
    wire [47:0] _3148;
    reg [47:0] _3151;
    wire [47:0] _92;
    reg [47:0] _3178;
    wire [2:0] _3171;
    wire [3:0] _2555;
    wire [3:0] _3160;
    wire [3:0] _3161;
    wire [3:0] _3159;
    wire [3:0] _3162;
    wire [3:0] _2212;
    wire _2213;
    wire _2669;
    reg _3154;
    wire _93;
    wire _2670;
    wire _3157;
    wire [3:0] _3163;
    reg [3:0] _3166;
    wire [3:0] _94;
    wire _2556;
    wire _3155;
    wire _96;
    wire _3156;
    wire [2:0] _3172;
    wire [2:0] _97;
    reg [2:0] _3169;
    reg [47:0] _3221;
    wire [4:0] _3428;
    wire _3429;
    wire _3430;
    reg [7:0] _3431;
    wire [4:0] _3422;
    wire _3423;
    wire _3424;
    reg [7:0] _3425;
    wire [4:0] _3416;
    wire _3417;
    wire _3418;
    reg [7:0] _3419;
    wire [4:0] _3410;
    wire _3411;
    wire _3412;
    reg [7:0] _3413;
    wire [4:0] _3404;
    wire _3405;
    wire _3406;
    reg [7:0] _3407;
    wire [4:0] _3398;
    wire _3399;
    wire _3400;
    reg [7:0] _3401;
    wire [4:0] _3392;
    wire _3393;
    wire _3394;
    reg [7:0] _3395;
    wire [4:0] _3386;
    wire _3387;
    wire _3388;
    reg [7:0] _3389;
    wire [4:0] _3380;
    wire _3381;
    wire _3382;
    reg [7:0] _3383;
    wire [4:0] _3374;
    wire _3375;
    wire _3376;
    reg [7:0] _3377;
    wire [4:0] _3368;
    wire _3369;
    wire _3370;
    reg [7:0] _3371;
    wire [4:0] _3362;
    wire _3363;
    wire _3364;
    reg [7:0] _3365;
    wire [4:0] _3356;
    wire _3357;
    wire _3358;
    reg [7:0] _3359;
    wire [4:0] _3350;
    wire _3351;
    wire _3352;
    reg [7:0] _3353;
    wire [4:0] _3344;
    wire _3345;
    wire _3346;
    reg [7:0] _3347;
    wire [4:0] _3338;
    wire _3339;
    wire _3340;
    reg [7:0] _3341;
    wire [4:0] _3332;
    wire _3333;
    wire _3334;
    reg [7:0] _3335;
    wire [4:0] _3326;
    wire _3327;
    wire _3328;
    reg [7:0] _3329;
    wire [4:0] _3320;
    wire _3321;
    wire _3322;
    reg [7:0] _3323;
    wire [4:0] _3314;
    wire _3315;
    wire _3316;
    reg [7:0] _3317;
    wire [4:0] _3308;
    wire _3309;
    wire _3310;
    reg [7:0] _3311;
    wire [4:0] _3302;
    wire _3303;
    wire _3304;
    reg [7:0] _3305;
    wire [4:0] _3296;
    wire _3297;
    wire _3298;
    reg [7:0] _3299;
    wire [4:0] _3290;
    wire _3291;
    wire _3292;
    reg [7:0] _3293;
    wire [4:0] _3284;
    wire _3285;
    wire _3286;
    reg [7:0] _3287;
    wire [4:0] _3278;
    wire _3279;
    wire _3280;
    reg [7:0] _3281;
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
    wire _3249;
    wire _3250;
    reg [7:0] _3251;
    wire [4:0] _3230;
    wire [4:0] _3231;
    wire [4:0] _100;
    reg [4:0] _3228;
    wire _3243;
    wire _3244;
    reg [7:0] _3245;
    wire [4:0] _3238;
    wire [4:0] _3239;
    wire [4:0] _101;
    reg [4:0] _3236;
    reg [7:0] _3432;
    wire [31:0] _3433;
    wire [31:0] _3434;
    wire [31:0] _105;
    reg [31:0] ts_reg;
    wire [1:0] _3436;
    wire [1:0] _3145;
    wire [1:0] _3147;
    reg [1:0] _3437;
    reg _3440;
    reg [1:0] _3443;
    reg _3446;
    wire _3447;
    wire _3448;
    wire _3449;
    wire [7:0] _3590;
    wire [7:0] _3591;
    wire [7:0] _3471;
    wire [7:0] _3469;
    wire [7:0] _3468;
    wire [7:0] _3467;
    wire [7:0] _3466;
    reg [7:0] _3470;
    wire [7:0] _3472;
    wire [7:0] _3473;
    wire [7:0] _3464;
    wire [7:0] _3465;
    wire [7:0] _3474;
    wire [7:0] _3508;
    wire [7:0] _3509;
    wire [7:0] _3511;
    wire [7:0] _3513;
    wire [7:0] _115;
    reg [7:0] f_poe;
    wire [7:0] _3592;
    wire [7:0] _118;
    wire [7:0] _5728;
    wire _3587;
    wire _3586;
    wire _3584;
    wire _3585;
    wire _3583;
    wire _3582;
    wire _3581;
    wire [2:0] _3580;
    reg _3588;
    wire _3578;
    wire _3577;
    wire _3575;
    wire _3576;
    wire _3574;
    wire _3573;
    wire _3572;
    wire [2:0] _3571;
    reg _3579;
    wire _3569;
    wire _3568;
    wire _3566;
    wire _3567;
    wire _3565;
    wire _3564;
    wire _3563;
    wire [2:0] _3562;
    reg _3570;
    wire _3560;
    wire _3559;
    wire _3557;
    wire _3558;
    wire _3556;
    wire _3555;
    wire _3554;
    wire [2:0] _3553;
    reg _3561;
    wire _3551;
    wire _3550;
    wire _3548;
    wire _3549;
    wire _3547;
    wire _3546;
    wire _3545;
    wire [2:0] _3544;
    reg _3552;
    wire _3542;
    wire _3541;
    wire _3539;
    wire _3540;
    wire _3538;
    wire _3537;
    wire _3536;
    wire [2:0] _3535;
    reg _3543;
    wire _3533;
    wire _3532;
    wire _3530;
    wire _3531;
    wire _3529;
    wire _3528;
    wire _3527;
    wire [2:0] _3526;
    reg _3534;
    wire _3524;
    wire _3523;
    wire _3521;
    wire _3522;
    wire _3520;
    wire _3519;
    wire [2:0] _5720;
    wire _5717;
    wire [1:0] _5718;
    wire [3:0] _5719;
    wire [6:0] _5721;
    wire [7:0] _5722;
    wire [7:0] _5723;
    wire _3505;
    wire _3504;
    wire _3503;
    wire _3501;
    wire _3502;
    wire _3499;
    wire _3500;
    wire _3496;
    wire _3497;
    wire _3498;
    wire _3493;
    wire _3494;
    wire _3495;
    wire _3490;
    wire _3489;
    wire _3491;
    wire _3488;
    wire _3492;
    wire [7:0] _3506;
    wire _3475;
    wire _3481;
    wire [7:0] _3507;
    wire [7:0] _5715;
    wire [7:0] _5711;
    wire [7:0] _5709;
    wire [7:0] _5708;
    wire [7:0] _5707;
    wire [7:0] _5706;
    reg [7:0] _5710;
    wire [7:0] _5712;
    wire [7:0] _5713;
    wire [7:0] _3462;
    wire [7:0] _3460;
    wire [7:0] _3459;
    wire [7:0] _3458;
    wire [7:0] _3457;
    reg [7:0] _3461;
    wire [7:0] _3463;
    wire [7:0] _5704;
    wire [7:0] _5705;
    wire [7:0] _5714;
    wire [7:0] _5716;
    wire [7:0] _5724;
    wire _3451;
    wire _3452;
    wire _3453;
    wire [7:0] _5725;
    wire [6:0] _2341;
    wire _2342;
    wire [6:0] _2339;
    wire _2340;
    wire _2343;
    wire [31:0] _120;
    wire [31:0] _5697;
    wire [31:0] _3707;
    wire [30:0] _3705;
    wire [31:0] _3706;
    wire [31:0] _3708;
    wire [30:0] _3702;
    wire [31:0] _3703;
    wire [30:0] _3695;
    wire [31:0] _3696;
    wire [31:0] _3698;
    wire [30:0] _3692;
    wire [31:0] _3693;
    wire [30:0] _3685;
    wire [31:0] _3686;
    wire [31:0] _3688;
    wire [30:0] _3682;
    wire [31:0] _3683;
    wire [30:0] _3675;
    wire [31:0] _3676;
    wire [31:0] _3678;
    wire [30:0] _3672;
    wire [31:0] _3673;
    wire [30:0] _3665;
    wire [31:0] _3666;
    wire [31:0] _3668;
    wire [30:0] _3662;
    wire [31:0] _3663;
    wire [30:0] _3655;
    wire [31:0] _3656;
    wire [31:0] _3658;
    wire [30:0] _3652;
    wire [31:0] _3653;
    wire [30:0] _3645;
    wire [31:0] _3646;
    wire [31:0] _3648;
    wire [30:0] _3642;
    wire [31:0] _3643;
    wire [30:0] _3635;
    wire [31:0] _3636;
    wire [31:0] _3638;
    wire [30:0] _3632;
    wire [31:0] _3633;
    wire [7:0] _3626;
    wire [7:0] _3625;
    wire [7:0] _3624;
    wire [7:0] _3623;
    wire [7:0] _3622;
    wire [7:0] _3621;
    wire [7:0] _3620;
    wire [7:0] _3619;
    wire [7:0] _3618;
    wire [7:0] _3617;
    wire [7:0] _3616;
    wire [7:0] _3615;
    wire [7:0] _3614;
    wire [7:0] _3613;
    wire [7:0] _3612;
    wire [7:0] _3611;
    wire [12:0] _3608;
    wire [12:0] _3609;
    wire [3:0] _3610;
    reg [7:0] _3627;
    wire [23:0] _3607;
    wire [31:0] _3628;
    wire _3605;
    wire _3606;
    wire [31:0] _3710;
    wire [31:0] _3600;
    wire [31:0] _3711;
    wire [31:0] _121;
    reg [31:0] _3598;
    wire [31:0] _3629;
    wire _3630;
    wire [31:0] _3639;
    wire _3640;
    wire [31:0] _3649;
    wire _3650;
    wire [31:0] _3659;
    wire _3660;
    wire [31:0] _3669;
    wire _3670;
    wire [31:0] _3679;
    wire _3680;
    wire [31:0] _3689;
    wire _3690;
    wire [31:0] _3699;
    wire _3700;
    wire [31:0] _3709;
    wire [31:0] _5698;
    wire f_sw_match;
    wire _5700;
    wire _5702;
    wire _5691;
    wire _5692;
    wire _5694;
    wire _5696;
    wire f_sw_last;
    wire _5687;
    wire _123;
    wire _5681;
    wire _5682;
    wire _5683;
    wire _5684;
    wire _5689;
    wire _3594;
    wire [1:0] _5673;
    wire [1:0] _5669;
    wire [1:0] _2532;
    wire _5660;
    wire [1:0] _5662;
    wire _5659;
    wire [1:0] _5664;
    wire _5658;
    wire [1:0] _5666;
    wire [1:0] _5667;
    wire [7:0] _2145;
    wire _2147;
    wire _2138;
    wire [15:0] _2133;
    wire _2134;
    wire _2135;
    wire _2132;
    wire _2136;
    wire _2139;
    wire [3:0] _2129;
    wire _2131;
    wire _2140;
    wire _2127;
    wire _2123;
    wire _2124;
    wire _2121;
    wire _2125;
    wire _2128;
    wire _2119;
    wire [15:0] _2114;
    wire _2115;
    wire _2109;
    wire _2116;
    wire _2107;
    wire _2117;
    wire _2120;
    wire [1:0] _2106;
    reg _2141;
    wire _2105;
    wire _2142;
    wire _2098;
    wire _2097;
    wire _2099;
    wire _2100;
    wire _2101;
    wire [3:0] _2095;
    reg _2102;
    wire _2103;
    wire [15:0] _2090;
    wire _2092;
    wire [16:0] _2085;
    wire [15:0] _2081;
    wire [16:0] _2082;
    wire [16:0] _2083;
    reg [16:0] _2086;
    wire _2087;
    wire _2088;
    wire [15:0] _2077;
    wire _2079;
    wire [13:0] _2030;
    wire [16:0] _2070;
    wire [15:0] _2028;
    wire [16:0] _2029;
    wire [16:0] _2071;
    reg [16:0] _2074;
    wire [16:0] _2026;
    wire _2075;
    wire _2076;
    wire _2080;
    wire _2089;
    wire [1:0] _2022;
    reg [15:0] _2023;
    wire _2025;
    wire _2093;
    wire [7:0] _2016;
    wire _2018;
    wire _2019;
    wire _2015;
    wire _2020;
    wire [7:0] _2009;
    wire [7:0] _2007;
    wire [7:0] _2008;
    wire [7:0] _2010;
    wire _2012;
    wire _2013;
    wire _2021;
    wire _2094;
    wire _2104;
    wire _2143;
    wire _2144;
    wire _2148;
    wire f_fire3;
    wire [7:0] _1682;
    wire _1684;
    wire _1670;
    wire _1666;
    wire _1667;
    wire _1664;
    wire _1668;
    wire _1671;
    wire [3:0] _1661;
    wire _1663;
    wire _1672;
    wire _1656;
    wire _1652;
    wire _1653;
    wire _1650;
    wire _1654;
    wire _1657;
    wire _1648;
    wire [15:0] _1643;
    wire _1644;
    wire _1638;
    wire _1645;
    wire _1636;
    wire _1646;
    wire _1649;
    wire [1:0] _1635;
    reg _1673;
    wire _1634;
    wire _1674;
    wire _1586;
    wire _1585;
    wire _1587;
    wire _1591;
    wire _1592;
    wire [3:0] _1583;
    reg _1626;
    wire _1627;
    wire [15:0] _1578;
    wire _1580;
    wire [15:0] _1569;
    wire [16:0] _1570;
    wire [16:0] _1571;
    reg [16:0] _1574;
    wire _1575;
    wire _1576;
    wire [15:0] _1565;
    wire _1567;
    wire [16:0] _1558;
    wire [15:0] _1318;
    wire [16:0] _1319;
    wire [16:0] _1559;
    reg [16:0] _1562;
    wire [16:0] _1299;
    wire _1563;
    wire _1564;
    wire _1568;
    wire _1577;
    wire [1:0] _1286;
    reg [15:0] _1296;
    wire _1298;
    wire _1581;
    wire [7:0] _1280;
    wire _1282;
    wire _1283;
    wire _1271;
    wire _1284;
    wire [7:0] _1264;
    wire [7:0] _1262;
    wire [7:0] _1263;
    wire [7:0] _1265;
    wire _1267;
    wire [127:0] _1245;
    wire [2:0] _5643;
    wire [2:0] _5639;
    wire _5634;
    wire [2:0] _5636;
    wire [7:0] _2523;
    wire _2525;
    wire _2526;
    wire _2521;
    wire _2522;
    wire f_unexp_now;
    wire _3715;
    wire _3716;
    wire _3718;
    wire _3719;
    wire _3714;
    wire _3712;
    wire _3720;
    wire _124;
    reg _2518;
    wire _2519;
    wire [15:0] _5628;
    wire [15:0] _5624;
    wire [15:0] _5625;
    wire _5621;
    wire _5622;
    wire _5623;
    wire [15:0] _5626;
    wire [2:0] _4161;
    wire [2:0] _4159;
    wire [2:0] _4158;
    wire [2:0] _4157;
    wire [2:0] _4156;
    wire [7:0] _2001;
    wire _2003;
    wire _1994;
    wire _1990;
    wire _1991;
    wire _1988;
    wire _1992;
    wire _1995;
    wire [3:0] _1985;
    wire _1987;
    wire _1996;
    wire _1983;
    wire _1979;
    wire _1980;
    wire _1977;
    wire _1981;
    wire _1984;
    wire _1975;
    wire [15:0] _1970;
    wire _1971;
    wire _1965;
    wire _1972;
    wire _1963;
    wire _1973;
    wire _1976;
    wire [1:0] _1962;
    reg _1997;
    wire _1961;
    wire _1998;
    wire _1954;
    wire _1953;
    wire _1955;
    wire _1956;
    wire _1957;
    wire [3:0] _1951;
    reg _1958;
    wire _1959;
    wire [15:0] _1946;
    wire _1948;
    wire [15:0] _1937;
    wire [16:0] _1938;
    wire [16:0] _1939;
    reg [16:0] _1942;
    wire _1943;
    wire _1944;
    wire [15:0] _1933;
    wire _1935;
    wire [16:0] _1926;
    wire [15:0] _1884;
    wire [16:0] _1885;
    wire [16:0] _1927;
    reg [16:0] _1930;
    wire [16:0] _1882;
    wire _1931;
    wire _1932;
    wire _1936;
    wire _1945;
    wire [1:0] _1878;
    reg [15:0] _1879;
    wire _1881;
    wire _1949;
    wire [7:0] _1872;
    wire _1874;
    wire _1875;
    wire _1871;
    wire _1876;
    wire [7:0] _1865;
    wire [7:0] _1863;
    wire [7:0] _1864;
    wire [7:0] _1866;
    wire _1868;
    wire _1869;
    wire _1877;
    wire _1950;
    wire _1960;
    wire _1999;
    wire _2000;
    wire _2004;
    wire f_fire2;
    wire [1:0] _2154;
    wire _1716;
    wire [7:0] f_chgmask3;
    wire f_valid3;
    wire [7:0] _1706;
    wire [7:0] f_chgmask2;
    wire f_valid2;
    wire [7:0] _1700;
    wire [7:0] _1694;
    wire [7:0] f_chgmask0;
    wire [7:0] _1688;
    wire [7:0] f_watch;
    wire [7:0] _1689;
    wire [7:0] _1695;
    wire [7:0] _1701;
    wire [7:0] f_relevant;
    wire [7:0] _1708;
    wire _1710;
    wire _1711;
    wire f_amb_now;
    wire _1713;
    wire _1717;
    wire [7:0] _1680;
    wire [7:0] _3725;
    wire [7:0] _3726;
    wire _3722;
    wire [7:0] _3724;
    wire _3721;
    wire [7:0] _3727;
    wire [7:0] _3729;
    wire [7:0] _125;
    reg [7:0] _1679;
    wire [7:0] f_multi_eff;
    wire [7:0] _1857;
    wire _1859;
    wire _1850;
    wire _1846;
    wire _1847;
    wire _1844;
    wire _1848;
    wire _1851;
    wire [15:0] _1659;
    wire _3734;
    wire _3733;
    wire _3735;
    wire _3732;
    wire _3736;
    wire _3731;
    wire _3737;
    wire [14:0] _3730;
    wire [15:0] _3738;
    wire [15:0] _126;
    reg [15:0] _1660;
    wire [3:0] _1841;
    wire _1843;
    wire _1852;
    wire _1839;
    wire _1835;
    wire _1836;
    wire _1833;
    wire _1837;
    wire _1840;
    wire _1831;
    wire [15:0] _1826;
    wire _1827;
    wire _1821;
    wire _1828;
    wire _1819;
    wire _1829;
    wire _1832;
    wire [1:0] _1818;
    reg _1853;
    wire [1:0] _128;
    wire [1:0] _3739;
    wire [1:0] _129;
    reg [1:0] _1631;
    wire _1633;
    wire _1817;
    wire _1854;
    wire _3743;
    wire _3741;
    wire _3744;
    wire _3746;
    wire _3748;
    wire _130;
    reg _984;
    wire [15:0] _3755;
    wire [15:0] _3756;
    wire _3758;
    wire _3749;
    wire _3759;
    wire _3761;
    wire _3762;
    wire _3763;
    wire _3764;
    wire _3766;
    wire _3768;
    wire _131;
    reg _981;
    wire [15:0] _133;
    wire [15:0] _135;
    wire [15:0] _3806;
    wire [15:0] _3807;
    wire [15:0] _3808;
    wire _3810;
    wire _3781;
    wire _3782;
    wire _3784;
    wire _3785;
    wire _3786;
    wire _3787;
    wire _3789;
    wire _136;
    reg g_crc_bad;
    wire _3783;
    wire _3800;
    wire [5:0] _3798;
    wire _3799;
    wire _3801;
    wire _3802;
    wire _3803;
    wire _3804;
    wire _3805;
    wire _3793;
    wire _3791;
    wire _3790;
    wire _3792;
    wire _3794;
    wire _137;
    reg g_resid_chk;
    wire _3811;
    wire _3813;
    wire _3815;
    wire _138;
    reg _978;
    wire _3819;
    wire _3817;
    wire _3820;
    wire _3822;
    wire _3824;
    wire _139;
    reg _994;
    wire [15:0] _3831;
    wire [15:0] _3832;
    wire _3834;
    wire _3825;
    wire _3835;
    wire _3837;
    wire _3838;
    wire _3839;
    wire _3840;
    wire _3842;
    wire _3844;
    wire _140;
    reg _991;
    wire [15:0] _142;
    wire [15:0] _144;
    wire [15:0] _3882;
    wire [15:0] _3883;
    wire [15:0] _3884;
    wire _3886;
    wire _3857;
    wire _3858;
    wire _3860;
    wire _3861;
    wire _3862;
    wire _3863;
    wire _3865;
    wire _145;
    reg g_crc_bad_0;
    wire _3859;
    wire _3876;
    wire _3875;
    wire _3877;
    wire _3878;
    wire _3879;
    wire _3880;
    wire _3881;
    wire _3869;
    wire _3867;
    wire _3866;
    wire _3868;
    wire _3870;
    wire _146;
    reg g_resid_chk_0;
    wire _3887;
    wire _3889;
    wire _3891;
    wire _147;
    reg _988;
    wire [7:0] _149;
    wire [6:0] _1624;
    wire [6:0] _1623;
    wire _1625;
    wire _1621;
    wire _1619;
    wire _1617;
    wire _1615;
    wire _1613;
    wire _1611;
    wire _1609;
    wire _1608;
    wire _1610;
    wire _1612;
    wire _1614;
    wire _1616;
    wire _1618;
    wire _1620;
    wire f_flag6;
    wire [5:0] _1079;
    wire [5:0] _3908;
    wire [5:0] _3904;
    wire [5:0] _3902;
    wire [5:0] _3905;
    wire _3223;
    wire _3232;
    wire _151;
    wire _3233;
    wire _3224;
    wire _3898;
    wire _3894;
    wire _3892;
    wire _3893;
    wire _3895;
    wire _3899;
    wire f_rx_push;
    wire _3225;
    wire _3900;
    wire [5:0] _3906;
    reg [5:0] _3909;
    wire [5:0] _153;
    wire _1080;
    wire _1605;
    wire [6:0] _4129;
    wire [7:0] _4130;
    wire _4127;
    wire _4126;
    wire _4125;
    wire _4124;
    wire _4123;
    wire _4122;
    wire _4121;
    wire _4120;
    wire [7:0] _4128;
    wire [7:0] _4119;
    reg [7:0] _4131;
    wire [7:0] _4132;
    wire [7:0] _154;
    reg [7:0] _1600;
    wire _1601;
    wire [7:0] _4143;
    wire [7:0] _4142;
    wire [7:0] _4141;
    wire [1:0] _4138;
    wire [1:0] _4136;
    wire [1:0] _4135;
    wire [1:0] _4134;
    wire [1:0] _4133;
    reg [1:0] _4137;
    wire [1:0] _4139;
    reg [7:0] _4144;
    wire [7:0] _4145;
    wire [7:0] _155;
    reg [7:0] _1595;
    wire _1597;
    wire f_tx_head_mark;
    wire _4152;
    wire _4154;
    wire _4149;
    wire _4147;
    wire _4150;
    wire _4151;
    wire _4155;
    wire _156;
    reg f_tx_last;
    wire _1810;
    wire _1809;
    wire _1811;
    wire _1812;
    wire _1813;
    wire [3:0] _1807;
    reg _1814;
    wire _1815;
    wire [15:0] _1802;
    wire _1804;
    wire [15:0] _1793;
    wire [16:0] _1794;
    wire [16:0] _1795;
    reg [16:0] _1798;
    wire _1799;
    wire _1800;
    wire [15:0] _1789;
    wire _1791;
    wire [16:0] _1782;
    wire [15:0] _1740;
    wire [16:0] _1741;
    wire [16:0] _1783;
    reg [16:0] _1786;
    wire [16:0] _1738;
    wire _1787;
    wire _1788;
    wire _1792;
    wire _1801;
    wire [15:0] _4176;
    wire [15:0] _4170;
    wire _4166;
    wire _4167;
    wire _4168;
    wire [15:0] _4171;
    wire _4163;
    wire _4164;
    wire [15:0] _4177;
    wire [15:0] _4179;
    wire [15:0] _157;
    reg [15:0] _1295;
    wire _2061;
    wire [2:0] _2063;
    wire _2058;
    wire [2:0] _2060;
    wire _2064;
    wire [2:0] _2065;
    wire _2053;
    wire [2:0] _2055;
    wire _2050;
    wire [2:0] _2052;
    wire _2056;
    wire [2:0] _2057;
    wire _2066;
    wire [2:0] _2067;
    wire _2043;
    wire [2:0] _2045;
    wire _2040;
    wire [2:0] _2042;
    wire _2046;
    wire [2:0] _2047;
    wire _2035;
    wire [2:0] _2037;
    wire [111:0] _2027;
    wire [7:0] _2031;
    wire _2032;
    wire [2:0] _2034;
    wire _2038;
    wire [2:0] _2039;
    wire _2048;
    wire [2:0] _2049;
    wire _2068;
    wire [2:0] _2069;
    reg [2:0] f_adjage3;
    wire _1917;
    wire [2:0] _1919;
    wire _1914;
    wire [2:0] _1916;
    wire _1920;
    wire [2:0] _1921;
    wire _1909;
    wire [2:0] _1911;
    wire _1906;
    wire [2:0] _1908;
    wire _1912;
    wire [2:0] _1913;
    wire _1922;
    wire [2:0] _1923;
    wire _1899;
    wire [2:0] _1901;
    wire _1896;
    wire [2:0] _1898;
    wire _1902;
    wire [2:0] _1903;
    wire _1891;
    wire [2:0] _1893;
    wire [111:0] _1883;
    wire [7:0] _1887;
    wire _1888;
    wire [2:0] _1890;
    wire _1894;
    wire [2:0] _1895;
    wire _1904;
    wire [2:0] _1905;
    wire _1924;
    wire [2:0] _1925;
    reg [2:0] f_adjage2;
    wire _1773;
    wire [2:0] _1775;
    wire _1770;
    wire [2:0] _1772;
    wire _1776;
    wire [2:0] _1777;
    wire _1765;
    wire [2:0] _1767;
    wire _1762;
    wire [2:0] _1764;
    wire _1768;
    wire [2:0] _1769;
    wire _1778;
    wire [2:0] _1779;
    wire _1755;
    wire [2:0] _1757;
    wire _1752;
    wire [2:0] _1754;
    wire _1758;
    wire [2:0] _1759;
    wire _1747;
    wire [2:0] _1749;
    wire [111:0] _1739;
    wire [7:0] _1743;
    wire _1744;
    wire [2:0] _1746;
    wire _1750;
    wire [2:0] _1751;
    wire _1760;
    wire [2:0] _1761;
    wire _1780;
    wire [2:0] _1781;
    reg [2:0] f_adjage1;
    wire [2:0] _1548;
    wire [2:0] _1545;
    wire _4181;
    wire [2:0] _4183;
    wire _4180;
    wire [2:0] _4184;
    wire [2:0] _158;
    reg [2:0] f_tage0;
    wire _1540;
    wire _1541;
    wire _1535;
    wire _1542;
    wire _1543;
    wire [2:0] _1546;
    wire _1532;
    wire _1533;
    wire _1531;
    wire _1534;
    wire [2:0] _1549;
    wire _1528;
    wire _1529;
    wire [2:0] _1550;
    wire _1526;
    wire [2:0] _1551;
    wire [2:0] _1522;
    wire [2:0] _1519;
    wire _4186;
    wire [2:0] _4188;
    wire _4185;
    wire [2:0] _4189;
    wire [2:0] _159;
    reg [2:0] f_tage1;
    wire _1514;
    wire _1515;
    wire _1509;
    wire _1516;
    wire _1517;
    wire [2:0] _1520;
    wire _1506;
    wire _1507;
    wire _1505;
    wire _1508;
    wire [2:0] _1523;
    wire _1502;
    wire _1503;
    wire [2:0] _1524;
    wire _1500;
    wire [2:0] _1525;
    wire _1552;
    wire [2:0] _1553;
    wire [2:0] _1494;
    wire [2:0] _1491;
    wire _4191;
    wire [2:0] _4193;
    wire _4190;
    wire [2:0] _4194;
    wire [2:0] _160;
    reg [2:0] f_tage2;
    wire _1486;
    wire _1487;
    wire _1481;
    wire _1488;
    wire _1489;
    wire [2:0] _1492;
    wire _1478;
    wire _1479;
    wire _1477;
    wire _1480;
    wire [2:0] _1495;
    wire _1474;
    wire _1475;
    wire [2:0] _1496;
    wire _1472;
    wire [2:0] _1497;
    wire [2:0] _1468;
    wire [2:0] _1465;
    wire _4196;
    wire [2:0] _4198;
    wire _4195;
    wire [2:0] _4199;
    wire [2:0] _161;
    reg [2:0] f_tage3;
    wire _1460;
    wire _1461;
    wire _1455;
    wire _1462;
    wire _1463;
    wire [2:0] _1466;
    wire _1452;
    wire _1453;
    wire _1451;
    wire _1454;
    wire [2:0] _1469;
    wire _1448;
    wire _1449;
    wire [2:0] _1470;
    wire _1446;
    wire [2:0] _1471;
    wire _1498;
    wire [2:0] _1499;
    wire _1554;
    wire [2:0] _1555;
    wire [2:0] _1438;
    wire [2:0] _1435;
    wire _4201;
    wire [2:0] _4203;
    wire _4200;
    wire [2:0] _4204;
    wire [2:0] _162;
    reg [2:0] f_tage4;
    wire _1430;
    wire _1431;
    wire _1425;
    wire _1432;
    wire _1433;
    wire [2:0] _1436;
    wire _1422;
    wire _1423;
    wire _1421;
    wire _1424;
    wire [2:0] _1439;
    wire _1418;
    wire _1419;
    wire [2:0] _1440;
    wire _1416;
    wire [2:0] _1441;
    wire [2:0] _1412;
    wire [2:0] _1409;
    wire _4206;
    wire [2:0] _4208;
    wire _4205;
    wire [2:0] _4209;
    wire [2:0] _163;
    reg [2:0] f_tage5;
    wire _1404;
    wire _1405;
    wire _1399;
    wire _1406;
    wire _1407;
    wire [2:0] _1410;
    wire _1396;
    wire _1397;
    wire _1395;
    wire _1398;
    wire [2:0] _1413;
    wire _1392;
    wire _1393;
    wire [2:0] _1414;
    wire _1390;
    wire [2:0] _1415;
    wire _1442;
    wire [2:0] _1443;
    wire [2:0] _1384;
    wire [2:0] _1381;
    wire _4211;
    wire [2:0] _4213;
    wire _4210;
    wire [2:0] _4214;
    wire [2:0] _164;
    reg [2:0] f_tage6;
    wire _1376;
    wire _1377;
    wire _1371;
    wire _1378;
    wire _1379;
    wire [2:0] _1382;
    wire _1368;
    wire _1369;
    wire _1367;
    wire _1370;
    wire [2:0] _1385;
    wire _1364;
    wire _1365;
    wire [2:0] _1386;
    wire _1362;
    wire [2:0] _1387;
    wire [2:0] _1358;
    wire [2:0] _1355;
    wire _4216;
    wire [2:0] _4218;
    wire _4215;
    wire [2:0] _4219;
    wire [2:0] _165;
    reg [2:0] f_tage7;
    wire _1336;
    wire _1337;
    wire _1331;
    wire _1338;
    wire _1353;
    wire [2:0] _1356;
    wire _1328;
    wire _1329;
    wire _1327;
    wire _1330;
    wire [2:0] _1359;
    wire _1324;
    wire _1325;
    wire [2:0] _1360;
    wire _4222;
    wire [127:0] _4223;
    wire _4220;
    wire [127:0] _4224;
    wire [127:0] _166;
    reg [127:0] _1255;
    wire _1313;
    wire _1314;
    wire [127:0] _1315;
    wire _4227;
    wire [127:0] _4228;
    wire _4225;
    wire [127:0] _4229;
    wire [127:0] _167;
    reg [127:0] _1252;
    wire _1309;
    wire _1310;
    wire [127:0] _1311;
    wire _4232;
    wire [127:0] _4233;
    wire _4230;
    wire [127:0] _4234;
    wire [127:0] _168;
    reg [127:0] _1249;
    wire _1305;
    wire _1306;
    wire [127:0] _1307;
    wire _5589;
    wire _5590;
    wire _5588;
    wire _5591;
    wire _5583;
    wire [127:0] _170;
    wire [7:0] _5579;
    wire [3:0] _5576;
    wire _5578;
    wire [7:0] _5580;
    wire [7:0] _5574;
    wire [3:0] _5571;
    wire _5573;
    wire [7:0] _5575;
    wire [7:0] _5569;
    wire [3:0] _5567;
    wire [3:0] _5566;
    wire _5568;
    wire [7:0] _5570;
    wire [7:0] _5564;
    wire [3:0] _5562;
    wire [3:0] _5561;
    wire _5563;
    wire [7:0] _5565;
    wire [7:0] _5559;
    wire [3:0] _5557;
    wire [3:0] _5556;
    wire _5558;
    wire [7:0] _5560;
    wire [7:0] _5554;
    wire [3:0] _5552;
    wire [3:0] _5551;
    wire _5553;
    wire [7:0] _5555;
    wire [7:0] _5549;
    wire [3:0] _5547;
    wire [3:0] _5546;
    wire _5548;
    wire [7:0] _5550;
    wire [7:0] _5544;
    wire [3:0] _5542;
    wire [3:0] _5541;
    wire _5543;
    wire [7:0] _5545;
    wire [7:0] _5539;
    wire [3:0] _5536;
    wire _5538;
    wire [7:0] _5540;
    wire [7:0] _5534;
    wire [3:0] _5532;
    wire [3:0] _5531;
    wire _5533;
    wire [7:0] _5535;
    wire [7:0] _5529;
    wire [3:0] _5527;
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
    wire [7:0] _172;
    wire [7:0] _4242;
    wire [7:0] _173;
    reg [7:0] _4241;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _4249;
    wire [7:0] _175;
    reg [7:0] f_pkt_wd1;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _4256;
    wire [7:0] _177;
    reg [7:0] f_pkt_wd0;
    reg [7:0] _5504;
    wire [7:0] _5503;
    wire [3:0] _5501;
    wire [3:0] _5500;
    wire _5502;
    wire [7:0] _5505;
    wire [127:0] _5581;
    wire [127:0] _5582;
    reg [127:0] _5584[0:255];
    wire [1:0] _5497;
    wire [5:0] _179;
    wire [5:0] _4269;
    wire [5:0] _4268;
    wire [5:0] _4267;
    wire [5:0] _4266;
    reg [5:0] _4270;
    wire _4271;
    wire _4272;
    wire [5:0] _4273;
    wire [5:0] _181;
    wire [5:0] _4260;
    wire [5:0] _182;
    reg [5:0] _4259;
    wire [1:0] f_policy;
    wire _4263;
    wire [5:0] _4264;
    wire [5:0] _4265;
    wire [5:0] _4274;
    wire _4261;
    wire [5:0] _4275;
    wire [5:0] _4276;
    wire [5:0] _183;
    reg [5:0] _2234;
    wire [7:0] _5498;
    wire [12:0] _4280;
    wire [12:0] _4278;
    wire [12:0] _4281;
    wire [12:0] _184;
    reg [12:0] f_sw_cnt;
    wire [7:0] _5495;
    wire [7:0] _186;
    reg [11:0] _4697;
    wire [11:0] _4694;
    wire [11:0] _4285;
    wire [11:0] _4286;
    wire [11:0] _187;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _4695;
    wire [11:0] _4691;
    wire [11:0] _4290;
    wire [11:0] _4291;
    wire [11:0] _188;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _4692;
    wire [11:0] _4295;
    wire [11:0] _189;
    reg [11:0] _4294;
    wire [11:0] _4693;
    wire [11:0] _4696;
    wire _2430;
    wire _4360;
    wire _4361;
    wire _4357;
    wire _4358;
    wire _4362;
    wire _4364;
    wire _4237;
    wire [11:0] _191;
    wire [12:0] _2355;
    wire _2358;
    wire _2359;
    wire _193;
    wire _4299;
    wire _194;
    reg _4298;
    wire _4353;
    wire _4354;
    wire _195;
    reg _434;
    wire _4355;
    wire _196;
    wire _2360;
    wire _2361;
    wire _4235;
    wire _198;
    wire _4236;
    wire _4238;
    wire _4366;
    wire _4368;
    wire _199;
    reg _4351;
    wire _4346;
    wire _4347;
    wire _4323;
    wire _4324;
    wire _4325;
    wire _4348;
    wire f_pkt_gh;
    wire _5489;
    wire _5487;
    wire _4318;
    wire _4313;
    wire _5469;
    wire _5470;
    wire _5471;
    wire [1:0] _5474;
    wire _5462;
    wire _5463;
    wire _5464;
    wire _5465;
    wire [1:0] _5467;
    wire [2:0] _5448;
    wire [2:0] _5445;
    wire _5441;
    wire _5439;
    wire _5440;
    wire _5442;
    wire [2:0] _5446;
    wire _5437;
    wire [2:0] _5449;
    wire _5450;
    wire [2:0] _5431;
    wire _5427;
    wire _5425;
    wire _5426;
    wire _5428;
    wire [2:0] _5432;
    wire _5423;
    wire [2:0] _5434;
    wire _5435;
    wire _5451;
    wire _5452;
    wire _5453;
    wire _5419;
    wire _5417;
    wire _5420;
    wire [15:0] _5412;
    wire _5413;
    wire _5410;
    wire _5414;
    wire _5408;
    wire _5409;
    wire _5415;
    wire _5421;
    wire _5454;
    wire [1:0] _5456;
    wire [1:0] _5458;
    wire [1:0] _5404;
    wire _5398;
    wire [1:0] _5400;
    wire [1:0] _5402;
    wire [1:0] _5405;
    wire _4399;
    wire _4400;
    wire _200;
    reg _4371;
    wire _4412;
    wire _4410;
    wire _4411;
    reg _4413;
    wire _4414;
    wire _4415;
    wire _4407;
    wire _4404;
    wire _4401;
    wire _4402;
    wire _4405;
    wire _4406;
    wire _4408;
    wire _4416;
    wire _4418;
    wire _4420;
    wire _4422;
    wire _4424;
    wire _201;
    reg f_lane0_out;
    wire _669;
    wire _670;
    wire _663;
    wire _664;
    wire _660;
    wire _203;
    wire _657;
    wire _658;
    wire _659;
    wire _661;
    wire _665;
    wire _666;
    wire _671;
    wire [1:0] _5407;
    wire _633;
    wire _630;
    wire [13:0] _621;
    wire [15:0] _622;
    wire [14:0] _618;
    wire [15:0] _619;
    wire [15:0] _623;
    wire [14:0] _615;
    wire [15:0] _616;
    wire _613;
    wire [15:0] _624;
    reg [15:0] _627;
    wire _628;
    wire _612;
    wire _629;
    wire _604;
    wire [17:0] _581;
    wire [18:0] _577;
    wire [18:0] _575;
    reg [18:0] _578;
    wire _579;
    wire _580;
    wire [18:0] _582;
    wire [17:0] _573;
    wire _571;
    wire _572;
    wire [18:0] _574;
    wire _583;
    wire [17:0] _568;
    wire _563;
    wire _562;
    wire _564;
    wire [16:0] _558;
    wire _551;
    wire [1:0] _552;
    wire [3:0] _553;
    wire [7:0] _554;
    wire [15:0] _555;
    wire [16:0] _556;
    wire [16:0] _549;
    wire [16:0] _557;
    wire _541;
    wire _5394;
    wire _5391;
    wire _5392;
    wire _5393;
    wire _607;
    wire _608;
    wire [15:0] _548;
    wire [15:0] _5377;
    wire [15:0] _5378;
    wire [15:0] _5379;
    wire [15:0] _5381;
    wire [15:0] _5383;
    wire _4456;
    wire [16:0] _4448;
    reg [16:0] _4451;
    wire [16:0] _4443;
    wire [16:0] _4442;
    wire [16:0] _4444;
    reg [16:0] _4447;
    wire [7:0] _205;
    wire [8:0] _4460;
    wire [7:0] _4462;
    wire [7:0] _4463;
    wire [7:0] _4464;
    wire [7:0] _4466;
    wire [7:0] _206;
    reg [7:0] _4433;
    wire [8:0] _4459;
    wire [8:0] _4461;
    wire _4467;
    wire _4468;
    wire _4469;
    wire _4471;
    wire _207;
    reg g_extra;
    wire [16:0] _4452;
    wire [16:0] _4438;
    wire _4453;
    wire _4436;
    wire _4435;
    wire _4437;
    wire _4454;
    wire _4457;
    wire _4434;
    wire _4458;
    wire [15:0] _5385;
    wire _4429;
    wire _5374;
    wire _5367;
    wire _2278;
    wire _2271;
    wire [2:0] _209;
    wire [2:0] _5356;
    wire [2:0] _5357;
    wire [2:0] _5352;
    wire _5348;
    wire _5346;
    wire _5347;
    wire _5349;
    wire [2:0] _5353;
    wire _5344;
    wire [2:0] _5358;
    wire [2:0] _5359;
    wire [2:0] _5338;
    wire [2:0] _5339;
    wire [2:0] _5334;
    wire _5330;
    wire _5328;
    wire _5329;
    wire _5331;
    wire [2:0] _5335;
    wire _5326;
    wire [2:0] _5340;
    wire [7:0] _4487;
    wire [7:0] _4488;
    wire [7:0] _210;
    reg [7:0] g_lim;
    wire [15:0] _1009;
    wire [15:0] _212;
    wire [14:0] _3829;
    wire [15:0] _3830;
    wire [15:0] _4489;
    wire [15:0] _4490;
    wire [15:0] _4491;
    wire [15:0] _4493;
    wire [15:0] _213;
    reg [15:0] g_sr;
    wire [3:0] _4479;
    wire [3:0] _215;
    wire _4480;
    wire [3:0] _4481;
    wire [7:0] _4483;
    wire [7:0] _4477;
    wire [7:0] _4484;
    wire [15:0] _4485;
    wire _4486;
    wire _4514;
    wire [5:0] _4500;
    wire _4501;
    wire [9:0] _4496;
    wire _4498;
    wire _4494;
    wire _217;
    wire _4495;
    wire _4499;
    wire _4502;
    wire _4504;
    wire _4505;
    wire _4506;
    wire _4507;
    wire _4508;
    wire _4510;
    wire _4512;
    wire _218;
    reg g_len_cap;
    wire _4515;
    wire _4517;
    wire _219;
    reg g_len_known;
    wire [15:0] _1010;
    wire [15:0] _5318;
    wire [15:0] _5319;
    wire [15:0] _5320;
    wire _5293;
    wire _4395;
    wire _4394;
    wire _4393;
    wire _4392;
    wire _4391;
    wire _4390;
    wire _4389;
    wire _4385;
    wire _4384;
    wire _4383;
    wire _4382;
    wire _4381;
    wire _4380;
    wire _4379;
    wire _4528;
    wire _4530;
    wire _4532;
    wire _220;
    reg _4317;
    wire [7:0] _4536;
    wire [7:0] _221;
    reg [7:0] _4535;
    wire [7:0] _222;
    wire _4372;
    wire _4373;
    wire [7:0] _4374;
    wire _223;
    wire _2276;
    wire [5:0] _5194;
    wire [5:0] _5192;
    wire [5:0] _5195;
    wire _1082;
    wire _3921;
    wire _3918;
    wire _225;
    wire _3919;
    wire _5188;
    wire _1192;
    wire _1193;
    wire _1186;
    wire [2:0] _1180;
    wire _1175;
    wire g_tx_bit;
    wire _1176;
    wire _1177;
    wire _1178;
    wire [2:0] _1181;
    wire _1183;
    wire _1184;
    wire _1149;
    wire _1185;
    wire _1187;
    reg _1190;
    wire _1142;
    wire [5:0] _1133;
    wire _1134;
    wire _1135;
    wire [9:0] _1129;
    wire _1131;
    wire _1132;
    wire _1136;
    wire _5176;
    wire _5177;
    wire _5178;
    wire [1:0] _5181;
    wire _5169;
    wire _5170;
    wire _5171;
    wire _5172;
    wire [1:0] _5174;
    wire [2:0] _5155;
    wire [2:0] _5152;
    wire _5148;
    wire _5146;
    wire _5147;
    wire _5149;
    wire [2:0] _5153;
    wire _5144;
    wire [2:0] _5156;
    wire _5157;
    wire [2:0] _5138;
    wire _5134;
    wire _5132;
    wire _5133;
    wire _5135;
    wire [2:0] _5139;
    wire _5130;
    wire [2:0] _5141;
    wire _5142;
    wire _5158;
    wire _5159;
    wire _5160;
    wire _5126;
    wire _5124;
    wire _5127;
    wire [15:0] _5119;
    wire _5120;
    wire _5117;
    wire _5121;
    wire _5115;
    wire _5116;
    wire _5122;
    wire _5128;
    wire _5161;
    wire [1:0] _5163;
    wire [1:0] _5165;
    wire [1:0] _5111;
    wire _5105;
    wire [1:0] _5107;
    wire [1:0] _5109;
    wire [1:0] _5112;
    wire _4567;
    wire _4568;
    wire _226;
    reg _4539;
    wire _4580;
    wire _4578;
    wire _4579;
    reg _4581;
    wire _4582;
    wire _4583;
    wire _4575;
    wire _4572;
    wire _4569;
    wire _4570;
    wire _4573;
    wire _4574;
    wire _4576;
    wire _4584;
    wire _4586;
    wire _4588;
    wire _4590;
    wire _4592;
    wire _227;
    reg f_lane1_out;
    wire _924;
    wire _925;
    wire _888;
    wire _885;
    wire [13:0] _876;
    wire [15:0] _877;
    wire [14:0] _873;
    wire [15:0] _874;
    wire [15:0] _878;
    wire [14:0] _870;
    wire [15:0] _871;
    wire _868;
    wire [15:0] _879;
    reg [15:0] _882;
    wire _883;
    wire _867;
    wire _884;
    wire _859;
    wire [17:0] _836;
    wire [18:0] _830;
    reg [18:0] _833;
    wire _834;
    wire _835;
    wire [18:0] _837;
    wire [17:0] _828;
    wire _826;
    wire _827;
    wire [18:0] _829;
    wire _838;
    wire [17:0] _823;
    wire _818;
    wire _817;
    wire _819;
    wire [16:0] _813;
    wire _806;
    wire [1:0] _807;
    wire [3:0] _808;
    wire [7:0] _809;
    wire [15:0] _810;
    wire [16:0] _811;
    wire [16:0] _804;
    wire [16:0] _812;
    wire _797;
    wire _5101;
    wire _5098;
    wire _5099;
    wire _5100;
    wire _862;
    wire _863;
    wire [15:0] _803;
    wire [15:0] _5084;
    wire [15:0] _5085;
    wire [15:0] _5086;
    wire [15:0] _5088;
    wire [15:0] _5090;
    wire _4624;
    wire [16:0] _4616;
    reg [16:0] _4619;
    wire [16:0] _4610;
    wire [16:0] _4612;
    reg [16:0] _4615;
    wire [7:0] _229;
    wire [8:0] _4628;
    wire [7:0] _4630;
    wire [7:0] _4631;
    wire [7:0] _4632;
    wire [7:0] _4634;
    wire [7:0] _230;
    reg [7:0] _4601;
    wire [8:0] _4627;
    wire [8:0] _4629;
    wire _4635;
    wire _4636;
    wire _4637;
    wire _4639;
    wire _231;
    reg g_extra_0;
    wire [16:0] _4620;
    wire [16:0] _4606;
    wire _4621;
    wire _4604;
    wire _4603;
    wire _4605;
    wire _4622;
    wire _4625;
    wire _4602;
    wire _4626;
    wire [15:0] _5092;
    wire _4597;
    wire _5081;
    wire _5074;
    wire _2294;
    wire _2287;
    wire [2:0] _233;
    wire [2:0] _5063;
    wire [2:0] _5064;
    wire [2:0] _5059;
    wire _5055;
    wire _5053;
    wire _5054;
    wire _5056;
    wire [2:0] _5060;
    wire _5051;
    wire [2:0] _5065;
    wire [2:0] _5066;
    wire [2:0] _5045;
    wire [2:0] _5046;
    wire [2:0] _5041;
    wire _5037;
    wire _5035;
    wire _5036;
    wire _5038;
    wire [2:0] _5042;
    wire _5033;
    wire [2:0] _5047;
    wire [7:0] _4655;
    wire [7:0] _4656;
    wire [7:0] _234;
    reg [7:0] g_lim_0;
    wire [15:0] _1125;
    wire [15:0] _236;
    wire [14:0] _3753;
    wire [15:0] _3754;
    wire [15:0] _4657;
    wire [15:0] _4658;
    wire [15:0] _4659;
    wire [15:0] _4661;
    wire [15:0] _237;
    reg [15:0] g_sr_0;
    wire [3:0] _4647;
    wire [3:0] _239;
    wire _4648;
    wire [3:0] _4649;
    wire [7:0] _4651;
    wire [5:0] _241;
    wire [7:0] _4645;
    wire [7:0] _4652;
    wire [15:0] _4653;
    wire _4654;
    wire _4682;
    wire [5:0] _4668;
    wire _4669;
    wire [9:0] _4664;
    wire _4666;
    wire _4662;
    wire _243;
    wire _4663;
    wire _4667;
    wire _4670;
    wire _4672;
    wire _4673;
    wire _4674;
    wire _4675;
    wire _4676;
    wire _4678;
    wire _4680;
    wire _244;
    reg g_len_cap_0;
    wire _4683;
    wire _4685;
    wire _245;
    reg g_len_known_0;
    wire [15:0] _1126;
    wire [15:0] _5025;
    wire [15:0] _5026;
    wire [15:0] _5027;
    wire _5000;
    wire _4563;
    wire _4562;
    wire _4561;
    wire _4560;
    wire _4559;
    wire _4558;
    wire _4557;
    wire _4553;
    wire _4552;
    wire _4551;
    wire _4550;
    wire _4549;
    wire _4548;
    wire _4547;
    wire [7:0] _456;
    wire [7:0] _455;
    wire [7:0] _454;
    wire [7:0] _453;
    wire [7:0] _452;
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
    wire [3:0] _4699;
    wire [3:0] _246;
    reg [3:0] _440;
    reg [7:0] _457;
    wire _4344;
    wire _4345;
    wire _2447;
    wire _2448;
    wire [12:0] _2442;
    wire [11:0] _248;
    wire [12:0] _2441;
    wire [12:0] f_pkt_addr1;
    wire _2444;
    wire _2445;
    wire [11:0] _250;
    wire [11:0] _4712;
    wire [11:0] _4713;
    wire [11:0] _4710;
    wire _4708;
    wire [11:0] _4711;
    wire _2436;
    wire f_pkt_wr1;
    wire _4701;
    wire _4703;
    wire _4705;
    wire _251;
    reg f_pkt_wv1;
    wire _2418;
    wire _2438;
    wire _2413;
    wire f_pkt_push1;
    wire _2439;
    wire f_pkt_acc1;
    wire [11:0] _4714;
    wire [11:0] _4716;
    wire [11:0] _252;
    reg [11:0] _427;
    wire _2440;
    wire _2446;
    wire _2449;
    wire _4341;
    wire _4336;
    wire _2315;
    wire _4724;
    wire _4726;
    wire _253;
    reg _4330;
    wire _4326;
    wire _4327;
    wire _4331;
    wire _4332;
    wire _4337;
    wire _4342;
    wire f_pkt_tx_req1;
    wire _4689;
    wire _4750;
    wire [6:0] _422;
    wire _4730;
    wire [6:0] _255;
    wire _4728;
    wire _4731;
    wire [6:0] _4733;
    wire [6:0] _4734;
    wire [6:0] _256;
    reg [6:0] _424;
    wire [12:0] _2357;
    wire _2471;
    wire _2472;
    wire [12:0] _2466;
    wire [11:0] _258;
    wire [12:0] _2465;
    wire [12:0] f_pkt_addr0;
    wire _2468;
    wire _2469;
    wire [11:0] _260;
    wire [11:0] _4740;
    wire [11:0] _4737;
    wire _4735;
    wire [11:0] _4738;
    wire [11:0] _4741;
    wire [11:0] _4743;
    wire [11:0] _261;
    reg [11:0] _430;
    wire _2464;
    wire _2470;
    wire _2473;
    wire [1:0] _4746;
    wire [1:0] _4748;
    wire [1:0] _262;
    reg [1:0] _2434;
    wire _2460;
    wire f_pkt_wr0;
    wire _2458;
    wire _2462;
    wire _2453;
    wire f_pkt_push0;
    wire _2463;
    wire f_pkt_acc0;
    wire _4752;
    wire _4754;
    wire _263;
    reg f_pkt_wv0;
    wire _4321;
    wire _4322;
    wire _4686;
    wire _4687;
    wire _4688;
    wire f_pkt_g1;
    wire _4755;
    wire _4757;
    wire _4759;
    wire _264;
    reg _4340;
    wire [7:0] _4763;
    wire [7:0] _265;
    reg [7:0] _4762;
    wire [7:0] _266;
    wire _4113;
    wire _4114;
    wire [8:0] _4111;
    reg [8:0] _4115;
    wire _4107;
    wire _4108;
    reg [8:0] _4109;
    wire _4101;
    wire _4102;
    reg [8:0] _4103;
    wire _4095;
    wire _4096;
    reg [8:0] _4097;
    wire _4089;
    wire _4090;
    reg [8:0] _4091;
    wire _4083;
    wire _4084;
    reg [8:0] _4085;
    wire _4077;
    wire _4078;
    reg [8:0] _4079;
    wire _4071;
    wire _4072;
    reg [8:0] _4073;
    wire _4065;
    wire _4066;
    reg [8:0] _4067;
    wire _4059;
    wire _4060;
    reg [8:0] _4061;
    wire _4053;
    wire _4054;
    reg [8:0] _4055;
    wire _4047;
    wire _4048;
    reg [8:0] _4049;
    wire _4041;
    wire _4042;
    reg [8:0] _4043;
    wire _4035;
    wire _4036;
    reg [8:0] _4037;
    wire _4029;
    wire _4030;
    reg [8:0] _4031;
    wire _4023;
    wire _4024;
    reg [8:0] _4025;
    wire _4017;
    wire _4018;
    reg [8:0] _4019;
    wire _4011;
    wire _4012;
    reg [8:0] _4013;
    wire _4005;
    wire _4006;
    reg [8:0] _4007;
    wire _3999;
    wire _4000;
    reg [8:0] _4001;
    wire _3993;
    wire _3994;
    reg [8:0] _3995;
    wire _3987;
    wire _3988;
    reg [8:0] _3989;
    wire _3981;
    wire _3982;
    reg [8:0] _3983;
    wire _3975;
    wire _3976;
    reg [8:0] _3977;
    wire _3969;
    wire _3970;
    reg [8:0] _3971;
    wire _3963;
    wire _3964;
    reg [8:0] _3965;
    wire _3957;
    wire _3958;
    reg [8:0] _3959;
    wire _3951;
    wire _3952;
    reg [8:0] _3953;
    wire _3945;
    wire _3946;
    reg [8:0] _3947;
    wire _3939;
    wire _3940;
    reg [8:0] _3941;
    wire _3933;
    wire _3934;
    reg [8:0] _3935;
    wire [4:0] _4765;
    wire [4:0] _4766;
    wire [4:0] _267;
    reg [4:0] _3925;
    wire _3927;
    wire _3928;
    wire _4773;
    wire [7:0] _4774;
    wire [7:0] _4772;
    wire [7:0] _4775;
    wire [7:0] _268;
    reg [7:0] _4771;
    wire [7:0] _4897;
    wire [7:0] _4844;
    wire [7:0] _4842;
    wire [7:0] _4845;
    wire [7:0] _269;
    reg [7:0] _4780;
    wire _4833;
    wire [7:0] _4835;
    wire _4831;
    wire [7:0] _4832;
    wire [7:0] _4836;
    wire [1:0] _4826;
    wire [7:0] _4828;
    wire [1:0] _4824;
    wire [7:0] _4825;
    wire [7:0] _4829;
    wire [2:0] _4819;
    wire [7:0] _4821;
    wire [2:0] _4817;
    wire [7:0] _4818;
    wire [7:0] _4822;
    wire [3:0] _4812;
    wire [7:0] _4814;
    wire [3:0] _4810;
    wire [7:0] _4811;
    wire [7:0] _4815;
    wire [4:0] _4805;
    wire [7:0] _4807;
    wire [4:0] _4803;
    wire [7:0] _4804;
    wire [7:0] _4808;
    wire [5:0] _4798;
    wire [7:0] _4800;
    wire [5:0] _4796;
    wire [7:0] _4797;
    wire [7:0] _4801;
    wire [6:0] _4791;
    wire [7:0] _4793;
    wire [6:0] _4789;
    wire [7:0] _4790;
    wire [7:0] _4794;
    wire _4849;
    wire _4851;
    wire _4847;
    wire _4853;
    wire _4854;
    wire _270;
    reg f_rx_msb;
    wire [7:0] _4787;
    wire [3:0] _4782;
    wire [2:0] _4783;
    reg [7:0] _4837;
    wire [6:0] _4866;
    wire [7:0] _4867;
    wire [6:0] _4864;
    wire _4862;
    wire _4861;
    wire _4860;
    wire _4859;
    wire _4858;
    wire _4857;
    wire _4856;
    wire _4855;
    reg _4863;
    wire [7:0] _4865;
    reg [7:0] _4868;
    wire [7:0] _4869;
    wire [7:0] _271;
    reg [7:0] f_rx_sr;
    wire [7:0] _4838;
    reg [7:0] f_eng_d;
    wire _4843;
    wire _4894;
    wire _4776;
    wire _4777;
    wire _4892;
    wire [3:0] _4887;
    wire _4884;
    wire _4885;
    wire [3:0] _4888;
    wire [3:0] _4880;
    wire _4877;
    wire _4878;
    wire [3:0] _4881;
    wire _4873;
    wire [3:0] _4875;
    wire _4871;
    wire [3:0] _4882;
    wire _4870;
    wire [3:0] _4889;
    wire [3:0] _4890;
    wire [3:0] _272;
    reg [3:0] f_rx_n;
    wire _2182;
    wire _2183;
    wire [2:0] _2173;
    wire [2:0] _2172;
    wire [2:0] _2171;
    wire [2:0] _2170;
    reg [2:0] _2174;
    wire _2175;
    wire _2169;
    wire f_partial;
    wire _2177;
    wire _2184;
    wire [1:0] _2162;
    wire [1:0] _2161;
    wire [1:0] _2160;
    wire [1:0] _2159;
    reg [1:0] _2163;
    wire [1:0] f_a_rx_op;
    wire _2167;
    wire _2168;
    wire _2185;
    reg f_eng_push;
    wire _2194;
    wire _2191;
    wire _2192;
    wire _2190;
    wire _2193;
    wire _2195;
    wire _4895;
    wire _273;
    reg _1230;
    wire [7:0] _4896;
    wire [7:0] _4898;
    wire [7:0] _4899;
    wire [7:0] _274;
    wire [7:0] _275;
    wire [8:0] _3914;
    wire [7:0] _277;
    wire _279;
    wire [8:0] _3913;
    wire [8:0] _3915;
    reg [8:0] _3929;
    wire [4:0] _4905;
    wire _4902;
    wire _2296;
    wire _2297;
    wire _2298;
    wire _2299;
    wire _2280;
    wire _2281;
    wire _2282;
    wire _2283;
    wire _2300;
    wire _2265;
    wire [1:0] _2260;
    wire [1:0] _2258;
    wire [1:0] _2257;
    wire [1:0] _2256;
    wire [1:0] _2255;
    reg [1:0] _2259;
    wire [1:0] f_a_tx_op;
    wire _2263;
    wire _2266;
    wire _4900;
    wire _4901;
    wire _280;
    wire _4903;
    wire [4:0] _4906;
    wire [4:0] _281;
    reg [4:0] _3912;
    reg [8:0] _4116;
    wire [7:0] _4117;
    wire _4540;
    wire _4541;
    wire [7:0] _4542;
    wire _282;
    wire _2292;
    wire _2290;
    wire _2291;
    wire _2293;
    wire [7:0] _4544;
    wire [6:0] _4913;
    wire [7:0] _4914;
    wire [6:0] _4911;
    wire [7:0] _4912;
    wire [7:0] _4915;
    wire [7:0] _4916;
    wire [7:0] _4917;
    wire [7:0] _4918;
    wire [7:0] _4919;
    wire [7:0] _4907;
    wire [7:0] _4908;
    wire [7:0] _4909;
    wire [7:0] _4910;
    wire [7:0] _4920;
    wire [7:0] _283;
    reg [7:0] g_byte;
    wire [7:0] _4545;
    wire _4546;
    wire [7:0] _4554;
    wire _285;
    wire [7:0] _4555;
    wire _4556;
    wire [2:0] _4928;
    wire [2:0] _4929;
    wire [2:0] _4930;
    wire [2:0] _4931;
    wire [2:0] _4932;
    wire [2:0] _4922;
    wire [2:0] _4923;
    wire [2:0] _4924;
    wire [2:0] _4925;
    wire [2:0] _4926;
    wire [2:0] _4933;
    wire [2:0] _4935;
    wire [2:0] _286;
    reg [2:0] g_bitpos;
    reg _4564;
    wire _288;
    wire [31:0] _290;
    wire [30:0] _4988;
    wire [31:0] _4990;
    wire _4981;
    wire _4982;
    wire [31:0] _4984;
    wire [30:0] _4978;
    wire [31:0] _4980;
    wire [31:0] _4985;
    wire [5:0] _292;
    wire [5:0] _4974;
    wire _4975;
    wire _4976;
    wire [9:0] _4969;
    wire _4971;
    wire _4972;
    wire _294;
    wire _4968;
    wire _4973;
    wire _4977;
    wire [31:0] _4986;
    wire [31:0] _4987;
    wire [5:0] _296;
    wire [5:0] _4945;
    wire [5:0] _4946;
    wire [5:0] _4947;
    wire [5:0] _4948;
    wire [5:0] _4939;
    wire [5:0] _4940;
    wire [5:0] _4941;
    wire [5:0] _4942;
    wire [5:0] _4943;
    wire [5:0] _4949;
    wire [5:0] _4950;
    wire [5:0] _4952;
    wire [5:0] _297;
    reg [5:0] g_left;
    wire _1171;
    wire _1172;
    wire _3773;
    wire _3772;
    wire _3774;
    wire _3775;
    wire [31:0] _4991;
    wire _1113;
    wire [31:0] _4992;
    wire [31:0] _4993;
    wire [31:0] _299;
    wire _4959;
    wire _4960;
    wire [31:0] _4962;
    wire [30:0] _4956;
    wire [31:0] _4958;
    wire [31:0] _4963;
    wire [30:0] _4953;
    wire [31:0] _4955;
    wire [31:0] _4964;
    wire [31:0] _4965;
    wire [31:0] _4966;
    wire [31:0] _4967;
    wire [31:0] _4994;
    wire [31:0] _4995;
    wire [31:0] _4997;
    wire [31:0] _300;
    reg [31:0] g_crc;
    wire _3779;
    wire _3780;
    wire _4565;
    wire _4566;
    wire _4998;
    wire _4999;
    wire _5001;
    wire _5003;
    wire _301;
    reg g_last;
    wire _964;
    wire _961;
    wire _965;
    wire _5005;
    wire _5006;
    wire _5007;
    wire _5009;
    wire _302;
    reg g_prev;
    wire _958;
    wire _5010;
    wire _5011;
    wire _303;
    reg _954;
    wire _950;
    wire _5013;
    wire _5015;
    wire _5017;
    wire _304;
    reg _948;
    wire _944;
    wire _945;
    wire _949;
    wire _951;
    wire _955;
    wire _943;
    wire _959;
    wire _966;
    wire _967;
    wire _968;
    wire [15:0] _5028;
    wire [15:0] _5019;
    wire [15:0] _5020;
    wire [15:0] _5021;
    wire [15:0] _5022;
    wire [15:0] _5023;
    wire [15:0] _5029;
    wire [15:0] _5031;
    wire [15:0] _305;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _1166;
    wire _1173;
    wire [2:0] _5048;
    wire [2:0] _5049;
    wire [2:0] _5067;
    wire [2:0] _5069;
    wire [2:0] _306;
    reg [2:0] g_run;
    wire _940;
    wire [1:0] _308;
    wire _935;
    wire _936;
    wire _941;
    wire _2284;
    wire _2285;
    wire _2288;
    wire _907;
    wire _908;
    reg _904;
    wire _905;
    wire _897;
    wire _896;
    wire _895;
    wire _894;
    wire _893;
    wire _892;
    wire _891;
    wire _890;
    wire [2:0] _310;
    reg _898;
    reg _901;
    wire _906;
    wire _312;
    wire _909;
    wire _1161;
    wire _865;
    wire _866;
    wire _1158;
    wire _1157;
    wire _1159;
    wire _1162;
    wire _1163;
    wire _1164;
    wire _1155;
    wire _1154;
    wire _1156;
    wire _1165;
    wire _2289;
    wire _2295;
    wire _5070;
    wire _5071;
    wire _5072;
    wire _5076;
    wire _4707;
    wire _5078;
    wire _4720;
    wire _4718;
    wire _4721;
    wire _4722;
    wire _5080;
    wire _313;
    reg _4335;
    wire _5082;
    wire _314;
    wire _1150;
    wire _316;
    wire _1151;
    wire _1152;
    wire _1153;
    wire _4594;
    wire _4593;
    wire _4595;
    wire _4596;
    wire _4598;
    wire [15:0] _5093;
    wire [15:0] _5095;
    wire [15:0] _317;
    reg [15:0] g_ph;
    wire _861;
    wire _791;
    wire _790;
    wire _789;
    wire _788;
    wire _787;
    wire _786;
    wire _785;
    wire _784;
    reg _792;
    reg _795;
    wire _796;
    wire _815;
    wire _816;
    wire _864;
    wire [17:0] _855;
    wire _853;
    wire _854;
    wire [18:0] _856;
    wire [17:0] _851;
    wire [14:0] _842;
    wire [15:0] _843;
    reg [15:0] _846;
    wire [18:0] _848;
    wire _849;
    wire _850;
    wire [18:0] _852;
    wire _857;
    wire _5096;
    wire _5097;
    wire _5102;
    wire _5104;
    wire _318;
    reg g_hoff;
    wire _798;
    wire [16:0] _814;
    wire [18:0] _820;
    wire _821;
    wire _822;
    wire [18:0] _824;
    wire [17:0] _779;
    wire [18:0] _772;
    wire [15:0] _320;
    wire [14:0] _765;
    wire [15:0] _766;
    wire [18:0] _767;
    wire [16:0] _768;
    wire [18:0] _770;
    wire [18:0] _773;
    reg [18:0] _776;
    wire _777;
    wire _778;
    wire [18:0] _780;
    wire _825;
    wire _839;
    wire _760;
    wire _761;
    wire _758;
    wire _762;
    wire _840;
    wire _858;
    wire _860;
    wire _886;
    wire _754;
    wire _755;
    wire _752;
    wire _756;
    wire _749;
    reg _746;
    wire _739;
    wire _738;
    wire _737;
    wire _736;
    wire _735;
    wire _734;
    wire _733;
    wire _732;
    wire [2:0] _322;
    reg _740;
    reg _743;
    wire _747;
    wire _748;
    wire _750;
    wire _757;
    wire _889;
    wire _910;
    wire [1:0] _324;
    wire _918;
    wire _919;
    wire _326;
    wire _915;
    wire _328;
    wire _330;
    wire _912;
    wire _913;
    wire _914;
    wire _916;
    wire _920;
    wire _921;
    wire _926;
    wire [1:0] _5114;
    wire [1:0] _5166;
    wire _1148;
    wire [1:0] _5168;
    wire _4937;
    wire [1:0] _5175;
    wire _725;
    wire [1:0] _5182;
    wire _722;
    wire _723;
    wire [1:0] _5184;
    wire [1:0] _331;
    reg [1:0] g_mode;
    wire _730;
    wire _731;
    wire _911;
    wire _1114;
    wire _1128;
    wire _1137;
    wire g_rx_push;
    reg _1146;
    wire _1191;
    wire _1194;
    wire _4767;
    wire _4768;
    wire _5186;
    wire _5189;
    wire _332;
    reg _1112;
    wire _1197;
    wire _1196;
    wire _1198;
    wire _1076;
    wire _1077;
    wire _1070;
    wire [2:0] _1064;
    wire _1059;
    wire g_tx_bit_0;
    wire _1060;
    wire _1061;
    wire _1062;
    wire [2:0] _1065;
    wire _1067;
    wire _1068;
    wire _1033;
    wire _1069;
    wire _1071;
    reg _1074;
    wire _1026;
    wire g_rx_push_0;
    reg _1030;
    wire _1075;
    wire _1078;
    wire _3896;
    wire _334;
    wire _3897;
    wire _335;
    wire _3920;
    wire _3922;
    wire _5190;
    wire [5:0] _5196;
    reg [5:0] _5199;
    wire [5:0] _336;
    wire f_tx_empty;
    wire _2274;
    wire _2275;
    wire _2277;
    wire [7:0] _4376;
    wire [6:0] _5206;
    wire [7:0] _5207;
    wire [6:0] _5204;
    wire [7:0] _5205;
    wire [7:0] _5208;
    wire [7:0] _5209;
    wire [7:0] _5210;
    wire [7:0] _5211;
    wire [7:0] _5212;
    wire [7:0] _5200;
    wire [7:0] _5201;
    wire [7:0] _5202;
    wire [7:0] _5203;
    wire [7:0] _5213;
    wire [7:0] _337;
    reg [7:0] g_byte_0;
    wire [7:0] _4377;
    wire _4378;
    wire [7:0] _4386;
    wire _339;
    wire [7:0] _4387;
    wire _4388;
    wire [2:0] _5221;
    wire [5:0] _341;
    wire [5:0] _1017;
    wire _1018;
    wire _1019;
    wire [9:0] _1013;
    wire _1015;
    wire _1016;
    wire _1020;
    wire _1021;
    wire [2:0] _5222;
    wire [2:0] _5223;
    wire [2:0] _5224;
    wire [2:0] _5225;
    wire [2:0] _5215;
    wire [2:0] _5216;
    wire [2:0] _5217;
    wire [2:0] _5218;
    wire [2:0] _5219;
    wire [2:0] _5226;
    wire [2:0] _5228;
    wire [2:0] _342;
    reg [2:0] g_bitpos_0;
    reg _4396;
    wire _344;
    wire [31:0] _346;
    wire [30:0] _5281;
    wire [31:0] _5283;
    wire _5274;
    wire _5275;
    wire [31:0] _5277;
    wire [30:0] _5271;
    wire [31:0] _5273;
    wire [31:0] _5278;
    wire [5:0] _348;
    wire [5:0] _5267;
    wire _5268;
    wire _5269;
    wire [9:0] _5262;
    wire _5264;
    wire _5265;
    wire _350;
    wire _5261;
    wire _5266;
    wire _5270;
    wire [31:0] _5279;
    wire _998;
    wire _1012;
    wire [31:0] _5280;
    wire [5:0] _352;
    wire [5:0] _5238;
    wire [5:0] _5239;
    wire [5:0] _5240;
    wire [5:0] _5241;
    wire [5:0] _5232;
    wire [5:0] _5233;
    wire [5:0] _5234;
    wire [5:0] _5235;
    wire [5:0] _5236;
    wire [5:0] _5242;
    wire [5:0] _5243;
    wire [5:0] _5245;
    wire [5:0] _353;
    reg [5:0] g_left_0;
    wire _1055;
    wire _1056;
    wire _3849;
    wire _3848;
    wire _3850;
    wire _3851;
    wire [31:0] _5284;
    wire _997;
    wire [31:0] _5285;
    wire [31:0] _5286;
    wire [31:0] _355;
    wire _5252;
    wire _5253;
    wire [31:0] _5255;
    wire [30:0] _5249;
    wire [31:0] _5251;
    wire [31:0] _5256;
    wire [30:0] _5246;
    wire [31:0] _5248;
    wire [31:0] _5257;
    wire [31:0] _5258;
    wire [31:0] _5259;
    wire [31:0] _5260;
    wire [31:0] _5287;
    wire [31:0] _5288;
    wire [31:0] _5290;
    wire [31:0] _356;
    reg [31:0] g_crc_0;
    wire _3855;
    wire _3856;
    wire _4397;
    wire _4398;
    wire _5291;
    wire _5292;
    wire _5294;
    wire _5296;
    wire _357;
    reg g_last_0;
    wire _709;
    wire _706;
    wire _710;
    wire _5298;
    wire _5299;
    wire _5300;
    wire _5302;
    wire _358;
    reg g_prev_0;
    wire _703;
    wire _5303;
    wire _5304;
    wire _359;
    reg _699;
    wire _695;
    wire _5306;
    wire _5308;
    wire _5310;
    wire _360;
    reg _693;
    wire _689;
    wire _690;
    wire _694;
    wire _696;
    wire _700;
    wire _688;
    wire _704;
    wire _711;
    wire _712;
    wire _713;
    wire [15:0] _5321;
    wire [15:0] _5312;
    wire [15:0] _5313;
    wire [15:0] _5314;
    wire [15:0] _5315;
    wire [15:0] _5316;
    wire [15:0] _5322;
    wire [15:0] _5324;
    wire [15:0] _361;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _1050;
    wire _1057;
    wire [2:0] _5341;
    wire [2:0] _5342;
    wire [2:0] _5360;
    wire [2:0] _5362;
    wire [2:0] _362;
    reg [2:0] g_run_0;
    wire _685;
    wire [1:0] _364;
    wire _680;
    wire _681;
    wire _686;
    wire _2268;
    wire _2269;
    wire _2272;
    wire _652;
    wire _653;
    reg _649;
    wire _650;
    wire _642;
    wire _641;
    wire _640;
    wire _639;
    wire _638;
    wire _637;
    wire _636;
    wire _635;
    wire [2:0] _366;
    reg _643;
    reg _646;
    wire _651;
    wire _368;
    wire _654;
    wire _1045;
    wire _610;
    wire _611;
    wire _1042;
    wire _1041;
    wire _1043;
    wire _1046;
    wire _1047;
    wire _1048;
    wire _1039;
    wire _1038;
    wire _1040;
    wire _1049;
    wire _2273;
    wire _2279;
    wire _5363;
    wire _5364;
    wire _5365;
    wire _5369;
    wire _5371;
    wire _5373;
    wire _369;
    reg _4312;
    wire _5375;
    wire _370;
    wire _1034;
    wire _1035;
    wire _1036;
    wire _1037;
    wire _4426;
    wire _4425;
    wire _4427;
    wire _4428;
    wire _4430;
    wire [15:0] _5386;
    wire [15:0] _5388;
    wire [15:0] _371;
    reg [15:0] g_ph_0;
    wire _606;
    wire _535;
    wire _534;
    wire _533;
    wire _532;
    wire _531;
    wire _530;
    wire _529;
    wire [7:0] _373;
    reg [7:0] _527;
    wire _528;
    reg _536;
    reg _539;
    wire _540;
    wire _560;
    wire _561;
    wire _609;
    wire [17:0] _600;
    wire _598;
    wire _599;
    wire [18:0] _601;
    wire [17:0] _596;
    wire [14:0] _587;
    wire [15:0] _588;
    reg [15:0] _591;
    wire gnd;
    wire [18:0] _593;
    wire _594;
    wire _595;
    wire [18:0] _597;
    wire _602;
    wire _5389;
    wire _5390;
    wire _5395;
    wire _5397;
    wire _374;
    reg g_hoff_0;
    wire _542;
    wire [16:0] _559;
    wire [18:0] _565;
    wire _566;
    wire _567;
    wire [18:0] _569;
    wire [17:0] _520;
    wire [18:0] _513;
    wire [15:0] _376;
    wire [14:0] _506;
    wire [15:0] _507;
    wire [18:0] _508;
    wire [16:0] _509;
    wire [18:0] _511;
    wire [18:0] _514;
    reg [18:0] _517;
    wire _518;
    wire _519;
    wire [18:0] _521;
    wire _570;
    wire _584;
    wire _501;
    wire _502;
    wire _499;
    wire _503;
    wire _585;
    wire _603;
    wire _605;
    wire _631;
    wire [1:0] _378;
    wire _495;
    wire _496;
    wire _497;
    wire _490;
    reg _487;
    wire _480;
    wire _479;
    wire _478;
    wire _477;
    wire _476;
    wire _475;
    wire _474;
    wire _473;
    wire [2:0] _380;
    reg _481;
    reg _484;
    wire _488;
    wire _489;
    wire _491;
    wire _498;
    wire _634;
    wire _382;
    wire _655;
    wire _468;
    wire _469;
    wire _656;
    wire [1:0] _5459;
    wire _1032;
    wire [1:0] _5461;
    wire _5230;
    wire [1:0] _5468;
    wire _463;
    wire [1:0] _5475;
    wire _460;
    wire _461;
    wire [1:0] _5477;
    wire [1:0] _383;
    reg [1:0] g_mode_0;
    wire _493;
    wire _2316;
    wire _4525;
    wire _5483;
    wire _4521;
    wire [2:0] _3486;
    wire [2:0] _3485;
    wire [2:0] _3484;
    wire [2:0] _3483;
    reg [2:0] _3487;
    wire [111:0] _1702;
    wire _3479;
    wire [111:0] _1696;
    wire _3478;
    wire _3477;
    wire _3476;
    reg _3480;
    wire _5478;
    wire _5479;
    wire [2:0] _5481;
    wire [2:0] _384;
    wire _4519;
    wire _4522;
    wire _4523;
    wire _5485;
    wire _385;
    reg _4307;
    wire _387;
    wire _4303;
    wire _389;
    wire _4304;
    wire _4308;
    wire _4309;
    wire _4314;
    wire _4319;
    wire f_pkt_tx_req0;
    wire _4526;
    wire _4301;
    wire _2425;
    wire _2429;
    wire _4300;
    wire _4302;
    wire f_pkt_g0;
    wire _5486;
    wire _5488;
    wire _5490;
    wire _391;
    wire f_spec_we;
    wire _5492;
    wire _392;
    reg _2421;
    wire f_rmw_go;
    wire [11:0] _4698;
    wire [7:0] _5493;
    wire _2427;
    wire _394;
    wire _2426;
    wire f_store_we;
    wire [7:0] _5494;
    wire [7:0] _5496;
    wire _2423;
    wire f_fetch_rd;
    wire [7:0] _5499;
    wire [127:0] _5585;
    reg [127:0] _5592;
    wire [127:0] _395;
    wire _1301;
    wire _1302;
    wire [127:0] _1303;
    wire [511:0] _1316;
    wire [111:0] _1317;
    wire [7:0] _1321;
    wire _1322;
    wire [2:0] _1361;
    wire _1388;
    wire [2:0] _1389;
    wire _1444;
    wire [2:0] _1445;
    wire _1556;
    wire [2:0] _1557;
    reg [2:0] f_adjage0;
    reg [2:0] _4173;
    wire [2:0] _4175;
    wire [15:0] _5607;
    wire [15:0] _5604;
    wire _5600;
    wire _5601;
    wire [8:0] _1350;
    wire _1351;
    wire [5:0] _1348;
    wire [5:0] _1347;
    wire _1349;
    wire [8:0] _5593;
    wire [8:0] _5594;
    wire [8:0] _5596;
    wire [8:0] _396;
    reg [8:0] _1343;
    wire [2:0] _1344;
    wire _1346;
    wire [1:0] _1340;
    reg f_tick;
    wire _5602;
    wire [15:0] _5605;
    wire _5597;
    wire _5598;
    wire [15:0] _5608;
    wire [15:0] _5610;
    wire [15:0] _397;
    reg [15:0] _1292;
    wire [1:0] _1734;
    reg [15:0] _1735;
    wire _1737;
    wire _1805;
    reg [7:0] _1277;
    wire [7:0] f_chg_now;
    wire _5612;
    wire [7:0] _5614;
    wire _5611;
    wire [7:0] _5615;
    wire [7:0] _5617;
    wire [7:0] _398;
    reg [7:0] f_changed;
    wire [7:0] f_changed_all;
    wire [7:0] _1728;
    wire _1730;
    wire _1731;
    wire [7:0] f_chgmask1;
    wire _1727;
    wire _1732;
    wire [7:0] _1721;
    wire [7:0] _1719;
    wire vdd;
    wire _400;
    wire _402;
    wire [7:0] _404;
    reg [7:0] _472;
    reg [7:0] _1261;
    wire [7:0] _1720;
    wire [7:0] _1722;
    wire _1724;
    wire [111:0] _1690;
    wire f_valid1;
    wire _1725;
    wire _1733;
    wire _1806;
    wire _1816;
    wire _1855;
    wire _1856;
    wire _1860;
    wire f_fire1;
    wire [1:0] _2156;
    wire [1:0] f_winner;
    reg [2:0] _4160;
    wire [2:0] f_a_rst;
    wire _5618;
    wire _1240;
    wire f_in_fetch;
    wire f_entry_now;
    wire f_act_en;
    wire _5619;
    wire [15:0] _5629;
    wire [15:0] _5631;
    wire [15:0] _405;
    reg [15:0] f_clk0;
    wire [1:0] _2512;
    reg [15:0] _2513;
    wire [15:0] _2511;
    wire _2514;
    wire [63:0] _1339;
    wire _2509;
    wire _2507;
    wire _2508;
    wire _2510;
    wire _2515;
    wire _2520;
    wire _2528;
    wire f_viol_now;
    wire [2:0] _5637;
    wire [2:0] _5640;
    wire _5633;
    wire [2:0] _5641;
    wire _5632;
    wire [2:0] _5644;
    wire [2:0] _5646;
    wire [2:0] _406;
    reg [2:0] f_beat;
    wire _5649;
    wire [127:0] _5650;
    wire _5647;
    wire [127:0] _5651;
    wire [127:0] _407;
    reg [127:0] _1246;
    wire [511:0] _1256;
    wire [111:0] _1257;
    wire f_valid0;
    wire _1268;
    wire _1285;
    wire _1582;
    wire _1628;
    wire _1675;
    wire f_in_eval;
    wire _1676;
    wire _1685;
    wire f_fire0;
    wire _1862;
    wire _2006;
    wire _2150;
    wire [1:0] _5670;
    wire _5655;
    wire [1:0] _5657;
    wire _5653;
    wire [1:0] _5671;
    wire _5652;
    wire [1:0] _5674;
    wire _409;
    wire [1:0] _5676;
    wire [1:0] _5678;
    wire [1:0] _410;
    reg [1:0] _1233;
    wire _2320;
    wire _412;
    wire _3593;
    wire _3595;
    wire _5680;
    wire _5690;
    wire _413;
    reg f_sweeping;
    wire _5703;
    wire _414;
    reg f_image_valid;
    wire _416;
    wire _2397;
    wire _2398;
    wire [7:0] _5727;
    wire [7:0] _417;
    reg [7:0] f_pout;
    wire _3518;
    wire [23:0] _419;
    wire [2:0] _3514;
    reg _3525;
    wire [7:0] _3589;
    wire [7:0] _5729;
    assign _431 = { _427,
                    _430 };
    assign _436 = 8'b00000000;
    assign _458 = _434 ? _457 : _437;
    assign _3 = _458;
    always @(posedge _402) begin
        if (_400)
            _437 <= _436;
        else
            _437 <= _3;
    end
    assign _673 = 3'b000;
    assign _714 = 3'b001;
    assign _715 = _713 ? _714 : _678;
    assign _676 = 3'b100;
    assign _675 = 3'b010;
    assign _677 = f_lane0_out ? _676 : _675;
    assign _678 = _671 ? _677 : _674;
    assign _716 = _656 ? _715 : _678;
    assign _718 = _463 ? _673 : _716;
    assign _720 = _461 ? _673 : _718;
    assign _6 = _720;
    always @(posedge _402) begin
        if (_400)
            _674 <= _673;
        else
            _674 <= _6;
    end
    assign _995 = { _501,
                    _988,
                    _991,
                    _994,
                    gnd,
                    _674 };
    assign _970 = _968 ? _714 : _933;
    assign _932 = f_lane1_out ? _676 : _675;
    assign _933 = _926 ? _932 : _929;
    assign _971 = _911 ? _970 : _933;
    assign _973 = _725 ? _673 : _971;
    assign _975 = _723 ? _673 : _973;
    assign _7 = _975;
    always @(posedge _402) begin
        if (_400)
            _929 <= _673;
        else
            _929 <= _7;
    end
    assign _985 = { _760,
                    _978,
                    _981,
                    _984,
                    gnd,
                    _929 };
    assign _996 = { _985,
                    _995 };
    assign _1105 = 8'b00000001;
    assign _1106 = _1100 + _1105;
    assign _1101 = 8'b11111111;
    assign _1102 = _1100 == _1101;
    assign _1103 = ~ _1102;
    assign _1094 = ~ g_rx_push_0;
    assign _1091 = _1065 == _673;
    assign _1092 = ~ _1091;
    assign _1088 = _468 | _501;
    assign _1085 = ~ _1032;
    assign _1086 = _461 & _1085;
    assign _1087 = _1086 & _387;
    assign _1089 = _1087 & _1088;
    assign _1093 = _1089 & _1092;
    assign _1095 = _1093 & _1094;
    assign _1084 = _1078 & _1083;
    assign _1096 = _1084 | _1095;
    assign _1097 = _1096 | _37;
    assign _1104 = _1097 & _1103;
    assign _1107 = _1104 ? _1106 : _1100;
    assign _1109 = _14 ? _436 : _1107;
    assign _9 = _1109;
    always @(posedge _402) begin
        if (_400)
            _1100 <= _436;
        else
            _1100 <= _9;
    end
    assign _1224 = _1218 + _1105;
    assign _1220 = _1218 == _1101;
    assign _1221 = ~ _1220;
    assign _1212 = ~ g_rx_push;
    assign _1209 = _1181 == _673;
    assign _1210 = ~ _1209;
    assign _1206 = _730 | _760;
    assign _1203 = ~ _1148;
    assign _1204 = _723 & _1203;
    assign _1205 = _1204 & _330;
    assign _1207 = _1205 & _1206;
    assign _1211 = _1207 & _1210;
    assign _1213 = _1211 & _1212;
    assign _1083 = _334 ? _1082 : _1080;
    assign _1201 = _1198 & _1083;
    assign _1202 = _1200 | _1201;
    assign _1214 = _1202 | _1213;
    assign _1215 = _1214 | _36;
    assign _1222 = _1215 & _1221;
    assign _1225 = _1222 ? _1224 : _1218;
    assign _1227 = _14 ? _436 : _1225;
    assign _10 = _1227;
    always @(posedge _402) begin
        if (_400)
            _1218 <= _436;
        else
            _1218 <= _10;
    end
    assign _2208 = _2202 + _1105;
    assign _2204 = _2202 == _1101;
    assign _2205 = ~ _2204;
    assign _2198 = _2195 & _1080;
    assign _2199 = _2197 | _2198;
    assign _2206 = _2199 & _2205;
    assign _2209 = _2206 ? _2208 : _2202;
    assign _2211 = _14 ? _436 : _2209;
    assign _11 = _2211;
    always @(posedge _402) begin
        if (_400)
            _2202 <= _436;
        else
            _2202 <= _11;
    end
    assign _2223 = _2217 + _1105;
    assign _2219 = _2217 == _1101;
    assign _2220 = ~ _2219;
    assign _2221 = _2214 & _2220;
    assign _2224 = _2221 ? _2223 : _2217;
    assign _2226 = _14 ? _436 : _2224;
    assign _12 = _2226;
    always @(posedge _402) begin
        if (_400)
            _2217 <= _436;
        else
            _2217 <= _12;
    end
    assign _2250 = _2244 + _1105;
    assign _2246 = _2244 == _1101;
    assign _2247 = ~ _2246;
    assign _2248 = _2241 & _2247;
    assign _2251 = _2248 ? _2250 : _2244;
    assign _14 = host_drop_clear;
    assign _2253 = _14 ? _436 : _2251;
    assign _15 = _2253;
    always @(posedge _402) begin
        if (_400)
            _2244 <= _436;
        else
            _2244 <= _15;
    end
    assign _2254 = { _2244,
                     _2217,
                     _2202,
                     _1218,
                     _1100 };
    assign _2303 = 1'b0;
    assign _2305 = 1'b1;
    assign _2267 = f_act_en & _2266;
    assign _2301 = _2267 & _2300;
    assign _2306 = _2301 ? _2305 : _2304;
    assign _2308 = _29 ? _2303 : _2306;
    assign _17 = _2308;
    always @(posedge _402) begin
        if (_400)
            _2304 <= _2303;
        else
            _2304 <= _17;
    end
    assign _2317 = { _2315,
                     _2316 };
    assign _2390 = _2386 ? _2378 : _2389;
    assign _2392 = _29 ? _673 : _2390;
    assign _22 = _2392;
    always @(posedge _402) begin
        if (_400)
            _2389 <= _673;
        else
            _2389 <= _22;
    end
    assign _2385 = ~ _2384;
    assign _2375 = _2322 ? _714 : _675;
    assign _2371 = 3'b011;
    assign _2372 = _2338 ? _2371 : _676;
    assign _2376 = _2333 ? _2375 : _2372;
    assign _2367 = 3'b101;
    assign _2366 = 3'b110;
    assign _2368 = _2352 ? _2367 : _2366;
    assign _2365 = 3'b111;
    assign _2369 = _2354 ? _2368 : _2365;
    assign _2377 = _2348 ? _2376 : _2369;
    assign _2353 = _225 & _334;
    assign _2349 = _394 | _54;
    assign _2350 = _2349 | _27;
    assign _2351 = _2350 | _198;
    assign _2352 = f_sweeping & _2351;
    assign _2354 = _2352 | _2353;
    assign _2362 = _2354 | _2361;
    assign _2344 = f_image_valid & _2343;
    assign _2345 = ~ _2344;
    assign _2346 = _416 & _2345;
    assign _2336 = _25[1:1];
    assign _2337 = _2336 & _2315;
    assign _25 = host_lane_we;
    assign _2334 = _25[0:0];
    assign _2335 = _2334 & _2316;
    assign _2338 = _2335 | _2337;
    assign _2347 = _2338 | _2346;
    assign _2330 = _2230 | _2329;
    assign _2326 = _54 & _2320;
    assign _2331 = _2326 & _2330;
    assign _2324 = ~ _2320;
    assign _27 = host_cov_re;
    assign _2323 = _54 | _27;
    assign _2325 = _2323 & _2324;
    assign _2332 = _2325 | _2331;
    assign _2321 = ~ _2320;
    assign _2318 = _394 | _391;
    assign _2322 = _2318 & _2321;
    assign _2333 = _2322 | _2332;
    assign _2348 = _2333 | _2347;
    assign _2363 = _2348 | _2362;
    assign _2378 = _2363 ? _2377 : _673;
    assign _2380 = _2378 == _673;
    assign _2381 = ~ _2380;
    assign _2386 = _2381 & _2385;
    assign _2394 = _2386 ? _2305 : _2384;
    assign _29 = host_err_clear;
    assign _2396 = _29 ? _2303 : _2394;
    assign _30 = _2396;
    always @(posedge _402) begin
        if (_400)
            _2384 <= _2303;
        else
            _2384 <= _30;
    end
    assign _2239 = _2235 == _2238;
    assign _2240 = ~ _2239;
    assign _2231 = _2227 & _2230;
    assign _2241 = _2231 & _2240;
    assign _2403 = _2241 ? _2305 : _2401;
    assign _2405 = _2398 ? _2303 : _2403;
    assign _32 = _2405;
    always @(posedge _402) begin
        if (_400)
            _2401 <= _2303;
        else
            _2401 <= _32;
    end
    assign _2214 = _93 & _2213;
    assign _2410 = _2214 ? _2305 : _2408;
    assign _2412 = _2398 ? _2303 : _2410;
    assign _34 = _2412;
    always @(posedge _402) begin
        if (_400)
            _2408 <= _2303;
        else
            _2408 <= _34;
    end
    assign _2451 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _2451;
    assign _36 = f_pkt_drop1;
    assign _2475 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _2475;
    assign _37 = f_pkt_drop0;
    assign _2482 = _37 | _36;
    assign _2480 = _335 & _1082;
    assign _2196 = ~ _2195;
    assign _2189 = _1230 & f_eng_push;
    assign _2197 = _2189 & _2196;
    assign _1199 = ~ _1198;
    assign _1195 = _1112 & _1194;
    assign _1200 = _1195 & _1199;
    assign _2477 = _1200 | _2197;
    assign _38 = _2477;
    assign _2478 = f_rx_push & _1080;
    assign _2479 = _2478 | _38;
    assign _2481 = _2479 | _2480;
    assign _2483 = _2481 | _2482;
    assign _2488 = _2483 ? _2305 : _2486;
    assign _2490 = _2398 ? _2303 : _2488;
    assign _39 = _2490;
    always @(posedge _402) begin
        if (_400)
            _2486 <= _2303;
        else
            _2486 <= _39;
    end
    assign _2494 = _1339[61:61];
    assign _2495 = f_entry_now & _2494;
    assign _2500 = _2495 ? _2305 : _2498;
    assign _43 = host_irq_ack;
    assign _2502 = _43 ? _2303 : _2500;
    assign _2504 = _2398 ? _2303 : _2502;
    assign _44 = _2504;
    always @(posedge _402) begin
        if (_400)
            _2498 <= _2303;
        else
            _2498 <= _44;
    end
    assign _2533 = f_policy == _2532;
    assign _2535 = _2533 ? _2305 : _2493;
    assign _2531 = f_policy == _3436;
    assign _2537 = _2531 ? _2305 : _2535;
    assign _2538 = f_viol_now ? _2537 : _2493;
    assign _2539 = _2150 ? _2493 : _2538;
    assign _2506 = _1233 == _2617;
    assign _2540 = _2506 ? _2539 : _2493;
    assign _2542 = _2398 ? _2303 : _2540;
    assign _45 = _2542;
    always @(posedge _402) begin
        if (_400)
            _2493 <= _2303;
        else
            _2493 <= _45;
    end
    assign _2557 = ~ _2556;
    assign _47 = host_tx_wm;
    assign _2550 = { gnd,
                     _47 };
    assign _2551 = _2550 < _336;
    assign _2552 = ~ _2551;
    assign _49 = host_tx_wm_en;
    assign _2553 = _49 & _2552;
    assign _2545 = 5'b00001;
    assign _2543 = 5'b00000;
    assign _51 = host_rx_wm;
    assign _2544 = _51 == _2543;
    assign _2546 = _2544 ? _2545 : _51;
    assign _2547 = { gnd,
                     _2546 };
    assign _2548 = _153 < _2547;
    assign _2549 = ~ _2548;
    assign _2554 = _2549 | _2553;
    assign _2558 = _2554 | _2557;
    assign _2559 = _2558 | _2493;
    assign _2560 = _2559 | _2498;
    assign _2662 = ~ f_host_cov_we;
    assign _2661 = ~ _2329;
    assign _2663 = _2661 & _2662;
    assign _2660 = 32'b00000000000000000000000000000000;
    assign _2654 = ~ f_sweeping;
    assign _2652 = ~ _2230;
    assign _2650 = ~ _2329;
    assign _54 = host_cov_we;
    assign _2649 = _54 & _2320;
    assign _2651 = _2649 & _2650;
    assign _2653 = _2651 & _2652;
    assign f_host_cov_we = _2653 & _2654;
    assign _2656 = _2329 | f_host_cov_we;
    assign _2643 = _71[11:0];
    assign _2640 = _2633 < _2630;
    assign _2641 = _2615 & _2640;
    assign _2642 = _2641 ? _2630 : _2633;
    assign _2644 = _2642 < _2643;
    assign _2645 = _2644 ? _2643 : _2642;
    assign _2646 = _2626 ? _2642 : _2645;
    assign _2632 = 12'b000000000000;
    assign _2593 = 12'b111111111111;
    assign _2590 = _2588[11:0];
    assign _2587 = 13'b0000000000000;
    assign _2584 = 10'b0000000000;
    assign _2585 = { _2584,
                     _2581 };
    assign _2586 = _2577 - _2585;
    always @* begin
        case (f_winner)
        0:
            _2561 <= f_adjage0;
        1:
            _2561 <= f_adjage1;
        2:
            _2561 <= f_adjage2;
        default:
            _2561 <= f_adjage3;
        endcase
    end
    assign _55 = _2561;
    always @(posedge _402) begin
        if (_400)
            _2581 <= _673;
        else
            _2581 <= _55;
    end
    assign _2582 = { _2584,
                     _2581 };
    assign _2567 = 13'b1111111111111;
    assign _2566 = _2564[12:0];
    assign _2562 = 16'b0001111111111111;
    assign _2565 = _2562 < _2564;
    assign _2568 = _2565 ? _2567 : _2566;
    assign _56 = _2568;
    always @(posedge _402) begin
        if (_400)
            _2577 <= _2587;
        else
            _2577 <= _56;
    end
    assign _2583 = _2577 < _2582;
    assign _2588 = _2583 ? _2587 : _2586;
    assign _2574 = 13'b0111111111111;
    assign _2589 = _2574 < _2588;
    assign _2592 = _2589 ? _2593 : _2590;
    assign _2569 = 16'b1111111111111111;
    assign _2570 = _2564 == _2569;
    assign _57 = _2570;
    always @(posedge _402) begin
        if (_400)
            _2573 <= _2303;
        else
            _2573 <= _57;
    end
    assign _2594 = _2573 ? _2593 : _2592;
    assign _58 = _2594;
    always @(posedge _402) begin
        if (_400)
            _2633 <= _2632;
        else
            _2633 <= _58;
    end
    assign _2597 = _2564[11:0];
    always @* begin
        case (f_winner)
        0:
            _2563 <= _1286;
        1:
            _2563 <= _1734;
        2:
            _2563 <= _1878;
        default:
            _2563 <= _2022;
        endcase
    end
    always @* begin
        case (_2563)
        0:
            _2564 <= f_clk0;
        1:
            _2564 <= _1292;
        2:
            _2564 <= _1295;
        default:
            _2564 <= _1295;
        endcase
    end
    assign _2595 = 16'b0000111111111111;
    assign _2596 = _2595 < _2564;
    assign _2599 = _2596 ? _2593 : _2597;
    assign _59 = _2599;
    always @(posedge _402) begin
        if (_400)
            _2630 <= _2632;
        else
            _2630 <= _59;
    end
    assign _2634 = _2630 < _2633;
    assign _2635 = _2615 & _2634;
    assign _2636 = _2635 ? _2630 : _2633;
    assign _2627 = _71[23:12];
    assign _2637 = _2627 < _2636;
    assign _2638 = _2637 ? _2627 : _2636;
    assign _2626 = _2610 == _436;
    assign _2639 = _2626 ? _2636 : _2638;
    assign _2622 = _2620[7:0];
    assign _2617 = 2'b10;
    assign _2616 = 2'b01;
    assign _2601 = _2235 == _2238;
    assign _2600 = _2227 & _2230;
    assign _2602 = _2600 & _2601;
    assign _60 = _2602;
    always @(posedge _402) begin
        if (_400)
            _2615 <= _2303;
        else
            _2615 <= _60;
    end
    assign _2618 = _2615 ? _2617 : _2616;
    assign _2612 = 7'b0000000;
    assign _2619 = { _2612,
                     _2618 };
    assign _2610 = _71[31:24];
    assign _2611 = { gnd,
                     _2610 };
    assign _2620 = _2611 + _2619;
    assign _2621 = _2620[8:8];
    assign _2624 = _2621 ? _1101 : _2622;
    assign _2647 = { _2624,
                     _2639,
                     _2646 };
    assign _62 = host_cov_wdata;
    assign _2648 = _2329 ? _2647 : _62;
    always @(posedge _402) begin
        if (_2656)
            _2657[_2609] <= _2648;
    end
    assign _63 = _2238;
    always @(posedge _402) begin
        if (_400)
            _2608 <= _436;
        else
            _2608 <= _63;
    end
    assign _2235 = { _2234,
                     f_winner };
    assign _64 = _2235;
    always @(posedge _402) begin
        if (_400)
            _2238 <= _436;
        else
            _2238 <= _64;
    end
    assign _66 = host_cov_addr;
    assign _2605 = _2230 ? _2238 : _66;
    assign _2603 = ~ _2230;
    assign _68 = host_cover_en;
    assign _2227 = _2150 & _68;
    assign _2604 = _2227 & _2603;
    assign _69 = _2604;
    always @(posedge _402) begin
        if (_400)
            _2230 <= _2303;
        else
            _2230 <= _69;
    end
    assign _70 = _2230;
    always @(posedge _402) begin
        if (_400)
            _2329 <= _2303;
        else
            _2329 <= _70;
    end
    assign _2609 = _2329 ? _2608 : _2605;
    assign _2658 = _2657[_2609];
    always @(posedge _402) begin
        if (_2663)
            _2664 <= _2658;
    end
    assign _71 = _2664;
    assign _2665 = ~ f_sweeping;
    assign _2666 = _2320 & _2665;
    assign _2668 = _2666 ? _71 : _2660;
    assign _3218 = _2673 == _2365;
    assign _3219 = _2670 & _3218;
    assign _3216 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _402) begin
        if (_400)
            _3220 <= _3216;
        else
            if (_3219)
                _3220 <= _92;
    end
    assign _3212 = _2673 == _2366;
    assign _3213 = _2670 & _3212;
    always @(posedge _402) begin
        if (_400)
            _3214 <= _3216;
        else
            if (_3213)
                _3214 <= _92;
    end
    assign _3206 = _2673 == _2367;
    assign _3207 = _2670 & _3206;
    always @(posedge _402) begin
        if (_400)
            _3208 <= _3216;
        else
            if (_3207)
                _3208 <= _92;
    end
    assign _3200 = _2673 == _676;
    assign _3201 = _2670 & _3200;
    always @(posedge _402) begin
        if (_400)
            _3202 <= _3216;
        else
            if (_3201)
                _3202 <= _92;
    end
    assign _3194 = _2673 == _2371;
    assign _3195 = _2670 & _3194;
    always @(posedge _402) begin
        if (_400)
            _3196 <= _3216;
        else
            if (_3195)
                _3196 <= _92;
    end
    assign _3188 = _2673 == _675;
    assign _3189 = _2670 & _3188;
    always @(posedge _402) begin
        if (_400)
            _3190 <= _3216;
        else
            if (_3189)
                _3190 <= _92;
    end
    assign _3182 = _2673 == _714;
    assign _3183 = _2670 & _3182;
    always @(posedge _402) begin
        if (_400)
            _3184 <= _3216;
        else
            if (_3183)
                _3184 <= _92;
    end
    assign _2675 = _2673 + _714;
    assign _2676 = _2670 ? _2675 : _2673;
    assign _74 = _2676;
    always @(posedge _402) begin
        if (_400)
            _2673 <= _673;
        else
            _2673 <= _74;
    end
    assign _3176 = _2673 == _673;
    assign _3177 = _2670 & _3176;
    assign _3143 = _3034 - _3139;
    assign _2684 = 29'b11111111111111111111111111111;
    assign _2683 = 29'b00000000000000000000000000000;
    assign _2686 = 29'b00000000000000000000000000001;
    assign _2687 = ts_hi_m1 + _2686;
    assign _2680 = ts_reg[2:0];
    assign _2682 = _2680 == _2365;
    assign _2688 = _2682 ? _2687 : ts_hi_m1;
    assign _75 = _2688;
    always @(posedge _402) begin
        if (_400)
            ts_hi_m1 <= _2684;
        else
            ts_hi_m1 <= _75;
    end
    assign _3141 = ts_reg[31:3];
    assign _2706 = _2693 + _714;
    assign _2702 = _2693 == _2365;
    assign _2703 = ~ _2702;
    assign _2700 = _1679[0:0];
    assign _2704 = _2700 & _2703;
    assign _2707 = _2704 ? _2706 : _2693;
    assign _2697 = _1679[0:0];
    assign _2698 = ~ _2697;
    assign _2695 = f_changed[0:0];
    assign _2694 = f_chg_now[0:0];
    assign _2696 = _2694 & _2695;
    assign _2699 = _2696 & _2698;
    assign _2709 = _2699 ? _714 : _2707;
    assign _2690 = _1233 == _2616;
    assign _2710 = _2690 ? _2709 : _2693;
    assign _76 = _2710;
    always @(posedge _402) begin
        if (_400)
            _2693 <= _673;
        else
            _2693 <= _76;
    end
    assign _3132 = _1679[0:0];
    assign _3134 = _3132 ? _2693 : _673;
    assign _2727 = _2714 + _714;
    assign _2723 = _2714 == _2365;
    assign _2724 = ~ _2723;
    assign _2721 = _1679[1:1];
    assign _2725 = _2721 & _2724;
    assign _2728 = _2725 ? _2727 : _2714;
    assign _2718 = _1679[1:1];
    assign _2719 = ~ _2718;
    assign _2716 = f_changed[1:1];
    assign _2715 = f_chg_now[1:1];
    assign _2717 = _2715 & _2716;
    assign _2720 = _2717 & _2719;
    assign _2730 = _2720 ? _714 : _2728;
    assign _2711 = _1233 == _2616;
    assign _2731 = _2711 ? _2730 : _2714;
    assign _77 = _2731;
    always @(posedge _402) begin
        if (_400)
            _2714 <= _673;
        else
            _2714 <= _77;
    end
    assign _3129 = _1679[1:1];
    assign _3131 = _3129 ? _2714 : _673;
    assign _3135 = _3091 ? _3134 : _3131;
    assign _2748 = _2735 + _714;
    assign _2744 = _2735 == _2365;
    assign _2745 = ~ _2744;
    assign _2742 = _1679[2:2];
    assign _2746 = _2742 & _2745;
    assign _2749 = _2746 ? _2748 : _2735;
    assign _2739 = _1679[2:2];
    assign _2740 = ~ _2739;
    assign _2737 = f_changed[2:2];
    assign _2736 = f_chg_now[2:2];
    assign _2738 = _2736 & _2737;
    assign _2741 = _2738 & _2740;
    assign _2751 = _2741 ? _714 : _2749;
    assign _2732 = _1233 == _2616;
    assign _2752 = _2732 ? _2751 : _2735;
    assign _78 = _2752;
    always @(posedge _402) begin
        if (_400)
            _2735 <= _673;
        else
            _2735 <= _78;
    end
    assign _3125 = _1679[2:2];
    assign _3127 = _3125 ? _2735 : _673;
    assign _2769 = _2756 + _714;
    assign _2765 = _2756 == _2365;
    assign _2766 = ~ _2765;
    assign _2763 = _1679[3:3];
    assign _2767 = _2763 & _2766;
    assign _2770 = _2767 ? _2769 : _2756;
    assign _2760 = _1679[3:3];
    assign _2761 = ~ _2760;
    assign _2758 = f_changed[3:3];
    assign _2757 = f_chg_now[3:3];
    assign _2759 = _2757 & _2758;
    assign _2762 = _2759 & _2761;
    assign _2772 = _2762 ? _714 : _2770;
    assign _2753 = _1233 == _2616;
    assign _2773 = _2753 ? _2772 : _2756;
    assign _79 = _2773;
    always @(posedge _402) begin
        if (_400)
            _2756 <= _673;
        else
            _2756 <= _79;
    end
    assign _3122 = _1679[3:3];
    assign _3124 = _3122 ? _2756 : _673;
    assign _3128 = _3094 ? _3127 : _3124;
    assign _3136 = _3093 ? _3135 : _3128;
    assign _2790 = _2777 + _714;
    assign _2786 = _2777 == _2365;
    assign _2787 = ~ _2786;
    assign _2784 = _1679[4:4];
    assign _2788 = _2784 & _2787;
    assign _2791 = _2788 ? _2790 : _2777;
    assign _2781 = _1679[4:4];
    assign _2782 = ~ _2781;
    assign _2779 = f_changed[4:4];
    assign _2778 = f_chg_now[4:4];
    assign _2780 = _2778 & _2779;
    assign _2783 = _2780 & _2782;
    assign _2793 = _2783 ? _714 : _2791;
    assign _2774 = _1233 == _2616;
    assign _2794 = _2774 ? _2793 : _2777;
    assign _80 = _2794;
    always @(posedge _402) begin
        if (_400)
            _2777 <= _673;
        else
            _2777 <= _80;
    end
    assign _3117 = _1679[4:4];
    assign _3119 = _3117 ? _2777 : _673;
    assign _2811 = _2798 + _714;
    assign _2807 = _2798 == _2365;
    assign _2808 = ~ _2807;
    assign _2805 = _1679[5:5];
    assign _2809 = _2805 & _2808;
    assign _2812 = _2809 ? _2811 : _2798;
    assign _2802 = _1679[5:5];
    assign _2803 = ~ _2802;
    assign _2800 = f_changed[5:5];
    assign _2799 = f_chg_now[5:5];
    assign _2801 = _2799 & _2800;
    assign _2804 = _2801 & _2803;
    assign _2814 = _2804 ? _714 : _2812;
    assign _2795 = _1233 == _2616;
    assign _2815 = _2795 ? _2814 : _2798;
    assign _81 = _2815;
    always @(posedge _402) begin
        if (_400)
            _2798 <= _673;
        else
            _2798 <= _81;
    end
    assign _3114 = _1679[5:5];
    assign _3116 = _3114 ? _2798 : _673;
    assign _3120 = _3098 ? _3119 : _3116;
    assign _2832 = _2819 + _714;
    assign _2828 = _2819 == _2365;
    assign _2829 = ~ _2828;
    assign _2826 = _1679[6:6];
    assign _2830 = _2826 & _2829;
    assign _2833 = _2830 ? _2832 : _2819;
    assign _2823 = _1679[6:6];
    assign _2824 = ~ _2823;
    assign _2821 = f_changed[6:6];
    assign _2820 = f_chg_now[6:6];
    assign _2822 = _2820 & _2821;
    assign _2825 = _2822 & _2824;
    assign _2835 = _2825 ? _714 : _2833;
    assign _2816 = _1233 == _2616;
    assign _2836 = _2816 ? _2835 : _2819;
    assign _82 = _2836;
    always @(posedge _402) begin
        if (_400)
            _2819 <= _673;
        else
            _2819 <= _82;
    end
    assign _3110 = _1679[6:6];
    assign _3112 = _3110 ? _2819 : _673;
    assign _2853 = _2840 + _714;
    assign _2849 = _2840 == _2365;
    assign _2850 = ~ _2849;
    assign _2847 = _1679[7:7];
    assign _2851 = _2847 & _2850;
    assign _2854 = _2851 ? _2853 : _2840;
    assign _2844 = _1679[7:7];
    assign _2845 = ~ _2844;
    assign _2842 = f_changed[7:7];
    assign _2841 = f_chg_now[7:7];
    assign _2843 = _2841 & _2842;
    assign _2846 = _2843 & _2845;
    assign _2856 = _2846 ? _714 : _2854;
    assign _2837 = _1233 == _2616;
    assign _2857 = _2837 ? _2856 : _2840;
    assign _83 = _2857;
    always @(posedge _402) begin
        if (_400)
            _2840 <= _673;
        else
            _2840 <= _83;
    end
    assign _3107 = _1679[7:7];
    assign _3109 = _3107 ? _2840 : _673;
    assign _3113 = _3101 ? _3112 : _3109;
    assign _3121 = _3100 ? _3120 : _3113;
    assign _3137 = _3097 ? _3136 : _3121;
    assign _3102 = _1708[7:7];
    assign _3101 = _1708[6:6];
    assign _3103 = _3101 | _3102;
    assign _3099 = _1708[5:5];
    assign _3098 = _1708[4:4];
    assign _3100 = _3098 | _3099;
    assign _3104 = _3100 | _3103;
    assign _3095 = _1708[3:3];
    assign _3094 = _1708[2:2];
    assign _3096 = _3094 | _3095;
    assign _3092 = _1708[1:1];
    assign _3091 = _1708[0:0];
    assign _3093 = _3091 | _3092;
    assign _3097 = _3093 | _3096;
    assign _3105 = _3097 | _3104;
    assign _3138 = _3105 ? _3137 : _673;
    assign _2875 = _2862 + _714;
    assign _2871 = _2862 == _2365;
    assign _2872 = ~ _2871;
    assign _2869 = f_changed[0:0];
    assign _2873 = _2869 & _2872;
    assign _2876 = _2873 ? _2875 : _2862;
    assign _2866 = f_changed[0:0];
    assign _2867 = ~ _2866;
    assign _2865 = f_chg_now[0:0];
    assign _2868 = _2865 & _2867;
    assign _2878 = _2868 ? _714 : _2876;
    assign _2859 = _1233 == _2617;
    assign _2864 = _2859 ? _673 : _2862;
    assign _2858 = _1233 == _2616;
    assign _2879 = _2858 ? _2878 : _2864;
    assign _84 = _2879;
    always @(posedge _402) begin
        if (_400)
            _2862 <= _673;
        else
            _2862 <= _84;
    end
    assign _3080 = f_watch[0:0];
    assign _3079 = f_changed[0:0];
    assign _3081 = _3079 & _3080;
    assign _3083 = _3081 ? _2862 : _673;
    assign _2897 = _2884 + _714;
    assign _2893 = _2884 == _2365;
    assign _2894 = ~ _2893;
    assign _2891 = f_changed[1:1];
    assign _2895 = _2891 & _2894;
    assign _2898 = _2895 ? _2897 : _2884;
    assign _2888 = f_changed[1:1];
    assign _2889 = ~ _2888;
    assign _2887 = f_chg_now[1:1];
    assign _2890 = _2887 & _2889;
    assign _2900 = _2890 ? _714 : _2898;
    assign _2881 = _1233 == _2617;
    assign _2886 = _2881 ? _673 : _2884;
    assign _2880 = _1233 == _2616;
    assign _2901 = _2880 ? _2900 : _2886;
    assign _85 = _2901;
    always @(posedge _402) begin
        if (_400)
            _2884 <= _673;
        else
            _2884 <= _85;
    end
    assign _3075 = f_watch[1:1];
    assign _3074 = f_changed[1:1];
    assign _3076 = _3074 & _3075;
    assign _3078 = _3076 ? _2884 : _673;
    assign _3084 = _3078 < _3083;
    assign _3085 = _3084 ? _3083 : _3078;
    assign _2919 = _2906 + _714;
    assign _2915 = _2906 == _2365;
    assign _2916 = ~ _2915;
    assign _2913 = f_changed[2:2];
    assign _2917 = _2913 & _2916;
    assign _2920 = _2917 ? _2919 : _2906;
    assign _2910 = f_changed[2:2];
    assign _2911 = ~ _2910;
    assign _2909 = f_chg_now[2:2];
    assign _2912 = _2909 & _2911;
    assign _2922 = _2912 ? _714 : _2920;
    assign _2903 = _1233 == _2617;
    assign _2908 = _2903 ? _673 : _2906;
    assign _2902 = _1233 == _2616;
    assign _2923 = _2902 ? _2922 : _2908;
    assign _86 = _2923;
    always @(posedge _402) begin
        if (_400)
            _2906 <= _673;
        else
            _2906 <= _86;
    end
    assign _3068 = f_watch[2:2];
    assign _3067 = f_changed[2:2];
    assign _3069 = _3067 & _3068;
    assign _3071 = _3069 ? _2906 : _673;
    assign _2941 = _2928 + _714;
    assign _2937 = _2928 == _2365;
    assign _2938 = ~ _2937;
    assign _2935 = f_changed[3:3];
    assign _2939 = _2935 & _2938;
    assign _2942 = _2939 ? _2941 : _2928;
    assign _2932 = f_changed[3:3];
    assign _2933 = ~ _2932;
    assign _2931 = f_chg_now[3:3];
    assign _2934 = _2931 & _2933;
    assign _2944 = _2934 ? _714 : _2942;
    assign _2925 = _1233 == _2617;
    assign _2930 = _2925 ? _673 : _2928;
    assign _2924 = _1233 == _2616;
    assign _2945 = _2924 ? _2944 : _2930;
    assign _87 = _2945;
    always @(posedge _402) begin
        if (_400)
            _2928 <= _673;
        else
            _2928 <= _87;
    end
    assign _3063 = f_watch[3:3];
    assign _3062 = f_changed[3:3];
    assign _3064 = _3062 & _3063;
    assign _3066 = _3064 ? _2928 : _673;
    assign _3072 = _3066 < _3071;
    assign _3073 = _3072 ? _3071 : _3066;
    assign _3086 = _3073 < _3085;
    assign _3087 = _3086 ? _3085 : _3073;
    assign _2963 = _2950 + _714;
    assign _2959 = _2950 == _2365;
    assign _2960 = ~ _2959;
    assign _2957 = f_changed[4:4];
    assign _2961 = _2957 & _2960;
    assign _2964 = _2961 ? _2963 : _2950;
    assign _2954 = f_changed[4:4];
    assign _2955 = ~ _2954;
    assign _2953 = f_chg_now[4:4];
    assign _2956 = _2953 & _2955;
    assign _2966 = _2956 ? _714 : _2964;
    assign _2947 = _1233 == _2617;
    assign _2952 = _2947 ? _673 : _2950;
    assign _2946 = _1233 == _2616;
    assign _2967 = _2946 ? _2966 : _2952;
    assign _88 = _2967;
    always @(posedge _402) begin
        if (_400)
            _2950 <= _673;
        else
            _2950 <= _88;
    end
    assign _3054 = f_watch[4:4];
    assign _3053 = f_changed[4:4];
    assign _3055 = _3053 & _3054;
    assign _3057 = _3055 ? _2950 : _673;
    assign _2985 = _2972 + _714;
    assign _2981 = _2972 == _2365;
    assign _2982 = ~ _2981;
    assign _2979 = f_changed[5:5];
    assign _2983 = _2979 & _2982;
    assign _2986 = _2983 ? _2985 : _2972;
    assign _2976 = f_changed[5:5];
    assign _2977 = ~ _2976;
    assign _2975 = f_chg_now[5:5];
    assign _2978 = _2975 & _2977;
    assign _2988 = _2978 ? _714 : _2986;
    assign _2969 = _1233 == _2617;
    assign _2974 = _2969 ? _673 : _2972;
    assign _2968 = _1233 == _2616;
    assign _2989 = _2968 ? _2988 : _2974;
    assign _89 = _2989;
    always @(posedge _402) begin
        if (_400)
            _2972 <= _673;
        else
            _2972 <= _89;
    end
    assign _3049 = f_watch[5:5];
    assign _3048 = f_changed[5:5];
    assign _3050 = _3048 & _3049;
    assign _3052 = _3050 ? _2972 : _673;
    assign _3058 = _3052 < _3057;
    assign _3059 = _3058 ? _3057 : _3052;
    assign _3007 = _2994 + _714;
    assign _3003 = _2994 == _2365;
    assign _3004 = ~ _3003;
    assign _3001 = f_changed[6:6];
    assign _3005 = _3001 & _3004;
    assign _3008 = _3005 ? _3007 : _2994;
    assign _2998 = f_changed[6:6];
    assign _2999 = ~ _2998;
    assign _2997 = f_chg_now[6:6];
    assign _3000 = _2997 & _2999;
    assign _3010 = _3000 ? _714 : _3008;
    assign _2991 = _1233 == _2617;
    assign _2996 = _2991 ? _673 : _2994;
    assign _2990 = _1233 == _2616;
    assign _3011 = _2990 ? _3010 : _2996;
    assign _90 = _3011;
    always @(posedge _402) begin
        if (_400)
            _2994 <= _673;
        else
            _2994 <= _90;
    end
    assign _3042 = f_watch[6:6];
    assign _3041 = f_changed[6:6];
    assign _3043 = _3041 & _3042;
    assign _3045 = _3043 ? _2994 : _673;
    assign _3029 = _3016 + _714;
    assign _3025 = _3016 == _2365;
    assign _3026 = ~ _3025;
    assign _3023 = f_changed[7:7];
    assign _3027 = _3023 & _3026;
    assign _3030 = _3027 ? _3029 : _3016;
    assign _3020 = f_changed[7:7];
    assign _3021 = ~ _3020;
    assign _3019 = f_chg_now[7:7];
    assign _3022 = _3019 & _3021;
    assign _3032 = _3022 ? _714 : _3030;
    assign _3013 = _1233 == _2617;
    assign _3018 = _3013 ? _673 : _3016;
    assign _3012 = _1233 == _2616;
    assign _3033 = _3012 ? _3032 : _3018;
    assign _91 = _3033;
    always @(posedge _402) begin
        if (_400)
            _3016 <= _673;
        else
            _3016 <= _91;
    end
    assign _3037 = f_watch[7:7];
    assign _3036 = f_changed[7:7];
    assign _3038 = _3036 & _3037;
    assign _3040 = _3038 ? _3016 : _673;
    assign _3046 = _3040 < _3045;
    assign _3047 = _3046 ? _3045 : _3040;
    assign _3060 = _3047 < _3059;
    assign _3061 = _3060 ? _3059 : _3047;
    assign _3088 = _3061 < _3087;
    assign _3089 = _3088 ? _3087 : _3061;
    assign _3090 = f_unexp_now ? _3089 : _673;
    assign _3139 = f_amb_now ? _3138 : _3090;
    assign _3034 = ts_reg[2:0];
    assign _3140 = _3034 < _3139;
    assign _3142 = _3140 ? ts_hi_m1 : _3141;
    assign _3144 = { _3142,
                     _3143 };
    assign _3148 = { _3144,
                     _2234,
                     _3147,
                     _1261 };
    always @(posedge _402) begin
        if (_400)
            _3151 <= _3216;
        else
            _3151 <= _3148;
    end
    assign _92 = _3151;
    always @(posedge _402) begin
        if (_400)
            _3178 <= _3216;
        else
            if (_3177)
                _3178 <= _92;
    end
    assign _3171 = _3169 + _714;
    assign _2555 = 4'b0000;
    assign _3160 = 4'b0001;
    assign _3161 = _94 + _3160;
    assign _3159 = _94 - _3160;
    assign _3162 = _2670 ? _3161 : _3159;
    assign _2212 = 4'b1000;
    assign _2213 = _94 == _2212;
    assign _2669 = ~ _2213;
    always @(posedge _402) begin
        if (_400)
            _3154 <= _2303;
        else
            _3154 <= f_viol_now;
    end
    assign _93 = _3154;
    assign _2670 = _93 & _2669;
    assign _3157 = _2670 ^ _3156;
    assign _3163 = _3157 ? _3162 : _94;
    always @(posedge _402) begin
        if (_400)
            _3166 <= _2555;
        else
            _3166 <= _3163;
    end
    assign _94 = _3166;
    assign _2556 = _94 == _2555;
    assign _3155 = ~ _2556;
    assign _96 = host_vlog_pop;
    assign _3156 = _96 & _3155;
    assign _3172 = _3156 ? _3171 : _3169;
    assign _97 = _3172;
    always @(posedge _402) begin
        if (_400)
            _3169 <= _673;
        else
            _3169 <= _97;
    end
    always @* begin
        case (_3169)
        0:
            _3221 <= _3178;
        1:
            _3221 <= _3184;
        2:
            _3221 <= _3190;
        3:
            _3221 <= _3196;
        4:
            _3221 <= _3202;
        5:
            _3221 <= _3208;
        6:
            _3221 <= _3214;
        default:
            _3221 <= _3220;
        endcase
    end
    assign _3428 = 5'b11111;
    assign _3429 = _3228 == _3428;
    assign _3430 = _3225 & _3429;
    always @(posedge _402) begin
        if (_400)
            _3431 <= _436;
        else
            if (_3430)
                _3431 <= _274;
    end
    assign _3422 = 5'b11110;
    assign _3423 = _3228 == _3422;
    assign _3424 = _3225 & _3423;
    always @(posedge _402) begin
        if (_400)
            _3425 <= _436;
        else
            if (_3424)
                _3425 <= _274;
    end
    assign _3416 = 5'b11101;
    assign _3417 = _3228 == _3416;
    assign _3418 = _3225 & _3417;
    always @(posedge _402) begin
        if (_400)
            _3419 <= _436;
        else
            if (_3418)
                _3419 <= _274;
    end
    assign _3410 = 5'b11100;
    assign _3411 = _3228 == _3410;
    assign _3412 = _3225 & _3411;
    always @(posedge _402) begin
        if (_400)
            _3413 <= _436;
        else
            if (_3412)
                _3413 <= _274;
    end
    assign _3404 = 5'b11011;
    assign _3405 = _3228 == _3404;
    assign _3406 = _3225 & _3405;
    always @(posedge _402) begin
        if (_400)
            _3407 <= _436;
        else
            if (_3406)
                _3407 <= _274;
    end
    assign _3398 = 5'b11010;
    assign _3399 = _3228 == _3398;
    assign _3400 = _3225 & _3399;
    always @(posedge _402) begin
        if (_400)
            _3401 <= _436;
        else
            if (_3400)
                _3401 <= _274;
    end
    assign _3392 = 5'b11001;
    assign _3393 = _3228 == _3392;
    assign _3394 = _3225 & _3393;
    always @(posedge _402) begin
        if (_400)
            _3395 <= _436;
        else
            if (_3394)
                _3395 <= _274;
    end
    assign _3386 = 5'b11000;
    assign _3387 = _3228 == _3386;
    assign _3388 = _3225 & _3387;
    always @(posedge _402) begin
        if (_400)
            _3389 <= _436;
        else
            if (_3388)
                _3389 <= _274;
    end
    assign _3380 = 5'b10111;
    assign _3381 = _3228 == _3380;
    assign _3382 = _3225 & _3381;
    always @(posedge _402) begin
        if (_400)
            _3383 <= _436;
        else
            if (_3382)
                _3383 <= _274;
    end
    assign _3374 = 5'b10110;
    assign _3375 = _3228 == _3374;
    assign _3376 = _3225 & _3375;
    always @(posedge _402) begin
        if (_400)
            _3377 <= _436;
        else
            if (_3376)
                _3377 <= _274;
    end
    assign _3368 = 5'b10101;
    assign _3369 = _3228 == _3368;
    assign _3370 = _3225 & _3369;
    always @(posedge _402) begin
        if (_400)
            _3371 <= _436;
        else
            if (_3370)
                _3371 <= _274;
    end
    assign _3362 = 5'b10100;
    assign _3363 = _3228 == _3362;
    assign _3364 = _3225 & _3363;
    always @(posedge _402) begin
        if (_400)
            _3365 <= _436;
        else
            if (_3364)
                _3365 <= _274;
    end
    assign _3356 = 5'b10011;
    assign _3357 = _3228 == _3356;
    assign _3358 = _3225 & _3357;
    always @(posedge _402) begin
        if (_400)
            _3359 <= _436;
        else
            if (_3358)
                _3359 <= _274;
    end
    assign _3350 = 5'b10010;
    assign _3351 = _3228 == _3350;
    assign _3352 = _3225 & _3351;
    always @(posedge _402) begin
        if (_400)
            _3353 <= _436;
        else
            if (_3352)
                _3353 <= _274;
    end
    assign _3344 = 5'b10001;
    assign _3345 = _3228 == _3344;
    assign _3346 = _3225 & _3345;
    always @(posedge _402) begin
        if (_400)
            _3347 <= _436;
        else
            if (_3346)
                _3347 <= _274;
    end
    assign _3338 = 5'b10000;
    assign _3339 = _3228 == _3338;
    assign _3340 = _3225 & _3339;
    always @(posedge _402) begin
        if (_400)
            _3341 <= _436;
        else
            if (_3340)
                _3341 <= _274;
    end
    assign _3332 = 5'b01111;
    assign _3333 = _3228 == _3332;
    assign _3334 = _3225 & _3333;
    always @(posedge _402) begin
        if (_400)
            _3335 <= _436;
        else
            if (_3334)
                _3335 <= _274;
    end
    assign _3326 = 5'b01110;
    assign _3327 = _3228 == _3326;
    assign _3328 = _3225 & _3327;
    always @(posedge _402) begin
        if (_400)
            _3329 <= _436;
        else
            if (_3328)
                _3329 <= _274;
    end
    assign _3320 = 5'b01101;
    assign _3321 = _3228 == _3320;
    assign _3322 = _3225 & _3321;
    always @(posedge _402) begin
        if (_400)
            _3323 <= _436;
        else
            if (_3322)
                _3323 <= _274;
    end
    assign _3314 = 5'b01100;
    assign _3315 = _3228 == _3314;
    assign _3316 = _3225 & _3315;
    always @(posedge _402) begin
        if (_400)
            _3317 <= _436;
        else
            if (_3316)
                _3317 <= _274;
    end
    assign _3308 = 5'b01011;
    assign _3309 = _3228 == _3308;
    assign _3310 = _3225 & _3309;
    always @(posedge _402) begin
        if (_400)
            _3311 <= _436;
        else
            if (_3310)
                _3311 <= _274;
    end
    assign _3302 = 5'b01010;
    assign _3303 = _3228 == _3302;
    assign _3304 = _3225 & _3303;
    always @(posedge _402) begin
        if (_400)
            _3305 <= _436;
        else
            if (_3304)
                _3305 <= _274;
    end
    assign _3296 = 5'b01001;
    assign _3297 = _3228 == _3296;
    assign _3298 = _3225 & _3297;
    always @(posedge _402) begin
        if (_400)
            _3299 <= _436;
        else
            if (_3298)
                _3299 <= _274;
    end
    assign _3290 = 5'b01000;
    assign _3291 = _3228 == _3290;
    assign _3292 = _3225 & _3291;
    always @(posedge _402) begin
        if (_400)
            _3293 <= _436;
        else
            if (_3292)
                _3293 <= _274;
    end
    assign _3284 = 5'b00111;
    assign _3285 = _3228 == _3284;
    assign _3286 = _3225 & _3285;
    always @(posedge _402) begin
        if (_400)
            _3287 <= _436;
        else
            if (_3286)
                _3287 <= _274;
    end
    assign _3278 = 5'b00110;
    assign _3279 = _3228 == _3278;
    assign _3280 = _3225 & _3279;
    always @(posedge _402) begin
        if (_400)
            _3281 <= _436;
        else
            if (_3280)
                _3281 <= _274;
    end
    assign _3272 = 5'b00101;
    assign _3273 = _3228 == _3272;
    assign _3274 = _3225 & _3273;
    always @(posedge _402) begin
        if (_400)
            _3275 <= _436;
        else
            if (_3274)
                _3275 <= _274;
    end
    assign _3266 = 5'b00100;
    assign _3267 = _3228 == _3266;
    assign _3268 = _3225 & _3267;
    always @(posedge _402) begin
        if (_400)
            _3269 <= _436;
        else
            if (_3268)
                _3269 <= _274;
    end
    assign _3260 = 5'b00011;
    assign _3261 = _3228 == _3260;
    assign _3262 = _3225 & _3261;
    always @(posedge _402) begin
        if (_400)
            _3263 <= _436;
        else
            if (_3262)
                _3263 <= _274;
    end
    assign _3254 = 5'b00010;
    assign _3255 = _3228 == _3254;
    assign _3256 = _3225 & _3255;
    always @(posedge _402) begin
        if (_400)
            _3257 <= _436;
        else
            if (_3256)
                _3257 <= _274;
    end
    assign _3249 = _3228 == _2545;
    assign _3250 = _3225 & _3249;
    always @(posedge _402) begin
        if (_400)
            _3251 <= _436;
        else
            if (_3250)
                _3251 <= _274;
    end
    assign _3230 = _3228 + _2545;
    assign _3231 = _3225 ? _3230 : _3228;
    assign _100 = _3231;
    always @(posedge _402) begin
        if (_400)
            _3228 <= _2543;
        else
            _3228 <= _100;
    end
    assign _3243 = _3228 == _2543;
    assign _3244 = _3225 & _3243;
    always @(posedge _402) begin
        if (_400)
            _3245 <= _436;
        else
            if (_3244)
                _3245 <= _274;
    end
    assign _3238 = _3236 + _2545;
    assign _3239 = _3233 ? _3238 : _3236;
    assign _101 = _3239;
    always @(posedge _402) begin
        if (_400)
            _3236 <= _2543;
        else
            _3236 <= _101;
    end
    always @* begin
        case (_3236)
        0:
            _3432 <= _3245;
        1:
            _3432 <= _3251;
        2:
            _3432 <= _3257;
        3:
            _3432 <= _3263;
        4:
            _3432 <= _3269;
        5:
            _3432 <= _3275;
        6:
            _3432 <= _3281;
        7:
            _3432 <= _3287;
        8:
            _3432 <= _3293;
        9:
            _3432 <= _3299;
        10:
            _3432 <= _3305;
        11:
            _3432 <= _3311;
        12:
            _3432 <= _3317;
        13:
            _3432 <= _3323;
        14:
            _3432 <= _3329;
        15:
            _3432 <= _3335;
        16:
            _3432 <= _3341;
        17:
            _3432 <= _3347;
        18:
            _3432 <= _3353;
        19:
            _3432 <= _3359;
        20:
            _3432 <= _3365;
        21:
            _3432 <= _3371;
        22:
            _3432 <= _3377;
        23:
            _3432 <= _3383;
        24:
            _3432 <= _3389;
        25:
            _3432 <= _3395;
        26:
            _3432 <= _3401;
        27:
            _3432 <= _3407;
        28:
            _3432 <= _3413;
        29:
            _3432 <= _3419;
        30:
            _3432 <= _3425;
        default:
            _3432 <= _3431;
        endcase
    end
    assign _3433 = 32'b00000000000000000000000000000001;
    assign _3434 = ts_reg + _3433;
    assign _105 = _3434;
    always @(posedge _402) begin
        if (_400)
            ts_reg <= _2660;
        else
            ts_reg <= _105;
    end
    assign _3436 = 2'b00;
    assign _3145 = { _2520,
                     f_unexp_now };
    assign _3147 = f_amb_now ? _3436 : _3145;
    always @(posedge _402) begin
        if (_400)
            _3437 <= _3436;
        else
            _3437 <= _3147;
    end
    always @(posedge _402) begin
        if (_400)
            _3440 <= _2303;
        else
            _3440 <= f_viol_now;
    end
    always @(posedge _402) begin
        if (_400)
            _3443 <= _3436;
        else
            _3443 <= f_winner;
    end
    always @(posedge _402) begin
        if (_400)
            _3446 <= _2303;
        else
            _3446 <= _2150;
    end
    assign _3447 = _1339[60:60];
    assign _3448 = f_in_eval & _3447;
    assign _3449 = ~ _2320;
    assign _3590 = _118 & _3589;
    assign _3591 = ~ _3590;
    assign _3471 = _1339[23:16];
    assign _3469 = _1702[86:79];
    assign _3468 = _1696[86:79];
    assign _3467 = _1690[86:79];
    assign _3466 = _1257[86:79];
    always @* begin
        case (f_winner)
        0:
            _3470 <= _3466;
        1:
            _3470 <= _3467;
        2:
            _3470 <= _3468;
        default:
            _3470 <= _3469;
        endcase
    end
    assign _3472 = f_entry_now ? _3471 : _3470;
    assign _3473 = _3472 & _3463;
    assign _3464 = ~ _3463;
    assign _3465 = f_poe & _3464;
    assign _3474 = _3465 | _3473;
    assign _3508 = _3474 | _3507;
    assign _3509 = _3453 ? _3508 : f_poe;
    assign _3511 = _409 ? _436 : _3509;
    assign _3513 = _2398 ? _436 : _3511;
    assign _115 = _3513;
    always @(posedge _402) begin
        if (_400)
            f_poe <= _436;
        else
            f_poe <= _115;
    end
    assign _3592 = f_poe & _3591;
    assign _118 = host_open_drain;
    assign _5728 = ~ _118;
    assign _3587 = f_lane1_out & _3581;
    assign _3586 = ~ f_lane1_out;
    assign _3584 = ~ f_lane0_out;
    assign _3585 = _3584 & _3581;
    assign _3583 = f_lane0_out & _3581;
    assign _3582 = ~ f_lane0_out;
    assign _3581 = f_pout[0:0];
    assign _3580 = _419[2:0];
    always @* begin
        case (_3580)
        0:
            _3588 <= _3581;
        1:
            _3588 <= f_lane0_out;
        2:
            _3588 <= _3582;
        3:
            _3588 <= _3583;
        4:
            _3588 <= _3585;
        5:
            _3588 <= f_lane1_out;
        6:
            _3588 <= _3586;
        default:
            _3588 <= _3587;
        endcase
    end
    assign _3578 = f_lane1_out & _3572;
    assign _3577 = ~ f_lane1_out;
    assign _3575 = ~ f_lane0_out;
    assign _3576 = _3575 & _3572;
    assign _3574 = f_lane0_out & _3572;
    assign _3573 = ~ f_lane0_out;
    assign _3572 = f_pout[1:1];
    assign _3571 = _419[5:3];
    always @* begin
        case (_3571)
        0:
            _3579 <= _3572;
        1:
            _3579 <= f_lane0_out;
        2:
            _3579 <= _3573;
        3:
            _3579 <= _3574;
        4:
            _3579 <= _3576;
        5:
            _3579 <= f_lane1_out;
        6:
            _3579 <= _3577;
        default:
            _3579 <= _3578;
        endcase
    end
    assign _3569 = f_lane1_out & _3563;
    assign _3568 = ~ f_lane1_out;
    assign _3566 = ~ f_lane0_out;
    assign _3567 = _3566 & _3563;
    assign _3565 = f_lane0_out & _3563;
    assign _3564 = ~ f_lane0_out;
    assign _3563 = f_pout[2:2];
    assign _3562 = _419[8:6];
    always @* begin
        case (_3562)
        0:
            _3570 <= _3563;
        1:
            _3570 <= f_lane0_out;
        2:
            _3570 <= _3564;
        3:
            _3570 <= _3565;
        4:
            _3570 <= _3567;
        5:
            _3570 <= f_lane1_out;
        6:
            _3570 <= _3568;
        default:
            _3570 <= _3569;
        endcase
    end
    assign _3560 = f_lane1_out & _3554;
    assign _3559 = ~ f_lane1_out;
    assign _3557 = ~ f_lane0_out;
    assign _3558 = _3557 & _3554;
    assign _3556 = f_lane0_out & _3554;
    assign _3555 = ~ f_lane0_out;
    assign _3554 = f_pout[3:3];
    assign _3553 = _419[11:9];
    always @* begin
        case (_3553)
        0:
            _3561 <= _3554;
        1:
            _3561 <= f_lane0_out;
        2:
            _3561 <= _3555;
        3:
            _3561 <= _3556;
        4:
            _3561 <= _3558;
        5:
            _3561 <= f_lane1_out;
        6:
            _3561 <= _3559;
        default:
            _3561 <= _3560;
        endcase
    end
    assign _3551 = f_lane1_out & _3545;
    assign _3550 = ~ f_lane1_out;
    assign _3548 = ~ f_lane0_out;
    assign _3549 = _3548 & _3545;
    assign _3547 = f_lane0_out & _3545;
    assign _3546 = ~ f_lane0_out;
    assign _3545 = f_pout[4:4];
    assign _3544 = _419[14:12];
    always @* begin
        case (_3544)
        0:
            _3552 <= _3545;
        1:
            _3552 <= f_lane0_out;
        2:
            _3552 <= _3546;
        3:
            _3552 <= _3547;
        4:
            _3552 <= _3549;
        5:
            _3552 <= f_lane1_out;
        6:
            _3552 <= _3550;
        default:
            _3552 <= _3551;
        endcase
    end
    assign _3542 = f_lane1_out & _3536;
    assign _3541 = ~ f_lane1_out;
    assign _3539 = ~ f_lane0_out;
    assign _3540 = _3539 & _3536;
    assign _3538 = f_lane0_out & _3536;
    assign _3537 = ~ f_lane0_out;
    assign _3536 = f_pout[5:5];
    assign _3535 = _419[17:15];
    always @* begin
        case (_3535)
        0:
            _3543 <= _3536;
        1:
            _3543 <= f_lane0_out;
        2:
            _3543 <= _3537;
        3:
            _3543 <= _3538;
        4:
            _3543 <= _3540;
        5:
            _3543 <= f_lane1_out;
        6:
            _3543 <= _3541;
        default:
            _3543 <= _3542;
        endcase
    end
    assign _3533 = f_lane1_out & _3527;
    assign _3532 = ~ f_lane1_out;
    assign _3530 = ~ f_lane0_out;
    assign _3531 = _3530 & _3527;
    assign _3529 = f_lane0_out & _3527;
    assign _3528 = ~ f_lane0_out;
    assign _3527 = f_pout[6:6];
    assign _3526 = _419[20:18];
    always @* begin
        case (_3526)
        0:
            _3534 <= _3527;
        1:
            _3534 <= f_lane0_out;
        2:
            _3534 <= _3528;
        3:
            _3534 <= _3529;
        4:
            _3534 <= _3531;
        5:
            _3534 <= f_lane1_out;
        6:
            _3534 <= _3532;
        default:
            _3534 <= _3533;
        endcase
    end
    assign _3524 = f_lane1_out & _3518;
    assign _3523 = ~ f_lane1_out;
    assign _3521 = ~ f_lane0_out;
    assign _3522 = _3521 & _3518;
    assign _3520 = f_lane0_out & _3518;
    assign _3519 = ~ f_lane0_out;
    assign _5720 = { _5718,
                     _5717 };
    assign _5717 = _1600[0:0];
    assign _5718 = { _5717,
                     _5717 };
    assign _5719 = { _5718,
                     _5718 };
    assign _5721 = { _5719,
                     _5720 };
    assign _5722 = { _5721,
                     _5717 };
    assign _5723 = _5722 & _3507;
    assign _3505 = _3501 & _3499;
    assign _3504 = _3501 & _3497;
    assign _3503 = _3501 & _3494;
    assign _3501 = ~ _3488;
    assign _3502 = _3501 & _3491;
    assign _3499 = _3496 & _3493;
    assign _3500 = _3488 & _3499;
    assign _3496 = ~ _3489;
    assign _3497 = _3496 & _3490;
    assign _3498 = _3488 & _3497;
    assign _3493 = ~ _3490;
    assign _3494 = _3489 & _3493;
    assign _3495 = _3488 & _3494;
    assign _3490 = _3487[0:0];
    assign _3489 = _3487[1:1];
    assign _3491 = _3489 & _3490;
    assign _3488 = _3487[2:2];
    assign _3492 = _3488 & _3491;
    assign _3506 = { _3492,
                     _3495,
                     _3498,
                     _3500,
                     _3502,
                     _3503,
                     _3504,
                     _3505 };
    assign _3475 = ~ f_entry_now;
    assign _3481 = _3475 & _3480;
    assign _3507 = _3481 ? _3506 : _436;
    assign _5715 = ~ _3507;
    assign _5711 = _1339[15:8];
    assign _5709 = _1702[78:71];
    assign _5708 = _1696[78:71];
    assign _5707 = _1690[78:71];
    assign _5706 = _1257[78:71];
    always @* begin
        case (f_winner)
        0:
            _5710 <= _5706;
        1:
            _5710 <= _5707;
        2:
            _5710 <= _5708;
        default:
            _5710 <= _5709;
        endcase
    end
    assign _5712 = f_entry_now ? _5711 : _5710;
    assign _5713 = _5712 & _3463;
    assign _3462 = _1339[7:0];
    assign _3460 = _1702[70:63];
    assign _3459 = _1696[70:63];
    assign _3458 = _1690[70:63];
    assign _3457 = _1257[70:63];
    always @* begin
        case (f_winner)
        0:
            _3461 <= _3457;
        1:
            _3461 <= _3458;
        2:
            _3461 <= _3459;
        default:
            _3461 <= _3460;
        endcase
    end
    assign _3463 = f_entry_now ? _3462 : _3461;
    assign _5704 = ~ _3463;
    assign _5705 = f_pout & _5704;
    assign _5714 = _5705 | _5713;
    assign _5716 = _5714 & _5715;
    assign _5724 = _5716 | _5723;
    assign _3451 = _1631 == _3436;
    assign _3452 = _3451 | _1633;
    assign _3453 = f_act_en & _3452;
    assign _5725 = _3453 ? _5724 : f_pout;
    assign _2341 = { gnd,
                     _181 };
    assign _2342 = _2341 < _424;
    assign _2339 = { gnd,
                     _179 };
    assign _2340 = _2339 < _424;
    assign _2343 = _2340 & _2342;
    assign _120 = host_crc_expect;
    assign _5697 = 32'b11111111111111111111111111111111;
    assign _3707 = 32'b11101101101110001000001100100000;
    assign _3705 = _3699[31:1];
    assign _3706 = { _2303,
                     _3705 };
    assign _3708 = _3706 ^ _3707;
    assign _3702 = _3699[31:1];
    assign _3703 = { _2303,
                     _3702 };
    assign _3695 = _3689[31:1];
    assign _3696 = { _2303,
                     _3695 };
    assign _3698 = _3696 ^ _3707;
    assign _3692 = _3689[31:1];
    assign _3693 = { _2303,
                     _3692 };
    assign _3685 = _3679[31:1];
    assign _3686 = { _2303,
                     _3685 };
    assign _3688 = _3686 ^ _3707;
    assign _3682 = _3679[31:1];
    assign _3683 = { _2303,
                     _3682 };
    assign _3675 = _3669[31:1];
    assign _3676 = { _2303,
                     _3675 };
    assign _3678 = _3676 ^ _3707;
    assign _3672 = _3669[31:1];
    assign _3673 = { _2303,
                     _3672 };
    assign _3665 = _3659[31:1];
    assign _3666 = { _2303,
                     _3665 };
    assign _3668 = _3666 ^ _3707;
    assign _3662 = _3659[31:1];
    assign _3663 = { _2303,
                     _3662 };
    assign _3655 = _3649[31:1];
    assign _3656 = { _2303,
                     _3655 };
    assign _3658 = _3656 ^ _3707;
    assign _3652 = _3649[31:1];
    assign _3653 = { _2303,
                     _3652 };
    assign _3645 = _3639[31:1];
    assign _3646 = { _2303,
                     _3645 };
    assign _3648 = _3646 ^ _3707;
    assign _3642 = _3639[31:1];
    assign _3643 = { _2303,
                     _3642 };
    assign _3635 = _3629[31:1];
    assign _3636 = { _2303,
                     _3635 };
    assign _3638 = _3636 ^ _3707;
    assign _3632 = _3629[31:1];
    assign _3633 = { _2303,
                     _3632 };
    assign _3626 = _395[127:120];
    assign _3625 = _395[119:112];
    assign _3624 = _395[111:104];
    assign _3623 = _395[103:96];
    assign _3622 = _395[95:88];
    assign _3621 = _395[87:80];
    assign _3620 = _395[79:72];
    assign _3619 = _395[71:64];
    assign _3618 = _395[63:56];
    assign _3617 = _395[55:48];
    assign _3616 = _395[47:40];
    assign _3615 = _395[39:32];
    assign _3614 = _395[31:24];
    assign _3613 = _395[23:16];
    assign _3612 = _395[15:8];
    assign _3611 = _395[7:0];
    assign _3608 = 13'b0000000000001;
    assign _3609 = f_sw_cnt - _3608;
    assign _3610 = _3609[3:0];
    always @* begin
        case (_3610)
        0:
            _3627 <= _3611;
        1:
            _3627 <= _3612;
        2:
            _3627 <= _3613;
        3:
            _3627 <= _3614;
        4:
            _3627 <= _3615;
        5:
            _3627 <= _3616;
        6:
            _3627 <= _3617;
        7:
            _3627 <= _3618;
        8:
            _3627 <= _3619;
        9:
            _3627 <= _3620;
        10:
            _3627 <= _3621;
        11:
            _3627 <= _3622;
        12:
            _3627 <= _3623;
        13:
            _3627 <= _3624;
        14:
            _3627 <= _3625;
        default:
            _3627 <= _3626;
        endcase
    end
    assign _3607 = 24'b000000000000000000000000;
    assign _3628 = { _3607,
                     _3627 };
    assign _3605 = f_sw_cnt == _2587;
    assign _3606 = ~ _3605;
    assign _3710 = _3606 ? _3709 : _3600;
    assign _3600 = _3595 ? _5697 : _3598;
    assign _3711 = f_sweeping ? _3710 : _3600;
    assign _121 = _3711;
    always @(posedge _402) begin
        if (_400)
            _3598 <= _5697;
        else
            _3598 <= _121;
    end
    assign _3629 = _3598 ^ _3628;
    assign _3630 = _3629[0:0];
    assign _3639 = _3630 ? _3638 : _3633;
    assign _3640 = _3639[0:0];
    assign _3649 = _3640 ? _3648 : _3643;
    assign _3650 = _3649[0:0];
    assign _3659 = _3650 ? _3658 : _3653;
    assign _3660 = _3659[0:0];
    assign _3669 = _3660 ? _3668 : _3663;
    assign _3670 = _3669[0:0];
    assign _3679 = _3670 ? _3678 : _3673;
    assign _3680 = _3679[0:0];
    assign _3689 = _3680 ? _3688 : _3683;
    assign _3690 = _3689[0:0];
    assign _3699 = _3690 ? _3698 : _3693;
    assign _3700 = _3699[0:0];
    assign _3709 = _3700 ? _3708 : _3703;
    assign _5698 = _3709 ^ _5697;
    assign f_sw_match = _5698 == _120;
    assign _5700 = f_sw_last ? f_sw_match : _5696;
    assign _5702 = _5684 ? _2303 : _5700;
    assign _5691 = f_store_we | _123;
    assign _5692 = _5691 | f_spec_we;
    assign _5694 = _5692 ? _2303 : f_image_valid;
    assign _5696 = _3595 ? _2303 : _5694;
    assign f_sw_last = f_sw_cnt == _2357;
    assign _5687 = f_sw_last ? _2303 : _5680;
    assign _123 = host_crc_expect_we;
    assign _5681 = _416 | _394;
    assign _5682 = _5681 | _123;
    assign _5683 = _5682 | f_spec_we;
    assign _5684 = f_sweeping & _5683;
    assign _5689 = _5684 ? _2303 : _5687;
    assign _3594 = ~ f_sweeping;
    assign _5673 = f_entry_now ? _2617 : _1233;
    assign _5669 = _4272 ? _2616 : _1233;
    assign _2532 = 2'b11;
    assign _5660 = f_policy == _2532;
    assign _5662 = _5660 ? _3436 : _1233;
    assign _5659 = f_policy == _2617;
    assign _5664 = _5659 ? _2616 : _5662;
    assign _5658 = f_policy == _3436;
    assign _5666 = _5658 ? _3436 : _5664;
    assign _5667 = f_viol_now ? _5666 : _1233;
    assign _2145 = f_chgmask3 & f_multi_eff;
    assign _2147 = _2145 == _436;
    assign _2138 = _2090 == _2569;
    assign _2133 = 16'b0000000000000000;
    assign _2134 = _2090 == _2133;
    assign _2135 = _2134 & _2115;
    assign _2132 = _2026 == _2086;
    assign _2136 = _2132 | _2135;
    assign _2139 = _2025 ? _2138 : _2136;
    assign _2129 = _1660[3:0];
    assign _2131 = _2129 == _2555;
    assign _2140 = _2131 | _2139;
    assign _2127 = _2090 == _2569;
    assign _2123 = _2090 == _2133;
    assign _2124 = _2123 & _2115;
    assign _2121 = _2026 == _2086;
    assign _2125 = _2121 | _2124;
    assign _2128 = _2025 ? _2127 : _2125;
    assign _2119 = _2077 == _2569;
    assign _2114 = { _2587,
                     f_adjage3 };
    assign _2115 = _2023 < _2114;
    assign _2109 = _2077 == _2133;
    assign _2116 = _2109 & _2115;
    assign _2107 = _2026 == _2074;
    assign _2117 = _2107 | _2116;
    assign _2120 = _2025 ? _2119 : _2117;
    assign _2106 = _1702[104:103];
    always @* begin
        case (_2106)
        0:
            _2141 <= vdd;
        1:
            _2141 <= _2120;
        2:
            _2141 <= _2128;
        default:
            _2141 <= _2140;
        endcase
    end
    assign _2105 = ~ _1633;
    assign _2142 = _2105 | _2141;
    assign _2098 = _1702[62:62];
    assign _2097 = _2095 == _2555;
    assign _2099 = _2097 & _2098;
    assign _2100 = _2099 & f_tx_last;
    assign _2101 = ~ _2100;
    assign _2095 = _1702[61:58];
    always @* begin
        case (_2095)
        0:
            _2102 <= _2101;
        1:
            _2102 <= _1597;
        2:
            _2102 <= _1601;
        3:
            _2102 <= _1605;
        4:
            _2102 <= f_tx_empty;
        5:
            _2102 <= _1080;
        6:
            _2102 <= f_flag6;
        7:
            _2102 <= _1625;
        8:
            _2102 <= _501;
        9:
            _2102 <= _988;
        10:
            _2102 <= _991;
        11:
            _2102 <= _994;
        12:
            _2102 <= _760;
        13:
            _2102 <= _978;
        14:
            _2102 <= _981;
        default:
            _2102 <= _984;
        endcase
    end
    assign _2103 = _2102 ^ _2098;
    assign _2090 = _1702[57:42];
    assign _2092 = _2090 == _2569;
    assign _2085 = 17'b00000000000000000;
    assign _2081 = _2027[57:42];
    assign _2082 = { gnd,
                     _2081 };
    assign _2083 = _2082 + _2070;
    always @(posedge _402) begin
        if (_400)
            _2086 <= _2085;
        else
            _2086 <= _2083;
    end
    assign _2087 = _2086 < _2026;
    assign _2088 = ~ _2087;
    assign _2077 = _1702[41:26];
    assign _2079 = _2077 == _2133;
    assign _2030 = 14'b00000000000000;
    assign _2070 = { _2030,
                     _2069 };
    assign _2028 = _2027[41:26];
    assign _2029 = { gnd,
                     _2028 };
    assign _2071 = _2029 + _2070;
    always @(posedge _402) begin
        if (_400)
            _2074 <= _2085;
        else
            _2074 <= _2071;
    end
    assign _2026 = { gnd,
                     _2023 };
    assign _2075 = _2026 < _2074;
    assign _2076 = ~ _2075;
    assign _2080 = _2076 | _2079;
    assign _2089 = _2080 & _2088;
    assign _2022 = _1702[25:24];
    always @* begin
        case (_2022)
        0:
            _2023 <= f_clk0;
        1:
            _2023 <= _1292;
        2:
            _2023 <= _1295;
        default:
            _2023 <= _1295;
        endcase
    end
    assign _2025 = _2023 == _2569;
    assign _2093 = _2025 ? _2092 : _2089;
    assign _2016 = f_changed_all & f_chgmask3;
    assign _2018 = _2016 == _436;
    assign _2019 = ~ _2018;
    assign _2015 = f_chgmask3 == _436;
    assign _2020 = _2015 | _2019;
    assign _2009 = _1702[7:0];
    assign _2007 = _1702[15:8];
    assign _2008 = _1261 ^ _2007;
    assign _2010 = _2008 & _2009;
    assign _2012 = _2010 == _436;
    assign _2013 = f_valid3 & _2012;
    assign _2021 = _2013 & _2020;
    assign _2094 = _2021 & _2093;
    assign _2104 = _2094 & _2103;
    assign _2143 = _2104 & _2142;
    assign _2144 = f_in_eval & _2143;
    assign _2148 = _2144 & _2147;
    assign f_fire3 = _2148 & _1717;
    assign _1682 = f_chgmask0 & f_multi_eff;
    assign _1684 = _1682 == _436;
    assign _1670 = _1578 == _2569;
    assign _1666 = _1578 == _2133;
    assign _1667 = _1666 & _1644;
    assign _1664 = _1299 == _1574;
    assign _1668 = _1664 | _1667;
    assign _1671 = _1298 ? _1670 : _1668;
    assign _1661 = _1660[3:0];
    assign _1663 = _1661 == _2555;
    assign _1672 = _1663 | _1671;
    assign _1656 = _1578 == _2569;
    assign _1652 = _1578 == _2133;
    assign _1653 = _1652 & _1644;
    assign _1650 = _1299 == _1574;
    assign _1654 = _1650 | _1653;
    assign _1657 = _1298 ? _1656 : _1654;
    assign _1648 = _1565 == _2569;
    assign _1643 = { _2587,
                     f_adjage0 };
    assign _1644 = _1296 < _1643;
    assign _1638 = _1565 == _2133;
    assign _1645 = _1638 & _1644;
    assign _1636 = _1299 == _1562;
    assign _1646 = _1636 | _1645;
    assign _1649 = _1298 ? _1648 : _1646;
    assign _1635 = _1257[104:103];
    always @* begin
        case (_1635)
        0:
            _1673 <= vdd;
        1:
            _1673 <= _1649;
        2:
            _1673 <= _1657;
        default:
            _1673 <= _1672;
        endcase
    end
    assign _1634 = ~ _1633;
    assign _1674 = _1634 | _1673;
    assign _1586 = _1257[62:62];
    assign _1585 = _1583 == _2555;
    assign _1587 = _1585 & _1586;
    assign _1591 = _1587 & f_tx_last;
    assign _1592 = ~ _1591;
    assign _1583 = _1257[61:58];
    always @* begin
        case (_1583)
        0:
            _1626 <= _1592;
        1:
            _1626 <= _1597;
        2:
            _1626 <= _1601;
        3:
            _1626 <= _1605;
        4:
            _1626 <= f_tx_empty;
        5:
            _1626 <= _1080;
        6:
            _1626 <= f_flag6;
        7:
            _1626 <= _1625;
        8:
            _1626 <= _501;
        9:
            _1626 <= _988;
        10:
            _1626 <= _991;
        11:
            _1626 <= _994;
        12:
            _1626 <= _760;
        13:
            _1626 <= _978;
        14:
            _1626 <= _981;
        default:
            _1626 <= _984;
        endcase
    end
    assign _1627 = _1626 ^ _1586;
    assign _1578 = _1257[57:42];
    assign _1580 = _1578 == _2569;
    assign _1569 = _1317[57:42];
    assign _1570 = { gnd,
                     _1569 };
    assign _1571 = _1570 + _1558;
    always @(posedge _402) begin
        if (_400)
            _1574 <= _2085;
        else
            _1574 <= _1571;
    end
    assign _1575 = _1574 < _1299;
    assign _1576 = ~ _1575;
    assign _1565 = _1257[41:26];
    assign _1567 = _1565 == _2133;
    assign _1558 = { _2030,
                     _1557 };
    assign _1318 = _1317[41:26];
    assign _1319 = { gnd,
                     _1318 };
    assign _1559 = _1319 + _1558;
    always @(posedge _402) begin
        if (_400)
            _1562 <= _2085;
        else
            _1562 <= _1559;
    end
    assign _1299 = { gnd,
                     _1296 };
    assign _1563 = _1299 < _1562;
    assign _1564 = ~ _1563;
    assign _1568 = _1564 | _1567;
    assign _1577 = _1568 & _1576;
    assign _1286 = _1257[25:24];
    always @* begin
        case (_1286)
        0:
            _1296 <= f_clk0;
        1:
            _1296 <= _1292;
        2:
            _1296 <= _1295;
        default:
            _1296 <= _1295;
        endcase
    end
    assign _1298 = _1296 == _2569;
    assign _1581 = _1298 ? _1580 : _1577;
    assign _1280 = f_changed_all & f_chgmask0;
    assign _1282 = _1280 == _436;
    assign _1283 = ~ _1282;
    assign _1271 = f_chgmask0 == _436;
    assign _1284 = _1271 | _1283;
    assign _1264 = _1257[7:0];
    assign _1262 = _1257[15:8];
    assign _1263 = _1261 ^ _1262;
    assign _1265 = _1263 & _1264;
    assign _1267 = _1265 == _436;
    assign _1245 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    assign _5643 = f_beat + _714;
    assign _5639 = _4272 ? _673 : f_beat;
    assign _5634 = f_policy == _2617;
    assign _5636 = _5634 ? _673 : f_beat;
    assign _2523 = f_changed_all & f_watch;
    assign _2525 = _2523 == _436;
    assign _2526 = ~ _2525;
    assign _2521 = ~ _2150;
    assign _2522 = f_in_eval & _2521;
    assign f_unexp_now = _2522 & _2526;
    assign _3715 = ~ f_amb_now;
    assign _3716 = _2520 & _3715;
    assign _3718 = _3716 ? _2305 : _3714;
    assign _3719 = _2150 ? _3714 : _3718;
    assign _3714 = f_act_en ? _2303 : _2518;
    assign _3712 = _1233 == _2617;
    assign _3720 = _3712 ? _3719 : _3714;
    assign _124 = _3720;
    always @(posedge _402) begin
        if (_400)
            _2518 <= _2303;
        else
            _2518 <= _124;
    end
    assign _2519 = ~ _2518;
    assign _5628 = { _2587,
                     _4175 };
    assign _5624 = 16'b0000000000000001;
    assign _5625 = f_clk0 + _5624;
    assign _5621 = f_clk0 == _2569;
    assign _5622 = ~ _5621;
    assign _5623 = f_tick & _5622;
    assign _5626 = _5623 ? _5625 : f_clk0;
    assign _4161 = _1339[26:24];
    assign _4159 = _1702[93:91];
    assign _4158 = _1696[93:91];
    assign _4157 = _1690[93:91];
    assign _4156 = _1257[93:91];
    assign _2001 = f_chgmask2 & f_multi_eff;
    assign _2003 = _2001 == _436;
    assign _1994 = _1946 == _2569;
    assign _1990 = _1946 == _2133;
    assign _1991 = _1990 & _1971;
    assign _1988 = _1882 == _1942;
    assign _1992 = _1988 | _1991;
    assign _1995 = _1881 ? _1994 : _1992;
    assign _1985 = _1660[3:0];
    assign _1987 = _1985 == _2555;
    assign _1996 = _1987 | _1995;
    assign _1983 = _1946 == _2569;
    assign _1979 = _1946 == _2133;
    assign _1980 = _1979 & _1971;
    assign _1977 = _1882 == _1942;
    assign _1981 = _1977 | _1980;
    assign _1984 = _1881 ? _1983 : _1981;
    assign _1975 = _1933 == _2569;
    assign _1970 = { _2587,
                     f_adjage2 };
    assign _1971 = _1879 < _1970;
    assign _1965 = _1933 == _2133;
    assign _1972 = _1965 & _1971;
    assign _1963 = _1882 == _1930;
    assign _1973 = _1963 | _1972;
    assign _1976 = _1881 ? _1975 : _1973;
    assign _1962 = _1696[104:103];
    always @* begin
        case (_1962)
        0:
            _1997 <= vdd;
        1:
            _1997 <= _1976;
        2:
            _1997 <= _1984;
        default:
            _1997 <= _1996;
        endcase
    end
    assign _1961 = ~ _1633;
    assign _1998 = _1961 | _1997;
    assign _1954 = _1696[62:62];
    assign _1953 = _1951 == _2555;
    assign _1955 = _1953 & _1954;
    assign _1956 = _1955 & f_tx_last;
    assign _1957 = ~ _1956;
    assign _1951 = _1696[61:58];
    always @* begin
        case (_1951)
        0:
            _1958 <= _1957;
        1:
            _1958 <= _1597;
        2:
            _1958 <= _1601;
        3:
            _1958 <= _1605;
        4:
            _1958 <= f_tx_empty;
        5:
            _1958 <= _1080;
        6:
            _1958 <= f_flag6;
        7:
            _1958 <= _1625;
        8:
            _1958 <= _501;
        9:
            _1958 <= _988;
        10:
            _1958 <= _991;
        11:
            _1958 <= _994;
        12:
            _1958 <= _760;
        13:
            _1958 <= _978;
        14:
            _1958 <= _981;
        default:
            _1958 <= _984;
        endcase
    end
    assign _1959 = _1958 ^ _1954;
    assign _1946 = _1696[57:42];
    assign _1948 = _1946 == _2569;
    assign _1937 = _1883[57:42];
    assign _1938 = { gnd,
                     _1937 };
    assign _1939 = _1938 + _1926;
    always @(posedge _402) begin
        if (_400)
            _1942 <= _2085;
        else
            _1942 <= _1939;
    end
    assign _1943 = _1942 < _1882;
    assign _1944 = ~ _1943;
    assign _1933 = _1696[41:26];
    assign _1935 = _1933 == _2133;
    assign _1926 = { _2030,
                     _1925 };
    assign _1884 = _1883[41:26];
    assign _1885 = { gnd,
                     _1884 };
    assign _1927 = _1885 + _1926;
    always @(posedge _402) begin
        if (_400)
            _1930 <= _2085;
        else
            _1930 <= _1927;
    end
    assign _1882 = { gnd,
                     _1879 };
    assign _1931 = _1882 < _1930;
    assign _1932 = ~ _1931;
    assign _1936 = _1932 | _1935;
    assign _1945 = _1936 & _1944;
    assign _1878 = _1696[25:24];
    always @* begin
        case (_1878)
        0:
            _1879 <= f_clk0;
        1:
            _1879 <= _1292;
        2:
            _1879 <= _1295;
        default:
            _1879 <= _1295;
        endcase
    end
    assign _1881 = _1879 == _2569;
    assign _1949 = _1881 ? _1948 : _1945;
    assign _1872 = f_changed_all & f_chgmask2;
    assign _1874 = _1872 == _436;
    assign _1875 = ~ _1874;
    assign _1871 = f_chgmask2 == _436;
    assign _1876 = _1871 | _1875;
    assign _1865 = _1696[7:0];
    assign _1863 = _1696[15:8];
    assign _1864 = _1261 ^ _1863;
    assign _1866 = _1864 & _1865;
    assign _1868 = _1866 == _436;
    assign _1869 = f_valid2 & _1868;
    assign _1877 = _1869 & _1876;
    assign _1950 = _1877 & _1949;
    assign _1960 = _1950 & _1959;
    assign _1999 = _1960 & _1998;
    assign _2000 = f_in_eval & _1999;
    assign _2004 = _2000 & _2003;
    assign f_fire2 = _2004 & _1717;
    assign _2154 = f_fire2 ? _2617 : _2532;
    assign _1716 = f_policy == _2616;
    assign f_chgmask3 = _1702[23:16];
    assign f_valid3 = _1702[111:111];
    assign _1706 = f_valid3 ? f_chgmask3 : _436;
    assign f_chgmask2 = _1696[23:16];
    assign f_valid2 = _1696[111:111];
    assign _1700 = f_valid2 ? f_chgmask2 : _436;
    assign _1694 = f_valid1 ? f_chgmask1 : _436;
    assign f_chgmask0 = _1257[23:16];
    assign _1688 = f_valid0 ? f_chgmask0 : _436;
    assign f_watch = _1339[57:50];
    assign _1689 = f_watch | _1688;
    assign _1695 = _1689 | _1694;
    assign _1701 = _1695 | _1700;
    assign f_relevant = _1701 | _1706;
    assign _1708 = f_multi_eff & f_relevant;
    assign _1710 = _1708 == _436;
    assign _1711 = ~ _1710;
    assign f_amb_now = f_in_eval & _1711;
    assign _1713 = ~ f_amb_now;
    assign _1717 = _1713 | _1716;
    assign _1680 = f_changed & f_chg_now;
    assign _3725 = f_changed & f_chg_now;
    assign _3726 = _1679 | _3725;
    assign _3722 = _1233 == _2617;
    assign _3724 = _3722 ? _436 : _1679;
    assign _3721 = _1233 == _2616;
    assign _3727 = _3721 ? _3726 : _3724;
    assign _3729 = _2398 ? _436 : _3727;
    assign _125 = _3729;
    always @(posedge _402) begin
        if (_400)
            _1679 <= _436;
        else
            _1679 <= _125;
    end
    assign f_multi_eff = _1679 | _1680;
    assign _1857 = f_chgmask1 & f_multi_eff;
    assign _1859 = _1857 == _436;
    assign _1850 = _1802 == _2569;
    assign _1846 = _1802 == _2133;
    assign _1847 = _1846 & _1827;
    assign _1844 = _1738 == _1798;
    assign _1848 = _1844 | _1847;
    assign _1851 = _1737 ? _1850 : _1848;
    assign _1659 = 16'b1010110011100001;
    assign _3734 = _1660[10:10];
    assign _3733 = _1660[12:12];
    assign _3735 = _3733 ^ _3734;
    assign _3732 = _1660[13:13];
    assign _3736 = _3732 ^ _3735;
    assign _3731 = _1660[15:15];
    assign _3737 = _3731 ^ _3736;
    assign _3730 = _1660[14:0];
    assign _3738 = { _3730,
                     _3737 };
    assign _126 = _3738;
    always @(posedge _402) begin
        if (_400)
            _1660 <= _1659;
        else
            _1660 <= _126;
    end
    assign _1841 = _1660[3:0];
    assign _1843 = _1841 == _2555;
    assign _1852 = _1843 | _1851;
    assign _1839 = _1802 == _2569;
    assign _1835 = _1802 == _2133;
    assign _1836 = _1835 & _1827;
    assign _1833 = _1738 == _1798;
    assign _1837 = _1833 | _1836;
    assign _1840 = _1737 ? _1839 : _1837;
    assign _1831 = _1789 == _2569;
    assign _1826 = { _2587,
                     f_adjage1 };
    assign _1827 = _1735 < _1826;
    assign _1821 = _1789 == _2133;
    assign _1828 = _1821 & _1827;
    assign _1819 = _1738 == _1786;
    assign _1829 = _1819 | _1828;
    assign _1832 = _1737 ? _1831 : _1829;
    assign _1818 = _1690[104:103];
    always @* begin
        case (_1818)
        0:
            _1853 <= vdd;
        1:
            _1853 <= _1832;
        2:
            _1853 <= _1840;
        default:
            _1853 <= _1852;
        endcase
    end
    assign _128 = host_role;
    assign _3739 = _2398 ? _128 : _1631;
    assign _129 = _3739;
    always @(posedge _402) begin
        if (_400)
            _1631 <= _3436;
        else
            _1631 <= _129;
    end
    assign _1633 = _1631 == _2617;
    assign _1817 = ~ _1633;
    assign _1854 = _1817 | _1853;
    assign _3743 = _968 ? _2305 : _3741;
    assign _3741 = _926 ? _2305 : _984;
    assign _3744 = _911 ? _3743 : _3741;
    assign _3746 = _725 ? _2303 : _3744;
    assign _3748 = _723 ? _2303 : _3746;
    assign _130 = _3748;
    always @(posedge _402) begin
        if (_400)
            _984 <= _2303;
        else
            _984 <= _130;
    end
    assign _3755 = _3754 ^ _135;
    assign _3756 = _3755 & _133;
    assign _3758 = _3756 == _2133;
    assign _3749 = ~ _294;
    assign _3759 = _3749 & _3758;
    assign _3761 = _3759 ? _2305 : _981;
    assign _3762 = _1113 ? _3761 : _981;
    assign _3763 = _968 ? _981 : _3762;
    assign _3764 = _911 ? _3763 : _981;
    assign _3766 = _725 ? _2303 : _3764;
    assign _3768 = _723 ? _2303 : _3766;
    assign _131 = _3768;
    always @(posedge _402) begin
        if (_400)
            _981 <= _2303;
        else
            _981 <= _131;
    end
    assign _133 = host_lane1_sync_mask;
    assign _135 = host_lane1_sync;
    assign _3806 = g_crc[31:16];
    assign _3807 = _3806 ^ _135;
    assign _3808 = _3807 & _133;
    assign _3810 = _3808 == _2133;
    assign _3781 = _959 == _3780;
    assign _3782 = ~ _3781;
    assign _3784 = _3775 ? _3783 : g_crc_bad;
    assign _3785 = _1113 ? _3784 : g_crc_bad;
    assign _3786 = _968 ? g_crc_bad : _3785;
    assign _3787 = _911 ? _3786 : g_crc_bad;
    assign _3789 = _725 ? _2303 : _3787;
    assign _136 = _3789;
    always @(posedge _402) begin
        if (_400)
            g_crc_bad <= _2303;
        else
            g_crc_bad <= _136;
    end
    assign _3783 = g_crc_bad | _3782;
    assign _3800 = ~ _3783;
    assign _3798 = 6'b000001;
    assign _3799 = g_left == _3798;
    assign _3801 = _3799 ? _3800 : _978;
    assign _3802 = _3775 ? _3801 : _978;
    assign _3803 = _1113 ? _3802 : _978;
    assign _3804 = _968 ? _978 : _3803;
    assign _3805 = _911 ? _3804 : _978;
    assign _3793 = ~ _723;
    assign _3791 = ~ _725;
    assign _3790 = g_rx_push & _294;
    assign _3792 = _3790 & _3791;
    assign _3794 = _3792 & _3793;
    assign _137 = _3794;
    always @(posedge _402) begin
        if (_400)
            g_resid_chk <= _2303;
        else
            g_resid_chk <= _137;
    end
    assign _3811 = g_resid_chk ? _3810 : _3805;
    assign _3813 = _725 ? _2303 : _3811;
    assign _3815 = _723 ? _2303 : _3813;
    assign _138 = _3815;
    always @(posedge _402) begin
        if (_400)
            _978 <= _2303;
        else
            _978 <= _138;
    end
    assign _3819 = _713 ? _2305 : _3817;
    assign _3817 = _671 ? _2305 : _994;
    assign _3820 = _656 ? _3819 : _3817;
    assign _3822 = _463 ? _2303 : _3820;
    assign _3824 = _461 ? _2303 : _3822;
    assign _139 = _3824;
    always @(posedge _402) begin
        if (_400)
            _994 <= _2303;
        else
            _994 <= _139;
    end
    assign _3831 = _3830 ^ _144;
    assign _3832 = _3831 & _142;
    assign _3834 = _3832 == _2133;
    assign _3825 = ~ _350;
    assign _3835 = _3825 & _3834;
    assign _3837 = _3835 ? _2305 : _991;
    assign _3838 = _997 ? _3837 : _991;
    assign _3839 = _713 ? _991 : _3838;
    assign _3840 = _656 ? _3839 : _991;
    assign _3842 = _463 ? _2303 : _3840;
    assign _3844 = _461 ? _2303 : _3842;
    assign _140 = _3844;
    always @(posedge _402) begin
        if (_400)
            _991 <= _2303;
        else
            _991 <= _140;
    end
    assign _142 = host_lane0_sync_mask;
    assign _144 = host_lane0_sync;
    assign _3882 = g_crc_0[31:16];
    assign _3883 = _3882 ^ _144;
    assign _3884 = _3883 & _142;
    assign _3886 = _3884 == _2133;
    assign _3857 = _704 == _3856;
    assign _3858 = ~ _3857;
    assign _3860 = _3851 ? _3859 : g_crc_bad_0;
    assign _3861 = _997 ? _3860 : g_crc_bad_0;
    assign _3862 = _713 ? g_crc_bad_0 : _3861;
    assign _3863 = _656 ? _3862 : g_crc_bad_0;
    assign _3865 = _463 ? _2303 : _3863;
    assign _145 = _3865;
    always @(posedge _402) begin
        if (_400)
            g_crc_bad_0 <= _2303;
        else
            g_crc_bad_0 <= _145;
    end
    assign _3859 = g_crc_bad_0 | _3858;
    assign _3876 = ~ _3859;
    assign _3875 = g_left_0 == _3798;
    assign _3877 = _3875 ? _3876 : _988;
    assign _3878 = _3851 ? _3877 : _988;
    assign _3879 = _997 ? _3878 : _988;
    assign _3880 = _713 ? _988 : _3879;
    assign _3881 = _656 ? _3880 : _988;
    assign _3869 = ~ _461;
    assign _3867 = ~ _463;
    assign _3866 = g_rx_push_0 & _350;
    assign _3868 = _3866 & _3867;
    assign _3870 = _3868 & _3869;
    assign _146 = _3870;
    always @(posedge _402) begin
        if (_400)
            g_resid_chk_0 <= _2303;
        else
            g_resid_chk_0 <= _146;
    end
    assign _3887 = g_resid_chk_0 ? _3886 : _3881;
    assign _3889 = _463 ? _2303 : _3887;
    assign _3891 = _461 ? _2303 : _3889;
    assign _147 = _3891;
    always @(posedge _402) begin
        if (_400)
            _988 <= _2303;
        else
            _988 <= _147;
    end
    assign _149 = host_match_addr;
    assign _1624 = _149[6:0];
    assign _1623 = f_rx_sr[7:1];
    assign _1625 = _1623 == _1624;
    assign _1621 = f_rx_sr[7:7];
    assign _1619 = f_rx_sr[6:6];
    assign _1617 = f_rx_sr[5:5];
    assign _1615 = f_rx_sr[4:4];
    assign _1613 = f_rx_sr[3:3];
    assign _1611 = f_rx_sr[2:2];
    assign _1609 = f_rx_sr[1:1];
    assign _1608 = f_rx_sr[0:0];
    assign _1610 = _1608 ^ _1609;
    assign _1612 = _1610 ^ _1611;
    assign _1614 = _1612 ^ _1613;
    assign _1616 = _1614 ^ _1615;
    assign _1618 = _1616 ^ _1617;
    assign _1620 = _1618 ^ _1619;
    assign f_flag6 = _1620 ^ _1621;
    assign _1079 = 6'b100000;
    assign _3908 = 6'b000000;
    assign _3904 = _153 + _3798;
    assign _3902 = _153 - _3798;
    assign _3905 = _3225 ? _3904 : _3902;
    assign _3223 = _153 == _3908;
    assign _3232 = ~ _3223;
    assign _151 = host_rx_pop;
    assign _3233 = _151 & _3232;
    assign _3224 = ~ _1080;
    assign _3898 = ~ _3897;
    assign _3894 = _1230 | f_eng_push;
    assign _3892 = _1112 | _1194;
    assign _3893 = _1078 | _3892;
    assign _3895 = _3893 | _3894;
    assign _3899 = _3895 & _3898;
    assign f_rx_push = _3899;
    assign _3225 = f_rx_push & _3224;
    assign _3900 = _3225 ^ _3233;
    assign _3906 = _3900 ? _3905 : _153;
    always @(posedge _402) begin
        if (_400)
            _3909 <= _3908;
        else
            _3909 <= _3906;
    end
    assign _153 = _3909;
    assign _1080 = _153 == _1079;
    assign _1605 = f_rx_sr[0:0];
    assign _4129 = _1600[7:1];
    assign _4130 = { vdd,
                     _4129 };
    assign _4127 = _4119[7:7];
    assign _4126 = _4119[6:6];
    assign _4125 = _4119[5:5];
    assign _4124 = _4119[4:4];
    assign _4123 = _4119[3:3];
    assign _4122 = _4119[2:2];
    assign _4121 = _4119[1:1];
    assign _4120 = _4119[0:0];
    assign _4128 = { _4120,
                     _4121,
                     _4122,
                     _4123,
                     _4124,
                     _4125,
                     _4126,
                     _4127 };
    assign _4119 = f_tx_empty ? _1101 : _4117;
    always @* begin
        case (f_a_tx_op)
        0:
            _4131 <= _1600;
        1:
            _4131 <= _4119;
        2:
            _4131 <= _4128;
        default:
            _4131 <= _4130;
        endcase
    end
    assign _4132 = f_act_en ? _4131 : _1600;
    assign _154 = _4132;
    always @(posedge _402) begin
        if (_400)
            _1600 <= _436;
        else
            _1600 <= _154;
    end
    assign _1601 = _1600[0:0];
    assign _4143 = 8'b00001000;
    assign _4142 = 8'b00000111;
    assign _4141 = _1595 - _1105;
    assign _4138 = _1339[30:29];
    assign _4136 = _1702[99:98];
    assign _4135 = _1696[99:98];
    assign _4134 = _1690[99:98];
    assign _4133 = _1257[99:98];
    always @* begin
        case (f_winner)
        0:
            _4137 <= _4133;
        1:
            _4137 <= _4134;
        2:
            _4137 <= _4135;
        default:
            _4137 <= _4136;
        endcase
    end
    assign _4139 = f_entry_now ? _4138 : _4137;
    always @* begin
        case (_4139)
        0:
            _4144 <= _1595;
        1:
            _4144 <= _4141;
        2:
            _4144 <= _4142;
        default:
            _4144 <= _4143;
        endcase
    end
    assign _4145 = f_act_en ? _4144 : _1595;
    assign _155 = _4145;
    always @(posedge _402) begin
        if (_400)
            _1595 <= _436;
        else
            _1595 <= _155;
    end
    assign _1597 = _1595 == _436;
    assign f_tx_head_mark = _4116[8:8];
    assign _4152 = ~ f_tx_empty;
    assign _4154 = _4152 & f_tx_head_mark;
    assign _4149 = f_a_tx_op == _2617;
    assign _4147 = f_a_tx_op == _2616;
    assign _4150 = _4147 | _4149;
    assign _4151 = f_act_en & _4150;
    assign _4155 = _4151 ? _4154 : f_tx_last;
    assign _156 = _4155;
    always @(posedge _402) begin
        if (_400)
            f_tx_last <= _2303;
        else
            f_tx_last <= _156;
    end
    assign _1810 = _1690[62:62];
    assign _1809 = _1807 == _2555;
    assign _1811 = _1809 & _1810;
    assign _1812 = _1811 & f_tx_last;
    assign _1813 = ~ _1812;
    assign _1807 = _1690[61:58];
    always @* begin
        case (_1807)
        0:
            _1814 <= _1813;
        1:
            _1814 <= _1597;
        2:
            _1814 <= _1601;
        3:
            _1814 <= _1605;
        4:
            _1814 <= f_tx_empty;
        5:
            _1814 <= _1080;
        6:
            _1814 <= f_flag6;
        7:
            _1814 <= _1625;
        8:
            _1814 <= _501;
        9:
            _1814 <= _988;
        10:
            _1814 <= _991;
        11:
            _1814 <= _994;
        12:
            _1814 <= _760;
        13:
            _1814 <= _978;
        14:
            _1814 <= _981;
        default:
            _1814 <= _984;
        endcase
    end
    assign _1815 = _1814 ^ _1810;
    assign _1802 = _1690[57:42];
    assign _1804 = _1802 == _2569;
    assign _1793 = _1739[57:42];
    assign _1794 = { gnd,
                     _1793 };
    assign _1795 = _1794 + _1782;
    always @(posedge _402) begin
        if (_400)
            _1798 <= _2085;
        else
            _1798 <= _1795;
    end
    assign _1799 = _1798 < _1738;
    assign _1800 = ~ _1799;
    assign _1789 = _1690[41:26];
    assign _1791 = _1789 == _2133;
    assign _1782 = { _2030,
                     _1781 };
    assign _1740 = _1739[41:26];
    assign _1741 = { gnd,
                     _1740 };
    assign _1783 = _1741 + _1782;
    always @(posedge _402) begin
        if (_400)
            _1786 <= _2085;
        else
            _1786 <= _1783;
    end
    assign _1738 = { gnd,
                     _1735 };
    assign _1787 = _1738 < _1786;
    assign _1788 = ~ _1787;
    assign _1792 = _1788 | _1791;
    assign _1801 = _1792 & _1800;
    assign _4176 = { _2587,
                     _4175 };
    assign _4170 = _1295 + _5624;
    assign _4166 = _1295 == _2569;
    assign _4167 = ~ _4166;
    assign _4168 = f_tick & _4167;
    assign _4171 = _4168 ? _4170 : _1295;
    assign _4163 = f_a_rst[2:2];
    assign _4164 = f_act_en & _4163;
    assign _4177 = _4164 ? _4176 : _4171;
    assign _4179 = _2398 ? _2133 : _4177;
    assign _157 = _4179;
    always @(posedge _402) begin
        if (_400)
            _1295 <= _2133;
        else
            _1295 <= _157;
    end
    assign _2061 = _2031[0:0];
    assign _2063 = _2061 ? _1550 : _673;
    assign _2058 = _2031[1:1];
    assign _2060 = _2058 ? _1524 : _673;
    assign _2064 = _2060 < _2063;
    assign _2065 = _2064 ? _2063 : _2060;
    assign _2053 = _2031[2:2];
    assign _2055 = _2053 ? _1496 : _673;
    assign _2050 = _2031[3:3];
    assign _2052 = _2050 ? _1470 : _673;
    assign _2056 = _2052 < _2055;
    assign _2057 = _2056 ? _2055 : _2052;
    assign _2066 = _2057 < _2065;
    assign _2067 = _2066 ? _2065 : _2057;
    assign _2043 = _2031[4:4];
    assign _2045 = _2043 ? _1440 : _673;
    assign _2040 = _2031[5:5];
    assign _2042 = _2040 ? _1414 : _673;
    assign _2046 = _2042 < _2045;
    assign _2047 = _2046 ? _2045 : _2042;
    assign _2035 = _2031[6:6];
    assign _2037 = _2035 ? _1386 : _673;
    assign _2027 = _1316[511:400];
    assign _2031 = _2027[23:16];
    assign _2032 = _2031[7:7];
    assign _2034 = _2032 ? _1360 : _673;
    assign _2038 = _2034 < _2037;
    assign _2039 = _2038 ? _2037 : _2034;
    assign _2048 = _2039 < _2047;
    assign _2049 = _2048 ? _2047 : _2039;
    assign _2068 = _2049 < _2067;
    assign _2069 = _2068 ? _2067 : _2049;
    always @(posedge _402) begin
        if (_400)
            f_adjage3 <= _673;
        else
            f_adjage3 <= _2069;
    end
    assign _1917 = _1887[0:0];
    assign _1919 = _1917 ? _1550 : _673;
    assign _1914 = _1887[1:1];
    assign _1916 = _1914 ? _1524 : _673;
    assign _1920 = _1916 < _1919;
    assign _1921 = _1920 ? _1919 : _1916;
    assign _1909 = _1887[2:2];
    assign _1911 = _1909 ? _1496 : _673;
    assign _1906 = _1887[3:3];
    assign _1908 = _1906 ? _1470 : _673;
    assign _1912 = _1908 < _1911;
    assign _1913 = _1912 ? _1911 : _1908;
    assign _1922 = _1913 < _1921;
    assign _1923 = _1922 ? _1921 : _1913;
    assign _1899 = _1887[4:4];
    assign _1901 = _1899 ? _1440 : _673;
    assign _1896 = _1887[5:5];
    assign _1898 = _1896 ? _1414 : _673;
    assign _1902 = _1898 < _1901;
    assign _1903 = _1902 ? _1901 : _1898;
    assign _1891 = _1887[6:6];
    assign _1893 = _1891 ? _1386 : _673;
    assign _1883 = _1316[399:288];
    assign _1887 = _1883[23:16];
    assign _1888 = _1887[7:7];
    assign _1890 = _1888 ? _1360 : _673;
    assign _1894 = _1890 < _1893;
    assign _1895 = _1894 ? _1893 : _1890;
    assign _1904 = _1895 < _1903;
    assign _1905 = _1904 ? _1903 : _1895;
    assign _1924 = _1905 < _1923;
    assign _1925 = _1924 ? _1923 : _1905;
    always @(posedge _402) begin
        if (_400)
            f_adjage2 <= _673;
        else
            f_adjage2 <= _1925;
    end
    assign _1773 = _1743[0:0];
    assign _1775 = _1773 ? _1550 : _673;
    assign _1770 = _1743[1:1];
    assign _1772 = _1770 ? _1524 : _673;
    assign _1776 = _1772 < _1775;
    assign _1777 = _1776 ? _1775 : _1772;
    assign _1765 = _1743[2:2];
    assign _1767 = _1765 ? _1496 : _673;
    assign _1762 = _1743[3:3];
    assign _1764 = _1762 ? _1470 : _673;
    assign _1768 = _1764 < _1767;
    assign _1769 = _1768 ? _1767 : _1764;
    assign _1778 = _1769 < _1777;
    assign _1779 = _1778 ? _1777 : _1769;
    assign _1755 = _1743[4:4];
    assign _1757 = _1755 ? _1440 : _673;
    assign _1752 = _1743[5:5];
    assign _1754 = _1752 ? _1414 : _673;
    assign _1758 = _1754 < _1757;
    assign _1759 = _1758 ? _1757 : _1754;
    assign _1747 = _1743[6:6];
    assign _1749 = _1747 ? _1386 : _673;
    assign _1739 = _1316[287:176];
    assign _1743 = _1739[23:16];
    assign _1744 = _1743[7:7];
    assign _1746 = _1744 ? _1360 : _673;
    assign _1750 = _1746 < _1749;
    assign _1751 = _1750 ? _1749 : _1746;
    assign _1760 = _1751 < _1759;
    assign _1761 = _1760 ? _1759 : _1751;
    assign _1780 = _1761 < _1779;
    assign _1781 = _1780 ? _1779 : _1761;
    always @(posedge _402) begin
        if (_400)
            f_adjage1 <= _673;
        else
            f_adjage1 <= _1781;
    end
    assign _1548 = { _3436,
                     f_tick };
    assign _1545 = f_tage0 + _714;
    assign _4181 = _1233 == _2617;
    assign _4183 = _4181 ? _673 : f_tage0;
    assign _4180 = _1233 == _2616;
    assign _4184 = _4180 ? _1549 : _4183;
    assign _158 = _4184;
    always @(posedge _402) begin
        if (_400)
            f_tage0 <= _673;
        else
            f_tage0 <= _158;
    end
    assign _1540 = f_tage0 == _2365;
    assign _1541 = ~ _1540;
    assign _1535 = f_changed[0:0];
    assign _1542 = _1535 & _1541;
    assign _1543 = _1542 & f_tick;
    assign _1546 = _1543 ? _1545 : f_tage0;
    assign _1532 = f_changed[0:0];
    assign _1533 = ~ _1532;
    assign _1531 = f_chg_now[0:0];
    assign _1534 = _1531 & _1533;
    assign _1549 = _1534 ? _1548 : _1546;
    assign _1528 = f_changed_all[0:0];
    assign _1529 = f_in_fetch & _1528;
    assign _1550 = _1529 ? _1549 : _673;
    assign _1526 = _1321[0:0];
    assign _1551 = _1526 ? _1550 : _673;
    assign _1522 = { _3436,
                     f_tick };
    assign _1519 = f_tage1 + _714;
    assign _4186 = _1233 == _2617;
    assign _4188 = _4186 ? _673 : f_tage1;
    assign _4185 = _1233 == _2616;
    assign _4189 = _4185 ? _1523 : _4188;
    assign _159 = _4189;
    always @(posedge _402) begin
        if (_400)
            f_tage1 <= _673;
        else
            f_tage1 <= _159;
    end
    assign _1514 = f_tage1 == _2365;
    assign _1515 = ~ _1514;
    assign _1509 = f_changed[1:1];
    assign _1516 = _1509 & _1515;
    assign _1517 = _1516 & f_tick;
    assign _1520 = _1517 ? _1519 : f_tage1;
    assign _1506 = f_changed[1:1];
    assign _1507 = ~ _1506;
    assign _1505 = f_chg_now[1:1];
    assign _1508 = _1505 & _1507;
    assign _1523 = _1508 ? _1522 : _1520;
    assign _1502 = f_changed_all[1:1];
    assign _1503 = f_in_fetch & _1502;
    assign _1524 = _1503 ? _1523 : _673;
    assign _1500 = _1321[1:1];
    assign _1525 = _1500 ? _1524 : _673;
    assign _1552 = _1525 < _1551;
    assign _1553 = _1552 ? _1551 : _1525;
    assign _1494 = { _3436,
                     f_tick };
    assign _1491 = f_tage2 + _714;
    assign _4191 = _1233 == _2617;
    assign _4193 = _4191 ? _673 : f_tage2;
    assign _4190 = _1233 == _2616;
    assign _4194 = _4190 ? _1495 : _4193;
    assign _160 = _4194;
    always @(posedge _402) begin
        if (_400)
            f_tage2 <= _673;
        else
            f_tage2 <= _160;
    end
    assign _1486 = f_tage2 == _2365;
    assign _1487 = ~ _1486;
    assign _1481 = f_changed[2:2];
    assign _1488 = _1481 & _1487;
    assign _1489 = _1488 & f_tick;
    assign _1492 = _1489 ? _1491 : f_tage2;
    assign _1478 = f_changed[2:2];
    assign _1479 = ~ _1478;
    assign _1477 = f_chg_now[2:2];
    assign _1480 = _1477 & _1479;
    assign _1495 = _1480 ? _1494 : _1492;
    assign _1474 = f_changed_all[2:2];
    assign _1475 = f_in_fetch & _1474;
    assign _1496 = _1475 ? _1495 : _673;
    assign _1472 = _1321[2:2];
    assign _1497 = _1472 ? _1496 : _673;
    assign _1468 = { _3436,
                     f_tick };
    assign _1465 = f_tage3 + _714;
    assign _4196 = _1233 == _2617;
    assign _4198 = _4196 ? _673 : f_tage3;
    assign _4195 = _1233 == _2616;
    assign _4199 = _4195 ? _1469 : _4198;
    assign _161 = _4199;
    always @(posedge _402) begin
        if (_400)
            f_tage3 <= _673;
        else
            f_tage3 <= _161;
    end
    assign _1460 = f_tage3 == _2365;
    assign _1461 = ~ _1460;
    assign _1455 = f_changed[3:3];
    assign _1462 = _1455 & _1461;
    assign _1463 = _1462 & f_tick;
    assign _1466 = _1463 ? _1465 : f_tage3;
    assign _1452 = f_changed[3:3];
    assign _1453 = ~ _1452;
    assign _1451 = f_chg_now[3:3];
    assign _1454 = _1451 & _1453;
    assign _1469 = _1454 ? _1468 : _1466;
    assign _1448 = f_changed_all[3:3];
    assign _1449 = f_in_fetch & _1448;
    assign _1470 = _1449 ? _1469 : _673;
    assign _1446 = _1321[3:3];
    assign _1471 = _1446 ? _1470 : _673;
    assign _1498 = _1471 < _1497;
    assign _1499 = _1498 ? _1497 : _1471;
    assign _1554 = _1499 < _1553;
    assign _1555 = _1554 ? _1553 : _1499;
    assign _1438 = { _3436,
                     f_tick };
    assign _1435 = f_tage4 + _714;
    assign _4201 = _1233 == _2617;
    assign _4203 = _4201 ? _673 : f_tage4;
    assign _4200 = _1233 == _2616;
    assign _4204 = _4200 ? _1439 : _4203;
    assign _162 = _4204;
    always @(posedge _402) begin
        if (_400)
            f_tage4 <= _673;
        else
            f_tage4 <= _162;
    end
    assign _1430 = f_tage4 == _2365;
    assign _1431 = ~ _1430;
    assign _1425 = f_changed[4:4];
    assign _1432 = _1425 & _1431;
    assign _1433 = _1432 & f_tick;
    assign _1436 = _1433 ? _1435 : f_tage4;
    assign _1422 = f_changed[4:4];
    assign _1423 = ~ _1422;
    assign _1421 = f_chg_now[4:4];
    assign _1424 = _1421 & _1423;
    assign _1439 = _1424 ? _1438 : _1436;
    assign _1418 = f_changed_all[4:4];
    assign _1419 = f_in_fetch & _1418;
    assign _1440 = _1419 ? _1439 : _673;
    assign _1416 = _1321[4:4];
    assign _1441 = _1416 ? _1440 : _673;
    assign _1412 = { _3436,
                     f_tick };
    assign _1409 = f_tage5 + _714;
    assign _4206 = _1233 == _2617;
    assign _4208 = _4206 ? _673 : f_tage5;
    assign _4205 = _1233 == _2616;
    assign _4209 = _4205 ? _1413 : _4208;
    assign _163 = _4209;
    always @(posedge _402) begin
        if (_400)
            f_tage5 <= _673;
        else
            f_tage5 <= _163;
    end
    assign _1404 = f_tage5 == _2365;
    assign _1405 = ~ _1404;
    assign _1399 = f_changed[5:5];
    assign _1406 = _1399 & _1405;
    assign _1407 = _1406 & f_tick;
    assign _1410 = _1407 ? _1409 : f_tage5;
    assign _1396 = f_changed[5:5];
    assign _1397 = ~ _1396;
    assign _1395 = f_chg_now[5:5];
    assign _1398 = _1395 & _1397;
    assign _1413 = _1398 ? _1412 : _1410;
    assign _1392 = f_changed_all[5:5];
    assign _1393 = f_in_fetch & _1392;
    assign _1414 = _1393 ? _1413 : _673;
    assign _1390 = _1321[5:5];
    assign _1415 = _1390 ? _1414 : _673;
    assign _1442 = _1415 < _1441;
    assign _1443 = _1442 ? _1441 : _1415;
    assign _1384 = { _3436,
                     f_tick };
    assign _1381 = f_tage6 + _714;
    assign _4211 = _1233 == _2617;
    assign _4213 = _4211 ? _673 : f_tage6;
    assign _4210 = _1233 == _2616;
    assign _4214 = _4210 ? _1385 : _4213;
    assign _164 = _4214;
    always @(posedge _402) begin
        if (_400)
            f_tage6 <= _673;
        else
            f_tage6 <= _164;
    end
    assign _1376 = f_tage6 == _2365;
    assign _1377 = ~ _1376;
    assign _1371 = f_changed[6:6];
    assign _1378 = _1371 & _1377;
    assign _1379 = _1378 & f_tick;
    assign _1382 = _1379 ? _1381 : f_tage6;
    assign _1368 = f_changed[6:6];
    assign _1369 = ~ _1368;
    assign _1367 = f_chg_now[6:6];
    assign _1370 = _1367 & _1369;
    assign _1385 = _1370 ? _1384 : _1382;
    assign _1364 = f_changed_all[6:6];
    assign _1365 = f_in_fetch & _1364;
    assign _1386 = _1365 ? _1385 : _673;
    assign _1362 = _1321[6:6];
    assign _1387 = _1362 ? _1386 : _673;
    assign _1358 = { _3436,
                     f_tick };
    assign _1355 = f_tage7 + _714;
    assign _4216 = _1233 == _2617;
    assign _4218 = _4216 ? _673 : f_tage7;
    assign _4215 = _1233 == _2616;
    assign _4219 = _4215 ? _1359 : _4218;
    assign _165 = _4219;
    always @(posedge _402) begin
        if (_400)
            f_tage7 <= _673;
        else
            f_tage7 <= _165;
    end
    assign _1336 = f_tage7 == _2365;
    assign _1337 = ~ _1336;
    assign _1331 = f_changed[7:7];
    assign _1338 = _1331 & _1337;
    assign _1353 = _1338 & f_tick;
    assign _1356 = _1353 ? _1355 : f_tage7;
    assign _1328 = f_changed[7:7];
    assign _1329 = ~ _1328;
    assign _1327 = f_chg_now[7:7];
    assign _1330 = _1327 & _1329;
    assign _1359 = _1330 ? _1358 : _1356;
    assign _1324 = f_changed_all[7:7];
    assign _1325 = f_in_fetch & _1324;
    assign _1360 = _1325 ? _1359 : _673;
    assign _4222 = f_beat == _714;
    assign _4223 = _4222 ? _395 : _1255;
    assign _4220 = _1233 == _2616;
    assign _4224 = _4220 ? _4223 : _1255;
    assign _166 = _4224;
    always @(posedge _402) begin
        if (_400)
            _1255 <= _1245;
        else
            _1255 <= _166;
    end
    assign _1313 = f_beat == _714;
    assign _1314 = f_in_fetch & _1313;
    assign _1315 = _1314 ? _395 : _1255;
    assign _4227 = f_beat == _675;
    assign _4228 = _4227 ? _395 : _1252;
    assign _4225 = _1233 == _2616;
    assign _4229 = _4225 ? _4228 : _1252;
    assign _167 = _4229;
    always @(posedge _402) begin
        if (_400)
            _1252 <= _1245;
        else
            _1252 <= _167;
    end
    assign _1309 = f_beat == _675;
    assign _1310 = f_in_fetch & _1309;
    assign _1311 = _1310 ? _395 : _1252;
    assign _4232 = f_beat == _2371;
    assign _4233 = _4232 ? _395 : _1249;
    assign _4230 = _1233 == _2616;
    assign _4234 = _4230 ? _4233 : _1249;
    assign _168 = _4234;
    always @(posedge _402) begin
        if (_400)
            _1249 <= _1245;
        else
            _1249 <= _168;
    end
    assign _1305 = f_beat == _2371;
    assign _1306 = f_in_fetch & _1305;
    assign _1307 = _1306 ? _395 : _1249;
    assign _5589 = f_pkt_g0 | f_pkt_g1;
    assign _5590 = _5589 | f_pkt_gh;
    assign _5588 = f_fetch_rd | f_sweeping;
    assign _5591 = _5588 | _5590;
    assign _5583 = f_store_we | f_rmw_go;
    assign _170 = host_rec_wdata;
    assign _5579 = _395[7:0];
    assign _5576 = _4697[3:0];
    assign _5578 = _5576 == _2555;
    assign _5580 = _5578 ? _5504 : _5579;
    assign _5574 = _395[15:8];
    assign _5571 = _4697[3:0];
    assign _5573 = _5571 == _3160;
    assign _5575 = _5573 ? _5504 : _5574;
    assign _5569 = _395[23:16];
    assign _5567 = 4'b0010;
    assign _5566 = _4697[3:0];
    assign _5568 = _5566 == _5567;
    assign _5570 = _5568 ? _5504 : _5569;
    assign _5564 = _395[31:24];
    assign _5562 = 4'b0011;
    assign _5561 = _4697[3:0];
    assign _5563 = _5561 == _5562;
    assign _5565 = _5563 ? _5504 : _5564;
    assign _5559 = _395[39:32];
    assign _5557 = 4'b0100;
    assign _5556 = _4697[3:0];
    assign _5558 = _5556 == _5557;
    assign _5560 = _5558 ? _5504 : _5559;
    assign _5554 = _395[47:40];
    assign _5552 = 4'b0101;
    assign _5551 = _4697[3:0];
    assign _5553 = _5551 == _5552;
    assign _5555 = _5553 ? _5504 : _5554;
    assign _5549 = _395[55:48];
    assign _5547 = 4'b0110;
    assign _5546 = _4697[3:0];
    assign _5548 = _5546 == _5547;
    assign _5550 = _5548 ? _5504 : _5549;
    assign _5544 = _395[63:56];
    assign _5542 = 4'b0111;
    assign _5541 = _4697[3:0];
    assign _5543 = _5541 == _5542;
    assign _5545 = _5543 ? _5504 : _5544;
    assign _5539 = _395[71:64];
    assign _5536 = _4697[3:0];
    assign _5538 = _5536 == _2212;
    assign _5540 = _5538 ? _5504 : _5539;
    assign _5534 = _395[79:72];
    assign _5532 = 4'b1001;
    assign _5531 = _4697[3:0];
    assign _5533 = _5531 == _5532;
    assign _5535 = _5533 ? _5504 : _5534;
    assign _5529 = _395[87:80];
    assign _5527 = 4'b1010;
    assign _5526 = _4697[3:0];
    assign _5528 = _5526 == _5527;
    assign _5530 = _5528 ? _5504 : _5529;
    assign _5524 = _395[95:88];
    assign _5522 = 4'b1011;
    assign _5521 = _4697[3:0];
    assign _5523 = _5521 == _5522;
    assign _5525 = _5523 ? _5504 : _5524;
    assign _5519 = _395[103:96];
    assign _5517 = 4'b1100;
    assign _5516 = _4697[3:0];
    assign _5518 = _5516 == _5517;
    assign _5520 = _5518 ? _5504 : _5519;
    assign _5514 = _395[111:104];
    assign _5512 = 4'b1101;
    assign _5511 = _4697[3:0];
    assign _5513 = _5511 == _5512;
    assign _5515 = _5513 ? _5504 : _5514;
    assign _5509 = _395[119:112];
    assign _5507 = 4'b1110;
    assign _5506 = _4697[3:0];
    assign _5508 = _5506 == _5507;
    assign _5510 = _5508 ? _5504 : _5509;
    assign _172 = host_pkt_wdata;
    assign _4242 = _4238 ? _172 : _4241;
    assign _173 = _4242;
    always @(posedge _402) begin
        if (_400)
            _4241 <= _436;
        else
            _4241 <= _173;
    end
    assign f_pkt_pd1 = g_byte;
    assign _4249 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _175 = _4249;
    always @(posedge _402) begin
        if (_400)
            f_pkt_wd1 <= _436;
        else
            f_pkt_wd1 <= _175;
    end
    assign f_pkt_pd0 = g_byte_0;
    assign _4256 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _177 = _4256;
    always @(posedge _402) begin
        if (_400)
            f_pkt_wd0 <= _436;
        else
            f_pkt_wd0 <= _177;
    end
    always @* begin
        case (_2434)
        0:
            _5504 <= f_pkt_wd0;
        1:
            _5504 <= f_pkt_wd1;
        2:
            _5504 <= _4241;
        default:
            _5504 <= _4241;
        endcase
    end
    assign _5503 = _395[127:120];
    assign _5501 = 4'b1111;
    assign _5500 = _4697[3:0];
    assign _5502 = _5500 == _5501;
    assign _5505 = _5502 ? _5504 : _5503;
    assign _5581 = { _5505,
                     _5510,
                     _5515,
                     _5520,
                     _5525,
                     _5530,
                     _5535,
                     _5540,
                     _5545,
                     _5550,
                     _5555,
                     _5560,
                     _5565,
                     _5570,
                     _5575,
                     _5580 };
    assign _5582 = f_store_we ? _170 : _5581;
    always @(posedge _402) begin
        if (_5583)
            _5584[_5499] <= _5582;
    end
    assign _5497 = f_beat[1:0];
    assign _179 = host_start_loc;
    assign _4269 = _1702[110:105];
    assign _4268 = _1696[110:105];
    assign _4267 = _1690[110:105];
    assign _4266 = _1257[110:105];
    always @* begin
        case (f_winner)
        0:
            _4270 <= _4266;
        1:
            _4270 <= _4267;
        2:
            _4270 <= _4268;
        default:
            _4270 <= _4269;
        endcase
    end
    assign _4271 = _4270 == _2234;
    assign _4272 = ~ _4271;
    assign _4273 = _4272 ? _4270 : _2234;
    assign _181 = host_recover_loc;
    assign _4260 = _2398 ? _181 : _4259;
    assign _182 = _4260;
    always @(posedge _402) begin
        if (_400)
            _4259 <= _3908;
        else
            _4259 <= _182;
    end
    assign f_policy = _1339[59:58];
    assign _4263 = f_policy == _2617;
    assign _4264 = _4263 ? _4259 : _2234;
    assign _4265 = f_viol_now ? _4264 : _2234;
    assign _4274 = _2150 ? _4273 : _4265;
    assign _4261 = _1233 == _2617;
    assign _4275 = _4261 ? _4274 : _2234;
    assign _4276 = _2398 ? _179 : _4275;
    assign _183 = _4276;
    always @(posedge _402) begin
        if (_400)
            _2234 <= _3908;
        else
            _2234 <= _183;
    end
    assign _5498 = { _2234,
                     _5497 };
    assign _4280 = f_sw_cnt + _3608;
    assign _4278 = _3595 ? _2587 : f_sw_cnt;
    assign _4281 = f_sweeping ? _4280 : _4278;
    assign _184 = _4281;
    always @(posedge _402) begin
        if (_400)
            f_sw_cnt <= _2587;
        else
            f_sw_cnt <= _184;
    end
    assign _5495 = f_sw_cnt[11:4];
    assign _186 = host_rec_waddr;
    always @* begin
        case (_2434)
        0:
            _4697 <= f_pkt_wa0;
        1:
            _4697 <= f_pkt_wa1;
        2:
            _4697 <= _4294;
        default:
            _4697 <= _4294;
        endcase
    end
    assign _4694 = f_pkt_addr0[11:0];
    assign _4285 = f_pkt_addr0[11:0];
    assign _4286 = f_pkt_acc0 ? _4285 : f_pkt_wa0;
    assign _187 = _4286;
    always @(posedge _402) begin
        if (_400)
            f_pkt_wa0 <= _2632;
        else
            f_pkt_wa0 <= _187;
    end
    assign _4695 = f_pkt_tx_req0 ? _4694 : f_pkt_wa0;
    assign _4691 = f_pkt_addr1[11:0];
    assign _4290 = f_pkt_addr1[11:0];
    assign _4291 = f_pkt_acc1 ? _4290 : f_pkt_wa1;
    assign _188 = _4291;
    always @(posedge _402) begin
        if (_400)
            f_pkt_wa1 <= _2632;
        else
            f_pkt_wa1 <= _188;
    end
    assign _4692 = f_pkt_tx_req1 ? _4691 : f_pkt_wa1;
    assign _4295 = _4238 ? _191 : _4294;
    assign _189 = _4295;
    always @(posedge _402) begin
        if (_400)
            _4294 <= _2632;
        else
            _4294 <= _189;
    end
    assign _4693 = f_pkt_g1 ? _4692 : _4294;
    assign _4696 = f_pkt_g0 ? _4695 : _4693;
    assign _2430 = ~ _2429;
    assign _4360 = _2434 == _2617;
    assign _4361 = f_rmw_go & _4360;
    assign _4357 = ~ _4298;
    assign _4358 = f_pkt_gh & _4357;
    assign _4362 = _4358 | _4361;
    assign _4364 = _4362 ? _2303 : _4351;
    assign _4237 = ~ f_sweeping;
    assign _191 = host_pkt_addr;
    assign _2355 = { gnd,
                     _191 };
    assign _2358 = _2355 < _2357;
    assign _2359 = _193 & _2358;
    assign _193 = host_pkt_we;
    assign _4299 = _4238 ? _193 : _4298;
    assign _194 = _4299;
    always @(posedge _402) begin
        if (_400)
            _4298 <= _2303;
        else
            _4298 <= _194;
    end
    assign _4353 = ~ _4298;
    assign _4354 = f_pkt_gh & _4353;
    assign _195 = _4354;
    always @(posedge _402) begin
        if (_400)
            _434 <= _2303;
        else
            _434 <= _195;
    end
    assign _4355 = _4351 | _434;
    assign _196 = _4355;
    assign _2360 = _196 | _2359;
    assign _2361 = _198 & _2360;
    assign _4235 = ~ _2361;
    assign _198 = host_pkt_req;
    assign _4236 = _198 & _4235;
    assign _4238 = _4236 & _4237;
    assign _4366 = _4238 ? _2305 : _4364;
    assign _4368 = f_spec_we ? _2303 : _4366;
    assign _199 = _4368;
    always @(posedge _402) begin
        if (_400)
            _4351 <= _2303;
        else
            _4351 <= _199;
    end
    assign _4346 = f_pkt_tx_req1 | _4345;
    assign _4347 = ~ _4346;
    assign _4323 = f_pkt_tx_req0 | _4322;
    assign _4324 = ~ _4323;
    assign _4325 = _4302 & _4324;
    assign _4348 = _4325 & _4347;
    assign f_pkt_gh = _4348 & _4351;
    assign _5489 = f_pkt_gh & _4298;
    assign _5487 = f_pkt_g1 & _4345;
    assign _4318 = ~ _4317;
    assign _4313 = ~ _4312;
    assign _5469 = ~ _382;
    assign _5470 = _387 & _5469;
    assign _5471 = _5470 | _1035;
    assign _5474 = _5471 ? _2616 : _2617;
    assign _5462 = ~ _1057;
    assign _5463 = _1049 & _5462;
    assign _5464 = _501 | _5463;
    assign _5465 = _5464 | _5454;
    assign _5467 = _5465 ? _2617 : _5461;
    assign _5448 = g_run_0 + _714;
    assign _5445 = g_run_0 + _714;
    assign _5441 = vdd == g_last_0;
    assign _5439 = g_run_0 == _673;
    assign _5440 = ~ _5439;
    assign _5442 = _5440 & _5441;
    assign _5446 = _5442 ? _5445 : _714;
    assign _5437 = _364 == _2617;
    assign _5449 = _5437 ? _5448 : _5446;
    assign _5450 = _5449 == _209;
    assign _5431 = g_run_0 + _714;
    assign _5427 = gnd == g_last_0;
    assign _5425 = g_run_0 == _673;
    assign _5426 = ~ _5425;
    assign _5428 = _5426 & _5427;
    assign _5432 = _5428 ? _5431 : _714;
    assign _5423 = _364 == _2617;
    assign _5434 = _5423 ? _673 : _5432;
    assign _5435 = _5434 == _209;
    assign _5451 = _704 ? _5450 : _5435;
    assign _5452 = _681 & _5451;
    assign _5453 = ~ _5452;
    assign _5419 = g_left_0 == _3798;
    assign _5417 = g_left_0 == _3908;
    assign _5420 = _3851 ? _5419 : _5417;
    assign _5412 = g_cnt_0 + _5624;
    assign _5413 = _5412 == _1010;
    assign _5410 = g_cnt_0 == _1010;
    assign _5414 = _1012 ? _5413 : _5410;
    assign _5408 = ~ _713;
    assign _5409 = _656 & _5408;
    assign _5415 = _5409 & _5414;
    assign _5421 = _5415 & _5420;
    assign _5454 = _5421 & _5453;
    assign _5456 = _5454 ? _2532 : _5407;
    assign _5458 = _713 ? _3436 : _5456;
    assign _5404 = _1057 ? _5402 : _2532;
    assign _5398 = _493 & _491;
    assign _5400 = _5398 ? _2617 : g_mode_0;
    assign _5402 = _1037 ? _2617 : _5400;
    assign _5405 = _1049 ? _5404 : _5402;
    assign _4399 = _1057 ? _4398 : _4371;
    assign _4400 = _1049 ? _4399 : _4371;
    assign _200 = _4400;
    always @(posedge _402) begin
        if (_400)
            _4371 <= _2303;
        else
            _4371 <= _200;
    end
    assign _4412 = ~ _4398;
    assign _4410 = ~ f_lane0_out;
    assign _4411 = _4398 ? f_lane0_out : _4410;
    always @* begin
        case (_378)
        0:
            _4413 <= _4398;
        1:
            _4413 <= _4411;
        2:
            _4413 <= _4412;
        default:
            _4413 <= _4398;
        endcase
    end
    assign _4414 = _1057 ? _4413 : _2305;
    assign _4415 = _1049 ? _4414 : f_lane0_out;
    assign _4407 = ~ _1048;
    assign _4404 = _378 == _2617;
    assign _4401 = ~ _387;
    assign _4402 = _468 & _4401;
    assign _4405 = _4402 & _4404;
    assign _4406 = _4405 & _655;
    assign _4408 = _4406 & _4407;
    assign _4416 = _4408 ? _4371 : _4415;
    assign _4418 = _671 ? _2305 : _4416;
    assign _4420 = _1032 ? _2305 : _4418;
    assign _4422 = _463 ? _2305 : _4420;
    assign _4424 = _461 ? _2305 : _4422;
    assign _201 = _4424;
    always @(posedge _402) begin
        if (_400)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _201;
    end
    assign _669 = _484 == f_lane0_out;
    assign _670 = ~ _669;
    assign _663 = _378 == _2617;
    assign _664 = ~ _663;
    assign _660 = ~ _382;
    assign _203 = host_lane0_readback;
    assign _657 = ~ _387;
    assign _658 = _468 & _657;
    assign _659 = _658 & _203;
    assign _661 = _659 & _660;
    assign _665 = _661 & _664;
    assign _666 = _665 & _655;
    assign _671 = _666 & _670;
    assign _5407 = _671 ? _3436 : _5405;
    assign _633 = _627 == _2133;
    assign _630 = _548 == _627;
    assign _621 = _376[15:2];
    assign _622 = { _3436,
                    _621 };
    assign _618 = _376[15:1];
    assign _619 = { _2303,
                    _618 };
    assign _623 = _619 + _622;
    assign _615 = _376[15:1];
    assign _616 = { _2303,
                    _615 };
    assign _613 = _387 & _495;
    assign _624 = _613 ? _623 : _616;
    always @(posedge _402) begin
        if (_400)
            _627 <= _2133;
        else
            _627 <= _624;
    end
    assign _628 = g_ph_0 == _627;
    assign _612 = ~ _611;
    assign _629 = _612 & _628;
    assign _604 = ~ g_hoff_0;
    assign _581 = _578[17:0];
    assign _577 = 19'b0000000000000000000;
    assign _575 = _511 + _513;
    always @(posedge _402) begin
        if (_400)
            _578 <= _577;
        else
            _578 <= _575;
    end
    assign _579 = _578[18:18];
    assign _580 = ~ _579;
    assign _582 = { _580,
                    _581 };
    assign _573 = _565[17:0];
    assign _571 = _565[18:18];
    assign _572 = ~ _571;
    assign _574 = { _572,
                    _573 };
    assign _583 = _574 < _582;
    assign _568 = _565[17:0];
    assign _563 = ~ _542;
    assign _562 = ~ _561;
    assign _564 = _562 & _563;
    assign _558 = { gnd,
                    g_ph_0 };
    assign _551 = g_ph_0 == _2133;
    assign _552 = { _551,
                    _551 };
    assign _553 = { _552,
                    _552 };
    assign _554 = { _553,
                    _553 };
    assign _555 = { _554,
                    _554 };
    assign _556 = { _555,
                    _551 };
    assign _549 = { gnd,
                    _548 };
    assign _557 = _549 | _556;
    assign _541 = ~ _540;
    assign _5394 = ~ g_hoff_0;
    assign _5391 = _493 & _491;
    assign _5392 = _5391 & _495;
    assign _5393 = _5392 ? _540 : g_hoff_0;
    assign _607 = _591 < g_ph_0;
    assign _608 = ~ _607;
    assign _548 = g_ph_0 - _5624;
    assign _5377 = g_ph_0 + _5624;
    assign _5378 = _611 ? _5377 : g_ph_0;
    assign _5379 = _605 ? _548 : _5378;
    assign _5381 = _498 ? _2133 : _5379;
    assign _5383 = _5381 + _5624;
    assign _4456 = _4452 == _2085;
    assign _4448 = { gnd,
                     _376 };
    always @(posedge _402) begin
        if (_400)
            _4451 <= _2085;
        else
            _4451 <= _4448;
    end
    assign _4443 = 17'b00000000000000001;
    assign _4442 = { gnd,
                     _376 };
    assign _4444 = _4442 - _4443;
    always @(posedge _402) begin
        if (_400)
            _4447 <= _2085;
        else
            _4447 <= _4444;
    end
    assign _205 = host_lane0_div_frac;
    assign _4460 = { gnd,
                     _205 };
    assign _4462 = _4461[7:0];
    assign _4463 = _4458 ? _4462 : _4433;
    assign _4464 = _4430 ? _4463 : _4433;
    assign _4466 = _463 ? _436 : _4464;
    assign _206 = _4466;
    always @(posedge _402) begin
        if (_400)
            _4433 <= _436;
        else
            _4433 <= _206;
    end
    assign _4459 = { gnd,
                     _4433 };
    assign _4461 = _4459 + _4460;
    assign _4467 = _4461[8:8];
    assign _4468 = _4458 ? _4467 : g_extra;
    assign _4469 = _4430 ? _4468 : g_extra;
    assign _4471 = _463 ? _2303 : _4469;
    assign _207 = _4471;
    always @(posedge _402) begin
        if (_400)
            g_extra <= _2303;
        else
            g_extra <= _207;
    end
    assign _4452 = g_extra ? _4451 : _4447;
    assign _4438 = { gnd,
                     g_ph_0 };
    assign _4453 = _4438 == _4452;
    assign _4436 = ~ _611;
    assign _4435 = ~ _605;
    assign _4437 = _4435 & _4436;
    assign _4454 = _4437 & _4453;
    assign _4457 = _498 ? _4456 : _4454;
    assign _4434 = ~ _382;
    assign _4458 = _4434 & _4457;
    assign _5385 = _4458 ? _2133 : _5383;
    assign _4429 = ~ _382;
    assign _5374 = ~ _2473;
    assign _5367 = _4317 ? _2305 : _4312;
    assign _2278 = ~ _2277;
    assign _2271 = g_bitpos_0 == _673;
    assign _209 = host_lane0_stuff_len;
    assign _5356 = g_run_0 + _714;
    assign _5357 = _704 ? _5356 : _673;
    assign _5352 = g_run_0 + _714;
    assign _5348 = _704 == g_last_0;
    assign _5346 = g_run_0 == _673;
    assign _5347 = ~ _5346;
    assign _5349 = _5347 & _5348;
    assign _5353 = _5349 ? _5352 : _714;
    assign _5344 = _364 == _2617;
    assign _5358 = _5344 ? _5357 : _5353;
    assign _5359 = _713 ? _5342 : _5358;
    assign _5338 = g_run_0 + _714;
    assign _5339 = _4398 ? _5338 : _673;
    assign _5334 = g_run_0 + _714;
    assign _5330 = _4398 == g_last_0;
    assign _5328 = g_run_0 == _673;
    assign _5329 = ~ _5328;
    assign _5331 = _5329 & _5330;
    assign _5335 = _5331 ? _5334 : _714;
    assign _5326 = _364 == _2617;
    assign _5340 = _5326 ? _5339 : _5335;
    assign _4487 = _4486 ? _4484 : g_lim;
    assign _4488 = g_len_cap ? _4487 : g_lim;
    assign _210 = _4488;
    always @(posedge _402) begin
        if (_400)
            g_lim <= _436;
        else
            g_lim <= _210;
    end
    assign _1009 = { _436,
                     g_lim };
    assign _212 = host_lane0_frame_bits;
    assign _3829 = g_sr[14:0];
    assign _3830 = { _3829,
                     _704 };
    assign _4489 = _997 ? _3830 : g_sr;
    assign _4490 = _713 ? g_sr : _4489;
    assign _4491 = _656 ? _4490 : g_sr;
    assign _4493 = _463 ? _2133 : _4491;
    assign _213 = _4493;
    always @(posedge _402) begin
        if (_400)
            g_sr <= _2133;
        else
            g_sr <= _213;
    end
    assign _4479 = g_sr[3:0];
    assign _215 = host_lane0_len_max;
    assign _4480 = _215 < _4479;
    assign _4481 = _4480 ? _215 : _4479;
    assign _4483 = { _2303,
                     _4481,
                     _673 };
    assign _4477 = { _3436,
                     _341 };
    assign _4484 = _4477 + _4483;
    assign _4485 = { _436,
                     _4484 };
    assign _4486 = _4485 < _212;
    assign _4514 = _4486 ? _2305 : g_len_known;
    assign _4500 = g_cnt_0[5:0];
    assign _4501 = _4500 == _348;
    assign _4496 = g_cnt_0[15:6];
    assign _4498 = _4496 == _2584;
    assign _4494 = ~ _350;
    assign _217 = host_lane0_len_en;
    assign _4495 = _217 & _4494;
    assign _4499 = _4495 & _4498;
    assign _4502 = _4499 & _4501;
    assign _4504 = _4502 ? _2305 : g_len_cap;
    assign _4505 = _1012 ? _4504 : g_len_cap;
    assign _4506 = _997 ? _4505 : g_len_cap;
    assign _4507 = _713 ? g_len_cap : _4506;
    assign _4508 = _656 ? _4507 : g_len_cap;
    assign _4510 = g_len_cap ? _2303 : _4508;
    assign _4512 = _463 ? _2303 : _4510;
    assign _218 = _4512;
    always @(posedge _402) begin
        if (_400)
            g_len_cap <= _2303;
        else
            g_len_cap <= _218;
    end
    assign _4515 = g_len_cap ? _4514 : g_len_known;
    assign _4517 = _463 ? _2303 : _4515;
    assign _219 = _4517;
    always @(posedge _402) begin
        if (_400)
            g_len_known <= _2303;
        else
            g_len_known <= _219;
    end
    assign _1010 = g_len_known ? _1009 : _212;
    assign _5318 = g_cnt_0 + _5624;
    assign _5319 = _1012 ? _5318 : _5316;
    assign _5320 = _997 ? _5319 : _5316;
    assign _5293 = _713 ? _5292 : _704;
    assign _4395 = _4387[7:7];
    assign _4394 = _4387[6:6];
    assign _4393 = _4387[5:5];
    assign _4392 = _4387[4:4];
    assign _4391 = _4387[3:3];
    assign _4390 = _4387[2:2];
    assign _4389 = _4387[1:1];
    assign _4385 = _4377[7:7];
    assign _4384 = _4377[6:6];
    assign _4383 = _4377[5:5];
    assign _4382 = _4377[4:4];
    assign _4381 = _4377[3:3];
    assign _4380 = _4377[2:2];
    assign _4379 = _4377[1:1];
    assign _4528 = f_pkt_g0 & f_pkt_tx_req0;
    assign _4530 = _4525 ? _2303 : _4528;
    assign _4532 = _4523 ? _2303 : _4530;
    assign _220 = _4532;
    always @(posedge _402) begin
        if (_400)
            _4317 <= _2303;
        else
            _4317 <= _220;
    end
    assign _4536 = _4317 ? _457 : _4535;
    assign _221 = _4536;
    always @(posedge _402) begin
        if (_400)
            _4535 <= _436;
        else
            _4535 <= _221;
    end
    assign _222 = _4535;
    assign _4372 = ~ _387;
    assign _4373 = _389 & _4372;
    assign _4374 = _4373 ? _222 : _4117;
    assign _223 = _4312;
    assign _2276 = ~ _223;
    assign _5194 = _336 + _3798;
    assign _5192 = _336 - _3798;
    assign _5195 = _3922 ? _5194 : _5192;
    assign _1082 = _336 == _1079;
    assign _3921 = ~ _1082;
    assign _3918 = ~ _334;
    assign _225 = host_tx_push;
    assign _3919 = _225 & _3918;
    assign _5188 = _4773 ? _1112 : _2303;
    assign _1192 = _316 & _330;
    assign _1193 = ~ _1192;
    assign _1186 = ~ g_rx_push;
    assign _1180 = g_bitpos + _714;
    assign _1175 = ~ _941;
    assign g_tx_bit = _1165 & _1173;
    assign _1176 = g_tx_bit & _1175;
    assign _1177 = _1176 & g_data_left;
    assign _1178 = _1137 | _1177;
    assign _1181 = _1178 ? _1180 : g_bitpos;
    assign _1183 = _1181 == _673;
    assign _1184 = ~ _1183;
    assign _1149 = _1148 & _330;
    assign _1185 = _1149 & _1184;
    assign _1187 = _1185 & _1186;
    always @(posedge _402) begin
        if (_400)
            _1190 <= _2303;
        else
            _1190 <= _1187;
    end
    assign _1142 = g_bitpos == _2365;
    assign _1133 = g_cnt[5:0];
    assign _1134 = _1133 < _241;
    assign _1135 = ~ _1134;
    assign _1129 = g_cnt[15:6];
    assign _1131 = _1129 == _2584;
    assign _1132 = ~ _1131;
    assign _1136 = _1132 | _1135;
    assign _5176 = ~ _326;
    assign _5177 = _330 & _5176;
    assign _5178 = _5177 | _1151;
    assign _5181 = _5178 ? _2616 : _2617;
    assign _5169 = ~ _1173;
    assign _5170 = _1165 & _5169;
    assign _5171 = _760 | _5170;
    assign _5172 = _5171 | _5161;
    assign _5174 = _5172 ? _2617 : _5168;
    assign _5155 = g_run + _714;
    assign _5152 = g_run + _714;
    assign _5148 = vdd == g_last;
    assign _5146 = g_run == _673;
    assign _5147 = ~ _5146;
    assign _5149 = _5147 & _5148;
    assign _5153 = _5149 ? _5152 : _714;
    assign _5144 = _308 == _2617;
    assign _5156 = _5144 ? _5155 : _5153;
    assign _5157 = _5156 == _233;
    assign _5138 = g_run + _714;
    assign _5134 = gnd == g_last;
    assign _5132 = g_run == _673;
    assign _5133 = ~ _5132;
    assign _5135 = _5133 & _5134;
    assign _5139 = _5135 ? _5138 : _714;
    assign _5130 = _308 == _2617;
    assign _5141 = _5130 ? _673 : _5139;
    assign _5142 = _5141 == _233;
    assign _5158 = _959 ? _5157 : _5142;
    assign _5159 = _936 & _5158;
    assign _5160 = ~ _5159;
    assign _5126 = g_left == _3798;
    assign _5124 = g_left == _3908;
    assign _5127 = _3775 ? _5126 : _5124;
    assign _5119 = g_cnt + _5624;
    assign _5120 = _5119 == _1126;
    assign _5117 = g_cnt == _1126;
    assign _5121 = _1128 ? _5120 : _5117;
    assign _5115 = ~ _968;
    assign _5116 = _911 & _5115;
    assign _5122 = _5116 & _5121;
    assign _5128 = _5122 & _5127;
    assign _5161 = _5128 & _5160;
    assign _5163 = _5161 ? _2532 : _5114;
    assign _5165 = _968 ? _3436 : _5163;
    assign _5111 = _1173 ? _5109 : _2532;
    assign _5105 = _752 & _750;
    assign _5107 = _5105 ? _2617 : g_mode;
    assign _5109 = _1153 ? _2617 : _5107;
    assign _5112 = _1165 ? _5111 : _5109;
    assign _4567 = _1173 ? _4566 : _4539;
    assign _4568 = _1165 ? _4567 : _4539;
    assign _226 = _4568;
    always @(posedge _402) begin
        if (_400)
            _4539 <= _2303;
        else
            _4539 <= _226;
    end
    assign _4580 = ~ _4566;
    assign _4578 = ~ f_lane1_out;
    assign _4579 = _4566 ? f_lane1_out : _4578;
    always @* begin
        case (_324)
        0:
            _4581 <= _4566;
        1:
            _4581 <= _4579;
        2:
            _4581 <= _4580;
        default:
            _4581 <= _4566;
        endcase
    end
    assign _4582 = _1173 ? _4581 : _2305;
    assign _4583 = _1165 ? _4582 : f_lane1_out;
    assign _4575 = ~ _1164;
    assign _4572 = _324 == _2617;
    assign _4569 = ~ _330;
    assign _4570 = _730 & _4569;
    assign _4573 = _4570 & _4572;
    assign _4574 = _4573 & _910;
    assign _4576 = _4574 & _4575;
    assign _4584 = _4576 ? _4539 : _4583;
    assign _4586 = _926 ? _2305 : _4584;
    assign _4588 = _1148 ? _2305 : _4586;
    assign _4590 = _725 ? _2305 : _4588;
    assign _4592 = _723 ? _2305 : _4590;
    assign _227 = _4592;
    always @(posedge _402) begin
        if (_400)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _227;
    end
    assign _924 = _743 == f_lane1_out;
    assign _925 = ~ _924;
    assign _888 = _882 == _2133;
    assign _885 = _803 == _882;
    assign _876 = _320[15:2];
    assign _877 = { _3436,
                    _876 };
    assign _873 = _320[15:1];
    assign _874 = { _2303,
                    _873 };
    assign _878 = _874 + _877;
    assign _870 = _320[15:1];
    assign _871 = { _2303,
                    _870 };
    assign _868 = _330 & _754;
    assign _879 = _868 ? _878 : _871;
    always @(posedge _402) begin
        if (_400)
            _882 <= _2133;
        else
            _882 <= _879;
    end
    assign _883 = g_ph == _882;
    assign _867 = ~ _866;
    assign _884 = _867 & _883;
    assign _859 = ~ g_hoff;
    assign _836 = _833[17:0];
    assign _830 = _770 + _772;
    always @(posedge _402) begin
        if (_400)
            _833 <= _577;
        else
            _833 <= _830;
    end
    assign _834 = _833[18:18];
    assign _835 = ~ _834;
    assign _837 = { _835,
                    _836 };
    assign _828 = _820[17:0];
    assign _826 = _820[18:18];
    assign _827 = ~ _826;
    assign _829 = { _827,
                    _828 };
    assign _838 = _829 < _837;
    assign _823 = _820[17:0];
    assign _818 = ~ _798;
    assign _817 = ~ _816;
    assign _819 = _817 & _818;
    assign _813 = { gnd,
                    g_ph };
    assign _806 = g_ph == _2133;
    assign _807 = { _806,
                    _806 };
    assign _808 = { _807,
                    _807 };
    assign _809 = { _808,
                    _808 };
    assign _810 = { _809,
                    _809 };
    assign _811 = { _810,
                    _806 };
    assign _804 = { gnd,
                    _803 };
    assign _812 = _804 | _811;
    assign _797 = ~ _796;
    assign _5101 = ~ g_hoff;
    assign _5098 = _752 & _750;
    assign _5099 = _5098 & _754;
    assign _5100 = _5099 ? _796 : g_hoff;
    assign _862 = _846 < g_ph;
    assign _863 = ~ _862;
    assign _803 = g_ph - _5624;
    assign _5084 = g_ph + _5624;
    assign _5085 = _866 ? _5084 : g_ph;
    assign _5086 = _860 ? _803 : _5085;
    assign _5088 = _757 ? _2133 : _5086;
    assign _5090 = _5088 + _5624;
    assign _4624 = _4620 == _2085;
    assign _4616 = { gnd,
                     _320 };
    always @(posedge _402) begin
        if (_400)
            _4619 <= _2085;
        else
            _4619 <= _4616;
    end
    assign _4610 = { gnd,
                     _320 };
    assign _4612 = _4610 - _4443;
    always @(posedge _402) begin
        if (_400)
            _4615 <= _2085;
        else
            _4615 <= _4612;
    end
    assign _229 = host_lane1_div_frac;
    assign _4628 = { gnd,
                     _229 };
    assign _4630 = _4629[7:0];
    assign _4631 = _4626 ? _4630 : _4601;
    assign _4632 = _4598 ? _4631 : _4601;
    assign _4634 = _725 ? _436 : _4632;
    assign _230 = _4634;
    always @(posedge _402) begin
        if (_400)
            _4601 <= _436;
        else
            _4601 <= _230;
    end
    assign _4627 = { gnd,
                     _4601 };
    assign _4629 = _4627 + _4628;
    assign _4635 = _4629[8:8];
    assign _4636 = _4626 ? _4635 : g_extra_0;
    assign _4637 = _4598 ? _4636 : g_extra_0;
    assign _4639 = _725 ? _2303 : _4637;
    assign _231 = _4639;
    always @(posedge _402) begin
        if (_400)
            g_extra_0 <= _2303;
        else
            g_extra_0 <= _231;
    end
    assign _4620 = g_extra_0 ? _4619 : _4615;
    assign _4606 = { gnd,
                     g_ph };
    assign _4621 = _4606 == _4620;
    assign _4604 = ~ _866;
    assign _4603 = ~ _860;
    assign _4605 = _4603 & _4604;
    assign _4622 = _4605 & _4621;
    assign _4625 = _757 ? _4624 : _4622;
    assign _4602 = ~ _326;
    assign _4626 = _4602 & _4625;
    assign _5092 = _4626 ? _2133 : _5090;
    assign _4597 = ~ _326;
    assign _5081 = ~ _2449;
    assign _5074 = _4340 ? _2305 : _4335;
    assign _2294 = ~ _2293;
    assign _2287 = g_bitpos == _673;
    assign _233 = host_lane1_stuff_len;
    assign _5063 = g_run + _714;
    assign _5064 = _959 ? _5063 : _673;
    assign _5059 = g_run + _714;
    assign _5055 = _959 == g_last;
    assign _5053 = g_run == _673;
    assign _5054 = ~ _5053;
    assign _5056 = _5054 & _5055;
    assign _5060 = _5056 ? _5059 : _714;
    assign _5051 = _308 == _2617;
    assign _5065 = _5051 ? _5064 : _5060;
    assign _5066 = _968 ? _5049 : _5065;
    assign _5045 = g_run + _714;
    assign _5046 = _4566 ? _5045 : _673;
    assign _5041 = g_run + _714;
    assign _5037 = _4566 == g_last;
    assign _5035 = g_run == _673;
    assign _5036 = ~ _5035;
    assign _5038 = _5036 & _5037;
    assign _5042 = _5038 ? _5041 : _714;
    assign _5033 = _308 == _2617;
    assign _5047 = _5033 ? _5046 : _5042;
    assign _4655 = _4654 ? _4652 : g_lim_0;
    assign _4656 = g_len_cap_0 ? _4655 : g_lim_0;
    assign _234 = _4656;
    always @(posedge _402) begin
        if (_400)
            g_lim_0 <= _436;
        else
            g_lim_0 <= _234;
    end
    assign _1125 = { _436,
                     g_lim_0 };
    assign _236 = host_lane1_frame_bits;
    assign _3753 = g_sr_0[14:0];
    assign _3754 = { _3753,
                     _959 };
    assign _4657 = _1113 ? _3754 : g_sr_0;
    assign _4658 = _968 ? g_sr_0 : _4657;
    assign _4659 = _911 ? _4658 : g_sr_0;
    assign _4661 = _725 ? _2133 : _4659;
    assign _237 = _4661;
    always @(posedge _402) begin
        if (_400)
            g_sr_0 <= _2133;
        else
            g_sr_0 <= _237;
    end
    assign _4647 = g_sr_0[3:0];
    assign _239 = host_lane1_len_max;
    assign _4648 = _239 < _4647;
    assign _4649 = _4648 ? _239 : _4647;
    assign _4651 = { _2303,
                     _4649,
                     _673 };
    assign _241 = host_lane1_skip;
    assign _4645 = { _3436,
                     _241 };
    assign _4652 = _4645 + _4651;
    assign _4653 = { _436,
                     _4652 };
    assign _4654 = _4653 < _236;
    assign _4682 = _4654 ? _2305 : g_len_known_0;
    assign _4668 = g_cnt[5:0];
    assign _4669 = _4668 == _292;
    assign _4664 = g_cnt[15:6];
    assign _4666 = _4664 == _2584;
    assign _4662 = ~ _294;
    assign _243 = host_lane1_len_en;
    assign _4663 = _243 & _4662;
    assign _4667 = _4663 & _4666;
    assign _4670 = _4667 & _4669;
    assign _4672 = _4670 ? _2305 : g_len_cap_0;
    assign _4673 = _1128 ? _4672 : g_len_cap_0;
    assign _4674 = _1113 ? _4673 : g_len_cap_0;
    assign _4675 = _968 ? g_len_cap_0 : _4674;
    assign _4676 = _911 ? _4675 : g_len_cap_0;
    assign _4678 = g_len_cap_0 ? _2303 : _4676;
    assign _4680 = _725 ? _2303 : _4678;
    assign _244 = _4680;
    always @(posedge _402) begin
        if (_400)
            g_len_cap_0 <= _2303;
        else
            g_len_cap_0 <= _244;
    end
    assign _4683 = g_len_cap_0 ? _4682 : g_len_known_0;
    assign _4685 = _725 ? _2303 : _4683;
    assign _245 = _4685;
    always @(posedge _402) begin
        if (_400)
            g_len_known_0 <= _2303;
        else
            g_len_known_0 <= _245;
    end
    assign _1126 = g_len_known_0 ? _1125 : _236;
    assign _5025 = g_cnt + _5624;
    assign _5026 = _1128 ? _5025 : _5023;
    assign _5027 = _1113 ? _5026 : _5023;
    assign _5000 = _968 ? _4999 : _959;
    assign _4563 = _4555[7:7];
    assign _4562 = _4555[6:6];
    assign _4561 = _4555[5:5];
    assign _4560 = _4555[4:4];
    assign _4559 = _4555[3:3];
    assign _4558 = _4555[2:2];
    assign _4557 = _4555[1:1];
    assign _4553 = _4545[7:7];
    assign _4552 = _4545[6:6];
    assign _4551 = _4545[5:5];
    assign _4550 = _4545[4:4];
    assign _4549 = _4545[3:3];
    assign _4548 = _4545[2:2];
    assign _4547 = _4545[1:1];
    assign _456 = _395[127:120];
    assign _455 = _395[119:112];
    assign _454 = _395[111:104];
    assign _453 = _395[103:96];
    assign _452 = _395[95:88];
    assign _451 = _395[87:80];
    assign _450 = _395[79:72];
    assign _449 = _395[71:64];
    assign _448 = _395[63:56];
    assign _447 = _395[55:48];
    assign _446 = _395[47:40];
    assign _445 = _395[39:32];
    assign _444 = _395[31:24];
    assign _443 = _395[23:16];
    assign _442 = _395[15:8];
    assign _441 = _395[7:0];
    assign _4699 = _4698[3:0];
    assign _246 = _4699;
    always @(posedge _402) begin
        if (_400)
            _440 <= _2555;
        else
            _440 <= _246;
    end
    always @* begin
        case (_440)
        0:
            _457 <= _441;
        1:
            _457 <= _442;
        2:
            _457 <= _443;
        3:
            _457 <= _444;
        4:
            _457 <= _445;
        5:
            _457 <= _446;
        6:
            _457 <= _447;
        7:
            _457 <= _448;
        8:
            _457 <= _449;
        9:
            _457 <= _450;
        10:
            _457 <= _451;
        11:
            _457 <= _452;
        12:
            _457 <= _453;
        13:
            _457 <= _454;
        14:
            _457 <= _455;
        default:
            _457 <= _456;
        endcase
    end
    assign _4344 = _316 & _330;
    assign _4345 = _4344 & f_pkt_wv1;
    assign _2447 = f_pkt_addr1 < _2357;
    assign _2448 = ~ _2447;
    assign _2442 = { gnd,
                     _427 };
    assign _248 = host_pkt1_start;
    assign _2441 = { gnd,
                     _248 };
    assign f_pkt_addr1 = _2441 + _2442;
    assign _2444 = f_pkt_addr1[12:12];
    assign _2445 = ~ _2444;
    assign _250 = host_pkt1_len;
    assign _4712 = 12'b000000000001;
    assign _4713 = _427 + _4712;
    assign _4710 = _427 + _4712;
    assign _4708 = f_pkt_g1 & f_pkt_tx_req1;
    assign _4711 = _4708 ? _4710 : _427;
    assign _2436 = _2434 == _2616;
    assign f_pkt_wr1 = f_rmw_go & _2436;
    assign _4701 = f_pkt_wr1 ? _2303 : f_pkt_wv1;
    assign _4703 = f_pkt_acc1 ? _2305 : _4701;
    assign _4705 = f_spec_we ? _2303 : _4703;
    assign _251 = _4705;
    always @(posedge _402) begin
        if (_400)
            f_pkt_wv1 <= _2303;
        else
            f_pkt_wv1 <= _251;
    end
    assign _2418 = ~ f_pkt_wv1;
    assign _2438 = _2418 | f_pkt_wr1;
    assign _2413 = _316 & _330;
    assign f_pkt_push1 = _1191 & _2413;
    assign _2439 = f_pkt_push1 & _2438;
    assign f_pkt_acc1 = _2439 & _2449;
    assign _4714 = f_pkt_acc1 ? _4713 : _4711;
    assign _4716 = _4707 ? _2632 : _4714;
    assign _252 = _4716;
    always @(posedge _402) begin
        if (_400)
            _427 <= _2632;
        else
            _427 <= _252;
    end
    assign _2440 = _427 < _250;
    assign _2446 = _2440 & _2445;
    assign _2449 = _2446 & _2448;
    assign _4341 = ~ _4340;
    assign _4336 = ~ _4335;
    assign _2315 = _752 | _730;
    assign _4724 = _4707 ? _2305 : _4330;
    assign _4726 = _4722 ? _2303 : _4724;
    assign _253 = _4726;
    always @(posedge _402) begin
        if (_400)
            _4330 <= _2303;
        else
            _4330 <= _253;
    end
    assign _4326 = ~ _330;
    assign _4327 = _316 & _4326;
    assign _4331 = _4327 & _4330;
    assign _4332 = _4331 & _2315;
    assign _4337 = _4332 & _4336;
    assign _4342 = _4337 & _4341;
    assign f_pkt_tx_req1 = _4342 & _2449;
    assign _4689 = f_pkt_tx_req1 | _4345;
    assign _4750 = f_pkt_wr0 ? _2303 : f_pkt_wv0;
    assign _422 = 7'b1000000;
    assign _4730 = _422 < _255;
    assign _255 = host_spec_locs;
    assign _4728 = _255 == _2612;
    assign _4731 = _4728 | _4730;
    assign _4733 = _4731 ? _422 : _255;
    assign _4734 = f_spec_we ? _4733 : _424;
    assign _256 = _4734;
    always @(posedge _402) begin
        if (_400)
            _424 <= _422;
        else
            _424 <= _256;
    end
    assign _2357 = { _424,
                     _3908 };
    assign _2471 = f_pkt_addr0 < _2357;
    assign _2472 = ~ _2471;
    assign _2466 = { gnd,
                     _430 };
    assign _258 = host_pkt0_start;
    assign _2465 = { gnd,
                     _258 };
    assign f_pkt_addr0 = _2465 + _2466;
    assign _2468 = f_pkt_addr0[12:12];
    assign _2469 = ~ _2468;
    assign _260 = host_pkt0_len;
    assign _4740 = _430 + _4712;
    assign _4737 = _430 + _4712;
    assign _4735 = f_pkt_g0 & f_pkt_tx_req0;
    assign _4738 = _4735 ? _4737 : _430;
    assign _4741 = f_pkt_acc0 ? _4740 : _4738;
    assign _4743 = _4525 ? _2632 : _4741;
    assign _261 = _4743;
    always @(posedge _402) begin
        if (_400)
            _430 <= _2632;
        else
            _430 <= _261;
    end
    assign _2464 = _430 < _260;
    assign _2470 = _2464 & _2469;
    assign _2473 = _2470 & _2472;
    assign _4746 = f_pkt_g1 ? _2616 : _2617;
    assign _4748 = f_pkt_g0 ? _3436 : _4746;
    assign _262 = _4748;
    always @(posedge _402) begin
        if (_400)
            _2434 <= _3436;
        else
            _2434 <= _262;
    end
    assign _2460 = _2434 == _3436;
    assign f_pkt_wr0 = f_rmw_go & _2460;
    assign _2458 = ~ f_pkt_wv0;
    assign _2462 = _2458 | f_pkt_wr0;
    assign _2453 = _389 & _387;
    assign f_pkt_push0 = _1075 & _2453;
    assign _2463 = f_pkt_push0 & _2462;
    assign f_pkt_acc0 = _2463 & _2473;
    assign _4752 = f_pkt_acc0 ? _2305 : _4750;
    assign _4754 = f_spec_we ? _2303 : _4752;
    assign _263 = _4754;
    always @(posedge _402) begin
        if (_400)
            f_pkt_wv0 <= _2303;
        else
            f_pkt_wv0 <= _263;
    end
    assign _4321 = _389 & _387;
    assign _4322 = _4321 & f_pkt_wv0;
    assign _4686 = f_pkt_tx_req0 | _4322;
    assign _4687 = ~ _4686;
    assign _4688 = _4302 & _4687;
    assign f_pkt_g1 = _4688 & _4689;
    assign _4755 = f_pkt_g1 & f_pkt_tx_req1;
    assign _4757 = _4707 ? _2303 : _4755;
    assign _4759 = _4722 ? _2303 : _4757;
    assign _264 = _4759;
    always @(posedge _402) begin
        if (_400)
            _4340 <= _2303;
        else
            _4340 <= _264;
    end
    assign _4763 = _4340 ? _457 : _4762;
    assign _265 = _4763;
    always @(posedge _402) begin
        if (_400)
            _4762 <= _436;
        else
            _4762 <= _265;
    end
    assign _266 = _4762;
    assign _4113 = _3925 == _3428;
    assign _4114 = _3922 & _4113;
    assign _4111 = 9'b000000000;
    always @(posedge _402) begin
        if (_400)
            _4115 <= _4111;
        else
            if (_4114)
                _4115 <= _3915;
    end
    assign _4107 = _3925 == _3422;
    assign _4108 = _3922 & _4107;
    always @(posedge _402) begin
        if (_400)
            _4109 <= _4111;
        else
            if (_4108)
                _4109 <= _3915;
    end
    assign _4101 = _3925 == _3416;
    assign _4102 = _3922 & _4101;
    always @(posedge _402) begin
        if (_400)
            _4103 <= _4111;
        else
            if (_4102)
                _4103 <= _3915;
    end
    assign _4095 = _3925 == _3410;
    assign _4096 = _3922 & _4095;
    always @(posedge _402) begin
        if (_400)
            _4097 <= _4111;
        else
            if (_4096)
                _4097 <= _3915;
    end
    assign _4089 = _3925 == _3404;
    assign _4090 = _3922 & _4089;
    always @(posedge _402) begin
        if (_400)
            _4091 <= _4111;
        else
            if (_4090)
                _4091 <= _3915;
    end
    assign _4083 = _3925 == _3398;
    assign _4084 = _3922 & _4083;
    always @(posedge _402) begin
        if (_400)
            _4085 <= _4111;
        else
            if (_4084)
                _4085 <= _3915;
    end
    assign _4077 = _3925 == _3392;
    assign _4078 = _3922 & _4077;
    always @(posedge _402) begin
        if (_400)
            _4079 <= _4111;
        else
            if (_4078)
                _4079 <= _3915;
    end
    assign _4071 = _3925 == _3386;
    assign _4072 = _3922 & _4071;
    always @(posedge _402) begin
        if (_400)
            _4073 <= _4111;
        else
            if (_4072)
                _4073 <= _3915;
    end
    assign _4065 = _3925 == _3380;
    assign _4066 = _3922 & _4065;
    always @(posedge _402) begin
        if (_400)
            _4067 <= _4111;
        else
            if (_4066)
                _4067 <= _3915;
    end
    assign _4059 = _3925 == _3374;
    assign _4060 = _3922 & _4059;
    always @(posedge _402) begin
        if (_400)
            _4061 <= _4111;
        else
            if (_4060)
                _4061 <= _3915;
    end
    assign _4053 = _3925 == _3368;
    assign _4054 = _3922 & _4053;
    always @(posedge _402) begin
        if (_400)
            _4055 <= _4111;
        else
            if (_4054)
                _4055 <= _3915;
    end
    assign _4047 = _3925 == _3362;
    assign _4048 = _3922 & _4047;
    always @(posedge _402) begin
        if (_400)
            _4049 <= _4111;
        else
            if (_4048)
                _4049 <= _3915;
    end
    assign _4041 = _3925 == _3356;
    assign _4042 = _3922 & _4041;
    always @(posedge _402) begin
        if (_400)
            _4043 <= _4111;
        else
            if (_4042)
                _4043 <= _3915;
    end
    assign _4035 = _3925 == _3350;
    assign _4036 = _3922 & _4035;
    always @(posedge _402) begin
        if (_400)
            _4037 <= _4111;
        else
            if (_4036)
                _4037 <= _3915;
    end
    assign _4029 = _3925 == _3344;
    assign _4030 = _3922 & _4029;
    always @(posedge _402) begin
        if (_400)
            _4031 <= _4111;
        else
            if (_4030)
                _4031 <= _3915;
    end
    assign _4023 = _3925 == _3338;
    assign _4024 = _3922 & _4023;
    always @(posedge _402) begin
        if (_400)
            _4025 <= _4111;
        else
            if (_4024)
                _4025 <= _3915;
    end
    assign _4017 = _3925 == _3332;
    assign _4018 = _3922 & _4017;
    always @(posedge _402) begin
        if (_400)
            _4019 <= _4111;
        else
            if (_4018)
                _4019 <= _3915;
    end
    assign _4011 = _3925 == _3326;
    assign _4012 = _3922 & _4011;
    always @(posedge _402) begin
        if (_400)
            _4013 <= _4111;
        else
            if (_4012)
                _4013 <= _3915;
    end
    assign _4005 = _3925 == _3320;
    assign _4006 = _3922 & _4005;
    always @(posedge _402) begin
        if (_400)
            _4007 <= _4111;
        else
            if (_4006)
                _4007 <= _3915;
    end
    assign _3999 = _3925 == _3314;
    assign _4000 = _3922 & _3999;
    always @(posedge _402) begin
        if (_400)
            _4001 <= _4111;
        else
            if (_4000)
                _4001 <= _3915;
    end
    assign _3993 = _3925 == _3308;
    assign _3994 = _3922 & _3993;
    always @(posedge _402) begin
        if (_400)
            _3995 <= _4111;
        else
            if (_3994)
                _3995 <= _3915;
    end
    assign _3987 = _3925 == _3302;
    assign _3988 = _3922 & _3987;
    always @(posedge _402) begin
        if (_400)
            _3989 <= _4111;
        else
            if (_3988)
                _3989 <= _3915;
    end
    assign _3981 = _3925 == _3296;
    assign _3982 = _3922 & _3981;
    always @(posedge _402) begin
        if (_400)
            _3983 <= _4111;
        else
            if (_3982)
                _3983 <= _3915;
    end
    assign _3975 = _3925 == _3290;
    assign _3976 = _3922 & _3975;
    always @(posedge _402) begin
        if (_400)
            _3977 <= _4111;
        else
            if (_3976)
                _3977 <= _3915;
    end
    assign _3969 = _3925 == _3284;
    assign _3970 = _3922 & _3969;
    always @(posedge _402) begin
        if (_400)
            _3971 <= _4111;
        else
            if (_3970)
                _3971 <= _3915;
    end
    assign _3963 = _3925 == _3278;
    assign _3964 = _3922 & _3963;
    always @(posedge _402) begin
        if (_400)
            _3965 <= _4111;
        else
            if (_3964)
                _3965 <= _3915;
    end
    assign _3957 = _3925 == _3272;
    assign _3958 = _3922 & _3957;
    always @(posedge _402) begin
        if (_400)
            _3959 <= _4111;
        else
            if (_3958)
                _3959 <= _3915;
    end
    assign _3951 = _3925 == _3266;
    assign _3952 = _3922 & _3951;
    always @(posedge _402) begin
        if (_400)
            _3953 <= _4111;
        else
            if (_3952)
                _3953 <= _3915;
    end
    assign _3945 = _3925 == _3260;
    assign _3946 = _3922 & _3945;
    always @(posedge _402) begin
        if (_400)
            _3947 <= _4111;
        else
            if (_3946)
                _3947 <= _3915;
    end
    assign _3939 = _3925 == _3254;
    assign _3940 = _3922 & _3939;
    always @(posedge _402) begin
        if (_400)
            _3941 <= _4111;
        else
            if (_3940)
                _3941 <= _3915;
    end
    assign _3933 = _3925 == _2545;
    assign _3934 = _3922 & _3933;
    always @(posedge _402) begin
        if (_400)
            _3935 <= _4111;
        else
            if (_3934)
                _3935 <= _3915;
    end
    assign _4765 = _3925 + _2545;
    assign _4766 = _3922 ? _4765 : _3925;
    assign _267 = _4766;
    always @(posedge _402) begin
        if (_400)
            _3925 <= _2543;
        else
            _3925 <= _267;
    end
    assign _3927 = _3925 == _2543;
    assign _3928 = _3922 & _3927;
    assign _4773 = _1112 & _1194;
    assign _4774 = _4773 ? g_byte : _4771;
    assign _4772 = _4768 ? g_byte : _4771;
    assign _4775 = _1198 ? _4774 : _4772;
    assign _268 = _4775;
    always @(posedge _402) begin
        if (_400)
            _4771 <= _436;
        else
            _4771 <= _268;
    end
    assign _4897 = _1112 ? _4771 : g_byte;
    assign _4844 = _4843 ? f_eng_d : _4780;
    assign _4842 = _4777 ? f_eng_d : _4780;
    assign _4845 = _2195 ? _4844 : _4842;
    assign _269 = _4845;
    always @(posedge _402) begin
        if (_400)
            _4780 <= _436;
        else
            _4780 <= _269;
    end
    assign _4833 = f_rx_sr[0:0];
    assign _4835 = { _4833,
                     _2612 };
    assign _4831 = f_rx_sr[7:7];
    assign _4832 = { _2612,
                     _4831 };
    assign _4836 = f_rx_msb ? _4835 : _4832;
    assign _4826 = f_rx_sr[1:0];
    assign _4828 = { _4826,
                     _3908 };
    assign _4824 = f_rx_sr[7:6];
    assign _4825 = { _3908,
                     _4824 };
    assign _4829 = f_rx_msb ? _4828 : _4825;
    assign _4819 = f_rx_sr[2:0];
    assign _4821 = { _4819,
                     _2543 };
    assign _4817 = f_rx_sr[7:5];
    assign _4818 = { _2543,
                     _4817 };
    assign _4822 = f_rx_msb ? _4821 : _4818;
    assign _4812 = f_rx_sr[3:0];
    assign _4814 = { _4812,
                     _2555 };
    assign _4810 = f_rx_sr[7:4];
    assign _4811 = { _2555,
                     _4810 };
    assign _4815 = f_rx_msb ? _4814 : _4811;
    assign _4805 = f_rx_sr[4:0];
    assign _4807 = { _4805,
                     _673 };
    assign _4803 = f_rx_sr[7:3];
    assign _4804 = { _673,
                     _4803 };
    assign _4808 = f_rx_msb ? _4807 : _4804;
    assign _4798 = f_rx_sr[5:0];
    assign _4800 = { _4798,
                     _3436 };
    assign _4796 = f_rx_sr[7:2];
    assign _4797 = { _3436,
                     _4796 };
    assign _4801 = f_rx_msb ? _4800 : _4797;
    assign _4791 = f_rx_sr[6:0];
    assign _4793 = { _4791,
                     _2303 };
    assign _4789 = f_rx_sr[7:1];
    assign _4790 = { _2303,
                     _4789 };
    assign _4794 = f_rx_msb ? _4793 : _4790;
    assign _4849 = f_a_rx_op == _2617;
    assign _4851 = _4849 ? _2305 : f_rx_msb;
    assign _4847 = f_a_rx_op == _2616;
    assign _4853 = _4847 ? _2303 : _4851;
    assign _4854 = f_act_en ? _4853 : f_rx_msb;
    assign _270 = _4854;
    always @(posedge _402) begin
        if (_400)
            f_rx_msb <= _2303;
        else
            f_rx_msb <= _270;
    end
    assign _4787 = f_rx_msb ? f_rx_sr : f_rx_sr;
    assign _4782 = _2212 - f_rx_n;
    assign _4783 = _4782[2:0];
    always @* begin
        case (_4783)
        0:
            _4837 <= _4787;
        1:
            _4837 <= _4794;
        2:
            _4837 <= _4801;
        3:
            _4837 <= _4808;
        4:
            _4837 <= _4815;
        5:
            _4837 <= _4822;
        6:
            _4837 <= _4829;
        default:
            _4837 <= _4836;
        endcase
    end
    assign _4866 = f_rx_sr[6:0];
    assign _4867 = { _4866,
                     _4863 };
    assign _4864 = f_rx_sr[7:1];
    assign _4862 = _1261[7:7];
    assign _4861 = _1261[6:6];
    assign _4860 = _1261[5:5];
    assign _4859 = _1261[4:4];
    assign _4858 = _1261[3:3];
    assign _4857 = _1261[2:2];
    assign _4856 = _1261[1:1];
    assign _4855 = _1261[0:0];
    always @* begin
        case (_2174)
        0:
            _4863 <= _4855;
        1:
            _4863 <= _4856;
        2:
            _4863 <= _4857;
        3:
            _4863 <= _4858;
        4:
            _4863 <= _4859;
        5:
            _4863 <= _4860;
        6:
            _4863 <= _4861;
        default:
            _4863 <= _4862;
        endcase
    end
    assign _4865 = { _4863,
                     _4864 };
    always @* begin
        case (f_a_rx_op)
        0:
            _4868 <= f_rx_sr;
        1:
            _4868 <= _4865;
        2:
            _4868 <= _4867;
        default:
            _4868 <= f_rx_sr;
        endcase
    end
    assign _4869 = f_act_en ? _4868 : f_rx_sr;
    assign _271 = _4869;
    always @(posedge _402) begin
        if (_400)
            f_rx_sr <= _436;
        else
            f_rx_sr <= _271;
    end
    assign _4838 = f_partial ? _4837 : f_rx_sr;
    always @(posedge _402) begin
        if (_400)
            f_eng_d <= _436;
        else
            f_eng_d <= _4838;
    end
    assign _4843 = _1230 & f_eng_push;
    assign _4894 = _4843 ? _1230 : _2303;
    assign _4776 = ~ _1230;
    assign _4777 = _4776 & f_eng_push;
    assign _4892 = _4777 ? _2305 : _1230;
    assign _4887 = f_rx_n + _3160;
    assign _4884 = f_rx_n == _2212;
    assign _4885 = ~ _4884;
    assign _4888 = _4885 ? _4887 : f_rx_n;
    assign _4880 = f_rx_n + _3160;
    assign _4877 = f_rx_n == _2212;
    assign _4878 = ~ _4877;
    assign _4881 = _4878 ? _4880 : f_rx_n;
    assign _4873 = f_a_rx_op == _2532;
    assign _4875 = _4873 ? _2555 : f_rx_n;
    assign _4871 = f_a_rx_op == _2617;
    assign _4882 = _4871 ? _4881 : _4875;
    assign _4870 = f_a_rx_op == _2616;
    assign _4889 = _4870 ? _4888 : _4882;
    assign _4890 = f_act_en ? _4889 : f_rx_n;
    assign _272 = _4890;
    always @(posedge _402) begin
        if (_400)
            f_rx_n <= _2555;
        else
            f_rx_n <= _272;
    end
    assign _2182 = f_rx_n == _2555;
    assign _2183 = ~ _2182;
    assign _2173 = _1702[102:100];
    assign _2172 = _1696[102:100];
    assign _2171 = _1690[102:100];
    assign _2170 = _1257[102:100];
    always @* begin
        case (f_winner)
        0:
            _2174 <= _2170;
        1:
            _2174 <= _2171;
        2:
            _2174 <= _2172;
        default:
            _2174 <= _2173;
        endcase
    end
    assign _2175 = _2174[0:0];
    assign _2169 = ~ f_entry_now;
    assign f_partial = _2169 & _2175;
    assign _2177 = ~ f_partial;
    assign _2184 = _2177 | _2183;
    assign _2162 = _1702[97:96];
    assign _2161 = _1696[97:96];
    assign _2160 = _1690[97:96];
    assign _2159 = _1257[97:96];
    always @* begin
        case (f_winner)
        0:
            _2163 <= _2159;
        1:
            _2163 <= _2160;
        2:
            _2163 <= _2161;
        default:
            _2163 <= _2162;
        endcase
    end
    assign f_a_rx_op = f_entry_now ? _3436 : _2163;
    assign _2167 = f_a_rx_op == _2532;
    assign _2168 = f_act_en & _2167;
    assign _2185 = _2168 & _2184;
    always @(posedge _402) begin
        if (_400)
            f_eng_push <= _2303;
        else
            f_eng_push <= _2185;
    end
    assign _2194 = _1230 | f_eng_push;
    assign _2191 = _1112 | _1194;
    assign _2192 = ~ _2191;
    assign _2190 = ~ _1078;
    assign _2193 = _2190 & _2192;
    assign _2195 = _2193 & _2194;
    assign _4895 = _2195 ? _4894 : _4892;
    assign _273 = _4895;
    always @(posedge _402) begin
        if (_400)
            _1230 <= _2303;
        else
            _1230 <= _273;
    end
    assign _4896 = _1230 ? _4780 : f_eng_d;
    assign _4898 = _1198 ? _4897 : _4896;
    assign _4899 = _1078 ? g_byte_0 : _4898;
    assign _274 = _4899;
    assign _275 = _274;
    assign _3914 = { gnd,
                     _275 };
    assign _277 = host_tx_data;
    assign _279 = host_tx_mark;
    assign _3913 = { _279,
                     _277 };
    assign _3915 = _335 ? _3914 : _3913;
    always @(posedge _402) begin
        if (_400)
            _3929 <= _4111;
        else
            if (_3928)
                _3929 <= _3915;
    end
    assign _4905 = _3912 + _2545;
    assign _4902 = ~ f_tx_empty;
    assign _2296 = ~ _330;
    assign _2297 = _316 & _2296;
    assign _2298 = ~ _2297;
    assign _2299 = _2295 & _2298;
    assign _2280 = ~ _387;
    assign _2281 = _389 & _2280;
    assign _2282 = ~ _2281;
    assign _2283 = _2279 & _2282;
    assign _2300 = _2283 | _2299;
    assign _2265 = f_a_tx_op == _2617;
    assign _2260 = _1339[28:27];
    assign _2258 = _1702[95:94];
    assign _2257 = _1696[95:94];
    assign _2256 = _1690[95:94];
    assign _2255 = _1257[95:94];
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
    assign f_a_tx_op = f_entry_now ? _2260 : _2259;
    assign _2263 = f_a_tx_op == _2616;
    assign _2266 = _2263 | _2265;
    assign _4900 = f_act_en & _2266;
    assign _4901 = _4900 | _2300;
    assign _280 = _4901;
    assign _4903 = _280 & _4902;
    assign _4906 = _4903 ? _4905 : _3912;
    assign _281 = _4906;
    always @(posedge _402) begin
        if (_400)
            _3912 <= _2543;
        else
            _3912 <= _281;
    end
    always @* begin
        case (_3912)
        0:
            _4116 <= _3929;
        1:
            _4116 <= _3935;
        2:
            _4116 <= _3941;
        3:
            _4116 <= _3947;
        4:
            _4116 <= _3953;
        5:
            _4116 <= _3959;
        6:
            _4116 <= _3965;
        7:
            _4116 <= _3971;
        8:
            _4116 <= _3977;
        9:
            _4116 <= _3983;
        10:
            _4116 <= _3989;
        11:
            _4116 <= _3995;
        12:
            _4116 <= _4001;
        13:
            _4116 <= _4007;
        14:
            _4116 <= _4013;
        15:
            _4116 <= _4019;
        16:
            _4116 <= _4025;
        17:
            _4116 <= _4031;
        18:
            _4116 <= _4037;
        19:
            _4116 <= _4043;
        20:
            _4116 <= _4049;
        21:
            _4116 <= _4055;
        22:
            _4116 <= _4061;
        23:
            _4116 <= _4067;
        24:
            _4116 <= _4073;
        25:
            _4116 <= _4079;
        26:
            _4116 <= _4085;
        27:
            _4116 <= _4091;
        28:
            _4116 <= _4097;
        29:
            _4116 <= _4103;
        30:
            _4116 <= _4109;
        default:
            _4116 <= _4115;
        endcase
    end
    assign _4117 = _4116[7:0];
    assign _4540 = ~ _330;
    assign _4541 = _316 & _4540;
    assign _4542 = _4541 ? _266 : _4117;
    assign _282 = _4335;
    assign _2292 = ~ _282;
    assign _2290 = ~ _330;
    assign _2291 = _316 & _2290;
    assign _2293 = _2291 ? _2292 : f_tx_empty;
    assign _4544 = _2293 ? _1101 : _4542;
    assign _4913 = g_byte[7:1];
    assign _4914 = { _959,
                     _4913 };
    assign _4911 = g_byte[6:0];
    assign _4912 = { _4911,
                     _959 };
    assign _4915 = _285 ? _4914 : _4912;
    assign _4916 = _1137 ? _4915 : _4910;
    assign _4917 = _1128 ? _4916 : _4910;
    assign _4918 = _1113 ? _4917 : _4910;
    assign _4919 = _968 ? _4910 : _4918;
    assign _4907 = g_data_left ? _4545 : g_byte;
    assign _4908 = _941 ? g_byte : _4907;
    assign _4909 = _1173 ? _4908 : g_byte;
    assign _4910 = _1165 ? _4909 : g_byte;
    assign _4920 = _911 ? _4919 : _4910;
    assign _283 = _4920;
    always @(posedge _402) begin
        if (_400)
            g_byte <= _436;
        else
            g_byte <= _283;
    end
    assign _4545 = _2288 ? _4544 : g_byte;
    assign _4546 = _4545[0:0];
    assign _4554 = { _4546,
                     _4547,
                     _4548,
                     _4549,
                     _4550,
                     _4551,
                     _4552,
                     _4553 };
    assign _285 = host_lane1_lsb_first;
    assign _4555 = _285 ? _4545 : _4554;
    assign _4556 = _4555[0:0];
    assign _4928 = g_bitpos + _714;
    assign _4929 = _1137 ? _4928 : _4926;
    assign _4930 = _1128 ? _4929 : _4926;
    assign _4931 = _1113 ? _4930 : _4926;
    assign _4932 = _968 ? _4926 : _4931;
    assign _4922 = g_bitpos + _714;
    assign _4923 = g_data_left ? _4922 : g_bitpos;
    assign _4924 = _941 ? g_bitpos : _4923;
    assign _4925 = _1173 ? _4924 : g_bitpos;
    assign _4926 = _1165 ? _4925 : g_bitpos;
    assign _4933 = _911 ? _4932 : _4926;
    assign _4935 = _725 ? _673 : _4933;
    assign _286 = _4935;
    always @(posedge _402) begin
        if (_400)
            g_bitpos <= _673;
        else
            g_bitpos <= _286;
    end
    always @* begin
        case (g_bitpos)
        0:
            _4564 <= _4556;
        1:
            _4564 <= _4557;
        2:
            _4564 <= _4558;
        3:
            _4564 <= _4559;
        4:
            _4564 <= _4560;
        5:
            _4564 <= _4561;
        6:
            _4564 <= _4562;
        default:
            _4564 <= _4563;
        endcase
    end
    assign _288 = host_lane1_crc_inv;
    assign _290 = host_lane1_init;
    assign _4988 = g_crc[30:0];
    assign _4990 = { _4988,
                     _2303 };
    assign _4981 = g_crc[31:31];
    assign _4982 = _959 ^ _4981;
    assign _4984 = _4982 ? _299 : _2660;
    assign _4978 = g_crc[30:0];
    assign _4980 = { _4978,
                     _2303 };
    assign _4985 = _4980 ^ _4984;
    assign _292 = host_lane1_len_pos;
    assign _4974 = g_cnt[5:0];
    assign _4975 = _4974 < _292;
    assign _4976 = ~ _4975;
    assign _4969 = g_cnt[15:6];
    assign _4971 = _4969 == _2584;
    assign _4972 = ~ _4971;
    assign _294 = host_lane1_crc_resid;
    assign _4968 = ~ _294;
    assign _4973 = _4968 | _4972;
    assign _4977 = _4973 | _4976;
    assign _4986 = _4977 ? _4985 : _4967;
    assign _4987 = _1128 ? _4986 : _4967;
    assign _296 = host_lane1_crc_width;
    assign _4945 = g_left - _3798;
    assign _4946 = _3775 ? _4945 : _4943;
    assign _4947 = _1113 ? _4946 : _4943;
    assign _4948 = _968 ? _4943 : _4947;
    assign _4939 = g_left - _3798;
    assign _4940 = g_data_left ? g_left : _4939;
    assign _4941 = _941 ? g_left : _4940;
    assign _4942 = _1173 ? _4941 : g_left;
    assign _4943 = _1165 ? _4942 : g_left;
    assign _4949 = _911 ? _4948 : _4943;
    assign _4950 = _4937 ? _296 : _4949;
    assign _4952 = _725 ? _3908 : _4950;
    assign _297 = _4952;
    always @(posedge _402) begin
        if (_400)
            g_left <= _3908;
        else
            g_left <= _297;
    end
    assign _1171 = g_left == _3908;
    assign _1172 = ~ _1171;
    assign _3773 = ~ g_data_left;
    assign _3772 = _911 & _1113;
    assign _3774 = _3772 & _3773;
    assign _3775 = _3774 & _1172;
    assign _4991 = _3775 ? _4990 : _4987;
    assign _1113 = ~ _941;
    assign _4992 = _1113 ? _4991 : _4967;
    assign _4993 = _968 ? _4967 : _4992;
    assign _299 = host_lane1_poly;
    assign _4959 = g_crc[31:31];
    assign _4960 = _4566 ^ _4959;
    assign _4962 = _4960 ? _299 : _2660;
    assign _4956 = g_crc[30:0];
    assign _4958 = { _4956,
                     _2303 };
    assign _4963 = _4958 ^ _4962;
    assign _4953 = g_crc[30:0];
    assign _4955 = { _4953,
                     _2303 };
    assign _4964 = g_data_left ? _4963 : _4955;
    assign _4965 = _941 ? g_crc : _4964;
    assign _4966 = _1173 ? _4965 : g_crc;
    assign _4967 = _1165 ? _4966 : g_crc;
    assign _4994 = _911 ? _4993 : _4967;
    assign _4995 = _725 ? _290 : _4994;
    assign _4997 = _723 ? _2660 : _4995;
    assign _300 = _4997;
    always @(posedge _402) begin
        if (_400)
            g_crc <= _2660;
        else
            g_crc <= _300;
    end
    assign _3779 = g_crc[31:31];
    assign _3780 = _3779 ^ _288;
    assign _4565 = g_data_left ? _4564 : _3780;
    assign _4566 = _941 ? _965 : _4565;
    assign _4998 = _1173 ? _4566 : g_last;
    assign _4999 = _1165 ? _4998 : g_last;
    assign _5001 = _911 ? _5000 : _4999;
    assign _5003 = _725 ? _2305 : _5001;
    assign _301 = _5003;
    always @(posedge _402) begin
        if (_400)
            g_last <= vdd;
        else
            g_last <= _301;
    end
    assign _964 = ~ g_last;
    assign _961 = _308 == _2616;
    assign _965 = _961 ? _964 : gnd;
    assign _5005 = _324 == _2616;
    assign _5006 = _5005 ? _743 : g_prev;
    assign _5007 = _911 ? _5006 : g_prev;
    assign _5009 = _725 ? _2305 : _5007;
    assign _302 = _5009;
    always @(posedge _402) begin
        if (_400)
            g_prev <= vdd;
        else
            g_prev <= _302;
    end
    assign _958 = _743 == g_prev;
    assign _5010 = _840 ? _743 : _954;
    assign _5011 = _911 ? _954 : _5010;
    assign _303 = _5011;
    always @(posedge _402) begin
        if (_400)
            _954 <= _2303;
        else
            _954 <= _303;
    end
    assign _950 = ~ _840;
    assign _5013 = _840 ? _2305 : _948;
    assign _5015 = _911 ? _2303 : _5013;
    assign _5017 = _725 ? _2303 : _5015;
    assign _304 = _5017;
    always @(posedge _402) begin
        if (_400)
            _948 <= _2303;
        else
            _948 <= _304;
    end
    assign _944 = ~ _326;
    assign _945 = _754 & _944;
    assign _949 = _945 & _948;
    assign _951 = _949 & _950;
    assign _955 = _951 ? _954 : _743;
    assign _943 = _324 == _2616;
    assign _959 = _943 ? _958 : _955;
    assign _966 = _959 == _965;
    assign _967 = ~ _966;
    assign _968 = _941 & _967;
    assign _5028 = _968 ? _5023 : _5027;
    assign _5019 = g_cnt + _5624;
    assign _5020 = g_data_left ? _5019 : g_cnt;
    assign _5021 = _941 ? g_cnt : _5020;
    assign _5022 = _1173 ? _5021 : g_cnt;
    assign _5023 = _1165 ? _5022 : g_cnt;
    assign _5029 = _911 ? _5028 : _5023;
    assign _5031 = _725 ? _2133 : _5029;
    assign _305 = _5031;
    always @(posedge _402) begin
        if (_400)
            g_cnt <= _2133;
        else
            g_cnt <= _305;
    end
    assign g_data_left = g_cnt < _1126;
    assign _1166 = _941 | g_data_left;
    assign _1173 = _1166 | _1172;
    assign _5048 = _1173 ? _5047 : g_run;
    assign _5049 = _1165 ? _5048 : g_run;
    assign _5067 = _911 ? _5066 : _5049;
    assign _5069 = _725 ? _673 : _5067;
    assign _306 = _5069;
    always @(posedge _402) begin
        if (_400)
            g_run <= _673;
        else
            g_run <= _306;
    end
    assign _940 = g_run == _233;
    assign _308 = host_lane1_stuff;
    assign _935 = _308 == _3436;
    assign _936 = ~ _935;
    assign _941 = _936 & _940;
    assign _2284 = ~ _941;
    assign _2285 = _2284 & g_data_left;
    assign _2288 = _2285 & _2287;
    assign _907 = ~ _901;
    assign _908 = _904 & _907;
    always @(posedge _402) begin
        if (_400)
            _904 <= _2303;
        else
            _904 <= _901;
    end
    assign _905 = ~ _904;
    assign _897 = _472[7:7];
    assign _896 = _472[6:6];
    assign _895 = _472[5:5];
    assign _894 = _472[4:4];
    assign _893 = _472[3:3];
    assign _892 = _472[2:2];
    assign _891 = _472[1:1];
    assign _890 = _472[0:0];
    assign _310 = host_lane1_clk_pin;
    always @* begin
        case (_310)
        0:
            _898 <= _890;
        1:
            _898 <= _891;
        2:
            _898 <= _892;
        3:
            _898 <= _893;
        4:
            _898 <= _894;
        5:
            _898 <= _895;
        6:
            _898 <= _896;
        default:
            _898 <= _897;
        endcase
    end
    always @(posedge _402) begin
        if (_400)
            _901 <= _2303;
        else
            _901 <= _898;
    end
    assign _906 = _901 & _905;
    assign _312 = host_lane1_clk_edge;
    assign _909 = _312 ? _908 : _906;
    assign _1161 = g_ph == _2133;
    assign _865 = _840 & _864;
    assign _866 = _865 & g_hoff;
    assign _1158 = ~ _866;
    assign _1157 = ~ _860;
    assign _1159 = _1157 & _1158;
    assign _1162 = _1159 & _1161;
    assign _1163 = _757 ? vdd : _1162;
    assign _1164 = _326 ? _909 : _1163;
    assign _1155 = ~ _330;
    assign _1154 = _730 | _1153;
    assign _1156 = _1154 & _1155;
    assign _1165 = _1156 & _1164;
    assign _2289 = _1165 & _2288;
    assign _2295 = _2289 & _2294;
    assign _5070 = ~ _330;
    assign _5071 = _316 & _5070;
    assign _5072 = _5071 & _2295;
    assign _5076 = _5072 ? _2303 : _5074;
    assign _4707 = _384 == _2367;
    assign _5078 = _4707 ? _2303 : _5076;
    assign _4720 = _384 == _676;
    assign _4718 = _384 == _2366;
    assign _4721 = _4718 | _4720;
    assign _4722 = _4721 | _409;
    assign _5080 = _4722 ? _2303 : _5078;
    assign _313 = _5080;
    always @(posedge _402) begin
        if (_400)
            _4335 <= _2303;
        else
            _4335 <= _313;
    end
    assign _5082 = _4335 | _5081;
    assign _314 = _5082;
    assign _1150 = ~ _330;
    assign _316 = host_pkt1_en;
    assign _1151 = _316 & _1150;
    assign _1152 = _752 & _1151;
    assign _1153 = _1152 & _314;
    assign _4594 = _752 & _750;
    assign _4593 = _730 | _760;
    assign _4595 = _4593 | _4594;
    assign _4596 = _4595 | _1153;
    assign _4598 = _4596 & _4597;
    assign _5093 = _4598 ? _5092 : g_ph;
    assign _5095 = _725 ? _2133 : _5093;
    assign _317 = _5095;
    always @(posedge _402) begin
        if (_400)
            g_ph <= _2133;
        else
            g_ph <= _317;
    end
    assign _861 = g_ph < _846;
    assign _791 = _527[7:7];
    assign _790 = _527[6:6];
    assign _789 = _527[5:5];
    assign _788 = _527[4:4];
    assign _787 = _527[3:3];
    assign _786 = _527[2:2];
    assign _785 = _527[1:1];
    assign _784 = _527[0:0];
    always @* begin
        case (_322)
        0:
            _792 <= _784;
        1:
            _792 <= _785;
        2:
            _792 <= _786;
        3:
            _792 <= _787;
        4:
            _792 <= _788;
        5:
            _792 <= _789;
        6:
            _792 <= _790;
        default:
            _792 <= _791;
        endcase
    end
    always @(posedge _402) begin
        if (_400)
            _795 <= _2303;
        else
            _795 <= _792;
    end
    assign _796 = _795 == _743;
    assign _815 = ~ g_hoff;
    assign _816 = _815 & _796;
    assign _864 = _816 ? _863 : _861;
    assign _855 = _820[17:0];
    assign _853 = _820[18:18];
    assign _854 = ~ _853;
    assign _856 = { _854,
                    _855 };
    assign _851 = _848[17:0];
    assign _842 = _320[15:1];
    assign _843 = { _2303,
                    _842 };
    always @(posedge _402) begin
        if (_400)
            _846 <= _2133;
        else
            _846 <= _843;
    end
    assign _848 = { gnd,
                    _846,
                    _2616 };
    assign _849 = _848[18:18];
    assign _850 = ~ _849;
    assign _852 = { _850,
                    _851 };
    assign _857 = _852 < _856;
    assign _5096 = _857 | _864;
    assign _5097 = _840 & _5096;
    assign _5102 = _5097 ? _5101 : _5100;
    assign _5104 = _725 ? _2303 : _5102;
    assign _318 = _5104;
    always @(posedge _402) begin
        if (_400)
            g_hoff <= _2303;
        else
            g_hoff <= _318;
    end
    assign _798 = g_hoff & _797;
    assign _814 = _798 ? _813 : _812;
    assign _820 = { _814,
                    _819,
                    vdd };
    assign _821 = _820[18:18];
    assign _822 = ~ _821;
    assign _824 = { _822,
                    _823 };
    assign _779 = _776[17:0];
    assign _772 = { _673,
                    _320 };
    assign _320 = host_lane1_div_int;
    assign _765 = _320[15:1];
    assign _766 = { _2303,
                    _765 };
    assign _767 = { _673,
                    _766 };
    assign _768 = _767[16:0];
    assign _770 = { _768,
                    _3436 };
    assign _773 = _770 - _772;
    always @(posedge _402) begin
        if (_400)
            _776 <= _577;
        else
            _776 <= _773;
    end
    assign _777 = _776[18:18];
    assign _778 = ~ _777;
    assign _780 = { _778,
                    _779 };
    assign _825 = _780 < _824;
    assign _839 = _825 & _838;
    assign _760 = g_mode == _2532;
    assign _761 = _730 | _760;
    assign _758 = _750 & _754;
    assign _762 = _758 & _761;
    assign _840 = _762 & _839;
    assign _858 = _840 & _857;
    assign _860 = _858 & _859;
    assign _886 = _860 ? _885 : _884;
    assign _754 = _324 == _2617;
    assign _755 = ~ _754;
    assign _752 = g_mode == _2616;
    assign _756 = _752 | _755;
    assign _749 = ~ _326;
    always @(posedge _402) begin
        if (_400)
            _746 <= _2303;
        else
            _746 <= _743;
    end
    assign _739 = _472[7:7];
    assign _738 = _472[6:6];
    assign _737 = _472[5:5];
    assign _736 = _472[4:4];
    assign _735 = _472[3:3];
    assign _734 = _472[2:2];
    assign _733 = _472[1:1];
    assign _732 = _472[0:0];
    assign _322 = host_lane1_data_pin;
    always @* begin
        case (_322)
        0:
            _740 <= _732;
        1:
            _740 <= _733;
        2:
            _740 <= _734;
        3:
            _740 <= _735;
        4:
            _740 <= _736;
        5:
            _740 <= _737;
        6:
            _740 <= _738;
        default:
            _740 <= _739;
        endcase
    end
    always @(posedge _402) begin
        if (_400)
            _743 <= _2303;
        else
            _743 <= _740;
    end
    assign _747 = _743 ^ _746;
    assign _748 = _330 & _747;
    assign _750 = _748 & _749;
    assign _757 = _750 & _756;
    assign _889 = _757 ? _888 : _886;
    assign _910 = _326 ? _909 : _889;
    assign _324 = host_lane1_code;
    assign _918 = _324 == _2617;
    assign _919 = ~ _918;
    assign _326 = host_lane1_clk_pin_en;
    assign _915 = ~ _326;
    assign _328 = host_lane1_readback;
    assign _330 = host_lane1_dir;
    assign _912 = ~ _330;
    assign _913 = _730 & _912;
    assign _914 = _913 & _328;
    assign _916 = _914 & _915;
    assign _920 = _916 & _919;
    assign _921 = _920 & _910;
    assign _926 = _921 & _925;
    assign _5114 = _926 ? _3436 : _5112;
    assign _5166 = _911 ? _5165 : _5114;
    assign _1148 = _384 == _2366;
    assign _5168 = _1148 ? _3436 : _5166;
    assign _4937 = _384 == _2365;
    assign _5175 = _4937 ? _5174 : _5168;
    assign _725 = _384 == _2367;
    assign _5182 = _725 ? _5181 : _5175;
    assign _722 = _384 == _676;
    assign _723 = _722 | _409;
    assign _5184 = _723 ? _3436 : _5182;
    assign _331 = _5184;
    always @(posedge _402) begin
        if (_400)
            g_mode <= _3436;
        else
            g_mode <= _331;
    end
    assign _730 = g_mode == _2617;
    assign _731 = _730 & _330;
    assign _911 = _731 & _910;
    assign _1114 = _911 & _1113;
    assign _1128 = _1114 & g_data_left;
    assign _1137 = _1128 & _1136;
    assign g_rx_push = _1137 & _1142;
    always @(posedge _402) begin
        if (_400)
            _1146 <= _2303;
        else
            _1146 <= g_rx_push;
    end
    assign _1191 = _1146 | _1190;
    assign _1194 = _1191 & _1193;
    assign _4767 = ~ _1112;
    assign _4768 = _4767 & _1194;
    assign _5186 = _4768 ? _2305 : _1112;
    assign _5189 = _1198 ? _5188 : _5186;
    assign _332 = _5189;
    always @(posedge _402) begin
        if (_400)
            _1112 <= _2303;
        else
            _1112 <= _332;
    end
    assign _1197 = _1112 | _1194;
    assign _1196 = ~ _1078;
    assign _1198 = _1196 & _1197;
    assign _1076 = _389 & _387;
    assign _1077 = ~ _1076;
    assign _1070 = ~ g_rx_push_0;
    assign _1064 = g_bitpos_0 + _714;
    assign _1059 = ~ _686;
    assign g_tx_bit_0 = _1049 & _1057;
    assign _1060 = g_tx_bit_0 & _1059;
    assign _1061 = _1060 & g_data_left_0;
    assign _1062 = _1021 | _1061;
    assign _1065 = _1062 ? _1064 : g_bitpos_0;
    assign _1067 = _1065 == _673;
    assign _1068 = ~ _1067;
    assign _1033 = _1032 & _387;
    assign _1069 = _1033 & _1068;
    assign _1071 = _1069 & _1070;
    always @(posedge _402) begin
        if (_400)
            _1074 <= _2303;
        else
            _1074 <= _1071;
    end
    assign _1026 = g_bitpos_0 == _2365;
    assign g_rx_push_0 = _1021 & _1026;
    always @(posedge _402) begin
        if (_400)
            _1030 <= _2303;
        else
            _1030 <= g_rx_push_0;
    end
    assign _1075 = _1030 | _1074;
    assign _1078 = _1075 & _1077;
    assign _3896 = _1078 | _1198;
    assign _334 = host_rx_to_tx;
    assign _3897 = _334 & _3896;
    assign _335 = _3897;
    assign _3920 = _335 | _3919;
    assign _3922 = _3920 & _3921;
    assign _5190 = _3922 ^ _4903;
    assign _5196 = _5190 ? _5195 : _336;
    always @(posedge _402) begin
        if (_400)
            _5199 <= _3908;
        else
            _5199 <= _5196;
    end
    assign _336 = _5199;
    assign f_tx_empty = _336 == _3908;
    assign _2274 = ~ _387;
    assign _2275 = _389 & _2274;
    assign _2277 = _2275 ? _2276 : f_tx_empty;
    assign _4376 = _2277 ? _1101 : _4374;
    assign _5206 = g_byte_0[7:1];
    assign _5207 = { _704,
                     _5206 };
    assign _5204 = g_byte_0[6:0];
    assign _5205 = { _5204,
                     _704 };
    assign _5208 = _339 ? _5207 : _5205;
    assign _5209 = _1021 ? _5208 : _5203;
    assign _5210 = _1012 ? _5209 : _5203;
    assign _5211 = _997 ? _5210 : _5203;
    assign _5212 = _713 ? _5203 : _5211;
    assign _5200 = g_data_left_0 ? _4377 : g_byte_0;
    assign _5201 = _686 ? g_byte_0 : _5200;
    assign _5202 = _1057 ? _5201 : g_byte_0;
    assign _5203 = _1049 ? _5202 : g_byte_0;
    assign _5213 = _656 ? _5212 : _5203;
    assign _337 = _5213;
    always @(posedge _402) begin
        if (_400)
            g_byte_0 <= _436;
        else
            g_byte_0 <= _337;
    end
    assign _4377 = _2272 ? _4376 : g_byte_0;
    assign _4378 = _4377[0:0];
    assign _4386 = { _4378,
                     _4379,
                     _4380,
                     _4381,
                     _4382,
                     _4383,
                     _4384,
                     _4385 };
    assign _339 = host_lane0_lsb_first;
    assign _4387 = _339 ? _4377 : _4386;
    assign _4388 = _4387[0:0];
    assign _5221 = g_bitpos_0 + _714;
    assign _341 = host_lane0_skip;
    assign _1017 = g_cnt_0[5:0];
    assign _1018 = _1017 < _341;
    assign _1019 = ~ _1018;
    assign _1013 = g_cnt_0[15:6];
    assign _1015 = _1013 == _2584;
    assign _1016 = ~ _1015;
    assign _1020 = _1016 | _1019;
    assign _1021 = _1012 & _1020;
    assign _5222 = _1021 ? _5221 : _5219;
    assign _5223 = _1012 ? _5222 : _5219;
    assign _5224 = _997 ? _5223 : _5219;
    assign _5225 = _713 ? _5219 : _5224;
    assign _5215 = g_bitpos_0 + _714;
    assign _5216 = g_data_left_0 ? _5215 : g_bitpos_0;
    assign _5217 = _686 ? g_bitpos_0 : _5216;
    assign _5218 = _1057 ? _5217 : g_bitpos_0;
    assign _5219 = _1049 ? _5218 : g_bitpos_0;
    assign _5226 = _656 ? _5225 : _5219;
    assign _5228 = _463 ? _673 : _5226;
    assign _342 = _5228;
    always @(posedge _402) begin
        if (_400)
            g_bitpos_0 <= _673;
        else
            g_bitpos_0 <= _342;
    end
    always @* begin
        case (g_bitpos_0)
        0:
            _4396 <= _4388;
        1:
            _4396 <= _4389;
        2:
            _4396 <= _4390;
        3:
            _4396 <= _4391;
        4:
            _4396 <= _4392;
        5:
            _4396 <= _4393;
        6:
            _4396 <= _4394;
        default:
            _4396 <= _4395;
        endcase
    end
    assign _344 = host_lane0_crc_inv;
    assign _346 = host_lane0_init;
    assign _5281 = g_crc_0[30:0];
    assign _5283 = { _5281,
                     _2303 };
    assign _5274 = g_crc_0[31:31];
    assign _5275 = _704 ^ _5274;
    assign _5277 = _5275 ? _355 : _2660;
    assign _5271 = g_crc_0[30:0];
    assign _5273 = { _5271,
                     _2303 };
    assign _5278 = _5273 ^ _5277;
    assign _348 = host_lane0_len_pos;
    assign _5267 = g_cnt_0[5:0];
    assign _5268 = _5267 < _348;
    assign _5269 = ~ _5268;
    assign _5262 = g_cnt_0[15:6];
    assign _5264 = _5262 == _2584;
    assign _5265 = ~ _5264;
    assign _350 = host_lane0_crc_resid;
    assign _5261 = ~ _350;
    assign _5266 = _5261 | _5265;
    assign _5270 = _5266 | _5269;
    assign _5279 = _5270 ? _5278 : _5260;
    assign _998 = _656 & _997;
    assign _1012 = _998 & g_data_left_0;
    assign _5280 = _1012 ? _5279 : _5260;
    assign _352 = host_lane0_crc_width;
    assign _5238 = g_left_0 - _3798;
    assign _5239 = _3851 ? _5238 : _5236;
    assign _5240 = _997 ? _5239 : _5236;
    assign _5241 = _713 ? _5236 : _5240;
    assign _5232 = g_left_0 - _3798;
    assign _5233 = g_data_left_0 ? g_left_0 : _5232;
    assign _5234 = _686 ? g_left_0 : _5233;
    assign _5235 = _1057 ? _5234 : g_left_0;
    assign _5236 = _1049 ? _5235 : g_left_0;
    assign _5242 = _656 ? _5241 : _5236;
    assign _5243 = _5230 ? _352 : _5242;
    assign _5245 = _463 ? _3908 : _5243;
    assign _353 = _5245;
    always @(posedge _402) begin
        if (_400)
            g_left_0 <= _3908;
        else
            g_left_0 <= _353;
    end
    assign _1055 = g_left_0 == _3908;
    assign _1056 = ~ _1055;
    assign _3849 = ~ g_data_left_0;
    assign _3848 = _656 & _997;
    assign _3850 = _3848 & _3849;
    assign _3851 = _3850 & _1056;
    assign _5284 = _3851 ? _5283 : _5280;
    assign _997 = ~ _686;
    assign _5285 = _997 ? _5284 : _5260;
    assign _5286 = _713 ? _5260 : _5285;
    assign _355 = host_lane0_poly;
    assign _5252 = g_crc_0[31:31];
    assign _5253 = _4398 ^ _5252;
    assign _5255 = _5253 ? _355 : _2660;
    assign _5249 = g_crc_0[30:0];
    assign _5251 = { _5249,
                     _2303 };
    assign _5256 = _5251 ^ _5255;
    assign _5246 = g_crc_0[30:0];
    assign _5248 = { _5246,
                     _2303 };
    assign _5257 = g_data_left_0 ? _5256 : _5248;
    assign _5258 = _686 ? g_crc_0 : _5257;
    assign _5259 = _1057 ? _5258 : g_crc_0;
    assign _5260 = _1049 ? _5259 : g_crc_0;
    assign _5287 = _656 ? _5286 : _5260;
    assign _5288 = _463 ? _346 : _5287;
    assign _5290 = _461 ? _2660 : _5288;
    assign _356 = _5290;
    always @(posedge _402) begin
        if (_400)
            g_crc_0 <= _2660;
        else
            g_crc_0 <= _356;
    end
    assign _3855 = g_crc_0[31:31];
    assign _3856 = _3855 ^ _344;
    assign _4397 = g_data_left_0 ? _4396 : _3856;
    assign _4398 = _686 ? _710 : _4397;
    assign _5291 = _1057 ? _4398 : g_last_0;
    assign _5292 = _1049 ? _5291 : g_last_0;
    assign _5294 = _656 ? _5293 : _5292;
    assign _5296 = _463 ? _2305 : _5294;
    assign _357 = _5296;
    always @(posedge _402) begin
        if (_400)
            g_last_0 <= vdd;
        else
            g_last_0 <= _357;
    end
    assign _709 = ~ g_last_0;
    assign _706 = _364 == _2616;
    assign _710 = _706 ? _709 : gnd;
    assign _5298 = _378 == _2616;
    assign _5299 = _5298 ? _484 : g_prev_0;
    assign _5300 = _656 ? _5299 : g_prev_0;
    assign _5302 = _463 ? _2305 : _5300;
    assign _358 = _5302;
    always @(posedge _402) begin
        if (_400)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _358;
    end
    assign _703 = _484 == g_prev_0;
    assign _5303 = _585 ? _484 : _699;
    assign _5304 = _656 ? _699 : _5303;
    assign _359 = _5304;
    always @(posedge _402) begin
        if (_400)
            _699 <= _2303;
        else
            _699 <= _359;
    end
    assign _695 = ~ _585;
    assign _5306 = _585 ? _2305 : _693;
    assign _5308 = _656 ? _2303 : _5306;
    assign _5310 = _463 ? _2303 : _5308;
    assign _360 = _5310;
    always @(posedge _402) begin
        if (_400)
            _693 <= _2303;
        else
            _693 <= _360;
    end
    assign _689 = ~ _382;
    assign _690 = _495 & _689;
    assign _694 = _690 & _693;
    assign _696 = _694 & _695;
    assign _700 = _696 ? _699 : _484;
    assign _688 = _378 == _2616;
    assign _704 = _688 ? _703 : _700;
    assign _711 = _704 == _710;
    assign _712 = ~ _711;
    assign _713 = _686 & _712;
    assign _5321 = _713 ? _5316 : _5320;
    assign _5312 = g_cnt_0 + _5624;
    assign _5313 = g_data_left_0 ? _5312 : g_cnt_0;
    assign _5314 = _686 ? g_cnt_0 : _5313;
    assign _5315 = _1057 ? _5314 : g_cnt_0;
    assign _5316 = _1049 ? _5315 : g_cnt_0;
    assign _5322 = _656 ? _5321 : _5316;
    assign _5324 = _463 ? _2133 : _5322;
    assign _361 = _5324;
    always @(posedge _402) begin
        if (_400)
            g_cnt_0 <= _2133;
        else
            g_cnt_0 <= _361;
    end
    assign g_data_left_0 = g_cnt_0 < _1010;
    assign _1050 = _686 | g_data_left_0;
    assign _1057 = _1050 | _1056;
    assign _5341 = _1057 ? _5340 : g_run_0;
    assign _5342 = _1049 ? _5341 : g_run_0;
    assign _5360 = _656 ? _5359 : _5342;
    assign _5362 = _463 ? _673 : _5360;
    assign _362 = _5362;
    always @(posedge _402) begin
        if (_400)
            g_run_0 <= _673;
        else
            g_run_0 <= _362;
    end
    assign _685 = g_run_0 == _209;
    assign _364 = host_lane0_stuff;
    assign _680 = _364 == _3436;
    assign _681 = ~ _680;
    assign _686 = _681 & _685;
    assign _2268 = ~ _686;
    assign _2269 = _2268 & g_data_left_0;
    assign _2272 = _2269 & _2271;
    assign _652 = ~ _646;
    assign _653 = _649 & _652;
    always @(posedge _402) begin
        if (_400)
            _649 <= _2303;
        else
            _649 <= _646;
    end
    assign _650 = ~ _649;
    assign _642 = _472[7:7];
    assign _641 = _472[6:6];
    assign _640 = _472[5:5];
    assign _639 = _472[4:4];
    assign _638 = _472[3:3];
    assign _637 = _472[2:2];
    assign _636 = _472[1:1];
    assign _635 = _472[0:0];
    assign _366 = host_lane0_clk_pin;
    always @* begin
        case (_366)
        0:
            _643 <= _635;
        1:
            _643 <= _636;
        2:
            _643 <= _637;
        3:
            _643 <= _638;
        4:
            _643 <= _639;
        5:
            _643 <= _640;
        6:
            _643 <= _641;
        default:
            _643 <= _642;
        endcase
    end
    always @(posedge _402) begin
        if (_400)
            _646 <= _2303;
        else
            _646 <= _643;
    end
    assign _651 = _646 & _650;
    assign _368 = host_lane0_clk_edge;
    assign _654 = _368 ? _653 : _651;
    assign _1045 = g_ph_0 == _2133;
    assign _610 = _585 & _609;
    assign _611 = _610 & g_hoff_0;
    assign _1042 = ~ _611;
    assign _1041 = ~ _605;
    assign _1043 = _1041 & _1042;
    assign _1046 = _1043 & _1045;
    assign _1047 = _498 ? vdd : _1046;
    assign _1048 = _382 ? _654 : _1047;
    assign _1039 = ~ _387;
    assign _1038 = _468 | _1037;
    assign _1040 = _1038 & _1039;
    assign _1049 = _1040 & _1048;
    assign _2273 = _1049 & _2272;
    assign _2279 = _2273 & _2278;
    assign _5363 = ~ _387;
    assign _5364 = _389 & _5363;
    assign _5365 = _5364 & _2279;
    assign _5369 = _5365 ? _2303 : _5367;
    assign _5371 = _4525 ? _2303 : _5369;
    assign _5373 = _4523 ? _2303 : _5371;
    assign _369 = _5373;
    always @(posedge _402) begin
        if (_400)
            _4312 <= _2303;
        else
            _4312 <= _369;
    end
    assign _5375 = _4312 | _5374;
    assign _370 = _5375;
    assign _1034 = ~ _387;
    assign _1035 = _389 & _1034;
    assign _1036 = _493 & _1035;
    assign _1037 = _1036 & _370;
    assign _4426 = _493 & _491;
    assign _4425 = _468 | _501;
    assign _4427 = _4425 | _4426;
    assign _4428 = _4427 | _1037;
    assign _4430 = _4428 & _4429;
    assign _5386 = _4430 ? _5385 : g_ph_0;
    assign _5388 = _463 ? _2133 : _5386;
    assign _371 = _5388;
    always @(posedge _402) begin
        if (_400)
            g_ph_0 <= _2133;
        else
            g_ph_0 <= _371;
    end
    assign _606 = g_ph_0 < _591;
    assign _535 = _527[7:7];
    assign _534 = _527[6:6];
    assign _533 = _527[5:5];
    assign _532 = _527[4:4];
    assign _531 = _527[3:3];
    assign _530 = _527[2:2];
    assign _529 = _527[1:1];
    assign _373 = pins_hn;
    always @(posedge _402) begin
        if (_400)
            _527 <= _436;
        else
            _527 <= _373;
    end
    assign _528 = _527[0:0];
    always @* begin
        case (_380)
        0:
            _536 <= _528;
        1:
            _536 <= _529;
        2:
            _536 <= _530;
        3:
            _536 <= _531;
        4:
            _536 <= _532;
        5:
            _536 <= _533;
        6:
            _536 <= _534;
        default:
            _536 <= _535;
        endcase
    end
    always @(posedge _402) begin
        if (_400)
            _539 <= _2303;
        else
            _539 <= _536;
    end
    assign _540 = _539 == _484;
    assign _560 = ~ g_hoff_0;
    assign _561 = _560 & _540;
    assign _609 = _561 ? _608 : _606;
    assign _600 = _565[17:0];
    assign _598 = _565[18:18];
    assign _599 = ~ _598;
    assign _601 = { _599,
                    _600 };
    assign _596 = _593[17:0];
    assign _587 = _376[15:1];
    assign _588 = { _2303,
                    _587 };
    always @(posedge _402) begin
        if (_400)
            _591 <= _2133;
        else
            _591 <= _588;
    end
    assign gnd = 1'b0;
    assign _593 = { gnd,
                    _591,
                    _2616 };
    assign _594 = _593[18:18];
    assign _595 = ~ _594;
    assign _597 = { _595,
                    _596 };
    assign _602 = _597 < _601;
    assign _5389 = _602 | _609;
    assign _5390 = _585 & _5389;
    assign _5395 = _5390 ? _5394 : _5393;
    assign _5397 = _463 ? _2303 : _5395;
    assign _374 = _5397;
    always @(posedge _402) begin
        if (_400)
            g_hoff_0 <= _2303;
        else
            g_hoff_0 <= _374;
    end
    assign _542 = g_hoff_0 & _541;
    assign _559 = _542 ? _558 : _557;
    assign _565 = { _559,
                    _564,
                    vdd };
    assign _566 = _565[18:18];
    assign _567 = ~ _566;
    assign _569 = { _567,
                    _568 };
    assign _520 = _517[17:0];
    assign _513 = { _673,
                    _376 };
    assign _376 = host_lane0_div_int;
    assign _506 = _376[15:1];
    assign _507 = { _2303,
                    _506 };
    assign _508 = { _673,
                    _507 };
    assign _509 = _508[16:0];
    assign _511 = { _509,
                    _3436 };
    assign _514 = _511 - _513;
    always @(posedge _402) begin
        if (_400)
            _517 <= _577;
        else
            _517 <= _514;
    end
    assign _518 = _517[18:18];
    assign _519 = ~ _518;
    assign _521 = { _519,
                    _520 };
    assign _570 = _521 < _569;
    assign _584 = _570 & _583;
    assign _501 = g_mode_0 == _2532;
    assign _502 = _468 | _501;
    assign _499 = _491 & _495;
    assign _503 = _499 & _502;
    assign _585 = _503 & _584;
    assign _603 = _585 & _602;
    assign _605 = _603 & _604;
    assign _631 = _605 ? _630 : _629;
    assign _378 = host_lane0_code;
    assign _495 = _378 == _2617;
    assign _496 = ~ _495;
    assign _497 = _493 | _496;
    assign _490 = ~ _382;
    always @(posedge _402) begin
        if (_400)
            _487 <= _2303;
        else
            _487 <= _484;
    end
    assign _480 = _472[7:7];
    assign _479 = _472[6:6];
    assign _478 = _472[5:5];
    assign _477 = _472[4:4];
    assign _476 = _472[3:3];
    assign _475 = _472[2:2];
    assign _474 = _472[1:1];
    assign _473 = _472[0:0];
    assign _380 = host_lane0_data_pin;
    always @* begin
        case (_380)
        0:
            _481 <= _473;
        1:
            _481 <= _474;
        2:
            _481 <= _475;
        3:
            _481 <= _476;
        4:
            _481 <= _477;
        5:
            _481 <= _478;
        6:
            _481 <= _479;
        default:
            _481 <= _480;
        endcase
    end
    always @(posedge _402) begin
        if (_400)
            _484 <= _2303;
        else
            _484 <= _481;
    end
    assign _488 = _484 ^ _487;
    assign _489 = _387 & _488;
    assign _491 = _489 & _490;
    assign _498 = _491 & _497;
    assign _634 = _498 ? _633 : _631;
    assign _382 = host_lane0_clk_pin_en;
    assign _655 = _382 ? _654 : _634;
    assign _468 = g_mode_0 == _2617;
    assign _469 = _468 & _387;
    assign _656 = _469 & _655;
    assign _5459 = _656 ? _5458 : _5407;
    assign _1032 = _384 == _675;
    assign _5461 = _1032 ? _3436 : _5459;
    assign _5230 = _384 == _2371;
    assign _5468 = _5230 ? _5467 : _5461;
    assign _463 = _384 == _714;
    assign _5475 = _463 ? _5474 : _5468;
    assign _460 = _384 == _676;
    assign _461 = _460 | _409;
    assign _5477 = _461 ? _3436 : _5475;
    assign _383 = _5477;
    always @(posedge _402) begin
        if (_400)
            g_mode_0 <= _3436;
        else
            g_mode_0 <= _383;
    end
    assign _493 = g_mode_0 == _2616;
    assign _2316 = _493 | _468;
    assign _4525 = _384 == _714;
    assign _5483 = _4525 ? _2305 : _4307;
    assign _4521 = _384 == _676;
    assign _3486 = _1702[90:88];
    assign _3485 = _1696[90:88];
    assign _3484 = _1690[90:88];
    assign _3483 = _1257[90:88];
    always @* begin
        case (f_winner)
        0:
            _3487 <= _3483;
        1:
            _3487 <= _3484;
        2:
            _3487 <= _3485;
        default:
            _3487 <= _3486;
        endcase
    end
    assign _1702 = _1256[511:400];
    assign _3479 = _1702[87:87];
    assign _1696 = _1256[399:288];
    assign _3478 = _1696[87:87];
    assign _3477 = _1690[87:87];
    assign _3476 = _1257[87:87];
    always @* begin
        case (f_winner)
        0:
            _3480 <= _3476;
        1:
            _3480 <= _3477;
        2:
            _3480 <= _3478;
        default:
            _3480 <= _3479;
        endcase
    end
    assign _5478 = ~ _3480;
    assign _5479 = _2150 & _5478;
    assign _5481 = _5479 ? _3487 : _673;
    assign _384 = _5481;
    assign _4519 = _384 == _675;
    assign _4522 = _4519 | _4521;
    assign _4523 = _4522 | _409;
    assign _5485 = _4523 ? _2303 : _5483;
    assign _385 = _5485;
    always @(posedge _402) begin
        if (_400)
            _4307 <= _2303;
        else
            _4307 <= _385;
    end
    assign _387 = host_lane0_dir;
    assign _4303 = ~ _387;
    assign _389 = host_pkt0_en;
    assign _4304 = _389 & _4303;
    assign _4308 = _4304 & _4307;
    assign _4309 = _4308 & _2316;
    assign _4314 = _4309 & _4313;
    assign _4319 = _4314 & _4318;
    assign f_pkt_tx_req0 = _4319 & _2473;
    assign _4526 = f_pkt_tx_req0 | _4322;
    assign _4301 = ~ _2421;
    assign _2425 = f_fetch_rd | f_sweeping;
    assign _2429 = _2425 | f_store_we;
    assign _4300 = ~ _2429;
    assign _4302 = _4300 & _4301;
    assign f_pkt_g0 = _4302 & _4526;
    assign _5486 = f_pkt_g0 & _4322;
    assign _5488 = _5486 | _5487;
    assign _5490 = _5488 | _5489;
    assign _391 = host_spec_locs_we;
    assign f_spec_we = _391 & _2320;
    assign _5492 = f_spec_we ? _2303 : _5490;
    assign _392 = _5492;
    always @(posedge _402) begin
        if (_400)
            _2421 <= _2303;
        else
            _2421 <= _392;
    end
    assign f_rmw_go = _2421 & _2430;
    assign _4698 = f_rmw_go ? _4697 : _4696;
    assign _5493 = _4698[11:4];
    assign _2427 = ~ f_sweeping;
    assign _394 = host_rec_we;
    assign _2426 = _394 & _2320;
    assign f_store_we = _2426 & _2427;
    assign _5494 = f_store_we ? _186 : _5493;
    assign _5496 = f_sweeping ? _5495 : _5494;
    assign _2423 = f_beat < _676;
    assign f_fetch_rd = f_in_fetch & _2423;
    assign _5499 = f_fetch_rd ? _5498 : _5496;
    assign _5585 = _5584[_5499];
    always @(posedge _402) begin
        if (_5591)
            _5592 <= _5585;
    end
    assign _395 = _5592;
    assign _1301 = f_beat == _676;
    assign _1302 = f_in_fetch & _1301;
    assign _1303 = _1302 ? _395 : _1246;
    assign _1316 = { _1303,
                     _1307,
                     _1311,
                     _1315 };
    assign _1317 = _1316[175:64];
    assign _1321 = _1317[23:16];
    assign _1322 = _1321[7:7];
    assign _1361 = _1322 ? _1360 : _673;
    assign _1388 = _1361 < _1387;
    assign _1389 = _1388 ? _1387 : _1361;
    assign _1444 = _1389 < _1443;
    assign _1445 = _1444 ? _1443 : _1389;
    assign _1556 = _1445 < _1555;
    assign _1557 = _1556 ? _1555 : _1445;
    always @(posedge _402) begin
        if (_400)
            f_adjage0 <= _673;
        else
            f_adjage0 <= _1557;
    end
    always @* begin
        case (f_winner)
        0:
            _4173 <= f_adjage0;
        1:
            _4173 <= f_adjage1;
        2:
            _4173 <= f_adjage2;
        default:
            _4173 <= f_adjage3;
        endcase
    end
    assign _4175 = f_entry_now ? _673 : _4173;
    assign _5607 = { _2587,
                     _4175 };
    assign _5604 = _1292 + _5624;
    assign _5600 = _1292 == _2569;
    assign _5601 = ~ _5600;
    assign _1350 = 9'b111111111;
    assign _1351 = _1343 == _1350;
    assign _1348 = 6'b111111;
    assign _1347 = _1343[5:0];
    assign _1349 = _1347 == _1348;
    assign _5593 = 9'b000000001;
    assign _5594 = _1343 + _5593;
    assign _5596 = _2398 ? _4111 : _5594;
    assign _396 = _5596;
    always @(posedge _402) begin
        if (_400)
            _1343 <= _4111;
        else
            _1343 <= _396;
    end
    assign _1344 = _1343[2:0];
    assign _1346 = _1344 == _2365;
    assign _1340 = _1339[63:62];
    always @* begin
        case (_1340)
        0:
            f_tick <= vdd;
        1:
            f_tick <= _1346;
        2:
            f_tick <= _1349;
        default:
            f_tick <= _1351;
        endcase
    end
    assign _5602 = f_tick & _5601;
    assign _5605 = _5602 ? _5604 : _1292;
    assign _5597 = f_a_rst[1:1];
    assign _5598 = f_act_en & _5597;
    assign _5608 = _5598 ? _5607 : _5605;
    assign _5610 = _2398 ? _2133 : _5608;
    assign _397 = _5610;
    always @(posedge _402) begin
        if (_400)
            _1292 <= _2133;
        else
            _1292 <= _397;
    end
    assign _1734 = _1690[25:24];
    always @* begin
        case (_1734)
        0:
            _1735 <= f_clk0;
        1:
            _1735 <= _1292;
        2:
            _1735 <= _1295;
        default:
            _1735 <= _1295;
        endcase
    end
    assign _1737 = _1735 == _2569;
    assign _1805 = _1737 ? _1804 : _1801;
    always @(posedge _402) begin
        if (_400)
            _1277 <= _436;
        else
            _1277 <= _1261;
    end
    assign f_chg_now = _1261 ^ _1277;
    assign _5612 = _1233 == _2617;
    assign _5614 = _5612 ? _436 : f_changed;
    assign _5611 = _1233 == _2616;
    assign _5615 = _5611 ? f_changed_all : _5614;
    assign _5617 = _2398 ? _436 : _5615;
    assign _398 = _5617;
    always @(posedge _402) begin
        if (_400)
            f_changed <= _436;
        else
            f_changed <= _398;
    end
    assign f_changed_all = f_changed | f_chg_now;
    assign _1728 = f_changed_all & f_chgmask1;
    assign _1730 = _1728 == _436;
    assign _1731 = ~ _1730;
    assign f_chgmask1 = _1690[23:16];
    assign _1727 = f_chgmask1 == _436;
    assign _1732 = _1727 | _1731;
    assign _1721 = _1690[7:0];
    assign _1719 = _1690[15:8];
    assign vdd = 1'b1;
    assign _400 = clear;
    assign _402 = clock;
    assign _404 = pins_in;
    always @(posedge _402) begin
        if (_400)
            _472 <= _436;
        else
            _472 <= _404;
    end
    always @(posedge _402) begin
        if (_400)
            _1261 <= _436;
        else
            _1261 <= _472;
    end
    assign _1720 = _1261 ^ _1719;
    assign _1722 = _1720 & _1721;
    assign _1724 = _1722 == _436;
    assign _1690 = _1256[287:176];
    assign f_valid1 = _1690[111:111];
    assign _1725 = f_valid1 & _1724;
    assign _1733 = _1725 & _1732;
    assign _1806 = _1733 & _1805;
    assign _1816 = _1806 & _1815;
    assign _1855 = _1816 & _1854;
    assign _1856 = f_in_eval & _1855;
    assign _1860 = _1856 & _1859;
    assign f_fire1 = _1860 & _1717;
    assign _2156 = f_fire1 ? _2616 : _2154;
    assign f_winner = f_fire0 ? _3436 : _2156;
    always @* begin
        case (f_winner)
        0:
            _4160 <= _4156;
        1:
            _4160 <= _4157;
        2:
            _4160 <= _4158;
        default:
            _4160 <= _4159;
        endcase
    end
    assign f_a_rst = f_entry_now ? _4161 : _4160;
    assign _5618 = f_a_rst[0:0];
    assign _1240 = f_beat == _676;
    assign f_in_fetch = _1233 == _2616;
    assign f_entry_now = f_in_fetch & _1240;
    assign f_act_en = f_entry_now | _2150;
    assign _5619 = f_act_en & _5618;
    assign _5629 = _5619 ? _5628 : _5626;
    assign _5631 = _2398 ? _2133 : _5629;
    assign _405 = _5631;
    always @(posedge _402) begin
        if (_400)
            f_clk0 <= _2133;
        else
            f_clk0 <= _405;
    end
    assign _2512 = _1339[33:32];
    always @* begin
        case (_2512)
        0:
            _2513 <= f_clk0;
        1:
            _2513 <= _1292;
        2:
            _2513 <= _1295;
        default:
            _2513 <= _1295;
        endcase
    end
    assign _2511 = _1339[49:34];
    assign _2514 = _2511 < _2513;
    assign _1339 = _1256[63:0];
    assign _2509 = _1339[31:31];
    assign _2507 = ~ _2150;
    assign _2508 = f_in_eval & _2507;
    assign _2510 = _2508 & _2509;
    assign _2515 = _2510 & _2514;
    assign _2520 = _2515 & _2519;
    assign _2528 = _2520 | f_unexp_now;
    assign f_viol_now = _2528 | f_amb_now;
    assign _5637 = f_viol_now ? _5636 : f_beat;
    assign _5640 = _2150 ? _5639 : _5637;
    assign _5633 = _1233 == _2617;
    assign _5641 = _5633 ? _5640 : f_beat;
    assign _5632 = _1233 == _2616;
    assign _5644 = _5632 ? _5643 : _5641;
    assign _5646 = _2398 ? _673 : _5644;
    assign _406 = _5646;
    always @(posedge _402) begin
        if (_400)
            f_beat <= _673;
        else
            f_beat <= _406;
    end
    assign _5649 = f_beat == _676;
    assign _5650 = _5649 ? _395 : _1246;
    assign _5647 = _1233 == _2616;
    assign _5651 = _5647 ? _5650 : _1246;
    assign _407 = _5651;
    always @(posedge _402) begin
        if (_400)
            _1246 <= _1245;
        else
            _1246 <= _407;
    end
    assign _1256 = { _1246,
                     _1249,
                     _1252,
                     _1255 };
    assign _1257 = _1256[175:64];
    assign f_valid0 = _1257[111:111];
    assign _1268 = f_valid0 & _1267;
    assign _1285 = _1268 & _1284;
    assign _1582 = _1285 & _1581;
    assign _1628 = _1582 & _1627;
    assign _1675 = _1628 & _1674;
    assign f_in_eval = _1233 == _2617;
    assign _1676 = f_in_eval & _1675;
    assign _1685 = _1676 & _1684;
    assign f_fire0 = _1685 & _1717;
    assign _1862 = f_fire0 | f_fire1;
    assign _2006 = _1862 | f_fire2;
    assign _2150 = _2006 | f_fire3;
    assign _5670 = _2150 ? _5669 : _5667;
    assign _5655 = _1233 == _2532;
    assign _5657 = _5655 ? _3436 : _1233;
    assign _5653 = _1233 == _2617;
    assign _5671 = _5653 ? _5670 : _5657;
    assign _5652 = _1233 == _2616;
    assign _5674 = _5652 ? _5673 : _5671;
    assign _409 = host_stop;
    assign _5676 = _409 ? _3436 : _5674;
    assign _5678 = _2398 ? _2616 : _5676;
    assign _410 = _5678;
    always @(posedge _402) begin
        if (_400)
            _1233 <= _3436;
        else
            _1233 <= _410;
    end
    assign _2320 = _1233 == _3436;
    assign _412 = host_verify;
    assign _3593 = _412 & _2320;
    assign _3595 = _3593 & _3594;
    assign _5680 = _3595 ? _2305 : f_sweeping;
    assign _5690 = f_sweeping ? _5689 : _5680;
    assign _413 = _5690;
    always @(posedge _402) begin
        if (_400)
            f_sweeping <= _2303;
        else
            f_sweeping <= _413;
    end
    assign _5703 = f_sweeping ? _5702 : _5696;
    assign _414 = _5703;
    always @(posedge _402) begin
        if (_400)
            f_image_valid <= _2303;
        else
            f_image_valid <= _414;
    end
    assign _416 = host_start;
    assign _2397 = _416 & f_image_valid;
    assign _2398 = _2397 & _2343;
    assign _5727 = _2398 ? _436 : _5725;
    assign _417 = _5727;
    always @(posedge _402) begin
        if (_400)
            f_pout <= _436;
        else
            f_pout <= _417;
    end
    assign _3518 = f_pout[7:7];
    assign _419 = host_pin_src;
    assign _3514 = _419[23:21];
    always @* begin
        case (_3514)
        0:
            _3525 <= _3518;
        1:
            _3525 <= f_lane0_out;
        2:
            _3525 <= _3519;
        3:
            _3525 <= _3520;
        4:
            _3525 <= _3522;
        5:
            _3525 <= f_lane1_out;
        6:
            _3525 <= _3523;
        default:
            _3525 <= _3524;
        endcase
    end
    assign _3589 = { _3525,
                     _3534,
                     _3543,
                     _3552,
                     _3561,
                     _3570,
                     _3579,
                     _3588 };
    assign _5729 = _3589 & _5728;
    assign pins_out = _5729;
    assign pins_oe = _3592;
    assign st_running = _3449;
    assign st_in_entry = f_in_fetch;
    assign st_cur_loc = _2234;
    assign st_accepting = _3448;
    assign st_taken = _3446;
    assign st_taken_edge = _3443;
    assign st_viol = _3440;
    assign st_viol_kind = _3437;
    assign st_timestamp = ts_reg;
    assign st_tx_full = _1082;
    assign st_tx_empty = f_tx_empty;
    assign st_rx_data = _3432;
    assign st_rx_empty = _3223;
    assign st_vlog_data = _3221;
    assign st_vlog_empty = _2556;
    assign st_cov_rdata = _2668;
    assign st_irq = _2560;
    assign st_halted_viol = _2493;
    assign st_rx_overflow = _2486;
    assign st_vlog_overflow = _2408;
    assign st_cov_overrun = _2401;
    assign st_host_err = _2384;
    assign st_host_err_cause = _2389;
    assign st_lane_active = _2317;
    assign st_image_valid = f_image_valid;
    assign st_verify_busy = f_sweeping;
    assign st_tx_collision = _2304;
    assign st_drops = _2254;
    assign st_lane_status = _996;
    assign st_pkt_busy = _196;
    assign st_pkt_rdata = _437;
    assign st_pkt_cnt = _431;
    assign st_spec_locs = _424;

endmodule
