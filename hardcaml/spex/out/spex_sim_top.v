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
    input [7:0] host_match_addr;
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
    wire [2:0] _703;
    wire [2:0] _744;
    wire [2:0] _745;
    wire [2:0] _706;
    wire [2:0] _705;
    wire [2:0] _707;
    wire [2:0] _708;
    wire [2:0] _746;
    wire [2:0] _748;
    wire [2:0] _750;
    wire [2:0] _8;
    reg [2:0] _704;
    wire [7:0] _1025;
    wire [2:0] _1000;
    wire [2:0] _962;
    wire [2:0] _963;
    wire [2:0] _1001;
    wire [2:0] _1003;
    wire [2:0] _1005;
    wire [2:0] _9;
    reg [2:0] _959;
    wire [7:0] _1015;
    wire [15:0] _1026;
    wire [7:0] _1135;
    wire [7:0] _1136;
    wire [7:0] _1131;
    wire _1132;
    wire _1133;
    wire _1124;
    wire _1121;
    wire _1122;
    wire _1118;
    wire _1115;
    wire _1116;
    wire _1117;
    wire _1119;
    wire _1123;
    wire _1125;
    wire _1114;
    wire _1126;
    wire _1127;
    wire _1134;
    wire [7:0] _1137;
    wire [7:0] _1139;
    wire [7:0] _11;
    reg [7:0] _1130;
    wire [7:0] _1254;
    wire _1250;
    wire _1251;
    wire _1242;
    wire _1239;
    wire _1240;
    wire _1236;
    wire _1233;
    wire _1234;
    wire _1235;
    wire _1237;
    wire _1241;
    wire _1243;
    wire _1113;
    wire _1231;
    wire _1232;
    wire _1244;
    wire _1245;
    wire _1252;
    wire [7:0] _1255;
    wire [7:0] _1257;
    wire [7:0] _12;
    reg [7:0] _1248;
    wire [7:0] _2248;
    wire _2244;
    wire _2245;
    wire _2238;
    wire _2239;
    wire _2246;
    wire [7:0] _2249;
    wire [7:0] _2251;
    wire [7:0] _13;
    reg [7:0] _2242;
    wire [7:0] _2263;
    wire _2259;
    wire _2260;
    wire _2261;
    wire [7:0] _2264;
    wire [7:0] _2266;
    wire [7:0] _14;
    reg [7:0] _2257;
    wire [7:0] _2290;
    wire _2286;
    wire _2287;
    wire _2288;
    wire [7:0] _2291;
    wire _16;
    wire [7:0] _2293;
    wire [7:0] _17;
    reg [7:0] _2284;
    wire [39:0] _2294;
    wire _2343;
    wire _2345;
    wire _2307;
    wire _2341;
    wire _2346;
    wire _2348;
    wire _19;
    reg _2344;
    wire [1:0] _2357;
    wire [2:0] _2430;
    wire [2:0] _2432;
    wire [2:0] _24;
    reg [2:0] _2429;
    wire _2425;
    wire [2:0] _2415;
    wire [2:0] _2411;
    wire [2:0] _2412;
    wire [2:0] _2416;
    wire [2:0] _2407;
    wire [2:0] _2406;
    wire [2:0] _2408;
    wire [2:0] _2405;
    wire [2:0] _2409;
    wire [2:0] _2417;
    wire _2393;
    wire _2389;
    wire _2390;
    wire _2391;
    wire _2392;
    wire _2394;
    wire _2402;
    wire _2384;
    wire _2385;
    wire _2386;
    wire _2376;
    wire _2377;
    wire [1:0] _27;
    wire _2374;
    wire _2375;
    wire _2378;
    wire _2387;
    wire _2370;
    wire _2366;
    wire _2371;
    wire _2364;
    wire _29;
    wire _2363;
    wire _2365;
    wire _2372;
    wire _2361;
    wire _2358;
    wire _2362;
    wire _2373;
    wire _2388;
    wire _2403;
    wire [2:0] _2418;
    wire _2420;
    wire _2421;
    wire _2426;
    wire _2434;
    wire _31;
    wire _2436;
    wire _32;
    reg _2424;
    wire _2279;
    wire _2280;
    wire _2271;
    wire _2281;
    wire _2443;
    wire _2445;
    wire _34;
    reg _2441;
    wire _2254;
    wire _2450;
    wire _2452;
    wire _36;
    reg _2448;
    wire _2491;
    wire f_pkt_drop1;
    wire _38;
    wire _2515;
    wire f_pkt_drop0;
    wire _39;
    wire _2522;
    wire _2520;
    wire _2236;
    wire _2229;
    wire _2237;
    wire _1229;
    wire _1225;
    wire _1230;
    wire _2517;
    wire _40;
    wire _2518;
    wire _2519;
    wire _2521;
    wire _2523;
    wire _2528;
    wire _2530;
    wire _41;
    reg _2526;
    wire _2534;
    wire _2535;
    wire _2540;
    wire _45;
    wire _2542;
    wire _2544;
    wire _46;
    reg _2538;
    wire _2573;
    wire _2575;
    wire _2571;
    wire _2577;
    wire _2578;
    wire _2579;
    wire _2546;
    wire _2580;
    wire _2582;
    wire _47;
    reg _2533;
    wire _2597;
    wire [4:0] _49;
    wire [5:0] _2590;
    wire _2591;
    wire _2592;
    wire _51;
    wire _2593;
    wire [4:0] _2585;
    wire [4:0] _2583;
    wire [4:0] _53;
    wire _2584;
    wire [4:0] _2586;
    wire [5:0] _2587;
    wire _2588;
    wire _2589;
    wire _2594;
    wire _2598;
    wire _2599;
    wire _2600;
    wire _2702;
    wire _2701;
    wire _2703;
    wire [31:0] _2700;
    wire _2694;
    wire _2692;
    wire _2690;
    wire _56;
    wire _2689;
    wire _2691;
    wire _2693;
    wire f_host_cov_we;
    wire _2696;
    wire [11:0] _2683;
    wire _2680;
    wire _2681;
    wire [11:0] _2682;
    wire _2684;
    wire [11:0] _2685;
    wire [11:0] _2686;
    wire [11:0] _2672;
    wire [11:0] _2633;
    wire [11:0] _2630;
    wire [12:0] _2627;
    wire [9:0] _2624;
    wire [12:0] _2625;
    wire [12:0] _2626;
    reg [2:0] _2601;
    wire [2:0] _57;
    reg [2:0] _2621;
    wire [12:0] _2622;
    wire [12:0] _2607;
    wire [12:0] _2606;
    wire [15:0] _2602;
    wire _2605;
    wire [12:0] _2608;
    wire [12:0] _58;
    reg [12:0] _2617;
    wire _2623;
    wire [12:0] _2628;
    wire [12:0] _2614;
    wire _2629;
    wire [11:0] _2632;
    wire [15:0] _2609;
    wire _2610;
    wire _59;
    reg _2613;
    wire [11:0] _2634;
    wire [11:0] _60;
    reg [11:0] _2673;
    wire [11:0] _2637;
    reg [1:0] _2603;
    reg [15:0] _2604;
    wire [15:0] _2635;
    wire _2636;
    wire [11:0] _2639;
    wire [11:0] _61;
    reg [11:0] _2670;
    wire _2674;
    wire _2675;
    wire [11:0] _2676;
    wire [11:0] _2667;
    wire _2677;
    wire [11:0] _2678;
    wire _2666;
    wire [11:0] _2679;
    wire [7:0] _2662;
    wire [1:0] _2657;
    wire [1:0] _2656;
    wire _2641;
    wire _2640;
    wire _2642;
    wire _62;
    reg _2655;
    wire [1:0] _2658;
    wire [6:0] _2652;
    wire [8:0] _2659;
    wire [7:0] _2650;
    wire [8:0] _2651;
    wire [8:0] _2660;
    wire _2661;
    wire [7:0] _2664;
    wire [31:0] _2687;
    wire [31:0] _64;
    wire [31:0] _2688;
    reg [31:0] _2697[0:255];
    wire [7:0] _65;
    reg [7:0] _2648;
    wire [7:0] _2275;
    wire [7:0] _66;
    reg [7:0] _2278;
    wire [7:0] _68;
    wire [7:0] _2645;
    wire _2643;
    wire _70;
    wire _2267;
    wire _2644;
    wire _71;
    reg _2270;
    wire _72;
    reg _2369;
    wire [7:0] _2649;
    wire [31:0] _2698;
    reg [31:0] _2704;
    wire [31:0] _73;
    wire _2705;
    wire _2706;
    wire [31:0] _2708;
    wire _3255;
    wire _3256;
    wire [47:0] _3253;
    reg [47:0] _3257;
    wire _3249;
    wire _3250;
    reg [47:0] _3251;
    wire _3243;
    wire _3244;
    reg [47:0] _3245;
    wire _3237;
    wire _3238;
    reg [47:0] _3239;
    wire _3231;
    wire _3232;
    reg [47:0] _3233;
    wire _3225;
    wire _3226;
    reg [47:0] _3227;
    wire _3219;
    wire _3220;
    reg [47:0] _3221;
    wire [2:0] _2715;
    wire [2:0] _2716;
    wire [2:0] _76;
    reg [2:0] _2713;
    wire _3213;
    wire _3214;
    wire [2:0] _3183;
    wire [28:0] _2724;
    wire [28:0] _2723;
    wire [28:0] _2726;
    wire [28:0] _2727;
    wire [2:0] _2720;
    wire _2722;
    wire [28:0] _2728;
    wire [28:0] _77;
    reg [28:0] ts_hi_m1;
    wire [28:0] _3181;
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
    wire [2:0] _78;
    reg [2:0] _2733;
    wire _3172;
    wire [2:0] _3174;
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
    wire [2:0] _79;
    reg [2:0] _2754;
    wire _3169;
    wire [2:0] _3171;
    wire [2:0] _3175;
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
    wire [2:0] _80;
    reg [2:0] _2775;
    wire _3165;
    wire [2:0] _3167;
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
    wire [2:0] _81;
    reg [2:0] _2796;
    wire _3162;
    wire [2:0] _3164;
    wire [2:0] _3168;
    wire [2:0] _3176;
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
    wire [2:0] _82;
    reg [2:0] _2817;
    wire _3157;
    wire [2:0] _3159;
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
    wire [2:0] _83;
    reg [2:0] _2838;
    wire _3154;
    wire [2:0] _3156;
    wire [2:0] _3160;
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
    wire [2:0] _84;
    reg [2:0] _2859;
    wire _3150;
    wire [2:0] _3152;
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
    wire [2:0] _85;
    reg [2:0] _2880;
    wire _3147;
    wire [2:0] _3149;
    wire [2:0] _3153;
    wire [2:0] _3161;
    wire [2:0] _3177;
    wire _3142;
    wire _3141;
    wire _3143;
    wire _3139;
    wire _3138;
    wire _3140;
    wire _3144;
    wire _3135;
    wire _3134;
    wire _3136;
    wire _3132;
    wire _3131;
    wire _3133;
    wire _3137;
    wire _3145;
    wire [2:0] _3178;
    wire [2:0] _2915;
    wire _2911;
    wire _2912;
    wire _2909;
    wire _2913;
    wire [2:0] _2916;
    wire _2906;
    wire _2907;
    wire _2905;
    wire _2908;
    wire [2:0] _2918;
    wire _2899;
    wire [2:0] _2904;
    wire _2898;
    wire [2:0] _2919;
    wire [2:0] _86;
    reg [2:0] _2902;
    wire _3120;
    wire _3119;
    wire _3121;
    wire [2:0] _3123;
    wire [2:0] _2937;
    wire _2933;
    wire _2934;
    wire _2931;
    wire _2935;
    wire [2:0] _2938;
    wire _2928;
    wire _2929;
    wire _2927;
    wire _2930;
    wire [2:0] _2940;
    wire _2921;
    wire [2:0] _2926;
    wire _2920;
    wire [2:0] _2941;
    wire [2:0] _87;
    reg [2:0] _2924;
    wire _3115;
    wire _3114;
    wire _3116;
    wire [2:0] _3118;
    wire _3124;
    wire [2:0] _3125;
    wire [2:0] _2959;
    wire _2955;
    wire _2956;
    wire _2953;
    wire _2957;
    wire [2:0] _2960;
    wire _2950;
    wire _2951;
    wire _2949;
    wire _2952;
    wire [2:0] _2962;
    wire _2943;
    wire [2:0] _2948;
    wire _2942;
    wire [2:0] _2963;
    wire [2:0] _88;
    reg [2:0] _2946;
    wire _3108;
    wire _3107;
    wire _3109;
    wire [2:0] _3111;
    wire [2:0] _2981;
    wire _2977;
    wire _2978;
    wire _2975;
    wire _2979;
    wire [2:0] _2982;
    wire _2972;
    wire _2973;
    wire _2971;
    wire _2974;
    wire [2:0] _2984;
    wire _2965;
    wire [2:0] _2970;
    wire _2964;
    wire [2:0] _2985;
    wire [2:0] _89;
    reg [2:0] _2968;
    wire _3103;
    wire _3102;
    wire _3104;
    wire [2:0] _3106;
    wire _3112;
    wire [2:0] _3113;
    wire _3126;
    wire [2:0] _3127;
    wire [2:0] _3003;
    wire _2999;
    wire _3000;
    wire _2997;
    wire _3001;
    wire [2:0] _3004;
    wire _2994;
    wire _2995;
    wire _2993;
    wire _2996;
    wire [2:0] _3006;
    wire _2987;
    wire [2:0] _2992;
    wire _2986;
    wire [2:0] _3007;
    wire [2:0] _90;
    reg [2:0] _2990;
    wire _3094;
    wire _3093;
    wire _3095;
    wire [2:0] _3097;
    wire [2:0] _3025;
    wire _3021;
    wire _3022;
    wire _3019;
    wire _3023;
    wire [2:0] _3026;
    wire _3016;
    wire _3017;
    wire _3015;
    wire _3018;
    wire [2:0] _3028;
    wire _3009;
    wire [2:0] _3014;
    wire _3008;
    wire [2:0] _3029;
    wire [2:0] _91;
    reg [2:0] _3012;
    wire _3089;
    wire _3088;
    wire _3090;
    wire [2:0] _3092;
    wire _3098;
    wire [2:0] _3099;
    wire [2:0] _3047;
    wire _3043;
    wire _3044;
    wire _3041;
    wire _3045;
    wire [2:0] _3048;
    wire _3038;
    wire _3039;
    wire _3037;
    wire _3040;
    wire [2:0] _3050;
    wire _3031;
    wire [2:0] _3036;
    wire _3030;
    wire [2:0] _3051;
    wire [2:0] _92;
    reg [2:0] _3034;
    wire _3082;
    wire _3081;
    wire _3083;
    wire [2:0] _3085;
    wire [2:0] _3069;
    wire _3065;
    wire _3066;
    wire _3063;
    wire _3067;
    wire [2:0] _3070;
    wire _3060;
    wire _3061;
    wire _3059;
    wire _3062;
    wire [2:0] _3072;
    wire _3053;
    wire [2:0] _3058;
    wire _3052;
    wire [2:0] _3073;
    wire [2:0] _93;
    reg [2:0] _3056;
    wire _3077;
    wire _3076;
    wire _3078;
    wire [2:0] _3080;
    wire _3086;
    wire [2:0] _3087;
    wire _3100;
    wire [2:0] _3101;
    wire _3128;
    wire [2:0] _3129;
    wire [2:0] _3130;
    wire [2:0] _3179;
    wire [2:0] _3074;
    wire _3180;
    wire [28:0] _3182;
    wire [31:0] _3184;
    wire [47:0] _3188;
    reg [47:0] _3191;
    wire [47:0] _94;
    reg [47:0] _3215;
    wire [2:0] _3208;
    wire [3:0] _2595;
    wire [3:0] _3197;
    wire [3:0] _3198;
    wire [3:0] _3196;
    wire [3:0] _3199;
    wire [3:0] _2252;
    wire _2253;
    wire _2709;
    wire _2710;
    wire _3194;
    wire [3:0] _3200;
    reg [3:0] _3203;
    wire [3:0] _95;
    wire _2596;
    wire _3192;
    wire _97;
    wire _3193;
    wire [2:0] _3209;
    wire [2:0] _98;
    reg [2:0] _3206;
    reg [47:0] _3258;
    wire [4:0] _3470;
    wire _3471;
    wire _3472;
    reg [7:0] _3473;
    wire [4:0] _3464;
    wire _3465;
    wire _3466;
    reg [7:0] _3467;
    wire [4:0] _3458;
    wire _3459;
    wire _3460;
    reg [7:0] _3461;
    wire [4:0] _3452;
    wire _3453;
    wire _3454;
    reg [7:0] _3455;
    wire [4:0] _3446;
    wire _3447;
    wire _3448;
    reg [7:0] _3449;
    wire [4:0] _3440;
    wire _3441;
    wire _3442;
    reg [7:0] _3443;
    wire [4:0] _3434;
    wire _3435;
    wire _3436;
    reg [7:0] _3437;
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
    wire _3291;
    wire _3292;
    reg [7:0] _3293;
    wire [4:0] _3271;
    wire [4:0] _3272;
    wire [4:0] _3266;
    wire [4:0] _3267;
    wire [4:0] _3273;
    reg [4:0] _3276;
    wire [4:0] _101;
    wire _3285;
    wire _3286;
    reg [7:0] _3287;
    wire [4:0] _3280;
    wire [4:0] _3281;
    wire [4:0] _102;
    reg [4:0] _3270;
    reg [7:0] _3474;
    wire [31:0] _3475;
    wire [31:0] _3476;
    wire [31:0] _106;
    reg [31:0] ts_reg;
    wire [1:0] _3478;
    wire [1:0] _3185;
    wire [1:0] _3187;
    reg [1:0] _3479;
    reg _3482;
    reg [1:0] _3485;
    reg _3488;
    wire _3489;
    wire _3490;
    wire _3491;
    wire [7:0] _3638;
    wire [7:0] _3639;
    wire [7:0] _3513;
    wire [7:0] _3511;
    wire [7:0] _3510;
    wire [7:0] _3509;
    wire [7:0] _3508;
    reg [7:0] _3512;
    wire [7:0] _3514;
    wire [7:0] _3515;
    wire [7:0] _3506;
    wire [7:0] _3507;
    wire [7:0] _3516;
    wire [7:0] _3556;
    wire [7:0] _3557;
    wire [7:0] _3559;
    wire [7:0] _3561;
    wire [7:0] _116;
    reg [7:0] f_poe;
    wire [7:0] _3640;
    wire [7:0] _119;
    wire [7:0] _6120;
    wire _3635;
    wire _3634;
    wire _3632;
    wire _3633;
    wire _3631;
    wire _3630;
    wire _3629;
    wire [2:0] _3628;
    reg _3636;
    wire _3626;
    wire _3625;
    wire _3623;
    wire _3624;
    wire _3622;
    wire _3621;
    wire _3620;
    wire [2:0] _3619;
    reg _3627;
    wire _3617;
    wire _3616;
    wire _3614;
    wire _3615;
    wire _3613;
    wire _3612;
    wire _3611;
    wire [2:0] _3610;
    reg _3618;
    wire _3608;
    wire _3607;
    wire _3605;
    wire _3606;
    wire _3604;
    wire _3603;
    wire _3602;
    wire [2:0] _3601;
    reg _3609;
    wire _3599;
    wire _3598;
    wire _3596;
    wire _3597;
    wire _3595;
    wire _3594;
    wire _3593;
    wire [2:0] _3592;
    reg _3600;
    wire _3590;
    wire _3589;
    wire _3587;
    wire _3588;
    wire _3586;
    wire _3585;
    wire _3584;
    wire [2:0] _3583;
    reg _3591;
    wire _3581;
    wire _3580;
    wire _3578;
    wire _3579;
    wire _3577;
    wire _3576;
    wire _3575;
    wire [2:0] _3574;
    reg _3582;
    wire _3572;
    wire _3571;
    wire _3569;
    wire _3570;
    wire _3568;
    wire _3567;
    wire [3:0] _6111;
    wire [7:0] _6113;
    wire [5:0] _6107;
    wire [7:0] _6109;
    wire [6:0] _6103;
    wire [7:0] _6105;
    wire _6102;
    wire [7:0] _6106;
    wire _6101;
    wire [7:0] _6110;
    wire _6100;
    wire [7:0] _6114;
    wire [7:0] _6115;
    wire [3:0] _3551;
    wire [7:0] _3553;
    wire [5:0] _3547;
    wire [7:0] _3549;
    wire [6:0] _3543;
    wire [7:0] _3545;
    wire [7:0] _3540;
    wire [7:0] _3539;
    reg [7:0] _3542;
    wire _3532;
    wire [7:0] _3546;
    wire _3531;
    wire [7:0] _3550;
    wire _3530;
    wire [7:0] _3554;
    wire _3517;
    wire f_a_tx_en;
    wire [7:0] _3555;
    wire [7:0] _6098;
    wire [7:0] _6094;
    wire [7:0] _6092;
    wire [7:0] _6091;
    wire [7:0] _6090;
    wire [7:0] _6089;
    reg [7:0] _6093;
    wire [7:0] _6095;
    wire [7:0] _6096;
    wire [7:0] _3504;
    wire [7:0] _3502;
    wire [7:0] _3501;
    wire [7:0] _3500;
    wire [7:0] _3499;
    reg [7:0] _3503;
    wire [7:0] f_a_mask;
    wire [7:0] _6087;
    wire [7:0] _6088;
    wire [7:0] _6097;
    wire [7:0] _6099;
    wire [7:0] _6116;
    wire _3493;
    wire f_drive;
    wire _3495;
    wire [7:0] _6117;
    wire [6:0] _2381;
    wire _2382;
    wire [6:0] _2379;
    wire _2380;
    wire _2383;
    wire [31:0] _121;
    wire [31:0] _6080;
    wire [31:0] _3755;
    wire [30:0] _3753;
    wire [31:0] _3754;
    wire [31:0] _3756;
    wire [30:0] _3750;
    wire [31:0] _3751;
    wire [30:0] _3743;
    wire [31:0] _3744;
    wire [31:0] _3746;
    wire [30:0] _3740;
    wire [31:0] _3741;
    wire [30:0] _3733;
    wire [31:0] _3734;
    wire [31:0] _3736;
    wire [30:0] _3730;
    wire [31:0] _3731;
    wire [30:0] _3723;
    wire [31:0] _3724;
    wire [31:0] _3726;
    wire [30:0] _3720;
    wire [31:0] _3721;
    wire [30:0] _3713;
    wire [31:0] _3714;
    wire [31:0] _3716;
    wire [30:0] _3710;
    wire [31:0] _3711;
    wire [30:0] _3703;
    wire [31:0] _3704;
    wire [31:0] _3706;
    wire [30:0] _3700;
    wire [31:0] _3701;
    wire [30:0] _3693;
    wire [31:0] _3694;
    wire [31:0] _3696;
    wire [30:0] _3690;
    wire [31:0] _3691;
    wire [30:0] _3683;
    wire [31:0] _3684;
    wire [31:0] _3686;
    wire [30:0] _3680;
    wire [31:0] _3681;
    wire [7:0] _3674;
    wire [7:0] _3673;
    wire [7:0] _3672;
    wire [7:0] _3671;
    wire [7:0] _3670;
    wire [7:0] _3669;
    wire [7:0] _3668;
    wire [7:0] _3667;
    wire [7:0] _3666;
    wire [7:0] _3665;
    wire [7:0] _3664;
    wire [7:0] _3663;
    wire [7:0] _3662;
    wire [7:0] _3661;
    wire [7:0] _3660;
    wire [7:0] _3659;
    wire [12:0] _3656;
    wire [12:0] _3657;
    wire [3:0] _3658;
    reg [7:0] _3675;
    wire [23:0] _3655;
    wire [31:0] _3676;
    wire _3653;
    wire _3654;
    wire [31:0] _3758;
    wire [31:0] _3648;
    wire [31:0] _3759;
    wire [31:0] _122;
    reg [31:0] _3646;
    wire [31:0] _3677;
    wire _3678;
    wire [31:0] _3687;
    wire _3688;
    wire [31:0] _3697;
    wire _3698;
    wire [31:0] _3707;
    wire _3708;
    wire [31:0] _3717;
    wire _3718;
    wire [31:0] _3727;
    wire _3728;
    wire [31:0] _3737;
    wire _3738;
    wire [31:0] _3747;
    wire _3748;
    wire [31:0] _3757;
    wire [31:0] _6081;
    wire f_sw_match;
    wire _6083;
    wire _6085;
    wire _6074;
    wire _6075;
    wire _6077;
    wire _6079;
    wire f_sw_last;
    wire _6070;
    wire _124;
    wire _6064;
    wire _6065;
    wire _6066;
    wire _6067;
    wire _6072;
    wire _3642;
    wire [1:0] _6056;
    wire [1:0] _6052;
    wire [1:0] _2572;
    wire _6043;
    wire [1:0] _6045;
    wire _6042;
    wire [1:0] _6047;
    wire _6041;
    wire [1:0] _6049;
    wire [1:0] _6050;
    wire [7:0] _2185;
    wire _2187;
    wire _2178;
    wire [15:0] _2173;
    wire _2174;
    wire _2175;
    wire _2172;
    wire _2176;
    wire _2179;
    wire [3:0] _2169;
    wire _2171;
    wire _2180;
    wire _2167;
    wire _2163;
    wire _2164;
    wire _2161;
    wire _2165;
    wire _2168;
    wire _2159;
    wire [15:0] _2154;
    wire _2155;
    wire _2149;
    wire _2156;
    wire _2147;
    wire _2157;
    wire _2160;
    wire [1:0] _2146;
    reg _2181;
    wire _2145;
    wire _2182;
    wire _2138;
    wire _2137;
    wire _2139;
    wire _2140;
    wire _2141;
    wire [3:0] _2135;
    reg _2142;
    wire _2143;
    wire [15:0] _2130;
    wire _2132;
    wire [16:0] _2125;
    wire [15:0] _2121;
    wire [16:0] _2122;
    wire [16:0] _2123;
    reg [16:0] _2126;
    wire _2127;
    wire _2128;
    wire [15:0] _2117;
    wire _2119;
    wire [13:0] _2070;
    wire [16:0] _2110;
    wire [15:0] _2068;
    wire [16:0] _2069;
    wire [16:0] _2111;
    reg [16:0] _2114;
    wire [16:0] _2066;
    wire _2115;
    wire _2116;
    wire _2120;
    wire _2129;
    wire [1:0] _2062;
    reg [15:0] _2063;
    wire _2065;
    wire _2133;
    wire [7:0] _2056;
    wire _2058;
    wire _2059;
    wire _2055;
    wire _2060;
    wire [7:0] _2049;
    wire [7:0] _2047;
    wire [7:0] _2048;
    wire [7:0] _2050;
    wire _2052;
    wire _2053;
    wire _2061;
    wire _2134;
    wire _2144;
    wire _2183;
    wire _2184;
    wire _2188;
    wire f_fire3;
    wire [7:0] _1722;
    wire _1724;
    wire _1710;
    wire _1706;
    wire _1707;
    wire _1704;
    wire _1708;
    wire _1711;
    wire [3:0] _1701;
    wire _1703;
    wire _1712;
    wire _1696;
    wire _1692;
    wire _1693;
    wire _1690;
    wire _1694;
    wire _1697;
    wire _1688;
    wire [15:0] _1683;
    wire _1684;
    wire _1678;
    wire _1685;
    wire _1676;
    wire _1686;
    wire _1689;
    wire [1:0] _1675;
    reg _1713;
    wire _1674;
    wire _1714;
    wire _1621;
    wire _1620;
    wire _1622;
    wire _1626;
    wire _1627;
    wire [3:0] _1618;
    reg _1666;
    wire _1667;
    wire [15:0] _1613;
    wire _1615;
    wire [15:0] _1604;
    wire [16:0] _1605;
    wire [16:0] _1606;
    reg [16:0] _1609;
    wire _1610;
    wire _1611;
    wire [15:0] _1600;
    wire _1602;
    wire [16:0] _1593;
    wire [15:0] _1353;
    wire [16:0] _1354;
    wire [16:0] _1594;
    reg [16:0] _1597;
    wire [16:0] _1334;
    wire _1598;
    wire _1599;
    wire _1603;
    wire _1612;
    wire [1:0] _1321;
    reg [15:0] _1331;
    wire _1333;
    wire _1616;
    wire [7:0] _1315;
    wire _1317;
    wire _1318;
    wire _1301;
    wire _1319;
    wire [7:0] _1294;
    wire [7:0] _1292;
    wire [7:0] _1293;
    wire [7:0] _1295;
    wire _1297;
    wire [127:0] _1275;
    wire [2:0] _6026;
    wire [2:0] _6022;
    wire _6017;
    wire [2:0] _6019;
    wire [7:0] _2563;
    wire _2565;
    wire _2566;
    wire _2561;
    wire _2562;
    wire f_unexp_now;
    wire _3763;
    wire _3764;
    wire _3766;
    wire _3767;
    wire _3762;
    wire _3760;
    wire _3768;
    wire _125;
    reg _2558;
    wire _2559;
    wire [15:0] _6011;
    wire [15:0] _6007;
    wire [15:0] _6008;
    wire _6004;
    wire _6005;
    wire _6006;
    wire [15:0] _6009;
    wire [2:0] _4552;
    wire [2:0] _4550;
    wire [2:0] _4549;
    wire [2:0] _4548;
    wire [2:0] _4547;
    wire [7:0] _2041;
    wire _2043;
    wire _2034;
    wire _2030;
    wire _2031;
    wire _2028;
    wire _2032;
    wire _2035;
    wire [3:0] _2025;
    wire _2027;
    wire _2036;
    wire _2023;
    wire _2019;
    wire _2020;
    wire _2017;
    wire _2021;
    wire _2024;
    wire _2015;
    wire [15:0] _2010;
    wire _2011;
    wire _2005;
    wire _2012;
    wire _2003;
    wire _2013;
    wire _2016;
    wire [1:0] _2002;
    reg _2037;
    wire _2001;
    wire _2038;
    wire _1994;
    wire _1993;
    wire _1995;
    wire _1996;
    wire _1997;
    wire [3:0] _1991;
    reg _1998;
    wire _1999;
    wire [15:0] _1986;
    wire _1988;
    wire [15:0] _1977;
    wire [16:0] _1978;
    wire [16:0] _1979;
    reg [16:0] _1982;
    wire _1983;
    wire _1984;
    wire [15:0] _1973;
    wire _1975;
    wire [16:0] _1966;
    wire [15:0] _1924;
    wire [16:0] _1925;
    wire [16:0] _1967;
    reg [16:0] _1970;
    wire [16:0] _1922;
    wire _1971;
    wire _1972;
    wire _1976;
    wire _1985;
    wire [1:0] _1918;
    reg [15:0] _1919;
    wire _1921;
    wire _1989;
    wire [7:0] _1912;
    wire _1914;
    wire _1915;
    wire _1911;
    wire _1916;
    wire [7:0] _1905;
    wire [7:0] _1903;
    wire [7:0] _1904;
    wire [7:0] _1906;
    wire _1908;
    wire _1909;
    wire _1917;
    wire _1990;
    wire _2000;
    wire _2039;
    wire _2040;
    wire _2044;
    wire f_fire2;
    wire [1:0] _2194;
    wire _1756;
    wire f_valid3;
    wire [7:0] _1746;
    wire f_valid2;
    wire [7:0] _1740;
    wire [7:0] _1734;
    wire [7:0] _1728;
    wire [7:0] _1729;
    wire [7:0] _1735;
    wire [7:0] _1741;
    wire [7:0] f_relevant;
    wire [7:0] _1748;
    wire _1750;
    wire _1751;
    wire f_amb_now;
    wire _1753;
    wire _1757;
    wire [7:0] _1720;
    wire [7:0] _3773;
    wire [7:0] _3774;
    wire _3770;
    wire [7:0] _3772;
    wire _3769;
    wire [7:0] _3775;
    wire [7:0] _3777;
    wire [7:0] _126;
    reg [7:0] _1719;
    wire [7:0] f_multi_eff;
    wire [7:0] _1897;
    wire _1899;
    wire _1890;
    wire _1886;
    wire _1887;
    wire _1884;
    wire _1888;
    wire _1891;
    wire [15:0] _1699;
    wire _3782;
    wire _3781;
    wire _3783;
    wire _3780;
    wire _3784;
    wire _3779;
    wire _3785;
    wire [14:0] _3778;
    wire [15:0] _3786;
    wire [15:0] _127;
    reg [15:0] _1700;
    wire [3:0] _1881;
    wire _1883;
    wire _1892;
    wire _1879;
    wire _1875;
    wire _1876;
    wire _1873;
    wire _1877;
    wire _1880;
    wire _1871;
    wire [15:0] _1866;
    wire _1867;
    wire _1861;
    wire _1868;
    wire _1859;
    wire _1869;
    wire _1872;
    wire [1:0] _1858;
    reg _1893;
    wire [1:0] _129;
    wire [1:0] _3787;
    wire [1:0] _130;
    reg [1:0] _1671;
    wire _1673;
    wire _1857;
    wire _1894;
    wire _3791;
    wire _3789;
    wire _3792;
    wire _3794;
    wire _3796;
    wire _131;
    reg _1014;
    wire [7:0] _4294;
    wire _4295;
    wire [7:0] _4260;
    wire [7:0] _4261;
    wire [15:0] _4262;
    wire [15:0] _4256;
    wire [14:0] _4254;
    wire [15:0] _4255;
    wire [15:0] _4257;
    wire [14:0] _4251;
    wire [15:0] _4252;
    wire [14:0] _4244;
    wire [15:0] _4245;
    wire [15:0] _4247;
    wire [14:0] _4241;
    wire [15:0] _4242;
    wire [14:0] _4234;
    wire [15:0] _4235;
    wire [15:0] _4237;
    wire [14:0] _4231;
    wire [15:0] _4232;
    wire [14:0] _4224;
    wire [15:0] _4225;
    wire [15:0] _4227;
    wire [14:0] _4221;
    wire [15:0] _4222;
    wire [14:0] _4214;
    wire [15:0] _4215;
    wire [15:0] _4217;
    wire [14:0] _4211;
    wire [15:0] _4212;
    wire [14:0] _4204;
    wire [15:0] _4205;
    wire [15:0] _4207;
    wire [14:0] _4201;
    wire [15:0] _4202;
    wire [14:0] _4194;
    wire [15:0] _4195;
    wire [15:0] _4197;
    wire [14:0] _4191;
    wire [15:0] _4192;
    wire [14:0] _4184;
    wire [15:0] _4185;
    wire [15:0] _4187;
    wire [14:0] _4181;
    wire [15:0] _4182;
    wire [15:0] _4177;
    wire [15:0] _4178;
    wire _4179;
    wire [15:0] _4188;
    wire _4189;
    wire [15:0] _4198;
    wire _4199;
    wire [15:0] _4208;
    wire _4209;
    wire [15:0] _4218;
    wire _4219;
    wire [15:0] _4228;
    wire _4229;
    wire [15:0] _4238;
    wire _4239;
    wire [15:0] _4248;
    wire _4249;
    wire [15:0] _4258;
    wire [7:0] _4172;
    wire [6:0] _4169;
    wire [7:0] _4171;
    wire [7:0] _4173;
    wire [6:0] _4166;
    wire [7:0] _4168;
    wire [6:0] _4159;
    wire [7:0] _4161;
    wire [7:0] _4163;
    wire [6:0] _4156;
    wire [7:0] _4158;
    wire [6:0] _4149;
    wire [7:0] _4151;
    wire [7:0] _4153;
    wire [6:0] _4146;
    wire [7:0] _4148;
    wire [6:0] _4139;
    wire [7:0] _4141;
    wire [7:0] _4143;
    wire [6:0] _4136;
    wire [7:0] _4138;
    wire [6:0] _4129;
    wire [7:0] _4131;
    wire [7:0] _4133;
    wire [6:0] _4126;
    wire [7:0] _4128;
    wire [6:0] _4119;
    wire [7:0] _4121;
    wire [7:0] _4123;
    wire [6:0] _4116;
    wire [7:0] _4118;
    wire [6:0] _4109;
    wire [7:0] _4111;
    wire [7:0] _4113;
    wire [6:0] _4106;
    wire [7:0] _4108;
    wire [6:0] _4099;
    wire [7:0] _4101;
    wire [7:0] _4103;
    wire [6:0] _4096;
    wire [7:0] _4098;
    reg [7:0] _4092;
    wire _3818;
    wire [7:0] _4093;
    wire [7:0] _3817;
    wire [7:0] _4094;
    wire _4095;
    wire [7:0] _4104;
    wire _4105;
    wire [7:0] _4114;
    wire _4115;
    wire [7:0] _4124;
    wire _4125;
    wire [7:0] _4134;
    wire _4135;
    wire [7:0] _4144;
    wire _4145;
    wire [7:0] _4154;
    wire _4155;
    wire [7:0] _4164;
    wire _4165;
    wire [7:0] _4174;
    wire [15:0] _4175;
    wire _3811;
    wire [15:0] _3814;
    wire _4266;
    wire [15:0] _4268;
    wire [15:0] _4264;
    wire [15:0] _4269;
    wire [15:0] _132;
    reg [15:0] _451;
    wire _4285;
    wire _4281;
    wire _4279;
    wire _4280;
    wire _4282;
    wire _4277;
    wire _4283;
    wire _4287;
    wire _4289;
    wire _133;
    reg _3809;
    wire [15:0] _3815;
    reg [15:0] _4263;
    wire _4293;
    wire _4291;
    wire _4296;
    wire _3802;
    reg _3805;
    wire _3801;
    wire _3806;
    wire _4297;
    wire [1:0] _3797;
    wire _3799;
    wire _3800;
    wire _4299;
    wire _134;
    reg _1664;
    wire [15:0] _4306;
    wire [15:0] _4307;
    wire _4309;
    wire _4300;
    wire _4310;
    wire _4312;
    wire _4313;
    wire _4314;
    wire _4315;
    wire _4317;
    wire _4319;
    wire _135;
    reg _1011;
    wire [2:0] _137;
    wire [1:0] _1658;
    wire _1660;
    wire _1661;
    wire _1665;
    wire [15:0] _139;
    wire [15:0] _141;
    wire [15:0] _4357;
    wire [15:0] _4358;
    wire [15:0] _4359;
    wire _4361;
    wire _4332;
    wire _4333;
    wire _4335;
    wire _4336;
    wire _4337;
    wire _4338;
    wire _4340;
    wire _142;
    reg g_crc_bad;
    wire _4334;
    wire _4351;
    wire [5:0] _4349;
    wire _4350;
    wire _4352;
    wire _4353;
    wire _4354;
    wire _4355;
    wire _4356;
    wire _4344;
    wire _4342;
    wire _4341;
    wire _4343;
    wire _4345;
    wire _143;
    reg g_resid_chk;
    wire _4362;
    wire _4364;
    wire _4366;
    wire _144;
    reg _1008;
    wire _4370;
    wire _4368;
    wire _4371;
    wire _4373;
    wire _4375;
    wire _145;
    reg _1024;
    wire [15:0] _4382;
    wire [15:0] _4383;
    wire _4385;
    wire _4376;
    wire _4386;
    wire _4388;
    wire _4389;
    wire _4390;
    wire _4391;
    wire _4393;
    wire _4395;
    wire _146;
    reg _1021;
    wire [15:0] _148;
    wire [15:0] _150;
    wire [15:0] _4433;
    wire [15:0] _4434;
    wire [15:0] _4435;
    wire _4437;
    wire _4408;
    wire _4409;
    wire _4411;
    wire _4412;
    wire _4413;
    wire _4414;
    wire _4416;
    wire _151;
    reg g_crc_bad_0;
    wire _4410;
    wire _4427;
    wire _4426;
    wire _4428;
    wire _4429;
    wire _4430;
    wire _4431;
    wire _4432;
    wire _4420;
    wire _4418;
    wire _4417;
    wire _4419;
    wire _4421;
    wire _152;
    reg g_resid_chk_0;
    wire _4438;
    wire _4440;
    wire _4442;
    wire _153;
    reg _1018;
    wire [7:0] _155;
    wire [6:0] _1656;
    wire [6:0] _1655;
    wire _1657;
    wire _1653;
    wire _1651;
    wire _1649;
    wire _1647;
    wire _1645;
    wire _1643;
    wire _1641;
    wire _1640;
    wire _1642;
    wire _1644;
    wire _1646;
    wire _1648;
    wire _1650;
    wire _1652;
    wire f_flag6;
    wire [5:0] _1109;
    wire [5:0] _4497;
    wire [5:0] _4480;
    wire [5:0] _4478;
    wire [5:0] _4481;
    wire [5:0] _4474;
    wire [5:0] _4475;
    wire _4470;
    wire _4464;
    wire _4465;
    wire _4453;
    wire _4452;
    wire _4454;
    wire _4447;
    wire _4448;
    wire _4455;
    wire _4444;
    wire _4443;
    wire _4445;
    wire _4446;
    wire _4457;
    wire _156;
    reg _4451;
    wire _4466;
    wire _4463;
    wire _4467;
    wire _4460;
    wire _4461;
    wire _4272;
    wire _4270;
    wire _4271;
    wire _4273;
    reg _4276;
    wire _4458;
    wire _4459;
    wire _4462;
    wire _4468;
    wire _157;
    wire _4471;
    wire _4469;
    wire _4472;
    wire [5:0] _4483;
    reg [5:0] _4486;
    wire [5:0] f_rx_rc;
    wire _3260;
    wire _3277;
    wire _160;
    wire _3278;
    wire _3263;
    wire _3261;
    wire _4493;
    wire _4489;
    wire _4487;
    wire _4488;
    wire _4490;
    wire _4494;
    wire f_rx_push;
    wire _3262;
    wire _3264;
    wire _4476;
    wire [5:0] _4482;
    wire [5:0] _4495;
    reg [5:0] _4498;
    wire [5:0] f_rx_used;
    wire _1110;
    wire _1637;
    wire [6:0] _4518;
    wire [7:0] _4519;
    wire [3:0] _4514;
    wire [3:0] _4513;
    wire [7:0] _4515;
    wire [5:0] _4511;
    wire [7:0] _4512;
    wire [6:0] _4508;
    wire [7:0] _4509;
    wire [1:0] _3536;
    wire _3534;
    wire [1:0] _3537;
    reg [7:0] _4517;
    wire [7:0] _4520;
    wire _4506;
    wire _4505;
    wire _4504;
    wire _4503;
    wire _4502;
    wire _4501;
    wire _4500;
    wire _4499;
    wire [7:0] _4507;
    wire [7:0] _4089;
    reg [7:0] _4521;
    wire [7:0] _4522;
    wire [7:0] _163;
    reg [7:0] f_tx_sr;
    wire _1633;
    wire [7:0] _165;
    wire [7:0] _4533;
    wire [7:0] _167;
    wire _169;
    wire [7:0] _4534;
    wire [7:0] _4531;
    wire [1:0] _4528;
    wire [1:0] _4526;
    wire [1:0] _4525;
    wire [1:0] _4524;
    wire [1:0] _4523;
    reg [1:0] _4527;
    wire [1:0] _4529;
    reg [7:0] _4535;
    wire [7:0] _4536;
    wire [7:0] _170;
    reg [7:0] _454;
    wire _1629;
    wire f_tx_head_mark;
    wire _4543;
    wire _4545;
    wire _4540;
    wire _4538;
    wire _4541;
    wire _4542;
    wire _4546;
    wire _171;
    reg f_tx_last;
    wire _1850;
    wire _1849;
    wire _1851;
    wire _1852;
    wire _1853;
    wire [3:0] _1847;
    reg _1854;
    wire _1855;
    wire [15:0] _1842;
    wire _1844;
    wire [15:0] _1833;
    wire [16:0] _1834;
    wire [16:0] _1835;
    reg [16:0] _1838;
    wire _1839;
    wire _1840;
    wire [15:0] _1829;
    wire _1831;
    wire [16:0] _1822;
    wire [15:0] _1780;
    wire [16:0] _1781;
    wire [16:0] _1823;
    reg [16:0] _1826;
    wire [16:0] _1778;
    wire _1827;
    wire _1828;
    wire _1832;
    wire _1841;
    wire [15:0] _4567;
    wire [15:0] _4561;
    wire _4557;
    wire _4558;
    wire _4559;
    wire [15:0] _4562;
    wire _4554;
    wire _4555;
    wire [15:0] _4568;
    wire [15:0] _4570;
    wire [15:0] _172;
    reg [15:0] _1330;
    wire _2101;
    wire [2:0] _2103;
    wire _2098;
    wire [2:0] _2100;
    wire _2104;
    wire [2:0] _2105;
    wire _2093;
    wire [2:0] _2095;
    wire _2090;
    wire [2:0] _2092;
    wire _2096;
    wire [2:0] _2097;
    wire _2106;
    wire [2:0] _2107;
    wire _2083;
    wire [2:0] _2085;
    wire _2080;
    wire [2:0] _2082;
    wire _2086;
    wire [2:0] _2087;
    wire _2075;
    wire [2:0] _2077;
    wire [111:0] _2067;
    wire [7:0] _2071;
    wire _2072;
    wire [2:0] _2074;
    wire _2078;
    wire [2:0] _2079;
    wire _2088;
    wire [2:0] _2089;
    wire _2108;
    wire [2:0] _2109;
    reg [2:0] f_adjage3;
    wire _1957;
    wire [2:0] _1959;
    wire _1954;
    wire [2:0] _1956;
    wire _1960;
    wire [2:0] _1961;
    wire _1949;
    wire [2:0] _1951;
    wire _1946;
    wire [2:0] _1948;
    wire _1952;
    wire [2:0] _1953;
    wire _1962;
    wire [2:0] _1963;
    wire _1939;
    wire [2:0] _1941;
    wire _1936;
    wire [2:0] _1938;
    wire _1942;
    wire [2:0] _1943;
    wire _1931;
    wire [2:0] _1933;
    wire [111:0] _1923;
    wire [7:0] _1927;
    wire _1928;
    wire [2:0] _1930;
    wire _1934;
    wire [2:0] _1935;
    wire _1944;
    wire [2:0] _1945;
    wire _1964;
    wire [2:0] _1965;
    reg [2:0] f_adjage2;
    wire _1813;
    wire [2:0] _1815;
    wire _1810;
    wire [2:0] _1812;
    wire _1816;
    wire [2:0] _1817;
    wire _1805;
    wire [2:0] _1807;
    wire _1802;
    wire [2:0] _1804;
    wire _1808;
    wire [2:0] _1809;
    wire _1818;
    wire [2:0] _1819;
    wire _1795;
    wire [2:0] _1797;
    wire _1792;
    wire [2:0] _1794;
    wire _1798;
    wire [2:0] _1799;
    wire _1787;
    wire [2:0] _1789;
    wire [111:0] _1779;
    wire [7:0] _1783;
    wire _1784;
    wire [2:0] _1786;
    wire _1790;
    wire [2:0] _1791;
    wire _1800;
    wire [2:0] _1801;
    wire _1820;
    wire [2:0] _1821;
    reg [2:0] f_adjage1;
    wire [2:0] _1583;
    wire [2:0] _1580;
    wire _4572;
    wire [2:0] _4574;
    wire _4571;
    wire [2:0] _4575;
    wire [2:0] _173;
    reg [2:0] f_tage0;
    wire _1575;
    wire _1576;
    wire _1570;
    wire _1577;
    wire _1578;
    wire [2:0] _1581;
    wire _1567;
    wire _1568;
    wire _1566;
    wire _1569;
    wire [2:0] _1584;
    wire _1563;
    wire _1564;
    wire [2:0] _1585;
    wire _1561;
    wire [2:0] _1586;
    wire [2:0] _1557;
    wire [2:0] _1554;
    wire _4577;
    wire [2:0] _4579;
    wire _4576;
    wire [2:0] _4580;
    wire [2:0] _174;
    reg [2:0] f_tage1;
    wire _1549;
    wire _1550;
    wire _1544;
    wire _1551;
    wire _1552;
    wire [2:0] _1555;
    wire _1541;
    wire _1542;
    wire _1540;
    wire _1543;
    wire [2:0] _1558;
    wire _1537;
    wire _1538;
    wire [2:0] _1559;
    wire _1535;
    wire [2:0] _1560;
    wire _1587;
    wire [2:0] _1588;
    wire [2:0] _1529;
    wire [2:0] _1526;
    wire _4582;
    wire [2:0] _4584;
    wire _4581;
    wire [2:0] _4585;
    wire [2:0] _175;
    reg [2:0] f_tage2;
    wire _1521;
    wire _1522;
    wire _1516;
    wire _1523;
    wire _1524;
    wire [2:0] _1527;
    wire _1513;
    wire _1514;
    wire _1512;
    wire _1515;
    wire [2:0] _1530;
    wire _1509;
    wire _1510;
    wire [2:0] _1531;
    wire _1507;
    wire [2:0] _1532;
    wire [2:0] _1503;
    wire [2:0] _1500;
    wire _4587;
    wire [2:0] _4589;
    wire _4586;
    wire [2:0] _4590;
    wire [2:0] _176;
    reg [2:0] f_tage3;
    wire _1495;
    wire _1496;
    wire _1490;
    wire _1497;
    wire _1498;
    wire [2:0] _1501;
    wire _1487;
    wire _1488;
    wire _1486;
    wire _1489;
    wire [2:0] _1504;
    wire _1483;
    wire _1484;
    wire [2:0] _1505;
    wire _1481;
    wire [2:0] _1506;
    wire _1533;
    wire [2:0] _1534;
    wire _1589;
    wire [2:0] _1590;
    wire [2:0] _1473;
    wire [2:0] _1470;
    wire _4592;
    wire [2:0] _4594;
    wire _4591;
    wire [2:0] _4595;
    wire [2:0] _177;
    reg [2:0] f_tage4;
    wire _1465;
    wire _1466;
    wire _1460;
    wire _1467;
    wire _1468;
    wire [2:0] _1471;
    wire _1457;
    wire _1458;
    wire _1456;
    wire _1459;
    wire [2:0] _1474;
    wire _1453;
    wire _1454;
    wire [2:0] _1475;
    wire _1451;
    wire [2:0] _1476;
    wire [2:0] _1447;
    wire [2:0] _1444;
    wire _4597;
    wire [2:0] _4599;
    wire _4596;
    wire [2:0] _4600;
    wire [2:0] _178;
    reg [2:0] f_tage5;
    wire _1439;
    wire _1440;
    wire _1434;
    wire _1441;
    wire _1442;
    wire [2:0] _1445;
    wire _1431;
    wire _1432;
    wire _1430;
    wire _1433;
    wire [2:0] _1448;
    wire _1427;
    wire _1428;
    wire [2:0] _1449;
    wire _1425;
    wire [2:0] _1450;
    wire _1477;
    wire [2:0] _1478;
    wire [2:0] _1419;
    wire [2:0] _1416;
    wire _4602;
    wire [2:0] _4604;
    wire _4601;
    wire [2:0] _4605;
    wire [2:0] _179;
    reg [2:0] f_tage6;
    wire _1411;
    wire _1412;
    wire _1406;
    wire _1413;
    wire _1414;
    wire [2:0] _1417;
    wire _1403;
    wire _1404;
    wire _1402;
    wire _1405;
    wire [2:0] _1420;
    wire _1399;
    wire _1400;
    wire [2:0] _1421;
    wire _1397;
    wire [2:0] _1422;
    wire [2:0] _1393;
    wire [2:0] _1390;
    wire _4607;
    wire [2:0] _4609;
    wire _4606;
    wire [2:0] _4610;
    wire [2:0] _180;
    reg [2:0] f_tage7;
    wire _1371;
    wire _1372;
    wire _1366;
    wire _1373;
    wire _1388;
    wire [2:0] _1391;
    wire _1363;
    wire _1364;
    wire _1362;
    wire _1365;
    wire [2:0] _1394;
    wire _1359;
    wire _1360;
    wire [2:0] _1395;
    wire _4613;
    wire [127:0] _4614;
    wire _4611;
    wire [127:0] _4615;
    wire [127:0] _181;
    reg [127:0] _1285;
    wire _1348;
    wire _1349;
    wire [127:0] _1350;
    wire _4618;
    wire [127:0] _4619;
    wire _4616;
    wire [127:0] _4620;
    wire [127:0] _182;
    reg [127:0] _1282;
    wire _1344;
    wire _1345;
    wire [127:0] _1346;
    wire _4623;
    wire [127:0] _4624;
    wire _4621;
    wire [127:0] _4625;
    wire [127:0] _183;
    reg [127:0] _1279;
    wire _1340;
    wire _1341;
    wire [127:0] _1342;
    wire _5959;
    wire _5960;
    wire _5958;
    wire _5961;
    wire _5953;
    wire [127:0] _185;
    wire [7:0] _5949;
    wire [3:0] _5946;
    wire _5948;
    wire [7:0] _5950;
    wire [7:0] _5944;
    wire [3:0] _5941;
    wire _5943;
    wire [7:0] _5945;
    wire [7:0] _5939;
    wire [3:0] _5937;
    wire [3:0] _5936;
    wire _5938;
    wire [7:0] _5940;
    wire [7:0] _5934;
    wire [3:0] _5932;
    wire [3:0] _5931;
    wire _5933;
    wire [7:0] _5935;
    wire [7:0] _5929;
    wire [3:0] _5927;
    wire [3:0] _5926;
    wire _5928;
    wire [7:0] _5930;
    wire [7:0] _5924;
    wire [3:0] _5922;
    wire [3:0] _5921;
    wire _5923;
    wire [7:0] _5925;
    wire [7:0] _5919;
    wire [3:0] _5917;
    wire [3:0] _5916;
    wire _5918;
    wire [7:0] _5920;
    wire [7:0] _5914;
    wire [3:0] _5912;
    wire [3:0] _5911;
    wire _5913;
    wire [7:0] _5915;
    wire [7:0] _5909;
    wire [3:0] _5906;
    wire _5908;
    wire [7:0] _5910;
    wire [7:0] _5904;
    wire [3:0] _5902;
    wire [3:0] _5901;
    wire _5903;
    wire [7:0] _5905;
    wire [7:0] _5899;
    wire [3:0] _5897;
    wire [3:0] _5896;
    wire _5898;
    wire [7:0] _5900;
    wire [7:0] _5894;
    wire [3:0] _5892;
    wire [3:0] _5891;
    wire _5893;
    wire [7:0] _5895;
    wire [7:0] _5889;
    wire [3:0] _5887;
    wire [3:0] _5886;
    wire _5888;
    wire [7:0] _5890;
    wire [7:0] _5884;
    wire [3:0] _5882;
    wire [3:0] _5881;
    wire _5883;
    wire [7:0] _5885;
    wire [7:0] _5879;
    wire [3:0] _5877;
    wire [3:0] _5876;
    wire _5878;
    wire [7:0] _5880;
    wire [7:0] _187;
    wire [7:0] _4633;
    wire [7:0] _188;
    reg [7:0] _4632;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _4640;
    wire [7:0] _190;
    reg [7:0] f_pkt_wd1;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _4647;
    wire [7:0] _192;
    reg [7:0] f_pkt_wd0;
    reg [7:0] _5874;
    wire [7:0] _5873;
    wire [3:0] _5870;
    wire _5872;
    wire [7:0] _5875;
    wire [127:0] _5951;
    wire [127:0] _5952;
    reg [127:0] _5954[0:255];
    wire [1:0] _5867;
    wire [5:0] _194;
    wire [5:0] _4660;
    wire [5:0] _4659;
    wire [5:0] _4658;
    wire [5:0] _4657;
    reg [5:0] _4661;
    wire _4662;
    wire _4663;
    wire [5:0] _4664;
    wire [5:0] _196;
    wire [5:0] _4651;
    wire [5:0] _197;
    reg [5:0] _4650;
    wire [1:0] f_policy;
    wire _4654;
    wire [5:0] _4655;
    wire [5:0] _4656;
    wire [5:0] _4665;
    wire _4652;
    wire [5:0] _4666;
    wire [5:0] _4667;
    wire [5:0] _198;
    reg [5:0] _2274;
    wire [7:0] _5868;
    wire [12:0] _4671;
    wire [12:0] _4669;
    wire [12:0] _4672;
    wire [12:0] _199;
    reg [12:0] f_sw_cnt;
    wire [7:0] _5865;
    wire [7:0] _201;
    reg [11:0] _5088;
    wire [11:0] _5085;
    wire [11:0] _4676;
    wire [11:0] _4677;
    wire [11:0] _202;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _5086;
    wire [11:0] _5082;
    wire [11:0] _4681;
    wire [11:0] _4682;
    wire [11:0] _203;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _5083;
    wire [11:0] _4686;
    wire [11:0] _204;
    reg [11:0] _4685;
    wire [11:0] _5084;
    wire [11:0] _5087;
    wire _2470;
    wire _4751;
    wire _4752;
    wire _4748;
    wire _4749;
    wire _4753;
    wire _4755;
    wire _4628;
    wire [11:0] _206;
    wire [12:0] _2395;
    wire _2398;
    wire _2399;
    wire _208;
    wire _4690;
    wire _209;
    reg _4689;
    wire _4744;
    wire _4745;
    wire _210;
    reg _464;
    wire _4746;
    wire _211;
    wire _2400;
    wire _2401;
    wire _4626;
    wire _213;
    wire _4627;
    wire _4629;
    wire _4757;
    wire _4759;
    wire _214;
    reg _4742;
    wire _4737;
    wire _4738;
    wire _4714;
    wire _4715;
    wire _4716;
    wire _4739;
    wire f_pkt_gh;
    wire _5859;
    wire _5857;
    wire _4709;
    wire _4704;
    wire _5839;
    wire _5840;
    wire _5841;
    wire [1:0] _5844;
    wire _5832;
    wire _5833;
    wire _5834;
    wire _5835;
    wire [1:0] _5837;
    wire [2:0] _5818;
    wire [2:0] _5815;
    wire _5811;
    wire _5809;
    wire _5810;
    wire _5812;
    wire [2:0] _5816;
    wire _5807;
    wire [2:0] _5819;
    wire _5820;
    wire [2:0] _5801;
    wire _5797;
    wire _5795;
    wire _5796;
    wire _5798;
    wire [2:0] _5802;
    wire _5793;
    wire [2:0] _5804;
    wire _5805;
    wire _5821;
    wire _5822;
    wire _5823;
    wire _5789;
    wire _5787;
    wire _5790;
    wire [15:0] _5782;
    wire _5783;
    wire _5780;
    wire _5784;
    wire _5778;
    wire _5779;
    wire _5785;
    wire _5791;
    wire _5824;
    wire [1:0] _5826;
    wire [1:0] _5828;
    wire [1:0] _5774;
    wire _5768;
    wire [1:0] _5770;
    wire [1:0] _5772;
    wire [1:0] _5775;
    wire _4790;
    wire _4791;
    wire _215;
    reg _4762;
    wire _4803;
    wire _4801;
    wire _4802;
    reg _4804;
    wire _4805;
    wire _4806;
    wire _4798;
    wire _4795;
    wire _4792;
    wire _4793;
    wire _4796;
    wire _4797;
    wire _4799;
    wire _4807;
    wire _4809;
    wire _4811;
    wire _4813;
    wire _4815;
    wire _216;
    reg f_lane0_out;
    wire _699;
    wire _700;
    wire _693;
    wire _694;
    wire _690;
    wire _218;
    wire _687;
    wire _688;
    wire _689;
    wire _691;
    wire _695;
    wire _696;
    wire _701;
    wire [1:0] _5777;
    wire _663;
    wire _660;
    wire [13:0] _651;
    wire [15:0] _652;
    wire [14:0] _648;
    wire [15:0] _649;
    wire [15:0] _653;
    wire [14:0] _645;
    wire [15:0] _646;
    wire _643;
    wire [15:0] _654;
    reg [15:0] _657;
    wire _658;
    wire _642;
    wire _659;
    wire _634;
    wire [17:0] _611;
    wire [18:0] _607;
    wire [18:0] _605;
    reg [18:0] _608;
    wire _609;
    wire _610;
    wire [18:0] _612;
    wire [17:0] _603;
    wire _601;
    wire _602;
    wire [18:0] _604;
    wire _613;
    wire [17:0] _598;
    wire _593;
    wire _592;
    wire _594;
    wire [16:0] _588;
    wire _581;
    wire [1:0] _582;
    wire [3:0] _583;
    wire [7:0] _584;
    wire [15:0] _585;
    wire [16:0] _586;
    wire [16:0] _579;
    wire [16:0] _587;
    wire _571;
    wire _5764;
    wire _5761;
    wire _5762;
    wire _5763;
    wire _637;
    wire _638;
    wire [15:0] _578;
    wire [15:0] _5747;
    wire [15:0] _5748;
    wire [15:0] _5749;
    wire [15:0] _5751;
    wire [15:0] _5753;
    wire _4847;
    wire [16:0] _4839;
    reg [16:0] _4842;
    wire [16:0] _4834;
    wire [16:0] _4833;
    wire [16:0] _4835;
    reg [16:0] _4838;
    wire [7:0] _220;
    wire [8:0] _4851;
    wire [7:0] _4853;
    wire [7:0] _4854;
    wire [7:0] _4855;
    wire [7:0] _4857;
    wire [7:0] _221;
    reg [7:0] _4824;
    wire [8:0] _4850;
    wire [8:0] _4852;
    wire _4858;
    wire _4859;
    wire _4860;
    wire _4862;
    wire _222;
    reg g_extra;
    wire [16:0] _4843;
    wire [16:0] _4829;
    wire _4844;
    wire _4827;
    wire _4826;
    wire _4828;
    wire _4845;
    wire _4848;
    wire _4825;
    wire _4849;
    wire [15:0] _5755;
    wire _4820;
    wire _5744;
    wire _5737;
    wire _2318;
    wire _2311;
    wire [2:0] _224;
    wire [2:0] _5726;
    wire [2:0] _5727;
    wire [2:0] _5722;
    wire _5718;
    wire _5716;
    wire _5717;
    wire _5719;
    wire [2:0] _5723;
    wire _5714;
    wire [2:0] _5728;
    wire [2:0] _5729;
    wire [2:0] _5708;
    wire [2:0] _5709;
    wire [2:0] _5704;
    wire _5700;
    wire _5698;
    wire _5699;
    wire _5701;
    wire [2:0] _5705;
    wire _5696;
    wire [2:0] _5710;
    wire [7:0] _4878;
    wire [7:0] _4879;
    wire [7:0] _225;
    reg [7:0] g_lim;
    wire [15:0] _1039;
    wire [15:0] _227;
    wire [14:0] _4380;
    wire [15:0] _4381;
    wire [15:0] _4880;
    wire [15:0] _4881;
    wire [15:0] _4882;
    wire [15:0] _4884;
    wire [15:0] _228;
    reg [15:0] g_sr;
    wire [3:0] _4870;
    wire [3:0] _230;
    wire _4871;
    wire [3:0] _4872;
    wire [7:0] _4874;
    wire [7:0] _4868;
    wire [7:0] _4875;
    wire [15:0] _4876;
    wire _4877;
    wire _4905;
    wire [5:0] _4891;
    wire _4892;
    wire [9:0] _4887;
    wire _4889;
    wire _4885;
    wire _232;
    wire _4886;
    wire _4890;
    wire _4893;
    wire _4895;
    wire _4896;
    wire _4897;
    wire _4898;
    wire _4899;
    wire _4901;
    wire _4903;
    wire _233;
    reg g_len_cap;
    wire _4906;
    wire _4908;
    wire _234;
    reg g_len_known;
    wire [15:0] _1040;
    wire [15:0] _5688;
    wire [15:0] _5689;
    wire [15:0] _5690;
    wire _5663;
    wire _4786;
    wire _4785;
    wire _4784;
    wire _4783;
    wire _4782;
    wire _4781;
    wire _4780;
    wire _4776;
    wire _4775;
    wire _4774;
    wire _4773;
    wire _4772;
    wire _4771;
    wire _4770;
    wire _4919;
    wire _4921;
    wire _4923;
    wire _235;
    reg _4708;
    wire [7:0] _4927;
    wire [7:0] _236;
    reg [7:0] _4926;
    wire [7:0] _237;
    wire _4763;
    wire _4764;
    wire [7:0] _4765;
    wire _238;
    wire _2316;
    wire [5:0] _5564;
    wire [5:0] _5562;
    wire [5:0] _5565;
    wire _1112;
    wire _3891;
    wire _3888;
    wire _240;
    wire _3889;
    wire _5558;
    wire _1222;
    wire _1223;
    wire _1216;
    wire [2:0] _1210;
    wire _1205;
    wire g_tx_bit;
    wire _1206;
    wire _1207;
    wire _1208;
    wire [2:0] _1211;
    wire _1213;
    wire _1214;
    wire _1179;
    wire _1215;
    wire _1217;
    reg _1220;
    wire _1172;
    wire [5:0] _1163;
    wire _1164;
    wire _1165;
    wire [9:0] _1159;
    wire _1161;
    wire _1162;
    wire _1166;
    wire _5546;
    wire _5547;
    wire _5548;
    wire [1:0] _5551;
    wire _5539;
    wire _5540;
    wire _5541;
    wire _5542;
    wire [1:0] _5544;
    wire [2:0] _5525;
    wire [2:0] _5522;
    wire _5518;
    wire _5516;
    wire _5517;
    wire _5519;
    wire [2:0] _5523;
    wire _5514;
    wire [2:0] _5526;
    wire _5527;
    wire [2:0] _5508;
    wire _5504;
    wire _5502;
    wire _5503;
    wire _5505;
    wire [2:0] _5509;
    wire _5500;
    wire [2:0] _5511;
    wire _5512;
    wire _5528;
    wire _5529;
    wire _5530;
    wire _5496;
    wire _5494;
    wire _5497;
    wire [15:0] _5489;
    wire _5490;
    wire _5487;
    wire _5491;
    wire _5485;
    wire _5486;
    wire _5492;
    wire _5498;
    wire _5531;
    wire [1:0] _5533;
    wire [1:0] _5535;
    wire [1:0] _5481;
    wire _5475;
    wire [1:0] _5477;
    wire [1:0] _5479;
    wire [1:0] _5482;
    wire _4958;
    wire _4959;
    wire _241;
    reg _4930;
    wire _4971;
    wire _4969;
    wire _4970;
    reg _4972;
    wire _4973;
    wire _4974;
    wire _4966;
    wire _4963;
    wire _4960;
    wire _4961;
    wire _4964;
    wire _4965;
    wire _4967;
    wire _4975;
    wire _4977;
    wire _4979;
    wire _4981;
    wire _4983;
    wire _242;
    reg f_lane1_out;
    wire _954;
    wire _955;
    wire _918;
    wire _915;
    wire [13:0] _906;
    wire [15:0] _907;
    wire [14:0] _903;
    wire [15:0] _904;
    wire [15:0] _908;
    wire [14:0] _900;
    wire [15:0] _901;
    wire _898;
    wire [15:0] _909;
    reg [15:0] _912;
    wire _913;
    wire _897;
    wire _914;
    wire _889;
    wire [17:0] _866;
    wire [18:0] _860;
    reg [18:0] _863;
    wire _864;
    wire _865;
    wire [18:0] _867;
    wire [17:0] _858;
    wire _856;
    wire _857;
    wire [18:0] _859;
    wire _868;
    wire [17:0] _853;
    wire _848;
    wire _847;
    wire _849;
    wire [16:0] _843;
    wire _836;
    wire [1:0] _837;
    wire [3:0] _838;
    wire [7:0] _839;
    wire [15:0] _840;
    wire [16:0] _841;
    wire [16:0] _834;
    wire [16:0] _842;
    wire _827;
    wire _5471;
    wire _5468;
    wire _5469;
    wire _5470;
    wire _892;
    wire _893;
    wire [15:0] _833;
    wire [15:0] _5454;
    wire [15:0] _5455;
    wire [15:0] _5456;
    wire [15:0] _5458;
    wire [15:0] _5460;
    wire _5015;
    wire [16:0] _5007;
    reg [16:0] _5010;
    wire [16:0] _5001;
    wire [16:0] _5003;
    reg [16:0] _5006;
    wire [7:0] _244;
    wire [8:0] _5019;
    wire [7:0] _5021;
    wire [7:0] _5022;
    wire [7:0] _5023;
    wire [7:0] _5025;
    wire [7:0] _245;
    reg [7:0] _4992;
    wire [8:0] _5018;
    wire [8:0] _5020;
    wire _5026;
    wire _5027;
    wire _5028;
    wire _5030;
    wire _246;
    reg g_extra_0;
    wire [16:0] _5011;
    wire [16:0] _4997;
    wire _5012;
    wire _4995;
    wire _4994;
    wire _4996;
    wire _5013;
    wire _5016;
    wire _4993;
    wire _5017;
    wire [15:0] _5462;
    wire _4988;
    wire _5451;
    wire _5444;
    wire _2334;
    wire _2327;
    wire [2:0] _248;
    wire [2:0] _5433;
    wire [2:0] _5434;
    wire [2:0] _5429;
    wire _5425;
    wire _5423;
    wire _5424;
    wire _5426;
    wire [2:0] _5430;
    wire _5421;
    wire [2:0] _5435;
    wire [2:0] _5436;
    wire [2:0] _5415;
    wire [2:0] _5416;
    wire [2:0] _5411;
    wire _5407;
    wire _5405;
    wire _5406;
    wire _5408;
    wire [2:0] _5412;
    wire _5403;
    wire [2:0] _5417;
    wire [7:0] _5046;
    wire [7:0] _5047;
    wire [7:0] _249;
    reg [7:0] g_lim_0;
    wire [15:0] _1155;
    wire [15:0] _251;
    wire [14:0] _4304;
    wire [15:0] _4305;
    wire [15:0] _5048;
    wire [15:0] _5049;
    wire [15:0] _5050;
    wire [15:0] _5052;
    wire [15:0] _252;
    reg [15:0] g_sr_0;
    wire [3:0] _5038;
    wire [3:0] _254;
    wire _5039;
    wire [3:0] _5040;
    wire [7:0] _5042;
    wire [5:0] _256;
    wire [7:0] _5036;
    wire [7:0] _5043;
    wire [15:0] _5044;
    wire _5045;
    wire _5073;
    wire [5:0] _5059;
    wire _5060;
    wire [9:0] _5055;
    wire _5057;
    wire _5053;
    wire _258;
    wire _5054;
    wire _5058;
    wire _5061;
    wire _5063;
    wire _5064;
    wire _5065;
    wire _5066;
    wire _5067;
    wire _5069;
    wire _5071;
    wire _259;
    reg g_len_cap_0;
    wire _5074;
    wire _5076;
    wire _260;
    reg g_len_known_0;
    wire [15:0] _1156;
    wire [15:0] _5395;
    wire [15:0] _5396;
    wire [15:0] _5397;
    wire _5370;
    wire _4954;
    wire _4953;
    wire _4952;
    wire _4951;
    wire _4950;
    wire _4949;
    wire _4948;
    wire _4944;
    wire _4943;
    wire _4942;
    wire _4941;
    wire _4940;
    wire _4939;
    wire _4938;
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
    wire [3:0] _5090;
    wire [3:0] _261;
    reg [3:0] _470;
    reg [7:0] _487;
    wire _4735;
    wire _4736;
    wire _2487;
    wire _2488;
    wire [12:0] _2482;
    wire [11:0] _263;
    wire [12:0] _2481;
    wire [12:0] f_pkt_addr1;
    wire _2484;
    wire _2485;
    wire [11:0] _265;
    wire [11:0] _5103;
    wire [11:0] _5104;
    wire [11:0] _5101;
    wire _5099;
    wire [11:0] _5102;
    wire _2476;
    wire f_pkt_wr1;
    wire _5092;
    wire _5094;
    wire _5096;
    wire _266;
    reg f_pkt_wv1;
    wire _2458;
    wire _2478;
    wire _2453;
    wire f_pkt_push1;
    wire _2479;
    wire f_pkt_acc1;
    wire [11:0] _5105;
    wire [11:0] _5107;
    wire [11:0] _267;
    reg [11:0] _457;
    wire _2480;
    wire _2486;
    wire _2489;
    wire _4732;
    wire _4727;
    wire _2355;
    wire _5115;
    wire _5117;
    wire _268;
    reg _4721;
    wire _4717;
    wire _4718;
    wire _4722;
    wire _4723;
    wire _4728;
    wire _4733;
    wire f_pkt_tx_req1;
    wire _5080;
    wire _5141;
    wire [6:0] _446;
    wire _5121;
    wire [6:0] _270;
    wire _5119;
    wire _5122;
    wire [6:0] _5124;
    wire [6:0] _5125;
    wire [6:0] _271;
    reg [6:0] _448;
    wire [12:0] _2397;
    wire _2511;
    wire _2512;
    wire [12:0] _2506;
    wire [11:0] _273;
    wire [12:0] _2505;
    wire [12:0] f_pkt_addr0;
    wire _2508;
    wire _2509;
    wire [11:0] _275;
    wire [11:0] _5131;
    wire [11:0] _5128;
    wire _5126;
    wire [11:0] _5129;
    wire [11:0] _5132;
    wire [11:0] _5134;
    wire [11:0] _276;
    reg [11:0] _460;
    wire _2504;
    wire _2510;
    wire _2513;
    wire [1:0] _5137;
    wire [1:0] _5139;
    wire [1:0] _277;
    reg [1:0] _2474;
    wire _2500;
    wire f_pkt_wr0;
    wire _2498;
    wire _2502;
    wire _2493;
    wire f_pkt_push0;
    wire _2503;
    wire f_pkt_acc0;
    wire _5143;
    wire _5145;
    wire _278;
    reg f_pkt_wv0;
    wire _4712;
    wire _4713;
    wire _5077;
    wire _5078;
    wire _5079;
    wire f_pkt_g1;
    wire _5146;
    wire _5148;
    wire _5150;
    wire _279;
    reg _4731;
    wire [7:0] _5154;
    wire [7:0] _280;
    reg [7:0] _5153;
    wire [7:0] _281;
    wire _4083;
    wire _4084;
    wire [8:0] _4081;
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
    wire _3927;
    wire _3928;
    reg [8:0] _3929;
    wire _3921;
    wire _3922;
    reg [8:0] _3923;
    wire _3915;
    wire _3916;
    reg [8:0] _3917;
    wire _3909;
    wire _3910;
    reg [8:0] _3911;
    wire _3903;
    wire _3904;
    reg [8:0] _3905;
    wire [4:0] _5156;
    wire [4:0] _5157;
    wire [4:0] _282;
    reg [4:0] _3895;
    wire _3897;
    wire _3898;
    wire _5164;
    wire [7:0] _5165;
    wire [7:0] _5163;
    wire [7:0] _5166;
    wire [7:0] _283;
    reg [7:0] _5162;
    wire [7:0] _5267;
    wire [7:0] _5174;
    wire [7:0] _5172;
    wire [7:0] _5175;
    wire [7:0] _5176;
    wire [7:0] _284;
    reg [7:0] _5171;
    wire _3871;
    wire [7:0] _3873;
    wire _3869;
    wire [7:0] _3870;
    wire [7:0] _3874;
    wire [1:0] _3864;
    wire [7:0] _3866;
    wire [1:0] _3862;
    wire [7:0] _3863;
    wire [7:0] _3867;
    wire [2:0] _3857;
    wire [7:0] _3859;
    wire [2:0] _3855;
    wire [7:0] _3856;
    wire [7:0] _3860;
    wire [3:0] _3850;
    wire [7:0] _3852;
    wire [3:0] _3848;
    wire [7:0] _3849;
    wire [7:0] _3853;
    wire [4:0] _3843;
    wire [7:0] _3845;
    wire [4:0] _3841;
    wire [7:0] _3842;
    wire [7:0] _3846;
    wire [5:0] _3836;
    wire [7:0] _3838;
    wire [5:0] _3834;
    wire [7:0] _3835;
    wire [7:0] _3839;
    wire [6:0] _3829;
    wire [7:0] _3831;
    wire [6:0] _3827;
    wire [7:0] _3828;
    wire [7:0] _3832;
    wire _5180;
    wire _5182;
    wire _5178;
    wire _5184;
    wire _5185;
    wire _285;
    reg f_rx_msb;
    wire [7:0] _3825;
    wire [3:0] _3820;
    wire [2:0] _3821;
    reg [7:0] _3875;
    wire [3:0] _5229;
    wire [3:0] _5228;
    wire [7:0] _5230;
    wire [1:0] _5226;
    wire [5:0] _5225;
    wire [7:0] _5227;
    wire _5223;
    wire [6:0] _5222;
    wire [7:0] _5224;
    reg [7:0] _5231;
    wire [3:0] _5219;
    wire [3:0] _5218;
    wire [7:0] _5220;
    wire [5:0] _5216;
    wire [1:0] _5215;
    wire [7:0] _5217;
    wire [6:0] _5213;
    reg [7:0] _5210;
    wire [3:0] _5203;
    wire [7:0] _5204;
    wire [5:0] _5199;
    wire [7:0] _5200;
    wire [6:0] _5195;
    wire [7:0] _5196;
    wire _5193;
    wire [7:0] _5197;
    wire _5192;
    wire [7:0] _5201;
    wire _5191;
    wire [7:0] _5205;
    wire [7:0] _5211;
    wire _5212;
    wire [7:0] _5214;
    reg [7:0] _5221;
    reg [7:0] _5232;
    wire [7:0] _5233;
    wire [7:0] _286;
    reg [7:0] f_rx_sr;
    wire [7:0] _3876;
    reg [7:0] f_eng_d;
    wire _5173;
    wire _5262;
    wire _5167;
    wire _5168;
    wire _5260;
    wire [3:0] _5249;
    wire [1:0] _5189;
    wire [4:0] _288;
    wire [2:0] _5186;
    wire _5187;
    wire [1:0] _5190;
    reg [4:0] _5246;
    wire [4:0] _5241;
    wire [4:0] _5247;
    wire _5248;
    wire [3:0] _5251;
    wire _5237;
    wire [3:0] _5239;
    wire _5235;
    wire [3:0] _5252;
    wire _5234;
    wire [3:0] _5253;
    wire [3:0] _5254;
    wire [3:0] _289;
    reg [3:0] f_rx_n;
    wire _2222;
    wire _2223;
    wire [2:0] _2213;
    wire [2:0] _2212;
    wire [2:0] _2211;
    wire [2:0] _2210;
    reg [2:0] f_w_rx_pin;
    wire _2215;
    wire _2209;
    wire f_partial;
    wire _2217;
    wire _2224;
    wire [1:0] _2202;
    wire [1:0] _2201;
    wire [1:0] _2200;
    wire [1:0] _2199;
    reg [1:0] f_w_rx_op;
    wire [1:0] f_a_rx_op;
    wire _2207;
    wire _2208;
    wire _2225;
    reg f_eng_push;
    wire _2234;
    wire _2231;
    wire _2232;
    wire _2230;
    wire _2233;
    wire _2235;
    wire _5263;
    wire _291;
    reg _5257;
    wire _292;
    wire _5258;
    wire _293;
    wire _5265;
    wire _294;
    reg f_eng_wait;
    wire [7:0] _5266;
    wire [7:0] _5268;
    wire [7:0] _5269;
    wire [7:0] _295;
    wire [7:0] _296;
    wire [8:0] _3884;
    wire [7:0] _298;
    wire _300;
    wire [8:0] _3883;
    wire [8:0] _3885;
    reg [8:0] _3899;
    wire [4:0] _5275;
    wire _5272;
    wire _2336;
    wire _2337;
    wire _2338;
    wire _2339;
    wire _2320;
    wire _2321;
    wire _2322;
    wire _2323;
    wire _2340;
    wire _2305;
    wire [1:0] _2300;
    wire [1:0] _2298;
    wire [1:0] _2297;
    wire [1:0] _2296;
    wire [1:0] _2295;
    reg [1:0] _2299;
    wire [1:0] f_a_tx_op;
    wire _2303;
    wire _2306;
    wire _5270;
    wire _5271;
    wire _301;
    wire _5273;
    wire [4:0] _5276;
    wire [4:0] _302;
    reg [4:0] _3882;
    reg [8:0] _4086;
    wire [7:0] _4087;
    wire _4931;
    wire _4932;
    wire [7:0] _4933;
    wire _303;
    wire _2332;
    wire _2330;
    wire _2331;
    wire _2333;
    wire [7:0] _4935;
    wire [6:0] _5283;
    wire [7:0] _5284;
    wire [6:0] _5281;
    wire [7:0] _5282;
    wire [7:0] _5285;
    wire [7:0] _5286;
    wire [7:0] _5287;
    wire [7:0] _5288;
    wire [7:0] _5289;
    wire [7:0] _5277;
    wire [7:0] _5278;
    wire [7:0] _5279;
    wire [7:0] _5280;
    wire [7:0] _5290;
    wire [7:0] _304;
    reg [7:0] g_byte;
    wire [7:0] _4936;
    wire _4937;
    wire [7:0] _4945;
    wire _306;
    wire [7:0] _4946;
    wire _4947;
    wire [2:0] _5298;
    wire [2:0] _5299;
    wire [2:0] _5300;
    wire [2:0] _5301;
    wire [2:0] _5302;
    wire [2:0] _5292;
    wire [2:0] _5293;
    wire [2:0] _5294;
    wire [2:0] _5295;
    wire [2:0] _5296;
    wire [2:0] _5303;
    wire [2:0] _5305;
    wire [2:0] _307;
    reg [2:0] g_bitpos;
    reg _4955;
    wire _309;
    wire [31:0] _311;
    wire [30:0] _5358;
    wire [31:0] _5360;
    wire _5351;
    wire _5352;
    wire [31:0] _5354;
    wire [30:0] _5348;
    wire [31:0] _5350;
    wire [31:0] _5355;
    wire [5:0] _313;
    wire [5:0] _5344;
    wire _5345;
    wire _5346;
    wire [9:0] _5339;
    wire _5341;
    wire _5342;
    wire _315;
    wire _5338;
    wire _5343;
    wire _5347;
    wire [31:0] _5356;
    wire [31:0] _5357;
    wire [5:0] _317;
    wire [5:0] _5315;
    wire [5:0] _5316;
    wire [5:0] _5317;
    wire [5:0] _5318;
    wire [5:0] _5309;
    wire [5:0] _5310;
    wire [5:0] _5311;
    wire [5:0] _5312;
    wire [5:0] _5313;
    wire [5:0] _5319;
    wire [5:0] _5320;
    wire [5:0] _5322;
    wire [5:0] _318;
    reg [5:0] g_left;
    wire _1201;
    wire _1202;
    wire _4324;
    wire _4323;
    wire _4325;
    wire _4326;
    wire [31:0] _5361;
    wire _1143;
    wire [31:0] _5362;
    wire [31:0] _5363;
    wire [31:0] _320;
    wire _5329;
    wire _5330;
    wire [31:0] _5332;
    wire [30:0] _5326;
    wire [31:0] _5328;
    wire [31:0] _5333;
    wire [30:0] _5323;
    wire [31:0] _5325;
    wire [31:0] _5334;
    wire [31:0] _5335;
    wire [31:0] _5336;
    wire [31:0] _5337;
    wire [31:0] _5364;
    wire [31:0] _5365;
    wire [31:0] _5367;
    wire [31:0] _321;
    reg [31:0] g_crc;
    wire _4330;
    wire _4331;
    wire _4956;
    wire _4957;
    wire _5368;
    wire _5369;
    wire _5371;
    wire _5373;
    wire _322;
    reg g_last;
    wire _994;
    wire _991;
    wire _995;
    wire _5375;
    wire _5376;
    wire _5377;
    wire _5379;
    wire _323;
    reg g_prev;
    wire _988;
    wire _5380;
    wire _5381;
    wire _324;
    reg _984;
    wire _980;
    wire _5383;
    wire _5385;
    wire _5387;
    wire _325;
    reg _978;
    wire _974;
    wire _975;
    wire _979;
    wire _981;
    wire _985;
    wire _973;
    wire _989;
    wire _996;
    wire _997;
    wire _998;
    wire [15:0] _5398;
    wire [15:0] _5389;
    wire [15:0] _5390;
    wire [15:0] _5391;
    wire [15:0] _5392;
    wire [15:0] _5393;
    wire [15:0] _5399;
    wire [15:0] _5401;
    wire [15:0] _326;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _1196;
    wire _1203;
    wire [2:0] _5418;
    wire [2:0] _5419;
    wire [2:0] _5437;
    wire [2:0] _5439;
    wire [2:0] _327;
    reg [2:0] g_run;
    wire _970;
    wire [1:0] _329;
    wire _965;
    wire _966;
    wire _971;
    wire _2324;
    wire _2325;
    wire _2328;
    wire _937;
    wire _938;
    reg _934;
    wire _935;
    wire _927;
    wire _926;
    wire _925;
    wire _924;
    wire _923;
    wire _922;
    wire _921;
    wire _920;
    wire [2:0] _331;
    reg _928;
    reg _931;
    wire _936;
    wire _333;
    wire _939;
    wire _1191;
    wire _895;
    wire _896;
    wire _1188;
    wire _1187;
    wire _1189;
    wire _1192;
    wire _1193;
    wire _1194;
    wire _1185;
    wire _1184;
    wire _1186;
    wire _1195;
    wire _2329;
    wire _2335;
    wire _5440;
    wire _5441;
    wire _5442;
    wire _5446;
    wire _5098;
    wire _5448;
    wire _5111;
    wire _5109;
    wire _5112;
    wire _5113;
    wire _5450;
    wire _334;
    reg _4726;
    wire _5452;
    wire _335;
    wire _1180;
    wire _337;
    wire _1181;
    wire _1182;
    wire _1183;
    wire _4985;
    wire _4984;
    wire _4986;
    wire _4987;
    wire _4989;
    wire [15:0] _5463;
    wire [15:0] _5465;
    wire [15:0] _338;
    reg [15:0] g_ph;
    wire _891;
    wire _821;
    wire _820;
    wire _819;
    wire _818;
    wire _817;
    wire _816;
    wire _815;
    wire _814;
    reg _822;
    reg _825;
    wire _826;
    wire _845;
    wire _846;
    wire _894;
    wire [17:0] _885;
    wire _883;
    wire _884;
    wire [18:0] _886;
    wire [17:0] _881;
    wire [14:0] _872;
    wire [15:0] _873;
    reg [15:0] _876;
    wire [18:0] _878;
    wire _879;
    wire _880;
    wire [18:0] _882;
    wire _887;
    wire _5466;
    wire _5467;
    wire _5472;
    wire _5474;
    wire _339;
    reg g_hoff;
    wire _828;
    wire [16:0] _844;
    wire [18:0] _850;
    wire _851;
    wire _852;
    wire [18:0] _854;
    wire [17:0] _809;
    wire [18:0] _802;
    wire [15:0] _341;
    wire [14:0] _795;
    wire [15:0] _796;
    wire [18:0] _797;
    wire [16:0] _798;
    wire [18:0] _800;
    wire [18:0] _803;
    reg [18:0] _806;
    wire _807;
    wire _808;
    wire [18:0] _810;
    wire _855;
    wire _869;
    wire _790;
    wire _791;
    wire _788;
    wire _792;
    wire _870;
    wire _888;
    wire _890;
    wire _916;
    wire _784;
    wire _785;
    wire _782;
    wire _786;
    wire _779;
    reg _776;
    wire _769;
    wire _768;
    wire _767;
    wire _766;
    wire _765;
    wire _764;
    wire _763;
    wire _762;
    wire [2:0] _343;
    reg _770;
    reg _773;
    wire _777;
    wire _778;
    wire _780;
    wire _787;
    wire _919;
    wire _940;
    wire [1:0] _345;
    wire _948;
    wire _949;
    wire _347;
    wire _945;
    wire _349;
    wire _351;
    wire _942;
    wire _943;
    wire _944;
    wire _946;
    wire _950;
    wire _951;
    wire _956;
    wire [1:0] _5484;
    wire [1:0] _5536;
    wire _1178;
    wire [1:0] _5538;
    wire _5307;
    wire [1:0] _5545;
    wire _755;
    wire [1:0] _5552;
    wire _752;
    wire _753;
    wire [1:0] _5554;
    wire [1:0] _352;
    reg [1:0] g_mode;
    wire _760;
    wire _761;
    wire _941;
    wire _1144;
    wire _1158;
    wire _1167;
    wire g_rx_push;
    reg g_push_r;
    wire _1221;
    wire _1224;
    wire _5158;
    wire _5159;
    wire _5556;
    wire _5559;
    wire _353;
    reg _1142;
    wire _1227;
    wire _1226;
    wire _1228;
    wire _1106;
    wire _1107;
    wire _1100;
    wire [2:0] _1094;
    wire _1089;
    wire g_tx_bit_0;
    wire _1090;
    wire _1091;
    wire _1092;
    wire [2:0] _1095;
    wire _1097;
    wire _1098;
    wire _1063;
    wire _1099;
    wire _1101;
    reg _1104;
    wire _1056;
    wire g_rx_push_0;
    reg g_push_r_0;
    wire _1105;
    wire _1108;
    wire _4491;
    wire _355;
    wire _4492;
    wire _356;
    wire _3890;
    wire _3892;
    wire _5560;
    wire [5:0] _5566;
    reg [5:0] _5569;
    wire [5:0] _357;
    wire f_tx_empty;
    wire _2314;
    wire _2315;
    wire _2317;
    wire [7:0] _4767;
    wire [6:0] _5576;
    wire [7:0] _5577;
    wire [6:0] _5574;
    wire [7:0] _5575;
    wire [7:0] _5578;
    wire [7:0] _5579;
    wire [7:0] _5580;
    wire [7:0] _5581;
    wire [7:0] _5582;
    wire [7:0] _5570;
    wire [7:0] _5571;
    wire [7:0] _5572;
    wire [7:0] _5573;
    wire [7:0] _5583;
    wire [7:0] _358;
    reg [7:0] g_byte_0;
    wire [7:0] _4768;
    wire _4769;
    wire [7:0] _4777;
    wire _360;
    wire [7:0] _4778;
    wire _4779;
    wire [2:0] _5591;
    wire [5:0] _362;
    wire [5:0] _1047;
    wire _1048;
    wire _1049;
    wire [9:0] _1043;
    wire _1045;
    wire _1046;
    wire _1050;
    wire _1051;
    wire [2:0] _5592;
    wire [2:0] _5593;
    wire [2:0] _5594;
    wire [2:0] _5595;
    wire [2:0] _5585;
    wire [2:0] _5586;
    wire [2:0] _5587;
    wire [2:0] _5588;
    wire [2:0] _5589;
    wire [2:0] _5596;
    wire [2:0] _5598;
    wire [2:0] _363;
    reg [2:0] g_bitpos_0;
    reg _4787;
    wire _365;
    wire [31:0] _367;
    wire [30:0] _5651;
    wire [31:0] _5653;
    wire _5644;
    wire _5645;
    wire [31:0] _5647;
    wire [30:0] _5641;
    wire [31:0] _5643;
    wire [31:0] _5648;
    wire [5:0] _369;
    wire [5:0] _5637;
    wire _5638;
    wire _5639;
    wire [9:0] _5632;
    wire _5634;
    wire _5635;
    wire _371;
    wire _5631;
    wire _5636;
    wire _5640;
    wire [31:0] _5649;
    wire _1028;
    wire _1042;
    wire [31:0] _5650;
    wire [5:0] _373;
    wire [5:0] _5608;
    wire [5:0] _5609;
    wire [5:0] _5610;
    wire [5:0] _5611;
    wire [5:0] _5602;
    wire [5:0] _5603;
    wire [5:0] _5604;
    wire [5:0] _5605;
    wire [5:0] _5606;
    wire [5:0] _5612;
    wire [5:0] _5613;
    wire [5:0] _5615;
    wire [5:0] _374;
    reg [5:0] g_left_0;
    wire _1085;
    wire _1086;
    wire _4400;
    wire _4399;
    wire _4401;
    wire _4402;
    wire [31:0] _5654;
    wire _1027;
    wire [31:0] _5655;
    wire [31:0] _5656;
    wire [31:0] _376;
    wire _5622;
    wire _5623;
    wire [31:0] _5625;
    wire [30:0] _5619;
    wire [31:0] _5621;
    wire [31:0] _5626;
    wire [30:0] _5616;
    wire [31:0] _5618;
    wire [31:0] _5627;
    wire [31:0] _5628;
    wire [31:0] _5629;
    wire [31:0] _5630;
    wire [31:0] _5657;
    wire [31:0] _5658;
    wire [31:0] _5660;
    wire [31:0] _377;
    reg [31:0] g_crc_0;
    wire _4406;
    wire _4407;
    wire _4788;
    wire _4789;
    wire _5661;
    wire _5662;
    wire _5664;
    wire _5666;
    wire _378;
    reg g_last_0;
    wire _739;
    wire _736;
    wire _740;
    wire _5668;
    wire _5669;
    wire _5670;
    wire _5672;
    wire _379;
    reg g_prev_0;
    wire _733;
    wire _5673;
    wire _5674;
    wire _380;
    reg _729;
    wire _725;
    wire _5676;
    wire _5678;
    wire _5680;
    wire _381;
    reg _723;
    wire _719;
    wire _720;
    wire _724;
    wire _726;
    wire _730;
    wire _718;
    wire _734;
    wire _741;
    wire _742;
    wire _743;
    wire [15:0] _5691;
    wire [15:0] _5682;
    wire [15:0] _5683;
    wire [15:0] _5684;
    wire [15:0] _5685;
    wire [15:0] _5686;
    wire [15:0] _5692;
    wire [15:0] _5694;
    wire [15:0] _382;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _1080;
    wire _1087;
    wire [2:0] _5711;
    wire [2:0] _5712;
    wire [2:0] _5730;
    wire [2:0] _5732;
    wire [2:0] _383;
    reg [2:0] g_run_0;
    wire _715;
    wire [1:0] _385;
    wire _710;
    wire _711;
    wire _716;
    wire _2308;
    wire _2309;
    wire _2312;
    wire _682;
    wire _683;
    reg _679;
    wire _680;
    wire _672;
    wire _671;
    wire _670;
    wire _669;
    wire _668;
    wire _667;
    wire _666;
    wire _665;
    wire [2:0] _387;
    reg _673;
    reg _676;
    wire _681;
    wire _389;
    wire _684;
    wire _1075;
    wire _640;
    wire _641;
    wire _1072;
    wire _1071;
    wire _1073;
    wire _1076;
    wire _1077;
    wire _1078;
    wire _1069;
    wire _1068;
    wire _1070;
    wire _1079;
    wire _2313;
    wire _2319;
    wire _5733;
    wire _5734;
    wire _5735;
    wire _5739;
    wire _5741;
    wire _5743;
    wire _390;
    reg _4703;
    wire _5745;
    wire _391;
    wire _1064;
    wire _1065;
    wire _1066;
    wire _1067;
    wire _4817;
    wire _4816;
    wire _4818;
    wire _4819;
    wire _4821;
    wire [15:0] _5756;
    wire [15:0] _5758;
    wire [15:0] _392;
    reg [15:0] g_ph_0;
    wire _636;
    wire _565;
    wire _564;
    wire _563;
    wire _562;
    wire _561;
    wire _560;
    wire _559;
    wire [7:0] _394;
    reg [7:0] _557;
    wire _558;
    reg _566;
    reg _569;
    wire _570;
    wire _590;
    wire _591;
    wire _639;
    wire [17:0] _630;
    wire _628;
    wire _629;
    wire [18:0] _631;
    wire [17:0] _626;
    wire [14:0] _617;
    wire [15:0] _618;
    reg [15:0] _621;
    wire gnd;
    wire [18:0] _623;
    wire _624;
    wire _625;
    wire [18:0] _627;
    wire _632;
    wire _5759;
    wire _5760;
    wire _5765;
    wire _5767;
    wire _395;
    reg g_hoff_0;
    wire _572;
    wire [16:0] _589;
    wire [18:0] _595;
    wire _596;
    wire _597;
    wire [18:0] _599;
    wire [17:0] _550;
    wire [18:0] _543;
    wire [15:0] _397;
    wire [14:0] _536;
    wire [15:0] _537;
    wire [18:0] _538;
    wire [16:0] _539;
    wire [18:0] _541;
    wire [18:0] _544;
    reg [18:0] _547;
    wire _548;
    wire _549;
    wire [18:0] _551;
    wire _600;
    wire _614;
    wire _531;
    wire _532;
    wire _529;
    wire _533;
    wire _615;
    wire _633;
    wire _635;
    wire _661;
    wire [1:0] _399;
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
    wire [2:0] _401;
    reg _511;
    reg _514;
    wire _518;
    wire _519;
    wire _521;
    wire _528;
    wire _664;
    wire _403;
    wire _685;
    wire _498;
    wire _499;
    wire _686;
    wire [1:0] _5829;
    wire _1062;
    wire [1:0] _5831;
    wire _5600;
    wire [1:0] _5838;
    wire _493;
    wire [1:0] _5845;
    wire _490;
    wire _491;
    wire [1:0] _5847;
    wire [1:0] _404;
    reg [1:0] g_mode_0;
    wire _523;
    wire _2356;
    wire _4916;
    wire _5853;
    wire _4912;
    wire [2:0] _3528;
    wire [2:0] _3527;
    wire [2:0] _3526;
    wire [2:0] _3525;
    reg [2:0] f_w_tx_pin;
    wire _3521;
    wire _3520;
    wire _3519;
    wire _3518;
    reg _3522;
    wire _5848;
    wire _5849;
    wire [2:0] _5851;
    wire [2:0] _405;
    wire _4910;
    wire _4913;
    wire _4914;
    wire _5855;
    wire _406;
    reg _4698;
    wire _408;
    wire _4694;
    wire _410;
    wire _4695;
    wire _4699;
    wire _4700;
    wire _4705;
    wire _4710;
    wire f_pkt_tx_req0;
    wire _4917;
    wire _4692;
    wire _2465;
    wire _2469;
    wire _4691;
    wire _4693;
    wire f_pkt_g0;
    wire _5856;
    wire _5858;
    wire _5860;
    wire _412;
    wire f_spec_we;
    wire _5862;
    wire _413;
    reg _2461;
    wire f_rmw_go;
    wire [11:0] _5089;
    wire [7:0] _5863;
    wire _2467;
    wire _415;
    wire _2466;
    wire f_store_we;
    wire [7:0] _5864;
    wire [7:0] _5866;
    wire _2463;
    wire f_fetch_rd;
    wire [7:0] _5869;
    wire [127:0] _5955;
    reg [127:0] _5962;
    wire [127:0] _416;
    wire _1336;
    wire _1337;
    wire [127:0] _1338;
    wire [511:0] _1351;
    wire [111:0] _1352;
    wire [7:0] _1356;
    wire _1357;
    wire [2:0] _1396;
    wire _1423;
    wire [2:0] _1424;
    wire _1479;
    wire [2:0] _1480;
    wire _1591;
    wire [2:0] _1592;
    reg [2:0] f_adjage0;
    reg [2:0] _4564;
    wire [2:0] _4566;
    wire [15:0] _5977;
    wire [15:0] _5974;
    wire _5970;
    wire _5971;
    wire [8:0] _1385;
    wire _1386;
    wire [5:0] _1383;
    wire [5:0] _1382;
    wire _1384;
    wire [8:0] _5963;
    wire [8:0] _5964;
    wire [8:0] _5966;
    wire [8:0] _417;
    reg [8:0] _1378;
    wire [2:0] _1379;
    wire _1381;
    wire [1:0] _1375;
    reg f_tick;
    wire _5972;
    wire [15:0] _5975;
    wire _5967;
    wire _5968;
    wire [15:0] _5978;
    wire [15:0] _5980;
    wire [15:0] _418;
    reg [15:0] _1327;
    wire [1:0] _1774;
    reg [15:0] _1775;
    wire _1777;
    wire _1845;
    wire [1:0] _1310;
    wire [3:0] _1311;
    wire [7:0] _1312;
    wire [111:0] _1742;
    wire [7:0] f_chgmask3;
    wire [111:0] _1736;
    wire [7:0] f_chgmask2;
    wire [7:0] f_chgmask0;
    reg [7:0] _5986;
    wire [7:0] _5987;
    wire [7:0] _5988;
    wire [7:0] f_watch;
    wire [7:0] _5983;
    wire [7:0] _5984;
    wire [7:0] _5989;
    wire _420;
    wire _5981;
    wire [7:0] _5990;
    reg [7:0] _5993;
    wire [7:0] f_kept;
    wire [7:0] _1313;
    reg [7:0] _1307;
    wire [7:0] f_chg_now;
    wire _5995;
    wire [7:0] _5997;
    wire _5994;
    wire [7:0] _5998;
    wire [7:0] _6000;
    wire [7:0] _422;
    reg [7:0] f_changed;
    wire [7:0] _1309;
    wire [7:0] f_changed_all;
    wire [7:0] _1768;
    wire _1770;
    wire _1771;
    wire [7:0] f_chgmask1;
    wire _1767;
    wire _1772;
    wire [7:0] _1761;
    wire [7:0] _1759;
    wire vdd;
    wire _424;
    wire _426;
    wire [7:0] _428;
    reg [7:0] _502;
    reg [7:0] _1291;
    wire [7:0] _1760;
    wire [7:0] _1762;
    wire _1764;
    wire [111:0] _1730;
    wire f_valid1;
    wire _1765;
    wire _1773;
    wire _1846;
    wire _1856;
    wire _1895;
    wire _1896;
    wire _1900;
    wire f_fire1;
    wire [1:0] _2196;
    wire [1:0] f_winner;
    reg [2:0] _4551;
    wire [2:0] f_a_rst;
    wire _6001;
    wire _1270;
    wire f_in_fetch;
    wire f_entry_now;
    wire f_act_en;
    wire _6002;
    wire [15:0] _6012;
    wire [15:0] _6014;
    wire [15:0] _429;
    reg [15:0] f_clk0;
    wire [1:0] _2552;
    reg [15:0] _2553;
    wire [15:0] _2551;
    wire _2554;
    wire [63:0] _1374;
    wire _2549;
    wire _2547;
    wire _2548;
    wire _2550;
    wire _2555;
    wire _2560;
    wire _2568;
    wire f_viol_now;
    wire [2:0] _6020;
    wire [2:0] _6023;
    wire _6016;
    wire [2:0] _6024;
    wire _6015;
    wire [2:0] _6027;
    wire [2:0] _6029;
    wire [2:0] _430;
    reg [2:0] f_beat;
    wire _6032;
    wire [127:0] _6033;
    wire _6030;
    wire [127:0] _6034;
    wire [127:0] _431;
    reg [127:0] _1276;
    wire [511:0] _1286;
    wire [111:0] _1287;
    wire f_valid0;
    wire _1298;
    wire _1320;
    wire _1617;
    wire _1668;
    wire _1715;
    wire f_in_eval;
    wire _1716;
    wire _1725;
    wire f_fire0;
    wire _1902;
    wire _2046;
    wire _2190;
    wire [1:0] _6053;
    wire _6038;
    wire [1:0] _6040;
    wire _6036;
    wire [1:0] _6054;
    wire _6035;
    wire [1:0] _6057;
    wire _433;
    wire [1:0] _6059;
    wire [1:0] _6061;
    wire [1:0] _434;
    reg [1:0] _1263;
    wire _2360;
    wire _436;
    wire _3641;
    wire _3643;
    wire _6063;
    wire _6073;
    wire _437;
    reg f_sweeping;
    wire _6086;
    wire _438;
    reg f_image_valid;
    wire _440;
    wire _2437;
    wire _2438;
    wire [7:0] _6119;
    wire [7:0] _441;
    reg [7:0] f_pout;
    wire _3566;
    wire [23:0] _443;
    wire [2:0] _3562;
    reg _3573;
    wire [7:0] _3637;
    wire [7:0] _6121;
    assign _461 = { _457,
                    _460 };
    assign _466 = 8'b00000000;
    assign _488 = _464 ? _487 : _467;
    assign _5 = _488;
    always @(posedge _426) begin
        if (_424)
            _467 <= _466;
        else
            _467 <= _5;
    end
    assign _703 = 3'b000;
    assign _744 = 3'b001;
    assign _745 = _743 ? _744 : _708;
    assign _706 = 3'b100;
    assign _705 = 3'b010;
    assign _707 = f_lane0_out ? _706 : _705;
    assign _708 = _701 ? _707 : _704;
    assign _746 = _686 ? _745 : _708;
    assign _748 = _493 ? _703 : _746;
    assign _750 = _491 ? _703 : _748;
    assign _8 = _750;
    always @(posedge _426) begin
        if (_424)
            _704 <= _703;
        else
            _704 <= _8;
    end
    assign _1025 = { _531,
                     _1018,
                     _1021,
                     _1024,
                     gnd,
                     _704 };
    assign _1000 = _998 ? _744 : _963;
    assign _962 = f_lane1_out ? _706 : _705;
    assign _963 = _956 ? _962 : _959;
    assign _1001 = _941 ? _1000 : _963;
    assign _1003 = _755 ? _703 : _1001;
    assign _1005 = _753 ? _703 : _1003;
    assign _9 = _1005;
    always @(posedge _426) begin
        if (_424)
            _959 <= _703;
        else
            _959 <= _9;
    end
    assign _1015 = { _790,
                     _1008,
                     _1011,
                     _1014,
                     gnd,
                     _959 };
    assign _1026 = { _1015,
                     _1025 };
    assign _1135 = 8'b00000001;
    assign _1136 = _1130 + _1135;
    assign _1131 = 8'b11111111;
    assign _1132 = _1130 == _1131;
    assign _1133 = ~ _1132;
    assign _1124 = ~ g_rx_push_0;
    assign _1121 = _1095 == _703;
    assign _1122 = ~ _1121;
    assign _1118 = _498 | _531;
    assign _1115 = ~ _1062;
    assign _1116 = _491 & _1115;
    assign _1117 = _1116 & _408;
    assign _1119 = _1117 & _1118;
    assign _1123 = _1119 & _1122;
    assign _1125 = _1123 & _1124;
    assign _1114 = _1108 & _1113;
    assign _1126 = _1114 | _1125;
    assign _1127 = _1126 | _39;
    assign _1134 = _1127 & _1133;
    assign _1137 = _1134 ? _1136 : _1130;
    assign _1139 = _16 ? _466 : _1137;
    assign _11 = _1139;
    always @(posedge _426) begin
        if (_424)
            _1130 <= _466;
        else
            _1130 <= _11;
    end
    assign _1254 = _1248 + _1135;
    assign _1250 = _1248 == _1131;
    assign _1251 = ~ _1250;
    assign _1242 = ~ g_rx_push;
    assign _1239 = _1211 == _703;
    assign _1240 = ~ _1239;
    assign _1236 = _760 | _790;
    assign _1233 = ~ _1178;
    assign _1234 = _753 & _1233;
    assign _1235 = _1234 & _351;
    assign _1237 = _1235 & _1236;
    assign _1241 = _1237 & _1240;
    assign _1243 = _1241 & _1242;
    assign _1113 = _355 ? _1112 : _1110;
    assign _1231 = _1228 & _1113;
    assign _1232 = _1230 | _1231;
    assign _1244 = _1232 | _1243;
    assign _1245 = _1244 | _38;
    assign _1252 = _1245 & _1251;
    assign _1255 = _1252 ? _1254 : _1248;
    assign _1257 = _16 ? _466 : _1255;
    assign _12 = _1257;
    always @(posedge _426) begin
        if (_424)
            _1248 <= _466;
        else
            _1248 <= _12;
    end
    assign _2248 = _2242 + _1135;
    assign _2244 = _2242 == _1131;
    assign _2245 = ~ _2244;
    assign _2238 = _2235 & _1110;
    assign _2239 = _2237 | _2238;
    assign _2246 = _2239 & _2245;
    assign _2249 = _2246 ? _2248 : _2242;
    assign _2251 = _16 ? _466 : _2249;
    assign _13 = _2251;
    always @(posedge _426) begin
        if (_424)
            _2242 <= _466;
        else
            _2242 <= _13;
    end
    assign _2263 = _2257 + _1135;
    assign _2259 = _2257 == _1131;
    assign _2260 = ~ _2259;
    assign _2261 = _2254 & _2260;
    assign _2264 = _2261 ? _2263 : _2257;
    assign _2266 = _16 ? _466 : _2264;
    assign _14 = _2266;
    always @(posedge _426) begin
        if (_424)
            _2257 <= _466;
        else
            _2257 <= _14;
    end
    assign _2290 = _2284 + _1135;
    assign _2286 = _2284 == _1131;
    assign _2287 = ~ _2286;
    assign _2288 = _2281 & _2287;
    assign _2291 = _2288 ? _2290 : _2284;
    assign _16 = host_drop_clear;
    assign _2293 = _16 ? _466 : _2291;
    assign _17 = _2293;
    always @(posedge _426) begin
        if (_424)
            _2284 <= _466;
        else
            _2284 <= _17;
    end
    assign _2294 = { _2284,
                     _2257,
                     _2242,
                     _1248,
                     _1130 };
    assign _2343 = 1'b0;
    assign _2345 = 1'b1;
    assign _2307 = f_act_en & _2306;
    assign _2341 = _2307 & _2340;
    assign _2346 = _2341 ? _2345 : _2344;
    assign _2348 = _31 ? _2343 : _2346;
    assign _19 = _2348;
    always @(posedge _426) begin
        if (_424)
            _2344 <= _2343;
        else
            _2344 <= _19;
    end
    assign _2357 = { _2355,
                     _2356 };
    assign _2430 = _2426 ? _2418 : _2429;
    assign _2432 = _31 ? _703 : _2430;
    assign _24 = _2432;
    always @(posedge _426) begin
        if (_424)
            _2429 <= _703;
        else
            _2429 <= _24;
    end
    assign _2425 = ~ _2424;
    assign _2415 = _2362 ? _744 : _705;
    assign _2411 = 3'b011;
    assign _2412 = _2378 ? _2411 : _706;
    assign _2416 = _2373 ? _2415 : _2412;
    assign _2407 = 3'b101;
    assign _2406 = 3'b110;
    assign _2408 = _2392 ? _2407 : _2406;
    assign _2405 = 3'b111;
    assign _2409 = _2394 ? _2408 : _2405;
    assign _2417 = _2388 ? _2416 : _2409;
    assign _2393 = _240 & _355;
    assign _2389 = _415 | _56;
    assign _2390 = _2389 | _29;
    assign _2391 = _2390 | _213;
    assign _2392 = f_sweeping & _2391;
    assign _2394 = _2392 | _2393;
    assign _2402 = _2394 | _2401;
    assign _2384 = f_image_valid & _2383;
    assign _2385 = ~ _2384;
    assign _2386 = _440 & _2385;
    assign _2376 = _27[1:1];
    assign _2377 = _2376 & _2355;
    assign _27 = host_lane_we;
    assign _2374 = _27[0:0];
    assign _2375 = _2374 & _2356;
    assign _2378 = _2375 | _2377;
    assign _2387 = _2378 | _2386;
    assign _2370 = _2270 | _2369;
    assign _2366 = _56 & _2360;
    assign _2371 = _2366 & _2370;
    assign _2364 = ~ _2360;
    assign _29 = host_cov_re;
    assign _2363 = _56 | _29;
    assign _2365 = _2363 & _2364;
    assign _2372 = _2365 | _2371;
    assign _2361 = ~ _2360;
    assign _2358 = _415 | _412;
    assign _2362 = _2358 & _2361;
    assign _2373 = _2362 | _2372;
    assign _2388 = _2373 | _2387;
    assign _2403 = _2388 | _2402;
    assign _2418 = _2403 ? _2417 : _703;
    assign _2420 = _2418 == _703;
    assign _2421 = ~ _2420;
    assign _2426 = _2421 & _2425;
    assign _2434 = _2426 ? _2345 : _2424;
    assign _31 = host_err_clear;
    assign _2436 = _31 ? _2343 : _2434;
    assign _32 = _2436;
    always @(posedge _426) begin
        if (_424)
            _2424 <= _2343;
        else
            _2424 <= _32;
    end
    assign _2279 = _2275 == _2278;
    assign _2280 = ~ _2279;
    assign _2271 = _2267 & _2270;
    assign _2281 = _2271 & _2280;
    assign _2443 = _2281 ? _2345 : _2441;
    assign _2445 = _2438 ? _2343 : _2443;
    assign _34 = _2445;
    always @(posedge _426) begin
        if (_424)
            _2441 <= _2343;
        else
            _2441 <= _34;
    end
    assign _2254 = _292 & _2253;
    assign _2450 = _2254 ? _2345 : _2448;
    assign _2452 = _2438 ? _2343 : _2450;
    assign _36 = _2452;
    always @(posedge _426) begin
        if (_424)
            _2448 <= _2343;
        else
            _2448 <= _36;
    end
    assign _2491 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _2491;
    assign _38 = f_pkt_drop1;
    assign _2515 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _2515;
    assign _39 = f_pkt_drop0;
    assign _2522 = _39 | _38;
    assign _2520 = _356 & _1112;
    assign _2236 = ~ _2235;
    assign _2229 = f_eng_wait & f_eng_push;
    assign _2237 = _2229 & _2236;
    assign _1229 = ~ _1228;
    assign _1225 = _1142 & _1224;
    assign _1230 = _1225 & _1229;
    assign _2517 = _1230 | _2237;
    assign _40 = _2517;
    assign _2518 = f_rx_push & _1110;
    assign _2519 = _2518 | _40;
    assign _2521 = _2519 | _2520;
    assign _2523 = _2521 | _2522;
    assign _2528 = _2523 ? _2345 : _2526;
    assign _2530 = _2438 ? _2343 : _2528;
    assign _41 = _2530;
    always @(posedge _426) begin
        if (_424)
            _2526 <= _2343;
        else
            _2526 <= _41;
    end
    assign _2534 = _1374[61:61];
    assign _2535 = f_entry_now & _2534;
    assign _2540 = _2535 ? _2345 : _2538;
    assign _45 = host_irq_ack;
    assign _2542 = _45 ? _2343 : _2540;
    assign _2544 = _2438 ? _2343 : _2542;
    assign _46 = _2544;
    always @(posedge _426) begin
        if (_424)
            _2538 <= _2343;
        else
            _2538 <= _46;
    end
    assign _2573 = f_policy == _2572;
    assign _2575 = _2573 ? _2345 : _2533;
    assign _2571 = f_policy == _3478;
    assign _2577 = _2571 ? _2345 : _2575;
    assign _2578 = f_viol_now ? _2577 : _2533;
    assign _2579 = _2190 ? _2533 : _2578;
    assign _2546 = _1263 == _2657;
    assign _2580 = _2546 ? _2579 : _2533;
    assign _2582 = _2438 ? _2343 : _2580;
    assign _47 = _2582;
    always @(posedge _426) begin
        if (_424)
            _2533 <= _2343;
        else
            _2533 <= _47;
    end
    assign _2597 = ~ _2596;
    assign _49 = host_tx_wm;
    assign _2590 = { gnd,
                     _49 };
    assign _2591 = _2590 < _357;
    assign _2592 = ~ _2591;
    assign _51 = host_tx_wm_en;
    assign _2593 = _51 & _2592;
    assign _2585 = 5'b00001;
    assign _2583 = 5'b00000;
    assign _53 = host_rx_wm;
    assign _2584 = _53 == _2583;
    assign _2586 = _2584 ? _2585 : _53;
    assign _2587 = { gnd,
                     _2586 };
    assign _2588 = f_rx_rc < _2587;
    assign _2589 = ~ _2588;
    assign _2594 = _2589 | _2593;
    assign _2598 = _2594 | _2597;
    assign _2599 = _2598 | _2533;
    assign _2600 = _2599 | _2538;
    assign _2702 = ~ f_host_cov_we;
    assign _2701 = ~ _2369;
    assign _2703 = _2701 & _2702;
    assign _2700 = 32'b00000000000000000000000000000000;
    assign _2694 = ~ f_sweeping;
    assign _2692 = ~ _2270;
    assign _2690 = ~ _2369;
    assign _56 = host_cov_we;
    assign _2689 = _56 & _2360;
    assign _2691 = _2689 & _2690;
    assign _2693 = _2691 & _2692;
    assign f_host_cov_we = _2693 & _2694;
    assign _2696 = _2369 | f_host_cov_we;
    assign _2683 = _73[11:0];
    assign _2680 = _2673 < _2670;
    assign _2681 = _2655 & _2680;
    assign _2682 = _2681 ? _2670 : _2673;
    assign _2684 = _2682 < _2683;
    assign _2685 = _2684 ? _2683 : _2682;
    assign _2686 = _2666 ? _2682 : _2685;
    assign _2672 = 12'b000000000000;
    assign _2633 = 12'b111111111111;
    assign _2630 = _2628[11:0];
    assign _2627 = 13'b0000000000000;
    assign _2624 = 10'b0000000000;
    assign _2625 = { _2624,
                     _2621 };
    assign _2626 = _2617 - _2625;
    always @* begin
        case (f_winner)
        0:
            _2601 <= f_adjage0;
        1:
            _2601 <= f_adjage1;
        2:
            _2601 <= f_adjage2;
        default:
            _2601 <= f_adjage3;
        endcase
    end
    assign _57 = _2601;
    always @(posedge _426) begin
        if (_424)
            _2621 <= _703;
        else
            _2621 <= _57;
    end
    assign _2622 = { _2624,
                     _2621 };
    assign _2607 = 13'b1111111111111;
    assign _2606 = _2604[12:0];
    assign _2602 = 16'b0001111111111111;
    assign _2605 = _2602 < _2604;
    assign _2608 = _2605 ? _2607 : _2606;
    assign _58 = _2608;
    always @(posedge _426) begin
        if (_424)
            _2617 <= _2627;
        else
            _2617 <= _58;
    end
    assign _2623 = _2617 < _2622;
    assign _2628 = _2623 ? _2627 : _2626;
    assign _2614 = 13'b0111111111111;
    assign _2629 = _2614 < _2628;
    assign _2632 = _2629 ? _2633 : _2630;
    assign _2609 = 16'b1111111111111111;
    assign _2610 = _2604 == _2609;
    assign _59 = _2610;
    always @(posedge _426) begin
        if (_424)
            _2613 <= _2343;
        else
            _2613 <= _59;
    end
    assign _2634 = _2613 ? _2633 : _2632;
    assign _60 = _2634;
    always @(posedge _426) begin
        if (_424)
            _2673 <= _2672;
        else
            _2673 <= _60;
    end
    assign _2637 = _2604[11:0];
    always @* begin
        case (f_winner)
        0:
            _2603 <= _1321;
        1:
            _2603 <= _1774;
        2:
            _2603 <= _1918;
        default:
            _2603 <= _2062;
        endcase
    end
    always @* begin
        case (_2603)
        0:
            _2604 <= f_clk0;
        1:
            _2604 <= _1327;
        2:
            _2604 <= _1330;
        default:
            _2604 <= _1330;
        endcase
    end
    assign _2635 = 16'b0000111111111111;
    assign _2636 = _2635 < _2604;
    assign _2639 = _2636 ? _2633 : _2637;
    assign _61 = _2639;
    always @(posedge _426) begin
        if (_424)
            _2670 <= _2672;
        else
            _2670 <= _61;
    end
    assign _2674 = _2670 < _2673;
    assign _2675 = _2655 & _2674;
    assign _2676 = _2675 ? _2670 : _2673;
    assign _2667 = _73[23:12];
    assign _2677 = _2667 < _2676;
    assign _2678 = _2677 ? _2667 : _2676;
    assign _2666 = _2650 == _466;
    assign _2679 = _2666 ? _2676 : _2678;
    assign _2662 = _2660[7:0];
    assign _2657 = 2'b10;
    assign _2656 = 2'b01;
    assign _2641 = _2275 == _2278;
    assign _2640 = _2267 & _2270;
    assign _2642 = _2640 & _2641;
    assign _62 = _2642;
    always @(posedge _426) begin
        if (_424)
            _2655 <= _2343;
        else
            _2655 <= _62;
    end
    assign _2658 = _2655 ? _2657 : _2656;
    assign _2652 = 7'b0000000;
    assign _2659 = { _2652,
                     _2658 };
    assign _2650 = _73[31:24];
    assign _2651 = { gnd,
                     _2650 };
    assign _2660 = _2651 + _2659;
    assign _2661 = _2660[8:8];
    assign _2664 = _2661 ? _1131 : _2662;
    assign _2687 = { _2664,
                     _2679,
                     _2686 };
    assign _64 = host_cov_wdata;
    assign _2688 = _2369 ? _2687 : _64;
    always @(posedge _426) begin
        if (_2696)
            _2697[_2649] <= _2688;
    end
    assign _65 = _2278;
    always @(posedge _426) begin
        if (_424)
            _2648 <= _466;
        else
            _2648 <= _65;
    end
    assign _2275 = { _2274,
                     f_winner };
    assign _66 = _2275;
    always @(posedge _426) begin
        if (_424)
            _2278 <= _466;
        else
            _2278 <= _66;
    end
    assign _68 = host_cov_addr;
    assign _2645 = _2270 ? _2278 : _68;
    assign _2643 = ~ _2270;
    assign _70 = host_cover_en;
    assign _2267 = _2190 & _70;
    assign _2644 = _2267 & _2643;
    assign _71 = _2644;
    always @(posedge _426) begin
        if (_424)
            _2270 <= _2343;
        else
            _2270 <= _71;
    end
    assign _72 = _2270;
    always @(posedge _426) begin
        if (_424)
            _2369 <= _2343;
        else
            _2369 <= _72;
    end
    assign _2649 = _2369 ? _2648 : _2645;
    assign _2698 = _2697[_2649];
    always @(posedge _426) begin
        if (_2703)
            _2704 <= _2698;
    end
    assign _73 = _2704;
    assign _2705 = ~ f_sweeping;
    assign _2706 = _2360 & _2705;
    assign _2708 = _2706 ? _73 : _2700;
    assign _3255 = _2713 == _2405;
    assign _3256 = _2710 & _3255;
    assign _3253 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _426) begin
        if (_424)
            _3257 <= _3253;
        else
            if (_3256)
                _3257 <= _94;
    end
    assign _3249 = _2713 == _2406;
    assign _3250 = _2710 & _3249;
    always @(posedge _426) begin
        if (_424)
            _3251 <= _3253;
        else
            if (_3250)
                _3251 <= _94;
    end
    assign _3243 = _2713 == _2407;
    assign _3244 = _2710 & _3243;
    always @(posedge _426) begin
        if (_424)
            _3245 <= _3253;
        else
            if (_3244)
                _3245 <= _94;
    end
    assign _3237 = _2713 == _706;
    assign _3238 = _2710 & _3237;
    always @(posedge _426) begin
        if (_424)
            _3239 <= _3253;
        else
            if (_3238)
                _3239 <= _94;
    end
    assign _3231 = _2713 == _2411;
    assign _3232 = _2710 & _3231;
    always @(posedge _426) begin
        if (_424)
            _3233 <= _3253;
        else
            if (_3232)
                _3233 <= _94;
    end
    assign _3225 = _2713 == _705;
    assign _3226 = _2710 & _3225;
    always @(posedge _426) begin
        if (_424)
            _3227 <= _3253;
        else
            if (_3226)
                _3227 <= _94;
    end
    assign _3219 = _2713 == _744;
    assign _3220 = _2710 & _3219;
    always @(posedge _426) begin
        if (_424)
            _3221 <= _3253;
        else
            if (_3220)
                _3221 <= _94;
    end
    assign _2715 = _2713 + _744;
    assign _2716 = _2710 ? _2715 : _2713;
    assign _76 = _2716;
    always @(posedge _426) begin
        if (_424)
            _2713 <= _703;
        else
            _2713 <= _76;
    end
    assign _3213 = _2713 == _703;
    assign _3214 = _2710 & _3213;
    assign _3183 = _3074 - _3179;
    assign _2724 = 29'b11111111111111111111111111111;
    assign _2723 = 29'b00000000000000000000000000000;
    assign _2726 = 29'b00000000000000000000000000001;
    assign _2727 = ts_hi_m1 + _2726;
    assign _2720 = ts_reg[2:0];
    assign _2722 = _2720 == _2405;
    assign _2728 = _2722 ? _2727 : ts_hi_m1;
    assign _77 = _2728;
    always @(posedge _426) begin
        if (_424)
            ts_hi_m1 <= _2724;
        else
            ts_hi_m1 <= _77;
    end
    assign _3181 = ts_reg[31:3];
    assign _2746 = _2733 + _744;
    assign _2742 = _2733 == _2405;
    assign _2743 = ~ _2742;
    assign _2740 = _1719[0:0];
    assign _2744 = _2740 & _2743;
    assign _2747 = _2744 ? _2746 : _2733;
    assign _2737 = _1719[0:0];
    assign _2738 = ~ _2737;
    assign _2735 = f_changed[0:0];
    assign _2734 = f_chg_now[0:0];
    assign _2736 = _2734 & _2735;
    assign _2739 = _2736 & _2738;
    assign _2749 = _2739 ? _744 : _2747;
    assign _2730 = _1263 == _2656;
    assign _2750 = _2730 ? _2749 : _2733;
    assign _78 = _2750;
    always @(posedge _426) begin
        if (_424)
            _2733 <= _703;
        else
            _2733 <= _78;
    end
    assign _3172 = _1719[0:0];
    assign _3174 = _3172 ? _2733 : _703;
    assign _2767 = _2754 + _744;
    assign _2763 = _2754 == _2405;
    assign _2764 = ~ _2763;
    assign _2761 = _1719[1:1];
    assign _2765 = _2761 & _2764;
    assign _2768 = _2765 ? _2767 : _2754;
    assign _2758 = _1719[1:1];
    assign _2759 = ~ _2758;
    assign _2756 = f_changed[1:1];
    assign _2755 = f_chg_now[1:1];
    assign _2757 = _2755 & _2756;
    assign _2760 = _2757 & _2759;
    assign _2770 = _2760 ? _744 : _2768;
    assign _2751 = _1263 == _2656;
    assign _2771 = _2751 ? _2770 : _2754;
    assign _79 = _2771;
    always @(posedge _426) begin
        if (_424)
            _2754 <= _703;
        else
            _2754 <= _79;
    end
    assign _3169 = _1719[1:1];
    assign _3171 = _3169 ? _2754 : _703;
    assign _3175 = _3131 ? _3174 : _3171;
    assign _2788 = _2775 + _744;
    assign _2784 = _2775 == _2405;
    assign _2785 = ~ _2784;
    assign _2782 = _1719[2:2];
    assign _2786 = _2782 & _2785;
    assign _2789 = _2786 ? _2788 : _2775;
    assign _2779 = _1719[2:2];
    assign _2780 = ~ _2779;
    assign _2777 = f_changed[2:2];
    assign _2776 = f_chg_now[2:2];
    assign _2778 = _2776 & _2777;
    assign _2781 = _2778 & _2780;
    assign _2791 = _2781 ? _744 : _2789;
    assign _2772 = _1263 == _2656;
    assign _2792 = _2772 ? _2791 : _2775;
    assign _80 = _2792;
    always @(posedge _426) begin
        if (_424)
            _2775 <= _703;
        else
            _2775 <= _80;
    end
    assign _3165 = _1719[2:2];
    assign _3167 = _3165 ? _2775 : _703;
    assign _2809 = _2796 + _744;
    assign _2805 = _2796 == _2405;
    assign _2806 = ~ _2805;
    assign _2803 = _1719[3:3];
    assign _2807 = _2803 & _2806;
    assign _2810 = _2807 ? _2809 : _2796;
    assign _2800 = _1719[3:3];
    assign _2801 = ~ _2800;
    assign _2798 = f_changed[3:3];
    assign _2797 = f_chg_now[3:3];
    assign _2799 = _2797 & _2798;
    assign _2802 = _2799 & _2801;
    assign _2812 = _2802 ? _744 : _2810;
    assign _2793 = _1263 == _2656;
    assign _2813 = _2793 ? _2812 : _2796;
    assign _81 = _2813;
    always @(posedge _426) begin
        if (_424)
            _2796 <= _703;
        else
            _2796 <= _81;
    end
    assign _3162 = _1719[3:3];
    assign _3164 = _3162 ? _2796 : _703;
    assign _3168 = _3134 ? _3167 : _3164;
    assign _3176 = _3133 ? _3175 : _3168;
    assign _2830 = _2817 + _744;
    assign _2826 = _2817 == _2405;
    assign _2827 = ~ _2826;
    assign _2824 = _1719[4:4];
    assign _2828 = _2824 & _2827;
    assign _2831 = _2828 ? _2830 : _2817;
    assign _2821 = _1719[4:4];
    assign _2822 = ~ _2821;
    assign _2819 = f_changed[4:4];
    assign _2818 = f_chg_now[4:4];
    assign _2820 = _2818 & _2819;
    assign _2823 = _2820 & _2822;
    assign _2833 = _2823 ? _744 : _2831;
    assign _2814 = _1263 == _2656;
    assign _2834 = _2814 ? _2833 : _2817;
    assign _82 = _2834;
    always @(posedge _426) begin
        if (_424)
            _2817 <= _703;
        else
            _2817 <= _82;
    end
    assign _3157 = _1719[4:4];
    assign _3159 = _3157 ? _2817 : _703;
    assign _2851 = _2838 + _744;
    assign _2847 = _2838 == _2405;
    assign _2848 = ~ _2847;
    assign _2845 = _1719[5:5];
    assign _2849 = _2845 & _2848;
    assign _2852 = _2849 ? _2851 : _2838;
    assign _2842 = _1719[5:5];
    assign _2843 = ~ _2842;
    assign _2840 = f_changed[5:5];
    assign _2839 = f_chg_now[5:5];
    assign _2841 = _2839 & _2840;
    assign _2844 = _2841 & _2843;
    assign _2854 = _2844 ? _744 : _2852;
    assign _2835 = _1263 == _2656;
    assign _2855 = _2835 ? _2854 : _2838;
    assign _83 = _2855;
    always @(posedge _426) begin
        if (_424)
            _2838 <= _703;
        else
            _2838 <= _83;
    end
    assign _3154 = _1719[5:5];
    assign _3156 = _3154 ? _2838 : _703;
    assign _3160 = _3138 ? _3159 : _3156;
    assign _2872 = _2859 + _744;
    assign _2868 = _2859 == _2405;
    assign _2869 = ~ _2868;
    assign _2866 = _1719[6:6];
    assign _2870 = _2866 & _2869;
    assign _2873 = _2870 ? _2872 : _2859;
    assign _2863 = _1719[6:6];
    assign _2864 = ~ _2863;
    assign _2861 = f_changed[6:6];
    assign _2860 = f_chg_now[6:6];
    assign _2862 = _2860 & _2861;
    assign _2865 = _2862 & _2864;
    assign _2875 = _2865 ? _744 : _2873;
    assign _2856 = _1263 == _2656;
    assign _2876 = _2856 ? _2875 : _2859;
    assign _84 = _2876;
    always @(posedge _426) begin
        if (_424)
            _2859 <= _703;
        else
            _2859 <= _84;
    end
    assign _3150 = _1719[6:6];
    assign _3152 = _3150 ? _2859 : _703;
    assign _2893 = _2880 + _744;
    assign _2889 = _2880 == _2405;
    assign _2890 = ~ _2889;
    assign _2887 = _1719[7:7];
    assign _2891 = _2887 & _2890;
    assign _2894 = _2891 ? _2893 : _2880;
    assign _2884 = _1719[7:7];
    assign _2885 = ~ _2884;
    assign _2882 = f_changed[7:7];
    assign _2881 = f_chg_now[7:7];
    assign _2883 = _2881 & _2882;
    assign _2886 = _2883 & _2885;
    assign _2896 = _2886 ? _744 : _2894;
    assign _2877 = _1263 == _2656;
    assign _2897 = _2877 ? _2896 : _2880;
    assign _85 = _2897;
    always @(posedge _426) begin
        if (_424)
            _2880 <= _703;
        else
            _2880 <= _85;
    end
    assign _3147 = _1719[7:7];
    assign _3149 = _3147 ? _2880 : _703;
    assign _3153 = _3141 ? _3152 : _3149;
    assign _3161 = _3140 ? _3160 : _3153;
    assign _3177 = _3137 ? _3176 : _3161;
    assign _3142 = _1748[7:7];
    assign _3141 = _1748[6:6];
    assign _3143 = _3141 | _3142;
    assign _3139 = _1748[5:5];
    assign _3138 = _1748[4:4];
    assign _3140 = _3138 | _3139;
    assign _3144 = _3140 | _3143;
    assign _3135 = _1748[3:3];
    assign _3134 = _1748[2:2];
    assign _3136 = _3134 | _3135;
    assign _3132 = _1748[1:1];
    assign _3131 = _1748[0:0];
    assign _3133 = _3131 | _3132;
    assign _3137 = _3133 | _3136;
    assign _3145 = _3137 | _3144;
    assign _3178 = _3145 ? _3177 : _703;
    assign _2915 = _2902 + _744;
    assign _2911 = _2902 == _2405;
    assign _2912 = ~ _2911;
    assign _2909 = f_changed[0:0];
    assign _2913 = _2909 & _2912;
    assign _2916 = _2913 ? _2915 : _2902;
    assign _2906 = f_changed[0:0];
    assign _2907 = ~ _2906;
    assign _2905 = f_chg_now[0:0];
    assign _2908 = _2905 & _2907;
    assign _2918 = _2908 ? _744 : _2916;
    assign _2899 = _1263 == _2657;
    assign _2904 = _2899 ? _703 : _2902;
    assign _2898 = _1263 == _2656;
    assign _2919 = _2898 ? _2918 : _2904;
    assign _86 = _2919;
    always @(posedge _426) begin
        if (_424)
            _2902 <= _703;
        else
            _2902 <= _86;
    end
    assign _3120 = f_watch[0:0];
    assign _3119 = f_changed[0:0];
    assign _3121 = _3119 & _3120;
    assign _3123 = _3121 ? _2902 : _703;
    assign _2937 = _2924 + _744;
    assign _2933 = _2924 == _2405;
    assign _2934 = ~ _2933;
    assign _2931 = f_changed[1:1];
    assign _2935 = _2931 & _2934;
    assign _2938 = _2935 ? _2937 : _2924;
    assign _2928 = f_changed[1:1];
    assign _2929 = ~ _2928;
    assign _2927 = f_chg_now[1:1];
    assign _2930 = _2927 & _2929;
    assign _2940 = _2930 ? _744 : _2938;
    assign _2921 = _1263 == _2657;
    assign _2926 = _2921 ? _703 : _2924;
    assign _2920 = _1263 == _2656;
    assign _2941 = _2920 ? _2940 : _2926;
    assign _87 = _2941;
    always @(posedge _426) begin
        if (_424)
            _2924 <= _703;
        else
            _2924 <= _87;
    end
    assign _3115 = f_watch[1:1];
    assign _3114 = f_changed[1:1];
    assign _3116 = _3114 & _3115;
    assign _3118 = _3116 ? _2924 : _703;
    assign _3124 = _3118 < _3123;
    assign _3125 = _3124 ? _3123 : _3118;
    assign _2959 = _2946 + _744;
    assign _2955 = _2946 == _2405;
    assign _2956 = ~ _2955;
    assign _2953 = f_changed[2:2];
    assign _2957 = _2953 & _2956;
    assign _2960 = _2957 ? _2959 : _2946;
    assign _2950 = f_changed[2:2];
    assign _2951 = ~ _2950;
    assign _2949 = f_chg_now[2:2];
    assign _2952 = _2949 & _2951;
    assign _2962 = _2952 ? _744 : _2960;
    assign _2943 = _1263 == _2657;
    assign _2948 = _2943 ? _703 : _2946;
    assign _2942 = _1263 == _2656;
    assign _2963 = _2942 ? _2962 : _2948;
    assign _88 = _2963;
    always @(posedge _426) begin
        if (_424)
            _2946 <= _703;
        else
            _2946 <= _88;
    end
    assign _3108 = f_watch[2:2];
    assign _3107 = f_changed[2:2];
    assign _3109 = _3107 & _3108;
    assign _3111 = _3109 ? _2946 : _703;
    assign _2981 = _2968 + _744;
    assign _2977 = _2968 == _2405;
    assign _2978 = ~ _2977;
    assign _2975 = f_changed[3:3];
    assign _2979 = _2975 & _2978;
    assign _2982 = _2979 ? _2981 : _2968;
    assign _2972 = f_changed[3:3];
    assign _2973 = ~ _2972;
    assign _2971 = f_chg_now[3:3];
    assign _2974 = _2971 & _2973;
    assign _2984 = _2974 ? _744 : _2982;
    assign _2965 = _1263 == _2657;
    assign _2970 = _2965 ? _703 : _2968;
    assign _2964 = _1263 == _2656;
    assign _2985 = _2964 ? _2984 : _2970;
    assign _89 = _2985;
    always @(posedge _426) begin
        if (_424)
            _2968 <= _703;
        else
            _2968 <= _89;
    end
    assign _3103 = f_watch[3:3];
    assign _3102 = f_changed[3:3];
    assign _3104 = _3102 & _3103;
    assign _3106 = _3104 ? _2968 : _703;
    assign _3112 = _3106 < _3111;
    assign _3113 = _3112 ? _3111 : _3106;
    assign _3126 = _3113 < _3125;
    assign _3127 = _3126 ? _3125 : _3113;
    assign _3003 = _2990 + _744;
    assign _2999 = _2990 == _2405;
    assign _3000 = ~ _2999;
    assign _2997 = f_changed[4:4];
    assign _3001 = _2997 & _3000;
    assign _3004 = _3001 ? _3003 : _2990;
    assign _2994 = f_changed[4:4];
    assign _2995 = ~ _2994;
    assign _2993 = f_chg_now[4:4];
    assign _2996 = _2993 & _2995;
    assign _3006 = _2996 ? _744 : _3004;
    assign _2987 = _1263 == _2657;
    assign _2992 = _2987 ? _703 : _2990;
    assign _2986 = _1263 == _2656;
    assign _3007 = _2986 ? _3006 : _2992;
    assign _90 = _3007;
    always @(posedge _426) begin
        if (_424)
            _2990 <= _703;
        else
            _2990 <= _90;
    end
    assign _3094 = f_watch[4:4];
    assign _3093 = f_changed[4:4];
    assign _3095 = _3093 & _3094;
    assign _3097 = _3095 ? _2990 : _703;
    assign _3025 = _3012 + _744;
    assign _3021 = _3012 == _2405;
    assign _3022 = ~ _3021;
    assign _3019 = f_changed[5:5];
    assign _3023 = _3019 & _3022;
    assign _3026 = _3023 ? _3025 : _3012;
    assign _3016 = f_changed[5:5];
    assign _3017 = ~ _3016;
    assign _3015 = f_chg_now[5:5];
    assign _3018 = _3015 & _3017;
    assign _3028 = _3018 ? _744 : _3026;
    assign _3009 = _1263 == _2657;
    assign _3014 = _3009 ? _703 : _3012;
    assign _3008 = _1263 == _2656;
    assign _3029 = _3008 ? _3028 : _3014;
    assign _91 = _3029;
    always @(posedge _426) begin
        if (_424)
            _3012 <= _703;
        else
            _3012 <= _91;
    end
    assign _3089 = f_watch[5:5];
    assign _3088 = f_changed[5:5];
    assign _3090 = _3088 & _3089;
    assign _3092 = _3090 ? _3012 : _703;
    assign _3098 = _3092 < _3097;
    assign _3099 = _3098 ? _3097 : _3092;
    assign _3047 = _3034 + _744;
    assign _3043 = _3034 == _2405;
    assign _3044 = ~ _3043;
    assign _3041 = f_changed[6:6];
    assign _3045 = _3041 & _3044;
    assign _3048 = _3045 ? _3047 : _3034;
    assign _3038 = f_changed[6:6];
    assign _3039 = ~ _3038;
    assign _3037 = f_chg_now[6:6];
    assign _3040 = _3037 & _3039;
    assign _3050 = _3040 ? _744 : _3048;
    assign _3031 = _1263 == _2657;
    assign _3036 = _3031 ? _703 : _3034;
    assign _3030 = _1263 == _2656;
    assign _3051 = _3030 ? _3050 : _3036;
    assign _92 = _3051;
    always @(posedge _426) begin
        if (_424)
            _3034 <= _703;
        else
            _3034 <= _92;
    end
    assign _3082 = f_watch[6:6];
    assign _3081 = f_changed[6:6];
    assign _3083 = _3081 & _3082;
    assign _3085 = _3083 ? _3034 : _703;
    assign _3069 = _3056 + _744;
    assign _3065 = _3056 == _2405;
    assign _3066 = ~ _3065;
    assign _3063 = f_changed[7:7];
    assign _3067 = _3063 & _3066;
    assign _3070 = _3067 ? _3069 : _3056;
    assign _3060 = f_changed[7:7];
    assign _3061 = ~ _3060;
    assign _3059 = f_chg_now[7:7];
    assign _3062 = _3059 & _3061;
    assign _3072 = _3062 ? _744 : _3070;
    assign _3053 = _1263 == _2657;
    assign _3058 = _3053 ? _703 : _3056;
    assign _3052 = _1263 == _2656;
    assign _3073 = _3052 ? _3072 : _3058;
    assign _93 = _3073;
    always @(posedge _426) begin
        if (_424)
            _3056 <= _703;
        else
            _3056 <= _93;
    end
    assign _3077 = f_watch[7:7];
    assign _3076 = f_changed[7:7];
    assign _3078 = _3076 & _3077;
    assign _3080 = _3078 ? _3056 : _703;
    assign _3086 = _3080 < _3085;
    assign _3087 = _3086 ? _3085 : _3080;
    assign _3100 = _3087 < _3099;
    assign _3101 = _3100 ? _3099 : _3087;
    assign _3128 = _3101 < _3127;
    assign _3129 = _3128 ? _3127 : _3101;
    assign _3130 = f_unexp_now ? _3129 : _703;
    assign _3179 = f_amb_now ? _3178 : _3130;
    assign _3074 = ts_reg[2:0];
    assign _3180 = _3074 < _3179;
    assign _3182 = _3180 ? ts_hi_m1 : _3181;
    assign _3184 = { _3182,
                     _3183 };
    assign _3188 = { _3184,
                     _2274,
                     _3187,
                     _1291 };
    always @(posedge _426) begin
        if (_424)
            _3191 <= _3253;
        else
            _3191 <= _3188;
    end
    assign _94 = _3191;
    always @(posedge _426) begin
        if (_424)
            _3215 <= _3253;
        else
            if (_3214)
                _3215 <= _94;
    end
    assign _3208 = _3206 + _744;
    assign _2595 = 4'b0000;
    assign _3197 = 4'b0001;
    assign _3198 = _95 + _3197;
    assign _3196 = _95 - _3197;
    assign _3199 = _2710 ? _3198 : _3196;
    assign _2252 = 4'b1000;
    assign _2253 = _95 == _2252;
    assign _2709 = ~ _2253;
    assign _2710 = _292 & _2709;
    assign _3194 = _2710 ^ _3193;
    assign _3200 = _3194 ? _3199 : _95;
    always @(posedge _426) begin
        if (_424)
            _3203 <= _2595;
        else
            _3203 <= _3200;
    end
    assign _95 = _3203;
    assign _2596 = _95 == _2595;
    assign _3192 = ~ _2596;
    assign _97 = host_vlog_pop;
    assign _3193 = _97 & _3192;
    assign _3209 = _3193 ? _3208 : _3206;
    assign _98 = _3209;
    always @(posedge _426) begin
        if (_424)
            _3206 <= _703;
        else
            _3206 <= _98;
    end
    always @* begin
        case (_3206)
        0:
            _3258 <= _3215;
        1:
            _3258 <= _3221;
        2:
            _3258 <= _3227;
        3:
            _3258 <= _3233;
        4:
            _3258 <= _3239;
        5:
            _3258 <= _3245;
        6:
            _3258 <= _3251;
        default:
            _3258 <= _3257;
        endcase
    end
    assign _3470 = 5'b11111;
    assign _3471 = _101 == _3470;
    assign _3472 = _3264 & _3471;
    always @(posedge _426) begin
        if (_424)
            _3473 <= _466;
        else
            if (_3472)
                _3473 <= _295;
    end
    assign _3464 = 5'b11110;
    assign _3465 = _101 == _3464;
    assign _3466 = _3264 & _3465;
    always @(posedge _426) begin
        if (_424)
            _3467 <= _466;
        else
            if (_3466)
                _3467 <= _295;
    end
    assign _3458 = 5'b11101;
    assign _3459 = _101 == _3458;
    assign _3460 = _3264 & _3459;
    always @(posedge _426) begin
        if (_424)
            _3461 <= _466;
        else
            if (_3460)
                _3461 <= _295;
    end
    assign _3452 = 5'b11100;
    assign _3453 = _101 == _3452;
    assign _3454 = _3264 & _3453;
    always @(posedge _426) begin
        if (_424)
            _3455 <= _466;
        else
            if (_3454)
                _3455 <= _295;
    end
    assign _3446 = 5'b11011;
    assign _3447 = _101 == _3446;
    assign _3448 = _3264 & _3447;
    always @(posedge _426) begin
        if (_424)
            _3449 <= _466;
        else
            if (_3448)
                _3449 <= _295;
    end
    assign _3440 = 5'b11010;
    assign _3441 = _101 == _3440;
    assign _3442 = _3264 & _3441;
    always @(posedge _426) begin
        if (_424)
            _3443 <= _466;
        else
            if (_3442)
                _3443 <= _295;
    end
    assign _3434 = 5'b11001;
    assign _3435 = _101 == _3434;
    assign _3436 = _3264 & _3435;
    always @(posedge _426) begin
        if (_424)
            _3437 <= _466;
        else
            if (_3436)
                _3437 <= _295;
    end
    assign _3428 = 5'b11000;
    assign _3429 = _101 == _3428;
    assign _3430 = _3264 & _3429;
    always @(posedge _426) begin
        if (_424)
            _3431 <= _466;
        else
            if (_3430)
                _3431 <= _295;
    end
    assign _3422 = 5'b10111;
    assign _3423 = _101 == _3422;
    assign _3424 = _3264 & _3423;
    always @(posedge _426) begin
        if (_424)
            _3425 <= _466;
        else
            if (_3424)
                _3425 <= _295;
    end
    assign _3416 = 5'b10110;
    assign _3417 = _101 == _3416;
    assign _3418 = _3264 & _3417;
    always @(posedge _426) begin
        if (_424)
            _3419 <= _466;
        else
            if (_3418)
                _3419 <= _295;
    end
    assign _3410 = 5'b10101;
    assign _3411 = _101 == _3410;
    assign _3412 = _3264 & _3411;
    always @(posedge _426) begin
        if (_424)
            _3413 <= _466;
        else
            if (_3412)
                _3413 <= _295;
    end
    assign _3404 = 5'b10100;
    assign _3405 = _101 == _3404;
    assign _3406 = _3264 & _3405;
    always @(posedge _426) begin
        if (_424)
            _3407 <= _466;
        else
            if (_3406)
                _3407 <= _295;
    end
    assign _3398 = 5'b10011;
    assign _3399 = _101 == _3398;
    assign _3400 = _3264 & _3399;
    always @(posedge _426) begin
        if (_424)
            _3401 <= _466;
        else
            if (_3400)
                _3401 <= _295;
    end
    assign _3392 = 5'b10010;
    assign _3393 = _101 == _3392;
    assign _3394 = _3264 & _3393;
    always @(posedge _426) begin
        if (_424)
            _3395 <= _466;
        else
            if (_3394)
                _3395 <= _295;
    end
    assign _3386 = 5'b10001;
    assign _3387 = _101 == _3386;
    assign _3388 = _3264 & _3387;
    always @(posedge _426) begin
        if (_424)
            _3389 <= _466;
        else
            if (_3388)
                _3389 <= _295;
    end
    assign _3380 = 5'b10000;
    assign _3381 = _101 == _3380;
    assign _3382 = _3264 & _3381;
    always @(posedge _426) begin
        if (_424)
            _3383 <= _466;
        else
            if (_3382)
                _3383 <= _295;
    end
    assign _3374 = 5'b01111;
    assign _3375 = _101 == _3374;
    assign _3376 = _3264 & _3375;
    always @(posedge _426) begin
        if (_424)
            _3377 <= _466;
        else
            if (_3376)
                _3377 <= _295;
    end
    assign _3368 = 5'b01110;
    assign _3369 = _101 == _3368;
    assign _3370 = _3264 & _3369;
    always @(posedge _426) begin
        if (_424)
            _3371 <= _466;
        else
            if (_3370)
                _3371 <= _295;
    end
    assign _3362 = 5'b01101;
    assign _3363 = _101 == _3362;
    assign _3364 = _3264 & _3363;
    always @(posedge _426) begin
        if (_424)
            _3365 <= _466;
        else
            if (_3364)
                _3365 <= _295;
    end
    assign _3356 = 5'b01100;
    assign _3357 = _101 == _3356;
    assign _3358 = _3264 & _3357;
    always @(posedge _426) begin
        if (_424)
            _3359 <= _466;
        else
            if (_3358)
                _3359 <= _295;
    end
    assign _3350 = 5'b01011;
    assign _3351 = _101 == _3350;
    assign _3352 = _3264 & _3351;
    always @(posedge _426) begin
        if (_424)
            _3353 <= _466;
        else
            if (_3352)
                _3353 <= _295;
    end
    assign _3344 = 5'b01010;
    assign _3345 = _101 == _3344;
    assign _3346 = _3264 & _3345;
    always @(posedge _426) begin
        if (_424)
            _3347 <= _466;
        else
            if (_3346)
                _3347 <= _295;
    end
    assign _3338 = 5'b01001;
    assign _3339 = _101 == _3338;
    assign _3340 = _3264 & _3339;
    always @(posedge _426) begin
        if (_424)
            _3341 <= _466;
        else
            if (_3340)
                _3341 <= _295;
    end
    assign _3332 = 5'b01000;
    assign _3333 = _101 == _3332;
    assign _3334 = _3264 & _3333;
    always @(posedge _426) begin
        if (_424)
            _3335 <= _466;
        else
            if (_3334)
                _3335 <= _295;
    end
    assign _3326 = 5'b00111;
    assign _3327 = _101 == _3326;
    assign _3328 = _3264 & _3327;
    always @(posedge _426) begin
        if (_424)
            _3329 <= _466;
        else
            if (_3328)
                _3329 <= _295;
    end
    assign _3320 = 5'b00110;
    assign _3321 = _101 == _3320;
    assign _3322 = _3264 & _3321;
    always @(posedge _426) begin
        if (_424)
            _3323 <= _466;
        else
            if (_3322)
                _3323 <= _295;
    end
    assign _3314 = 5'b00101;
    assign _3315 = _101 == _3314;
    assign _3316 = _3264 & _3315;
    always @(posedge _426) begin
        if (_424)
            _3317 <= _466;
        else
            if (_3316)
                _3317 <= _295;
    end
    assign _3308 = 5'b00100;
    assign _3309 = _101 == _3308;
    assign _3310 = _3264 & _3309;
    always @(posedge _426) begin
        if (_424)
            _3311 <= _466;
        else
            if (_3310)
                _3311 <= _295;
    end
    assign _3302 = 5'b00011;
    assign _3303 = _101 == _3302;
    assign _3304 = _3264 & _3303;
    always @(posedge _426) begin
        if (_424)
            _3305 <= _466;
        else
            if (_3304)
                _3305 <= _295;
    end
    assign _3296 = 5'b00010;
    assign _3297 = _101 == _3296;
    assign _3298 = _3264 & _3297;
    always @(posedge _426) begin
        if (_424)
            _3299 <= _466;
        else
            if (_3298)
                _3299 <= _295;
    end
    assign _3291 = _101 == _2585;
    assign _3292 = _3264 & _3291;
    always @(posedge _426) begin
        if (_424)
            _3293 <= _466;
        else
            if (_3292)
                _3293 <= _295;
    end
    assign _3271 = f_rx_rc[4:0];
    assign _3272 = _3270 + _3271;
    assign _3266 = _101 + _2585;
    assign _3267 = _3264 ? _3266 : _101;
    assign _3273 = _293 ? _3272 : _3267;
    always @(posedge _426) begin
        if (_424)
            _3276 <= _2583;
        else
            _3276 <= _3273;
    end
    assign _101 = _3276;
    assign _3285 = _101 == _2583;
    assign _3286 = _3264 & _3285;
    always @(posedge _426) begin
        if (_424)
            _3287 <= _466;
        else
            if (_3286)
                _3287 <= _295;
    end
    assign _3280 = _3270 + _2585;
    assign _3281 = _3278 ? _3280 : _3270;
    assign _102 = _3281;
    always @(posedge _426) begin
        if (_424)
            _3270 <= _2583;
        else
            _3270 <= _102;
    end
    always @* begin
        case (_3270)
        0:
            _3474 <= _3287;
        1:
            _3474 <= _3293;
        2:
            _3474 <= _3299;
        3:
            _3474 <= _3305;
        4:
            _3474 <= _3311;
        5:
            _3474 <= _3317;
        6:
            _3474 <= _3323;
        7:
            _3474 <= _3329;
        8:
            _3474 <= _3335;
        9:
            _3474 <= _3341;
        10:
            _3474 <= _3347;
        11:
            _3474 <= _3353;
        12:
            _3474 <= _3359;
        13:
            _3474 <= _3365;
        14:
            _3474 <= _3371;
        15:
            _3474 <= _3377;
        16:
            _3474 <= _3383;
        17:
            _3474 <= _3389;
        18:
            _3474 <= _3395;
        19:
            _3474 <= _3401;
        20:
            _3474 <= _3407;
        21:
            _3474 <= _3413;
        22:
            _3474 <= _3419;
        23:
            _3474 <= _3425;
        24:
            _3474 <= _3431;
        25:
            _3474 <= _3437;
        26:
            _3474 <= _3443;
        27:
            _3474 <= _3449;
        28:
            _3474 <= _3455;
        29:
            _3474 <= _3461;
        30:
            _3474 <= _3467;
        default:
            _3474 <= _3473;
        endcase
    end
    assign _3475 = 32'b00000000000000000000000000000001;
    assign _3476 = ts_reg + _3475;
    assign _106 = _3476;
    always @(posedge _426) begin
        if (_424)
            ts_reg <= _2700;
        else
            ts_reg <= _106;
    end
    assign _3478 = 2'b00;
    assign _3185 = { _2560,
                     f_unexp_now };
    assign _3187 = f_amb_now ? _3478 : _3185;
    always @(posedge _426) begin
        if (_424)
            _3479 <= _3478;
        else
            _3479 <= _3187;
    end
    always @(posedge _426) begin
        if (_424)
            _3482 <= _2343;
        else
            _3482 <= f_viol_now;
    end
    always @(posedge _426) begin
        if (_424)
            _3485 <= _3478;
        else
            _3485 <= f_winner;
    end
    always @(posedge _426) begin
        if (_424)
            _3488 <= _2343;
        else
            _3488 <= _2190;
    end
    assign _3489 = _1374[60:60];
    assign _3490 = f_in_eval & _3489;
    assign _3491 = ~ _2360;
    assign _3638 = _119 & _3637;
    assign _3639 = ~ _3638;
    assign _3513 = _1374[23:16];
    assign _3511 = _1742[86:79];
    assign _3510 = _1736[86:79];
    assign _3509 = _1730[86:79];
    assign _3508 = _1287[86:79];
    always @* begin
        case (f_winner)
        0:
            _3512 <= _3508;
        1:
            _3512 <= _3509;
        2:
            _3512 <= _3510;
        default:
            _3512 <= _3511;
        endcase
    end
    assign _3514 = f_entry_now ? _3513 : _3512;
    assign _3515 = _3514 & f_a_mask;
    assign _3506 = ~ f_a_mask;
    assign _3507 = f_poe & _3506;
    assign _3516 = _3507 | _3515;
    assign _3556 = _3516 | _3555;
    assign _3557 = _3495 ? _3556 : f_poe;
    assign _3559 = _433 ? _466 : _3557;
    assign _3561 = _2438 ? _466 : _3559;
    assign _116 = _3561;
    always @(posedge _426) begin
        if (_424)
            f_poe <= _466;
        else
            f_poe <= _116;
    end
    assign _3640 = f_poe & _3639;
    assign _119 = host_open_drain;
    assign _6120 = ~ _119;
    assign _3635 = f_lane1_out & _3629;
    assign _3634 = ~ f_lane1_out;
    assign _3632 = ~ f_lane0_out;
    assign _3633 = _3632 & _3629;
    assign _3631 = f_lane0_out & _3629;
    assign _3630 = ~ f_lane0_out;
    assign _3629 = f_pout[0:0];
    assign _3628 = _443[2:0];
    always @* begin
        case (_3628)
        0:
            _3636 <= _3629;
        1:
            _3636 <= f_lane0_out;
        2:
            _3636 <= _3630;
        3:
            _3636 <= _3631;
        4:
            _3636 <= _3633;
        5:
            _3636 <= f_lane1_out;
        6:
            _3636 <= _3634;
        default:
            _3636 <= _3635;
        endcase
    end
    assign _3626 = f_lane1_out & _3620;
    assign _3625 = ~ f_lane1_out;
    assign _3623 = ~ f_lane0_out;
    assign _3624 = _3623 & _3620;
    assign _3622 = f_lane0_out & _3620;
    assign _3621 = ~ f_lane0_out;
    assign _3620 = f_pout[1:1];
    assign _3619 = _443[5:3];
    always @* begin
        case (_3619)
        0:
            _3627 <= _3620;
        1:
            _3627 <= f_lane0_out;
        2:
            _3627 <= _3621;
        3:
            _3627 <= _3622;
        4:
            _3627 <= _3624;
        5:
            _3627 <= f_lane1_out;
        6:
            _3627 <= _3625;
        default:
            _3627 <= _3626;
        endcase
    end
    assign _3617 = f_lane1_out & _3611;
    assign _3616 = ~ f_lane1_out;
    assign _3614 = ~ f_lane0_out;
    assign _3615 = _3614 & _3611;
    assign _3613 = f_lane0_out & _3611;
    assign _3612 = ~ f_lane0_out;
    assign _3611 = f_pout[2:2];
    assign _3610 = _443[8:6];
    always @* begin
        case (_3610)
        0:
            _3618 <= _3611;
        1:
            _3618 <= f_lane0_out;
        2:
            _3618 <= _3612;
        3:
            _3618 <= _3613;
        4:
            _3618 <= _3615;
        5:
            _3618 <= f_lane1_out;
        6:
            _3618 <= _3616;
        default:
            _3618 <= _3617;
        endcase
    end
    assign _3608 = f_lane1_out & _3602;
    assign _3607 = ~ f_lane1_out;
    assign _3605 = ~ f_lane0_out;
    assign _3606 = _3605 & _3602;
    assign _3604 = f_lane0_out & _3602;
    assign _3603 = ~ f_lane0_out;
    assign _3602 = f_pout[3:3];
    assign _3601 = _443[11:9];
    always @* begin
        case (_3601)
        0:
            _3609 <= _3602;
        1:
            _3609 <= f_lane0_out;
        2:
            _3609 <= _3603;
        3:
            _3609 <= _3604;
        4:
            _3609 <= _3606;
        5:
            _3609 <= f_lane1_out;
        6:
            _3609 <= _3607;
        default:
            _3609 <= _3608;
        endcase
    end
    assign _3599 = f_lane1_out & _3593;
    assign _3598 = ~ f_lane1_out;
    assign _3596 = ~ f_lane0_out;
    assign _3597 = _3596 & _3593;
    assign _3595 = f_lane0_out & _3593;
    assign _3594 = ~ f_lane0_out;
    assign _3593 = f_pout[4:4];
    assign _3592 = _443[14:12];
    always @* begin
        case (_3592)
        0:
            _3600 <= _3593;
        1:
            _3600 <= f_lane0_out;
        2:
            _3600 <= _3594;
        3:
            _3600 <= _3595;
        4:
            _3600 <= _3597;
        5:
            _3600 <= f_lane1_out;
        6:
            _3600 <= _3598;
        default:
            _3600 <= _3599;
        endcase
    end
    assign _3590 = f_lane1_out & _3584;
    assign _3589 = ~ f_lane1_out;
    assign _3587 = ~ f_lane0_out;
    assign _3588 = _3587 & _3584;
    assign _3586 = f_lane0_out & _3584;
    assign _3585 = ~ f_lane0_out;
    assign _3584 = f_pout[5:5];
    assign _3583 = _443[17:15];
    always @* begin
        case (_3583)
        0:
            _3591 <= _3584;
        1:
            _3591 <= f_lane0_out;
        2:
            _3591 <= _3585;
        3:
            _3591 <= _3586;
        4:
            _3591 <= _3588;
        5:
            _3591 <= f_lane1_out;
        6:
            _3591 <= _3589;
        default:
            _3591 <= _3590;
        endcase
    end
    assign _3581 = f_lane1_out & _3575;
    assign _3580 = ~ f_lane1_out;
    assign _3578 = ~ f_lane0_out;
    assign _3579 = _3578 & _3575;
    assign _3577 = f_lane0_out & _3575;
    assign _3576 = ~ f_lane0_out;
    assign _3575 = f_pout[6:6];
    assign _3574 = _443[20:18];
    always @* begin
        case (_3574)
        0:
            _3582 <= _3575;
        1:
            _3582 <= f_lane0_out;
        2:
            _3582 <= _3576;
        3:
            _3582 <= _3577;
        4:
            _3582 <= _3579;
        5:
            _3582 <= f_lane1_out;
        6:
            _3582 <= _3580;
        default:
            _3582 <= _3581;
        endcase
    end
    assign _3572 = f_lane1_out & _3566;
    assign _3571 = ~ f_lane1_out;
    assign _3569 = ~ f_lane0_out;
    assign _3570 = _3569 & _3566;
    assign _3568 = f_lane0_out & _3566;
    assign _3567 = ~ f_lane0_out;
    assign _6111 = _6110[3:0];
    assign _6113 = { _6111,
                     _2595 };
    assign _6107 = _6106[5:0];
    assign _6109 = { _6107,
                     _3478 };
    assign _6103 = f_tx_sr[6:0];
    assign _6105 = { _6103,
                     _2343 };
    assign _6102 = f_w_tx_pin[0:0];
    assign _6106 = _6102 ? _6105 : f_tx_sr;
    assign _6101 = f_w_tx_pin[1:1];
    assign _6110 = _6101 ? _6109 : _6106;
    assign _6100 = f_w_tx_pin[2:2];
    assign _6114 = _6100 ? _6113 : _6110;
    assign _6115 = _6114 & _3555;
    assign _3551 = _3550[3:0];
    assign _3553 = { _3551,
                     _2595 };
    assign _3547 = _3546[5:0];
    assign _3549 = { _3547,
                     _3478 };
    assign _3543 = _3542[6:0];
    assign _3545 = { _3543,
                     _2343 };
    assign _3540 = 8'b00001111;
    assign _3539 = 8'b00000011;
    always @* begin
        case (_3537)
        0:
            _3542 <= _1135;
        1:
            _3542 <= _3539;
        2:
            _3542 <= _3540;
        default:
            _3542 <= _1131;
        endcase
    end
    assign _3532 = f_w_tx_pin[0:0];
    assign _3546 = _3532 ? _3545 : _3542;
    assign _3531 = f_w_tx_pin[1:1];
    assign _3550 = _3531 ? _3549 : _3546;
    assign _3530 = f_w_tx_pin[2:2];
    assign _3554 = _3530 ? _3553 : _3550;
    assign _3517 = ~ f_entry_now;
    assign f_a_tx_en = _3517 & _3522;
    assign _3555 = f_a_tx_en ? _3554 : _466;
    assign _6098 = ~ _3555;
    assign _6094 = _1374[15:8];
    assign _6092 = _1742[78:71];
    assign _6091 = _1736[78:71];
    assign _6090 = _1730[78:71];
    assign _6089 = _1287[78:71];
    always @* begin
        case (f_winner)
        0:
            _6093 <= _6089;
        1:
            _6093 <= _6090;
        2:
            _6093 <= _6091;
        default:
            _6093 <= _6092;
        endcase
    end
    assign _6095 = f_entry_now ? _6094 : _6093;
    assign _6096 = _6095 & f_a_mask;
    assign _3504 = _1374[7:0];
    assign _3502 = _1742[70:63];
    assign _3501 = _1736[70:63];
    assign _3500 = _1730[70:63];
    assign _3499 = _1287[70:63];
    always @* begin
        case (f_winner)
        0:
            _3503 <= _3499;
        1:
            _3503 <= _3500;
        2:
            _3503 <= _3501;
        default:
            _3503 <= _3502;
        endcase
    end
    assign f_a_mask = f_entry_now ? _3504 : _3503;
    assign _6087 = ~ f_a_mask;
    assign _6088 = f_pout & _6087;
    assign _6097 = _6088 | _6096;
    assign _6099 = _6097 & _6098;
    assign _6116 = _6099 | _6115;
    assign _3493 = _1671 == _3478;
    assign f_drive = _3493 | _1673;
    assign _3495 = f_act_en & f_drive;
    assign _6117 = _3495 ? _6116 : f_pout;
    assign _2381 = { gnd,
                     _196 };
    assign _2382 = _2381 < _448;
    assign _2379 = { gnd,
                     _194 };
    assign _2380 = _2379 < _448;
    assign _2383 = _2380 & _2382;
    assign _121 = host_crc_expect;
    assign _6080 = 32'b11111111111111111111111111111111;
    assign _3755 = 32'b11101101101110001000001100100000;
    assign _3753 = _3747[31:1];
    assign _3754 = { _2343,
                     _3753 };
    assign _3756 = _3754 ^ _3755;
    assign _3750 = _3747[31:1];
    assign _3751 = { _2343,
                     _3750 };
    assign _3743 = _3737[31:1];
    assign _3744 = { _2343,
                     _3743 };
    assign _3746 = _3744 ^ _3755;
    assign _3740 = _3737[31:1];
    assign _3741 = { _2343,
                     _3740 };
    assign _3733 = _3727[31:1];
    assign _3734 = { _2343,
                     _3733 };
    assign _3736 = _3734 ^ _3755;
    assign _3730 = _3727[31:1];
    assign _3731 = { _2343,
                     _3730 };
    assign _3723 = _3717[31:1];
    assign _3724 = { _2343,
                     _3723 };
    assign _3726 = _3724 ^ _3755;
    assign _3720 = _3717[31:1];
    assign _3721 = { _2343,
                     _3720 };
    assign _3713 = _3707[31:1];
    assign _3714 = { _2343,
                     _3713 };
    assign _3716 = _3714 ^ _3755;
    assign _3710 = _3707[31:1];
    assign _3711 = { _2343,
                     _3710 };
    assign _3703 = _3697[31:1];
    assign _3704 = { _2343,
                     _3703 };
    assign _3706 = _3704 ^ _3755;
    assign _3700 = _3697[31:1];
    assign _3701 = { _2343,
                     _3700 };
    assign _3693 = _3687[31:1];
    assign _3694 = { _2343,
                     _3693 };
    assign _3696 = _3694 ^ _3755;
    assign _3690 = _3687[31:1];
    assign _3691 = { _2343,
                     _3690 };
    assign _3683 = _3677[31:1];
    assign _3684 = { _2343,
                     _3683 };
    assign _3686 = _3684 ^ _3755;
    assign _3680 = _3677[31:1];
    assign _3681 = { _2343,
                     _3680 };
    assign _3674 = _416[127:120];
    assign _3673 = _416[119:112];
    assign _3672 = _416[111:104];
    assign _3671 = _416[103:96];
    assign _3670 = _416[95:88];
    assign _3669 = _416[87:80];
    assign _3668 = _416[79:72];
    assign _3667 = _416[71:64];
    assign _3666 = _416[63:56];
    assign _3665 = _416[55:48];
    assign _3664 = _416[47:40];
    assign _3663 = _416[39:32];
    assign _3662 = _416[31:24];
    assign _3661 = _416[23:16];
    assign _3660 = _416[15:8];
    assign _3659 = _416[7:0];
    assign _3656 = 13'b0000000000001;
    assign _3657 = f_sw_cnt - _3656;
    assign _3658 = _3657[3:0];
    always @* begin
        case (_3658)
        0:
            _3675 <= _3659;
        1:
            _3675 <= _3660;
        2:
            _3675 <= _3661;
        3:
            _3675 <= _3662;
        4:
            _3675 <= _3663;
        5:
            _3675 <= _3664;
        6:
            _3675 <= _3665;
        7:
            _3675 <= _3666;
        8:
            _3675 <= _3667;
        9:
            _3675 <= _3668;
        10:
            _3675 <= _3669;
        11:
            _3675 <= _3670;
        12:
            _3675 <= _3671;
        13:
            _3675 <= _3672;
        14:
            _3675 <= _3673;
        default:
            _3675 <= _3674;
        endcase
    end
    assign _3655 = 24'b000000000000000000000000;
    assign _3676 = { _3655,
                     _3675 };
    assign _3653 = f_sw_cnt == _2627;
    assign _3654 = ~ _3653;
    assign _3758 = _3654 ? _3757 : _3648;
    assign _3648 = _3643 ? _6080 : _3646;
    assign _3759 = f_sweeping ? _3758 : _3648;
    assign _122 = _3759;
    always @(posedge _426) begin
        if (_424)
            _3646 <= _6080;
        else
            _3646 <= _122;
    end
    assign _3677 = _3646 ^ _3676;
    assign _3678 = _3677[0:0];
    assign _3687 = _3678 ? _3686 : _3681;
    assign _3688 = _3687[0:0];
    assign _3697 = _3688 ? _3696 : _3691;
    assign _3698 = _3697[0:0];
    assign _3707 = _3698 ? _3706 : _3701;
    assign _3708 = _3707[0:0];
    assign _3717 = _3708 ? _3716 : _3711;
    assign _3718 = _3717[0:0];
    assign _3727 = _3718 ? _3726 : _3721;
    assign _3728 = _3727[0:0];
    assign _3737 = _3728 ? _3736 : _3731;
    assign _3738 = _3737[0:0];
    assign _3747 = _3738 ? _3746 : _3741;
    assign _3748 = _3747[0:0];
    assign _3757 = _3748 ? _3756 : _3751;
    assign _6081 = _3757 ^ _6080;
    assign f_sw_match = _6081 == _121;
    assign _6083 = f_sw_last ? f_sw_match : _6079;
    assign _6085 = _6067 ? _2343 : _6083;
    assign _6074 = f_store_we | _124;
    assign _6075 = _6074 | f_spec_we;
    assign _6077 = _6075 ? _2343 : f_image_valid;
    assign _6079 = _3643 ? _2343 : _6077;
    assign f_sw_last = f_sw_cnt == _2397;
    assign _6070 = f_sw_last ? _2343 : _6063;
    assign _124 = host_crc_expect_we;
    assign _6064 = _440 | _415;
    assign _6065 = _6064 | _124;
    assign _6066 = _6065 | f_spec_we;
    assign _6067 = f_sweeping & _6066;
    assign _6072 = _6067 ? _2343 : _6070;
    assign _3642 = ~ f_sweeping;
    assign _6056 = f_entry_now ? _2657 : _1263;
    assign _6052 = _4663 ? _2656 : _1263;
    assign _2572 = 2'b11;
    assign _6043 = f_policy == _2572;
    assign _6045 = _6043 ? _3478 : _1263;
    assign _6042 = f_policy == _2657;
    assign _6047 = _6042 ? _2656 : _6045;
    assign _6041 = f_policy == _3478;
    assign _6049 = _6041 ? _3478 : _6047;
    assign _6050 = f_viol_now ? _6049 : _1263;
    assign _2185 = f_chgmask3 & f_multi_eff;
    assign _2187 = _2185 == _466;
    assign _2178 = _2130 == _2609;
    assign _2173 = 16'b0000000000000000;
    assign _2174 = _2130 == _2173;
    assign _2175 = _2174 & _2155;
    assign _2172 = _2066 == _2126;
    assign _2176 = _2172 | _2175;
    assign _2179 = _2065 ? _2178 : _2176;
    assign _2169 = _1700[3:0];
    assign _2171 = _2169 == _2595;
    assign _2180 = _2171 | _2179;
    assign _2167 = _2130 == _2609;
    assign _2163 = _2130 == _2173;
    assign _2164 = _2163 & _2155;
    assign _2161 = _2066 == _2126;
    assign _2165 = _2161 | _2164;
    assign _2168 = _2065 ? _2167 : _2165;
    assign _2159 = _2117 == _2609;
    assign _2154 = { _2627,
                     f_adjage3 };
    assign _2155 = _2063 < _2154;
    assign _2149 = _2117 == _2173;
    assign _2156 = _2149 & _2155;
    assign _2147 = _2066 == _2114;
    assign _2157 = _2147 | _2156;
    assign _2160 = _2065 ? _2159 : _2157;
    assign _2146 = _1742[104:103];
    always @* begin
        case (_2146)
        0:
            _2181 <= vdd;
        1:
            _2181 <= _2160;
        2:
            _2181 <= _2168;
        default:
            _2181 <= _2180;
        endcase
    end
    assign _2145 = ~ _1673;
    assign _2182 = _2145 | _2181;
    assign _2138 = _1742[62:62];
    assign _2137 = _2135 == _2595;
    assign _2139 = _2137 & _2138;
    assign _2140 = _2139 & f_tx_last;
    assign _2141 = ~ _2140;
    assign _2135 = _1742[61:58];
    always @* begin
        case (_2135)
        0:
            _2142 <= _2141;
        1:
            _2142 <= _1629;
        2:
            _2142 <= _1633;
        3:
            _2142 <= _1637;
        4:
            _2142 <= f_tx_empty;
        5:
            _2142 <= _1110;
        6:
            _2142 <= f_flag6;
        7:
            _2142 <= _1657;
        8:
            _2142 <= _531;
        9:
            _2142 <= _1018;
        10:
            _2142 <= _1021;
        11:
            _2142 <= _1024;
        12:
            _2142 <= _790;
        13:
            _2142 <= _1008;
        14:
            _2142 <= _1665;
        default:
            _2142 <= _1014;
        endcase
    end
    assign _2143 = _2142 ^ _2138;
    assign _2130 = _1742[57:42];
    assign _2132 = _2130 == _2609;
    assign _2125 = 17'b00000000000000000;
    assign _2121 = _2067[57:42];
    assign _2122 = { gnd,
                     _2121 };
    assign _2123 = _2122 + _2110;
    always @(posedge _426) begin
        if (_424)
            _2126 <= _2125;
        else
            _2126 <= _2123;
    end
    assign _2127 = _2126 < _2066;
    assign _2128 = ~ _2127;
    assign _2117 = _1742[41:26];
    assign _2119 = _2117 == _2173;
    assign _2070 = 14'b00000000000000;
    assign _2110 = { _2070,
                     _2109 };
    assign _2068 = _2067[41:26];
    assign _2069 = { gnd,
                     _2068 };
    assign _2111 = _2069 + _2110;
    always @(posedge _426) begin
        if (_424)
            _2114 <= _2125;
        else
            _2114 <= _2111;
    end
    assign _2066 = { gnd,
                     _2063 };
    assign _2115 = _2066 < _2114;
    assign _2116 = ~ _2115;
    assign _2120 = _2116 | _2119;
    assign _2129 = _2120 & _2128;
    assign _2062 = _1742[25:24];
    always @* begin
        case (_2062)
        0:
            _2063 <= f_clk0;
        1:
            _2063 <= _1327;
        2:
            _2063 <= _1330;
        default:
            _2063 <= _1330;
        endcase
    end
    assign _2065 = _2063 == _2609;
    assign _2133 = _2065 ? _2132 : _2129;
    assign _2056 = f_changed_all & f_chgmask3;
    assign _2058 = _2056 == _466;
    assign _2059 = ~ _2058;
    assign _2055 = f_chgmask3 == _466;
    assign _2060 = _2055 | _2059;
    assign _2049 = _1742[7:0];
    assign _2047 = _1742[15:8];
    assign _2048 = _1291 ^ _2047;
    assign _2050 = _2048 & _2049;
    assign _2052 = _2050 == _466;
    assign _2053 = f_valid3 & _2052;
    assign _2061 = _2053 & _2060;
    assign _2134 = _2061 & _2133;
    assign _2144 = _2134 & _2143;
    assign _2183 = _2144 & _2182;
    assign _2184 = f_in_eval & _2183;
    assign _2188 = _2184 & _2187;
    assign f_fire3 = _2188 & _1757;
    assign _1722 = f_chgmask0 & f_multi_eff;
    assign _1724 = _1722 == _466;
    assign _1710 = _1613 == _2609;
    assign _1706 = _1613 == _2173;
    assign _1707 = _1706 & _1684;
    assign _1704 = _1334 == _1609;
    assign _1708 = _1704 | _1707;
    assign _1711 = _1333 ? _1710 : _1708;
    assign _1701 = _1700[3:0];
    assign _1703 = _1701 == _2595;
    assign _1712 = _1703 | _1711;
    assign _1696 = _1613 == _2609;
    assign _1692 = _1613 == _2173;
    assign _1693 = _1692 & _1684;
    assign _1690 = _1334 == _1609;
    assign _1694 = _1690 | _1693;
    assign _1697 = _1333 ? _1696 : _1694;
    assign _1688 = _1600 == _2609;
    assign _1683 = { _2627,
                     f_adjage0 };
    assign _1684 = _1331 < _1683;
    assign _1678 = _1600 == _2173;
    assign _1685 = _1678 & _1684;
    assign _1676 = _1334 == _1597;
    assign _1686 = _1676 | _1685;
    assign _1689 = _1333 ? _1688 : _1686;
    assign _1675 = _1287[104:103];
    always @* begin
        case (_1675)
        0:
            _1713 <= vdd;
        1:
            _1713 <= _1689;
        2:
            _1713 <= _1697;
        default:
            _1713 <= _1712;
        endcase
    end
    assign _1674 = ~ _1673;
    assign _1714 = _1674 | _1713;
    assign _1621 = _1287[62:62];
    assign _1620 = _1618 == _2595;
    assign _1622 = _1620 & _1621;
    assign _1626 = _1622 & f_tx_last;
    assign _1627 = ~ _1626;
    assign _1618 = _1287[61:58];
    always @* begin
        case (_1618)
        0:
            _1666 <= _1627;
        1:
            _1666 <= _1629;
        2:
            _1666 <= _1633;
        3:
            _1666 <= _1637;
        4:
            _1666 <= f_tx_empty;
        5:
            _1666 <= _1110;
        6:
            _1666 <= f_flag6;
        7:
            _1666 <= _1657;
        8:
            _1666 <= _531;
        9:
            _1666 <= _1018;
        10:
            _1666 <= _1021;
        11:
            _1666 <= _1024;
        12:
            _1666 <= _790;
        13:
            _1666 <= _1008;
        14:
            _1666 <= _1665;
        default:
            _1666 <= _1014;
        endcase
    end
    assign _1667 = _1666 ^ _1621;
    assign _1613 = _1287[57:42];
    assign _1615 = _1613 == _2609;
    assign _1604 = _1352[57:42];
    assign _1605 = { gnd,
                     _1604 };
    assign _1606 = _1605 + _1593;
    always @(posedge _426) begin
        if (_424)
            _1609 <= _2125;
        else
            _1609 <= _1606;
    end
    assign _1610 = _1609 < _1334;
    assign _1611 = ~ _1610;
    assign _1600 = _1287[41:26];
    assign _1602 = _1600 == _2173;
    assign _1593 = { _2070,
                     _1592 };
    assign _1353 = _1352[41:26];
    assign _1354 = { gnd,
                     _1353 };
    assign _1594 = _1354 + _1593;
    always @(posedge _426) begin
        if (_424)
            _1597 <= _2125;
        else
            _1597 <= _1594;
    end
    assign _1334 = { gnd,
                     _1331 };
    assign _1598 = _1334 < _1597;
    assign _1599 = ~ _1598;
    assign _1603 = _1599 | _1602;
    assign _1612 = _1603 & _1611;
    assign _1321 = _1287[25:24];
    always @* begin
        case (_1321)
        0:
            _1331 <= f_clk0;
        1:
            _1331 <= _1327;
        2:
            _1331 <= _1330;
        default:
            _1331 <= _1330;
        endcase
    end
    assign _1333 = _1331 == _2609;
    assign _1616 = _1333 ? _1615 : _1612;
    assign _1315 = f_changed_all & f_chgmask0;
    assign _1317 = _1315 == _466;
    assign _1318 = ~ _1317;
    assign _1301 = f_chgmask0 == _466;
    assign _1319 = _1301 | _1318;
    assign _1294 = _1287[7:0];
    assign _1292 = _1287[15:8];
    assign _1293 = _1291 ^ _1292;
    assign _1295 = _1293 & _1294;
    assign _1297 = _1295 == _466;
    assign _1275 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    assign _6026 = f_beat + _744;
    assign _6022 = _4663 ? _703 : f_beat;
    assign _6017 = f_policy == _2657;
    assign _6019 = _6017 ? _703 : f_beat;
    assign _2563 = f_changed_all & f_watch;
    assign _2565 = _2563 == _466;
    assign _2566 = ~ _2565;
    assign _2561 = ~ _2190;
    assign _2562 = f_in_eval & _2561;
    assign f_unexp_now = _2562 & _2566;
    assign _3763 = ~ f_amb_now;
    assign _3764 = _2560 & _3763;
    assign _3766 = _3764 ? _2345 : _3762;
    assign _3767 = _2190 ? _3762 : _3766;
    assign _3762 = f_act_en ? _2343 : _2558;
    assign _3760 = _1263 == _2657;
    assign _3768 = _3760 ? _3767 : _3762;
    assign _125 = _3768;
    always @(posedge _426) begin
        if (_424)
            _2558 <= _2343;
        else
            _2558 <= _125;
    end
    assign _2559 = ~ _2558;
    assign _6011 = { _2627,
                     _4566 };
    assign _6007 = 16'b0000000000000001;
    assign _6008 = f_clk0 + _6007;
    assign _6004 = f_clk0 == _2609;
    assign _6005 = ~ _6004;
    assign _6006 = f_tick & _6005;
    assign _6009 = _6006 ? _6008 : f_clk0;
    assign _4552 = _1374[26:24];
    assign _4550 = _1742[93:91];
    assign _4549 = _1736[93:91];
    assign _4548 = _1730[93:91];
    assign _4547 = _1287[93:91];
    assign _2041 = f_chgmask2 & f_multi_eff;
    assign _2043 = _2041 == _466;
    assign _2034 = _1986 == _2609;
    assign _2030 = _1986 == _2173;
    assign _2031 = _2030 & _2011;
    assign _2028 = _1922 == _1982;
    assign _2032 = _2028 | _2031;
    assign _2035 = _1921 ? _2034 : _2032;
    assign _2025 = _1700[3:0];
    assign _2027 = _2025 == _2595;
    assign _2036 = _2027 | _2035;
    assign _2023 = _1986 == _2609;
    assign _2019 = _1986 == _2173;
    assign _2020 = _2019 & _2011;
    assign _2017 = _1922 == _1982;
    assign _2021 = _2017 | _2020;
    assign _2024 = _1921 ? _2023 : _2021;
    assign _2015 = _1973 == _2609;
    assign _2010 = { _2627,
                     f_adjage2 };
    assign _2011 = _1919 < _2010;
    assign _2005 = _1973 == _2173;
    assign _2012 = _2005 & _2011;
    assign _2003 = _1922 == _1970;
    assign _2013 = _2003 | _2012;
    assign _2016 = _1921 ? _2015 : _2013;
    assign _2002 = _1736[104:103];
    always @* begin
        case (_2002)
        0:
            _2037 <= vdd;
        1:
            _2037 <= _2016;
        2:
            _2037 <= _2024;
        default:
            _2037 <= _2036;
        endcase
    end
    assign _2001 = ~ _1673;
    assign _2038 = _2001 | _2037;
    assign _1994 = _1736[62:62];
    assign _1993 = _1991 == _2595;
    assign _1995 = _1993 & _1994;
    assign _1996 = _1995 & f_tx_last;
    assign _1997 = ~ _1996;
    assign _1991 = _1736[61:58];
    always @* begin
        case (_1991)
        0:
            _1998 <= _1997;
        1:
            _1998 <= _1629;
        2:
            _1998 <= _1633;
        3:
            _1998 <= _1637;
        4:
            _1998 <= f_tx_empty;
        5:
            _1998 <= _1110;
        6:
            _1998 <= f_flag6;
        7:
            _1998 <= _1657;
        8:
            _1998 <= _531;
        9:
            _1998 <= _1018;
        10:
            _1998 <= _1021;
        11:
            _1998 <= _1024;
        12:
            _1998 <= _790;
        13:
            _1998 <= _1008;
        14:
            _1998 <= _1665;
        default:
            _1998 <= _1014;
        endcase
    end
    assign _1999 = _1998 ^ _1994;
    assign _1986 = _1736[57:42];
    assign _1988 = _1986 == _2609;
    assign _1977 = _1923[57:42];
    assign _1978 = { gnd,
                     _1977 };
    assign _1979 = _1978 + _1966;
    always @(posedge _426) begin
        if (_424)
            _1982 <= _2125;
        else
            _1982 <= _1979;
    end
    assign _1983 = _1982 < _1922;
    assign _1984 = ~ _1983;
    assign _1973 = _1736[41:26];
    assign _1975 = _1973 == _2173;
    assign _1966 = { _2070,
                     _1965 };
    assign _1924 = _1923[41:26];
    assign _1925 = { gnd,
                     _1924 };
    assign _1967 = _1925 + _1966;
    always @(posedge _426) begin
        if (_424)
            _1970 <= _2125;
        else
            _1970 <= _1967;
    end
    assign _1922 = { gnd,
                     _1919 };
    assign _1971 = _1922 < _1970;
    assign _1972 = ~ _1971;
    assign _1976 = _1972 | _1975;
    assign _1985 = _1976 & _1984;
    assign _1918 = _1736[25:24];
    always @* begin
        case (_1918)
        0:
            _1919 <= f_clk0;
        1:
            _1919 <= _1327;
        2:
            _1919 <= _1330;
        default:
            _1919 <= _1330;
        endcase
    end
    assign _1921 = _1919 == _2609;
    assign _1989 = _1921 ? _1988 : _1985;
    assign _1912 = f_changed_all & f_chgmask2;
    assign _1914 = _1912 == _466;
    assign _1915 = ~ _1914;
    assign _1911 = f_chgmask2 == _466;
    assign _1916 = _1911 | _1915;
    assign _1905 = _1736[7:0];
    assign _1903 = _1736[15:8];
    assign _1904 = _1291 ^ _1903;
    assign _1906 = _1904 & _1905;
    assign _1908 = _1906 == _466;
    assign _1909 = f_valid2 & _1908;
    assign _1917 = _1909 & _1916;
    assign _1990 = _1917 & _1989;
    assign _2000 = _1990 & _1999;
    assign _2039 = _2000 & _2038;
    assign _2040 = f_in_eval & _2039;
    assign _2044 = _2040 & _2043;
    assign f_fire2 = _2044 & _1757;
    assign _2194 = f_fire2 ? _2657 : _2572;
    assign _1756 = f_policy == _2656;
    assign f_valid3 = _1742[111:111];
    assign _1746 = f_valid3 ? f_chgmask3 : _466;
    assign f_valid2 = _1736[111:111];
    assign _1740 = f_valid2 ? f_chgmask2 : _466;
    assign _1734 = f_valid1 ? f_chgmask1 : _466;
    assign _1728 = f_valid0 ? f_chgmask0 : _466;
    assign _1729 = f_watch | _1728;
    assign _1735 = _1729 | _1734;
    assign _1741 = _1735 | _1740;
    assign f_relevant = _1741 | _1746;
    assign _1748 = f_multi_eff & f_relevant;
    assign _1750 = _1748 == _466;
    assign _1751 = ~ _1750;
    assign f_amb_now = f_in_eval & _1751;
    assign _1753 = ~ f_amb_now;
    assign _1757 = _1753 | _1756;
    assign _1720 = f_changed & f_chg_now;
    assign _3773 = f_changed & f_chg_now;
    assign _3774 = _1719 | _3773;
    assign _3770 = _1263 == _2657;
    assign _3772 = _3770 ? _466 : _1719;
    assign _3769 = _1263 == _2656;
    assign _3775 = _3769 ? _3774 : _3772;
    assign _3777 = _2438 ? _466 : _3775;
    assign _126 = _3777;
    always @(posedge _426) begin
        if (_424)
            _1719 <= _466;
        else
            _1719 <= _126;
    end
    assign f_multi_eff = _1719 | _1720;
    assign _1897 = f_chgmask1 & f_multi_eff;
    assign _1899 = _1897 == _466;
    assign _1890 = _1842 == _2609;
    assign _1886 = _1842 == _2173;
    assign _1887 = _1886 & _1867;
    assign _1884 = _1778 == _1838;
    assign _1888 = _1884 | _1887;
    assign _1891 = _1777 ? _1890 : _1888;
    assign _1699 = 16'b1010110011100001;
    assign _3782 = _1700[10:10];
    assign _3781 = _1700[12:12];
    assign _3783 = _3781 ^ _3782;
    assign _3780 = _1700[13:13];
    assign _3784 = _3780 ^ _3783;
    assign _3779 = _1700[15:15];
    assign _3785 = _3779 ^ _3784;
    assign _3778 = _1700[14:0];
    assign _3786 = { _3778,
                     _3785 };
    assign _127 = _3786;
    always @(posedge _426) begin
        if (_424)
            _1700 <= _1699;
        else
            _1700 <= _127;
    end
    assign _1881 = _1700[3:0];
    assign _1883 = _1881 == _2595;
    assign _1892 = _1883 | _1891;
    assign _1879 = _1842 == _2609;
    assign _1875 = _1842 == _2173;
    assign _1876 = _1875 & _1867;
    assign _1873 = _1778 == _1838;
    assign _1877 = _1873 | _1876;
    assign _1880 = _1777 ? _1879 : _1877;
    assign _1871 = _1829 == _2609;
    assign _1866 = { _2627,
                     f_adjage1 };
    assign _1867 = _1775 < _1866;
    assign _1861 = _1829 == _2173;
    assign _1868 = _1861 & _1867;
    assign _1859 = _1778 == _1826;
    assign _1869 = _1859 | _1868;
    assign _1872 = _1777 ? _1871 : _1869;
    assign _1858 = _1730[104:103];
    always @* begin
        case (_1858)
        0:
            _1893 <= vdd;
        1:
            _1893 <= _1872;
        2:
            _1893 <= _1880;
        default:
            _1893 <= _1892;
        endcase
    end
    assign _129 = host_role;
    assign _3787 = _2438 ? _129 : _1671;
    assign _130 = _3787;
    always @(posedge _426) begin
        if (_424)
            _1671 <= _3478;
        else
            _1671 <= _130;
    end
    assign _1673 = _1671 == _2657;
    assign _1857 = ~ _1673;
    assign _1894 = _1857 | _1893;
    assign _3791 = _998 ? _2345 : _3789;
    assign _3789 = _956 ? _2345 : _1014;
    assign _3792 = _941 ? _3791 : _3789;
    assign _3794 = _755 ? _2343 : _3792;
    assign _3796 = _753 ? _2343 : _3794;
    assign _131 = _3796;
    always @(posedge _426) begin
        if (_424)
            _1014 <= _2343;
        else
            _1014 <= _131;
    end
    assign _4294 = _3815[7:0];
    assign _4295 = _4294 == _4093;
    assign _4260 = _3815[7:0];
    assign _4261 = _4260 + _4093;
    assign _4262 = { _466,
                     _4261 };
    assign _4256 = 16'b1010000000000001;
    assign _4254 = _4248[15:1];
    assign _4255 = { _2343,
                     _4254 };
    assign _4257 = _4255 ^ _4256;
    assign _4251 = _4248[15:1];
    assign _4252 = { _2343,
                     _4251 };
    assign _4244 = _4238[15:1];
    assign _4245 = { _2343,
                     _4244 };
    assign _4247 = _4245 ^ _4256;
    assign _4241 = _4238[15:1];
    assign _4242 = { _2343,
                     _4241 };
    assign _4234 = _4228[15:1];
    assign _4235 = { _2343,
                     _4234 };
    assign _4237 = _4235 ^ _4256;
    assign _4231 = _4228[15:1];
    assign _4232 = { _2343,
                     _4231 };
    assign _4224 = _4218[15:1];
    assign _4225 = { _2343,
                     _4224 };
    assign _4227 = _4225 ^ _4256;
    assign _4221 = _4218[15:1];
    assign _4222 = { _2343,
                     _4221 };
    assign _4214 = _4208[15:1];
    assign _4215 = { _2343,
                     _4214 };
    assign _4217 = _4215 ^ _4256;
    assign _4211 = _4208[15:1];
    assign _4212 = { _2343,
                     _4211 };
    assign _4204 = _4198[15:1];
    assign _4205 = { _2343,
                     _4204 };
    assign _4207 = _4205 ^ _4256;
    assign _4201 = _4198[15:1];
    assign _4202 = { _2343,
                     _4201 };
    assign _4194 = _4188[15:1];
    assign _4195 = { _2343,
                     _4194 };
    assign _4197 = _4195 ^ _4256;
    assign _4191 = _4188[15:1];
    assign _4192 = { _2343,
                     _4191 };
    assign _4184 = _4178[15:1];
    assign _4185 = { _2343,
                     _4184 };
    assign _4187 = _4185 ^ _4256;
    assign _4181 = _4178[15:1];
    assign _4182 = { _2343,
                     _4181 };
    assign _4177 = { _466,
                     _4093 };
    assign _4178 = _3815 ^ _4177;
    assign _4179 = _4178[0:0];
    assign _4188 = _4179 ? _4187 : _4182;
    assign _4189 = _4188[0:0];
    assign _4198 = _4189 ? _4197 : _4192;
    assign _4199 = _4198[0:0];
    assign _4208 = _4199 ? _4207 : _4202;
    assign _4209 = _4208[0:0];
    assign _4218 = _4209 ? _4217 : _4212;
    assign _4219 = _4218[0:0];
    assign _4228 = _4219 ? _4227 : _4222;
    assign _4229 = _4228[0:0];
    assign _4238 = _4229 ? _4237 : _4232;
    assign _4239 = _4238[0:0];
    assign _4248 = _4239 ? _4247 : _4242;
    assign _4249 = _4248[0:0];
    assign _4258 = _4249 ? _4257 : _4252;
    assign _4172 = 8'b00000111;
    assign _4169 = _4164[6:0];
    assign _4171 = { _4169,
                     _2343 };
    assign _4173 = _4171 ^ _4172;
    assign _4166 = _4164[6:0];
    assign _4168 = { _4166,
                     _2343 };
    assign _4159 = _4154[6:0];
    assign _4161 = { _4159,
                     _2343 };
    assign _4163 = _4161 ^ _4172;
    assign _4156 = _4154[6:0];
    assign _4158 = { _4156,
                     _2343 };
    assign _4149 = _4144[6:0];
    assign _4151 = { _4149,
                     _2343 };
    assign _4153 = _4151 ^ _4172;
    assign _4146 = _4144[6:0];
    assign _4148 = { _4146,
                     _2343 };
    assign _4139 = _4134[6:0];
    assign _4141 = { _4139,
                     _2343 };
    assign _4143 = _4141 ^ _4172;
    assign _4136 = _4134[6:0];
    assign _4138 = { _4136,
                     _2343 };
    assign _4129 = _4124[6:0];
    assign _4131 = { _4129,
                     _2343 };
    assign _4133 = _4131 ^ _4172;
    assign _4126 = _4124[6:0];
    assign _4128 = { _4126,
                     _2343 };
    assign _4119 = _4114[6:0];
    assign _4121 = { _4119,
                     _2343 };
    assign _4123 = _4121 ^ _4172;
    assign _4116 = _4114[6:0];
    assign _4118 = { _4116,
                     _2343 };
    assign _4109 = _4104[6:0];
    assign _4111 = { _4109,
                     _2343 };
    assign _4113 = _4111 ^ _4172;
    assign _4106 = _4104[6:0];
    assign _4108 = { _4106,
                     _2343 };
    assign _4099 = _4094[6:0];
    assign _4101 = { _4099,
                     _2343 };
    assign _4103 = _4101 ^ _4172;
    assign _4096 = _4094[6:0];
    assign _4098 = { _4096,
                     _2343 };
    always @(posedge _426) begin
        if (_424)
            _4092 <= _466;
        else
            _4092 <= _4089;
    end
    assign _3818 = _137[2:2];
    assign _4093 = _3818 ? _4092 : f_eng_d;
    assign _3817 = _3815[7:0];
    assign _4094 = _3817 ^ _4093;
    assign _4095 = _4094[7:7];
    assign _4104 = _4095 ? _4103 : _4098;
    assign _4105 = _4104[7:7];
    assign _4114 = _4105 ? _4113 : _4108;
    assign _4115 = _4114[7:7];
    assign _4124 = _4115 ? _4123 : _4118;
    assign _4125 = _4124[7:7];
    assign _4134 = _4125 ? _4133 : _4128;
    assign _4135 = _4134[7:7];
    assign _4144 = _4135 ? _4143 : _4138;
    assign _4145 = _4144[7:7];
    assign _4154 = _4145 ? _4153 : _4148;
    assign _4155 = _4154[7:7];
    assign _4164 = _4155 ? _4163 : _4158;
    assign _4165 = _4164[7:7];
    assign _4174 = _4165 ? _4173 : _4168;
    assign _4175 = { _466,
                     _4174 };
    assign _3811 = _3797 == _2657;
    assign _3814 = _3811 ? _2609 : _2173;
    assign _4266 = _3797 == _3478;
    assign _4268 = _4266 ? _2173 : _3814;
    assign _4264 = _3806 ? _4263 : _451;
    assign _4269 = _3800 ? _4268 : _4264;
    assign _132 = _4269;
    always @(posedge _426) begin
        if (_424)
            _451 <= _2173;
        else
            _451 <= _132;
    end
    assign _4285 = _3806 ? _2343 : _3809;
    assign _4281 = f_w_rx_pin[2:2];
    assign _4279 = f_w_rx_op == _3478;
    assign _4280 = _2190 & _4279;
    assign _4282 = _4280 & _4281;
    assign _4277 = _4276 | _293;
    assign _4283 = _4277 | _4282;
    assign _4287 = _4283 ? _2345 : _4285;
    assign _4289 = _3800 ? _2343 : _4287;
    assign _133 = _4289;
    always @(posedge _426) begin
        if (_424)
            _3809 <= _2343;
        else
            _3809 <= _133;
    end
    assign _3815 = _3809 ? _3814 : _451;
    always @* begin
        case (_3797)
        0:
            _4263 <= _3815;
        1:
            _4263 <= _4175;
        2:
            _4263 <= _4258;
        default:
            _4263 <= _4262;
        endcase
    end
    assign _4293 = _4263 == _2173;
    assign _4291 = _3797 == _2572;
    assign _4296 = _4291 ? _4295 : _4293;
    assign _3802 = f_act_en & _2306;
    always @(posedge _426) begin
        if (_424)
            _3805 <= _2343;
        else
            _3805 <= _3802;
    end
    assign _3801 = _137[2:2];
    assign _3806 = _3801 ? _3805 : f_eng_push;
    assign _4297 = _3806 ? _4296 : _1664;
    assign _3797 = _137[1:0];
    assign _3799 = _3797 == _3478;
    assign _3800 = _2438 | _3799;
    assign _4299 = _3800 ? _2343 : _4297;
    assign _134 = _4299;
    always @(posedge _426) begin
        if (_424)
            _1664 <= _2343;
        else
            _1664 <= _134;
    end
    assign _4306 = _4305 ^ _141;
    assign _4307 = _4306 & _139;
    assign _4309 = _4307 == _2173;
    assign _4300 = ~ _315;
    assign _4310 = _4300 & _4309;
    assign _4312 = _4310 ? _2345 : _1011;
    assign _4313 = _1143 ? _4312 : _1011;
    assign _4314 = _998 ? _1011 : _4313;
    assign _4315 = _941 ? _4314 : _1011;
    assign _4317 = _755 ? _2343 : _4315;
    assign _4319 = _753 ? _2343 : _4317;
    assign _135 = _4319;
    always @(posedge _426) begin
        if (_424)
            _1011 <= _2343;
        else
            _1011 <= _135;
    end
    assign _137 = host_crc_cfg;
    assign _1658 = _137[1:0];
    assign _1660 = _1658 == _3478;
    assign _1661 = ~ _1660;
    assign _1665 = _1661 ? _1664 : _1011;
    assign _139 = host_lane1_sync_mask;
    assign _141 = host_lane1_sync;
    assign _4357 = g_crc[31:16];
    assign _4358 = _4357 ^ _141;
    assign _4359 = _4358 & _139;
    assign _4361 = _4359 == _2173;
    assign _4332 = _989 == _4331;
    assign _4333 = ~ _4332;
    assign _4335 = _4326 ? _4334 : g_crc_bad;
    assign _4336 = _1143 ? _4335 : g_crc_bad;
    assign _4337 = _998 ? g_crc_bad : _4336;
    assign _4338 = _941 ? _4337 : g_crc_bad;
    assign _4340 = _755 ? _2343 : _4338;
    assign _142 = _4340;
    always @(posedge _426) begin
        if (_424)
            g_crc_bad <= _2343;
        else
            g_crc_bad <= _142;
    end
    assign _4334 = g_crc_bad | _4333;
    assign _4351 = ~ _4334;
    assign _4349 = 6'b000001;
    assign _4350 = g_left == _4349;
    assign _4352 = _4350 ? _4351 : _1008;
    assign _4353 = _4326 ? _4352 : _1008;
    assign _4354 = _1143 ? _4353 : _1008;
    assign _4355 = _998 ? _1008 : _4354;
    assign _4356 = _941 ? _4355 : _1008;
    assign _4344 = ~ _753;
    assign _4342 = ~ _755;
    assign _4341 = g_rx_push & _315;
    assign _4343 = _4341 & _4342;
    assign _4345 = _4343 & _4344;
    assign _143 = _4345;
    always @(posedge _426) begin
        if (_424)
            g_resid_chk <= _2343;
        else
            g_resid_chk <= _143;
    end
    assign _4362 = g_resid_chk ? _4361 : _4356;
    assign _4364 = _755 ? _2343 : _4362;
    assign _4366 = _753 ? _2343 : _4364;
    assign _144 = _4366;
    always @(posedge _426) begin
        if (_424)
            _1008 <= _2343;
        else
            _1008 <= _144;
    end
    assign _4370 = _743 ? _2345 : _4368;
    assign _4368 = _701 ? _2345 : _1024;
    assign _4371 = _686 ? _4370 : _4368;
    assign _4373 = _493 ? _2343 : _4371;
    assign _4375 = _491 ? _2343 : _4373;
    assign _145 = _4375;
    always @(posedge _426) begin
        if (_424)
            _1024 <= _2343;
        else
            _1024 <= _145;
    end
    assign _4382 = _4381 ^ _150;
    assign _4383 = _4382 & _148;
    assign _4385 = _4383 == _2173;
    assign _4376 = ~ _371;
    assign _4386 = _4376 & _4385;
    assign _4388 = _4386 ? _2345 : _1021;
    assign _4389 = _1027 ? _4388 : _1021;
    assign _4390 = _743 ? _1021 : _4389;
    assign _4391 = _686 ? _4390 : _1021;
    assign _4393 = _493 ? _2343 : _4391;
    assign _4395 = _491 ? _2343 : _4393;
    assign _146 = _4395;
    always @(posedge _426) begin
        if (_424)
            _1021 <= _2343;
        else
            _1021 <= _146;
    end
    assign _148 = host_lane0_sync_mask;
    assign _150 = host_lane0_sync;
    assign _4433 = g_crc_0[31:16];
    assign _4434 = _4433 ^ _150;
    assign _4435 = _4434 & _148;
    assign _4437 = _4435 == _2173;
    assign _4408 = _734 == _4407;
    assign _4409 = ~ _4408;
    assign _4411 = _4402 ? _4410 : g_crc_bad_0;
    assign _4412 = _1027 ? _4411 : g_crc_bad_0;
    assign _4413 = _743 ? g_crc_bad_0 : _4412;
    assign _4414 = _686 ? _4413 : g_crc_bad_0;
    assign _4416 = _493 ? _2343 : _4414;
    assign _151 = _4416;
    always @(posedge _426) begin
        if (_424)
            g_crc_bad_0 <= _2343;
        else
            g_crc_bad_0 <= _151;
    end
    assign _4410 = g_crc_bad_0 | _4409;
    assign _4427 = ~ _4410;
    assign _4426 = g_left_0 == _4349;
    assign _4428 = _4426 ? _4427 : _1018;
    assign _4429 = _4402 ? _4428 : _1018;
    assign _4430 = _1027 ? _4429 : _1018;
    assign _4431 = _743 ? _1018 : _4430;
    assign _4432 = _686 ? _4431 : _1018;
    assign _4420 = ~ _491;
    assign _4418 = ~ _493;
    assign _4417 = g_rx_push_0 & _371;
    assign _4419 = _4417 & _4418;
    assign _4421 = _4419 & _4420;
    assign _152 = _4421;
    always @(posedge _426) begin
        if (_424)
            g_resid_chk_0 <= _2343;
        else
            g_resid_chk_0 <= _152;
    end
    assign _4438 = g_resid_chk_0 ? _4437 : _4432;
    assign _4440 = _493 ? _2343 : _4438;
    assign _4442 = _491 ? _2343 : _4440;
    assign _153 = _4442;
    always @(posedge _426) begin
        if (_424)
            _1018 <= _2343;
        else
            _1018 <= _153;
    end
    assign _155 = host_match_addr;
    assign _1656 = _155[6:0];
    assign _1655 = f_rx_sr[7:1];
    assign _1657 = _1655 == _1656;
    assign _1653 = f_rx_sr[7:7];
    assign _1651 = f_rx_sr[6:6];
    assign _1649 = f_rx_sr[5:5];
    assign _1647 = f_rx_sr[4:4];
    assign _1645 = f_rx_sr[3:3];
    assign _1643 = f_rx_sr[2:2];
    assign _1641 = f_rx_sr[1:1];
    assign _1640 = f_rx_sr[0:0];
    assign _1642 = _1640 ^ _1641;
    assign _1644 = _1642 ^ _1643;
    assign _1646 = _1644 ^ _1645;
    assign _1648 = _1646 ^ _1647;
    assign _1650 = _1648 ^ _1649;
    assign _1652 = _1650 ^ _1651;
    assign f_flag6 = _1652 ^ _1653;
    assign _1109 = 6'b100000;
    assign _4497 = 6'b000000;
    assign _4480 = f_rx_used + _4349;
    assign _4478 = f_rx_used - _4349;
    assign _4481 = _3264 ? _4480 : _4478;
    assign _4474 = f_rx_rc - _4349;
    assign _4475 = _3278 ? _4474 : f_rx_rc;
    assign _4470 = ~ _293;
    assign _4464 = ~ f_eng_push;
    assign _4465 = _4276 & _4464;
    assign _4453 = _4276 & f_eng_push;
    assign _4452 = _4451 | _4276;
    assign _4454 = _2235 ? _4453 : _4452;
    assign _4447 = ~ _2235;
    assign _4448 = _4447 & _4276;
    assign _4455 = f_eng_wait ? _4454 : _4448;
    assign _4444 = ~ f_eng_push;
    assign _4443 = ~ f_eng_wait;
    assign _4445 = _4443 & _4444;
    assign _4446 = _293 | _4445;
    assign _4457 = _4446 ? _2343 : _4455;
    assign _156 = _4457;
    always @(posedge _426) begin
        if (_424)
            _4451 <= _2343;
        else
            _4451 <= _156;
    end
    assign _4466 = _4451 | _4465;
    assign _4463 = f_eng_wait & _2235;
    assign _4467 = _4463 & _4466;
    assign _4460 = ~ f_eng_push;
    assign _4461 = _4460 | _2235;
    assign _4272 = f_w_rx_pin[1:1];
    assign _4270 = ~ f_entry_now;
    assign _4271 = _2208 & _4270;
    assign _4273 = _4271 & _4272;
    always @(posedge _426) begin
        if (_424)
            _4276 <= _2343;
        else
            _4276 <= _4273;
    end
    assign _4458 = ~ f_eng_wait;
    assign _4459 = _4458 & _4276;
    assign _4462 = _4459 & _4461;
    assign _4468 = _4462 | _4467;
    assign _157 = _4468;
    assign _4471 = _157 & _4470;
    assign _4469 = ~ _291;
    assign _4472 = _4469 | _4471;
    assign _4483 = _4472 ? _4482 : _4475;
    always @(posedge _426) begin
        if (_424)
            _4486 <= _4497;
        else
            _4486 <= _4483;
    end
    assign f_rx_rc = _4486;
    assign _3260 = f_rx_rc == _4497;
    assign _3277 = ~ _3260;
    assign _160 = host_rx_pop;
    assign _3278 = _160 & _3277;
    assign _3263 = ~ _293;
    assign _3261 = ~ _1110;
    assign _4493 = ~ _4492;
    assign _4489 = f_eng_wait | f_eng_push;
    assign _4487 = _1142 | _1224;
    assign _4488 = _1108 | _4487;
    assign _4490 = _4488 | _4489;
    assign _4494 = _4490 & _4493;
    assign f_rx_push = _4494;
    assign _3262 = f_rx_push & _3261;
    assign _3264 = _3262 & _3263;
    assign _4476 = _3264 ^ _3278;
    assign _4482 = _4476 ? _4481 : f_rx_used;
    assign _4495 = _293 ? _4475 : _4482;
    always @(posedge _426) begin
        if (_424)
            _4498 <= _4497;
        else
            _4498 <= _4495;
    end
    assign f_rx_used = _4498;
    assign _1110 = f_rx_used == _1109;
    assign _1637 = f_rx_sr[0:0];
    assign _4518 = f_tx_sr[7:1];
    assign _4519 = { vdd,
                     _4518 };
    assign _4514 = f_tx_sr[7:4];
    assign _4513 = 4'b1111;
    assign _4515 = { _4513,
                     _4514 };
    assign _4511 = f_tx_sr[7:2];
    assign _4512 = { _2572,
                     _4511 };
    assign _4508 = f_tx_sr[7:1];
    assign _4509 = { vdd,
                     _4508 };
    assign _3536 = f_w_rx_pin[1:0];
    assign _3534 = f_w_rx_op == _3478;
    assign _3537 = _3534 ? _3536 : _3478;
    always @* begin
        case (_3537)
        0:
            _4517 <= _4509;
        1:
            _4517 <= _4512;
        2:
            _4517 <= _4515;
        default:
            _4517 <= _1131;
        endcase
    end
    assign _4520 = f_entry_now ? _4519 : _4517;
    assign _4506 = _4089[7:7];
    assign _4505 = _4089[6:6];
    assign _4504 = _4089[5:5];
    assign _4503 = _4089[4:4];
    assign _4502 = _4089[3:3];
    assign _4501 = _4089[2:2];
    assign _4500 = _4089[1:1];
    assign _4499 = _4089[0:0];
    assign _4507 = { _4499,
                     _4500,
                     _4501,
                     _4502,
                     _4503,
                     _4504,
                     _4505,
                     _4506 };
    assign _4089 = f_tx_empty ? _1131 : _4087;
    always @* begin
        case (f_a_tx_op)
        0:
            _4521 <= f_tx_sr;
        1:
            _4521 <= _4089;
        2:
            _4521 <= _4507;
        default:
            _4521 <= _4520;
        endcase
    end
    assign _4522 = f_act_en ? _4521 : f_tx_sr;
    assign _163 = _4522;
    always @(posedge _426) begin
        if (_424)
            f_tx_sr <= _466;
        else
            f_tx_sr <= _163;
    end
    assign _1633 = f_tx_sr[0:0];
    assign _165 = host_cnt_b;
    assign _4533 = _454 + _1135;
    assign _167 = host_cnt_a;
    assign _169 = host_cnt_updown;
    assign _4534 = _169 ? _4533 : _167;
    assign _4531 = _454 - _1135;
    assign _4528 = _1374[30:29];
    assign _4526 = _1742[99:98];
    assign _4525 = _1736[99:98];
    assign _4524 = _1730[99:98];
    assign _4523 = _1287[99:98];
    always @* begin
        case (f_winner)
        0:
            _4527 <= _4523;
        1:
            _4527 <= _4524;
        2:
            _4527 <= _4525;
        default:
            _4527 <= _4526;
        endcase
    end
    assign _4529 = f_entry_now ? _4528 : _4527;
    always @* begin
        case (_4529)
        0:
            _4535 <= _454;
        1:
            _4535 <= _4531;
        2:
            _4535 <= _4534;
        default:
            _4535 <= _165;
        endcase
    end
    assign _4536 = f_act_en ? _4535 : _454;
    assign _170 = _4536;
    always @(posedge _426) begin
        if (_424)
            _454 <= _466;
        else
            _454 <= _170;
    end
    assign _1629 = _454 == _466;
    assign f_tx_head_mark = _4086[8:8];
    assign _4543 = ~ f_tx_empty;
    assign _4545 = _4543 & f_tx_head_mark;
    assign _4540 = f_a_tx_op == _2657;
    assign _4538 = f_a_tx_op == _2656;
    assign _4541 = _4538 | _4540;
    assign _4542 = f_act_en & _4541;
    assign _4546 = _4542 ? _4545 : f_tx_last;
    assign _171 = _4546;
    always @(posedge _426) begin
        if (_424)
            f_tx_last <= _2343;
        else
            f_tx_last <= _171;
    end
    assign _1850 = _1730[62:62];
    assign _1849 = _1847 == _2595;
    assign _1851 = _1849 & _1850;
    assign _1852 = _1851 & f_tx_last;
    assign _1853 = ~ _1852;
    assign _1847 = _1730[61:58];
    always @* begin
        case (_1847)
        0:
            _1854 <= _1853;
        1:
            _1854 <= _1629;
        2:
            _1854 <= _1633;
        3:
            _1854 <= _1637;
        4:
            _1854 <= f_tx_empty;
        5:
            _1854 <= _1110;
        6:
            _1854 <= f_flag6;
        7:
            _1854 <= _1657;
        8:
            _1854 <= _531;
        9:
            _1854 <= _1018;
        10:
            _1854 <= _1021;
        11:
            _1854 <= _1024;
        12:
            _1854 <= _790;
        13:
            _1854 <= _1008;
        14:
            _1854 <= _1665;
        default:
            _1854 <= _1014;
        endcase
    end
    assign _1855 = _1854 ^ _1850;
    assign _1842 = _1730[57:42];
    assign _1844 = _1842 == _2609;
    assign _1833 = _1779[57:42];
    assign _1834 = { gnd,
                     _1833 };
    assign _1835 = _1834 + _1822;
    always @(posedge _426) begin
        if (_424)
            _1838 <= _2125;
        else
            _1838 <= _1835;
    end
    assign _1839 = _1838 < _1778;
    assign _1840 = ~ _1839;
    assign _1829 = _1730[41:26];
    assign _1831 = _1829 == _2173;
    assign _1822 = { _2070,
                     _1821 };
    assign _1780 = _1779[41:26];
    assign _1781 = { gnd,
                     _1780 };
    assign _1823 = _1781 + _1822;
    always @(posedge _426) begin
        if (_424)
            _1826 <= _2125;
        else
            _1826 <= _1823;
    end
    assign _1778 = { gnd,
                     _1775 };
    assign _1827 = _1778 < _1826;
    assign _1828 = ~ _1827;
    assign _1832 = _1828 | _1831;
    assign _1841 = _1832 & _1840;
    assign _4567 = { _2627,
                     _4566 };
    assign _4561 = _1330 + _6007;
    assign _4557 = _1330 == _2609;
    assign _4558 = ~ _4557;
    assign _4559 = f_tick & _4558;
    assign _4562 = _4559 ? _4561 : _1330;
    assign _4554 = f_a_rst[2:2];
    assign _4555 = f_act_en & _4554;
    assign _4568 = _4555 ? _4567 : _4562;
    assign _4570 = _2438 ? _2173 : _4568;
    assign _172 = _4570;
    always @(posedge _426) begin
        if (_424)
            _1330 <= _2173;
        else
            _1330 <= _172;
    end
    assign _2101 = _2071[0:0];
    assign _2103 = _2101 ? _1585 : _703;
    assign _2098 = _2071[1:1];
    assign _2100 = _2098 ? _1559 : _703;
    assign _2104 = _2100 < _2103;
    assign _2105 = _2104 ? _2103 : _2100;
    assign _2093 = _2071[2:2];
    assign _2095 = _2093 ? _1531 : _703;
    assign _2090 = _2071[3:3];
    assign _2092 = _2090 ? _1505 : _703;
    assign _2096 = _2092 < _2095;
    assign _2097 = _2096 ? _2095 : _2092;
    assign _2106 = _2097 < _2105;
    assign _2107 = _2106 ? _2105 : _2097;
    assign _2083 = _2071[4:4];
    assign _2085 = _2083 ? _1475 : _703;
    assign _2080 = _2071[5:5];
    assign _2082 = _2080 ? _1449 : _703;
    assign _2086 = _2082 < _2085;
    assign _2087 = _2086 ? _2085 : _2082;
    assign _2075 = _2071[6:6];
    assign _2077 = _2075 ? _1421 : _703;
    assign _2067 = _1351[511:400];
    assign _2071 = _2067[23:16];
    assign _2072 = _2071[7:7];
    assign _2074 = _2072 ? _1395 : _703;
    assign _2078 = _2074 < _2077;
    assign _2079 = _2078 ? _2077 : _2074;
    assign _2088 = _2079 < _2087;
    assign _2089 = _2088 ? _2087 : _2079;
    assign _2108 = _2089 < _2107;
    assign _2109 = _2108 ? _2107 : _2089;
    always @(posedge _426) begin
        if (_424)
            f_adjage3 <= _703;
        else
            f_adjage3 <= _2109;
    end
    assign _1957 = _1927[0:0];
    assign _1959 = _1957 ? _1585 : _703;
    assign _1954 = _1927[1:1];
    assign _1956 = _1954 ? _1559 : _703;
    assign _1960 = _1956 < _1959;
    assign _1961 = _1960 ? _1959 : _1956;
    assign _1949 = _1927[2:2];
    assign _1951 = _1949 ? _1531 : _703;
    assign _1946 = _1927[3:3];
    assign _1948 = _1946 ? _1505 : _703;
    assign _1952 = _1948 < _1951;
    assign _1953 = _1952 ? _1951 : _1948;
    assign _1962 = _1953 < _1961;
    assign _1963 = _1962 ? _1961 : _1953;
    assign _1939 = _1927[4:4];
    assign _1941 = _1939 ? _1475 : _703;
    assign _1936 = _1927[5:5];
    assign _1938 = _1936 ? _1449 : _703;
    assign _1942 = _1938 < _1941;
    assign _1943 = _1942 ? _1941 : _1938;
    assign _1931 = _1927[6:6];
    assign _1933 = _1931 ? _1421 : _703;
    assign _1923 = _1351[399:288];
    assign _1927 = _1923[23:16];
    assign _1928 = _1927[7:7];
    assign _1930 = _1928 ? _1395 : _703;
    assign _1934 = _1930 < _1933;
    assign _1935 = _1934 ? _1933 : _1930;
    assign _1944 = _1935 < _1943;
    assign _1945 = _1944 ? _1943 : _1935;
    assign _1964 = _1945 < _1963;
    assign _1965 = _1964 ? _1963 : _1945;
    always @(posedge _426) begin
        if (_424)
            f_adjage2 <= _703;
        else
            f_adjage2 <= _1965;
    end
    assign _1813 = _1783[0:0];
    assign _1815 = _1813 ? _1585 : _703;
    assign _1810 = _1783[1:1];
    assign _1812 = _1810 ? _1559 : _703;
    assign _1816 = _1812 < _1815;
    assign _1817 = _1816 ? _1815 : _1812;
    assign _1805 = _1783[2:2];
    assign _1807 = _1805 ? _1531 : _703;
    assign _1802 = _1783[3:3];
    assign _1804 = _1802 ? _1505 : _703;
    assign _1808 = _1804 < _1807;
    assign _1809 = _1808 ? _1807 : _1804;
    assign _1818 = _1809 < _1817;
    assign _1819 = _1818 ? _1817 : _1809;
    assign _1795 = _1783[4:4];
    assign _1797 = _1795 ? _1475 : _703;
    assign _1792 = _1783[5:5];
    assign _1794 = _1792 ? _1449 : _703;
    assign _1798 = _1794 < _1797;
    assign _1799 = _1798 ? _1797 : _1794;
    assign _1787 = _1783[6:6];
    assign _1789 = _1787 ? _1421 : _703;
    assign _1779 = _1351[287:176];
    assign _1783 = _1779[23:16];
    assign _1784 = _1783[7:7];
    assign _1786 = _1784 ? _1395 : _703;
    assign _1790 = _1786 < _1789;
    assign _1791 = _1790 ? _1789 : _1786;
    assign _1800 = _1791 < _1799;
    assign _1801 = _1800 ? _1799 : _1791;
    assign _1820 = _1801 < _1819;
    assign _1821 = _1820 ? _1819 : _1801;
    always @(posedge _426) begin
        if (_424)
            f_adjage1 <= _703;
        else
            f_adjage1 <= _1821;
    end
    assign _1583 = { _3478,
                     f_tick };
    assign _1580 = f_tage0 + _744;
    assign _4572 = _1263 == _2657;
    assign _4574 = _4572 ? _703 : f_tage0;
    assign _4571 = _1263 == _2656;
    assign _4575 = _4571 ? _1584 : _4574;
    assign _173 = _4575;
    always @(posedge _426) begin
        if (_424)
            f_tage0 <= _703;
        else
            f_tage0 <= _173;
    end
    assign _1575 = f_tage0 == _2405;
    assign _1576 = ~ _1575;
    assign _1570 = f_changed[0:0];
    assign _1577 = _1570 & _1576;
    assign _1578 = _1577 & f_tick;
    assign _1581 = _1578 ? _1580 : f_tage0;
    assign _1567 = f_changed[0:0];
    assign _1568 = ~ _1567;
    assign _1566 = f_chg_now[0:0];
    assign _1569 = _1566 & _1568;
    assign _1584 = _1569 ? _1583 : _1581;
    assign _1563 = f_changed_all[0:0];
    assign _1564 = f_in_fetch & _1563;
    assign _1585 = _1564 ? _1584 : _703;
    assign _1561 = _1356[0:0];
    assign _1586 = _1561 ? _1585 : _703;
    assign _1557 = { _3478,
                     f_tick };
    assign _1554 = f_tage1 + _744;
    assign _4577 = _1263 == _2657;
    assign _4579 = _4577 ? _703 : f_tage1;
    assign _4576 = _1263 == _2656;
    assign _4580 = _4576 ? _1558 : _4579;
    assign _174 = _4580;
    always @(posedge _426) begin
        if (_424)
            f_tage1 <= _703;
        else
            f_tage1 <= _174;
    end
    assign _1549 = f_tage1 == _2405;
    assign _1550 = ~ _1549;
    assign _1544 = f_changed[1:1];
    assign _1551 = _1544 & _1550;
    assign _1552 = _1551 & f_tick;
    assign _1555 = _1552 ? _1554 : f_tage1;
    assign _1541 = f_changed[1:1];
    assign _1542 = ~ _1541;
    assign _1540 = f_chg_now[1:1];
    assign _1543 = _1540 & _1542;
    assign _1558 = _1543 ? _1557 : _1555;
    assign _1537 = f_changed_all[1:1];
    assign _1538 = f_in_fetch & _1537;
    assign _1559 = _1538 ? _1558 : _703;
    assign _1535 = _1356[1:1];
    assign _1560 = _1535 ? _1559 : _703;
    assign _1587 = _1560 < _1586;
    assign _1588 = _1587 ? _1586 : _1560;
    assign _1529 = { _3478,
                     f_tick };
    assign _1526 = f_tage2 + _744;
    assign _4582 = _1263 == _2657;
    assign _4584 = _4582 ? _703 : f_tage2;
    assign _4581 = _1263 == _2656;
    assign _4585 = _4581 ? _1530 : _4584;
    assign _175 = _4585;
    always @(posedge _426) begin
        if (_424)
            f_tage2 <= _703;
        else
            f_tage2 <= _175;
    end
    assign _1521 = f_tage2 == _2405;
    assign _1522 = ~ _1521;
    assign _1516 = f_changed[2:2];
    assign _1523 = _1516 & _1522;
    assign _1524 = _1523 & f_tick;
    assign _1527 = _1524 ? _1526 : f_tage2;
    assign _1513 = f_changed[2:2];
    assign _1514 = ~ _1513;
    assign _1512 = f_chg_now[2:2];
    assign _1515 = _1512 & _1514;
    assign _1530 = _1515 ? _1529 : _1527;
    assign _1509 = f_changed_all[2:2];
    assign _1510 = f_in_fetch & _1509;
    assign _1531 = _1510 ? _1530 : _703;
    assign _1507 = _1356[2:2];
    assign _1532 = _1507 ? _1531 : _703;
    assign _1503 = { _3478,
                     f_tick };
    assign _1500 = f_tage3 + _744;
    assign _4587 = _1263 == _2657;
    assign _4589 = _4587 ? _703 : f_tage3;
    assign _4586 = _1263 == _2656;
    assign _4590 = _4586 ? _1504 : _4589;
    assign _176 = _4590;
    always @(posedge _426) begin
        if (_424)
            f_tage3 <= _703;
        else
            f_tage3 <= _176;
    end
    assign _1495 = f_tage3 == _2405;
    assign _1496 = ~ _1495;
    assign _1490 = f_changed[3:3];
    assign _1497 = _1490 & _1496;
    assign _1498 = _1497 & f_tick;
    assign _1501 = _1498 ? _1500 : f_tage3;
    assign _1487 = f_changed[3:3];
    assign _1488 = ~ _1487;
    assign _1486 = f_chg_now[3:3];
    assign _1489 = _1486 & _1488;
    assign _1504 = _1489 ? _1503 : _1501;
    assign _1483 = f_changed_all[3:3];
    assign _1484 = f_in_fetch & _1483;
    assign _1505 = _1484 ? _1504 : _703;
    assign _1481 = _1356[3:3];
    assign _1506 = _1481 ? _1505 : _703;
    assign _1533 = _1506 < _1532;
    assign _1534 = _1533 ? _1532 : _1506;
    assign _1589 = _1534 < _1588;
    assign _1590 = _1589 ? _1588 : _1534;
    assign _1473 = { _3478,
                     f_tick };
    assign _1470 = f_tage4 + _744;
    assign _4592 = _1263 == _2657;
    assign _4594 = _4592 ? _703 : f_tage4;
    assign _4591 = _1263 == _2656;
    assign _4595 = _4591 ? _1474 : _4594;
    assign _177 = _4595;
    always @(posedge _426) begin
        if (_424)
            f_tage4 <= _703;
        else
            f_tage4 <= _177;
    end
    assign _1465 = f_tage4 == _2405;
    assign _1466 = ~ _1465;
    assign _1460 = f_changed[4:4];
    assign _1467 = _1460 & _1466;
    assign _1468 = _1467 & f_tick;
    assign _1471 = _1468 ? _1470 : f_tage4;
    assign _1457 = f_changed[4:4];
    assign _1458 = ~ _1457;
    assign _1456 = f_chg_now[4:4];
    assign _1459 = _1456 & _1458;
    assign _1474 = _1459 ? _1473 : _1471;
    assign _1453 = f_changed_all[4:4];
    assign _1454 = f_in_fetch & _1453;
    assign _1475 = _1454 ? _1474 : _703;
    assign _1451 = _1356[4:4];
    assign _1476 = _1451 ? _1475 : _703;
    assign _1447 = { _3478,
                     f_tick };
    assign _1444 = f_tage5 + _744;
    assign _4597 = _1263 == _2657;
    assign _4599 = _4597 ? _703 : f_tage5;
    assign _4596 = _1263 == _2656;
    assign _4600 = _4596 ? _1448 : _4599;
    assign _178 = _4600;
    always @(posedge _426) begin
        if (_424)
            f_tage5 <= _703;
        else
            f_tage5 <= _178;
    end
    assign _1439 = f_tage5 == _2405;
    assign _1440 = ~ _1439;
    assign _1434 = f_changed[5:5];
    assign _1441 = _1434 & _1440;
    assign _1442 = _1441 & f_tick;
    assign _1445 = _1442 ? _1444 : f_tage5;
    assign _1431 = f_changed[5:5];
    assign _1432 = ~ _1431;
    assign _1430 = f_chg_now[5:5];
    assign _1433 = _1430 & _1432;
    assign _1448 = _1433 ? _1447 : _1445;
    assign _1427 = f_changed_all[5:5];
    assign _1428 = f_in_fetch & _1427;
    assign _1449 = _1428 ? _1448 : _703;
    assign _1425 = _1356[5:5];
    assign _1450 = _1425 ? _1449 : _703;
    assign _1477 = _1450 < _1476;
    assign _1478 = _1477 ? _1476 : _1450;
    assign _1419 = { _3478,
                     f_tick };
    assign _1416 = f_tage6 + _744;
    assign _4602 = _1263 == _2657;
    assign _4604 = _4602 ? _703 : f_tage6;
    assign _4601 = _1263 == _2656;
    assign _4605 = _4601 ? _1420 : _4604;
    assign _179 = _4605;
    always @(posedge _426) begin
        if (_424)
            f_tage6 <= _703;
        else
            f_tage6 <= _179;
    end
    assign _1411 = f_tage6 == _2405;
    assign _1412 = ~ _1411;
    assign _1406 = f_changed[6:6];
    assign _1413 = _1406 & _1412;
    assign _1414 = _1413 & f_tick;
    assign _1417 = _1414 ? _1416 : f_tage6;
    assign _1403 = f_changed[6:6];
    assign _1404 = ~ _1403;
    assign _1402 = f_chg_now[6:6];
    assign _1405 = _1402 & _1404;
    assign _1420 = _1405 ? _1419 : _1417;
    assign _1399 = f_changed_all[6:6];
    assign _1400 = f_in_fetch & _1399;
    assign _1421 = _1400 ? _1420 : _703;
    assign _1397 = _1356[6:6];
    assign _1422 = _1397 ? _1421 : _703;
    assign _1393 = { _3478,
                     f_tick };
    assign _1390 = f_tage7 + _744;
    assign _4607 = _1263 == _2657;
    assign _4609 = _4607 ? _703 : f_tage7;
    assign _4606 = _1263 == _2656;
    assign _4610 = _4606 ? _1394 : _4609;
    assign _180 = _4610;
    always @(posedge _426) begin
        if (_424)
            f_tage7 <= _703;
        else
            f_tage7 <= _180;
    end
    assign _1371 = f_tage7 == _2405;
    assign _1372 = ~ _1371;
    assign _1366 = f_changed[7:7];
    assign _1373 = _1366 & _1372;
    assign _1388 = _1373 & f_tick;
    assign _1391 = _1388 ? _1390 : f_tage7;
    assign _1363 = f_changed[7:7];
    assign _1364 = ~ _1363;
    assign _1362 = f_chg_now[7:7];
    assign _1365 = _1362 & _1364;
    assign _1394 = _1365 ? _1393 : _1391;
    assign _1359 = f_changed_all[7:7];
    assign _1360 = f_in_fetch & _1359;
    assign _1395 = _1360 ? _1394 : _703;
    assign _4613 = f_beat == _744;
    assign _4614 = _4613 ? _416 : _1285;
    assign _4611 = _1263 == _2656;
    assign _4615 = _4611 ? _4614 : _1285;
    assign _181 = _4615;
    always @(posedge _426) begin
        if (_424)
            _1285 <= _1275;
        else
            _1285 <= _181;
    end
    assign _1348 = f_beat == _744;
    assign _1349 = f_in_fetch & _1348;
    assign _1350 = _1349 ? _416 : _1285;
    assign _4618 = f_beat == _705;
    assign _4619 = _4618 ? _416 : _1282;
    assign _4616 = _1263 == _2656;
    assign _4620 = _4616 ? _4619 : _1282;
    assign _182 = _4620;
    always @(posedge _426) begin
        if (_424)
            _1282 <= _1275;
        else
            _1282 <= _182;
    end
    assign _1344 = f_beat == _705;
    assign _1345 = f_in_fetch & _1344;
    assign _1346 = _1345 ? _416 : _1282;
    assign _4623 = f_beat == _2411;
    assign _4624 = _4623 ? _416 : _1279;
    assign _4621 = _1263 == _2656;
    assign _4625 = _4621 ? _4624 : _1279;
    assign _183 = _4625;
    always @(posedge _426) begin
        if (_424)
            _1279 <= _1275;
        else
            _1279 <= _183;
    end
    assign _1340 = f_beat == _2411;
    assign _1341 = f_in_fetch & _1340;
    assign _1342 = _1341 ? _416 : _1279;
    assign _5959 = f_pkt_g0 | f_pkt_g1;
    assign _5960 = _5959 | f_pkt_gh;
    assign _5958 = f_fetch_rd | f_sweeping;
    assign _5961 = _5958 | _5960;
    assign _5953 = f_store_we | f_rmw_go;
    assign _185 = host_rec_wdata;
    assign _5949 = _416[7:0];
    assign _5946 = _5088[3:0];
    assign _5948 = _5946 == _2595;
    assign _5950 = _5948 ? _5874 : _5949;
    assign _5944 = _416[15:8];
    assign _5941 = _5088[3:0];
    assign _5943 = _5941 == _3197;
    assign _5945 = _5943 ? _5874 : _5944;
    assign _5939 = _416[23:16];
    assign _5937 = 4'b0010;
    assign _5936 = _5088[3:0];
    assign _5938 = _5936 == _5937;
    assign _5940 = _5938 ? _5874 : _5939;
    assign _5934 = _416[31:24];
    assign _5932 = 4'b0011;
    assign _5931 = _5088[3:0];
    assign _5933 = _5931 == _5932;
    assign _5935 = _5933 ? _5874 : _5934;
    assign _5929 = _416[39:32];
    assign _5927 = 4'b0100;
    assign _5926 = _5088[3:0];
    assign _5928 = _5926 == _5927;
    assign _5930 = _5928 ? _5874 : _5929;
    assign _5924 = _416[47:40];
    assign _5922 = 4'b0101;
    assign _5921 = _5088[3:0];
    assign _5923 = _5921 == _5922;
    assign _5925 = _5923 ? _5874 : _5924;
    assign _5919 = _416[55:48];
    assign _5917 = 4'b0110;
    assign _5916 = _5088[3:0];
    assign _5918 = _5916 == _5917;
    assign _5920 = _5918 ? _5874 : _5919;
    assign _5914 = _416[63:56];
    assign _5912 = 4'b0111;
    assign _5911 = _5088[3:0];
    assign _5913 = _5911 == _5912;
    assign _5915 = _5913 ? _5874 : _5914;
    assign _5909 = _416[71:64];
    assign _5906 = _5088[3:0];
    assign _5908 = _5906 == _2252;
    assign _5910 = _5908 ? _5874 : _5909;
    assign _5904 = _416[79:72];
    assign _5902 = 4'b1001;
    assign _5901 = _5088[3:0];
    assign _5903 = _5901 == _5902;
    assign _5905 = _5903 ? _5874 : _5904;
    assign _5899 = _416[87:80];
    assign _5897 = 4'b1010;
    assign _5896 = _5088[3:0];
    assign _5898 = _5896 == _5897;
    assign _5900 = _5898 ? _5874 : _5899;
    assign _5894 = _416[95:88];
    assign _5892 = 4'b1011;
    assign _5891 = _5088[3:0];
    assign _5893 = _5891 == _5892;
    assign _5895 = _5893 ? _5874 : _5894;
    assign _5889 = _416[103:96];
    assign _5887 = 4'b1100;
    assign _5886 = _5088[3:0];
    assign _5888 = _5886 == _5887;
    assign _5890 = _5888 ? _5874 : _5889;
    assign _5884 = _416[111:104];
    assign _5882 = 4'b1101;
    assign _5881 = _5088[3:0];
    assign _5883 = _5881 == _5882;
    assign _5885 = _5883 ? _5874 : _5884;
    assign _5879 = _416[119:112];
    assign _5877 = 4'b1110;
    assign _5876 = _5088[3:0];
    assign _5878 = _5876 == _5877;
    assign _5880 = _5878 ? _5874 : _5879;
    assign _187 = host_pkt_wdata;
    assign _4633 = _4629 ? _187 : _4632;
    assign _188 = _4633;
    always @(posedge _426) begin
        if (_424)
            _4632 <= _466;
        else
            _4632 <= _188;
    end
    assign f_pkt_pd1 = g_byte;
    assign _4640 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _190 = _4640;
    always @(posedge _426) begin
        if (_424)
            f_pkt_wd1 <= _466;
        else
            f_pkt_wd1 <= _190;
    end
    assign f_pkt_pd0 = g_byte_0;
    assign _4647 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _192 = _4647;
    always @(posedge _426) begin
        if (_424)
            f_pkt_wd0 <= _466;
        else
            f_pkt_wd0 <= _192;
    end
    always @* begin
        case (_2474)
        0:
            _5874 <= f_pkt_wd0;
        1:
            _5874 <= f_pkt_wd1;
        2:
            _5874 <= _4632;
        default:
            _5874 <= _4632;
        endcase
    end
    assign _5873 = _416[127:120];
    assign _5870 = _5088[3:0];
    assign _5872 = _5870 == _4513;
    assign _5875 = _5872 ? _5874 : _5873;
    assign _5951 = { _5875,
                     _5880,
                     _5885,
                     _5890,
                     _5895,
                     _5900,
                     _5905,
                     _5910,
                     _5915,
                     _5920,
                     _5925,
                     _5930,
                     _5935,
                     _5940,
                     _5945,
                     _5950 };
    assign _5952 = f_store_we ? _185 : _5951;
    always @(posedge _426) begin
        if (_5953)
            _5954[_5869] <= _5952;
    end
    assign _5867 = f_beat[1:0];
    assign _194 = host_start_loc;
    assign _4660 = _1742[110:105];
    assign _4659 = _1736[110:105];
    assign _4658 = _1730[110:105];
    assign _4657 = _1287[110:105];
    always @* begin
        case (f_winner)
        0:
            _4661 <= _4657;
        1:
            _4661 <= _4658;
        2:
            _4661 <= _4659;
        default:
            _4661 <= _4660;
        endcase
    end
    assign _4662 = _4661 == _2274;
    assign _4663 = ~ _4662;
    assign _4664 = _4663 ? _4661 : _2274;
    assign _196 = host_recover_loc;
    assign _4651 = _2438 ? _196 : _4650;
    assign _197 = _4651;
    always @(posedge _426) begin
        if (_424)
            _4650 <= _4497;
        else
            _4650 <= _197;
    end
    assign f_policy = _1374[59:58];
    assign _4654 = f_policy == _2657;
    assign _4655 = _4654 ? _4650 : _2274;
    assign _4656 = f_viol_now ? _4655 : _2274;
    assign _4665 = _2190 ? _4664 : _4656;
    assign _4652 = _1263 == _2657;
    assign _4666 = _4652 ? _4665 : _2274;
    assign _4667 = _2438 ? _194 : _4666;
    assign _198 = _4667;
    always @(posedge _426) begin
        if (_424)
            _2274 <= _4497;
        else
            _2274 <= _198;
    end
    assign _5868 = { _2274,
                     _5867 };
    assign _4671 = f_sw_cnt + _3656;
    assign _4669 = _3643 ? _2627 : f_sw_cnt;
    assign _4672 = f_sweeping ? _4671 : _4669;
    assign _199 = _4672;
    always @(posedge _426) begin
        if (_424)
            f_sw_cnt <= _2627;
        else
            f_sw_cnt <= _199;
    end
    assign _5865 = f_sw_cnt[11:4];
    assign _201 = host_rec_waddr;
    always @* begin
        case (_2474)
        0:
            _5088 <= f_pkt_wa0;
        1:
            _5088 <= f_pkt_wa1;
        2:
            _5088 <= _4685;
        default:
            _5088 <= _4685;
        endcase
    end
    assign _5085 = f_pkt_addr0[11:0];
    assign _4676 = f_pkt_addr0[11:0];
    assign _4677 = f_pkt_acc0 ? _4676 : f_pkt_wa0;
    assign _202 = _4677;
    always @(posedge _426) begin
        if (_424)
            f_pkt_wa0 <= _2672;
        else
            f_pkt_wa0 <= _202;
    end
    assign _5086 = f_pkt_tx_req0 ? _5085 : f_pkt_wa0;
    assign _5082 = f_pkt_addr1[11:0];
    assign _4681 = f_pkt_addr1[11:0];
    assign _4682 = f_pkt_acc1 ? _4681 : f_pkt_wa1;
    assign _203 = _4682;
    always @(posedge _426) begin
        if (_424)
            f_pkt_wa1 <= _2672;
        else
            f_pkt_wa1 <= _203;
    end
    assign _5083 = f_pkt_tx_req1 ? _5082 : f_pkt_wa1;
    assign _4686 = _4629 ? _206 : _4685;
    assign _204 = _4686;
    always @(posedge _426) begin
        if (_424)
            _4685 <= _2672;
        else
            _4685 <= _204;
    end
    assign _5084 = f_pkt_g1 ? _5083 : _4685;
    assign _5087 = f_pkt_g0 ? _5086 : _5084;
    assign _2470 = ~ _2469;
    assign _4751 = _2474 == _2657;
    assign _4752 = f_rmw_go & _4751;
    assign _4748 = ~ _4689;
    assign _4749 = f_pkt_gh & _4748;
    assign _4753 = _4749 | _4752;
    assign _4755 = _4753 ? _2343 : _4742;
    assign _4628 = ~ f_sweeping;
    assign _206 = host_pkt_addr;
    assign _2395 = { gnd,
                     _206 };
    assign _2398 = _2395 < _2397;
    assign _2399 = _208 & _2398;
    assign _208 = host_pkt_we;
    assign _4690 = _4629 ? _208 : _4689;
    assign _209 = _4690;
    always @(posedge _426) begin
        if (_424)
            _4689 <= _2343;
        else
            _4689 <= _209;
    end
    assign _4744 = ~ _4689;
    assign _4745 = f_pkt_gh & _4744;
    assign _210 = _4745;
    always @(posedge _426) begin
        if (_424)
            _464 <= _2343;
        else
            _464 <= _210;
    end
    assign _4746 = _4742 | _464;
    assign _211 = _4746;
    assign _2400 = _211 | _2399;
    assign _2401 = _213 & _2400;
    assign _4626 = ~ _2401;
    assign _213 = host_pkt_req;
    assign _4627 = _213 & _4626;
    assign _4629 = _4627 & _4628;
    assign _4757 = _4629 ? _2345 : _4755;
    assign _4759 = f_spec_we ? _2343 : _4757;
    assign _214 = _4759;
    always @(posedge _426) begin
        if (_424)
            _4742 <= _2343;
        else
            _4742 <= _214;
    end
    assign _4737 = f_pkt_tx_req1 | _4736;
    assign _4738 = ~ _4737;
    assign _4714 = f_pkt_tx_req0 | _4713;
    assign _4715 = ~ _4714;
    assign _4716 = _4693 & _4715;
    assign _4739 = _4716 & _4738;
    assign f_pkt_gh = _4739 & _4742;
    assign _5859 = f_pkt_gh & _4689;
    assign _5857 = f_pkt_g1 & _4736;
    assign _4709 = ~ _4708;
    assign _4704 = ~ _4703;
    assign _5839 = ~ _403;
    assign _5840 = _408 & _5839;
    assign _5841 = _5840 | _1065;
    assign _5844 = _5841 ? _2656 : _2657;
    assign _5832 = ~ _1087;
    assign _5833 = _1079 & _5832;
    assign _5834 = _531 | _5833;
    assign _5835 = _5834 | _5824;
    assign _5837 = _5835 ? _2657 : _5831;
    assign _5818 = g_run_0 + _744;
    assign _5815 = g_run_0 + _744;
    assign _5811 = vdd == g_last_0;
    assign _5809 = g_run_0 == _703;
    assign _5810 = ~ _5809;
    assign _5812 = _5810 & _5811;
    assign _5816 = _5812 ? _5815 : _744;
    assign _5807 = _385 == _2657;
    assign _5819 = _5807 ? _5818 : _5816;
    assign _5820 = _5819 == _224;
    assign _5801 = g_run_0 + _744;
    assign _5797 = gnd == g_last_0;
    assign _5795 = g_run_0 == _703;
    assign _5796 = ~ _5795;
    assign _5798 = _5796 & _5797;
    assign _5802 = _5798 ? _5801 : _744;
    assign _5793 = _385 == _2657;
    assign _5804 = _5793 ? _703 : _5802;
    assign _5805 = _5804 == _224;
    assign _5821 = _734 ? _5820 : _5805;
    assign _5822 = _711 & _5821;
    assign _5823 = ~ _5822;
    assign _5789 = g_left_0 == _4349;
    assign _5787 = g_left_0 == _4497;
    assign _5790 = _4402 ? _5789 : _5787;
    assign _5782 = g_cnt_0 + _6007;
    assign _5783 = _5782 == _1040;
    assign _5780 = g_cnt_0 == _1040;
    assign _5784 = _1042 ? _5783 : _5780;
    assign _5778 = ~ _743;
    assign _5779 = _686 & _5778;
    assign _5785 = _5779 & _5784;
    assign _5791 = _5785 & _5790;
    assign _5824 = _5791 & _5823;
    assign _5826 = _5824 ? _2572 : _5777;
    assign _5828 = _743 ? _3478 : _5826;
    assign _5774 = _1087 ? _5772 : _2572;
    assign _5768 = _523 & _521;
    assign _5770 = _5768 ? _2657 : g_mode_0;
    assign _5772 = _1067 ? _2657 : _5770;
    assign _5775 = _1079 ? _5774 : _5772;
    assign _4790 = _1087 ? _4789 : _4762;
    assign _4791 = _1079 ? _4790 : _4762;
    assign _215 = _4791;
    always @(posedge _426) begin
        if (_424)
            _4762 <= _2343;
        else
            _4762 <= _215;
    end
    assign _4803 = ~ _4789;
    assign _4801 = ~ f_lane0_out;
    assign _4802 = _4789 ? f_lane0_out : _4801;
    always @* begin
        case (_399)
        0:
            _4804 <= _4789;
        1:
            _4804 <= _4802;
        2:
            _4804 <= _4803;
        default:
            _4804 <= _4789;
        endcase
    end
    assign _4805 = _1087 ? _4804 : _2345;
    assign _4806 = _1079 ? _4805 : f_lane0_out;
    assign _4798 = ~ _1078;
    assign _4795 = _399 == _2657;
    assign _4792 = ~ _408;
    assign _4793 = _498 & _4792;
    assign _4796 = _4793 & _4795;
    assign _4797 = _4796 & _685;
    assign _4799 = _4797 & _4798;
    assign _4807 = _4799 ? _4762 : _4806;
    assign _4809 = _701 ? _2345 : _4807;
    assign _4811 = _1062 ? _2345 : _4809;
    assign _4813 = _493 ? _2345 : _4811;
    assign _4815 = _491 ? _2345 : _4813;
    assign _216 = _4815;
    always @(posedge _426) begin
        if (_424)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _216;
    end
    assign _699 = _514 == f_lane0_out;
    assign _700 = ~ _699;
    assign _693 = _399 == _2657;
    assign _694 = ~ _693;
    assign _690 = ~ _403;
    assign _218 = host_lane0_readback;
    assign _687 = ~ _408;
    assign _688 = _498 & _687;
    assign _689 = _688 & _218;
    assign _691 = _689 & _690;
    assign _695 = _691 & _694;
    assign _696 = _695 & _685;
    assign _701 = _696 & _700;
    assign _5777 = _701 ? _3478 : _5775;
    assign _663 = _657 == _2173;
    assign _660 = _578 == _657;
    assign _651 = _397[15:2];
    assign _652 = { _3478,
                    _651 };
    assign _648 = _397[15:1];
    assign _649 = { _2343,
                    _648 };
    assign _653 = _649 + _652;
    assign _645 = _397[15:1];
    assign _646 = { _2343,
                    _645 };
    assign _643 = _408 & _525;
    assign _654 = _643 ? _653 : _646;
    always @(posedge _426) begin
        if (_424)
            _657 <= _2173;
        else
            _657 <= _654;
    end
    assign _658 = g_ph_0 == _657;
    assign _642 = ~ _641;
    assign _659 = _642 & _658;
    assign _634 = ~ g_hoff_0;
    assign _611 = _608[17:0];
    assign _607 = 19'b0000000000000000000;
    assign _605 = _541 + _543;
    always @(posedge _426) begin
        if (_424)
            _608 <= _607;
        else
            _608 <= _605;
    end
    assign _609 = _608[18:18];
    assign _610 = ~ _609;
    assign _612 = { _610,
                    _611 };
    assign _603 = _595[17:0];
    assign _601 = _595[18:18];
    assign _602 = ~ _601;
    assign _604 = { _602,
                    _603 };
    assign _613 = _604 < _612;
    assign _598 = _595[17:0];
    assign _593 = ~ _572;
    assign _592 = ~ _591;
    assign _594 = _592 & _593;
    assign _588 = { gnd,
                    g_ph_0 };
    assign _581 = g_ph_0 == _2173;
    assign _582 = { _581,
                    _581 };
    assign _583 = { _582,
                    _582 };
    assign _584 = { _583,
                    _583 };
    assign _585 = { _584,
                    _584 };
    assign _586 = { _585,
                    _581 };
    assign _579 = { gnd,
                    _578 };
    assign _587 = _579 | _586;
    assign _571 = ~ _570;
    assign _5764 = ~ g_hoff_0;
    assign _5761 = _523 & _521;
    assign _5762 = _5761 & _525;
    assign _5763 = _5762 ? _570 : g_hoff_0;
    assign _637 = _621 < g_ph_0;
    assign _638 = ~ _637;
    assign _578 = g_ph_0 - _6007;
    assign _5747 = g_ph_0 + _6007;
    assign _5748 = _641 ? _5747 : g_ph_0;
    assign _5749 = _635 ? _578 : _5748;
    assign _5751 = _528 ? _2173 : _5749;
    assign _5753 = _5751 + _6007;
    assign _4847 = _4843 == _2125;
    assign _4839 = { gnd,
                     _397 };
    always @(posedge _426) begin
        if (_424)
            _4842 <= _2125;
        else
            _4842 <= _4839;
    end
    assign _4834 = 17'b00000000000000001;
    assign _4833 = { gnd,
                     _397 };
    assign _4835 = _4833 - _4834;
    always @(posedge _426) begin
        if (_424)
            _4838 <= _2125;
        else
            _4838 <= _4835;
    end
    assign _220 = host_lane0_div_frac;
    assign _4851 = { gnd,
                     _220 };
    assign _4853 = _4852[7:0];
    assign _4854 = _4849 ? _4853 : _4824;
    assign _4855 = _4821 ? _4854 : _4824;
    assign _4857 = _493 ? _466 : _4855;
    assign _221 = _4857;
    always @(posedge _426) begin
        if (_424)
            _4824 <= _466;
        else
            _4824 <= _221;
    end
    assign _4850 = { gnd,
                     _4824 };
    assign _4852 = _4850 + _4851;
    assign _4858 = _4852[8:8];
    assign _4859 = _4849 ? _4858 : g_extra;
    assign _4860 = _4821 ? _4859 : g_extra;
    assign _4862 = _493 ? _2343 : _4860;
    assign _222 = _4862;
    always @(posedge _426) begin
        if (_424)
            g_extra <= _2343;
        else
            g_extra <= _222;
    end
    assign _4843 = g_extra ? _4842 : _4838;
    assign _4829 = { gnd,
                     g_ph_0 };
    assign _4844 = _4829 == _4843;
    assign _4827 = ~ _641;
    assign _4826 = ~ _635;
    assign _4828 = _4826 & _4827;
    assign _4845 = _4828 & _4844;
    assign _4848 = _528 ? _4847 : _4845;
    assign _4825 = ~ _403;
    assign _4849 = _4825 & _4848;
    assign _5755 = _4849 ? _2173 : _5753;
    assign _4820 = ~ _403;
    assign _5744 = ~ _2513;
    assign _5737 = _4708 ? _2345 : _4703;
    assign _2318 = ~ _2317;
    assign _2311 = g_bitpos_0 == _703;
    assign _224 = host_lane0_stuff_len;
    assign _5726 = g_run_0 + _744;
    assign _5727 = _734 ? _5726 : _703;
    assign _5722 = g_run_0 + _744;
    assign _5718 = _734 == g_last_0;
    assign _5716 = g_run_0 == _703;
    assign _5717 = ~ _5716;
    assign _5719 = _5717 & _5718;
    assign _5723 = _5719 ? _5722 : _744;
    assign _5714 = _385 == _2657;
    assign _5728 = _5714 ? _5727 : _5723;
    assign _5729 = _743 ? _5712 : _5728;
    assign _5708 = g_run_0 + _744;
    assign _5709 = _4789 ? _5708 : _703;
    assign _5704 = g_run_0 + _744;
    assign _5700 = _4789 == g_last_0;
    assign _5698 = g_run_0 == _703;
    assign _5699 = ~ _5698;
    assign _5701 = _5699 & _5700;
    assign _5705 = _5701 ? _5704 : _744;
    assign _5696 = _385 == _2657;
    assign _5710 = _5696 ? _5709 : _5705;
    assign _4878 = _4877 ? _4875 : g_lim;
    assign _4879 = g_len_cap ? _4878 : g_lim;
    assign _225 = _4879;
    always @(posedge _426) begin
        if (_424)
            g_lim <= _466;
        else
            g_lim <= _225;
    end
    assign _1039 = { _466,
                     g_lim };
    assign _227 = host_lane0_frame_bits;
    assign _4380 = g_sr[14:0];
    assign _4381 = { _4380,
                     _734 };
    assign _4880 = _1027 ? _4381 : g_sr;
    assign _4881 = _743 ? g_sr : _4880;
    assign _4882 = _686 ? _4881 : g_sr;
    assign _4884 = _493 ? _2173 : _4882;
    assign _228 = _4884;
    always @(posedge _426) begin
        if (_424)
            g_sr <= _2173;
        else
            g_sr <= _228;
    end
    assign _4870 = g_sr[3:0];
    assign _230 = host_lane0_len_max;
    assign _4871 = _230 < _4870;
    assign _4872 = _4871 ? _230 : _4870;
    assign _4874 = { _2343,
                     _4872,
                     _703 };
    assign _4868 = { _3478,
                     _362 };
    assign _4875 = _4868 + _4874;
    assign _4876 = { _466,
                     _4875 };
    assign _4877 = _4876 < _227;
    assign _4905 = _4877 ? _2345 : g_len_known;
    assign _4891 = g_cnt_0[5:0];
    assign _4892 = _4891 == _369;
    assign _4887 = g_cnt_0[15:6];
    assign _4889 = _4887 == _2624;
    assign _4885 = ~ _371;
    assign _232 = host_lane0_len_en;
    assign _4886 = _232 & _4885;
    assign _4890 = _4886 & _4889;
    assign _4893 = _4890 & _4892;
    assign _4895 = _4893 ? _2345 : g_len_cap;
    assign _4896 = _1042 ? _4895 : g_len_cap;
    assign _4897 = _1027 ? _4896 : g_len_cap;
    assign _4898 = _743 ? g_len_cap : _4897;
    assign _4899 = _686 ? _4898 : g_len_cap;
    assign _4901 = g_len_cap ? _2343 : _4899;
    assign _4903 = _493 ? _2343 : _4901;
    assign _233 = _4903;
    always @(posedge _426) begin
        if (_424)
            g_len_cap <= _2343;
        else
            g_len_cap <= _233;
    end
    assign _4906 = g_len_cap ? _4905 : g_len_known;
    assign _4908 = _493 ? _2343 : _4906;
    assign _234 = _4908;
    always @(posedge _426) begin
        if (_424)
            g_len_known <= _2343;
        else
            g_len_known <= _234;
    end
    assign _1040 = g_len_known ? _1039 : _227;
    assign _5688 = g_cnt_0 + _6007;
    assign _5689 = _1042 ? _5688 : _5686;
    assign _5690 = _1027 ? _5689 : _5686;
    assign _5663 = _743 ? _5662 : _734;
    assign _4786 = _4778[7:7];
    assign _4785 = _4778[6:6];
    assign _4784 = _4778[5:5];
    assign _4783 = _4778[4:4];
    assign _4782 = _4778[3:3];
    assign _4781 = _4778[2:2];
    assign _4780 = _4778[1:1];
    assign _4776 = _4768[7:7];
    assign _4775 = _4768[6:6];
    assign _4774 = _4768[5:5];
    assign _4773 = _4768[4:4];
    assign _4772 = _4768[3:3];
    assign _4771 = _4768[2:2];
    assign _4770 = _4768[1:1];
    assign _4919 = f_pkt_g0 & f_pkt_tx_req0;
    assign _4921 = _4916 ? _2343 : _4919;
    assign _4923 = _4914 ? _2343 : _4921;
    assign _235 = _4923;
    always @(posedge _426) begin
        if (_424)
            _4708 <= _2343;
        else
            _4708 <= _235;
    end
    assign _4927 = _4708 ? _487 : _4926;
    assign _236 = _4927;
    always @(posedge _426) begin
        if (_424)
            _4926 <= _466;
        else
            _4926 <= _236;
    end
    assign _237 = _4926;
    assign _4763 = ~ _408;
    assign _4764 = _410 & _4763;
    assign _4765 = _4764 ? _237 : _4087;
    assign _238 = _4703;
    assign _2316 = ~ _238;
    assign _5564 = _357 + _4349;
    assign _5562 = _357 - _4349;
    assign _5565 = _3892 ? _5564 : _5562;
    assign _1112 = _357 == _1109;
    assign _3891 = ~ _1112;
    assign _3888 = ~ _355;
    assign _240 = host_tx_push;
    assign _3889 = _240 & _3888;
    assign _5558 = _5164 ? _1142 : _2343;
    assign _1222 = _337 & _351;
    assign _1223 = ~ _1222;
    assign _1216 = ~ g_rx_push;
    assign _1210 = g_bitpos + _744;
    assign _1205 = ~ _971;
    assign g_tx_bit = _1195 & _1203;
    assign _1206 = g_tx_bit & _1205;
    assign _1207 = _1206 & g_data_left;
    assign _1208 = _1167 | _1207;
    assign _1211 = _1208 ? _1210 : g_bitpos;
    assign _1213 = _1211 == _703;
    assign _1214 = ~ _1213;
    assign _1179 = _1178 & _351;
    assign _1215 = _1179 & _1214;
    assign _1217 = _1215 & _1216;
    always @(posedge _426) begin
        if (_424)
            _1220 <= _2343;
        else
            _1220 <= _1217;
    end
    assign _1172 = g_bitpos == _2405;
    assign _1163 = g_cnt[5:0];
    assign _1164 = _1163 < _256;
    assign _1165 = ~ _1164;
    assign _1159 = g_cnt[15:6];
    assign _1161 = _1159 == _2624;
    assign _1162 = ~ _1161;
    assign _1166 = _1162 | _1165;
    assign _5546 = ~ _347;
    assign _5547 = _351 & _5546;
    assign _5548 = _5547 | _1181;
    assign _5551 = _5548 ? _2656 : _2657;
    assign _5539 = ~ _1203;
    assign _5540 = _1195 & _5539;
    assign _5541 = _790 | _5540;
    assign _5542 = _5541 | _5531;
    assign _5544 = _5542 ? _2657 : _5538;
    assign _5525 = g_run + _744;
    assign _5522 = g_run + _744;
    assign _5518 = vdd == g_last;
    assign _5516 = g_run == _703;
    assign _5517 = ~ _5516;
    assign _5519 = _5517 & _5518;
    assign _5523 = _5519 ? _5522 : _744;
    assign _5514 = _329 == _2657;
    assign _5526 = _5514 ? _5525 : _5523;
    assign _5527 = _5526 == _248;
    assign _5508 = g_run + _744;
    assign _5504 = gnd == g_last;
    assign _5502 = g_run == _703;
    assign _5503 = ~ _5502;
    assign _5505 = _5503 & _5504;
    assign _5509 = _5505 ? _5508 : _744;
    assign _5500 = _329 == _2657;
    assign _5511 = _5500 ? _703 : _5509;
    assign _5512 = _5511 == _248;
    assign _5528 = _989 ? _5527 : _5512;
    assign _5529 = _966 & _5528;
    assign _5530 = ~ _5529;
    assign _5496 = g_left == _4349;
    assign _5494 = g_left == _4497;
    assign _5497 = _4326 ? _5496 : _5494;
    assign _5489 = g_cnt + _6007;
    assign _5490 = _5489 == _1156;
    assign _5487 = g_cnt == _1156;
    assign _5491 = _1158 ? _5490 : _5487;
    assign _5485 = ~ _998;
    assign _5486 = _941 & _5485;
    assign _5492 = _5486 & _5491;
    assign _5498 = _5492 & _5497;
    assign _5531 = _5498 & _5530;
    assign _5533 = _5531 ? _2572 : _5484;
    assign _5535 = _998 ? _3478 : _5533;
    assign _5481 = _1203 ? _5479 : _2572;
    assign _5475 = _782 & _780;
    assign _5477 = _5475 ? _2657 : g_mode;
    assign _5479 = _1183 ? _2657 : _5477;
    assign _5482 = _1195 ? _5481 : _5479;
    assign _4958 = _1203 ? _4957 : _4930;
    assign _4959 = _1195 ? _4958 : _4930;
    assign _241 = _4959;
    always @(posedge _426) begin
        if (_424)
            _4930 <= _2343;
        else
            _4930 <= _241;
    end
    assign _4971 = ~ _4957;
    assign _4969 = ~ f_lane1_out;
    assign _4970 = _4957 ? f_lane1_out : _4969;
    always @* begin
        case (_345)
        0:
            _4972 <= _4957;
        1:
            _4972 <= _4970;
        2:
            _4972 <= _4971;
        default:
            _4972 <= _4957;
        endcase
    end
    assign _4973 = _1203 ? _4972 : _2345;
    assign _4974 = _1195 ? _4973 : f_lane1_out;
    assign _4966 = ~ _1194;
    assign _4963 = _345 == _2657;
    assign _4960 = ~ _351;
    assign _4961 = _760 & _4960;
    assign _4964 = _4961 & _4963;
    assign _4965 = _4964 & _940;
    assign _4967 = _4965 & _4966;
    assign _4975 = _4967 ? _4930 : _4974;
    assign _4977 = _956 ? _2345 : _4975;
    assign _4979 = _1178 ? _2345 : _4977;
    assign _4981 = _755 ? _2345 : _4979;
    assign _4983 = _753 ? _2345 : _4981;
    assign _242 = _4983;
    always @(posedge _426) begin
        if (_424)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _242;
    end
    assign _954 = _773 == f_lane1_out;
    assign _955 = ~ _954;
    assign _918 = _912 == _2173;
    assign _915 = _833 == _912;
    assign _906 = _341[15:2];
    assign _907 = { _3478,
                    _906 };
    assign _903 = _341[15:1];
    assign _904 = { _2343,
                    _903 };
    assign _908 = _904 + _907;
    assign _900 = _341[15:1];
    assign _901 = { _2343,
                    _900 };
    assign _898 = _351 & _784;
    assign _909 = _898 ? _908 : _901;
    always @(posedge _426) begin
        if (_424)
            _912 <= _2173;
        else
            _912 <= _909;
    end
    assign _913 = g_ph == _912;
    assign _897 = ~ _896;
    assign _914 = _897 & _913;
    assign _889 = ~ g_hoff;
    assign _866 = _863[17:0];
    assign _860 = _800 + _802;
    always @(posedge _426) begin
        if (_424)
            _863 <= _607;
        else
            _863 <= _860;
    end
    assign _864 = _863[18:18];
    assign _865 = ~ _864;
    assign _867 = { _865,
                    _866 };
    assign _858 = _850[17:0];
    assign _856 = _850[18:18];
    assign _857 = ~ _856;
    assign _859 = { _857,
                    _858 };
    assign _868 = _859 < _867;
    assign _853 = _850[17:0];
    assign _848 = ~ _828;
    assign _847 = ~ _846;
    assign _849 = _847 & _848;
    assign _843 = { gnd,
                    g_ph };
    assign _836 = g_ph == _2173;
    assign _837 = { _836,
                    _836 };
    assign _838 = { _837,
                    _837 };
    assign _839 = { _838,
                    _838 };
    assign _840 = { _839,
                    _839 };
    assign _841 = { _840,
                    _836 };
    assign _834 = { gnd,
                    _833 };
    assign _842 = _834 | _841;
    assign _827 = ~ _826;
    assign _5471 = ~ g_hoff;
    assign _5468 = _782 & _780;
    assign _5469 = _5468 & _784;
    assign _5470 = _5469 ? _826 : g_hoff;
    assign _892 = _876 < g_ph;
    assign _893 = ~ _892;
    assign _833 = g_ph - _6007;
    assign _5454 = g_ph + _6007;
    assign _5455 = _896 ? _5454 : g_ph;
    assign _5456 = _890 ? _833 : _5455;
    assign _5458 = _787 ? _2173 : _5456;
    assign _5460 = _5458 + _6007;
    assign _5015 = _5011 == _2125;
    assign _5007 = { gnd,
                     _341 };
    always @(posedge _426) begin
        if (_424)
            _5010 <= _2125;
        else
            _5010 <= _5007;
    end
    assign _5001 = { gnd,
                     _341 };
    assign _5003 = _5001 - _4834;
    always @(posedge _426) begin
        if (_424)
            _5006 <= _2125;
        else
            _5006 <= _5003;
    end
    assign _244 = host_lane1_div_frac;
    assign _5019 = { gnd,
                     _244 };
    assign _5021 = _5020[7:0];
    assign _5022 = _5017 ? _5021 : _4992;
    assign _5023 = _4989 ? _5022 : _4992;
    assign _5025 = _755 ? _466 : _5023;
    assign _245 = _5025;
    always @(posedge _426) begin
        if (_424)
            _4992 <= _466;
        else
            _4992 <= _245;
    end
    assign _5018 = { gnd,
                     _4992 };
    assign _5020 = _5018 + _5019;
    assign _5026 = _5020[8:8];
    assign _5027 = _5017 ? _5026 : g_extra_0;
    assign _5028 = _4989 ? _5027 : g_extra_0;
    assign _5030 = _755 ? _2343 : _5028;
    assign _246 = _5030;
    always @(posedge _426) begin
        if (_424)
            g_extra_0 <= _2343;
        else
            g_extra_0 <= _246;
    end
    assign _5011 = g_extra_0 ? _5010 : _5006;
    assign _4997 = { gnd,
                     g_ph };
    assign _5012 = _4997 == _5011;
    assign _4995 = ~ _896;
    assign _4994 = ~ _890;
    assign _4996 = _4994 & _4995;
    assign _5013 = _4996 & _5012;
    assign _5016 = _787 ? _5015 : _5013;
    assign _4993 = ~ _347;
    assign _5017 = _4993 & _5016;
    assign _5462 = _5017 ? _2173 : _5460;
    assign _4988 = ~ _347;
    assign _5451 = ~ _2489;
    assign _5444 = _4731 ? _2345 : _4726;
    assign _2334 = ~ _2333;
    assign _2327 = g_bitpos == _703;
    assign _248 = host_lane1_stuff_len;
    assign _5433 = g_run + _744;
    assign _5434 = _989 ? _5433 : _703;
    assign _5429 = g_run + _744;
    assign _5425 = _989 == g_last;
    assign _5423 = g_run == _703;
    assign _5424 = ~ _5423;
    assign _5426 = _5424 & _5425;
    assign _5430 = _5426 ? _5429 : _744;
    assign _5421 = _329 == _2657;
    assign _5435 = _5421 ? _5434 : _5430;
    assign _5436 = _998 ? _5419 : _5435;
    assign _5415 = g_run + _744;
    assign _5416 = _4957 ? _5415 : _703;
    assign _5411 = g_run + _744;
    assign _5407 = _4957 == g_last;
    assign _5405 = g_run == _703;
    assign _5406 = ~ _5405;
    assign _5408 = _5406 & _5407;
    assign _5412 = _5408 ? _5411 : _744;
    assign _5403 = _329 == _2657;
    assign _5417 = _5403 ? _5416 : _5412;
    assign _5046 = _5045 ? _5043 : g_lim_0;
    assign _5047 = g_len_cap_0 ? _5046 : g_lim_0;
    assign _249 = _5047;
    always @(posedge _426) begin
        if (_424)
            g_lim_0 <= _466;
        else
            g_lim_0 <= _249;
    end
    assign _1155 = { _466,
                     g_lim_0 };
    assign _251 = host_lane1_frame_bits;
    assign _4304 = g_sr_0[14:0];
    assign _4305 = { _4304,
                     _989 };
    assign _5048 = _1143 ? _4305 : g_sr_0;
    assign _5049 = _998 ? g_sr_0 : _5048;
    assign _5050 = _941 ? _5049 : g_sr_0;
    assign _5052 = _755 ? _2173 : _5050;
    assign _252 = _5052;
    always @(posedge _426) begin
        if (_424)
            g_sr_0 <= _2173;
        else
            g_sr_0 <= _252;
    end
    assign _5038 = g_sr_0[3:0];
    assign _254 = host_lane1_len_max;
    assign _5039 = _254 < _5038;
    assign _5040 = _5039 ? _254 : _5038;
    assign _5042 = { _2343,
                     _5040,
                     _703 };
    assign _256 = host_lane1_skip;
    assign _5036 = { _3478,
                     _256 };
    assign _5043 = _5036 + _5042;
    assign _5044 = { _466,
                     _5043 };
    assign _5045 = _5044 < _251;
    assign _5073 = _5045 ? _2345 : g_len_known_0;
    assign _5059 = g_cnt[5:0];
    assign _5060 = _5059 == _313;
    assign _5055 = g_cnt[15:6];
    assign _5057 = _5055 == _2624;
    assign _5053 = ~ _315;
    assign _258 = host_lane1_len_en;
    assign _5054 = _258 & _5053;
    assign _5058 = _5054 & _5057;
    assign _5061 = _5058 & _5060;
    assign _5063 = _5061 ? _2345 : g_len_cap_0;
    assign _5064 = _1158 ? _5063 : g_len_cap_0;
    assign _5065 = _1143 ? _5064 : g_len_cap_0;
    assign _5066 = _998 ? g_len_cap_0 : _5065;
    assign _5067 = _941 ? _5066 : g_len_cap_0;
    assign _5069 = g_len_cap_0 ? _2343 : _5067;
    assign _5071 = _755 ? _2343 : _5069;
    assign _259 = _5071;
    always @(posedge _426) begin
        if (_424)
            g_len_cap_0 <= _2343;
        else
            g_len_cap_0 <= _259;
    end
    assign _5074 = g_len_cap_0 ? _5073 : g_len_known_0;
    assign _5076 = _755 ? _2343 : _5074;
    assign _260 = _5076;
    always @(posedge _426) begin
        if (_424)
            g_len_known_0 <= _2343;
        else
            g_len_known_0 <= _260;
    end
    assign _1156 = g_len_known_0 ? _1155 : _251;
    assign _5395 = g_cnt + _6007;
    assign _5396 = _1158 ? _5395 : _5393;
    assign _5397 = _1143 ? _5396 : _5393;
    assign _5370 = _998 ? _5369 : _989;
    assign _4954 = _4946[7:7];
    assign _4953 = _4946[6:6];
    assign _4952 = _4946[5:5];
    assign _4951 = _4946[4:4];
    assign _4950 = _4946[3:3];
    assign _4949 = _4946[2:2];
    assign _4948 = _4946[1:1];
    assign _4944 = _4936[7:7];
    assign _4943 = _4936[6:6];
    assign _4942 = _4936[5:5];
    assign _4941 = _4936[4:4];
    assign _4940 = _4936[3:3];
    assign _4939 = _4936[2:2];
    assign _4938 = _4936[1:1];
    assign _486 = _416[127:120];
    assign _485 = _416[119:112];
    assign _484 = _416[111:104];
    assign _483 = _416[103:96];
    assign _482 = _416[95:88];
    assign _481 = _416[87:80];
    assign _480 = _416[79:72];
    assign _479 = _416[71:64];
    assign _478 = _416[63:56];
    assign _477 = _416[55:48];
    assign _476 = _416[47:40];
    assign _475 = _416[39:32];
    assign _474 = _416[31:24];
    assign _473 = _416[23:16];
    assign _472 = _416[15:8];
    assign _471 = _416[7:0];
    assign _5090 = _5089[3:0];
    assign _261 = _5090;
    always @(posedge _426) begin
        if (_424)
            _470 <= _2595;
        else
            _470 <= _261;
    end
    always @* begin
        case (_470)
        0:
            _487 <= _471;
        1:
            _487 <= _472;
        2:
            _487 <= _473;
        3:
            _487 <= _474;
        4:
            _487 <= _475;
        5:
            _487 <= _476;
        6:
            _487 <= _477;
        7:
            _487 <= _478;
        8:
            _487 <= _479;
        9:
            _487 <= _480;
        10:
            _487 <= _481;
        11:
            _487 <= _482;
        12:
            _487 <= _483;
        13:
            _487 <= _484;
        14:
            _487 <= _485;
        default:
            _487 <= _486;
        endcase
    end
    assign _4735 = _337 & _351;
    assign _4736 = _4735 & f_pkt_wv1;
    assign _2487 = f_pkt_addr1 < _2397;
    assign _2488 = ~ _2487;
    assign _2482 = { gnd,
                     _457 };
    assign _263 = host_pkt1_start;
    assign _2481 = { gnd,
                     _263 };
    assign f_pkt_addr1 = _2481 + _2482;
    assign _2484 = f_pkt_addr1[12:12];
    assign _2485 = ~ _2484;
    assign _265 = host_pkt1_len;
    assign _5103 = 12'b000000000001;
    assign _5104 = _457 + _5103;
    assign _5101 = _457 + _5103;
    assign _5099 = f_pkt_g1 & f_pkt_tx_req1;
    assign _5102 = _5099 ? _5101 : _457;
    assign _2476 = _2474 == _2656;
    assign f_pkt_wr1 = f_rmw_go & _2476;
    assign _5092 = f_pkt_wr1 ? _2343 : f_pkt_wv1;
    assign _5094 = f_pkt_acc1 ? _2345 : _5092;
    assign _5096 = f_spec_we ? _2343 : _5094;
    assign _266 = _5096;
    always @(posedge _426) begin
        if (_424)
            f_pkt_wv1 <= _2343;
        else
            f_pkt_wv1 <= _266;
    end
    assign _2458 = ~ f_pkt_wv1;
    assign _2478 = _2458 | f_pkt_wr1;
    assign _2453 = _337 & _351;
    assign f_pkt_push1 = _1221 & _2453;
    assign _2479 = f_pkt_push1 & _2478;
    assign f_pkt_acc1 = _2479 & _2489;
    assign _5105 = f_pkt_acc1 ? _5104 : _5102;
    assign _5107 = _5098 ? _2672 : _5105;
    assign _267 = _5107;
    always @(posedge _426) begin
        if (_424)
            _457 <= _2672;
        else
            _457 <= _267;
    end
    assign _2480 = _457 < _265;
    assign _2486 = _2480 & _2485;
    assign _2489 = _2486 & _2488;
    assign _4732 = ~ _4731;
    assign _4727 = ~ _4726;
    assign _2355 = _782 | _760;
    assign _5115 = _5098 ? _2345 : _4721;
    assign _5117 = _5113 ? _2343 : _5115;
    assign _268 = _5117;
    always @(posedge _426) begin
        if (_424)
            _4721 <= _2343;
        else
            _4721 <= _268;
    end
    assign _4717 = ~ _351;
    assign _4718 = _337 & _4717;
    assign _4722 = _4718 & _4721;
    assign _4723 = _4722 & _2355;
    assign _4728 = _4723 & _4727;
    assign _4733 = _4728 & _4732;
    assign f_pkt_tx_req1 = _4733 & _2489;
    assign _5080 = f_pkt_tx_req1 | _4736;
    assign _5141 = f_pkt_wr0 ? _2343 : f_pkt_wv0;
    assign _446 = 7'b1000000;
    assign _5121 = _446 < _270;
    assign _270 = host_spec_locs;
    assign _5119 = _270 == _2652;
    assign _5122 = _5119 | _5121;
    assign _5124 = _5122 ? _446 : _270;
    assign _5125 = f_spec_we ? _5124 : _448;
    assign _271 = _5125;
    always @(posedge _426) begin
        if (_424)
            _448 <= _446;
        else
            _448 <= _271;
    end
    assign _2397 = { _448,
                     _4497 };
    assign _2511 = f_pkt_addr0 < _2397;
    assign _2512 = ~ _2511;
    assign _2506 = { gnd,
                     _460 };
    assign _273 = host_pkt0_start;
    assign _2505 = { gnd,
                     _273 };
    assign f_pkt_addr0 = _2505 + _2506;
    assign _2508 = f_pkt_addr0[12:12];
    assign _2509 = ~ _2508;
    assign _275 = host_pkt0_len;
    assign _5131 = _460 + _5103;
    assign _5128 = _460 + _5103;
    assign _5126 = f_pkt_g0 & f_pkt_tx_req0;
    assign _5129 = _5126 ? _5128 : _460;
    assign _5132 = f_pkt_acc0 ? _5131 : _5129;
    assign _5134 = _4916 ? _2672 : _5132;
    assign _276 = _5134;
    always @(posedge _426) begin
        if (_424)
            _460 <= _2672;
        else
            _460 <= _276;
    end
    assign _2504 = _460 < _275;
    assign _2510 = _2504 & _2509;
    assign _2513 = _2510 & _2512;
    assign _5137 = f_pkt_g1 ? _2656 : _2657;
    assign _5139 = f_pkt_g0 ? _3478 : _5137;
    assign _277 = _5139;
    always @(posedge _426) begin
        if (_424)
            _2474 <= _3478;
        else
            _2474 <= _277;
    end
    assign _2500 = _2474 == _3478;
    assign f_pkt_wr0 = f_rmw_go & _2500;
    assign _2498 = ~ f_pkt_wv0;
    assign _2502 = _2498 | f_pkt_wr0;
    assign _2493 = _410 & _408;
    assign f_pkt_push0 = _1105 & _2493;
    assign _2503 = f_pkt_push0 & _2502;
    assign f_pkt_acc0 = _2503 & _2513;
    assign _5143 = f_pkt_acc0 ? _2345 : _5141;
    assign _5145 = f_spec_we ? _2343 : _5143;
    assign _278 = _5145;
    always @(posedge _426) begin
        if (_424)
            f_pkt_wv0 <= _2343;
        else
            f_pkt_wv0 <= _278;
    end
    assign _4712 = _410 & _408;
    assign _4713 = _4712 & f_pkt_wv0;
    assign _5077 = f_pkt_tx_req0 | _4713;
    assign _5078 = ~ _5077;
    assign _5079 = _4693 & _5078;
    assign f_pkt_g1 = _5079 & _5080;
    assign _5146 = f_pkt_g1 & f_pkt_tx_req1;
    assign _5148 = _5098 ? _2343 : _5146;
    assign _5150 = _5113 ? _2343 : _5148;
    assign _279 = _5150;
    always @(posedge _426) begin
        if (_424)
            _4731 <= _2343;
        else
            _4731 <= _279;
    end
    assign _5154 = _4731 ? _487 : _5153;
    assign _280 = _5154;
    always @(posedge _426) begin
        if (_424)
            _5153 <= _466;
        else
            _5153 <= _280;
    end
    assign _281 = _5153;
    assign _4083 = _3895 == _3470;
    assign _4084 = _3892 & _4083;
    assign _4081 = 9'b000000000;
    always @(posedge _426) begin
        if (_424)
            _4085 <= _4081;
        else
            if (_4084)
                _4085 <= _3885;
    end
    assign _4077 = _3895 == _3464;
    assign _4078 = _3892 & _4077;
    always @(posedge _426) begin
        if (_424)
            _4079 <= _4081;
        else
            if (_4078)
                _4079 <= _3885;
    end
    assign _4071 = _3895 == _3458;
    assign _4072 = _3892 & _4071;
    always @(posedge _426) begin
        if (_424)
            _4073 <= _4081;
        else
            if (_4072)
                _4073 <= _3885;
    end
    assign _4065 = _3895 == _3452;
    assign _4066 = _3892 & _4065;
    always @(posedge _426) begin
        if (_424)
            _4067 <= _4081;
        else
            if (_4066)
                _4067 <= _3885;
    end
    assign _4059 = _3895 == _3446;
    assign _4060 = _3892 & _4059;
    always @(posedge _426) begin
        if (_424)
            _4061 <= _4081;
        else
            if (_4060)
                _4061 <= _3885;
    end
    assign _4053 = _3895 == _3440;
    assign _4054 = _3892 & _4053;
    always @(posedge _426) begin
        if (_424)
            _4055 <= _4081;
        else
            if (_4054)
                _4055 <= _3885;
    end
    assign _4047 = _3895 == _3434;
    assign _4048 = _3892 & _4047;
    always @(posedge _426) begin
        if (_424)
            _4049 <= _4081;
        else
            if (_4048)
                _4049 <= _3885;
    end
    assign _4041 = _3895 == _3428;
    assign _4042 = _3892 & _4041;
    always @(posedge _426) begin
        if (_424)
            _4043 <= _4081;
        else
            if (_4042)
                _4043 <= _3885;
    end
    assign _4035 = _3895 == _3422;
    assign _4036 = _3892 & _4035;
    always @(posedge _426) begin
        if (_424)
            _4037 <= _4081;
        else
            if (_4036)
                _4037 <= _3885;
    end
    assign _4029 = _3895 == _3416;
    assign _4030 = _3892 & _4029;
    always @(posedge _426) begin
        if (_424)
            _4031 <= _4081;
        else
            if (_4030)
                _4031 <= _3885;
    end
    assign _4023 = _3895 == _3410;
    assign _4024 = _3892 & _4023;
    always @(posedge _426) begin
        if (_424)
            _4025 <= _4081;
        else
            if (_4024)
                _4025 <= _3885;
    end
    assign _4017 = _3895 == _3404;
    assign _4018 = _3892 & _4017;
    always @(posedge _426) begin
        if (_424)
            _4019 <= _4081;
        else
            if (_4018)
                _4019 <= _3885;
    end
    assign _4011 = _3895 == _3398;
    assign _4012 = _3892 & _4011;
    always @(posedge _426) begin
        if (_424)
            _4013 <= _4081;
        else
            if (_4012)
                _4013 <= _3885;
    end
    assign _4005 = _3895 == _3392;
    assign _4006 = _3892 & _4005;
    always @(posedge _426) begin
        if (_424)
            _4007 <= _4081;
        else
            if (_4006)
                _4007 <= _3885;
    end
    assign _3999 = _3895 == _3386;
    assign _4000 = _3892 & _3999;
    always @(posedge _426) begin
        if (_424)
            _4001 <= _4081;
        else
            if (_4000)
                _4001 <= _3885;
    end
    assign _3993 = _3895 == _3380;
    assign _3994 = _3892 & _3993;
    always @(posedge _426) begin
        if (_424)
            _3995 <= _4081;
        else
            if (_3994)
                _3995 <= _3885;
    end
    assign _3987 = _3895 == _3374;
    assign _3988 = _3892 & _3987;
    always @(posedge _426) begin
        if (_424)
            _3989 <= _4081;
        else
            if (_3988)
                _3989 <= _3885;
    end
    assign _3981 = _3895 == _3368;
    assign _3982 = _3892 & _3981;
    always @(posedge _426) begin
        if (_424)
            _3983 <= _4081;
        else
            if (_3982)
                _3983 <= _3885;
    end
    assign _3975 = _3895 == _3362;
    assign _3976 = _3892 & _3975;
    always @(posedge _426) begin
        if (_424)
            _3977 <= _4081;
        else
            if (_3976)
                _3977 <= _3885;
    end
    assign _3969 = _3895 == _3356;
    assign _3970 = _3892 & _3969;
    always @(posedge _426) begin
        if (_424)
            _3971 <= _4081;
        else
            if (_3970)
                _3971 <= _3885;
    end
    assign _3963 = _3895 == _3350;
    assign _3964 = _3892 & _3963;
    always @(posedge _426) begin
        if (_424)
            _3965 <= _4081;
        else
            if (_3964)
                _3965 <= _3885;
    end
    assign _3957 = _3895 == _3344;
    assign _3958 = _3892 & _3957;
    always @(posedge _426) begin
        if (_424)
            _3959 <= _4081;
        else
            if (_3958)
                _3959 <= _3885;
    end
    assign _3951 = _3895 == _3338;
    assign _3952 = _3892 & _3951;
    always @(posedge _426) begin
        if (_424)
            _3953 <= _4081;
        else
            if (_3952)
                _3953 <= _3885;
    end
    assign _3945 = _3895 == _3332;
    assign _3946 = _3892 & _3945;
    always @(posedge _426) begin
        if (_424)
            _3947 <= _4081;
        else
            if (_3946)
                _3947 <= _3885;
    end
    assign _3939 = _3895 == _3326;
    assign _3940 = _3892 & _3939;
    always @(posedge _426) begin
        if (_424)
            _3941 <= _4081;
        else
            if (_3940)
                _3941 <= _3885;
    end
    assign _3933 = _3895 == _3320;
    assign _3934 = _3892 & _3933;
    always @(posedge _426) begin
        if (_424)
            _3935 <= _4081;
        else
            if (_3934)
                _3935 <= _3885;
    end
    assign _3927 = _3895 == _3314;
    assign _3928 = _3892 & _3927;
    always @(posedge _426) begin
        if (_424)
            _3929 <= _4081;
        else
            if (_3928)
                _3929 <= _3885;
    end
    assign _3921 = _3895 == _3308;
    assign _3922 = _3892 & _3921;
    always @(posedge _426) begin
        if (_424)
            _3923 <= _4081;
        else
            if (_3922)
                _3923 <= _3885;
    end
    assign _3915 = _3895 == _3302;
    assign _3916 = _3892 & _3915;
    always @(posedge _426) begin
        if (_424)
            _3917 <= _4081;
        else
            if (_3916)
                _3917 <= _3885;
    end
    assign _3909 = _3895 == _3296;
    assign _3910 = _3892 & _3909;
    always @(posedge _426) begin
        if (_424)
            _3911 <= _4081;
        else
            if (_3910)
                _3911 <= _3885;
    end
    assign _3903 = _3895 == _2585;
    assign _3904 = _3892 & _3903;
    always @(posedge _426) begin
        if (_424)
            _3905 <= _4081;
        else
            if (_3904)
                _3905 <= _3885;
    end
    assign _5156 = _3895 + _2585;
    assign _5157 = _3892 ? _5156 : _3895;
    assign _282 = _5157;
    always @(posedge _426) begin
        if (_424)
            _3895 <= _2583;
        else
            _3895 <= _282;
    end
    assign _3897 = _3895 == _2583;
    assign _3898 = _3892 & _3897;
    assign _5164 = _1142 & _1224;
    assign _5165 = _5164 ? g_byte : _5162;
    assign _5163 = _5159 ? g_byte : _5162;
    assign _5166 = _1228 ? _5165 : _5163;
    assign _283 = _5166;
    always @(posedge _426) begin
        if (_424)
            _5162 <= _466;
        else
            _5162 <= _283;
    end
    assign _5267 = _1142 ? _5162 : g_byte;
    assign _5174 = _5173 ? f_eng_d : _5171;
    assign _5172 = _5168 ? f_eng_d : _5171;
    assign _5175 = _2235 ? _5174 : _5172;
    assign _5176 = _293 ? _5171 : _5175;
    assign _284 = _5176;
    always @(posedge _426) begin
        if (_424)
            _5171 <= _466;
        else
            _5171 <= _284;
    end
    assign _3871 = f_rx_sr[0:0];
    assign _3873 = { _3871,
                     _2652 };
    assign _3869 = f_rx_sr[7:7];
    assign _3870 = { _2652,
                     _3869 };
    assign _3874 = f_rx_msb ? _3873 : _3870;
    assign _3864 = f_rx_sr[1:0];
    assign _3866 = { _3864,
                     _4497 };
    assign _3862 = f_rx_sr[7:6];
    assign _3863 = { _4497,
                     _3862 };
    assign _3867 = f_rx_msb ? _3866 : _3863;
    assign _3857 = f_rx_sr[2:0];
    assign _3859 = { _3857,
                     _2583 };
    assign _3855 = f_rx_sr[7:5];
    assign _3856 = { _2583,
                     _3855 };
    assign _3860 = f_rx_msb ? _3859 : _3856;
    assign _3850 = f_rx_sr[3:0];
    assign _3852 = { _3850,
                     _2595 };
    assign _3848 = f_rx_sr[7:4];
    assign _3849 = { _2595,
                     _3848 };
    assign _3853 = f_rx_msb ? _3852 : _3849;
    assign _3843 = f_rx_sr[4:0];
    assign _3845 = { _3843,
                     _703 };
    assign _3841 = f_rx_sr[7:3];
    assign _3842 = { _703,
                     _3841 };
    assign _3846 = f_rx_msb ? _3845 : _3842;
    assign _3836 = f_rx_sr[5:0];
    assign _3838 = { _3836,
                     _3478 };
    assign _3834 = f_rx_sr[7:2];
    assign _3835 = { _3478,
                     _3834 };
    assign _3839 = f_rx_msb ? _3838 : _3835;
    assign _3829 = f_rx_sr[6:0];
    assign _3831 = { _3829,
                     _2343 };
    assign _3827 = f_rx_sr[7:1];
    assign _3828 = { _2343,
                     _3827 };
    assign _3832 = f_rx_msb ? _3831 : _3828;
    assign _5180 = f_a_rx_op == _2657;
    assign _5182 = _5180 ? _2345 : f_rx_msb;
    assign _5178 = f_a_rx_op == _2656;
    assign _5184 = _5178 ? _2343 : _5182;
    assign _5185 = f_act_en ? _5184 : f_rx_msb;
    assign _285 = _5185;
    always @(posedge _426) begin
        if (_424)
            f_rx_msb <= _2343;
        else
            f_rx_msb <= _285;
    end
    assign _3825 = f_rx_msb ? f_rx_sr : f_rx_sr;
    assign _3820 = _2252 - f_rx_n;
    assign _3821 = _3820[2:0];
    always @* begin
        case (_3821)
        0:
            _3875 <= _3825;
        1:
            _3875 <= _3832;
        2:
            _3875 <= _3839;
        3:
            _3875 <= _3846;
        4:
            _3875 <= _3853;
        5:
            _3875 <= _3860;
        6:
            _3875 <= _3867;
        default:
            _3875 <= _3874;
        endcase
    end
    assign _5229 = _5211[3:0];
    assign _5228 = f_rx_sr[3:0];
    assign _5230 = { _5228,
                     _5229 };
    assign _5226 = _5211[1:0];
    assign _5225 = f_rx_sr[5:0];
    assign _5227 = { _5225,
                     _5226 };
    assign _5223 = _5211[0:0];
    assign _5222 = f_rx_sr[6:0];
    assign _5224 = { _5222,
                     _5223 };
    always @* begin
        case (_5190)
        0:
            _5231 <= _5224;
        1:
            _5231 <= _5227;
        2:
            _5231 <= _5230;
        default:
            _5231 <= _5211;
        endcase
    end
    assign _5219 = f_rx_sr[7:4];
    assign _5218 = _5211[3:0];
    assign _5220 = { _5218,
                     _5219 };
    assign _5216 = f_rx_sr[7:2];
    assign _5215 = _5211[1:0];
    assign _5217 = { _5215,
                     _5216 };
    assign _5213 = f_rx_sr[7:1];
    always @* begin
        case (_5190)
        0:
            _5210 <= _1135;
        1:
            _5210 <= _3539;
        2:
            _5210 <= _3540;
        default:
            _5210 <= _1131;
        endcase
    end
    assign _5203 = _5201[7:4];
    assign _5204 = { _2595,
                     _5203 };
    assign _5199 = _5197[7:2];
    assign _5200 = { _3478,
                     _5199 };
    assign _5195 = _1291[7:1];
    assign _5196 = { _2343,
                     _5195 };
    assign _5193 = f_w_rx_pin[0:0];
    assign _5197 = _5193 ? _5196 : _1291;
    assign _5192 = f_w_rx_pin[1:1];
    assign _5201 = _5192 ? _5200 : _5197;
    assign _5191 = f_w_rx_pin[2:2];
    assign _5205 = _5191 ? _5204 : _5201;
    assign _5211 = _5205 & _5210;
    assign _5212 = _5211[0:0];
    assign _5214 = { _5212,
                     _5213 };
    always @* begin
        case (_5190)
        0:
            _5221 <= _5214;
        1:
            _5221 <= _5217;
        2:
            _5221 <= _5220;
        default:
            _5221 <= _5211;
        endcase
    end
    always @* begin
        case (f_a_rx_op)
        0:
            _5232 <= f_rx_sr;
        1:
            _5232 <= _5221;
        2:
            _5232 <= _5231;
        default:
            _5232 <= f_rx_sr;
        endcase
    end
    assign _5233 = f_act_en ? _5232 : f_rx_sr;
    assign _286 = _5233;
    always @(posedge _426) begin
        if (_424)
            f_rx_sr <= _466;
        else
            f_rx_sr <= _286;
    end
    assign _3876 = f_partial ? _3875 : f_rx_sr;
    always @(posedge _426) begin
        if (_424)
            f_eng_d <= _466;
        else
            f_eng_d <= _3876;
    end
    assign _5173 = f_eng_wait & f_eng_push;
    assign _5262 = _5173 ? f_eng_wait : _2343;
    assign _5167 = ~ f_eng_wait;
    assign _5168 = _5167 & f_eng_push;
    assign _5260 = _5168 ? _2345 : f_eng_wait;
    assign _5249 = _5247[3:0];
    assign _5189 = _288[4:3];
    assign _288 = host_rx_group;
    assign _5186 = _288[2:0];
    assign _5187 = f_w_rx_pin == _5186;
    assign _5190 = _5187 ? _5189 : _3478;
    always @* begin
        case (_5190)
        0:
            _5246 <= _2585;
        1:
            _5246 <= _3296;
        2:
            _5246 <= _3308;
        default:
            _5246 <= _3332;
        endcase
    end
    assign _5241 = { gnd,
                     f_rx_n };
    assign _5247 = _5241 + _5246;
    assign _5248 = _3332 < _5247;
    assign _5251 = _5248 ? _2252 : _5249;
    assign _5237 = f_a_rx_op == _2572;
    assign _5239 = _5237 ? _2595 : f_rx_n;
    assign _5235 = f_a_rx_op == _2657;
    assign _5252 = _5235 ? _5251 : _5239;
    assign _5234 = f_a_rx_op == _2656;
    assign _5253 = _5234 ? _5251 : _5252;
    assign _5254 = f_act_en ? _5253 : f_rx_n;
    assign _289 = _5254;
    always @(posedge _426) begin
        if (_424)
            f_rx_n <= _2595;
        else
            f_rx_n <= _289;
    end
    assign _2222 = f_rx_n == _2595;
    assign _2223 = ~ _2222;
    assign _2213 = _1742[102:100];
    assign _2212 = _1736[102:100];
    assign _2211 = _1730[102:100];
    assign _2210 = _1287[102:100];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_pin <= _2210;
        1:
            f_w_rx_pin <= _2211;
        2:
            f_w_rx_pin <= _2212;
        default:
            f_w_rx_pin <= _2213;
        endcase
    end
    assign _2215 = f_w_rx_pin[0:0];
    assign _2209 = ~ f_entry_now;
    assign f_partial = _2209 & _2215;
    assign _2217 = ~ f_partial;
    assign _2224 = _2217 | _2223;
    assign _2202 = _1742[97:96];
    assign _2201 = _1736[97:96];
    assign _2200 = _1730[97:96];
    assign _2199 = _1287[97:96];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_op <= _2199;
        1:
            f_w_rx_op <= _2200;
        2:
            f_w_rx_op <= _2201;
        default:
            f_w_rx_op <= _2202;
        endcase
    end
    assign f_a_rx_op = f_entry_now ? _3478 : f_w_rx_op;
    assign _2207 = f_a_rx_op == _2572;
    assign _2208 = f_act_en & _2207;
    assign _2225 = _2208 & _2224;
    always @(posedge _426) begin
        if (_424)
            f_eng_push <= _2343;
        else
            f_eng_push <= _2225;
    end
    assign _2234 = f_eng_wait | f_eng_push;
    assign _2231 = _1142 | _1224;
    assign _2232 = ~ _2231;
    assign _2230 = ~ _1108;
    assign _2233 = _2230 & _2232;
    assign _2235 = _2233 & _2234;
    assign _5263 = _2235 ? _5262 : _5260;
    assign _291 = host_rx_commit;
    always @(posedge _426) begin
        if (_424)
            _5257 <= _2343;
        else
            _5257 <= f_viol_now;
    end
    assign _292 = _5257;
    assign _5258 = _292 & _291;
    assign _293 = _5258;
    assign _5265 = _293 ? _2343 : _5263;
    assign _294 = _5265;
    always @(posedge _426) begin
        if (_424)
            f_eng_wait <= _2343;
        else
            f_eng_wait <= _294;
    end
    assign _5266 = f_eng_wait ? _5171 : f_eng_d;
    assign _5268 = _1228 ? _5267 : _5266;
    assign _5269 = _1108 ? g_byte_0 : _5268;
    assign _295 = _5269;
    assign _296 = _295;
    assign _3884 = { gnd,
                     _296 };
    assign _298 = host_tx_data;
    assign _300 = host_tx_mark;
    assign _3883 = { _300,
                     _298 };
    assign _3885 = _356 ? _3884 : _3883;
    always @(posedge _426) begin
        if (_424)
            _3899 <= _4081;
        else
            if (_3898)
                _3899 <= _3885;
    end
    assign _5275 = _3882 + _2585;
    assign _5272 = ~ f_tx_empty;
    assign _2336 = ~ _351;
    assign _2337 = _337 & _2336;
    assign _2338 = ~ _2337;
    assign _2339 = _2335 & _2338;
    assign _2320 = ~ _408;
    assign _2321 = _410 & _2320;
    assign _2322 = ~ _2321;
    assign _2323 = _2319 & _2322;
    assign _2340 = _2323 | _2339;
    assign _2305 = f_a_tx_op == _2657;
    assign _2300 = _1374[28:27];
    assign _2298 = _1742[95:94];
    assign _2297 = _1736[95:94];
    assign _2296 = _1730[95:94];
    assign _2295 = _1287[95:94];
    always @* begin
        case (f_winner)
        0:
            _2299 <= _2295;
        1:
            _2299 <= _2296;
        2:
            _2299 <= _2297;
        default:
            _2299 <= _2298;
        endcase
    end
    assign f_a_tx_op = f_entry_now ? _2300 : _2299;
    assign _2303 = f_a_tx_op == _2656;
    assign _2306 = _2303 | _2305;
    assign _5270 = f_act_en & _2306;
    assign _5271 = _5270 | _2340;
    assign _301 = _5271;
    assign _5273 = _301 & _5272;
    assign _5276 = _5273 ? _5275 : _3882;
    assign _302 = _5276;
    always @(posedge _426) begin
        if (_424)
            _3882 <= _2583;
        else
            _3882 <= _302;
    end
    always @* begin
        case (_3882)
        0:
            _4086 <= _3899;
        1:
            _4086 <= _3905;
        2:
            _4086 <= _3911;
        3:
            _4086 <= _3917;
        4:
            _4086 <= _3923;
        5:
            _4086 <= _3929;
        6:
            _4086 <= _3935;
        7:
            _4086 <= _3941;
        8:
            _4086 <= _3947;
        9:
            _4086 <= _3953;
        10:
            _4086 <= _3959;
        11:
            _4086 <= _3965;
        12:
            _4086 <= _3971;
        13:
            _4086 <= _3977;
        14:
            _4086 <= _3983;
        15:
            _4086 <= _3989;
        16:
            _4086 <= _3995;
        17:
            _4086 <= _4001;
        18:
            _4086 <= _4007;
        19:
            _4086 <= _4013;
        20:
            _4086 <= _4019;
        21:
            _4086 <= _4025;
        22:
            _4086 <= _4031;
        23:
            _4086 <= _4037;
        24:
            _4086 <= _4043;
        25:
            _4086 <= _4049;
        26:
            _4086 <= _4055;
        27:
            _4086 <= _4061;
        28:
            _4086 <= _4067;
        29:
            _4086 <= _4073;
        30:
            _4086 <= _4079;
        default:
            _4086 <= _4085;
        endcase
    end
    assign _4087 = _4086[7:0];
    assign _4931 = ~ _351;
    assign _4932 = _337 & _4931;
    assign _4933 = _4932 ? _281 : _4087;
    assign _303 = _4726;
    assign _2332 = ~ _303;
    assign _2330 = ~ _351;
    assign _2331 = _337 & _2330;
    assign _2333 = _2331 ? _2332 : f_tx_empty;
    assign _4935 = _2333 ? _1131 : _4933;
    assign _5283 = g_byte[7:1];
    assign _5284 = { _989,
                     _5283 };
    assign _5281 = g_byte[6:0];
    assign _5282 = { _5281,
                     _989 };
    assign _5285 = _306 ? _5284 : _5282;
    assign _5286 = _1167 ? _5285 : _5280;
    assign _5287 = _1158 ? _5286 : _5280;
    assign _5288 = _1143 ? _5287 : _5280;
    assign _5289 = _998 ? _5280 : _5288;
    assign _5277 = g_data_left ? _4936 : g_byte;
    assign _5278 = _971 ? g_byte : _5277;
    assign _5279 = _1203 ? _5278 : g_byte;
    assign _5280 = _1195 ? _5279 : g_byte;
    assign _5290 = _941 ? _5289 : _5280;
    assign _304 = _5290;
    always @(posedge _426) begin
        if (_424)
            g_byte <= _466;
        else
            g_byte <= _304;
    end
    assign _4936 = _2328 ? _4935 : g_byte;
    assign _4937 = _4936[0:0];
    assign _4945 = { _4937,
                     _4938,
                     _4939,
                     _4940,
                     _4941,
                     _4942,
                     _4943,
                     _4944 };
    assign _306 = host_lane1_lsb_first;
    assign _4946 = _306 ? _4936 : _4945;
    assign _4947 = _4946[0:0];
    assign _5298 = g_bitpos + _744;
    assign _5299 = _1167 ? _5298 : _5296;
    assign _5300 = _1158 ? _5299 : _5296;
    assign _5301 = _1143 ? _5300 : _5296;
    assign _5302 = _998 ? _5296 : _5301;
    assign _5292 = g_bitpos + _744;
    assign _5293 = g_data_left ? _5292 : g_bitpos;
    assign _5294 = _971 ? g_bitpos : _5293;
    assign _5295 = _1203 ? _5294 : g_bitpos;
    assign _5296 = _1195 ? _5295 : g_bitpos;
    assign _5303 = _941 ? _5302 : _5296;
    assign _5305 = _755 ? _703 : _5303;
    assign _307 = _5305;
    always @(posedge _426) begin
        if (_424)
            g_bitpos <= _703;
        else
            g_bitpos <= _307;
    end
    always @* begin
        case (g_bitpos)
        0:
            _4955 <= _4947;
        1:
            _4955 <= _4948;
        2:
            _4955 <= _4949;
        3:
            _4955 <= _4950;
        4:
            _4955 <= _4951;
        5:
            _4955 <= _4952;
        6:
            _4955 <= _4953;
        default:
            _4955 <= _4954;
        endcase
    end
    assign _309 = host_lane1_crc_inv;
    assign _311 = host_lane1_init;
    assign _5358 = g_crc[30:0];
    assign _5360 = { _5358,
                     _2343 };
    assign _5351 = g_crc[31:31];
    assign _5352 = _989 ^ _5351;
    assign _5354 = _5352 ? _320 : _2700;
    assign _5348 = g_crc[30:0];
    assign _5350 = { _5348,
                     _2343 };
    assign _5355 = _5350 ^ _5354;
    assign _313 = host_lane1_len_pos;
    assign _5344 = g_cnt[5:0];
    assign _5345 = _5344 < _313;
    assign _5346 = ~ _5345;
    assign _5339 = g_cnt[15:6];
    assign _5341 = _5339 == _2624;
    assign _5342 = ~ _5341;
    assign _315 = host_lane1_crc_resid;
    assign _5338 = ~ _315;
    assign _5343 = _5338 | _5342;
    assign _5347 = _5343 | _5346;
    assign _5356 = _5347 ? _5355 : _5337;
    assign _5357 = _1158 ? _5356 : _5337;
    assign _317 = host_lane1_crc_width;
    assign _5315 = g_left - _4349;
    assign _5316 = _4326 ? _5315 : _5313;
    assign _5317 = _1143 ? _5316 : _5313;
    assign _5318 = _998 ? _5313 : _5317;
    assign _5309 = g_left - _4349;
    assign _5310 = g_data_left ? g_left : _5309;
    assign _5311 = _971 ? g_left : _5310;
    assign _5312 = _1203 ? _5311 : g_left;
    assign _5313 = _1195 ? _5312 : g_left;
    assign _5319 = _941 ? _5318 : _5313;
    assign _5320 = _5307 ? _317 : _5319;
    assign _5322 = _755 ? _4497 : _5320;
    assign _318 = _5322;
    always @(posedge _426) begin
        if (_424)
            g_left <= _4497;
        else
            g_left <= _318;
    end
    assign _1201 = g_left == _4497;
    assign _1202 = ~ _1201;
    assign _4324 = ~ g_data_left;
    assign _4323 = _941 & _1143;
    assign _4325 = _4323 & _4324;
    assign _4326 = _4325 & _1202;
    assign _5361 = _4326 ? _5360 : _5357;
    assign _1143 = ~ _971;
    assign _5362 = _1143 ? _5361 : _5337;
    assign _5363 = _998 ? _5337 : _5362;
    assign _320 = host_lane1_poly;
    assign _5329 = g_crc[31:31];
    assign _5330 = _4957 ^ _5329;
    assign _5332 = _5330 ? _320 : _2700;
    assign _5326 = g_crc[30:0];
    assign _5328 = { _5326,
                     _2343 };
    assign _5333 = _5328 ^ _5332;
    assign _5323 = g_crc[30:0];
    assign _5325 = { _5323,
                     _2343 };
    assign _5334 = g_data_left ? _5333 : _5325;
    assign _5335 = _971 ? g_crc : _5334;
    assign _5336 = _1203 ? _5335 : g_crc;
    assign _5337 = _1195 ? _5336 : g_crc;
    assign _5364 = _941 ? _5363 : _5337;
    assign _5365 = _755 ? _311 : _5364;
    assign _5367 = _753 ? _2700 : _5365;
    assign _321 = _5367;
    always @(posedge _426) begin
        if (_424)
            g_crc <= _2700;
        else
            g_crc <= _321;
    end
    assign _4330 = g_crc[31:31];
    assign _4331 = _4330 ^ _309;
    assign _4956 = g_data_left ? _4955 : _4331;
    assign _4957 = _971 ? _995 : _4956;
    assign _5368 = _1203 ? _4957 : g_last;
    assign _5369 = _1195 ? _5368 : g_last;
    assign _5371 = _941 ? _5370 : _5369;
    assign _5373 = _755 ? _2345 : _5371;
    assign _322 = _5373;
    always @(posedge _426) begin
        if (_424)
            g_last <= vdd;
        else
            g_last <= _322;
    end
    assign _994 = ~ g_last;
    assign _991 = _329 == _2656;
    assign _995 = _991 ? _994 : gnd;
    assign _5375 = _345 == _2656;
    assign _5376 = _5375 ? _773 : g_prev;
    assign _5377 = _941 ? _5376 : g_prev;
    assign _5379 = _755 ? _2345 : _5377;
    assign _323 = _5379;
    always @(posedge _426) begin
        if (_424)
            g_prev <= vdd;
        else
            g_prev <= _323;
    end
    assign _988 = _773 == g_prev;
    assign _5380 = _870 ? _773 : _984;
    assign _5381 = _941 ? _984 : _5380;
    assign _324 = _5381;
    always @(posedge _426) begin
        if (_424)
            _984 <= _2343;
        else
            _984 <= _324;
    end
    assign _980 = ~ _870;
    assign _5383 = _870 ? _2345 : _978;
    assign _5385 = _941 ? _2343 : _5383;
    assign _5387 = _755 ? _2343 : _5385;
    assign _325 = _5387;
    always @(posedge _426) begin
        if (_424)
            _978 <= _2343;
        else
            _978 <= _325;
    end
    assign _974 = ~ _347;
    assign _975 = _784 & _974;
    assign _979 = _975 & _978;
    assign _981 = _979 & _980;
    assign _985 = _981 ? _984 : _773;
    assign _973 = _345 == _2656;
    assign _989 = _973 ? _988 : _985;
    assign _996 = _989 == _995;
    assign _997 = ~ _996;
    assign _998 = _971 & _997;
    assign _5398 = _998 ? _5393 : _5397;
    assign _5389 = g_cnt + _6007;
    assign _5390 = g_data_left ? _5389 : g_cnt;
    assign _5391 = _971 ? g_cnt : _5390;
    assign _5392 = _1203 ? _5391 : g_cnt;
    assign _5393 = _1195 ? _5392 : g_cnt;
    assign _5399 = _941 ? _5398 : _5393;
    assign _5401 = _755 ? _2173 : _5399;
    assign _326 = _5401;
    always @(posedge _426) begin
        if (_424)
            g_cnt <= _2173;
        else
            g_cnt <= _326;
    end
    assign g_data_left = g_cnt < _1156;
    assign _1196 = _971 | g_data_left;
    assign _1203 = _1196 | _1202;
    assign _5418 = _1203 ? _5417 : g_run;
    assign _5419 = _1195 ? _5418 : g_run;
    assign _5437 = _941 ? _5436 : _5419;
    assign _5439 = _755 ? _703 : _5437;
    assign _327 = _5439;
    always @(posedge _426) begin
        if (_424)
            g_run <= _703;
        else
            g_run <= _327;
    end
    assign _970 = g_run == _248;
    assign _329 = host_lane1_stuff;
    assign _965 = _329 == _3478;
    assign _966 = ~ _965;
    assign _971 = _966 & _970;
    assign _2324 = ~ _971;
    assign _2325 = _2324 & g_data_left;
    assign _2328 = _2325 & _2327;
    assign _937 = ~ _931;
    assign _938 = _934 & _937;
    always @(posedge _426) begin
        if (_424)
            _934 <= _2343;
        else
            _934 <= _931;
    end
    assign _935 = ~ _934;
    assign _927 = _502[7:7];
    assign _926 = _502[6:6];
    assign _925 = _502[5:5];
    assign _924 = _502[4:4];
    assign _923 = _502[3:3];
    assign _922 = _502[2:2];
    assign _921 = _502[1:1];
    assign _920 = _502[0:0];
    assign _331 = host_lane1_clk_pin;
    always @* begin
        case (_331)
        0:
            _928 <= _920;
        1:
            _928 <= _921;
        2:
            _928 <= _922;
        3:
            _928 <= _923;
        4:
            _928 <= _924;
        5:
            _928 <= _925;
        6:
            _928 <= _926;
        default:
            _928 <= _927;
        endcase
    end
    always @(posedge _426) begin
        if (_424)
            _931 <= _2343;
        else
            _931 <= _928;
    end
    assign _936 = _931 & _935;
    assign _333 = host_lane1_clk_edge;
    assign _939 = _333 ? _938 : _936;
    assign _1191 = g_ph == _2173;
    assign _895 = _870 & _894;
    assign _896 = _895 & g_hoff;
    assign _1188 = ~ _896;
    assign _1187 = ~ _890;
    assign _1189 = _1187 & _1188;
    assign _1192 = _1189 & _1191;
    assign _1193 = _787 ? vdd : _1192;
    assign _1194 = _347 ? _939 : _1193;
    assign _1185 = ~ _351;
    assign _1184 = _760 | _1183;
    assign _1186 = _1184 & _1185;
    assign _1195 = _1186 & _1194;
    assign _2329 = _1195 & _2328;
    assign _2335 = _2329 & _2334;
    assign _5440 = ~ _351;
    assign _5441 = _337 & _5440;
    assign _5442 = _5441 & _2335;
    assign _5446 = _5442 ? _2343 : _5444;
    assign _5098 = _405 == _2407;
    assign _5448 = _5098 ? _2343 : _5446;
    assign _5111 = _405 == _706;
    assign _5109 = _405 == _2406;
    assign _5112 = _5109 | _5111;
    assign _5113 = _5112 | _433;
    assign _5450 = _5113 ? _2343 : _5448;
    assign _334 = _5450;
    always @(posedge _426) begin
        if (_424)
            _4726 <= _2343;
        else
            _4726 <= _334;
    end
    assign _5452 = _4726 | _5451;
    assign _335 = _5452;
    assign _1180 = ~ _351;
    assign _337 = host_pkt1_en;
    assign _1181 = _337 & _1180;
    assign _1182 = _782 & _1181;
    assign _1183 = _1182 & _335;
    assign _4985 = _782 & _780;
    assign _4984 = _760 | _790;
    assign _4986 = _4984 | _4985;
    assign _4987 = _4986 | _1183;
    assign _4989 = _4987 & _4988;
    assign _5463 = _4989 ? _5462 : g_ph;
    assign _5465 = _755 ? _2173 : _5463;
    assign _338 = _5465;
    always @(posedge _426) begin
        if (_424)
            g_ph <= _2173;
        else
            g_ph <= _338;
    end
    assign _891 = g_ph < _876;
    assign _821 = _557[7:7];
    assign _820 = _557[6:6];
    assign _819 = _557[5:5];
    assign _818 = _557[4:4];
    assign _817 = _557[3:3];
    assign _816 = _557[2:2];
    assign _815 = _557[1:1];
    assign _814 = _557[0:0];
    always @* begin
        case (_343)
        0:
            _822 <= _814;
        1:
            _822 <= _815;
        2:
            _822 <= _816;
        3:
            _822 <= _817;
        4:
            _822 <= _818;
        5:
            _822 <= _819;
        6:
            _822 <= _820;
        default:
            _822 <= _821;
        endcase
    end
    always @(posedge _426) begin
        if (_424)
            _825 <= _2343;
        else
            _825 <= _822;
    end
    assign _826 = _825 == _773;
    assign _845 = ~ g_hoff;
    assign _846 = _845 & _826;
    assign _894 = _846 ? _893 : _891;
    assign _885 = _850[17:0];
    assign _883 = _850[18:18];
    assign _884 = ~ _883;
    assign _886 = { _884,
                    _885 };
    assign _881 = _878[17:0];
    assign _872 = _341[15:1];
    assign _873 = { _2343,
                    _872 };
    always @(posedge _426) begin
        if (_424)
            _876 <= _2173;
        else
            _876 <= _873;
    end
    assign _878 = { gnd,
                    _876,
                    _2656 };
    assign _879 = _878[18:18];
    assign _880 = ~ _879;
    assign _882 = { _880,
                    _881 };
    assign _887 = _882 < _886;
    assign _5466 = _887 | _894;
    assign _5467 = _870 & _5466;
    assign _5472 = _5467 ? _5471 : _5470;
    assign _5474 = _755 ? _2343 : _5472;
    assign _339 = _5474;
    always @(posedge _426) begin
        if (_424)
            g_hoff <= _2343;
        else
            g_hoff <= _339;
    end
    assign _828 = g_hoff & _827;
    assign _844 = _828 ? _843 : _842;
    assign _850 = { _844,
                    _849,
                    vdd };
    assign _851 = _850[18:18];
    assign _852 = ~ _851;
    assign _854 = { _852,
                    _853 };
    assign _809 = _806[17:0];
    assign _802 = { _703,
                    _341 };
    assign _341 = host_lane1_div_int;
    assign _795 = _341[15:1];
    assign _796 = { _2343,
                    _795 };
    assign _797 = { _703,
                    _796 };
    assign _798 = _797[16:0];
    assign _800 = { _798,
                    _3478 };
    assign _803 = _800 - _802;
    always @(posedge _426) begin
        if (_424)
            _806 <= _607;
        else
            _806 <= _803;
    end
    assign _807 = _806[18:18];
    assign _808 = ~ _807;
    assign _810 = { _808,
                    _809 };
    assign _855 = _810 < _854;
    assign _869 = _855 & _868;
    assign _790 = g_mode == _2572;
    assign _791 = _760 | _790;
    assign _788 = _780 & _784;
    assign _792 = _788 & _791;
    assign _870 = _792 & _869;
    assign _888 = _870 & _887;
    assign _890 = _888 & _889;
    assign _916 = _890 ? _915 : _914;
    assign _784 = _345 == _2657;
    assign _785 = ~ _784;
    assign _782 = g_mode == _2656;
    assign _786 = _782 | _785;
    assign _779 = ~ _347;
    always @(posedge _426) begin
        if (_424)
            _776 <= _2343;
        else
            _776 <= _773;
    end
    assign _769 = _502[7:7];
    assign _768 = _502[6:6];
    assign _767 = _502[5:5];
    assign _766 = _502[4:4];
    assign _765 = _502[3:3];
    assign _764 = _502[2:2];
    assign _763 = _502[1:1];
    assign _762 = _502[0:0];
    assign _343 = host_lane1_data_pin;
    always @* begin
        case (_343)
        0:
            _770 <= _762;
        1:
            _770 <= _763;
        2:
            _770 <= _764;
        3:
            _770 <= _765;
        4:
            _770 <= _766;
        5:
            _770 <= _767;
        6:
            _770 <= _768;
        default:
            _770 <= _769;
        endcase
    end
    always @(posedge _426) begin
        if (_424)
            _773 <= _2343;
        else
            _773 <= _770;
    end
    assign _777 = _773 ^ _776;
    assign _778 = _351 & _777;
    assign _780 = _778 & _779;
    assign _787 = _780 & _786;
    assign _919 = _787 ? _918 : _916;
    assign _940 = _347 ? _939 : _919;
    assign _345 = host_lane1_code;
    assign _948 = _345 == _2657;
    assign _949 = ~ _948;
    assign _347 = host_lane1_clk_pin_en;
    assign _945 = ~ _347;
    assign _349 = host_lane1_readback;
    assign _351 = host_lane1_dir;
    assign _942 = ~ _351;
    assign _943 = _760 & _942;
    assign _944 = _943 & _349;
    assign _946 = _944 & _945;
    assign _950 = _946 & _949;
    assign _951 = _950 & _940;
    assign _956 = _951 & _955;
    assign _5484 = _956 ? _3478 : _5482;
    assign _5536 = _941 ? _5535 : _5484;
    assign _1178 = _405 == _2406;
    assign _5538 = _1178 ? _3478 : _5536;
    assign _5307 = _405 == _2405;
    assign _5545 = _5307 ? _5544 : _5538;
    assign _755 = _405 == _2407;
    assign _5552 = _755 ? _5551 : _5545;
    assign _752 = _405 == _706;
    assign _753 = _752 | _433;
    assign _5554 = _753 ? _3478 : _5552;
    assign _352 = _5554;
    always @(posedge _426) begin
        if (_424)
            g_mode <= _3478;
        else
            g_mode <= _352;
    end
    assign _760 = g_mode == _2657;
    assign _761 = _760 & _351;
    assign _941 = _761 & _940;
    assign _1144 = _941 & _1143;
    assign _1158 = _1144 & g_data_left;
    assign _1167 = _1158 & _1166;
    assign g_rx_push = _1167 & _1172;
    always @(posedge _426) begin
        if (_424)
            g_push_r <= _2343;
        else
            g_push_r <= g_rx_push;
    end
    assign _1221 = g_push_r | _1220;
    assign _1224 = _1221 & _1223;
    assign _5158 = ~ _1142;
    assign _5159 = _5158 & _1224;
    assign _5556 = _5159 ? _2345 : _1142;
    assign _5559 = _1228 ? _5558 : _5556;
    assign _353 = _5559;
    always @(posedge _426) begin
        if (_424)
            _1142 <= _2343;
        else
            _1142 <= _353;
    end
    assign _1227 = _1142 | _1224;
    assign _1226 = ~ _1108;
    assign _1228 = _1226 & _1227;
    assign _1106 = _410 & _408;
    assign _1107 = ~ _1106;
    assign _1100 = ~ g_rx_push_0;
    assign _1094 = g_bitpos_0 + _744;
    assign _1089 = ~ _716;
    assign g_tx_bit_0 = _1079 & _1087;
    assign _1090 = g_tx_bit_0 & _1089;
    assign _1091 = _1090 & g_data_left_0;
    assign _1092 = _1051 | _1091;
    assign _1095 = _1092 ? _1094 : g_bitpos_0;
    assign _1097 = _1095 == _703;
    assign _1098 = ~ _1097;
    assign _1063 = _1062 & _408;
    assign _1099 = _1063 & _1098;
    assign _1101 = _1099 & _1100;
    always @(posedge _426) begin
        if (_424)
            _1104 <= _2343;
        else
            _1104 <= _1101;
    end
    assign _1056 = g_bitpos_0 == _2405;
    assign g_rx_push_0 = _1051 & _1056;
    always @(posedge _426) begin
        if (_424)
            g_push_r_0 <= _2343;
        else
            g_push_r_0 <= g_rx_push_0;
    end
    assign _1105 = g_push_r_0 | _1104;
    assign _1108 = _1105 & _1107;
    assign _4491 = _1108 | _1228;
    assign _355 = host_rx_to_tx;
    assign _4492 = _355 & _4491;
    assign _356 = _4492;
    assign _3890 = _356 | _3889;
    assign _3892 = _3890 & _3891;
    assign _5560 = _3892 ^ _5273;
    assign _5566 = _5560 ? _5565 : _357;
    always @(posedge _426) begin
        if (_424)
            _5569 <= _4497;
        else
            _5569 <= _5566;
    end
    assign _357 = _5569;
    assign f_tx_empty = _357 == _4497;
    assign _2314 = ~ _408;
    assign _2315 = _410 & _2314;
    assign _2317 = _2315 ? _2316 : f_tx_empty;
    assign _4767 = _2317 ? _1131 : _4765;
    assign _5576 = g_byte_0[7:1];
    assign _5577 = { _734,
                     _5576 };
    assign _5574 = g_byte_0[6:0];
    assign _5575 = { _5574,
                     _734 };
    assign _5578 = _360 ? _5577 : _5575;
    assign _5579 = _1051 ? _5578 : _5573;
    assign _5580 = _1042 ? _5579 : _5573;
    assign _5581 = _1027 ? _5580 : _5573;
    assign _5582 = _743 ? _5573 : _5581;
    assign _5570 = g_data_left_0 ? _4768 : g_byte_0;
    assign _5571 = _716 ? g_byte_0 : _5570;
    assign _5572 = _1087 ? _5571 : g_byte_0;
    assign _5573 = _1079 ? _5572 : g_byte_0;
    assign _5583 = _686 ? _5582 : _5573;
    assign _358 = _5583;
    always @(posedge _426) begin
        if (_424)
            g_byte_0 <= _466;
        else
            g_byte_0 <= _358;
    end
    assign _4768 = _2312 ? _4767 : g_byte_0;
    assign _4769 = _4768[0:0];
    assign _4777 = { _4769,
                     _4770,
                     _4771,
                     _4772,
                     _4773,
                     _4774,
                     _4775,
                     _4776 };
    assign _360 = host_lane0_lsb_first;
    assign _4778 = _360 ? _4768 : _4777;
    assign _4779 = _4778[0:0];
    assign _5591 = g_bitpos_0 + _744;
    assign _362 = host_lane0_skip;
    assign _1047 = g_cnt_0[5:0];
    assign _1048 = _1047 < _362;
    assign _1049 = ~ _1048;
    assign _1043 = g_cnt_0[15:6];
    assign _1045 = _1043 == _2624;
    assign _1046 = ~ _1045;
    assign _1050 = _1046 | _1049;
    assign _1051 = _1042 & _1050;
    assign _5592 = _1051 ? _5591 : _5589;
    assign _5593 = _1042 ? _5592 : _5589;
    assign _5594 = _1027 ? _5593 : _5589;
    assign _5595 = _743 ? _5589 : _5594;
    assign _5585 = g_bitpos_0 + _744;
    assign _5586 = g_data_left_0 ? _5585 : g_bitpos_0;
    assign _5587 = _716 ? g_bitpos_0 : _5586;
    assign _5588 = _1087 ? _5587 : g_bitpos_0;
    assign _5589 = _1079 ? _5588 : g_bitpos_0;
    assign _5596 = _686 ? _5595 : _5589;
    assign _5598 = _493 ? _703 : _5596;
    assign _363 = _5598;
    always @(posedge _426) begin
        if (_424)
            g_bitpos_0 <= _703;
        else
            g_bitpos_0 <= _363;
    end
    always @* begin
        case (g_bitpos_0)
        0:
            _4787 <= _4779;
        1:
            _4787 <= _4780;
        2:
            _4787 <= _4781;
        3:
            _4787 <= _4782;
        4:
            _4787 <= _4783;
        5:
            _4787 <= _4784;
        6:
            _4787 <= _4785;
        default:
            _4787 <= _4786;
        endcase
    end
    assign _365 = host_lane0_crc_inv;
    assign _367 = host_lane0_init;
    assign _5651 = g_crc_0[30:0];
    assign _5653 = { _5651,
                     _2343 };
    assign _5644 = g_crc_0[31:31];
    assign _5645 = _734 ^ _5644;
    assign _5647 = _5645 ? _376 : _2700;
    assign _5641 = g_crc_0[30:0];
    assign _5643 = { _5641,
                     _2343 };
    assign _5648 = _5643 ^ _5647;
    assign _369 = host_lane0_len_pos;
    assign _5637 = g_cnt_0[5:0];
    assign _5638 = _5637 < _369;
    assign _5639 = ~ _5638;
    assign _5632 = g_cnt_0[15:6];
    assign _5634 = _5632 == _2624;
    assign _5635 = ~ _5634;
    assign _371 = host_lane0_crc_resid;
    assign _5631 = ~ _371;
    assign _5636 = _5631 | _5635;
    assign _5640 = _5636 | _5639;
    assign _5649 = _5640 ? _5648 : _5630;
    assign _1028 = _686 & _1027;
    assign _1042 = _1028 & g_data_left_0;
    assign _5650 = _1042 ? _5649 : _5630;
    assign _373 = host_lane0_crc_width;
    assign _5608 = g_left_0 - _4349;
    assign _5609 = _4402 ? _5608 : _5606;
    assign _5610 = _1027 ? _5609 : _5606;
    assign _5611 = _743 ? _5606 : _5610;
    assign _5602 = g_left_0 - _4349;
    assign _5603 = g_data_left_0 ? g_left_0 : _5602;
    assign _5604 = _716 ? g_left_0 : _5603;
    assign _5605 = _1087 ? _5604 : g_left_0;
    assign _5606 = _1079 ? _5605 : g_left_0;
    assign _5612 = _686 ? _5611 : _5606;
    assign _5613 = _5600 ? _373 : _5612;
    assign _5615 = _493 ? _4497 : _5613;
    assign _374 = _5615;
    always @(posedge _426) begin
        if (_424)
            g_left_0 <= _4497;
        else
            g_left_0 <= _374;
    end
    assign _1085 = g_left_0 == _4497;
    assign _1086 = ~ _1085;
    assign _4400 = ~ g_data_left_0;
    assign _4399 = _686 & _1027;
    assign _4401 = _4399 & _4400;
    assign _4402 = _4401 & _1086;
    assign _5654 = _4402 ? _5653 : _5650;
    assign _1027 = ~ _716;
    assign _5655 = _1027 ? _5654 : _5630;
    assign _5656 = _743 ? _5630 : _5655;
    assign _376 = host_lane0_poly;
    assign _5622 = g_crc_0[31:31];
    assign _5623 = _4789 ^ _5622;
    assign _5625 = _5623 ? _376 : _2700;
    assign _5619 = g_crc_0[30:0];
    assign _5621 = { _5619,
                     _2343 };
    assign _5626 = _5621 ^ _5625;
    assign _5616 = g_crc_0[30:0];
    assign _5618 = { _5616,
                     _2343 };
    assign _5627 = g_data_left_0 ? _5626 : _5618;
    assign _5628 = _716 ? g_crc_0 : _5627;
    assign _5629 = _1087 ? _5628 : g_crc_0;
    assign _5630 = _1079 ? _5629 : g_crc_0;
    assign _5657 = _686 ? _5656 : _5630;
    assign _5658 = _493 ? _367 : _5657;
    assign _5660 = _491 ? _2700 : _5658;
    assign _377 = _5660;
    always @(posedge _426) begin
        if (_424)
            g_crc_0 <= _2700;
        else
            g_crc_0 <= _377;
    end
    assign _4406 = g_crc_0[31:31];
    assign _4407 = _4406 ^ _365;
    assign _4788 = g_data_left_0 ? _4787 : _4407;
    assign _4789 = _716 ? _740 : _4788;
    assign _5661 = _1087 ? _4789 : g_last_0;
    assign _5662 = _1079 ? _5661 : g_last_0;
    assign _5664 = _686 ? _5663 : _5662;
    assign _5666 = _493 ? _2345 : _5664;
    assign _378 = _5666;
    always @(posedge _426) begin
        if (_424)
            g_last_0 <= vdd;
        else
            g_last_0 <= _378;
    end
    assign _739 = ~ g_last_0;
    assign _736 = _385 == _2656;
    assign _740 = _736 ? _739 : gnd;
    assign _5668 = _399 == _2656;
    assign _5669 = _5668 ? _514 : g_prev_0;
    assign _5670 = _686 ? _5669 : g_prev_0;
    assign _5672 = _493 ? _2345 : _5670;
    assign _379 = _5672;
    always @(posedge _426) begin
        if (_424)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _379;
    end
    assign _733 = _514 == g_prev_0;
    assign _5673 = _615 ? _514 : _729;
    assign _5674 = _686 ? _729 : _5673;
    assign _380 = _5674;
    always @(posedge _426) begin
        if (_424)
            _729 <= _2343;
        else
            _729 <= _380;
    end
    assign _725 = ~ _615;
    assign _5676 = _615 ? _2345 : _723;
    assign _5678 = _686 ? _2343 : _5676;
    assign _5680 = _493 ? _2343 : _5678;
    assign _381 = _5680;
    always @(posedge _426) begin
        if (_424)
            _723 <= _2343;
        else
            _723 <= _381;
    end
    assign _719 = ~ _403;
    assign _720 = _525 & _719;
    assign _724 = _720 & _723;
    assign _726 = _724 & _725;
    assign _730 = _726 ? _729 : _514;
    assign _718 = _399 == _2656;
    assign _734 = _718 ? _733 : _730;
    assign _741 = _734 == _740;
    assign _742 = ~ _741;
    assign _743 = _716 & _742;
    assign _5691 = _743 ? _5686 : _5690;
    assign _5682 = g_cnt_0 + _6007;
    assign _5683 = g_data_left_0 ? _5682 : g_cnt_0;
    assign _5684 = _716 ? g_cnt_0 : _5683;
    assign _5685 = _1087 ? _5684 : g_cnt_0;
    assign _5686 = _1079 ? _5685 : g_cnt_0;
    assign _5692 = _686 ? _5691 : _5686;
    assign _5694 = _493 ? _2173 : _5692;
    assign _382 = _5694;
    always @(posedge _426) begin
        if (_424)
            g_cnt_0 <= _2173;
        else
            g_cnt_0 <= _382;
    end
    assign g_data_left_0 = g_cnt_0 < _1040;
    assign _1080 = _716 | g_data_left_0;
    assign _1087 = _1080 | _1086;
    assign _5711 = _1087 ? _5710 : g_run_0;
    assign _5712 = _1079 ? _5711 : g_run_0;
    assign _5730 = _686 ? _5729 : _5712;
    assign _5732 = _493 ? _703 : _5730;
    assign _383 = _5732;
    always @(posedge _426) begin
        if (_424)
            g_run_0 <= _703;
        else
            g_run_0 <= _383;
    end
    assign _715 = g_run_0 == _224;
    assign _385 = host_lane0_stuff;
    assign _710 = _385 == _3478;
    assign _711 = ~ _710;
    assign _716 = _711 & _715;
    assign _2308 = ~ _716;
    assign _2309 = _2308 & g_data_left_0;
    assign _2312 = _2309 & _2311;
    assign _682 = ~ _676;
    assign _683 = _679 & _682;
    always @(posedge _426) begin
        if (_424)
            _679 <= _2343;
        else
            _679 <= _676;
    end
    assign _680 = ~ _679;
    assign _672 = _502[7:7];
    assign _671 = _502[6:6];
    assign _670 = _502[5:5];
    assign _669 = _502[4:4];
    assign _668 = _502[3:3];
    assign _667 = _502[2:2];
    assign _666 = _502[1:1];
    assign _665 = _502[0:0];
    assign _387 = host_lane0_clk_pin;
    always @* begin
        case (_387)
        0:
            _673 <= _665;
        1:
            _673 <= _666;
        2:
            _673 <= _667;
        3:
            _673 <= _668;
        4:
            _673 <= _669;
        5:
            _673 <= _670;
        6:
            _673 <= _671;
        default:
            _673 <= _672;
        endcase
    end
    always @(posedge _426) begin
        if (_424)
            _676 <= _2343;
        else
            _676 <= _673;
    end
    assign _681 = _676 & _680;
    assign _389 = host_lane0_clk_edge;
    assign _684 = _389 ? _683 : _681;
    assign _1075 = g_ph_0 == _2173;
    assign _640 = _615 & _639;
    assign _641 = _640 & g_hoff_0;
    assign _1072 = ~ _641;
    assign _1071 = ~ _635;
    assign _1073 = _1071 & _1072;
    assign _1076 = _1073 & _1075;
    assign _1077 = _528 ? vdd : _1076;
    assign _1078 = _403 ? _684 : _1077;
    assign _1069 = ~ _408;
    assign _1068 = _498 | _1067;
    assign _1070 = _1068 & _1069;
    assign _1079 = _1070 & _1078;
    assign _2313 = _1079 & _2312;
    assign _2319 = _2313 & _2318;
    assign _5733 = ~ _408;
    assign _5734 = _410 & _5733;
    assign _5735 = _5734 & _2319;
    assign _5739 = _5735 ? _2343 : _5737;
    assign _5741 = _4916 ? _2343 : _5739;
    assign _5743 = _4914 ? _2343 : _5741;
    assign _390 = _5743;
    always @(posedge _426) begin
        if (_424)
            _4703 <= _2343;
        else
            _4703 <= _390;
    end
    assign _5745 = _4703 | _5744;
    assign _391 = _5745;
    assign _1064 = ~ _408;
    assign _1065 = _410 & _1064;
    assign _1066 = _523 & _1065;
    assign _1067 = _1066 & _391;
    assign _4817 = _523 & _521;
    assign _4816 = _498 | _531;
    assign _4818 = _4816 | _4817;
    assign _4819 = _4818 | _1067;
    assign _4821 = _4819 & _4820;
    assign _5756 = _4821 ? _5755 : g_ph_0;
    assign _5758 = _493 ? _2173 : _5756;
    assign _392 = _5758;
    always @(posedge _426) begin
        if (_424)
            g_ph_0 <= _2173;
        else
            g_ph_0 <= _392;
    end
    assign _636 = g_ph_0 < _621;
    assign _565 = _557[7:7];
    assign _564 = _557[6:6];
    assign _563 = _557[5:5];
    assign _562 = _557[4:4];
    assign _561 = _557[3:3];
    assign _560 = _557[2:2];
    assign _559 = _557[1:1];
    assign _394 = pins_hn;
    always @(posedge _426) begin
        if (_424)
            _557 <= _466;
        else
            _557 <= _394;
    end
    assign _558 = _557[0:0];
    always @* begin
        case (_401)
        0:
            _566 <= _558;
        1:
            _566 <= _559;
        2:
            _566 <= _560;
        3:
            _566 <= _561;
        4:
            _566 <= _562;
        5:
            _566 <= _563;
        6:
            _566 <= _564;
        default:
            _566 <= _565;
        endcase
    end
    always @(posedge _426) begin
        if (_424)
            _569 <= _2343;
        else
            _569 <= _566;
    end
    assign _570 = _569 == _514;
    assign _590 = ~ g_hoff_0;
    assign _591 = _590 & _570;
    assign _639 = _591 ? _638 : _636;
    assign _630 = _595[17:0];
    assign _628 = _595[18:18];
    assign _629 = ~ _628;
    assign _631 = { _629,
                    _630 };
    assign _626 = _623[17:0];
    assign _617 = _397[15:1];
    assign _618 = { _2343,
                    _617 };
    always @(posedge _426) begin
        if (_424)
            _621 <= _2173;
        else
            _621 <= _618;
    end
    assign gnd = 1'b0;
    assign _623 = { gnd,
                    _621,
                    _2656 };
    assign _624 = _623[18:18];
    assign _625 = ~ _624;
    assign _627 = { _625,
                    _626 };
    assign _632 = _627 < _631;
    assign _5759 = _632 | _639;
    assign _5760 = _615 & _5759;
    assign _5765 = _5760 ? _5764 : _5763;
    assign _5767 = _493 ? _2343 : _5765;
    assign _395 = _5767;
    always @(posedge _426) begin
        if (_424)
            g_hoff_0 <= _2343;
        else
            g_hoff_0 <= _395;
    end
    assign _572 = g_hoff_0 & _571;
    assign _589 = _572 ? _588 : _587;
    assign _595 = { _589,
                    _594,
                    vdd };
    assign _596 = _595[18:18];
    assign _597 = ~ _596;
    assign _599 = { _597,
                    _598 };
    assign _550 = _547[17:0];
    assign _543 = { _703,
                    _397 };
    assign _397 = host_lane0_div_int;
    assign _536 = _397[15:1];
    assign _537 = { _2343,
                    _536 };
    assign _538 = { _703,
                    _537 };
    assign _539 = _538[16:0];
    assign _541 = { _539,
                    _3478 };
    assign _544 = _541 - _543;
    always @(posedge _426) begin
        if (_424)
            _547 <= _607;
        else
            _547 <= _544;
    end
    assign _548 = _547[18:18];
    assign _549 = ~ _548;
    assign _551 = { _549,
                    _550 };
    assign _600 = _551 < _599;
    assign _614 = _600 & _613;
    assign _531 = g_mode_0 == _2572;
    assign _532 = _498 | _531;
    assign _529 = _521 & _525;
    assign _533 = _529 & _532;
    assign _615 = _533 & _614;
    assign _633 = _615 & _632;
    assign _635 = _633 & _634;
    assign _661 = _635 ? _660 : _659;
    assign _399 = host_lane0_code;
    assign _525 = _399 == _2657;
    assign _526 = ~ _525;
    assign _527 = _523 | _526;
    assign _520 = ~ _403;
    always @(posedge _426) begin
        if (_424)
            _517 <= _2343;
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
    assign _401 = host_lane0_data_pin;
    always @* begin
        case (_401)
        0:
            _511 <= _503;
        1:
            _511 <= _504;
        2:
            _511 <= _505;
        3:
            _511 <= _506;
        4:
            _511 <= _507;
        5:
            _511 <= _508;
        6:
            _511 <= _509;
        default:
            _511 <= _510;
        endcase
    end
    always @(posedge _426) begin
        if (_424)
            _514 <= _2343;
        else
            _514 <= _511;
    end
    assign _518 = _514 ^ _517;
    assign _519 = _408 & _518;
    assign _521 = _519 & _520;
    assign _528 = _521 & _527;
    assign _664 = _528 ? _663 : _661;
    assign _403 = host_lane0_clk_pin_en;
    assign _685 = _403 ? _684 : _664;
    assign _498 = g_mode_0 == _2657;
    assign _499 = _498 & _408;
    assign _686 = _499 & _685;
    assign _5829 = _686 ? _5828 : _5777;
    assign _1062 = _405 == _705;
    assign _5831 = _1062 ? _3478 : _5829;
    assign _5600 = _405 == _2411;
    assign _5838 = _5600 ? _5837 : _5831;
    assign _493 = _405 == _744;
    assign _5845 = _493 ? _5844 : _5838;
    assign _490 = _405 == _706;
    assign _491 = _490 | _433;
    assign _5847 = _491 ? _3478 : _5845;
    assign _404 = _5847;
    always @(posedge _426) begin
        if (_424)
            g_mode_0 <= _3478;
        else
            g_mode_0 <= _404;
    end
    assign _523 = g_mode_0 == _2656;
    assign _2356 = _523 | _498;
    assign _4916 = _405 == _744;
    assign _5853 = _4916 ? _2345 : _4698;
    assign _4912 = _405 == _706;
    assign _3528 = _1742[90:88];
    assign _3527 = _1736[90:88];
    assign _3526 = _1730[90:88];
    assign _3525 = _1287[90:88];
    always @* begin
        case (f_winner)
        0:
            f_w_tx_pin <= _3525;
        1:
            f_w_tx_pin <= _3526;
        2:
            f_w_tx_pin <= _3527;
        default:
            f_w_tx_pin <= _3528;
        endcase
    end
    assign _3521 = _1742[87:87];
    assign _3520 = _1736[87:87];
    assign _3519 = _1730[87:87];
    assign _3518 = _1287[87:87];
    always @* begin
        case (f_winner)
        0:
            _3522 <= _3518;
        1:
            _3522 <= _3519;
        2:
            _3522 <= _3520;
        default:
            _3522 <= _3521;
        endcase
    end
    assign _5848 = ~ _3522;
    assign _5849 = _2190 & _5848;
    assign _5851 = _5849 ? f_w_tx_pin : _703;
    assign _405 = _5851;
    assign _4910 = _405 == _705;
    assign _4913 = _4910 | _4912;
    assign _4914 = _4913 | _433;
    assign _5855 = _4914 ? _2343 : _5853;
    assign _406 = _5855;
    always @(posedge _426) begin
        if (_424)
            _4698 <= _2343;
        else
            _4698 <= _406;
    end
    assign _408 = host_lane0_dir;
    assign _4694 = ~ _408;
    assign _410 = host_pkt0_en;
    assign _4695 = _410 & _4694;
    assign _4699 = _4695 & _4698;
    assign _4700 = _4699 & _2356;
    assign _4705 = _4700 & _4704;
    assign _4710 = _4705 & _4709;
    assign f_pkt_tx_req0 = _4710 & _2513;
    assign _4917 = f_pkt_tx_req0 | _4713;
    assign _4692 = ~ _2461;
    assign _2465 = f_fetch_rd | f_sweeping;
    assign _2469 = _2465 | f_store_we;
    assign _4691 = ~ _2469;
    assign _4693 = _4691 & _4692;
    assign f_pkt_g0 = _4693 & _4917;
    assign _5856 = f_pkt_g0 & _4713;
    assign _5858 = _5856 | _5857;
    assign _5860 = _5858 | _5859;
    assign _412 = host_spec_locs_we;
    assign f_spec_we = _412 & _2360;
    assign _5862 = f_spec_we ? _2343 : _5860;
    assign _413 = _5862;
    always @(posedge _426) begin
        if (_424)
            _2461 <= _2343;
        else
            _2461 <= _413;
    end
    assign f_rmw_go = _2461 & _2470;
    assign _5089 = f_rmw_go ? _5088 : _5087;
    assign _5863 = _5089[11:4];
    assign _2467 = ~ f_sweeping;
    assign _415 = host_rec_we;
    assign _2466 = _415 & _2360;
    assign f_store_we = _2466 & _2467;
    assign _5864 = f_store_we ? _201 : _5863;
    assign _5866 = f_sweeping ? _5865 : _5864;
    assign _2463 = f_beat < _706;
    assign f_fetch_rd = f_in_fetch & _2463;
    assign _5869 = f_fetch_rd ? _5868 : _5866;
    assign _5955 = _5954[_5869];
    always @(posedge _426) begin
        if (_5961)
            _5962 <= _5955;
    end
    assign _416 = _5962;
    assign _1336 = f_beat == _706;
    assign _1337 = f_in_fetch & _1336;
    assign _1338 = _1337 ? _416 : _1276;
    assign _1351 = { _1338,
                     _1342,
                     _1346,
                     _1350 };
    assign _1352 = _1351[175:64];
    assign _1356 = _1352[23:16];
    assign _1357 = _1356[7:7];
    assign _1396 = _1357 ? _1395 : _703;
    assign _1423 = _1396 < _1422;
    assign _1424 = _1423 ? _1422 : _1396;
    assign _1479 = _1424 < _1478;
    assign _1480 = _1479 ? _1478 : _1424;
    assign _1591 = _1480 < _1590;
    assign _1592 = _1591 ? _1590 : _1480;
    always @(posedge _426) begin
        if (_424)
            f_adjage0 <= _703;
        else
            f_adjage0 <= _1592;
    end
    always @* begin
        case (f_winner)
        0:
            _4564 <= f_adjage0;
        1:
            _4564 <= f_adjage1;
        2:
            _4564 <= f_adjage2;
        default:
            _4564 <= f_adjage3;
        endcase
    end
    assign _4566 = f_entry_now ? _703 : _4564;
    assign _5977 = { _2627,
                     _4566 };
    assign _5974 = _1327 + _6007;
    assign _5970 = _1327 == _2609;
    assign _5971 = ~ _5970;
    assign _1385 = 9'b111111111;
    assign _1386 = _1378 == _1385;
    assign _1383 = 6'b111111;
    assign _1382 = _1378[5:0];
    assign _1384 = _1382 == _1383;
    assign _5963 = 9'b000000001;
    assign _5964 = _1378 + _5963;
    assign _5966 = _2438 ? _4081 : _5964;
    assign _417 = _5966;
    always @(posedge _426) begin
        if (_424)
            _1378 <= _4081;
        else
            _1378 <= _417;
    end
    assign _1379 = _1378[2:0];
    assign _1381 = _1379 == _2405;
    assign _1375 = _1374[63:62];
    always @* begin
        case (_1375)
        0:
            f_tick <= vdd;
        1:
            f_tick <= _1381;
        2:
            f_tick <= _1384;
        default:
            f_tick <= _1386;
        endcase
    end
    assign _5972 = f_tick & _5971;
    assign _5975 = _5972 ? _5974 : _1327;
    assign _5967 = f_a_rst[1:1];
    assign _5968 = f_act_en & _5967;
    assign _5978 = _5968 ? _5977 : _5975;
    assign _5980 = _2438 ? _2173 : _5978;
    assign _418 = _5980;
    always @(posedge _426) begin
        if (_424)
            _1327 <= _2173;
        else
            _1327 <= _418;
    end
    assign _1774 = _1730[25:24];
    always @* begin
        case (_1774)
        0:
            _1775 <= f_clk0;
        1:
            _1775 <= _1327;
        2:
            _1775 <= _1330;
        default:
            _1775 <= _1330;
        endcase
    end
    assign _1777 = _1775 == _2609;
    assign _1845 = _1777 ? _1844 : _1841;
    assign _1310 = { f_in_eval,
                     f_in_eval };
    assign _1311 = { _1310,
                     _1310 };
    assign _1312 = { _1311,
                     _1311 };
    assign _1742 = _1286[511:400];
    assign f_chgmask3 = _1742[23:16];
    assign _1736 = _1286[399:288];
    assign f_chgmask2 = _1736[23:16];
    assign f_chgmask0 = _1287[23:16];
    always @* begin
        case (f_winner)
        0:
            _5986 <= f_chgmask0;
        1:
            _5986 <= f_chgmask1;
        2:
            _5986 <= f_chgmask2;
        default:
            _5986 <= f_chgmask3;
        endcase
    end
    assign _5987 = _2190 ? _5986 : _466;
    assign _5988 = ~ _5987;
    assign f_watch = _1374[57:50];
    assign _5983 = ~ f_watch;
    assign _5984 = f_changed_all & _5983;
    assign _5989 = _5984 & _5988;
    assign _420 = host_keep_chg;
    assign _5981 = f_in_eval & _420;
    assign _5990 = _5981 ? _5989 : _466;
    always @(posedge _426) begin
        if (_424)
            _5993 <= _466;
        else
            _5993 <= _5990;
    end
    assign f_kept = _5993;
    assign _1313 = f_kept & _1312;
    always @(posedge _426) begin
        if (_424)
            _1307 <= _466;
        else
            _1307 <= _1291;
    end
    assign f_chg_now = _1291 ^ _1307;
    assign _5995 = _1263 == _2657;
    assign _5997 = _5995 ? _466 : f_changed;
    assign _5994 = _1263 == _2656;
    assign _5998 = _5994 ? f_changed_all : _5997;
    assign _6000 = _2438 ? _466 : _5998;
    assign _422 = _6000;
    always @(posedge _426) begin
        if (_424)
            f_changed <= _466;
        else
            f_changed <= _422;
    end
    assign _1309 = f_changed | f_chg_now;
    assign f_changed_all = _1309 | _1313;
    assign _1768 = f_changed_all & f_chgmask1;
    assign _1770 = _1768 == _466;
    assign _1771 = ~ _1770;
    assign f_chgmask1 = _1730[23:16];
    assign _1767 = f_chgmask1 == _466;
    assign _1772 = _1767 | _1771;
    assign _1761 = _1730[7:0];
    assign _1759 = _1730[15:8];
    assign vdd = 1'b1;
    assign _424 = clear;
    assign _426 = clock;
    assign _428 = pins_in;
    always @(posedge _426) begin
        if (_424)
            _502 <= _466;
        else
            _502 <= _428;
    end
    always @(posedge _426) begin
        if (_424)
            _1291 <= _466;
        else
            _1291 <= _502;
    end
    assign _1760 = _1291 ^ _1759;
    assign _1762 = _1760 & _1761;
    assign _1764 = _1762 == _466;
    assign _1730 = _1286[287:176];
    assign f_valid1 = _1730[111:111];
    assign _1765 = f_valid1 & _1764;
    assign _1773 = _1765 & _1772;
    assign _1846 = _1773 & _1845;
    assign _1856 = _1846 & _1855;
    assign _1895 = _1856 & _1894;
    assign _1896 = f_in_eval & _1895;
    assign _1900 = _1896 & _1899;
    assign f_fire1 = _1900 & _1757;
    assign _2196 = f_fire1 ? _2656 : _2194;
    assign f_winner = f_fire0 ? _3478 : _2196;
    always @* begin
        case (f_winner)
        0:
            _4551 <= _4547;
        1:
            _4551 <= _4548;
        2:
            _4551 <= _4549;
        default:
            _4551 <= _4550;
        endcase
    end
    assign f_a_rst = f_entry_now ? _4552 : _4551;
    assign _6001 = f_a_rst[0:0];
    assign _1270 = f_beat == _706;
    assign f_in_fetch = _1263 == _2656;
    assign f_entry_now = f_in_fetch & _1270;
    assign f_act_en = f_entry_now | _2190;
    assign _6002 = f_act_en & _6001;
    assign _6012 = _6002 ? _6011 : _6009;
    assign _6014 = _2438 ? _2173 : _6012;
    assign _429 = _6014;
    always @(posedge _426) begin
        if (_424)
            f_clk0 <= _2173;
        else
            f_clk0 <= _429;
    end
    assign _2552 = _1374[33:32];
    always @* begin
        case (_2552)
        0:
            _2553 <= f_clk0;
        1:
            _2553 <= _1327;
        2:
            _2553 <= _1330;
        default:
            _2553 <= _1330;
        endcase
    end
    assign _2551 = _1374[49:34];
    assign _2554 = _2551 < _2553;
    assign _1374 = _1286[63:0];
    assign _2549 = _1374[31:31];
    assign _2547 = ~ _2190;
    assign _2548 = f_in_eval & _2547;
    assign _2550 = _2548 & _2549;
    assign _2555 = _2550 & _2554;
    assign _2560 = _2555 & _2559;
    assign _2568 = _2560 | f_unexp_now;
    assign f_viol_now = _2568 | f_amb_now;
    assign _6020 = f_viol_now ? _6019 : f_beat;
    assign _6023 = _2190 ? _6022 : _6020;
    assign _6016 = _1263 == _2657;
    assign _6024 = _6016 ? _6023 : f_beat;
    assign _6015 = _1263 == _2656;
    assign _6027 = _6015 ? _6026 : _6024;
    assign _6029 = _2438 ? _703 : _6027;
    assign _430 = _6029;
    always @(posedge _426) begin
        if (_424)
            f_beat <= _703;
        else
            f_beat <= _430;
    end
    assign _6032 = f_beat == _706;
    assign _6033 = _6032 ? _416 : _1276;
    assign _6030 = _1263 == _2656;
    assign _6034 = _6030 ? _6033 : _1276;
    assign _431 = _6034;
    always @(posedge _426) begin
        if (_424)
            _1276 <= _1275;
        else
            _1276 <= _431;
    end
    assign _1286 = { _1276,
                     _1279,
                     _1282,
                     _1285 };
    assign _1287 = _1286[175:64];
    assign f_valid0 = _1287[111:111];
    assign _1298 = f_valid0 & _1297;
    assign _1320 = _1298 & _1319;
    assign _1617 = _1320 & _1616;
    assign _1668 = _1617 & _1667;
    assign _1715 = _1668 & _1714;
    assign f_in_eval = _1263 == _2657;
    assign _1716 = f_in_eval & _1715;
    assign _1725 = _1716 & _1724;
    assign f_fire0 = _1725 & _1757;
    assign _1902 = f_fire0 | f_fire1;
    assign _2046 = _1902 | f_fire2;
    assign _2190 = _2046 | f_fire3;
    assign _6053 = _2190 ? _6052 : _6050;
    assign _6038 = _1263 == _2572;
    assign _6040 = _6038 ? _3478 : _1263;
    assign _6036 = _1263 == _2657;
    assign _6054 = _6036 ? _6053 : _6040;
    assign _6035 = _1263 == _2656;
    assign _6057 = _6035 ? _6056 : _6054;
    assign _433 = host_stop;
    assign _6059 = _433 ? _3478 : _6057;
    assign _6061 = _2438 ? _2656 : _6059;
    assign _434 = _6061;
    always @(posedge _426) begin
        if (_424)
            _1263 <= _3478;
        else
            _1263 <= _434;
    end
    assign _2360 = _1263 == _3478;
    assign _436 = host_verify;
    assign _3641 = _436 & _2360;
    assign _3643 = _3641 & _3642;
    assign _6063 = _3643 ? _2345 : f_sweeping;
    assign _6073 = f_sweeping ? _6072 : _6063;
    assign _437 = _6073;
    always @(posedge _426) begin
        if (_424)
            f_sweeping <= _2343;
        else
            f_sweeping <= _437;
    end
    assign _6086 = f_sweeping ? _6085 : _6079;
    assign _438 = _6086;
    always @(posedge _426) begin
        if (_424)
            f_image_valid <= _2343;
        else
            f_image_valid <= _438;
    end
    assign _440 = host_start;
    assign _2437 = _440 & f_image_valid;
    assign _2438 = _2437 & _2383;
    assign _6119 = _2438 ? _466 : _6117;
    assign _441 = _6119;
    always @(posedge _426) begin
        if (_424)
            f_pout <= _466;
        else
            f_pout <= _441;
    end
    assign _3566 = f_pout[7:7];
    assign _443 = host_pin_src;
    assign _3562 = _443[23:21];
    always @* begin
        case (_3562)
        0:
            _3573 <= _3566;
        1:
            _3573 <= f_lane0_out;
        2:
            _3573 <= _3567;
        3:
            _3573 <= _3568;
        4:
            _3573 <= _3570;
        5:
            _3573 <= f_lane1_out;
        6:
            _3573 <= _3571;
        default:
            _3573 <= _3572;
        endcase
    end
    assign _3637 = { _3573,
                     _3582,
                     _3591,
                     _3600,
                     _3609,
                     _3618,
                     _3627,
                     _3636 };
    assign _6121 = _3637 & _6120;
    assign pins_out = _6121;
    assign pins_oe = _3640;
    assign st_running = _3491;
    assign st_in_entry = f_in_fetch;
    assign st_cur_loc = _2274;
    assign st_accepting = _3490;
    assign st_taken = _3488;
    assign st_taken_edge = _3485;
    assign st_viol = _3482;
    assign st_viol_kind = _3479;
    assign st_timestamp = ts_reg;
    assign st_tx_full = _1112;
    assign st_tx_empty = f_tx_empty;
    assign st_rx_data = _3474;
    assign st_rx_empty = _3260;
    assign st_vlog_data = _3258;
    assign st_vlog_empty = _2596;
    assign st_cov_rdata = _2708;
    assign st_irq = _2600;
    assign st_halted_viol = _2533;
    assign st_rx_overflow = _2526;
    assign st_vlog_overflow = _2448;
    assign st_cov_overrun = _2441;
    assign st_host_err = _2424;
    assign st_host_err_cause = _2429;
    assign st_lane_active = _2357;
    assign st_image_valid = f_image_valid;
    assign st_verify_busy = f_sweeping;
    assign st_tx_collision = _2344;
    assign st_drops = _2294;
    assign st_lane_status = _1026;
    assign st_pkt_busy = _211;
    assign st_pkt_rdata = _467;
    assign st_pkt_cnt = _461;
    assign st_cnt = _454;
    assign st_crc = _451;
    assign st_spec_locs = _448;

endmodule
