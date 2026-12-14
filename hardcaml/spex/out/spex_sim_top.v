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
    host_crc_cfg,
    host_lane1_sync_mask,
    host_lane1_sync,
    host_lane0_sync_mask,
    host_lane0_sync,
    host_match_addr,
    host_rx_pop,
    host_cnt_b,
    host_cnt_a,
    host_cnt_updown,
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
    host_rx_group,
    host_rx_commit,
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
    host_keep_chg,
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
    st_cnt,
    st_crc,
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
    input [2:0] host_crc_cfg;
    input [15:0] host_lane1_sync_mask;
    input [15:0] host_lane1_sync;
    input [15:0] host_lane0_sync_mask;
    input [15:0] host_lane0_sync;
    input [6:0] host_match_addr;
    input host_rx_pop;
    input [7:0] host_cnt_b;
    input [7:0] host_cnt_a;
    input host_cnt_updown;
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
    input [4:0] host_rx_group;
    input host_rx_commit;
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
    input host_keep_chg;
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
    output [7:0] st_cnt;
    output [15:0] st_crc;
    output [6:0] st_spec_locs;

    wire [23:0] _461;
    wire [7:0] _466;
    wire [7:0] _488;
    wire [7:0] _5;
    reg [7:0] _467;
    wire [2:0] _699;
    wire [2:0] _740;
    wire [2:0] _741;
    wire [2:0] _702;
    wire [2:0] _701;
    wire [2:0] _703;
    wire [2:0] _704;
    wire [2:0] _742;
    wire [2:0] _744;
    wire [2:0] _746;
    wire [2:0] _8;
    reg [2:0] _700;
    wire [7:0] _1017;
    wire [2:0] _992;
    wire [2:0] _954;
    wire [2:0] _955;
    wire [2:0] _993;
    wire [2:0] _995;
    wire [2:0] _997;
    wire [2:0] _9;
    reg [2:0] _951;
    wire [7:0] _1007;
    wire [15:0] _1018;
    wire [7:0] _1127;
    wire [7:0] _1128;
    wire [7:0] _1123;
    wire _1124;
    wire _1125;
    wire _1116;
    wire _1113;
    wire _1114;
    wire _1110;
    wire _1107;
    wire _1108;
    wire _1109;
    wire _1111;
    wire _1115;
    wire _1117;
    wire _1106;
    wire _1118;
    wire _1119;
    wire _1126;
    wire [7:0] _1129;
    wire [7:0] _1131;
    wire [7:0] _11;
    reg [7:0] _1122;
    wire [7:0] _1246;
    wire _1242;
    wire _1243;
    wire _1234;
    wire _1231;
    wire _1232;
    wire _1228;
    wire _1225;
    wire _1226;
    wire _1227;
    wire _1229;
    wire _1233;
    wire _1235;
    wire _1105;
    wire _1223;
    wire _1224;
    wire _1236;
    wire _1237;
    wire _1244;
    wire [7:0] _1247;
    wire [7:0] _1249;
    wire [7:0] _12;
    reg [7:0] _1240;
    wire [7:0] _2278;
    wire _2274;
    wire _2275;
    wire _2268;
    wire _2269;
    wire _2276;
    wire [7:0] _2279;
    wire [7:0] _2281;
    wire [7:0] _13;
    reg [7:0] _2272;
    wire [7:0] _2293;
    wire _2289;
    wire _2290;
    wire _2291;
    wire [7:0] _2294;
    wire [7:0] _2296;
    wire [7:0] _14;
    reg [7:0] _2287;
    wire [7:0] _2320;
    wire _2316;
    wire _2317;
    wire _2318;
    wire [7:0] _2321;
    wire _16;
    wire [7:0] _2323;
    wire [7:0] _17;
    reg [7:0] _2314;
    wire [39:0] _2324;
    wire _2373;
    wire _2375;
    wire _2337;
    wire _2371;
    wire _2376;
    wire _2378;
    wire _19;
    reg _2374;
    wire [1:0] _2387;
    wire [2:0] _2460;
    wire [2:0] _2462;
    wire [2:0] _24;
    reg [2:0] _2459;
    wire _2455;
    wire [2:0] _2445;
    wire [2:0] _2441;
    wire [2:0] _2442;
    wire [2:0] _2446;
    wire [2:0] _2437;
    wire [2:0] _2436;
    wire [2:0] _2438;
    wire [2:0] _2435;
    wire [2:0] _2439;
    wire [2:0] _2447;
    wire _2423;
    wire _2419;
    wire _2420;
    wire _2421;
    wire _2422;
    wire _2424;
    wire _2432;
    wire _2414;
    wire _2415;
    wire _2416;
    wire _2406;
    wire _2407;
    wire [1:0] _27;
    wire _2404;
    wire _2405;
    wire _2408;
    wire _2417;
    wire _2400;
    wire _2396;
    wire _2401;
    wire _2394;
    wire _29;
    wire _2393;
    wire _2395;
    wire _2402;
    wire _2391;
    wire _2388;
    wire _2392;
    wire _2403;
    wire _2418;
    wire _2433;
    wire [2:0] _2448;
    wire _2450;
    wire _2451;
    wire _2456;
    wire _2464;
    wire _31;
    wire _2466;
    wire _32;
    reg _2454;
    wire _2309;
    wire _2310;
    wire _2301;
    wire _2311;
    wire _2473;
    wire _2475;
    wire _34;
    reg _2471;
    wire _2284;
    wire _2480;
    wire _2482;
    wire _36;
    reg _2478;
    wire _2521;
    wire f_pkt_drop1;
    wire _38;
    wire _2545;
    wire f_pkt_drop0;
    wire _39;
    wire _2552;
    wire _2550;
    wire _2266;
    wire _2259;
    wire _2267;
    wire _1221;
    wire _1217;
    wire _1222;
    wire _2547;
    wire _40;
    wire _2548;
    wire _2549;
    wire _2551;
    wire _2553;
    wire _2558;
    wire _2560;
    wire _41;
    reg _2556;
    wire _2564;
    wire _2565;
    wire _2570;
    wire _45;
    wire _2572;
    wire _2574;
    wire _46;
    reg _2568;
    wire _2603;
    wire _2605;
    wire _2601;
    wire _2607;
    wire _2608;
    wire _2609;
    wire _2576;
    wire _2610;
    wire _2612;
    wire _47;
    reg _2563;
    wire _2627;
    wire [4:0] _49;
    wire [5:0] _2620;
    wire _2621;
    wire _2622;
    wire _51;
    wire _2623;
    wire [4:0] _2615;
    wire [4:0] _2613;
    wire [4:0] _53;
    wire _2614;
    wire [4:0] _2616;
    wire [5:0] _2617;
    wire _2618;
    wire _2619;
    wire _2624;
    wire _2628;
    wire _2629;
    wire _2630;
    wire _2732;
    wire _2731;
    wire _2733;
    wire [31:0] _2730;
    wire _2724;
    wire _2722;
    wire _2720;
    wire _56;
    wire _2719;
    wire _2721;
    wire _2723;
    wire f_host_cov_we;
    wire _2726;
    wire [11:0] _2713;
    wire _2710;
    wire _2711;
    wire [11:0] _2712;
    wire _2714;
    wire [11:0] _2715;
    wire [11:0] _2716;
    wire [11:0] _2702;
    wire [11:0] _2663;
    wire [11:0] _2660;
    wire [12:0] _2657;
    wire [9:0] _2654;
    wire [12:0] _2655;
    wire [12:0] _2656;
    reg [2:0] _2631;
    wire [2:0] _57;
    reg [2:0] _2651;
    wire [12:0] _2652;
    wire [12:0] _2637;
    wire [12:0] _2636;
    wire [15:0] _2632;
    wire _2635;
    wire [12:0] _2638;
    wire [12:0] _58;
    reg [12:0] _2647;
    wire _2653;
    wire [12:0] _2658;
    wire [12:0] _2644;
    wire _2659;
    wire [11:0] _2662;
    wire [15:0] _2639;
    wire _2640;
    wire _59;
    reg _2643;
    wire [11:0] _2664;
    wire [11:0] _60;
    reg [11:0] _2703;
    wire [11:0] _2667;
    reg [1:0] _2633;
    reg [15:0] _2634;
    wire [15:0] _2665;
    wire _2666;
    wire [11:0] _2669;
    wire [11:0] _61;
    reg [11:0] _2700;
    wire _2704;
    wire _2705;
    wire [11:0] _2706;
    wire [11:0] _2697;
    wire _2707;
    wire [11:0] _2708;
    wire _2696;
    wire [11:0] _2709;
    wire [7:0] _2692;
    wire [1:0] _2687;
    wire [1:0] _2686;
    wire _2671;
    wire _2670;
    wire _2672;
    wire _62;
    reg _2685;
    wire [1:0] _2688;
    wire [6:0] _2682;
    wire [8:0] _2689;
    wire [7:0] _2680;
    wire [8:0] _2681;
    wire [8:0] _2690;
    wire _2691;
    wire [7:0] _2694;
    wire [31:0] _2717;
    wire [31:0] _64;
    wire [31:0] _2718;
    reg [31:0] _2727[0:255];
    wire [7:0] _65;
    reg [7:0] _2678;
    wire [7:0] _2305;
    wire [7:0] _66;
    reg [7:0] _2308;
    wire [7:0] _68;
    wire [7:0] _2675;
    wire _2673;
    wire _70;
    wire _2297;
    wire _2674;
    wire _71;
    reg _2300;
    wire _72;
    reg _2399;
    wire [7:0] _2679;
    wire [31:0] _2728;
    reg [31:0] _2734;
    wire [31:0] _73;
    wire _2735;
    wire _2736;
    wire [31:0] _2738;
    wire _3286;
    wire _3287;
    wire [47:0] _3284;
    reg [47:0] _3288;
    wire _3280;
    wire _3281;
    reg [47:0] _3282;
    wire _3274;
    wire _3275;
    reg [47:0] _3276;
    wire _3268;
    wire _3269;
    reg [47:0] _3270;
    wire _3262;
    wire _3263;
    reg [47:0] _3264;
    wire _3256;
    wire _3257;
    reg [47:0] _3258;
    wire _3250;
    wire _3251;
    reg [47:0] _3252;
    wire [2:0] _2745;
    wire [2:0] _2746;
    wire [2:0] _76;
    reg [2:0] _2743;
    wire _3244;
    wire _3245;
    wire [2:0] _3214;
    wire [28:0] _2754;
    wire [28:0] _2756;
    wire [28:0] _2757;
    wire [2:0] _2750;
    wire _2752;
    wire [28:0] _2758;
    wire [28:0] _77;
    reg [28:0] ts_hi_m1_n;
    wire [28:0] ts_hi_m1;
    wire [28:0] _3211;
    wire [2:0] _2776;
    wire _2772;
    wire _2773;
    wire _2770;
    wire _2774;
    wire [2:0] _2777;
    wire _2767;
    wire _2768;
    wire _2765;
    wire _2764;
    wire _2766;
    wire _2769;
    wire [2:0] _2779;
    wire _2760;
    wire [2:0] _2780;
    wire [2:0] _78;
    reg [2:0] _2763;
    wire _3202;
    wire [2:0] _3204;
    wire [2:0] _2797;
    wire _2793;
    wire _2794;
    wire _2791;
    wire _2795;
    wire [2:0] _2798;
    wire _2788;
    wire _2789;
    wire _2786;
    wire _2785;
    wire _2787;
    wire _2790;
    wire [2:0] _2800;
    wire _2781;
    wire [2:0] _2801;
    wire [2:0] _79;
    reg [2:0] _2784;
    wire _3199;
    wire [2:0] _3201;
    wire [2:0] _3205;
    wire [2:0] _2818;
    wire _2814;
    wire _2815;
    wire _2812;
    wire _2816;
    wire [2:0] _2819;
    wire _2809;
    wire _2810;
    wire _2807;
    wire _2806;
    wire _2808;
    wire _2811;
    wire [2:0] _2821;
    wire _2802;
    wire [2:0] _2822;
    wire [2:0] _80;
    reg [2:0] _2805;
    wire _3195;
    wire [2:0] _3197;
    wire [2:0] _2839;
    wire _2835;
    wire _2836;
    wire _2833;
    wire _2837;
    wire [2:0] _2840;
    wire _2830;
    wire _2831;
    wire _2828;
    wire _2827;
    wire _2829;
    wire _2832;
    wire [2:0] _2842;
    wire _2823;
    wire [2:0] _2843;
    wire [2:0] _81;
    reg [2:0] _2826;
    wire _3192;
    wire [2:0] _3194;
    wire [2:0] _3198;
    wire [2:0] _3206;
    wire [2:0] _2860;
    wire _2856;
    wire _2857;
    wire _2854;
    wire _2858;
    wire [2:0] _2861;
    wire _2851;
    wire _2852;
    wire _2849;
    wire _2848;
    wire _2850;
    wire _2853;
    wire [2:0] _2863;
    wire _2844;
    wire [2:0] _2864;
    wire [2:0] _82;
    reg [2:0] _2847;
    wire _3187;
    wire [2:0] _3189;
    wire [2:0] _2881;
    wire _2877;
    wire _2878;
    wire _2875;
    wire _2879;
    wire [2:0] _2882;
    wire _2872;
    wire _2873;
    wire _2870;
    wire _2869;
    wire _2871;
    wire _2874;
    wire [2:0] _2884;
    wire _2865;
    wire [2:0] _2885;
    wire [2:0] _83;
    reg [2:0] _2868;
    wire _3184;
    wire [2:0] _3186;
    wire [2:0] _3190;
    wire [2:0] _2902;
    wire _2898;
    wire _2899;
    wire _2896;
    wire _2900;
    wire [2:0] _2903;
    wire _2893;
    wire _2894;
    wire _2891;
    wire _2890;
    wire _2892;
    wire _2895;
    wire [2:0] _2905;
    wire _2886;
    wire [2:0] _2906;
    wire [2:0] _84;
    reg [2:0] _2889;
    wire _3180;
    wire [2:0] _3182;
    wire [2:0] _2923;
    wire _2919;
    wire _2920;
    wire _2917;
    wire _2921;
    wire [2:0] _2924;
    wire _2914;
    wire _2915;
    wire _2912;
    wire _2911;
    wire _2913;
    wire _2916;
    wire [2:0] _2926;
    wire _2907;
    wire [2:0] _2927;
    wire [2:0] _85;
    reg [2:0] _2910;
    wire _3177;
    wire [2:0] _3179;
    wire [2:0] _3183;
    wire [2:0] _3191;
    wire [2:0] _3207;
    wire _3172;
    wire _3171;
    wire _3173;
    wire _3169;
    wire _3168;
    wire _3170;
    wire _3174;
    wire _3165;
    wire _3164;
    wire _3166;
    wire _3162;
    wire _3161;
    wire _3163;
    wire _3167;
    wire _3175;
    wire [2:0] _3208;
    wire [2:0] _2945;
    wire _2941;
    wire _2942;
    wire _2939;
    wire _2943;
    wire [2:0] _2946;
    wire _2936;
    wire _2937;
    wire _2935;
    wire _2938;
    wire [2:0] _2948;
    wire _2929;
    wire [2:0] _2934;
    wire _2928;
    wire [2:0] _2949;
    wire [2:0] _86;
    reg [2:0] _2932;
    wire _3150;
    wire _3149;
    wire _3151;
    wire [2:0] _3153;
    wire [2:0] _2967;
    wire _2963;
    wire _2964;
    wire _2961;
    wire _2965;
    wire [2:0] _2968;
    wire _2958;
    wire _2959;
    wire _2957;
    wire _2960;
    wire [2:0] _2970;
    wire _2951;
    wire [2:0] _2956;
    wire _2950;
    wire [2:0] _2971;
    wire [2:0] _87;
    reg [2:0] _2954;
    wire _3145;
    wire _3144;
    wire _3146;
    wire [2:0] _3148;
    wire _3154;
    wire [2:0] _3155;
    wire [2:0] _2989;
    wire _2985;
    wire _2986;
    wire _2983;
    wire _2987;
    wire [2:0] _2990;
    wire _2980;
    wire _2981;
    wire _2979;
    wire _2982;
    wire [2:0] _2992;
    wire _2973;
    wire [2:0] _2978;
    wire _2972;
    wire [2:0] _2993;
    wire [2:0] _88;
    reg [2:0] _2976;
    wire _3138;
    wire _3137;
    wire _3139;
    wire [2:0] _3141;
    wire [2:0] _3011;
    wire _3007;
    wire _3008;
    wire _3005;
    wire _3009;
    wire [2:0] _3012;
    wire _3002;
    wire _3003;
    wire _3001;
    wire _3004;
    wire [2:0] _3014;
    wire _2995;
    wire [2:0] _3000;
    wire _2994;
    wire [2:0] _3015;
    wire [2:0] _89;
    reg [2:0] _2998;
    wire _3133;
    wire _3132;
    wire _3134;
    wire [2:0] _3136;
    wire _3142;
    wire [2:0] _3143;
    wire _3156;
    wire [2:0] _3157;
    wire [2:0] _3033;
    wire _3029;
    wire _3030;
    wire _3027;
    wire _3031;
    wire [2:0] _3034;
    wire _3024;
    wire _3025;
    wire _3023;
    wire _3026;
    wire [2:0] _3036;
    wire _3017;
    wire [2:0] _3022;
    wire _3016;
    wire [2:0] _3037;
    wire [2:0] _90;
    reg [2:0] _3020;
    wire _3124;
    wire _3123;
    wire _3125;
    wire [2:0] _3127;
    wire [2:0] _3055;
    wire _3051;
    wire _3052;
    wire _3049;
    wire _3053;
    wire [2:0] _3056;
    wire _3046;
    wire _3047;
    wire _3045;
    wire _3048;
    wire [2:0] _3058;
    wire _3039;
    wire [2:0] _3044;
    wire _3038;
    wire [2:0] _3059;
    wire [2:0] _91;
    reg [2:0] _3042;
    wire _3119;
    wire _3118;
    wire _3120;
    wire [2:0] _3122;
    wire _3128;
    wire [2:0] _3129;
    wire [2:0] _3077;
    wire _3073;
    wire _3074;
    wire _3071;
    wire _3075;
    wire [2:0] _3078;
    wire _3068;
    wire _3069;
    wire _3067;
    wire _3070;
    wire [2:0] _3080;
    wire _3061;
    wire [2:0] _3066;
    wire _3060;
    wire [2:0] _3081;
    wire [2:0] _92;
    reg [2:0] _3064;
    wire _3112;
    wire _3111;
    wire _3113;
    wire [2:0] _3115;
    wire [2:0] _3099;
    wire _3095;
    wire _3096;
    wire _3093;
    wire _3097;
    wire [2:0] _3100;
    wire _3090;
    wire _3091;
    wire _3089;
    wire _3092;
    wire [2:0] _3102;
    wire _3083;
    wire [2:0] _3088;
    wire _3082;
    wire [2:0] _3103;
    wire [2:0] _93;
    reg [2:0] _3086;
    wire _3107;
    wire _3106;
    wire _3108;
    wire [2:0] _3110;
    wire _3116;
    wire [2:0] _3117;
    wire _3130;
    wire [2:0] _3131;
    wire _3158;
    wire [2:0] _3159;
    wire [2:0] _3160;
    wire [2:0] _3209;
    wire [2:0] _3104;
    wire _3210;
    wire [28:0] _3213;
    wire [31:0] _3215;
    wire [47:0] _3219;
    reg [47:0] _3222;
    wire [47:0] _94;
    reg [47:0] _3246;
    wire [2:0] _3239;
    wire [3:0] _2625;
    wire [3:0] _3228;
    wire [3:0] _3229;
    wire [3:0] _3227;
    wire [3:0] _3230;
    wire [3:0] _2282;
    wire _2283;
    wire _2739;
    wire _2740;
    wire _3225;
    wire [3:0] _3231;
    reg [3:0] _3234;
    wire [3:0] _95;
    wire _2626;
    wire _3223;
    wire _97;
    wire _3224;
    wire [2:0] _3240;
    wire [2:0] _98;
    reg [2:0] _3237;
    reg [47:0] _3289;
    wire [4:0] _3501;
    wire _3502;
    wire _3503;
    reg [7:0] _3504;
    wire [4:0] _3495;
    wire _3496;
    wire _3497;
    reg [7:0] _3498;
    wire [4:0] _3489;
    wire _3490;
    wire _3491;
    reg [7:0] _3492;
    wire [4:0] _3483;
    wire _3484;
    wire _3485;
    reg [7:0] _3486;
    wire [4:0] _3477;
    wire _3478;
    wire _3479;
    reg [7:0] _3480;
    wire [4:0] _3471;
    wire _3472;
    wire _3473;
    reg [7:0] _3474;
    wire [4:0] _3465;
    wire _3466;
    wire _3467;
    reg [7:0] _3468;
    wire [4:0] _3459;
    wire _3460;
    wire _3461;
    reg [7:0] _3462;
    wire [4:0] _3453;
    wire _3454;
    wire _3455;
    reg [7:0] _3456;
    wire [4:0] _3447;
    wire _3448;
    wire _3449;
    reg [7:0] _3450;
    wire [4:0] _3441;
    wire _3442;
    wire _3443;
    reg [7:0] _3444;
    wire [4:0] _3435;
    wire _3436;
    wire _3437;
    reg [7:0] _3438;
    wire [4:0] _3429;
    wire _3430;
    wire _3431;
    reg [7:0] _3432;
    wire [4:0] _3423;
    wire _3424;
    wire _3425;
    reg [7:0] _3426;
    wire [4:0] _3417;
    wire _3418;
    wire _3419;
    reg [7:0] _3420;
    wire [4:0] _3411;
    wire _3412;
    wire _3413;
    reg [7:0] _3414;
    wire [4:0] _3405;
    wire _3406;
    wire _3407;
    reg [7:0] _3408;
    wire [4:0] _3399;
    wire _3400;
    wire _3401;
    reg [7:0] _3402;
    wire [4:0] _3393;
    wire _3394;
    wire _3395;
    reg [7:0] _3396;
    wire [4:0] _3387;
    wire _3388;
    wire _3389;
    reg [7:0] _3390;
    wire [4:0] _3381;
    wire _3382;
    wire _3383;
    reg [7:0] _3384;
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
    wire _3322;
    wire _3323;
    reg [7:0] _3324;
    wire [4:0] _3302;
    wire [4:0] _3303;
    wire [4:0] _3297;
    wire [4:0] _3298;
    wire [4:0] _3304;
    reg [4:0] _3307;
    wire [4:0] _101;
    wire _3316;
    wire _3317;
    reg [7:0] _3318;
    wire [4:0] _3311;
    wire [4:0] _3312;
    wire [4:0] _102;
    reg [4:0] _3301;
    reg [7:0] _3505;
    wire [31:0] _3506;
    wire [31:0] _3507;
    wire [31:0] _106;
    reg [31:0] ts_reg;
    wire [1:0] _3509;
    wire [1:0] _3216;
    wire [1:0] _3218;
    reg [1:0] _3510;
    reg _3513;
    reg [1:0] _3516;
    reg _3519;
    wire _3520;
    wire _3521;
    wire _3522;
    wire [7:0] _3669;
    wire [7:0] _3670;
    wire [7:0] _3544;
    wire [7:0] _3542;
    wire [7:0] _3541;
    wire [7:0] _3540;
    wire [7:0] _3539;
    reg [7:0] _3543;
    wire [7:0] _3545;
    wire [7:0] _3546;
    wire [7:0] _3537;
    wire [7:0] _3538;
    wire [7:0] _3547;
    wire [7:0] _3587;
    wire [7:0] _3588;
    wire [7:0] _3590;
    wire [7:0] _3592;
    wire [7:0] _116;
    reg [7:0] f_poe;
    wire [7:0] _3671;
    wire [7:0] _119;
    wire [7:0] _6151;
    wire _3666;
    wire _3665;
    wire _3663;
    wire _3664;
    wire _3662;
    wire _3661;
    wire _3660;
    wire [2:0] _3659;
    reg _3667;
    wire _3657;
    wire _3656;
    wire _3654;
    wire _3655;
    wire _3653;
    wire _3652;
    wire _3651;
    wire [2:0] _3650;
    reg _3658;
    wire _3648;
    wire _3647;
    wire _3645;
    wire _3646;
    wire _3644;
    wire _3643;
    wire _3642;
    wire [2:0] _3641;
    reg _3649;
    wire _3639;
    wire _3638;
    wire _3636;
    wire _3637;
    wire _3635;
    wire _3634;
    wire _3633;
    wire [2:0] _3632;
    reg _3640;
    wire _3630;
    wire _3629;
    wire _3627;
    wire _3628;
    wire _3626;
    wire _3625;
    wire _3624;
    wire [2:0] _3623;
    reg _3631;
    wire _3621;
    wire _3620;
    wire _3618;
    wire _3619;
    wire _3617;
    wire _3616;
    wire _3615;
    wire [2:0] _3614;
    reg _3622;
    wire _3612;
    wire _3611;
    wire _3609;
    wire _3610;
    wire _3608;
    wire _3607;
    wire _3606;
    wire [2:0] _3605;
    reg _3613;
    wire _3603;
    wire _3602;
    wire _3600;
    wire _3601;
    wire _3599;
    wire _3598;
    wire [3:0] _6142;
    wire [7:0] _6144;
    wire [5:0] _6138;
    wire [7:0] _6140;
    wire [6:0] _6134;
    wire [7:0] _6136;
    wire _6133;
    wire [7:0] _6137;
    wire _6132;
    wire [7:0] _6141;
    wire _6131;
    wire [7:0] _6145;
    wire [7:0] _6146;
    wire [3:0] _3582;
    wire [7:0] _3584;
    wire [5:0] _3578;
    wire [7:0] _3580;
    wire [6:0] _3574;
    wire [7:0] _3576;
    wire [7:0] _3571;
    wire [7:0] _3570;
    reg [7:0] _3573;
    wire _3563;
    wire [7:0] _3577;
    wire _3562;
    wire [7:0] _3581;
    wire _3561;
    wire [7:0] _3585;
    wire _3548;
    wire f_a_tx_en;
    wire [7:0] _3586;
    wire [7:0] _6129;
    wire [7:0] _6125;
    wire [7:0] _6123;
    wire [7:0] _6122;
    wire [7:0] _6121;
    wire [7:0] _6120;
    reg [7:0] _6124;
    wire [7:0] _6126;
    wire [7:0] _6127;
    wire [7:0] _3535;
    wire [7:0] _3533;
    wire [7:0] _3532;
    wire [7:0] _3531;
    wire [7:0] _3530;
    reg [7:0] _3534;
    wire [7:0] f_a_mask;
    wire [7:0] _6118;
    wire [7:0] _6119;
    wire [7:0] _6128;
    wire [7:0] _6130;
    wire [7:0] _6147;
    wire _3524;
    wire f_drive;
    wire _3526;
    wire [7:0] _6148;
    wire [6:0] _2411;
    wire _2412;
    wire [6:0] _2409;
    wire _2410;
    wire _2413;
    wire [31:0] _121;
    wire [31:0] _6111;
    wire [31:0] _3786;
    wire [30:0] _3784;
    wire [31:0] _3785;
    wire [31:0] _3787;
    wire [30:0] _3781;
    wire [31:0] _3782;
    wire [30:0] _3774;
    wire [31:0] _3775;
    wire [31:0] _3777;
    wire [30:0] _3771;
    wire [31:0] _3772;
    wire [30:0] _3764;
    wire [31:0] _3765;
    wire [31:0] _3767;
    wire [30:0] _3761;
    wire [31:0] _3762;
    wire [30:0] _3754;
    wire [31:0] _3755;
    wire [31:0] _3757;
    wire [30:0] _3751;
    wire [31:0] _3752;
    wire [30:0] _3744;
    wire [31:0] _3745;
    wire [31:0] _3747;
    wire [30:0] _3741;
    wire [31:0] _3742;
    wire [30:0] _3734;
    wire [31:0] _3735;
    wire [31:0] _3737;
    wire [30:0] _3731;
    wire [31:0] _3732;
    wire [30:0] _3724;
    wire [31:0] _3725;
    wire [31:0] _3727;
    wire [30:0] _3721;
    wire [31:0] _3722;
    wire [30:0] _3714;
    wire [31:0] _3715;
    wire [31:0] _3717;
    wire [30:0] _3711;
    wire [31:0] _3712;
    wire [7:0] _3705;
    wire [7:0] _3704;
    wire [7:0] _3703;
    wire [7:0] _3702;
    wire [7:0] _3701;
    wire [7:0] _3700;
    wire [7:0] _3699;
    wire [7:0] _3698;
    wire [7:0] _3697;
    wire [7:0] _3696;
    wire [7:0] _3695;
    wire [7:0] _3694;
    wire [7:0] _3693;
    wire [7:0] _3692;
    wire [7:0] _3691;
    wire [7:0] _3690;
    wire [3:0] _3687;
    wire [3:0] _3689;
    reg [7:0] _3706;
    wire [23:0] _3686;
    wire [31:0] _3707;
    wire _3684;
    wire _3685;
    wire [31:0] _3789;
    wire [31:0] _3679;
    wire [31:0] _3790;
    wire [31:0] _122;
    reg [31:0] _3677;
    wire [31:0] _3708;
    wire _3709;
    wire [31:0] _3718;
    wire _3719;
    wire [31:0] _3728;
    wire _3729;
    wire [31:0] _3738;
    wire _3739;
    wire [31:0] _3748;
    wire _3749;
    wire [31:0] _3758;
    wire _3759;
    wire [31:0] _3768;
    wire _3769;
    wire [31:0] _3778;
    wire _3779;
    wire [31:0] _3788;
    wire [31:0] _6112;
    wire f_sw_match;
    wire _6114;
    wire _6116;
    wire _6105;
    wire _6106;
    wire _6108;
    wire _6110;
    wire f_sw_last;
    wire _6101;
    wire _124;
    wire _6095;
    wire _6096;
    wire _6097;
    wire _6098;
    wire _6103;
    wire _3673;
    wire [1:0] _6087;
    wire [1:0] _6083;
    wire [1:0] _2602;
    wire _6074;
    wire [1:0] _6076;
    wire _6073;
    wire [1:0] _6078;
    wire _6072;
    wire [1:0] _6080;
    wire [1:0] _6081;
    wire [7:0] _2215;
    wire _2217;
    wire _2208;
    wire [15:0] _2203;
    wire _2204;
    wire _2205;
    wire _2202;
    wire _2206;
    wire _2209;
    wire [3:0] _2199;
    wire _2201;
    wire _2210;
    wire _2197;
    wire _2193;
    wire _2194;
    wire _2191;
    wire _2195;
    wire _2198;
    wire _2189;
    wire [15:0] _2184;
    wire _2185;
    wire _2179;
    wire _2186;
    wire _2177;
    wire _2187;
    wire _2190;
    wire [1:0] _2176;
    reg _2211;
    wire _2175;
    wire _2212;
    wire _2168;
    wire _2167;
    wire _2169;
    wire _2170;
    wire _2171;
    wire [3:0] _2165;
    reg _2172;
    wire _2173;
    wire [15:0] _2160;
    wire _2162;
    wire [16:0] _2155;
    wire [15:0] _2150;
    wire [15:0] _2149;
    wire _2147;
    wire _2148;
    wire [15:0] _2151;
    wire [16:0] _2152;
    wire [16:0] _2153;
    reg [16:0] _2156;
    wire _2157;
    wire _2158;
    wire [15:0] _2142;
    wire _2144;
    wire [13:0] _2090;
    wire [16:0] _2135;
    wire [15:0] _2087;
    wire [15:0] _2086;
    wire _2084;
    wire _2085;
    wire [15:0] _2088;
    wire [16:0] _2089;
    wire [16:0] _2136;
    reg [16:0] _2139;
    wire [16:0] _2082;
    wire _2140;
    wire _2141;
    wire _2145;
    wire _2159;
    wire [1:0] _2078;
    reg [15:0] _2079;
    wire _2081;
    wire _2163;
    wire [7:0] _2072;
    wire _2074;
    wire _2075;
    wire _2071;
    wire _2076;
    wire [7:0] _2065;
    wire [7:0] _2063;
    wire [7:0] _2064;
    wire [7:0] _2066;
    wire _2068;
    wire _2069;
    wire _2077;
    wire _2164;
    wire _2174;
    wire _2213;
    wire _2214;
    wire _2218;
    wire f_fire3;
    wire [7:0] _1710;
    wire _1712;
    wire _1698;
    wire _1694;
    wire _1695;
    wire _1692;
    wire _1696;
    wire _1699;
    wire [3:0] _1689;
    wire _1691;
    wire _1700;
    wire _1684;
    wire _1680;
    wire _1681;
    wire _1678;
    wire _1682;
    wire _1685;
    wire _1676;
    wire [15:0] _1671;
    wire _1672;
    wire _1666;
    wire _1673;
    wire _1664;
    wire _1674;
    wire _1677;
    wire [1:0] _1663;
    reg _1701;
    wire _1662;
    wire _1702;
    wire _1610;
    wire _1609;
    wire _1611;
    wire _1615;
    wire _1616;
    wire [3:0] _1607;
    reg _1654;
    wire _1655;
    wire [15:0] _1602;
    wire _1604;
    wire [15:0] _1592;
    wire [15:0] _1591;
    wire _1589;
    wire _1590;
    wire [15:0] _1593;
    wire [16:0] _1594;
    wire [16:0] _1595;
    reg [16:0] _1598;
    wire _1599;
    wire _1600;
    wire [15:0] _1584;
    wire _1586;
    wire [16:0] _1577;
    wire [15:0] _1331;
    wire [15:0] _1330;
    wire _1328;
    wire _1329;
    wire [15:0] _1332;
    wire [16:0] _1333;
    wire [16:0] _1578;
    reg [16:0] _1581;
    wire [16:0] _1326;
    wire _1582;
    wire _1583;
    wire _1587;
    wire _1601;
    wire [1:0] _1313;
    reg [15:0] _1323;
    wire _1325;
    wire _1605;
    wire [7:0] _1307;
    wire _1309;
    wire _1310;
    wire _1293;
    wire _1311;
    wire [7:0] _1286;
    wire [7:0] _1284;
    wire [7:0] _1285;
    wire [7:0] _1287;
    wire _1289;
    wire [127:0] _1267;
    wire [2:0] _6057;
    wire [2:0] _6053;
    wire _6048;
    wire [2:0] _6050;
    wire [7:0] _2593;
    wire _2595;
    wire _2596;
    wire _2591;
    wire _2592;
    wire f_unexp_now;
    wire _3794;
    wire _3795;
    wire _3797;
    wire _3798;
    wire _3793;
    wire _3791;
    wire _3799;
    wire _125;
    reg _2588;
    wire _2589;
    wire [15:0] _6042;
    wire [15:0] _6038;
    wire [15:0] _6039;
    wire _6035;
    wire _6036;
    wire _6037;
    wire [15:0] _6040;
    wire [2:0] _4583;
    wire [2:0] _4581;
    wire [2:0] _4580;
    wire [2:0] _4579;
    wire [2:0] _4578;
    wire [7:0] _2057;
    wire _2059;
    wire _2050;
    wire _2046;
    wire _2047;
    wire _2044;
    wire _2048;
    wire _2051;
    wire [3:0] _2041;
    wire _2043;
    wire _2052;
    wire _2039;
    wire _2035;
    wire _2036;
    wire _2033;
    wire _2037;
    wire _2040;
    wire _2031;
    wire [15:0] _2026;
    wire _2027;
    wire _2021;
    wire _2028;
    wire _2019;
    wire _2029;
    wire _2032;
    wire [1:0] _2018;
    reg _2053;
    wire _2017;
    wire _2054;
    wire _2010;
    wire _2009;
    wire _2011;
    wire _2012;
    wire _2013;
    wire [3:0] _2007;
    reg _2014;
    wire _2015;
    wire [15:0] _2002;
    wire _2004;
    wire [15:0] _1992;
    wire [15:0] _1991;
    wire _1989;
    wire _1990;
    wire [15:0] _1993;
    wire [16:0] _1994;
    wire [16:0] _1995;
    reg [16:0] _1998;
    wire _1999;
    wire _2000;
    wire [15:0] _1984;
    wire _1986;
    wire [16:0] _1977;
    wire [15:0] _1929;
    wire [15:0] _1928;
    wire _1926;
    wire _1927;
    wire [15:0] _1930;
    wire [16:0] _1931;
    wire [16:0] _1978;
    reg [16:0] _1981;
    wire [16:0] _1924;
    wire _1982;
    wire _1983;
    wire _1987;
    wire _2001;
    wire [1:0] _1920;
    reg [15:0] _1921;
    wire _1923;
    wire _2005;
    wire [7:0] _1914;
    wire _1916;
    wire _1917;
    wire _1913;
    wire _1918;
    wire [7:0] _1907;
    wire [7:0] _1905;
    wire [7:0] _1906;
    wire [7:0] _1908;
    wire _1910;
    wire _1911;
    wire _1919;
    wire _2006;
    wire _2016;
    wire _2055;
    wire _2056;
    wire _2060;
    wire f_fire2;
    wire [1:0] _2224;
    wire _1744;
    wire f_valid3;
    wire [7:0] _1734;
    wire f_valid2;
    wire [7:0] _1728;
    wire [7:0] _1722;
    wire [7:0] _1716;
    wire [7:0] _1717;
    wire [7:0] _1723;
    wire [7:0] _1729;
    wire [7:0] f_relevant;
    wire [7:0] _1736;
    wire _1738;
    wire _1739;
    wire f_amb_now;
    wire _1741;
    wire _1745;
    wire [7:0] _1708;
    wire [7:0] _3804;
    wire [7:0] _3805;
    wire _3801;
    wire [7:0] _3803;
    wire _3800;
    wire [7:0] _3806;
    wire [7:0] _3808;
    wire [7:0] _126;
    reg [7:0] _1707;
    wire [7:0] f_multi_eff;
    wire [7:0] _1899;
    wire _1901;
    wire _1892;
    wire _1888;
    wire _1889;
    wire _1886;
    wire _1890;
    wire _1893;
    wire [15:0] _1686;
    wire _3813;
    wire _3812;
    wire _3814;
    wire _3811;
    wire _3815;
    wire _3810;
    wire _3816;
    wire [14:0] _3809;
    wire [15:0] _3817;
    wire [15:0] _127;
    reg [15:0] _1688;
    wire [3:0] _1883;
    wire _1885;
    wire _1894;
    wire _1881;
    wire _1877;
    wire _1878;
    wire _1875;
    wire _1879;
    wire _1882;
    wire _1873;
    wire [15:0] _1868;
    wire _1869;
    wire _1863;
    wire _1870;
    wire _1861;
    wire _1871;
    wire _1874;
    wire [1:0] _1860;
    reg _1895;
    wire [1:0] _129;
    wire [1:0] _3818;
    wire [1:0] _130;
    reg [1:0] _1659;
    wire _1661;
    wire _1859;
    wire _1896;
    wire _3822;
    wire _3820;
    wire _3823;
    wire _3825;
    wire _3827;
    wire _131;
    reg _1006;
    wire [7:0] _4325;
    wire _4326;
    wire [7:0] _4291;
    wire [7:0] _4292;
    wire [15:0] _4293;
    wire [15:0] _4287;
    wire [14:0] _4285;
    wire [15:0] _4286;
    wire [15:0] _4288;
    wire [14:0] _4282;
    wire [15:0] _4283;
    wire [14:0] _4275;
    wire [15:0] _4276;
    wire [15:0] _4278;
    wire [14:0] _4272;
    wire [15:0] _4273;
    wire [14:0] _4265;
    wire [15:0] _4266;
    wire [15:0] _4268;
    wire [14:0] _4262;
    wire [15:0] _4263;
    wire [14:0] _4255;
    wire [15:0] _4256;
    wire [15:0] _4258;
    wire [14:0] _4252;
    wire [15:0] _4253;
    wire [14:0] _4245;
    wire [15:0] _4246;
    wire [15:0] _4248;
    wire [14:0] _4242;
    wire [15:0] _4243;
    wire [14:0] _4235;
    wire [15:0] _4236;
    wire [15:0] _4238;
    wire [14:0] _4232;
    wire [15:0] _4233;
    wire [14:0] _4225;
    wire [15:0] _4226;
    wire [15:0] _4228;
    wire [14:0] _4222;
    wire [15:0] _4223;
    wire [14:0] _4215;
    wire [15:0] _4216;
    wire [15:0] _4218;
    wire [14:0] _4212;
    wire [15:0] _4213;
    wire [15:0] _4208;
    wire [15:0] _4209;
    wire _4210;
    wire [15:0] _4219;
    wire _4220;
    wire [15:0] _4229;
    wire _4230;
    wire [15:0] _4239;
    wire _4240;
    wire [15:0] _4249;
    wire _4250;
    wire [15:0] _4259;
    wire _4260;
    wire [15:0] _4269;
    wire _4270;
    wire [15:0] _4279;
    wire _4280;
    wire [15:0] _4289;
    wire [7:0] _4203;
    wire [6:0] _4200;
    wire [7:0] _4202;
    wire [7:0] _4204;
    wire [6:0] _4197;
    wire [7:0] _4199;
    wire [6:0] _4190;
    wire [7:0] _4192;
    wire [7:0] _4194;
    wire [6:0] _4187;
    wire [7:0] _4189;
    wire [6:0] _4180;
    wire [7:0] _4182;
    wire [7:0] _4184;
    wire [6:0] _4177;
    wire [7:0] _4179;
    wire [6:0] _4170;
    wire [7:0] _4172;
    wire [7:0] _4174;
    wire [6:0] _4167;
    wire [7:0] _4169;
    wire [6:0] _4160;
    wire [7:0] _4162;
    wire [7:0] _4164;
    wire [6:0] _4157;
    wire [7:0] _4159;
    wire [6:0] _4150;
    wire [7:0] _4152;
    wire [7:0] _4154;
    wire [6:0] _4147;
    wire [7:0] _4149;
    wire [6:0] _4140;
    wire [7:0] _4142;
    wire [7:0] _4144;
    wire [6:0] _4137;
    wire [7:0] _4139;
    wire [6:0] _4130;
    wire [7:0] _4132;
    wire [7:0] _4134;
    wire [6:0] _4127;
    wire [7:0] _4129;
    reg [7:0] _4123;
    wire _3849;
    wire [7:0] _4124;
    wire [7:0] _3848;
    wire [7:0] _4125;
    wire _4126;
    wire [7:0] _4135;
    wire _4136;
    wire [7:0] _4145;
    wire _4146;
    wire [7:0] _4155;
    wire _4156;
    wire [7:0] _4165;
    wire _4166;
    wire [7:0] _4175;
    wire _4176;
    wire [7:0] _4185;
    wire _4186;
    wire [7:0] _4195;
    wire _4196;
    wire [7:0] _4205;
    wire [15:0] _4206;
    wire _3842;
    wire [15:0] _3845;
    wire _4297;
    wire [15:0] _4299;
    wire [15:0] _4295;
    wire [15:0] _4300;
    wire [15:0] _132;
    reg [15:0] _451;
    wire _4316;
    wire _4312;
    wire _4310;
    wire _4311;
    wire _4313;
    wire _4308;
    wire _4314;
    wire _4318;
    wire _4320;
    wire _133;
    reg _3840;
    wire [15:0] _3846;
    reg [15:0] _4294;
    wire _4324;
    wire _4322;
    wire _4327;
    wire _3833;
    reg _3836;
    wire _3832;
    wire _3837;
    wire _4328;
    wire [1:0] _3828;
    wire _3830;
    wire _3831;
    wire _4330;
    wire _134;
    reg _1652;
    wire [15:0] _4337;
    wire [15:0] _4338;
    wire _4340;
    wire _4331;
    wire _4341;
    wire _4343;
    wire _4344;
    wire _4345;
    wire _4346;
    wire _4348;
    wire _4350;
    wire _135;
    reg _1003;
    wire [2:0] _137;
    wire [1:0] _1646;
    wire _1648;
    wire _1649;
    wire _1653;
    wire [15:0] _139;
    wire [15:0] _141;
    wire [15:0] _4388;
    wire [15:0] _4389;
    wire [15:0] _4390;
    wire _4392;
    wire _4363;
    wire _4364;
    wire _4366;
    wire _4367;
    wire _4368;
    wire _4369;
    wire _4371;
    wire _142;
    reg g_crc_bad;
    wire _4365;
    wire _4382;
    wire [5:0] _4380;
    wire _4381;
    wire _4383;
    wire _4384;
    wire _4385;
    wire _4386;
    wire _4387;
    wire _4375;
    wire _4373;
    wire _4372;
    wire _4374;
    wire _4376;
    wire _143;
    reg g_resid_chk;
    wire _4393;
    wire _4395;
    wire _4397;
    wire _144;
    reg _1000;
    wire _4401;
    wire _4399;
    wire _4402;
    wire _4404;
    wire _4406;
    wire _145;
    reg _1016;
    wire [15:0] _4413;
    wire [15:0] _4414;
    wire _4416;
    wire _4407;
    wire _4417;
    wire _4419;
    wire _4420;
    wire _4421;
    wire _4422;
    wire _4424;
    wire _4426;
    wire _146;
    reg _1013;
    wire [15:0] _148;
    wire [15:0] _150;
    wire [15:0] _4464;
    wire [15:0] _4465;
    wire [15:0] _4466;
    wire _4468;
    wire _4439;
    wire _4440;
    wire _4442;
    wire _4443;
    wire _4444;
    wire _4445;
    wire _4447;
    wire _151;
    reg g_crc_bad_0;
    wire _4441;
    wire _4458;
    wire _4457;
    wire _4459;
    wire _4460;
    wire _4461;
    wire _4462;
    wire _4463;
    wire _4451;
    wire _4449;
    wire _4448;
    wire _4450;
    wire _4452;
    wire _152;
    reg g_resid_chk_0;
    wire _4469;
    wire _4471;
    wire _4473;
    wire _153;
    reg _1010;
    wire [6:0] _155;
    wire [6:0] _1644;
    wire _1645;
    wire _1642;
    wire _1640;
    wire _1638;
    wire _1636;
    wire _1634;
    wire _1632;
    wire _1630;
    wire _1629;
    wire _1631;
    wire _1633;
    wire _1635;
    wire _1637;
    wire _1639;
    wire _1641;
    wire f_flag6;
    wire [5:0] _1101;
    wire [5:0] _4528;
    wire [5:0] _4511;
    wire [5:0] _4509;
    wire [5:0] _4512;
    wire [5:0] _4505;
    wire [5:0] _4506;
    wire _4501;
    wire _4495;
    wire _4496;
    wire _4484;
    wire _4483;
    wire _4485;
    wire _4478;
    wire _4479;
    wire _4486;
    wire _4475;
    wire _4474;
    wire _4476;
    wire _4477;
    wire _4488;
    wire _156;
    reg _4482;
    wire _4497;
    wire _4494;
    wire _4498;
    wire _4491;
    wire _4492;
    wire _4303;
    wire _4301;
    wire _4302;
    wire _4304;
    reg _4307;
    wire _4489;
    wire _4490;
    wire _4493;
    wire _4499;
    wire _157;
    wire _4502;
    wire _4500;
    wire _4503;
    wire [5:0] _4514;
    reg [5:0] _4517;
    wire [5:0] f_rx_rc;
    wire _3291;
    wire _3308;
    wire _160;
    wire _3309;
    wire _3294;
    wire _3292;
    wire _4524;
    wire _4520;
    wire _4518;
    wire _4519;
    wire _4521;
    wire _4525;
    wire f_rx_push;
    wire _3293;
    wire _3295;
    wire _4507;
    wire [5:0] _4513;
    wire [5:0] _4526;
    reg [5:0] _4529;
    wire [5:0] f_rx_used;
    wire _1102;
    wire _1626;
    wire [6:0] _4549;
    wire [7:0] _4550;
    wire [3:0] _4545;
    wire [3:0] _4544;
    wire [7:0] _4546;
    wire [5:0] _4542;
    wire [7:0] _4543;
    wire [6:0] _4539;
    wire [7:0] _4540;
    wire [1:0] _3567;
    wire _3565;
    wire [1:0] _3568;
    reg [7:0] _4548;
    wire [7:0] _4551;
    wire _4537;
    wire _4536;
    wire _4535;
    wire _4534;
    wire _4533;
    wire _4532;
    wire _4531;
    wire _4530;
    wire [7:0] _4538;
    wire [7:0] _4120;
    reg [7:0] _4552;
    wire [7:0] _4553;
    wire [7:0] _163;
    reg [7:0] f_tx_sr;
    wire _1622;
    wire [7:0] _165;
    wire [7:0] _4564;
    wire [7:0] _167;
    wire _169;
    wire [7:0] _4565;
    wire [7:0] _4562;
    wire [1:0] _4559;
    wire [1:0] _4557;
    wire [1:0] _4556;
    wire [1:0] _4555;
    wire [1:0] _4554;
    reg [1:0] _4558;
    wire [1:0] _4560;
    reg [7:0] _4566;
    wire [7:0] _4567;
    wire [7:0] _170;
    reg [7:0] _454;
    wire _1618;
    wire f_tx_head_mark;
    wire _4574;
    wire _4576;
    wire _4571;
    wire _4569;
    wire _4572;
    wire _4573;
    wire _4577;
    wire _171;
    reg f_tx_last;
    wire _1852;
    wire _1851;
    wire _1853;
    wire _1854;
    wire _1855;
    wire [3:0] _1849;
    reg _1856;
    wire _1857;
    wire [15:0] _1844;
    wire _1846;
    wire [15:0] _1834;
    wire [15:0] _1833;
    wire _1831;
    wire _1832;
    wire [15:0] _1835;
    wire [16:0] _1836;
    wire [16:0] _1837;
    reg [16:0] _1840;
    wire _1841;
    wire _1842;
    wire [15:0] _1826;
    wire _1828;
    wire [16:0] _1819;
    wire [15:0] _1771;
    wire [15:0] _1770;
    wire _1768;
    wire _1769;
    wire [15:0] _1772;
    wire [16:0] _1773;
    wire [16:0] _1820;
    reg [16:0] _1823;
    wire [16:0] _1766;
    wire _1824;
    wire _1825;
    wire _1829;
    wire _1843;
    wire [15:0] _4598;
    wire [15:0] _4592;
    wire _4588;
    wire _4589;
    wire _4590;
    wire [15:0] _4593;
    wire _4585;
    wire _4586;
    wire [15:0] _4599;
    wire [15:0] _4601;
    wire [15:0] _172;
    reg [15:0] _1322;
    wire _2126;
    wire [2:0] _2128;
    wire _2123;
    wire [2:0] _2125;
    wire _2129;
    wire [2:0] _2130;
    wire _2118;
    wire [2:0] _2120;
    wire _2115;
    wire [2:0] _2117;
    wire _2121;
    wire [2:0] _2122;
    wire _2131;
    wire [2:0] _2132;
    wire _2108;
    wire [2:0] _2110;
    wire _2105;
    wire [2:0] _2107;
    wire _2111;
    wire [2:0] _2112;
    wire _2100;
    wire [2:0] _2102;
    wire [7:0] _2095;
    wire [7:0] _2094;
    wire _2092;
    wire _2093;
    wire [7:0] _2096;
    wire _2097;
    wire [2:0] _2099;
    wire _2103;
    wire [2:0] _2104;
    wire _2113;
    wire [2:0] _2114;
    wire _2133;
    wire [2:0] _2134;
    reg [2:0] f_adjage3;
    wire _1968;
    wire [2:0] _1970;
    wire _1965;
    wire [2:0] _1967;
    wire _1971;
    wire [2:0] _1972;
    wire _1960;
    wire [2:0] _1962;
    wire _1957;
    wire [2:0] _1959;
    wire _1963;
    wire [2:0] _1964;
    wire _1973;
    wire [2:0] _1974;
    wire _1950;
    wire [2:0] _1952;
    wire _1947;
    wire [2:0] _1949;
    wire _1953;
    wire [2:0] _1954;
    wire _1942;
    wire [2:0] _1944;
    wire [7:0] _1937;
    wire _4604;
    wire [127:0] _4605;
    wire _4602;
    wire [127:0] _4606;
    wire [127:0] _173;
    reg [127:0] _1271;
    wire [7:0] _1936;
    wire _1934;
    wire _1935;
    wire [7:0] _1938;
    wire _1939;
    wire [2:0] _1941;
    wire _1945;
    wire [2:0] _1946;
    wire _1955;
    wire [2:0] _1956;
    wire _1975;
    wire [2:0] _1976;
    reg [2:0] f_adjage2;
    wire _1810;
    wire [2:0] _1812;
    wire _1807;
    wire [2:0] _1809;
    wire _1813;
    wire [2:0] _1814;
    wire _1802;
    wire [2:0] _1804;
    wire _1799;
    wire [2:0] _1801;
    wire _1805;
    wire [2:0] _1806;
    wire _1815;
    wire [2:0] _1816;
    wire _1792;
    wire [2:0] _1794;
    wire _1789;
    wire [2:0] _1791;
    wire _1795;
    wire [2:0] _1796;
    wire _1784;
    wire [2:0] _1786;
    wire [7:0] _1779;
    wire _4609;
    wire [127:0] _4610;
    wire _4607;
    wire [127:0] _4611;
    wire [127:0] _174;
    reg [127:0] _1274;
    wire [7:0] _1778;
    wire _1776;
    wire _1777;
    wire [7:0] _1780;
    wire _1781;
    wire [2:0] _1783;
    wire _1787;
    wire [2:0] _1788;
    wire _1797;
    wire [2:0] _1798;
    wire _1817;
    wire [2:0] _1818;
    reg [2:0] f_adjage1;
    wire [2:0] _1567;
    wire [2:0] _1564;
    wire _4613;
    wire [2:0] _4615;
    wire _4612;
    wire [2:0] _4616;
    wire [2:0] _175;
    reg [2:0] f_tage0;
    wire _1559;
    wire _1560;
    wire _1554;
    wire _1561;
    wire _1562;
    wire [2:0] _1565;
    wire _1551;
    wire _1552;
    wire _1550;
    wire _1553;
    wire [2:0] _1568;
    wire _1547;
    wire _1548;
    wire [2:0] _1569;
    wire _1545;
    wire [2:0] _1570;
    wire [2:0] _1541;
    wire [2:0] _1538;
    wire _4618;
    wire [2:0] _4620;
    wire _4617;
    wire [2:0] _4621;
    wire [2:0] _176;
    reg [2:0] f_tage1;
    wire _1533;
    wire _1534;
    wire _1528;
    wire _1535;
    wire _1536;
    wire [2:0] _1539;
    wire _1525;
    wire _1526;
    wire _1524;
    wire _1527;
    wire [2:0] _1542;
    wire _1521;
    wire _1522;
    wire [2:0] _1543;
    wire _1519;
    wire [2:0] _1544;
    wire _1571;
    wire [2:0] _1572;
    wire [2:0] _1513;
    wire [2:0] _1510;
    wire _4623;
    wire [2:0] _4625;
    wire _4622;
    wire [2:0] _4626;
    wire [2:0] _177;
    reg [2:0] f_tage2;
    wire _1505;
    wire _1506;
    wire _1500;
    wire _1507;
    wire _1508;
    wire [2:0] _1511;
    wire _1497;
    wire _1498;
    wire _1496;
    wire _1499;
    wire [2:0] _1514;
    wire _1493;
    wire _1494;
    wire [2:0] _1515;
    wire _1491;
    wire [2:0] _1516;
    wire [2:0] _1487;
    wire [2:0] _1484;
    wire _4628;
    wire [2:0] _4630;
    wire _4627;
    wire [2:0] _4631;
    wire [2:0] _178;
    reg [2:0] f_tage3;
    wire _1479;
    wire _1480;
    wire _1474;
    wire _1481;
    wire _1482;
    wire [2:0] _1485;
    wire _1471;
    wire _1472;
    wire _1470;
    wire _1473;
    wire [2:0] _1488;
    wire _1467;
    wire _1468;
    wire [2:0] _1489;
    wire _1465;
    wire [2:0] _1490;
    wire _1517;
    wire [2:0] _1518;
    wire _1573;
    wire [2:0] _1574;
    wire [2:0] _1457;
    wire [2:0] _1454;
    wire _4633;
    wire [2:0] _4635;
    wire _4632;
    wire [2:0] _4636;
    wire [2:0] _179;
    reg [2:0] f_tage4;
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
    wire [2:0] _1431;
    wire [2:0] _1428;
    wire _4638;
    wire [2:0] _4640;
    wire _4637;
    wire [2:0] _4641;
    wire [2:0] _180;
    reg [2:0] f_tage5;
    wire _1423;
    wire _1424;
    wire _1418;
    wire _1425;
    wire _1426;
    wire [2:0] _1429;
    wire _1415;
    wire _1416;
    wire _1414;
    wire _1417;
    wire [2:0] _1432;
    wire _1411;
    wire _1412;
    wire [2:0] _1433;
    wire _1409;
    wire [2:0] _1434;
    wire _1461;
    wire [2:0] _1462;
    wire [2:0] _1403;
    wire [2:0] _1400;
    wire _4643;
    wire [2:0] _4645;
    wire _4642;
    wire [2:0] _4646;
    wire [2:0] _181;
    reg [2:0] f_tage6;
    wire _1395;
    wire _1396;
    wire _1390;
    wire _1397;
    wire _1398;
    wire [2:0] _1401;
    wire _1387;
    wire _1388;
    wire _1386;
    wire _1389;
    wire [2:0] _1404;
    wire _1383;
    wire _1384;
    wire [2:0] _1405;
    wire _1381;
    wire [2:0] _1406;
    wire [2:0] _1377;
    wire [2:0] _1374;
    wire _4648;
    wire [2:0] _4650;
    wire _4647;
    wire [2:0] _4651;
    wire [2:0] _182;
    reg [2:0] f_tage7;
    wire _1355;
    wire _1356;
    wire _1350;
    wire _1357;
    wire _1372;
    wire [2:0] _1375;
    wire _1347;
    wire _1348;
    wire _1346;
    wire _1349;
    wire [2:0] _1378;
    wire _1343;
    wire _1344;
    wire [2:0] _1379;
    wire [7:0] _1339;
    wire _5985;
    wire _5986;
    wire _5984;
    wire _5987;
    wire _5979;
    wire [127:0] _184;
    wire [7:0] _5975;
    wire [3:0] _5972;
    wire _5974;
    wire [7:0] _5976;
    wire [7:0] _5970;
    wire [3:0] _5967;
    wire _5969;
    wire [7:0] _5971;
    wire [7:0] _5965;
    wire [3:0] _5963;
    wire [3:0] _5962;
    wire _5964;
    wire [7:0] _5966;
    wire [7:0] _5960;
    wire [3:0] _5958;
    wire [3:0] _5957;
    wire _5959;
    wire [7:0] _5961;
    wire [7:0] _5955;
    wire [3:0] _5953;
    wire [3:0] _5952;
    wire _5954;
    wire [7:0] _5956;
    wire [7:0] _5950;
    wire [3:0] _5948;
    wire [3:0] _5947;
    wire _5949;
    wire [7:0] _5951;
    wire [7:0] _5945;
    wire [3:0] _5943;
    wire [3:0] _5942;
    wire _5944;
    wire [7:0] _5946;
    wire [7:0] _5940;
    wire [3:0] _5938;
    wire [3:0] _5937;
    wire _5939;
    wire [7:0] _5941;
    wire [7:0] _5935;
    wire [3:0] _5932;
    wire _5934;
    wire [7:0] _5936;
    wire [7:0] _5930;
    wire [3:0] _5928;
    wire [3:0] _5927;
    wire _5929;
    wire [7:0] _5931;
    wire [7:0] _5925;
    wire [3:0] _5923;
    wire [3:0] _5922;
    wire _5924;
    wire [7:0] _5926;
    wire [7:0] _5920;
    wire [3:0] _5918;
    wire [3:0] _5917;
    wire _5919;
    wire [7:0] _5921;
    wire [7:0] _5915;
    wire [3:0] _5913;
    wire [3:0] _5912;
    wire _5914;
    wire [7:0] _5916;
    wire [7:0] _5910;
    wire [3:0] _5908;
    wire [3:0] _5907;
    wire _5909;
    wire [7:0] _5911;
    wire [7:0] _5905;
    wire [3:0] _5903;
    wire [3:0] _5902;
    wire _5904;
    wire [7:0] _5906;
    wire [7:0] _186;
    wire [7:0] _4659;
    wire [7:0] _187;
    reg [7:0] _4658;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _4666;
    wire [7:0] _189;
    reg [7:0] f_pkt_wd1;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _4673;
    wire [7:0] _191;
    reg [7:0] f_pkt_wd0;
    reg [7:0] _5900;
    wire [7:0] _5899;
    wire [3:0] _5896;
    wire _5898;
    wire [7:0] _5901;
    wire [127:0] _5977;
    wire [127:0] _5978;
    reg [127:0] _5980[0:255];
    wire [1:0] _5893;
    wire [5:0] _193;
    wire [5:0] _4686;
    wire [5:0] _4685;
    wire [5:0] _4684;
    wire [5:0] _4683;
    reg [5:0] _4687;
    wire _4688;
    wire _4689;
    wire [5:0] _4690;
    wire [5:0] _195;
    wire [5:0] _4677;
    wire [5:0] _196;
    reg [5:0] _4676;
    wire [1:0] f_policy;
    wire _4680;
    wire [5:0] _4681;
    wire [5:0] _4682;
    wire [5:0] _4691;
    wire _4678;
    wire [5:0] _4692;
    wire [5:0] _4693;
    wire [5:0] _197;
    reg [5:0] _2304;
    wire [7:0] _5894;
    wire [12:0] _4696;
    wire [12:0] _4697;
    wire [12:0] _4695;
    wire [12:0] _4698;
    wire [12:0] _198;
    reg [12:0] f_sw_cnt;
    wire [7:0] _5891;
    wire [7:0] _200;
    reg [11:0] _5114;
    wire [11:0] _5111;
    wire [11:0] _4702;
    wire [11:0] _4703;
    wire [11:0] _201;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _5112;
    wire [11:0] _5108;
    wire [11:0] _4707;
    wire [11:0] _4708;
    wire [11:0] _202;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _5109;
    wire [11:0] _4712;
    wire [11:0] _203;
    reg [11:0] _4711;
    wire [11:0] _5110;
    wire [11:0] _5113;
    wire _2500;
    wire _4777;
    wire _4778;
    wire _4774;
    wire _4775;
    wire _4779;
    wire _4781;
    wire _4654;
    wire [11:0] _205;
    wire [12:0] _2425;
    wire _2428;
    wire _2429;
    wire _207;
    wire _4716;
    wire _208;
    reg _4715;
    wire _4770;
    wire _4771;
    wire _209;
    reg _464;
    wire _4772;
    wire _210;
    wire _2430;
    wire _2431;
    wire _4652;
    wire _212;
    wire _4653;
    wire _4655;
    wire _4783;
    wire _4785;
    wire _213;
    reg _4768;
    wire _4763;
    wire _4764;
    wire _4740;
    wire _4741;
    wire _4742;
    wire _4765;
    wire f_pkt_gh;
    wire _5885;
    wire _5883;
    wire _4735;
    wire _4730;
    wire _5865;
    wire _5866;
    wire _5867;
    wire [1:0] _5870;
    wire _5858;
    wire _5859;
    wire _5860;
    wire _5861;
    wire [1:0] _5863;
    wire [2:0] _5844;
    wire [2:0] _5841;
    wire _5837;
    wire _5835;
    wire _5836;
    wire _5838;
    wire [2:0] _5842;
    wire _5833;
    wire [2:0] _5845;
    wire _5846;
    wire [2:0] _5827;
    wire _5823;
    wire _5821;
    wire _5822;
    wire _5824;
    wire [2:0] _5828;
    wire _5819;
    wire [2:0] _5830;
    wire _5831;
    wire _5847;
    wire _5848;
    wire _5849;
    wire _5815;
    wire _5813;
    wire _5816;
    wire [15:0] _5808;
    wire _5809;
    wire _5806;
    wire _5810;
    wire _5804;
    wire _5805;
    wire _5811;
    wire _5817;
    wire _5850;
    wire [1:0] _5852;
    wire [1:0] _5854;
    wire [1:0] _5800;
    wire _5794;
    wire [1:0] _5796;
    wire [1:0] _5798;
    wire [1:0] _5801;
    wire _4816;
    wire _4817;
    wire _214;
    reg _4788;
    wire _4829;
    wire _4827;
    wire _4828;
    reg _4830;
    wire _4831;
    wire _4832;
    wire _4824;
    wire _4821;
    wire _4818;
    wire _4819;
    wire _4822;
    wire _4823;
    wire _4825;
    wire _4833;
    wire _4835;
    wire _4837;
    wire _4839;
    wire _4841;
    wire _215;
    reg f_lane0_out;
    wire _695;
    wire _696;
    wire _689;
    wire _690;
    wire _686;
    wire _217;
    wire _683;
    wire _684;
    wire _685;
    wire _687;
    wire _691;
    wire _692;
    wire _697;
    wire [1:0] _5803;
    wire _659;
    wire _656;
    wire [13:0] _647;
    wire [15:0] _648;
    wire [14:0] _644;
    wire [15:0] _645;
    wire [15:0] _649;
    wire [14:0] _641;
    wire [15:0] _642;
    wire _639;
    wire [15:0] _650;
    reg [15:0] _653;
    wire _654;
    wire _638;
    wire _655;
    wire _630;
    wire [17:0] _607;
    wire [18:0] _603;
    wire [18:0] _601;
    reg [18:0] _604;
    wire _605;
    wire _606;
    wire [18:0] _608;
    wire [17:0] _599;
    wire _597;
    wire _598;
    wire [18:0] _600;
    wire _609;
    wire [17:0] _594;
    wire _589;
    wire _588;
    wire _590;
    wire [16:0] _584;
    wire _577;
    wire [1:0] _578;
    wire [3:0] _579;
    wire [7:0] _580;
    wire [15:0] _581;
    wire [16:0] _582;
    wire [16:0] _575;
    wire [16:0] _583;
    wire _567;
    wire _5790;
    wire _5787;
    wire _5788;
    wire _5789;
    wire _633;
    wire _634;
    wire [15:0] _574;
    wire [15:0] _5773;
    wire [15:0] _5774;
    wire [15:0] _5775;
    wire [15:0] _5777;
    wire [15:0] _5779;
    wire _4873;
    wire [16:0] _4865;
    reg [16:0] _4868;
    wire [16:0] _4860;
    wire [16:0] _4859;
    wire [16:0] _4861;
    reg [16:0] _4864;
    wire [7:0] _219;
    wire [8:0] _4877;
    wire [7:0] _4879;
    wire [7:0] _4880;
    wire [7:0] _4881;
    wire [7:0] _4883;
    wire [7:0] _220;
    reg [7:0] _4850;
    wire [8:0] _4876;
    wire [8:0] _4878;
    wire _4884;
    wire _4885;
    wire _4886;
    wire _4888;
    wire _221;
    reg g_extra;
    wire [16:0] _4869;
    wire [16:0] _4855;
    wire _4870;
    wire _4853;
    wire _4852;
    wire _4854;
    wire _4871;
    wire _4874;
    wire _4851;
    wire _4875;
    wire [15:0] _5781;
    wire _4846;
    wire _5770;
    wire _5763;
    wire _2348;
    wire _2341;
    wire [2:0] _223;
    wire [2:0] _5752;
    wire [2:0] _5753;
    wire [2:0] _5748;
    wire _5744;
    wire _5742;
    wire _5743;
    wire _5745;
    wire [2:0] _5749;
    wire _5740;
    wire [2:0] _5754;
    wire [2:0] _5755;
    wire [2:0] _5734;
    wire [2:0] _5735;
    wire [2:0] _5730;
    wire _5726;
    wire _5724;
    wire _5725;
    wire _5727;
    wire [2:0] _5731;
    wire _5722;
    wire [2:0] _5736;
    wire [7:0] _4904;
    wire [7:0] _4905;
    wire [7:0] _224;
    reg [7:0] g_lim;
    wire [15:0] _1031;
    wire [15:0] _226;
    wire [14:0] _4411;
    wire [15:0] _4412;
    wire [15:0] _4906;
    wire [15:0] _4907;
    wire [15:0] _4908;
    wire [15:0] _4910;
    wire [15:0] _227;
    reg [15:0] g_sr;
    wire [3:0] _4896;
    wire [3:0] _229;
    wire _4897;
    wire [3:0] _4898;
    wire [7:0] _4900;
    wire [7:0] _4894;
    wire [7:0] _4901;
    wire [15:0] _4902;
    wire _4903;
    wire _4931;
    wire [5:0] _4917;
    wire _4918;
    wire [9:0] _4913;
    wire _4915;
    wire _4911;
    wire _231;
    wire _4912;
    wire _4916;
    wire _4919;
    wire _4921;
    wire _4922;
    wire _4923;
    wire _4924;
    wire _4925;
    wire _4927;
    wire _4929;
    wire _232;
    reg g_len_cap;
    wire _4932;
    wire _4934;
    wire _233;
    reg g_len_known;
    wire [15:0] _1032;
    wire [15:0] _5714;
    wire [15:0] _5715;
    wire [15:0] _5716;
    wire _5689;
    wire _4812;
    wire _4811;
    wire _4810;
    wire _4809;
    wire _4808;
    wire _4807;
    wire _4806;
    wire _4802;
    wire _4801;
    wire _4800;
    wire _4799;
    wire _4798;
    wire _4797;
    wire _4796;
    wire _4945;
    wire _4947;
    wire _4949;
    wire _234;
    reg _4734;
    wire [7:0] _4953;
    wire [7:0] _235;
    reg [7:0] _4952;
    wire [7:0] _236;
    wire _4789;
    wire _4790;
    wire [7:0] _4791;
    wire _237;
    wire _2346;
    wire [5:0] _5590;
    wire [5:0] _5588;
    wire [5:0] _5591;
    wire _1104;
    wire _3922;
    wire _3919;
    wire _239;
    wire _3920;
    wire _5584;
    wire _1214;
    wire _1215;
    wire _1208;
    wire [2:0] _1202;
    wire _1197;
    wire g_tx_bit;
    wire _1198;
    wire _1199;
    wire _1200;
    wire [2:0] _1203;
    wire _1205;
    wire _1206;
    wire _1171;
    wire _1207;
    wire _1209;
    reg _1212;
    wire _1164;
    wire [5:0] _1155;
    wire _1156;
    wire _1157;
    wire [9:0] _1151;
    wire _1153;
    wire _1154;
    wire _1158;
    wire _5572;
    wire _5573;
    wire _5574;
    wire [1:0] _5577;
    wire _5565;
    wire _5566;
    wire _5567;
    wire _5568;
    wire [1:0] _5570;
    wire [2:0] _5551;
    wire [2:0] _5548;
    wire _5544;
    wire _5542;
    wire _5543;
    wire _5545;
    wire [2:0] _5549;
    wire _5540;
    wire [2:0] _5552;
    wire _5553;
    wire [2:0] _5534;
    wire _5530;
    wire _5528;
    wire _5529;
    wire _5531;
    wire [2:0] _5535;
    wire _5526;
    wire [2:0] _5537;
    wire _5538;
    wire _5554;
    wire _5555;
    wire _5556;
    wire _5522;
    wire _5520;
    wire _5523;
    wire [15:0] _5515;
    wire _5516;
    wire _5513;
    wire _5517;
    wire _5511;
    wire _5512;
    wire _5518;
    wire _5524;
    wire _5557;
    wire [1:0] _5559;
    wire [1:0] _5561;
    wire [1:0] _5507;
    wire _5501;
    wire [1:0] _5503;
    wire [1:0] _5505;
    wire [1:0] _5508;
    wire _4984;
    wire _4985;
    wire _240;
    reg _4956;
    wire _4997;
    wire _4995;
    wire _4996;
    reg _4998;
    wire _4999;
    wire _5000;
    wire _4992;
    wire _4989;
    wire _4986;
    wire _4987;
    wire _4990;
    wire _4991;
    wire _4993;
    wire _5001;
    wire _5003;
    wire _5005;
    wire _5007;
    wire _5009;
    wire _241;
    reg f_lane1_out;
    wire _946;
    wire _947;
    wire _910;
    wire _907;
    wire [13:0] _898;
    wire [15:0] _899;
    wire [14:0] _895;
    wire [15:0] _896;
    wire [15:0] _900;
    wire [14:0] _892;
    wire [15:0] _893;
    wire _890;
    wire [15:0] _901;
    reg [15:0] _904;
    wire _905;
    wire _889;
    wire _906;
    wire _881;
    wire [17:0] _858;
    wire [18:0] _852;
    reg [18:0] _855;
    wire _856;
    wire _857;
    wire [18:0] _859;
    wire [17:0] _850;
    wire _848;
    wire _849;
    wire [18:0] _851;
    wire _860;
    wire [17:0] _845;
    wire _840;
    wire _839;
    wire _841;
    wire [16:0] _835;
    wire _828;
    wire [1:0] _829;
    wire [3:0] _830;
    wire [7:0] _831;
    wire [15:0] _832;
    wire [16:0] _833;
    wire [16:0] _826;
    wire [16:0] _834;
    wire _819;
    wire _5497;
    wire _5494;
    wire _5495;
    wire _5496;
    wire _884;
    wire _885;
    wire [15:0] _825;
    wire [15:0] _5480;
    wire [15:0] _5481;
    wire [15:0] _5482;
    wire [15:0] _5484;
    wire [15:0] _5486;
    wire _5041;
    wire [16:0] _5033;
    reg [16:0] _5036;
    wire [16:0] _5027;
    wire [16:0] _5029;
    reg [16:0] _5032;
    wire [7:0] _243;
    wire [8:0] _5045;
    wire [7:0] _5047;
    wire [7:0] _5048;
    wire [7:0] _5049;
    wire [7:0] _5051;
    wire [7:0] _244;
    reg [7:0] _5018;
    wire [8:0] _5044;
    wire [8:0] _5046;
    wire _5052;
    wire _5053;
    wire _5054;
    wire _5056;
    wire _245;
    reg g_extra_0;
    wire [16:0] _5037;
    wire [16:0] _5023;
    wire _5038;
    wire _5021;
    wire _5020;
    wire _5022;
    wire _5039;
    wire _5042;
    wire _5019;
    wire _5043;
    wire [15:0] _5488;
    wire _5014;
    wire _5477;
    wire _5470;
    wire _2364;
    wire _2357;
    wire [2:0] _247;
    wire [2:0] _5459;
    wire [2:0] _5460;
    wire [2:0] _5455;
    wire _5451;
    wire _5449;
    wire _5450;
    wire _5452;
    wire [2:0] _5456;
    wire _5447;
    wire [2:0] _5461;
    wire [2:0] _5462;
    wire [2:0] _5441;
    wire [2:0] _5442;
    wire [2:0] _5437;
    wire _5433;
    wire _5431;
    wire _5432;
    wire _5434;
    wire [2:0] _5438;
    wire _5429;
    wire [2:0] _5443;
    wire [7:0] _5072;
    wire [7:0] _5073;
    wire [7:0] _248;
    reg [7:0] g_lim_0;
    wire [15:0] _1147;
    wire [15:0] _250;
    wire [14:0] _4335;
    wire [15:0] _4336;
    wire [15:0] _5074;
    wire [15:0] _5075;
    wire [15:0] _5076;
    wire [15:0] _5078;
    wire [15:0] _251;
    reg [15:0] g_sr_0;
    wire [3:0] _5064;
    wire [3:0] _253;
    wire _5065;
    wire [3:0] _5066;
    wire [7:0] _5068;
    wire [5:0] _255;
    wire [7:0] _5062;
    wire [7:0] _5069;
    wire [15:0] _5070;
    wire _5071;
    wire _5099;
    wire [5:0] _5085;
    wire _5086;
    wire [9:0] _5081;
    wire _5083;
    wire _5079;
    wire _257;
    wire _5080;
    wire _5084;
    wire _5087;
    wire _5089;
    wire _5090;
    wire _5091;
    wire _5092;
    wire _5093;
    wire _5095;
    wire _5097;
    wire _258;
    reg g_len_cap_0;
    wire _5100;
    wire _5102;
    wire _259;
    reg g_len_known_0;
    wire [15:0] _1148;
    wire [15:0] _5421;
    wire [15:0] _5422;
    wire [15:0] _5423;
    wire _5396;
    wire _4980;
    wire _4979;
    wire _4978;
    wire _4977;
    wire _4976;
    wire _4975;
    wire _4974;
    wire _4970;
    wire _4969;
    wire _4968;
    wire _4967;
    wire _4966;
    wire _4965;
    wire _4964;
    wire [7:0] _486;
    wire [7:0] _485;
    wire [7:0] _484;
    wire [7:0] _483;
    wire [7:0] _482;
    wire [7:0] _481;
    wire [7:0] _480;
    wire [7:0] _479;
    wire [7:0] _478;
    wire [7:0] _477;
    wire [7:0] _476;
    wire [7:0] _475;
    wire [7:0] _474;
    wire [7:0] _473;
    wire [7:0] _472;
    wire [7:0] _471;
    wire [3:0] _5116;
    wire [3:0] _260;
    reg [3:0] _470;
    reg [7:0] _487;
    wire _4761;
    wire _4762;
    wire _2517;
    wire _2518;
    wire [12:0] _2512;
    wire [11:0] _262;
    wire [12:0] _2511;
    wire [12:0] f_pkt_addr1;
    wire _2514;
    wire _2515;
    wire [11:0] _264;
    wire [11:0] _5129;
    wire [11:0] _5130;
    wire [11:0] _5127;
    wire _5125;
    wire [11:0] _5128;
    wire _2506;
    wire f_pkt_wr1;
    wire _5118;
    wire _5120;
    wire _5122;
    wire _265;
    reg f_pkt_wv1;
    wire _2488;
    wire _2508;
    wire _2483;
    wire f_pkt_push1;
    wire _2509;
    wire f_pkt_acc1;
    wire [11:0] _5131;
    wire [11:0] _5133;
    wire [11:0] _266;
    reg [11:0] _457;
    wire _2510;
    wire _2516;
    wire _2519;
    wire _4758;
    wire _4753;
    wire _2385;
    wire _5141;
    wire _5143;
    wire _267;
    reg _4747;
    wire _4743;
    wire _4744;
    wire _4748;
    wire _4749;
    wire _4754;
    wire _4759;
    wire f_pkt_tx_req1;
    wire _5106;
    wire _5167;
    wire [6:0] _445;
    wire _5147;
    wire [6:0] _269;
    wire _5145;
    wire _5148;
    wire [6:0] _5150;
    wire [6:0] _5151;
    wire [6:0] _270;
    reg [6:0] _448;
    wire [12:0] _2427;
    wire _2541;
    wire _2542;
    wire [12:0] _2536;
    wire [11:0] _272;
    wire [12:0] _2535;
    wire [12:0] f_pkt_addr0;
    wire _2538;
    wire _2539;
    wire [11:0] _274;
    wire [11:0] _5157;
    wire [11:0] _5154;
    wire _5152;
    wire [11:0] _5155;
    wire [11:0] _5158;
    wire [11:0] _5160;
    wire [11:0] _275;
    reg [11:0] _460;
    wire _2534;
    wire _2540;
    wire _2543;
    wire [1:0] _5163;
    wire [1:0] _5165;
    wire [1:0] _276;
    reg [1:0] _2504;
    wire _2530;
    wire f_pkt_wr0;
    wire _2528;
    wire _2532;
    wire _2523;
    wire f_pkt_push0;
    wire _2533;
    wire f_pkt_acc0;
    wire _5169;
    wire _5171;
    wire _277;
    reg f_pkt_wv0;
    wire _4738;
    wire _4739;
    wire _5103;
    wire _5104;
    wire _5105;
    wire f_pkt_g1;
    wire _5172;
    wire _5174;
    wire _5176;
    wire _278;
    reg _4757;
    wire [7:0] _5180;
    wire [7:0] _279;
    reg [7:0] _5179;
    wire [7:0] _280;
    wire _4114;
    wire _4115;
    wire [8:0] _4112;
    reg [8:0] _4116;
    wire _4108;
    wire _4109;
    reg [8:0] _4110;
    wire _4102;
    wire _4103;
    reg [8:0] _4104;
    wire _4096;
    wire _4097;
    reg [8:0] _4098;
    wire _4090;
    wire _4091;
    reg [8:0] _4092;
    wire _4084;
    wire _4085;
    reg [8:0] _4086;
    wire _4078;
    wire _4079;
    reg [8:0] _4080;
    wire _4072;
    wire _4073;
    reg [8:0] _4074;
    wire _4066;
    wire _4067;
    reg [8:0] _4068;
    wire _4060;
    wire _4061;
    reg [8:0] _4062;
    wire _4054;
    wire _4055;
    reg [8:0] _4056;
    wire _4048;
    wire _4049;
    reg [8:0] _4050;
    wire _4042;
    wire _4043;
    reg [8:0] _4044;
    wire _4036;
    wire _4037;
    reg [8:0] _4038;
    wire _4030;
    wire _4031;
    reg [8:0] _4032;
    wire _4024;
    wire _4025;
    reg [8:0] _4026;
    wire _4018;
    wire _4019;
    reg [8:0] _4020;
    wire _4012;
    wire _4013;
    reg [8:0] _4014;
    wire _4006;
    wire _4007;
    reg [8:0] _4008;
    wire _4000;
    wire _4001;
    reg [8:0] _4002;
    wire _3994;
    wire _3995;
    reg [8:0] _3996;
    wire _3988;
    wire _3989;
    reg [8:0] _3990;
    wire _3982;
    wire _3983;
    reg [8:0] _3984;
    wire _3976;
    wire _3977;
    reg [8:0] _3978;
    wire _3970;
    wire _3971;
    reg [8:0] _3972;
    wire _3964;
    wire _3965;
    reg [8:0] _3966;
    wire _3958;
    wire _3959;
    reg [8:0] _3960;
    wire _3952;
    wire _3953;
    reg [8:0] _3954;
    wire _3946;
    wire _3947;
    reg [8:0] _3948;
    wire _3940;
    wire _3941;
    reg [8:0] _3942;
    wire _3934;
    wire _3935;
    reg [8:0] _3936;
    wire [4:0] _5182;
    wire [4:0] _5183;
    wire [4:0] _281;
    reg [4:0] _3926;
    wire _3928;
    wire _3929;
    wire _5190;
    wire [7:0] _5191;
    wire [7:0] _5189;
    wire [7:0] _5192;
    wire [7:0] _282;
    reg [7:0] _5188;
    wire [7:0] _5293;
    wire [7:0] _5200;
    wire [7:0] _5198;
    wire [7:0] _5201;
    wire [7:0] _5202;
    wire [7:0] _283;
    reg [7:0] _5197;
    wire _3902;
    wire [7:0] _3904;
    wire _3900;
    wire [7:0] _3901;
    wire [7:0] _3905;
    wire [1:0] _3895;
    wire [7:0] _3897;
    wire [1:0] _3893;
    wire [7:0] _3894;
    wire [7:0] _3898;
    wire [2:0] _3888;
    wire [7:0] _3890;
    wire [2:0] _3886;
    wire [7:0] _3887;
    wire [7:0] _3891;
    wire [3:0] _3881;
    wire [7:0] _3883;
    wire [3:0] _3879;
    wire [7:0] _3880;
    wire [7:0] _3884;
    wire [4:0] _3874;
    wire [7:0] _3876;
    wire [4:0] _3872;
    wire [7:0] _3873;
    wire [7:0] _3877;
    wire [5:0] _3867;
    wire [7:0] _3869;
    wire [5:0] _3865;
    wire [7:0] _3866;
    wire [7:0] _3870;
    wire [6:0] _3860;
    wire [7:0] _3862;
    wire [6:0] _3858;
    wire [7:0] _3859;
    wire [7:0] _3863;
    wire _5206;
    wire _5208;
    wire _5204;
    wire _5210;
    wire _5211;
    wire _284;
    reg f_rx_msb;
    wire [7:0] _3856;
    wire [2:0] _3851;
    wire [2:0] _3852;
    reg [7:0] _3906;
    wire [3:0] _5255;
    wire [3:0] _5254;
    wire [7:0] _5256;
    wire [1:0] _5252;
    wire [5:0] _5251;
    wire [7:0] _5253;
    wire _5249;
    wire [6:0] _5248;
    wire [7:0] _5250;
    reg [7:0] _5257;
    wire [3:0] _5245;
    wire [3:0] _5244;
    wire [7:0] _5246;
    wire [5:0] _5242;
    wire [1:0] _5241;
    wire [7:0] _5243;
    wire [6:0] _5239;
    reg [7:0] _5236;
    wire [3:0] _5229;
    wire [7:0] _5230;
    wire [5:0] _5225;
    wire [7:0] _5226;
    wire [6:0] _5221;
    wire [7:0] _5222;
    wire _5219;
    wire [7:0] _5223;
    wire _5218;
    wire [7:0] _5227;
    wire _5217;
    wire [7:0] _5231;
    wire [7:0] _5237;
    wire _5238;
    wire [7:0] _5240;
    reg [7:0] _5247;
    reg [7:0] _5258;
    wire [7:0] _5259;
    wire [7:0] _285;
    reg [7:0] f_rx_sr;
    wire [7:0] _3907;
    reg [7:0] f_eng_d;
    wire _5199;
    wire _5288;
    wire _5193;
    wire _5194;
    wire _5286;
    wire [3:0] _5275;
    wire [1:0] _5215;
    wire [4:0] _287;
    wire [2:0] _5212;
    wire _5213;
    wire [1:0] _5216;
    reg [4:0] _5272;
    wire [4:0] _5267;
    wire [4:0] _5273;
    wire _5274;
    wire [3:0] _5277;
    wire _5263;
    wire [3:0] _5265;
    wire _5261;
    wire [3:0] _5278;
    wire _5260;
    wire [3:0] _5279;
    wire [3:0] _5280;
    wire [3:0] _288;
    reg [3:0] f_rx_n;
    wire _2252;
    wire _2253;
    wire [2:0] _2243;
    wire [2:0] _2242;
    wire [2:0] _2241;
    wire [2:0] _2240;
    reg [2:0] f_w_rx_pin;
    wire _2245;
    wire _2239;
    wire f_partial;
    wire _2247;
    wire _2254;
    wire [1:0] _2232;
    wire [1:0] _2231;
    wire [1:0] _2230;
    wire [1:0] _2229;
    reg [1:0] f_w_rx_op;
    wire [1:0] f_a_rx_op;
    wire _2237;
    wire _2238;
    wire _2255;
    reg f_eng_push;
    wire _2264;
    wire _2261;
    wire _2262;
    wire _2260;
    wire _2263;
    wire _2265;
    wire _5289;
    wire _290;
    reg _5283;
    wire _291;
    wire _5284;
    wire _292;
    wire _5291;
    wire _293;
    reg f_eng_wait;
    wire [7:0] _5292;
    wire [7:0] _5294;
    wire [7:0] _5295;
    wire [7:0] _294;
    wire [7:0] _295;
    wire [8:0] _3915;
    wire [7:0] _297;
    wire _299;
    wire [8:0] _3914;
    wire [8:0] _3916;
    reg [8:0] _3930;
    wire [4:0] _5301;
    wire _5298;
    wire _2366;
    wire _2367;
    wire _2368;
    wire _2369;
    wire _2350;
    wire _2351;
    wire _2352;
    wire _2353;
    wire _2370;
    wire _2335;
    wire [1:0] _2330;
    wire [1:0] _2328;
    wire [1:0] _2327;
    wire [1:0] _2326;
    wire [1:0] _2325;
    reg [1:0] _2329;
    wire [1:0] f_a_tx_op;
    wire _2333;
    wire _2336;
    wire _5296;
    wire _5297;
    wire _300;
    wire _5299;
    wire [4:0] _5302;
    wire [4:0] _301;
    reg [4:0] _3913;
    reg [8:0] _4117;
    wire [7:0] _4118;
    wire _4957;
    wire _4958;
    wire [7:0] _4959;
    wire _302;
    wire _2362;
    wire _2360;
    wire _2361;
    wire _2363;
    wire [7:0] _4961;
    wire [6:0] _5309;
    wire [7:0] _5310;
    wire [6:0] _5307;
    wire [7:0] _5308;
    wire [7:0] _5311;
    wire [7:0] _5312;
    wire [7:0] _5313;
    wire [7:0] _5314;
    wire [7:0] _5315;
    wire [7:0] _5303;
    wire [7:0] _5304;
    wire [7:0] _5305;
    wire [7:0] _5306;
    wire [7:0] _5316;
    wire [7:0] _303;
    reg [7:0] g_byte;
    wire [7:0] _4962;
    wire _4963;
    wire [7:0] _4971;
    wire _305;
    wire [7:0] _4972;
    wire _4973;
    wire [2:0] _5324;
    wire [2:0] _5325;
    wire [2:0] _5326;
    wire [2:0] _5327;
    wire [2:0] _5328;
    wire [2:0] _5318;
    wire [2:0] _5319;
    wire [2:0] _5320;
    wire [2:0] _5321;
    wire [2:0] _5322;
    wire [2:0] _5329;
    wire [2:0] _5331;
    wire [2:0] _306;
    reg [2:0] g_bitpos;
    reg _4981;
    wire _308;
    wire [31:0] _310;
    wire [30:0] _5384;
    wire [31:0] _5386;
    wire _5377;
    wire _5378;
    wire [31:0] _5380;
    wire [30:0] _5374;
    wire [31:0] _5376;
    wire [31:0] _5381;
    wire [5:0] _312;
    wire [5:0] _5370;
    wire _5371;
    wire _5372;
    wire [9:0] _5365;
    wire _5367;
    wire _5368;
    wire _314;
    wire _5364;
    wire _5369;
    wire _5373;
    wire [31:0] _5382;
    wire [31:0] _5383;
    wire [5:0] _316;
    wire [5:0] _5341;
    wire [5:0] _5342;
    wire [5:0] _5343;
    wire [5:0] _5344;
    wire [5:0] _5335;
    wire [5:0] _5336;
    wire [5:0] _5337;
    wire [5:0] _5338;
    wire [5:0] _5339;
    wire [5:0] _5345;
    wire [5:0] _5346;
    wire [5:0] _5348;
    wire [5:0] _317;
    reg [5:0] g_left;
    wire _1193;
    wire _1194;
    wire _4355;
    wire _4354;
    wire _4356;
    wire _4357;
    wire [31:0] _5387;
    wire _1135;
    wire [31:0] _5388;
    wire [31:0] _5389;
    wire [31:0] _319;
    wire _5355;
    wire _5356;
    wire [31:0] _5358;
    wire [30:0] _5352;
    wire [31:0] _5354;
    wire [31:0] _5359;
    wire [30:0] _5349;
    wire [31:0] _5351;
    wire [31:0] _5360;
    wire [31:0] _5361;
    wire [31:0] _5362;
    wire [31:0] _5363;
    wire [31:0] _5390;
    wire [31:0] _5391;
    wire [31:0] _5393;
    wire [31:0] _320;
    reg [31:0] g_crc;
    wire _4361;
    wire _4362;
    wire _4982;
    wire _4983;
    wire _5394;
    wire _5395;
    wire _5397;
    wire _5399;
    wire _321;
    reg g_last;
    wire _986;
    wire _983;
    wire _987;
    wire _5401;
    wire _5402;
    wire _5403;
    wire _5405;
    wire _322;
    reg g_prev;
    wire _980;
    wire _5406;
    wire _5407;
    wire _323;
    reg _976;
    wire _972;
    wire _5409;
    wire _5411;
    wire _5413;
    wire _324;
    reg _970;
    wire _966;
    wire _967;
    wire _971;
    wire _973;
    wire _977;
    wire _965;
    wire _981;
    wire _988;
    wire _989;
    wire _990;
    wire [15:0] _5424;
    wire [15:0] _5415;
    wire [15:0] _5416;
    wire [15:0] _5417;
    wire [15:0] _5418;
    wire [15:0] _5419;
    wire [15:0] _5425;
    wire [15:0] _5427;
    wire [15:0] _325;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _1188;
    wire _1195;
    wire [2:0] _5444;
    wire [2:0] _5445;
    wire [2:0] _5463;
    wire [2:0] _5465;
    wire [2:0] _326;
    reg [2:0] g_run;
    wire _962;
    wire [1:0] _328;
    wire _957;
    wire _958;
    wire _963;
    wire _2354;
    wire _2355;
    wire _2358;
    wire _929;
    wire _930;
    reg _926;
    wire _927;
    wire _919;
    wire _918;
    wire _917;
    wire _916;
    wire _915;
    wire _914;
    wire _913;
    wire _912;
    wire [2:0] _330;
    reg _920;
    reg _923;
    wire _928;
    wire _332;
    wire _931;
    wire _1183;
    wire _887;
    wire _888;
    wire _1180;
    wire _1179;
    wire _1181;
    wire _1184;
    wire _1185;
    wire _1186;
    wire _1177;
    wire _1176;
    wire _1178;
    wire _1187;
    wire _2359;
    wire _2365;
    wire _5466;
    wire _5467;
    wire _5468;
    wire _5472;
    wire _5124;
    wire _5474;
    wire _5137;
    wire _5135;
    wire _5138;
    wire _5139;
    wire _5476;
    wire _333;
    reg _4752;
    wire _5478;
    wire _334;
    wire _1172;
    wire _336;
    wire _1173;
    wire _1174;
    wire _1175;
    wire _5011;
    wire _5010;
    wire _5012;
    wire _5013;
    wire _5015;
    wire [15:0] _5489;
    wire [15:0] _5491;
    wire [15:0] _337;
    reg [15:0] g_ph;
    wire _883;
    wire _813;
    wire _812;
    wire _811;
    wire _810;
    wire _809;
    wire _808;
    wire _807;
    wire _806;
    reg _814;
    reg _817;
    wire _818;
    wire _837;
    wire _838;
    wire _886;
    wire [17:0] _877;
    wire _875;
    wire _876;
    wire [18:0] _878;
    wire [17:0] _873;
    wire [14:0] _864;
    wire [15:0] _865;
    reg [15:0] _868;
    wire [18:0] _870;
    wire _871;
    wire _872;
    wire [18:0] _874;
    wire _879;
    wire _5492;
    wire _5493;
    wire _5498;
    wire _5500;
    wire _338;
    reg g_hoff;
    wire _820;
    wire [16:0] _836;
    wire [18:0] _842;
    wire _843;
    wire _844;
    wire [18:0] _846;
    wire [17:0] _801;
    wire [18:0] _794;
    wire [15:0] _340;
    wire [14:0] _790;
    wire [18:0] _792;
    wire [18:0] _795;
    reg [18:0] _798;
    wire _799;
    wire _800;
    wire [18:0] _802;
    wire _847;
    wire _861;
    wire _786;
    wire _787;
    wire _784;
    wire _788;
    wire _862;
    wire _880;
    wire _882;
    wire _908;
    wire _780;
    wire _781;
    wire _778;
    wire _782;
    wire _775;
    reg _772;
    wire _765;
    wire _764;
    wire _763;
    wire _762;
    wire _761;
    wire _760;
    wire _759;
    wire _758;
    wire [2:0] _342;
    reg _766;
    reg _769;
    wire _773;
    wire _774;
    wire _776;
    wire _783;
    wire _911;
    wire _932;
    wire [1:0] _344;
    wire _940;
    wire _941;
    wire _346;
    wire _937;
    wire _348;
    wire _350;
    wire _934;
    wire _935;
    wire _936;
    wire _938;
    wire _942;
    wire _943;
    wire _948;
    wire [1:0] _5510;
    wire [1:0] _5562;
    wire _1170;
    wire [1:0] _5564;
    wire _5333;
    wire [1:0] _5571;
    wire _751;
    wire [1:0] _5578;
    wire _748;
    wire _749;
    wire [1:0] _5580;
    wire [1:0] _351;
    reg [1:0] g_mode;
    wire _756;
    wire _757;
    wire _933;
    wire _1136;
    wire _1150;
    wire _1159;
    wire g_rx_push;
    reg g_push_r;
    wire _1213;
    wire _1216;
    wire _5184;
    wire _5185;
    wire _5582;
    wire _5585;
    wire _352;
    reg _1134;
    wire _1219;
    wire _1218;
    wire _1220;
    wire _1098;
    wire _1099;
    wire _1092;
    wire [2:0] _1086;
    wire _1081;
    wire g_tx_bit_0;
    wire _1082;
    wire _1083;
    wire _1084;
    wire [2:0] _1087;
    wire _1089;
    wire _1090;
    wire _1055;
    wire _1091;
    wire _1093;
    reg _1096;
    wire _1048;
    wire g_rx_push_0;
    reg g_push_r_0;
    wire _1097;
    wire _1100;
    wire _4522;
    wire _354;
    wire _4523;
    wire _355;
    wire _3921;
    wire _3923;
    wire _5586;
    wire [5:0] _5592;
    reg [5:0] _5595;
    wire [5:0] _356;
    wire f_tx_empty;
    wire _2344;
    wire _2345;
    wire _2347;
    wire [7:0] _4793;
    wire [6:0] _5602;
    wire [7:0] _5603;
    wire [6:0] _5600;
    wire [7:0] _5601;
    wire [7:0] _5604;
    wire [7:0] _5605;
    wire [7:0] _5606;
    wire [7:0] _5607;
    wire [7:0] _5608;
    wire [7:0] _5596;
    wire [7:0] _5597;
    wire [7:0] _5598;
    wire [7:0] _5599;
    wire [7:0] _5609;
    wire [7:0] _357;
    reg [7:0] g_byte_0;
    wire [7:0] _4794;
    wire _4795;
    wire [7:0] _4803;
    wire _359;
    wire [7:0] _4804;
    wire _4805;
    wire [2:0] _5617;
    wire [5:0] _361;
    wire [5:0] _1039;
    wire _1040;
    wire _1041;
    wire [9:0] _1035;
    wire _1037;
    wire _1038;
    wire _1042;
    wire _1043;
    wire [2:0] _5618;
    wire [2:0] _5619;
    wire [2:0] _5620;
    wire [2:0] _5621;
    wire [2:0] _5611;
    wire [2:0] _5612;
    wire [2:0] _5613;
    wire [2:0] _5614;
    wire [2:0] _5615;
    wire [2:0] _5622;
    wire [2:0] _5624;
    wire [2:0] _362;
    reg [2:0] g_bitpos_0;
    reg _4813;
    wire _364;
    wire [31:0] _366;
    wire [30:0] _5677;
    wire [31:0] _5679;
    wire _5670;
    wire _5671;
    wire [31:0] _5673;
    wire [30:0] _5667;
    wire [31:0] _5669;
    wire [31:0] _5674;
    wire [5:0] _368;
    wire [5:0] _5663;
    wire _5664;
    wire _5665;
    wire [9:0] _5658;
    wire _5660;
    wire _5661;
    wire _370;
    wire _5657;
    wire _5662;
    wire _5666;
    wire [31:0] _5675;
    wire _1020;
    wire _1034;
    wire [31:0] _5676;
    wire [5:0] _372;
    wire [5:0] _5634;
    wire [5:0] _5635;
    wire [5:0] _5636;
    wire [5:0] _5637;
    wire [5:0] _5628;
    wire [5:0] _5629;
    wire [5:0] _5630;
    wire [5:0] _5631;
    wire [5:0] _5632;
    wire [5:0] _5638;
    wire [5:0] _5639;
    wire [5:0] _5641;
    wire [5:0] _373;
    reg [5:0] g_left_0;
    wire _1077;
    wire _1078;
    wire _4431;
    wire _4430;
    wire _4432;
    wire _4433;
    wire [31:0] _5680;
    wire _1019;
    wire [31:0] _5681;
    wire [31:0] _5682;
    wire [31:0] _375;
    wire _5648;
    wire _5649;
    wire [31:0] _5651;
    wire [30:0] _5645;
    wire [31:0] _5647;
    wire [31:0] _5652;
    wire [30:0] _5642;
    wire [31:0] _5644;
    wire [31:0] _5653;
    wire [31:0] _5654;
    wire [31:0] _5655;
    wire [31:0] _5656;
    wire [31:0] _5683;
    wire [31:0] _5684;
    wire [31:0] _5686;
    wire [31:0] _376;
    reg [31:0] g_crc_0;
    wire _4437;
    wire _4438;
    wire _4814;
    wire _4815;
    wire _5687;
    wire _5688;
    wire _5690;
    wire _5692;
    wire _377;
    reg g_last_0;
    wire _735;
    wire _732;
    wire _736;
    wire _5694;
    wire _5695;
    wire _5696;
    wire _5698;
    wire _378;
    reg g_prev_0;
    wire _729;
    wire _5699;
    wire _5700;
    wire _379;
    reg _725;
    wire _721;
    wire _5702;
    wire _5704;
    wire _5706;
    wire _380;
    reg _719;
    wire _715;
    wire _716;
    wire _720;
    wire _722;
    wire _726;
    wire _714;
    wire _730;
    wire _737;
    wire _738;
    wire _739;
    wire [15:0] _5717;
    wire [15:0] _5708;
    wire [15:0] _5709;
    wire [15:0] _5710;
    wire [15:0] _5711;
    wire [15:0] _5712;
    wire [15:0] _5718;
    wire [15:0] _5720;
    wire [15:0] _381;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _1072;
    wire _1079;
    wire [2:0] _5737;
    wire [2:0] _5738;
    wire [2:0] _5756;
    wire [2:0] _5758;
    wire [2:0] _382;
    reg [2:0] g_run_0;
    wire _711;
    wire [1:0] _384;
    wire _706;
    wire _707;
    wire _712;
    wire _2338;
    wire _2339;
    wire _2342;
    wire _678;
    wire _679;
    reg _675;
    wire _676;
    wire _668;
    wire _667;
    wire _666;
    wire _665;
    wire _664;
    wire _663;
    wire _662;
    wire _661;
    wire [2:0] _386;
    reg _669;
    reg _672;
    wire _677;
    wire _388;
    wire _680;
    wire _1067;
    wire _636;
    wire _637;
    wire _1064;
    wire _1063;
    wire _1065;
    wire _1068;
    wire _1069;
    wire _1070;
    wire _1061;
    wire _1060;
    wire _1062;
    wire _1071;
    wire _2343;
    wire _2349;
    wire _5759;
    wire _5760;
    wire _5761;
    wire _5765;
    wire _5767;
    wire _5769;
    wire _389;
    reg _4729;
    wire _5771;
    wire _390;
    wire _1056;
    wire _1057;
    wire _1058;
    wire _1059;
    wire _4843;
    wire _4842;
    wire _4844;
    wire _4845;
    wire _4847;
    wire [15:0] _5782;
    wire [15:0] _5784;
    wire [15:0] _391;
    reg [15:0] g_ph_0;
    wire _632;
    wire _561;
    wire _560;
    wire _559;
    wire _558;
    wire _557;
    wire _556;
    wire _555;
    wire [7:0] _393;
    reg [7:0] _553;
    wire _554;
    reg _562;
    reg _565;
    wire _566;
    wire _586;
    wire _587;
    wire _635;
    wire [17:0] _626;
    wire _624;
    wire _625;
    wire [18:0] _627;
    wire [17:0] _622;
    wire [14:0] _613;
    wire [15:0] _614;
    reg [15:0] _617;
    wire gnd;
    wire [18:0] _619;
    wire _620;
    wire _621;
    wire [18:0] _623;
    wire _628;
    wire _5785;
    wire _5786;
    wire _5791;
    wire _5793;
    wire _394;
    reg g_hoff_0;
    wire _568;
    wire [16:0] _585;
    wire [18:0] _591;
    wire _592;
    wire _593;
    wire [18:0] _595;
    wire [17:0] _546;
    wire [18:0] _539;
    wire [15:0] _396;
    wire [14:0] _535;
    wire [18:0] _537;
    wire [18:0] _540;
    reg [18:0] _543;
    wire _544;
    wire _545;
    wire [18:0] _547;
    wire _596;
    wire _610;
    wire _531;
    wire _532;
    wire _529;
    wire _533;
    wire _611;
    wire _629;
    wire _631;
    wire _657;
    wire [1:0] _398;
    wire _525;
    wire _526;
    wire _527;
    wire _520;
    reg _517;
    wire _510;
    wire _509;
    wire _508;
    wire _507;
    wire _506;
    wire _505;
    wire _504;
    wire _503;
    wire [2:0] _400;
    reg _511;
    reg _514;
    wire _518;
    wire _519;
    wire _521;
    wire _528;
    wire _660;
    wire _402;
    wire _681;
    wire _498;
    wire _499;
    wire _682;
    wire [1:0] _5855;
    wire _1054;
    wire [1:0] _5857;
    wire _5626;
    wire [1:0] _5864;
    wire _493;
    wire [1:0] _5871;
    wire _490;
    wire _491;
    wire [1:0] _5873;
    wire [1:0] _403;
    reg [1:0] g_mode_0;
    wire _523;
    wire _2386;
    wire _4942;
    wire _5879;
    wire _4938;
    wire [2:0] _3559;
    wire [2:0] _3558;
    wire [2:0] _3557;
    wire [2:0] _3556;
    reg [2:0] f_w_tx_pin;
    wire _3552;
    wire _3551;
    wire _3550;
    wire _3549;
    reg _3553;
    wire _5874;
    wire _5875;
    wire [2:0] _5877;
    wire [2:0] _404;
    wire _4936;
    wire _4939;
    wire _4940;
    wire _5881;
    wire _405;
    reg _4724;
    wire _407;
    wire _4720;
    wire _409;
    wire _4721;
    wire _4725;
    wire _4726;
    wire _4731;
    wire _4736;
    wire f_pkt_tx_req0;
    wire _4943;
    wire _4718;
    wire _2495;
    wire _2499;
    wire _4717;
    wire _4719;
    wire f_pkt_g0;
    wire _5882;
    wire _5884;
    wire _5886;
    wire _411;
    wire f_spec_we;
    wire _5888;
    wire _412;
    reg _2491;
    wire f_rmw_go;
    wire [11:0] _5115;
    wire [7:0] _5889;
    wire _2497;
    wire _414;
    wire _2496;
    wire f_store_we;
    wire [7:0] _5890;
    wire [7:0] _5892;
    wire _2493;
    wire f_fetch_rd;
    wire [7:0] _5895;
    wire [127:0] _5981;
    reg [127:0] _5988;
    wire [127:0] _415;
    wire _5991;
    wire [127:0] _5992;
    wire _5989;
    wire [127:0] _5993;
    wire [127:0] _416;
    reg [127:0] _1277;
    wire [7:0] _1338;
    wire _1336;
    wire _1337;
    wire [7:0] _1340;
    wire _1341;
    wire [2:0] _1380;
    wire _1407;
    wire [2:0] _1408;
    wire _1463;
    wire [2:0] _1464;
    wire _1575;
    wire [2:0] _1576;
    reg [2:0] f_adjage0;
    reg [2:0] _4595;
    wire [2:0] _4597;
    wire [15:0] _6008;
    wire [15:0] _6005;
    wire _6001;
    wire _6002;
    wire [8:0] _1369;
    wire _1370;
    wire [5:0] _1367;
    wire [5:0] _1366;
    wire _1368;
    wire [8:0] _5994;
    wire [8:0] _5995;
    wire [8:0] _5997;
    wire [8:0] _417;
    reg [8:0] _1362;
    wire [2:0] _1363;
    wire _1365;
    wire [1:0] _1359;
    reg f_tick;
    wire _6003;
    wire [15:0] _6006;
    wire _5998;
    wire _5999;
    wire [15:0] _6009;
    wire [15:0] _6011;
    wire [15:0] _418;
    reg [15:0] _1319;
    wire [1:0] _1762;
    reg [15:0] _1763;
    wire _1765;
    wire _1847;
    wire [1:0] _1302;
    wire [3:0] _1303;
    wire [7:0] _1304;
    wire [111:0] _1730;
    wire [7:0] f_chgmask3;
    wire [111:0] _1724;
    wire [7:0] f_chgmask2;
    wire [7:0] f_chgmask0;
    reg [7:0] _6017;
    wire [7:0] _6018;
    wire [7:0] _6019;
    wire [7:0] f_watch;
    wire [7:0] _6014;
    wire [7:0] _6015;
    wire [7:0] _6020;
    wire _420;
    wire _6012;
    wire [7:0] _6021;
    reg [7:0] _6024;
    wire [7:0] f_kept;
    wire [7:0] _1305;
    reg [7:0] _1299;
    wire [7:0] f_chg_now;
    wire _6026;
    wire [7:0] _6028;
    wire _6025;
    wire [7:0] _6029;
    wire [7:0] _6031;
    wire [7:0] _422;
    reg [7:0] f_changed;
    wire [7:0] _1301;
    wire [7:0] f_changed_all;
    wire [7:0] _1756;
    wire _1758;
    wire _1759;
    wire [7:0] f_chgmask1;
    wire _1755;
    wire _1760;
    wire [7:0] _1749;
    wire [7:0] _1747;
    wire vdd;
    wire _424;
    wire _426;
    wire [7:0] _428;
    reg [7:0] _502;
    reg [7:0] _1283;
    wire [7:0] _1748;
    wire [7:0] _1750;
    wire _1752;
    wire [111:0] _1718;
    wire f_valid1;
    wire _1753;
    wire _1761;
    wire _1848;
    wire _1858;
    wire _1897;
    wire _1898;
    wire _1902;
    wire f_fire1;
    wire [1:0] _2226;
    wire [1:0] f_winner;
    reg [2:0] _4582;
    wire [2:0] f_a_rst;
    wire _6032;
    wire _1262;
    wire f_in_fetch;
    wire f_entry_now;
    wire f_act_en;
    wire _6033;
    wire [15:0] _6043;
    wire [15:0] _6045;
    wire [15:0] _429;
    reg [15:0] f_clk0;
    wire [1:0] _2582;
    reg [15:0] _2583;
    wire [15:0] _2581;
    wire _2584;
    wire [63:0] _1358;
    wire _2579;
    wire _2577;
    wire _2578;
    wire _2580;
    wire _2585;
    wire _2590;
    wire _2598;
    wire f_viol_now;
    wire [2:0] _6051;
    wire [2:0] _6054;
    wire _6047;
    wire [2:0] _6055;
    wire _6046;
    wire [2:0] _6058;
    wire [2:0] _6060;
    wire [2:0] _430;
    reg [2:0] f_beat;
    wire _6063;
    wire [127:0] _6064;
    wire _6061;
    wire [127:0] _6065;
    wire [127:0] _431;
    reg [127:0] _1268;
    wire [511:0] _1278;
    wire [111:0] _1279;
    wire f_valid0;
    wire _1290;
    wire _1312;
    wire _1606;
    wire _1656;
    wire _1703;
    wire f_in_eval;
    wire _1704;
    wire _1713;
    wire f_fire0;
    wire _1904;
    wire _2062;
    wire _2220;
    wire [1:0] _6084;
    wire _6069;
    wire [1:0] _6071;
    wire _6067;
    wire [1:0] _6085;
    wire _6066;
    wire [1:0] _6088;
    wire _433;
    wire [1:0] _6090;
    wire [1:0] _6092;
    wire [1:0] _434;
    reg [1:0] _1255;
    wire _2390;
    wire _436;
    wire _3672;
    wire _3674;
    wire _6094;
    wire _6104;
    wire _437;
    reg f_sweeping;
    wire _6117;
    wire _438;
    reg f_image_valid;
    wire _440;
    wire _2467;
    wire _2468;
    wire [7:0] _6150;
    wire [7:0] _441;
    reg [7:0] f_pout;
    wire _3597;
    wire [23:0] _443;
    wire [2:0] _3593;
    reg _3604;
    wire [7:0] _3668;
    wire [7:0] _6152;
    assign _461 = { _457,
                    _460 };
    assign _466 = 8'b00000000;
    assign _488 = _464 ? _487 : _467;
    assign _5 = _488;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _467 <= _466;
        else
            _467 <= _5;
    end
    assign _699 = 3'b000;
    assign _740 = 3'b001;
    assign _741 = _739 ? _740 : _704;
    assign _702 = 3'b100;
    assign _701 = 3'b010;
    assign _703 = f_lane0_out ? _702 : _701;
    assign _704 = _697 ? _703 : _700;
    assign _742 = _682 ? _741 : _704;
    assign _744 = _493 ? _699 : _742;
    assign _746 = _491 ? _699 : _744;
    assign _8 = _746;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _700 <= _699;
        else
            _700 <= _8;
    end
    assign _1017 = { _531,
                     _1010,
                     _1013,
                     _1016,
                     gnd,
                     _700 };
    assign _992 = _990 ? _740 : _955;
    assign _954 = f_lane1_out ? _702 : _701;
    assign _955 = _948 ? _954 : _951;
    assign _993 = _933 ? _992 : _955;
    assign _995 = _751 ? _699 : _993;
    assign _997 = _749 ? _699 : _995;
    assign _9 = _997;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _951 <= _699;
        else
            _951 <= _9;
    end
    assign _1007 = { _786,
                     _1000,
                     _1003,
                     _1006,
                     gnd,
                     _951 };
    assign _1018 = { _1007,
                     _1017 };
    assign _1127 = 8'b00000001;
    assign _1128 = _1122 + _1127;
    assign _1123 = 8'b11111111;
    assign _1124 = _1122 == _1123;
    assign _1125 = ~ _1124;
    assign _1116 = ~ g_rx_push_0;
    assign _1113 = _1087 == _699;
    assign _1114 = ~ _1113;
    assign _1110 = _498 | _531;
    assign _1107 = ~ _1054;
    assign _1108 = _491 & _1107;
    assign _1109 = _1108 & _407;
    assign _1111 = _1109 & _1110;
    assign _1115 = _1111 & _1114;
    assign _1117 = _1115 & _1116;
    assign _1106 = _1100 & _1105;
    assign _1118 = _1106 | _1117;
    assign _1119 = _1118 | _39;
    assign _1126 = _1119 & _1125;
    assign _1129 = _1126 ? _1128 : _1122;
    assign _1131 = _16 ? _466 : _1129;
    assign _11 = _1131;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1122 <= _466;
        else
            _1122 <= _11;
    end
    assign _1246 = _1240 + _1127;
    assign _1242 = _1240 == _1123;
    assign _1243 = ~ _1242;
    assign _1234 = ~ g_rx_push;
    assign _1231 = _1203 == _699;
    assign _1232 = ~ _1231;
    assign _1228 = _756 | _786;
    assign _1225 = ~ _1170;
    assign _1226 = _749 & _1225;
    assign _1227 = _1226 & _350;
    assign _1229 = _1227 & _1228;
    assign _1233 = _1229 & _1232;
    assign _1235 = _1233 & _1234;
    assign _1105 = _354 ? _1104 : _1102;
    assign _1223 = _1220 & _1105;
    assign _1224 = _1222 | _1223;
    assign _1236 = _1224 | _1235;
    assign _1237 = _1236 | _38;
    assign _1244 = _1237 & _1243;
    assign _1247 = _1244 ? _1246 : _1240;
    assign _1249 = _16 ? _466 : _1247;
    assign _12 = _1249;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1240 <= _466;
        else
            _1240 <= _12;
    end
    assign _2278 = _2272 + _1127;
    assign _2274 = _2272 == _1123;
    assign _2275 = ~ _2274;
    assign _2268 = _2265 & _1102;
    assign _2269 = _2267 | _2268;
    assign _2276 = _2269 & _2275;
    assign _2279 = _2276 ? _2278 : _2272;
    assign _2281 = _16 ? _466 : _2279;
    assign _13 = _2281;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2272 <= _466;
        else
            _2272 <= _13;
    end
    assign _2293 = _2287 + _1127;
    assign _2289 = _2287 == _1123;
    assign _2290 = ~ _2289;
    assign _2291 = _2284 & _2290;
    assign _2294 = _2291 ? _2293 : _2287;
    assign _2296 = _16 ? _466 : _2294;
    assign _14 = _2296;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2287 <= _466;
        else
            _2287 <= _14;
    end
    assign _2320 = _2314 + _1127;
    assign _2316 = _2314 == _1123;
    assign _2317 = ~ _2316;
    assign _2318 = _2311 & _2317;
    assign _2321 = _2318 ? _2320 : _2314;
    assign _16 = host_drop_clear;
    assign _2323 = _16 ? _466 : _2321;
    assign _17 = _2323;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2314 <= _466;
        else
            _2314 <= _17;
    end
    assign _2324 = { _2314,
                     _2287,
                     _2272,
                     _1240,
                     _1122 };
    assign _2373 = 1'b0;
    assign _2375 = 1'b1;
    assign _2337 = f_act_en & _2336;
    assign _2371 = _2337 & _2370;
    assign _2376 = _2371 ? _2375 : _2374;
    assign _2378 = _31 ? _2373 : _2376;
    assign _19 = _2378;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2374 <= _2373;
        else
            _2374 <= _19;
    end
    assign _2387 = { _2385,
                     _2386 };
    assign _2460 = _2456 ? _2448 : _2459;
    assign _2462 = _31 ? _699 : _2460;
    assign _24 = _2462;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2459 <= _699;
        else
            _2459 <= _24;
    end
    assign _2455 = ~ _2454;
    assign _2445 = _2392 ? _740 : _701;
    assign _2441 = 3'b011;
    assign _2442 = _2408 ? _2441 : _702;
    assign _2446 = _2403 ? _2445 : _2442;
    assign _2437 = 3'b101;
    assign _2436 = 3'b110;
    assign _2438 = _2422 ? _2437 : _2436;
    assign _2435 = 3'b111;
    assign _2439 = _2424 ? _2438 : _2435;
    assign _2447 = _2418 ? _2446 : _2439;
    assign _2423 = _239 & _354;
    assign _2419 = _414 | _56;
    assign _2420 = _2419 | _29;
    assign _2421 = _2420 | _212;
    assign _2422 = f_sweeping & _2421;
    assign _2424 = _2422 | _2423;
    assign _2432 = _2424 | _2431;
    assign _2414 = f_image_valid & _2413;
    assign _2415 = ~ _2414;
    assign _2416 = _440 & _2415;
    assign _2406 = _27[1:1];
    assign _2407 = _2406 & _2385;
    assign _27 = host_lane_we;
    assign _2404 = _27[0:0];
    assign _2405 = _2404 & _2386;
    assign _2408 = _2405 | _2407;
    assign _2417 = _2408 | _2416;
    assign _2400 = _2300 | _2399;
    assign _2396 = _56 & _2390;
    assign _2401 = _2396 & _2400;
    assign _2394 = ~ _2390;
    assign _29 = host_cov_re;
    assign _2393 = _56 | _29;
    assign _2395 = _2393 & _2394;
    assign _2402 = _2395 | _2401;
    assign _2391 = ~ _2390;
    assign _2388 = _414 | _411;
    assign _2392 = _2388 & _2391;
    assign _2403 = _2392 | _2402;
    assign _2418 = _2403 | _2417;
    assign _2433 = _2418 | _2432;
    assign _2448 = _2433 ? _2447 : _699;
    assign _2450 = _2448 == _699;
    assign _2451 = ~ _2450;
    assign _2456 = _2451 & _2455;
    assign _2464 = _2456 ? _2375 : _2454;
    assign _31 = host_err_clear;
    assign _2466 = _31 ? _2373 : _2464;
    assign _32 = _2466;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2454 <= _2373;
        else
            _2454 <= _32;
    end
    assign _2309 = _2305 == _2308;
    assign _2310 = ~ _2309;
    assign _2301 = _2297 & _2300;
    assign _2311 = _2301 & _2310;
    assign _2473 = _2311 ? _2375 : _2471;
    assign _2475 = _2468 ? _2373 : _2473;
    assign _34 = _2475;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2471 <= _2373;
        else
            _2471 <= _34;
    end
    assign _2284 = _291 & _2283;
    assign _2480 = _2284 ? _2375 : _2478;
    assign _2482 = _2468 ? _2373 : _2480;
    assign _36 = _2482;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2478 <= _2373;
        else
            _2478 <= _36;
    end
    assign _2521 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _2521;
    assign _38 = f_pkt_drop1;
    assign _2545 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _2545;
    assign _39 = f_pkt_drop0;
    assign _2552 = _39 | _38;
    assign _2550 = _355 & _1104;
    assign _2266 = ~ _2265;
    assign _2259 = f_eng_wait & f_eng_push;
    assign _2267 = _2259 & _2266;
    assign _1221 = ~ _1220;
    assign _1217 = _1134 & _1216;
    assign _1222 = _1217 & _1221;
    assign _2547 = _1222 | _2267;
    assign _40 = _2547;
    assign _2548 = f_rx_push & _1102;
    assign _2549 = _2548 | _40;
    assign _2551 = _2549 | _2550;
    assign _2553 = _2551 | _2552;
    assign _2558 = _2553 ? _2375 : _2556;
    assign _2560 = _2468 ? _2373 : _2558;
    assign _41 = _2560;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2556 <= _2373;
        else
            _2556 <= _41;
    end
    assign _2564 = _1358[61:61];
    assign _2565 = f_entry_now & _2564;
    assign _2570 = _2565 ? _2375 : _2568;
    assign _45 = host_irq_ack;
    assign _2572 = _45 ? _2373 : _2570;
    assign _2574 = _2468 ? _2373 : _2572;
    assign _46 = _2574;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2568 <= _2373;
        else
            _2568 <= _46;
    end
    assign _2603 = f_policy == _2602;
    assign _2605 = _2603 ? _2375 : _2563;
    assign _2601 = f_policy == _3509;
    assign _2607 = _2601 ? _2375 : _2605;
    assign _2608 = f_viol_now ? _2607 : _2563;
    assign _2609 = _2220 ? _2563 : _2608;
    assign _2576 = _1255 == _2687;
    assign _2610 = _2576 ? _2609 : _2563;
    assign _2612 = _2468 ? _2373 : _2610;
    assign _47 = _2612;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2563 <= _2373;
        else
            _2563 <= _47;
    end
    assign _2627 = ~ _2626;
    assign _49 = host_tx_wm;
    assign _2620 = { gnd,
                     _49 };
    assign _2621 = _2620 < _356;
    assign _2622 = ~ _2621;
    assign _51 = host_tx_wm_en;
    assign _2623 = _51 & _2622;
    assign _2615 = 5'b00001;
    assign _2613 = 5'b00000;
    assign _53 = host_rx_wm;
    assign _2614 = _53 == _2613;
    assign _2616 = _2614 ? _2615 : _53;
    assign _2617 = { gnd,
                     _2616 };
    assign _2618 = f_rx_rc < _2617;
    assign _2619 = ~ _2618;
    assign _2624 = _2619 | _2623;
    assign _2628 = _2624 | _2627;
    assign _2629 = _2628 | _2563;
    assign _2630 = _2629 | _2568;
    assign _2732 = ~ f_host_cov_we;
    assign _2731 = ~ _2399;
    assign _2733 = _2731 & _2732;
    assign _2730 = 32'b00000000000000000000000000000000;
    assign _2724 = ~ f_sweeping;
    assign _2722 = ~ _2300;
    assign _2720 = ~ _2399;
    assign _56 = host_cov_we;
    assign _2719 = _56 & _2390;
    assign _2721 = _2719 & _2720;
    assign _2723 = _2721 & _2722;
    assign f_host_cov_we = _2723 & _2724;
    assign _2726 = _2399 | f_host_cov_we;
    assign _2713 = _73[11:0];
    assign _2710 = _2703 < _2700;
    assign _2711 = _2685 & _2710;
    assign _2712 = _2711 ? _2700 : _2703;
    assign _2714 = _2712 < _2713;
    assign _2715 = _2714 ? _2713 : _2712;
    assign _2716 = _2696 ? _2712 : _2715;
    assign _2702 = 12'b000000000000;
    assign _2663 = 12'b111111111111;
    assign _2660 = _2658[11:0];
    assign _2657 = 13'b0000000000000;
    assign _2654 = 10'b0000000000;
    assign _2655 = { _2654,
                     _2651 };
    assign _2656 = _2647 - _2655;
    always @* begin
        case (f_winner)
        0:
            _2631 = f_adjage0;
        1:
            _2631 = f_adjage1;
        2:
            _2631 = f_adjage2;
        default:
            _2631 = f_adjage3;
        endcase
    end
    assign _57 = _2631;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2651 <= _699;
        else
            _2651 <= _57;
    end
    assign _2652 = { _2654,
                     _2651 };
    assign _2637 = 13'b1111111111111;
    assign _2636 = _2634[12:0];
    assign _2632 = 16'b0001111111111111;
    assign _2635 = _2632 < _2634;
    assign _2638 = _2635 ? _2637 : _2636;
    assign _58 = _2638;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2647 <= _2657;
        else
            _2647 <= _58;
    end
    assign _2653 = _2647 < _2652;
    assign _2658 = _2653 ? _2657 : _2656;
    assign _2644 = 13'b0111111111111;
    assign _2659 = _2644 < _2658;
    assign _2662 = _2659 ? _2663 : _2660;
    assign _2639 = 16'b1111111111111111;
    assign _2640 = _2634 == _2639;
    assign _59 = _2640;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2643 <= _2373;
        else
            _2643 <= _59;
    end
    assign _2664 = _2643 ? _2663 : _2662;
    assign _60 = _2664;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2703 <= _2702;
        else
            _2703 <= _60;
    end
    assign _2667 = _2634[11:0];
    always @* begin
        case (f_winner)
        0:
            _2633 = _1313;
        1:
            _2633 = _1762;
        2:
            _2633 = _1920;
        default:
            _2633 = _2078;
        endcase
    end
    always @* begin
        case (_2633)
        0:
            _2634 = f_clk0;
        1:
            _2634 = _1319;
        2:
            _2634 = _1322;
        default:
            _2634 = _1322;
        endcase
    end
    assign _2665 = 16'b0000111111111111;
    assign _2666 = _2665 < _2634;
    assign _2669 = _2666 ? _2663 : _2667;
    assign _61 = _2669;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2700 <= _2702;
        else
            _2700 <= _61;
    end
    assign _2704 = _2700 < _2703;
    assign _2705 = _2685 & _2704;
    assign _2706 = _2705 ? _2700 : _2703;
    assign _2697 = _73[23:12];
    assign _2707 = _2697 < _2706;
    assign _2708 = _2707 ? _2697 : _2706;
    assign _2696 = _2680 == _466;
    assign _2709 = _2696 ? _2706 : _2708;
    assign _2692 = _2690[7:0];
    assign _2687 = 2'b10;
    assign _2686 = 2'b01;
    assign _2671 = _2305 == _2308;
    assign _2670 = _2297 & _2300;
    assign _2672 = _2670 & _2671;
    assign _62 = _2672;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2685 <= _2373;
        else
            _2685 <= _62;
    end
    assign _2688 = _2685 ? _2687 : _2686;
    assign _2682 = 7'b0000000;
    assign _2689 = { _2682,
                     _2688 };
    assign _2680 = _73[31:24];
    assign _2681 = { gnd,
                     _2680 };
    assign _2690 = _2681 + _2689;
    assign _2691 = _2690[8:8];
    assign _2694 = _2691 ? _1123 : _2692;
    assign _2717 = { _2694,
                     _2709,
                     _2716 };
    assign _64 = host_cov_wdata;
    assign _2718 = _2399 ? _2717 : _64;
    always @(posedge _426) begin
        if (_2726)
            _2727[_2679] <= _2718;
    end
    assign _65 = _2308;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2678 <= _466;
        else
            _2678 <= _65;
    end
    assign _2305 = { _2304,
                     f_winner };
    assign _66 = _2305;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2308 <= _466;
        else
            _2308 <= _66;
    end
    assign _68 = host_cov_addr;
    assign _2675 = _2300 ? _2308 : _68;
    assign _2673 = ~ _2300;
    assign _70 = host_cover_en;
    assign _2297 = _2220 & _70;
    assign _2674 = _2297 & _2673;
    assign _71 = _2674;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2300 <= _2373;
        else
            _2300 <= _71;
    end
    assign _72 = _2300;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2399 <= _2373;
        else
            _2399 <= _72;
    end
    assign _2679 = _2399 ? _2678 : _2675;
    assign _2728 = _2727[_2679];
    always @(posedge _426) begin
        if (_2733)
            _2734 <= _2728;
    end
    assign _73 = _2734;
    assign _2735 = ~ f_sweeping;
    assign _2736 = _2390 & _2735;
    assign _2738 = _2736 ? _73 : _2730;
    assign _3286 = _2743 == _2435;
    assign _3287 = _2740 & _3286;
    assign _3284 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3288 <= _3284;
        else
            if (_3287)
                _3288 <= _94;
    end
    assign _3280 = _2743 == _2436;
    assign _3281 = _2740 & _3280;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3282 <= _3284;
        else
            if (_3281)
                _3282 <= _94;
    end
    assign _3274 = _2743 == _2437;
    assign _3275 = _2740 & _3274;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3276 <= _3284;
        else
            if (_3275)
                _3276 <= _94;
    end
    assign _3268 = _2743 == _702;
    assign _3269 = _2740 & _3268;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3270 <= _3284;
        else
            if (_3269)
                _3270 <= _94;
    end
    assign _3262 = _2743 == _2441;
    assign _3263 = _2740 & _3262;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3264 <= _3284;
        else
            if (_3263)
                _3264 <= _94;
    end
    assign _3256 = _2743 == _701;
    assign _3257 = _2740 & _3256;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3258 <= _3284;
        else
            if (_3257)
                _3258 <= _94;
    end
    assign _3250 = _2743 == _740;
    assign _3251 = _2740 & _3250;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3252 <= _3284;
        else
            if (_3251)
                _3252 <= _94;
    end
    assign _2745 = _2743 + _740;
    assign _2746 = _2740 ? _2745 : _2743;
    assign _76 = _2746;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2743 <= _699;
        else
            _2743 <= _76;
    end
    assign _3244 = _2743 == _699;
    assign _3245 = _2740 & _3244;
    assign _3214 = _3104 - _3209;
    assign _2754 = 29'b00000000000000000000000000000;
    assign _2756 = 29'b00000000000000000000000000001;
    assign _2757 = ts_hi_m1_n - _2756;
    assign _2750 = ts_reg[2:0];
    assign _2752 = _2750 == _2435;
    assign _2758 = _2752 ? _2757 : ts_hi_m1_n;
    assign _77 = _2758;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            ts_hi_m1_n <= _2754;
        else
            ts_hi_m1_n <= _77;
    end
    assign ts_hi_m1 = ~ ts_hi_m1_n;
    assign _3211 = ts_reg[31:3];
    assign _2776 = _2763 + _740;
    assign _2772 = _2763 == _2435;
    assign _2773 = ~ _2772;
    assign _2770 = _1707[0:0];
    assign _2774 = _2770 & _2773;
    assign _2777 = _2774 ? _2776 : _2763;
    assign _2767 = _1707[0:0];
    assign _2768 = ~ _2767;
    assign _2765 = f_changed[0:0];
    assign _2764 = f_chg_now[0:0];
    assign _2766 = _2764 & _2765;
    assign _2769 = _2766 & _2768;
    assign _2779 = _2769 ? _740 : _2777;
    assign _2760 = _1255 == _2686;
    assign _2780 = _2760 ? _2779 : _2763;
    assign _78 = _2780;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2763 <= _699;
        else
            _2763 <= _78;
    end
    assign _3202 = _1707[0:0];
    assign _3204 = _3202 ? _2763 : _699;
    assign _2797 = _2784 + _740;
    assign _2793 = _2784 == _2435;
    assign _2794 = ~ _2793;
    assign _2791 = _1707[1:1];
    assign _2795 = _2791 & _2794;
    assign _2798 = _2795 ? _2797 : _2784;
    assign _2788 = _1707[1:1];
    assign _2789 = ~ _2788;
    assign _2786 = f_changed[1:1];
    assign _2785 = f_chg_now[1:1];
    assign _2787 = _2785 & _2786;
    assign _2790 = _2787 & _2789;
    assign _2800 = _2790 ? _740 : _2798;
    assign _2781 = _1255 == _2686;
    assign _2801 = _2781 ? _2800 : _2784;
    assign _79 = _2801;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2784 <= _699;
        else
            _2784 <= _79;
    end
    assign _3199 = _1707[1:1];
    assign _3201 = _3199 ? _2784 : _699;
    assign _3205 = _3161 ? _3204 : _3201;
    assign _2818 = _2805 + _740;
    assign _2814 = _2805 == _2435;
    assign _2815 = ~ _2814;
    assign _2812 = _1707[2:2];
    assign _2816 = _2812 & _2815;
    assign _2819 = _2816 ? _2818 : _2805;
    assign _2809 = _1707[2:2];
    assign _2810 = ~ _2809;
    assign _2807 = f_changed[2:2];
    assign _2806 = f_chg_now[2:2];
    assign _2808 = _2806 & _2807;
    assign _2811 = _2808 & _2810;
    assign _2821 = _2811 ? _740 : _2819;
    assign _2802 = _1255 == _2686;
    assign _2822 = _2802 ? _2821 : _2805;
    assign _80 = _2822;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2805 <= _699;
        else
            _2805 <= _80;
    end
    assign _3195 = _1707[2:2];
    assign _3197 = _3195 ? _2805 : _699;
    assign _2839 = _2826 + _740;
    assign _2835 = _2826 == _2435;
    assign _2836 = ~ _2835;
    assign _2833 = _1707[3:3];
    assign _2837 = _2833 & _2836;
    assign _2840 = _2837 ? _2839 : _2826;
    assign _2830 = _1707[3:3];
    assign _2831 = ~ _2830;
    assign _2828 = f_changed[3:3];
    assign _2827 = f_chg_now[3:3];
    assign _2829 = _2827 & _2828;
    assign _2832 = _2829 & _2831;
    assign _2842 = _2832 ? _740 : _2840;
    assign _2823 = _1255 == _2686;
    assign _2843 = _2823 ? _2842 : _2826;
    assign _81 = _2843;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2826 <= _699;
        else
            _2826 <= _81;
    end
    assign _3192 = _1707[3:3];
    assign _3194 = _3192 ? _2826 : _699;
    assign _3198 = _3164 ? _3197 : _3194;
    assign _3206 = _3163 ? _3205 : _3198;
    assign _2860 = _2847 + _740;
    assign _2856 = _2847 == _2435;
    assign _2857 = ~ _2856;
    assign _2854 = _1707[4:4];
    assign _2858 = _2854 & _2857;
    assign _2861 = _2858 ? _2860 : _2847;
    assign _2851 = _1707[4:4];
    assign _2852 = ~ _2851;
    assign _2849 = f_changed[4:4];
    assign _2848 = f_chg_now[4:4];
    assign _2850 = _2848 & _2849;
    assign _2853 = _2850 & _2852;
    assign _2863 = _2853 ? _740 : _2861;
    assign _2844 = _1255 == _2686;
    assign _2864 = _2844 ? _2863 : _2847;
    assign _82 = _2864;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2847 <= _699;
        else
            _2847 <= _82;
    end
    assign _3187 = _1707[4:4];
    assign _3189 = _3187 ? _2847 : _699;
    assign _2881 = _2868 + _740;
    assign _2877 = _2868 == _2435;
    assign _2878 = ~ _2877;
    assign _2875 = _1707[5:5];
    assign _2879 = _2875 & _2878;
    assign _2882 = _2879 ? _2881 : _2868;
    assign _2872 = _1707[5:5];
    assign _2873 = ~ _2872;
    assign _2870 = f_changed[5:5];
    assign _2869 = f_chg_now[5:5];
    assign _2871 = _2869 & _2870;
    assign _2874 = _2871 & _2873;
    assign _2884 = _2874 ? _740 : _2882;
    assign _2865 = _1255 == _2686;
    assign _2885 = _2865 ? _2884 : _2868;
    assign _83 = _2885;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2868 <= _699;
        else
            _2868 <= _83;
    end
    assign _3184 = _1707[5:5];
    assign _3186 = _3184 ? _2868 : _699;
    assign _3190 = _3168 ? _3189 : _3186;
    assign _2902 = _2889 + _740;
    assign _2898 = _2889 == _2435;
    assign _2899 = ~ _2898;
    assign _2896 = _1707[6:6];
    assign _2900 = _2896 & _2899;
    assign _2903 = _2900 ? _2902 : _2889;
    assign _2893 = _1707[6:6];
    assign _2894 = ~ _2893;
    assign _2891 = f_changed[6:6];
    assign _2890 = f_chg_now[6:6];
    assign _2892 = _2890 & _2891;
    assign _2895 = _2892 & _2894;
    assign _2905 = _2895 ? _740 : _2903;
    assign _2886 = _1255 == _2686;
    assign _2906 = _2886 ? _2905 : _2889;
    assign _84 = _2906;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2889 <= _699;
        else
            _2889 <= _84;
    end
    assign _3180 = _1707[6:6];
    assign _3182 = _3180 ? _2889 : _699;
    assign _2923 = _2910 + _740;
    assign _2919 = _2910 == _2435;
    assign _2920 = ~ _2919;
    assign _2917 = _1707[7:7];
    assign _2921 = _2917 & _2920;
    assign _2924 = _2921 ? _2923 : _2910;
    assign _2914 = _1707[7:7];
    assign _2915 = ~ _2914;
    assign _2912 = f_changed[7:7];
    assign _2911 = f_chg_now[7:7];
    assign _2913 = _2911 & _2912;
    assign _2916 = _2913 & _2915;
    assign _2926 = _2916 ? _740 : _2924;
    assign _2907 = _1255 == _2686;
    assign _2927 = _2907 ? _2926 : _2910;
    assign _85 = _2927;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2910 <= _699;
        else
            _2910 <= _85;
    end
    assign _3177 = _1707[7:7];
    assign _3179 = _3177 ? _2910 : _699;
    assign _3183 = _3171 ? _3182 : _3179;
    assign _3191 = _3170 ? _3190 : _3183;
    assign _3207 = _3167 ? _3206 : _3191;
    assign _3172 = _1736[7:7];
    assign _3171 = _1736[6:6];
    assign _3173 = _3171 | _3172;
    assign _3169 = _1736[5:5];
    assign _3168 = _1736[4:4];
    assign _3170 = _3168 | _3169;
    assign _3174 = _3170 | _3173;
    assign _3165 = _1736[3:3];
    assign _3164 = _1736[2:2];
    assign _3166 = _3164 | _3165;
    assign _3162 = _1736[1:1];
    assign _3161 = _1736[0:0];
    assign _3163 = _3161 | _3162;
    assign _3167 = _3163 | _3166;
    assign _3175 = _3167 | _3174;
    assign _3208 = _3175 ? _3207 : _699;
    assign _2945 = _2932 + _740;
    assign _2941 = _2932 == _2435;
    assign _2942 = ~ _2941;
    assign _2939 = f_changed[0:0];
    assign _2943 = _2939 & _2942;
    assign _2946 = _2943 ? _2945 : _2932;
    assign _2936 = f_changed[0:0];
    assign _2937 = ~ _2936;
    assign _2935 = f_chg_now[0:0];
    assign _2938 = _2935 & _2937;
    assign _2948 = _2938 ? _740 : _2946;
    assign _2929 = _1255 == _2687;
    assign _2934 = _2929 ? _699 : _2932;
    assign _2928 = _1255 == _2686;
    assign _2949 = _2928 ? _2948 : _2934;
    assign _86 = _2949;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2932 <= _699;
        else
            _2932 <= _86;
    end
    assign _3150 = f_watch[0:0];
    assign _3149 = f_changed[0:0];
    assign _3151 = _3149 & _3150;
    assign _3153 = _3151 ? _2932 : _699;
    assign _2967 = _2954 + _740;
    assign _2963 = _2954 == _2435;
    assign _2964 = ~ _2963;
    assign _2961 = f_changed[1:1];
    assign _2965 = _2961 & _2964;
    assign _2968 = _2965 ? _2967 : _2954;
    assign _2958 = f_changed[1:1];
    assign _2959 = ~ _2958;
    assign _2957 = f_chg_now[1:1];
    assign _2960 = _2957 & _2959;
    assign _2970 = _2960 ? _740 : _2968;
    assign _2951 = _1255 == _2687;
    assign _2956 = _2951 ? _699 : _2954;
    assign _2950 = _1255 == _2686;
    assign _2971 = _2950 ? _2970 : _2956;
    assign _87 = _2971;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2954 <= _699;
        else
            _2954 <= _87;
    end
    assign _3145 = f_watch[1:1];
    assign _3144 = f_changed[1:1];
    assign _3146 = _3144 & _3145;
    assign _3148 = _3146 ? _2954 : _699;
    assign _3154 = _3148 < _3153;
    assign _3155 = _3154 ? _3153 : _3148;
    assign _2989 = _2976 + _740;
    assign _2985 = _2976 == _2435;
    assign _2986 = ~ _2985;
    assign _2983 = f_changed[2:2];
    assign _2987 = _2983 & _2986;
    assign _2990 = _2987 ? _2989 : _2976;
    assign _2980 = f_changed[2:2];
    assign _2981 = ~ _2980;
    assign _2979 = f_chg_now[2:2];
    assign _2982 = _2979 & _2981;
    assign _2992 = _2982 ? _740 : _2990;
    assign _2973 = _1255 == _2687;
    assign _2978 = _2973 ? _699 : _2976;
    assign _2972 = _1255 == _2686;
    assign _2993 = _2972 ? _2992 : _2978;
    assign _88 = _2993;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2976 <= _699;
        else
            _2976 <= _88;
    end
    assign _3138 = f_watch[2:2];
    assign _3137 = f_changed[2:2];
    assign _3139 = _3137 & _3138;
    assign _3141 = _3139 ? _2976 : _699;
    assign _3011 = _2998 + _740;
    assign _3007 = _2998 == _2435;
    assign _3008 = ~ _3007;
    assign _3005 = f_changed[3:3];
    assign _3009 = _3005 & _3008;
    assign _3012 = _3009 ? _3011 : _2998;
    assign _3002 = f_changed[3:3];
    assign _3003 = ~ _3002;
    assign _3001 = f_chg_now[3:3];
    assign _3004 = _3001 & _3003;
    assign _3014 = _3004 ? _740 : _3012;
    assign _2995 = _1255 == _2687;
    assign _3000 = _2995 ? _699 : _2998;
    assign _2994 = _1255 == _2686;
    assign _3015 = _2994 ? _3014 : _3000;
    assign _89 = _3015;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2998 <= _699;
        else
            _2998 <= _89;
    end
    assign _3133 = f_watch[3:3];
    assign _3132 = f_changed[3:3];
    assign _3134 = _3132 & _3133;
    assign _3136 = _3134 ? _2998 : _699;
    assign _3142 = _3136 < _3141;
    assign _3143 = _3142 ? _3141 : _3136;
    assign _3156 = _3143 < _3155;
    assign _3157 = _3156 ? _3155 : _3143;
    assign _3033 = _3020 + _740;
    assign _3029 = _3020 == _2435;
    assign _3030 = ~ _3029;
    assign _3027 = f_changed[4:4];
    assign _3031 = _3027 & _3030;
    assign _3034 = _3031 ? _3033 : _3020;
    assign _3024 = f_changed[4:4];
    assign _3025 = ~ _3024;
    assign _3023 = f_chg_now[4:4];
    assign _3026 = _3023 & _3025;
    assign _3036 = _3026 ? _740 : _3034;
    assign _3017 = _1255 == _2687;
    assign _3022 = _3017 ? _699 : _3020;
    assign _3016 = _1255 == _2686;
    assign _3037 = _3016 ? _3036 : _3022;
    assign _90 = _3037;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3020 <= _699;
        else
            _3020 <= _90;
    end
    assign _3124 = f_watch[4:4];
    assign _3123 = f_changed[4:4];
    assign _3125 = _3123 & _3124;
    assign _3127 = _3125 ? _3020 : _699;
    assign _3055 = _3042 + _740;
    assign _3051 = _3042 == _2435;
    assign _3052 = ~ _3051;
    assign _3049 = f_changed[5:5];
    assign _3053 = _3049 & _3052;
    assign _3056 = _3053 ? _3055 : _3042;
    assign _3046 = f_changed[5:5];
    assign _3047 = ~ _3046;
    assign _3045 = f_chg_now[5:5];
    assign _3048 = _3045 & _3047;
    assign _3058 = _3048 ? _740 : _3056;
    assign _3039 = _1255 == _2687;
    assign _3044 = _3039 ? _699 : _3042;
    assign _3038 = _1255 == _2686;
    assign _3059 = _3038 ? _3058 : _3044;
    assign _91 = _3059;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3042 <= _699;
        else
            _3042 <= _91;
    end
    assign _3119 = f_watch[5:5];
    assign _3118 = f_changed[5:5];
    assign _3120 = _3118 & _3119;
    assign _3122 = _3120 ? _3042 : _699;
    assign _3128 = _3122 < _3127;
    assign _3129 = _3128 ? _3127 : _3122;
    assign _3077 = _3064 + _740;
    assign _3073 = _3064 == _2435;
    assign _3074 = ~ _3073;
    assign _3071 = f_changed[6:6];
    assign _3075 = _3071 & _3074;
    assign _3078 = _3075 ? _3077 : _3064;
    assign _3068 = f_changed[6:6];
    assign _3069 = ~ _3068;
    assign _3067 = f_chg_now[6:6];
    assign _3070 = _3067 & _3069;
    assign _3080 = _3070 ? _740 : _3078;
    assign _3061 = _1255 == _2687;
    assign _3066 = _3061 ? _699 : _3064;
    assign _3060 = _1255 == _2686;
    assign _3081 = _3060 ? _3080 : _3066;
    assign _92 = _3081;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3064 <= _699;
        else
            _3064 <= _92;
    end
    assign _3112 = f_watch[6:6];
    assign _3111 = f_changed[6:6];
    assign _3113 = _3111 & _3112;
    assign _3115 = _3113 ? _3064 : _699;
    assign _3099 = _3086 + _740;
    assign _3095 = _3086 == _2435;
    assign _3096 = ~ _3095;
    assign _3093 = f_changed[7:7];
    assign _3097 = _3093 & _3096;
    assign _3100 = _3097 ? _3099 : _3086;
    assign _3090 = f_changed[7:7];
    assign _3091 = ~ _3090;
    assign _3089 = f_chg_now[7:7];
    assign _3092 = _3089 & _3091;
    assign _3102 = _3092 ? _740 : _3100;
    assign _3083 = _1255 == _2687;
    assign _3088 = _3083 ? _699 : _3086;
    assign _3082 = _1255 == _2686;
    assign _3103 = _3082 ? _3102 : _3088;
    assign _93 = _3103;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3086 <= _699;
        else
            _3086 <= _93;
    end
    assign _3107 = f_watch[7:7];
    assign _3106 = f_changed[7:7];
    assign _3108 = _3106 & _3107;
    assign _3110 = _3108 ? _3086 : _699;
    assign _3116 = _3110 < _3115;
    assign _3117 = _3116 ? _3115 : _3110;
    assign _3130 = _3117 < _3129;
    assign _3131 = _3130 ? _3129 : _3117;
    assign _3158 = _3131 < _3157;
    assign _3159 = _3158 ? _3157 : _3131;
    assign _3160 = f_unexp_now ? _3159 : _699;
    assign _3209 = f_amb_now ? _3208 : _3160;
    assign _3104 = ts_reg[2:0];
    assign _3210 = _3104 < _3209;
    assign _3213 = _3210 ? ts_hi_m1 : _3211;
    assign _3215 = { _3213,
                     _3214 };
    assign _3219 = { _3215,
                     _2304,
                     _3218,
                     _1283 };
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3222 <= _3284;
        else
            _3222 <= _3219;
    end
    assign _94 = _3222;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3246 <= _3284;
        else
            if (_3245)
                _3246 <= _94;
    end
    assign _3239 = _3237 + _740;
    assign _2625 = 4'b0000;
    assign _3228 = 4'b0001;
    assign _3229 = _95 + _3228;
    assign _3227 = _95 - _3228;
    assign _3230 = _2740 ? _3229 : _3227;
    assign _2282 = 4'b1000;
    assign _2283 = _95 == _2282;
    assign _2739 = ~ _2283;
    assign _2740 = _291 & _2739;
    assign _3225 = _2740 ^ _3224;
    assign _3231 = _3225 ? _3230 : _95;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3234 <= _2625;
        else
            _3234 <= _3231;
    end
    assign _95 = _3234;
    assign _2626 = _95 == _2625;
    assign _3223 = ~ _2626;
    assign _97 = host_vlog_pop;
    assign _3224 = _97 & _3223;
    assign _3240 = _3224 ? _3239 : _3237;
    assign _98 = _3240;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3237 <= _699;
        else
            _3237 <= _98;
    end
    always @* begin
        case (_3237)
        0:
            _3289 = _3246;
        1:
            _3289 = _3252;
        2:
            _3289 = _3258;
        3:
            _3289 = _3264;
        4:
            _3289 = _3270;
        5:
            _3289 = _3276;
        6:
            _3289 = _3282;
        default:
            _3289 = _3288;
        endcase
    end
    assign _3501 = 5'b11111;
    assign _3502 = _101 == _3501;
    assign _3503 = _3295 & _3502;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3504 <= _466;
        else
            if (_3503)
                _3504 <= _294;
    end
    assign _3495 = 5'b11110;
    assign _3496 = _101 == _3495;
    assign _3497 = _3295 & _3496;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3498 <= _466;
        else
            if (_3497)
                _3498 <= _294;
    end
    assign _3489 = 5'b11101;
    assign _3490 = _101 == _3489;
    assign _3491 = _3295 & _3490;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3492 <= _466;
        else
            if (_3491)
                _3492 <= _294;
    end
    assign _3483 = 5'b11100;
    assign _3484 = _101 == _3483;
    assign _3485 = _3295 & _3484;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3486 <= _466;
        else
            if (_3485)
                _3486 <= _294;
    end
    assign _3477 = 5'b11011;
    assign _3478 = _101 == _3477;
    assign _3479 = _3295 & _3478;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3480 <= _466;
        else
            if (_3479)
                _3480 <= _294;
    end
    assign _3471 = 5'b11010;
    assign _3472 = _101 == _3471;
    assign _3473 = _3295 & _3472;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3474 <= _466;
        else
            if (_3473)
                _3474 <= _294;
    end
    assign _3465 = 5'b11001;
    assign _3466 = _101 == _3465;
    assign _3467 = _3295 & _3466;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3468 <= _466;
        else
            if (_3467)
                _3468 <= _294;
    end
    assign _3459 = 5'b11000;
    assign _3460 = _101 == _3459;
    assign _3461 = _3295 & _3460;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3462 <= _466;
        else
            if (_3461)
                _3462 <= _294;
    end
    assign _3453 = 5'b10111;
    assign _3454 = _101 == _3453;
    assign _3455 = _3295 & _3454;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3456 <= _466;
        else
            if (_3455)
                _3456 <= _294;
    end
    assign _3447 = 5'b10110;
    assign _3448 = _101 == _3447;
    assign _3449 = _3295 & _3448;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3450 <= _466;
        else
            if (_3449)
                _3450 <= _294;
    end
    assign _3441 = 5'b10101;
    assign _3442 = _101 == _3441;
    assign _3443 = _3295 & _3442;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3444 <= _466;
        else
            if (_3443)
                _3444 <= _294;
    end
    assign _3435 = 5'b10100;
    assign _3436 = _101 == _3435;
    assign _3437 = _3295 & _3436;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3438 <= _466;
        else
            if (_3437)
                _3438 <= _294;
    end
    assign _3429 = 5'b10011;
    assign _3430 = _101 == _3429;
    assign _3431 = _3295 & _3430;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3432 <= _466;
        else
            if (_3431)
                _3432 <= _294;
    end
    assign _3423 = 5'b10010;
    assign _3424 = _101 == _3423;
    assign _3425 = _3295 & _3424;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3426 <= _466;
        else
            if (_3425)
                _3426 <= _294;
    end
    assign _3417 = 5'b10001;
    assign _3418 = _101 == _3417;
    assign _3419 = _3295 & _3418;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3420 <= _466;
        else
            if (_3419)
                _3420 <= _294;
    end
    assign _3411 = 5'b10000;
    assign _3412 = _101 == _3411;
    assign _3413 = _3295 & _3412;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3414 <= _466;
        else
            if (_3413)
                _3414 <= _294;
    end
    assign _3405 = 5'b01111;
    assign _3406 = _101 == _3405;
    assign _3407 = _3295 & _3406;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3408 <= _466;
        else
            if (_3407)
                _3408 <= _294;
    end
    assign _3399 = 5'b01110;
    assign _3400 = _101 == _3399;
    assign _3401 = _3295 & _3400;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3402 <= _466;
        else
            if (_3401)
                _3402 <= _294;
    end
    assign _3393 = 5'b01101;
    assign _3394 = _101 == _3393;
    assign _3395 = _3295 & _3394;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3396 <= _466;
        else
            if (_3395)
                _3396 <= _294;
    end
    assign _3387 = 5'b01100;
    assign _3388 = _101 == _3387;
    assign _3389 = _3295 & _3388;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3390 <= _466;
        else
            if (_3389)
                _3390 <= _294;
    end
    assign _3381 = 5'b01011;
    assign _3382 = _101 == _3381;
    assign _3383 = _3295 & _3382;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3384 <= _466;
        else
            if (_3383)
                _3384 <= _294;
    end
    assign _3375 = 5'b01010;
    assign _3376 = _101 == _3375;
    assign _3377 = _3295 & _3376;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3378 <= _466;
        else
            if (_3377)
                _3378 <= _294;
    end
    assign _3369 = 5'b01001;
    assign _3370 = _101 == _3369;
    assign _3371 = _3295 & _3370;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3372 <= _466;
        else
            if (_3371)
                _3372 <= _294;
    end
    assign _3363 = 5'b01000;
    assign _3364 = _101 == _3363;
    assign _3365 = _3295 & _3364;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3366 <= _466;
        else
            if (_3365)
                _3366 <= _294;
    end
    assign _3357 = 5'b00111;
    assign _3358 = _101 == _3357;
    assign _3359 = _3295 & _3358;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3360 <= _466;
        else
            if (_3359)
                _3360 <= _294;
    end
    assign _3351 = 5'b00110;
    assign _3352 = _101 == _3351;
    assign _3353 = _3295 & _3352;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3354 <= _466;
        else
            if (_3353)
                _3354 <= _294;
    end
    assign _3345 = 5'b00101;
    assign _3346 = _101 == _3345;
    assign _3347 = _3295 & _3346;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3348 <= _466;
        else
            if (_3347)
                _3348 <= _294;
    end
    assign _3339 = 5'b00100;
    assign _3340 = _101 == _3339;
    assign _3341 = _3295 & _3340;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3342 <= _466;
        else
            if (_3341)
                _3342 <= _294;
    end
    assign _3333 = 5'b00011;
    assign _3334 = _101 == _3333;
    assign _3335 = _3295 & _3334;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3336 <= _466;
        else
            if (_3335)
                _3336 <= _294;
    end
    assign _3327 = 5'b00010;
    assign _3328 = _101 == _3327;
    assign _3329 = _3295 & _3328;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3330 <= _466;
        else
            if (_3329)
                _3330 <= _294;
    end
    assign _3322 = _101 == _2615;
    assign _3323 = _3295 & _3322;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3324 <= _466;
        else
            if (_3323)
                _3324 <= _294;
    end
    assign _3302 = f_rx_rc[4:0];
    assign _3303 = _3301 + _3302;
    assign _3297 = _101 + _2615;
    assign _3298 = _3295 ? _3297 : _101;
    assign _3304 = _292 ? _3303 : _3298;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3307 <= _2613;
        else
            _3307 <= _3304;
    end
    assign _101 = _3307;
    assign _3316 = _101 == _2613;
    assign _3317 = _3295 & _3316;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3318 <= _466;
        else
            if (_3317)
                _3318 <= _294;
    end
    assign _3311 = _3301 + _2615;
    assign _3312 = _3309 ? _3311 : _3301;
    assign _102 = _3312;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3301 <= _2613;
        else
            _3301 <= _102;
    end
    always @* begin
        case (_3301)
        0:
            _3505 = _3318;
        1:
            _3505 = _3324;
        2:
            _3505 = _3330;
        3:
            _3505 = _3336;
        4:
            _3505 = _3342;
        5:
            _3505 = _3348;
        6:
            _3505 = _3354;
        7:
            _3505 = _3360;
        8:
            _3505 = _3366;
        9:
            _3505 = _3372;
        10:
            _3505 = _3378;
        11:
            _3505 = _3384;
        12:
            _3505 = _3390;
        13:
            _3505 = _3396;
        14:
            _3505 = _3402;
        15:
            _3505 = _3408;
        16:
            _3505 = _3414;
        17:
            _3505 = _3420;
        18:
            _3505 = _3426;
        19:
            _3505 = _3432;
        20:
            _3505 = _3438;
        21:
            _3505 = _3444;
        22:
            _3505 = _3450;
        23:
            _3505 = _3456;
        24:
            _3505 = _3462;
        25:
            _3505 = _3468;
        26:
            _3505 = _3474;
        27:
            _3505 = _3480;
        28:
            _3505 = _3486;
        29:
            _3505 = _3492;
        30:
            _3505 = _3498;
        default:
            _3505 = _3504;
        endcase
    end
    assign _3506 = 32'b00000000000000000000000000000001;
    assign _3507 = ts_reg + _3506;
    assign _106 = _3507;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            ts_reg <= _2730;
        else
            ts_reg <= _106;
    end
    assign _3509 = 2'b00;
    assign _3216 = { _2590,
                     f_unexp_now };
    assign _3218 = f_amb_now ? _3509 : _3216;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3510 <= _3509;
        else
            _3510 <= _3218;
    end
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3513 <= _2373;
        else
            _3513 <= f_viol_now;
    end
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3516 <= _3509;
        else
            _3516 <= f_winner;
    end
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3519 <= _2373;
        else
            _3519 <= _2220;
    end
    assign _3520 = _1358[60:60];
    assign _3521 = f_in_eval & _3520;
    assign _3522 = ~ _2390;
    assign _3669 = _119 & _3668;
    assign _3670 = ~ _3669;
    assign _3544 = _1358[23:16];
    assign _3542 = _1730[86:79];
    assign _3541 = _1724[86:79];
    assign _3540 = _1718[86:79];
    assign _3539 = _1279[86:79];
    always @* begin
        case (f_winner)
        0:
            _3543 = _3539;
        1:
            _3543 = _3540;
        2:
            _3543 = _3541;
        default:
            _3543 = _3542;
        endcase
    end
    assign _3545 = f_entry_now ? _3544 : _3543;
    assign _3546 = _3545 & f_a_mask;
    assign _3537 = ~ f_a_mask;
    assign _3538 = f_poe & _3537;
    assign _3547 = _3538 | _3546;
    assign _3587 = _3547 | _3586;
    assign _3588 = _3526 ? _3587 : f_poe;
    assign _3590 = _433 ? _466 : _3588;
    assign _3592 = _2468 ? _466 : _3590;
    assign _116 = _3592;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_poe <= _466;
        else
            f_poe <= _116;
    end
    assign _3671 = f_poe & _3670;
    assign _119 = host_open_drain;
    assign _6151 = ~ _119;
    assign _3666 = f_lane1_out & _3660;
    assign _3665 = ~ f_lane1_out;
    assign _3663 = ~ f_lane0_out;
    assign _3664 = _3663 & _3660;
    assign _3662 = f_lane0_out & _3660;
    assign _3661 = ~ f_lane0_out;
    assign _3660 = f_pout[0:0];
    assign _3659 = _443[2:0];
    always @* begin
        case (_3659)
        0:
            _3667 = _3660;
        1:
            _3667 = f_lane0_out;
        2:
            _3667 = _3661;
        3:
            _3667 = _3662;
        4:
            _3667 = _3664;
        5:
            _3667 = f_lane1_out;
        6:
            _3667 = _3665;
        default:
            _3667 = _3666;
        endcase
    end
    assign _3657 = f_lane1_out & _3651;
    assign _3656 = ~ f_lane1_out;
    assign _3654 = ~ f_lane0_out;
    assign _3655 = _3654 & _3651;
    assign _3653 = f_lane0_out & _3651;
    assign _3652 = ~ f_lane0_out;
    assign _3651 = f_pout[1:1];
    assign _3650 = _443[5:3];
    always @* begin
        case (_3650)
        0:
            _3658 = _3651;
        1:
            _3658 = f_lane0_out;
        2:
            _3658 = _3652;
        3:
            _3658 = _3653;
        4:
            _3658 = _3655;
        5:
            _3658 = f_lane1_out;
        6:
            _3658 = _3656;
        default:
            _3658 = _3657;
        endcase
    end
    assign _3648 = f_lane1_out & _3642;
    assign _3647 = ~ f_lane1_out;
    assign _3645 = ~ f_lane0_out;
    assign _3646 = _3645 & _3642;
    assign _3644 = f_lane0_out & _3642;
    assign _3643 = ~ f_lane0_out;
    assign _3642 = f_pout[2:2];
    assign _3641 = _443[8:6];
    always @* begin
        case (_3641)
        0:
            _3649 = _3642;
        1:
            _3649 = f_lane0_out;
        2:
            _3649 = _3643;
        3:
            _3649 = _3644;
        4:
            _3649 = _3646;
        5:
            _3649 = f_lane1_out;
        6:
            _3649 = _3647;
        default:
            _3649 = _3648;
        endcase
    end
    assign _3639 = f_lane1_out & _3633;
    assign _3638 = ~ f_lane1_out;
    assign _3636 = ~ f_lane0_out;
    assign _3637 = _3636 & _3633;
    assign _3635 = f_lane0_out & _3633;
    assign _3634 = ~ f_lane0_out;
    assign _3633 = f_pout[3:3];
    assign _3632 = _443[11:9];
    always @* begin
        case (_3632)
        0:
            _3640 = _3633;
        1:
            _3640 = f_lane0_out;
        2:
            _3640 = _3634;
        3:
            _3640 = _3635;
        4:
            _3640 = _3637;
        5:
            _3640 = f_lane1_out;
        6:
            _3640 = _3638;
        default:
            _3640 = _3639;
        endcase
    end
    assign _3630 = f_lane1_out & _3624;
    assign _3629 = ~ f_lane1_out;
    assign _3627 = ~ f_lane0_out;
    assign _3628 = _3627 & _3624;
    assign _3626 = f_lane0_out & _3624;
    assign _3625 = ~ f_lane0_out;
    assign _3624 = f_pout[4:4];
    assign _3623 = _443[14:12];
    always @* begin
        case (_3623)
        0:
            _3631 = _3624;
        1:
            _3631 = f_lane0_out;
        2:
            _3631 = _3625;
        3:
            _3631 = _3626;
        4:
            _3631 = _3628;
        5:
            _3631 = f_lane1_out;
        6:
            _3631 = _3629;
        default:
            _3631 = _3630;
        endcase
    end
    assign _3621 = f_lane1_out & _3615;
    assign _3620 = ~ f_lane1_out;
    assign _3618 = ~ f_lane0_out;
    assign _3619 = _3618 & _3615;
    assign _3617 = f_lane0_out & _3615;
    assign _3616 = ~ f_lane0_out;
    assign _3615 = f_pout[5:5];
    assign _3614 = _443[17:15];
    always @* begin
        case (_3614)
        0:
            _3622 = _3615;
        1:
            _3622 = f_lane0_out;
        2:
            _3622 = _3616;
        3:
            _3622 = _3617;
        4:
            _3622 = _3619;
        5:
            _3622 = f_lane1_out;
        6:
            _3622 = _3620;
        default:
            _3622 = _3621;
        endcase
    end
    assign _3612 = f_lane1_out & _3606;
    assign _3611 = ~ f_lane1_out;
    assign _3609 = ~ f_lane0_out;
    assign _3610 = _3609 & _3606;
    assign _3608 = f_lane0_out & _3606;
    assign _3607 = ~ f_lane0_out;
    assign _3606 = f_pout[6:6];
    assign _3605 = _443[20:18];
    always @* begin
        case (_3605)
        0:
            _3613 = _3606;
        1:
            _3613 = f_lane0_out;
        2:
            _3613 = _3607;
        3:
            _3613 = _3608;
        4:
            _3613 = _3610;
        5:
            _3613 = f_lane1_out;
        6:
            _3613 = _3611;
        default:
            _3613 = _3612;
        endcase
    end
    assign _3603 = f_lane1_out & _3597;
    assign _3602 = ~ f_lane1_out;
    assign _3600 = ~ f_lane0_out;
    assign _3601 = _3600 & _3597;
    assign _3599 = f_lane0_out & _3597;
    assign _3598 = ~ f_lane0_out;
    assign _6142 = _6141[3:0];
    assign _6144 = { _6142,
                     _2625 };
    assign _6138 = _6137[5:0];
    assign _6140 = { _6138,
                     _3509 };
    assign _6134 = f_tx_sr[6:0];
    assign _6136 = { _6134,
                     _2373 };
    assign _6133 = f_w_tx_pin[0:0];
    assign _6137 = _6133 ? _6136 : f_tx_sr;
    assign _6132 = f_w_tx_pin[1:1];
    assign _6141 = _6132 ? _6140 : _6137;
    assign _6131 = f_w_tx_pin[2:2];
    assign _6145 = _6131 ? _6144 : _6141;
    assign _6146 = _6145 & _3586;
    assign _3582 = _3581[3:0];
    assign _3584 = { _3582,
                     _2625 };
    assign _3578 = _3577[5:0];
    assign _3580 = { _3578,
                     _3509 };
    assign _3574 = _3573[6:0];
    assign _3576 = { _3574,
                     _2373 };
    assign _3571 = 8'b00001111;
    assign _3570 = 8'b00000011;
    always @* begin
        case (_3568)
        0:
            _3573 = _1127;
        1:
            _3573 = _3570;
        2:
            _3573 = _3571;
        default:
            _3573 = _1123;
        endcase
    end
    assign _3563 = f_w_tx_pin[0:0];
    assign _3577 = _3563 ? _3576 : _3573;
    assign _3562 = f_w_tx_pin[1:1];
    assign _3581 = _3562 ? _3580 : _3577;
    assign _3561 = f_w_tx_pin[2:2];
    assign _3585 = _3561 ? _3584 : _3581;
    assign _3548 = ~ f_entry_now;
    assign f_a_tx_en = _3548 & _3553;
    assign _3586 = f_a_tx_en ? _3585 : _466;
    assign _6129 = ~ _3586;
    assign _6125 = _1358[15:8];
    assign _6123 = _1730[78:71];
    assign _6122 = _1724[78:71];
    assign _6121 = _1718[78:71];
    assign _6120 = _1279[78:71];
    always @* begin
        case (f_winner)
        0:
            _6124 = _6120;
        1:
            _6124 = _6121;
        2:
            _6124 = _6122;
        default:
            _6124 = _6123;
        endcase
    end
    assign _6126 = f_entry_now ? _6125 : _6124;
    assign _6127 = _6126 & f_a_mask;
    assign _3535 = _1358[7:0];
    assign _3533 = _1730[70:63];
    assign _3532 = _1724[70:63];
    assign _3531 = _1718[70:63];
    assign _3530 = _1279[70:63];
    always @* begin
        case (f_winner)
        0:
            _3534 = _3530;
        1:
            _3534 = _3531;
        2:
            _3534 = _3532;
        default:
            _3534 = _3533;
        endcase
    end
    assign f_a_mask = f_entry_now ? _3535 : _3534;
    assign _6118 = ~ f_a_mask;
    assign _6119 = f_pout & _6118;
    assign _6128 = _6119 | _6127;
    assign _6130 = _6128 & _6129;
    assign _6147 = _6130 | _6146;
    assign _3524 = _1659 == _3509;
    assign f_drive = _3524 | _1661;
    assign _3526 = f_act_en & f_drive;
    assign _6148 = _3526 ? _6147 : f_pout;
    assign _2411 = { gnd,
                     _195 };
    assign _2412 = _2411 < _448;
    assign _2409 = { gnd,
                     _193 };
    assign _2410 = _2409 < _448;
    assign _2413 = _2410 & _2412;
    assign _121 = host_crc_expect;
    assign _6111 = 32'b11111111111111111111111111111111;
    assign _3786 = 32'b11101101101110001000001100100000;
    assign _3784 = _3778[31:1];
    assign _3785 = { _2373,
                     _3784 };
    assign _3787 = _3785 ^ _3786;
    assign _3781 = _3778[31:1];
    assign _3782 = { _2373,
                     _3781 };
    assign _3774 = _3768[31:1];
    assign _3775 = { _2373,
                     _3774 };
    assign _3777 = _3775 ^ _3786;
    assign _3771 = _3768[31:1];
    assign _3772 = { _2373,
                     _3771 };
    assign _3764 = _3758[31:1];
    assign _3765 = { _2373,
                     _3764 };
    assign _3767 = _3765 ^ _3786;
    assign _3761 = _3758[31:1];
    assign _3762 = { _2373,
                     _3761 };
    assign _3754 = _3748[31:1];
    assign _3755 = { _2373,
                     _3754 };
    assign _3757 = _3755 ^ _3786;
    assign _3751 = _3748[31:1];
    assign _3752 = { _2373,
                     _3751 };
    assign _3744 = _3738[31:1];
    assign _3745 = { _2373,
                     _3744 };
    assign _3747 = _3745 ^ _3786;
    assign _3741 = _3738[31:1];
    assign _3742 = { _2373,
                     _3741 };
    assign _3734 = _3728[31:1];
    assign _3735 = { _2373,
                     _3734 };
    assign _3737 = _3735 ^ _3786;
    assign _3731 = _3728[31:1];
    assign _3732 = { _2373,
                     _3731 };
    assign _3724 = _3718[31:1];
    assign _3725 = { _2373,
                     _3724 };
    assign _3727 = _3725 ^ _3786;
    assign _3721 = _3718[31:1];
    assign _3722 = { _2373,
                     _3721 };
    assign _3714 = _3708[31:1];
    assign _3715 = { _2373,
                     _3714 };
    assign _3717 = _3715 ^ _3786;
    assign _3711 = _3708[31:1];
    assign _3712 = { _2373,
                     _3711 };
    assign _3705 = _415[127:120];
    assign _3704 = _415[119:112];
    assign _3703 = _415[111:104];
    assign _3702 = _415[103:96];
    assign _3701 = _415[95:88];
    assign _3700 = _415[87:80];
    assign _3699 = _415[79:72];
    assign _3698 = _415[71:64];
    assign _3697 = _415[63:56];
    assign _3696 = _415[55:48];
    assign _3695 = _415[47:40];
    assign _3694 = _415[39:32];
    assign _3693 = _415[31:24];
    assign _3692 = _415[23:16];
    assign _3691 = _415[15:8];
    assign _3690 = _415[7:0];
    assign _3687 = f_sw_cnt[3:0];
    assign _3689 = _3687 - _3228;
    always @* begin
        case (_3689)
        0:
            _3706 = _3690;
        1:
            _3706 = _3691;
        2:
            _3706 = _3692;
        3:
            _3706 = _3693;
        4:
            _3706 = _3694;
        5:
            _3706 = _3695;
        6:
            _3706 = _3696;
        7:
            _3706 = _3697;
        8:
            _3706 = _3698;
        9:
            _3706 = _3699;
        10:
            _3706 = _3700;
        11:
            _3706 = _3701;
        12:
            _3706 = _3702;
        13:
            _3706 = _3703;
        14:
            _3706 = _3704;
        default:
            _3706 = _3705;
        endcase
    end
    assign _3686 = 24'b000000000000000000000000;
    assign _3707 = { _3686,
                     _3706 };
    assign _3684 = f_sw_cnt == _2657;
    assign _3685 = ~ _3684;
    assign _3789 = _3685 ? _3788 : _3679;
    assign _3679 = _3674 ? _6111 : _3677;
    assign _3790 = f_sweeping ? _3789 : _3679;
    assign _122 = _3790;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3677 <= _6111;
        else
            _3677 <= _122;
    end
    assign _3708 = _3677 ^ _3707;
    assign _3709 = _3708[0:0];
    assign _3718 = _3709 ? _3717 : _3712;
    assign _3719 = _3718[0:0];
    assign _3728 = _3719 ? _3727 : _3722;
    assign _3729 = _3728[0:0];
    assign _3738 = _3729 ? _3737 : _3732;
    assign _3739 = _3738[0:0];
    assign _3748 = _3739 ? _3747 : _3742;
    assign _3749 = _3748[0:0];
    assign _3758 = _3749 ? _3757 : _3752;
    assign _3759 = _3758[0:0];
    assign _3768 = _3759 ? _3767 : _3762;
    assign _3769 = _3768[0:0];
    assign _3778 = _3769 ? _3777 : _3772;
    assign _3779 = _3778[0:0];
    assign _3788 = _3779 ? _3787 : _3782;
    assign _6112 = _3788 ^ _6111;
    assign f_sw_match = _6112 == _121;
    assign _6114 = f_sw_last ? f_sw_match : _6110;
    assign _6116 = _6098 ? _2373 : _6114;
    assign _6105 = f_store_we | _124;
    assign _6106 = _6105 | f_spec_we;
    assign _6108 = _6106 ? _2373 : f_image_valid;
    assign _6110 = _3674 ? _2373 : _6108;
    assign f_sw_last = f_sw_cnt == _2427;
    assign _6101 = f_sw_last ? _2373 : _6094;
    assign _124 = host_crc_expect_we;
    assign _6095 = _440 | _414;
    assign _6096 = _6095 | _124;
    assign _6097 = _6096 | f_spec_we;
    assign _6098 = f_sweeping & _6097;
    assign _6103 = _6098 ? _2373 : _6101;
    assign _3673 = ~ f_sweeping;
    assign _6087 = f_entry_now ? _2687 : _1255;
    assign _6083 = _4689 ? _2686 : _1255;
    assign _2602 = 2'b11;
    assign _6074 = f_policy == _2602;
    assign _6076 = _6074 ? _3509 : _1255;
    assign _6073 = f_policy == _2687;
    assign _6078 = _6073 ? _2686 : _6076;
    assign _6072 = f_policy == _3509;
    assign _6080 = _6072 ? _3509 : _6078;
    assign _6081 = f_viol_now ? _6080 : _1255;
    assign _2215 = f_chgmask3 & f_multi_eff;
    assign _2217 = _2215 == _466;
    assign _2208 = _2160 == _2639;
    assign _2203 = 16'b0000000000000000;
    assign _2204 = _2160 == _2203;
    assign _2205 = _2204 & _2185;
    assign _2202 = _2082 == _2156;
    assign _2206 = _2202 | _2205;
    assign _2209 = _2081 ? _2208 : _2206;
    assign _2199 = _1688[3:0];
    assign _2201 = _2199 == _2625;
    assign _2210 = _2201 | _2209;
    assign _2197 = _2160 == _2639;
    assign _2193 = _2160 == _2203;
    assign _2194 = _2193 & _2185;
    assign _2191 = _2082 == _2156;
    assign _2195 = _2191 | _2194;
    assign _2198 = _2081 ? _2197 : _2195;
    assign _2189 = _2142 == _2639;
    assign _2184 = { _2657,
                     f_adjage3 };
    assign _2185 = _2079 < _2184;
    assign _2179 = _2142 == _2203;
    assign _2186 = _2179 & _2185;
    assign _2177 = _2082 == _2139;
    assign _2187 = _2177 | _2186;
    assign _2190 = _2081 ? _2189 : _2187;
    assign _2176 = _1730[104:103];
    always @* begin
        case (_2176)
        0:
            _2211 = vdd;
        1:
            _2211 = _2190;
        2:
            _2211 = _2198;
        default:
            _2211 = _2210;
        endcase
    end
    assign _2175 = ~ _1661;
    assign _2212 = _2175 | _2211;
    assign _2168 = _1730[62:62];
    assign _2167 = _2165 == _2625;
    assign _2169 = _2167 & _2168;
    assign _2170 = _2169 & f_tx_last;
    assign _2171 = ~ _2170;
    assign _2165 = _1730[61:58];
    always @* begin
        case (_2165)
        0:
            _2172 = _2171;
        1:
            _2172 = _1618;
        2:
            _2172 = _1622;
        3:
            _2172 = _1626;
        4:
            _2172 = f_tx_empty;
        5:
            _2172 = _1102;
        6:
            _2172 = f_flag6;
        7:
            _2172 = _1645;
        8:
            _2172 = _531;
        9:
            _2172 = _1010;
        10:
            _2172 = _1013;
        11:
            _2172 = _1016;
        12:
            _2172 = _786;
        13:
            _2172 = _1000;
        14:
            _2172 = _1653;
        default:
            _2172 = _1006;
        endcase
    end
    assign _2173 = _2172 ^ _2168;
    assign _2160 = _1730[57:42];
    assign _2162 = _2160 == _2639;
    assign _2155 = 17'b00000000000000000;
    assign _2150 = _415[73:58];
    assign _2149 = _1268[73:58];
    assign _2147 = f_beat == _702;
    assign _2148 = f_in_fetch & _2147;
    assign _2151 = _2148 ? _2150 : _2149;
    assign _2152 = { gnd,
                     _2151 };
    assign _2153 = _2152 + _2135;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2156 <= _2155;
        else
            _2156 <= _2153;
    end
    assign _2157 = _2156 < _2082;
    assign _2158 = ~ _2157;
    assign _2142 = _1730[41:26];
    assign _2144 = _2142 == _2203;
    assign _2090 = 14'b00000000000000;
    assign _2135 = { _2090,
                     _2134 };
    assign _2087 = _415[57:42];
    assign _2086 = _1268[57:42];
    assign _2084 = f_beat == _702;
    assign _2085 = f_in_fetch & _2084;
    assign _2088 = _2085 ? _2087 : _2086;
    assign _2089 = { gnd,
                     _2088 };
    assign _2136 = _2089 + _2135;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2139 <= _2155;
        else
            _2139 <= _2136;
    end
    assign _2082 = { gnd,
                     _2079 };
    assign _2140 = _2082 < _2139;
    assign _2141 = ~ _2140;
    assign _2145 = _2141 | _2144;
    assign _2159 = _2145 & _2158;
    assign _2078 = _1730[25:24];
    always @* begin
        case (_2078)
        0:
            _2079 = f_clk0;
        1:
            _2079 = _1319;
        2:
            _2079 = _1322;
        default:
            _2079 = _1322;
        endcase
    end
    assign _2081 = _2079 == _2639;
    assign _2163 = _2081 ? _2162 : _2159;
    assign _2072 = f_changed_all & f_chgmask3;
    assign _2074 = _2072 == _466;
    assign _2075 = ~ _2074;
    assign _2071 = f_chgmask3 == _466;
    assign _2076 = _2071 | _2075;
    assign _2065 = _1730[7:0];
    assign _2063 = _1730[15:8];
    assign _2064 = _1283 ^ _2063;
    assign _2066 = _2064 & _2065;
    assign _2068 = _2066 == _466;
    assign _2069 = f_valid3 & _2068;
    assign _2077 = _2069 & _2076;
    assign _2164 = _2077 & _2163;
    assign _2174 = _2164 & _2173;
    assign _2213 = _2174 & _2212;
    assign _2214 = f_in_eval & _2213;
    assign _2218 = _2214 & _2217;
    assign f_fire3 = _2218 & _1745;
    assign _1710 = f_chgmask0 & f_multi_eff;
    assign _1712 = _1710 == _466;
    assign _1698 = _1602 == _2639;
    assign _1694 = _1602 == _2203;
    assign _1695 = _1694 & _1672;
    assign _1692 = _1326 == _1598;
    assign _1696 = _1692 | _1695;
    assign _1699 = _1325 ? _1698 : _1696;
    assign _1689 = _1688[3:0];
    assign _1691 = _1689 == _2625;
    assign _1700 = _1691 | _1699;
    assign _1684 = _1602 == _2639;
    assign _1680 = _1602 == _2203;
    assign _1681 = _1680 & _1672;
    assign _1678 = _1326 == _1598;
    assign _1682 = _1678 | _1681;
    assign _1685 = _1325 ? _1684 : _1682;
    assign _1676 = _1584 == _2639;
    assign _1671 = { _2657,
                     f_adjage0 };
    assign _1672 = _1323 < _1671;
    assign _1666 = _1584 == _2203;
    assign _1673 = _1666 & _1672;
    assign _1664 = _1326 == _1581;
    assign _1674 = _1664 | _1673;
    assign _1677 = _1325 ? _1676 : _1674;
    assign _1663 = _1279[104:103];
    always @* begin
        case (_1663)
        0:
            _1701 = vdd;
        1:
            _1701 = _1677;
        2:
            _1701 = _1685;
        default:
            _1701 = _1700;
        endcase
    end
    assign _1662 = ~ _1661;
    assign _1702 = _1662 | _1701;
    assign _1610 = _1279[62:62];
    assign _1609 = _1607 == _2625;
    assign _1611 = _1609 & _1610;
    assign _1615 = _1611 & f_tx_last;
    assign _1616 = ~ _1615;
    assign _1607 = _1279[61:58];
    always @* begin
        case (_1607)
        0:
            _1654 = _1616;
        1:
            _1654 = _1618;
        2:
            _1654 = _1622;
        3:
            _1654 = _1626;
        4:
            _1654 = f_tx_empty;
        5:
            _1654 = _1102;
        6:
            _1654 = f_flag6;
        7:
            _1654 = _1645;
        8:
            _1654 = _531;
        9:
            _1654 = _1010;
        10:
            _1654 = _1013;
        11:
            _1654 = _1016;
        12:
            _1654 = _786;
        13:
            _1654 = _1000;
        14:
            _1654 = _1653;
        default:
            _1654 = _1006;
        endcase
    end
    assign _1655 = _1654 ^ _1610;
    assign _1602 = _1279[57:42];
    assign _1604 = _1602 == _2639;
    assign _1592 = _415[121:106];
    assign _1591 = _1277[121:106];
    assign _1589 = f_beat == _740;
    assign _1590 = f_in_fetch & _1589;
    assign _1593 = _1590 ? _1592 : _1591;
    assign _1594 = { gnd,
                     _1593 };
    assign _1595 = _1594 + _1577;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1598 <= _2155;
        else
            _1598 <= _1595;
    end
    assign _1599 = _1598 < _1326;
    assign _1600 = ~ _1599;
    assign _1584 = _1279[41:26];
    assign _1586 = _1584 == _2203;
    assign _1577 = { _2090,
                     _1576 };
    assign _1331 = _415[105:90];
    assign _1330 = _1277[105:90];
    assign _1328 = f_beat == _740;
    assign _1329 = f_in_fetch & _1328;
    assign _1332 = _1329 ? _1331 : _1330;
    assign _1333 = { gnd,
                     _1332 };
    assign _1578 = _1333 + _1577;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1581 <= _2155;
        else
            _1581 <= _1578;
    end
    assign _1326 = { gnd,
                     _1323 };
    assign _1582 = _1326 < _1581;
    assign _1583 = ~ _1582;
    assign _1587 = _1583 | _1586;
    assign _1601 = _1587 & _1600;
    assign _1313 = _1279[25:24];
    always @* begin
        case (_1313)
        0:
            _1323 = f_clk0;
        1:
            _1323 = _1319;
        2:
            _1323 = _1322;
        default:
            _1323 = _1322;
        endcase
    end
    assign _1325 = _1323 == _2639;
    assign _1605 = _1325 ? _1604 : _1601;
    assign _1307 = f_changed_all & f_chgmask0;
    assign _1309 = _1307 == _466;
    assign _1310 = ~ _1309;
    assign _1293 = f_chgmask0 == _466;
    assign _1311 = _1293 | _1310;
    assign _1286 = _1279[7:0];
    assign _1284 = _1279[15:8];
    assign _1285 = _1283 ^ _1284;
    assign _1287 = _1285 & _1286;
    assign _1289 = _1287 == _466;
    assign _1267 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    assign _6057 = f_beat + _740;
    assign _6053 = _4689 ? _699 : f_beat;
    assign _6048 = f_policy == _2687;
    assign _6050 = _6048 ? _699 : f_beat;
    assign _2593 = f_changed_all & f_watch;
    assign _2595 = _2593 == _466;
    assign _2596 = ~ _2595;
    assign _2591 = ~ _2220;
    assign _2592 = f_in_eval & _2591;
    assign f_unexp_now = _2592 & _2596;
    assign _3794 = ~ f_amb_now;
    assign _3795 = _2590 & _3794;
    assign _3797 = _3795 ? _2375 : _3793;
    assign _3798 = _2220 ? _3793 : _3797;
    assign _3793 = f_act_en ? _2373 : _2588;
    assign _3791 = _1255 == _2687;
    assign _3799 = _3791 ? _3798 : _3793;
    assign _125 = _3799;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2588 <= _2373;
        else
            _2588 <= _125;
    end
    assign _2589 = ~ _2588;
    assign _6042 = { _2657,
                     _4597 };
    assign _6038 = 16'b0000000000000001;
    assign _6039 = f_clk0 + _6038;
    assign _6035 = f_clk0 == _2639;
    assign _6036 = ~ _6035;
    assign _6037 = f_tick & _6036;
    assign _6040 = _6037 ? _6039 : f_clk0;
    assign _4583 = _1358[26:24];
    assign _4581 = _1730[93:91];
    assign _4580 = _1724[93:91];
    assign _4579 = _1718[93:91];
    assign _4578 = _1279[93:91];
    assign _2057 = f_chgmask2 & f_multi_eff;
    assign _2059 = _2057 == _466;
    assign _2050 = _2002 == _2639;
    assign _2046 = _2002 == _2203;
    assign _2047 = _2046 & _2027;
    assign _2044 = _1924 == _1998;
    assign _2048 = _2044 | _2047;
    assign _2051 = _1923 ? _2050 : _2048;
    assign _2041 = _1688[3:0];
    assign _2043 = _2041 == _2625;
    assign _2052 = _2043 | _2051;
    assign _2039 = _2002 == _2639;
    assign _2035 = _2002 == _2203;
    assign _2036 = _2035 & _2027;
    assign _2033 = _1924 == _1998;
    assign _2037 = _2033 | _2036;
    assign _2040 = _1923 ? _2039 : _2037;
    assign _2031 = _1984 == _2639;
    assign _2026 = { _2657,
                     f_adjage2 };
    assign _2027 = _1921 < _2026;
    assign _2021 = _1984 == _2203;
    assign _2028 = _2021 & _2027;
    assign _2019 = _1924 == _1981;
    assign _2029 = _2019 | _2028;
    assign _2032 = _1923 ? _2031 : _2029;
    assign _2018 = _1724[104:103];
    always @* begin
        case (_2018)
        0:
            _2053 = vdd;
        1:
            _2053 = _2032;
        2:
            _2053 = _2040;
        default:
            _2053 = _2052;
        endcase
    end
    assign _2017 = ~ _1661;
    assign _2054 = _2017 | _2053;
    assign _2010 = _1724[62:62];
    assign _2009 = _2007 == _2625;
    assign _2011 = _2009 & _2010;
    assign _2012 = _2011 & f_tx_last;
    assign _2013 = ~ _2012;
    assign _2007 = _1724[61:58];
    always @* begin
        case (_2007)
        0:
            _2014 = _2013;
        1:
            _2014 = _1618;
        2:
            _2014 = _1622;
        3:
            _2014 = _1626;
        4:
            _2014 = f_tx_empty;
        5:
            _2014 = _1102;
        6:
            _2014 = f_flag6;
        7:
            _2014 = _1645;
        8:
            _2014 = _531;
        9:
            _2014 = _1010;
        10:
            _2014 = _1013;
        11:
            _2014 = _1016;
        12:
            _2014 = _786;
        13:
            _2014 = _1000;
        14:
            _2014 = _1653;
        default:
            _2014 = _1006;
        endcase
    end
    assign _2015 = _2014 ^ _2010;
    assign _2002 = _1724[57:42];
    assign _2004 = _2002 == _2639;
    assign _1992 = _415[89:74];
    assign _1991 = _1271[89:74];
    assign _1989 = f_beat == _2441;
    assign _1990 = f_in_fetch & _1989;
    assign _1993 = _1990 ? _1992 : _1991;
    assign _1994 = { gnd,
                     _1993 };
    assign _1995 = _1994 + _1977;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1998 <= _2155;
        else
            _1998 <= _1995;
    end
    assign _1999 = _1998 < _1924;
    assign _2000 = ~ _1999;
    assign _1984 = _1724[41:26];
    assign _1986 = _1984 == _2203;
    assign _1977 = { _2090,
                     _1976 };
    assign _1929 = _415[73:58];
    assign _1928 = _1271[73:58];
    assign _1926 = f_beat == _2441;
    assign _1927 = f_in_fetch & _1926;
    assign _1930 = _1927 ? _1929 : _1928;
    assign _1931 = { gnd,
                     _1930 };
    assign _1978 = _1931 + _1977;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1981 <= _2155;
        else
            _1981 <= _1978;
    end
    assign _1924 = { gnd,
                     _1921 };
    assign _1982 = _1924 < _1981;
    assign _1983 = ~ _1982;
    assign _1987 = _1983 | _1986;
    assign _2001 = _1987 & _2000;
    assign _1920 = _1724[25:24];
    always @* begin
        case (_1920)
        0:
            _1921 = f_clk0;
        1:
            _1921 = _1319;
        2:
            _1921 = _1322;
        default:
            _1921 = _1322;
        endcase
    end
    assign _1923 = _1921 == _2639;
    assign _2005 = _1923 ? _2004 : _2001;
    assign _1914 = f_changed_all & f_chgmask2;
    assign _1916 = _1914 == _466;
    assign _1917 = ~ _1916;
    assign _1913 = f_chgmask2 == _466;
    assign _1918 = _1913 | _1917;
    assign _1907 = _1724[7:0];
    assign _1905 = _1724[15:8];
    assign _1906 = _1283 ^ _1905;
    assign _1908 = _1906 & _1907;
    assign _1910 = _1908 == _466;
    assign _1911 = f_valid2 & _1910;
    assign _1919 = _1911 & _1918;
    assign _2006 = _1919 & _2005;
    assign _2016 = _2006 & _2015;
    assign _2055 = _2016 & _2054;
    assign _2056 = f_in_eval & _2055;
    assign _2060 = _2056 & _2059;
    assign f_fire2 = _2060 & _1745;
    assign _2224 = f_fire2 ? _2687 : _2602;
    assign _1744 = f_policy == _2686;
    assign f_valid3 = _1730[111:111];
    assign _1734 = f_valid3 ? f_chgmask3 : _466;
    assign f_valid2 = _1724[111:111];
    assign _1728 = f_valid2 ? f_chgmask2 : _466;
    assign _1722 = f_valid1 ? f_chgmask1 : _466;
    assign _1716 = f_valid0 ? f_chgmask0 : _466;
    assign _1717 = f_watch | _1716;
    assign _1723 = _1717 | _1722;
    assign _1729 = _1723 | _1728;
    assign f_relevant = _1729 | _1734;
    assign _1736 = f_multi_eff & f_relevant;
    assign _1738 = _1736 == _466;
    assign _1739 = ~ _1738;
    assign f_amb_now = f_in_eval & _1739;
    assign _1741 = ~ f_amb_now;
    assign _1745 = _1741 | _1744;
    assign _1708 = f_changed & f_chg_now;
    assign _3804 = f_changed & f_chg_now;
    assign _3805 = _1707 | _3804;
    assign _3801 = _1255 == _2687;
    assign _3803 = _3801 ? _466 : _1707;
    assign _3800 = _1255 == _2686;
    assign _3806 = _3800 ? _3805 : _3803;
    assign _3808 = _2468 ? _466 : _3806;
    assign _126 = _3808;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1707 <= _466;
        else
            _1707 <= _126;
    end
    assign f_multi_eff = _1707 | _1708;
    assign _1899 = f_chgmask1 & f_multi_eff;
    assign _1901 = _1899 == _466;
    assign _1892 = _1844 == _2639;
    assign _1888 = _1844 == _2203;
    assign _1889 = _1888 & _1869;
    assign _1886 = _1766 == _1840;
    assign _1890 = _1886 | _1889;
    assign _1893 = _1765 ? _1892 : _1890;
    assign _1686 = 16'b1010110011100001;
    assign _3813 = _1688[10:10];
    assign _3812 = _1688[12:12];
    assign _3814 = _3812 ^ _3813;
    assign _3811 = _1688[13:13];
    assign _3815 = _3811 ^ _3814;
    assign _3810 = _1688[15:15];
    assign _3816 = _3810 ^ _3815;
    assign _3809 = _1688[14:0];
    assign _3817 = { _3809,
                     _3816 };
    assign _127 = _3817;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1688 <= _1686;
        else
            _1688 <= _127;
    end
    assign _1883 = _1688[3:0];
    assign _1885 = _1883 == _2625;
    assign _1894 = _1885 | _1893;
    assign _1881 = _1844 == _2639;
    assign _1877 = _1844 == _2203;
    assign _1878 = _1877 & _1869;
    assign _1875 = _1766 == _1840;
    assign _1879 = _1875 | _1878;
    assign _1882 = _1765 ? _1881 : _1879;
    assign _1873 = _1826 == _2639;
    assign _1868 = { _2657,
                     f_adjage1 };
    assign _1869 = _1763 < _1868;
    assign _1863 = _1826 == _2203;
    assign _1870 = _1863 & _1869;
    assign _1861 = _1766 == _1823;
    assign _1871 = _1861 | _1870;
    assign _1874 = _1765 ? _1873 : _1871;
    assign _1860 = _1718[104:103];
    always @* begin
        case (_1860)
        0:
            _1895 = vdd;
        1:
            _1895 = _1874;
        2:
            _1895 = _1882;
        default:
            _1895 = _1894;
        endcase
    end
    assign _129 = host_role;
    assign _3818 = _2468 ? _129 : _1659;
    assign _130 = _3818;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1659 <= _3509;
        else
            _1659 <= _130;
    end
    assign _1661 = _1659 == _2687;
    assign _1859 = ~ _1661;
    assign _1896 = _1859 | _1895;
    assign _3822 = _990 ? _2375 : _3820;
    assign _3820 = _948 ? _2375 : _1006;
    assign _3823 = _933 ? _3822 : _3820;
    assign _3825 = _751 ? _2373 : _3823;
    assign _3827 = _749 ? _2373 : _3825;
    assign _131 = _3827;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1006 <= _2373;
        else
            _1006 <= _131;
    end
    assign _4325 = _3846[7:0];
    assign _4326 = _4325 == _4124;
    assign _4291 = _3846[7:0];
    assign _4292 = _4291 + _4124;
    assign _4293 = { _466,
                     _4292 };
    assign _4287 = 16'b1010000000000001;
    assign _4285 = _4279[15:1];
    assign _4286 = { _2373,
                     _4285 };
    assign _4288 = _4286 ^ _4287;
    assign _4282 = _4279[15:1];
    assign _4283 = { _2373,
                     _4282 };
    assign _4275 = _4269[15:1];
    assign _4276 = { _2373,
                     _4275 };
    assign _4278 = _4276 ^ _4287;
    assign _4272 = _4269[15:1];
    assign _4273 = { _2373,
                     _4272 };
    assign _4265 = _4259[15:1];
    assign _4266 = { _2373,
                     _4265 };
    assign _4268 = _4266 ^ _4287;
    assign _4262 = _4259[15:1];
    assign _4263 = { _2373,
                     _4262 };
    assign _4255 = _4249[15:1];
    assign _4256 = { _2373,
                     _4255 };
    assign _4258 = _4256 ^ _4287;
    assign _4252 = _4249[15:1];
    assign _4253 = { _2373,
                     _4252 };
    assign _4245 = _4239[15:1];
    assign _4246 = { _2373,
                     _4245 };
    assign _4248 = _4246 ^ _4287;
    assign _4242 = _4239[15:1];
    assign _4243 = { _2373,
                     _4242 };
    assign _4235 = _4229[15:1];
    assign _4236 = { _2373,
                     _4235 };
    assign _4238 = _4236 ^ _4287;
    assign _4232 = _4229[15:1];
    assign _4233 = { _2373,
                     _4232 };
    assign _4225 = _4219[15:1];
    assign _4226 = { _2373,
                     _4225 };
    assign _4228 = _4226 ^ _4287;
    assign _4222 = _4219[15:1];
    assign _4223 = { _2373,
                     _4222 };
    assign _4215 = _4209[15:1];
    assign _4216 = { _2373,
                     _4215 };
    assign _4218 = _4216 ^ _4287;
    assign _4212 = _4209[15:1];
    assign _4213 = { _2373,
                     _4212 };
    assign _4208 = { _466,
                     _4124 };
    assign _4209 = _3846 ^ _4208;
    assign _4210 = _4209[0:0];
    assign _4219 = _4210 ? _4218 : _4213;
    assign _4220 = _4219[0:0];
    assign _4229 = _4220 ? _4228 : _4223;
    assign _4230 = _4229[0:0];
    assign _4239 = _4230 ? _4238 : _4233;
    assign _4240 = _4239[0:0];
    assign _4249 = _4240 ? _4248 : _4243;
    assign _4250 = _4249[0:0];
    assign _4259 = _4250 ? _4258 : _4253;
    assign _4260 = _4259[0:0];
    assign _4269 = _4260 ? _4268 : _4263;
    assign _4270 = _4269[0:0];
    assign _4279 = _4270 ? _4278 : _4273;
    assign _4280 = _4279[0:0];
    assign _4289 = _4280 ? _4288 : _4283;
    assign _4203 = 8'b00000111;
    assign _4200 = _4195[6:0];
    assign _4202 = { _4200,
                     _2373 };
    assign _4204 = _4202 ^ _4203;
    assign _4197 = _4195[6:0];
    assign _4199 = { _4197,
                     _2373 };
    assign _4190 = _4185[6:0];
    assign _4192 = { _4190,
                     _2373 };
    assign _4194 = _4192 ^ _4203;
    assign _4187 = _4185[6:0];
    assign _4189 = { _4187,
                     _2373 };
    assign _4180 = _4175[6:0];
    assign _4182 = { _4180,
                     _2373 };
    assign _4184 = _4182 ^ _4203;
    assign _4177 = _4175[6:0];
    assign _4179 = { _4177,
                     _2373 };
    assign _4170 = _4165[6:0];
    assign _4172 = { _4170,
                     _2373 };
    assign _4174 = _4172 ^ _4203;
    assign _4167 = _4165[6:0];
    assign _4169 = { _4167,
                     _2373 };
    assign _4160 = _4155[6:0];
    assign _4162 = { _4160,
                     _2373 };
    assign _4164 = _4162 ^ _4203;
    assign _4157 = _4155[6:0];
    assign _4159 = { _4157,
                     _2373 };
    assign _4150 = _4145[6:0];
    assign _4152 = { _4150,
                     _2373 };
    assign _4154 = _4152 ^ _4203;
    assign _4147 = _4145[6:0];
    assign _4149 = { _4147,
                     _2373 };
    assign _4140 = _4135[6:0];
    assign _4142 = { _4140,
                     _2373 };
    assign _4144 = _4142 ^ _4203;
    assign _4137 = _4135[6:0];
    assign _4139 = { _4137,
                     _2373 };
    assign _4130 = _4125[6:0];
    assign _4132 = { _4130,
                     _2373 };
    assign _4134 = _4132 ^ _4203;
    assign _4127 = _4125[6:0];
    assign _4129 = { _4127,
                     _2373 };
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _4123 <= _466;
        else
            _4123 <= _4120;
    end
    assign _3849 = _137[2:2];
    assign _4124 = _3849 ? _4123 : f_eng_d;
    assign _3848 = _3846[7:0];
    assign _4125 = _3848 ^ _4124;
    assign _4126 = _4125[7:7];
    assign _4135 = _4126 ? _4134 : _4129;
    assign _4136 = _4135[7:7];
    assign _4145 = _4136 ? _4144 : _4139;
    assign _4146 = _4145[7:7];
    assign _4155 = _4146 ? _4154 : _4149;
    assign _4156 = _4155[7:7];
    assign _4165 = _4156 ? _4164 : _4159;
    assign _4166 = _4165[7:7];
    assign _4175 = _4166 ? _4174 : _4169;
    assign _4176 = _4175[7:7];
    assign _4185 = _4176 ? _4184 : _4179;
    assign _4186 = _4185[7:7];
    assign _4195 = _4186 ? _4194 : _4189;
    assign _4196 = _4195[7:7];
    assign _4205 = _4196 ? _4204 : _4199;
    assign _4206 = { _466,
                     _4205 };
    assign _3842 = _3828 == _2687;
    assign _3845 = _3842 ? _2639 : _2203;
    assign _4297 = _3828 == _3509;
    assign _4299 = _4297 ? _2203 : _3845;
    assign _4295 = _3837 ? _4294 : _451;
    assign _4300 = _3831 ? _4299 : _4295;
    assign _132 = _4300;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _451 <= _2203;
        else
            _451 <= _132;
    end
    assign _4316 = _3837 ? _2373 : _3840;
    assign _4312 = f_w_rx_pin[2:2];
    assign _4310 = f_w_rx_op == _3509;
    assign _4311 = _2220 & _4310;
    assign _4313 = _4311 & _4312;
    assign _4308 = _4307 | _292;
    assign _4314 = _4308 | _4313;
    assign _4318 = _4314 ? _2375 : _4316;
    assign _4320 = _3831 ? _2373 : _4318;
    assign _133 = _4320;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3840 <= _2373;
        else
            _3840 <= _133;
    end
    assign _3846 = _3840 ? _3845 : _451;
    always @* begin
        case (_3828)
        0:
            _4294 = _3846;
        1:
            _4294 = _4206;
        2:
            _4294 = _4289;
        default:
            _4294 = _4293;
        endcase
    end
    assign _4324 = _4294 == _2203;
    assign _4322 = _3828 == _2602;
    assign _4327 = _4322 ? _4326 : _4324;
    assign _3833 = f_act_en & _2336;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3836 <= _2373;
        else
            _3836 <= _3833;
    end
    assign _3832 = _137[2:2];
    assign _3837 = _3832 ? _3836 : f_eng_push;
    assign _4328 = _3837 ? _4327 : _1652;
    assign _3828 = _137[1:0];
    assign _3830 = _3828 == _3509;
    assign _3831 = _2468 | _3830;
    assign _4330 = _3831 ? _2373 : _4328;
    assign _134 = _4330;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1652 <= _2373;
        else
            _1652 <= _134;
    end
    assign _4337 = _4336 ^ _141;
    assign _4338 = _4337 & _139;
    assign _4340 = _4338 == _2203;
    assign _4331 = ~ _314;
    assign _4341 = _4331 & _4340;
    assign _4343 = _4341 ? _2375 : _1003;
    assign _4344 = _1135 ? _4343 : _1003;
    assign _4345 = _990 ? _1003 : _4344;
    assign _4346 = _933 ? _4345 : _1003;
    assign _4348 = _751 ? _2373 : _4346;
    assign _4350 = _749 ? _2373 : _4348;
    assign _135 = _4350;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1003 <= _2373;
        else
            _1003 <= _135;
    end
    assign _137 = host_crc_cfg;
    assign _1646 = _137[1:0];
    assign _1648 = _1646 == _3509;
    assign _1649 = ~ _1648;
    assign _1653 = _1649 ? _1652 : _1003;
    assign _139 = host_lane1_sync_mask;
    assign _141 = host_lane1_sync;
    assign _4388 = g_crc[31:16];
    assign _4389 = _4388 ^ _141;
    assign _4390 = _4389 & _139;
    assign _4392 = _4390 == _2203;
    assign _4363 = _981 == _4362;
    assign _4364 = ~ _4363;
    assign _4366 = _4357 ? _4365 : g_crc_bad;
    assign _4367 = _1135 ? _4366 : g_crc_bad;
    assign _4368 = _990 ? g_crc_bad : _4367;
    assign _4369 = _933 ? _4368 : g_crc_bad;
    assign _4371 = _751 ? _2373 : _4369;
    assign _142 = _4371;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            g_crc_bad <= _2373;
        else
            g_crc_bad <= _142;
    end
    assign _4365 = g_crc_bad | _4364;
    assign _4382 = ~ _4365;
    assign _4380 = 6'b000001;
    assign _4381 = g_left == _4380;
    assign _4383 = _4381 ? _4382 : _1000;
    assign _4384 = _4357 ? _4383 : _1000;
    assign _4385 = _1135 ? _4384 : _1000;
    assign _4386 = _990 ? _1000 : _4385;
    assign _4387 = _933 ? _4386 : _1000;
    assign _4375 = ~ _749;
    assign _4373 = ~ _751;
    assign _4372 = g_rx_push & _314;
    assign _4374 = _4372 & _4373;
    assign _4376 = _4374 & _4375;
    assign _143 = _4376;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            g_resid_chk <= _2373;
        else
            g_resid_chk <= _143;
    end
    assign _4393 = g_resid_chk ? _4392 : _4387;
    assign _4395 = _751 ? _2373 : _4393;
    assign _4397 = _749 ? _2373 : _4395;
    assign _144 = _4397;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1000 <= _2373;
        else
            _1000 <= _144;
    end
    assign _4401 = _739 ? _2375 : _4399;
    assign _4399 = _697 ? _2375 : _1016;
    assign _4402 = _682 ? _4401 : _4399;
    assign _4404 = _493 ? _2373 : _4402;
    assign _4406 = _491 ? _2373 : _4404;
    assign _145 = _4406;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1016 <= _2373;
        else
            _1016 <= _145;
    end
    assign _4413 = _4412 ^ _150;
    assign _4414 = _4413 & _148;
    assign _4416 = _4414 == _2203;
    assign _4407 = ~ _370;
    assign _4417 = _4407 & _4416;
    assign _4419 = _4417 ? _2375 : _1013;
    assign _4420 = _1019 ? _4419 : _1013;
    assign _4421 = _739 ? _1013 : _4420;
    assign _4422 = _682 ? _4421 : _1013;
    assign _4424 = _493 ? _2373 : _4422;
    assign _4426 = _491 ? _2373 : _4424;
    assign _146 = _4426;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1013 <= _2373;
        else
            _1013 <= _146;
    end
    assign _148 = host_lane0_sync_mask;
    assign _150 = host_lane0_sync;
    assign _4464 = g_crc_0[31:16];
    assign _4465 = _4464 ^ _150;
    assign _4466 = _4465 & _148;
    assign _4468 = _4466 == _2203;
    assign _4439 = _730 == _4438;
    assign _4440 = ~ _4439;
    assign _4442 = _4433 ? _4441 : g_crc_bad_0;
    assign _4443 = _1019 ? _4442 : g_crc_bad_0;
    assign _4444 = _739 ? g_crc_bad_0 : _4443;
    assign _4445 = _682 ? _4444 : g_crc_bad_0;
    assign _4447 = _493 ? _2373 : _4445;
    assign _151 = _4447;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            g_crc_bad_0 <= _2373;
        else
            g_crc_bad_0 <= _151;
    end
    assign _4441 = g_crc_bad_0 | _4440;
    assign _4458 = ~ _4441;
    assign _4457 = g_left_0 == _4380;
    assign _4459 = _4457 ? _4458 : _1010;
    assign _4460 = _4433 ? _4459 : _1010;
    assign _4461 = _1019 ? _4460 : _1010;
    assign _4462 = _739 ? _1010 : _4461;
    assign _4463 = _682 ? _4462 : _1010;
    assign _4451 = ~ _491;
    assign _4449 = ~ _493;
    assign _4448 = g_rx_push_0 & _370;
    assign _4450 = _4448 & _4449;
    assign _4452 = _4450 & _4451;
    assign _152 = _4452;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            g_resid_chk_0 <= _2373;
        else
            g_resid_chk_0 <= _152;
    end
    assign _4469 = g_resid_chk_0 ? _4468 : _4463;
    assign _4471 = _493 ? _2373 : _4469;
    assign _4473 = _491 ? _2373 : _4471;
    assign _153 = _4473;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1010 <= _2373;
        else
            _1010 <= _153;
    end
    assign _155 = host_match_addr;
    assign _1644 = f_rx_sr[7:1];
    assign _1645 = _1644 == _155;
    assign _1642 = f_rx_sr[7:7];
    assign _1640 = f_rx_sr[6:6];
    assign _1638 = f_rx_sr[5:5];
    assign _1636 = f_rx_sr[4:4];
    assign _1634 = f_rx_sr[3:3];
    assign _1632 = f_rx_sr[2:2];
    assign _1630 = f_rx_sr[1:1];
    assign _1629 = f_rx_sr[0:0];
    assign _1631 = _1629 ^ _1630;
    assign _1633 = _1631 ^ _1632;
    assign _1635 = _1633 ^ _1634;
    assign _1637 = _1635 ^ _1636;
    assign _1639 = _1637 ^ _1638;
    assign _1641 = _1639 ^ _1640;
    assign f_flag6 = _1641 ^ _1642;
    assign _1101 = 6'b100000;
    assign _4528 = 6'b000000;
    assign _4511 = f_rx_used + _4380;
    assign _4509 = f_rx_used - _4380;
    assign _4512 = _3295 ? _4511 : _4509;
    assign _4505 = f_rx_rc - _4380;
    assign _4506 = _3309 ? _4505 : f_rx_rc;
    assign _4501 = ~ _292;
    assign _4495 = ~ f_eng_push;
    assign _4496 = _4307 & _4495;
    assign _4484 = _4307 & f_eng_push;
    assign _4483 = _4482 | _4307;
    assign _4485 = _2265 ? _4484 : _4483;
    assign _4478 = ~ _2265;
    assign _4479 = _4478 & _4307;
    assign _4486 = f_eng_wait ? _4485 : _4479;
    assign _4475 = ~ f_eng_push;
    assign _4474 = ~ f_eng_wait;
    assign _4476 = _4474 & _4475;
    assign _4477 = _292 | _4476;
    assign _4488 = _4477 ? _2373 : _4486;
    assign _156 = _4488;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _4482 <= _2373;
        else
            _4482 <= _156;
    end
    assign _4497 = _4482 | _4496;
    assign _4494 = f_eng_wait & _2265;
    assign _4498 = _4494 & _4497;
    assign _4491 = ~ f_eng_push;
    assign _4492 = _4491 | _2265;
    assign _4303 = f_w_rx_pin[1:1];
    assign _4301 = ~ f_entry_now;
    assign _4302 = _2238 & _4301;
    assign _4304 = _4302 & _4303;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _4307 <= _2373;
        else
            _4307 <= _4304;
    end
    assign _4489 = ~ f_eng_wait;
    assign _4490 = _4489 & _4307;
    assign _4493 = _4490 & _4492;
    assign _4499 = _4493 | _4498;
    assign _157 = _4499;
    assign _4502 = _157 & _4501;
    assign _4500 = ~ _290;
    assign _4503 = _4500 | _4502;
    assign _4514 = _4503 ? _4513 : _4506;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _4517 <= _4528;
        else
            _4517 <= _4514;
    end
    assign f_rx_rc = _4517;
    assign _3291 = f_rx_rc == _4528;
    assign _3308 = ~ _3291;
    assign _160 = host_rx_pop;
    assign _3309 = _160 & _3308;
    assign _3294 = ~ _292;
    assign _3292 = ~ _1102;
    assign _4524 = ~ _4523;
    assign _4520 = f_eng_wait | f_eng_push;
    assign _4518 = _1134 | _1216;
    assign _4519 = _1100 | _4518;
    assign _4521 = _4519 | _4520;
    assign _4525 = _4521 & _4524;
    assign f_rx_push = _4525;
    assign _3293 = f_rx_push & _3292;
    assign _3295 = _3293 & _3294;
    assign _4507 = _3295 ^ _3309;
    assign _4513 = _4507 ? _4512 : f_rx_used;
    assign _4526 = _292 ? _4506 : _4513;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _4529 <= _4528;
        else
            _4529 <= _4526;
    end
    assign f_rx_used = _4529;
    assign _1102 = f_rx_used == _1101;
    assign _1626 = f_rx_sr[0:0];
    assign _4549 = f_tx_sr[7:1];
    assign _4550 = { vdd,
                     _4549 };
    assign _4545 = f_tx_sr[7:4];
    assign _4544 = 4'b1111;
    assign _4546 = { _4544,
                     _4545 };
    assign _4542 = f_tx_sr[7:2];
    assign _4543 = { _2602,
                     _4542 };
    assign _4539 = f_tx_sr[7:1];
    assign _4540 = { vdd,
                     _4539 };
    assign _3567 = f_w_rx_pin[1:0];
    assign _3565 = f_w_rx_op == _3509;
    assign _3568 = _3565 ? _3567 : _3509;
    always @* begin
        case (_3568)
        0:
            _4548 = _4540;
        1:
            _4548 = _4543;
        2:
            _4548 = _4546;
        default:
            _4548 = _1123;
        endcase
    end
    assign _4551 = f_entry_now ? _4550 : _4548;
    assign _4537 = _4120[7:7];
    assign _4536 = _4120[6:6];
    assign _4535 = _4120[5:5];
    assign _4534 = _4120[4:4];
    assign _4533 = _4120[3:3];
    assign _4532 = _4120[2:2];
    assign _4531 = _4120[1:1];
    assign _4530 = _4120[0:0];
    assign _4538 = { _4530,
                     _4531,
                     _4532,
                     _4533,
                     _4534,
                     _4535,
                     _4536,
                     _4537 };
    assign _4120 = f_tx_empty ? _1123 : _4118;
    always @* begin
        case (f_a_tx_op)
        0:
            _4552 = f_tx_sr;
        1:
            _4552 = _4120;
        2:
            _4552 = _4538;
        default:
            _4552 = _4551;
        endcase
    end
    assign _4553 = f_act_en ? _4552 : f_tx_sr;
    assign _163 = _4553;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_tx_sr <= _466;
        else
            f_tx_sr <= _163;
    end
    assign _1622 = f_tx_sr[0:0];
    assign _165 = host_cnt_b;
    assign _4564 = _454 + _1127;
    assign _167 = host_cnt_a;
    assign _169 = host_cnt_updown;
    assign _4565 = _169 ? _4564 : _167;
    assign _4562 = _454 - _1127;
    assign _4559 = _1358[30:29];
    assign _4557 = _1730[99:98];
    assign _4556 = _1724[99:98];
    assign _4555 = _1718[99:98];
    assign _4554 = _1279[99:98];
    always @* begin
        case (f_winner)
        0:
            _4558 = _4554;
        1:
            _4558 = _4555;
        2:
            _4558 = _4556;
        default:
            _4558 = _4557;
        endcase
    end
    assign _4560 = f_entry_now ? _4559 : _4558;
    always @* begin
        case (_4560)
        0:
            _4566 = _454;
        1:
            _4566 = _4562;
        2:
            _4566 = _4565;
        default:
            _4566 = _165;
        endcase
    end
    assign _4567 = f_act_en ? _4566 : _454;
    assign _170 = _4567;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _454 <= _466;
        else
            _454 <= _170;
    end
    assign _1618 = _454 == _466;
    assign f_tx_head_mark = _4117[8:8];
    assign _4574 = ~ f_tx_empty;
    assign _4576 = _4574 & f_tx_head_mark;
    assign _4571 = f_a_tx_op == _2687;
    assign _4569 = f_a_tx_op == _2686;
    assign _4572 = _4569 | _4571;
    assign _4573 = f_act_en & _4572;
    assign _4577 = _4573 ? _4576 : f_tx_last;
    assign _171 = _4577;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_tx_last <= _2373;
        else
            f_tx_last <= _171;
    end
    assign _1852 = _1718[62:62];
    assign _1851 = _1849 == _2625;
    assign _1853 = _1851 & _1852;
    assign _1854 = _1853 & f_tx_last;
    assign _1855 = ~ _1854;
    assign _1849 = _1718[61:58];
    always @* begin
        case (_1849)
        0:
            _1856 = _1855;
        1:
            _1856 = _1618;
        2:
            _1856 = _1622;
        3:
            _1856 = _1626;
        4:
            _1856 = f_tx_empty;
        5:
            _1856 = _1102;
        6:
            _1856 = f_flag6;
        7:
            _1856 = _1645;
        8:
            _1856 = _531;
        9:
            _1856 = _1010;
        10:
            _1856 = _1013;
        11:
            _1856 = _1016;
        12:
            _1856 = _786;
        13:
            _1856 = _1000;
        14:
            _1856 = _1653;
        default:
            _1856 = _1006;
        endcase
    end
    assign _1857 = _1856 ^ _1852;
    assign _1844 = _1718[57:42];
    assign _1846 = _1844 == _2639;
    assign _1834 = _415[105:90];
    assign _1833 = _1274[105:90];
    assign _1831 = f_beat == _701;
    assign _1832 = f_in_fetch & _1831;
    assign _1835 = _1832 ? _1834 : _1833;
    assign _1836 = { gnd,
                     _1835 };
    assign _1837 = _1836 + _1819;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1840 <= _2155;
        else
            _1840 <= _1837;
    end
    assign _1841 = _1840 < _1766;
    assign _1842 = ~ _1841;
    assign _1826 = _1718[41:26];
    assign _1828 = _1826 == _2203;
    assign _1819 = { _2090,
                     _1818 };
    assign _1771 = _415[89:74];
    assign _1770 = _1274[89:74];
    assign _1768 = f_beat == _701;
    assign _1769 = f_in_fetch & _1768;
    assign _1772 = _1769 ? _1771 : _1770;
    assign _1773 = { gnd,
                     _1772 };
    assign _1820 = _1773 + _1819;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1823 <= _2155;
        else
            _1823 <= _1820;
    end
    assign _1766 = { gnd,
                     _1763 };
    assign _1824 = _1766 < _1823;
    assign _1825 = ~ _1824;
    assign _1829 = _1825 | _1828;
    assign _1843 = _1829 & _1842;
    assign _4598 = { _2657,
                     _4597 };
    assign _4592 = _1322 + _6038;
    assign _4588 = _1322 == _2639;
    assign _4589 = ~ _4588;
    assign _4590 = f_tick & _4589;
    assign _4593 = _4590 ? _4592 : _1322;
    assign _4585 = f_a_rst[2:2];
    assign _4586 = f_act_en & _4585;
    assign _4599 = _4586 ? _4598 : _4593;
    assign _4601 = _2468 ? _2203 : _4599;
    assign _172 = _4601;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1322 <= _2203;
        else
            _1322 <= _172;
    end
    assign _2126 = _2096[0:0];
    assign _2128 = _2126 ? _1569 : _699;
    assign _2123 = _2096[1:1];
    assign _2125 = _2123 ? _1543 : _699;
    assign _2129 = _2125 < _2128;
    assign _2130 = _2129 ? _2128 : _2125;
    assign _2118 = _2096[2:2];
    assign _2120 = _2118 ? _1515 : _699;
    assign _2115 = _2096[3:3];
    assign _2117 = _2115 ? _1489 : _699;
    assign _2121 = _2117 < _2120;
    assign _2122 = _2121 ? _2120 : _2117;
    assign _2131 = _2122 < _2130;
    assign _2132 = _2131 ? _2130 : _2122;
    assign _2108 = _2096[4:4];
    assign _2110 = _2108 ? _1459 : _699;
    assign _2105 = _2096[5:5];
    assign _2107 = _2105 ? _1433 : _699;
    assign _2111 = _2107 < _2110;
    assign _2112 = _2111 ? _2110 : _2107;
    assign _2100 = _2096[6:6];
    assign _2102 = _2100 ? _1405 : _699;
    assign _2095 = _415[39:32];
    assign _2094 = _1268[39:32];
    assign _2092 = f_beat == _702;
    assign _2093 = f_in_fetch & _2092;
    assign _2096 = _2093 ? _2095 : _2094;
    assign _2097 = _2096[7:7];
    assign _2099 = _2097 ? _1379 : _699;
    assign _2103 = _2099 < _2102;
    assign _2104 = _2103 ? _2102 : _2099;
    assign _2113 = _2104 < _2112;
    assign _2114 = _2113 ? _2112 : _2104;
    assign _2133 = _2114 < _2132;
    assign _2134 = _2133 ? _2132 : _2114;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_adjage3 <= _699;
        else
            f_adjage3 <= _2134;
    end
    assign _1968 = _1938[0:0];
    assign _1970 = _1968 ? _1569 : _699;
    assign _1965 = _1938[1:1];
    assign _1967 = _1965 ? _1543 : _699;
    assign _1971 = _1967 < _1970;
    assign _1972 = _1971 ? _1970 : _1967;
    assign _1960 = _1938[2:2];
    assign _1962 = _1960 ? _1515 : _699;
    assign _1957 = _1938[3:3];
    assign _1959 = _1957 ? _1489 : _699;
    assign _1963 = _1959 < _1962;
    assign _1964 = _1963 ? _1962 : _1959;
    assign _1973 = _1964 < _1972;
    assign _1974 = _1973 ? _1972 : _1964;
    assign _1950 = _1938[4:4];
    assign _1952 = _1950 ? _1459 : _699;
    assign _1947 = _1938[5:5];
    assign _1949 = _1947 ? _1433 : _699;
    assign _1953 = _1949 < _1952;
    assign _1954 = _1953 ? _1952 : _1949;
    assign _1942 = _1938[6:6];
    assign _1944 = _1942 ? _1405 : _699;
    assign _1937 = _415[55:48];
    assign _4604 = f_beat == _2441;
    assign _4605 = _4604 ? _415 : _1271;
    assign _4602 = _1255 == _2686;
    assign _4606 = _4602 ? _4605 : _1271;
    assign _173 = _4606;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1271 <= _1267;
        else
            _1271 <= _173;
    end
    assign _1936 = _1271[55:48];
    assign _1934 = f_beat == _2441;
    assign _1935 = f_in_fetch & _1934;
    assign _1938 = _1935 ? _1937 : _1936;
    assign _1939 = _1938[7:7];
    assign _1941 = _1939 ? _1379 : _699;
    assign _1945 = _1941 < _1944;
    assign _1946 = _1945 ? _1944 : _1941;
    assign _1955 = _1946 < _1954;
    assign _1956 = _1955 ? _1954 : _1946;
    assign _1975 = _1956 < _1974;
    assign _1976 = _1975 ? _1974 : _1956;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_adjage2 <= _699;
        else
            f_adjage2 <= _1976;
    end
    assign _1810 = _1780[0:0];
    assign _1812 = _1810 ? _1569 : _699;
    assign _1807 = _1780[1:1];
    assign _1809 = _1807 ? _1543 : _699;
    assign _1813 = _1809 < _1812;
    assign _1814 = _1813 ? _1812 : _1809;
    assign _1802 = _1780[2:2];
    assign _1804 = _1802 ? _1515 : _699;
    assign _1799 = _1780[3:3];
    assign _1801 = _1799 ? _1489 : _699;
    assign _1805 = _1801 < _1804;
    assign _1806 = _1805 ? _1804 : _1801;
    assign _1815 = _1806 < _1814;
    assign _1816 = _1815 ? _1814 : _1806;
    assign _1792 = _1780[4:4];
    assign _1794 = _1792 ? _1459 : _699;
    assign _1789 = _1780[5:5];
    assign _1791 = _1789 ? _1433 : _699;
    assign _1795 = _1791 < _1794;
    assign _1796 = _1795 ? _1794 : _1791;
    assign _1784 = _1780[6:6];
    assign _1786 = _1784 ? _1405 : _699;
    assign _1779 = _415[71:64];
    assign _4609 = f_beat == _701;
    assign _4610 = _4609 ? _415 : _1274;
    assign _4607 = _1255 == _2686;
    assign _4611 = _4607 ? _4610 : _1274;
    assign _174 = _4611;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1274 <= _1267;
        else
            _1274 <= _174;
    end
    assign _1778 = _1274[71:64];
    assign _1776 = f_beat == _701;
    assign _1777 = f_in_fetch & _1776;
    assign _1780 = _1777 ? _1779 : _1778;
    assign _1781 = _1780[7:7];
    assign _1783 = _1781 ? _1379 : _699;
    assign _1787 = _1783 < _1786;
    assign _1788 = _1787 ? _1786 : _1783;
    assign _1797 = _1788 < _1796;
    assign _1798 = _1797 ? _1796 : _1788;
    assign _1817 = _1798 < _1816;
    assign _1818 = _1817 ? _1816 : _1798;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_adjage1 <= _699;
        else
            f_adjage1 <= _1818;
    end
    assign _1567 = { _3509,
                     f_tick };
    assign _1564 = f_tage0 + _740;
    assign _4613 = _1255 == _2687;
    assign _4615 = _4613 ? _699 : f_tage0;
    assign _4612 = _1255 == _2686;
    assign _4616 = _4612 ? _1568 : _4615;
    assign _175 = _4616;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_tage0 <= _699;
        else
            f_tage0 <= _175;
    end
    assign _1559 = f_tage0 == _2435;
    assign _1560 = ~ _1559;
    assign _1554 = f_changed[0:0];
    assign _1561 = _1554 & _1560;
    assign _1562 = _1561 & f_tick;
    assign _1565 = _1562 ? _1564 : f_tage0;
    assign _1551 = f_changed[0:0];
    assign _1552 = ~ _1551;
    assign _1550 = f_chg_now[0:0];
    assign _1553 = _1550 & _1552;
    assign _1568 = _1553 ? _1567 : _1565;
    assign _1547 = f_changed_all[0:0];
    assign _1548 = f_in_fetch & _1547;
    assign _1569 = _1548 ? _1568 : _699;
    assign _1545 = _1340[0:0];
    assign _1570 = _1545 ? _1569 : _699;
    assign _1541 = { _3509,
                     f_tick };
    assign _1538 = f_tage1 + _740;
    assign _4618 = _1255 == _2687;
    assign _4620 = _4618 ? _699 : f_tage1;
    assign _4617 = _1255 == _2686;
    assign _4621 = _4617 ? _1542 : _4620;
    assign _176 = _4621;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_tage1 <= _699;
        else
            f_tage1 <= _176;
    end
    assign _1533 = f_tage1 == _2435;
    assign _1534 = ~ _1533;
    assign _1528 = f_changed[1:1];
    assign _1535 = _1528 & _1534;
    assign _1536 = _1535 & f_tick;
    assign _1539 = _1536 ? _1538 : f_tage1;
    assign _1525 = f_changed[1:1];
    assign _1526 = ~ _1525;
    assign _1524 = f_chg_now[1:1];
    assign _1527 = _1524 & _1526;
    assign _1542 = _1527 ? _1541 : _1539;
    assign _1521 = f_changed_all[1:1];
    assign _1522 = f_in_fetch & _1521;
    assign _1543 = _1522 ? _1542 : _699;
    assign _1519 = _1340[1:1];
    assign _1544 = _1519 ? _1543 : _699;
    assign _1571 = _1544 < _1570;
    assign _1572 = _1571 ? _1570 : _1544;
    assign _1513 = { _3509,
                     f_tick };
    assign _1510 = f_tage2 + _740;
    assign _4623 = _1255 == _2687;
    assign _4625 = _4623 ? _699 : f_tage2;
    assign _4622 = _1255 == _2686;
    assign _4626 = _4622 ? _1514 : _4625;
    assign _177 = _4626;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_tage2 <= _699;
        else
            f_tage2 <= _177;
    end
    assign _1505 = f_tage2 == _2435;
    assign _1506 = ~ _1505;
    assign _1500 = f_changed[2:2];
    assign _1507 = _1500 & _1506;
    assign _1508 = _1507 & f_tick;
    assign _1511 = _1508 ? _1510 : f_tage2;
    assign _1497 = f_changed[2:2];
    assign _1498 = ~ _1497;
    assign _1496 = f_chg_now[2:2];
    assign _1499 = _1496 & _1498;
    assign _1514 = _1499 ? _1513 : _1511;
    assign _1493 = f_changed_all[2:2];
    assign _1494 = f_in_fetch & _1493;
    assign _1515 = _1494 ? _1514 : _699;
    assign _1491 = _1340[2:2];
    assign _1516 = _1491 ? _1515 : _699;
    assign _1487 = { _3509,
                     f_tick };
    assign _1484 = f_tage3 + _740;
    assign _4628 = _1255 == _2687;
    assign _4630 = _4628 ? _699 : f_tage3;
    assign _4627 = _1255 == _2686;
    assign _4631 = _4627 ? _1488 : _4630;
    assign _178 = _4631;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_tage3 <= _699;
        else
            f_tage3 <= _178;
    end
    assign _1479 = f_tage3 == _2435;
    assign _1480 = ~ _1479;
    assign _1474 = f_changed[3:3];
    assign _1481 = _1474 & _1480;
    assign _1482 = _1481 & f_tick;
    assign _1485 = _1482 ? _1484 : f_tage3;
    assign _1471 = f_changed[3:3];
    assign _1472 = ~ _1471;
    assign _1470 = f_chg_now[3:3];
    assign _1473 = _1470 & _1472;
    assign _1488 = _1473 ? _1487 : _1485;
    assign _1467 = f_changed_all[3:3];
    assign _1468 = f_in_fetch & _1467;
    assign _1489 = _1468 ? _1488 : _699;
    assign _1465 = _1340[3:3];
    assign _1490 = _1465 ? _1489 : _699;
    assign _1517 = _1490 < _1516;
    assign _1518 = _1517 ? _1516 : _1490;
    assign _1573 = _1518 < _1572;
    assign _1574 = _1573 ? _1572 : _1518;
    assign _1457 = { _3509,
                     f_tick };
    assign _1454 = f_tage4 + _740;
    assign _4633 = _1255 == _2687;
    assign _4635 = _4633 ? _699 : f_tage4;
    assign _4632 = _1255 == _2686;
    assign _4636 = _4632 ? _1458 : _4635;
    assign _179 = _4636;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_tage4 <= _699;
        else
            f_tage4 <= _179;
    end
    assign _1449 = f_tage4 == _2435;
    assign _1450 = ~ _1449;
    assign _1444 = f_changed[4:4];
    assign _1451 = _1444 & _1450;
    assign _1452 = _1451 & f_tick;
    assign _1455 = _1452 ? _1454 : f_tage4;
    assign _1441 = f_changed[4:4];
    assign _1442 = ~ _1441;
    assign _1440 = f_chg_now[4:4];
    assign _1443 = _1440 & _1442;
    assign _1458 = _1443 ? _1457 : _1455;
    assign _1437 = f_changed_all[4:4];
    assign _1438 = f_in_fetch & _1437;
    assign _1459 = _1438 ? _1458 : _699;
    assign _1435 = _1340[4:4];
    assign _1460 = _1435 ? _1459 : _699;
    assign _1431 = { _3509,
                     f_tick };
    assign _1428 = f_tage5 + _740;
    assign _4638 = _1255 == _2687;
    assign _4640 = _4638 ? _699 : f_tage5;
    assign _4637 = _1255 == _2686;
    assign _4641 = _4637 ? _1432 : _4640;
    assign _180 = _4641;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_tage5 <= _699;
        else
            f_tage5 <= _180;
    end
    assign _1423 = f_tage5 == _2435;
    assign _1424 = ~ _1423;
    assign _1418 = f_changed[5:5];
    assign _1425 = _1418 & _1424;
    assign _1426 = _1425 & f_tick;
    assign _1429 = _1426 ? _1428 : f_tage5;
    assign _1415 = f_changed[5:5];
    assign _1416 = ~ _1415;
    assign _1414 = f_chg_now[5:5];
    assign _1417 = _1414 & _1416;
    assign _1432 = _1417 ? _1431 : _1429;
    assign _1411 = f_changed_all[5:5];
    assign _1412 = f_in_fetch & _1411;
    assign _1433 = _1412 ? _1432 : _699;
    assign _1409 = _1340[5:5];
    assign _1434 = _1409 ? _1433 : _699;
    assign _1461 = _1434 < _1460;
    assign _1462 = _1461 ? _1460 : _1434;
    assign _1403 = { _3509,
                     f_tick };
    assign _1400 = f_tage6 + _740;
    assign _4643 = _1255 == _2687;
    assign _4645 = _4643 ? _699 : f_tage6;
    assign _4642 = _1255 == _2686;
    assign _4646 = _4642 ? _1404 : _4645;
    assign _181 = _4646;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_tage6 <= _699;
        else
            f_tage6 <= _181;
    end
    assign _1395 = f_tage6 == _2435;
    assign _1396 = ~ _1395;
    assign _1390 = f_changed[6:6];
    assign _1397 = _1390 & _1396;
    assign _1398 = _1397 & f_tick;
    assign _1401 = _1398 ? _1400 : f_tage6;
    assign _1387 = f_changed[6:6];
    assign _1388 = ~ _1387;
    assign _1386 = f_chg_now[6:6];
    assign _1389 = _1386 & _1388;
    assign _1404 = _1389 ? _1403 : _1401;
    assign _1383 = f_changed_all[6:6];
    assign _1384 = f_in_fetch & _1383;
    assign _1405 = _1384 ? _1404 : _699;
    assign _1381 = _1340[6:6];
    assign _1406 = _1381 ? _1405 : _699;
    assign _1377 = { _3509,
                     f_tick };
    assign _1374 = f_tage7 + _740;
    assign _4648 = _1255 == _2687;
    assign _4650 = _4648 ? _699 : f_tage7;
    assign _4647 = _1255 == _2686;
    assign _4651 = _4647 ? _1378 : _4650;
    assign _182 = _4651;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_tage7 <= _699;
        else
            f_tage7 <= _182;
    end
    assign _1355 = f_tage7 == _2435;
    assign _1356 = ~ _1355;
    assign _1350 = f_changed[7:7];
    assign _1357 = _1350 & _1356;
    assign _1372 = _1357 & f_tick;
    assign _1375 = _1372 ? _1374 : f_tage7;
    assign _1347 = f_changed[7:7];
    assign _1348 = ~ _1347;
    assign _1346 = f_chg_now[7:7];
    assign _1349 = _1346 & _1348;
    assign _1378 = _1349 ? _1377 : _1375;
    assign _1343 = f_changed_all[7:7];
    assign _1344 = f_in_fetch & _1343;
    assign _1379 = _1344 ? _1378 : _699;
    assign _1339 = _415[87:80];
    assign _5985 = f_pkt_g0 | f_pkt_g1;
    assign _5986 = _5985 | f_pkt_gh;
    assign _5984 = f_fetch_rd | f_sweeping;
    assign _5987 = _5984 | _5986;
    assign _5979 = f_store_we | f_rmw_go;
    assign _184 = host_rec_wdata;
    assign _5975 = _415[7:0];
    assign _5972 = _5114[3:0];
    assign _5974 = _5972 == _2625;
    assign _5976 = _5974 ? _5900 : _5975;
    assign _5970 = _415[15:8];
    assign _5967 = _5114[3:0];
    assign _5969 = _5967 == _3228;
    assign _5971 = _5969 ? _5900 : _5970;
    assign _5965 = _415[23:16];
    assign _5963 = 4'b0010;
    assign _5962 = _5114[3:0];
    assign _5964 = _5962 == _5963;
    assign _5966 = _5964 ? _5900 : _5965;
    assign _5960 = _415[31:24];
    assign _5958 = 4'b0011;
    assign _5957 = _5114[3:0];
    assign _5959 = _5957 == _5958;
    assign _5961 = _5959 ? _5900 : _5960;
    assign _5955 = _415[39:32];
    assign _5953 = 4'b0100;
    assign _5952 = _5114[3:0];
    assign _5954 = _5952 == _5953;
    assign _5956 = _5954 ? _5900 : _5955;
    assign _5950 = _415[47:40];
    assign _5948 = 4'b0101;
    assign _5947 = _5114[3:0];
    assign _5949 = _5947 == _5948;
    assign _5951 = _5949 ? _5900 : _5950;
    assign _5945 = _415[55:48];
    assign _5943 = 4'b0110;
    assign _5942 = _5114[3:0];
    assign _5944 = _5942 == _5943;
    assign _5946 = _5944 ? _5900 : _5945;
    assign _5940 = _415[63:56];
    assign _5938 = 4'b0111;
    assign _5937 = _5114[3:0];
    assign _5939 = _5937 == _5938;
    assign _5941 = _5939 ? _5900 : _5940;
    assign _5935 = _415[71:64];
    assign _5932 = _5114[3:0];
    assign _5934 = _5932 == _2282;
    assign _5936 = _5934 ? _5900 : _5935;
    assign _5930 = _415[79:72];
    assign _5928 = 4'b1001;
    assign _5927 = _5114[3:0];
    assign _5929 = _5927 == _5928;
    assign _5931 = _5929 ? _5900 : _5930;
    assign _5925 = _415[87:80];
    assign _5923 = 4'b1010;
    assign _5922 = _5114[3:0];
    assign _5924 = _5922 == _5923;
    assign _5926 = _5924 ? _5900 : _5925;
    assign _5920 = _415[95:88];
    assign _5918 = 4'b1011;
    assign _5917 = _5114[3:0];
    assign _5919 = _5917 == _5918;
    assign _5921 = _5919 ? _5900 : _5920;
    assign _5915 = _415[103:96];
    assign _5913 = 4'b1100;
    assign _5912 = _5114[3:0];
    assign _5914 = _5912 == _5913;
    assign _5916 = _5914 ? _5900 : _5915;
    assign _5910 = _415[111:104];
    assign _5908 = 4'b1101;
    assign _5907 = _5114[3:0];
    assign _5909 = _5907 == _5908;
    assign _5911 = _5909 ? _5900 : _5910;
    assign _5905 = _415[119:112];
    assign _5903 = 4'b1110;
    assign _5902 = _5114[3:0];
    assign _5904 = _5902 == _5903;
    assign _5906 = _5904 ? _5900 : _5905;
    assign _186 = host_pkt_wdata;
    assign _4659 = _4655 ? _186 : _4658;
    assign _187 = _4659;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _4658 <= _466;
        else
            _4658 <= _187;
    end
    assign f_pkt_pd1 = g_byte;
    assign _4666 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _189 = _4666;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_pkt_wd1 <= _466;
        else
            f_pkt_wd1 <= _189;
    end
    assign f_pkt_pd0 = g_byte_0;
    assign _4673 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _191 = _4673;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_pkt_wd0 <= _466;
        else
            f_pkt_wd0 <= _191;
    end
    always @* begin
        case (_2504)
        0:
            _5900 = f_pkt_wd0;
        1:
            _5900 = f_pkt_wd1;
        2:
            _5900 = _4658;
        default:
            _5900 = _4658;
        endcase
    end
    assign _5899 = _415[127:120];
    assign _5896 = _5114[3:0];
    assign _5898 = _5896 == _4544;
    assign _5901 = _5898 ? _5900 : _5899;
    assign _5977 = { _5901,
                     _5906,
                     _5911,
                     _5916,
                     _5921,
                     _5926,
                     _5931,
                     _5936,
                     _5941,
                     _5946,
                     _5951,
                     _5956,
                     _5961,
                     _5966,
                     _5971,
                     _5976 };
    assign _5978 = f_store_we ? _184 : _5977;
    always @(posedge _426) begin
        if (_5979)
            _5980[_5895] <= _5978;
    end
    assign _5893 = f_beat[1:0];
    assign _193 = host_start_loc;
    assign _4686 = _1730[110:105];
    assign _4685 = _1724[110:105];
    assign _4684 = _1718[110:105];
    assign _4683 = _1279[110:105];
    always @* begin
        case (f_winner)
        0:
            _4687 = _4683;
        1:
            _4687 = _4684;
        2:
            _4687 = _4685;
        default:
            _4687 = _4686;
        endcase
    end
    assign _4688 = _4687 == _2304;
    assign _4689 = ~ _4688;
    assign _4690 = _4689 ? _4687 : _2304;
    assign _195 = host_recover_loc;
    assign _4677 = _2468 ? _195 : _4676;
    assign _196 = _4677;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _4676 <= _4528;
        else
            _4676 <= _196;
    end
    assign f_policy = _1358[59:58];
    assign _4680 = f_policy == _2687;
    assign _4681 = _4680 ? _4676 : _2304;
    assign _4682 = f_viol_now ? _4681 : _2304;
    assign _4691 = _2220 ? _4690 : _4682;
    assign _4678 = _1255 == _2687;
    assign _4692 = _4678 ? _4691 : _2304;
    assign _4693 = _2468 ? _193 : _4692;
    assign _197 = _4693;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2304 <= _4528;
        else
            _2304 <= _197;
    end
    assign _5894 = { _2304,
                     _5893 };
    assign _4696 = 13'b0000000000001;
    assign _4697 = f_sw_cnt + _4696;
    assign _4695 = _3674 ? _2657 : f_sw_cnt;
    assign _4698 = f_sweeping ? _4697 : _4695;
    assign _198 = _4698;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_sw_cnt <= _2657;
        else
            f_sw_cnt <= _198;
    end
    assign _5891 = f_sw_cnt[11:4];
    assign _200 = host_rec_waddr;
    always @* begin
        case (_2504)
        0:
            _5114 = f_pkt_wa0;
        1:
            _5114 = f_pkt_wa1;
        2:
            _5114 = _4711;
        default:
            _5114 = _4711;
        endcase
    end
    assign _5111 = f_pkt_addr0[11:0];
    assign _4702 = f_pkt_addr0[11:0];
    assign _4703 = f_pkt_acc0 ? _4702 : f_pkt_wa0;
    assign _201 = _4703;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_pkt_wa0 <= _2702;
        else
            f_pkt_wa0 <= _201;
    end
    assign _5112 = f_pkt_tx_req0 ? _5111 : f_pkt_wa0;
    assign _5108 = f_pkt_addr1[11:0];
    assign _4707 = f_pkt_addr1[11:0];
    assign _4708 = f_pkt_acc1 ? _4707 : f_pkt_wa1;
    assign _202 = _4708;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_pkt_wa1 <= _2702;
        else
            f_pkt_wa1 <= _202;
    end
    assign _5109 = f_pkt_tx_req1 ? _5108 : f_pkt_wa1;
    assign _4712 = _4655 ? _205 : _4711;
    assign _203 = _4712;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _4711 <= _2702;
        else
            _4711 <= _203;
    end
    assign _5110 = f_pkt_g1 ? _5109 : _4711;
    assign _5113 = f_pkt_g0 ? _5112 : _5110;
    assign _2500 = ~ _2499;
    assign _4777 = _2504 == _2687;
    assign _4778 = f_rmw_go & _4777;
    assign _4774 = ~ _4715;
    assign _4775 = f_pkt_gh & _4774;
    assign _4779 = _4775 | _4778;
    assign _4781 = _4779 ? _2373 : _4768;
    assign _4654 = ~ f_sweeping;
    assign _205 = host_pkt_addr;
    assign _2425 = { gnd,
                     _205 };
    assign _2428 = _2425 < _2427;
    assign _2429 = _207 & _2428;
    assign _207 = host_pkt_we;
    assign _4716 = _4655 ? _207 : _4715;
    assign _208 = _4716;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _4715 <= _2373;
        else
            _4715 <= _208;
    end
    assign _4770 = ~ _4715;
    assign _4771 = f_pkt_gh & _4770;
    assign _209 = _4771;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _464 <= _2373;
        else
            _464 <= _209;
    end
    assign _4772 = _4768 | _464;
    assign _210 = _4772;
    assign _2430 = _210 | _2429;
    assign _2431 = _212 & _2430;
    assign _4652 = ~ _2431;
    assign _212 = host_pkt_req;
    assign _4653 = _212 & _4652;
    assign _4655 = _4653 & _4654;
    assign _4783 = _4655 ? _2375 : _4781;
    assign _4785 = f_spec_we ? _2373 : _4783;
    assign _213 = _4785;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _4768 <= _2373;
        else
            _4768 <= _213;
    end
    assign _4763 = f_pkt_tx_req1 | _4762;
    assign _4764 = ~ _4763;
    assign _4740 = f_pkt_tx_req0 | _4739;
    assign _4741 = ~ _4740;
    assign _4742 = _4719 & _4741;
    assign _4765 = _4742 & _4764;
    assign f_pkt_gh = _4765 & _4768;
    assign _5885 = f_pkt_gh & _4715;
    assign _5883 = f_pkt_g1 & _4762;
    assign _4735 = ~ _4734;
    assign _4730 = ~ _4729;
    assign _5865 = ~ _402;
    assign _5866 = _407 & _5865;
    assign _5867 = _5866 | _1057;
    assign _5870 = _5867 ? _2686 : _2687;
    assign _5858 = ~ _1079;
    assign _5859 = _1071 & _5858;
    assign _5860 = _531 | _5859;
    assign _5861 = _5860 | _5850;
    assign _5863 = _5861 ? _2687 : _5857;
    assign _5844 = g_run_0 + _740;
    assign _5841 = g_run_0 + _740;
    assign _5837 = vdd == g_last_0;
    assign _5835 = g_run_0 == _699;
    assign _5836 = ~ _5835;
    assign _5838 = _5836 & _5837;
    assign _5842 = _5838 ? _5841 : _740;
    assign _5833 = _384 == _2687;
    assign _5845 = _5833 ? _5844 : _5842;
    assign _5846 = _5845 == _223;
    assign _5827 = g_run_0 + _740;
    assign _5823 = gnd == g_last_0;
    assign _5821 = g_run_0 == _699;
    assign _5822 = ~ _5821;
    assign _5824 = _5822 & _5823;
    assign _5828 = _5824 ? _5827 : _740;
    assign _5819 = _384 == _2687;
    assign _5830 = _5819 ? _699 : _5828;
    assign _5831 = _5830 == _223;
    assign _5847 = _730 ? _5846 : _5831;
    assign _5848 = _707 & _5847;
    assign _5849 = ~ _5848;
    assign _5815 = g_left_0 == _4380;
    assign _5813 = g_left_0 == _4528;
    assign _5816 = _4433 ? _5815 : _5813;
    assign _5808 = g_cnt_0 + _6038;
    assign _5809 = _5808 == _1032;
    assign _5806 = g_cnt_0 == _1032;
    assign _5810 = _1034 ? _5809 : _5806;
    assign _5804 = ~ _739;
    assign _5805 = _682 & _5804;
    assign _5811 = _5805 & _5810;
    assign _5817 = _5811 & _5816;
    assign _5850 = _5817 & _5849;
    assign _5852 = _5850 ? _2602 : _5803;
    assign _5854 = _739 ? _3509 : _5852;
    assign _5800 = _1079 ? _5798 : _2602;
    assign _5794 = _523 & _521;
    assign _5796 = _5794 ? _2687 : g_mode_0;
    assign _5798 = _1059 ? _2687 : _5796;
    assign _5801 = _1071 ? _5800 : _5798;
    assign _4816 = _1079 ? _4815 : _4788;
    assign _4817 = _1071 ? _4816 : _4788;
    assign _214 = _4817;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _4788 <= _2373;
        else
            _4788 <= _214;
    end
    assign _4829 = ~ _4815;
    assign _4827 = ~ f_lane0_out;
    assign _4828 = _4815 ? f_lane0_out : _4827;
    always @* begin
        case (_398)
        0:
            _4830 = _4815;
        1:
            _4830 = _4828;
        2:
            _4830 = _4829;
        default:
            _4830 = _4815;
        endcase
    end
    assign _4831 = _1079 ? _4830 : _2375;
    assign _4832 = _1071 ? _4831 : f_lane0_out;
    assign _4824 = ~ _1070;
    assign _4821 = _398 == _2687;
    assign _4818 = ~ _407;
    assign _4819 = _498 & _4818;
    assign _4822 = _4819 & _4821;
    assign _4823 = _4822 & _681;
    assign _4825 = _4823 & _4824;
    assign _4833 = _4825 ? _4788 : _4832;
    assign _4835 = _697 ? _2375 : _4833;
    assign _4837 = _1054 ? _2375 : _4835;
    assign _4839 = _493 ? _2375 : _4837;
    assign _4841 = _491 ? _2375 : _4839;
    assign _215 = _4841;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _215;
    end
    assign _695 = _514 == f_lane0_out;
    assign _696 = ~ _695;
    assign _689 = _398 == _2687;
    assign _690 = ~ _689;
    assign _686 = ~ _402;
    assign _217 = host_lane0_readback;
    assign _683 = ~ _407;
    assign _684 = _498 & _683;
    assign _685 = _684 & _217;
    assign _687 = _685 & _686;
    assign _691 = _687 & _690;
    assign _692 = _691 & _681;
    assign _697 = _692 & _696;
    assign _5803 = _697 ? _3509 : _5801;
    assign _659 = _653 == _2203;
    assign _656 = _574 == _653;
    assign _647 = _396[15:2];
    assign _648 = { _3509,
                    _647 };
    assign _644 = _396[15:1];
    assign _645 = { _2373,
                    _644 };
    assign _649 = _645 + _648;
    assign _641 = _396[15:1];
    assign _642 = { _2373,
                    _641 };
    assign _639 = _407 & _525;
    assign _650 = _639 ? _649 : _642;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _653 <= _2203;
        else
            _653 <= _650;
    end
    assign _654 = g_ph_0 == _653;
    assign _638 = ~ _637;
    assign _655 = _638 & _654;
    assign _630 = ~ g_hoff_0;
    assign _607 = _604[17:0];
    assign _603 = 19'b0000000000000000000;
    assign _601 = _537 + _539;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _604 <= _603;
        else
            _604 <= _601;
    end
    assign _605 = _604[18:18];
    assign _606 = ~ _605;
    assign _608 = { _606,
                    _607 };
    assign _599 = _591[17:0];
    assign _597 = _591[18:18];
    assign _598 = ~ _597;
    assign _600 = { _598,
                    _599 };
    assign _609 = _600 < _608;
    assign _594 = _591[17:0];
    assign _589 = ~ _568;
    assign _588 = ~ _587;
    assign _590 = _588 & _589;
    assign _584 = { gnd,
                    g_ph_0 };
    assign _577 = g_ph_0 == _2203;
    assign _578 = { _577,
                    _577 };
    assign _579 = { _578,
                    _578 };
    assign _580 = { _579,
                    _579 };
    assign _581 = { _580,
                    _580 };
    assign _582 = { _581,
                    _577 };
    assign _575 = { gnd,
                    _574 };
    assign _583 = _575 | _582;
    assign _567 = ~ _566;
    assign _5790 = ~ g_hoff_0;
    assign _5787 = _523 & _521;
    assign _5788 = _5787 & _525;
    assign _5789 = _5788 ? _566 : g_hoff_0;
    assign _633 = _617 < g_ph_0;
    assign _634 = ~ _633;
    assign _574 = g_ph_0 - _6038;
    assign _5773 = g_ph_0 + _6038;
    assign _5774 = _637 ? _5773 : g_ph_0;
    assign _5775 = _631 ? _574 : _5774;
    assign _5777 = _528 ? _2203 : _5775;
    assign _5779 = _5777 + _6038;
    assign _4873 = _4869 == _2155;
    assign _4865 = { gnd,
                     _396 };
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _4868 <= _2155;
        else
            _4868 <= _4865;
    end
    assign _4860 = 17'b00000000000000001;
    assign _4859 = { gnd,
                     _396 };
    assign _4861 = _4859 - _4860;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _4864 <= _2155;
        else
            _4864 <= _4861;
    end
    assign _219 = host_lane0_div_frac;
    assign _4877 = { gnd,
                     _219 };
    assign _4879 = _4878[7:0];
    assign _4880 = _4875 ? _4879 : _4850;
    assign _4881 = _4847 ? _4880 : _4850;
    assign _4883 = _493 ? _466 : _4881;
    assign _220 = _4883;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _4850 <= _466;
        else
            _4850 <= _220;
    end
    assign _4876 = { gnd,
                     _4850 };
    assign _4878 = _4876 + _4877;
    assign _4884 = _4878[8:8];
    assign _4885 = _4875 ? _4884 : g_extra;
    assign _4886 = _4847 ? _4885 : g_extra;
    assign _4888 = _493 ? _2373 : _4886;
    assign _221 = _4888;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            g_extra <= _2373;
        else
            g_extra <= _221;
    end
    assign _4869 = g_extra ? _4868 : _4864;
    assign _4855 = { gnd,
                     g_ph_0 };
    assign _4870 = _4855 == _4869;
    assign _4853 = ~ _637;
    assign _4852 = ~ _631;
    assign _4854 = _4852 & _4853;
    assign _4871 = _4854 & _4870;
    assign _4874 = _528 ? _4873 : _4871;
    assign _4851 = ~ _402;
    assign _4875 = _4851 & _4874;
    assign _5781 = _4875 ? _2203 : _5779;
    assign _4846 = ~ _402;
    assign _5770 = ~ _2543;
    assign _5763 = _4734 ? _2375 : _4729;
    assign _2348 = ~ _2347;
    assign _2341 = g_bitpos_0 == _699;
    assign _223 = host_lane0_stuff_len;
    assign _5752 = g_run_0 + _740;
    assign _5753 = _730 ? _5752 : _699;
    assign _5748 = g_run_0 + _740;
    assign _5744 = _730 == g_last_0;
    assign _5742 = g_run_0 == _699;
    assign _5743 = ~ _5742;
    assign _5745 = _5743 & _5744;
    assign _5749 = _5745 ? _5748 : _740;
    assign _5740 = _384 == _2687;
    assign _5754 = _5740 ? _5753 : _5749;
    assign _5755 = _739 ? _5738 : _5754;
    assign _5734 = g_run_0 + _740;
    assign _5735 = _4815 ? _5734 : _699;
    assign _5730 = g_run_0 + _740;
    assign _5726 = _4815 == g_last_0;
    assign _5724 = g_run_0 == _699;
    assign _5725 = ~ _5724;
    assign _5727 = _5725 & _5726;
    assign _5731 = _5727 ? _5730 : _740;
    assign _5722 = _384 == _2687;
    assign _5736 = _5722 ? _5735 : _5731;
    assign _4904 = _4903 ? _4901 : g_lim;
    assign _4905 = g_len_cap ? _4904 : g_lim;
    assign _224 = _4905;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            g_lim <= _466;
        else
            g_lim <= _224;
    end
    assign _1031 = { _466,
                     g_lim };
    assign _226 = host_lane0_frame_bits;
    assign _4411 = g_sr[14:0];
    assign _4412 = { _4411,
                     _730 };
    assign _4906 = _1019 ? _4412 : g_sr;
    assign _4907 = _739 ? g_sr : _4906;
    assign _4908 = _682 ? _4907 : g_sr;
    assign _4910 = _493 ? _2203 : _4908;
    assign _227 = _4910;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            g_sr <= _2203;
        else
            g_sr <= _227;
    end
    assign _4896 = g_sr[3:0];
    assign _229 = host_lane0_len_max;
    assign _4897 = _229 < _4896;
    assign _4898 = _4897 ? _229 : _4896;
    assign _4900 = { _2373,
                     _4898,
                     _699 };
    assign _4894 = { _3509,
                     _361 };
    assign _4901 = _4894 + _4900;
    assign _4902 = { _466,
                     _4901 };
    assign _4903 = _4902 < _226;
    assign _4931 = _4903 ? _2375 : g_len_known;
    assign _4917 = g_cnt_0[5:0];
    assign _4918 = _4917 == _368;
    assign _4913 = g_cnt_0[15:6];
    assign _4915 = _4913 == _2654;
    assign _4911 = ~ _370;
    assign _231 = host_lane0_len_en;
    assign _4912 = _231 & _4911;
    assign _4916 = _4912 & _4915;
    assign _4919 = _4916 & _4918;
    assign _4921 = _4919 ? _2375 : g_len_cap;
    assign _4922 = _1034 ? _4921 : g_len_cap;
    assign _4923 = _1019 ? _4922 : g_len_cap;
    assign _4924 = _739 ? g_len_cap : _4923;
    assign _4925 = _682 ? _4924 : g_len_cap;
    assign _4927 = g_len_cap ? _2373 : _4925;
    assign _4929 = _493 ? _2373 : _4927;
    assign _232 = _4929;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            g_len_cap <= _2373;
        else
            g_len_cap <= _232;
    end
    assign _4932 = g_len_cap ? _4931 : g_len_known;
    assign _4934 = _493 ? _2373 : _4932;
    assign _233 = _4934;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            g_len_known <= _2373;
        else
            g_len_known <= _233;
    end
    assign _1032 = g_len_known ? _1031 : _226;
    assign _5714 = g_cnt_0 + _6038;
    assign _5715 = _1034 ? _5714 : _5712;
    assign _5716 = _1019 ? _5715 : _5712;
    assign _5689 = _739 ? _5688 : _730;
    assign _4812 = _4804[7:7];
    assign _4811 = _4804[6:6];
    assign _4810 = _4804[5:5];
    assign _4809 = _4804[4:4];
    assign _4808 = _4804[3:3];
    assign _4807 = _4804[2:2];
    assign _4806 = _4804[1:1];
    assign _4802 = _4794[7:7];
    assign _4801 = _4794[6:6];
    assign _4800 = _4794[5:5];
    assign _4799 = _4794[4:4];
    assign _4798 = _4794[3:3];
    assign _4797 = _4794[2:2];
    assign _4796 = _4794[1:1];
    assign _4945 = f_pkt_g0 & f_pkt_tx_req0;
    assign _4947 = _4942 ? _2373 : _4945;
    assign _4949 = _4940 ? _2373 : _4947;
    assign _234 = _4949;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _4734 <= _2373;
        else
            _4734 <= _234;
    end
    assign _4953 = _4734 ? _487 : _4952;
    assign _235 = _4953;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _4952 <= _466;
        else
            _4952 <= _235;
    end
    assign _236 = _4952;
    assign _4789 = ~ _407;
    assign _4790 = _409 & _4789;
    assign _4791 = _4790 ? _236 : _4118;
    assign _237 = _4729;
    assign _2346 = ~ _237;
    assign _5590 = _356 + _4380;
    assign _5588 = _356 - _4380;
    assign _5591 = _3923 ? _5590 : _5588;
    assign _1104 = _356 == _1101;
    assign _3922 = ~ _1104;
    assign _3919 = ~ _354;
    assign _239 = host_tx_push;
    assign _3920 = _239 & _3919;
    assign _5584 = _5190 ? _1134 : _2373;
    assign _1214 = _336 & _350;
    assign _1215 = ~ _1214;
    assign _1208 = ~ g_rx_push;
    assign _1202 = g_bitpos + _740;
    assign _1197 = ~ _963;
    assign g_tx_bit = _1187 & _1195;
    assign _1198 = g_tx_bit & _1197;
    assign _1199 = _1198 & g_data_left;
    assign _1200 = _1159 | _1199;
    assign _1203 = _1200 ? _1202 : g_bitpos;
    assign _1205 = _1203 == _699;
    assign _1206 = ~ _1205;
    assign _1171 = _1170 & _350;
    assign _1207 = _1171 & _1206;
    assign _1209 = _1207 & _1208;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1212 <= _2373;
        else
            _1212 <= _1209;
    end
    assign _1164 = g_bitpos == _2435;
    assign _1155 = g_cnt[5:0];
    assign _1156 = _1155 < _255;
    assign _1157 = ~ _1156;
    assign _1151 = g_cnt[15:6];
    assign _1153 = _1151 == _2654;
    assign _1154 = ~ _1153;
    assign _1158 = _1154 | _1157;
    assign _5572 = ~ _346;
    assign _5573 = _350 & _5572;
    assign _5574 = _5573 | _1173;
    assign _5577 = _5574 ? _2686 : _2687;
    assign _5565 = ~ _1195;
    assign _5566 = _1187 & _5565;
    assign _5567 = _786 | _5566;
    assign _5568 = _5567 | _5557;
    assign _5570 = _5568 ? _2687 : _5564;
    assign _5551 = g_run + _740;
    assign _5548 = g_run + _740;
    assign _5544 = vdd == g_last;
    assign _5542 = g_run == _699;
    assign _5543 = ~ _5542;
    assign _5545 = _5543 & _5544;
    assign _5549 = _5545 ? _5548 : _740;
    assign _5540 = _328 == _2687;
    assign _5552 = _5540 ? _5551 : _5549;
    assign _5553 = _5552 == _247;
    assign _5534 = g_run + _740;
    assign _5530 = gnd == g_last;
    assign _5528 = g_run == _699;
    assign _5529 = ~ _5528;
    assign _5531 = _5529 & _5530;
    assign _5535 = _5531 ? _5534 : _740;
    assign _5526 = _328 == _2687;
    assign _5537 = _5526 ? _699 : _5535;
    assign _5538 = _5537 == _247;
    assign _5554 = _981 ? _5553 : _5538;
    assign _5555 = _958 & _5554;
    assign _5556 = ~ _5555;
    assign _5522 = g_left == _4380;
    assign _5520 = g_left == _4528;
    assign _5523 = _4357 ? _5522 : _5520;
    assign _5515 = g_cnt + _6038;
    assign _5516 = _5515 == _1148;
    assign _5513 = g_cnt == _1148;
    assign _5517 = _1150 ? _5516 : _5513;
    assign _5511 = ~ _990;
    assign _5512 = _933 & _5511;
    assign _5518 = _5512 & _5517;
    assign _5524 = _5518 & _5523;
    assign _5557 = _5524 & _5556;
    assign _5559 = _5557 ? _2602 : _5510;
    assign _5561 = _990 ? _3509 : _5559;
    assign _5507 = _1195 ? _5505 : _2602;
    assign _5501 = _778 & _776;
    assign _5503 = _5501 ? _2687 : g_mode;
    assign _5505 = _1175 ? _2687 : _5503;
    assign _5508 = _1187 ? _5507 : _5505;
    assign _4984 = _1195 ? _4983 : _4956;
    assign _4985 = _1187 ? _4984 : _4956;
    assign _240 = _4985;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _4956 <= _2373;
        else
            _4956 <= _240;
    end
    assign _4997 = ~ _4983;
    assign _4995 = ~ f_lane1_out;
    assign _4996 = _4983 ? f_lane1_out : _4995;
    always @* begin
        case (_344)
        0:
            _4998 = _4983;
        1:
            _4998 = _4996;
        2:
            _4998 = _4997;
        default:
            _4998 = _4983;
        endcase
    end
    assign _4999 = _1195 ? _4998 : _2375;
    assign _5000 = _1187 ? _4999 : f_lane1_out;
    assign _4992 = ~ _1186;
    assign _4989 = _344 == _2687;
    assign _4986 = ~ _350;
    assign _4987 = _756 & _4986;
    assign _4990 = _4987 & _4989;
    assign _4991 = _4990 & _932;
    assign _4993 = _4991 & _4992;
    assign _5001 = _4993 ? _4956 : _5000;
    assign _5003 = _948 ? _2375 : _5001;
    assign _5005 = _1170 ? _2375 : _5003;
    assign _5007 = _751 ? _2375 : _5005;
    assign _5009 = _749 ? _2375 : _5007;
    assign _241 = _5009;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _241;
    end
    assign _946 = _769 == f_lane1_out;
    assign _947 = ~ _946;
    assign _910 = _904 == _2203;
    assign _907 = _825 == _904;
    assign _898 = _340[15:2];
    assign _899 = { _3509,
                    _898 };
    assign _895 = _340[15:1];
    assign _896 = { _2373,
                    _895 };
    assign _900 = _896 + _899;
    assign _892 = _340[15:1];
    assign _893 = { _2373,
                    _892 };
    assign _890 = _350 & _780;
    assign _901 = _890 ? _900 : _893;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _904 <= _2203;
        else
            _904 <= _901;
    end
    assign _905 = g_ph == _904;
    assign _889 = ~ _888;
    assign _906 = _889 & _905;
    assign _881 = ~ g_hoff;
    assign _858 = _855[17:0];
    assign _852 = _792 + _794;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _855 <= _603;
        else
            _855 <= _852;
    end
    assign _856 = _855[18:18];
    assign _857 = ~ _856;
    assign _859 = { _857,
                    _858 };
    assign _850 = _842[17:0];
    assign _848 = _842[18:18];
    assign _849 = ~ _848;
    assign _851 = { _849,
                    _850 };
    assign _860 = _851 < _859;
    assign _845 = _842[17:0];
    assign _840 = ~ _820;
    assign _839 = ~ _838;
    assign _841 = _839 & _840;
    assign _835 = { gnd,
                    g_ph };
    assign _828 = g_ph == _2203;
    assign _829 = { _828,
                    _828 };
    assign _830 = { _829,
                    _829 };
    assign _831 = { _830,
                    _830 };
    assign _832 = { _831,
                    _831 };
    assign _833 = { _832,
                    _828 };
    assign _826 = { gnd,
                    _825 };
    assign _834 = _826 | _833;
    assign _819 = ~ _818;
    assign _5497 = ~ g_hoff;
    assign _5494 = _778 & _776;
    assign _5495 = _5494 & _780;
    assign _5496 = _5495 ? _818 : g_hoff;
    assign _884 = _868 < g_ph;
    assign _885 = ~ _884;
    assign _825 = g_ph - _6038;
    assign _5480 = g_ph + _6038;
    assign _5481 = _888 ? _5480 : g_ph;
    assign _5482 = _882 ? _825 : _5481;
    assign _5484 = _783 ? _2203 : _5482;
    assign _5486 = _5484 + _6038;
    assign _5041 = _5037 == _2155;
    assign _5033 = { gnd,
                     _340 };
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _5036 <= _2155;
        else
            _5036 <= _5033;
    end
    assign _5027 = { gnd,
                     _340 };
    assign _5029 = _5027 - _4860;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _5032 <= _2155;
        else
            _5032 <= _5029;
    end
    assign _243 = host_lane1_div_frac;
    assign _5045 = { gnd,
                     _243 };
    assign _5047 = _5046[7:0];
    assign _5048 = _5043 ? _5047 : _5018;
    assign _5049 = _5015 ? _5048 : _5018;
    assign _5051 = _751 ? _466 : _5049;
    assign _244 = _5051;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _5018 <= _466;
        else
            _5018 <= _244;
    end
    assign _5044 = { gnd,
                     _5018 };
    assign _5046 = _5044 + _5045;
    assign _5052 = _5046[8:8];
    assign _5053 = _5043 ? _5052 : g_extra_0;
    assign _5054 = _5015 ? _5053 : g_extra_0;
    assign _5056 = _751 ? _2373 : _5054;
    assign _245 = _5056;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            g_extra_0 <= _2373;
        else
            g_extra_0 <= _245;
    end
    assign _5037 = g_extra_0 ? _5036 : _5032;
    assign _5023 = { gnd,
                     g_ph };
    assign _5038 = _5023 == _5037;
    assign _5021 = ~ _888;
    assign _5020 = ~ _882;
    assign _5022 = _5020 & _5021;
    assign _5039 = _5022 & _5038;
    assign _5042 = _783 ? _5041 : _5039;
    assign _5019 = ~ _346;
    assign _5043 = _5019 & _5042;
    assign _5488 = _5043 ? _2203 : _5486;
    assign _5014 = ~ _346;
    assign _5477 = ~ _2519;
    assign _5470 = _4757 ? _2375 : _4752;
    assign _2364 = ~ _2363;
    assign _2357 = g_bitpos == _699;
    assign _247 = host_lane1_stuff_len;
    assign _5459 = g_run + _740;
    assign _5460 = _981 ? _5459 : _699;
    assign _5455 = g_run + _740;
    assign _5451 = _981 == g_last;
    assign _5449 = g_run == _699;
    assign _5450 = ~ _5449;
    assign _5452 = _5450 & _5451;
    assign _5456 = _5452 ? _5455 : _740;
    assign _5447 = _328 == _2687;
    assign _5461 = _5447 ? _5460 : _5456;
    assign _5462 = _990 ? _5445 : _5461;
    assign _5441 = g_run + _740;
    assign _5442 = _4983 ? _5441 : _699;
    assign _5437 = g_run + _740;
    assign _5433 = _4983 == g_last;
    assign _5431 = g_run == _699;
    assign _5432 = ~ _5431;
    assign _5434 = _5432 & _5433;
    assign _5438 = _5434 ? _5437 : _740;
    assign _5429 = _328 == _2687;
    assign _5443 = _5429 ? _5442 : _5438;
    assign _5072 = _5071 ? _5069 : g_lim_0;
    assign _5073 = g_len_cap_0 ? _5072 : g_lim_0;
    assign _248 = _5073;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            g_lim_0 <= _466;
        else
            g_lim_0 <= _248;
    end
    assign _1147 = { _466,
                     g_lim_0 };
    assign _250 = host_lane1_frame_bits;
    assign _4335 = g_sr_0[14:0];
    assign _4336 = { _4335,
                     _981 };
    assign _5074 = _1135 ? _4336 : g_sr_0;
    assign _5075 = _990 ? g_sr_0 : _5074;
    assign _5076 = _933 ? _5075 : g_sr_0;
    assign _5078 = _751 ? _2203 : _5076;
    assign _251 = _5078;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            g_sr_0 <= _2203;
        else
            g_sr_0 <= _251;
    end
    assign _5064 = g_sr_0[3:0];
    assign _253 = host_lane1_len_max;
    assign _5065 = _253 < _5064;
    assign _5066 = _5065 ? _253 : _5064;
    assign _5068 = { _2373,
                     _5066,
                     _699 };
    assign _255 = host_lane1_skip;
    assign _5062 = { _3509,
                     _255 };
    assign _5069 = _5062 + _5068;
    assign _5070 = { _466,
                     _5069 };
    assign _5071 = _5070 < _250;
    assign _5099 = _5071 ? _2375 : g_len_known_0;
    assign _5085 = g_cnt[5:0];
    assign _5086 = _5085 == _312;
    assign _5081 = g_cnt[15:6];
    assign _5083 = _5081 == _2654;
    assign _5079 = ~ _314;
    assign _257 = host_lane1_len_en;
    assign _5080 = _257 & _5079;
    assign _5084 = _5080 & _5083;
    assign _5087 = _5084 & _5086;
    assign _5089 = _5087 ? _2375 : g_len_cap_0;
    assign _5090 = _1150 ? _5089 : g_len_cap_0;
    assign _5091 = _1135 ? _5090 : g_len_cap_0;
    assign _5092 = _990 ? g_len_cap_0 : _5091;
    assign _5093 = _933 ? _5092 : g_len_cap_0;
    assign _5095 = g_len_cap_0 ? _2373 : _5093;
    assign _5097 = _751 ? _2373 : _5095;
    assign _258 = _5097;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            g_len_cap_0 <= _2373;
        else
            g_len_cap_0 <= _258;
    end
    assign _5100 = g_len_cap_0 ? _5099 : g_len_known_0;
    assign _5102 = _751 ? _2373 : _5100;
    assign _259 = _5102;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            g_len_known_0 <= _2373;
        else
            g_len_known_0 <= _259;
    end
    assign _1148 = g_len_known_0 ? _1147 : _250;
    assign _5421 = g_cnt + _6038;
    assign _5422 = _1150 ? _5421 : _5419;
    assign _5423 = _1135 ? _5422 : _5419;
    assign _5396 = _990 ? _5395 : _981;
    assign _4980 = _4972[7:7];
    assign _4979 = _4972[6:6];
    assign _4978 = _4972[5:5];
    assign _4977 = _4972[4:4];
    assign _4976 = _4972[3:3];
    assign _4975 = _4972[2:2];
    assign _4974 = _4972[1:1];
    assign _4970 = _4962[7:7];
    assign _4969 = _4962[6:6];
    assign _4968 = _4962[5:5];
    assign _4967 = _4962[4:4];
    assign _4966 = _4962[3:3];
    assign _4965 = _4962[2:2];
    assign _4964 = _4962[1:1];
    assign _486 = _415[127:120];
    assign _485 = _415[119:112];
    assign _484 = _415[111:104];
    assign _483 = _415[103:96];
    assign _482 = _415[95:88];
    assign _481 = _415[87:80];
    assign _480 = _415[79:72];
    assign _479 = _415[71:64];
    assign _478 = _415[63:56];
    assign _477 = _415[55:48];
    assign _476 = _415[47:40];
    assign _475 = _415[39:32];
    assign _474 = _415[31:24];
    assign _473 = _415[23:16];
    assign _472 = _415[15:8];
    assign _471 = _415[7:0];
    assign _5116 = _5115[3:0];
    assign _260 = _5116;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _470 <= _2625;
        else
            _470 <= _260;
    end
    always @* begin
        case (_470)
        0:
            _487 = _471;
        1:
            _487 = _472;
        2:
            _487 = _473;
        3:
            _487 = _474;
        4:
            _487 = _475;
        5:
            _487 = _476;
        6:
            _487 = _477;
        7:
            _487 = _478;
        8:
            _487 = _479;
        9:
            _487 = _480;
        10:
            _487 = _481;
        11:
            _487 = _482;
        12:
            _487 = _483;
        13:
            _487 = _484;
        14:
            _487 = _485;
        default:
            _487 = _486;
        endcase
    end
    assign _4761 = _336 & _350;
    assign _4762 = _4761 & f_pkt_wv1;
    assign _2517 = f_pkt_addr1 < _2427;
    assign _2518 = ~ _2517;
    assign _2512 = { gnd,
                     _457 };
    assign _262 = host_pkt1_start;
    assign _2511 = { gnd,
                     _262 };
    assign f_pkt_addr1 = _2511 + _2512;
    assign _2514 = f_pkt_addr1[12:12];
    assign _2515 = ~ _2514;
    assign _264 = host_pkt1_len;
    assign _5129 = 12'b000000000001;
    assign _5130 = _457 + _5129;
    assign _5127 = _457 + _5129;
    assign _5125 = f_pkt_g1 & f_pkt_tx_req1;
    assign _5128 = _5125 ? _5127 : _457;
    assign _2506 = _2504 == _2686;
    assign f_pkt_wr1 = f_rmw_go & _2506;
    assign _5118 = f_pkt_wr1 ? _2373 : f_pkt_wv1;
    assign _5120 = f_pkt_acc1 ? _2375 : _5118;
    assign _5122 = f_spec_we ? _2373 : _5120;
    assign _265 = _5122;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_pkt_wv1 <= _2373;
        else
            f_pkt_wv1 <= _265;
    end
    assign _2488 = ~ f_pkt_wv1;
    assign _2508 = _2488 | f_pkt_wr1;
    assign _2483 = _336 & _350;
    assign f_pkt_push1 = _1213 & _2483;
    assign _2509 = f_pkt_push1 & _2508;
    assign f_pkt_acc1 = _2509 & _2519;
    assign _5131 = f_pkt_acc1 ? _5130 : _5128;
    assign _5133 = _5124 ? _2702 : _5131;
    assign _266 = _5133;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _457 <= _2702;
        else
            _457 <= _266;
    end
    assign _2510 = _457 < _264;
    assign _2516 = _2510 & _2515;
    assign _2519 = _2516 & _2518;
    assign _4758 = ~ _4757;
    assign _4753 = ~ _4752;
    assign _2385 = _778 | _756;
    assign _5141 = _5124 ? _2375 : _4747;
    assign _5143 = _5139 ? _2373 : _5141;
    assign _267 = _5143;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _4747 <= _2373;
        else
            _4747 <= _267;
    end
    assign _4743 = ~ _350;
    assign _4744 = _336 & _4743;
    assign _4748 = _4744 & _4747;
    assign _4749 = _4748 & _2385;
    assign _4754 = _4749 & _4753;
    assign _4759 = _4754 & _4758;
    assign f_pkt_tx_req1 = _4759 & _2519;
    assign _5106 = f_pkt_tx_req1 | _4762;
    assign _5167 = f_pkt_wr0 ? _2373 : f_pkt_wv0;
    assign _445 = 7'b1000000;
    assign _5147 = _445 < _269;
    assign _269 = host_spec_locs;
    assign _5145 = _269 == _2682;
    assign _5148 = _5145 | _5147;
    assign _5150 = _5148 ? _445 : _269;
    assign _5151 = f_spec_we ? _5150 : _448;
    assign _270 = _5151;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _448 <= _445;
        else
            _448 <= _270;
    end
    assign _2427 = { _448,
                     _4528 };
    assign _2541 = f_pkt_addr0 < _2427;
    assign _2542 = ~ _2541;
    assign _2536 = { gnd,
                     _460 };
    assign _272 = host_pkt0_start;
    assign _2535 = { gnd,
                     _272 };
    assign f_pkt_addr0 = _2535 + _2536;
    assign _2538 = f_pkt_addr0[12:12];
    assign _2539 = ~ _2538;
    assign _274 = host_pkt0_len;
    assign _5157 = _460 + _5129;
    assign _5154 = _460 + _5129;
    assign _5152 = f_pkt_g0 & f_pkt_tx_req0;
    assign _5155 = _5152 ? _5154 : _460;
    assign _5158 = f_pkt_acc0 ? _5157 : _5155;
    assign _5160 = _4942 ? _2702 : _5158;
    assign _275 = _5160;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _460 <= _2702;
        else
            _460 <= _275;
    end
    assign _2534 = _460 < _274;
    assign _2540 = _2534 & _2539;
    assign _2543 = _2540 & _2542;
    assign _5163 = f_pkt_g1 ? _2686 : _2687;
    assign _5165 = f_pkt_g0 ? _3509 : _5163;
    assign _276 = _5165;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2504 <= _3509;
        else
            _2504 <= _276;
    end
    assign _2530 = _2504 == _3509;
    assign f_pkt_wr0 = f_rmw_go & _2530;
    assign _2528 = ~ f_pkt_wv0;
    assign _2532 = _2528 | f_pkt_wr0;
    assign _2523 = _409 & _407;
    assign f_pkt_push0 = _1097 & _2523;
    assign _2533 = f_pkt_push0 & _2532;
    assign f_pkt_acc0 = _2533 & _2543;
    assign _5169 = f_pkt_acc0 ? _2375 : _5167;
    assign _5171 = f_spec_we ? _2373 : _5169;
    assign _277 = _5171;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_pkt_wv0 <= _2373;
        else
            f_pkt_wv0 <= _277;
    end
    assign _4738 = _409 & _407;
    assign _4739 = _4738 & f_pkt_wv0;
    assign _5103 = f_pkt_tx_req0 | _4739;
    assign _5104 = ~ _5103;
    assign _5105 = _4719 & _5104;
    assign f_pkt_g1 = _5105 & _5106;
    assign _5172 = f_pkt_g1 & f_pkt_tx_req1;
    assign _5174 = _5124 ? _2373 : _5172;
    assign _5176 = _5139 ? _2373 : _5174;
    assign _278 = _5176;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _4757 <= _2373;
        else
            _4757 <= _278;
    end
    assign _5180 = _4757 ? _487 : _5179;
    assign _279 = _5180;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _5179 <= _466;
        else
            _5179 <= _279;
    end
    assign _280 = _5179;
    assign _4114 = _3926 == _3501;
    assign _4115 = _3923 & _4114;
    assign _4112 = 9'b000000000;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _4116 <= _4112;
        else
            if (_4115)
                _4116 <= _3916;
    end
    assign _4108 = _3926 == _3495;
    assign _4109 = _3923 & _4108;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _4110 <= _4112;
        else
            if (_4109)
                _4110 <= _3916;
    end
    assign _4102 = _3926 == _3489;
    assign _4103 = _3923 & _4102;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _4104 <= _4112;
        else
            if (_4103)
                _4104 <= _3916;
    end
    assign _4096 = _3926 == _3483;
    assign _4097 = _3923 & _4096;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _4098 <= _4112;
        else
            if (_4097)
                _4098 <= _3916;
    end
    assign _4090 = _3926 == _3477;
    assign _4091 = _3923 & _4090;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _4092 <= _4112;
        else
            if (_4091)
                _4092 <= _3916;
    end
    assign _4084 = _3926 == _3471;
    assign _4085 = _3923 & _4084;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _4086 <= _4112;
        else
            if (_4085)
                _4086 <= _3916;
    end
    assign _4078 = _3926 == _3465;
    assign _4079 = _3923 & _4078;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _4080 <= _4112;
        else
            if (_4079)
                _4080 <= _3916;
    end
    assign _4072 = _3926 == _3459;
    assign _4073 = _3923 & _4072;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _4074 <= _4112;
        else
            if (_4073)
                _4074 <= _3916;
    end
    assign _4066 = _3926 == _3453;
    assign _4067 = _3923 & _4066;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _4068 <= _4112;
        else
            if (_4067)
                _4068 <= _3916;
    end
    assign _4060 = _3926 == _3447;
    assign _4061 = _3923 & _4060;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _4062 <= _4112;
        else
            if (_4061)
                _4062 <= _3916;
    end
    assign _4054 = _3926 == _3441;
    assign _4055 = _3923 & _4054;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _4056 <= _4112;
        else
            if (_4055)
                _4056 <= _3916;
    end
    assign _4048 = _3926 == _3435;
    assign _4049 = _3923 & _4048;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _4050 <= _4112;
        else
            if (_4049)
                _4050 <= _3916;
    end
    assign _4042 = _3926 == _3429;
    assign _4043 = _3923 & _4042;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _4044 <= _4112;
        else
            if (_4043)
                _4044 <= _3916;
    end
    assign _4036 = _3926 == _3423;
    assign _4037 = _3923 & _4036;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _4038 <= _4112;
        else
            if (_4037)
                _4038 <= _3916;
    end
    assign _4030 = _3926 == _3417;
    assign _4031 = _3923 & _4030;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _4032 <= _4112;
        else
            if (_4031)
                _4032 <= _3916;
    end
    assign _4024 = _3926 == _3411;
    assign _4025 = _3923 & _4024;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _4026 <= _4112;
        else
            if (_4025)
                _4026 <= _3916;
    end
    assign _4018 = _3926 == _3405;
    assign _4019 = _3923 & _4018;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _4020 <= _4112;
        else
            if (_4019)
                _4020 <= _3916;
    end
    assign _4012 = _3926 == _3399;
    assign _4013 = _3923 & _4012;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _4014 <= _4112;
        else
            if (_4013)
                _4014 <= _3916;
    end
    assign _4006 = _3926 == _3393;
    assign _4007 = _3923 & _4006;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _4008 <= _4112;
        else
            if (_4007)
                _4008 <= _3916;
    end
    assign _4000 = _3926 == _3387;
    assign _4001 = _3923 & _4000;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _4002 <= _4112;
        else
            if (_4001)
                _4002 <= _3916;
    end
    assign _3994 = _3926 == _3381;
    assign _3995 = _3923 & _3994;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3996 <= _4112;
        else
            if (_3995)
                _3996 <= _3916;
    end
    assign _3988 = _3926 == _3375;
    assign _3989 = _3923 & _3988;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3990 <= _4112;
        else
            if (_3989)
                _3990 <= _3916;
    end
    assign _3982 = _3926 == _3369;
    assign _3983 = _3923 & _3982;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3984 <= _4112;
        else
            if (_3983)
                _3984 <= _3916;
    end
    assign _3976 = _3926 == _3363;
    assign _3977 = _3923 & _3976;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3978 <= _4112;
        else
            if (_3977)
                _3978 <= _3916;
    end
    assign _3970 = _3926 == _3357;
    assign _3971 = _3923 & _3970;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3972 <= _4112;
        else
            if (_3971)
                _3972 <= _3916;
    end
    assign _3964 = _3926 == _3351;
    assign _3965 = _3923 & _3964;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3966 <= _4112;
        else
            if (_3965)
                _3966 <= _3916;
    end
    assign _3958 = _3926 == _3345;
    assign _3959 = _3923 & _3958;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3960 <= _4112;
        else
            if (_3959)
                _3960 <= _3916;
    end
    assign _3952 = _3926 == _3339;
    assign _3953 = _3923 & _3952;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3954 <= _4112;
        else
            if (_3953)
                _3954 <= _3916;
    end
    assign _3946 = _3926 == _3333;
    assign _3947 = _3923 & _3946;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3948 <= _4112;
        else
            if (_3947)
                _3948 <= _3916;
    end
    assign _3940 = _3926 == _3327;
    assign _3941 = _3923 & _3940;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3942 <= _4112;
        else
            if (_3941)
                _3942 <= _3916;
    end
    assign _3934 = _3926 == _2615;
    assign _3935 = _3923 & _3934;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3936 <= _4112;
        else
            if (_3935)
                _3936 <= _3916;
    end
    assign _5182 = _3926 + _2615;
    assign _5183 = _3923 ? _5182 : _3926;
    assign _281 = _5183;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3926 <= _2613;
        else
            _3926 <= _281;
    end
    assign _3928 = _3926 == _2613;
    assign _3929 = _3923 & _3928;
    assign _5190 = _1134 & _1216;
    assign _5191 = _5190 ? g_byte : _5188;
    assign _5189 = _5185 ? g_byte : _5188;
    assign _5192 = _1220 ? _5191 : _5189;
    assign _282 = _5192;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _5188 <= _466;
        else
            _5188 <= _282;
    end
    assign _5293 = _1134 ? _5188 : g_byte;
    assign _5200 = _5199 ? f_eng_d : _5197;
    assign _5198 = _5194 ? f_eng_d : _5197;
    assign _5201 = _2265 ? _5200 : _5198;
    assign _5202 = _292 ? _5197 : _5201;
    assign _283 = _5202;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _5197 <= _466;
        else
            _5197 <= _283;
    end
    assign _3902 = f_rx_sr[0:0];
    assign _3904 = { _3902,
                     _2682 };
    assign _3900 = f_rx_sr[7:7];
    assign _3901 = { _2682,
                     _3900 };
    assign _3905 = f_rx_msb ? _3904 : _3901;
    assign _3895 = f_rx_sr[1:0];
    assign _3897 = { _3895,
                     _4528 };
    assign _3893 = f_rx_sr[7:6];
    assign _3894 = { _4528,
                     _3893 };
    assign _3898 = f_rx_msb ? _3897 : _3894;
    assign _3888 = f_rx_sr[2:0];
    assign _3890 = { _3888,
                     _2613 };
    assign _3886 = f_rx_sr[7:5];
    assign _3887 = { _2613,
                     _3886 };
    assign _3891 = f_rx_msb ? _3890 : _3887;
    assign _3881 = f_rx_sr[3:0];
    assign _3883 = { _3881,
                     _2625 };
    assign _3879 = f_rx_sr[7:4];
    assign _3880 = { _2625,
                     _3879 };
    assign _3884 = f_rx_msb ? _3883 : _3880;
    assign _3874 = f_rx_sr[4:0];
    assign _3876 = { _3874,
                     _699 };
    assign _3872 = f_rx_sr[7:3];
    assign _3873 = { _699,
                     _3872 };
    assign _3877 = f_rx_msb ? _3876 : _3873;
    assign _3867 = f_rx_sr[5:0];
    assign _3869 = { _3867,
                     _3509 };
    assign _3865 = f_rx_sr[7:2];
    assign _3866 = { _3509,
                     _3865 };
    assign _3870 = f_rx_msb ? _3869 : _3866;
    assign _3860 = f_rx_sr[6:0];
    assign _3862 = { _3860,
                     _2373 };
    assign _3858 = f_rx_sr[7:1];
    assign _3859 = { _2373,
                     _3858 };
    assign _3863 = f_rx_msb ? _3862 : _3859;
    assign _5206 = f_a_rx_op == _2687;
    assign _5208 = _5206 ? _2375 : f_rx_msb;
    assign _5204 = f_a_rx_op == _2686;
    assign _5210 = _5204 ? _2373 : _5208;
    assign _5211 = f_act_en ? _5210 : f_rx_msb;
    assign _284 = _5211;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_rx_msb <= _2373;
        else
            f_rx_msb <= _284;
    end
    assign _3856 = f_rx_msb ? f_rx_sr : f_rx_sr;
    assign _3851 = f_rx_n[2:0];
    assign _3852 = _699 - _3851;
    always @* begin
        case (_3852)
        0:
            _3906 = _3856;
        1:
            _3906 = _3863;
        2:
            _3906 = _3870;
        3:
            _3906 = _3877;
        4:
            _3906 = _3884;
        5:
            _3906 = _3891;
        6:
            _3906 = _3898;
        default:
            _3906 = _3905;
        endcase
    end
    assign _5255 = _5237[3:0];
    assign _5254 = f_rx_sr[3:0];
    assign _5256 = { _5254,
                     _5255 };
    assign _5252 = _5237[1:0];
    assign _5251 = f_rx_sr[5:0];
    assign _5253 = { _5251,
                     _5252 };
    assign _5249 = _5237[0:0];
    assign _5248 = f_rx_sr[6:0];
    assign _5250 = { _5248,
                     _5249 };
    always @* begin
        case (_5216)
        0:
            _5257 = _5250;
        1:
            _5257 = _5253;
        2:
            _5257 = _5256;
        default:
            _5257 = _5237;
        endcase
    end
    assign _5245 = f_rx_sr[7:4];
    assign _5244 = _5237[3:0];
    assign _5246 = { _5244,
                     _5245 };
    assign _5242 = f_rx_sr[7:2];
    assign _5241 = _5237[1:0];
    assign _5243 = { _5241,
                     _5242 };
    assign _5239 = f_rx_sr[7:1];
    always @* begin
        case (_5216)
        0:
            _5236 = _1127;
        1:
            _5236 = _3570;
        2:
            _5236 = _3571;
        default:
            _5236 = _1123;
        endcase
    end
    assign _5229 = _5227[7:4];
    assign _5230 = { _2625,
                     _5229 };
    assign _5225 = _5223[7:2];
    assign _5226 = { _3509,
                     _5225 };
    assign _5221 = _1283[7:1];
    assign _5222 = { _2373,
                     _5221 };
    assign _5219 = f_w_rx_pin[0:0];
    assign _5223 = _5219 ? _5222 : _1283;
    assign _5218 = f_w_rx_pin[1:1];
    assign _5227 = _5218 ? _5226 : _5223;
    assign _5217 = f_w_rx_pin[2:2];
    assign _5231 = _5217 ? _5230 : _5227;
    assign _5237 = _5231 & _5236;
    assign _5238 = _5237[0:0];
    assign _5240 = { _5238,
                     _5239 };
    always @* begin
        case (_5216)
        0:
            _5247 = _5240;
        1:
            _5247 = _5243;
        2:
            _5247 = _5246;
        default:
            _5247 = _5237;
        endcase
    end
    always @* begin
        case (f_a_rx_op)
        0:
            _5258 = f_rx_sr;
        1:
            _5258 = _5247;
        2:
            _5258 = _5257;
        default:
            _5258 = f_rx_sr;
        endcase
    end
    assign _5259 = f_act_en ? _5258 : f_rx_sr;
    assign _285 = _5259;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_rx_sr <= _466;
        else
            f_rx_sr <= _285;
    end
    assign _3907 = f_partial ? _3906 : f_rx_sr;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_eng_d <= _466;
        else
            f_eng_d <= _3907;
    end
    assign _5199 = f_eng_wait & f_eng_push;
    assign _5288 = _5199 ? f_eng_wait : _2373;
    assign _5193 = ~ f_eng_wait;
    assign _5194 = _5193 & f_eng_push;
    assign _5286 = _5194 ? _2375 : f_eng_wait;
    assign _5275 = _5273[3:0];
    assign _5215 = _287[4:3];
    assign _287 = host_rx_group;
    assign _5212 = _287[2:0];
    assign _5213 = f_w_rx_pin == _5212;
    assign _5216 = _5213 ? _5215 : _3509;
    always @* begin
        case (_5216)
        0:
            _5272 = _2615;
        1:
            _5272 = _3327;
        2:
            _5272 = _3339;
        default:
            _5272 = _3363;
        endcase
    end
    assign _5267 = { gnd,
                     f_rx_n };
    assign _5273 = _5267 + _5272;
    assign _5274 = _3363 < _5273;
    assign _5277 = _5274 ? _2282 : _5275;
    assign _5263 = f_a_rx_op == _2602;
    assign _5265 = _5263 ? _2625 : f_rx_n;
    assign _5261 = f_a_rx_op == _2687;
    assign _5278 = _5261 ? _5277 : _5265;
    assign _5260 = f_a_rx_op == _2686;
    assign _5279 = _5260 ? _5277 : _5278;
    assign _5280 = f_act_en ? _5279 : f_rx_n;
    assign _288 = _5280;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_rx_n <= _2625;
        else
            f_rx_n <= _288;
    end
    assign _2252 = f_rx_n == _2625;
    assign _2253 = ~ _2252;
    assign _2243 = _1730[102:100];
    assign _2242 = _1724[102:100];
    assign _2241 = _1718[102:100];
    assign _2240 = _1279[102:100];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_pin = _2240;
        1:
            f_w_rx_pin = _2241;
        2:
            f_w_rx_pin = _2242;
        default:
            f_w_rx_pin = _2243;
        endcase
    end
    assign _2245 = f_w_rx_pin[0:0];
    assign _2239 = ~ f_entry_now;
    assign f_partial = _2239 & _2245;
    assign _2247 = ~ f_partial;
    assign _2254 = _2247 | _2253;
    assign _2232 = _1730[97:96];
    assign _2231 = _1724[97:96];
    assign _2230 = _1718[97:96];
    assign _2229 = _1279[97:96];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_op = _2229;
        1:
            f_w_rx_op = _2230;
        2:
            f_w_rx_op = _2231;
        default:
            f_w_rx_op = _2232;
        endcase
    end
    assign f_a_rx_op = f_entry_now ? _3509 : f_w_rx_op;
    assign _2237 = f_a_rx_op == _2602;
    assign _2238 = f_act_en & _2237;
    assign _2255 = _2238 & _2254;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_eng_push <= _2373;
        else
            f_eng_push <= _2255;
    end
    assign _2264 = f_eng_wait | f_eng_push;
    assign _2261 = _1134 | _1216;
    assign _2262 = ~ _2261;
    assign _2260 = ~ _1100;
    assign _2263 = _2260 & _2262;
    assign _2265 = _2263 & _2264;
    assign _5289 = _2265 ? _5288 : _5286;
    assign _290 = host_rx_commit;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _5283 <= _2373;
        else
            _5283 <= f_viol_now;
    end
    assign _291 = _5283;
    assign _5284 = _291 & _290;
    assign _292 = _5284;
    assign _5291 = _292 ? _2373 : _5289;
    assign _293 = _5291;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_eng_wait <= _2373;
        else
            f_eng_wait <= _293;
    end
    assign _5292 = f_eng_wait ? _5197 : f_eng_d;
    assign _5294 = _1220 ? _5293 : _5292;
    assign _5295 = _1100 ? g_byte_0 : _5294;
    assign _294 = _5295;
    assign _295 = _294;
    assign _3915 = { gnd,
                     _295 };
    assign _297 = host_tx_data;
    assign _299 = host_tx_mark;
    assign _3914 = { _299,
                     _297 };
    assign _3916 = _355 ? _3915 : _3914;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3930 <= _4112;
        else
            if (_3929)
                _3930 <= _3916;
    end
    assign _5301 = _3913 + _2615;
    assign _5298 = ~ f_tx_empty;
    assign _2366 = ~ _350;
    assign _2367 = _336 & _2366;
    assign _2368 = ~ _2367;
    assign _2369 = _2365 & _2368;
    assign _2350 = ~ _407;
    assign _2351 = _409 & _2350;
    assign _2352 = ~ _2351;
    assign _2353 = _2349 & _2352;
    assign _2370 = _2353 | _2369;
    assign _2335 = f_a_tx_op == _2687;
    assign _2330 = _1358[28:27];
    assign _2328 = _1730[95:94];
    assign _2327 = _1724[95:94];
    assign _2326 = _1718[95:94];
    assign _2325 = _1279[95:94];
    always @* begin
        case (f_winner)
        0:
            _2329 = _2325;
        1:
            _2329 = _2326;
        2:
            _2329 = _2327;
        default:
            _2329 = _2328;
        endcase
    end
    assign f_a_tx_op = f_entry_now ? _2330 : _2329;
    assign _2333 = f_a_tx_op == _2686;
    assign _2336 = _2333 | _2335;
    assign _5296 = f_act_en & _2336;
    assign _5297 = _5296 | _2370;
    assign _300 = _5297;
    assign _5299 = _300 & _5298;
    assign _5302 = _5299 ? _5301 : _3913;
    assign _301 = _5302;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _3913 <= _2613;
        else
            _3913 <= _301;
    end
    always @* begin
        case (_3913)
        0:
            _4117 = _3930;
        1:
            _4117 = _3936;
        2:
            _4117 = _3942;
        3:
            _4117 = _3948;
        4:
            _4117 = _3954;
        5:
            _4117 = _3960;
        6:
            _4117 = _3966;
        7:
            _4117 = _3972;
        8:
            _4117 = _3978;
        9:
            _4117 = _3984;
        10:
            _4117 = _3990;
        11:
            _4117 = _3996;
        12:
            _4117 = _4002;
        13:
            _4117 = _4008;
        14:
            _4117 = _4014;
        15:
            _4117 = _4020;
        16:
            _4117 = _4026;
        17:
            _4117 = _4032;
        18:
            _4117 = _4038;
        19:
            _4117 = _4044;
        20:
            _4117 = _4050;
        21:
            _4117 = _4056;
        22:
            _4117 = _4062;
        23:
            _4117 = _4068;
        24:
            _4117 = _4074;
        25:
            _4117 = _4080;
        26:
            _4117 = _4086;
        27:
            _4117 = _4092;
        28:
            _4117 = _4098;
        29:
            _4117 = _4104;
        30:
            _4117 = _4110;
        default:
            _4117 = _4116;
        endcase
    end
    assign _4118 = _4117[7:0];
    assign _4957 = ~ _350;
    assign _4958 = _336 & _4957;
    assign _4959 = _4958 ? _280 : _4118;
    assign _302 = _4752;
    assign _2362 = ~ _302;
    assign _2360 = ~ _350;
    assign _2361 = _336 & _2360;
    assign _2363 = _2361 ? _2362 : f_tx_empty;
    assign _4961 = _2363 ? _1123 : _4959;
    assign _5309 = g_byte[7:1];
    assign _5310 = { _981,
                     _5309 };
    assign _5307 = g_byte[6:0];
    assign _5308 = { _5307,
                     _981 };
    assign _5311 = _305 ? _5310 : _5308;
    assign _5312 = _1159 ? _5311 : _5306;
    assign _5313 = _1150 ? _5312 : _5306;
    assign _5314 = _1135 ? _5313 : _5306;
    assign _5315 = _990 ? _5306 : _5314;
    assign _5303 = g_data_left ? _4962 : g_byte;
    assign _5304 = _963 ? g_byte : _5303;
    assign _5305 = _1195 ? _5304 : g_byte;
    assign _5306 = _1187 ? _5305 : g_byte;
    assign _5316 = _933 ? _5315 : _5306;
    assign _303 = _5316;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            g_byte <= _466;
        else
            g_byte <= _303;
    end
    assign _4962 = _2358 ? _4961 : g_byte;
    assign _4963 = _4962[0:0];
    assign _4971 = { _4963,
                     _4964,
                     _4965,
                     _4966,
                     _4967,
                     _4968,
                     _4969,
                     _4970 };
    assign _305 = host_lane1_lsb_first;
    assign _4972 = _305 ? _4962 : _4971;
    assign _4973 = _4972[0:0];
    assign _5324 = g_bitpos + _740;
    assign _5325 = _1159 ? _5324 : _5322;
    assign _5326 = _1150 ? _5325 : _5322;
    assign _5327 = _1135 ? _5326 : _5322;
    assign _5328 = _990 ? _5322 : _5327;
    assign _5318 = g_bitpos + _740;
    assign _5319 = g_data_left ? _5318 : g_bitpos;
    assign _5320 = _963 ? g_bitpos : _5319;
    assign _5321 = _1195 ? _5320 : g_bitpos;
    assign _5322 = _1187 ? _5321 : g_bitpos;
    assign _5329 = _933 ? _5328 : _5322;
    assign _5331 = _751 ? _699 : _5329;
    assign _306 = _5331;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            g_bitpos <= _699;
        else
            g_bitpos <= _306;
    end
    always @* begin
        case (g_bitpos)
        0:
            _4981 = _4973;
        1:
            _4981 = _4974;
        2:
            _4981 = _4975;
        3:
            _4981 = _4976;
        4:
            _4981 = _4977;
        5:
            _4981 = _4978;
        6:
            _4981 = _4979;
        default:
            _4981 = _4980;
        endcase
    end
    assign _308 = host_lane1_crc_inv;
    assign _310 = host_lane1_init;
    assign _5384 = g_crc[30:0];
    assign _5386 = { _5384,
                     _2373 };
    assign _5377 = g_crc[31:31];
    assign _5378 = _981 ^ _5377;
    assign _5380 = _5378 ? _319 : _2730;
    assign _5374 = g_crc[30:0];
    assign _5376 = { _5374,
                     _2373 };
    assign _5381 = _5376 ^ _5380;
    assign _312 = host_lane1_len_pos;
    assign _5370 = g_cnt[5:0];
    assign _5371 = _5370 < _312;
    assign _5372 = ~ _5371;
    assign _5365 = g_cnt[15:6];
    assign _5367 = _5365 == _2654;
    assign _5368 = ~ _5367;
    assign _314 = host_lane1_crc_resid;
    assign _5364 = ~ _314;
    assign _5369 = _5364 | _5368;
    assign _5373 = _5369 | _5372;
    assign _5382 = _5373 ? _5381 : _5363;
    assign _5383 = _1150 ? _5382 : _5363;
    assign _316 = host_lane1_crc_width;
    assign _5341 = g_left - _4380;
    assign _5342 = _4357 ? _5341 : _5339;
    assign _5343 = _1135 ? _5342 : _5339;
    assign _5344 = _990 ? _5339 : _5343;
    assign _5335 = g_left - _4380;
    assign _5336 = g_data_left ? g_left : _5335;
    assign _5337 = _963 ? g_left : _5336;
    assign _5338 = _1195 ? _5337 : g_left;
    assign _5339 = _1187 ? _5338 : g_left;
    assign _5345 = _933 ? _5344 : _5339;
    assign _5346 = _5333 ? _316 : _5345;
    assign _5348 = _751 ? _4528 : _5346;
    assign _317 = _5348;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            g_left <= _4528;
        else
            g_left <= _317;
    end
    assign _1193 = g_left == _4528;
    assign _1194 = ~ _1193;
    assign _4355 = ~ g_data_left;
    assign _4354 = _933 & _1135;
    assign _4356 = _4354 & _4355;
    assign _4357 = _4356 & _1194;
    assign _5387 = _4357 ? _5386 : _5383;
    assign _1135 = ~ _963;
    assign _5388 = _1135 ? _5387 : _5363;
    assign _5389 = _990 ? _5363 : _5388;
    assign _319 = host_lane1_poly;
    assign _5355 = g_crc[31:31];
    assign _5356 = _4983 ^ _5355;
    assign _5358 = _5356 ? _319 : _2730;
    assign _5352 = g_crc[30:0];
    assign _5354 = { _5352,
                     _2373 };
    assign _5359 = _5354 ^ _5358;
    assign _5349 = g_crc[30:0];
    assign _5351 = { _5349,
                     _2373 };
    assign _5360 = g_data_left ? _5359 : _5351;
    assign _5361 = _963 ? g_crc : _5360;
    assign _5362 = _1195 ? _5361 : g_crc;
    assign _5363 = _1187 ? _5362 : g_crc;
    assign _5390 = _933 ? _5389 : _5363;
    assign _5391 = _751 ? _310 : _5390;
    assign _5393 = _749 ? _2730 : _5391;
    assign _320 = _5393;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            g_crc <= _2730;
        else
            g_crc <= _320;
    end
    assign _4361 = g_crc[31:31];
    assign _4362 = _4361 ^ _308;
    assign _4982 = g_data_left ? _4981 : _4362;
    assign _4983 = _963 ? _987 : _4982;
    assign _5394 = _1195 ? _4983 : g_last;
    assign _5395 = _1187 ? _5394 : g_last;
    assign _5397 = _933 ? _5396 : _5395;
    assign _5399 = _751 ? _2375 : _5397;
    assign _321 = _5399;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            g_last <= vdd;
        else
            g_last <= _321;
    end
    assign _986 = ~ g_last;
    assign _983 = _328 == _2686;
    assign _987 = _983 ? _986 : gnd;
    assign _5401 = _344 == _2686;
    assign _5402 = _5401 ? _769 : g_prev;
    assign _5403 = _933 ? _5402 : g_prev;
    assign _5405 = _751 ? _2375 : _5403;
    assign _322 = _5405;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            g_prev <= vdd;
        else
            g_prev <= _322;
    end
    assign _980 = _769 == g_prev;
    assign _5406 = _862 ? _769 : _976;
    assign _5407 = _933 ? _976 : _5406;
    assign _323 = _5407;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _976 <= _2373;
        else
            _976 <= _323;
    end
    assign _972 = ~ _862;
    assign _5409 = _862 ? _2375 : _970;
    assign _5411 = _933 ? _2373 : _5409;
    assign _5413 = _751 ? _2373 : _5411;
    assign _324 = _5413;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _970 <= _2373;
        else
            _970 <= _324;
    end
    assign _966 = ~ _346;
    assign _967 = _780 & _966;
    assign _971 = _967 & _970;
    assign _973 = _971 & _972;
    assign _977 = _973 ? _976 : _769;
    assign _965 = _344 == _2686;
    assign _981 = _965 ? _980 : _977;
    assign _988 = _981 == _987;
    assign _989 = ~ _988;
    assign _990 = _963 & _989;
    assign _5424 = _990 ? _5419 : _5423;
    assign _5415 = g_cnt + _6038;
    assign _5416 = g_data_left ? _5415 : g_cnt;
    assign _5417 = _963 ? g_cnt : _5416;
    assign _5418 = _1195 ? _5417 : g_cnt;
    assign _5419 = _1187 ? _5418 : g_cnt;
    assign _5425 = _933 ? _5424 : _5419;
    assign _5427 = _751 ? _2203 : _5425;
    assign _325 = _5427;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            g_cnt <= _2203;
        else
            g_cnt <= _325;
    end
    assign g_data_left = g_cnt < _1148;
    assign _1188 = _963 | g_data_left;
    assign _1195 = _1188 | _1194;
    assign _5444 = _1195 ? _5443 : g_run;
    assign _5445 = _1187 ? _5444 : g_run;
    assign _5463 = _933 ? _5462 : _5445;
    assign _5465 = _751 ? _699 : _5463;
    assign _326 = _5465;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            g_run <= _699;
        else
            g_run <= _326;
    end
    assign _962 = g_run == _247;
    assign _328 = host_lane1_stuff;
    assign _957 = _328 == _3509;
    assign _958 = ~ _957;
    assign _963 = _958 & _962;
    assign _2354 = ~ _963;
    assign _2355 = _2354 & g_data_left;
    assign _2358 = _2355 & _2357;
    assign _929 = ~ _923;
    assign _930 = _926 & _929;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _926 <= _2373;
        else
            _926 <= _923;
    end
    assign _927 = ~ _926;
    assign _919 = _502[7:7];
    assign _918 = _502[6:6];
    assign _917 = _502[5:5];
    assign _916 = _502[4:4];
    assign _915 = _502[3:3];
    assign _914 = _502[2:2];
    assign _913 = _502[1:1];
    assign _912 = _502[0:0];
    assign _330 = host_lane1_clk_pin;
    always @* begin
        case (_330)
        0:
            _920 = _912;
        1:
            _920 = _913;
        2:
            _920 = _914;
        3:
            _920 = _915;
        4:
            _920 = _916;
        5:
            _920 = _917;
        6:
            _920 = _918;
        default:
            _920 = _919;
        endcase
    end
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _923 <= _2373;
        else
            _923 <= _920;
    end
    assign _928 = _923 & _927;
    assign _332 = host_lane1_clk_edge;
    assign _931 = _332 ? _930 : _928;
    assign _1183 = g_ph == _2203;
    assign _887 = _862 & _886;
    assign _888 = _887 & g_hoff;
    assign _1180 = ~ _888;
    assign _1179 = ~ _882;
    assign _1181 = _1179 & _1180;
    assign _1184 = _1181 & _1183;
    assign _1185 = _783 ? vdd : _1184;
    assign _1186 = _346 ? _931 : _1185;
    assign _1177 = ~ _350;
    assign _1176 = _756 | _1175;
    assign _1178 = _1176 & _1177;
    assign _1187 = _1178 & _1186;
    assign _2359 = _1187 & _2358;
    assign _2365 = _2359 & _2364;
    assign _5466 = ~ _350;
    assign _5467 = _336 & _5466;
    assign _5468 = _5467 & _2365;
    assign _5472 = _5468 ? _2373 : _5470;
    assign _5124 = _404 == _2437;
    assign _5474 = _5124 ? _2373 : _5472;
    assign _5137 = _404 == _702;
    assign _5135 = _404 == _2436;
    assign _5138 = _5135 | _5137;
    assign _5139 = _5138 | _433;
    assign _5476 = _5139 ? _2373 : _5474;
    assign _333 = _5476;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _4752 <= _2373;
        else
            _4752 <= _333;
    end
    assign _5478 = _4752 | _5477;
    assign _334 = _5478;
    assign _1172 = ~ _350;
    assign _336 = host_pkt1_en;
    assign _1173 = _336 & _1172;
    assign _1174 = _778 & _1173;
    assign _1175 = _1174 & _334;
    assign _5011 = _778 & _776;
    assign _5010 = _756 | _786;
    assign _5012 = _5010 | _5011;
    assign _5013 = _5012 | _1175;
    assign _5015 = _5013 & _5014;
    assign _5489 = _5015 ? _5488 : g_ph;
    assign _5491 = _751 ? _2203 : _5489;
    assign _337 = _5491;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            g_ph <= _2203;
        else
            g_ph <= _337;
    end
    assign _883 = g_ph < _868;
    assign _813 = _553[7:7];
    assign _812 = _553[6:6];
    assign _811 = _553[5:5];
    assign _810 = _553[4:4];
    assign _809 = _553[3:3];
    assign _808 = _553[2:2];
    assign _807 = _553[1:1];
    assign _806 = _553[0:0];
    always @* begin
        case (_342)
        0:
            _814 = _806;
        1:
            _814 = _807;
        2:
            _814 = _808;
        3:
            _814 = _809;
        4:
            _814 = _810;
        5:
            _814 = _811;
        6:
            _814 = _812;
        default:
            _814 = _813;
        endcase
    end
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _817 <= _2373;
        else
            _817 <= _814;
    end
    assign _818 = _817 == _769;
    assign _837 = ~ g_hoff;
    assign _838 = _837 & _818;
    assign _886 = _838 ? _885 : _883;
    assign _877 = _842[17:0];
    assign _875 = _842[18:18];
    assign _876 = ~ _875;
    assign _878 = { _876,
                    _877 };
    assign _873 = _870[17:0];
    assign _864 = _340[15:1];
    assign _865 = { _2373,
                    _864 };
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _868 <= _2203;
        else
            _868 <= _865;
    end
    assign _870 = { gnd,
                    _868,
                    _2686 };
    assign _871 = _870[18:18];
    assign _872 = ~ _871;
    assign _874 = { _872,
                    _873 };
    assign _879 = _874 < _878;
    assign _5492 = _879 | _886;
    assign _5493 = _862 & _5492;
    assign _5498 = _5493 ? _5497 : _5496;
    assign _5500 = _751 ? _2373 : _5498;
    assign _338 = _5500;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            g_hoff <= _2373;
        else
            g_hoff <= _338;
    end
    assign _820 = g_hoff & _819;
    assign _836 = _820 ? _835 : _834;
    assign _842 = { _836,
                    _841,
                    vdd };
    assign _843 = _842[18:18];
    assign _844 = ~ _843;
    assign _846 = { _844,
                    _845 };
    assign _801 = _798[17:0];
    assign _794 = { _699,
                    _340 };
    assign _340 = host_lane1_div_int;
    assign _790 = _340[15:1];
    assign _792 = { _3509,
                    _790,
                    _3509 };
    assign _795 = _792 - _794;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _798 <= _603;
        else
            _798 <= _795;
    end
    assign _799 = _798[18:18];
    assign _800 = ~ _799;
    assign _802 = { _800,
                    _801 };
    assign _847 = _802 < _846;
    assign _861 = _847 & _860;
    assign _786 = g_mode == _2602;
    assign _787 = _756 | _786;
    assign _784 = _776 & _780;
    assign _788 = _784 & _787;
    assign _862 = _788 & _861;
    assign _880 = _862 & _879;
    assign _882 = _880 & _881;
    assign _908 = _882 ? _907 : _906;
    assign _780 = _344 == _2687;
    assign _781 = ~ _780;
    assign _778 = g_mode == _2686;
    assign _782 = _778 | _781;
    assign _775 = ~ _346;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _772 <= _2373;
        else
            _772 <= _769;
    end
    assign _765 = _502[7:7];
    assign _764 = _502[6:6];
    assign _763 = _502[5:5];
    assign _762 = _502[4:4];
    assign _761 = _502[3:3];
    assign _760 = _502[2:2];
    assign _759 = _502[1:1];
    assign _758 = _502[0:0];
    assign _342 = host_lane1_data_pin;
    always @* begin
        case (_342)
        0:
            _766 = _758;
        1:
            _766 = _759;
        2:
            _766 = _760;
        3:
            _766 = _761;
        4:
            _766 = _762;
        5:
            _766 = _763;
        6:
            _766 = _764;
        default:
            _766 = _765;
        endcase
    end
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _769 <= _2373;
        else
            _769 <= _766;
    end
    assign _773 = _769 ^ _772;
    assign _774 = _350 & _773;
    assign _776 = _774 & _775;
    assign _783 = _776 & _782;
    assign _911 = _783 ? _910 : _908;
    assign _932 = _346 ? _931 : _911;
    assign _344 = host_lane1_code;
    assign _940 = _344 == _2687;
    assign _941 = ~ _940;
    assign _346 = host_lane1_clk_pin_en;
    assign _937 = ~ _346;
    assign _348 = host_lane1_readback;
    assign _350 = host_lane1_dir;
    assign _934 = ~ _350;
    assign _935 = _756 & _934;
    assign _936 = _935 & _348;
    assign _938 = _936 & _937;
    assign _942 = _938 & _941;
    assign _943 = _942 & _932;
    assign _948 = _943 & _947;
    assign _5510 = _948 ? _3509 : _5508;
    assign _5562 = _933 ? _5561 : _5510;
    assign _1170 = _404 == _2436;
    assign _5564 = _1170 ? _3509 : _5562;
    assign _5333 = _404 == _2435;
    assign _5571 = _5333 ? _5570 : _5564;
    assign _751 = _404 == _2437;
    assign _5578 = _751 ? _5577 : _5571;
    assign _748 = _404 == _702;
    assign _749 = _748 | _433;
    assign _5580 = _749 ? _3509 : _5578;
    assign _351 = _5580;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            g_mode <= _3509;
        else
            g_mode <= _351;
    end
    assign _756 = g_mode == _2687;
    assign _757 = _756 & _350;
    assign _933 = _757 & _932;
    assign _1136 = _933 & _1135;
    assign _1150 = _1136 & g_data_left;
    assign _1159 = _1150 & _1158;
    assign g_rx_push = _1159 & _1164;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            g_push_r <= _2373;
        else
            g_push_r <= g_rx_push;
    end
    assign _1213 = g_push_r | _1212;
    assign _1216 = _1213 & _1215;
    assign _5184 = ~ _1134;
    assign _5185 = _5184 & _1216;
    assign _5582 = _5185 ? _2375 : _1134;
    assign _5585 = _1220 ? _5584 : _5582;
    assign _352 = _5585;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1134 <= _2373;
        else
            _1134 <= _352;
    end
    assign _1219 = _1134 | _1216;
    assign _1218 = ~ _1100;
    assign _1220 = _1218 & _1219;
    assign _1098 = _409 & _407;
    assign _1099 = ~ _1098;
    assign _1092 = ~ g_rx_push_0;
    assign _1086 = g_bitpos_0 + _740;
    assign _1081 = ~ _712;
    assign g_tx_bit_0 = _1071 & _1079;
    assign _1082 = g_tx_bit_0 & _1081;
    assign _1083 = _1082 & g_data_left_0;
    assign _1084 = _1043 | _1083;
    assign _1087 = _1084 ? _1086 : g_bitpos_0;
    assign _1089 = _1087 == _699;
    assign _1090 = ~ _1089;
    assign _1055 = _1054 & _407;
    assign _1091 = _1055 & _1090;
    assign _1093 = _1091 & _1092;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1096 <= _2373;
        else
            _1096 <= _1093;
    end
    assign _1048 = g_bitpos_0 == _2435;
    assign g_rx_push_0 = _1043 & _1048;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            g_push_r_0 <= _2373;
        else
            g_push_r_0 <= g_rx_push_0;
    end
    assign _1097 = g_push_r_0 | _1096;
    assign _1100 = _1097 & _1099;
    assign _4522 = _1100 | _1220;
    assign _354 = host_rx_to_tx;
    assign _4523 = _354 & _4522;
    assign _355 = _4523;
    assign _3921 = _355 | _3920;
    assign _3923 = _3921 & _3922;
    assign _5586 = _3923 ^ _5299;
    assign _5592 = _5586 ? _5591 : _356;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _5595 <= _4528;
        else
            _5595 <= _5592;
    end
    assign _356 = _5595;
    assign f_tx_empty = _356 == _4528;
    assign _2344 = ~ _407;
    assign _2345 = _409 & _2344;
    assign _2347 = _2345 ? _2346 : f_tx_empty;
    assign _4793 = _2347 ? _1123 : _4791;
    assign _5602 = g_byte_0[7:1];
    assign _5603 = { _730,
                     _5602 };
    assign _5600 = g_byte_0[6:0];
    assign _5601 = { _5600,
                     _730 };
    assign _5604 = _359 ? _5603 : _5601;
    assign _5605 = _1043 ? _5604 : _5599;
    assign _5606 = _1034 ? _5605 : _5599;
    assign _5607 = _1019 ? _5606 : _5599;
    assign _5608 = _739 ? _5599 : _5607;
    assign _5596 = g_data_left_0 ? _4794 : g_byte_0;
    assign _5597 = _712 ? g_byte_0 : _5596;
    assign _5598 = _1079 ? _5597 : g_byte_0;
    assign _5599 = _1071 ? _5598 : g_byte_0;
    assign _5609 = _682 ? _5608 : _5599;
    assign _357 = _5609;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            g_byte_0 <= _466;
        else
            g_byte_0 <= _357;
    end
    assign _4794 = _2342 ? _4793 : g_byte_0;
    assign _4795 = _4794[0:0];
    assign _4803 = { _4795,
                     _4796,
                     _4797,
                     _4798,
                     _4799,
                     _4800,
                     _4801,
                     _4802 };
    assign _359 = host_lane0_lsb_first;
    assign _4804 = _359 ? _4794 : _4803;
    assign _4805 = _4804[0:0];
    assign _5617 = g_bitpos_0 + _740;
    assign _361 = host_lane0_skip;
    assign _1039 = g_cnt_0[5:0];
    assign _1040 = _1039 < _361;
    assign _1041 = ~ _1040;
    assign _1035 = g_cnt_0[15:6];
    assign _1037 = _1035 == _2654;
    assign _1038 = ~ _1037;
    assign _1042 = _1038 | _1041;
    assign _1043 = _1034 & _1042;
    assign _5618 = _1043 ? _5617 : _5615;
    assign _5619 = _1034 ? _5618 : _5615;
    assign _5620 = _1019 ? _5619 : _5615;
    assign _5621 = _739 ? _5615 : _5620;
    assign _5611 = g_bitpos_0 + _740;
    assign _5612 = g_data_left_0 ? _5611 : g_bitpos_0;
    assign _5613 = _712 ? g_bitpos_0 : _5612;
    assign _5614 = _1079 ? _5613 : g_bitpos_0;
    assign _5615 = _1071 ? _5614 : g_bitpos_0;
    assign _5622 = _682 ? _5621 : _5615;
    assign _5624 = _493 ? _699 : _5622;
    assign _362 = _5624;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            g_bitpos_0 <= _699;
        else
            g_bitpos_0 <= _362;
    end
    always @* begin
        case (g_bitpos_0)
        0:
            _4813 = _4805;
        1:
            _4813 = _4806;
        2:
            _4813 = _4807;
        3:
            _4813 = _4808;
        4:
            _4813 = _4809;
        5:
            _4813 = _4810;
        6:
            _4813 = _4811;
        default:
            _4813 = _4812;
        endcase
    end
    assign _364 = host_lane0_crc_inv;
    assign _366 = host_lane0_init;
    assign _5677 = g_crc_0[30:0];
    assign _5679 = { _5677,
                     _2373 };
    assign _5670 = g_crc_0[31:31];
    assign _5671 = _730 ^ _5670;
    assign _5673 = _5671 ? _375 : _2730;
    assign _5667 = g_crc_0[30:0];
    assign _5669 = { _5667,
                     _2373 };
    assign _5674 = _5669 ^ _5673;
    assign _368 = host_lane0_len_pos;
    assign _5663 = g_cnt_0[5:0];
    assign _5664 = _5663 < _368;
    assign _5665 = ~ _5664;
    assign _5658 = g_cnt_0[15:6];
    assign _5660 = _5658 == _2654;
    assign _5661 = ~ _5660;
    assign _370 = host_lane0_crc_resid;
    assign _5657 = ~ _370;
    assign _5662 = _5657 | _5661;
    assign _5666 = _5662 | _5665;
    assign _5675 = _5666 ? _5674 : _5656;
    assign _1020 = _682 & _1019;
    assign _1034 = _1020 & g_data_left_0;
    assign _5676 = _1034 ? _5675 : _5656;
    assign _372 = host_lane0_crc_width;
    assign _5634 = g_left_0 - _4380;
    assign _5635 = _4433 ? _5634 : _5632;
    assign _5636 = _1019 ? _5635 : _5632;
    assign _5637 = _739 ? _5632 : _5636;
    assign _5628 = g_left_0 - _4380;
    assign _5629 = g_data_left_0 ? g_left_0 : _5628;
    assign _5630 = _712 ? g_left_0 : _5629;
    assign _5631 = _1079 ? _5630 : g_left_0;
    assign _5632 = _1071 ? _5631 : g_left_0;
    assign _5638 = _682 ? _5637 : _5632;
    assign _5639 = _5626 ? _372 : _5638;
    assign _5641 = _493 ? _4528 : _5639;
    assign _373 = _5641;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            g_left_0 <= _4528;
        else
            g_left_0 <= _373;
    end
    assign _1077 = g_left_0 == _4528;
    assign _1078 = ~ _1077;
    assign _4431 = ~ g_data_left_0;
    assign _4430 = _682 & _1019;
    assign _4432 = _4430 & _4431;
    assign _4433 = _4432 & _1078;
    assign _5680 = _4433 ? _5679 : _5676;
    assign _1019 = ~ _712;
    assign _5681 = _1019 ? _5680 : _5656;
    assign _5682 = _739 ? _5656 : _5681;
    assign _375 = host_lane0_poly;
    assign _5648 = g_crc_0[31:31];
    assign _5649 = _4815 ^ _5648;
    assign _5651 = _5649 ? _375 : _2730;
    assign _5645 = g_crc_0[30:0];
    assign _5647 = { _5645,
                     _2373 };
    assign _5652 = _5647 ^ _5651;
    assign _5642 = g_crc_0[30:0];
    assign _5644 = { _5642,
                     _2373 };
    assign _5653 = g_data_left_0 ? _5652 : _5644;
    assign _5654 = _712 ? g_crc_0 : _5653;
    assign _5655 = _1079 ? _5654 : g_crc_0;
    assign _5656 = _1071 ? _5655 : g_crc_0;
    assign _5683 = _682 ? _5682 : _5656;
    assign _5684 = _493 ? _366 : _5683;
    assign _5686 = _491 ? _2730 : _5684;
    assign _376 = _5686;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            g_crc_0 <= _2730;
        else
            g_crc_0 <= _376;
    end
    assign _4437 = g_crc_0[31:31];
    assign _4438 = _4437 ^ _364;
    assign _4814 = g_data_left_0 ? _4813 : _4438;
    assign _4815 = _712 ? _736 : _4814;
    assign _5687 = _1079 ? _4815 : g_last_0;
    assign _5688 = _1071 ? _5687 : g_last_0;
    assign _5690 = _682 ? _5689 : _5688;
    assign _5692 = _493 ? _2375 : _5690;
    assign _377 = _5692;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            g_last_0 <= vdd;
        else
            g_last_0 <= _377;
    end
    assign _735 = ~ g_last_0;
    assign _732 = _384 == _2686;
    assign _736 = _732 ? _735 : gnd;
    assign _5694 = _398 == _2686;
    assign _5695 = _5694 ? _514 : g_prev_0;
    assign _5696 = _682 ? _5695 : g_prev_0;
    assign _5698 = _493 ? _2375 : _5696;
    assign _378 = _5698;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _378;
    end
    assign _729 = _514 == g_prev_0;
    assign _5699 = _611 ? _514 : _725;
    assign _5700 = _682 ? _725 : _5699;
    assign _379 = _5700;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _725 <= _2373;
        else
            _725 <= _379;
    end
    assign _721 = ~ _611;
    assign _5702 = _611 ? _2375 : _719;
    assign _5704 = _682 ? _2373 : _5702;
    assign _5706 = _493 ? _2373 : _5704;
    assign _380 = _5706;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _719 <= _2373;
        else
            _719 <= _380;
    end
    assign _715 = ~ _402;
    assign _716 = _525 & _715;
    assign _720 = _716 & _719;
    assign _722 = _720 & _721;
    assign _726 = _722 ? _725 : _514;
    assign _714 = _398 == _2686;
    assign _730 = _714 ? _729 : _726;
    assign _737 = _730 == _736;
    assign _738 = ~ _737;
    assign _739 = _712 & _738;
    assign _5717 = _739 ? _5712 : _5716;
    assign _5708 = g_cnt_0 + _6038;
    assign _5709 = g_data_left_0 ? _5708 : g_cnt_0;
    assign _5710 = _712 ? g_cnt_0 : _5709;
    assign _5711 = _1079 ? _5710 : g_cnt_0;
    assign _5712 = _1071 ? _5711 : g_cnt_0;
    assign _5718 = _682 ? _5717 : _5712;
    assign _5720 = _493 ? _2203 : _5718;
    assign _381 = _5720;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            g_cnt_0 <= _2203;
        else
            g_cnt_0 <= _381;
    end
    assign g_data_left_0 = g_cnt_0 < _1032;
    assign _1072 = _712 | g_data_left_0;
    assign _1079 = _1072 | _1078;
    assign _5737 = _1079 ? _5736 : g_run_0;
    assign _5738 = _1071 ? _5737 : g_run_0;
    assign _5756 = _682 ? _5755 : _5738;
    assign _5758 = _493 ? _699 : _5756;
    assign _382 = _5758;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            g_run_0 <= _699;
        else
            g_run_0 <= _382;
    end
    assign _711 = g_run_0 == _223;
    assign _384 = host_lane0_stuff;
    assign _706 = _384 == _3509;
    assign _707 = ~ _706;
    assign _712 = _707 & _711;
    assign _2338 = ~ _712;
    assign _2339 = _2338 & g_data_left_0;
    assign _2342 = _2339 & _2341;
    assign _678 = ~ _672;
    assign _679 = _675 & _678;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _675 <= _2373;
        else
            _675 <= _672;
    end
    assign _676 = ~ _675;
    assign _668 = _502[7:7];
    assign _667 = _502[6:6];
    assign _666 = _502[5:5];
    assign _665 = _502[4:4];
    assign _664 = _502[3:3];
    assign _663 = _502[2:2];
    assign _662 = _502[1:1];
    assign _661 = _502[0:0];
    assign _386 = host_lane0_clk_pin;
    always @* begin
        case (_386)
        0:
            _669 = _661;
        1:
            _669 = _662;
        2:
            _669 = _663;
        3:
            _669 = _664;
        4:
            _669 = _665;
        5:
            _669 = _666;
        6:
            _669 = _667;
        default:
            _669 = _668;
        endcase
    end
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _672 <= _2373;
        else
            _672 <= _669;
    end
    assign _677 = _672 & _676;
    assign _388 = host_lane0_clk_edge;
    assign _680 = _388 ? _679 : _677;
    assign _1067 = g_ph_0 == _2203;
    assign _636 = _611 & _635;
    assign _637 = _636 & g_hoff_0;
    assign _1064 = ~ _637;
    assign _1063 = ~ _631;
    assign _1065 = _1063 & _1064;
    assign _1068 = _1065 & _1067;
    assign _1069 = _528 ? vdd : _1068;
    assign _1070 = _402 ? _680 : _1069;
    assign _1061 = ~ _407;
    assign _1060 = _498 | _1059;
    assign _1062 = _1060 & _1061;
    assign _1071 = _1062 & _1070;
    assign _2343 = _1071 & _2342;
    assign _2349 = _2343 & _2348;
    assign _5759 = ~ _407;
    assign _5760 = _409 & _5759;
    assign _5761 = _5760 & _2349;
    assign _5765 = _5761 ? _2373 : _5763;
    assign _5767 = _4942 ? _2373 : _5765;
    assign _5769 = _4940 ? _2373 : _5767;
    assign _389 = _5769;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _4729 <= _2373;
        else
            _4729 <= _389;
    end
    assign _5771 = _4729 | _5770;
    assign _390 = _5771;
    assign _1056 = ~ _407;
    assign _1057 = _409 & _1056;
    assign _1058 = _523 & _1057;
    assign _1059 = _1058 & _390;
    assign _4843 = _523 & _521;
    assign _4842 = _498 | _531;
    assign _4844 = _4842 | _4843;
    assign _4845 = _4844 | _1059;
    assign _4847 = _4845 & _4846;
    assign _5782 = _4847 ? _5781 : g_ph_0;
    assign _5784 = _493 ? _2203 : _5782;
    assign _391 = _5784;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            g_ph_0 <= _2203;
        else
            g_ph_0 <= _391;
    end
    assign _632 = g_ph_0 < _617;
    assign _561 = _553[7:7];
    assign _560 = _553[6:6];
    assign _559 = _553[5:5];
    assign _558 = _553[4:4];
    assign _557 = _553[3:3];
    assign _556 = _553[2:2];
    assign _555 = _553[1:1];
    assign _393 = pins_hn;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _553 <= _466;
        else
            _553 <= _393;
    end
    assign _554 = _553[0:0];
    always @* begin
        case (_400)
        0:
            _562 = _554;
        1:
            _562 = _555;
        2:
            _562 = _556;
        3:
            _562 = _557;
        4:
            _562 = _558;
        5:
            _562 = _559;
        6:
            _562 = _560;
        default:
            _562 = _561;
        endcase
    end
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _565 <= _2373;
        else
            _565 <= _562;
    end
    assign _566 = _565 == _514;
    assign _586 = ~ g_hoff_0;
    assign _587 = _586 & _566;
    assign _635 = _587 ? _634 : _632;
    assign _626 = _591[17:0];
    assign _624 = _591[18:18];
    assign _625 = ~ _624;
    assign _627 = { _625,
                    _626 };
    assign _622 = _619[17:0];
    assign _613 = _396[15:1];
    assign _614 = { _2373,
                    _613 };
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _617 <= _2203;
        else
            _617 <= _614;
    end
    assign gnd = 1'b0;
    assign _619 = { gnd,
                    _617,
                    _2686 };
    assign _620 = _619[18:18];
    assign _621 = ~ _620;
    assign _623 = { _621,
                    _622 };
    assign _628 = _623 < _627;
    assign _5785 = _628 | _635;
    assign _5786 = _611 & _5785;
    assign _5791 = _5786 ? _5790 : _5789;
    assign _5793 = _493 ? _2373 : _5791;
    assign _394 = _5793;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            g_hoff_0 <= _2373;
        else
            g_hoff_0 <= _394;
    end
    assign _568 = g_hoff_0 & _567;
    assign _585 = _568 ? _584 : _583;
    assign _591 = { _585,
                    _590,
                    vdd };
    assign _592 = _591[18:18];
    assign _593 = ~ _592;
    assign _595 = { _593,
                    _594 };
    assign _546 = _543[17:0];
    assign _539 = { _699,
                    _396 };
    assign _396 = host_lane0_div_int;
    assign _535 = _396[15:1];
    assign _537 = { _3509,
                    _535,
                    _3509 };
    assign _540 = _537 - _539;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _543 <= _603;
        else
            _543 <= _540;
    end
    assign _544 = _543[18:18];
    assign _545 = ~ _544;
    assign _547 = { _545,
                    _546 };
    assign _596 = _547 < _595;
    assign _610 = _596 & _609;
    assign _531 = g_mode_0 == _2602;
    assign _532 = _498 | _531;
    assign _529 = _521 & _525;
    assign _533 = _529 & _532;
    assign _611 = _533 & _610;
    assign _629 = _611 & _628;
    assign _631 = _629 & _630;
    assign _657 = _631 ? _656 : _655;
    assign _398 = host_lane0_code;
    assign _525 = _398 == _2687;
    assign _526 = ~ _525;
    assign _527 = _523 | _526;
    assign _520 = ~ _402;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _517 <= _2373;
        else
            _517 <= _514;
    end
    assign _510 = _502[7:7];
    assign _509 = _502[6:6];
    assign _508 = _502[5:5];
    assign _507 = _502[4:4];
    assign _506 = _502[3:3];
    assign _505 = _502[2:2];
    assign _504 = _502[1:1];
    assign _503 = _502[0:0];
    assign _400 = host_lane0_data_pin;
    always @* begin
        case (_400)
        0:
            _511 = _503;
        1:
            _511 = _504;
        2:
            _511 = _505;
        3:
            _511 = _506;
        4:
            _511 = _507;
        5:
            _511 = _508;
        6:
            _511 = _509;
        default:
            _511 = _510;
        endcase
    end
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _514 <= _2373;
        else
            _514 <= _511;
    end
    assign _518 = _514 ^ _517;
    assign _519 = _407 & _518;
    assign _521 = _519 & _520;
    assign _528 = _521 & _527;
    assign _660 = _528 ? _659 : _657;
    assign _402 = host_lane0_clk_pin_en;
    assign _681 = _402 ? _680 : _660;
    assign _498 = g_mode_0 == _2687;
    assign _499 = _498 & _407;
    assign _682 = _499 & _681;
    assign _5855 = _682 ? _5854 : _5803;
    assign _1054 = _404 == _701;
    assign _5857 = _1054 ? _3509 : _5855;
    assign _5626 = _404 == _2441;
    assign _5864 = _5626 ? _5863 : _5857;
    assign _493 = _404 == _740;
    assign _5871 = _493 ? _5870 : _5864;
    assign _490 = _404 == _702;
    assign _491 = _490 | _433;
    assign _5873 = _491 ? _3509 : _5871;
    assign _403 = _5873;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            g_mode_0 <= _3509;
        else
            g_mode_0 <= _403;
    end
    assign _523 = g_mode_0 == _2686;
    assign _2386 = _523 | _498;
    assign _4942 = _404 == _740;
    assign _5879 = _4942 ? _2375 : _4724;
    assign _4938 = _404 == _702;
    assign _3559 = _1730[90:88];
    assign _3558 = _1724[90:88];
    assign _3557 = _1718[90:88];
    assign _3556 = _1279[90:88];
    always @* begin
        case (f_winner)
        0:
            f_w_tx_pin = _3556;
        1:
            f_w_tx_pin = _3557;
        2:
            f_w_tx_pin = _3558;
        default:
            f_w_tx_pin = _3559;
        endcase
    end
    assign _3552 = _1730[87:87];
    assign _3551 = _1724[87:87];
    assign _3550 = _1718[87:87];
    assign _3549 = _1279[87:87];
    always @* begin
        case (f_winner)
        0:
            _3553 = _3549;
        1:
            _3553 = _3550;
        2:
            _3553 = _3551;
        default:
            _3553 = _3552;
        endcase
    end
    assign _5874 = ~ _3553;
    assign _5875 = _2220 & _5874;
    assign _5877 = _5875 ? f_w_tx_pin : _699;
    assign _404 = _5877;
    assign _4936 = _404 == _701;
    assign _4939 = _4936 | _4938;
    assign _4940 = _4939 | _433;
    assign _5881 = _4940 ? _2373 : _5879;
    assign _405 = _5881;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _4724 <= _2373;
        else
            _4724 <= _405;
    end
    assign _407 = host_lane0_dir;
    assign _4720 = ~ _407;
    assign _409 = host_pkt0_en;
    assign _4721 = _409 & _4720;
    assign _4725 = _4721 & _4724;
    assign _4726 = _4725 & _2386;
    assign _4731 = _4726 & _4730;
    assign _4736 = _4731 & _4735;
    assign f_pkt_tx_req0 = _4736 & _2543;
    assign _4943 = f_pkt_tx_req0 | _4739;
    assign _4718 = ~ _2491;
    assign _2495 = f_fetch_rd | f_sweeping;
    assign _2499 = _2495 | f_store_we;
    assign _4717 = ~ _2499;
    assign _4719 = _4717 & _4718;
    assign f_pkt_g0 = _4719 & _4943;
    assign _5882 = f_pkt_g0 & _4739;
    assign _5884 = _5882 | _5883;
    assign _5886 = _5884 | _5885;
    assign _411 = host_spec_locs_we;
    assign f_spec_we = _411 & _2390;
    assign _5888 = f_spec_we ? _2373 : _5886;
    assign _412 = _5888;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _2491 <= _2373;
        else
            _2491 <= _412;
    end
    assign f_rmw_go = _2491 & _2500;
    assign _5115 = f_rmw_go ? _5114 : _5113;
    assign _5889 = _5115[11:4];
    assign _2497 = ~ f_sweeping;
    assign _414 = host_rec_we;
    assign _2496 = _414 & _2390;
    assign f_store_we = _2496 & _2497;
    assign _5890 = f_store_we ? _200 : _5889;
    assign _5892 = f_sweeping ? _5891 : _5890;
    assign _2493 = f_beat < _702;
    assign f_fetch_rd = f_in_fetch & _2493;
    assign _5895 = f_fetch_rd ? _5894 : _5892;
    assign _5981 = _5980[_5895];
    always @(posedge _426) begin
        if (_5987)
            _5988 <= _5981;
    end
    assign _415 = _5988;
    assign _5991 = f_beat == _740;
    assign _5992 = _5991 ? _415 : _1277;
    assign _5989 = _1255 == _2686;
    assign _5993 = _5989 ? _5992 : _1277;
    assign _416 = _5993;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1277 <= _1267;
        else
            _1277 <= _416;
    end
    assign _1338 = _1277[87:80];
    assign _1336 = f_beat == _740;
    assign _1337 = f_in_fetch & _1336;
    assign _1340 = _1337 ? _1339 : _1338;
    assign _1341 = _1340[7:7];
    assign _1380 = _1341 ? _1379 : _699;
    assign _1407 = _1380 < _1406;
    assign _1408 = _1407 ? _1406 : _1380;
    assign _1463 = _1408 < _1462;
    assign _1464 = _1463 ? _1462 : _1408;
    assign _1575 = _1464 < _1574;
    assign _1576 = _1575 ? _1574 : _1464;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_adjage0 <= _699;
        else
            f_adjage0 <= _1576;
    end
    always @* begin
        case (f_winner)
        0:
            _4595 = f_adjage0;
        1:
            _4595 = f_adjage1;
        2:
            _4595 = f_adjage2;
        default:
            _4595 = f_adjage3;
        endcase
    end
    assign _4597 = f_entry_now ? _699 : _4595;
    assign _6008 = { _2657,
                     _4597 };
    assign _6005 = _1319 + _6038;
    assign _6001 = _1319 == _2639;
    assign _6002 = ~ _6001;
    assign _1369 = 9'b111111111;
    assign _1370 = _1362 == _1369;
    assign _1367 = 6'b111111;
    assign _1366 = _1362[5:0];
    assign _1368 = _1366 == _1367;
    assign _5994 = 9'b000000001;
    assign _5995 = _1362 + _5994;
    assign _5997 = _2468 ? _4112 : _5995;
    assign _417 = _5997;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1362 <= _4112;
        else
            _1362 <= _417;
    end
    assign _1363 = _1362[2:0];
    assign _1365 = _1363 == _2435;
    assign _1359 = _1358[63:62];
    always @* begin
        case (_1359)
        0:
            f_tick = vdd;
        1:
            f_tick = _1365;
        2:
            f_tick = _1368;
        default:
            f_tick = _1370;
        endcase
    end
    assign _6003 = f_tick & _6002;
    assign _6006 = _6003 ? _6005 : _1319;
    assign _5998 = f_a_rst[1:1];
    assign _5999 = f_act_en & _5998;
    assign _6009 = _5999 ? _6008 : _6006;
    assign _6011 = _2468 ? _2203 : _6009;
    assign _418 = _6011;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1319 <= _2203;
        else
            _1319 <= _418;
    end
    assign _1762 = _1718[25:24];
    always @* begin
        case (_1762)
        0:
            _1763 = f_clk0;
        1:
            _1763 = _1319;
        2:
            _1763 = _1322;
        default:
            _1763 = _1322;
        endcase
    end
    assign _1765 = _1763 == _2639;
    assign _1847 = _1765 ? _1846 : _1843;
    assign _1302 = { f_in_eval,
                     f_in_eval };
    assign _1303 = { _1302,
                     _1302 };
    assign _1304 = { _1303,
                     _1303 };
    assign _1730 = _1278[511:400];
    assign f_chgmask3 = _1730[23:16];
    assign _1724 = _1278[399:288];
    assign f_chgmask2 = _1724[23:16];
    assign f_chgmask0 = _1279[23:16];
    always @* begin
        case (f_winner)
        0:
            _6017 = f_chgmask0;
        1:
            _6017 = f_chgmask1;
        2:
            _6017 = f_chgmask2;
        default:
            _6017 = f_chgmask3;
        endcase
    end
    assign _6018 = _2220 ? _6017 : _466;
    assign _6019 = ~ _6018;
    assign f_watch = _1358[57:50];
    assign _6014 = ~ f_watch;
    assign _6015 = f_changed_all & _6014;
    assign _6020 = _6015 & _6019;
    assign _420 = host_keep_chg;
    assign _6012 = f_in_eval & _420;
    assign _6021 = _6012 ? _6020 : _466;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _6024 <= _466;
        else
            _6024 <= _6021;
    end
    assign f_kept = _6024;
    assign _1305 = f_kept & _1304;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1299 <= _466;
        else
            _1299 <= _1283;
    end
    assign f_chg_now = _1283 ^ _1299;
    assign _6026 = _1255 == _2687;
    assign _6028 = _6026 ? _466 : f_changed;
    assign _6025 = _1255 == _2686;
    assign _6029 = _6025 ? f_changed_all : _6028;
    assign _6031 = _2468 ? _466 : _6029;
    assign _422 = _6031;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_changed <= _466;
        else
            f_changed <= _422;
    end
    assign _1301 = f_changed | f_chg_now;
    assign f_changed_all = _1301 | _1305;
    assign _1756 = f_changed_all & f_chgmask1;
    assign _1758 = _1756 == _466;
    assign _1759 = ~ _1758;
    assign f_chgmask1 = _1718[23:16];
    assign _1755 = f_chgmask1 == _466;
    assign _1760 = _1755 | _1759;
    assign _1749 = _1718[7:0];
    assign _1747 = _1718[15:8];
    assign vdd = 1'b1;
    assign _424 = clear;
    assign _426 = clock;
    assign _428 = pins_in;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _502 <= _466;
        else
            _502 <= _428;
    end
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1283 <= _466;
        else
            _1283 <= _502;
    end
    assign _1748 = _1283 ^ _1747;
    assign _1750 = _1748 & _1749;
    assign _1752 = _1750 == _466;
    assign _1718 = _1278[287:176];
    assign f_valid1 = _1718[111:111];
    assign _1753 = f_valid1 & _1752;
    assign _1761 = _1753 & _1760;
    assign _1848 = _1761 & _1847;
    assign _1858 = _1848 & _1857;
    assign _1897 = _1858 & _1896;
    assign _1898 = f_in_eval & _1897;
    assign _1902 = _1898 & _1901;
    assign f_fire1 = _1902 & _1745;
    assign _2226 = f_fire1 ? _2686 : _2224;
    assign f_winner = f_fire0 ? _3509 : _2226;
    always @* begin
        case (f_winner)
        0:
            _4582 = _4578;
        1:
            _4582 = _4579;
        2:
            _4582 = _4580;
        default:
            _4582 = _4581;
        endcase
    end
    assign f_a_rst = f_entry_now ? _4583 : _4582;
    assign _6032 = f_a_rst[0:0];
    assign _1262 = f_beat == _702;
    assign f_in_fetch = _1255 == _2686;
    assign f_entry_now = f_in_fetch & _1262;
    assign f_act_en = f_entry_now | _2220;
    assign _6033 = f_act_en & _6032;
    assign _6043 = _6033 ? _6042 : _6040;
    assign _6045 = _2468 ? _2203 : _6043;
    assign _429 = _6045;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_clk0 <= _2203;
        else
            f_clk0 <= _429;
    end
    assign _2582 = _1358[33:32];
    always @* begin
        case (_2582)
        0:
            _2583 = f_clk0;
        1:
            _2583 = _1319;
        2:
            _2583 = _1322;
        default:
            _2583 = _1322;
        endcase
    end
    assign _2581 = _1358[49:34];
    assign _2584 = _2581 < _2583;
    assign _1358 = _1278[63:0];
    assign _2579 = _1358[31:31];
    assign _2577 = ~ _2220;
    assign _2578 = f_in_eval & _2577;
    assign _2580 = _2578 & _2579;
    assign _2585 = _2580 & _2584;
    assign _2590 = _2585 & _2589;
    assign _2598 = _2590 | f_unexp_now;
    assign f_viol_now = _2598 | f_amb_now;
    assign _6051 = f_viol_now ? _6050 : f_beat;
    assign _6054 = _2220 ? _6053 : _6051;
    assign _6047 = _1255 == _2687;
    assign _6055 = _6047 ? _6054 : f_beat;
    assign _6046 = _1255 == _2686;
    assign _6058 = _6046 ? _6057 : _6055;
    assign _6060 = _2468 ? _699 : _6058;
    assign _430 = _6060;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_beat <= _699;
        else
            f_beat <= _430;
    end
    assign _6063 = f_beat == _702;
    assign _6064 = _6063 ? _415 : _1268;
    assign _6061 = _1255 == _2686;
    assign _6065 = _6061 ? _6064 : _1268;
    assign _431 = _6065;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1268 <= _1267;
        else
            _1268 <= _431;
    end
    assign _1278 = { _1268,
                     _1271,
                     _1274,
                     _1277 };
    assign _1279 = _1278[175:64];
    assign f_valid0 = _1279[111:111];
    assign _1290 = f_valid0 & _1289;
    assign _1312 = _1290 & _1311;
    assign _1606 = _1312 & _1605;
    assign _1656 = _1606 & _1655;
    assign _1703 = _1656 & _1702;
    assign f_in_eval = _1255 == _2687;
    assign _1704 = f_in_eval & _1703;
    assign _1713 = _1704 & _1712;
    assign f_fire0 = _1713 & _1745;
    assign _1904 = f_fire0 | f_fire1;
    assign _2062 = _1904 | f_fire2;
    assign _2220 = _2062 | f_fire3;
    assign _6084 = _2220 ? _6083 : _6081;
    assign _6069 = _1255 == _2602;
    assign _6071 = _6069 ? _3509 : _1255;
    assign _6067 = _1255 == _2687;
    assign _6085 = _6067 ? _6084 : _6071;
    assign _6066 = _1255 == _2686;
    assign _6088 = _6066 ? _6087 : _6085;
    assign _433 = host_stop;
    assign _6090 = _433 ? _3509 : _6088;
    assign _6092 = _2468 ? _2686 : _6090;
    assign _434 = _6092;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            _1255 <= _3509;
        else
            _1255 <= _434;
    end
    assign _2390 = _1255 == _3509;
    assign _436 = host_verify;
    assign _3672 = _436 & _2390;
    assign _3674 = _3672 & _3673;
    assign _6094 = _3674 ? _2375 : f_sweeping;
    assign _6104 = f_sweeping ? _6103 : _6094;
    assign _437 = _6104;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_sweeping <= _2373;
        else
            f_sweeping <= _437;
    end
    assign _6117 = f_sweeping ? _6116 : _6110;
    assign _438 = _6117;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_image_valid <= _2373;
        else
            f_image_valid <= _438;
    end
    assign _440 = host_start;
    assign _2467 = _440 & f_image_valid;
    assign _2468 = _2467 & _2413;
    assign _6150 = _2468 ? _466 : _6148;
    assign _441 = _6150;
    always @(posedge _426 or posedge _424) begin
        if (_424)
            f_pout <= _466;
        else
            f_pout <= _441;
    end
    assign _3597 = f_pout[7:7];
    assign _443 = host_pin_src;
    assign _3593 = _443[23:21];
    always @* begin
        case (_3593)
        0:
            _3604 = _3597;
        1:
            _3604 = f_lane0_out;
        2:
            _3604 = _3598;
        3:
            _3604 = _3599;
        4:
            _3604 = _3601;
        5:
            _3604 = f_lane1_out;
        6:
            _3604 = _3602;
        default:
            _3604 = _3603;
        endcase
    end
    assign _3668 = { _3604,
                     _3613,
                     _3622,
                     _3631,
                     _3640,
                     _3649,
                     _3658,
                     _3667 };
    assign _6152 = _3668 & _6151;
    assign pins_out = _6152;
    assign pins_oe = _3671;
    assign st_running = _3522;
    assign st_in_entry = f_in_fetch;
    assign st_cur_loc = _2304;
    assign st_accepting = _3521;
    assign st_taken = _3519;
    assign st_taken_edge = _3516;
    assign st_viol = _3513;
    assign st_viol_kind = _3510;
    assign st_timestamp = ts_reg;
    assign st_tx_full = _1104;
    assign st_tx_empty = f_tx_empty;
    assign st_rx_data = _3505;
    assign st_rx_empty = _3291;
    assign st_vlog_data = _3289;
    assign st_vlog_empty = _2626;
    assign st_cov_rdata = _2738;
    assign st_irq = _2630;
    assign st_halted_viol = _2563;
    assign st_rx_overflow = _2556;
    assign st_vlog_overflow = _2478;
    assign st_cov_overrun = _2471;
    assign st_host_err = _2454;
    assign st_host_err_cause = _2459;
    assign st_lane_active = _2387;
    assign st_image_valid = f_image_valid;
    assign st_verify_busy = f_sweeping;
    assign st_tx_collision = _2374;
    assign st_drops = _2324;
    assign st_lane_status = _1018;
    assign st_pkt_busy = _210;
    assign st_pkt_rdata = _467;
    assign st_pkt_cnt = _461;
    assign st_cnt = _454;
    assign st_crc = _451;
    assign st_spec_locs = _448;

endmodule
