# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="JPL NAIF SPICE Mars Reconnaissance Orbiter launch/arrival/aerobraking kernels"
HOMEPAGE="https://naif.jpl.nasa.gov/naif/data.html"
SRC_URI="
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00001.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00001.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00002.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00002.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00003.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00003.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00004.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00004.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00005.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00005.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00006.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00006.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00007.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00007.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00008.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00008.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00009.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00009.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00010.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00010.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00011.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00011.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00012.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00012.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00013.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00013.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00014.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00014.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00015.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00015.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00016.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00016.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00017.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00017.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00018.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00018.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00019.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00019.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00020.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00020.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00021.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00021.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00022.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00022.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00024.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00024.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00025.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00025.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00026.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00026.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00027.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00027.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00028.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00028.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00029.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00029.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00030.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00030.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00031.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00031.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00032.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00032.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00033.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00033.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00034.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00034.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00035.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00035.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00036.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00036.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00037.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00037.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00038.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00038.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00039.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00039.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00040.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00040.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00041.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00041.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00042.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00042.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00043.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00043.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00044.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00044.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00045.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00045.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00046.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00046.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00047.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00047.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00048.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00048.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00049.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00049.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00050.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00050.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00051.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00051.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00052.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00052.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00053.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00053.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00054.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00054.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00055.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00055.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00056.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00056.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00057.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00057.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00058.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00058.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00059.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00059.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00060.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00060.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00061.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00061.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00062.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00062.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00063.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00063.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00064.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00064.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00065.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00065.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00066.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00066.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00067.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00067.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00068.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00068.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00069.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00069.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00070.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00070.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00071.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00071.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00072.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00072.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00073.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00073.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00074.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00074.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00075.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00075.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00076.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00076.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00077.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00077.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00078.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00078.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00079.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00079.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00080.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00080.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00081.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00081.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00082.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00082.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00083.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00083.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00084.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00084.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00085.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00085.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00086.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00086.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00087.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00087.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00088.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00088.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00089.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00089.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00090.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00090.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00091.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00091.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00092.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00092.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00093.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00093.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00094.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00094.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00095.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00095.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00096.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00096.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00097.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00097.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00098.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00098.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00099.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00099.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00100.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00100.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00101.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00101.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00102.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00102.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00103.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00103.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00104.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00104.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00105.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00105.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00106.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00106.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00107.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00107.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00108.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00108.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00109.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00109.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00110.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00110.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00111.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00111.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00112.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00112.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00113.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00113.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00114.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00114.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00115.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00115.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00116.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00116.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00117.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00117.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00118.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00118.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00119.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00119.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00120.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00120.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00121.65536.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/sclk/MRO_SCLKSCET.00121.tsc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/ik/mro_crism_v10.ti
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/ik/mro_ctx_v10.ti
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/ik/mro_ctx_v11.ti
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/ik/mro_hirise_v10.ti
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/ik/mro_hirise_v11.ti
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/ik/mro_hirise_v12.ti
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/ik/mro_marci_v10.ti
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/ik/mro_mcs_v10.ti
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/ik/mro_onc_v10.ti
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/fk/mro_v01.tf
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/fk/mro_v02.tf
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/fk/mro_v03.tf
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/fk/mro_v06.tf
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/fk/mro_v07.tf
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/fk/mro_v08.tf
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/fk/mro_v10.tf
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/fk/mro_v11.tf
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/fk/mro_v13.tf
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/fk/mro_v14.tf
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/fk/mro_v15.tf
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/fk/mro_v16.tf
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/fk/mro_v17.tf
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/spk/spk_de410_050810_170101_p-v2.bsp
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/spk/spk_de410_050810_170101_p-v2.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/spk/spk_de421_050810_531009_p_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/spk/spk_de421_050810_531009_p_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/spk/spk_de440_050810_531009_p_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/spk/spk_de440_050810_531009_p_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/spk/spk_mar097_050810_531009_p_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/spk/spk_mar097_050810_531009_p_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/ck/mro_crm_cru_060119_060119.bc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/ck/mro_hga_ab_060311_060331.bc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/ck/mro_hga_ab_060401_060430.bc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/ck/mro_hga_cru_050812_050831.bc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/ck/mro_hga_cru_050901_050930.bc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/ck/mro_hga_cru_051001_051031.bc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/ck/mro_hga_cru_051101_051130.bc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/ck/mro_hga_cru_051201_051231.bc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/ck/mro_hga_cru_060101_060131.bc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/ck/mro_hga_cru_060201_060228.bc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/ck/mro_hga_cru_060301_060310.bc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/ck/mro_sa_ab_060311_060331.bc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/ck/mro_sa_ab_060401_060430.bc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/ck/mro_sa_cru_050812_050831.bc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/ck/mro_sa_cru_050901_050930.bc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/ck/mro_sa_cru_051001_051031.bc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/ck/mro_sa_cru_051101_051130.bc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/ck/mro_sa_cru_051201_051231.bc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/ck/mro_sa_cru_060101_060131.bc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/ck/mro_sa_cru_060201_060228.bc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/ck/mro_sa_cru_060301_060310.bc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/ck/mro_sc_ab_060311_060331.bc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/ck/mro_sc_ab_060401_060430.bc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/ck/mro_sc_cru_050812_050817.bc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/ck/mro_sc_cru_050818_050824.bc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/ck/mro_sc_cru_050825_050831.bc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/ck/mro_sc_cru_050901_050930.bc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/ck/mro_sc_cru_051001_051031.bc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/ck/mro_sc_cru_051101_051130.bc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/ck/mro_sc_cru_051201_051231.bc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/ck/mro_sc_cru_060101_060131.bc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/ck/mro_sc_cru_060201_060228.bc
	https://naif.jpl.nasa.gov/pub/naif/MRO/kernels/ck/mro_sc_cru_060301_060310.bc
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
		"${DISTDIR}"/MRO_SCLKSCET.00001.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00001.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00002.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00002.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00003.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00003.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00004.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00004.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00005.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00005.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00006.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00006.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00007.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00007.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00008.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00008.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00009.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00009.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00010.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00010.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00011.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00011.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00012.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00012.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00013.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00013.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00014.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00014.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00015.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00015.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00016.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00016.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00017.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00017.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00018.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00018.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00019.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00019.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00020.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00020.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00021.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00021.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00022.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00022.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00024.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00024.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00025.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00025.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00026.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00026.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00027.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00027.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00028.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00028.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00029.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00029.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00030.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00030.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00031.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00031.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00032.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00032.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00033.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00033.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00034.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00034.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00035.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00035.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00036.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00036.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00037.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00037.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00038.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00038.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00039.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00039.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00040.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00040.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00041.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00041.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00042.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00042.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00043.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00043.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00044.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00044.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00045.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00045.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00046.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00046.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00047.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00047.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00048.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00048.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00049.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00049.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00050.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00050.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00051.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00051.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00052.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00052.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00053.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00053.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00054.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00054.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00055.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00055.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00056.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00056.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00057.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00057.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00058.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00058.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00059.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00059.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00060.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00060.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00061.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00061.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00062.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00062.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00063.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00063.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00064.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00064.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00065.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00065.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00066.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00066.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00067.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00067.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00068.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00068.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00069.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00069.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00070.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00070.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00071.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00071.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00072.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00072.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00073.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00073.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00074.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00074.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00075.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00075.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00076.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00076.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00077.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00077.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00078.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00078.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00079.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00079.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00080.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00080.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00081.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00081.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00082.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00082.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00083.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00083.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00084.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00084.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00085.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00085.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00086.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00086.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00087.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00087.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00088.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00088.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00089.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00089.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00090.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00090.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00091.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00091.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00092.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00092.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00093.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00093.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00094.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00094.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00095.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00095.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00096.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00096.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00097.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00097.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00098.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00098.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00099.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00099.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00100.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00100.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00101.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00101.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00102.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00102.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00103.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00103.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00104.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00104.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00105.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00105.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00106.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00106.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00107.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00107.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00108.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00108.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00109.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00109.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00110.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00110.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00111.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00111.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00112.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00112.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00113.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00113.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00114.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00114.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00115.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00115.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00116.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00116.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00117.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00117.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00118.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00118.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00119.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00119.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00120.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00120.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00121.65536.tsc \
		"${DISTDIR}"/MRO_SCLKSCET.00121.tsc \
		"${DISTDIR}"/mro_crism_v10.ti \
		"${DISTDIR}"/mro_ctx_v10.ti \
		"${DISTDIR}"/mro_ctx_v11.ti \
		"${DISTDIR}"/mro_hirise_v10.ti \
		"${DISTDIR}"/mro_hirise_v11.ti \
		"${DISTDIR}"/mro_hirise_v12.ti \
		"${DISTDIR}"/mro_marci_v10.ti \
		"${DISTDIR}"/mro_mcs_v10.ti \
		"${DISTDIR}"/mro_onc_v10.ti \
		"${DISTDIR}"/mro_v01.tf \
		"${DISTDIR}"/mro_v02.tf \
		"${DISTDIR}"/mro_v03.tf \
		"${DISTDIR}"/mro_v06.tf \
		"${DISTDIR}"/mro_v07.tf \
		"${DISTDIR}"/mro_v08.tf \
		"${DISTDIR}"/mro_v10.tf \
		"${DISTDIR}"/mro_v11.tf \
		"${DISTDIR}"/mro_v13.tf \
		"${DISTDIR}"/mro_v14.tf \
		"${DISTDIR}"/mro_v15.tf \
		"${DISTDIR}"/mro_v16.tf \
		"${DISTDIR}"/mro_v17.tf \
		"${DISTDIR}"/spk_de410_050810_170101_p-v2.bsp \
		"${DISTDIR}"/spk_de410_050810_170101_p-v2.bsp.lbl \
		"${DISTDIR}"/spk_de421_050810_531009_p_v1.bsp \
		"${DISTDIR}"/spk_de421_050810_531009_p_v1.bsp.lbl \
		"${DISTDIR}"/spk_de440_050810_531009_p_v1.bsp \
		"${DISTDIR}"/spk_de440_050810_531009_p_v1.bsp.lbl \
		"${DISTDIR}"/spk_mar097_050810_531009_p_v1.bsp \
		"${DISTDIR}"/spk_mar097_050810_531009_p_v1.bsp.lbl \
		"${DISTDIR}"/mro_crm_cru_060119_060119.bc \
		"${DISTDIR}"/mro_hga_ab_060311_060331.bc \
		"${DISTDIR}"/mro_hga_ab_060401_060430.bc \
		"${DISTDIR}"/mro_hga_cru_050812_050831.bc \
		"${DISTDIR}"/mro_hga_cru_050901_050930.bc \
		"${DISTDIR}"/mro_hga_cru_051001_051031.bc \
		"${DISTDIR}"/mro_hga_cru_051101_051130.bc \
		"${DISTDIR}"/mro_hga_cru_051201_051231.bc \
		"${DISTDIR}"/mro_hga_cru_060101_060131.bc \
		"${DISTDIR}"/mro_hga_cru_060201_060228.bc \
		"${DISTDIR}"/mro_hga_cru_060301_060310.bc \
		"${DISTDIR}"/mro_sa_ab_060311_060331.bc \
		"${DISTDIR}"/mro_sa_ab_060401_060430.bc \
		"${DISTDIR}"/mro_sa_cru_050812_050831.bc \
		"${DISTDIR}"/mro_sa_cru_050901_050930.bc \
		"${DISTDIR}"/mro_sa_cru_051001_051031.bc \
		"${DISTDIR}"/mro_sa_cru_051101_051130.bc \
		"${DISTDIR}"/mro_sa_cru_051201_051231.bc \
		"${DISTDIR}"/mro_sa_cru_060101_060131.bc \
		"${DISTDIR}"/mro_sa_cru_060201_060228.bc \
		"${DISTDIR}"/mro_sa_cru_060301_060310.bc \
		"${DISTDIR}"/mro_sc_ab_060311_060331.bc \
		"${DISTDIR}"/mro_sc_ab_060401_060430.bc \
		"${DISTDIR}"/mro_sc_cru_050812_050817.bc \
		"${DISTDIR}"/mro_sc_cru_050818_050824.bc \
		"${DISTDIR}"/mro_sc_cru_050825_050831.bc \
		"${DISTDIR}"/mro_sc_cru_050901_050930.bc \
		"${DISTDIR}"/mro_sc_cru_051001_051031.bc \
		"${DISTDIR}"/mro_sc_cru_051101_051130.bc \
		"${DISTDIR}"/mro_sc_cru_051201_051231.bc \
		"${DISTDIR}"/mro_sc_cru_060101_060131.bc \
		"${DISTDIR}"/mro_sc_cru_060201_060228.bc \
		"${DISTDIR}"/mro_sc_cru_060301_060310.bc
}
