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
    wire _5876;
    wire _5875;
    wire [7:0] _5877;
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
    wire [7:0] _5868;
    wire [7:0] _5862;
    wire [7:0] _5861;
    wire [7:0] _5860;
    wire [7:0] _5859;
    wire [7:0] _5858;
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
    wire [7:0] _5857;
    wire [2:0] _5856;
    reg [7:0] _5863;
    wire [7:0] _5865;
    wire [7:0] _5854;
    wire [7:0] _5853;
    wire [7:0] _5852;
    wire [31:0] _45;
    wire _2247;
    wire _2248;
    wire [31:0] _2250;
    wire [31:0] _46;
    wire [7:0] _5851;
    wire [1:0] _5850;
    reg [7:0] _5855;
    wire [7:0] _5845;
    wire [7:0] _5844;
    wire [7:0] _5843;
    wire [7:0] _5842;
    wire [7:0] _2489;
    wire [7:0] _2490;
    wire _2486;
    wire _2487;
    wire _2479;
    wire _2476;
    wire _2477;
    wire _2473;
    wire _2470;
    wire _2471;
    wire _2472;
    wire _2474;
    wire _2478;
    wire _2480;
    wire _2466;
    wire _2481;
    wire _2488;
    wire [7:0] _2491;
    wire [7:0] _2493;
    wire [7:0] _47;
    reg [7:0] _2484;
    wire [7:0] _2736;
    wire _2732;
    wire _2733;
    wire _2725;
    wire _2722;
    wire _2723;
    wire _2719;
    wire _2716;
    wire _2717;
    wire _2718;
    wire _2720;
    wire _2724;
    wire _2726;
    wire _2465;
    wire _2711;
    wire _2712;
    wire _2727;
    wire _2734;
    wire [7:0] _2737;
    wire [7:0] _2739;
    wire [7:0] _48;
    reg [7:0] _2730;
    wire [7:0] _2775;
    wire _2771;
    wire _2772;
    wire _2765;
    wire _2766;
    wire _2773;
    wire [7:0] _2776;
    wire [7:0] _2778;
    wire [7:0] _49;
    reg [7:0] _2769;
    wire [7:0] _2788;
    wire _2784;
    wire _2785;
    wire _2786;
    wire [7:0] _2789;
    wire [7:0] _2791;
    wire [7:0] _50;
    reg [7:0] _2782;
    wire [7:0] _2820;
    wire _2816;
    wire _2817;
    wire _2818;
    wire [7:0] _2821;
    wire _2805;
    wire _2804;
    wire _2806;
    wire _2807;
    wire _51;
    reg _2253;
    wire [7:0] _2823;
    wire [7:0] _52;
    reg [7:0] _2814;
    wire [39:0] _2824;
    wire [39:0] _53;
    wire [7:0] _5841;
    wire [2:0] _5840;
    reg [7:0] _5847;
    wire [7:0] _5835;
    wire [4:0] _5832;
    wire _5830;
    wire [7:0] _5833;
    wire [7:0] _5829;
    wire [7:0] _5828;
    wire [7:0] _5827;
    wire _2862;
    wire _2840;
    wire _2858;
    wire _2863;
    wire _2865;
    wire _54;
    reg _2861;
    wire _55;
    wire _56;
    wire _57;
    wire [7:0] _5825;
    wire [3:0] _2875;
    wire [3:0] _2874;
    wire _2876;
    wire [7:0] _2877;
    wire [7:0] _2878;
    wire [7:0] _58;
    reg [7:0] _1464;
    wire [3:0] _2880;
    wire [3:0] _2879;
    wire _2881;
    wire [7:0] _2882;
    wire [7:0] _2883;
    wire [7:0] _59;
    reg [7:0] _1467;
    wire [3:0] _2885;
    wire [3:0] _2884;
    wire _2886;
    wire [7:0] _2887;
    wire [7:0] _2888;
    wire [7:0] _60;
    reg [7:0] _1470;
    wire [3:0] _5823;
    reg [7:0] _5838;
    wire [7:0] _5819;
    wire [2:0] _2928;
    wire [2:0] _2910;
    wire [2:0] _2911;
    wire [2:0] _2929;
    wire [2:0] _2931;
    wire [2:0] _2933;
    wire [2:0] _61;
    reg [2:0] _2907;
    wire [7:0] _2980;
    wire [2:0] _2973;
    wire [2:0] _2955;
    wire [2:0] _2956;
    wire [2:0] _2974;
    wire [2:0] _2976;
    wire [2:0] _2978;
    wire [2:0] _62;
    reg [2:0] _2952;
    wire [7:0] _2979;
    wire [15:0] _2981;
    wire [15:0] _63;
    wire [7:0] _5818;
    wire [7:0] _5817;
    wire [7:0] _5816;
    wire [23:0] _2986;
    wire [23:0] _2998;
    wire [3:0] _2995;
    wire [3:0] _2994;
    wire _2996;
    wire _2992;
    wire _2990;
    wire _2993;
    wire _2997;
    wire [23:0] _2999;
    wire [23:0] _3000;
    wire [23:0] _3001;
    wire [23:0] _64;
    reg [23:0] _2987;
    wire [7:0] _5815;
    wire [31:0] _3002;
    wire [31:0] _3003;
    wire [31:0] _65;
    reg [31:0] ts_reg;
    wire [31:0] _66;
    wire [7:0] _5814;
    wire [5:0] _67;
    wire [7:0] _5813;
    wire [2:0] _3069;
    wire [2:0] _3071;
    wire [2:0] _68;
    reg [2:0] _3068;
    wire [2:0] _69;
    wire _3064;
    wire [2:0] _3054;
    wire [2:0] _3051;
    wire [2:0] _3055;
    wire [2:0] _3048;
    wire [2:0] _3056;
    wire _3042;
    wire _3036;
    wire _3037;
    wire _3038;
    wire _3043;
    wire _3032;
    wire _3033;
    wire _3028;
    wire _3030;
    wire _3079;
    wire _3081;
    wire [1:0] _3083;
    wire _3076;
    wire _3078;
    wire [1:0] _3085;
    wire [1:0] _3086;
    wire [1:0] _70;
    reg [1:0] _3024;
    wire _3025;
    wire _3027;
    wire _3031;
    wire _3034;
    wire _71;
    reg _1267;
    wire _3018;
    wire _3017;
    wire _3019;
    wire _3015;
    wire _3012;
    wire _3007;
    wire _3008;
    wire _3009;
    wire _3010;
    wire _3013;
    wire [1:0] _1333;
    wire [1:0] _1332;
    wire _1334;
    wire _3089;
    wire _1247;
    wire _1248;
    wire _3090;
    wire _72;
    reg _1309;
    wire _3014;
    wire _3016;
    wire _3020;
    wire _3004;
    wire _3005;
    wire _3021;
    wire _3035;
    wire _3044;
    wire [2:0] _3057;
    wire _3059;
    wire _3060;
    wire _3065;
    wire _3097;
    wire _3093;
    wire _3092;
    wire _3094;
    wire _3095;
    wire _73;
    reg _2827;
    wire _3099;
    wire _74;
    reg _3063;
    wire _75;
    wire _76;
    wire [7:0] _77;
    reg [7:0] _1207;
    wire [7:0] _1204;
    wire _2809;
    wire _2810;
    wire _3100;
    wire _3101;
    wire _78;
    reg _1199;
    wire _1195;
    wire _1196;
    wire _2808;
    wire _2811;
    wire _3103;
    wire _3105;
    wire _79;
    reg _1630;
    wire _80;
    wire _2779;
    wire _3110;
    wire _3112;
    wire _81;
    reg _3108;
    wire _82;
    wire _3116;
    wire _2763;
    wire _2756;
    wire _2764;
    wire _2709;
    wire _2705;
    wire _2710;
    wire _3113;
    wire _83;
    wire _3114;
    wire _3115;
    wire _3117;
    wire _3119;
    wire _3121;
    wire _84;
    reg _1627;
    wire _85;
    wire [7:0] _5811;
    wire [3:0] _3122;
    wire _3123;
    wire [7:0] _3124;
    wire [7:0] _3125;
    wire [7:0] _86;
    reg [7:0] _1461;
    wire [7:0] _5810;
    wire [7:0] _5808;
    wire [7:0] _5806;
    wire _87;
    wire _88;
    wire _89;
    wire _5803;
    wire _90;
    wire _5802;
    wire _1591;
    wire _1592;
    wire _91;
    wire _3134;
    wire _3135;
    wire _3137;
    wire _3128;
    wire _3127;
    wire _3129;
    wire _3130;
    wire _92;
    reg _3133;
    wire _3139;
    wire _3141;
    wire _93;
    reg _1665;
    wire [3:0] _3161;
    wire [3:0] _3159;
    wire [3:0] _3162;
    wire _2190;
    wire [2:0] _3147;
    wire _3149;
    wire _3145;
    wire _3146;
    wire _3150;
    wire _3153;
    wire _94;
    reg _2189;
    wire _2191;
    wire _1882;
    wire _1883;
    reg _3156;
    wire _95;
    wire _1884;
    wire _3157;
    wire [3:0] _3163;
    reg [3:0] _3166;
    wire [3:0] _96;
    wire _1659;
    wire _1660;
    wire [4:0] _3170;
    wire [3:0] _3168;
    wire [3:0] _3167;
    wire _3169;
    wire [4:0] _3171;
    wire [4:0] _3172;
    wire [4:0] _97;
    reg [4:0] _1652;
    wire [5:0] _1653;
    wire _1654;
    wire _1655;
    wire _1649;
    wire _1656;
    wire [5:0] _1639;
    wire [4:0] _3177;
    wire _3176;
    wire [5:0] _3178;
    wire [3:0] _3174;
    wire [3:0] _3173;
    wire _3175;
    wire [5:0] _3179;
    wire [5:0] _3180;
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
    wire _3186;
    wire _3188;
    wire _3184;
    wire _3190;
    wire _3191;
    wire _3192;
    wire _3182;
    wire _3193;
    wire _3195;
    wire _100;
    reg _1596;
    wire _101;
    wire [1:0] _5735;
    wire [1:0] _5731;
    wire _5722;
    wire [1:0] _5724;
    wire _5721;
    wire [1:0] _5726;
    wire _5720;
    wire [1:0] _5728;
    wire [1:0] _5729;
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
    wire [2:0] _5492;
    wire [5:0] _3201;
    wire _3200;
    wire [5:0] _3202;
    wire [5:0] _3203;
    wire [5:0] _102;
    reg [5:0] _3198;
    wire [5:0] _3228;
    wire [5:0] _3209;
    wire [3:0] _3207;
    wire _3208;
    wire [5:0] _3210;
    wire [5:0] _3211;
    wire [5:0] _103;
    reg [5:0] _3206;
    wire [5:0] _3215;
    wire [5:0] _104;
    reg [5:0] _3214;
    wire _3218;
    wire [5:0] _3219;
    wire [5:0] _3220;
    wire [5:0] _3229;
    wire _3216;
    wire [5:0] _3230;
    wire [5:0] _3231;
    wire [5:0] _105;
    reg [5:0] _1203;
    wire [5:0] _3224;
    wire [5:0] _3223;
    wire [5:0] _3222;
    wire [5:0] _3221;
    reg [5:0] _3225;
    wire _3226;
    wire _3227;
    wire [2:0] _5488;
    wire _5483;
    wire [2:0] _5485;
    wire [7:0] _1614;
    wire _1616;
    wire _1617;
    wire _1612;
    wire _1613;
    wire f_unexp_now;
    wire _3235;
    wire _3236;
    wire _3238;
    wire _3239;
    wire _3234;
    wire _3232;
    wire _3240;
    wire _106;
    reg _1609;
    wire _1610;
    wire [15:0] _5474;
    wire [15:0] _5475;
    wire _5471;
    wire _5472;
    wire _5473;
    wire [15:0] _5476;
    wire [2:0] _5416;
    wire [2:0] _5414;
    wire [2:0] _5413;
    wire [2:0] _5412;
    wire [2:0] _5411;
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
    wire [7:0] _3245;
    wire [7:0] _3246;
    wire _3242;
    wire [7:0] _3244;
    wire _3241;
    wire [7:0] _3247;
    wire [7:0] _3249;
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
    wire [1:0] _3250;
    wire [1:0] _3251;
    wire [1:0] _108;
    reg [1:0] _643;
    wire _645;
    wire _822;
    wire _859;
    wire _819;
    wire _3255;
    wire _3253;
    wire _3256;
    wire _3258;
    wire _3260;
    wire _109;
    reg _636;
    wire [15:0] _3275;
    wire [15:0] _3283;
    wire _3285;
    wire _3262;
    wire _3286;
    wire _3288;
    wire _3289;
    wire _3290;
    wire _3291;
    wire _3293;
    wire _3295;
    wire _110;
    reg _633;
    wire _3303;
    wire _3304;
    wire [4:0] _3299;
    wire _3301;
    wire _3296;
    wire _3298;
    wire _3302;
    wire _3305;
    wire [7:0] _3306;
    wire [7:0] _3307;
    wire [7:0] _111;
    reg [7:0] _3281;
    wire _3315;
    wire _3316;
    wire [4:0] _3311;
    wire _3313;
    wire _3308;
    wire _3310;
    wire _3314;
    wire _3317;
    wire [7:0] _3318;
    wire [7:0] _3319;
    wire [7:0] _112;
    reg [7:0] _3278;
    wire [15:0] _3282;
    wire _3327;
    wire _3328;
    wire [4:0] _3323;
    wire _3325;
    wire _3320;
    wire _3322;
    wire _3326;
    wire _3329;
    wire [7:0] _3330;
    wire [7:0] _3331;
    wire [7:0] _113;
    reg [7:0] _3273;
    wire _3339;
    wire _3340;
    wire [4:0] _3335;
    wire _3337;
    wire _3332;
    wire _3334;
    wire _3338;
    wire _3341;
    wire [7:0] _3342;
    wire [7:0] _3343;
    wire [7:0] _114;
    reg [7:0] _3270;
    wire [15:0] _3274;
    wire [15:0] _3382;
    wire [15:0] _3383;
    wire [15:0] _3384;
    wire _3386;
    wire _3357;
    wire _3358;
    wire _3360;
    wire _3361;
    wire _3362;
    wire _3363;
    wire _3365;
    wire _115;
    reg g_crc_bad;
    wire _3359;
    wire _3376;
    wire [5:0] _3374;
    wire _3375;
    wire _3377;
    wire _3378;
    wire _3379;
    wire _3380;
    wire _3381;
    wire _3369;
    wire _3367;
    wire _3366;
    wire _3368;
    wire _3370;
    wire _116;
    reg g_resid_chk;
    wire _3387;
    wire _3389;
    wire _3391;
    wire _117;
    reg _630;
    wire _3395;
    wire _3393;
    wire _3396;
    wire _3398;
    wire _3400;
    wire _118;
    reg _622;
    wire [15:0] _3415;
    wire [15:0] _3423;
    wire _3425;
    wire _3402;
    wire _3426;
    wire _3428;
    wire _3429;
    wire _3430;
    wire _3431;
    wire _3433;
    wire _3435;
    wire _119;
    reg _619;
    wire _3443;
    wire _3444;
    wire [4:0] _3439;
    wire _3441;
    wire _3436;
    wire _3438;
    wire _3442;
    wire _3445;
    wire [7:0] _3446;
    wire [7:0] _3447;
    wire [7:0] _120;
    reg [7:0] _3421;
    wire _3455;
    wire _3456;
    wire [4:0] _3451;
    wire _3453;
    wire _3448;
    wire _3450;
    wire _3454;
    wire _3457;
    wire [7:0] _3458;
    wire [7:0] _3459;
    wire [7:0] _121;
    reg [7:0] _3418;
    wire [15:0] _3422;
    wire _3467;
    wire _3468;
    wire [4:0] _3463;
    wire _3465;
    wire _3460;
    wire _3462;
    wire _3466;
    wire _3469;
    wire [7:0] _3470;
    wire [7:0] _3471;
    wire [7:0] _122;
    reg [7:0] _3413;
    wire _3479;
    wire _3480;
    wire [4:0] _3475;
    wire _3477;
    wire _3472;
    wire _3474;
    wire _3478;
    wire _3481;
    wire [7:0] _3482;
    wire [7:0] _3483;
    wire [7:0] _123;
    reg [7:0] _3410;
    wire [15:0] _3414;
    wire [15:0] _3522;
    wire [15:0] _3523;
    wire [15:0] _3524;
    wire _3526;
    wire _3497;
    wire _3498;
    wire _3500;
    wire _3501;
    wire _3502;
    wire _3503;
    wire _3505;
    wire _124;
    reg g_crc_bad_0;
    wire _3499;
    wire _3516;
    wire _3515;
    wire _3517;
    wire _3518;
    wire _3519;
    wire _3520;
    wire _3521;
    wire _3509;
    wire _3507;
    wire _3506;
    wire _3508;
    wire _3510;
    wire _125;
    reg g_resid_chk_0;
    wire _3527;
    wire _3529;
    wire _3531;
    wire _126;
    reg _616;
    wire [3:0] _3532;
    wire _3533;
    wire [7:0] _3534;
    wire [7:0] _3535;
    wire [7:0] _127;
    reg [7:0] _606;
    wire [6:0] _607;
    wire [6:0] _603;
    wire _608;
    wire [15:0] _600;
    wire _3540;
    wire _3539;
    wire _3541;
    wire _3538;
    wire _3542;
    wire _3537;
    wire _3543;
    wire [14:0] _3536;
    wire [15:0] _3544;
    wire [15:0] _128;
    reg [15:0] _601;
    wire _602;
    wire [5:0] _597;
    wire [5:0] _3563;
    wire [5:0] _3561;
    wire [5:0] _3564;
    wire _1679;
    wire _1680;
    wire _3546;
    wire _3142;
    wire _3143;
    wire _3547;
    wire _3550;
    wire _129;
    reg _1677;
    wire _1681;
    wire _1667;
    wire _3557;
    wire _3553;
    wire _3551;
    wire _3552;
    wire _3554;
    wire _3558;
    wire f_rx_push;
    wire _1668;
    wire _3559;
    wire [5:0] _3565;
    reg [5:0] _3568;
    wire [5:0] _131;
    wire _598;
    wire _594;
    wire [6:0] _5227;
    wire [7:0] _5228;
    wire _5225;
    wire _5224;
    wire _5223;
    wire _5222;
    wire _5221;
    wire _5220;
    wire _5219;
    wire _5218;
    wire [7:0] _5226;
    wire [5:0] _5210;
    wire [5:0] _5208;
    wire [5:0] _5211;
    wire _2464;
    wire _3594;
    wire _3591;
    wire _3574;
    wire _132;
    reg _3041;
    wire _3592;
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
    reg _2460;
    wire _2421;
    wire [5:0] _2408;
    wire _2413;
    wire _2414;
    wire [9:0] _2404;
    wire _2406;
    wire _2407;
    wire _2415;
    wire _5193;
    wire _5194;
    wire [1:0] _5197;
    wire _5186;
    wire _5187;
    wire _5188;
    wire _5189;
    wire [1:0] _5191;
    wire [2:0] _5172;
    wire [2:0] _5169;
    wire _5165;
    wire _5163;
    wire _5164;
    wire _5166;
    wire [2:0] _5170;
    wire _5161;
    wire [2:0] _5173;
    wire _5174;
    wire [2:0] _5155;
    wire _5151;
    wire _5149;
    wire _5150;
    wire _5152;
    wire [2:0] _5156;
    wire _5147;
    wire [2:0] _5158;
    wire _5159;
    wire _5175;
    wire _5176;
    wire _5177;
    wire _5143;
    wire _5141;
    wire _5144;
    wire [15:0] _5136;
    wire _5137;
    wire _5134;
    wire _5138;
    wire _5132;
    wire _5133;
    wire _5139;
    wire _5145;
    wire _5178;
    wire [1:0] _5180;
    wire [1:0] _5182;
    wire [1:0] _5128;
    wire _5124;
    wire [1:0] _5126;
    wire [1:0] _5129;
    wire _3814;
    wire _3815;
    wire _133;
    reg _3577;
    wire _3827;
    wire _3825;
    wire _3826;
    reg _3828;
    wire _3829;
    wire _3830;
    wire _3822;
    wire _3819;
    wire _3816;
    wire _3817;
    wire _3820;
    wire _3821;
    wire _3823;
    wire _3831;
    wire _3833;
    wire _3835;
    wire _3837;
    wire _3839;
    wire _134;
    reg f_lane0_out;
    wire _2902;
    wire _2903;
    wire _2342;
    wire _2339;
    wire _2332;
    wire _2340;
    wire _2343;
    wire _2366;
    wire _2898;
    wire _2899;
    wire _2895;
    wire _2893;
    wire _3026;
    wire _5099;
    wire _5100;
    wire [1:0] _5103;
    wire _5092;
    wire _5093;
    wire _5094;
    wire _5095;
    wire [1:0] _5097;
    wire [2:0] _5078;
    wire [2:0] _5075;
    wire _5071;
    wire _5069;
    wire _5070;
    wire _5072;
    wire [2:0] _5076;
    wire _5067;
    wire [2:0] _5079;
    wire _5080;
    wire [2:0] _5061;
    wire _5057;
    wire _5055;
    wire _5056;
    wire _5058;
    wire [2:0] _5062;
    wire _5053;
    wire [2:0] _5064;
    wire _5065;
    wire _5081;
    wire _5082;
    wire _5083;
    wire _5049;
    wire _5047;
    wire _5050;
    wire [15:0] _5042;
    wire _5043;
    wire _5040;
    wire _5044;
    wire _5038;
    wire _5039;
    wire _5045;
    wire _5051;
    wire _5084;
    wire [1:0] _5086;
    wire [1:0] _5088;
    wire [1:0] _5034;
    wire _5030;
    wire [1:0] _5032;
    wire [1:0] _5035;
    wire _3871;
    wire _3872;
    wire _135;
    reg _3842;
    wire _4897;
    wire _4895;
    wire _4896;
    reg _4898;
    wire [2:0] _2621;
    wire [2:0] _4867;
    wire [2:0] _4868;
    wire [2:0] _4863;
    wire _4859;
    wire _4857;
    wire _4858;
    wire _4860;
    wire [2:0] _4864;
    wire _4855;
    wire [2:0] _4869;
    wire [2:0] _4870;
    wire [2:0] _4849;
    wire [2:0] _4850;
    wire [2:0] _4845;
    wire _3867;
    wire _3866;
    wire _3865;
    wire _3864;
    wire _3863;
    wire _3862;
    wire _3861;
    wire _3857;
    wire _3856;
    wire _3855;
    wire _3854;
    wire _3853;
    wire _3852;
    wire _3851;
    wire _3786;
    wire _3787;
    reg [7:0] _3788;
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
    wire [4:0] _3874;
    wire [4:0] _3875;
    wire [4:0] _136;
    reg [4:0] _3598;
    wire _3600;
    wire _3601;
    wire [7:0] _3938;
    wire [7:0] _3889;
    wire [7:0] _3887;
    wire [7:0] _3890;
    wire [7:0] _137;
    reg [7:0] _3880;
    wire [7:0] _3886;
    wire [7:0] _3931;
    wire [7:0] _3898;
    wire [7:0] _3896;
    wire [7:0] _3899;
    wire [7:0] _138;
    reg [7:0] _3895;
    wire [6:0] _3916;
    wire [7:0] _3917;
    wire [6:0] _3914;
    wire _3912;
    wire _3911;
    wire _3910;
    wire _3909;
    wire _3908;
    wire _3907;
    wire _3906;
    wire _3905;
    wire [2:0] _3903;
    wire [2:0] _3902;
    wire [2:0] _3901;
    wire [2:0] _3900;
    reg [2:0] _3904;
    reg _3913;
    wire [7:0] _3915;
    reg [7:0] _3918;
    wire [7:0] _3919;
    wire [7:0] _139;
    reg [7:0] _593;
    wire _3897;
    wire _3923;
    wire _3891;
    wire _3892;
    wire _3921;
    wire [1:0] _2746;
    wire [1:0] _2745;
    wire [1:0] _2744;
    wire [1:0] _2743;
    reg [1:0] _2747;
    wire [1:0] _2749;
    wire _2751;
    wire _2752;
    reg f_eng_push;
    wire _2761;
    wire _2758;
    wire _2759;
    wire _2757;
    wire _2760;
    wire _2762;
    wire _3924;
    wire _140;
    reg _2742;
    wire [7:0] _3930;
    wire _3888;
    wire _3928;
    wire _2699;
    wire [2:0] _2693;
    wire _2688;
    wire g_tx_bit_0;
    wire _2689;
    wire _2690;
    wire _2691;
    wire [2:0] _2694;
    wire _2696;
    wire _2697;
    wire _2668;
    wire _2698;
    wire _2700;
    reg _2703;
    wire _2664;
    wire _2665;
    wire _2704;
    wire _3876;
    wire _3877;
    wire _3926;
    wire _3929;
    wire _141;
    reg _2496;
    wire _2707;
    wire _2706;
    wire _2708;
    wire [7:0] _3932;
    wire [7:0] _3939;
    wire [7:0] _142;
    wire [7:0] _143;
    wire _3570;
    wire _3571;
    wire [7:0] _3940;
    wire [7:0] _144;
    reg [7:0] _3587;
    wire [7:0] _3588;
    reg [7:0] _3602;
    wire [4:0] _4469;
    wire _4466;
    wire _2855;
    wire _2854;
    wire _2856;
    wire _2847;
    wire _2844;
    wire [2:0] _2378;
    wire [2:0] _4337;
    wire [2:0] _4338;
    wire [2:0] _4333;
    wire _4329;
    wire _4327;
    wire _4328;
    wire _4330;
    wire [2:0] _4334;
    wire _4325;
    wire [2:0] _4339;
    wire [2:0] _4340;
    wire [2:0] _4319;
    wire [2:0] _4320;
    wire [2:0] _4315;
    wire _4311;
    wire _4309;
    wire _4310;
    wire _4312;
    wire [2:0] _4316;
    wire _4307;
    wire [2:0] _4321;
    wire [7:0] _3960;
    wire [7:0] _3961;
    wire [7:0] _145;
    reg [7:0] g_lim;
    wire [15:0] _2400;
    wire _3969;
    wire _3970;
    wire [4:0] _3965;
    wire _3967;
    wire _3962;
    wire _3964;
    wire _3968;
    wire _3971;
    wire [7:0] _3972;
    wire [7:0] _3973;
    wire [7:0] _146;
    reg [7:0] _2394;
    wire _3981;
    wire _3982;
    wire [4:0] _3977;
    wire _3979;
    wire _3974;
    wire _3976;
    wire _3980;
    wire _3983;
    wire [7:0] _3984;
    wire [7:0] _3985;
    wire [7:0] _147;
    reg [7:0] _2391;
    wire [15:0] _2395;
    wire [14:0] _3406;
    wire [15:0] _3407;
    wire [15:0] _3986;
    wire [15:0] _3987;
    wire [15:0] _3988;
    wire [15:0] _3990;
    wire [15:0] _148;
    reg [15:0] g_sr;
    wire [3:0] _3952;
    wire _3998;
    wire _3999;
    wire [4:0] _3994;
    wire _3996;
    wire _3991;
    wire _3993;
    wire _3997;
    wire _4000;
    wire [7:0] _4001;
    wire [7:0] _4002;
    wire [7:0] _149;
    reg [7:0] _3950;
    wire [3:0] _3951;
    wire _3953;
    wire [3:0] _3954;
    wire [7:0] _3956;
    wire [5:0] _2412;
    wire [7:0] _3946;
    wire [7:0] _3957;
    wire [15:0] _3958;
    wire _3959;
    wire _4028;
    wire [5:0] _4010;
    wire _4015;
    wire [9:0] _4006;
    wire _4008;
    wire _4004;
    wire _4003;
    wire _4005;
    wire _4009;
    wire _4016;
    wire _4018;
    wire _4019;
    wire _4020;
    wire _4021;
    wire _4022;
    wire _4024;
    wire _4026;
    wire _150;
    reg g_len_cap;
    wire _4029;
    wire _4031;
    wire _151;
    reg g_len_known;
    wire [15:0] _2401;
    wire [15:0] _4299;
    wire [15:0] _4300;
    wire [15:0] _4301;
    wire _4282;
    wire _3810;
    wire _3809;
    wire _3808;
    wire _3807;
    wire _3806;
    wire _3805;
    wire _3804;
    wire _3800;
    wire _3799;
    wire _3798;
    wire _3797;
    wire _3796;
    wire _3795;
    wire _3794;
    wire [7:0] _3791;
    wire [6:0] _3935;
    wire [7:0] _3936;
    wire [6:0] _3933;
    wire [7:0] _3934;
    wire [7:0] _3937;
    wire [7:0] _4036;
    wire [7:0] _4037;
    wire [7:0] _4038;
    wire [7:0] _4039;
    wire [7:0] _4032;
    wire [7:0] _4033;
    wire [7:0] _4034;
    wire [7:0] _4035;
    wire [7:0] _4040;
    wire [7:0] _152;
    reg [7:0] g_byte;
    wire [7:0] _3792;
    wire _3793;
    wire [7:0] _3801;
    wire _3578;
    wire [7:0] _3802;
    wire _3803;
    wire [2:0] _4048;
    wire [2:0] _4049;
    wire [2:0] _4050;
    wire [2:0] _4051;
    wire [2:0] _4052;
    wire [2:0] _4042;
    wire [2:0] _4043;
    wire [2:0] _4044;
    wire [2:0] _4045;
    wire [2:0] _4046;
    wire [2:0] _4053;
    wire [2:0] _4055;
    wire [2:0] _153;
    reg [2:0] g_bitpos;
    reg _3811;
    wire _3495;
    wire _4066;
    wire _4067;
    wire [4:0] _4062;
    wire _4064;
    wire _4059;
    wire _4061;
    wire _4065;
    wire _4068;
    wire [7:0] _4069;
    wire [7:0] _4070;
    wire [7:0] _154;
    reg [7:0] _4058;
    wire _4081;
    wire _4082;
    wire [4:0] _4077;
    wire _4079;
    wire _4074;
    wire _4076;
    wire _4080;
    wire _4083;
    wire [7:0] _4084;
    wire [7:0] _4085;
    wire [7:0] _155;
    reg [7:0] _4073;
    wire _4096;
    wire _4097;
    wire [4:0] _4092;
    wire _4094;
    wire _4089;
    wire _4091;
    wire _4095;
    wire _4098;
    wire [7:0] _4099;
    wire [7:0] _4100;
    wire [7:0] _156;
    reg [7:0] _4088;
    wire _4111;
    wire _4112;
    wire [4:0] _4107;
    wire _4109;
    wire _4104;
    wire _4106;
    wire _4110;
    wire _4113;
    wire [7:0] _4114;
    wire [7:0] _4115;
    wire [7:0] _157;
    reg [7:0] _4103;
    wire [31:0] _4276;
    wire [30:0] _4269;
    wire [31:0] _4271;
    wire _4262;
    wire _4263;
    wire [31:0] _4265;
    wire [30:0] _4259;
    wire [31:0] _4261;
    wire [31:0] _4266;
    wire _4123;
    wire _4124;
    wire [4:0] _4119;
    wire _4121;
    wire _4116;
    wire _4118;
    wire _4122;
    wire _4125;
    wire [7:0] _4126;
    wire [7:0] _4127;
    wire [7:0] _158;
    reg [7:0] _4013;
    wire [5:0] _4014;
    wire [5:0] _4255;
    wire _4256;
    wire _4257;
    wire [9:0] _4250;
    wire _4252;
    wire _4253;
    wire _4135;
    wire _4136;
    wire [4:0] _4131;
    wire _4133;
    wire _4128;
    wire _4130;
    wire _4134;
    wire _4137;
    wire [7:0] _4138;
    wire [7:0] _4139;
    wire [7:0] _159;
    reg [7:0] _2411;
    wire _3401;
    wire _4249;
    wire _4254;
    wire _4258;
    wire [31:0] _4267;
    wire [31:0] _4268;
    wire _4150;
    wire _4151;
    wire [4:0] _4146;
    wire _4148;
    wire _4143;
    wire _4145;
    wire _4149;
    wire _4152;
    wire [7:0] _4153;
    wire [7:0] _4154;
    wire [7:0] _160;
    reg [7:0] _4142;
    wire [5:0] _4169;
    wire [5:0] _4164;
    wire [5:0] _4165;
    wire [5:0] _4166;
    wire [5:0] _4167;
    wire [5:0] _4158;
    wire [5:0] _4159;
    wire [5:0] _4160;
    wire [5:0] _4161;
    wire [5:0] _4162;
    wire [5:0] _4168;
    wire [5:0] _4170;
    wire [5:0] _4172;
    wire [5:0] _161;
    reg [5:0] g_left;
    wire _2441;
    wire _2442;
    wire _3488;
    wire _3487;
    wire _3489;
    wire _3490;
    wire [31:0] _4272;
    wire _2381;
    wire [31:0] _4273;
    wire [31:0] _4274;
    wire _4183;
    wire _4184;
    wire [4:0] _4179;
    wire _4181;
    wire _4176;
    wire _4178;
    wire _4182;
    wire _4185;
    wire [7:0] _4186;
    wire [7:0] _4187;
    wire [7:0] _162;
    reg [7:0] _4175;
    wire _4198;
    wire _4199;
    wire [4:0] _4194;
    wire _4196;
    wire _4191;
    wire _4193;
    wire _4197;
    wire _4200;
    wire [7:0] _4201;
    wire [7:0] _4202;
    wire [7:0] _163;
    reg [7:0] _4190;
    wire _4213;
    wire _4214;
    wire [4:0] _4209;
    wire _4211;
    wire _4206;
    wire _4208;
    wire _4212;
    wire _4215;
    wire [7:0] _4216;
    wire [7:0] _4217;
    wire [7:0] _164;
    reg [7:0] _4205;
    wire _4228;
    wire _4229;
    wire [4:0] _4224;
    wire _4226;
    wire _4221;
    wire _4223;
    wire _4227;
    wire _4230;
    wire [7:0] _4231;
    wire [7:0] _4232;
    wire [7:0] _165;
    reg [7:0] _4220;
    wire [31:0] _4242;
    wire _4239;
    wire _4240;
    wire [31:0] _4243;
    wire [30:0] _4236;
    wire [31:0] _4238;
    wire [31:0] _4244;
    wire [30:0] _4233;
    wire [31:0] _4235;
    wire [31:0] _4245;
    wire [31:0] _4246;
    wire [31:0] _4247;
    wire [31:0] _4248;
    wire [31:0] _4275;
    wire [31:0] _4277;
    wire [31:0] _4279;
    wire [31:0] _166;
    reg [31:0] g_crc;
    wire _3494;
    wire _3496;
    wire _3812;
    wire _3813;
    wire _4280;
    wire _4281;
    wire _4283;
    wire _4285;
    wire _167;
    reg g_last;
    wire _2922;
    wire _2919;
    wire _2923;
    wire _4287;
    wire _4288;
    wire _4289;
    wire _4291;
    wire _168;
    reg g_prev;
    wire _2916;
    wire _2913;
    wire _2917;
    wire _2924;
    wire _2925;
    wire _2926;
    wire [15:0] _4302;
    wire [15:0] _4293;
    wire [15:0] _4294;
    wire [15:0] _4295;
    wire [15:0] _4296;
    wire [15:0] _4297;
    wire [15:0] _4303;
    wire [15:0] _4305;
    wire [15:0] _169;
    reg [15:0] g_cnt;
    wire g_data_left;
    wire _2436;
    wire _2443;
    wire [2:0] _4322;
    wire [2:0] _4323;
    wire [2:0] _4341;
    wire [2:0] _4343;
    wire [2:0] _170;
    reg [2:0] g_run;
    wire _2379;
    wire _4351;
    wire _4352;
    wire [4:0] _4347;
    wire _4349;
    wire _4344;
    wire _4346;
    wire _4350;
    wire _4353;
    wire [7:0] _4354;
    wire [7:0] _4355;
    wire [7:0] _171;
    reg [7:0] _2370;
    wire [1:0] _2371;
    wire _2373;
    wire _2374;
    wire _2380;
    wire _2841;
    wire _2842;
    wire _2845;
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
    wire _4440;
    wire _4441;
    wire [15:0] _4442;
    wire [15:0] _4444;
    wire [15:0] _4446;
    wire _4424;
    wire [14:0] _2334;
    wire [15:0] _2335;
    reg [15:0] _2338;
    wire [16:0] _4420;
    wire _4421;
    wire [16:0] _4414;
    reg [16:0] _4417;
    wire [16:0] _4409;
    wire _4363;
    wire _4364;
    wire [4:0] _4359;
    wire _4361;
    wire _4356;
    wire _4358;
    wire _4362;
    wire _4365;
    wire [7:0] _4366;
    wire [7:0] _4367;
    wire [7:0] _172;
    reg [7:0] _2303;
    wire _4375;
    wire _4376;
    wire [4:0] _4371;
    wire _4373;
    wire _4368;
    wire _4370;
    wire _4374;
    wire _4377;
    wire [7:0] _4378;
    wire [7:0] _4379;
    wire [7:0] _173;
    reg [7:0] _2300;
    wire [15:0] _2304;
    wire [16:0] _4408;
    wire [16:0] _4410;
    reg [16:0] _4413;
    wire _4390;
    wire _4391;
    wire [4:0] _4386;
    wire _4388;
    wire _4383;
    wire _4385;
    wire _4389;
    wire _4392;
    wire [7:0] _4393;
    wire [7:0] _4394;
    wire [7:0] _174;
    reg [7:0] _4382;
    wire [8:0] _4428;
    wire [7:0] _4430;
    wire [7:0] _4431;
    wire [7:0] _4432;
    wire [7:0] _4434;
    wire [7:0] _175;
    reg [7:0] _4402;
    wire [8:0] _4427;
    wire [8:0] _4429;
    wire _4435;
    wire _4436;
    wire _4437;
    wire _4439;
    wire _176;
    reg _4407;
    wire [16:0] _4418;
    wire [16:0] _4404;
    wire _4419;
    wire _4422;
    wire _4425;
    wire _4403;
    wire _4426;
    wire [15:0] _4448;
    wire _4398;
    wire _4396;
    wire _613;
    wire _4395;
    wire _4397;
    wire _4399;
    wire [15:0] _4449;
    wire [15:0] _4451;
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
    wire _4459;
    wire _4460;
    wire [4:0] _4455;
    wire _4457;
    wire _4452;
    wire _4454;
    wire _4458;
    wire _4461;
    wire [7:0] _4462;
    wire [7:0] _4463;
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
    wire _2846;
    wire _2848;
    wire _2857;
    wire _2838;
    wire _2836;
    wire _2839;
    wire _4464;
    wire _4465;
    wire _179;
    wire _4467;
    wire [4:0] _4470;
    wire [4:0] _180;
    reg [4:0] _3584;
    reg [7:0] _3789;
    wire [7:0] _3848;
    wire [6:0] _3883;
    wire [7:0] _3884;
    wire [6:0] _3881;
    wire [7:0] _3882;
    wire [7:0] _3885;
    wire [7:0] _4475;
    wire [7:0] _4476;
    wire [7:0] _4477;
    wire [7:0] _4478;
    wire [7:0] _4471;
    wire [7:0] _4472;
    wire [7:0] _4473;
    wire [7:0] _4474;
    wire [7:0] _4479;
    wire [7:0] _181;
    reg [7:0] g_byte_0;
    wire _2852;
    wire _2849;
    wire _2850;
    wire _2853;
    wire [7:0] _3849;
    wire _3850;
    wire [7:0] _3858;
    wire _3843;
    wire [7:0] _3859;
    wire _3860;
    wire [2:0] _4487;
    wire [5:0] _2651;
    wire _2656;
    wire _2657;
    wire [9:0] _2647;
    wire _2649;
    wire _2650;
    wire _2658;
    wire _2659;
    wire [2:0] _4488;
    wire [2:0] _4489;
    wire [2:0] _4490;
    wire [2:0] _4491;
    wire [2:0] _4481;
    wire [2:0] _4482;
    wire [2:0] _4483;
    wire [2:0] _4484;
    wire [2:0] _4485;
    wire [2:0] _4492;
    wire [2:0] _4494;
    wire [2:0] _182;
    reg [2:0] g_bitpos_0;
    reg _3868;
    wire _3355;
    wire _4505;
    wire _4506;
    wire [4:0] _4501;
    wire _4503;
    wire _4498;
    wire _4500;
    wire _4504;
    wire _4507;
    wire [7:0] _4508;
    wire [7:0] _4509;
    wire [7:0] _183;
    reg [7:0] _4497;
    wire _4520;
    wire _4521;
    wire [4:0] _4516;
    wire _4518;
    wire _4513;
    wire _4515;
    wire _4519;
    wire _4522;
    wire [7:0] _4523;
    wire [7:0] _4524;
    wire [7:0] _184;
    reg [7:0] _4512;
    wire _4535;
    wire _4536;
    wire [4:0] _4531;
    wire _4533;
    wire _4528;
    wire _4530;
    wire _4534;
    wire _4537;
    wire [7:0] _4538;
    wire [7:0] _4539;
    wire [7:0] _185;
    reg [7:0] _4527;
    wire _4550;
    wire _4551;
    wire [4:0] _4546;
    wire _4548;
    wire _4543;
    wire _4545;
    wire _4549;
    wire _4552;
    wire [7:0] _4553;
    wire [7:0] _4554;
    wire [7:0] _186;
    reg [7:0] _4542;
    wire [31:0] _4695;
    wire [30:0] _4688;
    wire [31:0] _4690;
    wire _4681;
    wire _4682;
    wire [31:0] _4684;
    wire [30:0] _4678;
    wire [31:0] _4680;
    wire [31:0] _4685;
    wire [5:0] _4670;
    wire _4675;
    wire _4676;
    wire [9:0] _4665;
    wire _4667;
    wire _4668;
    wire _4664;
    wire _4669;
    wire _4677;
    wire [31:0] _4686;
    wire [31:0] _4687;
    wire _4565;
    wire _4566;
    wire [4:0] _4561;
    wire _4563;
    wire _4558;
    wire _4560;
    wire _4564;
    wire _4567;
    wire [7:0] _4568;
    wire [7:0] _4569;
    wire [7:0] _187;
    reg [7:0] _4557;
    wire [5:0] _4584;
    wire [5:0] _4579;
    wire [5:0] _4580;
    wire [5:0] _4581;
    wire [5:0] _4582;
    wire [5:0] _4573;
    wire [5:0] _4574;
    wire [5:0] _4575;
    wire [5:0] _4576;
    wire [5:0] _4577;
    wire [5:0] _4583;
    wire [5:0] _4585;
    wire [5:0] _4587;
    wire [5:0] _188;
    reg [5:0] g_left_0;
    wire _2684;
    wire _2685;
    wire _3348;
    wire _3347;
    wire _3349;
    wire _3350;
    wire [31:0] _4691;
    wire [31:0] _4692;
    wire [31:0] _4693;
    wire _4598;
    wire _4599;
    wire [4:0] _4594;
    wire _4596;
    wire _4591;
    wire _4593;
    wire _4597;
    wire _4600;
    wire [7:0] _4601;
    wire [7:0] _4602;
    wire [7:0] _189;
    reg [7:0] _4590;
    wire _4613;
    wire _4614;
    wire [4:0] _4609;
    wire _4611;
    wire _4606;
    wire _4608;
    wire _4612;
    wire _4615;
    wire [7:0] _4616;
    wire [7:0] _4617;
    wire [7:0] _190;
    reg [7:0] _4605;
    wire _4628;
    wire _4629;
    wire [4:0] _4624;
    wire _4626;
    wire _4621;
    wire _4623;
    wire _4627;
    wire _4630;
    wire [7:0] _4631;
    wire [7:0] _4632;
    wire [7:0] _191;
    reg [7:0] _4620;
    wire _4643;
    wire _4644;
    wire [4:0] _4639;
    wire _4641;
    wire _4636;
    wire _4638;
    wire _4642;
    wire _4645;
    wire [7:0] _4646;
    wire [7:0] _4647;
    wire [7:0] _192;
    reg [7:0] _4635;
    wire [31:0] _4657;
    wire _4654;
    wire _4655;
    wire [31:0] _4658;
    wire [30:0] _4651;
    wire [31:0] _4653;
    wire [31:0] _4659;
    wire [30:0] _4648;
    wire [31:0] _4650;
    wire [31:0] _4660;
    wire [31:0] _4661;
    wire [31:0] _4662;
    wire [31:0] _4663;
    wire [31:0] _4694;
    wire [31:0] _4696;
    wire [31:0] _4698;
    wire [31:0] _193;
    reg [31:0] g_crc_0;
    wire _3354;
    wire _3356;
    wire [7:0] _4718;
    wire [7:0] _4719;
    wire [7:0] _194;
    reg [7:0] g_lim_0;
    wire [15:0] _2643;
    wire _4727;
    wire _4728;
    wire [4:0] _4723;
    wire _4725;
    wire _4720;
    wire _4722;
    wire _4726;
    wire _4729;
    wire [7:0] _4730;
    wire [7:0] _4731;
    wire [7:0] _195;
    reg [7:0] _2637;
    wire _4739;
    wire _4740;
    wire [4:0] _4735;
    wire _4737;
    wire _4732;
    wire _4734;
    wire _4738;
    wire _4741;
    wire [7:0] _4742;
    wire [7:0] _4743;
    wire [7:0] _196;
    reg [7:0] _2634;
    wire [15:0] _2638;
    wire [14:0] _3266;
    wire [15:0] _3267;
    wire [15:0] _4744;
    wire [15:0] _4745;
    wire [15:0] _4746;
    wire [15:0] _4748;
    wire [15:0] _197;
    reg [15:0] g_sr_0;
    wire [3:0] _4710;
    wire _4756;
    wire _4757;
    wire [4:0] _4752;
    wire _4754;
    wire _4749;
    wire _4751;
    wire _4755;
    wire _4758;
    wire [7:0] _4759;
    wire [7:0] _4760;
    wire [7:0] _198;
    reg [7:0] _4708;
    wire [3:0] _4709;
    wire _4711;
    wire [3:0] _4712;
    wire [7:0] _4714;
    wire [5:0] _2655;
    wire [7:0] _4704;
    wire [7:0] _4715;
    wire [15:0] _4716;
    wire _4717;
    wire _4806;
    wire _4768;
    wire _4769;
    wire [4:0] _4764;
    wire _4766;
    wire _4761;
    wire _4763;
    wire _4767;
    wire _4770;
    wire [7:0] _4771;
    wire [7:0] _4772;
    wire [7:0] _199;
    reg [7:0] _4673;
    wire [5:0] _4674;
    wire [5:0] _4792;
    wire _4793;
    wire [9:0] _4788;
    wire _4790;
    wire _3261;
    wire _4786;
    wire _4780;
    wire _4781;
    wire [4:0] _4776;
    wire _4778;
    wire _4773;
    wire _4775;
    wire _4779;
    wire _4782;
    wire [7:0] _4783;
    wire [7:0] _4784;
    wire [7:0] _200;
    reg [7:0] _2654;
    wire _4785;
    wire _4787;
    wire _4791;
    wire _4794;
    wire _4796;
    wire _4797;
    wire _4798;
    wire _4799;
    wire _4800;
    wire _4802;
    wire _4804;
    wire _201;
    reg g_len_cap_0;
    wire _4807;
    wire _4809;
    wire _202;
    reg g_len_known_0;
    wire [15:0] _2644;
    wire [15:0] _4829;
    wire _2625;
    wire _2646;
    wire [15:0] _4830;
    wire _2624;
    wire [15:0] _4831;
    wire _4812;
    wire _4810;
    wire _4811;
    wire _4813;
    wire _4815;
    wire _203;
    reg g_last_0;
    wire _2967;
    wire _2964;
    wire _2968;
    wire _4817;
    wire _4818;
    wire _4819;
    wire _4821;
    wire _204;
    reg g_prev_0;
    wire _2961;
    wire _2958;
    wire _2962;
    wire _2969;
    wire _2970;
    wire _2971;
    wire [15:0] _4832;
    wire [15:0] _4823;
    wire [15:0] _4824;
    wire [15:0] _4825;
    wire [15:0] _4826;
    wire [15:0] _4827;
    wire [15:0] _4833;
    wire [15:0] _4835;
    wire [15:0] _205;
    reg [15:0] g_cnt_0;
    wire g_data_left_0;
    wire _3869;
    wire _3870;
    wire _4841;
    wire _4839;
    wire _4840;
    wire _4842;
    wire [2:0] _4846;
    wire _4837;
    wire [2:0] _4851;
    wire [2:0] _4852;
    wire [2:0] _4853;
    wire [2:0] _4871;
    wire [2:0] _4873;
    wire [2:0] _206;
    reg [2:0] g_run_0;
    wire _2622;
    wire _4881;
    wire _4882;
    wire [4:0] _4877;
    wire _4879;
    wire _4874;
    wire _4876;
    wire _4880;
    wire _4883;
    wire [7:0] _4884;
    wire [7:0] _4885;
    wire [7:0] _207;
    reg [7:0] _2613;
    wire [1:0] _2614;
    wire _2616;
    wire _2617;
    wire _2623;
    wire _2679;
    wire _2686;
    wire _4899;
    wire _2669;
    wire _2670;
    wire _2678;
    wire _4900;
    wire _2674;
    wire _2672;
    wire _2675;
    wire _2676;
    wire _2677;
    wire _4892;
    wire _4889;
    wire _4886;
    wire _4887;
    wire _4890;
    wire _4891;
    wire _4893;
    wire _4901;
    wire _4903;
    wire _4905;
    wire _4907;
    wire _4909;
    wire _208;
    reg f_lane1_out;
    wire _2947;
    wire _2948;
    wire _2943;
    wire _2944;
    wire _2940;
    wire _2938;
    wire _2936;
    wire _2937;
    wire _2939;
    wire _2941;
    wire _2945;
    wire _2946;
    wire _2949;
    wire [1:0] _5037;
    wire _2606;
    wire _2607;
    reg _2603;
    wire _2604;
    wire _2596;
    wire _2595;
    wire _2594;
    wire _2593;
    wire _2592;
    wire _2591;
    wire _2590;
    wire _2589;
    wire [2:0] _2588;
    reg _2597;
    reg _2600;
    wire _2605;
    wire _2587;
    wire _2608;
    wire _2585;
    wire _2582;
    wire _2575;
    wire _2573;
    wire [13:0] _2564;
    wire [15:0] _2565;
    wire [14:0] _2561;
    wire [15:0] _2562;
    wire [15:0] _2566;
    wire [14:0] _2558;
    wire [15:0] _2559;
    wire _2556;
    wire [15:0] _2567;
    reg [15:0] _2570;
    wire _2571;
    wire [13:0] _2548;
    wire [15:0] _2549;
    reg [15:0] _2552;
    wire _4994;
    wire _4995;
    wire [15:0] _4996;
    wire [15:0] _4998;
    wire [15:0] _5000;
    wire _4978;
    wire [14:0] _2577;
    wire [15:0] _2578;
    reg [15:0] _2581;
    wire [16:0] _4974;
    wire _4975;
    wire [16:0] _4968;
    reg [16:0] _4971;
    wire _4917;
    wire _4918;
    wire [4:0] _4913;
    wire _4915;
    wire _4910;
    wire _4912;
    wire _4916;
    wire _4919;
    wire [7:0] _4920;
    wire [7:0] _4921;
    wire [7:0] _209;
    reg [7:0] _2546;
    wire _4929;
    wire _4930;
    wire [4:0] _4925;
    wire _4927;
    wire _4922;
    wire _4924;
    wire _4928;
    wire _4931;
    wire [7:0] _4932;
    wire [7:0] _4933;
    wire [7:0] _210;
    reg [7:0] _2543;
    wire [15:0] _2547;
    wire [16:0] _4962;
    wire [16:0] _4964;
    reg [16:0] _4967;
    wire _4944;
    wire _4945;
    wire [4:0] _4940;
    wire _4942;
    wire _4937;
    wire _4939;
    wire _4943;
    wire _4946;
    wire [7:0] _4947;
    wire [7:0] _4948;
    wire [7:0] _211;
    reg [7:0] _4936;
    wire [8:0] _4982;
    wire [7:0] _4984;
    wire [7:0] _4985;
    wire [7:0] _4986;
    wire [7:0] _4988;
    wire [7:0] _212;
    reg [7:0] _4956;
    wire [8:0] _4981;
    wire [8:0] _4983;
    wire _4989;
    wire _4990;
    wire _4991;
    wire _4993;
    wire _213;
    reg _4961;
    wire [16:0] _4972;
    wire [16:0] _4958;
    wire _4973;
    wire _4976;
    wire _4979;
    wire _4957;
    wire _4980;
    wire [15:0] _5002;
    wire _4952;
    wire _4950;
    wire _627;
    wire _4949;
    wire _4951;
    wire _4953;
    wire [15:0] _5003;
    wire [15:0] _5005;
    wire [15:0] _214;
    reg [15:0] _2539;
    wire _2553;
    wire _2554;
    wire _2536;
    wire _2555;
    wire _2572;
    wire _2574;
    wire _2583;
    wire [1:0] _2530;
    wire _2532;
    wire _2533;
    wire _2534;
    wire _2526;
    reg _2523;
    wire _2516;
    wire _2515;
    wire _2514;
    wire _2513;
    wire _2512;
    wire _2511;
    wire _2510;
    wire _2509;
    wire _5013;
    wire _5014;
    wire [4:0] _5009;
    wire _5011;
    wire _5006;
    wire _5008;
    wire _5012;
    wire _5015;
    wire [7:0] _5016;
    wire [7:0] _5017;
    wire [7:0] _215;
    reg [7:0] _2507;
    wire [2:0] _2508;
    reg _2517;
    reg _2520;
    wire _2524;
    wire _2525;
    wire _2527;
    wire _2535;
    wire _2586;
    wire _2504;
    wire _2609;
    wire _5025;
    wire _5026;
    wire [4:0] _5021;
    wire _5023;
    wire _5018;
    wire _5020;
    wire _5024;
    wire _5027;
    wire [7:0] _5028;
    wire [7:0] _5029;
    wire [7:0] _216;
    reg [7:0] _2501;
    wire _2502;
    wire _2498;
    wire _2503;
    wire _2610;
    wire [1:0] _5089;
    wire _2667;
    wire [1:0] _5091;
    wire _4571;
    wire [1:0] _5098;
    wire _2935;
    wire [1:0] _5104;
    wire _2714;
    wire _2715;
    wire [1:0] _5106;
    wire [1:0] _217;
    reg [1:0] g_mode;
    wire _2529;
    wire _3029;
    wire [1:0] _5107;
    wire [1:0] _218;
    wire _5115;
    wire _5116;
    wire [4:0] _5111;
    wire _5113;
    wire _5108;
    wire _5110;
    wire _5114;
    wire _5117;
    wire [7:0] _5118;
    wire _3073;
    wire _3074;
    wire [7:0] _5119;
    wire [7:0] _219;
    reg [7:0] _2258;
    wire _2259;
    wire _2891;
    wire _2892;
    wire _2894;
    wire _2896;
    wire _2900;
    wire _2901;
    wire _2904;
    wire [1:0] _5131;
    wire [1:0] _5183;
    wire _2424;
    wire [1:0] _5185;
    wire _4156;
    wire [1:0] _5192;
    wire _2890;
    wire [1:0] _5198;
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
    wire _5120;
    wire _5121;
    wire [2:0] _5123;
    wire [2:0] _220;
    wire _2468;
    wire _2469;
    wire [1:0] _5200;
    wire [1:0] _221;
    reg [1:0] g_mode_0;
    wire _2255;
    wire _2260;
    wire _2367;
    wire _2382;
    wire _2403;
    wire _2416;
    wire _2422;
    wire _2461;
    wire _3555;
    wire [5:0] _5203;
    wire _5202;
    wire [5:0] _5204;
    wire [5:0] _5205;
    wire [5:0] _222;
    reg [5:0] _1194;
    wire _2462;
    wire _3556;
    wire _223;
    wire _3593;
    wire _3595;
    wire _5206;
    wire [5:0] _5212;
    reg [5:0] _5215;
    wire [5:0] _224;
    wire _596;
    wire [7:0] _5217;
    wire [1:0] _2833;
    wire [1:0] _2831;
    wire [1:0] _2830;
    wire [1:0] _2829;
    wire [1:0] _2828;
    reg [1:0] _2832;
    wire [1:0] _2834;
    reg [7:0] _5229;
    wire [7:0] _5230;
    wire [7:0] _225;
    reg [7:0] _589;
    wire _590;
    wire [7:0] _5241;
    wire [7:0] _5240;
    wire [7:0] _5239;
    wire [1:0] _5236;
    wire [111:0] _712;
    wire [1:0] _5234;
    wire [111:0] _706;
    wire [1:0] _5233;
    wire [1:0] _5232;
    wire [1:0] _5231;
    reg [1:0] _5235;
    wire [1:0] _5237;
    reg [7:0] _5242;
    wire [7:0] _5243;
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
    wire [2:0] _5258;
    wire _5254;
    wire _5255;
    wire _5252;
    wire _5256;
    wire [2:0] _5259;
    wire _5249;
    wire _5250;
    wire _5248;
    wire _5251;
    wire [2:0] _5261;
    wire _5245;
    wire [2:0] _5247;
    wire _5244;
    wire [2:0] _5262;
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
    wire [2:0] _5277;
    wire _5273;
    wire _5274;
    wire _5271;
    wire _5275;
    wire [2:0] _5278;
    wire _5268;
    wire _5269;
    wire _5267;
    wire _5270;
    wire [2:0] _5280;
    wire _5264;
    wire [2:0] _5266;
    wire _5263;
    wire [2:0] _5281;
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
    wire [2:0] _5296;
    wire _5292;
    wire _5293;
    wire _5290;
    wire _5294;
    wire [2:0] _5297;
    wire _5287;
    wire _5288;
    wire _5286;
    wire _5289;
    wire [2:0] _5299;
    wire _5283;
    wire [2:0] _5285;
    wire _5282;
    wire [2:0] _5300;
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
    wire [2:0] _5315;
    wire _5311;
    wire _5312;
    wire _5309;
    wire _5313;
    wire [2:0] _5316;
    wire _5306;
    wire _5307;
    wire _5305;
    wire _5308;
    wire [2:0] _5318;
    wire _5302;
    wire [2:0] _5304;
    wire _5301;
    wire [2:0] _5319;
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
    wire [2:0] _5334;
    wire _5330;
    wire _5331;
    wire _5328;
    wire _5332;
    wire [2:0] _5335;
    wire _5325;
    wire _5326;
    wire _5324;
    wire _5327;
    wire [2:0] _5337;
    wire _5321;
    wire [2:0] _5323;
    wire _5320;
    wire [2:0] _5338;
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
    wire [2:0] _5353;
    wire _5349;
    wire _5350;
    wire _5347;
    wire _5351;
    wire [2:0] _5354;
    wire _5344;
    wire _5345;
    wire _5343;
    wire _5346;
    wire [2:0] _5356;
    wire _5340;
    wire [2:0] _5342;
    wire _5339;
    wire [2:0] _5357;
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
    wire [2:0] _5372;
    wire _5368;
    wire _5369;
    wire _5366;
    wire _5370;
    wire [2:0] _5373;
    wire _5363;
    wire _5364;
    wire _5362;
    wire _5365;
    wire [2:0] _5375;
    wire _5359;
    wire [2:0] _5361;
    wire _5358;
    wire [2:0] _5376;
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
    wire [2:0] _5391;
    wire _5387;
    wire _5388;
    wire _5385;
    wire _5389;
    wire [2:0] _5392;
    wire _5382;
    wire _5383;
    wire _5381;
    wire _5384;
    wire [2:0] _5394;
    wire _5378;
    wire [2:0] _5380;
    wire _5377;
    wire [2:0] _5395;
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
    wire _5398;
    wire [127:0] _5399;
    wire _5396;
    wire [127:0] _5400;
    wire [127:0] _235;
    reg [127:0] _298;
    wire _365;
    wire _366;
    wire [127:0] _367;
    wire _5403;
    wire [127:0] _5404;
    wire _5401;
    wire [127:0] _5405;
    wire [127:0] _236;
    reg [127:0] _295;
    wire _361;
    wire _362;
    wire [127:0] _363;
    wire _5408;
    wire [127:0] _5409;
    wire _5406;
    wire [127:0] _5410;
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
    wire [15:0] _5438;
    wire _5434;
    wire _5435;
    wire _5436;
    wire [15:0] _5439;
    wire _5418;
    wire _5419;
    wire [15:0] _5441;
    wire [15:0] _5443;
    wire [15:0] _238;
    reg [15:0] _341;
    wire [15:0] _5455;
    wire _5451;
    wire _5452;
    wire [8:0] _5430;
    wire _5431;
    wire [5:0] _5428;
    wire [5:0] _5427;
    wire _5429;
    wire [8:0] _5422;
    wire [8:0] _5444;
    wire [8:0] _5445;
    wire [8:0] _5447;
    wire [8:0] _239;
    reg [8:0] _5423;
    wire [2:0] _5424;
    wire _5426;
    wire [1:0] _5420;
    reg _5432;
    wire _5453;
    wire [15:0] _5456;
    wire _5448;
    wire _5449;
    wire [15:0] _5458;
    wire [15:0] _5460;
    wire [15:0] _240;
    reg [15:0] _338;
    wire [1:0] _744;
    reg [15:0] _745;
    wire _747;
    wire _815;
    reg [7:0] _323;
    wire [7:0] f_chg_now;
    wire _5462;
    wire [7:0] _5464;
    wire _5461;
    wire [7:0] _5465;
    wire [7:0] _5467;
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
    reg [2:0] _5415;
    wire [2:0] _5417;
    wire _5468;
    wire _1392;
    wire f_in_fetch;
    wire _1393;
    wire _1394;
    wire _5469;
    wire [15:0] _5478;
    wire [15:0] _5480;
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
    wire [2:0] _5486;
    wire [2:0] _5489;
    wire _5482;
    wire [2:0] _5490;
    wire _5481;
    wire [2:0] _5493;
    wire [2:0] _5495;
    wire [2:0] _245;
    reg [2:0] _351;
    wire _5498;
    wire [127:0] _5499;
    wire _5496;
    wire [127:0] _5500;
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
    wire [1:0] _5732;
    wire _5717;
    wire [1:0] _5719;
    wire _5715;
    wire [1:0] _5733;
    wire _5714;
    wire [1:0] _5736;
    wire _5503;
    wire _5502;
    wire _5504;
    wire _5505;
    wire _247;
    reg _1390;
    wire [1:0] _5738;
    wire [7:0] _5512;
    wire [7:0] _5513;
    wire [7:0] _248;
    reg [7:0] _5508;
    wire [7:0] _5520;
    wire [7:0] _5521;
    wire [7:0] _249;
    reg [7:0] _5516;
    wire [7:0] _5528;
    wire [7:0] _5529;
    wire [7:0] _250;
    reg [7:0] _5524;
    wire [7:0] _5536;
    wire [7:0] _5537;
    wire [7:0] _251;
    reg [7:0] _5532;
    wire [31:0] _5703;
    wire [31:0] _5701;
    wire [31:0] _5652;
    wire [30:0] _5650;
    wire [31:0] _5651;
    wire [31:0] _5653;
    wire [30:0] _5647;
    wire [31:0] _5648;
    wire [30:0] _5640;
    wire [31:0] _5641;
    wire [31:0] _5643;
    wire [30:0] _5637;
    wire [31:0] _5638;
    wire [30:0] _5630;
    wire [31:0] _5631;
    wire [31:0] _5633;
    wire [30:0] _5627;
    wire [31:0] _5628;
    wire [30:0] _5620;
    wire [31:0] _5621;
    wire [31:0] _5623;
    wire [30:0] _5617;
    wire [31:0] _5618;
    wire [30:0] _5610;
    wire [31:0] _5611;
    wire [31:0] _5613;
    wire [30:0] _5607;
    wire [31:0] _5608;
    wire [30:0] _5600;
    wire [31:0] _5601;
    wire [31:0] _5603;
    wire [30:0] _5597;
    wire [31:0] _5598;
    wire [30:0] _5590;
    wire [31:0] _5591;
    wire [31:0] _5593;
    wire [30:0] _5587;
    wire [31:0] _5588;
    wire [30:0] _5580;
    wire [31:0] _5581;
    wire [31:0] _5583;
    wire [30:0] _5577;
    wire [31:0] _5578;
    wire [7:0] _5571;
    wire [7:0] _5570;
    wire [7:0] _5569;
    wire [7:0] _5568;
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
    wire [127:0] _253;
    wire [7:0] _5556;
    wire [12:0] _5553;
    wire [12:0] _5554;
    wire [3:0] _5555;
    reg [7:0] _5572;
    wire [31:0] _5573;
    wire _5550;
    wire _5551;
    wire [31:0] _5655;
    wire [31:0] _5548;
    wire [31:0] _5656;
    wire [31:0] _254;
    reg [31:0] _5546;
    wire [31:0] _5574;
    wire _5575;
    wire [31:0] _5584;
    wire _5585;
    wire [31:0] _5594;
    wire _5595;
    wire [31:0] _5604;
    wire _5605;
    wire [31:0] _5614;
    wire _5615;
    wire [31:0] _5624;
    wire _5625;
    wire [31:0] _5634;
    wire _5635;
    wire [31:0] _5644;
    wire _5645;
    wire [31:0] _5654;
    wire [31:0] _5702;
    wire f_sw_match;
    wire _5705;
    wire _5707;
    wire _1358;
    wire _1357;
    wire f_store_we;
    wire _5696;
    wire _5698;
    wire _5700;
    wire [12:0] _5689;
    wire [12:0] _5660;
    wire [12:0] _5658;
    wire [12:0] _5661;
    wire [12:0] _255;
    reg [12:0] f_sw_cnt;
    wire f_sw_last;
    wire _5692;
    wire [3:0] _5509;
    wire _5511;
    wire _5664;
    wire [3:0] _5518;
    wire [3:0] _5517;
    wire _5519;
    wire _5666;
    wire [3:0] _5526;
    wire [3:0] _5525;
    wire _5527;
    wire _5668;
    wire [3:0] _5534;
    wire [3:0] _5533;
    wire _5535;
    wire _5670;
    wire _2872;
    wire _2869;
    wire _2870;
    wire _2867;
    wire _2868;
    wire _2871;
    wire _2873;
    wire _5671;
    wire _256;
    reg _5686;
    wire [3:0] _1368;
    wire [3:0] _1367;
    wire _1369;
    wire _5674;
    wire _1346;
    wire _1347;
    wire _5675;
    wire _257;
    reg _1356;
    wire _5683;
    wire _5687;
    wire _5688;
    wire _5694;
    wire _5542;
    wire _5678;
    wire _5677;
    wire _5679;
    wire _5680;
    wire _258;
    reg _5540;
    wire _5541;
    wire _5543;
    wire _5682;
    wire _5695;
    wire _259;
    reg f_sweeping;
    wire _5708;
    wire _260;
    reg f_image_valid;
    wire _5711;
    wire [3:0] _2802;
    wire _5710;
    wire _5712;
    wire _2798;
    wire _2799;
    wire _2795;
    wire _2796;
    wire _2793;
    wire _1243;
    wire _1238;
    wire _1244;
    wire _2794;
    wire _2797;
    wire _2800;
    wire _5713;
    wire _261;
    reg _1383;
    wire _1387;
    wire [1:0] _5740;
    wire [1:0] _262;
    reg [1:0] _284;
    wire _1311;
    wire _1593;
    wire _263;
    wire [7:0] _5804;
    wire [3:0] _5801;
    reg [7:0] _5822;
    wire _5800;
    wire [7:0] _5839;
    wire [12:0] _5759;
    wire [15:0] _5761;
    wire [15:0] _5758;
    wire [2:0] _5753;
    wire _5755;
    wire _5752;
    wire _5756;
    wire [15:0] _5762;
    wire [7:0] _5748;
    wire [15:0] _5749;
    wire [7:0] _5745;
    wire [15:0] _5746;
    wire _5744;
    wire [15:0] _5747;
    wire _5742;
    wire [15:0] _5750;
    wire [15:0] _5763;
    wire [15:0] _5764;
    wire [15:0] _264;
    reg [15:0] _1331;
    wire _5799;
    wire [7:0] _5848;
    wire [2:0] _1245;
    reg [7:0] _5871;
    wire _266;
    reg _1257;
    reg _1260;
    wire [6:0] _5765;
    wire [6:0] _5766;
    wire [6:0] _267;
    reg [6:0] _1254;
    wire [7:0] _1261;
    wire _5772;
    wire [7:0] _5773;
    wire [7:0] _5774;
    wire [7:0] _5776;
    wire [7:0] _268;
    reg [7:0] _1241;
    wire _1242;
    wire [1:0] _5781;
    wire _5778;
    wire _5779;
    wire [1:0] _5782;
    wire _1231;
    wire _1232;
    wire [1:0] _5783;
    wire [1:0] _5785;
    wire [1:0] _269;
    reg [1:0] _1235;
    wire _1237;
    wire _5797;
    wire [7:0] _5872;
    wire [6:0] _5794;
    wire [7:0] _5796;
    wire [2:0] _5787;
    wire _1225;
    wire _1221;
    wire _1226;
    wire [2:0] _5788;
    wire [2:0] _5790;
    wire [2:0] _270;
    reg [2:0] _1229;
    wire _2989;
    wire [7:0] _5873;
    reg _1224;
    wire _272;
    reg _1217;
    reg _1220;
    wire _2982;
    wire _2983;
    wire _2984;
    wire [7:0] _5874;
    wire _5769;
    reg _5768;
    wire _5770;
    wire [7:0] _5878;
    wire [7:0] _273;
    reg [7:0] _5793;
    wire _5879;
    wire vdd;
    wire _275;
    wire _277;
    wire _279;
    reg _1211;
    reg _1213;
    wire _1214;
    wire _5880;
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
    assign _5876 = ~ _89;
    assign _5875 = ~ _90;
    assign _5877 = { _263,
                     _101,
                     _99,
                     _91,
                     _5875,
                     _5876,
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
    assign _5868 = _90 ? _1283 : _30;
    assign _5862 = _43[47:40];
    assign _5861 = _43[39:32];
    assign _5860 = _43[31:24];
    assign _5859 = _43[23:16];
    assign _5858 = _43[15:8];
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
    assign _5857 = _43[7:0];
    assign _5856 = _1331[2:0];
    always @* begin
        case (_5856)
        0:
            _5863 <= _5857;
        1:
            _5863 <= _5858;
        2:
            _5863 <= _5859;
        3:
            _5863 <= _5860;
        4:
            _5863 <= _5861;
        default:
            _5863 <= _5862;
        endcase
    end
    assign _5865 = _89 ? _1283 : _5863;
    assign _5854 = _46[31:24];
    assign _5853 = _46[23:16];
    assign _5852 = _46[15:8];
    assign _45 = ram_cov_rdata;
    assign _2247 = ~ f_sweeping;
    assign _2248 = _1311 & _2247;
    assign _2250 = _2248 ? _45 : _1250;
    assign _46 = _2250;
    assign _5851 = _46[7:0];
    assign _5850 = _1331[1:0];
    always @* begin
        case (_5850)
        0:
            _5855 <= _5851;
        1:
            _5855 <= _5852;
        2:
            _5855 <= _5853;
        default:
            _5855 <= _5854;
        endcase
    end
    assign _5845 = _53[39:32];
    assign _5844 = _53[31:24];
    assign _5843 = _53[23:16];
    assign _5842 = _53[15:8];
    assign _2489 = 8'b00000001;
    assign _2490 = _2484 + _2489;
    assign _2486 = _2484 == _1281;
    assign _2487 = ~ _2486;
    assign _2479 = ~ _2422;
    assign _2476 = _2451 == _1075;
    assign _2477 = ~ _2476;
    assign _2473 = _2255 | _613;
    assign _2470 = ~ _2424;
    assign _2471 = _2469 & _2470;
    assign _2472 = _2471 & _2259;
    assign _2474 = _2472 & _2473;
    assign _2478 = _2474 & _2477;
    assign _2480 = _2478 & _2479;
    assign _2466 = _2461 & _2465;
    assign _2481 = _2466 | _2480;
    assign _2488 = _2481 & _2487;
    assign _2491 = _2488 ? _2490 : _2484;
    assign _2493 = _2253 ? _1283 : _2491;
    assign _47 = _2493;
    always @(posedge _277) begin
        if (_275)
            _2484 <= _1283;
        else
            _2484 <= _47;
    end
    assign _2736 = _2730 + _2489;
    assign _2732 = _2730 == _1281;
    assign _2733 = ~ _2732;
    assign _2725 = ~ _2665;
    assign _2722 = _2694 == _1075;
    assign _2723 = ~ _2722;
    assign _2719 = _2498 | _627;
    assign _2716 = ~ _2667;
    assign _2717 = _2715 & _2716;
    assign _2718 = _2717 & _2502;
    assign _2720 = _2718 & _2719;
    assign _2724 = _2720 & _2723;
    assign _2726 = _2724 & _2725;
    assign _2465 = _2462 ? _2464 : _598;
    assign _2711 = _2708 & _2465;
    assign _2712 = _2710 | _2711;
    assign _2727 = _2712 | _2726;
    assign _2734 = _2727 & _2733;
    assign _2737 = _2734 ? _2736 : _2730;
    assign _2739 = _2253 ? _1283 : _2737;
    assign _48 = _2739;
    always @(posedge _277) begin
        if (_275)
            _2730 <= _1283;
        else
            _2730 <= _48;
    end
    assign _2775 = _2769 + _2489;
    assign _2771 = _2769 == _1281;
    assign _2772 = ~ _2771;
    assign _2765 = _2762 & _598;
    assign _2766 = _2764 | _2765;
    assign _2773 = _2766 & _2772;
    assign _2776 = _2773 ? _2775 : _2769;
    assign _2778 = _2253 ? _1283 : _2776;
    assign _49 = _2778;
    always @(posedge _277) begin
        if (_275)
            _2769 <= _1283;
        else
            _2769 <= _49;
    end
    assign _2788 = _2782 + _2489;
    assign _2784 = _2782 == _1281;
    assign _2785 = ~ _2784;
    assign _2786 = _2779 & _2785;
    assign _2789 = _2786 ? _2788 : _2782;
    assign _2791 = _2253 ? _1283 : _2789;
    assign _50 = _2791;
    always @(posedge _277) begin
        if (_275)
            _2782 <= _1283;
        else
            _2782 <= _50;
    end
    assign _2820 = _2814 + _2489;
    assign _2816 = _2814 == _1281;
    assign _2817 = ~ _2816;
    assign _2818 = _2811 & _2817;
    assign _2821 = _2818 ? _2820 : _2814;
    assign _2805 = _1261[5:5];
    assign _2804 = _2802 == _2885;
    assign _2806 = _2804 ? _2805 : _1067;
    assign _2807 = _2800 ? _2806 : _1067;
    assign _51 = _2807;
    always @(posedge _277) begin
        if (_275)
            _2253 <= _1067;
        else
            _2253 <= _51;
    end
    assign _2823 = _2253 ? _1283 : _2821;
    assign _52 = _2823;
    always @(posedge _277) begin
        if (_275)
            _2814 <= _1283;
        else
            _2814 <= _52;
    end
    assign _2824 = { _2814,
                     _2782,
                     _2769,
                     _2730,
                     _2484 };
    assign _53 = _2824;
    assign _5841 = _53[7:0];
    assign _5840 = _1331[2:0];
    always @* begin
        case (_5840)
        0:
            _5847 <= _5841;
        1:
            _5847 <= _5842;
        2:
            _5847 <= _5843;
        3:
            _5847 <= _5844;
        4:
            _5847 <= _5845;
        default:
            _5847 <= _1283;
        endcase
    end
    assign _5835 = { _1075,
                     _1652 };
    assign _5832 = _1640[4:0];
    assign _5830 = _1640[5:5];
    assign _5833 = { _5830,
                     _1395,
                     _5832 };
    assign _5829 = 8'b01000000;
    assign _5828 = 8'b00100000;
    assign _5827 = 8'b00100100;
    assign _2862 = 1'b1;
    assign _2840 = _1394 & _2839;
    assign _2858 = _2840 & _2857;
    assign _2863 = _2858 ? _2862 : _2861;
    assign _2865 = _2827 ? _1067 : _2863;
    assign _54 = _2865;
    always @(posedge _277) begin
        if (_275)
            _2861 <= _1067;
        else
            _2861 <= _54;
    end
    assign _55 = _2861;
    assign _56 = f_sweeping;
    assign _57 = f_image_valid;
    assign _5825 = { _57,
                     _56,
                     _55,
                     _1690 };
    assign _2875 = 4'b0010;
    assign _2874 = _1331[3:0];
    assign _2876 = _2874 == _2875;
    assign _2877 = _2876 ? _1261 : _1464;
    assign _2878 = _2873 ? _2877 : _1464;
    assign _58 = _2878;
    always @(posedge _277) begin
        if (_275)
            _1464 <= _1283;
        else
            _1464 <= _58;
    end
    assign _2880 = 4'b0001;
    assign _2879 = _1331[3:0];
    assign _2881 = _2879 == _2880;
    assign _2882 = _2881 ? _1261 : _1467;
    assign _2883 = _2873 ? _2882 : _1467;
    assign _59 = _2883;
    always @(posedge _277) begin
        if (_275)
            _1467 <= _1283;
        else
            _1467 <= _59;
    end
    assign _2885 = 4'b0000;
    assign _2884 = _1331[3:0];
    assign _2886 = _2884 == _2885;
    assign _2887 = _2886 ? _1261 : _1470;
    assign _2888 = _2873 ? _2887 : _1470;
    assign _60 = _2888;
    always @(posedge _277) begin
        if (_275)
            _1470 <= _1283;
        else
            _1470 <= _60;
    end
    assign _5823 = _1331[3:0];
    always @* begin
        case (_5823)
        0:
            _5838 <= _1470;
        1:
            _5838 <= _1467;
        2:
            _5838 <= _1464;
        3:
            _5838 <= _5825;
        4:
            _5838 <= _2489;
        5:
            _5838 <= _5827;
        6:
            _5838 <= _5828;
        7:
            _5838 <= _5829;
        8:
            _5838 <= _5508;
        9:
            _5838 <= _5516;
        10:
            _5838 <= _5524;
        11:
            _5838 <= _5532;
        12:
            _5838 <= _5833;
        13:
            _5838 <= _5835;
        14:
            _5838 <= _1283;
        default:
            _5838 <= _1283;
        endcase
    end
    assign _5819 = _63[15:8];
    assign _2928 = _2926 ? _2206 : _2911;
    assign _2910 = f_lane0_out ? _1360 : _2212;
    assign _2911 = _2904 ? _2910 : _2907;
    assign _2929 = _2367 ? _2928 : _2911;
    assign _2931 = _2890 ? _1075 : _2929;
    assign _2933 = _2469 ? _1075 : _2931;
    assign _61 = _2933;
    always @(posedge _277) begin
        if (_275)
            _2907 <= _1075;
        else
            _2907 <= _61;
    end
    assign _2980 = { _613,
                     _616,
                     _619,
                     _622,
                     gnd,
                     _2907 };
    assign _2973 = _2971 ? _2206 : _2956;
    assign _2955 = f_lane1_out ? _1360 : _2212;
    assign _2956 = _2949 ? _2955 : _2952;
    assign _2974 = _2610 ? _2973 : _2956;
    assign _2976 = _2935 ? _1075 : _2974;
    assign _2978 = _2715 ? _1075 : _2976;
    assign _62 = _2978;
    always @(posedge _277) begin
        if (_275)
            _2952 <= _1075;
        else
            _2952 <= _62;
    end
    assign _2979 = { _627,
                     _630,
                     _633,
                     _636,
                     gnd,
                     _2952 };
    assign _2981 = { _2979,
                     _2980 };
    assign _63 = _2981;
    assign _5818 = _63[7:0];
    assign _5817 = _2987[23:16];
    assign _5816 = _2987[15:8];
    assign _2986 = 24'b000000000000000000000000;
    assign _2998 = _66[31:8];
    assign _2995 = 4'b1000;
    assign _2994 = _1331[3:0];
    assign _2996 = _2994 == _2995;
    assign _2992 = _1245 == _1075;
    assign _2990 = _1237 & _1242;
    assign _2993 = _2990 & _2992;
    assign _2997 = _2993 & _2996;
    assign _2999 = _2997 ? _2998 : _2987;
    assign _3000 = _2989 ? _2999 : _2987;
    assign _3001 = _2984 ? _3000 : _2987;
    assign _64 = _3001;
    always @(posedge _277) begin
        if (_275)
            _2987 <= _2986;
        else
            _2987 <= _64;
    end
    assign _5815 = _2987[7:0];
    assign _3002 = 32'b00000000000000000000000000000001;
    assign _3003 = ts_reg + _3002;
    assign _65 = _3003;
    always @(posedge _277) begin
        if (_275)
            ts_reg <= _1250;
        else
            ts_reg <= _65;
    end
    assign _66 = ts_reg;
    assign _5814 = _66[7:0];
    assign _67 = _1203;
    assign _5813 = { _1395,
                     _67 };
    assign _3069 = _3065 ? _3057 : _3068;
    assign _3071 = _2827 ? _1075 : _3069;
    assign _68 = _3071;
    always @(posedge _277) begin
        if (_275)
            _3068 <= _1075;
        else
            _3068 <= _68;
    end
    assign _69 = _3068;
    assign _3064 = ~ _3063;
    assign _3054 = _3005 ? _2206 : _2212;
    assign _3051 = _3031 ? _2218 : _1360;
    assign _3055 = _3021 ? _3054 : _3051;
    assign _3048 = _3038 ? _2230 : _2236;
    assign _3056 = _3035 ? _3055 : _3048;
    assign _3042 = _3041 & _2462;
    assign _3036 = _1356 | _1309;
    assign _3037 = _3036 | _3013;
    assign _3038 = f_sweeping & _3037;
    assign _3043 = _3038 | _3042;
    assign _3032 = ~ f_image_valid;
    assign _3033 = _1383 & _3032;
    assign _3028 = _3024[1:1];
    assign _3030 = _3028 & _3029;
    assign _3079 = _1331[5:5];
    assign _3081 = _3079 == _1067;
    assign _3083 = _3081 ? _1274 : _1395;
    assign _3076 = _1331[5:5];
    assign _3078 = _3076 == _2862;
    assign _3085 = _3078 ? _1275 : _3083;
    assign _3086 = _3074 ? _3085 : _1395;
    assign _70 = _3086;
    always @(posedge _277) begin
        if (_275)
            _3024 <= _1395;
        else
            _3024 <= _70;
    end
    assign _3025 = _3024[0:0];
    assign _3027 = _3025 & _3026;
    assign _3031 = _3027 | _3030;
    assign _3034 = _3031 | _3033;
    assign _71 = _1199;
    always @(posedge _277) begin
        if (_275)
            _1267 <= _1067;
        else
            _1267 <= _71;
    end
    assign _3018 = _1199 | _1267;
    assign _3017 = _1309 & _1311;
    assign _3019 = _3017 & _3018;
    assign _3015 = ~ _1311;
    assign _3012 = _1245 == _2212;
    assign _3007 = _1229 == _1075;
    assign _3008 = _2984 & _3007;
    assign _3009 = _3008 & _1237;
    assign _3010 = _3009 & _1242;
    assign _3013 = _3010 & _3012;
    assign _1333 = 2'b11;
    assign _1332 = _1331[1:0];
    assign _1334 = _1332 == _1333;
    assign _3089 = _1334 ? _2862 : _1067;
    assign _1247 = _1245 == _2212;
    assign _1248 = _1244 & _1247;
    assign _3090 = _1248 ? _3089 : _1067;
    assign _72 = _3090;
    always @(posedge _277) begin
        if (_275)
            _1309 <= _1067;
        else
            _1309 <= _72;
    end
    assign _3014 = _1309 | _3013;
    assign _3016 = _3014 & _3015;
    assign _3020 = _3016 | _3019;
    assign _3004 = ~ _1311;
    assign _3005 = _1356 & _3004;
    assign _3021 = _3005 | _3020;
    assign _3035 = _3021 | _3034;
    assign _3044 = _3035 | _3043;
    assign _3057 = _3044 ? _3056 : _1075;
    assign _3059 = _3057 == _1075;
    assign _3060 = ~ _3059;
    assign _3065 = _3060 & _3064;
    assign _3097 = _3065 ? _2862 : _3063;
    assign _3093 = _1261[3:3];
    assign _3092 = _2802 == _2885;
    assign _3094 = _3092 ? _3093 : _1067;
    assign _3095 = _2800 ? _3094 : _1067;
    assign _73 = _3095;
    always @(posedge _277) begin
        if (_275)
            _2827 <= _1067;
        else
            _2827 <= _73;
    end
    assign _3099 = _2827 ? _1067 : _3097;
    assign _74 = _3099;
    always @(posedge _277) begin
        if (_275)
            _3063 <= _1067;
        else
            _3063 <= _74;
    end
    assign _75 = _3063;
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
    assign _2809 = _1204 == _1207;
    assign _2810 = ~ _2809;
    assign _3100 = ~ _1199;
    assign _3101 = _1196 & _3100;
    assign _78 = _3101;
    always @(posedge _277) begin
        if (_275)
            _1199 <= _1067;
        else
            _1199 <= _78;
    end
    assign _1195 = _1194[2:2];
    assign _1196 = _1191 & _1195;
    assign _2808 = _1196 & _1199;
    assign _2811 = _2808 & _2810;
    assign _3103 = _2811 ? _2862 : _1630;
    assign _3105 = _1387 ? _1067 : _3103;
    assign _79 = _3105;
    always @(posedge _277) begin
        if (_275)
            _1630 <= _1067;
        else
            _1630 <= _79;
    end
    assign _80 = _1630;
    assign _2779 = _95 & _1882;
    assign _3110 = _2779 ? _2862 : _3108;
    assign _3112 = _1387 ? _1067 : _3110;
    assign _81 = _3112;
    always @(posedge _277) begin
        if (_275)
            _3108 <= _1067;
        else
            _3108 <= _81;
    end
    assign _82 = _3108;
    assign _3116 = _223 & _2464;
    assign _2763 = ~ _2762;
    assign _2756 = _2742 & f_eng_push;
    assign _2764 = _2756 & _2763;
    assign _2709 = ~ _2708;
    assign _2705 = _2496 & _2704;
    assign _2710 = _2705 & _2709;
    assign _3113 = _2710 | _2764;
    assign _83 = _3113;
    assign _3114 = f_rx_push & _598;
    assign _3115 = _3114 | _83;
    assign _3117 = _3115 | _3116;
    assign _3119 = _3117 ? _2862 : _1627;
    assign _3121 = _1387 ? _1067 : _3119;
    assign _84 = _3121;
    always @(posedge _277) begin
        if (_275)
            _1627 <= _1067;
        else
            _1627 <= _84;
    end
    assign _85 = _1627;
    assign _5811 = { _85,
                     _82,
                     _80,
                     _76,
                     _75,
                     _69 };
    assign _3122 = 4'b0100;
    assign _3123 = _2802 == _3122;
    assign _3124 = _3123 ? _1261 : _1461;
    assign _3125 = _2800 ? _3124 : _1461;
    assign _86 = _3125;
    always @(posedge _277) begin
        if (_275)
            _1461 <= _1283;
        else
            _1461 <= _86;
    end
    assign _5810 = { _1395,
                     _3206 };
    assign _5808 = { _1395,
                     _3198 };
    assign _5806 = { _1395,
                     _1194 };
    assign _87 = f_in_fetch;
    assign _88 = _2464;
    assign _89 = _1659;
    assign _5803 = ~ _89;
    assign _90 = _1679;
    assign _5802 = ~ _90;
    assign _1591 = _695[60:60];
    assign _1592 = f_in_eval & _1591;
    assign _91 = _1592;
    assign _3134 = _695[61:61];
    assign _3135 = _1393 & _3134;
    assign _3137 = _3135 ? _2862 : _1665;
    assign _3128 = _1261[2:2];
    assign _3127 = _2802 == _2885;
    assign _3129 = _3127 ? _3128 : _1067;
    assign _3130 = _2800 ? _3129 : _1067;
    assign _92 = _3130;
    always @(posedge _277) begin
        if (_275)
            _3133 <= _1067;
        else
            _3133 <= _92;
    end
    assign _3139 = _3133 ? _1067 : _3137;
    assign _3141 = _1387 ? _1067 : _3139;
    assign _93 = _3141;
    always @(posedge _277) begin
        if (_275)
            _1665 <= _1067;
        else
            _1665 <= _93;
    end
    assign _3161 = _96 + _2880;
    assign _3159 = _96 - _2880;
    assign _3162 = _1884 ? _3161 : _3159;
    assign _2190 = ~ _1659;
    assign _3147 = _1331[2:0];
    assign _3149 = _3147 == _2230;
    assign _3145 = _1245 == _2218;
    assign _3146 = _3143 & _3145;
    assign _3150 = _3146 & _3149;
    assign _3153 = _3150 ? _2862 : _1067;
    assign _94 = _3153;
    always @(posedge _277) begin
        if (_275)
            _2189 <= _1067;
        else
            _2189 <= _94;
    end
    assign _2191 = _2189 & _2190;
    assign _1882 = _96 == _2995;
    assign _1883 = ~ _1882;
    always @(posedge _277) begin
        if (_275)
            _3156 <= _1067;
        else
            _3156 <= f_viol_now;
    end
    assign _95 = _3156;
    assign _1884 = _95 & _1883;
    assign _3157 = _1884 ^ _2191;
    assign _3163 = _3157 ? _3162 : _96;
    always @(posedge _277) begin
        if (_275)
            _3166 <= _2885;
        else
            _3166 <= _3163;
    end
    assign _96 = _3166;
    assign _1659 = _96 == _2885;
    assign _1660 = ~ _1659;
    assign _3170 = _1261[4:0];
    assign _3168 = 4'b1101;
    assign _3167 = _1331[3:0];
    assign _3169 = _3167 == _3168;
    assign _3171 = _3169 ? _3170 : _1652;
    assign _3172 = _2873 ? _3171 : _1652;
    assign _97 = _3172;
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
    assign _3177 = _1261[4:0];
    assign _3176 = _1261[7:7];
    assign _3178 = { _3176,
                     _3177 };
    assign _3174 = 4'b1100;
    assign _3173 = _1331[3:0];
    assign _3175 = _3173 == _3174;
    assign _3179 = _3175 ? _3178 : _1640;
    assign _3180 = _2873 ? _3179 : _1640;
    assign _98 = _3180;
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
    assign _3186 = f_policy == _1333;
    assign _3188 = _3186 ? _2862 : _1596;
    assign _3184 = f_policy == _1395;
    assign _3190 = _3184 ? _2862 : _3188;
    assign _3191 = f_viol_now ? _3190 : _1596;
    assign _3192 = _1191 ? _1596 : _3191;
    assign _3182 = _284 == _1275;
    assign _3193 = _3182 ? _3192 : _1596;
    assign _3195 = _1387 ? _1067 : _3193;
    assign _100 = _3195;
    always @(posedge _277) begin
        if (_275)
            _1596 <= _1067;
        else
            _1596 <= _100;
    end
    assign _101 = _1596;
    assign _5735 = _1393 ? _1275 : _284;
    assign _5731 = _3227 ? _1274 : _284;
    assign _5722 = f_policy == _1333;
    assign _5724 = _5722 ? _1395 : _284;
    assign _5721 = f_policy == _1275;
    assign _5726 = _5721 ? _1274 : _5724;
    assign _5720 = f_policy == _1395;
    assign _5728 = _5720 ? _1395 : _5726;
    assign _5729 = f_viol_now ? _5728 : _284;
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
    assign _1172 = _1170 == _2885;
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
    assign _672 = _670 == _2885;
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
    assign _5492 = _351 + _2206;
    assign _3201 = _1261[5:0];
    assign _3200 = _2802 == _2875;
    assign _3202 = _3200 ? _3201 : _3198;
    assign _3203 = _2800 ? _3202 : _3198;
    assign _102 = _3203;
    always @(posedge _277) begin
        if (_275)
            _3198 <= _1639;
        else
            _3198 <= _102;
    end
    assign _3228 = _3227 ? _3225 : _1203;
    assign _3209 = _1261[5:0];
    assign _3207 = 4'b0011;
    assign _3208 = _2802 == _3207;
    assign _3210 = _3208 ? _3209 : _3206;
    assign _3211 = _2800 ? _3210 : _3206;
    assign _103 = _3211;
    always @(posedge _277) begin
        if (_275)
            _3206 <= _1639;
        else
            _3206 <= _103;
    end
    assign _3215 = _1387 ? _3206 : _3214;
    assign _104 = _3215;
    always @(posedge _277) begin
        if (_275)
            _3214 <= _1639;
        else
            _3214 <= _104;
    end
    assign _3218 = f_policy == _1275;
    assign _3219 = _3218 ? _3214 : _1203;
    assign _3220 = f_viol_now ? _3219 : _1203;
    assign _3229 = _1191 ? _3228 : _3220;
    assign _3216 = _284 == _1275;
    assign _3230 = _3216 ? _3229 : _1203;
    assign _3231 = _1387 ? _3198 : _3230;
    assign _105 = _3231;
    always @(posedge _277) begin
        if (_275)
            _1203 <= _1639;
        else
            _1203 <= _105;
    end
    assign _3224 = _712[110:105];
    assign _3223 = _706[110:105];
    assign _3222 = _700[110:105];
    assign _3221 = _300[110:105];
    always @* begin
        case (f_winner)
        0:
            _3225 <= _3221;
        1:
            _3225 <= _3222;
        2:
            _3225 <= _3223;
        default:
            _3225 <= _3224;
        endcase
    end
    assign _3226 = _3225 == _1203;
    assign _3227 = ~ _3226;
    assign _5488 = _3227 ? _1075 : _351;
    assign _5483 = f_policy == _1275;
    assign _5485 = _5483 ? _1075 : _351;
    assign _1614 = f_changed_all & f_watch;
    assign _1616 = _1614 == _1283;
    assign _1617 = ~ _1616;
    assign _1612 = ~ _1191;
    assign _1613 = f_in_eval & _1612;
    assign f_unexp_now = _1613 & _1617;
    assign _3235 = ~ f_amb_now;
    assign _3236 = _1611 & _3235;
    assign _3238 = _3236 ? _2862 : _3234;
    assign _3239 = _1191 ? _3234 : _3238;
    assign _3234 = _1394 ? _1067 : _1609;
    assign _3232 = _284 == _1275;
    assign _3240 = _3232 ? _3239 : _3234;
    assign _106 = _3240;
    always @(posedge _277) begin
        if (_275)
            _1609 <= _1067;
        else
            _1609 <= _106;
    end
    assign _1610 = ~ _1609;
    assign _5474 = 16'b0000000000000001;
    assign _5475 = _335 + _5474;
    assign _5471 = _335 == _1064;
    assign _5472 = ~ _5471;
    assign _5473 = _5432 & _5472;
    assign _5476 = _5473 ? _5475 : _335;
    assign _5416 = _695[26:24];
    assign _5414 = _712[93:91];
    assign _5413 = _706[93:91];
    assign _5412 = _700[93:91];
    assign _5411 = _300[93:91];
    assign _1000 = f_chgmask2 & f_multi_eff;
    assign _1002 = _1000 == _1283;
    assign _993 = _950 == _1064;
    assign _989 = _950 == _1174;
    assign _990 = _989 & _970;
    assign _987 = _886 == _946;
    assign _991 = _987 | _990;
    assign _994 = _885 ? _993 : _991;
    assign _984 = _601[3:0];
    assign _986 = _984 == _2885;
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
    assign _3245 = _320 & f_chg_now;
    assign _3246 = _688 | _3245;
    assign _3242 = _284 == _1275;
    assign _3244 = _3242 ? _1283 : _688;
    assign _3241 = _284 == _1274;
    assign _3247 = _3241 ? _3246 : _3244;
    assign _3249 = _1387 ? _1283 : _3247;
    assign _107 = _3249;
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
    assign _848 = _846 == _2885;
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
    assign _3250 = _1194[1:0];
    assign _3251 = _1387 ? _3250 : _643;
    assign _108 = _3251;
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
    assign _3255 = _2971 ? _2862 : _3253;
    assign _3253 = _2949 ? _2862 : _636;
    assign _3256 = _2610 ? _3255 : _3253;
    assign _3258 = _2935 ? _1067 : _3256;
    assign _3260 = _2715 ? _1067 : _3258;
    assign _109 = _3260;
    always @(posedge _277) begin
        if (_275)
            _636 <= _1067;
        else
            _636 <= _109;
    end
    assign _3275 = _3267 ^ _3274;
    assign _3283 = _3275 & _3282;
    assign _3285 = _3283 == _1174;
    assign _3262 = ~ _3261;
    assign _3286 = _3262 & _3285;
    assign _3288 = _3286 ? _2862 : _633;
    assign _3289 = _2624 ? _3288 : _633;
    assign _3290 = _2971 ? _633 : _3289;
    assign _3291 = _2610 ? _3290 : _633;
    assign _3293 = _2935 ? _1067 : _3291;
    assign _3295 = _2715 ? _1067 : _3293;
    assign _110 = _3295;
    always @(posedge _277) begin
        if (_275)
            _633 <= _1067;
        else
            _633 <= _110;
    end
    assign _3303 = _218[1:1];
    assign _3304 = ~ _3303;
    assign _3299 = _1331[4:0];
    assign _3301 = _3299 == _1798;
    assign _3296 = _1331[5:5];
    assign _3298 = _3296 == _2862;
    assign _3302 = _3298 & _3301;
    assign _3305 = _3302 & _3304;
    assign _3306 = _3305 ? _1261 : _3281;
    assign _3307 = _3074 ? _3306 : _3281;
    assign _111 = _3307;
    always @(posedge _277) begin
        if (_275)
            _3281 <= _1283;
        else
            _3281 <= _111;
    end
    assign _3315 = _218[1:1];
    assign _3316 = ~ _3315;
    assign _3311 = _1331[4:0];
    assign _3313 = _3311 == _1804;
    assign _3308 = _1331[5:5];
    assign _3310 = _3308 == _2862;
    assign _3314 = _3310 & _3313;
    assign _3317 = _3314 & _3316;
    assign _3318 = _3317 ? _1261 : _3278;
    assign _3319 = _3074 ? _3318 : _3278;
    assign _112 = _3319;
    always @(posedge _277) begin
        if (_275)
            _3278 <= _1283;
        else
            _3278 <= _112;
    end
    assign _3282 = { _3278,
                     _3281 };
    assign _3327 = _218[1:1];
    assign _3328 = ~ _3327;
    assign _3323 = _1331[4:0];
    assign _3325 = _3323 == _1786;
    assign _3320 = _1331[5:5];
    assign _3322 = _3320 == _2862;
    assign _3326 = _3322 & _3325;
    assign _3329 = _3326 & _3328;
    assign _3330 = _3329 ? _1261 : _3273;
    assign _3331 = _3074 ? _3330 : _3273;
    assign _113 = _3331;
    always @(posedge _277) begin
        if (_275)
            _3273 <= _1283;
        else
            _3273 <= _113;
    end
    assign _3339 = _218[1:1];
    assign _3340 = ~ _3339;
    assign _3335 = _1331[4:0];
    assign _3337 = _3335 == _1792;
    assign _3332 = _1331[5:5];
    assign _3334 = _3332 == _2862;
    assign _3338 = _3334 & _3337;
    assign _3341 = _3338 & _3340;
    assign _3342 = _3341 ? _1261 : _3270;
    assign _3343 = _3074 ? _3342 : _3270;
    assign _114 = _3343;
    always @(posedge _277) begin
        if (_275)
            _3270 <= _1283;
        else
            _3270 <= _114;
    end
    assign _3274 = { _3270,
                     _3273 };
    assign _3382 = g_crc_0[31:16];
    assign _3383 = _3382 ^ _3274;
    assign _3384 = _3383 & _3282;
    assign _3386 = _3384 == _1174;
    assign _3357 = _2962 == _3356;
    assign _3358 = ~ _3357;
    assign _3360 = _3350 ? _3359 : g_crc_bad;
    assign _3361 = _2624 ? _3360 : g_crc_bad;
    assign _3362 = _2971 ? g_crc_bad : _3361;
    assign _3363 = _2610 ? _3362 : g_crc_bad;
    assign _3365 = _2935 ? _1067 : _3363;
    assign _115 = _3365;
    always @(posedge _277) begin
        if (_275)
            g_crc_bad <= _1067;
        else
            g_crc_bad <= _115;
    end
    assign _3359 = g_crc_bad | _3358;
    assign _3376 = ~ _3359;
    assign _3374 = 6'b000001;
    assign _3375 = g_left_0 == _3374;
    assign _3377 = _3375 ? _3376 : _630;
    assign _3378 = _3350 ? _3377 : _630;
    assign _3379 = _2624 ? _3378 : _630;
    assign _3380 = _2971 ? _630 : _3379;
    assign _3381 = _2610 ? _3380 : _630;
    assign _3369 = ~ _2715;
    assign _3367 = ~ _2935;
    assign _3366 = _2665 & _3261;
    assign _3368 = _3366 & _3367;
    assign _3370 = _3368 & _3369;
    assign _116 = _3370;
    always @(posedge _277) begin
        if (_275)
            g_resid_chk <= _1067;
        else
            g_resid_chk <= _116;
    end
    assign _3387 = g_resid_chk ? _3386 : _3381;
    assign _3389 = _2935 ? _1067 : _3387;
    assign _3391 = _2715 ? _1067 : _3389;
    assign _117 = _3391;
    always @(posedge _277) begin
        if (_275)
            _630 <= _1067;
        else
            _630 <= _117;
    end
    assign _3395 = _2926 ? _2862 : _3393;
    assign _3393 = _2904 ? _2862 : _622;
    assign _3396 = _2367 ? _3395 : _3393;
    assign _3398 = _2890 ? _1067 : _3396;
    assign _3400 = _2469 ? _1067 : _3398;
    assign _118 = _3400;
    always @(posedge _277) begin
        if (_275)
            _622 <= _1067;
        else
            _622 <= _118;
    end
    assign _3415 = _3407 ^ _3414;
    assign _3423 = _3415 & _3422;
    assign _3425 = _3423 == _1174;
    assign _3402 = ~ _3401;
    assign _3426 = _3402 & _3425;
    assign _3428 = _3426 ? _2862 : _619;
    assign _3429 = _2381 ? _3428 : _619;
    assign _3430 = _2926 ? _619 : _3429;
    assign _3431 = _2367 ? _3430 : _619;
    assign _3433 = _2890 ? _1067 : _3431;
    assign _3435 = _2469 ? _1067 : _3433;
    assign _119 = _3435;
    always @(posedge _277) begin
        if (_275)
            _619 <= _1067;
        else
            _619 <= _119;
    end
    assign _3443 = _218[0:0];
    assign _3444 = ~ _3443;
    assign _3439 = _1331[4:0];
    assign _3441 = _3439 == _1798;
    assign _3436 = _1331[5:5];
    assign _3438 = _3436 == _1067;
    assign _3442 = _3438 & _3441;
    assign _3445 = _3442 & _3444;
    assign _3446 = _3445 ? _1261 : _3421;
    assign _3447 = _3074 ? _3446 : _3421;
    assign _120 = _3447;
    always @(posedge _277) begin
        if (_275)
            _3421 <= _1283;
        else
            _3421 <= _120;
    end
    assign _3455 = _218[0:0];
    assign _3456 = ~ _3455;
    assign _3451 = _1331[4:0];
    assign _3453 = _3451 == _1804;
    assign _3448 = _1331[5:5];
    assign _3450 = _3448 == _1067;
    assign _3454 = _3450 & _3453;
    assign _3457 = _3454 & _3456;
    assign _3458 = _3457 ? _1261 : _3418;
    assign _3459 = _3074 ? _3458 : _3418;
    assign _121 = _3459;
    always @(posedge _277) begin
        if (_275)
            _3418 <= _1283;
        else
            _3418 <= _121;
    end
    assign _3422 = { _3418,
                     _3421 };
    assign _3467 = _218[0:0];
    assign _3468 = ~ _3467;
    assign _3463 = _1331[4:0];
    assign _3465 = _3463 == _1786;
    assign _3460 = _1331[5:5];
    assign _3462 = _3460 == _1067;
    assign _3466 = _3462 & _3465;
    assign _3469 = _3466 & _3468;
    assign _3470 = _3469 ? _1261 : _3413;
    assign _3471 = _3074 ? _3470 : _3413;
    assign _122 = _3471;
    always @(posedge _277) begin
        if (_275)
            _3413 <= _1283;
        else
            _3413 <= _122;
    end
    assign _3479 = _218[0:0];
    assign _3480 = ~ _3479;
    assign _3475 = _1331[4:0];
    assign _3477 = _3475 == _1792;
    assign _3472 = _1331[5:5];
    assign _3474 = _3472 == _1067;
    assign _3478 = _3474 & _3477;
    assign _3481 = _3478 & _3480;
    assign _3482 = _3481 ? _1261 : _3410;
    assign _3483 = _3074 ? _3482 : _3410;
    assign _123 = _3483;
    always @(posedge _277) begin
        if (_275)
            _3410 <= _1283;
        else
            _3410 <= _123;
    end
    assign _3414 = { _3410,
                     _3413 };
    assign _3522 = g_crc[31:16];
    assign _3523 = _3522 ^ _3414;
    assign _3524 = _3523 & _3422;
    assign _3526 = _3524 == _1174;
    assign _3497 = _2917 == _3496;
    assign _3498 = ~ _3497;
    assign _3500 = _3490 ? _3499 : g_crc_bad_0;
    assign _3501 = _2381 ? _3500 : g_crc_bad_0;
    assign _3502 = _2926 ? g_crc_bad_0 : _3501;
    assign _3503 = _2367 ? _3502 : g_crc_bad_0;
    assign _3505 = _2890 ? _1067 : _3503;
    assign _124 = _3505;
    always @(posedge _277) begin
        if (_275)
            g_crc_bad_0 <= _1067;
        else
            g_crc_bad_0 <= _124;
    end
    assign _3499 = g_crc_bad_0 | _3498;
    assign _3516 = ~ _3499;
    assign _3515 = g_left == _3374;
    assign _3517 = _3515 ? _3516 : _616;
    assign _3518 = _3490 ? _3517 : _616;
    assign _3519 = _2381 ? _3518 : _616;
    assign _3520 = _2926 ? _616 : _3519;
    assign _3521 = _2367 ? _3520 : _616;
    assign _3509 = ~ _2469;
    assign _3507 = ~ _2890;
    assign _3506 = _2422 & _3401;
    assign _3508 = _3506 & _3507;
    assign _3510 = _3508 & _3509;
    assign _125 = _3510;
    always @(posedge _277) begin
        if (_275)
            g_resid_chk_0 <= _1067;
        else
            g_resid_chk_0 <= _125;
    end
    assign _3527 = g_resid_chk_0 ? _3526 : _3521;
    assign _3529 = _2890 ? _1067 : _3527;
    assign _3531 = _2469 ? _1067 : _3529;
    assign _126 = _3531;
    always @(posedge _277) begin
        if (_275)
            _616 <= _1067;
        else
            _616 <= _126;
    end
    assign _3532 = 4'b0101;
    assign _3533 = _2802 == _3532;
    assign _3534 = _3533 ? _1261 : _606;
    assign _3535 = _2800 ? _3534 : _606;
    assign _127 = _3535;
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
    assign _3540 = _601[10:10];
    assign _3539 = _601[12:12];
    assign _3541 = _3539 ^ _3540;
    assign _3538 = _601[13:13];
    assign _3542 = _3538 ^ _3541;
    assign _3537 = _601[15:15];
    assign _3543 = _3537 ^ _3542;
    assign _3536 = _601[14:0];
    assign _3544 = { _3536,
                     _3543 };
    assign _128 = _3544;
    always @(posedge _277) begin
        if (_275)
            _601 <= _600;
        else
            _601 <= _128;
    end
    assign _602 = _601[0:0];
    assign _597 = 6'b100000;
    assign _3563 = _131 + _3374;
    assign _3561 = _131 - _3374;
    assign _3564 = _1668 ? _3563 : _3561;
    assign _1679 = _131 == _1639;
    assign _1680 = ~ _1679;
    assign _3546 = _1245 == _2230;
    assign _3142 = _1232 & _1237;
    assign _3143 = _3142 & _1242;
    assign _3547 = _3143 & _3546;
    assign _3550 = _3547 ? _2862 : _1067;
    assign _129 = _3550;
    always @(posedge _277) begin
        if (_275)
            _1677 <= _1067;
        else
            _1677 <= _129;
    end
    assign _1681 = _1677 & _1680;
    assign _1667 = ~ _598;
    assign _3557 = ~ _3556;
    assign _3553 = _2742 | f_eng_push;
    assign _3551 = _2496 | _2704;
    assign _3552 = _2461 | _3551;
    assign _3554 = _3552 | _3553;
    assign _3558 = _3554 & _3557;
    assign f_rx_push = _3558;
    assign _1668 = f_rx_push & _1667;
    assign _3559 = _1668 ^ _1681;
    assign _3565 = _3559 ? _3564 : _131;
    always @(posedge _277) begin
        if (_275)
            _3568 <= _1639;
        else
            _3568 <= _3565;
    end
    assign _131 = _3568;
    assign _598 = _131 == _597;
    assign _594 = _593[0:0];
    assign _5227 = _589[7:1];
    assign _5228 = { vdd,
                     _5227 };
    assign _5225 = _5217[7:7];
    assign _5224 = _5217[6:6];
    assign _5223 = _5217[5:5];
    assign _5222 = _5217[4:4];
    assign _5221 = _5217[3:3];
    assign _5220 = _5217[2:2];
    assign _5219 = _5217[1:1];
    assign _5218 = _5217[0:0];
    assign _5226 = { _5218,
                     _5219,
                     _5220,
                     _5221,
                     _5222,
                     _5223,
                     _5224,
                     _5225 };
    assign _5210 = _224 + _3374;
    assign _5208 = _224 - _3374;
    assign _5211 = _3595 ? _5210 : _5208;
    assign _2464 = _224 == _597;
    assign _3594 = ~ _2464;
    assign _3591 = ~ _2462;
    assign _3574 = _3571 ? _2862 : _1067;
    assign _132 = _3574;
    always @(posedge _277) begin
        if (_275)
            _3041 <= _1067;
        else
            _3041 <= _132;
    end
    assign _3592 = _3041 & _3591;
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
    always @(posedge _277) begin
        if (_275)
            _2460 <= _1067;
        else
            _2460 <= _2457;
    end
    assign _2421 = g_bitpos == _2242;
    assign _2408 = g_cnt[5:0];
    assign _2413 = _2408 < _2412;
    assign _2414 = ~ _2413;
    assign _2404 = g_cnt[15:6];
    assign _2406 = _2404 == _1079;
    assign _2407 = ~ _2406;
    assign _2415 = _2407 | _2414;
    assign _5193 = ~ _2261;
    assign _5194 = _2259 & _5193;
    assign _5197 = _5194 ? _1274 : _1275;
    assign _5186 = ~ _2443;
    assign _5187 = _2435 & _5186;
    assign _5188 = _613 | _5187;
    assign _5189 = _5188 | _5178;
    assign _5191 = _5189 ? _1275 : _5185;
    assign _5172 = g_run + _2206;
    assign _5169 = g_run + _2206;
    assign _5165 = vdd == g_last;
    assign _5163 = g_run == _1075;
    assign _5164 = ~ _5163;
    assign _5166 = _5164 & _5165;
    assign _5170 = _5166 ? _5169 : _2206;
    assign _5161 = _2371 == _1275;
    assign _5173 = _5161 ? _5172 : _5170;
    assign _5174 = _5173 == _2378;
    assign _5155 = g_run + _2206;
    assign _5151 = gnd == g_last;
    assign _5149 = g_run == _1075;
    assign _5150 = ~ _5149;
    assign _5152 = _5150 & _5151;
    assign _5156 = _5152 ? _5155 : _2206;
    assign _5147 = _2371 == _1275;
    assign _5158 = _5147 ? _1075 : _5156;
    assign _5159 = _5158 == _2378;
    assign _5175 = _2917 ? _5174 : _5159;
    assign _5176 = _2374 & _5175;
    assign _5177 = ~ _5176;
    assign _5143 = g_left == _3374;
    assign _5141 = g_left == _1639;
    assign _5144 = _3490 ? _5143 : _5141;
    assign _5136 = g_cnt + _5474;
    assign _5137 = _5136 == _2401;
    assign _5134 = g_cnt == _2401;
    assign _5138 = _2403 ? _5137 : _5134;
    assign _5132 = ~ _2926;
    assign _5133 = _2367 & _5132;
    assign _5139 = _5133 & _5138;
    assign _5145 = _5139 & _5144;
    assign _5178 = _5145 & _5177;
    assign _5180 = _5178 ? _1333 : _5131;
    assign _5182 = _2926 ? _1395 : _5180;
    assign _5128 = _2443 ? _5126 : _1333;
    assign _5124 = _2286 & _2284;
    assign _5126 = _5124 ? _1275 : g_mode_0;
    assign _5129 = _2435 ? _5128 : _5126;
    assign _3814 = _2443 ? _3813 : _3577;
    assign _3815 = _2435 ? _3814 : _3577;
    assign _133 = _3815;
    always @(posedge _277) begin
        if (_275)
            _3577 <= _1067;
        else
            _3577 <= _133;
    end
    assign _3827 = ~ _3813;
    assign _3825 = ~ f_lane0_out;
    assign _3826 = _3813 ? f_lane0_out : _3825;
    always @* begin
        case (_2287)
        0:
            _3828 <= _3813;
        1:
            _3828 <= _3826;
        2:
            _3828 <= _3827;
        default:
            _3828 <= _3813;
        endcase
    end
    assign _3829 = _2443 ? _3828 : _2862;
    assign _3830 = _2435 ? _3829 : f_lane0_out;
    assign _3822 = ~ _2434;
    assign _3819 = _2287 == _1275;
    assign _3816 = ~ _2259;
    assign _3817 = _2255 & _3816;
    assign _3820 = _3817 & _3819;
    assign _3821 = _3820 & _2366;
    assign _3823 = _3821 & _3822;
    assign _3831 = _3823 ? _3577 : _3830;
    assign _3833 = _2904 ? _2862 : _3831;
    assign _3835 = _2424 ? _2862 : _3833;
    assign _3837 = _2890 ? _2862 : _3835;
    assign _3839 = _2469 ? _2862 : _3837;
    assign _134 = _3839;
    always @(posedge _277) begin
        if (_275)
            f_lane0_out <= vdd;
        else
            f_lane0_out <= _134;
    end
    assign _2902 = _2277 == f_lane0_out;
    assign _2903 = ~ _2902;
    assign _2342 = _2327 == _1174;
    assign _2339 = _2338 == _2327;
    assign _2332 = _2296 == _2327;
    assign _2340 = _2331 ? _2339 : _2332;
    assign _2343 = _2292 ? _2342 : _2340;
    assign _2366 = _2261 ? _2365 : _2343;
    assign _2898 = _2287 == _1275;
    assign _2899 = ~ _2898;
    assign _2895 = ~ _2261;
    assign _2893 = _2258[6:6];
    assign _3026 = _2286 | _2255;
    assign _5099 = ~ _2504;
    assign _5100 = _2502 & _5099;
    assign _5103 = _5100 ? _1274 : _1275;
    assign _5092 = ~ _2686;
    assign _5093 = _2678 & _5092;
    assign _5094 = _627 | _5093;
    assign _5095 = _5094 | _5084;
    assign _5097 = _5095 ? _1275 : _5091;
    assign _5078 = g_run_0 + _2206;
    assign _5075 = g_run_0 + _2206;
    assign _5071 = vdd == g_last_0;
    assign _5069 = g_run_0 == _1075;
    assign _5070 = ~ _5069;
    assign _5072 = _5070 & _5071;
    assign _5076 = _5072 ? _5075 : _2206;
    assign _5067 = _2614 == _1275;
    assign _5079 = _5067 ? _5078 : _5076;
    assign _5080 = _5079 == _2621;
    assign _5061 = g_run_0 + _2206;
    assign _5057 = gnd == g_last_0;
    assign _5055 = g_run_0 == _1075;
    assign _5056 = ~ _5055;
    assign _5058 = _5056 & _5057;
    assign _5062 = _5058 ? _5061 : _2206;
    assign _5053 = _2614 == _1275;
    assign _5064 = _5053 ? _1075 : _5062;
    assign _5065 = _5064 == _2621;
    assign _5081 = _2962 ? _5080 : _5065;
    assign _5082 = _2617 & _5081;
    assign _5083 = ~ _5082;
    assign _5049 = g_left_0 == _3374;
    assign _5047 = g_left_0 == _1639;
    assign _5050 = _3350 ? _5049 : _5047;
    assign _5042 = g_cnt_0 + _5474;
    assign _5043 = _5042 == _2644;
    assign _5040 = g_cnt_0 == _2644;
    assign _5044 = _2646 ? _5043 : _5040;
    assign _5038 = ~ _2971;
    assign _5039 = _2610 & _5038;
    assign _5045 = _5039 & _5044;
    assign _5051 = _5045 & _5050;
    assign _5084 = _5051 & _5083;
    assign _5086 = _5084 ? _1333 : _5037;
    assign _5088 = _2971 ? _1395 : _5086;
    assign _5034 = _2686 ? _5032 : _1333;
    assign _5030 = _2529 & _2527;
    assign _5032 = _5030 ? _1275 : g_mode;
    assign _5035 = _2678 ? _5034 : _5032;
    assign _3871 = _2686 ? _3870 : _3842;
    assign _3872 = _2678 ? _3871 : _3842;
    assign _135 = _3872;
    always @(posedge _277) begin
        if (_275)
            _3842 <= _1067;
        else
            _3842 <= _135;
    end
    assign _4897 = ~ _3870;
    assign _4895 = ~ f_lane1_out;
    assign _4896 = _3870 ? f_lane1_out : _4895;
    always @* begin
        case (_2530)
        0:
            _4898 <= _3870;
        1:
            _4898 <= _4896;
        2:
            _4898 <= _4897;
        default:
            _4898 <= _3870;
        endcase
    end
    assign _2621 = _2613[4:2];
    assign _4867 = g_run_0 + _2206;
    assign _4868 = _2962 ? _4867 : _1075;
    assign _4863 = g_run_0 + _2206;
    assign _4859 = _2962 == g_last_0;
    assign _4857 = g_run_0 == _1075;
    assign _4858 = ~ _4857;
    assign _4860 = _4858 & _4859;
    assign _4864 = _4860 ? _4863 : _2206;
    assign _4855 = _2614 == _1275;
    assign _4869 = _4855 ? _4868 : _4864;
    assign _4870 = _2971 ? _4853 : _4869;
    assign _4849 = g_run_0 + _2206;
    assign _4850 = _3870 ? _4849 : _1075;
    assign _4845 = g_run_0 + _2206;
    assign _3867 = _3859[7:7];
    assign _3866 = _3859[6:6];
    assign _3865 = _3859[5:5];
    assign _3864 = _3859[4:4];
    assign _3863 = _3859[3:3];
    assign _3862 = _3859[2:2];
    assign _3861 = _3859[1:1];
    assign _3857 = _3849[7:7];
    assign _3856 = _3849[6:6];
    assign _3855 = _3849[5:5];
    assign _3854 = _3849[4:4];
    assign _3853 = _3849[3:3];
    assign _3852 = _3849[2:2];
    assign _3851 = _3849[1:1];
    assign _3786 = _3598 == _1876;
    assign _3787 = _3595 & _3786;
    always @(posedge _277) begin
        if (_275)
            _3788 <= _1283;
        else
            if (_3787)
                _3788 <= _3588;
    end
    assign _3780 = _3598 == _1870;
    assign _3781 = _3595 & _3780;
    always @(posedge _277) begin
        if (_275)
            _3782 <= _1283;
        else
            if (_3781)
                _3782 <= _3588;
    end
    assign _3774 = _3598 == _1864;
    assign _3775 = _3595 & _3774;
    always @(posedge _277) begin
        if (_275)
            _3776 <= _1283;
        else
            if (_3775)
                _3776 <= _3588;
    end
    assign _3768 = _3598 == _1858;
    assign _3769 = _3595 & _3768;
    always @(posedge _277) begin
        if (_275)
            _3770 <= _1283;
        else
            if (_3769)
                _3770 <= _3588;
    end
    assign _3762 = _3598 == _1852;
    assign _3763 = _3595 & _3762;
    always @(posedge _277) begin
        if (_275)
            _3764 <= _1283;
        else
            if (_3763)
                _3764 <= _3588;
    end
    assign _3756 = _3598 == _1846;
    assign _3757 = _3595 & _3756;
    always @(posedge _277) begin
        if (_275)
            _3758 <= _1283;
        else
            if (_3757)
                _3758 <= _3588;
    end
    assign _3750 = _3598 == _1840;
    assign _3751 = _3595 & _3750;
    always @(posedge _277) begin
        if (_275)
            _3752 <= _1283;
        else
            if (_3751)
                _3752 <= _3588;
    end
    assign _3744 = _3598 == _1834;
    assign _3745 = _3595 & _3744;
    always @(posedge _277) begin
        if (_275)
            _3746 <= _1283;
        else
            if (_3745)
                _3746 <= _3588;
    end
    assign _3738 = _3598 == _1828;
    assign _3739 = _3595 & _3738;
    always @(posedge _277) begin
        if (_275)
            _3740 <= _1283;
        else
            if (_3739)
                _3740 <= _3588;
    end
    assign _3732 = _3598 == _1822;
    assign _3733 = _3595 & _3732;
    always @(posedge _277) begin
        if (_275)
            _3734 <= _1283;
        else
            if (_3733)
                _3734 <= _3588;
    end
    assign _3726 = _3598 == _1816;
    assign _3727 = _3595 & _3726;
    always @(posedge _277) begin
        if (_275)
            _3728 <= _1283;
        else
            if (_3727)
                _3728 <= _3588;
    end
    assign _3720 = _3598 == _1810;
    assign _3721 = _3595 & _3720;
    always @(posedge _277) begin
        if (_275)
            _3722 <= _1283;
        else
            if (_3721)
                _3722 <= _3588;
    end
    assign _3714 = _3598 == _1804;
    assign _3715 = _3595 & _3714;
    always @(posedge _277) begin
        if (_275)
            _3716 <= _1283;
        else
            if (_3715)
                _3716 <= _3588;
    end
    assign _3708 = _3598 == _1798;
    assign _3709 = _3595 & _3708;
    always @(posedge _277) begin
        if (_275)
            _3710 <= _1283;
        else
            if (_3709)
                _3710 <= _3588;
    end
    assign _3702 = _3598 == _1792;
    assign _3703 = _3595 & _3702;
    always @(posedge _277) begin
        if (_275)
            _3704 <= _1283;
        else
            if (_3703)
                _3704 <= _3588;
    end
    assign _3696 = _3598 == _1786;
    assign _3697 = _3595 & _3696;
    always @(posedge _277) begin
        if (_275)
            _3698 <= _1283;
        else
            if (_3697)
                _3698 <= _3588;
    end
    assign _3690 = _3598 == _1780;
    assign _3691 = _3595 & _3690;
    always @(posedge _277) begin
        if (_275)
            _3692 <= _1283;
        else
            if (_3691)
                _3692 <= _3588;
    end
    assign _3684 = _3598 == _1774;
    assign _3685 = _3595 & _3684;
    always @(posedge _277) begin
        if (_275)
            _3686 <= _1283;
        else
            if (_3685)
                _3686 <= _3588;
    end
    assign _3678 = _3598 == _1768;
    assign _3679 = _3595 & _3678;
    always @(posedge _277) begin
        if (_275)
            _3680 <= _1283;
        else
            if (_3679)
                _3680 <= _3588;
    end
    assign _3672 = _3598 == _1762;
    assign _3673 = _3595 & _3672;
    always @(posedge _277) begin
        if (_275)
            _3674 <= _1283;
        else
            if (_3673)
                _3674 <= _3588;
    end
    assign _3666 = _3598 == _1756;
    assign _3667 = _3595 & _3666;
    always @(posedge _277) begin
        if (_275)
            _3668 <= _1283;
        else
            if (_3667)
                _3668 <= _3588;
    end
    assign _3660 = _3598 == _1750;
    assign _3661 = _3595 & _3660;
    always @(posedge _277) begin
        if (_275)
            _3662 <= _1283;
        else
            if (_3661)
                _3662 <= _3588;
    end
    assign _3654 = _3598 == _1744;
    assign _3655 = _3595 & _3654;
    always @(posedge _277) begin
        if (_275)
            _3656 <= _1283;
        else
            if (_3655)
                _3656 <= _3588;
    end
    assign _3648 = _3598 == _1738;
    assign _3649 = _3595 & _3648;
    always @(posedge _277) begin
        if (_275)
            _3650 <= _1283;
        else
            if (_3649)
                _3650 <= _3588;
    end
    assign _3642 = _3598 == _1732;
    assign _3643 = _3595 & _3642;
    always @(posedge _277) begin
        if (_275)
            _3644 <= _1283;
        else
            if (_3643)
                _3644 <= _3588;
    end
    assign _3636 = _3598 == _1726;
    assign _3637 = _3595 & _3636;
    always @(posedge _277) begin
        if (_275)
            _3638 <= _1283;
        else
            if (_3637)
                _3638 <= _3588;
    end
    assign _3630 = _3598 == _1720;
    assign _3631 = _3595 & _3630;
    always @(posedge _277) begin
        if (_275)
            _3632 <= _1283;
        else
            if (_3631)
                _3632 <= _3588;
    end
    assign _3624 = _3598 == _1714;
    assign _3625 = _3595 & _3624;
    always @(posedge _277) begin
        if (_275)
            _3626 <= _1283;
        else
            if (_3625)
                _3626 <= _3588;
    end
    assign _3618 = _3598 == _1708;
    assign _3619 = _3595 & _3618;
    always @(posedge _277) begin
        if (_275)
            _3620 <= _1283;
        else
            if (_3619)
                _3620 <= _3588;
    end
    assign _3612 = _3598 == _1702;
    assign _3613 = _3595 & _3612;
    always @(posedge _277) begin
        if (_275)
            _3614 <= _1283;
        else
            if (_3613)
                _3614 <= _3588;
    end
    assign _3606 = _3598 == _1696;
    assign _3607 = _3595 & _3606;
    always @(posedge _277) begin
        if (_275)
            _3608 <= _1283;
        else
            if (_3607)
                _3608 <= _3588;
    end
    assign _3874 = _3598 + _1696;
    assign _3875 = _3595 ? _3874 : _3598;
    assign _136 = _3875;
    always @(posedge _277) begin
        if (_275)
            _3598 <= _1690;
        else
            _3598 <= _136;
    end
    assign _3600 = _3598 == _1690;
    assign _3601 = _3595 & _3600;
    assign _3938 = _2422 ? _3937 : g_byte;
    assign _3889 = _3888 ? _3886 : _3880;
    assign _3887 = _3877 ? _3886 : _3880;
    assign _3890 = _2708 ? _3889 : _3887;
    assign _137 = _3890;
    always @(posedge _277) begin
        if (_275)
            _3880 <= _1283;
        else
            _3880 <= _137;
    end
    assign _3886 = _2665 ? _3885 : g_byte_0;
    assign _3931 = _2496 ? _3880 : _3886;
    assign _3898 = _3897 ? _593 : _3895;
    assign _3896 = _3892 ? _593 : _3895;
    assign _3899 = _2762 ? _3898 : _3896;
    assign _138 = _3899;
    always @(posedge _277) begin
        if (_275)
            _3895 <= _1283;
        else
            _3895 <= _138;
    end
    assign _3916 = _593[6:0];
    assign _3917 = { _3916,
                     _3913 };
    assign _3914 = _593[7:1];
    assign _3912 = _307[7:7];
    assign _3911 = _307[6:6];
    assign _3910 = _307[5:5];
    assign _3909 = _307[4:4];
    assign _3908 = _307[3:3];
    assign _3907 = _307[2:2];
    assign _3906 = _307[1:1];
    assign _3905 = _307[0:0];
    assign _3903 = _712[102:100];
    assign _3902 = _706[102:100];
    assign _3901 = _700[102:100];
    assign _3900 = _300[102:100];
    always @* begin
        case (f_winner)
        0:
            _3904 <= _3900;
        1:
            _3904 <= _3901;
        2:
            _3904 <= _3902;
        default:
            _3904 <= _3903;
        endcase
    end
    always @* begin
        case (_3904)
        0:
            _3913 <= _3905;
        1:
            _3913 <= _3906;
        2:
            _3913 <= _3907;
        3:
            _3913 <= _3908;
        4:
            _3913 <= _3909;
        5:
            _3913 <= _3910;
        6:
            _3913 <= _3911;
        default:
            _3913 <= _3912;
        endcase
    end
    assign _3915 = { _3913,
                     _3914 };
    always @* begin
        case (_2749)
        0:
            _3918 <= _593;
        1:
            _3918 <= _3915;
        2:
            _3918 <= _3917;
        default:
            _3918 <= _593;
        endcase
    end
    assign _3919 = _1394 ? _3918 : _593;
    assign _139 = _3919;
    always @(posedge _277) begin
        if (_275)
            _593 <= _1283;
        else
            _593 <= _139;
    end
    assign _3897 = _2742 & f_eng_push;
    assign _3923 = _3897 ? _2742 : _1067;
    assign _3891 = ~ _2742;
    assign _3892 = _3891 & f_eng_push;
    assign _3921 = _3892 ? _2862 : _2742;
    assign _2746 = _712[97:96];
    assign _2745 = _706[97:96];
    assign _2744 = _700[97:96];
    assign _2743 = _300[97:96];
    always @* begin
        case (f_winner)
        0:
            _2747 <= _2743;
        1:
            _2747 <= _2744;
        2:
            _2747 <= _2745;
        default:
            _2747 <= _2746;
        endcase
    end
    assign _2749 = _1393 ? _1395 : _2747;
    assign _2751 = _2749 == _1333;
    assign _2752 = _1394 & _2751;
    always @(posedge _277) begin
        if (_275)
            f_eng_push <= _1067;
        else
            f_eng_push <= _2752;
    end
    assign _2761 = _2742 | f_eng_push;
    assign _2758 = _2496 | _2704;
    assign _2759 = ~ _2758;
    assign _2757 = ~ _2461;
    assign _2760 = _2757 & _2759;
    assign _2762 = _2760 & _2761;
    assign _3924 = _2762 ? _3923 : _3921;
    assign _140 = _3924;
    always @(posedge _277) begin
        if (_275)
            _2742 <= _1067;
        else
            _2742 <= _140;
    end
    assign _3930 = _2742 ? _3895 : _593;
    assign _3888 = _2496 & _2704;
    assign _3928 = _3888 ? _2496 : _1067;
    assign _2699 = ~ _2665;
    assign _2693 = g_bitpos_0 + _2206;
    assign _2688 = ~ _2623;
    assign g_tx_bit_0 = _2678 & _2686;
    assign _2689 = g_tx_bit_0 & _2688;
    assign _2690 = _2689 & g_data_left_0;
    assign _2691 = _2659 | _2690;
    assign _2694 = _2691 ? _2693 : g_bitpos_0;
    assign _2696 = _2694 == _1075;
    assign _2697 = ~ _2696;
    assign _2668 = _2667 & _2502;
    assign _2698 = _2668 & _2697;
    assign _2700 = _2698 & _2699;
    always @(posedge _277) begin
        if (_275)
            _2703 <= _1067;
        else
            _2703 <= _2700;
    end
    assign _2664 = g_bitpos_0 == _2242;
    assign _2665 = _2659 & _2664;
    assign _2704 = _2665 | _2703;
    assign _3876 = ~ _2496;
    assign _3877 = _3876 & _2704;
    assign _3926 = _3877 ? _2862 : _2496;
    assign _3929 = _2708 ? _3928 : _3926;
    assign _141 = _3929;
    always @(posedge _277) begin
        if (_275)
            _2496 <= _1067;
        else
            _2496 <= _141;
    end
    assign _2707 = _2496 | _2704;
    assign _2706 = ~ _2461;
    assign _2708 = _2706 & _2707;
    assign _3932 = _2708 ? _3931 : _3930;
    assign _3939 = _2461 ? _3938 : _3932;
    assign _142 = _3939;
    assign _143 = _142;
    assign _3570 = _1245 == _1360;
    assign _3571 = _1244 & _3570;
    assign _3940 = _3571 ? _1261 : _3587;
    assign _144 = _3940;
    always @(posedge _277) begin
        if (_275)
            _3587 <= _1283;
        else
            _3587 <= _144;
    end
    assign _3588 = _223 ? _143 : _3587;
    always @(posedge _277) begin
        if (_275)
            _3602 <= _1283;
        else
            if (_3601)
                _3602 <= _3588;
    end
    assign _4469 = _3584 + _1696;
    assign _4466 = ~ _596;
    assign _2855 = ~ _596;
    assign _2854 = _2678 & _2853;
    assign _2856 = _2854 & _2855;
    assign _2847 = ~ _596;
    assign _2844 = g_bitpos == _1075;
    assign _2378 = _2370[4:2];
    assign _4337 = g_run + _2206;
    assign _4338 = _2917 ? _4337 : _1075;
    assign _4333 = g_run + _2206;
    assign _4329 = _2917 == g_last;
    assign _4327 = g_run == _1075;
    assign _4328 = ~ _4327;
    assign _4330 = _4328 & _4329;
    assign _4334 = _4330 ? _4333 : _2206;
    assign _4325 = _2371 == _1275;
    assign _4339 = _4325 ? _4338 : _4334;
    assign _4340 = _2926 ? _4323 : _4339;
    assign _4319 = g_run + _2206;
    assign _4320 = _3813 ? _4319 : _1075;
    assign _4315 = g_run + _2206;
    assign _4311 = _3813 == g_last;
    assign _4309 = g_run == _1075;
    assign _4310 = ~ _4309;
    assign _4312 = _4310 & _4311;
    assign _4316 = _4312 ? _4315 : _2206;
    assign _4307 = _2371 == _1275;
    assign _4321 = _4307 ? _4320 : _4316;
    assign _3960 = _3959 ? _3957 : g_lim;
    assign _3961 = g_len_cap ? _3960 : g_lim;
    assign _145 = _3961;
    always @(posedge _277) begin
        if (_275)
            g_lim <= _1283;
        else
            g_lim <= _145;
    end
    assign _2400 = { _1283,
                     g_lim };
    assign _3969 = _218[0:0];
    assign _3970 = ~ _3969;
    assign _3965 = _1331[4:0];
    assign _3967 = _3965 == _1810;
    assign _3962 = _1331[5:5];
    assign _3964 = _3962 == _1067;
    assign _3968 = _3964 & _3967;
    assign _3971 = _3968 & _3970;
    assign _3972 = _3971 ? _1261 : _2394;
    assign _3973 = _3074 ? _3972 : _2394;
    assign _146 = _3973;
    always @(posedge _277) begin
        if (_275)
            _2394 <= _1283;
        else
            _2394 <= _146;
    end
    assign _3981 = _218[0:0];
    assign _3982 = ~ _3981;
    assign _3977 = _1331[4:0];
    assign _3979 = _3977 == _1816;
    assign _3974 = _1331[5:5];
    assign _3976 = _3974 == _1067;
    assign _3980 = _3976 & _3979;
    assign _3983 = _3980 & _3982;
    assign _3984 = _3983 ? _1261 : _2391;
    assign _3985 = _3074 ? _3984 : _2391;
    assign _147 = _3985;
    always @(posedge _277) begin
        if (_275)
            _2391 <= _1283;
        else
            _2391 <= _147;
    end
    assign _2395 = { _2391,
                     _2394 };
    assign _3406 = g_sr[14:0];
    assign _3407 = { _3406,
                     _2917 };
    assign _3986 = _2381 ? _3407 : g_sr;
    assign _3987 = _2926 ? g_sr : _3986;
    assign _3988 = _2367 ? _3987 : g_sr;
    assign _3990 = _2890 ? _1174 : _3988;
    assign _148 = _3990;
    always @(posedge _277) begin
        if (_275)
            g_sr <= _1174;
        else
            g_sr <= _148;
    end
    assign _3952 = g_sr[3:0];
    assign _3998 = _218[0:0];
    assign _3999 = ~ _3998;
    assign _3994 = _1331[4:0];
    assign _3996 = _3994 == _1828;
    assign _3991 = _1331[5:5];
    assign _3993 = _3991 == _1067;
    assign _3997 = _3993 & _3996;
    assign _4000 = _3997 & _3999;
    assign _4001 = _4000 ? _1261 : _3950;
    assign _4002 = _3074 ? _4001 : _3950;
    assign _149 = _4002;
    always @(posedge _277) begin
        if (_275)
            _3950 <= _1283;
        else
            _3950 <= _149;
    end
    assign _3951 = _3950[3:0];
    assign _3953 = _3951 < _3952;
    assign _3954 = _3953 ? _3951 : _3952;
    assign _3956 = { _1067,
                     _3954,
                     _1075 };
    assign _2412 = _2411[5:0];
    assign _3946 = { _1395,
                     _2412 };
    assign _3957 = _3946 + _3956;
    assign _3958 = { _1283,
                     _3957 };
    assign _3959 = _3958 < _2395;
    assign _4028 = _3959 ? _2862 : g_len_known;
    assign _4010 = g_cnt[5:0];
    assign _4015 = _4010 == _4014;
    assign _4006 = g_cnt[15:6];
    assign _4008 = _4006 == _1079;
    assign _4004 = ~ _3401;
    assign _4003 = _2411[7:7];
    assign _4005 = _4003 & _4004;
    assign _4009 = _4005 & _4008;
    assign _4016 = _4009 & _4015;
    assign _4018 = _4016 ? _2862 : g_len_cap;
    assign _4019 = _2403 ? _4018 : g_len_cap;
    assign _4020 = _2381 ? _4019 : g_len_cap;
    assign _4021 = _2926 ? g_len_cap : _4020;
    assign _4022 = _2367 ? _4021 : g_len_cap;
    assign _4024 = g_len_cap ? _1067 : _4022;
    assign _4026 = _2890 ? _1067 : _4024;
    assign _150 = _4026;
    always @(posedge _277) begin
        if (_275)
            g_len_cap <= _1067;
        else
            g_len_cap <= _150;
    end
    assign _4029 = g_len_cap ? _4028 : g_len_known;
    assign _4031 = _2890 ? _1067 : _4029;
    assign _151 = _4031;
    always @(posedge _277) begin
        if (_275)
            g_len_known <= _1067;
        else
            g_len_known <= _151;
    end
    assign _2401 = g_len_known ? _2400 : _2395;
    assign _4299 = g_cnt + _5474;
    assign _4300 = _2403 ? _4299 : _4297;
    assign _4301 = _2381 ? _4300 : _4297;
    assign _4282 = _2926 ? _4281 : _2917;
    assign _3810 = _3802[7:7];
    assign _3809 = _3802[6:6];
    assign _3808 = _3802[5:5];
    assign _3807 = _3802[4:4];
    assign _3806 = _3802[3:3];
    assign _3805 = _3802[2:2];
    assign _3804 = _3802[1:1];
    assign _3800 = _3792[7:7];
    assign _3799 = _3792[6:6];
    assign _3798 = _3792[5:5];
    assign _3797 = _3792[4:4];
    assign _3796 = _3792[3:3];
    assign _3795 = _3792[2:2];
    assign _3794 = _3792[1:1];
    assign _3791 = _596 ? _1281 : _3789;
    assign _3935 = g_byte[7:1];
    assign _3936 = { _2917,
                     _3935 };
    assign _3933 = g_byte[6:0];
    assign _3934 = { _3933,
                     _2917 };
    assign _3937 = _3578 ? _3936 : _3934;
    assign _4036 = _2416 ? _3937 : _4035;
    assign _4037 = _2403 ? _4036 : _4035;
    assign _4038 = _2381 ? _4037 : _4035;
    assign _4039 = _2926 ? _4035 : _4038;
    assign _4032 = g_data_left ? _3792 : g_byte;
    assign _4033 = _2380 ? g_byte : _4032;
    assign _4034 = _2443 ? _4033 : g_byte;
    assign _4035 = _2435 ? _4034 : g_byte;
    assign _4040 = _2367 ? _4039 : _4035;
    assign _152 = _4040;
    always @(posedge _277) begin
        if (_275)
            g_byte <= _1283;
        else
            g_byte <= _152;
    end
    assign _3792 = _2845 ? _3791 : g_byte;
    assign _3793 = _3792[0:0];
    assign _3801 = { _3793,
                     _3794,
                     _3795,
                     _3796,
                     _3797,
                     _3798,
                     _3799,
                     _3800 };
    assign _3578 = _2258[5:5];
    assign _3802 = _3578 ? _3792 : _3801;
    assign _3803 = _3802[0:0];
    assign _4048 = g_bitpos + _2206;
    assign _4049 = _2416 ? _4048 : _4046;
    assign _4050 = _2403 ? _4049 : _4046;
    assign _4051 = _2381 ? _4050 : _4046;
    assign _4052 = _2926 ? _4046 : _4051;
    assign _4042 = g_bitpos + _2206;
    assign _4043 = g_data_left ? _4042 : g_bitpos;
    assign _4044 = _2380 ? g_bitpos : _4043;
    assign _4045 = _2443 ? _4044 : g_bitpos;
    assign _4046 = _2435 ? _4045 : g_bitpos;
    assign _4053 = _2367 ? _4052 : _4046;
    assign _4055 = _2890 ? _1075 : _4053;
    assign _153 = _4055;
    always @(posedge _277) begin
        if (_275)
            g_bitpos <= _1075;
        else
            g_bitpos <= _153;
    end
    always @* begin
        case (g_bitpos)
        0:
            _3811 <= _3803;
        1:
            _3811 <= _3804;
        2:
            _3811 <= _3805;
        3:
            _3811 <= _3806;
        4:
            _3811 <= _3807;
        5:
            _3811 <= _3808;
        6:
            _3811 <= _3809;
        default:
            _3811 <= _3810;
        endcase
    end
    assign _3495 = _2258[7:7];
    assign _4066 = _218[0:0];
    assign _4067 = ~ _4066;
    assign _4062 = _1331[4:0];
    assign _4064 = _4062 == _1762;
    assign _4059 = _1331[5:5];
    assign _4061 = _4059 == _1067;
    assign _4065 = _4061 & _4064;
    assign _4068 = _4065 & _4067;
    assign _4069 = _4068 ? _1261 : _4058;
    assign _4070 = _3074 ? _4069 : _4058;
    assign _154 = _4070;
    always @(posedge _277) begin
        if (_275)
            _4058 <= _1283;
        else
            _4058 <= _154;
    end
    assign _4081 = _218[0:0];
    assign _4082 = ~ _4081;
    assign _4077 = _1331[4:0];
    assign _4079 = _4077 == _1768;
    assign _4074 = _1331[5:5];
    assign _4076 = _4074 == _1067;
    assign _4080 = _4076 & _4079;
    assign _4083 = _4080 & _4082;
    assign _4084 = _4083 ? _1261 : _4073;
    assign _4085 = _3074 ? _4084 : _4073;
    assign _155 = _4085;
    always @(posedge _277) begin
        if (_275)
            _4073 <= _1283;
        else
            _4073 <= _155;
    end
    assign _4096 = _218[0:0];
    assign _4097 = ~ _4096;
    assign _4092 = _1331[4:0];
    assign _4094 = _4092 == _1774;
    assign _4089 = _1331[5:5];
    assign _4091 = _4089 == _1067;
    assign _4095 = _4091 & _4094;
    assign _4098 = _4095 & _4097;
    assign _4099 = _4098 ? _1261 : _4088;
    assign _4100 = _3074 ? _4099 : _4088;
    assign _156 = _4100;
    always @(posedge _277) begin
        if (_275)
            _4088 <= _1283;
        else
            _4088 <= _156;
    end
    assign _4111 = _218[0:0];
    assign _4112 = ~ _4111;
    assign _4107 = _1331[4:0];
    assign _4109 = _4107 == _1780;
    assign _4104 = _1331[5:5];
    assign _4106 = _4104 == _1067;
    assign _4110 = _4106 & _4109;
    assign _4113 = _4110 & _4112;
    assign _4114 = _4113 ? _1261 : _4103;
    assign _4115 = _3074 ? _4114 : _4103;
    assign _157 = _4115;
    always @(posedge _277) begin
        if (_275)
            _4103 <= _1283;
        else
            _4103 <= _157;
    end
    assign _4276 = { _4103,
                     _4088,
                     _4073,
                     _4058 };
    assign _4269 = g_crc[30:0];
    assign _4271 = { _4269,
                     _1067 };
    assign _4262 = g_crc[31:31];
    assign _4263 = _2917 ^ _4262;
    assign _4265 = _4263 ? _4242 : _1250;
    assign _4259 = g_crc[30:0];
    assign _4261 = { _4259,
                     _1067 };
    assign _4266 = _4261 ^ _4265;
    assign _4123 = _218[0:0];
    assign _4124 = ~ _4123;
    assign _4119 = _1331[4:0];
    assign _4121 = _4119 == _1822;
    assign _4116 = _1331[5:5];
    assign _4118 = _4116 == _1067;
    assign _4122 = _4118 & _4121;
    assign _4125 = _4122 & _4124;
    assign _4126 = _4125 ? _1261 : _4013;
    assign _4127 = _3074 ? _4126 : _4013;
    assign _158 = _4127;
    always @(posedge _277) begin
        if (_275)
            _4013 <= _1283;
        else
            _4013 <= _158;
    end
    assign _4014 = _4013[5:0];
    assign _4255 = g_cnt[5:0];
    assign _4256 = _4255 < _4014;
    assign _4257 = ~ _4256;
    assign _4250 = g_cnt[15:6];
    assign _4252 = _4250 == _1079;
    assign _4253 = ~ _4252;
    assign _4135 = _218[0:0];
    assign _4136 = ~ _4135;
    assign _4131 = _1331[4:0];
    assign _4133 = _4131 == _1732;
    assign _4128 = _1331[5:5];
    assign _4130 = _4128 == _1067;
    assign _4134 = _4130 & _4133;
    assign _4137 = _4134 & _4136;
    assign _4138 = _4137 ? _1261 : _2411;
    assign _4139 = _3074 ? _4138 : _2411;
    assign _159 = _4139;
    always @(posedge _277) begin
        if (_275)
            _2411 <= _1283;
        else
            _2411 <= _159;
    end
    assign _3401 = _2411[6:6];
    assign _4249 = ~ _3401;
    assign _4254 = _4249 | _4253;
    assign _4258 = _4254 | _4257;
    assign _4267 = _4258 ? _4266 : _4248;
    assign _4268 = _2403 ? _4267 : _4248;
    assign _4150 = _218[0:0];
    assign _4151 = ~ _4150;
    assign _4146 = _1331[4:0];
    assign _4148 = _4146 == _1726;
    assign _4143 = _1331[5:5];
    assign _4145 = _4143 == _1067;
    assign _4149 = _4145 & _4148;
    assign _4152 = _4149 & _4151;
    assign _4153 = _4152 ? _1261 : _4142;
    assign _4154 = _3074 ? _4153 : _4142;
    assign _160 = _4154;
    always @(posedge _277) begin
        if (_275)
            _4142 <= _1283;
        else
            _4142 <= _160;
    end
    assign _4169 = _4142[5:0];
    assign _4164 = g_left - _3374;
    assign _4165 = _3490 ? _4164 : _4162;
    assign _4166 = _2381 ? _4165 : _4162;
    assign _4167 = _2926 ? _4162 : _4166;
    assign _4158 = g_left - _3374;
    assign _4159 = g_data_left ? g_left : _4158;
    assign _4160 = _2380 ? g_left : _4159;
    assign _4161 = _2443 ? _4160 : g_left;
    assign _4162 = _2435 ? _4161 : g_left;
    assign _4168 = _2367 ? _4167 : _4162;
    assign _4170 = _4156 ? _4169 : _4168;
    assign _4172 = _2890 ? _1639 : _4170;
    assign _161 = _4172;
    always @(posedge _277) begin
        if (_275)
            g_left <= _1639;
        else
            g_left <= _161;
    end
    assign _2441 = g_left == _1639;
    assign _2442 = ~ _2441;
    assign _3488 = ~ g_data_left;
    assign _3487 = _2367 & _2381;
    assign _3489 = _3487 & _3488;
    assign _3490 = _3489 & _2442;
    assign _4272 = _3490 ? _4271 : _4268;
    assign _2381 = ~ _2380;
    assign _4273 = _2381 ? _4272 : _4248;
    assign _4274 = _2926 ? _4248 : _4273;
    assign _4183 = _218[0:0];
    assign _4184 = ~ _4183;
    assign _4179 = _1331[4:0];
    assign _4181 = _4179 == _1738;
    assign _4176 = _1331[5:5];
    assign _4178 = _4176 == _1067;
    assign _4182 = _4178 & _4181;
    assign _4185 = _4182 & _4184;
    assign _4186 = _4185 ? _1261 : _4175;
    assign _4187 = _3074 ? _4186 : _4175;
    assign _162 = _4187;
    always @(posedge _277) begin
        if (_275)
            _4175 <= _1283;
        else
            _4175 <= _162;
    end
    assign _4198 = _218[0:0];
    assign _4199 = ~ _4198;
    assign _4194 = _1331[4:0];
    assign _4196 = _4194 == _1744;
    assign _4191 = _1331[5:5];
    assign _4193 = _4191 == _1067;
    assign _4197 = _4193 & _4196;
    assign _4200 = _4197 & _4199;
    assign _4201 = _4200 ? _1261 : _4190;
    assign _4202 = _3074 ? _4201 : _4190;
    assign _163 = _4202;
    always @(posedge _277) begin
        if (_275)
            _4190 <= _1283;
        else
            _4190 <= _163;
    end
    assign _4213 = _218[0:0];
    assign _4214 = ~ _4213;
    assign _4209 = _1331[4:0];
    assign _4211 = _4209 == _1750;
    assign _4206 = _1331[5:5];
    assign _4208 = _4206 == _1067;
    assign _4212 = _4208 & _4211;
    assign _4215 = _4212 & _4214;
    assign _4216 = _4215 ? _1261 : _4205;
    assign _4217 = _3074 ? _4216 : _4205;
    assign _164 = _4217;
    always @(posedge _277) begin
        if (_275)
            _4205 <= _1283;
        else
            _4205 <= _164;
    end
    assign _4228 = _218[0:0];
    assign _4229 = ~ _4228;
    assign _4224 = _1331[4:0];
    assign _4226 = _4224 == _1756;
    assign _4221 = _1331[5:5];
    assign _4223 = _4221 == _1067;
    assign _4227 = _4223 & _4226;
    assign _4230 = _4227 & _4229;
    assign _4231 = _4230 ? _1261 : _4220;
    assign _4232 = _3074 ? _4231 : _4220;
    assign _165 = _4232;
    always @(posedge _277) begin
        if (_275)
            _4220 <= _1283;
        else
            _4220 <= _165;
    end
    assign _4242 = { _4220,
                     _4205,
                     _4190,
                     _4175 };
    assign _4239 = g_crc[31:31];
    assign _4240 = _3813 ^ _4239;
    assign _4243 = _4240 ? _4242 : _1250;
    assign _4236 = g_crc[30:0];
    assign _4238 = { _4236,
                     _1067 };
    assign _4244 = _4238 ^ _4243;
    assign _4233 = g_crc[30:0];
    assign _4235 = { _4233,
                     _1067 };
    assign _4245 = g_data_left ? _4244 : _4235;
    assign _4246 = _2380 ? g_crc : _4245;
    assign _4247 = _2443 ? _4246 : g_crc;
    assign _4248 = _2435 ? _4247 : g_crc;
    assign _4275 = _2367 ? _4274 : _4248;
    assign _4277 = _2890 ? _4276 : _4275;
    assign _4279 = _2469 ? _1250 : _4277;
    assign _166 = _4279;
    always @(posedge _277) begin
        if (_275)
            g_crc <= _1250;
        else
            g_crc <= _166;
    end
    assign _3494 = g_crc[31:31];
    assign _3496 = _3494 ^ _3495;
    assign _3812 = g_data_left ? _3811 : _3496;
    assign _3813 = _2380 ? _2923 : _3812;
    assign _4280 = _2443 ? _3813 : g_last;
    assign _4281 = _2435 ? _4280 : g_last;
    assign _4283 = _2367 ? _4282 : _4281;
    assign _4285 = _2890 ? _2862 : _4283;
    assign _167 = _4285;
    always @(posedge _277) begin
        if (_275)
            g_last <= vdd;
        else
            g_last <= _167;
    end
    assign _2922 = ~ g_last;
    assign _2919 = _2371 == _1274;
    assign _2923 = _2919 ? _2922 : gnd;
    assign _4287 = _2287 == _1274;
    assign _4288 = _4287 ? _2277 : g_prev;
    assign _4289 = _2367 ? _4288 : g_prev;
    assign _4291 = _2890 ? _2862 : _4289;
    assign _168 = _4291;
    always @(posedge _277) begin
        if (_275)
            g_prev <= vdd;
        else
            g_prev <= _168;
    end
    assign _2916 = _2277 == g_prev;
    assign _2913 = _2287 == _1274;
    assign _2917 = _2913 ? _2916 : _2277;
    assign _2924 = _2917 == _2923;
    assign _2925 = ~ _2924;
    assign _2926 = _2380 & _2925;
    assign _4302 = _2926 ? _4297 : _4301;
    assign _4293 = g_cnt + _5474;
    assign _4294 = g_data_left ? _4293 : g_cnt;
    assign _4295 = _2380 ? g_cnt : _4294;
    assign _4296 = _2443 ? _4295 : g_cnt;
    assign _4297 = _2435 ? _4296 : g_cnt;
    assign _4303 = _2367 ? _4302 : _4297;
    assign _4305 = _2890 ? _1174 : _4303;
    assign _169 = _4305;
    always @(posedge _277) begin
        if (_275)
            g_cnt <= _1174;
        else
            g_cnt <= _169;
    end
    assign g_data_left = g_cnt < _2401;
    assign _2436 = _2380 | g_data_left;
    assign _2443 = _2436 | _2442;
    assign _4322 = _2443 ? _4321 : g_run;
    assign _4323 = _2435 ? _4322 : g_run;
    assign _4341 = _2367 ? _4340 : _4323;
    assign _4343 = _2890 ? _1075 : _4341;
    assign _170 = _4343;
    always @(posedge _277) begin
        if (_275)
            g_run <= _1075;
        else
            g_run <= _170;
    end
    assign _2379 = g_run == _2378;
    assign _4351 = _218[0:0];
    assign _4352 = ~ _4351;
    assign _4347 = _1331[4:0];
    assign _4349 = _4347 == _1720;
    assign _4344 = _1331[5:5];
    assign _4346 = _4344 == _1067;
    assign _4350 = _4346 & _4349;
    assign _4353 = _4350 & _4352;
    assign _4354 = _4353 ? _1261 : _2370;
    assign _4355 = _3074 ? _4354 : _2370;
    assign _171 = _4355;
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
    assign _2841 = ~ _2380;
    assign _2842 = _2841 & g_data_left;
    assign _2845 = _2842 & _2844;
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
    assign _4440 = ~ _2286;
    assign _4441 = _2329 & _4440;
    assign _4442 = _4441 ? _2338 : _2296;
    assign _4444 = _2292 ? _1174 : _4442;
    assign _4446 = _4444 + _5474;
    assign _4424 = _4418 == _1134;
    assign _2334 = _2304[15:1];
    assign _2335 = { _1067,
                     _2334 };
    always @(posedge _277) begin
        if (_275)
            _2338 <= _1174;
        else
            _2338 <= _2335;
    end
    assign _4420 = { gnd,
                     _2338 };
    assign _4421 = _4420 == _4418;
    assign _4414 = { gnd,
                     _2304 };
    always @(posedge _277) begin
        if (_275)
            _4417 <= _1134;
        else
            _4417 <= _4414;
    end
    assign _4409 = 17'b00000000000000001;
    assign _4363 = _218[0:0];
    assign _4364 = ~ _4363;
    assign _4359 = _1331[4:0];
    assign _4361 = _4359 == _1690;
    assign _4356 = _1331[5:5];
    assign _4358 = _4356 == _1067;
    assign _4362 = _4358 & _4361;
    assign _4365 = _4362 & _4364;
    assign _4366 = _4365 ? _1261 : _2303;
    assign _4367 = _3074 ? _4366 : _2303;
    assign _172 = _4367;
    always @(posedge _277) begin
        if (_275)
            _2303 <= _1283;
        else
            _2303 <= _172;
    end
    assign _4375 = _218[0:0];
    assign _4376 = ~ _4375;
    assign _4371 = _1331[4:0];
    assign _4373 = _4371 == _1696;
    assign _4368 = _1331[5:5];
    assign _4370 = _4368 == _1067;
    assign _4374 = _4370 & _4373;
    assign _4377 = _4374 & _4376;
    assign _4378 = _4377 ? _1261 : _2300;
    assign _4379 = _3074 ? _4378 : _2300;
    assign _173 = _4379;
    always @(posedge _277) begin
        if (_275)
            _2300 <= _1283;
        else
            _2300 <= _173;
    end
    assign _2304 = { _2300,
                     _2303 };
    assign _4408 = { gnd,
                     _2304 };
    assign _4410 = _4408 - _4409;
    always @(posedge _277) begin
        if (_275)
            _4413 <= _1134;
        else
            _4413 <= _4410;
    end
    assign _4390 = _218[0:0];
    assign _4391 = ~ _4390;
    assign _4386 = _1331[4:0];
    assign _4388 = _4386 == _1702;
    assign _4383 = _1331[5:5];
    assign _4385 = _4383 == _1067;
    assign _4389 = _4385 & _4388;
    assign _4392 = _4389 & _4391;
    assign _4393 = _4392 ? _1261 : _4382;
    assign _4394 = _3074 ? _4393 : _4382;
    assign _174 = _4394;
    always @(posedge _277) begin
        if (_275)
            _4382 <= _1283;
        else
            _4382 <= _174;
    end
    assign _4428 = { gnd,
                     _4382 };
    assign _4430 = _4429[7:0];
    assign _4431 = _4426 ? _4430 : _4402;
    assign _4432 = _4399 ? _4431 : _4402;
    assign _4434 = _2890 ? _1283 : _4432;
    assign _175 = _4434;
    always @(posedge _277) begin
        if (_275)
            _4402 <= _1283;
        else
            _4402 <= _175;
    end
    assign _4427 = { gnd,
                     _4402 };
    assign _4429 = _4427 + _4428;
    assign _4435 = _4429[8:8];
    assign _4436 = _4426 ? _4435 : _4407;
    assign _4437 = _4399 ? _4436 : _4407;
    assign _4439 = _2890 ? _1067 : _4437;
    assign _176 = _4439;
    always @(posedge _277) begin
        if (_275)
            _4407 <= _1067;
        else
            _4407 <= _176;
    end
    assign _4418 = _4407 ? _4417 : _4413;
    assign _4404 = { gnd,
                     _2296 };
    assign _4419 = _4404 == _4418;
    assign _4422 = _2331 ? _4421 : _4419;
    assign _4425 = _2292 ? _4424 : _4422;
    assign _4403 = ~ _2261;
    assign _4426 = _4403 & _4425;
    assign _4448 = _4426 ? _1174 : _4446;
    assign _4398 = ~ _2261;
    assign _4396 = _2286 & _2284;
    assign _613 = g_mode_0 == _1333;
    assign _4395 = _2255 | _613;
    assign _4397 = _4395 | _4396;
    assign _4399 = _4397 & _4398;
    assign _4449 = _4399 ? _4448 : _2296;
    assign _4451 = _2890 ? _1174 : _4449;
    assign _177 = _4451;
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
    assign _4459 = _218[0:0];
    assign _4460 = ~ _4459;
    assign _4455 = _1331[4:0];
    assign _4457 = _4455 == _1714;
    assign _4452 = _1331[5:5];
    assign _4454 = _4452 == _1067;
    assign _4458 = _4454 & _4457;
    assign _4461 = _4458 & _4460;
    assign _4462 = _4461 ? _1261 : _2264;
    assign _4463 = _3074 ? _4462 : _2264;
    assign _178 = _4463;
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
    assign _2846 = _2435 & _2845;
    assign _2848 = _2846 & _2847;
    assign _2857 = _2848 | _2856;
    assign _2838 = _2834 == _1275;
    assign _2836 = _2834 == _1274;
    assign _2839 = _2836 | _2838;
    assign _4464 = _1394 & _2839;
    assign _4465 = _4464 | _2857;
    assign _179 = _4465;
    assign _4467 = _179 & _4466;
    assign _4470 = _4467 ? _4469 : _3584;
    assign _180 = _4470;
    always @(posedge _277) begin
        if (_275)
            _3584 <= _1690;
        else
            _3584 <= _180;
    end
    always @* begin
        case (_3584)
        0:
            _3789 <= _3602;
        1:
            _3789 <= _3608;
        2:
            _3789 <= _3614;
        3:
            _3789 <= _3620;
        4:
            _3789 <= _3626;
        5:
            _3789 <= _3632;
        6:
            _3789 <= _3638;
        7:
            _3789 <= _3644;
        8:
            _3789 <= _3650;
        9:
            _3789 <= _3656;
        10:
            _3789 <= _3662;
        11:
            _3789 <= _3668;
        12:
            _3789 <= _3674;
        13:
            _3789 <= _3680;
        14:
            _3789 <= _3686;
        15:
            _3789 <= _3692;
        16:
            _3789 <= _3698;
        17:
            _3789 <= _3704;
        18:
            _3789 <= _3710;
        19:
            _3789 <= _3716;
        20:
            _3789 <= _3722;
        21:
            _3789 <= _3728;
        22:
            _3789 <= _3734;
        23:
            _3789 <= _3740;
        24:
            _3789 <= _3746;
        25:
            _3789 <= _3752;
        26:
            _3789 <= _3758;
        27:
            _3789 <= _3764;
        28:
            _3789 <= _3770;
        29:
            _3789 <= _3776;
        30:
            _3789 <= _3782;
        default:
            _3789 <= _3788;
        endcase
    end
    assign _3848 = _596 ? _1281 : _3789;
    assign _3883 = g_byte_0[7:1];
    assign _3884 = { _2962,
                     _3883 };
    assign _3881 = g_byte_0[6:0];
    assign _3882 = { _3881,
                     _2962 };
    assign _3885 = _3843 ? _3884 : _3882;
    assign _4475 = _2659 ? _3885 : _4474;
    assign _4476 = _2646 ? _4475 : _4474;
    assign _4477 = _2624 ? _4476 : _4474;
    assign _4478 = _2971 ? _4474 : _4477;
    assign _4471 = g_data_left_0 ? _3849 : g_byte_0;
    assign _4472 = _2623 ? g_byte_0 : _4471;
    assign _4473 = _2686 ? _4472 : g_byte_0;
    assign _4474 = _2678 ? _4473 : g_byte_0;
    assign _4479 = _2610 ? _4478 : _4474;
    assign _181 = _4479;
    always @(posedge _277) begin
        if (_275)
            g_byte_0 <= _1283;
        else
            g_byte_0 <= _181;
    end
    assign _2852 = g_bitpos_0 == _1075;
    assign _2849 = ~ _2623;
    assign _2850 = _2849 & g_data_left_0;
    assign _2853 = _2850 & _2852;
    assign _3849 = _2853 ? _3848 : g_byte_0;
    assign _3850 = _3849[0:0];
    assign _3858 = { _3850,
                     _3851,
                     _3852,
                     _3853,
                     _3854,
                     _3855,
                     _3856,
                     _3857 };
    assign _3843 = _2501[5:5];
    assign _3859 = _3843 ? _3849 : _3858;
    assign _3860 = _3859[0:0];
    assign _4487 = g_bitpos_0 + _2206;
    assign _2651 = g_cnt_0[5:0];
    assign _2656 = _2651 < _2655;
    assign _2657 = ~ _2656;
    assign _2647 = g_cnt_0[15:6];
    assign _2649 = _2647 == _1079;
    assign _2650 = ~ _2649;
    assign _2658 = _2650 | _2657;
    assign _2659 = _2646 & _2658;
    assign _4488 = _2659 ? _4487 : _4485;
    assign _4489 = _2646 ? _4488 : _4485;
    assign _4490 = _2624 ? _4489 : _4485;
    assign _4491 = _2971 ? _4485 : _4490;
    assign _4481 = g_bitpos_0 + _2206;
    assign _4482 = g_data_left_0 ? _4481 : g_bitpos_0;
    assign _4483 = _2623 ? g_bitpos_0 : _4482;
    assign _4484 = _2686 ? _4483 : g_bitpos_0;
    assign _4485 = _2678 ? _4484 : g_bitpos_0;
    assign _4492 = _2610 ? _4491 : _4485;
    assign _4494 = _2935 ? _1075 : _4492;
    assign _182 = _4494;
    always @(posedge _277) begin
        if (_275)
            g_bitpos_0 <= _1075;
        else
            g_bitpos_0 <= _182;
    end
    always @* begin
        case (g_bitpos_0)
        0:
            _3868 <= _3860;
        1:
            _3868 <= _3861;
        2:
            _3868 <= _3862;
        3:
            _3868 <= _3863;
        4:
            _3868 <= _3864;
        5:
            _3868 <= _3865;
        6:
            _3868 <= _3866;
        default:
            _3868 <= _3867;
        endcase
    end
    assign _3355 = _2501[7:7];
    assign _4505 = _218[1:1];
    assign _4506 = ~ _4505;
    assign _4501 = _1331[4:0];
    assign _4503 = _4501 == _1762;
    assign _4498 = _1331[5:5];
    assign _4500 = _4498 == _2862;
    assign _4504 = _4500 & _4503;
    assign _4507 = _4504 & _4506;
    assign _4508 = _4507 ? _1261 : _4497;
    assign _4509 = _3074 ? _4508 : _4497;
    assign _183 = _4509;
    always @(posedge _277) begin
        if (_275)
            _4497 <= _1283;
        else
            _4497 <= _183;
    end
    assign _4520 = _218[1:1];
    assign _4521 = ~ _4520;
    assign _4516 = _1331[4:0];
    assign _4518 = _4516 == _1768;
    assign _4513 = _1331[5:5];
    assign _4515 = _4513 == _2862;
    assign _4519 = _4515 & _4518;
    assign _4522 = _4519 & _4521;
    assign _4523 = _4522 ? _1261 : _4512;
    assign _4524 = _3074 ? _4523 : _4512;
    assign _184 = _4524;
    always @(posedge _277) begin
        if (_275)
            _4512 <= _1283;
        else
            _4512 <= _184;
    end
    assign _4535 = _218[1:1];
    assign _4536 = ~ _4535;
    assign _4531 = _1331[4:0];
    assign _4533 = _4531 == _1774;
    assign _4528 = _1331[5:5];
    assign _4530 = _4528 == _2862;
    assign _4534 = _4530 & _4533;
    assign _4537 = _4534 & _4536;
    assign _4538 = _4537 ? _1261 : _4527;
    assign _4539 = _3074 ? _4538 : _4527;
    assign _185 = _4539;
    always @(posedge _277) begin
        if (_275)
            _4527 <= _1283;
        else
            _4527 <= _185;
    end
    assign _4550 = _218[1:1];
    assign _4551 = ~ _4550;
    assign _4546 = _1331[4:0];
    assign _4548 = _4546 == _1780;
    assign _4543 = _1331[5:5];
    assign _4545 = _4543 == _2862;
    assign _4549 = _4545 & _4548;
    assign _4552 = _4549 & _4551;
    assign _4553 = _4552 ? _1261 : _4542;
    assign _4554 = _3074 ? _4553 : _4542;
    assign _186 = _4554;
    always @(posedge _277) begin
        if (_275)
            _4542 <= _1283;
        else
            _4542 <= _186;
    end
    assign _4695 = { _4542,
                     _4527,
                     _4512,
                     _4497 };
    assign _4688 = g_crc_0[30:0];
    assign _4690 = { _4688,
                     _1067 };
    assign _4681 = g_crc_0[31:31];
    assign _4682 = _2962 ^ _4681;
    assign _4684 = _4682 ? _4657 : _1250;
    assign _4678 = g_crc_0[30:0];
    assign _4680 = { _4678,
                     _1067 };
    assign _4685 = _4680 ^ _4684;
    assign _4670 = g_cnt_0[5:0];
    assign _4675 = _4670 < _4674;
    assign _4676 = ~ _4675;
    assign _4665 = g_cnt_0[15:6];
    assign _4667 = _4665 == _1079;
    assign _4668 = ~ _4667;
    assign _4664 = ~ _3261;
    assign _4669 = _4664 | _4668;
    assign _4677 = _4669 | _4676;
    assign _4686 = _4677 ? _4685 : _4663;
    assign _4687 = _2646 ? _4686 : _4663;
    assign _4565 = _218[1:1];
    assign _4566 = ~ _4565;
    assign _4561 = _1331[4:0];
    assign _4563 = _4561 == _1726;
    assign _4558 = _1331[5:5];
    assign _4560 = _4558 == _2862;
    assign _4564 = _4560 & _4563;
    assign _4567 = _4564 & _4566;
    assign _4568 = _4567 ? _1261 : _4557;
    assign _4569 = _3074 ? _4568 : _4557;
    assign _187 = _4569;
    always @(posedge _277) begin
        if (_275)
            _4557 <= _1283;
        else
            _4557 <= _187;
    end
    assign _4584 = _4557[5:0];
    assign _4579 = g_left_0 - _3374;
    assign _4580 = _3350 ? _4579 : _4577;
    assign _4581 = _2624 ? _4580 : _4577;
    assign _4582 = _2971 ? _4577 : _4581;
    assign _4573 = g_left_0 - _3374;
    assign _4574 = g_data_left_0 ? g_left_0 : _4573;
    assign _4575 = _2623 ? g_left_0 : _4574;
    assign _4576 = _2686 ? _4575 : g_left_0;
    assign _4577 = _2678 ? _4576 : g_left_0;
    assign _4583 = _2610 ? _4582 : _4577;
    assign _4585 = _4571 ? _4584 : _4583;
    assign _4587 = _2935 ? _1639 : _4585;
    assign _188 = _4587;
    always @(posedge _277) begin
        if (_275)
            g_left_0 <= _1639;
        else
            g_left_0 <= _188;
    end
    assign _2684 = g_left_0 == _1639;
    assign _2685 = ~ _2684;
    assign _3348 = ~ g_data_left_0;
    assign _3347 = _2610 & _2624;
    assign _3349 = _3347 & _3348;
    assign _3350 = _3349 & _2685;
    assign _4691 = _3350 ? _4690 : _4687;
    assign _4692 = _2624 ? _4691 : _4663;
    assign _4693 = _2971 ? _4663 : _4692;
    assign _4598 = _218[1:1];
    assign _4599 = ~ _4598;
    assign _4594 = _1331[4:0];
    assign _4596 = _4594 == _1738;
    assign _4591 = _1331[5:5];
    assign _4593 = _4591 == _2862;
    assign _4597 = _4593 & _4596;
    assign _4600 = _4597 & _4599;
    assign _4601 = _4600 ? _1261 : _4590;
    assign _4602 = _3074 ? _4601 : _4590;
    assign _189 = _4602;
    always @(posedge _277) begin
        if (_275)
            _4590 <= _1283;
        else
            _4590 <= _189;
    end
    assign _4613 = _218[1:1];
    assign _4614 = ~ _4613;
    assign _4609 = _1331[4:0];
    assign _4611 = _4609 == _1744;
    assign _4606 = _1331[5:5];
    assign _4608 = _4606 == _2862;
    assign _4612 = _4608 & _4611;
    assign _4615 = _4612 & _4614;
    assign _4616 = _4615 ? _1261 : _4605;
    assign _4617 = _3074 ? _4616 : _4605;
    assign _190 = _4617;
    always @(posedge _277) begin
        if (_275)
            _4605 <= _1283;
        else
            _4605 <= _190;
    end
    assign _4628 = _218[1:1];
    assign _4629 = ~ _4628;
    assign _4624 = _1331[4:0];
    assign _4626 = _4624 == _1750;
    assign _4621 = _1331[5:5];
    assign _4623 = _4621 == _2862;
    assign _4627 = _4623 & _4626;
    assign _4630 = _4627 & _4629;
    assign _4631 = _4630 ? _1261 : _4620;
    assign _4632 = _3074 ? _4631 : _4620;
    assign _191 = _4632;
    always @(posedge _277) begin
        if (_275)
            _4620 <= _1283;
        else
            _4620 <= _191;
    end
    assign _4643 = _218[1:1];
    assign _4644 = ~ _4643;
    assign _4639 = _1331[4:0];
    assign _4641 = _4639 == _1756;
    assign _4636 = _1331[5:5];
    assign _4638 = _4636 == _2862;
    assign _4642 = _4638 & _4641;
    assign _4645 = _4642 & _4644;
    assign _4646 = _4645 ? _1261 : _4635;
    assign _4647 = _3074 ? _4646 : _4635;
    assign _192 = _4647;
    always @(posedge _277) begin
        if (_275)
            _4635 <= _1283;
        else
            _4635 <= _192;
    end
    assign _4657 = { _4635,
                     _4620,
                     _4605,
                     _4590 };
    assign _4654 = g_crc_0[31:31];
    assign _4655 = _3870 ^ _4654;
    assign _4658 = _4655 ? _4657 : _1250;
    assign _4651 = g_crc_0[30:0];
    assign _4653 = { _4651,
                     _1067 };
    assign _4659 = _4653 ^ _4658;
    assign _4648 = g_crc_0[30:0];
    assign _4650 = { _4648,
                     _1067 };
    assign _4660 = g_data_left_0 ? _4659 : _4650;
    assign _4661 = _2623 ? g_crc_0 : _4660;
    assign _4662 = _2686 ? _4661 : g_crc_0;
    assign _4663 = _2678 ? _4662 : g_crc_0;
    assign _4694 = _2610 ? _4693 : _4663;
    assign _4696 = _2935 ? _4695 : _4694;
    assign _4698 = _2715 ? _1250 : _4696;
    assign _193 = _4698;
    always @(posedge _277) begin
        if (_275)
            g_crc_0 <= _1250;
        else
            g_crc_0 <= _193;
    end
    assign _3354 = g_crc_0[31:31];
    assign _3356 = _3354 ^ _3355;
    assign _4718 = _4717 ? _4715 : g_lim_0;
    assign _4719 = g_len_cap_0 ? _4718 : g_lim_0;
    assign _194 = _4719;
    always @(posedge _277) begin
        if (_275)
            g_lim_0 <= _1283;
        else
            g_lim_0 <= _194;
    end
    assign _2643 = { _1283,
                     g_lim_0 };
    assign _4727 = _218[1:1];
    assign _4728 = ~ _4727;
    assign _4723 = _1331[4:0];
    assign _4725 = _4723 == _1810;
    assign _4720 = _1331[5:5];
    assign _4722 = _4720 == _2862;
    assign _4726 = _4722 & _4725;
    assign _4729 = _4726 & _4728;
    assign _4730 = _4729 ? _1261 : _2637;
    assign _4731 = _3074 ? _4730 : _2637;
    assign _195 = _4731;
    always @(posedge _277) begin
        if (_275)
            _2637 <= _1283;
        else
            _2637 <= _195;
    end
    assign _4739 = _218[1:1];
    assign _4740 = ~ _4739;
    assign _4735 = _1331[4:0];
    assign _4737 = _4735 == _1816;
    assign _4732 = _1331[5:5];
    assign _4734 = _4732 == _2862;
    assign _4738 = _4734 & _4737;
    assign _4741 = _4738 & _4740;
    assign _4742 = _4741 ? _1261 : _2634;
    assign _4743 = _3074 ? _4742 : _2634;
    assign _196 = _4743;
    always @(posedge _277) begin
        if (_275)
            _2634 <= _1283;
        else
            _2634 <= _196;
    end
    assign _2638 = { _2634,
                     _2637 };
    assign _3266 = g_sr_0[14:0];
    assign _3267 = { _3266,
                     _2962 };
    assign _4744 = _2624 ? _3267 : g_sr_0;
    assign _4745 = _2971 ? g_sr_0 : _4744;
    assign _4746 = _2610 ? _4745 : g_sr_0;
    assign _4748 = _2935 ? _1174 : _4746;
    assign _197 = _4748;
    always @(posedge _277) begin
        if (_275)
            g_sr_0 <= _1174;
        else
            g_sr_0 <= _197;
    end
    assign _4710 = g_sr_0[3:0];
    assign _4756 = _218[1:1];
    assign _4757 = ~ _4756;
    assign _4752 = _1331[4:0];
    assign _4754 = _4752 == _1828;
    assign _4749 = _1331[5:5];
    assign _4751 = _4749 == _2862;
    assign _4755 = _4751 & _4754;
    assign _4758 = _4755 & _4757;
    assign _4759 = _4758 ? _1261 : _4708;
    assign _4760 = _3074 ? _4759 : _4708;
    assign _198 = _4760;
    always @(posedge _277) begin
        if (_275)
            _4708 <= _1283;
        else
            _4708 <= _198;
    end
    assign _4709 = _4708[3:0];
    assign _4711 = _4709 < _4710;
    assign _4712 = _4711 ? _4709 : _4710;
    assign _4714 = { _1067,
                     _4712,
                     _1075 };
    assign _2655 = _2654[5:0];
    assign _4704 = { _1395,
                     _2655 };
    assign _4715 = _4704 + _4714;
    assign _4716 = { _1283,
                     _4715 };
    assign _4717 = _4716 < _2638;
    assign _4806 = _4717 ? _2862 : g_len_known_0;
    assign _4768 = _218[1:1];
    assign _4769 = ~ _4768;
    assign _4764 = _1331[4:0];
    assign _4766 = _4764 == _1822;
    assign _4761 = _1331[5:5];
    assign _4763 = _4761 == _2862;
    assign _4767 = _4763 & _4766;
    assign _4770 = _4767 & _4769;
    assign _4771 = _4770 ? _1261 : _4673;
    assign _4772 = _3074 ? _4771 : _4673;
    assign _199 = _4772;
    always @(posedge _277) begin
        if (_275)
            _4673 <= _1283;
        else
            _4673 <= _199;
    end
    assign _4674 = _4673[5:0];
    assign _4792 = g_cnt_0[5:0];
    assign _4793 = _4792 == _4674;
    assign _4788 = g_cnt_0[15:6];
    assign _4790 = _4788 == _1079;
    assign _3261 = _2654[6:6];
    assign _4786 = ~ _3261;
    assign _4780 = _218[1:1];
    assign _4781 = ~ _4780;
    assign _4776 = _1331[4:0];
    assign _4778 = _4776 == _1732;
    assign _4773 = _1331[5:5];
    assign _4775 = _4773 == _2862;
    assign _4779 = _4775 & _4778;
    assign _4782 = _4779 & _4781;
    assign _4783 = _4782 ? _1261 : _2654;
    assign _4784 = _3074 ? _4783 : _2654;
    assign _200 = _4784;
    always @(posedge _277) begin
        if (_275)
            _2654 <= _1283;
        else
            _2654 <= _200;
    end
    assign _4785 = _2654[7:7];
    assign _4787 = _4785 & _4786;
    assign _4791 = _4787 & _4790;
    assign _4794 = _4791 & _4793;
    assign _4796 = _4794 ? _2862 : g_len_cap_0;
    assign _4797 = _2646 ? _4796 : g_len_cap_0;
    assign _4798 = _2624 ? _4797 : g_len_cap_0;
    assign _4799 = _2971 ? g_len_cap_0 : _4798;
    assign _4800 = _2610 ? _4799 : g_len_cap_0;
    assign _4802 = g_len_cap_0 ? _1067 : _4800;
    assign _4804 = _2935 ? _1067 : _4802;
    assign _201 = _4804;
    always @(posedge _277) begin
        if (_275)
            g_len_cap_0 <= _1067;
        else
            g_len_cap_0 <= _201;
    end
    assign _4807 = g_len_cap_0 ? _4806 : g_len_known_0;
    assign _4809 = _2935 ? _1067 : _4807;
    assign _202 = _4809;
    always @(posedge _277) begin
        if (_275)
            g_len_known_0 <= _1067;
        else
            g_len_known_0 <= _202;
    end
    assign _2644 = g_len_known_0 ? _2643 : _2638;
    assign _4829 = g_cnt_0 + _5474;
    assign _2625 = _2610 & _2624;
    assign _2646 = _2625 & g_data_left_0;
    assign _4830 = _2646 ? _4829 : _4827;
    assign _2624 = ~ _2623;
    assign _4831 = _2624 ? _4830 : _4827;
    assign _4812 = _2971 ? _4811 : _2962;
    assign _4810 = _2686 ? _3870 : g_last_0;
    assign _4811 = _2678 ? _4810 : g_last_0;
    assign _4813 = _2610 ? _4812 : _4811;
    assign _4815 = _2935 ? _2862 : _4813;
    assign _203 = _4815;
    always @(posedge _277) begin
        if (_275)
            g_last_0 <= vdd;
        else
            g_last_0 <= _203;
    end
    assign _2967 = ~ g_last_0;
    assign _2964 = _2614 == _1274;
    assign _2968 = _2964 ? _2967 : gnd;
    assign _4817 = _2530 == _1274;
    assign _4818 = _4817 ? _2520 : g_prev_0;
    assign _4819 = _2610 ? _4818 : g_prev_0;
    assign _4821 = _2935 ? _2862 : _4819;
    assign _204 = _4821;
    always @(posedge _277) begin
        if (_275)
            g_prev_0 <= vdd;
        else
            g_prev_0 <= _204;
    end
    assign _2961 = _2520 == g_prev_0;
    assign _2958 = _2530 == _1274;
    assign _2962 = _2958 ? _2961 : _2520;
    assign _2969 = _2962 == _2968;
    assign _2970 = ~ _2969;
    assign _2971 = _2623 & _2970;
    assign _4832 = _2971 ? _4827 : _4831;
    assign _4823 = g_cnt_0 + _5474;
    assign _4824 = g_data_left_0 ? _4823 : g_cnt_0;
    assign _4825 = _2623 ? g_cnt_0 : _4824;
    assign _4826 = _2686 ? _4825 : g_cnt_0;
    assign _4827 = _2678 ? _4826 : g_cnt_0;
    assign _4833 = _2610 ? _4832 : _4827;
    assign _4835 = _2935 ? _1174 : _4833;
    assign _205 = _4835;
    always @(posedge _277) begin
        if (_275)
            g_cnt_0 <= _1174;
        else
            g_cnt_0 <= _205;
    end
    assign g_data_left_0 = g_cnt_0 < _2644;
    assign _3869 = g_data_left_0 ? _3868 : _3356;
    assign _3870 = _2623 ? _2968 : _3869;
    assign _4841 = _3870 == g_last_0;
    assign _4839 = g_run_0 == _1075;
    assign _4840 = ~ _4839;
    assign _4842 = _4840 & _4841;
    assign _4846 = _4842 ? _4845 : _2206;
    assign _4837 = _2614 == _1275;
    assign _4851 = _4837 ? _4850 : _4846;
    assign _4852 = _2686 ? _4851 : g_run_0;
    assign _4853 = _2678 ? _4852 : g_run_0;
    assign _4871 = _2610 ? _4870 : _4853;
    assign _4873 = _2935 ? _1075 : _4871;
    assign _206 = _4873;
    always @(posedge _277) begin
        if (_275)
            g_run_0 <= _1075;
        else
            g_run_0 <= _206;
    end
    assign _2622 = g_run_0 == _2621;
    assign _4881 = _218[1:1];
    assign _4882 = ~ _4881;
    assign _4877 = _1331[4:0];
    assign _4879 = _4877 == _1720;
    assign _4874 = _1331[5:5];
    assign _4876 = _4874 == _2862;
    assign _4880 = _4876 & _4879;
    assign _4883 = _4880 & _4882;
    assign _4884 = _4883 ? _1261 : _2613;
    assign _4885 = _3074 ? _4884 : _2613;
    assign _207 = _4885;
    always @(posedge _277) begin
        if (_275)
            _2613 <= _1283;
        else
            _2613 <= _207;
    end
    assign _2614 = _2613[1:0];
    assign _2616 = _2614 == _1395;
    assign _2617 = ~ _2616;
    assign _2623 = _2617 & _2622;
    assign _2679 = _2623 | g_data_left_0;
    assign _2686 = _2679 | _2685;
    assign _4899 = _2686 ? _4898 : _2862;
    assign _2669 = ~ _2502;
    assign _2670 = _2498 & _2669;
    assign _2678 = _2670 & _2677;
    assign _4900 = _2678 ? _4899 : f_lane1_out;
    assign _2674 = _2581 == _1174;
    assign _2672 = _2539 == _1174;
    assign _2675 = _2574 ? _2674 : _2672;
    assign _2676 = _2535 ? vdd : _2675;
    assign _2677 = _2504 ? _2608 : _2676;
    assign _4892 = ~ _2677;
    assign _4889 = _2530 == _1275;
    assign _4886 = ~ _2502;
    assign _4887 = _2498 & _4886;
    assign _4890 = _4887 & _4889;
    assign _4891 = _4890 & _2609;
    assign _4893 = _4891 & _4892;
    assign _4901 = _4893 ? _3842 : _4900;
    assign _4903 = _2949 ? _2862 : _4901;
    assign _4905 = _2667 ? _2862 : _4903;
    assign _4907 = _2935 ? _2862 : _4905;
    assign _4909 = _2715 ? _2862 : _4907;
    assign _208 = _4909;
    always @(posedge _277) begin
        if (_275)
            f_lane1_out <= vdd;
        else
            f_lane1_out <= _208;
    end
    assign _2947 = _2520 == f_lane1_out;
    assign _2948 = ~ _2947;
    assign _2943 = _2530 == _1275;
    assign _2944 = ~ _2943;
    assign _2940 = ~ _2504;
    assign _2938 = _2501[6:6];
    assign _2936 = ~ _2502;
    assign _2937 = _2498 & _2936;
    assign _2939 = _2937 & _2938;
    assign _2941 = _2939 & _2940;
    assign _2945 = _2941 & _2944;
    assign _2946 = _2945 & _2609;
    assign _2949 = _2946 & _2948;
    assign _5037 = _2949 ? _1395 : _5035;
    assign _2606 = ~ _2600;
    assign _2607 = _2603 & _2606;
    always @(posedge _277) begin
        if (_275)
            _2603 <= _1067;
        else
            _2603 <= _2600;
    end
    assign _2604 = ~ _2603;
    assign _2596 = _304[7:7];
    assign _2595 = _304[6:6];
    assign _2594 = _304[5:5];
    assign _2593 = _304[4:4];
    assign _2592 = _304[3:3];
    assign _2591 = _304[2:2];
    assign _2590 = _304[1:1];
    assign _2589 = _304[0:0];
    assign _2588 = _2507[2:0];
    always @* begin
        case (_2588)
        0:
            _2597 <= _2589;
        1:
            _2597 <= _2590;
        2:
            _2597 <= _2591;
        3:
            _2597 <= _2592;
        4:
            _2597 <= _2593;
        5:
            _2597 <= _2594;
        6:
            _2597 <= _2595;
        default:
            _2597 <= _2596;
        endcase
    end
    always @(posedge _277) begin
        if (_275)
            _2600 <= _1067;
        else
            _2600 <= _2597;
    end
    assign _2605 = _2600 & _2604;
    assign _2587 = _2501[2:2];
    assign _2608 = _2587 ? _2607 : _2605;
    assign _2585 = _2570 == _1174;
    assign _2582 = _2581 == _2570;
    assign _2575 = _2539 == _2570;
    assign _2573 = ~ _2529;
    assign _2564 = _2547[15:2];
    assign _2565 = { _1395,
                     _2564 };
    assign _2561 = _2547[15:1];
    assign _2562 = { _1067,
                     _2561 };
    assign _2566 = _2562 + _2565;
    assign _2558 = _2547[15:1];
    assign _2559 = { _1067,
                     _2558 };
    assign _2556 = _2502 & _2532;
    assign _2567 = _2556 ? _2566 : _2559;
    always @(posedge _277) begin
        if (_275)
            _2570 <= _1174;
        else
            _2570 <= _2567;
    end
    assign _2571 = _2539 < _2570;
    assign _2548 = _2547[15:2];
    assign _2549 = { _1395,
                     _2548 };
    always @(posedge _277) begin
        if (_275)
            _2552 <= _1174;
        else
            _2552 <= _2549;
    end
    assign _4994 = ~ _2529;
    assign _4995 = _2572 & _4994;
    assign _4996 = _4995 ? _2581 : _2539;
    assign _4998 = _2535 ? _1174 : _4996;
    assign _5000 = _4998 + _5474;
    assign _4978 = _4972 == _1134;
    assign _2577 = _2547[15:1];
    assign _2578 = { _1067,
                     _2577 };
    always @(posedge _277) begin
        if (_275)
            _2581 <= _1174;
        else
            _2581 <= _2578;
    end
    assign _4974 = { gnd,
                     _2581 };
    assign _4975 = _4974 == _4972;
    assign _4968 = { gnd,
                     _2547 };
    always @(posedge _277) begin
        if (_275)
            _4971 <= _1134;
        else
            _4971 <= _4968;
    end
    assign _4917 = _218[1:1];
    assign _4918 = ~ _4917;
    assign _4913 = _1331[4:0];
    assign _4915 = _4913 == _1690;
    assign _4910 = _1331[5:5];
    assign _4912 = _4910 == _2862;
    assign _4916 = _4912 & _4915;
    assign _4919 = _4916 & _4918;
    assign _4920 = _4919 ? _1261 : _2546;
    assign _4921 = _3074 ? _4920 : _2546;
    assign _209 = _4921;
    always @(posedge _277) begin
        if (_275)
            _2546 <= _1283;
        else
            _2546 <= _209;
    end
    assign _4929 = _218[1:1];
    assign _4930 = ~ _4929;
    assign _4925 = _1331[4:0];
    assign _4927 = _4925 == _1696;
    assign _4922 = _1331[5:5];
    assign _4924 = _4922 == _2862;
    assign _4928 = _4924 & _4927;
    assign _4931 = _4928 & _4930;
    assign _4932 = _4931 ? _1261 : _2543;
    assign _4933 = _3074 ? _4932 : _2543;
    assign _210 = _4933;
    always @(posedge _277) begin
        if (_275)
            _2543 <= _1283;
        else
            _2543 <= _210;
    end
    assign _2547 = { _2543,
                     _2546 };
    assign _4962 = { gnd,
                     _2547 };
    assign _4964 = _4962 - _4409;
    always @(posedge _277) begin
        if (_275)
            _4967 <= _1134;
        else
            _4967 <= _4964;
    end
    assign _4944 = _218[1:1];
    assign _4945 = ~ _4944;
    assign _4940 = _1331[4:0];
    assign _4942 = _4940 == _1702;
    assign _4937 = _1331[5:5];
    assign _4939 = _4937 == _2862;
    assign _4943 = _4939 & _4942;
    assign _4946 = _4943 & _4945;
    assign _4947 = _4946 ? _1261 : _4936;
    assign _4948 = _3074 ? _4947 : _4936;
    assign _211 = _4948;
    always @(posedge _277) begin
        if (_275)
            _4936 <= _1283;
        else
            _4936 <= _211;
    end
    assign _4982 = { gnd,
                     _4936 };
    assign _4984 = _4983[7:0];
    assign _4985 = _4980 ? _4984 : _4956;
    assign _4986 = _4953 ? _4985 : _4956;
    assign _4988 = _2935 ? _1283 : _4986;
    assign _212 = _4988;
    always @(posedge _277) begin
        if (_275)
            _4956 <= _1283;
        else
            _4956 <= _212;
    end
    assign _4981 = { gnd,
                     _4956 };
    assign _4983 = _4981 + _4982;
    assign _4989 = _4983[8:8];
    assign _4990 = _4980 ? _4989 : _4961;
    assign _4991 = _4953 ? _4990 : _4961;
    assign _4993 = _2935 ? _1067 : _4991;
    assign _213 = _4993;
    always @(posedge _277) begin
        if (_275)
            _4961 <= _1067;
        else
            _4961 <= _213;
    end
    assign _4972 = _4961 ? _4971 : _4967;
    assign _4958 = { gnd,
                     _2539 };
    assign _4973 = _4958 == _4972;
    assign _4976 = _2574 ? _4975 : _4973;
    assign _4979 = _2535 ? _4978 : _4976;
    assign _4957 = ~ _2504;
    assign _4980 = _4957 & _4979;
    assign _5002 = _4980 ? _1174 : _5000;
    assign _4952 = ~ _2504;
    assign _4950 = _2529 & _2527;
    assign _627 = g_mode == _1333;
    assign _4949 = _2498 | _627;
    assign _4951 = _4949 | _4950;
    assign _4953 = _4951 & _4952;
    assign _5003 = _4953 ? _5002 : _2539;
    assign _5005 = _2935 ? _1174 : _5003;
    assign _214 = _5005;
    always @(posedge _277) begin
        if (_275)
            _2539 <= _1174;
        else
            _2539 <= _214;
    end
    assign _2553 = _2539 < _2552;
    assign _2554 = ~ _2553;
    assign _2536 = _2527 & _2532;
    assign _2555 = _2536 & _2554;
    assign _2572 = _2555 & _2571;
    assign _2574 = _2572 & _2573;
    assign _2583 = _2574 ? _2582 : _2575;
    assign _2530 = _2501[4:3];
    assign _2532 = _2530 == _1275;
    assign _2533 = ~ _2532;
    assign _2534 = _2529 | _2533;
    assign _2526 = ~ _2504;
    always @(posedge _277) begin
        if (_275)
            _2523 <= _1067;
        else
            _2523 <= _2520;
    end
    assign _2516 = _304[7:7];
    assign _2515 = _304[6:6];
    assign _2514 = _304[5:5];
    assign _2513 = _304[4:4];
    assign _2512 = _304[3:3];
    assign _2511 = _304[2:2];
    assign _2510 = _304[1:1];
    assign _2509 = _304[0:0];
    assign _5013 = _218[1:1];
    assign _5014 = ~ _5013;
    assign _5009 = _1331[4:0];
    assign _5011 = _5009 == _1714;
    assign _5006 = _1331[5:5];
    assign _5008 = _5006 == _2862;
    assign _5012 = _5008 & _5011;
    assign _5015 = _5012 & _5014;
    assign _5016 = _5015 ? _1261 : _2507;
    assign _5017 = _3074 ? _5016 : _2507;
    assign _215 = _5017;
    always @(posedge _277) begin
        if (_275)
            _2507 <= _1283;
        else
            _2507 <= _215;
    end
    assign _2508 = _2507[5:3];
    always @* begin
        case (_2508)
        0:
            _2517 <= _2509;
        1:
            _2517 <= _2510;
        2:
            _2517 <= _2511;
        3:
            _2517 <= _2512;
        4:
            _2517 <= _2513;
        5:
            _2517 <= _2514;
        6:
            _2517 <= _2515;
        default:
            _2517 <= _2516;
        endcase
    end
    always @(posedge _277) begin
        if (_275)
            _2520 <= _1067;
        else
            _2520 <= _2517;
    end
    assign _2524 = _2520 ^ _2523;
    assign _2525 = _2502 & _2524;
    assign _2527 = _2525 & _2526;
    assign _2535 = _2527 & _2534;
    assign _2586 = _2535 ? _2585 : _2583;
    assign _2504 = _2501[1:1];
    assign _2609 = _2504 ? _2608 : _2586;
    assign _5025 = _218[1:1];
    assign _5026 = ~ _5025;
    assign _5021 = _1331[4:0];
    assign _5023 = _5021 == _1708;
    assign _5018 = _1331[5:5];
    assign _5020 = _5018 == _2862;
    assign _5024 = _5020 & _5023;
    assign _5027 = _5024 & _5026;
    assign _5028 = _5027 ? _1261 : _2501;
    assign _5029 = _3074 ? _5028 : _2501;
    assign _216 = _5029;
    always @(posedge _277) begin
        if (_275)
            _2501 <= _1283;
        else
            _2501 <= _216;
    end
    assign _2502 = _2501[0:0];
    assign _2498 = g_mode == _1275;
    assign _2503 = _2498 & _2502;
    assign _2610 = _2503 & _2609;
    assign _5089 = _2610 ? _5088 : _5037;
    assign _2667 = _220 == _2236;
    assign _5091 = _2667 ? _1395 : _5089;
    assign _4571 = _220 == _2242;
    assign _5098 = _4571 ? _5097 : _5091;
    assign _2935 = _220 == _2230;
    assign _5104 = _2935 ? _5103 : _5098;
    assign _2714 = _220 == _1360;
    assign _2715 = _2714 | _1390;
    assign _5106 = _2715 ? _1395 : _5104;
    assign _217 = _5106;
    always @(posedge _277) begin
        if (_275)
            g_mode <= _1395;
        else
            g_mode <= _217;
    end
    assign _2529 = g_mode == _1274;
    assign _3029 = _2529 | _2498;
    assign _5107 = { _3029,
                     _3026 };
    assign _218 = _5107;
    assign _5115 = _218[0:0];
    assign _5116 = ~ _5115;
    assign _5111 = _1331[4:0];
    assign _5113 = _5111 == _1708;
    assign _5108 = _1331[5:5];
    assign _5110 = _5108 == _1067;
    assign _5114 = _5110 & _5113;
    assign _5117 = _5114 & _5116;
    assign _5118 = _5117 ? _1261 : _2258;
    assign _3073 = _1245 == _2236;
    assign _3074 = _1244 & _3073;
    assign _5119 = _3074 ? _5118 : _2258;
    assign _219 = _5119;
    always @(posedge _277) begin
        if (_275)
            _2258 <= _1283;
        else
            _2258 <= _219;
    end
    assign _2259 = _2258[0:0];
    assign _2891 = ~ _2259;
    assign _2892 = _2255 & _2891;
    assign _2894 = _2892 & _2893;
    assign _2896 = _2894 & _2895;
    assign _2900 = _2896 & _2899;
    assign _2901 = _2900 & _2366;
    assign _2904 = _2901 & _2903;
    assign _5131 = _2904 ? _1395 : _5129;
    assign _5183 = _2367 ? _5182 : _5131;
    assign _2424 = _220 == _2212;
    assign _5185 = _2424 ? _1395 : _5183;
    assign _4156 = _220 == _2218;
    assign _5192 = _4156 ? _5191 : _5185;
    assign _2890 = _220 == _2206;
    assign _5198 = _2890 ? _5197 : _5192;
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
    assign _5120 = ~ _1425;
    assign _5121 = _1191 & _5120;
    assign _5123 = _5121 ? _1432 : _1075;
    assign _220 = _5123;
    assign _2468 = _220 == _1360;
    assign _2469 = _2468 | _1390;
    assign _5200 = _2469 ? _1395 : _5198;
    assign _221 = _5200;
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
    assign _2461 = _2422 | _2460;
    assign _3555 = _2461 | _2708;
    assign _5203 = _1261[5:0];
    assign _5202 = _2802 == _2880;
    assign _5204 = _5202 ? _5203 : _1194;
    assign _5205 = _2800 ? _5204 : _1194;
    assign _222 = _5205;
    always @(posedge _277) begin
        if (_275)
            _1194 <= _1639;
        else
            _1194 <= _222;
    end
    assign _2462 = _1194[3:3];
    assign _3556 = _2462 & _3555;
    assign _223 = _3556;
    assign _3593 = _223 | _3592;
    assign _3595 = _3593 & _3594;
    assign _5206 = _3595 ^ _4467;
    assign _5212 = _5206 ? _5211 : _224;
    always @(posedge _277) begin
        if (_275)
            _5215 <= _1639;
        else
            _5215 <= _5212;
    end
    assign _224 = _5215;
    assign _596 = _224 == _1639;
    assign _5217 = _596 ? _1281 : _3789;
    assign _2833 = _695[28:27];
    assign _2831 = _712[95:94];
    assign _2830 = _706[95:94];
    assign _2829 = _700[95:94];
    assign _2828 = _300[95:94];
    always @* begin
        case (f_winner)
        0:
            _2832 <= _2828;
        1:
            _2832 <= _2829;
        2:
            _2832 <= _2830;
        default:
            _2832 <= _2831;
        endcase
    end
    assign _2834 = _1393 ? _2833 : _2832;
    always @* begin
        case (_2834)
        0:
            _5229 <= _589;
        1:
            _5229 <= _5217;
        2:
            _5229 <= _5226;
        default:
            _5229 <= _5228;
        endcase
    end
    assign _5230 = _1394 ? _5229 : _589;
    assign _225 = _5230;
    always @(posedge _277) begin
        if (_275)
            _589 <= _1283;
        else
            _589 <= _225;
    end
    assign _590 = _589[0:0];
    assign _5241 = 8'b00001000;
    assign _5240 = 8'b00000111;
    assign _5239 = _584 - _2489;
    assign _5236 = _695[30:29];
    assign _712 = _299[511:400];
    assign _5234 = _712[99:98];
    assign _706 = _299[399:288];
    assign _5233 = _706[99:98];
    assign _5232 = _700[99:98];
    assign _5231 = _300[99:98];
    always @* begin
        case (f_winner)
        0:
            _5235 <= _5231;
        1:
            _5235 <= _5232;
        2:
            _5235 <= _5233;
        default:
            _5235 <= _5234;
        endcase
    end
    assign _5237 = _1393 ? _5236 : _5235;
    always @* begin
        case (_5237)
        0:
            _5242 <= _584;
        1:
            _5242 <= _5239;
        2:
            _5242 <= _5240;
        default:
            _5242 <= _5241;
        endcase
    end
    assign _5243 = _1394 ? _5242 : _584;
    assign _226 = _5243;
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
    assign _5258 = _540 + _2206;
    assign _5254 = _540 == _2242;
    assign _5255 = ~ _5254;
    assign _5252 = _320[0:0];
    assign _5256 = _5252 & _5255;
    assign _5259 = _5256 ? _5258 : _540;
    assign _5249 = _320[0:0];
    assign _5250 = ~ _5249;
    assign _5248 = f_chg_now[0:0];
    assign _5251 = _5248 & _5250;
    assign _5261 = _5251 ? _2206 : _5259;
    assign _5245 = _284 == _1275;
    assign _5247 = _5245 ? _1075 : _540;
    assign _5244 = _284 == _1274;
    assign _5262 = _5244 ? _5261 : _5247;
    assign _227 = _5262;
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
    assign _5277 = _519 + _2206;
    assign _5273 = _519 == _2242;
    assign _5274 = ~ _5273;
    assign _5271 = _320[1:1];
    assign _5275 = _5271 & _5274;
    assign _5278 = _5275 ? _5277 : _519;
    assign _5268 = _320[1:1];
    assign _5269 = ~ _5268;
    assign _5267 = f_chg_now[1:1];
    assign _5270 = _5267 & _5269;
    assign _5280 = _5270 ? _2206 : _5278;
    assign _5264 = _284 == _1275;
    assign _5266 = _5264 ? _1075 : _519;
    assign _5263 = _284 == _1274;
    assign _5281 = _5263 ? _5280 : _5266;
    assign _228 = _5281;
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
    assign _5296 = _496 + _2206;
    assign _5292 = _496 == _2242;
    assign _5293 = ~ _5292;
    assign _5290 = _320[2:2];
    assign _5294 = _5290 & _5293;
    assign _5297 = _5294 ? _5296 : _496;
    assign _5287 = _320[2:2];
    assign _5288 = ~ _5287;
    assign _5286 = f_chg_now[2:2];
    assign _5289 = _5286 & _5288;
    assign _5299 = _5289 ? _2206 : _5297;
    assign _5283 = _284 == _1275;
    assign _5285 = _5283 ? _1075 : _496;
    assign _5282 = _284 == _1274;
    assign _5300 = _5282 ? _5299 : _5285;
    assign _229 = _5300;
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
    assign _5315 = _475 + _2206;
    assign _5311 = _475 == _2242;
    assign _5312 = ~ _5311;
    assign _5309 = _320[3:3];
    assign _5313 = _5309 & _5312;
    assign _5316 = _5313 ? _5315 : _475;
    assign _5306 = _320[3:3];
    assign _5307 = ~ _5306;
    assign _5305 = f_chg_now[3:3];
    assign _5308 = _5305 & _5307;
    assign _5318 = _5308 ? _2206 : _5316;
    assign _5302 = _284 == _1275;
    assign _5304 = _5302 ? _1075 : _475;
    assign _5301 = _284 == _1274;
    assign _5319 = _5301 ? _5318 : _5304;
    assign _230 = _5319;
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
    assign _5334 = _450 + _2206;
    assign _5330 = _450 == _2242;
    assign _5331 = ~ _5330;
    assign _5328 = _320[4:4];
    assign _5332 = _5328 & _5331;
    assign _5335 = _5332 ? _5334 : _450;
    assign _5325 = _320[4:4];
    assign _5326 = ~ _5325;
    assign _5324 = f_chg_now[4:4];
    assign _5327 = _5324 & _5326;
    assign _5337 = _5327 ? _2206 : _5335;
    assign _5321 = _284 == _1275;
    assign _5323 = _5321 ? _1075 : _450;
    assign _5320 = _284 == _1274;
    assign _5338 = _5320 ? _5337 : _5323;
    assign _231 = _5338;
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
    assign _5353 = _429 + _2206;
    assign _5349 = _429 == _2242;
    assign _5350 = ~ _5349;
    assign _5347 = _320[5:5];
    assign _5351 = _5347 & _5350;
    assign _5354 = _5351 ? _5353 : _429;
    assign _5344 = _320[5:5];
    assign _5345 = ~ _5344;
    assign _5343 = f_chg_now[5:5];
    assign _5346 = _5343 & _5345;
    assign _5356 = _5346 ? _2206 : _5354;
    assign _5340 = _284 == _1275;
    assign _5342 = _5340 ? _1075 : _429;
    assign _5339 = _284 == _1274;
    assign _5357 = _5339 ? _5356 : _5342;
    assign _232 = _5357;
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
    assign _5372 = _406 + _2206;
    assign _5368 = _406 == _2242;
    assign _5369 = ~ _5368;
    assign _5366 = _320[6:6];
    assign _5370 = _5366 & _5369;
    assign _5373 = _5370 ? _5372 : _406;
    assign _5363 = _320[6:6];
    assign _5364 = ~ _5363;
    assign _5362 = f_chg_now[6:6];
    assign _5365 = _5362 & _5364;
    assign _5375 = _5365 ? _2206 : _5373;
    assign _5359 = _284 == _1275;
    assign _5361 = _5359 ? _1075 : _406;
    assign _5358 = _284 == _1274;
    assign _5376 = _5358 ? _5375 : _5361;
    assign _233 = _5376;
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
    assign _5391 = _385 + _2206;
    assign _5387 = _385 == _2242;
    assign _5388 = ~ _5387;
    assign _5385 = _320[7:7];
    assign _5389 = _5385 & _5388;
    assign _5392 = _5389 ? _5391 : _385;
    assign _5382 = _320[7:7];
    assign _5383 = ~ _5382;
    assign _5381 = f_chg_now[7:7];
    assign _5384 = _5381 & _5383;
    assign _5394 = _5384 ? _2206 : _5392;
    assign _5378 = _284 == _1275;
    assign _5380 = _5378 ? _1075 : _385;
    assign _5377 = _284 == _1274;
    assign _5395 = _5377 ? _5394 : _5380;
    assign _234 = _5395;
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
    assign _5398 = _351 == _2206;
    assign _5399 = _5398 ? _253 : _298;
    assign _5396 = _284 == _1274;
    assign _5400 = _5396 ? _5399 : _298;
    assign _235 = _5400;
    always @(posedge _277) begin
        if (_275)
            _298 <= _1349;
        else
            _298 <= _235;
    end
    assign _365 = _351 == _2206;
    assign _366 = f_in_fetch & _365;
    assign _367 = _366 ? _253 : _298;
    assign _5403 = _351 == _2212;
    assign _5404 = _5403 ? _253 : _295;
    assign _5401 = _284 == _1274;
    assign _5405 = _5401 ? _5404 : _295;
    assign _236 = _5405;
    always @(posedge _277) begin
        if (_275)
            _295 <= _1349;
        else
            _295 <= _236;
    end
    assign _361 = _351 == _2212;
    assign _362 = f_in_fetch & _361;
    assign _363 = _362 ? _253 : _295;
    assign _5408 = _351 == _2218;
    assign _5409 = _5408 ? _253 : _292;
    assign _5406 = _284 == _1274;
    assign _5410 = _5406 ? _5409 : _292;
    assign _237 = _5410;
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
    assign _5438 = _341 + _5474;
    assign _5434 = _341 == _1064;
    assign _5435 = ~ _5434;
    assign _5436 = _5432 & _5435;
    assign _5439 = _5436 ? _5438 : _341;
    assign _5418 = _5417[2:2];
    assign _5419 = _1394 & _5418;
    assign _5441 = _5419 ? _1174 : _5439;
    assign _5443 = _1387 ? _1174 : _5441;
    assign _238 = _5443;
    always @(posedge _277) begin
        if (_275)
            _341 <= _1174;
        else
            _341 <= _238;
    end
    assign _5455 = _338 + _5474;
    assign _5451 = _338 == _1064;
    assign _5452 = ~ _5451;
    assign _5430 = 9'b111111111;
    assign _5431 = _5423 == _5430;
    assign _5428 = 6'b111111;
    assign _5427 = _5423[5:0];
    assign _5429 = _5427 == _5428;
    assign _5422 = 9'b000000000;
    assign _5444 = 9'b000000001;
    assign _5445 = _5423 + _5444;
    assign _5447 = _1387 ? _5422 : _5445;
    assign _239 = _5447;
    always @(posedge _277) begin
        if (_275)
            _5423 <= _5422;
        else
            _5423 <= _239;
    end
    assign _5424 = _5423[2:0];
    assign _5426 = _5424 == _2242;
    assign _5420 = _695[63:62];
    always @* begin
        case (_5420)
        0:
            _5432 <= vdd;
        1:
            _5432 <= _5426;
        2:
            _5432 <= _5429;
        default:
            _5432 <= _5431;
        endcase
    end
    assign _5453 = _5432 & _5452;
    assign _5456 = _5453 ? _5455 : _338;
    assign _5448 = _5417[1:1];
    assign _5449 = _1394 & _5448;
    assign _5458 = _5449 ? _1174 : _5456;
    assign _5460 = _1387 ? _1174 : _5458;
    assign _240 = _5460;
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
    assign _5462 = _284 == _1275;
    assign _5464 = _5462 ? _1283 : _320;
    assign _5461 = _284 == _1274;
    assign _5465 = _5461 ? f_changed_all : _5464;
    assign _5467 = _1387 ? _1283 : _5465;
    assign _241 = _5467;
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
            _5415 <= _5411;
        1:
            _5415 <= _5412;
        2:
            _5415 <= _5413;
        default:
            _5415 <= _5414;
        endcase
    end
    assign _5417 = _1393 ? _5416 : _5415;
    assign _5468 = _5417[0:0];
    assign _1392 = _351 == _1360;
    assign f_in_fetch = _284 == _1274;
    assign _1393 = f_in_fetch & _1392;
    assign _1394 = _1393 | _1191;
    assign _5469 = _1394 & _5468;
    assign _5478 = _5469 ? _1174 : _5476;
    assign _5480 = _1387 ? _1174 : _5478;
    assign _244 = _5480;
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
    assign _5486 = f_viol_now ? _5485 : _351;
    assign _5489 = _1191 ? _5488 : _5486;
    assign _5482 = _284 == _1275;
    assign _5490 = _5482 ? _5489 : _351;
    assign _5481 = _284 == _1274;
    assign _5493 = _5481 ? _5492 : _5490;
    assign _5495 = _1387 ? _1075 : _5493;
    assign _245 = _5495;
    always @(posedge _277) begin
        if (_275)
            _351 <= _1075;
        else
            _351 <= _245;
    end
    assign _5498 = _351 == _1360;
    assign _5499 = _5498 ? _253 : _289;
    assign _5496 = _284 == _1274;
    assign _5500 = _5496 ? _5499 : _289;
    assign _246 = _5500;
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
    assign _5732 = _1191 ? _5731 : _5729;
    assign _5717 = _284 == _1333;
    assign _5719 = _5717 ? _1395 : _284;
    assign _5715 = _284 == _1275;
    assign _5733 = _5715 ? _5732 : _5719;
    assign _5714 = _284 == _1274;
    assign _5736 = _5714 ? _5735 : _5733;
    assign _5503 = _1261[1:1];
    assign _5502 = _2802 == _2885;
    assign _5504 = _5502 ? _5503 : _1067;
    assign _5505 = _2800 ? _5504 : _1067;
    assign _247 = _5505;
    always @(posedge _277) begin
        if (_275)
            _1390 <= _1067;
        else
            _1390 <= _247;
    end
    assign _5738 = _1390 ? _1395 : _5736;
    assign _5512 = _5511 ? _1261 : _5508;
    assign _5513 = _2873 ? _5512 : _5508;
    assign _248 = _5513;
    always @(posedge _277) begin
        if (_275)
            _5508 <= _1283;
        else
            _5508 <= _248;
    end
    assign _5520 = _5519 ? _1261 : _5516;
    assign _5521 = _2873 ? _5520 : _5516;
    assign _249 = _5521;
    always @(posedge _277) begin
        if (_275)
            _5516 <= _1283;
        else
            _5516 <= _249;
    end
    assign _5528 = _5527 ? _1261 : _5524;
    assign _5529 = _2873 ? _5528 : _5524;
    assign _250 = _5529;
    always @(posedge _277) begin
        if (_275)
            _5524 <= _1283;
        else
            _5524 <= _250;
    end
    assign _5536 = _5535 ? _1261 : _5532;
    assign _5537 = _2873 ? _5536 : _5532;
    assign _251 = _5537;
    always @(posedge _277) begin
        if (_275)
            _5532 <= _1283;
        else
            _5532 <= _251;
    end
    assign _5703 = { _5532,
                     _5524,
                     _5516,
                     _5508 };
    assign _5701 = 32'b11111111111111111111111111111111;
    assign _5652 = 32'b11101101101110001000001100100000;
    assign _5650 = _5644[31:1];
    assign _5651 = { _1067,
                     _5650 };
    assign _5653 = _5651 ^ _5652;
    assign _5647 = _5644[31:1];
    assign _5648 = { _1067,
                     _5647 };
    assign _5640 = _5634[31:1];
    assign _5641 = { _1067,
                     _5640 };
    assign _5643 = _5641 ^ _5652;
    assign _5637 = _5634[31:1];
    assign _5638 = { _1067,
                     _5637 };
    assign _5630 = _5624[31:1];
    assign _5631 = { _1067,
                     _5630 };
    assign _5633 = _5631 ^ _5652;
    assign _5627 = _5624[31:1];
    assign _5628 = { _1067,
                     _5627 };
    assign _5620 = _5614[31:1];
    assign _5621 = { _1067,
                     _5620 };
    assign _5623 = _5621 ^ _5652;
    assign _5617 = _5614[31:1];
    assign _5618 = { _1067,
                     _5617 };
    assign _5610 = _5604[31:1];
    assign _5611 = { _1067,
                     _5610 };
    assign _5613 = _5611 ^ _5652;
    assign _5607 = _5604[31:1];
    assign _5608 = { _1067,
                     _5607 };
    assign _5600 = _5594[31:1];
    assign _5601 = { _1067,
                     _5600 };
    assign _5603 = _5601 ^ _5652;
    assign _5597 = _5594[31:1];
    assign _5598 = { _1067,
                     _5597 };
    assign _5590 = _5584[31:1];
    assign _5591 = { _1067,
                     _5590 };
    assign _5593 = _5591 ^ _5652;
    assign _5587 = _5584[31:1];
    assign _5588 = { _1067,
                     _5587 };
    assign _5580 = _5574[31:1];
    assign _5581 = { _1067,
                     _5580 };
    assign _5583 = _5581 ^ _5652;
    assign _5577 = _5574[31:1];
    assign _5578 = { _1067,
                     _5577 };
    assign _5571 = _253[127:120];
    assign _5570 = _253[119:112];
    assign _5569 = _253[111:104];
    assign _5568 = _253[103:96];
    assign _5567 = _253[95:88];
    assign _5566 = _253[87:80];
    assign _5565 = _253[79:72];
    assign _5564 = _253[71:64];
    assign _5563 = _253[63:56];
    assign _5562 = _253[55:48];
    assign _5561 = _253[47:40];
    assign _5560 = _253[39:32];
    assign _5559 = _253[31:24];
    assign _5558 = _253[23:16];
    assign _5557 = _253[15:8];
    assign _253 = ram_rec_rdata;
    assign _5556 = _253[7:0];
    assign _5553 = 13'b0000000000001;
    assign _5554 = f_sw_cnt - _5553;
    assign _5555 = _5554[3:0];
    always @* begin
        case (_5555)
        0:
            _5572 <= _5556;
        1:
            _5572 <= _5557;
        2:
            _5572 <= _5558;
        3:
            _5572 <= _5559;
        4:
            _5572 <= _5560;
        5:
            _5572 <= _5561;
        6:
            _5572 <= _5562;
        7:
            _5572 <= _5563;
        8:
            _5572 <= _5564;
        9:
            _5572 <= _5565;
        10:
            _5572 <= _5566;
        11:
            _5572 <= _5567;
        12:
            _5572 <= _5568;
        13:
            _5572 <= _5569;
        14:
            _5572 <= _5570;
        default:
            _5572 <= _5571;
        endcase
    end
    assign _5573 = { _2986,
                     _5572 };
    assign _5550 = f_sw_cnt == _1082;
    assign _5551 = ~ _5550;
    assign _5655 = _5551 ? _5654 : _5548;
    assign _5548 = _5543 ? _5701 : _5546;
    assign _5656 = f_sweeping ? _5655 : _5548;
    assign _254 = _5656;
    always @(posedge _277) begin
        if (_275)
            _5546 <= _5701;
        else
            _5546 <= _254;
    end
    assign _5574 = _5546 ^ _5573;
    assign _5575 = _5574[0:0];
    assign _5584 = _5575 ? _5583 : _5578;
    assign _5585 = _5584[0:0];
    assign _5594 = _5585 ? _5593 : _5588;
    assign _5595 = _5594[0:0];
    assign _5604 = _5595 ? _5603 : _5598;
    assign _5605 = _5604[0:0];
    assign _5614 = _5605 ? _5613 : _5608;
    assign _5615 = _5614[0:0];
    assign _5624 = _5615 ? _5623 : _5618;
    assign _5625 = _5624[0:0];
    assign _5634 = _5625 ? _5633 : _5628;
    assign _5635 = _5634[0:0];
    assign _5644 = _5635 ? _5643 : _5638;
    assign _5645 = _5644[0:0];
    assign _5654 = _5645 ? _5653 : _5648;
    assign _5702 = _5654 ^ _5701;
    assign f_sw_match = _5702 == _5703;
    assign _5705 = f_sw_last ? f_sw_match : _5700;
    assign _5707 = _5688 ? _1067 : _5705;
    assign _1358 = ~ f_sweeping;
    assign _1357 = _1356 & _1311;
    assign f_store_we = _1357 & _1358;
    assign _5696 = f_store_we | _5686;
    assign _5698 = _5696 ? _1067 : f_image_valid;
    assign _5700 = _5543 ? _1067 : _5698;
    assign _5689 = 13'b1000000000000;
    assign _5660 = f_sw_cnt + _5553;
    assign _5658 = _5543 ? _1082 : f_sw_cnt;
    assign _5661 = f_sweeping ? _5660 : _5658;
    assign _255 = _5661;
    always @(posedge _277) begin
        if (_275)
            f_sw_cnt <= _1082;
        else
            f_sw_cnt <= _255;
    end
    assign f_sw_last = f_sw_cnt == _5689;
    assign _5692 = f_sw_last ? _1067 : _5682;
    assign _5509 = _1331[3:0];
    assign _5511 = _5509 == _2995;
    assign _5664 = _5511 ? _2862 : _1067;
    assign _5518 = 4'b1001;
    assign _5517 = _1331[3:0];
    assign _5519 = _5517 == _5518;
    assign _5666 = _5519 ? _2862 : _5664;
    assign _5526 = 4'b1010;
    assign _5525 = _1331[3:0];
    assign _5527 = _5525 == _5526;
    assign _5668 = _5527 ? _2862 : _5666;
    assign _5534 = 4'b1011;
    assign _5533 = _1331[3:0];
    assign _5535 = _5533 == _5534;
    assign _5670 = _5535 ? _2862 : _5668;
    assign _2872 = _1331[4:4];
    assign _2869 = _1331[5:5];
    assign _2870 = ~ _2869;
    assign _2867 = _1245 == _1075;
    assign _2868 = _1244 & _2867;
    assign _2871 = _2868 & _2870;
    assign _2873 = _2871 & _2872;
    assign _5671 = _2873 ? _5670 : _1067;
    assign _256 = _5671;
    always @(posedge _277) begin
        if (_275)
            _5686 <= _1067;
        else
            _5686 <= _256;
    end
    assign _1368 = 4'b1111;
    assign _1367 = _1331[3:0];
    assign _1369 = _1367 == _1368;
    assign _5674 = _1369 ? _2862 : _1067;
    assign _1346 = _1245 == _2206;
    assign _1347 = _1244 & _1346;
    assign _5675 = _1347 ? _5674 : _1067;
    assign _257 = _5675;
    always @(posedge _277) begin
        if (_275)
            _1356 <= _1067;
        else
            _1356 <= _257;
    end
    assign _5683 = _1383 | _1356;
    assign _5687 = _5683 | _5686;
    assign _5688 = f_sweeping & _5687;
    assign _5694 = _5688 ? _1067 : _5692;
    assign _5542 = ~ f_sweeping;
    assign _5678 = _1261[4:4];
    assign _5677 = _2802 == _2885;
    assign _5679 = _5677 ? _5678 : _1067;
    assign _5680 = _2800 ? _5679 : _1067;
    assign _258 = _5680;
    always @(posedge _277) begin
        if (_275)
            _5540 <= _1067;
        else
            _5540 <= _258;
    end
    assign _5541 = _5540 & _1311;
    assign _5543 = _5541 & _5542;
    assign _5682 = _5543 ? _2862 : f_sweeping;
    assign _5695 = f_sweeping ? _5694 : _5682;
    assign _259 = _5695;
    always @(posedge _277) begin
        if (_275)
            f_sweeping <= _1067;
        else
            f_sweeping <= _259;
    end
    assign _5708 = f_sweeping ? _5707 : _5700;
    assign _260 = _5708;
    always @(posedge _277) begin
        if (_275)
            f_image_valid <= _1067;
        else
            f_image_valid <= _260;
    end
    assign _5711 = _1261[0:0];
    assign _2802 = _1331[3:0];
    assign _5710 = _2802 == _2885;
    assign _5712 = _5710 ? _5711 : _1067;
    assign _2798 = _1331[4:4];
    assign _2799 = ~ _2798;
    assign _2795 = _1331[5:5];
    assign _2796 = ~ _2795;
    assign _2793 = _1245 == _1075;
    assign _1243 = ~ _1242;
    assign _1238 = _1232 & _1237;
    assign _1244 = _1238 & _1243;
    assign _2794 = _1244 & _2793;
    assign _2797 = _2794 & _2796;
    assign _2800 = _2797 & _2799;
    assign _5713 = _2800 ? _5712 : _1067;
    assign _261 = _5713;
    always @(posedge _277) begin
        if (_275)
            _1383 <= _1067;
        else
            _1383 <= _261;
    end
    assign _1387 = _1383 & f_image_valid;
    assign _5740 = _1387 ? _1274 : _5738;
    assign _262 = _5740;
    always @(posedge _277) begin
        if (_275)
            _284 <= _1395;
        else
            _284 <= _262;
    end
    assign _1311 = _284 == _1395;
    assign _1593 = ~ _1311;
    assign _263 = _1593;
    assign _5804 = { _263,
                     _101,
                     _99,
                     _91,
                     _5802,
                     _5803,
                     _88,
                     _87 };
    assign _5801 = _1331[3:0];
    always @* begin
        case (_5801)
        0:
            _5822 <= _5804;
        1:
            _5822 <= _5806;
        2:
            _5822 <= _5808;
        3:
            _5822 <= _5810;
        4:
            _5822 <= _1461;
        5:
            _5822 <= _606;
        6:
            _5822 <= _5811;
        7:
            _5822 <= _5813;
        8:
            _5822 <= _5814;
        9:
            _5822 <= _5815;
        10:
            _5822 <= _5816;
        11:
            _5822 <= _5817;
        12:
            _5822 <= _5818;
        13:
            _5822 <= _5819;
        14:
            _5822 <= _1283;
        default:
            _5822 <= _1283;
        endcase
    end
    assign _5800 = _1331[4:4];
    assign _5839 = _5800 ? _5838 : _5822;
    assign _5759 = _1331[15:3];
    assign _5761 = { _5759,
                     _1075 };
    assign _5758 = _1331 + _5474;
    assign _5753 = _1331[2:0];
    assign _5755 = _5753 == _2230;
    assign _5752 = _1245 == _2218;
    assign _5756 = _5752 & _5755;
    assign _5762 = _5756 ? _5761 : _5758;
    assign _5748 = _1331[15:8];
    assign _5749 = { _5748,
                     _1261 };
    assign _5745 = _1331[7:0];
    assign _5746 = { _1261,
                     _5745 };
    assign _5744 = _1235 == _1274;
    assign _5747 = _5744 ? _5746 : _1331;
    assign _5742 = _1235 == _1275;
    assign _5750 = _5742 ? _5749 : _5747;
    assign _5763 = _1237 ? _5762 : _5750;
    assign _5764 = _1232 ? _5763 : _1331;
    assign _264 = _5764;
    always @(posedge _277) begin
        if (_275)
            _1331 <= _1174;
        else
            _1331 <= _264;
    end
    assign _5799 = _1331[5:5];
    assign _5848 = _5799 ? _5847 : _5839;
    assign _1245 = _1241[2:0];
    always @* begin
        case (_1245)
        0:
            _5871 <= _5848;
        1:
            _5871 <= _1283;
        2:
            _5871 <= _5855;
        3:
            _5871 <= _5865;
        4:
            _5871 <= _1283;
        5:
            _5871 <= _5868;
        6:
            _5871 <= _1283;
        default:
            _5871 <= _1283;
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
    assign _5765 = _1261[6:0];
    assign _5766 = _1226 ? _5765 : _1254;
    assign _267 = _5766;
    always @(posedge _277) begin
        if (_275)
            _1254 <= _1270;
        else
            _1254 <= _267;
    end
    assign _1261 = { _1254,
                     _1260 };
    assign _5772 = _1235 == _1395;
    assign _5773 = _5772 ? _1261 : _1241;
    assign _5774 = _1232 ? _5773 : _1241;
    assign _5776 = _5770 ? _1283 : _5774;
    assign _268 = _5776;
    always @(posedge _277) begin
        if (_275)
            _1241 <= _1283;
        else
            _1241 <= _268;
    end
    assign _1242 = _1241[7:7];
    assign _5781 = _1235 + _1274;
    assign _5778 = _1235 == _1333;
    assign _5779 = ~ _5778;
    assign _5782 = _5779 ? _5781 : _1235;
    assign _1231 = _1229 == _2242;
    assign _1232 = _1226 & _1231;
    assign _5783 = _1232 ? _5782 : _1235;
    assign _5785 = _5770 ? _1395 : _5783;
    assign _269 = _5785;
    always @(posedge _277) begin
        if (_275)
            _1235 <= _1395;
        else
            _1235 <= _269;
    end
    assign _1237 = _1235 == _1333;
    assign _5797 = _1237 & _1242;
    assign _5872 = _5797 ? _5871 : _1283;
    assign _5794 = _5793[6:0];
    assign _5796 = { _5794,
                     _1067 };
    assign _5787 = _1229 + _2206;
    assign _1225 = ~ _1224;
    assign _1221 = _1214 & _1220;
    assign _1226 = _1221 & _1225;
    assign _5788 = _1226 ? _5787 : _1229;
    assign _5790 = _5770 ? _1075 : _5788;
    assign _270 = _5790;
    always @(posedge _277) begin
        if (_275)
            _1229 <= _1075;
        else
            _1229 <= _270;
    end
    assign _2989 = _1229 == _1075;
    assign _5873 = _2989 ? _5872 : _5796;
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
    assign _2982 = ~ _1220;
    assign _2983 = _1214 & _2982;
    assign _2984 = _2983 & _1224;
    assign _5874 = _2984 ? _5873 : _5793;
    assign _5769 = ~ _1213;
    always @(posedge _277) begin
        if (_275)
            _5768 <= vdd;
        else
            _5768 <= _1213;
    end
    assign _5770 = _5768 & _5769;
    assign _5878 = _5770 ? _5877 : _5874;
    assign _273 = _5878;
    always @(posedge _277) begin
        if (_275)
            _5793 <= _1283;
        else
            _5793 <= _273;
    end
    assign _5879 = _5793[7:7];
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
    assign _5880 = _1214 & _5879;
    assign miso = _5880;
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
