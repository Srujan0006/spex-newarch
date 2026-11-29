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

    wire [11:0] _1301;
    wire _1298;
    wire _1299;
    wire [11:0] _1300;
    wire _1302;
    wire [11:0] _1303;
    wire [11:0] _1304;
    wire [11:0] _1290;
    wire [11:0] _1088;
    wire [11:0] _1085;
    wire [12:0] _1082;
    wire [9:0] _1079;
    wire [12:0] _1080;
    wire [12:0] _1081;
    wire [2:0] _1075;
    reg [2:0] _1055;
    wire [2:0] _1;
    reg [2:0] _1076;
    wire [12:0] _1077;
    wire [12:0] _1062;
    wire [12:0] _1061;
    wire [15:0] _1056;
    wire _1060;
    wire [12:0] _1063;
    wire [12:0] _2;
    reg [12:0] _1072;
    wire _1078;
    wire [12:0] _1083;
    wire [12:0] _1069;
    wire _1084;
    wire [11:0] _1087;
    wire _1067;
    wire [15:0] _1064;
    wire _1065;
    wire _3;
    reg _1068;
    wire [11:0] _1089;
    wire [11:0] _4;
    reg [11:0] _1291;
    wire [11:0] _1092;
    reg [1:0] _1058;
    reg [15:0] _1059;
    wire [15:0] _1090;
    wire _1091;
    wire [11:0] _1094;
    wire [11:0] _5;
    reg [11:0] _1288;
    wire _1292;
    wire _1293;
    wire [11:0] _1294;
    wire [11:0] _1285;
    wire _1295;
    wire [11:0] _1296;
    wire [7:0] _1283;
    wire _1284;
    wire [11:0] _1297;
    wire [7:0] _1281;
    wire [7:0] _1280;
    wire [1:0] _1275;
    wire [1:0] _1274;
    wire _1208;
    wire _1200;
    wire _1209;
    wire _6;
    reg _1273;
    wire [1:0] _1276;
    wire [6:0] _1270;
    wire [8:0] _1277;
    wire [7:0] _1268;
    wire [8:0] _1269;
    wire [8:0] _1278;
    wire _1279;
    wire [7:0] _1282;
    wire [31:0] _1305;
    wire [31:0] _1250;
    wire [23:0] _1262;
    wire [31:0] _1263;
    wire [31:0] _1264;
    wire [31:0] _7;
    reg [31:0] _1251;
    wire [31:0] _1306;
    wire _1322;
    wire _1320;
    wire _1315;
    wire _1313;
    wire _1312;
    wire _1314;
    wire _1316;
    wire f_host_cov_we;
    wire _1324;
    wire _1323;
    wire _1325;
    wire [7:0] _11;
    reg [7:0] _1343;
    wire [7:0] _1335;
    wire [7:0] _1336;
    wire [7:0] _1337;
    wire [7:0] _12;
    reg [7:0] _1328;
    wire [7:0] _1338;
    wire [7:0] _1339;
    wire [7:0] _1340;
    wire [7:0] _1344;
    wire [127:0] _1349;
    wire [119:0] _1351;
    wire [127:0] _1352;
    wire [127:0] _1353;
    wire [127:0] _14;
    reg [127:0] _1350;
    wire _1363;
    wire [1:0] _1378;
    wire [7:0] _1379;
    wire [7:0] _1376;
    wire [7:0] _1370;
    wire [7:0] _1371;
    wire [7:0] _1372;
    wire [7:0] _18;
    reg [7:0] _1366;
    wire [7:0] _1377;
    wire [2:0] _1360;
    wire _1361;
    wire _1362;
    wire [7:0] _1380;
    wire [7:0] _1552;
    wire [7:0] _1553;
    wire [7:0] _1416;
    wire [7:0] _1414;
    wire [7:0] _1413;
    wire [7:0] _1412;
    wire [7:0] _1411;
    reg [7:0] _1415;
    wire [7:0] _1417;
    wire [7:0] _1418;
    wire [7:0] _1409;
    wire [7:0] _1410;
    wire [7:0] _1419;
    wire [7:0] _1453;
    wire [7:0] _1454;
    wire [7:0] _1456;
    wire [7:0] _1458;
    wire [7:0] _20;
    reg [7:0] f_poe;
    wire [7:0] _1554;
    wire [7:0] _1579;
    wire _1549;
    wire _1548;
    wire _1546;
    wire _1547;
    wire _1545;
    wire _1544;
    wire _1543;
    wire [2:0] _1542;
    reg _1550;
    wire _1540;
    wire _1539;
    wire _1537;
    wire _1538;
    wire _1536;
    wire _1535;
    wire _1534;
    wire [2:0] _1533;
    reg _1541;
    wire _1531;
    wire _1530;
    wire _1528;
    wire _1529;
    wire _1527;
    wire _1526;
    wire _1525;
    wire [2:0] _1524;
    reg _1532;
    wire _1522;
    wire _1521;
    wire _1519;
    wire _1520;
    wire _1518;
    wire _1517;
    wire _1516;
    wire [2:0] _1515;
    reg _1523;
    wire _1513;
    wire _1512;
    wire _1510;
    wire _1511;
    wire _1509;
    wire _1508;
    wire _1507;
    wire [2:0] _1506;
    reg _1514;
    wire _1504;
    wire _1503;
    wire _1501;
    wire _1502;
    wire _1500;
    wire _1499;
    wire _1498;
    wire [2:0] _1497;
    reg _1505;
    wire _1495;
    wire _1494;
    wire _1492;
    wire _1493;
    wire _1491;
    wire _1490;
    wire _1489;
    wire [2:0] _1488;
    reg _1496;
    wire _1486;
    wire _1485;
    wire _1481;
    wire _1482;
    wire _1480;
    wire _1479;
    wire [2:0] _1571;
    wire _1568;
    wire [1:0] _1569;
    wire [3:0] _1570;
    wire [6:0] _1572;
    wire [7:0] _1573;
    wire [7:0] _1574;
    wire _1450;
    wire _1449;
    wire _1448;
    wire _1446;
    wire _1447;
    wire _1444;
    wire _1445;
    wire _1441;
    wire _1442;
    wire _1443;
    wire _1438;
    wire _1439;
    wire _1440;
    wire _1435;
    wire _1434;
    wire _1436;
    wire _1433;
    wire _1437;
    wire [7:0] _1451;
    wire _1420;
    wire _1426;
    wire [7:0] _1452;
    wire [7:0] _1566;
    wire [7:0] _1562;
    wire [7:0] _1560;
    wire [7:0] _1559;
    wire [7:0] _1558;
    wire [7:0] _1557;
    reg [7:0] _1561;
    wire [7:0] _1563;
    wire [7:0] _1564;
    wire [7:0] _1407;
    wire [7:0] _1405;
    wire [7:0] _1404;
    wire [7:0] _1403;
    wire [7:0] _1402;
    reg [7:0] _1406;
    wire [7:0] _1408;
    wire [7:0] _1555;
    wire [7:0] _1556;
    wire [7:0] _1565;
    wire [7:0] _1567;
    wire [7:0] _1575;
    wire [1:0] _1395;
    wire _1396;
    wire _1397;
    wire _1398;
    wire [7:0] _1576;
    wire [7:0] _1578;
    wire [7:0] _22;
    reg [7:0] f_pout;
    wire _1476;
    wire [23:0] _1471;
    wire [2:0] _1472;
    reg _1487;
    wire [7:0] _1551;
    wire [7:0] _1580;
    reg [1:0] _1624;
    wire [3:0] _1631;
    reg _1590;
    wire [3:0] _1597;
    reg [1:0] _1586;
    wire [1:0] _1583;
    wire [3:0] _1587;
    wire [3:0] _1582;
    wire [1:0] _1581;
    reg [3:0] _1632;
    reg _1637;
    wire _5872;
    wire _5871;
    wire [7:0] _5873;
    wire [4:0] _1876;
    wire _1877;
    wire _1878;
    reg [7:0] _1879;
    wire [4:0] _1870;
    wire _1871;
    wire _1872;
    reg [7:0] _1873;
    wire [4:0] _1864;
    wire _1865;
    wire _1866;
    reg [7:0] _1867;
    wire [4:0] _1858;
    wire _1859;
    wire _1860;
    reg [7:0] _1861;
    wire [4:0] _1852;
    wire _1853;
    wire _1854;
    reg [7:0] _1855;
    wire [4:0] _1846;
    wire _1847;
    wire _1848;
    reg [7:0] _1849;
    wire [4:0] _1840;
    wire _1841;
    wire _1842;
    reg [7:0] _1843;
    wire [4:0] _1834;
    wire _1835;
    wire _1836;
    reg [7:0] _1837;
    wire [4:0] _1828;
    wire _1829;
    wire _1830;
    reg [7:0] _1831;
    wire [4:0] _1822;
    wire _1823;
    wire _1824;
    reg [7:0] _1825;
    wire [4:0] _1816;
    wire _1817;
    wire _1818;
    reg [7:0] _1819;
    wire [4:0] _1810;
    wire _1811;
    wire _1812;
    reg [7:0] _1813;
    wire [4:0] _1804;
    wire _1805;
    wire _1806;
    reg [7:0] _1807;
    wire [4:0] _1798;
    wire _1799;
    wire _1800;
    reg [7:0] _1801;
    wire [4:0] _1792;
    wire _1793;
    wire _1794;
    reg [7:0] _1795;
    wire [4:0] _1786;
    wire _1787;
    wire _1788;
    reg [7:0] _1789;
    wire [4:0] _1780;
    wire _1781;
    wire _1782;
    reg [7:0] _1783;
    wire [4:0] _1774;
    wire _1775;
    wire _1776;
    reg [7:0] _1777;
    wire [4:0] _1768;
    wire _1769;
    wire _1770;
    reg [7:0] _1771;
    wire [4:0] _1762;
    wire _1763;
    wire _1764;
    reg [7:0] _1765;
    wire [4:0] _1756;
    wire _1757;
    wire _1758;
    reg [7:0] _1759;
    wire [4:0] _1750;
    wire _1751;
    wire _1752;
    reg [7:0] _1753;
    wire [4:0] _1744;
    wire _1745;
    wire _1746;
    reg [7:0] _1747;
    wire [4:0] _1738;
    wire _1739;
    wire _1740;
    reg [7:0] _1741;
    wire [4:0] _1732;
    wire _1733;
    wire _1734;
    reg [7:0] _1735;
    wire [4:0] _1726;
    wire _1727;
    wire _1728;
    reg [7:0] _1729;
    wire [4:0] _1720;
    wire _1721;
    wire _1722;
    reg [7:0] _1723;
    wire [4:0] _1714;
    wire _1715;
    wire _1716;
    reg [7:0] _1717;
    wire [4:0] _1708;
    wire _1709;
    wire _1710;
    reg [7:0] _1711;
    wire [4:0] _1702;
    wire _1703;
    wire _1704;
    reg [7:0] _1705;
    wire [4:0] _1696;
    wire _1697;
    wire _1698;
    reg [7:0] _1699;
    wire [4:0] _1690;
    wire [4:0] _1673;
    wire [4:0] _1674;
    wire [4:0] _28;
    reg [4:0] _1671;
    wire _1691;
    wire _1692;
    reg [7:0] _1693;
    wire [4:0] _1686;
    wire [4:0] _1687;
    wire [4:0] _29;
    reg [4:0] _1684;
    reg [7:0] _1880;
    wire [7:0] _30;
    wire [7:0] _5864;
    wire [7:0] _5858;
    wire [7:0] _5857;
    wire [7:0] _5856;
    wire [7:0] _5855;
    wire [7:0] _5854;
    wire [2:0] _2242;
    wire _2243;
    wire _2244;
    wire [47:0] _2241;
    reg [47:0] _2245;
    wire [2:0] _2236;
    wire _2237;
    wire _2238;
    reg [47:0] _2239;
    wire [2:0] _2230;
    wire _2231;
    wire _2232;
    reg [47:0] _2233;
    wire _2225;
    wire _2226;
    reg [47:0] _2227;
    wire [2:0] _2218;
    wire _2219;
    wire _2220;
    reg [47:0] _2221;
    wire [2:0] _2212;
    wire _2213;
    wire _2214;
    reg [47:0] _2215;
    wire [2:0] _2206;
    wire _2207;
    wire _2208;
    reg [47:0] _2209;
    wire [2:0] _1889;
    wire [2:0] _1890;
    wire [2:0] _31;
    reg [2:0] _1887;
    wire _2201;
    wire _2202;
    wire [1:0] _1619;
    wire [1:0] _1621;
    wire [2:0] _2181;
    wire [28:0] _1898;
    wire [28:0] _1897;
    wire [28:0] _1900;
    wire [28:0] _1901;
    wire [2:0] _1894;
    wire _1896;
    wire [28:0] _1902;
    wire [28:0] _32;
    reg [28:0] ts_hi_m1;
    wire [28:0] _2179;
    wire [2:0] _1920;
    wire _1916;
    wire _1917;
    wire _1914;
    wire _1918;
    wire [2:0] _1921;
    wire _1911;
    wire _1912;
    wire _1909;
    wire _1908;
    wire _1910;
    wire _1913;
    wire [2:0] _1923;
    wire _1904;
    wire [2:0] _1924;
    wire [2:0] _33;
    reg [2:0] _1907;
    wire _2170;
    wire [2:0] _2172;
    wire [2:0] _1941;
    wire _1937;
    wire _1938;
    wire _1935;
    wire _1939;
    wire [2:0] _1942;
    wire _1932;
    wire _1933;
    wire _1930;
    wire _1929;
    wire _1931;
    wire _1934;
    wire [2:0] _1944;
    wire _1925;
    wire [2:0] _1945;
    wire [2:0] _34;
    reg [2:0] _1928;
    wire _2167;
    wire [2:0] _2169;
    wire [2:0] _2173;
    wire [2:0] _1962;
    wire _1958;
    wire _1959;
    wire _1956;
    wire _1960;
    wire [2:0] _1963;
    wire _1953;
    wire _1954;
    wire _1951;
    wire _1950;
    wire _1952;
    wire _1955;
    wire [2:0] _1965;
    wire _1946;
    wire [2:0] _1966;
    wire [2:0] _35;
    reg [2:0] _1949;
    wire _2163;
    wire [2:0] _2165;
    wire [2:0] _1983;
    wire _1979;
    wire _1980;
    wire _1977;
    wire _1981;
    wire [2:0] _1984;
    wire _1974;
    wire _1975;
    wire _1972;
    wire _1971;
    wire _1973;
    wire _1976;
    wire [2:0] _1986;
    wire _1967;
    wire [2:0] _1987;
    wire [2:0] _36;
    reg [2:0] _1970;
    wire _2160;
    wire [2:0] _2162;
    wire [2:0] _2166;
    wire [2:0] _2174;
    wire [2:0] _2004;
    wire _2000;
    wire _2001;
    wire _1998;
    wire _2002;
    wire [2:0] _2005;
    wire _1995;
    wire _1996;
    wire _1993;
    wire _1992;
    wire _1994;
    wire _1997;
    wire [2:0] _2007;
    wire _1988;
    wire [2:0] _2008;
    wire [2:0] _37;
    reg [2:0] _1991;
    wire _2155;
    wire [2:0] _2157;
    wire [2:0] _2025;
    wire _2021;
    wire _2022;
    wire _2019;
    wire _2023;
    wire [2:0] _2026;
    wire _2016;
    wire _2017;
    wire _2014;
    wire _2013;
    wire _2015;
    wire _2018;
    wire [2:0] _2028;
    wire _2009;
    wire [2:0] _2029;
    wire [2:0] _38;
    reg [2:0] _2012;
    wire _2152;
    wire [2:0] _2154;
    wire [2:0] _2158;
    wire [2:0] _2046;
    wire _2042;
    wire _2043;
    wire _2040;
    wire _2044;
    wire [2:0] _2047;
    wire _2037;
    wire _2038;
    wire _2035;
    wire _2034;
    wire _2036;
    wire _2039;
    wire [2:0] _2049;
    wire _2030;
    wire [2:0] _2050;
    wire [2:0] _39;
    reg [2:0] _2033;
    wire _2148;
    wire [2:0] _2150;
    wire [2:0] _2067;
    wire _2063;
    wire _2064;
    wire _2061;
    wire _2065;
    wire [2:0] _2068;
    wire _2058;
    wire _2059;
    wire _2056;
    wire _2055;
    wire _2057;
    wire _2060;
    wire [2:0] _2070;
    wire _2051;
    wire [2:0] _2071;
    wire [2:0] _40;
    reg [2:0] _2054;
    wire _2145;
    wire [2:0] _2147;
    wire [2:0] _2151;
    wire [2:0] _2159;
    wire [2:0] _2175;
    wire _2140;
    wire _2139;
    wire _2141;
    wire _2137;
    wire _2136;
    wire _2138;
    wire _2142;
    wire _2133;
    wire _2132;
    wire _2134;
    wire _2130;
    wire _2129;
    wire _2131;
    wire _2135;
    wire _2143;
    wire [2:0] _2176;
    wire _2118;
    wire _2117;
    wire _2119;
    wire [2:0] _2121;
    wire _2113;
    wire _2112;
    wire _2114;
    wire [2:0] _2116;
    wire _2122;
    wire [2:0] _2123;
    wire _2106;
    wire _2105;
    wire _2107;
    wire [2:0] _2109;
    wire _2101;
    wire _2100;
    wire _2102;
    wire [2:0] _2104;
    wire _2110;
    wire [2:0] _2111;
    wire _2124;
    wire [2:0] _2125;
    wire _2092;
    wire _2091;
    wire _2093;
    wire [2:0] _2095;
    wire _2087;
    wire _2086;
    wire _2088;
    wire [2:0] _2090;
    wire _2096;
    wire [2:0] _2097;
    wire _2080;
    wire _2079;
    wire _2081;
    wire [2:0] _2083;
    wire _2075;
    wire _2074;
    wire _2076;
    wire [2:0] _2078;
    wire _2084;
    wire [2:0] _2085;
    wire _2098;
    wire [2:0] _2099;
    wire _2126;
    wire [2:0] _2127;
    wire [2:0] _2128;
    wire [2:0] _2177;
    wire [2:0] _2072;
    wire _2178;
    wire [28:0] _2180;
    wire [31:0] _2182;
    wire [47:0] _2183;
    reg [47:0] _2186;
    wire [47:0] _41;
    reg [47:0] _2203;
    wire [2:0] _2196;
    wire [2:0] _2197;
    wire [2:0] _42;
    reg [2:0] _2194;
    reg [47:0] _2246;
    wire [47:0] _43;
    wire [7:0] _5853;
    wire [2:0] _5852;
    reg [7:0] _5859;
    wire [7:0] _5861;
    wire [7:0] _5850;
    wire [7:0] _5849;
    wire [7:0] _5848;
    wire [31:0] _45;
    wire _2247;
    wire _2248;
    wire [31:0] _2250;
    wire [31:0] _46;
    wire [7:0] _5847;
    wire [1:0] _5846;
    reg [7:0] _5851;
    wire [7:0] _5841;
    wire [7:0] _5840;
    wire [7:0] _5839;
    wire [7:0] _5838;
    wire [7:0] _2486;
    wire [7:0] _2487;
    wire _2483;
    wire _2484;
    wire _2476;
    wire _2473;
    wire _2474;
    wire _2470;
    wire _2467;
    wire _2468;
    wire _2469;
    wire _2471;
    wire _2475;
    wire _2477;
    wire _2463;
    wire _2478;
    wire _2485;
    wire [7:0] _2488;
    wire [7:0] _2490;
    wire [7:0] _47;
    reg [7:0] _2481;
    wire [7:0] _2730;
    wire _2726;
    wire _2727;
    wire _2719;
    wire _2716;
    wire _2717;
    wire _2713;
    wire _2710;
    wire _2711;
    wire _2712;
    wire _2714;
    wire _2718;
    wire _2720;
    wire _2462;
    wire _2705;
    wire _2706;
    wire _2721;
    wire _2728;
    wire [7:0] _2731;
    wire [7:0] _2733;
    wire [7:0] _48;
    reg [7:0] _2724;
    wire [7:0] _2769;
    wire _2765;
    wire _2766;
    wire _2759;
    wire _2760;
    wire _2767;
    wire [7:0] _2770;
    wire [7:0] _2772;
    wire [7:0] _49;
    reg [7:0] _2763;
    wire [7:0] _2782;
    wire _2778;
    wire _2779;
    wire _2780;
    wire [7:0] _2783;
    wire [7:0] _2785;
    wire [7:0] _50;
    reg [7:0] _2776;
    wire [7:0] _2814;
    wire _2810;
    wire _2811;
    wire _2812;
    wire [7:0] _2815;
    wire _2799;
    wire _2798;
    wire _2800;
    wire _2801;
    wire _51;
    reg _2253;
    wire [7:0] _2817;
    wire [7:0] _52;
    reg [7:0] _2808;
    wire [39:0] _2818;
    wire [39:0] _53;
    wire [7:0] _5837;
    wire [2:0] _5836;
    reg [7:0] _5843;
    wire [7:0] _5831;
    wire [4:0] _5828;
    wire _5826;
    wire [7:0] _5829;
    wire [7:0] _5825;
    wire [7:0] _5824;
    wire [7:0] _5823;
    wire _2856;
    wire _2834;
    wire _2852;
    wire _2857;
    wire _2859;
    wire _54;
    reg _2855;
    wire _55;
    wire _56;
    wire _57;
    wire [7:0] _5821;
    wire [3:0] _2869;
    wire [3:0] _2868;
    wire _2870;
    wire [7:0] _2871;
    wire [7:0] _2872;
    wire [7:0] _58;
    reg [7:0] _1464;
    wire [3:0] _2874;
    wire [3:0] _2873;
    wire _2875;
    wire [7:0] _2876;
    wire [7:0] _2877;
    wire [7:0] _59;
    reg [7:0] _1467;
    wire [3:0] _2879;
    wire [3:0] _2878;
    wire _2880;
    wire [7:0] _2881;
    wire [7:0] _2882;
    wire [7:0] _60;
    reg [7:0] _1470;
    wire [3:0] _5819;
    reg [7:0] _5834;
    wire [7:0] _5815;
    wire [2:0] _2922;
    wire [2:0] _2904;
    wire [2:0] _2905;
    wire [2:0] _2923;
    wire [2:0] _2925;
    wire [2:0] _2927;
    wire [2:0] _61;
    reg [2:0] _2901;
    wire [7:0] _2974;
    wire [2:0] _2967;
    wire [2:0] _2949;
    wire [2:0] _2950;
    wire [2:0] _2968;
    wire [2:0] _2970;
    wire [2:0] _2972;
    wire [2:0] _62;
    reg [2:0] _2946;
    wire [7:0] _2973;
    wire [15:0] _2975;
    wire [15:0] _63;
    wire [7:0] _5814;
    wire [7:0] _5813;
    wire [7:0] _5812;
    wire [23:0] _2980;
    wire [23:0] _2992;
    wire [3:0] _2989;
    wire [3:0] _2988;
    wire _2990;
    wire _2986;
    wire _2984;
    wire _2987;
    wire _2991;
    wire [23:0] _2993;
    wire [23:0] _2994;
    wire [23:0] _2995;
    wire [23:0] _64;
    reg [23:0] _2981;
    wire [7:0] _5811;
    wire [31:0] _2996;
    wire [31:0] _2997;
    wire [31:0] _65;
    reg [31:0] ts_reg;
    wire [31:0] _66;
    wire [7:0] _5810;
    wire [5:0] _67;
    wire [7:0] _5809;
    wire [2:0] _3063;
    wire [2:0] _3065;
    wire [2:0] _68;
    reg [2:0] _3062;
    wire [2:0] _69;
    wire _3058;
    wire [2:0] _3048;
    wire [2:0] _3045;
    wire [2:0] _3049;
    wire [2:0] _3042;
    wire [2:0] _3050;
    wire _3036;
    wire _3030;
    wire _3031;
    wire _3032;
    wire _3037;
    wire _3026;
    wire _3027;
    wire _3022;
    wire _3024;
    wire _3073;
    wire _3075;
    wire [1:0] _3077;
    wire _3070;
    wire _3072;
    wire [1:0] _3079;
    wire [1:0] _3080;
    wire [1:0] _70;
    reg [1:0] _3018;
    wire _3019;
    wire _3021;
    wire _3025;
    wire _3028;
    wire _71;
    reg _1267;
    wire _3012;
    wire _3011;
    wire _3013;
    wire _3009;
    wire _3006;
    wire _3001;
    wire _3002;
    wire _3003;
    wire _3004;
    wire _3007;
    wire [1:0] _1333;
    wire [1:0] _1332;
    wire _1334;
    wire _3083;
    wire _1247;
    wire _1248;
    wire _3084;
    wire _72;
    reg _1309;
    wire _3008;
    wire _3010;
    wire _3014;
    wire _2998;
    wire _2999;
    wire _3015;
    wire _3029;
    wire _3038;
    wire [2:0] _3051;
    wire _3053;
    wire _3054;
    wire _3059;
    wire _3091;
    wire _3087;
    wire _3086;
    wire _3088;
    wire _3089;
    wire _73;
    reg _2821;
    wire _3093;
    wire _74;
    reg _3057;
    wire _75;
    wire _76;
    wire [7:0] _77;
    reg [7:0] _1207;
    wire [7:0] _1204;
    wire _2803;
    wire _2804;
    wire _3094;
    wire _3095;
    wire _78;
    reg _1199;
    wire _1195;
    wire _1196;
    wire _2802;
    wire _2805;
    wire _3097;
    wire _3099;
    wire _79;
    reg _1630;
    wire _80;
    wire _2773;
    wire _3104;
    wire _3106;
    wire _81;
    reg _3102;
    wire _82;
    wire _3110;
    wire _2757;
    wire _2750;
    wire _2758;
    wire _2703;
    wire _2699;
    wire _2704;
    wire _3107;
    wire _83;
    wire _3108;
    wire _3109;
    wire _3111;
    wire _3113;
    wire _3115;
    wire _84;
    reg _1627;
    wire _85;
    wire [7:0] _5807;
    wire [3:0] _3116;
    wire _3117;
    wire [7:0] _3118;
    wire [7:0] _3119;
    wire [7:0] _86;
    reg [7:0] _1461;
    wire [7:0] _5806;
    wire [7:0] _5804;
    wire [7:0] _5802;
    wire _87;
    wire _88;
    wire _89;
    wire _5799;
    wire _90;
    wire _5798;
    wire _1591;
    wire _1592;
    wire _91;
    wire _3128;
    wire _3129;
    wire _3131;
    wire _3122;
    wire _3121;
    wire _3123;
    wire _3124;
    wire _92;
    reg _3127;
    wire _3133;
    wire _3135;
    wire _93;
    reg _1665;
    wire [3:0] _3155;
    wire [3:0] _3153;
    wire [3:0] _3156;
    wire _2190;
    wire [2:0] _3141;
    wire _3143;
    wire _3139;
    wire _3140;
    wire _3144;
    wire _3147;
    wire _94;
    reg _2189;
    wire _2191;
    wire _1882;
    wire _1883;
    reg _3150;
    wire _95;
    wire _1884;
    wire _3151;
    wire [3:0] _3157;
    reg [3:0] _3160;
    wire [3:0] _96;
    wire _1659;
    wire _1660;
    wire [4:0] _3164;
    wire [3:0] _3162;
    wire [3:0] _3161;
    wire _3163;
    wire [4:0] _3165;
    wire [4:0] _3166;
    wire [4:0] _97;
    reg [4:0] _1652;
    wire [5:0] _1653;
    wire _1654;
    wire _1655;
    wire _1649;
    wire _1656;
    wire [5:0] _1639;
    wire [4:0] _3171;
    wire _3170;
    wire [5:0] _3172;
    wire [3:0] _3168;
    wire [3:0] _3167;
    wire _3169;
    wire [5:0] _3173;
    wire [5:0] _3174;
    wire [5:0] _98;
    reg [5:0] _1640;
    wire [4:0] _1641;
    wire _1643;
    wire [4:0] _1645;
    wire [5:0] _1646;
    wire _1647;
    wire _1648;
    wire _1657;
    wire _1661;
    wire _1662;
    wire _1666;
    wire _99;
    wire _3180;
    wire _3182;
    wire _3178;
    wire _3184;
    wire _3185;
    wire _3186;
    wire _3176;
    wire _3187;
    wire _3189;
    wire _100;
    reg _1596;
    wire _101;
    wire [1:0] _5731;
    wire [1:0] _5727;
    wire _5718;
    wire [1:0] _5720;
    wire _5717;
    wire [1:0] _5722;
    wire _5716;
    wire [1:0] _5724;
    wire [1:0] _5725;
    wire [7:0] _1186;
    wire _1188;
    wire _1179;
    wire [15:0] _1174;
    wire _1175;
    wire _1176;
    wire _1173;
    wire _1177;
    wire _1180;
    wire [3:0] _1170;
    wire _1172;
    wire _1181;
    wire _1168;
    wire _1164;
    wire _1165;
    wire _1162;
    wire _1166;
    wire _1169;
    wire _1160;
    reg [2:0] _1054;
    wire [15:0] _1155;
    wire _1156;
    wire _1153;
    wire _1157;
    wire _1151;
    wire _1158;
    wire _1161;
    wire [1:0] _1150;
    reg _1182;
    wire _1149;
    wire _1183;
    wire _1146;
    wire [3:0] _1144;
    reg _1145;
    wire _1147;
    wire [15:0] _1139;
    wire _1141;
    wire [16:0] _1134;
    wire [15:0] _1130;
    wire [16:0] _1131;
    wire [16:0] _1132;
    reg [16:0] _1135;
    wire _1136;
    wire _1137;
    wire [15:0] _1126;
    wire _1128;
    wire _1043;
    wire [2:0] _1045;
    wire _1040;
    wire [2:0] _1042;
    wire _1046;
    wire [2:0] _1047;
    wire _1035;
    wire [2:0] _1037;
    wire _1032;
    wire [2:0] _1034;
    wire _1038;
    wire [2:0] _1039;
    wire _1048;
    wire [2:0] _1049;
    wire _1025;
    wire [2:0] _1027;
    wire _1022;
    wire [2:0] _1024;
    wire _1028;
    wire [2:0] _1029;
    wire _1017;
    wire [2:0] _1019;
    wire [7:0] _1013;
    wire _1014;
    wire [2:0] _1016;
    wire _1020;
    wire [2:0] _1021;
    wire _1030;
    wire [2:0] _1031;
    wire _1050;
    wire [2:0] _1051;
    wire [13:0] _1118;
    wire [16:0] _1119;
    wire [111:0] _1012;
    wire [15:0] _1116;
    wire [16:0] _1117;
    wire [16:0] _1120;
    reg [16:0] _1123;
    wire [16:0] _1115;
    wire _1124;
    wire _1125;
    wire _1129;
    wire _1138;
    wire [1:0] _1057;
    reg [15:0] _1112;
    wire _1114;
    wire _1142;
    wire [7:0] _1106;
    wire _1108;
    wire _1109;
    wire _1105;
    wire _1110;
    wire [7:0] _1099;
    wire [7:0] _1097;
    wire [7:0] _1098;
    wire [7:0] _1100;
    wire _1102;
    wire _1103;
    wire _1111;
    wire _1143;
    wire _1148;
    wire _1184;
    wire _1185;
    wire _1189;
    wire f_fire3;
    wire [7:0] _691;
    wire _693;
    wire _679;
    wire _675;
    wire _676;
    wire _673;
    wire _677;
    wire _680;
    wire [3:0] _670;
    wire _672;
    wire _681;
    wire _668;
    wire _664;
    wire _665;
    wire _662;
    wire _666;
    wire _669;
    wire _660;
    reg [2:0] _654;
    wire [15:0] _655;
    wire _656;
    wire _650;
    wire _657;
    wire _648;
    wire _658;
    wire _661;
    wire [1:0] _647;
    reg _682;
    wire _646;
    wire _683;
    wire _638;
    wire [3:0] _581;
    reg _637;
    wire _639;
    wire [15:0] _576;
    wire _578;
    wire [15:0] _567;
    wire [16:0] _568;
    wire [16:0] _569;
    reg [16:0] _572;
    wire _573;
    wire _574;
    wire [15:0] _563;
    wire _565;
    wire _529;
    wire [2:0] _549;
    wire _508;
    wire [2:0] _528;
    wire _550;
    wire [2:0] _551;
    wire _485;
    wire [2:0] _505;
    wire _464;
    wire [2:0] _484;
    wire _506;
    wire [2:0] _507;
    wire _552;
    wire [2:0] _553;
    wire _439;
    wire [2:0] _459;
    wire _418;
    wire [2:0] _438;
    wire _460;
    wire [2:0] _461;
    wire _395;
    wire [2:0] _415;
    wire [7:0] _373;
    wire _374;
    wire [2:0] _394;
    wire _416;
    wire [2:0] _417;
    wire _462;
    wire [2:0] _463;
    wire _554;
    wire [2:0] _555;
    wire [16:0] _556;
    wire [111:0] _369;
    wire [15:0] _370;
    wire [16:0] _371;
    wire [16:0] _557;
    reg [16:0] _560;
    wire [16:0] _346;
    wire _561;
    wire _562;
    wire _566;
    wire _575;
    wire [1:0] _332;
    reg [15:0] _342;
    wire _344;
    wire _579;
    wire [7:0] _326;
    wire _328;
    wire _329;
    wire _317;
    wire _330;
    wire [7:0] _310;
    wire [7:0] _308;
    wire [7:0] _309;
    wire [7:0] _311;
    wire _313;
    wire [2:0] _5488;
    wire [5:0] _3195;
    wire _3194;
    wire [5:0] _3196;
    wire [5:0] _3197;
    wire [5:0] _102;
    reg [5:0] _3192;
    wire [5:0] _3222;
    wire [5:0] _3203;
    wire [3:0] _3201;
    wire _3202;
    wire [5:0] _3204;
    wire [5:0] _3205;
    wire [5:0] _103;
    reg [5:0] _3200;
    wire [5:0] _3209;
    wire [5:0] _104;
    reg [5:0] _3208;
    wire _3212;
    wire [5:0] _3213;
    wire [5:0] _3214;
    wire [5:0] _3223;
    wire _3210;
    wire [5:0] _3224;
    wire [5:0] _3225;
    wire [5:0] _105;
    reg [5:0] _1203;
    wire [5:0] _3218;
    wire [5:0] _3217;
    wire [5:0] _3216;
    wire [5:0] _3215;
    reg [5:0] _3219;
    wire _3220;
    wire _3221;
    wire [2:0] _5484;
    wire _5479;
    wire [2:0] _5481;
    wire [7:0] _1614;
    wire _1616;
    wire _1617;
    wire _1612;
    wire _1613;
    wire f_unexp_now;
    wire _3229;
    wire _3230;
    wire _3232;
    wire _3233;
    wire _3228;
    wire _3226;
    wire _3234;
    wire _106;
    reg _1609;
    wire _1610;
    wire [15:0] _5470;
    wire [15:0] _5471;
    wire _5467;
    wire _5468;
    wire _5469;
    wire [15:0] _5472;
    wire [2:0] _5412;
    wire [2:0] _5410;
    wire [2:0] _5409;
    wire [2:0] _5408;
    wire [2:0] _5407;
    wire [7:0] _1000;
    wire _1002;
    wire _993;
    wire _989;
    wire _990;
    wire _987;
    wire _991;
    wire _994;
    wire [3:0] _984;
    wire _986;
    wire _995;
    wire _982;
    wire _978;
    wire _979;
    wire _976;
    wire _980;
    wire _983;
    wire _974;
    reg [2:0] _968;
    wire [15:0] _969;
    wire _970;
    wire _964;
    wire _971;
    wire _962;
    wire _972;
    wire _975;
    wire [1:0] _961;
    reg _996;
    wire _960;
    wire _997;
    wire _957;
    wire [3:0] _955;
    reg _956;
    wire _958;
    wire [15:0] _950;
    wire _952;
    wire [15:0] _941;
    wire [16:0] _942;
    wire [16:0] _943;
    reg [16:0] _946;
    wire _947;
    wire _948;
    wire [15:0] _937;
    wire _939;
    wire _921;
    wire [2:0] _923;
    wire _918;
    wire [2:0] _920;
    wire _924;
    wire [2:0] _925;
    wire _913;
    wire [2:0] _915;
    wire _910;
    wire [2:0] _912;
    wire _916;
    wire [2:0] _917;
    wire _926;
    wire [2:0] _927;
    wire _903;
    wire [2:0] _905;
    wire _900;
    wire [2:0] _902;
    wire _906;
    wire [2:0] _907;
    wire _895;
    wire [2:0] _897;
    wire [7:0] _891;
    wire _892;
    wire [2:0] _894;
    wire _898;
    wire [2:0] _899;
    wire _908;
    wire [2:0] _909;
    wire _928;
    wire [2:0] _929;
    wire [16:0] _930;
    wire [111:0] _887;
    wire [15:0] _888;
    wire [16:0] _889;
    wire [16:0] _931;
    reg [16:0] _934;
    wire [16:0] _886;
    wire _935;
    wire _936;
    wire _940;
    wire _949;
    wire [1:0] _882;
    reg [15:0] _883;
    wire _885;
    wire _953;
    wire [7:0] _876;
    wire _878;
    wire _879;
    wire _875;
    wire _880;
    wire [7:0] _869;
    wire [7:0] _867;
    wire [7:0] _868;
    wire [7:0] _870;
    wire _872;
    wire _873;
    wire _881;
    wire _954;
    wire _959;
    wire _998;
    wire _999;
    wire _1003;
    wire f_fire2;
    wire [1:0] _1007;
    wire [1:0] f_policy;
    wire _726;
    wire [7:0] f_chgmask3;
    wire f_valid3;
    wire [7:0] _716;
    wire [7:0] f_chgmask2;
    wire f_valid2;
    wire [7:0] _710;
    wire [7:0] _704;
    wire [7:0] f_chgmask0;
    wire [7:0] _698;
    wire [7:0] f_watch;
    wire [7:0] _699;
    wire [7:0] _705;
    wire [7:0] _711;
    wire [7:0] f_relevant;
    wire [7:0] _718;
    wire _720;
    wire _721;
    wire f_amb_now;
    wire _723;
    wire _727;
    wire [7:0] _689;
    wire [7:0] _3239;
    wire [7:0] _3240;
    wire _3236;
    wire [7:0] _3238;
    wire _3235;
    wire [7:0] _3241;
    wire [7:0] _3243;
    wire [7:0] _107;
    reg [7:0] _688;
    wire [7:0] f_multi_eff;
    wire [7:0] _862;
    wire _864;
    wire _855;
    wire _851;
    wire _852;
    wire _849;
    wire _853;
    wire _856;
    wire [3:0] _846;
    wire _848;
    wire _857;
    wire _844;
    wire _840;
    wire _841;
    wire _838;
    wire _842;
    wire _845;
    wire _836;
    reg [2:0] _830;
    wire [15:0] _831;
    wire _832;
    wire _826;
    wire _833;
    wire _824;
    wire _834;
    wire _837;
    wire [1:0] _823;
    reg _858;
    wire [1:0] _3244;
    wire [1:0] _3245;
    wire [1:0] _108;
    reg [1:0] _643;
    wire _645;
    wire _822;
    wire _859;
    wire _819;
    wire _3249;
    wire _3247;
    wire _3250;
    wire _3252;
    wire _3254;
    wire _109;
    reg _636;
    wire [15:0] _3269;
    wire [15:0] _3277;
    wire _3279;
    wire _3256;
    wire _3280;
    wire _3282;
    wire _3283;
    wire _3284;
    wire _3285;
    wire _3287;
    wire _3289;
    wire _110;
    reg _633;
    wire _3297;
    wire _3298;
    wire [4:0] _3293;
    wire _3295;
    wire _3290;
    wire _3292;
    wire _3296;
    wire _3299;
    wire [7:0] _3300;
    wire [7:0] _3301;
    wire [7:0] _111;
    reg [7:0] _3275;
    wire _3309;
    wire _3310;
    wire [4:0] _3305;
    wire _3307;
    wire _3302;
    wire _3304;
    wire _3308;
    wire _3311;
    wire [7:0] _3312;
    wire [7:0] _3313;
    wire [7:0] _112;
    reg [7:0] _3272;
    wire [15:0] _3276;
    wire _3321;
    wire _3322;
    wire [4:0] _3317;
    wire _3319;
    wire _3314;
    wire _3316;
    wire _3320;
    wire _3323;
    wire [7:0] _3324;
    wire [7:0] _3325;
    wire [7:0] _113;
    reg [7:0] _3267;
    wire _3333;
    wire _3334;
    wire [4:0] _3329;
    wire _3331;
    wire _3326;
    wire _3328;
    wire _3332;
    wire _3335;
    wire [7:0] _3336;
    wire [7:0] _3337;
    wire [7:0] _114;
    reg [7:0] _3264;
    wire [15:0] _3268;
    wire [15:0] _3376;
    wire [15:0] _3377;
    wire [15:0] _3378;
    wire _3380;
    wire _3351;
    wire _3352;
    wire _3354;
    wire _3355;
    wire _3356;
    wire _3357;
    wire _3359;
    wire _115;
    reg g_crc_bad;
    wire _3353;
    wire _3370;
    wire [5:0] _3368;
    wire _3369;
    wire _3371;
    wire _3372;
    wire _3373;
    wire _3374;
    wire _3375;
    wire _3363;
    wire _3361;
    wire _3360;
    wire _3362;
    wire _3364;
    wire _116;
    reg g_resid_chk;
    wire _3381;
    wire _3383;
    wire _3385;
    wire _117;
    reg _630;
    wire _3389;
    wire _3387;
    wire _3390;
    wire _3392;
    wire _3394;
    wire _118;
    reg _622;
    wire [15:0] _3409;
    wire [15:0] _3417;
    wire _3419;
    wire _3396;
    wire _3420;
    wire _3422;
    wire _3423;
    wire _3424;
    wire _3425;
    wire _3427;
    wire _3429;
    wire _119;
    reg _619;
    wire _3437;
    wire _3438;
    wire [4:0] _3433;
    wire _3435;
    wire _3430;
    wire _3432;
    wire _3436;
    wire _3439;
    wire [7:0] _3440;
    wire [7:0] _3441;
    wire [7:0] _120;
    reg [7:0] _3415;
    wire _3449;
    wire _3450;
    wire [4:0] _3445;
    wire _3447;
    wire _3442;
    wire _3444;
    wire _3448;
    wire _3451;
    wire [7:0] _3452;
    wire [7:0] _3453;
    wire [7:0] _121;
    reg [7:0] _3412;
    wire [15:0] _3416;
    wire _3461;
    wire _3462;
    wire [4:0] _3457;
    wire _3459;
    wire _3454;
    wire _3456;
    wire _3460;
    wire _3463;
    wire [7:0] _3464;
    wire [7:0] _3465;
    wire [7:0] _122;
    reg [7:0] _3407;
    wire _3473;
    wire _3474;
    wire [4:0] _3469;
    wire _3471;
    wire _3466;
    wire _3468;
    wire _3472;
    wire _3475;
    wire [7:0] _3476;
    wire [7:0] _3477;
    wire [7:0] _123;
    reg [7:0] _3404;
    wire [15:0] _3408;
    wire [15:0] _3516;
    wire [15:0] _3517;
    wire [15:0] _3518;
    wire _3520;
    wire _3491;
    wire _3492;
    wire _3494;
    wire _3495;
    wire _3496;
    wire _3497;
    wire _3499;
    wire _124;
    reg g_crc_bad_0;
    wire _3493;
    wire _3510;
    wire _3509;
    wire _3511;
    wire _3512;
    wire _3513;
    wire _3514;
    wire _3515;
    wire _3503;
    wire _3501;
    wire _3500;
    wire _3502;
    wire _3504;
    wire _125;
    reg g_resid_chk_0;
    wire _3521;
    wire _3523;
    wire _3525;
    wire _126;
    reg _616;
    wire [3:0] _3526;
    wire _3527;
    wire [7:0] _3528;
    wire [7:0] _3529;
    wire [7:0] _127;
    reg [7:0] _606;
    wire [6:0] _607;
    wire [6:0] _603;
    wire _608;
    wire [15:0] _600;
    wire _3534;
    wire _3533;
    wire _3535;
    wire _3532;
    wire _3536;
    wire _3531;
    wire _3537;
    wire [14:0] _3530;
    wire [15:0] _3538;
    wire [15:0] _128;
    reg [15:0] _601;
    wire _602;
    wire [5:0] _597;
    wire [5:0] _3557;
    wire [5:0] _3555;
    wire [5:0] _3558;
    wire _1679;
    wire _1680;
    wire _3540;
    wire _3136;
    wire _3137;
    wire _3541;
    wire _3544;
    wire _129;
    reg _1677;
    wire _1681;
    wire _1667;
    wire _3551;
    wire _3547;
    wire _3545;
    wire _3546;
    wire _3548;
    wire _3552;
    wire f_rx_push;
    wire _1668;
    wire _3553;
    wire [5:0] _3559;
    reg [5:0] _3562;
    wire [5:0] _131;
    wire _598;
    wire _594;
    wire [6:0] _5223;
    wire [7:0] _5224;
    wire _5221;
    wire _5220;
    wire _5219;
    wire _5218;
    wire _5217;
    wire _5216;
    wire _5215;
    wire _5214;
    wire [7:0] _5222;
    wire [5:0] _5206;
    wire [5:0] _5204;
    wire [5:0] _5207;
    wire _2461;
    wire _3588;
    wire _3585;
    wire _3568;
    wire _132;
    reg _3035;
    wire _3586;
    wire _2456;
    wire [2:0] _2450;
    wire _2445;
    wire g_tx_bit;
    wire _2446;
    wire _2447;
    wire _2448;
    wire [2:0] _2451;
    wire _2453;
    wire _2454;
    wire _2425;
    wire _2455;
    wire _2457;
    wire _2421;
    wire [5:0] _2408;
    wire _2413;
    wire _2414;
    wire [9:0] _2404;
    wire _2406;
    wire _2407;
    wire _2415;
    wire _5189;
    wire _5190;
    wire [1:0] _5193;
    wire _5182;
    wire _5183;
    wire _5184;
    wire _5185;
    wire [1:0] _5187;
    wire [2:0] _5168;
    wire [2:0] _5165;
    wire _5161;
    wire _5159;
    wire _5160;
    wire _5162;
    wire [2:0] _5166;
    wire _5157;
    wire [2:0] _5169;
    wire _5170;
    wire [2:0] _5151;
    wire _5147;
    wire _5145;
    wire _5146;
    wire _5148;
    wire [2:0] _5152;
    wire _5143;
    wire [2:0] _5154;
    wire _5155;
    wire _5171;
    wire _5172;
    wire _5173;
    wire _5139;
    wire _5137;
    wire _5140;
    wire [15:0] _5132;
    wire _5133;
    wire _5130;
    wire _5134;
    wire _5128;
    wire _5129;
    wire _5135;
    wire _5141;
    wire _5174;
    wire [1:0] _5176;
    wire [1:0] _5178;
    wire [1:0] _5124;
    wire _5120;
    wire [1:0] _5122;
    wire [1:0] _5125;
    wire _3808;
    wire _3809;
    wire _133;
    reg _3571;
    wire _3821;
    wire _3819;
    wire _3820;
    reg _3822;
    wire _3823;
    wire _3824;
    wire _3816;
    wire _3813;
    wire _3810;
    wire _3811;
    wire _3814;
    wire _3815;
    wire _3817;
    wire _3825;
    wire _3827;
    wire _3829;
    wire _3831;
    wire _3833;
    wire _134;
    reg f_lane0_out;
    wire _2896;
    wire _2897;
    wire _2342;
    wire _2339;
    wire _2332;
    wire _2340;
    wire _2343;
    wire _2366;
    wire _2892;
    wire _2893;
    wire _2889;
    wire _2887;
    wire _3020;
    wire _5095;
    wire _5096;
    wire [1:0] _5099;
    wire _5088;
    wire _5089;
    wire _5090;
    wire _5091;
    wire [1:0] _5093;
    wire [2:0] _5074;
    wire [2:0] _5071;
    wire _5067;
    wire _5065;
    wire _5066;
    wire _5068;
    wire [2:0] _5072;
    wire _5063;
    wire [2:0] _5075;
    wire _5076;
    wire [2:0] _5057;
    wire _5053;
    wire _5051;
    wire _5052;
    wire _5054;
    wire [2:0] _5058;
    wire _5049;
    wire [2:0] _5060;
    wire _5061;
    wire _5077;
    wire _5078;
    wire _5079;
    wire _5045;
    wire _5043;
    wire _5046;
    wire [15:0] _5038;
    wire _5039;
    wire _5036;
    wire _5040;
    wire _5034;
    wire _5035;
    wire _5041;
    wire _5047;
    wire _5080;
    wire [1:0] _5082;
    wire [1:0] _5084;
    wire [1:0] _5030;
    wire _5026;
    wire [1:0] _5028;
    wire [1:0] _5031;
    wire _3865;
    wire _3866;
    wire _135;
    reg _3836;
    wire _4893;
    wire _4891;
    wire _4892;
    reg _4894;
    wire [2:0] _2618;
    wire [2:0] _4863;
    wire [2:0] _4864;
    wire [2:0] _4859;
    wire _4855;
    wire _4853;
    wire _4854;
    wire _4856;
    wire [2:0] _4860;
    wire _4851;
    wire [2:0] _4865;
    wire [2:0] _4866;
    wire [2:0] _4845;
    wire [2:0] _4846;
    wire [2:0] _4841;
    wire _3861;
    wire _3860;
    wire _3859;
    wire _3858;
    wire _3857;
    wire _3856;
    wire _3855;
    wire _3851;
    wire _3850;
    wire _3849;
    wire _3848;
    wire _3847;
    wire _3846;
    wire _3845;
    wire _3780;
    wire _3781;
    reg [7:0] _3782;
    wire _3774;
    wire _3775;
    reg [7:0] _3776;
    wire _3768;
    wire _3769;
    reg [7:0] _3770;
    wire _3762;
    wire _3763;
    reg [7:0] _3764;
    wire _3756;
    wire _3757;
    reg [7:0] _3758;
    wire _3750;
    wire _3751;
    reg [7:0] _3752;
    wire _3744;
    wire _3745;
    reg [7:0] _3746;
    wire _3738;
    wire _3739;
    reg [7:0] _3740;
    wire _3732;
    wire _3733;
    reg [7:0] _3734;
    wire _3726;
    wire _3727;
    reg [7:0] _3728;
    wire _3720;
    wire _3721;
    reg [7:0] _3722;
    wire _3714;
    wire _3715;
    reg [7:0] _3716;
    wire _3708;
    wire _3709;
    reg [7:0] _3710;
    wire _3702;
    wire _3703;
    reg [7:0] _3704;
    wire _3696;
    wire _3697;
    reg [7:0] _3698;
    wire _3690;
    wire _3691;
    reg [7:0] _3692;
    wire _3684;
    wire _3685;
    reg [7:0] _3686;
    wire _3678;
    wire _3679;
    reg [7:0] _3680;
    wire _3672;
    wire _3673;
    reg [7:0] _3674;
    wire _3666;
    wire _3667;
    reg [7:0] _3668;
    wire _3660;
    wire _3661;
    reg [7:0] _3662;
    wire _3654;
    wire _3655;
    reg [7:0] _3656;
    wire _3648;
    wire _3649;
    reg [7:0] _3650;
    wire _3642;
    wire _3643;
    reg [7:0] _3644;
    wire _3636;
    wire _3637;
    reg [7:0] _3638;
    wire _3630;
    wire _3631;
    reg [7:0] _3632;
    wire _3624;
    wire _3625;
    reg [7:0] _3626;
    wire _3618;
    wire _3619;
    reg [7:0] _3620;
    wire _3612;
    wire _3613;
    reg [7:0] _3614;
    wire _3606;
    wire _3607;
    reg [7:0] _3608;
    wire _3600;
    wire _3601;
    reg [7:0] _3602;
    wire [4:0] _3868;
    wire [4:0] _3869;
    wire [4:0] _136;
    reg [4:0] _3592;
    wire _3594;
    wire _3595;
    wire [7:0] _3933;
    wire [7:0] _3934;
    wire [7:0] _3884;
    wire [7:0] _3882;
    wire [7:0] _3885;
    wire [7:0] _137;
    reg [7:0] _3874;
    wire [7:0] _3880;
    wire [7:0] _3881;
    wire [7:0] _3926;
    wire [7:0] _3893;
    wire [7:0] _3891;
    wire [7:0] _3894;
    wire [7:0] _138;
    reg [7:0] _3890;
    wire [6:0] _3911;
    wire [7:0] _3912;
    wire [6:0] _3909;
    wire _3907;
    wire _3906;
    wire _3905;
    wire _3904;
    wire _3903;
    wire _3902;
    wire _3901;
    wire _3900;
    wire [2:0] _3898;
    wire [2:0] _3897;
    wire [2:0] _3896;
    wire [2:0] _3895;
    reg [2:0] _3899;
    reg _3908;
    wire [7:0] _3910;
    reg [7:0] _3913;
    wire [7:0] _3914;
    wire [7:0] _139;
    reg [7:0] _593;
    wire _3892;
    wire _3918;
    wire _3886;
    wire _3887;
    wire _3916;
    wire [1:0] _2740;
    wire [1:0] _2739;
    wire [1:0] _2738;
    wire [1:0] _2737;
    reg [1:0] _2741;
    wire [1:0] _2743;
    wire _2745;
    wire _2746;
    reg f_eng_push;
    wire _2755;
    wire _2752;
    wire _2753;
    wire _2751;
    wire _2754;
    wire _2756;
    wire _3919;
    wire _140;
    reg _2736;
    wire [7:0] _3925;
    wire _3883;
    wire _3923;
    wire _2696;
    wire [2:0] _2690;
    wire _2685;
    wire g_tx_bit_0;
    wire _2686;
    wire _2687;
    wire _2688;
    wire [2:0] _2691;
    wire _2693;
    wire _2694;
    wire _2665;
    wire _2695;
    wire _2697;
    wire _2661;
    wire _2662;
    wire _2698;
    wire _3870;
    wire _3871;
    wire _3921;
    wire _3924;
    wire _141;
    reg _2493;
    wire _2701;
    wire _2700;
    wire _2702;
    wire [7:0] _3927;
    wire [7:0] _3935;
    wire [7:0] _142;
    wire [7:0] _143;
    wire _3564;
    wire _3565;
    wire [7:0] _3936;
    wire [7:0] _144;
    reg [7:0] _3581;
    wire [7:0] _3582;
    reg [7:0] _3596;
    wire [4:0] _4465;
    wire _4462;
    wire _2849;
    wire _2848;
    wire _2850;
    wire _2841;
    wire _2838;
    wire [2:0] _2378;
    wire [2:0] _4333;
    wire [2:0] _4334;
    wire [2:0] _4329;
    wire _4325;
    wire _4323;
    wire _4324;
    wire _4326;
    wire [2:0] _4330;
    wire _4321;
    wire [2:0] _4335;
    wire [2:0] _4336;
    wire [2:0] _4315;
    wire [2:0] _4316;
    wire [2:0] _4311;
    wire _4307;
    wire _4305;
    wire _4306;
    wire _4308;
    wire [2:0] _4312;
    wire _4303;
    wire [2:0] _4317;
    wire [7:0] _3956;
    wire [7:0] _3957;
    wire [7:0] _145;
    reg [7:0] g_lim;
    wire [15:0] _2400;
    wire _3965;
    wire _3966;
    wire [4:0] _3961;
    wire _3963;
    wire _3958;
    wire _3960;
    wire _3964;
    wire _3967;
    wire [7:0] _3968;
    wire [7:0] _3969;
    wire [7:0] _146;
    reg [7:0] _2394;
    wire _3977;
    wire _3978;
    wire [4:0] _3973;
    wire _3975;
    wire _3970;
    wire _3972;
    wire _3976;
    wire _3979;
    wire [7:0] _3980;
    wire [7:0] _3981;
    wire [7:0] _147;
    reg [7:0] _2391;
    wire [15:0] _2395;
    wire [14:0] _3400;
    wire [15:0] _3401;
    wire [15:0] _3982;
    wire [15:0] _3983;
    wire [15:0] _3984;
    wire [15:0] _3986;
    wire [15:0] _148;
    reg [15:0] g_sr;
    wire [3:0] _3948;
    wire _3994;
    wire _3995;
    wire [4:0] _3990;
    wire _3992;
    wire _3987;
    wire _3989;
    wire _3993;
    wire _3996;
    wire [7:0] _3997;
    wire [7:0] _3998;
    wire [7:0] _149;
    reg [7:0] _3946;
    wire [3:0] _3947;
    wire _3949;
    wire [3:0] _3950;
    wire [7:0] _3952;
    wire [5:0] _2412;
    wire [7:0] _3942;
    wire [7:0] _3953;
    wire [15:0] _3954;
    wire _3955;
    wire _4024;
    wire [5:0] _4006;
    wire _4011;
    wire [9:0] _4002;
    wire _4004;
    wire _4000;
    wire _3999;
    wire _4001;
    wire _4005;
    wire _4012;
    wire _4014;
    wire _4015;
    wire _4016;
    wire _4017;
    wire _4018;
    wire _4020;
    wire _4022;
    wire _150;
    reg g_len_cap;
    wire _4025;
    wire _4027;
    wire _151;
    reg g_len_known;
    wire [15:0] _2401;
    wire [15:0] _4295;
    wire [15:0] _4296;
    wire [15:0] _4297;
    wire _4278;
    wire _3804;
    wire _3803;
    wire _3802;
    wire _3801;
    wire _3800;
    wire _3799;
    wire _3798;
    wire _3794;
    wire _3793;
    wire _3792;
    wire _3791;
    wire _3790;
    wire _3789;
    wire _3788;
    wire [7:0] _3785;
    wire [6:0] _3930;
    wire [7:0] _3931;
    wire [6:0] _3928;
    wire [7:0] _3929;
    wire [7:0] _3932;
    wire [7:0] _4032;
    wire [7:0] _4033;
    wire [7:0] _4034;
    wire [7:0] _4035;
    wire [7:0] _4028;
    wire [7:0] _4029;
    wire [7:0] _4030;
    wire [7:0] _4031;
    wire [7:0] _4036;
    wire [7:0] _152;
    reg [7:0] g_byte;
    wire [7:0] _3786;
    wire _3787;
    wire [7:0] _3795;
    wire _3572;
    wire [7:0] _3796;
    wire _3797;
    wire [2:0] _4044;
    wire [2:0] _4045;
    wire [2:0] _4046;
    wire [2:0] _4047;
    wire [2:0] _4048;
    wire [2:0] _4038;
    wire [2:0] _4039;
    wire [2:0] _4040;
    wire [2:0] _4041;
    wire [2:0] _4042;
    wire [2:0] _4049;
    wire [2:0] _4051;
    wire [2:0] _153;
    reg [2:0] g_bitpos;
    reg _3805;
    wire _3489;
    wire _4062;
    wire _4063;
    wire [4:0] _4058;
    wire _4060;
    wire _4055;
    wire _4057;
    wire _4061;
    wire _4064;
    wire [7:0] _4065;
    wire [7:0] _4066;
    wire [7:0] _154;
    reg [7:0] _4054;
    wire _4077;
    wire _4078;
    wire [4:0] _4073;
    wire _4075;
    wire _4070;
    wire _4072;
    wire _4076;
    wire _4079;
    wire [7:0] _4080;
    wire [7:0] _4081;
    wire [7:0] _155;
    reg [7:0] _4069;
    wire _4092;
    wire _4093;
    wire [4:0] _4088;
    wire _4090;
    wire _4085;
    wire _4087;
    wire _4091;
    wire _4094;
    wire [7:0] _4095;
    wire [7:0] _4096;
    wire [7:0] _156;
    reg [7:0] _4084;
    wire _4107;
    wire _4108;
    wire [4:0] _4103;
    wire _4105;
    wire _4100;
    wire _4102;
    wire _4106;
    wire _4109;
    wire [7:0] _4110;
    wire [7:0] _4111;
    wire [7:0] _157;
    reg [7:0] _4099;
    wire [31:0] _4272;
    wire [30:0] _4265;
    wire [31:0] _4267;
    wire _4258;
    wire _4259;
    wire [31:0] _4261;
    wire [30:0] _4255;
    wire [31:0] _4257;
    wire [31:0] _4262;
    wire _4119;
    wire _4120;
    wire [4:0] _4115;
    wire _4117;
    wire _4112;
    wire _4114;
    wire _4118;
    wire _4121;
    wire [7:0] _4122;
    wire [7:0] _4123;
    wire [7:0] _158;
    reg [7:0] _4009;
    wire [5:0] _4010;
    wire [5:0] _4251;
    wire _4252;
    wire _4253;
    wire [9:0] _4246;
    wire _4248;
    wire _4249;
    wire _4131;
    wire _4132;
    wire [4:0] _4127;
    wire _4129;
    wire _4124;
    wire _4126;
    wire _4130;
    wire _4133;
    wire [7:0] _4134;
    wire [7:0] _4135;
    wire [7:0] _159;
    reg [7:0] _2411;
    wire _3395;
    wire _4245;
    wire _4250;
    wire _4254;
    wire [31:0] _4263;
    wire [31:0] _4264;
    wire _4146;
    wire _4147;
    wire [4:0] _4142;
    wire _4144;
    wire _4139;
    wire _4141;
    wire _4145;
    wire _4148;
    wire [7:0] _4149;
    wire [7:0] _4150;
    wire [7:0] _160;
    reg [7:0] _4138;
    wire [5:0] _4165;
    wire [5:0] _4160;
    wire [5:0] _4161;
    wire [5:0] _4162;
    wire [5:0] _4163;
    wire [5:0] _4154;
    wire [5:0] _4155;
    wire [5:0] _4156;
    wire [5:0] _4157;
    wire [5:0] _4158;
    wire [5:0] _4164;
    wire [5:0] _4166;
    wire [5:0] _4168;
    wire [5:0] _161;
    reg [5:0] g_left;
    wire _2441;
    wire _2442;
    wire _3482;
    wire _3481;
    wire _3483;
    wire _3484;
    wire [31:0] _4268;
    wire _2381;
    wire [31:0] _4269;
    wire [31:0] _4270;
    wire _4179;
    wire _4180;
    wire [4:0] _4175;
    wire _4177;
    wire _4172;
    wire _4174;
    wire _4178;
    wire _4181;
    wire [7:0] _4182;
    wire [7:0] _4183;
    wire [7:0] _162;
    reg [7:0] _4171;
    wire _4194;
    wire _4195;
    wire [4:0] _4190;
    wire _4192;
    wire _4187;
    wire _4189;
    wire _4193;
    wire _4196;
    wire [7:0] _4197;
    wire [7:0] _4198;
    wire [7:0] _163;
    reg [7:0] _4186;
    wire _4209;
    wire _4210;
    wire [4:0] _4205;
    wire _4207;
    wire _4202;
    wire _4204;
    wire _4208;
    wire _4211;
    wire [7:0] _4212;
    wire [7:0] _4213;
    wire [7:0] _164;
    reg [7:0] _4201;
    wire _4224;
    wire _4225;
    wire [4:0] _4220;
    wire _4222;
    wire _4217;
    wire _4219;
    wire _4223;
    wire _4226;
    wire [7:0] _4227;
    wire [7:0] _4228;
    wire [7:0] _165;
    reg [7:0] _4216;
    wire [31:0] _4238;
    wire _4235;
    wire _4236;
    wire [31:0] _4239;
    wire [30:0] _4232;
    wire [31:0] _4234;
    wire [31:0] _4240;
    wire [30:0] _4229;
    wire [31:0] _4231;
    wire [31:0] _4241;
    wire [31:0] _4242;
    wire [31:0] _4243;
    wire [31:0] _4244;
    wire [31:0] _4271;
    wire [31:0] _4273;
    wire [31:0] _4275;
    wire [31:0] _166;
    reg [31:0] g_crc;
    wire _3488;
    wire _3490;
    wire _3806;
    wire _3807;
    wire _4276;
    wire _4277;
    wire _4279;
    wire _4281;
    wire _167;
    reg g_last;
    wire _2916;
    wire _2913;
    wire _2917;
    wire _4283;
    wire _4284;
    wire _4285;
    wire _4287;
    wire _168;
    reg g_prev;
    wire _2910;
    wire _2907;
    wire _2911;
    wire _2918;
    wire _2919;
    wire _2920;
    wire [15:0] _4298;
    wire [15:0] _4289;
    wire [15:0] _4290;
    wire [15:0] _4291;
    wire [15:0] _4292;
    wire [15:0] _4293;
    wire [15:0] _4299;
    wire [15:0] _4301;
    wire [15:0] _169;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _2436;
    wire _2443;
    wire [2:0] _4318;
    wire [2:0] _4319;
    wire [2:0] _4337;
    wire [2:0] _4339;
    wire [2:0] _170;
    reg [2:0] g_run;
    wire _2379;
    wire _4347;
    wire _4348;
    wire [4:0] _4343;
    wire _4345;
    wire _4340;
    wire _4342;
    wire _4346;
    wire _4349;
    wire [7:0] _4350;
    wire [7:0] _4351;
    wire [7:0] _171;
    reg [7:0] _2370;
    wire [1:0] _2371;
    wire _2373;
    wire _2374;
    wire _2380;
    wire _2835;
    wire _2836;
    wire _2839;
    wire _2363;
    wire _2364;
    reg _2360;
    wire _2361;
    wire _2353;
    wire _2352;
    wire _2351;
    wire _2350;
    wire _2349;
    wire _2348;
    wire _2347;
    wire _2346;
    wire [2:0] _2345;
    reg _2354;
    reg _2357;
    wire _2362;
    wire _2344;
    wire _2365;
    wire _2431;
    wire _2429;
    wire _2330;
    wire [13:0] _2321;
    wire [15:0] _2322;
    wire [14:0] _2318;
    wire [15:0] _2319;
    wire [15:0] _2323;
    wire [14:0] _2315;
    wire [15:0] _2316;
    wire _2313;
    wire [15:0] _2324;
    reg [15:0] _2327;
    wire _2328;
    wire [13:0] _2305;
    wire [15:0] _2306;
    reg [15:0] _2309;
    wire _4436;
    wire _4437;
    wire [15:0] _4438;
    wire [15:0] _4440;
    wire [15:0] _4442;
    wire _4420;
    wire [14:0] _2334;
    wire [15:0] _2335;
    reg [15:0] _2338;
    wire [16:0] _4416;
    wire _4417;
    wire [16:0] _4410;
    reg [16:0] _4413;
    wire [16:0] _4405;
    wire _4359;
    wire _4360;
    wire [4:0] _4355;
    wire _4357;
    wire _4352;
    wire _4354;
    wire _4358;
    wire _4361;
    wire [7:0] _4362;
    wire [7:0] _4363;
    wire [7:0] _172;
    reg [7:0] _2303;
    wire _4371;
    wire _4372;
    wire [4:0] _4367;
    wire _4369;
    wire _4364;
    wire _4366;
    wire _4370;
    wire _4373;
    wire [7:0] _4374;
    wire [7:0] _4375;
    wire [7:0] _173;
    reg [7:0] _2300;
    wire [15:0] _2304;
    wire [16:0] _4404;
    wire [16:0] _4406;
    reg [16:0] _4409;
    wire _4386;
    wire _4387;
    wire [4:0] _4382;
    wire _4384;
    wire _4379;
    wire _4381;
    wire _4385;
    wire _4388;
    wire [7:0] _4389;
    wire [7:0] _4390;
    wire [7:0] _174;
    reg [7:0] _4378;
    wire [8:0] _4424;
    wire [7:0] _4426;
    wire [7:0] _4427;
    wire [7:0] _4428;
    wire [7:0] _4430;
    wire [7:0] _175;
    reg [7:0] _4398;
    wire [8:0] _4423;
    wire [8:0] _4425;
    wire _4431;
    wire _4432;
    wire _4433;
    wire _4435;
    wire _176;
    reg _4403;
    wire [16:0] _4414;
    wire [16:0] _4400;
    wire _4415;
    wire _4418;
    wire _4421;
    wire _4399;
    wire _4422;
    wire [15:0] _4444;
    wire _4394;
    wire _4392;
    wire _613;
    wire _4391;
    wire _4393;
    wire _4395;
    wire [15:0] _4445;
    wire [15:0] _4447;
    wire [15:0] _177;
    reg [15:0] _2296;
    wire _2310;
    wire _2311;
    wire _2293;
    wire _2312;
    wire _2329;
    wire _2331;
    wire _2432;
    wire [1:0] _2287;
    wire _2289;
    wire _2290;
    wire _2286;
    wire _2291;
    wire _2283;
    reg _2280;
    wire _2273;
    wire _2272;
    wire _2271;
    wire _2270;
    wire _2269;
    wire _2268;
    wire _2267;
    wire _2266;
    wire _4455;
    wire _4456;
    wire [4:0] _4451;
    wire _4453;
    wire _4448;
    wire _4450;
    wire _4454;
    wire _4457;
    wire [7:0] _4458;
    wire [7:0] _4459;
    wire [7:0] _178;
    reg [7:0] _2264;
    wire [2:0] _2265;
    reg _2274;
    reg _2277;
    wire _2281;
    wire _2282;
    wire _2284;
    wire _2292;
    wire _2433;
    wire _2261;
    wire _2434;
    wire _2426;
    wire _2427;
    wire _2435;
    wire _2840;
    wire _2842;
    wire _2851;
    wire _2832;
    wire _2830;
    wire _2833;
    wire _4460;
    wire _4461;
    wire _179;
    wire _4463;
    wire [4:0] _4466;
    wire [4:0] _180;
    reg [4:0] _3578;
    reg [7:0] _3783;
    wire [7:0] _3842;
    wire [6:0] _3877;
    wire [7:0] _3878;
    wire [6:0] _3875;
    wire [7:0] _3876;
    wire [7:0] _3879;
    wire [7:0] _4471;
    wire [7:0] _4472;
    wire [7:0] _4473;
    wire [7:0] _4474;
    wire [7:0] _4467;
    wire [7:0] _4468;
    wire [7:0] _4469;
    wire [7:0] _4470;
    wire [7:0] _4475;
    wire [7:0] _181;
    reg [7:0] g_byte_0;
    wire _2846;
    wire _2843;
    wire _2844;
    wire _2847;
    wire [7:0] _3843;
    wire _3844;
    wire [7:0] _3852;
    wire _3837;
    wire [7:0] _3853;
    wire _3854;
    wire [2:0] _4483;
    wire [5:0] _2648;
    wire _2653;
    wire _2654;
    wire [9:0] _2644;
    wire _2646;
    wire _2647;
    wire _2655;
    wire _2656;
    wire [2:0] _4484;
    wire [2:0] _4485;
    wire [2:0] _4486;
    wire [2:0] _4487;
    wire [2:0] _4477;
    wire [2:0] _4478;
    wire [2:0] _4479;
    wire [2:0] _4480;
    wire [2:0] _4481;
    wire [2:0] _4488;
    wire [2:0] _4490;
    wire [2:0] _182;
    reg [2:0] g_bitpos_0;
    reg _3862;
    wire _3349;
    wire _4501;
    wire _4502;
    wire [4:0] _4497;
    wire _4499;
    wire _4494;
    wire _4496;
    wire _4500;
    wire _4503;
    wire [7:0] _4504;
    wire [7:0] _4505;
    wire [7:0] _183;
    reg [7:0] _4493;
    wire _4516;
    wire _4517;
    wire [4:0] _4512;
    wire _4514;
    wire _4509;
    wire _4511;
    wire _4515;
    wire _4518;
    wire [7:0] _4519;
    wire [7:0] _4520;
    wire [7:0] _184;
    reg [7:0] _4508;
    wire _4531;
    wire _4532;
    wire [4:0] _4527;
    wire _4529;
    wire _4524;
    wire _4526;
    wire _4530;
    wire _4533;
    wire [7:0] _4534;
    wire [7:0] _4535;
    wire [7:0] _185;
    reg [7:0] _4523;
    wire _4546;
    wire _4547;
    wire [4:0] _4542;
    wire _4544;
    wire _4539;
    wire _4541;
    wire _4545;
    wire _4548;
    wire [7:0] _4549;
    wire [7:0] _4550;
    wire [7:0] _186;
    reg [7:0] _4538;
    wire [31:0] _4691;
    wire [30:0] _4684;
    wire [31:0] _4686;
    wire _4677;
    wire _4678;
    wire [31:0] _4680;
    wire [30:0] _4674;
    wire [31:0] _4676;
    wire [31:0] _4681;
    wire [5:0] _4666;
    wire _4671;
    wire _4672;
    wire [9:0] _4661;
    wire _4663;
    wire _4664;
    wire _4660;
    wire _4665;
    wire _4673;
    wire [31:0] _4682;
    wire [31:0] _4683;
    wire _4561;
    wire _4562;
    wire [4:0] _4557;
    wire _4559;
    wire _4554;
    wire _4556;
    wire _4560;
    wire _4563;
    wire [7:0] _4564;
    wire [7:0] _4565;
    wire [7:0] _187;
    reg [7:0] _4553;
    wire [5:0] _4580;
    wire [5:0] _4575;
    wire [5:0] _4576;
    wire [5:0] _4577;
    wire [5:0] _4578;
    wire [5:0] _4569;
    wire [5:0] _4570;
    wire [5:0] _4571;
    wire [5:0] _4572;
    wire [5:0] _4573;
    wire [5:0] _4579;
    wire [5:0] _4581;
    wire [5:0] _4583;
    wire [5:0] _188;
    reg [5:0] g_left_0;
    wire _2681;
    wire _2682;
    wire _3342;
    wire _3341;
    wire _3343;
    wire _3344;
    wire [31:0] _4687;
    wire [31:0] _4688;
    wire [31:0] _4689;
    wire _4594;
    wire _4595;
    wire [4:0] _4590;
    wire _4592;
    wire _4587;
    wire _4589;
    wire _4593;
    wire _4596;
    wire [7:0] _4597;
    wire [7:0] _4598;
    wire [7:0] _189;
    reg [7:0] _4586;
    wire _4609;
    wire _4610;
    wire [4:0] _4605;
    wire _4607;
    wire _4602;
    wire _4604;
    wire _4608;
    wire _4611;
    wire [7:0] _4612;
    wire [7:0] _4613;
    wire [7:0] _190;
    reg [7:0] _4601;
    wire _4624;
    wire _4625;
    wire [4:0] _4620;
    wire _4622;
    wire _4617;
    wire _4619;
    wire _4623;
    wire _4626;
    wire [7:0] _4627;
    wire [7:0] _4628;
    wire [7:0] _191;
    reg [7:0] _4616;
    wire _4639;
    wire _4640;
    wire [4:0] _4635;
    wire _4637;
    wire _4632;
    wire _4634;
    wire _4638;
    wire _4641;
    wire [7:0] _4642;
    wire [7:0] _4643;
    wire [7:0] _192;
    reg [7:0] _4631;
    wire [31:0] _4653;
    wire _4650;
    wire _4651;
    wire [31:0] _4654;
    wire [30:0] _4647;
    wire [31:0] _4649;
    wire [31:0] _4655;
    wire [30:0] _4644;
    wire [31:0] _4646;
    wire [31:0] _4656;
    wire [31:0] _4657;
    wire [31:0] _4658;
    wire [31:0] _4659;
    wire [31:0] _4690;
    wire [31:0] _4692;
    wire [31:0] _4694;
    wire [31:0] _193;
    reg [31:0] g_crc_0;
    wire _3348;
    wire _3350;
    wire [7:0] _4714;
    wire [7:0] _4715;
    wire [7:0] _194;
    reg [7:0] g_lim_0;
    wire [15:0] _2640;
    wire _4723;
    wire _4724;
    wire [4:0] _4719;
    wire _4721;
    wire _4716;
    wire _4718;
    wire _4722;
    wire _4725;
    wire [7:0] _4726;
    wire [7:0] _4727;
    wire [7:0] _195;
    reg [7:0] _2634;
    wire _4735;
    wire _4736;
    wire [4:0] _4731;
    wire _4733;
    wire _4728;
    wire _4730;
    wire _4734;
    wire _4737;
    wire [7:0] _4738;
    wire [7:0] _4739;
    wire [7:0] _196;
    reg [7:0] _2631;
    wire [15:0] _2635;
    wire [14:0] _3260;
    wire [15:0] _3261;
    wire [15:0] _4740;
    wire [15:0] _4741;
    wire [15:0] _4742;
    wire [15:0] _4744;
    wire [15:0] _197;
    reg [15:0] g_sr_0;
    wire [3:0] _4706;
    wire _4752;
    wire _4753;
    wire [4:0] _4748;
    wire _4750;
    wire _4745;
    wire _4747;
    wire _4751;
    wire _4754;
    wire [7:0] _4755;
    wire [7:0] _4756;
    wire [7:0] _198;
    reg [7:0] _4704;
    wire [3:0] _4705;
    wire _4707;
    wire [3:0] _4708;
    wire [7:0] _4710;
    wire [5:0] _2652;
    wire [7:0] _4700;
    wire [7:0] _4711;
    wire [15:0] _4712;
    wire _4713;
    wire _4802;
    wire _4764;
    wire _4765;
    wire [4:0] _4760;
    wire _4762;
    wire _4757;
    wire _4759;
    wire _4763;
    wire _4766;
    wire [7:0] _4767;
    wire [7:0] _4768;
    wire [7:0] _199;
    reg [7:0] _4669;
    wire [5:0] _4670;
    wire [5:0] _4788;
    wire _4789;
    wire [9:0] _4784;
    wire _4786;
    wire _3255;
    wire _4782;
    wire _4776;
    wire _4777;
    wire [4:0] _4772;
    wire _4774;
    wire _4769;
    wire _4771;
    wire _4775;
    wire _4778;
    wire [7:0] _4779;
    wire [7:0] _4780;
    wire [7:0] _200;
    reg [7:0] _2651;
    wire _4781;
    wire _4783;
    wire _4787;
    wire _4790;
    wire _4792;
    wire _4793;
    wire _4794;
    wire _4795;
    wire _4796;
    wire _4798;
    wire _4800;
    wire _201;
    reg g_len_cap_0;
    wire _4803;
    wire _4805;
    wire _202;
    reg g_len_known_0;
    wire [15:0] _2641;
    wire [15:0] _4825;
    wire _2622;
    wire _2643;
    wire [15:0] _4826;
    wire _2621;
    wire [15:0] _4827;
    wire _4808;
    wire _4806;
    wire _4807;
    wire _4809;
    wire _4811;
    wire _203;
    reg g_last_0;
    wire _2961;
    wire _2958;
    wire _2962;
    wire _4813;
    wire _4814;
    wire _4815;
    wire _4817;
    wire _204;
    reg g_prev_0;
    wire _2955;
    wire _2952;
    wire _2956;
    wire _2963;
    wire _2964;
    wire _2965;
    wire [15:0] _4828;
    wire [15:0] _4819;
    wire [15:0] _4820;
    wire [15:0] _4821;
    wire [15:0] _4822;
    wire [15:0] _4823;
    wire [15:0] _4829;
    wire [15:0] _4831;
    wire [15:0] _205;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _3863;
    wire _3864;
    wire _4837;
    wire _4835;
    wire _4836;
    wire _4838;
    wire [2:0] _4842;
    wire _4833;
    wire [2:0] _4847;
    wire [2:0] _4848;
    wire [2:0] _4849;
    wire [2:0] _4867;
    wire [2:0] _4869;
    wire [2:0] _206;
    reg [2:0] g_run_0;
    wire _2619;
    wire _4877;
    wire _4878;
    wire [4:0] _4873;
    wire _4875;
    wire _4870;
    wire _4872;
    wire _4876;
    wire _4879;
    wire [7:0] _4880;
    wire [7:0] _4881;
    wire [7:0] _207;
    reg [7:0] _2610;
    wire [1:0] _2611;
    wire _2613;
    wire _2614;
    wire _2620;
    wire _2676;
    wire _2683;
    wire _4895;
    wire _2666;
    wire _2667;
    wire _2675;
    wire _4896;
    wire _2671;
    wire _2669;
    wire _2672;
    wire _2673;
    wire _2674;
    wire _4888;
    wire _4885;
    wire _4882;
    wire _4883;
    wire _4886;
    wire _4887;
    wire _4889;
    wire _4897;
    wire _4899;
    wire _4901;
    wire _4903;
    wire _4905;
    wire _208;
    reg f_lane1_out;
    wire _2941;
    wire _2942;
    wire _2937;
    wire _2938;
    wire _2934;
    wire _2932;
    wire _2930;
    wire _2931;
    wire _2933;
    wire _2935;
    wire _2939;
    wire _2940;
    wire _2943;
    wire [1:0] _5033;
    wire _2603;
    wire _2604;
    reg _2600;
    wire _2601;
    wire _2593;
    wire _2592;
    wire _2591;
    wire _2590;
    wire _2589;
    wire _2588;
    wire _2587;
    wire _2586;
    wire [2:0] _2585;
    reg _2594;
    reg _2597;
    wire _2602;
    wire _2584;
    wire _2605;
    wire _2582;
    wire _2579;
    wire _2572;
    wire _2570;
    wire [13:0] _2561;
    wire [15:0] _2562;
    wire [14:0] _2558;
    wire [15:0] _2559;
    wire [15:0] _2563;
    wire [14:0] _2555;
    wire [15:0] _2556;
    wire _2553;
    wire [15:0] _2564;
    reg [15:0] _2567;
    wire _2568;
    wire [13:0] _2545;
    wire [15:0] _2546;
    reg [15:0] _2549;
    wire _4990;
    wire _4991;
    wire [15:0] _4992;
    wire [15:0] _4994;
    wire [15:0] _4996;
    wire _4974;
    wire [14:0] _2574;
    wire [15:0] _2575;
    reg [15:0] _2578;
    wire [16:0] _4970;
    wire _4971;
    wire [16:0] _4964;
    reg [16:0] _4967;
    wire _4913;
    wire _4914;
    wire [4:0] _4909;
    wire _4911;
    wire _4906;
    wire _4908;
    wire _4912;
    wire _4915;
    wire [7:0] _4916;
    wire [7:0] _4917;
    wire [7:0] _209;
    reg [7:0] _2543;
    wire _4925;
    wire _4926;
    wire [4:0] _4921;
    wire _4923;
    wire _4918;
    wire _4920;
    wire _4924;
    wire _4927;
    wire [7:0] _4928;
    wire [7:0] _4929;
    wire [7:0] _210;
    reg [7:0] _2540;
    wire [15:0] _2544;
    wire [16:0] _4958;
    wire [16:0] _4960;
    reg [16:0] _4963;
    wire _4940;
    wire _4941;
    wire [4:0] _4936;
    wire _4938;
    wire _4933;
    wire _4935;
    wire _4939;
    wire _4942;
    wire [7:0] _4943;
    wire [7:0] _4944;
    wire [7:0] _211;
    reg [7:0] _4932;
    wire [8:0] _4978;
    wire [7:0] _4980;
    wire [7:0] _4981;
    wire [7:0] _4982;
    wire [7:0] _4984;
    wire [7:0] _212;
    reg [7:0] _4952;
    wire [8:0] _4977;
    wire [8:0] _4979;
    wire _4985;
    wire _4986;
    wire _4987;
    wire _4989;
    wire _213;
    reg _4957;
    wire [16:0] _4968;
    wire [16:0] _4954;
    wire _4969;
    wire _4972;
    wire _4975;
    wire _4953;
    wire _4976;
    wire [15:0] _4998;
    wire _4948;
    wire _4946;
    wire _627;
    wire _4945;
    wire _4947;
    wire _4949;
    wire [15:0] _4999;
    wire [15:0] _5001;
    wire [15:0] _214;
    reg [15:0] _2536;
    wire _2550;
    wire _2551;
    wire _2533;
    wire _2552;
    wire _2569;
    wire _2571;
    wire _2580;
    wire [1:0] _2527;
    wire _2529;
    wire _2530;
    wire _2531;
    wire _2523;
    reg _2520;
    wire _2513;
    wire _2512;
    wire _2511;
    wire _2510;
    wire _2509;
    wire _2508;
    wire _2507;
    wire _2506;
    wire _5009;
    wire _5010;
    wire [4:0] _5005;
    wire _5007;
    wire _5002;
    wire _5004;
    wire _5008;
    wire _5011;
    wire [7:0] _5012;
    wire [7:0] _5013;
    wire [7:0] _215;
    reg [7:0] _2504;
    wire [2:0] _2505;
    reg _2514;
    reg _2517;
    wire _2521;
    wire _2522;
    wire _2524;
    wire _2532;
    wire _2583;
    wire _2501;
    wire _2606;
    wire _5021;
    wire _5022;
    wire [4:0] _5017;
    wire _5019;
    wire _5014;
    wire _5016;
    wire _5020;
    wire _5023;
    wire [7:0] _5024;
    wire [7:0] _5025;
    wire [7:0] _216;
    reg [7:0] _2498;
    wire _2499;
    wire _2495;
    wire _2500;
    wire _2607;
    wire [1:0] _5085;
    wire _2664;
    wire [1:0] _5087;
    wire _4567;
    wire [1:0] _5094;
    wire _2929;
    wire [1:0] _5100;
    wire _2708;
    wire _2709;
    wire [1:0] _5102;
    wire [1:0] _217;
    reg [1:0] g_mode;
    wire _2526;
    wire _3023;
    wire [1:0] _5103;
    wire [1:0] _218;
    wire _5111;
    wire _5112;
    wire [4:0] _5107;
    wire _5109;
    wire _5104;
    wire _5106;
    wire _5110;
    wire _5113;
    wire [7:0] _5114;
    wire _3067;
    wire _3068;
    wire [7:0] _5115;
    wire [7:0] _219;
    reg [7:0] _2258;
    wire _2259;
    wire _2885;
    wire _2886;
    wire _2888;
    wire _2890;
    wire _2894;
    wire _2895;
    wire _2898;
    wire [1:0] _5127;
    wire [1:0] _5179;
    wire _2424;
    wire [1:0] _5181;
    wire _4152;
    wire [1:0] _5188;
    wire _2884;
    wire [1:0] _5194;
    wire [2:0] _1431;
    wire [2:0] _1430;
    wire [2:0] _1429;
    wire [2:0] _1428;
    reg [2:0] _1432;
    wire _1424;
    wire _1423;
    wire _1422;
    wire _1421;
    reg _1425;
    wire _5116;
    wire _5117;
    wire [2:0] _5119;
    wire [2:0] _220;
    wire _2465;
    wire _2466;
    wire [1:0] _5196;
    wire [1:0] _221;
    reg [1:0] g_mode_0;
    wire _2255;
    wire _2260;
    wire _2367;
    wire _2382;
    wire _2403;
    wire _2416;
    wire _2422;
    wire _2458;
    wire _3549;
    wire [5:0] _5199;
    wire _5198;
    wire [5:0] _5200;
    wire [5:0] _5201;
    wire [5:0] _222;
    reg [5:0] _1194;
    wire _2459;
    wire _3550;
    wire _223;
    wire _3587;
    wire _3589;
    wire _5202;
    wire [5:0] _5208;
    reg [5:0] _5211;
    wire [5:0] _224;
    wire _596;
    wire [7:0] _5213;
    wire [1:0] _2827;
    wire [1:0] _2825;
    wire [1:0] _2824;
    wire [1:0] _2823;
    wire [1:0] _2822;
    reg [1:0] _2826;
    wire [1:0] _2828;
    reg [7:0] _5225;
    wire [7:0] _5226;
    wire [7:0] _225;
    reg [7:0] _589;
    wire _590;
    wire [7:0] _5237;
    wire [7:0] _5236;
    wire [7:0] _5235;
    wire [1:0] _5232;
    wire [111:0] _712;
    wire [1:0] _5230;
    wire [111:0] _706;
    wire [1:0] _5229;
    wire [1:0] _5228;
    wire [1:0] _5227;
    reg [1:0] _5231;
    wire [1:0] _5233;
    reg [7:0] _5238;
    wire [7:0] _5239;
    wire [7:0] _226;
    reg [7:0] _584;
    wire _586;
    wire [3:0] _817;
    reg _818;
    wire _820;
    wire [15:0] _812;
    wire _814;
    wire [15:0] _803;
    wire [16:0] _804;
    wire [16:0] _805;
    reg [16:0] _808;
    wire _809;
    wire _810;
    wire [15:0] _799;
    wire _801;
    wire [2:0] _544;
    wire [2:0] _5254;
    wire _5250;
    wire _5251;
    wire _5248;
    wire _5252;
    wire [2:0] _5255;
    wire _5245;
    wire _5246;
    wire _5244;
    wire _5247;
    wire [2:0] _5257;
    wire _5241;
    wire [2:0] _5243;
    wire _5240;
    wire [2:0] _5258;
    wire [2:0] _227;
    reg [2:0] _540;
    wire _542;
    wire [2:0] _545;
    wire _535;
    wire _536;
    wire _534;
    wire _537;
    wire [2:0] _547;
    wire _531;
    wire _532;
    wire [2:0] _548;
    wire _783;
    wire [2:0] _785;
    wire [2:0] _523;
    wire [2:0] _5273;
    wire _5269;
    wire _5270;
    wire _5267;
    wire _5271;
    wire [2:0] _5274;
    wire _5264;
    wire _5265;
    wire _5263;
    wire _5266;
    wire [2:0] _5276;
    wire _5260;
    wire [2:0] _5262;
    wire _5259;
    wire [2:0] _5277;
    wire [2:0] _228;
    reg [2:0] _519;
    wire _521;
    wire [2:0] _524;
    wire _514;
    wire _515;
    wire _513;
    wire _516;
    wire [2:0] _526;
    wire _510;
    wire _511;
    wire [2:0] _527;
    wire _780;
    wire [2:0] _782;
    wire _786;
    wire [2:0] _787;
    wire [2:0] _500;
    wire [2:0] _5292;
    wire _5288;
    wire _5289;
    wire _5286;
    wire _5290;
    wire [2:0] _5293;
    wire _5283;
    wire _5284;
    wire _5282;
    wire _5285;
    wire [2:0] _5295;
    wire _5279;
    wire [2:0] _5281;
    wire _5278;
    wire [2:0] _5296;
    wire [2:0] _229;
    reg [2:0] _496;
    wire _498;
    wire [2:0] _501;
    wire _491;
    wire _492;
    wire _490;
    wire _493;
    wire [2:0] _503;
    wire _487;
    wire _488;
    wire [2:0] _504;
    wire _775;
    wire [2:0] _777;
    wire [2:0] _479;
    wire [2:0] _5311;
    wire _5307;
    wire _5308;
    wire _5305;
    wire _5309;
    wire [2:0] _5312;
    wire _5302;
    wire _5303;
    wire _5301;
    wire _5304;
    wire [2:0] _5314;
    wire _5298;
    wire [2:0] _5300;
    wire _5297;
    wire [2:0] _5315;
    wire [2:0] _230;
    reg [2:0] _475;
    wire _477;
    wire [2:0] _480;
    wire _470;
    wire _471;
    wire _469;
    wire _472;
    wire [2:0] _482;
    wire _466;
    wire _467;
    wire [2:0] _483;
    wire _772;
    wire [2:0] _774;
    wire _778;
    wire [2:0] _779;
    wire _788;
    wire [2:0] _789;
    wire [2:0] _454;
    wire [2:0] _5330;
    wire _5326;
    wire _5327;
    wire _5324;
    wire _5328;
    wire [2:0] _5331;
    wire _5321;
    wire _5322;
    wire _5320;
    wire _5323;
    wire [2:0] _5333;
    wire _5317;
    wire [2:0] _5319;
    wire _5316;
    wire [2:0] _5334;
    wire [2:0] _231;
    reg [2:0] _450;
    wire _452;
    wire [2:0] _455;
    wire _445;
    wire _446;
    wire _444;
    wire _447;
    wire [2:0] _457;
    wire _441;
    wire _442;
    wire [2:0] _458;
    wire _765;
    wire [2:0] _767;
    wire [2:0] _433;
    wire [2:0] _5349;
    wire _5345;
    wire _5346;
    wire _5343;
    wire _5347;
    wire [2:0] _5350;
    wire _5340;
    wire _5341;
    wire _5339;
    wire _5342;
    wire [2:0] _5352;
    wire _5336;
    wire [2:0] _5338;
    wire _5335;
    wire [2:0] _5353;
    wire [2:0] _232;
    reg [2:0] _429;
    wire _431;
    wire [2:0] _434;
    wire _424;
    wire _425;
    wire _423;
    wire _426;
    wire [2:0] _436;
    wire _420;
    wire _421;
    wire [2:0] _437;
    wire _762;
    wire [2:0] _764;
    wire _768;
    wire [2:0] _769;
    wire [2:0] _410;
    wire [2:0] _5368;
    wire _5364;
    wire _5365;
    wire _5362;
    wire _5366;
    wire [2:0] _5369;
    wire _5359;
    wire _5360;
    wire _5358;
    wire _5361;
    wire [2:0] _5371;
    wire _5355;
    wire [2:0] _5357;
    wire _5354;
    wire [2:0] _5372;
    wire [2:0] _233;
    reg [2:0] _406;
    wire _408;
    wire [2:0] _411;
    wire _401;
    wire _402;
    wire _400;
    wire _403;
    wire [2:0] _413;
    wire _397;
    wire _398;
    wire [2:0] _414;
    wire _757;
    wire [2:0] _759;
    wire [2:0] _389;
    wire [2:0] _5387;
    wire _5383;
    wire _5384;
    wire _5381;
    wire _5385;
    wire [2:0] _5388;
    wire _5378;
    wire _5379;
    wire _5377;
    wire _5380;
    wire [2:0] _5390;
    wire _5374;
    wire [2:0] _5376;
    wire _5373;
    wire [2:0] _5391;
    wire [2:0] _234;
    reg [2:0] _385;
    wire _387;
    wire [2:0] _390;
    wire _380;
    wire _381;
    wire _379;
    wire _382;
    wire [2:0] _392;
    wire _376;
    wire _377;
    wire [2:0] _393;
    wire [7:0] _753;
    wire _754;
    wire [2:0] _756;
    wire _760;
    wire [2:0] _761;
    wire _770;
    wire [2:0] _771;
    wire _790;
    wire [2:0] _791;
    wire [16:0] _792;
    wire _5394;
    wire [127:0] _5395;
    wire _5392;
    wire [127:0] _5396;
    wire [127:0] _235;
    reg [127:0] _298;
    wire _365;
    wire _366;
    wire [127:0] _367;
    wire _5399;
    wire [127:0] _5400;
    wire _5397;
    wire [127:0] _5401;
    wire [127:0] _236;
    reg [127:0] _295;
    wire _361;
    wire _362;
    wire [127:0] _363;
    wire _5404;
    wire [127:0] _5405;
    wire _5402;
    wire [127:0] _5406;
    wire [127:0] _237;
    reg [127:0] _292;
    wire _357;
    wire _358;
    wire [127:0] _359;
    wire _353;
    wire _354;
    wire [127:0] _355;
    wire [511:0] _368;
    wire [111:0] _749;
    wire [15:0] _750;
    wire [16:0] _751;
    wire [16:0] _793;
    reg [16:0] _796;
    wire gnd;
    wire [16:0] _748;
    wire _797;
    wire _798;
    wire _802;
    wire _811;
    wire [15:0] _5434;
    wire _5430;
    wire _5431;
    wire _5432;
    wire [15:0] _5435;
    wire _5414;
    wire _5415;
    wire [15:0] _5437;
    wire [15:0] _5439;
    wire [15:0] _238;
    reg [15:0] _341;
    wire [15:0] _5451;
    wire _5447;
    wire _5448;
    wire [8:0] _5426;
    wire _5427;
    wire [5:0] _5424;
    wire [5:0] _5423;
    wire _5425;
    wire [8:0] _5418;
    wire [8:0] _5440;
    wire [8:0] _5441;
    wire [8:0] _5443;
    wire [8:0] _239;
    reg [8:0] _5419;
    wire [2:0] _5420;
    wire _5422;
    wire [1:0] _5416;
    reg _5428;
    wire _5449;
    wire [15:0] _5452;
    wire _5444;
    wire _5445;
    wire [15:0] _5454;
    wire [15:0] _5456;
    wire [15:0] _240;
    reg [15:0] _338;
    wire [1:0] _744;
    reg [15:0] _745;
    wire _747;
    wire _815;
    reg [7:0] _323;
    wire [7:0] f_chg_now;
    wire _5458;
    wire [7:0] _5460;
    wire _5457;
    wire [7:0] _5461;
    wire [7:0] _5463;
    wire [7:0] _241;
    reg [7:0] _320;
    wire [7:0] f_changed_all;
    wire [7:0] _738;
    wire _740;
    wire _741;
    wire [7:0] f_chgmask1;
    wire _737;
    wire _742;
    wire [7:0] _731;
    wire [7:0] _729;
    wire [7:0] _243;
    reg [7:0] _304;
    reg [7:0] _307;
    wire [7:0] _730;
    wire [7:0] _732;
    wire _734;
    wire [111:0] _700;
    wire f_valid1;
    wire _735;
    wire _743;
    wire _816;
    wire _821;
    wire _860;
    wire _861;
    wire _865;
    wire f_fire1;
    wire [1:0] _1009;
    wire [1:0] f_winner;
    reg [2:0] _5411;
    wire [2:0] _5413;
    wire _5464;
    wire _1392;
    wire f_in_fetch;
    wire _1393;
    wire _1394;
    wire _5465;
    wire [15:0] _5474;
    wire [15:0] _5476;
    wire [15:0] _244;
    reg [15:0] _335;
    wire [1:0] _1603;
    reg [15:0] _1604;
    wire [15:0] _1602;
    wire _1605;
    wire [63:0] _695;
    wire _1600;
    wire _1598;
    wire _1599;
    wire _1601;
    wire _1606;
    wire _1611;
    wire _1633;
    wire f_viol_now;
    wire [2:0] _5482;
    wire [2:0] _5485;
    wire _5478;
    wire [2:0] _5486;
    wire _5477;
    wire [2:0] _5489;
    wire [2:0] _5491;
    wire [2:0] _245;
    reg [2:0] _351;
    wire _5494;
    wire [127:0] _5495;
    wire _5492;
    wire [127:0] _5496;
    wire [127:0] _246;
    reg [127:0] _289;
    wire [511:0] _299;
    wire [111:0] _300;
    wire f_valid0;
    wire _314;
    wire _331;
    wire _580;
    wire _640;
    wire _684;
    wire f_in_eval;
    wire _685;
    wire _694;
    wire f_fire0;
    wire _1095;
    wire _1096;
    wire _1191;
    wire [1:0] _5728;
    wire _5713;
    wire [1:0] _5715;
    wire _5711;
    wire [1:0] _5729;
    wire _5710;
    wire [1:0] _5732;
    wire _5499;
    wire _5498;
    wire _5500;
    wire _5501;
    wire _247;
    reg _1390;
    wire [1:0] _5734;
    wire [7:0] _5508;
    wire [7:0] _5509;
    wire [7:0] _248;
    reg [7:0] _5504;
    wire [7:0] _5516;
    wire [7:0] _5517;
    wire [7:0] _249;
    reg [7:0] _5512;
    wire [7:0] _5524;
    wire [7:0] _5525;
    wire [7:0] _250;
    reg [7:0] _5520;
    wire [7:0] _5532;
    wire [7:0] _5533;
    wire [7:0] _251;
    reg [7:0] _5528;
    wire [31:0] _5699;
    wire [31:0] _5697;
    wire [31:0] _5648;
    wire [30:0] _5646;
    wire [31:0] _5647;
    wire [31:0] _5649;
    wire [30:0] _5643;
    wire [31:0] _5644;
    wire [30:0] _5636;
    wire [31:0] _5637;
    wire [31:0] _5639;
    wire [30:0] _5633;
    wire [31:0] _5634;
    wire [30:0] _5626;
    wire [31:0] _5627;
    wire [31:0] _5629;
    wire [30:0] _5623;
    wire [31:0] _5624;
    wire [30:0] _5616;
    wire [31:0] _5617;
    wire [31:0] _5619;
    wire [30:0] _5613;
    wire [31:0] _5614;
    wire [30:0] _5606;
    wire [31:0] _5607;
    wire [31:0] _5609;
    wire [30:0] _5603;
    wire [31:0] _5604;
    wire [30:0] _5596;
    wire [31:0] _5597;
    wire [31:0] _5599;
    wire [30:0] _5593;
    wire [31:0] _5594;
    wire [30:0] _5586;
    wire [31:0] _5587;
    wire [31:0] _5589;
    wire [30:0] _5583;
    wire [31:0] _5584;
    wire [30:0] _5576;
    wire [31:0] _5577;
    wire [31:0] _5579;
    wire [30:0] _5573;
    wire [31:0] _5574;
    wire [7:0] _5567;
    wire [7:0] _5566;
    wire [7:0] _5565;
    wire [7:0] _5564;
    wire [7:0] _5563;
    wire [7:0] _5562;
    wire [7:0] _5561;
    wire [7:0] _5560;
    wire [7:0] _5559;
    wire [7:0] _5558;
    wire [7:0] _5557;
    wire [7:0] _5556;
    wire [7:0] _5555;
    wire [7:0] _5554;
    wire [7:0] _5553;
    wire [127:0] _253;
    wire [7:0] _5552;
    wire [12:0] _5549;
    wire [12:0] _5550;
    wire [3:0] _5551;
    reg [7:0] _5568;
    wire [31:0] _5569;
    wire _5546;
    wire _5547;
    wire [31:0] _5651;
    wire [31:0] _5544;
    wire [31:0] _5652;
    wire [31:0] _254;
    reg [31:0] _5542;
    wire [31:0] _5570;
    wire _5571;
    wire [31:0] _5580;
    wire _5581;
    wire [31:0] _5590;
    wire _5591;
    wire [31:0] _5600;
    wire _5601;
    wire [31:0] _5610;
    wire _5611;
    wire [31:0] _5620;
    wire _5621;
    wire [31:0] _5630;
    wire _5631;
    wire [31:0] _5640;
    wire _5641;
    wire [31:0] _5650;
    wire [31:0] _5698;
    wire f_sw_match;
    wire _5701;
    wire _5703;
    wire _1358;
    wire _1357;
    wire f_store_we;
    wire _5692;
    wire _5694;
    wire _5696;
    wire [12:0] _5685;
    wire [12:0] _5656;
    wire [12:0] _5654;
    wire [12:0] _5657;
    wire [12:0] _255;
    reg [12:0] f_sw_cnt;
    wire f_sw_last;
    wire _5688;
    wire [3:0] _5505;
    wire _5507;
    wire _5660;
    wire [3:0] _5514;
    wire [3:0] _5513;
    wire _5515;
    wire _5662;
    wire [3:0] _5522;
    wire [3:0] _5521;
    wire _5523;
    wire _5664;
    wire [3:0] _5530;
    wire [3:0] _5529;
    wire _5531;
    wire _5666;
    wire _2866;
    wire _2863;
    wire _2864;
    wire _2861;
    wire _2862;
    wire _2865;
    wire _2867;
    wire _5667;
    wire _256;
    reg _5682;
    wire [3:0] _1368;
    wire [3:0] _1367;
    wire _1369;
    wire _5670;
    wire _1346;
    wire _1347;
    wire _5671;
    wire _257;
    reg _1356;
    wire _5679;
    wire _5683;
    wire _5684;
    wire _5690;
    wire _5538;
    wire _5674;
    wire _5673;
    wire _5675;
    wire _5676;
    wire _258;
    reg _5536;
    wire _5537;
    wire _5539;
    wire _5678;
    wire _5691;
    wire _259;
    reg f_sweeping;
    wire _5704;
    wire _260;
    reg f_image_valid;
    wire _5707;
    wire [3:0] _2796;
    wire _5706;
    wire _5708;
    wire _2792;
    wire _2793;
    wire _2789;
    wire _2790;
    wire _2787;
    wire _1243;
    wire _1238;
    wire _1244;
    wire _2788;
    wire _2791;
    wire _2794;
    wire _5709;
    wire _261;
    reg _1383;
    wire _1387;
    wire [1:0] _5736;
    wire [1:0] _262;
    reg [1:0] _284;
    wire _1311;
    wire _1593;
    wire _263;
    wire [7:0] _5800;
    wire [3:0] _5797;
    reg [7:0] _5818;
    wire _5796;
    wire [7:0] _5835;
    wire [12:0] _5755;
    wire [15:0] _5757;
    wire [15:0] _5754;
    wire [2:0] _5749;
    wire _5751;
    wire _5748;
    wire _5752;
    wire [15:0] _5758;
    wire [7:0] _5744;
    wire [15:0] _5745;
    wire [7:0] _5741;
    wire [15:0] _5742;
    wire _5740;
    wire [15:0] _5743;
    wire _5738;
    wire [15:0] _5746;
    wire [15:0] _5759;
    wire [15:0] _5760;
    wire [15:0] _264;
    reg [15:0] _1331;
    wire _5795;
    wire [7:0] _5844;
    wire [2:0] _1245;
    reg [7:0] _5867;
    wire _266;
    reg _1257;
    reg _1260;
    wire [6:0] _5761;
    wire [6:0] _5762;
    wire [6:0] _267;
    reg [6:0] _1254;
    wire [7:0] _1261;
    wire _5768;
    wire [7:0] _5769;
    wire [7:0] _5770;
    wire [7:0] _5772;
    wire [7:0] _268;
    reg [7:0] _1241;
    wire _1242;
    wire [1:0] _5777;
    wire _5774;
    wire _5775;
    wire [1:0] _5778;
    wire _1231;
    wire _1232;
    wire [1:0] _5779;
    wire [1:0] _5781;
    wire [1:0] _269;
    reg [1:0] _1235;
    wire _1237;
    wire _5793;
    wire [7:0] _5868;
    wire [6:0] _5790;
    wire [7:0] _5792;
    wire [2:0] _5783;
    wire _1225;
    wire _1221;
    wire _1226;
    wire [2:0] _5784;
    wire [2:0] _5786;
    wire [2:0] _270;
    reg [2:0] _1229;
    wire _2983;
    wire [7:0] _5869;
    reg _1224;
    wire _272;
    reg _1217;
    reg _1220;
    wire _2976;
    wire _2977;
    wire _2978;
    wire [7:0] _5870;
    wire _5765;
    reg _5764;
    wire _5766;
    wire [7:0] _5874;
    wire [7:0] _273;
    reg [7:0] _5789;
    wire _5875;
    wire vdd;
    wire _275;
    wire _277;
    wire _279;
    reg _1211;
    reg _1213;
    wire _1214;
    wire _5876;
    assign _1301 = _45[11:0];
    assign _1298 = _1291 < _1288;
    assign _1299 = _1273 & _1298;
    assign _1300 = _1299 ? _1288 : _1291;
    assign _1302 = _1300 < _1301;
    assign _1303 = _1302 ? _1301 : _1300;
    assign _1304 = _1284 ? _1300 : _1303;
    assign _1290 = 12'b000000000000;
    assign _1088 = 12'b111111111111;
    assign _1085 = _1083[11:0];
    assign _1082 = 13'b0000000000000;
    assign _1079 = 10'b0000000000;
    assign _1080 = { _1079,
                     _1076 };
    assign _1081 = _1072 - _1080;
    assign _1075 = 3'b000;
    always @* begin
        case (f_winner)
        0:
            _1055 <= _654;
        1:
            _1055 <= _830;
        2:
            _1055 <= _968;
        default:
            _1055 <= _1054;
        endcase
    end
    assign _1 = _1055;
    always @(posedge _277) begin
        if (_275)
            _1076 <= _1075;
        else
            _1076 <= _1;
    end
    assign _1077 = { _1079,
                     _1076 };
    assign _1062 = 13'b1111111111111;
    assign _1061 = _1059[12:0];
    assign _1056 = 16'b0001111111111111;
    assign _1060 = _1056 < _1059;
    assign _1063 = _1060 ? _1062 : _1061;
    assign _2 = _1063;
    always @(posedge _277) begin
        if (_275)
            _1072 <= _1082;
        else
            _1072 <= _2;
    end
    assign _1078 = _1072 < _1077;
    assign _1083 = _1078 ? _1082 : _1081;
    assign _1069 = 13'b0111111111111;
    assign _1084 = _1069 < _1083;
    assign _1087 = _1084 ? _1088 : _1085;
    assign _1067 = 1'b0;
    assign _1064 = 16'b1111111111111111;
    assign _1065 = _1059 == _1064;
    assign _3 = _1065;
    always @(posedge _277) begin
        if (_275)
            _1068 <= _1067;
        else
            _1068 <= _3;
    end
    assign _1089 = _1068 ? _1088 : _1087;
    assign _4 = _1089;
    always @(posedge _277) begin
        if (_275)
            _1291 <= _1290;
        else
            _1291 <= _4;
    end
    assign _1092 = _1059[11:0];
    always @* begin
        case (f_winner)
        0:
            _1058 <= _332;
        1:
            _1058 <= _744;
        2:
            _1058 <= _882;
        default:
            _1058 <= _1057;
        endcase
    end
    always @* begin
        case (_1058)
        0:
            _1059 <= _335;
        1:
            _1059 <= _338;
        2:
            _1059 <= _341;
        default:
            _1059 <= _341;
        endcase
    end
    assign _1090 = 16'b0000111111111111;
    assign _1091 = _1090 < _1059;
    assign _1094 = _1091 ? _1088 : _1092;
    assign _5 = _1094;
    always @(posedge _277) begin
        if (_275)
            _1288 <= _1290;
        else
            _1288 <= _5;
    end
    assign _1292 = _1288 < _1291;
    assign _1293 = _1273 & _1292;
    assign _1294 = _1293 ? _1288 : _1291;
    assign _1285 = _45[23:12];
    assign _1295 = _1285 < _1294;
    assign _1296 = _1295 ? _1285 : _1294;
    assign _1283 = 8'b00000000;
    assign _1284 = _1268 == _1283;
    assign _1297 = _1284 ? _1294 : _1296;
    assign _1281 = 8'b11111111;
    assign _1280 = _1278[7:0];
    assign _1275 = 2'b10;
    assign _1274 = 2'b01;
    assign _1208 = _1204 == _1207;
    assign _1200 = _1196 & _1199;
    assign _1209 = _1200 & _1208;
    assign _6 = _1209;
    always @(posedge _277) begin
        if (_275)
            _1273 <= _1067;
        else
            _1273 <= _6;
    end
    assign _1276 = _1273 ? _1275 : _1274;
    assign _1270 = 7'b0000000;
    assign _1277 = { _1270,
                     _1276 };
    assign _1268 = _45[31:24];
    assign _1269 = { gnd,
                     _1268 };
    assign _1278 = _1269 + _1277;
    assign _1279 = _1278[8:8];
    assign _1282 = _1279 ? _1281 : _1280;
    assign _1305 = { _1282,
                     _1297,
                     _1304 };
    assign _1250 = 32'b00000000000000000000000000000000;
    assign _1262 = _1251[31:8];
    assign _1263 = { _1261,
                     _1262 };
    assign _1264 = _1248 ? _1263 : _1251;
    assign _7 = _1264;
    always @(posedge _277) begin
        if (_275)
            _1251 <= _1250;
        else
            _1251 <= _7;
    end
    assign _1306 = _1267 ? _1305 : _1251;
    assign _1322 = _1267 | f_host_cov_we;
    assign _1320 = ~ f_sweeping;
    assign _1315 = ~ _1199;
    assign _1313 = ~ _1267;
    assign _1312 = _1309 & _1311;
    assign _1314 = _1312 & _1313;
    assign _1316 = _1314 & _1315;
    assign f_host_cov_we = _1316 & _1320;
    assign _1324 = ~ f_host_cov_we;
    assign _1323 = ~ _1267;
    assign _1325 = _1323 & _1324;
    assign _11 = _1207;
    always @(posedge _277) begin
        if (_275)
            _1343 <= _1283;
        else
            _1343 <= _11;
    end
    assign _1335 = _1331[9:2];
    assign _1336 = _1334 ? _1335 : _1328;
    assign _1337 = _1248 ? _1336 : _1328;
    assign _12 = _1337;
    always @(posedge _277) begin
        if (_275)
            _1328 <= _1283;
        else
            _1328 <= _12;
    end
    assign _1338 = _1331[9:2];
    assign _1339 = _1309 ? _1328 : _1338;
    assign _1340 = _1199 ? _1207 : _1339;
    assign _1344 = _1267 ? _1343 : _1340;
    assign _1349 = 128'b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000;
    assign _1351 = _1350[127:8];
    assign _1352 = { _1261,
                     _1351 };
    assign _1353 = _1347 ? _1352 : _1350;
    assign _14 = _1353;
    always @(posedge _277) begin
        if (_275)
            _1350 <= _1349;
        else
            _1350 <= _14;
    end
    assign _1363 = _1362 | f_sweeping;
    assign _1378 = _351[1:0];
    assign _1379 = { _1203,
                     _1378 };
    assign _1376 = f_sw_cnt[11:4];
    assign _1370 = _1331[11:4];
    assign _1371 = _1369 ? _1370 : _1366;
    assign _1372 = _1347 ? _1371 : _1366;
    assign _18 = _1372;
    always @(posedge _277) begin
        if (_275)
            _1366 <= _1283;
        else
            _1366 <= _18;
    end
    assign _1377 = f_sweeping ? _1376 : _1366;
    assign _1360 = 3'b100;
    assign _1361 = _351 < _1360;
    assign _1362 = f_in_fetch & _1361;
    assign _1380 = _1362 ? _1379 : _1377;
    assign _1552 = _1461 & _1551;
    assign _1553 = ~ _1552;
    assign _1416 = _695[23:16];
    assign _1414 = _712[86:79];
    assign _1413 = _706[86:79];
    assign _1412 = _700[86:79];
    assign _1411 = _300[86:79];
    always @* begin
        case (f_winner)
        0:
            _1415 <= _1411;
        1:
            _1415 <= _1412;
        2:
            _1415 <= _1413;
        default:
            _1415 <= _1414;
        endcase
    end
    assign _1417 = _1393 ? _1416 : _1415;
    assign _1418 = _1417 & _1408;
    assign _1409 = ~ _1408;
    assign _1410 = f_poe & _1409;
    assign _1419 = _1410 | _1418;
    assign _1453 = _1419 | _1452;
    assign _1454 = _1398 ? _1453 : f_poe;
    assign _1456 = _1390 ? _1283 : _1454;
    assign _1458 = _1387 ? _1283 : _1456;
    assign _20 = _1458;
    always @(posedge _277) begin
        if (_275)
            f_poe <= _1283;
        else
            f_poe <= _20;
    end
    assign _1554 = f_poe & _1553;
    assign _1579 = ~ _1461;
    assign _1549 = f_lane1_out & _1543;
    assign _1548 = ~ f_lane1_out;
    assign _1546 = ~ f_lane0_out;
    assign _1547 = _1546 & _1543;
    assign _1545 = f_lane0_out & _1543;
    assign _1544 = ~ f_lane0_out;
    assign _1543 = f_pout[0:0];
    assign _1542 = _1471[2:0];
    always @* begin
        case (_1542)
        0:
            _1550 <= _1543;
        1:
            _1550 <= f_lane0_out;
        2:
            _1550 <= _1544;
        3:
            _1550 <= _1545;
        4:
            _1550 <= _1547;
        5:
            _1550 <= f_lane1_out;
        6:
            _1550 <= _1548;
        default:
            _1550 <= _1549;
        endcase
    end
    assign _1540 = f_lane1_out & _1534;
    assign _1539 = ~ f_lane1_out;
    assign _1537 = ~ f_lane0_out;
    assign _1538 = _1537 & _1534;
    assign _1536 = f_lane0_out & _1534;
    assign _1535 = ~ f_lane0_out;
    assign _1534 = f_pout[1:1];
    assign _1533 = _1471[5:3];
    always @* begin
        case (_1533)
        0:
            _1541 <= _1534;
        1:
            _1541 <= f_lane0_out;
        2:
            _1541 <= _1535;
        3:
            _1541 <= _1536;
        4:
            _1541 <= _1538;
        5:
            _1541 <= f_lane1_out;
        6:
            _1541 <= _1539;
        default:
            _1541 <= _1540;
        endcase
    end
    assign _1531 = f_lane1_out & _1525;
    assign _1530 = ~ f_lane1_out;
    assign _1528 = ~ f_lane0_out;
    assign _1529 = _1528 & _1525;
    assign _1527 = f_lane0_out & _1525;
    assign _1526 = ~ f_lane0_out;
    assign _1525 = f_pout[2:2];
    assign _1524 = _1471[8:6];
    always @* begin
        case (_1524)
        0:
            _1532 <= _1525;
        1:
            _1532 <= f_lane0_out;
        2:
            _1532 <= _1526;
        3:
            _1532 <= _1527;
        4:
            _1532 <= _1529;
        5:
            _1532 <= f_lane1_out;
        6:
            _1532 <= _1530;
        default:
            _1532 <= _1531;
        endcase
    end
    assign _1522 = f_lane1_out & _1516;
    assign _1521 = ~ f_lane1_out;
    assign _1519 = ~ f_lane0_out;
    assign _1520 = _1519 & _1516;
    assign _1518 = f_lane0_out & _1516;
    assign _1517 = ~ f_lane0_out;
    assign _1516 = f_pout[3:3];
    assign _1515 = _1471[11:9];
    always @* begin
        case (_1515)
        0:
            _1523 <= _1516;
        1:
            _1523 <= f_lane0_out;
        2:
            _1523 <= _1517;
        3:
            _1523 <= _1518;
        4:
            _1523 <= _1520;
        5:
            _1523 <= f_lane1_out;
        6:
            _1523 <= _1521;
        default:
            _1523 <= _1522;
        endcase
    end
    assign _1513 = f_lane1_out & _1507;
    assign _1512 = ~ f_lane1_out;
    assign _1510 = ~ f_lane0_out;
    assign _1511 = _1510 & _1507;
    assign _1509 = f_lane0_out & _1507;
    assign _1508 = ~ f_lane0_out;
    assign _1507 = f_pout[4:4];
    assign _1506 = _1471[14:12];
    always @* begin
        case (_1506)
        0:
            _1514 <= _1507;
        1:
            _1514 <= f_lane0_out;
        2:
            _1514 <= _1508;
        3:
            _1514 <= _1509;
        4:
            _1514 <= _1511;
        5:
            _1514 <= f_lane1_out;
        6:
            _1514 <= _1512;
        default:
            _1514 <= _1513;
        endcase
    end
    assign _1504 = f_lane1_out & _1498;
    assign _1503 = ~ f_lane1_out;
    assign _1501 = ~ f_lane0_out;
    assign _1502 = _1501 & _1498;
    assign _1500 = f_lane0_out & _1498;
    assign _1499 = ~ f_lane0_out;
    assign _1498 = f_pout[5:5];
    assign _1497 = _1471[17:15];
    always @* begin
        case (_1497)
        0:
            _1505 <= _1498;
        1:
            _1505 <= f_lane0_out;
        2:
            _1505 <= _1499;
        3:
            _1505 <= _1500;
        4:
            _1505 <= _1502;
        5:
            _1505 <= f_lane1_out;
        6:
            _1505 <= _1503;
        default:
            _1505 <= _1504;
        endcase
    end
    assign _1495 = f_lane1_out & _1489;
    assign _1494 = ~ f_lane1_out;
    assign _1492 = ~ f_lane0_out;
    assign _1493 = _1492 & _1489;
    assign _1491 = f_lane0_out & _1489;
    assign _1490 = ~ f_lane0_out;
    assign _1489 = f_pout[6:6];
    assign _1488 = _1471[20:18];
    always @* begin
        case (_1488)
        0:
            _1496 <= _1489;
        1:
            _1496 <= f_lane0_out;
        2:
            _1496 <= _1490;
        3:
            _1496 <= _1491;
        4:
            _1496 <= _1493;
        5:
            _1496 <= f_lane1_out;
        6:
            _1496 <= _1494;
        default:
            _1496 <= _1495;
        endcase
    end
    assign _1486 = f_lane1_out & _1476;
    assign _1485 = ~ f_lane1_out;
    assign _1481 = ~ f_lane0_out;
    assign _1482 = _1481 & _1476;
    assign _1480 = f_lane0_out & _1476;
    assign _1479 = ~ f_lane0_out;
    assign _1571 = { _1569,
                     _1568 };
    assign _1568 = _589[0:0];
    assign _1569 = { _1568,
                     _1568 };
    assign _1570 = { _1569,
                     _1569 };
    assign _1572 = { _1570,
                     _1571 };
    assign _1573 = { _1572,
                     _1568 };
    assign _1574 = _1573 & _1452;
    assign _1450 = _1446 & _1444;
    assign _1449 = _1446 & _1442;
    assign _1448 = _1446 & _1439;
    assign _1446 = ~ _1433;
    assign _1447 = _1446 & _1436;
    assign _1444 = _1441 & _1438;
    assign _1445 = _1433 & _1444;
    assign _1441 = ~ _1434;
    assign _1442 = _1441 & _1435;
    assign _1443 = _1433 & _1442;
    assign _1438 = ~ _1435;
    assign _1439 = _1434 & _1438;
    assign _1440 = _1433 & _1439;
    assign _1435 = _1432[0:0];
    assign _1434 = _1432[1:1];
    assign _1436 = _1434 & _1435;
    assign _1433 = _1432[2:2];
    assign _1437 = _1433 & _1436;
    assign _1451 = { _1437,
                     _1440,
                     _1443,
                     _1445,
                     _1447,
                     _1448,
                     _1449,
                     _1450 };
    assign _1420 = ~ _1393;
    assign _1426 = _1420 & _1425;
    assign _1452 = _1426 ? _1451 : _1283;
    assign _1566 = ~ _1452;
    assign _1562 = _695[15:8];
    assign _1560 = _712[78:71];
    assign _1559 = _706[78:71];
    assign _1558 = _700[78:71];
    assign _1557 = _300[78:71];
    always @* begin
        case (f_winner)
        0:
            _1561 <= _1557;
        1:
            _1561 <= _1558;
        2:
            _1561 <= _1559;
        default:
            _1561 <= _1560;
        endcase
    end
    assign _1563 = _1393 ? _1562 : _1561;
    assign _1564 = _1563 & _1408;
    assign _1407 = _695[7:0];
    assign _1405 = _712[70:63];
    assign _1404 = _706[70:63];
    assign _1403 = _700[70:63];
    assign _1402 = _300[70:63];
    always @* begin
        case (f_winner)
        0:
            _1406 <= _1402;
        1:
            _1406 <= _1403;
        2:
            _1406 <= _1404;
        default:
            _1406 <= _1405;
        endcase
    end
    assign _1408 = _1393 ? _1407 : _1406;
    assign _1555 = ~ _1408;
    assign _1556 = f_pout & _1555;
    assign _1565 = _1556 | _1564;
    assign _1567 = _1565 & _1566;
    assign _1575 = _1567 | _1574;
    assign _1395 = 2'b00;
    assign _1396 = _643 == _1395;
    assign _1397 = _1396 | _645;
    assign _1398 = _1394 & _1397;
    assign _1576 = _1398 ? _1575 : f_pout;
    assign _1578 = _1387 ? _1283 : _1576;
    assign _22 = _1578;
    always @(posedge _277) begin
        if (_275)
            f_pout <= _1283;
        else
            f_pout <= _22;
    end
    assign _1476 = f_pout[7:7];
    assign _1471 = { _1464,
                     _1467,
                     _1470 };
    assign _1472 = _1471[23:21];
    always @* begin
        case (_1472)
        0:
            _1487 <= _1476;
        1:
            _1487 <= f_lane0_out;
        2:
            _1487 <= _1479;
        3:
            _1487 <= _1480;
        4:
            _1487 <= _1482;
        5:
            _1487 <= f_lane1_out;
        6:
            _1487 <= _1485;
        default:
            _1487 <= _1486;
        endcase
    end
    assign _1551 = { _1487,
                     _1496,
                     _1505,
                     _1514,
                     _1523,
                     _1532,
                     _1541,
                     _1550 };
    assign _1580 = _1551 & _1579;
    always @(posedge _277) begin
        if (_275)
            _1624 <= _1395;
        else
            _1624 <= _1621;
    end
    assign _1631 = { _1624,
                     _1627,
                     _1630 };
    always @(posedge _277) begin
        if (_275)
            _1590 <= _1067;
        else
            _1590 <= _1191;
    end
    assign _1597 = { _1590,
                     _1592,
                     _1593,
                     _1596 };
    always @(posedge _277) begin
        if (_275)
            _1586 <= _1395;
        else
            _1586 <= f_winner;
    end
    assign _1583 = _1203[5:4];
    assign _1587 = { _1583,
                     _1586 };
    assign _1582 = _1203[3:0];
    assign _1581 = _1194[5:4];
    always @* begin
        case (_1581)
        0:
            _1632 <= _1582;
        1:
            _1632 <= _1587;
        2:
            _1632 <= _1597;
        default:
            _1632 <= _1631;
        endcase
    end
    always @(posedge _277) begin
        if (_275)
            _1637 <= _1067;
        else
            _1637 <= f_viol_now;
    end
    assign _5872 = ~ _89;
    assign _5871 = ~ _90;
    assign _5873 = { _263,
                     _101,
                     _99,
                     _91,
                     _5871,
                     _5872,
                     _88,
                     _87 };
    assign _1876 = 5'b11111;
    assign _1877 = _1671 == _1876;
    assign _1878 = _1668 & _1877;
    always @(posedge _277) begin
        if (_275)
            _1879 <= _1283;
        else
            if (_1878)
                _1879 <= _142;
    end
    assign _1870 = 5'b11110;
    assign _1871 = _1671 == _1870;
    assign _1872 = _1668 & _1871;
    always @(posedge _277) begin
        if (_275)
            _1873 <= _1283;
        else
            if (_1872)
                _1873 <= _142;
    end
    assign _1864 = 5'b11101;
    assign _1865 = _1671 == _1864;
    assign _1866 = _1668 & _1865;
    always @(posedge _277) begin
        if (_275)
            _1867 <= _1283;
        else
            if (_1866)
                _1867 <= _142;
    end
    assign _1858 = 5'b11100;
    assign _1859 = _1671 == _1858;
    assign _1860 = _1668 & _1859;
    always @(posedge _277) begin
        if (_275)
            _1861 <= _1283;
        else
            if (_1860)
                _1861 <= _142;
    end
    assign _1852 = 5'b11011;
    assign _1853 = _1671 == _1852;
    assign _1854 = _1668 & _1853;
    always @(posedge _277) begin
        if (_275)
            _1855 <= _1283;
        else
            if (_1854)
                _1855 <= _142;
    end
    assign _1846 = 5'b11010;
    assign _1847 = _1671 == _1846;
    assign _1848 = _1668 & _1847;
    always @(posedge _277) begin
        if (_275)
            _1849 <= _1283;
        else
            if (_1848)
                _1849 <= _142;
    end
    assign _1840 = 5'b11001;
    assign _1841 = _1671 == _1840;
    assign _1842 = _1668 & _1841;
    always @(posedge _277) begin
        if (_275)
            _1843 <= _1283;
        else
            if (_1842)
                _1843 <= _142;
    end
    assign _1834 = 5'b11000;
    assign _1835 = _1671 == _1834;
    assign _1836 = _1668 & _1835;
    always @(posedge _277) begin
        if (_275)
            _1837 <= _1283;
        else
            if (_1836)
                _1837 <= _142;
    end
    assign _1828 = 5'b10111;
    assign _1829 = _1671 == _1828;
    assign _1830 = _1668 & _1829;
    always @(posedge _277) begin
        if (_275)
            _1831 <= _1283;
        else
            if (_1830)
                _1831 <= _142;
    end
    assign _1822 = 5'b10110;
    assign _1823 = _1671 == _1822;
    assign _1824 = _1668 & _1823;
    always @(posedge _277) begin
        if (_275)
            _1825 <= _1283;
        else
            if (_1824)
                _1825 <= _142;
    end
    assign _1816 = 5'b10101;
    assign _1817 = _1671 == _1816;
    assign _1818 = _1668 & _1817;
    always @(posedge _277) begin
        if (_275)
            _1819 <= _1283;
        else
            if (_1818)
                _1819 <= _142;
    end
    assign _1810 = 5'b10100;
    assign _1811 = _1671 == _1810;
    assign _1812 = _1668 & _1811;
    always @(posedge _277) begin
        if (_275)
            _1813 <= _1283;
        else
            if (_1812)
                _1813 <= _142;
    end
    assign _1804 = 5'b10011;
    assign _1805 = _1671 == _1804;
    assign _1806 = _1668 & _1805;
    always @(posedge _277) begin
        if (_275)
            _1807 <= _1283;
        else
            if (_1806)
                _1807 <= _142;
    end
    assign _1798 = 5'b10010;
    assign _1799 = _1671 == _1798;
    assign _1800 = _1668 & _1799;
    always @(posedge _277) begin
        if (_275)
            _1801 <= _1283;
        else
            if (_1800)
                _1801 <= _142;
    end
    assign _1792 = 5'b10001;
    assign _1793 = _1671 == _1792;
    assign _1794 = _1668 & _1793;
    always @(posedge _277) begin
        if (_275)
            _1795 <= _1283;
        else
            if (_1794)
                _1795 <= _142;
    end
    assign _1786 = 5'b10000;
    assign _1787 = _1671 == _1786;
    assign _1788 = _1668 & _1787;
    always @(posedge _277) begin
        if (_275)
            _1789 <= _1283;
        else
            if (_1788)
                _1789 <= _142;
    end
    assign _1780 = 5'b01111;
    assign _1781 = _1671 == _1780;
    assign _1782 = _1668 & _1781;
    always @(posedge _277) begin
        if (_275)
            _1783 <= _1283;
        else
            if (_1782)
                _1783 <= _142;
    end
    assign _1774 = 5'b01110;
    assign _1775 = _1671 == _1774;
    assign _1776 = _1668 & _1775;
    always @(posedge _277) begin
        if (_275)
            _1777 <= _1283;
        else
            if (_1776)
                _1777 <= _142;
    end
    assign _1768 = 5'b01101;
    assign _1769 = _1671 == _1768;
    assign _1770 = _1668 & _1769;
    always @(posedge _277) begin
        if (_275)
            _1771 <= _1283;
        else
            if (_1770)
                _1771 <= _142;
    end
    assign _1762 = 5'b01100;
    assign _1763 = _1671 == _1762;
    assign _1764 = _1668 & _1763;
    always @(posedge _277) begin
        if (_275)
            _1765 <= _1283;
        else
            if (_1764)
                _1765 <= _142;
    end
    assign _1756 = 5'b01011;
    assign _1757 = _1671 == _1756;
    assign _1758 = _1668 & _1757;
    always @(posedge _277) begin
        if (_275)
            _1759 <= _1283;
        else
            if (_1758)
                _1759 <= _142;
    end
    assign _1750 = 5'b01010;
    assign _1751 = _1671 == _1750;
    assign _1752 = _1668 & _1751;
    always @(posedge _277) begin
        if (_275)
            _1753 <= _1283;
        else
            if (_1752)
                _1753 <= _142;
    end
    assign _1744 = 5'b01001;
    assign _1745 = _1671 == _1744;
    assign _1746 = _1668 & _1745;
    always @(posedge _277) begin
        if (_275)
            _1747 <= _1283;
        else
            if (_1746)
                _1747 <= _142;
    end
    assign _1738 = 5'b01000;
    assign _1739 = _1671 == _1738;
    assign _1740 = _1668 & _1739;
    always @(posedge _277) begin
        if (_275)
            _1741 <= _1283;
        else
            if (_1740)
                _1741 <= _142;
    end
    assign _1732 = 5'b00111;
    assign _1733 = _1671 == _1732;
    assign _1734 = _1668 & _1733;
    always @(posedge _277) begin
        if (_275)
            _1735 <= _1283;
        else
            if (_1734)
                _1735 <= _142;
    end
    assign _1726 = 5'b00110;
    assign _1727 = _1671 == _1726;
    assign _1728 = _1668 & _1727;
    always @(posedge _277) begin
        if (_275)
            _1729 <= _1283;
        else
            if (_1728)
                _1729 <= _142;
    end
    assign _1720 = 5'b00101;
    assign _1721 = _1671 == _1720;
    assign _1722 = _1668 & _1721;
    always @(posedge _277) begin
        if (_275)
            _1723 <= _1283;
        else
            if (_1722)
                _1723 <= _142;
    end
    assign _1714 = 5'b00100;
    assign _1715 = _1671 == _1714;
    assign _1716 = _1668 & _1715;
    always @(posedge _277) begin
        if (_275)
            _1717 <= _1283;
        else
            if (_1716)
                _1717 <= _142;
    end
    assign _1708 = 5'b00011;
    assign _1709 = _1671 == _1708;
    assign _1710 = _1668 & _1709;
    always @(posedge _277) begin
        if (_275)
            _1711 <= _1283;
        else
            if (_1710)
                _1711 <= _142;
    end
    assign _1702 = 5'b00010;
    assign _1703 = _1671 == _1702;
    assign _1704 = _1668 & _1703;
    always @(posedge _277) begin
        if (_275)
            _1705 <= _1283;
        else
            if (_1704)
                _1705 <= _142;
    end
    assign _1696 = 5'b00001;
    assign _1697 = _1671 == _1696;
    assign _1698 = _1668 & _1697;
    always @(posedge _277) begin
        if (_275)
            _1699 <= _1283;
        else
            if (_1698)
                _1699 <= _142;
    end
    assign _1690 = 5'b00000;
    assign _1673 = _1671 + _1696;
    assign _1674 = _1668 ? _1673 : _1671;
    assign _28 = _1674;
    always @(posedge _277) begin
        if (_275)
            _1671 <= _1690;
        else
            _1671 <= _28;
    end
    assign _1691 = _1671 == _1690;
    assign _1692 = _1668 & _1691;
    always @(posedge _277) begin
        if (_275)
            _1693 <= _1283;
        else
            if (_1692)
                _1693 <= _142;
    end
    assign _1686 = _1684 + _1696;
    assign _1687 = _1681 ? _1686 : _1684;
    assign _29 = _1687;
    always @(posedge _277) begin
        if (_275)
            _1684 <= _1690;
        else
            _1684 <= _29;
    end
    always @* begin
        case (_1684)
        0:
            _1880 <= _1693;
        1:
            _1880 <= _1699;
        2:
            _1880 <= _1705;
        3:
            _1880 <= _1711;
        4:
            _1880 <= _1717;
        5:
            _1880 <= _1723;
        6:
            _1880 <= _1729;
        7:
            _1880 <= _1735;
        8:
            _1880 <= _1741;
        9:
            _1880 <= _1747;
        10:
            _1880 <= _1753;
        11:
            _1880 <= _1759;
        12:
            _1880 <= _1765;
        13:
            _1880 <= _1771;
        14:
            _1880 <= _1777;
        15:
            _1880 <= _1783;
        16:
            _1880 <= _1789;
        17:
            _1880 <= _1795;
        18:
            _1880 <= _1801;
        19:
            _1880 <= _1807;
        20:
            _1880 <= _1813;
        21:
            _1880 <= _1819;
        22:
            _1880 <= _1825;
        23:
            _1880 <= _1831;
        24:
            _1880 <= _1837;
        25:
            _1880 <= _1843;
        26:
            _1880 <= _1849;
        27:
            _1880 <= _1855;
        28:
            _1880 <= _1861;
        29:
            _1880 <= _1867;
        30:
            _1880 <= _1873;
        default:
            _1880 <= _1879;
        endcase
    end
    assign _30 = _1880;
    assign _5864 = _90 ? _1283 : _30;
    assign _5858 = _43[47:40];
    assign _5857 = _43[39:32];
    assign _5856 = _43[31:24];
    assign _5855 = _43[23:16];
    assign _5854 = _43[15:8];
    assign _2242 = 3'b111;
    assign _2243 = _1887 == _2242;
    assign _2244 = _1884 & _2243;
    assign _2241 = 48'b000000000000000000000000000000000000000000000000;
    always @(posedge _277) begin
        if (_275)
            _2245 <= _2241;
        else
            if (_2244)
                _2245 <= _41;
    end
    assign _2236 = 3'b110;
    assign _2237 = _1887 == _2236;
    assign _2238 = _1884 & _2237;
    always @(posedge _277) begin
        if (_275)
            _2239 <= _2241;
        else
            if (_2238)
                _2239 <= _41;
    end
    assign _2230 = 3'b101;
    assign _2231 = _1887 == _2230;
    assign _2232 = _1884 & _2231;
    always @(posedge _277) begin
        if (_275)
            _2233 <= _2241;
        else
            if (_2232)
                _2233 <= _41;
    end
    assign _2225 = _1887 == _1360;
    assign _2226 = _1884 & _2225;
    always @(posedge _277) begin
        if (_275)
            _2227 <= _2241;
        else
            if (_2226)
                _2227 <= _41;
    end
    assign _2218 = 3'b011;
    assign _2219 = _1887 == _2218;
    assign _2220 = _1884 & _2219;
    always @(posedge _277) begin
        if (_275)
            _2221 <= _2241;
        else
            if (_2220)
                _2221 <= _41;
    end
    assign _2212 = 3'b010;
    assign _2213 = _1887 == _2212;
    assign _2214 = _1884 & _2213;
    always @(posedge _277) begin
        if (_275)
            _2215 <= _2241;
        else
            if (_2214)
                _2215 <= _41;
    end
    assign _2206 = 3'b001;
    assign _2207 = _1887 == _2206;
    assign _2208 = _1884 & _2207;
    always @(posedge _277) begin
        if (_275)
            _2209 <= _2241;
        else
            if (_2208)
                _2209 <= _41;
    end
    assign _1889 = _1887 + _2206;
    assign _1890 = _1884 ? _1889 : _1887;
    assign _31 = _1890;
    always @(posedge _277) begin
        if (_275)
            _1887 <= _1075;
        else
            _1887 <= _31;
    end
    assign _2201 = _1887 == _1075;
    assign _2202 = _1884 & _2201;
    assign _1619 = { _1611,
                     f_unexp_now };
    assign _1621 = f_amb_now ? _1395 : _1619;
    assign _2181 = _2072 - _2177;
    assign _1898 = 29'b11111111111111111111111111111;
    assign _1897 = 29'b00000000000000000000000000000;
    assign _1900 = 29'b00000000000000000000000000001;
    assign _1901 = ts_hi_m1 + _1900;
    assign _1894 = ts_reg[2:0];
    assign _1896 = _1894 == _2242;
    assign _1902 = _1896 ? _1901 : ts_hi_m1;
    assign _32 = _1902;
    always @(posedge _277) begin
        if (_275)
            ts_hi_m1 <= _1898;
        else
            ts_hi_m1 <= _32;
    end
    assign _2179 = ts_reg[31:3];
    assign _1920 = _1907 + _2206;
    assign _1916 = _1907 == _2242;
    assign _1917 = ~ _1916;
    assign _1914 = _688[0:0];
    assign _1918 = _1914 & _1917;
    assign _1921 = _1918 ? _1920 : _1907;
    assign _1911 = _688[0:0];
    assign _1912 = ~ _1911;
    assign _1909 = _320[0:0];
    assign _1908 = f_chg_now[0:0];
    assign _1910 = _1908 & _1909;
    assign _1913 = _1910 & _1912;
    assign _1923 = _1913 ? _2206 : _1921;
    assign _1904 = _284 == _1274;
    assign _1924 = _1904 ? _1923 : _1907;
    assign _33 = _1924;
    always @(posedge _277) begin
        if (_275)
            _1907 <= _1075;
        else
            _1907 <= _33;
    end
    assign _2170 = _688[0:0];
    assign _2172 = _2170 ? _1907 : _1075;
    assign _1941 = _1928 + _2206;
    assign _1937 = _1928 == _2242;
    assign _1938 = ~ _1937;
    assign _1935 = _688[1:1];
    assign _1939 = _1935 & _1938;
    assign _1942 = _1939 ? _1941 : _1928;
    assign _1932 = _688[1:1];
    assign _1933 = ~ _1932;
    assign _1930 = _320[1:1];
    assign _1929 = f_chg_now[1:1];
    assign _1931 = _1929 & _1930;
    assign _1934 = _1931 & _1933;
    assign _1944 = _1934 ? _2206 : _1942;
    assign _1925 = _284 == _1274;
    assign _1945 = _1925 ? _1944 : _1928;
    assign _34 = _1945;
    always @(posedge _277) begin
        if (_275)
            _1928 <= _1075;
        else
            _1928 <= _34;
    end
    assign _2167 = _688[1:1];
    assign _2169 = _2167 ? _1928 : _1075;
    assign _2173 = _2129 ? _2172 : _2169;
    assign _1962 = _1949 + _2206;
    assign _1958 = _1949 == _2242;
    assign _1959 = ~ _1958;
    assign _1956 = _688[2:2];
    assign _1960 = _1956 & _1959;
    assign _1963 = _1960 ? _1962 : _1949;
    assign _1953 = _688[2:2];
    assign _1954 = ~ _1953;
    assign _1951 = _320[2:2];
    assign _1950 = f_chg_now[2:2];
    assign _1952 = _1950 & _1951;
    assign _1955 = _1952 & _1954;
    assign _1965 = _1955 ? _2206 : _1963;
    assign _1946 = _284 == _1274;
    assign _1966 = _1946 ? _1965 : _1949;
    assign _35 = _1966;
    always @(posedge _277) begin
        if (_275)
            _1949 <= _1075;
        else
            _1949 <= _35;
    end
    assign _2163 = _688[2:2];
    assign _2165 = _2163 ? _1949 : _1075;
    assign _1983 = _1970 + _2206;
    assign _1979 = _1970 == _2242;
    assign _1980 = ~ _1979;
    assign _1977 = _688[3:3];
    assign _1981 = _1977 & _1980;
    assign _1984 = _1981 ? _1983 : _1970;
    assign _1974 = _688[3:3];
    assign _1975 = ~ _1974;
    assign _1972 = _320[3:3];
    assign _1971 = f_chg_now[3:3];
    assign _1973 = _1971 & _1972;
    assign _1976 = _1973 & _1975;
    assign _1986 = _1976 ? _2206 : _1984;
    assign _1967 = _284 == _1274;
    assign _1987 = _1967 ? _1986 : _1970;
    assign _36 = _1987;
    always @(posedge _277) begin
        if (_275)
            _1970 <= _1075;
        else
            _1970 <= _36;
    end
    assign _2160 = _688[3:3];
    assign _2162 = _2160 ? _1970 : _1075;
    assign _2166 = _2132 ? _2165 : _2162;
    assign _2174 = _2131 ? _2173 : _2166;
    assign _2004 = _1991 + _2206;
    assign _2000 = _1991 == _2242;
    assign _2001 = ~ _2000;
    assign _1998 = _688[4:4];
    assign _2002 = _1998 & _2001;
    assign _2005 = _2002 ? _2004 : _1991;
    assign _1995 = _688[4:4];
    assign _1996 = ~ _1995;
    assign _1993 = _320[4:4];
    assign _1992 = f_chg_now[4:4];
    assign _1994 = _1992 & _1993;
    assign _1997 = _1994 & _1996;
    assign _2007 = _1997 ? _2206 : _2005;
    assign _1988 = _284 == _1274;
    assign _2008 = _1988 ? _2007 : _1991;
    assign _37 = _2008;
    always @(posedge _277) begin
        if (_275)
            _1991 <= _1075;
        else
            _1991 <= _37;
    end
    assign _2155 = _688[4:4];
    assign _2157 = _2155 ? _1991 : _1075;
    assign _2025 = _2012 + _2206;
    assign _2021 = _2012 == _2242;
    assign _2022 = ~ _2021;
    assign _2019 = _688[5:5];
    assign _2023 = _2019 & _2022;
    assign _2026 = _2023 ? _2025 : _2012;
    assign _2016 = _688[5:5];
    assign _2017 = ~ _2016;
    assign _2014 = _320[5:5];
    assign _2013 = f_chg_now[5:5];
    assign _2015 = _2013 & _2014;
    assign _2018 = _2015 & _2017;
    assign _2028 = _2018 ? _2206 : _2026;
    assign _2009 = _284 == _1274;
    assign _2029 = _2009 ? _2028 : _2012;
    assign _38 = _2029;
    always @(posedge _277) begin
        if (_275)
            _2012 <= _1075;
        else
            _2012 <= _38;
    end
    assign _2152 = _688[5:5];
    assign _2154 = _2152 ? _2012 : _1075;
    assign _2158 = _2136 ? _2157 : _2154;
    assign _2046 = _2033 + _2206;
    assign _2042 = _2033 == _2242;
    assign _2043 = ~ _2042;
    assign _2040 = _688[6:6];
    assign _2044 = _2040 & _2043;
    assign _2047 = _2044 ? _2046 : _2033;
    assign _2037 = _688[6:6];
    assign _2038 = ~ _2037;
    assign _2035 = _320[6:6];
    assign _2034 = f_chg_now[6:6];
    assign _2036 = _2034 & _2035;
    assign _2039 = _2036 & _2038;
    assign _2049 = _2039 ? _2206 : _2047;
    assign _2030 = _284 == _1274;
    assign _2050 = _2030 ? _2049 : _2033;
    assign _39 = _2050;
    always @(posedge _277) begin
        if (_275)
            _2033 <= _1075;
        else
            _2033 <= _39;
    end
    assign _2148 = _688[6:6];
    assign _2150 = _2148 ? _2033 : _1075;
    assign _2067 = _2054 + _2206;
    assign _2063 = _2054 == _2242;
    assign _2064 = ~ _2063;
    assign _2061 = _688[7:7];
    assign _2065 = _2061 & _2064;
    assign _2068 = _2065 ? _2067 : _2054;
    assign _2058 = _688[7:7];
    assign _2059 = ~ _2058;
    assign _2056 = _320[7:7];
    assign _2055 = f_chg_now[7:7];
    assign _2057 = _2055 & _2056;
    assign _2060 = _2057 & _2059;
    assign _2070 = _2060 ? _2206 : _2068;
    assign _2051 = _284 == _1274;
    assign _2071 = _2051 ? _2070 : _2054;
    assign _40 = _2071;
    always @(posedge _277) begin
        if (_275)
            _2054 <= _1075;
        else
            _2054 <= _40;
    end
    assign _2145 = _688[7:7];
    assign _2147 = _2145 ? _2054 : _1075;
    assign _2151 = _2139 ? _2150 : _2147;
    assign _2159 = _2138 ? _2158 : _2151;
    assign _2175 = _2135 ? _2174 : _2159;
    assign _2140 = _718[7:7];
    assign _2139 = _718[6:6];
    assign _2141 = _2139 | _2140;
    assign _2137 = _718[5:5];
    assign _2136 = _718[4:4];
    assign _2138 = _2136 | _2137;
    assign _2142 = _2138 | _2141;
    assign _2133 = _718[3:3];
    assign _2132 = _718[2:2];
    assign _2134 = _2132 | _2133;
    assign _2130 = _718[1:1];
    assign _2129 = _718[0:0];
    assign _2131 = _2129 | _2130;
    assign _2135 = _2131 | _2134;
    assign _2143 = _2135 | _2142;
    assign _2176 = _2143 ? _2175 : _1075;
    assign _2118 = f_watch[0:0];
    assign _2117 = _320[0:0];
    assign _2119 = _2117 & _2118;
    assign _2121 = _2119 ? _540 : _1075;
    assign _2113 = f_watch[1:1];
    assign _2112 = _320[1:1];
    assign _2114 = _2112 & _2113;
    assign _2116 = _2114 ? _519 : _1075;
    assign _2122 = _2116 < _2121;
    assign _2123 = _2122 ? _2121 : _2116;
    assign _2106 = f_watch[2:2];
    assign _2105 = _320[2:2];
    assign _2107 = _2105 & _2106;
    assign _2109 = _2107 ? _496 : _1075;
    assign _2101 = f_watch[3:3];
    assign _2100 = _320[3:3];
    assign _2102 = _2100 & _2101;
    assign _2104 = _2102 ? _475 : _1075;
    assign _2110 = _2104 < _2109;
    assign _2111 = _2110 ? _2109 : _2104;
    assign _2124 = _2111 < _2123;
    assign _2125 = _2124 ? _2123 : _2111;
    assign _2092 = f_watch[4:4];
    assign _2091 = _320[4:4];
    assign _2093 = _2091 & _2092;
    assign _2095 = _2093 ? _450 : _1075;
    assign _2087 = f_watch[5:5];
    assign _2086 = _320[5:5];
    assign _2088 = _2086 & _2087;
    assign _2090 = _2088 ? _429 : _1075;
    assign _2096 = _2090 < _2095;
    assign _2097 = _2096 ? _2095 : _2090;
    assign _2080 = f_watch[6:6];
    assign _2079 = _320[6:6];
    assign _2081 = _2079 & _2080;
    assign _2083 = _2081 ? _406 : _1075;
    assign _2075 = f_watch[7:7];
    assign _2074 = _320[7:7];
    assign _2076 = _2074 & _2075;
    assign _2078 = _2076 ? _385 : _1075;
    assign _2084 = _2078 < _2083;
    assign _2085 = _2084 ? _2083 : _2078;
    assign _2098 = _2085 < _2097;
    assign _2099 = _2098 ? _2097 : _2085;
    assign _2126 = _2099 < _2125;
    assign _2127 = _2126 ? _2125 : _2099;
    assign _2128 = f_unexp_now ? _2127 : _1075;
    assign _2177 = f_amb_now ? _2176 : _2128;
    assign _2072 = ts_reg[2:0];
    assign _2178 = _2072 < _2177;
    assign _2180 = _2178 ? ts_hi_m1 : _2179;
    assign _2182 = { _2180,
                     _2181 };
    assign _2183 = { _2182,
                     _1203,
                     _1621,
                     _307 };
    always @(posedge _277) begin
        if (_275)
            _2186 <= _2241;
        else
            _2186 <= _2183;
    end
    assign _41 = _2186;
    always @(posedge _277) begin
        if (_275)
            _2203 <= _2241;
        else
            if (_2202)
                _2203 <= _41;
    end
    assign _2196 = _2194 + _2206;
    assign _2197 = _2191 ? _2196 : _2194;
    assign _42 = _2197;
    always @(posedge _277) begin
        if (_275)
            _2194 <= _1075;
        else
            _2194 <= _42;
    end
    always @* begin
        case (_2194)
        0:
            _2246 <= _2203;
        1:
            _2246 <= _2209;
        2:
            _2246 <= _2215;
        3:
            _2246 <= _2221;
        4:
            _2246 <= _2227;
        5:
            _2246 <= _2233;
        6:
            _2246 <= _2239;
        default:
            _2246 <= _2245;
        endcase
    end
    assign _43 = _2246;
    assign _5853 = _43[7:0];
    assign _5852 = _1331[2:0];
    always @* begin
        case (_5852)
        0:
            _5859 <= _5853;
        1:
            _5859 <= _5854;
        2:
            _5859 <= _5855;
        3:
            _5859 <= _5856;
        4:
            _5859 <= _5857;
        default:
            _5859 <= _5858;
        endcase
    end
    assign _5861 = _89 ? _1283 : _5859;
    assign _5850 = _46[31:24];
    assign _5849 = _46[23:16];
    assign _5848 = _46[15:8];
    assign _45 = ram_cov_rdata;
    assign _2247 = ~ f_sweeping;
    assign _2248 = _1311 & _2247;
    assign _2250 = _2248 ? _45 : _1250;
    assign _46 = _2250;
    assign _5847 = _46[7:0];
    assign _5846 = _1331[1:0];
    always @* begin
        case (_5846)
        0:
            _5851 <= _5847;
        1:
            _5851 <= _5848;
        2:
            _5851 <= _5849;
        default:
            _5851 <= _5850;
        endcase
    end
    assign _5841 = _53[39:32];
    assign _5840 = _53[31:24];
    assign _5839 = _53[23:16];
    assign _5838 = _53[15:8];
    assign _2486 = 8'b00000001;
    assign _2487 = _2481 + _2486;
    assign _2483 = _2481 == _1281;
    assign _2484 = ~ _2483;
    assign _2476 = ~ _2422;
    assign _2473 = _2451 == _1075;
    assign _2474 = ~ _2473;
    assign _2470 = _2255 | _613;
    assign _2467 = ~ _2424;
    assign _2468 = _2466 & _2467;
    assign _2469 = _2468 & _2259;
    assign _2471 = _2469 & _2470;
    assign _2475 = _2471 & _2474;
    assign _2477 = _2475 & _2476;
    assign _2463 = _2458 & _2462;
    assign _2478 = _2463 | _2477;
    assign _2485 = _2478 & _2484;
    assign _2488 = _2485 ? _2487 : _2481;
    assign _2490 = _2253 ? _1283 : _2488;
    assign _47 = _2490;
    always @(posedge _277) begin
        if (_275)
            _2481 <= _1283;
        else
            _2481 <= _47;
    end
    assign _2730 = _2724 + _2486;
    assign _2726 = _2724 == _1281;
    assign _2727 = ~ _2726;
    assign _2719 = ~ _2662;
    assign _2716 = _2691 == _1075;
    assign _2717 = ~ _2716;
    assign _2713 = _2495 | _627;
    assign _2710 = ~ _2664;
    assign _2711 = _2709 & _2710;
    assign _2712 = _2711 & _2499;
    assign _2714 = _2712 & _2713;
    assign _2718 = _2714 & _2717;
    assign _2720 = _2718 & _2719;
    assign _2462 = _2459 ? _2461 : _598;
    assign _2705 = _2702 & _2462;
    assign _2706 = _2704 | _2705;
    assign _2721 = _2706 | _2720;
    assign _2728 = _2721 & _2727;
    assign _2731 = _2728 ? _2730 : _2724;
    assign _2733 = _2253 ? _1283 : _2731;
    assign _48 = _2733;
    always @(posedge _277) begin
        if (_275)
            _2724 <= _1283;
        else
            _2724 <= _48;
    end
    assign _2769 = _2763 + _2486;
    assign _2765 = _2763 == _1281;
    assign _2766 = ~ _2765;
    assign _2759 = _2756 & _598;
    assign _2760 = _2758 | _2759;
    assign _2767 = _2760 & _2766;
    assign _2770 = _2767 ? _2769 : _2763;
    assign _2772 = _2253 ? _1283 : _2770;
    assign _49 = _2772;
    always @(posedge _277) begin
        if (_275)
            _2763 <= _1283;
        else
            _2763 <= _49;
    end
    assign _2782 = _2776 + _2486;
    assign _2778 = _2776 == _1281;
    assign _2779 = ~ _2778;
    assign _2780 = _2773 & _2779;
    assign _2783 = _2780 ? _2782 : _2776;
    assign _2785 = _2253 ? _1283 : _2783;
    assign _50 = _2785;
    always @(posedge _277) begin
        if (_275)
            _2776 <= _1283;
        else
            _2776 <= _50;
    end
    assign _2814 = _2808 + _2486;
    assign _2810 = _2808 == _1281;
    assign _2811 = ~ _2810;
    assign _2812 = _2805 & _2811;
    assign _2815 = _2812 ? _2814 : _2808;
    assign _2799 = _1261[5:5];
    assign _2798 = _2796 == _2879;
    assign _2800 = _2798 ? _2799 : _1067;
    assign _2801 = _2794 ? _2800 : _1067;
    assign _51 = _2801;
    always @(posedge _277) begin
        if (_275)
            _2253 <= _1067;
        else
            _2253 <= _51;
    end
    assign _2817 = _2253 ? _1283 : _2815;
    assign _52 = _2817;
    always @(posedge _277) begin
        if (_275)
            _2808 <= _1283;
        else
            _2808 <= _52;
    end
    assign _2818 = { _2808,
                     _2776,
                     _2763,
                     _2724,
                     _2481 };
    assign _53 = _2818;
    assign _5837 = _53[7:0];
    assign _5836 = _1331[2:0];
    always @* begin
        case (_5836)
        0:
            _5843 <= _5837;
        1:
            _5843 <= _5838;
        2:
            _5843 <= _5839;
        3:
            _5843 <= _5840;
        4:
            _5843 <= _5841;
        default:
            _5843 <= _1283;
        endcase
    end
    assign _5831 = { _1075,
                     _1652 };
    assign _5828 = _1640[4:0];
    assign _5826 = _1640[5:5];
    assign _5829 = { _5826,
                     _1395,
                     _5828 };
    assign _5825 = 8'b01000000;
    assign _5824 = 8'b00100000;
    assign _5823 = 8'b00100100;
    assign _2856 = 1'b1;
    assign _2834 = _1394 & _2833;
    assign _2852 = _2834 & _2851;
    assign _2857 = _2852 ? _2856 : _2855;
    assign _2859 = _2821 ? _1067 : _2857;
    assign _54 = _2859;
    always @(posedge _277) begin
        if (_275)
            _2855 <= _1067;
        else
            _2855 <= _54;
    end
    assign _55 = _2855;
    assign _56 = f_sweeping;
    assign _57 = f_image_valid;
    assign _5821 = { _57,
                     _56,
                     _55,
                     _1690 };
    assign _2869 = 4'b0010;
    assign _2868 = _1331[3:0];
    assign _2870 = _2868 == _2869;
    assign _2871 = _2870 ? _1261 : _1464;
    assign _2872 = _2867 ? _2871 : _1464;
    assign _58 = _2872;
    always @(posedge _277) begin
        if (_275)
            _1464 <= _1283;
        else
            _1464 <= _58;
    end
    assign _2874 = 4'b0001;
    assign _2873 = _1331[3:0];
    assign _2875 = _2873 == _2874;
    assign _2876 = _2875 ? _1261 : _1467;
    assign _2877 = _2867 ? _2876 : _1467;
    assign _59 = _2877;
    always @(posedge _277) begin
        if (_275)
            _1467 <= _1283;
        else
            _1467 <= _59;
    end
    assign _2879 = 4'b0000;
    assign _2878 = _1331[3:0];
    assign _2880 = _2878 == _2879;
    assign _2881 = _2880 ? _1261 : _1470;
    assign _2882 = _2867 ? _2881 : _1470;
    assign _60 = _2882;
    always @(posedge _277) begin
        if (_275)
            _1470 <= _1283;
        else
            _1470 <= _60;
    end
    assign _5819 = _1331[3:0];
    always @* begin
        case (_5819)
        0:
            _5834 <= _1470;
        1:
            _5834 <= _1467;
        2:
            _5834 <= _1464;
        3:
            _5834 <= _5821;
        4:
            _5834 <= _2486;
        5:
            _5834 <= _5823;
        6:
            _5834 <= _5824;
        7:
            _5834 <= _5825;
        8:
            _5834 <= _5504;
        9:
            _5834 <= _5512;
        10:
            _5834 <= _5520;
        11:
            _5834 <= _5528;
        12:
            _5834 <= _5829;
        13:
            _5834 <= _5831;
        14:
            _5834 <= _1283;
        default:
            _5834 <= _1283;
        endcase
    end
    assign _5815 = _63[15:8];
    assign _2922 = _2920 ? _2206 : _2905;
    assign _2904 = f_lane0_out ? _1360 : _2212;
    assign _2905 = _2898 ? _2904 : _2901;
    assign _2923 = _2367 ? _2922 : _2905;
    assign _2925 = _2884 ? _1075 : _2923;
    assign _2927 = _2466 ? _1075 : _2925;
    assign _61 = _2927;
    always @(posedge _277) begin
        if (_275)
            _2901 <= _1075;
        else
            _2901 <= _61;
    end
    assign _2974 = { _613,
                     _616,
                     _619,
                     _622,
                     gnd,
                     _2901 };
    assign _2967 = _2965 ? _2206 : _2950;
    assign _2949 = f_lane1_out ? _1360 : _2212;
    assign _2950 = _2943 ? _2949 : _2946;
    assign _2968 = _2607 ? _2967 : _2950;
    assign _2970 = _2929 ? _1075 : _2968;
    assign _2972 = _2709 ? _1075 : _2970;
    assign _62 = _2972;
    always @(posedge _277) begin
        if (_275)
            _2946 <= _1075;
        else
            _2946 <= _62;
    end
    assign _2973 = { _627,
                     _630,
                     _633,
                     _636,
                     gnd,
                     _2946 };
    assign _2975 = { _2973,
                     _2974 };
    assign _63 = _2975;
    assign _5814 = _63[7:0];
    assign _5813 = _2981[23:16];
    assign _5812 = _2981[15:8];
    assign _2980 = 24'b000000000000000000000000;
    assign _2992 = _66[31:8];
    assign _2989 = 4'b1000;
    assign _2988 = _1331[3:0];
    assign _2990 = _2988 == _2989;
    assign _2986 = _1245 == _1075;
    assign _2984 = _1237 & _1242;
    assign _2987 = _2984 & _2986;
    assign _2991 = _2987 & _2990;
    assign _2993 = _2991 ? _2992 : _2981;
    assign _2994 = _2983 ? _2993 : _2981;
    assign _2995 = _2978 ? _2994 : _2981;
    assign _64 = _2995;
    always @(posedge _277) begin
        if (_275)
            _2981 <= _2980;
        else
            _2981 <= _64;
    end
    assign _5811 = _2981[7:0];
    assign _2996 = 32'b00000000000000000000000000000001;
    assign _2997 = ts_reg + _2996;
    assign _65 = _2997;
    always @(posedge _277) begin
        if (_275)
            ts_reg <= _1250;
        else
            ts_reg <= _65;
    end
    assign _66 = ts_reg;
    assign _5810 = _66[7:0];
    assign _67 = _1203;
    assign _5809 = { _1395,
                     _67 };
    assign _3063 = _3059 ? _3051 : _3062;
    assign _3065 = _2821 ? _1075 : _3063;
    assign _68 = _3065;
    always @(posedge _277) begin
        if (_275)
            _3062 <= _1075;
        else
            _3062 <= _68;
    end
    assign _69 = _3062;
    assign _3058 = ~ _3057;
    assign _3048 = _2999 ? _2206 : _2212;
    assign _3045 = _3025 ? _2218 : _1360;
    assign _3049 = _3015 ? _3048 : _3045;
    assign _3042 = _3032 ? _2230 : _2236;
    assign _3050 = _3029 ? _3049 : _3042;
    assign _3036 = _3035 & _2459;
    assign _3030 = _1356 | _1309;
    assign _3031 = _3030 | _3007;
    assign _3032 = f_sweeping & _3031;
    assign _3037 = _3032 | _3036;
    assign _3026 = ~ f_image_valid;
    assign _3027 = _1383 & _3026;
    assign _3022 = _3018[1:1];
    assign _3024 = _3022 & _3023;
    assign _3073 = _1331[5:5];
    assign _3075 = _3073 == _1067;
    assign _3077 = _3075 ? _1274 : _1395;
    assign _3070 = _1331[5:5];
    assign _3072 = _3070 == _2856;
    assign _3079 = _3072 ? _1275 : _3077;
    assign _3080 = _3068 ? _3079 : _1395;
    assign _70 = _3080;
    always @(posedge _277) begin
        if (_275)
            _3018 <= _1395;
        else
            _3018 <= _70;
    end
    assign _3019 = _3018[0:0];
    assign _3021 = _3019 & _3020;
    assign _3025 = _3021 | _3024;
    assign _3028 = _3025 | _3027;
    assign _71 = _1199;
    always @(posedge _277) begin
        if (_275)
            _1267 <= _1067;
        else
            _1267 <= _71;
    end
    assign _3012 = _1199 | _1267;
    assign _3011 = _1309 & _1311;
    assign _3013 = _3011 & _3012;
    assign _3009 = ~ _1311;
    assign _3006 = _1245 == _2212;
    assign _3001 = _1229 == _1075;
    assign _3002 = _2978 & _3001;
    assign _3003 = _3002 & _1237;
    assign _3004 = _3003 & _1242;
    assign _3007 = _3004 & _3006;
    assign _1333 = 2'b11;
    assign _1332 = _1331[1:0];
    assign _1334 = _1332 == _1333;
    assign _3083 = _1334 ? _2856 : _1067;
    assign _1247 = _1245 == _2212;
    assign _1248 = _1244 & _1247;
    assign _3084 = _1248 ? _3083 : _1067;
    assign _72 = _3084;
    always @(posedge _277) begin
        if (_275)
            _1309 <= _1067;
        else
            _1309 <= _72;
    end
    assign _3008 = _1309 | _3007;
    assign _3010 = _3008 & _3009;
    assign _3014 = _3010 | _3013;
    assign _2998 = ~ _1311;
    assign _2999 = _1356 & _2998;
    assign _3015 = _2999 | _3014;
    assign _3029 = _3015 | _3028;
    assign _3038 = _3029 | _3037;
    assign _3051 = _3038 ? _3050 : _1075;
    assign _3053 = _3051 == _1075;
    assign _3054 = ~ _3053;
    assign _3059 = _3054 & _3058;
    assign _3091 = _3059 ? _2856 : _3057;
    assign _3087 = _1261[3:3];
    assign _3086 = _2796 == _2879;
    assign _3088 = _3086 ? _3087 : _1067;
    assign _3089 = _2794 ? _3088 : _1067;
    assign _73 = _3089;
    always @(posedge _277) begin
        if (_275)
            _2821 <= _1067;
        else
            _2821 <= _73;
    end
    assign _3093 = _2821 ? _1067 : _3091;
    assign _74 = _3093;
    always @(posedge _277) begin
        if (_275)
            _3057 <= _1067;
        else
            _3057 <= _74;
    end
    assign _75 = _3057;
    assign _76 = _596;
    assign _77 = _1204;
    always @(posedge _277) begin
        if (_275)
            _1207 <= _1283;
        else
            _1207 <= _77;
    end
    assign _1204 = { _1203,
                     f_winner };
    assign _2803 = _1204 == _1207;
    assign _2804 = ~ _2803;
    assign _3094 = ~ _1199;
    assign _3095 = _1196 & _3094;
    assign _78 = _3095;
    always @(posedge _277) begin
        if (_275)
            _1199 <= _1067;
        else
            _1199 <= _78;
    end
    assign _1195 = _1194[2:2];
    assign _1196 = _1191 & _1195;
    assign _2802 = _1196 & _1199;
    assign _2805 = _2802 & _2804;
    assign _3097 = _2805 ? _2856 : _1630;
    assign _3099 = _1387 ? _1067 : _3097;
    assign _79 = _3099;
    always @(posedge _277) begin
        if (_275)
            _1630 <= _1067;
        else
            _1630 <= _79;
    end
    assign _80 = _1630;
    assign _2773 = _95 & _1882;
    assign _3104 = _2773 ? _2856 : _3102;
    assign _3106 = _1387 ? _1067 : _3104;
    assign _81 = _3106;
    always @(posedge _277) begin
        if (_275)
            _3102 <= _1067;
        else
            _3102 <= _81;
    end
    assign _82 = _3102;
    assign _3110 = _223 & _2461;
    assign _2757 = ~ _2756;
    assign _2750 = _2736 & f_eng_push;
    assign _2758 = _2750 & _2757;
    assign _2703 = ~ _2702;
    assign _2699 = _2493 & _2698;
    assign _2704 = _2699 & _2703;
    assign _3107 = _2704 | _2758;
    assign _83 = _3107;
    assign _3108 = f_rx_push & _598;
    assign _3109 = _3108 | _83;
    assign _3111 = _3109 | _3110;
    assign _3113 = _3111 ? _2856 : _1627;
    assign _3115 = _1387 ? _1067 : _3113;
    assign _84 = _3115;
    always @(posedge _277) begin
        if (_275)
            _1627 <= _1067;
        else
            _1627 <= _84;
    end
    assign _85 = _1627;
    assign _5807 = { _85,
                     _82,
                     _80,
                     _76,
                     _75,
                     _69 };
    assign _3116 = 4'b0100;
    assign _3117 = _2796 == _3116;
    assign _3118 = _3117 ? _1261 : _1461;
    assign _3119 = _2794 ? _3118 : _1461;
    assign _86 = _3119;
    always @(posedge _277) begin
        if (_275)
            _1461 <= _1283;
        else
            _1461 <= _86;
    end
    assign _5806 = { _1395,
                     _3200 };
    assign _5804 = { _1395,
                     _3192 };
    assign _5802 = { _1395,
                     _1194 };
    assign _87 = f_in_fetch;
    assign _88 = _2461;
    assign _89 = _1659;
    assign _5799 = ~ _89;
    assign _90 = _1679;
    assign _5798 = ~ _90;
    assign _1591 = _695[60:60];
    assign _1592 = f_in_eval & _1591;
    assign _91 = _1592;
    assign _3128 = _695[61:61];
    assign _3129 = _1393 & _3128;
    assign _3131 = _3129 ? _2856 : _1665;
    assign _3122 = _1261[2:2];
    assign _3121 = _2796 == _2879;
    assign _3123 = _3121 ? _3122 : _1067;
    assign _3124 = _2794 ? _3123 : _1067;
    assign _92 = _3124;
    always @(posedge _277) begin
        if (_275)
            _3127 <= _1067;
        else
            _3127 <= _92;
    end
    assign _3133 = _3127 ? _1067 : _3131;
    assign _3135 = _1387 ? _1067 : _3133;
    assign _93 = _3135;
    always @(posedge _277) begin
        if (_275)
            _1665 <= _1067;
        else
            _1665 <= _93;
    end
    assign _3155 = _96 + _2874;
    assign _3153 = _96 - _2874;
    assign _3156 = _1884 ? _3155 : _3153;
    assign _2190 = ~ _1659;
    assign _3141 = _1331[2:0];
    assign _3143 = _3141 == _2230;
    assign _3139 = _1245 == _2218;
    assign _3140 = _3137 & _3139;
    assign _3144 = _3140 & _3143;
    assign _3147 = _3144 ? _2856 : _1067;
    assign _94 = _3147;
    always @(posedge _277) begin
        if (_275)
            _2189 <= _1067;
        else
            _2189 <= _94;
    end
    assign _2191 = _2189 & _2190;
    assign _1882 = _96 == _2989;
    assign _1883 = ~ _1882;
    always @(posedge _277) begin
        if (_275)
            _3150 <= _1067;
        else
            _3150 <= f_viol_now;
    end
    assign _95 = _3150;
    assign _1884 = _95 & _1883;
    assign _3151 = _1884 ^ _2191;
    assign _3157 = _3151 ? _3156 : _96;
    always @(posedge _277) begin
        if (_275)
            _3160 <= _2879;
        else
            _3160 <= _3157;
    end
    assign _96 = _3160;
    assign _1659 = _96 == _2879;
    assign _1660 = ~ _1659;
    assign _3164 = _1261[4:0];
    assign _3162 = 4'b1101;
    assign _3161 = _1331[3:0];
    assign _3163 = _3161 == _3162;
    assign _3165 = _3163 ? _3164 : _1652;
    assign _3166 = _2867 ? _3165 : _1652;
    assign _97 = _3166;
    always @(posedge _277) begin
        if (_275)
            _1652 <= _1690;
        else
            _1652 <= _97;
    end
    assign _1653 = { gnd,
                     _1652 };
    assign _1654 = _1653 < _224;
    assign _1655 = ~ _1654;
    assign _1649 = _1640[5:5];
    assign _1656 = _1649 & _1655;
    assign _1639 = 6'b000000;
    assign _3171 = _1261[4:0];
    assign _3170 = _1261[7:7];
    assign _3172 = { _3170,
                     _3171 };
    assign _3168 = 4'b1100;
    assign _3167 = _1331[3:0];
    assign _3169 = _3167 == _3168;
    assign _3173 = _3169 ? _3172 : _1640;
    assign _3174 = _2867 ? _3173 : _1640;
    assign _98 = _3174;
    always @(posedge _277) begin
        if (_275)
            _1640 <= _1639;
        else
            _1640 <= _98;
    end
    assign _1641 = _1640[4:0];
    assign _1643 = _1641 == _1690;
    assign _1645 = _1643 ? _1696 : _1641;
    assign _1646 = { gnd,
                     _1645 };
    assign _1647 = _131 < _1646;
    assign _1648 = ~ _1647;
    assign _1657 = _1648 | _1656;
    assign _1661 = _1657 | _1660;
    assign _1662 = _1661 | _1596;
    assign _1666 = _1662 | _1665;
    assign _99 = _1666;
    assign _3180 = f_policy == _1333;
    assign _3182 = _3180 ? _2856 : _1596;
    assign _3178 = f_policy == _1395;
    assign _3184 = _3178 ? _2856 : _3182;
    assign _3185 = f_viol_now ? _3184 : _1596;
    assign _3186 = _1191 ? _1596 : _3185;
    assign _3176 = _284 == _1275;
    assign _3187 = _3176 ? _3186 : _1596;
    assign _3189 = _1387 ? _1067 : _3187;
    assign _100 = _3189;
    always @(posedge _277) begin
        if (_275)
            _1596 <= _1067;
        else
            _1596 <= _100;
    end
    assign _101 = _1596;
    assign _5731 = _1393 ? _1275 : _284;
    assign _5727 = _3221 ? _1274 : _284;
    assign _5718 = f_policy == _1333;
    assign _5720 = _5718 ? _1395 : _284;
    assign _5717 = f_policy == _1275;
    assign _5722 = _5717 ? _1274 : _5720;
    assign _5716 = f_policy == _1395;
    assign _5724 = _5716 ? _1395 : _5722;
    assign _5725 = f_viol_now ? _5724 : _284;
    assign _1186 = f_chgmask3 & f_multi_eff;
    assign _1188 = _1186 == _1283;
    assign _1179 = _1139 == _1064;
    assign _1174 = 16'b0000000000000000;
    assign _1175 = _1139 == _1174;
    assign _1176 = _1175 & _1156;
    assign _1173 = _1115 == _1135;
    assign _1177 = _1173 | _1176;
    assign _1180 = _1114 ? _1179 : _1177;
    assign _1170 = _601[3:0];
    assign _1172 = _1170 == _2879;
    assign _1181 = _1172 | _1180;
    assign _1168 = _1139 == _1064;
    assign _1164 = _1139 == _1174;
    assign _1165 = _1164 & _1156;
    assign _1162 = _1115 == _1135;
    assign _1166 = _1162 | _1165;
    assign _1169 = _1114 ? _1168 : _1166;
    assign _1160 = _1126 == _1064;
    always @(posedge _277) begin
        if (_275)
            _1054 <= _1075;
        else
            _1054 <= _1051;
    end
    assign _1155 = { _1082,
                     _1054 };
    assign _1156 = _1112 < _1155;
    assign _1153 = _1126 == _1174;
    assign _1157 = _1153 & _1156;
    assign _1151 = _1115 == _1123;
    assign _1158 = _1151 | _1157;
    assign _1161 = _1114 ? _1160 : _1158;
    assign _1150 = _712[104:103];
    always @* begin
        case (_1150)
        0:
            _1182 <= vdd;
        1:
            _1182 <= _1161;
        2:
            _1182 <= _1169;
        default:
            _1182 <= _1181;
        endcase
    end
    assign _1149 = ~ _645;
    assign _1183 = _1149 | _1182;
    assign _1146 = _712[62:62];
    assign _1144 = _712[61:58];
    always @* begin
        case (_1144)
        0:
            _1145 <= vdd;
        1:
            _1145 <= _586;
        2:
            _1145 <= _590;
        3:
            _1145 <= _594;
        4:
            _1145 <= _596;
        5:
            _1145 <= _598;
        6:
            _1145 <= _602;
        7:
            _1145 <= _608;
        8:
            _1145 <= _613;
        9:
            _1145 <= _616;
        10:
            _1145 <= _619;
        11:
            _1145 <= _622;
        12:
            _1145 <= _627;
        13:
            _1145 <= _630;
        14:
            _1145 <= _633;
        default:
            _1145 <= _636;
        endcase
    end
    assign _1147 = _1145 ^ _1146;
    assign _1139 = _712[57:42];
    assign _1141 = _1139 == _1064;
    assign _1134 = 17'b00000000000000000;
    assign _1130 = _1012[57:42];
    assign _1131 = { gnd,
                     _1130 };
    assign _1132 = _1131 + _1119;
    always @(posedge _277) begin
        if (_275)
            _1135 <= _1134;
        else
            _1135 <= _1132;
    end
    assign _1136 = _1135 < _1115;
    assign _1137 = ~ _1136;
    assign _1126 = _712[41:26];
    assign _1128 = _1126 == _1174;
    assign _1043 = _1013[0:0];
    assign _1045 = _1043 ? _548 : _1075;
    assign _1040 = _1013[1:1];
    assign _1042 = _1040 ? _527 : _1075;
    assign _1046 = _1042 < _1045;
    assign _1047 = _1046 ? _1045 : _1042;
    assign _1035 = _1013[2:2];
    assign _1037 = _1035 ? _504 : _1075;
    assign _1032 = _1013[3:3];
    assign _1034 = _1032 ? _483 : _1075;
    assign _1038 = _1034 < _1037;
    assign _1039 = _1038 ? _1037 : _1034;
    assign _1048 = _1039 < _1047;
    assign _1049 = _1048 ? _1047 : _1039;
    assign _1025 = _1013[4:4];
    assign _1027 = _1025 ? _458 : _1075;
    assign _1022 = _1013[5:5];
    assign _1024 = _1022 ? _437 : _1075;
    assign _1028 = _1024 < _1027;
    assign _1029 = _1028 ? _1027 : _1024;
    assign _1017 = _1013[6:6];
    assign _1019 = _1017 ? _414 : _1075;
    assign _1013 = _1012[23:16];
    assign _1014 = _1013[7:7];
    assign _1016 = _1014 ? _393 : _1075;
    assign _1020 = _1016 < _1019;
    assign _1021 = _1020 ? _1019 : _1016;
    assign _1030 = _1021 < _1029;
    assign _1031 = _1030 ? _1029 : _1021;
    assign _1050 = _1031 < _1049;
    assign _1051 = _1050 ? _1049 : _1031;
    assign _1118 = 14'b00000000000000;
    assign _1119 = { _1118,
                     _1051 };
    assign _1012 = _368[511:400];
    assign _1116 = _1012[41:26];
    assign _1117 = { gnd,
                     _1116 };
    assign _1120 = _1117 + _1119;
    always @(posedge _277) begin
        if (_275)
            _1123 <= _1134;
        else
            _1123 <= _1120;
    end
    assign _1115 = { gnd,
                     _1112 };
    assign _1124 = _1115 < _1123;
    assign _1125 = ~ _1124;
    assign _1129 = _1125 | _1128;
    assign _1138 = _1129 & _1137;
    assign _1057 = _712[25:24];
    always @* begin
        case (_1057)
        0:
            _1112 <= _335;
        1:
            _1112 <= _338;
        2:
            _1112 <= _341;
        default:
            _1112 <= _341;
        endcase
    end
    assign _1114 = _1112 == _1064;
    assign _1142 = _1114 ? _1141 : _1138;
    assign _1106 = f_changed_all & f_chgmask3;
    assign _1108 = _1106 == _1283;
    assign _1109 = ~ _1108;
    assign _1105 = f_chgmask3 == _1283;
    assign _1110 = _1105 | _1109;
    assign _1099 = _712[7:0];
    assign _1097 = _712[15:8];
    assign _1098 = _307 ^ _1097;
    assign _1100 = _1098 & _1099;
    assign _1102 = _1100 == _1283;
    assign _1103 = f_valid3 & _1102;
    assign _1111 = _1103 & _1110;
    assign _1143 = _1111 & _1142;
    assign _1148 = _1143 & _1147;
    assign _1184 = _1148 & _1183;
    assign _1185 = f_in_eval & _1184;
    assign _1189 = _1185 & _1188;
    assign f_fire3 = _1189 & _727;
    assign _691 = f_chgmask0 & f_multi_eff;
    assign _693 = _691 == _1283;
    assign _679 = _576 == _1064;
    assign _675 = _576 == _1174;
    assign _676 = _675 & _656;
    assign _673 = _346 == _572;
    assign _677 = _673 | _676;
    assign _680 = _344 ? _679 : _677;
    assign _670 = _601[3:0];
    assign _672 = _670 == _2879;
    assign _681 = _672 | _680;
    assign _668 = _576 == _1064;
    assign _664 = _576 == _1174;
    assign _665 = _664 & _656;
    assign _662 = _346 == _572;
    assign _666 = _662 | _665;
    assign _669 = _344 ? _668 : _666;
    assign _660 = _563 == _1064;
    always @(posedge _277) begin
        if (_275)
            _654 <= _1075;
        else
            _654 <= _555;
    end
    assign _655 = { _1082,
                    _654 };
    assign _656 = _342 < _655;
    assign _650 = _563 == _1174;
    assign _657 = _650 & _656;
    assign _648 = _346 == _560;
    assign _658 = _648 | _657;
    assign _661 = _344 ? _660 : _658;
    assign _647 = _300[104:103];
    always @* begin
        case (_647)
        0:
            _682 <= vdd;
        1:
            _682 <= _661;
        2:
            _682 <= _669;
        default:
            _682 <= _681;
        endcase
    end
    assign _646 = ~ _645;
    assign _683 = _646 | _682;
    assign _638 = _300[62:62];
    assign _581 = _300[61:58];
    always @* begin
        case (_581)
        0:
            _637 <= vdd;
        1:
            _637 <= _586;
        2:
            _637 <= _590;
        3:
            _637 <= _594;
        4:
            _637 <= _596;
        5:
            _637 <= _598;
        6:
            _637 <= _602;
        7:
            _637 <= _608;
        8:
            _637 <= _613;
        9:
            _637 <= _616;
        10:
            _637 <= _619;
        11:
            _637 <= _622;
        12:
            _637 <= _627;
        13:
            _637 <= _630;
        14:
            _637 <= _633;
        default:
            _637 <= _636;
        endcase
    end
    assign _639 = _637 ^ _638;
    assign _576 = _300[57:42];
    assign _578 = _576 == _1064;
    assign _567 = _369[57:42];
    assign _568 = { gnd,
                    _567 };
    assign _569 = _568 + _556;
    always @(posedge _277) begin
        if (_275)
            _572 <= _1134;
        else
            _572 <= _569;
    end
    assign _573 = _572 < _346;
    assign _574 = ~ _573;
    assign _563 = _300[41:26];
    assign _565 = _563 == _1174;
    assign _529 = _373[0:0];
    assign _549 = _529 ? _548 : _1075;
    assign _508 = _373[1:1];
    assign _528 = _508 ? _527 : _1075;
    assign _550 = _528 < _549;
    assign _551 = _550 ? _549 : _528;
    assign _485 = _373[2:2];
    assign _505 = _485 ? _504 : _1075;
    assign _464 = _373[3:3];
    assign _484 = _464 ? _483 : _1075;
    assign _506 = _484 < _505;
    assign _507 = _506 ? _505 : _484;
    assign _552 = _507 < _551;
    assign _553 = _552 ? _551 : _507;
    assign _439 = _373[4:4];
    assign _459 = _439 ? _458 : _1075;
    assign _418 = _373[5:5];
    assign _438 = _418 ? _437 : _1075;
    assign _460 = _438 < _459;
    assign _461 = _460 ? _459 : _438;
    assign _395 = _373[6:6];
    assign _415 = _395 ? _414 : _1075;
    assign _373 = _369[23:16];
    assign _374 = _373[7:7];
    assign _394 = _374 ? _393 : _1075;
    assign _416 = _394 < _415;
    assign _417 = _416 ? _415 : _394;
    assign _462 = _417 < _461;
    assign _463 = _462 ? _461 : _417;
    assign _554 = _463 < _553;
    assign _555 = _554 ? _553 : _463;
    assign _556 = { _1118,
                    _555 };
    assign _369 = _368[175:64];
    assign _370 = _369[41:26];
    assign _371 = { gnd,
                    _370 };
    assign _557 = _371 + _556;
    always @(posedge _277) begin
        if (_275)
            _560 <= _1134;
        else
            _560 <= _557;
    end
    assign _346 = { gnd,
                    _342 };
    assign _561 = _346 < _560;
    assign _562 = ~ _561;
    assign _566 = _562 | _565;
    assign _575 = _566 & _574;
    assign _332 = _300[25:24];
    always @* begin
        case (_332)
        0:
            _342 <= _335;
        1:
            _342 <= _338;
        2:
            _342 <= _341;
        default:
            _342 <= _341;
        endcase
    end
    assign _344 = _342 == _1064;
    assign _579 = _344 ? _578 : _575;
    assign _326 = f_changed_all & f_chgmask0;
    assign _328 = _326 == _1283;
    assign _329 = ~ _328;
    assign _317 = f_chgmask0 == _1283;
    assign _330 = _317 | _329;
    assign _310 = _300[7:0];
    assign _308 = _300[15:8];
    assign _309 = _307 ^ _308;
    assign _311 = _309 & _310;
    assign _313 = _311 == _1283;
    assign _5488 = _351 + _2206;
    assign _3195 = _1261[5:0];
    assign _3194 = _2796 == _2869;
    assign _3196 = _3194 ? _3195 : _3192;
    assign _3197 = _2794 ? _3196 : _3192;
    assign _102 = _3197;
    always @(posedge _277) begin
        if (_275)
            _3192 <= _1639;
        else
            _3192 <= _102;
    end
    assign _3222 = _3221 ? _3219 : _1203;
    assign _3203 = _1261[5:0];
    assign _3201 = 4'b0011;
    assign _3202 = _2796 == _3201;
    assign _3204 = _3202 ? _3203 : _3200;
    assign _3205 = _2794 ? _3204 : _3200;
    assign _103 = _3205;
    always @(posedge _277) begin
        if (_275)
            _3200 <= _1639;
        else
            _3200 <= _103;
    end
    assign _3209 = _1387 ? _3200 : _3208;
    assign _104 = _3209;
    always @(posedge _277) begin
        if (_275)
            _3208 <= _1639;
        else
            _3208 <= _104;
    end
    assign _3212 = f_policy == _1275;
    assign _3213 = _3212 ? _3208 : _1203;
    assign _3214 = f_viol_now ? _3213 : _1203;
    assign _3223 = _1191 ? _3222 : _3214;
    assign _3210 = _284 == _1275;
    assign _3224 = _3210 ? _3223 : _1203;
    assign _3225 = _1387 ? _3192 : _3224;
    assign _105 = _3225;
    always @(posedge _277) begin
        if (_275)
            _1203 <= _1639;
        else
            _1203 <= _105;
    end
    assign _3218 = _712[110:105];
    assign _3217 = _706[110:105];
    assign _3216 = _700[110:105];
    assign _3215 = _300[110:105];
    always @* begin
        case (f_winner)
        0:
            _3219 <= _3215;
        1:
            _3219 <= _3216;
        2:
            _3219 <= _3217;
        default:
            _3219 <= _3218;
        endcase
    end
    assign _3220 = _3219 == _1203;
    assign _3221 = ~ _3220;
    assign _5484 = _3221 ? _1075 : _351;
    assign _5479 = f_policy == _1275;
    assign _5481 = _5479 ? _1075 : _351;
    assign _1614 = f_changed_all & f_watch;
    assign _1616 = _1614 == _1283;
    assign _1617 = ~ _1616;
    assign _1612 = ~ _1191;
    assign _1613 = f_in_eval & _1612;
    assign f_unexp_now = _1613 & _1617;
    assign _3229 = ~ f_amb_now;
    assign _3230 = _1611 & _3229;
    assign _3232 = _3230 ? _2856 : _3228;
    assign _3233 = _1191 ? _3228 : _3232;
    assign _3228 = _1394 ? _1067 : _1609;
    assign _3226 = _284 == _1275;
    assign _3234 = _3226 ? _3233 : _3228;
    assign _106 = _3234;
    always @(posedge _277) begin
        if (_275)
            _1609 <= _1067;
        else
            _1609 <= _106;
    end
    assign _1610 = ~ _1609;
    assign _5470 = 16'b0000000000000001;
    assign _5471 = _335 + _5470;
    assign _5467 = _335 == _1064;
    assign _5468 = ~ _5467;
    assign _5469 = _5428 & _5468;
    assign _5472 = _5469 ? _5471 : _335;
    assign _5412 = _695[26:24];
    assign _5410 = _712[93:91];
    assign _5409 = _706[93:91];
    assign _5408 = _700[93:91];
    assign _5407 = _300[93:91];
    assign _1000 = f_chgmask2 & f_multi_eff;
    assign _1002 = _1000 == _1283;
    assign _993 = _950 == _1064;
    assign _989 = _950 == _1174;
    assign _990 = _989 & _970;
    assign _987 = _886 == _946;
    assign _991 = _987 | _990;
    assign _994 = _885 ? _993 : _991;
    assign _984 = _601[3:0];
    assign _986 = _984 == _2879;
    assign _995 = _986 | _994;
    assign _982 = _950 == _1064;
    assign _978 = _950 == _1174;
    assign _979 = _978 & _970;
    assign _976 = _886 == _946;
    assign _980 = _976 | _979;
    assign _983 = _885 ? _982 : _980;
    assign _974 = _937 == _1064;
    always @(posedge _277) begin
        if (_275)
            _968 <= _1075;
        else
            _968 <= _929;
    end
    assign _969 = { _1082,
                    _968 };
    assign _970 = _883 < _969;
    assign _964 = _937 == _1174;
    assign _971 = _964 & _970;
    assign _962 = _886 == _934;
    assign _972 = _962 | _971;
    assign _975 = _885 ? _974 : _972;
    assign _961 = _706[104:103];
    always @* begin
        case (_961)
        0:
            _996 <= vdd;
        1:
            _996 <= _975;
        2:
            _996 <= _983;
        default:
            _996 <= _995;
        endcase
    end
    assign _960 = ~ _645;
    assign _997 = _960 | _996;
    assign _957 = _706[62:62];
    assign _955 = _706[61:58];
    always @* begin
        case (_955)
        0:
            _956 <= vdd;
        1:
            _956 <= _586;
        2:
            _956 <= _590;
        3:
            _956 <= _594;
        4:
            _956 <= _596;
        5:
            _956 <= _598;
        6:
            _956 <= _602;
        7:
            _956 <= _608;
        8:
            _956 <= _613;
        9:
            _956 <= _616;
        10:
            _956 <= _619;
        11:
            _956 <= _622;
        12:
            _956 <= _627;
        13:
            _956 <= _630;
        14:
            _956 <= _633;
        default:
            _956 <= _636;
        endcase
    end
    assign _958 = _956 ^ _957;
    assign _950 = _706[57:42];
    assign _952 = _950 == _1064;
    assign _941 = _887[57:42];
    assign _942 = { gnd,
                    _941 };
    assign _943 = _942 + _930;
    always @(posedge _277) begin
        if (_275)
            _946 <= _1134;
        else
            _946 <= _943;
    end
    assign _947 = _946 < _886;
    assign _948 = ~ _947;
    assign _937 = _706[41:26];
    assign _939 = _937 == _1174;
    assign _921 = _891[0:0];
    assign _923 = _921 ? _548 : _1075;
    assign _918 = _891[1:1];
    assign _920 = _918 ? _527 : _1075;
    assign _924 = _920 < _923;
    assign _925 = _924 ? _923 : _920;
    assign _913 = _891[2:2];
    assign _915 = _913 ? _504 : _1075;
    assign _910 = _891[3:3];
    assign _912 = _910 ? _483 : _1075;
    assign _916 = _912 < _915;
    assign _917 = _916 ? _915 : _912;
    assign _926 = _917 < _925;
    assign _927 = _926 ? _925 : _917;
    assign _903 = _891[4:4];
    assign _905 = _903 ? _458 : _1075;
    assign _900 = _891[5:5];
    assign _902 = _900 ? _437 : _1075;
    assign _906 = _902 < _905;
    assign _907 = _906 ? _905 : _902;
    assign _895 = _891[6:6];
    assign _897 = _895 ? _414 : _1075;
    assign _891 = _887[23:16];
    assign _892 = _891[7:7];
    assign _894 = _892 ? _393 : _1075;
    assign _898 = _894 < _897;
    assign _899 = _898 ? _897 : _894;
    assign _908 = _899 < _907;
    assign _909 = _908 ? _907 : _899;
    assign _928 = _909 < _927;
    assign _929 = _928 ? _927 : _909;
    assign _930 = { _1118,
                    _929 };
    assign _887 = _368[399:288];
    assign _888 = _887[41:26];
    assign _889 = { gnd,
                    _888 };
    assign _931 = _889 + _930;
    always @(posedge _277) begin
        if (_275)
            _934 <= _1134;
        else
            _934 <= _931;
    end
    assign _886 = { gnd,
                    _883 };
    assign _935 = _886 < _934;
    assign _936 = ~ _935;
    assign _940 = _936 | _939;
    assign _949 = _940 & _948;
    assign _882 = _706[25:24];
    always @* begin
        case (_882)
        0:
            _883 <= _335;
        1:
            _883 <= _338;
        2:
            _883 <= _341;
        default:
            _883 <= _341;
        endcase
    end
    assign _885 = _883 == _1064;
    assign _953 = _885 ? _952 : _949;
    assign _876 = f_changed_all & f_chgmask2;
    assign _878 = _876 == _1283;
    assign _879 = ~ _878;
    assign _875 = f_chgmask2 == _1283;
    assign _880 = _875 | _879;
    assign _869 = _706[7:0];
    assign _867 = _706[15:8];
    assign _868 = _307 ^ _867;
    assign _870 = _868 & _869;
    assign _872 = _870 == _1283;
    assign _873 = f_valid2 & _872;
    assign _881 = _873 & _880;
    assign _954 = _881 & _953;
    assign _959 = _954 & _958;
    assign _998 = _959 & _997;
    assign _999 = f_in_eval & _998;
    assign _1003 = _999 & _1002;
    assign f_fire2 = _1003 & _727;
    assign _1007 = f_fire2 ? _1275 : _1333;
    assign f_policy = _695[59:58];
    assign _726 = f_policy == _1274;
    assign f_chgmask3 = _712[23:16];
    assign f_valid3 = _712[111:111];
    assign _716 = f_valid3 ? f_chgmask3 : _1283;
    assign f_chgmask2 = _706[23:16];
    assign f_valid2 = _706[111:111];
    assign _710 = f_valid2 ? f_chgmask2 : _1283;
    assign _704 = f_valid1 ? f_chgmask1 : _1283;
    assign f_chgmask0 = _300[23:16];
    assign _698 = f_valid0 ? f_chgmask0 : _1283;
    assign f_watch = _695[57:50];
    assign _699 = f_watch | _698;
    assign _705 = _699 | _704;
    assign _711 = _705 | _710;
    assign f_relevant = _711 | _716;
    assign _718 = f_multi_eff & f_relevant;
    assign _720 = _718 == _1283;
    assign _721 = ~ _720;
    assign f_amb_now = f_in_eval & _721;
    assign _723 = ~ f_amb_now;
    assign _727 = _723 | _726;
    assign _689 = _320 & f_chg_now;
    assign _3239 = _320 & f_chg_now;
    assign _3240 = _688 | _3239;
    assign _3236 = _284 == _1275;
    assign _3238 = _3236 ? _1283 : _688;
    assign _3235 = _284 == _1274;
    assign _3241 = _3235 ? _3240 : _3238;
    assign _3243 = _1387 ? _1283 : _3241;
    assign _107 = _3243;
    always @(posedge _277) begin
        if (_275)
            _688 <= _1283;
        else
            _688 <= _107;
    end
    assign f_multi_eff = _688 | _689;
    assign _862 = f_chgmask1 & f_multi_eff;
    assign _864 = _862 == _1283;
    assign _855 = _812 == _1064;
    assign _851 = _812 == _1174;
    assign _852 = _851 & _832;
    assign _849 = _748 == _808;
    assign _853 = _849 | _852;
    assign _856 = _747 ? _855 : _853;
    assign _846 = _601[3:0];
    assign _848 = _846 == _2879;
    assign _857 = _848 | _856;
    assign _844 = _812 == _1064;
    assign _840 = _812 == _1174;
    assign _841 = _840 & _832;
    assign _838 = _748 == _808;
    assign _842 = _838 | _841;
    assign _845 = _747 ? _844 : _842;
    assign _836 = _799 == _1064;
    always @(posedge _277) begin
        if (_275)
            _830 <= _1075;
        else
            _830 <= _791;
    end
    assign _831 = { _1082,
                    _830 };
    assign _832 = _745 < _831;
    assign _826 = _799 == _1174;
    assign _833 = _826 & _832;
    assign _824 = _748 == _796;
    assign _834 = _824 | _833;
    assign _837 = _747 ? _836 : _834;
    assign _823 = _700[104:103];
    always @* begin
        case (_823)
        0:
            _858 <= vdd;
        1:
            _858 <= _837;
        2:
            _858 <= _845;
        default:
            _858 <= _857;
        endcase
    end
    assign _3244 = _1194[1:0];
    assign _3245 = _1387 ? _3244 : _643;
    assign _108 = _3245;
    always @(posedge _277) begin
        if (_275)
            _643 <= _1395;
        else
            _643 <= _108;
    end
    assign _645 = _643 == _1275;
    assign _822 = ~ _645;
    assign _859 = _822 | _858;
    assign _819 = _700[62:62];
    assign _3249 = _2965 ? _2856 : _3247;
    assign _3247 = _2943 ? _2856 : _636;
    assign _3250 = _2607 ? _3249 : _3247;
    assign _3252 = _2929 ? _1067 : _3250;
    assign _3254 = _2709 ? _1067 : _3252;
    assign _109 = _3254;
    always @(posedge _277) begin
        if (_275)
            _636 <= _1067;
        else
            _636 <= _109;
    end
    assign _3269 = _3261 ^ _3268;
    assign _3277 = _3269 & _3276;
    assign _3279 = _3277 == _1174;
    assign _3256 = ~ _3255;
    assign _3280 = _3256 & _3279;
    assign _3282 = _3280 ? _2856 : _633;
    assign _3283 = _2621 ? _3282 : _633;
    assign _3284 = _2965 ? _633 : _3283;
    assign _3285 = _2607 ? _3284 : _633;
    assign _3287 = _2929 ? _1067 : _3285;
    assign _3289 = _2709 ? _1067 : _3287;
    assign _110 = _3289;
    always @(posedge _277) begin
        if (_275)
            _633 <= _1067;
        else
            _633 <= _110;
    end
    assign _3297 = _218[1:1];
    assign _3298 = ~ _3297;
    assign _3293 = _1331[4:0];
    assign _3295 = _3293 == _1798;
    assign _3290 = _1331[5:5];
    assign _3292 = _3290 == _2856;
    assign _3296 = _3292 & _3295;
    assign _3299 = _3296 & _3298;
    assign _3300 = _3299 ? _1261 : _3275;
    assign _3301 = _3068 ? _3300 : _3275;
    assign _111 = _3301;
    always @(posedge _277) begin
        if (_275)
            _3275 <= _1283;
        else
            _3275 <= _111;
    end
    assign _3309 = _218[1:1];
    assign _3310 = ~ _3309;
    assign _3305 = _1331[4:0];
    assign _3307 = _3305 == _1804;
    assign _3302 = _1331[5:5];
    assign _3304 = _3302 == _2856;
    assign _3308 = _3304 & _3307;
    assign _3311 = _3308 & _3310;
    assign _3312 = _3311 ? _1261 : _3272;
    assign _3313 = _3068 ? _3312 : _3272;
    assign _112 = _3313;
    always @(posedge _277) begin
        if (_275)
            _3272 <= _1283;
        else
            _3272 <= _112;
    end
    assign _3276 = { _3272,
                     _3275 };
    assign _3321 = _218[1:1];
    assign _3322 = ~ _3321;
    assign _3317 = _1331[4:0];
    assign _3319 = _3317 == _1786;
    assign _3314 = _1331[5:5];
    assign _3316 = _3314 == _2856;
    assign _3320 = _3316 & _3319;
    assign _3323 = _3320 & _3322;
    assign _3324 = _3323 ? _1261 : _3267;
    assign _3325 = _3068 ? _3324 : _3267;
    assign _113 = _3325;
    always @(posedge _277) begin
        if (_275)
            _3267 <= _1283;
        else
            _3267 <= _113;
    end
    assign _3333 = _218[1:1];
    assign _3334 = ~ _3333;
    assign _3329 = _1331[4:0];
    assign _3331 = _3329 == _1792;
    assign _3326 = _1331[5:5];
    assign _3328 = _3326 == _2856;
    assign _3332 = _3328 & _3331;
    assign _3335 = _3332 & _3334;
    assign _3336 = _3335 ? _1261 : _3264;
    assign _3337 = _3068 ? _3336 : _3264;
    assign _114 = _3337;
    always @(posedge _277) begin
        if (_275)
            _3264 <= _1283;
        else
            _3264 <= _114;
    end
    assign _3268 = { _3264,
                     _3267 };
    assign _3376 = g_crc_0[31:16];
    assign _3377 = _3376 ^ _3268;
    assign _3378 = _3377 & _3276;
    assign _3380 = _3378 == _1174;
    assign _3351 = _2956 == _3350;
    assign _3352 = ~ _3351;
    assign _3354 = _3344 ? _3353 : g_crc_bad;
    assign _3355 = _2621 ? _3354 : g_crc_bad;
    assign _3356 = _2965 ? g_crc_bad : _3355;
    assign _3357 = _2607 ? _3356 : g_crc_bad;
    assign _3359 = _2929 ? _1067 : _3357;
    assign _115 = _3359;
    always @(posedge _277) begin
        if (_275)
            g_crc_bad <= _1067;
        else
            g_crc_bad <= _115;
    end
    assign _3353 = g_crc_bad | _3352;
    assign _3370 = ~ _3353;
    assign _3368 = 6'b000001;
    assign _3369 = g_left_0 == _3368;
    assign _3371 = _3369 ? _3370 : _630;
    assign _3372 = _3344 ? _3371 : _630;
    assign _3373 = _2621 ? _3372 : _630;
    assign _3374 = _2965 ? _630 : _3373;
    assign _3375 = _2607 ? _3374 : _630;
    assign _3363 = ~ _2709;
    assign _3361 = ~ _2929;
    assign _3360 = _2662 & _3255;
    assign _3362 = _3360 & _3361;
    assign _3364 = _3362 & _3363;
    assign _116 = _3364;
    always @(posedge _277) begin
        if (_275)
            g_resid_chk <= _1067;
        else
            g_resid_chk <= _116;
    end
    assign _3381 = g_resid_chk ? _3380 : _3375;
    assign _3383 = _2929 ? _1067 : _3381;
    assign _3385 = _2709 ? _1067 : _3383;
    assign _117 = _3385;
    always @(posedge _277) begin
        if (_275)
            _630 <= _1067;
        else
            _630 <= _117;
    end
    assign _3389 = _2920 ? _2856 : _3387;
    assign _3387 = _2898 ? _2856 : _622;
    assign _3390 = _2367 ? _3389 : _3387;
    assign _3392 = _2884 ? _1067 : _3390;
    assign _3394 = _2466 ? _1067 : _3392;
    assign _118 = _3394;
    always @(posedge _277) begin
        if (_275)
            _622 <= _1067;
        else
            _622 <= _118;
    end
    assign _3409 = _3401 ^ _3408;
    assign _3417 = _3409 & _3416;
    assign _3419 = _3417 == _1174;
    assign _3396 = ~ _3395;
    assign _3420 = _3396 & _3419;
    assign _3422 = _3420 ? _2856 : _619;
    assign _3423 = _2381 ? _3422 : _619;
    assign _3424 = _2920 ? _619 : _3423;
    assign _3425 = _2367 ? _3424 : _619;
    assign _3427 = _2884 ? _1067 : _3425;
    assign _3429 = _2466 ? _1067 : _3427;
    assign _119 = _3429;
    always @(posedge _277) begin
        if (_275)
            _619 <= _1067;
        else
            _619 <= _119;
    end
    assign _3437 = _218[0:0];
    assign _3438 = ~ _3437;
    assign _3433 = _1331[4:0];
    assign _3435 = _3433 == _1798;
    assign _3430 = _1331[5:5];
    assign _3432 = _3430 == _1067;
    assign _3436 = _3432 & _3435;
    assign _3439 = _3436 & _3438;
    assign _3440 = _3439 ? _1261 : _3415;
    assign _3441 = _3068 ? _3440 : _3415;
    assign _120 = _3441;
    always @(posedge _277) begin
        if (_275)
            _3415 <= _1283;
        else
            _3415 <= _120;
    end
    assign _3449 = _218[0:0];
    assign _3450 = ~ _3449;
    assign _3445 = _1331[4:0];
    assign _3447 = _3445 == _1804;
    assign _3442 = _1331[5:5];
    assign _3444 = _3442 == _1067;
    assign _3448 = _3444 & _3447;
    assign _3451 = _3448 & _3450;
    assign _3452 = _3451 ? _1261 : _3412;
    assign _3453 = _3068 ? _3452 : _3412;
    assign _121 = _3453;
    always @(posedge _277) begin
        if (_275)
            _3412 <= _1283;
        else
            _3412 <= _121;
    end
    assign _3416 = { _3412,
                     _3415 };
    assign _3461 = _218[0:0];
    assign _3462 = ~ _3461;
    assign _3457 = _1331[4:0];
    assign _3459 = _3457 == _1786;
    assign _3454 = _1331[5:5];
    assign _3456 = _3454 == _1067;
    assign _3460 = _3456 & _3459;
    assign _3463 = _3460 & _3462;
    assign _3464 = _3463 ? _1261 : _3407;
    assign _3465 = _3068 ? _3464 : _3407;
    assign _122 = _3465;
    always @(posedge _277) begin
        if (_275)
            _3407 <= _1283;
        else
            _3407 <= _122;
    end
    assign _3473 = _218[0:0];
    assign _3474 = ~ _3473;
    assign _3469 = _1331[4:0];
    assign _3471 = _3469 == _1792;
    assign _3466 = _1331[5:5];
    assign _3468 = _3466 == _1067;
    assign _3472 = _3468 & _3471;
    assign _3475 = _3472 & _3474;
    assign _3476 = _3475 ? _1261 : _3404;
    assign _3477 = _3068 ? _3476 : _3404;
    assign _123 = _3477;
    always @(posedge _277) begin
        if (_275)
            _3404 <= _1283;
        else
            _3404 <= _123;
    end
    assign _3408 = { _3404,
                     _3407 };
    assign _3516 = g_crc[31:16];
    assign _3517 = _3516 ^ _3408;
    assign _3518 = _3517 & _3416;
    assign _3520 = _3518 == _1174;
    assign _3491 = _2911 == _3490;
    assign _3492 = ~ _3491;
    assign _3494 = _3484 ? _3493 : g_crc_bad_0;
    assign _3495 = _2381 ? _3494 : g_crc_bad_0;
    assign _3496 = _2920 ? g_crc_bad_0 : _3495;
    assign _3497 = _2367 ? _3496 : g_crc_bad_0;
    assign _3499 = _2884 ? _1067 : _3497;
    assign _124 = _3499;
    always @(posedge _277) begin
        if (_275)
            g_crc_bad_0 <= _1067;
        else
            g_crc_bad_0 <= _124;
    end
    assign _3493 = g_crc_bad_0 | _3492;
    assign _3510 = ~ _3493;
    assign _3509 = g_left == _3368;
    assign _3511 = _3509 ? _3510 : _616;
    assign _3512 = _3484 ? _3511 : _616;
    assign _3513 = _2381 ? _3512 : _616;
    assign _3514 = _2920 ? _616 : _3513;
    assign _3515 = _2367 ? _3514 : _616;
    assign _3503 = ~ _2466;
    assign _3501 = ~ _2884;
    assign _3500 = _2422 & _3395;
    assign _3502 = _3500 & _3501;
    assign _3504 = _3502 & _3503;
    assign _125 = _3504;
    always @(posedge _277) begin
        if (_275)
            g_resid_chk_0 <= _1067;
        else
            g_resid_chk_0 <= _125;
    end
    assign _3521 = g_resid_chk_0 ? _3520 : _3515;
    assign _3523 = _2884 ? _1067 : _3521;
    assign _3525 = _2466 ? _1067 : _3523;
    assign _126 = _3525;
    always @(posedge _277) begin
        if (_275)
            _616 <= _1067;
        else
            _616 <= _126;
    end
    assign _3526 = 4'b0101;
    assign _3527 = _2796 == _3526;
    assign _3528 = _3527 ? _1261 : _606;
    assign _3529 = _2794 ? _3528 : _606;
    assign _127 = _3529;
    always @(posedge _277) begin
        if (_275)
            _606 <= _1283;
        else
            _606 <= _127;
    end
    assign _607 = _606[6:0];
    assign _603 = _593[7:1];
    assign _608 = _603 == _607;
    assign _600 = 16'b1010110011100001;
    assign _3534 = _601[10:10];
    assign _3533 = _601[12:12];
    assign _3535 = _3533 ^ _3534;
    assign _3532 = _601[13:13];
    assign _3536 = _3532 ^ _3535;
    assign _3531 = _601[15:15];
    assign _3537 = _3531 ^ _3536;
    assign _3530 = _601[14:0];
    assign _3538 = { _3530,
                     _3537 };
    assign _128 = _3538;
    always @(posedge _277) begin
        if (_275)
            _601 <= _600;
        else
            _601 <= _128;
    end
    assign _602 = _601[0:0];
    assign _597 = 6'b100000;
    assign _3557 = _131 + _3368;
    assign _3555 = _131 - _3368;
    assign _3558 = _1668 ? _3557 : _3555;
    assign _1679 = _131 == _1639;
    assign _1680 = ~ _1679;
    assign _3540 = _1245 == _2230;
    assign _3136 = _1232 & _1237;
    assign _3137 = _3136 & _1242;
    assign _3541 = _3137 & _3540;
    assign _3544 = _3541 ? _2856 : _1067;
    assign _129 = _3544;
    always @(posedge _277) begin
        if (_275)
            _1677 <= _1067;
        else
            _1677 <= _129;
    end
    assign _1681 = _1677 & _1680;
    assign _1667 = ~ _598;
    assign _3551 = ~ _3550;
    assign _3547 = _2736 | f_eng_push;
    assign _3545 = _2493 | _2698;
    assign _3546 = _2458 | _3545;
    assign _3548 = _3546 | _3547;
    assign _3552 = _3548 & _3551;
    assign f_rx_push = _3552;
    assign _1668 = f_rx_push & _1667;
    assign _3553 = _1668 ^ _1681;
    assign _3559 = _3553 ? _3558 : _131;
    always @(posedge _277) begin
        if (_275)
            _3562 <= _1639;
        else
            _3562 <= _3559;
    end
    assign _131 = _3562;
    assign _598 = _131 == _597;
    assign _594 = _593[0:0];
    assign _5223 = _589[7:1];
    assign _5224 = { vdd,
                     _5223 };
    assign _5221 = _5213[7:7];
    assign _5220 = _5213[6:6];
    assign _5219 = _5213[5:5];
    assign _5218 = _5213[4:4];
    assign _5217 = _5213[3:3];
    assign _5216 = _5213[2:2];
    assign _5215 = _5213[1:1];
    assign _5214 = _5213[0:0];
    assign _5222 = { _5214,
                     _5215,
                     _5216,
                     _5217,
                     _5218,
                     _5219,
                     _5220,
                     _5221 };
    assign _5206 = _224 + _3368;
    assign _5204 = _224 - _3368;
    assign _5207 = _3589 ? _5206 : _5204;
    assign _2461 = _224 == _597;
    assign _3588 = ~ _2461;
    assign _3585 = ~ _2459;
    assign _3568 = _3565 ? _2856 : _1067;
    assign _132 = _3568;
    always @(posedge _277) begin
        if (_275)
            _3035 <= _1067;
        else
            _3035 <= _132;
    end
    assign _3586 = _3035 & _3585;
    assign _2456 = ~ _2422;
    assign _2450 = g_bitpos + _2206;
    assign _2445 = ~ _2380;
    assign g_tx_bit = _2435 & _2443;
    assign _2446 = g_tx_bit & _2445;
    assign _2447 = _2446 & g_data_left;
    assign _2448 = _2416 | _2447;
    assign _2451 = _2448 ? _2450 : g_bitpos;
    assign _2453 = _2451 == _1075;
    assign _2454 = ~ _2453;
    assign _2425 = _2424 & _2259;
    assign _2455 = _2425 & _2454;
    assign _2457 = _2455 & _2456;
    assign _2421 = g_bitpos == _2242;
    assign _2408 = g_cnt[5:0];
    assign _2413 = _2408 < _2412;
    assign _2414 = ~ _2413;
    assign _2404 = g_cnt[15:6];
    assign _2406 = _2404 == _1079;
    assign _2407 = ~ _2406;
    assign _2415 = _2407 | _2414;
    assign _5189 = ~ _2261;
    assign _5190 = _2259 & _5189;
    assign _5193 = _5190 ? _1274 : _1275;
    assign _5182 = ~ _2443;
    assign _5183 = _2435 & _5182;
    assign _5184 = _613 | _5183;
    assign _5185 = _5184 | _5174;
    assign _5187 = _5185 ? _1275 : _5181;
    assign _5168 = g_run + _2206;
    assign _5165 = g_run + _2206;
    assign _5161 = vdd == g_last;
    assign _5159 = g_run == _1075;
    assign _5160 = ~ _5159;
    assign _5162 = _5160 & _5161;
    assign _5166 = _5162 ? _5165 : _2206;
    assign _5157 = _2371 == _1275;
    assign _5169 = _5157 ? _5168 : _5166;
    assign _5170 = _5169 == _2378;
    assign _5151 = g_run + _2206;
    assign _5147 = gnd == g_last;
    assign _5145 = g_run == _1075;
    assign _5146 = ~ _5145;
    assign _5148 = _5146 & _5147;
    assign _5152 = _5148 ? _5151 : _2206;
    assign _5143 = _2371 == _1275;
    assign _5154 = _5143 ? _1075 : _5152;
    assign _5155 = _5154 == _2378;
    assign _5171 = _2911 ? _5170 : _5155;
    assign _5172 = _2374 & _5171;
    assign _5173 = ~ _5172;
    assign _5139 = g_left == _3368;
    assign _5137 = g_left == _1639;
    assign _5140 = _3484 ? _5139 : _5137;
    assign _5132 = g_cnt + _5470;
    assign _5133 = _5132 == _2401;
    assign _5130 = g_cnt == _2401;
    assign _5134 = _2403 ? _5133 : _5130;
    assign _5128 = ~ _2920;
    assign _5129 = _2367 & _5128;
    assign _5135 = _5129 & _5134;
    assign _5141 = _5135 & _5140;
    assign _5174 = _5141 & _5173;
    assign _5176 = _5174 ? _1333 : _5127;
    assign _5178 = _2920 ? _1395 : _5176;
    assign _5124 = _2443 ? _5122 : _1333;
    assign _5120 = _2286 & _2284;
    assign _5122 = _5120 ? _1275 : g_mode_0;
    assign _5125 = _2435 ? _5124 : _5122;
    assign _3808 = _2443 ? _3807 : _3571;
    assign _3809 = _2435 ? _3808 : _3571;
    assign _133 = _3809;
    always @(posedge _277) begin
        if (_275)
            _3571 <= _1067;
        else
            _3571 <= _133;
    end
    assign _3821 = ~ _3807;
    assign _3819 = ~ f_lane0_out;
    assign _3820 = _3807 ? f_lane0_out : _3819;
    always @* begin
        case (_2287)
        0:
            _3822 <= _3807;
        1:
            _3822 <= _3820;
        2:
            _3822 <= _3821;
        default:
            _3822 <= _3807;
        endcase
    end
    assign _3823 = _2443 ? _3822 : _2856;
    assign _3824 = _2435 ? _3823 : f_lane0_out;
    assign _3816 = ~ _2434;
    assign _3813 = _2287 == _1275;
    assign _3810 = ~ _2259;
    assign _3811 = _2255 & _3810;
    assign _3814 = _3811 & _3813;
    assign _3815 = _3814 & _2366;
    assign _3817 = _3815 & _3816;
    assign _3825 = _3817 ? _3571 : _3824;
    assign _3827 = _2898 ? _2856 : _3825;
    assign _3829 = _2424 ? _2856 : _3827;
    assign _3831 = _2884 ? _2856 : _3829;
    assign _3833 = _2466 ? _2856 : _3831;
    assign _134 = _3833;
    always @(posedge _277) begin
        if (_275)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _134;
    end
    assign _2896 = _2277 == f_lane0_out;
    assign _2897 = ~ _2896;
    assign _2342 = _2327 == _1174;
    assign _2339 = _2338 == _2327;
    assign _2332 = _2296 == _2327;
    assign _2340 = _2331 ? _2339 : _2332;
    assign _2343 = _2292 ? _2342 : _2340;
    assign _2366 = _2261 ? _2365 : _2343;
    assign _2892 = _2287 == _1275;
    assign _2893 = ~ _2892;
    assign _2889 = ~ _2261;
    assign _2887 = _2258[6:6];
    assign _3020 = _2286 | _2255;
    assign _5095 = ~ _2501;
    assign _5096 = _2499 & _5095;
    assign _5099 = _5096 ? _1274 : _1275;
    assign _5088 = ~ _2683;
    assign _5089 = _2675 & _5088;
    assign _5090 = _627 | _5089;
    assign _5091 = _5090 | _5080;
    assign _5093 = _5091 ? _1275 : _5087;
    assign _5074 = g_run_0 + _2206;
    assign _5071 = g_run_0 + _2206;
    assign _5067 = vdd == g_last_0;
    assign _5065 = g_run_0 == _1075;
    assign _5066 = ~ _5065;
    assign _5068 = _5066 & _5067;
    assign _5072 = _5068 ? _5071 : _2206;
    assign _5063 = _2611 == _1275;
    assign _5075 = _5063 ? _5074 : _5072;
    assign _5076 = _5075 == _2618;
    assign _5057 = g_run_0 + _2206;
    assign _5053 = gnd == g_last_0;
    assign _5051 = g_run_0 == _1075;
    assign _5052 = ~ _5051;
    assign _5054 = _5052 & _5053;
    assign _5058 = _5054 ? _5057 : _2206;
    assign _5049 = _2611 == _1275;
    assign _5060 = _5049 ? _1075 : _5058;
    assign _5061 = _5060 == _2618;
    assign _5077 = _2956 ? _5076 : _5061;
    assign _5078 = _2614 & _5077;
    assign _5079 = ~ _5078;
    assign _5045 = g_left_0 == _3368;
    assign _5043 = g_left_0 == _1639;
    assign _5046 = _3344 ? _5045 : _5043;
    assign _5038 = g_cnt_0 + _5470;
    assign _5039 = _5038 == _2641;
    assign _5036 = g_cnt_0 == _2641;
    assign _5040 = _2643 ? _5039 : _5036;
    assign _5034 = ~ _2965;
    assign _5035 = _2607 & _5034;
    assign _5041 = _5035 & _5040;
    assign _5047 = _5041 & _5046;
    assign _5080 = _5047 & _5079;
    assign _5082 = _5080 ? _1333 : _5033;
    assign _5084 = _2965 ? _1395 : _5082;
    assign _5030 = _2683 ? _5028 : _1333;
    assign _5026 = _2526 & _2524;
    assign _5028 = _5026 ? _1275 : g_mode;
    assign _5031 = _2675 ? _5030 : _5028;
    assign _3865 = _2683 ? _3864 : _3836;
    assign _3866 = _2675 ? _3865 : _3836;
    assign _135 = _3866;
    always @(posedge _277) begin
        if (_275)
            _3836 <= _1067;
        else
            _3836 <= _135;
    end
    assign _4893 = ~ _3864;
    assign _4891 = ~ f_lane1_out;
    assign _4892 = _3864 ? f_lane1_out : _4891;
    always @* begin
        case (_2527)
        0:
            _4894 <= _3864;
        1:
            _4894 <= _4892;
        2:
            _4894 <= _4893;
        default:
            _4894 <= _3864;
        endcase
    end
    assign _2618 = _2610[4:2];
    assign _4863 = g_run_0 + _2206;
    assign _4864 = _2956 ? _4863 : _1075;
    assign _4859 = g_run_0 + _2206;
    assign _4855 = _2956 == g_last_0;
    assign _4853 = g_run_0 == _1075;
    assign _4854 = ~ _4853;
    assign _4856 = _4854 & _4855;
    assign _4860 = _4856 ? _4859 : _2206;
    assign _4851 = _2611 == _1275;
    assign _4865 = _4851 ? _4864 : _4860;
    assign _4866 = _2965 ? _4849 : _4865;
    assign _4845 = g_run_0 + _2206;
    assign _4846 = _3864 ? _4845 : _1075;
    assign _4841 = g_run_0 + _2206;
    assign _3861 = _3853[7:7];
    assign _3860 = _3853[6:6];
    assign _3859 = _3853[5:5];
    assign _3858 = _3853[4:4];
    assign _3857 = _3853[3:3];
    assign _3856 = _3853[2:2];
    assign _3855 = _3853[1:1];
    assign _3851 = _3843[7:7];
    assign _3850 = _3843[6:6];
    assign _3849 = _3843[5:5];
    assign _3848 = _3843[4:4];
    assign _3847 = _3843[3:3];
    assign _3846 = _3843[2:2];
    assign _3845 = _3843[1:1];
    assign _3780 = _3592 == _1876;
    assign _3781 = _3589 & _3780;
    always @(posedge _277) begin
        if (_275)
            _3782 <= _1283;
        else
            if (_3781)
                _3782 <= _3582;
    end
    assign _3774 = _3592 == _1870;
    assign _3775 = _3589 & _3774;
    always @(posedge _277) begin
        if (_275)
            _3776 <= _1283;
        else
            if (_3775)
                _3776 <= _3582;
    end
    assign _3768 = _3592 == _1864;
    assign _3769 = _3589 & _3768;
    always @(posedge _277) begin
        if (_275)
            _3770 <= _1283;
        else
            if (_3769)
                _3770 <= _3582;
    end
    assign _3762 = _3592 == _1858;
    assign _3763 = _3589 & _3762;
    always @(posedge _277) begin
        if (_275)
            _3764 <= _1283;
        else
            if (_3763)
                _3764 <= _3582;
    end
    assign _3756 = _3592 == _1852;
    assign _3757 = _3589 & _3756;
    always @(posedge _277) begin
        if (_275)
            _3758 <= _1283;
        else
            if (_3757)
                _3758 <= _3582;
    end
    assign _3750 = _3592 == _1846;
    assign _3751 = _3589 & _3750;
    always @(posedge _277) begin
        if (_275)
            _3752 <= _1283;
        else
            if (_3751)
                _3752 <= _3582;
    end
    assign _3744 = _3592 == _1840;
    assign _3745 = _3589 & _3744;
    always @(posedge _277) begin
        if (_275)
            _3746 <= _1283;
        else
            if (_3745)
                _3746 <= _3582;
    end
    assign _3738 = _3592 == _1834;
    assign _3739 = _3589 & _3738;
    always @(posedge _277) begin
        if (_275)
            _3740 <= _1283;
        else
            if (_3739)
                _3740 <= _3582;
    end
    assign _3732 = _3592 == _1828;
    assign _3733 = _3589 & _3732;
    always @(posedge _277) begin
        if (_275)
            _3734 <= _1283;
        else
            if (_3733)
                _3734 <= _3582;
    end
    assign _3726 = _3592 == _1822;
    assign _3727 = _3589 & _3726;
    always @(posedge _277) begin
        if (_275)
            _3728 <= _1283;
        else
            if (_3727)
                _3728 <= _3582;
    end
    assign _3720 = _3592 == _1816;
    assign _3721 = _3589 & _3720;
    always @(posedge _277) begin
        if (_275)
            _3722 <= _1283;
        else
            if (_3721)
                _3722 <= _3582;
    end
    assign _3714 = _3592 == _1810;
    assign _3715 = _3589 & _3714;
    always @(posedge _277) begin
        if (_275)
            _3716 <= _1283;
        else
            if (_3715)
                _3716 <= _3582;
    end
    assign _3708 = _3592 == _1804;
    assign _3709 = _3589 & _3708;
    always @(posedge _277) begin
        if (_275)
            _3710 <= _1283;
        else
            if (_3709)
                _3710 <= _3582;
    end
    assign _3702 = _3592 == _1798;
    assign _3703 = _3589 & _3702;
    always @(posedge _277) begin
        if (_275)
            _3704 <= _1283;
        else
            if (_3703)
                _3704 <= _3582;
    end
    assign _3696 = _3592 == _1792;
    assign _3697 = _3589 & _3696;
    always @(posedge _277) begin
        if (_275)
            _3698 <= _1283;
        else
            if (_3697)
                _3698 <= _3582;
    end
    assign _3690 = _3592 == _1786;
    assign _3691 = _3589 & _3690;
    always @(posedge _277) begin
        if (_275)
            _3692 <= _1283;
        else
            if (_3691)
                _3692 <= _3582;
    end
    assign _3684 = _3592 == _1780;
    assign _3685 = _3589 & _3684;
    always @(posedge _277) begin
        if (_275)
            _3686 <= _1283;
        else
            if (_3685)
                _3686 <= _3582;
    end
    assign _3678 = _3592 == _1774;
    assign _3679 = _3589 & _3678;
    always @(posedge _277) begin
        if (_275)
            _3680 <= _1283;
        else
            if (_3679)
                _3680 <= _3582;
    end
    assign _3672 = _3592 == _1768;
    assign _3673 = _3589 & _3672;
    always @(posedge _277) begin
        if (_275)
            _3674 <= _1283;
        else
            if (_3673)
                _3674 <= _3582;
    end
    assign _3666 = _3592 == _1762;
    assign _3667 = _3589 & _3666;
    always @(posedge _277) begin
        if (_275)
            _3668 <= _1283;
        else
            if (_3667)
                _3668 <= _3582;
    end
    assign _3660 = _3592 == _1756;
    assign _3661 = _3589 & _3660;
    always @(posedge _277) begin
        if (_275)
            _3662 <= _1283;
        else
            if (_3661)
                _3662 <= _3582;
    end
    assign _3654 = _3592 == _1750;
    assign _3655 = _3589 & _3654;
    always @(posedge _277) begin
        if (_275)
            _3656 <= _1283;
        else
            if (_3655)
                _3656 <= _3582;
    end
    assign _3648 = _3592 == _1744;
    assign _3649 = _3589 & _3648;
    always @(posedge _277) begin
        if (_275)
            _3650 <= _1283;
        else
            if (_3649)
                _3650 <= _3582;
    end
    assign _3642 = _3592 == _1738;
    assign _3643 = _3589 & _3642;
    always @(posedge _277) begin
        if (_275)
            _3644 <= _1283;
        else
            if (_3643)
                _3644 <= _3582;
    end
    assign _3636 = _3592 == _1732;
    assign _3637 = _3589 & _3636;
    always @(posedge _277) begin
        if (_275)
            _3638 <= _1283;
        else
            if (_3637)
                _3638 <= _3582;
    end
    assign _3630 = _3592 == _1726;
    assign _3631 = _3589 & _3630;
    always @(posedge _277) begin
        if (_275)
            _3632 <= _1283;
        else
            if (_3631)
                _3632 <= _3582;
    end
    assign _3624 = _3592 == _1720;
    assign _3625 = _3589 & _3624;
    always @(posedge _277) begin
        if (_275)
            _3626 <= _1283;
        else
            if (_3625)
                _3626 <= _3582;
    end
    assign _3618 = _3592 == _1714;
    assign _3619 = _3589 & _3618;
    always @(posedge _277) begin
        if (_275)
            _3620 <= _1283;
        else
            if (_3619)
                _3620 <= _3582;
    end
    assign _3612 = _3592 == _1708;
    assign _3613 = _3589 & _3612;
    always @(posedge _277) begin
        if (_275)
            _3614 <= _1283;
        else
            if (_3613)
                _3614 <= _3582;
    end
    assign _3606 = _3592 == _1702;
    assign _3607 = _3589 & _3606;
    always @(posedge _277) begin
        if (_275)
            _3608 <= _1283;
        else
            if (_3607)
                _3608 <= _3582;
    end
    assign _3600 = _3592 == _1696;
    assign _3601 = _3589 & _3600;
    always @(posedge _277) begin
        if (_275)
            _3602 <= _1283;
        else
            if (_3601)
                _3602 <= _3582;
    end
    assign _3868 = _3592 + _1696;
    assign _3869 = _3589 ? _3868 : _3592;
    assign _136 = _3869;
    always @(posedge _277) begin
        if (_275)
            _3592 <= _1690;
        else
            _3592 <= _136;
    end
    assign _3594 = _3592 == _1690;
    assign _3595 = _3589 & _3594;
    assign _3933 = _2416 ? _3932 : g_byte;
    assign _3934 = _2422 ? _3932 : _3933;
    assign _3884 = _3883 ? _3881 : _3874;
    assign _3882 = _3871 ? _3881 : _3874;
    assign _3885 = _2702 ? _3884 : _3882;
    assign _137 = _3885;
    always @(posedge _277) begin
        if (_275)
            _3874 <= _1283;
        else
            _3874 <= _137;
    end
    assign _3880 = _2656 ? _3879 : g_byte_0;
    assign _3881 = _2662 ? _3879 : _3880;
    assign _3926 = _2493 ? _3874 : _3881;
    assign _3893 = _3892 ? _593 : _3890;
    assign _3891 = _3887 ? _593 : _3890;
    assign _3894 = _2756 ? _3893 : _3891;
    assign _138 = _3894;
    always @(posedge _277) begin
        if (_275)
            _3890 <= _1283;
        else
            _3890 <= _138;
    end
    assign _3911 = _593[6:0];
    assign _3912 = { _3911,
                     _3908 };
    assign _3909 = _593[7:1];
    assign _3907 = _307[7:7];
    assign _3906 = _307[6:6];
    assign _3905 = _307[5:5];
    assign _3904 = _307[4:4];
    assign _3903 = _307[3:3];
    assign _3902 = _307[2:2];
    assign _3901 = _307[1:1];
    assign _3900 = _307[0:0];
    assign _3898 = _712[102:100];
    assign _3897 = _706[102:100];
    assign _3896 = _700[102:100];
    assign _3895 = _300[102:100];
    always @* begin
        case (f_winner)
        0:
            _3899 <= _3895;
        1:
            _3899 <= _3896;
        2:
            _3899 <= _3897;
        default:
            _3899 <= _3898;
        endcase
    end
    always @* begin
        case (_3899)
        0:
            _3908 <= _3900;
        1:
            _3908 <= _3901;
        2:
            _3908 <= _3902;
        3:
            _3908 <= _3903;
        4:
            _3908 <= _3904;
        5:
            _3908 <= _3905;
        6:
            _3908 <= _3906;
        default:
            _3908 <= _3907;
        endcase
    end
    assign _3910 = { _3908,
                     _3909 };
    always @* begin
        case (_2743)
        0:
            _3913 <= _593;
        1:
            _3913 <= _3910;
        2:
            _3913 <= _3912;
        default:
            _3913 <= _593;
        endcase
    end
    assign _3914 = _1394 ? _3913 : _593;
    assign _139 = _3914;
    always @(posedge _277) begin
        if (_275)
            _593 <= _1283;
        else
            _593 <= _139;
    end
    assign _3892 = _2736 & f_eng_push;
    assign _3918 = _3892 ? _2736 : _1067;
    assign _3886 = ~ _2736;
    assign _3887 = _3886 & f_eng_push;
    assign _3916 = _3887 ? _2856 : _2736;
    assign _2740 = _712[97:96];
    assign _2739 = _706[97:96];
    assign _2738 = _700[97:96];
    assign _2737 = _300[97:96];
    always @* begin
        case (f_winner)
        0:
            _2741 <= _2737;
        1:
            _2741 <= _2738;
        2:
            _2741 <= _2739;
        default:
            _2741 <= _2740;
        endcase
    end
    assign _2743 = _1393 ? _1395 : _2741;
    assign _2745 = _2743 == _1333;
    assign _2746 = _1394 & _2745;
    always @(posedge _277) begin
        if (_275)
            f_eng_push <= _1067;
        else
            f_eng_push <= _2746;
    end
    assign _2755 = _2736 | f_eng_push;
    assign _2752 = _2493 | _2698;
    assign _2753 = ~ _2752;
    assign _2751 = ~ _2458;
    assign _2754 = _2751 & _2753;
    assign _2756 = _2754 & _2755;
    assign _3919 = _2756 ? _3918 : _3916;
    assign _140 = _3919;
    always @(posedge _277) begin
        if (_275)
            _2736 <= _1067;
        else
            _2736 <= _140;
    end
    assign _3925 = _2736 ? _3890 : _593;
    assign _3883 = _2493 & _2698;
    assign _3923 = _3883 ? _2493 : _1067;
    assign _2696 = ~ _2662;
    assign _2690 = g_bitpos_0 + _2206;
    assign _2685 = ~ _2620;
    assign g_tx_bit_0 = _2675 & _2683;
    assign _2686 = g_tx_bit_0 & _2685;
    assign _2687 = _2686 & g_data_left_0;
    assign _2688 = _2656 | _2687;
    assign _2691 = _2688 ? _2690 : g_bitpos_0;
    assign _2693 = _2691 == _1075;
    assign _2694 = ~ _2693;
    assign _2665 = _2664 & _2499;
    assign _2695 = _2665 & _2694;
    assign _2697 = _2695 & _2696;
    assign _2661 = g_bitpos_0 == _2242;
    assign _2662 = _2656 & _2661;
    assign _2698 = _2662 | _2697;
    assign _3870 = ~ _2493;
    assign _3871 = _3870 & _2698;
    assign _3921 = _3871 ? _2856 : _2493;
    assign _3924 = _2702 ? _3923 : _3921;
    assign _141 = _3924;
    always @(posedge _277) begin
        if (_275)
            _2493 <= _1067;
        else
            _2493 <= _141;
    end
    assign _2701 = _2493 | _2698;
    assign _2700 = ~ _2458;
    assign _2702 = _2700 & _2701;
    assign _3927 = _2702 ? _3926 : _3925;
    assign _3935 = _2458 ? _3934 : _3927;
    assign _142 = _3935;
    assign _143 = _142;
    assign _3564 = _1245 == _1360;
    assign _3565 = _1244 & _3564;
    assign _3936 = _3565 ? _1261 : _3581;
    assign _144 = _3936;
    always @(posedge _277) begin
        if (_275)
            _3581 <= _1283;
        else
            _3581 <= _144;
    end
    assign _3582 = _223 ? _143 : _3581;
    always @(posedge _277) begin
        if (_275)
            _3596 <= _1283;
        else
            if (_3595)
                _3596 <= _3582;
    end
    assign _4465 = _3578 + _1696;
    assign _4462 = ~ _596;
    assign _2849 = ~ _596;
    assign _2848 = _2675 & _2847;
    assign _2850 = _2848 & _2849;
    assign _2841 = ~ _596;
    assign _2838 = g_bitpos == _1075;
    assign _2378 = _2370[4:2];
    assign _4333 = g_run + _2206;
    assign _4334 = _2911 ? _4333 : _1075;
    assign _4329 = g_run + _2206;
    assign _4325 = _2911 == g_last;
    assign _4323 = g_run == _1075;
    assign _4324 = ~ _4323;
    assign _4326 = _4324 & _4325;
    assign _4330 = _4326 ? _4329 : _2206;
    assign _4321 = _2371 == _1275;
    assign _4335 = _4321 ? _4334 : _4330;
    assign _4336 = _2920 ? _4319 : _4335;
    assign _4315 = g_run + _2206;
    assign _4316 = _3807 ? _4315 : _1075;
    assign _4311 = g_run + _2206;
    assign _4307 = _3807 == g_last;
    assign _4305 = g_run == _1075;
    assign _4306 = ~ _4305;
    assign _4308 = _4306 & _4307;
    assign _4312 = _4308 ? _4311 : _2206;
    assign _4303 = _2371 == _1275;
    assign _4317 = _4303 ? _4316 : _4312;
    assign _3956 = _3955 ? _3953 : g_lim;
    assign _3957 = g_len_cap ? _3956 : g_lim;
    assign _145 = _3957;
    always @(posedge _277) begin
        if (_275)
            g_lim <= _1283;
        else
            g_lim <= _145;
    end
    assign _2400 = { _1283,
                     g_lim };
    assign _3965 = _218[0:0];
    assign _3966 = ~ _3965;
    assign _3961 = _1331[4:0];
    assign _3963 = _3961 == _1810;
    assign _3958 = _1331[5:5];
    assign _3960 = _3958 == _1067;
    assign _3964 = _3960 & _3963;
    assign _3967 = _3964 & _3966;
    assign _3968 = _3967 ? _1261 : _2394;
    assign _3969 = _3068 ? _3968 : _2394;
    assign _146 = _3969;
    always @(posedge _277) begin
        if (_275)
            _2394 <= _1283;
        else
            _2394 <= _146;
    end
    assign _3977 = _218[0:0];
    assign _3978 = ~ _3977;
    assign _3973 = _1331[4:0];
    assign _3975 = _3973 == _1816;
    assign _3970 = _1331[5:5];
    assign _3972 = _3970 == _1067;
    assign _3976 = _3972 & _3975;
    assign _3979 = _3976 & _3978;
    assign _3980 = _3979 ? _1261 : _2391;
    assign _3981 = _3068 ? _3980 : _2391;
    assign _147 = _3981;
    always @(posedge _277) begin
        if (_275)
            _2391 <= _1283;
        else
            _2391 <= _147;
    end
    assign _2395 = { _2391,
                     _2394 };
    assign _3400 = g_sr[14:0];
    assign _3401 = { _3400,
                     _2911 };
    assign _3982 = _2381 ? _3401 : g_sr;
    assign _3983 = _2920 ? g_sr : _3982;
    assign _3984 = _2367 ? _3983 : g_sr;
    assign _3986 = _2884 ? _1174 : _3984;
    assign _148 = _3986;
    always @(posedge _277) begin
        if (_275)
            g_sr <= _1174;
        else
            g_sr <= _148;
    end
    assign _3948 = g_sr[3:0];
    assign _3994 = _218[0:0];
    assign _3995 = ~ _3994;
    assign _3990 = _1331[4:0];
    assign _3992 = _3990 == _1828;
    assign _3987 = _1331[5:5];
    assign _3989 = _3987 == _1067;
    assign _3993 = _3989 & _3992;
    assign _3996 = _3993 & _3995;
    assign _3997 = _3996 ? _1261 : _3946;
    assign _3998 = _3068 ? _3997 : _3946;
    assign _149 = _3998;
    always @(posedge _277) begin
        if (_275)
            _3946 <= _1283;
        else
            _3946 <= _149;
    end
    assign _3947 = _3946[3:0];
    assign _3949 = _3947 < _3948;
    assign _3950 = _3949 ? _3947 : _3948;
    assign _3952 = { _1067,
                     _3950,
                     _1075 };
    assign _2412 = _2411[5:0];
    assign _3942 = { _1395,
                     _2412 };
    assign _3953 = _3942 + _3952;
    assign _3954 = { _1283,
                     _3953 };
    assign _3955 = _3954 < _2395;
    assign _4024 = _3955 ? _2856 : g_len_known;
    assign _4006 = g_cnt[5:0];
    assign _4011 = _4006 == _4010;
    assign _4002 = g_cnt[15:6];
    assign _4004 = _4002 == _1079;
    assign _4000 = ~ _3395;
    assign _3999 = _2411[7:7];
    assign _4001 = _3999 & _4000;
    assign _4005 = _4001 & _4004;
    assign _4012 = _4005 & _4011;
    assign _4014 = _4012 ? _2856 : g_len_cap;
    assign _4015 = _2403 ? _4014 : g_len_cap;
    assign _4016 = _2381 ? _4015 : g_len_cap;
    assign _4017 = _2920 ? g_len_cap : _4016;
    assign _4018 = _2367 ? _4017 : g_len_cap;
    assign _4020 = g_len_cap ? _1067 : _4018;
    assign _4022 = _2884 ? _1067 : _4020;
    assign _150 = _4022;
    always @(posedge _277) begin
        if (_275)
            g_len_cap <= _1067;
        else
            g_len_cap <= _150;
    end
    assign _4025 = g_len_cap ? _4024 : g_len_known;
    assign _4027 = _2884 ? _1067 : _4025;
    assign _151 = _4027;
    always @(posedge _277) begin
        if (_275)
            g_len_known <= _1067;
        else
            g_len_known <= _151;
    end
    assign _2401 = g_len_known ? _2400 : _2395;
    assign _4295 = g_cnt + _5470;
    assign _4296 = _2403 ? _4295 : _4293;
    assign _4297 = _2381 ? _4296 : _4293;
    assign _4278 = _2920 ? _4277 : _2911;
    assign _3804 = _3796[7:7];
    assign _3803 = _3796[6:6];
    assign _3802 = _3796[5:5];
    assign _3801 = _3796[4:4];
    assign _3800 = _3796[3:3];
    assign _3799 = _3796[2:2];
    assign _3798 = _3796[1:1];
    assign _3794 = _3786[7:7];
    assign _3793 = _3786[6:6];
    assign _3792 = _3786[5:5];
    assign _3791 = _3786[4:4];
    assign _3790 = _3786[3:3];
    assign _3789 = _3786[2:2];
    assign _3788 = _3786[1:1];
    assign _3785 = _596 ? _1281 : _3783;
    assign _3930 = g_byte[7:1];
    assign _3931 = { _2911,
                     _3930 };
    assign _3928 = g_byte[6:0];
    assign _3929 = { _3928,
                     _2911 };
    assign _3932 = _3572 ? _3931 : _3929;
    assign _4032 = _2416 ? _3932 : _4031;
    assign _4033 = _2403 ? _4032 : _4031;
    assign _4034 = _2381 ? _4033 : _4031;
    assign _4035 = _2920 ? _4031 : _4034;
    assign _4028 = g_data_left ? _3786 : g_byte;
    assign _4029 = _2380 ? g_byte : _4028;
    assign _4030 = _2443 ? _4029 : g_byte;
    assign _4031 = _2435 ? _4030 : g_byte;
    assign _4036 = _2367 ? _4035 : _4031;
    assign _152 = _4036;
    always @(posedge _277) begin
        if (_275)
            g_byte <= _1283;
        else
            g_byte <= _152;
    end
    assign _3786 = _2839 ? _3785 : g_byte;
    assign _3787 = _3786[0:0];
    assign _3795 = { _3787,
                     _3788,
                     _3789,
                     _3790,
                     _3791,
                     _3792,
                     _3793,
                     _3794 };
    assign _3572 = _2258[5:5];
    assign _3796 = _3572 ? _3786 : _3795;
    assign _3797 = _3796[0:0];
    assign _4044 = g_bitpos + _2206;
    assign _4045 = _2416 ? _4044 : _4042;
    assign _4046 = _2403 ? _4045 : _4042;
    assign _4047 = _2381 ? _4046 : _4042;
    assign _4048 = _2920 ? _4042 : _4047;
    assign _4038 = g_bitpos + _2206;
    assign _4039 = g_data_left ? _4038 : g_bitpos;
    assign _4040 = _2380 ? g_bitpos : _4039;
    assign _4041 = _2443 ? _4040 : g_bitpos;
    assign _4042 = _2435 ? _4041 : g_bitpos;
    assign _4049 = _2367 ? _4048 : _4042;
    assign _4051 = _2884 ? _1075 : _4049;
    assign _153 = _4051;
    always @(posedge _277) begin
        if (_275)
            g_bitpos <= _1075;
        else
            g_bitpos <= _153;
    end
    always @* begin
        case (g_bitpos)
        0:
            _3805 <= _3797;
        1:
            _3805 <= _3798;
        2:
            _3805 <= _3799;
        3:
            _3805 <= _3800;
        4:
            _3805 <= _3801;
        5:
            _3805 <= _3802;
        6:
            _3805 <= _3803;
        default:
            _3805 <= _3804;
        endcase
    end
    assign _3489 = _2258[7:7];
    assign _4062 = _218[0:0];
    assign _4063 = ~ _4062;
    assign _4058 = _1331[4:0];
    assign _4060 = _4058 == _1762;
    assign _4055 = _1331[5:5];
    assign _4057 = _4055 == _1067;
    assign _4061 = _4057 & _4060;
    assign _4064 = _4061 & _4063;
    assign _4065 = _4064 ? _1261 : _4054;
    assign _4066 = _3068 ? _4065 : _4054;
    assign _154 = _4066;
    always @(posedge _277) begin
        if (_275)
            _4054 <= _1283;
        else
            _4054 <= _154;
    end
    assign _4077 = _218[0:0];
    assign _4078 = ~ _4077;
    assign _4073 = _1331[4:0];
    assign _4075 = _4073 == _1768;
    assign _4070 = _1331[5:5];
    assign _4072 = _4070 == _1067;
    assign _4076 = _4072 & _4075;
    assign _4079 = _4076 & _4078;
    assign _4080 = _4079 ? _1261 : _4069;
    assign _4081 = _3068 ? _4080 : _4069;
    assign _155 = _4081;
    always @(posedge _277) begin
        if (_275)
            _4069 <= _1283;
        else
            _4069 <= _155;
    end
    assign _4092 = _218[0:0];
    assign _4093 = ~ _4092;
    assign _4088 = _1331[4:0];
    assign _4090 = _4088 == _1774;
    assign _4085 = _1331[5:5];
    assign _4087 = _4085 == _1067;
    assign _4091 = _4087 & _4090;
    assign _4094 = _4091 & _4093;
    assign _4095 = _4094 ? _1261 : _4084;
    assign _4096 = _3068 ? _4095 : _4084;
    assign _156 = _4096;
    always @(posedge _277) begin
        if (_275)
            _4084 <= _1283;
        else
            _4084 <= _156;
    end
    assign _4107 = _218[0:0];
    assign _4108 = ~ _4107;
    assign _4103 = _1331[4:0];
    assign _4105 = _4103 == _1780;
    assign _4100 = _1331[5:5];
    assign _4102 = _4100 == _1067;
    assign _4106 = _4102 & _4105;
    assign _4109 = _4106 & _4108;
    assign _4110 = _4109 ? _1261 : _4099;
    assign _4111 = _3068 ? _4110 : _4099;
    assign _157 = _4111;
    always @(posedge _277) begin
        if (_275)
            _4099 <= _1283;
        else
            _4099 <= _157;
    end
    assign _4272 = { _4099,
                     _4084,
                     _4069,
                     _4054 };
    assign _4265 = g_crc[30:0];
    assign _4267 = { _4265,
                     _1067 };
    assign _4258 = g_crc[31:31];
    assign _4259 = _2911 ^ _4258;
    assign _4261 = _4259 ? _4238 : _1250;
    assign _4255 = g_crc[30:0];
    assign _4257 = { _4255,
                     _1067 };
    assign _4262 = _4257 ^ _4261;
    assign _4119 = _218[0:0];
    assign _4120 = ~ _4119;
    assign _4115 = _1331[4:0];
    assign _4117 = _4115 == _1822;
    assign _4112 = _1331[5:5];
    assign _4114 = _4112 == _1067;
    assign _4118 = _4114 & _4117;
    assign _4121 = _4118 & _4120;
    assign _4122 = _4121 ? _1261 : _4009;
    assign _4123 = _3068 ? _4122 : _4009;
    assign _158 = _4123;
    always @(posedge _277) begin
        if (_275)
            _4009 <= _1283;
        else
            _4009 <= _158;
    end
    assign _4010 = _4009[5:0];
    assign _4251 = g_cnt[5:0];
    assign _4252 = _4251 < _4010;
    assign _4253 = ~ _4252;
    assign _4246 = g_cnt[15:6];
    assign _4248 = _4246 == _1079;
    assign _4249 = ~ _4248;
    assign _4131 = _218[0:0];
    assign _4132 = ~ _4131;
    assign _4127 = _1331[4:0];
    assign _4129 = _4127 == _1732;
    assign _4124 = _1331[5:5];
    assign _4126 = _4124 == _1067;
    assign _4130 = _4126 & _4129;
    assign _4133 = _4130 & _4132;
    assign _4134 = _4133 ? _1261 : _2411;
    assign _4135 = _3068 ? _4134 : _2411;
    assign _159 = _4135;
    always @(posedge _277) begin
        if (_275)
            _2411 <= _1283;
        else
            _2411 <= _159;
    end
    assign _3395 = _2411[6:6];
    assign _4245 = ~ _3395;
    assign _4250 = _4245 | _4249;
    assign _4254 = _4250 | _4253;
    assign _4263 = _4254 ? _4262 : _4244;
    assign _4264 = _2403 ? _4263 : _4244;
    assign _4146 = _218[0:0];
    assign _4147 = ~ _4146;
    assign _4142 = _1331[4:0];
    assign _4144 = _4142 == _1726;
    assign _4139 = _1331[5:5];
    assign _4141 = _4139 == _1067;
    assign _4145 = _4141 & _4144;
    assign _4148 = _4145 & _4147;
    assign _4149 = _4148 ? _1261 : _4138;
    assign _4150 = _3068 ? _4149 : _4138;
    assign _160 = _4150;
    always @(posedge _277) begin
        if (_275)
            _4138 <= _1283;
        else
            _4138 <= _160;
    end
    assign _4165 = _4138[5:0];
    assign _4160 = g_left - _3368;
    assign _4161 = _3484 ? _4160 : _4158;
    assign _4162 = _2381 ? _4161 : _4158;
    assign _4163 = _2920 ? _4158 : _4162;
    assign _4154 = g_left - _3368;
    assign _4155 = g_data_left ? g_left : _4154;
    assign _4156 = _2380 ? g_left : _4155;
    assign _4157 = _2443 ? _4156 : g_left;
    assign _4158 = _2435 ? _4157 : g_left;
    assign _4164 = _2367 ? _4163 : _4158;
    assign _4166 = _4152 ? _4165 : _4164;
    assign _4168 = _2884 ? _1639 : _4166;
    assign _161 = _4168;
    always @(posedge _277) begin
        if (_275)
            g_left <= _1639;
        else
            g_left <= _161;
    end
    assign _2441 = g_left == _1639;
    assign _2442 = ~ _2441;
    assign _3482 = ~ g_data_left;
    assign _3481 = _2367 & _2381;
    assign _3483 = _3481 & _3482;
    assign _3484 = _3483 & _2442;
    assign _4268 = _3484 ? _4267 : _4264;
    assign _2381 = ~ _2380;
    assign _4269 = _2381 ? _4268 : _4244;
    assign _4270 = _2920 ? _4244 : _4269;
    assign _4179 = _218[0:0];
    assign _4180 = ~ _4179;
    assign _4175 = _1331[4:0];
    assign _4177 = _4175 == _1738;
    assign _4172 = _1331[5:5];
    assign _4174 = _4172 == _1067;
    assign _4178 = _4174 & _4177;
    assign _4181 = _4178 & _4180;
    assign _4182 = _4181 ? _1261 : _4171;
    assign _4183 = _3068 ? _4182 : _4171;
    assign _162 = _4183;
    always @(posedge _277) begin
        if (_275)
            _4171 <= _1283;
        else
            _4171 <= _162;
    end
    assign _4194 = _218[0:0];
    assign _4195 = ~ _4194;
    assign _4190 = _1331[4:0];
    assign _4192 = _4190 == _1744;
    assign _4187 = _1331[5:5];
    assign _4189 = _4187 == _1067;
    assign _4193 = _4189 & _4192;
    assign _4196 = _4193 & _4195;
    assign _4197 = _4196 ? _1261 : _4186;
    assign _4198 = _3068 ? _4197 : _4186;
    assign _163 = _4198;
    always @(posedge _277) begin
        if (_275)
            _4186 <= _1283;
        else
            _4186 <= _163;
    end
    assign _4209 = _218[0:0];
    assign _4210 = ~ _4209;
    assign _4205 = _1331[4:0];
    assign _4207 = _4205 == _1750;
    assign _4202 = _1331[5:5];
    assign _4204 = _4202 == _1067;
    assign _4208 = _4204 & _4207;
    assign _4211 = _4208 & _4210;
    assign _4212 = _4211 ? _1261 : _4201;
    assign _4213 = _3068 ? _4212 : _4201;
    assign _164 = _4213;
    always @(posedge _277) begin
        if (_275)
            _4201 <= _1283;
        else
            _4201 <= _164;
    end
    assign _4224 = _218[0:0];
    assign _4225 = ~ _4224;
    assign _4220 = _1331[4:0];
    assign _4222 = _4220 == _1756;
    assign _4217 = _1331[5:5];
    assign _4219 = _4217 == _1067;
    assign _4223 = _4219 & _4222;
    assign _4226 = _4223 & _4225;
    assign _4227 = _4226 ? _1261 : _4216;
    assign _4228 = _3068 ? _4227 : _4216;
    assign _165 = _4228;
    always @(posedge _277) begin
        if (_275)
            _4216 <= _1283;
        else
            _4216 <= _165;
    end
    assign _4238 = { _4216,
                     _4201,
                     _4186,
                     _4171 };
    assign _4235 = g_crc[31:31];
    assign _4236 = _3807 ^ _4235;
    assign _4239 = _4236 ? _4238 : _1250;
    assign _4232 = g_crc[30:0];
    assign _4234 = { _4232,
                     _1067 };
    assign _4240 = _4234 ^ _4239;
    assign _4229 = g_crc[30:0];
    assign _4231 = { _4229,
                     _1067 };
    assign _4241 = g_data_left ? _4240 : _4231;
    assign _4242 = _2380 ? g_crc : _4241;
    assign _4243 = _2443 ? _4242 : g_crc;
    assign _4244 = _2435 ? _4243 : g_crc;
    assign _4271 = _2367 ? _4270 : _4244;
    assign _4273 = _2884 ? _4272 : _4271;
    assign _4275 = _2466 ? _1250 : _4273;
    assign _166 = _4275;
    always @(posedge _277) begin
        if (_275)
            g_crc <= _1250;
        else
            g_crc <= _166;
    end
    assign _3488 = g_crc[31:31];
    assign _3490 = _3488 ^ _3489;
    assign _3806 = g_data_left ? _3805 : _3490;
    assign _3807 = _2380 ? _2917 : _3806;
    assign _4276 = _2443 ? _3807 : g_last;
    assign _4277 = _2435 ? _4276 : g_last;
    assign _4279 = _2367 ? _4278 : _4277;
    assign _4281 = _2884 ? _2856 : _4279;
    assign _167 = _4281;
    always @(posedge _277) begin
        if (_275)
            g_last <= vdd;
        else
            g_last <= _167;
    end
    assign _2916 = ~ g_last;
    assign _2913 = _2371 == _1274;
    assign _2917 = _2913 ? _2916 : gnd;
    assign _4283 = _2287 == _1274;
    assign _4284 = _4283 ? _2277 : g_prev;
    assign _4285 = _2367 ? _4284 : g_prev;
    assign _4287 = _2884 ? _2856 : _4285;
    assign _168 = _4287;
    always @(posedge _277) begin
        if (_275)
            g_prev <= vdd;
        else
            g_prev <= _168;
    end
    assign _2910 = _2277 == g_prev;
    assign _2907 = _2287 == _1274;
    assign _2911 = _2907 ? _2910 : _2277;
    assign _2918 = _2911 == _2917;
    assign _2919 = ~ _2918;
    assign _2920 = _2380 & _2919;
    assign _4298 = _2920 ? _4293 : _4297;
    assign _4289 = g_cnt + _5470;
    assign _4290 = g_data_left ? _4289 : g_cnt;
    assign _4291 = _2380 ? g_cnt : _4290;
    assign _4292 = _2443 ? _4291 : g_cnt;
    assign _4293 = _2435 ? _4292 : g_cnt;
    assign _4299 = _2367 ? _4298 : _4293;
    assign _4301 = _2884 ? _1174 : _4299;
    assign _169 = _4301;
    always @(posedge _277) begin
        if (_275)
            g_cnt <= _1174;
        else
            g_cnt <= _169;
    end
    assign g_data_left = g_cnt < _2401;
    assign _2436 = _2380 | g_data_left;
    assign _2443 = _2436 | _2442;
    assign _4318 = _2443 ? _4317 : g_run;
    assign _4319 = _2435 ? _4318 : g_run;
    assign _4337 = _2367 ? _4336 : _4319;
    assign _4339 = _2884 ? _1075 : _4337;
    assign _170 = _4339;
    always @(posedge _277) begin
        if (_275)
            g_run <= _1075;
        else
            g_run <= _170;
    end
    assign _2379 = g_run == _2378;
    assign _4347 = _218[0:0];
    assign _4348 = ~ _4347;
    assign _4343 = _1331[4:0];
    assign _4345 = _4343 == _1720;
    assign _4340 = _1331[5:5];
    assign _4342 = _4340 == _1067;
    assign _4346 = _4342 & _4345;
    assign _4349 = _4346 & _4348;
    assign _4350 = _4349 ? _1261 : _2370;
    assign _4351 = _3068 ? _4350 : _2370;
    assign _171 = _4351;
    always @(posedge _277) begin
        if (_275)
            _2370 <= _1283;
        else
            _2370 <= _171;
    end
    assign _2371 = _2370[1:0];
    assign _2373 = _2371 == _1395;
    assign _2374 = ~ _2373;
    assign _2380 = _2374 & _2379;
    assign _2835 = ~ _2380;
    assign _2836 = _2835 & g_data_left;
    assign _2839 = _2836 & _2838;
    assign _2363 = ~ _2357;
    assign _2364 = _2360 & _2363;
    always @(posedge _277) begin
        if (_275)
            _2360 <= _1067;
        else
            _2360 <= _2357;
    end
    assign _2361 = ~ _2360;
    assign _2353 = _304[7:7];
    assign _2352 = _304[6:6];
    assign _2351 = _304[5:5];
    assign _2350 = _304[4:4];
    assign _2349 = _304[3:3];
    assign _2348 = _304[2:2];
    assign _2347 = _304[1:1];
    assign _2346 = _304[0:0];
    assign _2345 = _2264[2:0];
    always @* begin
        case (_2345)
        0:
            _2354 <= _2346;
        1:
            _2354 <= _2347;
        2:
            _2354 <= _2348;
        3:
            _2354 <= _2349;
        4:
            _2354 <= _2350;
        5:
            _2354 <= _2351;
        6:
            _2354 <= _2352;
        default:
            _2354 <= _2353;
        endcase
    end
    always @(posedge _277) begin
        if (_275)
            _2357 <= _1067;
        else
            _2357 <= _2354;
    end
    assign _2362 = _2357 & _2361;
    assign _2344 = _2258[2:2];
    assign _2365 = _2344 ? _2364 : _2362;
    assign _2431 = _2338 == _1174;
    assign _2429 = _2296 == _1174;
    assign _2330 = ~ _2286;
    assign _2321 = _2304[15:2];
    assign _2322 = { _1395,
                     _2321 };
    assign _2318 = _2304[15:1];
    assign _2319 = { _1067,
                     _2318 };
    assign _2323 = _2319 + _2322;
    assign _2315 = _2304[15:1];
    assign _2316 = { _1067,
                     _2315 };
    assign _2313 = _2259 & _2289;
    assign _2324 = _2313 ? _2323 : _2316;
    always @(posedge _277) begin
        if (_275)
            _2327 <= _1174;
        else
            _2327 <= _2324;
    end
    assign _2328 = _2296 < _2327;
    assign _2305 = _2304[15:2];
    assign _2306 = { _1395,
                     _2305 };
    always @(posedge _277) begin
        if (_275)
            _2309 <= _1174;
        else
            _2309 <= _2306;
    end
    assign _4436 = ~ _2286;
    assign _4437 = _2329 & _4436;
    assign _4438 = _4437 ? _2338 : _2296;
    assign _4440 = _2292 ? _1174 : _4438;
    assign _4442 = _4440 + _5470;
    assign _4420 = _4414 == _1134;
    assign _2334 = _2304[15:1];
    assign _2335 = { _1067,
                     _2334 };
    always @(posedge _277) begin
        if (_275)
            _2338 <= _1174;
        else
            _2338 <= _2335;
    end
    assign _4416 = { gnd,
                     _2338 };
    assign _4417 = _4416 == _4414;
    assign _4410 = { gnd,
                     _2304 };
    always @(posedge _277) begin
        if (_275)
            _4413 <= _1134;
        else
            _4413 <= _4410;
    end
    assign _4405 = 17'b00000000000000001;
    assign _4359 = _218[0:0];
    assign _4360 = ~ _4359;
    assign _4355 = _1331[4:0];
    assign _4357 = _4355 == _1690;
    assign _4352 = _1331[5:5];
    assign _4354 = _4352 == _1067;
    assign _4358 = _4354 & _4357;
    assign _4361 = _4358 & _4360;
    assign _4362 = _4361 ? _1261 : _2303;
    assign _4363 = _3068 ? _4362 : _2303;
    assign _172 = _4363;
    always @(posedge _277) begin
        if (_275)
            _2303 <= _1283;
        else
            _2303 <= _172;
    end
    assign _4371 = _218[0:0];
    assign _4372 = ~ _4371;
    assign _4367 = _1331[4:0];
    assign _4369 = _4367 == _1696;
    assign _4364 = _1331[5:5];
    assign _4366 = _4364 == _1067;
    assign _4370 = _4366 & _4369;
    assign _4373 = _4370 & _4372;
    assign _4374 = _4373 ? _1261 : _2300;
    assign _4375 = _3068 ? _4374 : _2300;
    assign _173 = _4375;
    always @(posedge _277) begin
        if (_275)
            _2300 <= _1283;
        else
            _2300 <= _173;
    end
    assign _2304 = { _2300,
                     _2303 };
    assign _4404 = { gnd,
                     _2304 };
    assign _4406 = _4404 - _4405;
    always @(posedge _277) begin
        if (_275)
            _4409 <= _1134;
        else
            _4409 <= _4406;
    end
    assign _4386 = _218[0:0];
    assign _4387 = ~ _4386;
    assign _4382 = _1331[4:0];
    assign _4384 = _4382 == _1702;
    assign _4379 = _1331[5:5];
    assign _4381 = _4379 == _1067;
    assign _4385 = _4381 & _4384;
    assign _4388 = _4385 & _4387;
    assign _4389 = _4388 ? _1261 : _4378;
    assign _4390 = _3068 ? _4389 : _4378;
    assign _174 = _4390;
    always @(posedge _277) begin
        if (_275)
            _4378 <= _1283;
        else
            _4378 <= _174;
    end
    assign _4424 = { gnd,
                     _4378 };
    assign _4426 = _4425[7:0];
    assign _4427 = _4422 ? _4426 : _4398;
    assign _4428 = _4395 ? _4427 : _4398;
    assign _4430 = _2884 ? _1283 : _4428;
    assign _175 = _4430;
    always @(posedge _277) begin
        if (_275)
            _4398 <= _1283;
        else
            _4398 <= _175;
    end
    assign _4423 = { gnd,
                     _4398 };
    assign _4425 = _4423 + _4424;
    assign _4431 = _4425[8:8];
    assign _4432 = _4422 ? _4431 : _4403;
    assign _4433 = _4395 ? _4432 : _4403;
    assign _4435 = _2884 ? _1067 : _4433;
    assign _176 = _4435;
    always @(posedge _277) begin
        if (_275)
            _4403 <= _1067;
        else
            _4403 <= _176;
    end
    assign _4414 = _4403 ? _4413 : _4409;
    assign _4400 = { gnd,
                     _2296 };
    assign _4415 = _4400 == _4414;
    assign _4418 = _2331 ? _4417 : _4415;
    assign _4421 = _2292 ? _4420 : _4418;
    assign _4399 = ~ _2261;
    assign _4422 = _4399 & _4421;
    assign _4444 = _4422 ? _1174 : _4442;
    assign _4394 = ~ _2261;
    assign _4392 = _2286 & _2284;
    assign _613 = g_mode_0 == _1333;
    assign _4391 = _2255 | _613;
    assign _4393 = _4391 | _4392;
    assign _4395 = _4393 & _4394;
    assign _4445 = _4395 ? _4444 : _2296;
    assign _4447 = _2884 ? _1174 : _4445;
    assign _177 = _4447;
    always @(posedge _277) begin
        if (_275)
            _2296 <= _1174;
        else
            _2296 <= _177;
    end
    assign _2310 = _2296 < _2309;
    assign _2311 = ~ _2310;
    assign _2293 = _2284 & _2289;
    assign _2312 = _2293 & _2311;
    assign _2329 = _2312 & _2328;
    assign _2331 = _2329 & _2330;
    assign _2432 = _2331 ? _2431 : _2429;
    assign _2287 = _2258[4:3];
    assign _2289 = _2287 == _1275;
    assign _2290 = ~ _2289;
    assign _2286 = g_mode_0 == _1274;
    assign _2291 = _2286 | _2290;
    assign _2283 = ~ _2261;
    always @(posedge _277) begin
        if (_275)
            _2280 <= _1067;
        else
            _2280 <= _2277;
    end
    assign _2273 = _304[7:7];
    assign _2272 = _304[6:6];
    assign _2271 = _304[5:5];
    assign _2270 = _304[4:4];
    assign _2269 = _304[3:3];
    assign _2268 = _304[2:2];
    assign _2267 = _304[1:1];
    assign _2266 = _304[0:0];
    assign _4455 = _218[0:0];
    assign _4456 = ~ _4455;
    assign _4451 = _1331[4:0];
    assign _4453 = _4451 == _1714;
    assign _4448 = _1331[5:5];
    assign _4450 = _4448 == _1067;
    assign _4454 = _4450 & _4453;
    assign _4457 = _4454 & _4456;
    assign _4458 = _4457 ? _1261 : _2264;
    assign _4459 = _3068 ? _4458 : _2264;
    assign _178 = _4459;
    always @(posedge _277) begin
        if (_275)
            _2264 <= _1283;
        else
            _2264 <= _178;
    end
    assign _2265 = _2264[5:3];
    always @* begin
        case (_2265)
        0:
            _2274 <= _2266;
        1:
            _2274 <= _2267;
        2:
            _2274 <= _2268;
        3:
            _2274 <= _2269;
        4:
            _2274 <= _2270;
        5:
            _2274 <= _2271;
        6:
            _2274 <= _2272;
        default:
            _2274 <= _2273;
        endcase
    end
    always @(posedge _277) begin
        if (_275)
            _2277 <= _1067;
        else
            _2277 <= _2274;
    end
    assign _2281 = _2277 ^ _2280;
    assign _2282 = _2259 & _2281;
    assign _2284 = _2282 & _2283;
    assign _2292 = _2284 & _2291;
    assign _2433 = _2292 ? vdd : _2432;
    assign _2261 = _2258[1:1];
    assign _2434 = _2261 ? _2365 : _2433;
    assign _2426 = ~ _2259;
    assign _2427 = _2255 & _2426;
    assign _2435 = _2427 & _2434;
    assign _2840 = _2435 & _2839;
    assign _2842 = _2840 & _2841;
    assign _2851 = _2842 | _2850;
    assign _2832 = _2828 == _1275;
    assign _2830 = _2828 == _1274;
    assign _2833 = _2830 | _2832;
    assign _4460 = _1394 & _2833;
    assign _4461 = _4460 | _2851;
    assign _179 = _4461;
    assign _4463 = _179 & _4462;
    assign _4466 = _4463 ? _4465 : _3578;
    assign _180 = _4466;
    always @(posedge _277) begin
        if (_275)
            _3578 <= _1690;
        else
            _3578 <= _180;
    end
    always @* begin
        case (_3578)
        0:
            _3783 <= _3596;
        1:
            _3783 <= _3602;
        2:
            _3783 <= _3608;
        3:
            _3783 <= _3614;
        4:
            _3783 <= _3620;
        5:
            _3783 <= _3626;
        6:
            _3783 <= _3632;
        7:
            _3783 <= _3638;
        8:
            _3783 <= _3644;
        9:
            _3783 <= _3650;
        10:
            _3783 <= _3656;
        11:
            _3783 <= _3662;
        12:
            _3783 <= _3668;
        13:
            _3783 <= _3674;
        14:
            _3783 <= _3680;
        15:
            _3783 <= _3686;
        16:
            _3783 <= _3692;
        17:
            _3783 <= _3698;
        18:
            _3783 <= _3704;
        19:
            _3783 <= _3710;
        20:
            _3783 <= _3716;
        21:
            _3783 <= _3722;
        22:
            _3783 <= _3728;
        23:
            _3783 <= _3734;
        24:
            _3783 <= _3740;
        25:
            _3783 <= _3746;
        26:
            _3783 <= _3752;
        27:
            _3783 <= _3758;
        28:
            _3783 <= _3764;
        29:
            _3783 <= _3770;
        30:
            _3783 <= _3776;
        default:
            _3783 <= _3782;
        endcase
    end
    assign _3842 = _596 ? _1281 : _3783;
    assign _3877 = g_byte_0[7:1];
    assign _3878 = { _2956,
                     _3877 };
    assign _3875 = g_byte_0[6:0];
    assign _3876 = { _3875,
                     _2956 };
    assign _3879 = _3837 ? _3878 : _3876;
    assign _4471 = _2656 ? _3879 : _4470;
    assign _4472 = _2643 ? _4471 : _4470;
    assign _4473 = _2621 ? _4472 : _4470;
    assign _4474 = _2965 ? _4470 : _4473;
    assign _4467 = g_data_left_0 ? _3843 : g_byte_0;
    assign _4468 = _2620 ? g_byte_0 : _4467;
    assign _4469 = _2683 ? _4468 : g_byte_0;
    assign _4470 = _2675 ? _4469 : g_byte_0;
    assign _4475 = _2607 ? _4474 : _4470;
    assign _181 = _4475;
    always @(posedge _277) begin
        if (_275)
            g_byte_0 <= _1283;
        else
            g_byte_0 <= _181;
    end
    assign _2846 = g_bitpos_0 == _1075;
    assign _2843 = ~ _2620;
    assign _2844 = _2843 & g_data_left_0;
    assign _2847 = _2844 & _2846;
    assign _3843 = _2847 ? _3842 : g_byte_0;
    assign _3844 = _3843[0:0];
    assign _3852 = { _3844,
                     _3845,
                     _3846,
                     _3847,
                     _3848,
                     _3849,
                     _3850,
                     _3851 };
    assign _3837 = _2498[5:5];
    assign _3853 = _3837 ? _3843 : _3852;
    assign _3854 = _3853[0:0];
    assign _4483 = g_bitpos_0 + _2206;
    assign _2648 = g_cnt_0[5:0];
    assign _2653 = _2648 < _2652;
    assign _2654 = ~ _2653;
    assign _2644 = g_cnt_0[15:6];
    assign _2646 = _2644 == _1079;
    assign _2647 = ~ _2646;
    assign _2655 = _2647 | _2654;
    assign _2656 = _2643 & _2655;
    assign _4484 = _2656 ? _4483 : _4481;
    assign _4485 = _2643 ? _4484 : _4481;
    assign _4486 = _2621 ? _4485 : _4481;
    assign _4487 = _2965 ? _4481 : _4486;
    assign _4477 = g_bitpos_0 + _2206;
    assign _4478 = g_data_left_0 ? _4477 : g_bitpos_0;
    assign _4479 = _2620 ? g_bitpos_0 : _4478;
    assign _4480 = _2683 ? _4479 : g_bitpos_0;
    assign _4481 = _2675 ? _4480 : g_bitpos_0;
    assign _4488 = _2607 ? _4487 : _4481;
    assign _4490 = _2929 ? _1075 : _4488;
    assign _182 = _4490;
    always @(posedge _277) begin
        if (_275)
            g_bitpos_0 <= _1075;
        else
            g_bitpos_0 <= _182;
    end
    always @* begin
        case (g_bitpos_0)
        0:
            _3862 <= _3854;
        1:
            _3862 <= _3855;
        2:
            _3862 <= _3856;
        3:
            _3862 <= _3857;
        4:
            _3862 <= _3858;
        5:
            _3862 <= _3859;
        6:
            _3862 <= _3860;
        default:
            _3862 <= _3861;
        endcase
    end
    assign _3349 = _2498[7:7];
    assign _4501 = _218[1:1];
    assign _4502 = ~ _4501;
    assign _4497 = _1331[4:0];
    assign _4499 = _4497 == _1762;
    assign _4494 = _1331[5:5];
    assign _4496 = _4494 == _2856;
    assign _4500 = _4496 & _4499;
    assign _4503 = _4500 & _4502;
    assign _4504 = _4503 ? _1261 : _4493;
    assign _4505 = _3068 ? _4504 : _4493;
    assign _183 = _4505;
    always @(posedge _277) begin
        if (_275)
            _4493 <= _1283;
        else
            _4493 <= _183;
    end
    assign _4516 = _218[1:1];
    assign _4517 = ~ _4516;
    assign _4512 = _1331[4:0];
    assign _4514 = _4512 == _1768;
    assign _4509 = _1331[5:5];
    assign _4511 = _4509 == _2856;
    assign _4515 = _4511 & _4514;
    assign _4518 = _4515 & _4517;
    assign _4519 = _4518 ? _1261 : _4508;
    assign _4520 = _3068 ? _4519 : _4508;
    assign _184 = _4520;
    always @(posedge _277) begin
        if (_275)
            _4508 <= _1283;
        else
            _4508 <= _184;
    end
    assign _4531 = _218[1:1];
    assign _4532 = ~ _4531;
    assign _4527 = _1331[4:0];
    assign _4529 = _4527 == _1774;
    assign _4524 = _1331[5:5];
    assign _4526 = _4524 == _2856;
    assign _4530 = _4526 & _4529;
    assign _4533 = _4530 & _4532;
    assign _4534 = _4533 ? _1261 : _4523;
    assign _4535 = _3068 ? _4534 : _4523;
    assign _185 = _4535;
    always @(posedge _277) begin
        if (_275)
            _4523 <= _1283;
        else
            _4523 <= _185;
    end
    assign _4546 = _218[1:1];
    assign _4547 = ~ _4546;
    assign _4542 = _1331[4:0];
    assign _4544 = _4542 == _1780;
    assign _4539 = _1331[5:5];
    assign _4541 = _4539 == _2856;
    assign _4545 = _4541 & _4544;
    assign _4548 = _4545 & _4547;
    assign _4549 = _4548 ? _1261 : _4538;
    assign _4550 = _3068 ? _4549 : _4538;
    assign _186 = _4550;
    always @(posedge _277) begin
        if (_275)
            _4538 <= _1283;
        else
            _4538 <= _186;
    end
    assign _4691 = { _4538,
                     _4523,
                     _4508,
                     _4493 };
    assign _4684 = g_crc_0[30:0];
    assign _4686 = { _4684,
                     _1067 };
    assign _4677 = g_crc_0[31:31];
    assign _4678 = _2956 ^ _4677;
    assign _4680 = _4678 ? _4653 : _1250;
    assign _4674 = g_crc_0[30:0];
    assign _4676 = { _4674,
                     _1067 };
    assign _4681 = _4676 ^ _4680;
    assign _4666 = g_cnt_0[5:0];
    assign _4671 = _4666 < _4670;
    assign _4672 = ~ _4671;
    assign _4661 = g_cnt_0[15:6];
    assign _4663 = _4661 == _1079;
    assign _4664 = ~ _4663;
    assign _4660 = ~ _3255;
    assign _4665 = _4660 | _4664;
    assign _4673 = _4665 | _4672;
    assign _4682 = _4673 ? _4681 : _4659;
    assign _4683 = _2643 ? _4682 : _4659;
    assign _4561 = _218[1:1];
    assign _4562 = ~ _4561;
    assign _4557 = _1331[4:0];
    assign _4559 = _4557 == _1726;
    assign _4554 = _1331[5:5];
    assign _4556 = _4554 == _2856;
    assign _4560 = _4556 & _4559;
    assign _4563 = _4560 & _4562;
    assign _4564 = _4563 ? _1261 : _4553;
    assign _4565 = _3068 ? _4564 : _4553;
    assign _187 = _4565;
    always @(posedge _277) begin
        if (_275)
            _4553 <= _1283;
        else
            _4553 <= _187;
    end
    assign _4580 = _4553[5:0];
    assign _4575 = g_left_0 - _3368;
    assign _4576 = _3344 ? _4575 : _4573;
    assign _4577 = _2621 ? _4576 : _4573;
    assign _4578 = _2965 ? _4573 : _4577;
    assign _4569 = g_left_0 - _3368;
    assign _4570 = g_data_left_0 ? g_left_0 : _4569;
    assign _4571 = _2620 ? g_left_0 : _4570;
    assign _4572 = _2683 ? _4571 : g_left_0;
    assign _4573 = _2675 ? _4572 : g_left_0;
    assign _4579 = _2607 ? _4578 : _4573;
    assign _4581 = _4567 ? _4580 : _4579;
    assign _4583 = _2929 ? _1639 : _4581;
    assign _188 = _4583;
    always @(posedge _277) begin
        if (_275)
            g_left_0 <= _1639;
        else
            g_left_0 <= _188;
    end
    assign _2681 = g_left_0 == _1639;
    assign _2682 = ~ _2681;
    assign _3342 = ~ g_data_left_0;
    assign _3341 = _2607 & _2621;
    assign _3343 = _3341 & _3342;
    assign _3344 = _3343 & _2682;
    assign _4687 = _3344 ? _4686 : _4683;
    assign _4688 = _2621 ? _4687 : _4659;
    assign _4689 = _2965 ? _4659 : _4688;
    assign _4594 = _218[1:1];
    assign _4595 = ~ _4594;
    assign _4590 = _1331[4:0];
    assign _4592 = _4590 == _1738;
    assign _4587 = _1331[5:5];
    assign _4589 = _4587 == _2856;
    assign _4593 = _4589 & _4592;
    assign _4596 = _4593 & _4595;
    assign _4597 = _4596 ? _1261 : _4586;
    assign _4598 = _3068 ? _4597 : _4586;
    assign _189 = _4598;
    always @(posedge _277) begin
        if (_275)
            _4586 <= _1283;
        else
            _4586 <= _189;
    end
    assign _4609 = _218[1:1];
    assign _4610 = ~ _4609;
    assign _4605 = _1331[4:0];
    assign _4607 = _4605 == _1744;
    assign _4602 = _1331[5:5];
    assign _4604 = _4602 == _2856;
    assign _4608 = _4604 & _4607;
    assign _4611 = _4608 & _4610;
    assign _4612 = _4611 ? _1261 : _4601;
    assign _4613 = _3068 ? _4612 : _4601;
    assign _190 = _4613;
    always @(posedge _277) begin
        if (_275)
            _4601 <= _1283;
        else
            _4601 <= _190;
    end
    assign _4624 = _218[1:1];
    assign _4625 = ~ _4624;
    assign _4620 = _1331[4:0];
    assign _4622 = _4620 == _1750;
    assign _4617 = _1331[5:5];
    assign _4619 = _4617 == _2856;
    assign _4623 = _4619 & _4622;
    assign _4626 = _4623 & _4625;
    assign _4627 = _4626 ? _1261 : _4616;
    assign _4628 = _3068 ? _4627 : _4616;
    assign _191 = _4628;
    always @(posedge _277) begin
        if (_275)
            _4616 <= _1283;
        else
            _4616 <= _191;
    end
    assign _4639 = _218[1:1];
    assign _4640 = ~ _4639;
    assign _4635 = _1331[4:0];
    assign _4637 = _4635 == _1756;
    assign _4632 = _1331[5:5];
    assign _4634 = _4632 == _2856;
    assign _4638 = _4634 & _4637;
    assign _4641 = _4638 & _4640;
    assign _4642 = _4641 ? _1261 : _4631;
    assign _4643 = _3068 ? _4642 : _4631;
    assign _192 = _4643;
    always @(posedge _277) begin
        if (_275)
            _4631 <= _1283;
        else
            _4631 <= _192;
    end
    assign _4653 = { _4631,
                     _4616,
                     _4601,
                     _4586 };
    assign _4650 = g_crc_0[31:31];
    assign _4651 = _3864 ^ _4650;
    assign _4654 = _4651 ? _4653 : _1250;
    assign _4647 = g_crc_0[30:0];
    assign _4649 = { _4647,
                     _1067 };
    assign _4655 = _4649 ^ _4654;
    assign _4644 = g_crc_0[30:0];
    assign _4646 = { _4644,
                     _1067 };
    assign _4656 = g_data_left_0 ? _4655 : _4646;
    assign _4657 = _2620 ? g_crc_0 : _4656;
    assign _4658 = _2683 ? _4657 : g_crc_0;
    assign _4659 = _2675 ? _4658 : g_crc_0;
    assign _4690 = _2607 ? _4689 : _4659;
    assign _4692 = _2929 ? _4691 : _4690;
    assign _4694 = _2709 ? _1250 : _4692;
    assign _193 = _4694;
    always @(posedge _277) begin
        if (_275)
            g_crc_0 <= _1250;
        else
            g_crc_0 <= _193;
    end
    assign _3348 = g_crc_0[31:31];
    assign _3350 = _3348 ^ _3349;
    assign _4714 = _4713 ? _4711 : g_lim_0;
    assign _4715 = g_len_cap_0 ? _4714 : g_lim_0;
    assign _194 = _4715;
    always @(posedge _277) begin
        if (_275)
            g_lim_0 <= _1283;
        else
            g_lim_0 <= _194;
    end
    assign _2640 = { _1283,
                     g_lim_0 };
    assign _4723 = _218[1:1];
    assign _4724 = ~ _4723;
    assign _4719 = _1331[4:0];
    assign _4721 = _4719 == _1810;
    assign _4716 = _1331[5:5];
    assign _4718 = _4716 == _2856;
    assign _4722 = _4718 & _4721;
    assign _4725 = _4722 & _4724;
    assign _4726 = _4725 ? _1261 : _2634;
    assign _4727 = _3068 ? _4726 : _2634;
    assign _195 = _4727;
    always @(posedge _277) begin
        if (_275)
            _2634 <= _1283;
        else
            _2634 <= _195;
    end
    assign _4735 = _218[1:1];
    assign _4736 = ~ _4735;
    assign _4731 = _1331[4:0];
    assign _4733 = _4731 == _1816;
    assign _4728 = _1331[5:5];
    assign _4730 = _4728 == _2856;
    assign _4734 = _4730 & _4733;
    assign _4737 = _4734 & _4736;
    assign _4738 = _4737 ? _1261 : _2631;
    assign _4739 = _3068 ? _4738 : _2631;
    assign _196 = _4739;
    always @(posedge _277) begin
        if (_275)
            _2631 <= _1283;
        else
            _2631 <= _196;
    end
    assign _2635 = { _2631,
                     _2634 };
    assign _3260 = g_sr_0[14:0];
    assign _3261 = { _3260,
                     _2956 };
    assign _4740 = _2621 ? _3261 : g_sr_0;
    assign _4741 = _2965 ? g_sr_0 : _4740;
    assign _4742 = _2607 ? _4741 : g_sr_0;
    assign _4744 = _2929 ? _1174 : _4742;
    assign _197 = _4744;
    always @(posedge _277) begin
        if (_275)
            g_sr_0 <= _1174;
        else
            g_sr_0 <= _197;
    end
    assign _4706 = g_sr_0[3:0];
    assign _4752 = _218[1:1];
    assign _4753 = ~ _4752;
    assign _4748 = _1331[4:0];
    assign _4750 = _4748 == _1828;
    assign _4745 = _1331[5:5];
    assign _4747 = _4745 == _2856;
    assign _4751 = _4747 & _4750;
    assign _4754 = _4751 & _4753;
    assign _4755 = _4754 ? _1261 : _4704;
    assign _4756 = _3068 ? _4755 : _4704;
    assign _198 = _4756;
    always @(posedge _277) begin
        if (_275)
            _4704 <= _1283;
        else
            _4704 <= _198;
    end
    assign _4705 = _4704[3:0];
    assign _4707 = _4705 < _4706;
    assign _4708 = _4707 ? _4705 : _4706;
    assign _4710 = { _1067,
                     _4708,
                     _1075 };
    assign _2652 = _2651[5:0];
    assign _4700 = { _1395,
                     _2652 };
    assign _4711 = _4700 + _4710;
    assign _4712 = { _1283,
                     _4711 };
    assign _4713 = _4712 < _2635;
    assign _4802 = _4713 ? _2856 : g_len_known_0;
    assign _4764 = _218[1:1];
    assign _4765 = ~ _4764;
    assign _4760 = _1331[4:0];
    assign _4762 = _4760 == _1822;
    assign _4757 = _1331[5:5];
    assign _4759 = _4757 == _2856;
    assign _4763 = _4759 & _4762;
    assign _4766 = _4763 & _4765;
    assign _4767 = _4766 ? _1261 : _4669;
    assign _4768 = _3068 ? _4767 : _4669;
    assign _199 = _4768;
    always @(posedge _277) begin
        if (_275)
            _4669 <= _1283;
        else
            _4669 <= _199;
    end
    assign _4670 = _4669[5:0];
    assign _4788 = g_cnt_0[5:0];
    assign _4789 = _4788 == _4670;
    assign _4784 = g_cnt_0[15:6];
    assign _4786 = _4784 == _1079;
    assign _3255 = _2651[6:6];
    assign _4782 = ~ _3255;
    assign _4776 = _218[1:1];
    assign _4777 = ~ _4776;
    assign _4772 = _1331[4:0];
    assign _4774 = _4772 == _1732;
    assign _4769 = _1331[5:5];
    assign _4771 = _4769 == _2856;
    assign _4775 = _4771 & _4774;
    assign _4778 = _4775 & _4777;
    assign _4779 = _4778 ? _1261 : _2651;
    assign _4780 = _3068 ? _4779 : _2651;
    assign _200 = _4780;
    always @(posedge _277) begin
        if (_275)
            _2651 <= _1283;
        else
            _2651 <= _200;
    end
    assign _4781 = _2651[7:7];
    assign _4783 = _4781 & _4782;
    assign _4787 = _4783 & _4786;
    assign _4790 = _4787 & _4789;
    assign _4792 = _4790 ? _2856 : g_len_cap_0;
    assign _4793 = _2643 ? _4792 : g_len_cap_0;
    assign _4794 = _2621 ? _4793 : g_len_cap_0;
    assign _4795 = _2965 ? g_len_cap_0 : _4794;
    assign _4796 = _2607 ? _4795 : g_len_cap_0;
    assign _4798 = g_len_cap_0 ? _1067 : _4796;
    assign _4800 = _2929 ? _1067 : _4798;
    assign _201 = _4800;
    always @(posedge _277) begin
        if (_275)
            g_len_cap_0 <= _1067;
        else
            g_len_cap_0 <= _201;
    end
    assign _4803 = g_len_cap_0 ? _4802 : g_len_known_0;
    assign _4805 = _2929 ? _1067 : _4803;
    assign _202 = _4805;
    always @(posedge _277) begin
        if (_275)
            g_len_known_0 <= _1067;
        else
            g_len_known_0 <= _202;
    end
    assign _2641 = g_len_known_0 ? _2640 : _2635;
    assign _4825 = g_cnt_0 + _5470;
    assign _2622 = _2607 & _2621;
    assign _2643 = _2622 & g_data_left_0;
    assign _4826 = _2643 ? _4825 : _4823;
    assign _2621 = ~ _2620;
    assign _4827 = _2621 ? _4826 : _4823;
    assign _4808 = _2965 ? _4807 : _2956;
    assign _4806 = _2683 ? _3864 : g_last_0;
    assign _4807 = _2675 ? _4806 : g_last_0;
    assign _4809 = _2607 ? _4808 : _4807;
    assign _4811 = _2929 ? _2856 : _4809;
    assign _203 = _4811;
    always @(posedge _277) begin
        if (_275)
            g_last_0 <= vdd;
        else
            g_last_0 <= _203;
    end
    assign _2961 = ~ g_last_0;
    assign _2958 = _2611 == _1274;
    assign _2962 = _2958 ? _2961 : gnd;
    assign _4813 = _2527 == _1274;
    assign _4814 = _4813 ? _2517 : g_prev_0;
    assign _4815 = _2607 ? _4814 : g_prev_0;
    assign _4817 = _2929 ? _2856 : _4815;
    assign _204 = _4817;
    always @(posedge _277) begin
        if (_275)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _204;
    end
    assign _2955 = _2517 == g_prev_0;
    assign _2952 = _2527 == _1274;
    assign _2956 = _2952 ? _2955 : _2517;
    assign _2963 = _2956 == _2962;
    assign _2964 = ~ _2963;
    assign _2965 = _2620 & _2964;
    assign _4828 = _2965 ? _4823 : _4827;
    assign _4819 = g_cnt_0 + _5470;
    assign _4820 = g_data_left_0 ? _4819 : g_cnt_0;
    assign _4821 = _2620 ? g_cnt_0 : _4820;
    assign _4822 = _2683 ? _4821 : g_cnt_0;
    assign _4823 = _2675 ? _4822 : g_cnt_0;
    assign _4829 = _2607 ? _4828 : _4823;
    assign _4831 = _2929 ? _1174 : _4829;
    assign _205 = _4831;
    always @(posedge _277) begin
        if (_275)
            g_cnt_0 <= _1174;
        else
            g_cnt_0 <= _205;
    end
    assign g_data_left_0 = g_cnt_0 < _2641;
    assign _3863 = g_data_left_0 ? _3862 : _3350;
    assign _3864 = _2620 ? _2962 : _3863;
    assign _4837 = _3864 == g_last_0;
    assign _4835 = g_run_0 == _1075;
    assign _4836 = ~ _4835;
    assign _4838 = _4836 & _4837;
    assign _4842 = _4838 ? _4841 : _2206;
    assign _4833 = _2611 == _1275;
    assign _4847 = _4833 ? _4846 : _4842;
    assign _4848 = _2683 ? _4847 : g_run_0;
    assign _4849 = _2675 ? _4848 : g_run_0;
    assign _4867 = _2607 ? _4866 : _4849;
    assign _4869 = _2929 ? _1075 : _4867;
    assign _206 = _4869;
    always @(posedge _277) begin
        if (_275)
            g_run_0 <= _1075;
        else
            g_run_0 <= _206;
    end
    assign _2619 = g_run_0 == _2618;
    assign _4877 = _218[1:1];
    assign _4878 = ~ _4877;
    assign _4873 = _1331[4:0];
    assign _4875 = _4873 == _1720;
    assign _4870 = _1331[5:5];
    assign _4872 = _4870 == _2856;
    assign _4876 = _4872 & _4875;
    assign _4879 = _4876 & _4878;
    assign _4880 = _4879 ? _1261 : _2610;
    assign _4881 = _3068 ? _4880 : _2610;
    assign _207 = _4881;
    always @(posedge _277) begin
        if (_275)
            _2610 <= _1283;
        else
            _2610 <= _207;
    end
    assign _2611 = _2610[1:0];
    assign _2613 = _2611 == _1395;
    assign _2614 = ~ _2613;
    assign _2620 = _2614 & _2619;
    assign _2676 = _2620 | g_data_left_0;
    assign _2683 = _2676 | _2682;
    assign _4895 = _2683 ? _4894 : _2856;
    assign _2666 = ~ _2499;
    assign _2667 = _2495 & _2666;
    assign _2675 = _2667 & _2674;
    assign _4896 = _2675 ? _4895 : f_lane1_out;
    assign _2671 = _2578 == _1174;
    assign _2669 = _2536 == _1174;
    assign _2672 = _2571 ? _2671 : _2669;
    assign _2673 = _2532 ? vdd : _2672;
    assign _2674 = _2501 ? _2605 : _2673;
    assign _4888 = ~ _2674;
    assign _4885 = _2527 == _1275;
    assign _4882 = ~ _2499;
    assign _4883 = _2495 & _4882;
    assign _4886 = _4883 & _4885;
    assign _4887 = _4886 & _2606;
    assign _4889 = _4887 & _4888;
    assign _4897 = _4889 ? _3836 : _4896;
    assign _4899 = _2943 ? _2856 : _4897;
    assign _4901 = _2664 ? _2856 : _4899;
    assign _4903 = _2929 ? _2856 : _4901;
    assign _4905 = _2709 ? _2856 : _4903;
    assign _208 = _4905;
    always @(posedge _277) begin
        if (_275)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _208;
    end
    assign _2941 = _2517 == f_lane1_out;
    assign _2942 = ~ _2941;
    assign _2937 = _2527 == _1275;
    assign _2938 = ~ _2937;
    assign _2934 = ~ _2501;
    assign _2932 = _2498[6:6];
    assign _2930 = ~ _2499;
    assign _2931 = _2495 & _2930;
    assign _2933 = _2931 & _2932;
    assign _2935 = _2933 & _2934;
    assign _2939 = _2935 & _2938;
    assign _2940 = _2939 & _2606;
    assign _2943 = _2940 & _2942;
    assign _5033 = _2943 ? _1395 : _5031;
    assign _2603 = ~ _2597;
    assign _2604 = _2600 & _2603;
    always @(posedge _277) begin
        if (_275)
            _2600 <= _1067;
        else
            _2600 <= _2597;
    end
    assign _2601 = ~ _2600;
    assign _2593 = _304[7:7];
    assign _2592 = _304[6:6];
    assign _2591 = _304[5:5];
    assign _2590 = _304[4:4];
    assign _2589 = _304[3:3];
    assign _2588 = _304[2:2];
    assign _2587 = _304[1:1];
    assign _2586 = _304[0:0];
    assign _2585 = _2504[2:0];
    always @* begin
        case (_2585)
        0:
            _2594 <= _2586;
        1:
            _2594 <= _2587;
        2:
            _2594 <= _2588;
        3:
            _2594 <= _2589;
        4:
            _2594 <= _2590;
        5:
            _2594 <= _2591;
        6:
            _2594 <= _2592;
        default:
            _2594 <= _2593;
        endcase
    end
    always @(posedge _277) begin
        if (_275)
            _2597 <= _1067;
        else
            _2597 <= _2594;
    end
    assign _2602 = _2597 & _2601;
    assign _2584 = _2498[2:2];
    assign _2605 = _2584 ? _2604 : _2602;
    assign _2582 = _2567 == _1174;
    assign _2579 = _2578 == _2567;
    assign _2572 = _2536 == _2567;
    assign _2570 = ~ _2526;
    assign _2561 = _2544[15:2];
    assign _2562 = { _1395,
                     _2561 };
    assign _2558 = _2544[15:1];
    assign _2559 = { _1067,
                     _2558 };
    assign _2563 = _2559 + _2562;
    assign _2555 = _2544[15:1];
    assign _2556 = { _1067,
                     _2555 };
    assign _2553 = _2499 & _2529;
    assign _2564 = _2553 ? _2563 : _2556;
    always @(posedge _277) begin
        if (_275)
            _2567 <= _1174;
        else
            _2567 <= _2564;
    end
    assign _2568 = _2536 < _2567;
    assign _2545 = _2544[15:2];
    assign _2546 = { _1395,
                     _2545 };
    always @(posedge _277) begin
        if (_275)
            _2549 <= _1174;
        else
            _2549 <= _2546;
    end
    assign _4990 = ~ _2526;
    assign _4991 = _2569 & _4990;
    assign _4992 = _4991 ? _2578 : _2536;
    assign _4994 = _2532 ? _1174 : _4992;
    assign _4996 = _4994 + _5470;
    assign _4974 = _4968 == _1134;
    assign _2574 = _2544[15:1];
    assign _2575 = { _1067,
                     _2574 };
    always @(posedge _277) begin
        if (_275)
            _2578 <= _1174;
        else
            _2578 <= _2575;
    end
    assign _4970 = { gnd,
                     _2578 };
    assign _4971 = _4970 == _4968;
    assign _4964 = { gnd,
                     _2544 };
    always @(posedge _277) begin
        if (_275)
            _4967 <= _1134;
        else
            _4967 <= _4964;
    end
    assign _4913 = _218[1:1];
    assign _4914 = ~ _4913;
    assign _4909 = _1331[4:0];
    assign _4911 = _4909 == _1690;
    assign _4906 = _1331[5:5];
    assign _4908 = _4906 == _2856;
    assign _4912 = _4908 & _4911;
    assign _4915 = _4912 & _4914;
    assign _4916 = _4915 ? _1261 : _2543;
    assign _4917 = _3068 ? _4916 : _2543;
    assign _209 = _4917;
    always @(posedge _277) begin
        if (_275)
            _2543 <= _1283;
        else
            _2543 <= _209;
    end
    assign _4925 = _218[1:1];
    assign _4926 = ~ _4925;
    assign _4921 = _1331[4:0];
    assign _4923 = _4921 == _1696;
    assign _4918 = _1331[5:5];
    assign _4920 = _4918 == _2856;
    assign _4924 = _4920 & _4923;
    assign _4927 = _4924 & _4926;
    assign _4928 = _4927 ? _1261 : _2540;
    assign _4929 = _3068 ? _4928 : _2540;
    assign _210 = _4929;
    always @(posedge _277) begin
        if (_275)
            _2540 <= _1283;
        else
            _2540 <= _210;
    end
    assign _2544 = { _2540,
                     _2543 };
    assign _4958 = { gnd,
                     _2544 };
    assign _4960 = _4958 - _4405;
    always @(posedge _277) begin
        if (_275)
            _4963 <= _1134;
        else
            _4963 <= _4960;
    end
    assign _4940 = _218[1:1];
    assign _4941 = ~ _4940;
    assign _4936 = _1331[4:0];
    assign _4938 = _4936 == _1702;
    assign _4933 = _1331[5:5];
    assign _4935 = _4933 == _2856;
    assign _4939 = _4935 & _4938;
    assign _4942 = _4939 & _4941;
    assign _4943 = _4942 ? _1261 : _4932;
    assign _4944 = _3068 ? _4943 : _4932;
    assign _211 = _4944;
    always @(posedge _277) begin
        if (_275)
            _4932 <= _1283;
        else
            _4932 <= _211;
    end
    assign _4978 = { gnd,
                     _4932 };
    assign _4980 = _4979[7:0];
    assign _4981 = _4976 ? _4980 : _4952;
    assign _4982 = _4949 ? _4981 : _4952;
    assign _4984 = _2929 ? _1283 : _4982;
    assign _212 = _4984;
    always @(posedge _277) begin
        if (_275)
            _4952 <= _1283;
        else
            _4952 <= _212;
    end
    assign _4977 = { gnd,
                     _4952 };
    assign _4979 = _4977 + _4978;
    assign _4985 = _4979[8:8];
    assign _4986 = _4976 ? _4985 : _4957;
    assign _4987 = _4949 ? _4986 : _4957;
    assign _4989 = _2929 ? _1067 : _4987;
    assign _213 = _4989;
    always @(posedge _277) begin
        if (_275)
            _4957 <= _1067;
        else
            _4957 <= _213;
    end
    assign _4968 = _4957 ? _4967 : _4963;
    assign _4954 = { gnd,
                     _2536 };
    assign _4969 = _4954 == _4968;
    assign _4972 = _2571 ? _4971 : _4969;
    assign _4975 = _2532 ? _4974 : _4972;
    assign _4953 = ~ _2501;
    assign _4976 = _4953 & _4975;
    assign _4998 = _4976 ? _1174 : _4996;
    assign _4948 = ~ _2501;
    assign _4946 = _2526 & _2524;
    assign _627 = g_mode == _1333;
    assign _4945 = _2495 | _627;
    assign _4947 = _4945 | _4946;
    assign _4949 = _4947 & _4948;
    assign _4999 = _4949 ? _4998 : _2536;
    assign _5001 = _2929 ? _1174 : _4999;
    assign _214 = _5001;
    always @(posedge _277) begin
        if (_275)
            _2536 <= _1174;
        else
            _2536 <= _214;
    end
    assign _2550 = _2536 < _2549;
    assign _2551 = ~ _2550;
    assign _2533 = _2524 & _2529;
    assign _2552 = _2533 & _2551;
    assign _2569 = _2552 & _2568;
    assign _2571 = _2569 & _2570;
    assign _2580 = _2571 ? _2579 : _2572;
    assign _2527 = _2498[4:3];
    assign _2529 = _2527 == _1275;
    assign _2530 = ~ _2529;
    assign _2531 = _2526 | _2530;
    assign _2523 = ~ _2501;
    always @(posedge _277) begin
        if (_275)
            _2520 <= _1067;
        else
            _2520 <= _2517;
    end
    assign _2513 = _304[7:7];
    assign _2512 = _304[6:6];
    assign _2511 = _304[5:5];
    assign _2510 = _304[4:4];
    assign _2509 = _304[3:3];
    assign _2508 = _304[2:2];
    assign _2507 = _304[1:1];
    assign _2506 = _304[0:0];
    assign _5009 = _218[1:1];
    assign _5010 = ~ _5009;
    assign _5005 = _1331[4:0];
    assign _5007 = _5005 == _1714;
    assign _5002 = _1331[5:5];
    assign _5004 = _5002 == _2856;
    assign _5008 = _5004 & _5007;
    assign _5011 = _5008 & _5010;
    assign _5012 = _5011 ? _1261 : _2504;
    assign _5013 = _3068 ? _5012 : _2504;
    assign _215 = _5013;
    always @(posedge _277) begin
        if (_275)
            _2504 <= _1283;
        else
            _2504 <= _215;
    end
    assign _2505 = _2504[5:3];
    always @* begin
        case (_2505)
        0:
            _2514 <= _2506;
        1:
            _2514 <= _2507;
        2:
            _2514 <= _2508;
        3:
            _2514 <= _2509;
        4:
            _2514 <= _2510;
        5:
            _2514 <= _2511;
        6:
            _2514 <= _2512;
        default:
            _2514 <= _2513;
        endcase
    end
    always @(posedge _277) begin
        if (_275)
            _2517 <= _1067;
        else
            _2517 <= _2514;
    end
    assign _2521 = _2517 ^ _2520;
    assign _2522 = _2499 & _2521;
    assign _2524 = _2522 & _2523;
    assign _2532 = _2524 & _2531;
    assign _2583 = _2532 ? _2582 : _2580;
    assign _2501 = _2498[1:1];
    assign _2606 = _2501 ? _2605 : _2583;
    assign _5021 = _218[1:1];
    assign _5022 = ~ _5021;
    assign _5017 = _1331[4:0];
    assign _5019 = _5017 == _1708;
    assign _5014 = _1331[5:5];
    assign _5016 = _5014 == _2856;
    assign _5020 = _5016 & _5019;
    assign _5023 = _5020 & _5022;
    assign _5024 = _5023 ? _1261 : _2498;
    assign _5025 = _3068 ? _5024 : _2498;
    assign _216 = _5025;
    always @(posedge _277) begin
        if (_275)
            _2498 <= _1283;
        else
            _2498 <= _216;
    end
    assign _2499 = _2498[0:0];
    assign _2495 = g_mode == _1275;
    assign _2500 = _2495 & _2499;
    assign _2607 = _2500 & _2606;
    assign _5085 = _2607 ? _5084 : _5033;
    assign _2664 = _220 == _2236;
    assign _5087 = _2664 ? _1395 : _5085;
    assign _4567 = _220 == _2242;
    assign _5094 = _4567 ? _5093 : _5087;
    assign _2929 = _220 == _2230;
    assign _5100 = _2929 ? _5099 : _5094;
    assign _2708 = _220 == _1360;
    assign _2709 = _2708 | _1390;
    assign _5102 = _2709 ? _1395 : _5100;
    assign _217 = _5102;
    always @(posedge _277) begin
        if (_275)
            g_mode <= _1395;
        else
            g_mode <= _217;
    end
    assign _2526 = g_mode == _1274;
    assign _3023 = _2526 | _2495;
    assign _5103 = { _3023,
                     _3020 };
    assign _218 = _5103;
    assign _5111 = _218[0:0];
    assign _5112 = ~ _5111;
    assign _5107 = _1331[4:0];
    assign _5109 = _5107 == _1708;
    assign _5104 = _1331[5:5];
    assign _5106 = _5104 == _1067;
    assign _5110 = _5106 & _5109;
    assign _5113 = _5110 & _5112;
    assign _5114 = _5113 ? _1261 : _2258;
    assign _3067 = _1245 == _2236;
    assign _3068 = _1244 & _3067;
    assign _5115 = _3068 ? _5114 : _2258;
    assign _219 = _5115;
    always @(posedge _277) begin
        if (_275)
            _2258 <= _1283;
        else
            _2258 <= _219;
    end
    assign _2259 = _2258[0:0];
    assign _2885 = ~ _2259;
    assign _2886 = _2255 & _2885;
    assign _2888 = _2886 & _2887;
    assign _2890 = _2888 & _2889;
    assign _2894 = _2890 & _2893;
    assign _2895 = _2894 & _2366;
    assign _2898 = _2895 & _2897;
    assign _5127 = _2898 ? _1395 : _5125;
    assign _5179 = _2367 ? _5178 : _5127;
    assign _2424 = _220 == _2212;
    assign _5181 = _2424 ? _1395 : _5179;
    assign _4152 = _220 == _2218;
    assign _5188 = _4152 ? _5187 : _5181;
    assign _2884 = _220 == _2206;
    assign _5194 = _2884 ? _5193 : _5188;
    assign _1431 = _712[90:88];
    assign _1430 = _706[90:88];
    assign _1429 = _700[90:88];
    assign _1428 = _300[90:88];
    always @* begin
        case (f_winner)
        0:
            _1432 <= _1428;
        1:
            _1432 <= _1429;
        2:
            _1432 <= _1430;
        default:
            _1432 <= _1431;
        endcase
    end
    assign _1424 = _712[87:87];
    assign _1423 = _706[87:87];
    assign _1422 = _700[87:87];
    assign _1421 = _300[87:87];
    always @* begin
        case (f_winner)
        0:
            _1425 <= _1421;
        1:
            _1425 <= _1422;
        2:
            _1425 <= _1423;
        default:
            _1425 <= _1424;
        endcase
    end
    assign _5116 = ~ _1425;
    assign _5117 = _1191 & _5116;
    assign _5119 = _5117 ? _1432 : _1075;
    assign _220 = _5119;
    assign _2465 = _220 == _1360;
    assign _2466 = _2465 | _1390;
    assign _5196 = _2466 ? _1395 : _5194;
    assign _221 = _5196;
    always @(posedge _277) begin
        if (_275)
            g_mode_0 <= _1395;
        else
            g_mode_0 <= _221;
    end
    assign _2255 = g_mode_0 == _1275;
    assign _2260 = _2255 & _2259;
    assign _2367 = _2260 & _2366;
    assign _2382 = _2367 & _2381;
    assign _2403 = _2382 & g_data_left;
    assign _2416 = _2403 & _2415;
    assign _2422 = _2416 & _2421;
    assign _2458 = _2422 | _2457;
    assign _3549 = _2458 | _2702;
    assign _5199 = _1261[5:0];
    assign _5198 = _2796 == _2874;
    assign _5200 = _5198 ? _5199 : _1194;
    assign _5201 = _2794 ? _5200 : _1194;
    assign _222 = _5201;
    always @(posedge _277) begin
        if (_275)
            _1194 <= _1639;
        else
            _1194 <= _222;
    end
    assign _2459 = _1194[3:3];
    assign _3550 = _2459 & _3549;
    assign _223 = _3550;
    assign _3587 = _223 | _3586;
    assign _3589 = _3587 & _3588;
    assign _5202 = _3589 ^ _4463;
    assign _5208 = _5202 ? _5207 : _224;
    always @(posedge _277) begin
        if (_275)
            _5211 <= _1639;
        else
            _5211 <= _5208;
    end
    assign _224 = _5211;
    assign _596 = _224 == _1639;
    assign _5213 = _596 ? _1281 : _3783;
    assign _2827 = _695[28:27];
    assign _2825 = _712[95:94];
    assign _2824 = _706[95:94];
    assign _2823 = _700[95:94];
    assign _2822 = _300[95:94];
    always @* begin
        case (f_winner)
        0:
            _2826 <= _2822;
        1:
            _2826 <= _2823;
        2:
            _2826 <= _2824;
        default:
            _2826 <= _2825;
        endcase
    end
    assign _2828 = _1393 ? _2827 : _2826;
    always @* begin
        case (_2828)
        0:
            _5225 <= _589;
        1:
            _5225 <= _5213;
        2:
            _5225 <= _5222;
        default:
            _5225 <= _5224;
        endcase
    end
    assign _5226 = _1394 ? _5225 : _589;
    assign _225 = _5226;
    always @(posedge _277) begin
        if (_275)
            _589 <= _1283;
        else
            _589 <= _225;
    end
    assign _590 = _589[0:0];
    assign _5237 = 8'b00001000;
    assign _5236 = 8'b00000111;
    assign _5235 = _584 - _2486;
    assign _5232 = _695[30:29];
    assign _712 = _299[511:400];
    assign _5230 = _712[99:98];
    assign _706 = _299[399:288];
    assign _5229 = _706[99:98];
    assign _5228 = _700[99:98];
    assign _5227 = _300[99:98];
    always @* begin
        case (f_winner)
        0:
            _5231 <= _5227;
        1:
            _5231 <= _5228;
        2:
            _5231 <= _5229;
        default:
            _5231 <= _5230;
        endcase
    end
    assign _5233 = _1393 ? _5232 : _5231;
    always @* begin
        case (_5233)
        0:
            _5238 <= _584;
        1:
            _5238 <= _5235;
        2:
            _5238 <= _5236;
        default:
            _5238 <= _5237;
        endcase
    end
    assign _5239 = _1394 ? _5238 : _584;
    assign _226 = _5239;
    always @(posedge _277) begin
        if (_275)
            _584 <= _1283;
        else
            _584 <= _226;
    end
    assign _586 = _584 == _1283;
    assign _817 = _700[61:58];
    always @* begin
        case (_817)
        0:
            _818 <= vdd;
        1:
            _818 <= _586;
        2:
            _818 <= _590;
        3:
            _818 <= _594;
        4:
            _818 <= _596;
        5:
            _818 <= _598;
        6:
            _818 <= _602;
        7:
            _818 <= _608;
        8:
            _818 <= _613;
        9:
            _818 <= _616;
        10:
            _818 <= _619;
        11:
            _818 <= _622;
        12:
            _818 <= _627;
        13:
            _818 <= _630;
        14:
            _818 <= _633;
        default:
            _818 <= _636;
        endcase
    end
    assign _820 = _818 ^ _819;
    assign _812 = _700[57:42];
    assign _814 = _812 == _1064;
    assign _803 = _749[57:42];
    assign _804 = { gnd,
                    _803 };
    assign _805 = _804 + _792;
    always @(posedge _277) begin
        if (_275)
            _808 <= _1134;
        else
            _808 <= _805;
    end
    assign _809 = _808 < _748;
    assign _810 = ~ _809;
    assign _799 = _700[41:26];
    assign _801 = _799 == _1174;
    assign _544 = _540 + _2206;
    assign _5254 = _540 + _2206;
    assign _5250 = _540 == _2242;
    assign _5251 = ~ _5250;
    assign _5248 = _320[0:0];
    assign _5252 = _5248 & _5251;
    assign _5255 = _5252 ? _5254 : _540;
    assign _5245 = _320[0:0];
    assign _5246 = ~ _5245;
    assign _5244 = f_chg_now[0:0];
    assign _5247 = _5244 & _5246;
    assign _5257 = _5247 ? _2206 : _5255;
    assign _5241 = _284 == _1275;
    assign _5243 = _5241 ? _1075 : _540;
    assign _5240 = _284 == _1274;
    assign _5258 = _5240 ? _5257 : _5243;
    assign _227 = _5258;
    always @(posedge _277) begin
        if (_275)
            _540 <= _1075;
        else
            _540 <= _227;
    end
    assign _542 = _540 == _2242;
    assign _545 = _542 ? _540 : _544;
    assign _535 = _320[0:0];
    assign _536 = ~ _535;
    assign _534 = f_chg_now[0:0];
    assign _537 = _534 & _536;
    assign _547 = _537 ? _2206 : _545;
    assign _531 = f_changed_all[0:0];
    assign _532 = f_in_fetch & _531;
    assign _548 = _532 ? _547 : _1075;
    assign _783 = _753[0:0];
    assign _785 = _783 ? _548 : _1075;
    assign _523 = _519 + _2206;
    assign _5273 = _519 + _2206;
    assign _5269 = _519 == _2242;
    assign _5270 = ~ _5269;
    assign _5267 = _320[1:1];
    assign _5271 = _5267 & _5270;
    assign _5274 = _5271 ? _5273 : _519;
    assign _5264 = _320[1:1];
    assign _5265 = ~ _5264;
    assign _5263 = f_chg_now[1:1];
    assign _5266 = _5263 & _5265;
    assign _5276 = _5266 ? _2206 : _5274;
    assign _5260 = _284 == _1275;
    assign _5262 = _5260 ? _1075 : _519;
    assign _5259 = _284 == _1274;
    assign _5277 = _5259 ? _5276 : _5262;
    assign _228 = _5277;
    always @(posedge _277) begin
        if (_275)
            _519 <= _1075;
        else
            _519 <= _228;
    end
    assign _521 = _519 == _2242;
    assign _524 = _521 ? _519 : _523;
    assign _514 = _320[1:1];
    assign _515 = ~ _514;
    assign _513 = f_chg_now[1:1];
    assign _516 = _513 & _515;
    assign _526 = _516 ? _2206 : _524;
    assign _510 = f_changed_all[1:1];
    assign _511 = f_in_fetch & _510;
    assign _527 = _511 ? _526 : _1075;
    assign _780 = _753[1:1];
    assign _782 = _780 ? _527 : _1075;
    assign _786 = _782 < _785;
    assign _787 = _786 ? _785 : _782;
    assign _500 = _496 + _2206;
    assign _5292 = _496 + _2206;
    assign _5288 = _496 == _2242;
    assign _5289 = ~ _5288;
    assign _5286 = _320[2:2];
    assign _5290 = _5286 & _5289;
    assign _5293 = _5290 ? _5292 : _496;
    assign _5283 = _320[2:2];
    assign _5284 = ~ _5283;
    assign _5282 = f_chg_now[2:2];
    assign _5285 = _5282 & _5284;
    assign _5295 = _5285 ? _2206 : _5293;
    assign _5279 = _284 == _1275;
    assign _5281 = _5279 ? _1075 : _496;
    assign _5278 = _284 == _1274;
    assign _5296 = _5278 ? _5295 : _5281;
    assign _229 = _5296;
    always @(posedge _277) begin
        if (_275)
            _496 <= _1075;
        else
            _496 <= _229;
    end
    assign _498 = _496 == _2242;
    assign _501 = _498 ? _496 : _500;
    assign _491 = _320[2:2];
    assign _492 = ~ _491;
    assign _490 = f_chg_now[2:2];
    assign _493 = _490 & _492;
    assign _503 = _493 ? _2206 : _501;
    assign _487 = f_changed_all[2:2];
    assign _488 = f_in_fetch & _487;
    assign _504 = _488 ? _503 : _1075;
    assign _775 = _753[2:2];
    assign _777 = _775 ? _504 : _1075;
    assign _479 = _475 + _2206;
    assign _5311 = _475 + _2206;
    assign _5307 = _475 == _2242;
    assign _5308 = ~ _5307;
    assign _5305 = _320[3:3];
    assign _5309 = _5305 & _5308;
    assign _5312 = _5309 ? _5311 : _475;
    assign _5302 = _320[3:3];
    assign _5303 = ~ _5302;
    assign _5301 = f_chg_now[3:3];
    assign _5304 = _5301 & _5303;
    assign _5314 = _5304 ? _2206 : _5312;
    assign _5298 = _284 == _1275;
    assign _5300 = _5298 ? _1075 : _475;
    assign _5297 = _284 == _1274;
    assign _5315 = _5297 ? _5314 : _5300;
    assign _230 = _5315;
    always @(posedge _277) begin
        if (_275)
            _475 <= _1075;
        else
            _475 <= _230;
    end
    assign _477 = _475 == _2242;
    assign _480 = _477 ? _475 : _479;
    assign _470 = _320[3:3];
    assign _471 = ~ _470;
    assign _469 = f_chg_now[3:3];
    assign _472 = _469 & _471;
    assign _482 = _472 ? _2206 : _480;
    assign _466 = f_changed_all[3:3];
    assign _467 = f_in_fetch & _466;
    assign _483 = _467 ? _482 : _1075;
    assign _772 = _753[3:3];
    assign _774 = _772 ? _483 : _1075;
    assign _778 = _774 < _777;
    assign _779 = _778 ? _777 : _774;
    assign _788 = _779 < _787;
    assign _789 = _788 ? _787 : _779;
    assign _454 = _450 + _2206;
    assign _5330 = _450 + _2206;
    assign _5326 = _450 == _2242;
    assign _5327 = ~ _5326;
    assign _5324 = _320[4:4];
    assign _5328 = _5324 & _5327;
    assign _5331 = _5328 ? _5330 : _450;
    assign _5321 = _320[4:4];
    assign _5322 = ~ _5321;
    assign _5320 = f_chg_now[4:4];
    assign _5323 = _5320 & _5322;
    assign _5333 = _5323 ? _2206 : _5331;
    assign _5317 = _284 == _1275;
    assign _5319 = _5317 ? _1075 : _450;
    assign _5316 = _284 == _1274;
    assign _5334 = _5316 ? _5333 : _5319;
    assign _231 = _5334;
    always @(posedge _277) begin
        if (_275)
            _450 <= _1075;
        else
            _450 <= _231;
    end
    assign _452 = _450 == _2242;
    assign _455 = _452 ? _450 : _454;
    assign _445 = _320[4:4];
    assign _446 = ~ _445;
    assign _444 = f_chg_now[4:4];
    assign _447 = _444 & _446;
    assign _457 = _447 ? _2206 : _455;
    assign _441 = f_changed_all[4:4];
    assign _442 = f_in_fetch & _441;
    assign _458 = _442 ? _457 : _1075;
    assign _765 = _753[4:4];
    assign _767 = _765 ? _458 : _1075;
    assign _433 = _429 + _2206;
    assign _5349 = _429 + _2206;
    assign _5345 = _429 == _2242;
    assign _5346 = ~ _5345;
    assign _5343 = _320[5:5];
    assign _5347 = _5343 & _5346;
    assign _5350 = _5347 ? _5349 : _429;
    assign _5340 = _320[5:5];
    assign _5341 = ~ _5340;
    assign _5339 = f_chg_now[5:5];
    assign _5342 = _5339 & _5341;
    assign _5352 = _5342 ? _2206 : _5350;
    assign _5336 = _284 == _1275;
    assign _5338 = _5336 ? _1075 : _429;
    assign _5335 = _284 == _1274;
    assign _5353 = _5335 ? _5352 : _5338;
    assign _232 = _5353;
    always @(posedge _277) begin
        if (_275)
            _429 <= _1075;
        else
            _429 <= _232;
    end
    assign _431 = _429 == _2242;
    assign _434 = _431 ? _429 : _433;
    assign _424 = _320[5:5];
    assign _425 = ~ _424;
    assign _423 = f_chg_now[5:5];
    assign _426 = _423 & _425;
    assign _436 = _426 ? _2206 : _434;
    assign _420 = f_changed_all[5:5];
    assign _421 = f_in_fetch & _420;
    assign _437 = _421 ? _436 : _1075;
    assign _762 = _753[5:5];
    assign _764 = _762 ? _437 : _1075;
    assign _768 = _764 < _767;
    assign _769 = _768 ? _767 : _764;
    assign _410 = _406 + _2206;
    assign _5368 = _406 + _2206;
    assign _5364 = _406 == _2242;
    assign _5365 = ~ _5364;
    assign _5362 = _320[6:6];
    assign _5366 = _5362 & _5365;
    assign _5369 = _5366 ? _5368 : _406;
    assign _5359 = _320[6:6];
    assign _5360 = ~ _5359;
    assign _5358 = f_chg_now[6:6];
    assign _5361 = _5358 & _5360;
    assign _5371 = _5361 ? _2206 : _5369;
    assign _5355 = _284 == _1275;
    assign _5357 = _5355 ? _1075 : _406;
    assign _5354 = _284 == _1274;
    assign _5372 = _5354 ? _5371 : _5357;
    assign _233 = _5372;
    always @(posedge _277) begin
        if (_275)
            _406 <= _1075;
        else
            _406 <= _233;
    end
    assign _408 = _406 == _2242;
    assign _411 = _408 ? _406 : _410;
    assign _401 = _320[6:6];
    assign _402 = ~ _401;
    assign _400 = f_chg_now[6:6];
    assign _403 = _400 & _402;
    assign _413 = _403 ? _2206 : _411;
    assign _397 = f_changed_all[6:6];
    assign _398 = f_in_fetch & _397;
    assign _414 = _398 ? _413 : _1075;
    assign _757 = _753[6:6];
    assign _759 = _757 ? _414 : _1075;
    assign _389 = _385 + _2206;
    assign _5387 = _385 + _2206;
    assign _5383 = _385 == _2242;
    assign _5384 = ~ _5383;
    assign _5381 = _320[7:7];
    assign _5385 = _5381 & _5384;
    assign _5388 = _5385 ? _5387 : _385;
    assign _5378 = _320[7:7];
    assign _5379 = ~ _5378;
    assign _5377 = f_chg_now[7:7];
    assign _5380 = _5377 & _5379;
    assign _5390 = _5380 ? _2206 : _5388;
    assign _5374 = _284 == _1275;
    assign _5376 = _5374 ? _1075 : _385;
    assign _5373 = _284 == _1274;
    assign _5391 = _5373 ? _5390 : _5376;
    assign _234 = _5391;
    always @(posedge _277) begin
        if (_275)
            _385 <= _1075;
        else
            _385 <= _234;
    end
    assign _387 = _385 == _2242;
    assign _390 = _387 ? _385 : _389;
    assign _380 = _320[7:7];
    assign _381 = ~ _380;
    assign _379 = f_chg_now[7:7];
    assign _382 = _379 & _381;
    assign _392 = _382 ? _2206 : _390;
    assign _376 = f_changed_all[7:7];
    assign _377 = f_in_fetch & _376;
    assign _393 = _377 ? _392 : _1075;
    assign _753 = _749[23:16];
    assign _754 = _753[7:7];
    assign _756 = _754 ? _393 : _1075;
    assign _760 = _756 < _759;
    assign _761 = _760 ? _759 : _756;
    assign _770 = _761 < _769;
    assign _771 = _770 ? _769 : _761;
    assign _790 = _771 < _789;
    assign _791 = _790 ? _789 : _771;
    assign _792 = { _1118,
                    _791 };
    assign _5394 = _351 == _2206;
    assign _5395 = _5394 ? _253 : _298;
    assign _5392 = _284 == _1274;
    assign _5396 = _5392 ? _5395 : _298;
    assign _235 = _5396;
    always @(posedge _277) begin
        if (_275)
            _298 <= _1349;
        else
            _298 <= _235;
    end
    assign _365 = _351 == _2206;
    assign _366 = f_in_fetch & _365;
    assign _367 = _366 ? _253 : _298;
    assign _5399 = _351 == _2212;
    assign _5400 = _5399 ? _253 : _295;
    assign _5397 = _284 == _1274;
    assign _5401 = _5397 ? _5400 : _295;
    assign _236 = _5401;
    always @(posedge _277) begin
        if (_275)
            _295 <= _1349;
        else
            _295 <= _236;
    end
    assign _361 = _351 == _2212;
    assign _362 = f_in_fetch & _361;
    assign _363 = _362 ? _253 : _295;
    assign _5404 = _351 == _2218;
    assign _5405 = _5404 ? _253 : _292;
    assign _5402 = _284 == _1274;
    assign _5406 = _5402 ? _5405 : _292;
    assign _237 = _5406;
    always @(posedge _277) begin
        if (_275)
            _292 <= _1349;
        else
            _292 <= _237;
    end
    assign _357 = _351 == _2218;
    assign _358 = f_in_fetch & _357;
    assign _359 = _358 ? _253 : _292;
    assign _353 = _351 == _1360;
    assign _354 = f_in_fetch & _353;
    assign _355 = _354 ? _253 : _289;
    assign _368 = { _355,
                    _359,
                    _363,
                    _367 };
    assign _749 = _368[287:176];
    assign _750 = _749[41:26];
    assign _751 = { gnd,
                    _750 };
    assign _793 = _751 + _792;
    always @(posedge _277) begin
        if (_275)
            _796 <= _1134;
        else
            _796 <= _793;
    end
    assign gnd = 1'b0;
    assign _748 = { gnd,
                    _745 };
    assign _797 = _748 < _796;
    assign _798 = ~ _797;
    assign _802 = _798 | _801;
    assign _811 = _802 & _810;
    assign _5434 = _341 + _5470;
    assign _5430 = _341 == _1064;
    assign _5431 = ~ _5430;
    assign _5432 = _5428 & _5431;
    assign _5435 = _5432 ? _5434 : _341;
    assign _5414 = _5413[2:2];
    assign _5415 = _1394 & _5414;
    assign _5437 = _5415 ? _1174 : _5435;
    assign _5439 = _1387 ? _1174 : _5437;
    assign _238 = _5439;
    always @(posedge _277) begin
        if (_275)
            _341 <= _1174;
        else
            _341 <= _238;
    end
    assign _5451 = _338 + _5470;
    assign _5447 = _338 == _1064;
    assign _5448 = ~ _5447;
    assign _5426 = 9'b111111111;
    assign _5427 = _5419 == _5426;
    assign _5424 = 6'b111111;
    assign _5423 = _5419[5:0];
    assign _5425 = _5423 == _5424;
    assign _5418 = 9'b000000000;
    assign _5440 = 9'b000000001;
    assign _5441 = _5419 + _5440;
    assign _5443 = _1387 ? _5418 : _5441;
    assign _239 = _5443;
    always @(posedge _277) begin
        if (_275)
            _5419 <= _5418;
        else
            _5419 <= _239;
    end
    assign _5420 = _5419[2:0];
    assign _5422 = _5420 == _2242;
    assign _5416 = _695[63:62];
    always @* begin
        case (_5416)
        0:
            _5428 <= vdd;
        1:
            _5428 <= _5422;
        2:
            _5428 <= _5425;
        default:
            _5428 <= _5427;
        endcase
    end
    assign _5449 = _5428 & _5448;
    assign _5452 = _5449 ? _5451 : _338;
    assign _5444 = _5413[1:1];
    assign _5445 = _1394 & _5444;
    assign _5454 = _5445 ? _1174 : _5452;
    assign _5456 = _1387 ? _1174 : _5454;
    assign _240 = _5456;
    always @(posedge _277) begin
        if (_275)
            _338 <= _1174;
        else
            _338 <= _240;
    end
    assign _744 = _700[25:24];
    always @* begin
        case (_744)
        0:
            _745 <= _335;
        1:
            _745 <= _338;
        2:
            _745 <= _341;
        default:
            _745 <= _341;
        endcase
    end
    assign _747 = _745 == _1064;
    assign _815 = _747 ? _814 : _811;
    always @(posedge _277) begin
        if (_275)
            _323 <= _1283;
        else
            _323 <= _307;
    end
    assign f_chg_now = _307 ^ _323;
    assign _5458 = _284 == _1275;
    assign _5460 = _5458 ? _1283 : _320;
    assign _5457 = _284 == _1274;
    assign _5461 = _5457 ? f_changed_all : _5460;
    assign _5463 = _1387 ? _1283 : _5461;
    assign _241 = _5463;
    always @(posedge _277) begin
        if (_275)
            _320 <= _1283;
        else
            _320 <= _241;
    end
    assign f_changed_all = _320 | f_chg_now;
    assign _738 = f_changed_all & f_chgmask1;
    assign _740 = _738 == _1283;
    assign _741 = ~ _740;
    assign f_chgmask1 = _700[23:16];
    assign _737 = f_chgmask1 == _1283;
    assign _742 = _737 | _741;
    assign _731 = _700[7:0];
    assign _729 = _700[15:8];
    assign _243 = pins_in;
    always @(posedge _277) begin
        if (_275)
            _304 <= _1283;
        else
            _304 <= _243;
    end
    always @(posedge _277) begin
        if (_275)
            _307 <= _1283;
        else
            _307 <= _304;
    end
    assign _730 = _307 ^ _729;
    assign _732 = _730 & _731;
    assign _734 = _732 == _1283;
    assign _700 = _299[287:176];
    assign f_valid1 = _700[111:111];
    assign _735 = f_valid1 & _734;
    assign _743 = _735 & _742;
    assign _816 = _743 & _815;
    assign _821 = _816 & _820;
    assign _860 = _821 & _859;
    assign _861 = f_in_eval & _860;
    assign _865 = _861 & _864;
    assign f_fire1 = _865 & _727;
    assign _1009 = f_fire1 ? _1274 : _1007;
    assign f_winner = f_fire0 ? _1395 : _1009;
    always @* begin
        case (f_winner)
        0:
            _5411 <= _5407;
        1:
            _5411 <= _5408;
        2:
            _5411 <= _5409;
        default:
            _5411 <= _5410;
        endcase
    end
    assign _5413 = _1393 ? _5412 : _5411;
    assign _5464 = _5413[0:0];
    assign _1392 = _351 == _1360;
    assign f_in_fetch = _284 == _1274;
    assign _1393 = f_in_fetch & _1392;
    assign _1394 = _1393 | _1191;
    assign _5465 = _1394 & _5464;
    assign _5474 = _5465 ? _1174 : _5472;
    assign _5476 = _1387 ? _1174 : _5474;
    assign _244 = _5476;
    always @(posedge _277) begin
        if (_275)
            _335 <= _1174;
        else
            _335 <= _244;
    end
    assign _1603 = _695[33:32];
    always @* begin
        case (_1603)
        0:
            _1604 <= _335;
        1:
            _1604 <= _338;
        2:
            _1604 <= _341;
        default:
            _1604 <= _341;
        endcase
    end
    assign _1602 = _695[49:34];
    assign _1605 = _1602 < _1604;
    assign _695 = _299[63:0];
    assign _1600 = _695[31:31];
    assign _1598 = ~ _1191;
    assign _1599 = f_in_eval & _1598;
    assign _1601 = _1599 & _1600;
    assign _1606 = _1601 & _1605;
    assign _1611 = _1606 & _1610;
    assign _1633 = _1611 | f_unexp_now;
    assign f_viol_now = _1633 | f_amb_now;
    assign _5482 = f_viol_now ? _5481 : _351;
    assign _5485 = _1191 ? _5484 : _5482;
    assign _5478 = _284 == _1275;
    assign _5486 = _5478 ? _5485 : _351;
    assign _5477 = _284 == _1274;
    assign _5489 = _5477 ? _5488 : _5486;
    assign _5491 = _1387 ? _1075 : _5489;
    assign _245 = _5491;
    always @(posedge _277) begin
        if (_275)
            _351 <= _1075;
        else
            _351 <= _245;
    end
    assign _5494 = _351 == _1360;
    assign _5495 = _5494 ? _253 : _289;
    assign _5492 = _284 == _1274;
    assign _5496 = _5492 ? _5495 : _289;
    assign _246 = _5496;
    always @(posedge _277) begin
        if (_275)
            _289 <= _1349;
        else
            _289 <= _246;
    end
    assign _299 = { _289,
                    _292,
                    _295,
                    _298 };
    assign _300 = _299[175:64];
    assign f_valid0 = _300[111:111];
    assign _314 = f_valid0 & _313;
    assign _331 = _314 & _330;
    assign _580 = _331 & _579;
    assign _640 = _580 & _639;
    assign _684 = _640 & _683;
    assign f_in_eval = _284 == _1275;
    assign _685 = f_in_eval & _684;
    assign _694 = _685 & _693;
    assign f_fire0 = _694 & _727;
    assign _1095 = f_fire0 | f_fire1;
    assign _1096 = _1095 | f_fire2;
    assign _1191 = _1096 | f_fire3;
    assign _5728 = _1191 ? _5727 : _5725;
    assign _5713 = _284 == _1333;
    assign _5715 = _5713 ? _1395 : _284;
    assign _5711 = _284 == _1275;
    assign _5729 = _5711 ? _5728 : _5715;
    assign _5710 = _284 == _1274;
    assign _5732 = _5710 ? _5731 : _5729;
    assign _5499 = _1261[1:1];
    assign _5498 = _2796 == _2879;
    assign _5500 = _5498 ? _5499 : _1067;
    assign _5501 = _2794 ? _5500 : _1067;
    assign _247 = _5501;
    always @(posedge _277) begin
        if (_275)
            _1390 <= _1067;
        else
            _1390 <= _247;
    end
    assign _5734 = _1390 ? _1395 : _5732;
    assign _5508 = _5507 ? _1261 : _5504;
    assign _5509 = _2867 ? _5508 : _5504;
    assign _248 = _5509;
    always @(posedge _277) begin
        if (_275)
            _5504 <= _1283;
        else
            _5504 <= _248;
    end
    assign _5516 = _5515 ? _1261 : _5512;
    assign _5517 = _2867 ? _5516 : _5512;
    assign _249 = _5517;
    always @(posedge _277) begin
        if (_275)
            _5512 <= _1283;
        else
            _5512 <= _249;
    end
    assign _5524 = _5523 ? _1261 : _5520;
    assign _5525 = _2867 ? _5524 : _5520;
    assign _250 = _5525;
    always @(posedge _277) begin
        if (_275)
            _5520 <= _1283;
        else
            _5520 <= _250;
    end
    assign _5532 = _5531 ? _1261 : _5528;
    assign _5533 = _2867 ? _5532 : _5528;
    assign _251 = _5533;
    always @(posedge _277) begin
        if (_275)
            _5528 <= _1283;
        else
            _5528 <= _251;
    end
    assign _5699 = { _5528,
                     _5520,
                     _5512,
                     _5504 };
    assign _5697 = 32'b11111111111111111111111111111111;
    assign _5648 = 32'b11101101101110001000001100100000;
    assign _5646 = _5640[31:1];
    assign _5647 = { _1067,
                     _5646 };
    assign _5649 = _5647 ^ _5648;
    assign _5643 = _5640[31:1];
    assign _5644 = { _1067,
                     _5643 };
    assign _5636 = _5630[31:1];
    assign _5637 = { _1067,
                     _5636 };
    assign _5639 = _5637 ^ _5648;
    assign _5633 = _5630[31:1];
    assign _5634 = { _1067,
                     _5633 };
    assign _5626 = _5620[31:1];
    assign _5627 = { _1067,
                     _5626 };
    assign _5629 = _5627 ^ _5648;
    assign _5623 = _5620[31:1];
    assign _5624 = { _1067,
                     _5623 };
    assign _5616 = _5610[31:1];
    assign _5617 = { _1067,
                     _5616 };
    assign _5619 = _5617 ^ _5648;
    assign _5613 = _5610[31:1];
    assign _5614 = { _1067,
                     _5613 };
    assign _5606 = _5600[31:1];
    assign _5607 = { _1067,
                     _5606 };
    assign _5609 = _5607 ^ _5648;
    assign _5603 = _5600[31:1];
    assign _5604 = { _1067,
                     _5603 };
    assign _5596 = _5590[31:1];
    assign _5597 = { _1067,
                     _5596 };
    assign _5599 = _5597 ^ _5648;
    assign _5593 = _5590[31:1];
    assign _5594 = { _1067,
                     _5593 };
    assign _5586 = _5580[31:1];
    assign _5587 = { _1067,
                     _5586 };
    assign _5589 = _5587 ^ _5648;
    assign _5583 = _5580[31:1];
    assign _5584 = { _1067,
                     _5583 };
    assign _5576 = _5570[31:1];
    assign _5577 = { _1067,
                     _5576 };
    assign _5579 = _5577 ^ _5648;
    assign _5573 = _5570[31:1];
    assign _5574 = { _1067,
                     _5573 };
    assign _5567 = _253[127:120];
    assign _5566 = _253[119:112];
    assign _5565 = _253[111:104];
    assign _5564 = _253[103:96];
    assign _5563 = _253[95:88];
    assign _5562 = _253[87:80];
    assign _5561 = _253[79:72];
    assign _5560 = _253[71:64];
    assign _5559 = _253[63:56];
    assign _5558 = _253[55:48];
    assign _5557 = _253[47:40];
    assign _5556 = _253[39:32];
    assign _5555 = _253[31:24];
    assign _5554 = _253[23:16];
    assign _5553 = _253[15:8];
    assign _253 = ram_rec_rdata;
    assign _5552 = _253[7:0];
    assign _5549 = 13'b0000000000001;
    assign _5550 = f_sw_cnt - _5549;
    assign _5551 = _5550[3:0];
    always @* begin
        case (_5551)
        0:
            _5568 <= _5552;
        1:
            _5568 <= _5553;
        2:
            _5568 <= _5554;
        3:
            _5568 <= _5555;
        4:
            _5568 <= _5556;
        5:
            _5568 <= _5557;
        6:
            _5568 <= _5558;
        7:
            _5568 <= _5559;
        8:
            _5568 <= _5560;
        9:
            _5568 <= _5561;
        10:
            _5568 <= _5562;
        11:
            _5568 <= _5563;
        12:
            _5568 <= _5564;
        13:
            _5568 <= _5565;
        14:
            _5568 <= _5566;
        default:
            _5568 <= _5567;
        endcase
    end
    assign _5569 = { _2980,
                     _5568 };
    assign _5546 = f_sw_cnt == _1082;
    assign _5547 = ~ _5546;
    assign _5651 = _5547 ? _5650 : _5544;
    assign _5544 = _5539 ? _5697 : _5542;
    assign _5652 = f_sweeping ? _5651 : _5544;
    assign _254 = _5652;
    always @(posedge _277) begin
        if (_275)
            _5542 <= _5697;
        else
            _5542 <= _254;
    end
    assign _5570 = _5542 ^ _5569;
    assign _5571 = _5570[0:0];
    assign _5580 = _5571 ? _5579 : _5574;
    assign _5581 = _5580[0:0];
    assign _5590 = _5581 ? _5589 : _5584;
    assign _5591 = _5590[0:0];
    assign _5600 = _5591 ? _5599 : _5594;
    assign _5601 = _5600[0:0];
    assign _5610 = _5601 ? _5609 : _5604;
    assign _5611 = _5610[0:0];
    assign _5620 = _5611 ? _5619 : _5614;
    assign _5621 = _5620[0:0];
    assign _5630 = _5621 ? _5629 : _5624;
    assign _5631 = _5630[0:0];
    assign _5640 = _5631 ? _5639 : _5634;
    assign _5641 = _5640[0:0];
    assign _5650 = _5641 ? _5649 : _5644;
    assign _5698 = _5650 ^ _5697;
    assign f_sw_match = _5698 == _5699;
    assign _5701 = f_sw_last ? f_sw_match : _5696;
    assign _5703 = _5684 ? _1067 : _5701;
    assign _1358 = ~ f_sweeping;
    assign _1357 = _1356 & _1311;
    assign f_store_we = _1357 & _1358;
    assign _5692 = f_store_we | _5682;
    assign _5694 = _5692 ? _1067 : f_image_valid;
    assign _5696 = _5539 ? _1067 : _5694;
    assign _5685 = 13'b1000000000000;
    assign _5656 = f_sw_cnt + _5549;
    assign _5654 = _5539 ? _1082 : f_sw_cnt;
    assign _5657 = f_sweeping ? _5656 : _5654;
    assign _255 = _5657;
    always @(posedge _277) begin
        if (_275)
            f_sw_cnt <= _1082;
        else
            f_sw_cnt <= _255;
    end
    assign f_sw_last = f_sw_cnt == _5685;
    assign _5688 = f_sw_last ? _1067 : _5678;
    assign _5505 = _1331[3:0];
    assign _5507 = _5505 == _2989;
    assign _5660 = _5507 ? _2856 : _1067;
    assign _5514 = 4'b1001;
    assign _5513 = _1331[3:0];
    assign _5515 = _5513 == _5514;
    assign _5662 = _5515 ? _2856 : _5660;
    assign _5522 = 4'b1010;
    assign _5521 = _1331[3:0];
    assign _5523 = _5521 == _5522;
    assign _5664 = _5523 ? _2856 : _5662;
    assign _5530 = 4'b1011;
    assign _5529 = _1331[3:0];
    assign _5531 = _5529 == _5530;
    assign _5666 = _5531 ? _2856 : _5664;
    assign _2866 = _1331[4:4];
    assign _2863 = _1331[5:5];
    assign _2864 = ~ _2863;
    assign _2861 = _1245 == _1075;
    assign _2862 = _1244 & _2861;
    assign _2865 = _2862 & _2864;
    assign _2867 = _2865 & _2866;
    assign _5667 = _2867 ? _5666 : _1067;
    assign _256 = _5667;
    always @(posedge _277) begin
        if (_275)
            _5682 <= _1067;
        else
            _5682 <= _256;
    end
    assign _1368 = 4'b1111;
    assign _1367 = _1331[3:0];
    assign _1369 = _1367 == _1368;
    assign _5670 = _1369 ? _2856 : _1067;
    assign _1346 = _1245 == _2206;
    assign _1347 = _1244 & _1346;
    assign _5671 = _1347 ? _5670 : _1067;
    assign _257 = _5671;
    always @(posedge _277) begin
        if (_275)
            _1356 <= _1067;
        else
            _1356 <= _257;
    end
    assign _5679 = _1383 | _1356;
    assign _5683 = _5679 | _5682;
    assign _5684 = f_sweeping & _5683;
    assign _5690 = _5684 ? _1067 : _5688;
    assign _5538 = ~ f_sweeping;
    assign _5674 = _1261[4:4];
    assign _5673 = _2796 == _2879;
    assign _5675 = _5673 ? _5674 : _1067;
    assign _5676 = _2794 ? _5675 : _1067;
    assign _258 = _5676;
    always @(posedge _277) begin
        if (_275)
            _5536 <= _1067;
        else
            _5536 <= _258;
    end
    assign _5537 = _5536 & _1311;
    assign _5539 = _5537 & _5538;
    assign _5678 = _5539 ? _2856 : f_sweeping;
    assign _5691 = f_sweeping ? _5690 : _5678;
    assign _259 = _5691;
    always @(posedge _277) begin
        if (_275)
            f_sweeping <= _1067;
        else
            f_sweeping <= _259;
    end
    assign _5704 = f_sweeping ? _5703 : _5696;
    assign _260 = _5704;
    always @(posedge _277) begin
        if (_275)
            f_image_valid <= _1067;
        else
            f_image_valid <= _260;
    end
    assign _5707 = _1261[0:0];
    assign _2796 = _1331[3:0];
    assign _5706 = _2796 == _2879;
    assign _5708 = _5706 ? _5707 : _1067;
    assign _2792 = _1331[4:4];
    assign _2793 = ~ _2792;
    assign _2789 = _1331[5:5];
    assign _2790 = ~ _2789;
    assign _2787 = _1245 == _1075;
    assign _1243 = ~ _1242;
    assign _1238 = _1232 & _1237;
    assign _1244 = _1238 & _1243;
    assign _2788 = _1244 & _2787;
    assign _2791 = _2788 & _2790;
    assign _2794 = _2791 & _2793;
    assign _5709 = _2794 ? _5708 : _1067;
    assign _261 = _5709;
    always @(posedge _277) begin
        if (_275)
            _1383 <= _1067;
        else
            _1383 <= _261;
    end
    assign _1387 = _1383 & f_image_valid;
    assign _5736 = _1387 ? _1274 : _5734;
    assign _262 = _5736;
    always @(posedge _277) begin
        if (_275)
            _284 <= _1395;
        else
            _284 <= _262;
    end
    assign _1311 = _284 == _1395;
    assign _1593 = ~ _1311;
    assign _263 = _1593;
    assign _5800 = { _263,
                     _101,
                     _99,
                     _91,
                     _5798,
                     _5799,
                     _88,
                     _87 };
    assign _5797 = _1331[3:0];
    always @* begin
        case (_5797)
        0:
            _5818 <= _5800;
        1:
            _5818 <= _5802;
        2:
            _5818 <= _5804;
        3:
            _5818 <= _5806;
        4:
            _5818 <= _1461;
        5:
            _5818 <= _606;
        6:
            _5818 <= _5807;
        7:
            _5818 <= _5809;
        8:
            _5818 <= _5810;
        9:
            _5818 <= _5811;
        10:
            _5818 <= _5812;
        11:
            _5818 <= _5813;
        12:
            _5818 <= _5814;
        13:
            _5818 <= _5815;
        14:
            _5818 <= _1283;
        default:
            _5818 <= _1283;
        endcase
    end
    assign _5796 = _1331[4:4];
    assign _5835 = _5796 ? _5834 : _5818;
    assign _5755 = _1331[15:3];
    assign _5757 = { _5755,
                     _1075 };
    assign _5754 = _1331 + _5470;
    assign _5749 = _1331[2:0];
    assign _5751 = _5749 == _2230;
    assign _5748 = _1245 == _2218;
    assign _5752 = _5748 & _5751;
    assign _5758 = _5752 ? _5757 : _5754;
    assign _5744 = _1331[15:8];
    assign _5745 = { _5744,
                     _1261 };
    assign _5741 = _1331[7:0];
    assign _5742 = { _1261,
                     _5741 };
    assign _5740 = _1235 == _1274;
    assign _5743 = _5740 ? _5742 : _1331;
    assign _5738 = _1235 == _1275;
    assign _5746 = _5738 ? _5745 : _5743;
    assign _5759 = _1237 ? _5758 : _5746;
    assign _5760 = _1232 ? _5759 : _1331;
    assign _264 = _5760;
    always @(posedge _277) begin
        if (_275)
            _1331 <= _1174;
        else
            _1331 <= _264;
    end
    assign _5795 = _1331[5:5];
    assign _5844 = _5795 ? _5843 : _5835;
    assign _1245 = _1241[2:0];
    always @* begin
        case (_1245)
        0:
            _5867 <= _5844;
        1:
            _5867 <= _1283;
        2:
            _5867 <= _5851;
        3:
            _5867 <= _5861;
        4:
            _5867 <= _1283;
        5:
            _5867 <= _5864;
        6:
            _5867 <= _1283;
        default:
            _5867 <= _1283;
        endcase
    end
    assign _266 = mosi;
    always @(posedge _277) begin
        if (_275)
            _1257 <= _1067;
        else
            _1257 <= _266;
    end
    always @(posedge _277) begin
        if (_275)
            _1260 <= _1067;
        else
            _1260 <= _1257;
    end
    assign _5761 = _1261[6:0];
    assign _5762 = _1226 ? _5761 : _1254;
    assign _267 = _5762;
    always @(posedge _277) begin
        if (_275)
            _1254 <= _1270;
        else
            _1254 <= _267;
    end
    assign _1261 = { _1254,
                     _1260 };
    assign _5768 = _1235 == _1395;
    assign _5769 = _5768 ? _1261 : _1241;
    assign _5770 = _1232 ? _5769 : _1241;
    assign _5772 = _5766 ? _1283 : _5770;
    assign _268 = _5772;
    always @(posedge _277) begin
        if (_275)
            _1241 <= _1283;
        else
            _1241 <= _268;
    end
    assign _1242 = _1241[7:7];
    assign _5777 = _1235 + _1274;
    assign _5774 = _1235 == _1333;
    assign _5775 = ~ _5774;
    assign _5778 = _5775 ? _5777 : _1235;
    assign _1231 = _1229 == _2242;
    assign _1232 = _1226 & _1231;
    assign _5779 = _1232 ? _5778 : _1235;
    assign _5781 = _5766 ? _1395 : _5779;
    assign _269 = _5781;
    always @(posedge _277) begin
        if (_275)
            _1235 <= _1395;
        else
            _1235 <= _269;
    end
    assign _1237 = _1235 == _1333;
    assign _5793 = _1237 & _1242;
    assign _5868 = _5793 ? _5867 : _1283;
    assign _5790 = _5789[6:0];
    assign _5792 = { _5790,
                     _1067 };
    assign _5783 = _1229 + _2206;
    assign _1225 = ~ _1224;
    assign _1221 = _1214 & _1220;
    assign _1226 = _1221 & _1225;
    assign _5784 = _1226 ? _5783 : _1229;
    assign _5786 = _5766 ? _1075 : _5784;
    assign _270 = _5786;
    always @(posedge _277) begin
        if (_275)
            _1229 <= _1075;
        else
            _1229 <= _270;
    end
    assign _2983 = _1229 == _1075;
    assign _5869 = _2983 ? _5868 : _5792;
    always @(posedge _277) begin
        if (_275)
            _1224 <= _1067;
        else
            _1224 <= _1220;
    end
    assign _272 = sck;
    always @(posedge _277) begin
        if (_275)
            _1217 <= _1067;
        else
            _1217 <= _272;
    end
    always @(posedge _277) begin
        if (_275)
            _1220 <= _1067;
        else
            _1220 <= _1217;
    end
    assign _2976 = ~ _1220;
    assign _2977 = _1214 & _2976;
    assign _2978 = _2977 & _1224;
    assign _5870 = _2978 ? _5869 : _5789;
    assign _5765 = ~ _1213;
    always @(posedge _277) begin
        if (_275)
            _5764 <= vdd;
        else
            _5764 <= _1213;
    end
    assign _5766 = _5764 & _5765;
    assign _5874 = _5766 ? _5873 : _5870;
    assign _273 = _5874;
    always @(posedge _277) begin
        if (_275)
            _5789 <= _1283;
        else
            _5789 <= _273;
    end
    assign _5875 = _5789[7:7];
    assign vdd = 1'b1;
    assign _275 = clear;
    assign _277 = clock;
    assign _279 = cs_n;
    always @(posedge _277) begin
        if (_275)
            _1211 <= vdd;
        else
            _1211 <= _279;
    end
    always @(posedge _277) begin
        if (_275)
            _1213 <= vdd;
        else
            _1213 <= _1211;
    end
    assign _1214 = ~ _1213;
    assign _5876 = _1214 & _5875;
    assign miso = _5876;
    assign irq = _1666;
    assign viol = _1637;
    assign entry = f_in_fetch;
    assign dbg = _1632;
    assign pins_out = _1580;
    assign pins_oe = _1554;
    assign ram_rec_addr = _1380;
    assign ram_rec_re = _1363;
    assign ram_rec_we = f_store_we;
    assign ram_rec_wdata = _1350;
    assign ram_cov_addr = _1344;
    assign ram_cov_re = _1325;
    assign ram_cov_we = _1322;
    assign ram_cov_wdata = _1306;

endmodule
