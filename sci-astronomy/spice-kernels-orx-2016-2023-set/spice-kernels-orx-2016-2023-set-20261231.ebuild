# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="JPL NAIF SPICE OSIRIS-REx launch, Bennu arrival/departure and Earth-return kernels"
HOMEPAGE="https://naif.jpl.nasa.gov/naif/data.html"
SRC_URI="
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/OREX_20160904_M45_complete.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/OREX_20160904_M45_complete.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/OREX_20160908_M60_complete.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/OREX_20160908_M60_complete.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/bennu_refdrmc_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/bennu_refdrmc_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/de424.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/de424.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_160908_231024_pgaa2_day06m60.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_160908_231024_pgaa2_day06m60.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_160908_231024_pgaa3_day06m60_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_160908_231024_pgaa3_day06m60_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_160909_161228_160919_od005_tcm1_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_160909_161228_160919_od005_tcm1_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_160909_161228_160919_od005_tcm1_v2.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_160909_161228_160919_od005_tcm1_v2.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_160909_161228_160930_od006_tcm1_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_160909_161228_160930_od006_tcm1_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_160909_170101_160912_od004_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_160909_170101_160912_od004_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_160909_170101_161010_od008_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_160909_170101_161010_od008_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_160909_170922_161010_od008_dsm1_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_160909_170922_161010_od008_dsm1_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_160909_170922_161109_od009_dsm1_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_160909_170922_161109_od009_dsm1_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_160909_170922_161109_od009_dsm1a_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_160909_170922_161109_od009_dsm1a_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_160909_170922_161109_od009_dsm1b_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_160909_170922_161109_od009_dsm1b_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_160909_171001_161109_od009_dsm1_v2.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_160909_171001_161109_od009_dsm1_v2.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_160909_171001_161109_od009_dsm1a_v2.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_160909_171001_161109_od009_dsm1a_v2.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_160909_171001_161109_od009_dsm1a_v3.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_160909_171001_161109_od009_dsm1a_v3.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_160909_171001_161109_od009_dsm1b_v2.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_160909_171001_161109_od009_dsm1b_v2.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_160909_171001_161109_od009_dsm1b_v3.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_160909_171001_161109_od009_dsm1b_v3.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_160909_171001_161216_od010_dsm1_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_160909_171001_161216_od010_dsm1_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_160909_171001_161229_od011_tcm2a_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_160909_171001_161229_od011_tcm2a_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_160909_171001_170109_od012_tcm2a_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_160909_171001_170109_od012_tcm2a_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_160909_171001_170608_od018_tcm5_CAM_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_160909_171001_170608_od018_tcm5_CAM_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_160909_171001_170720_od019_tcm5_CAM_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_160909_171001_170720_od019_tcm5_CAM_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_160909_171201_170830_od023_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_160909_171201_170830_od023_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_160909_231024_refod009_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_160909_231024_refod009_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_160909_231024_refod009_v2.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_160909_231024_refod009_v2.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_160911_231024_pgaa3_day09m60_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_160911_231024_pgaa3_day09m60_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_160914_231024_pgaa3_day12m60_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_160914_231024_pgaa3_day12m60_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_160917_231024_pgaa3_day15m60_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_160917_231024_pgaa3_day15m60_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_170125_210304_170125_refod013_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_170125_210304_170125_refod013_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_170125_210304_170301_refod015_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_170125_210304_170301_refod015_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_170501_180710_170925_od026_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_170501_180710_170925_od026_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_170501_180710_171005_od027_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_170501_180710_171005_od027_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_170601_171001_170816_od021_tcm3_final_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_170601_171001_170816_od021_tcm3_final_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_170923_180710_180125_od030_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_170923_180710_180125_od030_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_171006_190608_180125_od030-R-DSM2-P-M28D_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_171006_190608_180125_od030-R-DSM2-P-M28D_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_171006_190608_180710_od037-R-AM1-P-M3B_ort4_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_171006_190608_180710_od037-R-AM1-P-M3B_ort4_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_171006_231024_171005_refod027_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_171006_231024_171005_refod027_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_180301_181203_180914_od043-C-AM1C1-F-AM4_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_180301_181203_180914_od043-C-AM1C1-F-AM4_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_180301_181203_180914_od043-N-AM1-P-AM4_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_180301_181203_180914_od043-N-AM1-P-AM4_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_180301_181203_180921_od044-N-AM1-F-AM4_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_180301_181203_180921_od044-N-AM1-F-AM4_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_180301_200101_180711_od037-R-AM1-P-M17B_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_180301_200101_180711_od037-R-AM1-P-M17B_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_180301_200101_180711_od037-R-AM1-P-M17B_v2.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_180301_200101_180711_od037-R-AM1-P-M17B_v2.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_180801_181203_181001_od045-N-AM2-P-AM4_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_180801_181203_181001_od045-N-AM2-P-AM4_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_180801_181203_181003_od046-N-AM2-P-AM4_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_180801_181203_181003_od046-N-AM2-P-AM4_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_180801_181203_181008_od047-N-AM2-F-AM4_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_180801_181203_181008_od047-N-AM2-F-AM4_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_180801_181203_181016_od049-N-AM3-P-AM4_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_180801_181203_181016_od049-N-AM3-P-AM4_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_180801_181203_181017_od050-N-AM3-P-AM4_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_180801_181203_181017_od050-N-AM3-P-AM4_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_180801_181203_181019_od051-N-AM3-P-AM4_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_180801_181203_181019_od051-N-AM3-P-AM4_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_180801_181203_181022_od052-N-AM3-F-AM4_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_180801_181203_181022_od052-N-AM3-F-AM4_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_180801_181203_181024_od053-N-AM3-F-AM4_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_180801_181203_181024_od053-N-AM3-F-AM4_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_180801_181203_181030_od055-N-AM3A-P-AM4_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_180801_181203_181030_od055-N-AM3A-P-AM4_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_180801_181203_181031_od056-N-AM3A-F-AM4_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_180801_181203_181031_od056-N-AM3A-F-AM4_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_180801_181203_181102_od057-N-AM3A-F-AM4_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_180801_181203_181102_od057-N-AM3A-F-AM4_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_180801_181203_181107_od059-N-AM4-F_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_180801_181203_181107_od059-N-AM4-F_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_180801_181203_181109_od060-N-AM4-F_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_180801_181203_181109_od060-N-AM4-F_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_180801_181217_181003_od046-C-AM2C1-F-AM4_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_180801_181217_181003_od046-C-AM2C1-F-AM4_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_180801_181219_181114_od061-N-M0P-P-VC1_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_180801_181219_181114_od061-N-M0P-P-VC1_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_180801_181219_181116_od062-N-M0P-P-VC1_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_180801_181219_181116_od062-N-M0P-P-VC1_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_180801_181219_181120_od063-N-M0P-P-VC1_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_180801_181219_181120_od063-N-M0P-P-VC1_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_180801_181219_181123_od064-N-M0P-P-VC1_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_180801_181219_181123_od064-N-M0P-P-VC1_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_180801_181219_181125_od065-N-M0P-P-VC1_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_180801_181219_181125_od065-N-M0P-P-VC1_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_180801_181219_181128_od066-N-M0P-L-VC1_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_180801_181219_181128_od066-N-M0P-L-VC1_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_180801_181219_181130_od067-N-M1P-P-VC1_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_180801_181219_181130_od067-N-M1P-P-VC1_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_180801_181219_181202_od068-N-M1P-P-VC1_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_180801_181219_181202_od068-N-M1P-P-VC1_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_180801_181219_181203_od069-N-M2P-P-VC1_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_180801_181219_181203_od069-N-M2P-P-VC1_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_180801_181229_181204_od070-N-M2P-F-M1A_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_180801_181229_181204_od070-N-M2P-F-M1A_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_180801_181229_181206_od071-N-M3P-L-M1A_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_180801_181229_181206_od071-N-M3P-L-M1A_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_180801_181229_181208_od072-N-M4P-L-M1A_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_180801_181229_181208_od072-N-M4P-L-M1A_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_180801_190302_181114_od061-R-M0P-P-M0D_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_180801_190302_181114_od061-R-M0P-P-M0D_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_180801_190302_181210_od073-N-M5P-L-M0D_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_180801_190302_181210_od073-N-M5P-L-M0D_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_180801_190302_181210_od073-R-M5P-L-M0D_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_180801_190302_181210_od073-R-M5P-L-M0D_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_180801_190302_181212_od074-N-M6P-L-M0D_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_180801_190302_181212_od074-N-M6P-L-M0D_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_180801_190302_181214_od075-N-M7P-L-M0D_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_180801_190302_181214_od075-N-M7P-L-M0D_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_180801_190302_181218_od077-N-M1A-L-M0D_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_180801_190302_181218_od077-N-M1A-L-M0D_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_181108_181218_181123_od066-N-M0P-P-M7P_ort4_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_181108_181218_181123_od066-N-M0P-P-M7P_ort4_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_181108_181218_181128_od068-N-M0P-L-M7P_ort4_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_181108_181218_181128_od068-N-M0P-L-M7P_ort4_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_181108_181218_181130_od069-N-M1P-P-M7P_ort4_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_181108_181218_181130_od069-N-M1P-P-M7P_ort4_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_181108_181218_181202_od070-N-M1P-L-M7P_ort4_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_181108_181218_181202_od070-N-M1P-L-M7P_ort4_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_181108_190228_181114_od062-N-M0P-P-M3A_ort4_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_181108_190228_181114_od062-N-M0P-P-M3A_ort4_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_181108_190228_181114_od062-R-M0P-P-M3A_ort4_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_181108_190228_181114_od062-R-M0P-P-M3A_ort4_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_181108_190228_181114_od062_N-M0P-P-M3A_ort4_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_181108_190228_181114_od062_N-M0P-P-M3A_ort4_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_181108_190228_181114_od062_R-M0P-P-M3A_ort4_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_181108_190228_181114_od062_R-M0P-P-M3A_ort4_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_181203_190302_181220_od078-R-M2A-P-M0D_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_181203_190302_181220_od078-R-M2A-P-M0D_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_181203_190302_181221_od079-N-M2A-P-M0D_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_181203_190302_181221_od079-N-M2A-P-M0D_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_181203_190302_181226_od080-N-M2A-P-M0D_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_181203_190302_181226_od080-N-M2A-P-M0D_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_181203_190302_181228_od081-N-M2A-L-M0D_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_181203_190302_181228_od081-N-M2A-L-M0D_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_181203_190302_181230_od082-N-M3A-L-M0D_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_181203_190302_181230_od082-N-M3A-L-M0D_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_181203_190302_190101_od083-N-M0D-P_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_181203_190302_190101_od083-N-M0D-P_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_181203_190302_190104_od085-N-M0D-P_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_181203_190302_190104_od085-N-M0D-P_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_201020_210524_210103_od297-N-PTO1-F_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_201020_210524_210103_od297-N-PTO1-F_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_201020_210601_201109_od295-R_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_201020_210601_201109_od295-R_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_210101_210524_201213_od296-R-PTO1-P_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_210101_210524_201213_od296-R-PTO1-P_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_210101_210525_210103_od297-R-PTO1-F-PTO5_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_210101_210525_210103_od297-R-PTO1-F-PTO5_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_210103_210525_210103_od297-R-PTO1-F-PTO5_v2.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_210103_210525_210103_od297-R-PTO1-F-PTO5_v2.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_210115_210601_210412_od309-N-ADM-P_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_210115_210601_210412_od309-N-ADM-P_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_210115_210701_210426_od310-N-ADM-P_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_210115_210701_210426_od310-N-ADM-P_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_210408_210701_210503_od311-N-ADM-F_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_210408_210701_210503_od311-N-ADM-F_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_210408_210701_210512_od312-N-ADMA-P_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_210408_210701_210512_od312-N-ADMA-P_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_210408_210701_210517_od313-N-ADMA-F_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_210408_210701_210517_od313-N-ADMA-F_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_210424_240801_210526_od314-R-ADMB-P-DB1_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_210424_240801_210526_od314-R-ADMB-P-DB1_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_210509_231025_210119_od298-R-ADM1-P-DB1_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_210509_231025_210119_od298-R-ADM1-P-DB1_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_211101_231025_220519_od326-N-C22L1-F-TCM9_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_211101_231025_220519_od326-N-C22L1-F-TCM9_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_220401_231001_220912_od335-N-TCM9-F_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_220401_231001_220912_od335-N-TCM9-F_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_220401_231025_220825_od333-N-TCM9-P_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_220401_231025_220825_od333-N-TCM9-P_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_220401_240801_220825_od333-R-TCM9-P-DB1_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_220401_240801_220825_od333-R-TCM9-P-DB1_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_220922_260101_230216_od348-R-TCM10-P-DSM3_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_220922_260101_230216_od348-R-TCM10-P-DSM3_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_220922_260101_230216_od348-R-TCM10-P-DSM3_v2.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_220922_260101_230216_od348-R-TCM10-P-DSM3_v2.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_230101_231101_230413_od352-N-TCM10-F-TCM13A_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_230101_231101_230413_od352-N-TCM10-F-TCM13A_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_230101_231101_230413_od352-N-TCM10-F-TCM13B_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_230101_231101_230413_od352-N-TCM10-F-TCM13B_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_230101_231101_230413_od352-N-TCM10-F-TCM13C_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_230101_231101_230413_od352-N-TCM10-F-TCM13C_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_230117_231001_230710_od359-C-TCM10A-P_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_230117_231001_230710_od359-C-TCM10A-P_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_230117_231001_230710_od359-N-TCM10-P_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_230117_231001_230710_od359-N-TCM10-P_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_230117_231001_230717_od360-C-TCM10A-F_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_230117_231001_230717_od360-C-TCM10A-F_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_230117_231001_230717_od360-N-TCM10-F_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_230117_231001_230717_od360-N-TCM10-F_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_230117_231101_230828_od365-N-TCM11-P-DB1_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_230117_231101_230828_od365-N-TCM11-P-DB1_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_230117_231101_230908_od367-N-TCM11-F-DB1_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_230117_231101_230908_od367-N-TCM11-F-DB1_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_230117_231101_230911_od368-N-TCM12-P-DB1_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_230117_231101_230911_od368-N-TCM12-P-DB1_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_230117_251001_230710_od359-R-TCM10-P-DB1_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_230117_251001_230710_od359-R-TCM10-P-DB1_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_230117_251001_230717_od360-R-TCM10-F-DB1_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_230117_251001_230717_od360-R-TCM10-F-DB1_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_230601_231001_230924_od005-T-DB1-F_ort9_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_230601_231001_230924_od005-T-DB1-F_ort9_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_230601_231101_230921_od001-T-TCM13-F-DB1_ort9_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_230601_231101_230921_od001-T-TCM13-F-DB1_ort9_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_230809_231101_230915_od372-N-TCM12-F-DB1_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_230809_231101_230915_od372-N-TCM12-F-DB1_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_230922_251001_230622_od357-N-TCM10-P-DB1_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_230922_251001_230622_od357-N-TCM10-P-DB1_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_230924_251025_231010_od384-N-TCM14-P_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_230924_251025_231010_od384-N-TCM14-P_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_230924_251025_231016_od385-N-TCM14-F_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_230924_251025_231016_od385-N-TCM14-F_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_struct_v02.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_struct_v02.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_struct_v03.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_struct_v03.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_struct_v04.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/orx_struct_v04.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/sb-101955-103.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/sb-101955-103.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/sb-101955-118.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/sb-101955-118.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/sb-101955-76.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/sb-101955-76.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/sb-99942-218.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/sb-99942-218.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/sb-99942-220.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/sb-99942-220.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/spk_orx_160908_231024_pgaa2_day06m60_v3.bsp
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/spk/spk_orx_160908_231024_pgaa2_day06m60_v3.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00000.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00001.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00002.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00003.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00004.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00005.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00006.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00007.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00008.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00009.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00010.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00011.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00012.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00013.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00014.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00015.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00016.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00017.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00018.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00019.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00020.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00021.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00022.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00023.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00024.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00025.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00026.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00027.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00028.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00029.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00030.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00031.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00032.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00033.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00034.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00035.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00036.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00037.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00038.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00039.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00040.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00041.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00042.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00043.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00044.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00045.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00046.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00047.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00048.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00049.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00050.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00051.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00052.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00053.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00054.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00055.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00056.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00057.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00058.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00059.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00060.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00061.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00062.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00063.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00064.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00065.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00066.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00067.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00068.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00069.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00070.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00071.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00072.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00074.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00075.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00076.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00077.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00078.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00079.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00080.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00081.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00082.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00083.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00084.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00085.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00086.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00087.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00088.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00089.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00090.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00091.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00092.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00093.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00094.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00095.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00096.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00097.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00098.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00099.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00100.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00101.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00102.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00103.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00104.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00105.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00106.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00107.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00108.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00109.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00110.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00111.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00112.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00113.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00114.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00115.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00116.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00117.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00118.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00119.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/sclk/ORX_SCLKSCET.00120.tsc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/pck/apophis_v01.tpc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/pck/bennu_v10.tpc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/pck/bennu_v11.tpc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/pck/bennu_v12.tpc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/pck/bennu_v13.tpc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/pck/bennu_v14.tpc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/pck/bennu_v15.tpc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/pck/bennu_v16.tpc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/pck/bennu_v17.tpc
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/ik/orx_lidar_v00.ti
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/ik/orx_navcam_v01.ti
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/ik/orx_navcam_v02.ti
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/ik/orx_ocams_v04.ti
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/ik/orx_ocams_v05.ti
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/ik/orx_ocams_v06.ti
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/ik/orx_ocams_v07.ti
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/ik/orx_ola_v00.ti
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/ik/orx_ola_v01.ti
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/ik/orx_otes_v00.ti
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/ik/orx_ovirs_v00.ti
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/ik/orx_rexis_v00.ti
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/ik/orx_rexis_v01.ti
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/ik/orx_stowcam_v00.ti
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/ik/orx_stowcam_v01.ti
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/ik/orx_struct_v00.ti
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/fk/orx_shape_v01.tf
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/fk/orx_shape_v02.tf
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/fk/orx_shape_v04.tf
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/fk/orx_v03.tf
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/fk/orx_v04.tf
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/fk/orx_v05.tf
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/fk/orx_v06.tf
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/fk/orx_v07.tf
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/fk/orx_v08.tf
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/fk/orx_v09.tf
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/fk/orx_v10.tf
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/fk/orx_v11.tf
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/fk/orx_v12.tf
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/fk/orx_v13.tf
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/fk/orx_v14.tf
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/fk/orx_v15.tf
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/dsk/apophis_g_25000mm_rad_obj_0000n00000_v001.bds
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/dsk/bennu_g_00400mm_alt_ptm_0000n00000_v021.bds
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/dsk/bennu_g_00880mm_alt_obj_0000n00000_v020.bds
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/dsk/bennu_g_00880mm_alt_obj_0000n00000_v021.bds
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/dsk/bennu_g_01680mm_alt_obj_0000n00000_v021.bds
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/dsk/bennu_g_03170mm_spc_obj_0000n00000_v020.bds
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/dsk/bennu_g_03250mm_alt_obj_0000n00000_v020.bds
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/dsk/bennu_g_03250mm_alt_obj_0000n00000_v021.bds
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/dsk/bennu_g_06370mm_alt_obj_0000n00000_v021.bds
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/dsk/bennu_g_12600mm_alt_obj_0000n00000_v021.bds
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/dsk/bennu_l_00050mm_alt_dtm_1148n05547_v021.bds
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/dsk/bennu_l_00050mm_alt_dtm_1162n08863_v020.bds
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/dsk/bennu_l_00050mm_alt_dtm_1162n08863_v021.bds
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/dsk/bennu_l_00050mm_alt_dtm_1283n05672_v020.bds
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/dsk/bennu_l_00050mm_alt_dtm_4701s32145_v021.bds
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/dsk/bennu_l_00050mm_alt_dtm_5094s33170_v020.bds
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/dsk/bennu_l_00050mm_alt_dtm_5595n04217_v020.bds
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/dsk/bennu_l_00050mm_alt_dtm_5595n04217_v021.bds
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/dsk/bennu_l_00050mm_alt_ptm_1148n05547_v021.bds
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/dsk/bennu_l_00050mm_alt_ptm_1162n08863_v021.bds
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/dsk/bennu_l_00050mm_alt_ptm_4701s32145_v021.bds
	https://naif.jpl.nasa.gov/pub/naif/ORX/kernels/dsk/bennu_l_00050mm_alt_ptm_5595n04217_v021.bds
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
		"${DISTDIR}"/OREX_20160904_M45_complete.bsp \
		"${DISTDIR}"/OREX_20160904_M45_complete.bsp.lbl \
		"${DISTDIR}"/OREX_20160908_M60_complete.bsp \
		"${DISTDIR}"/OREX_20160908_M60_complete.bsp.lbl \
		"${DISTDIR}"/bennu_refdrmc_v1.bsp \
		"${DISTDIR}"/bennu_refdrmc_v1.bsp.lbl \
		"${DISTDIR}"/de424.bsp \
		"${DISTDIR}"/de424.bsp.lbl \
		"${DISTDIR}"/orx_160908_231024_pgaa2_day06m60.bsp \
		"${DISTDIR}"/orx_160908_231024_pgaa2_day06m60.bsp.lbl \
		"${DISTDIR}"/orx_160908_231024_pgaa3_day06m60_v1.bsp \
		"${DISTDIR}"/orx_160908_231024_pgaa3_day06m60_v1.bsp.lbl \
		"${DISTDIR}"/orx_160909_161228_160919_od005_tcm1_v1.bsp \
		"${DISTDIR}"/orx_160909_161228_160919_od005_tcm1_v1.bsp.lbl \
		"${DISTDIR}"/orx_160909_161228_160919_od005_tcm1_v2.bsp \
		"${DISTDIR}"/orx_160909_161228_160919_od005_tcm1_v2.bsp.lbl \
		"${DISTDIR}"/orx_160909_161228_160930_od006_tcm1_v1.bsp \
		"${DISTDIR}"/orx_160909_161228_160930_od006_tcm1_v1.bsp.lbl \
		"${DISTDIR}"/orx_160909_170101_160912_od004_v1.bsp \
		"${DISTDIR}"/orx_160909_170101_160912_od004_v1.bsp.lbl \
		"${DISTDIR}"/orx_160909_170101_161010_od008_v1.bsp \
		"${DISTDIR}"/orx_160909_170101_161010_od008_v1.bsp.lbl \
		"${DISTDIR}"/orx_160909_170922_161010_od008_dsm1_v1.bsp \
		"${DISTDIR}"/orx_160909_170922_161010_od008_dsm1_v1.bsp.lbl \
		"${DISTDIR}"/orx_160909_170922_161109_od009_dsm1_v1.bsp \
		"${DISTDIR}"/orx_160909_170922_161109_od009_dsm1_v1.bsp.lbl \
		"${DISTDIR}"/orx_160909_170922_161109_od009_dsm1a_v1.bsp \
		"${DISTDIR}"/orx_160909_170922_161109_od009_dsm1a_v1.bsp.lbl \
		"${DISTDIR}"/orx_160909_170922_161109_od009_dsm1b_v1.bsp \
		"${DISTDIR}"/orx_160909_170922_161109_od009_dsm1b_v1.bsp.lbl \
		"${DISTDIR}"/orx_160909_171001_161109_od009_dsm1_v2.bsp \
		"${DISTDIR}"/orx_160909_171001_161109_od009_dsm1_v2.bsp.lbl \
		"${DISTDIR}"/orx_160909_171001_161109_od009_dsm1a_v2.bsp \
		"${DISTDIR}"/orx_160909_171001_161109_od009_dsm1a_v2.bsp.lbl \
		"${DISTDIR}"/orx_160909_171001_161109_od009_dsm1a_v3.bsp \
		"${DISTDIR}"/orx_160909_171001_161109_od009_dsm1a_v3.bsp.lbl \
		"${DISTDIR}"/orx_160909_171001_161109_od009_dsm1b_v2.bsp \
		"${DISTDIR}"/orx_160909_171001_161109_od009_dsm1b_v2.bsp.lbl \
		"${DISTDIR}"/orx_160909_171001_161109_od009_dsm1b_v3.bsp \
		"${DISTDIR}"/orx_160909_171001_161109_od009_dsm1b_v3.bsp.lbl \
		"${DISTDIR}"/orx_160909_171001_161216_od010_dsm1_v1.bsp \
		"${DISTDIR}"/orx_160909_171001_161216_od010_dsm1_v1.bsp.lbl \
		"${DISTDIR}"/orx_160909_171001_161229_od011_tcm2a_v1.bsp \
		"${DISTDIR}"/orx_160909_171001_161229_od011_tcm2a_v1.bsp.lbl \
		"${DISTDIR}"/orx_160909_171001_170109_od012_tcm2a_v1.bsp \
		"${DISTDIR}"/orx_160909_171001_170109_od012_tcm2a_v1.bsp.lbl \
		"${DISTDIR}"/orx_160909_171001_170608_od018_tcm5_CAM_v1.bsp \
		"${DISTDIR}"/orx_160909_171001_170608_od018_tcm5_CAM_v1.bsp.lbl \
		"${DISTDIR}"/orx_160909_171001_170720_od019_tcm5_CAM_v1.bsp \
		"${DISTDIR}"/orx_160909_171001_170720_od019_tcm5_CAM_v1.bsp.lbl \
		"${DISTDIR}"/orx_160909_171201_170830_od023_v1.bsp \
		"${DISTDIR}"/orx_160909_171201_170830_od023_v1.bsp.lbl \
		"${DISTDIR}"/orx_160909_231024_refod009_v1.bsp \
		"${DISTDIR}"/orx_160909_231024_refod009_v1.bsp.lbl \
		"${DISTDIR}"/orx_160909_231024_refod009_v2.bsp \
		"${DISTDIR}"/orx_160909_231024_refod009_v2.bsp.lbl \
		"${DISTDIR}"/orx_160911_231024_pgaa3_day09m60_v1.bsp \
		"${DISTDIR}"/orx_160911_231024_pgaa3_day09m60_v1.bsp.lbl \
		"${DISTDIR}"/orx_160914_231024_pgaa3_day12m60_v1.bsp \
		"${DISTDIR}"/orx_160914_231024_pgaa3_day12m60_v1.bsp.lbl \
		"${DISTDIR}"/orx_160917_231024_pgaa3_day15m60_v1.bsp \
		"${DISTDIR}"/orx_160917_231024_pgaa3_day15m60_v1.bsp.lbl \
		"${DISTDIR}"/orx_170125_210304_170125_refod013_v1.bsp \
		"${DISTDIR}"/orx_170125_210304_170125_refod013_v1.bsp.lbl \
		"${DISTDIR}"/orx_170125_210304_170301_refod015_v1.bsp \
		"${DISTDIR}"/orx_170125_210304_170301_refod015_v1.bsp.lbl \
		"${DISTDIR}"/orx_170501_180710_170925_od026_v1.bsp \
		"${DISTDIR}"/orx_170501_180710_170925_od026_v1.bsp.lbl \
		"${DISTDIR}"/orx_170501_180710_171005_od027_v1.bsp \
		"${DISTDIR}"/orx_170501_180710_171005_od027_v1.bsp.lbl \
		"${DISTDIR}"/orx_170601_171001_170816_od021_tcm3_final_v1.bsp \
		"${DISTDIR}"/orx_170601_171001_170816_od021_tcm3_final_v1.bsp.lbl \
		"${DISTDIR}"/orx_170923_180710_180125_od030_v1.bsp \
		"${DISTDIR}"/orx_170923_180710_180125_od030_v1.bsp.lbl \
		"${DISTDIR}"/orx_171006_190608_180125_od030-R-DSM2-P-M28D_v1.bsp \
		"${DISTDIR}"/orx_171006_190608_180125_od030-R-DSM2-P-M28D_v1.bsp.lbl \
		"${DISTDIR}"/orx_171006_190608_180710_od037-R-AM1-P-M3B_ort4_v1.bsp \
		"${DISTDIR}"/orx_171006_190608_180710_od037-R-AM1-P-M3B_ort4_v1.bsp.lbl \
		"${DISTDIR}"/orx_171006_231024_171005_refod027_v1.bsp \
		"${DISTDIR}"/orx_171006_231024_171005_refod027_v1.bsp.lbl \
		"${DISTDIR}"/orx_180301_181203_180914_od043-C-AM1C1-F-AM4_v1.bsp \
		"${DISTDIR}"/orx_180301_181203_180914_od043-C-AM1C1-F-AM4_v1.bsp.lbl \
		"${DISTDIR}"/orx_180301_181203_180914_od043-N-AM1-P-AM4_v1.bsp \
		"${DISTDIR}"/orx_180301_181203_180914_od043-N-AM1-P-AM4_v1.bsp.lbl \
		"${DISTDIR}"/orx_180301_181203_180921_od044-N-AM1-F-AM4_v1.bsp \
		"${DISTDIR}"/orx_180301_181203_180921_od044-N-AM1-F-AM4_v1.bsp.lbl \
		"${DISTDIR}"/orx_180301_200101_180711_od037-R-AM1-P-M17B_v1.bsp \
		"${DISTDIR}"/orx_180301_200101_180711_od037-R-AM1-P-M17B_v1.bsp.lbl \
		"${DISTDIR}"/orx_180301_200101_180711_od037-R-AM1-P-M17B_v2.bsp \
		"${DISTDIR}"/orx_180301_200101_180711_od037-R-AM1-P-M17B_v2.bsp.lbl \
		"${DISTDIR}"/orx_180801_181203_181001_od045-N-AM2-P-AM4_v1.bsp \
		"${DISTDIR}"/orx_180801_181203_181001_od045-N-AM2-P-AM4_v1.bsp.lbl \
		"${DISTDIR}"/orx_180801_181203_181003_od046-N-AM2-P-AM4_v1.bsp \
		"${DISTDIR}"/orx_180801_181203_181003_od046-N-AM2-P-AM4_v1.bsp.lbl \
		"${DISTDIR}"/orx_180801_181203_181008_od047-N-AM2-F-AM4_v1.bsp \
		"${DISTDIR}"/orx_180801_181203_181008_od047-N-AM2-F-AM4_v1.bsp.lbl \
		"${DISTDIR}"/orx_180801_181203_181016_od049-N-AM3-P-AM4_v1.bsp \
		"${DISTDIR}"/orx_180801_181203_181016_od049-N-AM3-P-AM4_v1.bsp.lbl \
		"${DISTDIR}"/orx_180801_181203_181017_od050-N-AM3-P-AM4_v1.bsp \
		"${DISTDIR}"/orx_180801_181203_181017_od050-N-AM3-P-AM4_v1.bsp.lbl \
		"${DISTDIR}"/orx_180801_181203_181019_od051-N-AM3-P-AM4_v1.bsp \
		"${DISTDIR}"/orx_180801_181203_181019_od051-N-AM3-P-AM4_v1.bsp.lbl \
		"${DISTDIR}"/orx_180801_181203_181022_od052-N-AM3-F-AM4_v1.bsp \
		"${DISTDIR}"/orx_180801_181203_181022_od052-N-AM3-F-AM4_v1.bsp.lbl \
		"${DISTDIR}"/orx_180801_181203_181024_od053-N-AM3-F-AM4_v1.bsp \
		"${DISTDIR}"/orx_180801_181203_181024_od053-N-AM3-F-AM4_v1.bsp.lbl \
		"${DISTDIR}"/orx_180801_181203_181030_od055-N-AM3A-P-AM4_v1.bsp \
		"${DISTDIR}"/orx_180801_181203_181030_od055-N-AM3A-P-AM4_v1.bsp.lbl \
		"${DISTDIR}"/orx_180801_181203_181031_od056-N-AM3A-F-AM4_v1.bsp \
		"${DISTDIR}"/orx_180801_181203_181031_od056-N-AM3A-F-AM4_v1.bsp.lbl \
		"${DISTDIR}"/orx_180801_181203_181102_od057-N-AM3A-F-AM4_v1.bsp \
		"${DISTDIR}"/orx_180801_181203_181102_od057-N-AM3A-F-AM4_v1.bsp.lbl \
		"${DISTDIR}"/orx_180801_181203_181107_od059-N-AM4-F_v1.bsp \
		"${DISTDIR}"/orx_180801_181203_181107_od059-N-AM4-F_v1.bsp.lbl \
		"${DISTDIR}"/orx_180801_181203_181109_od060-N-AM4-F_v1.bsp \
		"${DISTDIR}"/orx_180801_181203_181109_od060-N-AM4-F_v1.bsp.lbl \
		"${DISTDIR}"/orx_180801_181217_181003_od046-C-AM2C1-F-AM4_v1.bsp \
		"${DISTDIR}"/orx_180801_181217_181003_od046-C-AM2C1-F-AM4_v1.bsp.lbl \
		"${DISTDIR}"/orx_180801_181219_181114_od061-N-M0P-P-VC1_v1.bsp \
		"${DISTDIR}"/orx_180801_181219_181114_od061-N-M0P-P-VC1_v1.bsp.lbl \
		"${DISTDIR}"/orx_180801_181219_181116_od062-N-M0P-P-VC1_v1.bsp \
		"${DISTDIR}"/orx_180801_181219_181116_od062-N-M0P-P-VC1_v1.bsp.lbl \
		"${DISTDIR}"/orx_180801_181219_181120_od063-N-M0P-P-VC1_v1.bsp \
		"${DISTDIR}"/orx_180801_181219_181120_od063-N-M0P-P-VC1_v1.bsp.lbl \
		"${DISTDIR}"/orx_180801_181219_181123_od064-N-M0P-P-VC1_v1.bsp \
		"${DISTDIR}"/orx_180801_181219_181123_od064-N-M0P-P-VC1_v1.bsp.lbl \
		"${DISTDIR}"/orx_180801_181219_181125_od065-N-M0P-P-VC1_v1.bsp \
		"${DISTDIR}"/orx_180801_181219_181125_od065-N-M0P-P-VC1_v1.bsp.lbl \
		"${DISTDIR}"/orx_180801_181219_181128_od066-N-M0P-L-VC1_v1.bsp \
		"${DISTDIR}"/orx_180801_181219_181128_od066-N-M0P-L-VC1_v1.bsp.lbl \
		"${DISTDIR}"/orx_180801_181219_181130_od067-N-M1P-P-VC1_v1.bsp \
		"${DISTDIR}"/orx_180801_181219_181130_od067-N-M1P-P-VC1_v1.bsp.lbl \
		"${DISTDIR}"/orx_180801_181219_181202_od068-N-M1P-P-VC1_v1.bsp \
		"${DISTDIR}"/orx_180801_181219_181202_od068-N-M1P-P-VC1_v1.bsp.lbl \
		"${DISTDIR}"/orx_180801_181219_181203_od069-N-M2P-P-VC1_v1.bsp \
		"${DISTDIR}"/orx_180801_181219_181203_od069-N-M2P-P-VC1_v1.bsp.lbl \
		"${DISTDIR}"/orx_180801_181229_181204_od070-N-M2P-F-M1A_v1.bsp \
		"${DISTDIR}"/orx_180801_181229_181204_od070-N-M2P-F-M1A_v1.bsp.lbl \
		"${DISTDIR}"/orx_180801_181229_181206_od071-N-M3P-L-M1A_v1.bsp \
		"${DISTDIR}"/orx_180801_181229_181206_od071-N-M3P-L-M1A_v1.bsp.lbl \
		"${DISTDIR}"/orx_180801_181229_181208_od072-N-M4P-L-M1A_v1.bsp \
		"${DISTDIR}"/orx_180801_181229_181208_od072-N-M4P-L-M1A_v1.bsp.lbl \
		"${DISTDIR}"/orx_180801_190302_181114_od061-R-M0P-P-M0D_v1.bsp \
		"${DISTDIR}"/orx_180801_190302_181114_od061-R-M0P-P-M0D_v1.bsp.lbl \
		"${DISTDIR}"/orx_180801_190302_181210_od073-N-M5P-L-M0D_v1.bsp \
		"${DISTDIR}"/orx_180801_190302_181210_od073-N-M5P-L-M0D_v1.bsp.lbl \
		"${DISTDIR}"/orx_180801_190302_181210_od073-R-M5P-L-M0D_v1.bsp \
		"${DISTDIR}"/orx_180801_190302_181210_od073-R-M5P-L-M0D_v1.bsp.lbl \
		"${DISTDIR}"/orx_180801_190302_181212_od074-N-M6P-L-M0D_v1.bsp \
		"${DISTDIR}"/orx_180801_190302_181212_od074-N-M6P-L-M0D_v1.bsp.lbl \
		"${DISTDIR}"/orx_180801_190302_181214_od075-N-M7P-L-M0D_v1.bsp \
		"${DISTDIR}"/orx_180801_190302_181214_od075-N-M7P-L-M0D_v1.bsp.lbl \
		"${DISTDIR}"/orx_180801_190302_181218_od077-N-M1A-L-M0D_v1.bsp \
		"${DISTDIR}"/orx_180801_190302_181218_od077-N-M1A-L-M0D_v1.bsp.lbl \
		"${DISTDIR}"/orx_181108_181218_181123_od066-N-M0P-P-M7P_ort4_v1.bsp \
		"${DISTDIR}"/orx_181108_181218_181123_od066-N-M0P-P-M7P_ort4_v1.bsp.lbl \
		"${DISTDIR}"/orx_181108_181218_181128_od068-N-M0P-L-M7P_ort4_v1.bsp \
		"${DISTDIR}"/orx_181108_181218_181128_od068-N-M0P-L-M7P_ort4_v1.bsp.lbl \
		"${DISTDIR}"/orx_181108_181218_181130_od069-N-M1P-P-M7P_ort4_v1.bsp \
		"${DISTDIR}"/orx_181108_181218_181130_od069-N-M1P-P-M7P_ort4_v1.bsp.lbl \
		"${DISTDIR}"/orx_181108_181218_181202_od070-N-M1P-L-M7P_ort4_v1.bsp \
		"${DISTDIR}"/orx_181108_181218_181202_od070-N-M1P-L-M7P_ort4_v1.bsp.lbl \
		"${DISTDIR}"/orx_181108_190228_181114_od062-N-M0P-P-M3A_ort4_v1.bsp \
		"${DISTDIR}"/orx_181108_190228_181114_od062-N-M0P-P-M3A_ort4_v1.bsp.lbl \
		"${DISTDIR}"/orx_181108_190228_181114_od062-R-M0P-P-M3A_ort4_v1.bsp \
		"${DISTDIR}"/orx_181108_190228_181114_od062-R-M0P-P-M3A_ort4_v1.bsp.lbl \
		"${DISTDIR}"/orx_181108_190228_181114_od062_N-M0P-P-M3A_ort4_v1.bsp \
		"${DISTDIR}"/orx_181108_190228_181114_od062_N-M0P-P-M3A_ort4_v1.bsp.lbl \
		"${DISTDIR}"/orx_181108_190228_181114_od062_R-M0P-P-M3A_ort4_v1.bsp \
		"${DISTDIR}"/orx_181108_190228_181114_od062_R-M0P-P-M3A_ort4_v1.bsp.lbl \
		"${DISTDIR}"/orx_181203_190302_181220_od078-R-M2A-P-M0D_v1.bsp \
		"${DISTDIR}"/orx_181203_190302_181220_od078-R-M2A-P-M0D_v1.bsp.lbl \
		"${DISTDIR}"/orx_181203_190302_181221_od079-N-M2A-P-M0D_v1.bsp \
		"${DISTDIR}"/orx_181203_190302_181221_od079-N-M2A-P-M0D_v1.bsp.lbl \
		"${DISTDIR}"/orx_181203_190302_181226_od080-N-M2A-P-M0D_v1.bsp \
		"${DISTDIR}"/orx_181203_190302_181226_od080-N-M2A-P-M0D_v1.bsp.lbl \
		"${DISTDIR}"/orx_181203_190302_181228_od081-N-M2A-L-M0D_v1.bsp \
		"${DISTDIR}"/orx_181203_190302_181228_od081-N-M2A-L-M0D_v1.bsp.lbl \
		"${DISTDIR}"/orx_181203_190302_181230_od082-N-M3A-L-M0D_v1.bsp \
		"${DISTDIR}"/orx_181203_190302_181230_od082-N-M3A-L-M0D_v1.bsp.lbl \
		"${DISTDIR}"/orx_181203_190302_190101_od083-N-M0D-P_v1.bsp \
		"${DISTDIR}"/orx_181203_190302_190101_od083-N-M0D-P_v1.bsp.lbl \
		"${DISTDIR}"/orx_181203_190302_190104_od085-N-M0D-P_v1.bsp \
		"${DISTDIR}"/orx_181203_190302_190104_od085-N-M0D-P_v1.bsp.lbl \
		"${DISTDIR}"/orx_201020_210524_210103_od297-N-PTO1-F_v1.bsp \
		"${DISTDIR}"/orx_201020_210524_210103_od297-N-PTO1-F_v1.bsp.lbl \
		"${DISTDIR}"/orx_201020_210601_201109_od295-R_v1.bsp \
		"${DISTDIR}"/orx_201020_210601_201109_od295-R_v1.bsp.lbl \
		"${DISTDIR}"/orx_210101_210524_201213_od296-R-PTO1-P_v1.bsp \
		"${DISTDIR}"/orx_210101_210524_201213_od296-R-PTO1-P_v1.bsp.lbl \
		"${DISTDIR}"/orx_210101_210525_210103_od297-R-PTO1-F-PTO5_v1.bsp \
		"${DISTDIR}"/orx_210101_210525_210103_od297-R-PTO1-F-PTO5_v1.bsp.lbl \
		"${DISTDIR}"/orx_210103_210525_210103_od297-R-PTO1-F-PTO5_v2.bsp \
		"${DISTDIR}"/orx_210103_210525_210103_od297-R-PTO1-F-PTO5_v2.bsp.lbl \
		"${DISTDIR}"/orx_210115_210601_210412_od309-N-ADM-P_v1.bsp \
		"${DISTDIR}"/orx_210115_210601_210412_od309-N-ADM-P_v1.bsp.lbl \
		"${DISTDIR}"/orx_210115_210701_210426_od310-N-ADM-P_v1.bsp \
		"${DISTDIR}"/orx_210115_210701_210426_od310-N-ADM-P_v1.bsp.lbl \
		"${DISTDIR}"/orx_210408_210701_210503_od311-N-ADM-F_v1.bsp \
		"${DISTDIR}"/orx_210408_210701_210503_od311-N-ADM-F_v1.bsp.lbl \
		"${DISTDIR}"/orx_210408_210701_210512_od312-N-ADMA-P_v1.bsp \
		"${DISTDIR}"/orx_210408_210701_210512_od312-N-ADMA-P_v1.bsp.lbl \
		"${DISTDIR}"/orx_210408_210701_210517_od313-N-ADMA-F_v1.bsp \
		"${DISTDIR}"/orx_210408_210701_210517_od313-N-ADMA-F_v1.bsp.lbl \
		"${DISTDIR}"/orx_210424_240801_210526_od314-R-ADMB-P-DB1_v1.bsp \
		"${DISTDIR}"/orx_210424_240801_210526_od314-R-ADMB-P-DB1_v1.bsp.lbl \
		"${DISTDIR}"/orx_210509_231025_210119_od298-R-ADM1-P-DB1_v1.bsp \
		"${DISTDIR}"/orx_210509_231025_210119_od298-R-ADM1-P-DB1_v1.bsp.lbl \
		"${DISTDIR}"/orx_211101_231025_220519_od326-N-C22L1-F-TCM9_v1.bsp \
		"${DISTDIR}"/orx_211101_231025_220519_od326-N-C22L1-F-TCM9_v1.bsp.lbl \
		"${DISTDIR}"/orx_220401_231001_220912_od335-N-TCM9-F_v1.bsp \
		"${DISTDIR}"/orx_220401_231001_220912_od335-N-TCM9-F_v1.bsp.lbl \
		"${DISTDIR}"/orx_220401_231025_220825_od333-N-TCM9-P_v1.bsp \
		"${DISTDIR}"/orx_220401_231025_220825_od333-N-TCM9-P_v1.bsp.lbl \
		"${DISTDIR}"/orx_220401_240801_220825_od333-R-TCM9-P-DB1_v1.bsp \
		"${DISTDIR}"/orx_220401_240801_220825_od333-R-TCM9-P-DB1_v1.bsp.lbl \
		"${DISTDIR}"/orx_220922_260101_230216_od348-R-TCM10-P-DSM3_v1.bsp \
		"${DISTDIR}"/orx_220922_260101_230216_od348-R-TCM10-P-DSM3_v1.bsp.lbl \
		"${DISTDIR}"/orx_220922_260101_230216_od348-R-TCM10-P-DSM3_v2.bsp \
		"${DISTDIR}"/orx_220922_260101_230216_od348-R-TCM10-P-DSM3_v2.bsp.lbl \
		"${DISTDIR}"/orx_230101_231101_230413_od352-N-TCM10-F-TCM13A_v1.bsp \
		"${DISTDIR}"/orx_230101_231101_230413_od352-N-TCM10-F-TCM13A_v1.bsp.lbl \
		"${DISTDIR}"/orx_230101_231101_230413_od352-N-TCM10-F-TCM13B_v1.bsp \
		"${DISTDIR}"/orx_230101_231101_230413_od352-N-TCM10-F-TCM13B_v1.bsp.lbl \
		"${DISTDIR}"/orx_230101_231101_230413_od352-N-TCM10-F-TCM13C_v1.bsp \
		"${DISTDIR}"/orx_230101_231101_230413_od352-N-TCM10-F-TCM13C_v1.bsp.lbl \
		"${DISTDIR}"/orx_230117_231001_230710_od359-C-TCM10A-P_v1.bsp \
		"${DISTDIR}"/orx_230117_231001_230710_od359-C-TCM10A-P_v1.bsp.lbl \
		"${DISTDIR}"/orx_230117_231001_230710_od359-N-TCM10-P_v1.bsp \
		"${DISTDIR}"/orx_230117_231001_230710_od359-N-TCM10-P_v1.bsp.lbl \
		"${DISTDIR}"/orx_230117_231001_230717_od360-C-TCM10A-F_v1.bsp \
		"${DISTDIR}"/orx_230117_231001_230717_od360-C-TCM10A-F_v1.bsp.lbl \
		"${DISTDIR}"/orx_230117_231001_230717_od360-N-TCM10-F_v1.bsp \
		"${DISTDIR}"/orx_230117_231001_230717_od360-N-TCM10-F_v1.bsp.lbl \
		"${DISTDIR}"/orx_230117_231101_230828_od365-N-TCM11-P-DB1_v1.bsp \
		"${DISTDIR}"/orx_230117_231101_230828_od365-N-TCM11-P-DB1_v1.bsp.lbl \
		"${DISTDIR}"/orx_230117_231101_230908_od367-N-TCM11-F-DB1_v1.bsp \
		"${DISTDIR}"/orx_230117_231101_230908_od367-N-TCM11-F-DB1_v1.bsp.lbl \
		"${DISTDIR}"/orx_230117_231101_230911_od368-N-TCM12-P-DB1_v1.bsp \
		"${DISTDIR}"/orx_230117_231101_230911_od368-N-TCM12-P-DB1_v1.bsp.lbl \
		"${DISTDIR}"/orx_230117_251001_230710_od359-R-TCM10-P-DB1_v1.bsp \
		"${DISTDIR}"/orx_230117_251001_230710_od359-R-TCM10-P-DB1_v1.bsp.lbl \
		"${DISTDIR}"/orx_230117_251001_230717_od360-R-TCM10-F-DB1_v1.bsp \
		"${DISTDIR}"/orx_230117_251001_230717_od360-R-TCM10-F-DB1_v1.bsp.lbl \
		"${DISTDIR}"/orx_230601_231001_230924_od005-T-DB1-F_ort9_v1.bsp \
		"${DISTDIR}"/orx_230601_231001_230924_od005-T-DB1-F_ort9_v1.bsp.lbl \
		"${DISTDIR}"/orx_230601_231101_230921_od001-T-TCM13-F-DB1_ort9_v1.bsp \
		"${DISTDIR}"/orx_230601_231101_230921_od001-T-TCM13-F-DB1_ort9_v1.bsp.lbl \
		"${DISTDIR}"/orx_230809_231101_230915_od372-N-TCM12-F-DB1_v1.bsp \
		"${DISTDIR}"/orx_230809_231101_230915_od372-N-TCM12-F-DB1_v1.bsp.lbl \
		"${DISTDIR}"/orx_230922_251001_230622_od357-N-TCM10-P-DB1_v1.bsp \
		"${DISTDIR}"/orx_230922_251001_230622_od357-N-TCM10-P-DB1_v1.bsp.lbl \
		"${DISTDIR}"/orx_230924_251025_231010_od384-N-TCM14-P_v1.bsp \
		"${DISTDIR}"/orx_230924_251025_231010_od384-N-TCM14-P_v1.bsp.lbl \
		"${DISTDIR}"/orx_230924_251025_231016_od385-N-TCM14-F_v1.bsp \
		"${DISTDIR}"/orx_230924_251025_231016_od385-N-TCM14-F_v1.bsp.lbl \
		"${DISTDIR}"/orx_struct_v02.bsp \
		"${DISTDIR}"/orx_struct_v02.bsp.lbl \
		"${DISTDIR}"/orx_struct_v03.bsp \
		"${DISTDIR}"/orx_struct_v03.bsp.lbl \
		"${DISTDIR}"/orx_struct_v04.bsp \
		"${DISTDIR}"/orx_struct_v04.bsp.lbl \
		"${DISTDIR}"/sb-101955-103.bsp \
		"${DISTDIR}"/sb-101955-103.bsp.lbl \
		"${DISTDIR}"/sb-101955-118.bsp \
		"${DISTDIR}"/sb-101955-118.bsp.lbl \
		"${DISTDIR}"/sb-101955-76.bsp \
		"${DISTDIR}"/sb-101955-76.bsp.lbl \
		"${DISTDIR}"/sb-99942-218.bsp \
		"${DISTDIR}"/sb-99942-218.bsp.lbl \
		"${DISTDIR}"/sb-99942-220.bsp \
		"${DISTDIR}"/sb-99942-220.bsp.lbl \
		"${DISTDIR}"/spk_orx_160908_231024_pgaa2_day06m60_v3.bsp \
		"${DISTDIR}"/spk_orx_160908_231024_pgaa2_day06m60_v3.bsp.lbl \
		"${DISTDIR}"/ORX_SCLKSCET.00000.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00001.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00002.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00003.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00004.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00005.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00006.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00007.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00008.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00009.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00010.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00011.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00012.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00013.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00014.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00015.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00016.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00017.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00018.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00019.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00020.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00021.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00022.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00023.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00024.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00025.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00026.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00027.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00028.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00029.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00030.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00031.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00032.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00033.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00034.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00035.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00036.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00037.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00038.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00039.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00040.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00041.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00042.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00043.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00044.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00045.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00046.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00047.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00048.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00049.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00050.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00051.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00052.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00053.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00054.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00055.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00056.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00057.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00058.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00059.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00060.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00061.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00062.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00063.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00064.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00065.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00066.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00067.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00068.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00069.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00070.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00071.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00072.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00074.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00075.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00076.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00077.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00078.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00079.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00080.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00081.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00082.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00083.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00084.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00085.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00086.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00087.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00088.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00089.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00090.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00091.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00092.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00093.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00094.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00095.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00096.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00097.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00098.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00099.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00100.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00101.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00102.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00103.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00104.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00105.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00106.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00107.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00108.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00109.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00110.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00111.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00112.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00113.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00114.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00115.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00116.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00117.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00118.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00119.tsc \
		"${DISTDIR}"/ORX_SCLKSCET.00120.tsc \
		"${DISTDIR}"/apophis_v01.tpc \
		"${DISTDIR}"/bennu_v10.tpc \
		"${DISTDIR}"/bennu_v11.tpc \
		"${DISTDIR}"/bennu_v12.tpc \
		"${DISTDIR}"/bennu_v13.tpc \
		"${DISTDIR}"/bennu_v14.tpc \
		"${DISTDIR}"/bennu_v15.tpc \
		"${DISTDIR}"/bennu_v16.tpc \
		"${DISTDIR}"/bennu_v17.tpc \
		"${DISTDIR}"/orx_lidar_v00.ti \
		"${DISTDIR}"/orx_navcam_v01.ti \
		"${DISTDIR}"/orx_navcam_v02.ti \
		"${DISTDIR}"/orx_ocams_v04.ti \
		"${DISTDIR}"/orx_ocams_v05.ti \
		"${DISTDIR}"/orx_ocams_v06.ti \
		"${DISTDIR}"/orx_ocams_v07.ti \
		"${DISTDIR}"/orx_ola_v00.ti \
		"${DISTDIR}"/orx_ola_v01.ti \
		"${DISTDIR}"/orx_otes_v00.ti \
		"${DISTDIR}"/orx_ovirs_v00.ti \
		"${DISTDIR}"/orx_rexis_v00.ti \
		"${DISTDIR}"/orx_rexis_v01.ti \
		"${DISTDIR}"/orx_stowcam_v00.ti \
		"${DISTDIR}"/orx_stowcam_v01.ti \
		"${DISTDIR}"/orx_struct_v00.ti \
		"${DISTDIR}"/orx_shape_v01.tf \
		"${DISTDIR}"/orx_shape_v02.tf \
		"${DISTDIR}"/orx_shape_v04.tf \
		"${DISTDIR}"/orx_v03.tf \
		"${DISTDIR}"/orx_v04.tf \
		"${DISTDIR}"/orx_v05.tf \
		"${DISTDIR}"/orx_v06.tf \
		"${DISTDIR}"/orx_v07.tf \
		"${DISTDIR}"/orx_v08.tf \
		"${DISTDIR}"/orx_v09.tf \
		"${DISTDIR}"/orx_v10.tf \
		"${DISTDIR}"/orx_v11.tf \
		"${DISTDIR}"/orx_v12.tf \
		"${DISTDIR}"/orx_v13.tf \
		"${DISTDIR}"/orx_v14.tf \
		"${DISTDIR}"/orx_v15.tf \
		"${DISTDIR}"/apophis_g_25000mm_rad_obj_0000n00000_v001.bds \
		"${DISTDIR}"/bennu_g_00400mm_alt_ptm_0000n00000_v021.bds \
		"${DISTDIR}"/bennu_g_00880mm_alt_obj_0000n00000_v020.bds \
		"${DISTDIR}"/bennu_g_00880mm_alt_obj_0000n00000_v021.bds \
		"${DISTDIR}"/bennu_g_01680mm_alt_obj_0000n00000_v021.bds \
		"${DISTDIR}"/bennu_g_03170mm_spc_obj_0000n00000_v020.bds \
		"${DISTDIR}"/bennu_g_03250mm_alt_obj_0000n00000_v020.bds \
		"${DISTDIR}"/bennu_g_03250mm_alt_obj_0000n00000_v021.bds \
		"${DISTDIR}"/bennu_g_06370mm_alt_obj_0000n00000_v021.bds \
		"${DISTDIR}"/bennu_g_12600mm_alt_obj_0000n00000_v021.bds \
		"${DISTDIR}"/bennu_l_00050mm_alt_dtm_1148n05547_v021.bds \
		"${DISTDIR}"/bennu_l_00050mm_alt_dtm_1162n08863_v020.bds \
		"${DISTDIR}"/bennu_l_00050mm_alt_dtm_1162n08863_v021.bds \
		"${DISTDIR}"/bennu_l_00050mm_alt_dtm_1283n05672_v020.bds \
		"${DISTDIR}"/bennu_l_00050mm_alt_dtm_4701s32145_v021.bds \
		"${DISTDIR}"/bennu_l_00050mm_alt_dtm_5094s33170_v020.bds \
		"${DISTDIR}"/bennu_l_00050mm_alt_dtm_5595n04217_v020.bds \
		"${DISTDIR}"/bennu_l_00050mm_alt_dtm_5595n04217_v021.bds \
		"${DISTDIR}"/bennu_l_00050mm_alt_ptm_1148n05547_v021.bds \
		"${DISTDIR}"/bennu_l_00050mm_alt_ptm_1162n08863_v021.bds \
		"${DISTDIR}"/bennu_l_00050mm_alt_ptm_4701s32145_v021.bds \
		"${DISTDIR}"/bennu_l_00050mm_alt_ptm_5595n04217_v021.bds
}
