# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="JPL NAIF SPICE SMAP launch/early-mission kernels (2015)"
HOMEPAGE="https://naif.jpl.nasa.gov/naif/data.html"
SRC_URI="
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/spk/smap_nen_v01.bsp
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/spk/smap_nen_v02.bsp
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/spk/smap_nen_v03.bsp
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00000.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00012.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00013.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00014.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00015.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00016.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00017.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00018.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00019.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00020.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00021.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00022.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00023.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00024.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00025.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00026.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00027.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00028.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00029.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00030.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00031.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00032.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00033.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00034.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00035.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00036.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00037.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00038.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00039.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00040.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00041.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00042.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00043.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00044.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00046.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00047.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00048.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00049.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00050.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00051.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00052.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00053.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00054.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00055.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00056.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00057.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00058.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00059.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00060.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00061.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00062.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00063.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00064.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00065.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00066.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00067.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00068.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00069.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00070.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00071.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00072.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00073.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00074.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00075.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00076.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00077.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00078.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00079.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00080.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00081.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00082.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00083.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00084.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00085.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00086.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00087.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00088.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00089.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00090.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00091.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00092.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00093.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00094.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00095.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00096.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00097.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00098.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00099.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00100.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00101.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00102.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00103.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00104.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00105.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00106.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00107.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00108.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00109.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00110.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00111.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00112.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00113.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00114.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00115.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00116.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00117.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00118.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00119.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00120.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00121.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00122.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00123.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00124.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00125.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00126.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00127.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00128.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00131.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00132.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00133.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00134.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00135.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00136.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00137.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00138.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00139.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00140.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00141.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00142.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00143.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00144.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00145.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00146.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00147.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00148.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00149.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00150.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00151.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00152.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00153.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00154.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00155.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00156.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00157.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00158.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00159.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00160.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00161.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00162.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00163.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00164.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00165.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00166.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00167.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00168.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00169.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00170.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00171.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00172.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00173.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00174.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00175.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00176.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00177.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00178.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00179.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00180.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00181.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00182.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00183.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00184.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00185.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00186.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00187.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00188.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00189.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00190.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00191.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00192.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00193.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00194.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00195.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00196.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00197.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00198.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00199.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00200.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00201.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00202.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00203.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00204.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00205.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00206.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00207.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00208.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00209.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00210.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00211.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00212.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00213.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00214.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00215.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00216.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00217.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00218.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00219.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00220.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00221.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00222.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00223.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00224.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00225.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00226.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00227.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00228.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00229.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00230.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00231.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00232.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00233.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00234.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00235.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00236.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00237.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00238.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00239.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00240.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00241.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00242.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00243.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00244.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00245.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00246.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00247.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00248.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00249.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00250.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00251.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00252.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00253.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00254.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00255.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/smap_cl_v00256.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/sclk/zzarchive/SMAP_205_SCLKSCET.00000.tsc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/fk/smap_nen_v01.tf
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/fk/smap_nen_v02.tf
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/fk/smap_nen_v03.tf
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/fk/smap_pf_v08.tf
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/fk/smap_pf_v09.tf
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/fk/smap_pf_v12.tf
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/fk/smap_pf_v13.tf
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/fk/smap_pf_v14.tf
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/ck/smap_at_0510071139_2001222039_v07.bc
	https://naif.jpl.nasa.gov/pub/naif/SMAP/kernels/ck/smap_at_1908070017_1908080143_v04.bc
"

S="${WORKDIR}"

LICENSE="public-domain"
SLOT="0"
KEYWORDS="~amd64"
RESTRICT="mirror"

RDEPEND="sci-astronomy/spice-kernels sci-astronomy/spice-kernels-common"

src_unpack() {
	:;
}

src_install() {
	insinto /usr/share/spice/kernels
	doins \
		"${DISTDIR}"/smap_nen_v01.bsp \
		"${DISTDIR}"/smap_nen_v02.bsp \
		"${DISTDIR}"/smap_nen_v03.bsp \
		"${DISTDIR}"/smap_cl_v00000.tsc \
		"${DISTDIR}"/smap_cl_v00012.tsc \
		"${DISTDIR}"/smap_cl_v00013.tsc \
		"${DISTDIR}"/smap_cl_v00014.tsc \
		"${DISTDIR}"/smap_cl_v00015.tsc \
		"${DISTDIR}"/smap_cl_v00016.tsc \
		"${DISTDIR}"/smap_cl_v00017.tsc \
		"${DISTDIR}"/smap_cl_v00018.tsc \
		"${DISTDIR}"/smap_cl_v00019.tsc \
		"${DISTDIR}"/smap_cl_v00020.tsc \
		"${DISTDIR}"/smap_cl_v00021.tsc \
		"${DISTDIR}"/smap_cl_v00022.tsc \
		"${DISTDIR}"/smap_cl_v00023.tsc \
		"${DISTDIR}"/smap_cl_v00024.tsc \
		"${DISTDIR}"/smap_cl_v00025.tsc \
		"${DISTDIR}"/smap_cl_v00026.tsc \
		"${DISTDIR}"/smap_cl_v00027.tsc \
		"${DISTDIR}"/smap_cl_v00028.tsc \
		"${DISTDIR}"/smap_cl_v00029.tsc \
		"${DISTDIR}"/smap_cl_v00030.tsc \
		"${DISTDIR}"/smap_cl_v00031.tsc \
		"${DISTDIR}"/smap_cl_v00032.tsc \
		"${DISTDIR}"/smap_cl_v00033.tsc \
		"${DISTDIR}"/smap_cl_v00034.tsc \
		"${DISTDIR}"/smap_cl_v00035.tsc \
		"${DISTDIR}"/smap_cl_v00036.tsc \
		"${DISTDIR}"/smap_cl_v00037.tsc \
		"${DISTDIR}"/smap_cl_v00038.tsc \
		"${DISTDIR}"/smap_cl_v00039.tsc \
		"${DISTDIR}"/smap_cl_v00040.tsc \
		"${DISTDIR}"/smap_cl_v00041.tsc \
		"${DISTDIR}"/smap_cl_v00042.tsc \
		"${DISTDIR}"/smap_cl_v00043.tsc \
		"${DISTDIR}"/smap_cl_v00044.tsc \
		"${DISTDIR}"/smap_cl_v00046.tsc \
		"${DISTDIR}"/smap_cl_v00047.tsc \
		"${DISTDIR}"/smap_cl_v00048.tsc \
		"${DISTDIR}"/smap_cl_v00049.tsc \
		"${DISTDIR}"/smap_cl_v00050.tsc \
		"${DISTDIR}"/smap_cl_v00051.tsc \
		"${DISTDIR}"/smap_cl_v00052.tsc \
		"${DISTDIR}"/smap_cl_v00053.tsc \
		"${DISTDIR}"/smap_cl_v00054.tsc \
		"${DISTDIR}"/smap_cl_v00055.tsc \
		"${DISTDIR}"/smap_cl_v00056.tsc \
		"${DISTDIR}"/smap_cl_v00057.tsc \
		"${DISTDIR}"/smap_cl_v00058.tsc \
		"${DISTDIR}"/smap_cl_v00059.tsc \
		"${DISTDIR}"/smap_cl_v00060.tsc \
		"${DISTDIR}"/smap_cl_v00061.tsc \
		"${DISTDIR}"/smap_cl_v00062.tsc \
		"${DISTDIR}"/smap_cl_v00063.tsc \
		"${DISTDIR}"/smap_cl_v00064.tsc \
		"${DISTDIR}"/smap_cl_v00065.tsc \
		"${DISTDIR}"/smap_cl_v00066.tsc \
		"${DISTDIR}"/smap_cl_v00067.tsc \
		"${DISTDIR}"/smap_cl_v00068.tsc \
		"${DISTDIR}"/smap_cl_v00069.tsc \
		"${DISTDIR}"/smap_cl_v00070.tsc \
		"${DISTDIR}"/smap_cl_v00071.tsc \
		"${DISTDIR}"/smap_cl_v00072.tsc \
		"${DISTDIR}"/smap_cl_v00073.tsc \
		"${DISTDIR}"/smap_cl_v00074.tsc \
		"${DISTDIR}"/smap_cl_v00075.tsc \
		"${DISTDIR}"/smap_cl_v00076.tsc \
		"${DISTDIR}"/smap_cl_v00077.tsc \
		"${DISTDIR}"/smap_cl_v00078.tsc \
		"${DISTDIR}"/smap_cl_v00079.tsc \
		"${DISTDIR}"/smap_cl_v00080.tsc \
		"${DISTDIR}"/smap_cl_v00081.tsc \
		"${DISTDIR}"/smap_cl_v00082.tsc \
		"${DISTDIR}"/smap_cl_v00083.tsc \
		"${DISTDIR}"/smap_cl_v00084.tsc \
		"${DISTDIR}"/smap_cl_v00085.tsc \
		"${DISTDIR}"/smap_cl_v00086.tsc \
		"${DISTDIR}"/smap_cl_v00087.tsc \
		"${DISTDIR}"/smap_cl_v00088.tsc \
		"${DISTDIR}"/smap_cl_v00089.tsc \
		"${DISTDIR}"/smap_cl_v00090.tsc \
		"${DISTDIR}"/smap_cl_v00091.tsc \
		"${DISTDIR}"/smap_cl_v00092.tsc \
		"${DISTDIR}"/smap_cl_v00093.tsc \
		"${DISTDIR}"/smap_cl_v00094.tsc \
		"${DISTDIR}"/smap_cl_v00095.tsc \
		"${DISTDIR}"/smap_cl_v00096.tsc \
		"${DISTDIR}"/smap_cl_v00097.tsc \
		"${DISTDIR}"/smap_cl_v00098.tsc \
		"${DISTDIR}"/smap_cl_v00099.tsc \
		"${DISTDIR}"/smap_cl_v00100.tsc \
		"${DISTDIR}"/smap_cl_v00101.tsc \
		"${DISTDIR}"/smap_cl_v00102.tsc \
		"${DISTDIR}"/smap_cl_v00103.tsc \
		"${DISTDIR}"/smap_cl_v00104.tsc \
		"${DISTDIR}"/smap_cl_v00105.tsc \
		"${DISTDIR}"/smap_cl_v00106.tsc \
		"${DISTDIR}"/smap_cl_v00107.tsc \
		"${DISTDIR}"/smap_cl_v00108.tsc \
		"${DISTDIR}"/smap_cl_v00109.tsc \
		"${DISTDIR}"/smap_cl_v00110.tsc \
		"${DISTDIR}"/smap_cl_v00111.tsc \
		"${DISTDIR}"/smap_cl_v00112.tsc \
		"${DISTDIR}"/smap_cl_v00113.tsc \
		"${DISTDIR}"/smap_cl_v00114.tsc \
		"${DISTDIR}"/smap_cl_v00115.tsc \
		"${DISTDIR}"/smap_cl_v00116.tsc \
		"${DISTDIR}"/smap_cl_v00117.tsc \
		"${DISTDIR}"/smap_cl_v00118.tsc \
		"${DISTDIR}"/smap_cl_v00119.tsc \
		"${DISTDIR}"/smap_cl_v00120.tsc \
		"${DISTDIR}"/smap_cl_v00121.tsc \
		"${DISTDIR}"/smap_cl_v00122.tsc \
		"${DISTDIR}"/smap_cl_v00123.tsc \
		"${DISTDIR}"/smap_cl_v00124.tsc \
		"${DISTDIR}"/smap_cl_v00125.tsc \
		"${DISTDIR}"/smap_cl_v00126.tsc \
		"${DISTDIR}"/smap_cl_v00127.tsc \
		"${DISTDIR}"/smap_cl_v00128.tsc \
		"${DISTDIR}"/smap_cl_v00131.tsc \
		"${DISTDIR}"/smap_cl_v00132.tsc \
		"${DISTDIR}"/smap_cl_v00133.tsc \
		"${DISTDIR}"/smap_cl_v00134.tsc \
		"${DISTDIR}"/smap_cl_v00135.tsc \
		"${DISTDIR}"/smap_cl_v00136.tsc \
		"${DISTDIR}"/smap_cl_v00137.tsc \
		"${DISTDIR}"/smap_cl_v00138.tsc \
		"${DISTDIR}"/smap_cl_v00139.tsc \
		"${DISTDIR}"/smap_cl_v00140.tsc \
		"${DISTDIR}"/smap_cl_v00141.tsc \
		"${DISTDIR}"/smap_cl_v00142.tsc \
		"${DISTDIR}"/smap_cl_v00143.tsc \
		"${DISTDIR}"/smap_cl_v00144.tsc \
		"${DISTDIR}"/smap_cl_v00145.tsc \
		"${DISTDIR}"/smap_cl_v00146.tsc \
		"${DISTDIR}"/smap_cl_v00147.tsc \
		"${DISTDIR}"/smap_cl_v00148.tsc \
		"${DISTDIR}"/smap_cl_v00149.tsc \
		"${DISTDIR}"/smap_cl_v00150.tsc \
		"${DISTDIR}"/smap_cl_v00151.tsc \
		"${DISTDIR}"/smap_cl_v00152.tsc \
		"${DISTDIR}"/smap_cl_v00153.tsc \
		"${DISTDIR}"/smap_cl_v00154.tsc \
		"${DISTDIR}"/smap_cl_v00155.tsc \
		"${DISTDIR}"/smap_cl_v00156.tsc \
		"${DISTDIR}"/smap_cl_v00157.tsc \
		"${DISTDIR}"/smap_cl_v00158.tsc \
		"${DISTDIR}"/smap_cl_v00159.tsc \
		"${DISTDIR}"/smap_cl_v00160.tsc \
		"${DISTDIR}"/smap_cl_v00161.tsc \
		"${DISTDIR}"/smap_cl_v00162.tsc \
		"${DISTDIR}"/smap_cl_v00163.tsc \
		"${DISTDIR}"/smap_cl_v00164.tsc \
		"${DISTDIR}"/smap_cl_v00165.tsc \
		"${DISTDIR}"/smap_cl_v00166.tsc \
		"${DISTDIR}"/smap_cl_v00167.tsc \
		"${DISTDIR}"/smap_cl_v00168.tsc \
		"${DISTDIR}"/smap_cl_v00169.tsc \
		"${DISTDIR}"/smap_cl_v00170.tsc \
		"${DISTDIR}"/smap_cl_v00171.tsc \
		"${DISTDIR}"/smap_cl_v00172.tsc \
		"${DISTDIR}"/smap_cl_v00173.tsc \
		"${DISTDIR}"/smap_cl_v00174.tsc \
		"${DISTDIR}"/smap_cl_v00175.tsc \
		"${DISTDIR}"/smap_cl_v00176.tsc \
		"${DISTDIR}"/smap_cl_v00177.tsc \
		"${DISTDIR}"/smap_cl_v00178.tsc \
		"${DISTDIR}"/smap_cl_v00179.tsc \
		"${DISTDIR}"/smap_cl_v00180.tsc \
		"${DISTDIR}"/smap_cl_v00181.tsc \
		"${DISTDIR}"/smap_cl_v00182.tsc \
		"${DISTDIR}"/smap_cl_v00183.tsc \
		"${DISTDIR}"/smap_cl_v00184.tsc \
		"${DISTDIR}"/smap_cl_v00185.tsc \
		"${DISTDIR}"/smap_cl_v00186.tsc \
		"${DISTDIR}"/smap_cl_v00187.tsc \
		"${DISTDIR}"/smap_cl_v00188.tsc \
		"${DISTDIR}"/smap_cl_v00189.tsc \
		"${DISTDIR}"/smap_cl_v00190.tsc \
		"${DISTDIR}"/smap_cl_v00191.tsc \
		"${DISTDIR}"/smap_cl_v00192.tsc \
		"${DISTDIR}"/smap_cl_v00193.tsc \
		"${DISTDIR}"/smap_cl_v00194.tsc \
		"${DISTDIR}"/smap_cl_v00195.tsc \
		"${DISTDIR}"/smap_cl_v00196.tsc \
		"${DISTDIR}"/smap_cl_v00197.tsc \
		"${DISTDIR}"/smap_cl_v00198.tsc \
		"${DISTDIR}"/smap_cl_v00199.tsc \
		"${DISTDIR}"/smap_cl_v00200.tsc \
		"${DISTDIR}"/smap_cl_v00201.tsc \
		"${DISTDIR}"/smap_cl_v00202.tsc \
		"${DISTDIR}"/smap_cl_v00203.tsc \
		"${DISTDIR}"/smap_cl_v00204.tsc \
		"${DISTDIR}"/smap_cl_v00205.tsc \
		"${DISTDIR}"/smap_cl_v00206.tsc \
		"${DISTDIR}"/smap_cl_v00207.tsc \
		"${DISTDIR}"/smap_cl_v00208.tsc \
		"${DISTDIR}"/smap_cl_v00209.tsc \
		"${DISTDIR}"/smap_cl_v00210.tsc \
		"${DISTDIR}"/smap_cl_v00211.tsc \
		"${DISTDIR}"/smap_cl_v00212.tsc \
		"${DISTDIR}"/smap_cl_v00213.tsc \
		"${DISTDIR}"/smap_cl_v00214.tsc \
		"${DISTDIR}"/smap_cl_v00215.tsc \
		"${DISTDIR}"/smap_cl_v00216.tsc \
		"${DISTDIR}"/smap_cl_v00217.tsc \
		"${DISTDIR}"/smap_cl_v00218.tsc \
		"${DISTDIR}"/smap_cl_v00219.tsc \
		"${DISTDIR}"/smap_cl_v00220.tsc \
		"${DISTDIR}"/smap_cl_v00221.tsc \
		"${DISTDIR}"/smap_cl_v00222.tsc \
		"${DISTDIR}"/smap_cl_v00223.tsc \
		"${DISTDIR}"/smap_cl_v00224.tsc \
		"${DISTDIR}"/smap_cl_v00225.tsc \
		"${DISTDIR}"/smap_cl_v00226.tsc \
		"${DISTDIR}"/smap_cl_v00227.tsc \
		"${DISTDIR}"/smap_cl_v00228.tsc \
		"${DISTDIR}"/smap_cl_v00229.tsc \
		"${DISTDIR}"/smap_cl_v00230.tsc \
		"${DISTDIR}"/smap_cl_v00231.tsc \
		"${DISTDIR}"/smap_cl_v00232.tsc \
		"${DISTDIR}"/smap_cl_v00233.tsc \
		"${DISTDIR}"/smap_cl_v00234.tsc \
		"${DISTDIR}"/smap_cl_v00235.tsc \
		"${DISTDIR}"/smap_cl_v00236.tsc \
		"${DISTDIR}"/smap_cl_v00237.tsc \
		"${DISTDIR}"/smap_cl_v00238.tsc \
		"${DISTDIR}"/smap_cl_v00239.tsc \
		"${DISTDIR}"/smap_cl_v00240.tsc \
		"${DISTDIR}"/smap_cl_v00241.tsc \
		"${DISTDIR}"/smap_cl_v00242.tsc \
		"${DISTDIR}"/smap_cl_v00243.tsc \
		"${DISTDIR}"/smap_cl_v00244.tsc \
		"${DISTDIR}"/smap_cl_v00245.tsc \
		"${DISTDIR}"/smap_cl_v00246.tsc \
		"${DISTDIR}"/smap_cl_v00247.tsc \
		"${DISTDIR}"/smap_cl_v00248.tsc \
		"${DISTDIR}"/smap_cl_v00249.tsc \
		"${DISTDIR}"/smap_cl_v00250.tsc \
		"${DISTDIR}"/smap_cl_v00251.tsc \
		"${DISTDIR}"/smap_cl_v00252.tsc \
		"${DISTDIR}"/smap_cl_v00253.tsc \
		"${DISTDIR}"/smap_cl_v00254.tsc \
		"${DISTDIR}"/smap_cl_v00255.tsc \
		"${DISTDIR}"/smap_cl_v00256.tsc \
		"${DISTDIR}"/SMAP_205_SCLKSCET.00000.tsc \
		"${DISTDIR}"/smap_nen_v01.tf \
		"${DISTDIR}"/smap_nen_v02.tf \
		"${DISTDIR}"/smap_nen_v03.tf \
		"${DISTDIR}"/smap_pf_v08.tf \
		"${DISTDIR}"/smap_pf_v09.tf \
		"${DISTDIR}"/smap_pf_v12.tf \
		"${DISTDIR}"/smap_pf_v13.tf \
		"${DISTDIR}"/smap_pf_v14.tf \
		"${DISTDIR}"/smap_at_0510071139_2001222039_v07.bc \
		"${DISTDIR}"/smap_at_1908070017_1908080143_v04.bc
}
