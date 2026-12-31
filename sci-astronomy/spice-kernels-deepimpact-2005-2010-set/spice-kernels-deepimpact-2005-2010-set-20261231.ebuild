# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="JPL NAIF SPICE Deep Impact Tempel 1 and EPOXI Hartley 2 encounters"
HOMEPAGE="https://naif.jpl.nasa.gov/naif/data.html"
SRC_URI="
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/spk/di_finalenc_nav_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/spk/di_finalenc_nav_v3.bsp
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/spk/di_finalenc_nav_v3_to06048.bsp
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/spk/di_tempel1_ssd_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/spk/dif_dixi_nav_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/spk/dif_dixi_nav_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/spk/dif_epoch_nav_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/spk/dif_epoch_nav_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/spk/dif_preenc174_nav_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/spk/dii_preenc174_nav_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/spk/spk_drm238_WithBurn-full.bsp
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/spk/spk_drm238_WithBurn-full.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/spk/spk_drm239_WithBurn-full.bsp
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/spk/spk_drm239_WithBurn-full.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/spk/zzarchive/140_od226_NoBurn-full.bsp
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/spk/zzarchive/140_od226_NoBurn-full.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/spk/zzarchive/spk_drm223_with_tcms-full.bsp
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/spk/zzarchive/spk_drm223_with_tcms-full.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/spk/zzarchive/spk_drm224_Burn-full.bsp
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/spk/zzarchive/spk_drm224_Burn-full.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/spk/zzarchive/spk_drm225-full.bsp
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/spk/zzarchive/spk_drm225-full.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/spk/zzarchive/spk_drm226_WithBurn-full.bsp
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/spk/zzarchive/spk_drm226_WithBurn-full.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/spk/zzarchive/spk_drm228_WithBurn-full.bsp
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/spk/zzarchive/spk_drm228_WithBurn-full.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/spk/zzarchive/spk_drm230_WithBurn-full.bsp
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/spk/zzarchive/spk_drm230_WithBurn-full.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/spk/zzarchive/spk_drm231_WithBurn-full.bsp
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/spk/zzarchive/spk_drm231_WithBurn-full.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/spk/zzarchive/spk_drm232_WithBurn-full.bsp
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/spk/zzarchive/spk_drm232_WithBurn-full.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/spk/zzarchive/spk_drm233_WithBurn-full.bsp
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/spk/zzarchive/spk_drm233_WithBurn-full.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/spk/zzarchive/spk_drm236_WithBurn-full.bsp
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/spk/zzarchive/spk_drm236_WithBurn-full.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/spk/zzarchive/spk_drm237_WithBurn-full.bsp
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/spk/zzarchive/spk_drm237_WithBurn-full.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/spk/zzarchive/spk_od223_without_tcms-full.bsp
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/spk/zzarchive/spk_od223_without_tcms-full.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/spk/zzarchive/spk_od224_NoBurn-full.bsp
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/spk/zzarchive/spk_od224_NoBurn-full.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/spk/zzarchive/spk_od226_NoBurn-full.bsp
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/spk/zzarchive/spk_od226_NoBurn-full.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/spk/zzarchive/spk_od228_NoBurn-full.bsp
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/spk/zzarchive/spk_od228_NoBurn-full.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/spk/zzarchive/spk_od229-full.bsp
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/spk/zzarchive/spk_od229-full.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/spk/zzarchive/spk_od230_NoBurn-full.bsp
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/spk/zzarchive/spk_od230_NoBurn-full.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/spk/zzarchive/spk_od231_NoBurn-full.bsp
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/spk/zzarchive/spk_od231_NoBurn-full.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/spk/zzarchive/spk_od232_NoBurn-full.bsp
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/spk/zzarchive/spk_od232_NoBurn-full.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/spk/zzarchive/spk_od233_NoBurn-full.bsp
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/spk/zzarchive/spk_od233_NoBurn-full.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/spk/zzarchive/spk_torres_drm226-full.bsp
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/spk/zzarchive/spk_torres_drm226-full.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00015.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00016.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00017.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00018.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00019.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00020.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00021.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00022.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00023.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00024.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00025.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00026.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00027.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00028.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00029.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00030.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00031.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00032.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00033.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00034.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00035.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00036.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00037.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00038.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00039.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00040.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00041.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00042.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00043.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00044.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00045.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00046.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00047.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00048.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00049.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00050.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00051.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00052.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00053.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00054.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00055.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00056.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00057.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00058.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00059.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00060.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00061.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00062.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00063.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00064.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00065.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00066.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00067.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00068.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00069.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00070.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00071.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00072.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00073.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00074.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00075.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00076.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00077.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00078.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00079.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00080.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00081.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00082.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00083.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00084.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00085.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00086.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00087.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00088.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00089.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00090.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00091.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00092.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00093.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00094.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00095.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00097.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00098.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00099.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00100.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00101.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00102.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00103.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00104.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00105.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00106.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00107.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00108.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00109.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00110.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00111.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00112.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00113.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00114.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00115.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00116.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00117.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00118.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00119.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00120.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/DIF_SCLKSCET.00121.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/dif_sclkscet_00010_scu_b.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/dif_sclkscet_00015.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/dif_sclkscet_00015_science.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/dif_sclkscet_00020_scu_b.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/dif_sclkscet_00084.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/dif_sclkscet_00084_science.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/dif_sclkscet_00121.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/dif_sclkscet_00121_science.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/dif_sclkscet_00122.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/dif_sclkscet_00122_science.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/dii_sclkscet_00008.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/sclk/dii_sclkscet_00008_science.tsc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/pck/di_hartley_2_iau2015_v01.tpc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/pck/di_hartley_2_shapeset_v02.tpc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/pck/di_hartley_2_v01.tpc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/pck/di_hartley_2_v02.tpc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/pck/di_tempel1_iau2015_v01.tpc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/pck/di_tempel1_v01.tpc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/pck/di_tempel1_v02.tpc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/ik/dif_hri_v10.ti
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/ik/dif_hri_v11.ti
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/ik/dif_mri_v10.ti
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/ik/dif_mri_v11.ti
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/ik/dii_its_v10.ti
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/ik/dii_its_v11.ti
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/fk/di_v17.tf
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/fk/di_v18.tf
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/ck/dif_sc_050704_highrate.bc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/ck/dif_sc_050704_highrate_v2.bc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/ck/dif_sc_101104_highrate.bc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/ck/dif_sc_101104_highrate_v2.bc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/ck/dif_sc_2013-07-03.bc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/ck/dif_sc_2013-07-04.bc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/ck/dif_sc_2013-07-05.bc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/ck/dif_sc_2013-07-12.bc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/ck/dif_sc_2013-07-13.bc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/ck/dif_sc_2013-07-20.bc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/ck/dif_sc_2013-07-24.bc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/ck/dif_sc_2013-07-25.bc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/ck/dif_sc_2013-07-30.bc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/ck/dif_sc_2013-07-31.bc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/ck/dif_sc_2013-08-01.bc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/ck/dif_sc_2013-08-07.bc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/ck/dif_sc_2013-08-08.bc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/ck/dii_sc_050112_050703.bc
	https://naif.jpl.nasa.gov/pub/naif/DEEPIMPACT/kernels/ck/dii_sc_050703_050704.bc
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
		"${DISTDIR}"/di_finalenc_nav_v1.bsp \
		"${DISTDIR}"/di_finalenc_nav_v3.bsp \
		"${DISTDIR}"/di_finalenc_nav_v3_to06048.bsp \
		"${DISTDIR}"/di_tempel1_ssd_v1.bsp \
		"${DISTDIR}"/dif_dixi_nav_v1.bsp \
		"${DISTDIR}"/dif_dixi_nav_v1.bsp.lbl \
		"${DISTDIR}"/dif_epoch_nav_v1.bsp \
		"${DISTDIR}"/dif_epoch_nav_v1.bsp.lbl \
		"${DISTDIR}"/dif_preenc174_nav_v1.bsp \
		"${DISTDIR}"/dii_preenc174_nav_v1.bsp \
		"${DISTDIR}"/spk_drm238_WithBurn-full.bsp \
		"${DISTDIR}"/spk_drm238_WithBurn-full.bsp.lbl \
		"${DISTDIR}"/spk_drm239_WithBurn-full.bsp \
		"${DISTDIR}"/spk_drm239_WithBurn-full.bsp.lbl \
		"${DISTDIR}"/140_od226_NoBurn-full.bsp \
		"${DISTDIR}"/140_od226_NoBurn-full.bsp.lbl \
		"${DISTDIR}"/spk_drm223_with_tcms-full.bsp \
		"${DISTDIR}"/spk_drm223_with_tcms-full.bsp.lbl \
		"${DISTDIR}"/spk_drm224_Burn-full.bsp \
		"${DISTDIR}"/spk_drm224_Burn-full.bsp.lbl \
		"${DISTDIR}"/spk_drm225-full.bsp \
		"${DISTDIR}"/spk_drm225-full.bsp.lbl \
		"${DISTDIR}"/spk_drm226_WithBurn-full.bsp \
		"${DISTDIR}"/spk_drm226_WithBurn-full.bsp.lbl \
		"${DISTDIR}"/spk_drm228_WithBurn-full.bsp \
		"${DISTDIR}"/spk_drm228_WithBurn-full.bsp.lbl \
		"${DISTDIR}"/spk_drm230_WithBurn-full.bsp \
		"${DISTDIR}"/spk_drm230_WithBurn-full.bsp.lbl \
		"${DISTDIR}"/spk_drm231_WithBurn-full.bsp \
		"${DISTDIR}"/spk_drm231_WithBurn-full.bsp.lbl \
		"${DISTDIR}"/spk_drm232_WithBurn-full.bsp \
		"${DISTDIR}"/spk_drm232_WithBurn-full.bsp.lbl \
		"${DISTDIR}"/spk_drm233_WithBurn-full.bsp \
		"${DISTDIR}"/spk_drm233_WithBurn-full.bsp.lbl \
		"${DISTDIR}"/spk_drm236_WithBurn-full.bsp \
		"${DISTDIR}"/spk_drm236_WithBurn-full.bsp.lbl \
		"${DISTDIR}"/spk_drm237_WithBurn-full.bsp \
		"${DISTDIR}"/spk_drm237_WithBurn-full.bsp.lbl \
		"${DISTDIR}"/spk_od223_without_tcms-full.bsp \
		"${DISTDIR}"/spk_od223_without_tcms-full.bsp.lbl \
		"${DISTDIR}"/spk_od224_NoBurn-full.bsp \
		"${DISTDIR}"/spk_od224_NoBurn-full.bsp.lbl \
		"${DISTDIR}"/spk_od226_NoBurn-full.bsp \
		"${DISTDIR}"/spk_od226_NoBurn-full.bsp.lbl \
		"${DISTDIR}"/spk_od228_NoBurn-full.bsp \
		"${DISTDIR}"/spk_od228_NoBurn-full.bsp.lbl \
		"${DISTDIR}"/spk_od229-full.bsp \
		"${DISTDIR}"/spk_od229-full.bsp.lbl \
		"${DISTDIR}"/spk_od230_NoBurn-full.bsp \
		"${DISTDIR}"/spk_od230_NoBurn-full.bsp.lbl \
		"${DISTDIR}"/spk_od231_NoBurn-full.bsp \
		"${DISTDIR}"/spk_od231_NoBurn-full.bsp.lbl \
		"${DISTDIR}"/spk_od232_NoBurn-full.bsp \
		"${DISTDIR}"/spk_od232_NoBurn-full.bsp.lbl \
		"${DISTDIR}"/spk_od233_NoBurn-full.bsp \
		"${DISTDIR}"/spk_od233_NoBurn-full.bsp.lbl \
		"${DISTDIR}"/spk_torres_drm226-full.bsp \
		"${DISTDIR}"/spk_torres_drm226-full.bsp.lbl \
		"${DISTDIR}"/DIF_SCLKSCET.00015.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00016.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00017.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00018.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00019.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00020.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00021.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00022.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00023.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00024.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00025.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00026.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00027.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00028.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00029.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00030.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00031.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00032.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00033.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00034.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00035.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00036.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00037.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00038.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00039.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00040.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00041.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00042.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00043.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00044.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00045.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00046.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00047.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00048.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00049.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00050.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00051.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00052.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00053.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00054.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00055.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00056.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00057.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00058.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00059.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00060.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00061.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00062.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00063.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00064.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00065.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00066.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00067.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00068.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00069.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00070.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00071.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00072.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00073.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00074.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00075.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00076.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00077.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00078.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00079.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00080.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00081.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00082.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00083.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00084.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00085.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00086.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00087.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00088.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00089.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00090.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00091.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00092.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00093.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00094.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00095.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00097.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00098.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00099.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00100.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00101.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00102.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00103.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00104.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00105.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00106.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00107.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00108.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00109.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00110.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00111.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00112.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00113.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00114.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00115.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00116.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00117.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00118.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00119.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00120.tsc \
		"${DISTDIR}"/DIF_SCLKSCET.00121.tsc \
		"${DISTDIR}"/dif_sclkscet_00010_scu_b.tsc \
		"${DISTDIR}"/dif_sclkscet_00015.tsc \
		"${DISTDIR}"/dif_sclkscet_00015_science.tsc \
		"${DISTDIR}"/dif_sclkscet_00020_scu_b.tsc \
		"${DISTDIR}"/dif_sclkscet_00084.tsc \
		"${DISTDIR}"/dif_sclkscet_00084_science.tsc \
		"${DISTDIR}"/dif_sclkscet_00121.tsc \
		"${DISTDIR}"/dif_sclkscet_00121_science.tsc \
		"${DISTDIR}"/dif_sclkscet_00122.tsc \
		"${DISTDIR}"/dif_sclkscet_00122_science.tsc \
		"${DISTDIR}"/dii_sclkscet_00008.tsc \
		"${DISTDIR}"/dii_sclkscet_00008_science.tsc \
		"${DISTDIR}"/di_hartley_2_iau2015_v01.tpc \
		"${DISTDIR}"/di_hartley_2_shapeset_v02.tpc \
		"${DISTDIR}"/di_hartley_2_v01.tpc \
		"${DISTDIR}"/di_hartley_2_v02.tpc \
		"${DISTDIR}"/di_tempel1_iau2015_v01.tpc \
		"${DISTDIR}"/di_tempel1_v01.tpc \
		"${DISTDIR}"/di_tempel1_v02.tpc \
		"${DISTDIR}"/dif_hri_v10.ti \
		"${DISTDIR}"/dif_hri_v11.ti \
		"${DISTDIR}"/dif_mri_v10.ti \
		"${DISTDIR}"/dif_mri_v11.ti \
		"${DISTDIR}"/dii_its_v10.ti \
		"${DISTDIR}"/dii_its_v11.ti \
		"${DISTDIR}"/di_v17.tf \
		"${DISTDIR}"/di_v18.tf \
		"${DISTDIR}"/dif_sc_050704_highrate.bc \
		"${DISTDIR}"/dif_sc_050704_highrate_v2.bc \
		"${DISTDIR}"/dif_sc_101104_highrate.bc \
		"${DISTDIR}"/dif_sc_101104_highrate_v2.bc \
		"${DISTDIR}"/dif_sc_2013-07-03.bc \
		"${DISTDIR}"/dif_sc_2013-07-04.bc \
		"${DISTDIR}"/dif_sc_2013-07-05.bc \
		"${DISTDIR}"/dif_sc_2013-07-12.bc \
		"${DISTDIR}"/dif_sc_2013-07-13.bc \
		"${DISTDIR}"/dif_sc_2013-07-20.bc \
		"${DISTDIR}"/dif_sc_2013-07-24.bc \
		"${DISTDIR}"/dif_sc_2013-07-25.bc \
		"${DISTDIR}"/dif_sc_2013-07-30.bc \
		"${DISTDIR}"/dif_sc_2013-07-31.bc \
		"${DISTDIR}"/dif_sc_2013-08-01.bc \
		"${DISTDIR}"/dif_sc_2013-08-07.bc \
		"${DISTDIR}"/dif_sc_2013-08-08.bc \
		"${DISTDIR}"/dii_sc_050112_050703.bc \
		"${DISTDIR}"/dii_sc_050703_050704.bc
}
