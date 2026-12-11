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
    host_start_loc,
    host_role,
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
    host_rec_wdata,
    host_pkt_wdata,
    host_rec_waddr,
    host_crc_cfg,
    host_lane1_sync_mask,
    host_lane1_sync,
    host_lane0_readback,
    host_lane0_sync_mask,
    host_lane0_sync,
    host_match_addr,
    host_rx_pop,
    host_cnt_b,
    host_cnt_a,
    host_cnt_updown,
    host_pkt_addr,
    host_pkt_we,
    host_pkt_req,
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
    pins_in,
    clear,
    clock,
    host_recover_loc,
    host_fetch_ahead,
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
    input [5:0] host_start_loc;
    input [1:0] host_role;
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
    input [127:0] host_rec_wdata;
    input [7:0] host_pkt_wdata;
    input [7:0] host_rec_waddr;
    input [2:0] host_crc_cfg;
    input [15:0] host_lane1_sync_mask;
    input [15:0] host_lane1_sync;
    input host_lane0_readback;
    input [15:0] host_lane0_sync_mask;
    input [15:0] host_lane0_sync;
    input [7:0] host_match_addr;
    input host_rx_pop;
    input [7:0] host_cnt_b;
    input [7:0] host_cnt_a;
    input host_cnt_updown;
    input [11:0] host_pkt_addr;
    input host_pkt_we;
    input host_pkt_req;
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
    input [7:0] pins_in;
    input clear;
    input clock;
    input [5:0] host_recover_loc;
    input host_fetch_ahead;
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

    wire [23:0] _472;
    wire [7:0] _477;
    wire [7:0] _499;
    wire [7:0] _5;
    reg [7:0] _478;
    wire [2:0] _714;
    wire [2:0] _755;
    wire [2:0] _756;
    wire [2:0] _717;
    wire [2:0] _716;
    wire [2:0] _718;
    wire [2:0] _719;
    wire [2:0] _757;
    wire [2:0] _759;
    wire [2:0] _761;
    wire [2:0] _8;
    reg [2:0] _715;
    wire [7:0] _1036;
    wire [2:0] _1011;
    wire [2:0] _973;
    wire [2:0] _974;
    wire [2:0] _1012;
    wire [2:0] _1014;
    wire [2:0] _1016;
    wire [2:0] _9;
    reg [2:0] _970;
    wire [7:0] _1026;
    wire [15:0] _1037;
    wire [7:0] _1146;
    wire [7:0] _1147;
    wire [7:0] _1142;
    wire _1143;
    wire _1144;
    wire _1135;
    wire _1132;
    wire _1133;
    wire _1129;
    wire _1126;
    wire _1127;
    wire _1128;
    wire _1130;
    wire _1134;
    wire _1136;
    wire _1125;
    wire _1137;
    wire _1138;
    wire _1145;
    wire [7:0] _1148;
    wire [7:0] _1150;
    wire [7:0] _11;
    reg [7:0] _1141;
    wire [7:0] _1265;
    wire _1261;
    wire _1262;
    wire _1253;
    wire _1250;
    wire _1251;
    wire _1247;
    wire _1244;
    wire _1245;
    wire _1246;
    wire _1248;
    wire _1252;
    wire _1254;
    wire _1124;
    wire _1242;
    wire _1243;
    wire _1255;
    wire _1256;
    wire _1263;
    wire [7:0] _1266;
    wire [7:0] _1268;
    wire [7:0] _12;
    reg [7:0] _1259;
    wire [7:0] _2308;
    wire _2304;
    wire _2305;
    wire _2298;
    wire _2299;
    wire _2306;
    wire [7:0] _2309;
    wire [7:0] _2311;
    wire [7:0] _13;
    reg [7:0] _2302;
    wire [7:0] _2323;
    wire _2319;
    wire _2320;
    wire _2321;
    wire [7:0] _2324;
    wire [7:0] _2326;
    wire [7:0] _14;
    reg [7:0] _2317;
    wire [7:0] _2347;
    wire _2343;
    wire _2344;
    wire _2345;
    wire [7:0] _2348;
    wire _16;
    wire [7:0] _2350;
    wire [7:0] _17;
    reg [7:0] _2341;
    wire [39:0] _2351;
    wire _2403;
    wire _2405;
    wire _2367;
    wire _2401;
    wire _2406;
    wire _2408;
    wire _19;
    reg _2404;
    wire [1:0] _2417;
    wire [2:0] _2490;
    wire [2:0] _2492;
    wire [2:0] _24;
    reg [2:0] _2489;
    wire _2485;
    wire [2:0] _2475;
    wire [2:0] _2471;
    wire [2:0] _2472;
    wire [2:0] _2476;
    wire [2:0] _2467;
    wire [2:0] _2466;
    wire [2:0] _2468;
    wire [2:0] _2465;
    wire [2:0] _2469;
    wire [2:0] _2477;
    wire _2453;
    wire _2449;
    wire _2450;
    wire _2451;
    wire _2452;
    wire _2454;
    wire _2462;
    wire _2444;
    wire _2445;
    wire _2446;
    wire _2436;
    wire _2437;
    wire [1:0] _27;
    wire _2434;
    wire _2435;
    wire _2438;
    wire _2447;
    wire _2430;
    wire _2426;
    wire _2431;
    wire _2424;
    wire _29;
    wire _2423;
    wire _2425;
    wire _2432;
    wire _2421;
    wire _2418;
    wire _2422;
    wire _2433;
    wire _2448;
    wire _2463;
    wire [2:0] _2478;
    wire _2480;
    wire _2481;
    wire _2486;
    wire _2494;
    wire _31;
    wire _2496;
    wire _32;
    reg _2484;
    wire _2336;
    wire _2337;
    wire _2331;
    wire _2338;
    wire _2503;
    wire _2505;
    wire _34;
    reg _2501;
    wire _2314;
    wire _2510;
    wire _2512;
    wire _36;
    reg _2508;
    wire _2557;
    wire f_pkt_drop1;
    wire _38;
    wire _2581;
    wire f_pkt_drop0;
    wire _39;
    wire _2588;
    wire _2586;
    wire _2296;
    wire _2289;
    wire _2297;
    wire _1240;
    wire _1236;
    wire _1241;
    wire _2583;
    wire _40;
    wire _2584;
    wire _2585;
    wire _2587;
    wire _2589;
    wire _2594;
    wire _2596;
    wire _41;
    reg _2592;
    wire _2601;
    wire _2600;
    wire _2602;
    wire _2603;
    wire _2608;
    wire _45;
    wire _2610;
    wire _2612;
    wire _46;
    reg _2606;
    wire _2641;
    wire _2643;
    wire _2639;
    wire _2645;
    wire _2646;
    wire _2647;
    wire _2614;
    wire _2648;
    wire _2650;
    wire _47;
    reg _2599;
    wire _2665;
    wire [4:0] _49;
    wire [5:0] _2658;
    wire _2659;
    wire _2660;
    wire _51;
    wire _2661;
    wire [4:0] _2653;
    wire [4:0] _2651;
    wire [4:0] _53;
    wire _2652;
    wire [4:0] _2654;
    wire [5:0] _2655;
    wire _2656;
    wire _2657;
    wire _2662;
    wire _2666;
    wire _2667;
    wire _2668;
    wire _2770;
    wire _2769;
    wire _2771;
    wire [31:0] _2768;
    wire _2762;
    wire _2760;
    wire _2758;
    wire _56;
    wire _2757;
    wire _2759;
    wire _2761;
    wire f_host_cov_we;
    wire _2764;
    wire [11:0] _2751;
    wire _2748;
    wire _2749;
    wire [11:0] _2750;
    wire _2752;
    wire [11:0] _2753;
    wire [11:0] _2754;
    wire [11:0] _2740;
    wire [11:0] _2701;
    wire [11:0] _2698;
    wire [12:0] _2695;
    wire [9:0] _2692;
    wire [12:0] _2693;
    wire [12:0] _2694;
    reg [2:0] _2669;
    wire [2:0] _57;
    reg [2:0] _2689;
    wire [12:0] _2690;
    wire [12:0] _2675;
    wire [12:0] _2674;
    wire [15:0] _2670;
    wire _2673;
    wire [12:0] _2676;
    wire [12:0] _58;
    reg [12:0] _2685;
    wire _2691;
    wire [12:0] _2696;
    wire [12:0] _2682;
    wire _2697;
    wire [11:0] _2700;
    wire [15:0] _2677;
    wire _2678;
    wire _59;
    reg _2681;
    wire [11:0] _2702;
    wire [11:0] _60;
    reg [11:0] _2741;
    wire [11:0] _2705;
    reg [1:0] _2671;
    reg [15:0] _2672;
    wire [15:0] _2703;
    wire _2704;
    wire [11:0] _2707;
    wire [11:0] _61;
    reg [11:0] _2738;
    wire _2742;
    wire _2743;
    wire [11:0] _2744;
    wire [11:0] _2735;
    wire _2745;
    wire [11:0] _2746;
    wire _2734;
    wire [11:0] _2747;
    wire [7:0] _2730;
    wire [1:0] _2725;
    wire [1:0] _2724;
    wire _2709;
    wire _2708;
    wire _2710;
    wire _62;
    reg _2723;
    wire [1:0] _2726;
    wire [6:0] _2720;
    wire [8:0] _2727;
    wire [7:0] _2718;
    wire [8:0] _2719;
    wire [8:0] _2728;
    wire _2729;
    wire [7:0] _2732;
    wire [31:0] _2755;
    wire [31:0] _64;
    wire [31:0] _2756;
    reg [31:0] _2765[0:255];
    wire [7:0] _65;
    reg [7:0] _2716;
    wire [7:0] _2332;
    wire [7:0] _66;
    reg [7:0] _2335;
    wire [7:0] _68;
    wire [7:0] _2713;
    wire _2711;
    wire _70;
    wire _2327;
    wire _2712;
    wire _71;
    reg _2330;
    wire _72;
    reg _2429;
    wire [7:0] _2717;
    wire [31:0] _2766;
    reg [31:0] _2772;
    wire [31:0] _73;
    wire _2773;
    wire _2774;
    wire [31:0] _2776;
    wire _3323;
    wire _3324;
    wire [47:0] _3321;
    reg [47:0] _3325;
    wire _3317;
    wire _3318;
    reg [47:0] _3319;
    wire _3311;
    wire _3312;
    reg [47:0] _3313;
    wire _3305;
    wire _3306;
    reg [47:0] _3307;
    wire _3299;
    wire _3300;
    reg [47:0] _3301;
    wire _3293;
    wire _3294;
    reg [47:0] _3295;
    wire _3287;
    wire _3288;
    reg [47:0] _3289;
    wire [2:0] _2783;
    wire [2:0] _2784;
    wire [2:0] _76;
    reg [2:0] _2781;
    wire _3281;
    wire _3282;
    wire [2:0] _3251;
    wire [28:0] _2792;
    wire [28:0] _2791;
    wire [28:0] _2794;
    wire [28:0] _2795;
    wire [2:0] _2788;
    wire _2790;
    wire [28:0] _2796;
    wire [28:0] _77;
    reg [28:0] ts_hi_m1;
    wire [28:0] _3249;
    wire [2:0] _2814;
    wire _2810;
    wire _2811;
    wire _2808;
    wire _2812;
    wire [2:0] _2815;
    wire _2805;
    wire _2806;
    wire _2803;
    wire _2802;
    wire _2804;
    wire _2807;
    wire [2:0] _2817;
    wire _2798;
    wire [2:0] _2818;
    wire [2:0] _78;
    reg [2:0] _2801;
    wire _3240;
    wire [2:0] _3242;
    wire [2:0] _2835;
    wire _2831;
    wire _2832;
    wire _2829;
    wire _2833;
    wire [2:0] _2836;
    wire _2826;
    wire _2827;
    wire _2824;
    wire _2823;
    wire _2825;
    wire _2828;
    wire [2:0] _2838;
    wire _2819;
    wire [2:0] _2839;
    wire [2:0] _79;
    reg [2:0] _2822;
    wire _3237;
    wire [2:0] _3239;
    wire [2:0] _3243;
    wire [2:0] _2856;
    wire _2852;
    wire _2853;
    wire _2850;
    wire _2854;
    wire [2:0] _2857;
    wire _2847;
    wire _2848;
    wire _2845;
    wire _2844;
    wire _2846;
    wire _2849;
    wire [2:0] _2859;
    wire _2840;
    wire [2:0] _2860;
    wire [2:0] _80;
    reg [2:0] _2843;
    wire _3233;
    wire [2:0] _3235;
    wire [2:0] _2877;
    wire _2873;
    wire _2874;
    wire _2871;
    wire _2875;
    wire [2:0] _2878;
    wire _2868;
    wire _2869;
    wire _2866;
    wire _2865;
    wire _2867;
    wire _2870;
    wire [2:0] _2880;
    wire _2861;
    wire [2:0] _2881;
    wire [2:0] _81;
    reg [2:0] _2864;
    wire _3230;
    wire [2:0] _3232;
    wire [2:0] _3236;
    wire [2:0] _3244;
    wire [2:0] _2898;
    wire _2894;
    wire _2895;
    wire _2892;
    wire _2896;
    wire [2:0] _2899;
    wire _2889;
    wire _2890;
    wire _2887;
    wire _2886;
    wire _2888;
    wire _2891;
    wire [2:0] _2901;
    wire _2882;
    wire [2:0] _2902;
    wire [2:0] _82;
    reg [2:0] _2885;
    wire _3225;
    wire [2:0] _3227;
    wire [2:0] _2919;
    wire _2915;
    wire _2916;
    wire _2913;
    wire _2917;
    wire [2:0] _2920;
    wire _2910;
    wire _2911;
    wire _2908;
    wire _2907;
    wire _2909;
    wire _2912;
    wire [2:0] _2922;
    wire _2903;
    wire [2:0] _2923;
    wire [2:0] _83;
    reg [2:0] _2906;
    wire _3222;
    wire [2:0] _3224;
    wire [2:0] _3228;
    wire [2:0] _2940;
    wire _2936;
    wire _2937;
    wire _2934;
    wire _2938;
    wire [2:0] _2941;
    wire _2931;
    wire _2932;
    wire _2929;
    wire _2928;
    wire _2930;
    wire _2933;
    wire [2:0] _2943;
    wire _2924;
    wire [2:0] _2944;
    wire [2:0] _84;
    reg [2:0] _2927;
    wire _3218;
    wire [2:0] _3220;
    wire [2:0] _2961;
    wire _2957;
    wire _2958;
    wire _2955;
    wire _2959;
    wire [2:0] _2962;
    wire _2952;
    wire _2953;
    wire _2950;
    wire _2949;
    wire _2951;
    wire _2954;
    wire [2:0] _2964;
    wire _2945;
    wire [2:0] _2965;
    wire [2:0] _85;
    reg [2:0] _2948;
    wire _3215;
    wire [2:0] _3217;
    wire [2:0] _3221;
    wire [2:0] _3229;
    wire [2:0] _3245;
    wire _3210;
    wire _3209;
    wire _3211;
    wire _3207;
    wire _3206;
    wire _3208;
    wire _3212;
    wire _3203;
    wire _3202;
    wire _3204;
    wire _3200;
    wire _3199;
    wire _3201;
    wire _3205;
    wire _3213;
    wire [2:0] _3246;
    wire [2:0] _2983;
    wire _2979;
    wire _2980;
    wire _2977;
    wire _2981;
    wire [2:0] _2984;
    wire _2974;
    wire _2975;
    wire _2973;
    wire _2976;
    wire [2:0] _2986;
    wire _2967;
    wire [2:0] _2972;
    wire _2966;
    wire [2:0] _2987;
    wire [2:0] _86;
    reg [2:0] _2970;
    wire _3188;
    wire _3187;
    wire _3189;
    wire [2:0] _3191;
    wire [2:0] _3005;
    wire _3001;
    wire _3002;
    wire _2999;
    wire _3003;
    wire [2:0] _3006;
    wire _2996;
    wire _2997;
    wire _2995;
    wire _2998;
    wire [2:0] _3008;
    wire _2989;
    wire [2:0] _2994;
    wire _2988;
    wire [2:0] _3009;
    wire [2:0] _87;
    reg [2:0] _2992;
    wire _3183;
    wire _3182;
    wire _3184;
    wire [2:0] _3186;
    wire _3192;
    wire [2:0] _3193;
    wire [2:0] _3027;
    wire _3023;
    wire _3024;
    wire _3021;
    wire _3025;
    wire [2:0] _3028;
    wire _3018;
    wire _3019;
    wire _3017;
    wire _3020;
    wire [2:0] _3030;
    wire _3011;
    wire [2:0] _3016;
    wire _3010;
    wire [2:0] _3031;
    wire [2:0] _88;
    reg [2:0] _3014;
    wire _3176;
    wire _3175;
    wire _3177;
    wire [2:0] _3179;
    wire [2:0] _3049;
    wire _3045;
    wire _3046;
    wire _3043;
    wire _3047;
    wire [2:0] _3050;
    wire _3040;
    wire _3041;
    wire _3039;
    wire _3042;
    wire [2:0] _3052;
    wire _3033;
    wire [2:0] _3038;
    wire _3032;
    wire [2:0] _3053;
    wire [2:0] _89;
    reg [2:0] _3036;
    wire _3171;
    wire _3170;
    wire _3172;
    wire [2:0] _3174;
    wire _3180;
    wire [2:0] _3181;
    wire _3194;
    wire [2:0] _3195;
    wire [2:0] _3071;
    wire _3067;
    wire _3068;
    wire _3065;
    wire _3069;
    wire [2:0] _3072;
    wire _3062;
    wire _3063;
    wire _3061;
    wire _3064;
    wire [2:0] _3074;
    wire _3055;
    wire [2:0] _3060;
    wire _3054;
    wire [2:0] _3075;
    wire [2:0] _90;
    reg [2:0] _3058;
    wire _3162;
    wire _3161;
    wire _3163;
    wire [2:0] _3165;
    wire [2:0] _3093;
    wire _3089;
    wire _3090;
    wire _3087;
    wire _3091;
    wire [2:0] _3094;
    wire _3084;
    wire _3085;
    wire _3083;
    wire _3086;
    wire [2:0] _3096;
    wire _3077;
    wire [2:0] _3082;
    wire _3076;
    wire [2:0] _3097;
    wire [2:0] _91;
    reg [2:0] _3080;
    wire _3157;
    wire _3156;
    wire _3158;
    wire [2:0] _3160;
    wire _3166;
    wire [2:0] _3167;
    wire [2:0] _3115;
    wire _3111;
    wire _3112;
    wire _3109;
    wire _3113;
    wire [2:0] _3116;
    wire _3106;
    wire _3107;
    wire _3105;
    wire _3108;
    wire [2:0] _3118;
    wire _3099;
    wire [2:0] _3104;
    wire _3098;
    wire [2:0] _3119;
    wire [2:0] _92;
    reg [2:0] _3102;
    wire _3150;
    wire _3149;
    wire _3151;
    wire [2:0] _3153;
    wire [2:0] _3137;
    wire _3133;
    wire _3134;
    wire _3131;
    wire _3135;
    wire [2:0] _3138;
    wire _3128;
    wire _3129;
    wire _3127;
    wire _3130;
    wire [2:0] _3140;
    wire _3121;
    wire [2:0] _3126;
    wire _3120;
    wire [2:0] _3141;
    wire [2:0] _93;
    reg [2:0] _3124;
    wire _3145;
    wire _3144;
    wire _3146;
    wire [2:0] _3148;
    wire _3154;
    wire [2:0] _3155;
    wire _3168;
    wire [2:0] _3169;
    wire _3196;
    wire [2:0] _3197;
    wire [2:0] _3198;
    wire [2:0] _3247;
    wire [2:0] _3142;
    wire _3248;
    wire [28:0] _3250;
    wire [31:0] _3252;
    wire [47:0] _3256;
    reg [47:0] _3259;
    wire [47:0] _94;
    reg [47:0] _3283;
    wire [2:0] _3276;
    wire [3:0] _2663;
    wire [3:0] _3265;
    wire [3:0] _3266;
    wire [3:0] _3264;
    wire [3:0] _3267;
    wire [3:0] _2312;
    wire _2313;
    wire _2777;
    wire _2778;
    wire _3262;
    wire [3:0] _3268;
    reg [3:0] _3271;
    wire [3:0] _95;
    wire _2664;
    wire _3260;
    wire _97;
    wire _3261;
    wire [2:0] _3277;
    wire [2:0] _98;
    reg [2:0] _3274;
    reg [47:0] _3326;
    wire [4:0] _3538;
    wire _3539;
    wire _3540;
    reg [7:0] _3541;
    wire [4:0] _3532;
    wire _3533;
    wire _3534;
    reg [7:0] _3535;
    wire [4:0] _3526;
    wire _3527;
    wire _3528;
    reg [7:0] _3529;
    wire [4:0] _3520;
    wire _3521;
    wire _3522;
    reg [7:0] _3523;
    wire [4:0] _3514;
    wire _3515;
    wire _3516;
    reg [7:0] _3517;
    wire [4:0] _3508;
    wire _3509;
    wire _3510;
    reg [7:0] _3511;
    wire [4:0] _3502;
    wire _3503;
    wire _3504;
    reg [7:0] _3505;
    wire [4:0] _3496;
    wire _3497;
    wire _3498;
    reg [7:0] _3499;
    wire [4:0] _3490;
    wire _3491;
    wire _3492;
    reg [7:0] _3493;
    wire [4:0] _3484;
    wire _3485;
    wire _3486;
    reg [7:0] _3487;
    wire [4:0] _3478;
    wire _3479;
    wire _3480;
    reg [7:0] _3481;
    wire [4:0] _3472;
    wire _3473;
    wire _3474;
    reg [7:0] _3475;
    wire [4:0] _3466;
    wire _3467;
    wire _3468;
    reg [7:0] _3469;
    wire [4:0] _3460;
    wire _3461;
    wire _3462;
    reg [7:0] _3463;
    wire [4:0] _3454;
    wire _3455;
    wire _3456;
    reg [7:0] _3457;
    wire [4:0] _3448;
    wire _3449;
    wire _3450;
    reg [7:0] _3451;
    wire [4:0] _3442;
    wire _3443;
    wire _3444;
    reg [7:0] _3445;
    wire [4:0] _3436;
    wire _3437;
    wire _3438;
    reg [7:0] _3439;
    wire [4:0] _3430;
    wire _3431;
    wire _3432;
    reg [7:0] _3433;
    wire [4:0] _3424;
    wire _3425;
    wire _3426;
    reg [7:0] _3427;
    wire [4:0] _3418;
    wire _3419;
    wire _3420;
    reg [7:0] _3421;
    wire [4:0] _3412;
    wire _3413;
    wire _3414;
    reg [7:0] _3415;
    wire [4:0] _3406;
    wire _3407;
    wire _3408;
    reg [7:0] _3409;
    wire [4:0] _3400;
    wire _3401;
    wire _3402;
    reg [7:0] _3403;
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
    wire _3359;
    wire _3360;
    reg [7:0] _3361;
    wire [4:0] _3339;
    wire [4:0] _3340;
    wire [4:0] _3334;
    wire [4:0] _3335;
    wire [4:0] _3341;
    reg [4:0] _3344;
    wire [4:0] _101;
    wire _3353;
    wire _3354;
    reg [7:0] _3355;
    wire [4:0] _3348;
    wire [4:0] _3349;
    wire [4:0] _102;
    reg [4:0] _3338;
    reg [7:0] _3542;
    wire [31:0] _3543;
    wire [31:0] _3544;
    wire [31:0] _106;
    reg [31:0] ts_reg;
    wire [1:0] _3546;
    wire [1:0] _3253;
    wire [1:0] _3255;
    reg [1:0] _3547;
    reg _3550;
    reg [1:0] _3553;
    reg _3556;
    wire _3557;
    wire _3558;
    wire _3559;
    wire [7:0] _3710;
    wire [7:0] _3711;
    wire [7:0] _3584;
    wire [7:0] _3583;
    wire [7:0] _3585;
    wire [7:0] _3581;
    wire [7:0] _3580;
    wire [7:0] _3579;
    wire [7:0] _3578;
    reg [7:0] _3582;
    wire [7:0] _3586;
    wire [7:0] _3587;
    wire [7:0] _3576;
    wire [7:0] _3577;
    wire [7:0] _3588;
    wire [7:0] _3628;
    wire [7:0] _3629;
    wire [7:0] _3631;
    wire [7:0] _3633;
    wire [7:0] _116;
    reg [7:0] f_poe;
    wire [7:0] _3712;
    wire [7:0] _119;
    wire [7:0] _6321;
    wire _3707;
    wire _3706;
    wire _3704;
    wire _3705;
    wire _3703;
    wire _3702;
    wire _3701;
    wire [2:0] _3700;
    reg _3708;
    wire _3698;
    wire _3697;
    wire _3695;
    wire _3696;
    wire _3694;
    wire _3693;
    wire _3692;
    wire [2:0] _3691;
    reg _3699;
    wire _3689;
    wire _3688;
    wire _3686;
    wire _3687;
    wire _3685;
    wire _3684;
    wire _3683;
    wire [2:0] _3682;
    reg _3690;
    wire _3680;
    wire _3679;
    wire _3677;
    wire _3678;
    wire _3676;
    wire _3675;
    wire _3674;
    wire [2:0] _3673;
    reg _3681;
    wire _3671;
    wire _3670;
    wire _3668;
    wire _3669;
    wire _3667;
    wire _3666;
    wire _3665;
    wire [2:0] _3664;
    reg _3672;
    wire _3662;
    wire _3661;
    wire _3659;
    wire _3660;
    wire _3658;
    wire _3657;
    wire _3656;
    wire [2:0] _3655;
    reg _3663;
    wire _3653;
    wire _3652;
    wire _3650;
    wire _3651;
    wire _3649;
    wire _3648;
    wire _3647;
    wire [2:0] _3646;
    reg _3654;
    wire _3644;
    wire _3643;
    wire _3641;
    wire _3642;
    wire _3640;
    wire _3639;
    wire [3:0] _6312;
    wire [7:0] _6314;
    wire [5:0] _6308;
    wire [7:0] _6310;
    wire [6:0] _6304;
    wire [7:0] _6306;
    wire _6303;
    wire [7:0] _6307;
    wire _6302;
    wire [7:0] _6311;
    wire _6301;
    wire [7:0] _6315;
    wire [7:0] _6316;
    wire [3:0] _3623;
    wire [7:0] _3625;
    wire [5:0] _3619;
    wire [7:0] _3621;
    wire [6:0] _3615;
    wire [7:0] _3617;
    wire [7:0] _3612;
    wire [7:0] _3611;
    reg [7:0] _3614;
    wire _3604;
    wire [7:0] _3618;
    wire _3603;
    wire [7:0] _3622;
    wire _3602;
    wire [7:0] _3626;
    wire _3589;
    wire f_a_tx_en;
    wire [7:0] _3627;
    wire [7:0] _6299;
    wire [7:0] _6294;
    wire [7:0] _6293;
    wire [7:0] _6295;
    wire [7:0] _6291;
    wire [7:0] _6290;
    wire [7:0] _6289;
    wire [7:0] _6288;
    reg [7:0] _6292;
    wire [7:0] _6296;
    wire [7:0] _6297;
    wire [7:0] _3573;
    wire [7:0] _3572;
    wire [7:0] _3574;
    wire [7:0] _3570;
    wire [7:0] _3569;
    wire [7:0] _3568;
    wire [7:0] _3567;
    reg [7:0] _3571;
    wire [7:0] f_a_mask;
    wire [7:0] _6286;
    wire [7:0] _6287;
    wire [7:0] _6298;
    wire [7:0] _6300;
    wire [7:0] _6317;
    wire _3561;
    wire f_drive;
    wire _3563;
    wire [7:0] _6318;
    wire [6:0] _2441;
    wire _2442;
    wire [6:0] _2439;
    wire _2440;
    wire _2443;
    wire [31:0] _121;
    wire [31:0] _6279;
    wire [31:0] _3827;
    wire [30:0] _3825;
    wire [31:0] _3826;
    wire [31:0] _3828;
    wire [30:0] _3822;
    wire [31:0] _3823;
    wire [30:0] _3815;
    wire [31:0] _3816;
    wire [31:0] _3818;
    wire [30:0] _3812;
    wire [31:0] _3813;
    wire [30:0] _3805;
    wire [31:0] _3806;
    wire [31:0] _3808;
    wire [30:0] _3802;
    wire [31:0] _3803;
    wire [30:0] _3795;
    wire [31:0] _3796;
    wire [31:0] _3798;
    wire [30:0] _3792;
    wire [31:0] _3793;
    wire [30:0] _3785;
    wire [31:0] _3786;
    wire [31:0] _3788;
    wire [30:0] _3782;
    wire [31:0] _3783;
    wire [30:0] _3775;
    wire [31:0] _3776;
    wire [31:0] _3778;
    wire [30:0] _3772;
    wire [31:0] _3773;
    wire [30:0] _3765;
    wire [31:0] _3766;
    wire [31:0] _3768;
    wire [30:0] _3762;
    wire [31:0] _3763;
    wire [30:0] _3755;
    wire [31:0] _3756;
    wire [31:0] _3758;
    wire [30:0] _3752;
    wire [31:0] _3753;
    wire [7:0] _3746;
    wire [7:0] _3745;
    wire [7:0] _3744;
    wire [7:0] _3743;
    wire [7:0] _3742;
    wire [7:0] _3741;
    wire [7:0] _3740;
    wire [7:0] _3739;
    wire [7:0] _3738;
    wire [7:0] _3737;
    wire [7:0] _3736;
    wire [7:0] _3735;
    wire [7:0] _3734;
    wire [7:0] _3733;
    wire [7:0] _3732;
    wire [7:0] _3731;
    wire [12:0] _3728;
    wire [12:0] _3729;
    wire [3:0] _3730;
    reg [7:0] _3747;
    wire [23:0] _3727;
    wire [31:0] _3748;
    wire _3725;
    wire _3726;
    wire [31:0] _3830;
    wire [31:0] _3720;
    wire [31:0] _3831;
    wire [31:0] _122;
    reg [31:0] _3718;
    wire [31:0] _3749;
    wire _3750;
    wire [31:0] _3759;
    wire _3760;
    wire [31:0] _3769;
    wire _3770;
    wire [31:0] _3779;
    wire _3780;
    wire [31:0] _3789;
    wire _3790;
    wire [31:0] _3799;
    wire _3800;
    wire [31:0] _3809;
    wire _3810;
    wire [31:0] _3819;
    wire _3820;
    wire [31:0] _3829;
    wire [31:0] _6280;
    wire f_sw_match;
    wire _6282;
    wire _6284;
    wire _6273;
    wire _6274;
    wire _6276;
    wire _6278;
    wire f_sw_last;
    wire _6269;
    wire _124;
    wire _6263;
    wire _6264;
    wire _6265;
    wire _6266;
    wire _6271;
    wire _3714;
    wire [1:0] _6255;
    wire [1:0] _6251;
    wire [1:0] _2640;
    wire _6242;
    wire [1:0] _6244;
    wire _6241;
    wire [1:0] _6246;
    wire _6240;
    wire [1:0] _6248;
    wire [1:0] _6249;
    wire [7:0] _2245;
    wire _2247;
    wire _2238;
    wire [15:0] _2233;
    wire _2234;
    wire _2235;
    wire _2232;
    wire _2236;
    wire _2239;
    wire [3:0] _2229;
    wire _2231;
    wire _2240;
    wire _2227;
    wire _2223;
    wire _2224;
    wire _2221;
    wire _2225;
    wire _2228;
    wire _2219;
    wire [15:0] _2214;
    wire _2215;
    wire _2209;
    wire _2216;
    wire _2207;
    wire _2217;
    wire _2220;
    wire [1:0] _2206;
    reg _2241;
    wire _2205;
    wire _2242;
    wire [15:0] _2190;
    wire _2192;
    wire [16:0] _2185;
    wire [15:0] _2181;
    wire [16:0] _2182;
    wire [16:0] _2183;
    reg [16:0] _2186;
    wire _2187;
    wire _2188;
    wire [15:0] _2177;
    wire _2179;
    wire [13:0] _2130;
    wire [16:0] _2170;
    wire [15:0] _2128;
    wire [16:0] _2129;
    wire [16:0] _2171;
    reg [16:0] _2174;
    wire [16:0] _2126;
    wire _2175;
    wire _2176;
    wire _2180;
    wire _2189;
    wire [1:0] _2122;
    reg [15:0] _2123;
    wire _2125;
    wire _2193;
    wire [7:0] _2116;
    wire _2118;
    wire _2119;
    wire _2115;
    wire _2120;
    wire [7:0] _2109;
    wire [7:0] _2107;
    wire [7:0] _2108;
    wire [7:0] _2110;
    wire _2112;
    wire _2113;
    wire _2121;
    wire _2194;
    wire _2204;
    wire _2243;
    wire _2244;
    wire _2248;
    wire f_fire3;
    wire [7:0] _1782;
    wire _1784;
    wire _1770;
    wire _1766;
    wire _1767;
    wire _1764;
    wire _1768;
    wire _1771;
    wire [3:0] _1761;
    wire _1763;
    wire _1772;
    wire _1756;
    wire _1752;
    wire _1753;
    wire _1750;
    wire _1754;
    wire _1757;
    wire _1748;
    wire [15:0] _1743;
    wire _1744;
    wire _1738;
    wire _1745;
    wire _1736;
    wire _1746;
    wire _1749;
    wire [1:0] _1735;
    reg _1773;
    wire _1734;
    wire _1774;
    wire [15:0] _1673;
    wire _1675;
    wire [15:0] _1664;
    wire [16:0] _1665;
    wire [16:0] _1666;
    reg [16:0] _1669;
    wire _1670;
    wire _1671;
    wire [15:0] _1660;
    wire _1662;
    wire [16:0] _1653;
    wire [15:0] _1413;
    wire [16:0] _1414;
    wire [16:0] _1654;
    reg [16:0] _1657;
    wire [16:0] _1374;
    wire _1658;
    wire _1659;
    wire _1663;
    wire _1672;
    wire [1:0] _1361;
    reg [15:0] _1371;
    wire _1373;
    wire _1676;
    wire [7:0] _1355;
    wire _1357;
    wire _1358;
    wire _1341;
    wire _1359;
    wire [7:0] _1334;
    wire [7:0] _1332;
    wire [7:0] _1333;
    wire [7:0] _1335;
    wire _1337;
    wire [127:0] _1315;
    wire _6230;
    wire [127:0] _6231;
    wire [2:0] _6222;
    wire [2:0] _6224;
    wire [2:0] _6218;
    wire _6213;
    wire [2:0] _6215;
    wire [7:0] _2631;
    wire _2633;
    wire _2634;
    wire _2629;
    wire _2630;
    wire f_unexp_now;
    wire _3835;
    wire _3836;
    wire _3838;
    wire _3839;
    wire _3834;
    wire _3832;
    wire _3840;
    wire _125;
    reg _2626;
    wire _2627;
    wire [15:0] _6207;
    wire [15:0] _6203;
    wire [15:0] _6204;
    wire _6200;
    wire _6201;
    wire _6202;
    wire [15:0] _6205;
    wire _6197;
    wire _1304;
    wire _1308;
    wire _1302;
    wire _1309;
    wire _1297;
    wire _4016;
    wire _4017;
    wire _3993;
    wire _4018;
    wire [5:0] _1295;
    wire [5:0] _127;
    wire [7:0] _2101;
    wire _2103;
    wire _2094;
    wire _2090;
    wire _2091;
    wire _2088;
    wire _2092;
    wire _2095;
    wire [3:0] _2085;
    wire _2087;
    wire _2096;
    wire _2083;
    wire _2079;
    wire _2080;
    wire _2077;
    wire _2081;
    wire _2084;
    wire _2075;
    wire [15:0] _2070;
    wire _2071;
    wire _2065;
    wire _2072;
    wire _2063;
    wire _2073;
    wire _2076;
    wire [1:0] _2062;
    reg _2097;
    wire _2061;
    wire _2098;
    wire [15:0] _2046;
    wire _2048;
    wire [15:0] _2037;
    wire [16:0] _2038;
    wire [16:0] _2039;
    reg [16:0] _2042;
    wire _2043;
    wire _2044;
    wire [15:0] _2033;
    wire _2035;
    wire [16:0] _2026;
    wire [15:0] _1984;
    wire [16:0] _1985;
    wire [16:0] _2027;
    reg [16:0] _2030;
    wire [16:0] _1982;
    wire _2031;
    wire _2032;
    wire _2036;
    wire _2045;
    wire [1:0] _1978;
    reg [15:0] _1979;
    wire _1981;
    wire _2049;
    wire [7:0] _1972;
    wire _1974;
    wire _1975;
    wire _1971;
    wire _1976;
    wire [7:0] _1965;
    wire [7:0] _1963;
    wire [7:0] _1964;
    wire [7:0] _1966;
    wire _1968;
    wire _1969;
    wire _1977;
    wire _2050;
    wire _2060;
    wire _2099;
    wire _2100;
    wire _2104;
    wire f_fire2;
    wire [1:0] _2254;
    wire _1816;
    wire [7:0] _1806;
    wire [7:0] _1800;
    wire [7:0] _1794;
    wire [7:0] _1788;
    wire [7:0] _1789;
    wire [7:0] _1795;
    wire [7:0] _1801;
    wire [7:0] f_relevant;
    wire [7:0] _1808;
    wire _1810;
    wire _1811;
    wire f_amb_now;
    wire _1813;
    wire _1817;
    wire [7:0] _1780;
    wire [7:0] _3845;
    wire [7:0] _3846;
    wire _3842;
    wire [7:0] _3844;
    wire _3841;
    wire [7:0] _3847;
    wire [7:0] _3849;
    wire [7:0] _128;
    reg [7:0] _1779;
    wire [7:0] f_multi_eff;
    wire [7:0] _1957;
    wire _1959;
    wire _1950;
    wire _1946;
    wire _1947;
    wire _1944;
    wire _1948;
    wire _1951;
    wire [15:0] _1759;
    wire _3854;
    wire _3853;
    wire _3855;
    wire _3852;
    wire _3856;
    wire _3851;
    wire _3857;
    wire [14:0] _3850;
    wire [15:0] _3858;
    wire [15:0] _129;
    reg [15:0] _1760;
    wire [3:0] _1941;
    wire _1943;
    wire _1952;
    wire _1939;
    wire _1935;
    wire _1936;
    wire _1933;
    wire _1937;
    wire _1940;
    wire _1931;
    wire [15:0] _1926;
    wire _1927;
    wire _1921;
    wire _1928;
    wire _1919;
    wire _1929;
    wire _1932;
    wire [1:0] _1918;
    reg _1953;
    wire [1:0] _131;
    wire [1:0] _3859;
    wire [1:0] _132;
    reg [1:0] _1731;
    wire _1733;
    wire _1917;
    wire _1954;
    wire [15:0] _1902;
    wire _1904;
    wire [15:0] _1893;
    wire [16:0] _1894;
    wire [16:0] _1895;
    reg [16:0] _1898;
    wire _1899;
    wire _1900;
    wire [15:0] _1889;
    wire _1891;
    wire [16:0] _1882;
    wire [15:0] _1840;
    wire [16:0] _1841;
    wire [16:0] _1883;
    reg [16:0] _1886;
    wire [16:0] _1838;
    wire _1887;
    wire _1888;
    wire _1892;
    wire _1901;
    wire [15:0] _3882;
    wire [15:0] _3876;
    wire _3872;
    wire _3873;
    wire _3874;
    wire [15:0] _3877;
    wire _3869;
    wire _3870;
    wire [15:0] _3883;
    wire [15:0] _3885;
    wire [15:0] _133;
    reg [15:0] _1370;
    wire _2161;
    wire [2:0] _2163;
    wire _2158;
    wire [2:0] _2160;
    wire _2164;
    wire [2:0] _2165;
    wire _2153;
    wire [2:0] _2155;
    wire _2150;
    wire [2:0] _2152;
    wire _2156;
    wire [2:0] _2157;
    wire _2166;
    wire [2:0] _2167;
    wire _2143;
    wire [2:0] _2145;
    wire _2140;
    wire [2:0] _2142;
    wire _2146;
    wire [2:0] _2147;
    wire _2135;
    wire [2:0] _2137;
    wire [111:0] _2127;
    wire [7:0] _2131;
    wire _2132;
    wire [2:0] _2134;
    wire _2138;
    wire [2:0] _2139;
    wire _2148;
    wire [2:0] _2149;
    wire _2168;
    wire [2:0] _2169;
    reg [2:0] f_adjage3;
    wire _2017;
    wire [2:0] _2019;
    wire _2014;
    wire [2:0] _2016;
    wire _2020;
    wire [2:0] _2021;
    wire _2009;
    wire [2:0] _2011;
    wire _2006;
    wire [2:0] _2008;
    wire _2012;
    wire [2:0] _2013;
    wire _2022;
    wire [2:0] _2023;
    wire _1999;
    wire [2:0] _2001;
    wire _1996;
    wire [2:0] _1998;
    wire _2002;
    wire [2:0] _2003;
    wire _1991;
    wire [2:0] _1993;
    wire [111:0] _1983;
    wire [7:0] _1987;
    wire _1988;
    wire [2:0] _1990;
    wire _1994;
    wire [2:0] _1995;
    wire _2004;
    wire [2:0] _2005;
    wire _2024;
    wire [2:0] _2025;
    reg [2:0] f_adjage2;
    wire _1873;
    wire [2:0] _1875;
    wire _1870;
    wire [2:0] _1872;
    wire _1876;
    wire [2:0] _1877;
    wire _1865;
    wire [2:0] _1867;
    wire _1862;
    wire [2:0] _1864;
    wire _1868;
    wire [2:0] _1869;
    wire _1878;
    wire [2:0] _1879;
    wire _1855;
    wire [2:0] _1857;
    wire _1852;
    wire [2:0] _1854;
    wire _1858;
    wire [2:0] _1859;
    wire _1847;
    wire [2:0] _1849;
    wire [111:0] _1839;
    wire [7:0] _1843;
    wire _1844;
    wire [2:0] _1846;
    wire _1850;
    wire [2:0] _1851;
    wire _1860;
    wire [2:0] _1861;
    wire _1880;
    wire [2:0] _1881;
    reg [2:0] f_adjage1;
    wire [2:0] _1643;
    wire [2:0] _1640;
    wire _3887;
    wire [2:0] _3889;
    wire _3886;
    wire [2:0] _3890;
    wire [2:0] _134;
    reg [2:0] f_tage0;
    wire _1635;
    wire _1636;
    wire _1630;
    wire _1637;
    wire _1638;
    wire [2:0] _1641;
    wire _1627;
    wire _1628;
    wire _1626;
    wire _1629;
    wire [2:0] _1644;
    wire _1623;
    wire _1624;
    wire [2:0] _1645;
    wire _1621;
    wire [2:0] _1646;
    wire [2:0] _1617;
    wire [2:0] _1614;
    wire _3892;
    wire [2:0] _3894;
    wire _3891;
    wire [2:0] _3895;
    wire [2:0] _135;
    reg [2:0] f_tage1;
    wire _1609;
    wire _1610;
    wire _1604;
    wire _1611;
    wire _1612;
    wire [2:0] _1615;
    wire _1601;
    wire _1602;
    wire _1600;
    wire _1603;
    wire [2:0] _1618;
    wire _1597;
    wire _1598;
    wire [2:0] _1619;
    wire _1595;
    wire [2:0] _1620;
    wire _1647;
    wire [2:0] _1648;
    wire [2:0] _1589;
    wire [2:0] _1586;
    wire _3897;
    wire [2:0] _3899;
    wire _3896;
    wire [2:0] _3900;
    wire [2:0] _136;
    reg [2:0] f_tage2;
    wire _1581;
    wire _1582;
    wire _1576;
    wire _1583;
    wire _1584;
    wire [2:0] _1587;
    wire _1573;
    wire _1574;
    wire _1572;
    wire _1575;
    wire [2:0] _1590;
    wire _1569;
    wire _1570;
    wire [2:0] _1591;
    wire _1567;
    wire [2:0] _1592;
    wire [2:0] _1563;
    wire [2:0] _1560;
    wire _3902;
    wire [2:0] _3904;
    wire _3901;
    wire [2:0] _3905;
    wire [2:0] _137;
    reg [2:0] f_tage3;
    wire _1555;
    wire _1556;
    wire _1550;
    wire _1557;
    wire _1558;
    wire [2:0] _1561;
    wire _1547;
    wire _1548;
    wire _1546;
    wire _1549;
    wire [2:0] _1564;
    wire _1543;
    wire _1544;
    wire [2:0] _1565;
    wire _1541;
    wire [2:0] _1566;
    wire _1593;
    wire [2:0] _1594;
    wire _1649;
    wire [2:0] _1650;
    wire [2:0] _1533;
    wire [2:0] _1530;
    wire _3907;
    wire [2:0] _3909;
    wire _3906;
    wire [2:0] _3910;
    wire [2:0] _138;
    reg [2:0] f_tage4;
    wire _1525;
    wire _1526;
    wire _1520;
    wire _1527;
    wire _1528;
    wire [2:0] _1531;
    wire _1517;
    wire _1518;
    wire _1516;
    wire _1519;
    wire [2:0] _1534;
    wire _1513;
    wire _1514;
    wire [2:0] _1535;
    wire _1511;
    wire [2:0] _1536;
    wire [2:0] _1507;
    wire [2:0] _1504;
    wire _3912;
    wire [2:0] _3914;
    wire _3911;
    wire [2:0] _3915;
    wire [2:0] _139;
    reg [2:0] f_tage5;
    wire _1499;
    wire _1500;
    wire _1494;
    wire _1501;
    wire _1502;
    wire [2:0] _1505;
    wire _1491;
    wire _1492;
    wire _1490;
    wire _1493;
    wire [2:0] _1508;
    wire _1487;
    wire _1488;
    wire [2:0] _1509;
    wire _1485;
    wire [2:0] _1510;
    wire _1537;
    wire [2:0] _1538;
    wire [2:0] _1479;
    wire [2:0] _1476;
    wire _3917;
    wire [2:0] _3919;
    wire _3916;
    wire [2:0] _3920;
    wire [2:0] _140;
    reg [2:0] f_tage6;
    wire _1471;
    wire _1472;
    wire _1466;
    wire _1473;
    wire _1474;
    wire [2:0] _1477;
    wire _1463;
    wire _1464;
    wire _1462;
    wire _1465;
    wire [2:0] _1480;
    wire _1459;
    wire _1460;
    wire [2:0] _1481;
    wire _1457;
    wire [2:0] _1482;
    wire [2:0] _1453;
    wire [2:0] _1450;
    wire _3922;
    wire [2:0] _3924;
    wire _3921;
    wire [2:0] _3925;
    wire [2:0] _141;
    reg [2:0] f_tage7;
    wire _1431;
    wire _1432;
    wire _1426;
    wire _1433;
    wire _1448;
    wire [2:0] _1451;
    wire _1423;
    wire _1424;
    wire _1422;
    wire _1425;
    wire [2:0] _1454;
    wire _1419;
    wire _1420;
    wire [2:0] _1455;
    wire [63:0] _3932;
    wire [63:0] _3931;
    wire [63:0] _3933;
    wire [63:0] _3930;
    wire [127:0] _3934;
    wire _3928;
    wire [127:0] _3929;
    wire [127:0] _3935;
    wire _3926;
    wire [127:0] _3936;
    wire [127:0] _142;
    reg [127:0] _1325;
    wire _1404;
    wire _1405;
    wire [127:0] _1406;
    wire [127:0] _1410;
    wire [1:0] _3937;
    wire _3939;
    wire _3940;
    wire [127:0] _3941;
    wire [127:0] _143;
    reg [127:0] f_shadow1;
    wire _3944;
    wire [127:0] _3945;
    wire [127:0] _3946;
    wire _3942;
    wire [127:0] _3947;
    wire [127:0] _144;
    reg [127:0] _1322;
    wire _1396;
    wire _1397;
    wire [127:0] _1398;
    wire [127:0] _1402;
    wire [1:0] _3948;
    wire _3950;
    wire _3951;
    wire [127:0] _3952;
    wire [127:0] _145;
    reg [127:0] f_shadow2;
    wire _3955;
    wire [127:0] _3956;
    wire [127:0] _3957;
    wire _3953;
    wire [127:0] _3958;
    wire [127:0] _146;
    reg [127:0] _1319;
    wire _1388;
    wire _1389;
    wire [127:0] _1390;
    wire [127:0] _1394;
    wire [1:0] _3959;
    wire _3961;
    wire _3962;
    wire [127:0] _3963;
    wire [127:0] _147;
    reg [127:0] f_shadow3;
    wire [127:0] _1385;
    wire _1379;
    wire _1380;
    wire [127:0] _1381;
    wire [127:0] _1386;
    wire [511:0] _1411;
    wire [111:0] _1412;
    wire [7:0] _1416;
    wire _1417;
    wire [2:0] _1456;
    wire _1483;
    wire [2:0] _1484;
    wire _1539;
    wire [2:0] _1540;
    wire _1651;
    wire [2:0] _1652;
    reg [2:0] f_adjage0;
    reg [2:0] _3879;
    wire [2:0] _3881;
    wire [15:0] _6153;
    wire [15:0] _6150;
    wire _6146;
    wire _6147;
    wire [8:0] _1445;
    wire _1446;
    wire [5:0] _1443;
    wire [5:0] _1442;
    wire _1444;
    wire [8:0] _1437;
    wire [8:0] _3964;
    wire [8:0] _3965;
    wire [8:0] _3967;
    wire [8:0] _148;
    reg [8:0] _1438;
    wire [2:0] _1439;
    wire _1441;
    wire [1:0] _1435;
    reg f_tick;
    wire _6148;
    wire [15:0] _6151;
    wire [2:0] _4021;
    wire [2:0] _4022;
    wire [2:0] _4024;
    wire [2:0] _4025;
    wire [2:0] _149;
    reg [2:0] f_pf_got;
    wire [1:0] _6138;
    wire _6140;
    wire _6127;
    wire _5189;
    wire _5190;
    wire _5184;
    wire _5178;
    wire _5179;
    wire _5155;
    wire _5156;
    wire _6123;
    wire _6121;
    wire _4143;
    wire _4138;
    wire _6103;
    wire _6104;
    wire _6105;
    wire [1:0] _6108;
    wire _6096;
    wire _6097;
    wire _6098;
    wire _6099;
    wire [1:0] _6101;
    wire [2:0] _6082;
    wire [2:0] _6079;
    wire _6075;
    wire _6073;
    wire _6074;
    wire _6076;
    wire [2:0] _6080;
    wire _6071;
    wire [2:0] _6083;
    wire _6084;
    wire [2:0] _6065;
    wire _6061;
    wire _6059;
    wire _6060;
    wire _6062;
    wire [2:0] _6066;
    wire _6057;
    wire [2:0] _6068;
    wire _6069;
    wire _6085;
    wire _6086;
    wire _6087;
    wire [5:0] _6052;
    wire _6053;
    wire _6051;
    wire _6054;
    wire [15:0] _6046;
    wire _6047;
    wire _6044;
    wire _6048;
    wire _6042;
    wire _6043;
    wire _6049;
    wire _6055;
    wire _6088;
    wire [1:0] _6090;
    wire [1:0] _6092;
    wire [1:0] _6038;
    wire _6032;
    wire [1:0] _6034;
    wire [1:0] _6036;
    wire [1:0] _6039;
    wire [1:0] _6041;
    wire _674;
    wire _671;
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
    wire [17:0] _622;
    wire [18:0] _618;
    wire [18:0] _616;
    reg [18:0] _619;
    wire _620;
    wire _621;
    wire [18:0] _623;
    wire [17:0] _614;
    wire _612;
    wire _613;
    wire [18:0] _615;
    wire _624;
    wire [17:0] _609;
    wire _604;
    wire _603;
    wire _605;
    wire [16:0] _599;
    wire _592;
    wire [1:0] _593;
    wire [3:0] _594;
    wire [7:0] _595;
    wire [15:0] _596;
    wire [16:0] _597;
    wire [16:0] _590;
    wire [16:0] _598;
    wire _582;
    wire _6028;
    wire _6025;
    wire _6026;
    wire _6027;
    wire _648;
    wire _649;
    wire [15:0] _589;
    wire [15:0] _6011;
    wire [15:0] _6012;
    wire [15:0] _6013;
    wire [15:0] _6015;
    wire [15:0] _6017;
    wire _4057;
    wire [16:0] _4049;
    reg [16:0] _4052;
    wire [16:0] _4044;
    wire [16:0] _4043;
    wire [16:0] _4045;
    reg [16:0] _4048;
    wire [7:0] _151;
    wire [8:0] _4061;
    wire [7:0] _4063;
    wire [7:0] _4064;
    wire [7:0] _4065;
    wire [7:0] _4067;
    wire [7:0] _152;
    reg [7:0] _4034;
    wire [8:0] _4060;
    wire [8:0] _4062;
    wire _4068;
    wire _4069;
    wire _4070;
    wire _4072;
    wire _153;
    reg g_extra;
    wire [16:0] _4053;
    wire [16:0] _4039;
    wire _4054;
    wire _4037;
    wire _4036;
    wire _4038;
    wire _4055;
    wire _4058;
    wire _4035;
    wire _4059;
    wire [15:0] _6019;
    wire _4030;
    wire _6008;
    wire _6001;
    wire _2378;
    wire _2371;
    wire [2:0] _155;
    wire [2:0] _5990;
    wire [2:0] _5991;
    wire [2:0] _5986;
    wire _5982;
    wire _5980;
    wire _5981;
    wire _5983;
    wire [2:0] _5987;
    wire _5978;
    wire [2:0] _5992;
    wire [2:0] _5993;
    wire [2:0] _5972;
    wire [2:0] _5973;
    wire [2:0] _5968;
    wire _5964;
    wire _5962;
    wire _5963;
    wire _5965;
    wire [2:0] _5969;
    wire _5960;
    wire [2:0] _5974;
    wire [7:0] _4091;
    wire [7:0] _4092;
    wire [7:0] _156;
    reg [7:0] g_lim;
    wire [15:0] _1050;
    wire [15:0] _158;
    wire [3:0] _4083;
    wire [3:0] _160;
    wire _4084;
    wire [3:0] _4085;
    wire [7:0] _4087;
    wire [7:0] _4078;
    wire [7:0] _4088;
    wire [15:0] _4089;
    wire _4090;
    wire _4113;
    wire [5:0] _4099;
    wire _4100;
    wire [9:0] _4095;
    wire _4097;
    wire _4093;
    wire _162;
    wire _4094;
    wire _4098;
    wire _4101;
    wire _4103;
    wire _4104;
    wire _4105;
    wire _4106;
    wire _4107;
    wire _4109;
    wire _4111;
    wire _163;
    reg g_len_cap;
    wire _4114;
    wire _4116;
    wire _164;
    reg g_len_known;
    wire [15:0] _1051;
    wire [15:0] _5952;
    wire [15:0] _5953;
    wire [15:0] _5954;
    wire _5927;
    wire _4945;
    wire _4944;
    wire _4943;
    wire _4942;
    wire _4941;
    wire _4940;
    wire _4939;
    wire _4935;
    wire _4934;
    wire _4933;
    wire _4932;
    wire _4931;
    wire _4930;
    wire _4929;
    wire _4150;
    wire _4152;
    wire _4154;
    wire _165;
    reg _4142;
    wire [7:0] _4158;
    wire [7:0] _166;
    reg [7:0] _4157;
    wire [7:0] _167;
    wire _4922;
    wire _4923;
    wire [7:0] _4924;
    wire _168;
    wire _2376;
    wire [5:0] _5828;
    wire [5:0] _5826;
    wire [5:0] _5829;
    wire [5:0] _1122;
    wire _1123;
    wire _4183;
    wire _4180;
    wire _170;
    wire _4181;
    wire _5822;
    wire _1233;
    wire _1234;
    wire _1227;
    wire [2:0] _1221;
    wire _1216;
    wire g_tx_bit;
    wire _1217;
    wire _1218;
    wire _1219;
    wire [2:0] _1222;
    wire _1224;
    wire _1225;
    wire _1190;
    wire _1226;
    wire _1228;
    reg _1231;
    wire _1183;
    wire [5:0] _1174;
    wire _1175;
    wire _1176;
    wire [9:0] _1170;
    wire _1172;
    wire _1173;
    wire _1177;
    wire _5810;
    wire _5811;
    wire _5812;
    wire [1:0] _5815;
    wire _5803;
    wire _5804;
    wire _5805;
    wire _5806;
    wire [1:0] _5808;
    wire [2:0] _5789;
    wire [2:0] _5786;
    wire _5782;
    wire _5780;
    wire _5781;
    wire _5783;
    wire [2:0] _5787;
    wire _5778;
    wire [2:0] _5790;
    wire _5791;
    wire [2:0] _5772;
    wire _5768;
    wire _5766;
    wire _5767;
    wire _5769;
    wire [2:0] _5773;
    wire _5764;
    wire [2:0] _5775;
    wire _5776;
    wire _5792;
    wire _5793;
    wire _5794;
    wire _5760;
    wire _5758;
    wire _5761;
    wire [15:0] _5753;
    wire _5754;
    wire _5751;
    wire _5755;
    wire _5749;
    wire _5750;
    wire _5756;
    wire _5762;
    wire _5795;
    wire [1:0] _5797;
    wire [1:0] _5799;
    wire [1:0] _5745;
    wire _5739;
    wire [1:0] _5741;
    wire [1:0] _5743;
    wire [1:0] _5746;
    wire _4405;
    wire _4406;
    wire _171;
    reg _4161;
    wire _4418;
    wire _4416;
    wire _4417;
    reg _4419;
    wire _4420;
    wire _4421;
    wire _4413;
    wire _4410;
    wire _4407;
    wire _4408;
    wire _4411;
    wire _4412;
    wire _4414;
    wire _4422;
    wire _4424;
    wire _4426;
    wire _4428;
    wire _4430;
    wire _172;
    reg f_lane1_out;
    wire _965;
    wire _966;
    wire _929;
    wire _926;
    wire [13:0] _917;
    wire [15:0] _918;
    wire [14:0] _914;
    wire [15:0] _915;
    wire [15:0] _919;
    wire [14:0] _911;
    wire [15:0] _912;
    wire _909;
    wire [15:0] _920;
    reg [15:0] _923;
    wire _924;
    wire _908;
    wire _925;
    wire _900;
    wire [17:0] _877;
    wire [18:0] _871;
    reg [18:0] _874;
    wire _875;
    wire _876;
    wire [18:0] _878;
    wire [17:0] _869;
    wire _867;
    wire _868;
    wire [18:0] _870;
    wire _879;
    wire [17:0] _864;
    wire _859;
    wire _858;
    wire _860;
    wire [16:0] _854;
    wire _847;
    wire [1:0] _848;
    wire [3:0] _849;
    wire [7:0] _850;
    wire [15:0] _851;
    wire [16:0] _852;
    wire [16:0] _845;
    wire [16:0] _853;
    wire _838;
    wire _5735;
    wire _5732;
    wire _5733;
    wire _5734;
    wire _903;
    wire _904;
    wire [15:0] _844;
    wire [15:0] _5718;
    wire [15:0] _5719;
    wire [15:0] _5720;
    wire [15:0] _5722;
    wire [15:0] _5724;
    wire _4462;
    wire [16:0] _4454;
    reg [16:0] _4457;
    wire [16:0] _4448;
    wire [16:0] _4450;
    reg [16:0] _4453;
    wire [7:0] _174;
    wire [8:0] _4466;
    wire [7:0] _4468;
    wire [7:0] _4469;
    wire [7:0] _4470;
    wire [7:0] _4472;
    wire [7:0] _175;
    reg [7:0] _4439;
    wire [8:0] _4465;
    wire [8:0] _4467;
    wire _4473;
    wire _4474;
    wire _4475;
    wire _4477;
    wire _176;
    reg g_extra_0;
    wire [16:0] _4458;
    wire [16:0] _4444;
    wire _4459;
    wire _4442;
    wire _4441;
    wire _4443;
    wire _4460;
    wire _4463;
    wire _4440;
    wire _4464;
    wire [15:0] _5726;
    wire _4435;
    wire _5715;
    wire _5708;
    wire _2394;
    wire _2387;
    wire [2:0] _178;
    wire [2:0] _5697;
    wire [2:0] _5698;
    wire [2:0] _5693;
    wire _5689;
    wire _5687;
    wire _5688;
    wire _5690;
    wire [2:0] _5694;
    wire _5685;
    wire [2:0] _5699;
    wire [2:0] _5700;
    wire [2:0] _5679;
    wire [2:0] _5680;
    wire [2:0] _5675;
    wire _5671;
    wire _5669;
    wire _5670;
    wire _5672;
    wire [2:0] _5676;
    wire _5667;
    wire [2:0] _5681;
    wire [7:0] _4496;
    wire [7:0] _4497;
    wire [7:0] _179;
    reg [7:0] g_lim_0;
    wire [15:0] _1166;
    wire [15:0] _181;
    wire [3:0] _4488;
    wire [3:0] _183;
    wire _4489;
    wire [3:0] _4490;
    wire [7:0] _4492;
    wire [5:0] _185;
    wire [7:0] _4483;
    wire [7:0] _4493;
    wire [15:0] _4494;
    wire _4495;
    wire _4518;
    wire [5:0] _4504;
    wire _4505;
    wire [9:0] _4500;
    wire _4502;
    wire _4498;
    wire _187;
    wire _4499;
    wire _4503;
    wire _4506;
    wire _4508;
    wire _4509;
    wire _4510;
    wire _4511;
    wire _4512;
    wire _4514;
    wire _4516;
    wire _188;
    reg g_len_cap_0;
    wire _4519;
    wire _4521;
    wire _189;
    reg g_len_known_0;
    wire [15:0] _1167;
    wire [15:0] _5659;
    wire [15:0] _5660;
    wire [15:0] _5661;
    wire _5634;
    wire _4401;
    wire _4400;
    wire _4399;
    wire _4398;
    wire _4397;
    wire _4396;
    wire _4395;
    wire _4391;
    wire _4390;
    wire _4389;
    wire _4388;
    wire _4387;
    wire _4386;
    wire _4385;
    wire [7:0] _497;
    wire [7:0] _496;
    wire [7:0] _495;
    wire [7:0] _494;
    wire [7:0] _493;
    wire [7:0] _492;
    wire [7:0] _491;
    wire [7:0] _490;
    wire [7:0] _489;
    wire [7:0] _488;
    wire [7:0] _487;
    wire [7:0] _486;
    wire [7:0] _485;
    wire [7:0] _484;
    wire [7:0] _483;
    wire _5317;
    wire _5325;
    wire _5316;
    wire _5326;
    wire _5327;
    wire _5311;
    wire [127:0] _191;
    wire [7:0] _5307;
    wire [3:0] _5304;
    wire _5306;
    wire [7:0] _5308;
    wire [7:0] _5302;
    wire [3:0] _5299;
    wire _5301;
    wire [7:0] _5303;
    wire [7:0] _5297;
    wire [3:0] _5295;
    wire [3:0] _5294;
    wire _5296;
    wire [7:0] _5298;
    wire [7:0] _5292;
    wire [3:0] _5290;
    wire [3:0] _5289;
    wire _5291;
    wire [7:0] _5293;
    wire [7:0] _5287;
    wire [3:0] _5285;
    wire [3:0] _5284;
    wire _5286;
    wire [7:0] _5288;
    wire [7:0] _5282;
    wire [3:0] _5280;
    wire [3:0] _5279;
    wire _5281;
    wire [7:0] _5283;
    wire [7:0] _5277;
    wire [3:0] _5275;
    wire [3:0] _5274;
    wire _5276;
    wire [7:0] _5278;
    wire [7:0] _5272;
    wire [3:0] _5270;
    wire [3:0] _5269;
    wire _5271;
    wire [7:0] _5273;
    wire [7:0] _5267;
    wire [3:0] _5264;
    wire _5266;
    wire [7:0] _5268;
    wire [7:0] _5262;
    wire [3:0] _5260;
    wire [3:0] _5259;
    wire _5261;
    wire [7:0] _5263;
    wire [7:0] _5257;
    wire [3:0] _5255;
    wire [3:0] _5254;
    wire _5256;
    wire [7:0] _5258;
    wire [7:0] _5252;
    wire [3:0] _5250;
    wire [3:0] _5249;
    wire _5251;
    wire [7:0] _5253;
    wire [7:0] _5247;
    wire [3:0] _5245;
    wire [3:0] _5244;
    wire _5246;
    wire [7:0] _5248;
    wire [7:0] _5242;
    wire [3:0] _5240;
    wire [3:0] _5239;
    wire _5241;
    wire [7:0] _5243;
    wire [7:0] _5237;
    wire [3:0] _5235;
    wire [3:0] _5234;
    wire _5236;
    wire [7:0] _5238;
    wire [7:0] _193;
    wire [7:0] _4529;
    wire [7:0] _194;
    reg [7:0] _4528;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _4533;
    wire [7:0] _196;
    reg [7:0] f_pkt_wd1;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _4540;
    wire [7:0] _198;
    reg [7:0] f_pkt_wd0;
    reg [7:0] _5232;
    wire [7:0] _5231;
    wire [3:0] _5229;
    wire [3:0] _5228;
    wire _5230;
    wire [7:0] _5233;
    wire [127:0] _5309;
    wire [127:0] _5310;
    reg [127:0] _5312[0:255];
    wire [1:0] _5222;
    wire [1:0] _5221;
    wire [1:0] _5223;
    wire [2:0] f_beat;
    wire [1:0] _5225;
    wire [7:0] _5226;
    wire [12:0] _4544;
    wire [12:0] _4542;
    wire [12:0] _4545;
    wire [12:0] _199;
    reg [12:0] f_sw_cnt;
    wire [7:0] _5219;
    wire [7:0] _201;
    wire [1:0] _5215;
    wire [5:0] _4012;
    wire [5:0] _4011;
    wire [5:0] _4013;
    wire _4009;
    wire _4008;
    wire _4010;
    wire [5:0] _4014;
    wire [5:0] _4005;
    wire [5:0] _4004;
    wire [5:0] _4006;
    wire _4002;
    wire _4001;
    wire _4003;
    wire [5:0] _4007;
    wire _2198;
    wire _2197;
    wire _2199;
    wire _2200;
    wire _2201;
    wire [3:0] _2195;
    reg _2202;
    wire _2203;
    wire [5:0] _3987;
    wire _3988;
    wire _3989;
    wire f_valid3;
    wire _3990;
    wire _3999;
    wire _2054;
    wire _2053;
    wire _2055;
    wire _2056;
    wire _2057;
    wire [3:0] _2051;
    reg _2058;
    wire _2059;
    wire [5:0] _3982;
    wire _3983;
    wire _3984;
    wire f_valid2;
    wire _3985;
    wire _3997;
    wire _1910;
    wire _1909;
    wire _1911;
    wire _1912;
    wire _1913;
    wire [3:0] _1907;
    reg _1914;
    wire _1915;
    wire [5:0] _3977;
    wire _3978;
    wire _3979;
    wire _3980;
    wire _3995;
    wire _4549;
    wire _4547;
    wire _4550;
    wire _4552;
    wire _4554;
    wire _202;
    reg _1025;
    wire [7:0] _4844;
    wire _4845;
    wire [7:0] _4810;
    wire [7:0] _4811;
    wire [15:0] _4812;
    wire [15:0] _4806;
    wire [14:0] _4804;
    wire [15:0] _4805;
    wire [15:0] _4807;
    wire [14:0] _4801;
    wire [15:0] _4802;
    wire [14:0] _4794;
    wire [15:0] _4795;
    wire [15:0] _4797;
    wire [14:0] _4791;
    wire [15:0] _4792;
    wire [14:0] _4784;
    wire [15:0] _4785;
    wire [15:0] _4787;
    wire [14:0] _4781;
    wire [15:0] _4782;
    wire [14:0] _4774;
    wire [15:0] _4775;
    wire [15:0] _4777;
    wire [14:0] _4771;
    wire [15:0] _4772;
    wire [14:0] _4764;
    wire [15:0] _4765;
    wire [15:0] _4767;
    wire [14:0] _4761;
    wire [15:0] _4762;
    wire [14:0] _4754;
    wire [15:0] _4755;
    wire [15:0] _4757;
    wire [14:0] _4751;
    wire [15:0] _4752;
    wire [14:0] _4744;
    wire [15:0] _4745;
    wire [15:0] _4747;
    wire [14:0] _4741;
    wire [15:0] _4742;
    wire [14:0] _4734;
    wire [15:0] _4735;
    wire [15:0] _4737;
    wire [14:0] _4731;
    wire [15:0] _4732;
    wire [15:0] _4727;
    wire [15:0] _4728;
    wire _4729;
    wire [15:0] _4738;
    wire _4739;
    wire [15:0] _4748;
    wire _4749;
    wire [15:0] _4758;
    wire _4759;
    wire [15:0] _4768;
    wire _4769;
    wire [15:0] _4778;
    wire _4779;
    wire [15:0] _4788;
    wire _4789;
    wire [15:0] _4798;
    wire _4799;
    wire [15:0] _4808;
    wire [7:0] _4722;
    wire [6:0] _4719;
    wire [7:0] _4721;
    wire [7:0] _4723;
    wire [6:0] _4716;
    wire [7:0] _4718;
    wire [6:0] _4709;
    wire [7:0] _4711;
    wire [7:0] _4713;
    wire [6:0] _4706;
    wire [7:0] _4708;
    wire [6:0] _4699;
    wire [7:0] _4701;
    wire [7:0] _4703;
    wire [6:0] _4696;
    wire [7:0] _4698;
    wire [6:0] _4689;
    wire [7:0] _4691;
    wire [7:0] _4693;
    wire [6:0] _4686;
    wire [7:0] _4688;
    wire [6:0] _4679;
    wire [7:0] _4681;
    wire [7:0] _4683;
    wire [6:0] _4676;
    wire [7:0] _4678;
    wire [6:0] _4669;
    wire [7:0] _4671;
    wire [7:0] _4673;
    wire [6:0] _4666;
    wire [7:0] _4668;
    wire [6:0] _4659;
    wire [7:0] _4661;
    wire [7:0] _4663;
    wire [6:0] _4656;
    wire [7:0] _4658;
    wire [6:0] _4649;
    wire [7:0] _4651;
    wire [7:0] _4653;
    wire [6:0] _4646;
    wire [7:0] _4648;
    reg [7:0] _4642;
    wire _4576;
    wire [7:0] _4643;
    wire [7:0] _4575;
    wire [7:0] _4644;
    wire _4645;
    wire [7:0] _4654;
    wire _4655;
    wire [7:0] _4664;
    wire _4665;
    wire [7:0] _4674;
    wire _4675;
    wire [7:0] _4684;
    wire _4685;
    wire [7:0] _4694;
    wire _4695;
    wire [7:0] _4704;
    wire _4705;
    wire [7:0] _4714;
    wire _4715;
    wire [7:0] _4724;
    wire [15:0] _4725;
    wire _4569;
    wire [15:0] _4572;
    wire _4816;
    wire [15:0] _4818;
    wire [15:0] _4814;
    wire [15:0] _4819;
    wire [15:0] _203;
    reg [15:0] _462;
    wire _4835;
    wire _4831;
    wire _4829;
    wire _4830;
    wire _4832;
    wire _4827;
    wire _4833;
    wire _4837;
    wire _4839;
    wire _204;
    reg _4567;
    wire [15:0] _4573;
    reg [15:0] _4813;
    wire _4843;
    wire _4841;
    wire _4846;
    wire _4560;
    reg _4563;
    wire _4559;
    wire _4564;
    wire _4847;
    wire [1:0] _4555;
    wire _4557;
    wire _4558;
    wire _4849;
    wire _205;
    reg _1724;
    wire [15:0] _4852;
    wire [15:0] _4853;
    wire [15:0] _4854;
    wire [15:0] _4856;
    wire [15:0] _206;
    reg [15:0] g_sr;
    wire [14:0] _4850;
    wire [15:0] _4851;
    wire [15:0] _4858;
    wire [15:0] _4859;
    wire _4861;
    wire _4857;
    wire _4862;
    wire _4864;
    wire _4865;
    wire _4866;
    wire _4867;
    wire _4869;
    wire _4871;
    wire _207;
    reg _1022;
    wire [2:0] _209;
    wire [1:0] _1718;
    wire _1720;
    wire _1721;
    wire _1725;
    wire [15:0] _211;
    wire [15:0] _213;
    wire [15:0] _4904;
    wire [15:0] _4905;
    wire [15:0] _4906;
    wire _4908;
    wire _4879;
    wire _4880;
    wire _4882;
    wire _4883;
    wire _4884;
    wire _4885;
    wire _4887;
    wire _214;
    reg g_crc_bad;
    wire _4881;
    wire _4898;
    wire _4897;
    wire _4899;
    wire _4900;
    wire _4901;
    wire _4902;
    wire _4903;
    wire _4891;
    wire _4889;
    wire _4888;
    wire _4890;
    wire _4892;
    wire _215;
    reg g_resid_chk;
    wire _4909;
    wire _4911;
    wire _4913;
    wire _216;
    reg _1019;
    wire _4978;
    wire _4949;
    wire _4950;
    wire _217;
    reg _4916;
    wire _4962;
    wire _4960;
    wire _4961;
    reg _4963;
    wire _4964;
    wire _4965;
    wire _4957;
    wire _4954;
    wire _4951;
    wire _4952;
    wire _4955;
    wire _4956;
    wire _4958;
    wire _4966;
    wire _4968;
    wire _4970;
    wire _4972;
    wire _4974;
    wire _218;
    reg f_lane0_out;
    wire _710;
    wire _711;
    wire _704;
    wire _705;
    wire _701;
    wire _220;
    wire _698;
    wire _699;
    wire _700;
    wire _702;
    wire _706;
    wire _707;
    wire _712;
    wire _4976;
    wire _4979;
    wire _4981;
    wire _4983;
    wire _221;
    reg _1035;
    wire [15:0] _4986;
    wire [15:0] _4987;
    wire [15:0] _4988;
    wire [15:0] _4990;
    wire [15:0] _222;
    reg [15:0] g_sr_0;
    wire [14:0] _4984;
    wire [15:0] _4985;
    wire [15:0] _4992;
    wire [15:0] _4993;
    wire _4995;
    wire _4991;
    wire _4996;
    wire _4998;
    wire _4999;
    wire _5000;
    wire _5001;
    wire _5003;
    wire _5005;
    wire _223;
    reg _1032;
    wire [15:0] _225;
    wire [15:0] _227;
    wire [15:0] _5038;
    wire [15:0] _5039;
    wire [15:0] _5040;
    wire _5042;
    wire _5013;
    wire _5014;
    wire _5016;
    wire _5017;
    wire _5018;
    wire _5019;
    wire _5021;
    wire _228;
    reg g_crc_bad_0;
    wire _5015;
    wire _5032;
    wire _5031;
    wire _5033;
    wire _5034;
    wire _5035;
    wire _5036;
    wire _5037;
    wire _5025;
    wire _5023;
    wire _5022;
    wire _5024;
    wire _5026;
    wire _229;
    reg g_resid_chk_0;
    wire _5043;
    wire _5045;
    wire _5047;
    wire _230;
    reg _1029;
    wire [7:0] _232;
    wire [6:0] _1716;
    wire [6:0] _1715;
    wire _1717;
    wire _1713;
    wire _1711;
    wire _1709;
    wire _1707;
    wire _1705;
    wire _1703;
    wire _1701;
    wire _1700;
    wire _1702;
    wire _1704;
    wire _1706;
    wire _1708;
    wire _1710;
    wire _1712;
    wire f_flag6;
    wire [5:0] _5085;
    wire [5:0] _5083;
    wire [5:0] _5086;
    wire [5:0] _5079;
    wire [5:0] _5080;
    wire _5075;
    wire _5069;
    wire _5070;
    wire _5058;
    wire _5057;
    wire _5059;
    wire _5052;
    wire _5053;
    wire _5060;
    wire _5049;
    wire _5048;
    wire _5050;
    wire _5051;
    wire _5062;
    wire _233;
    reg _5056;
    wire _5071;
    wire _5068;
    wire _5072;
    wire _5065;
    wire _5066;
    wire _4822;
    wire _4820;
    wire _4821;
    wire _4823;
    reg _4826;
    wire _5063;
    wire _5064;
    wire _5067;
    wire _5073;
    wire _234;
    wire _5076;
    wire _5074;
    wire _5077;
    wire [5:0] _5088;
    reg [5:0] _5091;
    wire [5:0] f_rx_rc;
    wire _3328;
    wire _3345;
    wire _237;
    wire _3346;
    wire _3331;
    wire _3329;
    wire _5098;
    wire _5094;
    wire _5092;
    wire _5093;
    wire _5095;
    wire _5099;
    wire f_rx_push;
    wire _3330;
    wire _3332;
    wire _5081;
    wire [5:0] _5087;
    wire [5:0] _5100;
    reg [5:0] _5103;
    wire [5:0] f_rx_used;
    wire _1121;
    wire _1697;
    wire [6:0] _5123;
    wire [7:0] _5124;
    wire [3:0] _5119;
    wire [7:0] _5120;
    wire [5:0] _5116;
    wire [7:0] _5117;
    wire [6:0] _5113;
    wire [7:0] _5114;
    wire [1:0] _3608;
    wire _3606;
    wire [1:0] _3609;
    reg [7:0] _5122;
    wire [7:0] _5125;
    wire _5111;
    wire _5110;
    wire _5109;
    wire _5108;
    wire _5107;
    wire _5106;
    wire _5105;
    wire _5104;
    wire [7:0] _5112;
    wire [7:0] _4639;
    reg [7:0] _5126;
    wire [7:0] _5127;
    wire [7:0] _240;
    reg [7:0] f_tx_sr;
    wire _1693;
    wire [7:0] _242;
    wire [7:0] _5140;
    wire [7:0] _244;
    wire _246;
    wire [7:0] _5141;
    wire [7:0] _5138;
    wire [1:0] _5134;
    wire [1:0] _5133;
    wire [1:0] _5135;
    wire [1:0] _5131;
    wire [1:0] _5130;
    wire [1:0] _5129;
    wire [1:0] _5128;
    reg [1:0] _5132;
    wire [1:0] _5136;
    reg [7:0] _5142;
    wire [7:0] _5143;
    wire [7:0] _247;
    reg [7:0] _465;
    wire _1689;
    wire f_tx_head_mark;
    wire _5150;
    wire _5152;
    wire _5147;
    wire _5145;
    wire _5148;
    wire _5149;
    wire _5153;
    wire _248;
    reg f_tx_last;
    wire _1681;
    wire _1680;
    wire _1682;
    wire _1686;
    wire _1687;
    wire [3:0] _1678;
    reg _1726;
    wire _1727;
    wire _3994;
    wire _3996;
    wire _3998;
    wire _4000;
    wire [5:0] _4015;
    wire [5:0] _5154;
    wire [5:0] _249;
    reg [5:0] f_pf_loc;
    wire [7:0] _5216;
    wire [7:0] _5214;
    wire [7:0] _5217;
    wire [7:0] _5218;
    wire [7:0] _5220;
    wire [7:0] _5227;
    wire [127:0] _5313;
    reg [127:0] _5328;
    wire [127:0] _250;
    wire [7:0] _482;
    reg [11:0] _5212;
    wire [11:0] _5209;
    wire [11:0] _5329;
    wire [11:0] _5330;
    wire [11:0] _251;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _5210;
    wire [11:0] _5203;
    wire [11:0] _5331;
    wire [11:0] _5332;
    wire [11:0] _252;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _5204;
    wire _4524;
    wire [11:0] _254;
    wire [12:0] _2455;
    wire _2458;
    wire _2459;
    wire _5336;
    wire _5337;
    wire _255;
    reg _475;
    wire _5343;
    wire _5344;
    wire _257;
    wire _5338;
    wire _258;
    reg _5335;
    wire _5340;
    wire _5321;
    wire _5322;
    wire _5318;
    wire _5319;
    wire _5320;
    wire _5323;
    wire f_pkt_gh;
    wire _5341;
    wire _5345;
    wire _5347;
    wire _5349;
    wire _5351;
    wire _259;
    reg _5183;
    wire _5352;
    wire _260;
    wire _2460;
    wire _2461;
    wire _4522;
    wire _262;
    wire _4523;
    wire _4525;
    wire [11:0] _5353;
    wire [11:0] _263;
    reg [11:0] _5199;
    wire [11:0] _5205;
    wire [11:0] _5211;
    wire [11:0] _5213;
    wire [3:0] _5354;
    wire [3:0] _264;
    reg [3:0] _481;
    reg [7:0] _498;
    wire _5176;
    wire _5177;
    wire _2553;
    wire _2554;
    wire [12:0] _2548;
    wire [11:0] _266;
    wire [12:0] _2547;
    wire [12:0] f_pkt_addr1;
    wire _2550;
    wire _2551;
    wire [11:0] _268;
    wire [11:0] _5367;
    wire [11:0] _5368;
    wire [11:0] _5365;
    wire _5363;
    wire [11:0] _5366;
    wire _2542;
    wire f_pkt_wr1;
    wire _5356;
    wire _5358;
    wire _5360;
    wire _269;
    reg f_pkt_wv1;
    wire _2518;
    wire _2544;
    wire _2513;
    wire f_pkt_push1;
    wire _2545;
    wire f_pkt_acc1;
    wire [11:0] _5369;
    wire [11:0] _5371;
    wire [11:0] _270;
    reg [11:0] _468;
    wire _2546;
    wire _2552;
    wire _2555;
    wire _5173;
    wire _5168;
    wire _2415;
    wire _5379;
    wire _5381;
    wire _271;
    reg _5162;
    wire _5158;
    wire _5159;
    wire _5163;
    wire _5164;
    wire _5169;
    wire _5174;
    wire f_pkt_tx_req1;
    wire _5195;
    wire _5405;
    wire [6:0] _457;
    wire _5385;
    wire [6:0] _273;
    wire _5383;
    wire _5386;
    wire [6:0] _5388;
    wire [6:0] _5389;
    wire [6:0] _274;
    reg [6:0] _459;
    wire [12:0] _2457;
    wire _2577;
    wire _2578;
    wire [12:0] _2572;
    wire [11:0] _276;
    wire [12:0] _2571;
    wire [12:0] f_pkt_addr0;
    wire _2574;
    wire _2575;
    wire [11:0] _278;
    wire [11:0] _5395;
    wire [11:0] _5392;
    wire _5390;
    wire [11:0] _5393;
    wire [11:0] _5396;
    wire [11:0] _5398;
    wire [11:0] _279;
    reg [11:0] _471;
    wire _2570;
    wire _2576;
    wire _2579;
    wire [1:0] _5401;
    wire [1:0] _5403;
    wire [1:0] _280;
    reg [1:0] _2540;
    wire _2566;
    wire _2536;
    wire f_rmw_go;
    wire f_pkt_wr0;
    wire _2564;
    wire _2568;
    wire _2559;
    wire f_pkt_push0;
    wire _2569;
    wire f_pkt_acc0;
    wire _5407;
    wire _5409;
    wire _281;
    reg f_pkt_wv0;
    wire _4146;
    wire _4147;
    wire _5192;
    wire _5193;
    wire _5194;
    wire f_pkt_g1;
    wire _5410;
    wire _5412;
    wire _5414;
    wire _282;
    reg _5172;
    wire [7:0] _5418;
    wire [7:0] _283;
    reg [7:0] _5417;
    wire [7:0] _284;
    wire _4375;
    wire _4376;
    reg [8:0] _4377;
    wire _4369;
    wire _4370;
    reg [8:0] _4371;
    wire _4363;
    wire _4364;
    reg [8:0] _4365;
    wire _4357;
    wire _4358;
    reg [8:0] _4359;
    wire _4351;
    wire _4352;
    reg [8:0] _4353;
    wire _4345;
    wire _4346;
    reg [8:0] _4347;
    wire _4339;
    wire _4340;
    reg [8:0] _4341;
    wire _4333;
    wire _4334;
    reg [8:0] _4335;
    wire _4327;
    wire _4328;
    reg [8:0] _4329;
    wire _4321;
    wire _4322;
    reg [8:0] _4323;
    wire _4315;
    wire _4316;
    reg [8:0] _4317;
    wire _4309;
    wire _4310;
    reg [8:0] _4311;
    wire _4303;
    wire _4304;
    reg [8:0] _4305;
    wire _4297;
    wire _4298;
    reg [8:0] _4299;
    wire _4291;
    wire _4292;
    reg [8:0] _4293;
    wire _4285;
    wire _4286;
    reg [8:0] _4287;
    wire _4279;
    wire _4280;
    reg [8:0] _4281;
    wire _4273;
    wire _4274;
    reg [8:0] _4275;
    wire _4267;
    wire _4268;
    reg [8:0] _4269;
    wire _4261;
    wire _4262;
    reg [8:0] _4263;
    wire _4255;
    wire _4256;
    reg [8:0] _4257;
    wire _4249;
    wire _4250;
    reg [8:0] _4251;
    wire _4243;
    wire _4244;
    reg [8:0] _4245;
    wire _4237;
    wire _4238;
    reg [8:0] _4239;
    wire _4231;
    wire _4232;
    reg [8:0] _4233;
    wire _4225;
    wire _4226;
    reg [8:0] _4227;
    wire _4219;
    wire _4220;
    reg [8:0] _4221;
    wire _4213;
    wire _4214;
    reg [8:0] _4215;
    wire _4207;
    wire _4208;
    reg [8:0] _4209;
    wire _4201;
    wire _4202;
    reg [8:0] _4203;
    wire _4195;
    wire _4196;
    reg [8:0] _4197;
    wire [4:0] _5420;
    wire [4:0] _5421;
    wire [4:0] _285;
    reg [4:0] _4187;
    wire _4189;
    wire _4190;
    wire _5428;
    wire [7:0] _5429;
    wire [7:0] _5427;
    wire [7:0] _5430;
    wire [7:0] _286;
    reg [7:0] _5426;
    wire [7:0] _5531;
    wire [7:0] _5438;
    wire [7:0] _5436;
    wire [7:0] _5439;
    wire [7:0] _5440;
    wire [7:0] _287;
    reg [7:0] _5435;
    wire _4629;
    wire [7:0] _4631;
    wire _4627;
    wire [7:0] _4628;
    wire [7:0] _4632;
    wire [1:0] _4622;
    wire [7:0] _4624;
    wire [1:0] _4620;
    wire [7:0] _4621;
    wire [7:0] _4625;
    wire [2:0] _4615;
    wire [7:0] _4617;
    wire [2:0] _4613;
    wire [7:0] _4614;
    wire [7:0] _4618;
    wire [3:0] _4608;
    wire [7:0] _4610;
    wire [3:0] _4606;
    wire [7:0] _4607;
    wire [7:0] _4611;
    wire [4:0] _4601;
    wire [7:0] _4603;
    wire [4:0] _4599;
    wire [7:0] _4600;
    wire [7:0] _4604;
    wire [5:0] _4594;
    wire [7:0] _4596;
    wire [5:0] _4592;
    wire [7:0] _4593;
    wire [7:0] _4597;
    wire [6:0] _4587;
    wire [7:0] _4589;
    wire [6:0] _4585;
    wire [7:0] _4586;
    wire [7:0] _4590;
    wire _5444;
    wire _5446;
    wire _5442;
    wire _5448;
    wire _5449;
    wire _288;
    reg f_rx_msb;
    wire [7:0] _4583;
    wire [3:0] _4578;
    wire [2:0] _4579;
    reg [7:0] _4633;
    wire [3:0] _5493;
    wire [3:0] _5492;
    wire [7:0] _5494;
    wire [1:0] _5490;
    wire [5:0] _5489;
    wire [7:0] _5491;
    wire _5487;
    wire [6:0] _5486;
    wire [7:0] _5488;
    reg [7:0] _5495;
    wire [3:0] _5483;
    wire [3:0] _5482;
    wire [7:0] _5484;
    wire [5:0] _5480;
    wire [1:0] _5479;
    wire [7:0] _5481;
    wire [6:0] _5477;
    reg [7:0] _5474;
    wire [3:0] _5467;
    wire [7:0] _5468;
    wire [5:0] _5463;
    wire [7:0] _5464;
    wire [6:0] _5459;
    wire [7:0] _5460;
    wire _5457;
    wire [7:0] _5461;
    wire _5456;
    wire [7:0] _5465;
    wire _5455;
    wire [7:0] _5469;
    wire [7:0] _5475;
    wire _5476;
    wire [7:0] _5478;
    reg [7:0] _5485;
    reg [7:0] _5496;
    wire [7:0] _5497;
    wire [7:0] _289;
    reg [7:0] f_rx_sr;
    wire [7:0] _4634;
    reg [7:0] f_eng_d;
    wire _5437;
    wire _5526;
    wire _5431;
    wire _5432;
    wire _5524;
    wire [3:0] _5513;
    wire [1:0] _5453;
    wire [4:0] _291;
    wire [2:0] _5450;
    wire _5451;
    wire [1:0] _5454;
    reg [4:0] _5510;
    wire [4:0] _5505;
    wire [4:0] _5511;
    wire _5512;
    wire [3:0] _5515;
    wire _5501;
    wire [3:0] _5503;
    wire _5499;
    wire [3:0] _5516;
    wire _5498;
    wire [3:0] _5517;
    wire [3:0] _5518;
    wire [3:0] _292;
    reg [3:0] f_rx_n;
    wire _2282;
    wire _2283;
    wire [2:0] _2273;
    wire [2:0] _2272;
    wire [2:0] _2271;
    wire [2:0] _2270;
    reg [2:0] f_w_rx_pin;
    wire _2275;
    wire _2269;
    wire f_partial;
    wire _2277;
    wire _2284;
    wire [1:0] _2262;
    wire [1:0] _2261;
    wire [1:0] _2260;
    wire [1:0] _2259;
    reg [1:0] f_w_rx_op;
    wire [1:0] f_a_rx_op;
    wire _2267;
    wire _2268;
    wire _2285;
    reg f_eng_push;
    wire _2294;
    wire _2291;
    wire _2292;
    wire _2290;
    wire _2293;
    wire _2295;
    wire _5527;
    wire _294;
    reg _5521;
    wire _295;
    wire _5522;
    wire _296;
    wire _5529;
    wire _297;
    reg f_eng_wait;
    wire [7:0] _5530;
    wire [7:0] _5532;
    wire [7:0] _5533;
    wire [7:0] _298;
    wire [7:0] _299;
    wire [8:0] _4176;
    wire [7:0] _301;
    wire _303;
    wire [8:0] _4175;
    wire [8:0] _4177;
    reg [8:0] _4191;
    wire [4:0] _5539;
    wire _5536;
    wire _2396;
    wire _2397;
    wire _2398;
    wire _2399;
    wire _2380;
    wire _2381;
    wire _2382;
    wire _2383;
    wire _2400;
    wire _2365;
    wire [1:0] _2359;
    wire [1:0] _2357;
    wire [1:0] _2360;
    wire [1:0] _2355;
    wire [1:0] _2354;
    wire [1:0] _2353;
    wire [1:0] _2352;
    reg [1:0] _2356;
    wire [1:0] f_a_tx_op;
    wire _2363;
    wire _2366;
    wire _5534;
    wire _5535;
    wire _304;
    wire _5537;
    wire [4:0] _5540;
    wire [4:0] _305;
    reg [4:0] _4174;
    reg [8:0] _4378;
    wire [7:0] _4379;
    wire _4170;
    wire _4171;
    wire [7:0] _4380;
    wire _306;
    wire _2392;
    wire _2390;
    wire _2391;
    wire _2393;
    wire [7:0] _4382;
    wire [6:0] _5547;
    wire [7:0] _5548;
    wire [6:0] _5545;
    wire [7:0] _5546;
    wire [7:0] _5549;
    wire [7:0] _5550;
    wire [7:0] _5551;
    wire [7:0] _5552;
    wire [7:0] _5553;
    wire [7:0] _5541;
    wire [7:0] _5542;
    wire [7:0] _5543;
    wire [7:0] _5544;
    wire [7:0] _5554;
    wire [7:0] _307;
    reg [7:0] g_byte;
    wire [7:0] _4383;
    wire _4384;
    wire [7:0] _4392;
    wire _309;
    wire [7:0] _4393;
    wire _4394;
    wire [2:0] _5562;
    wire [2:0] _5563;
    wire [2:0] _5564;
    wire [2:0] _5565;
    wire [2:0] _5566;
    wire [2:0] _5556;
    wire [2:0] _5557;
    wire [2:0] _5558;
    wire [2:0] _5559;
    wire [2:0] _5560;
    wire [2:0] _5567;
    wire [2:0] _5569;
    wire [2:0] _310;
    reg [2:0] g_bitpos;
    reg _4402;
    wire _312;
    wire [31:0] _314;
    wire [30:0] _5622;
    wire [31:0] _5624;
    wire _5615;
    wire _5616;
    wire [31:0] _5618;
    wire [30:0] _5612;
    wire [31:0] _5614;
    wire [31:0] _5619;
    wire [5:0] _316;
    wire [5:0] _5608;
    wire _5609;
    wire _5610;
    wire [9:0] _5603;
    wire _5605;
    wire _5606;
    wire _318;
    wire _5602;
    wire _5607;
    wire _5611;
    wire [31:0] _5620;
    wire [31:0] _5621;
    wire [5:0] _320;
    wire [5:0] _5579;
    wire [5:0] _5580;
    wire [5:0] _5581;
    wire [5:0] _5582;
    wire [5:0] _5573;
    wire [5:0] _5574;
    wire [5:0] _5575;
    wire [5:0] _5576;
    wire [5:0] _5577;
    wire [5:0] _5583;
    wire [5:0] _5584;
    wire [5:0] _5586;
    wire [5:0] _321;
    reg [5:0] g_left;
    wire _1212;
    wire _1213;
    wire _4876;
    wire _4875;
    wire _4877;
    wire _4878;
    wire [31:0] _5625;
    wire _1154;
    wire [31:0] _5626;
    wire [31:0] _5627;
    wire [31:0] _323;
    wire _5593;
    wire _5594;
    wire [31:0] _5596;
    wire [30:0] _5590;
    wire [31:0] _5592;
    wire [31:0] _5597;
    wire [30:0] _5587;
    wire [31:0] _5589;
    wire [31:0] _5598;
    wire [31:0] _5599;
    wire [31:0] _5600;
    wire [31:0] _5601;
    wire [31:0] _5628;
    wire [31:0] _5629;
    wire [31:0] _5631;
    wire [31:0] _324;
    reg [31:0] g_crc;
    wire _4165;
    wire _4166;
    wire _4403;
    wire _4404;
    wire _5632;
    wire _5633;
    wire _5635;
    wire _5637;
    wire _325;
    reg g_last;
    wire _1005;
    wire _1002;
    wire _1006;
    wire _5639;
    wire _5640;
    wire _5641;
    wire _5643;
    wire _326;
    reg g_prev;
    wire _999;
    wire _5644;
    wire _5645;
    wire _327;
    reg _995;
    wire _991;
    wire _5647;
    wire _5649;
    wire _5651;
    wire _328;
    reg _989;
    wire _985;
    wire _986;
    wire _990;
    wire _992;
    wire _996;
    wire _984;
    wire _1000;
    wire _1007;
    wire _1008;
    wire _1009;
    wire [15:0] _5662;
    wire [15:0] _5653;
    wire [15:0] _5654;
    wire [15:0] _5655;
    wire [15:0] _5656;
    wire [15:0] _5657;
    wire [15:0] _5663;
    wire [15:0] _5665;
    wire [15:0] _329;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _1207;
    wire _1214;
    wire [2:0] _5682;
    wire [2:0] _5683;
    wire [2:0] _5701;
    wire [2:0] _5703;
    wire [2:0] _330;
    reg [2:0] g_run;
    wire _981;
    wire [1:0] _332;
    wire _976;
    wire _977;
    wire _982;
    wire _2384;
    wire _2385;
    wire _2388;
    wire _948;
    wire _949;
    reg _945;
    wire _946;
    wire _938;
    wire _937;
    wire _936;
    wire _935;
    wire _934;
    wire _933;
    wire _932;
    wire _931;
    wire [2:0] _334;
    reg _939;
    reg _942;
    wire _947;
    wire _336;
    wire _950;
    wire _1202;
    wire _906;
    wire _907;
    wire _1199;
    wire _1198;
    wire _1200;
    wire _1203;
    wire _1204;
    wire _1205;
    wire _1196;
    wire _1195;
    wire _1197;
    wire _1206;
    wire _2389;
    wire _2395;
    wire _5704;
    wire _5705;
    wire _5706;
    wire _5710;
    wire _5362;
    wire _5712;
    wire _5375;
    wire _5373;
    wire _5376;
    wire _5377;
    wire _5714;
    wire _337;
    reg _5167;
    wire _5716;
    wire _338;
    wire _1191;
    wire _340;
    wire _1192;
    wire _1193;
    wire _1194;
    wire _4432;
    wire _4431;
    wire _4433;
    wire _4434;
    wire _4436;
    wire [15:0] _5727;
    wire [15:0] _5729;
    wire [15:0] _341;
    reg [15:0] g_ph;
    wire _902;
    wire _832;
    wire _831;
    wire _830;
    wire _829;
    wire _828;
    wire _827;
    wire _826;
    wire _825;
    reg _833;
    reg _836;
    wire _837;
    wire _856;
    wire _857;
    wire _905;
    wire [17:0] _896;
    wire _894;
    wire _895;
    wire [18:0] _897;
    wire [17:0] _892;
    wire [14:0] _883;
    wire [15:0] _884;
    reg [15:0] _887;
    wire [18:0] _889;
    wire _890;
    wire _891;
    wire [18:0] _893;
    wire _898;
    wire _5730;
    wire _5731;
    wire _5736;
    wire _5738;
    wire _342;
    reg g_hoff;
    wire _839;
    wire [16:0] _855;
    wire [18:0] _861;
    wire _862;
    wire _863;
    wire [18:0] _865;
    wire [17:0] _820;
    wire [18:0] _813;
    wire [15:0] _344;
    wire [14:0] _806;
    wire [15:0] _807;
    wire [18:0] _808;
    wire [16:0] _809;
    wire [18:0] _811;
    wire [18:0] _814;
    reg [18:0] _817;
    wire _818;
    wire _819;
    wire [18:0] _821;
    wire _866;
    wire _880;
    wire _801;
    wire _802;
    wire _799;
    wire _803;
    wire _881;
    wire _899;
    wire _901;
    wire _927;
    wire _795;
    wire _796;
    wire _793;
    wire _797;
    wire _790;
    reg _787;
    wire _780;
    wire _779;
    wire _778;
    wire _777;
    wire _776;
    wire _775;
    wire _774;
    wire _773;
    wire [2:0] _346;
    reg _781;
    reg _784;
    wire _788;
    wire _789;
    wire _791;
    wire _798;
    wire _930;
    wire _951;
    wire [1:0] _348;
    wire _959;
    wire _960;
    wire _350;
    wire _956;
    wire _352;
    wire _354;
    wire _953;
    wire _954;
    wire _955;
    wire _957;
    wire _961;
    wire _962;
    wire _967;
    wire [1:0] _5748;
    wire [1:0] _5800;
    wire _1189;
    wire [1:0] _5802;
    wire _5571;
    wire [1:0] _5809;
    wire _766;
    wire [1:0] _5816;
    wire _763;
    wire _764;
    wire [1:0] _5818;
    wire [1:0] _355;
    reg [1:0] g_mode;
    wire _771;
    wire _772;
    wire _952;
    wire _1155;
    wire _1169;
    wire _1178;
    wire g_rx_push;
    reg g_push_r;
    wire _1232;
    wire _1235;
    wire _5422;
    wire _5423;
    wire _5820;
    wire _5823;
    wire _356;
    reg _1153;
    wire _1238;
    wire _1237;
    wire _1239;
    wire _1117;
    wire _1118;
    wire _1111;
    wire [2:0] _1105;
    wire _1100;
    wire g_tx_bit_0;
    wire _1101;
    wire _1102;
    wire _1103;
    wire [2:0] _1106;
    wire _1108;
    wire _1109;
    wire _1074;
    wire _1110;
    wire _1112;
    reg _1115;
    wire _1067;
    wire g_rx_push_0;
    reg g_push_r_0;
    wire _1116;
    wire _1119;
    wire _5096;
    wire _358;
    wire _5097;
    wire _359;
    wire _4182;
    wire _4184;
    wire _5824;
    wire [5:0] _5830;
    reg [5:0] _5833;
    wire [5:0] _360;
    wire f_tx_empty;
    wire _2374;
    wire _2375;
    wire _2377;
    wire [7:0] _4926;
    wire [6:0] _5840;
    wire [7:0] _5841;
    wire [6:0] _5838;
    wire [7:0] _5839;
    wire [7:0] _5842;
    wire [7:0] _5843;
    wire [7:0] _5844;
    wire [7:0] _5845;
    wire [7:0] _5846;
    wire [7:0] _5834;
    wire [7:0] _5835;
    wire [7:0] _5836;
    wire [7:0] _5837;
    wire [7:0] _5847;
    wire [7:0] _361;
    reg [7:0] g_byte_0;
    wire [7:0] _4927;
    wire _4928;
    wire [7:0] _4936;
    wire _363;
    wire [7:0] _4937;
    wire _4938;
    wire [2:0] _5855;
    wire [5:0] _365;
    wire [5:0] _1058;
    wire _1059;
    wire _1060;
    wire [9:0] _1054;
    wire _1056;
    wire _1057;
    wire _1061;
    wire _1062;
    wire [2:0] _5856;
    wire [2:0] _5857;
    wire [2:0] _5858;
    wire [2:0] _5859;
    wire [2:0] _5849;
    wire [2:0] _5850;
    wire [2:0] _5851;
    wire [2:0] _5852;
    wire [2:0] _5853;
    wire [2:0] _5860;
    wire [2:0] _5862;
    wire [2:0] _366;
    reg [2:0] g_bitpos_0;
    reg _4946;
    wire _368;
    wire [31:0] _370;
    wire [30:0] _5915;
    wire [31:0] _5917;
    wire _5908;
    wire _5909;
    wire [31:0] _5911;
    wire [30:0] _5905;
    wire [31:0] _5907;
    wire [31:0] _5912;
    wire [5:0] _372;
    wire [5:0] _5901;
    wire _5902;
    wire _5903;
    wire [9:0] _5896;
    wire _5898;
    wire _5899;
    wire _374;
    wire _5895;
    wire _5900;
    wire _5904;
    wire [31:0] _5913;
    wire _1039;
    wire _1053;
    wire [31:0] _5914;
    wire [5:0] _376;
    wire [5:0] _5872;
    wire [5:0] _5873;
    wire [5:0] _5874;
    wire [5:0] _5875;
    wire [5:0] _5866;
    wire [5:0] _5867;
    wire [5:0] _5868;
    wire [5:0] _5869;
    wire [5:0] _5870;
    wire [5:0] _5876;
    wire [5:0] _5877;
    wire [5:0] _5879;
    wire [5:0] _377;
    reg [5:0] g_left_0;
    wire _1096;
    wire _1097;
    wire _5010;
    wire _5009;
    wire _5011;
    wire _5012;
    wire [31:0] _5918;
    wire _1038;
    wire [31:0] _5919;
    wire [31:0] _5920;
    wire [31:0] _379;
    wire _5886;
    wire _5887;
    wire [31:0] _5889;
    wire [30:0] _5883;
    wire [31:0] _5885;
    wire [31:0] _5890;
    wire [30:0] _5880;
    wire [31:0] _5882;
    wire [31:0] _5891;
    wire [31:0] _5892;
    wire [31:0] _5893;
    wire [31:0] _5894;
    wire [31:0] _5921;
    wire [31:0] _5922;
    wire [31:0] _5924;
    wire [31:0] _380;
    reg [31:0] g_crc_0;
    wire _4920;
    wire _4921;
    wire _4947;
    wire _4948;
    wire _5925;
    wire _5926;
    wire _5928;
    wire _5930;
    wire _381;
    reg g_last_0;
    wire _750;
    wire _747;
    wire _751;
    wire _5932;
    wire _5933;
    wire _5934;
    wire _5936;
    wire _382;
    reg g_prev_0;
    wire _744;
    wire _5937;
    wire _5938;
    wire _383;
    reg _740;
    wire _736;
    wire _5940;
    wire _5942;
    wire _5944;
    wire _384;
    reg _734;
    wire _730;
    wire _731;
    wire _735;
    wire _737;
    wire _741;
    wire _729;
    wire _745;
    wire _752;
    wire _753;
    wire _754;
    wire [15:0] _5955;
    wire [15:0] _5946;
    wire [15:0] _5947;
    wire [15:0] _5948;
    wire [15:0] _5949;
    wire [15:0] _5950;
    wire [15:0] _5956;
    wire [15:0] _5958;
    wire [15:0] _385;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _1091;
    wire _1098;
    wire [2:0] _5975;
    wire [2:0] _5976;
    wire [2:0] _5994;
    wire [2:0] _5996;
    wire [2:0] _386;
    reg [2:0] g_run_0;
    wire _726;
    wire [1:0] _388;
    wire _721;
    wire _722;
    wire _727;
    wire _2368;
    wire _2369;
    wire _2372;
    wire _693;
    wire _694;
    reg _690;
    wire _691;
    wire _683;
    wire _682;
    wire _681;
    wire _680;
    wire _679;
    wire _678;
    wire _677;
    wire _676;
    wire [2:0] _390;
    reg _684;
    reg _687;
    wire _692;
    wire _392;
    wire _695;
    wire _1086;
    wire _651;
    wire _652;
    wire _1083;
    wire _1082;
    wire _1084;
    wire _1087;
    wire _1088;
    wire _1089;
    wire _1080;
    wire _1079;
    wire _1081;
    wire _1090;
    wire _2373;
    wire _2379;
    wire _5997;
    wire _5998;
    wire _5999;
    wire _6003;
    wire _6005;
    wire _6007;
    wire _393;
    reg _4137;
    wire _6009;
    wire _394;
    wire _1075;
    wire _1076;
    wire _1077;
    wire _1078;
    wire _4027;
    wire _4026;
    wire _4028;
    wire _4029;
    wire _4031;
    wire [15:0] _6020;
    wire [15:0] _6022;
    wire [15:0] _395;
    reg [15:0] g_ph_0;
    wire _647;
    wire _576;
    wire _575;
    wire _574;
    wire _573;
    wire _572;
    wire _571;
    wire _570;
    wire [7:0] _397;
    reg [7:0] _568;
    wire _569;
    reg _577;
    reg _580;
    wire _581;
    wire _601;
    wire _602;
    wire _650;
    wire [17:0] _641;
    wire _639;
    wire _640;
    wire [18:0] _642;
    wire [17:0] _637;
    wire [14:0] _628;
    wire [15:0] _629;
    reg [15:0] _632;
    wire gnd;
    wire [18:0] _634;
    wire _635;
    wire _636;
    wire [18:0] _638;
    wire _643;
    wire _6023;
    wire _6024;
    wire _6029;
    wire _6031;
    wire _398;
    reg g_hoff_0;
    wire _583;
    wire [16:0] _600;
    wire [18:0] _606;
    wire _607;
    wire _608;
    wire [18:0] _610;
    wire [17:0] _561;
    wire [18:0] _554;
    wire [15:0] _400;
    wire [14:0] _547;
    wire [15:0] _548;
    wire [18:0] _549;
    wire [16:0] _550;
    wire [18:0] _552;
    wire [18:0] _555;
    reg [18:0] _558;
    wire _559;
    wire _560;
    wire [18:0] _562;
    wire _611;
    wire _625;
    wire _542;
    wire _543;
    wire _540;
    wire _544;
    wire _626;
    wire _644;
    wire _646;
    wire _672;
    wire [1:0] _402;
    wire _536;
    wire _537;
    wire _538;
    wire _531;
    reg _528;
    wire _521;
    wire _520;
    wire _519;
    wire _518;
    wire _517;
    wire _516;
    wire _515;
    wire _514;
    wire [2:0] _404;
    reg _522;
    reg _525;
    wire _529;
    wire _530;
    wire _532;
    wire _539;
    wire _675;
    wire _406;
    wire _696;
    wire _509;
    wire _510;
    wire _697;
    wire [1:0] _6093;
    wire _1073;
    wire [1:0] _6095;
    wire _5864;
    wire [1:0] _6102;
    wire _504;
    wire [1:0] _6109;
    wire _501;
    wire _502;
    wire [1:0] _6111;
    wire [1:0] _407;
    reg [1:0] g_mode_0;
    wire _534;
    wire _2416;
    wire _4124;
    wire _6117;
    wire _4120;
    wire [2:0] _3600;
    wire [2:0] _3599;
    wire [2:0] _3598;
    wire [2:0] _3597;
    reg [2:0] f_w_tx_pin;
    wire _3593;
    wire _3592;
    wire _3591;
    wire _3590;
    reg _3594;
    wire _6112;
    wire _6113;
    wire [2:0] _6115;
    wire [2:0] _408;
    wire _4118;
    wire _4121;
    wire _4122;
    wire _6119;
    wire _409;
    reg _4132;
    wire _411;
    wire _4128;
    wire _413;
    wire _4129;
    wire _4133;
    wire _4134;
    wire _4139;
    wire _4144;
    wire f_pkt_tx_req0;
    wire _4148;
    wire f_pkt_g0;
    wire _6120;
    wire _6122;
    wire _6124;
    wire _415;
    wire f_spec_we;
    wire _6126;
    wire _416;
    reg _2521;
    wire _4126;
    wire _2533;
    wire _418;
    wire _2532;
    wire f_store_we;
    wire [2:0] _6130;
    wire [2:0] _6131;
    wire [2:0] _6133;
    wire [2:0] _6134;
    wire [2:0] _419;
    reg [2:0] f_pf_n;
    wire _2527;
    wire _2528;
    wire _2523;
    wire _2529;
    wire f_fetch_rd;
    wire _2531;
    wire _2535;
    wire _4125;
    wire _4127;
    wire _5157;
    wire _5180;
    wire _5185;
    wire _5186;
    wire _5187;
    wire _5188;
    wire _5191;
    wire _6128;
    wire _6136;
    wire _6137;
    wire _420;
    reg f_pf_infl;
    wire _6141;
    wire [127:0] _6142;
    wire [127:0] _421;
    reg [127:0] f_shadow0;
    wire [63:0] _2358;
    wire [2:0] _3866;
    wire [2:0] _3865;
    wire [2:0] _3867;
    wire [2:0] _3863;
    wire [2:0] _3862;
    wire [2:0] _3861;
    wire [2:0] _3860;
    reg [2:0] _3864;
    wire [2:0] f_a_rst;
    wire _6143;
    wire _6144;
    wire [15:0] _6154;
    wire [15:0] _6156;
    wire [15:0] _422;
    reg [15:0] _1367;
    wire [1:0] _1834;
    reg [15:0] _1835;
    wire _1837;
    wire _1905;
    wire [1:0] _1350;
    wire [3:0] _1351;
    wire [7:0] _1352;
    wire [111:0] _1802;
    wire [7:0] f_chgmask3;
    wire [111:0] _1796;
    wire [7:0] f_chgmask2;
    wire [7:0] f_chgmask0;
    reg [7:0] _6162;
    wire [7:0] _6163;
    wire [7:0] _6164;
    wire [7:0] f_watch;
    wire [7:0] _6159;
    wire [7:0] _6160;
    wire [7:0] _6165;
    wire _424;
    wire _6157;
    wire [7:0] _6166;
    reg [7:0] _6169;
    wire [7:0] f_kept;
    wire [7:0] _1353;
    reg [7:0] _1347;
    wire [7:0] f_chg_now;
    wire _6171;
    wire [7:0] _6173;
    wire _6170;
    wire [7:0] _6174;
    wire [7:0] _6176;
    wire [7:0] _426;
    reg [7:0] f_changed;
    wire [7:0] _1349;
    wire [7:0] f_changed_all;
    wire [7:0] _1828;
    wire _1830;
    wire _1831;
    wire [7:0] f_chgmask1;
    wire _1827;
    wire _1832;
    wire [7:0] _1821;
    wire [7:0] _1819;
    wire [7:0] _428;
    reg [7:0] _513;
    reg [7:0] _1331;
    wire [7:0] _1820;
    wire [7:0] _1822;
    wire _1824;
    wire [111:0] _1790;
    wire f_valid1;
    wire _1825;
    wire _1833;
    wire _1906;
    wire _1916;
    wire _1955;
    wire _1956;
    wire _1960;
    wire f_fire1;
    wire [1:0] _2256;
    wire [1:0] f_winner;
    reg [5:0] _6186;
    wire _6187;
    wire _6188;
    wire [5:0] _6189;
    wire vdd;
    wire _430;
    wire _432;
    wire [5:0] _434;
    wire [5:0] _6180;
    wire [5:0] _435;
    reg [5:0] _6179;
    wire [1:0] f_policy;
    wire _6183;
    wire [5:0] _6184;
    wire [5:0] _6185;
    wire [5:0] _6190;
    wire _6181;
    wire [5:0] _6191;
    wire [5:0] _6192;
    wire [5:0] _436;
    reg [5:0] _1296;
    wire [5:0] _3973;
    wire _3974;
    wire _3975;
    wire _3976;
    wire _3981;
    wire _3986;
    wire _3991;
    wire _3972;
    wire _3992;
    wire _4019;
    wire _6194;
    wire _3969;
    wire _3970;
    wire _3968;
    wire _3971;
    wire _6196;
    wire _437;
    reg f_pf_on;
    wire _439;
    wire _1284;
    wire _1285;
    wire _1286;
    wire _1290;
    wire _1298;
    wire _1310;
    wire _1281;
    wire _1282;
    wire f_entry_now;
    wire f_act_en;
    wire _6198;
    wire [15:0] _6208;
    wire [15:0] _6210;
    wire [15:0] _440;
    reg [15:0] f_clk0;
    wire [1:0] _2620;
    reg [15:0] _2621;
    wire [15:0] _2619;
    wire _2622;
    wire [63:0] _1434;
    wire _2617;
    wire _2615;
    wire _2616;
    wire _2618;
    wire _2623;
    wire _2628;
    wire _2636;
    wire f_viol_now;
    wire [2:0] _6216;
    wire [2:0] _6219;
    wire _6212;
    wire [2:0] _6220;
    wire _6211;
    wire [2:0] _6225;
    wire [2:0] _6227;
    wire [2:0] _441;
    reg [2:0] f_beat_r;
    wire _1376;
    wire f_in_fetch;
    wire _1377;
    wire [127:0] _6232;
    wire _6228;
    wire [127:0] _6233;
    wire [127:0] _442;
    reg [127:0] _1316;
    wire [511:0] f_rec;
    wire [111:0] _1327;
    wire f_valid0;
    wire _1338;
    wire _1360;
    wire _1677;
    wire _1728;
    wire _1775;
    wire f_in_eval;
    wire _1776;
    wire _1785;
    wire f_fire0;
    wire _1962;
    wire _2106;
    wire _2250;
    wire [1:0] _6252;
    wire _6237;
    wire [1:0] _6239;
    wire _6235;
    wire [1:0] _6253;
    wire _6234;
    wire [1:0] _6256;
    wire _444;
    wire [1:0] _6258;
    wire [1:0] _6260;
    wire [1:0] _445;
    reg [1:0] _1274;
    wire _2420;
    wire _447;
    wire _3713;
    wire _3715;
    wire _6262;
    wire _6272;
    wire _448;
    reg f_sweeping;
    wire _6285;
    wire _449;
    reg f_image_valid;
    wire _451;
    wire _2497;
    wire _2498;
    wire [7:0] _6320;
    wire [7:0] _452;
    reg [7:0] f_pout;
    wire _3638;
    wire [23:0] _454;
    wire [2:0] _3634;
    reg _3645;
    wire [7:0] _3709;
    wire [7:0] _6322;
    assign _472 = { _468,
                    _471 };
    assign _477 = 8'b00000000;
    assign _499 = _475 ? _498 : _478;
    assign _5 = _499;
    always @(posedge _432) begin
        if (_430)
            _478 <= _477;
        else
            _478 <= _5;
    end
    assign _714 = 3'b000;
    assign _755 = 3'b001;
    assign _756 = _754 ? _755 : _719;
    assign _717 = 3'b100;
    assign _716 = 3'b010;
    assign _718 = f_lane0_out ? _717 : _716;
    assign _719 = _712 ? _718 : _715;
    assign _757 = _697 ? _756 : _719;
    assign _759 = _504 ? _714 : _757;
    assign _761 = _502 ? _714 : _759;
    assign _8 = _761;
    always @(posedge _432) begin
        if (_430)
            _715 <= _714;
        else
            _715 <= _8;
    end
    assign _1036 = { _542,
                     _1029,
                     _1032,
                     _1035,
                     gnd,
                     _715 };
    assign _1011 = _1009 ? _755 : _974;
    assign _973 = f_lane1_out ? _717 : _716;
    assign _974 = _967 ? _973 : _970;
    assign _1012 = _952 ? _1011 : _974;
    assign _1014 = _766 ? _714 : _1012;
    assign _1016 = _764 ? _714 : _1014;
    assign _9 = _1016;
    always @(posedge _432) begin
        if (_430)
            _970 <= _714;
        else
            _970 <= _9;
    end
    assign _1026 = { _801,
                     _1019,
                     _1022,
                     _1025,
                     gnd,
                     _970 };
    assign _1037 = { _1026,
                     _1036 };
    assign _1146 = 8'b00000001;
    assign _1147 = _1141 + _1146;
    assign _1142 = 8'b11111111;
    assign _1143 = _1141 == _1142;
    assign _1144 = ~ _1143;
    assign _1135 = ~ g_rx_push_0;
    assign _1132 = _1106 == _714;
    assign _1133 = ~ _1132;
    assign _1129 = _509 | _542;
    assign _1126 = ~ _1073;
    assign _1127 = _502 & _1126;
    assign _1128 = _1127 & _411;
    assign _1130 = _1128 & _1129;
    assign _1134 = _1130 & _1133;
    assign _1136 = _1134 & _1135;
    assign _1125 = _1119 & _1124;
    assign _1137 = _1125 | _1136;
    assign _1138 = _1137 | _39;
    assign _1145 = _1138 & _1144;
    assign _1148 = _1145 ? _1147 : _1141;
    assign _1150 = _16 ? _477 : _1148;
    assign _11 = _1150;
    always @(posedge _432) begin
        if (_430)
            _1141 <= _477;
        else
            _1141 <= _11;
    end
    assign _1265 = _1259 + _1146;
    assign _1261 = _1259 == _1142;
    assign _1262 = ~ _1261;
    assign _1253 = ~ g_rx_push;
    assign _1250 = _1222 == _714;
    assign _1251 = ~ _1250;
    assign _1247 = _771 | _801;
    assign _1244 = ~ _1189;
    assign _1245 = _764 & _1244;
    assign _1246 = _1245 & _354;
    assign _1248 = _1246 & _1247;
    assign _1252 = _1248 & _1251;
    assign _1254 = _1252 & _1253;
    assign _1124 = _358 ? _1123 : _1121;
    assign _1242 = _1239 & _1124;
    assign _1243 = _1241 | _1242;
    assign _1255 = _1243 | _1254;
    assign _1256 = _1255 | _38;
    assign _1263 = _1256 & _1262;
    assign _1266 = _1263 ? _1265 : _1259;
    assign _1268 = _16 ? _477 : _1266;
    assign _12 = _1268;
    always @(posedge _432) begin
        if (_430)
            _1259 <= _477;
        else
            _1259 <= _12;
    end
    assign _2308 = _2302 + _1146;
    assign _2304 = _2302 == _1142;
    assign _2305 = ~ _2304;
    assign _2298 = _2295 & _1121;
    assign _2299 = _2297 | _2298;
    assign _2306 = _2299 & _2305;
    assign _2309 = _2306 ? _2308 : _2302;
    assign _2311 = _16 ? _477 : _2309;
    assign _13 = _2311;
    always @(posedge _432) begin
        if (_430)
            _2302 <= _477;
        else
            _2302 <= _13;
    end
    assign _2323 = _2317 + _1146;
    assign _2319 = _2317 == _1142;
    assign _2320 = ~ _2319;
    assign _2321 = _2314 & _2320;
    assign _2324 = _2321 ? _2323 : _2317;
    assign _2326 = _16 ? _477 : _2324;
    assign _14 = _2326;
    always @(posedge _432) begin
        if (_430)
            _2317 <= _477;
        else
            _2317 <= _14;
    end
    assign _2347 = _2341 + _1146;
    assign _2343 = _2341 == _1142;
    assign _2344 = ~ _2343;
    assign _2345 = _2338 & _2344;
    assign _2348 = _2345 ? _2347 : _2341;
    assign _16 = host_drop_clear;
    assign _2350 = _16 ? _477 : _2348;
    assign _17 = _2350;
    always @(posedge _432) begin
        if (_430)
            _2341 <= _477;
        else
            _2341 <= _17;
    end
    assign _2351 = { _2341,
                     _2317,
                     _2302,
                     _1259,
                     _1141 };
    assign _2403 = 1'b0;
    assign _2405 = 1'b1;
    assign _2367 = f_act_en & _2366;
    assign _2401 = _2367 & _2400;
    assign _2406 = _2401 ? _2405 : _2404;
    assign _2408 = _31 ? _2403 : _2406;
    assign _19 = _2408;
    always @(posedge _432) begin
        if (_430)
            _2404 <= _2403;
        else
            _2404 <= _19;
    end
    assign _2417 = { _2415,
                     _2416 };
    assign _2490 = _2486 ? _2478 : _2489;
    assign _2492 = _31 ? _714 : _2490;
    assign _24 = _2492;
    always @(posedge _432) begin
        if (_430)
            _2489 <= _714;
        else
            _2489 <= _24;
    end
    assign _2485 = ~ _2484;
    assign _2475 = _2422 ? _755 : _716;
    assign _2471 = 3'b011;
    assign _2472 = _2438 ? _2471 : _717;
    assign _2476 = _2433 ? _2475 : _2472;
    assign _2467 = 3'b101;
    assign _2466 = 3'b110;
    assign _2468 = _2452 ? _2467 : _2466;
    assign _2465 = 3'b111;
    assign _2469 = _2454 ? _2468 : _2465;
    assign _2477 = _2448 ? _2476 : _2469;
    assign _2453 = _170 & _358;
    assign _2449 = _418 | _56;
    assign _2450 = _2449 | _29;
    assign _2451 = _2450 | _262;
    assign _2452 = f_sweeping & _2451;
    assign _2454 = _2452 | _2453;
    assign _2462 = _2454 | _2461;
    assign _2444 = f_image_valid & _2443;
    assign _2445 = ~ _2444;
    assign _2446 = _451 & _2445;
    assign _2436 = _27[1:1];
    assign _2437 = _2436 & _2415;
    assign _27 = host_lane_we;
    assign _2434 = _27[0:0];
    assign _2435 = _2434 & _2416;
    assign _2438 = _2435 | _2437;
    assign _2447 = _2438 | _2446;
    assign _2430 = _2330 | _2429;
    assign _2426 = _56 & _2420;
    assign _2431 = _2426 & _2430;
    assign _2424 = ~ _2420;
    assign _29 = host_cov_re;
    assign _2423 = _56 | _29;
    assign _2425 = _2423 & _2424;
    assign _2432 = _2425 | _2431;
    assign _2421 = ~ _2420;
    assign _2418 = _418 | _415;
    assign _2422 = _2418 & _2421;
    assign _2433 = _2422 | _2432;
    assign _2448 = _2433 | _2447;
    assign _2463 = _2448 | _2462;
    assign _2478 = _2463 ? _2477 : _714;
    assign _2480 = _2478 == _714;
    assign _2481 = ~ _2480;
    assign _2486 = _2481 & _2485;
    assign _2494 = _2486 ? _2405 : _2484;
    assign _31 = host_err_clear;
    assign _2496 = _31 ? _2403 : _2494;
    assign _32 = _2496;
    always @(posedge _432) begin
        if (_430)
            _2484 <= _2403;
        else
            _2484 <= _32;
    end
    assign _2336 = _2332 == _2335;
    assign _2337 = ~ _2336;
    assign _2331 = _2327 & _2330;
    assign _2338 = _2331 & _2337;
    assign _2503 = _2338 ? _2405 : _2501;
    assign _2505 = _2498 ? _2403 : _2503;
    assign _34 = _2505;
    always @(posedge _432) begin
        if (_430)
            _2501 <= _2403;
        else
            _2501 <= _34;
    end
    assign _2314 = _295 & _2313;
    assign _2510 = _2314 ? _2405 : _2508;
    assign _2512 = _2498 ? _2403 : _2510;
    assign _36 = _2512;
    always @(posedge _432) begin
        if (_430)
            _2508 <= _2403;
        else
            _2508 <= _36;
    end
    assign _2557 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _2557;
    assign _38 = f_pkt_drop1;
    assign _2581 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _2581;
    assign _39 = f_pkt_drop0;
    assign _2588 = _39 | _38;
    assign _2586 = _359 & _1123;
    assign _2296 = ~ _2295;
    assign _2289 = f_eng_wait & f_eng_push;
    assign _2297 = _2289 & _2296;
    assign _1240 = ~ _1239;
    assign _1236 = _1153 & _1235;
    assign _1241 = _1236 & _1240;
    assign _2583 = _1241 | _2297;
    assign _40 = _2583;
    assign _2584 = f_rx_push & _1121;
    assign _2585 = _2584 | _40;
    assign _2587 = _2585 | _2586;
    assign _2589 = _2587 | _2588;
    assign _2594 = _2589 ? _2405 : _2592;
    assign _2596 = _2498 ? _2403 : _2594;
    assign _41 = _2596;
    always @(posedge _432) begin
        if (_430)
            _2592 <= _2403;
        else
            _2592 <= _41;
    end
    assign _2601 = _2358[61:61];
    assign _2600 = _1434[61:61];
    assign _2602 = _1298 ? _2601 : _2600;
    assign _2603 = f_entry_now & _2602;
    assign _2608 = _2603 ? _2405 : _2606;
    assign _45 = host_irq_ack;
    assign _2610 = _45 ? _2403 : _2608;
    assign _2612 = _2498 ? _2403 : _2610;
    assign _46 = _2612;
    always @(posedge _432) begin
        if (_430)
            _2606 <= _2403;
        else
            _2606 <= _46;
    end
    assign _2641 = f_policy == _2640;
    assign _2643 = _2641 ? _2405 : _2599;
    assign _2639 = f_policy == _3546;
    assign _2645 = _2639 ? _2405 : _2643;
    assign _2646 = f_viol_now ? _2645 : _2599;
    assign _2647 = _2250 ? _2599 : _2646;
    assign _2614 = _1274 == _2725;
    assign _2648 = _2614 ? _2647 : _2599;
    assign _2650 = _2498 ? _2403 : _2648;
    assign _47 = _2650;
    always @(posedge _432) begin
        if (_430)
            _2599 <= _2403;
        else
            _2599 <= _47;
    end
    assign _2665 = ~ _2664;
    assign _49 = host_tx_wm;
    assign _2658 = { gnd,
                     _49 };
    assign _2659 = _2658 < _360;
    assign _2660 = ~ _2659;
    assign _51 = host_tx_wm_en;
    assign _2661 = _51 & _2660;
    assign _2653 = 5'b00001;
    assign _2651 = 5'b00000;
    assign _53 = host_rx_wm;
    assign _2652 = _53 == _2651;
    assign _2654 = _2652 ? _2653 : _53;
    assign _2655 = { gnd,
                     _2654 };
    assign _2656 = f_rx_rc < _2655;
    assign _2657 = ~ _2656;
    assign _2662 = _2657 | _2661;
    assign _2666 = _2662 | _2665;
    assign _2667 = _2666 | _2599;
    assign _2668 = _2667 | _2606;
    assign _2770 = ~ f_host_cov_we;
    assign _2769 = ~ _2429;
    assign _2771 = _2769 & _2770;
    assign _2768 = 32'b00000000000000000000000000000000;
    assign _2762 = ~ f_sweeping;
    assign _2760 = ~ _2330;
    assign _2758 = ~ _2429;
    assign _56 = host_cov_we;
    assign _2757 = _56 & _2420;
    assign _2759 = _2757 & _2758;
    assign _2761 = _2759 & _2760;
    assign f_host_cov_we = _2761 & _2762;
    assign _2764 = _2429 | f_host_cov_we;
    assign _2751 = _73[11:0];
    assign _2748 = _2741 < _2738;
    assign _2749 = _2723 & _2748;
    assign _2750 = _2749 ? _2738 : _2741;
    assign _2752 = _2750 < _2751;
    assign _2753 = _2752 ? _2751 : _2750;
    assign _2754 = _2734 ? _2750 : _2753;
    assign _2740 = 12'b000000000000;
    assign _2701 = 12'b111111111111;
    assign _2698 = _2696[11:0];
    assign _2695 = 13'b0000000000000;
    assign _2692 = 10'b0000000000;
    assign _2693 = { _2692,
                     _2689 };
    assign _2694 = _2685 - _2693;
    always @* begin
        case (f_winner)
        0:
            _2669 <= f_adjage0;
        1:
            _2669 <= f_adjage1;
        2:
            _2669 <= f_adjage2;
        default:
            _2669 <= f_adjage3;
        endcase
    end
    assign _57 = _2669;
    always @(posedge _432) begin
        if (_430)
            _2689 <= _714;
        else
            _2689 <= _57;
    end
    assign _2690 = { _2692,
                     _2689 };
    assign _2675 = 13'b1111111111111;
    assign _2674 = _2672[12:0];
    assign _2670 = 16'b0001111111111111;
    assign _2673 = _2670 < _2672;
    assign _2676 = _2673 ? _2675 : _2674;
    assign _58 = _2676;
    always @(posedge _432) begin
        if (_430)
            _2685 <= _2695;
        else
            _2685 <= _58;
    end
    assign _2691 = _2685 < _2690;
    assign _2696 = _2691 ? _2695 : _2694;
    assign _2682 = 13'b0111111111111;
    assign _2697 = _2682 < _2696;
    assign _2700 = _2697 ? _2701 : _2698;
    assign _2677 = 16'b1111111111111111;
    assign _2678 = _2672 == _2677;
    assign _59 = _2678;
    always @(posedge _432) begin
        if (_430)
            _2681 <= _2403;
        else
            _2681 <= _59;
    end
    assign _2702 = _2681 ? _2701 : _2700;
    assign _60 = _2702;
    always @(posedge _432) begin
        if (_430)
            _2741 <= _2740;
        else
            _2741 <= _60;
    end
    assign _2705 = _2672[11:0];
    always @* begin
        case (f_winner)
        0:
            _2671 <= _1361;
        1:
            _2671 <= _1834;
        2:
            _2671 <= _1978;
        default:
            _2671 <= _2122;
        endcase
    end
    always @* begin
        case (_2671)
        0:
            _2672 <= f_clk0;
        1:
            _2672 <= _1367;
        2:
            _2672 <= _1370;
        default:
            _2672 <= _1370;
        endcase
    end
    assign _2703 = 16'b0000111111111111;
    assign _2704 = _2703 < _2672;
    assign _2707 = _2704 ? _2701 : _2705;
    assign _61 = _2707;
    always @(posedge _432) begin
        if (_430)
            _2738 <= _2740;
        else
            _2738 <= _61;
    end
    assign _2742 = _2738 < _2741;
    assign _2743 = _2723 & _2742;
    assign _2744 = _2743 ? _2738 : _2741;
    assign _2735 = _73[23:12];
    assign _2745 = _2735 < _2744;
    assign _2746 = _2745 ? _2735 : _2744;
    assign _2734 = _2718 == _477;
    assign _2747 = _2734 ? _2744 : _2746;
    assign _2730 = _2728[7:0];
    assign _2725 = 2'b10;
    assign _2724 = 2'b01;
    assign _2709 = _2332 == _2335;
    assign _2708 = _2327 & _2330;
    assign _2710 = _2708 & _2709;
    assign _62 = _2710;
    always @(posedge _432) begin
        if (_430)
            _2723 <= _2403;
        else
            _2723 <= _62;
    end
    assign _2726 = _2723 ? _2725 : _2724;
    assign _2720 = 7'b0000000;
    assign _2727 = { _2720,
                     _2726 };
    assign _2718 = _73[31:24];
    assign _2719 = { gnd,
                     _2718 };
    assign _2728 = _2719 + _2727;
    assign _2729 = _2728[8:8];
    assign _2732 = _2729 ? _1142 : _2730;
    assign _2755 = { _2732,
                     _2747,
                     _2754 };
    assign _64 = host_cov_wdata;
    assign _2756 = _2429 ? _2755 : _64;
    always @(posedge _432) begin
        if (_2764)
            _2765[_2717] <= _2756;
    end
    assign _65 = _2335;
    always @(posedge _432) begin
        if (_430)
            _2716 <= _477;
        else
            _2716 <= _65;
    end
    assign _2332 = { _1296,
                     f_winner };
    assign _66 = _2332;
    always @(posedge _432) begin
        if (_430)
            _2335 <= _477;
        else
            _2335 <= _66;
    end
    assign _68 = host_cov_addr;
    assign _2713 = _2330 ? _2335 : _68;
    assign _2711 = ~ _2330;
    assign _70 = host_cover_en;
    assign _2327 = _2250 & _70;
    assign _2712 = _2327 & _2711;
    assign _71 = _2712;
    always @(posedge _432) begin
        if (_430)
            _2330 <= _2403;
        else
            _2330 <= _71;
    end
    assign _72 = _2330;
    always @(posedge _432) begin
        if (_430)
            _2429 <= _2403;
        else
            _2429 <= _72;
    end
    assign _2717 = _2429 ? _2716 : _2713;
    assign _2766 = _2765[_2717];
    always @(posedge _432) begin
        if (_2771)
            _2772 <= _2766;
    end
    assign _73 = _2772;
    assign _2773 = ~ f_sweeping;
    assign _2774 = _2420 & _2773;
    assign _2776 = _2774 ? _73 : _2768;
    assign _3323 = _2781 == _2465;
    assign _3324 = _2778 & _3323;
    assign _3321 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _432) begin
        if (_430)
            _3325 <= _3321;
        else
            if (_3324)
                _3325 <= _94;
    end
    assign _3317 = _2781 == _2466;
    assign _3318 = _2778 & _3317;
    always @(posedge _432) begin
        if (_430)
            _3319 <= _3321;
        else
            if (_3318)
                _3319 <= _94;
    end
    assign _3311 = _2781 == _2467;
    assign _3312 = _2778 & _3311;
    always @(posedge _432) begin
        if (_430)
            _3313 <= _3321;
        else
            if (_3312)
                _3313 <= _94;
    end
    assign _3305 = _2781 == _717;
    assign _3306 = _2778 & _3305;
    always @(posedge _432) begin
        if (_430)
            _3307 <= _3321;
        else
            if (_3306)
                _3307 <= _94;
    end
    assign _3299 = _2781 == _2471;
    assign _3300 = _2778 & _3299;
    always @(posedge _432) begin
        if (_430)
            _3301 <= _3321;
        else
            if (_3300)
                _3301 <= _94;
    end
    assign _3293 = _2781 == _716;
    assign _3294 = _2778 & _3293;
    always @(posedge _432) begin
        if (_430)
            _3295 <= _3321;
        else
            if (_3294)
                _3295 <= _94;
    end
    assign _3287 = _2781 == _755;
    assign _3288 = _2778 & _3287;
    always @(posedge _432) begin
        if (_430)
            _3289 <= _3321;
        else
            if (_3288)
                _3289 <= _94;
    end
    assign _2783 = _2781 + _755;
    assign _2784 = _2778 ? _2783 : _2781;
    assign _76 = _2784;
    always @(posedge _432) begin
        if (_430)
            _2781 <= _714;
        else
            _2781 <= _76;
    end
    assign _3281 = _2781 == _714;
    assign _3282 = _2778 & _3281;
    assign _3251 = _3142 - _3247;
    assign _2792 = 29'b11111111111111111111111111111;
    assign _2791 = 29'b00000000000000000000000000000;
    assign _2794 = 29'b00000000000000000000000000001;
    assign _2795 = ts_hi_m1 + _2794;
    assign _2788 = ts_reg[2:0];
    assign _2790 = _2788 == _2465;
    assign _2796 = _2790 ? _2795 : ts_hi_m1;
    assign _77 = _2796;
    always @(posedge _432) begin
        if (_430)
            ts_hi_m1 <= _2792;
        else
            ts_hi_m1 <= _77;
    end
    assign _3249 = ts_reg[31:3];
    assign _2814 = _2801 + _755;
    assign _2810 = _2801 == _2465;
    assign _2811 = ~ _2810;
    assign _2808 = _1779[0:0];
    assign _2812 = _2808 & _2811;
    assign _2815 = _2812 ? _2814 : _2801;
    assign _2805 = _1779[0:0];
    assign _2806 = ~ _2805;
    assign _2803 = f_changed[0:0];
    assign _2802 = f_chg_now[0:0];
    assign _2804 = _2802 & _2803;
    assign _2807 = _2804 & _2806;
    assign _2817 = _2807 ? _755 : _2815;
    assign _2798 = _1274 == _2724;
    assign _2818 = _2798 ? _2817 : _2801;
    assign _78 = _2818;
    always @(posedge _432) begin
        if (_430)
            _2801 <= _714;
        else
            _2801 <= _78;
    end
    assign _3240 = _1779[0:0];
    assign _3242 = _3240 ? _2801 : _714;
    assign _2835 = _2822 + _755;
    assign _2831 = _2822 == _2465;
    assign _2832 = ~ _2831;
    assign _2829 = _1779[1:1];
    assign _2833 = _2829 & _2832;
    assign _2836 = _2833 ? _2835 : _2822;
    assign _2826 = _1779[1:1];
    assign _2827 = ~ _2826;
    assign _2824 = f_changed[1:1];
    assign _2823 = f_chg_now[1:1];
    assign _2825 = _2823 & _2824;
    assign _2828 = _2825 & _2827;
    assign _2838 = _2828 ? _755 : _2836;
    assign _2819 = _1274 == _2724;
    assign _2839 = _2819 ? _2838 : _2822;
    assign _79 = _2839;
    always @(posedge _432) begin
        if (_430)
            _2822 <= _714;
        else
            _2822 <= _79;
    end
    assign _3237 = _1779[1:1];
    assign _3239 = _3237 ? _2822 : _714;
    assign _3243 = _3199 ? _3242 : _3239;
    assign _2856 = _2843 + _755;
    assign _2852 = _2843 == _2465;
    assign _2853 = ~ _2852;
    assign _2850 = _1779[2:2];
    assign _2854 = _2850 & _2853;
    assign _2857 = _2854 ? _2856 : _2843;
    assign _2847 = _1779[2:2];
    assign _2848 = ~ _2847;
    assign _2845 = f_changed[2:2];
    assign _2844 = f_chg_now[2:2];
    assign _2846 = _2844 & _2845;
    assign _2849 = _2846 & _2848;
    assign _2859 = _2849 ? _755 : _2857;
    assign _2840 = _1274 == _2724;
    assign _2860 = _2840 ? _2859 : _2843;
    assign _80 = _2860;
    always @(posedge _432) begin
        if (_430)
            _2843 <= _714;
        else
            _2843 <= _80;
    end
    assign _3233 = _1779[2:2];
    assign _3235 = _3233 ? _2843 : _714;
    assign _2877 = _2864 + _755;
    assign _2873 = _2864 == _2465;
    assign _2874 = ~ _2873;
    assign _2871 = _1779[3:3];
    assign _2875 = _2871 & _2874;
    assign _2878 = _2875 ? _2877 : _2864;
    assign _2868 = _1779[3:3];
    assign _2869 = ~ _2868;
    assign _2866 = f_changed[3:3];
    assign _2865 = f_chg_now[3:3];
    assign _2867 = _2865 & _2866;
    assign _2870 = _2867 & _2869;
    assign _2880 = _2870 ? _755 : _2878;
    assign _2861 = _1274 == _2724;
    assign _2881 = _2861 ? _2880 : _2864;
    assign _81 = _2881;
    always @(posedge _432) begin
        if (_430)
            _2864 <= _714;
        else
            _2864 <= _81;
    end
    assign _3230 = _1779[3:3];
    assign _3232 = _3230 ? _2864 : _714;
    assign _3236 = _3202 ? _3235 : _3232;
    assign _3244 = _3201 ? _3243 : _3236;
    assign _2898 = _2885 + _755;
    assign _2894 = _2885 == _2465;
    assign _2895 = ~ _2894;
    assign _2892 = _1779[4:4];
    assign _2896 = _2892 & _2895;
    assign _2899 = _2896 ? _2898 : _2885;
    assign _2889 = _1779[4:4];
    assign _2890 = ~ _2889;
    assign _2887 = f_changed[4:4];
    assign _2886 = f_chg_now[4:4];
    assign _2888 = _2886 & _2887;
    assign _2891 = _2888 & _2890;
    assign _2901 = _2891 ? _755 : _2899;
    assign _2882 = _1274 == _2724;
    assign _2902 = _2882 ? _2901 : _2885;
    assign _82 = _2902;
    always @(posedge _432) begin
        if (_430)
            _2885 <= _714;
        else
            _2885 <= _82;
    end
    assign _3225 = _1779[4:4];
    assign _3227 = _3225 ? _2885 : _714;
    assign _2919 = _2906 + _755;
    assign _2915 = _2906 == _2465;
    assign _2916 = ~ _2915;
    assign _2913 = _1779[5:5];
    assign _2917 = _2913 & _2916;
    assign _2920 = _2917 ? _2919 : _2906;
    assign _2910 = _1779[5:5];
    assign _2911 = ~ _2910;
    assign _2908 = f_changed[5:5];
    assign _2907 = f_chg_now[5:5];
    assign _2909 = _2907 & _2908;
    assign _2912 = _2909 & _2911;
    assign _2922 = _2912 ? _755 : _2920;
    assign _2903 = _1274 == _2724;
    assign _2923 = _2903 ? _2922 : _2906;
    assign _83 = _2923;
    always @(posedge _432) begin
        if (_430)
            _2906 <= _714;
        else
            _2906 <= _83;
    end
    assign _3222 = _1779[5:5];
    assign _3224 = _3222 ? _2906 : _714;
    assign _3228 = _3206 ? _3227 : _3224;
    assign _2940 = _2927 + _755;
    assign _2936 = _2927 == _2465;
    assign _2937 = ~ _2936;
    assign _2934 = _1779[6:6];
    assign _2938 = _2934 & _2937;
    assign _2941 = _2938 ? _2940 : _2927;
    assign _2931 = _1779[6:6];
    assign _2932 = ~ _2931;
    assign _2929 = f_changed[6:6];
    assign _2928 = f_chg_now[6:6];
    assign _2930 = _2928 & _2929;
    assign _2933 = _2930 & _2932;
    assign _2943 = _2933 ? _755 : _2941;
    assign _2924 = _1274 == _2724;
    assign _2944 = _2924 ? _2943 : _2927;
    assign _84 = _2944;
    always @(posedge _432) begin
        if (_430)
            _2927 <= _714;
        else
            _2927 <= _84;
    end
    assign _3218 = _1779[6:6];
    assign _3220 = _3218 ? _2927 : _714;
    assign _2961 = _2948 + _755;
    assign _2957 = _2948 == _2465;
    assign _2958 = ~ _2957;
    assign _2955 = _1779[7:7];
    assign _2959 = _2955 & _2958;
    assign _2962 = _2959 ? _2961 : _2948;
    assign _2952 = _1779[7:7];
    assign _2953 = ~ _2952;
    assign _2950 = f_changed[7:7];
    assign _2949 = f_chg_now[7:7];
    assign _2951 = _2949 & _2950;
    assign _2954 = _2951 & _2953;
    assign _2964 = _2954 ? _755 : _2962;
    assign _2945 = _1274 == _2724;
    assign _2965 = _2945 ? _2964 : _2948;
    assign _85 = _2965;
    always @(posedge _432) begin
        if (_430)
            _2948 <= _714;
        else
            _2948 <= _85;
    end
    assign _3215 = _1779[7:7];
    assign _3217 = _3215 ? _2948 : _714;
    assign _3221 = _3209 ? _3220 : _3217;
    assign _3229 = _3208 ? _3228 : _3221;
    assign _3245 = _3205 ? _3244 : _3229;
    assign _3210 = _1808[7:7];
    assign _3209 = _1808[6:6];
    assign _3211 = _3209 | _3210;
    assign _3207 = _1808[5:5];
    assign _3206 = _1808[4:4];
    assign _3208 = _3206 | _3207;
    assign _3212 = _3208 | _3211;
    assign _3203 = _1808[3:3];
    assign _3202 = _1808[2:2];
    assign _3204 = _3202 | _3203;
    assign _3200 = _1808[1:1];
    assign _3199 = _1808[0:0];
    assign _3201 = _3199 | _3200;
    assign _3205 = _3201 | _3204;
    assign _3213 = _3205 | _3212;
    assign _3246 = _3213 ? _3245 : _714;
    assign _2983 = _2970 + _755;
    assign _2979 = _2970 == _2465;
    assign _2980 = ~ _2979;
    assign _2977 = f_changed[0:0];
    assign _2981 = _2977 & _2980;
    assign _2984 = _2981 ? _2983 : _2970;
    assign _2974 = f_changed[0:0];
    assign _2975 = ~ _2974;
    assign _2973 = f_chg_now[0:0];
    assign _2976 = _2973 & _2975;
    assign _2986 = _2976 ? _755 : _2984;
    assign _2967 = _1274 == _2725;
    assign _2972 = _2967 ? _714 : _2970;
    assign _2966 = _1274 == _2724;
    assign _2987 = _2966 ? _2986 : _2972;
    assign _86 = _2987;
    always @(posedge _432) begin
        if (_430)
            _2970 <= _714;
        else
            _2970 <= _86;
    end
    assign _3188 = f_watch[0:0];
    assign _3187 = f_changed[0:0];
    assign _3189 = _3187 & _3188;
    assign _3191 = _3189 ? _2970 : _714;
    assign _3005 = _2992 + _755;
    assign _3001 = _2992 == _2465;
    assign _3002 = ~ _3001;
    assign _2999 = f_changed[1:1];
    assign _3003 = _2999 & _3002;
    assign _3006 = _3003 ? _3005 : _2992;
    assign _2996 = f_changed[1:1];
    assign _2997 = ~ _2996;
    assign _2995 = f_chg_now[1:1];
    assign _2998 = _2995 & _2997;
    assign _3008 = _2998 ? _755 : _3006;
    assign _2989 = _1274 == _2725;
    assign _2994 = _2989 ? _714 : _2992;
    assign _2988 = _1274 == _2724;
    assign _3009 = _2988 ? _3008 : _2994;
    assign _87 = _3009;
    always @(posedge _432) begin
        if (_430)
            _2992 <= _714;
        else
            _2992 <= _87;
    end
    assign _3183 = f_watch[1:1];
    assign _3182 = f_changed[1:1];
    assign _3184 = _3182 & _3183;
    assign _3186 = _3184 ? _2992 : _714;
    assign _3192 = _3186 < _3191;
    assign _3193 = _3192 ? _3191 : _3186;
    assign _3027 = _3014 + _755;
    assign _3023 = _3014 == _2465;
    assign _3024 = ~ _3023;
    assign _3021 = f_changed[2:2];
    assign _3025 = _3021 & _3024;
    assign _3028 = _3025 ? _3027 : _3014;
    assign _3018 = f_changed[2:2];
    assign _3019 = ~ _3018;
    assign _3017 = f_chg_now[2:2];
    assign _3020 = _3017 & _3019;
    assign _3030 = _3020 ? _755 : _3028;
    assign _3011 = _1274 == _2725;
    assign _3016 = _3011 ? _714 : _3014;
    assign _3010 = _1274 == _2724;
    assign _3031 = _3010 ? _3030 : _3016;
    assign _88 = _3031;
    always @(posedge _432) begin
        if (_430)
            _3014 <= _714;
        else
            _3014 <= _88;
    end
    assign _3176 = f_watch[2:2];
    assign _3175 = f_changed[2:2];
    assign _3177 = _3175 & _3176;
    assign _3179 = _3177 ? _3014 : _714;
    assign _3049 = _3036 + _755;
    assign _3045 = _3036 == _2465;
    assign _3046 = ~ _3045;
    assign _3043 = f_changed[3:3];
    assign _3047 = _3043 & _3046;
    assign _3050 = _3047 ? _3049 : _3036;
    assign _3040 = f_changed[3:3];
    assign _3041 = ~ _3040;
    assign _3039 = f_chg_now[3:3];
    assign _3042 = _3039 & _3041;
    assign _3052 = _3042 ? _755 : _3050;
    assign _3033 = _1274 == _2725;
    assign _3038 = _3033 ? _714 : _3036;
    assign _3032 = _1274 == _2724;
    assign _3053 = _3032 ? _3052 : _3038;
    assign _89 = _3053;
    always @(posedge _432) begin
        if (_430)
            _3036 <= _714;
        else
            _3036 <= _89;
    end
    assign _3171 = f_watch[3:3];
    assign _3170 = f_changed[3:3];
    assign _3172 = _3170 & _3171;
    assign _3174 = _3172 ? _3036 : _714;
    assign _3180 = _3174 < _3179;
    assign _3181 = _3180 ? _3179 : _3174;
    assign _3194 = _3181 < _3193;
    assign _3195 = _3194 ? _3193 : _3181;
    assign _3071 = _3058 + _755;
    assign _3067 = _3058 == _2465;
    assign _3068 = ~ _3067;
    assign _3065 = f_changed[4:4];
    assign _3069 = _3065 & _3068;
    assign _3072 = _3069 ? _3071 : _3058;
    assign _3062 = f_changed[4:4];
    assign _3063 = ~ _3062;
    assign _3061 = f_chg_now[4:4];
    assign _3064 = _3061 & _3063;
    assign _3074 = _3064 ? _755 : _3072;
    assign _3055 = _1274 == _2725;
    assign _3060 = _3055 ? _714 : _3058;
    assign _3054 = _1274 == _2724;
    assign _3075 = _3054 ? _3074 : _3060;
    assign _90 = _3075;
    always @(posedge _432) begin
        if (_430)
            _3058 <= _714;
        else
            _3058 <= _90;
    end
    assign _3162 = f_watch[4:4];
    assign _3161 = f_changed[4:4];
    assign _3163 = _3161 & _3162;
    assign _3165 = _3163 ? _3058 : _714;
    assign _3093 = _3080 + _755;
    assign _3089 = _3080 == _2465;
    assign _3090 = ~ _3089;
    assign _3087 = f_changed[5:5];
    assign _3091 = _3087 & _3090;
    assign _3094 = _3091 ? _3093 : _3080;
    assign _3084 = f_changed[5:5];
    assign _3085 = ~ _3084;
    assign _3083 = f_chg_now[5:5];
    assign _3086 = _3083 & _3085;
    assign _3096 = _3086 ? _755 : _3094;
    assign _3077 = _1274 == _2725;
    assign _3082 = _3077 ? _714 : _3080;
    assign _3076 = _1274 == _2724;
    assign _3097 = _3076 ? _3096 : _3082;
    assign _91 = _3097;
    always @(posedge _432) begin
        if (_430)
            _3080 <= _714;
        else
            _3080 <= _91;
    end
    assign _3157 = f_watch[5:5];
    assign _3156 = f_changed[5:5];
    assign _3158 = _3156 & _3157;
    assign _3160 = _3158 ? _3080 : _714;
    assign _3166 = _3160 < _3165;
    assign _3167 = _3166 ? _3165 : _3160;
    assign _3115 = _3102 + _755;
    assign _3111 = _3102 == _2465;
    assign _3112 = ~ _3111;
    assign _3109 = f_changed[6:6];
    assign _3113 = _3109 & _3112;
    assign _3116 = _3113 ? _3115 : _3102;
    assign _3106 = f_changed[6:6];
    assign _3107 = ~ _3106;
    assign _3105 = f_chg_now[6:6];
    assign _3108 = _3105 & _3107;
    assign _3118 = _3108 ? _755 : _3116;
    assign _3099 = _1274 == _2725;
    assign _3104 = _3099 ? _714 : _3102;
    assign _3098 = _1274 == _2724;
    assign _3119 = _3098 ? _3118 : _3104;
    assign _92 = _3119;
    always @(posedge _432) begin
        if (_430)
            _3102 <= _714;
        else
            _3102 <= _92;
    end
    assign _3150 = f_watch[6:6];
    assign _3149 = f_changed[6:6];
    assign _3151 = _3149 & _3150;
    assign _3153 = _3151 ? _3102 : _714;
    assign _3137 = _3124 + _755;
    assign _3133 = _3124 == _2465;
    assign _3134 = ~ _3133;
    assign _3131 = f_changed[7:7];
    assign _3135 = _3131 & _3134;
    assign _3138 = _3135 ? _3137 : _3124;
    assign _3128 = f_changed[7:7];
    assign _3129 = ~ _3128;
    assign _3127 = f_chg_now[7:7];
    assign _3130 = _3127 & _3129;
    assign _3140 = _3130 ? _755 : _3138;
    assign _3121 = _1274 == _2725;
    assign _3126 = _3121 ? _714 : _3124;
    assign _3120 = _1274 == _2724;
    assign _3141 = _3120 ? _3140 : _3126;
    assign _93 = _3141;
    always @(posedge _432) begin
        if (_430)
            _3124 <= _714;
        else
            _3124 <= _93;
    end
    assign _3145 = f_watch[7:7];
    assign _3144 = f_changed[7:7];
    assign _3146 = _3144 & _3145;
    assign _3148 = _3146 ? _3124 : _714;
    assign _3154 = _3148 < _3153;
    assign _3155 = _3154 ? _3153 : _3148;
    assign _3168 = _3155 < _3167;
    assign _3169 = _3168 ? _3167 : _3155;
    assign _3196 = _3169 < _3195;
    assign _3197 = _3196 ? _3195 : _3169;
    assign _3198 = f_unexp_now ? _3197 : _714;
    assign _3247 = f_amb_now ? _3246 : _3198;
    assign _3142 = ts_reg[2:0];
    assign _3248 = _3142 < _3247;
    assign _3250 = _3248 ? ts_hi_m1 : _3249;
    assign _3252 = { _3250,
                     _3251 };
    assign _3256 = { _3252,
                     _1296,
                     _3255,
                     _1331 };
    always @(posedge _432) begin
        if (_430)
            _3259 <= _3321;
        else
            _3259 <= _3256;
    end
    assign _94 = _3259;
    always @(posedge _432) begin
        if (_430)
            _3283 <= _3321;
        else
            if (_3282)
                _3283 <= _94;
    end
    assign _3276 = _3274 + _755;
    assign _2663 = 4'b0000;
    assign _3265 = 4'b0001;
    assign _3266 = _95 + _3265;
    assign _3264 = _95 - _3265;
    assign _3267 = _2778 ? _3266 : _3264;
    assign _2312 = 4'b1000;
    assign _2313 = _95 == _2312;
    assign _2777 = ~ _2313;
    assign _2778 = _295 & _2777;
    assign _3262 = _2778 ^ _3261;
    assign _3268 = _3262 ? _3267 : _95;
    always @(posedge _432) begin
        if (_430)
            _3271 <= _2663;
        else
            _3271 <= _3268;
    end
    assign _95 = _3271;
    assign _2664 = _95 == _2663;
    assign _3260 = ~ _2664;
    assign _97 = host_vlog_pop;
    assign _3261 = _97 & _3260;
    assign _3277 = _3261 ? _3276 : _3274;
    assign _98 = _3277;
    always @(posedge _432) begin
        if (_430)
            _3274 <= _714;
        else
            _3274 <= _98;
    end
    always @* begin
        case (_3274)
        0:
            _3326 <= _3283;
        1:
            _3326 <= _3289;
        2:
            _3326 <= _3295;
        3:
            _3326 <= _3301;
        4:
            _3326 <= _3307;
        5:
            _3326 <= _3313;
        6:
            _3326 <= _3319;
        default:
            _3326 <= _3325;
        endcase
    end
    assign _3538 = 5'b11111;
    assign _3539 = _101 == _3538;
    assign _3540 = _3332 & _3539;
    always @(posedge _432) begin
        if (_430)
            _3541 <= _477;
        else
            if (_3540)
                _3541 <= _298;
    end
    assign _3532 = 5'b11110;
    assign _3533 = _101 == _3532;
    assign _3534 = _3332 & _3533;
    always @(posedge _432) begin
        if (_430)
            _3535 <= _477;
        else
            if (_3534)
                _3535 <= _298;
    end
    assign _3526 = 5'b11101;
    assign _3527 = _101 == _3526;
    assign _3528 = _3332 & _3527;
    always @(posedge _432) begin
        if (_430)
            _3529 <= _477;
        else
            if (_3528)
                _3529 <= _298;
    end
    assign _3520 = 5'b11100;
    assign _3521 = _101 == _3520;
    assign _3522 = _3332 & _3521;
    always @(posedge _432) begin
        if (_430)
            _3523 <= _477;
        else
            if (_3522)
                _3523 <= _298;
    end
    assign _3514 = 5'b11011;
    assign _3515 = _101 == _3514;
    assign _3516 = _3332 & _3515;
    always @(posedge _432) begin
        if (_430)
            _3517 <= _477;
        else
            if (_3516)
                _3517 <= _298;
    end
    assign _3508 = 5'b11010;
    assign _3509 = _101 == _3508;
    assign _3510 = _3332 & _3509;
    always @(posedge _432) begin
        if (_430)
            _3511 <= _477;
        else
            if (_3510)
                _3511 <= _298;
    end
    assign _3502 = 5'b11001;
    assign _3503 = _101 == _3502;
    assign _3504 = _3332 & _3503;
    always @(posedge _432) begin
        if (_430)
            _3505 <= _477;
        else
            if (_3504)
                _3505 <= _298;
    end
    assign _3496 = 5'b11000;
    assign _3497 = _101 == _3496;
    assign _3498 = _3332 & _3497;
    always @(posedge _432) begin
        if (_430)
            _3499 <= _477;
        else
            if (_3498)
                _3499 <= _298;
    end
    assign _3490 = 5'b10111;
    assign _3491 = _101 == _3490;
    assign _3492 = _3332 & _3491;
    always @(posedge _432) begin
        if (_430)
            _3493 <= _477;
        else
            if (_3492)
                _3493 <= _298;
    end
    assign _3484 = 5'b10110;
    assign _3485 = _101 == _3484;
    assign _3486 = _3332 & _3485;
    always @(posedge _432) begin
        if (_430)
            _3487 <= _477;
        else
            if (_3486)
                _3487 <= _298;
    end
    assign _3478 = 5'b10101;
    assign _3479 = _101 == _3478;
    assign _3480 = _3332 & _3479;
    always @(posedge _432) begin
        if (_430)
            _3481 <= _477;
        else
            if (_3480)
                _3481 <= _298;
    end
    assign _3472 = 5'b10100;
    assign _3473 = _101 == _3472;
    assign _3474 = _3332 & _3473;
    always @(posedge _432) begin
        if (_430)
            _3475 <= _477;
        else
            if (_3474)
                _3475 <= _298;
    end
    assign _3466 = 5'b10011;
    assign _3467 = _101 == _3466;
    assign _3468 = _3332 & _3467;
    always @(posedge _432) begin
        if (_430)
            _3469 <= _477;
        else
            if (_3468)
                _3469 <= _298;
    end
    assign _3460 = 5'b10010;
    assign _3461 = _101 == _3460;
    assign _3462 = _3332 & _3461;
    always @(posedge _432) begin
        if (_430)
            _3463 <= _477;
        else
            if (_3462)
                _3463 <= _298;
    end
    assign _3454 = 5'b10001;
    assign _3455 = _101 == _3454;
    assign _3456 = _3332 & _3455;
    always @(posedge _432) begin
        if (_430)
            _3457 <= _477;
        else
            if (_3456)
                _3457 <= _298;
    end
    assign _3448 = 5'b10000;
    assign _3449 = _101 == _3448;
    assign _3450 = _3332 & _3449;
    always @(posedge _432) begin
        if (_430)
            _3451 <= _477;
        else
            if (_3450)
                _3451 <= _298;
    end
    assign _3442 = 5'b01111;
    assign _3443 = _101 == _3442;
    assign _3444 = _3332 & _3443;
    always @(posedge _432) begin
        if (_430)
            _3445 <= _477;
        else
            if (_3444)
                _3445 <= _298;
    end
    assign _3436 = 5'b01110;
    assign _3437 = _101 == _3436;
    assign _3438 = _3332 & _3437;
    always @(posedge _432) begin
        if (_430)
            _3439 <= _477;
        else
            if (_3438)
                _3439 <= _298;
    end
    assign _3430 = 5'b01101;
    assign _3431 = _101 == _3430;
    assign _3432 = _3332 & _3431;
    always @(posedge _432) begin
        if (_430)
            _3433 <= _477;
        else
            if (_3432)
                _3433 <= _298;
    end
    assign _3424 = 5'b01100;
    assign _3425 = _101 == _3424;
    assign _3426 = _3332 & _3425;
    always @(posedge _432) begin
        if (_430)
            _3427 <= _477;
        else
            if (_3426)
                _3427 <= _298;
    end
    assign _3418 = 5'b01011;
    assign _3419 = _101 == _3418;
    assign _3420 = _3332 & _3419;
    always @(posedge _432) begin
        if (_430)
            _3421 <= _477;
        else
            if (_3420)
                _3421 <= _298;
    end
    assign _3412 = 5'b01010;
    assign _3413 = _101 == _3412;
    assign _3414 = _3332 & _3413;
    always @(posedge _432) begin
        if (_430)
            _3415 <= _477;
        else
            if (_3414)
                _3415 <= _298;
    end
    assign _3406 = 5'b01001;
    assign _3407 = _101 == _3406;
    assign _3408 = _3332 & _3407;
    always @(posedge _432) begin
        if (_430)
            _3409 <= _477;
        else
            if (_3408)
                _3409 <= _298;
    end
    assign _3400 = 5'b01000;
    assign _3401 = _101 == _3400;
    assign _3402 = _3332 & _3401;
    always @(posedge _432) begin
        if (_430)
            _3403 <= _477;
        else
            if (_3402)
                _3403 <= _298;
    end
    assign _3394 = 5'b00111;
    assign _3395 = _101 == _3394;
    assign _3396 = _3332 & _3395;
    always @(posedge _432) begin
        if (_430)
            _3397 <= _477;
        else
            if (_3396)
                _3397 <= _298;
    end
    assign _3388 = 5'b00110;
    assign _3389 = _101 == _3388;
    assign _3390 = _3332 & _3389;
    always @(posedge _432) begin
        if (_430)
            _3391 <= _477;
        else
            if (_3390)
                _3391 <= _298;
    end
    assign _3382 = 5'b00101;
    assign _3383 = _101 == _3382;
    assign _3384 = _3332 & _3383;
    always @(posedge _432) begin
        if (_430)
            _3385 <= _477;
        else
            if (_3384)
                _3385 <= _298;
    end
    assign _3376 = 5'b00100;
    assign _3377 = _101 == _3376;
    assign _3378 = _3332 & _3377;
    always @(posedge _432) begin
        if (_430)
            _3379 <= _477;
        else
            if (_3378)
                _3379 <= _298;
    end
    assign _3370 = 5'b00011;
    assign _3371 = _101 == _3370;
    assign _3372 = _3332 & _3371;
    always @(posedge _432) begin
        if (_430)
            _3373 <= _477;
        else
            if (_3372)
                _3373 <= _298;
    end
    assign _3364 = 5'b00010;
    assign _3365 = _101 == _3364;
    assign _3366 = _3332 & _3365;
    always @(posedge _432) begin
        if (_430)
            _3367 <= _477;
        else
            if (_3366)
                _3367 <= _298;
    end
    assign _3359 = _101 == _2653;
    assign _3360 = _3332 & _3359;
    always @(posedge _432) begin
        if (_430)
            _3361 <= _477;
        else
            if (_3360)
                _3361 <= _298;
    end
    assign _3339 = f_rx_rc[4:0];
    assign _3340 = _3338 + _3339;
    assign _3334 = _101 + _2653;
    assign _3335 = _3332 ? _3334 : _101;
    assign _3341 = _296 ? _3340 : _3335;
    always @(posedge _432) begin
        if (_430)
            _3344 <= _2651;
        else
            _3344 <= _3341;
    end
    assign _101 = _3344;
    assign _3353 = _101 == _2651;
    assign _3354 = _3332 & _3353;
    always @(posedge _432) begin
        if (_430)
            _3355 <= _477;
        else
            if (_3354)
                _3355 <= _298;
    end
    assign _3348 = _3338 + _2653;
    assign _3349 = _3346 ? _3348 : _3338;
    assign _102 = _3349;
    always @(posedge _432) begin
        if (_430)
            _3338 <= _2651;
        else
            _3338 <= _102;
    end
    always @* begin
        case (_3338)
        0:
            _3542 <= _3355;
        1:
            _3542 <= _3361;
        2:
            _3542 <= _3367;
        3:
            _3542 <= _3373;
        4:
            _3542 <= _3379;
        5:
            _3542 <= _3385;
        6:
            _3542 <= _3391;
        7:
            _3542 <= _3397;
        8:
            _3542 <= _3403;
        9:
            _3542 <= _3409;
        10:
            _3542 <= _3415;
        11:
            _3542 <= _3421;
        12:
            _3542 <= _3427;
        13:
            _3542 <= _3433;
        14:
            _3542 <= _3439;
        15:
            _3542 <= _3445;
        16:
            _3542 <= _3451;
        17:
            _3542 <= _3457;
        18:
            _3542 <= _3463;
        19:
            _3542 <= _3469;
        20:
            _3542 <= _3475;
        21:
            _3542 <= _3481;
        22:
            _3542 <= _3487;
        23:
            _3542 <= _3493;
        24:
            _3542 <= _3499;
        25:
            _3542 <= _3505;
        26:
            _3542 <= _3511;
        27:
            _3542 <= _3517;
        28:
            _3542 <= _3523;
        29:
            _3542 <= _3529;
        30:
            _3542 <= _3535;
        default:
            _3542 <= _3541;
        endcase
    end
    assign _3543 = 32'b00000000000000000000000000000001;
    assign _3544 = ts_reg + _3543;
    assign _106 = _3544;
    always @(posedge _432) begin
        if (_430)
            ts_reg <= _2768;
        else
            ts_reg <= _106;
    end
    assign _3546 = 2'b00;
    assign _3253 = { _2628,
                     f_unexp_now };
    assign _3255 = f_amb_now ? _3546 : _3253;
    always @(posedge _432) begin
        if (_430)
            _3547 <= _3546;
        else
            _3547 <= _3255;
    end
    always @(posedge _432) begin
        if (_430)
            _3550 <= _2403;
        else
            _3550 <= f_viol_now;
    end
    always @(posedge _432) begin
        if (_430)
            _3553 <= _3546;
        else
            _3553 <= f_winner;
    end
    always @(posedge _432) begin
        if (_430)
            _3556 <= _2403;
        else
            _3556 <= _2250;
    end
    assign _3557 = _1434[60:60];
    assign _3558 = f_in_eval & _3557;
    assign _3559 = ~ _2420;
    assign _3710 = _119 & _3709;
    assign _3711 = ~ _3710;
    assign _3584 = _2358[23:16];
    assign _3583 = _1434[23:16];
    assign _3585 = _1298 ? _3584 : _3583;
    assign _3581 = _1802[86:79];
    assign _3580 = _1796[86:79];
    assign _3579 = _1790[86:79];
    assign _3578 = _1327[86:79];
    always @* begin
        case (f_winner)
        0:
            _3582 <= _3578;
        1:
            _3582 <= _3579;
        2:
            _3582 <= _3580;
        default:
            _3582 <= _3581;
        endcase
    end
    assign _3586 = f_entry_now ? _3585 : _3582;
    assign _3587 = _3586 & f_a_mask;
    assign _3576 = ~ f_a_mask;
    assign _3577 = f_poe & _3576;
    assign _3588 = _3577 | _3587;
    assign _3628 = _3588 | _3627;
    assign _3629 = _3563 ? _3628 : f_poe;
    assign _3631 = _444 ? _477 : _3629;
    assign _3633 = _2498 ? _477 : _3631;
    assign _116 = _3633;
    always @(posedge _432) begin
        if (_430)
            f_poe <= _477;
        else
            f_poe <= _116;
    end
    assign _3712 = f_poe & _3711;
    assign _119 = host_open_drain;
    assign _6321 = ~ _119;
    assign _3707 = f_lane1_out & _3701;
    assign _3706 = ~ f_lane1_out;
    assign _3704 = ~ f_lane0_out;
    assign _3705 = _3704 & _3701;
    assign _3703 = f_lane0_out & _3701;
    assign _3702 = ~ f_lane0_out;
    assign _3701 = f_pout[0:0];
    assign _3700 = _454[2:0];
    always @* begin
        case (_3700)
        0:
            _3708 <= _3701;
        1:
            _3708 <= f_lane0_out;
        2:
            _3708 <= _3702;
        3:
            _3708 <= _3703;
        4:
            _3708 <= _3705;
        5:
            _3708 <= f_lane1_out;
        6:
            _3708 <= _3706;
        default:
            _3708 <= _3707;
        endcase
    end
    assign _3698 = f_lane1_out & _3692;
    assign _3697 = ~ f_lane1_out;
    assign _3695 = ~ f_lane0_out;
    assign _3696 = _3695 & _3692;
    assign _3694 = f_lane0_out & _3692;
    assign _3693 = ~ f_lane0_out;
    assign _3692 = f_pout[1:1];
    assign _3691 = _454[5:3];
    always @* begin
        case (_3691)
        0:
            _3699 <= _3692;
        1:
            _3699 <= f_lane0_out;
        2:
            _3699 <= _3693;
        3:
            _3699 <= _3694;
        4:
            _3699 <= _3696;
        5:
            _3699 <= f_lane1_out;
        6:
            _3699 <= _3697;
        default:
            _3699 <= _3698;
        endcase
    end
    assign _3689 = f_lane1_out & _3683;
    assign _3688 = ~ f_lane1_out;
    assign _3686 = ~ f_lane0_out;
    assign _3687 = _3686 & _3683;
    assign _3685 = f_lane0_out & _3683;
    assign _3684 = ~ f_lane0_out;
    assign _3683 = f_pout[2:2];
    assign _3682 = _454[8:6];
    always @* begin
        case (_3682)
        0:
            _3690 <= _3683;
        1:
            _3690 <= f_lane0_out;
        2:
            _3690 <= _3684;
        3:
            _3690 <= _3685;
        4:
            _3690 <= _3687;
        5:
            _3690 <= f_lane1_out;
        6:
            _3690 <= _3688;
        default:
            _3690 <= _3689;
        endcase
    end
    assign _3680 = f_lane1_out & _3674;
    assign _3679 = ~ f_lane1_out;
    assign _3677 = ~ f_lane0_out;
    assign _3678 = _3677 & _3674;
    assign _3676 = f_lane0_out & _3674;
    assign _3675 = ~ f_lane0_out;
    assign _3674 = f_pout[3:3];
    assign _3673 = _454[11:9];
    always @* begin
        case (_3673)
        0:
            _3681 <= _3674;
        1:
            _3681 <= f_lane0_out;
        2:
            _3681 <= _3675;
        3:
            _3681 <= _3676;
        4:
            _3681 <= _3678;
        5:
            _3681 <= f_lane1_out;
        6:
            _3681 <= _3679;
        default:
            _3681 <= _3680;
        endcase
    end
    assign _3671 = f_lane1_out & _3665;
    assign _3670 = ~ f_lane1_out;
    assign _3668 = ~ f_lane0_out;
    assign _3669 = _3668 & _3665;
    assign _3667 = f_lane0_out & _3665;
    assign _3666 = ~ f_lane0_out;
    assign _3665 = f_pout[4:4];
    assign _3664 = _454[14:12];
    always @* begin
        case (_3664)
        0:
            _3672 <= _3665;
        1:
            _3672 <= f_lane0_out;
        2:
            _3672 <= _3666;
        3:
            _3672 <= _3667;
        4:
            _3672 <= _3669;
        5:
            _3672 <= f_lane1_out;
        6:
            _3672 <= _3670;
        default:
            _3672 <= _3671;
        endcase
    end
    assign _3662 = f_lane1_out & _3656;
    assign _3661 = ~ f_lane1_out;
    assign _3659 = ~ f_lane0_out;
    assign _3660 = _3659 & _3656;
    assign _3658 = f_lane0_out & _3656;
    assign _3657 = ~ f_lane0_out;
    assign _3656 = f_pout[5:5];
    assign _3655 = _454[17:15];
    always @* begin
        case (_3655)
        0:
            _3663 <= _3656;
        1:
            _3663 <= f_lane0_out;
        2:
            _3663 <= _3657;
        3:
            _3663 <= _3658;
        4:
            _3663 <= _3660;
        5:
            _3663 <= f_lane1_out;
        6:
            _3663 <= _3661;
        default:
            _3663 <= _3662;
        endcase
    end
    assign _3653 = f_lane1_out & _3647;
    assign _3652 = ~ f_lane1_out;
    assign _3650 = ~ f_lane0_out;
    assign _3651 = _3650 & _3647;
    assign _3649 = f_lane0_out & _3647;
    assign _3648 = ~ f_lane0_out;
    assign _3647 = f_pout[6:6];
    assign _3646 = _454[20:18];
    always @* begin
        case (_3646)
        0:
            _3654 <= _3647;
        1:
            _3654 <= f_lane0_out;
        2:
            _3654 <= _3648;
        3:
            _3654 <= _3649;
        4:
            _3654 <= _3651;
        5:
            _3654 <= f_lane1_out;
        6:
            _3654 <= _3652;
        default:
            _3654 <= _3653;
        endcase
    end
    assign _3644 = f_lane1_out & _3638;
    assign _3643 = ~ f_lane1_out;
    assign _3641 = ~ f_lane0_out;
    assign _3642 = _3641 & _3638;
    assign _3640 = f_lane0_out & _3638;
    assign _3639 = ~ f_lane0_out;
    assign _6312 = _6311[3:0];
    assign _6314 = { _6312,
                     _2663 };
    assign _6308 = _6307[5:0];
    assign _6310 = { _6308,
                     _3546 };
    assign _6304 = f_tx_sr[6:0];
    assign _6306 = { _6304,
                     _2403 };
    assign _6303 = f_w_tx_pin[0:0];
    assign _6307 = _6303 ? _6306 : f_tx_sr;
    assign _6302 = f_w_tx_pin[1:1];
    assign _6311 = _6302 ? _6310 : _6307;
    assign _6301 = f_w_tx_pin[2:2];
    assign _6315 = _6301 ? _6314 : _6311;
    assign _6316 = _6315 & _3627;
    assign _3623 = _3622[3:0];
    assign _3625 = { _3623,
                     _2663 };
    assign _3619 = _3618[5:0];
    assign _3621 = { _3619,
                     _3546 };
    assign _3615 = _3614[6:0];
    assign _3617 = { _3615,
                     _2403 };
    assign _3612 = 8'b00001111;
    assign _3611 = 8'b00000011;
    always @* begin
        case (_3609)
        0:
            _3614 <= _1146;
        1:
            _3614 <= _3611;
        2:
            _3614 <= _3612;
        default:
            _3614 <= _1142;
        endcase
    end
    assign _3604 = f_w_tx_pin[0:0];
    assign _3618 = _3604 ? _3617 : _3614;
    assign _3603 = f_w_tx_pin[1:1];
    assign _3622 = _3603 ? _3621 : _3618;
    assign _3602 = f_w_tx_pin[2:2];
    assign _3626 = _3602 ? _3625 : _3622;
    assign _3589 = ~ f_entry_now;
    assign f_a_tx_en = _3589 & _3594;
    assign _3627 = f_a_tx_en ? _3626 : _477;
    assign _6299 = ~ _3627;
    assign _6294 = _2358[15:8];
    assign _6293 = _1434[15:8];
    assign _6295 = _1298 ? _6294 : _6293;
    assign _6291 = _1802[78:71];
    assign _6290 = _1796[78:71];
    assign _6289 = _1790[78:71];
    assign _6288 = _1327[78:71];
    always @* begin
        case (f_winner)
        0:
            _6292 <= _6288;
        1:
            _6292 <= _6289;
        2:
            _6292 <= _6290;
        default:
            _6292 <= _6291;
        endcase
    end
    assign _6296 = f_entry_now ? _6295 : _6292;
    assign _6297 = _6296 & f_a_mask;
    assign _3573 = _2358[7:0];
    assign _3572 = _1434[7:0];
    assign _3574 = _1298 ? _3573 : _3572;
    assign _3570 = _1802[70:63];
    assign _3569 = _1796[70:63];
    assign _3568 = _1790[70:63];
    assign _3567 = _1327[70:63];
    always @* begin
        case (f_winner)
        0:
            _3571 <= _3567;
        1:
            _3571 <= _3568;
        2:
            _3571 <= _3569;
        default:
            _3571 <= _3570;
        endcase
    end
    assign f_a_mask = f_entry_now ? _3574 : _3571;
    assign _6286 = ~ f_a_mask;
    assign _6287 = f_pout & _6286;
    assign _6298 = _6287 | _6297;
    assign _6300 = _6298 & _6299;
    assign _6317 = _6300 | _6316;
    assign _3561 = _1731 == _3546;
    assign f_drive = _3561 | _1733;
    assign _3563 = f_act_en & f_drive;
    assign _6318 = _3563 ? _6317 : f_pout;
    assign _2441 = { gnd,
                     _434 };
    assign _2442 = _2441 < _459;
    assign _2439 = { gnd,
                     _127 };
    assign _2440 = _2439 < _459;
    assign _2443 = _2440 & _2442;
    assign _121 = host_crc_expect;
    assign _6279 = 32'b11111111111111111111111111111111;
    assign _3827 = 32'b11101101101110001000001100100000;
    assign _3825 = _3819[31:1];
    assign _3826 = { _2403,
                     _3825 };
    assign _3828 = _3826 ^ _3827;
    assign _3822 = _3819[31:1];
    assign _3823 = { _2403,
                     _3822 };
    assign _3815 = _3809[31:1];
    assign _3816 = { _2403,
                     _3815 };
    assign _3818 = _3816 ^ _3827;
    assign _3812 = _3809[31:1];
    assign _3813 = { _2403,
                     _3812 };
    assign _3805 = _3799[31:1];
    assign _3806 = { _2403,
                     _3805 };
    assign _3808 = _3806 ^ _3827;
    assign _3802 = _3799[31:1];
    assign _3803 = { _2403,
                     _3802 };
    assign _3795 = _3789[31:1];
    assign _3796 = { _2403,
                     _3795 };
    assign _3798 = _3796 ^ _3827;
    assign _3792 = _3789[31:1];
    assign _3793 = { _2403,
                     _3792 };
    assign _3785 = _3779[31:1];
    assign _3786 = { _2403,
                     _3785 };
    assign _3788 = _3786 ^ _3827;
    assign _3782 = _3779[31:1];
    assign _3783 = { _2403,
                     _3782 };
    assign _3775 = _3769[31:1];
    assign _3776 = { _2403,
                     _3775 };
    assign _3778 = _3776 ^ _3827;
    assign _3772 = _3769[31:1];
    assign _3773 = { _2403,
                     _3772 };
    assign _3765 = _3759[31:1];
    assign _3766 = { _2403,
                     _3765 };
    assign _3768 = _3766 ^ _3827;
    assign _3762 = _3759[31:1];
    assign _3763 = { _2403,
                     _3762 };
    assign _3755 = _3749[31:1];
    assign _3756 = { _2403,
                     _3755 };
    assign _3758 = _3756 ^ _3827;
    assign _3752 = _3749[31:1];
    assign _3753 = { _2403,
                     _3752 };
    assign _3746 = _250[127:120];
    assign _3745 = _250[119:112];
    assign _3744 = _250[111:104];
    assign _3743 = _250[103:96];
    assign _3742 = _250[95:88];
    assign _3741 = _250[87:80];
    assign _3740 = _250[79:72];
    assign _3739 = _250[71:64];
    assign _3738 = _250[63:56];
    assign _3737 = _250[55:48];
    assign _3736 = _250[47:40];
    assign _3735 = _250[39:32];
    assign _3734 = _250[31:24];
    assign _3733 = _250[23:16];
    assign _3732 = _250[15:8];
    assign _3731 = _250[7:0];
    assign _3728 = 13'b0000000000001;
    assign _3729 = f_sw_cnt - _3728;
    assign _3730 = _3729[3:0];
    always @* begin
        case (_3730)
        0:
            _3747 <= _3731;
        1:
            _3747 <= _3732;
        2:
            _3747 <= _3733;
        3:
            _3747 <= _3734;
        4:
            _3747 <= _3735;
        5:
            _3747 <= _3736;
        6:
            _3747 <= _3737;
        7:
            _3747 <= _3738;
        8:
            _3747 <= _3739;
        9:
            _3747 <= _3740;
        10:
            _3747 <= _3741;
        11:
            _3747 <= _3742;
        12:
            _3747 <= _3743;
        13:
            _3747 <= _3744;
        14:
            _3747 <= _3745;
        default:
            _3747 <= _3746;
        endcase
    end
    assign _3727 = 24'b000000000000000000000000;
    assign _3748 = { _3727,
                     _3747 };
    assign _3725 = f_sw_cnt == _2695;
    assign _3726 = ~ _3725;
    assign _3830 = _3726 ? _3829 : _3720;
    assign _3720 = _3715 ? _6279 : _3718;
    assign _3831 = f_sweeping ? _3830 : _3720;
    assign _122 = _3831;
    always @(posedge _432) begin
        if (_430)
            _3718 <= _6279;
        else
            _3718 <= _122;
    end
    assign _3749 = _3718 ^ _3748;
    assign _3750 = _3749[0:0];
    assign _3759 = _3750 ? _3758 : _3753;
    assign _3760 = _3759[0:0];
    assign _3769 = _3760 ? _3768 : _3763;
    assign _3770 = _3769[0:0];
    assign _3779 = _3770 ? _3778 : _3773;
    assign _3780 = _3779[0:0];
    assign _3789 = _3780 ? _3788 : _3783;
    assign _3790 = _3789[0:0];
    assign _3799 = _3790 ? _3798 : _3793;
    assign _3800 = _3799[0:0];
    assign _3809 = _3800 ? _3808 : _3803;
    assign _3810 = _3809[0:0];
    assign _3819 = _3810 ? _3818 : _3813;
    assign _3820 = _3819[0:0];
    assign _3829 = _3820 ? _3828 : _3823;
    assign _6280 = _3829 ^ _6279;
    assign f_sw_match = _6280 == _121;
    assign _6282 = f_sw_last ? f_sw_match : _6278;
    assign _6284 = _6266 ? _2403 : _6282;
    assign _6273 = f_store_we | _124;
    assign _6274 = _6273 | f_spec_we;
    assign _6276 = _6274 ? _2403 : f_image_valid;
    assign _6278 = _3715 ? _2403 : _6276;
    assign f_sw_last = f_sw_cnt == _2457;
    assign _6269 = f_sw_last ? _2403 : _6262;
    assign _124 = host_crc_expect_we;
    assign _6263 = _451 | _418;
    assign _6264 = _6263 | _124;
    assign _6265 = _6264 | f_spec_we;
    assign _6266 = f_sweeping & _6265;
    assign _6271 = _6266 ? _2403 : _6269;
    assign _3714 = ~ f_sweeping;
    assign _6255 = f_entry_now ? _2725 : _1274;
    assign _6251 = _6188 ? _2724 : _1274;
    assign _2640 = 2'b11;
    assign _6242 = f_policy == _2640;
    assign _6244 = _6242 ? _3546 : _1274;
    assign _6241 = f_policy == _2725;
    assign _6246 = _6241 ? _2724 : _6244;
    assign _6240 = f_policy == _3546;
    assign _6248 = _6240 ? _3546 : _6246;
    assign _6249 = f_viol_now ? _6248 : _1274;
    assign _2245 = f_chgmask3 & f_multi_eff;
    assign _2247 = _2245 == _477;
    assign _2238 = _2190 == _2677;
    assign _2233 = 16'b0000000000000000;
    assign _2234 = _2190 == _2233;
    assign _2235 = _2234 & _2215;
    assign _2232 = _2126 == _2186;
    assign _2236 = _2232 | _2235;
    assign _2239 = _2125 ? _2238 : _2236;
    assign _2229 = _1760[3:0];
    assign _2231 = _2229 == _2663;
    assign _2240 = _2231 | _2239;
    assign _2227 = _2190 == _2677;
    assign _2223 = _2190 == _2233;
    assign _2224 = _2223 & _2215;
    assign _2221 = _2126 == _2186;
    assign _2225 = _2221 | _2224;
    assign _2228 = _2125 ? _2227 : _2225;
    assign _2219 = _2177 == _2677;
    assign _2214 = { _2695,
                     f_adjage3 };
    assign _2215 = _2123 < _2214;
    assign _2209 = _2177 == _2233;
    assign _2216 = _2209 & _2215;
    assign _2207 = _2126 == _2174;
    assign _2217 = _2207 | _2216;
    assign _2220 = _2125 ? _2219 : _2217;
    assign _2206 = _1802[104:103];
    always @* begin
        case (_2206)
        0:
            _2241 <= vdd;
        1:
            _2241 <= _2220;
        2:
            _2241 <= _2228;
        default:
            _2241 <= _2240;
        endcase
    end
    assign _2205 = ~ _1733;
    assign _2242 = _2205 | _2241;
    assign _2190 = _1802[57:42];
    assign _2192 = _2190 == _2677;
    assign _2185 = 17'b00000000000000000;
    assign _2181 = _2127[57:42];
    assign _2182 = { gnd,
                     _2181 };
    assign _2183 = _2182 + _2170;
    always @(posedge _432) begin
        if (_430)
            _2186 <= _2185;
        else
            _2186 <= _2183;
    end
    assign _2187 = _2186 < _2126;
    assign _2188 = ~ _2187;
    assign _2177 = _1802[41:26];
    assign _2179 = _2177 == _2233;
    assign _2130 = 14'b00000000000000;
    assign _2170 = { _2130,
                     _2169 };
    assign _2128 = _2127[41:26];
    assign _2129 = { gnd,
                     _2128 };
    assign _2171 = _2129 + _2170;
    always @(posedge _432) begin
        if (_430)
            _2174 <= _2185;
        else
            _2174 <= _2171;
    end
    assign _2126 = { gnd,
                     _2123 };
    assign _2175 = _2126 < _2174;
    assign _2176 = ~ _2175;
    assign _2180 = _2176 | _2179;
    assign _2189 = _2180 & _2188;
    assign _2122 = _1802[25:24];
    always @* begin
        case (_2122)
        0:
            _2123 <= f_clk0;
        1:
            _2123 <= _1367;
        2:
            _2123 <= _1370;
        default:
            _2123 <= _1370;
        endcase
    end
    assign _2125 = _2123 == _2677;
    assign _2193 = _2125 ? _2192 : _2189;
    assign _2116 = f_changed_all & f_chgmask3;
    assign _2118 = _2116 == _477;
    assign _2119 = ~ _2118;
    assign _2115 = f_chgmask3 == _477;
    assign _2120 = _2115 | _2119;
    assign _2109 = _1802[7:0];
    assign _2107 = _1802[15:8];
    assign _2108 = _1331 ^ _2107;
    assign _2110 = _2108 & _2109;
    assign _2112 = _2110 == _477;
    assign _2113 = f_valid3 & _2112;
    assign _2121 = _2113 & _2120;
    assign _2194 = _2121 & _2193;
    assign _2204 = _2194 & _2203;
    assign _2243 = _2204 & _2242;
    assign _2244 = f_in_eval & _2243;
    assign _2248 = _2244 & _2247;
    assign f_fire3 = _2248 & _1817;
    assign _1782 = f_chgmask0 & f_multi_eff;
    assign _1784 = _1782 == _477;
    assign _1770 = _1673 == _2677;
    assign _1766 = _1673 == _2233;
    assign _1767 = _1766 & _1744;
    assign _1764 = _1374 == _1669;
    assign _1768 = _1764 | _1767;
    assign _1771 = _1373 ? _1770 : _1768;
    assign _1761 = _1760[3:0];
    assign _1763 = _1761 == _2663;
    assign _1772 = _1763 | _1771;
    assign _1756 = _1673 == _2677;
    assign _1752 = _1673 == _2233;
    assign _1753 = _1752 & _1744;
    assign _1750 = _1374 == _1669;
    assign _1754 = _1750 | _1753;
    assign _1757 = _1373 ? _1756 : _1754;
    assign _1748 = _1660 == _2677;
    assign _1743 = { _2695,
                     f_adjage0 };
    assign _1744 = _1371 < _1743;
    assign _1738 = _1660 == _2233;
    assign _1745 = _1738 & _1744;
    assign _1736 = _1374 == _1657;
    assign _1746 = _1736 | _1745;
    assign _1749 = _1373 ? _1748 : _1746;
    assign _1735 = _1327[104:103];
    always @* begin
        case (_1735)
        0:
            _1773 <= vdd;
        1:
            _1773 <= _1749;
        2:
            _1773 <= _1757;
        default:
            _1773 <= _1772;
        endcase
    end
    assign _1734 = ~ _1733;
    assign _1774 = _1734 | _1773;
    assign _1673 = _1327[57:42];
    assign _1675 = _1673 == _2677;
    assign _1664 = _1412[57:42];
    assign _1665 = { gnd,
                     _1664 };
    assign _1666 = _1665 + _1653;
    always @(posedge _432) begin
        if (_430)
            _1669 <= _2185;
        else
            _1669 <= _1666;
    end
    assign _1670 = _1669 < _1374;
    assign _1671 = ~ _1670;
    assign _1660 = _1327[41:26];
    assign _1662 = _1660 == _2233;
    assign _1653 = { _2130,
                     _1652 };
    assign _1413 = _1412[41:26];
    assign _1414 = { gnd,
                     _1413 };
    assign _1654 = _1414 + _1653;
    always @(posedge _432) begin
        if (_430)
            _1657 <= _2185;
        else
            _1657 <= _1654;
    end
    assign _1374 = { gnd,
                     _1371 };
    assign _1658 = _1374 < _1657;
    assign _1659 = ~ _1658;
    assign _1663 = _1659 | _1662;
    assign _1672 = _1663 & _1671;
    assign _1361 = _1327[25:24];
    always @* begin
        case (_1361)
        0:
            _1371 <= f_clk0;
        1:
            _1371 <= _1367;
        2:
            _1371 <= _1370;
        default:
            _1371 <= _1370;
        endcase
    end
    assign _1373 = _1371 == _2677;
    assign _1676 = _1373 ? _1675 : _1672;
    assign _1355 = f_changed_all & f_chgmask0;
    assign _1357 = _1355 == _477;
    assign _1358 = ~ _1357;
    assign _1341 = f_chgmask0 == _477;
    assign _1359 = _1341 | _1358;
    assign _1334 = _1327[7:0];
    assign _1332 = _1327[15:8];
    assign _1333 = _1331 ^ _1332;
    assign _1335 = _1333 & _1334;
    assign _1337 = _1335 == _477;
    assign _1315 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    assign _6230 = f_beat_r == _717;
    assign _6231 = _6230 ? _250 : _1316;
    assign _6222 = f_beat_r + _755;
    assign _6224 = _1298 ? _714 : _6222;
    assign _6218 = _6188 ? _714 : f_beat_r;
    assign _6213 = f_policy == _2725;
    assign _6215 = _6213 ? _714 : f_beat_r;
    assign _2631 = f_changed_all & f_watch;
    assign _2633 = _2631 == _477;
    assign _2634 = ~ _2633;
    assign _2629 = ~ _2250;
    assign _2630 = f_in_eval & _2629;
    assign f_unexp_now = _2630 & _2634;
    assign _3835 = ~ f_amb_now;
    assign _3836 = _2628 & _3835;
    assign _3838 = _3836 ? _2405 : _3834;
    assign _3839 = _2250 ? _3834 : _3838;
    assign _3834 = f_act_en ? _2403 : _2626;
    assign _3832 = _1274 == _2725;
    assign _3840 = _3832 ? _3839 : _3834;
    assign _125 = _3840;
    always @(posedge _432) begin
        if (_430)
            _2626 <= _2403;
        else
            _2626 <= _125;
    end
    assign _2627 = ~ _2626;
    assign _6207 = { _2695,
                     _3881 };
    assign _6203 = 16'b0000000000000001;
    assign _6204 = f_clk0 + _6203;
    assign _6200 = f_clk0 == _2677;
    assign _6201 = ~ _6200;
    assign _6202 = f_tick & _6201;
    assign _6205 = _6202 ? _6204 : f_clk0;
    assign _6197 = f_a_rst[0:0];
    assign _1304 = f_pf_got == _2471;
    assign _1308 = _1304 & f_pf_infl;
    assign _1302 = f_pf_got[2:2];
    assign _1309 = _1302 | _1308;
    assign _1297 = f_pf_loc == _1296;
    assign _4016 = _4015 == f_pf_loc;
    assign _4017 = ~ _4016;
    assign _3993 = ~ f_pf_on;
    assign _4018 = _3993 | _4017;
    assign _1295 = 6'b000000;
    assign _127 = host_start_loc;
    assign _2101 = f_chgmask2 & f_multi_eff;
    assign _2103 = _2101 == _477;
    assign _2094 = _2046 == _2677;
    assign _2090 = _2046 == _2233;
    assign _2091 = _2090 & _2071;
    assign _2088 = _1982 == _2042;
    assign _2092 = _2088 | _2091;
    assign _2095 = _1981 ? _2094 : _2092;
    assign _2085 = _1760[3:0];
    assign _2087 = _2085 == _2663;
    assign _2096 = _2087 | _2095;
    assign _2083 = _2046 == _2677;
    assign _2079 = _2046 == _2233;
    assign _2080 = _2079 & _2071;
    assign _2077 = _1982 == _2042;
    assign _2081 = _2077 | _2080;
    assign _2084 = _1981 ? _2083 : _2081;
    assign _2075 = _2033 == _2677;
    assign _2070 = { _2695,
                     f_adjage2 };
    assign _2071 = _1979 < _2070;
    assign _2065 = _2033 == _2233;
    assign _2072 = _2065 & _2071;
    assign _2063 = _1982 == _2030;
    assign _2073 = _2063 | _2072;
    assign _2076 = _1981 ? _2075 : _2073;
    assign _2062 = _1796[104:103];
    always @* begin
        case (_2062)
        0:
            _2097 <= vdd;
        1:
            _2097 <= _2076;
        2:
            _2097 <= _2084;
        default:
            _2097 <= _2096;
        endcase
    end
    assign _2061 = ~ _1733;
    assign _2098 = _2061 | _2097;
    assign _2046 = _1796[57:42];
    assign _2048 = _2046 == _2677;
    assign _2037 = _1983[57:42];
    assign _2038 = { gnd,
                     _2037 };
    assign _2039 = _2038 + _2026;
    always @(posedge _432) begin
        if (_430)
            _2042 <= _2185;
        else
            _2042 <= _2039;
    end
    assign _2043 = _2042 < _1982;
    assign _2044 = ~ _2043;
    assign _2033 = _1796[41:26];
    assign _2035 = _2033 == _2233;
    assign _2026 = { _2130,
                     _2025 };
    assign _1984 = _1983[41:26];
    assign _1985 = { gnd,
                     _1984 };
    assign _2027 = _1985 + _2026;
    always @(posedge _432) begin
        if (_430)
            _2030 <= _2185;
        else
            _2030 <= _2027;
    end
    assign _1982 = { gnd,
                     _1979 };
    assign _2031 = _1982 < _2030;
    assign _2032 = ~ _2031;
    assign _2036 = _2032 | _2035;
    assign _2045 = _2036 & _2044;
    assign _1978 = _1796[25:24];
    always @* begin
        case (_1978)
        0:
            _1979 <= f_clk0;
        1:
            _1979 <= _1367;
        2:
            _1979 <= _1370;
        default:
            _1979 <= _1370;
        endcase
    end
    assign _1981 = _1979 == _2677;
    assign _2049 = _1981 ? _2048 : _2045;
    assign _1972 = f_changed_all & f_chgmask2;
    assign _1974 = _1972 == _477;
    assign _1975 = ~ _1974;
    assign _1971 = f_chgmask2 == _477;
    assign _1976 = _1971 | _1975;
    assign _1965 = _1796[7:0];
    assign _1963 = _1796[15:8];
    assign _1964 = _1331 ^ _1963;
    assign _1966 = _1964 & _1965;
    assign _1968 = _1966 == _477;
    assign _1969 = f_valid2 & _1968;
    assign _1977 = _1969 & _1976;
    assign _2050 = _1977 & _2049;
    assign _2060 = _2050 & _2059;
    assign _2099 = _2060 & _2098;
    assign _2100 = f_in_eval & _2099;
    assign _2104 = _2100 & _2103;
    assign f_fire2 = _2104 & _1817;
    assign _2254 = f_fire2 ? _2725 : _2640;
    assign _1816 = f_policy == _2724;
    assign _1806 = f_valid3 ? f_chgmask3 : _477;
    assign _1800 = f_valid2 ? f_chgmask2 : _477;
    assign _1794 = f_valid1 ? f_chgmask1 : _477;
    assign _1788 = f_valid0 ? f_chgmask0 : _477;
    assign _1789 = f_watch | _1788;
    assign _1795 = _1789 | _1794;
    assign _1801 = _1795 | _1800;
    assign f_relevant = _1801 | _1806;
    assign _1808 = f_multi_eff & f_relevant;
    assign _1810 = _1808 == _477;
    assign _1811 = ~ _1810;
    assign f_amb_now = f_in_eval & _1811;
    assign _1813 = ~ f_amb_now;
    assign _1817 = _1813 | _1816;
    assign _1780 = f_changed & f_chg_now;
    assign _3845 = f_changed & f_chg_now;
    assign _3846 = _1779 | _3845;
    assign _3842 = _1274 == _2725;
    assign _3844 = _3842 ? _477 : _1779;
    assign _3841 = _1274 == _2724;
    assign _3847 = _3841 ? _3846 : _3844;
    assign _3849 = _2498 ? _477 : _3847;
    assign _128 = _3849;
    always @(posedge _432) begin
        if (_430)
            _1779 <= _477;
        else
            _1779 <= _128;
    end
    assign f_multi_eff = _1779 | _1780;
    assign _1957 = f_chgmask1 & f_multi_eff;
    assign _1959 = _1957 == _477;
    assign _1950 = _1902 == _2677;
    assign _1946 = _1902 == _2233;
    assign _1947 = _1946 & _1927;
    assign _1944 = _1838 == _1898;
    assign _1948 = _1944 | _1947;
    assign _1951 = _1837 ? _1950 : _1948;
    assign _1759 = 16'b1010110011100001;
    assign _3854 = _1760[10:10];
    assign _3853 = _1760[12:12];
    assign _3855 = _3853 ^ _3854;
    assign _3852 = _1760[13:13];
    assign _3856 = _3852 ^ _3855;
    assign _3851 = _1760[15:15];
    assign _3857 = _3851 ^ _3856;
    assign _3850 = _1760[14:0];
    assign _3858 = { _3850,
                     _3857 };
    assign _129 = _3858;
    always @(posedge _432) begin
        if (_430)
            _1760 <= _1759;
        else
            _1760 <= _129;
    end
    assign _1941 = _1760[3:0];
    assign _1943 = _1941 == _2663;
    assign _1952 = _1943 | _1951;
    assign _1939 = _1902 == _2677;
    assign _1935 = _1902 == _2233;
    assign _1936 = _1935 & _1927;
    assign _1933 = _1838 == _1898;
    assign _1937 = _1933 | _1936;
    assign _1940 = _1837 ? _1939 : _1937;
    assign _1931 = _1889 == _2677;
    assign _1926 = { _2695,
                     f_adjage1 };
    assign _1927 = _1835 < _1926;
    assign _1921 = _1889 == _2233;
    assign _1928 = _1921 & _1927;
    assign _1919 = _1838 == _1886;
    assign _1929 = _1919 | _1928;
    assign _1932 = _1837 ? _1931 : _1929;
    assign _1918 = _1790[104:103];
    always @* begin
        case (_1918)
        0:
            _1953 <= vdd;
        1:
            _1953 <= _1932;
        2:
            _1953 <= _1940;
        default:
            _1953 <= _1952;
        endcase
    end
    assign _131 = host_role;
    assign _3859 = _2498 ? _131 : _1731;
    assign _132 = _3859;
    always @(posedge _432) begin
        if (_430)
            _1731 <= _3546;
        else
            _1731 <= _132;
    end
    assign _1733 = _1731 == _2725;
    assign _1917 = ~ _1733;
    assign _1954 = _1917 | _1953;
    assign _1902 = _1790[57:42];
    assign _1904 = _1902 == _2677;
    assign _1893 = _1839[57:42];
    assign _1894 = { gnd,
                     _1893 };
    assign _1895 = _1894 + _1882;
    always @(posedge _432) begin
        if (_430)
            _1898 <= _2185;
        else
            _1898 <= _1895;
    end
    assign _1899 = _1898 < _1838;
    assign _1900 = ~ _1899;
    assign _1889 = _1790[41:26];
    assign _1891 = _1889 == _2233;
    assign _1882 = { _2130,
                     _1881 };
    assign _1840 = _1839[41:26];
    assign _1841 = { gnd,
                     _1840 };
    assign _1883 = _1841 + _1882;
    always @(posedge _432) begin
        if (_430)
            _1886 <= _2185;
        else
            _1886 <= _1883;
    end
    assign _1838 = { gnd,
                     _1835 };
    assign _1887 = _1838 < _1886;
    assign _1888 = ~ _1887;
    assign _1892 = _1888 | _1891;
    assign _1901 = _1892 & _1900;
    assign _3882 = { _2695,
                     _3881 };
    assign _3876 = _1370 + _6203;
    assign _3872 = _1370 == _2677;
    assign _3873 = ~ _3872;
    assign _3874 = f_tick & _3873;
    assign _3877 = _3874 ? _3876 : _1370;
    assign _3869 = f_a_rst[2:2];
    assign _3870 = f_act_en & _3869;
    assign _3883 = _3870 ? _3882 : _3877;
    assign _3885 = _2498 ? _2233 : _3883;
    assign _133 = _3885;
    always @(posedge _432) begin
        if (_430)
            _1370 <= _2233;
        else
            _1370 <= _133;
    end
    assign _2161 = _2131[0:0];
    assign _2163 = _2161 ? _1645 : _714;
    assign _2158 = _2131[1:1];
    assign _2160 = _2158 ? _1619 : _714;
    assign _2164 = _2160 < _2163;
    assign _2165 = _2164 ? _2163 : _2160;
    assign _2153 = _2131[2:2];
    assign _2155 = _2153 ? _1591 : _714;
    assign _2150 = _2131[3:3];
    assign _2152 = _2150 ? _1565 : _714;
    assign _2156 = _2152 < _2155;
    assign _2157 = _2156 ? _2155 : _2152;
    assign _2166 = _2157 < _2165;
    assign _2167 = _2166 ? _2165 : _2157;
    assign _2143 = _2131[4:4];
    assign _2145 = _2143 ? _1535 : _714;
    assign _2140 = _2131[5:5];
    assign _2142 = _2140 ? _1509 : _714;
    assign _2146 = _2142 < _2145;
    assign _2147 = _2146 ? _2145 : _2142;
    assign _2135 = _2131[6:6];
    assign _2137 = _2135 ? _1481 : _714;
    assign _2127 = _1411[511:400];
    assign _2131 = _2127[23:16];
    assign _2132 = _2131[7:7];
    assign _2134 = _2132 ? _1455 : _714;
    assign _2138 = _2134 < _2137;
    assign _2139 = _2138 ? _2137 : _2134;
    assign _2148 = _2139 < _2147;
    assign _2149 = _2148 ? _2147 : _2139;
    assign _2168 = _2149 < _2167;
    assign _2169 = _2168 ? _2167 : _2149;
    always @(posedge _432) begin
        if (_430)
            f_adjage3 <= _714;
        else
            f_adjage3 <= _2169;
    end
    assign _2017 = _1987[0:0];
    assign _2019 = _2017 ? _1645 : _714;
    assign _2014 = _1987[1:1];
    assign _2016 = _2014 ? _1619 : _714;
    assign _2020 = _2016 < _2019;
    assign _2021 = _2020 ? _2019 : _2016;
    assign _2009 = _1987[2:2];
    assign _2011 = _2009 ? _1591 : _714;
    assign _2006 = _1987[3:3];
    assign _2008 = _2006 ? _1565 : _714;
    assign _2012 = _2008 < _2011;
    assign _2013 = _2012 ? _2011 : _2008;
    assign _2022 = _2013 < _2021;
    assign _2023 = _2022 ? _2021 : _2013;
    assign _1999 = _1987[4:4];
    assign _2001 = _1999 ? _1535 : _714;
    assign _1996 = _1987[5:5];
    assign _1998 = _1996 ? _1509 : _714;
    assign _2002 = _1998 < _2001;
    assign _2003 = _2002 ? _2001 : _1998;
    assign _1991 = _1987[6:6];
    assign _1993 = _1991 ? _1481 : _714;
    assign _1983 = _1411[399:288];
    assign _1987 = _1983[23:16];
    assign _1988 = _1987[7:7];
    assign _1990 = _1988 ? _1455 : _714;
    assign _1994 = _1990 < _1993;
    assign _1995 = _1994 ? _1993 : _1990;
    assign _2004 = _1995 < _2003;
    assign _2005 = _2004 ? _2003 : _1995;
    assign _2024 = _2005 < _2023;
    assign _2025 = _2024 ? _2023 : _2005;
    always @(posedge _432) begin
        if (_430)
            f_adjage2 <= _714;
        else
            f_adjage2 <= _2025;
    end
    assign _1873 = _1843[0:0];
    assign _1875 = _1873 ? _1645 : _714;
    assign _1870 = _1843[1:1];
    assign _1872 = _1870 ? _1619 : _714;
    assign _1876 = _1872 < _1875;
    assign _1877 = _1876 ? _1875 : _1872;
    assign _1865 = _1843[2:2];
    assign _1867 = _1865 ? _1591 : _714;
    assign _1862 = _1843[3:3];
    assign _1864 = _1862 ? _1565 : _714;
    assign _1868 = _1864 < _1867;
    assign _1869 = _1868 ? _1867 : _1864;
    assign _1878 = _1869 < _1877;
    assign _1879 = _1878 ? _1877 : _1869;
    assign _1855 = _1843[4:4];
    assign _1857 = _1855 ? _1535 : _714;
    assign _1852 = _1843[5:5];
    assign _1854 = _1852 ? _1509 : _714;
    assign _1858 = _1854 < _1857;
    assign _1859 = _1858 ? _1857 : _1854;
    assign _1847 = _1843[6:6];
    assign _1849 = _1847 ? _1481 : _714;
    assign _1839 = _1411[287:176];
    assign _1843 = _1839[23:16];
    assign _1844 = _1843[7:7];
    assign _1846 = _1844 ? _1455 : _714;
    assign _1850 = _1846 < _1849;
    assign _1851 = _1850 ? _1849 : _1846;
    assign _1860 = _1851 < _1859;
    assign _1861 = _1860 ? _1859 : _1851;
    assign _1880 = _1861 < _1879;
    assign _1881 = _1880 ? _1879 : _1861;
    always @(posedge _432) begin
        if (_430)
            f_adjage1 <= _714;
        else
            f_adjage1 <= _1881;
    end
    assign _1643 = { _3546,
                     f_tick };
    assign _1640 = f_tage0 + _755;
    assign _3887 = _1274 == _2725;
    assign _3889 = _3887 ? _714 : f_tage0;
    assign _3886 = _1274 == _2724;
    assign _3890 = _3886 ? _1644 : _3889;
    assign _134 = _3890;
    always @(posedge _432) begin
        if (_430)
            f_tage0 <= _714;
        else
            f_tage0 <= _134;
    end
    assign _1635 = f_tage0 == _2465;
    assign _1636 = ~ _1635;
    assign _1630 = f_changed[0:0];
    assign _1637 = _1630 & _1636;
    assign _1638 = _1637 & f_tick;
    assign _1641 = _1638 ? _1640 : f_tage0;
    assign _1627 = f_changed[0:0];
    assign _1628 = ~ _1627;
    assign _1626 = f_chg_now[0:0];
    assign _1629 = _1626 & _1628;
    assign _1644 = _1629 ? _1643 : _1641;
    assign _1623 = f_changed_all[0:0];
    assign _1624 = f_in_fetch & _1623;
    assign _1645 = _1624 ? _1644 : _714;
    assign _1621 = _1416[0:0];
    assign _1646 = _1621 ? _1645 : _714;
    assign _1617 = { _3546,
                     f_tick };
    assign _1614 = f_tage1 + _755;
    assign _3892 = _1274 == _2725;
    assign _3894 = _3892 ? _714 : f_tage1;
    assign _3891 = _1274 == _2724;
    assign _3895 = _3891 ? _1618 : _3894;
    assign _135 = _3895;
    always @(posedge _432) begin
        if (_430)
            f_tage1 <= _714;
        else
            f_tage1 <= _135;
    end
    assign _1609 = f_tage1 == _2465;
    assign _1610 = ~ _1609;
    assign _1604 = f_changed[1:1];
    assign _1611 = _1604 & _1610;
    assign _1612 = _1611 & f_tick;
    assign _1615 = _1612 ? _1614 : f_tage1;
    assign _1601 = f_changed[1:1];
    assign _1602 = ~ _1601;
    assign _1600 = f_chg_now[1:1];
    assign _1603 = _1600 & _1602;
    assign _1618 = _1603 ? _1617 : _1615;
    assign _1597 = f_changed_all[1:1];
    assign _1598 = f_in_fetch & _1597;
    assign _1619 = _1598 ? _1618 : _714;
    assign _1595 = _1416[1:1];
    assign _1620 = _1595 ? _1619 : _714;
    assign _1647 = _1620 < _1646;
    assign _1648 = _1647 ? _1646 : _1620;
    assign _1589 = { _3546,
                     f_tick };
    assign _1586 = f_tage2 + _755;
    assign _3897 = _1274 == _2725;
    assign _3899 = _3897 ? _714 : f_tage2;
    assign _3896 = _1274 == _2724;
    assign _3900 = _3896 ? _1590 : _3899;
    assign _136 = _3900;
    always @(posedge _432) begin
        if (_430)
            f_tage2 <= _714;
        else
            f_tage2 <= _136;
    end
    assign _1581 = f_tage2 == _2465;
    assign _1582 = ~ _1581;
    assign _1576 = f_changed[2:2];
    assign _1583 = _1576 & _1582;
    assign _1584 = _1583 & f_tick;
    assign _1587 = _1584 ? _1586 : f_tage2;
    assign _1573 = f_changed[2:2];
    assign _1574 = ~ _1573;
    assign _1572 = f_chg_now[2:2];
    assign _1575 = _1572 & _1574;
    assign _1590 = _1575 ? _1589 : _1587;
    assign _1569 = f_changed_all[2:2];
    assign _1570 = f_in_fetch & _1569;
    assign _1591 = _1570 ? _1590 : _714;
    assign _1567 = _1416[2:2];
    assign _1592 = _1567 ? _1591 : _714;
    assign _1563 = { _3546,
                     f_tick };
    assign _1560 = f_tage3 + _755;
    assign _3902 = _1274 == _2725;
    assign _3904 = _3902 ? _714 : f_tage3;
    assign _3901 = _1274 == _2724;
    assign _3905 = _3901 ? _1564 : _3904;
    assign _137 = _3905;
    always @(posedge _432) begin
        if (_430)
            f_tage3 <= _714;
        else
            f_tage3 <= _137;
    end
    assign _1555 = f_tage3 == _2465;
    assign _1556 = ~ _1555;
    assign _1550 = f_changed[3:3];
    assign _1557 = _1550 & _1556;
    assign _1558 = _1557 & f_tick;
    assign _1561 = _1558 ? _1560 : f_tage3;
    assign _1547 = f_changed[3:3];
    assign _1548 = ~ _1547;
    assign _1546 = f_chg_now[3:3];
    assign _1549 = _1546 & _1548;
    assign _1564 = _1549 ? _1563 : _1561;
    assign _1543 = f_changed_all[3:3];
    assign _1544 = f_in_fetch & _1543;
    assign _1565 = _1544 ? _1564 : _714;
    assign _1541 = _1416[3:3];
    assign _1566 = _1541 ? _1565 : _714;
    assign _1593 = _1566 < _1592;
    assign _1594 = _1593 ? _1592 : _1566;
    assign _1649 = _1594 < _1648;
    assign _1650 = _1649 ? _1648 : _1594;
    assign _1533 = { _3546,
                     f_tick };
    assign _1530 = f_tage4 + _755;
    assign _3907 = _1274 == _2725;
    assign _3909 = _3907 ? _714 : f_tage4;
    assign _3906 = _1274 == _2724;
    assign _3910 = _3906 ? _1534 : _3909;
    assign _138 = _3910;
    always @(posedge _432) begin
        if (_430)
            f_tage4 <= _714;
        else
            f_tage4 <= _138;
    end
    assign _1525 = f_tage4 == _2465;
    assign _1526 = ~ _1525;
    assign _1520 = f_changed[4:4];
    assign _1527 = _1520 & _1526;
    assign _1528 = _1527 & f_tick;
    assign _1531 = _1528 ? _1530 : f_tage4;
    assign _1517 = f_changed[4:4];
    assign _1518 = ~ _1517;
    assign _1516 = f_chg_now[4:4];
    assign _1519 = _1516 & _1518;
    assign _1534 = _1519 ? _1533 : _1531;
    assign _1513 = f_changed_all[4:4];
    assign _1514 = f_in_fetch & _1513;
    assign _1535 = _1514 ? _1534 : _714;
    assign _1511 = _1416[4:4];
    assign _1536 = _1511 ? _1535 : _714;
    assign _1507 = { _3546,
                     f_tick };
    assign _1504 = f_tage5 + _755;
    assign _3912 = _1274 == _2725;
    assign _3914 = _3912 ? _714 : f_tage5;
    assign _3911 = _1274 == _2724;
    assign _3915 = _3911 ? _1508 : _3914;
    assign _139 = _3915;
    always @(posedge _432) begin
        if (_430)
            f_tage5 <= _714;
        else
            f_tage5 <= _139;
    end
    assign _1499 = f_tage5 == _2465;
    assign _1500 = ~ _1499;
    assign _1494 = f_changed[5:5];
    assign _1501 = _1494 & _1500;
    assign _1502 = _1501 & f_tick;
    assign _1505 = _1502 ? _1504 : f_tage5;
    assign _1491 = f_changed[5:5];
    assign _1492 = ~ _1491;
    assign _1490 = f_chg_now[5:5];
    assign _1493 = _1490 & _1492;
    assign _1508 = _1493 ? _1507 : _1505;
    assign _1487 = f_changed_all[5:5];
    assign _1488 = f_in_fetch & _1487;
    assign _1509 = _1488 ? _1508 : _714;
    assign _1485 = _1416[5:5];
    assign _1510 = _1485 ? _1509 : _714;
    assign _1537 = _1510 < _1536;
    assign _1538 = _1537 ? _1536 : _1510;
    assign _1479 = { _3546,
                     f_tick };
    assign _1476 = f_tage6 + _755;
    assign _3917 = _1274 == _2725;
    assign _3919 = _3917 ? _714 : f_tage6;
    assign _3916 = _1274 == _2724;
    assign _3920 = _3916 ? _1480 : _3919;
    assign _140 = _3920;
    always @(posedge _432) begin
        if (_430)
            f_tage6 <= _714;
        else
            f_tage6 <= _140;
    end
    assign _1471 = f_tage6 == _2465;
    assign _1472 = ~ _1471;
    assign _1466 = f_changed[6:6];
    assign _1473 = _1466 & _1472;
    assign _1474 = _1473 & f_tick;
    assign _1477 = _1474 ? _1476 : f_tage6;
    assign _1463 = f_changed[6:6];
    assign _1464 = ~ _1463;
    assign _1462 = f_chg_now[6:6];
    assign _1465 = _1462 & _1464;
    assign _1480 = _1465 ? _1479 : _1477;
    assign _1459 = f_changed_all[6:6];
    assign _1460 = f_in_fetch & _1459;
    assign _1481 = _1460 ? _1480 : _714;
    assign _1457 = _1416[6:6];
    assign _1482 = _1457 ? _1481 : _714;
    assign _1453 = { _3546,
                     f_tick };
    assign _1450 = f_tage7 + _755;
    assign _3922 = _1274 == _2725;
    assign _3924 = _3922 ? _714 : f_tage7;
    assign _3921 = _1274 == _2724;
    assign _3925 = _3921 ? _1454 : _3924;
    assign _141 = _3925;
    always @(posedge _432) begin
        if (_430)
            f_tage7 <= _714;
        else
            f_tage7 <= _141;
    end
    assign _1431 = f_tage7 == _2465;
    assign _1432 = ~ _1431;
    assign _1426 = f_changed[7:7];
    assign _1433 = _1426 & _1432;
    assign _1448 = _1433 & f_tick;
    assign _1451 = _1448 ? _1450 : f_tage7;
    assign _1423 = f_changed[7:7];
    assign _1424 = ~ _1423;
    assign _1422 = f_chg_now[7:7];
    assign _1425 = _1422 & _1424;
    assign _1454 = _1425 ? _1453 : _1451;
    assign _1419 = f_changed_all[7:7];
    assign _1420 = f_in_fetch & _1419;
    assign _1455 = _1420 ? _1454 : _714;
    assign _3932 = f_shadow0[63:0];
    assign _3931 = _1325[63:0];
    assign _3933 = _1310 ? _3932 : _3931;
    assign _3930 = f_shadow0[127:64];
    assign _3934 = { _3930,
                     _3933 };
    assign _3928 = f_beat_r == _755;
    assign _3929 = _3928 ? _250 : _1325;
    assign _3935 = _1377 ? _3934 : _3929;
    assign _3926 = _1274 == _2724;
    assign _3936 = _3926 ? _3935 : _1325;
    assign _142 = _3936;
    always @(posedge _432) begin
        if (_430)
            _1325 <= _1315;
        else
            _1325 <= _142;
    end
    assign _1404 = f_beat_r == _755;
    assign _1405 = f_in_fetch & _1404;
    assign _1406 = _1405 ? _250 : _1325;
    assign _1410 = _1377 ? f_shadow0 : _1406;
    assign _3937 = f_pf_got[1:0];
    assign _3939 = _3937 == _2724;
    assign _3940 = f_pf_infl & _3939;
    assign _3941 = _3940 ? _250 : f_shadow1;
    assign _143 = _3941;
    always @(posedge _432) begin
        if (_430)
            f_shadow1 <= _1315;
        else
            f_shadow1 <= _143;
    end
    assign _3944 = f_beat_r == _716;
    assign _3945 = _3944 ? _250 : _1322;
    assign _3946 = _1377 ? f_shadow1 : _3945;
    assign _3942 = _1274 == _2724;
    assign _3947 = _3942 ? _3946 : _1322;
    assign _144 = _3947;
    always @(posedge _432) begin
        if (_430)
            _1322 <= _1315;
        else
            _1322 <= _144;
    end
    assign _1396 = f_beat_r == _716;
    assign _1397 = f_in_fetch & _1396;
    assign _1398 = _1397 ? _250 : _1322;
    assign _1402 = _1377 ? f_shadow1 : _1398;
    assign _3948 = f_pf_got[1:0];
    assign _3950 = _3948 == _2725;
    assign _3951 = f_pf_infl & _3950;
    assign _3952 = _3951 ? _250 : f_shadow2;
    assign _145 = _3952;
    always @(posedge _432) begin
        if (_430)
            f_shadow2 <= _1315;
        else
            f_shadow2 <= _145;
    end
    assign _3955 = f_beat_r == _2471;
    assign _3956 = _3955 ? _250 : _1319;
    assign _3957 = _1377 ? f_shadow2 : _3956;
    assign _3953 = _1274 == _2724;
    assign _3958 = _3953 ? _3957 : _1319;
    assign _146 = _3958;
    always @(posedge _432) begin
        if (_430)
            _1319 <= _1315;
        else
            _1319 <= _146;
    end
    assign _1388 = f_beat_r == _2471;
    assign _1389 = f_in_fetch & _1388;
    assign _1390 = _1389 ? _250 : _1319;
    assign _1394 = _1377 ? f_shadow2 : _1390;
    assign _3959 = f_pf_got[1:0];
    assign _3961 = _3959 == _2640;
    assign _3962 = f_pf_infl & _3961;
    assign _3963 = _3962 ? _250 : f_shadow3;
    assign _147 = _3963;
    always @(posedge _432) begin
        if (_430)
            f_shadow3 <= _1315;
        else
            f_shadow3 <= _147;
    end
    assign _1385 = f_pf_infl ? _250 : f_shadow3;
    assign _1379 = f_beat_r == _717;
    assign _1380 = f_in_fetch & _1379;
    assign _1381 = _1380 ? _250 : _1316;
    assign _1386 = _1377 ? _1385 : _1381;
    assign _1411 = { _1386,
                     _1394,
                     _1402,
                     _1410 };
    assign _1412 = _1411[175:64];
    assign _1416 = _1412[23:16];
    assign _1417 = _1416[7:7];
    assign _1456 = _1417 ? _1455 : _714;
    assign _1483 = _1456 < _1482;
    assign _1484 = _1483 ? _1482 : _1456;
    assign _1539 = _1484 < _1538;
    assign _1540 = _1539 ? _1538 : _1484;
    assign _1651 = _1540 < _1650;
    assign _1652 = _1651 ? _1650 : _1540;
    always @(posedge _432) begin
        if (_430)
            f_adjage0 <= _714;
        else
            f_adjage0 <= _1652;
    end
    always @* begin
        case (f_winner)
        0:
            _3879 <= f_adjage0;
        1:
            _3879 <= f_adjage1;
        2:
            _3879 <= f_adjage2;
        default:
            _3879 <= f_adjage3;
        endcase
    end
    assign _3881 = f_entry_now ? _714 : _3879;
    assign _6153 = { _2695,
                     _3881 };
    assign _6150 = _1367 + _6203;
    assign _6146 = _1367 == _2677;
    assign _6147 = ~ _6146;
    assign _1445 = 9'b111111111;
    assign _1446 = _1438 == _1445;
    assign _1443 = 6'b111111;
    assign _1442 = _1438[5:0];
    assign _1444 = _1442 == _1443;
    assign _1437 = 9'b000000000;
    assign _3964 = 9'b000000001;
    assign _3965 = _1438 + _3964;
    assign _3967 = _2498 ? _1437 : _3965;
    assign _148 = _3967;
    always @(posedge _432) begin
        if (_430)
            _1438 <= _1437;
        else
            _1438 <= _148;
    end
    assign _1439 = _1438[2:0];
    assign _1441 = _1439 == _2465;
    assign _1435 = _1434[63:62];
    always @* begin
        case (_1435)
        0:
            f_tick <= vdd;
        1:
            f_tick <= _1441;
        2:
            f_tick <= _1444;
        default:
            f_tick <= _1446;
        endcase
    end
    assign _6148 = f_tick & _6147;
    assign _6151 = _6148 ? _6150 : _1367;
    assign _4021 = f_pf_got + _755;
    assign _4022 = f_pf_infl ? _4021 : f_pf_got;
    assign _4024 = _4019 ? _714 : _4022;
    assign _4025 = _3971 ? _714 : _4024;
    assign _149 = _4025;
    always @(posedge _432) begin
        if (_430)
            f_pf_got <= _714;
        else
            f_pf_got <= _149;
    end
    assign _6138 = f_pf_got[1:0];
    assign _6140 = _6138 == _3546;
    assign _6127 = _1298 & f_fetch_rd;
    assign _5189 = f_pf_n[2:2];
    assign _5190 = ~ _5189;
    assign _5184 = ~ _5183;
    assign _5178 = f_pkt_tx_req1 | _5177;
    assign _5179 = ~ _5178;
    assign _5155 = f_pkt_tx_req0 | _4147;
    assign _5156 = ~ _5155;
    assign _6123 = f_pkt_gh & _5335;
    assign _6121 = f_pkt_g1 & _5177;
    assign _4143 = ~ _4142;
    assign _4138 = ~ _4137;
    assign _6103 = ~ _406;
    assign _6104 = _411 & _6103;
    assign _6105 = _6104 | _1076;
    assign _6108 = _6105 ? _2724 : _2725;
    assign _6096 = ~ _1098;
    assign _6097 = _1090 & _6096;
    assign _6098 = _542 | _6097;
    assign _6099 = _6098 | _6088;
    assign _6101 = _6099 ? _2725 : _6095;
    assign _6082 = g_run_0 + _755;
    assign _6079 = g_run_0 + _755;
    assign _6075 = vdd == g_last_0;
    assign _6073 = g_run_0 == _714;
    assign _6074 = ~ _6073;
    assign _6076 = _6074 & _6075;
    assign _6080 = _6076 ? _6079 : _755;
    assign _6071 = _388 == _2725;
    assign _6083 = _6071 ? _6082 : _6080;
    assign _6084 = _6083 == _155;
    assign _6065 = g_run_0 + _755;
    assign _6061 = gnd == g_last_0;
    assign _6059 = g_run_0 == _714;
    assign _6060 = ~ _6059;
    assign _6062 = _6060 & _6061;
    assign _6066 = _6062 ? _6065 : _755;
    assign _6057 = _388 == _2725;
    assign _6068 = _6057 ? _714 : _6066;
    assign _6069 = _6068 == _155;
    assign _6085 = _745 ? _6084 : _6069;
    assign _6086 = _722 & _6085;
    assign _6087 = ~ _6086;
    assign _6052 = 6'b000001;
    assign _6053 = g_left_0 == _6052;
    assign _6051 = g_left_0 == _1295;
    assign _6054 = _5012 ? _6053 : _6051;
    assign _6046 = g_cnt_0 + _6203;
    assign _6047 = _6046 == _1051;
    assign _6044 = g_cnt_0 == _1051;
    assign _6048 = _1053 ? _6047 : _6044;
    assign _6042 = ~ _754;
    assign _6043 = _697 & _6042;
    assign _6049 = _6043 & _6048;
    assign _6055 = _6049 & _6054;
    assign _6088 = _6055 & _6087;
    assign _6090 = _6088 ? _2640 : _6041;
    assign _6092 = _754 ? _3546 : _6090;
    assign _6038 = _1098 ? _6036 : _2640;
    assign _6032 = _534 & _532;
    assign _6034 = _6032 ? _2725 : g_mode_0;
    assign _6036 = _1078 ? _2725 : _6034;
    assign _6039 = _1090 ? _6038 : _6036;
    assign _6041 = _712 ? _3546 : _6039;
    assign _674 = _668 == _2233;
    assign _671 = _589 == _668;
    assign _662 = _400[15:2];
    assign _663 = { _3546,
                    _662 };
    assign _659 = _400[15:1];
    assign _660 = { _2403,
                    _659 };
    assign _664 = _660 + _663;
    assign _656 = _400[15:1];
    assign _657 = { _2403,
                    _656 };
    assign _654 = _411 & _536;
    assign _665 = _654 ? _664 : _657;
    always @(posedge _432) begin
        if (_430)
            _668 <= _2233;
        else
            _668 <= _665;
    end
    assign _669 = g_ph_0 == _668;
    assign _653 = ~ _652;
    assign _670 = _653 & _669;
    assign _645 = ~ g_hoff_0;
    assign _622 = _619[17:0];
    assign _618 = 19'b0000000000000000000;
    assign _616 = _552 + _554;
    always @(posedge _432) begin
        if (_430)
            _619 <= _618;
        else
            _619 <= _616;
    end
    assign _620 = _619[18:18];
    assign _621 = ~ _620;
    assign _623 = { _621,
                    _622 };
    assign _614 = _606[17:0];
    assign _612 = _606[18:18];
    assign _613 = ~ _612;
    assign _615 = { _613,
                    _614 };
    assign _624 = _615 < _623;
    assign _609 = _606[17:0];
    assign _604 = ~ _583;
    assign _603 = ~ _602;
    assign _605 = _603 & _604;
    assign _599 = { gnd,
                    g_ph_0 };
    assign _592 = g_ph_0 == _2233;
    assign _593 = { _592,
                    _592 };
    assign _594 = { _593,
                    _593 };
    assign _595 = { _594,
                    _594 };
    assign _596 = { _595,
                    _595 };
    assign _597 = { _596,
                    _592 };
    assign _590 = { gnd,
                    _589 };
    assign _598 = _590 | _597;
    assign _582 = ~ _581;
    assign _6028 = ~ g_hoff_0;
    assign _6025 = _534 & _532;
    assign _6026 = _6025 & _536;
    assign _6027 = _6026 ? _581 : g_hoff_0;
    assign _648 = _632 < g_ph_0;
    assign _649 = ~ _648;
    assign _589 = g_ph_0 - _6203;
    assign _6011 = g_ph_0 + _6203;
    assign _6012 = _652 ? _6011 : g_ph_0;
    assign _6013 = _646 ? _589 : _6012;
    assign _6015 = _539 ? _2233 : _6013;
    assign _6017 = _6015 + _6203;
    assign _4057 = _4053 == _2185;
    assign _4049 = { gnd,
                     _400 };
    always @(posedge _432) begin
        if (_430)
            _4052 <= _2185;
        else
            _4052 <= _4049;
    end
    assign _4044 = 17'b00000000000000001;
    assign _4043 = { gnd,
                     _400 };
    assign _4045 = _4043 - _4044;
    always @(posedge _432) begin
        if (_430)
            _4048 <= _2185;
        else
            _4048 <= _4045;
    end
    assign _151 = host_lane0_div_frac;
    assign _4061 = { gnd,
                     _151 };
    assign _4063 = _4062[7:0];
    assign _4064 = _4059 ? _4063 : _4034;
    assign _4065 = _4031 ? _4064 : _4034;
    assign _4067 = _504 ? _477 : _4065;
    assign _152 = _4067;
    always @(posedge _432) begin
        if (_430)
            _4034 <= _477;
        else
            _4034 <= _152;
    end
    assign _4060 = { gnd,
                     _4034 };
    assign _4062 = _4060 + _4061;
    assign _4068 = _4062[8:8];
    assign _4069 = _4059 ? _4068 : g_extra;
    assign _4070 = _4031 ? _4069 : g_extra;
    assign _4072 = _504 ? _2403 : _4070;
    assign _153 = _4072;
    always @(posedge _432) begin
        if (_430)
            g_extra <= _2403;
        else
            g_extra <= _153;
    end
    assign _4053 = g_extra ? _4052 : _4048;
    assign _4039 = { gnd,
                     g_ph_0 };
    assign _4054 = _4039 == _4053;
    assign _4037 = ~ _652;
    assign _4036 = ~ _646;
    assign _4038 = _4036 & _4037;
    assign _4055 = _4038 & _4054;
    assign _4058 = _539 ? _4057 : _4055;
    assign _4035 = ~ _406;
    assign _4059 = _4035 & _4058;
    assign _6019 = _4059 ? _2233 : _6017;
    assign _4030 = ~ _406;
    assign _6008 = ~ _2579;
    assign _6001 = _4142 ? _2405 : _4137;
    assign _2378 = ~ _2377;
    assign _2371 = g_bitpos_0 == _714;
    assign _155 = host_lane0_stuff_len;
    assign _5990 = g_run_0 + _755;
    assign _5991 = _745 ? _5990 : _714;
    assign _5986 = g_run_0 + _755;
    assign _5982 = _745 == g_last_0;
    assign _5980 = g_run_0 == _714;
    assign _5981 = ~ _5980;
    assign _5983 = _5981 & _5982;
    assign _5987 = _5983 ? _5986 : _755;
    assign _5978 = _388 == _2725;
    assign _5992 = _5978 ? _5991 : _5987;
    assign _5993 = _754 ? _5976 : _5992;
    assign _5972 = g_run_0 + _755;
    assign _5973 = _4948 ? _5972 : _714;
    assign _5968 = g_run_0 + _755;
    assign _5964 = _4948 == g_last_0;
    assign _5962 = g_run_0 == _714;
    assign _5963 = ~ _5962;
    assign _5965 = _5963 & _5964;
    assign _5969 = _5965 ? _5968 : _755;
    assign _5960 = _388 == _2725;
    assign _5974 = _5960 ? _5973 : _5969;
    assign _4091 = _4090 ? _4088 : g_lim;
    assign _4092 = g_len_cap ? _4091 : g_lim;
    assign _156 = _4092;
    always @(posedge _432) begin
        if (_430)
            g_lim <= _477;
        else
            g_lim <= _156;
    end
    assign _1050 = { _477,
                     g_lim };
    assign _158 = host_lane0_frame_bits;
    assign _4083 = g_sr_0[3:0];
    assign _160 = host_lane0_len_max;
    assign _4084 = _160 < _4083;
    assign _4085 = _4084 ? _160 : _4083;
    assign _4087 = { _2403,
                     _4085,
                     _714 };
    assign _4078 = { _3546,
                     _365 };
    assign _4088 = _4078 + _4087;
    assign _4089 = { _477,
                     _4088 };
    assign _4090 = _4089 < _158;
    assign _4113 = _4090 ? _2405 : g_len_known;
    assign _4099 = g_cnt_0[5:0];
    assign _4100 = _4099 == _372;
    assign _4095 = g_cnt_0[15:6];
    assign _4097 = _4095 == _2692;
    assign _4093 = ~ _374;
    assign _162 = host_lane0_len_en;
    assign _4094 = _162 & _4093;
    assign _4098 = _4094 & _4097;
    assign _4101 = _4098 & _4100;
    assign _4103 = _4101 ? _2405 : g_len_cap;
    assign _4104 = _1053 ? _4103 : g_len_cap;
    assign _4105 = _1038 ? _4104 : g_len_cap;
    assign _4106 = _754 ? g_len_cap : _4105;
    assign _4107 = _697 ? _4106 : g_len_cap;
    assign _4109 = g_len_cap ? _2403 : _4107;
    assign _4111 = _504 ? _2403 : _4109;
    assign _163 = _4111;
    always @(posedge _432) begin
        if (_430)
            g_len_cap <= _2403;
        else
            g_len_cap <= _163;
    end
    assign _4114 = g_len_cap ? _4113 : g_len_known;
    assign _4116 = _504 ? _2403 : _4114;
    assign _164 = _4116;
    always @(posedge _432) begin
        if (_430)
            g_len_known <= _2403;
        else
            g_len_known <= _164;
    end
    assign _1051 = g_len_known ? _1050 : _158;
    assign _5952 = g_cnt_0 + _6203;
    assign _5953 = _1053 ? _5952 : _5950;
    assign _5954 = _1038 ? _5953 : _5950;
    assign _5927 = _754 ? _5926 : _745;
    assign _4945 = _4937[7:7];
    assign _4944 = _4937[6:6];
    assign _4943 = _4937[5:5];
    assign _4942 = _4937[4:4];
    assign _4941 = _4937[3:3];
    assign _4940 = _4937[2:2];
    assign _4939 = _4937[1:1];
    assign _4935 = _4927[7:7];
    assign _4934 = _4927[6:6];
    assign _4933 = _4927[5:5];
    assign _4932 = _4927[4:4];
    assign _4931 = _4927[3:3];
    assign _4930 = _4927[2:2];
    assign _4929 = _4927[1:1];
    assign _4150 = f_pkt_g0 & f_pkt_tx_req0;
    assign _4152 = _4124 ? _2403 : _4150;
    assign _4154 = _4122 ? _2403 : _4152;
    assign _165 = _4154;
    always @(posedge _432) begin
        if (_430)
            _4142 <= _2403;
        else
            _4142 <= _165;
    end
    assign _4158 = _4142 ? _498 : _4157;
    assign _166 = _4158;
    always @(posedge _432) begin
        if (_430)
            _4157 <= _477;
        else
            _4157 <= _166;
    end
    assign _167 = _4157;
    assign _4922 = ~ _411;
    assign _4923 = _413 & _4922;
    assign _4924 = _4923 ? _167 : _4379;
    assign _168 = _4137;
    assign _2376 = ~ _168;
    assign _5828 = _360 + _6052;
    assign _5826 = _360 - _6052;
    assign _5829 = _4184 ? _5828 : _5826;
    assign _1122 = 6'b100000;
    assign _1123 = _360 == _1122;
    assign _4183 = ~ _1123;
    assign _4180 = ~ _358;
    assign _170 = host_tx_push;
    assign _4181 = _170 & _4180;
    assign _5822 = _5428 ? _1153 : _2403;
    assign _1233 = _340 & _354;
    assign _1234 = ~ _1233;
    assign _1227 = ~ g_rx_push;
    assign _1221 = g_bitpos + _755;
    assign _1216 = ~ _982;
    assign g_tx_bit = _1206 & _1214;
    assign _1217 = g_tx_bit & _1216;
    assign _1218 = _1217 & g_data_left;
    assign _1219 = _1178 | _1218;
    assign _1222 = _1219 ? _1221 : g_bitpos;
    assign _1224 = _1222 == _714;
    assign _1225 = ~ _1224;
    assign _1190 = _1189 & _354;
    assign _1226 = _1190 & _1225;
    assign _1228 = _1226 & _1227;
    always @(posedge _432) begin
        if (_430)
            _1231 <= _2403;
        else
            _1231 <= _1228;
    end
    assign _1183 = g_bitpos == _2465;
    assign _1174 = g_cnt[5:0];
    assign _1175 = _1174 < _185;
    assign _1176 = ~ _1175;
    assign _1170 = g_cnt[15:6];
    assign _1172 = _1170 == _2692;
    assign _1173 = ~ _1172;
    assign _1177 = _1173 | _1176;
    assign _5810 = ~ _350;
    assign _5811 = _354 & _5810;
    assign _5812 = _5811 | _1192;
    assign _5815 = _5812 ? _2724 : _2725;
    assign _5803 = ~ _1214;
    assign _5804 = _1206 & _5803;
    assign _5805 = _801 | _5804;
    assign _5806 = _5805 | _5795;
    assign _5808 = _5806 ? _2725 : _5802;
    assign _5789 = g_run + _755;
    assign _5786 = g_run + _755;
    assign _5782 = vdd == g_last;
    assign _5780 = g_run == _714;
    assign _5781 = ~ _5780;
    assign _5783 = _5781 & _5782;
    assign _5787 = _5783 ? _5786 : _755;
    assign _5778 = _332 == _2725;
    assign _5790 = _5778 ? _5789 : _5787;
    assign _5791 = _5790 == _178;
    assign _5772 = g_run + _755;
    assign _5768 = gnd == g_last;
    assign _5766 = g_run == _714;
    assign _5767 = ~ _5766;
    assign _5769 = _5767 & _5768;
    assign _5773 = _5769 ? _5772 : _755;
    assign _5764 = _332 == _2725;
    assign _5775 = _5764 ? _714 : _5773;
    assign _5776 = _5775 == _178;
    assign _5792 = _1000 ? _5791 : _5776;
    assign _5793 = _977 & _5792;
    assign _5794 = ~ _5793;
    assign _5760 = g_left == _6052;
    assign _5758 = g_left == _1295;
    assign _5761 = _4878 ? _5760 : _5758;
    assign _5753 = g_cnt + _6203;
    assign _5754 = _5753 == _1167;
    assign _5751 = g_cnt == _1167;
    assign _5755 = _1169 ? _5754 : _5751;
    assign _5749 = ~ _1009;
    assign _5750 = _952 & _5749;
    assign _5756 = _5750 & _5755;
    assign _5762 = _5756 & _5761;
    assign _5795 = _5762 & _5794;
    assign _5797 = _5795 ? _2640 : _5748;
    assign _5799 = _1009 ? _3546 : _5797;
    assign _5745 = _1214 ? _5743 : _2640;
    assign _5739 = _793 & _791;
    assign _5741 = _5739 ? _2725 : g_mode;
    assign _5743 = _1194 ? _2725 : _5741;
    assign _5746 = _1206 ? _5745 : _5743;
    assign _4405 = _1214 ? _4404 : _4161;
    assign _4406 = _1206 ? _4405 : _4161;
    assign _171 = _4406;
    always @(posedge _432) begin
        if (_430)
            _4161 <= _2403;
        else
            _4161 <= _171;
    end
    assign _4418 = ~ _4404;
    assign _4416 = ~ f_lane1_out;
    assign _4417 = _4404 ? f_lane1_out : _4416;
    always @* begin
        case (_348)
        0:
            _4419 <= _4404;
        1:
            _4419 <= _4417;
        2:
            _4419 <= _4418;
        default:
            _4419 <= _4404;
        endcase
    end
    assign _4420 = _1214 ? _4419 : _2405;
    assign _4421 = _1206 ? _4420 : f_lane1_out;
    assign _4413 = ~ _1205;
    assign _4410 = _348 == _2725;
    assign _4407 = ~ _354;
    assign _4408 = _771 & _4407;
    assign _4411 = _4408 & _4410;
    assign _4412 = _4411 & _951;
    assign _4414 = _4412 & _4413;
    assign _4422 = _4414 ? _4161 : _4421;
    assign _4424 = _967 ? _2405 : _4422;
    assign _4426 = _1189 ? _2405 : _4424;
    assign _4428 = _766 ? _2405 : _4426;
    assign _4430 = _764 ? _2405 : _4428;
    assign _172 = _4430;
    always @(posedge _432) begin
        if (_430)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _172;
    end
    assign _965 = _784 == f_lane1_out;
    assign _966 = ~ _965;
    assign _929 = _923 == _2233;
    assign _926 = _844 == _923;
    assign _917 = _344[15:2];
    assign _918 = { _3546,
                    _917 };
    assign _914 = _344[15:1];
    assign _915 = { _2403,
                    _914 };
    assign _919 = _915 + _918;
    assign _911 = _344[15:1];
    assign _912 = { _2403,
                    _911 };
    assign _909 = _354 & _795;
    assign _920 = _909 ? _919 : _912;
    always @(posedge _432) begin
        if (_430)
            _923 <= _2233;
        else
            _923 <= _920;
    end
    assign _924 = g_ph == _923;
    assign _908 = ~ _907;
    assign _925 = _908 & _924;
    assign _900 = ~ g_hoff;
    assign _877 = _874[17:0];
    assign _871 = _811 + _813;
    always @(posedge _432) begin
        if (_430)
            _874 <= _618;
        else
            _874 <= _871;
    end
    assign _875 = _874[18:18];
    assign _876 = ~ _875;
    assign _878 = { _876,
                    _877 };
    assign _869 = _861[17:0];
    assign _867 = _861[18:18];
    assign _868 = ~ _867;
    assign _870 = { _868,
                    _869 };
    assign _879 = _870 < _878;
    assign _864 = _861[17:0];
    assign _859 = ~ _839;
    assign _858 = ~ _857;
    assign _860 = _858 & _859;
    assign _854 = { gnd,
                    g_ph };
    assign _847 = g_ph == _2233;
    assign _848 = { _847,
                    _847 };
    assign _849 = { _848,
                    _848 };
    assign _850 = { _849,
                    _849 };
    assign _851 = { _850,
                    _850 };
    assign _852 = { _851,
                    _847 };
    assign _845 = { gnd,
                    _844 };
    assign _853 = _845 | _852;
    assign _838 = ~ _837;
    assign _5735 = ~ g_hoff;
    assign _5732 = _793 & _791;
    assign _5733 = _5732 & _795;
    assign _5734 = _5733 ? _837 : g_hoff;
    assign _903 = _887 < g_ph;
    assign _904 = ~ _903;
    assign _844 = g_ph - _6203;
    assign _5718 = g_ph + _6203;
    assign _5719 = _907 ? _5718 : g_ph;
    assign _5720 = _901 ? _844 : _5719;
    assign _5722 = _798 ? _2233 : _5720;
    assign _5724 = _5722 + _6203;
    assign _4462 = _4458 == _2185;
    assign _4454 = { gnd,
                     _344 };
    always @(posedge _432) begin
        if (_430)
            _4457 <= _2185;
        else
            _4457 <= _4454;
    end
    assign _4448 = { gnd,
                     _344 };
    assign _4450 = _4448 - _4044;
    always @(posedge _432) begin
        if (_430)
            _4453 <= _2185;
        else
            _4453 <= _4450;
    end
    assign _174 = host_lane1_div_frac;
    assign _4466 = { gnd,
                     _174 };
    assign _4468 = _4467[7:0];
    assign _4469 = _4464 ? _4468 : _4439;
    assign _4470 = _4436 ? _4469 : _4439;
    assign _4472 = _766 ? _477 : _4470;
    assign _175 = _4472;
    always @(posedge _432) begin
        if (_430)
            _4439 <= _477;
        else
            _4439 <= _175;
    end
    assign _4465 = { gnd,
                     _4439 };
    assign _4467 = _4465 + _4466;
    assign _4473 = _4467[8:8];
    assign _4474 = _4464 ? _4473 : g_extra_0;
    assign _4475 = _4436 ? _4474 : g_extra_0;
    assign _4477 = _766 ? _2403 : _4475;
    assign _176 = _4477;
    always @(posedge _432) begin
        if (_430)
            g_extra_0 <= _2403;
        else
            g_extra_0 <= _176;
    end
    assign _4458 = g_extra_0 ? _4457 : _4453;
    assign _4444 = { gnd,
                     g_ph };
    assign _4459 = _4444 == _4458;
    assign _4442 = ~ _907;
    assign _4441 = ~ _901;
    assign _4443 = _4441 & _4442;
    assign _4460 = _4443 & _4459;
    assign _4463 = _798 ? _4462 : _4460;
    assign _4440 = ~ _350;
    assign _4464 = _4440 & _4463;
    assign _5726 = _4464 ? _2233 : _5724;
    assign _4435 = ~ _350;
    assign _5715 = ~ _2555;
    assign _5708 = _5172 ? _2405 : _5167;
    assign _2394 = ~ _2393;
    assign _2387 = g_bitpos == _714;
    assign _178 = host_lane1_stuff_len;
    assign _5697 = g_run + _755;
    assign _5698 = _1000 ? _5697 : _714;
    assign _5693 = g_run + _755;
    assign _5689 = _1000 == g_last;
    assign _5687 = g_run == _714;
    assign _5688 = ~ _5687;
    assign _5690 = _5688 & _5689;
    assign _5694 = _5690 ? _5693 : _755;
    assign _5685 = _332 == _2725;
    assign _5699 = _5685 ? _5698 : _5694;
    assign _5700 = _1009 ? _5683 : _5699;
    assign _5679 = g_run + _755;
    assign _5680 = _4404 ? _5679 : _714;
    assign _5675 = g_run + _755;
    assign _5671 = _4404 == g_last;
    assign _5669 = g_run == _714;
    assign _5670 = ~ _5669;
    assign _5672 = _5670 & _5671;
    assign _5676 = _5672 ? _5675 : _755;
    assign _5667 = _332 == _2725;
    assign _5681 = _5667 ? _5680 : _5676;
    assign _4496 = _4495 ? _4493 : g_lim_0;
    assign _4497 = g_len_cap_0 ? _4496 : g_lim_0;
    assign _179 = _4497;
    always @(posedge _432) begin
        if (_430)
            g_lim_0 <= _477;
        else
            g_lim_0 <= _179;
    end
    assign _1166 = { _477,
                     g_lim_0 };
    assign _181 = host_lane1_frame_bits;
    assign _4488 = g_sr[3:0];
    assign _183 = host_lane1_len_max;
    assign _4489 = _183 < _4488;
    assign _4490 = _4489 ? _183 : _4488;
    assign _4492 = { _2403,
                     _4490,
                     _714 };
    assign _185 = host_lane1_skip;
    assign _4483 = { _3546,
                     _185 };
    assign _4493 = _4483 + _4492;
    assign _4494 = { _477,
                     _4493 };
    assign _4495 = _4494 < _181;
    assign _4518 = _4495 ? _2405 : g_len_known_0;
    assign _4504 = g_cnt[5:0];
    assign _4505 = _4504 == _316;
    assign _4500 = g_cnt[15:6];
    assign _4502 = _4500 == _2692;
    assign _4498 = ~ _318;
    assign _187 = host_lane1_len_en;
    assign _4499 = _187 & _4498;
    assign _4503 = _4499 & _4502;
    assign _4506 = _4503 & _4505;
    assign _4508 = _4506 ? _2405 : g_len_cap_0;
    assign _4509 = _1169 ? _4508 : g_len_cap_0;
    assign _4510 = _1154 ? _4509 : g_len_cap_0;
    assign _4511 = _1009 ? g_len_cap_0 : _4510;
    assign _4512 = _952 ? _4511 : g_len_cap_0;
    assign _4514 = g_len_cap_0 ? _2403 : _4512;
    assign _4516 = _766 ? _2403 : _4514;
    assign _188 = _4516;
    always @(posedge _432) begin
        if (_430)
            g_len_cap_0 <= _2403;
        else
            g_len_cap_0 <= _188;
    end
    assign _4519 = g_len_cap_0 ? _4518 : g_len_known_0;
    assign _4521 = _766 ? _2403 : _4519;
    assign _189 = _4521;
    always @(posedge _432) begin
        if (_430)
            g_len_known_0 <= _2403;
        else
            g_len_known_0 <= _189;
    end
    assign _1167 = g_len_known_0 ? _1166 : _181;
    assign _5659 = g_cnt + _6203;
    assign _5660 = _1169 ? _5659 : _5657;
    assign _5661 = _1154 ? _5660 : _5657;
    assign _5634 = _1009 ? _5633 : _1000;
    assign _4401 = _4393[7:7];
    assign _4400 = _4393[6:6];
    assign _4399 = _4393[5:5];
    assign _4398 = _4393[4:4];
    assign _4397 = _4393[3:3];
    assign _4396 = _4393[2:2];
    assign _4395 = _4393[1:1];
    assign _4391 = _4383[7:7];
    assign _4390 = _4383[6:6];
    assign _4389 = _4383[5:5];
    assign _4388 = _4383[4:4];
    assign _4387 = _4383[3:3];
    assign _4386 = _4383[2:2];
    assign _4385 = _4383[1:1];
    assign _497 = _250[127:120];
    assign _496 = _250[119:112];
    assign _495 = _250[111:104];
    assign _494 = _250[103:96];
    assign _493 = _250[95:88];
    assign _492 = _250[87:80];
    assign _491 = _250[79:72];
    assign _490 = _250[71:64];
    assign _489 = _250[63:56];
    assign _488 = _250[55:48];
    assign _487 = _250[47:40];
    assign _486 = _250[39:32];
    assign _485 = _250[31:24];
    assign _484 = _250[23:16];
    assign _483 = _250[15:8];
    assign _5317 = f_pkt_g0 | f_pkt_g1;
    assign _5325 = _5317 | f_pkt_gh;
    assign _5316 = f_fetch_rd | f_sweeping;
    assign _5326 = _5316 | _5325;
    assign _5327 = _5326 | _5191;
    assign _5311 = f_store_we | f_rmw_go;
    assign _191 = host_rec_wdata;
    assign _5307 = _250[7:0];
    assign _5304 = _5212[3:0];
    assign _5306 = _5304 == _2663;
    assign _5308 = _5306 ? _5232 : _5307;
    assign _5302 = _250[15:8];
    assign _5299 = _5212[3:0];
    assign _5301 = _5299 == _3265;
    assign _5303 = _5301 ? _5232 : _5302;
    assign _5297 = _250[23:16];
    assign _5295 = 4'b0010;
    assign _5294 = _5212[3:0];
    assign _5296 = _5294 == _5295;
    assign _5298 = _5296 ? _5232 : _5297;
    assign _5292 = _250[31:24];
    assign _5290 = 4'b0011;
    assign _5289 = _5212[3:0];
    assign _5291 = _5289 == _5290;
    assign _5293 = _5291 ? _5232 : _5292;
    assign _5287 = _250[39:32];
    assign _5285 = 4'b0100;
    assign _5284 = _5212[3:0];
    assign _5286 = _5284 == _5285;
    assign _5288 = _5286 ? _5232 : _5287;
    assign _5282 = _250[47:40];
    assign _5280 = 4'b0101;
    assign _5279 = _5212[3:0];
    assign _5281 = _5279 == _5280;
    assign _5283 = _5281 ? _5232 : _5282;
    assign _5277 = _250[55:48];
    assign _5275 = 4'b0110;
    assign _5274 = _5212[3:0];
    assign _5276 = _5274 == _5275;
    assign _5278 = _5276 ? _5232 : _5277;
    assign _5272 = _250[63:56];
    assign _5270 = 4'b0111;
    assign _5269 = _5212[3:0];
    assign _5271 = _5269 == _5270;
    assign _5273 = _5271 ? _5232 : _5272;
    assign _5267 = _250[71:64];
    assign _5264 = _5212[3:0];
    assign _5266 = _5264 == _2312;
    assign _5268 = _5266 ? _5232 : _5267;
    assign _5262 = _250[79:72];
    assign _5260 = 4'b1001;
    assign _5259 = _5212[3:0];
    assign _5261 = _5259 == _5260;
    assign _5263 = _5261 ? _5232 : _5262;
    assign _5257 = _250[87:80];
    assign _5255 = 4'b1010;
    assign _5254 = _5212[3:0];
    assign _5256 = _5254 == _5255;
    assign _5258 = _5256 ? _5232 : _5257;
    assign _5252 = _250[95:88];
    assign _5250 = 4'b1011;
    assign _5249 = _5212[3:0];
    assign _5251 = _5249 == _5250;
    assign _5253 = _5251 ? _5232 : _5252;
    assign _5247 = _250[103:96];
    assign _5245 = 4'b1100;
    assign _5244 = _5212[3:0];
    assign _5246 = _5244 == _5245;
    assign _5248 = _5246 ? _5232 : _5247;
    assign _5242 = _250[111:104];
    assign _5240 = 4'b1101;
    assign _5239 = _5212[3:0];
    assign _5241 = _5239 == _5240;
    assign _5243 = _5241 ? _5232 : _5242;
    assign _5237 = _250[119:112];
    assign _5235 = 4'b1110;
    assign _5234 = _5212[3:0];
    assign _5236 = _5234 == _5235;
    assign _5238 = _5236 ? _5232 : _5237;
    assign _193 = host_pkt_wdata;
    assign _4529 = _4525 ? _193 : _4528;
    assign _194 = _4529;
    always @(posedge _432) begin
        if (_430)
            _4528 <= _477;
        else
            _4528 <= _194;
    end
    assign f_pkt_pd1 = g_byte;
    assign _4533 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _196 = _4533;
    always @(posedge _432) begin
        if (_430)
            f_pkt_wd1 <= _477;
        else
            f_pkt_wd1 <= _196;
    end
    assign f_pkt_pd0 = g_byte_0;
    assign _4540 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _198 = _4540;
    always @(posedge _432) begin
        if (_430)
            f_pkt_wd0 <= _477;
        else
            f_pkt_wd0 <= _198;
    end
    always @* begin
        case (_2540)
        0:
            _5232 <= f_pkt_wd0;
        1:
            _5232 <= f_pkt_wd1;
        2:
            _5232 <= _4528;
        default:
            _5232 <= _4528;
        endcase
    end
    assign _5231 = _250[127:120];
    assign _5229 = 4'b1111;
    assign _5228 = _5212[3:0];
    assign _5230 = _5228 == _5229;
    assign _5233 = _5230 ? _5232 : _5231;
    assign _5309 = { _5233,
                     _5238,
                     _5243,
                     _5248,
                     _5253,
                     _5258,
                     _5263,
                     _5268,
                     _5273,
                     _5278,
                     _5283,
                     _5288,
                     _5293,
                     _5298,
                     _5303,
                     _5308 };
    assign _5310 = f_store_we ? _191 : _5309;
    always @(posedge _432) begin
        if (_5311)
            _5312[_5227] <= _5310;
    end
    assign _5222 = f_pf_n[1:0];
    assign _5221 = f_beat_r[1:0];
    assign _5223 = _1298 ? _5222 : _5221;
    assign f_beat = { gnd,
                      _5223 };
    assign _5225 = f_beat[1:0];
    assign _5226 = { _1296,
                     _5225 };
    assign _4544 = f_sw_cnt + _3728;
    assign _4542 = _3715 ? _2695 : f_sw_cnt;
    assign _4545 = f_sweeping ? _4544 : _4542;
    assign _199 = _4545;
    always @(posedge _432) begin
        if (_430)
            f_sw_cnt <= _2695;
        else
            f_sw_cnt <= _199;
    end
    assign _5219 = f_sw_cnt[11:4];
    assign _201 = host_rec_waddr;
    assign _5215 = f_pf_n[1:0];
    assign _4012 = _3994 ? _3973 : _3977;
    assign _4011 = _3997 ? _3982 : _3987;
    assign _4013 = _4008 ? _4012 : _4011;
    assign _4009 = _3997 | _3999;
    assign _4008 = _3994 | _3995;
    assign _4010 = _4008 | _4009;
    assign _4014 = _4010 ? _4013 : _3987;
    assign _4005 = _3976 ? _3973 : _3977;
    assign _4004 = _3985 ? _3982 : _3987;
    assign _4006 = _4001 ? _4005 : _4004;
    assign _4002 = _3985 | _3990;
    assign _4001 = _3976 | _3980;
    assign _4003 = _4001 | _4002;
    assign _4007 = _4003 ? _4006 : _3987;
    assign _2198 = _1802[62:62];
    assign _2197 = _2195 == _2663;
    assign _2199 = _2197 & _2198;
    assign _2200 = _2199 & f_tx_last;
    assign _2201 = ~ _2200;
    assign _2195 = _1802[61:58];
    always @* begin
        case (_2195)
        0:
            _2202 <= _2201;
        1:
            _2202 <= _1689;
        2:
            _2202 <= _1693;
        3:
            _2202 <= _1697;
        4:
            _2202 <= f_tx_empty;
        5:
            _2202 <= _1121;
        6:
            _2202 <= f_flag6;
        7:
            _2202 <= _1717;
        8:
            _2202 <= _542;
        9:
            _2202 <= _1029;
        10:
            _2202 <= _1032;
        11:
            _2202 <= _1035;
        12:
            _2202 <= _801;
        13:
            _2202 <= _1019;
        14:
            _2202 <= _1725;
        default:
            _2202 <= _1025;
        endcase
    end
    assign _2203 = _2202 ^ _2198;
    assign _3987 = _1802[110:105];
    assign _3988 = _3987 == _1296;
    assign _3989 = ~ _3988;
    assign f_valid3 = _1802[111:111];
    assign _3990 = f_valid3 & _3989;
    assign _3999 = _3990 & _2203;
    assign _2054 = _1796[62:62];
    assign _2053 = _2051 == _2663;
    assign _2055 = _2053 & _2054;
    assign _2056 = _2055 & f_tx_last;
    assign _2057 = ~ _2056;
    assign _2051 = _1796[61:58];
    always @* begin
        case (_2051)
        0:
            _2058 <= _2057;
        1:
            _2058 <= _1689;
        2:
            _2058 <= _1693;
        3:
            _2058 <= _1697;
        4:
            _2058 <= f_tx_empty;
        5:
            _2058 <= _1121;
        6:
            _2058 <= f_flag6;
        7:
            _2058 <= _1717;
        8:
            _2058 <= _542;
        9:
            _2058 <= _1029;
        10:
            _2058 <= _1032;
        11:
            _2058 <= _1035;
        12:
            _2058 <= _801;
        13:
            _2058 <= _1019;
        14:
            _2058 <= _1725;
        default:
            _2058 <= _1025;
        endcase
    end
    assign _2059 = _2058 ^ _2054;
    assign _3982 = _1796[110:105];
    assign _3983 = _3982 == _1296;
    assign _3984 = ~ _3983;
    assign f_valid2 = _1796[111:111];
    assign _3985 = f_valid2 & _3984;
    assign _3997 = _3985 & _2059;
    assign _1910 = _1790[62:62];
    assign _1909 = _1907 == _2663;
    assign _1911 = _1909 & _1910;
    assign _1912 = _1911 & f_tx_last;
    assign _1913 = ~ _1912;
    assign _1907 = _1790[61:58];
    always @* begin
        case (_1907)
        0:
            _1914 <= _1913;
        1:
            _1914 <= _1689;
        2:
            _1914 <= _1693;
        3:
            _1914 <= _1697;
        4:
            _1914 <= f_tx_empty;
        5:
            _1914 <= _1121;
        6:
            _1914 <= f_flag6;
        7:
            _1914 <= _1717;
        8:
            _1914 <= _542;
        9:
            _1914 <= _1029;
        10:
            _1914 <= _1032;
        11:
            _1914 <= _1035;
        12:
            _1914 <= _801;
        13:
            _1914 <= _1019;
        14:
            _1914 <= _1725;
        default:
            _1914 <= _1025;
        endcase
    end
    assign _1915 = _1914 ^ _1910;
    assign _3977 = _1790[110:105];
    assign _3978 = _3977 == _1296;
    assign _3979 = ~ _3978;
    assign _3980 = f_valid1 & _3979;
    assign _3995 = _3980 & _1915;
    assign _4549 = _1009 ? _2405 : _4547;
    assign _4547 = _967 ? _2405 : _1025;
    assign _4550 = _952 ? _4549 : _4547;
    assign _4552 = _766 ? _2403 : _4550;
    assign _4554 = _764 ? _2403 : _4552;
    assign _202 = _4554;
    always @(posedge _432) begin
        if (_430)
            _1025 <= _2403;
        else
            _1025 <= _202;
    end
    assign _4844 = _4573[7:0];
    assign _4845 = _4844 == _4643;
    assign _4810 = _4573[7:0];
    assign _4811 = _4810 + _4643;
    assign _4812 = { _477,
                     _4811 };
    assign _4806 = 16'b1010000000000001;
    assign _4804 = _4798[15:1];
    assign _4805 = { _2403,
                     _4804 };
    assign _4807 = _4805 ^ _4806;
    assign _4801 = _4798[15:1];
    assign _4802 = { _2403,
                     _4801 };
    assign _4794 = _4788[15:1];
    assign _4795 = { _2403,
                     _4794 };
    assign _4797 = _4795 ^ _4806;
    assign _4791 = _4788[15:1];
    assign _4792 = { _2403,
                     _4791 };
    assign _4784 = _4778[15:1];
    assign _4785 = { _2403,
                     _4784 };
    assign _4787 = _4785 ^ _4806;
    assign _4781 = _4778[15:1];
    assign _4782 = { _2403,
                     _4781 };
    assign _4774 = _4768[15:1];
    assign _4775 = { _2403,
                     _4774 };
    assign _4777 = _4775 ^ _4806;
    assign _4771 = _4768[15:1];
    assign _4772 = { _2403,
                     _4771 };
    assign _4764 = _4758[15:1];
    assign _4765 = { _2403,
                     _4764 };
    assign _4767 = _4765 ^ _4806;
    assign _4761 = _4758[15:1];
    assign _4762 = { _2403,
                     _4761 };
    assign _4754 = _4748[15:1];
    assign _4755 = { _2403,
                     _4754 };
    assign _4757 = _4755 ^ _4806;
    assign _4751 = _4748[15:1];
    assign _4752 = { _2403,
                     _4751 };
    assign _4744 = _4738[15:1];
    assign _4745 = { _2403,
                     _4744 };
    assign _4747 = _4745 ^ _4806;
    assign _4741 = _4738[15:1];
    assign _4742 = { _2403,
                     _4741 };
    assign _4734 = _4728[15:1];
    assign _4735 = { _2403,
                     _4734 };
    assign _4737 = _4735 ^ _4806;
    assign _4731 = _4728[15:1];
    assign _4732 = { _2403,
                     _4731 };
    assign _4727 = { _477,
                     _4643 };
    assign _4728 = _4573 ^ _4727;
    assign _4729 = _4728[0:0];
    assign _4738 = _4729 ? _4737 : _4732;
    assign _4739 = _4738[0:0];
    assign _4748 = _4739 ? _4747 : _4742;
    assign _4749 = _4748[0:0];
    assign _4758 = _4749 ? _4757 : _4752;
    assign _4759 = _4758[0:0];
    assign _4768 = _4759 ? _4767 : _4762;
    assign _4769 = _4768[0:0];
    assign _4778 = _4769 ? _4777 : _4772;
    assign _4779 = _4778[0:0];
    assign _4788 = _4779 ? _4787 : _4782;
    assign _4789 = _4788[0:0];
    assign _4798 = _4789 ? _4797 : _4792;
    assign _4799 = _4798[0:0];
    assign _4808 = _4799 ? _4807 : _4802;
    assign _4722 = 8'b00000111;
    assign _4719 = _4714[6:0];
    assign _4721 = { _4719,
                     _2403 };
    assign _4723 = _4721 ^ _4722;
    assign _4716 = _4714[6:0];
    assign _4718 = { _4716,
                     _2403 };
    assign _4709 = _4704[6:0];
    assign _4711 = { _4709,
                     _2403 };
    assign _4713 = _4711 ^ _4722;
    assign _4706 = _4704[6:0];
    assign _4708 = { _4706,
                     _2403 };
    assign _4699 = _4694[6:0];
    assign _4701 = { _4699,
                     _2403 };
    assign _4703 = _4701 ^ _4722;
    assign _4696 = _4694[6:0];
    assign _4698 = { _4696,
                     _2403 };
    assign _4689 = _4684[6:0];
    assign _4691 = { _4689,
                     _2403 };
    assign _4693 = _4691 ^ _4722;
    assign _4686 = _4684[6:0];
    assign _4688 = { _4686,
                     _2403 };
    assign _4679 = _4674[6:0];
    assign _4681 = { _4679,
                     _2403 };
    assign _4683 = _4681 ^ _4722;
    assign _4676 = _4674[6:0];
    assign _4678 = { _4676,
                     _2403 };
    assign _4669 = _4664[6:0];
    assign _4671 = { _4669,
                     _2403 };
    assign _4673 = _4671 ^ _4722;
    assign _4666 = _4664[6:0];
    assign _4668 = { _4666,
                     _2403 };
    assign _4659 = _4654[6:0];
    assign _4661 = { _4659,
                     _2403 };
    assign _4663 = _4661 ^ _4722;
    assign _4656 = _4654[6:0];
    assign _4658 = { _4656,
                     _2403 };
    assign _4649 = _4644[6:0];
    assign _4651 = { _4649,
                     _2403 };
    assign _4653 = _4651 ^ _4722;
    assign _4646 = _4644[6:0];
    assign _4648 = { _4646,
                     _2403 };
    always @(posedge _432) begin
        if (_430)
            _4642 <= _477;
        else
            _4642 <= _4639;
    end
    assign _4576 = _209[2:2];
    assign _4643 = _4576 ? _4642 : f_eng_d;
    assign _4575 = _4573[7:0];
    assign _4644 = _4575 ^ _4643;
    assign _4645 = _4644[7:7];
    assign _4654 = _4645 ? _4653 : _4648;
    assign _4655 = _4654[7:7];
    assign _4664 = _4655 ? _4663 : _4658;
    assign _4665 = _4664[7:7];
    assign _4674 = _4665 ? _4673 : _4668;
    assign _4675 = _4674[7:7];
    assign _4684 = _4675 ? _4683 : _4678;
    assign _4685 = _4684[7:7];
    assign _4694 = _4685 ? _4693 : _4688;
    assign _4695 = _4694[7:7];
    assign _4704 = _4695 ? _4703 : _4698;
    assign _4705 = _4704[7:7];
    assign _4714 = _4705 ? _4713 : _4708;
    assign _4715 = _4714[7:7];
    assign _4724 = _4715 ? _4723 : _4718;
    assign _4725 = { _477,
                     _4724 };
    assign _4569 = _4555 == _2725;
    assign _4572 = _4569 ? _2677 : _2233;
    assign _4816 = _4555 == _3546;
    assign _4818 = _4816 ? _2233 : _4572;
    assign _4814 = _4564 ? _4813 : _462;
    assign _4819 = _4558 ? _4818 : _4814;
    assign _203 = _4819;
    always @(posedge _432) begin
        if (_430)
            _462 <= _2233;
        else
            _462 <= _203;
    end
    assign _4835 = _4564 ? _2403 : _4567;
    assign _4831 = f_w_rx_pin[2:2];
    assign _4829 = f_w_rx_op == _3546;
    assign _4830 = _2250 & _4829;
    assign _4832 = _4830 & _4831;
    assign _4827 = _4826 | _296;
    assign _4833 = _4827 | _4832;
    assign _4837 = _4833 ? _2405 : _4835;
    assign _4839 = _4558 ? _2403 : _4837;
    assign _204 = _4839;
    always @(posedge _432) begin
        if (_430)
            _4567 <= _2403;
        else
            _4567 <= _204;
    end
    assign _4573 = _4567 ? _4572 : _462;
    always @* begin
        case (_4555)
        0:
            _4813 <= _4573;
        1:
            _4813 <= _4725;
        2:
            _4813 <= _4808;
        default:
            _4813 <= _4812;
        endcase
    end
    assign _4843 = _4813 == _2233;
    assign _4841 = _4555 == _2640;
    assign _4846 = _4841 ? _4845 : _4843;
    assign _4560 = f_act_en & _2366;
    always @(posedge _432) begin
        if (_430)
            _4563 <= _2403;
        else
            _4563 <= _4560;
    end
    assign _4559 = _209[2:2];
    assign _4564 = _4559 ? _4563 : f_eng_push;
    assign _4847 = _4564 ? _4846 : _1724;
    assign _4555 = _209[1:0];
    assign _4557 = _4555 == _3546;
    assign _4558 = _2498 | _4557;
    assign _4849 = _4558 ? _2403 : _4847;
    assign _205 = _4849;
    always @(posedge _432) begin
        if (_430)
            _1724 <= _2403;
        else
            _1724 <= _205;
    end
    assign _4852 = _1154 ? _4851 : g_sr;
    assign _4853 = _1009 ? g_sr : _4852;
    assign _4854 = _952 ? _4853 : g_sr;
    assign _4856 = _766 ? _2233 : _4854;
    assign _206 = _4856;
    always @(posedge _432) begin
        if (_430)
            g_sr <= _2233;
        else
            g_sr <= _206;
    end
    assign _4850 = g_sr[14:0];
    assign _4851 = { _4850,
                     _1000 };
    assign _4858 = _4851 ^ _213;
    assign _4859 = _4858 & _211;
    assign _4861 = _4859 == _2233;
    assign _4857 = ~ _318;
    assign _4862 = _4857 & _4861;
    assign _4864 = _4862 ? _2405 : _1022;
    assign _4865 = _1154 ? _4864 : _1022;
    assign _4866 = _1009 ? _1022 : _4865;
    assign _4867 = _952 ? _4866 : _1022;
    assign _4869 = _766 ? _2403 : _4867;
    assign _4871 = _764 ? _2403 : _4869;
    assign _207 = _4871;
    always @(posedge _432) begin
        if (_430)
            _1022 <= _2403;
        else
            _1022 <= _207;
    end
    assign _209 = host_crc_cfg;
    assign _1718 = _209[1:0];
    assign _1720 = _1718 == _3546;
    assign _1721 = ~ _1720;
    assign _1725 = _1721 ? _1724 : _1022;
    assign _211 = host_lane1_sync_mask;
    assign _213 = host_lane1_sync;
    assign _4904 = g_crc[31:16];
    assign _4905 = _4904 ^ _213;
    assign _4906 = _4905 & _211;
    assign _4908 = _4906 == _2233;
    assign _4879 = _1000 == _4166;
    assign _4880 = ~ _4879;
    assign _4882 = _4878 ? _4881 : g_crc_bad;
    assign _4883 = _1154 ? _4882 : g_crc_bad;
    assign _4884 = _1009 ? g_crc_bad : _4883;
    assign _4885 = _952 ? _4884 : g_crc_bad;
    assign _4887 = _766 ? _2403 : _4885;
    assign _214 = _4887;
    always @(posedge _432) begin
        if (_430)
            g_crc_bad <= _2403;
        else
            g_crc_bad <= _214;
    end
    assign _4881 = g_crc_bad | _4880;
    assign _4898 = ~ _4881;
    assign _4897 = g_left == _6052;
    assign _4899 = _4897 ? _4898 : _1019;
    assign _4900 = _4878 ? _4899 : _1019;
    assign _4901 = _1154 ? _4900 : _1019;
    assign _4902 = _1009 ? _1019 : _4901;
    assign _4903 = _952 ? _4902 : _1019;
    assign _4891 = ~ _764;
    assign _4889 = ~ _766;
    assign _4888 = g_rx_push & _318;
    assign _4890 = _4888 & _4889;
    assign _4892 = _4890 & _4891;
    assign _215 = _4892;
    always @(posedge _432) begin
        if (_430)
            g_resid_chk <= _2403;
        else
            g_resid_chk <= _215;
    end
    assign _4909 = g_resid_chk ? _4908 : _4903;
    assign _4911 = _766 ? _2403 : _4909;
    assign _4913 = _764 ? _2403 : _4911;
    assign _216 = _4913;
    always @(posedge _432) begin
        if (_430)
            _1019 <= _2403;
        else
            _1019 <= _216;
    end
    assign _4978 = _754 ? _2405 : _4976;
    assign _4949 = _1098 ? _4948 : _4916;
    assign _4950 = _1090 ? _4949 : _4916;
    assign _217 = _4950;
    always @(posedge _432) begin
        if (_430)
            _4916 <= _2403;
        else
            _4916 <= _217;
    end
    assign _4962 = ~ _4948;
    assign _4960 = ~ f_lane0_out;
    assign _4961 = _4948 ? f_lane0_out : _4960;
    always @* begin
        case (_402)
        0:
            _4963 <= _4948;
        1:
            _4963 <= _4961;
        2:
            _4963 <= _4962;
        default:
            _4963 <= _4948;
        endcase
    end
    assign _4964 = _1098 ? _4963 : _2405;
    assign _4965 = _1090 ? _4964 : f_lane0_out;
    assign _4957 = ~ _1089;
    assign _4954 = _402 == _2725;
    assign _4951 = ~ _411;
    assign _4952 = _509 & _4951;
    assign _4955 = _4952 & _4954;
    assign _4956 = _4955 & _696;
    assign _4958 = _4956 & _4957;
    assign _4966 = _4958 ? _4916 : _4965;
    assign _4968 = _712 ? _2405 : _4966;
    assign _4970 = _1073 ? _2405 : _4968;
    assign _4972 = _504 ? _2405 : _4970;
    assign _4974 = _502 ? _2405 : _4972;
    assign _218 = _4974;
    always @(posedge _432) begin
        if (_430)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _218;
    end
    assign _710 = _525 == f_lane0_out;
    assign _711 = ~ _710;
    assign _704 = _402 == _2725;
    assign _705 = ~ _704;
    assign _701 = ~ _406;
    assign _220 = host_lane0_readback;
    assign _698 = ~ _411;
    assign _699 = _509 & _698;
    assign _700 = _699 & _220;
    assign _702 = _700 & _701;
    assign _706 = _702 & _705;
    assign _707 = _706 & _696;
    assign _712 = _707 & _711;
    assign _4976 = _712 ? _2405 : _1035;
    assign _4979 = _697 ? _4978 : _4976;
    assign _4981 = _504 ? _2403 : _4979;
    assign _4983 = _502 ? _2403 : _4981;
    assign _221 = _4983;
    always @(posedge _432) begin
        if (_430)
            _1035 <= _2403;
        else
            _1035 <= _221;
    end
    assign _4986 = _1038 ? _4985 : g_sr_0;
    assign _4987 = _754 ? g_sr_0 : _4986;
    assign _4988 = _697 ? _4987 : g_sr_0;
    assign _4990 = _504 ? _2233 : _4988;
    assign _222 = _4990;
    always @(posedge _432) begin
        if (_430)
            g_sr_0 <= _2233;
        else
            g_sr_0 <= _222;
    end
    assign _4984 = g_sr_0[14:0];
    assign _4985 = { _4984,
                     _745 };
    assign _4992 = _4985 ^ _227;
    assign _4993 = _4992 & _225;
    assign _4995 = _4993 == _2233;
    assign _4991 = ~ _374;
    assign _4996 = _4991 & _4995;
    assign _4998 = _4996 ? _2405 : _1032;
    assign _4999 = _1038 ? _4998 : _1032;
    assign _5000 = _754 ? _1032 : _4999;
    assign _5001 = _697 ? _5000 : _1032;
    assign _5003 = _504 ? _2403 : _5001;
    assign _5005 = _502 ? _2403 : _5003;
    assign _223 = _5005;
    always @(posedge _432) begin
        if (_430)
            _1032 <= _2403;
        else
            _1032 <= _223;
    end
    assign _225 = host_lane0_sync_mask;
    assign _227 = host_lane0_sync;
    assign _5038 = g_crc_0[31:16];
    assign _5039 = _5038 ^ _227;
    assign _5040 = _5039 & _225;
    assign _5042 = _5040 == _2233;
    assign _5013 = _745 == _4921;
    assign _5014 = ~ _5013;
    assign _5016 = _5012 ? _5015 : g_crc_bad_0;
    assign _5017 = _1038 ? _5016 : g_crc_bad_0;
    assign _5018 = _754 ? g_crc_bad_0 : _5017;
    assign _5019 = _697 ? _5018 : g_crc_bad_0;
    assign _5021 = _504 ? _2403 : _5019;
    assign _228 = _5021;
    always @(posedge _432) begin
        if (_430)
            g_crc_bad_0 <= _2403;
        else
            g_crc_bad_0 <= _228;
    end
    assign _5015 = g_crc_bad_0 | _5014;
    assign _5032 = ~ _5015;
    assign _5031 = g_left_0 == _6052;
    assign _5033 = _5031 ? _5032 : _1029;
    assign _5034 = _5012 ? _5033 : _1029;
    assign _5035 = _1038 ? _5034 : _1029;
    assign _5036 = _754 ? _1029 : _5035;
    assign _5037 = _697 ? _5036 : _1029;
    assign _5025 = ~ _502;
    assign _5023 = ~ _504;
    assign _5022 = g_rx_push_0 & _374;
    assign _5024 = _5022 & _5023;
    assign _5026 = _5024 & _5025;
    assign _229 = _5026;
    always @(posedge _432) begin
        if (_430)
            g_resid_chk_0 <= _2403;
        else
            g_resid_chk_0 <= _229;
    end
    assign _5043 = g_resid_chk_0 ? _5042 : _5037;
    assign _5045 = _504 ? _2403 : _5043;
    assign _5047 = _502 ? _2403 : _5045;
    assign _230 = _5047;
    always @(posedge _432) begin
        if (_430)
            _1029 <= _2403;
        else
            _1029 <= _230;
    end
    assign _232 = host_match_addr;
    assign _1716 = _232[6:0];
    assign _1715 = f_rx_sr[7:1];
    assign _1717 = _1715 == _1716;
    assign _1713 = f_rx_sr[7:7];
    assign _1711 = f_rx_sr[6:6];
    assign _1709 = f_rx_sr[5:5];
    assign _1707 = f_rx_sr[4:4];
    assign _1705 = f_rx_sr[3:3];
    assign _1703 = f_rx_sr[2:2];
    assign _1701 = f_rx_sr[1:1];
    assign _1700 = f_rx_sr[0:0];
    assign _1702 = _1700 ^ _1701;
    assign _1704 = _1702 ^ _1703;
    assign _1706 = _1704 ^ _1705;
    assign _1708 = _1706 ^ _1707;
    assign _1710 = _1708 ^ _1709;
    assign _1712 = _1710 ^ _1711;
    assign f_flag6 = _1712 ^ _1713;
    assign _5085 = f_rx_used + _6052;
    assign _5083 = f_rx_used - _6052;
    assign _5086 = _3332 ? _5085 : _5083;
    assign _5079 = f_rx_rc - _6052;
    assign _5080 = _3346 ? _5079 : f_rx_rc;
    assign _5075 = ~ _296;
    assign _5069 = ~ f_eng_push;
    assign _5070 = _4826 & _5069;
    assign _5058 = _4826 & f_eng_push;
    assign _5057 = _5056 | _4826;
    assign _5059 = _2295 ? _5058 : _5057;
    assign _5052 = ~ _2295;
    assign _5053 = _5052 & _4826;
    assign _5060 = f_eng_wait ? _5059 : _5053;
    assign _5049 = ~ f_eng_push;
    assign _5048 = ~ f_eng_wait;
    assign _5050 = _5048 & _5049;
    assign _5051 = _296 | _5050;
    assign _5062 = _5051 ? _2403 : _5060;
    assign _233 = _5062;
    always @(posedge _432) begin
        if (_430)
            _5056 <= _2403;
        else
            _5056 <= _233;
    end
    assign _5071 = _5056 | _5070;
    assign _5068 = f_eng_wait & _2295;
    assign _5072 = _5068 & _5071;
    assign _5065 = ~ f_eng_push;
    assign _5066 = _5065 | _2295;
    assign _4822 = f_w_rx_pin[1:1];
    assign _4820 = ~ f_entry_now;
    assign _4821 = _2268 & _4820;
    assign _4823 = _4821 & _4822;
    always @(posedge _432) begin
        if (_430)
            _4826 <= _2403;
        else
            _4826 <= _4823;
    end
    assign _5063 = ~ f_eng_wait;
    assign _5064 = _5063 & _4826;
    assign _5067 = _5064 & _5066;
    assign _5073 = _5067 | _5072;
    assign _234 = _5073;
    assign _5076 = _234 & _5075;
    assign _5074 = ~ _294;
    assign _5077 = _5074 | _5076;
    assign _5088 = _5077 ? _5087 : _5080;
    always @(posedge _432) begin
        if (_430)
            _5091 <= _1295;
        else
            _5091 <= _5088;
    end
    assign f_rx_rc = _5091;
    assign _3328 = f_rx_rc == _1295;
    assign _3345 = ~ _3328;
    assign _237 = host_rx_pop;
    assign _3346 = _237 & _3345;
    assign _3331 = ~ _296;
    assign _3329 = ~ _1121;
    assign _5098 = ~ _5097;
    assign _5094 = f_eng_wait | f_eng_push;
    assign _5092 = _1153 | _1235;
    assign _5093 = _1119 | _5092;
    assign _5095 = _5093 | _5094;
    assign _5099 = _5095 & _5098;
    assign f_rx_push = _5099;
    assign _3330 = f_rx_push & _3329;
    assign _3332 = _3330 & _3331;
    assign _5081 = _3332 ^ _3346;
    assign _5087 = _5081 ? _5086 : f_rx_used;
    assign _5100 = _296 ? _5080 : _5087;
    always @(posedge _432) begin
        if (_430)
            _5103 <= _1295;
        else
            _5103 <= _5100;
    end
    assign f_rx_used = _5103;
    assign _1121 = f_rx_used == _1122;
    assign _1697 = f_rx_sr[0:0];
    assign _5123 = f_tx_sr[7:1];
    assign _5124 = { vdd,
                     _5123 };
    assign _5119 = f_tx_sr[7:4];
    assign _5120 = { _5229,
                     _5119 };
    assign _5116 = f_tx_sr[7:2];
    assign _5117 = { _2640,
                     _5116 };
    assign _5113 = f_tx_sr[7:1];
    assign _5114 = { vdd,
                     _5113 };
    assign _3608 = f_w_rx_pin[1:0];
    assign _3606 = f_w_rx_op == _3546;
    assign _3609 = _3606 ? _3608 : _3546;
    always @* begin
        case (_3609)
        0:
            _5122 <= _5114;
        1:
            _5122 <= _5117;
        2:
            _5122 <= _5120;
        default:
            _5122 <= _1142;
        endcase
    end
    assign _5125 = f_entry_now ? _5124 : _5122;
    assign _5111 = _4639[7:7];
    assign _5110 = _4639[6:6];
    assign _5109 = _4639[5:5];
    assign _5108 = _4639[4:4];
    assign _5107 = _4639[3:3];
    assign _5106 = _4639[2:2];
    assign _5105 = _4639[1:1];
    assign _5104 = _4639[0:0];
    assign _5112 = { _5104,
                     _5105,
                     _5106,
                     _5107,
                     _5108,
                     _5109,
                     _5110,
                     _5111 };
    assign _4639 = f_tx_empty ? _1142 : _4379;
    always @* begin
        case (f_a_tx_op)
        0:
            _5126 <= f_tx_sr;
        1:
            _5126 <= _4639;
        2:
            _5126 <= _5112;
        default:
            _5126 <= _5125;
        endcase
    end
    assign _5127 = f_act_en ? _5126 : f_tx_sr;
    assign _240 = _5127;
    always @(posedge _432) begin
        if (_430)
            f_tx_sr <= _477;
        else
            f_tx_sr <= _240;
    end
    assign _1693 = f_tx_sr[0:0];
    assign _242 = host_cnt_b;
    assign _5140 = _465 + _1146;
    assign _244 = host_cnt_a;
    assign _246 = host_cnt_updown;
    assign _5141 = _246 ? _5140 : _244;
    assign _5138 = _465 - _1146;
    assign _5134 = _2358[30:29];
    assign _5133 = _1434[30:29];
    assign _5135 = _1298 ? _5134 : _5133;
    assign _5131 = _1802[99:98];
    assign _5130 = _1796[99:98];
    assign _5129 = _1790[99:98];
    assign _5128 = _1327[99:98];
    always @* begin
        case (f_winner)
        0:
            _5132 <= _5128;
        1:
            _5132 <= _5129;
        2:
            _5132 <= _5130;
        default:
            _5132 <= _5131;
        endcase
    end
    assign _5136 = f_entry_now ? _5135 : _5132;
    always @* begin
        case (_5136)
        0:
            _5142 <= _465;
        1:
            _5142 <= _5138;
        2:
            _5142 <= _5141;
        default:
            _5142 <= _242;
        endcase
    end
    assign _5143 = f_act_en ? _5142 : _465;
    assign _247 = _5143;
    always @(posedge _432) begin
        if (_430)
            _465 <= _477;
        else
            _465 <= _247;
    end
    assign _1689 = _465 == _477;
    assign f_tx_head_mark = _4378[8:8];
    assign _5150 = ~ f_tx_empty;
    assign _5152 = _5150 & f_tx_head_mark;
    assign _5147 = f_a_tx_op == _2725;
    assign _5145 = f_a_tx_op == _2724;
    assign _5148 = _5145 | _5147;
    assign _5149 = f_act_en & _5148;
    assign _5153 = _5149 ? _5152 : f_tx_last;
    assign _248 = _5153;
    always @(posedge _432) begin
        if (_430)
            f_tx_last <= _2403;
        else
            f_tx_last <= _248;
    end
    assign _1681 = _1327[62:62];
    assign _1680 = _1678 == _2663;
    assign _1682 = _1680 & _1681;
    assign _1686 = _1682 & f_tx_last;
    assign _1687 = ~ _1686;
    assign _1678 = _1327[61:58];
    always @* begin
        case (_1678)
        0:
            _1726 <= _1687;
        1:
            _1726 <= _1689;
        2:
            _1726 <= _1693;
        3:
            _1726 <= _1697;
        4:
            _1726 <= f_tx_empty;
        5:
            _1726 <= _1121;
        6:
            _1726 <= f_flag6;
        7:
            _1726 <= _1717;
        8:
            _1726 <= _542;
        9:
            _1726 <= _1029;
        10:
            _1726 <= _1032;
        11:
            _1726 <= _1035;
        12:
            _1726 <= _801;
        13:
            _1726 <= _1019;
        14:
            _1726 <= _1725;
        default:
            _1726 <= _1025;
        endcase
    end
    assign _1727 = _1726 ^ _1681;
    assign _3994 = _3976 & _1727;
    assign _3996 = _3994 | _3995;
    assign _3998 = _3996 | _3997;
    assign _4000 = _3998 | _3999;
    assign _4015 = _4000 ? _4014 : _4007;
    assign _5154 = _4019 ? _4015 : f_pf_loc;
    assign _249 = _5154;
    always @(posedge _432) begin
        if (_430)
            f_pf_loc <= _1295;
        else
            f_pf_loc <= _249;
    end
    assign _5216 = { f_pf_loc,
                     _5215 };
    assign _5214 = _5213[11:4];
    assign _5217 = _5191 ? _5216 : _5214;
    assign _5218 = f_store_we ? _201 : _5217;
    assign _5220 = f_sweeping ? _5219 : _5218;
    assign _5227 = f_fetch_rd ? _5226 : _5220;
    assign _5313 = _5312[_5227];
    always @(posedge _432) begin
        if (_5327)
            _5328 <= _5313;
    end
    assign _250 = _5328;
    assign _482 = _250[7:0];
    always @* begin
        case (_2540)
        0:
            _5212 <= f_pkt_wa0;
        1:
            _5212 <= f_pkt_wa1;
        2:
            _5212 <= _5199;
        default:
            _5212 <= _5199;
        endcase
    end
    assign _5209 = f_pkt_addr0[11:0];
    assign _5329 = f_pkt_addr0[11:0];
    assign _5330 = f_pkt_acc0 ? _5329 : f_pkt_wa0;
    assign _251 = _5330;
    always @(posedge _432) begin
        if (_430)
            f_pkt_wa0 <= _2740;
        else
            f_pkt_wa0 <= _251;
    end
    assign _5210 = f_pkt_tx_req0 ? _5209 : f_pkt_wa0;
    assign _5203 = f_pkt_addr1[11:0];
    assign _5331 = f_pkt_addr1[11:0];
    assign _5332 = f_pkt_acc1 ? _5331 : f_pkt_wa1;
    assign _252 = _5332;
    always @(posedge _432) begin
        if (_430)
            f_pkt_wa1 <= _2740;
        else
            f_pkt_wa1 <= _252;
    end
    assign _5204 = f_pkt_tx_req1 ? _5203 : f_pkt_wa1;
    assign _4524 = ~ f_sweeping;
    assign _254 = host_pkt_addr;
    assign _2455 = { gnd,
                     _254 };
    assign _2458 = _2455 < _2457;
    assign _2459 = _257 & _2458;
    assign _5336 = ~ _5335;
    assign _5337 = f_pkt_gh & _5336;
    assign _255 = _5337;
    always @(posedge _432) begin
        if (_430)
            _475 <= _2403;
        else
            _475 <= _255;
    end
    assign _5343 = _2540 == _2725;
    assign _5344 = f_rmw_go & _5343;
    assign _257 = host_pkt_we;
    assign _5338 = _4525 ? _257 : _5335;
    assign _258 = _5338;
    always @(posedge _432) begin
        if (_430)
            _5335 <= _2403;
        else
            _5335 <= _258;
    end
    assign _5340 = ~ _5335;
    assign _5321 = f_pkt_tx_req1 | _5177;
    assign _5322 = ~ _5321;
    assign _5318 = f_pkt_tx_req0 | _4147;
    assign _5319 = ~ _5318;
    assign _5320 = _4127 & _5319;
    assign _5323 = _5320 & _5322;
    assign f_pkt_gh = _5323 & _5183;
    assign _5341 = f_pkt_gh & _5340;
    assign _5345 = _5341 | _5344;
    assign _5347 = _5345 ? _2403 : _5183;
    assign _5349 = _4525 ? _2405 : _5347;
    assign _5351 = f_spec_we ? _2403 : _5349;
    assign _259 = _5351;
    always @(posedge _432) begin
        if (_430)
            _5183 <= _2403;
        else
            _5183 <= _259;
    end
    assign _5352 = _5183 | _475;
    assign _260 = _5352;
    assign _2460 = _260 | _2459;
    assign _2461 = _262 & _2460;
    assign _4522 = ~ _2461;
    assign _262 = host_pkt_req;
    assign _4523 = _262 & _4522;
    assign _4525 = _4523 & _4524;
    assign _5353 = _4525 ? _254 : _5199;
    assign _263 = _5353;
    always @(posedge _432) begin
        if (_430)
            _5199 <= _2740;
        else
            _5199 <= _263;
    end
    assign _5205 = f_pkt_g1 ? _5204 : _5199;
    assign _5211 = f_pkt_g0 ? _5210 : _5205;
    assign _5213 = f_rmw_go ? _5212 : _5211;
    assign _5354 = _5213[3:0];
    assign _264 = _5354;
    always @(posedge _432) begin
        if (_430)
            _481 <= _2663;
        else
            _481 <= _264;
    end
    always @* begin
        case (_481)
        0:
            _498 <= _482;
        1:
            _498 <= _483;
        2:
            _498 <= _484;
        3:
            _498 <= _485;
        4:
            _498 <= _486;
        5:
            _498 <= _487;
        6:
            _498 <= _488;
        7:
            _498 <= _489;
        8:
            _498 <= _490;
        9:
            _498 <= _491;
        10:
            _498 <= _492;
        11:
            _498 <= _493;
        12:
            _498 <= _494;
        13:
            _498 <= _495;
        14:
            _498 <= _496;
        default:
            _498 <= _497;
        endcase
    end
    assign _5176 = _340 & _354;
    assign _5177 = _5176 & f_pkt_wv1;
    assign _2553 = f_pkt_addr1 < _2457;
    assign _2554 = ~ _2553;
    assign _2548 = { gnd,
                     _468 };
    assign _266 = host_pkt1_start;
    assign _2547 = { gnd,
                     _266 };
    assign f_pkt_addr1 = _2547 + _2548;
    assign _2550 = f_pkt_addr1[12:12];
    assign _2551 = ~ _2550;
    assign _268 = host_pkt1_len;
    assign _5367 = 12'b000000000001;
    assign _5368 = _468 + _5367;
    assign _5365 = _468 + _5367;
    assign _5363 = f_pkt_g1 & f_pkt_tx_req1;
    assign _5366 = _5363 ? _5365 : _468;
    assign _2542 = _2540 == _2724;
    assign f_pkt_wr1 = f_rmw_go & _2542;
    assign _5356 = f_pkt_wr1 ? _2403 : f_pkt_wv1;
    assign _5358 = f_pkt_acc1 ? _2405 : _5356;
    assign _5360 = f_spec_we ? _2403 : _5358;
    assign _269 = _5360;
    always @(posedge _432) begin
        if (_430)
            f_pkt_wv1 <= _2403;
        else
            f_pkt_wv1 <= _269;
    end
    assign _2518 = ~ f_pkt_wv1;
    assign _2544 = _2518 | f_pkt_wr1;
    assign _2513 = _340 & _354;
    assign f_pkt_push1 = _1232 & _2513;
    assign _2545 = f_pkt_push1 & _2544;
    assign f_pkt_acc1 = _2545 & _2555;
    assign _5369 = f_pkt_acc1 ? _5368 : _5366;
    assign _5371 = _5362 ? _2740 : _5369;
    assign _270 = _5371;
    always @(posedge _432) begin
        if (_430)
            _468 <= _2740;
        else
            _468 <= _270;
    end
    assign _2546 = _468 < _268;
    assign _2552 = _2546 & _2551;
    assign _2555 = _2552 & _2554;
    assign _5173 = ~ _5172;
    assign _5168 = ~ _5167;
    assign _2415 = _793 | _771;
    assign _5379 = _5362 ? _2405 : _5162;
    assign _5381 = _5377 ? _2403 : _5379;
    assign _271 = _5381;
    always @(posedge _432) begin
        if (_430)
            _5162 <= _2403;
        else
            _5162 <= _271;
    end
    assign _5158 = ~ _354;
    assign _5159 = _340 & _5158;
    assign _5163 = _5159 & _5162;
    assign _5164 = _5163 & _2415;
    assign _5169 = _5164 & _5168;
    assign _5174 = _5169 & _5173;
    assign f_pkt_tx_req1 = _5174 & _2555;
    assign _5195 = f_pkt_tx_req1 | _5177;
    assign _5405 = f_pkt_wr0 ? _2403 : f_pkt_wv0;
    assign _457 = 7'b1000000;
    assign _5385 = _457 < _273;
    assign _273 = host_spec_locs;
    assign _5383 = _273 == _2720;
    assign _5386 = _5383 | _5385;
    assign _5388 = _5386 ? _457 : _273;
    assign _5389 = f_spec_we ? _5388 : _459;
    assign _274 = _5389;
    always @(posedge _432) begin
        if (_430)
            _459 <= _457;
        else
            _459 <= _274;
    end
    assign _2457 = { _459,
                     _1295 };
    assign _2577 = f_pkt_addr0 < _2457;
    assign _2578 = ~ _2577;
    assign _2572 = { gnd,
                     _471 };
    assign _276 = host_pkt0_start;
    assign _2571 = { gnd,
                     _276 };
    assign f_pkt_addr0 = _2571 + _2572;
    assign _2574 = f_pkt_addr0[12:12];
    assign _2575 = ~ _2574;
    assign _278 = host_pkt0_len;
    assign _5395 = _471 + _5367;
    assign _5392 = _471 + _5367;
    assign _5390 = f_pkt_g0 & f_pkt_tx_req0;
    assign _5393 = _5390 ? _5392 : _471;
    assign _5396 = f_pkt_acc0 ? _5395 : _5393;
    assign _5398 = _4124 ? _2740 : _5396;
    assign _279 = _5398;
    always @(posedge _432) begin
        if (_430)
            _471 <= _2740;
        else
            _471 <= _279;
    end
    assign _2570 = _471 < _278;
    assign _2576 = _2570 & _2575;
    assign _2579 = _2576 & _2578;
    assign _5401 = f_pkt_g1 ? _2724 : _2725;
    assign _5403 = f_pkt_g0 ? _3546 : _5401;
    assign _280 = _5403;
    always @(posedge _432) begin
        if (_430)
            _2540 <= _3546;
        else
            _2540 <= _280;
    end
    assign _2566 = _2540 == _3546;
    assign _2536 = ~ _2535;
    assign f_rmw_go = _2521 & _2536;
    assign f_pkt_wr0 = f_rmw_go & _2566;
    assign _2564 = ~ f_pkt_wv0;
    assign _2568 = _2564 | f_pkt_wr0;
    assign _2559 = _413 & _411;
    assign f_pkt_push0 = _1116 & _2559;
    assign _2569 = f_pkt_push0 & _2568;
    assign f_pkt_acc0 = _2569 & _2579;
    assign _5407 = f_pkt_acc0 ? _2405 : _5405;
    assign _5409 = f_spec_we ? _2403 : _5407;
    assign _281 = _5409;
    always @(posedge _432) begin
        if (_430)
            f_pkt_wv0 <= _2403;
        else
            f_pkt_wv0 <= _281;
    end
    assign _4146 = _413 & _411;
    assign _4147 = _4146 & f_pkt_wv0;
    assign _5192 = f_pkt_tx_req0 | _4147;
    assign _5193 = ~ _5192;
    assign _5194 = _4127 & _5193;
    assign f_pkt_g1 = _5194 & _5195;
    assign _5410 = f_pkt_g1 & f_pkt_tx_req1;
    assign _5412 = _5362 ? _2403 : _5410;
    assign _5414 = _5377 ? _2403 : _5412;
    assign _282 = _5414;
    always @(posedge _432) begin
        if (_430)
            _5172 <= _2403;
        else
            _5172 <= _282;
    end
    assign _5418 = _5172 ? _498 : _5417;
    assign _283 = _5418;
    always @(posedge _432) begin
        if (_430)
            _5417 <= _477;
        else
            _5417 <= _283;
    end
    assign _284 = _5417;
    assign _4375 = _4187 == _3538;
    assign _4376 = _4184 & _4375;
    always @(posedge _432) begin
        if (_430)
            _4377 <= _1437;
        else
            if (_4376)
                _4377 <= _4177;
    end
    assign _4369 = _4187 == _3532;
    assign _4370 = _4184 & _4369;
    always @(posedge _432) begin
        if (_430)
            _4371 <= _1437;
        else
            if (_4370)
                _4371 <= _4177;
    end
    assign _4363 = _4187 == _3526;
    assign _4364 = _4184 & _4363;
    always @(posedge _432) begin
        if (_430)
            _4365 <= _1437;
        else
            if (_4364)
                _4365 <= _4177;
    end
    assign _4357 = _4187 == _3520;
    assign _4358 = _4184 & _4357;
    always @(posedge _432) begin
        if (_430)
            _4359 <= _1437;
        else
            if (_4358)
                _4359 <= _4177;
    end
    assign _4351 = _4187 == _3514;
    assign _4352 = _4184 & _4351;
    always @(posedge _432) begin
        if (_430)
            _4353 <= _1437;
        else
            if (_4352)
                _4353 <= _4177;
    end
    assign _4345 = _4187 == _3508;
    assign _4346 = _4184 & _4345;
    always @(posedge _432) begin
        if (_430)
            _4347 <= _1437;
        else
            if (_4346)
                _4347 <= _4177;
    end
    assign _4339 = _4187 == _3502;
    assign _4340 = _4184 & _4339;
    always @(posedge _432) begin
        if (_430)
            _4341 <= _1437;
        else
            if (_4340)
                _4341 <= _4177;
    end
    assign _4333 = _4187 == _3496;
    assign _4334 = _4184 & _4333;
    always @(posedge _432) begin
        if (_430)
            _4335 <= _1437;
        else
            if (_4334)
                _4335 <= _4177;
    end
    assign _4327 = _4187 == _3490;
    assign _4328 = _4184 & _4327;
    always @(posedge _432) begin
        if (_430)
            _4329 <= _1437;
        else
            if (_4328)
                _4329 <= _4177;
    end
    assign _4321 = _4187 == _3484;
    assign _4322 = _4184 & _4321;
    always @(posedge _432) begin
        if (_430)
            _4323 <= _1437;
        else
            if (_4322)
                _4323 <= _4177;
    end
    assign _4315 = _4187 == _3478;
    assign _4316 = _4184 & _4315;
    always @(posedge _432) begin
        if (_430)
            _4317 <= _1437;
        else
            if (_4316)
                _4317 <= _4177;
    end
    assign _4309 = _4187 == _3472;
    assign _4310 = _4184 & _4309;
    always @(posedge _432) begin
        if (_430)
            _4311 <= _1437;
        else
            if (_4310)
                _4311 <= _4177;
    end
    assign _4303 = _4187 == _3466;
    assign _4304 = _4184 & _4303;
    always @(posedge _432) begin
        if (_430)
            _4305 <= _1437;
        else
            if (_4304)
                _4305 <= _4177;
    end
    assign _4297 = _4187 == _3460;
    assign _4298 = _4184 & _4297;
    always @(posedge _432) begin
        if (_430)
            _4299 <= _1437;
        else
            if (_4298)
                _4299 <= _4177;
    end
    assign _4291 = _4187 == _3454;
    assign _4292 = _4184 & _4291;
    always @(posedge _432) begin
        if (_430)
            _4293 <= _1437;
        else
            if (_4292)
                _4293 <= _4177;
    end
    assign _4285 = _4187 == _3448;
    assign _4286 = _4184 & _4285;
    always @(posedge _432) begin
        if (_430)
            _4287 <= _1437;
        else
            if (_4286)
                _4287 <= _4177;
    end
    assign _4279 = _4187 == _3442;
    assign _4280 = _4184 & _4279;
    always @(posedge _432) begin
        if (_430)
            _4281 <= _1437;
        else
            if (_4280)
                _4281 <= _4177;
    end
    assign _4273 = _4187 == _3436;
    assign _4274 = _4184 & _4273;
    always @(posedge _432) begin
        if (_430)
            _4275 <= _1437;
        else
            if (_4274)
                _4275 <= _4177;
    end
    assign _4267 = _4187 == _3430;
    assign _4268 = _4184 & _4267;
    always @(posedge _432) begin
        if (_430)
            _4269 <= _1437;
        else
            if (_4268)
                _4269 <= _4177;
    end
    assign _4261 = _4187 == _3424;
    assign _4262 = _4184 & _4261;
    always @(posedge _432) begin
        if (_430)
            _4263 <= _1437;
        else
            if (_4262)
                _4263 <= _4177;
    end
    assign _4255 = _4187 == _3418;
    assign _4256 = _4184 & _4255;
    always @(posedge _432) begin
        if (_430)
            _4257 <= _1437;
        else
            if (_4256)
                _4257 <= _4177;
    end
    assign _4249 = _4187 == _3412;
    assign _4250 = _4184 & _4249;
    always @(posedge _432) begin
        if (_430)
            _4251 <= _1437;
        else
            if (_4250)
                _4251 <= _4177;
    end
    assign _4243 = _4187 == _3406;
    assign _4244 = _4184 & _4243;
    always @(posedge _432) begin
        if (_430)
            _4245 <= _1437;
        else
            if (_4244)
                _4245 <= _4177;
    end
    assign _4237 = _4187 == _3400;
    assign _4238 = _4184 & _4237;
    always @(posedge _432) begin
        if (_430)
            _4239 <= _1437;
        else
            if (_4238)
                _4239 <= _4177;
    end
    assign _4231 = _4187 == _3394;
    assign _4232 = _4184 & _4231;
    always @(posedge _432) begin
        if (_430)
            _4233 <= _1437;
        else
            if (_4232)
                _4233 <= _4177;
    end
    assign _4225 = _4187 == _3388;
    assign _4226 = _4184 & _4225;
    always @(posedge _432) begin
        if (_430)
            _4227 <= _1437;
        else
            if (_4226)
                _4227 <= _4177;
    end
    assign _4219 = _4187 == _3382;
    assign _4220 = _4184 & _4219;
    always @(posedge _432) begin
        if (_430)
            _4221 <= _1437;
        else
            if (_4220)
                _4221 <= _4177;
    end
    assign _4213 = _4187 == _3376;
    assign _4214 = _4184 & _4213;
    always @(posedge _432) begin
        if (_430)
            _4215 <= _1437;
        else
            if (_4214)
                _4215 <= _4177;
    end
    assign _4207 = _4187 == _3370;
    assign _4208 = _4184 & _4207;
    always @(posedge _432) begin
        if (_430)
            _4209 <= _1437;
        else
            if (_4208)
                _4209 <= _4177;
    end
    assign _4201 = _4187 == _3364;
    assign _4202 = _4184 & _4201;
    always @(posedge _432) begin
        if (_430)
            _4203 <= _1437;
        else
            if (_4202)
                _4203 <= _4177;
    end
    assign _4195 = _4187 == _2653;
    assign _4196 = _4184 & _4195;
    always @(posedge _432) begin
        if (_430)
            _4197 <= _1437;
        else
            if (_4196)
                _4197 <= _4177;
    end
    assign _5420 = _4187 + _2653;
    assign _5421 = _4184 ? _5420 : _4187;
    assign _285 = _5421;
    always @(posedge _432) begin
        if (_430)
            _4187 <= _2651;
        else
            _4187 <= _285;
    end
    assign _4189 = _4187 == _2651;
    assign _4190 = _4184 & _4189;
    assign _5428 = _1153 & _1235;
    assign _5429 = _5428 ? g_byte : _5426;
    assign _5427 = _5423 ? g_byte : _5426;
    assign _5430 = _1239 ? _5429 : _5427;
    assign _286 = _5430;
    always @(posedge _432) begin
        if (_430)
            _5426 <= _477;
        else
            _5426 <= _286;
    end
    assign _5531 = _1153 ? _5426 : g_byte;
    assign _5438 = _5437 ? f_eng_d : _5435;
    assign _5436 = _5432 ? f_eng_d : _5435;
    assign _5439 = _2295 ? _5438 : _5436;
    assign _5440 = _296 ? _5435 : _5439;
    assign _287 = _5440;
    always @(posedge _432) begin
        if (_430)
            _5435 <= _477;
        else
            _5435 <= _287;
    end
    assign _4629 = f_rx_sr[0:0];
    assign _4631 = { _4629,
                     _2720 };
    assign _4627 = f_rx_sr[7:7];
    assign _4628 = { _2720,
                     _4627 };
    assign _4632 = f_rx_msb ? _4631 : _4628;
    assign _4622 = f_rx_sr[1:0];
    assign _4624 = { _4622,
                     _1295 };
    assign _4620 = f_rx_sr[7:6];
    assign _4621 = { _1295,
                     _4620 };
    assign _4625 = f_rx_msb ? _4624 : _4621;
    assign _4615 = f_rx_sr[2:0];
    assign _4617 = { _4615,
                     _2651 };
    assign _4613 = f_rx_sr[7:5];
    assign _4614 = { _2651,
                     _4613 };
    assign _4618 = f_rx_msb ? _4617 : _4614;
    assign _4608 = f_rx_sr[3:0];
    assign _4610 = { _4608,
                     _2663 };
    assign _4606 = f_rx_sr[7:4];
    assign _4607 = { _2663,
                     _4606 };
    assign _4611 = f_rx_msb ? _4610 : _4607;
    assign _4601 = f_rx_sr[4:0];
    assign _4603 = { _4601,
                     _714 };
    assign _4599 = f_rx_sr[7:3];
    assign _4600 = { _714,
                     _4599 };
    assign _4604 = f_rx_msb ? _4603 : _4600;
    assign _4594 = f_rx_sr[5:0];
    assign _4596 = { _4594,
                     _3546 };
    assign _4592 = f_rx_sr[7:2];
    assign _4593 = { _3546,
                     _4592 };
    assign _4597 = f_rx_msb ? _4596 : _4593;
    assign _4587 = f_rx_sr[6:0];
    assign _4589 = { _4587,
                     _2403 };
    assign _4585 = f_rx_sr[7:1];
    assign _4586 = { _2403,
                     _4585 };
    assign _4590 = f_rx_msb ? _4589 : _4586;
    assign _5444 = f_a_rx_op == _2725;
    assign _5446 = _5444 ? _2405 : f_rx_msb;
    assign _5442 = f_a_rx_op == _2724;
    assign _5448 = _5442 ? _2403 : _5446;
    assign _5449 = f_act_en ? _5448 : f_rx_msb;
    assign _288 = _5449;
    always @(posedge _432) begin
        if (_430)
            f_rx_msb <= _2403;
        else
            f_rx_msb <= _288;
    end
    assign _4583 = f_rx_msb ? f_rx_sr : f_rx_sr;
    assign _4578 = _2312 - f_rx_n;
    assign _4579 = _4578[2:0];
    always @* begin
        case (_4579)
        0:
            _4633 <= _4583;
        1:
            _4633 <= _4590;
        2:
            _4633 <= _4597;
        3:
            _4633 <= _4604;
        4:
            _4633 <= _4611;
        5:
            _4633 <= _4618;
        6:
            _4633 <= _4625;
        default:
            _4633 <= _4632;
        endcase
    end
    assign _5493 = _5475[3:0];
    assign _5492 = f_rx_sr[3:0];
    assign _5494 = { _5492,
                     _5493 };
    assign _5490 = _5475[1:0];
    assign _5489 = f_rx_sr[5:0];
    assign _5491 = { _5489,
                     _5490 };
    assign _5487 = _5475[0:0];
    assign _5486 = f_rx_sr[6:0];
    assign _5488 = { _5486,
                     _5487 };
    always @* begin
        case (_5454)
        0:
            _5495 <= _5488;
        1:
            _5495 <= _5491;
        2:
            _5495 <= _5494;
        default:
            _5495 <= _5475;
        endcase
    end
    assign _5483 = f_rx_sr[7:4];
    assign _5482 = _5475[3:0];
    assign _5484 = { _5482,
                     _5483 };
    assign _5480 = f_rx_sr[7:2];
    assign _5479 = _5475[1:0];
    assign _5481 = { _5479,
                     _5480 };
    assign _5477 = f_rx_sr[7:1];
    always @* begin
        case (_5454)
        0:
            _5474 <= _1146;
        1:
            _5474 <= _3611;
        2:
            _5474 <= _3612;
        default:
            _5474 <= _1142;
        endcase
    end
    assign _5467 = _5465[7:4];
    assign _5468 = { _2663,
                     _5467 };
    assign _5463 = _5461[7:2];
    assign _5464 = { _3546,
                     _5463 };
    assign _5459 = _1331[7:1];
    assign _5460 = { _2403,
                     _5459 };
    assign _5457 = f_w_rx_pin[0:0];
    assign _5461 = _5457 ? _5460 : _1331;
    assign _5456 = f_w_rx_pin[1:1];
    assign _5465 = _5456 ? _5464 : _5461;
    assign _5455 = f_w_rx_pin[2:2];
    assign _5469 = _5455 ? _5468 : _5465;
    assign _5475 = _5469 & _5474;
    assign _5476 = _5475[0:0];
    assign _5478 = { _5476,
                     _5477 };
    always @* begin
        case (_5454)
        0:
            _5485 <= _5478;
        1:
            _5485 <= _5481;
        2:
            _5485 <= _5484;
        default:
            _5485 <= _5475;
        endcase
    end
    always @* begin
        case (f_a_rx_op)
        0:
            _5496 <= f_rx_sr;
        1:
            _5496 <= _5485;
        2:
            _5496 <= _5495;
        default:
            _5496 <= f_rx_sr;
        endcase
    end
    assign _5497 = f_act_en ? _5496 : f_rx_sr;
    assign _289 = _5497;
    always @(posedge _432) begin
        if (_430)
            f_rx_sr <= _477;
        else
            f_rx_sr <= _289;
    end
    assign _4634 = f_partial ? _4633 : f_rx_sr;
    always @(posedge _432) begin
        if (_430)
            f_eng_d <= _477;
        else
            f_eng_d <= _4634;
    end
    assign _5437 = f_eng_wait & f_eng_push;
    assign _5526 = _5437 ? f_eng_wait : _2403;
    assign _5431 = ~ f_eng_wait;
    assign _5432 = _5431 & f_eng_push;
    assign _5524 = _5432 ? _2405 : f_eng_wait;
    assign _5513 = _5511[3:0];
    assign _5453 = _291[4:3];
    assign _291 = host_rx_group;
    assign _5450 = _291[2:0];
    assign _5451 = f_w_rx_pin == _5450;
    assign _5454 = _5451 ? _5453 : _3546;
    always @* begin
        case (_5454)
        0:
            _5510 <= _2653;
        1:
            _5510 <= _3364;
        2:
            _5510 <= _3376;
        default:
            _5510 <= _3400;
        endcase
    end
    assign _5505 = { gnd,
                     f_rx_n };
    assign _5511 = _5505 + _5510;
    assign _5512 = _3400 < _5511;
    assign _5515 = _5512 ? _2312 : _5513;
    assign _5501 = f_a_rx_op == _2640;
    assign _5503 = _5501 ? _2663 : f_rx_n;
    assign _5499 = f_a_rx_op == _2725;
    assign _5516 = _5499 ? _5515 : _5503;
    assign _5498 = f_a_rx_op == _2724;
    assign _5517 = _5498 ? _5515 : _5516;
    assign _5518 = f_act_en ? _5517 : f_rx_n;
    assign _292 = _5518;
    always @(posedge _432) begin
        if (_430)
            f_rx_n <= _2663;
        else
            f_rx_n <= _292;
    end
    assign _2282 = f_rx_n == _2663;
    assign _2283 = ~ _2282;
    assign _2273 = _1802[102:100];
    assign _2272 = _1796[102:100];
    assign _2271 = _1790[102:100];
    assign _2270 = _1327[102:100];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_pin <= _2270;
        1:
            f_w_rx_pin <= _2271;
        2:
            f_w_rx_pin <= _2272;
        default:
            f_w_rx_pin <= _2273;
        endcase
    end
    assign _2275 = f_w_rx_pin[0:0];
    assign _2269 = ~ f_entry_now;
    assign f_partial = _2269 & _2275;
    assign _2277 = ~ f_partial;
    assign _2284 = _2277 | _2283;
    assign _2262 = _1802[97:96];
    assign _2261 = _1796[97:96];
    assign _2260 = _1790[97:96];
    assign _2259 = _1327[97:96];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_op <= _2259;
        1:
            f_w_rx_op <= _2260;
        2:
            f_w_rx_op <= _2261;
        default:
            f_w_rx_op <= _2262;
        endcase
    end
    assign f_a_rx_op = f_entry_now ? _3546 : f_w_rx_op;
    assign _2267 = f_a_rx_op == _2640;
    assign _2268 = f_act_en & _2267;
    assign _2285 = _2268 & _2284;
    always @(posedge _432) begin
        if (_430)
            f_eng_push <= _2403;
        else
            f_eng_push <= _2285;
    end
    assign _2294 = f_eng_wait | f_eng_push;
    assign _2291 = _1153 | _1235;
    assign _2292 = ~ _2291;
    assign _2290 = ~ _1119;
    assign _2293 = _2290 & _2292;
    assign _2295 = _2293 & _2294;
    assign _5527 = _2295 ? _5526 : _5524;
    assign _294 = host_rx_commit;
    always @(posedge _432) begin
        if (_430)
            _5521 <= _2403;
        else
            _5521 <= f_viol_now;
    end
    assign _295 = _5521;
    assign _5522 = _295 & _294;
    assign _296 = _5522;
    assign _5529 = _296 ? _2403 : _5527;
    assign _297 = _5529;
    always @(posedge _432) begin
        if (_430)
            f_eng_wait <= _2403;
        else
            f_eng_wait <= _297;
    end
    assign _5530 = f_eng_wait ? _5435 : f_eng_d;
    assign _5532 = _1239 ? _5531 : _5530;
    assign _5533 = _1119 ? g_byte_0 : _5532;
    assign _298 = _5533;
    assign _299 = _298;
    assign _4176 = { gnd,
                     _299 };
    assign _301 = host_tx_data;
    assign _303 = host_tx_mark;
    assign _4175 = { _303,
                     _301 };
    assign _4177 = _359 ? _4176 : _4175;
    always @(posedge _432) begin
        if (_430)
            _4191 <= _1437;
        else
            if (_4190)
                _4191 <= _4177;
    end
    assign _5539 = _4174 + _2653;
    assign _5536 = ~ f_tx_empty;
    assign _2396 = ~ _354;
    assign _2397 = _340 & _2396;
    assign _2398 = ~ _2397;
    assign _2399 = _2395 & _2398;
    assign _2380 = ~ _411;
    assign _2381 = _413 & _2380;
    assign _2382 = ~ _2381;
    assign _2383 = _2379 & _2382;
    assign _2400 = _2383 | _2399;
    assign _2365 = f_a_tx_op == _2725;
    assign _2359 = _2358[28:27];
    assign _2357 = _1434[28:27];
    assign _2360 = _1298 ? _2359 : _2357;
    assign _2355 = _1802[95:94];
    assign _2354 = _1796[95:94];
    assign _2353 = _1790[95:94];
    assign _2352 = _1327[95:94];
    always @* begin
        case (f_winner)
        0:
            _2356 <= _2352;
        1:
            _2356 <= _2353;
        2:
            _2356 <= _2354;
        default:
            _2356 <= _2355;
        endcase
    end
    assign f_a_tx_op = f_entry_now ? _2360 : _2356;
    assign _2363 = f_a_tx_op == _2724;
    assign _2366 = _2363 | _2365;
    assign _5534 = f_act_en & _2366;
    assign _5535 = _5534 | _2400;
    assign _304 = _5535;
    assign _5537 = _304 & _5536;
    assign _5540 = _5537 ? _5539 : _4174;
    assign _305 = _5540;
    always @(posedge _432) begin
        if (_430)
            _4174 <= _2651;
        else
            _4174 <= _305;
    end
    always @* begin
        case (_4174)
        0:
            _4378 <= _4191;
        1:
            _4378 <= _4197;
        2:
            _4378 <= _4203;
        3:
            _4378 <= _4209;
        4:
            _4378 <= _4215;
        5:
            _4378 <= _4221;
        6:
            _4378 <= _4227;
        7:
            _4378 <= _4233;
        8:
            _4378 <= _4239;
        9:
            _4378 <= _4245;
        10:
            _4378 <= _4251;
        11:
            _4378 <= _4257;
        12:
            _4378 <= _4263;
        13:
            _4378 <= _4269;
        14:
            _4378 <= _4275;
        15:
            _4378 <= _4281;
        16:
            _4378 <= _4287;
        17:
            _4378 <= _4293;
        18:
            _4378 <= _4299;
        19:
            _4378 <= _4305;
        20:
            _4378 <= _4311;
        21:
            _4378 <= _4317;
        22:
            _4378 <= _4323;
        23:
            _4378 <= _4329;
        24:
            _4378 <= _4335;
        25:
            _4378 <= _4341;
        26:
            _4378 <= _4347;
        27:
            _4378 <= _4353;
        28:
            _4378 <= _4359;
        29:
            _4378 <= _4365;
        30:
            _4378 <= _4371;
        default:
            _4378 <= _4377;
        endcase
    end
    assign _4379 = _4378[7:0];
    assign _4170 = ~ _354;
    assign _4171 = _340 & _4170;
    assign _4380 = _4171 ? _284 : _4379;
    assign _306 = _5167;
    assign _2392 = ~ _306;
    assign _2390 = ~ _354;
    assign _2391 = _340 & _2390;
    assign _2393 = _2391 ? _2392 : f_tx_empty;
    assign _4382 = _2393 ? _1142 : _4380;
    assign _5547 = g_byte[7:1];
    assign _5548 = { _1000,
                     _5547 };
    assign _5545 = g_byte[6:0];
    assign _5546 = { _5545,
                     _1000 };
    assign _5549 = _309 ? _5548 : _5546;
    assign _5550 = _1178 ? _5549 : _5544;
    assign _5551 = _1169 ? _5550 : _5544;
    assign _5552 = _1154 ? _5551 : _5544;
    assign _5553 = _1009 ? _5544 : _5552;
    assign _5541 = g_data_left ? _4383 : g_byte;
    assign _5542 = _982 ? g_byte : _5541;
    assign _5543 = _1214 ? _5542 : g_byte;
    assign _5544 = _1206 ? _5543 : g_byte;
    assign _5554 = _952 ? _5553 : _5544;
    assign _307 = _5554;
    always @(posedge _432) begin
        if (_430)
            g_byte <= _477;
        else
            g_byte <= _307;
    end
    assign _4383 = _2388 ? _4382 : g_byte;
    assign _4384 = _4383[0:0];
    assign _4392 = { _4384,
                     _4385,
                     _4386,
                     _4387,
                     _4388,
                     _4389,
                     _4390,
                     _4391 };
    assign _309 = host_lane1_lsb_first;
    assign _4393 = _309 ? _4383 : _4392;
    assign _4394 = _4393[0:0];
    assign _5562 = g_bitpos + _755;
    assign _5563 = _1178 ? _5562 : _5560;
    assign _5564 = _1169 ? _5563 : _5560;
    assign _5565 = _1154 ? _5564 : _5560;
    assign _5566 = _1009 ? _5560 : _5565;
    assign _5556 = g_bitpos + _755;
    assign _5557 = g_data_left ? _5556 : g_bitpos;
    assign _5558 = _982 ? g_bitpos : _5557;
    assign _5559 = _1214 ? _5558 : g_bitpos;
    assign _5560 = _1206 ? _5559 : g_bitpos;
    assign _5567 = _952 ? _5566 : _5560;
    assign _5569 = _766 ? _714 : _5567;
    assign _310 = _5569;
    always @(posedge _432) begin
        if (_430)
            g_bitpos <= _714;
        else
            g_bitpos <= _310;
    end
    always @* begin
        case (g_bitpos)
        0:
            _4402 <= _4394;
        1:
            _4402 <= _4395;
        2:
            _4402 <= _4396;
        3:
            _4402 <= _4397;
        4:
            _4402 <= _4398;
        5:
            _4402 <= _4399;
        6:
            _4402 <= _4400;
        default:
            _4402 <= _4401;
        endcase
    end
    assign _312 = host_lane1_crc_inv;
    assign _314 = host_lane1_init;
    assign _5622 = g_crc[30:0];
    assign _5624 = { _5622,
                     _2403 };
    assign _5615 = g_crc[31:31];
    assign _5616 = _1000 ^ _5615;
    assign _5618 = _5616 ? _323 : _2768;
    assign _5612 = g_crc[30:0];
    assign _5614 = { _5612,
                     _2403 };
    assign _5619 = _5614 ^ _5618;
    assign _316 = host_lane1_len_pos;
    assign _5608 = g_cnt[5:0];
    assign _5609 = _5608 < _316;
    assign _5610 = ~ _5609;
    assign _5603 = g_cnt[15:6];
    assign _5605 = _5603 == _2692;
    assign _5606 = ~ _5605;
    assign _318 = host_lane1_crc_resid;
    assign _5602 = ~ _318;
    assign _5607 = _5602 | _5606;
    assign _5611 = _5607 | _5610;
    assign _5620 = _5611 ? _5619 : _5601;
    assign _5621 = _1169 ? _5620 : _5601;
    assign _320 = host_lane1_crc_width;
    assign _5579 = g_left - _6052;
    assign _5580 = _4878 ? _5579 : _5577;
    assign _5581 = _1154 ? _5580 : _5577;
    assign _5582 = _1009 ? _5577 : _5581;
    assign _5573 = g_left - _6052;
    assign _5574 = g_data_left ? g_left : _5573;
    assign _5575 = _982 ? g_left : _5574;
    assign _5576 = _1214 ? _5575 : g_left;
    assign _5577 = _1206 ? _5576 : g_left;
    assign _5583 = _952 ? _5582 : _5577;
    assign _5584 = _5571 ? _320 : _5583;
    assign _5586 = _766 ? _1295 : _5584;
    assign _321 = _5586;
    always @(posedge _432) begin
        if (_430)
            g_left <= _1295;
        else
            g_left <= _321;
    end
    assign _1212 = g_left == _1295;
    assign _1213 = ~ _1212;
    assign _4876 = ~ g_data_left;
    assign _4875 = _952 & _1154;
    assign _4877 = _4875 & _4876;
    assign _4878 = _4877 & _1213;
    assign _5625 = _4878 ? _5624 : _5621;
    assign _1154 = ~ _982;
    assign _5626 = _1154 ? _5625 : _5601;
    assign _5627 = _1009 ? _5601 : _5626;
    assign _323 = host_lane1_poly;
    assign _5593 = g_crc[31:31];
    assign _5594 = _4404 ^ _5593;
    assign _5596 = _5594 ? _323 : _2768;
    assign _5590 = g_crc[30:0];
    assign _5592 = { _5590,
                     _2403 };
    assign _5597 = _5592 ^ _5596;
    assign _5587 = g_crc[30:0];
    assign _5589 = { _5587,
                     _2403 };
    assign _5598 = g_data_left ? _5597 : _5589;
    assign _5599 = _982 ? g_crc : _5598;
    assign _5600 = _1214 ? _5599 : g_crc;
    assign _5601 = _1206 ? _5600 : g_crc;
    assign _5628 = _952 ? _5627 : _5601;
    assign _5629 = _766 ? _314 : _5628;
    assign _5631 = _764 ? _2768 : _5629;
    assign _324 = _5631;
    always @(posedge _432) begin
        if (_430)
            g_crc <= _2768;
        else
            g_crc <= _324;
    end
    assign _4165 = g_crc[31:31];
    assign _4166 = _4165 ^ _312;
    assign _4403 = g_data_left ? _4402 : _4166;
    assign _4404 = _982 ? _1006 : _4403;
    assign _5632 = _1214 ? _4404 : g_last;
    assign _5633 = _1206 ? _5632 : g_last;
    assign _5635 = _952 ? _5634 : _5633;
    assign _5637 = _766 ? _2405 : _5635;
    assign _325 = _5637;
    always @(posedge _432) begin
        if (_430)
            g_last <= vdd;
        else
            g_last <= _325;
    end
    assign _1005 = ~ g_last;
    assign _1002 = _332 == _2724;
    assign _1006 = _1002 ? _1005 : gnd;
    assign _5639 = _348 == _2724;
    assign _5640 = _5639 ? _784 : g_prev;
    assign _5641 = _952 ? _5640 : g_prev;
    assign _5643 = _766 ? _2405 : _5641;
    assign _326 = _5643;
    always @(posedge _432) begin
        if (_430)
            g_prev <= vdd;
        else
            g_prev <= _326;
    end
    assign _999 = _784 == g_prev;
    assign _5644 = _881 ? _784 : _995;
    assign _5645 = _952 ? _995 : _5644;
    assign _327 = _5645;
    always @(posedge _432) begin
        if (_430)
            _995 <= _2403;
        else
            _995 <= _327;
    end
    assign _991 = ~ _881;
    assign _5647 = _881 ? _2405 : _989;
    assign _5649 = _952 ? _2403 : _5647;
    assign _5651 = _766 ? _2403 : _5649;
    assign _328 = _5651;
    always @(posedge _432) begin
        if (_430)
            _989 <= _2403;
        else
            _989 <= _328;
    end
    assign _985 = ~ _350;
    assign _986 = _795 & _985;
    assign _990 = _986 & _989;
    assign _992 = _990 & _991;
    assign _996 = _992 ? _995 : _784;
    assign _984 = _348 == _2724;
    assign _1000 = _984 ? _999 : _996;
    assign _1007 = _1000 == _1006;
    assign _1008 = ~ _1007;
    assign _1009 = _982 & _1008;
    assign _5662 = _1009 ? _5657 : _5661;
    assign _5653 = g_cnt + _6203;
    assign _5654 = g_data_left ? _5653 : g_cnt;
    assign _5655 = _982 ? g_cnt : _5654;
    assign _5656 = _1214 ? _5655 : g_cnt;
    assign _5657 = _1206 ? _5656 : g_cnt;
    assign _5663 = _952 ? _5662 : _5657;
    assign _5665 = _766 ? _2233 : _5663;
    assign _329 = _5665;
    always @(posedge _432) begin
        if (_430)
            g_cnt <= _2233;
        else
            g_cnt <= _329;
    end
    assign g_data_left = g_cnt < _1167;
    assign _1207 = _982 | g_data_left;
    assign _1214 = _1207 | _1213;
    assign _5682 = _1214 ? _5681 : g_run;
    assign _5683 = _1206 ? _5682 : g_run;
    assign _5701 = _952 ? _5700 : _5683;
    assign _5703 = _766 ? _714 : _5701;
    assign _330 = _5703;
    always @(posedge _432) begin
        if (_430)
            g_run <= _714;
        else
            g_run <= _330;
    end
    assign _981 = g_run == _178;
    assign _332 = host_lane1_stuff;
    assign _976 = _332 == _3546;
    assign _977 = ~ _976;
    assign _982 = _977 & _981;
    assign _2384 = ~ _982;
    assign _2385 = _2384 & g_data_left;
    assign _2388 = _2385 & _2387;
    assign _948 = ~ _942;
    assign _949 = _945 & _948;
    always @(posedge _432) begin
        if (_430)
            _945 <= _2403;
        else
            _945 <= _942;
    end
    assign _946 = ~ _945;
    assign _938 = _513[7:7];
    assign _937 = _513[6:6];
    assign _936 = _513[5:5];
    assign _935 = _513[4:4];
    assign _934 = _513[3:3];
    assign _933 = _513[2:2];
    assign _932 = _513[1:1];
    assign _931 = _513[0:0];
    assign _334 = host_lane1_clk_pin;
    always @* begin
        case (_334)
        0:
            _939 <= _931;
        1:
            _939 <= _932;
        2:
            _939 <= _933;
        3:
            _939 <= _934;
        4:
            _939 <= _935;
        5:
            _939 <= _936;
        6:
            _939 <= _937;
        default:
            _939 <= _938;
        endcase
    end
    always @(posedge _432) begin
        if (_430)
            _942 <= _2403;
        else
            _942 <= _939;
    end
    assign _947 = _942 & _946;
    assign _336 = host_lane1_clk_edge;
    assign _950 = _336 ? _949 : _947;
    assign _1202 = g_ph == _2233;
    assign _906 = _881 & _905;
    assign _907 = _906 & g_hoff;
    assign _1199 = ~ _907;
    assign _1198 = ~ _901;
    assign _1200 = _1198 & _1199;
    assign _1203 = _1200 & _1202;
    assign _1204 = _798 ? vdd : _1203;
    assign _1205 = _350 ? _950 : _1204;
    assign _1196 = ~ _354;
    assign _1195 = _771 | _1194;
    assign _1197 = _1195 & _1196;
    assign _1206 = _1197 & _1205;
    assign _2389 = _1206 & _2388;
    assign _2395 = _2389 & _2394;
    assign _5704 = ~ _354;
    assign _5705 = _340 & _5704;
    assign _5706 = _5705 & _2395;
    assign _5710 = _5706 ? _2403 : _5708;
    assign _5362 = _408 == _2467;
    assign _5712 = _5362 ? _2403 : _5710;
    assign _5375 = _408 == _717;
    assign _5373 = _408 == _2466;
    assign _5376 = _5373 | _5375;
    assign _5377 = _5376 | _444;
    assign _5714 = _5377 ? _2403 : _5712;
    assign _337 = _5714;
    always @(posedge _432) begin
        if (_430)
            _5167 <= _2403;
        else
            _5167 <= _337;
    end
    assign _5716 = _5167 | _5715;
    assign _338 = _5716;
    assign _1191 = ~ _354;
    assign _340 = host_pkt1_en;
    assign _1192 = _340 & _1191;
    assign _1193 = _793 & _1192;
    assign _1194 = _1193 & _338;
    assign _4432 = _793 & _791;
    assign _4431 = _771 | _801;
    assign _4433 = _4431 | _4432;
    assign _4434 = _4433 | _1194;
    assign _4436 = _4434 & _4435;
    assign _5727 = _4436 ? _5726 : g_ph;
    assign _5729 = _766 ? _2233 : _5727;
    assign _341 = _5729;
    always @(posedge _432) begin
        if (_430)
            g_ph <= _2233;
        else
            g_ph <= _341;
    end
    assign _902 = g_ph < _887;
    assign _832 = _568[7:7];
    assign _831 = _568[6:6];
    assign _830 = _568[5:5];
    assign _829 = _568[4:4];
    assign _828 = _568[3:3];
    assign _827 = _568[2:2];
    assign _826 = _568[1:1];
    assign _825 = _568[0:0];
    always @* begin
        case (_346)
        0:
            _833 <= _825;
        1:
            _833 <= _826;
        2:
            _833 <= _827;
        3:
            _833 <= _828;
        4:
            _833 <= _829;
        5:
            _833 <= _830;
        6:
            _833 <= _831;
        default:
            _833 <= _832;
        endcase
    end
    always @(posedge _432) begin
        if (_430)
            _836 <= _2403;
        else
            _836 <= _833;
    end
    assign _837 = _836 == _784;
    assign _856 = ~ g_hoff;
    assign _857 = _856 & _837;
    assign _905 = _857 ? _904 : _902;
    assign _896 = _861[17:0];
    assign _894 = _861[18:18];
    assign _895 = ~ _894;
    assign _897 = { _895,
                    _896 };
    assign _892 = _889[17:0];
    assign _883 = _344[15:1];
    assign _884 = { _2403,
                    _883 };
    always @(posedge _432) begin
        if (_430)
            _887 <= _2233;
        else
            _887 <= _884;
    end
    assign _889 = { gnd,
                    _887,
                    _2724 };
    assign _890 = _889[18:18];
    assign _891 = ~ _890;
    assign _893 = { _891,
                    _892 };
    assign _898 = _893 < _897;
    assign _5730 = _898 | _905;
    assign _5731 = _881 & _5730;
    assign _5736 = _5731 ? _5735 : _5734;
    assign _5738 = _766 ? _2403 : _5736;
    assign _342 = _5738;
    always @(posedge _432) begin
        if (_430)
            g_hoff <= _2403;
        else
            g_hoff <= _342;
    end
    assign _839 = g_hoff & _838;
    assign _855 = _839 ? _854 : _853;
    assign _861 = { _855,
                    _860,
                    vdd };
    assign _862 = _861[18:18];
    assign _863 = ~ _862;
    assign _865 = { _863,
                    _864 };
    assign _820 = _817[17:0];
    assign _813 = { _714,
                    _344 };
    assign _344 = host_lane1_div_int;
    assign _806 = _344[15:1];
    assign _807 = { _2403,
                    _806 };
    assign _808 = { _714,
                    _807 };
    assign _809 = _808[16:0];
    assign _811 = { _809,
                    _3546 };
    assign _814 = _811 - _813;
    always @(posedge _432) begin
        if (_430)
            _817 <= _618;
        else
            _817 <= _814;
    end
    assign _818 = _817[18:18];
    assign _819 = ~ _818;
    assign _821 = { _819,
                    _820 };
    assign _866 = _821 < _865;
    assign _880 = _866 & _879;
    assign _801 = g_mode == _2640;
    assign _802 = _771 | _801;
    assign _799 = _791 & _795;
    assign _803 = _799 & _802;
    assign _881 = _803 & _880;
    assign _899 = _881 & _898;
    assign _901 = _899 & _900;
    assign _927 = _901 ? _926 : _925;
    assign _795 = _348 == _2725;
    assign _796 = ~ _795;
    assign _793 = g_mode == _2724;
    assign _797 = _793 | _796;
    assign _790 = ~ _350;
    always @(posedge _432) begin
        if (_430)
            _787 <= _2403;
        else
            _787 <= _784;
    end
    assign _780 = _513[7:7];
    assign _779 = _513[6:6];
    assign _778 = _513[5:5];
    assign _777 = _513[4:4];
    assign _776 = _513[3:3];
    assign _775 = _513[2:2];
    assign _774 = _513[1:1];
    assign _773 = _513[0:0];
    assign _346 = host_lane1_data_pin;
    always @* begin
        case (_346)
        0:
            _781 <= _773;
        1:
            _781 <= _774;
        2:
            _781 <= _775;
        3:
            _781 <= _776;
        4:
            _781 <= _777;
        5:
            _781 <= _778;
        6:
            _781 <= _779;
        default:
            _781 <= _780;
        endcase
    end
    always @(posedge _432) begin
        if (_430)
            _784 <= _2403;
        else
            _784 <= _781;
    end
    assign _788 = _784 ^ _787;
    assign _789 = _354 & _788;
    assign _791 = _789 & _790;
    assign _798 = _791 & _797;
    assign _930 = _798 ? _929 : _927;
    assign _951 = _350 ? _950 : _930;
    assign _348 = host_lane1_code;
    assign _959 = _348 == _2725;
    assign _960 = ~ _959;
    assign _350 = host_lane1_clk_pin_en;
    assign _956 = ~ _350;
    assign _352 = host_lane1_readback;
    assign _354 = host_lane1_dir;
    assign _953 = ~ _354;
    assign _954 = _771 & _953;
    assign _955 = _954 & _352;
    assign _957 = _955 & _956;
    assign _961 = _957 & _960;
    assign _962 = _961 & _951;
    assign _967 = _962 & _966;
    assign _5748 = _967 ? _3546 : _5746;
    assign _5800 = _952 ? _5799 : _5748;
    assign _1189 = _408 == _2466;
    assign _5802 = _1189 ? _3546 : _5800;
    assign _5571 = _408 == _2465;
    assign _5809 = _5571 ? _5808 : _5802;
    assign _766 = _408 == _2467;
    assign _5816 = _766 ? _5815 : _5809;
    assign _763 = _408 == _717;
    assign _764 = _763 | _444;
    assign _5818 = _764 ? _3546 : _5816;
    assign _355 = _5818;
    always @(posedge _432) begin
        if (_430)
            g_mode <= _3546;
        else
            g_mode <= _355;
    end
    assign _771 = g_mode == _2725;
    assign _772 = _771 & _354;
    assign _952 = _772 & _951;
    assign _1155 = _952 & _1154;
    assign _1169 = _1155 & g_data_left;
    assign _1178 = _1169 & _1177;
    assign g_rx_push = _1178 & _1183;
    always @(posedge _432) begin
        if (_430)
            g_push_r <= _2403;
        else
            g_push_r <= g_rx_push;
    end
    assign _1232 = g_push_r | _1231;
    assign _1235 = _1232 & _1234;
    assign _5422 = ~ _1153;
    assign _5423 = _5422 & _1235;
    assign _5820 = _5423 ? _2405 : _1153;
    assign _5823 = _1239 ? _5822 : _5820;
    assign _356 = _5823;
    always @(posedge _432) begin
        if (_430)
            _1153 <= _2403;
        else
            _1153 <= _356;
    end
    assign _1238 = _1153 | _1235;
    assign _1237 = ~ _1119;
    assign _1239 = _1237 & _1238;
    assign _1117 = _413 & _411;
    assign _1118 = ~ _1117;
    assign _1111 = ~ g_rx_push_0;
    assign _1105 = g_bitpos_0 + _755;
    assign _1100 = ~ _727;
    assign g_tx_bit_0 = _1090 & _1098;
    assign _1101 = g_tx_bit_0 & _1100;
    assign _1102 = _1101 & g_data_left_0;
    assign _1103 = _1062 | _1102;
    assign _1106 = _1103 ? _1105 : g_bitpos_0;
    assign _1108 = _1106 == _714;
    assign _1109 = ~ _1108;
    assign _1074 = _1073 & _411;
    assign _1110 = _1074 & _1109;
    assign _1112 = _1110 & _1111;
    always @(posedge _432) begin
        if (_430)
            _1115 <= _2403;
        else
            _1115 <= _1112;
    end
    assign _1067 = g_bitpos_0 == _2465;
    assign g_rx_push_0 = _1062 & _1067;
    always @(posedge _432) begin
        if (_430)
            g_push_r_0 <= _2403;
        else
            g_push_r_0 <= g_rx_push_0;
    end
    assign _1116 = g_push_r_0 | _1115;
    assign _1119 = _1116 & _1118;
    assign _5096 = _1119 | _1239;
    assign _358 = host_rx_to_tx;
    assign _5097 = _358 & _5096;
    assign _359 = _5097;
    assign _4182 = _359 | _4181;
    assign _4184 = _4182 & _4183;
    assign _5824 = _4184 ^ _5537;
    assign _5830 = _5824 ? _5829 : _360;
    always @(posedge _432) begin
        if (_430)
            _5833 <= _1295;
        else
            _5833 <= _5830;
    end
    assign _360 = _5833;
    assign f_tx_empty = _360 == _1295;
    assign _2374 = ~ _411;
    assign _2375 = _413 & _2374;
    assign _2377 = _2375 ? _2376 : f_tx_empty;
    assign _4926 = _2377 ? _1142 : _4924;
    assign _5840 = g_byte_0[7:1];
    assign _5841 = { _745,
                     _5840 };
    assign _5838 = g_byte_0[6:0];
    assign _5839 = { _5838,
                     _745 };
    assign _5842 = _363 ? _5841 : _5839;
    assign _5843 = _1062 ? _5842 : _5837;
    assign _5844 = _1053 ? _5843 : _5837;
    assign _5845 = _1038 ? _5844 : _5837;
    assign _5846 = _754 ? _5837 : _5845;
    assign _5834 = g_data_left_0 ? _4927 : g_byte_0;
    assign _5835 = _727 ? g_byte_0 : _5834;
    assign _5836 = _1098 ? _5835 : g_byte_0;
    assign _5837 = _1090 ? _5836 : g_byte_0;
    assign _5847 = _697 ? _5846 : _5837;
    assign _361 = _5847;
    always @(posedge _432) begin
        if (_430)
            g_byte_0 <= _477;
        else
            g_byte_0 <= _361;
    end
    assign _4927 = _2372 ? _4926 : g_byte_0;
    assign _4928 = _4927[0:0];
    assign _4936 = { _4928,
                     _4929,
                     _4930,
                     _4931,
                     _4932,
                     _4933,
                     _4934,
                     _4935 };
    assign _363 = host_lane0_lsb_first;
    assign _4937 = _363 ? _4927 : _4936;
    assign _4938 = _4937[0:0];
    assign _5855 = g_bitpos_0 + _755;
    assign _365 = host_lane0_skip;
    assign _1058 = g_cnt_0[5:0];
    assign _1059 = _1058 < _365;
    assign _1060 = ~ _1059;
    assign _1054 = g_cnt_0[15:6];
    assign _1056 = _1054 == _2692;
    assign _1057 = ~ _1056;
    assign _1061 = _1057 | _1060;
    assign _1062 = _1053 & _1061;
    assign _5856 = _1062 ? _5855 : _5853;
    assign _5857 = _1053 ? _5856 : _5853;
    assign _5858 = _1038 ? _5857 : _5853;
    assign _5859 = _754 ? _5853 : _5858;
    assign _5849 = g_bitpos_0 + _755;
    assign _5850 = g_data_left_0 ? _5849 : g_bitpos_0;
    assign _5851 = _727 ? g_bitpos_0 : _5850;
    assign _5852 = _1098 ? _5851 : g_bitpos_0;
    assign _5853 = _1090 ? _5852 : g_bitpos_0;
    assign _5860 = _697 ? _5859 : _5853;
    assign _5862 = _504 ? _714 : _5860;
    assign _366 = _5862;
    always @(posedge _432) begin
        if (_430)
            g_bitpos_0 <= _714;
        else
            g_bitpos_0 <= _366;
    end
    always @* begin
        case (g_bitpos_0)
        0:
            _4946 <= _4938;
        1:
            _4946 <= _4939;
        2:
            _4946 <= _4940;
        3:
            _4946 <= _4941;
        4:
            _4946 <= _4942;
        5:
            _4946 <= _4943;
        6:
            _4946 <= _4944;
        default:
            _4946 <= _4945;
        endcase
    end
    assign _368 = host_lane0_crc_inv;
    assign _370 = host_lane0_init;
    assign _5915 = g_crc_0[30:0];
    assign _5917 = { _5915,
                     _2403 };
    assign _5908 = g_crc_0[31:31];
    assign _5909 = _745 ^ _5908;
    assign _5911 = _5909 ? _379 : _2768;
    assign _5905 = g_crc_0[30:0];
    assign _5907 = { _5905,
                     _2403 };
    assign _5912 = _5907 ^ _5911;
    assign _372 = host_lane0_len_pos;
    assign _5901 = g_cnt_0[5:0];
    assign _5902 = _5901 < _372;
    assign _5903 = ~ _5902;
    assign _5896 = g_cnt_0[15:6];
    assign _5898 = _5896 == _2692;
    assign _5899 = ~ _5898;
    assign _374 = host_lane0_crc_resid;
    assign _5895 = ~ _374;
    assign _5900 = _5895 | _5899;
    assign _5904 = _5900 | _5903;
    assign _5913 = _5904 ? _5912 : _5894;
    assign _1039 = _697 & _1038;
    assign _1053 = _1039 & g_data_left_0;
    assign _5914 = _1053 ? _5913 : _5894;
    assign _376 = host_lane0_crc_width;
    assign _5872 = g_left_0 - _6052;
    assign _5873 = _5012 ? _5872 : _5870;
    assign _5874 = _1038 ? _5873 : _5870;
    assign _5875 = _754 ? _5870 : _5874;
    assign _5866 = g_left_0 - _6052;
    assign _5867 = g_data_left_0 ? g_left_0 : _5866;
    assign _5868 = _727 ? g_left_0 : _5867;
    assign _5869 = _1098 ? _5868 : g_left_0;
    assign _5870 = _1090 ? _5869 : g_left_0;
    assign _5876 = _697 ? _5875 : _5870;
    assign _5877 = _5864 ? _376 : _5876;
    assign _5879 = _504 ? _1295 : _5877;
    assign _377 = _5879;
    always @(posedge _432) begin
        if (_430)
            g_left_0 <= _1295;
        else
            g_left_0 <= _377;
    end
    assign _1096 = g_left_0 == _1295;
    assign _1097 = ~ _1096;
    assign _5010 = ~ g_data_left_0;
    assign _5009 = _697 & _1038;
    assign _5011 = _5009 & _5010;
    assign _5012 = _5011 & _1097;
    assign _5918 = _5012 ? _5917 : _5914;
    assign _1038 = ~ _727;
    assign _5919 = _1038 ? _5918 : _5894;
    assign _5920 = _754 ? _5894 : _5919;
    assign _379 = host_lane0_poly;
    assign _5886 = g_crc_0[31:31];
    assign _5887 = _4948 ^ _5886;
    assign _5889 = _5887 ? _379 : _2768;
    assign _5883 = g_crc_0[30:0];
    assign _5885 = { _5883,
                     _2403 };
    assign _5890 = _5885 ^ _5889;
    assign _5880 = g_crc_0[30:0];
    assign _5882 = { _5880,
                     _2403 };
    assign _5891 = g_data_left_0 ? _5890 : _5882;
    assign _5892 = _727 ? g_crc_0 : _5891;
    assign _5893 = _1098 ? _5892 : g_crc_0;
    assign _5894 = _1090 ? _5893 : g_crc_0;
    assign _5921 = _697 ? _5920 : _5894;
    assign _5922 = _504 ? _370 : _5921;
    assign _5924 = _502 ? _2768 : _5922;
    assign _380 = _5924;
    always @(posedge _432) begin
        if (_430)
            g_crc_0 <= _2768;
        else
            g_crc_0 <= _380;
    end
    assign _4920 = g_crc_0[31:31];
    assign _4921 = _4920 ^ _368;
    assign _4947 = g_data_left_0 ? _4946 : _4921;
    assign _4948 = _727 ? _751 : _4947;
    assign _5925 = _1098 ? _4948 : g_last_0;
    assign _5926 = _1090 ? _5925 : g_last_0;
    assign _5928 = _697 ? _5927 : _5926;
    assign _5930 = _504 ? _2405 : _5928;
    assign _381 = _5930;
    always @(posedge _432) begin
        if (_430)
            g_last_0 <= vdd;
        else
            g_last_0 <= _381;
    end
    assign _750 = ~ g_last_0;
    assign _747 = _388 == _2724;
    assign _751 = _747 ? _750 : gnd;
    assign _5932 = _402 == _2724;
    assign _5933 = _5932 ? _525 : g_prev_0;
    assign _5934 = _697 ? _5933 : g_prev_0;
    assign _5936 = _504 ? _2405 : _5934;
    assign _382 = _5936;
    always @(posedge _432) begin
        if (_430)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _382;
    end
    assign _744 = _525 == g_prev_0;
    assign _5937 = _626 ? _525 : _740;
    assign _5938 = _697 ? _740 : _5937;
    assign _383 = _5938;
    always @(posedge _432) begin
        if (_430)
            _740 <= _2403;
        else
            _740 <= _383;
    end
    assign _736 = ~ _626;
    assign _5940 = _626 ? _2405 : _734;
    assign _5942 = _697 ? _2403 : _5940;
    assign _5944 = _504 ? _2403 : _5942;
    assign _384 = _5944;
    always @(posedge _432) begin
        if (_430)
            _734 <= _2403;
        else
            _734 <= _384;
    end
    assign _730 = ~ _406;
    assign _731 = _536 & _730;
    assign _735 = _731 & _734;
    assign _737 = _735 & _736;
    assign _741 = _737 ? _740 : _525;
    assign _729 = _402 == _2724;
    assign _745 = _729 ? _744 : _741;
    assign _752 = _745 == _751;
    assign _753 = ~ _752;
    assign _754 = _727 & _753;
    assign _5955 = _754 ? _5950 : _5954;
    assign _5946 = g_cnt_0 + _6203;
    assign _5947 = g_data_left_0 ? _5946 : g_cnt_0;
    assign _5948 = _727 ? g_cnt_0 : _5947;
    assign _5949 = _1098 ? _5948 : g_cnt_0;
    assign _5950 = _1090 ? _5949 : g_cnt_0;
    assign _5956 = _697 ? _5955 : _5950;
    assign _5958 = _504 ? _2233 : _5956;
    assign _385 = _5958;
    always @(posedge _432) begin
        if (_430)
            g_cnt_0 <= _2233;
        else
            g_cnt_0 <= _385;
    end
    assign g_data_left_0 = g_cnt_0 < _1051;
    assign _1091 = _727 | g_data_left_0;
    assign _1098 = _1091 | _1097;
    assign _5975 = _1098 ? _5974 : g_run_0;
    assign _5976 = _1090 ? _5975 : g_run_0;
    assign _5994 = _697 ? _5993 : _5976;
    assign _5996 = _504 ? _714 : _5994;
    assign _386 = _5996;
    always @(posedge _432) begin
        if (_430)
            g_run_0 <= _714;
        else
            g_run_0 <= _386;
    end
    assign _726 = g_run_0 == _155;
    assign _388 = host_lane0_stuff;
    assign _721 = _388 == _3546;
    assign _722 = ~ _721;
    assign _727 = _722 & _726;
    assign _2368 = ~ _727;
    assign _2369 = _2368 & g_data_left_0;
    assign _2372 = _2369 & _2371;
    assign _693 = ~ _687;
    assign _694 = _690 & _693;
    always @(posedge _432) begin
        if (_430)
            _690 <= _2403;
        else
            _690 <= _687;
    end
    assign _691 = ~ _690;
    assign _683 = _513[7:7];
    assign _682 = _513[6:6];
    assign _681 = _513[5:5];
    assign _680 = _513[4:4];
    assign _679 = _513[3:3];
    assign _678 = _513[2:2];
    assign _677 = _513[1:1];
    assign _676 = _513[0:0];
    assign _390 = host_lane0_clk_pin;
    always @* begin
        case (_390)
        0:
            _684 <= _676;
        1:
            _684 <= _677;
        2:
            _684 <= _678;
        3:
            _684 <= _679;
        4:
            _684 <= _680;
        5:
            _684 <= _681;
        6:
            _684 <= _682;
        default:
            _684 <= _683;
        endcase
    end
    always @(posedge _432) begin
        if (_430)
            _687 <= _2403;
        else
            _687 <= _684;
    end
    assign _692 = _687 & _691;
    assign _392 = host_lane0_clk_edge;
    assign _695 = _392 ? _694 : _692;
    assign _1086 = g_ph_0 == _2233;
    assign _651 = _626 & _650;
    assign _652 = _651 & g_hoff_0;
    assign _1083 = ~ _652;
    assign _1082 = ~ _646;
    assign _1084 = _1082 & _1083;
    assign _1087 = _1084 & _1086;
    assign _1088 = _539 ? vdd : _1087;
    assign _1089 = _406 ? _695 : _1088;
    assign _1080 = ~ _411;
    assign _1079 = _509 | _1078;
    assign _1081 = _1079 & _1080;
    assign _1090 = _1081 & _1089;
    assign _2373 = _1090 & _2372;
    assign _2379 = _2373 & _2378;
    assign _5997 = ~ _411;
    assign _5998 = _413 & _5997;
    assign _5999 = _5998 & _2379;
    assign _6003 = _5999 ? _2403 : _6001;
    assign _6005 = _4124 ? _2403 : _6003;
    assign _6007 = _4122 ? _2403 : _6005;
    assign _393 = _6007;
    always @(posedge _432) begin
        if (_430)
            _4137 <= _2403;
        else
            _4137 <= _393;
    end
    assign _6009 = _4137 | _6008;
    assign _394 = _6009;
    assign _1075 = ~ _411;
    assign _1076 = _413 & _1075;
    assign _1077 = _534 & _1076;
    assign _1078 = _1077 & _394;
    assign _4027 = _534 & _532;
    assign _4026 = _509 | _542;
    assign _4028 = _4026 | _4027;
    assign _4029 = _4028 | _1078;
    assign _4031 = _4029 & _4030;
    assign _6020 = _4031 ? _6019 : g_ph_0;
    assign _6022 = _504 ? _2233 : _6020;
    assign _395 = _6022;
    always @(posedge _432) begin
        if (_430)
            g_ph_0 <= _2233;
        else
            g_ph_0 <= _395;
    end
    assign _647 = g_ph_0 < _632;
    assign _576 = _568[7:7];
    assign _575 = _568[6:6];
    assign _574 = _568[5:5];
    assign _573 = _568[4:4];
    assign _572 = _568[3:3];
    assign _571 = _568[2:2];
    assign _570 = _568[1:1];
    assign _397 = pins_hn;
    always @(posedge _432) begin
        if (_430)
            _568 <= _477;
        else
            _568 <= _397;
    end
    assign _569 = _568[0:0];
    always @* begin
        case (_404)
        0:
            _577 <= _569;
        1:
            _577 <= _570;
        2:
            _577 <= _571;
        3:
            _577 <= _572;
        4:
            _577 <= _573;
        5:
            _577 <= _574;
        6:
            _577 <= _575;
        default:
            _577 <= _576;
        endcase
    end
    always @(posedge _432) begin
        if (_430)
            _580 <= _2403;
        else
            _580 <= _577;
    end
    assign _581 = _580 == _525;
    assign _601 = ~ g_hoff_0;
    assign _602 = _601 & _581;
    assign _650 = _602 ? _649 : _647;
    assign _641 = _606[17:0];
    assign _639 = _606[18:18];
    assign _640 = ~ _639;
    assign _642 = { _640,
                    _641 };
    assign _637 = _634[17:0];
    assign _628 = _400[15:1];
    assign _629 = { _2403,
                    _628 };
    always @(posedge _432) begin
        if (_430)
            _632 <= _2233;
        else
            _632 <= _629;
    end
    assign gnd = 1'b0;
    assign _634 = { gnd,
                    _632,
                    _2724 };
    assign _635 = _634[18:18];
    assign _636 = ~ _635;
    assign _638 = { _636,
                    _637 };
    assign _643 = _638 < _642;
    assign _6023 = _643 | _650;
    assign _6024 = _626 & _6023;
    assign _6029 = _6024 ? _6028 : _6027;
    assign _6031 = _504 ? _2403 : _6029;
    assign _398 = _6031;
    always @(posedge _432) begin
        if (_430)
            g_hoff_0 <= _2403;
        else
            g_hoff_0 <= _398;
    end
    assign _583 = g_hoff_0 & _582;
    assign _600 = _583 ? _599 : _598;
    assign _606 = { _600,
                    _605,
                    vdd };
    assign _607 = _606[18:18];
    assign _608 = ~ _607;
    assign _610 = { _608,
                    _609 };
    assign _561 = _558[17:0];
    assign _554 = { _714,
                    _400 };
    assign _400 = host_lane0_div_int;
    assign _547 = _400[15:1];
    assign _548 = { _2403,
                    _547 };
    assign _549 = { _714,
                    _548 };
    assign _550 = _549[16:0];
    assign _552 = { _550,
                    _3546 };
    assign _555 = _552 - _554;
    always @(posedge _432) begin
        if (_430)
            _558 <= _618;
        else
            _558 <= _555;
    end
    assign _559 = _558[18:18];
    assign _560 = ~ _559;
    assign _562 = { _560,
                    _561 };
    assign _611 = _562 < _610;
    assign _625 = _611 & _624;
    assign _542 = g_mode_0 == _2640;
    assign _543 = _509 | _542;
    assign _540 = _532 & _536;
    assign _544 = _540 & _543;
    assign _626 = _544 & _625;
    assign _644 = _626 & _643;
    assign _646 = _644 & _645;
    assign _672 = _646 ? _671 : _670;
    assign _402 = host_lane0_code;
    assign _536 = _402 == _2725;
    assign _537 = ~ _536;
    assign _538 = _534 | _537;
    assign _531 = ~ _406;
    always @(posedge _432) begin
        if (_430)
            _528 <= _2403;
        else
            _528 <= _525;
    end
    assign _521 = _513[7:7];
    assign _520 = _513[6:6];
    assign _519 = _513[5:5];
    assign _518 = _513[4:4];
    assign _517 = _513[3:3];
    assign _516 = _513[2:2];
    assign _515 = _513[1:1];
    assign _514 = _513[0:0];
    assign _404 = host_lane0_data_pin;
    always @* begin
        case (_404)
        0:
            _522 <= _514;
        1:
            _522 <= _515;
        2:
            _522 <= _516;
        3:
            _522 <= _517;
        4:
            _522 <= _518;
        5:
            _522 <= _519;
        6:
            _522 <= _520;
        default:
            _522 <= _521;
        endcase
    end
    always @(posedge _432) begin
        if (_430)
            _525 <= _2403;
        else
            _525 <= _522;
    end
    assign _529 = _525 ^ _528;
    assign _530 = _411 & _529;
    assign _532 = _530 & _531;
    assign _539 = _532 & _538;
    assign _675 = _539 ? _674 : _672;
    assign _406 = host_lane0_clk_pin_en;
    assign _696 = _406 ? _695 : _675;
    assign _509 = g_mode_0 == _2725;
    assign _510 = _509 & _411;
    assign _697 = _510 & _696;
    assign _6093 = _697 ? _6092 : _6041;
    assign _1073 = _408 == _716;
    assign _6095 = _1073 ? _3546 : _6093;
    assign _5864 = _408 == _2471;
    assign _6102 = _5864 ? _6101 : _6095;
    assign _504 = _408 == _755;
    assign _6109 = _504 ? _6108 : _6102;
    assign _501 = _408 == _717;
    assign _502 = _501 | _444;
    assign _6111 = _502 ? _3546 : _6109;
    assign _407 = _6111;
    always @(posedge _432) begin
        if (_430)
            g_mode_0 <= _3546;
        else
            g_mode_0 <= _407;
    end
    assign _534 = g_mode_0 == _2724;
    assign _2416 = _534 | _509;
    assign _4124 = _408 == _755;
    assign _6117 = _4124 ? _2405 : _4132;
    assign _4120 = _408 == _717;
    assign _3600 = _1802[90:88];
    assign _3599 = _1796[90:88];
    assign _3598 = _1790[90:88];
    assign _3597 = _1327[90:88];
    always @* begin
        case (f_winner)
        0:
            f_w_tx_pin <= _3597;
        1:
            f_w_tx_pin <= _3598;
        2:
            f_w_tx_pin <= _3599;
        default:
            f_w_tx_pin <= _3600;
        endcase
    end
    assign _3593 = _1802[87:87];
    assign _3592 = _1796[87:87];
    assign _3591 = _1790[87:87];
    assign _3590 = _1327[87:87];
    always @* begin
        case (f_winner)
        0:
            _3594 <= _3590;
        1:
            _3594 <= _3591;
        2:
            _3594 <= _3592;
        default:
            _3594 <= _3593;
        endcase
    end
    assign _6112 = ~ _3594;
    assign _6113 = _2250 & _6112;
    assign _6115 = _6113 ? f_w_tx_pin : _714;
    assign _408 = _6115;
    assign _4118 = _408 == _716;
    assign _4121 = _4118 | _4120;
    assign _4122 = _4121 | _444;
    assign _6119 = _4122 ? _2403 : _6117;
    assign _409 = _6119;
    always @(posedge _432) begin
        if (_430)
            _4132 <= _2403;
        else
            _4132 <= _409;
    end
    assign _411 = host_lane0_dir;
    assign _4128 = ~ _411;
    assign _413 = host_pkt0_en;
    assign _4129 = _413 & _4128;
    assign _4133 = _4129 & _4132;
    assign _4134 = _4133 & _2416;
    assign _4139 = _4134 & _4138;
    assign _4144 = _4139 & _4143;
    assign f_pkt_tx_req0 = _4144 & _2579;
    assign _4148 = f_pkt_tx_req0 | _4147;
    assign f_pkt_g0 = _4127 & _4148;
    assign _6120 = f_pkt_g0 & _4147;
    assign _6122 = _6120 | _6121;
    assign _6124 = _6122 | _6123;
    assign _415 = host_spec_locs_we;
    assign f_spec_we = _415 & _2420;
    assign _6126 = f_spec_we ? _2403 : _6124;
    assign _416 = _6126;
    always @(posedge _432) begin
        if (_430)
            _2521 <= _2403;
        else
            _2521 <= _416;
    end
    assign _4126 = ~ _2521;
    assign _2533 = ~ f_sweeping;
    assign _418 = host_rec_we;
    assign _2532 = _418 & _2420;
    assign f_store_we = _2532 & _2533;
    assign _6130 = f_pf_n + _755;
    assign _6131 = _6128 ? _6130 : f_pf_n;
    assign _6133 = _4019 ? _714 : _6131;
    assign _6134 = _3971 ? _714 : _6133;
    assign _419 = _6134;
    always @(posedge _432) begin
        if (_430)
            f_pf_n <= _714;
        else
            f_pf_n <= _419;
    end
    assign _2527 = f_pf_n[2:2];
    assign _2528 = ~ _2527;
    assign _2523 = f_beat_r < _717;
    assign _2529 = _1298 ? _2528 : _2523;
    assign f_fetch_rd = f_in_fetch & _2529;
    assign _2531 = f_fetch_rd | f_sweeping;
    assign _2535 = _2531 | f_store_we;
    assign _4125 = ~ _2535;
    assign _4127 = _4125 & _4126;
    assign _5157 = _4127 & _5156;
    assign _5180 = _5157 & _5179;
    assign _5185 = _5180 & _5184;
    assign _5186 = _5185 & f_in_eval;
    assign _5187 = _5186 & _439;
    assign _5188 = _5187 & f_pf_on;
    assign _5191 = _5188 & _5190;
    assign _6128 = _5191 | _6127;
    assign _6136 = _4019 ? _2403 : _6128;
    assign _6137 = _3971 ? _2403 : _6136;
    assign _420 = _6137;
    always @(posedge _432) begin
        if (_430)
            f_pf_infl <= _2403;
        else
            f_pf_infl <= _420;
    end
    assign _6141 = f_pf_infl & _6140;
    assign _6142 = _6141 ? _250 : f_shadow0;
    assign _421 = _6142;
    always @(posedge _432) begin
        if (_430)
            f_shadow0 <= _1315;
        else
            f_shadow0 <= _421;
    end
    assign _2358 = f_shadow0[63:0];
    assign _3866 = _2358[26:24];
    assign _3865 = _1434[26:24];
    assign _3867 = _1298 ? _3866 : _3865;
    assign _3863 = _1802[93:91];
    assign _3862 = _1796[93:91];
    assign _3861 = _1790[93:91];
    assign _3860 = _1327[93:91];
    always @* begin
        case (f_winner)
        0:
            _3864 <= _3860;
        1:
            _3864 <= _3861;
        2:
            _3864 <= _3862;
        default:
            _3864 <= _3863;
        endcase
    end
    assign f_a_rst = f_entry_now ? _3867 : _3864;
    assign _6143 = f_a_rst[1:1];
    assign _6144 = f_act_en & _6143;
    assign _6154 = _6144 ? _6153 : _6151;
    assign _6156 = _2498 ? _2233 : _6154;
    assign _422 = _6156;
    always @(posedge _432) begin
        if (_430)
            _1367 <= _2233;
        else
            _1367 <= _422;
    end
    assign _1834 = _1790[25:24];
    always @* begin
        case (_1834)
        0:
            _1835 <= f_clk0;
        1:
            _1835 <= _1367;
        2:
            _1835 <= _1370;
        default:
            _1835 <= _1370;
        endcase
    end
    assign _1837 = _1835 == _2677;
    assign _1905 = _1837 ? _1904 : _1901;
    assign _1350 = { f_in_eval,
                     f_in_eval };
    assign _1351 = { _1350,
                     _1350 };
    assign _1352 = { _1351,
                     _1351 };
    assign _1802 = f_rec[511:400];
    assign f_chgmask3 = _1802[23:16];
    assign _1796 = f_rec[399:288];
    assign f_chgmask2 = _1796[23:16];
    assign f_chgmask0 = _1327[23:16];
    always @* begin
        case (f_winner)
        0:
            _6162 <= f_chgmask0;
        1:
            _6162 <= f_chgmask1;
        2:
            _6162 <= f_chgmask2;
        default:
            _6162 <= f_chgmask3;
        endcase
    end
    assign _6163 = _2250 ? _6162 : _477;
    assign _6164 = ~ _6163;
    assign f_watch = _1434[57:50];
    assign _6159 = ~ f_watch;
    assign _6160 = f_changed_all & _6159;
    assign _6165 = _6160 & _6164;
    assign _424 = host_keep_chg;
    assign _6157 = f_in_eval & _424;
    assign _6166 = _6157 ? _6165 : _477;
    always @(posedge _432) begin
        if (_430)
            _6169 <= _477;
        else
            _6169 <= _6166;
    end
    assign f_kept = _6169;
    assign _1353 = f_kept & _1352;
    always @(posedge _432) begin
        if (_430)
            _1347 <= _477;
        else
            _1347 <= _1331;
    end
    assign f_chg_now = _1331 ^ _1347;
    assign _6171 = _1274 == _2725;
    assign _6173 = _6171 ? _477 : f_changed;
    assign _6170 = _1274 == _2724;
    assign _6174 = _6170 ? f_changed_all : _6173;
    assign _6176 = _2498 ? _477 : _6174;
    assign _426 = _6176;
    always @(posedge _432) begin
        if (_430)
            f_changed <= _477;
        else
            f_changed <= _426;
    end
    assign _1349 = f_changed | f_chg_now;
    assign f_changed_all = _1349 | _1353;
    assign _1828 = f_changed_all & f_chgmask1;
    assign _1830 = _1828 == _477;
    assign _1831 = ~ _1830;
    assign f_chgmask1 = _1790[23:16];
    assign _1827 = f_chgmask1 == _477;
    assign _1832 = _1827 | _1831;
    assign _1821 = _1790[7:0];
    assign _1819 = _1790[15:8];
    assign _428 = pins_in;
    always @(posedge _432) begin
        if (_430)
            _513 <= _477;
        else
            _513 <= _428;
    end
    always @(posedge _432) begin
        if (_430)
            _1331 <= _477;
        else
            _1331 <= _513;
    end
    assign _1820 = _1331 ^ _1819;
    assign _1822 = _1820 & _1821;
    assign _1824 = _1822 == _477;
    assign _1790 = f_rec[287:176];
    assign f_valid1 = _1790[111:111];
    assign _1825 = f_valid1 & _1824;
    assign _1833 = _1825 & _1832;
    assign _1906 = _1833 & _1905;
    assign _1916 = _1906 & _1915;
    assign _1955 = _1916 & _1954;
    assign _1956 = f_in_eval & _1955;
    assign _1960 = _1956 & _1959;
    assign f_fire1 = _1960 & _1817;
    assign _2256 = f_fire1 ? _2724 : _2254;
    assign f_winner = f_fire0 ? _3546 : _2256;
    always @* begin
        case (f_winner)
        0:
            _6186 <= _3973;
        1:
            _6186 <= _3977;
        2:
            _6186 <= _3982;
        default:
            _6186 <= _3987;
        endcase
    end
    assign _6187 = _6186 == _1296;
    assign _6188 = ~ _6187;
    assign _6189 = _6188 ? _6186 : _1296;
    assign vdd = 1'b1;
    assign _430 = clear;
    assign _432 = clock;
    assign _434 = host_recover_loc;
    assign _6180 = _2498 ? _434 : _6179;
    assign _435 = _6180;
    always @(posedge _432) begin
        if (_430)
            _6179 <= _1295;
        else
            _6179 <= _435;
    end
    assign f_policy = _1434[59:58];
    assign _6183 = f_policy == _2725;
    assign _6184 = _6183 ? _6179 : _1296;
    assign _6185 = f_viol_now ? _6184 : _1296;
    assign _6190 = _2250 ? _6189 : _6185;
    assign _6181 = _1274 == _2725;
    assign _6191 = _6181 ? _6190 : _1296;
    assign _6192 = _2498 ? _127 : _6191;
    assign _436 = _6192;
    always @(posedge _432) begin
        if (_430)
            _1296 <= _1295;
        else
            _1296 <= _436;
    end
    assign _3973 = _1327[110:105];
    assign _3974 = _3973 == _1296;
    assign _3975 = ~ _3974;
    assign _3976 = f_valid0 & _3975;
    assign _3981 = _3976 | _3980;
    assign _3986 = _3981 | _3985;
    assign _3991 = _3986 | _3990;
    assign _3972 = f_in_eval & _439;
    assign _3992 = _3972 & _3991;
    assign _4019 = _3992 & _4018;
    assign _6194 = _4019 ? _2405 : f_pf_on;
    assign _3969 = ~ _1298;
    assign _3970 = f_in_fetch & _3969;
    assign _3968 = _2498 | _1310;
    assign _3971 = _3968 | _3970;
    assign _6196 = _3971 ? _2403 : _6194;
    assign _437 = _6196;
    always @(posedge _432) begin
        if (_430)
            f_pf_on <= _2403;
        else
            f_pf_on <= _437;
    end
    assign _439 = host_fetch_ahead;
    assign _1284 = f_beat_r == _714;
    assign _1285 = f_in_fetch & _1284;
    assign _1286 = _1285 & _439;
    assign _1290 = _1286 & f_pf_on;
    assign _1298 = _1290 & _1297;
    assign _1310 = _1298 & _1309;
    assign _1281 = f_beat_r == _717;
    assign _1282 = f_in_fetch & _1281;
    assign f_entry_now = _1282 | _1310;
    assign f_act_en = f_entry_now | _2250;
    assign _6198 = f_act_en & _6197;
    assign _6208 = _6198 ? _6207 : _6205;
    assign _6210 = _2498 ? _2233 : _6208;
    assign _440 = _6210;
    always @(posedge _432) begin
        if (_430)
            f_clk0 <= _2233;
        else
            f_clk0 <= _440;
    end
    assign _2620 = _1434[33:32];
    always @* begin
        case (_2620)
        0:
            _2621 <= f_clk0;
        1:
            _2621 <= _1367;
        2:
            _2621 <= _1370;
        default:
            _2621 <= _1370;
        endcase
    end
    assign _2619 = _1434[49:34];
    assign _2622 = _2619 < _2621;
    assign _1434 = f_rec[63:0];
    assign _2617 = _1434[31:31];
    assign _2615 = ~ _2250;
    assign _2616 = f_in_eval & _2615;
    assign _2618 = _2616 & _2617;
    assign _2623 = _2618 & _2622;
    assign _2628 = _2623 & _2627;
    assign _2636 = _2628 | f_unexp_now;
    assign f_viol_now = _2636 | f_amb_now;
    assign _6216 = f_viol_now ? _6215 : f_beat_r;
    assign _6219 = _2250 ? _6218 : _6216;
    assign _6212 = _1274 == _2725;
    assign _6220 = _6212 ? _6219 : f_beat_r;
    assign _6211 = _1274 == _2724;
    assign _6225 = _6211 ? _6224 : _6220;
    assign _6227 = _2498 ? _714 : _6225;
    assign _441 = _6227;
    always @(posedge _432) begin
        if (_430)
            f_beat_r <= _714;
        else
            f_beat_r <= _441;
    end
    assign _1376 = f_beat_r == _714;
    assign f_in_fetch = _1274 == _2724;
    assign _1377 = f_in_fetch & _1376;
    assign _6232 = _1377 ? _1385 : _6231;
    assign _6228 = _1274 == _2724;
    assign _6233 = _6228 ? _6232 : _1316;
    assign _442 = _6233;
    always @(posedge _432) begin
        if (_430)
            _1316 <= _1315;
        else
            _1316 <= _442;
    end
    assign f_rec = { _1316,
                     _1319,
                     _1322,
                     _1325 };
    assign _1327 = f_rec[175:64];
    assign f_valid0 = _1327[111:111];
    assign _1338 = f_valid0 & _1337;
    assign _1360 = _1338 & _1359;
    assign _1677 = _1360 & _1676;
    assign _1728 = _1677 & _1727;
    assign _1775 = _1728 & _1774;
    assign f_in_eval = _1274 == _2725;
    assign _1776 = f_in_eval & _1775;
    assign _1785 = _1776 & _1784;
    assign f_fire0 = _1785 & _1817;
    assign _1962 = f_fire0 | f_fire1;
    assign _2106 = _1962 | f_fire2;
    assign _2250 = _2106 | f_fire3;
    assign _6252 = _2250 ? _6251 : _6249;
    assign _6237 = _1274 == _2640;
    assign _6239 = _6237 ? _3546 : _1274;
    assign _6235 = _1274 == _2725;
    assign _6253 = _6235 ? _6252 : _6239;
    assign _6234 = _1274 == _2724;
    assign _6256 = _6234 ? _6255 : _6253;
    assign _444 = host_stop;
    assign _6258 = _444 ? _3546 : _6256;
    assign _6260 = _2498 ? _2724 : _6258;
    assign _445 = _6260;
    always @(posedge _432) begin
        if (_430)
            _1274 <= _3546;
        else
            _1274 <= _445;
    end
    assign _2420 = _1274 == _3546;
    assign _447 = host_verify;
    assign _3713 = _447 & _2420;
    assign _3715 = _3713 & _3714;
    assign _6262 = _3715 ? _2405 : f_sweeping;
    assign _6272 = f_sweeping ? _6271 : _6262;
    assign _448 = _6272;
    always @(posedge _432) begin
        if (_430)
            f_sweeping <= _2403;
        else
            f_sweeping <= _448;
    end
    assign _6285 = f_sweeping ? _6284 : _6278;
    assign _449 = _6285;
    always @(posedge _432) begin
        if (_430)
            f_image_valid <= _2403;
        else
            f_image_valid <= _449;
    end
    assign _451 = host_start;
    assign _2497 = _451 & f_image_valid;
    assign _2498 = _2497 & _2443;
    assign _6320 = _2498 ? _477 : _6318;
    assign _452 = _6320;
    always @(posedge _432) begin
        if (_430)
            f_pout <= _477;
        else
            f_pout <= _452;
    end
    assign _3638 = f_pout[7:7];
    assign _454 = host_pin_src;
    assign _3634 = _454[23:21];
    always @* begin
        case (_3634)
        0:
            _3645 <= _3638;
        1:
            _3645 <= f_lane0_out;
        2:
            _3645 <= _3639;
        3:
            _3645 <= _3640;
        4:
            _3645 <= _3642;
        5:
            _3645 <= f_lane1_out;
        6:
            _3645 <= _3643;
        default:
            _3645 <= _3644;
        endcase
    end
    assign _3709 = { _3645,
                     _3654,
                     _3663,
                     _3672,
                     _3681,
                     _3690,
                     _3699,
                     _3708 };
    assign _6322 = _3709 & _6321;
    assign pins_out = _6322;
    assign pins_oe = _3712;
    assign st_running = _3559;
    assign st_in_entry = f_in_fetch;
    assign st_cur_loc = _1296;
    assign st_accepting = _3558;
    assign st_taken = _3556;
    assign st_taken_edge = _3553;
    assign st_viol = _3550;
    assign st_viol_kind = _3547;
    assign st_timestamp = ts_reg;
    assign st_tx_full = _1123;
    assign st_tx_empty = f_tx_empty;
    assign st_rx_data = _3542;
    assign st_rx_empty = _3328;
    assign st_vlog_data = _3326;
    assign st_vlog_empty = _2664;
    assign st_cov_rdata = _2776;
    assign st_irq = _2668;
    assign st_halted_viol = _2599;
    assign st_rx_overflow = _2592;
    assign st_vlog_overflow = _2508;
    assign st_cov_overrun = _2501;
    assign st_host_err = _2484;
    assign st_host_err_cause = _2489;
    assign st_lane_active = _2417;
    assign st_image_valid = f_image_valid;
    assign st_verify_busy = f_sweeping;
    assign st_tx_collision = _2404;
    assign st_drops = _2351;
    assign st_lane_status = _1037;
    assign st_pkt_busy = _260;
    assign st_pkt_rdata = _478;
    assign st_pkt_cnt = _472;
    assign st_cnt = _465;
    assign st_crc = _462;
    assign st_spec_locs = _459;

endmodule
