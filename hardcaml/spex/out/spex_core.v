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
    ram_rec_rdata,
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
    input [127:0] ram_rec_rdata;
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
    output [7:0] ram_rec_addr;
    output ram_rec_re;
    output ram_rec_we;
    output [127:0] ram_rec_wdata;
    output [7:0] ram_cov_addr;
    output ram_cov_re;
    output ram_cov_we;
    output [31:0] ram_cov_wdata;

    wire [11:0] _1550;
    wire _1547;
    wire _1548;
    wire [11:0] _1549;
    wire _1551;
    wire [11:0] _1552;
    wire [11:0] _1553;
    wire [11:0] _1539;
    wire [11:0] _1391;
    wire [11:0] _1388;
    wire [12:0] _1385;
    wire [9:0] _1382;
    wire [12:0] _1383;
    wire [12:0] _1384;
    wire [2:0] _1378;
    reg [2:0] _1358;
    wire [2:0] _1;
    reg [2:0] _1379;
    wire [12:0] _1380;
    wire [12:0] _1365;
    wire [12:0] _1364;
    wire [15:0] _1359;
    wire _1363;
    wire [12:0] _1366;
    wire [12:0] _2;
    reg [12:0] _1375;
    wire _1381;
    wire [12:0] _1386;
    wire [12:0] _1372;
    wire _1387;
    wire [11:0] _1390;
    wire _1370;
    wire [15:0] _1367;
    wire _1368;
    wire _3;
    reg _1371;
    wire [11:0] _1392;
    wire [11:0] _4;
    reg [11:0] _1540;
    wire [11:0] _1395;
    reg [1:0] _1361;
    reg [15:0] _1362;
    wire [15:0] _1393;
    wire _1394;
    wire [11:0] _1397;
    wire [11:0] _5;
    reg [11:0] _1537;
    wire _1541;
    wire _1542;
    wire [11:0] _1543;
    wire [11:0] _1534;
    wire _1544;
    wire [11:0] _1545;
    wire [7:0] _1532;
    wire _1533;
    wire [11:0] _1546;
    wire [7:0] _1530;
    wire [7:0] _1529;
    wire [1:0] _1524;
    wire [1:0] _1523;
    wire _1512;
    wire _1504;
    wire _1513;
    wire _6;
    reg _1522;
    wire [1:0] _1525;
    wire [6:0] _1519;
    wire [8:0] _1526;
    wire [7:0] _1517;
    wire [8:0] _1518;
    wire [8:0] _1527;
    wire _1528;
    wire [7:0] _1531;
    wire [31:0] _1554;
    wire [31:0] _8;
    wire [31:0] _1555;
    wire _1568;
    wire _1566;
    wire _1561;
    wire _1559;
    wire _1558;
    wire _1560;
    wire _1562;
    wire f_host_cov_we;
    wire _1570;
    wire _1569;
    wire _1571;
    wire [7:0] _12;
    reg [7:0] _1575;
    wire [7:0] _14;
    wire [7:0] _1572;
    wire [7:0] _1576;
    wire [127:0] _17;
    wire [7:0] _2322;
    wire [3:0] _2320;
    wire [3:0] _2319;
    wire _2321;
    wire [7:0] _2323;
    wire [7:0] _2317;
    wire [3:0] _2315;
    wire [3:0] _2314;
    wire _2316;
    wire [7:0] _2318;
    wire [7:0] _2312;
    wire [3:0] _2310;
    wire [3:0] _2309;
    wire _2311;
    wire [7:0] _2313;
    wire [7:0] _2307;
    wire [3:0] _2305;
    wire [3:0] _2304;
    wire _2306;
    wire [7:0] _2308;
    wire [7:0] _2302;
    wire [3:0] _2300;
    wire [3:0] _2299;
    wire _2301;
    wire [7:0] _2303;
    wire [7:0] _2297;
    wire [3:0] _2295;
    wire [3:0] _2294;
    wire _2296;
    wire [7:0] _2298;
    wire [7:0] _2292;
    wire [3:0] _2290;
    wire [3:0] _2289;
    wire _2291;
    wire [7:0] _2293;
    wire [7:0] _2287;
    wire [3:0] _2285;
    wire [3:0] _2284;
    wire _2286;
    wire [7:0] _2288;
    wire [7:0] _2282;
    wire [3:0] _2280;
    wire [3:0] _2279;
    wire _2281;
    wire [7:0] _2283;
    wire [7:0] _2277;
    wire [3:0] _2275;
    wire [3:0] _2274;
    wire _2276;
    wire [7:0] _2278;
    wire [7:0] _2272;
    wire [3:0] _2270;
    wire [3:0] _2269;
    wire _2271;
    wire [7:0] _2273;
    wire [7:0] _2267;
    wire [3:0] _2265;
    wire [3:0] _2264;
    wire _2266;
    wire [7:0] _2268;
    wire [7:0] _2262;
    wire [3:0] _2260;
    wire [3:0] _2259;
    wire _2261;
    wire [7:0] _2263;
    wire [7:0] _2257;
    wire [3:0] _2255;
    wire [3:0] _2254;
    wire _2256;
    wire [7:0] _2258;
    wire [7:0] _2252;
    wire [3:0] _2250;
    wire [3:0] _2249;
    wire _2251;
    wire [7:0] _2253;
    wire [7:0] _19;
    wire [7:0] _1594;
    wire [7:0] _20;
    reg [7:0] _1593;
    wire [7:0] f_pkt_pd1;
    wire [7:0] _1932;
    wire [7:0] _22;
    reg [7:0] f_pkt_wd1;
    wire [7:0] f_pkt_pd0;
    wire [7:0] _2232;
    wire [7:0] _24;
    reg [7:0] f_pkt_wd0;
    reg [7:0] _2247;
    wire [7:0] _2246;
    wire [3:0] _2244;
    wire [3:0] _2243;
    wire _2245;
    wire [7:0] _2248;
    wire [127:0] _2324;
    wire [127:0] _2325;
    wire _2326;
    wire _2380;
    wire _2391;
    wire _2327;
    wire _2392;
    wire _2407;
    wire [1:0] _2426;
    wire [1:0] _2425;
    wire [1:0] _2427;
    wire [7:0] _2428;
    wire [7:0] _2423;
    wire [7:0] _29;
    wire [1:0] _2416;
    wire [7:0] _2417;
    wire [7:0] _2415;
    wire [7:0] _2418;
    wire [7:0] _2419;
    wire [7:0] _2424;
    wire [7:0] _2429;
    wire [23:0] _2433;
    wire [7:0] _2460;
    wire [7:0] _35;
    reg [7:0] _2439;
    wire [2:0] _2515;
    wire [2:0] _2516;
    wire [2:0] _2485;
    wire [2:0] _2484;
    wire [2:0] _2486;
    wire [2:0] _2487;
    wire [2:0] _2517;
    wire [2:0] _2519;
    wire [2:0] _2521;
    wire [2:0] _38;
    reg [2:0] _2483;
    wire [7:0] _2584;
    wire [2:0] _2577;
    wire [2:0] _2547;
    wire [2:0] _2548;
    wire [2:0] _2578;
    wire [2:0] _2580;
    wire [2:0] _2582;
    wire [2:0] _39;
    reg [2:0] _2544;
    wire [7:0] _2583;
    wire [15:0] _2585;
    wire [7:0] _2613;
    wire [7:0] _2614;
    wire _2610;
    wire _2611;
    wire _2602;
    wire _2599;
    wire _2600;
    wire _2596;
    wire _2593;
    wire _2594;
    wire _2595;
    wire _2597;
    wire _2601;
    wire _2603;
    wire _2592;
    wire _2604;
    wire _2605;
    wire _2612;
    wire [7:0] _2615;
    wire [7:0] _2617;
    wire [7:0] _41;
    reg [7:0] _2608;
    wire [7:0] _2653;
    wire _2649;
    wire _2650;
    wire _2641;
    wire _2638;
    wire _2639;
    wire _2635;
    wire _2632;
    wire _2633;
    wire _2634;
    wire _2636;
    wire _2640;
    wire _2642;
    wire _2591;
    wire _2630;
    wire _2631;
    wire _2643;
    wire _2644;
    wire _2651;
    wire [7:0] _2654;
    wire [7:0] _2656;
    wire [7:0] _42;
    reg [7:0] _2647;
    wire [7:0] _2723;
    wire _2719;
    wire _2720;
    wire _2713;
    wire _2714;
    wire _2721;
    wire [7:0] _2724;
    wire [7:0] _2726;
    wire [7:0] _43;
    reg [7:0] _2717;
    wire [7:0] _2738;
    wire _2734;
    wire _2735;
    wire _2736;
    wire [7:0] _2739;
    wire [7:0] _2741;
    wire [7:0] _44;
    reg [7:0] _2732;
    wire [7:0] _2754;
    wire _2750;
    wire _2751;
    wire _2752;
    wire [7:0] _2755;
    wire _46;
    wire [7:0] _2757;
    wire [7:0] _47;
    reg [7:0] _2748;
    wire [39:0] _2758;
    wire _2812;
    wire _2774;
    wire _2808;
    wire _2813;
    wire _2815;
    wire _49;
    reg _2811;
    wire [1:0] _2819;
    wire [2:0] _2880;
    wire [2:0] _2882;
    wire [2:0] _54;
    reg [2:0] _2879;
    wire _2875;
    wire [2:0] _2865;
    wire [2:0] _2861;
    wire [2:0] _2862;
    wire [2:0] _2866;
    wire [2:0] _2857;
    wire [2:0] _2856;
    wire [2:0] _2858;
    wire [2:0] _2855;
    wire [2:0] _2859;
    wire [2:0] _2867;
    wire _2850;
    wire _2846;
    wire _2847;
    wire _2848;
    wire _2849;
    wire _2851;
    wire _2852;
    wire _2841;
    wire _2842;
    wire _2843;
    wire _2833;
    wire _2834;
    wire [1:0] _57;
    wire _2831;
    wire _2832;
    wire _2835;
    wire _2844;
    wire _58;
    reg _1516;
    wire _2827;
    wire _2826;
    wire _2828;
    wire _2824;
    wire _60;
    wire _62;
    wire _2823;
    wire _2825;
    wire _2829;
    wire _2821;
    wire _2820;
    wire _2822;
    wire _2830;
    wire _2845;
    wire _2853;
    wire [2:0] _2868;
    wire _2870;
    wire _2871;
    wire _2876;
    wire _2884;
    wire _64;
    wire _2886;
    wire _65;
    reg _2874;
    wire [7:0] _67;
    reg [7:0] _1511;
    wire [7:0] _1508;
    wire _2743;
    wire _2744;
    wire _2887;
    wire _2888;
    wire _68;
    reg _1503;
    wire _70;
    wire _1500;
    wire _2742;
    wire _2745;
    wire _2895;
    wire _2897;
    wire _71;
    reg _2893;
    wire _2729;
    wire _2902;
    wire _2904;
    wire _73;
    reg _2900;
    wire _2905;
    wire f_pkt_drop1;
    wire _75;
    wire _2907;
    wire f_pkt_drop0;
    wire _76;
    wire _2914;
    wire _2912;
    wire _2711;
    wire _2704;
    wire _2712;
    wire _2628;
    wire _2624;
    wire _2629;
    wire _2909;
    wire _77;
    wire _2910;
    wire _2911;
    wire _2913;
    wire _2915;
    wire _2920;
    wire _2922;
    wire _78;
    reg _2918;
    wire _2927;
    wire _2926;
    wire _2928;
    wire _2929;
    wire _2934;
    wire _82;
    wire _2936;
    wire _2938;
    wire _83;
    reg _2932;
    wire _2967;
    wire _2969;
    wire _2965;
    wire _2971;
    wire _2972;
    wire _2973;
    wire _2940;
    wire _2974;
    wire _2976;
    wire _84;
    reg _2925;
    wire _2991;
    wire [4:0] _86;
    wire [5:0] _2984;
    wire _2985;
    wire _2986;
    wire _88;
    wire _2987;
    wire [4:0] _2979;
    wire [4:0] _2977;
    wire [4:0] _90;
    wire _2978;
    wire [4:0] _2980;
    wire [5:0] _2981;
    wire _2982;
    wire _2983;
    wire _2988;
    wire _2992;
    wire _2993;
    wire _2994;
    wire [31:0] _93;
    wire [31:0] _2997;
    wire _2995;
    wire _2996;
    wire [31:0] _2998;
    wire _3545;
    wire _3546;
    wire [47:0] _3543;
    reg [47:0] _3547;
    wire _3539;
    wire _3540;
    reg [47:0] _3541;
    wire _3533;
    wire _3534;
    reg [47:0] _3535;
    wire _3527;
    wire _3528;
    reg [47:0] _3529;
    wire _3521;
    wire _3522;
    reg [47:0] _3523;
    wire _3515;
    wire _3516;
    reg [47:0] _3517;
    wire _3509;
    wire _3510;
    reg [47:0] _3511;
    wire [2:0] _3005;
    wire [2:0] _3006;
    wire [2:0] _96;
    reg [2:0] _3003;
    wire _3503;
    wire _3504;
    wire [2:0] _3473;
    wire [28:0] _3014;
    wire [28:0] _3013;
    wire [28:0] _3016;
    wire [28:0] _3017;
    wire [2:0] _3010;
    wire _3012;
    wire [28:0] _3018;
    wire [28:0] _97;
    reg [28:0] ts_hi_m1;
    wire [28:0] _3471;
    wire [2:0] _3036;
    wire _3032;
    wire _3033;
    wire _3030;
    wire _3034;
    wire [2:0] _3037;
    wire _3027;
    wire _3028;
    wire _3025;
    wire _3024;
    wire _3026;
    wire _3029;
    wire [2:0] _3039;
    wire _3020;
    wire [2:0] _3040;
    wire [2:0] _98;
    reg [2:0] _3023;
    wire _3462;
    wire [2:0] _3464;
    wire [2:0] _3057;
    wire _3053;
    wire _3054;
    wire _3051;
    wire _3055;
    wire [2:0] _3058;
    wire _3048;
    wire _3049;
    wire _3046;
    wire _3045;
    wire _3047;
    wire _3050;
    wire [2:0] _3060;
    wire _3041;
    wire [2:0] _3061;
    wire [2:0] _99;
    reg [2:0] _3044;
    wire _3459;
    wire [2:0] _3461;
    wire [2:0] _3465;
    wire [2:0] _3078;
    wire _3074;
    wire _3075;
    wire _3072;
    wire _3076;
    wire [2:0] _3079;
    wire _3069;
    wire _3070;
    wire _3067;
    wire _3066;
    wire _3068;
    wire _3071;
    wire [2:0] _3081;
    wire _3062;
    wire [2:0] _3082;
    wire [2:0] _100;
    reg [2:0] _3065;
    wire _3455;
    wire [2:0] _3457;
    wire [2:0] _3099;
    wire _3095;
    wire _3096;
    wire _3093;
    wire _3097;
    wire [2:0] _3100;
    wire _3090;
    wire _3091;
    wire _3088;
    wire _3087;
    wire _3089;
    wire _3092;
    wire [2:0] _3102;
    wire _3083;
    wire [2:0] _3103;
    wire [2:0] _101;
    reg [2:0] _3086;
    wire _3452;
    wire [2:0] _3454;
    wire [2:0] _3458;
    wire [2:0] _3466;
    wire [2:0] _3120;
    wire _3116;
    wire _3117;
    wire _3114;
    wire _3118;
    wire [2:0] _3121;
    wire _3111;
    wire _3112;
    wire _3109;
    wire _3108;
    wire _3110;
    wire _3113;
    wire [2:0] _3123;
    wire _3104;
    wire [2:0] _3124;
    wire [2:0] _102;
    reg [2:0] _3107;
    wire _3447;
    wire [2:0] _3449;
    wire [2:0] _3141;
    wire _3137;
    wire _3138;
    wire _3135;
    wire _3139;
    wire [2:0] _3142;
    wire _3132;
    wire _3133;
    wire _3130;
    wire _3129;
    wire _3131;
    wire _3134;
    wire [2:0] _3144;
    wire _3125;
    wire [2:0] _3145;
    wire [2:0] _103;
    reg [2:0] _3128;
    wire _3444;
    wire [2:0] _3446;
    wire [2:0] _3450;
    wire [2:0] _3162;
    wire _3158;
    wire _3159;
    wire _3156;
    wire _3160;
    wire [2:0] _3163;
    wire _3153;
    wire _3154;
    wire _3151;
    wire _3150;
    wire _3152;
    wire _3155;
    wire [2:0] _3165;
    wire _3146;
    wire [2:0] _3166;
    wire [2:0] _104;
    reg [2:0] _3149;
    wire _3440;
    wire [2:0] _3442;
    wire [2:0] _3183;
    wire _3179;
    wire _3180;
    wire _3177;
    wire _3181;
    wire [2:0] _3184;
    wire _3174;
    wire _3175;
    wire _3172;
    wire _3171;
    wire _3173;
    wire _3176;
    wire [2:0] _3186;
    wire _3167;
    wire [2:0] _3187;
    wire [2:0] _105;
    reg [2:0] _3170;
    wire _3437;
    wire [2:0] _3439;
    wire [2:0] _3443;
    wire [2:0] _3451;
    wire [2:0] _3467;
    wire _3432;
    wire _3431;
    wire _3433;
    wire _3429;
    wire _3428;
    wire _3430;
    wire _3434;
    wire _3425;
    wire _3424;
    wire _3426;
    wire _3422;
    wire _3421;
    wire _3423;
    wire _3427;
    wire _3435;
    wire [2:0] _3468;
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
    wire [2:0] _106;
    reg [2:0] _3192;
    wire _3410;
    wire _3409;
    wire _3411;
    wire [2:0] _3413;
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
    wire [2:0] _107;
    reg [2:0] _3214;
    wire _3405;
    wire _3404;
    wire _3406;
    wire [2:0] _3408;
    wire _3414;
    wire [2:0] _3415;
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
    wire [2:0] _108;
    reg [2:0] _3236;
    wire _3398;
    wire _3397;
    wire _3399;
    wire [2:0] _3401;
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
    wire [2:0] _109;
    reg [2:0] _3258;
    wire _3393;
    wire _3392;
    wire _3394;
    wire [2:0] _3396;
    wire _3402;
    wire [2:0] _3403;
    wire _3416;
    wire [2:0] _3417;
    wire [2:0] _3293;
    wire _3289;
    wire _3290;
    wire _3287;
    wire _3291;
    wire [2:0] _3294;
    wire _3284;
    wire _3285;
    wire _3283;
    wire _3286;
    wire [2:0] _3296;
    wire _3277;
    wire [2:0] _3282;
    wire _3276;
    wire [2:0] _3297;
    wire [2:0] _110;
    reg [2:0] _3280;
    wire _3384;
    wire _3383;
    wire _3385;
    wire [2:0] _3387;
    wire [2:0] _3315;
    wire _3311;
    wire _3312;
    wire _3309;
    wire _3313;
    wire [2:0] _3316;
    wire _3306;
    wire _3307;
    wire _3305;
    wire _3308;
    wire [2:0] _3318;
    wire _3299;
    wire [2:0] _3304;
    wire _3298;
    wire [2:0] _3319;
    wire [2:0] _111;
    reg [2:0] _3302;
    wire _3379;
    wire _3378;
    wire _3380;
    wire [2:0] _3382;
    wire _3388;
    wire [2:0] _3389;
    wire [2:0] _3337;
    wire _3333;
    wire _3334;
    wire _3331;
    wire _3335;
    wire [2:0] _3338;
    wire _3328;
    wire _3329;
    wire _3327;
    wire _3330;
    wire [2:0] _3340;
    wire _3321;
    wire [2:0] _3326;
    wire _3320;
    wire [2:0] _3341;
    wire [2:0] _112;
    reg [2:0] _3324;
    wire _3372;
    wire _3371;
    wire _3373;
    wire [2:0] _3375;
    wire [2:0] _3359;
    wire _3355;
    wire _3356;
    wire _3353;
    wire _3357;
    wire [2:0] _3360;
    wire _3350;
    wire _3351;
    wire _3349;
    wire _3352;
    wire [2:0] _3362;
    wire _3343;
    wire [2:0] _3348;
    wire _3342;
    wire [2:0] _3363;
    wire [2:0] _113;
    reg [2:0] _3346;
    wire _3367;
    wire _3366;
    wire _3368;
    wire [2:0] _3370;
    wire _3376;
    wire [2:0] _3377;
    wire _3390;
    wire [2:0] _3391;
    wire _3418;
    wire [2:0] _3419;
    wire [2:0] _3420;
    wire [2:0] _3469;
    wire [2:0] _3364;
    wire _3470;
    wire [28:0] _3472;
    wire [31:0] _3474;
    wire [47:0] _3478;
    reg [47:0] _3481;
    wire [47:0] _114;
    reg [47:0] _3505;
    wire [2:0] _3498;
    wire [3:0] _3488;
    wire [3:0] _3486;
    wire [3:0] _3489;
    wire _2728;
    wire _2999;
    wire _3000;
    wire _3484;
    wire [3:0] _3490;
    reg [3:0] _3493;
    wire [3:0] _115;
    wire _2990;
    wire _3482;
    wire _117;
    wire _3483;
    wire [2:0] _3499;
    wire [2:0] _118;
    reg [2:0] _3496;
    reg [47:0] _3548;
    wire [4:0] _3760;
    wire _3761;
    wire _3762;
    reg [7:0] _3763;
    wire [4:0] _3754;
    wire _3755;
    wire _3756;
    reg [7:0] _3757;
    wire [4:0] _3748;
    wire _3749;
    wire _3750;
    reg [7:0] _3751;
    wire [4:0] _3742;
    wire _3743;
    wire _3744;
    reg [7:0] _3745;
    wire [4:0] _3736;
    wire _3737;
    wire _3738;
    reg [7:0] _3739;
    wire [4:0] _3730;
    wire _3731;
    wire _3732;
    reg [7:0] _3733;
    wire [4:0] _3724;
    wire _3725;
    wire _3726;
    reg [7:0] _3727;
    wire [4:0] _3718;
    wire _3719;
    wire _3720;
    reg [7:0] _3721;
    wire [4:0] _3712;
    wire _3713;
    wire _3714;
    reg [7:0] _3715;
    wire [4:0] _3706;
    wire _3707;
    wire _3708;
    reg [7:0] _3709;
    wire [4:0] _3700;
    wire _3701;
    wire _3702;
    reg [7:0] _3703;
    wire [4:0] _3694;
    wire _3695;
    wire _3696;
    reg [7:0] _3697;
    wire [4:0] _3688;
    wire _3689;
    wire _3690;
    reg [7:0] _3691;
    wire [4:0] _3682;
    wire _3683;
    wire _3684;
    reg [7:0] _3685;
    wire [4:0] _3676;
    wire _3677;
    wire _3678;
    reg [7:0] _3679;
    wire [4:0] _3670;
    wire _3671;
    wire _3672;
    reg [7:0] _3673;
    wire [4:0] _3664;
    wire _3665;
    wire _3666;
    reg [7:0] _3667;
    wire [4:0] _3658;
    wire _3659;
    wire _3660;
    reg [7:0] _3661;
    wire [4:0] _3652;
    wire _3653;
    wire _3654;
    reg [7:0] _3655;
    wire [4:0] _3646;
    wire _3647;
    wire _3648;
    reg [7:0] _3649;
    wire [4:0] _3640;
    wire _3641;
    wire _3642;
    reg [7:0] _3643;
    wire [4:0] _3634;
    wire _3635;
    wire _3636;
    reg [7:0] _3637;
    wire [4:0] _3628;
    wire _3629;
    wire _3630;
    reg [7:0] _3631;
    wire [4:0] _3622;
    wire _3623;
    wire _3624;
    reg [7:0] _3625;
    wire [4:0] _3616;
    wire _3617;
    wire _3618;
    reg [7:0] _3619;
    wire [4:0] _3610;
    wire _3611;
    wire _3612;
    reg [7:0] _3613;
    wire [4:0] _3604;
    wire _3605;
    wire _3606;
    reg [7:0] _3607;
    wire [4:0] _3598;
    wire _3599;
    wire _3600;
    reg [7:0] _3601;
    wire [4:0] _3592;
    wire _3593;
    wire _3594;
    reg [7:0] _3595;
    wire [4:0] _3586;
    wire _3587;
    wire _3588;
    reg [7:0] _3589;
    wire _3581;
    wire _3582;
    reg [7:0] _3583;
    wire [4:0] _3561;
    wire [4:0] _3562;
    wire [4:0] _3556;
    wire [4:0] _3557;
    wire [4:0] _3563;
    reg [4:0] _3566;
    wire [4:0] _121;
    wire _3575;
    wire _3576;
    reg [7:0] _3577;
    wire [4:0] _3570;
    wire [4:0] _3571;
    wire [4:0] _122;
    reg [4:0] _3560;
    reg [7:0] _3764;
    wire [31:0] _3765;
    wire [31:0] _3766;
    wire [31:0] _126;
    reg [31:0] ts_reg;
    wire [1:0] _3768;
    wire [1:0] _3475;
    wire [1:0] _3477;
    reg [1:0] _3769;
    reg _3772;
    reg [1:0] _3775;
    reg _3778;
    wire _3779;
    wire _3780;
    wire _3781;
    wire [7:0] _3932;
    wire [7:0] _3933;
    wire [7:0] _3806;
    wire [7:0] _3805;
    wire [7:0] _3807;
    wire [7:0] _3803;
    wire [7:0] _3802;
    wire [7:0] _3801;
    wire [7:0] _3800;
    reg [7:0] _3804;
    wire [7:0] _3808;
    wire [7:0] _3809;
    wire [7:0] _3798;
    wire [7:0] _3799;
    wire [7:0] _3810;
    wire [7:0] _3850;
    wire [7:0] _3851;
    wire [7:0] _3853;
    wire [7:0] _3855;
    wire [7:0] _136;
    reg [7:0] f_poe;
    wire [7:0] _3934;
    wire [7:0] _139;
    wire [7:0] _6319;
    wire _3929;
    wire _3928;
    wire _3926;
    wire _3927;
    wire _3925;
    wire _3924;
    wire _3923;
    wire [2:0] _3922;
    reg _3930;
    wire _3920;
    wire _3919;
    wire _3917;
    wire _3918;
    wire _3916;
    wire _3915;
    wire _3914;
    wire [2:0] _3913;
    reg _3921;
    wire _3911;
    wire _3910;
    wire _3908;
    wire _3909;
    wire _3907;
    wire _3906;
    wire _3905;
    wire [2:0] _3904;
    reg _3912;
    wire _3902;
    wire _3901;
    wire _3899;
    wire _3900;
    wire _3898;
    wire _3897;
    wire _3896;
    wire [2:0] _3895;
    reg _3903;
    wire _3893;
    wire _3892;
    wire _3890;
    wire _3891;
    wire _3889;
    wire _3888;
    wire _3887;
    wire [2:0] _3886;
    reg _3894;
    wire _3884;
    wire _3883;
    wire _3881;
    wire _3882;
    wire _3880;
    wire _3879;
    wire _3878;
    wire [2:0] _3877;
    reg _3885;
    wire _3875;
    wire _3874;
    wire _3872;
    wire _3873;
    wire _3871;
    wire _3870;
    wire _3869;
    wire [2:0] _3868;
    reg _3876;
    wire _3866;
    wire _3865;
    wire _3863;
    wire _3864;
    wire _3862;
    wire _3861;
    wire [3:0] _6310;
    wire [7:0] _6312;
    wire [5:0] _6306;
    wire [7:0] _6308;
    wire [6:0] _6302;
    wire [7:0] _6304;
    wire _6301;
    wire [7:0] _6305;
    wire _6300;
    wire [7:0] _6309;
    wire _6299;
    wire [7:0] _6313;
    wire [7:0] _6314;
    wire [3:0] _3845;
    wire [7:0] _3847;
    wire [5:0] _3841;
    wire [7:0] _3843;
    wire [6:0] _3837;
    wire [7:0] _3839;
    wire [7:0] _3834;
    wire [7:0] _3833;
    reg [7:0] _3836;
    wire _3826;
    wire [7:0] _3840;
    wire _3825;
    wire [7:0] _3844;
    wire _3824;
    wire [7:0] _3848;
    wire _3811;
    wire f_a_tx_en;
    wire [7:0] _3849;
    wire [7:0] _6297;
    wire [7:0] _6292;
    wire [7:0] _6291;
    wire [7:0] _6293;
    wire [7:0] _6289;
    wire [7:0] _6288;
    wire [7:0] _6287;
    wire [7:0] _6286;
    reg [7:0] _6290;
    wire [7:0] _6294;
    wire [7:0] _6295;
    wire [7:0] _3795;
    wire [7:0] _3794;
    wire [7:0] _3796;
    wire [7:0] _3792;
    wire [7:0] _3791;
    wire [7:0] _3790;
    wire [7:0] _3789;
    reg [7:0] _3793;
    wire [7:0] f_a_mask;
    wire [7:0] _6284;
    wire [7:0] _6285;
    wire [7:0] _6296;
    wire [7:0] _6298;
    wire [7:0] _6315;
    wire _3783;
    wire f_drive;
    wire _3785;
    wire [7:0] _6316;
    wire [6:0] _2838;
    wire _2839;
    wire [6:0] _2836;
    wire _2837;
    wire _2840;
    wire [31:0] _141;
    wire [31:0] _6277;
    wire [31:0] _4046;
    wire [30:0] _4044;
    wire [31:0] _4045;
    wire [31:0] _4047;
    wire [30:0] _4041;
    wire [31:0] _4042;
    wire [30:0] _4034;
    wire [31:0] _4035;
    wire [31:0] _4037;
    wire [30:0] _4031;
    wire [31:0] _4032;
    wire [30:0] _4024;
    wire [31:0] _4025;
    wire [31:0] _4027;
    wire [30:0] _4021;
    wire [31:0] _4022;
    wire [30:0] _4014;
    wire [31:0] _4015;
    wire [31:0] _4017;
    wire [30:0] _4011;
    wire [31:0] _4012;
    wire [30:0] _4004;
    wire [31:0] _4005;
    wire [31:0] _4007;
    wire [30:0] _4001;
    wire [31:0] _4002;
    wire [30:0] _3994;
    wire [31:0] _3995;
    wire [31:0] _3997;
    wire [30:0] _3991;
    wire [31:0] _3992;
    wire [30:0] _3984;
    wire [31:0] _3985;
    wire [31:0] _3987;
    wire [30:0] _3981;
    wire [31:0] _3982;
    wire [30:0] _3974;
    wire [31:0] _3975;
    wire [31:0] _3977;
    wire [30:0] _3971;
    wire [31:0] _3972;
    wire [7:0] _3965;
    wire [7:0] _3964;
    wire [7:0] _3963;
    wire [7:0] _3962;
    wire [7:0] _3961;
    wire [7:0] _3960;
    wire [7:0] _3959;
    wire [7:0] _3958;
    wire [7:0] _3957;
    wire [7:0] _3956;
    wire [7:0] _3955;
    wire [7:0] _3954;
    wire [7:0] _3953;
    wire [7:0] _3952;
    wire [7:0] _3951;
    wire [7:0] _3950;
    wire [12:0] _3947;
    wire [12:0] _3948;
    wire [3:0] _3949;
    reg [7:0] _3966;
    wire [23:0] _3946;
    wire [31:0] _3967;
    wire _3944;
    wire _3945;
    wire [31:0] _4049;
    wire [31:0] _3942;
    wire [31:0] _4050;
    wire [31:0] _142;
    reg [31:0] _3940;
    wire [31:0] _3968;
    wire _3969;
    wire [31:0] _3978;
    wire _3979;
    wire [31:0] _3988;
    wire _3989;
    wire [31:0] _3998;
    wire _3999;
    wire [31:0] _4008;
    wire _4009;
    wire [31:0] _4018;
    wire _4019;
    wire [31:0] _4028;
    wire _4029;
    wire [31:0] _4038;
    wire _4039;
    wire [31:0] _4048;
    wire [31:0] _6278;
    wire f_sw_match;
    wire _6280;
    wire _6282;
    wire _6271;
    wire _6272;
    wire _6274;
    wire _6276;
    wire [12:0] _4054;
    wire [12:0] _4052;
    wire [12:0] _4055;
    wire [12:0] _143;
    reg [12:0] f_sw_cnt;
    wire f_sw_last;
    wire _6267;
    wire _145;
    wire _6261;
    wire _6262;
    wire _6263;
    wire _6264;
    wire _6269;
    wire _3936;
    wire [1:0] _6253;
    wire [1:0] _6249;
    wire [1:0] _2966;
    wire _6240;
    wire [1:0] _6242;
    wire _6239;
    wire [1:0] _6244;
    wire _6238;
    wire [1:0] _6246;
    wire [1:0] _6247;
    wire [7:0] _1494;
    wire _1496;
    wire _1487;
    wire [15:0] _1482;
    wire _1483;
    wire _1484;
    wire _1481;
    wire _1485;
    wire _1488;
    wire [3:0] _1478;
    wire _1480;
    wire _1489;
    wire _1476;
    wire _1472;
    wire _1473;
    wire _1470;
    wire _1474;
    wire _1477;
    wire _1468;
    wire [15:0] _1463;
    wire _1464;
    wire _1461;
    wire _1465;
    wire _1459;
    wire _1466;
    wire _1469;
    wire [1:0] _1458;
    reg _1490;
    wire _1457;
    wire _1491;
    wire [15:0] _1442;
    wire _1444;
    wire [16:0] _1437;
    wire [15:0] _1433;
    wire [16:0] _1434;
    wire [16:0] _1435;
    reg [16:0] _1438;
    wire _1439;
    wire _1440;
    wire [15:0] _1429;
    wire _1431;
    wire [13:0] _1421;
    wire [16:0] _1422;
    wire [15:0] _1419;
    wire [16:0] _1420;
    wire [16:0] _1423;
    reg [16:0] _1426;
    wire [16:0] _1418;
    wire _1427;
    wire _1428;
    wire _1432;
    wire _1441;
    wire [1:0] _1360;
    reg [15:0] _1415;
    wire _1417;
    wire _1445;
    wire [7:0] _1409;
    wire _1411;
    wire _1412;
    wire _1408;
    wire _1413;
    wire [7:0] _1402;
    wire [7:0] _1400;
    wire [7:0] _1401;
    wire [7:0] _1403;
    wire _1405;
    wire _1406;
    wire _1414;
    wire _1446;
    wire _1456;
    wire _1492;
    wire _1493;
    wire _1497;
    wire f_fire3;
    wire [7:0] _985;
    wire _987;
    wire _973;
    wire _969;
    wire _970;
    wire _967;
    wire _971;
    wire _974;
    wire [3:0] _964;
    wire _966;
    wire _975;
    wire _959;
    wire _955;
    wire _956;
    wire _953;
    wire _957;
    wire _960;
    wire _951;
    wire [15:0] _946;
    wire _947;
    wire _941;
    wire _948;
    wire _939;
    wire _949;
    wire _952;
    wire [1:0] _938;
    reg _976;
    wire _937;
    wire _977;
    wire [15:0] _843;
    wire _845;
    wire [15:0] _834;
    wire [16:0] _835;
    wire [16:0] _836;
    reg [16:0] _839;
    wire _840;
    wire _841;
    wire [15:0] _830;
    wire _832;
    wire [16:0] _823;
    wire [15:0] _583;
    wire [16:0] _584;
    wire [16:0] _824;
    reg [16:0] _827;
    wire [16:0] _536;
    wire _828;
    wire _829;
    wire _833;
    wire _842;
    wire [1:0] _522;
    reg [15:0] _532;
    wire _534;
    wire _846;
    wire [7:0] _516;
    wire _518;
    wire _519;
    wire _502;
    wire _520;
    wire [7:0] _495;
    wire [7:0] _493;
    wire [7:0] _494;
    wire [7:0] _496;
    wire _498;
    wire [127:0] _473;
    wire _6228;
    wire [127:0] _6229;
    wire [2:0] _6220;
    wire [2:0] _6222;
    wire [2:0] _6216;
    wire _6211;
    wire [2:0] _6213;
    wire [7:0] _2957;
    wire _2959;
    wire _2960;
    wire _2955;
    wire _2956;
    wire f_unexp_now;
    wire _4059;
    wire _4060;
    wire _4062;
    wire _4063;
    wire _4058;
    wire _4056;
    wire _4064;
    wire _146;
    reg _2952;
    wire _2953;
    wire [15:0] _6205;
    wire [15:0] _6201;
    wire [15:0] _6202;
    wire _6198;
    wire _6199;
    wire _6200;
    wire [15:0] _6203;
    wire _6195;
    wire _2668;
    wire _2669;
    wire _2666;
    wire _2670;
    wire _1889;
    wire [5:0] _1887;
    wire [5:0] _4113;
    wire [5:0] _147;
    reg [5:0] _1888;
    wire [5:0] _4105;
    wire [5:0] _4104;
    wire [5:0] _4106;
    wire _4102;
    wire _4101;
    wire _4103;
    wire [5:0] _4107;
    wire [5:0] _4098;
    wire [5:0] _4097;
    wire [5:0] _4099;
    wire _4095;
    wire _4094;
    wire _4096;
    wire [5:0] _4100;
    wire _1450;
    wire _1449;
    wire _1451;
    wire _1452;
    wire _1453;
    wire [3:0] _1447;
    reg _1454;
    wire _1455;
    wire _4092;
    wire _4090;
    wire _4088;
    wire _851;
    wire _850;
    wire _852;
    wire _856;
    wire _857;
    wire [3:0] _848;
    reg _929;
    wire _930;
    wire _4087;
    wire _4089;
    wire _4091;
    wire _4093;
    wire [5:0] _4108;
    wire _4109;
    wire _4110;
    wire _4086;
    wire _4111;
    wire _4081;
    wire _4082;
    wire _4083;
    wire _4076;
    wire _4077;
    wire _4078;
    wire _4071;
    wire _4072;
    wire _4073;
    wire [5:0] _149;
    wire [5:0] _4080;
    wire [5:0] _4075;
    wire [5:0] _4070;
    wire [7:0] _1303;
    wire _1305;
    wire _1296;
    wire _1292;
    wire _1293;
    wire _1290;
    wire _1294;
    wire _1297;
    wire [3:0] _1287;
    wire _1289;
    wire _1298;
    wire _1285;
    wire _1281;
    wire _1282;
    wire _1279;
    wire _1283;
    wire _1286;
    wire _1277;
    wire [15:0] _1272;
    wire _1273;
    wire _1267;
    wire _1274;
    wire _1265;
    wire _1275;
    wire _1278;
    wire [1:0] _1264;
    reg _1299;
    wire _1263;
    wire _1300;
    wire _1256;
    wire _1255;
    wire _1257;
    wire _1258;
    wire _1259;
    wire [3:0] _1253;
    reg _1260;
    wire _1261;
    wire [15:0] _1248;
    wire _1250;
    wire [15:0] _1239;
    wire [16:0] _1240;
    wire [16:0] _1241;
    reg [16:0] _1244;
    wire _1245;
    wire _1246;
    wire [15:0] _1235;
    wire _1237;
    wire [16:0] _1228;
    wire [15:0] _1186;
    wire [16:0] _1187;
    wire [16:0] _1229;
    reg [16:0] _1232;
    wire [16:0] _1184;
    wire _1233;
    wire _1234;
    wire _1238;
    wire _1247;
    wire [1:0] _1180;
    reg [15:0] _1181;
    wire _1183;
    wire _1251;
    wire [7:0] _1174;
    wire _1176;
    wire _1177;
    wire _1173;
    wire _1178;
    wire [7:0] _1167;
    wire [7:0] _1165;
    wire [7:0] _1166;
    wire [7:0] _1168;
    wire _1170;
    wire _1171;
    wire _1179;
    wire _1252;
    wire _1262;
    wire _1301;
    wire _1302;
    wire _1306;
    wire f_fire2;
    wire [1:0] _1310;
    wire _1019;
    wire f_valid3;
    wire [7:0] _1009;
    wire f_valid2;
    wire [7:0] _1003;
    wire [7:0] _997;
    wire [7:0] _991;
    wire [7:0] _992;
    wire [7:0] _998;
    wire [7:0] _1004;
    wire [7:0] f_relevant;
    wire [7:0] _1011;
    wire _1013;
    wire _1014;
    wire f_amb_now;
    wire _1016;
    wire _1020;
    wire [7:0] _983;
    wire [7:0] _4118;
    wire [7:0] _4119;
    wire _4115;
    wire [7:0] _4117;
    wire _4114;
    wire [7:0] _4120;
    wire [7:0] _4122;
    wire [7:0] _150;
    reg [7:0] _982;
    wire [7:0] f_multi_eff;
    wire [7:0] _1160;
    wire _1162;
    wire _1153;
    wire _1149;
    wire _1150;
    wire _1147;
    wire _1151;
    wire _1154;
    wire [15:0] _962;
    wire _4127;
    wire _4126;
    wire _4128;
    wire _4125;
    wire _4129;
    wire _4124;
    wire _4130;
    wire [14:0] _4123;
    wire [15:0] _4131;
    wire [15:0] _151;
    reg [15:0] _963;
    wire [3:0] _1144;
    wire _1146;
    wire _1155;
    wire _1142;
    wire _1138;
    wire _1139;
    wire _1136;
    wire _1140;
    wire _1143;
    wire _1134;
    wire [15:0] _1129;
    wire _1130;
    wire _1124;
    wire _1131;
    wire _1122;
    wire _1132;
    wire _1135;
    wire [1:0] _1121;
    reg _1156;
    wire [1:0] _153;
    wire [1:0] _4132;
    wire [1:0] _154;
    reg [1:0] _934;
    wire _936;
    wire _1120;
    wire _1157;
    wire _4136;
    wire _4134;
    wire _4137;
    wire _4139;
    wire _4141;
    wire _155;
    reg _928;
    wire [7:0] _4639;
    wire _4640;
    wire [7:0] _4605;
    wire [7:0] _4606;
    wire [15:0] _4607;
    wire [15:0] _4601;
    wire [14:0] _4599;
    wire [15:0] _4600;
    wire [15:0] _4602;
    wire [14:0] _4596;
    wire [15:0] _4597;
    wire [14:0] _4589;
    wire [15:0] _4590;
    wire [15:0] _4592;
    wire [14:0] _4586;
    wire [15:0] _4587;
    wire [14:0] _4579;
    wire [15:0] _4580;
    wire [15:0] _4582;
    wire [14:0] _4576;
    wire [15:0] _4577;
    wire [14:0] _4569;
    wire [15:0] _4570;
    wire [15:0] _4572;
    wire [14:0] _4566;
    wire [15:0] _4567;
    wire [14:0] _4559;
    wire [15:0] _4560;
    wire [15:0] _4562;
    wire [14:0] _4556;
    wire [15:0] _4557;
    wire [14:0] _4549;
    wire [15:0] _4550;
    wire [15:0] _4552;
    wire [14:0] _4546;
    wire [15:0] _4547;
    wire [14:0] _4539;
    wire [15:0] _4540;
    wire [15:0] _4542;
    wire [14:0] _4536;
    wire [15:0] _4537;
    wire [14:0] _4529;
    wire [15:0] _4530;
    wire [15:0] _4532;
    wire [14:0] _4526;
    wire [15:0] _4527;
    wire [15:0] _4522;
    wire [15:0] _4523;
    wire _4524;
    wire [15:0] _4533;
    wire _4534;
    wire [15:0] _4543;
    wire _4544;
    wire [15:0] _4553;
    wire _4554;
    wire [15:0] _4563;
    wire _4564;
    wire [15:0] _4573;
    wire _4574;
    wire [15:0] _4583;
    wire _4584;
    wire [15:0] _4593;
    wire _4594;
    wire [15:0] _4603;
    wire [7:0] _4517;
    wire [6:0] _4514;
    wire [7:0] _4516;
    wire [7:0] _4518;
    wire [6:0] _4511;
    wire [7:0] _4513;
    wire [6:0] _4504;
    wire [7:0] _4506;
    wire [7:0] _4508;
    wire [6:0] _4501;
    wire [7:0] _4503;
    wire [6:0] _4494;
    wire [7:0] _4496;
    wire [7:0] _4498;
    wire [6:0] _4491;
    wire [7:0] _4493;
    wire [6:0] _4484;
    wire [7:0] _4486;
    wire [7:0] _4488;
    wire [6:0] _4481;
    wire [7:0] _4483;
    wire [6:0] _4474;
    wire [7:0] _4476;
    wire [7:0] _4478;
    wire [6:0] _4471;
    wire [7:0] _4473;
    wire [6:0] _4464;
    wire [7:0] _4466;
    wire [7:0] _4468;
    wire [6:0] _4461;
    wire [7:0] _4463;
    wire [6:0] _4454;
    wire [7:0] _4456;
    wire [7:0] _4458;
    wire [6:0] _4451;
    wire [7:0] _4453;
    wire [6:0] _4444;
    wire [7:0] _4446;
    wire [7:0] _4448;
    wire [6:0] _4441;
    wire [7:0] _4443;
    reg [7:0] _4437;
    wire _4163;
    wire [7:0] _4438;
    wire [7:0] _4162;
    wire [7:0] _4439;
    wire _4440;
    wire [7:0] _4449;
    wire _4450;
    wire [7:0] _4459;
    wire _4460;
    wire [7:0] _4469;
    wire _4470;
    wire [7:0] _4479;
    wire _4480;
    wire [7:0] _4489;
    wire _4490;
    wire [7:0] _4499;
    wire _4500;
    wire [7:0] _4509;
    wire _4510;
    wire [7:0] _4519;
    wire [15:0] _4520;
    wire _4156;
    wire [15:0] _4159;
    wire _4611;
    wire [15:0] _4613;
    wire [15:0] _4609;
    wire [15:0] _4614;
    wire [15:0] _156;
    reg [15:0] _2432;
    wire _4630;
    wire _4626;
    wire _4624;
    wire _4625;
    wire _4627;
    wire _4622;
    wire _4628;
    wire _4632;
    wire _4634;
    wire _157;
    reg _4154;
    wire [15:0] _4160;
    reg [15:0] _4608;
    wire _4638;
    wire _4636;
    wire _4641;
    wire _4147;
    reg _4150;
    wire _4146;
    wire _4151;
    wire _4642;
    wire [1:0] _4142;
    wire _4144;
    wire _4145;
    wire _4644;
    wire _158;
    reg _924;
    wire [15:0] _4651;
    wire [15:0] _4652;
    wire _4654;
    wire _4645;
    wire _4655;
    wire _4657;
    wire _4658;
    wire _4659;
    wire _4660;
    wire _4662;
    wire _4664;
    wire _159;
    reg _921;
    wire [2:0] _161;
    wire [1:0] _915;
    wire _917;
    wire _918;
    wire _925;
    wire [15:0] _163;
    wire [15:0] _165;
    wire [15:0] _4702;
    wire [15:0] _4703;
    wire [15:0] _4704;
    wire _4706;
    wire _4677;
    wire _4678;
    wire _4680;
    wire _4681;
    wire _4682;
    wire _4683;
    wire _4685;
    wire _166;
    reg g_crc_bad;
    wire _4679;
    wire _4696;
    wire [5:0] _4694;
    wire _4695;
    wire _4697;
    wire _4698;
    wire _4699;
    wire _4700;
    wire _4701;
    wire _4689;
    wire _4687;
    wire _4686;
    wire _4688;
    wire _4690;
    wire _167;
    reg g_resid_chk;
    wire _4707;
    wire _4709;
    wire _4711;
    wire _168;
    reg _914;
    wire _4715;
    wire _4713;
    wire _4716;
    wire _4718;
    wire _4720;
    wire _169;
    reg _906;
    wire [15:0] _4727;
    wire [15:0] _4728;
    wire _4730;
    wire _4721;
    wire _4731;
    wire _4733;
    wire _4734;
    wire _4735;
    wire _4736;
    wire _4738;
    wire _4740;
    wire _170;
    reg _903;
    wire [15:0] _172;
    wire [15:0] _174;
    wire [15:0] _4778;
    wire [15:0] _4779;
    wire [15:0] _4780;
    wire _4782;
    wire _4753;
    wire _4754;
    wire _4756;
    wire _4757;
    wire _4758;
    wire _4759;
    wire _4761;
    wire _175;
    reg g_crc_bad_0;
    wire _4755;
    wire _4772;
    wire _4771;
    wire _4773;
    wire _4774;
    wire _4775;
    wire _4776;
    wire _4777;
    wire _4765;
    wire _4763;
    wire _4762;
    wire _4764;
    wire _4766;
    wire _176;
    reg g_resid_chk_0;
    wire _4783;
    wire _4785;
    wire _4787;
    wire _177;
    reg _900;
    wire [7:0] _179;
    wire [6:0] _891;
    wire [6:0] _890;
    wire _892;
    wire _888;
    wire _886;
    wire _884;
    wire _882;
    wire _880;
    wire _878;
    wire _876;
    wire _875;
    wire _877;
    wire _879;
    wire _881;
    wire _883;
    wire _885;
    wire _887;
    wire f_flag6;
    wire [5:0] _873;
    wire [5:0] _4825;
    wire [5:0] _4823;
    wire [5:0] _4826;
    wire [5:0] _4819;
    wire [5:0] _4820;
    wire _4815;
    wire _4809;
    wire _4810;
    wire _4798;
    wire _4797;
    wire _4799;
    wire _4792;
    wire _4793;
    wire _4800;
    wire _4789;
    wire _4788;
    wire _4790;
    wire _4791;
    wire _4802;
    wire _180;
    reg _4796;
    wire _4811;
    wire _4808;
    wire _4812;
    wire _4805;
    wire _4806;
    wire _4617;
    wire _4615;
    wire _4616;
    wire _4618;
    reg _4621;
    wire _4803;
    wire _4804;
    wire _4807;
    wire _4813;
    wire _181;
    wire _4816;
    wire _4814;
    wire _4817;
    wire [5:0] _4828;
    reg [5:0] _4831;
    wire [5:0] f_rx_rc;
    wire _3550;
    wire _3567;
    wire _184;
    wire _3568;
    wire _3553;
    wire _3551;
    wire _4838;
    wire _4834;
    wire _4832;
    wire _4833;
    wire _4835;
    wire _4839;
    wire f_rx_push;
    wire _3552;
    wire _3554;
    wire _4821;
    wire [5:0] _4827;
    wire [5:0] _4840;
    reg [5:0] _4843;
    wire [5:0] f_rx_used;
    wire _874;
    wire _870;
    wire [6:0] _4863;
    wire [7:0] _4864;
    wire [3:0] _4859;
    wire [7:0] _4860;
    wire [5:0] _4856;
    wire [7:0] _4857;
    wire [6:0] _4853;
    wire [7:0] _4854;
    wire [1:0] _3830;
    wire _3828;
    wire [1:0] _3831;
    reg [7:0] _4862;
    wire [7:0] _4865;
    wire _4851;
    wire _4850;
    wire _4849;
    wire _4848;
    wire _4847;
    wire _4846;
    wire _4845;
    wire _4844;
    wire [7:0] _4852;
    wire [7:0] _4434;
    reg [7:0] _4866;
    wire [7:0] _4867;
    wire [7:0] _187;
    reg [7:0] f_tx_sr;
    wire _866;
    wire [7:0] _189;
    wire [7:0] _4880;
    wire [7:0] _191;
    wire _193;
    wire [7:0] _4881;
    wire [7:0] _4878;
    wire [1:0] _4874;
    wire [1:0] _4873;
    wire [1:0] _4875;
    wire [1:0] _4871;
    wire [1:0] _4870;
    wire [1:0] _4869;
    wire [1:0] _4868;
    reg [1:0] _4872;
    wire [1:0] _4876;
    reg [7:0] _4882;
    wire [7:0] _4883;
    wire [7:0] _194;
    reg [7:0] _860;
    wire _862;
    wire f_tx_head_mark;
    wire _4890;
    wire _4892;
    wire _4887;
    wire _4885;
    wire _4888;
    wire _4889;
    wire _4893;
    wire _195;
    reg f_tx_last;
    wire _1113;
    wire _1112;
    wire _1114;
    wire _1115;
    wire _1116;
    wire [3:0] _1110;
    reg _1117;
    wire _1118;
    wire [15:0] _1105;
    wire _1107;
    wire [15:0] _1096;
    wire [16:0] _1097;
    wire [16:0] _1098;
    reg [16:0] _1101;
    wire _1102;
    wire _1103;
    wire [15:0] _1092;
    wire _1094;
    wire [16:0] _1085;
    wire [15:0] _1043;
    wire [16:0] _1044;
    wire [16:0] _1086;
    reg [16:0] _1089;
    wire [16:0] _1041;
    wire _1090;
    wire _1091;
    wire _1095;
    wire _1104;
    wire [15:0] _4916;
    wire [15:0] _4910;
    wire _4906;
    wire _4907;
    wire _4908;
    wire [15:0] _4911;
    wire _4903;
    wire _4904;
    wire [15:0] _4917;
    wire [15:0] _4919;
    wire [15:0] _196;
    reg [15:0] _531;
    wire _1346;
    wire [2:0] _1348;
    wire _1343;
    wire [2:0] _1345;
    wire _1349;
    wire [2:0] _1350;
    wire _1338;
    wire [2:0] _1340;
    wire _1335;
    wire [2:0] _1337;
    wire _1341;
    wire [2:0] _1342;
    wire _1351;
    wire [2:0] _1352;
    wire _1328;
    wire [2:0] _1330;
    wire _1325;
    wire [2:0] _1327;
    wire _1331;
    wire [2:0] _1332;
    wire _1320;
    wire [2:0] _1322;
    wire [111:0] _1315;
    wire [7:0] _1316;
    wire _1317;
    wire [2:0] _1319;
    wire _1323;
    wire [2:0] _1324;
    wire _1333;
    wire [2:0] _1334;
    wire _1353;
    wire [2:0] _1354;
    reg [2:0] f_adjage3;
    wire _1219;
    wire [2:0] _1221;
    wire _1216;
    wire [2:0] _1218;
    wire _1222;
    wire [2:0] _1223;
    wire _1211;
    wire [2:0] _1213;
    wire _1208;
    wire [2:0] _1210;
    wire _1214;
    wire [2:0] _1215;
    wire _1224;
    wire [2:0] _1225;
    wire _1201;
    wire [2:0] _1203;
    wire _1198;
    wire [2:0] _1200;
    wire _1204;
    wire [2:0] _1205;
    wire _1193;
    wire [2:0] _1195;
    wire [111:0] _1185;
    wire [7:0] _1189;
    wire _1190;
    wire [2:0] _1192;
    wire _1196;
    wire [2:0] _1197;
    wire _1206;
    wire [2:0] _1207;
    wire _1226;
    wire [2:0] _1227;
    reg [2:0] f_adjage2;
    wire _1076;
    wire [2:0] _1078;
    wire _1073;
    wire [2:0] _1075;
    wire _1079;
    wire [2:0] _1080;
    wire _1068;
    wire [2:0] _1070;
    wire _1065;
    wire [2:0] _1067;
    wire _1071;
    wire [2:0] _1072;
    wire _1081;
    wire [2:0] _1082;
    wire _1058;
    wire [2:0] _1060;
    wire _1055;
    wire [2:0] _1057;
    wire _1061;
    wire [2:0] _1062;
    wire _1050;
    wire [2:0] _1052;
    wire [111:0] _1042;
    wire [7:0] _1046;
    wire _1047;
    wire [2:0] _1049;
    wire _1053;
    wire [2:0] _1054;
    wire _1063;
    wire [2:0] _1064;
    wire _1083;
    wire [2:0] _1084;
    reg [2:0] f_adjage1;
    wire [2:0] _813;
    wire [2:0] _810;
    wire _4921;
    wire [2:0] _4923;
    wire _4920;
    wire [2:0] _4924;
    wire [2:0] _197;
    reg [2:0] f_tage0;
    wire _805;
    wire _806;
    wire _800;
    wire _807;
    wire _808;
    wire [2:0] _811;
    wire _797;
    wire _798;
    wire _796;
    wire _799;
    wire [2:0] _814;
    wire _793;
    wire _794;
    wire [2:0] _815;
    wire _791;
    wire [2:0] _816;
    wire [2:0] _787;
    wire [2:0] _784;
    wire _4926;
    wire [2:0] _4928;
    wire _4925;
    wire [2:0] _4929;
    wire [2:0] _198;
    reg [2:0] f_tage1;
    wire _779;
    wire _780;
    wire _774;
    wire _781;
    wire _782;
    wire [2:0] _785;
    wire _771;
    wire _772;
    wire _770;
    wire _773;
    wire [2:0] _788;
    wire _767;
    wire _768;
    wire [2:0] _789;
    wire _765;
    wire [2:0] _790;
    wire _817;
    wire [2:0] _818;
    wire [2:0] _759;
    wire [2:0] _756;
    wire _4931;
    wire [2:0] _4933;
    wire _4930;
    wire [2:0] _4934;
    wire [2:0] _199;
    reg [2:0] f_tage2;
    wire _751;
    wire _752;
    wire _746;
    wire _753;
    wire _754;
    wire [2:0] _757;
    wire _743;
    wire _744;
    wire _742;
    wire _745;
    wire [2:0] _760;
    wire _739;
    wire _740;
    wire [2:0] _761;
    wire _737;
    wire [2:0] _762;
    wire [2:0] _733;
    wire [2:0] _730;
    wire _4936;
    wire [2:0] _4938;
    wire _4935;
    wire [2:0] _4939;
    wire [2:0] _200;
    reg [2:0] f_tage3;
    wire _725;
    wire _726;
    wire _720;
    wire _727;
    wire _728;
    wire [2:0] _731;
    wire _717;
    wire _718;
    wire _716;
    wire _719;
    wire [2:0] _734;
    wire _713;
    wire _714;
    wire [2:0] _735;
    wire _711;
    wire [2:0] _736;
    wire _763;
    wire [2:0] _764;
    wire _819;
    wire [2:0] _820;
    wire [2:0] _703;
    wire [2:0] _700;
    wire _4941;
    wire [2:0] _4943;
    wire _4940;
    wire [2:0] _4944;
    wire [2:0] _201;
    reg [2:0] f_tage4;
    wire _695;
    wire _696;
    wire _690;
    wire _697;
    wire _698;
    wire [2:0] _701;
    wire _687;
    wire _688;
    wire _686;
    wire _689;
    wire [2:0] _704;
    wire _683;
    wire _684;
    wire [2:0] _705;
    wire _681;
    wire [2:0] _706;
    wire [2:0] _677;
    wire [2:0] _674;
    wire _4946;
    wire [2:0] _4948;
    wire _4945;
    wire [2:0] _4949;
    wire [2:0] _202;
    reg [2:0] f_tage5;
    wire _669;
    wire _670;
    wire _664;
    wire _671;
    wire _672;
    wire [2:0] _675;
    wire _661;
    wire _662;
    wire _660;
    wire _663;
    wire [2:0] _678;
    wire _657;
    wire _658;
    wire [2:0] _679;
    wire _655;
    wire [2:0] _680;
    wire _707;
    wire [2:0] _708;
    wire [2:0] _649;
    wire [2:0] _646;
    wire _4951;
    wire [2:0] _4953;
    wire _4950;
    wire [2:0] _4954;
    wire [2:0] _203;
    reg [2:0] f_tage6;
    wire _641;
    wire _642;
    wire _636;
    wire _643;
    wire _644;
    wire [2:0] _647;
    wire _633;
    wire _634;
    wire _632;
    wire _635;
    wire [2:0] _650;
    wire _629;
    wire _630;
    wire [2:0] _651;
    wire _627;
    wire [2:0] _652;
    wire [2:0] _623;
    wire [2:0] _620;
    wire _4956;
    wire [2:0] _4958;
    wire _4955;
    wire [2:0] _4959;
    wire [2:0] _204;
    reg [2:0] f_tage7;
    wire _601;
    wire _602;
    wire _596;
    wire _603;
    wire _618;
    wire [2:0] _621;
    wire _593;
    wire _594;
    wire _592;
    wire _595;
    wire [2:0] _624;
    wire _589;
    wire _590;
    wire [2:0] _625;
    wire [63:0] _4966;
    wire [63:0] _4965;
    wire [63:0] _4967;
    wire [63:0] _4964;
    wire [127:0] _4968;
    wire _4962;
    wire [127:0] _4963;
    wire [127:0] _4969;
    wire _4960;
    wire [127:0] _4970;
    wire [127:0] _205;
    reg [127:0] _483;
    wire _574;
    wire _575;
    wire [127:0] _576;
    wire [127:0] _580;
    wire [1:0] _4971;
    wire _4973;
    wire _4974;
    wire [127:0] _4975;
    wire [127:0] _206;
    reg [127:0] _571;
    wire _4978;
    wire [127:0] _4979;
    wire [127:0] _4980;
    wire _4976;
    wire [127:0] _4981;
    wire [127:0] _207;
    reg [127:0] _480;
    wire _566;
    wire _567;
    wire [127:0] _568;
    wire [127:0] _572;
    wire [1:0] _4982;
    wire _4984;
    wire _4985;
    wire [127:0] _4986;
    wire [127:0] _208;
    reg [127:0] _563;
    wire _4989;
    wire [127:0] _4990;
    wire [127:0] _4991;
    wire _4987;
    wire [127:0] _4992;
    wire [127:0] _209;
    reg [127:0] _477;
    wire _558;
    wire _559;
    wire [127:0] _560;
    wire [127:0] _564;
    wire [1:0] _4993;
    wire _4995;
    wire _4996;
    wire [127:0] _4997;
    wire [127:0] _210;
    reg [127:0] _554;
    wire [127:0] _555;
    wire _546;
    wire _547;
    wire [127:0] _548;
    wire [127:0] _556;
    wire [511:0] _581;
    wire [111:0] _582;
    wire [7:0] _586;
    wire _587;
    wire [2:0] _626;
    wire _653;
    wire [2:0] _654;
    wire _709;
    wire [2:0] _710;
    wire _821;
    wire [2:0] _822;
    reg [2:0] f_adjage0;
    reg [2:0] _4913;
    wire [2:0] _4915;
    wire [15:0] _6151;
    wire [15:0] _6148;
    wire _6144;
    wire _6145;
    wire [8:0] _615;
    wire _616;
    wire [5:0] _613;
    wire [5:0] _612;
    wire _614;
    wire [8:0] _607;
    wire [8:0] _4998;
    wire [8:0] _4999;
    wire [8:0] _5001;
    wire [8:0] _211;
    reg [8:0] _608;
    wire [2:0] _609;
    wire _611;
    wire [1:0] _605;
    reg f_tick;
    wire _6146;
    wire [15:0] _6149;
    wire [2:0] _5007;
    wire [2:0] _5008;
    wire [2:0] _5010;
    wire [2:0] _5011;
    wire [2:0] _212;
    reg [2:0] _2665;
    wire [1:0] _6136;
    wire _6138;
    wire _6125;
    wire _2404;
    wire _2405;
    wire _2399;
    wire _2396;
    wire _2397;
    wire _2393;
    wire _2394;
    wire _6121;
    wire _6119;
    wire _2347;
    wire _2342;
    wire _6101;
    wire _6102;
    wire _6103;
    wire [1:0] _6106;
    wire _6094;
    wire _6095;
    wire _6096;
    wire _6097;
    wire [1:0] _6099;
    wire [2:0] _6080;
    wire [2:0] _6077;
    wire _6073;
    wire _6071;
    wire _6072;
    wire _6074;
    wire [2:0] _6078;
    wire _6069;
    wire [2:0] _6081;
    wire _6082;
    wire [2:0] _6063;
    wire _6059;
    wire _6057;
    wire _6058;
    wire _6060;
    wire [2:0] _6064;
    wire _6055;
    wire [2:0] _6066;
    wire _6067;
    wire _6083;
    wire _6084;
    wire _6085;
    wire _6051;
    wire _6049;
    wire _6052;
    wire [15:0] _6044;
    wire _6045;
    wire _6042;
    wire _6046;
    wire _6040;
    wire _6041;
    wire _6047;
    wire _6053;
    wire _6086;
    wire [1:0] _6088;
    wire [1:0] _6090;
    wire [1:0] _6036;
    wire _6030;
    wire [1:0] _6032;
    wire [1:0] _6034;
    wire [1:0] _6037;
    wire _5042;
    wire _5043;
    wire _213;
    reg _5014;
    wire _5055;
    wire _5053;
    wire _5054;
    reg _5056;
    wire _5057;
    wire _5058;
    wire _5050;
    wire _5047;
    wire _5044;
    wire _5045;
    wire _5048;
    wire _5049;
    wire _5051;
    wire _5059;
    wire _5061;
    wire _5063;
    wire _5065;
    wire _5067;
    wire _214;
    reg f_lane0_out;
    wire _2478;
    wire _2479;
    wire _2472;
    wire _2473;
    wire _2469;
    wire _216;
    wire _2466;
    wire _2467;
    wire _2468;
    wire _2470;
    wire _2474;
    wire _2475;
    wire _2480;
    wire [1:0] _6039;
    wire _2093;
    wire _2090;
    wire [13:0] _2081;
    wire [15:0] _2082;
    wire [14:0] _2078;
    wire [15:0] _2079;
    wire [15:0] _2083;
    wire [14:0] _2075;
    wire [15:0] _2076;
    wire _2073;
    wire [15:0] _2084;
    reg [15:0] _2087;
    wire _2088;
    wire _2072;
    wire _2089;
    wire _2064;
    wire [17:0] _2041;
    wire [18:0] _2037;
    wire [18:0] _2035;
    reg [18:0] _2038;
    wire _2039;
    wire _2040;
    wire [18:0] _2042;
    wire [17:0] _2033;
    wire _2031;
    wire _2032;
    wire [18:0] _2034;
    wire _2043;
    wire [17:0] _2028;
    wire _2023;
    wire _2022;
    wire _2024;
    wire [16:0] _2018;
    wire _2011;
    wire [1:0] _2012;
    wire [3:0] _2013;
    wire [7:0] _2014;
    wire [15:0] _2015;
    wire [16:0] _2016;
    wire [16:0] _2009;
    wire [16:0] _2017;
    wire _2002;
    wire _6026;
    wire _6023;
    wire _6024;
    wire _6025;
    wire _2067;
    wire _2068;
    wire [15:0] _2008;
    wire [15:0] _6009;
    wire [15:0] _6010;
    wire [15:0] _6011;
    wire [15:0] _6013;
    wire [15:0] _6015;
    wire _5099;
    wire [16:0] _5091;
    reg [16:0] _5094;
    wire [16:0] _5086;
    wire [16:0] _5085;
    wire [16:0] _5087;
    reg [16:0] _5090;
    wire [7:0] _218;
    wire [8:0] _5103;
    wire [7:0] _5105;
    wire [7:0] _5106;
    wire [7:0] _5107;
    wire [7:0] _5109;
    wire [7:0] _219;
    reg [7:0] _5076;
    wire [8:0] _5102;
    wire [8:0] _5104;
    wire _5110;
    wire _5111;
    wire _5112;
    wire _5114;
    wire _220;
    reg g_extra;
    wire [16:0] _5095;
    wire [16:0] _5081;
    wire _5096;
    wire _5079;
    wire _5078;
    wire _5080;
    wire _5097;
    wire _5100;
    wire _5077;
    wire _5101;
    wire [15:0] _6017;
    wire _5072;
    wire _6006;
    wire _5999;
    wire _2785;
    wire _2778;
    wire [2:0] _222;
    wire [2:0] _5988;
    wire [2:0] _5989;
    wire [2:0] _5984;
    wire _5980;
    wire _5978;
    wire _5979;
    wire _5981;
    wire [2:0] _5985;
    wire _5976;
    wire [2:0] _5990;
    wire [2:0] _5991;
    wire [2:0] _5970;
    wire [2:0] _5971;
    wire [2:0] _5966;
    wire _5962;
    wire _5960;
    wire _5961;
    wire _5963;
    wire [2:0] _5967;
    wire _5958;
    wire [2:0] _5972;
    wire [7:0] _5130;
    wire [7:0] _5131;
    wire [7:0] _223;
    reg [7:0] g_lim;
    wire [15:0] _2137;
    wire [15:0] _225;
    wire [14:0] _4725;
    wire [15:0] _4726;
    wire [15:0] _5132;
    wire [15:0] _5133;
    wire [15:0] _5134;
    wire [15:0] _5136;
    wire [15:0] _226;
    reg [15:0] g_sr;
    wire [3:0] _5122;
    wire [3:0] _228;
    wire _5123;
    wire [3:0] _5124;
    wire [7:0] _5126;
    wire [7:0] _5120;
    wire [7:0] _5127;
    wire [15:0] _5128;
    wire _5129;
    wire _5157;
    wire [5:0] _5143;
    wire _5144;
    wire [9:0] _5139;
    wire _5141;
    wire _5137;
    wire _230;
    wire _5138;
    wire _5142;
    wire _5145;
    wire _5147;
    wire _5148;
    wire _5149;
    wire _5150;
    wire _5151;
    wire _5153;
    wire _5155;
    wire _231;
    reg g_len_cap;
    wire _5158;
    wire _5160;
    wire _232;
    reg g_len_known;
    wire [15:0] _2138;
    wire [15:0] _5950;
    wire [15:0] _5951;
    wire [15:0] _5952;
    wire _5925;
    wire _5038;
    wire _5037;
    wire _5036;
    wire _5035;
    wire _5034;
    wire _5033;
    wire _5032;
    wire _5028;
    wire _5027;
    wire _5026;
    wire _5025;
    wire _5024;
    wire _5023;
    wire _5022;
    wire _5169;
    wire _5171;
    wire _5173;
    wire _233;
    reg _2346;
    wire [7:0] _5177;
    wire [7:0] _234;
    reg [7:0] _5176;
    wire [7:0] _235;
    wire _5015;
    wire _5016;
    wire [7:0] _5017;
    wire _236;
    wire _2783;
    wire [5:0] _5826;
    wire [5:0] _5824;
    wire [5:0] _5827;
    wire _2590;
    wire _4236;
    wire _4233;
    wire _238;
    wire _4234;
    wire _5820;
    wire _2621;
    wire _2622;
    wire _1863;
    wire [2:0] _1857;
    wire _1852;
    wire g_tx_bit;
    wire _1853;
    wire _1854;
    wire _1855;
    wire [2:0] _1858;
    wire _1860;
    wire _1861;
    wire _1826;
    wire _1862;
    wire _1864;
    reg _1867;
    wire _1819;
    wire [5:0] _1810;
    wire _1811;
    wire _1812;
    wire [9:0] _1806;
    wire _1808;
    wire _1809;
    wire _1813;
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
    wire _5208;
    wire _5209;
    wire _239;
    reg _5180;
    wire _5221;
    wire _5219;
    wire _5220;
    reg _5222;
    wire _5223;
    wire _5224;
    wire _5216;
    wire _5213;
    wire _5210;
    wire _5211;
    wire _5214;
    wire _5215;
    wire _5217;
    wire _5225;
    wire _5227;
    wire _5229;
    wire _5231;
    wire _5233;
    wire _240;
    reg f_lane1_out;
    wire _2539;
    wire _2540;
    wire _1758;
    wire _1755;
    wire [13:0] _1746;
    wire [15:0] _1747;
    wire [14:0] _1743;
    wire [15:0] _1744;
    wire [15:0] _1748;
    wire [14:0] _1740;
    wire [15:0] _1741;
    wire _1738;
    wire [15:0] _1749;
    reg [15:0] _1752;
    wire _1753;
    wire _1737;
    wire _1754;
    wire _1729;
    wire [17:0] _1706;
    wire [18:0] _1700;
    reg [18:0] _1703;
    wire _1704;
    wire _1705;
    wire [18:0] _1707;
    wire [17:0] _1698;
    wire _1696;
    wire _1697;
    wire [18:0] _1699;
    wire _1708;
    wire [17:0] _1693;
    wire _1688;
    wire _1687;
    wire _1689;
    wire [16:0] _1683;
    wire _1676;
    wire [1:0] _1677;
    wire [3:0] _1678;
    wire [7:0] _1679;
    wire [15:0] _1680;
    wire [16:0] _1681;
    wire [16:0] _1674;
    wire [16:0] _1682;
    wire _1667;
    wire _5733;
    wire _5730;
    wire _5731;
    wire _5732;
    wire _1732;
    wire _1733;
    wire [15:0] _1673;
    wire [15:0] _5716;
    wire [15:0] _5717;
    wire [15:0] _5718;
    wire [15:0] _5720;
    wire [15:0] _5722;
    wire _5265;
    wire [16:0] _5257;
    reg [16:0] _5260;
    wire [16:0] _5251;
    wire [16:0] _5253;
    reg [16:0] _5256;
    wire [7:0] _242;
    wire [8:0] _5269;
    wire [7:0] _5271;
    wire [7:0] _5272;
    wire [7:0] _5273;
    wire [7:0] _5275;
    wire [7:0] _243;
    reg [7:0] _5242;
    wire [8:0] _5268;
    wire [8:0] _5270;
    wire _5276;
    wire _5277;
    wire _5278;
    wire _5280;
    wire _244;
    reg g_extra_0;
    wire [16:0] _5261;
    wire [16:0] _5247;
    wire _5262;
    wire _5245;
    wire _5244;
    wire _5246;
    wire _5263;
    wire _5266;
    wire _5243;
    wire _5267;
    wire [15:0] _5724;
    wire _5238;
    wire _5713;
    wire _5706;
    wire _2801;
    wire _2794;
    wire [2:0] _246;
    wire [2:0] _5695;
    wire [2:0] _5696;
    wire [2:0] _5691;
    wire _5687;
    wire _5685;
    wire _5686;
    wire _5688;
    wire [2:0] _5692;
    wire _5683;
    wire [2:0] _5697;
    wire [2:0] _5698;
    wire [2:0] _5677;
    wire [2:0] _5678;
    wire [2:0] _5673;
    wire _5669;
    wire _5667;
    wire _5668;
    wire _5670;
    wire [2:0] _5674;
    wire _5665;
    wire [2:0] _5679;
    wire [7:0] _5296;
    wire [7:0] _5297;
    wire [7:0] _247;
    reg [7:0] g_lim_0;
    wire [15:0] _1802;
    wire [15:0] _249;
    wire [14:0] _4649;
    wire [15:0] _4650;
    wire [15:0] _5298;
    wire [15:0] _5299;
    wire [15:0] _5300;
    wire [15:0] _5302;
    wire [15:0] _250;
    reg [15:0] g_sr_0;
    wire [3:0] _5288;
    wire [3:0] _252;
    wire _5289;
    wire [3:0] _5290;
    wire [7:0] _5292;
    wire [5:0] _254;
    wire [7:0] _5286;
    wire [7:0] _5293;
    wire [15:0] _5294;
    wire _5295;
    wire _5323;
    wire [5:0] _5309;
    wire _5310;
    wire [9:0] _5305;
    wire _5307;
    wire _5303;
    wire _256;
    wire _5304;
    wire _5308;
    wire _5311;
    wire _5313;
    wire _5314;
    wire _5315;
    wire _5316;
    wire _5317;
    wire _5319;
    wire _5321;
    wire _257;
    reg g_len_cap_0;
    wire _5324;
    wire _5326;
    wire _258;
    reg g_len_known_0;
    wire [15:0] _1803;
    wire [15:0] _5657;
    wire [15:0] _5658;
    wire [15:0] _5659;
    wire _5632;
    wire _5204;
    wire _5203;
    wire _5202;
    wire _5201;
    wire _5200;
    wire _5199;
    wire _5198;
    wire _5194;
    wire _5193;
    wire _5192;
    wire _5191;
    wire _5190;
    wire _5189;
    wire _5188;
    wire [7:0] _2458;
    wire [7:0] _2457;
    wire [7:0] _2456;
    wire [7:0] _2455;
    wire [7:0] _2454;
    wire [7:0] _2453;
    wire [7:0] _2452;
    wire [7:0] _2451;
    wire [7:0] _2450;
    wire [7:0] _2449;
    wire [7:0] _2448;
    wire [7:0] _2447;
    wire [7:0] _2446;
    wire [7:0] _2445;
    wire [7:0] _2444;
    wire [127:0] _260;
    wire [7:0] _2443;
    reg [11:0] _2242;
    wire [11:0] _2411;
    wire [11:0] _5327;
    wire [11:0] _5328;
    wire [11:0] _261;
    reg [11:0] f_pkt_wa0;
    wire [11:0] _2412;
    wire [11:0] _2408;
    wire [11:0] _5329;
    wire [11:0] _5330;
    wire [11:0] _262;
    reg [11:0] f_pkt_wa1;
    wire [11:0] _2409;
    wire _1589;
    wire [11:0] _264;
    wire [12:0] _1577;
    wire _1583;
    wire _1584;
    wire _5334;
    wire _5335;
    wire _265;
    reg _2436;
    wire _5341;
    wire _5342;
    wire _267;
    wire _5336;
    wire _268;
    reg _5333;
    wire _5338;
    wire _2384;
    wire _2385;
    wire _2381;
    wire _2382;
    wire _2383;
    wire _2386;
    wire f_pkt_gh;
    wire _5339;
    wire _5343;
    wire _5345;
    wire _5347;
    wire _5349;
    wire _269;
    reg _2389;
    wire _5350;
    wire _270;
    wire _1585;
    wire _1586;
    wire _1587;
    wire _272;
    wire _1588;
    wire _1590;
    wire [11:0] _5351;
    wire [11:0] _273;
    reg [11:0] _2241;
    wire [11:0] _2410;
    wire [11:0] _2413;
    wire [11:0] _2414;
    wire [3:0] _5352;
    wire [3:0] _274;
    reg [3:0] _2442;
    reg [7:0] _2459;
    wire _2376;
    wire _2377;
    wire _1925;
    wire _1926;
    wire [12:0] _1920;
    wire [11:0] _276;
    wire [12:0] _1919;
    wire [12:0] f_pkt_addr1;
    wire _1922;
    wire _1923;
    wire [11:0] _278;
    wire [11:0] _5365;
    wire [11:0] _5366;
    wire [11:0] _5363;
    wire _5361;
    wire [11:0] _5364;
    wire _1911;
    wire f_pkt_wr1;
    wire _5354;
    wire _5356;
    wire _5358;
    wire _279;
    reg f_pkt_wv1;
    wire _1874;
    wire _1913;
    wire _1869;
    wire f_pkt_push1;
    wire _1914;
    wire f_pkt_acc1;
    wire [11:0] _5367;
    wire [11:0] _5369;
    wire [11:0] _280;
    reg [11:0] _1917;
    wire _1918;
    wire _1924;
    wire _1927;
    wire _2373;
    wire _2368;
    wire _2363;
    wire _5377;
    wire _5379;
    wire _281;
    reg _2361;
    wire _2357;
    wire _2358;
    wire _2362;
    wire _2364;
    wire _2369;
    wire _2374;
    wire f_pkt_tx_req1;
    wire _2378;
    wire _5403;
    wire [6:0] _1579;
    wire _5383;
    wire [6:0] _283;
    wire _5381;
    wire _5384;
    wire [6:0] _5386;
    wire [6:0] _5387;
    wire [6:0] _284;
    reg [6:0] _1580;
    wire [12:0] _1582;
    wire _2225;
    wire _2226;
    wire [12:0] _2220;
    wire [11:0] _286;
    wire [12:0] _2219;
    wire [12:0] f_pkt_addr0;
    wire _2222;
    wire _2223;
    wire [11:0] _288;
    wire [11:0] _5393;
    wire [11:0] _5390;
    wire _5388;
    wire [11:0] _5391;
    wire [11:0] _5394;
    wire [11:0] _5396;
    wire [11:0] _289;
    reg [11:0] _2217;
    wire _2218;
    wire _2224;
    wire _2227;
    wire [1:0] _5399;
    wire [1:0] _5401;
    wire [1:0] _290;
    reg [1:0] _1909;
    wire _2211;
    wire _1905;
    wire f_rmw_go;
    wire f_pkt_wr0;
    wire _2209;
    wire _2213;
    wire _2204;
    wire f_pkt_push0;
    wire _2214;
    wire f_pkt_acc0;
    wire _5405;
    wire _5407;
    wire _291;
    reg f_pkt_wv0;
    wire _2350;
    wire _2351;
    wire _2354;
    wire _2355;
    wire _2356;
    wire f_pkt_g1;
    wire _5408;
    wire _5410;
    wire _5412;
    wire _292;
    reg _2372;
    wire [7:0] _5416;
    wire [7:0] _293;
    reg [7:0] _5415;
    wire [7:0] _294;
    wire _4428;
    wire _4429;
    reg [8:0] _4430;
    wire _4422;
    wire _4423;
    reg [8:0] _4424;
    wire _4416;
    wire _4417;
    reg [8:0] _4418;
    wire _4410;
    wire _4411;
    reg [8:0] _4412;
    wire _4404;
    wire _4405;
    reg [8:0] _4406;
    wire _4398;
    wire _4399;
    reg [8:0] _4400;
    wire _4392;
    wire _4393;
    reg [8:0] _4394;
    wire _4386;
    wire _4387;
    reg [8:0] _4388;
    wire _4380;
    wire _4381;
    reg [8:0] _4382;
    wire _4374;
    wire _4375;
    reg [8:0] _4376;
    wire _4368;
    wire _4369;
    reg [8:0] _4370;
    wire _4362;
    wire _4363;
    reg [8:0] _4364;
    wire _4356;
    wire _4357;
    reg [8:0] _4358;
    wire _4350;
    wire _4351;
    reg [8:0] _4352;
    wire _4344;
    wire _4345;
    reg [8:0] _4346;
    wire _4338;
    wire _4339;
    reg [8:0] _4340;
    wire _4332;
    wire _4333;
    reg [8:0] _4334;
    wire _4326;
    wire _4327;
    reg [8:0] _4328;
    wire _4320;
    wire _4321;
    reg [8:0] _4322;
    wire _4314;
    wire _4315;
    reg [8:0] _4316;
    wire _4308;
    wire _4309;
    reg [8:0] _4310;
    wire _4302;
    wire _4303;
    reg [8:0] _4304;
    wire _4296;
    wire _4297;
    reg [8:0] _4298;
    wire _4290;
    wire _4291;
    reg [8:0] _4292;
    wire _4284;
    wire _4285;
    reg [8:0] _4286;
    wire _4278;
    wire _4279;
    reg [8:0] _4280;
    wire _4272;
    wire _4273;
    reg [8:0] _4274;
    wire _4266;
    wire _4267;
    reg [8:0] _4268;
    wire _4260;
    wire _4261;
    reg [8:0] _4262;
    wire _4254;
    wire _4255;
    reg [8:0] _4256;
    wire _4248;
    wire _4249;
    reg [8:0] _4250;
    wire [4:0] _5418;
    wire [4:0] _5419;
    wire [4:0] _295;
    reg [4:0] _4240;
    wire _4242;
    wire _4243;
    wire _5426;
    wire [7:0] _5427;
    wire [7:0] _5425;
    wire [7:0] _5428;
    wire [7:0] _296;
    reg [7:0] _5424;
    wire [7:0] _5529;
    wire [7:0] _5436;
    wire [7:0] _5434;
    wire [7:0] _5437;
    wire [7:0] _5438;
    wire [7:0] _297;
    reg [7:0] _5433;
    wire _4216;
    wire [7:0] _4218;
    wire _4214;
    wire [7:0] _4215;
    wire [7:0] _4219;
    wire [1:0] _4209;
    wire [7:0] _4211;
    wire [1:0] _4207;
    wire [7:0] _4208;
    wire [7:0] _4212;
    wire [2:0] _4202;
    wire [7:0] _4204;
    wire [2:0] _4200;
    wire [7:0] _4201;
    wire [7:0] _4205;
    wire [3:0] _4195;
    wire [7:0] _4197;
    wire [3:0] _4193;
    wire [7:0] _4194;
    wire [7:0] _4198;
    wire [4:0] _4188;
    wire [7:0] _4190;
    wire [4:0] _4186;
    wire [7:0] _4187;
    wire [7:0] _4191;
    wire [5:0] _4181;
    wire [7:0] _4183;
    wire [5:0] _4179;
    wire [7:0] _4180;
    wire [7:0] _4184;
    wire [6:0] _4174;
    wire [7:0] _4176;
    wire [6:0] _4172;
    wire [7:0] _4173;
    wire [7:0] _4177;
    wire _5442;
    wire _5444;
    wire _5440;
    wire _5446;
    wire _5447;
    wire _298;
    reg f_rx_msb;
    wire [7:0] _4170;
    wire [3:0] _4165;
    wire [2:0] _4166;
    reg [7:0] _4220;
    wire [3:0] _5491;
    wire [3:0] _5490;
    wire [7:0] _5492;
    wire [1:0] _5488;
    wire [5:0] _5487;
    wire [7:0] _5489;
    wire _5485;
    wire [6:0] _5484;
    wire [7:0] _5486;
    reg [7:0] _5493;
    wire [3:0] _5481;
    wire [3:0] _5480;
    wire [7:0] _5482;
    wire [5:0] _5478;
    wire [1:0] _5477;
    wire [7:0] _5479;
    wire [6:0] _5475;
    reg [7:0] _5472;
    wire [3:0] _5465;
    wire [7:0] _5466;
    wire [5:0] _5461;
    wire [7:0] _5462;
    wire [6:0] _5457;
    wire [7:0] _5458;
    wire _5455;
    wire [7:0] _5459;
    wire _5454;
    wire [7:0] _5463;
    wire _5453;
    wire [7:0] _5467;
    wire [7:0] _5473;
    wire _5474;
    wire [7:0] _5476;
    reg [7:0] _5483;
    reg [7:0] _5494;
    wire [7:0] _5495;
    wire [7:0] _299;
    reg [7:0] f_rx_sr;
    wire [7:0] _4221;
    reg [7:0] f_eng_d;
    wire _5435;
    wire _5524;
    wire _5429;
    wire _5430;
    wire _5522;
    wire [3:0] _5511;
    wire [1:0] _5451;
    wire [4:0] _301;
    wire [2:0] _5448;
    wire _5449;
    wire [1:0] _5452;
    reg [4:0] _5508;
    wire [4:0] _5503;
    wire [4:0] _5509;
    wire _5510;
    wire [3:0] _5513;
    wire _5499;
    wire [3:0] _5501;
    wire _5497;
    wire [3:0] _5514;
    wire _5496;
    wire [3:0] _5515;
    wire [3:0] _5516;
    wire [3:0] _302;
    reg [3:0] f_rx_n;
    wire _2697;
    wire _2698;
    wire [2:0] _2688;
    wire [2:0] _2687;
    wire [2:0] _2686;
    wire [2:0] _2685;
    reg [2:0] f_w_rx_pin;
    wire _2690;
    wire _2684;
    wire f_partial;
    wire _2692;
    wire _2699;
    wire [1:0] _2677;
    wire [1:0] _2676;
    wire [1:0] _2675;
    wire [1:0] _2674;
    reg [1:0] f_w_rx_op;
    wire [1:0] f_a_rx_op;
    wire _2682;
    wire _2683;
    wire _2700;
    reg f_eng_push;
    wire _2709;
    wire _2706;
    wire _2707;
    wire _2705;
    wire _2708;
    wire _2710;
    wire _5525;
    wire _304;
    reg _5519;
    wire _305;
    wire _5520;
    wire _306;
    wire _5527;
    wire _307;
    reg f_eng_wait;
    wire [7:0] _5528;
    wire [7:0] _5530;
    wire [7:0] _5531;
    wire [7:0] _308;
    wire [7:0] _309;
    wire [8:0] _4229;
    wire [7:0] _311;
    wire _313;
    wire [8:0] _4228;
    wire [8:0] _4230;
    reg [8:0] _4244;
    wire [4:0] _5537;
    wire _5534;
    wire _2803;
    wire _2804;
    wire _2805;
    wire _2806;
    wire _2787;
    wire _2788;
    wire _2789;
    wire _2790;
    wire _2807;
    wire _2772;
    wire [1:0] _2766;
    wire [1:0] _2764;
    wire [1:0] _2767;
    wire [1:0] _2762;
    wire [1:0] _2761;
    wire [1:0] _2760;
    wire [1:0] _2759;
    reg [1:0] _2763;
    wire [1:0] f_a_tx_op;
    wire _2770;
    wire _2773;
    wire _5532;
    wire _5533;
    wire _314;
    wire _5535;
    wire [4:0] _5538;
    wire [4:0] _315;
    reg [4:0] _4227;
    reg [8:0] _4431;
    wire [7:0] _4432;
    wire _5181;
    wire _5182;
    wire [7:0] _5183;
    wire _316;
    wire _2799;
    wire _2797;
    wire _2798;
    wire _2800;
    wire [7:0] _5185;
    wire [6:0] _5545;
    wire [7:0] _5546;
    wire [6:0] _5543;
    wire [7:0] _5544;
    wire [7:0] _5547;
    wire [7:0] _5548;
    wire [7:0] _5549;
    wire [7:0] _5550;
    wire [7:0] _5551;
    wire [7:0] _5539;
    wire [7:0] _5540;
    wire [7:0] _5541;
    wire [7:0] _5542;
    wire [7:0] _5552;
    wire [7:0] _317;
    reg [7:0] g_byte;
    wire [7:0] _5186;
    wire _5187;
    wire [7:0] _5195;
    wire _319;
    wire [7:0] _5196;
    wire _5197;
    wire [2:0] _5560;
    wire [2:0] _5561;
    wire [2:0] _5562;
    wire [2:0] _5563;
    wire [2:0] _5564;
    wire [2:0] _5554;
    wire [2:0] _5555;
    wire [2:0] _5556;
    wire [2:0] _5557;
    wire [2:0] _5558;
    wire [2:0] _5565;
    wire [2:0] _5567;
    wire [2:0] _320;
    reg [2:0] g_bitpos;
    reg _5205;
    wire _322;
    wire [31:0] _324;
    wire [30:0] _5620;
    wire [31:0] _5622;
    wire _5613;
    wire _5614;
    wire [31:0] _5616;
    wire [30:0] _5610;
    wire [31:0] _5612;
    wire [31:0] _5617;
    wire [5:0] _326;
    wire [5:0] _5606;
    wire _5607;
    wire _5608;
    wire [9:0] _5601;
    wire _5603;
    wire _5604;
    wire _328;
    wire _5600;
    wire _5605;
    wire _5609;
    wire [31:0] _5618;
    wire [31:0] _5619;
    wire [5:0] _330;
    wire [5:0] _5577;
    wire [5:0] _5578;
    wire [5:0] _5579;
    wire [5:0] _5580;
    wire [5:0] _5571;
    wire [5:0] _5572;
    wire [5:0] _5573;
    wire [5:0] _5574;
    wire [5:0] _5575;
    wire [5:0] _5581;
    wire [5:0] _5582;
    wire [5:0] _5584;
    wire [5:0] _331;
    reg [5:0] g_left;
    wire _1848;
    wire _1849;
    wire _4669;
    wire _4668;
    wire _4670;
    wire _4671;
    wire [31:0] _5623;
    wire _1790;
    wire [31:0] _5624;
    wire [31:0] _5625;
    wire [31:0] _333;
    wire _5591;
    wire _5592;
    wire [31:0] _5594;
    wire [30:0] _5588;
    wire [31:0] _5590;
    wire [31:0] _5595;
    wire [30:0] _5585;
    wire [31:0] _5587;
    wire [31:0] _5596;
    wire [31:0] _5597;
    wire [31:0] _5598;
    wire [31:0] _5599;
    wire [31:0] _5626;
    wire [31:0] _5627;
    wire [31:0] _5629;
    wire [31:0] _334;
    reg [31:0] g_crc;
    wire _4675;
    wire _4676;
    wire _5206;
    wire _5207;
    wire _5630;
    wire _5631;
    wire _5633;
    wire _5635;
    wire _335;
    reg g_last;
    wire _2571;
    wire _2568;
    wire _2572;
    wire _5637;
    wire _5638;
    wire _5639;
    wire _5641;
    wire _336;
    reg g_prev;
    wire _2565;
    wire _5642;
    wire _5643;
    wire _337;
    reg _2561;
    wire _2557;
    wire _5645;
    wire _5647;
    wire _5649;
    wire _338;
    reg _2555;
    wire _2551;
    wire _2552;
    wire _2556;
    wire _2558;
    wire _2562;
    wire _2550;
    wire _2566;
    wire _2573;
    wire _2574;
    wire _2575;
    wire [15:0] _5660;
    wire [15:0] _5651;
    wire [15:0] _5652;
    wire [15:0] _5653;
    wire [15:0] _5654;
    wire [15:0] _5655;
    wire [15:0] _5661;
    wire [15:0] _5663;
    wire [15:0] _339;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _1843;
    wire _1850;
    wire [2:0] _5680;
    wire [2:0] _5681;
    wire [2:0] _5699;
    wire [2:0] _5701;
    wire [2:0] _340;
    reg [2:0] g_run;
    wire _1788;
    wire [1:0] _342;
    wire _1783;
    wire _1784;
    wire _1789;
    wire _2791;
    wire _2792;
    wire _2795;
    wire _1777;
    wire _1778;
    reg _1774;
    wire _1775;
    wire _1767;
    wire _1766;
    wire _1765;
    wire _1764;
    wire _1763;
    wire _1762;
    wire _1761;
    wire _1760;
    wire [2:0] _344;
    reg _1768;
    reg _1771;
    wire _1776;
    wire _346;
    wire _1779;
    wire _1838;
    wire _1735;
    wire _1736;
    wire _1835;
    wire _1834;
    wire _1836;
    wire _1839;
    wire _1840;
    wire _1841;
    wire _1832;
    wire _1831;
    wire _1833;
    wire _1842;
    wire _2796;
    wire _2802;
    wire _5702;
    wire _5703;
    wire _5704;
    wire _5708;
    wire _5360;
    wire _5710;
    wire _5373;
    wire _5371;
    wire _5374;
    wire _5375;
    wire _5712;
    wire _347;
    reg _2367;
    wire _5714;
    wire _348;
    wire _1827;
    wire _350;
    wire _1828;
    wire _1829;
    wire _1830;
    wire _5235;
    wire _5234;
    wire _5236;
    wire _5237;
    wire _5239;
    wire [15:0] _5725;
    wire [15:0] _5727;
    wire [15:0] _351;
    reg [15:0] g_ph;
    wire _1731;
    wire _1661;
    wire _1660;
    wire _1659;
    wire _1658;
    wire _1657;
    wire _1656;
    wire _1655;
    wire _1654;
    reg _1662;
    reg _1665;
    wire _1666;
    wire _1685;
    wire _1686;
    wire _1734;
    wire [17:0] _1725;
    wire _1723;
    wire _1724;
    wire [18:0] _1726;
    wire [17:0] _1721;
    wire [14:0] _1712;
    wire [15:0] _1713;
    reg [15:0] _1716;
    wire [18:0] _1718;
    wire _1719;
    wire _1720;
    wire [18:0] _1722;
    wire _1727;
    wire _5728;
    wire _5729;
    wire _5734;
    wire _5736;
    wire _352;
    reg g_hoff;
    wire _1668;
    wire [16:0] _1684;
    wire [18:0] _1690;
    wire _1691;
    wire _1692;
    wire [18:0] _1694;
    wire [17:0] _1646;
    wire [18:0] _1639;
    wire [15:0] _354;
    wire [14:0] _1632;
    wire [15:0] _1633;
    wire [18:0] _1634;
    wire [16:0] _1635;
    wire [18:0] _1637;
    wire [18:0] _1640;
    reg [18:0] _1643;
    wire _1644;
    wire _1645;
    wire [18:0] _1647;
    wire _1695;
    wire _1709;
    wire _911;
    wire _1628;
    wire _1627;
    wire _1629;
    wire _1710;
    wire _1728;
    wire _1730;
    wire _1756;
    wire _1623;
    wire _1624;
    wire _1621;
    wire _1625;
    wire _1618;
    reg _1615;
    wire _1608;
    wire _1607;
    wire _1606;
    wire _1605;
    wire _1604;
    wire _1603;
    wire _1602;
    wire _1601;
    wire [2:0] _356;
    reg _1609;
    reg _1612;
    wire _1616;
    wire _1617;
    wire _1619;
    wire _1626;
    wire _1759;
    wire _1780;
    wire [1:0] _358;
    wire _2533;
    wire _2534;
    wire _360;
    wire _2530;
    wire _362;
    wire _364;
    wire _2527;
    wire _2528;
    wire _2529;
    wire _2531;
    wire _2535;
    wire _2536;
    wire _2541;
    wire [1:0] _5746;
    wire [1:0] _5798;
    wire _1825;
    wire [1:0] _5800;
    wire _5569;
    wire [1:0] _5807;
    wire _2526;
    wire [1:0] _5814;
    wire _2523;
    wire _2524;
    wire [1:0] _5816;
    wire [1:0] _365;
    reg [1:0] g_mode;
    wire _1599;
    wire _1600;
    wire _1781;
    wire _1791;
    wire _1805;
    wire _1814;
    wire g_rx_push;
    reg g_push_r;
    wire _1868;
    wire _2623;
    wire _5420;
    wire _5421;
    wire _5818;
    wire _5821;
    wire _366;
    reg _2620;
    wire _2626;
    wire _2625;
    wire _2627;
    wire _2586;
    wire _2587;
    wire _2198;
    wire [2:0] _2192;
    wire _2187;
    wire g_tx_bit_0;
    wire _2188;
    wire _2189;
    wire _2190;
    wire [2:0] _2193;
    wire _2195;
    wire _2196;
    wire _2161;
    wire _2197;
    wire _2199;
    reg _2202;
    wire _2154;
    wire g_rx_push_0;
    reg g_push_r_0;
    wire _2203;
    wire _2588;
    wire _4836;
    wire _368;
    wire _4837;
    wire _369;
    wire _4235;
    wire _4237;
    wire _5822;
    wire [5:0] _5828;
    reg [5:0] _5831;
    wire [5:0] _370;
    wire f_tx_empty;
    wire _2781;
    wire _2782;
    wire _2784;
    wire [7:0] _5019;
    wire [6:0] _5838;
    wire [7:0] _5839;
    wire [6:0] _5836;
    wire [7:0] _5837;
    wire [7:0] _5840;
    wire [7:0] _5841;
    wire [7:0] _5842;
    wire [7:0] _5843;
    wire [7:0] _5844;
    wire [7:0] _5832;
    wire [7:0] _5833;
    wire [7:0] _5834;
    wire [7:0] _5835;
    wire [7:0] _5845;
    wire [7:0] _371;
    reg [7:0] g_byte_0;
    wire [7:0] _5020;
    wire _5021;
    wire [7:0] _5029;
    wire _373;
    wire [7:0] _5030;
    wire _5031;
    wire [2:0] _5853;
    wire [5:0] _375;
    wire [5:0] _2145;
    wire _2146;
    wire _2147;
    wire [9:0] _2141;
    wire _2143;
    wire _2144;
    wire _2148;
    wire _2149;
    wire [2:0] _5854;
    wire [2:0] _5855;
    wire [2:0] _5856;
    wire [2:0] _5857;
    wire [2:0] _5847;
    wire [2:0] _5848;
    wire [2:0] _5849;
    wire [2:0] _5850;
    wire [2:0] _5851;
    wire [2:0] _5858;
    wire [2:0] _5860;
    wire [2:0] _376;
    reg [2:0] g_bitpos_0;
    reg _5039;
    wire _378;
    wire [31:0] _380;
    wire [30:0] _5913;
    wire [31:0] _5915;
    wire _5906;
    wire _5907;
    wire [31:0] _5909;
    wire [30:0] _5903;
    wire [31:0] _5905;
    wire [31:0] _5910;
    wire [5:0] _382;
    wire [5:0] _5899;
    wire _5900;
    wire _5901;
    wire [9:0] _5894;
    wire _5896;
    wire _5897;
    wire _384;
    wire _5893;
    wire _5898;
    wire _5902;
    wire [31:0] _5911;
    wire _2126;
    wire _2140;
    wire [31:0] _5912;
    wire [5:0] _386;
    wire [5:0] _5870;
    wire [5:0] _5871;
    wire [5:0] _5872;
    wire [5:0] _5873;
    wire [5:0] _5864;
    wire [5:0] _5865;
    wire [5:0] _5866;
    wire [5:0] _5867;
    wire [5:0] _5868;
    wire [5:0] _5874;
    wire [5:0] _5875;
    wire [5:0] _5877;
    wire [5:0] _387;
    reg [5:0] g_left_0;
    wire _2183;
    wire _2184;
    wire _4745;
    wire _4744;
    wire _4746;
    wire _4747;
    wire [31:0] _5916;
    wire _2125;
    wire [31:0] _5917;
    wire [31:0] _5918;
    wire [31:0] _389;
    wire _5884;
    wire _5885;
    wire [31:0] _5887;
    wire [30:0] _5881;
    wire [31:0] _5883;
    wire [31:0] _5888;
    wire [30:0] _5878;
    wire [31:0] _5880;
    wire [31:0] _5889;
    wire [31:0] _5890;
    wire [31:0] _5891;
    wire [31:0] _5892;
    wire [31:0] _5919;
    wire [31:0] _5920;
    wire [31:0] _5922;
    wire [31:0] _390;
    reg [31:0] g_crc_0;
    wire _4751;
    wire _4752;
    wire _5040;
    wire _5041;
    wire _5923;
    wire _5924;
    wire _5926;
    wire _5928;
    wire _391;
    reg g_last_0;
    wire _2510;
    wire _2507;
    wire _2511;
    wire _5930;
    wire _5931;
    wire _5932;
    wire _5934;
    wire _392;
    reg g_prev_0;
    wire _2504;
    wire _5935;
    wire _5936;
    wire _393;
    reg _2500;
    wire _2496;
    wire _5938;
    wire _5940;
    wire _5942;
    wire _394;
    reg _2494;
    wire _2490;
    wire _2491;
    wire _2495;
    wire _2497;
    wire _2501;
    wire _2489;
    wire _2505;
    wire _2512;
    wire _2513;
    wire _2514;
    wire [15:0] _5953;
    wire [15:0] _5944;
    wire [15:0] _5945;
    wire [15:0] _5946;
    wire [15:0] _5947;
    wire [15:0] _5948;
    wire [15:0] _5954;
    wire [15:0] _5956;
    wire [15:0] _395;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _2178;
    wire _2185;
    wire [2:0] _5973;
    wire [2:0] _5974;
    wire [2:0] _5992;
    wire [2:0] _5994;
    wire [2:0] _396;
    reg [2:0] g_run_0;
    wire _2123;
    wire [1:0] _398;
    wire _2118;
    wire _2119;
    wire _2124;
    wire _2775;
    wire _2776;
    wire _2779;
    wire _2112;
    wire _2113;
    reg _2109;
    wire _2110;
    wire _2102;
    wire _2101;
    wire _2100;
    wire _2099;
    wire _2098;
    wire _2097;
    wire _2096;
    wire _2095;
    wire [2:0] _400;
    reg _2103;
    reg _2106;
    wire _2111;
    wire _402;
    wire _2114;
    wire _2173;
    wire _2070;
    wire _2071;
    wire _2170;
    wire _2169;
    wire _2171;
    wire _2174;
    wire _2175;
    wire _2176;
    wire _2167;
    wire _2166;
    wire _2168;
    wire _2177;
    wire _2780;
    wire _2786;
    wire _5995;
    wire _5996;
    wire _5997;
    wire _6001;
    wire _6003;
    wire _6005;
    wire _403;
    reg _2341;
    wire _6007;
    wire _404;
    wire _2162;
    wire _2163;
    wire _2164;
    wire _2165;
    wire _5069;
    wire _5068;
    wire _5070;
    wire _5071;
    wire _5073;
    wire [15:0] _6018;
    wire [15:0] _6020;
    wire [15:0] _405;
    reg [15:0] g_ph_0;
    wire _2066;
    wire _1996;
    wire _1995;
    wire _1994;
    wire _1993;
    wire _1992;
    wire _1991;
    wire _1990;
    wire [7:0] _407;
    reg [7:0] _1653;
    wire _1989;
    reg _1997;
    reg _2000;
    wire _2001;
    wire _2020;
    wire _2021;
    wire _2069;
    wire [17:0] _2060;
    wire _2058;
    wire _2059;
    wire [18:0] _2061;
    wire [17:0] _2056;
    wire [14:0] _2047;
    wire [15:0] _2048;
    reg [15:0] _2051;
    wire gnd;
    wire [18:0] _2053;
    wire _2054;
    wire _2055;
    wire [18:0] _2057;
    wire _2062;
    wire _6021;
    wire _6022;
    wire _6027;
    wire _6029;
    wire _408;
    reg g_hoff_0;
    wire _2003;
    wire [16:0] _2019;
    wire [18:0] _2025;
    wire _2026;
    wire _2027;
    wire [18:0] _2029;
    wire [17:0] _1984;
    wire [18:0] _1977;
    wire [15:0] _410;
    wire [14:0] _1970;
    wire [15:0] _1971;
    wire [18:0] _1972;
    wire [16:0] _1973;
    wire [18:0] _1975;
    wire [18:0] _1978;
    reg [18:0] _1981;
    wire _1982;
    wire _1983;
    wire [18:0] _1985;
    wire _2030;
    wire _2044;
    wire _897;
    wire _1966;
    wire _1965;
    wire _1967;
    wire _2045;
    wire _2063;
    wire _2065;
    wire _2091;
    wire [1:0] _412;
    wire _1961;
    wire _1962;
    wire _1963;
    wire _1956;
    reg _1953;
    wire _1946;
    wire _1945;
    wire _1944;
    wire _1943;
    wire _1942;
    wire _1941;
    wire _1940;
    wire _1939;
    wire [2:0] _414;
    reg _1947;
    reg _1950;
    wire _1954;
    wire _1955;
    wire _1957;
    wire _1964;
    wire _2094;
    wire _416;
    wire _2115;
    wire _1937;
    wire _1938;
    wire _2116;
    wire [1:0] _6091;
    wire _2160;
    wire [1:0] _6093;
    wire _5862;
    wire [1:0] _6100;
    wire _2465;
    wire [1:0] _6107;
    wire _2462;
    wire _2463;
    wire [1:0] _6109;
    wire [1:0] _417;
    reg [1:0] g_mode_0;
    wire _1959;
    wire _2337;
    wire _5168;
    wire _6115;
    wire _5164;
    wire [2:0] _3822;
    wire [2:0] _3821;
    wire [2:0] _3820;
    wire [2:0] _3819;
    reg [2:0] f_w_tx_pin;
    wire _3815;
    wire _3814;
    wire _3813;
    wire _3812;
    reg _3816;
    wire _6110;
    wire _6111;
    wire [2:0] _6113;
    wire [2:0] _418;
    wire _5162;
    wire _5165;
    wire _5166;
    wire _6117;
    wire _419;
    reg _2335;
    wire _421;
    wire _2331;
    wire _423;
    wire _2332;
    wire _2336;
    wire _2338;
    wire _2343;
    wire _2348;
    wire f_pkt_tx_req0;
    wire _2352;
    wire f_pkt_g0;
    wire _6118;
    wire _6120;
    wire _6122;
    wire _425;
    wire f_spec_we;
    wire _6124;
    wire _426;
    reg _1877;
    wire _2329;
    wire _1902;
    wire _428;
    wire _1901;
    wire f_store_we;
    wire [2:0] _6128;
    wire [2:0] _6129;
    wire [2:0] _6131;
    wire [2:0] _6132;
    wire [2:0] _429;
    reg [2:0] _1895;
    wire _1896;
    wire _1897;
    wire _1892;
    wire _1898;
    wire f_fetch_rd;
    wire _1900;
    wire _1904;
    wire _2328;
    wire _2330;
    wire _2395;
    wire _2398;
    wire _2400;
    wire _2401;
    wire _2402;
    wire _2403;
    wire _2406;
    wire _6126;
    wire _6134;
    wire _6135;
    wire _430;
    reg _551;
    wire _6139;
    wire [127:0] _6140;
    wire [127:0] _431;
    reg [127:0] _579;
    wire [63:0] _2765;
    wire [2:0] _4900;
    wire [2:0] _4899;
    wire [2:0] _4901;
    wire [2:0] _4897;
    wire [2:0] _4896;
    wire [2:0] _4895;
    wire [2:0] _4894;
    reg [2:0] _4898;
    wire [2:0] f_a_rst;
    wire _6141;
    wire _6142;
    wire [15:0] _6152;
    wire [15:0] _6154;
    wire [15:0] _432;
    reg [15:0] _528;
    wire [1:0] _1037;
    reg [15:0] _1038;
    wire _1040;
    wire _1108;
    wire [1:0] _511;
    wire [3:0] _512;
    wire [7:0] _513;
    wire [111:0] _1005;
    wire [7:0] f_chgmask3;
    wire [111:0] _999;
    wire [7:0] f_chgmask2;
    wire [7:0] f_chgmask0;
    reg [7:0] _6160;
    wire [7:0] _6161;
    wire [7:0] _6162;
    wire [7:0] f_watch;
    wire [7:0] _6157;
    wire [7:0] _6158;
    wire [7:0] _6163;
    wire _434;
    wire _6155;
    wire [7:0] _6164;
    reg [7:0] _6167;
    wire [7:0] f_kept;
    wire [7:0] _514;
    reg [7:0] _508;
    wire [7:0] f_chg_now;
    wire _6169;
    wire [7:0] _6171;
    wire _6168;
    wire [7:0] _6172;
    wire [7:0] _6174;
    wire [7:0] _436;
    reg [7:0] f_changed;
    wire [7:0] _510;
    wire [7:0] f_changed_all;
    wire [7:0] _1031;
    wire _1033;
    wire _1034;
    wire [7:0] f_chgmask1;
    wire _1030;
    wire _1035;
    wire [7:0] _1024;
    wire [7:0] _1022;
    wire [7:0] _438;
    reg [7:0] _489;
    reg [7:0] _492;
    wire [7:0] _1023;
    wire [7:0] _1025;
    wire _1027;
    wire [111:0] _993;
    wire f_valid1;
    wire _1028;
    wire _1036;
    wire _1109;
    wire _1119;
    wire _1158;
    wire _1159;
    wire _1163;
    wire f_fire1;
    wire [1:0] _1312;
    wire [1:0] f_winner;
    reg [5:0] _6184;
    wire _6185;
    wire _6186;
    wire [5:0] _6187;
    wire vdd;
    wire _440;
    wire _442;
    wire [5:0] _444;
    wire [5:0] _6178;
    wire [5:0] _445;
    reg [5:0] _6177;
    wire [1:0] f_policy;
    wire _6181;
    wire [5:0] _6182;
    wire [5:0] _6183;
    wire [5:0] _6188;
    wire _6179;
    wire [5:0] _6189;
    wire [5:0] _6190;
    wire [5:0] _446;
    reg [5:0] _1507;
    wire [5:0] _4066;
    wire _4067;
    wire _4068;
    wire _4069;
    wire _4074;
    wire _4079;
    wire _4084;
    wire _4065;
    wire _4085;
    wire _4112;
    wire _6192;
    wire _5003;
    wire _5004;
    wire _5002;
    wire _5005;
    wire _6194;
    wire _447;
    reg _1884;
    wire _449;
    wire _1879;
    wire _1880;
    wire _1881;
    wire _1885;
    wire _1890;
    wire _2671;
    wire _2661;
    wire _2662;
    wire f_entry_now;
    wire f_act_en;
    wire _6196;
    wire [15:0] _6206;
    wire [15:0] _6208;
    wire [15:0] _450;
    reg [15:0] f_clk0;
    wire [1:0] _2946;
    reg [15:0] _2947;
    wire [15:0] _2945;
    wire _2948;
    wire [63:0] _604;
    wire _2943;
    wire _2941;
    wire _2942;
    wire _2944;
    wire _2949;
    wire _2954;
    wire _2962;
    wire f_viol_now;
    wire [2:0] _6214;
    wire [2:0] _6217;
    wire _6210;
    wire [2:0] _6218;
    wire _6209;
    wire [2:0] _6223;
    wire [2:0] _6225;
    wire [2:0] _451;
    reg [2:0] _541;
    wire _543;
    wire f_in_fetch;
    wire _544;
    wire [127:0] _6230;
    wire _6226;
    wire [127:0] _6231;
    wire [127:0] _452;
    reg [127:0] _474;
    wire [511:0] _484;
    wire [111:0] _485;
    wire f_valid0;
    wire _499;
    wire _521;
    wire _847;
    wire _931;
    wire _978;
    wire f_in_eval;
    wire _979;
    wire _988;
    wire f_fire0;
    wire _1398;
    wire _1399;
    wire _1499;
    wire [1:0] _6250;
    wire _6235;
    wire [1:0] _6237;
    wire _6233;
    wire [1:0] _6251;
    wire _6232;
    wire [1:0] _6254;
    wire _454;
    wire [1:0] _6256;
    wire [1:0] _6258;
    wire [1:0] _455;
    reg [1:0] _469;
    wire _1557;
    wire _457;
    wire _3935;
    wire _3937;
    wire _6260;
    wire _6270;
    wire _458;
    reg f_sweeping;
    wire _6283;
    wire _459;
    reg f_image_valid;
    wire _461;
    wire _2889;
    wire _2890;
    wire [7:0] _6318;
    wire [7:0] _462;
    reg [7:0] f_pout;
    wire _3860;
    wire [23:0] _464;
    wire [2:0] _3856;
    reg _3867;
    wire [7:0] _3931;
    wire [7:0] _6320;
    assign _1550 = _93[11:0];
    assign _1547 = _1540 < _1537;
    assign _1548 = _1522 & _1547;
    assign _1549 = _1548 ? _1537 : _1540;
    assign _1551 = _1549 < _1550;
    assign _1552 = _1551 ? _1550 : _1549;
    assign _1553 = _1533 ? _1549 : _1552;
    assign _1539 = 12'b000000000000;
    assign _1391 = 12'b111111111111;
    assign _1388 = _1386[11:0];
    assign _1385 = 13'b0000000000000;
    assign _1382 = 10'b0000000000;
    assign _1383 = { _1382,
                     _1379 };
    assign _1384 = _1375 - _1383;
    assign _1378 = 3'b000;
    always @* begin
        case (f_winner)
        0:
            _1358 <= f_adjage0;
        1:
            _1358 <= f_adjage1;
        2:
            _1358 <= f_adjage2;
        default:
            _1358 <= f_adjage3;
        endcase
    end
    assign _1 = _1358;
    always @(posedge _442) begin
        if (_440)
            _1379 <= _1378;
        else
            _1379 <= _1;
    end
    assign _1380 = { _1382,
                     _1379 };
    assign _1365 = 13'b1111111111111;
    assign _1364 = _1362[12:0];
    assign _1359 = 16'b0001111111111111;
    assign _1363 = _1359 < _1362;
    assign _1366 = _1363 ? _1365 : _1364;
    assign _2 = _1366;
    always @(posedge _442) begin
        if (_440)
            _1375 <= _1385;
        else
            _1375 <= _2;
    end
    assign _1381 = _1375 < _1380;
    assign _1386 = _1381 ? _1385 : _1384;
    assign _1372 = 13'b0111111111111;
    assign _1387 = _1372 < _1386;
    assign _1390 = _1387 ? _1391 : _1388;
    assign _1370 = 1'b0;
    assign _1367 = 16'b1111111111111111;
    assign _1368 = _1362 == _1367;
    assign _3 = _1368;
    always @(posedge _442) begin
        if (_440)
            _1371 <= _1370;
        else
            _1371 <= _3;
    end
    assign _1392 = _1371 ? _1391 : _1390;
    assign _4 = _1392;
    always @(posedge _442) begin
        if (_440)
            _1540 <= _1539;
        else
            _1540 <= _4;
    end
    assign _1395 = _1362[11:0];
    always @* begin
        case (f_winner)
        0:
            _1361 <= _522;
        1:
            _1361 <= _1037;
        2:
            _1361 <= _1180;
        default:
            _1361 <= _1360;
        endcase
    end
    always @* begin
        case (_1361)
        0:
            _1362 <= f_clk0;
        1:
            _1362 <= _528;
        2:
            _1362 <= _531;
        default:
            _1362 <= _531;
        endcase
    end
    assign _1393 = 16'b0000111111111111;
    assign _1394 = _1393 < _1362;
    assign _1397 = _1394 ? _1391 : _1395;
    assign _5 = _1397;
    always @(posedge _442) begin
        if (_440)
            _1537 <= _1539;
        else
            _1537 <= _5;
    end
    assign _1541 = _1537 < _1540;
    assign _1542 = _1522 & _1541;
    assign _1543 = _1542 ? _1537 : _1540;
    assign _1534 = _93[23:12];
    assign _1544 = _1534 < _1543;
    assign _1545 = _1544 ? _1534 : _1543;
    assign _1532 = 8'b00000000;
    assign _1533 = _1517 == _1532;
    assign _1546 = _1533 ? _1543 : _1545;
    assign _1530 = 8'b11111111;
    assign _1529 = _1527[7:0];
    assign _1524 = 2'b10;
    assign _1523 = 2'b01;
    assign _1512 = _1508 == _1511;
    assign _1504 = _1500 & _1503;
    assign _1513 = _1504 & _1512;
    assign _6 = _1513;
    always @(posedge _442) begin
        if (_440)
            _1522 <= _1370;
        else
            _1522 <= _6;
    end
    assign _1525 = _1522 ? _1524 : _1523;
    assign _1519 = 7'b0000000;
    assign _1526 = { _1519,
                     _1525 };
    assign _1517 = _93[31:24];
    assign _1518 = { gnd,
                     _1517 };
    assign _1527 = _1518 + _1526;
    assign _1528 = _1527[8:8];
    assign _1531 = _1528 ? _1530 : _1529;
    assign _1554 = { _1531,
                     _1546,
                     _1553 };
    assign _8 = host_cov_wdata;
    assign _1555 = _1516 ? _1554 : _8;
    assign _1568 = _1516 | f_host_cov_we;
    assign _1566 = ~ f_sweeping;
    assign _1561 = ~ _1503;
    assign _1559 = ~ _1516;
    assign _1558 = _62 & _1557;
    assign _1560 = _1558 & _1559;
    assign _1562 = _1560 & _1561;
    assign f_host_cov_we = _1562 & _1566;
    assign _1570 = ~ f_host_cov_we;
    assign _1569 = ~ _1516;
    assign _1571 = _1569 & _1570;
    assign _12 = _1511;
    always @(posedge _442) begin
        if (_440)
            _1575 <= _1532;
        else
            _1575 <= _12;
    end
    assign _14 = host_cov_addr;
    assign _1572 = _1503 ? _1511 : _14;
    assign _1576 = _1516 ? _1575 : _1572;
    assign _17 = host_rec_wdata;
    assign _2322 = _260[7:0];
    assign _2320 = 4'b0000;
    assign _2319 = _2242[3:0];
    assign _2321 = _2319 == _2320;
    assign _2323 = _2321 ? _2247 : _2322;
    assign _2317 = _260[15:8];
    assign _2315 = 4'b0001;
    assign _2314 = _2242[3:0];
    assign _2316 = _2314 == _2315;
    assign _2318 = _2316 ? _2247 : _2317;
    assign _2312 = _260[23:16];
    assign _2310 = 4'b0010;
    assign _2309 = _2242[3:0];
    assign _2311 = _2309 == _2310;
    assign _2313 = _2311 ? _2247 : _2312;
    assign _2307 = _260[31:24];
    assign _2305 = 4'b0011;
    assign _2304 = _2242[3:0];
    assign _2306 = _2304 == _2305;
    assign _2308 = _2306 ? _2247 : _2307;
    assign _2302 = _260[39:32];
    assign _2300 = 4'b0100;
    assign _2299 = _2242[3:0];
    assign _2301 = _2299 == _2300;
    assign _2303 = _2301 ? _2247 : _2302;
    assign _2297 = _260[47:40];
    assign _2295 = 4'b0101;
    assign _2294 = _2242[3:0];
    assign _2296 = _2294 == _2295;
    assign _2298 = _2296 ? _2247 : _2297;
    assign _2292 = _260[55:48];
    assign _2290 = 4'b0110;
    assign _2289 = _2242[3:0];
    assign _2291 = _2289 == _2290;
    assign _2293 = _2291 ? _2247 : _2292;
    assign _2287 = _260[63:56];
    assign _2285 = 4'b0111;
    assign _2284 = _2242[3:0];
    assign _2286 = _2284 == _2285;
    assign _2288 = _2286 ? _2247 : _2287;
    assign _2282 = _260[71:64];
    assign _2280 = 4'b1000;
    assign _2279 = _2242[3:0];
    assign _2281 = _2279 == _2280;
    assign _2283 = _2281 ? _2247 : _2282;
    assign _2277 = _260[79:72];
    assign _2275 = 4'b1001;
    assign _2274 = _2242[3:0];
    assign _2276 = _2274 == _2275;
    assign _2278 = _2276 ? _2247 : _2277;
    assign _2272 = _260[87:80];
    assign _2270 = 4'b1010;
    assign _2269 = _2242[3:0];
    assign _2271 = _2269 == _2270;
    assign _2273 = _2271 ? _2247 : _2272;
    assign _2267 = _260[95:88];
    assign _2265 = 4'b1011;
    assign _2264 = _2242[3:0];
    assign _2266 = _2264 == _2265;
    assign _2268 = _2266 ? _2247 : _2267;
    assign _2262 = _260[103:96];
    assign _2260 = 4'b1100;
    assign _2259 = _2242[3:0];
    assign _2261 = _2259 == _2260;
    assign _2263 = _2261 ? _2247 : _2262;
    assign _2257 = _260[111:104];
    assign _2255 = 4'b1101;
    assign _2254 = _2242[3:0];
    assign _2256 = _2254 == _2255;
    assign _2258 = _2256 ? _2247 : _2257;
    assign _2252 = _260[119:112];
    assign _2250 = 4'b1110;
    assign _2249 = _2242[3:0];
    assign _2251 = _2249 == _2250;
    assign _2253 = _2251 ? _2247 : _2252;
    assign _19 = host_pkt_wdata;
    assign _1594 = _1590 ? _19 : _1593;
    assign _20 = _1594;
    always @(posedge _442) begin
        if (_440)
            _1593 <= _1532;
        else
            _1593 <= _20;
    end
    assign f_pkt_pd1 = g_byte;
    assign _1932 = f_pkt_acc1 ? f_pkt_pd1 : f_pkt_wd1;
    assign _22 = _1932;
    always @(posedge _442) begin
        if (_440)
            f_pkt_wd1 <= _1532;
        else
            f_pkt_wd1 <= _22;
    end
    assign f_pkt_pd0 = g_byte_0;
    assign _2232 = f_pkt_acc0 ? f_pkt_pd0 : f_pkt_wd0;
    assign _24 = _2232;
    always @(posedge _442) begin
        if (_440)
            f_pkt_wd0 <= _1532;
        else
            f_pkt_wd0 <= _24;
    end
    always @* begin
        case (_1909)
        0:
            _2247 <= f_pkt_wd0;
        1:
            _2247 <= f_pkt_wd1;
        2:
            _2247 <= _1593;
        default:
            _2247 <= _1593;
        endcase
    end
    assign _2246 = _260[127:120];
    assign _2244 = 4'b1111;
    assign _2243 = _2242[3:0];
    assign _2245 = _2243 == _2244;
    assign _2248 = _2245 ? _2247 : _2246;
    assign _2324 = { _2248,
                     _2253,
                     _2258,
                     _2263,
                     _2268,
                     _2273,
                     _2278,
                     _2283,
                     _2288,
                     _2293,
                     _2298,
                     _2303,
                     _2308,
                     _2313,
                     _2318,
                     _2323 };
    assign _2325 = f_store_we ? _17 : _2324;
    assign _2326 = f_store_we | f_rmw_go;
    assign _2380 = f_pkt_g0 | f_pkt_g1;
    assign _2391 = _2380 | f_pkt_gh;
    assign _2327 = f_fetch_rd | f_sweeping;
    assign _2392 = _2327 | _2391;
    assign _2407 = _2392 | _2406;
    assign _2426 = _1895[1:0];
    assign _2425 = _541[1:0];
    assign _2427 = _1890 ? _2426 : _2425;
    assign _2428 = { _1507,
                     _2427 };
    assign _2423 = f_sw_cnt[11:4];
    assign _29 = host_rec_waddr;
    assign _2416 = _1895[1:0];
    assign _2417 = { _1888,
                     _2416 };
    assign _2415 = _2414[11:4];
    assign _2418 = _2406 ? _2417 : _2415;
    assign _2419 = f_store_we ? _29 : _2418;
    assign _2424 = f_sweeping ? _2423 : _2419;
    assign _2429 = f_fetch_rd ? _2428 : _2424;
    assign _2433 = { _1917,
                     _2217 };
    assign _2460 = _2436 ? _2459 : _2439;
    assign _35 = _2460;
    always @(posedge _442) begin
        if (_440)
            _2439 <= _1532;
        else
            _2439 <= _35;
    end
    assign _2515 = 3'b001;
    assign _2516 = _2514 ? _2515 : _2487;
    assign _2485 = 3'b100;
    assign _2484 = 3'b010;
    assign _2486 = f_lane0_out ? _2485 : _2484;
    assign _2487 = _2480 ? _2486 : _2483;
    assign _2517 = _2116 ? _2516 : _2487;
    assign _2519 = _2465 ? _1378 : _2517;
    assign _2521 = _2463 ? _1378 : _2519;
    assign _38 = _2521;
    always @(posedge _442) begin
        if (_440)
            _2483 <= _1378;
        else
            _2483 <= _38;
    end
    assign _2584 = { _897,
                     _900,
                     _903,
                     _906,
                     gnd,
                     _2483 };
    assign _2577 = _2575 ? _2515 : _2548;
    assign _2547 = f_lane1_out ? _2485 : _2484;
    assign _2548 = _2541 ? _2547 : _2544;
    assign _2578 = _1781 ? _2577 : _2548;
    assign _2580 = _2526 ? _1378 : _2578;
    assign _2582 = _2524 ? _1378 : _2580;
    assign _39 = _2582;
    always @(posedge _442) begin
        if (_440)
            _2544 <= _1378;
        else
            _2544 <= _39;
    end
    assign _2583 = { _911,
                     _914,
                     _921,
                     _928,
                     gnd,
                     _2544 };
    assign _2585 = { _2583,
                     _2584 };
    assign _2613 = 8'b00000001;
    assign _2614 = _2608 + _2613;
    assign _2610 = _2608 == _1530;
    assign _2611 = ~ _2610;
    assign _2602 = ~ g_rx_push_0;
    assign _2599 = _2193 == _1378;
    assign _2600 = ~ _2599;
    assign _2596 = _1937 | _897;
    assign _2593 = ~ _2160;
    assign _2594 = _2463 & _2593;
    assign _2595 = _2594 & _421;
    assign _2597 = _2595 & _2596;
    assign _2601 = _2597 & _2600;
    assign _2603 = _2601 & _2602;
    assign _2592 = _2588 & _2591;
    assign _2604 = _2592 | _2603;
    assign _2605 = _2604 | _76;
    assign _2612 = _2605 & _2611;
    assign _2615 = _2612 ? _2614 : _2608;
    assign _2617 = _46 ? _1532 : _2615;
    assign _41 = _2617;
    always @(posedge _442) begin
        if (_440)
            _2608 <= _1532;
        else
            _2608 <= _41;
    end
    assign _2653 = _2647 + _2613;
    assign _2649 = _2647 == _1530;
    assign _2650 = ~ _2649;
    assign _2641 = ~ g_rx_push;
    assign _2638 = _1858 == _1378;
    assign _2639 = ~ _2638;
    assign _2635 = _1599 | _911;
    assign _2632 = ~ _1825;
    assign _2633 = _2524 & _2632;
    assign _2634 = _2633 & _364;
    assign _2636 = _2634 & _2635;
    assign _2640 = _2636 & _2639;
    assign _2642 = _2640 & _2641;
    assign _2591 = _368 ? _2590 : _874;
    assign _2630 = _2627 & _2591;
    assign _2631 = _2629 | _2630;
    assign _2643 = _2631 | _2642;
    assign _2644 = _2643 | _75;
    assign _2651 = _2644 & _2650;
    assign _2654 = _2651 ? _2653 : _2647;
    assign _2656 = _46 ? _1532 : _2654;
    assign _42 = _2656;
    always @(posedge _442) begin
        if (_440)
            _2647 <= _1532;
        else
            _2647 <= _42;
    end
    assign _2723 = _2717 + _2613;
    assign _2719 = _2717 == _1530;
    assign _2720 = ~ _2719;
    assign _2713 = _2710 & _874;
    assign _2714 = _2712 | _2713;
    assign _2721 = _2714 & _2720;
    assign _2724 = _2721 ? _2723 : _2717;
    assign _2726 = _46 ? _1532 : _2724;
    assign _43 = _2726;
    always @(posedge _442) begin
        if (_440)
            _2717 <= _1532;
        else
            _2717 <= _43;
    end
    assign _2738 = _2732 + _2613;
    assign _2734 = _2732 == _1530;
    assign _2735 = ~ _2734;
    assign _2736 = _2729 & _2735;
    assign _2739 = _2736 ? _2738 : _2732;
    assign _2741 = _46 ? _1532 : _2739;
    assign _44 = _2741;
    always @(posedge _442) begin
        if (_440)
            _2732 <= _1532;
        else
            _2732 <= _44;
    end
    assign _2754 = _2748 + _2613;
    assign _2750 = _2748 == _1530;
    assign _2751 = ~ _2750;
    assign _2752 = _2745 & _2751;
    assign _2755 = _2752 ? _2754 : _2748;
    assign _46 = host_drop_clear;
    assign _2757 = _46 ? _1532 : _2755;
    assign _47 = _2757;
    always @(posedge _442) begin
        if (_440)
            _2748 <= _1532;
        else
            _2748 <= _47;
    end
    assign _2758 = { _2748,
                     _2732,
                     _2717,
                     _2647,
                     _2608 };
    assign _2812 = 1'b1;
    assign _2774 = f_act_en & _2773;
    assign _2808 = _2774 & _2807;
    assign _2813 = _2808 ? _2812 : _2811;
    assign _2815 = _64 ? _1370 : _2813;
    assign _49 = _2815;
    always @(posedge _442) begin
        if (_440)
            _2811 <= _1370;
        else
            _2811 <= _49;
    end
    assign _2819 = { _2363,
                     _2337 };
    assign _2880 = _2876 ? _2868 : _2879;
    assign _2882 = _64 ? _1378 : _2880;
    assign _54 = _2882;
    always @(posedge _442) begin
        if (_440)
            _2879 <= _1378;
        else
            _2879 <= _54;
    end
    assign _2875 = ~ _2874;
    assign _2865 = _2822 ? _2515 : _2484;
    assign _2861 = 3'b011;
    assign _2862 = _2835 ? _2861 : _2485;
    assign _2866 = _2830 ? _2865 : _2862;
    assign _2857 = 3'b101;
    assign _2856 = 3'b110;
    assign _2858 = _2849 ? _2857 : _2856;
    assign _2855 = 3'b111;
    assign _2859 = _2851 ? _2858 : _2855;
    assign _2867 = _2845 ? _2866 : _2859;
    assign _2850 = _238 & _368;
    assign _2846 = _428 | _62;
    assign _2847 = _2846 | _60;
    assign _2848 = _2847 | _272;
    assign _2849 = f_sweeping & _2848;
    assign _2851 = _2849 | _2850;
    assign _2852 = _2851 | _1586;
    assign _2841 = f_image_valid & _2840;
    assign _2842 = ~ _2841;
    assign _2843 = _461 & _2842;
    assign _2833 = _57[1:1];
    assign _2834 = _2833 & _2363;
    assign _57 = host_lane_we;
    assign _2831 = _57[0:0];
    assign _2832 = _2831 & _2337;
    assign _2835 = _2832 | _2834;
    assign _2844 = _2835 | _2843;
    assign _58 = _1503;
    always @(posedge _442) begin
        if (_440)
            _1516 <= _1370;
        else
            _1516 <= _58;
    end
    assign _2827 = _1503 | _1516;
    assign _2826 = _62 & _1557;
    assign _2828 = _2826 & _2827;
    assign _2824 = ~ _1557;
    assign _60 = host_cov_re;
    assign _62 = host_cov_we;
    assign _2823 = _62 | _60;
    assign _2825 = _2823 & _2824;
    assign _2829 = _2825 | _2828;
    assign _2821 = ~ _1557;
    assign _2820 = _428 | _425;
    assign _2822 = _2820 & _2821;
    assign _2830 = _2822 | _2829;
    assign _2845 = _2830 | _2844;
    assign _2853 = _2845 | _2852;
    assign _2868 = _2853 ? _2867 : _1378;
    assign _2870 = _2868 == _1378;
    assign _2871 = ~ _2870;
    assign _2876 = _2871 & _2875;
    assign _2884 = _2876 ? _2812 : _2874;
    assign _64 = host_err_clear;
    assign _2886 = _64 ? _1370 : _2884;
    assign _65 = _2886;
    always @(posedge _442) begin
        if (_440)
            _2874 <= _1370;
        else
            _2874 <= _65;
    end
    assign _67 = _1508;
    always @(posedge _442) begin
        if (_440)
            _1511 <= _1532;
        else
            _1511 <= _67;
    end
    assign _1508 = { _1507,
                     f_winner };
    assign _2743 = _1508 == _1511;
    assign _2744 = ~ _2743;
    assign _2887 = ~ _1503;
    assign _2888 = _1500 & _2887;
    assign _68 = _2888;
    always @(posedge _442) begin
        if (_440)
            _1503 <= _1370;
        else
            _1503 <= _68;
    end
    assign _70 = host_cover_en;
    assign _1500 = _1499 & _70;
    assign _2742 = _1500 & _1503;
    assign _2745 = _2742 & _2744;
    assign _2895 = _2745 ? _2812 : _2893;
    assign _2897 = _2890 ? _1370 : _2895;
    assign _71 = _2897;
    always @(posedge _442) begin
        if (_440)
            _2893 <= _1370;
        else
            _2893 <= _71;
    end
    assign _2729 = _305 & _2728;
    assign _2902 = _2729 ? _2812 : _2900;
    assign _2904 = _2890 ? _1370 : _2902;
    assign _73 = _2904;
    always @(posedge _442) begin
        if (_440)
            _2900 <= _1370;
        else
            _2900 <= _73;
    end
    assign _2905 = ~ f_pkt_acc1;
    assign f_pkt_drop1 = f_pkt_push1 & _2905;
    assign _75 = f_pkt_drop1;
    assign _2907 = ~ f_pkt_acc0;
    assign f_pkt_drop0 = f_pkt_push0 & _2907;
    assign _76 = f_pkt_drop0;
    assign _2914 = _76 | _75;
    assign _2912 = _369 & _2590;
    assign _2711 = ~ _2710;
    assign _2704 = f_eng_wait & f_eng_push;
    assign _2712 = _2704 & _2711;
    assign _2628 = ~ _2627;
    assign _2624 = _2620 & _2623;
    assign _2629 = _2624 & _2628;
    assign _2909 = _2629 | _2712;
    assign _77 = _2909;
    assign _2910 = f_rx_push & _874;
    assign _2911 = _2910 | _77;
    assign _2913 = _2911 | _2912;
    assign _2915 = _2913 | _2914;
    assign _2920 = _2915 ? _2812 : _2918;
    assign _2922 = _2890 ? _1370 : _2920;
    assign _78 = _2922;
    always @(posedge _442) begin
        if (_440)
            _2918 <= _1370;
        else
            _2918 <= _78;
    end
    assign _2927 = _2765[61:61];
    assign _2926 = _604[61:61];
    assign _2928 = _1890 ? _2927 : _2926;
    assign _2929 = f_entry_now & _2928;
    assign _2934 = _2929 ? _2812 : _2932;
    assign _82 = host_irq_ack;
    assign _2936 = _82 ? _1370 : _2934;
    assign _2938 = _2890 ? _1370 : _2936;
    assign _83 = _2938;
    always @(posedge _442) begin
        if (_440)
            _2932 <= _1370;
        else
            _2932 <= _83;
    end
    assign _2967 = f_policy == _2966;
    assign _2969 = _2967 ? _2812 : _2925;
    assign _2965 = f_policy == _3768;
    assign _2971 = _2965 ? _2812 : _2969;
    assign _2972 = f_viol_now ? _2971 : _2925;
    assign _2973 = _1499 ? _2925 : _2972;
    assign _2940 = _469 == _1524;
    assign _2974 = _2940 ? _2973 : _2925;
    assign _2976 = _2890 ? _1370 : _2974;
    assign _84 = _2976;
    always @(posedge _442) begin
        if (_440)
            _2925 <= _1370;
        else
            _2925 <= _84;
    end
    assign _2991 = ~ _2990;
    assign _86 = host_tx_wm;
    assign _2984 = { gnd,
                     _86 };
    assign _2985 = _2984 < _370;
    assign _2986 = ~ _2985;
    assign _88 = host_tx_wm_en;
    assign _2987 = _88 & _2986;
    assign _2979 = 5'b00001;
    assign _2977 = 5'b00000;
    assign _90 = host_rx_wm;
    assign _2978 = _90 == _2977;
    assign _2980 = _2978 ? _2979 : _90;
    assign _2981 = { gnd,
                     _2980 };
    assign _2982 = f_rx_rc < _2981;
    assign _2983 = ~ _2982;
    assign _2988 = _2983 | _2987;
    assign _2992 = _2988 | _2991;
    assign _2993 = _2992 | _2925;
    assign _2994 = _2993 | _2932;
    assign _93 = ram_cov_rdata;
    assign _2997 = 32'b00000000000000000000000000000000;
    assign _2995 = ~ f_sweeping;
    assign _2996 = _1557 & _2995;
    assign _2998 = _2996 ? _93 : _2997;
    assign _3545 = _3003 == _2855;
    assign _3546 = _3000 & _3545;
    assign _3543 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _442) begin
        if (_440)
            _3547 <= _3543;
        else
            if (_3546)
                _3547 <= _114;
    end
    assign _3539 = _3003 == _2856;
    assign _3540 = _3000 & _3539;
    always @(posedge _442) begin
        if (_440)
            _3541 <= _3543;
        else
            if (_3540)
                _3541 <= _114;
    end
    assign _3533 = _3003 == _2857;
    assign _3534 = _3000 & _3533;
    always @(posedge _442) begin
        if (_440)
            _3535 <= _3543;
        else
            if (_3534)
                _3535 <= _114;
    end
    assign _3527 = _3003 == _2485;
    assign _3528 = _3000 & _3527;
    always @(posedge _442) begin
        if (_440)
            _3529 <= _3543;
        else
            if (_3528)
                _3529 <= _114;
    end
    assign _3521 = _3003 == _2861;
    assign _3522 = _3000 & _3521;
    always @(posedge _442) begin
        if (_440)
            _3523 <= _3543;
        else
            if (_3522)
                _3523 <= _114;
    end
    assign _3515 = _3003 == _2484;
    assign _3516 = _3000 & _3515;
    always @(posedge _442) begin
        if (_440)
            _3517 <= _3543;
        else
            if (_3516)
                _3517 <= _114;
    end
    assign _3509 = _3003 == _2515;
    assign _3510 = _3000 & _3509;
    always @(posedge _442) begin
        if (_440)
            _3511 <= _3543;
        else
            if (_3510)
                _3511 <= _114;
    end
    assign _3005 = _3003 + _2515;
    assign _3006 = _3000 ? _3005 : _3003;
    assign _96 = _3006;
    always @(posedge _442) begin
        if (_440)
            _3003 <= _1378;
        else
            _3003 <= _96;
    end
    assign _3503 = _3003 == _1378;
    assign _3504 = _3000 & _3503;
    assign _3473 = _3364 - _3469;
    assign _3014 = 29'b11111111111111111111111111111;
    assign _3013 = 29'b00000000000000000000000000000;
    assign _3016 = 29'b00000000000000000000000000001;
    assign _3017 = ts_hi_m1 + _3016;
    assign _3010 = ts_reg[2:0];
    assign _3012 = _3010 == _2855;
    assign _3018 = _3012 ? _3017 : ts_hi_m1;
    assign _97 = _3018;
    always @(posedge _442) begin
        if (_440)
            ts_hi_m1 <= _3014;
        else
            ts_hi_m1 <= _97;
    end
    assign _3471 = ts_reg[31:3];
    assign _3036 = _3023 + _2515;
    assign _3032 = _3023 == _2855;
    assign _3033 = ~ _3032;
    assign _3030 = _982[0:0];
    assign _3034 = _3030 & _3033;
    assign _3037 = _3034 ? _3036 : _3023;
    assign _3027 = _982[0:0];
    assign _3028 = ~ _3027;
    assign _3025 = f_changed[0:0];
    assign _3024 = f_chg_now[0:0];
    assign _3026 = _3024 & _3025;
    assign _3029 = _3026 & _3028;
    assign _3039 = _3029 ? _2515 : _3037;
    assign _3020 = _469 == _1523;
    assign _3040 = _3020 ? _3039 : _3023;
    assign _98 = _3040;
    always @(posedge _442) begin
        if (_440)
            _3023 <= _1378;
        else
            _3023 <= _98;
    end
    assign _3462 = _982[0:0];
    assign _3464 = _3462 ? _3023 : _1378;
    assign _3057 = _3044 + _2515;
    assign _3053 = _3044 == _2855;
    assign _3054 = ~ _3053;
    assign _3051 = _982[1:1];
    assign _3055 = _3051 & _3054;
    assign _3058 = _3055 ? _3057 : _3044;
    assign _3048 = _982[1:1];
    assign _3049 = ~ _3048;
    assign _3046 = f_changed[1:1];
    assign _3045 = f_chg_now[1:1];
    assign _3047 = _3045 & _3046;
    assign _3050 = _3047 & _3049;
    assign _3060 = _3050 ? _2515 : _3058;
    assign _3041 = _469 == _1523;
    assign _3061 = _3041 ? _3060 : _3044;
    assign _99 = _3061;
    always @(posedge _442) begin
        if (_440)
            _3044 <= _1378;
        else
            _3044 <= _99;
    end
    assign _3459 = _982[1:1];
    assign _3461 = _3459 ? _3044 : _1378;
    assign _3465 = _3421 ? _3464 : _3461;
    assign _3078 = _3065 + _2515;
    assign _3074 = _3065 == _2855;
    assign _3075 = ~ _3074;
    assign _3072 = _982[2:2];
    assign _3076 = _3072 & _3075;
    assign _3079 = _3076 ? _3078 : _3065;
    assign _3069 = _982[2:2];
    assign _3070 = ~ _3069;
    assign _3067 = f_changed[2:2];
    assign _3066 = f_chg_now[2:2];
    assign _3068 = _3066 & _3067;
    assign _3071 = _3068 & _3070;
    assign _3081 = _3071 ? _2515 : _3079;
    assign _3062 = _469 == _1523;
    assign _3082 = _3062 ? _3081 : _3065;
    assign _100 = _3082;
    always @(posedge _442) begin
        if (_440)
            _3065 <= _1378;
        else
            _3065 <= _100;
    end
    assign _3455 = _982[2:2];
    assign _3457 = _3455 ? _3065 : _1378;
    assign _3099 = _3086 + _2515;
    assign _3095 = _3086 == _2855;
    assign _3096 = ~ _3095;
    assign _3093 = _982[3:3];
    assign _3097 = _3093 & _3096;
    assign _3100 = _3097 ? _3099 : _3086;
    assign _3090 = _982[3:3];
    assign _3091 = ~ _3090;
    assign _3088 = f_changed[3:3];
    assign _3087 = f_chg_now[3:3];
    assign _3089 = _3087 & _3088;
    assign _3092 = _3089 & _3091;
    assign _3102 = _3092 ? _2515 : _3100;
    assign _3083 = _469 == _1523;
    assign _3103 = _3083 ? _3102 : _3086;
    assign _101 = _3103;
    always @(posedge _442) begin
        if (_440)
            _3086 <= _1378;
        else
            _3086 <= _101;
    end
    assign _3452 = _982[3:3];
    assign _3454 = _3452 ? _3086 : _1378;
    assign _3458 = _3424 ? _3457 : _3454;
    assign _3466 = _3423 ? _3465 : _3458;
    assign _3120 = _3107 + _2515;
    assign _3116 = _3107 == _2855;
    assign _3117 = ~ _3116;
    assign _3114 = _982[4:4];
    assign _3118 = _3114 & _3117;
    assign _3121 = _3118 ? _3120 : _3107;
    assign _3111 = _982[4:4];
    assign _3112 = ~ _3111;
    assign _3109 = f_changed[4:4];
    assign _3108 = f_chg_now[4:4];
    assign _3110 = _3108 & _3109;
    assign _3113 = _3110 & _3112;
    assign _3123 = _3113 ? _2515 : _3121;
    assign _3104 = _469 == _1523;
    assign _3124 = _3104 ? _3123 : _3107;
    assign _102 = _3124;
    always @(posedge _442) begin
        if (_440)
            _3107 <= _1378;
        else
            _3107 <= _102;
    end
    assign _3447 = _982[4:4];
    assign _3449 = _3447 ? _3107 : _1378;
    assign _3141 = _3128 + _2515;
    assign _3137 = _3128 == _2855;
    assign _3138 = ~ _3137;
    assign _3135 = _982[5:5];
    assign _3139 = _3135 & _3138;
    assign _3142 = _3139 ? _3141 : _3128;
    assign _3132 = _982[5:5];
    assign _3133 = ~ _3132;
    assign _3130 = f_changed[5:5];
    assign _3129 = f_chg_now[5:5];
    assign _3131 = _3129 & _3130;
    assign _3134 = _3131 & _3133;
    assign _3144 = _3134 ? _2515 : _3142;
    assign _3125 = _469 == _1523;
    assign _3145 = _3125 ? _3144 : _3128;
    assign _103 = _3145;
    always @(posedge _442) begin
        if (_440)
            _3128 <= _1378;
        else
            _3128 <= _103;
    end
    assign _3444 = _982[5:5];
    assign _3446 = _3444 ? _3128 : _1378;
    assign _3450 = _3428 ? _3449 : _3446;
    assign _3162 = _3149 + _2515;
    assign _3158 = _3149 == _2855;
    assign _3159 = ~ _3158;
    assign _3156 = _982[6:6];
    assign _3160 = _3156 & _3159;
    assign _3163 = _3160 ? _3162 : _3149;
    assign _3153 = _982[6:6];
    assign _3154 = ~ _3153;
    assign _3151 = f_changed[6:6];
    assign _3150 = f_chg_now[6:6];
    assign _3152 = _3150 & _3151;
    assign _3155 = _3152 & _3154;
    assign _3165 = _3155 ? _2515 : _3163;
    assign _3146 = _469 == _1523;
    assign _3166 = _3146 ? _3165 : _3149;
    assign _104 = _3166;
    always @(posedge _442) begin
        if (_440)
            _3149 <= _1378;
        else
            _3149 <= _104;
    end
    assign _3440 = _982[6:6];
    assign _3442 = _3440 ? _3149 : _1378;
    assign _3183 = _3170 + _2515;
    assign _3179 = _3170 == _2855;
    assign _3180 = ~ _3179;
    assign _3177 = _982[7:7];
    assign _3181 = _3177 & _3180;
    assign _3184 = _3181 ? _3183 : _3170;
    assign _3174 = _982[7:7];
    assign _3175 = ~ _3174;
    assign _3172 = f_changed[7:7];
    assign _3171 = f_chg_now[7:7];
    assign _3173 = _3171 & _3172;
    assign _3176 = _3173 & _3175;
    assign _3186 = _3176 ? _2515 : _3184;
    assign _3167 = _469 == _1523;
    assign _3187 = _3167 ? _3186 : _3170;
    assign _105 = _3187;
    always @(posedge _442) begin
        if (_440)
            _3170 <= _1378;
        else
            _3170 <= _105;
    end
    assign _3437 = _982[7:7];
    assign _3439 = _3437 ? _3170 : _1378;
    assign _3443 = _3431 ? _3442 : _3439;
    assign _3451 = _3430 ? _3450 : _3443;
    assign _3467 = _3427 ? _3466 : _3451;
    assign _3432 = _1011[7:7];
    assign _3431 = _1011[6:6];
    assign _3433 = _3431 | _3432;
    assign _3429 = _1011[5:5];
    assign _3428 = _1011[4:4];
    assign _3430 = _3428 | _3429;
    assign _3434 = _3430 | _3433;
    assign _3425 = _1011[3:3];
    assign _3424 = _1011[2:2];
    assign _3426 = _3424 | _3425;
    assign _3422 = _1011[1:1];
    assign _3421 = _1011[0:0];
    assign _3423 = _3421 | _3422;
    assign _3427 = _3423 | _3426;
    assign _3435 = _3427 | _3434;
    assign _3468 = _3435 ? _3467 : _1378;
    assign _3205 = _3192 + _2515;
    assign _3201 = _3192 == _2855;
    assign _3202 = ~ _3201;
    assign _3199 = f_changed[0:0];
    assign _3203 = _3199 & _3202;
    assign _3206 = _3203 ? _3205 : _3192;
    assign _3196 = f_changed[0:0];
    assign _3197 = ~ _3196;
    assign _3195 = f_chg_now[0:0];
    assign _3198 = _3195 & _3197;
    assign _3208 = _3198 ? _2515 : _3206;
    assign _3189 = _469 == _1524;
    assign _3194 = _3189 ? _1378 : _3192;
    assign _3188 = _469 == _1523;
    assign _3209 = _3188 ? _3208 : _3194;
    assign _106 = _3209;
    always @(posedge _442) begin
        if (_440)
            _3192 <= _1378;
        else
            _3192 <= _106;
    end
    assign _3410 = f_watch[0:0];
    assign _3409 = f_changed[0:0];
    assign _3411 = _3409 & _3410;
    assign _3413 = _3411 ? _3192 : _1378;
    assign _3227 = _3214 + _2515;
    assign _3223 = _3214 == _2855;
    assign _3224 = ~ _3223;
    assign _3221 = f_changed[1:1];
    assign _3225 = _3221 & _3224;
    assign _3228 = _3225 ? _3227 : _3214;
    assign _3218 = f_changed[1:1];
    assign _3219 = ~ _3218;
    assign _3217 = f_chg_now[1:1];
    assign _3220 = _3217 & _3219;
    assign _3230 = _3220 ? _2515 : _3228;
    assign _3211 = _469 == _1524;
    assign _3216 = _3211 ? _1378 : _3214;
    assign _3210 = _469 == _1523;
    assign _3231 = _3210 ? _3230 : _3216;
    assign _107 = _3231;
    always @(posedge _442) begin
        if (_440)
            _3214 <= _1378;
        else
            _3214 <= _107;
    end
    assign _3405 = f_watch[1:1];
    assign _3404 = f_changed[1:1];
    assign _3406 = _3404 & _3405;
    assign _3408 = _3406 ? _3214 : _1378;
    assign _3414 = _3408 < _3413;
    assign _3415 = _3414 ? _3413 : _3408;
    assign _3249 = _3236 + _2515;
    assign _3245 = _3236 == _2855;
    assign _3246 = ~ _3245;
    assign _3243 = f_changed[2:2];
    assign _3247 = _3243 & _3246;
    assign _3250 = _3247 ? _3249 : _3236;
    assign _3240 = f_changed[2:2];
    assign _3241 = ~ _3240;
    assign _3239 = f_chg_now[2:2];
    assign _3242 = _3239 & _3241;
    assign _3252 = _3242 ? _2515 : _3250;
    assign _3233 = _469 == _1524;
    assign _3238 = _3233 ? _1378 : _3236;
    assign _3232 = _469 == _1523;
    assign _3253 = _3232 ? _3252 : _3238;
    assign _108 = _3253;
    always @(posedge _442) begin
        if (_440)
            _3236 <= _1378;
        else
            _3236 <= _108;
    end
    assign _3398 = f_watch[2:2];
    assign _3397 = f_changed[2:2];
    assign _3399 = _3397 & _3398;
    assign _3401 = _3399 ? _3236 : _1378;
    assign _3271 = _3258 + _2515;
    assign _3267 = _3258 == _2855;
    assign _3268 = ~ _3267;
    assign _3265 = f_changed[3:3];
    assign _3269 = _3265 & _3268;
    assign _3272 = _3269 ? _3271 : _3258;
    assign _3262 = f_changed[3:3];
    assign _3263 = ~ _3262;
    assign _3261 = f_chg_now[3:3];
    assign _3264 = _3261 & _3263;
    assign _3274 = _3264 ? _2515 : _3272;
    assign _3255 = _469 == _1524;
    assign _3260 = _3255 ? _1378 : _3258;
    assign _3254 = _469 == _1523;
    assign _3275 = _3254 ? _3274 : _3260;
    assign _109 = _3275;
    always @(posedge _442) begin
        if (_440)
            _3258 <= _1378;
        else
            _3258 <= _109;
    end
    assign _3393 = f_watch[3:3];
    assign _3392 = f_changed[3:3];
    assign _3394 = _3392 & _3393;
    assign _3396 = _3394 ? _3258 : _1378;
    assign _3402 = _3396 < _3401;
    assign _3403 = _3402 ? _3401 : _3396;
    assign _3416 = _3403 < _3415;
    assign _3417 = _3416 ? _3415 : _3403;
    assign _3293 = _3280 + _2515;
    assign _3289 = _3280 == _2855;
    assign _3290 = ~ _3289;
    assign _3287 = f_changed[4:4];
    assign _3291 = _3287 & _3290;
    assign _3294 = _3291 ? _3293 : _3280;
    assign _3284 = f_changed[4:4];
    assign _3285 = ~ _3284;
    assign _3283 = f_chg_now[4:4];
    assign _3286 = _3283 & _3285;
    assign _3296 = _3286 ? _2515 : _3294;
    assign _3277 = _469 == _1524;
    assign _3282 = _3277 ? _1378 : _3280;
    assign _3276 = _469 == _1523;
    assign _3297 = _3276 ? _3296 : _3282;
    assign _110 = _3297;
    always @(posedge _442) begin
        if (_440)
            _3280 <= _1378;
        else
            _3280 <= _110;
    end
    assign _3384 = f_watch[4:4];
    assign _3383 = f_changed[4:4];
    assign _3385 = _3383 & _3384;
    assign _3387 = _3385 ? _3280 : _1378;
    assign _3315 = _3302 + _2515;
    assign _3311 = _3302 == _2855;
    assign _3312 = ~ _3311;
    assign _3309 = f_changed[5:5];
    assign _3313 = _3309 & _3312;
    assign _3316 = _3313 ? _3315 : _3302;
    assign _3306 = f_changed[5:5];
    assign _3307 = ~ _3306;
    assign _3305 = f_chg_now[5:5];
    assign _3308 = _3305 & _3307;
    assign _3318 = _3308 ? _2515 : _3316;
    assign _3299 = _469 == _1524;
    assign _3304 = _3299 ? _1378 : _3302;
    assign _3298 = _469 == _1523;
    assign _3319 = _3298 ? _3318 : _3304;
    assign _111 = _3319;
    always @(posedge _442) begin
        if (_440)
            _3302 <= _1378;
        else
            _3302 <= _111;
    end
    assign _3379 = f_watch[5:5];
    assign _3378 = f_changed[5:5];
    assign _3380 = _3378 & _3379;
    assign _3382 = _3380 ? _3302 : _1378;
    assign _3388 = _3382 < _3387;
    assign _3389 = _3388 ? _3387 : _3382;
    assign _3337 = _3324 + _2515;
    assign _3333 = _3324 == _2855;
    assign _3334 = ~ _3333;
    assign _3331 = f_changed[6:6];
    assign _3335 = _3331 & _3334;
    assign _3338 = _3335 ? _3337 : _3324;
    assign _3328 = f_changed[6:6];
    assign _3329 = ~ _3328;
    assign _3327 = f_chg_now[6:6];
    assign _3330 = _3327 & _3329;
    assign _3340 = _3330 ? _2515 : _3338;
    assign _3321 = _469 == _1524;
    assign _3326 = _3321 ? _1378 : _3324;
    assign _3320 = _469 == _1523;
    assign _3341 = _3320 ? _3340 : _3326;
    assign _112 = _3341;
    always @(posedge _442) begin
        if (_440)
            _3324 <= _1378;
        else
            _3324 <= _112;
    end
    assign _3372 = f_watch[6:6];
    assign _3371 = f_changed[6:6];
    assign _3373 = _3371 & _3372;
    assign _3375 = _3373 ? _3324 : _1378;
    assign _3359 = _3346 + _2515;
    assign _3355 = _3346 == _2855;
    assign _3356 = ~ _3355;
    assign _3353 = f_changed[7:7];
    assign _3357 = _3353 & _3356;
    assign _3360 = _3357 ? _3359 : _3346;
    assign _3350 = f_changed[7:7];
    assign _3351 = ~ _3350;
    assign _3349 = f_chg_now[7:7];
    assign _3352 = _3349 & _3351;
    assign _3362 = _3352 ? _2515 : _3360;
    assign _3343 = _469 == _1524;
    assign _3348 = _3343 ? _1378 : _3346;
    assign _3342 = _469 == _1523;
    assign _3363 = _3342 ? _3362 : _3348;
    assign _113 = _3363;
    always @(posedge _442) begin
        if (_440)
            _3346 <= _1378;
        else
            _3346 <= _113;
    end
    assign _3367 = f_watch[7:7];
    assign _3366 = f_changed[7:7];
    assign _3368 = _3366 & _3367;
    assign _3370 = _3368 ? _3346 : _1378;
    assign _3376 = _3370 < _3375;
    assign _3377 = _3376 ? _3375 : _3370;
    assign _3390 = _3377 < _3389;
    assign _3391 = _3390 ? _3389 : _3377;
    assign _3418 = _3391 < _3417;
    assign _3419 = _3418 ? _3417 : _3391;
    assign _3420 = f_unexp_now ? _3419 : _1378;
    assign _3469 = f_amb_now ? _3468 : _3420;
    assign _3364 = ts_reg[2:0];
    assign _3470 = _3364 < _3469;
    assign _3472 = _3470 ? ts_hi_m1 : _3471;
    assign _3474 = { _3472,
                     _3473 };
    assign _3478 = { _3474,
                     _1507,
                     _3477,
                     _492 };
    always @(posedge _442) begin
        if (_440)
            _3481 <= _3543;
        else
            _3481 <= _3478;
    end
    assign _114 = _3481;
    always @(posedge _442) begin
        if (_440)
            _3505 <= _3543;
        else
            if (_3504)
                _3505 <= _114;
    end
    assign _3498 = _3496 + _2515;
    assign _3488 = _115 + _2315;
    assign _3486 = _115 - _2315;
    assign _3489 = _3000 ? _3488 : _3486;
    assign _2728 = _115 == _2280;
    assign _2999 = ~ _2728;
    assign _3000 = _305 & _2999;
    assign _3484 = _3000 ^ _3483;
    assign _3490 = _3484 ? _3489 : _115;
    always @(posedge _442) begin
        if (_440)
            _3493 <= _2320;
        else
            _3493 <= _3490;
    end
    assign _115 = _3493;
    assign _2990 = _115 == _2320;
    assign _3482 = ~ _2990;
    assign _117 = host_vlog_pop;
    assign _3483 = _117 & _3482;
    assign _3499 = _3483 ? _3498 : _3496;
    assign _118 = _3499;
    always @(posedge _442) begin
        if (_440)
            _3496 <= _1378;
        else
            _3496 <= _118;
    end
    always @* begin
        case (_3496)
        0:
            _3548 <= _3505;
        1:
            _3548 <= _3511;
        2:
            _3548 <= _3517;
        3:
            _3548 <= _3523;
        4:
            _3548 <= _3529;
        5:
            _3548 <= _3535;
        6:
            _3548 <= _3541;
        default:
            _3548 <= _3547;
        endcase
    end
    assign _3760 = 5'b11111;
    assign _3761 = _121 == _3760;
    assign _3762 = _3554 & _3761;
    always @(posedge _442) begin
        if (_440)
            _3763 <= _1532;
        else
            if (_3762)
                _3763 <= _308;
    end
    assign _3754 = 5'b11110;
    assign _3755 = _121 == _3754;
    assign _3756 = _3554 & _3755;
    always @(posedge _442) begin
        if (_440)
            _3757 <= _1532;
        else
            if (_3756)
                _3757 <= _308;
    end
    assign _3748 = 5'b11101;
    assign _3749 = _121 == _3748;
    assign _3750 = _3554 & _3749;
    always @(posedge _442) begin
        if (_440)
            _3751 <= _1532;
        else
            if (_3750)
                _3751 <= _308;
    end
    assign _3742 = 5'b11100;
    assign _3743 = _121 == _3742;
    assign _3744 = _3554 & _3743;
    always @(posedge _442) begin
        if (_440)
            _3745 <= _1532;
        else
            if (_3744)
                _3745 <= _308;
    end
    assign _3736 = 5'b11011;
    assign _3737 = _121 == _3736;
    assign _3738 = _3554 & _3737;
    always @(posedge _442) begin
        if (_440)
            _3739 <= _1532;
        else
            if (_3738)
                _3739 <= _308;
    end
    assign _3730 = 5'b11010;
    assign _3731 = _121 == _3730;
    assign _3732 = _3554 & _3731;
    always @(posedge _442) begin
        if (_440)
            _3733 <= _1532;
        else
            if (_3732)
                _3733 <= _308;
    end
    assign _3724 = 5'b11001;
    assign _3725 = _121 == _3724;
    assign _3726 = _3554 & _3725;
    always @(posedge _442) begin
        if (_440)
            _3727 <= _1532;
        else
            if (_3726)
                _3727 <= _308;
    end
    assign _3718 = 5'b11000;
    assign _3719 = _121 == _3718;
    assign _3720 = _3554 & _3719;
    always @(posedge _442) begin
        if (_440)
            _3721 <= _1532;
        else
            if (_3720)
                _3721 <= _308;
    end
    assign _3712 = 5'b10111;
    assign _3713 = _121 == _3712;
    assign _3714 = _3554 & _3713;
    always @(posedge _442) begin
        if (_440)
            _3715 <= _1532;
        else
            if (_3714)
                _3715 <= _308;
    end
    assign _3706 = 5'b10110;
    assign _3707 = _121 == _3706;
    assign _3708 = _3554 & _3707;
    always @(posedge _442) begin
        if (_440)
            _3709 <= _1532;
        else
            if (_3708)
                _3709 <= _308;
    end
    assign _3700 = 5'b10101;
    assign _3701 = _121 == _3700;
    assign _3702 = _3554 & _3701;
    always @(posedge _442) begin
        if (_440)
            _3703 <= _1532;
        else
            if (_3702)
                _3703 <= _308;
    end
    assign _3694 = 5'b10100;
    assign _3695 = _121 == _3694;
    assign _3696 = _3554 & _3695;
    always @(posedge _442) begin
        if (_440)
            _3697 <= _1532;
        else
            if (_3696)
                _3697 <= _308;
    end
    assign _3688 = 5'b10011;
    assign _3689 = _121 == _3688;
    assign _3690 = _3554 & _3689;
    always @(posedge _442) begin
        if (_440)
            _3691 <= _1532;
        else
            if (_3690)
                _3691 <= _308;
    end
    assign _3682 = 5'b10010;
    assign _3683 = _121 == _3682;
    assign _3684 = _3554 & _3683;
    always @(posedge _442) begin
        if (_440)
            _3685 <= _1532;
        else
            if (_3684)
                _3685 <= _308;
    end
    assign _3676 = 5'b10001;
    assign _3677 = _121 == _3676;
    assign _3678 = _3554 & _3677;
    always @(posedge _442) begin
        if (_440)
            _3679 <= _1532;
        else
            if (_3678)
                _3679 <= _308;
    end
    assign _3670 = 5'b10000;
    assign _3671 = _121 == _3670;
    assign _3672 = _3554 & _3671;
    always @(posedge _442) begin
        if (_440)
            _3673 <= _1532;
        else
            if (_3672)
                _3673 <= _308;
    end
    assign _3664 = 5'b01111;
    assign _3665 = _121 == _3664;
    assign _3666 = _3554 & _3665;
    always @(posedge _442) begin
        if (_440)
            _3667 <= _1532;
        else
            if (_3666)
                _3667 <= _308;
    end
    assign _3658 = 5'b01110;
    assign _3659 = _121 == _3658;
    assign _3660 = _3554 & _3659;
    always @(posedge _442) begin
        if (_440)
            _3661 <= _1532;
        else
            if (_3660)
                _3661 <= _308;
    end
    assign _3652 = 5'b01101;
    assign _3653 = _121 == _3652;
    assign _3654 = _3554 & _3653;
    always @(posedge _442) begin
        if (_440)
            _3655 <= _1532;
        else
            if (_3654)
                _3655 <= _308;
    end
    assign _3646 = 5'b01100;
    assign _3647 = _121 == _3646;
    assign _3648 = _3554 & _3647;
    always @(posedge _442) begin
        if (_440)
            _3649 <= _1532;
        else
            if (_3648)
                _3649 <= _308;
    end
    assign _3640 = 5'b01011;
    assign _3641 = _121 == _3640;
    assign _3642 = _3554 & _3641;
    always @(posedge _442) begin
        if (_440)
            _3643 <= _1532;
        else
            if (_3642)
                _3643 <= _308;
    end
    assign _3634 = 5'b01010;
    assign _3635 = _121 == _3634;
    assign _3636 = _3554 & _3635;
    always @(posedge _442) begin
        if (_440)
            _3637 <= _1532;
        else
            if (_3636)
                _3637 <= _308;
    end
    assign _3628 = 5'b01001;
    assign _3629 = _121 == _3628;
    assign _3630 = _3554 & _3629;
    always @(posedge _442) begin
        if (_440)
            _3631 <= _1532;
        else
            if (_3630)
                _3631 <= _308;
    end
    assign _3622 = 5'b01000;
    assign _3623 = _121 == _3622;
    assign _3624 = _3554 & _3623;
    always @(posedge _442) begin
        if (_440)
            _3625 <= _1532;
        else
            if (_3624)
                _3625 <= _308;
    end
    assign _3616 = 5'b00111;
    assign _3617 = _121 == _3616;
    assign _3618 = _3554 & _3617;
    always @(posedge _442) begin
        if (_440)
            _3619 <= _1532;
        else
            if (_3618)
                _3619 <= _308;
    end
    assign _3610 = 5'b00110;
    assign _3611 = _121 == _3610;
    assign _3612 = _3554 & _3611;
    always @(posedge _442) begin
        if (_440)
            _3613 <= _1532;
        else
            if (_3612)
                _3613 <= _308;
    end
    assign _3604 = 5'b00101;
    assign _3605 = _121 == _3604;
    assign _3606 = _3554 & _3605;
    always @(posedge _442) begin
        if (_440)
            _3607 <= _1532;
        else
            if (_3606)
                _3607 <= _308;
    end
    assign _3598 = 5'b00100;
    assign _3599 = _121 == _3598;
    assign _3600 = _3554 & _3599;
    always @(posedge _442) begin
        if (_440)
            _3601 <= _1532;
        else
            if (_3600)
                _3601 <= _308;
    end
    assign _3592 = 5'b00011;
    assign _3593 = _121 == _3592;
    assign _3594 = _3554 & _3593;
    always @(posedge _442) begin
        if (_440)
            _3595 <= _1532;
        else
            if (_3594)
                _3595 <= _308;
    end
    assign _3586 = 5'b00010;
    assign _3587 = _121 == _3586;
    assign _3588 = _3554 & _3587;
    always @(posedge _442) begin
        if (_440)
            _3589 <= _1532;
        else
            if (_3588)
                _3589 <= _308;
    end
    assign _3581 = _121 == _2979;
    assign _3582 = _3554 & _3581;
    always @(posedge _442) begin
        if (_440)
            _3583 <= _1532;
        else
            if (_3582)
                _3583 <= _308;
    end
    assign _3561 = f_rx_rc[4:0];
    assign _3562 = _3560 + _3561;
    assign _3556 = _121 + _2979;
    assign _3557 = _3554 ? _3556 : _121;
    assign _3563 = _306 ? _3562 : _3557;
    always @(posedge _442) begin
        if (_440)
            _3566 <= _2977;
        else
            _3566 <= _3563;
    end
    assign _121 = _3566;
    assign _3575 = _121 == _2977;
    assign _3576 = _3554 & _3575;
    always @(posedge _442) begin
        if (_440)
            _3577 <= _1532;
        else
            if (_3576)
                _3577 <= _308;
    end
    assign _3570 = _3560 + _2979;
    assign _3571 = _3568 ? _3570 : _3560;
    assign _122 = _3571;
    always @(posedge _442) begin
        if (_440)
            _3560 <= _2977;
        else
            _3560 <= _122;
    end
    always @* begin
        case (_3560)
        0:
            _3764 <= _3577;
        1:
            _3764 <= _3583;
        2:
            _3764 <= _3589;
        3:
            _3764 <= _3595;
        4:
            _3764 <= _3601;
        5:
            _3764 <= _3607;
        6:
            _3764 <= _3613;
        7:
            _3764 <= _3619;
        8:
            _3764 <= _3625;
        9:
            _3764 <= _3631;
        10:
            _3764 <= _3637;
        11:
            _3764 <= _3643;
        12:
            _3764 <= _3649;
        13:
            _3764 <= _3655;
        14:
            _3764 <= _3661;
        15:
            _3764 <= _3667;
        16:
            _3764 <= _3673;
        17:
            _3764 <= _3679;
        18:
            _3764 <= _3685;
        19:
            _3764 <= _3691;
        20:
            _3764 <= _3697;
        21:
            _3764 <= _3703;
        22:
            _3764 <= _3709;
        23:
            _3764 <= _3715;
        24:
            _3764 <= _3721;
        25:
            _3764 <= _3727;
        26:
            _3764 <= _3733;
        27:
            _3764 <= _3739;
        28:
            _3764 <= _3745;
        29:
            _3764 <= _3751;
        30:
            _3764 <= _3757;
        default:
            _3764 <= _3763;
        endcase
    end
    assign _3765 = 32'b00000000000000000000000000000001;
    assign _3766 = ts_reg + _3765;
    assign _126 = _3766;
    always @(posedge _442) begin
        if (_440)
            ts_reg <= _2997;
        else
            ts_reg <= _126;
    end
    assign _3768 = 2'b00;
    assign _3475 = { _2954,
                     f_unexp_now };
    assign _3477 = f_amb_now ? _3768 : _3475;
    always @(posedge _442) begin
        if (_440)
            _3769 <= _3768;
        else
            _3769 <= _3477;
    end
    always @(posedge _442) begin
        if (_440)
            _3772 <= _1370;
        else
            _3772 <= f_viol_now;
    end
    always @(posedge _442) begin
        if (_440)
            _3775 <= _3768;
        else
            _3775 <= f_winner;
    end
    always @(posedge _442) begin
        if (_440)
            _3778 <= _1370;
        else
            _3778 <= _1499;
    end
    assign _3779 = _604[60:60];
    assign _3780 = f_in_eval & _3779;
    assign _3781 = ~ _1557;
    assign _3932 = _139 & _3931;
    assign _3933 = ~ _3932;
    assign _3806 = _2765[23:16];
    assign _3805 = _604[23:16];
    assign _3807 = _1890 ? _3806 : _3805;
    assign _3803 = _1005[86:79];
    assign _3802 = _999[86:79];
    assign _3801 = _993[86:79];
    assign _3800 = _485[86:79];
    always @* begin
        case (f_winner)
        0:
            _3804 <= _3800;
        1:
            _3804 <= _3801;
        2:
            _3804 <= _3802;
        default:
            _3804 <= _3803;
        endcase
    end
    assign _3808 = f_entry_now ? _3807 : _3804;
    assign _3809 = _3808 & f_a_mask;
    assign _3798 = ~ f_a_mask;
    assign _3799 = f_poe & _3798;
    assign _3810 = _3799 | _3809;
    assign _3850 = _3810 | _3849;
    assign _3851 = _3785 ? _3850 : f_poe;
    assign _3853 = _454 ? _1532 : _3851;
    assign _3855 = _2890 ? _1532 : _3853;
    assign _136 = _3855;
    always @(posedge _442) begin
        if (_440)
            f_poe <= _1532;
        else
            f_poe <= _136;
    end
    assign _3934 = f_poe & _3933;
    assign _139 = host_open_drain;
    assign _6319 = ~ _139;
    assign _3929 = f_lane1_out & _3923;
    assign _3928 = ~ f_lane1_out;
    assign _3926 = ~ f_lane0_out;
    assign _3927 = _3926 & _3923;
    assign _3925 = f_lane0_out & _3923;
    assign _3924 = ~ f_lane0_out;
    assign _3923 = f_pout[0:0];
    assign _3922 = _464[2:0];
    always @* begin
        case (_3922)
        0:
            _3930 <= _3923;
        1:
            _3930 <= f_lane0_out;
        2:
            _3930 <= _3924;
        3:
            _3930 <= _3925;
        4:
            _3930 <= _3927;
        5:
            _3930 <= f_lane1_out;
        6:
            _3930 <= _3928;
        default:
            _3930 <= _3929;
        endcase
    end
    assign _3920 = f_lane1_out & _3914;
    assign _3919 = ~ f_lane1_out;
    assign _3917 = ~ f_lane0_out;
    assign _3918 = _3917 & _3914;
    assign _3916 = f_lane0_out & _3914;
    assign _3915 = ~ f_lane0_out;
    assign _3914 = f_pout[1:1];
    assign _3913 = _464[5:3];
    always @* begin
        case (_3913)
        0:
            _3921 <= _3914;
        1:
            _3921 <= f_lane0_out;
        2:
            _3921 <= _3915;
        3:
            _3921 <= _3916;
        4:
            _3921 <= _3918;
        5:
            _3921 <= f_lane1_out;
        6:
            _3921 <= _3919;
        default:
            _3921 <= _3920;
        endcase
    end
    assign _3911 = f_lane1_out & _3905;
    assign _3910 = ~ f_lane1_out;
    assign _3908 = ~ f_lane0_out;
    assign _3909 = _3908 & _3905;
    assign _3907 = f_lane0_out & _3905;
    assign _3906 = ~ f_lane0_out;
    assign _3905 = f_pout[2:2];
    assign _3904 = _464[8:6];
    always @* begin
        case (_3904)
        0:
            _3912 <= _3905;
        1:
            _3912 <= f_lane0_out;
        2:
            _3912 <= _3906;
        3:
            _3912 <= _3907;
        4:
            _3912 <= _3909;
        5:
            _3912 <= f_lane1_out;
        6:
            _3912 <= _3910;
        default:
            _3912 <= _3911;
        endcase
    end
    assign _3902 = f_lane1_out & _3896;
    assign _3901 = ~ f_lane1_out;
    assign _3899 = ~ f_lane0_out;
    assign _3900 = _3899 & _3896;
    assign _3898 = f_lane0_out & _3896;
    assign _3897 = ~ f_lane0_out;
    assign _3896 = f_pout[3:3];
    assign _3895 = _464[11:9];
    always @* begin
        case (_3895)
        0:
            _3903 <= _3896;
        1:
            _3903 <= f_lane0_out;
        2:
            _3903 <= _3897;
        3:
            _3903 <= _3898;
        4:
            _3903 <= _3900;
        5:
            _3903 <= f_lane1_out;
        6:
            _3903 <= _3901;
        default:
            _3903 <= _3902;
        endcase
    end
    assign _3893 = f_lane1_out & _3887;
    assign _3892 = ~ f_lane1_out;
    assign _3890 = ~ f_lane0_out;
    assign _3891 = _3890 & _3887;
    assign _3889 = f_lane0_out & _3887;
    assign _3888 = ~ f_lane0_out;
    assign _3887 = f_pout[4:4];
    assign _3886 = _464[14:12];
    always @* begin
        case (_3886)
        0:
            _3894 <= _3887;
        1:
            _3894 <= f_lane0_out;
        2:
            _3894 <= _3888;
        3:
            _3894 <= _3889;
        4:
            _3894 <= _3891;
        5:
            _3894 <= f_lane1_out;
        6:
            _3894 <= _3892;
        default:
            _3894 <= _3893;
        endcase
    end
    assign _3884 = f_lane1_out & _3878;
    assign _3883 = ~ f_lane1_out;
    assign _3881 = ~ f_lane0_out;
    assign _3882 = _3881 & _3878;
    assign _3880 = f_lane0_out & _3878;
    assign _3879 = ~ f_lane0_out;
    assign _3878 = f_pout[5:5];
    assign _3877 = _464[17:15];
    always @* begin
        case (_3877)
        0:
            _3885 <= _3878;
        1:
            _3885 <= f_lane0_out;
        2:
            _3885 <= _3879;
        3:
            _3885 <= _3880;
        4:
            _3885 <= _3882;
        5:
            _3885 <= f_lane1_out;
        6:
            _3885 <= _3883;
        default:
            _3885 <= _3884;
        endcase
    end
    assign _3875 = f_lane1_out & _3869;
    assign _3874 = ~ f_lane1_out;
    assign _3872 = ~ f_lane0_out;
    assign _3873 = _3872 & _3869;
    assign _3871 = f_lane0_out & _3869;
    assign _3870 = ~ f_lane0_out;
    assign _3869 = f_pout[6:6];
    assign _3868 = _464[20:18];
    always @* begin
        case (_3868)
        0:
            _3876 <= _3869;
        1:
            _3876 <= f_lane0_out;
        2:
            _3876 <= _3870;
        3:
            _3876 <= _3871;
        4:
            _3876 <= _3873;
        5:
            _3876 <= f_lane1_out;
        6:
            _3876 <= _3874;
        default:
            _3876 <= _3875;
        endcase
    end
    assign _3866 = f_lane1_out & _3860;
    assign _3865 = ~ f_lane1_out;
    assign _3863 = ~ f_lane0_out;
    assign _3864 = _3863 & _3860;
    assign _3862 = f_lane0_out & _3860;
    assign _3861 = ~ f_lane0_out;
    assign _6310 = _6309[3:0];
    assign _6312 = { _6310,
                     _2320 };
    assign _6306 = _6305[5:0];
    assign _6308 = { _6306,
                     _3768 };
    assign _6302 = f_tx_sr[6:0];
    assign _6304 = { _6302,
                     _1370 };
    assign _6301 = f_w_tx_pin[0:0];
    assign _6305 = _6301 ? _6304 : f_tx_sr;
    assign _6300 = f_w_tx_pin[1:1];
    assign _6309 = _6300 ? _6308 : _6305;
    assign _6299 = f_w_tx_pin[2:2];
    assign _6313 = _6299 ? _6312 : _6309;
    assign _6314 = _6313 & _3849;
    assign _3845 = _3844[3:0];
    assign _3847 = { _3845,
                     _2320 };
    assign _3841 = _3840[5:0];
    assign _3843 = { _3841,
                     _3768 };
    assign _3837 = _3836[6:0];
    assign _3839 = { _3837,
                     _1370 };
    assign _3834 = 8'b00001111;
    assign _3833 = 8'b00000011;
    always @* begin
        case (_3831)
        0:
            _3836 <= _2613;
        1:
            _3836 <= _3833;
        2:
            _3836 <= _3834;
        default:
            _3836 <= _1530;
        endcase
    end
    assign _3826 = f_w_tx_pin[0:0];
    assign _3840 = _3826 ? _3839 : _3836;
    assign _3825 = f_w_tx_pin[1:1];
    assign _3844 = _3825 ? _3843 : _3840;
    assign _3824 = f_w_tx_pin[2:2];
    assign _3848 = _3824 ? _3847 : _3844;
    assign _3811 = ~ f_entry_now;
    assign f_a_tx_en = _3811 & _3816;
    assign _3849 = f_a_tx_en ? _3848 : _1532;
    assign _6297 = ~ _3849;
    assign _6292 = _2765[15:8];
    assign _6291 = _604[15:8];
    assign _6293 = _1890 ? _6292 : _6291;
    assign _6289 = _1005[78:71];
    assign _6288 = _999[78:71];
    assign _6287 = _993[78:71];
    assign _6286 = _485[78:71];
    always @* begin
        case (f_winner)
        0:
            _6290 <= _6286;
        1:
            _6290 <= _6287;
        2:
            _6290 <= _6288;
        default:
            _6290 <= _6289;
        endcase
    end
    assign _6294 = f_entry_now ? _6293 : _6290;
    assign _6295 = _6294 & f_a_mask;
    assign _3795 = _2765[7:0];
    assign _3794 = _604[7:0];
    assign _3796 = _1890 ? _3795 : _3794;
    assign _3792 = _1005[70:63];
    assign _3791 = _999[70:63];
    assign _3790 = _993[70:63];
    assign _3789 = _485[70:63];
    always @* begin
        case (f_winner)
        0:
            _3793 <= _3789;
        1:
            _3793 <= _3790;
        2:
            _3793 <= _3791;
        default:
            _3793 <= _3792;
        endcase
    end
    assign f_a_mask = f_entry_now ? _3796 : _3793;
    assign _6284 = ~ f_a_mask;
    assign _6285 = f_pout & _6284;
    assign _6296 = _6285 | _6295;
    assign _6298 = _6296 & _6297;
    assign _6315 = _6298 | _6314;
    assign _3783 = _934 == _3768;
    assign f_drive = _3783 | _936;
    assign _3785 = f_act_en & f_drive;
    assign _6316 = _3785 ? _6315 : f_pout;
    assign _2838 = { gnd,
                     _444 };
    assign _2839 = _2838 < _1580;
    assign _2836 = { gnd,
                     _149 };
    assign _2837 = _2836 < _1580;
    assign _2840 = _2837 & _2839;
    assign _141 = host_crc_expect;
    assign _6277 = 32'b11111111111111111111111111111111;
    assign _4046 = 32'b11101101101110001000001100100000;
    assign _4044 = _4038[31:1];
    assign _4045 = { _1370,
                     _4044 };
    assign _4047 = _4045 ^ _4046;
    assign _4041 = _4038[31:1];
    assign _4042 = { _1370,
                     _4041 };
    assign _4034 = _4028[31:1];
    assign _4035 = { _1370,
                     _4034 };
    assign _4037 = _4035 ^ _4046;
    assign _4031 = _4028[31:1];
    assign _4032 = { _1370,
                     _4031 };
    assign _4024 = _4018[31:1];
    assign _4025 = { _1370,
                     _4024 };
    assign _4027 = _4025 ^ _4046;
    assign _4021 = _4018[31:1];
    assign _4022 = { _1370,
                     _4021 };
    assign _4014 = _4008[31:1];
    assign _4015 = { _1370,
                     _4014 };
    assign _4017 = _4015 ^ _4046;
    assign _4011 = _4008[31:1];
    assign _4012 = { _1370,
                     _4011 };
    assign _4004 = _3998[31:1];
    assign _4005 = { _1370,
                     _4004 };
    assign _4007 = _4005 ^ _4046;
    assign _4001 = _3998[31:1];
    assign _4002 = { _1370,
                     _4001 };
    assign _3994 = _3988[31:1];
    assign _3995 = { _1370,
                     _3994 };
    assign _3997 = _3995 ^ _4046;
    assign _3991 = _3988[31:1];
    assign _3992 = { _1370,
                     _3991 };
    assign _3984 = _3978[31:1];
    assign _3985 = { _1370,
                     _3984 };
    assign _3987 = _3985 ^ _4046;
    assign _3981 = _3978[31:1];
    assign _3982 = { _1370,
                     _3981 };
    assign _3974 = _3968[31:1];
    assign _3975 = { _1370,
                     _3974 };
    assign _3977 = _3975 ^ _4046;
    assign _3971 = _3968[31:1];
    assign _3972 = { _1370,
                     _3971 };
    assign _3965 = _260[127:120];
    assign _3964 = _260[119:112];
    assign _3963 = _260[111:104];
    assign _3962 = _260[103:96];
    assign _3961 = _260[95:88];
    assign _3960 = _260[87:80];
    assign _3959 = _260[79:72];
    assign _3958 = _260[71:64];
    assign _3957 = _260[63:56];
    assign _3956 = _260[55:48];
    assign _3955 = _260[47:40];
    assign _3954 = _260[39:32];
    assign _3953 = _260[31:24];
    assign _3952 = _260[23:16];
    assign _3951 = _260[15:8];
    assign _3950 = _260[7:0];
    assign _3947 = 13'b0000000000001;
    assign _3948 = f_sw_cnt - _3947;
    assign _3949 = _3948[3:0];
    always @* begin
        case (_3949)
        0:
            _3966 <= _3950;
        1:
            _3966 <= _3951;
        2:
            _3966 <= _3952;
        3:
            _3966 <= _3953;
        4:
            _3966 <= _3954;
        5:
            _3966 <= _3955;
        6:
            _3966 <= _3956;
        7:
            _3966 <= _3957;
        8:
            _3966 <= _3958;
        9:
            _3966 <= _3959;
        10:
            _3966 <= _3960;
        11:
            _3966 <= _3961;
        12:
            _3966 <= _3962;
        13:
            _3966 <= _3963;
        14:
            _3966 <= _3964;
        default:
            _3966 <= _3965;
        endcase
    end
    assign _3946 = 24'b000000000000000000000000;
    assign _3967 = { _3946,
                     _3966 };
    assign _3944 = f_sw_cnt == _1385;
    assign _3945 = ~ _3944;
    assign _4049 = _3945 ? _4048 : _3942;
    assign _3942 = _3937 ? _6277 : _3940;
    assign _4050 = f_sweeping ? _4049 : _3942;
    assign _142 = _4050;
    always @(posedge _442) begin
        if (_440)
            _3940 <= _6277;
        else
            _3940 <= _142;
    end
    assign _3968 = _3940 ^ _3967;
    assign _3969 = _3968[0:0];
    assign _3978 = _3969 ? _3977 : _3972;
    assign _3979 = _3978[0:0];
    assign _3988 = _3979 ? _3987 : _3982;
    assign _3989 = _3988[0:0];
    assign _3998 = _3989 ? _3997 : _3992;
    assign _3999 = _3998[0:0];
    assign _4008 = _3999 ? _4007 : _4002;
    assign _4009 = _4008[0:0];
    assign _4018 = _4009 ? _4017 : _4012;
    assign _4019 = _4018[0:0];
    assign _4028 = _4019 ? _4027 : _4022;
    assign _4029 = _4028[0:0];
    assign _4038 = _4029 ? _4037 : _4032;
    assign _4039 = _4038[0:0];
    assign _4048 = _4039 ? _4047 : _4042;
    assign _6278 = _4048 ^ _6277;
    assign f_sw_match = _6278 == _141;
    assign _6280 = f_sw_last ? f_sw_match : _6276;
    assign _6282 = _6264 ? _1370 : _6280;
    assign _6271 = f_store_we | _145;
    assign _6272 = _6271 | f_spec_we;
    assign _6274 = _6272 ? _1370 : f_image_valid;
    assign _6276 = _3937 ? _1370 : _6274;
    assign _4054 = f_sw_cnt + _3947;
    assign _4052 = _3937 ? _1385 : f_sw_cnt;
    assign _4055 = f_sweeping ? _4054 : _4052;
    assign _143 = _4055;
    always @(posedge _442) begin
        if (_440)
            f_sw_cnt <= _1385;
        else
            f_sw_cnt <= _143;
    end
    assign f_sw_last = f_sw_cnt == _1582;
    assign _6267 = f_sw_last ? _1370 : _6260;
    assign _145 = host_crc_expect_we;
    assign _6261 = _461 | _428;
    assign _6262 = _6261 | _145;
    assign _6263 = _6262 | f_spec_we;
    assign _6264 = f_sweeping & _6263;
    assign _6269 = _6264 ? _1370 : _6267;
    assign _3936 = ~ f_sweeping;
    assign _6253 = f_entry_now ? _1524 : _469;
    assign _6249 = _6186 ? _1523 : _469;
    assign _2966 = 2'b11;
    assign _6240 = f_policy == _2966;
    assign _6242 = _6240 ? _3768 : _469;
    assign _6239 = f_policy == _1524;
    assign _6244 = _6239 ? _1523 : _6242;
    assign _6238 = f_policy == _3768;
    assign _6246 = _6238 ? _3768 : _6244;
    assign _6247 = f_viol_now ? _6246 : _469;
    assign _1494 = f_chgmask3 & f_multi_eff;
    assign _1496 = _1494 == _1532;
    assign _1487 = _1442 == _1367;
    assign _1482 = 16'b0000000000000000;
    assign _1483 = _1442 == _1482;
    assign _1484 = _1483 & _1464;
    assign _1481 = _1418 == _1438;
    assign _1485 = _1481 | _1484;
    assign _1488 = _1417 ? _1487 : _1485;
    assign _1478 = _963[3:0];
    assign _1480 = _1478 == _2320;
    assign _1489 = _1480 | _1488;
    assign _1476 = _1442 == _1367;
    assign _1472 = _1442 == _1482;
    assign _1473 = _1472 & _1464;
    assign _1470 = _1418 == _1438;
    assign _1474 = _1470 | _1473;
    assign _1477 = _1417 ? _1476 : _1474;
    assign _1468 = _1429 == _1367;
    assign _1463 = { _1385,
                     f_adjage3 };
    assign _1464 = _1415 < _1463;
    assign _1461 = _1429 == _1482;
    assign _1465 = _1461 & _1464;
    assign _1459 = _1418 == _1426;
    assign _1466 = _1459 | _1465;
    assign _1469 = _1417 ? _1468 : _1466;
    assign _1458 = _1005[104:103];
    always @* begin
        case (_1458)
        0:
            _1490 <= vdd;
        1:
            _1490 <= _1469;
        2:
            _1490 <= _1477;
        default:
            _1490 <= _1489;
        endcase
    end
    assign _1457 = ~ _936;
    assign _1491 = _1457 | _1490;
    assign _1442 = _1005[57:42];
    assign _1444 = _1442 == _1367;
    assign _1437 = 17'b00000000000000000;
    assign _1433 = _1315[57:42];
    assign _1434 = { gnd,
                     _1433 };
    assign _1435 = _1434 + _1422;
    always @(posedge _442) begin
        if (_440)
            _1438 <= _1437;
        else
            _1438 <= _1435;
    end
    assign _1439 = _1438 < _1418;
    assign _1440 = ~ _1439;
    assign _1429 = _1005[41:26];
    assign _1431 = _1429 == _1482;
    assign _1421 = 14'b00000000000000;
    assign _1422 = { _1421,
                     _1354 };
    assign _1419 = _1315[41:26];
    assign _1420 = { gnd,
                     _1419 };
    assign _1423 = _1420 + _1422;
    always @(posedge _442) begin
        if (_440)
            _1426 <= _1437;
        else
            _1426 <= _1423;
    end
    assign _1418 = { gnd,
                     _1415 };
    assign _1427 = _1418 < _1426;
    assign _1428 = ~ _1427;
    assign _1432 = _1428 | _1431;
    assign _1441 = _1432 & _1440;
    assign _1360 = _1005[25:24];
    always @* begin
        case (_1360)
        0:
            _1415 <= f_clk0;
        1:
            _1415 <= _528;
        2:
            _1415 <= _531;
        default:
            _1415 <= _531;
        endcase
    end
    assign _1417 = _1415 == _1367;
    assign _1445 = _1417 ? _1444 : _1441;
    assign _1409 = f_changed_all & f_chgmask3;
    assign _1411 = _1409 == _1532;
    assign _1412 = ~ _1411;
    assign _1408 = f_chgmask3 == _1532;
    assign _1413 = _1408 | _1412;
    assign _1402 = _1005[7:0];
    assign _1400 = _1005[15:8];
    assign _1401 = _492 ^ _1400;
    assign _1403 = _1401 & _1402;
    assign _1405 = _1403 == _1532;
    assign _1406 = f_valid3 & _1405;
    assign _1414 = _1406 & _1413;
    assign _1446 = _1414 & _1445;
    assign _1456 = _1446 & _1455;
    assign _1492 = _1456 & _1491;
    assign _1493 = f_in_eval & _1492;
    assign _1497 = _1493 & _1496;
    assign f_fire3 = _1497 & _1020;
    assign _985 = f_chgmask0 & f_multi_eff;
    assign _987 = _985 == _1532;
    assign _973 = _843 == _1367;
    assign _969 = _843 == _1482;
    assign _970 = _969 & _947;
    assign _967 = _536 == _839;
    assign _971 = _967 | _970;
    assign _974 = _534 ? _973 : _971;
    assign _964 = _963[3:0];
    assign _966 = _964 == _2320;
    assign _975 = _966 | _974;
    assign _959 = _843 == _1367;
    assign _955 = _843 == _1482;
    assign _956 = _955 & _947;
    assign _953 = _536 == _839;
    assign _957 = _953 | _956;
    assign _960 = _534 ? _959 : _957;
    assign _951 = _830 == _1367;
    assign _946 = { _1385,
                    f_adjage0 };
    assign _947 = _532 < _946;
    assign _941 = _830 == _1482;
    assign _948 = _941 & _947;
    assign _939 = _536 == _827;
    assign _949 = _939 | _948;
    assign _952 = _534 ? _951 : _949;
    assign _938 = _485[104:103];
    always @* begin
        case (_938)
        0:
            _976 <= vdd;
        1:
            _976 <= _952;
        2:
            _976 <= _960;
        default:
            _976 <= _975;
        endcase
    end
    assign _937 = ~ _936;
    assign _977 = _937 | _976;
    assign _843 = _485[57:42];
    assign _845 = _843 == _1367;
    assign _834 = _582[57:42];
    assign _835 = { gnd,
                    _834 };
    assign _836 = _835 + _823;
    always @(posedge _442) begin
        if (_440)
            _839 <= _1437;
        else
            _839 <= _836;
    end
    assign _840 = _839 < _536;
    assign _841 = ~ _840;
    assign _830 = _485[41:26];
    assign _832 = _830 == _1482;
    assign _823 = { _1421,
                    _822 };
    assign _583 = _582[41:26];
    assign _584 = { gnd,
                    _583 };
    assign _824 = _584 + _823;
    always @(posedge _442) begin
        if (_440)
            _827 <= _1437;
        else
            _827 <= _824;
    end
    assign _536 = { gnd,
                    _532 };
    assign _828 = _536 < _827;
    assign _829 = ~ _828;
    assign _833 = _829 | _832;
    assign _842 = _833 & _841;
    assign _522 = _485[25:24];
    always @* begin
        case (_522)
        0:
            _532 <= f_clk0;
        1:
            _532 <= _528;
        2:
            _532 <= _531;
        default:
            _532 <= _531;
        endcase
    end
    assign _534 = _532 == _1367;
    assign _846 = _534 ? _845 : _842;
    assign _516 = f_changed_all & f_chgmask0;
    assign _518 = _516 == _1532;
    assign _519 = ~ _518;
    assign _502 = f_chgmask0 == _1532;
    assign _520 = _502 | _519;
    assign _495 = _485[7:0];
    assign _493 = _485[15:8];
    assign _494 = _492 ^ _493;
    assign _496 = _494 & _495;
    assign _498 = _496 == _1532;
    assign _473 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    assign _6228 = _541 == _2485;
    assign _6229 = _6228 ? _260 : _474;
    assign _6220 = _541 + _2515;
    assign _6222 = _1890 ? _1378 : _6220;
    assign _6216 = _6186 ? _1378 : _541;
    assign _6211 = f_policy == _1524;
    assign _6213 = _6211 ? _1378 : _541;
    assign _2957 = f_changed_all & f_watch;
    assign _2959 = _2957 == _1532;
    assign _2960 = ~ _2959;
    assign _2955 = ~ _1499;
    assign _2956 = f_in_eval & _2955;
    assign f_unexp_now = _2956 & _2960;
    assign _4059 = ~ f_amb_now;
    assign _4060 = _2954 & _4059;
    assign _4062 = _4060 ? _2812 : _4058;
    assign _4063 = _1499 ? _4058 : _4062;
    assign _4058 = f_act_en ? _1370 : _2952;
    assign _4056 = _469 == _1524;
    assign _4064 = _4056 ? _4063 : _4058;
    assign _146 = _4064;
    always @(posedge _442) begin
        if (_440)
            _2952 <= _1370;
        else
            _2952 <= _146;
    end
    assign _2953 = ~ _2952;
    assign _6205 = { _1385,
                     _4915 };
    assign _6201 = 16'b0000000000000001;
    assign _6202 = f_clk0 + _6201;
    assign _6198 = f_clk0 == _1367;
    assign _6199 = ~ _6198;
    assign _6200 = f_tick & _6199;
    assign _6203 = _6200 ? _6202 : f_clk0;
    assign _6195 = f_a_rst[0:0];
    assign _2668 = _2665 == _2861;
    assign _2669 = _2668 & _551;
    assign _2666 = _2665[2:2];
    assign _2670 = _2666 | _2669;
    assign _1889 = _1888 == _1507;
    assign _1887 = 6'b000000;
    assign _4113 = _4112 ? _4108 : _1888;
    assign _147 = _4113;
    always @(posedge _442) begin
        if (_440)
            _1888 <= _1887;
        else
            _1888 <= _147;
    end
    assign _4105 = _4087 ? _4066 : _4070;
    assign _4104 = _4090 ? _4075 : _4080;
    assign _4106 = _4101 ? _4105 : _4104;
    assign _4102 = _4090 | _4092;
    assign _4101 = _4087 | _4088;
    assign _4103 = _4101 | _4102;
    assign _4107 = _4103 ? _4106 : _4080;
    assign _4098 = _4069 ? _4066 : _4070;
    assign _4097 = _4078 ? _4075 : _4080;
    assign _4099 = _4094 ? _4098 : _4097;
    assign _4095 = _4078 | _4083;
    assign _4094 = _4069 | _4073;
    assign _4096 = _4094 | _4095;
    assign _4100 = _4096 ? _4099 : _4080;
    assign _1450 = _1005[62:62];
    assign _1449 = _1447 == _2320;
    assign _1451 = _1449 & _1450;
    assign _1452 = _1451 & f_tx_last;
    assign _1453 = ~ _1452;
    assign _1447 = _1005[61:58];
    always @* begin
        case (_1447)
        0:
            _1454 <= _1453;
        1:
            _1454 <= _862;
        2:
            _1454 <= _866;
        3:
            _1454 <= _870;
        4:
            _1454 <= f_tx_empty;
        5:
            _1454 <= _874;
        6:
            _1454 <= f_flag6;
        7:
            _1454 <= _892;
        8:
            _1454 <= _897;
        9:
            _1454 <= _900;
        10:
            _1454 <= _903;
        11:
            _1454 <= _906;
        12:
            _1454 <= _911;
        13:
            _1454 <= _914;
        14:
            _1454 <= _925;
        default:
            _1454 <= _928;
        endcase
    end
    assign _1455 = _1454 ^ _1450;
    assign _4092 = _4083 & _1455;
    assign _4090 = _4078 & _1261;
    assign _4088 = _4073 & _1118;
    assign _851 = _485[62:62];
    assign _850 = _848 == _2320;
    assign _852 = _850 & _851;
    assign _856 = _852 & f_tx_last;
    assign _857 = ~ _856;
    assign _848 = _485[61:58];
    always @* begin
        case (_848)
        0:
            _929 <= _857;
        1:
            _929 <= _862;
        2:
            _929 <= _866;
        3:
            _929 <= _870;
        4:
            _929 <= f_tx_empty;
        5:
            _929 <= _874;
        6:
            _929 <= f_flag6;
        7:
            _929 <= _892;
        8:
            _929 <= _897;
        9:
            _929 <= _900;
        10:
            _929 <= _903;
        11:
            _929 <= _906;
        12:
            _929 <= _911;
        13:
            _929 <= _914;
        14:
            _929 <= _925;
        default:
            _929 <= _928;
        endcase
    end
    assign _930 = _929 ^ _851;
    assign _4087 = _4069 & _930;
    assign _4089 = _4087 | _4088;
    assign _4091 = _4089 | _4090;
    assign _4093 = _4091 | _4092;
    assign _4108 = _4093 ? _4107 : _4100;
    assign _4109 = _4108 == _1888;
    assign _4110 = ~ _4109;
    assign _4086 = ~ _1884;
    assign _4111 = _4086 | _4110;
    assign _4081 = _4080 == _1507;
    assign _4082 = ~ _4081;
    assign _4083 = f_valid3 & _4082;
    assign _4076 = _4075 == _1507;
    assign _4077 = ~ _4076;
    assign _4078 = f_valid2 & _4077;
    assign _4071 = _4070 == _1507;
    assign _4072 = ~ _4071;
    assign _4073 = f_valid1 & _4072;
    assign _149 = host_start_loc;
    assign _4080 = _1005[110:105];
    assign _4075 = _999[110:105];
    assign _4070 = _993[110:105];
    assign _1303 = f_chgmask2 & f_multi_eff;
    assign _1305 = _1303 == _1532;
    assign _1296 = _1248 == _1367;
    assign _1292 = _1248 == _1482;
    assign _1293 = _1292 & _1273;
    assign _1290 = _1184 == _1244;
    assign _1294 = _1290 | _1293;
    assign _1297 = _1183 ? _1296 : _1294;
    assign _1287 = _963[3:0];
    assign _1289 = _1287 == _2320;
    assign _1298 = _1289 | _1297;
    assign _1285 = _1248 == _1367;
    assign _1281 = _1248 == _1482;
    assign _1282 = _1281 & _1273;
    assign _1279 = _1184 == _1244;
    assign _1283 = _1279 | _1282;
    assign _1286 = _1183 ? _1285 : _1283;
    assign _1277 = _1235 == _1367;
    assign _1272 = { _1385,
                     f_adjage2 };
    assign _1273 = _1181 < _1272;
    assign _1267 = _1235 == _1482;
    assign _1274 = _1267 & _1273;
    assign _1265 = _1184 == _1232;
    assign _1275 = _1265 | _1274;
    assign _1278 = _1183 ? _1277 : _1275;
    assign _1264 = _999[104:103];
    always @* begin
        case (_1264)
        0:
            _1299 <= vdd;
        1:
            _1299 <= _1278;
        2:
            _1299 <= _1286;
        default:
            _1299 <= _1298;
        endcase
    end
    assign _1263 = ~ _936;
    assign _1300 = _1263 | _1299;
    assign _1256 = _999[62:62];
    assign _1255 = _1253 == _2320;
    assign _1257 = _1255 & _1256;
    assign _1258 = _1257 & f_tx_last;
    assign _1259 = ~ _1258;
    assign _1253 = _999[61:58];
    always @* begin
        case (_1253)
        0:
            _1260 <= _1259;
        1:
            _1260 <= _862;
        2:
            _1260 <= _866;
        3:
            _1260 <= _870;
        4:
            _1260 <= f_tx_empty;
        5:
            _1260 <= _874;
        6:
            _1260 <= f_flag6;
        7:
            _1260 <= _892;
        8:
            _1260 <= _897;
        9:
            _1260 <= _900;
        10:
            _1260 <= _903;
        11:
            _1260 <= _906;
        12:
            _1260 <= _911;
        13:
            _1260 <= _914;
        14:
            _1260 <= _925;
        default:
            _1260 <= _928;
        endcase
    end
    assign _1261 = _1260 ^ _1256;
    assign _1248 = _999[57:42];
    assign _1250 = _1248 == _1367;
    assign _1239 = _1185[57:42];
    assign _1240 = { gnd,
                     _1239 };
    assign _1241 = _1240 + _1228;
    always @(posedge _442) begin
        if (_440)
            _1244 <= _1437;
        else
            _1244 <= _1241;
    end
    assign _1245 = _1244 < _1184;
    assign _1246 = ~ _1245;
    assign _1235 = _999[41:26];
    assign _1237 = _1235 == _1482;
    assign _1228 = { _1421,
                     _1227 };
    assign _1186 = _1185[41:26];
    assign _1187 = { gnd,
                     _1186 };
    assign _1229 = _1187 + _1228;
    always @(posedge _442) begin
        if (_440)
            _1232 <= _1437;
        else
            _1232 <= _1229;
    end
    assign _1184 = { gnd,
                     _1181 };
    assign _1233 = _1184 < _1232;
    assign _1234 = ~ _1233;
    assign _1238 = _1234 | _1237;
    assign _1247 = _1238 & _1246;
    assign _1180 = _999[25:24];
    always @* begin
        case (_1180)
        0:
            _1181 <= f_clk0;
        1:
            _1181 <= _528;
        2:
            _1181 <= _531;
        default:
            _1181 <= _531;
        endcase
    end
    assign _1183 = _1181 == _1367;
    assign _1251 = _1183 ? _1250 : _1247;
    assign _1174 = f_changed_all & f_chgmask2;
    assign _1176 = _1174 == _1532;
    assign _1177 = ~ _1176;
    assign _1173 = f_chgmask2 == _1532;
    assign _1178 = _1173 | _1177;
    assign _1167 = _999[7:0];
    assign _1165 = _999[15:8];
    assign _1166 = _492 ^ _1165;
    assign _1168 = _1166 & _1167;
    assign _1170 = _1168 == _1532;
    assign _1171 = f_valid2 & _1170;
    assign _1179 = _1171 & _1178;
    assign _1252 = _1179 & _1251;
    assign _1262 = _1252 & _1261;
    assign _1301 = _1262 & _1300;
    assign _1302 = f_in_eval & _1301;
    assign _1306 = _1302 & _1305;
    assign f_fire2 = _1306 & _1020;
    assign _1310 = f_fire2 ? _1524 : _2966;
    assign _1019 = f_policy == _1523;
    assign f_valid3 = _1005[111:111];
    assign _1009 = f_valid3 ? f_chgmask3 : _1532;
    assign f_valid2 = _999[111:111];
    assign _1003 = f_valid2 ? f_chgmask2 : _1532;
    assign _997 = f_valid1 ? f_chgmask1 : _1532;
    assign _991 = f_valid0 ? f_chgmask0 : _1532;
    assign _992 = f_watch | _991;
    assign _998 = _992 | _997;
    assign _1004 = _998 | _1003;
    assign f_relevant = _1004 | _1009;
    assign _1011 = f_multi_eff & f_relevant;
    assign _1013 = _1011 == _1532;
    assign _1014 = ~ _1013;
    assign f_amb_now = f_in_eval & _1014;
    assign _1016 = ~ f_amb_now;
    assign _1020 = _1016 | _1019;
    assign _983 = f_changed & f_chg_now;
    assign _4118 = f_changed & f_chg_now;
    assign _4119 = _982 | _4118;
    assign _4115 = _469 == _1524;
    assign _4117 = _4115 ? _1532 : _982;
    assign _4114 = _469 == _1523;
    assign _4120 = _4114 ? _4119 : _4117;
    assign _4122 = _2890 ? _1532 : _4120;
    assign _150 = _4122;
    always @(posedge _442) begin
        if (_440)
            _982 <= _1532;
        else
            _982 <= _150;
    end
    assign f_multi_eff = _982 | _983;
    assign _1160 = f_chgmask1 & f_multi_eff;
    assign _1162 = _1160 == _1532;
    assign _1153 = _1105 == _1367;
    assign _1149 = _1105 == _1482;
    assign _1150 = _1149 & _1130;
    assign _1147 = _1041 == _1101;
    assign _1151 = _1147 | _1150;
    assign _1154 = _1040 ? _1153 : _1151;
    assign _962 = 16'b1010110011100001;
    assign _4127 = _963[10:10];
    assign _4126 = _963[12:12];
    assign _4128 = _4126 ^ _4127;
    assign _4125 = _963[13:13];
    assign _4129 = _4125 ^ _4128;
    assign _4124 = _963[15:15];
    assign _4130 = _4124 ^ _4129;
    assign _4123 = _963[14:0];
    assign _4131 = { _4123,
                     _4130 };
    assign _151 = _4131;
    always @(posedge _442) begin
        if (_440)
            _963 <= _962;
        else
            _963 <= _151;
    end
    assign _1144 = _963[3:0];
    assign _1146 = _1144 == _2320;
    assign _1155 = _1146 | _1154;
    assign _1142 = _1105 == _1367;
    assign _1138 = _1105 == _1482;
    assign _1139 = _1138 & _1130;
    assign _1136 = _1041 == _1101;
    assign _1140 = _1136 | _1139;
    assign _1143 = _1040 ? _1142 : _1140;
    assign _1134 = _1092 == _1367;
    assign _1129 = { _1385,
                     f_adjage1 };
    assign _1130 = _1038 < _1129;
    assign _1124 = _1092 == _1482;
    assign _1131 = _1124 & _1130;
    assign _1122 = _1041 == _1089;
    assign _1132 = _1122 | _1131;
    assign _1135 = _1040 ? _1134 : _1132;
    assign _1121 = _993[104:103];
    always @* begin
        case (_1121)
        0:
            _1156 <= vdd;
        1:
            _1156 <= _1135;
        2:
            _1156 <= _1143;
        default:
            _1156 <= _1155;
        endcase
    end
    assign _153 = host_role;
    assign _4132 = _2890 ? _153 : _934;
    assign _154 = _4132;
    always @(posedge _442) begin
        if (_440)
            _934 <= _3768;
        else
            _934 <= _154;
    end
    assign _936 = _934 == _1524;
    assign _1120 = ~ _936;
    assign _1157 = _1120 | _1156;
    assign _4136 = _2575 ? _2812 : _4134;
    assign _4134 = _2541 ? _2812 : _928;
    assign _4137 = _1781 ? _4136 : _4134;
    assign _4139 = _2526 ? _1370 : _4137;
    assign _4141 = _2524 ? _1370 : _4139;
    assign _155 = _4141;
    always @(posedge _442) begin
        if (_440)
            _928 <= _1370;
        else
            _928 <= _155;
    end
    assign _4639 = _4160[7:0];
    assign _4640 = _4639 == _4438;
    assign _4605 = _4160[7:0];
    assign _4606 = _4605 + _4438;
    assign _4607 = { _1532,
                     _4606 };
    assign _4601 = 16'b1010000000000001;
    assign _4599 = _4593[15:1];
    assign _4600 = { _1370,
                     _4599 };
    assign _4602 = _4600 ^ _4601;
    assign _4596 = _4593[15:1];
    assign _4597 = { _1370,
                     _4596 };
    assign _4589 = _4583[15:1];
    assign _4590 = { _1370,
                     _4589 };
    assign _4592 = _4590 ^ _4601;
    assign _4586 = _4583[15:1];
    assign _4587 = { _1370,
                     _4586 };
    assign _4579 = _4573[15:1];
    assign _4580 = { _1370,
                     _4579 };
    assign _4582 = _4580 ^ _4601;
    assign _4576 = _4573[15:1];
    assign _4577 = { _1370,
                     _4576 };
    assign _4569 = _4563[15:1];
    assign _4570 = { _1370,
                     _4569 };
    assign _4572 = _4570 ^ _4601;
    assign _4566 = _4563[15:1];
    assign _4567 = { _1370,
                     _4566 };
    assign _4559 = _4553[15:1];
    assign _4560 = { _1370,
                     _4559 };
    assign _4562 = _4560 ^ _4601;
    assign _4556 = _4553[15:1];
    assign _4557 = { _1370,
                     _4556 };
    assign _4549 = _4543[15:1];
    assign _4550 = { _1370,
                     _4549 };
    assign _4552 = _4550 ^ _4601;
    assign _4546 = _4543[15:1];
    assign _4547 = { _1370,
                     _4546 };
    assign _4539 = _4533[15:1];
    assign _4540 = { _1370,
                     _4539 };
    assign _4542 = _4540 ^ _4601;
    assign _4536 = _4533[15:1];
    assign _4537 = { _1370,
                     _4536 };
    assign _4529 = _4523[15:1];
    assign _4530 = { _1370,
                     _4529 };
    assign _4532 = _4530 ^ _4601;
    assign _4526 = _4523[15:1];
    assign _4527 = { _1370,
                     _4526 };
    assign _4522 = { _1532,
                     _4438 };
    assign _4523 = _4160 ^ _4522;
    assign _4524 = _4523[0:0];
    assign _4533 = _4524 ? _4532 : _4527;
    assign _4534 = _4533[0:0];
    assign _4543 = _4534 ? _4542 : _4537;
    assign _4544 = _4543[0:0];
    assign _4553 = _4544 ? _4552 : _4547;
    assign _4554 = _4553[0:0];
    assign _4563 = _4554 ? _4562 : _4557;
    assign _4564 = _4563[0:0];
    assign _4573 = _4564 ? _4572 : _4567;
    assign _4574 = _4573[0:0];
    assign _4583 = _4574 ? _4582 : _4577;
    assign _4584 = _4583[0:0];
    assign _4593 = _4584 ? _4592 : _4587;
    assign _4594 = _4593[0:0];
    assign _4603 = _4594 ? _4602 : _4597;
    assign _4517 = 8'b00000111;
    assign _4514 = _4509[6:0];
    assign _4516 = { _4514,
                     _1370 };
    assign _4518 = _4516 ^ _4517;
    assign _4511 = _4509[6:0];
    assign _4513 = { _4511,
                     _1370 };
    assign _4504 = _4499[6:0];
    assign _4506 = { _4504,
                     _1370 };
    assign _4508 = _4506 ^ _4517;
    assign _4501 = _4499[6:0];
    assign _4503 = { _4501,
                     _1370 };
    assign _4494 = _4489[6:0];
    assign _4496 = { _4494,
                     _1370 };
    assign _4498 = _4496 ^ _4517;
    assign _4491 = _4489[6:0];
    assign _4493 = { _4491,
                     _1370 };
    assign _4484 = _4479[6:0];
    assign _4486 = { _4484,
                     _1370 };
    assign _4488 = _4486 ^ _4517;
    assign _4481 = _4479[6:0];
    assign _4483 = { _4481,
                     _1370 };
    assign _4474 = _4469[6:0];
    assign _4476 = { _4474,
                     _1370 };
    assign _4478 = _4476 ^ _4517;
    assign _4471 = _4469[6:0];
    assign _4473 = { _4471,
                     _1370 };
    assign _4464 = _4459[6:0];
    assign _4466 = { _4464,
                     _1370 };
    assign _4468 = _4466 ^ _4517;
    assign _4461 = _4459[6:0];
    assign _4463 = { _4461,
                     _1370 };
    assign _4454 = _4449[6:0];
    assign _4456 = { _4454,
                     _1370 };
    assign _4458 = _4456 ^ _4517;
    assign _4451 = _4449[6:0];
    assign _4453 = { _4451,
                     _1370 };
    assign _4444 = _4439[6:0];
    assign _4446 = { _4444,
                     _1370 };
    assign _4448 = _4446 ^ _4517;
    assign _4441 = _4439[6:0];
    assign _4443 = { _4441,
                     _1370 };
    always @(posedge _442) begin
        if (_440)
            _4437 <= _1532;
        else
            _4437 <= _4434;
    end
    assign _4163 = _161[2:2];
    assign _4438 = _4163 ? _4437 : f_eng_d;
    assign _4162 = _4160[7:0];
    assign _4439 = _4162 ^ _4438;
    assign _4440 = _4439[7:7];
    assign _4449 = _4440 ? _4448 : _4443;
    assign _4450 = _4449[7:7];
    assign _4459 = _4450 ? _4458 : _4453;
    assign _4460 = _4459[7:7];
    assign _4469 = _4460 ? _4468 : _4463;
    assign _4470 = _4469[7:7];
    assign _4479 = _4470 ? _4478 : _4473;
    assign _4480 = _4479[7:7];
    assign _4489 = _4480 ? _4488 : _4483;
    assign _4490 = _4489[7:7];
    assign _4499 = _4490 ? _4498 : _4493;
    assign _4500 = _4499[7:7];
    assign _4509 = _4500 ? _4508 : _4503;
    assign _4510 = _4509[7:7];
    assign _4519 = _4510 ? _4518 : _4513;
    assign _4520 = { _1532,
                     _4519 };
    assign _4156 = _4142 == _1524;
    assign _4159 = _4156 ? _1367 : _1482;
    assign _4611 = _4142 == _3768;
    assign _4613 = _4611 ? _1482 : _4159;
    assign _4609 = _4151 ? _4608 : _2432;
    assign _4614 = _4145 ? _4613 : _4609;
    assign _156 = _4614;
    always @(posedge _442) begin
        if (_440)
            _2432 <= _1482;
        else
            _2432 <= _156;
    end
    assign _4630 = _4151 ? _1370 : _4154;
    assign _4626 = f_w_rx_pin[2:2];
    assign _4624 = f_w_rx_op == _3768;
    assign _4625 = _1499 & _4624;
    assign _4627 = _4625 & _4626;
    assign _4622 = _4621 | _306;
    assign _4628 = _4622 | _4627;
    assign _4632 = _4628 ? _2812 : _4630;
    assign _4634 = _4145 ? _1370 : _4632;
    assign _157 = _4634;
    always @(posedge _442) begin
        if (_440)
            _4154 <= _1370;
        else
            _4154 <= _157;
    end
    assign _4160 = _4154 ? _4159 : _2432;
    always @* begin
        case (_4142)
        0:
            _4608 <= _4160;
        1:
            _4608 <= _4520;
        2:
            _4608 <= _4603;
        default:
            _4608 <= _4607;
        endcase
    end
    assign _4638 = _4608 == _1482;
    assign _4636 = _4142 == _2966;
    assign _4641 = _4636 ? _4640 : _4638;
    assign _4147 = f_act_en & _2773;
    always @(posedge _442) begin
        if (_440)
            _4150 <= _1370;
        else
            _4150 <= _4147;
    end
    assign _4146 = _161[2:2];
    assign _4151 = _4146 ? _4150 : f_eng_push;
    assign _4642 = _4151 ? _4641 : _924;
    assign _4142 = _161[1:0];
    assign _4144 = _4142 == _3768;
    assign _4145 = _2890 | _4144;
    assign _4644 = _4145 ? _1370 : _4642;
    assign _158 = _4644;
    always @(posedge _442) begin
        if (_440)
            _924 <= _1370;
        else
            _924 <= _158;
    end
    assign _4651 = _4650 ^ _165;
    assign _4652 = _4651 & _163;
    assign _4654 = _4652 == _1482;
    assign _4645 = ~ _328;
    assign _4655 = _4645 & _4654;
    assign _4657 = _4655 ? _2812 : _921;
    assign _4658 = _1790 ? _4657 : _921;
    assign _4659 = _2575 ? _921 : _4658;
    assign _4660 = _1781 ? _4659 : _921;
    assign _4662 = _2526 ? _1370 : _4660;
    assign _4664 = _2524 ? _1370 : _4662;
    assign _159 = _4664;
    always @(posedge _442) begin
        if (_440)
            _921 <= _1370;
        else
            _921 <= _159;
    end
    assign _161 = host_crc_cfg;
    assign _915 = _161[1:0];
    assign _917 = _915 == _3768;
    assign _918 = ~ _917;
    assign _925 = _918 ? _924 : _921;
    assign _163 = host_lane1_sync_mask;
    assign _165 = host_lane1_sync;
    assign _4702 = g_crc[31:16];
    assign _4703 = _4702 ^ _165;
    assign _4704 = _4703 & _163;
    assign _4706 = _4704 == _1482;
    assign _4677 = _2566 == _4676;
    assign _4678 = ~ _4677;
    assign _4680 = _4671 ? _4679 : g_crc_bad;
    assign _4681 = _1790 ? _4680 : g_crc_bad;
    assign _4682 = _2575 ? g_crc_bad : _4681;
    assign _4683 = _1781 ? _4682 : g_crc_bad;
    assign _4685 = _2526 ? _1370 : _4683;
    assign _166 = _4685;
    always @(posedge _442) begin
        if (_440)
            g_crc_bad <= _1370;
        else
            g_crc_bad <= _166;
    end
    assign _4679 = g_crc_bad | _4678;
    assign _4696 = ~ _4679;
    assign _4694 = 6'b000001;
    assign _4695 = g_left == _4694;
    assign _4697 = _4695 ? _4696 : _914;
    assign _4698 = _4671 ? _4697 : _914;
    assign _4699 = _1790 ? _4698 : _914;
    assign _4700 = _2575 ? _914 : _4699;
    assign _4701 = _1781 ? _4700 : _914;
    assign _4689 = ~ _2524;
    assign _4687 = ~ _2526;
    assign _4686 = g_rx_push & _328;
    assign _4688 = _4686 & _4687;
    assign _4690 = _4688 & _4689;
    assign _167 = _4690;
    always @(posedge _442) begin
        if (_440)
            g_resid_chk <= _1370;
        else
            g_resid_chk <= _167;
    end
    assign _4707 = g_resid_chk ? _4706 : _4701;
    assign _4709 = _2526 ? _1370 : _4707;
    assign _4711 = _2524 ? _1370 : _4709;
    assign _168 = _4711;
    always @(posedge _442) begin
        if (_440)
            _914 <= _1370;
        else
            _914 <= _168;
    end
    assign _4715 = _2514 ? _2812 : _4713;
    assign _4713 = _2480 ? _2812 : _906;
    assign _4716 = _2116 ? _4715 : _4713;
    assign _4718 = _2465 ? _1370 : _4716;
    assign _4720 = _2463 ? _1370 : _4718;
    assign _169 = _4720;
    always @(posedge _442) begin
        if (_440)
            _906 <= _1370;
        else
            _906 <= _169;
    end
    assign _4727 = _4726 ^ _174;
    assign _4728 = _4727 & _172;
    assign _4730 = _4728 == _1482;
    assign _4721 = ~ _384;
    assign _4731 = _4721 & _4730;
    assign _4733 = _4731 ? _2812 : _903;
    assign _4734 = _2125 ? _4733 : _903;
    assign _4735 = _2514 ? _903 : _4734;
    assign _4736 = _2116 ? _4735 : _903;
    assign _4738 = _2465 ? _1370 : _4736;
    assign _4740 = _2463 ? _1370 : _4738;
    assign _170 = _4740;
    always @(posedge _442) begin
        if (_440)
            _903 <= _1370;
        else
            _903 <= _170;
    end
    assign _172 = host_lane0_sync_mask;
    assign _174 = host_lane0_sync;
    assign _4778 = g_crc_0[31:16];
    assign _4779 = _4778 ^ _174;
    assign _4780 = _4779 & _172;
    assign _4782 = _4780 == _1482;
    assign _4753 = _2505 == _4752;
    assign _4754 = ~ _4753;
    assign _4756 = _4747 ? _4755 : g_crc_bad_0;
    assign _4757 = _2125 ? _4756 : g_crc_bad_0;
    assign _4758 = _2514 ? g_crc_bad_0 : _4757;
    assign _4759 = _2116 ? _4758 : g_crc_bad_0;
    assign _4761 = _2465 ? _1370 : _4759;
    assign _175 = _4761;
    always @(posedge _442) begin
        if (_440)
            g_crc_bad_0 <= _1370;
        else
            g_crc_bad_0 <= _175;
    end
    assign _4755 = g_crc_bad_0 | _4754;
    assign _4772 = ~ _4755;
    assign _4771 = g_left_0 == _4694;
    assign _4773 = _4771 ? _4772 : _900;
    assign _4774 = _4747 ? _4773 : _900;
    assign _4775 = _2125 ? _4774 : _900;
    assign _4776 = _2514 ? _900 : _4775;
    assign _4777 = _2116 ? _4776 : _900;
    assign _4765 = ~ _2463;
    assign _4763 = ~ _2465;
    assign _4762 = g_rx_push_0 & _384;
    assign _4764 = _4762 & _4763;
    assign _4766 = _4764 & _4765;
    assign _176 = _4766;
    always @(posedge _442) begin
        if (_440)
            g_resid_chk_0 <= _1370;
        else
            g_resid_chk_0 <= _176;
    end
    assign _4783 = g_resid_chk_0 ? _4782 : _4777;
    assign _4785 = _2465 ? _1370 : _4783;
    assign _4787 = _2463 ? _1370 : _4785;
    assign _177 = _4787;
    always @(posedge _442) begin
        if (_440)
            _900 <= _1370;
        else
            _900 <= _177;
    end
    assign _179 = host_match_addr;
    assign _891 = _179[6:0];
    assign _890 = f_rx_sr[7:1];
    assign _892 = _890 == _891;
    assign _888 = f_rx_sr[7:7];
    assign _886 = f_rx_sr[6:6];
    assign _884 = f_rx_sr[5:5];
    assign _882 = f_rx_sr[4:4];
    assign _880 = f_rx_sr[3:3];
    assign _878 = f_rx_sr[2:2];
    assign _876 = f_rx_sr[1:1];
    assign _875 = f_rx_sr[0:0];
    assign _877 = _875 ^ _876;
    assign _879 = _877 ^ _878;
    assign _881 = _879 ^ _880;
    assign _883 = _881 ^ _882;
    assign _885 = _883 ^ _884;
    assign _887 = _885 ^ _886;
    assign f_flag6 = _887 ^ _888;
    assign _873 = 6'b100000;
    assign _4825 = f_rx_used + _4694;
    assign _4823 = f_rx_used - _4694;
    assign _4826 = _3554 ? _4825 : _4823;
    assign _4819 = f_rx_rc - _4694;
    assign _4820 = _3568 ? _4819 : f_rx_rc;
    assign _4815 = ~ _306;
    assign _4809 = ~ f_eng_push;
    assign _4810 = _4621 & _4809;
    assign _4798 = _4621 & f_eng_push;
    assign _4797 = _4796 | _4621;
    assign _4799 = _2710 ? _4798 : _4797;
    assign _4792 = ~ _2710;
    assign _4793 = _4792 & _4621;
    assign _4800 = f_eng_wait ? _4799 : _4793;
    assign _4789 = ~ f_eng_push;
    assign _4788 = ~ f_eng_wait;
    assign _4790 = _4788 & _4789;
    assign _4791 = _306 | _4790;
    assign _4802 = _4791 ? _1370 : _4800;
    assign _180 = _4802;
    always @(posedge _442) begin
        if (_440)
            _4796 <= _1370;
        else
            _4796 <= _180;
    end
    assign _4811 = _4796 | _4810;
    assign _4808 = f_eng_wait & _2710;
    assign _4812 = _4808 & _4811;
    assign _4805 = ~ f_eng_push;
    assign _4806 = _4805 | _2710;
    assign _4617 = f_w_rx_pin[1:1];
    assign _4615 = ~ f_entry_now;
    assign _4616 = _2683 & _4615;
    assign _4618 = _4616 & _4617;
    always @(posedge _442) begin
        if (_440)
            _4621 <= _1370;
        else
            _4621 <= _4618;
    end
    assign _4803 = ~ f_eng_wait;
    assign _4804 = _4803 & _4621;
    assign _4807 = _4804 & _4806;
    assign _4813 = _4807 | _4812;
    assign _181 = _4813;
    assign _4816 = _181 & _4815;
    assign _4814 = ~ _304;
    assign _4817 = _4814 | _4816;
    assign _4828 = _4817 ? _4827 : _4820;
    always @(posedge _442) begin
        if (_440)
            _4831 <= _1887;
        else
            _4831 <= _4828;
    end
    assign f_rx_rc = _4831;
    assign _3550 = f_rx_rc == _1887;
    assign _3567 = ~ _3550;
    assign _184 = host_rx_pop;
    assign _3568 = _184 & _3567;
    assign _3553 = ~ _306;
    assign _3551 = ~ _874;
    assign _4838 = ~ _4837;
    assign _4834 = f_eng_wait | f_eng_push;
    assign _4832 = _2620 | _2623;
    assign _4833 = _2588 | _4832;
    assign _4835 = _4833 | _4834;
    assign _4839 = _4835 & _4838;
    assign f_rx_push = _4839;
    assign _3552 = f_rx_push & _3551;
    assign _3554 = _3552 & _3553;
    assign _4821 = _3554 ^ _3568;
    assign _4827 = _4821 ? _4826 : f_rx_used;
    assign _4840 = _306 ? _4820 : _4827;
    always @(posedge _442) begin
        if (_440)
            _4843 <= _1887;
        else
            _4843 <= _4840;
    end
    assign f_rx_used = _4843;
    assign _874 = f_rx_used == _873;
    assign _870 = f_rx_sr[0:0];
    assign _4863 = f_tx_sr[7:1];
    assign _4864 = { vdd,
                     _4863 };
    assign _4859 = f_tx_sr[7:4];
    assign _4860 = { _2244,
                     _4859 };
    assign _4856 = f_tx_sr[7:2];
    assign _4857 = { _2966,
                     _4856 };
    assign _4853 = f_tx_sr[7:1];
    assign _4854 = { vdd,
                     _4853 };
    assign _3830 = f_w_rx_pin[1:0];
    assign _3828 = f_w_rx_op == _3768;
    assign _3831 = _3828 ? _3830 : _3768;
    always @* begin
        case (_3831)
        0:
            _4862 <= _4854;
        1:
            _4862 <= _4857;
        2:
            _4862 <= _4860;
        default:
            _4862 <= _1530;
        endcase
    end
    assign _4865 = f_entry_now ? _4864 : _4862;
    assign _4851 = _4434[7:7];
    assign _4850 = _4434[6:6];
    assign _4849 = _4434[5:5];
    assign _4848 = _4434[4:4];
    assign _4847 = _4434[3:3];
    assign _4846 = _4434[2:2];
    assign _4845 = _4434[1:1];
    assign _4844 = _4434[0:0];
    assign _4852 = { _4844,
                     _4845,
                     _4846,
                     _4847,
                     _4848,
                     _4849,
                     _4850,
                     _4851 };
    assign _4434 = f_tx_empty ? _1530 : _4432;
    always @* begin
        case (f_a_tx_op)
        0:
            _4866 <= f_tx_sr;
        1:
            _4866 <= _4434;
        2:
            _4866 <= _4852;
        default:
            _4866 <= _4865;
        endcase
    end
    assign _4867 = f_act_en ? _4866 : f_tx_sr;
    assign _187 = _4867;
    always @(posedge _442) begin
        if (_440)
            f_tx_sr <= _1532;
        else
            f_tx_sr <= _187;
    end
    assign _866 = f_tx_sr[0:0];
    assign _189 = host_cnt_b;
    assign _4880 = _860 + _2613;
    assign _191 = host_cnt_a;
    assign _193 = host_cnt_updown;
    assign _4881 = _193 ? _4880 : _191;
    assign _4878 = _860 - _2613;
    assign _4874 = _2765[30:29];
    assign _4873 = _604[30:29];
    assign _4875 = _1890 ? _4874 : _4873;
    assign _4871 = _1005[99:98];
    assign _4870 = _999[99:98];
    assign _4869 = _993[99:98];
    assign _4868 = _485[99:98];
    always @* begin
        case (f_winner)
        0:
            _4872 <= _4868;
        1:
            _4872 <= _4869;
        2:
            _4872 <= _4870;
        default:
            _4872 <= _4871;
        endcase
    end
    assign _4876 = f_entry_now ? _4875 : _4872;
    always @* begin
        case (_4876)
        0:
            _4882 <= _860;
        1:
            _4882 <= _4878;
        2:
            _4882 <= _4881;
        default:
            _4882 <= _189;
        endcase
    end
    assign _4883 = f_act_en ? _4882 : _860;
    assign _194 = _4883;
    always @(posedge _442) begin
        if (_440)
            _860 <= _1532;
        else
            _860 <= _194;
    end
    assign _862 = _860 == _1532;
    assign f_tx_head_mark = _4431[8:8];
    assign _4890 = ~ f_tx_empty;
    assign _4892 = _4890 & f_tx_head_mark;
    assign _4887 = f_a_tx_op == _1524;
    assign _4885 = f_a_tx_op == _1523;
    assign _4888 = _4885 | _4887;
    assign _4889 = f_act_en & _4888;
    assign _4893 = _4889 ? _4892 : f_tx_last;
    assign _195 = _4893;
    always @(posedge _442) begin
        if (_440)
            f_tx_last <= _1370;
        else
            f_tx_last <= _195;
    end
    assign _1113 = _993[62:62];
    assign _1112 = _1110 == _2320;
    assign _1114 = _1112 & _1113;
    assign _1115 = _1114 & f_tx_last;
    assign _1116 = ~ _1115;
    assign _1110 = _993[61:58];
    always @* begin
        case (_1110)
        0:
            _1117 <= _1116;
        1:
            _1117 <= _862;
        2:
            _1117 <= _866;
        3:
            _1117 <= _870;
        4:
            _1117 <= f_tx_empty;
        5:
            _1117 <= _874;
        6:
            _1117 <= f_flag6;
        7:
            _1117 <= _892;
        8:
            _1117 <= _897;
        9:
            _1117 <= _900;
        10:
            _1117 <= _903;
        11:
            _1117 <= _906;
        12:
            _1117 <= _911;
        13:
            _1117 <= _914;
        14:
            _1117 <= _925;
        default:
            _1117 <= _928;
        endcase
    end
    assign _1118 = _1117 ^ _1113;
    assign _1105 = _993[57:42];
    assign _1107 = _1105 == _1367;
    assign _1096 = _1042[57:42];
    assign _1097 = { gnd,
                     _1096 };
    assign _1098 = _1097 + _1085;
    always @(posedge _442) begin
        if (_440)
            _1101 <= _1437;
        else
            _1101 <= _1098;
    end
    assign _1102 = _1101 < _1041;
    assign _1103 = ~ _1102;
    assign _1092 = _993[41:26];
    assign _1094 = _1092 == _1482;
    assign _1085 = { _1421,
                     _1084 };
    assign _1043 = _1042[41:26];
    assign _1044 = { gnd,
                     _1043 };
    assign _1086 = _1044 + _1085;
    always @(posedge _442) begin
        if (_440)
            _1089 <= _1437;
        else
            _1089 <= _1086;
    end
    assign _1041 = { gnd,
                     _1038 };
    assign _1090 = _1041 < _1089;
    assign _1091 = ~ _1090;
    assign _1095 = _1091 | _1094;
    assign _1104 = _1095 & _1103;
    assign _4916 = { _1385,
                     _4915 };
    assign _4910 = _531 + _6201;
    assign _4906 = _531 == _1367;
    assign _4907 = ~ _4906;
    assign _4908 = f_tick & _4907;
    assign _4911 = _4908 ? _4910 : _531;
    assign _4903 = f_a_rst[2:2];
    assign _4904 = f_act_en & _4903;
    assign _4917 = _4904 ? _4916 : _4911;
    assign _4919 = _2890 ? _1482 : _4917;
    assign _196 = _4919;
    always @(posedge _442) begin
        if (_440)
            _531 <= _1482;
        else
            _531 <= _196;
    end
    assign _1346 = _1316[0:0];
    assign _1348 = _1346 ? _815 : _1378;
    assign _1343 = _1316[1:1];
    assign _1345 = _1343 ? _789 : _1378;
    assign _1349 = _1345 < _1348;
    assign _1350 = _1349 ? _1348 : _1345;
    assign _1338 = _1316[2:2];
    assign _1340 = _1338 ? _761 : _1378;
    assign _1335 = _1316[3:3];
    assign _1337 = _1335 ? _735 : _1378;
    assign _1341 = _1337 < _1340;
    assign _1342 = _1341 ? _1340 : _1337;
    assign _1351 = _1342 < _1350;
    assign _1352 = _1351 ? _1350 : _1342;
    assign _1328 = _1316[4:4];
    assign _1330 = _1328 ? _705 : _1378;
    assign _1325 = _1316[5:5];
    assign _1327 = _1325 ? _679 : _1378;
    assign _1331 = _1327 < _1330;
    assign _1332 = _1331 ? _1330 : _1327;
    assign _1320 = _1316[6:6];
    assign _1322 = _1320 ? _651 : _1378;
    assign _1315 = _581[511:400];
    assign _1316 = _1315[23:16];
    assign _1317 = _1316[7:7];
    assign _1319 = _1317 ? _625 : _1378;
    assign _1323 = _1319 < _1322;
    assign _1324 = _1323 ? _1322 : _1319;
    assign _1333 = _1324 < _1332;
    assign _1334 = _1333 ? _1332 : _1324;
    assign _1353 = _1334 < _1352;
    assign _1354 = _1353 ? _1352 : _1334;
    always @(posedge _442) begin
        if (_440)
            f_adjage3 <= _1378;
        else
            f_adjage3 <= _1354;
    end
    assign _1219 = _1189[0:0];
    assign _1221 = _1219 ? _815 : _1378;
    assign _1216 = _1189[1:1];
    assign _1218 = _1216 ? _789 : _1378;
    assign _1222 = _1218 < _1221;
    assign _1223 = _1222 ? _1221 : _1218;
    assign _1211 = _1189[2:2];
    assign _1213 = _1211 ? _761 : _1378;
    assign _1208 = _1189[3:3];
    assign _1210 = _1208 ? _735 : _1378;
    assign _1214 = _1210 < _1213;
    assign _1215 = _1214 ? _1213 : _1210;
    assign _1224 = _1215 < _1223;
    assign _1225 = _1224 ? _1223 : _1215;
    assign _1201 = _1189[4:4];
    assign _1203 = _1201 ? _705 : _1378;
    assign _1198 = _1189[5:5];
    assign _1200 = _1198 ? _679 : _1378;
    assign _1204 = _1200 < _1203;
    assign _1205 = _1204 ? _1203 : _1200;
    assign _1193 = _1189[6:6];
    assign _1195 = _1193 ? _651 : _1378;
    assign _1185 = _581[399:288];
    assign _1189 = _1185[23:16];
    assign _1190 = _1189[7:7];
    assign _1192 = _1190 ? _625 : _1378;
    assign _1196 = _1192 < _1195;
    assign _1197 = _1196 ? _1195 : _1192;
    assign _1206 = _1197 < _1205;
    assign _1207 = _1206 ? _1205 : _1197;
    assign _1226 = _1207 < _1225;
    assign _1227 = _1226 ? _1225 : _1207;
    always @(posedge _442) begin
        if (_440)
            f_adjage2 <= _1378;
        else
            f_adjage2 <= _1227;
    end
    assign _1076 = _1046[0:0];
    assign _1078 = _1076 ? _815 : _1378;
    assign _1073 = _1046[1:1];
    assign _1075 = _1073 ? _789 : _1378;
    assign _1079 = _1075 < _1078;
    assign _1080 = _1079 ? _1078 : _1075;
    assign _1068 = _1046[2:2];
    assign _1070 = _1068 ? _761 : _1378;
    assign _1065 = _1046[3:3];
    assign _1067 = _1065 ? _735 : _1378;
    assign _1071 = _1067 < _1070;
    assign _1072 = _1071 ? _1070 : _1067;
    assign _1081 = _1072 < _1080;
    assign _1082 = _1081 ? _1080 : _1072;
    assign _1058 = _1046[4:4];
    assign _1060 = _1058 ? _705 : _1378;
    assign _1055 = _1046[5:5];
    assign _1057 = _1055 ? _679 : _1378;
    assign _1061 = _1057 < _1060;
    assign _1062 = _1061 ? _1060 : _1057;
    assign _1050 = _1046[6:6];
    assign _1052 = _1050 ? _651 : _1378;
    assign _1042 = _581[287:176];
    assign _1046 = _1042[23:16];
    assign _1047 = _1046[7:7];
    assign _1049 = _1047 ? _625 : _1378;
    assign _1053 = _1049 < _1052;
    assign _1054 = _1053 ? _1052 : _1049;
    assign _1063 = _1054 < _1062;
    assign _1064 = _1063 ? _1062 : _1054;
    assign _1083 = _1064 < _1082;
    assign _1084 = _1083 ? _1082 : _1064;
    always @(posedge _442) begin
        if (_440)
            f_adjage1 <= _1378;
        else
            f_adjage1 <= _1084;
    end
    assign _813 = { _3768,
                    f_tick };
    assign _810 = f_tage0 + _2515;
    assign _4921 = _469 == _1524;
    assign _4923 = _4921 ? _1378 : f_tage0;
    assign _4920 = _469 == _1523;
    assign _4924 = _4920 ? _814 : _4923;
    assign _197 = _4924;
    always @(posedge _442) begin
        if (_440)
            f_tage0 <= _1378;
        else
            f_tage0 <= _197;
    end
    assign _805 = f_tage0 == _2855;
    assign _806 = ~ _805;
    assign _800 = f_changed[0:0];
    assign _807 = _800 & _806;
    assign _808 = _807 & f_tick;
    assign _811 = _808 ? _810 : f_tage0;
    assign _797 = f_changed[0:0];
    assign _798 = ~ _797;
    assign _796 = f_chg_now[0:0];
    assign _799 = _796 & _798;
    assign _814 = _799 ? _813 : _811;
    assign _793 = f_changed_all[0:0];
    assign _794 = f_in_fetch & _793;
    assign _815 = _794 ? _814 : _1378;
    assign _791 = _586[0:0];
    assign _816 = _791 ? _815 : _1378;
    assign _787 = { _3768,
                    f_tick };
    assign _784 = f_tage1 + _2515;
    assign _4926 = _469 == _1524;
    assign _4928 = _4926 ? _1378 : f_tage1;
    assign _4925 = _469 == _1523;
    assign _4929 = _4925 ? _788 : _4928;
    assign _198 = _4929;
    always @(posedge _442) begin
        if (_440)
            f_tage1 <= _1378;
        else
            f_tage1 <= _198;
    end
    assign _779 = f_tage1 == _2855;
    assign _780 = ~ _779;
    assign _774 = f_changed[1:1];
    assign _781 = _774 & _780;
    assign _782 = _781 & f_tick;
    assign _785 = _782 ? _784 : f_tage1;
    assign _771 = f_changed[1:1];
    assign _772 = ~ _771;
    assign _770 = f_chg_now[1:1];
    assign _773 = _770 & _772;
    assign _788 = _773 ? _787 : _785;
    assign _767 = f_changed_all[1:1];
    assign _768 = f_in_fetch & _767;
    assign _789 = _768 ? _788 : _1378;
    assign _765 = _586[1:1];
    assign _790 = _765 ? _789 : _1378;
    assign _817 = _790 < _816;
    assign _818 = _817 ? _816 : _790;
    assign _759 = { _3768,
                    f_tick };
    assign _756 = f_tage2 + _2515;
    assign _4931 = _469 == _1524;
    assign _4933 = _4931 ? _1378 : f_tage2;
    assign _4930 = _469 == _1523;
    assign _4934 = _4930 ? _760 : _4933;
    assign _199 = _4934;
    always @(posedge _442) begin
        if (_440)
            f_tage2 <= _1378;
        else
            f_tage2 <= _199;
    end
    assign _751 = f_tage2 == _2855;
    assign _752 = ~ _751;
    assign _746 = f_changed[2:2];
    assign _753 = _746 & _752;
    assign _754 = _753 & f_tick;
    assign _757 = _754 ? _756 : f_tage2;
    assign _743 = f_changed[2:2];
    assign _744 = ~ _743;
    assign _742 = f_chg_now[2:2];
    assign _745 = _742 & _744;
    assign _760 = _745 ? _759 : _757;
    assign _739 = f_changed_all[2:2];
    assign _740 = f_in_fetch & _739;
    assign _761 = _740 ? _760 : _1378;
    assign _737 = _586[2:2];
    assign _762 = _737 ? _761 : _1378;
    assign _733 = { _3768,
                    f_tick };
    assign _730 = f_tage3 + _2515;
    assign _4936 = _469 == _1524;
    assign _4938 = _4936 ? _1378 : f_tage3;
    assign _4935 = _469 == _1523;
    assign _4939 = _4935 ? _734 : _4938;
    assign _200 = _4939;
    always @(posedge _442) begin
        if (_440)
            f_tage3 <= _1378;
        else
            f_tage3 <= _200;
    end
    assign _725 = f_tage3 == _2855;
    assign _726 = ~ _725;
    assign _720 = f_changed[3:3];
    assign _727 = _720 & _726;
    assign _728 = _727 & f_tick;
    assign _731 = _728 ? _730 : f_tage3;
    assign _717 = f_changed[3:3];
    assign _718 = ~ _717;
    assign _716 = f_chg_now[3:3];
    assign _719 = _716 & _718;
    assign _734 = _719 ? _733 : _731;
    assign _713 = f_changed_all[3:3];
    assign _714 = f_in_fetch & _713;
    assign _735 = _714 ? _734 : _1378;
    assign _711 = _586[3:3];
    assign _736 = _711 ? _735 : _1378;
    assign _763 = _736 < _762;
    assign _764 = _763 ? _762 : _736;
    assign _819 = _764 < _818;
    assign _820 = _819 ? _818 : _764;
    assign _703 = { _3768,
                    f_tick };
    assign _700 = f_tage4 + _2515;
    assign _4941 = _469 == _1524;
    assign _4943 = _4941 ? _1378 : f_tage4;
    assign _4940 = _469 == _1523;
    assign _4944 = _4940 ? _704 : _4943;
    assign _201 = _4944;
    always @(posedge _442) begin
        if (_440)
            f_tage4 <= _1378;
        else
            f_tage4 <= _201;
    end
    assign _695 = f_tage4 == _2855;
    assign _696 = ~ _695;
    assign _690 = f_changed[4:4];
    assign _697 = _690 & _696;
    assign _698 = _697 & f_tick;
    assign _701 = _698 ? _700 : f_tage4;
    assign _687 = f_changed[4:4];
    assign _688 = ~ _687;
    assign _686 = f_chg_now[4:4];
    assign _689 = _686 & _688;
    assign _704 = _689 ? _703 : _701;
    assign _683 = f_changed_all[4:4];
    assign _684 = f_in_fetch & _683;
    assign _705 = _684 ? _704 : _1378;
    assign _681 = _586[4:4];
    assign _706 = _681 ? _705 : _1378;
    assign _677 = { _3768,
                    f_tick };
    assign _674 = f_tage5 + _2515;
    assign _4946 = _469 == _1524;
    assign _4948 = _4946 ? _1378 : f_tage5;
    assign _4945 = _469 == _1523;
    assign _4949 = _4945 ? _678 : _4948;
    assign _202 = _4949;
    always @(posedge _442) begin
        if (_440)
            f_tage5 <= _1378;
        else
            f_tage5 <= _202;
    end
    assign _669 = f_tage5 == _2855;
    assign _670 = ~ _669;
    assign _664 = f_changed[5:5];
    assign _671 = _664 & _670;
    assign _672 = _671 & f_tick;
    assign _675 = _672 ? _674 : f_tage5;
    assign _661 = f_changed[5:5];
    assign _662 = ~ _661;
    assign _660 = f_chg_now[5:5];
    assign _663 = _660 & _662;
    assign _678 = _663 ? _677 : _675;
    assign _657 = f_changed_all[5:5];
    assign _658 = f_in_fetch & _657;
    assign _679 = _658 ? _678 : _1378;
    assign _655 = _586[5:5];
    assign _680 = _655 ? _679 : _1378;
    assign _707 = _680 < _706;
    assign _708 = _707 ? _706 : _680;
    assign _649 = { _3768,
                    f_tick };
    assign _646 = f_tage6 + _2515;
    assign _4951 = _469 == _1524;
    assign _4953 = _4951 ? _1378 : f_tage6;
    assign _4950 = _469 == _1523;
    assign _4954 = _4950 ? _650 : _4953;
    assign _203 = _4954;
    always @(posedge _442) begin
        if (_440)
            f_tage6 <= _1378;
        else
            f_tage6 <= _203;
    end
    assign _641 = f_tage6 == _2855;
    assign _642 = ~ _641;
    assign _636 = f_changed[6:6];
    assign _643 = _636 & _642;
    assign _644 = _643 & f_tick;
    assign _647 = _644 ? _646 : f_tage6;
    assign _633 = f_changed[6:6];
    assign _634 = ~ _633;
    assign _632 = f_chg_now[6:6];
    assign _635 = _632 & _634;
    assign _650 = _635 ? _649 : _647;
    assign _629 = f_changed_all[6:6];
    assign _630 = f_in_fetch & _629;
    assign _651 = _630 ? _650 : _1378;
    assign _627 = _586[6:6];
    assign _652 = _627 ? _651 : _1378;
    assign _623 = { _3768,
                    f_tick };
    assign _620 = f_tage7 + _2515;
    assign _4956 = _469 == _1524;
    assign _4958 = _4956 ? _1378 : f_tage7;
    assign _4955 = _469 == _1523;
    assign _4959 = _4955 ? _624 : _4958;
    assign _204 = _4959;
    always @(posedge _442) begin
        if (_440)
            f_tage7 <= _1378;
        else
            f_tage7 <= _204;
    end
    assign _601 = f_tage7 == _2855;
    assign _602 = ~ _601;
    assign _596 = f_changed[7:7];
    assign _603 = _596 & _602;
    assign _618 = _603 & f_tick;
    assign _621 = _618 ? _620 : f_tage7;
    assign _593 = f_changed[7:7];
    assign _594 = ~ _593;
    assign _592 = f_chg_now[7:7];
    assign _595 = _592 & _594;
    assign _624 = _595 ? _623 : _621;
    assign _589 = f_changed_all[7:7];
    assign _590 = f_in_fetch & _589;
    assign _625 = _590 ? _624 : _1378;
    assign _4966 = _579[63:0];
    assign _4965 = _483[63:0];
    assign _4967 = _2671 ? _4966 : _4965;
    assign _4964 = _579[127:64];
    assign _4968 = { _4964,
                     _4967 };
    assign _4962 = _541 == _2515;
    assign _4963 = _4962 ? _260 : _483;
    assign _4969 = _544 ? _4968 : _4963;
    assign _4960 = _469 == _1523;
    assign _4970 = _4960 ? _4969 : _483;
    assign _205 = _4970;
    always @(posedge _442) begin
        if (_440)
            _483 <= _473;
        else
            _483 <= _205;
    end
    assign _574 = _541 == _2515;
    assign _575 = f_in_fetch & _574;
    assign _576 = _575 ? _260 : _483;
    assign _580 = _544 ? _579 : _576;
    assign _4971 = _2665[1:0];
    assign _4973 = _4971 == _1523;
    assign _4974 = _551 & _4973;
    assign _4975 = _4974 ? _260 : _571;
    assign _206 = _4975;
    always @(posedge _442) begin
        if (_440)
            _571 <= _473;
        else
            _571 <= _206;
    end
    assign _4978 = _541 == _2484;
    assign _4979 = _4978 ? _260 : _480;
    assign _4980 = _544 ? _571 : _4979;
    assign _4976 = _469 == _1523;
    assign _4981 = _4976 ? _4980 : _480;
    assign _207 = _4981;
    always @(posedge _442) begin
        if (_440)
            _480 <= _473;
        else
            _480 <= _207;
    end
    assign _566 = _541 == _2484;
    assign _567 = f_in_fetch & _566;
    assign _568 = _567 ? _260 : _480;
    assign _572 = _544 ? _571 : _568;
    assign _4982 = _2665[1:0];
    assign _4984 = _4982 == _1524;
    assign _4985 = _551 & _4984;
    assign _4986 = _4985 ? _260 : _563;
    assign _208 = _4986;
    always @(posedge _442) begin
        if (_440)
            _563 <= _473;
        else
            _563 <= _208;
    end
    assign _4989 = _541 == _2861;
    assign _4990 = _4989 ? _260 : _477;
    assign _4991 = _544 ? _563 : _4990;
    assign _4987 = _469 == _1523;
    assign _4992 = _4987 ? _4991 : _477;
    assign _209 = _4992;
    always @(posedge _442) begin
        if (_440)
            _477 <= _473;
        else
            _477 <= _209;
    end
    assign _558 = _541 == _2861;
    assign _559 = f_in_fetch & _558;
    assign _560 = _559 ? _260 : _477;
    assign _564 = _544 ? _563 : _560;
    assign _4993 = _2665[1:0];
    assign _4995 = _4993 == _2966;
    assign _4996 = _551 & _4995;
    assign _4997 = _4996 ? _260 : _554;
    assign _210 = _4997;
    always @(posedge _442) begin
        if (_440)
            _554 <= _473;
        else
            _554 <= _210;
    end
    assign _555 = _551 ? _260 : _554;
    assign _546 = _541 == _2485;
    assign _547 = f_in_fetch & _546;
    assign _548 = _547 ? _260 : _474;
    assign _556 = _544 ? _555 : _548;
    assign _581 = { _556,
                    _564,
                    _572,
                    _580 };
    assign _582 = _581[175:64];
    assign _586 = _582[23:16];
    assign _587 = _586[7:7];
    assign _626 = _587 ? _625 : _1378;
    assign _653 = _626 < _652;
    assign _654 = _653 ? _652 : _626;
    assign _709 = _654 < _708;
    assign _710 = _709 ? _708 : _654;
    assign _821 = _710 < _820;
    assign _822 = _821 ? _820 : _710;
    always @(posedge _442) begin
        if (_440)
            f_adjage0 <= _1378;
        else
            f_adjage0 <= _822;
    end
    always @* begin
        case (f_winner)
        0:
            _4913 <= f_adjage0;
        1:
            _4913 <= f_adjage1;
        2:
            _4913 <= f_adjage2;
        default:
            _4913 <= f_adjage3;
        endcase
    end
    assign _4915 = f_entry_now ? _1378 : _4913;
    assign _6151 = { _1385,
                     _4915 };
    assign _6148 = _528 + _6201;
    assign _6144 = _528 == _1367;
    assign _6145 = ~ _6144;
    assign _615 = 9'b111111111;
    assign _616 = _608 == _615;
    assign _613 = 6'b111111;
    assign _612 = _608[5:0];
    assign _614 = _612 == _613;
    assign _607 = 9'b000000000;
    assign _4998 = 9'b000000001;
    assign _4999 = _608 + _4998;
    assign _5001 = _2890 ? _607 : _4999;
    assign _211 = _5001;
    always @(posedge _442) begin
        if (_440)
            _608 <= _607;
        else
            _608 <= _211;
    end
    assign _609 = _608[2:0];
    assign _611 = _609 == _2855;
    assign _605 = _604[63:62];
    always @* begin
        case (_605)
        0:
            f_tick <= vdd;
        1:
            f_tick <= _611;
        2:
            f_tick <= _614;
        default:
            f_tick <= _616;
        endcase
    end
    assign _6146 = f_tick & _6145;
    assign _6149 = _6146 ? _6148 : _528;
    assign _5007 = _2665 + _2515;
    assign _5008 = _551 ? _5007 : _2665;
    assign _5010 = _4112 ? _1378 : _5008;
    assign _5011 = _5005 ? _1378 : _5010;
    assign _212 = _5011;
    always @(posedge _442) begin
        if (_440)
            _2665 <= _1378;
        else
            _2665 <= _212;
    end
    assign _6136 = _2665[1:0];
    assign _6138 = _6136 == _3768;
    assign _6125 = _1890 & f_fetch_rd;
    assign _2404 = _1895[2:2];
    assign _2405 = ~ _2404;
    assign _2399 = ~ _2389;
    assign _2396 = f_pkt_tx_req1 | _2377;
    assign _2397 = ~ _2396;
    assign _2393 = f_pkt_tx_req0 | _2351;
    assign _2394 = ~ _2393;
    assign _6121 = f_pkt_gh & _5333;
    assign _6119 = f_pkt_g1 & _2377;
    assign _2347 = ~ _2346;
    assign _2342 = ~ _2341;
    assign _6101 = ~ _416;
    assign _6102 = _421 & _6101;
    assign _6103 = _6102 | _2163;
    assign _6106 = _6103 ? _1523 : _1524;
    assign _6094 = ~ _2185;
    assign _6095 = _2177 & _6094;
    assign _6096 = _897 | _6095;
    assign _6097 = _6096 | _6086;
    assign _6099 = _6097 ? _1524 : _6093;
    assign _6080 = g_run_0 + _2515;
    assign _6077 = g_run_0 + _2515;
    assign _6073 = vdd == g_last_0;
    assign _6071 = g_run_0 == _1378;
    assign _6072 = ~ _6071;
    assign _6074 = _6072 & _6073;
    assign _6078 = _6074 ? _6077 : _2515;
    assign _6069 = _398 == _1524;
    assign _6081 = _6069 ? _6080 : _6078;
    assign _6082 = _6081 == _222;
    assign _6063 = g_run_0 + _2515;
    assign _6059 = gnd == g_last_0;
    assign _6057 = g_run_0 == _1378;
    assign _6058 = ~ _6057;
    assign _6060 = _6058 & _6059;
    assign _6064 = _6060 ? _6063 : _2515;
    assign _6055 = _398 == _1524;
    assign _6066 = _6055 ? _1378 : _6064;
    assign _6067 = _6066 == _222;
    assign _6083 = _2505 ? _6082 : _6067;
    assign _6084 = _2119 & _6083;
    assign _6085 = ~ _6084;
    assign _6051 = g_left_0 == _4694;
    assign _6049 = g_left_0 == _1887;
    assign _6052 = _4747 ? _6051 : _6049;
    assign _6044 = g_cnt_0 + _6201;
    assign _6045 = _6044 == _2138;
    assign _6042 = g_cnt_0 == _2138;
    assign _6046 = _2140 ? _6045 : _6042;
    assign _6040 = ~ _2514;
    assign _6041 = _2116 & _6040;
    assign _6047 = _6041 & _6046;
    assign _6053 = _6047 & _6052;
    assign _6086 = _6053 & _6085;
    assign _6088 = _6086 ? _2966 : _6039;
    assign _6090 = _2514 ? _3768 : _6088;
    assign _6036 = _2185 ? _6034 : _2966;
    assign _6030 = _1959 & _1957;
    assign _6032 = _6030 ? _1524 : g_mode_0;
    assign _6034 = _2165 ? _1524 : _6032;
    assign _6037 = _2177 ? _6036 : _6034;
    assign _5042 = _2185 ? _5041 : _5014;
    assign _5043 = _2177 ? _5042 : _5014;
    assign _213 = _5043;
    always @(posedge _442) begin
        if (_440)
            _5014 <= _1370;
        else
            _5014 <= _213;
    end
    assign _5055 = ~ _5041;
    assign _5053 = ~ f_lane0_out;
    assign _5054 = _5041 ? f_lane0_out : _5053;
    always @* begin
        case (_412)
        0:
            _5056 <= _5041;
        1:
            _5056 <= _5054;
        2:
            _5056 <= _5055;
        default:
            _5056 <= _5041;
        endcase
    end
    assign _5057 = _2185 ? _5056 : _2812;
    assign _5058 = _2177 ? _5057 : f_lane0_out;
    assign _5050 = ~ _2176;
    assign _5047 = _412 == _1524;
    assign _5044 = ~ _421;
    assign _5045 = _1937 & _5044;
    assign _5048 = _5045 & _5047;
    assign _5049 = _5048 & _2115;
    assign _5051 = _5049 & _5050;
    assign _5059 = _5051 ? _5014 : _5058;
    assign _5061 = _2480 ? _2812 : _5059;
    assign _5063 = _2160 ? _2812 : _5061;
    assign _5065 = _2465 ? _2812 : _5063;
    assign _5067 = _2463 ? _2812 : _5065;
    assign _214 = _5067;
    always @(posedge _442) begin
        if (_440)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _214;
    end
    assign _2478 = _1950 == f_lane0_out;
    assign _2479 = ~ _2478;
    assign _2472 = _412 == _1524;
    assign _2473 = ~ _2472;
    assign _2469 = ~ _416;
    assign _216 = host_lane0_readback;
    assign _2466 = ~ _421;
    assign _2467 = _1937 & _2466;
    assign _2468 = _2467 & _216;
    assign _2470 = _2468 & _2469;
    assign _2474 = _2470 & _2473;
    assign _2475 = _2474 & _2115;
    assign _2480 = _2475 & _2479;
    assign _6039 = _2480 ? _3768 : _6037;
    assign _2093 = _2087 == _1482;
    assign _2090 = _2008 == _2087;
    assign _2081 = _410[15:2];
    assign _2082 = { _3768,
                     _2081 };
    assign _2078 = _410[15:1];
    assign _2079 = { _1370,
                     _2078 };
    assign _2083 = _2079 + _2082;
    assign _2075 = _410[15:1];
    assign _2076 = { _1370,
                     _2075 };
    assign _2073 = _421 & _1961;
    assign _2084 = _2073 ? _2083 : _2076;
    always @(posedge _442) begin
        if (_440)
            _2087 <= _1482;
        else
            _2087 <= _2084;
    end
    assign _2088 = g_ph_0 == _2087;
    assign _2072 = ~ _2071;
    assign _2089 = _2072 & _2088;
    assign _2064 = ~ g_hoff_0;
    assign _2041 = _2038[17:0];
    assign _2037 = 19'b0000000000000000000;
    assign _2035 = _1975 + _1977;
    always @(posedge _442) begin
        if (_440)
            _2038 <= _2037;
        else
            _2038 <= _2035;
    end
    assign _2039 = _2038[18:18];
    assign _2040 = ~ _2039;
    assign _2042 = { _2040,
                     _2041 };
    assign _2033 = _2025[17:0];
    assign _2031 = _2025[18:18];
    assign _2032 = ~ _2031;
    assign _2034 = { _2032,
                     _2033 };
    assign _2043 = _2034 < _2042;
    assign _2028 = _2025[17:0];
    assign _2023 = ~ _2003;
    assign _2022 = ~ _2021;
    assign _2024 = _2022 & _2023;
    assign _2018 = { gnd,
                     g_ph_0 };
    assign _2011 = g_ph_0 == _1482;
    assign _2012 = { _2011,
                     _2011 };
    assign _2013 = { _2012,
                     _2012 };
    assign _2014 = { _2013,
                     _2013 };
    assign _2015 = { _2014,
                     _2014 };
    assign _2016 = { _2015,
                     _2011 };
    assign _2009 = { gnd,
                     _2008 };
    assign _2017 = _2009 | _2016;
    assign _2002 = ~ _2001;
    assign _6026 = ~ g_hoff_0;
    assign _6023 = _1959 & _1957;
    assign _6024 = _6023 & _1961;
    assign _6025 = _6024 ? _2001 : g_hoff_0;
    assign _2067 = _2051 < g_ph_0;
    assign _2068 = ~ _2067;
    assign _2008 = g_ph_0 - _6201;
    assign _6009 = g_ph_0 + _6201;
    assign _6010 = _2071 ? _6009 : g_ph_0;
    assign _6011 = _2065 ? _2008 : _6010;
    assign _6013 = _1964 ? _1482 : _6011;
    assign _6015 = _6013 + _6201;
    assign _5099 = _5095 == _1437;
    assign _5091 = { gnd,
                     _410 };
    always @(posedge _442) begin
        if (_440)
            _5094 <= _1437;
        else
            _5094 <= _5091;
    end
    assign _5086 = 17'b00000000000000001;
    assign _5085 = { gnd,
                     _410 };
    assign _5087 = _5085 - _5086;
    always @(posedge _442) begin
        if (_440)
            _5090 <= _1437;
        else
            _5090 <= _5087;
    end
    assign _218 = host_lane0_div_frac;
    assign _5103 = { gnd,
                     _218 };
    assign _5105 = _5104[7:0];
    assign _5106 = _5101 ? _5105 : _5076;
    assign _5107 = _5073 ? _5106 : _5076;
    assign _5109 = _2465 ? _1532 : _5107;
    assign _219 = _5109;
    always @(posedge _442) begin
        if (_440)
            _5076 <= _1532;
        else
            _5076 <= _219;
    end
    assign _5102 = { gnd,
                     _5076 };
    assign _5104 = _5102 + _5103;
    assign _5110 = _5104[8:8];
    assign _5111 = _5101 ? _5110 : g_extra;
    assign _5112 = _5073 ? _5111 : g_extra;
    assign _5114 = _2465 ? _1370 : _5112;
    assign _220 = _5114;
    always @(posedge _442) begin
        if (_440)
            g_extra <= _1370;
        else
            g_extra <= _220;
    end
    assign _5095 = g_extra ? _5094 : _5090;
    assign _5081 = { gnd,
                     g_ph_0 };
    assign _5096 = _5081 == _5095;
    assign _5079 = ~ _2071;
    assign _5078 = ~ _2065;
    assign _5080 = _5078 & _5079;
    assign _5097 = _5080 & _5096;
    assign _5100 = _1964 ? _5099 : _5097;
    assign _5077 = ~ _416;
    assign _5101 = _5077 & _5100;
    assign _6017 = _5101 ? _1482 : _6015;
    assign _5072 = ~ _416;
    assign _6006 = ~ _2227;
    assign _5999 = _2346 ? _2812 : _2341;
    assign _2785 = ~ _2784;
    assign _2778 = g_bitpos_0 == _1378;
    assign _222 = host_lane0_stuff_len;
    assign _5988 = g_run_0 + _2515;
    assign _5989 = _2505 ? _5988 : _1378;
    assign _5984 = g_run_0 + _2515;
    assign _5980 = _2505 == g_last_0;
    assign _5978 = g_run_0 == _1378;
    assign _5979 = ~ _5978;
    assign _5981 = _5979 & _5980;
    assign _5985 = _5981 ? _5984 : _2515;
    assign _5976 = _398 == _1524;
    assign _5990 = _5976 ? _5989 : _5985;
    assign _5991 = _2514 ? _5974 : _5990;
    assign _5970 = g_run_0 + _2515;
    assign _5971 = _5041 ? _5970 : _1378;
    assign _5966 = g_run_0 + _2515;
    assign _5962 = _5041 == g_last_0;
    assign _5960 = g_run_0 == _1378;
    assign _5961 = ~ _5960;
    assign _5963 = _5961 & _5962;
    assign _5967 = _5963 ? _5966 : _2515;
    assign _5958 = _398 == _1524;
    assign _5972 = _5958 ? _5971 : _5967;
    assign _5130 = _5129 ? _5127 : g_lim;
    assign _5131 = g_len_cap ? _5130 : g_lim;
    assign _223 = _5131;
    always @(posedge _442) begin
        if (_440)
            g_lim <= _1532;
        else
            g_lim <= _223;
    end
    assign _2137 = { _1532,
                     g_lim };
    assign _225 = host_lane0_frame_bits;
    assign _4725 = g_sr[14:0];
    assign _4726 = { _4725,
                     _2505 };
    assign _5132 = _2125 ? _4726 : g_sr;
    assign _5133 = _2514 ? g_sr : _5132;
    assign _5134 = _2116 ? _5133 : g_sr;
    assign _5136 = _2465 ? _1482 : _5134;
    assign _226 = _5136;
    always @(posedge _442) begin
        if (_440)
            g_sr <= _1482;
        else
            g_sr <= _226;
    end
    assign _5122 = g_sr[3:0];
    assign _228 = host_lane0_len_max;
    assign _5123 = _228 < _5122;
    assign _5124 = _5123 ? _228 : _5122;
    assign _5126 = { _1370,
                     _5124,
                     _1378 };
    assign _5120 = { _3768,
                     _375 };
    assign _5127 = _5120 + _5126;
    assign _5128 = { _1532,
                     _5127 };
    assign _5129 = _5128 < _225;
    assign _5157 = _5129 ? _2812 : g_len_known;
    assign _5143 = g_cnt_0[5:0];
    assign _5144 = _5143 == _382;
    assign _5139 = g_cnt_0[15:6];
    assign _5141 = _5139 == _1382;
    assign _5137 = ~ _384;
    assign _230 = host_lane0_len_en;
    assign _5138 = _230 & _5137;
    assign _5142 = _5138 & _5141;
    assign _5145 = _5142 & _5144;
    assign _5147 = _5145 ? _2812 : g_len_cap;
    assign _5148 = _2140 ? _5147 : g_len_cap;
    assign _5149 = _2125 ? _5148 : g_len_cap;
    assign _5150 = _2514 ? g_len_cap : _5149;
    assign _5151 = _2116 ? _5150 : g_len_cap;
    assign _5153 = g_len_cap ? _1370 : _5151;
    assign _5155 = _2465 ? _1370 : _5153;
    assign _231 = _5155;
    always @(posedge _442) begin
        if (_440)
            g_len_cap <= _1370;
        else
            g_len_cap <= _231;
    end
    assign _5158 = g_len_cap ? _5157 : g_len_known;
    assign _5160 = _2465 ? _1370 : _5158;
    assign _232 = _5160;
    always @(posedge _442) begin
        if (_440)
            g_len_known <= _1370;
        else
            g_len_known <= _232;
    end
    assign _2138 = g_len_known ? _2137 : _225;
    assign _5950 = g_cnt_0 + _6201;
    assign _5951 = _2140 ? _5950 : _5948;
    assign _5952 = _2125 ? _5951 : _5948;
    assign _5925 = _2514 ? _5924 : _2505;
    assign _5038 = _5030[7:7];
    assign _5037 = _5030[6:6];
    assign _5036 = _5030[5:5];
    assign _5035 = _5030[4:4];
    assign _5034 = _5030[3:3];
    assign _5033 = _5030[2:2];
    assign _5032 = _5030[1:1];
    assign _5028 = _5020[7:7];
    assign _5027 = _5020[6:6];
    assign _5026 = _5020[5:5];
    assign _5025 = _5020[4:4];
    assign _5024 = _5020[3:3];
    assign _5023 = _5020[2:2];
    assign _5022 = _5020[1:1];
    assign _5169 = f_pkt_g0 & f_pkt_tx_req0;
    assign _5171 = _5168 ? _1370 : _5169;
    assign _5173 = _5166 ? _1370 : _5171;
    assign _233 = _5173;
    always @(posedge _442) begin
        if (_440)
            _2346 <= _1370;
        else
            _2346 <= _233;
    end
    assign _5177 = _2346 ? _2459 : _5176;
    assign _234 = _5177;
    always @(posedge _442) begin
        if (_440)
            _5176 <= _1532;
        else
            _5176 <= _234;
    end
    assign _235 = _5176;
    assign _5015 = ~ _421;
    assign _5016 = _423 & _5015;
    assign _5017 = _5016 ? _235 : _4432;
    assign _236 = _2341;
    assign _2783 = ~ _236;
    assign _5826 = _370 + _4694;
    assign _5824 = _370 - _4694;
    assign _5827 = _4237 ? _5826 : _5824;
    assign _2590 = _370 == _873;
    assign _4236 = ~ _2590;
    assign _4233 = ~ _368;
    assign _238 = host_tx_push;
    assign _4234 = _238 & _4233;
    assign _5820 = _5426 ? _2620 : _1370;
    assign _2621 = _350 & _364;
    assign _2622 = ~ _2621;
    assign _1863 = ~ g_rx_push;
    assign _1857 = g_bitpos + _2515;
    assign _1852 = ~ _1789;
    assign g_tx_bit = _1842 & _1850;
    assign _1853 = g_tx_bit & _1852;
    assign _1854 = _1853 & g_data_left;
    assign _1855 = _1814 | _1854;
    assign _1858 = _1855 ? _1857 : g_bitpos;
    assign _1860 = _1858 == _1378;
    assign _1861 = ~ _1860;
    assign _1826 = _1825 & _364;
    assign _1862 = _1826 & _1861;
    assign _1864 = _1862 & _1863;
    always @(posedge _442) begin
        if (_440)
            _1867 <= _1370;
        else
            _1867 <= _1864;
    end
    assign _1819 = g_bitpos == _2855;
    assign _1810 = g_cnt[5:0];
    assign _1811 = _1810 < _254;
    assign _1812 = ~ _1811;
    assign _1806 = g_cnt[15:6];
    assign _1808 = _1806 == _1382;
    assign _1809 = ~ _1808;
    assign _1813 = _1809 | _1812;
    assign _5808 = ~ _360;
    assign _5809 = _364 & _5808;
    assign _5810 = _5809 | _1828;
    assign _5813 = _5810 ? _1523 : _1524;
    assign _5801 = ~ _1850;
    assign _5802 = _1842 & _5801;
    assign _5803 = _911 | _5802;
    assign _5804 = _5803 | _5793;
    assign _5806 = _5804 ? _1524 : _5800;
    assign _5787 = g_run + _2515;
    assign _5784 = g_run + _2515;
    assign _5780 = vdd == g_last;
    assign _5778 = g_run == _1378;
    assign _5779 = ~ _5778;
    assign _5781 = _5779 & _5780;
    assign _5785 = _5781 ? _5784 : _2515;
    assign _5776 = _342 == _1524;
    assign _5788 = _5776 ? _5787 : _5785;
    assign _5789 = _5788 == _246;
    assign _5770 = g_run + _2515;
    assign _5766 = gnd == g_last;
    assign _5764 = g_run == _1378;
    assign _5765 = ~ _5764;
    assign _5767 = _5765 & _5766;
    assign _5771 = _5767 ? _5770 : _2515;
    assign _5762 = _342 == _1524;
    assign _5773 = _5762 ? _1378 : _5771;
    assign _5774 = _5773 == _246;
    assign _5790 = _2566 ? _5789 : _5774;
    assign _5791 = _1784 & _5790;
    assign _5792 = ~ _5791;
    assign _5758 = g_left == _4694;
    assign _5756 = g_left == _1887;
    assign _5759 = _4671 ? _5758 : _5756;
    assign _5751 = g_cnt + _6201;
    assign _5752 = _5751 == _1803;
    assign _5749 = g_cnt == _1803;
    assign _5753 = _1805 ? _5752 : _5749;
    assign _5747 = ~ _2575;
    assign _5748 = _1781 & _5747;
    assign _5754 = _5748 & _5753;
    assign _5760 = _5754 & _5759;
    assign _5793 = _5760 & _5792;
    assign _5795 = _5793 ? _2966 : _5746;
    assign _5797 = _2575 ? _3768 : _5795;
    assign _5743 = _1850 ? _5741 : _2966;
    assign _5737 = _1621 & _1619;
    assign _5739 = _5737 ? _1524 : g_mode;
    assign _5741 = _1830 ? _1524 : _5739;
    assign _5744 = _1842 ? _5743 : _5741;
    assign _5208 = _1850 ? _5207 : _5180;
    assign _5209 = _1842 ? _5208 : _5180;
    assign _239 = _5209;
    always @(posedge _442) begin
        if (_440)
            _5180 <= _1370;
        else
            _5180 <= _239;
    end
    assign _5221 = ~ _5207;
    assign _5219 = ~ f_lane1_out;
    assign _5220 = _5207 ? f_lane1_out : _5219;
    always @* begin
        case (_358)
        0:
            _5222 <= _5207;
        1:
            _5222 <= _5220;
        2:
            _5222 <= _5221;
        default:
            _5222 <= _5207;
        endcase
    end
    assign _5223 = _1850 ? _5222 : _2812;
    assign _5224 = _1842 ? _5223 : f_lane1_out;
    assign _5216 = ~ _1841;
    assign _5213 = _358 == _1524;
    assign _5210 = ~ _364;
    assign _5211 = _1599 & _5210;
    assign _5214 = _5211 & _5213;
    assign _5215 = _5214 & _1780;
    assign _5217 = _5215 & _5216;
    assign _5225 = _5217 ? _5180 : _5224;
    assign _5227 = _2541 ? _2812 : _5225;
    assign _5229 = _1825 ? _2812 : _5227;
    assign _5231 = _2526 ? _2812 : _5229;
    assign _5233 = _2524 ? _2812 : _5231;
    assign _240 = _5233;
    always @(posedge _442) begin
        if (_440)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _240;
    end
    assign _2539 = _1612 == f_lane1_out;
    assign _2540 = ~ _2539;
    assign _1758 = _1752 == _1482;
    assign _1755 = _1673 == _1752;
    assign _1746 = _354[15:2];
    assign _1747 = { _3768,
                     _1746 };
    assign _1743 = _354[15:1];
    assign _1744 = { _1370,
                     _1743 };
    assign _1748 = _1744 + _1747;
    assign _1740 = _354[15:1];
    assign _1741 = { _1370,
                     _1740 };
    assign _1738 = _364 & _1623;
    assign _1749 = _1738 ? _1748 : _1741;
    always @(posedge _442) begin
        if (_440)
            _1752 <= _1482;
        else
            _1752 <= _1749;
    end
    assign _1753 = g_ph == _1752;
    assign _1737 = ~ _1736;
    assign _1754 = _1737 & _1753;
    assign _1729 = ~ g_hoff;
    assign _1706 = _1703[17:0];
    assign _1700 = _1637 + _1639;
    always @(posedge _442) begin
        if (_440)
            _1703 <= _2037;
        else
            _1703 <= _1700;
    end
    assign _1704 = _1703[18:18];
    assign _1705 = ~ _1704;
    assign _1707 = { _1705,
                     _1706 };
    assign _1698 = _1690[17:0];
    assign _1696 = _1690[18:18];
    assign _1697 = ~ _1696;
    assign _1699 = { _1697,
                     _1698 };
    assign _1708 = _1699 < _1707;
    assign _1693 = _1690[17:0];
    assign _1688 = ~ _1668;
    assign _1687 = ~ _1686;
    assign _1689 = _1687 & _1688;
    assign _1683 = { gnd,
                     g_ph };
    assign _1676 = g_ph == _1482;
    assign _1677 = { _1676,
                     _1676 };
    assign _1678 = { _1677,
                     _1677 };
    assign _1679 = { _1678,
                     _1678 };
    assign _1680 = { _1679,
                     _1679 };
    assign _1681 = { _1680,
                     _1676 };
    assign _1674 = { gnd,
                     _1673 };
    assign _1682 = _1674 | _1681;
    assign _1667 = ~ _1666;
    assign _5733 = ~ g_hoff;
    assign _5730 = _1621 & _1619;
    assign _5731 = _5730 & _1623;
    assign _5732 = _5731 ? _1666 : g_hoff;
    assign _1732 = _1716 < g_ph;
    assign _1733 = ~ _1732;
    assign _1673 = g_ph - _6201;
    assign _5716 = g_ph + _6201;
    assign _5717 = _1736 ? _5716 : g_ph;
    assign _5718 = _1730 ? _1673 : _5717;
    assign _5720 = _1626 ? _1482 : _5718;
    assign _5722 = _5720 + _6201;
    assign _5265 = _5261 == _1437;
    assign _5257 = { gnd,
                     _354 };
    always @(posedge _442) begin
        if (_440)
            _5260 <= _1437;
        else
            _5260 <= _5257;
    end
    assign _5251 = { gnd,
                     _354 };
    assign _5253 = _5251 - _5086;
    always @(posedge _442) begin
        if (_440)
            _5256 <= _1437;
        else
            _5256 <= _5253;
    end
    assign _242 = host_lane1_div_frac;
    assign _5269 = { gnd,
                     _242 };
    assign _5271 = _5270[7:0];
    assign _5272 = _5267 ? _5271 : _5242;
    assign _5273 = _5239 ? _5272 : _5242;
    assign _5275 = _2526 ? _1532 : _5273;
    assign _243 = _5275;
    always @(posedge _442) begin
        if (_440)
            _5242 <= _1532;
        else
            _5242 <= _243;
    end
    assign _5268 = { gnd,
                     _5242 };
    assign _5270 = _5268 + _5269;
    assign _5276 = _5270[8:8];
    assign _5277 = _5267 ? _5276 : g_extra_0;
    assign _5278 = _5239 ? _5277 : g_extra_0;
    assign _5280 = _2526 ? _1370 : _5278;
    assign _244 = _5280;
    always @(posedge _442) begin
        if (_440)
            g_extra_0 <= _1370;
        else
            g_extra_0 <= _244;
    end
    assign _5261 = g_extra_0 ? _5260 : _5256;
    assign _5247 = { gnd,
                     g_ph };
    assign _5262 = _5247 == _5261;
    assign _5245 = ~ _1736;
    assign _5244 = ~ _1730;
    assign _5246 = _5244 & _5245;
    assign _5263 = _5246 & _5262;
    assign _5266 = _1626 ? _5265 : _5263;
    assign _5243 = ~ _360;
    assign _5267 = _5243 & _5266;
    assign _5724 = _5267 ? _1482 : _5722;
    assign _5238 = ~ _360;
    assign _5713 = ~ _1927;
    assign _5706 = _2372 ? _2812 : _2367;
    assign _2801 = ~ _2800;
    assign _2794 = g_bitpos == _1378;
    assign _246 = host_lane1_stuff_len;
    assign _5695 = g_run + _2515;
    assign _5696 = _2566 ? _5695 : _1378;
    assign _5691 = g_run + _2515;
    assign _5687 = _2566 == g_last;
    assign _5685 = g_run == _1378;
    assign _5686 = ~ _5685;
    assign _5688 = _5686 & _5687;
    assign _5692 = _5688 ? _5691 : _2515;
    assign _5683 = _342 == _1524;
    assign _5697 = _5683 ? _5696 : _5692;
    assign _5698 = _2575 ? _5681 : _5697;
    assign _5677 = g_run + _2515;
    assign _5678 = _5207 ? _5677 : _1378;
    assign _5673 = g_run + _2515;
    assign _5669 = _5207 == g_last;
    assign _5667 = g_run == _1378;
    assign _5668 = ~ _5667;
    assign _5670 = _5668 & _5669;
    assign _5674 = _5670 ? _5673 : _2515;
    assign _5665 = _342 == _1524;
    assign _5679 = _5665 ? _5678 : _5674;
    assign _5296 = _5295 ? _5293 : g_lim_0;
    assign _5297 = g_len_cap_0 ? _5296 : g_lim_0;
    assign _247 = _5297;
    always @(posedge _442) begin
        if (_440)
            g_lim_0 <= _1532;
        else
            g_lim_0 <= _247;
    end
    assign _1802 = { _1532,
                     g_lim_0 };
    assign _249 = host_lane1_frame_bits;
    assign _4649 = g_sr_0[14:0];
    assign _4650 = { _4649,
                     _2566 };
    assign _5298 = _1790 ? _4650 : g_sr_0;
    assign _5299 = _2575 ? g_sr_0 : _5298;
    assign _5300 = _1781 ? _5299 : g_sr_0;
    assign _5302 = _2526 ? _1482 : _5300;
    assign _250 = _5302;
    always @(posedge _442) begin
        if (_440)
            g_sr_0 <= _1482;
        else
            g_sr_0 <= _250;
    end
    assign _5288 = g_sr_0[3:0];
    assign _252 = host_lane1_len_max;
    assign _5289 = _252 < _5288;
    assign _5290 = _5289 ? _252 : _5288;
    assign _5292 = { _1370,
                     _5290,
                     _1378 };
    assign _254 = host_lane1_skip;
    assign _5286 = { _3768,
                     _254 };
    assign _5293 = _5286 + _5292;
    assign _5294 = { _1532,
                     _5293 };
    assign _5295 = _5294 < _249;
    assign _5323 = _5295 ? _2812 : g_len_known_0;
    assign _5309 = g_cnt[5:0];
    assign _5310 = _5309 == _326;
    assign _5305 = g_cnt[15:6];
    assign _5307 = _5305 == _1382;
    assign _5303 = ~ _328;
    assign _256 = host_lane1_len_en;
    assign _5304 = _256 & _5303;
    assign _5308 = _5304 & _5307;
    assign _5311 = _5308 & _5310;
    assign _5313 = _5311 ? _2812 : g_len_cap_0;
    assign _5314 = _1805 ? _5313 : g_len_cap_0;
    assign _5315 = _1790 ? _5314 : g_len_cap_0;
    assign _5316 = _2575 ? g_len_cap_0 : _5315;
    assign _5317 = _1781 ? _5316 : g_len_cap_0;
    assign _5319 = g_len_cap_0 ? _1370 : _5317;
    assign _5321 = _2526 ? _1370 : _5319;
    assign _257 = _5321;
    always @(posedge _442) begin
        if (_440)
            g_len_cap_0 <= _1370;
        else
            g_len_cap_0 <= _257;
    end
    assign _5324 = g_len_cap_0 ? _5323 : g_len_known_0;
    assign _5326 = _2526 ? _1370 : _5324;
    assign _258 = _5326;
    always @(posedge _442) begin
        if (_440)
            g_len_known_0 <= _1370;
        else
            g_len_known_0 <= _258;
    end
    assign _1803 = g_len_known_0 ? _1802 : _249;
    assign _5657 = g_cnt + _6201;
    assign _5658 = _1805 ? _5657 : _5655;
    assign _5659 = _1790 ? _5658 : _5655;
    assign _5632 = _2575 ? _5631 : _2566;
    assign _5204 = _5196[7:7];
    assign _5203 = _5196[6:6];
    assign _5202 = _5196[5:5];
    assign _5201 = _5196[4:4];
    assign _5200 = _5196[3:3];
    assign _5199 = _5196[2:2];
    assign _5198 = _5196[1:1];
    assign _5194 = _5186[7:7];
    assign _5193 = _5186[6:6];
    assign _5192 = _5186[5:5];
    assign _5191 = _5186[4:4];
    assign _5190 = _5186[3:3];
    assign _5189 = _5186[2:2];
    assign _5188 = _5186[1:1];
    assign _2458 = _260[127:120];
    assign _2457 = _260[119:112];
    assign _2456 = _260[111:104];
    assign _2455 = _260[103:96];
    assign _2454 = _260[95:88];
    assign _2453 = _260[87:80];
    assign _2452 = _260[79:72];
    assign _2451 = _260[71:64];
    assign _2450 = _260[63:56];
    assign _2449 = _260[55:48];
    assign _2448 = _260[47:40];
    assign _2447 = _260[39:32];
    assign _2446 = _260[31:24];
    assign _2445 = _260[23:16];
    assign _2444 = _260[15:8];
    assign _260 = ram_rec_rdata;
    assign _2443 = _260[7:0];
    always @* begin
        case (_1909)
        0:
            _2242 <= f_pkt_wa0;
        1:
            _2242 <= f_pkt_wa1;
        2:
            _2242 <= _2241;
        default:
            _2242 <= _2241;
        endcase
    end
    assign _2411 = f_pkt_addr0[11:0];
    assign _5327 = f_pkt_addr0[11:0];
    assign _5328 = f_pkt_acc0 ? _5327 : f_pkt_wa0;
    assign _261 = _5328;
    always @(posedge _442) begin
        if (_440)
            f_pkt_wa0 <= _1539;
        else
            f_pkt_wa0 <= _261;
    end
    assign _2412 = f_pkt_tx_req0 ? _2411 : f_pkt_wa0;
    assign _2408 = f_pkt_addr1[11:0];
    assign _5329 = f_pkt_addr1[11:0];
    assign _5330 = f_pkt_acc1 ? _5329 : f_pkt_wa1;
    assign _262 = _5330;
    always @(posedge _442) begin
        if (_440)
            f_pkt_wa1 <= _1539;
        else
            f_pkt_wa1 <= _262;
    end
    assign _2409 = f_pkt_tx_req1 ? _2408 : f_pkt_wa1;
    assign _1589 = ~ f_sweeping;
    assign _264 = host_pkt_addr;
    assign _1577 = { gnd,
                     _264 };
    assign _1583 = _1577 < _1582;
    assign _1584 = _267 & _1583;
    assign _5334 = ~ _5333;
    assign _5335 = f_pkt_gh & _5334;
    assign _265 = _5335;
    always @(posedge _442) begin
        if (_440)
            _2436 <= _1370;
        else
            _2436 <= _265;
    end
    assign _5341 = _1909 == _1524;
    assign _5342 = f_rmw_go & _5341;
    assign _267 = host_pkt_we;
    assign _5336 = _1590 ? _267 : _5333;
    assign _268 = _5336;
    always @(posedge _442) begin
        if (_440)
            _5333 <= _1370;
        else
            _5333 <= _268;
    end
    assign _5338 = ~ _5333;
    assign _2384 = f_pkt_tx_req1 | _2377;
    assign _2385 = ~ _2384;
    assign _2381 = f_pkt_tx_req0 | _2351;
    assign _2382 = ~ _2381;
    assign _2383 = _2330 & _2382;
    assign _2386 = _2383 & _2385;
    assign f_pkt_gh = _2386 & _2389;
    assign _5339 = f_pkt_gh & _5338;
    assign _5343 = _5339 | _5342;
    assign _5345 = _5343 ? _1370 : _2389;
    assign _5347 = _1590 ? _2812 : _5345;
    assign _5349 = f_spec_we ? _1370 : _5347;
    assign _269 = _5349;
    always @(posedge _442) begin
        if (_440)
            _2389 <= _1370;
        else
            _2389 <= _269;
    end
    assign _5350 = _2389 | _2436;
    assign _270 = _5350;
    assign _1585 = _270 | _1584;
    assign _1586 = _272 & _1585;
    assign _1587 = ~ _1586;
    assign _272 = host_pkt_req;
    assign _1588 = _272 & _1587;
    assign _1590 = _1588 & _1589;
    assign _5351 = _1590 ? _264 : _2241;
    assign _273 = _5351;
    always @(posedge _442) begin
        if (_440)
            _2241 <= _1539;
        else
            _2241 <= _273;
    end
    assign _2410 = f_pkt_g1 ? _2409 : _2241;
    assign _2413 = f_pkt_g0 ? _2412 : _2410;
    assign _2414 = f_rmw_go ? _2242 : _2413;
    assign _5352 = _2414[3:0];
    assign _274 = _5352;
    always @(posedge _442) begin
        if (_440)
            _2442 <= _2320;
        else
            _2442 <= _274;
    end
    always @* begin
        case (_2442)
        0:
            _2459 <= _2443;
        1:
            _2459 <= _2444;
        2:
            _2459 <= _2445;
        3:
            _2459 <= _2446;
        4:
            _2459 <= _2447;
        5:
            _2459 <= _2448;
        6:
            _2459 <= _2449;
        7:
            _2459 <= _2450;
        8:
            _2459 <= _2451;
        9:
            _2459 <= _2452;
        10:
            _2459 <= _2453;
        11:
            _2459 <= _2454;
        12:
            _2459 <= _2455;
        13:
            _2459 <= _2456;
        14:
            _2459 <= _2457;
        default:
            _2459 <= _2458;
        endcase
    end
    assign _2376 = _350 & _364;
    assign _2377 = _2376 & f_pkt_wv1;
    assign _1925 = f_pkt_addr1 < _1582;
    assign _1926 = ~ _1925;
    assign _1920 = { gnd,
                     _1917 };
    assign _276 = host_pkt1_start;
    assign _1919 = { gnd,
                     _276 };
    assign f_pkt_addr1 = _1919 + _1920;
    assign _1922 = f_pkt_addr1[12:12];
    assign _1923 = ~ _1922;
    assign _278 = host_pkt1_len;
    assign _5365 = 12'b000000000001;
    assign _5366 = _1917 + _5365;
    assign _5363 = _1917 + _5365;
    assign _5361 = f_pkt_g1 & f_pkt_tx_req1;
    assign _5364 = _5361 ? _5363 : _1917;
    assign _1911 = _1909 == _1523;
    assign f_pkt_wr1 = f_rmw_go & _1911;
    assign _5354 = f_pkt_wr1 ? _1370 : f_pkt_wv1;
    assign _5356 = f_pkt_acc1 ? _2812 : _5354;
    assign _5358 = f_spec_we ? _1370 : _5356;
    assign _279 = _5358;
    always @(posedge _442) begin
        if (_440)
            f_pkt_wv1 <= _1370;
        else
            f_pkt_wv1 <= _279;
    end
    assign _1874 = ~ f_pkt_wv1;
    assign _1913 = _1874 | f_pkt_wr1;
    assign _1869 = _350 & _364;
    assign f_pkt_push1 = _1868 & _1869;
    assign _1914 = f_pkt_push1 & _1913;
    assign f_pkt_acc1 = _1914 & _1927;
    assign _5367 = f_pkt_acc1 ? _5366 : _5364;
    assign _5369 = _5360 ? _1539 : _5367;
    assign _280 = _5369;
    always @(posedge _442) begin
        if (_440)
            _1917 <= _1539;
        else
            _1917 <= _280;
    end
    assign _1918 = _1917 < _278;
    assign _1924 = _1918 & _1923;
    assign _1927 = _1924 & _1926;
    assign _2373 = ~ _2372;
    assign _2368 = ~ _2367;
    assign _2363 = _1621 | _1599;
    assign _5377 = _5360 ? _2812 : _2361;
    assign _5379 = _5375 ? _1370 : _5377;
    assign _281 = _5379;
    always @(posedge _442) begin
        if (_440)
            _2361 <= _1370;
        else
            _2361 <= _281;
    end
    assign _2357 = ~ _364;
    assign _2358 = _350 & _2357;
    assign _2362 = _2358 & _2361;
    assign _2364 = _2362 & _2363;
    assign _2369 = _2364 & _2368;
    assign _2374 = _2369 & _2373;
    assign f_pkt_tx_req1 = _2374 & _1927;
    assign _2378 = f_pkt_tx_req1 | _2377;
    assign _5403 = f_pkt_wr0 ? _1370 : f_pkt_wv0;
    assign _1579 = 7'b1000000;
    assign _5383 = _1579 < _283;
    assign _283 = host_spec_locs;
    assign _5381 = _283 == _1519;
    assign _5384 = _5381 | _5383;
    assign _5386 = _5384 ? _1579 : _283;
    assign _5387 = f_spec_we ? _5386 : _1580;
    assign _284 = _5387;
    always @(posedge _442) begin
        if (_440)
            _1580 <= _1579;
        else
            _1580 <= _284;
    end
    assign _1582 = { _1580,
                     _1887 };
    assign _2225 = f_pkt_addr0 < _1582;
    assign _2226 = ~ _2225;
    assign _2220 = { gnd,
                     _2217 };
    assign _286 = host_pkt0_start;
    assign _2219 = { gnd,
                     _286 };
    assign f_pkt_addr0 = _2219 + _2220;
    assign _2222 = f_pkt_addr0[12:12];
    assign _2223 = ~ _2222;
    assign _288 = host_pkt0_len;
    assign _5393 = _2217 + _5365;
    assign _5390 = _2217 + _5365;
    assign _5388 = f_pkt_g0 & f_pkt_tx_req0;
    assign _5391 = _5388 ? _5390 : _2217;
    assign _5394 = f_pkt_acc0 ? _5393 : _5391;
    assign _5396 = _5168 ? _1539 : _5394;
    assign _289 = _5396;
    always @(posedge _442) begin
        if (_440)
            _2217 <= _1539;
        else
            _2217 <= _289;
    end
    assign _2218 = _2217 < _288;
    assign _2224 = _2218 & _2223;
    assign _2227 = _2224 & _2226;
    assign _5399 = f_pkt_g1 ? _1523 : _1524;
    assign _5401 = f_pkt_g0 ? _3768 : _5399;
    assign _290 = _5401;
    always @(posedge _442) begin
        if (_440)
            _1909 <= _3768;
        else
            _1909 <= _290;
    end
    assign _2211 = _1909 == _3768;
    assign _1905 = ~ _1904;
    assign f_rmw_go = _1877 & _1905;
    assign f_pkt_wr0 = f_rmw_go & _2211;
    assign _2209 = ~ f_pkt_wv0;
    assign _2213 = _2209 | f_pkt_wr0;
    assign _2204 = _423 & _421;
    assign f_pkt_push0 = _2203 & _2204;
    assign _2214 = f_pkt_push0 & _2213;
    assign f_pkt_acc0 = _2214 & _2227;
    assign _5405 = f_pkt_acc0 ? _2812 : _5403;
    assign _5407 = f_spec_we ? _1370 : _5405;
    assign _291 = _5407;
    always @(posedge _442) begin
        if (_440)
            f_pkt_wv0 <= _1370;
        else
            f_pkt_wv0 <= _291;
    end
    assign _2350 = _423 & _421;
    assign _2351 = _2350 & f_pkt_wv0;
    assign _2354 = f_pkt_tx_req0 | _2351;
    assign _2355 = ~ _2354;
    assign _2356 = _2330 & _2355;
    assign f_pkt_g1 = _2356 & _2378;
    assign _5408 = f_pkt_g1 & f_pkt_tx_req1;
    assign _5410 = _5360 ? _1370 : _5408;
    assign _5412 = _5375 ? _1370 : _5410;
    assign _292 = _5412;
    always @(posedge _442) begin
        if (_440)
            _2372 <= _1370;
        else
            _2372 <= _292;
    end
    assign _5416 = _2372 ? _2459 : _5415;
    assign _293 = _5416;
    always @(posedge _442) begin
        if (_440)
            _5415 <= _1532;
        else
            _5415 <= _293;
    end
    assign _294 = _5415;
    assign _4428 = _4240 == _3760;
    assign _4429 = _4237 & _4428;
    always @(posedge _442) begin
        if (_440)
            _4430 <= _607;
        else
            if (_4429)
                _4430 <= _4230;
    end
    assign _4422 = _4240 == _3754;
    assign _4423 = _4237 & _4422;
    always @(posedge _442) begin
        if (_440)
            _4424 <= _607;
        else
            if (_4423)
                _4424 <= _4230;
    end
    assign _4416 = _4240 == _3748;
    assign _4417 = _4237 & _4416;
    always @(posedge _442) begin
        if (_440)
            _4418 <= _607;
        else
            if (_4417)
                _4418 <= _4230;
    end
    assign _4410 = _4240 == _3742;
    assign _4411 = _4237 & _4410;
    always @(posedge _442) begin
        if (_440)
            _4412 <= _607;
        else
            if (_4411)
                _4412 <= _4230;
    end
    assign _4404 = _4240 == _3736;
    assign _4405 = _4237 & _4404;
    always @(posedge _442) begin
        if (_440)
            _4406 <= _607;
        else
            if (_4405)
                _4406 <= _4230;
    end
    assign _4398 = _4240 == _3730;
    assign _4399 = _4237 & _4398;
    always @(posedge _442) begin
        if (_440)
            _4400 <= _607;
        else
            if (_4399)
                _4400 <= _4230;
    end
    assign _4392 = _4240 == _3724;
    assign _4393 = _4237 & _4392;
    always @(posedge _442) begin
        if (_440)
            _4394 <= _607;
        else
            if (_4393)
                _4394 <= _4230;
    end
    assign _4386 = _4240 == _3718;
    assign _4387 = _4237 & _4386;
    always @(posedge _442) begin
        if (_440)
            _4388 <= _607;
        else
            if (_4387)
                _4388 <= _4230;
    end
    assign _4380 = _4240 == _3712;
    assign _4381 = _4237 & _4380;
    always @(posedge _442) begin
        if (_440)
            _4382 <= _607;
        else
            if (_4381)
                _4382 <= _4230;
    end
    assign _4374 = _4240 == _3706;
    assign _4375 = _4237 & _4374;
    always @(posedge _442) begin
        if (_440)
            _4376 <= _607;
        else
            if (_4375)
                _4376 <= _4230;
    end
    assign _4368 = _4240 == _3700;
    assign _4369 = _4237 & _4368;
    always @(posedge _442) begin
        if (_440)
            _4370 <= _607;
        else
            if (_4369)
                _4370 <= _4230;
    end
    assign _4362 = _4240 == _3694;
    assign _4363 = _4237 & _4362;
    always @(posedge _442) begin
        if (_440)
            _4364 <= _607;
        else
            if (_4363)
                _4364 <= _4230;
    end
    assign _4356 = _4240 == _3688;
    assign _4357 = _4237 & _4356;
    always @(posedge _442) begin
        if (_440)
            _4358 <= _607;
        else
            if (_4357)
                _4358 <= _4230;
    end
    assign _4350 = _4240 == _3682;
    assign _4351 = _4237 & _4350;
    always @(posedge _442) begin
        if (_440)
            _4352 <= _607;
        else
            if (_4351)
                _4352 <= _4230;
    end
    assign _4344 = _4240 == _3676;
    assign _4345 = _4237 & _4344;
    always @(posedge _442) begin
        if (_440)
            _4346 <= _607;
        else
            if (_4345)
                _4346 <= _4230;
    end
    assign _4338 = _4240 == _3670;
    assign _4339 = _4237 & _4338;
    always @(posedge _442) begin
        if (_440)
            _4340 <= _607;
        else
            if (_4339)
                _4340 <= _4230;
    end
    assign _4332 = _4240 == _3664;
    assign _4333 = _4237 & _4332;
    always @(posedge _442) begin
        if (_440)
            _4334 <= _607;
        else
            if (_4333)
                _4334 <= _4230;
    end
    assign _4326 = _4240 == _3658;
    assign _4327 = _4237 & _4326;
    always @(posedge _442) begin
        if (_440)
            _4328 <= _607;
        else
            if (_4327)
                _4328 <= _4230;
    end
    assign _4320 = _4240 == _3652;
    assign _4321 = _4237 & _4320;
    always @(posedge _442) begin
        if (_440)
            _4322 <= _607;
        else
            if (_4321)
                _4322 <= _4230;
    end
    assign _4314 = _4240 == _3646;
    assign _4315 = _4237 & _4314;
    always @(posedge _442) begin
        if (_440)
            _4316 <= _607;
        else
            if (_4315)
                _4316 <= _4230;
    end
    assign _4308 = _4240 == _3640;
    assign _4309 = _4237 & _4308;
    always @(posedge _442) begin
        if (_440)
            _4310 <= _607;
        else
            if (_4309)
                _4310 <= _4230;
    end
    assign _4302 = _4240 == _3634;
    assign _4303 = _4237 & _4302;
    always @(posedge _442) begin
        if (_440)
            _4304 <= _607;
        else
            if (_4303)
                _4304 <= _4230;
    end
    assign _4296 = _4240 == _3628;
    assign _4297 = _4237 & _4296;
    always @(posedge _442) begin
        if (_440)
            _4298 <= _607;
        else
            if (_4297)
                _4298 <= _4230;
    end
    assign _4290 = _4240 == _3622;
    assign _4291 = _4237 & _4290;
    always @(posedge _442) begin
        if (_440)
            _4292 <= _607;
        else
            if (_4291)
                _4292 <= _4230;
    end
    assign _4284 = _4240 == _3616;
    assign _4285 = _4237 & _4284;
    always @(posedge _442) begin
        if (_440)
            _4286 <= _607;
        else
            if (_4285)
                _4286 <= _4230;
    end
    assign _4278 = _4240 == _3610;
    assign _4279 = _4237 & _4278;
    always @(posedge _442) begin
        if (_440)
            _4280 <= _607;
        else
            if (_4279)
                _4280 <= _4230;
    end
    assign _4272 = _4240 == _3604;
    assign _4273 = _4237 & _4272;
    always @(posedge _442) begin
        if (_440)
            _4274 <= _607;
        else
            if (_4273)
                _4274 <= _4230;
    end
    assign _4266 = _4240 == _3598;
    assign _4267 = _4237 & _4266;
    always @(posedge _442) begin
        if (_440)
            _4268 <= _607;
        else
            if (_4267)
                _4268 <= _4230;
    end
    assign _4260 = _4240 == _3592;
    assign _4261 = _4237 & _4260;
    always @(posedge _442) begin
        if (_440)
            _4262 <= _607;
        else
            if (_4261)
                _4262 <= _4230;
    end
    assign _4254 = _4240 == _3586;
    assign _4255 = _4237 & _4254;
    always @(posedge _442) begin
        if (_440)
            _4256 <= _607;
        else
            if (_4255)
                _4256 <= _4230;
    end
    assign _4248 = _4240 == _2979;
    assign _4249 = _4237 & _4248;
    always @(posedge _442) begin
        if (_440)
            _4250 <= _607;
        else
            if (_4249)
                _4250 <= _4230;
    end
    assign _5418 = _4240 + _2979;
    assign _5419 = _4237 ? _5418 : _4240;
    assign _295 = _5419;
    always @(posedge _442) begin
        if (_440)
            _4240 <= _2977;
        else
            _4240 <= _295;
    end
    assign _4242 = _4240 == _2977;
    assign _4243 = _4237 & _4242;
    assign _5426 = _2620 & _2623;
    assign _5427 = _5426 ? g_byte : _5424;
    assign _5425 = _5421 ? g_byte : _5424;
    assign _5428 = _2627 ? _5427 : _5425;
    assign _296 = _5428;
    always @(posedge _442) begin
        if (_440)
            _5424 <= _1532;
        else
            _5424 <= _296;
    end
    assign _5529 = _2620 ? _5424 : g_byte;
    assign _5436 = _5435 ? f_eng_d : _5433;
    assign _5434 = _5430 ? f_eng_d : _5433;
    assign _5437 = _2710 ? _5436 : _5434;
    assign _5438 = _306 ? _5433 : _5437;
    assign _297 = _5438;
    always @(posedge _442) begin
        if (_440)
            _5433 <= _1532;
        else
            _5433 <= _297;
    end
    assign _4216 = f_rx_sr[0:0];
    assign _4218 = { _4216,
                     _1519 };
    assign _4214 = f_rx_sr[7:7];
    assign _4215 = { _1519,
                     _4214 };
    assign _4219 = f_rx_msb ? _4218 : _4215;
    assign _4209 = f_rx_sr[1:0];
    assign _4211 = { _4209,
                     _1887 };
    assign _4207 = f_rx_sr[7:6];
    assign _4208 = { _1887,
                     _4207 };
    assign _4212 = f_rx_msb ? _4211 : _4208;
    assign _4202 = f_rx_sr[2:0];
    assign _4204 = { _4202,
                     _2977 };
    assign _4200 = f_rx_sr[7:5];
    assign _4201 = { _2977,
                     _4200 };
    assign _4205 = f_rx_msb ? _4204 : _4201;
    assign _4195 = f_rx_sr[3:0];
    assign _4197 = { _4195,
                     _2320 };
    assign _4193 = f_rx_sr[7:4];
    assign _4194 = { _2320,
                     _4193 };
    assign _4198 = f_rx_msb ? _4197 : _4194;
    assign _4188 = f_rx_sr[4:0];
    assign _4190 = { _4188,
                     _1378 };
    assign _4186 = f_rx_sr[7:3];
    assign _4187 = { _1378,
                     _4186 };
    assign _4191 = f_rx_msb ? _4190 : _4187;
    assign _4181 = f_rx_sr[5:0];
    assign _4183 = { _4181,
                     _3768 };
    assign _4179 = f_rx_sr[7:2];
    assign _4180 = { _3768,
                     _4179 };
    assign _4184 = f_rx_msb ? _4183 : _4180;
    assign _4174 = f_rx_sr[6:0];
    assign _4176 = { _4174,
                     _1370 };
    assign _4172 = f_rx_sr[7:1];
    assign _4173 = { _1370,
                     _4172 };
    assign _4177 = f_rx_msb ? _4176 : _4173;
    assign _5442 = f_a_rx_op == _1524;
    assign _5444 = _5442 ? _2812 : f_rx_msb;
    assign _5440 = f_a_rx_op == _1523;
    assign _5446 = _5440 ? _1370 : _5444;
    assign _5447 = f_act_en ? _5446 : f_rx_msb;
    assign _298 = _5447;
    always @(posedge _442) begin
        if (_440)
            f_rx_msb <= _1370;
        else
            f_rx_msb <= _298;
    end
    assign _4170 = f_rx_msb ? f_rx_sr : f_rx_sr;
    assign _4165 = _2280 - f_rx_n;
    assign _4166 = _4165[2:0];
    always @* begin
        case (_4166)
        0:
            _4220 <= _4170;
        1:
            _4220 <= _4177;
        2:
            _4220 <= _4184;
        3:
            _4220 <= _4191;
        4:
            _4220 <= _4198;
        5:
            _4220 <= _4205;
        6:
            _4220 <= _4212;
        default:
            _4220 <= _4219;
        endcase
    end
    assign _5491 = _5473[3:0];
    assign _5490 = f_rx_sr[3:0];
    assign _5492 = { _5490,
                     _5491 };
    assign _5488 = _5473[1:0];
    assign _5487 = f_rx_sr[5:0];
    assign _5489 = { _5487,
                     _5488 };
    assign _5485 = _5473[0:0];
    assign _5484 = f_rx_sr[6:0];
    assign _5486 = { _5484,
                     _5485 };
    always @* begin
        case (_5452)
        0:
            _5493 <= _5486;
        1:
            _5493 <= _5489;
        2:
            _5493 <= _5492;
        default:
            _5493 <= _5473;
        endcase
    end
    assign _5481 = f_rx_sr[7:4];
    assign _5480 = _5473[3:0];
    assign _5482 = { _5480,
                     _5481 };
    assign _5478 = f_rx_sr[7:2];
    assign _5477 = _5473[1:0];
    assign _5479 = { _5477,
                     _5478 };
    assign _5475 = f_rx_sr[7:1];
    always @* begin
        case (_5452)
        0:
            _5472 <= _2613;
        1:
            _5472 <= _3833;
        2:
            _5472 <= _3834;
        default:
            _5472 <= _1530;
        endcase
    end
    assign _5465 = _5463[7:4];
    assign _5466 = { _2320,
                     _5465 };
    assign _5461 = _5459[7:2];
    assign _5462 = { _3768,
                     _5461 };
    assign _5457 = _492[7:1];
    assign _5458 = { _1370,
                     _5457 };
    assign _5455 = f_w_rx_pin[0:0];
    assign _5459 = _5455 ? _5458 : _492;
    assign _5454 = f_w_rx_pin[1:1];
    assign _5463 = _5454 ? _5462 : _5459;
    assign _5453 = f_w_rx_pin[2:2];
    assign _5467 = _5453 ? _5466 : _5463;
    assign _5473 = _5467 & _5472;
    assign _5474 = _5473[0:0];
    assign _5476 = { _5474,
                     _5475 };
    always @* begin
        case (_5452)
        0:
            _5483 <= _5476;
        1:
            _5483 <= _5479;
        2:
            _5483 <= _5482;
        default:
            _5483 <= _5473;
        endcase
    end
    always @* begin
        case (f_a_rx_op)
        0:
            _5494 <= f_rx_sr;
        1:
            _5494 <= _5483;
        2:
            _5494 <= _5493;
        default:
            _5494 <= f_rx_sr;
        endcase
    end
    assign _5495 = f_act_en ? _5494 : f_rx_sr;
    assign _299 = _5495;
    always @(posedge _442) begin
        if (_440)
            f_rx_sr <= _1532;
        else
            f_rx_sr <= _299;
    end
    assign _4221 = f_partial ? _4220 : f_rx_sr;
    always @(posedge _442) begin
        if (_440)
            f_eng_d <= _1532;
        else
            f_eng_d <= _4221;
    end
    assign _5435 = f_eng_wait & f_eng_push;
    assign _5524 = _5435 ? f_eng_wait : _1370;
    assign _5429 = ~ f_eng_wait;
    assign _5430 = _5429 & f_eng_push;
    assign _5522 = _5430 ? _2812 : f_eng_wait;
    assign _5511 = _5509[3:0];
    assign _5451 = _301[4:3];
    assign _301 = host_rx_group;
    assign _5448 = _301[2:0];
    assign _5449 = f_w_rx_pin == _5448;
    assign _5452 = _5449 ? _5451 : _3768;
    always @* begin
        case (_5452)
        0:
            _5508 <= _2979;
        1:
            _5508 <= _3586;
        2:
            _5508 <= _3598;
        default:
            _5508 <= _3622;
        endcase
    end
    assign _5503 = { gnd,
                     f_rx_n };
    assign _5509 = _5503 + _5508;
    assign _5510 = _3622 < _5509;
    assign _5513 = _5510 ? _2280 : _5511;
    assign _5499 = f_a_rx_op == _2966;
    assign _5501 = _5499 ? _2320 : f_rx_n;
    assign _5497 = f_a_rx_op == _1524;
    assign _5514 = _5497 ? _5513 : _5501;
    assign _5496 = f_a_rx_op == _1523;
    assign _5515 = _5496 ? _5513 : _5514;
    assign _5516 = f_act_en ? _5515 : f_rx_n;
    assign _302 = _5516;
    always @(posedge _442) begin
        if (_440)
            f_rx_n <= _2320;
        else
            f_rx_n <= _302;
    end
    assign _2697 = f_rx_n == _2320;
    assign _2698 = ~ _2697;
    assign _2688 = _1005[102:100];
    assign _2687 = _999[102:100];
    assign _2686 = _993[102:100];
    assign _2685 = _485[102:100];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_pin <= _2685;
        1:
            f_w_rx_pin <= _2686;
        2:
            f_w_rx_pin <= _2687;
        default:
            f_w_rx_pin <= _2688;
        endcase
    end
    assign _2690 = f_w_rx_pin[0:0];
    assign _2684 = ~ f_entry_now;
    assign f_partial = _2684 & _2690;
    assign _2692 = ~ f_partial;
    assign _2699 = _2692 | _2698;
    assign _2677 = _1005[97:96];
    assign _2676 = _999[97:96];
    assign _2675 = _993[97:96];
    assign _2674 = _485[97:96];
    always @* begin
        case (f_winner)
        0:
            f_w_rx_op <= _2674;
        1:
            f_w_rx_op <= _2675;
        2:
            f_w_rx_op <= _2676;
        default:
            f_w_rx_op <= _2677;
        endcase
    end
    assign f_a_rx_op = f_entry_now ? _3768 : f_w_rx_op;
    assign _2682 = f_a_rx_op == _2966;
    assign _2683 = f_act_en & _2682;
    assign _2700 = _2683 & _2699;
    always @(posedge _442) begin
        if (_440)
            f_eng_push <= _1370;
        else
            f_eng_push <= _2700;
    end
    assign _2709 = f_eng_wait | f_eng_push;
    assign _2706 = _2620 | _2623;
    assign _2707 = ~ _2706;
    assign _2705 = ~ _2588;
    assign _2708 = _2705 & _2707;
    assign _2710 = _2708 & _2709;
    assign _5525 = _2710 ? _5524 : _5522;
    assign _304 = host_rx_commit;
    always @(posedge _442) begin
        if (_440)
            _5519 <= _1370;
        else
            _5519 <= f_viol_now;
    end
    assign _305 = _5519;
    assign _5520 = _305 & _304;
    assign _306 = _5520;
    assign _5527 = _306 ? _1370 : _5525;
    assign _307 = _5527;
    always @(posedge _442) begin
        if (_440)
            f_eng_wait <= _1370;
        else
            f_eng_wait <= _307;
    end
    assign _5528 = f_eng_wait ? _5433 : f_eng_d;
    assign _5530 = _2627 ? _5529 : _5528;
    assign _5531 = _2588 ? g_byte_0 : _5530;
    assign _308 = _5531;
    assign _309 = _308;
    assign _4229 = { gnd,
                     _309 };
    assign _311 = host_tx_data;
    assign _313 = host_tx_mark;
    assign _4228 = { _313,
                     _311 };
    assign _4230 = _369 ? _4229 : _4228;
    always @(posedge _442) begin
        if (_440)
            _4244 <= _607;
        else
            if (_4243)
                _4244 <= _4230;
    end
    assign _5537 = _4227 + _2979;
    assign _5534 = ~ f_tx_empty;
    assign _2803 = ~ _364;
    assign _2804 = _350 & _2803;
    assign _2805 = ~ _2804;
    assign _2806 = _2802 & _2805;
    assign _2787 = ~ _421;
    assign _2788 = _423 & _2787;
    assign _2789 = ~ _2788;
    assign _2790 = _2786 & _2789;
    assign _2807 = _2790 | _2806;
    assign _2772 = f_a_tx_op == _1524;
    assign _2766 = _2765[28:27];
    assign _2764 = _604[28:27];
    assign _2767 = _1890 ? _2766 : _2764;
    assign _2762 = _1005[95:94];
    assign _2761 = _999[95:94];
    assign _2760 = _993[95:94];
    assign _2759 = _485[95:94];
    always @* begin
        case (f_winner)
        0:
            _2763 <= _2759;
        1:
            _2763 <= _2760;
        2:
            _2763 <= _2761;
        default:
            _2763 <= _2762;
        endcase
    end
    assign f_a_tx_op = f_entry_now ? _2767 : _2763;
    assign _2770 = f_a_tx_op == _1523;
    assign _2773 = _2770 | _2772;
    assign _5532 = f_act_en & _2773;
    assign _5533 = _5532 | _2807;
    assign _314 = _5533;
    assign _5535 = _314 & _5534;
    assign _5538 = _5535 ? _5537 : _4227;
    assign _315 = _5538;
    always @(posedge _442) begin
        if (_440)
            _4227 <= _2977;
        else
            _4227 <= _315;
    end
    always @* begin
        case (_4227)
        0:
            _4431 <= _4244;
        1:
            _4431 <= _4250;
        2:
            _4431 <= _4256;
        3:
            _4431 <= _4262;
        4:
            _4431 <= _4268;
        5:
            _4431 <= _4274;
        6:
            _4431 <= _4280;
        7:
            _4431 <= _4286;
        8:
            _4431 <= _4292;
        9:
            _4431 <= _4298;
        10:
            _4431 <= _4304;
        11:
            _4431 <= _4310;
        12:
            _4431 <= _4316;
        13:
            _4431 <= _4322;
        14:
            _4431 <= _4328;
        15:
            _4431 <= _4334;
        16:
            _4431 <= _4340;
        17:
            _4431 <= _4346;
        18:
            _4431 <= _4352;
        19:
            _4431 <= _4358;
        20:
            _4431 <= _4364;
        21:
            _4431 <= _4370;
        22:
            _4431 <= _4376;
        23:
            _4431 <= _4382;
        24:
            _4431 <= _4388;
        25:
            _4431 <= _4394;
        26:
            _4431 <= _4400;
        27:
            _4431 <= _4406;
        28:
            _4431 <= _4412;
        29:
            _4431 <= _4418;
        30:
            _4431 <= _4424;
        default:
            _4431 <= _4430;
        endcase
    end
    assign _4432 = _4431[7:0];
    assign _5181 = ~ _364;
    assign _5182 = _350 & _5181;
    assign _5183 = _5182 ? _294 : _4432;
    assign _316 = _2367;
    assign _2799 = ~ _316;
    assign _2797 = ~ _364;
    assign _2798 = _350 & _2797;
    assign _2800 = _2798 ? _2799 : f_tx_empty;
    assign _5185 = _2800 ? _1530 : _5183;
    assign _5545 = g_byte[7:1];
    assign _5546 = { _2566,
                     _5545 };
    assign _5543 = g_byte[6:0];
    assign _5544 = { _5543,
                     _2566 };
    assign _5547 = _319 ? _5546 : _5544;
    assign _5548 = _1814 ? _5547 : _5542;
    assign _5549 = _1805 ? _5548 : _5542;
    assign _5550 = _1790 ? _5549 : _5542;
    assign _5551 = _2575 ? _5542 : _5550;
    assign _5539 = g_data_left ? _5186 : g_byte;
    assign _5540 = _1789 ? g_byte : _5539;
    assign _5541 = _1850 ? _5540 : g_byte;
    assign _5542 = _1842 ? _5541 : g_byte;
    assign _5552 = _1781 ? _5551 : _5542;
    assign _317 = _5552;
    always @(posedge _442) begin
        if (_440)
            g_byte <= _1532;
        else
            g_byte <= _317;
    end
    assign _5186 = _2795 ? _5185 : g_byte;
    assign _5187 = _5186[0:0];
    assign _5195 = { _5187,
                     _5188,
                     _5189,
                     _5190,
                     _5191,
                     _5192,
                     _5193,
                     _5194 };
    assign _319 = host_lane1_lsb_first;
    assign _5196 = _319 ? _5186 : _5195;
    assign _5197 = _5196[0:0];
    assign _5560 = g_bitpos + _2515;
    assign _5561 = _1814 ? _5560 : _5558;
    assign _5562 = _1805 ? _5561 : _5558;
    assign _5563 = _1790 ? _5562 : _5558;
    assign _5564 = _2575 ? _5558 : _5563;
    assign _5554 = g_bitpos + _2515;
    assign _5555 = g_data_left ? _5554 : g_bitpos;
    assign _5556 = _1789 ? g_bitpos : _5555;
    assign _5557 = _1850 ? _5556 : g_bitpos;
    assign _5558 = _1842 ? _5557 : g_bitpos;
    assign _5565 = _1781 ? _5564 : _5558;
    assign _5567 = _2526 ? _1378 : _5565;
    assign _320 = _5567;
    always @(posedge _442) begin
        if (_440)
            g_bitpos <= _1378;
        else
            g_bitpos <= _320;
    end
    always @* begin
        case (g_bitpos)
        0:
            _5205 <= _5197;
        1:
            _5205 <= _5198;
        2:
            _5205 <= _5199;
        3:
            _5205 <= _5200;
        4:
            _5205 <= _5201;
        5:
            _5205 <= _5202;
        6:
            _5205 <= _5203;
        default:
            _5205 <= _5204;
        endcase
    end
    assign _322 = host_lane1_crc_inv;
    assign _324 = host_lane1_init;
    assign _5620 = g_crc[30:0];
    assign _5622 = { _5620,
                     _1370 };
    assign _5613 = g_crc[31:31];
    assign _5614 = _2566 ^ _5613;
    assign _5616 = _5614 ? _333 : _2997;
    assign _5610 = g_crc[30:0];
    assign _5612 = { _5610,
                     _1370 };
    assign _5617 = _5612 ^ _5616;
    assign _326 = host_lane1_len_pos;
    assign _5606 = g_cnt[5:0];
    assign _5607 = _5606 < _326;
    assign _5608 = ~ _5607;
    assign _5601 = g_cnt[15:6];
    assign _5603 = _5601 == _1382;
    assign _5604 = ~ _5603;
    assign _328 = host_lane1_crc_resid;
    assign _5600 = ~ _328;
    assign _5605 = _5600 | _5604;
    assign _5609 = _5605 | _5608;
    assign _5618 = _5609 ? _5617 : _5599;
    assign _5619 = _1805 ? _5618 : _5599;
    assign _330 = host_lane1_crc_width;
    assign _5577 = g_left - _4694;
    assign _5578 = _4671 ? _5577 : _5575;
    assign _5579 = _1790 ? _5578 : _5575;
    assign _5580 = _2575 ? _5575 : _5579;
    assign _5571 = g_left - _4694;
    assign _5572 = g_data_left ? g_left : _5571;
    assign _5573 = _1789 ? g_left : _5572;
    assign _5574 = _1850 ? _5573 : g_left;
    assign _5575 = _1842 ? _5574 : g_left;
    assign _5581 = _1781 ? _5580 : _5575;
    assign _5582 = _5569 ? _330 : _5581;
    assign _5584 = _2526 ? _1887 : _5582;
    assign _331 = _5584;
    always @(posedge _442) begin
        if (_440)
            g_left <= _1887;
        else
            g_left <= _331;
    end
    assign _1848 = g_left == _1887;
    assign _1849 = ~ _1848;
    assign _4669 = ~ g_data_left;
    assign _4668 = _1781 & _1790;
    assign _4670 = _4668 & _4669;
    assign _4671 = _4670 & _1849;
    assign _5623 = _4671 ? _5622 : _5619;
    assign _1790 = ~ _1789;
    assign _5624 = _1790 ? _5623 : _5599;
    assign _5625 = _2575 ? _5599 : _5624;
    assign _333 = host_lane1_poly;
    assign _5591 = g_crc[31:31];
    assign _5592 = _5207 ^ _5591;
    assign _5594 = _5592 ? _333 : _2997;
    assign _5588 = g_crc[30:0];
    assign _5590 = { _5588,
                     _1370 };
    assign _5595 = _5590 ^ _5594;
    assign _5585 = g_crc[30:0];
    assign _5587 = { _5585,
                     _1370 };
    assign _5596 = g_data_left ? _5595 : _5587;
    assign _5597 = _1789 ? g_crc : _5596;
    assign _5598 = _1850 ? _5597 : g_crc;
    assign _5599 = _1842 ? _5598 : g_crc;
    assign _5626 = _1781 ? _5625 : _5599;
    assign _5627 = _2526 ? _324 : _5626;
    assign _5629 = _2524 ? _2997 : _5627;
    assign _334 = _5629;
    always @(posedge _442) begin
        if (_440)
            g_crc <= _2997;
        else
            g_crc <= _334;
    end
    assign _4675 = g_crc[31:31];
    assign _4676 = _4675 ^ _322;
    assign _5206 = g_data_left ? _5205 : _4676;
    assign _5207 = _1789 ? _2572 : _5206;
    assign _5630 = _1850 ? _5207 : g_last;
    assign _5631 = _1842 ? _5630 : g_last;
    assign _5633 = _1781 ? _5632 : _5631;
    assign _5635 = _2526 ? _2812 : _5633;
    assign _335 = _5635;
    always @(posedge _442) begin
        if (_440)
            g_last <= vdd;
        else
            g_last <= _335;
    end
    assign _2571 = ~ g_last;
    assign _2568 = _342 == _1523;
    assign _2572 = _2568 ? _2571 : gnd;
    assign _5637 = _358 == _1523;
    assign _5638 = _5637 ? _1612 : g_prev;
    assign _5639 = _1781 ? _5638 : g_prev;
    assign _5641 = _2526 ? _2812 : _5639;
    assign _336 = _5641;
    always @(posedge _442) begin
        if (_440)
            g_prev <= vdd;
        else
            g_prev <= _336;
    end
    assign _2565 = _1612 == g_prev;
    assign _5642 = _1710 ? _1612 : _2561;
    assign _5643 = _1781 ? _2561 : _5642;
    assign _337 = _5643;
    always @(posedge _442) begin
        if (_440)
            _2561 <= _1370;
        else
            _2561 <= _337;
    end
    assign _2557 = ~ _1710;
    assign _5645 = _1710 ? _2812 : _2555;
    assign _5647 = _1781 ? _1370 : _5645;
    assign _5649 = _2526 ? _1370 : _5647;
    assign _338 = _5649;
    always @(posedge _442) begin
        if (_440)
            _2555 <= _1370;
        else
            _2555 <= _338;
    end
    assign _2551 = ~ _360;
    assign _2552 = _1623 & _2551;
    assign _2556 = _2552 & _2555;
    assign _2558 = _2556 & _2557;
    assign _2562 = _2558 ? _2561 : _1612;
    assign _2550 = _358 == _1523;
    assign _2566 = _2550 ? _2565 : _2562;
    assign _2573 = _2566 == _2572;
    assign _2574 = ~ _2573;
    assign _2575 = _1789 & _2574;
    assign _5660 = _2575 ? _5655 : _5659;
    assign _5651 = g_cnt + _6201;
    assign _5652 = g_data_left ? _5651 : g_cnt;
    assign _5653 = _1789 ? g_cnt : _5652;
    assign _5654 = _1850 ? _5653 : g_cnt;
    assign _5655 = _1842 ? _5654 : g_cnt;
    assign _5661 = _1781 ? _5660 : _5655;
    assign _5663 = _2526 ? _1482 : _5661;
    assign _339 = _5663;
    always @(posedge _442) begin
        if (_440)
            g_cnt <= _1482;
        else
            g_cnt <= _339;
    end
    assign g_data_left = g_cnt < _1803;
    assign _1843 = _1789 | g_data_left;
    assign _1850 = _1843 | _1849;
    assign _5680 = _1850 ? _5679 : g_run;
    assign _5681 = _1842 ? _5680 : g_run;
    assign _5699 = _1781 ? _5698 : _5681;
    assign _5701 = _2526 ? _1378 : _5699;
    assign _340 = _5701;
    always @(posedge _442) begin
        if (_440)
            g_run <= _1378;
        else
            g_run <= _340;
    end
    assign _1788 = g_run == _246;
    assign _342 = host_lane1_stuff;
    assign _1783 = _342 == _3768;
    assign _1784 = ~ _1783;
    assign _1789 = _1784 & _1788;
    assign _2791 = ~ _1789;
    assign _2792 = _2791 & g_data_left;
    assign _2795 = _2792 & _2794;
    assign _1777 = ~ _1771;
    assign _1778 = _1774 & _1777;
    always @(posedge _442) begin
        if (_440)
            _1774 <= _1370;
        else
            _1774 <= _1771;
    end
    assign _1775 = ~ _1774;
    assign _1767 = _489[7:7];
    assign _1766 = _489[6:6];
    assign _1765 = _489[5:5];
    assign _1764 = _489[4:4];
    assign _1763 = _489[3:3];
    assign _1762 = _489[2:2];
    assign _1761 = _489[1:1];
    assign _1760 = _489[0:0];
    assign _344 = host_lane1_clk_pin;
    always @* begin
        case (_344)
        0:
            _1768 <= _1760;
        1:
            _1768 <= _1761;
        2:
            _1768 <= _1762;
        3:
            _1768 <= _1763;
        4:
            _1768 <= _1764;
        5:
            _1768 <= _1765;
        6:
            _1768 <= _1766;
        default:
            _1768 <= _1767;
        endcase
    end
    always @(posedge _442) begin
        if (_440)
            _1771 <= _1370;
        else
            _1771 <= _1768;
    end
    assign _1776 = _1771 & _1775;
    assign _346 = host_lane1_clk_edge;
    assign _1779 = _346 ? _1778 : _1776;
    assign _1838 = g_ph == _1482;
    assign _1735 = _1710 & _1734;
    assign _1736 = _1735 & g_hoff;
    assign _1835 = ~ _1736;
    assign _1834 = ~ _1730;
    assign _1836 = _1834 & _1835;
    assign _1839 = _1836 & _1838;
    assign _1840 = _1626 ? vdd : _1839;
    assign _1841 = _360 ? _1779 : _1840;
    assign _1832 = ~ _364;
    assign _1831 = _1599 | _1830;
    assign _1833 = _1831 & _1832;
    assign _1842 = _1833 & _1841;
    assign _2796 = _1842 & _2795;
    assign _2802 = _2796 & _2801;
    assign _5702 = ~ _364;
    assign _5703 = _350 & _5702;
    assign _5704 = _5703 & _2802;
    assign _5708 = _5704 ? _1370 : _5706;
    assign _5360 = _418 == _2857;
    assign _5710 = _5360 ? _1370 : _5708;
    assign _5373 = _418 == _2485;
    assign _5371 = _418 == _2856;
    assign _5374 = _5371 | _5373;
    assign _5375 = _5374 | _454;
    assign _5712 = _5375 ? _1370 : _5710;
    assign _347 = _5712;
    always @(posedge _442) begin
        if (_440)
            _2367 <= _1370;
        else
            _2367 <= _347;
    end
    assign _5714 = _2367 | _5713;
    assign _348 = _5714;
    assign _1827 = ~ _364;
    assign _350 = host_pkt1_en;
    assign _1828 = _350 & _1827;
    assign _1829 = _1621 & _1828;
    assign _1830 = _1829 & _348;
    assign _5235 = _1621 & _1619;
    assign _5234 = _1599 | _911;
    assign _5236 = _5234 | _5235;
    assign _5237 = _5236 | _1830;
    assign _5239 = _5237 & _5238;
    assign _5725 = _5239 ? _5724 : g_ph;
    assign _5727 = _2526 ? _1482 : _5725;
    assign _351 = _5727;
    always @(posedge _442) begin
        if (_440)
            g_ph <= _1482;
        else
            g_ph <= _351;
    end
    assign _1731 = g_ph < _1716;
    assign _1661 = _1653[7:7];
    assign _1660 = _1653[6:6];
    assign _1659 = _1653[5:5];
    assign _1658 = _1653[4:4];
    assign _1657 = _1653[3:3];
    assign _1656 = _1653[2:2];
    assign _1655 = _1653[1:1];
    assign _1654 = _1653[0:0];
    always @* begin
        case (_356)
        0:
            _1662 <= _1654;
        1:
            _1662 <= _1655;
        2:
            _1662 <= _1656;
        3:
            _1662 <= _1657;
        4:
            _1662 <= _1658;
        5:
            _1662 <= _1659;
        6:
            _1662 <= _1660;
        default:
            _1662 <= _1661;
        endcase
    end
    always @(posedge _442) begin
        if (_440)
            _1665 <= _1370;
        else
            _1665 <= _1662;
    end
    assign _1666 = _1665 == _1612;
    assign _1685 = ~ g_hoff;
    assign _1686 = _1685 & _1666;
    assign _1734 = _1686 ? _1733 : _1731;
    assign _1725 = _1690[17:0];
    assign _1723 = _1690[18:18];
    assign _1724 = ~ _1723;
    assign _1726 = { _1724,
                     _1725 };
    assign _1721 = _1718[17:0];
    assign _1712 = _354[15:1];
    assign _1713 = { _1370,
                     _1712 };
    always @(posedge _442) begin
        if (_440)
            _1716 <= _1482;
        else
            _1716 <= _1713;
    end
    assign _1718 = { gnd,
                     _1716,
                     _1523 };
    assign _1719 = _1718[18:18];
    assign _1720 = ~ _1719;
    assign _1722 = { _1720,
                     _1721 };
    assign _1727 = _1722 < _1726;
    assign _5728 = _1727 | _1734;
    assign _5729 = _1710 & _5728;
    assign _5734 = _5729 ? _5733 : _5732;
    assign _5736 = _2526 ? _1370 : _5734;
    assign _352 = _5736;
    always @(posedge _442) begin
        if (_440)
            g_hoff <= _1370;
        else
            g_hoff <= _352;
    end
    assign _1668 = g_hoff & _1667;
    assign _1684 = _1668 ? _1683 : _1682;
    assign _1690 = { _1684,
                     _1689,
                     vdd };
    assign _1691 = _1690[18:18];
    assign _1692 = ~ _1691;
    assign _1694 = { _1692,
                     _1693 };
    assign _1646 = _1643[17:0];
    assign _1639 = { _1378,
                     _354 };
    assign _354 = host_lane1_div_int;
    assign _1632 = _354[15:1];
    assign _1633 = { _1370,
                     _1632 };
    assign _1634 = { _1378,
                     _1633 };
    assign _1635 = _1634[16:0];
    assign _1637 = { _1635,
                     _3768 };
    assign _1640 = _1637 - _1639;
    always @(posedge _442) begin
        if (_440)
            _1643 <= _2037;
        else
            _1643 <= _1640;
    end
    assign _1644 = _1643[18:18];
    assign _1645 = ~ _1644;
    assign _1647 = { _1645,
                     _1646 };
    assign _1695 = _1647 < _1694;
    assign _1709 = _1695 & _1708;
    assign _911 = g_mode == _2966;
    assign _1628 = _1599 | _911;
    assign _1627 = _1619 & _1623;
    assign _1629 = _1627 & _1628;
    assign _1710 = _1629 & _1709;
    assign _1728 = _1710 & _1727;
    assign _1730 = _1728 & _1729;
    assign _1756 = _1730 ? _1755 : _1754;
    assign _1623 = _358 == _1524;
    assign _1624 = ~ _1623;
    assign _1621 = g_mode == _1523;
    assign _1625 = _1621 | _1624;
    assign _1618 = ~ _360;
    always @(posedge _442) begin
        if (_440)
            _1615 <= _1370;
        else
            _1615 <= _1612;
    end
    assign _1608 = _489[7:7];
    assign _1607 = _489[6:6];
    assign _1606 = _489[5:5];
    assign _1605 = _489[4:4];
    assign _1604 = _489[3:3];
    assign _1603 = _489[2:2];
    assign _1602 = _489[1:1];
    assign _1601 = _489[0:0];
    assign _356 = host_lane1_data_pin;
    always @* begin
        case (_356)
        0:
            _1609 <= _1601;
        1:
            _1609 <= _1602;
        2:
            _1609 <= _1603;
        3:
            _1609 <= _1604;
        4:
            _1609 <= _1605;
        5:
            _1609 <= _1606;
        6:
            _1609 <= _1607;
        default:
            _1609 <= _1608;
        endcase
    end
    always @(posedge _442) begin
        if (_440)
            _1612 <= _1370;
        else
            _1612 <= _1609;
    end
    assign _1616 = _1612 ^ _1615;
    assign _1617 = _364 & _1616;
    assign _1619 = _1617 & _1618;
    assign _1626 = _1619 & _1625;
    assign _1759 = _1626 ? _1758 : _1756;
    assign _1780 = _360 ? _1779 : _1759;
    assign _358 = host_lane1_code;
    assign _2533 = _358 == _1524;
    assign _2534 = ~ _2533;
    assign _360 = host_lane1_clk_pin_en;
    assign _2530 = ~ _360;
    assign _362 = host_lane1_readback;
    assign _364 = host_lane1_dir;
    assign _2527 = ~ _364;
    assign _2528 = _1599 & _2527;
    assign _2529 = _2528 & _362;
    assign _2531 = _2529 & _2530;
    assign _2535 = _2531 & _2534;
    assign _2536 = _2535 & _1780;
    assign _2541 = _2536 & _2540;
    assign _5746 = _2541 ? _3768 : _5744;
    assign _5798 = _1781 ? _5797 : _5746;
    assign _1825 = _418 == _2856;
    assign _5800 = _1825 ? _3768 : _5798;
    assign _5569 = _418 == _2855;
    assign _5807 = _5569 ? _5806 : _5800;
    assign _2526 = _418 == _2857;
    assign _5814 = _2526 ? _5813 : _5807;
    assign _2523 = _418 == _2485;
    assign _2524 = _2523 | _454;
    assign _5816 = _2524 ? _3768 : _5814;
    assign _365 = _5816;
    always @(posedge _442) begin
        if (_440)
            g_mode <= _3768;
        else
            g_mode <= _365;
    end
    assign _1599 = g_mode == _1524;
    assign _1600 = _1599 & _364;
    assign _1781 = _1600 & _1780;
    assign _1791 = _1781 & _1790;
    assign _1805 = _1791 & g_data_left;
    assign _1814 = _1805 & _1813;
    assign g_rx_push = _1814 & _1819;
    always @(posedge _442) begin
        if (_440)
            g_push_r <= _1370;
        else
            g_push_r <= g_rx_push;
    end
    assign _1868 = g_push_r | _1867;
    assign _2623 = _1868 & _2622;
    assign _5420 = ~ _2620;
    assign _5421 = _5420 & _2623;
    assign _5818 = _5421 ? _2812 : _2620;
    assign _5821 = _2627 ? _5820 : _5818;
    assign _366 = _5821;
    always @(posedge _442) begin
        if (_440)
            _2620 <= _1370;
        else
            _2620 <= _366;
    end
    assign _2626 = _2620 | _2623;
    assign _2625 = ~ _2588;
    assign _2627 = _2625 & _2626;
    assign _2586 = _423 & _421;
    assign _2587 = ~ _2586;
    assign _2198 = ~ g_rx_push_0;
    assign _2192 = g_bitpos_0 + _2515;
    assign _2187 = ~ _2124;
    assign g_tx_bit_0 = _2177 & _2185;
    assign _2188 = g_tx_bit_0 & _2187;
    assign _2189 = _2188 & g_data_left_0;
    assign _2190 = _2149 | _2189;
    assign _2193 = _2190 ? _2192 : g_bitpos_0;
    assign _2195 = _2193 == _1378;
    assign _2196 = ~ _2195;
    assign _2161 = _2160 & _421;
    assign _2197 = _2161 & _2196;
    assign _2199 = _2197 & _2198;
    always @(posedge _442) begin
        if (_440)
            _2202 <= _1370;
        else
            _2202 <= _2199;
    end
    assign _2154 = g_bitpos_0 == _2855;
    assign g_rx_push_0 = _2149 & _2154;
    always @(posedge _442) begin
        if (_440)
            g_push_r_0 <= _1370;
        else
            g_push_r_0 <= g_rx_push_0;
    end
    assign _2203 = g_push_r_0 | _2202;
    assign _2588 = _2203 & _2587;
    assign _4836 = _2588 | _2627;
    assign _368 = host_rx_to_tx;
    assign _4837 = _368 & _4836;
    assign _369 = _4837;
    assign _4235 = _369 | _4234;
    assign _4237 = _4235 & _4236;
    assign _5822 = _4237 ^ _5535;
    assign _5828 = _5822 ? _5827 : _370;
    always @(posedge _442) begin
        if (_440)
            _5831 <= _1887;
        else
            _5831 <= _5828;
    end
    assign _370 = _5831;
    assign f_tx_empty = _370 == _1887;
    assign _2781 = ~ _421;
    assign _2782 = _423 & _2781;
    assign _2784 = _2782 ? _2783 : f_tx_empty;
    assign _5019 = _2784 ? _1530 : _5017;
    assign _5838 = g_byte_0[7:1];
    assign _5839 = { _2505,
                     _5838 };
    assign _5836 = g_byte_0[6:0];
    assign _5837 = { _5836,
                     _2505 };
    assign _5840 = _373 ? _5839 : _5837;
    assign _5841 = _2149 ? _5840 : _5835;
    assign _5842 = _2140 ? _5841 : _5835;
    assign _5843 = _2125 ? _5842 : _5835;
    assign _5844 = _2514 ? _5835 : _5843;
    assign _5832 = g_data_left_0 ? _5020 : g_byte_0;
    assign _5833 = _2124 ? g_byte_0 : _5832;
    assign _5834 = _2185 ? _5833 : g_byte_0;
    assign _5835 = _2177 ? _5834 : g_byte_0;
    assign _5845 = _2116 ? _5844 : _5835;
    assign _371 = _5845;
    always @(posedge _442) begin
        if (_440)
            g_byte_0 <= _1532;
        else
            g_byte_0 <= _371;
    end
    assign _5020 = _2779 ? _5019 : g_byte_0;
    assign _5021 = _5020[0:0];
    assign _5029 = { _5021,
                     _5022,
                     _5023,
                     _5024,
                     _5025,
                     _5026,
                     _5027,
                     _5028 };
    assign _373 = host_lane0_lsb_first;
    assign _5030 = _373 ? _5020 : _5029;
    assign _5031 = _5030[0:0];
    assign _5853 = g_bitpos_0 + _2515;
    assign _375 = host_lane0_skip;
    assign _2145 = g_cnt_0[5:0];
    assign _2146 = _2145 < _375;
    assign _2147 = ~ _2146;
    assign _2141 = g_cnt_0[15:6];
    assign _2143 = _2141 == _1382;
    assign _2144 = ~ _2143;
    assign _2148 = _2144 | _2147;
    assign _2149 = _2140 & _2148;
    assign _5854 = _2149 ? _5853 : _5851;
    assign _5855 = _2140 ? _5854 : _5851;
    assign _5856 = _2125 ? _5855 : _5851;
    assign _5857 = _2514 ? _5851 : _5856;
    assign _5847 = g_bitpos_0 + _2515;
    assign _5848 = g_data_left_0 ? _5847 : g_bitpos_0;
    assign _5849 = _2124 ? g_bitpos_0 : _5848;
    assign _5850 = _2185 ? _5849 : g_bitpos_0;
    assign _5851 = _2177 ? _5850 : g_bitpos_0;
    assign _5858 = _2116 ? _5857 : _5851;
    assign _5860 = _2465 ? _1378 : _5858;
    assign _376 = _5860;
    always @(posedge _442) begin
        if (_440)
            g_bitpos_0 <= _1378;
        else
            g_bitpos_0 <= _376;
    end
    always @* begin
        case (g_bitpos_0)
        0:
            _5039 <= _5031;
        1:
            _5039 <= _5032;
        2:
            _5039 <= _5033;
        3:
            _5039 <= _5034;
        4:
            _5039 <= _5035;
        5:
            _5039 <= _5036;
        6:
            _5039 <= _5037;
        default:
            _5039 <= _5038;
        endcase
    end
    assign _378 = host_lane0_crc_inv;
    assign _380 = host_lane0_init;
    assign _5913 = g_crc_0[30:0];
    assign _5915 = { _5913,
                     _1370 };
    assign _5906 = g_crc_0[31:31];
    assign _5907 = _2505 ^ _5906;
    assign _5909 = _5907 ? _389 : _2997;
    assign _5903 = g_crc_0[30:0];
    assign _5905 = { _5903,
                     _1370 };
    assign _5910 = _5905 ^ _5909;
    assign _382 = host_lane0_len_pos;
    assign _5899 = g_cnt_0[5:0];
    assign _5900 = _5899 < _382;
    assign _5901 = ~ _5900;
    assign _5894 = g_cnt_0[15:6];
    assign _5896 = _5894 == _1382;
    assign _5897 = ~ _5896;
    assign _384 = host_lane0_crc_resid;
    assign _5893 = ~ _384;
    assign _5898 = _5893 | _5897;
    assign _5902 = _5898 | _5901;
    assign _5911 = _5902 ? _5910 : _5892;
    assign _2126 = _2116 & _2125;
    assign _2140 = _2126 & g_data_left_0;
    assign _5912 = _2140 ? _5911 : _5892;
    assign _386 = host_lane0_crc_width;
    assign _5870 = g_left_0 - _4694;
    assign _5871 = _4747 ? _5870 : _5868;
    assign _5872 = _2125 ? _5871 : _5868;
    assign _5873 = _2514 ? _5868 : _5872;
    assign _5864 = g_left_0 - _4694;
    assign _5865 = g_data_left_0 ? g_left_0 : _5864;
    assign _5866 = _2124 ? g_left_0 : _5865;
    assign _5867 = _2185 ? _5866 : g_left_0;
    assign _5868 = _2177 ? _5867 : g_left_0;
    assign _5874 = _2116 ? _5873 : _5868;
    assign _5875 = _5862 ? _386 : _5874;
    assign _5877 = _2465 ? _1887 : _5875;
    assign _387 = _5877;
    always @(posedge _442) begin
        if (_440)
            g_left_0 <= _1887;
        else
            g_left_0 <= _387;
    end
    assign _2183 = g_left_0 == _1887;
    assign _2184 = ~ _2183;
    assign _4745 = ~ g_data_left_0;
    assign _4744 = _2116 & _2125;
    assign _4746 = _4744 & _4745;
    assign _4747 = _4746 & _2184;
    assign _5916 = _4747 ? _5915 : _5912;
    assign _2125 = ~ _2124;
    assign _5917 = _2125 ? _5916 : _5892;
    assign _5918 = _2514 ? _5892 : _5917;
    assign _389 = host_lane0_poly;
    assign _5884 = g_crc_0[31:31];
    assign _5885 = _5041 ^ _5884;
    assign _5887 = _5885 ? _389 : _2997;
    assign _5881 = g_crc_0[30:0];
    assign _5883 = { _5881,
                     _1370 };
    assign _5888 = _5883 ^ _5887;
    assign _5878 = g_crc_0[30:0];
    assign _5880 = { _5878,
                     _1370 };
    assign _5889 = g_data_left_0 ? _5888 : _5880;
    assign _5890 = _2124 ? g_crc_0 : _5889;
    assign _5891 = _2185 ? _5890 : g_crc_0;
    assign _5892 = _2177 ? _5891 : g_crc_0;
    assign _5919 = _2116 ? _5918 : _5892;
    assign _5920 = _2465 ? _380 : _5919;
    assign _5922 = _2463 ? _2997 : _5920;
    assign _390 = _5922;
    always @(posedge _442) begin
        if (_440)
            g_crc_0 <= _2997;
        else
            g_crc_0 <= _390;
    end
    assign _4751 = g_crc_0[31:31];
    assign _4752 = _4751 ^ _378;
    assign _5040 = g_data_left_0 ? _5039 : _4752;
    assign _5041 = _2124 ? _2511 : _5040;
    assign _5923 = _2185 ? _5041 : g_last_0;
    assign _5924 = _2177 ? _5923 : g_last_0;
    assign _5926 = _2116 ? _5925 : _5924;
    assign _5928 = _2465 ? _2812 : _5926;
    assign _391 = _5928;
    always @(posedge _442) begin
        if (_440)
            g_last_0 <= vdd;
        else
            g_last_0 <= _391;
    end
    assign _2510 = ~ g_last_0;
    assign _2507 = _398 == _1523;
    assign _2511 = _2507 ? _2510 : gnd;
    assign _5930 = _412 == _1523;
    assign _5931 = _5930 ? _1950 : g_prev_0;
    assign _5932 = _2116 ? _5931 : g_prev_0;
    assign _5934 = _2465 ? _2812 : _5932;
    assign _392 = _5934;
    always @(posedge _442) begin
        if (_440)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _392;
    end
    assign _2504 = _1950 == g_prev_0;
    assign _5935 = _2045 ? _1950 : _2500;
    assign _5936 = _2116 ? _2500 : _5935;
    assign _393 = _5936;
    always @(posedge _442) begin
        if (_440)
            _2500 <= _1370;
        else
            _2500 <= _393;
    end
    assign _2496 = ~ _2045;
    assign _5938 = _2045 ? _2812 : _2494;
    assign _5940 = _2116 ? _1370 : _5938;
    assign _5942 = _2465 ? _1370 : _5940;
    assign _394 = _5942;
    always @(posedge _442) begin
        if (_440)
            _2494 <= _1370;
        else
            _2494 <= _394;
    end
    assign _2490 = ~ _416;
    assign _2491 = _1961 & _2490;
    assign _2495 = _2491 & _2494;
    assign _2497 = _2495 & _2496;
    assign _2501 = _2497 ? _2500 : _1950;
    assign _2489 = _412 == _1523;
    assign _2505 = _2489 ? _2504 : _2501;
    assign _2512 = _2505 == _2511;
    assign _2513 = ~ _2512;
    assign _2514 = _2124 & _2513;
    assign _5953 = _2514 ? _5948 : _5952;
    assign _5944 = g_cnt_0 + _6201;
    assign _5945 = g_data_left_0 ? _5944 : g_cnt_0;
    assign _5946 = _2124 ? g_cnt_0 : _5945;
    assign _5947 = _2185 ? _5946 : g_cnt_0;
    assign _5948 = _2177 ? _5947 : g_cnt_0;
    assign _5954 = _2116 ? _5953 : _5948;
    assign _5956 = _2465 ? _1482 : _5954;
    assign _395 = _5956;
    always @(posedge _442) begin
        if (_440)
            g_cnt_0 <= _1482;
        else
            g_cnt_0 <= _395;
    end
    assign g_data_left_0 = g_cnt_0 < _2138;
    assign _2178 = _2124 | g_data_left_0;
    assign _2185 = _2178 | _2184;
    assign _5973 = _2185 ? _5972 : g_run_0;
    assign _5974 = _2177 ? _5973 : g_run_0;
    assign _5992 = _2116 ? _5991 : _5974;
    assign _5994 = _2465 ? _1378 : _5992;
    assign _396 = _5994;
    always @(posedge _442) begin
        if (_440)
            g_run_0 <= _1378;
        else
            g_run_0 <= _396;
    end
    assign _2123 = g_run_0 == _222;
    assign _398 = host_lane0_stuff;
    assign _2118 = _398 == _3768;
    assign _2119 = ~ _2118;
    assign _2124 = _2119 & _2123;
    assign _2775 = ~ _2124;
    assign _2776 = _2775 & g_data_left_0;
    assign _2779 = _2776 & _2778;
    assign _2112 = ~ _2106;
    assign _2113 = _2109 & _2112;
    always @(posedge _442) begin
        if (_440)
            _2109 <= _1370;
        else
            _2109 <= _2106;
    end
    assign _2110 = ~ _2109;
    assign _2102 = _489[7:7];
    assign _2101 = _489[6:6];
    assign _2100 = _489[5:5];
    assign _2099 = _489[4:4];
    assign _2098 = _489[3:3];
    assign _2097 = _489[2:2];
    assign _2096 = _489[1:1];
    assign _2095 = _489[0:0];
    assign _400 = host_lane0_clk_pin;
    always @* begin
        case (_400)
        0:
            _2103 <= _2095;
        1:
            _2103 <= _2096;
        2:
            _2103 <= _2097;
        3:
            _2103 <= _2098;
        4:
            _2103 <= _2099;
        5:
            _2103 <= _2100;
        6:
            _2103 <= _2101;
        default:
            _2103 <= _2102;
        endcase
    end
    always @(posedge _442) begin
        if (_440)
            _2106 <= _1370;
        else
            _2106 <= _2103;
    end
    assign _2111 = _2106 & _2110;
    assign _402 = host_lane0_clk_edge;
    assign _2114 = _402 ? _2113 : _2111;
    assign _2173 = g_ph_0 == _1482;
    assign _2070 = _2045 & _2069;
    assign _2071 = _2070 & g_hoff_0;
    assign _2170 = ~ _2071;
    assign _2169 = ~ _2065;
    assign _2171 = _2169 & _2170;
    assign _2174 = _2171 & _2173;
    assign _2175 = _1964 ? vdd : _2174;
    assign _2176 = _416 ? _2114 : _2175;
    assign _2167 = ~ _421;
    assign _2166 = _1937 | _2165;
    assign _2168 = _2166 & _2167;
    assign _2177 = _2168 & _2176;
    assign _2780 = _2177 & _2779;
    assign _2786 = _2780 & _2785;
    assign _5995 = ~ _421;
    assign _5996 = _423 & _5995;
    assign _5997 = _5996 & _2786;
    assign _6001 = _5997 ? _1370 : _5999;
    assign _6003 = _5168 ? _1370 : _6001;
    assign _6005 = _5166 ? _1370 : _6003;
    assign _403 = _6005;
    always @(posedge _442) begin
        if (_440)
            _2341 <= _1370;
        else
            _2341 <= _403;
    end
    assign _6007 = _2341 | _6006;
    assign _404 = _6007;
    assign _2162 = ~ _421;
    assign _2163 = _423 & _2162;
    assign _2164 = _1959 & _2163;
    assign _2165 = _2164 & _404;
    assign _5069 = _1959 & _1957;
    assign _5068 = _1937 | _897;
    assign _5070 = _5068 | _5069;
    assign _5071 = _5070 | _2165;
    assign _5073 = _5071 & _5072;
    assign _6018 = _5073 ? _6017 : g_ph_0;
    assign _6020 = _2465 ? _1482 : _6018;
    assign _405 = _6020;
    always @(posedge _442) begin
        if (_440)
            g_ph_0 <= _1482;
        else
            g_ph_0 <= _405;
    end
    assign _2066 = g_ph_0 < _2051;
    assign _1996 = _1653[7:7];
    assign _1995 = _1653[6:6];
    assign _1994 = _1653[5:5];
    assign _1993 = _1653[4:4];
    assign _1992 = _1653[3:3];
    assign _1991 = _1653[2:2];
    assign _1990 = _1653[1:1];
    assign _407 = pins_hn;
    always @(posedge _442) begin
        if (_440)
            _1653 <= _1532;
        else
            _1653 <= _407;
    end
    assign _1989 = _1653[0:0];
    always @* begin
        case (_414)
        0:
            _1997 <= _1989;
        1:
            _1997 <= _1990;
        2:
            _1997 <= _1991;
        3:
            _1997 <= _1992;
        4:
            _1997 <= _1993;
        5:
            _1997 <= _1994;
        6:
            _1997 <= _1995;
        default:
            _1997 <= _1996;
        endcase
    end
    always @(posedge _442) begin
        if (_440)
            _2000 <= _1370;
        else
            _2000 <= _1997;
    end
    assign _2001 = _2000 == _1950;
    assign _2020 = ~ g_hoff_0;
    assign _2021 = _2020 & _2001;
    assign _2069 = _2021 ? _2068 : _2066;
    assign _2060 = _2025[17:0];
    assign _2058 = _2025[18:18];
    assign _2059 = ~ _2058;
    assign _2061 = { _2059,
                     _2060 };
    assign _2056 = _2053[17:0];
    assign _2047 = _410[15:1];
    assign _2048 = { _1370,
                     _2047 };
    always @(posedge _442) begin
        if (_440)
            _2051 <= _1482;
        else
            _2051 <= _2048;
    end
    assign gnd = 1'b0;
    assign _2053 = { gnd,
                     _2051,
                     _1523 };
    assign _2054 = _2053[18:18];
    assign _2055 = ~ _2054;
    assign _2057 = { _2055,
                     _2056 };
    assign _2062 = _2057 < _2061;
    assign _6021 = _2062 | _2069;
    assign _6022 = _2045 & _6021;
    assign _6027 = _6022 ? _6026 : _6025;
    assign _6029 = _2465 ? _1370 : _6027;
    assign _408 = _6029;
    always @(posedge _442) begin
        if (_440)
            g_hoff_0 <= _1370;
        else
            g_hoff_0 <= _408;
    end
    assign _2003 = g_hoff_0 & _2002;
    assign _2019 = _2003 ? _2018 : _2017;
    assign _2025 = { _2019,
                     _2024,
                     vdd };
    assign _2026 = _2025[18:18];
    assign _2027 = ~ _2026;
    assign _2029 = { _2027,
                     _2028 };
    assign _1984 = _1981[17:0];
    assign _1977 = { _1378,
                     _410 };
    assign _410 = host_lane0_div_int;
    assign _1970 = _410[15:1];
    assign _1971 = { _1370,
                     _1970 };
    assign _1972 = { _1378,
                     _1971 };
    assign _1973 = _1972[16:0];
    assign _1975 = { _1973,
                     _3768 };
    assign _1978 = _1975 - _1977;
    always @(posedge _442) begin
        if (_440)
            _1981 <= _2037;
        else
            _1981 <= _1978;
    end
    assign _1982 = _1981[18:18];
    assign _1983 = ~ _1982;
    assign _1985 = { _1983,
                     _1984 };
    assign _2030 = _1985 < _2029;
    assign _2044 = _2030 & _2043;
    assign _897 = g_mode_0 == _2966;
    assign _1966 = _1937 | _897;
    assign _1965 = _1957 & _1961;
    assign _1967 = _1965 & _1966;
    assign _2045 = _1967 & _2044;
    assign _2063 = _2045 & _2062;
    assign _2065 = _2063 & _2064;
    assign _2091 = _2065 ? _2090 : _2089;
    assign _412 = host_lane0_code;
    assign _1961 = _412 == _1524;
    assign _1962 = ~ _1961;
    assign _1963 = _1959 | _1962;
    assign _1956 = ~ _416;
    always @(posedge _442) begin
        if (_440)
            _1953 <= _1370;
        else
            _1953 <= _1950;
    end
    assign _1946 = _489[7:7];
    assign _1945 = _489[6:6];
    assign _1944 = _489[5:5];
    assign _1943 = _489[4:4];
    assign _1942 = _489[3:3];
    assign _1941 = _489[2:2];
    assign _1940 = _489[1:1];
    assign _1939 = _489[0:0];
    assign _414 = host_lane0_data_pin;
    always @* begin
        case (_414)
        0:
            _1947 <= _1939;
        1:
            _1947 <= _1940;
        2:
            _1947 <= _1941;
        3:
            _1947 <= _1942;
        4:
            _1947 <= _1943;
        5:
            _1947 <= _1944;
        6:
            _1947 <= _1945;
        default:
            _1947 <= _1946;
        endcase
    end
    always @(posedge _442) begin
        if (_440)
            _1950 <= _1370;
        else
            _1950 <= _1947;
    end
    assign _1954 = _1950 ^ _1953;
    assign _1955 = _421 & _1954;
    assign _1957 = _1955 & _1956;
    assign _1964 = _1957 & _1963;
    assign _2094 = _1964 ? _2093 : _2091;
    assign _416 = host_lane0_clk_pin_en;
    assign _2115 = _416 ? _2114 : _2094;
    assign _1937 = g_mode_0 == _1524;
    assign _1938 = _1937 & _421;
    assign _2116 = _1938 & _2115;
    assign _6091 = _2116 ? _6090 : _6039;
    assign _2160 = _418 == _2484;
    assign _6093 = _2160 ? _3768 : _6091;
    assign _5862 = _418 == _2861;
    assign _6100 = _5862 ? _6099 : _6093;
    assign _2465 = _418 == _2515;
    assign _6107 = _2465 ? _6106 : _6100;
    assign _2462 = _418 == _2485;
    assign _2463 = _2462 | _454;
    assign _6109 = _2463 ? _3768 : _6107;
    assign _417 = _6109;
    always @(posedge _442) begin
        if (_440)
            g_mode_0 <= _3768;
        else
            g_mode_0 <= _417;
    end
    assign _1959 = g_mode_0 == _1523;
    assign _2337 = _1959 | _1937;
    assign _5168 = _418 == _2515;
    assign _6115 = _5168 ? _2812 : _2335;
    assign _5164 = _418 == _2485;
    assign _3822 = _1005[90:88];
    assign _3821 = _999[90:88];
    assign _3820 = _993[90:88];
    assign _3819 = _485[90:88];
    always @* begin
        case (f_winner)
        0:
            f_w_tx_pin <= _3819;
        1:
            f_w_tx_pin <= _3820;
        2:
            f_w_tx_pin <= _3821;
        default:
            f_w_tx_pin <= _3822;
        endcase
    end
    assign _3815 = _1005[87:87];
    assign _3814 = _999[87:87];
    assign _3813 = _993[87:87];
    assign _3812 = _485[87:87];
    always @* begin
        case (f_winner)
        0:
            _3816 <= _3812;
        1:
            _3816 <= _3813;
        2:
            _3816 <= _3814;
        default:
            _3816 <= _3815;
        endcase
    end
    assign _6110 = ~ _3816;
    assign _6111 = _1499 & _6110;
    assign _6113 = _6111 ? f_w_tx_pin : _1378;
    assign _418 = _6113;
    assign _5162 = _418 == _2484;
    assign _5165 = _5162 | _5164;
    assign _5166 = _5165 | _454;
    assign _6117 = _5166 ? _1370 : _6115;
    assign _419 = _6117;
    always @(posedge _442) begin
        if (_440)
            _2335 <= _1370;
        else
            _2335 <= _419;
    end
    assign _421 = host_lane0_dir;
    assign _2331 = ~ _421;
    assign _423 = host_pkt0_en;
    assign _2332 = _423 & _2331;
    assign _2336 = _2332 & _2335;
    assign _2338 = _2336 & _2337;
    assign _2343 = _2338 & _2342;
    assign _2348 = _2343 & _2347;
    assign f_pkt_tx_req0 = _2348 & _2227;
    assign _2352 = f_pkt_tx_req0 | _2351;
    assign f_pkt_g0 = _2330 & _2352;
    assign _6118 = f_pkt_g0 & _2351;
    assign _6120 = _6118 | _6119;
    assign _6122 = _6120 | _6121;
    assign _425 = host_spec_locs_we;
    assign f_spec_we = _425 & _1557;
    assign _6124 = f_spec_we ? _1370 : _6122;
    assign _426 = _6124;
    always @(posedge _442) begin
        if (_440)
            _1877 <= _1370;
        else
            _1877 <= _426;
    end
    assign _2329 = ~ _1877;
    assign _1902 = ~ f_sweeping;
    assign _428 = host_rec_we;
    assign _1901 = _428 & _1557;
    assign f_store_we = _1901 & _1902;
    assign _6128 = _1895 + _2515;
    assign _6129 = _6126 ? _6128 : _1895;
    assign _6131 = _4112 ? _1378 : _6129;
    assign _6132 = _5005 ? _1378 : _6131;
    assign _429 = _6132;
    always @(posedge _442) begin
        if (_440)
            _1895 <= _1378;
        else
            _1895 <= _429;
    end
    assign _1896 = _1895[2:2];
    assign _1897 = ~ _1896;
    assign _1892 = _541 < _2485;
    assign _1898 = _1890 ? _1897 : _1892;
    assign f_fetch_rd = f_in_fetch & _1898;
    assign _1900 = f_fetch_rd | f_sweeping;
    assign _1904 = _1900 | f_store_we;
    assign _2328 = ~ _1904;
    assign _2330 = _2328 & _2329;
    assign _2395 = _2330 & _2394;
    assign _2398 = _2395 & _2397;
    assign _2400 = _2398 & _2399;
    assign _2401 = _2400 & f_in_eval;
    assign _2402 = _2401 & _449;
    assign _2403 = _2402 & _1884;
    assign _2406 = _2403 & _2405;
    assign _6126 = _2406 | _6125;
    assign _6134 = _4112 ? _1370 : _6126;
    assign _6135 = _5005 ? _1370 : _6134;
    assign _430 = _6135;
    always @(posedge _442) begin
        if (_440)
            _551 <= _1370;
        else
            _551 <= _430;
    end
    assign _6139 = _551 & _6138;
    assign _6140 = _6139 ? _260 : _579;
    assign _431 = _6140;
    always @(posedge _442) begin
        if (_440)
            _579 <= _473;
        else
            _579 <= _431;
    end
    assign _2765 = _579[63:0];
    assign _4900 = _2765[26:24];
    assign _4899 = _604[26:24];
    assign _4901 = _1890 ? _4900 : _4899;
    assign _4897 = _1005[93:91];
    assign _4896 = _999[93:91];
    assign _4895 = _993[93:91];
    assign _4894 = _485[93:91];
    always @* begin
        case (f_winner)
        0:
            _4898 <= _4894;
        1:
            _4898 <= _4895;
        2:
            _4898 <= _4896;
        default:
            _4898 <= _4897;
        endcase
    end
    assign f_a_rst = f_entry_now ? _4901 : _4898;
    assign _6141 = f_a_rst[1:1];
    assign _6142 = f_act_en & _6141;
    assign _6152 = _6142 ? _6151 : _6149;
    assign _6154 = _2890 ? _1482 : _6152;
    assign _432 = _6154;
    always @(posedge _442) begin
        if (_440)
            _528 <= _1482;
        else
            _528 <= _432;
    end
    assign _1037 = _993[25:24];
    always @* begin
        case (_1037)
        0:
            _1038 <= f_clk0;
        1:
            _1038 <= _528;
        2:
            _1038 <= _531;
        default:
            _1038 <= _531;
        endcase
    end
    assign _1040 = _1038 == _1367;
    assign _1108 = _1040 ? _1107 : _1104;
    assign _511 = { f_in_eval,
                    f_in_eval };
    assign _512 = { _511,
                    _511 };
    assign _513 = { _512,
                    _512 };
    assign _1005 = _484[511:400];
    assign f_chgmask3 = _1005[23:16];
    assign _999 = _484[399:288];
    assign f_chgmask2 = _999[23:16];
    assign f_chgmask0 = _485[23:16];
    always @* begin
        case (f_winner)
        0:
            _6160 <= f_chgmask0;
        1:
            _6160 <= f_chgmask1;
        2:
            _6160 <= f_chgmask2;
        default:
            _6160 <= f_chgmask3;
        endcase
    end
    assign _6161 = _1499 ? _6160 : _1532;
    assign _6162 = ~ _6161;
    assign f_watch = _604[57:50];
    assign _6157 = ~ f_watch;
    assign _6158 = f_changed_all & _6157;
    assign _6163 = _6158 & _6162;
    assign _434 = host_keep_chg;
    assign _6155 = f_in_eval & _434;
    assign _6164 = _6155 ? _6163 : _1532;
    always @(posedge _442) begin
        if (_440)
            _6167 <= _1532;
        else
            _6167 <= _6164;
    end
    assign f_kept = _6167;
    assign _514 = f_kept & _513;
    always @(posedge _442) begin
        if (_440)
            _508 <= _1532;
        else
            _508 <= _492;
    end
    assign f_chg_now = _492 ^ _508;
    assign _6169 = _469 == _1524;
    assign _6171 = _6169 ? _1532 : f_changed;
    assign _6168 = _469 == _1523;
    assign _6172 = _6168 ? f_changed_all : _6171;
    assign _6174 = _2890 ? _1532 : _6172;
    assign _436 = _6174;
    always @(posedge _442) begin
        if (_440)
            f_changed <= _1532;
        else
            f_changed <= _436;
    end
    assign _510 = f_changed | f_chg_now;
    assign f_changed_all = _510 | _514;
    assign _1031 = f_changed_all & f_chgmask1;
    assign _1033 = _1031 == _1532;
    assign _1034 = ~ _1033;
    assign f_chgmask1 = _993[23:16];
    assign _1030 = f_chgmask1 == _1532;
    assign _1035 = _1030 | _1034;
    assign _1024 = _993[7:0];
    assign _1022 = _993[15:8];
    assign _438 = pins_in;
    always @(posedge _442) begin
        if (_440)
            _489 <= _1532;
        else
            _489 <= _438;
    end
    always @(posedge _442) begin
        if (_440)
            _492 <= _1532;
        else
            _492 <= _489;
    end
    assign _1023 = _492 ^ _1022;
    assign _1025 = _1023 & _1024;
    assign _1027 = _1025 == _1532;
    assign _993 = _484[287:176];
    assign f_valid1 = _993[111:111];
    assign _1028 = f_valid1 & _1027;
    assign _1036 = _1028 & _1035;
    assign _1109 = _1036 & _1108;
    assign _1119 = _1109 & _1118;
    assign _1158 = _1119 & _1157;
    assign _1159 = f_in_eval & _1158;
    assign _1163 = _1159 & _1162;
    assign f_fire1 = _1163 & _1020;
    assign _1312 = f_fire1 ? _1523 : _1310;
    assign f_winner = f_fire0 ? _3768 : _1312;
    always @* begin
        case (f_winner)
        0:
            _6184 <= _4066;
        1:
            _6184 <= _4070;
        2:
            _6184 <= _4075;
        default:
            _6184 <= _4080;
        endcase
    end
    assign _6185 = _6184 == _1507;
    assign _6186 = ~ _6185;
    assign _6187 = _6186 ? _6184 : _1507;
    assign vdd = 1'b1;
    assign _440 = clear;
    assign _442 = clock;
    assign _444 = host_recover_loc;
    assign _6178 = _2890 ? _444 : _6177;
    assign _445 = _6178;
    always @(posedge _442) begin
        if (_440)
            _6177 <= _1887;
        else
            _6177 <= _445;
    end
    assign f_policy = _604[59:58];
    assign _6181 = f_policy == _1524;
    assign _6182 = _6181 ? _6177 : _1507;
    assign _6183 = f_viol_now ? _6182 : _1507;
    assign _6188 = _1499 ? _6187 : _6183;
    assign _6179 = _469 == _1524;
    assign _6189 = _6179 ? _6188 : _1507;
    assign _6190 = _2890 ? _149 : _6189;
    assign _446 = _6190;
    always @(posedge _442) begin
        if (_440)
            _1507 <= _1887;
        else
            _1507 <= _446;
    end
    assign _4066 = _485[110:105];
    assign _4067 = _4066 == _1507;
    assign _4068 = ~ _4067;
    assign _4069 = f_valid0 & _4068;
    assign _4074 = _4069 | _4073;
    assign _4079 = _4074 | _4078;
    assign _4084 = _4079 | _4083;
    assign _4065 = f_in_eval & _449;
    assign _4085 = _4065 & _4084;
    assign _4112 = _4085 & _4111;
    assign _6192 = _4112 ? _2812 : _1884;
    assign _5003 = ~ _1890;
    assign _5004 = f_in_fetch & _5003;
    assign _5002 = _2890 | _2671;
    assign _5005 = _5002 | _5004;
    assign _6194 = _5005 ? _1370 : _6192;
    assign _447 = _6194;
    always @(posedge _442) begin
        if (_440)
            _1884 <= _1370;
        else
            _1884 <= _447;
    end
    assign _449 = host_fetch_ahead;
    assign _1879 = _541 == _1378;
    assign _1880 = f_in_fetch & _1879;
    assign _1881 = _1880 & _449;
    assign _1885 = _1881 & _1884;
    assign _1890 = _1885 & _1889;
    assign _2671 = _1890 & _2670;
    assign _2661 = _541 == _2485;
    assign _2662 = f_in_fetch & _2661;
    assign f_entry_now = _2662 | _2671;
    assign f_act_en = f_entry_now | _1499;
    assign _6196 = f_act_en & _6195;
    assign _6206 = _6196 ? _6205 : _6203;
    assign _6208 = _2890 ? _1482 : _6206;
    assign _450 = _6208;
    always @(posedge _442) begin
        if (_440)
            f_clk0 <= _1482;
        else
            f_clk0 <= _450;
    end
    assign _2946 = _604[33:32];
    always @* begin
        case (_2946)
        0:
            _2947 <= f_clk0;
        1:
            _2947 <= _528;
        2:
            _2947 <= _531;
        default:
            _2947 <= _531;
        endcase
    end
    assign _2945 = _604[49:34];
    assign _2948 = _2945 < _2947;
    assign _604 = _484[63:0];
    assign _2943 = _604[31:31];
    assign _2941 = ~ _1499;
    assign _2942 = f_in_eval & _2941;
    assign _2944 = _2942 & _2943;
    assign _2949 = _2944 & _2948;
    assign _2954 = _2949 & _2953;
    assign _2962 = _2954 | f_unexp_now;
    assign f_viol_now = _2962 | f_amb_now;
    assign _6214 = f_viol_now ? _6213 : _541;
    assign _6217 = _1499 ? _6216 : _6214;
    assign _6210 = _469 == _1524;
    assign _6218 = _6210 ? _6217 : _541;
    assign _6209 = _469 == _1523;
    assign _6223 = _6209 ? _6222 : _6218;
    assign _6225 = _2890 ? _1378 : _6223;
    assign _451 = _6225;
    always @(posedge _442) begin
        if (_440)
            _541 <= _1378;
        else
            _541 <= _451;
    end
    assign _543 = _541 == _1378;
    assign f_in_fetch = _469 == _1523;
    assign _544 = f_in_fetch & _543;
    assign _6230 = _544 ? _555 : _6229;
    assign _6226 = _469 == _1523;
    assign _6231 = _6226 ? _6230 : _474;
    assign _452 = _6231;
    always @(posedge _442) begin
        if (_440)
            _474 <= _473;
        else
            _474 <= _452;
    end
    assign _484 = { _474,
                    _477,
                    _480,
                    _483 };
    assign _485 = _484[175:64];
    assign f_valid0 = _485[111:111];
    assign _499 = f_valid0 & _498;
    assign _521 = _499 & _520;
    assign _847 = _521 & _846;
    assign _931 = _847 & _930;
    assign _978 = _931 & _977;
    assign f_in_eval = _469 == _1524;
    assign _979 = f_in_eval & _978;
    assign _988 = _979 & _987;
    assign f_fire0 = _988 & _1020;
    assign _1398 = f_fire0 | f_fire1;
    assign _1399 = _1398 | f_fire2;
    assign _1499 = _1399 | f_fire3;
    assign _6250 = _1499 ? _6249 : _6247;
    assign _6235 = _469 == _2966;
    assign _6237 = _6235 ? _3768 : _469;
    assign _6233 = _469 == _1524;
    assign _6251 = _6233 ? _6250 : _6237;
    assign _6232 = _469 == _1523;
    assign _6254 = _6232 ? _6253 : _6251;
    assign _454 = host_stop;
    assign _6256 = _454 ? _3768 : _6254;
    assign _6258 = _2890 ? _1523 : _6256;
    assign _455 = _6258;
    always @(posedge _442) begin
        if (_440)
            _469 <= _3768;
        else
            _469 <= _455;
    end
    assign _1557 = _469 == _3768;
    assign _457 = host_verify;
    assign _3935 = _457 & _1557;
    assign _3937 = _3935 & _3936;
    assign _6260 = _3937 ? _2812 : f_sweeping;
    assign _6270 = f_sweeping ? _6269 : _6260;
    assign _458 = _6270;
    always @(posedge _442) begin
        if (_440)
            f_sweeping <= _1370;
        else
            f_sweeping <= _458;
    end
    assign _6283 = f_sweeping ? _6282 : _6276;
    assign _459 = _6283;
    always @(posedge _442) begin
        if (_440)
            f_image_valid <= _1370;
        else
            f_image_valid <= _459;
    end
    assign _461 = host_start;
    assign _2889 = _461 & f_image_valid;
    assign _2890 = _2889 & _2840;
    assign _6318 = _2890 ? _1532 : _6316;
    assign _462 = _6318;
    always @(posedge _442) begin
        if (_440)
            f_pout <= _1532;
        else
            f_pout <= _462;
    end
    assign _3860 = f_pout[7:7];
    assign _464 = host_pin_src;
    assign _3856 = _464[23:21];
    always @* begin
        case (_3856)
        0:
            _3867 <= _3860;
        1:
            _3867 <= f_lane0_out;
        2:
            _3867 <= _3861;
        3:
            _3867 <= _3862;
        4:
            _3867 <= _3864;
        5:
            _3867 <= f_lane1_out;
        6:
            _3867 <= _3865;
        default:
            _3867 <= _3866;
        endcase
    end
    assign _3931 = { _3867,
                     _3876,
                     _3885,
                     _3894,
                     _3903,
                     _3912,
                     _3921,
                     _3930 };
    assign _6320 = _3931 & _6319;
    assign pins_out = _6320;
    assign pins_oe = _3934;
    assign st_running = _3781;
    assign st_in_entry = f_in_fetch;
    assign st_cur_loc = _1507;
    assign st_accepting = _3780;
    assign st_taken = _3778;
    assign st_taken_edge = _3775;
    assign st_viol = _3772;
    assign st_viol_kind = _3769;
    assign st_timestamp = ts_reg;
    assign st_tx_full = _2590;
    assign st_tx_empty = f_tx_empty;
    assign st_rx_data = _3764;
    assign st_rx_empty = _3550;
    assign st_vlog_data = _3548;
    assign st_vlog_empty = _2990;
    assign st_cov_rdata = _2998;
    assign st_irq = _2994;
    assign st_halted_viol = _2925;
    assign st_rx_overflow = _2918;
    assign st_vlog_overflow = _2900;
    assign st_cov_overrun = _2893;
    assign st_host_err = _2874;
    assign st_host_err_cause = _2879;
    assign st_lane_active = _2819;
    assign st_image_valid = f_image_valid;
    assign st_verify_busy = f_sweeping;
    assign st_tx_collision = _2811;
    assign st_drops = _2758;
    assign st_lane_status = _2585;
    assign st_pkt_busy = _270;
    assign st_pkt_rdata = _2439;
    assign st_pkt_cnt = _2433;
    assign st_cnt = _860;
    assign st_crc = _2432;
    assign st_spec_locs = _1580;
    assign ram_rec_addr = _2429;
    assign ram_rec_re = _2407;
    assign ram_rec_we = _2326;
    assign ram_rec_wdata = _2325;
    assign ram_cov_addr = _1576;
    assign ram_cov_re = _1571;
    assign ram_cov_we = _1568;
    assign ram_cov_wdata = _1555;

endmodule
