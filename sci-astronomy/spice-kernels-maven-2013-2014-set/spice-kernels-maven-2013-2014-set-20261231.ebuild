# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="JPL NAIF SPICE MAVEN launch/Mars arrival windows 2013-2014"
HOMEPAGE="https://naif.jpl.nasa.gov/naif/data.html"
SRC_URI="
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/spk/maven_orb.bsp
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/spk/maven_orb_rec.bsp
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/spk/maven_orb_rec_140922_150101_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/spk/maven_orb_rec_140922_150101_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/spk/maven_struct_v00.bsp
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/spk/maven_struct_v00.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/spk/maven_struct_v00.cmt
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/spk/maven_struct_v01.bsp
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/spk/maven_struct_v01.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/spk/maven_struct_v01.cmt
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/spk/maven_struct_v12.bsp
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/spk/maven_struct_v12.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/spk/maven_struct_v12.cmt
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/spk/trj_c_131118-140923_rec_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/spk/trj_c_131118-140923_rec_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/spk/trj_orb_24945-24946_26709_v2stoch4min-0451_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/spk/trj_orb_24945-24946_26709_v2stoch4min-0451_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/spk/trj_orb_24945-24947_rec_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/spk/trj_orb_24945-24947_rec_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/spk/zzarchive/trj_orb_08232-08265_rec_v1.bsp.bad.lbl
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/spk/zzarchive/trj_orb_08232-08265_rec_v1.bsp.bad2.lbl
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/spk/zzarchive/trj_orb_08278-08279_08503_v1.bsp.bad.lbl
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00000.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00001.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00002.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00003.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00004.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00005.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00006.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00007.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00008.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00009.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00010.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00011.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00012.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00013.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00014.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00015.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00016.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00017.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00018.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00019.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00020.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00021.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00022.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00023.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00024.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00025.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00026.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00027.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00028.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00029.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00030.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00031.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00032.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00033.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00034.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00035.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00036.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00037.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00038.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00039.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00040.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00041.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00042.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00043.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00044.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00045.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00046.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00047.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00048.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00049.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00050.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00051.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00052.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00053.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00054.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00055.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00056.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00057.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00058.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00059.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00060.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00061.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00062.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00063.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00064.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00065.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00066.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00067.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00068.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00069.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00070.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00071.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00072.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00073.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00074.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00075.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00076.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00077.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00078.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00079.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00080.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00081.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00082.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00083.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00084.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00085.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00086.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00087.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00088.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00089.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00090.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00091.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00092.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00093.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00094.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00095.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00096.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00097.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00098.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00099.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00100.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00101.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00102.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00103.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00104.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00105.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00106.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00107.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00108.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00109.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00110.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00111.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00112.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00113.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00114.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00115.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00116.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00117.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00118.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00119.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00120.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00121.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00122.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00123.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00124.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00125.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00126.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00127.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00128.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00129.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00130.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00131.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00132.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/sclk/MVN_SCLKSCET.00133.tsc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/ik/maven_ant_v10.ti
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/ik/maven_euv_v10.ti
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/ik/maven_iuvs_v10.ti
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/ik/maven_iuvs_v11.ti
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/ik/maven_ngims_v10.ti
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/ik/maven_sep_v00.ti
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/ik/maven_sep_v10.ti
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/ik/maven_sep_v11.ti
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/ik/maven_sep_v12.ti
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/ik/maven_static_v10.ti
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/ik/maven_static_v11.ti
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/ik/maven_swea_v11.ti
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/ik/maven_swia_v10.ti
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/fk/maven_v01.tf
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/fk/maven_v02.tf
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/fk/maven_v03.tf
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/fk/maven_v05.tf
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/fk/maven_v06.tf
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/fk/maven_v08.tf
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/fk/maven_v09.tf
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/fk/maven_v10.tf
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/fk/maven_v11.tf
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/fk/maven_v12.tf
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/ck/mvn_app_rel_131118_141010_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/ck/mvn_app_rel_141010_141012_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/ck/mvn_app_rel_141013_141019_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/ck/mvn_sc_rel_131118_131122_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/ck/mvn_sc_rel_131118_131124_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/ck/mvn_sc_rel_131125_131201_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/ck/mvn_sc_rel_140908_140914_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/ck/mvn_sc_rel_140915_140921_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/ck/mvn_sc_rel_140922_140928_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/ck/mvn_sc_rel_140929_141005_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/ck/mvn_sc_rel_141006_141012_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/ck/mvn_sc_rel_141013_141019_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/MAVEN/kernels/ck/mvn_swea_nom_131118_300101_v02.bc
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
		"${DISTDIR}"/maven_orb.bsp \
		"${DISTDIR}"/maven_orb_rec.bsp \
		"${DISTDIR}"/maven_orb_rec_140922_150101_v1.bsp \
		"${DISTDIR}"/maven_orb_rec_140922_150101_v1.bsp.lbl \
		"${DISTDIR}"/maven_struct_v00.bsp \
		"${DISTDIR}"/maven_struct_v00.bsp.lbl \
		"${DISTDIR}"/maven_struct_v00.cmt \
		"${DISTDIR}"/maven_struct_v01.bsp \
		"${DISTDIR}"/maven_struct_v01.bsp.lbl \
		"${DISTDIR}"/maven_struct_v01.cmt \
		"${DISTDIR}"/maven_struct_v12.bsp \
		"${DISTDIR}"/maven_struct_v12.bsp.lbl \
		"${DISTDIR}"/maven_struct_v12.cmt \
		"${DISTDIR}"/trj_c_131118-140923_rec_v1.bsp \
		"${DISTDIR}"/trj_c_131118-140923_rec_v1.bsp.lbl \
		"${DISTDIR}"/trj_orb_24945-24946_26709_v2stoch4min-0451_v1.bsp \
		"${DISTDIR}"/trj_orb_24945-24946_26709_v2stoch4min-0451_v1.bsp.lbl \
		"${DISTDIR}"/trj_orb_24945-24947_rec_v1.bsp \
		"${DISTDIR}"/trj_orb_24945-24947_rec_v1.bsp.lbl \
		"${DISTDIR}"/trj_orb_08232-08265_rec_v1.bsp.bad.lbl \
		"${DISTDIR}"/trj_orb_08232-08265_rec_v1.bsp.bad2.lbl \
		"${DISTDIR}"/trj_orb_08278-08279_08503_v1.bsp.bad.lbl \
		"${DISTDIR}"/MVN_SCLKSCET.00000.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00001.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00002.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00003.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00004.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00005.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00006.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00007.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00008.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00009.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00010.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00011.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00012.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00013.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00014.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00015.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00016.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00017.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00018.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00019.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00020.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00021.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00022.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00023.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00024.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00025.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00026.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00027.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00028.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00029.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00030.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00031.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00032.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00033.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00034.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00035.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00036.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00037.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00038.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00039.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00040.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00041.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00042.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00043.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00044.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00045.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00046.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00047.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00048.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00049.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00050.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00051.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00052.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00053.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00054.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00055.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00056.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00057.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00058.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00059.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00060.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00061.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00062.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00063.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00064.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00065.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00066.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00067.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00068.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00069.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00070.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00071.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00072.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00073.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00074.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00075.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00076.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00077.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00078.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00079.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00080.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00081.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00082.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00083.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00084.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00085.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00086.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00087.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00088.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00089.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00090.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00091.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00092.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00093.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00094.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00095.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00096.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00097.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00098.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00099.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00100.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00101.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00102.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00103.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00104.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00105.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00106.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00107.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00108.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00109.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00110.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00111.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00112.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00113.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00114.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00115.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00116.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00117.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00118.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00119.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00120.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00121.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00122.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00123.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00124.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00125.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00126.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00127.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00128.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00129.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00130.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00131.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00132.tsc \
		"${DISTDIR}"/MVN_SCLKSCET.00133.tsc \
		"${DISTDIR}"/maven_ant_v10.ti \
		"${DISTDIR}"/maven_euv_v10.ti \
		"${DISTDIR}"/maven_iuvs_v10.ti \
		"${DISTDIR}"/maven_iuvs_v11.ti \
		"${DISTDIR}"/maven_ngims_v10.ti \
		"${DISTDIR}"/maven_sep_v00.ti \
		"${DISTDIR}"/maven_sep_v10.ti \
		"${DISTDIR}"/maven_sep_v11.ti \
		"${DISTDIR}"/maven_sep_v12.ti \
		"${DISTDIR}"/maven_static_v10.ti \
		"${DISTDIR}"/maven_static_v11.ti \
		"${DISTDIR}"/maven_swea_v11.ti \
		"${DISTDIR}"/maven_swia_v10.ti \
		"${DISTDIR}"/maven_v01.tf \
		"${DISTDIR}"/maven_v02.tf \
		"${DISTDIR}"/maven_v03.tf \
		"${DISTDIR}"/maven_v05.tf \
		"${DISTDIR}"/maven_v06.tf \
		"${DISTDIR}"/maven_v08.tf \
		"${DISTDIR}"/maven_v09.tf \
		"${DISTDIR}"/maven_v10.tf \
		"${DISTDIR}"/maven_v11.tf \
		"${DISTDIR}"/maven_v12.tf \
		"${DISTDIR}"/mvn_app_rel_131118_141010_v01.bc \
		"${DISTDIR}"/mvn_app_rel_141010_141012_v01.bc \
		"${DISTDIR}"/mvn_app_rel_141013_141019_v01.bc \
		"${DISTDIR}"/mvn_sc_rel_131118_131122_v01.bc \
		"${DISTDIR}"/mvn_sc_rel_131118_131124_v01.bc \
		"${DISTDIR}"/mvn_sc_rel_131125_131201_v01.bc \
		"${DISTDIR}"/mvn_sc_rel_140908_140914_v01.bc \
		"${DISTDIR}"/mvn_sc_rel_140915_140921_v01.bc \
		"${DISTDIR}"/mvn_sc_rel_140922_140928_v01.bc \
		"${DISTDIR}"/mvn_sc_rel_140929_141005_v01.bc \
		"${DISTDIR}"/mvn_sc_rel_141006_141012_v01.bc \
		"${DISTDIR}"/mvn_sc_rel_141013_141019_v01.bc \
		"${DISTDIR}"/mvn_swea_nom_131118_300101_v02.bc
}
