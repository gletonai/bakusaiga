# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="JPL NAIF SPICE Europa Clipper launch, flyby and Jupiter-arrival windows"
HOMEPAGE="https://naif.jpl.nasa.gov/naif/data.html"
SRC_URI="
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/21F31_MEGA_L241010_A300411_LP01_V4_postLaunch_scpse.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/21F31_MEGA_L241010_A300411_LP01_V4_postLaunch_scpse.cmt
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/21F31_MEGA_L241010_A300411_LP01_V5_pad_scpse.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/21F31_MEGA_L241010_A300411_LP01_V5_pad_scpse.cmt
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/21F31_MEGA_L241010_A300411_LP01_V6_pad_scpse.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/21F31_MEGA_L241010_A300411_LP01_V6_pad_scpse.cmt
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/clipper_stations_v01.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/clipper_stations_v01.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/clipper_struct_v03.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/clipper_struct_v03.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/estrack_v04.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/estrack_v04.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/estrack_v07.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/ref_trj_241014_310207_21F31_MEGA_L241014_A300411_LP05_V7_scpse.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/ref_trj_241014_310207_21F31_MEGA_L241014_A300411_LP05_V7_scpse.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/ref_trj_241014_340903_21F31_MEGA_L241014_A300411_LP05_V7_scpse.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/ref_trj_241014_340903_21F31_MEGA_L241014_A300411_LP05_V7_scpse.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/trj_241014-241103-dco2410142047-postLaunch-OD001-v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/trj_241014-241103-dco2410142047-postLaunch-OD001-v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/trj_241018-250101-dco2410261931-TCM1-PRELIM-v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/trj_241018-250101-dco2410261931-TCM1-PRELIM-v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/trj_241018-250130-dco2411082133-cruise002-final-OD018-v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/trj_241018-250130-dco2411082133-cruise002-final-OD018-v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/trj_241123-250315-dco2412031638-cruise003-final-OD020-v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/trj_241123-250315-dco2412031638-cruise003-final-OD020-v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/trj_241204-250311-dco2501031729-MGATRG-OD029-v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/trj_241204-250311-dco2501031729-MGATRG-OD029-v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/trj_241204-250311-dco2501221611-MGATRGa-PRELIM-OD034-v1-noburn.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/trj_241204-250311-dco2501221611-MGATRGa-PRELIM-OD034-v1-noburn.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/trj_241204-250311-dco2501221611-MGATRGa-PRELIM-OD034-v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/trj_241204-250311-dco2501221611-MGATRGa-PRELIM-OD034-v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/trj_241204-250503-dco2501151244-cruise004-final-OD032-v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/trj_241204-250503-dco2501151244-cruise004-final-OD032-v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/trj_250104-250311-dco2502060154-MGAAPR1-PRELIM-OD038-v1-noburn.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/trj_250104-250311-dco2502060154-MGAAPR1-PRELIM-OD038-v1-noburn.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/trj_250104-250311-dco2502060154-MGAAPR1-PRELIM-OD038-v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/trj_250104-250311-dco2502060154-MGAAPR1-PRELIM-OD038-v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/trj_250104-250311-dco2502082037-MGAAPR1-FINAL-OD039-v1-noburn.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/trj_250104-250311-dco2502082037-MGAAPR1-FINAL-OD039-v1-noburn.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/trj_250104-250311-dco2502082037-MGAAPR1-FINAL-OD039-v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/trj_250104-250311-dco2502082037-MGAAPR1-FINAL-OD039-v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/trj_250104-250401-dco2502191029-MFB-FINAL-PREDICT-OD041-v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/trj_250104-250401-dco2502191029-MFB-FINAL-PREDICT-OD041-v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/trj_250318-250611-dco2506022259-OVRO-test1-reconstruction-OD062-v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/trj_250318-250611-dco2506022259-OVRO-test1-reconstruction-OD062-v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/trj_250318-250611-dco2506112124-OVRO-all-tests-reconstruction-OD063-v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/trj_250318-250611-dco2506112124-OVRO-all-tests-reconstruction-OD063-v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/trj_250318-250905-dco2505280203-cruise007-final-OD061-v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/trj_250318-250905-dco2505280203-cruise007-final-OD061-v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/trj_250318-251018-dco2506180204-cruise008-final-OD064-v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/trj_250318-251018-dco2506180204-cruise008-final-OD064-v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/trj_250318-260101-dco2507142059-EGATRG1-PRELIM-OD068-v1-noburn.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/trj_250318-260101-dco2507142059-EGATRG1-PRELIM-OD068-v1-noburn.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/trj_250318-260101-dco2507142059-EGATRG1-PRELIM-OD068-v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/trj_250318-260101-dco2507142059-EGATRG1-PRELIM-OD068-v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/trj_250515-250626-dco2507090443-cruise006-reconstruct-OD067-v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/trj_250515-250626-dco2507090443-cruise006-reconstruct-OD067-v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/trj_260401-261212-dco2608111039-cruise018-predict-OD090-v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/trj_260401-261212-dco2608111039-cruise018-predict-OD090-v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/trj_260401-261230-dco2607271444-EGATRG2-prelim-OD088-v1-noburn.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/trj_260401-261230-dco2607271444-EGATRG2-prelim-OD088-v1-noburn.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/trj_260401-261230-dco2607271444-EGATRG2-prelim-OD088-v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/trj_260401-261230-dco2607271444-EGATRG2-prelim-OD088-v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/trj_260401-261230-dco2607291439-EGATRG2-FINAL-OD089-v1-noburn.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/trj_260401-261230-dco2607291439-EGATRG2-FINAL-OD089-v1-noburn.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/trj_260401-261230-dco2607291439-EGATRG2-FINAL-OD089-v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/trj_260401-261230-dco2607291439-EGATRG2-FINAL-OD089-v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/trj_260808-261230-dco2610050829-EGACOLA-FINAL-OD093-v1-noburn.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/trj_260808-261230-dco2610050829-EGACOLA-FINAL-OD093-v1-noburn.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/trj_260808-261230-dco2610050829-EGACOLA0-FINAL-OD093-v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/trj_260808-261230-dco2610050829-EGACOLA0-FINAL-OD093-v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/trj_260808-261230-dco2610050829-EGACOLA180-FINAL-OD093-v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/trj_260808-261230-dco2610050829-EGACOLA180-FINAL-OD093-v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/trj_260808-261231-dco2611161534-EGAAPR1-PRELIM-OD096-v1-noburn.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/trj_260808-261231-dco2611161534-EGAAPR1-PRELIM-OD096-v1-noburn.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/trj_260808-261231-dco2611161534-EGAAPR1-PRELIM-OD096-v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/trj_260808-261231-dco2611161534-EGAAPR1-PRELIM-OD096-v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/trj_260808-261231-dco2611170629-EGAAPR1-FINAL-OD097-v1-noburn.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/trj_260808-261231-dco2611170629-EGAAPR1-FINAL-OD097-v1-noburn.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/trj_260808-261231-dco2611170629-EGAAPR1-FINAL-OD097-v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/trj_260808-261231-dco2611170629-EGAAPR1-FINAL-OD097-v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/trj_260808-270101-dco2612011602-EFB-FINAL-PREDICT-OD099-v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/trj_260808-270101-dco2612011602-EFB-FINAL-PREDICT-OD099-v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/trj_260808-270123-dco2609230549-cruise019-predict-OD092-v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/trj_260808-270123-dco2609230549-cruise019-predict-OD092-v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/trj_261001-261112-dco2611191008-cruise018-reconstruct-OD098-v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/trj_261001-261112-dco2611191008-cruise018-reconstruct-OD098-v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/trj_cruise003-OD020-v1-TEST-CANCEL-TCM2.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/trj_cruise003-OD020-v1-TEST-CANCEL-TCM2.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/13-F7_scpse_ICEE.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/13-F7_scpse_ICEE.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/15F09_EVEE_L220602_A300115_V1_scpse.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/15F10_DIR_L220614_A250305_V1_scpse.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/17F12_DIR_L220604_A241223_V2_scpse.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241010_A300411_LP01_V7_PAD_to_G1_for-STB.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241010_A300411_LP01_V7_PAD_to_G1_for-STB.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241010_A300411_LP01_V7_PAD_to_G1_scpse_for-STB.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241010_A300411_LP01_V7_PAD_to_G1_scpse_for-STB.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241011_A300411_LP02_V7_PAD_to_G1_for-STB.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241011_A300411_LP02_V7_PAD_to_G1_for-STB.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241011_A300411_LP02_V7_PAD_to_G1_scpse_for-STB.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241011_A300411_LP02_V7_PAD_to_G1_scpse_for-STB.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241012_A300411_LP03_V7_PAD_to_G1_for-STB.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241012_A300411_LP03_V7_PAD_to_G1_for-STB.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241012_A300411_LP03_V7_PAD_to_G1_scpse_for-STB.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241012_A300411_LP03_V7_PAD_to_G1_scpse_for-STB.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241013_A300411_LP04_V7_PAD_to_G1_for-STB.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241013_A300411_LP04_V7_PAD_to_G1_for-STB.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241013_A300411_LP04_V7_PAD_to_G1_scpse_for-STB.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241013_A300411_LP04_V7_PAD_to_G1_scpse_for-STB.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241015_A300411_LP06_V7_PAD_to_G1_for-STB.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241015_A300411_LP06_V7_PAD_to_G1_for-STB.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241015_A300411_LP06_V7_PAD_to_G1_scpse_for-STB.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241015_A300411_LP06_V7_PAD_to_G1_scpse_for-STB.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241016_A300411_LP07_V7_PAD_to_G1_for-STB.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241016_A300411_LP07_V7_PAD_to_G1_for-STB.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241016_A300411_LP07_V7_PAD_to_G1_scpse_for-STB.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241016_A300411_LP07_V7_PAD_to_G1_scpse_for-STB.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241017_A300411_LP08_V7_PAD_to_G1_for-STB.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241017_A300411_LP08_V7_PAD_to_G1_for-STB.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241017_A300411_LP08_V7_PAD_to_G1_scpse_for-STB.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241017_A300411_LP08_V7_PAD_to_G1_scpse_for-STB.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241018_A300411_LP09_V7_PAD_to_G1_for-STB.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241018_A300411_LP09_V7_PAD_to_G1_for-STB.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241018_A300411_LP09_V7_PAD_to_G1_scpse_for-STB.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241018_A300411_LP09_V7_PAD_to_G1_scpse_for-STB.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241019_A300411_LP10_V7_PAD_to_G1_for-STB.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241019_A300411_LP10_V7_PAD_to_G1_for-STB.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241019_A300411_LP10_V7_PAD_to_G1_scpse_for-STB.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241019_A300411_LP10_V7_PAD_to_G1_scpse_for-STB.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241020_A300411_LP11_V7_PAD_to_G1_for-STB.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241020_A300411_LP11_V7_PAD_to_G1_for-STB.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241020_A300411_LP11_V7_PAD_to_G1_scpse_for-STB.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241020_A300411_LP11_V7_PAD_to_G1_scpse_for-STB.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241021_A300411_LP12_V7_PAD_to_G1_for-STB.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241021_A300411_LP12_V7_PAD_to_G1_for-STB.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241021_A300411_LP12_V7_PAD_to_G1_scpse_for-STB.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241021_A300411_LP12_V7_PAD_to_G1_scpse_for-STB.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241022_A300411_LP13_V7_PAD_to_G1_for-STB.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241022_A300411_LP13_V7_PAD_to_G1_for-STB.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241022_A300411_LP13_V7_PAD_to_G1_scpse_for-STB.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241022_A300411_LP13_V7_PAD_to_G1_scpse_for-STB.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241023_A300411_LP14_V7_PAD_to_G1_for-STB.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241023_A300411_LP14_V7_PAD_to_G1_for-STB.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241023_A300411_LP14_V7_PAD_to_G1_scpse_for-STB.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241023_A300411_LP14_V7_PAD_to_G1_scpse_for-STB.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241024_A300411_LP15_V7_PAD_to_G1_for-STB.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241024_A300411_LP15_V7_PAD_to_G1_for-STB.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241024_A300411_LP15_V7_PAD_to_G1_scpse_for-STB.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241024_A300411_LP15_V7_PAD_to_G1_scpse_for-STB.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241025_A300411_LP16_V7_PAD_to_G1_for-STB.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241025_A300411_LP16_V7_PAD_to_G1_for-STB.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241025_A300411_LP16_V7_PAD_to_G1_scpse_for-STB.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241025_A300411_LP16_V7_PAD_to_G1_scpse_for-STB.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241026_A300411_LP17_V7_PAD_to_G1_for-STB.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241026_A300411_LP17_V7_PAD_to_G1_for-STB.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241026_A300411_LP17_V7_PAD_to_G1_scpse_for-STB.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241026_A300411_LP17_V7_PAD_to_G1_scpse_for-STB.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241027_A300411_LP18_V7_PAD_to_G1_for-STB.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241027_A300411_LP18_V7_PAD_to_G1_for-STB.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241027_A300411_LP18_V7_PAD_to_G1_scpse_for-STB.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241027_A300411_LP18_V7_PAD_to_G1_scpse_for-STB.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241028_A300411_LP19_V7_PAD_to_G1_for-STB.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241028_A300411_LP19_V7_PAD_to_G1_for-STB.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241028_A300411_LP19_V7_PAD_to_G1_scpse_for-STB.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241028_A300411_LP19_V7_PAD_to_G1_scpse_for-STB.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241029_A300411_LP20_V7_PAD_to_G1_for-STB.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241029_A300411_LP20_V7_PAD_to_G1_for-STB.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241029_A300411_LP20_V7_PAD_to_G1_scpse_for-STB.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241029_A300411_LP20_V7_PAD_to_G1_scpse_for-STB.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241030_A300411_LP21_V7_PAD_to_G1_for-STB.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241030_A300411_LP21_V7_PAD_to_G1_for-STB.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241030_A300411_LP21_V7_PAD_to_G1_scpse_for-STB.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241030_A300411_LP21_V7_PAD_to_G1_scpse_for-STB.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241031_A300411_LP22_V7_CONTINGENCY_PAD_to_G1_for-STB.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241031_A300411_LP22_V7_CONTINGENCY_PAD_to_G1_for-STB.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241031_A300411_LP22_V7_CONTINGENCY_PAD_to_G1_scpse_for-STB.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241031_A300411_LP22_V7_CONTINGENCY_PAD_to_G1_scpse_for-STB.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241101_A300411_LP23_V7_CONTINGENCY_PAD_to_G1_for-STB.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241101_A300411_LP23_V7_CONTINGENCY_PAD_to_G1_for-STB.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241101_A300411_LP23_V7_CONTINGENCY_PAD_to_G1_scpse_for-STB.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241101_A300411_LP23_V7_CONTINGENCY_PAD_to_G1_scpse_for-STB.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241102_A300411_LP24_V7_CONTINGENCY_PAD_to_G1_for-STB.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241102_A300411_LP24_V7_CONTINGENCY_PAD_to_G1_for-STB.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241102_A300411_LP24_V7_CONTINGENCY_PAD_to_G1_scpse_for-STB.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241102_A300411_LP24_V7_CONTINGENCY_PAD_to_G1_scpse_for-STB.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241103_A300411_LP25_V7_CONTINGENCY_PAD_to_G1_for-STB.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241103_A300411_LP25_V7_CONTINGENCY_PAD_to_G1_for-STB.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241103_A300411_LP25_V7_CONTINGENCY_PAD_to_G1_scpse_for-STB.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241103_A300411_LP25_V7_CONTINGENCY_PAD_to_G1_scpse_for-STB.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241104_A300411_LP26_V7_CONTINGENCY_PAD_to_G1_for-STB.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241104_A300411_LP26_V7_CONTINGENCY_PAD_to_G1_for-STB.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241104_A300411_LP26_V7_CONTINGENCY_PAD_to_G1_scpse_for-STB.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241104_A300411_LP26_V7_CONTINGENCY_PAD_to_G1_scpse_for-STB.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241105_A300411_LP27_V7_CONTINGENCY_PAD_to_G1_for-STB.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241105_A300411_LP27_V7_CONTINGENCY_PAD_to_G1_for-STB.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241105_A300411_LP27_V7_CONTINGENCY_PAD_to_G1_scpse_for-STB.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241105_A300411_LP27_V7_CONTINGENCY_PAD_to_G1_scpse_for-STB.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241106_A300411_LP28_V7_CONTINGENCY_PAD_to_G1_for-STB.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241106_A300411_LP28_V7_CONTINGENCY_PAD_to_G1_for-STB.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241106_A300411_LP28_V7_CONTINGENCY_PAD_to_G1_scpse_for-STB.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/21F31_MEGA_L241106_A300411_LP28_V7_CONTINGENCY_PAD_to_G1_scpse_for-STB.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/ref_trj_241010_340903_21F31_MEGA_L241010_A300411_LP01_V7_scpse.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/ref_trj_241010_340903_21F31_MEGA_L241010_A300411_LP01_V7_scpse.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/ref_trj_241011_310207_21F31_MEGA_L241011_A300411_LP02_V7_scpse.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/ref_trj_241011_310207_21F31_MEGA_L241011_A300411_LP02_V7_scpse.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/ref_trj_241012_310207_21F31_MEGA_L241012_A300411_LP03_V7_scpse.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/ref_trj_241012_310207_21F31_MEGA_L241012_A300411_LP03_V7_scpse.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/ref_trj_241013_310207_21F31_MEGA_L241013_A300411_LP04_V7_scpse.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/ref_trj_241013_310207_21F31_MEGA_L241013_A300411_LP04_V7_scpse.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/ref_trj_241015_310207_21F31_MEGA_L241015_A300411_LP06_V7_scpse.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/ref_trj_241015_310207_21F31_MEGA_L241015_A300411_LP06_V7_scpse.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/ref_trj_241015_310207_21F31_MEGA_L241015_A300411_LP06_V7_scpse_v2.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/ref_trj_241015_310207_21F31_MEGA_L241015_A300411_LP06_V7_scpse_v2.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/ref_trj_241016_310207_21F31_MEGA_L241016_A300411_LP07_V7_scpse.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/ref_trj_241016_310207_21F31_MEGA_L241016_A300411_LP07_V7_scpse.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/ref_trj_241016_310207_21F31_MEGA_L241016_A300411_LP07_V7_scpse_v2.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/ref_trj_241016_310207_21F31_MEGA_L241016_A300411_LP07_V7_scpse_v2.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/ref_trj_241017_310207_21F31_MEGA_L241017_A300411_LP08_V7_scpse.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/ref_trj_241017_310207_21F31_MEGA_L241017_A300411_LP08_V7_scpse.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/ref_trj_241018_310207_21F31_MEGA_L241018_A300411_LP09_V7_scpse.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/ref_trj_241018_310207_21F31_MEGA_L241018_A300411_LP09_V7_scpse.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/ref_trj_241019_310207_21F31_MEGA_L241019_A300411_LP10_V7_scpse.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/ref_trj_241019_310207_21F31_MEGA_L241019_A300411_LP10_V7_scpse.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/ref_trj_241020_310207_21F31_MEGA_L241020_A300411_LP11_V7_scpse.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/ref_trj_241020_310207_21F31_MEGA_L241020_A300411_LP11_V7_scpse.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/ref_trj_241021_310207_21F31_MEGA_L241021_A300411_LP12_V7_scpse.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/ref_trj_241021_310207_21F31_MEGA_L241021_A300411_LP12_V7_scpse.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/ref_trj_241022_310207_21F31_MEGA_L241022_A300411_LP13_V7_scpse.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/ref_trj_241022_310207_21F31_MEGA_L241022_A300411_LP13_V7_scpse.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/ref_trj_241023_310207_21F31_MEGA_L241023_A300411_LP14_V7_scpse.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/ref_trj_241023_310207_21F31_MEGA_L241023_A300411_LP14_V7_scpse.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/ref_trj_241024_310207_21F31_MEGA_L241024_A300411_LP15_V7_scpse.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/ref_trj_241024_310207_21F31_MEGA_L241024_A300411_LP15_V7_scpse.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/ref_trj_241025_310207_21F31_MEGA_L241025_A300411_LP16_V7_scpse.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/ref_trj_241025_310207_21F31_MEGA_L241025_A300411_LP16_V7_scpse.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/ref_trj_241026_310207_21F31_MEGA_L241026_A300411_LP17_V7_scpse.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/ref_trj_241026_310207_21F31_MEGA_L241026_A300411_LP17_V7_scpse.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/ref_trj_241027_310207_21F31_MEGA_L241027_A300411_LP18_V7_scpse.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/ref_trj_241027_310207_21F31_MEGA_L241027_A300411_LP18_V7_scpse.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/ref_trj_241028_310207_21F31_MEGA_L241028_A300411_LP19_V7_scpse.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/ref_trj_241028_310207_21F31_MEGA_L241028_A300411_LP19_V7_scpse.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/ref_trj_241029_310207_21F31_MEGA_L241029_A300411_LP20_V7_scpse.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/ref_trj_241029_310207_21F31_MEGA_L241029_A300411_LP20_V7_scpse.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/ref_trj_241030_310207_21F31_MEGA_L241030_A300411_LP21_V7_scpse.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/ref_trj_241030_310207_21F31_MEGA_L241030_A300411_LP21_V7_scpse.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/ref_trj_241031_310207_21F31_MEGA_L241031_A300411_LP22_V7_CONTINGENCY_scpse.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/ref_trj_241031_310207_21F31_MEGA_L241031_A300411_LP22_V7_CONTINGENCY_scpse.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/ref_trj_241101_310207_21F31_MEGA_L241101_A300411_LP23_V7_CONTINGENCY_scpse.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/ref_trj_241101_310207_21F31_MEGA_L241101_A300411_LP23_V7_CONTINGENCY_scpse.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/ref_trj_241102_310207_21F31_MEGA_L241102_A300411_LP24_V7_CONTINGENCY_scpse.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/ref_trj_241102_310207_21F31_MEGA_L241102_A300411_LP24_V7_CONTINGENCY_scpse.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/ref_trj_241103_310207_21F31_MEGA_L241103_A300411_LP25_V7_CONTINGENCY_scpse.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/ref_trj_241103_310207_21F31_MEGA_L241103_A300411_LP25_V7_CONTINGENCY_scpse.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/ref_trj_241104_310207_21F31_MEGA_L241104_A300411_LP26_V7_CONTINGENCY_scpse.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/ref_trj_241104_310207_21F31_MEGA_L241104_A300411_LP26_V7_CONTINGENCY_scpse.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/ref_trj_241105_310207_21F31_MEGA_L241105_A300411_LP27_V7_CONTINGENCY_scpse.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/ref_trj_241105_310207_21F31_MEGA_L241105_A300411_LP27_V7_CONTINGENCY_scpse.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/ref_trj_241106_310207_21F31_MEGA_L241106_A300411_LP28_V7_CONTINGENCY_scpse.bsp
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/spk/zzarchive/ref_trj_241106_310207_21F31_MEGA_L241106_A300411_LP28_V7_CONTINGENCY_scpse.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00000.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00020.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00023.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00227.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00266.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00267.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00268.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00269.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00270.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00271.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00272.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00273.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00274.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00275.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00276.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00277.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00278.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00279.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00280.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00281.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00282.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00283.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00284.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00285.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00286.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00287.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00288.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00289.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00290.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00291.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00292.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00293.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00294.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00295.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00296.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00297.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00298.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00299.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00300.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00301.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00302.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00303.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00304.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00305.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00306.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00307.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00308.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00309.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00310.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00311.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00312.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00313.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00314.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00315.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00316.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00317.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00318.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00319.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00320.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00321.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00322.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00323.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00324.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00325.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00326.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00327.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00328.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00329.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00330.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00331.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00332.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00333.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00334.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00335.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00336.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00337.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00338.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00339.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00340.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00341.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00342.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00343.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00344.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00345.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00346.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00347.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00348.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00349.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00350.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00351.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00352.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00353.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00354.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00355.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00356.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00357.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00358.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00359.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00360.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00361.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00362.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00363.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00364.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00365.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00366.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00367.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00368.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00369.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00370.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00371.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00372.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00373.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00374.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00375.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00376.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00377.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00378.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00379.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00380.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00381.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00382.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00383.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00384.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00385.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00386.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00387.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00388.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00389.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00390.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00391.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00392.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00393.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00394.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00395.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00396.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00397.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00398.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00399.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00400.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00401.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00402.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00403.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00404.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00405.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00406.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00407.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00408.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00409.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00410.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00411.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00412.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00413.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00414.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00415.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00416.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00417.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00418.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00419.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00420.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00421.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00422.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/sclk/europaclipper_00423.tsc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ik/clipper_dss_v01.ti
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ik/clipper_ecm_v00.ti
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ik/clipper_eis_v06.ti
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ik/clipper_eis_v07.ti
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ik/clipper_ethemis_v06.ti
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ik/clipper_ethemis_v07.ti
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ik/clipper_fb_v03.ti
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ik/clipper_hga_v02.ti
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ik/clipper_lga_v03.ti
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ik/clipper_maspex_v05.ti
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ik/clipper_mga_v02.ti
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ik/clipper_mise_v04.ti
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ik/clipper_mise_v05.ti
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ik/clipper_pims_v02.ti
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ik/clipper_reason_v03.ti
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ik/clipper_st_v05.ti
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ik/clipper_suda_v02.ti
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ik/clipper_uvs_v07.ti
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ik/clipper_uvs_v08.ti
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ik/clipper_uvs_v09.ti
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/fk/clipper_dyn_v06.tf
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/fk/clipper_stations_v01.tf
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/fk/clipper_v16.tf
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/fk/clipper_v17.tf
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/fk/earth_topo_260717.tf
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/fk/estrack_v04.tf
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sa_pa_241204_241205_sru_cal_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sa_pa_241213_241214_engineflushing_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sa_pa_251023_300410_cruise_bg_attitude_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sa_pa_251023_300426_cruise_bg_attitude.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sa_pa_261112_261224_v20260521_171323_cruise019_batch1.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sa_pa_261112_261224_v20260701_230638_cruise019_batch2.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sa_pa_261112_261224_v20260915_020248_cruise019_batch3.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sa_pb_241111_241212_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sa_pb_241212_250130_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sa_pb_241212_250130_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sa_pb_241212_250130_v03.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sa_pb_250116_250315_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sa_pb_250212_250402_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sa_pb_250402_250514_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sa_pb_250402_250514_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sa_pb_250515_250626_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sa_pb_250515_250626_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sa_pb_261001_261112_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sa_pb_261001_261112_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sa_pb_261112_261224_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sa_pb_261112_261224_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sa_pb_261112_261224_v20261020_174945_cruise019_pass1.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sa_pb_261224_270204_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sa_pb_261224_270204_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sa_pd_241204_241204_sadahealthcheck_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sa_pd_250213_250403_cruise004_mars_fb_campaign_MANUAL_CHANGE_RCS_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sa_pd_250213_250403_cruise004_mars_fb_campaign_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sa_pd_250228_250302_mars_att_MANUAL_CHANGE_RCS_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sa_pd_250402_250425_ccr8517_disable_imu_cal_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sa_pd_250520_250520_ccr8926_outer_cruise_imu_cal_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sa_rq_241015_241017_24day290_24day293_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sa_rq_241015_241017_day290_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sa_rq_241016_241019_24290_v03.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sa_rq_241016_241019_24day290_24day293_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sa_rq_241020_241026_24294_v03.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sa_rq_241020_241026_24day294_24day300_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sa_rq_241027_241102_24301_v03.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sa_rq_241027_241102_24day301_24day307_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sa_rq_241103_241109_24308_v03.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sa_rq_241103_241109_24day308_24day314_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sa_rq_241110_241116_24315_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sa_rq_241110_241116_24day315_24day321_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sa_rq_241117_241123_24322_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sa_rq_241117_241123_24day322_24day328_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sa_rq_241124_241130_24329_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sa_rq_241124_241130_24day329_24day335_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sa_rq_241201_241207_24336_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sa_rq_241201_241207_24day336_24day342_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sa_rq_241208_241214_24343_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sa_rq_241208_241214_24day343_24day349_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sa_rq_241215_241221_24350_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sa_rq_241215_241221_24day350_24day356_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sa_rq_241222_241228_24357_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sa_rq_241222_241228_24day357_24day363_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sa_rq_241229_250104_24364_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sa_rq_241229_250104_24day364_25day004_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sa_rq_250223_250301_25054_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sa_rq_250223_250301_25day054_25day060_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sa_rq_250228_250302_mga_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sa_rq_250302_250308_25061_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sa_rq_250309_250315_25068_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sa_rq_250316_250322_25075_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sa_rq_250323_250329_25082_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sa_rq_250330_250405_25089_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sa_rq_250406_250412_25096_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sa_rq_250413_250419_25103_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sa_rq_250420_250426_25110_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sa_rq_250427_250503_25117_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sa_rq_250504_250510_25124_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sa_rq_250511_250517_25131_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sa_rq_250518_250524_25138_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sa_rq_250525_250531_25145_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sa_rq_261101_261107_26305_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sa_rq_261108_261114_26312_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sa_rq_261115_261121_26319_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sa_rq_261122_261128_26326_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sa_rq_261129_261205_26333_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sc_pa_241204_241205_sru_cal_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sc_pa_241213_241214_engineflushing_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sc_pa_251023_300410_cruise_bg_attitude_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sc_pa_251023_300426_cruise_bg_attitude.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sc_pa_261112_261224_v20260521_171323_cruise019_batch1.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sc_pa_261112_261224_v20260701_230638_cruise019_batch2.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sc_pa_261112_261224_v20260915_020248_cruise019_batch3.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sc_pb_241111_241212_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sc_pb_241212_250130_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sc_pb_241212_250130_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sc_pb_241212_250130_v03.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sc_pb_250116_250315_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sc_pb_250212_250402_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sc_pb_250402_250514_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sc_pb_250402_250514_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sc_pb_250515_250626_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sc_pb_250515_250626_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sc_pb_261001_261112_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sc_pb_261001_261112_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sc_pb_261112_261224_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sc_pb_261112_261224_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sc_pb_261112_261224_v20261020_174945_cruise019_pass1.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sc_pb_261224_270204_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sc_pb_261224_270204_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sc_pd_241204_241204_sadahealthcheck_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sc_pd_250213_250403_cruise004_mars_fb_campaign_MANUAL_CHANGE_RCS_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sc_pd_250213_250403_cruise004_mars_fb_campaign_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sc_pd_250228_250302_mars_att_MANUAL_CHANGE_RCS_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sc_pd_250402_250425_ccr8517_disable_imu_cal_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sc_pd_250520_250520_ccr8926_outer_cruise_imu_cal_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sc_rq_241014_241014_LaunchAscent_Thru_LV_Sep_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sc_rq_241014_241016_24day288_24day290_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sc_rq_241015_241017_24day290_24day293_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sc_rq_241015_241017_day290_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sc_rq_241016_241019_24290_v03.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sc_rq_241016_241019_24day290_24day293_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sc_rq_241020_241026_24294_v03.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sc_rq_241020_241026_24day294_24day300_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sc_rq_241027_241102_24301_v03.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sc_rq_241027_241102_24day301_24day307_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sc_rq_241103_241109_24308_v03.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sc_rq_241103_241109_24day308_24day314_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sc_rq_241110_241116_24315_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sc_rq_241110_241116_24day315_24day321_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sc_rq_241117_241123_24322_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sc_rq_241117_241123_24day322_24day328_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sc_rq_241124_241130_24329_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sc_rq_241124_241130_24day329_24day335_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sc_rq_241201_241207_24336_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sc_rq_241201_241207_24day336_24day342_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sc_rq_241208_241214_24343_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sc_rq_241208_241214_24day343_24day349_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sc_rq_241215_241221_24350_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sc_rq_241215_241221_24day350_24day356_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sc_rq_241222_241228_24357_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sc_rq_241222_241228_24day357_24day363_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sc_rq_241229_250104_24364_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sc_rq_241229_250104_24day364_25day004_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sc_rq_250223_250301_25054_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sc_rq_250223_250301_25day054_25day060_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sc_rq_250228_250302_mga_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sc_rq_250302_250308_25061_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sc_rq_250309_250315_25068_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sc_rq_250316_250322_25075_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sc_rq_250323_250329_25082_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sc_rq_250330_250405_25089_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sc_rq_250406_250412_25096_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sc_rq_250413_250419_25103_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sc_rq_250420_250426_25110_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sc_rq_250427_250503_25117_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sc_rq_250504_250510_25124_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sc_rq_250511_250517_25131_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sc_rq_250518_250524_25138_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sc_rq_250525_250531_25145_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sc_rq_261101_261107_26305_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sc_rq_261108_261114_26312_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sc_rq_261115_261121_26319_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sc_rq_261122_261128_26326_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/EUROPACLIPPER/kernels/ck/clipper_sc_rq_261129_261205_26333_v01.bc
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
		"${DISTDIR}"/21F31_MEGA_L241010_A300411_LP01_V4_postLaunch_scpse.bsp \
		"${DISTDIR}"/21F31_MEGA_L241010_A300411_LP01_V4_postLaunch_scpse.cmt \
		"${DISTDIR}"/21F31_MEGA_L241010_A300411_LP01_V5_pad_scpse.bsp \
		"${DISTDIR}"/21F31_MEGA_L241010_A300411_LP01_V5_pad_scpse.cmt \
		"${DISTDIR}"/21F31_MEGA_L241010_A300411_LP01_V6_pad_scpse.bsp \
		"${DISTDIR}"/21F31_MEGA_L241010_A300411_LP01_V6_pad_scpse.cmt \
		"${DISTDIR}"/clipper_stations_v01.bsp \
		"${DISTDIR}"/clipper_stations_v01.bsp.lbl \
		"${DISTDIR}"/clipper_struct_v03.bsp \
		"${DISTDIR}"/clipper_struct_v03.bsp.lbl \
		"${DISTDIR}"/estrack_v04.bsp \
		"${DISTDIR}"/estrack_v04.bsp.lbl \
		"${DISTDIR}"/estrack_v07.bsp.lbl \
		"${DISTDIR}"/ref_trj_241014_310207_21F31_MEGA_L241014_A300411_LP05_V7_scpse.bsp \
		"${DISTDIR}"/ref_trj_241014_310207_21F31_MEGA_L241014_A300411_LP05_V7_scpse.bsp.lbl \
		"${DISTDIR}"/ref_trj_241014_340903_21F31_MEGA_L241014_A300411_LP05_V7_scpse.bsp \
		"${DISTDIR}"/ref_trj_241014_340903_21F31_MEGA_L241014_A300411_LP05_V7_scpse.bsp.lbl \
		"${DISTDIR}"/trj_241014-241103-dco2410142047-postLaunch-OD001-v1.bsp \
		"${DISTDIR}"/trj_241014-241103-dco2410142047-postLaunch-OD001-v1.bsp.lbl \
		"${DISTDIR}"/trj_241018-250101-dco2410261931-TCM1-PRELIM-v1.bsp \
		"${DISTDIR}"/trj_241018-250101-dco2410261931-TCM1-PRELIM-v1.bsp.lbl \
		"${DISTDIR}"/trj_241018-250130-dco2411082133-cruise002-final-OD018-v1.bsp \
		"${DISTDIR}"/trj_241018-250130-dco2411082133-cruise002-final-OD018-v1.bsp.lbl \
		"${DISTDIR}"/trj_241123-250315-dco2412031638-cruise003-final-OD020-v1.bsp \
		"${DISTDIR}"/trj_241123-250315-dco2412031638-cruise003-final-OD020-v1.bsp.lbl \
		"${DISTDIR}"/trj_241204-250311-dco2501031729-MGATRG-OD029-v1.bsp \
		"${DISTDIR}"/trj_241204-250311-dco2501031729-MGATRG-OD029-v1.bsp.lbl \
		"${DISTDIR}"/trj_241204-250311-dco2501221611-MGATRGa-PRELIM-OD034-v1-noburn.bsp \
		"${DISTDIR}"/trj_241204-250311-dco2501221611-MGATRGa-PRELIM-OD034-v1-noburn.bsp.lbl \
		"${DISTDIR}"/trj_241204-250311-dco2501221611-MGATRGa-PRELIM-OD034-v1.bsp \
		"${DISTDIR}"/trj_241204-250311-dco2501221611-MGATRGa-PRELIM-OD034-v1.bsp.lbl \
		"${DISTDIR}"/trj_241204-250503-dco2501151244-cruise004-final-OD032-v1.bsp \
		"${DISTDIR}"/trj_241204-250503-dco2501151244-cruise004-final-OD032-v1.bsp.lbl \
		"${DISTDIR}"/trj_250104-250311-dco2502060154-MGAAPR1-PRELIM-OD038-v1-noburn.bsp \
		"${DISTDIR}"/trj_250104-250311-dco2502060154-MGAAPR1-PRELIM-OD038-v1-noburn.bsp.lbl \
		"${DISTDIR}"/trj_250104-250311-dco2502060154-MGAAPR1-PRELIM-OD038-v1.bsp \
		"${DISTDIR}"/trj_250104-250311-dco2502060154-MGAAPR1-PRELIM-OD038-v1.bsp.lbl \
		"${DISTDIR}"/trj_250104-250311-dco2502082037-MGAAPR1-FINAL-OD039-v1-noburn.bsp \
		"${DISTDIR}"/trj_250104-250311-dco2502082037-MGAAPR1-FINAL-OD039-v1-noburn.bsp.lbl \
		"${DISTDIR}"/trj_250104-250311-dco2502082037-MGAAPR1-FINAL-OD039-v1.bsp \
		"${DISTDIR}"/trj_250104-250311-dco2502082037-MGAAPR1-FINAL-OD039-v1.bsp.lbl \
		"${DISTDIR}"/trj_250104-250401-dco2502191029-MFB-FINAL-PREDICT-OD041-v1.bsp \
		"${DISTDIR}"/trj_250104-250401-dco2502191029-MFB-FINAL-PREDICT-OD041-v1.bsp.lbl \
		"${DISTDIR}"/trj_250318-250611-dco2506022259-OVRO-test1-reconstruction-OD062-v1.bsp \
		"${DISTDIR}"/trj_250318-250611-dco2506022259-OVRO-test1-reconstruction-OD062-v1.bsp.lbl \
		"${DISTDIR}"/trj_250318-250611-dco2506112124-OVRO-all-tests-reconstruction-OD063-v1.bsp \
		"${DISTDIR}"/trj_250318-250611-dco2506112124-OVRO-all-tests-reconstruction-OD063-v1.bsp.lbl \
		"${DISTDIR}"/trj_250318-250905-dco2505280203-cruise007-final-OD061-v1.bsp \
		"${DISTDIR}"/trj_250318-250905-dco2505280203-cruise007-final-OD061-v1.bsp.lbl \
		"${DISTDIR}"/trj_250318-251018-dco2506180204-cruise008-final-OD064-v1.bsp \
		"${DISTDIR}"/trj_250318-251018-dco2506180204-cruise008-final-OD064-v1.bsp.lbl \
		"${DISTDIR}"/trj_250318-260101-dco2507142059-EGATRG1-PRELIM-OD068-v1-noburn.bsp \
		"${DISTDIR}"/trj_250318-260101-dco2507142059-EGATRG1-PRELIM-OD068-v1-noburn.bsp.lbl \
		"${DISTDIR}"/trj_250318-260101-dco2507142059-EGATRG1-PRELIM-OD068-v1.bsp \
		"${DISTDIR}"/trj_250318-260101-dco2507142059-EGATRG1-PRELIM-OD068-v1.bsp.lbl \
		"${DISTDIR}"/trj_250515-250626-dco2507090443-cruise006-reconstruct-OD067-v1.bsp \
		"${DISTDIR}"/trj_250515-250626-dco2507090443-cruise006-reconstruct-OD067-v1.bsp.lbl \
		"${DISTDIR}"/trj_260401-261212-dco2608111039-cruise018-predict-OD090-v1.bsp \
		"${DISTDIR}"/trj_260401-261212-dco2608111039-cruise018-predict-OD090-v1.bsp.lbl \
		"${DISTDIR}"/trj_260401-261230-dco2607271444-EGATRG2-prelim-OD088-v1-noburn.bsp \
		"${DISTDIR}"/trj_260401-261230-dco2607271444-EGATRG2-prelim-OD088-v1-noburn.bsp.lbl \
		"${DISTDIR}"/trj_260401-261230-dco2607271444-EGATRG2-prelim-OD088-v1.bsp \
		"${DISTDIR}"/trj_260401-261230-dco2607271444-EGATRG2-prelim-OD088-v1.bsp.lbl \
		"${DISTDIR}"/trj_260401-261230-dco2607291439-EGATRG2-FINAL-OD089-v1-noburn.bsp \
		"${DISTDIR}"/trj_260401-261230-dco2607291439-EGATRG2-FINAL-OD089-v1-noburn.bsp.lbl \
		"${DISTDIR}"/trj_260401-261230-dco2607291439-EGATRG2-FINAL-OD089-v1.bsp \
		"${DISTDIR}"/trj_260401-261230-dco2607291439-EGATRG2-FINAL-OD089-v1.bsp.lbl \
		"${DISTDIR}"/trj_260808-261230-dco2610050829-EGACOLA-FINAL-OD093-v1-noburn.bsp \
		"${DISTDIR}"/trj_260808-261230-dco2610050829-EGACOLA-FINAL-OD093-v1-noburn.bsp.lbl \
		"${DISTDIR}"/trj_260808-261230-dco2610050829-EGACOLA0-FINAL-OD093-v1.bsp \
		"${DISTDIR}"/trj_260808-261230-dco2610050829-EGACOLA0-FINAL-OD093-v1.bsp.lbl \
		"${DISTDIR}"/trj_260808-261230-dco2610050829-EGACOLA180-FINAL-OD093-v1.bsp \
		"${DISTDIR}"/trj_260808-261230-dco2610050829-EGACOLA180-FINAL-OD093-v1.bsp.lbl \
		"${DISTDIR}"/trj_260808-261231-dco2611161534-EGAAPR1-PRELIM-OD096-v1-noburn.bsp \
		"${DISTDIR}"/trj_260808-261231-dco2611161534-EGAAPR1-PRELIM-OD096-v1-noburn.bsp.lbl \
		"${DISTDIR}"/trj_260808-261231-dco2611161534-EGAAPR1-PRELIM-OD096-v1.bsp \
		"${DISTDIR}"/trj_260808-261231-dco2611161534-EGAAPR1-PRELIM-OD096-v1.bsp.lbl \
		"${DISTDIR}"/trj_260808-261231-dco2611170629-EGAAPR1-FINAL-OD097-v1-noburn.bsp \
		"${DISTDIR}"/trj_260808-261231-dco2611170629-EGAAPR1-FINAL-OD097-v1-noburn.bsp.lbl \
		"${DISTDIR}"/trj_260808-261231-dco2611170629-EGAAPR1-FINAL-OD097-v1.bsp \
		"${DISTDIR}"/trj_260808-261231-dco2611170629-EGAAPR1-FINAL-OD097-v1.bsp.lbl \
		"${DISTDIR}"/trj_260808-270101-dco2612011602-EFB-FINAL-PREDICT-OD099-v1.bsp \
		"${DISTDIR}"/trj_260808-270101-dco2612011602-EFB-FINAL-PREDICT-OD099-v1.bsp.lbl \
		"${DISTDIR}"/trj_260808-270123-dco2609230549-cruise019-predict-OD092-v1.bsp \
		"${DISTDIR}"/trj_260808-270123-dco2609230549-cruise019-predict-OD092-v1.bsp.lbl \
		"${DISTDIR}"/trj_261001-261112-dco2611191008-cruise018-reconstruct-OD098-v1.bsp \
		"${DISTDIR}"/trj_261001-261112-dco2611191008-cruise018-reconstruct-OD098-v1.bsp.lbl \
		"${DISTDIR}"/trj_cruise003-OD020-v1-TEST-CANCEL-TCM2.bsp \
		"${DISTDIR}"/trj_cruise003-OD020-v1-TEST-CANCEL-TCM2.bsp.lbl \
		"${DISTDIR}"/13-F7_scpse_ICEE.bsp \
		"${DISTDIR}"/13-F7_scpse_ICEE.bsp.lbl \
		"${DISTDIR}"/15F09_EVEE_L220602_A300115_V1_scpse.bsp \
		"${DISTDIR}"/15F10_DIR_L220614_A250305_V1_scpse.bsp \
		"${DISTDIR}"/17F12_DIR_L220604_A241223_V2_scpse.bsp \
		"${DISTDIR}"/21F31_MEGA_L241010_A300411_LP01_V7_PAD_to_G1_for-STB.bsp \
		"${DISTDIR}"/21F31_MEGA_L241010_A300411_LP01_V7_PAD_to_G1_for-STB.bsp.lbl \
		"${DISTDIR}"/21F31_MEGA_L241010_A300411_LP01_V7_PAD_to_G1_scpse_for-STB.bsp \
		"${DISTDIR}"/21F31_MEGA_L241010_A300411_LP01_V7_PAD_to_G1_scpse_for-STB.bsp.lbl \
		"${DISTDIR}"/21F31_MEGA_L241011_A300411_LP02_V7_PAD_to_G1_for-STB.bsp \
		"${DISTDIR}"/21F31_MEGA_L241011_A300411_LP02_V7_PAD_to_G1_for-STB.bsp.lbl \
		"${DISTDIR}"/21F31_MEGA_L241011_A300411_LP02_V7_PAD_to_G1_scpse_for-STB.bsp \
		"${DISTDIR}"/21F31_MEGA_L241011_A300411_LP02_V7_PAD_to_G1_scpse_for-STB.bsp.lbl \
		"${DISTDIR}"/21F31_MEGA_L241012_A300411_LP03_V7_PAD_to_G1_for-STB.bsp \
		"${DISTDIR}"/21F31_MEGA_L241012_A300411_LP03_V7_PAD_to_G1_for-STB.bsp.lbl \
		"${DISTDIR}"/21F31_MEGA_L241012_A300411_LP03_V7_PAD_to_G1_scpse_for-STB.bsp \
		"${DISTDIR}"/21F31_MEGA_L241012_A300411_LP03_V7_PAD_to_G1_scpse_for-STB.bsp.lbl \
		"${DISTDIR}"/21F31_MEGA_L241013_A300411_LP04_V7_PAD_to_G1_for-STB.bsp \
		"${DISTDIR}"/21F31_MEGA_L241013_A300411_LP04_V7_PAD_to_G1_for-STB.bsp.lbl \
		"${DISTDIR}"/21F31_MEGA_L241013_A300411_LP04_V7_PAD_to_G1_scpse_for-STB.bsp \
		"${DISTDIR}"/21F31_MEGA_L241013_A300411_LP04_V7_PAD_to_G1_scpse_for-STB.bsp.lbl \
		"${DISTDIR}"/21F31_MEGA_L241015_A300411_LP06_V7_PAD_to_G1_for-STB.bsp \
		"${DISTDIR}"/21F31_MEGA_L241015_A300411_LP06_V7_PAD_to_G1_for-STB.bsp.lbl \
		"${DISTDIR}"/21F31_MEGA_L241015_A300411_LP06_V7_PAD_to_G1_scpse_for-STB.bsp \
		"${DISTDIR}"/21F31_MEGA_L241015_A300411_LP06_V7_PAD_to_G1_scpse_for-STB.bsp.lbl \
		"${DISTDIR}"/21F31_MEGA_L241016_A300411_LP07_V7_PAD_to_G1_for-STB.bsp \
		"${DISTDIR}"/21F31_MEGA_L241016_A300411_LP07_V7_PAD_to_G1_for-STB.bsp.lbl \
		"${DISTDIR}"/21F31_MEGA_L241016_A300411_LP07_V7_PAD_to_G1_scpse_for-STB.bsp \
		"${DISTDIR}"/21F31_MEGA_L241016_A300411_LP07_V7_PAD_to_G1_scpse_for-STB.bsp.lbl \
		"${DISTDIR}"/21F31_MEGA_L241017_A300411_LP08_V7_PAD_to_G1_for-STB.bsp \
		"${DISTDIR}"/21F31_MEGA_L241017_A300411_LP08_V7_PAD_to_G1_for-STB.bsp.lbl \
		"${DISTDIR}"/21F31_MEGA_L241017_A300411_LP08_V7_PAD_to_G1_scpse_for-STB.bsp \
		"${DISTDIR}"/21F31_MEGA_L241017_A300411_LP08_V7_PAD_to_G1_scpse_for-STB.bsp.lbl \
		"${DISTDIR}"/21F31_MEGA_L241018_A300411_LP09_V7_PAD_to_G1_for-STB.bsp \
		"${DISTDIR}"/21F31_MEGA_L241018_A300411_LP09_V7_PAD_to_G1_for-STB.bsp.lbl \
		"${DISTDIR}"/21F31_MEGA_L241018_A300411_LP09_V7_PAD_to_G1_scpse_for-STB.bsp \
		"${DISTDIR}"/21F31_MEGA_L241018_A300411_LP09_V7_PAD_to_G1_scpse_for-STB.bsp.lbl \
		"${DISTDIR}"/21F31_MEGA_L241019_A300411_LP10_V7_PAD_to_G1_for-STB.bsp \
		"${DISTDIR}"/21F31_MEGA_L241019_A300411_LP10_V7_PAD_to_G1_for-STB.bsp.lbl \
		"${DISTDIR}"/21F31_MEGA_L241019_A300411_LP10_V7_PAD_to_G1_scpse_for-STB.bsp \
		"${DISTDIR}"/21F31_MEGA_L241019_A300411_LP10_V7_PAD_to_G1_scpse_for-STB.bsp.lbl \
		"${DISTDIR}"/21F31_MEGA_L241020_A300411_LP11_V7_PAD_to_G1_for-STB.bsp \
		"${DISTDIR}"/21F31_MEGA_L241020_A300411_LP11_V7_PAD_to_G1_for-STB.bsp.lbl \
		"${DISTDIR}"/21F31_MEGA_L241020_A300411_LP11_V7_PAD_to_G1_scpse_for-STB.bsp \
		"${DISTDIR}"/21F31_MEGA_L241020_A300411_LP11_V7_PAD_to_G1_scpse_for-STB.bsp.lbl \
		"${DISTDIR}"/21F31_MEGA_L241021_A300411_LP12_V7_PAD_to_G1_for-STB.bsp \
		"${DISTDIR}"/21F31_MEGA_L241021_A300411_LP12_V7_PAD_to_G1_for-STB.bsp.lbl \
		"${DISTDIR}"/21F31_MEGA_L241021_A300411_LP12_V7_PAD_to_G1_scpse_for-STB.bsp \
		"${DISTDIR}"/21F31_MEGA_L241021_A300411_LP12_V7_PAD_to_G1_scpse_for-STB.bsp.lbl \
		"${DISTDIR}"/21F31_MEGA_L241022_A300411_LP13_V7_PAD_to_G1_for-STB.bsp \
		"${DISTDIR}"/21F31_MEGA_L241022_A300411_LP13_V7_PAD_to_G1_for-STB.bsp.lbl \
		"${DISTDIR}"/21F31_MEGA_L241022_A300411_LP13_V7_PAD_to_G1_scpse_for-STB.bsp \
		"${DISTDIR}"/21F31_MEGA_L241022_A300411_LP13_V7_PAD_to_G1_scpse_for-STB.bsp.lbl \
		"${DISTDIR}"/21F31_MEGA_L241023_A300411_LP14_V7_PAD_to_G1_for-STB.bsp \
		"${DISTDIR}"/21F31_MEGA_L241023_A300411_LP14_V7_PAD_to_G1_for-STB.bsp.lbl \
		"${DISTDIR}"/21F31_MEGA_L241023_A300411_LP14_V7_PAD_to_G1_scpse_for-STB.bsp \
		"${DISTDIR}"/21F31_MEGA_L241023_A300411_LP14_V7_PAD_to_G1_scpse_for-STB.bsp.lbl \
		"${DISTDIR}"/21F31_MEGA_L241024_A300411_LP15_V7_PAD_to_G1_for-STB.bsp \
		"${DISTDIR}"/21F31_MEGA_L241024_A300411_LP15_V7_PAD_to_G1_for-STB.bsp.lbl \
		"${DISTDIR}"/21F31_MEGA_L241024_A300411_LP15_V7_PAD_to_G1_scpse_for-STB.bsp \
		"${DISTDIR}"/21F31_MEGA_L241024_A300411_LP15_V7_PAD_to_G1_scpse_for-STB.bsp.lbl \
		"${DISTDIR}"/21F31_MEGA_L241025_A300411_LP16_V7_PAD_to_G1_for-STB.bsp \
		"${DISTDIR}"/21F31_MEGA_L241025_A300411_LP16_V7_PAD_to_G1_for-STB.bsp.lbl \
		"${DISTDIR}"/21F31_MEGA_L241025_A300411_LP16_V7_PAD_to_G1_scpse_for-STB.bsp \
		"${DISTDIR}"/21F31_MEGA_L241025_A300411_LP16_V7_PAD_to_G1_scpse_for-STB.bsp.lbl \
		"${DISTDIR}"/21F31_MEGA_L241026_A300411_LP17_V7_PAD_to_G1_for-STB.bsp \
		"${DISTDIR}"/21F31_MEGA_L241026_A300411_LP17_V7_PAD_to_G1_for-STB.bsp.lbl \
		"${DISTDIR}"/21F31_MEGA_L241026_A300411_LP17_V7_PAD_to_G1_scpse_for-STB.bsp \
		"${DISTDIR}"/21F31_MEGA_L241026_A300411_LP17_V7_PAD_to_G1_scpse_for-STB.bsp.lbl \
		"${DISTDIR}"/21F31_MEGA_L241027_A300411_LP18_V7_PAD_to_G1_for-STB.bsp \
		"${DISTDIR}"/21F31_MEGA_L241027_A300411_LP18_V7_PAD_to_G1_for-STB.bsp.lbl \
		"${DISTDIR}"/21F31_MEGA_L241027_A300411_LP18_V7_PAD_to_G1_scpse_for-STB.bsp \
		"${DISTDIR}"/21F31_MEGA_L241027_A300411_LP18_V7_PAD_to_G1_scpse_for-STB.bsp.lbl \
		"${DISTDIR}"/21F31_MEGA_L241028_A300411_LP19_V7_PAD_to_G1_for-STB.bsp \
		"${DISTDIR}"/21F31_MEGA_L241028_A300411_LP19_V7_PAD_to_G1_for-STB.bsp.lbl \
		"${DISTDIR}"/21F31_MEGA_L241028_A300411_LP19_V7_PAD_to_G1_scpse_for-STB.bsp \
		"${DISTDIR}"/21F31_MEGA_L241028_A300411_LP19_V7_PAD_to_G1_scpse_for-STB.bsp.lbl \
		"${DISTDIR}"/21F31_MEGA_L241029_A300411_LP20_V7_PAD_to_G1_for-STB.bsp \
		"${DISTDIR}"/21F31_MEGA_L241029_A300411_LP20_V7_PAD_to_G1_for-STB.bsp.lbl \
		"${DISTDIR}"/21F31_MEGA_L241029_A300411_LP20_V7_PAD_to_G1_scpse_for-STB.bsp \
		"${DISTDIR}"/21F31_MEGA_L241029_A300411_LP20_V7_PAD_to_G1_scpse_for-STB.bsp.lbl \
		"${DISTDIR}"/21F31_MEGA_L241030_A300411_LP21_V7_PAD_to_G1_for-STB.bsp \
		"${DISTDIR}"/21F31_MEGA_L241030_A300411_LP21_V7_PAD_to_G1_for-STB.bsp.lbl \
		"${DISTDIR}"/21F31_MEGA_L241030_A300411_LP21_V7_PAD_to_G1_scpse_for-STB.bsp \
		"${DISTDIR}"/21F31_MEGA_L241030_A300411_LP21_V7_PAD_to_G1_scpse_for-STB.bsp.lbl \
		"${DISTDIR}"/21F31_MEGA_L241031_A300411_LP22_V7_CONTINGENCY_PAD_to_G1_for-STB.bsp \
		"${DISTDIR}"/21F31_MEGA_L241031_A300411_LP22_V7_CONTINGENCY_PAD_to_G1_for-STB.bsp.lbl \
		"${DISTDIR}"/21F31_MEGA_L241031_A300411_LP22_V7_CONTINGENCY_PAD_to_G1_scpse_for-STB.bsp \
		"${DISTDIR}"/21F31_MEGA_L241031_A300411_LP22_V7_CONTINGENCY_PAD_to_G1_scpse_for-STB.bsp.lbl \
		"${DISTDIR}"/21F31_MEGA_L241101_A300411_LP23_V7_CONTINGENCY_PAD_to_G1_for-STB.bsp \
		"${DISTDIR}"/21F31_MEGA_L241101_A300411_LP23_V7_CONTINGENCY_PAD_to_G1_for-STB.bsp.lbl \
		"${DISTDIR}"/21F31_MEGA_L241101_A300411_LP23_V7_CONTINGENCY_PAD_to_G1_scpse_for-STB.bsp \
		"${DISTDIR}"/21F31_MEGA_L241101_A300411_LP23_V7_CONTINGENCY_PAD_to_G1_scpse_for-STB.bsp.lbl \
		"${DISTDIR}"/21F31_MEGA_L241102_A300411_LP24_V7_CONTINGENCY_PAD_to_G1_for-STB.bsp \
		"${DISTDIR}"/21F31_MEGA_L241102_A300411_LP24_V7_CONTINGENCY_PAD_to_G1_for-STB.bsp.lbl \
		"${DISTDIR}"/21F31_MEGA_L241102_A300411_LP24_V7_CONTINGENCY_PAD_to_G1_scpse_for-STB.bsp \
		"${DISTDIR}"/21F31_MEGA_L241102_A300411_LP24_V7_CONTINGENCY_PAD_to_G1_scpse_for-STB.bsp.lbl \
		"${DISTDIR}"/21F31_MEGA_L241103_A300411_LP25_V7_CONTINGENCY_PAD_to_G1_for-STB.bsp \
		"${DISTDIR}"/21F31_MEGA_L241103_A300411_LP25_V7_CONTINGENCY_PAD_to_G1_for-STB.bsp.lbl \
		"${DISTDIR}"/21F31_MEGA_L241103_A300411_LP25_V7_CONTINGENCY_PAD_to_G1_scpse_for-STB.bsp \
		"${DISTDIR}"/21F31_MEGA_L241103_A300411_LP25_V7_CONTINGENCY_PAD_to_G1_scpse_for-STB.bsp.lbl \
		"${DISTDIR}"/21F31_MEGA_L241104_A300411_LP26_V7_CONTINGENCY_PAD_to_G1_for-STB.bsp \
		"${DISTDIR}"/21F31_MEGA_L241104_A300411_LP26_V7_CONTINGENCY_PAD_to_G1_for-STB.bsp.lbl \
		"${DISTDIR}"/21F31_MEGA_L241104_A300411_LP26_V7_CONTINGENCY_PAD_to_G1_scpse_for-STB.bsp \
		"${DISTDIR}"/21F31_MEGA_L241104_A300411_LP26_V7_CONTINGENCY_PAD_to_G1_scpse_for-STB.bsp.lbl \
		"${DISTDIR}"/21F31_MEGA_L241105_A300411_LP27_V7_CONTINGENCY_PAD_to_G1_for-STB.bsp \
		"${DISTDIR}"/21F31_MEGA_L241105_A300411_LP27_V7_CONTINGENCY_PAD_to_G1_for-STB.bsp.lbl \
		"${DISTDIR}"/21F31_MEGA_L241105_A300411_LP27_V7_CONTINGENCY_PAD_to_G1_scpse_for-STB.bsp \
		"${DISTDIR}"/21F31_MEGA_L241105_A300411_LP27_V7_CONTINGENCY_PAD_to_G1_scpse_for-STB.bsp.lbl \
		"${DISTDIR}"/21F31_MEGA_L241106_A300411_LP28_V7_CONTINGENCY_PAD_to_G1_for-STB.bsp \
		"${DISTDIR}"/21F31_MEGA_L241106_A300411_LP28_V7_CONTINGENCY_PAD_to_G1_for-STB.bsp.lbl \
		"${DISTDIR}"/21F31_MEGA_L241106_A300411_LP28_V7_CONTINGENCY_PAD_to_G1_scpse_for-STB.bsp \
		"${DISTDIR}"/21F31_MEGA_L241106_A300411_LP28_V7_CONTINGENCY_PAD_to_G1_scpse_for-STB.bsp.lbl \
		"${DISTDIR}"/ref_trj_241010_340903_21F31_MEGA_L241010_A300411_LP01_V7_scpse.bsp \
		"${DISTDIR}"/ref_trj_241010_340903_21F31_MEGA_L241010_A300411_LP01_V7_scpse.bsp.lbl \
		"${DISTDIR}"/ref_trj_241011_310207_21F31_MEGA_L241011_A300411_LP02_V7_scpse.bsp \
		"${DISTDIR}"/ref_trj_241011_310207_21F31_MEGA_L241011_A300411_LP02_V7_scpse.bsp.lbl \
		"${DISTDIR}"/ref_trj_241012_310207_21F31_MEGA_L241012_A300411_LP03_V7_scpse.bsp \
		"${DISTDIR}"/ref_trj_241012_310207_21F31_MEGA_L241012_A300411_LP03_V7_scpse.bsp.lbl \
		"${DISTDIR}"/ref_trj_241013_310207_21F31_MEGA_L241013_A300411_LP04_V7_scpse.bsp \
		"${DISTDIR}"/ref_trj_241013_310207_21F31_MEGA_L241013_A300411_LP04_V7_scpse.bsp.lbl \
		"${DISTDIR}"/ref_trj_241015_310207_21F31_MEGA_L241015_A300411_LP06_V7_scpse.bsp \
		"${DISTDIR}"/ref_trj_241015_310207_21F31_MEGA_L241015_A300411_LP06_V7_scpse.bsp.lbl \
		"${DISTDIR}"/ref_trj_241015_310207_21F31_MEGA_L241015_A300411_LP06_V7_scpse_v2.bsp \
		"${DISTDIR}"/ref_trj_241015_310207_21F31_MEGA_L241015_A300411_LP06_V7_scpse_v2.bsp.lbl \
		"${DISTDIR}"/ref_trj_241016_310207_21F31_MEGA_L241016_A300411_LP07_V7_scpse.bsp \
		"${DISTDIR}"/ref_trj_241016_310207_21F31_MEGA_L241016_A300411_LP07_V7_scpse.bsp.lbl \
		"${DISTDIR}"/ref_trj_241016_310207_21F31_MEGA_L241016_A300411_LP07_V7_scpse_v2.bsp \
		"${DISTDIR}"/ref_trj_241016_310207_21F31_MEGA_L241016_A300411_LP07_V7_scpse_v2.bsp.lbl \
		"${DISTDIR}"/ref_trj_241017_310207_21F31_MEGA_L241017_A300411_LP08_V7_scpse.bsp \
		"${DISTDIR}"/ref_trj_241017_310207_21F31_MEGA_L241017_A300411_LP08_V7_scpse.bsp.lbl \
		"${DISTDIR}"/ref_trj_241018_310207_21F31_MEGA_L241018_A300411_LP09_V7_scpse.bsp \
		"${DISTDIR}"/ref_trj_241018_310207_21F31_MEGA_L241018_A300411_LP09_V7_scpse.bsp.lbl \
		"${DISTDIR}"/ref_trj_241019_310207_21F31_MEGA_L241019_A300411_LP10_V7_scpse.bsp \
		"${DISTDIR}"/ref_trj_241019_310207_21F31_MEGA_L241019_A300411_LP10_V7_scpse.bsp.lbl \
		"${DISTDIR}"/ref_trj_241020_310207_21F31_MEGA_L241020_A300411_LP11_V7_scpse.bsp \
		"${DISTDIR}"/ref_trj_241020_310207_21F31_MEGA_L241020_A300411_LP11_V7_scpse.bsp.lbl \
		"${DISTDIR}"/ref_trj_241021_310207_21F31_MEGA_L241021_A300411_LP12_V7_scpse.bsp \
		"${DISTDIR}"/ref_trj_241021_310207_21F31_MEGA_L241021_A300411_LP12_V7_scpse.bsp.lbl \
		"${DISTDIR}"/ref_trj_241022_310207_21F31_MEGA_L241022_A300411_LP13_V7_scpse.bsp \
		"${DISTDIR}"/ref_trj_241022_310207_21F31_MEGA_L241022_A300411_LP13_V7_scpse.bsp.lbl \
		"${DISTDIR}"/ref_trj_241023_310207_21F31_MEGA_L241023_A300411_LP14_V7_scpse.bsp \
		"${DISTDIR}"/ref_trj_241023_310207_21F31_MEGA_L241023_A300411_LP14_V7_scpse.bsp.lbl \
		"${DISTDIR}"/ref_trj_241024_310207_21F31_MEGA_L241024_A300411_LP15_V7_scpse.bsp \
		"${DISTDIR}"/ref_trj_241024_310207_21F31_MEGA_L241024_A300411_LP15_V7_scpse.bsp.lbl \
		"${DISTDIR}"/ref_trj_241025_310207_21F31_MEGA_L241025_A300411_LP16_V7_scpse.bsp \
		"${DISTDIR}"/ref_trj_241025_310207_21F31_MEGA_L241025_A300411_LP16_V7_scpse.bsp.lbl \
		"${DISTDIR}"/ref_trj_241026_310207_21F31_MEGA_L241026_A300411_LP17_V7_scpse.bsp \
		"${DISTDIR}"/ref_trj_241026_310207_21F31_MEGA_L241026_A300411_LP17_V7_scpse.bsp.lbl \
		"${DISTDIR}"/ref_trj_241027_310207_21F31_MEGA_L241027_A300411_LP18_V7_scpse.bsp \
		"${DISTDIR}"/ref_trj_241027_310207_21F31_MEGA_L241027_A300411_LP18_V7_scpse.bsp.lbl \
		"${DISTDIR}"/ref_trj_241028_310207_21F31_MEGA_L241028_A300411_LP19_V7_scpse.bsp \
		"${DISTDIR}"/ref_trj_241028_310207_21F31_MEGA_L241028_A300411_LP19_V7_scpse.bsp.lbl \
		"${DISTDIR}"/ref_trj_241029_310207_21F31_MEGA_L241029_A300411_LP20_V7_scpse.bsp \
		"${DISTDIR}"/ref_trj_241029_310207_21F31_MEGA_L241029_A300411_LP20_V7_scpse.bsp.lbl \
		"${DISTDIR}"/ref_trj_241030_310207_21F31_MEGA_L241030_A300411_LP21_V7_scpse.bsp \
		"${DISTDIR}"/ref_trj_241030_310207_21F31_MEGA_L241030_A300411_LP21_V7_scpse.bsp.lbl \
		"${DISTDIR}"/ref_trj_241031_310207_21F31_MEGA_L241031_A300411_LP22_V7_CONTINGENCY_scpse.bsp \
		"${DISTDIR}"/ref_trj_241031_310207_21F31_MEGA_L241031_A300411_LP22_V7_CONTINGENCY_scpse.bsp.lbl \
		"${DISTDIR}"/ref_trj_241101_310207_21F31_MEGA_L241101_A300411_LP23_V7_CONTINGENCY_scpse.bsp \
		"${DISTDIR}"/ref_trj_241101_310207_21F31_MEGA_L241101_A300411_LP23_V7_CONTINGENCY_scpse.bsp.lbl \
		"${DISTDIR}"/ref_trj_241102_310207_21F31_MEGA_L241102_A300411_LP24_V7_CONTINGENCY_scpse.bsp \
		"${DISTDIR}"/ref_trj_241102_310207_21F31_MEGA_L241102_A300411_LP24_V7_CONTINGENCY_scpse.bsp.lbl \
		"${DISTDIR}"/ref_trj_241103_310207_21F31_MEGA_L241103_A300411_LP25_V7_CONTINGENCY_scpse.bsp \
		"${DISTDIR}"/ref_trj_241103_310207_21F31_MEGA_L241103_A300411_LP25_V7_CONTINGENCY_scpse.bsp.lbl \
		"${DISTDIR}"/ref_trj_241104_310207_21F31_MEGA_L241104_A300411_LP26_V7_CONTINGENCY_scpse.bsp \
		"${DISTDIR}"/ref_trj_241104_310207_21F31_MEGA_L241104_A300411_LP26_V7_CONTINGENCY_scpse.bsp.lbl \
		"${DISTDIR}"/ref_trj_241105_310207_21F31_MEGA_L241105_A300411_LP27_V7_CONTINGENCY_scpse.bsp \
		"${DISTDIR}"/ref_trj_241105_310207_21F31_MEGA_L241105_A300411_LP27_V7_CONTINGENCY_scpse.bsp.lbl \
		"${DISTDIR}"/ref_trj_241106_310207_21F31_MEGA_L241106_A300411_LP28_V7_CONTINGENCY_scpse.bsp \
		"${DISTDIR}"/ref_trj_241106_310207_21F31_MEGA_L241106_A300411_LP28_V7_CONTINGENCY_scpse.bsp.lbl \
		"${DISTDIR}"/europaclipper_00000.tsc \
		"${DISTDIR}"/europaclipper_00020.tsc \
		"${DISTDIR}"/europaclipper_00023.tsc \
		"${DISTDIR}"/europaclipper_00227.tsc \
		"${DISTDIR}"/europaclipper_00266.tsc \
		"${DISTDIR}"/europaclipper_00267.tsc \
		"${DISTDIR}"/europaclipper_00268.tsc \
		"${DISTDIR}"/europaclipper_00269.tsc \
		"${DISTDIR}"/europaclipper_00270.tsc \
		"${DISTDIR}"/europaclipper_00271.tsc \
		"${DISTDIR}"/europaclipper_00272.tsc \
		"${DISTDIR}"/europaclipper_00273.tsc \
		"${DISTDIR}"/europaclipper_00274.tsc \
		"${DISTDIR}"/europaclipper_00275.tsc \
		"${DISTDIR}"/europaclipper_00276.tsc \
		"${DISTDIR}"/europaclipper_00277.tsc \
		"${DISTDIR}"/europaclipper_00278.tsc \
		"${DISTDIR}"/europaclipper_00279.tsc \
		"${DISTDIR}"/europaclipper_00280.tsc \
		"${DISTDIR}"/europaclipper_00281.tsc \
		"${DISTDIR}"/europaclipper_00282.tsc \
		"${DISTDIR}"/europaclipper_00283.tsc \
		"${DISTDIR}"/europaclipper_00284.tsc \
		"${DISTDIR}"/europaclipper_00285.tsc \
		"${DISTDIR}"/europaclipper_00286.tsc \
		"${DISTDIR}"/europaclipper_00287.tsc \
		"${DISTDIR}"/europaclipper_00288.tsc \
		"${DISTDIR}"/europaclipper_00289.tsc \
		"${DISTDIR}"/europaclipper_00290.tsc \
		"${DISTDIR}"/europaclipper_00291.tsc \
		"${DISTDIR}"/europaclipper_00292.tsc \
		"${DISTDIR}"/europaclipper_00293.tsc \
		"${DISTDIR}"/europaclipper_00294.tsc \
		"${DISTDIR}"/europaclipper_00295.tsc \
		"${DISTDIR}"/europaclipper_00296.tsc \
		"${DISTDIR}"/europaclipper_00297.tsc \
		"${DISTDIR}"/europaclipper_00298.tsc \
		"${DISTDIR}"/europaclipper_00299.tsc \
		"${DISTDIR}"/europaclipper_00300.tsc \
		"${DISTDIR}"/europaclipper_00301.tsc \
		"${DISTDIR}"/europaclipper_00302.tsc \
		"${DISTDIR}"/europaclipper_00303.tsc \
		"${DISTDIR}"/europaclipper_00304.tsc \
		"${DISTDIR}"/europaclipper_00305.tsc \
		"${DISTDIR}"/europaclipper_00306.tsc \
		"${DISTDIR}"/europaclipper_00307.tsc \
		"${DISTDIR}"/europaclipper_00308.tsc \
		"${DISTDIR}"/europaclipper_00309.tsc \
		"${DISTDIR}"/europaclipper_00310.tsc \
		"${DISTDIR}"/europaclipper_00311.tsc \
		"${DISTDIR}"/europaclipper_00312.tsc \
		"${DISTDIR}"/europaclipper_00313.tsc \
		"${DISTDIR}"/europaclipper_00314.tsc \
		"${DISTDIR}"/europaclipper_00315.tsc \
		"${DISTDIR}"/europaclipper_00316.tsc \
		"${DISTDIR}"/europaclipper_00317.tsc \
		"${DISTDIR}"/europaclipper_00318.tsc \
		"${DISTDIR}"/europaclipper_00319.tsc \
		"${DISTDIR}"/europaclipper_00320.tsc \
		"${DISTDIR}"/europaclipper_00321.tsc \
		"${DISTDIR}"/europaclipper_00322.tsc \
		"${DISTDIR}"/europaclipper_00323.tsc \
		"${DISTDIR}"/europaclipper_00324.tsc \
		"${DISTDIR}"/europaclipper_00325.tsc \
		"${DISTDIR}"/europaclipper_00326.tsc \
		"${DISTDIR}"/europaclipper_00327.tsc \
		"${DISTDIR}"/europaclipper_00328.tsc \
		"${DISTDIR}"/europaclipper_00329.tsc \
		"${DISTDIR}"/europaclipper_00330.tsc \
		"${DISTDIR}"/europaclipper_00331.tsc \
		"${DISTDIR}"/europaclipper_00332.tsc \
		"${DISTDIR}"/europaclipper_00333.tsc \
		"${DISTDIR}"/europaclipper_00334.tsc \
		"${DISTDIR}"/europaclipper_00335.tsc \
		"${DISTDIR}"/europaclipper_00336.tsc \
		"${DISTDIR}"/europaclipper_00337.tsc \
		"${DISTDIR}"/europaclipper_00338.tsc \
		"${DISTDIR}"/europaclipper_00339.tsc \
		"${DISTDIR}"/europaclipper_00340.tsc \
		"${DISTDIR}"/europaclipper_00341.tsc \
		"${DISTDIR}"/europaclipper_00342.tsc \
		"${DISTDIR}"/europaclipper_00343.tsc \
		"${DISTDIR}"/europaclipper_00344.tsc \
		"${DISTDIR}"/europaclipper_00345.tsc \
		"${DISTDIR}"/europaclipper_00346.tsc \
		"${DISTDIR}"/europaclipper_00347.tsc \
		"${DISTDIR}"/europaclipper_00348.tsc \
		"${DISTDIR}"/europaclipper_00349.tsc \
		"${DISTDIR}"/europaclipper_00350.tsc \
		"${DISTDIR}"/europaclipper_00351.tsc \
		"${DISTDIR}"/europaclipper_00352.tsc \
		"${DISTDIR}"/europaclipper_00353.tsc \
		"${DISTDIR}"/europaclipper_00354.tsc \
		"${DISTDIR}"/europaclipper_00355.tsc \
		"${DISTDIR}"/europaclipper_00356.tsc \
		"${DISTDIR}"/europaclipper_00357.tsc \
		"${DISTDIR}"/europaclipper_00358.tsc \
		"${DISTDIR}"/europaclipper_00359.tsc \
		"${DISTDIR}"/europaclipper_00360.tsc \
		"${DISTDIR}"/europaclipper_00361.tsc \
		"${DISTDIR}"/europaclipper_00362.tsc \
		"${DISTDIR}"/europaclipper_00363.tsc \
		"${DISTDIR}"/europaclipper_00364.tsc \
		"${DISTDIR}"/europaclipper_00365.tsc \
		"${DISTDIR}"/europaclipper_00366.tsc \
		"${DISTDIR}"/europaclipper_00367.tsc \
		"${DISTDIR}"/europaclipper_00368.tsc \
		"${DISTDIR}"/europaclipper_00369.tsc \
		"${DISTDIR}"/europaclipper_00370.tsc \
		"${DISTDIR}"/europaclipper_00371.tsc \
		"${DISTDIR}"/europaclipper_00372.tsc \
		"${DISTDIR}"/europaclipper_00373.tsc \
		"${DISTDIR}"/europaclipper_00374.tsc \
		"${DISTDIR}"/europaclipper_00375.tsc \
		"${DISTDIR}"/europaclipper_00376.tsc \
		"${DISTDIR}"/europaclipper_00377.tsc \
		"${DISTDIR}"/europaclipper_00378.tsc \
		"${DISTDIR}"/europaclipper_00379.tsc \
		"${DISTDIR}"/europaclipper_00380.tsc \
		"${DISTDIR}"/europaclipper_00381.tsc \
		"${DISTDIR}"/europaclipper_00382.tsc \
		"${DISTDIR}"/europaclipper_00383.tsc \
		"${DISTDIR}"/europaclipper_00384.tsc \
		"${DISTDIR}"/europaclipper_00385.tsc \
		"${DISTDIR}"/europaclipper_00386.tsc \
		"${DISTDIR}"/europaclipper_00387.tsc \
		"${DISTDIR}"/europaclipper_00388.tsc \
		"${DISTDIR}"/europaclipper_00389.tsc \
		"${DISTDIR}"/europaclipper_00390.tsc \
		"${DISTDIR}"/europaclipper_00391.tsc \
		"${DISTDIR}"/europaclipper_00392.tsc \
		"${DISTDIR}"/europaclipper_00393.tsc \
		"${DISTDIR}"/europaclipper_00394.tsc \
		"${DISTDIR}"/europaclipper_00395.tsc \
		"${DISTDIR}"/europaclipper_00396.tsc \
		"${DISTDIR}"/europaclipper_00397.tsc \
		"${DISTDIR}"/europaclipper_00398.tsc \
		"${DISTDIR}"/europaclipper_00399.tsc \
		"${DISTDIR}"/europaclipper_00400.tsc \
		"${DISTDIR}"/europaclipper_00401.tsc \
		"${DISTDIR}"/europaclipper_00402.tsc \
		"${DISTDIR}"/europaclipper_00403.tsc \
		"${DISTDIR}"/europaclipper_00404.tsc \
		"${DISTDIR}"/europaclipper_00405.tsc \
		"${DISTDIR}"/europaclipper_00406.tsc \
		"${DISTDIR}"/europaclipper_00407.tsc \
		"${DISTDIR}"/europaclipper_00408.tsc \
		"${DISTDIR}"/europaclipper_00409.tsc \
		"${DISTDIR}"/europaclipper_00410.tsc \
		"${DISTDIR}"/europaclipper_00411.tsc \
		"${DISTDIR}"/europaclipper_00412.tsc \
		"${DISTDIR}"/europaclipper_00413.tsc \
		"${DISTDIR}"/europaclipper_00414.tsc \
		"${DISTDIR}"/europaclipper_00415.tsc \
		"${DISTDIR}"/europaclipper_00416.tsc \
		"${DISTDIR}"/europaclipper_00417.tsc \
		"${DISTDIR}"/europaclipper_00418.tsc \
		"${DISTDIR}"/europaclipper_00419.tsc \
		"${DISTDIR}"/europaclipper_00420.tsc \
		"${DISTDIR}"/europaclipper_00421.tsc \
		"${DISTDIR}"/europaclipper_00422.tsc \
		"${DISTDIR}"/europaclipper_00423.tsc \
		"${DISTDIR}"/clipper_dss_v01.ti \
		"${DISTDIR}"/clipper_ecm_v00.ti \
		"${DISTDIR}"/clipper_eis_v06.ti \
		"${DISTDIR}"/clipper_eis_v07.ti \
		"${DISTDIR}"/clipper_ethemis_v06.ti \
		"${DISTDIR}"/clipper_ethemis_v07.ti \
		"${DISTDIR}"/clipper_fb_v03.ti \
		"${DISTDIR}"/clipper_hga_v02.ti \
		"${DISTDIR}"/clipper_lga_v03.ti \
		"${DISTDIR}"/clipper_maspex_v05.ti \
		"${DISTDIR}"/clipper_mga_v02.ti \
		"${DISTDIR}"/clipper_mise_v04.ti \
		"${DISTDIR}"/clipper_mise_v05.ti \
		"${DISTDIR}"/clipper_pims_v02.ti \
		"${DISTDIR}"/clipper_reason_v03.ti \
		"${DISTDIR}"/clipper_st_v05.ti \
		"${DISTDIR}"/clipper_suda_v02.ti \
		"${DISTDIR}"/clipper_uvs_v07.ti \
		"${DISTDIR}"/clipper_uvs_v08.ti \
		"${DISTDIR}"/clipper_uvs_v09.ti \
		"${DISTDIR}"/clipper_dyn_v06.tf \
		"${DISTDIR}"/clipper_stations_v01.tf \
		"${DISTDIR}"/clipper_v16.tf \
		"${DISTDIR}"/clipper_v17.tf \
		"${DISTDIR}"/earth_topo_260717.tf \
		"${DISTDIR}"/estrack_v04.tf \
		"${DISTDIR}"/clipper_sa_pa_241204_241205_sru_cal_v01.bc \
		"${DISTDIR}"/clipper_sa_pa_241213_241214_engineflushing_v01.bc \
		"${DISTDIR}"/clipper_sa_pa_251023_300410_cruise_bg_attitude_v01.bc \
		"${DISTDIR}"/clipper_sa_pa_251023_300426_cruise_bg_attitude.bc \
		"${DISTDIR}"/clipper_sa_pa_261112_261224_v20260521_171323_cruise019_batch1.bc \
		"${DISTDIR}"/clipper_sa_pa_261112_261224_v20260701_230638_cruise019_batch2.bc \
		"${DISTDIR}"/clipper_sa_pa_261112_261224_v20260915_020248_cruise019_batch3.bc \
		"${DISTDIR}"/clipper_sa_pb_241111_241212_v01.bc \
		"${DISTDIR}"/clipper_sa_pb_241212_250130_v01.bc \
		"${DISTDIR}"/clipper_sa_pb_241212_250130_v02.bc \
		"${DISTDIR}"/clipper_sa_pb_241212_250130_v03.bc \
		"${DISTDIR}"/clipper_sa_pb_250116_250315_v1.bc \
		"${DISTDIR}"/clipper_sa_pb_250212_250402_v01.bc \
		"${DISTDIR}"/clipper_sa_pb_250402_250514_v01.bc \
		"${DISTDIR}"/clipper_sa_pb_250402_250514_v02.bc \
		"${DISTDIR}"/clipper_sa_pb_250515_250626_v01.bc \
		"${DISTDIR}"/clipper_sa_pb_250515_250626_v02.bc \
		"${DISTDIR}"/clipper_sa_pb_261001_261112_v01.bc \
		"${DISTDIR}"/clipper_sa_pb_261001_261112_v02.bc \
		"${DISTDIR}"/clipper_sa_pb_261112_261224_v01.bc \
		"${DISTDIR}"/clipper_sa_pb_261112_261224_v02.bc \
		"${DISTDIR}"/clipper_sa_pb_261112_261224_v20261020_174945_cruise019_pass1.bc \
		"${DISTDIR}"/clipper_sa_pb_261224_270204_v01.bc \
		"${DISTDIR}"/clipper_sa_pb_261224_270204_v02.bc \
		"${DISTDIR}"/clipper_sa_pd_241204_241204_sadahealthcheck_v01.bc \
		"${DISTDIR}"/clipper_sa_pd_250213_250403_cruise004_mars_fb_campaign_MANUAL_CHANGE_RCS_v01.bc \
		"${DISTDIR}"/clipper_sa_pd_250213_250403_cruise004_mars_fb_campaign_v01.bc \
		"${DISTDIR}"/clipper_sa_pd_250228_250302_mars_att_MANUAL_CHANGE_RCS_v01.bc \
		"${DISTDIR}"/clipper_sa_pd_250402_250425_ccr8517_disable_imu_cal_v01.bc \
		"${DISTDIR}"/clipper_sa_pd_250520_250520_ccr8926_outer_cruise_imu_cal_v01.bc \
		"${DISTDIR}"/clipper_sa_rq_241015_241017_24day290_24day293_v02.bc \
		"${DISTDIR}"/clipper_sa_rq_241015_241017_day290_v01.bc \
		"${DISTDIR}"/clipper_sa_rq_241016_241019_24290_v03.bc \
		"${DISTDIR}"/clipper_sa_rq_241016_241019_24day290_24day293_v02.bc \
		"${DISTDIR}"/clipper_sa_rq_241020_241026_24294_v03.bc \
		"${DISTDIR}"/clipper_sa_rq_241020_241026_24day294_24day300_v02.bc \
		"${DISTDIR}"/clipper_sa_rq_241027_241102_24301_v03.bc \
		"${DISTDIR}"/clipper_sa_rq_241027_241102_24day301_24day307_v02.bc \
		"${DISTDIR}"/clipper_sa_rq_241103_241109_24308_v03.bc \
		"${DISTDIR}"/clipper_sa_rq_241103_241109_24day308_24day314_v02.bc \
		"${DISTDIR}"/clipper_sa_rq_241110_241116_24315_v02.bc \
		"${DISTDIR}"/clipper_sa_rq_241110_241116_24day315_24day321_v01.bc \
		"${DISTDIR}"/clipper_sa_rq_241117_241123_24322_v02.bc \
		"${DISTDIR}"/clipper_sa_rq_241117_241123_24day322_24day328_v01.bc \
		"${DISTDIR}"/clipper_sa_rq_241124_241130_24329_v02.bc \
		"${DISTDIR}"/clipper_sa_rq_241124_241130_24day329_24day335_v01.bc \
		"${DISTDIR}"/clipper_sa_rq_241201_241207_24336_v02.bc \
		"${DISTDIR}"/clipper_sa_rq_241201_241207_24day336_24day342_v01.bc \
		"${DISTDIR}"/clipper_sa_rq_241208_241214_24343_v02.bc \
		"${DISTDIR}"/clipper_sa_rq_241208_241214_24day343_24day349_v01.bc \
		"${DISTDIR}"/clipper_sa_rq_241215_241221_24350_v02.bc \
		"${DISTDIR}"/clipper_sa_rq_241215_241221_24day350_24day356_v01.bc \
		"${DISTDIR}"/clipper_sa_rq_241222_241228_24357_v02.bc \
		"${DISTDIR}"/clipper_sa_rq_241222_241228_24day357_24day363_v01.bc \
		"${DISTDIR}"/clipper_sa_rq_241229_250104_24364_v02.bc \
		"${DISTDIR}"/clipper_sa_rq_241229_250104_24day364_25day004_v01.bc \
		"${DISTDIR}"/clipper_sa_rq_250223_250301_25054_v02.bc \
		"${DISTDIR}"/clipper_sa_rq_250223_250301_25day054_25day060_v01.bc \
		"${DISTDIR}"/clipper_sa_rq_250228_250302_mga_v01.bc \
		"${DISTDIR}"/clipper_sa_rq_250302_250308_25061_v01.bc \
		"${DISTDIR}"/clipper_sa_rq_250309_250315_25068_v01.bc \
		"${DISTDIR}"/clipper_sa_rq_250316_250322_25075_v01.bc \
		"${DISTDIR}"/clipper_sa_rq_250323_250329_25082_v01.bc \
		"${DISTDIR}"/clipper_sa_rq_250330_250405_25089_v01.bc \
		"${DISTDIR}"/clipper_sa_rq_250406_250412_25096_v01.bc \
		"${DISTDIR}"/clipper_sa_rq_250413_250419_25103_v01.bc \
		"${DISTDIR}"/clipper_sa_rq_250420_250426_25110_v01.bc \
		"${DISTDIR}"/clipper_sa_rq_250427_250503_25117_v01.bc \
		"${DISTDIR}"/clipper_sa_rq_250504_250510_25124_v01.bc \
		"${DISTDIR}"/clipper_sa_rq_250511_250517_25131_v01.bc \
		"${DISTDIR}"/clipper_sa_rq_250518_250524_25138_v01.bc \
		"${DISTDIR}"/clipper_sa_rq_250525_250531_25145_v01.bc \
		"${DISTDIR}"/clipper_sa_rq_261101_261107_26305_v01.bc \
		"${DISTDIR}"/clipper_sa_rq_261108_261114_26312_v01.bc \
		"${DISTDIR}"/clipper_sa_rq_261115_261121_26319_v01.bc \
		"${DISTDIR}"/clipper_sa_rq_261122_261128_26326_v01.bc \
		"${DISTDIR}"/clipper_sa_rq_261129_261205_26333_v01.bc \
		"${DISTDIR}"/clipper_sc_pa_241204_241205_sru_cal_v01.bc \
		"${DISTDIR}"/clipper_sc_pa_241213_241214_engineflushing_v01.bc \
		"${DISTDIR}"/clipper_sc_pa_251023_300410_cruise_bg_attitude_v01.bc \
		"${DISTDIR}"/clipper_sc_pa_251023_300426_cruise_bg_attitude.bc \
		"${DISTDIR}"/clipper_sc_pa_261112_261224_v20260521_171323_cruise019_batch1.bc \
		"${DISTDIR}"/clipper_sc_pa_261112_261224_v20260701_230638_cruise019_batch2.bc \
		"${DISTDIR}"/clipper_sc_pa_261112_261224_v20260915_020248_cruise019_batch3.bc \
		"${DISTDIR}"/clipper_sc_pb_241111_241212_v01.bc \
		"${DISTDIR}"/clipper_sc_pb_241212_250130_v01.bc \
		"${DISTDIR}"/clipper_sc_pb_241212_250130_v02.bc \
		"${DISTDIR}"/clipper_sc_pb_241212_250130_v03.bc \
		"${DISTDIR}"/clipper_sc_pb_250116_250315_v1.bc \
		"${DISTDIR}"/clipper_sc_pb_250212_250402_v01.bc \
		"${DISTDIR}"/clipper_sc_pb_250402_250514_v01.bc \
		"${DISTDIR}"/clipper_sc_pb_250402_250514_v02.bc \
		"${DISTDIR}"/clipper_sc_pb_250515_250626_v01.bc \
		"${DISTDIR}"/clipper_sc_pb_250515_250626_v02.bc \
		"${DISTDIR}"/clipper_sc_pb_261001_261112_v01.bc \
		"${DISTDIR}"/clipper_sc_pb_261001_261112_v02.bc \
		"${DISTDIR}"/clipper_sc_pb_261112_261224_v01.bc \
		"${DISTDIR}"/clipper_sc_pb_261112_261224_v02.bc \
		"${DISTDIR}"/clipper_sc_pb_261112_261224_v20261020_174945_cruise019_pass1.bc \
		"${DISTDIR}"/clipper_sc_pb_261224_270204_v01.bc \
		"${DISTDIR}"/clipper_sc_pb_261224_270204_v02.bc \
		"${DISTDIR}"/clipper_sc_pd_241204_241204_sadahealthcheck_v01.bc \
		"${DISTDIR}"/clipper_sc_pd_250213_250403_cruise004_mars_fb_campaign_MANUAL_CHANGE_RCS_v01.bc \
		"${DISTDIR}"/clipper_sc_pd_250213_250403_cruise004_mars_fb_campaign_v01.bc \
		"${DISTDIR}"/clipper_sc_pd_250228_250302_mars_att_MANUAL_CHANGE_RCS_v01.bc \
		"${DISTDIR}"/clipper_sc_pd_250402_250425_ccr8517_disable_imu_cal_v01.bc \
		"${DISTDIR}"/clipper_sc_pd_250520_250520_ccr8926_outer_cruise_imu_cal_v01.bc \
		"${DISTDIR}"/clipper_sc_rq_241014_241014_LaunchAscent_Thru_LV_Sep_v01.bc \
		"${DISTDIR}"/clipper_sc_rq_241014_241016_24day288_24day290_v01.bc \
		"${DISTDIR}"/clipper_sc_rq_241015_241017_24day290_24day293_v02.bc \
		"${DISTDIR}"/clipper_sc_rq_241015_241017_day290_v01.bc \
		"${DISTDIR}"/clipper_sc_rq_241016_241019_24290_v03.bc \
		"${DISTDIR}"/clipper_sc_rq_241016_241019_24day290_24day293_v02.bc \
		"${DISTDIR}"/clipper_sc_rq_241020_241026_24294_v03.bc \
		"${DISTDIR}"/clipper_sc_rq_241020_241026_24day294_24day300_v02.bc \
		"${DISTDIR}"/clipper_sc_rq_241027_241102_24301_v03.bc \
		"${DISTDIR}"/clipper_sc_rq_241027_241102_24day301_24day307_v02.bc \
		"${DISTDIR}"/clipper_sc_rq_241103_241109_24308_v03.bc \
		"${DISTDIR}"/clipper_sc_rq_241103_241109_24day308_24day314_v02.bc \
		"${DISTDIR}"/clipper_sc_rq_241110_241116_24315_v02.bc \
		"${DISTDIR}"/clipper_sc_rq_241110_241116_24day315_24day321_v01.bc \
		"${DISTDIR}"/clipper_sc_rq_241117_241123_24322_v02.bc \
		"${DISTDIR}"/clipper_sc_rq_241117_241123_24day322_24day328_v01.bc \
		"${DISTDIR}"/clipper_sc_rq_241124_241130_24329_v02.bc \
		"${DISTDIR}"/clipper_sc_rq_241124_241130_24day329_24day335_v01.bc \
		"${DISTDIR}"/clipper_sc_rq_241201_241207_24336_v02.bc \
		"${DISTDIR}"/clipper_sc_rq_241201_241207_24day336_24day342_v01.bc \
		"${DISTDIR}"/clipper_sc_rq_241208_241214_24343_v02.bc \
		"${DISTDIR}"/clipper_sc_rq_241208_241214_24day343_24day349_v01.bc \
		"${DISTDIR}"/clipper_sc_rq_241215_241221_24350_v02.bc \
		"${DISTDIR}"/clipper_sc_rq_241215_241221_24day350_24day356_v01.bc \
		"${DISTDIR}"/clipper_sc_rq_241222_241228_24357_v02.bc \
		"${DISTDIR}"/clipper_sc_rq_241222_241228_24day357_24day363_v01.bc \
		"${DISTDIR}"/clipper_sc_rq_241229_250104_24364_v02.bc \
		"${DISTDIR}"/clipper_sc_rq_241229_250104_24day364_25day004_v01.bc \
		"${DISTDIR}"/clipper_sc_rq_250223_250301_25054_v02.bc \
		"${DISTDIR}"/clipper_sc_rq_250223_250301_25day054_25day060_v01.bc \
		"${DISTDIR}"/clipper_sc_rq_250228_250302_mga_v01.bc \
		"${DISTDIR}"/clipper_sc_rq_250302_250308_25061_v01.bc \
		"${DISTDIR}"/clipper_sc_rq_250309_250315_25068_v01.bc \
		"${DISTDIR}"/clipper_sc_rq_250316_250322_25075_v01.bc \
		"${DISTDIR}"/clipper_sc_rq_250323_250329_25082_v01.bc \
		"${DISTDIR}"/clipper_sc_rq_250330_250405_25089_v01.bc \
		"${DISTDIR}"/clipper_sc_rq_250406_250412_25096_v01.bc \
		"${DISTDIR}"/clipper_sc_rq_250413_250419_25103_v01.bc \
		"${DISTDIR}"/clipper_sc_rq_250420_250426_25110_v01.bc \
		"${DISTDIR}"/clipper_sc_rq_250427_250503_25117_v01.bc \
		"${DISTDIR}"/clipper_sc_rq_250504_250510_25124_v01.bc \
		"${DISTDIR}"/clipper_sc_rq_250511_250517_25131_v01.bc \
		"${DISTDIR}"/clipper_sc_rq_250518_250524_25138_v01.bc \
		"${DISTDIR}"/clipper_sc_rq_250525_250531_25145_v01.bc \
		"${DISTDIR}"/clipper_sc_rq_261101_261107_26305_v01.bc \
		"${DISTDIR}"/clipper_sc_rq_261108_261114_26312_v01.bc \
		"${DISTDIR}"/clipper_sc_rq_261115_261121_26319_v01.bc \
		"${DISTDIR}"/clipper_sc_rq_261122_261128_26326_v01.bc \
		"${DISTDIR}"/clipper_sc_rq_261129_261205_26333_v01.bc
}
