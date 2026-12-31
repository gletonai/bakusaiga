# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="JPL NAIF SPICE Spitzer launch/early-mission kernel set"
HOMEPAGE="https://naif.jpl.nasa.gov/naif/data.html"
SRC_URI="
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/spk/SIRTF_bright_obj_1.bsp
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/spk/SIRTF_bright_obj_1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/spk/SIRTF_bright_obj_1.mrg
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/spk/encke97.bsp
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/spk/encke97.cmt
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/spk/spk_030825_200134_220101.bsp
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/spk/spk_030825_200134_220101.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/spk/spk_de405.bsp
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/spk/spk_de405.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/spk/zzarchive/old_versions/launch2eom.bsp
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/spk/zzarchive/old_versions/sirtf.bsp
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/spk/zzarchive/old_versions/sirtf_2s.bsp
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/spk/zzarchive/old_versions/sirtfvrs01.bsp
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/spk/zzarchive/old_versions/sirtfvrs01.cmt
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00001.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00002.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00003.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00004.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00005.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00006.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00007.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00008.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00009.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00010.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00011.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00012.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00013.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00014.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00015.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00016.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00017.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00018.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00019.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00020.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00021.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00022.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00023.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00024.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00025.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00026.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00027.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00028.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00029.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00030.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00031.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00032.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00033.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00034.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00035.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00036.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00037.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00038.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00039.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00040.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00041.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00042.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00043.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00044.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00045.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00046.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00049.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00050.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00051.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00052.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00053.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00054.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00055.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00056.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00057.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00058.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00059.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00060.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00061.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00063.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00064.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00065.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00066.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00067.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00068.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00069.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00070.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00071.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00072.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00073.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00074.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00075.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00076.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00077.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00078.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00079.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00080.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00081.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00082.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00083.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00084.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00085.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00086.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00087.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00088.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00089.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00090.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00091.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00092.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00093.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00094.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00095.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00096.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00097.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00098.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00099.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00100.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00101.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00102.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00103.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00104.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00105.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00106.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00107.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00108.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00109.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00110.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00111.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00112.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00113.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00114.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00115.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00116.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00117.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00118.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00119.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00120.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00121.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00122.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00123.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00124.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00125.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00126.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00127.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00128.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00129.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00130.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00131.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00132.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00133.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00134.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00135.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00136.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00137.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00138.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00139.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00140.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00141.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00142.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00143.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00144.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00145.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00146.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/sclk/STF_SCLKSCET.00147.tsc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/fk/sirtf_v03.tf
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts086a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts087a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts087b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts088c.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts089b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts090b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts091b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts092a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts093b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts094b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts095b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts096b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts097b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts098a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts099b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts100b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts101a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts102a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts103b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts105a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts106b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts107a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts108c.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts109a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts110a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts111a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts112b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts113c.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts114b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts115b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts116a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts117b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts118a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts119a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts120a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts121b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts122a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts123a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts124a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts125c.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts126a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts127a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts128b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts129d.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts129f.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts130b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts131b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts132c.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts133c.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts134b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts135b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts136a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts137b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts138a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts139a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts140a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts141a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts142b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts143a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts145c.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts146b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts147b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts148a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts149b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts150c.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts151b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts152a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts153a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts154b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts155a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts156a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts157a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts158a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts159a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts160a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts161b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts162b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts163a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts164b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts165a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts166a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts167a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts168b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts169c.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts169d.00.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts170a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts171b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts172a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts173a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts174b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts175b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts176b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts177b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts178b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts179a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts180a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts181b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts182a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts183a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts184d.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts185a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts186a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts187a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts188a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts189a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts190a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts191a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts192a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts193c.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts194a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts195a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts196a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts197a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts198a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts199a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts200b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts201a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts202a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts203b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts204a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts205a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts206a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts207b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts208c.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts209a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts210a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts211a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts212a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts213a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts214b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts215a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts216a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts217b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts218a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts219a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts220a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts221a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts222a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts223b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts224a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts225a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts225c.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts226c.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts227a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts228c.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts229a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts230a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts231a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts232a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts233a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts234b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts235a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts236a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts237b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts238a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts239a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts240a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts241a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts242b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts243a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts244a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts245a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts246a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts247b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts248a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts248b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts249a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts250a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts251b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts252a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts253a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts254a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts255b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts256a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts257b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts258a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts259a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts260a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts261a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts262a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts263a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts264a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts265a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts266a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts267a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts268a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts269a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts270a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts271a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts272a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts273a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts274a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts275a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts276b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts277b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts278a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts279a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts280a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts281b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts282a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts283a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts284a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts285a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts286a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts390b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts401a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts402a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts403a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts404b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts405a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts406b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts407a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts408b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts409a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts410a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts411b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts412a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts413b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts414b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts415b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts416a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts417a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts418a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts419a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts420a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts421a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts422a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts423a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts424b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts425a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts426a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts427a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts428a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts429a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts430a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts431a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts432a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts433a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts434a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts435a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts436a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts437a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts438b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts439a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts440a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts441b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts442a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts443b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts444a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts445a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts446a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts447a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts448a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts449a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts450a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts451a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts452b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts453a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts454b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts455a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts456b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts457a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts458a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts459a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts460a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts461b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts462a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts463a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts464b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts465a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts466a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts467a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts468a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts469a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts470a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts471a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts472a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts473a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts474a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts475b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts476a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts477a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts478a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts479a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts480a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts481a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts482b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts483b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts484a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts485a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts486a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts487a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts488a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts489a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts490a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts491a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts492a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts493a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts494a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts495b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts496a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts497a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts498b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts499c.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts500c.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts501c.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts502b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts503a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts504a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts505a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts506b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts507a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts508a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts509c.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts510a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts511a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts512a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts513c.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts514b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts515a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts516a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts517b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts518b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts519a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts520a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts521b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts522b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts523a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts524b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts525a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts526b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts527b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts528b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts529a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts530a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts531a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts532b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts533a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts534a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts535a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts536a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts537a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts538a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts539a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts540a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts541a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts542a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts543a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts544a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts545a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts546a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts547a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts548a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts549a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts550a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts551a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts552b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts553a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts554a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts555a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts556a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts557b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts558a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts559a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts560b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts561a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts562b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts563a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts564a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts565a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts566a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts567a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts568a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts569a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts570a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts571a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts572a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts573a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts574a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts575a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts576a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts577a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts578a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts579a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts580a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts581a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts582a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts583a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts584a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts585a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts586a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts587a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts588a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts589a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts590a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts591a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts592a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts593a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts594a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts595a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts596a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts597a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts598b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts599a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts600a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts601c.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts602a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts603a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts604a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts605a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts606a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts607a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts608a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts609a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts610a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts611a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts612a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts613a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts614a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts615a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts616a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts617a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts618a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts619a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts620a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts621a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts622a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts623a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts624a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts625a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts626a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts627a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts628a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts629a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts630a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts631a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts632a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts633a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts634a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts635a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts636a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts637c.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts638c.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts640d.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts641a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts642a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts643a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts644a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts645a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts646b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts647a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts648a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts649a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts650a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts651a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts652a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts653a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts654a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts655a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts656a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts657c.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts658a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts659a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts660a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts661a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts662a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts663a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts664a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts665a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts666a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts667a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts668a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts669a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts670a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts671a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts672a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts673a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts674a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts675a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts676a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts677a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts678a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts679a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts680a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts681a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts682a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts683a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts684a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts685a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts686a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts687a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts688a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts689a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts690a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts691a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts692a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts693a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts694a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts695a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts696a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts697a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts698a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts699a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts700a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts701a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts702a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts703b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts704a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts705b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts706a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts707a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts708a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts709a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts710a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts712c.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts713a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts714a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts715a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts716a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts717a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts718a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts719a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts720a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts721a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts722a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts723a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts724b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts725b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts726a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts727a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts728b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts729a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts730a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts731a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts732a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts733c.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts734b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts735b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts736a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts737a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts738a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts739a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts740a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts741a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts742a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts743a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts744a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts745b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts746b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts747a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts748a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts749a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts750a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts751a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts752a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts753a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts754a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts755a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts756a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts757a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts758a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts759a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts760c.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts761a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts762c.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts763b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts765c.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts766a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts767c.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts768a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts769a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts771a.01.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts772a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts773a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts774a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts775a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts776a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts777a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts778a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts779a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts780a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts781a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts782a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts783a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts784a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts785a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts786a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts787a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts789a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts790a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts791a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts792a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts793a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts794a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts796a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts797a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts798a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts799a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts800a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts801a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts802a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts803a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts804a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts805a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts806a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts807a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts808a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts809a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts810a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts811a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts812a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts813a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts815c.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts816a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts817c.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts818c.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts819a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts820a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts821c.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts822a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts823a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts824a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts825a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts826a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts827a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts828a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts829a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts830a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts831a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts832a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts833a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts834d.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts835a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts836a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts837a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts838a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts839a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts840a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts841a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts842a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts843a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts844b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts845a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts846a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts847a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts848a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts849a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts850a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts851a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts852a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts853a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts854a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts855a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts856a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts857a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts858a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts859a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts860a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts861a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts862a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts863a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts864a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts865a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts866c.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts867c.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts868c.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts869c.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts870c.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts871c.01.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts872a.01.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts873a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts874a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts875a.01.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts876a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts877a.01.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts878a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts879a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts880a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts881a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts882a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts883b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts884a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts885a.01.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts887a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts888a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts889a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts890a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts891a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts892a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts893a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts894a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts895a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts896a.01.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts897a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts898a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts899a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts900a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts901a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts902a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts903a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts904a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts905a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts906a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts907a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts908a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts909a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts910a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts911a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts912a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts913a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts914a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts915a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts916a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts917a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts918a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts919c.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts920b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts921c.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts922c.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts923a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts924c.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts925a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts926a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts927a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts928a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts929a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts930a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts931a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts932a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts933a.01.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts934a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts935a.01.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts936a.02.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts937a.01.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts938a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts939a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts940a.01.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts941a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts942a.01.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts942a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts943a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts944b.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts945a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts946a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts947a.bc
	https://naif.jpl.nasa.gov/pub/naif/SIRTF/kernels/ck/ts948a.bc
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
		"${DISTDIR}"/SIRTF_bright_obj_1.bsp \
		"${DISTDIR}"/SIRTF_bright_obj_1.bsp.lbl \
		"${DISTDIR}"/SIRTF_bright_obj_1.mrg \
		"${DISTDIR}"/encke97.bsp \
		"${DISTDIR}"/encke97.cmt \
		"${DISTDIR}"/spk_030825_200134_220101.bsp \
		"${DISTDIR}"/spk_030825_200134_220101.bsp.lbl \
		"${DISTDIR}"/spk_de405.bsp \
		"${DISTDIR}"/spk_de405.bsp.lbl \
		"${DISTDIR}"/launch2eom.bsp \
		"${DISTDIR}"/sirtf.bsp \
		"${DISTDIR}"/sirtf_2s.bsp \
		"${DISTDIR}"/sirtfvrs01.bsp \
		"${DISTDIR}"/sirtfvrs01.cmt \
		"${DISTDIR}"/STF_SCLKSCET.00001.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00002.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00003.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00004.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00005.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00006.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00007.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00008.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00009.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00010.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00011.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00012.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00013.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00014.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00015.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00016.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00017.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00018.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00019.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00020.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00021.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00022.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00023.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00024.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00025.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00026.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00027.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00028.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00029.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00030.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00031.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00032.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00033.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00034.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00035.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00036.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00037.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00038.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00039.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00040.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00041.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00042.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00043.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00044.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00045.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00046.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00049.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00050.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00051.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00052.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00053.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00054.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00055.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00056.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00057.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00058.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00059.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00060.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00061.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00063.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00064.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00065.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00066.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00067.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00068.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00069.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00070.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00071.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00072.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00073.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00074.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00075.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00076.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00077.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00078.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00079.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00080.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00081.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00082.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00083.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00084.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00085.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00086.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00087.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00088.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00089.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00090.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00091.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00092.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00093.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00094.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00095.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00096.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00097.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00098.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00099.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00100.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00101.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00102.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00103.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00104.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00105.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00106.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00107.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00108.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00109.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00110.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00111.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00112.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00113.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00114.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00115.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00116.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00117.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00118.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00119.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00120.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00121.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00122.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00123.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00124.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00125.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00126.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00127.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00128.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00129.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00130.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00131.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00132.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00133.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00134.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00135.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00136.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00137.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00138.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00139.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00140.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00141.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00142.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00143.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00144.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00145.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00146.tsc \
		"${DISTDIR}"/STF_SCLKSCET.00147.tsc \
		"${DISTDIR}"/sirtf_v03.tf \
		"${DISTDIR}"/ts086a.bc \
		"${DISTDIR}"/ts087a.bc \
		"${DISTDIR}"/ts087b.bc \
		"${DISTDIR}"/ts088c.bc \
		"${DISTDIR}"/ts089b.bc \
		"${DISTDIR}"/ts090b.bc \
		"${DISTDIR}"/ts091b.bc \
		"${DISTDIR}"/ts092a.bc \
		"${DISTDIR}"/ts093b.bc \
		"${DISTDIR}"/ts094b.bc \
		"${DISTDIR}"/ts095b.bc \
		"${DISTDIR}"/ts096b.bc \
		"${DISTDIR}"/ts097b.bc \
		"${DISTDIR}"/ts098a.bc \
		"${DISTDIR}"/ts099b.bc \
		"${DISTDIR}"/ts100b.bc \
		"${DISTDIR}"/ts101a.bc \
		"${DISTDIR}"/ts102a.bc \
		"${DISTDIR}"/ts103b.bc \
		"${DISTDIR}"/ts105a.bc \
		"${DISTDIR}"/ts106b.bc \
		"${DISTDIR}"/ts107a.bc \
		"${DISTDIR}"/ts108c.bc \
		"${DISTDIR}"/ts109a.bc \
		"${DISTDIR}"/ts110a.bc \
		"${DISTDIR}"/ts111a.bc \
		"${DISTDIR}"/ts112b.bc \
		"${DISTDIR}"/ts113c.bc \
		"${DISTDIR}"/ts114b.bc \
		"${DISTDIR}"/ts115b.bc \
		"${DISTDIR}"/ts116a.bc \
		"${DISTDIR}"/ts117b.bc \
		"${DISTDIR}"/ts118a.bc \
		"${DISTDIR}"/ts119a.bc \
		"${DISTDIR}"/ts120a.bc \
		"${DISTDIR}"/ts121b.bc \
		"${DISTDIR}"/ts122a.bc \
		"${DISTDIR}"/ts123a.bc \
		"${DISTDIR}"/ts124a.bc \
		"${DISTDIR}"/ts125c.bc \
		"${DISTDIR}"/ts126a.bc \
		"${DISTDIR}"/ts127a.bc \
		"${DISTDIR}"/ts128b.bc \
		"${DISTDIR}"/ts129d.bc \
		"${DISTDIR}"/ts129f.bc \
		"${DISTDIR}"/ts130b.bc \
		"${DISTDIR}"/ts131b.bc \
		"${DISTDIR}"/ts132c.bc \
		"${DISTDIR}"/ts133c.bc \
		"${DISTDIR}"/ts134b.bc \
		"${DISTDIR}"/ts135b.bc \
		"${DISTDIR}"/ts136a.bc \
		"${DISTDIR}"/ts137b.bc \
		"${DISTDIR}"/ts138a.bc \
		"${DISTDIR}"/ts139a.bc \
		"${DISTDIR}"/ts140a.bc \
		"${DISTDIR}"/ts141a.bc \
		"${DISTDIR}"/ts142b.bc \
		"${DISTDIR}"/ts143a.bc \
		"${DISTDIR}"/ts145c.bc \
		"${DISTDIR}"/ts146b.bc \
		"${DISTDIR}"/ts147b.bc \
		"${DISTDIR}"/ts148a.bc \
		"${DISTDIR}"/ts149b.bc \
		"${DISTDIR}"/ts150c.bc \
		"${DISTDIR}"/ts151b.bc \
		"${DISTDIR}"/ts152a.bc \
		"${DISTDIR}"/ts153a.bc \
		"${DISTDIR}"/ts154b.bc \
		"${DISTDIR}"/ts155a.bc \
		"${DISTDIR}"/ts156a.bc \
		"${DISTDIR}"/ts157a.bc \
		"${DISTDIR}"/ts158a.bc \
		"${DISTDIR}"/ts159a.bc \
		"${DISTDIR}"/ts160a.bc \
		"${DISTDIR}"/ts161b.bc \
		"${DISTDIR}"/ts162b.bc \
		"${DISTDIR}"/ts163a.bc \
		"${DISTDIR}"/ts164b.bc \
		"${DISTDIR}"/ts165a.bc \
		"${DISTDIR}"/ts166a.bc \
		"${DISTDIR}"/ts167a.bc \
		"${DISTDIR}"/ts168b.bc \
		"${DISTDIR}"/ts169c.bc \
		"${DISTDIR}"/ts169d.00.bc \
		"${DISTDIR}"/ts170a.bc \
		"${DISTDIR}"/ts171b.bc \
		"${DISTDIR}"/ts172a.bc \
		"${DISTDIR}"/ts173a.bc \
		"${DISTDIR}"/ts174b.bc \
		"${DISTDIR}"/ts175b.bc \
		"${DISTDIR}"/ts176b.bc \
		"${DISTDIR}"/ts177b.bc \
		"${DISTDIR}"/ts178b.bc \
		"${DISTDIR}"/ts179a.bc \
		"${DISTDIR}"/ts180a.bc \
		"${DISTDIR}"/ts181b.bc \
		"${DISTDIR}"/ts182a.bc \
		"${DISTDIR}"/ts183a.bc \
		"${DISTDIR}"/ts184d.bc \
		"${DISTDIR}"/ts185a.bc \
		"${DISTDIR}"/ts186a.bc \
		"${DISTDIR}"/ts187a.bc \
		"${DISTDIR}"/ts188a.bc \
		"${DISTDIR}"/ts189a.bc \
		"${DISTDIR}"/ts190a.bc \
		"${DISTDIR}"/ts191a.bc \
		"${DISTDIR}"/ts192a.bc \
		"${DISTDIR}"/ts193c.bc \
		"${DISTDIR}"/ts194a.bc \
		"${DISTDIR}"/ts195a.bc \
		"${DISTDIR}"/ts196a.bc \
		"${DISTDIR}"/ts197a.bc \
		"${DISTDIR}"/ts198a.bc \
		"${DISTDIR}"/ts199a.bc \
		"${DISTDIR}"/ts200b.bc \
		"${DISTDIR}"/ts201a.bc \
		"${DISTDIR}"/ts202a.bc \
		"${DISTDIR}"/ts203b.bc \
		"${DISTDIR}"/ts204a.bc \
		"${DISTDIR}"/ts205a.bc \
		"${DISTDIR}"/ts206a.bc \
		"${DISTDIR}"/ts207b.bc \
		"${DISTDIR}"/ts208c.bc \
		"${DISTDIR}"/ts209a.bc \
		"${DISTDIR}"/ts210a.bc \
		"${DISTDIR}"/ts211a.bc \
		"${DISTDIR}"/ts212a.bc \
		"${DISTDIR}"/ts213a.bc \
		"${DISTDIR}"/ts214b.bc \
		"${DISTDIR}"/ts215a.bc \
		"${DISTDIR}"/ts216a.bc \
		"${DISTDIR}"/ts217b.bc \
		"${DISTDIR}"/ts218a.bc \
		"${DISTDIR}"/ts219a.bc \
		"${DISTDIR}"/ts220a.bc \
		"${DISTDIR}"/ts221a.bc \
		"${DISTDIR}"/ts222a.bc \
		"${DISTDIR}"/ts223b.bc \
		"${DISTDIR}"/ts224a.bc \
		"${DISTDIR}"/ts225a.bc \
		"${DISTDIR}"/ts225c.bc \
		"${DISTDIR}"/ts226c.bc \
		"${DISTDIR}"/ts227a.bc \
		"${DISTDIR}"/ts228c.bc \
		"${DISTDIR}"/ts229a.bc \
		"${DISTDIR}"/ts230a.bc \
		"${DISTDIR}"/ts231a.bc \
		"${DISTDIR}"/ts232a.bc \
		"${DISTDIR}"/ts233a.bc \
		"${DISTDIR}"/ts234b.bc \
		"${DISTDIR}"/ts235a.bc \
		"${DISTDIR}"/ts236a.bc \
		"${DISTDIR}"/ts237b.bc \
		"${DISTDIR}"/ts238a.bc \
		"${DISTDIR}"/ts239a.bc \
		"${DISTDIR}"/ts240a.bc \
		"${DISTDIR}"/ts241a.bc \
		"${DISTDIR}"/ts242b.bc \
		"${DISTDIR}"/ts243a.bc \
		"${DISTDIR}"/ts244a.bc \
		"${DISTDIR}"/ts245a.bc \
		"${DISTDIR}"/ts246a.bc \
		"${DISTDIR}"/ts247b.bc \
		"${DISTDIR}"/ts248a.bc \
		"${DISTDIR}"/ts248b.bc \
		"${DISTDIR}"/ts249a.bc \
		"${DISTDIR}"/ts250a.bc \
		"${DISTDIR}"/ts251b.bc \
		"${DISTDIR}"/ts252a.bc \
		"${DISTDIR}"/ts253a.bc \
		"${DISTDIR}"/ts254a.bc \
		"${DISTDIR}"/ts255b.bc \
		"${DISTDIR}"/ts256a.bc \
		"${DISTDIR}"/ts257b.bc \
		"${DISTDIR}"/ts258a.bc \
		"${DISTDIR}"/ts259a.bc \
		"${DISTDIR}"/ts260a.bc \
		"${DISTDIR}"/ts261a.bc \
		"${DISTDIR}"/ts262a.bc \
		"${DISTDIR}"/ts263a.bc \
		"${DISTDIR}"/ts264a.bc \
		"${DISTDIR}"/ts265a.bc \
		"${DISTDIR}"/ts266a.bc \
		"${DISTDIR}"/ts267a.bc \
		"${DISTDIR}"/ts268a.bc \
		"${DISTDIR}"/ts269a.bc \
		"${DISTDIR}"/ts270a.bc \
		"${DISTDIR}"/ts271a.bc \
		"${DISTDIR}"/ts272a.bc \
		"${DISTDIR}"/ts273a.bc \
		"${DISTDIR}"/ts274a.bc \
		"${DISTDIR}"/ts275a.bc \
		"${DISTDIR}"/ts276b.bc \
		"${DISTDIR}"/ts277b.bc \
		"${DISTDIR}"/ts278a.bc \
		"${DISTDIR}"/ts279a.bc \
		"${DISTDIR}"/ts280a.bc \
		"${DISTDIR}"/ts281b.bc \
		"${DISTDIR}"/ts282a.bc \
		"${DISTDIR}"/ts283a.bc \
		"${DISTDIR}"/ts284a.bc \
		"${DISTDIR}"/ts285a.bc \
		"${DISTDIR}"/ts286a.bc \
		"${DISTDIR}"/ts390b.bc \
		"${DISTDIR}"/ts401a.bc \
		"${DISTDIR}"/ts402a.bc \
		"${DISTDIR}"/ts403a.bc \
		"${DISTDIR}"/ts404b.bc \
		"${DISTDIR}"/ts405a.bc \
		"${DISTDIR}"/ts406b.bc \
		"${DISTDIR}"/ts407a.bc \
		"${DISTDIR}"/ts408b.bc \
		"${DISTDIR}"/ts409a.bc \
		"${DISTDIR}"/ts410a.bc \
		"${DISTDIR}"/ts411b.bc \
		"${DISTDIR}"/ts412a.bc \
		"${DISTDIR}"/ts413b.bc \
		"${DISTDIR}"/ts414b.bc \
		"${DISTDIR}"/ts415b.bc \
		"${DISTDIR}"/ts416a.bc \
		"${DISTDIR}"/ts417a.bc \
		"${DISTDIR}"/ts418a.bc \
		"${DISTDIR}"/ts419a.bc \
		"${DISTDIR}"/ts420a.bc \
		"${DISTDIR}"/ts421a.bc \
		"${DISTDIR}"/ts422a.bc \
		"${DISTDIR}"/ts423a.bc \
		"${DISTDIR}"/ts424b.bc \
		"${DISTDIR}"/ts425a.bc \
		"${DISTDIR}"/ts426a.bc \
		"${DISTDIR}"/ts427a.bc \
		"${DISTDIR}"/ts428a.bc \
		"${DISTDIR}"/ts429a.bc \
		"${DISTDIR}"/ts430a.bc \
		"${DISTDIR}"/ts431a.bc \
		"${DISTDIR}"/ts432a.bc \
		"${DISTDIR}"/ts433a.bc \
		"${DISTDIR}"/ts434a.bc \
		"${DISTDIR}"/ts435a.bc \
		"${DISTDIR}"/ts436a.bc \
		"${DISTDIR}"/ts437a.bc \
		"${DISTDIR}"/ts438b.bc \
		"${DISTDIR}"/ts439a.bc \
		"${DISTDIR}"/ts440a.bc \
		"${DISTDIR}"/ts441b.bc \
		"${DISTDIR}"/ts442a.bc \
		"${DISTDIR}"/ts443b.bc \
		"${DISTDIR}"/ts444a.bc \
		"${DISTDIR}"/ts445a.bc \
		"${DISTDIR}"/ts446a.bc \
		"${DISTDIR}"/ts447a.bc \
		"${DISTDIR}"/ts448a.bc \
		"${DISTDIR}"/ts449a.bc \
		"${DISTDIR}"/ts450a.bc \
		"${DISTDIR}"/ts451a.bc \
		"${DISTDIR}"/ts452b.bc \
		"${DISTDIR}"/ts453a.bc \
		"${DISTDIR}"/ts454b.bc \
		"${DISTDIR}"/ts455a.bc \
		"${DISTDIR}"/ts456b.bc \
		"${DISTDIR}"/ts457a.bc \
		"${DISTDIR}"/ts458a.bc \
		"${DISTDIR}"/ts459a.bc \
		"${DISTDIR}"/ts460a.bc \
		"${DISTDIR}"/ts461b.bc \
		"${DISTDIR}"/ts462a.bc \
		"${DISTDIR}"/ts463a.bc \
		"${DISTDIR}"/ts464b.bc \
		"${DISTDIR}"/ts465a.bc \
		"${DISTDIR}"/ts466a.bc \
		"${DISTDIR}"/ts467a.bc \
		"${DISTDIR}"/ts468a.bc \
		"${DISTDIR}"/ts469a.bc \
		"${DISTDIR}"/ts470a.bc \
		"${DISTDIR}"/ts471a.bc \
		"${DISTDIR}"/ts472a.bc \
		"${DISTDIR}"/ts473a.bc \
		"${DISTDIR}"/ts474a.bc \
		"${DISTDIR}"/ts475b.bc \
		"${DISTDIR}"/ts476a.bc \
		"${DISTDIR}"/ts477a.bc \
		"${DISTDIR}"/ts478a.bc \
		"${DISTDIR}"/ts479a.bc \
		"${DISTDIR}"/ts480a.bc \
		"${DISTDIR}"/ts481a.bc \
		"${DISTDIR}"/ts482b.bc \
		"${DISTDIR}"/ts483b.bc \
		"${DISTDIR}"/ts484a.bc \
		"${DISTDIR}"/ts485a.bc \
		"${DISTDIR}"/ts486a.bc \
		"${DISTDIR}"/ts487a.bc \
		"${DISTDIR}"/ts488a.bc \
		"${DISTDIR}"/ts489a.bc \
		"${DISTDIR}"/ts490a.bc \
		"${DISTDIR}"/ts491a.bc \
		"${DISTDIR}"/ts492a.bc \
		"${DISTDIR}"/ts493a.bc \
		"${DISTDIR}"/ts494a.bc \
		"${DISTDIR}"/ts495b.bc \
		"${DISTDIR}"/ts496a.bc \
		"${DISTDIR}"/ts497a.bc \
		"${DISTDIR}"/ts498b.bc \
		"${DISTDIR}"/ts499c.bc \
		"${DISTDIR}"/ts500c.bc \
		"${DISTDIR}"/ts501c.bc \
		"${DISTDIR}"/ts502b.bc \
		"${DISTDIR}"/ts503a.bc \
		"${DISTDIR}"/ts504a.bc \
		"${DISTDIR}"/ts505a.bc \
		"${DISTDIR}"/ts506b.bc \
		"${DISTDIR}"/ts507a.bc \
		"${DISTDIR}"/ts508a.bc \
		"${DISTDIR}"/ts509c.bc \
		"${DISTDIR}"/ts510a.bc \
		"${DISTDIR}"/ts511a.bc \
		"${DISTDIR}"/ts512a.bc \
		"${DISTDIR}"/ts513c.bc \
		"${DISTDIR}"/ts514b.bc \
		"${DISTDIR}"/ts515a.bc \
		"${DISTDIR}"/ts516a.bc \
		"${DISTDIR}"/ts517b.bc \
		"${DISTDIR}"/ts518b.bc \
		"${DISTDIR}"/ts519a.bc \
		"${DISTDIR}"/ts520a.bc \
		"${DISTDIR}"/ts521b.bc \
		"${DISTDIR}"/ts522b.bc \
		"${DISTDIR}"/ts523a.bc \
		"${DISTDIR}"/ts524b.bc \
		"${DISTDIR}"/ts525a.bc \
		"${DISTDIR}"/ts526b.bc \
		"${DISTDIR}"/ts527b.bc \
		"${DISTDIR}"/ts528b.bc \
		"${DISTDIR}"/ts529a.bc \
		"${DISTDIR}"/ts530a.bc \
		"${DISTDIR}"/ts531a.bc \
		"${DISTDIR}"/ts532b.bc \
		"${DISTDIR}"/ts533a.bc \
		"${DISTDIR}"/ts534a.bc \
		"${DISTDIR}"/ts535a.bc \
		"${DISTDIR}"/ts536a.bc \
		"${DISTDIR}"/ts537a.bc \
		"${DISTDIR}"/ts538a.bc \
		"${DISTDIR}"/ts539a.bc \
		"${DISTDIR}"/ts540a.bc \
		"${DISTDIR}"/ts541a.bc \
		"${DISTDIR}"/ts542a.bc \
		"${DISTDIR}"/ts543a.bc \
		"${DISTDIR}"/ts544a.bc \
		"${DISTDIR}"/ts545a.bc \
		"${DISTDIR}"/ts546a.bc \
		"${DISTDIR}"/ts547a.bc \
		"${DISTDIR}"/ts548a.bc \
		"${DISTDIR}"/ts549a.bc \
		"${DISTDIR}"/ts550a.bc \
		"${DISTDIR}"/ts551a.bc \
		"${DISTDIR}"/ts552b.bc \
		"${DISTDIR}"/ts553a.bc \
		"${DISTDIR}"/ts554a.bc \
		"${DISTDIR}"/ts555a.bc \
		"${DISTDIR}"/ts556a.bc \
		"${DISTDIR}"/ts557b.bc \
		"${DISTDIR}"/ts558a.bc \
		"${DISTDIR}"/ts559a.bc \
		"${DISTDIR}"/ts560b.bc \
		"${DISTDIR}"/ts561a.bc \
		"${DISTDIR}"/ts562b.bc \
		"${DISTDIR}"/ts563a.bc \
		"${DISTDIR}"/ts564a.bc \
		"${DISTDIR}"/ts565a.bc \
		"${DISTDIR}"/ts566a.bc \
		"${DISTDIR}"/ts567a.bc \
		"${DISTDIR}"/ts568a.bc \
		"${DISTDIR}"/ts569a.bc \
		"${DISTDIR}"/ts570a.bc \
		"${DISTDIR}"/ts571a.bc \
		"${DISTDIR}"/ts572a.bc \
		"${DISTDIR}"/ts573a.bc \
		"${DISTDIR}"/ts574a.bc \
		"${DISTDIR}"/ts575a.bc \
		"${DISTDIR}"/ts576a.bc \
		"${DISTDIR}"/ts577a.bc \
		"${DISTDIR}"/ts578a.bc \
		"${DISTDIR}"/ts579a.bc \
		"${DISTDIR}"/ts580a.bc \
		"${DISTDIR}"/ts581a.bc \
		"${DISTDIR}"/ts582a.bc \
		"${DISTDIR}"/ts583a.bc \
		"${DISTDIR}"/ts584a.bc \
		"${DISTDIR}"/ts585a.bc \
		"${DISTDIR}"/ts586a.bc \
		"${DISTDIR}"/ts587a.bc \
		"${DISTDIR}"/ts588a.bc \
		"${DISTDIR}"/ts589a.bc \
		"${DISTDIR}"/ts590a.bc \
		"${DISTDIR}"/ts591a.bc \
		"${DISTDIR}"/ts592a.bc \
		"${DISTDIR}"/ts593a.bc \
		"${DISTDIR}"/ts594a.bc \
		"${DISTDIR}"/ts595a.bc \
		"${DISTDIR}"/ts596a.bc \
		"${DISTDIR}"/ts597a.bc \
		"${DISTDIR}"/ts598b.bc \
		"${DISTDIR}"/ts599a.bc \
		"${DISTDIR}"/ts600a.bc \
		"${DISTDIR}"/ts601c.bc \
		"${DISTDIR}"/ts602a.bc \
		"${DISTDIR}"/ts603a.bc \
		"${DISTDIR}"/ts604a.bc \
		"${DISTDIR}"/ts605a.bc \
		"${DISTDIR}"/ts606a.bc \
		"${DISTDIR}"/ts607a.bc \
		"${DISTDIR}"/ts608a.bc \
		"${DISTDIR}"/ts609a.bc \
		"${DISTDIR}"/ts610a.bc \
		"${DISTDIR}"/ts611a.bc \
		"${DISTDIR}"/ts612a.bc \
		"${DISTDIR}"/ts613a.bc \
		"${DISTDIR}"/ts614a.bc \
		"${DISTDIR}"/ts615a.bc \
		"${DISTDIR}"/ts616a.bc \
		"${DISTDIR}"/ts617a.bc \
		"${DISTDIR}"/ts618a.bc \
		"${DISTDIR}"/ts619a.bc \
		"${DISTDIR}"/ts620a.bc \
		"${DISTDIR}"/ts621a.bc \
		"${DISTDIR}"/ts622a.bc \
		"${DISTDIR}"/ts623a.bc \
		"${DISTDIR}"/ts624a.bc \
		"${DISTDIR}"/ts625a.bc \
		"${DISTDIR}"/ts626a.bc \
		"${DISTDIR}"/ts627a.bc \
		"${DISTDIR}"/ts628a.bc \
		"${DISTDIR}"/ts629a.bc \
		"${DISTDIR}"/ts630a.bc \
		"${DISTDIR}"/ts631a.bc \
		"${DISTDIR}"/ts632a.bc \
		"${DISTDIR}"/ts633a.bc \
		"${DISTDIR}"/ts634a.bc \
		"${DISTDIR}"/ts635a.bc \
		"${DISTDIR}"/ts636a.bc \
		"${DISTDIR}"/ts637c.bc \
		"${DISTDIR}"/ts638c.bc \
		"${DISTDIR}"/ts640d.bc \
		"${DISTDIR}"/ts641a.bc \
		"${DISTDIR}"/ts642a.bc \
		"${DISTDIR}"/ts643a.bc \
		"${DISTDIR}"/ts644a.bc \
		"${DISTDIR}"/ts645a.bc \
		"${DISTDIR}"/ts646b.bc \
		"${DISTDIR}"/ts647a.bc \
		"${DISTDIR}"/ts648a.bc \
		"${DISTDIR}"/ts649a.bc \
		"${DISTDIR}"/ts650a.bc \
		"${DISTDIR}"/ts651a.bc \
		"${DISTDIR}"/ts652a.bc \
		"${DISTDIR}"/ts653a.bc \
		"${DISTDIR}"/ts654a.bc \
		"${DISTDIR}"/ts655a.bc \
		"${DISTDIR}"/ts656a.bc \
		"${DISTDIR}"/ts657c.bc \
		"${DISTDIR}"/ts658a.bc \
		"${DISTDIR}"/ts659a.bc \
		"${DISTDIR}"/ts660a.bc \
		"${DISTDIR}"/ts661a.bc \
		"${DISTDIR}"/ts662a.bc \
		"${DISTDIR}"/ts663a.bc \
		"${DISTDIR}"/ts664a.bc \
		"${DISTDIR}"/ts665a.bc \
		"${DISTDIR}"/ts666a.bc \
		"${DISTDIR}"/ts667a.bc \
		"${DISTDIR}"/ts668a.bc \
		"${DISTDIR}"/ts669a.bc \
		"${DISTDIR}"/ts670a.bc \
		"${DISTDIR}"/ts671a.bc \
		"${DISTDIR}"/ts672a.bc \
		"${DISTDIR}"/ts673a.bc \
		"${DISTDIR}"/ts674a.bc \
		"${DISTDIR}"/ts675a.bc \
		"${DISTDIR}"/ts676a.bc \
		"${DISTDIR}"/ts677a.bc \
		"${DISTDIR}"/ts678a.bc \
		"${DISTDIR}"/ts679a.bc \
		"${DISTDIR}"/ts680a.bc \
		"${DISTDIR}"/ts681a.bc \
		"${DISTDIR}"/ts682a.bc \
		"${DISTDIR}"/ts683a.bc \
		"${DISTDIR}"/ts684a.bc \
		"${DISTDIR}"/ts685a.bc \
		"${DISTDIR}"/ts686a.bc \
		"${DISTDIR}"/ts687a.bc \
		"${DISTDIR}"/ts688a.bc \
		"${DISTDIR}"/ts689a.bc \
		"${DISTDIR}"/ts690a.bc \
		"${DISTDIR}"/ts691a.bc \
		"${DISTDIR}"/ts692a.bc \
		"${DISTDIR}"/ts693a.bc \
		"${DISTDIR}"/ts694a.bc \
		"${DISTDIR}"/ts695a.bc \
		"${DISTDIR}"/ts696a.bc \
		"${DISTDIR}"/ts697a.bc \
		"${DISTDIR}"/ts698a.bc \
		"${DISTDIR}"/ts699a.bc \
		"${DISTDIR}"/ts700a.bc \
		"${DISTDIR}"/ts701a.bc \
		"${DISTDIR}"/ts702a.bc \
		"${DISTDIR}"/ts703b.bc \
		"${DISTDIR}"/ts704a.bc \
		"${DISTDIR}"/ts705b.bc \
		"${DISTDIR}"/ts706a.bc \
		"${DISTDIR}"/ts707a.bc \
		"${DISTDIR}"/ts708a.bc \
		"${DISTDIR}"/ts709a.bc \
		"${DISTDIR}"/ts710a.bc \
		"${DISTDIR}"/ts712c.bc \
		"${DISTDIR}"/ts713a.bc \
		"${DISTDIR}"/ts714a.bc \
		"${DISTDIR}"/ts715a.bc \
		"${DISTDIR}"/ts716a.bc \
		"${DISTDIR}"/ts717a.bc \
		"${DISTDIR}"/ts718a.bc \
		"${DISTDIR}"/ts719a.bc \
		"${DISTDIR}"/ts720a.bc \
		"${DISTDIR}"/ts721a.bc \
		"${DISTDIR}"/ts722a.bc \
		"${DISTDIR}"/ts723a.bc \
		"${DISTDIR}"/ts724b.bc \
		"${DISTDIR}"/ts725b.bc \
		"${DISTDIR}"/ts726a.bc \
		"${DISTDIR}"/ts727a.bc \
		"${DISTDIR}"/ts728b.bc \
		"${DISTDIR}"/ts729a.bc \
		"${DISTDIR}"/ts730a.bc \
		"${DISTDIR}"/ts731a.bc \
		"${DISTDIR}"/ts732a.bc \
		"${DISTDIR}"/ts733c.bc \
		"${DISTDIR}"/ts734b.bc \
		"${DISTDIR}"/ts735b.bc \
		"${DISTDIR}"/ts736a.bc \
		"${DISTDIR}"/ts737a.bc \
		"${DISTDIR}"/ts738a.bc \
		"${DISTDIR}"/ts739a.bc \
		"${DISTDIR}"/ts740a.bc \
		"${DISTDIR}"/ts741a.bc \
		"${DISTDIR}"/ts742a.bc \
		"${DISTDIR}"/ts743a.bc \
		"${DISTDIR}"/ts744a.bc \
		"${DISTDIR}"/ts745b.bc \
		"${DISTDIR}"/ts746b.bc \
		"${DISTDIR}"/ts747a.bc \
		"${DISTDIR}"/ts748a.bc \
		"${DISTDIR}"/ts749a.bc \
		"${DISTDIR}"/ts750a.bc \
		"${DISTDIR}"/ts751a.bc \
		"${DISTDIR}"/ts752a.bc \
		"${DISTDIR}"/ts753a.bc \
		"${DISTDIR}"/ts754a.bc \
		"${DISTDIR}"/ts755a.bc \
		"${DISTDIR}"/ts756a.bc \
		"${DISTDIR}"/ts757a.bc \
		"${DISTDIR}"/ts758a.bc \
		"${DISTDIR}"/ts759a.bc \
		"${DISTDIR}"/ts760c.bc \
		"${DISTDIR}"/ts761a.bc \
		"${DISTDIR}"/ts762c.bc \
		"${DISTDIR}"/ts763b.bc \
		"${DISTDIR}"/ts765c.bc \
		"${DISTDIR}"/ts766a.bc \
		"${DISTDIR}"/ts767c.bc \
		"${DISTDIR}"/ts768a.bc \
		"${DISTDIR}"/ts769a.bc \
		"${DISTDIR}"/ts771a.01.bc \
		"${DISTDIR}"/ts772a.bc \
		"${DISTDIR}"/ts773a.bc \
		"${DISTDIR}"/ts774a.bc \
		"${DISTDIR}"/ts775a.bc \
		"${DISTDIR}"/ts776a.bc \
		"${DISTDIR}"/ts777a.bc \
		"${DISTDIR}"/ts778a.bc \
		"${DISTDIR}"/ts779a.bc \
		"${DISTDIR}"/ts780a.bc \
		"${DISTDIR}"/ts781a.bc \
		"${DISTDIR}"/ts782a.bc \
		"${DISTDIR}"/ts783a.bc \
		"${DISTDIR}"/ts784a.bc \
		"${DISTDIR}"/ts785a.bc \
		"${DISTDIR}"/ts786a.bc \
		"${DISTDIR}"/ts787a.bc \
		"${DISTDIR}"/ts789a.bc \
		"${DISTDIR}"/ts790a.bc \
		"${DISTDIR}"/ts791a.bc \
		"${DISTDIR}"/ts792a.bc \
		"${DISTDIR}"/ts793a.bc \
		"${DISTDIR}"/ts794a.bc \
		"${DISTDIR}"/ts796a.bc \
		"${DISTDIR}"/ts797a.bc \
		"${DISTDIR}"/ts798a.bc \
		"${DISTDIR}"/ts799a.bc \
		"${DISTDIR}"/ts800a.bc \
		"${DISTDIR}"/ts801a.bc \
		"${DISTDIR}"/ts802a.bc \
		"${DISTDIR}"/ts803a.bc \
		"${DISTDIR}"/ts804a.bc \
		"${DISTDIR}"/ts805a.bc \
		"${DISTDIR}"/ts806a.bc \
		"${DISTDIR}"/ts807a.bc \
		"${DISTDIR}"/ts808a.bc \
		"${DISTDIR}"/ts809a.bc \
		"${DISTDIR}"/ts810a.bc \
		"${DISTDIR}"/ts811a.bc \
		"${DISTDIR}"/ts812a.bc \
		"${DISTDIR}"/ts813a.bc \
		"${DISTDIR}"/ts815c.bc \
		"${DISTDIR}"/ts816a.bc \
		"${DISTDIR}"/ts817c.bc \
		"${DISTDIR}"/ts818c.bc \
		"${DISTDIR}"/ts819a.bc \
		"${DISTDIR}"/ts820a.bc \
		"${DISTDIR}"/ts821c.bc \
		"${DISTDIR}"/ts822a.bc \
		"${DISTDIR}"/ts823a.bc \
		"${DISTDIR}"/ts824a.bc \
		"${DISTDIR}"/ts825a.bc \
		"${DISTDIR}"/ts826a.bc \
		"${DISTDIR}"/ts827a.bc \
		"${DISTDIR}"/ts828a.bc \
		"${DISTDIR}"/ts829a.bc \
		"${DISTDIR}"/ts830a.bc \
		"${DISTDIR}"/ts831a.bc \
		"${DISTDIR}"/ts832a.bc \
		"${DISTDIR}"/ts833a.bc \
		"${DISTDIR}"/ts834d.bc \
		"${DISTDIR}"/ts835a.bc \
		"${DISTDIR}"/ts836a.bc \
		"${DISTDIR}"/ts837a.bc \
		"${DISTDIR}"/ts838a.bc \
		"${DISTDIR}"/ts839a.bc \
		"${DISTDIR}"/ts840a.bc \
		"${DISTDIR}"/ts841a.bc \
		"${DISTDIR}"/ts842a.bc \
		"${DISTDIR}"/ts843a.bc \
		"${DISTDIR}"/ts844b.bc \
		"${DISTDIR}"/ts845a.bc \
		"${DISTDIR}"/ts846a.bc \
		"${DISTDIR}"/ts847a.bc \
		"${DISTDIR}"/ts848a.bc \
		"${DISTDIR}"/ts849a.bc \
		"${DISTDIR}"/ts850a.bc \
		"${DISTDIR}"/ts851a.bc \
		"${DISTDIR}"/ts852a.bc \
		"${DISTDIR}"/ts853a.bc \
		"${DISTDIR}"/ts854a.bc \
		"${DISTDIR}"/ts855a.bc \
		"${DISTDIR}"/ts856a.bc \
		"${DISTDIR}"/ts857a.bc \
		"${DISTDIR}"/ts858a.bc \
		"${DISTDIR}"/ts859a.bc \
		"${DISTDIR}"/ts860a.bc \
		"${DISTDIR}"/ts861a.bc \
		"${DISTDIR}"/ts862a.bc \
		"${DISTDIR}"/ts863a.bc \
		"${DISTDIR}"/ts864a.bc \
		"${DISTDIR}"/ts865a.bc \
		"${DISTDIR}"/ts866c.bc \
		"${DISTDIR}"/ts867c.bc \
		"${DISTDIR}"/ts868c.bc \
		"${DISTDIR}"/ts869c.bc \
		"${DISTDIR}"/ts870c.bc \
		"${DISTDIR}"/ts871c.01.bc \
		"${DISTDIR}"/ts872a.01.bc \
		"${DISTDIR}"/ts873a.bc \
		"${DISTDIR}"/ts874a.bc \
		"${DISTDIR}"/ts875a.01.bc \
		"${DISTDIR}"/ts876a.bc \
		"${DISTDIR}"/ts877a.01.bc \
		"${DISTDIR}"/ts878a.bc \
		"${DISTDIR}"/ts879a.bc \
		"${DISTDIR}"/ts880a.bc \
		"${DISTDIR}"/ts881a.bc \
		"${DISTDIR}"/ts882a.bc \
		"${DISTDIR}"/ts883b.bc \
		"${DISTDIR}"/ts884a.bc \
		"${DISTDIR}"/ts885a.01.bc \
		"${DISTDIR}"/ts887a.bc \
		"${DISTDIR}"/ts888a.bc \
		"${DISTDIR}"/ts889a.bc \
		"${DISTDIR}"/ts890a.bc \
		"${DISTDIR}"/ts891a.bc \
		"${DISTDIR}"/ts892a.bc \
		"${DISTDIR}"/ts893a.bc \
		"${DISTDIR}"/ts894a.bc \
		"${DISTDIR}"/ts895a.bc \
		"${DISTDIR}"/ts896a.01.bc \
		"${DISTDIR}"/ts897a.bc \
		"${DISTDIR}"/ts898a.bc \
		"${DISTDIR}"/ts899a.bc \
		"${DISTDIR}"/ts900a.bc \
		"${DISTDIR}"/ts901a.bc \
		"${DISTDIR}"/ts902a.bc \
		"${DISTDIR}"/ts903a.bc \
		"${DISTDIR}"/ts904a.bc \
		"${DISTDIR}"/ts905a.bc \
		"${DISTDIR}"/ts906a.bc \
		"${DISTDIR}"/ts907a.bc \
		"${DISTDIR}"/ts908a.bc \
		"${DISTDIR}"/ts909a.bc \
		"${DISTDIR}"/ts910a.bc \
		"${DISTDIR}"/ts911a.bc \
		"${DISTDIR}"/ts912a.bc \
		"${DISTDIR}"/ts913a.bc \
		"${DISTDIR}"/ts914a.bc \
		"${DISTDIR}"/ts915a.bc \
		"${DISTDIR}"/ts916a.bc \
		"${DISTDIR}"/ts917a.bc \
		"${DISTDIR}"/ts918a.bc \
		"${DISTDIR}"/ts919c.bc \
		"${DISTDIR}"/ts920b.bc \
		"${DISTDIR}"/ts921c.bc \
		"${DISTDIR}"/ts922c.bc \
		"${DISTDIR}"/ts923a.bc \
		"${DISTDIR}"/ts924c.bc \
		"${DISTDIR}"/ts925a.bc \
		"${DISTDIR}"/ts926a.bc \
		"${DISTDIR}"/ts927a.bc \
		"${DISTDIR}"/ts928a.bc \
		"${DISTDIR}"/ts929a.bc \
		"${DISTDIR}"/ts930a.bc \
		"${DISTDIR}"/ts931a.bc \
		"${DISTDIR}"/ts932a.bc \
		"${DISTDIR}"/ts933a.01.bc \
		"${DISTDIR}"/ts934a.bc \
		"${DISTDIR}"/ts935a.01.bc \
		"${DISTDIR}"/ts936a.02.bc \
		"${DISTDIR}"/ts937a.01.bc \
		"${DISTDIR}"/ts938a.bc \
		"${DISTDIR}"/ts939a.bc \
		"${DISTDIR}"/ts940a.01.bc \
		"${DISTDIR}"/ts941a.bc \
		"${DISTDIR}"/ts942a.01.bc \
		"${DISTDIR}"/ts942a.bc \
		"${DISTDIR}"/ts943a.bc \
		"${DISTDIR}"/ts944b.bc \
		"${DISTDIR}"/ts945a.bc \
		"${DISTDIR}"/ts946a.bc \
		"${DISTDIR}"/ts947a.bc \
		"${DISTDIR}"/ts948a.bc
}
