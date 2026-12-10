module spex_core (
    host_cov_wdata,
    host_cov_addr,
    host_rec_wdata,
    host_pkt_wdata,
    host_rec_waddr,
    host_drop_clear,
    host_lane_we,
    host_cov_re,
    host_cov_we,
    host_err_clear,
    host_cover_en,
    host_irq_ack,
    host_tx_wm,
    host_tx_wm_en,
    host_rx_wm,
    ram_cov_rdata,
    host_vlog_pop,
    host_open_drain,
    host_crc_expect,
    host_crc_expect_we,
    host_start_loc,
    host_recover_loc,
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
    host_tx_push,
    host_lane0_div_frac,
    host_lane0_stuff_len,
    host_lane0_frame_bits,
    host_lane0_len_max,
    host_lane0_skip,
    host_lane0_len_en,
    host_rx_group,
    host_rx_commit,
    host_tx_data,
    host_tx_mark,
    host_lane1_readback,
    host_lane1_clk_pin,
    host_lane1_clk_edge,
    host_lane1_div_frac,
    host_lane1_stuff_len,
    host_lane1_frame_bits,
    host_lane1_len_max,
    host_lane1_skip,
    host_lane1_len_en,
    host_pkt_addr,
    host_pkt_we,
    host_pkt1_start,
    host_pkt1_len,
    host_pkt_req,
    host_lane1_lsb_first,
    host_lane1_crc_inv,
    host_lane1_init,
    host_lane1_len_pos,
    host_lane1_crc_resid,
    host_lane1_crc_width,
    host_lane1_poly,
    host_lane1_stuff,
    host_spec_locs,
    host_pkt0_start,
    host_pkt0_len,
    host_spec_locs_we,
    host_rec_we,
    host_pkt1_en,
    host_lane1_div_int,
    host_lane1_code,
    host_lane1_data_pin,
    host_lane1_clk_pin_en,
    host_lane1_dir,
    host_lane0_lsb_first,
    host_lane0_crc_inv,
    host_lane0_init,
    host_lane0_len_pos,
    host_lane0_crc_resid,
    host_lane0_crc_width,
    host_lane0_poly,
    host_lane0_stuff,
    host_lane0_clk_pin,
    host_lane0_clk_edge,
    host_pkt0_en,
    pins_hn,
    host_lane0_div_int,
    host_lane0_data_pin,
    host_lane0_code,
    host_lane0_clk_pin_en,
    host_lane0_readback,
    host_lane0_dir,
    host_rx_to_tx,
    ram_rec_rdata,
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
    st_spec_locs,
    ram_rec_addr,
    ram_rec_re,
    ram_rec_we,
    ram_rec_wdata,
    ram_cov_addr,
    ram_cov_re,
    ram_cov_we,
    ram_cov_wdata
);

    input [31:0] host_cov_wdata;
    input [7:0] host_cov_addr;
    input [127:0] host_rec_wdata;
    input [7:0] host_pkt_wdata;
    input [7:0] host_rec_waddr;
    input host_drop_clear;
    input [1:0] host_lane_we;
    input host_cov_re;
    input host_cov_we;
    input host_err_clear;
    input host_cover_en;
    input host_irq_ack;
    input [4:0] host_tx_wm;
    input host_tx_wm_en;
    input [4:0] host_rx_wm;
    input [31:0] ram_cov_rdata;
    input host_vlog_pop;
    input [7:0] host_open_drain;
    input [31:0] host_crc_expect;
    input host_crc_expect_we;
    input [5:0] host_start_loc;
    input [5:0] host_recover_loc;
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
    input host_tx_push;
    input [7:0] host_lane0_div_frac;
    input [2:0] host_lane0_stuff_len;
    input [15:0] host_lane0_frame_bits;
    input [3:0] host_lane0_len_max;
    input [5:0] host_lane0_skip;
    input host_lane0_len_en;
    input [4:0] host_rx_group;
    input host_rx_commit;
    input [7:0] host_tx_data;
    input host_tx_mark;
    input host_lane1_readback;
    input [2:0] host_lane1_clk_pin;
    input host_lane1_clk_edge;
    input [7:0] host_lane1_div_frac;
    input [2:0] host_lane1_stuff_len;
    input [15:0] host_lane1_frame_bits;
    input [3:0] host_lane1_len_max;
    input [5:0] host_lane1_skip;
    input host_lane1_len_en;
    input [11:0] host_pkt_addr;
    input host_pkt_we;
    input [11:0] host_pkt1_start;
    input [11:0] host_pkt1_len;
    input host_pkt_req;
    input host_lane1_lsb_first;
    input host_lane1_crc_inv;
    input [31:0] host_lane1_init;
    input [5:0] host_lane1_len_pos;
    input host_lane1_crc_resid;
    input [5:0] host_lane1_crc_width;
    input [31:0] host_lane1_poly;
    input [1:0] host_lane1_stuff;
    input [6:0] host_spec_locs;
    input [11:0] host_pkt0_start;
    input [11:0] host_pkt0_len;
    input host_spec_locs_we;
    input host_rec_we;
    input host_pkt1_en;
    input [15:0] host_lane1_div_int;
    input [1:0] host_lane1_code;
    input [2:0] host_lane1_data_pin;
    input host_lane1_clk_pin_en;
    input host_lane1_dir;
    input host_lane0_lsb_first;
    input host_lane0_crc_inv;
    input [31:0] host_lane0_init;
    input [5:0] host_lane0_len_pos;
    input host_lane0_crc_resid;
    input [5:0] host_lane0_crc_width;
    input [31:0] host_lane0_poly;
    input [1:0] host_lane0_stuff;
    input [2:0] host_lane0_clk_pin;
    input host_lane0_clk_edge;
    input host_pkt0_en;
    input [7:0] pins_hn;
    input [15:0] host_lane0_div_int;
    input [2:0] host_lane0_data_pin;
    input [1:0] host_lane0_code;
    input host_lane0_clk_pin_en;
    input host_lane0_readback;
    input host_lane0_dir;
    input host_rx_to_tx;
    input [127:0] ram_rec_rdata;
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
    output [7:0] ram_rec_addr;
    output ram_rec_re;
    output ram_rec_we;
    output [127:0] ram_rec_wdata;
    output [7:0] ram_cov_addr;
    output ram_cov_re;
    output ram_cov_we;
    output [31:0] ram_cov_wdata;

    wire [11:0] _1516;
    wire _1513;
    wire _1514;
    wire [11:0] _1515;
    wire _1517;
    wire [11:0] _1518;
    wire [11:0] _1519;
    wire [11:0] _1505;
    wire [11:0] _1357;
    wire [11:0] _1354;
    wire [12:0] _1351;
    wire [9:0] _1348;
    wire [12:0] _1349;
    wire [12:0] _1350;
    wire [2:0] _1344;
    reg [2:0] _1324;
    wire [2:0] _1;
    reg [2:0] _1345;
    wire [12:0] _1346;
    wire [12:0] _1331;
    wire [12:0] _1330;
    wire [15:0] _1325;
    wire _1329;
    wire [12:0] _1332;
    wire [12:0] _2;
    reg [12:0] _1341;
    wire _1347;
    wire [12:0] _1352;
    wire [12:0] _1338;
    wire _1353;
    wire [11:0] _1356;
    wire _1336;
    wire [15:0] _1333;
    wire _1334;
    wire _3;
    reg _1337;
    wire [11:0] _1358;
    wire [11:0] _4;
    reg [11:0] _1506;
    wire [11:0] _1361;
    reg [1:0] _1327;
    reg [15:0] _1328;
    wire [15:0] _1359;
    wire _1360;
    wire [11:0] _1363;
    wire [11:0] _5;
    reg [11:0] _1503;
    wire _1507;
    wire _1508;
    wire [11:0] _1509;
    wire [11:0] _1500;
    wire _1510;
    wire [11:0] _1511;
    wire [7:0] _1498;
    wire _1499;
    wire [11:0] _1512;
    wire [7:0] _1496;
    wire [7:0] _1495;
    wire [1:0] _1490;
    wire [1:0] _1489;
    wire _1478;
    wire _1470;
    wire _1479;
    wire _6;
    reg _1488;
    wire [1:0] _1491;
    wire [6:0] _1485;
    wire [8:0] _1492;
    wire [7:0] _1483;
    wire [8:0] _1484;
    wire [8:0] _1493;
    wire _1494;
    wire [7:0] _1497;
    wire [31:0] _1520;
    wire [31:0] _8;
    wire [31:0] _1521;
    wire _1534;
    wire _1532;
    wire _1527;
    wire _1525;
    wire _1524;
    wire _1526;
    wire _1528;
    wire f_host_cov_we;
    wire _1536;
    wire _1535;
    wire _1537;
    wire [7:0] _12;
    reg [7:0] _1541;
    wire [7:0] _14;
    wire [7:0] _1538;
    wire [7:0] _1542;
    wire [127:0] _17;
    wire [7:0] _2269;
    wire [3:0] _2267;
    wire [3:0] _2266;
    wire _2268;
    wire [7:0] _2270;
    wire [7:0] _2264;
    wire [3:0] _2262;
    wire [3:0] _2261;
    wire _2263;
    wire [7:0] _2265;
    wire [7:0] _2259;
    wire [3:0] _2257;
    wire [3:0] _2256;
    wire _2258;
    wire [7:0] _2260;
    wire [7:0] _2254;
    wire [3:0] _2252;
    wire [3:0] _2251;
    wire _2253;
    wire [7:0] _2255;
    wire [7:0] _2249;
    wire [3:0] _2247;
    wire [3:0] _2246;
    wire _2248;
    wire [7:0] _2250;
    wire [7:0] _2244;
    wire [3:0] _2242;
    wire [3:0] _2241;
    wire _2243;
    wire [7:0] _2245;
    wire [7:0] _2239;
    wire [3:0] _2237;
    wire [3:0] _2236;
    wire _2238;
    wire [7:0] _2240;
    wire [7:0] _2234;
    wire [3:0] _2232;
    wire [3:0] _2231;
    wire _2233;
    wire [7:0] _2235;
    wire [7:0] _2229;
    wire [3:0] _2227;
    wire [3:0] _2226;
    wire _2228;
    wire [7:0] _2230;
    wire [7:0] _2224;
    wire [3:0] _2222;
    wire [3:0] _2221;
    wire _2223;
    wire [7:0] _2225;
    wire [7:0] _2219;
    wire [3:0] _2217;
    wire [3:0] _2216;
    wire _2218;
    wire [7:0] _2220;
    wire [7:0] _2214;
    wire [3:0] _2212;
    wire [3:0] _2211;
    wire _2213;
    wire [7:0] _2215;
    wire [7:0] _2209;
    wire [3:0] _2207;
    wire [3:0] _2206;
    wire _2208;
    wire [7:0] _2210;
    wire [7:0] _2204;
    wire [3:0] _2202;
    wire [3:0] _2201;
    wire _2203;
    wire [7:0] _2205;
    wire [7:0] _2199;
    wire [3:0] _2197;
    wire [3:0] _2196;
    wire _2198;
    wire [7:0] _2200;
    wire [7:0] _19;
    wire [7:0] _1560;
    wire [7:0] _20;
    reg [7:0] _1559;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _1879;
    wire [7:0] _22;
    reg [7:0] f_pkt_wd1;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _2179;
    wire [7:0] _24;
    reg [7:0] f_pkt_wd0;
    reg [7:0] _2194;
    wire [7:0] _2193;
    wire [3:0] _2191;
    wire [3:0] _2190;
    wire _2192;
    wire [7:0] _2195;
    wire [127:0] _2271;
    wire [127:0] _2272;
    wire _2273;
    wire _2327;
    wire _2338;
    wire _2274;
    wire _2339;
    wire [1:0] _2354;
    wire [7:0] _2355;
    wire [7:0] _2352;
    wire [7:0] _29;
    wire [7:0] _2347;
    wire [7:0] _2348;
    wire [7:0] _2353;
    wire [7:0] _2356;
    wire [23:0] _2360;
    wire [7:0] _2387;
    wire [7:0] _35;
    reg [7:0] _2366;
    wire [2:0] _2442;
    wire [2:0] _2443;
    wire [2:0] _2412;
    wire [2:0] _2411;
    wire [2:0] _2413;
    wire [2:0] _2414;
    wire [2:0] _2444;
    wire [2:0] _2446;
    wire [2:0] _2448;
    wire [2:0] _38;
    reg [2:0] _2410;
    wire [7:0] _2511;
    wire [2:0] _2504;
    wire [2:0] _2474;
    wire [2:0] _2475;
    wire [2:0] _2505;
    wire [2:0] _2507;
    wire [2:0] _2509;
    wire [2:0] _39;
    reg [2:0] _2471;
    wire [7:0] _2510;
    wire [15:0] _2512;
    wire [7:0] _2540;
    wire [7:0] _2541;
    wire _2537;
    wire _2538;
    wire _2529;
    wire _2526;
    wire _2527;
    wire _2523;
    wire _2520;
    wire _2521;
    wire _2522;
    wire _2524;
    wire _2528;
    wire _2530;
    wire _2519;
    wire _2531;
    wire _2532;
    wire _2539;
    wire [7:0] _2542;
    wire [7:0] _2544;
    wire [7:0] _41;
    reg [7:0] _2535;
    wire [7:0] _2580;
    wire _2576;
    wire _2577;
    wire _2568;
    wire _2565;
    wire _2566;
    wire _2562;
    wire _2559;
    wire _2560;
    wire _2561;
    wire _2563;
    wire _2567;
    wire _2569;
    wire _2518;
    wire _2557;
    wire _2558;
    wire _2570;
    wire _2571;
    wire _2578;
    wire [7:0] _2581;
    wire [7:0] _2583;
    wire [7:0] _42;
    reg [7:0] _2574;
    wire [7:0] _2640;
    wire _2636;
    wire _2637;
    wire _2630;
    wire _2631;
    wire _2638;
    wire [7:0] _2641;
    wire [7:0] _2643;
    wire [7:0] _43;
    reg [7:0] _2634;
    wire [7:0] _2655;
    wire _2651;
    wire _2652;
    wire _2653;
    wire [7:0] _2656;
    wire [7:0] _2658;
    wire [7:0] _44;
    reg [7:0] _2649;
    wire [7:0] _2671;
    wire _2667;
    wire _2668;
    wire _2669;
    wire [7:0] _2672;
    wire _46;
    wire [7:0] _2674;
    wire [7:0] _47;
    reg [7:0] _2665;
    wire [39:0] _2675;
    wire _2726;
    wire _2688;
    wire _2722;
    wire _2727;
    wire _2729;
    wire _49;
    reg _2725;
    wire [1:0] _2733;
    wire [2:0] _2794;
    wire [2:0] _2796;
    wire [2:0] _54;
    reg [2:0] _2793;
    wire _2789;
    wire [2:0] _2779;
    wire [2:0] _2775;
    wire [2:0] _2776;
    wire [2:0] _2780;
    wire [2:0] _2771;
    wire [2:0] _2770;
    wire [2:0] _2772;
    wire [2:0] _2769;
    wire [2:0] _2773;
    wire [2:0] _2781;
    wire _2764;
    wire _2760;
    wire _2761;
    wire _2762;
    wire _2763;
    wire _2765;
    wire _2766;
    wire _2755;
    wire _2756;
    wire _2757;
    wire _2747;
    wire _2748;
    wire [1:0] _57;
    wire _2745;
    wire _2746;
    wire _2749;
    wire _2758;
    wire _58;
    reg _1482;
    wire _2741;
    wire _2740;
    wire _2742;
    wire _2738;
    wire _60;
    wire _62;
    wire _2737;
    wire _2739;
    wire _2743;
    wire _2735;
    wire _2734;
    wire _2736;
    wire _2744;
    wire _2759;
    wire _2767;
    wire [2:0] _2782;
    wire _2784;
    wire _2785;
    wire _2790;
    wire _2798;
    wire _64;
    wire _2800;
    wire _65;
    reg _2788;
    wire [7:0] _67;
    reg [7:0] _1477;
    wire [7:0] _1474;
    wire _2660;
    wire _2661;
    wire _2801;
    wire _2802;
    wire _68;
    reg _1469;
    wire _70;
    wire _1466;
    wire _2659;
    wire _2662;
    wire _2809;
    wire _2811;
    wire _71;
    reg _2807;
    wire _2646;
    wire _2816;
    wire _2818;
    wire _73;
    reg _2814;
    wire _2819;
    wire f_pkt_drop1;
    wire _75;
    wire _2821;
    wire f_pkt_drop0;
    wire _76;
    wire _2828;
    wire _2826;
    wire _2628;
    wire _2621;
    wire _2629;
    wire _2555;
    wire _2551;
    wire _2556;
    wire _2823;
    wire _77;
    wire _2824;
    wire _2825;
    wire _2827;
    wire _2829;
    wire _2834;
    wire _2836;
    wire _78;
    reg _2832;
    wire _2840;
    wire _2841;
    wire _2846;
    wire _82;
    wire _2848;
    wire _2850;
    wire _83;
    reg _2844;
    wire _2879;
    wire _2881;
    wire _2877;
    wire _2883;
    wire _2884;
    wire _2885;
    wire _2852;
    wire _2886;
    wire _2888;
    wire _84;
    reg _2839;
    wire _2903;
    wire [4:0] _86;
    wire [5:0] _2896;
    wire _2897;
    wire _2898;
    wire _88;
    wire _2899;
    wire [4:0] _2891;
    wire [4:0] _2889;
    wire [4:0] _90;
    wire _2890;
    wire [4:0] _2892;
    wire [5:0] _2893;
    wire _2894;
    wire _2895;
    wire _2900;
    wire _2904;
    wire _2905;
    wire _2906;
    wire [31:0] _93;
    wire [31:0] _2909;
    wire _2907;
    wire _2908;
    wire [31:0] _2910;
    wire _3457;
    wire _3458;
    wire [47:0] _3455;
    reg [47:0] _3459;
    wire _3451;
    wire _3452;
    reg [47:0] _3453;
    wire _3445;
    wire _3446;
    reg [47:0] _3447;
    wire _3439;
    wire _3440;
    reg [47:0] _3441;
    wire _3433;
    wire _3434;
    reg [47:0] _3435;
    wire _3427;
    wire _3428;
    reg [47:0] _3429;
    wire _3421;
    wire _3422;
    reg [47:0] _3423;
    wire [2:0] _2917;
    wire [2:0] _2918;
    wire [2:0] _96;
    reg [2:0] _2915;
    wire _3415;
    wire _3416;
    wire [2:0] _3385;
    wire [28:0] _2926;
    wire [28:0] _2925;
    wire [28:0] _2928;
    wire [28:0] _2929;
    wire [2:0] _2922;
    wire _2924;
    wire [28:0] _2930;
    wire [28:0] _97;
    reg [28:0] ts_hi_m1;
    wire [28:0] _3383;
    wire [2:0] _2948;
    wire _2944;
    wire _2945;
    wire _2942;
    wire _2946;
    wire [2:0] _2949;
    wire _2939;
    wire _2940;
    wire _2937;
    wire _2936;
    wire _2938;
    wire _2941;
    wire [2:0] _2951;
    wire _2932;
    wire [2:0] _2952;
    wire [2:0] _98;
    reg [2:0] _2935;
    wire _3374;
    wire [2:0] _3376;
    wire [2:0] _2969;
    wire _2965;
    wire _2966;
    wire _2963;
    wire _2967;
    wire [2:0] _2970;
    wire _2960;
    wire _2961;
    wire _2958;
    wire _2957;
    wire _2959;
    wire _2962;
    wire [2:0] _2972;
    wire _2953;
    wire [2:0] _2973;
    wire [2:0] _99;
    reg [2:0] _2956;
    wire _3371;
    wire [2:0] _3373;
    wire [2:0] _3377;
    wire [2:0] _2990;
    wire _2986;
    wire _2987;
    wire _2984;
    wire _2988;
    wire [2:0] _2991;
    wire _2981;
    wire _2982;
    wire _2979;
    wire _2978;
    wire _2980;
    wire _2983;
    wire [2:0] _2993;
    wire _2974;
    wire [2:0] _2994;
    wire [2:0] _100;
    reg [2:0] _2977;
    wire _3367;
    wire [2:0] _3369;
    wire [2:0] _3011;
    wire _3007;
    wire _3008;
    wire _3005;
    wire _3009;
    wire [2:0] _3012;
    wire _3002;
    wire _3003;
    wire _3000;
    wire _2999;
    wire _3001;
    wire _3004;
    wire [2:0] _3014;
    wire _2995;
    wire [2:0] _3015;
    wire [2:0] _101;
    reg [2:0] _2998;
    wire _3364;
    wire [2:0] _3366;
    wire [2:0] _3370;
    wire [2:0] _3378;
    wire [2:0] _3032;
    wire _3028;
    wire _3029;
    wire _3026;
    wire _3030;
    wire [2:0] _3033;
    wire _3023;
    wire _3024;
    wire _3021;
    wire _3020;
    wire _3022;
    wire _3025;
    wire [2:0] _3035;
    wire _3016;
    wire [2:0] _3036;
    wire [2:0] _102;
    reg [2:0] _3019;
    wire _3359;
    wire [2:0] _3361;
    wire [2:0] _3053;
    wire _3049;
    wire _3050;
    wire _3047;
    wire _3051;
    wire [2:0] _3054;
    wire _3044;
    wire _3045;
    wire _3042;
    wire _3041;
    wire _3043;
    wire _3046;
    wire [2:0] _3056;
    wire _3037;
    wire [2:0] _3057;
    wire [2:0] _103;
    reg [2:0] _3040;
    wire _3356;
    wire [2:0] _3358;
    wire [2:0] _3362;
    wire [2:0] _3074;
    wire _3070;
    wire _3071;
    wire _3068;
    wire _3072;
    wire [2:0] _3075;
    wire _3065;
    wire _3066;
    wire _3063;
    wire _3062;
    wire _3064;
    wire _3067;
    wire [2:0] _3077;
    wire _3058;
    wire [2:0] _3078;
    wire [2:0] _104;
    reg [2:0] _3061;
    wire _3352;
    wire [2:0] _3354;
    wire [2:0] _3095;
    wire _3091;
    wire _3092;
    wire _3089;
    wire _3093;
    wire [2:0] _3096;
    wire _3086;
    wire _3087;
    wire _3084;
    wire _3083;
    wire _3085;
    wire _3088;
    wire [2:0] _3098;
    wire _3079;
    wire [2:0] _3099;
    wire [2:0] _105;
    reg [2:0] _3082;
    wire _3349;
    wire [2:0] _3351;
    wire [2:0] _3355;
    wire [2:0] _3363;
    wire [2:0] _3379;
    wire _3344;
    wire _3343;
    wire _3345;
    wire _3341;
    wire _3340;
    wire _3342;
    wire _3346;
    wire _3337;
    wire _3336;
    wire _3338;
    wire _3334;
    wire _3333;
    wire _3335;
    wire _3339;
    wire _3347;
    wire [2:0] _3380;
    wire [2:0] _3117;
    wire _3113;
    wire _3114;
    wire _3111;
    wire _3115;
    wire [2:0] _3118;
    wire _3108;
    wire _3109;
    wire _3107;
    wire _3110;
    wire [2:0] _3120;
    wire _3101;
    wire [2:0] _3106;
    wire _3100;
    wire [2:0] _3121;
    wire [2:0] _106;
    reg [2:0] _3104;
    wire _3322;
    wire _3321;
    wire _3323;
    wire [2:0] _3325;
    wire [2:0] _3139;
    wire _3135;
    wire _3136;
    wire _3133;
    wire _3137;
    wire [2:0] _3140;
    wire _3130;
    wire _3131;
    wire _3129;
    wire _3132;
    wire [2:0] _3142;
    wire _3123;
    wire [2:0] _3128;
    wire _3122;
    wire [2:0] _3143;
    wire [2:0] _107;
    reg [2:0] _3126;
    wire _3317;
    wire _3316;
    wire _3318;
    wire [2:0] _3320;
    wire _3326;
    wire [2:0] _3327;
    wire [2:0] _3161;
    wire _3157;
    wire _3158;
    wire _3155;
    wire _3159;
    wire [2:0] _3162;
    wire _3152;
    wire _3153;
    wire _3151;
    wire _3154;
    wire [2:0] _3164;
    wire _3145;
    wire [2:0] _3150;
    wire _3144;
    wire [2:0] _3165;
    wire [2:0] _108;
    reg [2:0] _3148;
    wire _3310;
    wire _3309;
    wire _3311;
    wire [2:0] _3313;
    wire [2:0] _3183;
    wire _3179;
    wire _3180;
    wire _3177;
    wire _3181;
    wire [2:0] _3184;
    wire _3174;
    wire _3175;
    wire _3173;
    wire _3176;
    wire [2:0] _3186;
    wire _3167;
    wire [2:0] _3172;
    wire _3166;
    wire [2:0] _3187;
    wire [2:0] _109;
    reg [2:0] _3170;
    wire _3305;
    wire _3304;
    wire _3306;
    wire [2:0] _3308;
    wire _3314;
    wire [2:0] _3315;
    wire _3328;
    wire [2:0] _3329;
    wire [2:0] _3205;
    wire _3201;
    wire _3202;
    wire _3199;
    wire _3203;
    wire [2:0] _3206;
    wire _3196;
    wire _3197;
    wire _3195;
    wire _3198;
    wire [2:0] _3208;
    wire _3189;
    wire [2:0] _3194;
    wire _3188;
    wire [2:0] _3209;
    wire [2:0] _110;
    reg [2:0] _3192;
    wire _3296;
    wire _3295;
    wire _3297;
    wire [2:0] _3299;
    wire [2:0] _3227;
    wire _3223;
    wire _3224;
    wire _3221;
    wire _3225;
    wire [2:0] _3228;
    wire _3218;
    wire _3219;
    wire _3217;
    wire _3220;
    wire [2:0] _3230;
    wire _3211;
    wire [2:0] _3216;
    wire _3210;
    wire [2:0] _3231;
    wire [2:0] _111;
    reg [2:0] _3214;
    wire _3291;
    wire _3290;
    wire _3292;
    wire [2:0] _3294;
    wire _3300;
    wire [2:0] _3301;
    wire [2:0] _3249;
    wire _3245;
    wire _3246;
    wire _3243;
    wire _3247;
    wire [2:0] _3250;
    wire _3240;
    wire _3241;
    wire _3239;
    wire _3242;
    wire [2:0] _3252;
    wire _3233;
    wire [2:0] _3238;
    wire _3232;
    wire [2:0] _3253;
    wire [2:0] _112;
    reg [2:0] _3236;
    wire _3284;
    wire _3283;
    wire _3285;
    wire [2:0] _3287;
    wire [2:0] _3271;
    wire _3267;
    wire _3268;
    wire _3265;
    wire _3269;
    wire [2:0] _3272;
    wire _3262;
    wire _3263;
    wire _3261;
    wire _3264;
    wire [2:0] _3274;
    wire _3255;
    wire [2:0] _3260;
    wire _3254;
    wire [2:0] _3275;
    wire [2:0] _113;
    reg [2:0] _3258;
    wire _3279;
    wire _3278;
    wire _3280;
    wire [2:0] _3282;
    wire _3288;
    wire [2:0] _3289;
    wire _3302;
    wire [2:0] _3303;
    wire _3330;
    wire [2:0] _3331;
    wire [2:0] _3332;
    wire [2:0] _3381;
    wire [2:0] _3276;
    wire _3382;
    wire [28:0] _3384;
    wire [31:0] _3386;
    wire [47:0] _3390;
    reg [47:0] _3393;
    wire [47:0] _114;
    reg [47:0] _3417;
    wire [2:0] _3410;
    wire [3:0] _3400;
    wire [3:0] _3398;
    wire [3:0] _3401;
    wire _2645;
    wire _2911;
    wire _2912;
    wire _3396;
    wire [3:0] _3402;
    reg [3:0] _3405;
    wire [3:0] _115;
    wire _2902;
    wire _3394;
    wire _117;
    wire _3395;
    wire [2:0] _3411;
    wire [2:0] _118;
    reg [2:0] _3408;
    reg [47:0] _3460;
    wire [4:0] _3672;
    wire _3673;
    wire _3674;
    reg [7:0] _3675;
    wire [4:0] _3666;
    wire _3667;
    wire _3668;
    reg [7:0] _3669;
    wire [4:0] _3660;
    wire _3661;
    wire _3662;
    reg [7:0] _3663;
    wire [4:0] _3654;
    wire _3655;
    wire _3656;
    reg [7:0] _3657;
    wire [4:0] _3648;
    wire _3649;
    wire _3650;
    reg [7:0] _3651;
    wire [4:0] _3642;
    wire _3643;
    wire _3644;
    reg [7:0] _3645;
    wire [4:0] _3636;
    wire _3637;
    wire _3638;
    reg [7:0] _3639;
    wire [4:0] _3630;
    wire _3631;
    wire _3632;
    reg [7:0] _3633;
    wire [4:0] _3624;
    wire _3625;
    wire _3626;
    reg [7:0] _3627;
    wire [4:0] _3618;
    wire _3619;
    wire _3620;
    reg [7:0] _3621;
    wire [4:0] _3612;
    wire _3613;
    wire _3614;
    reg [7:0] _3615;
    wire [4:0] _3606;
    wire _3607;
    wire _3608;
    reg [7:0] _3609;
    wire [4:0] _3600;
    wire _3601;
    wire _3602;
    reg [7:0] _3603;
    wire [4:0] _3594;
    wire _3595;
    wire _3596;
    reg [7:0] _3597;
    wire [4:0] _3588;
    wire _3589;
    wire _3590;
    reg [7:0] _3591;
    wire [4:0] _3582;
    wire _3583;
    wire _3584;
    reg [7:0] _3585;
    wire [4:0] _3576;
    wire _3577;
    wire _3578;
    reg [7:0] _3579;
    wire [4:0] _3570;
    wire _3571;
    wire _3572;
    reg [7:0] _3573;
    wire [4:0] _3564;
    wire _3565;
    wire _3566;
    reg [7:0] _3567;
    wire [4:0] _3558;
    wire _3559;
    wire _3560;
    reg [7:0] _3561;
    wire [4:0] _3552;
    wire _3553;
    wire _3554;
    reg [7:0] _3555;
    wire [4:0] _3546;
    wire _3547;
    wire _3548;
    reg [7:0] _3549;
    wire [4:0] _3540;
    wire _3541;
    wire _3542;
    reg [7:0] _3543;
    wire [4:0] _3534;
    wire _3535;
    wire _3536;
    reg [7:0] _3537;
    wire [4:0] _3528;
    wire _3529;
    wire _3530;
    reg [7:0] _3531;
    wire [4:0] _3522;
    wire _3523;
    wire _3524;
    reg [7:0] _3525;
    wire [4:0] _3516;
    wire _3517;
    wire _3518;
    reg [7:0] _3519;
    wire [4:0] _3510;
    wire _3511;
    wire _3512;
    reg [7:0] _3513;
    wire [4:0] _3504;
    wire _3505;
    wire _3506;
    reg [7:0] _3507;
    wire [4:0] _3498;
    wire _3499;
    wire _3500;
    reg [7:0] _3501;
    wire _3493;
    wire _3494;
    reg [7:0] _3495;
    wire [4:0] _3473;
    wire [4:0] _3474;
    wire [4:0] _3468;
    wire [4:0] _3469;
    wire [4:0] _3475;
    reg [4:0] _3478;
    wire [4:0] _121;
    wire _3487;
    wire _3488;
    reg [7:0] _3489;
    wire [4:0] _3482;
    wire [4:0] _3483;
    wire [4:0] _122;
    reg [4:0] _3472;
    reg [7:0] _3676;
    wire [31:0] _3677;
    wire [31:0] _3678;
    wire [31:0] _126;
    reg [31:0] ts_reg;
    wire [1:0] _3680;
    wire [1:0] _3387;
    wire [1:0] _3389;
    reg [1:0] _3681;
    reg _3684;
    reg [1:0] _3687;
    reg _3690;
    wire _3691;
    wire _3692;
    wire _3693;
    wire [7:0] _3840;
    wire [7:0] _3841;
    wire [7:0] _3715;
    wire [7:0] _3713;
    wire [7:0] _3712;
    wire [7:0] _3711;
    wire [7:0] _3710;
    reg [7:0] _3714;
    wire [7:0] _3716;
    wire [7:0] _3717;
    wire [7:0] _3708;
    wire [7:0] _3709;
    wire [7:0] _3718;
    wire [7:0] _3758;
    wire [7:0] _3759;
    wire [7:0] _3761;
    wire [7:0] _3763;
    wire [7:0] _136;
    reg [7:0] f_poe;
    wire [7:0] _3842;
    wire [7:0] _139;
    wire [7:0] _6120;
    wire _3837;
    wire _3836;
    wire _3834;
    wire _3835;
    wire _3833;
    wire _3832;
    wire _3831;
    wire [2:0] _3830;
    reg _3838;
    wire _3828;
    wire _3827;
    wire _3825;
    wire _3826;
    wire _3824;
    wire _3823;
    wire _3822;
    wire [2:0] _3821;
    reg _3829;
    wire _3819;
    wire _3818;
    wire _3816;
    wire _3817;
    wire _3815;
    wire _3814;
    wire _3813;
    wire [2:0] _3812;
    reg _3820;
    wire _3810;
    wire _3809;
    wire _3807;
    wire _3808;
    wire _3806;
    wire _3805;
    wire _3804;
    wire [2:0] _3803;
    reg _3811;
    wire _3801;
    wire _3800;
    wire _3798;
    wire _3799;
    wire _3797;
    wire _3796;
    wire _3795;
    wire [2:0] _3794;
    reg _3802;
    wire _3792;
    wire _3791;
    wire _3789;
    wire _3790;
    wire _3788;
    wire _3787;
    wire _3786;
    wire [2:0] _3785;
    reg _3793;
    wire _3783;
    wire _3782;
    wire _3780;
    wire _3781;
    wire _3779;
    wire _3778;
    wire _3777;
    wire [2:0] _3776;
    reg _3784;
    wire _3774;
    wire _3773;
    wire _3771;
    wire _3772;
    wire _3770;
    wire _3769;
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
    wire [3:0] _3753;
    wire [7:0] _3755;
    wire [5:0] _3749;
    wire [7:0] _3751;
    wire [6:0] _3745;
    wire [7:0] _3747;
    wire [7:0] _3742;
    wire [7:0] _3741;
    reg [7:0] _3744;
    wire _3734;
    wire [7:0] _3748;
    wire _3733;
    wire [7:0] _3752;
    wire _3732;
    wire [7:0] _3756;
    wire _3719;
    wire f_a_tx_en;
    wire [7:0] _3757;
    wire [7:0] _6098;
    wire [7:0] _6094;
    wire [7:0] _6092;
    wire [7:0] _6091;
    wire [7:0] _6090;
    wire [7:0] _6089;
    reg [7:0] _6093;
    wire [7:0] _6095;
    wire [7:0] _6096;
    wire [7:0] _3706;
    wire [7:0] _3704;
    wire [7:0] _3703;
    wire [7:0] _3702;
    wire [7:0] _3701;
    reg [7:0] _3705;
    wire [7:0] f_a_mask;
    wire [7:0] _6087;
    wire [7:0] _6088;
    wire [7:0] _6097;
    wire [7:0] _6099;
    wire [7:0] _6116;
    wire _3695;
    wire f_drive;
    wire _3697;
    wire [7:0] _6117;
    wire [6:0] _2752;
    wire _2753;
    wire [6:0] _2750;
    wire _2751;
    wire _2754;
    wire [31:0] _141;
    wire [31:0] _6080;
    wire [31:0] _3954;
    wire [30:0] _3952;
    wire [31:0] _3953;
    wire [31:0] _3955;
    wire [30:0] _3949;
    wire [31:0] _3950;
    wire [30:0] _3942;
    wire [31:0] _3943;
    wire [31:0] _3945;
    wire [30:0] _3939;
    wire [31:0] _3940;
    wire [30:0] _3932;
    wire [31:0] _3933;
    wire [31:0] _3935;
    wire [30:0] _3929;
    wire [31:0] _3930;
    wire [30:0] _3922;
    wire [31:0] _3923;
    wire [31:0] _3925;
    wire [30:0] _3919;
    wire [31:0] _3920;
    wire [30:0] _3912;
    wire [31:0] _3913;
    wire [31:0] _3915;
    wire [30:0] _3909;
    wire [31:0] _3910;
    wire [30:0] _3902;
    wire [31:0] _3903;
    wire [31:0] _3905;
    wire [30:0] _3899;
    wire [31:0] _3900;
    wire [30:0] _3892;
    wire [31:0] _3893;
    wire [31:0] _3895;
    wire [30:0] _3889;
    wire [31:0] _3890;
    wire [30:0] _3882;
    wire [31:0] _3883;
    wire [31:0] _3885;
    wire [30:0] _3879;
    wire [31:0] _3880;
    wire [7:0] _3873;
    wire [7:0] _3872;
    wire [7:0] _3871;
    wire [7:0] _3870;
    wire [7:0] _3869;
    wire [7:0] _3868;
    wire [7:0] _3867;
    wire [7:0] _3866;
    wire [7:0] _3865;
    wire [7:0] _3864;
    wire [7:0] _3863;
    wire [7:0] _3862;
    wire [7:0] _3861;
    wire [7:0] _3860;
    wire [7:0] _3859;
    wire [7:0] _3858;
    wire [12:0] _3855;
    wire [12:0] _3856;
    wire [3:0] _3857;
    reg [7:0] _3874;
    wire [23:0] _3854;
    wire [31:0] _3875;
    wire _3852;
    wire _3853;
    wire [31:0] _3957;
    wire [31:0] _3850;
    wire [31:0] _3958;
    wire [31:0] _142;
    reg [31:0] _3848;
    wire [31:0] _3876;
    wire _3877;
    wire [31:0] _3886;
    wire _3887;
    wire [31:0] _3896;
    wire _3897;
    wire [31:0] _3906;
    wire _3907;
    wire [31:0] _3916;
    wire _3917;
    wire [31:0] _3926;
    wire _3927;
    wire [31:0] _3936;
    wire _3937;
    wire [31:0] _3946;
    wire _3947;
    wire [31:0] _3956;
    wire [31:0] _6081;
    wire f_sw_match;
    wire _6083;
    wire _6085;
    wire _6074;
    wire _6075;
    wire _6077;
    wire _6079;
    wire [12:0] _3962;
    wire [12:0] _3960;
    wire [12:0] _3963;
    wire [12:0] _143;
    reg [12:0] f_sw_cnt;
    wire f_sw_last;
    wire _6070;
    wire _145;
    wire _6064;
    wire _6065;
    wire _6066;
    wire _6067;
    wire _6072;
    wire _3844;
    wire [1:0] _6056;
    wire [1:0] _6052;
    wire [1:0] _2878;
    wire _6043;
    wire [1:0] _6045;
    wire _6042;
    wire [1:0] _6047;
    wire _6041;
    wire [1:0] _6049;
    wire [1:0] _6050;
    wire [7:0] _1460;
    wire _1462;
    wire _1453;
    wire [15:0] _1448;
    wire _1449;
    wire _1450;
    wire _1447;
    wire _1451;
    wire _1454;
    wire [3:0] _1444;
    wire _1446;
    wire _1455;
    wire _1442;
    wire _1438;
    wire _1439;
    wire _1436;
    wire _1440;
    wire _1443;
    wire _1434;
    wire [15:0] _1429;
    wire _1430;
    wire _1427;
    wire _1431;
    wire _1425;
    wire _1432;
    wire _1435;
    wire [1:0] _1424;
    reg _1456;
    wire _1423;
    wire _1457;
    wire _1416;
    wire _1415;
    wire _1417;
    wire _1418;
    wire _1419;
    wire [3:0] _1413;
    reg _1420;
    wire _1421;
    wire [15:0] _1408;
    wire _1410;
    wire [16:0] _1403;
    wire [15:0] _1399;
    wire [16:0] _1400;
    wire [16:0] _1401;
    reg [16:0] _1404;
    wire _1405;
    wire _1406;
    wire [15:0] _1395;
    wire _1397;
    wire [13:0] _1387;
    wire [16:0] _1388;
    wire [15:0] _1385;
    wire [16:0] _1386;
    wire [16:0] _1389;
    reg [16:0] _1392;
    wire [16:0] _1384;
    wire _1393;
    wire _1394;
    wire _1398;
    wire _1407;
    wire [1:0] _1326;
    reg [15:0] _1381;
    wire _1383;
    wire _1411;
    wire [7:0] _1375;
    wire _1377;
    wire _1378;
    wire _1374;
    wire _1379;
    wire [7:0] _1368;
    wire [7:0] _1366;
    wire [7:0] _1367;
    wire [7:0] _1369;
    wire _1371;
    wire _1372;
    wire _1380;
    wire _1412;
    wire _1422;
    wire _1458;
    wire _1459;
    wire _1463;
    wire f_fire3;
    wire [7:0] _951;
    wire _953;
    wire _939;
    wire _935;
    wire _936;
    wire _933;
    wire _937;
    wire _940;
    wire [3:0] _930;
    wire _932;
    wire _941;
    wire _925;
    wire _921;
    wire _922;
    wire _919;
    wire _923;
    wire _926;
    wire _917;
    wire [15:0] _912;
    wire _913;
    wire _907;
    wire _914;
    wire _905;
    wire _915;
    wire _918;
    wire [1:0] _904;
    reg _942;
    wire _903;
    wire _943;
    wire _817;
    wire _816;
    wire _818;
    wire _822;
    wire _823;
    wire [3:0] _814;
    reg _895;
    wire _896;
    wire [15:0] _809;
    wire _811;
    wire [15:0] _800;
    wire [16:0] _801;
    wire [16:0] _802;
    reg [16:0] _805;
    wire _806;
    wire _807;
    wire [15:0] _796;
    wire _798;
    wire [16:0] _789;
    wire [15:0] _549;
    wire [16:0] _550;
    wire [16:0] _790;
    reg [16:0] _793;
    wire [16:0] _525;
    wire _794;
    wire _795;
    wire _799;
    wire _808;
    wire [1:0] _511;
    reg [15:0] _521;
    wire _523;
    wire _812;
    wire [7:0] _505;
    wire _507;
    wire _508;
    wire _491;
    wire _509;
    wire [7:0] _484;
    wire [7:0] _482;
    wire [7:0] _483;
    wire [7:0] _485;
    wire _487;
    wire [127:0] _462;
    wire [2:0] _6026;
    wire [5:0] _1472;
    wire [5:0] _147;
    wire [5:0] _3980;
    wire [5:0] _149;
    wire [5:0] _3967;
    wire [5:0] _150;
    reg [5:0] _3966;
    wire _3970;
    wire [5:0] _3971;
    wire [5:0] _3972;
    wire [5:0] _3981;
    wire _3968;
    wire [5:0] _3982;
    wire [5:0] _3983;
    wire [5:0] _151;
    reg [5:0] _1473;
    wire [5:0] _3976;
    wire [5:0] _3975;
    wire [5:0] _3974;
    wire [5:0] _3973;
    reg [5:0] _3977;
    wire _3978;
    wire _3979;
    wire [2:0] _6022;
    wire _6017;
    wire [2:0] _6019;
    wire [7:0] _2869;
    wire _2871;
    wire _2872;
    wire _2867;
    wire _2868;
    wire f_unexp_now;
    wire _3987;
    wire _3988;
    wire _3990;
    wire _3991;
    wire _3986;
    wire _3984;
    wire _3992;
    wire _152;
    reg _2864;
    wire _2865;
    wire [15:0] _6011;
    wire [15:0] _6007;
    wire [15:0] _6008;
    wire _6004;
    wire _6005;
    wire _6006;
    wire [15:0] _6009;
    wire [2:0] _5889;
    wire [2:0] _5887;
    wire [2:0] _5886;
    wire [2:0] _5885;
    wire [2:0] _5884;
    wire [7:0] _1269;
    wire _1271;
    wire _1262;
    wire _1258;
    wire _1259;
    wire _1256;
    wire _1260;
    wire _1263;
    wire [3:0] _1253;
    wire _1255;
    wire _1264;
    wire _1251;
    wire _1247;
    wire _1248;
    wire _1245;
    wire _1249;
    wire _1252;
    wire _1243;
    wire [15:0] _1238;
    wire _1239;
    wire _1233;
    wire _1240;
    wire _1231;
    wire _1241;
    wire _1244;
    wire [1:0] _1230;
    reg _1265;
    wire _1229;
    wire _1266;
    wire _1222;
    wire _1221;
    wire _1223;
    wire _1224;
    wire _1225;
    wire [3:0] _1219;
    reg _1226;
    wire _1227;
    wire [15:0] _1214;
    wire _1216;
    wire [15:0] _1205;
    wire [16:0] _1206;
    wire [16:0] _1207;
    reg [16:0] _1210;
    wire _1211;
    wire _1212;
    wire [15:0] _1201;
    wire _1203;
    wire [16:0] _1194;
    wire [15:0] _1152;
    wire [16:0] _1153;
    wire [16:0] _1195;
    reg [16:0] _1198;
    wire [16:0] _1150;
    wire _1199;
    wire _1200;
    wire _1204;
    wire _1213;
    wire [1:0] _1146;
    reg [15:0] _1147;
    wire _1149;
    wire _1217;
    wire [7:0] _1140;
    wire _1142;
    wire _1143;
    wire _1139;
    wire _1144;
    wire [7:0] _1133;
    wire [7:0] _1131;
    wire [7:0] _1132;
    wire [7:0] _1134;
    wire _1136;
    wire _1137;
    wire _1145;
    wire _1218;
    wire _1228;
    wire _1267;
    wire _1268;
    wire _1272;
    wire f_fire2;
    wire [1:0] _1276;
    wire [1:0] f_policy;
    wire _985;
    wire f_valid3;
    wire [7:0] _975;
    wire f_valid2;
    wire [7:0] _969;
    wire [7:0] _963;
    wire [7:0] _957;
    wire [7:0] _958;
    wire [7:0] _964;
    wire [7:0] _970;
    wire [7:0] f_relevant;
    wire [7:0] _977;
    wire _979;
    wire _980;
    wire f_amb_now;
    wire _982;
    wire _986;
    wire [7:0] _949;
    wire [7:0] _3997;
    wire [7:0] _3998;
    wire _3994;
    wire [7:0] _3996;
    wire _3993;
    wire [7:0] _3999;
    wire [7:0] _4001;
    wire [7:0] _153;
    reg [7:0] _948;
    wire [7:0] f_multi_eff;
    wire [7:0] _1126;
    wire _1128;
    wire _1119;
    wire _1115;
    wire _1116;
    wire _1113;
    wire _1117;
    wire _1120;
    wire [15:0] _928;
    wire _4006;
    wire _4005;
    wire _4007;
    wire _4004;
    wire _4008;
    wire _4003;
    wire _4009;
    wire [14:0] _4002;
    wire [15:0] _4010;
    wire [15:0] _154;
    reg [15:0] _929;
    wire [3:0] _1110;
    wire _1112;
    wire _1121;
    wire _1108;
    wire _1104;
    wire _1105;
    wire _1102;
    wire _1106;
    wire _1109;
    wire _1100;
    wire [15:0] _1095;
    wire _1096;
    wire _1090;
    wire _1097;
    wire _1088;
    wire _1098;
    wire _1101;
    wire [1:0] _1087;
    reg _1122;
    wire [1:0] _156;
    wire [1:0] _4011;
    wire [1:0] _157;
    reg [1:0] _900;
    wire _902;
    wire _1086;
    wire _1123;
    wire _4015;
    wire _4013;
    wire _4016;
    wire _4018;
    wire _4020;
    wire _158;
    reg _894;
    wire [7:0] _4518;
    wire _4519;
    wire [7:0] _4484;
    wire [7:0] _4485;
    wire [15:0] _4486;
    wire [15:0] _4480;
    wire [14:0] _4478;
    wire [15:0] _4479;
    wire [15:0] _4481;
    wire [14:0] _4475;
    wire [15:0] _4476;
    wire [14:0] _4468;
    wire [15:0] _4469;
    wire [15:0] _4471;
    wire [14:0] _4465;
    wire [15:0] _4466;
    wire [14:0] _4458;
    wire [15:0] _4459;
    wire [15:0] _4461;
    wire [14:0] _4455;
    wire [15:0] _4456;
    wire [14:0] _4448;
    wire [15:0] _4449;
    wire [15:0] _4451;
    wire [14:0] _4445;
    wire [15:0] _4446;
    wire [14:0] _4438;
    wire [15:0] _4439;
    wire [15:0] _4441;
    wire [14:0] _4435;
    wire [15:0] _4436;
    wire [14:0] _4428;
    wire [15:0] _4429;
    wire [15:0] _4431;
    wire [14:0] _4425;
    wire [15:0] _4426;
    wire [14:0] _4418;
    wire [15:0] _4419;
    wire [15:0] _4421;
    wire [14:0] _4415;
    wire [15:0] _4416;
    wire [14:0] _4408;
    wire [15:0] _4409;
    wire [15:0] _4411;
    wire [14:0] _4405;
    wire [15:0] _4406;
    wire [15:0] _4401;
    wire [15:0] _4402;
    wire _4403;
    wire [15:0] _4412;
    wire _4413;
    wire [15:0] _4422;
    wire _4423;
    wire [15:0] _4432;
    wire _4433;
    wire [15:0] _4442;
    wire _4443;
    wire [15:0] _4452;
    wire _4453;
    wire [15:0] _4462;
    wire _4463;
    wire [15:0] _4472;
    wire _4473;
    wire [15:0] _4482;
    wire [7:0] _4396;
    wire [6:0] _4393;
    wire [7:0] _4395;
    wire [7:0] _4397;
    wire [6:0] _4390;
    wire [7:0] _4392;
    wire [6:0] _4383;
    wire [7:0] _4385;
    wire [7:0] _4387;
    wire [6:0] _4380;
    wire [7:0] _4382;
    wire [6:0] _4373;
    wire [7:0] _4375;
    wire [7:0] _4377;
    wire [6:0] _4370;
    wire [7:0] _4372;
    wire [6:0] _4363;
    wire [7:0] _4365;
    wire [7:0] _4367;
    wire [6:0] _4360;
    wire [7:0] _4362;
    wire [6:0] _4353;
    wire [7:0] _4355;
    wire [7:0] _4357;
    wire [6:0] _4350;
    wire [7:0] _4352;
    wire [6:0] _4343;
    wire [7:0] _4345;
    wire [7:0] _4347;
    wire [6:0] _4340;
    wire [7:0] _4342;
    wire [6:0] _4333;
    wire [7:0] _4335;
    wire [7:0] _4337;
    wire [6:0] _4330;
    wire [7:0] _4332;
    wire [6:0] _4323;
    wire [7:0] _4325;
    wire [7:0] _4327;
    wire [6:0] _4320;
    wire [7:0] _4322;
    reg [7:0] _4316;
    wire _4042;
    wire [7:0] _4317;
    wire [7:0] _4041;
    wire [7:0] _4318;
    wire _4319;
    wire [7:0] _4328;
    wire _4329;
    wire [7:0] _4338;
    wire _4339;
    wire [7:0] _4348;
    wire _4349;
    wire [7:0] _4358;
    wire _4359;
    wire [7:0] _4368;
    wire _4369;
    wire [7:0] _4378;
    wire _4379;
    wire [7:0] _4388;
    wire _4389;
    wire [7:0] _4398;
    wire [15:0] _4399;
    wire _4035;
    wire [15:0] _4038;
    wire _4490;
    wire [15:0] _4492;
    wire [15:0] _4488;
    wire [15:0] _4493;
    wire [15:0] _159;
    reg [15:0] _2359;
    wire _4509;
    wire _4505;
    wire _4503;
    wire _4504;
    wire _4506;
    wire _4501;
    wire _4507;
    wire _4511;
    wire _4513;
    wire _160;
    reg _4033;
    wire [15:0] _4039;
    reg [15:0] _4487;
    wire _4517;
    wire _4515;
    wire _4520;
    wire _4026;
    reg _4029;
    wire _4025;
    wire _4030;
    wire _4521;
    wire [1:0] _4021;
    wire _4023;
    wire _4024;
    wire _4523;
    wire _161;
    reg _890;
    wire [15:0] _4530;
    wire [15:0] _4531;
    wire _4533;
    wire _4524;
    wire _4534;
    wire _4536;
    wire _4537;
    wire _4538;
    wire _4539;
    wire _4541;
    wire _4543;
    wire _162;
    reg _887;
    wire [2:0] _164;
    wire [1:0] _881;
    wire _883;
    wire _884;
    wire _891;
    wire [15:0] _166;
    wire [15:0] _168;
    wire [15:0] _4581;
    wire [15:0] _4582;
    wire [15:0] _4583;
    wire _4585;
    wire _4556;
    wire _4557;
    wire _4559;
    wire _4560;
    wire _4561;
    wire _4562;
    wire _4564;
    wire _169;
    reg g_crc_bad;
    wire _4558;
    wire _4575;
    wire [5:0] _4573;
    wire _4574;
    wire _4576;
    wire _4577;
    wire _4578;
    wire _4579;
    wire _4580;
    wire _4568;
    wire _4566;
    wire _4565;
    wire _4567;
    wire _4569;
    wire _170;
    reg g_resid_chk;
    wire _4586;
    wire _4588;
    wire _4590;
    wire _171;
    reg _880;
    wire _4594;
    wire _4592;
    wire _4595;
    wire _4597;
    wire _4599;
    wire _172;
    reg _872;
    wire [15:0] _4606;
    wire [15:0] _4607;
    wire _4609;
    wire _4600;
    wire _4610;
    wire _4612;
    wire _4613;
    wire _4614;
    wire _4615;
    wire _4617;
    wire _4619;
    wire _173;
    reg _869;
    wire [15:0] _175;
    wire [15:0] _177;
    wire [15:0] _4657;
    wire [15:0] _4658;
    wire [15:0] _4659;
    wire _4661;
    wire _4632;
    wire _4633;
    wire _4635;
    wire _4636;
    wire _4637;
    wire _4638;
    wire _4640;
    wire _178;
    reg g_crc_bad_0;
    wire _4634;
    wire _4651;
    wire _4650;
    wire _4652;
    wire _4653;
    wire _4654;
    wire _4655;
    wire _4656;
    wire _4644;
    wire _4642;
    wire _4641;
    wire _4643;
    wire _4645;
    wire _179;
    reg g_resid_chk_0;
    wire _4662;
    wire _4664;
    wire _4666;
    wire _180;
    reg _866;
    wire [7:0] _182;
    wire [6:0] _857;
    wire [6:0] _856;
    wire _858;
    wire _854;
    wire _852;
    wire _850;
    wire _848;
    wire _846;
    wire _844;
    wire _842;
    wire _841;
    wire _843;
    wire _845;
    wire _847;
    wire _849;
    wire _851;
    wire _853;
    wire f_flag6;
    wire [5:0] _839;
    wire [5:0] _4704;
    wire [5:0] _4702;
    wire [5:0] _4705;
    wire [5:0] _4698;
    wire [5:0] _4699;
    wire _4694;
    wire _4688;
    wire _4689;
    wire _4677;
    wire _4676;
    wire _4678;
    wire _4671;
    wire _4672;
    wire _4679;
    wire _4668;
    wire _4667;
    wire _4669;
    wire _4670;
    wire _4681;
    wire _183;
    reg _4675;
    wire _4690;
    wire _4687;
    wire _4691;
    wire _4684;
    wire _4685;
    wire _4496;
    wire _4494;
    wire _4495;
    wire _4497;
    reg _4500;
    wire _4682;
    wire _4683;
    wire _4686;
    wire _4692;
    wire _184;
    wire _4695;
    wire _4693;
    wire _4696;
    wire [5:0] _4707;
    reg [5:0] _4710;
    wire [5:0] f_rx_rc;
    wire _3462;
    wire _3479;
    wire _187;
    wire _3480;
    wire _3465;
    wire _3463;
    wire _4717;
    wire _4713;
    wire _4711;
    wire _4712;
    wire _4714;
    wire _4718;
    wire f_rx_push;
    wire _3464;
    wire _3466;
    wire _4700;
    wire [5:0] _4706;
    wire [5:0] _4719;
    reg [5:0] _4722;
    wire [5:0] f_rx_used;
    wire _840;
    wire _836;
    wire [6:0] _4742;
    wire [7:0] _4743;
    wire [3:0] _4738;
    wire [7:0] _4739;
    wire [5:0] _4735;
    wire [7:0] _4736;
    wire [6:0] _4732;
    wire [7:0] _4733;
    wire [1:0] _3738;
    wire _3736;
    wire [1:0] _3739;
    reg [7:0] _4741;
    wire [7:0] _4744;
    wire _4730;
    wire _4729;
    wire _4728;
    wire _4727;
    wire _4726;
    wire _4725;
    wire _4724;
    wire _4723;
    wire [7:0] _4731;
    wire [7:0] _4313;
    reg [7:0] _4745;
    wire [7:0] _4746;
    wire [7:0] _190;
    reg [7:0] f_tx_sr;
    wire _832;
    wire [7:0] _192;
    wire [7:0] _4757;
    wire [7:0] _194;
    wire _196;
    wire [7:0] _4758;
    wire [7:0] _4755;
    wire [1:0] _4752;
    wire [1:0] _4750;
    wire [1:0] _4749;
    wire [1:0] _4748;
    wire [1:0] _4747;
    reg [1:0] _4751;
    wire [1:0] _4753;
    reg [7:0] _4759;
    wire [7:0] _4760;
    wire [7:0] _197;
    reg [7:0] _826;
    wire _828;
    wire f_tx_head_mark;
    wire [5:0] _5868;
    wire [5:0] _5866;
    wire [5:0] _5869;
    wire _2517;
    wire _4115;
    wire _4112;
    wire _199;
    wire _4113;
    wire _2513;
    wire _2514;
    wire _2145;
    wire [2:0] _2139;
    wire _2134;
    wire g_tx_bit;
    wire _2135;
    wire _2136;
    wire _2137;
    wire [2:0] _2140;
    wire _2142;
    wire _2143;
    wire _2108;
    wire _2144;
    wire _2146;
    reg _2149;
    wire _2101;
    wire [5:0] _2092;
    wire _2093;
    wire _2094;
    wire [9:0] _2088;
    wire _2090;
    wire _2091;
    wire _2095;
    wire _5855;
    wire _5856;
    wire _5857;
    wire [1:0] _5860;
    wire _5848;
    wire _5849;
    wire _5850;
    wire _5851;
    wire [1:0] _5853;
    wire [2:0] _5834;
    wire [2:0] _5831;
    wire _5827;
    wire _5825;
    wire _5826;
    wire _5828;
    wire [2:0] _5832;
    wire _5823;
    wire [2:0] _5835;
    wire _5836;
    wire [2:0] _5817;
    wire _5813;
    wire _5811;
    wire _5812;
    wire _5814;
    wire [2:0] _5818;
    wire _5809;
    wire [2:0] _5820;
    wire _5821;
    wire _5837;
    wire _5838;
    wire _5839;
    wire _5805;
    wire _5803;
    wire _5806;
    wire [15:0] _5798;
    wire _5799;
    wire _5796;
    wire _5800;
    wire _5794;
    wire _5795;
    wire _5801;
    wire _5807;
    wire _5840;
    wire [1:0] _5842;
    wire [1:0] _5844;
    wire [1:0] _5790;
    wire _5784;
    wire [1:0] _5786;
    wire [1:0] _5788;
    wire [1:0] _5791;
    wire _4791;
    wire _4792;
    wire _200;
    reg _4763;
    wire _4804;
    wire _4802;
    wire _4803;
    reg _4805;
    wire _4806;
    wire _4807;
    wire _4799;
    wire _4796;
    wire _4793;
    wire _4794;
    wire _4797;
    wire _4798;
    wire _4800;
    wire _4808;
    wire _4810;
    wire _4812;
    wire _4814;
    wire _4816;
    wire _201;
    reg f_lane0_out;
    wire _2405;
    wire _2406;
    wire _2040;
    wire _2037;
    wire [13:0] _2028;
    wire [15:0] _2029;
    wire [14:0] _2025;
    wire [15:0] _2026;
    wire [15:0] _2030;
    wire [14:0] _2022;
    wire [15:0] _2023;
    wire _2020;
    wire [15:0] _2031;
    reg [15:0] _2034;
    wire _2035;
    wire _2019;
    wire _2036;
    wire _2011;
    wire [17:0] _1988;
    wire [18:0] _1984;
    wire [18:0] _1982;
    reg [18:0] _1985;
    wire _1986;
    wire _1987;
    wire [18:0] _1989;
    wire [17:0] _1980;
    wire _1978;
    wire _1979;
    wire [18:0] _1981;
    wire _1990;
    wire [17:0] _1975;
    wire _1970;
    wire _1969;
    wire _1971;
    wire [16:0] _1965;
    wire _1958;
    wire [1:0] _1959;
    wire [3:0] _1960;
    wire [7:0] _1961;
    wire [15:0] _1962;
    wire [16:0] _1963;
    wire [16:0] _1956;
    wire [16:0] _1964;
    wire _1949;
    wire _5776;
    wire _5773;
    wire _5774;
    wire _5775;
    wire _2014;
    wire _2015;
    wire [15:0] _1955;
    wire [15:0] _5759;
    wire [15:0] _5760;
    wire [15:0] _5761;
    wire [15:0] _5763;
    wire [15:0] _5765;
    wire _4848;
    wire [16:0] _4840;
    reg [16:0] _4843;
    wire [16:0] _4835;
    wire [16:0] _4834;
    wire [16:0] _4836;
    reg [16:0] _4839;
    wire [7:0] _203;
    wire [8:0] _4852;
    wire [7:0] _4854;
    wire [7:0] _4855;
    wire [7:0] _4856;
    wire [7:0] _4858;
    wire [7:0] _204;
    reg [7:0] _4825;
    wire [8:0] _4851;
    wire [8:0] _4853;
    wire _4859;
    wire _4860;
    wire _4861;
    wire _4863;
    wire _205;
    reg g_extra;
    wire [16:0] _4844;
    wire [16:0] _4830;
    wire _4845;
    wire _4828;
    wire _4827;
    wire _4829;
    wire _4846;
    wire _4849;
    wire _4826;
    wire _4850;
    wire [15:0] _5767;
    wire _4821;
    wire _5756;
    wire _5749;
    wire _2699;
    wire _2692;
    wire [2:0] _207;
    wire [2:0] _5738;
    wire [2:0] _5739;
    wire [2:0] _5734;
    wire _5730;
    wire _5728;
    wire _5729;
    wire _5731;
    wire [2:0] _5735;
    wire _5726;
    wire [2:0] _5740;
    wire [2:0] _5741;
    wire [2:0] _5720;
    wire [2:0] _5721;
    wire [2:0] _5716;
    wire _5712;
    wire _5710;
    wire _5711;
    wire _5713;
    wire [2:0] _5717;
    wire _5708;
    wire [2:0] _5722;
    wire [7:0] _4879;
    wire [7:0] _4880;
    wire [7:0] _208;
    reg [7:0] g_lim;
    wire [15:0] _2084;
    wire [15:0] _210;
    wire [14:0] _4604;
    wire [15:0] _4605;
    wire [15:0] _4881;
    wire [15:0] _4882;
    wire [15:0] _4883;
    wire [15:0] _4885;
    wire [15:0] _211;
    reg [15:0] g_sr;
    wire [3:0] _4871;
    wire [3:0] _213;
    wire _4872;
    wire [3:0] _4873;
    wire [7:0] _4875;
    wire [5:0] _215;
    wire [7:0] _4869;
    wire [7:0] _4876;
    wire [15:0] _4877;
    wire _4878;
    wire _4906;
    wire [5:0] _4892;
    wire _4893;
    wire [9:0] _4888;
    wire _4890;
    wire _4886;
    wire _217;
    wire _4887;
    wire _4891;
    wire _4894;
    wire _4896;
    wire _4897;
    wire _4898;
    wire _4899;
    wire _4900;
    wire _4902;
    wire _4904;
    wire _218;
    reg g_len_cap;
    wire _4907;
    wire _4909;
    wire _219;
    reg g_len_known;
    wire [15:0] _2085;
    wire [15:0] _5700;
    wire [15:0] _5701;
    wire [15:0] _5702;
    wire _5675;
    wire _4787;
    wire _4786;
    wire _4785;
    wire _4784;
    wire _4783;
    wire _4782;
    wire _4781;
    wire _4777;
    wire _4776;
    wire _4775;
    wire _4774;
    wire _4773;
    wire _4772;
    wire _4771;
    wire [7:0] _4913;
    wire [7:0] _220;
    reg [7:0] _4912;
    wire [7:0] _221;
    wire _4307;
    wire _4308;
    wire [8:0] _4305;
    reg [8:0] _4309;
    wire _4301;
    wire _4302;
    reg [8:0] _4303;
    wire _4295;
    wire _4296;
    reg [8:0] _4297;
    wire _4289;
    wire _4290;
    reg [8:0] _4291;
    wire _4283;
    wire _4284;
    reg [8:0] _4285;
    wire _4277;
    wire _4278;
    reg [8:0] _4279;
    wire _4271;
    wire _4272;
    reg [8:0] _4273;
    wire _4265;
    wire _4266;
    reg [8:0] _4267;
    wire _4259;
    wire _4260;
    reg [8:0] _4261;
    wire _4253;
    wire _4254;
    reg [8:0] _4255;
    wire _4247;
    wire _4248;
    reg [8:0] _4249;
    wire _4241;
    wire _4242;
    reg [8:0] _4243;
    wire _4235;
    wire _4236;
    reg [8:0] _4237;
    wire _4229;
    wire _4230;
    reg [8:0] _4231;
    wire _4223;
    wire _4224;
    reg [8:0] _4225;
    wire _4217;
    wire _4218;
    reg [8:0] _4219;
    wire _4211;
    wire _4212;
    reg [8:0] _4213;
    wire _4205;
    wire _4206;
    reg [8:0] _4207;
    wire _4199;
    wire _4200;
    reg [8:0] _4201;
    wire _4193;
    wire _4194;
    reg [8:0] _4195;
    wire _4187;
    wire _4188;
    reg [8:0] _4189;
    wire _4181;
    wire _4182;
    reg [8:0] _4183;
    wire _4175;
    wire _4176;
    reg [8:0] _4177;
    wire _4169;
    wire _4170;
    reg [8:0] _4171;
    wire _4163;
    wire _4164;
    reg [8:0] _4165;
    wire _4157;
    wire _4158;
    reg [8:0] _4159;
    wire _4151;
    wire _4152;
    reg [8:0] _4153;
    wire _4145;
    wire _4146;
    reg [8:0] _4147;
    wire _4139;
    wire _4140;
    reg [8:0] _4141;
    wire _4133;
    wire _4134;
    reg [8:0] _4135;
    wire _4127;
    wire _4128;
    reg [8:0] _4129;
    wire [4:0] _4915;
    wire [4:0] _4916;
    wire [4:0] _222;
    reg [4:0] _4119;
    wire _4121;
    wire _4122;
    wire [7:0] _4924;
    wire [7:0] _4922;
    wire [7:0] _4925;
    wire [7:0] _223;
    reg [7:0] _4921;
    wire [7:0] _5031;
    wire [7:0] _4933;
    wire [7:0] _4931;
    wire [7:0] _4934;
    wire [7:0] _4935;
    wire [7:0] _224;
    reg [7:0] _4930;
    wire _4095;
    wire [7:0] _4097;
    wire _4093;
    wire [7:0] _4094;
    wire [7:0] _4098;
    wire [1:0] _4088;
    wire [7:0] _4090;
    wire [1:0] _4086;
    wire [7:0] _4087;
    wire [7:0] _4091;
    wire [2:0] _4081;
    wire [7:0] _4083;
    wire [2:0] _4079;
    wire [7:0] _4080;
    wire [7:0] _4084;
    wire [3:0] _4074;
    wire [7:0] _4076;
    wire [3:0] _4072;
    wire [7:0] _4073;
    wire [7:0] _4077;
    wire [4:0] _4067;
    wire [7:0] _4069;
    wire [4:0] _4065;
    wire [7:0] _4066;
    wire [7:0] _4070;
    wire [5:0] _4060;
    wire [7:0] _4062;
    wire [5:0] _4058;
    wire [7:0] _4059;
    wire [7:0] _4063;
    wire [6:0] _4053;
    wire [7:0] _4055;
    wire [6:0] _4051;
    wire [7:0] _4052;
    wire [7:0] _4056;
    wire _4939;
    wire _4941;
    wire _4937;
    wire _4943;
    wire _4944;
    wire _225;
    reg f_rx_msb;
    wire [7:0] _4049;
    wire [3:0] _4044;
    wire [2:0] _4045;
    reg [7:0] _4099;
    wire [3:0] _4988;
    wire [3:0] _4987;
    wire [7:0] _4989;
    wire [1:0] _4985;
    wire [5:0] _4984;
    wire [7:0] _4986;
    wire _4982;
    wire [6:0] _4981;
    wire [7:0] _4983;
    reg [7:0] _4990;
    wire [3:0] _4978;
    wire [3:0] _4977;
    wire [7:0] _4979;
    wire [5:0] _4975;
    wire [1:0] _4974;
    wire [7:0] _4976;
    wire [6:0] _4972;
    reg [7:0] _4969;
    wire [3:0] _4962;
    wire [7:0] _4963;
    wire [5:0] _4958;
    wire [7:0] _4959;
    wire [6:0] _4954;
    wire [7:0] _4955;
    wire _4952;
    wire [7:0] _4956;
    wire _4951;
    wire [7:0] _4960;
    wire _4950;
    wire [7:0] _4964;
    wire [7:0] _4970;
    wire _4971;
    wire [7:0] _4973;
    reg [7:0] _4980;
    reg [7:0] _4991;
    wire [7:0] _4992;
    wire [7:0] _226;
    reg [7:0] f_rx_sr;
    wire [7:0] _4100;
    reg [7:0] f_eng_d;
    wire _4932;
    wire _5021;
    wire _4926;
    wire _4927;
    wire _5019;
    wire [3:0] _5008;
    wire [1:0] _4948;
    wire [4:0] _228;
    wire [2:0] _4945;
    wire _4946;
    wire [1:0] _4949;
    reg [4:0] _5005;
    wire [4:0] _5000;
    wire [4:0] _5006;
    wire _5007;
    wire [3:0] _5010;
    wire _4996;
    wire [3:0] _4998;
    wire _4994;
    wire [3:0] _5011;
    wire _4993;
    wire [3:0] _5012;
    wire [3:0] _5013;
    wire [3:0] _229;
    reg [3:0] f_rx_n;
    wire _2614;
    wire _2615;
    wire [2:0] _2605;
    wire [2:0] _2604;
    wire [2:0] _2603;
    wire [2:0] _2602;
    reg [2:0] f_w_rx_pin;
    wire _2607;
    wire _2601;
    wire f_partial;
    wire _2609;
    wire _2616;
    wire [1:0] _2594;
    wire [1:0] _2593;
    wire [1:0] _2592;
    wire [1:0] _2591;
    reg [1:0] f_w_rx_op;
    wire [1:0] f_a_rx_op;
    wire _2599;
    wire _2600;
    wire _2617;
    reg f_eng_push;
    wire _2626;
    wire _2623;
    wire _2624;
    wire _2622;
    wire _2625;
    wire _2627;
    wire _5022;
    wire _231;
    reg _5016;
    wire _232;
    wire _5017;
    wire _233;
    wire _5024;
    wire _234;
    reg f_eng_wait;
    wire [7:0] _5030;
    wire _4923;
    wire _5028;
    wire _2548;
    wire _2549;
    wire _2550;
    wire _4917;
    wire _4918;
    wire _5026;
    wire _5029;
    wire _235;
    reg _2547;
    wire _2553;
    wire _2552;
    wire _2554;
    wire [7:0] _5032;
    wire [7:0] _5033;
    wire [7:0] _236;
    wire [7:0] _237;
    wire [8:0] _4108;
    wire [7:0] _239;
    wire _241;
    wire [8:0] _4107;
    wire [8:0] _4109;
    reg [8:0] _4123;
    wire [4:0] _5580;
    wire _5577;
    wire _2717;
    wire _2718;
    wire _2719;
    wire _2715;
    wire _1798;
    wire _5566;
    wire _5567;
    wire _5568;
    wire [1:0] _5571;
    wire _5559;
    wire _5560;
    wire _5561;
    wire _5562;
    wire [1:0] _5564;
    wire [2:0] _5545;
    wire [2:0] _5542;
    wire _5538;
    wire _5536;
    wire _5537;
    wire _5539;
    wire [2:0] _5543;
    wire _5534;
    wire [2:0] _5546;
    wire _5547;
    wire [2:0] _5528;
    wire _5524;
    wire _5522;
    wire _5523;
    wire _5525;
    wire [2:0] _5529;
    wire _5520;
    wire [2:0] _5531;
    wire _5532;
    wire _5548;
    wire _5549;
    wire _5550;
    wire _5516;
    wire _5514;
    wire _5517;
    wire [15:0] _5509;
    wire _5510;
    wire _5507;
    wire _5511;
    wire _5505;
    wire _5506;
    wire _5512;
    wire _5518;
    wire _5551;
    wire [1:0] _5553;
    wire [1:0] _5555;
    wire [1:0] _5501;
    wire _5495;
    wire [1:0] _5497;
    wire [1:0] _5499;
    wire [1:0] _5502;
    wire _5064;
    wire _5065;
    wire _242;
    reg _5036;
    wire _5077;
    wire _5075;
    wire _5076;
    reg _5078;
    wire _5079;
    wire _5080;
    wire _1804;
    wire _1801;
    wire _1800;
    wire _1802;
    wire _1805;
    wire _1806;
    wire _1807;
    wire _5072;
    wire _5069;
    wire _5066;
    wire _5067;
    wire _5070;
    wire _5071;
    wire _5073;
    wire _5081;
    wire _5083;
    wire _5085;
    wire _5087;
    wire _5089;
    wire _243;
    reg f_lane1_out;
    wire _2466;
    wire _2467;
    wire _2460;
    wire _2461;
    wire _2457;
    wire _245;
    wire _2454;
    wire _2455;
    wire _2456;
    wire _2458;
    wire _2462;
    wire _2463;
    wire _2468;
    wire [1:0] _5504;
    wire _1743;
    wire _1744;
    reg _1740;
    wire _1741;
    wire _1733;
    wire _1732;
    wire _1731;
    wire _1730;
    wire _1729;
    wire _1728;
    wire _1727;
    wire _1726;
    wire [2:0] _247;
    reg _1734;
    reg _1737;
    wire _1742;
    wire _249;
    wire _1745;
    wire _1724;
    wire _1721;
    wire [13:0] _1712;
    wire [15:0] _1713;
    wire [14:0] _1709;
    wire [15:0] _1710;
    wire [15:0] _1714;
    wire [14:0] _1706;
    wire [15:0] _1707;
    wire _1704;
    wire [15:0] _1715;
    reg [15:0] _1718;
    wire _1719;
    wire _1703;
    wire _1720;
    wire _1695;
    wire [17:0] _1672;
    wire [18:0] _1666;
    reg [18:0] _1669;
    wire _1670;
    wire _1671;
    wire [18:0] _1673;
    wire [17:0] _1664;
    wire _1662;
    wire _1663;
    wire [18:0] _1665;
    wire _1674;
    wire [17:0] _1659;
    wire _1654;
    wire _1653;
    wire _1655;
    wire [16:0] _1649;
    wire _1642;
    wire [1:0] _1643;
    wire [3:0] _1644;
    wire [7:0] _1645;
    wire [15:0] _1646;
    wire [16:0] _1647;
    wire [16:0] _1640;
    wire [16:0] _1648;
    wire _1633;
    wire _5491;
    wire _5488;
    wire _5489;
    wire _5490;
    wire _1698;
    wire _1699;
    wire [15:0] _1639;
    wire [15:0] _5474;
    wire [15:0] _5475;
    wire [15:0] _5476;
    wire [15:0] _5478;
    wire [15:0] _5480;
    wire _5121;
    wire [16:0] _5113;
    reg [16:0] _5116;
    wire [16:0] _5107;
    wire [16:0] _5109;
    reg [16:0] _5112;
    wire [7:0] _251;
    wire [8:0] _5125;
    wire [7:0] _5127;
    wire [7:0] _5128;
    wire [7:0] _5129;
    wire [7:0] _5131;
    wire [7:0] _252;
    reg [7:0] _5098;
    wire [8:0] _5124;
    wire [8:0] _5126;
    wire _5132;
    wire _5133;
    wire _5134;
    wire _5136;
    wire _253;
    reg g_extra_0;
    wire [16:0] _5117;
    wire [16:0] _5103;
    wire _5118;
    wire _1701;
    wire _1702;
    wire _5101;
    wire _5100;
    wire _5102;
    wire _5119;
    wire _5122;
    wire _5099;
    wire _5123;
    wire [15:0] _5482;
    wire _5094;
    wire _5471;
    wire _2325;
    wire _2301;
    wire _2302;
    wire _5451;
    wire _5398;
    wire _1858;
    wire f_pkt_wr1;
    wire _1840;
    wire _1860;
    wire _1835;
    wire _1829;
    wire [2:0] _1823;
    wire _1818;
    wire g_tx_bit_0;
    wire _1819;
    wire _1820;
    wire _1821;
    wire [2:0] _1824;
    wire _1826;
    wire _1827;
    wire _1792;
    wire _1828;
    wire _1830;
    reg _1833;
    wire _1785;
    wire [5:0] _1776;
    wire _1777;
    wire _1778;
    wire [9:0] _1772;
    wire _1774;
    wire _1775;
    wire _1779;
    wire [2:0] _255;
    wire [2:0] _5390;
    wire [2:0] _5391;
    wire [2:0] _5386;
    wire _5382;
    wire _5380;
    wire _5381;
    wire _5383;
    wire [2:0] _5387;
    wire _5378;
    wire [2:0] _5392;
    wire [2:0] _5393;
    wire [2:0] _5372;
    wire [2:0] _5373;
    wire [2:0] _5368;
    wire _5364;
    wire _5362;
    wire _5363;
    wire _5365;
    wire [2:0] _5369;
    wire _5360;
    wire [2:0] _5374;
    wire [7:0] _5152;
    wire [7:0] _5153;
    wire [7:0] _256;
    reg [7:0] g_lim_0;
    wire [15:0] _1768;
    wire [15:0] _258;
    wire [14:0] _4528;
    wire [15:0] _4529;
    wire [15:0] _5154;
    wire [15:0] _5155;
    wire [15:0] _5156;
    wire [15:0] _5158;
    wire [15:0] _259;
    reg [15:0] g_sr_0;
    wire [3:0] _5144;
    wire [3:0] _261;
    wire _5145;
    wire [3:0] _5146;
    wire [7:0] _5148;
    wire [5:0] _263;
    wire [7:0] _5142;
    wire [7:0] _5149;
    wire [15:0] _5150;
    wire _5151;
    wire _5179;
    wire [5:0] _5165;
    wire _5166;
    wire [9:0] _5161;
    wire _5163;
    wire _5159;
    wire _265;
    wire _5160;
    wire _5164;
    wire _5167;
    wire _5169;
    wire _5170;
    wire _5171;
    wire _5172;
    wire _5173;
    wire _5175;
    wire _5177;
    wire _266;
    reg g_len_cap_0;
    wire _5180;
    wire _5182;
    wire _267;
    reg g_len_known_0;
    wire [15:0] _1769;
    wire [15:0] _5352;
    wire [15:0] _5353;
    wire [15:0] _5354;
    wire _5327;
    wire _5060;
    wire _5059;
    wire _5058;
    wire _5057;
    wire _5056;
    wire _5055;
    wire _5054;
    wire _5050;
    wire _5049;
    wire _5048;
    wire _5047;
    wire _5046;
    wire _5045;
    wire _5044;
    wire [7:0] _2385;
    wire [7:0] _2384;
    wire [7:0] _2383;
    wire [7:0] _2382;
    wire [7:0] _2381;
    wire [7:0] _2380;
    wire [7:0] _2379;
    wire [7:0] _2378;
    wire [7:0] _2377;
    wire [7:0] _2376;
    wire [7:0] _2375;
    wire [7:0] _2374;
    wire [7:0] _2373;
    wire [7:0] _2372;
    wire [7:0] _2371;
    wire [7:0] _2370;
    reg [11:0] _2189;
    wire [11:0] _2343;
    wire [11:0] _5183;
    wire [11:0] _5184;
    wire [11:0] _268;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _2344;
    wire [11:0] _2340;
    wire [11:0] _5185;
    wire [11:0] _5186;
    wire [11:0] _269;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _2341;
    wire _1555;
    wire [11:0] _271;
    wire [12:0] _1543;
    wire _1549;
    wire _1550;
    wire _5190;
    wire _5191;
    wire _272;
    reg _2363;
    wire _5218;
    wire _5219;
    wire _274;
    wire _5192;
    wire _275;
    reg _5189;
    wire _5215;
    wire _1872;
    wire _1873;
    wire [12:0] _1867;
    wire [11:0] _277;
    wire [12:0] _1866;
    wire [12:0] f_pkt_addr1;
    wire _1869;
    wire _1870;
    wire [11:0] _279;
    wire [11:0] _5199;
    wire [11:0] _5200;
    wire [11:0] _5197;
    wire _5195;
    wire [11:0] _5198;
    wire [11:0] _5201;
    wire [11:0] _5203;
    wire [11:0] _280;
    reg [11:0] _1864;
    wire _1865;
    wire _1871;
    wire _1874;
    wire _2320;
    wire _2315;
    wire _2310;
    wire _5211;
    wire _5213;
    wire _281;
    reg _2308;
    wire _2304;
    wire _2305;
    wire _2309;
    wire _2311;
    wire _2316;
    wire _2321;
    wire f_pkt_tx_req1;
    wire _2331;
    wire _2332;
    wire _2328;
    wire _2329;
    wire _2330;
    wire _2333;
    wire f_pkt_gh;
    wire _5216;
    wire _5220;
    wire _5222;
    wire _5224;
    wire _5226;
    wire _282;
    reg _2336;
    wire _5227;
    wire _283;
    wire _1551;
    wire _1552;
    wire _1553;
    wire _285;
    wire _1554;
    wire _1556;
    wire [11:0] _5228;
    wire [11:0] _286;
    reg [11:0] _2188;
    wire [11:0] _2342;
    wire [11:0] _2345;
    wire [11:0] _2346;
    wire [3:0] _5229;
    wire [3:0] _287;
    reg [3:0] _2369;
    reg [7:0] _2386;
    wire [7:0] _5233;
    wire [7:0] _288;
    reg [7:0] _5232;
    wire [7:0] _289;
    wire _5037;
    wire _5038;
    wire [7:0] _5039;
    wire _290;
    wire _2713;
    wire _2711;
    wire _2712;
    wire _2714;
    wire [7:0] _5041;
    wire [6:0] _5240;
    wire [7:0] _5241;
    wire [6:0] _5238;
    wire [7:0] _5239;
    wire [7:0] _5242;
    wire [7:0] _5243;
    wire [7:0] _5244;
    wire [7:0] _5245;
    wire [7:0] _5246;
    wire [7:0] _5234;
    wire [7:0] _5235;
    wire [7:0] _5236;
    wire [7:0] _5237;
    wire [7:0] _5247;
    wire [7:0] _291;
    reg [7:0] g_byte;
    wire _2708;
    wire _2705;
    wire _2706;
    wire _2709;
    wire [7:0] _5042;
    wire _5043;
    wire [7:0] _5051;
    wire _293;
    wire [7:0] _5052;
    wire _5053;
    wire [2:0] _5255;
    wire [2:0] _5256;
    wire [2:0] _5257;
    wire [2:0] _5258;
    wire [2:0] _5259;
    wire [2:0] _5249;
    wire [2:0] _5250;
    wire [2:0] _5251;
    wire [2:0] _5252;
    wire [2:0] _5253;
    wire [2:0] _5260;
    wire [2:0] _5262;
    wire [2:0] _294;
    reg [2:0] g_bitpos;
    reg _5061;
    wire _296;
    wire [31:0] _298;
    wire [30:0] _5315;
    wire [31:0] _5317;
    wire _5308;
    wire _5309;
    wire [31:0] _5311;
    wire [30:0] _5305;
    wire [31:0] _5307;
    wire [31:0] _5312;
    wire [5:0] _300;
    wire [5:0] _5301;
    wire _5302;
    wire _5303;
    wire [9:0] _5296;
    wire _5298;
    wire _5299;
    wire _302;
    wire _5295;
    wire _5300;
    wire _5304;
    wire [31:0] _5313;
    wire [31:0] _5314;
    wire [5:0] _304;
    wire [5:0] _5272;
    wire [5:0] _5273;
    wire [5:0] _5274;
    wire [5:0] _5275;
    wire [5:0] _5266;
    wire [5:0] _5267;
    wire [5:0] _5268;
    wire [5:0] _5269;
    wire [5:0] _5270;
    wire [5:0] _5276;
    wire [5:0] _5277;
    wire [5:0] _5279;
    wire [5:0] _305;
    reg [5:0] g_left;
    wire _1814;
    wire _1815;
    wire _4548;
    wire _4547;
    wire _4549;
    wire _4550;
    wire [31:0] _5318;
    wire [31:0] _5319;
    wire [31:0] _5320;
    wire [31:0] _307;
    wire _5286;
    wire _5287;
    wire [31:0] _5289;
    wire [30:0] _5283;
    wire [31:0] _5285;
    wire [31:0] _5290;
    wire [30:0] _5280;
    wire [31:0] _5282;
    wire [31:0] _5291;
    wire [31:0] _5292;
    wire [31:0] _5293;
    wire [31:0] _5294;
    wire [31:0] _5321;
    wire [31:0] _5322;
    wire [31:0] _5324;
    wire [31:0] _308;
    reg [31:0] g_crc;
    wire _4554;
    wire _4555;
    wire _5062;
    wire _5063;
    wire _5325;
    wire _5326;
    wire _5328;
    wire _5330;
    wire _309;
    reg g_last;
    wire _2498;
    wire _2495;
    wire _2499;
    wire _5332;
    wire _5333;
    wire _5334;
    wire _5336;
    wire _310;
    reg g_prev;
    wire _2492;
    wire _5337;
    wire _5338;
    wire _311;
    reg _2488;
    wire _2484;
    wire _5340;
    wire _5342;
    wire _5344;
    wire _312;
    reg _2482;
    wire _2478;
    wire _2479;
    wire _2483;
    wire _2485;
    wire _2489;
    wire _2477;
    wire _2493;
    wire _2500;
    wire _2501;
    wire _2502;
    wire [15:0] _5355;
    wire [15:0] _5346;
    wire [15:0] _5347;
    wire [15:0] _5348;
    wire [15:0] _5349;
    wire [15:0] _5350;
    wire [15:0] _5356;
    wire [15:0] _5358;
    wire [15:0] _313;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _1809;
    wire _1816;
    wire [2:0] _5375;
    wire [2:0] _5376;
    wire [2:0] _5394;
    wire [2:0] _5396;
    wire [2:0] _314;
    reg [2:0] g_run;
    wire _1754;
    wire [1:0] _316;
    wire _1749;
    wire _1750;
    wire _1755;
    wire _1756;
    wire _1757;
    wire _1771;
    wire _1780;
    wire g_rx_push;
    reg g_push_r;
    wire _1834;
    wire f_pkt_push1;
    wire _1861;
    wire f_pkt_acc1;
    wire _5400;
    wire _5402;
    wire _317;
    reg f_pkt_wv1;
    wire _2323;
    wire _2324;
    wire _5449;
    wire _2297;
    wire _2298;
    wire [6:0] _1545;
    wire _5406;
    wire [6:0] _319;
    wire _5404;
    wire _5407;
    wire [6:0] _5409;
    wire [6:0] _5410;
    wire [6:0] _320;
    reg [6:0] _1546;
    wire [12:0] _1548;
    wire _2172;
    wire _2173;
    wire [12:0] _2167;
    wire [11:0] _322;
    wire [12:0] _2166;
    wire [12:0] f_pkt_addr0;
    wire _2169;
    wire _2170;
    wire [11:0] _324;
    wire [11:0] _5429;
    wire [11:0] _5426;
    wire _5424;
    wire [11:0] _5427;
    wire [1:0] _5413;
    wire [1:0] _5415;
    wire [1:0] _325;
    reg [1:0] _1856;
    wire _2158;
    wire _1852;
    wire f_rmw_go;
    wire f_pkt_wr0;
    wire _5417;
    wire _5419;
    wire _5421;
    wire _326;
    reg f_pkt_wv0;
    wire _2156;
    wire _2160;
    wire _2151;
    wire f_pkt_push0;
    wire _2161;
    wire f_pkt_acc0;
    wire [11:0] _5430;
    wire [11:0] _5432;
    wire [11:0] _327;
    reg [11:0] _2164;
    wire _2165;
    wire _2171;
    wire _2174;
    wire _5439;
    wire _5441;
    wire _5443;
    wire _328;
    reg _2293;
    wire _2294;
    wire _2289;
    wire _2284;
    wire _5445;
    wire _5447;
    wire _329;
    reg _2282;
    wire _2278;
    wire _2279;
    wire _2283;
    wire _2285;
    wire _2290;
    wire _2295;
    wire f_pkt_tx_req0;
    wire _2299;
    wire f_pkt_g0;
    wire _5448;
    wire _5450;
    wire _5452;
    wire _331;
    wire f_spec_we;
    wire _5454;
    wire _332;
    reg _1843;
    wire _2276;
    wire _1849;
    wire _334;
    wire _1848;
    wire f_store_we;
    wire _1845;
    wire f_fetch_rd;
    wire _1847;
    wire _1851;
    wire _2275;
    wire _2277;
    wire _2303;
    wire f_pkt_g1;
    wire _5455;
    wire _5457;
    wire _5459;
    wire _335;
    reg _2319;
    wire _5464;
    wire _5460;
    wire _5461;
    wire _5462;
    wire _5466;
    wire _5194;
    wire _5468;
    wire _5207;
    wire _5205;
    wire _5208;
    wire _5209;
    wire _5470;
    wire _336;
    reg _2314;
    wire _5472;
    wire _337;
    wire _1793;
    wire _339;
    wire _1794;
    wire _1795;
    wire _1796;
    wire _5091;
    wire _5090;
    wire _5092;
    wire _5093;
    wire _5095;
    wire [15:0] _5483;
    wire [15:0] _5485;
    wire [15:0] _340;
    reg [15:0] g_ph;
    wire _1697;
    wire _1627;
    wire _1626;
    wire _1625;
    wire _1624;
    wire _1623;
    wire _1622;
    wire _1621;
    wire _1620;
    reg _1628;
    reg _1631;
    wire _1632;
    wire _1651;
    wire _1652;
    wire _1700;
    wire [17:0] _1691;
    wire _1689;
    wire _1690;
    wire [18:0] _1692;
    wire [17:0] _1687;
    wire [14:0] _1678;
    wire [15:0] _1679;
    reg [15:0] _1682;
    wire [18:0] _1684;
    wire _1685;
    wire _1686;
    wire [18:0] _1688;
    wire _1693;
    wire _5486;
    wire _5487;
    wire _5492;
    wire _5494;
    wire _341;
    reg g_hoff;
    wire _1634;
    wire [16:0] _1650;
    wire [18:0] _1656;
    wire _1657;
    wire _1658;
    wire [18:0] _1660;
    wire [17:0] _1612;
    wire [18:0] _1605;
    wire [15:0] _343;
    wire [14:0] _1598;
    wire [15:0] _1599;
    wire [18:0] _1600;
    wire [16:0] _1601;
    wire [18:0] _1603;
    wire [18:0] _1606;
    reg [18:0] _1609;
    wire _1610;
    wire _1611;
    wire [18:0] _1613;
    wire _1661;
    wire _1675;
    wire _877;
    wire _1594;
    wire _1593;
    wire _1595;
    wire _1676;
    wire _1694;
    wire _1696;
    wire _1722;
    wire [1:0] _345;
    wire _1589;
    wire _1590;
    wire _1587;
    wire _1591;
    wire _1584;
    reg _1581;
    wire _1574;
    wire _1573;
    wire _1572;
    wire _1571;
    wire _1570;
    wire _1569;
    wire _1568;
    wire _1567;
    wire [2:0] _347;
    reg _1575;
    reg _1578;
    wire _1582;
    wire _1583;
    wire _1585;
    wire _1592;
    wire _1725;
    wire _349;
    wire _1746;
    wire _351;
    wire _1566;
    wire _1747;
    wire [1:0] _5556;
    wire _1791;
    wire [1:0] _5558;
    wire _5264;
    wire [1:0] _5565;
    wire _2453;
    wire [1:0] _5572;
    wire _2450;
    wire _2451;
    wire [1:0] _5574;
    wire [1:0] _352;
    reg [1:0] g_mode;
    wire _1565;
    wire _1797;
    wire _1799;
    wire _1808;
    wire _2710;
    wire _2716;
    wire _2720;
    wire _2701;
    wire _2702;
    wire _2703;
    wire _2704;
    wire _2721;
    wire _2686;
    wire _2684;
    wire _2687;
    wire _5575;
    wire _5576;
    wire _353;
    wire _5578;
    wire [4:0] _5581;
    wire [4:0] _354;
    reg [4:0] _4106;
    reg [8:0] _4310;
    wire [7:0] _4311;
    wire _4764;
    wire _4765;
    wire [7:0] _4766;
    wire _355;
    wire _2697;
    wire _2695;
    wire _2696;
    wire _2698;
    wire [7:0] _4768;
    wire [6:0] _5588;
    wire [7:0] _5589;
    wire [6:0] _5586;
    wire [7:0] _5587;
    wire [7:0] _5590;
    wire [7:0] _5591;
    wire [7:0] _5592;
    wire [7:0] _5593;
    wire [7:0] _5594;
    wire [7:0] _5582;
    wire [7:0] _5583;
    wire [7:0] _5584;
    wire [7:0] _5585;
    wire [7:0] _5595;
    wire [7:0] _356;
    reg [7:0] g_byte_0;
    wire [7:0] _4769;
    wire _4770;
    wire [7:0] _4778;
    wire _358;
    wire [7:0] _4779;
    wire _4780;
    wire [2:0] _5603;
    wire [2:0] _5604;
    wire [2:0] _5605;
    wire [2:0] _5606;
    wire [2:0] _5607;
    wire [2:0] _5597;
    wire [2:0] _5598;
    wire [2:0] _5599;
    wire [2:0] _5600;
    wire [2:0] _5601;
    wire [2:0] _5608;
    wire [2:0] _5610;
    wire [2:0] _359;
    reg [2:0] g_bitpos_0;
    reg _4788;
    wire _361;
    wire [31:0] _363;
    wire [30:0] _5663;
    wire [31:0] _5665;
    wire _5656;
    wire _5657;
    wire [31:0] _5659;
    wire [30:0] _5653;
    wire [31:0] _5655;
    wire [31:0] _5660;
    wire [5:0] _365;
    wire [5:0] _5649;
    wire _5650;
    wire _5651;
    wire [9:0] _5644;
    wire _5646;
    wire _5647;
    wire _367;
    wire _5643;
    wire _5648;
    wire _5652;
    wire [31:0] _5661;
    wire [31:0] _5662;
    wire [5:0] _369;
    wire [5:0] _5620;
    wire [5:0] _5621;
    wire [5:0] _5622;
    wire [5:0] _5623;
    wire [5:0] _5614;
    wire [5:0] _5615;
    wire [5:0] _5616;
    wire [5:0] _5617;
    wire [5:0] _5618;
    wire [5:0] _5624;
    wire [5:0] _5625;
    wire [5:0] _5627;
    wire [5:0] _370;
    reg [5:0] g_left_0;
    wire _2130;
    wire _2131;
    wire _4624;
    wire _4623;
    wire _4625;
    wire _4626;
    wire [31:0] _5666;
    wire _2072;
    wire [31:0] _5667;
    wire [31:0] _5668;
    wire [31:0] _372;
    wire _5634;
    wire _5635;
    wire [31:0] _5637;
    wire [30:0] _5631;
    wire [31:0] _5633;
    wire [31:0] _5638;
    wire [30:0] _5628;
    wire [31:0] _5630;
    wire [31:0] _5639;
    wire [31:0] _5640;
    wire [31:0] _5641;
    wire [31:0] _5642;
    wire [31:0] _5669;
    wire [31:0] _5670;
    wire [31:0] _5672;
    wire [31:0] _373;
    reg [31:0] g_crc_0;
    wire _4630;
    wire _4631;
    wire _4789;
    wire _4790;
    wire _5673;
    wire _5674;
    wire _5676;
    wire _5678;
    wire _374;
    reg g_last_0;
    wire _2437;
    wire _2434;
    wire _2438;
    wire _5680;
    wire _5681;
    wire _5682;
    wire _5684;
    wire _375;
    reg g_prev_0;
    wire _2431;
    wire _5685;
    wire _5686;
    wire _376;
    reg _2427;
    wire _2423;
    wire _5688;
    wire _5690;
    wire _5692;
    wire _377;
    reg _2421;
    wire _2417;
    wire _2418;
    wire _2422;
    wire _2424;
    wire _2428;
    wire _2416;
    wire _2432;
    wire _2439;
    wire _2440;
    wire _2441;
    wire [15:0] _5703;
    wire [15:0] _5694;
    wire [15:0] _5695;
    wire [15:0] _5696;
    wire [15:0] _5697;
    wire [15:0] _5698;
    wire [15:0] _5704;
    wire [15:0] _5706;
    wire [15:0] _378;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _2125;
    wire _2132;
    wire [2:0] _5723;
    wire [2:0] _5724;
    wire [2:0] _5742;
    wire [2:0] _5744;
    wire [2:0] _379;
    reg [2:0] g_run_0;
    wire _2070;
    wire [1:0] _381;
    wire _2065;
    wire _2066;
    wire _2071;
    wire _2689;
    wire _2690;
    wire _2693;
    wire _2059;
    wire _2060;
    reg _2056;
    wire _2057;
    wire _2049;
    wire _2048;
    wire _2047;
    wire _2046;
    wire _2045;
    wire _2044;
    wire _2043;
    wire _2042;
    wire [2:0] _383;
    reg _2050;
    reg _2053;
    wire _2058;
    wire _385;
    wire _2061;
    wire _2120;
    wire _2017;
    wire _2018;
    wire _2117;
    wire _2116;
    wire _2118;
    wire _2121;
    wire _2122;
    wire _2123;
    wire _2114;
    wire _2113;
    wire _2115;
    wire _2124;
    wire _2694;
    wire _2700;
    wire _5745;
    wire _5746;
    wire _5747;
    wire _5751;
    wire _5423;
    wire _5753;
    wire _5436;
    wire _5434;
    wire _5437;
    wire _5438;
    wire _5755;
    wire _386;
    reg _2288;
    wire _5757;
    wire _387;
    wire _2109;
    wire _389;
    wire _2110;
    wire _2111;
    wire _2112;
    wire _4818;
    wire _4817;
    wire _4819;
    wire _4820;
    wire _4822;
    wire [15:0] _5768;
    wire [15:0] _5770;
    wire [15:0] _390;
    reg [15:0] g_ph_0;
    wire _2013;
    wire _1943;
    wire _1942;
    wire _1941;
    wire _1940;
    wire _1939;
    wire _1938;
    wire _1937;
    wire [7:0] _392;
    reg [7:0] _1619;
    wire _1936;
    reg _1944;
    reg _1947;
    wire _1948;
    wire _1967;
    wire _1968;
    wire _2016;
    wire [17:0] _2007;
    wire _2005;
    wire _2006;
    wire [18:0] _2008;
    wire [17:0] _2003;
    wire [14:0] _1994;
    wire [15:0] _1995;
    reg [15:0] _1998;
    wire [18:0] _2000;
    wire _2001;
    wire _2002;
    wire [18:0] _2004;
    wire _2009;
    wire _5771;
    wire _5772;
    wire _5777;
    wire _5779;
    wire _393;
    reg g_hoff_0;
    wire _1950;
    wire [16:0] _1966;
    wire [18:0] _1972;
    wire _1973;
    wire _1974;
    wire [18:0] _1976;
    wire [17:0] _1931;
    wire [18:0] _1924;
    wire [15:0] _395;
    wire [14:0] _1917;
    wire [15:0] _1918;
    wire [18:0] _1919;
    wire [16:0] _1920;
    wire [18:0] _1922;
    wire [18:0] _1925;
    reg [18:0] _1928;
    wire _1929;
    wire _1930;
    wire [18:0] _1932;
    wire _1977;
    wire _1991;
    wire _863;
    wire _1913;
    wire _1912;
    wire _1914;
    wire _1992;
    wire _2010;
    wire _2012;
    wire _2038;
    wire _1908;
    wire _1909;
    wire _1906;
    wire _1910;
    wire _1903;
    reg _1900;
    wire _1893;
    wire _1892;
    wire _1891;
    wire _1890;
    wire _1889;
    wire _1888;
    wire _1887;
    wire _1886;
    wire [2:0] _397;
    reg _1894;
    reg _1897;
    wire _1901;
    wire _1902;
    wire _1904;
    wire _1911;
    wire _2041;
    wire _2062;
    wire [1:0] _399;
    wire _2399;
    wire _2400;
    wire _401;
    wire _2396;
    wire _403;
    wire _405;
    wire _2393;
    wire _2394;
    wire _2395;
    wire _2397;
    wire _2401;
    wire _2402;
    wire _2407;
    wire [1:0] _5793;
    wire [1:0] _5845;
    wire _2107;
    wire [1:0] _5847;
    wire _5612;
    wire [1:0] _5854;
    wire _2392;
    wire [1:0] _5861;
    wire [2:0] _3730;
    wire [2:0] _3729;
    wire [2:0] _3728;
    wire [2:0] _3727;
    reg [2:0] f_w_tx_pin;
    wire _3723;
    wire _3722;
    wire _3721;
    wire _3720;
    reg _3724;
    wire _5780;
    wire _5781;
    wire [2:0] _5783;
    wire [2:0] _406;
    wire _2389;
    wire _2390;
    wire [1:0] _5863;
    wire [1:0] _407;
    reg [1:0] g_mode_0;
    wire _1884;
    wire _1885;
    wire _2063;
    wire _2073;
    wire _2087;
    wire _2096;
    wire g_rx_push_0;
    reg g_push_r_0;
    wire _2150;
    wire _2515;
    wire _4715;
    wire _409;
    wire _4716;
    wire _410;
    wire _4114;
    wire _4116;
    wire _5864;
    wire [5:0] _5870;
    reg [5:0] _5873;
    wire [5:0] _411;
    wire f_tx_empty;
    wire _5880;
    wire _5882;
    wire _5877;
    wire [1:0] _2681;
    wire [1:0] _2679;
    wire [1:0] _2678;
    wire [1:0] _2677;
    wire [1:0] _2676;
    reg [1:0] _2680;
    wire [1:0] f_a_tx_op;
    wire _5875;
    wire _5878;
    wire _5879;
    wire _5883;
    wire _412;
    reg f_tx_last;
    wire _1079;
    wire _1078;
    wire _1080;
    wire _1081;
    wire _1082;
    wire [3:0] _1076;
    reg _1083;
    wire _1084;
    wire [15:0] _1071;
    wire _1073;
    wire [15:0] _1062;
    wire [16:0] _1063;
    wire [16:0] _1064;
    reg [16:0] _1067;
    wire _1068;
    wire _1069;
    wire [15:0] _1058;
    wire _1060;
    wire [16:0] _1051;
    wire [15:0] _1009;
    wire [16:0] _1010;
    wire [16:0] _1052;
    reg [16:0] _1055;
    wire gnd;
    wire [16:0] _1007;
    wire _1056;
    wire _1057;
    wire _1061;
    wire _1070;
    wire [15:0] _5904;
    wire [15:0] _5898;
    wire _5894;
    wire _5895;
    wire _5896;
    wire [15:0] _5899;
    wire _5891;
    wire _5892;
    wire [15:0] _5905;
    wire [15:0] _5907;
    wire [15:0] _413;
    reg [15:0] _520;
    wire _1312;
    wire [2:0] _1314;
    wire _1309;
    wire [2:0] _1311;
    wire _1315;
    wire [2:0] _1316;
    wire _1304;
    wire [2:0] _1306;
    wire _1301;
    wire [2:0] _1303;
    wire _1307;
    wire [2:0] _1308;
    wire _1317;
    wire [2:0] _1318;
    wire _1294;
    wire [2:0] _1296;
    wire _1291;
    wire [2:0] _1293;
    wire _1297;
    wire [2:0] _1298;
    wire _1286;
    wire [2:0] _1288;
    wire [111:0] _1281;
    wire [7:0] _1282;
    wire _1283;
    wire [2:0] _1285;
    wire _1289;
    wire [2:0] _1290;
    wire _1299;
    wire [2:0] _1300;
    wire _1319;
    wire [2:0] _1320;
    reg [2:0] f_adjage3;
    wire _1185;
    wire [2:0] _1187;
    wire _1182;
    wire [2:0] _1184;
    wire _1188;
    wire [2:0] _1189;
    wire _1177;
    wire [2:0] _1179;
    wire _1174;
    wire [2:0] _1176;
    wire _1180;
    wire [2:0] _1181;
    wire _1190;
    wire [2:0] _1191;
    wire _1167;
    wire [2:0] _1169;
    wire _1164;
    wire [2:0] _1166;
    wire _1170;
    wire [2:0] _1171;
    wire _1159;
    wire [2:0] _1161;
    wire [111:0] _1151;
    wire [7:0] _1155;
    wire _1156;
    wire [2:0] _1158;
    wire _1162;
    wire [2:0] _1163;
    wire _1172;
    wire [2:0] _1173;
    wire _1192;
    wire [2:0] _1193;
    reg [2:0] f_adjage2;
    wire _1042;
    wire [2:0] _1044;
    wire _1039;
    wire [2:0] _1041;
    wire _1045;
    wire [2:0] _1046;
    wire _1034;
    wire [2:0] _1036;
    wire _1031;
    wire [2:0] _1033;
    wire _1037;
    wire [2:0] _1038;
    wire _1047;
    wire [2:0] _1048;
    wire _1024;
    wire [2:0] _1026;
    wire _1021;
    wire [2:0] _1023;
    wire _1027;
    wire [2:0] _1028;
    wire _1016;
    wire [2:0] _1018;
    wire [111:0] _1008;
    wire [7:0] _1012;
    wire _1013;
    wire [2:0] _1015;
    wire _1019;
    wire [2:0] _1020;
    wire _1029;
    wire [2:0] _1030;
    wire _1049;
    wire [2:0] _1050;
    reg [2:0] f_adjage1;
    wire [2:0] _779;
    wire [2:0] _776;
    wire _5909;
    wire [2:0] _5911;
    wire _5908;
    wire [2:0] _5912;
    wire [2:0] _414;
    reg [2:0] f_tage0;
    wire _771;
    wire _772;
    wire _766;
    wire _773;
    wire _774;
    wire [2:0] _777;
    wire _763;
    wire _764;
    wire _762;
    wire _765;
    wire [2:0] _780;
    wire _759;
    wire _760;
    wire [2:0] _781;
    wire _757;
    wire [2:0] _782;
    wire [2:0] _753;
    wire [2:0] _750;
    wire _5914;
    wire [2:0] _5916;
    wire _5913;
    wire [2:0] _5917;
    wire [2:0] _415;
    reg [2:0] f_tage1;
    wire _745;
    wire _746;
    wire _740;
    wire _747;
    wire _748;
    wire [2:0] _751;
    wire _737;
    wire _738;
    wire _736;
    wire _739;
    wire [2:0] _754;
    wire _733;
    wire _734;
    wire [2:0] _755;
    wire _731;
    wire [2:0] _756;
    wire _783;
    wire [2:0] _784;
    wire [2:0] _725;
    wire [2:0] _722;
    wire _5919;
    wire [2:0] _5921;
    wire _5918;
    wire [2:0] _5922;
    wire [2:0] _416;
    reg [2:0] f_tage2;
    wire _717;
    wire _718;
    wire _712;
    wire _719;
    wire _720;
    wire [2:0] _723;
    wire _709;
    wire _710;
    wire _708;
    wire _711;
    wire [2:0] _726;
    wire _705;
    wire _706;
    wire [2:0] _727;
    wire _703;
    wire [2:0] _728;
    wire [2:0] _699;
    wire [2:0] _696;
    wire _5924;
    wire [2:0] _5926;
    wire _5923;
    wire [2:0] _5927;
    wire [2:0] _417;
    reg [2:0] f_tage3;
    wire _691;
    wire _692;
    wire _686;
    wire _693;
    wire _694;
    wire [2:0] _697;
    wire _683;
    wire _684;
    wire _682;
    wire _685;
    wire [2:0] _700;
    wire _679;
    wire _680;
    wire [2:0] _701;
    wire _677;
    wire [2:0] _702;
    wire _729;
    wire [2:0] _730;
    wire _785;
    wire [2:0] _786;
    wire [2:0] _669;
    wire [2:0] _666;
    wire _5929;
    wire [2:0] _5931;
    wire _5928;
    wire [2:0] _5932;
    wire [2:0] _418;
    reg [2:0] f_tage4;
    wire _661;
    wire _662;
    wire _656;
    wire _663;
    wire _664;
    wire [2:0] _667;
    wire _653;
    wire _654;
    wire _652;
    wire _655;
    wire [2:0] _670;
    wire _649;
    wire _650;
    wire [2:0] _671;
    wire _647;
    wire [2:0] _672;
    wire [2:0] _643;
    wire [2:0] _640;
    wire _5934;
    wire [2:0] _5936;
    wire _5933;
    wire [2:0] _5937;
    wire [2:0] _419;
    reg [2:0] f_tage5;
    wire _635;
    wire _636;
    wire _630;
    wire _637;
    wire _638;
    wire [2:0] _641;
    wire _627;
    wire _628;
    wire _626;
    wire _629;
    wire [2:0] _644;
    wire _623;
    wire _624;
    wire [2:0] _645;
    wire _621;
    wire [2:0] _646;
    wire _673;
    wire [2:0] _674;
    wire [2:0] _615;
    wire [2:0] _612;
    wire _5939;
    wire [2:0] _5941;
    wire _5938;
    wire [2:0] _5942;
    wire [2:0] _420;
    reg [2:0] f_tage6;
    wire _607;
    wire _608;
    wire _602;
    wire _609;
    wire _610;
    wire [2:0] _613;
    wire _599;
    wire _600;
    wire _598;
    wire _601;
    wire [2:0] _616;
    wire _595;
    wire _596;
    wire [2:0] _617;
    wire _593;
    wire [2:0] _618;
    wire [2:0] _589;
    wire [2:0] _586;
    wire _5944;
    wire [2:0] _5946;
    wire _5943;
    wire [2:0] _5947;
    wire [2:0] _421;
    reg [2:0] f_tage7;
    wire _567;
    wire _568;
    wire _562;
    wire _569;
    wire _584;
    wire [2:0] _587;
    wire _559;
    wire _560;
    wire _558;
    wire _561;
    wire [2:0] _590;
    wire _555;
    wire _556;
    wire [2:0] _591;
    wire _5950;
    wire [127:0] _5951;
    wire _5948;
    wire [127:0] _5952;
    wire [127:0] _422;
    reg [127:0] _472;
    wire _544;
    wire _545;
    wire [127:0] _546;
    wire _5955;
    wire [127:0] _5956;
    wire _5953;
    wire [127:0] _5957;
    wire [127:0] _423;
    reg [127:0] _469;
    wire _540;
    wire _541;
    wire [127:0] _542;
    wire _5960;
    wire [127:0] _5961;
    wire _5958;
    wire [127:0] _5962;
    wire [127:0] _424;
    reg [127:0] _466;
    wire _536;
    wire _537;
    wire [127:0] _538;
    wire [127:0] _426;
    wire _532;
    wire _533;
    wire [127:0] _534;
    wire [511:0] _547;
    wire [111:0] _548;
    wire [7:0] _552;
    wire _553;
    wire [2:0] _592;
    wire _619;
    wire [2:0] _620;
    wire _675;
    wire [2:0] _676;
    wire _787;
    wire [2:0] _788;
    reg [2:0] f_adjage0;
    reg [2:0] _5901;
    wire [2:0] _5903;
    wire [15:0] _5977;
    wire [15:0] _5974;
    wire _5970;
    wire _5971;
    wire [8:0] _581;
    wire _582;
    wire [5:0] _579;
    wire [5:0] _578;
    wire _580;
    wire [8:0] _5963;
    wire [8:0] _5964;
    wire [8:0] _5966;
    wire [8:0] _427;
    reg [8:0] _574;
    wire [2:0] _575;
    wire _577;
    wire [1:0] _571;
    reg f_tick;
    wire _5972;
    wire [15:0] _5975;
    wire _5967;
    wire _5968;
    wire [15:0] _5978;
    wire [15:0] _5980;
    wire [15:0] _428;
    reg [15:0] _517;
    wire [1:0] _1003;
    reg [15:0] _1004;
    wire _1006;
    wire _1074;
    wire [1:0] _500;
    wire [3:0] _501;
    wire [7:0] _502;
    wire [111:0] _971;
    wire [7:0] f_chgmask3;
    wire [111:0] _965;
    wire [7:0] f_chgmask2;
    wire [7:0] f_chgmask0;
    reg [7:0] _5986;
    wire [7:0] _5987;
    wire [7:0] _5988;
    wire [7:0] f_watch;
    wire [7:0] _5983;
    wire [7:0] _5984;
    wire [7:0] _5989;
    wire _430;
    wire _5981;
    wire [7:0] _5990;
    reg [7:0] _5993;
    wire [7:0] f_kept;
    wire [7:0] _503;
    reg [7:0] _497;
    wire [7:0] f_chg_now;
    wire _5995;
    wire [7:0] _5997;
    wire _5994;
    wire [7:0] _5998;
    wire [7:0] _6000;
    wire [7:0] _432;
    reg [7:0] f_changed;
    wire [7:0] _499;
    wire [7:0] f_changed_all;
    wire [7:0] _997;
    wire _999;
    wire _1000;
    wire [7:0] f_chgmask1;
    wire _996;
    wire _1001;
    wire [7:0] _990;
    wire [7:0] _988;
    wire vdd;
    wire _434;
    wire _436;
    wire [7:0] _438;
    reg [7:0] _478;
    reg [7:0] _481;
    wire [7:0] _989;
    wire [7:0] _991;
    wire _993;
    wire [111:0] _959;
    wire f_valid1;
    wire _994;
    wire _1002;
    wire _1075;
    wire _1085;
    wire _1124;
    wire _1125;
    wire _1129;
    wire f_fire1;
    wire [1:0] _1278;
    wire [1:0] f_winner;
    reg [2:0] _5888;
    wire [2:0] f_a_rst;
    wire _6001;
    wire _2588;
    wire f_in_fetch;
    wire f_entry_now;
    wire f_act_en;
    wire _6002;
    wire [15:0] _6012;
    wire [15:0] _6014;
    wire [15:0] _439;
    reg [15:0] f_clk0;
    wire [1:0] _2858;
    reg [15:0] _2859;
    wire [15:0] _2857;
    wire _2860;
    wire [63:0] _570;
    wire _2855;
    wire _2853;
    wire _2854;
    wire _2856;
    wire _2861;
    wire _2866;
    wire _2874;
    wire f_viol_now;
    wire [2:0] _6020;
    wire [2:0] _6023;
    wire _6016;
    wire [2:0] _6024;
    wire _6015;
    wire [2:0] _6027;
    wire [2:0] _6029;
    wire [2:0] _440;
    reg [2:0] f_beat;
    wire _6032;
    wire [127:0] _6033;
    wire _6030;
    wire [127:0] _6034;
    wire [127:0] _441;
    reg [127:0] _463;
    wire [511:0] _473;
    wire [111:0] _474;
    wire f_valid0;
    wire _488;
    wire _510;
    wire _813;
    wire _897;
    wire _944;
    wire f_in_eval;
    wire _945;
    wire _954;
    wire f_fire0;
    wire _1364;
    wire _1365;
    wire _1465;
    wire [1:0] _6053;
    wire _6038;
    wire [1:0] _6040;
    wire _6036;
    wire [1:0] _6054;
    wire _6035;
    wire [1:0] _6057;
    wire _443;
    wire [1:0] _6059;
    wire [1:0] _6061;
    wire [1:0] _444;
    reg [1:0] _458;
    wire _1523;
    wire _446;
    wire _3843;
    wire _3845;
    wire _6063;
    wire _6073;
    wire _447;
    reg f_sweeping;
    wire _6086;
    wire _448;
    reg f_image_valid;
    wire _450;
    wire _2803;
    wire _2804;
    wire [7:0] _6119;
    wire [7:0] _451;
    reg [7:0] f_pout;
    wire _3768;
    wire [23:0] _453;
    wire [2:0] _3764;
    reg _3775;
    wire [7:0] _3839;
    wire [7:0] _6121;
    assign _1516 = _93[11:0];
    assign _1513 = _1506 < _1503;
    assign _1514 = _1488 & _1513;
    assign _1515 = _1514 ? _1503 : _1506;
    assign _1517 = _1515 < _1516;
    assign _1518 = _1517 ? _1516 : _1515;
    assign _1519 = _1499 ? _1515 : _1518;
    assign _1505 = 12'b000000000000;
    assign _1357 = 12'b111111111111;
    assign _1354 = _1352[11:0];
    assign _1351 = 13'b0000000000000;
    assign _1348 = 10'b0000000000;
    assign _1349 = { _1348,
                     _1345 };
    assign _1350 = _1341 - _1349;
    assign _1344 = 3'b000;
    always @* begin
        case (f_winner)
        0:
            _1324 <= f_adjage0;
        1:
            _1324 <= f_adjage1;
        2:
            _1324 <= f_adjage2;
        default:
            _1324 <= f_adjage3;
        endcase
    end
    assign _1 = _1324;
    always @(posedge _436) begin
        if (_434)
            _1345 <= _1344;
        else
            _1345 <= _1;
    end
    assign _1346 = { _1348,
                     _1345 };
    assign _1331 = 13'b1111111111111;
    assign _1330 = _1328[12:0];
    assign _1325 = 16'b0001111111111111;
    assign _1329 = _1325 < _1328;
    assign _1332 = _1329 ? _1331 : _1330;
    assign _2 = _1332;
    always @(posedge _436) begin
        if (_434)
            _1341 <= _1351;
        else
            _1341 <= _2;
    end
    assign _1347 = _1341 < _1346;
    assign _1352 = _1347 ? _1351 : _1350;
    assign _1338 = 13'b0111111111111;
    assign _1353 = _1338 < _1352;
    assign _1356 = _1353 ? _1357 : _1354;
    assign _1336 = 1'b0;
    assign _1333 = 16'b1111111111111111;
    assign _1334 = _1328 == _1333;
    assign _3 = _1334;
    always @(posedge _436) begin
        if (_434)
            _1337 <= _1336;
        else
            _1337 <= _3;
    end
    assign _1358 = _1337 ? _1357 : _1356;
    assign _4 = _1358;
    always @(posedge _436) begin
        if (_434)
            _1506 <= _1505;
        else
            _1506 <= _4;
    end
    assign _1361 = _1328[11:0];
    always @* begin
        case (f_winner)
        0:
            _1327 <= _511;
        1:
            _1327 <= _1003;
        2:
            _1327 <= _1146;
        default:
            _1327 <= _1326;
        endcase
    end
    always @* begin
        case (_1327)
        0:
            _1328 <= f_clk0;
        1:
            _1328 <= _517;
        2:
            _1328 <= _520;
        default:
            _1328 <= _520;
        endcase
    end
    assign _1359 = 16'b0000111111111111;
    assign _1360 = _1359 < _1328;
    assign _1363 = _1360 ? _1357 : _1361;
    assign _5 = _1363;
    always @(posedge _436) begin
        if (_434)
            _1503 <= _1505;
        else
            _1503 <= _5;
    end
    assign _1507 = _1503 < _1506;
    assign _1508 = _1488 & _1507;
    assign _1509 = _1508 ? _1503 : _1506;
    assign _1500 = _93[23:12];
    assign _1510 = _1500 < _1509;
    assign _1511 = _1510 ? _1500 : _1509;
    assign _1498 = 8'b00000000;
    assign _1499 = _1483 == _1498;
    assign _1512 = _1499 ? _1509 : _1511;
    assign _1496 = 8'b11111111;
    assign _1495 = _1493[7:0];
    assign _1490 = 2'b10;
    assign _1489 = 2'b01;
    assign _1478 = _1474 == _1477;
    assign _1470 = _1466 & _1469;
    assign _1479 = _1470 & _1478;
    assign _6 = _1479;
    always @(posedge _436) begin
        if (_434)
            _1488 <= _1336;
        else
            _1488 <= _6;
    end
    assign _1491 = _1488 ? _1490 : _1489;
    assign _1485 = 7'b0000000;
    assign _1492 = { _1485,
                     _1491 };
    assign _1483 = _93[31:24];
    assign _1484 = { gnd,
                     _1483 };
    assign _1493 = _1484 + _1492;
    assign _1494 = _1493[8:8];
    assign _1497 = _1494 ? _1496 : _1495;
    assign _1520 = { _1497,
                     _1512,
                     _1519 };
    assign _8 = host_cov_wdata;
    assign _1521 = _1482 ? _1520 : _8;
    assign _1534 = _1482 | f_host_cov_we;
    assign _1532 = ~ f_sweeping;
    assign _1527 = ~ _1469;
    assign _1525 = ~ _1482;
    assign _1524 = _62 & _1523;
    assign _1526 = _1524 & _1525;
    assign _1528 = _1526 & _1527;
    assign f_host_cov_we = _1528 & _1532;
    assign _1536 = ~ f_host_cov_we;
    assign _1535 = ~ _1482;
    assign _1537 = _1535 & _1536;
    assign _12 = _1477;
    always @(posedge _436) begin
        if (_434)
            _1541 <= _1498;
        else
            _1541 <= _12;
    end
    assign _14 = host_cov_addr;
    assign _1538 = _1469 ? _1477 : _14;
    assign _1542 = _1482 ? _1541 : _1538;
    assign _17 = host_rec_wdata;
    assign _2269 = _426[7:0];
    assign _2267 = 4'b0000;
    assign _2266 = _2189[3:0];
    assign _2268 = _2266 == _2267;
    assign _2270 = _2268 ? _2194 : _2269;
    assign _2264 = _426[15:8];
    assign _2262 = 4'b0001;
    assign _2261 = _2189[3:0];
    assign _2263 = _2261 == _2262;
    assign _2265 = _2263 ? _2194 : _2264;
    assign _2259 = _426[23:16];
    assign _2257 = 4'b0010;
    assign _2256 = _2189[3:0];
    assign _2258 = _2256 == _2257;
    assign _2260 = _2258 ? _2194 : _2259;
    assign _2254 = _426[31:24];
    assign _2252 = 4'b0011;
    assign _2251 = _2189[3:0];
    assign _2253 = _2251 == _2252;
    assign _2255 = _2253 ? _2194 : _2254;
    assign _2249 = _426[39:32];
    assign _2247 = 4'b0100;
    assign _2246 = _2189[3:0];
    assign _2248 = _2246 == _2247;
    assign _2250 = _2248 ? _2194 : _2249;
    assign _2244 = _426[47:40];
    assign _2242 = 4'b0101;
    assign _2241 = _2189[3:0];
    assign _2243 = _2241 == _2242;
    assign _2245 = _2243 ? _2194 : _2244;
    assign _2239 = _426[55:48];
    assign _2237 = 4'b0110;
    assign _2236 = _2189[3:0];
    assign _2238 = _2236 == _2237;
    assign _2240 = _2238 ? _2194 : _2239;
    assign _2234 = _426[63:56];
    assign _2232 = 4'b0111;
    assign _2231 = _2189[3:0];
    assign _2233 = _2231 == _2232;
    assign _2235 = _2233 ? _2194 : _2234;
    assign _2229 = _426[71:64];
    assign _2227 = 4'b1000;
    assign _2226 = _2189[3:0];
    assign _2228 = _2226 == _2227;
    assign _2230 = _2228 ? _2194 : _2229;
    assign _2224 = _426[79:72];
    assign _2222 = 4'b1001;
    assign _2221 = _2189[3:0];
    assign _2223 = _2221 == _2222;
    assign _2225 = _2223 ? _2194 : _2224;
    assign _2219 = _426[87:80];
    assign _2217 = 4'b1010;
    assign _2216 = _2189[3:0];
    assign _2218 = _2216 == _2217;
    assign _2220 = _2218 ? _2194 : _2219;
    assign _2214 = _426[95:88];
    assign _2212 = 4'b1011;
    assign _2211 = _2189[3:0];
    assign _2213 = _2211 == _2212;
    assign _2215 = _2213 ? _2194 : _2214;
    assign _2209 = _426[103:96];
    assign _2207 = 4'b1100;
    assign _2206 = _2189[3:0];
    assign _2208 = _2206 == _2207;
    assign _2210 = _2208 ? _2194 : _2209;
    assign _2204 = _426[111:104];
    assign _2202 = 4'b1101;
    assign _2201 = _2189[3:0];
    assign _2203 = _2201 == _2202;
    assign _2205 = _2203 ? _2194 : _2204;
    assign _2199 = _426[119:112];
    assign _2197 = 4'b1110;
    assign _2196 = _2189[3:0];
    assign _2198 = _2196 == _2197;
    assign _2200 = _2198 ? _2194 : _2199;
    assign _19 = host_pkt_wdata;
    assign _1560 = _1556 ? _19 : _1559;
    assign _20 = _1560;
    always @(posedge _436) begin
        if (_434)
            _1559 <= _1498;
        else
            _1559 <= _20;
    end
    assign f_pkt_pd1 = g_byte;
    assign _1879 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _22 = _1879;
    always @(posedge _436) begin
        if (_434)
            f_pkt_wd1 <= _1498;
        else
            f_pkt_wd1 <= _22;
    end
    assign f_pkt_pd0 = g_byte_0;
    assign _2179 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _24 = _2179;
    always @(posedge _436) begin
        if (_434)
            f_pkt_wd0 <= _1498;
        else
            f_pkt_wd0 <= _24;
    end
    always @* begin
        case (_1856)
        0:
            _2194 <= f_pkt_wd0;
        1:
            _2194 <= f_pkt_wd1;
        2:
            _2194 <= _1559;
        default:
            _2194 <= _1559;
        endcase
    end
    assign _2193 = _426[127:120];
    assign _2191 = 4'b1111;
    assign _2190 = _2189[3:0];
    assign _2192 = _2190 == _2191;
    assign _2195 = _2192 ? _2194 : _2193;
    assign _2271 = { _2195,
                     _2200,
                     _2205,
                     _2210,
                     _2215,
                     _2220,
                     _2225,
                     _2230,
                     _2235,
                     _2240,
                     _2245,
                     _2250,
                     _2255,
                     _2260,
                     _2265,
                     _2270 };
    assign _2272 = f_store_we ? _17 : _2271;
    assign _2273 = f_store_we | f_rmw_go;
    assign _2327 = f_pkt_g0 | f_pkt_g1;
    assign _2338 = _2327 | f_pkt_gh;
    assign _2274 = f_fetch_rd | f_sweeping;
    assign _2339 = _2274 | _2338;
    assign _2354 = f_beat[1:0];
    assign _2355 = { _1473,
                     _2354 };
    assign _2352 = f_sw_cnt[11:4];
    assign _29 = host_rec_waddr;
    assign _2347 = _2346[11:4];
    assign _2348 = f_store_we ? _29 : _2347;
    assign _2353 = f_sweeping ? _2352 : _2348;
    assign _2356 = f_fetch_rd ? _2355 : _2353;
    assign _2360 = { _1864,
                     _2164 };
    assign _2387 = _2363 ? _2386 : _2366;
    assign _35 = _2387;
    always @(posedge _436) begin
        if (_434)
            _2366 <= _1498;
        else
            _2366 <= _35;
    end
    assign _2442 = 3'b001;
    assign _2443 = _2441 ? _2442 : _2414;
    assign _2412 = 3'b100;
    assign _2411 = 3'b010;
    assign _2413 = f_lane0_out ? _2412 : _2411;
    assign _2414 = _2407 ? _2413 : _2410;
    assign _2444 = _2063 ? _2443 : _2414;
    assign _2446 = _2392 ? _1344 : _2444;
    assign _2448 = _2390 ? _1344 : _2446;
    assign _38 = _2448;
    always @(posedge _436) begin
        if (_434)
            _2410 <= _1344;
        else
            _2410 <= _38;
    end
    assign _2511 = { _863,
                     _866,
                     _869,
                     _872,
                     gnd,
                     _2410 };
    assign _2504 = _2502 ? _2442 : _2475;
    assign _2474 = f_lane1_out ? _2412 : _2411;
    assign _2475 = _2468 ? _2474 : _2471;
    assign _2505 = _1747 ? _2504 : _2475;
    assign _2507 = _2453 ? _1344 : _2505;
    assign _2509 = _2451 ? _1344 : _2507;
    assign _39 = _2509;
    always @(posedge _436) begin
        if (_434)
            _2471 <= _1344;
        else
            _2471 <= _39;
    end
    assign _2510 = { _877,
                     _880,
                     _887,
                     _894,
                     gnd,
                     _2471 };
    assign _2512 = { _2510,
                     _2511 };
    assign _2540 = 8'b00000001;
    assign _2541 = _2535 + _2540;
    assign _2537 = _2535 == _1496;
    assign _2538 = ~ _2537;
    assign _2529 = ~ g_rx_push_0;
    assign _2526 = _2140 == _1344;
    assign _2527 = ~ _2526;
    assign _2523 = _1884 | _863;
    assign _2520 = ~ _2107;
    assign _2521 = _2390 & _2520;
    assign _2522 = _2521 & _405;
    assign _2524 = _2522 & _2523;
    assign _2528 = _2524 & _2527;
    assign _2530 = _2528 & _2529;
    assign _2519 = _2515 & _2518;
    assign _2531 = _2519 | _2530;
    assign _2532 = _2531 | _76;
    assign _2539 = _2532 & _2538;
    assign _2542 = _2539 ? _2541 : _2535;
    assign _2544 = _46 ? _1498 : _2542;
    assign _41 = _2544;
    always @(posedge _436) begin
        if (_434)
            _2535 <= _1498;
        else
            _2535 <= _41;
    end
    assign _2580 = _2574 + _2540;
    assign _2576 = _2574 == _1496;
    assign _2577 = ~ _2576;
    assign _2568 = ~ g_rx_push;
    assign _2565 = _1824 == _1344;
    assign _2566 = ~ _2565;
    assign _2562 = _1565 | _877;
    assign _2559 = ~ _1791;
    assign _2560 = _2451 & _2559;
    assign _2561 = _2560 & _351;
    assign _2563 = _2561 & _2562;
    assign _2567 = _2563 & _2566;
    assign _2569 = _2567 & _2568;
    assign _2518 = _409 ? _2517 : _840;
    assign _2557 = _2554 & _2518;
    assign _2558 = _2556 | _2557;
    assign _2570 = _2558 | _2569;
    assign _2571 = _2570 | _75;
    assign _2578 = _2571 & _2577;
    assign _2581 = _2578 ? _2580 : _2574;
    assign _2583 = _46 ? _1498 : _2581;
    assign _42 = _2583;
    always @(posedge _436) begin
        if (_434)
            _2574 <= _1498;
        else
            _2574 <= _42;
    end
    assign _2640 = _2634 + _2540;
    assign _2636 = _2634 == _1496;
    assign _2637 = ~ _2636;
    assign _2630 = _2627 & _840;
    assign _2631 = _2629 | _2630;
    assign _2638 = _2631 & _2637;
    assign _2641 = _2638 ? _2640 : _2634;
    assign _2643 = _46 ? _1498 : _2641;
    assign _43 = _2643;
    always @(posedge _436) begin
        if (_434)
            _2634 <= _1498;
        else
            _2634 <= _43;
    end
    assign _2655 = _2649 + _2540;
    assign _2651 = _2649 == _1496;
    assign _2652 = ~ _2651;
    assign _2653 = _2646 & _2652;
    assign _2656 = _2653 ? _2655 : _2649;
    assign _2658 = _46 ? _1498 : _2656;
    assign _44 = _2658;
    always @(posedge _436) begin
        if (_434)
            _2649 <= _1498;
        else
            _2649 <= _44;
    end
    assign _2671 = _2665 + _2540;
    assign _2667 = _2665 == _1496;
    assign _2668 = ~ _2667;
    assign _2669 = _2662 & _2668;
    assign _2672 = _2669 ? _2671 : _2665;
    assign _46 = host_drop_clear;
    assign _2674 = _46 ? _1498 : _2672;
    assign _47 = _2674;
    always @(posedge _436) begin
        if (_434)
            _2665 <= _1498;
        else
            _2665 <= _47;
    end
    assign _2675 = { _2665,
                     _2649,
                     _2634,
                     _2574,
                     _2535 };
    assign _2726 = 1'b1;
    assign _2688 = f_act_en & _2687;
    assign _2722 = _2688 & _2721;
    assign _2727 = _2722 ? _2726 : _2725;
    assign _2729 = _64 ? _1336 : _2727;
    assign _49 = _2729;
    always @(posedge _436) begin
        if (_434)
            _2725 <= _1336;
        else
            _2725 <= _49;
    end
    assign _2733 = { _2310,
                     _2284 };
    assign _2794 = _2790 ? _2782 : _2793;
    assign _2796 = _64 ? _1344 : _2794;
    assign _54 = _2796;
    always @(posedge _436) begin
        if (_434)
            _2793 <= _1344;
        else
            _2793 <= _54;
    end
    assign _2789 = ~ _2788;
    assign _2779 = _2736 ? _2442 : _2411;
    assign _2775 = 3'b011;
    assign _2776 = _2749 ? _2775 : _2412;
    assign _2780 = _2744 ? _2779 : _2776;
    assign _2771 = 3'b101;
    assign _2770 = 3'b110;
    assign _2772 = _2763 ? _2771 : _2770;
    assign _2769 = 3'b111;
    assign _2773 = _2765 ? _2772 : _2769;
    assign _2781 = _2759 ? _2780 : _2773;
    assign _2764 = _199 & _409;
    assign _2760 = _334 | _62;
    assign _2761 = _2760 | _60;
    assign _2762 = _2761 | _285;
    assign _2763 = f_sweeping & _2762;
    assign _2765 = _2763 | _2764;
    assign _2766 = _2765 | _1552;
    assign _2755 = f_image_valid & _2754;
    assign _2756 = ~ _2755;
    assign _2757 = _450 & _2756;
    assign _2747 = _57[1:1];
    assign _2748 = _2747 & _2310;
    assign _57 = host_lane_we;
    assign _2745 = _57[0:0];
    assign _2746 = _2745 & _2284;
    assign _2749 = _2746 | _2748;
    assign _2758 = _2749 | _2757;
    assign _58 = _1469;
    always @(posedge _436) begin
        if (_434)
            _1482 <= _1336;
        else
            _1482 <= _58;
    end
    assign _2741 = _1469 | _1482;
    assign _2740 = _62 & _1523;
    assign _2742 = _2740 & _2741;
    assign _2738 = ~ _1523;
    assign _60 = host_cov_re;
    assign _62 = host_cov_we;
    assign _2737 = _62 | _60;
    assign _2739 = _2737 & _2738;
    assign _2743 = _2739 | _2742;
    assign _2735 = ~ _1523;
    assign _2734 = _334 | _331;
    assign _2736 = _2734 & _2735;
    assign _2744 = _2736 | _2743;
    assign _2759 = _2744 | _2758;
    assign _2767 = _2759 | _2766;
    assign _2782 = _2767 ? _2781 : _1344;
    assign _2784 = _2782 == _1344;
    assign _2785 = ~ _2784;
    assign _2790 = _2785 & _2789;
    assign _2798 = _2790 ? _2726 : _2788;
    assign _64 = host_err_clear;
    assign _2800 = _64 ? _1336 : _2798;
    assign _65 = _2800;
    always @(posedge _436) begin
        if (_434)
            _2788 <= _1336;
        else
            _2788 <= _65;
    end
    assign _67 = _1474;
    always @(posedge _436) begin
        if (_434)
            _1477 <= _1498;
        else
            _1477 <= _67;
    end
    assign _1474 = { _1473,
                     f_winner };
    assign _2660 = _1474 == _1477;
    assign _2661 = ~ _2660;
    assign _2801 = ~ _1469;
    assign _2802 = _1466 & _2801;
    assign _68 = _2802;
    always @(posedge _436) begin
        if (_434)
            _1469 <= _1336;
        else
            _1469 <= _68;
    end
    assign _70 = host_cover_en;
    assign _1466 = _1465 & _70;
    assign _2659 = _1466 & _1469;
    assign _2662 = _2659 & _2661;
    assign _2809 = _2662 ? _2726 : _2807;
    assign _2811 = _2804 ? _1336 : _2809;
    assign _71 = _2811;
    always @(posedge _436) begin
        if (_434)
            _2807 <= _1336;
        else
            _2807 <= _71;
    end
    assign _2646 = _232 & _2645;
    assign _2816 = _2646 ? _2726 : _2814;
    assign _2818 = _2804 ? _1336 : _2816;
    assign _73 = _2818;
    always @(posedge _436) begin
        if (_434)
            _2814 <= _1336;
        else
            _2814 <= _73;
    end
    assign _2819 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _2819;
    assign _75 = f_pkt_drop1;
    assign _2821 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _2821;
    assign _76 = f_pkt_drop0;
    assign _2828 = _76 | _75;
    assign _2826 = _410 & _2517;
    assign _2628 = ~ _2627;
    assign _2621 = f_eng_wait & f_eng_push;
    assign _2629 = _2621 & _2628;
    assign _2555 = ~ _2554;
    assign _2551 = _2547 & _2550;
    assign _2556 = _2551 & _2555;
    assign _2823 = _2556 | _2629;
    assign _77 = _2823;
    assign _2824 = f_rx_push & _840;
    assign _2825 = _2824 | _77;
    assign _2827 = _2825 | _2826;
    assign _2829 = _2827 | _2828;
    assign _2834 = _2829 ? _2726 : _2832;
    assign _2836 = _2804 ? _1336 : _2834;
    assign _78 = _2836;
    always @(posedge _436) begin
        if (_434)
            _2832 <= _1336;
        else
            _2832 <= _78;
    end
    assign _2840 = _570[61:61];
    assign _2841 = f_entry_now & _2840;
    assign _2846 = _2841 ? _2726 : _2844;
    assign _82 = host_irq_ack;
    assign _2848 = _82 ? _1336 : _2846;
    assign _2850 = _2804 ? _1336 : _2848;
    assign _83 = _2850;
    always @(posedge _436) begin
        if (_434)
            _2844 <= _1336;
        else
            _2844 <= _83;
    end
    assign _2879 = f_policy == _2878;
    assign _2881 = _2879 ? _2726 : _2839;
    assign _2877 = f_policy == _3680;
    assign _2883 = _2877 ? _2726 : _2881;
    assign _2884 = f_viol_now ? _2883 : _2839;
    assign _2885 = _1465 ? _2839 : _2884;
    assign _2852 = _458 == _1490;
    assign _2886 = _2852 ? _2885 : _2839;
    assign _2888 = _2804 ? _1336 : _2886;
    assign _84 = _2888;
    always @(posedge _436) begin
        if (_434)
            _2839 <= _1336;
        else
            _2839 <= _84;
    end
    assign _2903 = ~ _2902;
    assign _86 = host_tx_wm;
    assign _2896 = { gnd,
                     _86 };
    assign _2897 = _2896 < _411;
    assign _2898 = ~ _2897;
    assign _88 = host_tx_wm_en;
    assign _2899 = _88 & _2898;
    assign _2891 = 5'b00001;
    assign _2889 = 5'b00000;
    assign _90 = host_rx_wm;
    assign _2890 = _90 == _2889;
    assign _2892 = _2890 ? _2891 : _90;
    assign _2893 = { gnd,
                     _2892 };
    assign _2894 = f_rx_rc < _2893;
    assign _2895 = ~ _2894;
    assign _2900 = _2895 | _2899;
    assign _2904 = _2900 | _2903;
    assign _2905 = _2904 | _2839;
    assign _2906 = _2905 | _2844;
    assign _93 = ram_cov_rdata;
    assign _2909 = 32'b00000000000000000000000000000000;
    assign _2907 = ~ f_sweeping;
    assign _2908 = _1523 & _2907;
    assign _2910 = _2908 ? _93 : _2909;
    assign _3457 = _2915 == _2769;
    assign _3458 = _2912 & _3457;
    assign _3455 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _436) begin
        if (_434)
            _3459 <= _3455;
        else
            if (_3458)
                _3459 <= _114;
    end
    assign _3451 = _2915 == _2770;
    assign _3452 = _2912 & _3451;
    always @(posedge _436) begin
        if (_434)
            _3453 <= _3455;
        else
            if (_3452)
                _3453 <= _114;
    end
    assign _3445 = _2915 == _2771;
    assign _3446 = _2912 & _3445;
    always @(posedge _436) begin
        if (_434)
            _3447 <= _3455;
        else
            if (_3446)
                _3447 <= _114;
    end
    assign _3439 = _2915 == _2412;
    assign _3440 = _2912 & _3439;
    always @(posedge _436) begin
        if (_434)
            _3441 <= _3455;
        else
            if (_3440)
                _3441 <= _114;
    end
    assign _3433 = _2915 == _2775;
    assign _3434 = _2912 & _3433;
    always @(posedge _436) begin
        if (_434)
            _3435 <= _3455;
        else
            if (_3434)
                _3435 <= _114;
    end
    assign _3427 = _2915 == _2411;
    assign _3428 = _2912 & _3427;
    always @(posedge _436) begin
        if (_434)
            _3429 <= _3455;
        else
            if (_3428)
                _3429 <= _114;
    end
    assign _3421 = _2915 == _2442;
    assign _3422 = _2912 & _3421;
    always @(posedge _436) begin
        if (_434)
            _3423 <= _3455;
        else
            if (_3422)
                _3423 <= _114;
    end
    assign _2917 = _2915 + _2442;
    assign _2918 = _2912 ? _2917 : _2915;
    assign _96 = _2918;
    always @(posedge _436) begin
        if (_434)
            _2915 <= _1344;
        else
            _2915 <= _96;
    end
    assign _3415 = _2915 == _1344;
    assign _3416 = _2912 & _3415;
    assign _3385 = _3276 - _3381;
    assign _2926 = 29'b11111111111111111111111111111;
    assign _2925 = 29'b00000000000000000000000000000;
    assign _2928 = 29'b00000000000000000000000000001;
    assign _2929 = ts_hi_m1 + _2928;
    assign _2922 = ts_reg[2:0];
    assign _2924 = _2922 == _2769;
    assign _2930 = _2924 ? _2929 : ts_hi_m1;
    assign _97 = _2930;
    always @(posedge _436) begin
        if (_434)
            ts_hi_m1 <= _2926;
        else
            ts_hi_m1 <= _97;
    end
    assign _3383 = ts_reg[31:3];
    assign _2948 = _2935 + _2442;
    assign _2944 = _2935 == _2769;
    assign _2945 = ~ _2944;
    assign _2942 = _948[0:0];
    assign _2946 = _2942 & _2945;
    assign _2949 = _2946 ? _2948 : _2935;
    assign _2939 = _948[0:0];
    assign _2940 = ~ _2939;
    assign _2937 = f_changed[0:0];
    assign _2936 = f_chg_now[0:0];
    assign _2938 = _2936 & _2937;
    assign _2941 = _2938 & _2940;
    assign _2951 = _2941 ? _2442 : _2949;
    assign _2932 = _458 == _1489;
    assign _2952 = _2932 ? _2951 : _2935;
    assign _98 = _2952;
    always @(posedge _436) begin
        if (_434)
            _2935 <= _1344;
        else
            _2935 <= _98;
    end
    assign _3374 = _948[0:0];
    assign _3376 = _3374 ? _2935 : _1344;
    assign _2969 = _2956 + _2442;
    assign _2965 = _2956 == _2769;
    assign _2966 = ~ _2965;
    assign _2963 = _948[1:1];
    assign _2967 = _2963 & _2966;
    assign _2970 = _2967 ? _2969 : _2956;
    assign _2960 = _948[1:1];
    assign _2961 = ~ _2960;
    assign _2958 = f_changed[1:1];
    assign _2957 = f_chg_now[1:1];
    assign _2959 = _2957 & _2958;
    assign _2962 = _2959 & _2961;
    assign _2972 = _2962 ? _2442 : _2970;
    assign _2953 = _458 == _1489;
    assign _2973 = _2953 ? _2972 : _2956;
    assign _99 = _2973;
    always @(posedge _436) begin
        if (_434)
            _2956 <= _1344;
        else
            _2956 <= _99;
    end
    assign _3371 = _948[1:1];
    assign _3373 = _3371 ? _2956 : _1344;
    assign _3377 = _3333 ? _3376 : _3373;
    assign _2990 = _2977 + _2442;
    assign _2986 = _2977 == _2769;
    assign _2987 = ~ _2986;
    assign _2984 = _948[2:2];
    assign _2988 = _2984 & _2987;
    assign _2991 = _2988 ? _2990 : _2977;
    assign _2981 = _948[2:2];
    assign _2982 = ~ _2981;
    assign _2979 = f_changed[2:2];
    assign _2978 = f_chg_now[2:2];
    assign _2980 = _2978 & _2979;
    assign _2983 = _2980 & _2982;
    assign _2993 = _2983 ? _2442 : _2991;
    assign _2974 = _458 == _1489;
    assign _2994 = _2974 ? _2993 : _2977;
    assign _100 = _2994;
    always @(posedge _436) begin
        if (_434)
            _2977 <= _1344;
        else
            _2977 <= _100;
    end
    assign _3367 = _948[2:2];
    assign _3369 = _3367 ? _2977 : _1344;
    assign _3011 = _2998 + _2442;
    assign _3007 = _2998 == _2769;
    assign _3008 = ~ _3007;
    assign _3005 = _948[3:3];
    assign _3009 = _3005 & _3008;
    assign _3012 = _3009 ? _3011 : _2998;
    assign _3002 = _948[3:3];
    assign _3003 = ~ _3002;
    assign _3000 = f_changed[3:3];
    assign _2999 = f_chg_now[3:3];
    assign _3001 = _2999 & _3000;
    assign _3004 = _3001 & _3003;
    assign _3014 = _3004 ? _2442 : _3012;
    assign _2995 = _458 == _1489;
    assign _3015 = _2995 ? _3014 : _2998;
    assign _101 = _3015;
    always @(posedge _436) begin
        if (_434)
            _2998 <= _1344;
        else
            _2998 <= _101;
    end
    assign _3364 = _948[3:3];
    assign _3366 = _3364 ? _2998 : _1344;
    assign _3370 = _3336 ? _3369 : _3366;
    assign _3378 = _3335 ? _3377 : _3370;
    assign _3032 = _3019 + _2442;
    assign _3028 = _3019 == _2769;
    assign _3029 = ~ _3028;
    assign _3026 = _948[4:4];
    assign _3030 = _3026 & _3029;
    assign _3033 = _3030 ? _3032 : _3019;
    assign _3023 = _948[4:4];
    assign _3024 = ~ _3023;
    assign _3021 = f_changed[4:4];
    assign _3020 = f_chg_now[4:4];
    assign _3022 = _3020 & _3021;
    assign _3025 = _3022 & _3024;
    assign _3035 = _3025 ? _2442 : _3033;
    assign _3016 = _458 == _1489;
    assign _3036 = _3016 ? _3035 : _3019;
    assign _102 = _3036;
    always @(posedge _436) begin
        if (_434)
            _3019 <= _1344;
        else
            _3019 <= _102;
    end
    assign _3359 = _948[4:4];
    assign _3361 = _3359 ? _3019 : _1344;
    assign _3053 = _3040 + _2442;
    assign _3049 = _3040 == _2769;
    assign _3050 = ~ _3049;
    assign _3047 = _948[5:5];
    assign _3051 = _3047 & _3050;
    assign _3054 = _3051 ? _3053 : _3040;
    assign _3044 = _948[5:5];
    assign _3045 = ~ _3044;
    assign _3042 = f_changed[5:5];
    assign _3041 = f_chg_now[5:5];
    assign _3043 = _3041 & _3042;
    assign _3046 = _3043 & _3045;
    assign _3056 = _3046 ? _2442 : _3054;
    assign _3037 = _458 == _1489;
    assign _3057 = _3037 ? _3056 : _3040;
    assign _103 = _3057;
    always @(posedge _436) begin
        if (_434)
            _3040 <= _1344;
        else
            _3040 <= _103;
    end
    assign _3356 = _948[5:5];
    assign _3358 = _3356 ? _3040 : _1344;
    assign _3362 = _3340 ? _3361 : _3358;
    assign _3074 = _3061 + _2442;
    assign _3070 = _3061 == _2769;
    assign _3071 = ~ _3070;
    assign _3068 = _948[6:6];
    assign _3072 = _3068 & _3071;
    assign _3075 = _3072 ? _3074 : _3061;
    assign _3065 = _948[6:6];
    assign _3066 = ~ _3065;
    assign _3063 = f_changed[6:6];
    assign _3062 = f_chg_now[6:6];
    assign _3064 = _3062 & _3063;
    assign _3067 = _3064 & _3066;
    assign _3077 = _3067 ? _2442 : _3075;
    assign _3058 = _458 == _1489;
    assign _3078 = _3058 ? _3077 : _3061;
    assign _104 = _3078;
    always @(posedge _436) begin
        if (_434)
            _3061 <= _1344;
        else
            _3061 <= _104;
    end
    assign _3352 = _948[6:6];
    assign _3354 = _3352 ? _3061 : _1344;
    assign _3095 = _3082 + _2442;
    assign _3091 = _3082 == _2769;
    assign _3092 = ~ _3091;
    assign _3089 = _948[7:7];
    assign _3093 = _3089 & _3092;
    assign _3096 = _3093 ? _3095 : _3082;
    assign _3086 = _948[7:7];
    assign _3087 = ~ _3086;
    assign _3084 = f_changed[7:7];
    assign _3083 = f_chg_now[7:7];
    assign _3085 = _3083 & _3084;
    assign _3088 = _3085 & _3087;
    assign _3098 = _3088 ? _2442 : _3096;
    assign _3079 = _458 == _1489;
    assign _3099 = _3079 ? _3098 : _3082;
    assign _105 = _3099;
    always @(posedge _436) begin
        if (_434)
            _3082 <= _1344;
        else
            _3082 <= _105;
    end
    assign _3349 = _948[7:7];
    assign _3351 = _3349 ? _3082 : _1344;
    assign _3355 = _3343 ? _3354 : _3351;
    assign _3363 = _3342 ? _3362 : _3355;
    assign _3379 = _3339 ? _3378 : _3363;
    assign _3344 = _977[7:7];
    assign _3343 = _977[6:6];
    assign _3345 = _3343 | _3344;
    assign _3341 = _977[5:5];
    assign _3340 = _977[4:4];
    assign _3342 = _3340 | _3341;
    assign _3346 = _3342 | _3345;
    assign _3337 = _977[3:3];
    assign _3336 = _977[2:2];
    assign _3338 = _3336 | _3337;
    assign _3334 = _977[1:1];
    assign _3333 = _977[0:0];
    assign _3335 = _3333 | _3334;
    assign _3339 = _3335 | _3338;
    assign _3347 = _3339 | _3346;
    assign _3380 = _3347 ? _3379 : _1344;
    assign _3117 = _3104 + _2442;
    assign _3113 = _3104 == _2769;
    assign _3114 = ~ _3113;
    assign _3111 = f_changed[0:0];
    assign _3115 = _3111 & _3114;
    assign _3118 = _3115 ? _3117 : _3104;
    assign _3108 = f_changed[0:0];
    assign _3109 = ~ _3108;
    assign _3107 = f_chg_now[0:0];
    assign _3110 = _3107 & _3109;
    assign _3120 = _3110 ? _2442 : _3118;
    assign _3101 = _458 == _1490;
    assign _3106 = _3101 ? _1344 : _3104;
    assign _3100 = _458 == _1489;
    assign _3121 = _3100 ? _3120 : _3106;
    assign _106 = _3121;
    always @(posedge _436) begin
        if (_434)
            _3104 <= _1344;
        else
            _3104 <= _106;
    end
    assign _3322 = f_watch[0:0];
    assign _3321 = f_changed[0:0];
    assign _3323 = _3321 & _3322;
    assign _3325 = _3323 ? _3104 : _1344;
    assign _3139 = _3126 + _2442;
    assign _3135 = _3126 == _2769;
    assign _3136 = ~ _3135;
    assign _3133 = f_changed[1:1];
    assign _3137 = _3133 & _3136;
    assign _3140 = _3137 ? _3139 : _3126;
    assign _3130 = f_changed[1:1];
    assign _3131 = ~ _3130;
    assign _3129 = f_chg_now[1:1];
    assign _3132 = _3129 & _3131;
    assign _3142 = _3132 ? _2442 : _3140;
    assign _3123 = _458 == _1490;
    assign _3128 = _3123 ? _1344 : _3126;
    assign _3122 = _458 == _1489;
    assign _3143 = _3122 ? _3142 : _3128;
    assign _107 = _3143;
    always @(posedge _436) begin
        if (_434)
            _3126 <= _1344;
        else
            _3126 <= _107;
    end
    assign _3317 = f_watch[1:1];
    assign _3316 = f_changed[1:1];
    assign _3318 = _3316 & _3317;
    assign _3320 = _3318 ? _3126 : _1344;
    assign _3326 = _3320 < _3325;
    assign _3327 = _3326 ? _3325 : _3320;
    assign _3161 = _3148 + _2442;
    assign _3157 = _3148 == _2769;
    assign _3158 = ~ _3157;
    assign _3155 = f_changed[2:2];
    assign _3159 = _3155 & _3158;
    assign _3162 = _3159 ? _3161 : _3148;
    assign _3152 = f_changed[2:2];
    assign _3153 = ~ _3152;
    assign _3151 = f_chg_now[2:2];
    assign _3154 = _3151 & _3153;
    assign _3164 = _3154 ? _2442 : _3162;
    assign _3145 = _458 == _1490;
    assign _3150 = _3145 ? _1344 : _3148;
    assign _3144 = _458 == _1489;
    assign _3165 = _3144 ? _3164 : _3150;
    assign _108 = _3165;
    always @(posedge _436) begin
        if (_434)
            _3148 <= _1344;
        else
            _3148 <= _108;
    end
    assign _3310 = f_watch[2:2];
    assign _3309 = f_changed[2:2];
    assign _3311 = _3309 & _3310;
    assign _3313 = _3311 ? _3148 : _1344;
    assign _3183 = _3170 + _2442;
    assign _3179 = _3170 == _2769;
    assign _3180 = ~ _3179;
    assign _3177 = f_changed[3:3];
    assign _3181 = _3177 & _3180;
    assign _3184 = _3181 ? _3183 : _3170;
    assign _3174 = f_changed[3:3];
    assign _3175 = ~ _3174;
    assign _3173 = f_chg_now[3:3];
    assign _3176 = _3173 & _3175;
    assign _3186 = _3176 ? _2442 : _3184;
    assign _3167 = _458 == _1490;
    assign _3172 = _3167 ? _1344 : _3170;
    assign _3166 = _458 == _1489;
    assign _3187 = _3166 ? _3186 : _3172;
    assign _109 = _3187;
    always @(posedge _436) begin
        if (_434)
            _3170 <= _1344;
        else
            _3170 <= _109;
    end
    assign _3305 = f_watch[3:3];
    assign _3304 = f_changed[3:3];
    assign _3306 = _3304 & _3305;
    assign _3308 = _3306 ? _3170 : _1344;
    assign _3314 = _3308 < _3313;
    assign _3315 = _3314 ? _3313 : _3308;
    assign _3328 = _3315 < _3327;
    assign _3329 = _3328 ? _3327 : _3315;
    assign _3205 = _3192 + _2442;
    assign _3201 = _3192 == _2769;
    assign _3202 = ~ _3201;
    assign _3199 = f_changed[4:4];
    assign _3203 = _3199 & _3202;
    assign _3206 = _3203 ? _3205 : _3192;
    assign _3196 = f_changed[4:4];
    assign _3197 = ~ _3196;
    assign _3195 = f_chg_now[4:4];
    assign _3198 = _3195 & _3197;
    assign _3208 = _3198 ? _2442 : _3206;
    assign _3189 = _458 == _1490;
    assign _3194 = _3189 ? _1344 : _3192;
    assign _3188 = _458 == _1489;
    assign _3209 = _3188 ? _3208 : _3194;
    assign _110 = _3209;
    always @(posedge _436) begin
        if (_434)
            _3192 <= _1344;
        else
            _3192 <= _110;
    end
    assign _3296 = f_watch[4:4];
    assign _3295 = f_changed[4:4];
    assign _3297 = _3295 & _3296;
    assign _3299 = _3297 ? _3192 : _1344;
    assign _3227 = _3214 + _2442;
    assign _3223 = _3214 == _2769;
    assign _3224 = ~ _3223;
    assign _3221 = f_changed[5:5];
    assign _3225 = _3221 & _3224;
    assign _3228 = _3225 ? _3227 : _3214;
    assign _3218 = f_changed[5:5];
    assign _3219 = ~ _3218;
    assign _3217 = f_chg_now[5:5];
    assign _3220 = _3217 & _3219;
    assign _3230 = _3220 ? _2442 : _3228;
    assign _3211 = _458 == _1490;
    assign _3216 = _3211 ? _1344 : _3214;
    assign _3210 = _458 == _1489;
    assign _3231 = _3210 ? _3230 : _3216;
    assign _111 = _3231;
    always @(posedge _436) begin
        if (_434)
            _3214 <= _1344;
        else
            _3214 <= _111;
    end
    assign _3291 = f_watch[5:5];
    assign _3290 = f_changed[5:5];
    assign _3292 = _3290 & _3291;
    assign _3294 = _3292 ? _3214 : _1344;
    assign _3300 = _3294 < _3299;
    assign _3301 = _3300 ? _3299 : _3294;
    assign _3249 = _3236 + _2442;
    assign _3245 = _3236 == _2769;
    assign _3246 = ~ _3245;
    assign _3243 = f_changed[6:6];
    assign _3247 = _3243 & _3246;
    assign _3250 = _3247 ? _3249 : _3236;
    assign _3240 = f_changed[6:6];
    assign _3241 = ~ _3240;
    assign _3239 = f_chg_now[6:6];
    assign _3242 = _3239 & _3241;
    assign _3252 = _3242 ? _2442 : _3250;
    assign _3233 = _458 == _1490;
    assign _3238 = _3233 ? _1344 : _3236;
    assign _3232 = _458 == _1489;
    assign _3253 = _3232 ? _3252 : _3238;
    assign _112 = _3253;
    always @(posedge _436) begin
        if (_434)
            _3236 <= _1344;
        else
            _3236 <= _112;
    end
    assign _3284 = f_watch[6:6];
    assign _3283 = f_changed[6:6];
    assign _3285 = _3283 & _3284;
    assign _3287 = _3285 ? _3236 : _1344;
    assign _3271 = _3258 + _2442;
    assign _3267 = _3258 == _2769;
    assign _3268 = ~ _3267;
    assign _3265 = f_changed[7:7];
    assign _3269 = _3265 & _3268;
    assign _3272 = _3269 ? _3271 : _3258;
    assign _3262 = f_changed[7:7];
    assign _3263 = ~ _3262;
    assign _3261 = f_chg_now[7:7];
    assign _3264 = _3261 & _3263;
    assign _3274 = _3264 ? _2442 : _3272;
    assign _3255 = _458 == _1490;
    assign _3260 = _3255 ? _1344 : _3258;
    assign _3254 = _458 == _1489;
    assign _3275 = _3254 ? _3274 : _3260;
    assign _113 = _3275;
    always @(posedge _436) begin
        if (_434)
            _3258 <= _1344;
        else
            _3258 <= _113;
    end
    assign _3279 = f_watch[7:7];
    assign _3278 = f_changed[7:7];
    assign _3280 = _3278 & _3279;
    assign _3282 = _3280 ? _3258 : _1344;
    assign _3288 = _3282 < _3287;
    assign _3289 = _3288 ? _3287 : _3282;
    assign _3302 = _3289 < _3301;
    assign _3303 = _3302 ? _3301 : _3289;
    assign _3330 = _3303 < _3329;
    assign _3331 = _3330 ? _3329 : _3303;
    assign _3332 = f_unexp_now ? _3331 : _1344;
    assign _3381 = f_amb_now ? _3380 : _3332;
    assign _3276 = ts_reg[2:0];
    assign _3382 = _3276 < _3381;
    assign _3384 = _3382 ? ts_hi_m1 : _3383;
    assign _3386 = { _3384,
                     _3385 };
    assign _3390 = { _3386,
                     _1473,
                     _3389,
                     _481 };
    always @(posedge _436) begin
        if (_434)
            _3393 <= _3455;
        else
            _3393 <= _3390;
    end
    assign _114 = _3393;
    always @(posedge _436) begin
        if (_434)
            _3417 <= _3455;
        else
            if (_3416)
                _3417 <= _114;
    end
    assign _3410 = _3408 + _2442;
    assign _3400 = _115 + _2262;
    assign _3398 = _115 - _2262;
    assign _3401 = _2912 ? _3400 : _3398;
    assign _2645 = _115 == _2227;
    assign _2911 = ~ _2645;
    assign _2912 = _232 & _2911;
    assign _3396 = _2912 ^ _3395;
    assign _3402 = _3396 ? _3401 : _115;
    always @(posedge _436) begin
        if (_434)
            _3405 <= _2267;
        else
            _3405 <= _3402;
    end
    assign _115 = _3405;
    assign _2902 = _115 == _2267;
    assign _3394 = ~ _2902;
    assign _117 = host_vlog_pop;
    assign _3395 = _117 & _3394;
    assign _3411 = _3395 ? _3410 : _3408;
    assign _118 = _3411;
    always @(posedge _436) begin
        if (_434)
            _3408 <= _1344;
        else
            _3408 <= _118;
    end
    always @* begin
        case (_3408)
        0:
            _3460 <= _3417;
        1:
            _3460 <= _3423;
        2:
            _3460 <= _3429;
        3:
            _3460 <= _3435;
        4:
            _3460 <= _3441;
        5:
            _3460 <= _3447;
        6:
            _3460 <= _3453;
        default:
            _3460 <= _3459;
        endcase
    end
    assign _3672 = 5'b11111;
    assign _3673 = _121 == _3672;
    assign _3674 = _3466 & _3673;
    always @(posedge _436) begin
        if (_434)
            _3675 <= _1498;
        else
            if (_3674)
                _3675 <= _236;
    end
    assign _3666 = 5'b11110;
    assign _3667 = _121 == _3666;
    assign _3668 = _3466 & _3667;
    always @(posedge _436) begin
        if (_434)
            _3669 <= _1498;
        else
            if (_3668)
                _3669 <= _236;
    end
    assign _3660 = 5'b11101;
    assign _3661 = _121 == _3660;
    assign _3662 = _3466 & _3661;
    always @(posedge _436) begin
        if (_434)
            _3663 <= _1498;
        else
            if (_3662)
                _3663 <= _236;
    end
    assign _3654 = 5'b11100;
    assign _3655 = _121 == _3654;
    assign _3656 = _3466 & _3655;
    always @(posedge _436) begin
        if (_434)
            _3657 <= _1498;
        else
            if (_3656)
                _3657 <= _236;
    end
    assign _3648 = 5'b11011;
    assign _3649 = _121 == _3648;
    assign _3650 = _3466 & _3649;
    always @(posedge _436) begin
        if (_434)
            _3651 <= _1498;
        else
            if (_3650)
                _3651 <= _236;
    end
    assign _3642 = 5'b11010;
    assign _3643 = _121 == _3642;
    assign _3644 = _3466 & _3643;
    always @(posedge _436) begin
        if (_434)
            _3645 <= _1498;
        else
            if (_3644)
                _3645 <= _236;
    end
    assign _3636 = 5'b11001;
    assign _3637 = _121 == _3636;
    assign _3638 = _3466 & _3637;
    always @(posedge _436) begin
        if (_434)
            _3639 <= _1498;
        else
            if (_3638)
                _3639 <= _236;
    end
    assign _3630 = 5'b11000;
    assign _3631 = _121 == _3630;
    assign _3632 = _3466 & _3631;
    always @(posedge _436) begin
        if (_434)
            _3633 <= _1498;
        else
            if (_3632)
                _3633 <= _236;
    end
    assign _3624 = 5'b10111;
    assign _3625 = _121 == _3624;
    assign _3626 = _3466 & _3625;
    always @(posedge _436) begin
        if (_434)
            _3627 <= _1498;
        else
            if (_3626)
                _3627 <= _236;
    end
    assign _3618 = 5'b10110;
    assign _3619 = _121 == _3618;
    assign _3620 = _3466 & _3619;
    always @(posedge _436) begin
        if (_434)
            _3621 <= _1498;
        else
            if (_3620)
                _3621 <= _236;
    end
    assign _3612 = 5'b10101;
    assign _3613 = _121 == _3612;
    assign _3614 = _3466 & _3613;
    always @(posedge _436) begin
        if (_434)
            _3615 <= _1498;
        else
            if (_3614)
                _3615 <= _236;
    end
    assign _3606 = 5'b10100;
    assign _3607 = _121 == _3606;
    assign _3608 = _3466 & _3607;
    always @(posedge _436) begin
        if (_434)
            _3609 <= _1498;
        else
            if (_3608)
                _3609 <= _236;
    end
    assign _3600 = 5'b10011;
    assign _3601 = _121 == _3600;
    assign _3602 = _3466 & _3601;
    always @(posedge _436) begin
        if (_434)
            _3603 <= _1498;
        else
            if (_3602)
                _3603 <= _236;
    end
    assign _3594 = 5'b10010;
    assign _3595 = _121 == _3594;
    assign _3596 = _3466 & _3595;
    always @(posedge _436) begin
        if (_434)
            _3597 <= _1498;
        else
            if (_3596)
                _3597 <= _236;
    end
    assign _3588 = 5'b10001;
    assign _3589 = _121 == _3588;
    assign _3590 = _3466 & _3589;
    always @(posedge _436) begin
        if (_434)
            _3591 <= _1498;
        else
            if (_3590)
                _3591 <= _236;
    end
    assign _3582 = 5'b10000;
    assign _3583 = _121 == _3582;
    assign _3584 = _3466 & _3583;
    always @(posedge _436) begin
        if (_434)
            _3585 <= _1498;
        else
            if (_3584)
                _3585 <= _236;
    end
    assign _3576 = 5'b01111;
    assign _3577 = _121 == _3576;
    assign _3578 = _3466 & _3577;
    always @(posedge _436) begin
        if (_434)
            _3579 <= _1498;
        else
            if (_3578)
                _3579 <= _236;
    end
    assign _3570 = 5'b01110;
    assign _3571 = _121 == _3570;
    assign _3572 = _3466 & _3571;
    always @(posedge _436) begin
        if (_434)
            _3573 <= _1498;
        else
            if (_3572)
                _3573 <= _236;
    end
    assign _3564 = 5'b01101;
    assign _3565 = _121 == _3564;
    assign _3566 = _3466 & _3565;
    always @(posedge _436) begin
        if (_434)
            _3567 <= _1498;
        else
            if (_3566)
                _3567 <= _236;
    end
    assign _3558 = 5'b01100;
    assign _3559 = _121 == _3558;
    assign _3560 = _3466 & _3559;
    always @(posedge _436) begin
        if (_434)
            _3561 <= _1498;
        else
            if (_3560)
                _3561 <= _236;
    end
    assign _3552 = 5'b01011;
    assign _3553 = _121 == _3552;
    assign _3554 = _3466 & _3553;
    always @(posedge _436) begin
        if (_434)
            _3555 <= _1498;
        else
            if (_3554)
                _3555 <= _236;
    end
    assign _3546 = 5'b01010;
    assign _3547 = _121 == _3546;
    assign _3548 = _3466 & _3547;
    always @(posedge _436) begin
        if (_434)
            _3549 <= _1498;
        else
            if (_3548)
                _3549 <= _236;
    end
    assign _3540 = 5'b01001;
    assign _3541 = _121 == _3540;
    assign _3542 = _3466 & _3541;
    always @(posedge _436) begin
        if (_434)
            _3543 <= _1498;
        else
            if (_3542)
                _3543 <= _236;
    end
    assign _3534 = 5'b01000;
    assign _3535 = _121 == _3534;
    assign _3536 = _3466 & _3535;
    always @(posedge _436) begin
        if (_434)
            _3537 <= _1498;
        else
            if (_3536)
                _3537 <= _236;
    end
    assign _3528 = 5'b00111;
    assign _3529 = _121 == _3528;
    assign _3530 = _3466 & _3529;
    always @(posedge _436) begin
        if (_434)
            _3531 <= _1498;
        else
            if (_3530)
                _3531 <= _236;
    end
    assign _3522 = 5'b00110;
    assign _3523 = _121 == _3522;
    assign _3524 = _3466 & _3523;
    always @(posedge _436) begin
        if (_434)
            _3525 <= _1498;
        else
            if (_3524)
                _3525 <= _236;
    end
    assign _3516 = 5'b00101;
    assign _3517 = _121 == _3516;
    assign _3518 = _3466 & _3517;
    always @(posedge _436) begin
        if (_434)
            _3519 <= _1498;
        else
            if (_3518)
                _3519 <= _236;
    end
    assign _3510 = 5'b00100;
    assign _3511 = _121 == _3510;
    assign _3512 = _3466 & _3511;
    always @(posedge _436) begin
        if (_434)
            _3513 <= _1498;
        else
            if (_3512)
                _3513 <= _236;
    end
    assign _3504 = 5'b00011;
    assign _3505 = _121 == _3504;
    assign _3506 = _3466 & _3505;
    always @(posedge _436) begin
        if (_434)
            _3507 <= _1498;
        else
            if (_3506)
                _3507 <= _236;
    end
    assign _3498 = 5'b00010;
    assign _3499 = _121 == _3498;
    assign _3500 = _3466 & _3499;
    always @(posedge _436) begin
        if (_434)
            _3501 <= _1498;
        else
            if (_3500)
                _3501 <= _236;
    end
    assign _3493 = _121 == _2891;
    assign _3494 = _3466 & _3493;
    always @(posedge _436) begin
        if (_434)
            _3495 <= _1498;
        else
            if (_3494)
                _3495 <= _236;
    end
    assign _3473 = f_rx_rc[4:0];
    assign _3474 = _3472 + _3473;
    assign _3468 = _121 + _2891;
    assign _3469 = _3466 ? _3468 : _121;
    assign _3475 = _233 ? _3474 : _3469;
    always @(posedge _436) begin
        if (_434)
            _3478 <= _2889;
        else
            _3478 <= _3475;
    end
    assign _121 = _3478;
    assign _3487 = _121 == _2889;
    assign _3488 = _3466 & _3487;
    always @(posedge _436) begin
        if (_434)
            _3489 <= _1498;
        else
            if (_3488)
                _3489 <= _236;
    end
    assign _3482 = _3472 + _2891;
    assign _3483 = _3480 ? _3482 : _3472;
    assign _122 = _3483;
    always @(posedge _436) begin
        if (_434)
            _3472 <= _2889;
        else
            _3472 <= _122;
    end
    always @* begin
        case (_3472)
        0:
            _3676 <= _3489;
        1:
            _3676 <= _3495;
        2:
            _3676 <= _3501;
        3:
            _3676 <= _3507;
        4:
            _3676 <= _3513;
        5:
            _3676 <= _3519;
        6:
            _3676 <= _3525;
        7:
            _3676 <= _3531;
        8:
            _3676 <= _3537;
        9:
            _3676 <= _3543;
        10:
            _3676 <= _3549;
        11:
            _3676 <= _3555;
        12:
            _3676 <= _3561;
        13:
            _3676 <= _3567;
        14:
            _3676 <= _3573;
        15:
            _3676 <= _3579;
        16:
            _3676 <= _3585;
        17:
            _3676 <= _3591;
        18:
            _3676 <= _3597;
        19:
            _3676 <= _3603;
        20:
            _3676 <= _3609;
        21:
            _3676 <= _3615;
        22:
            _3676 <= _3621;
        23:
            _3676 <= _3627;
        24:
            _3676 <= _3633;
        25:
            _3676 <= _3639;
        26:
            _3676 <= _3645;
        27:
            _3676 <= _3651;
        28:
            _3676 <= _3657;
        29:
            _3676 <= _3663;
        30:
            _3676 <= _3669;
        default:
            _3676 <= _3675;
        endcase
    end
    assign _3677 = 32'b00000000000000000000000000000001;
    assign _3678 = ts_reg + _3677;
    assign _126 = _3678;
    always @(posedge _436) begin
        if (_434)
            ts_reg <= _2909;
        else
            ts_reg <= _126;
    end
    assign _3680 = 2'b00;
    assign _3387 = { _2866,
                     f_unexp_now };
    assign _3389 = f_amb_now ? _3680 : _3387;
    always @(posedge _436) begin
        if (_434)
            _3681 <= _3680;
        else
            _3681 <= _3389;
    end
    always @(posedge _436) begin
        if (_434)
            _3684 <= _1336;
        else
            _3684 <= f_viol_now;
    end
    always @(posedge _436) begin
        if (_434)
            _3687 <= _3680;
        else
            _3687 <= f_winner;
    end
    always @(posedge _436) begin
        if (_434)
            _3690 <= _1336;
        else
            _3690 <= _1465;
    end
    assign _3691 = _570[60:60];
    assign _3692 = f_in_eval & _3691;
    assign _3693 = ~ _1523;
    assign _3840 = _139 & _3839;
    assign _3841 = ~ _3840;
    assign _3715 = _570[23:16];
    assign _3713 = _971[86:79];
    assign _3712 = _965[86:79];
    assign _3711 = _959[86:79];
    assign _3710 = _474[86:79];
    always @* begin
        case (f_winner)
        0:
            _3714 <= _3710;
        1:
            _3714 <= _3711;
        2:
            _3714 <= _3712;
        default:
            _3714 <= _3713;
        endcase
    end
    assign _3716 = f_entry_now ? _3715 : _3714;
    assign _3717 = _3716 & f_a_mask;
    assign _3708 = ~ f_a_mask;
    assign _3709 = f_poe & _3708;
    assign _3718 = _3709 | _3717;
    assign _3758 = _3718 | _3757;
    assign _3759 = _3697 ? _3758 : f_poe;
    assign _3761 = _443 ? _1498 : _3759;
    assign _3763 = _2804 ? _1498 : _3761;
    assign _136 = _3763;
    always @(posedge _436) begin
        if (_434)
            f_poe <= _1498;
        else
            f_poe <= _136;
    end
    assign _3842 = f_poe & _3841;
    assign _139 = host_open_drain;
    assign _6120 = ~ _139;
    assign _3837 = f_lane1_out & _3831;
    assign _3836 = ~ f_lane1_out;
    assign _3834 = ~ f_lane0_out;
    assign _3835 = _3834 & _3831;
    assign _3833 = f_lane0_out & _3831;
    assign _3832 = ~ f_lane0_out;
    assign _3831 = f_pout[0:0];
    assign _3830 = _453[2:0];
    always @* begin
        case (_3830)
        0:
            _3838 <= _3831;
        1:
            _3838 <= f_lane0_out;
        2:
            _3838 <= _3832;
        3:
            _3838 <= _3833;
        4:
            _3838 <= _3835;
        5:
            _3838 <= f_lane1_out;
        6:
            _3838 <= _3836;
        default:
            _3838 <= _3837;
        endcase
    end
    assign _3828 = f_lane1_out & _3822;
    assign _3827 = ~ f_lane1_out;
    assign _3825 = ~ f_lane0_out;
    assign _3826 = _3825 & _3822;
    assign _3824 = f_lane0_out & _3822;
    assign _3823 = ~ f_lane0_out;
    assign _3822 = f_pout[1:1];
    assign _3821 = _453[5:3];
    always @* begin
        case (_3821)
        0:
            _3829 <= _3822;
        1:
            _3829 <= f_lane0_out;
        2:
            _3829 <= _3823;
        3:
            _3829 <= _3824;
        4:
            _3829 <= _3826;
        5:
            _3829 <= f_lane1_out;
        6:
            _3829 <= _3827;
        default:
            _3829 <= _3828;
        endcase
    end
    assign _3819 = f_lane1_out & _3813;
    assign _3818 = ~ f_lane1_out;
    assign _3816 = ~ f_lane0_out;
    assign _3817 = _3816 & _3813;
    assign _3815 = f_lane0_out & _3813;
    assign _3814 = ~ f_lane0_out;
    assign _3813 = f_pout[2:2];
    assign _3812 = _453[8:6];
    always @* begin
        case (_3812)
        0:
            _3820 <= _3813;
        1:
            _3820 <= f_lane0_out;
        2:
            _3820 <= _3814;
        3:
            _3820 <= _3815;
        4:
            _3820 <= _3817;
        5:
            _3820 <= f_lane1_out;
        6:
            _3820 <= _3818;
        default:
            _3820 <= _3819;
        endcase
    end
    assign _3810 = f_lane1_out & _3804;
    assign _3809 = ~ f_lane1_out;
    assign _3807 = ~ f_lane0_out;
    assign _3808 = _3807 & _3804;
    assign _3806 = f_lane0_out & _3804;
    assign _3805 = ~ f_lane0_out;
    assign _3804 = f_pout[3:3];
    assign _3803 = _453[11:9];
    always @* begin
        case (_3803)
        0:
            _3811 <= _3804;
        1:
            _3811 <= f_lane0_out;
        2:
            _3811 <= _3805;
        3:
            _3811 <= _3806;
        4:
            _3811 <= _3808;
        5:
            _3811 <= f_lane1_out;
        6:
            _3811 <= _3809;
        default:
            _3811 <= _3810;
        endcase
    end
    assign _3801 = f_lane1_out & _3795;
    assign _3800 = ~ f_lane1_out;
    assign _3798 = ~ f_lane0_out;
    assign _3799 = _3798 & _3795;
    assign _3797 = f_lane0_out & _3795;
    assign _3796 = ~ f_lane0_out;
    assign _3795 = f_pout[4:4];
    assign _3794 = _453[14:12];
    always @* begin
        case (_3794)
        0:
            _3802 <= _3795;
        1:
            _3802 <= f_lane0_out;
        2:
            _3802 <= _3796;
        3:
            _3802 <= _3797;
        4:
            _3802 <= _3799;
        5:
            _3802 <= f_lane1_out;
        6:
            _3802 <= _3800;
        default:
            _3802 <= _3801;
        endcase
    end
    assign _3792 = f_lane1_out & _3786;
    assign _3791 = ~ f_lane1_out;
    assign _3789 = ~ f_lane0_out;
    assign _3790 = _3789 & _3786;
    assign _3788 = f_lane0_out & _3786;
    assign _3787 = ~ f_lane0_out;
    assign _3786 = f_pout[5:5];
    assign _3785 = _453[17:15];
    always @* begin
        case (_3785)
        0:
            _3793 <= _3786;
        1:
            _3793 <= f_lane0_out;
        2:
            _3793 <= _3787;
        3:
            _3793 <= _3788;
        4:
            _3793 <= _3790;
        5:
            _3793 <= f_lane1_out;
        6:
            _3793 <= _3791;
        default:
            _3793 <= _3792;
        endcase
    end
    assign _3783 = f_lane1_out & _3777;
    assign _3782 = ~ f_lane1_out;
    assign _3780 = ~ f_lane0_out;
    assign _3781 = _3780 & _3777;
    assign _3779 = f_lane0_out & _3777;
    assign _3778 = ~ f_lane0_out;
    assign _3777 = f_pout[6:6];
    assign _3776 = _453[20:18];
    always @* begin
        case (_3776)
        0:
            _3784 <= _3777;
        1:
            _3784 <= f_lane0_out;
        2:
            _3784 <= _3778;
        3:
            _3784 <= _3779;
        4:
            _3784 <= _3781;
        5:
            _3784 <= f_lane1_out;
        6:
            _3784 <= _3782;
        default:
            _3784 <= _3783;
        endcase
    end
    assign _3774 = f_lane1_out & _3768;
    assign _3773 = ~ f_lane1_out;
    assign _3771 = ~ f_lane0_out;
    assign _3772 = _3771 & _3768;
    assign _3770 = f_lane0_out & _3768;
    assign _3769 = ~ f_lane0_out;
    assign _6111 = _6110[3:0];
    assign _6113 = { _6111,
                     _2267 };
    assign _6107 = _6106[5:0];
    assign _6109 = { _6107,
                     _3680 };
    assign _6103 = f_tx_sr[6:0];
    assign _6105 = { _6103,
                     _1336 };
    assign _6102 = f_w_tx_pin[0:0];
    assign _6106 = _6102 ? _6105 : f_tx_sr;
    assign _6101 = f_w_tx_pin[1:1];
    assign _6110 = _6101 ? _6109 : _6106;
    assign _6100 = f_w_tx_pin[2:2];
    assign _6114 = _6100 ? _6113 : _6110;
    assign _6115 = _6114 & _3757;
    assign _3753 = _3752[3:0];
    assign _3755 = { _3753,
                     _2267 };
    assign _3749 = _3748[5:0];
    assign _3751 = { _3749,
                     _3680 };
    assign _3745 = _3744[6:0];
    assign _3747 = { _3745,
                     _1336 };
    assign _3742 = 8'b00001111;
    assign _3741 = 8'b00000011;
    always @* begin
        case (_3739)
        0:
            _3744 <= _2540;
        1:
            _3744 <= _3741;
        2:
            _3744 <= _3742;
        default:
            _3744 <= _1496;
        endcase
    end
    assign _3734 = f_w_tx_pin[0:0];
    assign _3748 = _3734 ? _3747 : _3744;
    assign _3733 = f_w_tx_pin[1:1];
    assign _3752 = _3733 ? _3751 : _3748;
    assign _3732 = f_w_tx_pin[2:2];
    assign _3756 = _3732 ? _3755 : _3752;
    assign _3719 = ~ f_entry_now;
    assign f_a_tx_en = _3719 & _3724;
    assign _3757 = f_a_tx_en ? _3756 : _1498;
    assign _6098 = ~ _3757;
    assign _6094 = _570[15:8];
    assign _6092 = _971[78:71];
    assign _6091 = _965[78:71];
    assign _6090 = _959[78:71];
    assign _6089 = _474[78:71];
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
    assign _3706 = _570[7:0];
    assign _3704 = _971[70:63];
    assign _3703 = _965[70:63];
    assign _3702 = _959[70:63];
    assign _3701 = _474[70:63];
    always @* begin
        case (f_winner)
        0:
            _3705 <= _3701;
        1:
            _3705 <= _3702;
        2:
            _3705 <= _3703;
        default:
            _3705 <= _3704;
        endcase
    end
    assign f_a_mask = f_entry_now ? _3706 : _3705;
    assign _6087 = ~ f_a_mask;
    assign _6088 = f_pout & _6087;
    assign _6097 = _6088 | _6096;
    assign _6099 = _6097 & _6098;
    assign _6116 = _6099 | _6115;
    assign _3695 = _900 == _3680;
    assign f_drive = _3695 | _902;
    assign _3697 = f_act_en & f_drive;
    assign _6117 = _3697 ? _6116 : f_pout;
    assign _2752 = { gnd,
                     _149 };
    assign _2753 = _2752 < _1546;
    assign _2750 = { gnd,
                     _147 };
    assign _2751 = _2750 < _1546;
    assign _2754 = _2751 & _2753;
    assign _141 = host_crc_expect;
    assign _6080 = 32'b11111111111111111111111111111111;
    assign _3954 = 32'b11101101101110001000001100100000;
    assign _3952 = _3946[31:1];
    assign _3953 = { _1336,
                     _3952 };
    assign _3955 = _3953 ^ _3954;
    assign _3949 = _3946[31:1];
    assign _3950 = { _1336,
                     _3949 };
    assign _3942 = _3936[31:1];
    assign _3943 = { _1336,
                     _3942 };
    assign _3945 = _3943 ^ _3954;
    assign _3939 = _3936[31:1];
    assign _3940 = { _1336,
                     _3939 };
    assign _3932 = _3926[31:1];
    assign _3933 = { _1336,
                     _3932 };
    assign _3935 = _3933 ^ _3954;
    assign _3929 = _3926[31:1];
    assign _3930 = { _1336,
                     _3929 };
    assign _3922 = _3916[31:1];
    assign _3923 = { _1336,
                     _3922 };
    assign _3925 = _3923 ^ _3954;
    assign _3919 = _3916[31:1];
    assign _3920 = { _1336,
                     _3919 };
    assign _3912 = _3906[31:1];
    assign _3913 = { _1336,
                     _3912 };
    assign _3915 = _3913 ^ _3954;
    assign _3909 = _3906[31:1];
    assign _3910 = { _1336,
                     _3909 };
    assign _3902 = _3896[31:1];
    assign _3903 = { _1336,
                     _3902 };
    assign _3905 = _3903 ^ _3954;
    assign _3899 = _3896[31:1];
    assign _3900 = { _1336,
                     _3899 };
    assign _3892 = _3886[31:1];
    assign _3893 = { _1336,
                     _3892 };
    assign _3895 = _3893 ^ _3954;
    assign _3889 = _3886[31:1];
    assign _3890 = { _1336,
                     _3889 };
    assign _3882 = _3876[31:1];
    assign _3883 = { _1336,
                     _3882 };
    assign _3885 = _3883 ^ _3954;
    assign _3879 = _3876[31:1];
    assign _3880 = { _1336,
                     _3879 };
    assign _3873 = _426[127:120];
    assign _3872 = _426[119:112];
    assign _3871 = _426[111:104];
    assign _3870 = _426[103:96];
    assign _3869 = _426[95:88];
    assign _3868 = _426[87:80];
    assign _3867 = _426[79:72];
    assign _3866 = _426[71:64];
    assign _3865 = _426[63:56];
    assign _3864 = _426[55:48];
    assign _3863 = _426[47:40];
    assign _3862 = _426[39:32];
    assign _3861 = _426[31:24];
    assign _3860 = _426[23:16];
    assign _3859 = _426[15:8];
    assign _3858 = _426[7:0];
    assign _3855 = 13'b0000000000001;
    assign _3856 = f_sw_cnt - _3855;
    assign _3857 = _3856[3:0];
    always @* begin
        case (_3857)
        0:
            _3874 <= _3858;
        1:
            _3874 <= _3859;
        2:
            _3874 <= _3860;
        3:
            _3874 <= _3861;
        4:
            _3874 <= _3862;
        5:
            _3874 <= _3863;
        6:
            _3874 <= _3864;
        7:
            _3874 <= _3865;
        8:
            _3874 <= _3866;
        9:
            _3874 <= _3867;
        10:
            _3874 <= _3868;
        11:
            _3874 <= _3869;
        12:
            _3874 <= _3870;
        13:
            _3874 <= _3871;
        14:
            _3874 <= _3872;
        default:
            _3874 <= _3873;
        endcase
    end
    assign _3854 = 24'b000000000000000000000000;
    assign _3875 = { _3854,
                     _3874 };
    assign _3852 = f_sw_cnt == _1351;
    assign _3853 = ~ _3852;
    assign _3957 = _3853 ? _3956 : _3850;
    assign _3850 = _3845 ? _6080 : _3848;
    assign _3958 = f_sweeping ? _3957 : _3850;
    assign _142 = _3958;
    always @(posedge _436) begin
        if (_434)
            _3848 <= _6080;
        else
            _3848 <= _142;
    end
    assign _3876 = _3848 ^ _3875;
    assign _3877 = _3876[0:0];
    assign _3886 = _3877 ? _3885 : _3880;
    assign _3887 = _3886[0:0];
    assign _3896 = _3887 ? _3895 : _3890;
    assign _3897 = _3896[0:0];
    assign _3906 = _3897 ? _3905 : _3900;
    assign _3907 = _3906[0:0];
    assign _3916 = _3907 ? _3915 : _3910;
    assign _3917 = _3916[0:0];
    assign _3926 = _3917 ? _3925 : _3920;
    assign _3927 = _3926[0:0];
    assign _3936 = _3927 ? _3935 : _3930;
    assign _3937 = _3936[0:0];
    assign _3946 = _3937 ? _3945 : _3940;
    assign _3947 = _3946[0:0];
    assign _3956 = _3947 ? _3955 : _3950;
    assign _6081 = _3956 ^ _6080;
    assign f_sw_match = _6081 == _141;
    assign _6083 = f_sw_last ? f_sw_match : _6079;
    assign _6085 = _6067 ? _1336 : _6083;
    assign _6074 = f_store_we | _145;
    assign _6075 = _6074 | f_spec_we;
    assign _6077 = _6075 ? _1336 : f_image_valid;
    assign _6079 = _3845 ? _1336 : _6077;
    assign _3962 = f_sw_cnt + _3855;
    assign _3960 = _3845 ? _1351 : f_sw_cnt;
    assign _3963 = f_sweeping ? _3962 : _3960;
    assign _143 = _3963;
    always @(posedge _436) begin
        if (_434)
            f_sw_cnt <= _1351;
        else
            f_sw_cnt <= _143;
    end
    assign f_sw_last = f_sw_cnt == _1548;
    assign _6070 = f_sw_last ? _1336 : _6063;
    assign _145 = host_crc_expect_we;
    assign _6064 = _450 | _334;
    assign _6065 = _6064 | _145;
    assign _6066 = _6065 | f_spec_we;
    assign _6067 = f_sweeping & _6066;
    assign _6072 = _6067 ? _1336 : _6070;
    assign _3844 = ~ f_sweeping;
    assign _6056 = f_entry_now ? _1490 : _458;
    assign _6052 = _3979 ? _1489 : _458;
    assign _2878 = 2'b11;
    assign _6043 = f_policy == _2878;
    assign _6045 = _6043 ? _3680 : _458;
    assign _6042 = f_policy == _1490;
    assign _6047 = _6042 ? _1489 : _6045;
    assign _6041 = f_policy == _3680;
    assign _6049 = _6041 ? _3680 : _6047;
    assign _6050 = f_viol_now ? _6049 : _458;
    assign _1460 = f_chgmask3 & f_multi_eff;
    assign _1462 = _1460 == _1498;
    assign _1453 = _1408 == _1333;
    assign _1448 = 16'b0000000000000000;
    assign _1449 = _1408 == _1448;
    assign _1450 = _1449 & _1430;
    assign _1447 = _1384 == _1404;
    assign _1451 = _1447 | _1450;
    assign _1454 = _1383 ? _1453 : _1451;
    assign _1444 = _929[3:0];
    assign _1446 = _1444 == _2267;
    assign _1455 = _1446 | _1454;
    assign _1442 = _1408 == _1333;
    assign _1438 = _1408 == _1448;
    assign _1439 = _1438 & _1430;
    assign _1436 = _1384 == _1404;
    assign _1440 = _1436 | _1439;
    assign _1443 = _1383 ? _1442 : _1440;
    assign _1434 = _1395 == _1333;
    assign _1429 = { _1351,
                     f_adjage3 };
    assign _1430 = _1381 < _1429;
    assign _1427 = _1395 == _1448;
    assign _1431 = _1427 & _1430;
    assign _1425 = _1384 == _1392;
    assign _1432 = _1425 | _1431;
    assign _1435 = _1383 ? _1434 : _1432;
    assign _1424 = _971[104:103];
    always @* begin
        case (_1424)
        0:
            _1456 <= vdd;
        1:
            _1456 <= _1435;
        2:
            _1456 <= _1443;
        default:
            _1456 <= _1455;
        endcase
    end
    assign _1423 = ~ _902;
    assign _1457 = _1423 | _1456;
    assign _1416 = _971[62:62];
    assign _1415 = _1413 == _2267;
    assign _1417 = _1415 & _1416;
    assign _1418 = _1417 & f_tx_last;
    assign _1419 = ~ _1418;
    assign _1413 = _971[61:58];
    always @* begin
        case (_1413)
        0:
            _1420 <= _1419;
        1:
            _1420 <= _828;
        2:
            _1420 <= _832;
        3:
            _1420 <= _836;
        4:
            _1420 <= f_tx_empty;
        5:
            _1420 <= _840;
        6:
            _1420 <= f_flag6;
        7:
            _1420 <= _858;
        8:
            _1420 <= _863;
        9:
            _1420 <= _866;
        10:
            _1420 <= _869;
        11:
            _1420 <= _872;
        12:
            _1420 <= _877;
        13:
            _1420 <= _880;
        14:
            _1420 <= _891;
        default:
            _1420 <= _894;
        endcase
    end
    assign _1421 = _1420 ^ _1416;
    assign _1408 = _971[57:42];
    assign _1410 = _1408 == _1333;
    assign _1403 = 17'b00000000000000000;
    assign _1399 = _1281[57:42];
    assign _1400 = { gnd,
                     _1399 };
    assign _1401 = _1400 + _1388;
    always @(posedge _436) begin
        if (_434)
            _1404 <= _1403;
        else
            _1404 <= _1401;
    end
    assign _1405 = _1404 < _1384;
    assign _1406 = ~ _1405;
    assign _1395 = _971[41:26];
    assign _1397 = _1395 == _1448;
    assign _1387 = 14'b00000000000000;
    assign _1388 = { _1387,
                     _1320 };
    assign _1385 = _1281[41:26];
    assign _1386 = { gnd,
                     _1385 };
    assign _1389 = _1386 + _1388;
    always @(posedge _436) begin
        if (_434)
            _1392 <= _1403;
        else
            _1392 <= _1389;
    end
    assign _1384 = { gnd,
                     _1381 };
    assign _1393 = _1384 < _1392;
    assign _1394 = ~ _1393;
    assign _1398 = _1394 | _1397;
    assign _1407 = _1398 & _1406;
    assign _1326 = _971[25:24];
    always @* begin
        case (_1326)
        0:
            _1381 <= f_clk0;
        1:
            _1381 <= _517;
        2:
            _1381 <= _520;
        default:
            _1381 <= _520;
        endcase
    end
    assign _1383 = _1381 == _1333;
    assign _1411 = _1383 ? _1410 : _1407;
    assign _1375 = f_changed_all & f_chgmask3;
    assign _1377 = _1375 == _1498;
    assign _1378 = ~ _1377;
    assign _1374 = f_chgmask3 == _1498;
    assign _1379 = _1374 | _1378;
    assign _1368 = _971[7:0];
    assign _1366 = _971[15:8];
    assign _1367 = _481 ^ _1366;
    assign _1369 = _1367 & _1368;
    assign _1371 = _1369 == _1498;
    assign _1372 = f_valid3 & _1371;
    assign _1380 = _1372 & _1379;
    assign _1412 = _1380 & _1411;
    assign _1422 = _1412 & _1421;
    assign _1458 = _1422 & _1457;
    assign _1459 = f_in_eval & _1458;
    assign _1463 = _1459 & _1462;
    assign f_fire3 = _1463 & _986;
    assign _951 = f_chgmask0 & f_multi_eff;
    assign _953 = _951 == _1498;
    assign _939 = _809 == _1333;
    assign _935 = _809 == _1448;
    assign _936 = _935 & _913;
    assign _933 = _525 == _805;
    assign _937 = _933 | _936;
    assign _940 = _523 ? _939 : _937;
    assign _930 = _929[3:0];
    assign _932 = _930 == _2267;
    assign _941 = _932 | _940;
    assign _925 = _809 == _1333;
    assign _921 = _809 == _1448;
    assign _922 = _921 & _913;
    assign _919 = _525 == _805;
    assign _923 = _919 | _922;
    assign _926 = _523 ? _925 : _923;
    assign _917 = _796 == _1333;
    assign _912 = { _1351,
                    f_adjage0 };
    assign _913 = _521 < _912;
    assign _907 = _796 == _1448;
    assign _914 = _907 & _913;
    assign _905 = _525 == _793;
    assign _915 = _905 | _914;
    assign _918 = _523 ? _917 : _915;
    assign _904 = _474[104:103];
    always @* begin
        case (_904)
        0:
            _942 <= vdd;
        1:
            _942 <= _918;
        2:
            _942 <= _926;
        default:
            _942 <= _941;
        endcase
    end
    assign _903 = ~ _902;
    assign _943 = _903 | _942;
    assign _817 = _474[62:62];
    assign _816 = _814 == _2267;
    assign _818 = _816 & _817;
    assign _822 = _818 & f_tx_last;
    assign _823 = ~ _822;
    assign _814 = _474[61:58];
    always @* begin
        case (_814)
        0:
            _895 <= _823;
        1:
            _895 <= _828;
        2:
            _895 <= _832;
        3:
            _895 <= _836;
        4:
            _895 <= f_tx_empty;
        5:
            _895 <= _840;
        6:
            _895 <= f_flag6;
        7:
            _895 <= _858;
        8:
            _895 <= _863;
        9:
            _895 <= _866;
        10:
            _895 <= _869;
        11:
            _895 <= _872;
        12:
            _895 <= _877;
        13:
            _895 <= _880;
        14:
            _895 <= _891;
        default:
            _895 <= _894;
        endcase
    end
    assign _896 = _895 ^ _817;
    assign _809 = _474[57:42];
    assign _811 = _809 == _1333;
    assign _800 = _548[57:42];
    assign _801 = { gnd,
                    _800 };
    assign _802 = _801 + _789;
    always @(posedge _436) begin
        if (_434)
            _805 <= _1403;
        else
            _805 <= _802;
    end
    assign _806 = _805 < _525;
    assign _807 = ~ _806;
    assign _796 = _474[41:26];
    assign _798 = _796 == _1448;
    assign _789 = { _1387,
                    _788 };
    assign _549 = _548[41:26];
    assign _550 = { gnd,
                    _549 };
    assign _790 = _550 + _789;
    always @(posedge _436) begin
        if (_434)
            _793 <= _1403;
        else
            _793 <= _790;
    end
    assign _525 = { gnd,
                    _521 };
    assign _794 = _525 < _793;
    assign _795 = ~ _794;
    assign _799 = _795 | _798;
    assign _808 = _799 & _807;
    assign _511 = _474[25:24];
    always @* begin
        case (_511)
        0:
            _521 <= f_clk0;
        1:
            _521 <= _517;
        2:
            _521 <= _520;
        default:
            _521 <= _520;
        endcase
    end
    assign _523 = _521 == _1333;
    assign _812 = _523 ? _811 : _808;
    assign _505 = f_changed_all & f_chgmask0;
    assign _507 = _505 == _1498;
    assign _508 = ~ _507;
    assign _491 = f_chgmask0 == _1498;
    assign _509 = _491 | _508;
    assign _484 = _474[7:0];
    assign _482 = _474[15:8];
    assign _483 = _481 ^ _482;
    assign _485 = _483 & _484;
    assign _487 = _485 == _1498;
    assign _462 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    assign _6026 = f_beat + _2442;
    assign _1472 = 6'b000000;
    assign _147 = host_start_loc;
    assign _3980 = _3979 ? _3977 : _1473;
    assign _149 = host_recover_loc;
    assign _3967 = _2804 ? _149 : _3966;
    assign _150 = _3967;
    always @(posedge _436) begin
        if (_434)
            _3966 <= _1472;
        else
            _3966 <= _150;
    end
    assign _3970 = f_policy == _1490;
    assign _3971 = _3970 ? _3966 : _1473;
    assign _3972 = f_viol_now ? _3971 : _1473;
    assign _3981 = _1465 ? _3980 : _3972;
    assign _3968 = _458 == _1490;
    assign _3982 = _3968 ? _3981 : _1473;
    assign _3983 = _2804 ? _147 : _3982;
    assign _151 = _3983;
    always @(posedge _436) begin
        if (_434)
            _1473 <= _1472;
        else
            _1473 <= _151;
    end
    assign _3976 = _971[110:105];
    assign _3975 = _965[110:105];
    assign _3974 = _959[110:105];
    assign _3973 = _474[110:105];
    always @* begin
        case (f_winner)
        0:
            _3977 <= _3973;
        1:
            _3977 <= _3974;
        2:
            _3977 <= _3975;
        default:
            _3977 <= _3976;
        endcase
    end
    assign _3978 = _3977 == _1473;
    assign _3979 = ~ _3978;
    assign _6022 = _3979 ? _1344 : f_beat;
    assign _6017 = f_policy == _1490;
    assign _6019 = _6017 ? _1344 : f_beat;
    assign _2869 = f_changed_all & f_watch;
    assign _2871 = _2869 == _1498;
    assign _2872 = ~ _2871;
    assign _2867 = ~ _1465;
    assign _2868 = f_in_eval & _2867;
    assign f_unexp_now = _2868 & _2872;
    assign _3987 = ~ f_amb_now;
    assign _3988 = _2866 & _3987;
    assign _3990 = _3988 ? _2726 : _3986;
    assign _3991 = _1465 ? _3986 : _3990;
    assign _3986 = f_act_en ? _1336 : _2864;
    assign _3984 = _458 == _1490;
    assign _3992 = _3984 ? _3991 : _3986;
    assign _152 = _3992;
    always @(posedge _436) begin
        if (_434)
            _2864 <= _1336;
        else
            _2864 <= _152;
    end
    assign _2865 = ~ _2864;
    assign _6011 = { _1351,
                     _5903 };
    assign _6007 = 16'b0000000000000001;
    assign _6008 = f_clk0 + _6007;
    assign _6004 = f_clk0 == _1333;
    assign _6005 = ~ _6004;
    assign _6006 = f_tick & _6005;
    assign _6009 = _6006 ? _6008 : f_clk0;
    assign _5889 = _570[26:24];
    assign _5887 = _971[93:91];
    assign _5886 = _965[93:91];
    assign _5885 = _959[93:91];
    assign _5884 = _474[93:91];
    assign _1269 = f_chgmask2 & f_multi_eff;
    assign _1271 = _1269 == _1498;
    assign _1262 = _1214 == _1333;
    assign _1258 = _1214 == _1448;
    assign _1259 = _1258 & _1239;
    assign _1256 = _1150 == _1210;
    assign _1260 = _1256 | _1259;
    assign _1263 = _1149 ? _1262 : _1260;
    assign _1253 = _929[3:0];
    assign _1255 = _1253 == _2267;
    assign _1264 = _1255 | _1263;
    assign _1251 = _1214 == _1333;
    assign _1247 = _1214 == _1448;
    assign _1248 = _1247 & _1239;
    assign _1245 = _1150 == _1210;
    assign _1249 = _1245 | _1248;
    assign _1252 = _1149 ? _1251 : _1249;
    assign _1243 = _1201 == _1333;
    assign _1238 = { _1351,
                     f_adjage2 };
    assign _1239 = _1147 < _1238;
    assign _1233 = _1201 == _1448;
    assign _1240 = _1233 & _1239;
    assign _1231 = _1150 == _1198;
    assign _1241 = _1231 | _1240;
    assign _1244 = _1149 ? _1243 : _1241;
    assign _1230 = _965[104:103];
    always @* begin
        case (_1230)
        0:
            _1265 <= vdd;
        1:
            _1265 <= _1244;
        2:
            _1265 <= _1252;
        default:
            _1265 <= _1264;
        endcase
    end
    assign _1229 = ~ _902;
    assign _1266 = _1229 | _1265;
    assign _1222 = _965[62:62];
    assign _1221 = _1219 == _2267;
    assign _1223 = _1221 & _1222;
    assign _1224 = _1223 & f_tx_last;
    assign _1225 = ~ _1224;
    assign _1219 = _965[61:58];
    always @* begin
        case (_1219)
        0:
            _1226 <= _1225;
        1:
            _1226 <= _828;
        2:
            _1226 <= _832;
        3:
            _1226 <= _836;
        4:
            _1226 <= f_tx_empty;
        5:
            _1226 <= _840;
        6:
            _1226 <= f_flag6;
        7:
            _1226 <= _858;
        8:
            _1226 <= _863;
        9:
            _1226 <= _866;
        10:
            _1226 <= _869;
        11:
            _1226 <= _872;
        12:
            _1226 <= _877;
        13:
            _1226 <= _880;
        14:
            _1226 <= _891;
        default:
            _1226 <= _894;
        endcase
    end
    assign _1227 = _1226 ^ _1222;
    assign _1214 = _965[57:42];
    assign _1216 = _1214 == _1333;
    assign _1205 = _1151[57:42];
    assign _1206 = { gnd,
                     _1205 };
    assign _1207 = _1206 + _1194;
    always @(posedge _436) begin
        if (_434)
            _1210 <= _1403;
        else
            _1210 <= _1207;
    end
    assign _1211 = _1210 < _1150;
    assign _1212 = ~ _1211;
    assign _1201 = _965[41:26];
    assign _1203 = _1201 == _1448;
    assign _1194 = { _1387,
                     _1193 };
    assign _1152 = _1151[41:26];
    assign _1153 = { gnd,
                     _1152 };
    assign _1195 = _1153 + _1194;
    always @(posedge _436) begin
        if (_434)
            _1198 <= _1403;
        else
            _1198 <= _1195;
    end
    assign _1150 = { gnd,
                     _1147 };
    assign _1199 = _1150 < _1198;
    assign _1200 = ~ _1199;
    assign _1204 = _1200 | _1203;
    assign _1213 = _1204 & _1212;
    assign _1146 = _965[25:24];
    always @* begin
        case (_1146)
        0:
            _1147 <= f_clk0;
        1:
            _1147 <= _517;
        2:
            _1147 <= _520;
        default:
            _1147 <= _520;
        endcase
    end
    assign _1149 = _1147 == _1333;
    assign _1217 = _1149 ? _1216 : _1213;
    assign _1140 = f_changed_all & f_chgmask2;
    assign _1142 = _1140 == _1498;
    assign _1143 = ~ _1142;
    assign _1139 = f_chgmask2 == _1498;
    assign _1144 = _1139 | _1143;
    assign _1133 = _965[7:0];
    assign _1131 = _965[15:8];
    assign _1132 = _481 ^ _1131;
    assign _1134 = _1132 & _1133;
    assign _1136 = _1134 == _1498;
    assign _1137 = f_valid2 & _1136;
    assign _1145 = _1137 & _1144;
    assign _1218 = _1145 & _1217;
    assign _1228 = _1218 & _1227;
    assign _1267 = _1228 & _1266;
    assign _1268 = f_in_eval & _1267;
    assign _1272 = _1268 & _1271;
    assign f_fire2 = _1272 & _986;
    assign _1276 = f_fire2 ? _1490 : _2878;
    assign f_policy = _570[59:58];
    assign _985 = f_policy == _1489;
    assign f_valid3 = _971[111:111];
    assign _975 = f_valid3 ? f_chgmask3 : _1498;
    assign f_valid2 = _965[111:111];
    assign _969 = f_valid2 ? f_chgmask2 : _1498;
    assign _963 = f_valid1 ? f_chgmask1 : _1498;
    assign _957 = f_valid0 ? f_chgmask0 : _1498;
    assign _958 = f_watch | _957;
    assign _964 = _958 | _963;
    assign _970 = _964 | _969;
    assign f_relevant = _970 | _975;
    assign _977 = f_multi_eff & f_relevant;
    assign _979 = _977 == _1498;
    assign _980 = ~ _979;
    assign f_amb_now = f_in_eval & _980;
    assign _982 = ~ f_amb_now;
    assign _986 = _982 | _985;
    assign _949 = f_changed & f_chg_now;
    assign _3997 = f_changed & f_chg_now;
    assign _3998 = _948 | _3997;
    assign _3994 = _458 == _1490;
    assign _3996 = _3994 ? _1498 : _948;
    assign _3993 = _458 == _1489;
    assign _3999 = _3993 ? _3998 : _3996;
    assign _4001 = _2804 ? _1498 : _3999;
    assign _153 = _4001;
    always @(posedge _436) begin
        if (_434)
            _948 <= _1498;
        else
            _948 <= _153;
    end
    assign f_multi_eff = _948 | _949;
    assign _1126 = f_chgmask1 & f_multi_eff;
    assign _1128 = _1126 == _1498;
    assign _1119 = _1071 == _1333;
    assign _1115 = _1071 == _1448;
    assign _1116 = _1115 & _1096;
    assign _1113 = _1007 == _1067;
    assign _1117 = _1113 | _1116;
    assign _1120 = _1006 ? _1119 : _1117;
    assign _928 = 16'b1010110011100001;
    assign _4006 = _929[10:10];
    assign _4005 = _929[12:12];
    assign _4007 = _4005 ^ _4006;
    assign _4004 = _929[13:13];
    assign _4008 = _4004 ^ _4007;
    assign _4003 = _929[15:15];
    assign _4009 = _4003 ^ _4008;
    assign _4002 = _929[14:0];
    assign _4010 = { _4002,
                     _4009 };
    assign _154 = _4010;
    always @(posedge _436) begin
        if (_434)
            _929 <= _928;
        else
            _929 <= _154;
    end
    assign _1110 = _929[3:0];
    assign _1112 = _1110 == _2267;
    assign _1121 = _1112 | _1120;
    assign _1108 = _1071 == _1333;
    assign _1104 = _1071 == _1448;
    assign _1105 = _1104 & _1096;
    assign _1102 = _1007 == _1067;
    assign _1106 = _1102 | _1105;
    assign _1109 = _1006 ? _1108 : _1106;
    assign _1100 = _1058 == _1333;
    assign _1095 = { _1351,
                     f_adjage1 };
    assign _1096 = _1004 < _1095;
    assign _1090 = _1058 == _1448;
    assign _1097 = _1090 & _1096;
    assign _1088 = _1007 == _1055;
    assign _1098 = _1088 | _1097;
    assign _1101 = _1006 ? _1100 : _1098;
    assign _1087 = _959[104:103];
    always @* begin
        case (_1087)
        0:
            _1122 <= vdd;
        1:
            _1122 <= _1101;
        2:
            _1122 <= _1109;
        default:
            _1122 <= _1121;
        endcase
    end
    assign _156 = host_role;
    assign _4011 = _2804 ? _156 : _900;
    assign _157 = _4011;
    always @(posedge _436) begin
        if (_434)
            _900 <= _3680;
        else
            _900 <= _157;
    end
    assign _902 = _900 == _1490;
    assign _1086 = ~ _902;
    assign _1123 = _1086 | _1122;
    assign _4015 = _2502 ? _2726 : _4013;
    assign _4013 = _2468 ? _2726 : _894;
    assign _4016 = _1747 ? _4015 : _4013;
    assign _4018 = _2453 ? _1336 : _4016;
    assign _4020 = _2451 ? _1336 : _4018;
    assign _158 = _4020;
    always @(posedge _436) begin
        if (_434)
            _894 <= _1336;
        else
            _894 <= _158;
    end
    assign _4518 = _4039[7:0];
    assign _4519 = _4518 == _4317;
    assign _4484 = _4039[7:0];
    assign _4485 = _4484 + _4317;
    assign _4486 = { _1498,
                     _4485 };
    assign _4480 = 16'b1010000000000001;
    assign _4478 = _4472[15:1];
    assign _4479 = { _1336,
                     _4478 };
    assign _4481 = _4479 ^ _4480;
    assign _4475 = _4472[15:1];
    assign _4476 = { _1336,
                     _4475 };
    assign _4468 = _4462[15:1];
    assign _4469 = { _1336,
                     _4468 };
    assign _4471 = _4469 ^ _4480;
    assign _4465 = _4462[15:1];
    assign _4466 = { _1336,
                     _4465 };
    assign _4458 = _4452[15:1];
    assign _4459 = { _1336,
                     _4458 };
    assign _4461 = _4459 ^ _4480;
    assign _4455 = _4452[15:1];
    assign _4456 = { _1336,
                     _4455 };
    assign _4448 = _4442[15:1];
    assign _4449 = { _1336,
                     _4448 };
    assign _4451 = _4449 ^ _4480;
    assign _4445 = _4442[15:1];
    assign _4446 = { _1336,
                     _4445 };
    assign _4438 = _4432[15:1];
    assign _4439 = { _1336,
                     _4438 };
    assign _4441 = _4439 ^ _4480;
    assign _4435 = _4432[15:1];
    assign _4436 = { _1336,
                     _4435 };
    assign _4428 = _4422[15:1];
    assign _4429 = { _1336,
                     _4428 };
    assign _4431 = _4429 ^ _4480;
    assign _4425 = _4422[15:1];
    assign _4426 = { _1336,
                     _4425 };
    assign _4418 = _4412[15:1];
    assign _4419 = { _1336,
                     _4418 };
    assign _4421 = _4419 ^ _4480;
    assign _4415 = _4412[15:1];
    assign _4416 = { _1336,
                     _4415 };
    assign _4408 = _4402[15:1];
    assign _4409 = { _1336,
                     _4408 };
    assign _4411 = _4409 ^ _4480;
    assign _4405 = _4402[15:1];
    assign _4406 = { _1336,
                     _4405 };
    assign _4401 = { _1498,
                     _4317 };
    assign _4402 = _4039 ^ _4401;
    assign _4403 = _4402[0:0];
    assign _4412 = _4403 ? _4411 : _4406;
    assign _4413 = _4412[0:0];
    assign _4422 = _4413 ? _4421 : _4416;
    assign _4423 = _4422[0:0];
    assign _4432 = _4423 ? _4431 : _4426;
    assign _4433 = _4432[0:0];
    assign _4442 = _4433 ? _4441 : _4436;
    assign _4443 = _4442[0:0];
    assign _4452 = _4443 ? _4451 : _4446;
    assign _4453 = _4452[0:0];
    assign _4462 = _4453 ? _4461 : _4456;
    assign _4463 = _4462[0:0];
    assign _4472 = _4463 ? _4471 : _4466;
    assign _4473 = _4472[0:0];
    assign _4482 = _4473 ? _4481 : _4476;
    assign _4396 = 8'b00000111;
    assign _4393 = _4388[6:0];
    assign _4395 = { _4393,
                     _1336 };
    assign _4397 = _4395 ^ _4396;
    assign _4390 = _4388[6:0];
    assign _4392 = { _4390,
                     _1336 };
    assign _4383 = _4378[6:0];
    assign _4385 = { _4383,
                     _1336 };
    assign _4387 = _4385 ^ _4396;
    assign _4380 = _4378[6:0];
    assign _4382 = { _4380,
                     _1336 };
    assign _4373 = _4368[6:0];
    assign _4375 = { _4373,
                     _1336 };
    assign _4377 = _4375 ^ _4396;
    assign _4370 = _4368[6:0];
    assign _4372 = { _4370,
                     _1336 };
    assign _4363 = _4358[6:0];
    assign _4365 = { _4363,
                     _1336 };
    assign _4367 = _4365 ^ _4396;
    assign _4360 = _4358[6:0];
    assign _4362 = { _4360,
                     _1336 };
    assign _4353 = _4348[6:0];
    assign _4355 = { _4353,
                     _1336 };
    assign _4357 = _4355 ^ _4396;
    assign _4350 = _4348[6:0];
    assign _4352 = { _4350,
                     _1336 };
    assign _4343 = _4338[6:0];
    assign _4345 = { _4343,
                     _1336 };
    assign _4347 = _4345 ^ _4396;
    assign _4340 = _4338[6:0];
    assign _4342 = { _4340,
                     _1336 };
    assign _4333 = _4328[6:0];
    assign _4335 = { _4333,
                     _1336 };
    assign _4337 = _4335 ^ _4396;
    assign _4330 = _4328[6:0];
    assign _4332 = { _4330,
                     _1336 };
    assign _4323 = _4318[6:0];
    assign _4325 = { _4323,
                     _1336 };
    assign _4327 = _4325 ^ _4396;
    assign _4320 = _4318[6:0];
    assign _4322 = { _4320,
                     _1336 };
    always @(posedge _436) begin
        if (_434)
            _4316 <= _1498;
        else
            _4316 <= _4313;
    end
    assign _4042 = _164[2:2];
    assign _4317 = _4042 ? _4316 : f_eng_d;
    assign _4041 = _4039[7:0];
    assign _4318 = _4041 ^ _4317;
    assign _4319 = _4318[7:7];
    assign _4328 = _4319 ? _4327 : _4322;
    assign _4329 = _4328[7:7];
    assign _4338 = _4329 ? _4337 : _4332;
    assign _4339 = _4338[7:7];
    assign _4348 = _4339 ? _4347 : _4342;
    assign _4349 = _4348[7:7];
    assign _4358 = _4349 ? _4357 : _4352;
    assign _4359 = _4358[7:7];
    assign _4368 = _4359 ? _4367 : _4362;
    assign _4369 = _4368[7:7];
    assign _4378 = _4369 ? _4377 : _4372;
    assign _4379 = _4378[7:7];
    assign _4388 = _4379 ? _4387 : _4382;
    assign _4389 = _4388[7:7];
    assign _4398 = _4389 ? _4397 : _4392;
    assign _4399 = { _1498,
                     _4398 };
    assign _4035 = _4021 == _1490;
    assign _4038 = _4035 ? _1333 : _1448;
    assign _4490 = _4021 == _3680;
    assign _4492 = _4490 ? _1448 : _4038;
    assign _4488 = _4030 ? _4487 : _2359;
    assign _4493 = _4024 ? _4492 : _4488;
    assign _159 = _4493;
    always @(posedge _436) begin
        if (_434)
            _2359 <= _1448;
        else
            _2359 <= _159;
    end
    assign _4509 = _4030 ? _1336 : _4033;
    assign _4505 = f_w_rx_pin[2:2];
    assign _4503 = f_w_rx_op == _3680;
    assign _4504 = _1465 & _4503;
    assign _4506 = _4504 & _4505;
    assign _4501 = _4500 | _233;
    assign _4507 = _4501 | _4506;
    assign _4511 = _4507 ? _2726 : _4509;
    assign _4513 = _4024 ? _1336 : _4511;
    assign _160 = _4513;
    always @(posedge _436) begin
        if (_434)
            _4033 <= _1336;
        else
            _4033 <= _160;
    end
    assign _4039 = _4033 ? _4038 : _2359;
    always @* begin
        case (_4021)
        0:
            _4487 <= _4039;
        1:
            _4487 <= _4399;
        2:
            _4487 <= _4482;
        default:
            _4487 <= _4486;
        endcase
    end
    assign _4517 = _4487 == _1448;
    assign _4515 = _4021 == _2878;
    assign _4520 = _4515 ? _4519 : _4517;
    assign _4026 = f_act_en & _2687;
    always @(posedge _436) begin
        if (_434)
            _4029 <= _1336;
        else
            _4029 <= _4026;
    end
    assign _4025 = _164[2:2];
    assign _4030 = _4025 ? _4029 : f_eng_push;
    assign _4521 = _4030 ? _4520 : _890;
    assign _4021 = _164[1:0];
    assign _4023 = _4021 == _3680;
    assign _4024 = _2804 | _4023;
    assign _4523 = _4024 ? _1336 : _4521;
    assign _161 = _4523;
    always @(posedge _436) begin
        if (_434)
            _890 <= _1336;
        else
            _890 <= _161;
    end
    assign _4530 = _4529 ^ _168;
    assign _4531 = _4530 & _166;
    assign _4533 = _4531 == _1448;
    assign _4524 = ~ _302;
    assign _4534 = _4524 & _4533;
    assign _4536 = _4534 ? _2726 : _887;
    assign _4537 = _1756 ? _4536 : _887;
    assign _4538 = _2502 ? _887 : _4537;
    assign _4539 = _1747 ? _4538 : _887;
    assign _4541 = _2453 ? _1336 : _4539;
    assign _4543 = _2451 ? _1336 : _4541;
    assign _162 = _4543;
    always @(posedge _436) begin
        if (_434)
            _887 <= _1336;
        else
            _887 <= _162;
    end
    assign _164 = host_crc_cfg;
    assign _881 = _164[1:0];
    assign _883 = _881 == _3680;
    assign _884 = ~ _883;
    assign _891 = _884 ? _890 : _887;
    assign _166 = host_lane1_sync_mask;
    assign _168 = host_lane1_sync;
    assign _4581 = g_crc[31:16];
    assign _4582 = _4581 ^ _168;
    assign _4583 = _4582 & _166;
    assign _4585 = _4583 == _1448;
    assign _4556 = _2493 == _4555;
    assign _4557 = ~ _4556;
    assign _4559 = _4550 ? _4558 : g_crc_bad;
    assign _4560 = _1756 ? _4559 : g_crc_bad;
    assign _4561 = _2502 ? g_crc_bad : _4560;
    assign _4562 = _1747 ? _4561 : g_crc_bad;
    assign _4564 = _2453 ? _1336 : _4562;
    assign _169 = _4564;
    always @(posedge _436) begin
        if (_434)
            g_crc_bad <= _1336;
        else
            g_crc_bad <= _169;
    end
    assign _4558 = g_crc_bad | _4557;
    assign _4575 = ~ _4558;
    assign _4573 = 6'b000001;
    assign _4574 = g_left == _4573;
    assign _4576 = _4574 ? _4575 : _880;
    assign _4577 = _4550 ? _4576 : _880;
    assign _4578 = _1756 ? _4577 : _880;
    assign _4579 = _2502 ? _880 : _4578;
    assign _4580 = _1747 ? _4579 : _880;
    assign _4568 = ~ _2451;
    assign _4566 = ~ _2453;
    assign _4565 = g_rx_push & _302;
    assign _4567 = _4565 & _4566;
    assign _4569 = _4567 & _4568;
    assign _170 = _4569;
    always @(posedge _436) begin
        if (_434)
            g_resid_chk <= _1336;
        else
            g_resid_chk <= _170;
    end
    assign _4586 = g_resid_chk ? _4585 : _4580;
    assign _4588 = _2453 ? _1336 : _4586;
    assign _4590 = _2451 ? _1336 : _4588;
    assign _171 = _4590;
    always @(posedge _436) begin
        if (_434)
            _880 <= _1336;
        else
            _880 <= _171;
    end
    assign _4594 = _2441 ? _2726 : _4592;
    assign _4592 = _2407 ? _2726 : _872;
    assign _4595 = _2063 ? _4594 : _4592;
    assign _4597 = _2392 ? _1336 : _4595;
    assign _4599 = _2390 ? _1336 : _4597;
    assign _172 = _4599;
    always @(posedge _436) begin
        if (_434)
            _872 <= _1336;
        else
            _872 <= _172;
    end
    assign _4606 = _4605 ^ _177;
    assign _4607 = _4606 & _175;
    assign _4609 = _4607 == _1448;
    assign _4600 = ~ _367;
    assign _4610 = _4600 & _4609;
    assign _4612 = _4610 ? _2726 : _869;
    assign _4613 = _2072 ? _4612 : _869;
    assign _4614 = _2441 ? _869 : _4613;
    assign _4615 = _2063 ? _4614 : _869;
    assign _4617 = _2392 ? _1336 : _4615;
    assign _4619 = _2390 ? _1336 : _4617;
    assign _173 = _4619;
    always @(posedge _436) begin
        if (_434)
            _869 <= _1336;
        else
            _869 <= _173;
    end
    assign _175 = host_lane0_sync_mask;
    assign _177 = host_lane0_sync;
    assign _4657 = g_crc_0[31:16];
    assign _4658 = _4657 ^ _177;
    assign _4659 = _4658 & _175;
    assign _4661 = _4659 == _1448;
    assign _4632 = _2432 == _4631;
    assign _4633 = ~ _4632;
    assign _4635 = _4626 ? _4634 : g_crc_bad_0;
    assign _4636 = _2072 ? _4635 : g_crc_bad_0;
    assign _4637 = _2441 ? g_crc_bad_0 : _4636;
    assign _4638 = _2063 ? _4637 : g_crc_bad_0;
    assign _4640 = _2392 ? _1336 : _4638;
    assign _178 = _4640;
    always @(posedge _436) begin
        if (_434)
            g_crc_bad_0 <= _1336;
        else
            g_crc_bad_0 <= _178;
    end
    assign _4634 = g_crc_bad_0 | _4633;
    assign _4651 = ~ _4634;
    assign _4650 = g_left_0 == _4573;
    assign _4652 = _4650 ? _4651 : _866;
    assign _4653 = _4626 ? _4652 : _866;
    assign _4654 = _2072 ? _4653 : _866;
    assign _4655 = _2441 ? _866 : _4654;
    assign _4656 = _2063 ? _4655 : _866;
    assign _4644 = ~ _2390;
    assign _4642 = ~ _2392;
    assign _4641 = g_rx_push_0 & _367;
    assign _4643 = _4641 & _4642;
    assign _4645 = _4643 & _4644;
    assign _179 = _4645;
    always @(posedge _436) begin
        if (_434)
            g_resid_chk_0 <= _1336;
        else
            g_resid_chk_0 <= _179;
    end
    assign _4662 = g_resid_chk_0 ? _4661 : _4656;
    assign _4664 = _2392 ? _1336 : _4662;
    assign _4666 = _2390 ? _1336 : _4664;
    assign _180 = _4666;
    always @(posedge _436) begin
        if (_434)
            _866 <= _1336;
        else
            _866 <= _180;
    end
    assign _182 = host_match_addr;
    assign _857 = _182[6:0];
    assign _856 = f_rx_sr[7:1];
    assign _858 = _856 == _857;
    assign _854 = f_rx_sr[7:7];
    assign _852 = f_rx_sr[6:6];
    assign _850 = f_rx_sr[5:5];
    assign _848 = f_rx_sr[4:4];
    assign _846 = f_rx_sr[3:3];
    assign _844 = f_rx_sr[2:2];
    assign _842 = f_rx_sr[1:1];
    assign _841 = f_rx_sr[0:0];
    assign _843 = _841 ^ _842;
    assign _845 = _843 ^ _844;
    assign _847 = _845 ^ _846;
    assign _849 = _847 ^ _848;
    assign _851 = _849 ^ _850;
    assign _853 = _851 ^ _852;
    assign f_flag6 = _853 ^ _854;
    assign _839 = 6'b100000;
    assign _4704 = f_rx_used + _4573;
    assign _4702 = f_rx_used - _4573;
    assign _4705 = _3466 ? _4704 : _4702;
    assign _4698 = f_rx_rc - _4573;
    assign _4699 = _3480 ? _4698 : f_rx_rc;
    assign _4694 = ~ _233;
    assign _4688 = ~ f_eng_push;
    assign _4689 = _4500 & _4688;
    assign _4677 = _4500 & f_eng_push;
    assign _4676 = _4675 | _4500;
    assign _4678 = _2627 ? _4677 : _4676;
    assign _4671 = ~ _2627;
    assign _4672 = _4671 & _4500;
    assign _4679 = f_eng_wait ? _4678 : _4672;
    assign _4668 = ~ f_eng_push;
    assign _4667 = ~ f_eng_wait;
    assign _4669 = _4667 & _4668;
    assign _4670 = _233 | _4669;
    assign _4681 = _4670 ? _1336 : _4679;
    assign _183 = _4681;
    always @(posedge _436) begin
        if (_434)
            _4675 <= _1336;
        else
            _4675 <= _183;
    end
    assign _4690 = _4675 | _4689;
    assign _4687 = f_eng_wait & _2627;
    assign _4691 = _4687 & _4690;
    assign _4684 = ~ f_eng_push;
    assign _4685 = _4684 | _2627;
    assign _4496 = f_w_rx_pin[1:1];
    assign _4494 = ~ f_entry_now;
    assign _4495 = _2600 & _4494;
    assign _4497 = _4495 & _4496;
    always @(posedge _436) begin
        if (_434)
            _4500 <= _1336;
        else
            _4500 <= _4497;
    end
    assign _4682 = ~ f_eng_wait;
    assign _4683 = _4682 & _4500;
    assign _4686 = _4683 & _4685;
    assign _4692 = _4686 | _4691;
    assign _184 = _4692;
    assign _4695 = _184 & _4694;
    assign _4693 = ~ _231;
    assign _4696 = _4693 | _4695;
    assign _4707 = _4696 ? _4706 : _4699;
    always @(posedge _436) begin
        if (_434)
            _4710 <= _1472;
        else
            _4710 <= _4707;
    end
    assign f_rx_rc = _4710;
    assign _3462 = f_rx_rc == _1472;
    assign _3479 = ~ _3462;
    assign _187 = host_rx_pop;
    assign _3480 = _187 & _3479;
    assign _3465 = ~ _233;
    assign _3463 = ~ _840;
    assign _4717 = ~ _4716;
    assign _4713 = f_eng_wait | f_eng_push;
    assign _4711 = _2547 | _2550;
    assign _4712 = _2515 | _4711;
    assign _4714 = _4712 | _4713;
    assign _4718 = _4714 & _4717;
    assign f_rx_push = _4718;
    assign _3464 = f_rx_push & _3463;
    assign _3466 = _3464 & _3465;
    assign _4700 = _3466 ^ _3480;
    assign _4706 = _4700 ? _4705 : f_rx_used;
    assign _4719 = _233 ? _4699 : _4706;
    always @(posedge _436) begin
        if (_434)
            _4722 <= _1472;
        else
            _4722 <= _4719;
    end
    assign f_rx_used = _4722;
    assign _840 = f_rx_used == _839;
    assign _836 = f_rx_sr[0:0];
    assign _4742 = f_tx_sr[7:1];
    assign _4743 = { vdd,
                     _4742 };
    assign _4738 = f_tx_sr[7:4];
    assign _4739 = { _2191,
                     _4738 };
    assign _4735 = f_tx_sr[7:2];
    assign _4736 = { _2878,
                     _4735 };
    assign _4732 = f_tx_sr[7:1];
    assign _4733 = { vdd,
                     _4732 };
    assign _3738 = f_w_rx_pin[1:0];
    assign _3736 = f_w_rx_op == _3680;
    assign _3739 = _3736 ? _3738 : _3680;
    always @* begin
        case (_3739)
        0:
            _4741 <= _4733;
        1:
            _4741 <= _4736;
        2:
            _4741 <= _4739;
        default:
            _4741 <= _1496;
        endcase
    end
    assign _4744 = f_entry_now ? _4743 : _4741;
    assign _4730 = _4313[7:7];
    assign _4729 = _4313[6:6];
    assign _4728 = _4313[5:5];
    assign _4727 = _4313[4:4];
    assign _4726 = _4313[3:3];
    assign _4725 = _4313[2:2];
    assign _4724 = _4313[1:1];
    assign _4723 = _4313[0:0];
    assign _4731 = { _4723,
                     _4724,
                     _4725,
                     _4726,
                     _4727,
                     _4728,
                     _4729,
                     _4730 };
    assign _4313 = f_tx_empty ? _1496 : _4311;
    always @* begin
        case (f_a_tx_op)
        0:
            _4745 <= f_tx_sr;
        1:
            _4745 <= _4313;
        2:
            _4745 <= _4731;
        default:
            _4745 <= _4744;
        endcase
    end
    assign _4746 = f_act_en ? _4745 : f_tx_sr;
    assign _190 = _4746;
    always @(posedge _436) begin
        if (_434)
            f_tx_sr <= _1498;
        else
            f_tx_sr <= _190;
    end
    assign _832 = f_tx_sr[0:0];
    assign _192 = host_cnt_b;
    assign _4757 = _826 + _2540;
    assign _194 = host_cnt_a;
    assign _196 = host_cnt_updown;
    assign _4758 = _196 ? _4757 : _194;
    assign _4755 = _826 - _2540;
    assign _4752 = _570[30:29];
    assign _4750 = _971[99:98];
    assign _4749 = _965[99:98];
    assign _4748 = _959[99:98];
    assign _4747 = _474[99:98];
    always @* begin
        case (f_winner)
        0:
            _4751 <= _4747;
        1:
            _4751 <= _4748;
        2:
            _4751 <= _4749;
        default:
            _4751 <= _4750;
        endcase
    end
    assign _4753 = f_entry_now ? _4752 : _4751;
    always @* begin
        case (_4753)
        0:
            _4759 <= _826;
        1:
            _4759 <= _4755;
        2:
            _4759 <= _4758;
        default:
            _4759 <= _192;
        endcase
    end
    assign _4760 = f_act_en ? _4759 : _826;
    assign _197 = _4760;
    always @(posedge _436) begin
        if (_434)
            _826 <= _1498;
        else
            _826 <= _197;
    end
    assign _828 = _826 == _1498;
    assign f_tx_head_mark = _4310[8:8];
    assign _5868 = _411 + _4573;
    assign _5866 = _411 - _4573;
    assign _5869 = _4116 ? _5868 : _5866;
    assign _2517 = _411 == _839;
    assign _4115 = ~ _2517;
    assign _4112 = ~ _409;
    assign _199 = host_tx_push;
    assign _4113 = _199 & _4112;
    assign _2513 = _389 & _405;
    assign _2514 = ~ _2513;
    assign _2145 = ~ g_rx_push_0;
    assign _2139 = g_bitpos_0 + _2442;
    assign _2134 = ~ _2071;
    assign g_tx_bit = _2124 & _2132;
    assign _2135 = g_tx_bit & _2134;
    assign _2136 = _2135 & g_data_left_0;
    assign _2137 = _2096 | _2136;
    assign _2140 = _2137 ? _2139 : g_bitpos_0;
    assign _2142 = _2140 == _1344;
    assign _2143 = ~ _2142;
    assign _2108 = _2107 & _405;
    assign _2144 = _2108 & _2143;
    assign _2146 = _2144 & _2145;
    always @(posedge _436) begin
        if (_434)
            _2149 <= _1336;
        else
            _2149 <= _2146;
    end
    assign _2101 = g_bitpos_0 == _2769;
    assign _2092 = g_cnt_0[5:0];
    assign _2093 = _2092 < _215;
    assign _2094 = ~ _2093;
    assign _2088 = g_cnt_0[15:6];
    assign _2090 = _2088 == _1348;
    assign _2091 = ~ _2090;
    assign _2095 = _2091 | _2094;
    assign _5855 = ~ _401;
    assign _5856 = _405 & _5855;
    assign _5857 = _5856 | _2110;
    assign _5860 = _5857 ? _1489 : _1490;
    assign _5848 = ~ _2132;
    assign _5849 = _2124 & _5848;
    assign _5850 = _863 | _5849;
    assign _5851 = _5850 | _5840;
    assign _5853 = _5851 ? _1490 : _5847;
    assign _5834 = g_run_0 + _2442;
    assign _5831 = g_run_0 + _2442;
    assign _5827 = vdd == g_last_0;
    assign _5825 = g_run_0 == _1344;
    assign _5826 = ~ _5825;
    assign _5828 = _5826 & _5827;
    assign _5832 = _5828 ? _5831 : _2442;
    assign _5823 = _381 == _1490;
    assign _5835 = _5823 ? _5834 : _5832;
    assign _5836 = _5835 == _207;
    assign _5817 = g_run_0 + _2442;
    assign _5813 = gnd == g_last_0;
    assign _5811 = g_run_0 == _1344;
    assign _5812 = ~ _5811;
    assign _5814 = _5812 & _5813;
    assign _5818 = _5814 ? _5817 : _2442;
    assign _5809 = _381 == _1490;
    assign _5820 = _5809 ? _1344 : _5818;
    assign _5821 = _5820 == _207;
    assign _5837 = _2432 ? _5836 : _5821;
    assign _5838 = _2066 & _5837;
    assign _5839 = ~ _5838;
    assign _5805 = g_left_0 == _4573;
    assign _5803 = g_left_0 == _1472;
    assign _5806 = _4626 ? _5805 : _5803;
    assign _5798 = g_cnt_0 + _6007;
    assign _5799 = _5798 == _2085;
    assign _5796 = g_cnt_0 == _2085;
    assign _5800 = _2087 ? _5799 : _5796;
    assign _5794 = ~ _2441;
    assign _5795 = _2063 & _5794;
    assign _5801 = _5795 & _5800;
    assign _5807 = _5801 & _5806;
    assign _5840 = _5807 & _5839;
    assign _5842 = _5840 ? _2878 : _5793;
    assign _5844 = _2441 ? _3680 : _5842;
    assign _5790 = _2132 ? _5788 : _2878;
    assign _5784 = _1906 & _1904;
    assign _5786 = _5784 ? _1490 : g_mode_0;
    assign _5788 = _2112 ? _1490 : _5786;
    assign _5791 = _2124 ? _5790 : _5788;
    assign _4791 = _2132 ? _4790 : _4763;
    assign _4792 = _2124 ? _4791 : _4763;
    assign _200 = _4792;
    always @(posedge _436) begin
        if (_434)
            _4763 <= _1336;
        else
            _4763 <= _200;
    end
    assign _4804 = ~ _4790;
    assign _4802 = ~ f_lane0_out;
    assign _4803 = _4790 ? f_lane0_out : _4802;
    always @* begin
        case (_399)
        0:
            _4805 <= _4790;
        1:
            _4805 <= _4803;
        2:
            _4805 <= _4804;
        default:
            _4805 <= _4790;
        endcase
    end
    assign _4806 = _2132 ? _4805 : _2726;
    assign _4807 = _2124 ? _4806 : f_lane0_out;
    assign _4799 = ~ _2123;
    assign _4796 = _399 == _1490;
    assign _4793 = ~ _405;
    assign _4794 = _1884 & _4793;
    assign _4797 = _4794 & _4796;
    assign _4798 = _4797 & _2062;
    assign _4800 = _4798 & _4799;
    assign _4808 = _4800 ? _4763 : _4807;
    assign _4810 = _2407 ? _2726 : _4808;
    assign _4812 = _2107 ? _2726 : _4810;
    assign _4814 = _2392 ? _2726 : _4812;
    assign _4816 = _2390 ? _2726 : _4814;
    assign _201 = _4816;
    always @(posedge _436) begin
        if (_434)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _201;
    end
    assign _2405 = _1897 == f_lane0_out;
    assign _2406 = ~ _2405;
    assign _2040 = _2034 == _1448;
    assign _2037 = _1955 == _2034;
    assign _2028 = _395[15:2];
    assign _2029 = { _3680,
                     _2028 };
    assign _2025 = _395[15:1];
    assign _2026 = { _1336,
                     _2025 };
    assign _2030 = _2026 + _2029;
    assign _2022 = _395[15:1];
    assign _2023 = { _1336,
                     _2022 };
    assign _2020 = _405 & _1908;
    assign _2031 = _2020 ? _2030 : _2023;
    always @(posedge _436) begin
        if (_434)
            _2034 <= _1448;
        else
            _2034 <= _2031;
    end
    assign _2035 = g_ph_0 == _2034;
    assign _2019 = ~ _2018;
    assign _2036 = _2019 & _2035;
    assign _2011 = ~ g_hoff_0;
    assign _1988 = _1985[17:0];
    assign _1984 = 19'b0000000000000000000;
    assign _1982 = _1922 + _1924;
    always @(posedge _436) begin
        if (_434)
            _1985 <= _1984;
        else
            _1985 <= _1982;
    end
    assign _1986 = _1985[18:18];
    assign _1987 = ~ _1986;
    assign _1989 = { _1987,
                     _1988 };
    assign _1980 = _1972[17:0];
    assign _1978 = _1972[18:18];
    assign _1979 = ~ _1978;
    assign _1981 = { _1979,
                     _1980 };
    assign _1990 = _1981 < _1989;
    assign _1975 = _1972[17:0];
    assign _1970 = ~ _1950;
    assign _1969 = ~ _1968;
    assign _1971 = _1969 & _1970;
    assign _1965 = { gnd,
                     g_ph_0 };
    assign _1958 = g_ph_0 == _1448;
    assign _1959 = { _1958,
                     _1958 };
    assign _1960 = { _1959,
                     _1959 };
    assign _1961 = { _1960,
                     _1960 };
    assign _1962 = { _1961,
                     _1961 };
    assign _1963 = { _1962,
                     _1958 };
    assign _1956 = { gnd,
                     _1955 };
    assign _1964 = _1956 | _1963;
    assign _1949 = ~ _1948;
    assign _5776 = ~ g_hoff_0;
    assign _5773 = _1906 & _1904;
    assign _5774 = _5773 & _1908;
    assign _5775 = _5774 ? _1948 : g_hoff_0;
    assign _2014 = _1998 < g_ph_0;
    assign _2015 = ~ _2014;
    assign _1955 = g_ph_0 - _6007;
    assign _5759 = g_ph_0 + _6007;
    assign _5760 = _2018 ? _5759 : g_ph_0;
    assign _5761 = _2012 ? _1955 : _5760;
    assign _5763 = _1911 ? _1448 : _5761;
    assign _5765 = _5763 + _6007;
    assign _4848 = _4844 == _1403;
    assign _4840 = { gnd,
                     _395 };
    always @(posedge _436) begin
        if (_434)
            _4843 <= _1403;
        else
            _4843 <= _4840;
    end
    assign _4835 = 17'b00000000000000001;
    assign _4834 = { gnd,
                     _395 };
    assign _4836 = _4834 - _4835;
    always @(posedge _436) begin
        if (_434)
            _4839 <= _1403;
        else
            _4839 <= _4836;
    end
    assign _203 = host_lane0_div_frac;
    assign _4852 = { gnd,
                     _203 };
    assign _4854 = _4853[7:0];
    assign _4855 = _4850 ? _4854 : _4825;
    assign _4856 = _4822 ? _4855 : _4825;
    assign _4858 = _2392 ? _1498 : _4856;
    assign _204 = _4858;
    always @(posedge _436) begin
        if (_434)
            _4825 <= _1498;
        else
            _4825 <= _204;
    end
    assign _4851 = { gnd,
                     _4825 };
    assign _4853 = _4851 + _4852;
    assign _4859 = _4853[8:8];
    assign _4860 = _4850 ? _4859 : g_extra;
    assign _4861 = _4822 ? _4860 : g_extra;
    assign _4863 = _2392 ? _1336 : _4861;
    assign _205 = _4863;
    always @(posedge _436) begin
        if (_434)
            g_extra <= _1336;
        else
            g_extra <= _205;
    end
    assign _4844 = g_extra ? _4843 : _4839;
    assign _4830 = { gnd,
                     g_ph_0 };
    assign _4845 = _4830 == _4844;
    assign _4828 = ~ _2018;
    assign _4827 = ~ _2012;
    assign _4829 = _4827 & _4828;
    assign _4846 = _4829 & _4845;
    assign _4849 = _1911 ? _4848 : _4846;
    assign _4826 = ~ _401;
    assign _4850 = _4826 & _4849;
    assign _5767 = _4850 ? _1448 : _5765;
    assign _4821 = ~ _401;
    assign _5756 = ~ _2174;
    assign _5749 = _2293 ? _2726 : _2288;
    assign _2699 = ~ _2698;
    assign _2692 = g_bitpos_0 == _1344;
    assign _207 = host_lane0_stuff_len;
    assign _5738 = g_run_0 + _2442;
    assign _5739 = _2432 ? _5738 : _1344;
    assign _5734 = g_run_0 + _2442;
    assign _5730 = _2432 == g_last_0;
    assign _5728 = g_run_0 == _1344;
    assign _5729 = ~ _5728;
    assign _5731 = _5729 & _5730;
    assign _5735 = _5731 ? _5734 : _2442;
    assign _5726 = _381 == _1490;
    assign _5740 = _5726 ? _5739 : _5735;
    assign _5741 = _2441 ? _5724 : _5740;
    assign _5720 = g_run_0 + _2442;
    assign _5721 = _4790 ? _5720 : _1344;
    assign _5716 = g_run_0 + _2442;
    assign _5712 = _4790 == g_last_0;
    assign _5710 = g_run_0 == _1344;
    assign _5711 = ~ _5710;
    assign _5713 = _5711 & _5712;
    assign _5717 = _5713 ? _5716 : _2442;
    assign _5708 = _381 == _1490;
    assign _5722 = _5708 ? _5721 : _5717;
    assign _4879 = _4878 ? _4876 : g_lim;
    assign _4880 = g_len_cap ? _4879 : g_lim;
    assign _208 = _4880;
    always @(posedge _436) begin
        if (_434)
            g_lim <= _1498;
        else
            g_lim <= _208;
    end
    assign _2084 = { _1498,
                     g_lim };
    assign _210 = host_lane0_frame_bits;
    assign _4604 = g_sr[14:0];
    assign _4605 = { _4604,
                     _2432 };
    assign _4881 = _2072 ? _4605 : g_sr;
    assign _4882 = _2441 ? g_sr : _4881;
    assign _4883 = _2063 ? _4882 : g_sr;
    assign _4885 = _2392 ? _1448 : _4883;
    assign _211 = _4885;
    always @(posedge _436) begin
        if (_434)
            g_sr <= _1448;
        else
            g_sr <= _211;
    end
    assign _4871 = g_sr[3:0];
    assign _213 = host_lane0_len_max;
    assign _4872 = _213 < _4871;
    assign _4873 = _4872 ? _213 : _4871;
    assign _4875 = { _1336,
                     _4873,
                     _1344 };
    assign _215 = host_lane0_skip;
    assign _4869 = { _3680,
                     _215 };
    assign _4876 = _4869 + _4875;
    assign _4877 = { _1498,
                     _4876 };
    assign _4878 = _4877 < _210;
    assign _4906 = _4878 ? _2726 : g_len_known;
    assign _4892 = g_cnt_0[5:0];
    assign _4893 = _4892 == _365;
    assign _4888 = g_cnt_0[15:6];
    assign _4890 = _4888 == _1348;
    assign _4886 = ~ _367;
    assign _217 = host_lane0_len_en;
    assign _4887 = _217 & _4886;
    assign _4891 = _4887 & _4890;
    assign _4894 = _4891 & _4893;
    assign _4896 = _4894 ? _2726 : g_len_cap;
    assign _4897 = _2087 ? _4896 : g_len_cap;
    assign _4898 = _2072 ? _4897 : g_len_cap;
    assign _4899 = _2441 ? g_len_cap : _4898;
    assign _4900 = _2063 ? _4899 : g_len_cap;
    assign _4902 = g_len_cap ? _1336 : _4900;
    assign _4904 = _2392 ? _1336 : _4902;
    assign _218 = _4904;
    always @(posedge _436) begin
        if (_434)
            g_len_cap <= _1336;
        else
            g_len_cap <= _218;
    end
    assign _4907 = g_len_cap ? _4906 : g_len_known;
    assign _4909 = _2392 ? _1336 : _4907;
    assign _219 = _4909;
    always @(posedge _436) begin
        if (_434)
            g_len_known <= _1336;
        else
            g_len_known <= _219;
    end
    assign _2085 = g_len_known ? _2084 : _210;
    assign _5700 = g_cnt_0 + _6007;
    assign _5701 = _2087 ? _5700 : _5698;
    assign _5702 = _2072 ? _5701 : _5698;
    assign _5675 = _2441 ? _5674 : _2432;
    assign _4787 = _4779[7:7];
    assign _4786 = _4779[6:6];
    assign _4785 = _4779[5:5];
    assign _4784 = _4779[4:4];
    assign _4783 = _4779[3:3];
    assign _4782 = _4779[2:2];
    assign _4781 = _4779[1:1];
    assign _4777 = _4769[7:7];
    assign _4776 = _4769[6:6];
    assign _4775 = _4769[5:5];
    assign _4774 = _4769[4:4];
    assign _4773 = _4769[3:3];
    assign _4772 = _4769[2:2];
    assign _4771 = _4769[1:1];
    assign _4913 = _2293 ? _2386 : _4912;
    assign _220 = _4913;
    always @(posedge _436) begin
        if (_434)
            _4912 <= _1498;
        else
            _4912 <= _220;
    end
    assign _221 = _4912;
    assign _4307 = _4119 == _3672;
    assign _4308 = _4116 & _4307;
    assign _4305 = 9'b000000000;
    always @(posedge _436) begin
        if (_434)
            _4309 <= _4305;
        else
            if (_4308)
                _4309 <= _4109;
    end
    assign _4301 = _4119 == _3666;
    assign _4302 = _4116 & _4301;
    always @(posedge _436) begin
        if (_434)
            _4303 <= _4305;
        else
            if (_4302)
                _4303 <= _4109;
    end
    assign _4295 = _4119 == _3660;
    assign _4296 = _4116 & _4295;
    always @(posedge _436) begin
        if (_434)
            _4297 <= _4305;
        else
            if (_4296)
                _4297 <= _4109;
    end
    assign _4289 = _4119 == _3654;
    assign _4290 = _4116 & _4289;
    always @(posedge _436) begin
        if (_434)
            _4291 <= _4305;
        else
            if (_4290)
                _4291 <= _4109;
    end
    assign _4283 = _4119 == _3648;
    assign _4284 = _4116 & _4283;
    always @(posedge _436) begin
        if (_434)
            _4285 <= _4305;
        else
            if (_4284)
                _4285 <= _4109;
    end
    assign _4277 = _4119 == _3642;
    assign _4278 = _4116 & _4277;
    always @(posedge _436) begin
        if (_434)
            _4279 <= _4305;
        else
            if (_4278)
                _4279 <= _4109;
    end
    assign _4271 = _4119 == _3636;
    assign _4272 = _4116 & _4271;
    always @(posedge _436) begin
        if (_434)
            _4273 <= _4305;
        else
            if (_4272)
                _4273 <= _4109;
    end
    assign _4265 = _4119 == _3630;
    assign _4266 = _4116 & _4265;
    always @(posedge _436) begin
        if (_434)
            _4267 <= _4305;
        else
            if (_4266)
                _4267 <= _4109;
    end
    assign _4259 = _4119 == _3624;
    assign _4260 = _4116 & _4259;
    always @(posedge _436) begin
        if (_434)
            _4261 <= _4305;
        else
            if (_4260)
                _4261 <= _4109;
    end
    assign _4253 = _4119 == _3618;
    assign _4254 = _4116 & _4253;
    always @(posedge _436) begin
        if (_434)
            _4255 <= _4305;
        else
            if (_4254)
                _4255 <= _4109;
    end
    assign _4247 = _4119 == _3612;
    assign _4248 = _4116 & _4247;
    always @(posedge _436) begin
        if (_434)
            _4249 <= _4305;
        else
            if (_4248)
                _4249 <= _4109;
    end
    assign _4241 = _4119 == _3606;
    assign _4242 = _4116 & _4241;
    always @(posedge _436) begin
        if (_434)
            _4243 <= _4305;
        else
            if (_4242)
                _4243 <= _4109;
    end
    assign _4235 = _4119 == _3600;
    assign _4236 = _4116 & _4235;
    always @(posedge _436) begin
        if (_434)
            _4237 <= _4305;
        else
            if (_4236)
                _4237 <= _4109;
    end
    assign _4229 = _4119 == _3594;
    assign _4230 = _4116 & _4229;
    always @(posedge _436) begin
        if (_434)
            _4231 <= _4305;
        else
            if (_4230)
                _4231 <= _4109;
    end
    assign _4223 = _4119 == _3588;
    assign _4224 = _4116 & _4223;
    always @(posedge _436) begin
        if (_434)
            _4225 <= _4305;
        else
            if (_4224)
                _4225 <= _4109;
    end
    assign _4217 = _4119 == _3582;
    assign _4218 = _4116 & _4217;
    always @(posedge _436) begin
        if (_434)
            _4219 <= _4305;
        else
            if (_4218)
                _4219 <= _4109;
    end
    assign _4211 = _4119 == _3576;
    assign _4212 = _4116 & _4211;
    always @(posedge _436) begin
        if (_434)
            _4213 <= _4305;
        else
            if (_4212)
                _4213 <= _4109;
    end
    assign _4205 = _4119 == _3570;
    assign _4206 = _4116 & _4205;
    always @(posedge _436) begin
        if (_434)
            _4207 <= _4305;
        else
            if (_4206)
                _4207 <= _4109;
    end
    assign _4199 = _4119 == _3564;
    assign _4200 = _4116 & _4199;
    always @(posedge _436) begin
        if (_434)
            _4201 <= _4305;
        else
            if (_4200)
                _4201 <= _4109;
    end
    assign _4193 = _4119 == _3558;
    assign _4194 = _4116 & _4193;
    always @(posedge _436) begin
        if (_434)
            _4195 <= _4305;
        else
            if (_4194)
                _4195 <= _4109;
    end
    assign _4187 = _4119 == _3552;
    assign _4188 = _4116 & _4187;
    always @(posedge _436) begin
        if (_434)
            _4189 <= _4305;
        else
            if (_4188)
                _4189 <= _4109;
    end
    assign _4181 = _4119 == _3546;
    assign _4182 = _4116 & _4181;
    always @(posedge _436) begin
        if (_434)
            _4183 <= _4305;
        else
            if (_4182)
                _4183 <= _4109;
    end
    assign _4175 = _4119 == _3540;
    assign _4176 = _4116 & _4175;
    always @(posedge _436) begin
        if (_434)
            _4177 <= _4305;
        else
            if (_4176)
                _4177 <= _4109;
    end
    assign _4169 = _4119 == _3534;
    assign _4170 = _4116 & _4169;
    always @(posedge _436) begin
        if (_434)
            _4171 <= _4305;
        else
            if (_4170)
                _4171 <= _4109;
    end
    assign _4163 = _4119 == _3528;
    assign _4164 = _4116 & _4163;
    always @(posedge _436) begin
        if (_434)
            _4165 <= _4305;
        else
            if (_4164)
                _4165 <= _4109;
    end
    assign _4157 = _4119 == _3522;
    assign _4158 = _4116 & _4157;
    always @(posedge _436) begin
        if (_434)
            _4159 <= _4305;
        else
            if (_4158)
                _4159 <= _4109;
    end
    assign _4151 = _4119 == _3516;
    assign _4152 = _4116 & _4151;
    always @(posedge _436) begin
        if (_434)
            _4153 <= _4305;
        else
            if (_4152)
                _4153 <= _4109;
    end
    assign _4145 = _4119 == _3510;
    assign _4146 = _4116 & _4145;
    always @(posedge _436) begin
        if (_434)
            _4147 <= _4305;
        else
            if (_4146)
                _4147 <= _4109;
    end
    assign _4139 = _4119 == _3504;
    assign _4140 = _4116 & _4139;
    always @(posedge _436) begin
        if (_434)
            _4141 <= _4305;
        else
            if (_4140)
                _4141 <= _4109;
    end
    assign _4133 = _4119 == _3498;
    assign _4134 = _4116 & _4133;
    always @(posedge _436) begin
        if (_434)
            _4135 <= _4305;
        else
            if (_4134)
                _4135 <= _4109;
    end
    assign _4127 = _4119 == _2891;
    assign _4128 = _4116 & _4127;
    always @(posedge _436) begin
        if (_434)
            _4129 <= _4305;
        else
            if (_4128)
                _4129 <= _4109;
    end
    assign _4915 = _4119 + _2891;
    assign _4916 = _4116 ? _4915 : _4119;
    assign _222 = _4916;
    always @(posedge _436) begin
        if (_434)
            _4119 <= _2889;
        else
            _4119 <= _222;
    end
    assign _4121 = _4119 == _2889;
    assign _4122 = _4116 & _4121;
    assign _4924 = _4923 ? g_byte : _4921;
    assign _4922 = _4918 ? g_byte : _4921;
    assign _4925 = _2554 ? _4924 : _4922;
    assign _223 = _4925;
    always @(posedge _436) begin
        if (_434)
            _4921 <= _1498;
        else
            _4921 <= _223;
    end
    assign _5031 = _2547 ? _4921 : g_byte;
    assign _4933 = _4932 ? f_eng_d : _4930;
    assign _4931 = _4927 ? f_eng_d : _4930;
    assign _4934 = _2627 ? _4933 : _4931;
    assign _4935 = _233 ? _4930 : _4934;
    assign _224 = _4935;
    always @(posedge _436) begin
        if (_434)
            _4930 <= _1498;
        else
            _4930 <= _224;
    end
    assign _4095 = f_rx_sr[0:0];
    assign _4097 = { _4095,
                     _1485 };
    assign _4093 = f_rx_sr[7:7];
    assign _4094 = { _1485,
                     _4093 };
    assign _4098 = f_rx_msb ? _4097 : _4094;
    assign _4088 = f_rx_sr[1:0];
    assign _4090 = { _4088,
                     _1472 };
    assign _4086 = f_rx_sr[7:6];
    assign _4087 = { _1472,
                     _4086 };
    assign _4091 = f_rx_msb ? _4090 : _4087;
    assign _4081 = f_rx_sr[2:0];
    assign _4083 = { _4081,
                     _2889 };
    assign _4079 = f_rx_sr[7:5];
    assign _4080 = { _2889,
                     _4079 };
    assign _4084 = f_rx_msb ? _4083 : _4080;
    assign _4074 = f_rx_sr[3:0];
    assign _4076 = { _4074,
                     _2267 };
    assign _4072 = f_rx_sr[7:4];
    assign _4073 = { _2267,
                     _4072 };
    assign _4077 = f_rx_msb ? _4076 : _4073;
    assign _4067 = f_rx_sr[4:0];
    assign _4069 = { _4067,
                     _1344 };
    assign _4065 = f_rx_sr[7:3];
    assign _4066 = { _1344,
                     _4065 };
    assign _4070 = f_rx_msb ? _4069 : _4066;
    assign _4060 = f_rx_sr[5:0];
    assign _4062 = { _4060,
                     _3680 };
    assign _4058 = f_rx_sr[7:2];
    assign _4059 = { _3680,
                     _4058 };
    assign _4063 = f_rx_msb ? _4062 : _4059;
    assign _4053 = f_rx_sr[6:0];
    assign _4055 = { _4053,
                     _1336 };
    assign _4051 = f_rx_sr[7:1];
    assign _4052 = { _1336,
                     _4051 };
    assign _4056 = f_rx_msb ? _4055 : _4052;
    assign _4939 = f_a_rx_op == _1490;
    assign _4941 = _4939 ? _2726 : f_rx_msb;
    assign _4937 = f_a_rx_op == _1489;
    assign _4943 = _4937 ? _1336 : _4941;
    assign _4944 = f_act_en ? _4943 : f_rx_msb;
    assign _225 = _4944;
    always @(posedge _436) begin
        if (_434)
            f_rx_msb <= _1336;
        else
            f_rx_msb <= _225;
    end
    assign _4049 = f_rx_msb ? f_rx_sr : f_rx_sr;
    assign _4044 = _2227 - f_rx_n;
    assign _4045 = _4044[2:0];
    always @* begin
        case (_4045)
        0:
            _4099 <= _4049;
        1:
            _4099 <= _4056;
        2:
            _4099 <= _4063;
        3:
            _4099 <= _4070;
        4:
            _4099 <= _4077;
        5:
            _4099 <= _4084;
        6:
            _4099 <= _4091;
        default:
            _4099 <= _4098;
        endcase
    end
    assign _4988 = _4970[3:0];
    assign _4987 = f_rx_sr[3:0];
    assign _4989 = { _4987,
                     _4988 };
    assign _4985 = _4970[1:0];
    assign _4984 = f_rx_sr[5:0];
    assign _4986 = { _4984,
                     _4985 };
    assign _4982 = _4970[0:0];
    assign _4981 = f_rx_sr[6:0];
    assign _4983 = { _4981,
                     _4982 };
    always @* begin
        case (_4949)
        0:
            _4990 <= _4983;
        1:
            _4990 <= _4986;
        2:
            _4990 <= _4989;
        default:
            _4990 <= _4970;
        endcase
    end
    assign _4978 = f_rx_sr[7:4];
    assign _4977 = _4970[3:0];
    assign _4979 = { _4977,
                     _4978 };
    assign _4975 = f_rx_sr[7:2];
    assign _4974 = _4970[1:0];
    assign _4976 = { _4974,
                     _4975 };
    assign _4972 = f_rx_sr[7:1];
    always @* begin
        case (_4949)
        0:
            _4969 <= _2540;
        1:
            _4969 <= _3741;
        2:
            _4969 <= _3742;
        default:
            _4969 <= _1496;
        endcase
    end
    assign _4962 = _4960[7:4];
    assign _4963 = { _2267,
                     _4962 };
    assign _4958 = _4956[7:2];
    assign _4959 = { _3680,
                     _4958 };
    assign _4954 = _481[7:1];
    assign _4955 = { _1336,
                     _4954 };
    assign _4952 = f_w_rx_pin[0:0];
    assign _4956 = _4952 ? _4955 : _481;
    assign _4951 = f_w_rx_pin[1:1];
    assign _4960 = _4951 ? _4959 : _4956;
    assign _4950 = f_w_rx_pin[2:2];
    assign _4964 = _4950 ? _4963 : _4960;
    assign _4970 = _4964 & _4969;
    assign _4971 = _4970[0:0];
    assign _4973 = { _4971,
                     _4972 };
    always @* begin
        case (_4949)
        0:
            _4980 <= _4973;
        1:
            _4980 <= _4976;
        2:
            _4980 <= _4979;
        default:
            _4980 <= _4970;
        endcase
    end
    always @* begin
        case (f_a_rx_op)
        0:
            _4991 <= f_rx_sr;
        1:
            _4991 <= _4980;
        2:
            _4991 <= _4990;
        default:
            _4991 <= f_rx_sr;
        endcase
    end
    assign _4992 = f_act_en ? _4991 : f_rx_sr;
    assign _226 = _4992;
    always @(posedge _436) begin
        if (_434)
            f_rx_sr <= _1498;
        else
            f_rx_sr <= _226;
    end
    assign _4100 = f_partial ? _4099 : f_rx_sr;
    always @(posedge _436) begin
        if (_434)
            f_eng_d <= _1498;
        else
            f_eng_d <= _4100;
    end
    assign _4932 = f_eng_wait & f_eng_push;
    assign _5021 = _4932 ? f_eng_wait : _1336;
    assign _4926 = ~ f_eng_wait;
    assign _4927 = _4926 & f_eng_push;
    assign _5019 = _4927 ? _2726 : f_eng_wait;
    assign _5008 = _5006[3:0];
    assign _4948 = _228[4:3];
    assign _228 = host_rx_group;
    assign _4945 = _228[2:0];
    assign _4946 = f_w_rx_pin == _4945;
    assign _4949 = _4946 ? _4948 : _3680;
    always @* begin
        case (_4949)
        0:
            _5005 <= _2891;
        1:
            _5005 <= _3498;
        2:
            _5005 <= _3510;
        default:
            _5005 <= _3534;
        endcase
    end
    assign _5000 = { gnd,
                     f_rx_n };
    assign _5006 = _5000 + _5005;
    assign _5007 = _3534 < _5006;
    assign _5010 = _5007 ? _2227 : _5008;
    assign _4996 = f_a_rx_op == _2878;
    assign _4998 = _4996 ? _2267 : f_rx_n;
    assign _4994 = f_a_rx_op == _1490;
    assign _5011 = _4994 ? _5010 : _4998;
    assign _4993 = f_a_rx_op == _1489;
    assign _5012 = _4993 ? _5010 : _5011;
    assign _5013 = f_act_en ? _5012 : f_rx_n;
    assign _229 = _5013;
    always @(posedge _436) begin
        if (_434)
            f_rx_n <= _2267;
        else
            f_rx_n <= _229;
    end
    assign _2614 = f_rx_n == _2267;
    assign _2615 = ~ _2614;
    assign _2605 = _971[102:100];
    assign _2604 = _965[102:100];
    assign _2603 = _959[102:100];
    assign _2602 = _474[102:100];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_pin <= _2602;
        1:
            f_w_rx_pin <= _2603;
        2:
            f_w_rx_pin <= _2604;
        default:
            f_w_rx_pin <= _2605;
        endcase
    end
    assign _2607 = f_w_rx_pin[0:0];
    assign _2601 = ~ f_entry_now;
    assign f_partial = _2601 & _2607;
    assign _2609 = ~ f_partial;
    assign _2616 = _2609 | _2615;
    assign _2594 = _971[97:96];
    assign _2593 = _965[97:96];
    assign _2592 = _959[97:96];
    assign _2591 = _474[97:96];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_op <= _2591;
        1:
            f_w_rx_op <= _2592;
        2:
            f_w_rx_op <= _2593;
        default:
            f_w_rx_op <= _2594;
        endcase
    end
    assign f_a_rx_op = f_entry_now ? _3680 : f_w_rx_op;
    assign _2599 = f_a_rx_op == _2878;
    assign _2600 = f_act_en & _2599;
    assign _2617 = _2600 & _2616;
    always @(posedge _436) begin
        if (_434)
            f_eng_push <= _1336;
        else
            f_eng_push <= _2617;
    end
    assign _2626 = f_eng_wait | f_eng_push;
    assign _2623 = _2547 | _2550;
    assign _2624 = ~ _2623;
    assign _2622 = ~ _2515;
    assign _2625 = _2622 & _2624;
    assign _2627 = _2625 & _2626;
    assign _5022 = _2627 ? _5021 : _5019;
    assign _231 = host_rx_commit;
    always @(posedge _436) begin
        if (_434)
            _5016 <= _1336;
        else
            _5016 <= f_viol_now;
    end
    assign _232 = _5016;
    assign _5017 = _232 & _231;
    assign _233 = _5017;
    assign _5024 = _233 ? _1336 : _5022;
    assign _234 = _5024;
    always @(posedge _436) begin
        if (_434)
            f_eng_wait <= _1336;
        else
            f_eng_wait <= _234;
    end
    assign _5030 = f_eng_wait ? _4930 : f_eng_d;
    assign _4923 = _2547 & _2550;
    assign _5028 = _4923 ? _2547 : _1336;
    assign _2548 = _339 & _351;
    assign _2549 = ~ _2548;
    assign _2550 = _1834 & _2549;
    assign _4917 = ~ _2547;
    assign _4918 = _4917 & _2550;
    assign _5026 = _4918 ? _2726 : _2547;
    assign _5029 = _2554 ? _5028 : _5026;
    assign _235 = _5029;
    always @(posedge _436) begin
        if (_434)
            _2547 <= _1336;
        else
            _2547 <= _235;
    end
    assign _2553 = _2547 | _2550;
    assign _2552 = ~ _2515;
    assign _2554 = _2552 & _2553;
    assign _5032 = _2554 ? _5031 : _5030;
    assign _5033 = _2515 ? g_byte_0 : _5032;
    assign _236 = _5033;
    assign _237 = _236;
    assign _4108 = { gnd,
                     _237 };
    assign _239 = host_tx_data;
    assign _241 = host_tx_mark;
    assign _4107 = { _241,
                     _239 };
    assign _4109 = _410 ? _4108 : _4107;
    always @(posedge _436) begin
        if (_434)
            _4123 <= _4305;
        else
            if (_4122)
                _4123 <= _4109;
    end
    assign _5580 = _4106 + _2891;
    assign _5577 = ~ f_tx_empty;
    assign _2717 = ~ _351;
    assign _2718 = _339 & _2717;
    assign _2719 = ~ _2718;
    assign _2715 = ~ _2714;
    assign _1798 = ~ _351;
    assign _5566 = ~ _349;
    assign _5567 = _351 & _5566;
    assign _5568 = _5567 | _1794;
    assign _5571 = _5568 ? _1489 : _1490;
    assign _5559 = ~ _1816;
    assign _5560 = _1808 & _5559;
    assign _5561 = _877 | _5560;
    assign _5562 = _5561 | _5551;
    assign _5564 = _5562 ? _1490 : _5558;
    assign _5545 = g_run + _2442;
    assign _5542 = g_run + _2442;
    assign _5538 = vdd == g_last;
    assign _5536 = g_run == _1344;
    assign _5537 = ~ _5536;
    assign _5539 = _5537 & _5538;
    assign _5543 = _5539 ? _5542 : _2442;
    assign _5534 = _316 == _1490;
    assign _5546 = _5534 ? _5545 : _5543;
    assign _5547 = _5546 == _255;
    assign _5528 = g_run + _2442;
    assign _5524 = gnd == g_last;
    assign _5522 = g_run == _1344;
    assign _5523 = ~ _5522;
    assign _5525 = _5523 & _5524;
    assign _5529 = _5525 ? _5528 : _2442;
    assign _5520 = _316 == _1490;
    assign _5531 = _5520 ? _1344 : _5529;
    assign _5532 = _5531 == _255;
    assign _5548 = _2493 ? _5547 : _5532;
    assign _5549 = _1750 & _5548;
    assign _5550 = ~ _5549;
    assign _5516 = g_left == _4573;
    assign _5514 = g_left == _1472;
    assign _5517 = _4550 ? _5516 : _5514;
    assign _5509 = g_cnt + _6007;
    assign _5510 = _5509 == _1769;
    assign _5507 = g_cnt == _1769;
    assign _5511 = _1771 ? _5510 : _5507;
    assign _5505 = ~ _2502;
    assign _5506 = _1747 & _5505;
    assign _5512 = _5506 & _5511;
    assign _5518 = _5512 & _5517;
    assign _5551 = _5518 & _5550;
    assign _5553 = _5551 ? _2878 : _5504;
    assign _5555 = _2502 ? _3680 : _5553;
    assign _5501 = _1816 ? _5499 : _2878;
    assign _5495 = _1587 & _1585;
    assign _5497 = _5495 ? _1490 : g_mode;
    assign _5499 = _1796 ? _1490 : _5497;
    assign _5502 = _1808 ? _5501 : _5499;
    assign _5064 = _1816 ? _5063 : _5036;
    assign _5065 = _1808 ? _5064 : _5036;
    assign _242 = _5065;
    always @(posedge _436) begin
        if (_434)
            _5036 <= _1336;
        else
            _5036 <= _242;
    end
    assign _5077 = ~ _5063;
    assign _5075 = ~ f_lane1_out;
    assign _5076 = _5063 ? f_lane1_out : _5075;
    always @* begin
        case (_345)
        0:
            _5078 <= _5063;
        1:
            _5078 <= _5076;
        2:
            _5078 <= _5077;
        default:
            _5078 <= _5063;
        endcase
    end
    assign _5079 = _1816 ? _5078 : _2726;
    assign _5080 = _1808 ? _5079 : f_lane1_out;
    assign _1804 = g_ph == _1448;
    assign _1801 = ~ _1702;
    assign _1800 = ~ _1696;
    assign _1802 = _1800 & _1801;
    assign _1805 = _1802 & _1804;
    assign _1806 = _1592 ? vdd : _1805;
    assign _1807 = _349 ? _1745 : _1806;
    assign _5072 = ~ _1807;
    assign _5069 = _345 == _1490;
    assign _5066 = ~ _351;
    assign _5067 = _1565 & _5066;
    assign _5070 = _5067 & _5069;
    assign _5071 = _5070 & _1746;
    assign _5073 = _5071 & _5072;
    assign _5081 = _5073 ? _5036 : _5080;
    assign _5083 = _2468 ? _2726 : _5081;
    assign _5085 = _1791 ? _2726 : _5083;
    assign _5087 = _2453 ? _2726 : _5085;
    assign _5089 = _2451 ? _2726 : _5087;
    assign _243 = _5089;
    always @(posedge _436) begin
        if (_434)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _243;
    end
    assign _2466 = _1578 == f_lane1_out;
    assign _2467 = ~ _2466;
    assign _2460 = _345 == _1490;
    assign _2461 = ~ _2460;
    assign _2457 = ~ _349;
    assign _245 = host_lane1_readback;
    assign _2454 = ~ _351;
    assign _2455 = _1565 & _2454;
    assign _2456 = _2455 & _245;
    assign _2458 = _2456 & _2457;
    assign _2462 = _2458 & _2461;
    assign _2463 = _2462 & _1746;
    assign _2468 = _2463 & _2467;
    assign _5504 = _2468 ? _3680 : _5502;
    assign _1743 = ~ _1737;
    assign _1744 = _1740 & _1743;
    always @(posedge _436) begin
        if (_434)
            _1740 <= _1336;
        else
            _1740 <= _1737;
    end
    assign _1741 = ~ _1740;
    assign _1733 = _478[7:7];
    assign _1732 = _478[6:6];
    assign _1731 = _478[5:5];
    assign _1730 = _478[4:4];
    assign _1729 = _478[3:3];
    assign _1728 = _478[2:2];
    assign _1727 = _478[1:1];
    assign _1726 = _478[0:0];
    assign _247 = host_lane1_clk_pin;
    always @* begin
        case (_247)
        0:
            _1734 <= _1726;
        1:
            _1734 <= _1727;
        2:
            _1734 <= _1728;
        3:
            _1734 <= _1729;
        4:
            _1734 <= _1730;
        5:
            _1734 <= _1731;
        6:
            _1734 <= _1732;
        default:
            _1734 <= _1733;
        endcase
    end
    always @(posedge _436) begin
        if (_434)
            _1737 <= _1336;
        else
            _1737 <= _1734;
    end
    assign _1742 = _1737 & _1741;
    assign _249 = host_lane1_clk_edge;
    assign _1745 = _249 ? _1744 : _1742;
    assign _1724 = _1718 == _1448;
    assign _1721 = _1639 == _1718;
    assign _1712 = _343[15:2];
    assign _1713 = { _3680,
                     _1712 };
    assign _1709 = _343[15:1];
    assign _1710 = { _1336,
                     _1709 };
    assign _1714 = _1710 + _1713;
    assign _1706 = _343[15:1];
    assign _1707 = { _1336,
                     _1706 };
    assign _1704 = _351 & _1589;
    assign _1715 = _1704 ? _1714 : _1707;
    always @(posedge _436) begin
        if (_434)
            _1718 <= _1448;
        else
            _1718 <= _1715;
    end
    assign _1719 = g_ph == _1718;
    assign _1703 = ~ _1702;
    assign _1720 = _1703 & _1719;
    assign _1695 = ~ g_hoff;
    assign _1672 = _1669[17:0];
    assign _1666 = _1603 + _1605;
    always @(posedge _436) begin
        if (_434)
            _1669 <= _1984;
        else
            _1669 <= _1666;
    end
    assign _1670 = _1669[18:18];
    assign _1671 = ~ _1670;
    assign _1673 = { _1671,
                     _1672 };
    assign _1664 = _1656[17:0];
    assign _1662 = _1656[18:18];
    assign _1663 = ~ _1662;
    assign _1665 = { _1663,
                     _1664 };
    assign _1674 = _1665 < _1673;
    assign _1659 = _1656[17:0];
    assign _1654 = ~ _1634;
    assign _1653 = ~ _1652;
    assign _1655 = _1653 & _1654;
    assign _1649 = { gnd,
                     g_ph };
    assign _1642 = g_ph == _1448;
    assign _1643 = { _1642,
                     _1642 };
    assign _1644 = { _1643,
                     _1643 };
    assign _1645 = { _1644,
                     _1644 };
    assign _1646 = { _1645,
                     _1645 };
    assign _1647 = { _1646,
                     _1642 };
    assign _1640 = { gnd,
                     _1639 };
    assign _1648 = _1640 | _1647;
    assign _1633 = ~ _1632;
    assign _5491 = ~ g_hoff;
    assign _5488 = _1587 & _1585;
    assign _5489 = _5488 & _1589;
    assign _5490 = _5489 ? _1632 : g_hoff;
    assign _1698 = _1682 < g_ph;
    assign _1699 = ~ _1698;
    assign _1639 = g_ph - _6007;
    assign _5474 = g_ph + _6007;
    assign _5475 = _1702 ? _5474 : g_ph;
    assign _5476 = _1696 ? _1639 : _5475;
    assign _5478 = _1592 ? _1448 : _5476;
    assign _5480 = _5478 + _6007;
    assign _5121 = _5117 == _1403;
    assign _5113 = { gnd,
                     _343 };
    always @(posedge _436) begin
        if (_434)
            _5116 <= _1403;
        else
            _5116 <= _5113;
    end
    assign _5107 = { gnd,
                     _343 };
    assign _5109 = _5107 - _4835;
    always @(posedge _436) begin
        if (_434)
            _5112 <= _1403;
        else
            _5112 <= _5109;
    end
    assign _251 = host_lane1_div_frac;
    assign _5125 = { gnd,
                     _251 };
    assign _5127 = _5126[7:0];
    assign _5128 = _5123 ? _5127 : _5098;
    assign _5129 = _5095 ? _5128 : _5098;
    assign _5131 = _2453 ? _1498 : _5129;
    assign _252 = _5131;
    always @(posedge _436) begin
        if (_434)
            _5098 <= _1498;
        else
            _5098 <= _252;
    end
    assign _5124 = { gnd,
                     _5098 };
    assign _5126 = _5124 + _5125;
    assign _5132 = _5126[8:8];
    assign _5133 = _5123 ? _5132 : g_extra_0;
    assign _5134 = _5095 ? _5133 : g_extra_0;
    assign _5136 = _2453 ? _1336 : _5134;
    assign _253 = _5136;
    always @(posedge _436) begin
        if (_434)
            g_extra_0 <= _1336;
        else
            g_extra_0 <= _253;
    end
    assign _5117 = g_extra_0 ? _5116 : _5112;
    assign _5103 = { gnd,
                     g_ph };
    assign _5118 = _5103 == _5117;
    assign _1701 = _1676 & _1700;
    assign _1702 = _1701 & g_hoff;
    assign _5101 = ~ _1702;
    assign _5100 = ~ _1696;
    assign _5102 = _5100 & _5101;
    assign _5119 = _5102 & _5118;
    assign _5122 = _1592 ? _5121 : _5119;
    assign _5099 = ~ _349;
    assign _5123 = _5099 & _5122;
    assign _5482 = _5123 ? _1448 : _5480;
    assign _5094 = ~ _349;
    assign _5471 = ~ _1874;
    assign _2325 = f_pkt_tx_req1 | _2324;
    assign _2301 = f_pkt_tx_req0 | _2298;
    assign _2302 = ~ _2301;
    assign _5451 = f_pkt_gh & _5189;
    assign _5398 = f_pkt_wr1 ? _1336 : f_pkt_wv1;
    assign _1858 = _1856 == _1489;
    assign f_pkt_wr1 = f_rmw_go & _1858;
    assign _1840 = ~ f_pkt_wv1;
    assign _1860 = _1840 | f_pkt_wr1;
    assign _1835 = _339 & _351;
    assign _1829 = ~ g_rx_push;
    assign _1823 = g_bitpos + _2442;
    assign _1818 = ~ _1755;
    assign g_tx_bit_0 = _1808 & _1816;
    assign _1819 = g_tx_bit_0 & _1818;
    assign _1820 = _1819 & g_data_left;
    assign _1821 = _1780 | _1820;
    assign _1824 = _1821 ? _1823 : g_bitpos;
    assign _1826 = _1824 == _1344;
    assign _1827 = ~ _1826;
    assign _1792 = _1791 & _351;
    assign _1828 = _1792 & _1827;
    assign _1830 = _1828 & _1829;
    always @(posedge _436) begin
        if (_434)
            _1833 <= _1336;
        else
            _1833 <= _1830;
    end
    assign _1785 = g_bitpos == _2769;
    assign _1776 = g_cnt[5:0];
    assign _1777 = _1776 < _263;
    assign _1778 = ~ _1777;
    assign _1772 = g_cnt[15:6];
    assign _1774 = _1772 == _1348;
    assign _1775 = ~ _1774;
    assign _1779 = _1775 | _1778;
    assign _255 = host_lane1_stuff_len;
    assign _5390 = g_run + _2442;
    assign _5391 = _2493 ? _5390 : _1344;
    assign _5386 = g_run + _2442;
    assign _5382 = _2493 == g_last;
    assign _5380 = g_run == _1344;
    assign _5381 = ~ _5380;
    assign _5383 = _5381 & _5382;
    assign _5387 = _5383 ? _5386 : _2442;
    assign _5378 = _316 == _1490;
    assign _5392 = _5378 ? _5391 : _5387;
    assign _5393 = _2502 ? _5376 : _5392;
    assign _5372 = g_run + _2442;
    assign _5373 = _5063 ? _5372 : _1344;
    assign _5368 = g_run + _2442;
    assign _5364 = _5063 == g_last;
    assign _5362 = g_run == _1344;
    assign _5363 = ~ _5362;
    assign _5365 = _5363 & _5364;
    assign _5369 = _5365 ? _5368 : _2442;
    assign _5360 = _316 == _1490;
    assign _5374 = _5360 ? _5373 : _5369;
    assign _5152 = _5151 ? _5149 : g_lim_0;
    assign _5153 = g_len_cap_0 ? _5152 : g_lim_0;
    assign _256 = _5153;
    always @(posedge _436) begin
        if (_434)
            g_lim_0 <= _1498;
        else
            g_lim_0 <= _256;
    end
    assign _1768 = { _1498,
                     g_lim_0 };
    assign _258 = host_lane1_frame_bits;
    assign _4528 = g_sr_0[14:0];
    assign _4529 = { _4528,
                     _2493 };
    assign _5154 = _1756 ? _4529 : g_sr_0;
    assign _5155 = _2502 ? g_sr_0 : _5154;
    assign _5156 = _1747 ? _5155 : g_sr_0;
    assign _5158 = _2453 ? _1448 : _5156;
    assign _259 = _5158;
    always @(posedge _436) begin
        if (_434)
            g_sr_0 <= _1448;
        else
            g_sr_0 <= _259;
    end
    assign _5144 = g_sr_0[3:0];
    assign _261 = host_lane1_len_max;
    assign _5145 = _261 < _5144;
    assign _5146 = _5145 ? _261 : _5144;
    assign _5148 = { _1336,
                     _5146,
                     _1344 };
    assign _263 = host_lane1_skip;
    assign _5142 = { _3680,
                     _263 };
    assign _5149 = _5142 + _5148;
    assign _5150 = { _1498,
                     _5149 };
    assign _5151 = _5150 < _258;
    assign _5179 = _5151 ? _2726 : g_len_known_0;
    assign _5165 = g_cnt[5:0];
    assign _5166 = _5165 == _300;
    assign _5161 = g_cnt[15:6];
    assign _5163 = _5161 == _1348;
    assign _5159 = ~ _302;
    assign _265 = host_lane1_len_en;
    assign _5160 = _265 & _5159;
    assign _5164 = _5160 & _5163;
    assign _5167 = _5164 & _5166;
    assign _5169 = _5167 ? _2726 : g_len_cap_0;
    assign _5170 = _1771 ? _5169 : g_len_cap_0;
    assign _5171 = _1756 ? _5170 : g_len_cap_0;
    assign _5172 = _2502 ? g_len_cap_0 : _5171;
    assign _5173 = _1747 ? _5172 : g_len_cap_0;
    assign _5175 = g_len_cap_0 ? _1336 : _5173;
    assign _5177 = _2453 ? _1336 : _5175;
    assign _266 = _5177;
    always @(posedge _436) begin
        if (_434)
            g_len_cap_0 <= _1336;
        else
            g_len_cap_0 <= _266;
    end
    assign _5180 = g_len_cap_0 ? _5179 : g_len_known_0;
    assign _5182 = _2453 ? _1336 : _5180;
    assign _267 = _5182;
    always @(posedge _436) begin
        if (_434)
            g_len_known_0 <= _1336;
        else
            g_len_known_0 <= _267;
    end
    assign _1769 = g_len_known_0 ? _1768 : _258;
    assign _5352 = g_cnt + _6007;
    assign _5353 = _1771 ? _5352 : _5350;
    assign _5354 = _1756 ? _5353 : _5350;
    assign _5327 = _2502 ? _5326 : _2493;
    assign _5060 = _5052[7:7];
    assign _5059 = _5052[6:6];
    assign _5058 = _5052[5:5];
    assign _5057 = _5052[4:4];
    assign _5056 = _5052[3:3];
    assign _5055 = _5052[2:2];
    assign _5054 = _5052[1:1];
    assign _5050 = _5042[7:7];
    assign _5049 = _5042[6:6];
    assign _5048 = _5042[5:5];
    assign _5047 = _5042[4:4];
    assign _5046 = _5042[3:3];
    assign _5045 = _5042[2:2];
    assign _5044 = _5042[1:1];
    assign _2385 = _426[127:120];
    assign _2384 = _426[119:112];
    assign _2383 = _426[111:104];
    assign _2382 = _426[103:96];
    assign _2381 = _426[95:88];
    assign _2380 = _426[87:80];
    assign _2379 = _426[79:72];
    assign _2378 = _426[71:64];
    assign _2377 = _426[63:56];
    assign _2376 = _426[55:48];
    assign _2375 = _426[47:40];
    assign _2374 = _426[39:32];
    assign _2373 = _426[31:24];
    assign _2372 = _426[23:16];
    assign _2371 = _426[15:8];
    assign _2370 = _426[7:0];
    always @* begin
        case (_1856)
        0:
            _2189 <= f_pkt_wa0;
        1:
            _2189 <= f_pkt_wa1;
        2:
            _2189 <= _2188;
        default:
            _2189 <= _2188;
        endcase
    end
    assign _2343 = f_pkt_addr0[11:0];
    assign _5183 = f_pkt_addr0[11:0];
    assign _5184 = f_pkt_acc0 ? _5183 : f_pkt_wa0;
    assign _268 = _5184;
    always @(posedge _436) begin
        if (_434)
            f_pkt_wa0 <= _1505;
        else
            f_pkt_wa0 <= _268;
    end
    assign _2344 = f_pkt_tx_req0 ? _2343 : f_pkt_wa0;
    assign _2340 = f_pkt_addr1[11:0];
    assign _5185 = f_pkt_addr1[11:0];
    assign _5186 = f_pkt_acc1 ? _5185 : f_pkt_wa1;
    assign _269 = _5186;
    always @(posedge _436) begin
        if (_434)
            f_pkt_wa1 <= _1505;
        else
            f_pkt_wa1 <= _269;
    end
    assign _2341 = f_pkt_tx_req1 ? _2340 : f_pkt_wa1;
    assign _1555 = ~ f_sweeping;
    assign _271 = host_pkt_addr;
    assign _1543 = { gnd,
                     _271 };
    assign _1549 = _1543 < _1548;
    assign _1550 = _274 & _1549;
    assign _5190 = ~ _5189;
    assign _5191 = f_pkt_gh & _5190;
    assign _272 = _5191;
    always @(posedge _436) begin
        if (_434)
            _2363 <= _1336;
        else
            _2363 <= _272;
    end
    assign _5218 = _1856 == _1490;
    assign _5219 = f_rmw_go & _5218;
    assign _274 = host_pkt_we;
    assign _5192 = _1556 ? _274 : _5189;
    assign _275 = _5192;
    always @(posedge _436) begin
        if (_434)
            _5189 <= _1336;
        else
            _5189 <= _275;
    end
    assign _5215 = ~ _5189;
    assign _1872 = f_pkt_addr1 < _1548;
    assign _1873 = ~ _1872;
    assign _1867 = { gnd,
                     _1864 };
    assign _277 = host_pkt1_start;
    assign _1866 = { gnd,
                     _277 };
    assign f_pkt_addr1 = _1866 + _1867;
    assign _1869 = f_pkt_addr1[12:12];
    assign _1870 = ~ _1869;
    assign _279 = host_pkt1_len;
    assign _5199 = 12'b000000000001;
    assign _5200 = _1864 + _5199;
    assign _5197 = _1864 + _5199;
    assign _5195 = f_pkt_g1 & f_pkt_tx_req1;
    assign _5198 = _5195 ? _5197 : _1864;
    assign _5201 = f_pkt_acc1 ? _5200 : _5198;
    assign _5203 = _5194 ? _1505 : _5201;
    assign _280 = _5203;
    always @(posedge _436) begin
        if (_434)
            _1864 <= _1505;
        else
            _1864 <= _280;
    end
    assign _1865 = _1864 < _279;
    assign _1871 = _1865 & _1870;
    assign _1874 = _1871 & _1873;
    assign _2320 = ~ _2319;
    assign _2315 = ~ _2314;
    assign _2310 = _1587 | _1565;
    assign _5211 = _5194 ? _2726 : _2308;
    assign _5213 = _5209 ? _1336 : _5211;
    assign _281 = _5213;
    always @(posedge _436) begin
        if (_434)
            _2308 <= _1336;
        else
            _2308 <= _281;
    end
    assign _2304 = ~ _351;
    assign _2305 = _339 & _2304;
    assign _2309 = _2305 & _2308;
    assign _2311 = _2309 & _2310;
    assign _2316 = _2311 & _2315;
    assign _2321 = _2316 & _2320;
    assign f_pkt_tx_req1 = _2321 & _1874;
    assign _2331 = f_pkt_tx_req1 | _2324;
    assign _2332 = ~ _2331;
    assign _2328 = f_pkt_tx_req0 | _2298;
    assign _2329 = ~ _2328;
    assign _2330 = _2277 & _2329;
    assign _2333 = _2330 & _2332;
    assign f_pkt_gh = _2333 & _2336;
    assign _5216 = f_pkt_gh & _5215;
    assign _5220 = _5216 | _5219;
    assign _5222 = _5220 ? _1336 : _2336;
    assign _5224 = _1556 ? _2726 : _5222;
    assign _5226 = f_spec_we ? _1336 : _5224;
    assign _282 = _5226;
    always @(posedge _436) begin
        if (_434)
            _2336 <= _1336;
        else
            _2336 <= _282;
    end
    assign _5227 = _2336 | _2363;
    assign _283 = _5227;
    assign _1551 = _283 | _1550;
    assign _1552 = _285 & _1551;
    assign _1553 = ~ _1552;
    assign _285 = host_pkt_req;
    assign _1554 = _285 & _1553;
    assign _1556 = _1554 & _1555;
    assign _5228 = _1556 ? _271 : _2188;
    assign _286 = _5228;
    always @(posedge _436) begin
        if (_434)
            _2188 <= _1505;
        else
            _2188 <= _286;
    end
    assign _2342 = f_pkt_g1 ? _2341 : _2188;
    assign _2345 = f_pkt_g0 ? _2344 : _2342;
    assign _2346 = f_rmw_go ? _2189 : _2345;
    assign _5229 = _2346[3:0];
    assign _287 = _5229;
    always @(posedge _436) begin
        if (_434)
            _2369 <= _2267;
        else
            _2369 <= _287;
    end
    always @* begin
        case (_2369)
        0:
            _2386 <= _2370;
        1:
            _2386 <= _2371;
        2:
            _2386 <= _2372;
        3:
            _2386 <= _2373;
        4:
            _2386 <= _2374;
        5:
            _2386 <= _2375;
        6:
            _2386 <= _2376;
        7:
            _2386 <= _2377;
        8:
            _2386 <= _2378;
        9:
            _2386 <= _2379;
        10:
            _2386 <= _2380;
        11:
            _2386 <= _2381;
        12:
            _2386 <= _2382;
        13:
            _2386 <= _2383;
        14:
            _2386 <= _2384;
        default:
            _2386 <= _2385;
        endcase
    end
    assign _5233 = _2319 ? _2386 : _5232;
    assign _288 = _5233;
    always @(posedge _436) begin
        if (_434)
            _5232 <= _1498;
        else
            _5232 <= _288;
    end
    assign _289 = _5232;
    assign _5037 = ~ _351;
    assign _5038 = _339 & _5037;
    assign _5039 = _5038 ? _289 : _4311;
    assign _290 = _2314;
    assign _2713 = ~ _290;
    assign _2711 = ~ _351;
    assign _2712 = _339 & _2711;
    assign _2714 = _2712 ? _2713 : f_tx_empty;
    assign _5041 = _2714 ? _1496 : _5039;
    assign _5240 = g_byte[7:1];
    assign _5241 = { _2493,
                     _5240 };
    assign _5238 = g_byte[6:0];
    assign _5239 = { _5238,
                     _2493 };
    assign _5242 = _293 ? _5241 : _5239;
    assign _5243 = _1780 ? _5242 : _5237;
    assign _5244 = _1771 ? _5243 : _5237;
    assign _5245 = _1756 ? _5244 : _5237;
    assign _5246 = _2502 ? _5237 : _5245;
    assign _5234 = g_data_left ? _5042 : g_byte;
    assign _5235 = _1755 ? g_byte : _5234;
    assign _5236 = _1816 ? _5235 : g_byte;
    assign _5237 = _1808 ? _5236 : g_byte;
    assign _5247 = _1747 ? _5246 : _5237;
    assign _291 = _5247;
    always @(posedge _436) begin
        if (_434)
            g_byte <= _1498;
        else
            g_byte <= _291;
    end
    assign _2708 = g_bitpos == _1344;
    assign _2705 = ~ _1755;
    assign _2706 = _2705 & g_data_left;
    assign _2709 = _2706 & _2708;
    assign _5042 = _2709 ? _5041 : g_byte;
    assign _5043 = _5042[0:0];
    assign _5051 = { _5043,
                     _5044,
                     _5045,
                     _5046,
                     _5047,
                     _5048,
                     _5049,
                     _5050 };
    assign _293 = host_lane1_lsb_first;
    assign _5052 = _293 ? _5042 : _5051;
    assign _5053 = _5052[0:0];
    assign _5255 = g_bitpos + _2442;
    assign _5256 = _1780 ? _5255 : _5253;
    assign _5257 = _1771 ? _5256 : _5253;
    assign _5258 = _1756 ? _5257 : _5253;
    assign _5259 = _2502 ? _5253 : _5258;
    assign _5249 = g_bitpos + _2442;
    assign _5250 = g_data_left ? _5249 : g_bitpos;
    assign _5251 = _1755 ? g_bitpos : _5250;
    assign _5252 = _1816 ? _5251 : g_bitpos;
    assign _5253 = _1808 ? _5252 : g_bitpos;
    assign _5260 = _1747 ? _5259 : _5253;
    assign _5262 = _2453 ? _1344 : _5260;
    assign _294 = _5262;
    always @(posedge _436) begin
        if (_434)
            g_bitpos <= _1344;
        else
            g_bitpos <= _294;
    end
    always @* begin
        case (g_bitpos)
        0:
            _5061 <= _5053;
        1:
            _5061 <= _5054;
        2:
            _5061 <= _5055;
        3:
            _5061 <= _5056;
        4:
            _5061 <= _5057;
        5:
            _5061 <= _5058;
        6:
            _5061 <= _5059;
        default:
            _5061 <= _5060;
        endcase
    end
    assign _296 = host_lane1_crc_inv;
    assign _298 = host_lane1_init;
    assign _5315 = g_crc[30:0];
    assign _5317 = { _5315,
                     _1336 };
    assign _5308 = g_crc[31:31];
    assign _5309 = _2493 ^ _5308;
    assign _5311 = _5309 ? _307 : _2909;
    assign _5305 = g_crc[30:0];
    assign _5307 = { _5305,
                     _1336 };
    assign _5312 = _5307 ^ _5311;
    assign _300 = host_lane1_len_pos;
    assign _5301 = g_cnt[5:0];
    assign _5302 = _5301 < _300;
    assign _5303 = ~ _5302;
    assign _5296 = g_cnt[15:6];
    assign _5298 = _5296 == _1348;
    assign _5299 = ~ _5298;
    assign _302 = host_lane1_crc_resid;
    assign _5295 = ~ _302;
    assign _5300 = _5295 | _5299;
    assign _5304 = _5300 | _5303;
    assign _5313 = _5304 ? _5312 : _5294;
    assign _5314 = _1771 ? _5313 : _5294;
    assign _304 = host_lane1_crc_width;
    assign _5272 = g_left - _4573;
    assign _5273 = _4550 ? _5272 : _5270;
    assign _5274 = _1756 ? _5273 : _5270;
    assign _5275 = _2502 ? _5270 : _5274;
    assign _5266 = g_left - _4573;
    assign _5267 = g_data_left ? g_left : _5266;
    assign _5268 = _1755 ? g_left : _5267;
    assign _5269 = _1816 ? _5268 : g_left;
    assign _5270 = _1808 ? _5269 : g_left;
    assign _5276 = _1747 ? _5275 : _5270;
    assign _5277 = _5264 ? _304 : _5276;
    assign _5279 = _2453 ? _1472 : _5277;
    assign _305 = _5279;
    always @(posedge _436) begin
        if (_434)
            g_left <= _1472;
        else
            g_left <= _305;
    end
    assign _1814 = g_left == _1472;
    assign _1815 = ~ _1814;
    assign _4548 = ~ g_data_left;
    assign _4547 = _1747 & _1756;
    assign _4549 = _4547 & _4548;
    assign _4550 = _4549 & _1815;
    assign _5318 = _4550 ? _5317 : _5314;
    assign _5319 = _1756 ? _5318 : _5294;
    assign _5320 = _2502 ? _5294 : _5319;
    assign _307 = host_lane1_poly;
    assign _5286 = g_crc[31:31];
    assign _5287 = _5063 ^ _5286;
    assign _5289 = _5287 ? _307 : _2909;
    assign _5283 = g_crc[30:0];
    assign _5285 = { _5283,
                     _1336 };
    assign _5290 = _5285 ^ _5289;
    assign _5280 = g_crc[30:0];
    assign _5282 = { _5280,
                     _1336 };
    assign _5291 = g_data_left ? _5290 : _5282;
    assign _5292 = _1755 ? g_crc : _5291;
    assign _5293 = _1816 ? _5292 : g_crc;
    assign _5294 = _1808 ? _5293 : g_crc;
    assign _5321 = _1747 ? _5320 : _5294;
    assign _5322 = _2453 ? _298 : _5321;
    assign _5324 = _2451 ? _2909 : _5322;
    assign _308 = _5324;
    always @(posedge _436) begin
        if (_434)
            g_crc <= _2909;
        else
            g_crc <= _308;
    end
    assign _4554 = g_crc[31:31];
    assign _4555 = _4554 ^ _296;
    assign _5062 = g_data_left ? _5061 : _4555;
    assign _5063 = _1755 ? _2499 : _5062;
    assign _5325 = _1816 ? _5063 : g_last;
    assign _5326 = _1808 ? _5325 : g_last;
    assign _5328 = _1747 ? _5327 : _5326;
    assign _5330 = _2453 ? _2726 : _5328;
    assign _309 = _5330;
    always @(posedge _436) begin
        if (_434)
            g_last <= vdd;
        else
            g_last <= _309;
    end
    assign _2498 = ~ g_last;
    assign _2495 = _316 == _1489;
    assign _2499 = _2495 ? _2498 : gnd;
    assign _5332 = _345 == _1489;
    assign _5333 = _5332 ? _1578 : g_prev;
    assign _5334 = _1747 ? _5333 : g_prev;
    assign _5336 = _2453 ? _2726 : _5334;
    assign _310 = _5336;
    always @(posedge _436) begin
        if (_434)
            g_prev <= vdd;
        else
            g_prev <= _310;
    end
    assign _2492 = _1578 == g_prev;
    assign _5337 = _1676 ? _1578 : _2488;
    assign _5338 = _1747 ? _2488 : _5337;
    assign _311 = _5338;
    always @(posedge _436) begin
        if (_434)
            _2488 <= _1336;
        else
            _2488 <= _311;
    end
    assign _2484 = ~ _1676;
    assign _5340 = _1676 ? _2726 : _2482;
    assign _5342 = _1747 ? _1336 : _5340;
    assign _5344 = _2453 ? _1336 : _5342;
    assign _312 = _5344;
    always @(posedge _436) begin
        if (_434)
            _2482 <= _1336;
        else
            _2482 <= _312;
    end
    assign _2478 = ~ _349;
    assign _2479 = _1589 & _2478;
    assign _2483 = _2479 & _2482;
    assign _2485 = _2483 & _2484;
    assign _2489 = _2485 ? _2488 : _1578;
    assign _2477 = _345 == _1489;
    assign _2493 = _2477 ? _2492 : _2489;
    assign _2500 = _2493 == _2499;
    assign _2501 = ~ _2500;
    assign _2502 = _1755 & _2501;
    assign _5355 = _2502 ? _5350 : _5354;
    assign _5346 = g_cnt + _6007;
    assign _5347 = g_data_left ? _5346 : g_cnt;
    assign _5348 = _1755 ? g_cnt : _5347;
    assign _5349 = _1816 ? _5348 : g_cnt;
    assign _5350 = _1808 ? _5349 : g_cnt;
    assign _5356 = _1747 ? _5355 : _5350;
    assign _5358 = _2453 ? _1448 : _5356;
    assign _313 = _5358;
    always @(posedge _436) begin
        if (_434)
            g_cnt <= _1448;
        else
            g_cnt <= _313;
    end
    assign g_data_left = g_cnt < _1769;
    assign _1809 = _1755 | g_data_left;
    assign _1816 = _1809 | _1815;
    assign _5375 = _1816 ? _5374 : g_run;
    assign _5376 = _1808 ? _5375 : g_run;
    assign _5394 = _1747 ? _5393 : _5376;
    assign _5396 = _2453 ? _1344 : _5394;
    assign _314 = _5396;
    always @(posedge _436) begin
        if (_434)
            g_run <= _1344;
        else
            g_run <= _314;
    end
    assign _1754 = g_run == _255;
    assign _316 = host_lane1_stuff;
    assign _1749 = _316 == _3680;
    assign _1750 = ~ _1749;
    assign _1755 = _1750 & _1754;
    assign _1756 = ~ _1755;
    assign _1757 = _1747 & _1756;
    assign _1771 = _1757 & g_data_left;
    assign _1780 = _1771 & _1779;
    assign g_rx_push = _1780 & _1785;
    always @(posedge _436) begin
        if (_434)
            g_push_r <= _1336;
        else
            g_push_r <= g_rx_push;
    end
    assign _1834 = g_push_r | _1833;
    assign f_pkt_push1 = _1834 & _1835;
    assign _1861 = f_pkt_push1 & _1860;
    assign f_pkt_acc1 = _1861 & _1874;
    assign _5400 = f_pkt_acc1 ? _2726 : _5398;
    assign _5402 = f_spec_we ? _1336 : _5400;
    assign _317 = _5402;
    always @(posedge _436) begin
        if (_434)
            f_pkt_wv1 <= _1336;
        else
            f_pkt_wv1 <= _317;
    end
    assign _2323 = _339 & _351;
    assign _2324 = _2323 & f_pkt_wv1;
    assign _5449 = f_pkt_g1 & _2324;
    assign _2297 = _389 & _405;
    assign _2298 = _2297 & f_pkt_wv0;
    assign _1545 = 7'b1000000;
    assign _5406 = _1545 < _319;
    assign _319 = host_spec_locs;
    assign _5404 = _319 == _1485;
    assign _5407 = _5404 | _5406;
    assign _5409 = _5407 ? _1545 : _319;
    assign _5410 = f_spec_we ? _5409 : _1546;
    assign _320 = _5410;
    always @(posedge _436) begin
        if (_434)
            _1546 <= _1545;
        else
            _1546 <= _320;
    end
    assign _1548 = { _1546,
                     _1472 };
    assign _2172 = f_pkt_addr0 < _1548;
    assign _2173 = ~ _2172;
    assign _2167 = { gnd,
                     _2164 };
    assign _322 = host_pkt0_start;
    assign _2166 = { gnd,
                     _322 };
    assign f_pkt_addr0 = _2166 + _2167;
    assign _2169 = f_pkt_addr0[12:12];
    assign _2170 = ~ _2169;
    assign _324 = host_pkt0_len;
    assign _5429 = _2164 + _5199;
    assign _5426 = _2164 + _5199;
    assign _5424 = f_pkt_g0 & f_pkt_tx_req0;
    assign _5427 = _5424 ? _5426 : _2164;
    assign _5413 = f_pkt_g1 ? _1489 : _1490;
    assign _5415 = f_pkt_g0 ? _3680 : _5413;
    assign _325 = _5415;
    always @(posedge _436) begin
        if (_434)
            _1856 <= _3680;
        else
            _1856 <= _325;
    end
    assign _2158 = _1856 == _3680;
    assign _1852 = ~ _1851;
    assign f_rmw_go = _1843 & _1852;
    assign f_pkt_wr0 = f_rmw_go & _2158;
    assign _5417 = f_pkt_wr0 ? _1336 : f_pkt_wv0;
    assign _5419 = f_pkt_acc0 ? _2726 : _5417;
    assign _5421 = f_spec_we ? _1336 : _5419;
    assign _326 = _5421;
    always @(posedge _436) begin
        if (_434)
            f_pkt_wv0 <= _1336;
        else
            f_pkt_wv0 <= _326;
    end
    assign _2156 = ~ f_pkt_wv0;
    assign _2160 = _2156 | f_pkt_wr0;
    assign _2151 = _389 & _405;
    assign f_pkt_push0 = _2150 & _2151;
    assign _2161 = f_pkt_push0 & _2160;
    assign f_pkt_acc0 = _2161 & _2174;
    assign _5430 = f_pkt_acc0 ? _5429 : _5427;
    assign _5432 = _5423 ? _1505 : _5430;
    assign _327 = _5432;
    always @(posedge _436) begin
        if (_434)
            _2164 <= _1505;
        else
            _2164 <= _327;
    end
    assign _2165 = _2164 < _324;
    assign _2171 = _2165 & _2170;
    assign _2174 = _2171 & _2173;
    assign _5439 = f_pkt_g0 & f_pkt_tx_req0;
    assign _5441 = _5423 ? _1336 : _5439;
    assign _5443 = _5438 ? _1336 : _5441;
    assign _328 = _5443;
    always @(posedge _436) begin
        if (_434)
            _2293 <= _1336;
        else
            _2293 <= _328;
    end
    assign _2294 = ~ _2293;
    assign _2289 = ~ _2288;
    assign _2284 = _1906 | _1884;
    assign _5445 = _5423 ? _2726 : _2282;
    assign _5447 = _5438 ? _1336 : _5445;
    assign _329 = _5447;
    always @(posedge _436) begin
        if (_434)
            _2282 <= _1336;
        else
            _2282 <= _329;
    end
    assign _2278 = ~ _405;
    assign _2279 = _389 & _2278;
    assign _2283 = _2279 & _2282;
    assign _2285 = _2283 & _2284;
    assign _2290 = _2285 & _2289;
    assign _2295 = _2290 & _2294;
    assign f_pkt_tx_req0 = _2295 & _2174;
    assign _2299 = f_pkt_tx_req0 | _2298;
    assign f_pkt_g0 = _2277 & _2299;
    assign _5448 = f_pkt_g0 & _2298;
    assign _5450 = _5448 | _5449;
    assign _5452 = _5450 | _5451;
    assign _331 = host_spec_locs_we;
    assign f_spec_we = _331 & _1523;
    assign _5454 = f_spec_we ? _1336 : _5452;
    assign _332 = _5454;
    always @(posedge _436) begin
        if (_434)
            _1843 <= _1336;
        else
            _1843 <= _332;
    end
    assign _2276 = ~ _1843;
    assign _1849 = ~ f_sweeping;
    assign _334 = host_rec_we;
    assign _1848 = _334 & _1523;
    assign f_store_we = _1848 & _1849;
    assign _1845 = f_beat < _2412;
    assign f_fetch_rd = f_in_fetch & _1845;
    assign _1847 = f_fetch_rd | f_sweeping;
    assign _1851 = _1847 | f_store_we;
    assign _2275 = ~ _1851;
    assign _2277 = _2275 & _2276;
    assign _2303 = _2277 & _2302;
    assign f_pkt_g1 = _2303 & _2325;
    assign _5455 = f_pkt_g1 & f_pkt_tx_req1;
    assign _5457 = _5194 ? _1336 : _5455;
    assign _5459 = _5209 ? _1336 : _5457;
    assign _335 = _5459;
    always @(posedge _436) begin
        if (_434)
            _2319 <= _1336;
        else
            _2319 <= _335;
    end
    assign _5464 = _2319 ? _2726 : _2314;
    assign _5460 = ~ _351;
    assign _5461 = _339 & _5460;
    assign _5462 = _5461 & _2716;
    assign _5466 = _5462 ? _1336 : _5464;
    assign _5194 = _406 == _2771;
    assign _5468 = _5194 ? _1336 : _5466;
    assign _5207 = _406 == _2412;
    assign _5205 = _406 == _2770;
    assign _5208 = _5205 | _5207;
    assign _5209 = _5208 | _443;
    assign _5470 = _5209 ? _1336 : _5468;
    assign _336 = _5470;
    always @(posedge _436) begin
        if (_434)
            _2314 <= _1336;
        else
            _2314 <= _336;
    end
    assign _5472 = _2314 | _5471;
    assign _337 = _5472;
    assign _1793 = ~ _351;
    assign _339 = host_pkt1_en;
    assign _1794 = _339 & _1793;
    assign _1795 = _1587 & _1794;
    assign _1796 = _1795 & _337;
    assign _5091 = _1587 & _1585;
    assign _5090 = _1565 | _877;
    assign _5092 = _5090 | _5091;
    assign _5093 = _5092 | _1796;
    assign _5095 = _5093 & _5094;
    assign _5483 = _5095 ? _5482 : g_ph;
    assign _5485 = _2453 ? _1448 : _5483;
    assign _340 = _5485;
    always @(posedge _436) begin
        if (_434)
            g_ph <= _1448;
        else
            g_ph <= _340;
    end
    assign _1697 = g_ph < _1682;
    assign _1627 = _1619[7:7];
    assign _1626 = _1619[6:6];
    assign _1625 = _1619[5:5];
    assign _1624 = _1619[4:4];
    assign _1623 = _1619[3:3];
    assign _1622 = _1619[2:2];
    assign _1621 = _1619[1:1];
    assign _1620 = _1619[0:0];
    always @* begin
        case (_347)
        0:
            _1628 <= _1620;
        1:
            _1628 <= _1621;
        2:
            _1628 <= _1622;
        3:
            _1628 <= _1623;
        4:
            _1628 <= _1624;
        5:
            _1628 <= _1625;
        6:
            _1628 <= _1626;
        default:
            _1628 <= _1627;
        endcase
    end
    always @(posedge _436) begin
        if (_434)
            _1631 <= _1336;
        else
            _1631 <= _1628;
    end
    assign _1632 = _1631 == _1578;
    assign _1651 = ~ g_hoff;
    assign _1652 = _1651 & _1632;
    assign _1700 = _1652 ? _1699 : _1697;
    assign _1691 = _1656[17:0];
    assign _1689 = _1656[18:18];
    assign _1690 = ~ _1689;
    assign _1692 = { _1690,
                     _1691 };
    assign _1687 = _1684[17:0];
    assign _1678 = _343[15:1];
    assign _1679 = { _1336,
                     _1678 };
    always @(posedge _436) begin
        if (_434)
            _1682 <= _1448;
        else
            _1682 <= _1679;
    end
    assign _1684 = { gnd,
                     _1682,
                     _1489 };
    assign _1685 = _1684[18:18];
    assign _1686 = ~ _1685;
    assign _1688 = { _1686,
                     _1687 };
    assign _1693 = _1688 < _1692;
    assign _5486 = _1693 | _1700;
    assign _5487 = _1676 & _5486;
    assign _5492 = _5487 ? _5491 : _5490;
    assign _5494 = _2453 ? _1336 : _5492;
    assign _341 = _5494;
    always @(posedge _436) begin
        if (_434)
            g_hoff <= _1336;
        else
            g_hoff <= _341;
    end
    assign _1634 = g_hoff & _1633;
    assign _1650 = _1634 ? _1649 : _1648;
    assign _1656 = { _1650,
                     _1655,
                     vdd };
    assign _1657 = _1656[18:18];
    assign _1658 = ~ _1657;
    assign _1660 = { _1658,
                     _1659 };
    assign _1612 = _1609[17:0];
    assign _1605 = { _1344,
                     _343 };
    assign _343 = host_lane1_div_int;
    assign _1598 = _343[15:1];
    assign _1599 = { _1336,
                     _1598 };
    assign _1600 = { _1344,
                     _1599 };
    assign _1601 = _1600[16:0];
    assign _1603 = { _1601,
                     _3680 };
    assign _1606 = _1603 - _1605;
    always @(posedge _436) begin
        if (_434)
            _1609 <= _1984;
        else
            _1609 <= _1606;
    end
    assign _1610 = _1609[18:18];
    assign _1611 = ~ _1610;
    assign _1613 = { _1611,
                     _1612 };
    assign _1661 = _1613 < _1660;
    assign _1675 = _1661 & _1674;
    assign _877 = g_mode == _2878;
    assign _1594 = _1565 | _877;
    assign _1593 = _1585 & _1589;
    assign _1595 = _1593 & _1594;
    assign _1676 = _1595 & _1675;
    assign _1694 = _1676 & _1693;
    assign _1696 = _1694 & _1695;
    assign _1722 = _1696 ? _1721 : _1720;
    assign _345 = host_lane1_code;
    assign _1589 = _345 == _1490;
    assign _1590 = ~ _1589;
    assign _1587 = g_mode == _1489;
    assign _1591 = _1587 | _1590;
    assign _1584 = ~ _349;
    always @(posedge _436) begin
        if (_434)
            _1581 <= _1336;
        else
            _1581 <= _1578;
    end
    assign _1574 = _478[7:7];
    assign _1573 = _478[6:6];
    assign _1572 = _478[5:5];
    assign _1571 = _478[4:4];
    assign _1570 = _478[3:3];
    assign _1569 = _478[2:2];
    assign _1568 = _478[1:1];
    assign _1567 = _478[0:0];
    assign _347 = host_lane1_data_pin;
    always @* begin
        case (_347)
        0:
            _1575 <= _1567;
        1:
            _1575 <= _1568;
        2:
            _1575 <= _1569;
        3:
            _1575 <= _1570;
        4:
            _1575 <= _1571;
        5:
            _1575 <= _1572;
        6:
            _1575 <= _1573;
        default:
            _1575 <= _1574;
        endcase
    end
    always @(posedge _436) begin
        if (_434)
            _1578 <= _1336;
        else
            _1578 <= _1575;
    end
    assign _1582 = _1578 ^ _1581;
    assign _1583 = _351 & _1582;
    assign _1585 = _1583 & _1584;
    assign _1592 = _1585 & _1591;
    assign _1725 = _1592 ? _1724 : _1722;
    assign _349 = host_lane1_clk_pin_en;
    assign _1746 = _349 ? _1745 : _1725;
    assign _351 = host_lane1_dir;
    assign _1566 = _1565 & _351;
    assign _1747 = _1566 & _1746;
    assign _5556 = _1747 ? _5555 : _5504;
    assign _1791 = _406 == _2770;
    assign _5558 = _1791 ? _3680 : _5556;
    assign _5264 = _406 == _2769;
    assign _5565 = _5264 ? _5564 : _5558;
    assign _2453 = _406 == _2771;
    assign _5572 = _2453 ? _5571 : _5565;
    assign _2450 = _406 == _2412;
    assign _2451 = _2450 | _443;
    assign _5574 = _2451 ? _3680 : _5572;
    assign _352 = _5574;
    always @(posedge _436) begin
        if (_434)
            g_mode <= _3680;
        else
            g_mode <= _352;
    end
    assign _1565 = g_mode == _1490;
    assign _1797 = _1565 | _1796;
    assign _1799 = _1797 & _1798;
    assign _1808 = _1799 & _1807;
    assign _2710 = _1808 & _2709;
    assign _2716 = _2710 & _2715;
    assign _2720 = _2716 & _2719;
    assign _2701 = ~ _405;
    assign _2702 = _389 & _2701;
    assign _2703 = ~ _2702;
    assign _2704 = _2700 & _2703;
    assign _2721 = _2704 | _2720;
    assign _2686 = f_a_tx_op == _1490;
    assign _2684 = f_a_tx_op == _1489;
    assign _2687 = _2684 | _2686;
    assign _5575 = f_act_en & _2687;
    assign _5576 = _5575 | _2721;
    assign _353 = _5576;
    assign _5578 = _353 & _5577;
    assign _5581 = _5578 ? _5580 : _4106;
    assign _354 = _5581;
    always @(posedge _436) begin
        if (_434)
            _4106 <= _2889;
        else
            _4106 <= _354;
    end
    always @* begin
        case (_4106)
        0:
            _4310 <= _4123;
        1:
            _4310 <= _4129;
        2:
            _4310 <= _4135;
        3:
            _4310 <= _4141;
        4:
            _4310 <= _4147;
        5:
            _4310 <= _4153;
        6:
            _4310 <= _4159;
        7:
            _4310 <= _4165;
        8:
            _4310 <= _4171;
        9:
            _4310 <= _4177;
        10:
            _4310 <= _4183;
        11:
            _4310 <= _4189;
        12:
            _4310 <= _4195;
        13:
            _4310 <= _4201;
        14:
            _4310 <= _4207;
        15:
            _4310 <= _4213;
        16:
            _4310 <= _4219;
        17:
            _4310 <= _4225;
        18:
            _4310 <= _4231;
        19:
            _4310 <= _4237;
        20:
            _4310 <= _4243;
        21:
            _4310 <= _4249;
        22:
            _4310 <= _4255;
        23:
            _4310 <= _4261;
        24:
            _4310 <= _4267;
        25:
            _4310 <= _4273;
        26:
            _4310 <= _4279;
        27:
            _4310 <= _4285;
        28:
            _4310 <= _4291;
        29:
            _4310 <= _4297;
        30:
            _4310 <= _4303;
        default:
            _4310 <= _4309;
        endcase
    end
    assign _4311 = _4310[7:0];
    assign _4764 = ~ _405;
    assign _4765 = _389 & _4764;
    assign _4766 = _4765 ? _221 : _4311;
    assign _355 = _2288;
    assign _2697 = ~ _355;
    assign _2695 = ~ _405;
    assign _2696 = _389 & _2695;
    assign _2698 = _2696 ? _2697 : f_tx_empty;
    assign _4768 = _2698 ? _1496 : _4766;
    assign _5588 = g_byte_0[7:1];
    assign _5589 = { _2432,
                     _5588 };
    assign _5586 = g_byte_0[6:0];
    assign _5587 = { _5586,
                     _2432 };
    assign _5590 = _358 ? _5589 : _5587;
    assign _5591 = _2096 ? _5590 : _5585;
    assign _5592 = _2087 ? _5591 : _5585;
    assign _5593 = _2072 ? _5592 : _5585;
    assign _5594 = _2441 ? _5585 : _5593;
    assign _5582 = g_data_left_0 ? _4769 : g_byte_0;
    assign _5583 = _2071 ? g_byte_0 : _5582;
    assign _5584 = _2132 ? _5583 : g_byte_0;
    assign _5585 = _2124 ? _5584 : g_byte_0;
    assign _5595 = _2063 ? _5594 : _5585;
    assign _356 = _5595;
    always @(posedge _436) begin
        if (_434)
            g_byte_0 <= _1498;
        else
            g_byte_0 <= _356;
    end
    assign _4769 = _2693 ? _4768 : g_byte_0;
    assign _4770 = _4769[0:0];
    assign _4778 = { _4770,
                     _4771,
                     _4772,
                     _4773,
                     _4774,
                     _4775,
                     _4776,
                     _4777 };
    assign _358 = host_lane0_lsb_first;
    assign _4779 = _358 ? _4769 : _4778;
    assign _4780 = _4779[0:0];
    assign _5603 = g_bitpos_0 + _2442;
    assign _5604 = _2096 ? _5603 : _5601;
    assign _5605 = _2087 ? _5604 : _5601;
    assign _5606 = _2072 ? _5605 : _5601;
    assign _5607 = _2441 ? _5601 : _5606;
    assign _5597 = g_bitpos_0 + _2442;
    assign _5598 = g_data_left_0 ? _5597 : g_bitpos_0;
    assign _5599 = _2071 ? g_bitpos_0 : _5598;
    assign _5600 = _2132 ? _5599 : g_bitpos_0;
    assign _5601 = _2124 ? _5600 : g_bitpos_0;
    assign _5608 = _2063 ? _5607 : _5601;
    assign _5610 = _2392 ? _1344 : _5608;
    assign _359 = _5610;
    always @(posedge _436) begin
        if (_434)
            g_bitpos_0 <= _1344;
        else
            g_bitpos_0 <= _359;
    end
    always @* begin
        case (g_bitpos_0)
        0:
            _4788 <= _4780;
        1:
            _4788 <= _4781;
        2:
            _4788 <= _4782;
        3:
            _4788 <= _4783;
        4:
            _4788 <= _4784;
        5:
            _4788 <= _4785;
        6:
            _4788 <= _4786;
        default:
            _4788 <= _4787;
        endcase
    end
    assign _361 = host_lane0_crc_inv;
    assign _363 = host_lane0_init;
    assign _5663 = g_crc_0[30:0];
    assign _5665 = { _5663,
                     _1336 };
    assign _5656 = g_crc_0[31:31];
    assign _5657 = _2432 ^ _5656;
    assign _5659 = _5657 ? _372 : _2909;
    assign _5653 = g_crc_0[30:0];
    assign _5655 = { _5653,
                     _1336 };
    assign _5660 = _5655 ^ _5659;
    assign _365 = host_lane0_len_pos;
    assign _5649 = g_cnt_0[5:0];
    assign _5650 = _5649 < _365;
    assign _5651 = ~ _5650;
    assign _5644 = g_cnt_0[15:6];
    assign _5646 = _5644 == _1348;
    assign _5647 = ~ _5646;
    assign _367 = host_lane0_crc_resid;
    assign _5643 = ~ _367;
    assign _5648 = _5643 | _5647;
    assign _5652 = _5648 | _5651;
    assign _5661 = _5652 ? _5660 : _5642;
    assign _5662 = _2087 ? _5661 : _5642;
    assign _369 = host_lane0_crc_width;
    assign _5620 = g_left_0 - _4573;
    assign _5621 = _4626 ? _5620 : _5618;
    assign _5622 = _2072 ? _5621 : _5618;
    assign _5623 = _2441 ? _5618 : _5622;
    assign _5614 = g_left_0 - _4573;
    assign _5615 = g_data_left_0 ? g_left_0 : _5614;
    assign _5616 = _2071 ? g_left_0 : _5615;
    assign _5617 = _2132 ? _5616 : g_left_0;
    assign _5618 = _2124 ? _5617 : g_left_0;
    assign _5624 = _2063 ? _5623 : _5618;
    assign _5625 = _5612 ? _369 : _5624;
    assign _5627 = _2392 ? _1472 : _5625;
    assign _370 = _5627;
    always @(posedge _436) begin
        if (_434)
            g_left_0 <= _1472;
        else
            g_left_0 <= _370;
    end
    assign _2130 = g_left_0 == _1472;
    assign _2131 = ~ _2130;
    assign _4624 = ~ g_data_left_0;
    assign _4623 = _2063 & _2072;
    assign _4625 = _4623 & _4624;
    assign _4626 = _4625 & _2131;
    assign _5666 = _4626 ? _5665 : _5662;
    assign _2072 = ~ _2071;
    assign _5667 = _2072 ? _5666 : _5642;
    assign _5668 = _2441 ? _5642 : _5667;
    assign _372 = host_lane0_poly;
    assign _5634 = g_crc_0[31:31];
    assign _5635 = _4790 ^ _5634;
    assign _5637 = _5635 ? _372 : _2909;
    assign _5631 = g_crc_0[30:0];
    assign _5633 = { _5631,
                     _1336 };
    assign _5638 = _5633 ^ _5637;
    assign _5628 = g_crc_0[30:0];
    assign _5630 = { _5628,
                     _1336 };
    assign _5639 = g_data_left_0 ? _5638 : _5630;
    assign _5640 = _2071 ? g_crc_0 : _5639;
    assign _5641 = _2132 ? _5640 : g_crc_0;
    assign _5642 = _2124 ? _5641 : g_crc_0;
    assign _5669 = _2063 ? _5668 : _5642;
    assign _5670 = _2392 ? _363 : _5669;
    assign _5672 = _2390 ? _2909 : _5670;
    assign _373 = _5672;
    always @(posedge _436) begin
        if (_434)
            g_crc_0 <= _2909;
        else
            g_crc_0 <= _373;
    end
    assign _4630 = g_crc_0[31:31];
    assign _4631 = _4630 ^ _361;
    assign _4789 = g_data_left_0 ? _4788 : _4631;
    assign _4790 = _2071 ? _2438 : _4789;
    assign _5673 = _2132 ? _4790 : g_last_0;
    assign _5674 = _2124 ? _5673 : g_last_0;
    assign _5676 = _2063 ? _5675 : _5674;
    assign _5678 = _2392 ? _2726 : _5676;
    assign _374 = _5678;
    always @(posedge _436) begin
        if (_434)
            g_last_0 <= vdd;
        else
            g_last_0 <= _374;
    end
    assign _2437 = ~ g_last_0;
    assign _2434 = _381 == _1489;
    assign _2438 = _2434 ? _2437 : gnd;
    assign _5680 = _399 == _1489;
    assign _5681 = _5680 ? _1897 : g_prev_0;
    assign _5682 = _2063 ? _5681 : g_prev_0;
    assign _5684 = _2392 ? _2726 : _5682;
    assign _375 = _5684;
    always @(posedge _436) begin
        if (_434)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _375;
    end
    assign _2431 = _1897 == g_prev_0;
    assign _5685 = _1992 ? _1897 : _2427;
    assign _5686 = _2063 ? _2427 : _5685;
    assign _376 = _5686;
    always @(posedge _436) begin
        if (_434)
            _2427 <= _1336;
        else
            _2427 <= _376;
    end
    assign _2423 = ~ _1992;
    assign _5688 = _1992 ? _2726 : _2421;
    assign _5690 = _2063 ? _1336 : _5688;
    assign _5692 = _2392 ? _1336 : _5690;
    assign _377 = _5692;
    always @(posedge _436) begin
        if (_434)
            _2421 <= _1336;
        else
            _2421 <= _377;
    end
    assign _2417 = ~ _401;
    assign _2418 = _1908 & _2417;
    assign _2422 = _2418 & _2421;
    assign _2424 = _2422 & _2423;
    assign _2428 = _2424 ? _2427 : _1897;
    assign _2416 = _399 == _1489;
    assign _2432 = _2416 ? _2431 : _2428;
    assign _2439 = _2432 == _2438;
    assign _2440 = ~ _2439;
    assign _2441 = _2071 & _2440;
    assign _5703 = _2441 ? _5698 : _5702;
    assign _5694 = g_cnt_0 + _6007;
    assign _5695 = g_data_left_0 ? _5694 : g_cnt_0;
    assign _5696 = _2071 ? g_cnt_0 : _5695;
    assign _5697 = _2132 ? _5696 : g_cnt_0;
    assign _5698 = _2124 ? _5697 : g_cnt_0;
    assign _5704 = _2063 ? _5703 : _5698;
    assign _5706 = _2392 ? _1448 : _5704;
    assign _378 = _5706;
    always @(posedge _436) begin
        if (_434)
            g_cnt_0 <= _1448;
        else
            g_cnt_0 <= _378;
    end
    assign g_data_left_0 = g_cnt_0 < _2085;
    assign _2125 = _2071 | g_data_left_0;
    assign _2132 = _2125 | _2131;
    assign _5723 = _2132 ? _5722 : g_run_0;
    assign _5724 = _2124 ? _5723 : g_run_0;
    assign _5742 = _2063 ? _5741 : _5724;
    assign _5744 = _2392 ? _1344 : _5742;
    assign _379 = _5744;
    always @(posedge _436) begin
        if (_434)
            g_run_0 <= _1344;
        else
            g_run_0 <= _379;
    end
    assign _2070 = g_run_0 == _207;
    assign _381 = host_lane0_stuff;
    assign _2065 = _381 == _3680;
    assign _2066 = ~ _2065;
    assign _2071 = _2066 & _2070;
    assign _2689 = ~ _2071;
    assign _2690 = _2689 & g_data_left_0;
    assign _2693 = _2690 & _2692;
    assign _2059 = ~ _2053;
    assign _2060 = _2056 & _2059;
    always @(posedge _436) begin
        if (_434)
            _2056 <= _1336;
        else
            _2056 <= _2053;
    end
    assign _2057 = ~ _2056;
    assign _2049 = _478[7:7];
    assign _2048 = _478[6:6];
    assign _2047 = _478[5:5];
    assign _2046 = _478[4:4];
    assign _2045 = _478[3:3];
    assign _2044 = _478[2:2];
    assign _2043 = _478[1:1];
    assign _2042 = _478[0:0];
    assign _383 = host_lane0_clk_pin;
    always @* begin
        case (_383)
        0:
            _2050 <= _2042;
        1:
            _2050 <= _2043;
        2:
            _2050 <= _2044;
        3:
            _2050 <= _2045;
        4:
            _2050 <= _2046;
        5:
            _2050 <= _2047;
        6:
            _2050 <= _2048;
        default:
            _2050 <= _2049;
        endcase
    end
    always @(posedge _436) begin
        if (_434)
            _2053 <= _1336;
        else
            _2053 <= _2050;
    end
    assign _2058 = _2053 & _2057;
    assign _385 = host_lane0_clk_edge;
    assign _2061 = _385 ? _2060 : _2058;
    assign _2120 = g_ph_0 == _1448;
    assign _2017 = _1992 & _2016;
    assign _2018 = _2017 & g_hoff_0;
    assign _2117 = ~ _2018;
    assign _2116 = ~ _2012;
    assign _2118 = _2116 & _2117;
    assign _2121 = _2118 & _2120;
    assign _2122 = _1911 ? vdd : _2121;
    assign _2123 = _401 ? _2061 : _2122;
    assign _2114 = ~ _405;
    assign _2113 = _1884 | _2112;
    assign _2115 = _2113 & _2114;
    assign _2124 = _2115 & _2123;
    assign _2694 = _2124 & _2693;
    assign _2700 = _2694 & _2699;
    assign _5745 = ~ _405;
    assign _5746 = _389 & _5745;
    assign _5747 = _5746 & _2700;
    assign _5751 = _5747 ? _1336 : _5749;
    assign _5423 = _406 == _2442;
    assign _5753 = _5423 ? _1336 : _5751;
    assign _5436 = _406 == _2412;
    assign _5434 = _406 == _2411;
    assign _5437 = _5434 | _5436;
    assign _5438 = _5437 | _443;
    assign _5755 = _5438 ? _1336 : _5753;
    assign _386 = _5755;
    always @(posedge _436) begin
        if (_434)
            _2288 <= _1336;
        else
            _2288 <= _386;
    end
    assign _5757 = _2288 | _5756;
    assign _387 = _5757;
    assign _2109 = ~ _405;
    assign _389 = host_pkt0_en;
    assign _2110 = _389 & _2109;
    assign _2111 = _1906 & _2110;
    assign _2112 = _2111 & _387;
    assign _4818 = _1906 & _1904;
    assign _4817 = _1884 | _863;
    assign _4819 = _4817 | _4818;
    assign _4820 = _4819 | _2112;
    assign _4822 = _4820 & _4821;
    assign _5768 = _4822 ? _5767 : g_ph_0;
    assign _5770 = _2392 ? _1448 : _5768;
    assign _390 = _5770;
    always @(posedge _436) begin
        if (_434)
            g_ph_0 <= _1448;
        else
            g_ph_0 <= _390;
    end
    assign _2013 = g_ph_0 < _1998;
    assign _1943 = _1619[7:7];
    assign _1942 = _1619[6:6];
    assign _1941 = _1619[5:5];
    assign _1940 = _1619[4:4];
    assign _1939 = _1619[3:3];
    assign _1938 = _1619[2:2];
    assign _1937 = _1619[1:1];
    assign _392 = pins_hn;
    always @(posedge _436) begin
        if (_434)
            _1619 <= _1498;
        else
            _1619 <= _392;
    end
    assign _1936 = _1619[0:0];
    always @* begin
        case (_397)
        0:
            _1944 <= _1936;
        1:
            _1944 <= _1937;
        2:
            _1944 <= _1938;
        3:
            _1944 <= _1939;
        4:
            _1944 <= _1940;
        5:
            _1944 <= _1941;
        6:
            _1944 <= _1942;
        default:
            _1944 <= _1943;
        endcase
    end
    always @(posedge _436) begin
        if (_434)
            _1947 <= _1336;
        else
            _1947 <= _1944;
    end
    assign _1948 = _1947 == _1897;
    assign _1967 = ~ g_hoff_0;
    assign _1968 = _1967 & _1948;
    assign _2016 = _1968 ? _2015 : _2013;
    assign _2007 = _1972[17:0];
    assign _2005 = _1972[18:18];
    assign _2006 = ~ _2005;
    assign _2008 = { _2006,
                     _2007 };
    assign _2003 = _2000[17:0];
    assign _1994 = _395[15:1];
    assign _1995 = { _1336,
                     _1994 };
    always @(posedge _436) begin
        if (_434)
            _1998 <= _1448;
        else
            _1998 <= _1995;
    end
    assign _2000 = { gnd,
                     _1998,
                     _1489 };
    assign _2001 = _2000[18:18];
    assign _2002 = ~ _2001;
    assign _2004 = { _2002,
                     _2003 };
    assign _2009 = _2004 < _2008;
    assign _5771 = _2009 | _2016;
    assign _5772 = _1992 & _5771;
    assign _5777 = _5772 ? _5776 : _5775;
    assign _5779 = _2392 ? _1336 : _5777;
    assign _393 = _5779;
    always @(posedge _436) begin
        if (_434)
            g_hoff_0 <= _1336;
        else
            g_hoff_0 <= _393;
    end
    assign _1950 = g_hoff_0 & _1949;
    assign _1966 = _1950 ? _1965 : _1964;
    assign _1972 = { _1966,
                     _1971,
                     vdd };
    assign _1973 = _1972[18:18];
    assign _1974 = ~ _1973;
    assign _1976 = { _1974,
                     _1975 };
    assign _1931 = _1928[17:0];
    assign _1924 = { _1344,
                     _395 };
    assign _395 = host_lane0_div_int;
    assign _1917 = _395[15:1];
    assign _1918 = { _1336,
                     _1917 };
    assign _1919 = { _1344,
                     _1918 };
    assign _1920 = _1919[16:0];
    assign _1922 = { _1920,
                     _3680 };
    assign _1925 = _1922 - _1924;
    always @(posedge _436) begin
        if (_434)
            _1928 <= _1984;
        else
            _1928 <= _1925;
    end
    assign _1929 = _1928[18:18];
    assign _1930 = ~ _1929;
    assign _1932 = { _1930,
                     _1931 };
    assign _1977 = _1932 < _1976;
    assign _1991 = _1977 & _1990;
    assign _863 = g_mode_0 == _2878;
    assign _1913 = _1884 | _863;
    assign _1912 = _1904 & _1908;
    assign _1914 = _1912 & _1913;
    assign _1992 = _1914 & _1991;
    assign _2010 = _1992 & _2009;
    assign _2012 = _2010 & _2011;
    assign _2038 = _2012 ? _2037 : _2036;
    assign _1908 = _399 == _1490;
    assign _1909 = ~ _1908;
    assign _1906 = g_mode_0 == _1489;
    assign _1910 = _1906 | _1909;
    assign _1903 = ~ _401;
    always @(posedge _436) begin
        if (_434)
            _1900 <= _1336;
        else
            _1900 <= _1897;
    end
    assign _1893 = _478[7:7];
    assign _1892 = _478[6:6];
    assign _1891 = _478[5:5];
    assign _1890 = _478[4:4];
    assign _1889 = _478[3:3];
    assign _1888 = _478[2:2];
    assign _1887 = _478[1:1];
    assign _1886 = _478[0:0];
    assign _397 = host_lane0_data_pin;
    always @* begin
        case (_397)
        0:
            _1894 <= _1886;
        1:
            _1894 <= _1887;
        2:
            _1894 <= _1888;
        3:
            _1894 <= _1889;
        4:
            _1894 <= _1890;
        5:
            _1894 <= _1891;
        6:
            _1894 <= _1892;
        default:
            _1894 <= _1893;
        endcase
    end
    always @(posedge _436) begin
        if (_434)
            _1897 <= _1336;
        else
            _1897 <= _1894;
    end
    assign _1901 = _1897 ^ _1900;
    assign _1902 = _405 & _1901;
    assign _1904 = _1902 & _1903;
    assign _1911 = _1904 & _1910;
    assign _2041 = _1911 ? _2040 : _2038;
    assign _2062 = _401 ? _2061 : _2041;
    assign _399 = host_lane0_code;
    assign _2399 = _399 == _1490;
    assign _2400 = ~ _2399;
    assign _401 = host_lane0_clk_pin_en;
    assign _2396 = ~ _401;
    assign _403 = host_lane0_readback;
    assign _405 = host_lane0_dir;
    assign _2393 = ~ _405;
    assign _2394 = _1884 & _2393;
    assign _2395 = _2394 & _403;
    assign _2397 = _2395 & _2396;
    assign _2401 = _2397 & _2400;
    assign _2402 = _2401 & _2062;
    assign _2407 = _2402 & _2406;
    assign _5793 = _2407 ? _3680 : _5791;
    assign _5845 = _2063 ? _5844 : _5793;
    assign _2107 = _406 == _2411;
    assign _5847 = _2107 ? _3680 : _5845;
    assign _5612 = _406 == _2775;
    assign _5854 = _5612 ? _5853 : _5847;
    assign _2392 = _406 == _2442;
    assign _5861 = _2392 ? _5860 : _5854;
    assign _3730 = _971[90:88];
    assign _3729 = _965[90:88];
    assign _3728 = _959[90:88];
    assign _3727 = _474[90:88];
    always @* begin
        case (f_winner)
        0:
            f_w_tx_pin <= _3727;
        1:
            f_w_tx_pin <= _3728;
        2:
            f_w_tx_pin <= _3729;
        default:
            f_w_tx_pin <= _3730;
        endcase
    end
    assign _3723 = _971[87:87];
    assign _3722 = _965[87:87];
    assign _3721 = _959[87:87];
    assign _3720 = _474[87:87];
    always @* begin
        case (f_winner)
        0:
            _3724 <= _3720;
        1:
            _3724 <= _3721;
        2:
            _3724 <= _3722;
        default:
            _3724 <= _3723;
        endcase
    end
    assign _5780 = ~ _3724;
    assign _5781 = _1465 & _5780;
    assign _5783 = _5781 ? f_w_tx_pin : _1344;
    assign _406 = _5783;
    assign _2389 = _406 == _2412;
    assign _2390 = _2389 | _443;
    assign _5863 = _2390 ? _3680 : _5861;
    assign _407 = _5863;
    always @(posedge _436) begin
        if (_434)
            g_mode_0 <= _3680;
        else
            g_mode_0 <= _407;
    end
    assign _1884 = g_mode_0 == _1490;
    assign _1885 = _1884 & _405;
    assign _2063 = _1885 & _2062;
    assign _2073 = _2063 & _2072;
    assign _2087 = _2073 & g_data_left_0;
    assign _2096 = _2087 & _2095;
    assign g_rx_push_0 = _2096 & _2101;
    always @(posedge _436) begin
        if (_434)
            g_push_r_0 <= _1336;
        else
            g_push_r_0 <= g_rx_push_0;
    end
    assign _2150 = g_push_r_0 | _2149;
    assign _2515 = _2150 & _2514;
    assign _4715 = _2515 | _2554;
    assign _409 = host_rx_to_tx;
    assign _4716 = _409 & _4715;
    assign _410 = _4716;
    assign _4114 = _410 | _4113;
    assign _4116 = _4114 & _4115;
    assign _5864 = _4116 ^ _5578;
    assign _5870 = _5864 ? _5869 : _411;
    always @(posedge _436) begin
        if (_434)
            _5873 <= _1472;
        else
            _5873 <= _5870;
    end
    assign _411 = _5873;
    assign f_tx_empty = _411 == _1472;
    assign _5880 = ~ f_tx_empty;
    assign _5882 = _5880 & f_tx_head_mark;
    assign _5877 = f_a_tx_op == _1490;
    assign _2681 = _570[28:27];
    assign _2679 = _971[95:94];
    assign _2678 = _965[95:94];
    assign _2677 = _959[95:94];
    assign _2676 = _474[95:94];
    always @* begin
        case (f_winner)
        0:
            _2680 <= _2676;
        1:
            _2680 <= _2677;
        2:
            _2680 <= _2678;
        default:
            _2680 <= _2679;
        endcase
    end
    assign f_a_tx_op = f_entry_now ? _2681 : _2680;
    assign _5875 = f_a_tx_op == _1489;
    assign _5878 = _5875 | _5877;
    assign _5879 = f_act_en & _5878;
    assign _5883 = _5879 ? _5882 : f_tx_last;
    assign _412 = _5883;
    always @(posedge _436) begin
        if (_434)
            f_tx_last <= _1336;
        else
            f_tx_last <= _412;
    end
    assign _1079 = _959[62:62];
    assign _1078 = _1076 == _2267;
    assign _1080 = _1078 & _1079;
    assign _1081 = _1080 & f_tx_last;
    assign _1082 = ~ _1081;
    assign _1076 = _959[61:58];
    always @* begin
        case (_1076)
        0:
            _1083 <= _1082;
        1:
            _1083 <= _828;
        2:
            _1083 <= _832;
        3:
            _1083 <= _836;
        4:
            _1083 <= f_tx_empty;
        5:
            _1083 <= _840;
        6:
            _1083 <= f_flag6;
        7:
            _1083 <= _858;
        8:
            _1083 <= _863;
        9:
            _1083 <= _866;
        10:
            _1083 <= _869;
        11:
            _1083 <= _872;
        12:
            _1083 <= _877;
        13:
            _1083 <= _880;
        14:
            _1083 <= _891;
        default:
            _1083 <= _894;
        endcase
    end
    assign _1084 = _1083 ^ _1079;
    assign _1071 = _959[57:42];
    assign _1073 = _1071 == _1333;
    assign _1062 = _1008[57:42];
    assign _1063 = { gnd,
                     _1062 };
    assign _1064 = _1063 + _1051;
    always @(posedge _436) begin
        if (_434)
            _1067 <= _1403;
        else
            _1067 <= _1064;
    end
    assign _1068 = _1067 < _1007;
    assign _1069 = ~ _1068;
    assign _1058 = _959[41:26];
    assign _1060 = _1058 == _1448;
    assign _1051 = { _1387,
                     _1050 };
    assign _1009 = _1008[41:26];
    assign _1010 = { gnd,
                     _1009 };
    assign _1052 = _1010 + _1051;
    always @(posedge _436) begin
        if (_434)
            _1055 <= _1403;
        else
            _1055 <= _1052;
    end
    assign gnd = 1'b0;
    assign _1007 = { gnd,
                     _1004 };
    assign _1056 = _1007 < _1055;
    assign _1057 = ~ _1056;
    assign _1061 = _1057 | _1060;
    assign _1070 = _1061 & _1069;
    assign _5904 = { _1351,
                     _5903 };
    assign _5898 = _520 + _6007;
    assign _5894 = _520 == _1333;
    assign _5895 = ~ _5894;
    assign _5896 = f_tick & _5895;
    assign _5899 = _5896 ? _5898 : _520;
    assign _5891 = f_a_rst[2:2];
    assign _5892 = f_act_en & _5891;
    assign _5905 = _5892 ? _5904 : _5899;
    assign _5907 = _2804 ? _1448 : _5905;
    assign _413 = _5907;
    always @(posedge _436) begin
        if (_434)
            _520 <= _1448;
        else
            _520 <= _413;
    end
    assign _1312 = _1282[0:0];
    assign _1314 = _1312 ? _781 : _1344;
    assign _1309 = _1282[1:1];
    assign _1311 = _1309 ? _755 : _1344;
    assign _1315 = _1311 < _1314;
    assign _1316 = _1315 ? _1314 : _1311;
    assign _1304 = _1282[2:2];
    assign _1306 = _1304 ? _727 : _1344;
    assign _1301 = _1282[3:3];
    assign _1303 = _1301 ? _701 : _1344;
    assign _1307 = _1303 < _1306;
    assign _1308 = _1307 ? _1306 : _1303;
    assign _1317 = _1308 < _1316;
    assign _1318 = _1317 ? _1316 : _1308;
    assign _1294 = _1282[4:4];
    assign _1296 = _1294 ? _671 : _1344;
    assign _1291 = _1282[5:5];
    assign _1293 = _1291 ? _645 : _1344;
    assign _1297 = _1293 < _1296;
    assign _1298 = _1297 ? _1296 : _1293;
    assign _1286 = _1282[6:6];
    assign _1288 = _1286 ? _617 : _1344;
    assign _1281 = _547[511:400];
    assign _1282 = _1281[23:16];
    assign _1283 = _1282[7:7];
    assign _1285 = _1283 ? _591 : _1344;
    assign _1289 = _1285 < _1288;
    assign _1290 = _1289 ? _1288 : _1285;
    assign _1299 = _1290 < _1298;
    assign _1300 = _1299 ? _1298 : _1290;
    assign _1319 = _1300 < _1318;
    assign _1320 = _1319 ? _1318 : _1300;
    always @(posedge _436) begin
        if (_434)
            f_adjage3 <= _1344;
        else
            f_adjage3 <= _1320;
    end
    assign _1185 = _1155[0:0];
    assign _1187 = _1185 ? _781 : _1344;
    assign _1182 = _1155[1:1];
    assign _1184 = _1182 ? _755 : _1344;
    assign _1188 = _1184 < _1187;
    assign _1189 = _1188 ? _1187 : _1184;
    assign _1177 = _1155[2:2];
    assign _1179 = _1177 ? _727 : _1344;
    assign _1174 = _1155[3:3];
    assign _1176 = _1174 ? _701 : _1344;
    assign _1180 = _1176 < _1179;
    assign _1181 = _1180 ? _1179 : _1176;
    assign _1190 = _1181 < _1189;
    assign _1191 = _1190 ? _1189 : _1181;
    assign _1167 = _1155[4:4];
    assign _1169 = _1167 ? _671 : _1344;
    assign _1164 = _1155[5:5];
    assign _1166 = _1164 ? _645 : _1344;
    assign _1170 = _1166 < _1169;
    assign _1171 = _1170 ? _1169 : _1166;
    assign _1159 = _1155[6:6];
    assign _1161 = _1159 ? _617 : _1344;
    assign _1151 = _547[399:288];
    assign _1155 = _1151[23:16];
    assign _1156 = _1155[7:7];
    assign _1158 = _1156 ? _591 : _1344;
    assign _1162 = _1158 < _1161;
    assign _1163 = _1162 ? _1161 : _1158;
    assign _1172 = _1163 < _1171;
    assign _1173 = _1172 ? _1171 : _1163;
    assign _1192 = _1173 < _1191;
    assign _1193 = _1192 ? _1191 : _1173;
    always @(posedge _436) begin
        if (_434)
            f_adjage2 <= _1344;
        else
            f_adjage2 <= _1193;
    end
    assign _1042 = _1012[0:0];
    assign _1044 = _1042 ? _781 : _1344;
    assign _1039 = _1012[1:1];
    assign _1041 = _1039 ? _755 : _1344;
    assign _1045 = _1041 < _1044;
    assign _1046 = _1045 ? _1044 : _1041;
    assign _1034 = _1012[2:2];
    assign _1036 = _1034 ? _727 : _1344;
    assign _1031 = _1012[3:3];
    assign _1033 = _1031 ? _701 : _1344;
    assign _1037 = _1033 < _1036;
    assign _1038 = _1037 ? _1036 : _1033;
    assign _1047 = _1038 < _1046;
    assign _1048 = _1047 ? _1046 : _1038;
    assign _1024 = _1012[4:4];
    assign _1026 = _1024 ? _671 : _1344;
    assign _1021 = _1012[5:5];
    assign _1023 = _1021 ? _645 : _1344;
    assign _1027 = _1023 < _1026;
    assign _1028 = _1027 ? _1026 : _1023;
    assign _1016 = _1012[6:6];
    assign _1018 = _1016 ? _617 : _1344;
    assign _1008 = _547[287:176];
    assign _1012 = _1008[23:16];
    assign _1013 = _1012[7:7];
    assign _1015 = _1013 ? _591 : _1344;
    assign _1019 = _1015 < _1018;
    assign _1020 = _1019 ? _1018 : _1015;
    assign _1029 = _1020 < _1028;
    assign _1030 = _1029 ? _1028 : _1020;
    assign _1049 = _1030 < _1048;
    assign _1050 = _1049 ? _1048 : _1030;
    always @(posedge _436) begin
        if (_434)
            f_adjage1 <= _1344;
        else
            f_adjage1 <= _1050;
    end
    assign _779 = { _3680,
                    f_tick };
    assign _776 = f_tage0 + _2442;
    assign _5909 = _458 == _1490;
    assign _5911 = _5909 ? _1344 : f_tage0;
    assign _5908 = _458 == _1489;
    assign _5912 = _5908 ? _780 : _5911;
    assign _414 = _5912;
    always @(posedge _436) begin
        if (_434)
            f_tage0 <= _1344;
        else
            f_tage0 <= _414;
    end
    assign _771 = f_tage0 == _2769;
    assign _772 = ~ _771;
    assign _766 = f_changed[0:0];
    assign _773 = _766 & _772;
    assign _774 = _773 & f_tick;
    assign _777 = _774 ? _776 : f_tage0;
    assign _763 = f_changed[0:0];
    assign _764 = ~ _763;
    assign _762 = f_chg_now[0:0];
    assign _765 = _762 & _764;
    assign _780 = _765 ? _779 : _777;
    assign _759 = f_changed_all[0:0];
    assign _760 = f_in_fetch & _759;
    assign _781 = _760 ? _780 : _1344;
    assign _757 = _552[0:0];
    assign _782 = _757 ? _781 : _1344;
    assign _753 = { _3680,
                    f_tick };
    assign _750 = f_tage1 + _2442;
    assign _5914 = _458 == _1490;
    assign _5916 = _5914 ? _1344 : f_tage1;
    assign _5913 = _458 == _1489;
    assign _5917 = _5913 ? _754 : _5916;
    assign _415 = _5917;
    always @(posedge _436) begin
        if (_434)
            f_tage1 <= _1344;
        else
            f_tage1 <= _415;
    end
    assign _745 = f_tage1 == _2769;
    assign _746 = ~ _745;
    assign _740 = f_changed[1:1];
    assign _747 = _740 & _746;
    assign _748 = _747 & f_tick;
    assign _751 = _748 ? _750 : f_tage1;
    assign _737 = f_changed[1:1];
    assign _738 = ~ _737;
    assign _736 = f_chg_now[1:1];
    assign _739 = _736 & _738;
    assign _754 = _739 ? _753 : _751;
    assign _733 = f_changed_all[1:1];
    assign _734 = f_in_fetch & _733;
    assign _755 = _734 ? _754 : _1344;
    assign _731 = _552[1:1];
    assign _756 = _731 ? _755 : _1344;
    assign _783 = _756 < _782;
    assign _784 = _783 ? _782 : _756;
    assign _725 = { _3680,
                    f_tick };
    assign _722 = f_tage2 + _2442;
    assign _5919 = _458 == _1490;
    assign _5921 = _5919 ? _1344 : f_tage2;
    assign _5918 = _458 == _1489;
    assign _5922 = _5918 ? _726 : _5921;
    assign _416 = _5922;
    always @(posedge _436) begin
        if (_434)
            f_tage2 <= _1344;
        else
            f_tage2 <= _416;
    end
    assign _717 = f_tage2 == _2769;
    assign _718 = ~ _717;
    assign _712 = f_changed[2:2];
    assign _719 = _712 & _718;
    assign _720 = _719 & f_tick;
    assign _723 = _720 ? _722 : f_tage2;
    assign _709 = f_changed[2:2];
    assign _710 = ~ _709;
    assign _708 = f_chg_now[2:2];
    assign _711 = _708 & _710;
    assign _726 = _711 ? _725 : _723;
    assign _705 = f_changed_all[2:2];
    assign _706 = f_in_fetch & _705;
    assign _727 = _706 ? _726 : _1344;
    assign _703 = _552[2:2];
    assign _728 = _703 ? _727 : _1344;
    assign _699 = { _3680,
                    f_tick };
    assign _696 = f_tage3 + _2442;
    assign _5924 = _458 == _1490;
    assign _5926 = _5924 ? _1344 : f_tage3;
    assign _5923 = _458 == _1489;
    assign _5927 = _5923 ? _700 : _5926;
    assign _417 = _5927;
    always @(posedge _436) begin
        if (_434)
            f_tage3 <= _1344;
        else
            f_tage3 <= _417;
    end
    assign _691 = f_tage3 == _2769;
    assign _692 = ~ _691;
    assign _686 = f_changed[3:3];
    assign _693 = _686 & _692;
    assign _694 = _693 & f_tick;
    assign _697 = _694 ? _696 : f_tage3;
    assign _683 = f_changed[3:3];
    assign _684 = ~ _683;
    assign _682 = f_chg_now[3:3];
    assign _685 = _682 & _684;
    assign _700 = _685 ? _699 : _697;
    assign _679 = f_changed_all[3:3];
    assign _680 = f_in_fetch & _679;
    assign _701 = _680 ? _700 : _1344;
    assign _677 = _552[3:3];
    assign _702 = _677 ? _701 : _1344;
    assign _729 = _702 < _728;
    assign _730 = _729 ? _728 : _702;
    assign _785 = _730 < _784;
    assign _786 = _785 ? _784 : _730;
    assign _669 = { _3680,
                    f_tick };
    assign _666 = f_tage4 + _2442;
    assign _5929 = _458 == _1490;
    assign _5931 = _5929 ? _1344 : f_tage4;
    assign _5928 = _458 == _1489;
    assign _5932 = _5928 ? _670 : _5931;
    assign _418 = _5932;
    always @(posedge _436) begin
        if (_434)
            f_tage4 <= _1344;
        else
            f_tage4 <= _418;
    end
    assign _661 = f_tage4 == _2769;
    assign _662 = ~ _661;
    assign _656 = f_changed[4:4];
    assign _663 = _656 & _662;
    assign _664 = _663 & f_tick;
    assign _667 = _664 ? _666 : f_tage4;
    assign _653 = f_changed[4:4];
    assign _654 = ~ _653;
    assign _652 = f_chg_now[4:4];
    assign _655 = _652 & _654;
    assign _670 = _655 ? _669 : _667;
    assign _649 = f_changed_all[4:4];
    assign _650 = f_in_fetch & _649;
    assign _671 = _650 ? _670 : _1344;
    assign _647 = _552[4:4];
    assign _672 = _647 ? _671 : _1344;
    assign _643 = { _3680,
                    f_tick };
    assign _640 = f_tage5 + _2442;
    assign _5934 = _458 == _1490;
    assign _5936 = _5934 ? _1344 : f_tage5;
    assign _5933 = _458 == _1489;
    assign _5937 = _5933 ? _644 : _5936;
    assign _419 = _5937;
    always @(posedge _436) begin
        if (_434)
            f_tage5 <= _1344;
        else
            f_tage5 <= _419;
    end
    assign _635 = f_tage5 == _2769;
    assign _636 = ~ _635;
    assign _630 = f_changed[5:5];
    assign _637 = _630 & _636;
    assign _638 = _637 & f_tick;
    assign _641 = _638 ? _640 : f_tage5;
    assign _627 = f_changed[5:5];
    assign _628 = ~ _627;
    assign _626 = f_chg_now[5:5];
    assign _629 = _626 & _628;
    assign _644 = _629 ? _643 : _641;
    assign _623 = f_changed_all[5:5];
    assign _624 = f_in_fetch & _623;
    assign _645 = _624 ? _644 : _1344;
    assign _621 = _552[5:5];
    assign _646 = _621 ? _645 : _1344;
    assign _673 = _646 < _672;
    assign _674 = _673 ? _672 : _646;
    assign _615 = { _3680,
                    f_tick };
    assign _612 = f_tage6 + _2442;
    assign _5939 = _458 == _1490;
    assign _5941 = _5939 ? _1344 : f_tage6;
    assign _5938 = _458 == _1489;
    assign _5942 = _5938 ? _616 : _5941;
    assign _420 = _5942;
    always @(posedge _436) begin
        if (_434)
            f_tage6 <= _1344;
        else
            f_tage6 <= _420;
    end
    assign _607 = f_tage6 == _2769;
    assign _608 = ~ _607;
    assign _602 = f_changed[6:6];
    assign _609 = _602 & _608;
    assign _610 = _609 & f_tick;
    assign _613 = _610 ? _612 : f_tage6;
    assign _599 = f_changed[6:6];
    assign _600 = ~ _599;
    assign _598 = f_chg_now[6:6];
    assign _601 = _598 & _600;
    assign _616 = _601 ? _615 : _613;
    assign _595 = f_changed_all[6:6];
    assign _596 = f_in_fetch & _595;
    assign _617 = _596 ? _616 : _1344;
    assign _593 = _552[6:6];
    assign _618 = _593 ? _617 : _1344;
    assign _589 = { _3680,
                    f_tick };
    assign _586 = f_tage7 + _2442;
    assign _5944 = _458 == _1490;
    assign _5946 = _5944 ? _1344 : f_tage7;
    assign _5943 = _458 == _1489;
    assign _5947 = _5943 ? _590 : _5946;
    assign _421 = _5947;
    always @(posedge _436) begin
        if (_434)
            f_tage7 <= _1344;
        else
            f_tage7 <= _421;
    end
    assign _567 = f_tage7 == _2769;
    assign _568 = ~ _567;
    assign _562 = f_changed[7:7];
    assign _569 = _562 & _568;
    assign _584 = _569 & f_tick;
    assign _587 = _584 ? _586 : f_tage7;
    assign _559 = f_changed[7:7];
    assign _560 = ~ _559;
    assign _558 = f_chg_now[7:7];
    assign _561 = _558 & _560;
    assign _590 = _561 ? _589 : _587;
    assign _555 = f_changed_all[7:7];
    assign _556 = f_in_fetch & _555;
    assign _591 = _556 ? _590 : _1344;
    assign _5950 = f_beat == _2442;
    assign _5951 = _5950 ? _426 : _472;
    assign _5948 = _458 == _1489;
    assign _5952 = _5948 ? _5951 : _472;
    assign _422 = _5952;
    always @(posedge _436) begin
        if (_434)
            _472 <= _462;
        else
            _472 <= _422;
    end
    assign _544 = f_beat == _2442;
    assign _545 = f_in_fetch & _544;
    assign _546 = _545 ? _426 : _472;
    assign _5955 = f_beat == _2411;
    assign _5956 = _5955 ? _426 : _469;
    assign _5953 = _458 == _1489;
    assign _5957 = _5953 ? _5956 : _469;
    assign _423 = _5957;
    always @(posedge _436) begin
        if (_434)
            _469 <= _462;
        else
            _469 <= _423;
    end
    assign _540 = f_beat == _2411;
    assign _541 = f_in_fetch & _540;
    assign _542 = _541 ? _426 : _469;
    assign _5960 = f_beat == _2775;
    assign _5961 = _5960 ? _426 : _466;
    assign _5958 = _458 == _1489;
    assign _5962 = _5958 ? _5961 : _466;
    assign _424 = _5962;
    always @(posedge _436) begin
        if (_434)
            _466 <= _462;
        else
            _466 <= _424;
    end
    assign _536 = f_beat == _2775;
    assign _537 = f_in_fetch & _536;
    assign _538 = _537 ? _426 : _466;
    assign _426 = ram_rec_rdata;
    assign _532 = f_beat == _2412;
    assign _533 = f_in_fetch & _532;
    assign _534 = _533 ? _426 : _463;
    assign _547 = { _534,
                    _538,
                    _542,
                    _546 };
    assign _548 = _547[175:64];
    assign _552 = _548[23:16];
    assign _553 = _552[7:7];
    assign _592 = _553 ? _591 : _1344;
    assign _619 = _592 < _618;
    assign _620 = _619 ? _618 : _592;
    assign _675 = _620 < _674;
    assign _676 = _675 ? _674 : _620;
    assign _787 = _676 < _786;
    assign _788 = _787 ? _786 : _676;
    always @(posedge _436) begin
        if (_434)
            f_adjage0 <= _1344;
        else
            f_adjage0 <= _788;
    end
    always @* begin
        case (f_winner)
        0:
            _5901 <= f_adjage0;
        1:
            _5901 <= f_adjage1;
        2:
            _5901 <= f_adjage2;
        default:
            _5901 <= f_adjage3;
        endcase
    end
    assign _5903 = f_entry_now ? _1344 : _5901;
    assign _5977 = { _1351,
                     _5903 };
    assign _5974 = _517 + _6007;
    assign _5970 = _517 == _1333;
    assign _5971 = ~ _5970;
    assign _581 = 9'b111111111;
    assign _582 = _574 == _581;
    assign _579 = 6'b111111;
    assign _578 = _574[5:0];
    assign _580 = _578 == _579;
    assign _5963 = 9'b000000001;
    assign _5964 = _574 + _5963;
    assign _5966 = _2804 ? _4305 : _5964;
    assign _427 = _5966;
    always @(posedge _436) begin
        if (_434)
            _574 <= _4305;
        else
            _574 <= _427;
    end
    assign _575 = _574[2:0];
    assign _577 = _575 == _2769;
    assign _571 = _570[63:62];
    always @* begin
        case (_571)
        0:
            f_tick <= vdd;
        1:
            f_tick <= _577;
        2:
            f_tick <= _580;
        default:
            f_tick <= _582;
        endcase
    end
    assign _5972 = f_tick & _5971;
    assign _5975 = _5972 ? _5974 : _517;
    assign _5967 = f_a_rst[1:1];
    assign _5968 = f_act_en & _5967;
    assign _5978 = _5968 ? _5977 : _5975;
    assign _5980 = _2804 ? _1448 : _5978;
    assign _428 = _5980;
    always @(posedge _436) begin
        if (_434)
            _517 <= _1448;
        else
            _517 <= _428;
    end
    assign _1003 = _959[25:24];
    always @* begin
        case (_1003)
        0:
            _1004 <= f_clk0;
        1:
            _1004 <= _517;
        2:
            _1004 <= _520;
        default:
            _1004 <= _520;
        endcase
    end
    assign _1006 = _1004 == _1333;
    assign _1074 = _1006 ? _1073 : _1070;
    assign _500 = { f_in_eval,
                    f_in_eval };
    assign _501 = { _500,
                    _500 };
    assign _502 = { _501,
                    _501 };
    assign _971 = _473[511:400];
    assign f_chgmask3 = _971[23:16];
    assign _965 = _473[399:288];
    assign f_chgmask2 = _965[23:16];
    assign f_chgmask0 = _474[23:16];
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
    assign _5987 = _1465 ? _5986 : _1498;
    assign _5988 = ~ _5987;
    assign f_watch = _570[57:50];
    assign _5983 = ~ f_watch;
    assign _5984 = f_changed_all & _5983;
    assign _5989 = _5984 & _5988;
    assign _430 = host_keep_chg;
    assign _5981 = f_in_eval & _430;
    assign _5990 = _5981 ? _5989 : _1498;
    always @(posedge _436) begin
        if (_434)
            _5993 <= _1498;
        else
            _5993 <= _5990;
    end
    assign f_kept = _5993;
    assign _503 = f_kept & _502;
    always @(posedge _436) begin
        if (_434)
            _497 <= _1498;
        else
            _497 <= _481;
    end
    assign f_chg_now = _481 ^ _497;
    assign _5995 = _458 == _1490;
    assign _5997 = _5995 ? _1498 : f_changed;
    assign _5994 = _458 == _1489;
    assign _5998 = _5994 ? f_changed_all : _5997;
    assign _6000 = _2804 ? _1498 : _5998;
    assign _432 = _6000;
    always @(posedge _436) begin
        if (_434)
            f_changed <= _1498;
        else
            f_changed <= _432;
    end
    assign _499 = f_changed | f_chg_now;
    assign f_changed_all = _499 | _503;
    assign _997 = f_changed_all & f_chgmask1;
    assign _999 = _997 == _1498;
    assign _1000 = ~ _999;
    assign f_chgmask1 = _959[23:16];
    assign _996 = f_chgmask1 == _1498;
    assign _1001 = _996 | _1000;
    assign _990 = _959[7:0];
    assign _988 = _959[15:8];
    assign vdd = 1'b1;
    assign _434 = clear;
    assign _436 = clock;
    assign _438 = pins_in;
    always @(posedge _436) begin
        if (_434)
            _478 <= _1498;
        else
            _478 <= _438;
    end
    always @(posedge _436) begin
        if (_434)
            _481 <= _1498;
        else
            _481 <= _478;
    end
    assign _989 = _481 ^ _988;
    assign _991 = _989 & _990;
    assign _993 = _991 == _1498;
    assign _959 = _473[287:176];
    assign f_valid1 = _959[111:111];
    assign _994 = f_valid1 & _993;
    assign _1002 = _994 & _1001;
    assign _1075 = _1002 & _1074;
    assign _1085 = _1075 & _1084;
    assign _1124 = _1085 & _1123;
    assign _1125 = f_in_eval & _1124;
    assign _1129 = _1125 & _1128;
    assign f_fire1 = _1129 & _986;
    assign _1278 = f_fire1 ? _1489 : _1276;
    assign f_winner = f_fire0 ? _3680 : _1278;
    always @* begin
        case (f_winner)
        0:
            _5888 <= _5884;
        1:
            _5888 <= _5885;
        2:
            _5888 <= _5886;
        default:
            _5888 <= _5887;
        endcase
    end
    assign f_a_rst = f_entry_now ? _5889 : _5888;
    assign _6001 = f_a_rst[0:0];
    assign _2588 = f_beat == _2412;
    assign f_in_fetch = _458 == _1489;
    assign f_entry_now = f_in_fetch & _2588;
    assign f_act_en = f_entry_now | _1465;
    assign _6002 = f_act_en & _6001;
    assign _6012 = _6002 ? _6011 : _6009;
    assign _6014 = _2804 ? _1448 : _6012;
    assign _439 = _6014;
    always @(posedge _436) begin
        if (_434)
            f_clk0 <= _1448;
        else
            f_clk0 <= _439;
    end
    assign _2858 = _570[33:32];
    always @* begin
        case (_2858)
        0:
            _2859 <= f_clk0;
        1:
            _2859 <= _517;
        2:
            _2859 <= _520;
        default:
            _2859 <= _520;
        endcase
    end
    assign _2857 = _570[49:34];
    assign _2860 = _2857 < _2859;
    assign _570 = _473[63:0];
    assign _2855 = _570[31:31];
    assign _2853 = ~ _1465;
    assign _2854 = f_in_eval & _2853;
    assign _2856 = _2854 & _2855;
    assign _2861 = _2856 & _2860;
    assign _2866 = _2861 & _2865;
    assign _2874 = _2866 | f_unexp_now;
    assign f_viol_now = _2874 | f_amb_now;
    assign _6020 = f_viol_now ? _6019 : f_beat;
    assign _6023 = _1465 ? _6022 : _6020;
    assign _6016 = _458 == _1490;
    assign _6024 = _6016 ? _6023 : f_beat;
    assign _6015 = _458 == _1489;
    assign _6027 = _6015 ? _6026 : _6024;
    assign _6029 = _2804 ? _1344 : _6027;
    assign _440 = _6029;
    always @(posedge _436) begin
        if (_434)
            f_beat <= _1344;
        else
            f_beat <= _440;
    end
    assign _6032 = f_beat == _2412;
    assign _6033 = _6032 ? _426 : _463;
    assign _6030 = _458 == _1489;
    assign _6034 = _6030 ? _6033 : _463;
    assign _441 = _6034;
    always @(posedge _436) begin
        if (_434)
            _463 <= _462;
        else
            _463 <= _441;
    end
    assign _473 = { _463,
                    _466,
                    _469,
                    _472 };
    assign _474 = _473[175:64];
    assign f_valid0 = _474[111:111];
    assign _488 = f_valid0 & _487;
    assign _510 = _488 & _509;
    assign _813 = _510 & _812;
    assign _897 = _813 & _896;
    assign _944 = _897 & _943;
    assign f_in_eval = _458 == _1490;
    assign _945 = f_in_eval & _944;
    assign _954 = _945 & _953;
    assign f_fire0 = _954 & _986;
    assign _1364 = f_fire0 | f_fire1;
    assign _1365 = _1364 | f_fire2;
    assign _1465 = _1365 | f_fire3;
    assign _6053 = _1465 ? _6052 : _6050;
    assign _6038 = _458 == _2878;
    assign _6040 = _6038 ? _3680 : _458;
    assign _6036 = _458 == _1490;
    assign _6054 = _6036 ? _6053 : _6040;
    assign _6035 = _458 == _1489;
    assign _6057 = _6035 ? _6056 : _6054;
    assign _443 = host_stop;
    assign _6059 = _443 ? _3680 : _6057;
    assign _6061 = _2804 ? _1489 : _6059;
    assign _444 = _6061;
    always @(posedge _436) begin
        if (_434)
            _458 <= _3680;
        else
            _458 <= _444;
    end
    assign _1523 = _458 == _3680;
    assign _446 = host_verify;
    assign _3843 = _446 & _1523;
    assign _3845 = _3843 & _3844;
    assign _6063 = _3845 ? _2726 : f_sweeping;
    assign _6073 = f_sweeping ? _6072 : _6063;
    assign _447 = _6073;
    always @(posedge _436) begin
        if (_434)
            f_sweeping <= _1336;
        else
            f_sweeping <= _447;
    end
    assign _6086 = f_sweeping ? _6085 : _6079;
    assign _448 = _6086;
    always @(posedge _436) begin
        if (_434)
            f_image_valid <= _1336;
        else
            f_image_valid <= _448;
    end
    assign _450 = host_start;
    assign _2803 = _450 & f_image_valid;
    assign _2804 = _2803 & _2754;
    assign _6119 = _2804 ? _1498 : _6117;
    assign _451 = _6119;
    always @(posedge _436) begin
        if (_434)
            f_pout <= _1498;
        else
            f_pout <= _451;
    end
    assign _3768 = f_pout[7:7];
    assign _453 = host_pin_src;
    assign _3764 = _453[23:21];
    always @* begin
        case (_3764)
        0:
            _3775 <= _3768;
        1:
            _3775 <= f_lane0_out;
        2:
            _3775 <= _3769;
        3:
            _3775 <= _3770;
        4:
            _3775 <= _3772;
        5:
            _3775 <= f_lane1_out;
        6:
            _3775 <= _3773;
        default:
            _3775 <= _3774;
        endcase
    end
    assign _3839 = { _3775,
                     _3784,
                     _3793,
                     _3802,
                     _3811,
                     _3820,
                     _3829,
                     _3838 };
    assign _6121 = _3839 & _6120;
    assign pins_out = _6121;
    assign pins_oe = _3842;
    assign st_running = _3693;
    assign st_in_entry = f_in_fetch;
    assign st_cur_loc = _1473;
    assign st_accepting = _3692;
    assign st_taken = _3690;
    assign st_taken_edge = _3687;
    assign st_viol = _3684;
    assign st_viol_kind = _3681;
    assign st_timestamp = ts_reg;
    assign st_tx_full = _2517;
    assign st_tx_empty = f_tx_empty;
    assign st_rx_data = _3676;
    assign st_rx_empty = _3462;
    assign st_vlog_data = _3460;
    assign st_vlog_empty = _2902;
    assign st_cov_rdata = _2910;
    assign st_irq = _2906;
    assign st_halted_viol = _2839;
    assign st_rx_overflow = _2832;
    assign st_vlog_overflow = _2814;
    assign st_cov_overrun = _2807;
    assign st_host_err = _2788;
    assign st_host_err_cause = _2793;
    assign st_lane_active = _2733;
    assign st_image_valid = f_image_valid;
    assign st_verify_busy = f_sweeping;
    assign st_tx_collision = _2725;
    assign st_drops = _2675;
    assign st_lane_status = _2512;
    assign st_pkt_busy = _283;
    assign st_pkt_rdata = _2366;
    assign st_pkt_cnt = _2360;
    assign st_cnt = _826;
    assign st_crc = _2359;
    assign st_spec_locs = _1546;
    assign ram_rec_addr = _2356;
    assign ram_rec_re = _2339;
    assign ram_rec_we = _2273;
    assign ram_rec_wdata = _2272;
    assign ram_cov_addr = _1542;
    assign ram_cov_re = _1537;
    assign ram_cov_we = _1534;
    assign ram_cov_wdata = _1521;

endmodule
