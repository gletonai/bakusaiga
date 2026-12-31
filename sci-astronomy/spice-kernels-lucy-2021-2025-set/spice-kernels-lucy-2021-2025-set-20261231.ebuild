# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="JPL NAIF SPICE Lucy launch, Earth flyby, Dinkinesh and Donaldjohanson windows"
HOMEPAGE="https://naif.jpl.nasa.gov/naif/data.html"
SRC_URI="
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_100101_500216_250414_leuc_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_100101_500216_250414_leuc_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_100101_500216_250414_orus_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_100101_500216_250414_orus_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211016_211023_211016_od001-N_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211016_211023_211016_od001-N_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211016_211123_211017_od002-N_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211016_211123_211017_od002-N_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211016_211217_211017_od003-N_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211016_211217_211017_od003-N_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211016_220301_211104_od004-N_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211016_220301_211104_od004-N_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211016_220601_211222_od005-N_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211016_220601_211222_od005-N_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211016_230101_220206_od007-N_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211016_230101_220206_od007-N_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211016_230101_220213_od008-N_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211016_230101_220213_od008-N_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211016_230101_220328_od010-N_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211016_230101_220328_od010-N_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211016_330313_260731_OD100-R-DSM3-P-TCM37a-P_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211016_330313_260731_OD100-R-DSM3-P-TCM37a-P_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211016_330313_260731_OD100-R-DSM3-P-TCM37a-P_v2.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211016_330313_260731_OD100-R-DSM3-P-TCM37a-P_v2.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211016_330313_260731_OD100-R-DSM3-P-TCM37a-P_v3.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211016_330313_260731_OD100-R-DSM3-P-TCM37a-P_v3.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211016_330324-R-TCM1-P-TCM36-P_M60_FMA_v4.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211016_330324-R-TCM1-P-TCM36-P_M60_FMA_v4.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211016_330401_230718_OD039-R-TCM08c-P-TCM36-P_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211016_330401_230718_OD039-R-TCM08c-P-TCM36-P_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211016_330401_231024_OD048-R-DSM2A-P-TCM36-P_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211016_330401_231024_OD048-R-DSM2A-P-TCM36-P_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211016_330401_231129_OD051-R-DSM2A-F-TCM36-P_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211016_330401_231129_OD051-R-DSM2A-F-TCM36-P_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211016_330402-R-TCM1-P-TCM36-P_20211016M40_BET_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211016_330402-R-TCM1-P-TCM36-P_20211016M40_BET_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211016_330402-R-TCM1-P-TCM36-P_20211016P00_BET_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211016_330402-R-TCM1-P-TCM36-P_20211016P00_BET_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211016_330402-R-TCM1-P-TCM36-P_20211016P00_FMA_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211016_330402-R-TCM1-P-TCM36-P_20211016P00_FMA_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211016_330402_220131_od006-R-TCM02a-P-TCM36-P_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211016_330402_220131_od006-R-TCM02a-P-TCM36-P_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211016_330402_220328_OD010-R-DSM1-P-TCM36-P_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211016_330402_220328_OD010-R-DSM1-P-TCM36-P_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211016_330402_240718_OD070-R-TCM11-P-TCM37-P_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211016_330402_240718_OD070-R-TCM11-P-TCM37-P_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211016_330402_250610_OD092-R-MEF2-P-TCM37a-P_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211016_330402_250610_OD092-R-MEF2-P-TCM37a-P_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211016_330402_250610_OD092-R-MEF2-P-TCM37a-P_v2.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211016_330402_250610_OD092-R-MEF2-P-TCM37a-P_v2.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211016_330402_250610_OD092-R-MEF2-P-TCM37a-P_v3.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211016_330402_250610_OD092-R-MEF2-P-TCM37a-P_v3.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211016_330402_250730_OD093-R-MEF2-P-TCM37a-P_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211016_330402_250730_OD093-R-MEF2-P-TCM37a-P_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211016_330403_211021_od003-R-TCM3-P-TCM36-P_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211016_330403_211021_od003-R-TCM3-P-TCM36-P_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211016_330403_211021_od003-R-TCM3-P-TCM36-P_v2.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211016_330403_211021_od003-R-TCM3-P-TCM36-P_v2.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211016_330403_230131_OD032-R-TCM08a-P-TCM36-P_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211016_330403_230131_OD032-R-TCM08a-P-TCM36-P_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211016_330403_230131_OD032-R-TCM08a-P-TCM36-P_v2.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211016_330403_230131_OD032-R-TCM08a-P-TCM36-P_v2.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211016_330403_230131_OD032-R-TCM08a-P-TCM36-P_v3.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211016_330403_230131_OD032-R-TCM08a-P-TCM36-P_v3.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211017_330402-R-TCM1-P-TCM36-P_20211017P00_BET_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211017_330402-R-TCM1-P-TCM36-P_20211017P00_BET_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211017_330402-R-TCM1-P-TCM36-P_20211017P00_FMA_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211017_330402-R-TCM1-P-TCM36-P_20211017P00_FMA_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211017_330402-R-TCM1-P-TCM36-P_20211017P00_FMA_v2.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211017_330402-R-TCM1-P-TCM36-P_20211017P00_FMA_v2.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211018_330402-R-TCM1-P-TCM36-P_20211018P00_BET_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211018_330402-R-TCM1-P-TCM36-P_20211018P00_BET_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211018_330402-R-TCM1-P-TCM36-P_20211018P00_FMA_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211018_330402-R-TCM1-P-TCM36-P_20211018P00_FMA_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211018_330402-R-TCM1-P-TCM36-P_20211018P00_FMA_v2.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211018_330402-R-TCM1-P-TCM36-P_20211018P00_FMA_v2.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211019_330402-R-TCM1-P-TCM36-P_20211019P00_BET_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211019_330402-R-TCM1-P-TCM36-P_20211019P00_BET_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211019_330402-R-TCM1-P-TCM36-P_20211019P00_FMA_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211019_330402-R-TCM1-P-TCM36-P_20211019P00_FMA_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211019_330402-R-TCM1-P-TCM36-P_20211019P00_FMA_v2.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211019_330402-R-TCM1-P-TCM36-P_20211019P00_FMA_v2.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211020_330402-R-TCM1-P-TCM36-P_20211020P00_BET_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211020_330402-R-TCM1-P-TCM36-P_20211020P00_BET_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211020_330402-R-TCM1-P-TCM36-P_20211020P00_FMA_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211020_330402-R-TCM1-P-TCM36-P_20211020P00_FMA_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211020_330402-R-TCM1-P-TCM36-P_20211020P00_FMA_v2.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211020_330402-R-TCM1-P-TCM36-P_20211020P00_FMA_v2.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211021_330402-R-TCM1-P-TCM36-P_20211021P00_BET_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211021_330402-R-TCM1-P-TCM36-P_20211021P00_BET_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211021_330402-R-TCM1-P-TCM36-P_20211021P00_FMA_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211021_330402-R-TCM1-P-TCM36-P_20211021P00_FMA_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211021_330402-R-TCM1-P-TCM36-P_20211021P00_FMA_v2.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211021_330402-R-TCM1-P-TCM36-P_20211021P00_FMA_v2.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211022_330402-R-TCM1-P-TCM36-P_20211022P00_BET_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211022_330402-R-TCM1-P-TCM36-P_20211022P00_BET_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211022_330402-R-TCM1-P-TCM36-P_20211022P00_FMA_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211022_330402-R-TCM1-P-TCM36-P_20211022P00_FMA_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211022_330402-R-TCM1-P-TCM36-P_20211022P00_FMA_v2.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211022_330402-R-TCM1-P-TCM36-P_20211022P00_FMA_v2.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211023_330402-R-TCM1-P-TCM36-P_20211023P00_BET_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211023_330402-R-TCM1-P-TCM36-P_20211023P00_BET_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211023_330402-R-TCM1-P-TCM36-P_20211023P00_FMA_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211023_330402-R-TCM1-P-TCM36-P_20211023P00_FMA_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211023_330402-R-TCM1-P-TCM36-P_20211023P00_FMA_v2.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211023_330402-R-TCM1-P-TCM36-P_20211023P00_FMA_v2.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211024_330402-R-TCM1-P-TCM36-P_20211024P00_BET_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211024_330402-R-TCM1-P-TCM36-P_20211024P00_BET_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211024_330402-R-TCM1-P-TCM36-P_20211024P00_FMA_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211024_330402-R-TCM1-P-TCM36-P_20211024P00_FMA_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211024_330402-R-TCM1-P-TCM36-P_20211024P00_FMA_v2.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211024_330402-R-TCM1-P-TCM36-P_20211024P00_FMA_v2.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211025_330402-R-TCM1-P-TCM36-P_20211025P00_BET_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211025_330402-R-TCM1-P-TCM36-P_20211025P00_BET_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211025_330402-R-TCM1-P-TCM36-P_20211025P00_FMA_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211025_330402-R-TCM1-P-TCM36-P_20211025P00_FMA_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211025_330402-R-TCM1-P-TCM36-P_20211025P00_FMA_v2.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_211025_330402-R-TCM1-P-TCM36-P_20211025P00_FMA_v2.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_230401_231105_230511_od036-N_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_230401_231105_230511_od036-N_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_230401_231108_230530_od037-N-TCM08b-I_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_230401_231108_230530_od037-N-TCM08b-I_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_230430_231108_230316_od033-N-TCM08a-I_v2.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_230430_231108_230316_od033-N-TCM08a-I_v2.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_230509_231108_230421_od034-N-TCM08a-P_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_230509_231108_230421_od034-N-TCM08a-P_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_230509_231108_230426_od035-N-TCM08a-F_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_230509_231108_230426_od035-N-TCM08a-F_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_230815_240201_231107_od049-N_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_230815_240201_231107_od049-N_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_230901_231108_230914_od042-N-TCM08c-I_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_230901_231108_230914_od042-N-TCM08c-I_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_230901_231108_230920_od043-N-TCM08c-P_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_230901_231108_230920_od043-N-TCM08c-P_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_230901_231108_230925_od044-N-TCM08c-F_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_230901_231108_230925_od044-N-TCM08c-F_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_230901_231108_231005_od046-N-TCM08d-I_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_230901_231108_231005_od046-N-TCM08d-I_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_231201_241214_231129_od051-N-DSM2A-F-DSM2B-F_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_231201_241214_231129_od051-N-DSM2A-F-DSM2B-F_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_231201_241214_231129_od051-N-DSM2A-F-DSM2B-F_v2.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_231201_241214_231129_od051-N-DSM2A-F-DSM2B-F_v2.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_231201_241223_231107_od049-N-DSM2A-P-DSM2B-P_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_231201_241223_231107_od049-N-DSM2A-P-DSM2B-P_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_240130_241214_240122_od052-N-DSM2A-F-DSM2B-F_v3.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_240130_241214_240122_od052-N-DSM2A-F-DSM2B-F_v3.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_240204_241213_240423_od064-N_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_240204_241213_240423_od064-N_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_240204_241214_240207_od056-N-TCM10-I_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_240204_241214_240207_od056-N-TCM10-I_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_240204_241214_240211_od057-N-TCM10-P_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_240204_241214_240211_od057-N-TCM10-P_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_240204_241214_240214_od058-N-TCM10-F_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_240204_241214_240214_od058-N-TCM10-F_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_240206_241214_240204_od055-N-TCM10-I_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_240206_241214_240204_od055-N-TCM10-I_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_240207_241213_221214_od030-T-DSM02-F_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_240207_241213_221214_od030-T-DSM02-F_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_240225_241214_240226_od059-N-TCM10a-I_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_240225_241214_240226_od059-N-TCM10a-I_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_240225_241214_240310_od062-N-TCM10a-F_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_240225_241214_240310_od062-N-TCM10a-F_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_240306_241214_240304_od061-N-TCM10a-P_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_240306_241214_240304_od061-N-TCM10a-P_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_240320_241214_240502_od065-N-TCM10b-F_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_240320_241214_240502_od065-N-TCM10b-F_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_240423_241214_240423_od064-N-TCM10b-P_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_240423_241214_240423_od064-N-TCM10b-P_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_241221_250421_241204_od078b-N-TCM13-I_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_241221_250421_241204_od078b-N-TCM13-I_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_241221_250421_241209_od079-N-TCM13-P-MEF1-I_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_241221_250421_241209_od079-N-TCM13-P-MEF1-I_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_241221_250421_241216_od080-N-TCM13-F-MEF1-I_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_241221_250421_241216_od080-N-TCM13-F-MEF1-I_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_250122_250421_250106_od081-N-MEF1-F-TCM14-I_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_250122_250421_250106_od081-N-MEF1-F-TCM14-I_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_250122_250421_250106_od081-N-MEF1-P-TCM14-I_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_250122_250421_250106_od081-N-MEF1-P-TCM14-I_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_250125_250521_250415_od089-N_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_250125_250521_250415_od089-N_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_250125_250521_250422_od090-N_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/spk/lcy_250125_250521_250422_od090-N_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/sclk/LUCY_SCLKSCET.00000.tsc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/sclk/LUCY_SCLKSCET.00001.tsc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/sclk/LUCY_SCLKSCET.00002.tsc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/sclk/LUCY_SCLKSCET.00003.tsc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/sclk/LUCY_SCLKSCET.00004.tsc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/sclk/LUCY_SCLKSCET.00005.tsc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/sclk/LUCY_SCLKSCET.00006.tsc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/sclk/LUCY_SCLKSCET.00007.tsc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/sclk/LUCY_SCLKSCET.00008.tsc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/sclk/LUCY_SCLKSCET.00009.tsc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/sclk/LUCY_SCLKSCET.00010.tsc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/sclk/LUCY_SCLKSCET.00011.tsc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/sclk/LUCY_SCLKSCET.00012.tsc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/sclk/LUCY_SCLKSCET.00013.tsc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/sclk/LUCY_SCLKSCET.00014.tsc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/sclk/LUCY_SCLKSCET.00015.tsc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/sclk/LUCY_SCLKSCET.00016.tsc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/sclk/LUCY_SCLKSCET.00017.tsc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/sclk/LUCY_SCLKSCET.00018.tsc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/sclk/LUCY_SCLKSCET.00019.tsc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/sclk/LUCY_SCLKSCET.00020.tsc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/sclk/LUCY_SCLKSCET.00021.tsc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/sclk/LUCY_SCLKSCET.00022.tsc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/sclk/LUCY_SCLKSCET.00023.tsc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/sclk/LUCY_SCLKSCET.00024.tsc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/sclk/LUCY_SCLKSCET.00025.tsc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/sclk/LUCY_SCLKSCET.00026.tsc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/sclk/LUCY_SCLKSCET.00027.tsc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/sclk/LUCY_SCLKSCET.00028.tsc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/sclk/LUCY_SCLKSCET.00029.tsc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/sclk/LUCY_SCLKSCET.00030.tsc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/sclk/LUCY_SCLKSCET.00031.tsc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/sclk/LUCY_SCLKSCET.00032.tsc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/sclk/LUCY_SCLKSCET.00033.tsc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/sclk/LUCY_SCLKSCET.00034.tsc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/sclk/LUCY_SCLKSCET.00035.tsc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/sclk/LUCY_SCLKSCET.00036.tsc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/sclk/LUCY_SCLKSCET.00037.tsc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/sclk/LUCY_SCLKSCET.00038.tsc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/sclk/LUCY_SCLKSCET.00039.tsc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/sclk/LUCY_SCLKSCET.00040.tsc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/pck/dinkinesh_v10.tpc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/pck/donaldjohanson_v10.tpc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/pck/donaldjohanson_v11.tpc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/pck/donaldjohanson_v12.tpc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/pck/eurybates_v10.tpc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/pck/eurybates_v11.tpc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/pck/leucus_v10.tpc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/pck/menoetius_v10.tpc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/pck/orus_v10.tpc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/pck/patroclus_v10.tpc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/pck/polymele_v10.tpc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/pck/polymele_v11.tpc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/pck/queta_v10.tpc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ik/lcy_lorri_v00.ti
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ik/lcy_lorri_v01.ti
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ik/lcy_lorri_v02.ti
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ik/lcy_lorri_v03.ti
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ik/lcy_lorri_v04.ti
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ik/lcy_ralph_v02.ti
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ik/lcy_ralph_v03.ti
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ik/lcy_ralph_v04.ti
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ik/lcy_struct_v00.ti
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ik/lcy_tes_v01.ti
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ik/lcy_ttcam_v00.ti
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ik/lcy_ttcam_v02.ti
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ik/lcy_ttcam_v03.ti
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ik/lcy_ttcam_v04.ti
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ik/lcy_ttcam_v05.ti
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/fk/lucy_v02.tf
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/fk/lucy_v03.tf
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/fk/lucy_v07.tf
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/fk/lucy_v08.tf
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/fk/lucy_v09.tf
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/fk/lucy_v10.tf
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/fk/lucy_v11.tf
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/fk/lucy_v12.tf
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/fk/lucy_v13.tf
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/fk/lucy_v14.tf
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/dsk/lcy_donj_k548_iso20m_v10.bds
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_p_230831_231101_dnky_sm123_od032_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_p_230831_231105_dnky_sm123tms_od032_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_p_230831_231105_dnky_sm123tms_od032_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_p_241113_241211_yb0042a_od070_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_p_241206_241211_tcm12_od078_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_p_241210_241214_ega2_od061_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_p_241211_241214_ega2_od051_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_p_241211_241214_ega2_od070_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_p_241211_241214_ega2_tcm12b_od070_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_p_241211_250108_ega2_od070_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_p_241212_241212_tcm12a_od070_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_p_241212_241212_tcm12b_od070_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_p_250327_250416_yb0048b_sm3_od070_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_p_250413_250413_tcm16_od086_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_p_250413_250414_tcm16_od087_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_p_250416_250424_tms_tef_dj_alt_od051_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_p_250416_250424_tms_tef_dj_od051_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_p_250416_250430_yb0049a_tms_tef_dj_od070_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_211019_211021_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_211019_211022_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_211020_211022_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_211020_211022_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_211020_211023_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_211021_211023_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_211021_211023_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_211021_211024_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_211022_211024_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_211022_211024_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_211022_211025_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_211023_211025_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_211023_211026_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_211024_211026_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_211024_211026_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_211024_211027_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_211025_211027_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_211025_211027_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_211025_211028_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_231024_231025_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_231024_231025_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_231024_231025_v03.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_231024_231025_v04.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_231024_231025_v05.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_231025_231026_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_231026_231027_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_231026_231027_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_231027_231028_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_231027_231028_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_231027_231028_v03.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_231027_231028_v04.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_231027_231028_v05.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_231028_231029_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_231028_231029_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_231029_231030_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_231030_231031_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_231031_231101_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_231101_231102_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_231102_231103_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_231103_231104_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_231103_231104_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_231104_231105_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_231104_231105_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_231105_231106_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_231105_231106_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_231105_231106_v03.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_231105_231106_v04.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_231106_231107_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_231107_231108_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_231108_231109_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_231109_231110_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_231110_231111_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_241204_241205_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_241204_241205_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_241205_241206_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_241205_241206_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_241206_241207_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_241206_241207_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_241207_241208_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_241207_241208_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_241207_241208_v03.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_241207_241208_v04.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_241207_241208_v05.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_241208_241209_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_241208_241209_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_241208_241209_v03.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_241208_241209_v04.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_241208_241209_v05.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_241209_241210_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_241209_241210_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_241209_241210_v03.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_241209_241210_v04.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_241209_241210_v05.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_241210_241211_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_241210_241211_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_241210_241211_v03.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_241210_241211_v04.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_241210_241211_v05.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_241211_241212_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_241211_241212_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_241211_241212_v03.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_241211_241212_v04.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_241211_241212_v05.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_241212_241213_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_241212_241213_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_241212_241213_v03.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_241212_241213_v04.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_241212_241213_v05.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_241213_241214_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_241213_241214_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_241213_241214_v03.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_241213_241214_v04.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_241213_241214_v05.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_241214_241215_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_241214_241215_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_241214_241215_v03.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_241214_241215_v04.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_241214_241215_v05.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_241215_241216_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_241215_241216_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_241215_241216_v03.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_241215_241216_v04.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_241216_241217_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_241217_241218_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_241218_241219_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_241219_241220_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_241219_241220_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_241220_241221_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_241220_241221_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_241220_241221_v03.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_250411_250412_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_250412_250413_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_250412_250413_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_250412_250413_v03.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_250412_250413_v04.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_250412_250413_v05.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_250413_250414_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_250413_250414_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_250413_250414_v03.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_250413_250414_v04.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_250413_250414_v05.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_250414_250415_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_250415_250416_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_250415_250416_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_250415_250416_v03.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_250415_250416_v04.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_250416_250417_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_250416_250417_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_250416_250417_v03.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_250416_250417_v04.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_250416_250417_v05.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_250417_250418_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_250417_250418_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_250417_250418_v03.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_250418_250419_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_250418_250419_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_250419_250420_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_250419_250420_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_250419_250420_v03.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_250419_250420_v04.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_250420_250421_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_250420_250421_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_250420_250421_v03.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_250420_250421_v04.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_250420_250421_v05.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_250421_250422_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_250421_250422_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_250422_250423_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_250422_250423_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_250422_250423_v03.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_250423_250424_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_250423_250424_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_250424_250425_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_250424_250425_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_250424_250425_v03.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_250424_250425_v04.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_250424_250425_v05.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_250425_250426_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_250426_250427_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_250427_250428_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_250428_250429_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_250428_250429_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_250428_250429_v03.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_250428_250429_v04.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_r_250428_250429_v05.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_rel_211018_211025_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_rel_211025_211101_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_rel_231023_231030_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_rel_231023_231030_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_rel_231030_231106_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_rel_231030_231106_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_rel_231106_231113_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_rel_231106_231113_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_rel_241202_241209_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_rel_241202_241209_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_rel_241209_241216_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_rel_241209_241216_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_rel_241216_241223_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_rel_241216_241223_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_rel_250407_250414_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_rel_250407_250414_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_rel_250407_250414_v03.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_rel_250414_250421_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_rel_250414_250421_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_rel_250421_250428_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_rel_250421_250428_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_rel_250428_250505_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ipp_rel_250428_250505_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ralph_r_231026_231103_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_ralph_r_250413_250423_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_p_230831_231101_dnky_sm123_od032_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_p_230831_231105_dnky_sm123tms_od032_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_p_230831_231105_dnky_sm123tms_od032_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_p_241113_241211_yb0042a_od070_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_p_241206_241211_tcm12_od078_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_p_241210_241214_ega2_od061_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_p_241211_241214_ega2_od051_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_p_241211_241214_ega2_od070_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_p_241211_241214_ega2_tcm12b_od070_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_p_241211_250108_ega2_od070_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_p_241212_241212_tcm12a_od070_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_p_241212_241212_tcm12b_od070_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_p_250327_250416_yb0048b_sm3_od070_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_p_250413_250413_tcm16_od086_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_p_250413_250414_tcm16_od087_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_p_250416_250424_tms_tef_dj_alt_od051_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_p_250416_250424_tms_tef_dj_od051_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_p_250416_250430_yb0049a_tms_tef_dj_od070_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_211016_211018_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_211016_211019_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_211018_211021_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_211019_211020_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_211019_211021_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_211019_211021_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_211019_211022_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_211020_211020_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_211020_211022_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_211020_211022_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_211020_211023_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_211021_211023_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_211021_211023_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_211021_211024_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_211022_211024_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_211022_211024_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_211022_211025_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_211023_211025_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_211023_211026_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_211024_211026_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_211024_211026_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_211024_211027_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_211025_211027_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_211025_211027_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_211025_211028_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_231024_231025_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_231024_231025_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_231024_231025_v03.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_231024_231025_v04.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_231024_231025_v05.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_231025_231026_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_231026_231027_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_231026_231027_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_231027_231028_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_231027_231028_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_231027_231028_v03.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_231027_231028_v04.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_231027_231028_v05.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_231028_231029_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_231028_231029_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_231029_231030_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_231030_231031_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_231031_231101_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_231101_231102_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_231102_231103_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_231103_231104_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_231103_231104_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_231104_231105_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_231104_231105_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_231105_231106_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_231105_231106_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_231105_231106_v03.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_231105_231106_v04.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_231106_231107_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_231107_231108_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_231108_231109_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_231109_231110_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_231110_231111_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_241204_241205_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_241204_241205_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_241205_241206_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_241205_241206_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_241206_241207_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_241206_241207_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_241207_241208_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_241207_241208_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_241207_241208_v03.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_241207_241208_v04.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_241207_241208_v05.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_241208_241209_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_241208_241209_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_241208_241209_v03.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_241208_241209_v04.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_241208_241209_v05.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_241209_241210_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_241209_241210_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_241209_241210_v03.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_241209_241210_v04.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_241209_241210_v05.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_241210_241211_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_241210_241211_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_241210_241211_v03.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_241210_241211_v04.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_241210_241211_v05.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_241211_241212_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_241211_241212_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_241211_241212_v03.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_241211_241212_v04.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_241211_241212_v05.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_241212_241213_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_241212_241213_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_241212_241213_v03.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_241212_241213_v04.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_241212_241213_v05.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_241213_241214_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_241213_241214_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_241213_241214_v03.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_241213_241214_v04.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_241213_241214_v05.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_241214_241215_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_241214_241215_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_241214_241215_v03.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_241214_241215_v04.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_241214_241215_v05.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_241215_241216_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_241215_241216_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_241215_241216_v03.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_241215_241216_v04.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_241216_241217_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_241217_241218_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_241218_241219_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_241219_241220_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_241219_241220_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_241220_241221_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_241220_241221_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_241220_241221_v03.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_250411_250412_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_250412_250413_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_250412_250413_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_250412_250413_v03.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_250412_250413_v04.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_250412_250413_v05.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_250413_250414_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_250413_250414_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_250413_250414_v03.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_250413_250414_v04.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_250413_250414_v05.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_250414_250415_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_250415_250416_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_250415_250416_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_250415_250416_v03.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_250415_250416_v04.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_250416_250417_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_250416_250417_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_250416_250417_v03.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_250416_250417_v04.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_250416_250417_v05.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_250417_250418_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_250417_250418_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_250417_250418_v03.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_250418_250419_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_250418_250419_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_250419_250420_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_250419_250420_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_250419_250420_v03.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_250419_250420_v04.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_250420_250421_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_250420_250421_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_250420_250421_v03.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_250420_250421_v04.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_250420_250421_v05.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_250421_250422_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_250421_250422_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_250422_250423_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_250422_250423_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_250422_250423_v03.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_250423_250424_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_250423_250424_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_250424_250425_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_250424_250425_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_250424_250425_v03.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_250424_250425_v04.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_250424_250425_v05.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_250425_250426_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_250426_250427_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_250427_250428_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_250428_250429_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_250428_250429_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_250428_250429_v03.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_250428_250429_v04.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_r_250428_250429_v05.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_rel_211018_211025_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_rel_211025_211101_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_rel_231023_231030_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_rel_231023_231030_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_rel_231030_231106_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_rel_231030_231106_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_rel_231106_231113_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_rel_231106_231113_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_rel_241202_241209_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_rel_241202_241209_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_rel_241209_241216_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_rel_241209_241216_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_rel_241216_241223_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_rel_241216_241223_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_rel_250407_250414_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_rel_250407_250414_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_rel_250407_250414_v03.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_rel_250414_250421_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_rel_250414_250421_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_rel_250421_250428_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_rel_250421_250428_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_rel_250428_250505_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/LUCY/kernels/ck/lcy_sc_rel_250428_250505_v02.bc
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
		"${DISTDIR}"/lcy_100101_500216_250414_leuc_v1.bsp \
		"${DISTDIR}"/lcy_100101_500216_250414_leuc_v1.bsp.lbl \
		"${DISTDIR}"/lcy_100101_500216_250414_orus_v1.bsp \
		"${DISTDIR}"/lcy_100101_500216_250414_orus_v1.bsp.lbl \
		"${DISTDIR}"/lcy_211016_211023_211016_od001-N_v1.bsp \
		"${DISTDIR}"/lcy_211016_211023_211016_od001-N_v1.bsp.lbl \
		"${DISTDIR}"/lcy_211016_211123_211017_od002-N_v1.bsp \
		"${DISTDIR}"/lcy_211016_211123_211017_od002-N_v1.bsp.lbl \
		"${DISTDIR}"/lcy_211016_211217_211017_od003-N_v1.bsp \
		"${DISTDIR}"/lcy_211016_211217_211017_od003-N_v1.bsp.lbl \
		"${DISTDIR}"/lcy_211016_220301_211104_od004-N_v1.bsp \
		"${DISTDIR}"/lcy_211016_220301_211104_od004-N_v1.bsp.lbl \
		"${DISTDIR}"/lcy_211016_220601_211222_od005-N_v1.bsp \
		"${DISTDIR}"/lcy_211016_220601_211222_od005-N_v1.bsp.lbl \
		"${DISTDIR}"/lcy_211016_230101_220206_od007-N_v1.bsp \
		"${DISTDIR}"/lcy_211016_230101_220206_od007-N_v1.bsp.lbl \
		"${DISTDIR}"/lcy_211016_230101_220213_od008-N_v1.bsp \
		"${DISTDIR}"/lcy_211016_230101_220213_od008-N_v1.bsp.lbl \
		"${DISTDIR}"/lcy_211016_230101_220328_od010-N_v1.bsp \
		"${DISTDIR}"/lcy_211016_230101_220328_od010-N_v1.bsp.lbl \
		"${DISTDIR}"/lcy_211016_330313_260731_OD100-R-DSM3-P-TCM37a-P_v1.bsp \
		"${DISTDIR}"/lcy_211016_330313_260731_OD100-R-DSM3-P-TCM37a-P_v1.bsp.lbl \
		"${DISTDIR}"/lcy_211016_330313_260731_OD100-R-DSM3-P-TCM37a-P_v2.bsp \
		"${DISTDIR}"/lcy_211016_330313_260731_OD100-R-DSM3-P-TCM37a-P_v2.bsp.lbl \
		"${DISTDIR}"/lcy_211016_330313_260731_OD100-R-DSM3-P-TCM37a-P_v3.bsp \
		"${DISTDIR}"/lcy_211016_330313_260731_OD100-R-DSM3-P-TCM37a-P_v3.bsp.lbl \
		"${DISTDIR}"/lcy_211016_330324-R-TCM1-P-TCM36-P_M60_FMA_v4.bsp \
		"${DISTDIR}"/lcy_211016_330324-R-TCM1-P-TCM36-P_M60_FMA_v4.bsp.lbl \
		"${DISTDIR}"/lcy_211016_330401_230718_OD039-R-TCM08c-P-TCM36-P_v1.bsp \
		"${DISTDIR}"/lcy_211016_330401_230718_OD039-R-TCM08c-P-TCM36-P_v1.bsp.lbl \
		"${DISTDIR}"/lcy_211016_330401_231024_OD048-R-DSM2A-P-TCM36-P_v1.bsp \
		"${DISTDIR}"/lcy_211016_330401_231024_OD048-R-DSM2A-P-TCM36-P_v1.bsp.lbl \
		"${DISTDIR}"/lcy_211016_330401_231129_OD051-R-DSM2A-F-TCM36-P_v1.bsp \
		"${DISTDIR}"/lcy_211016_330401_231129_OD051-R-DSM2A-F-TCM36-P_v1.bsp.lbl \
		"${DISTDIR}"/lcy_211016_330402-R-TCM1-P-TCM36-P_20211016M40_BET_v1.bsp \
		"${DISTDIR}"/lcy_211016_330402-R-TCM1-P-TCM36-P_20211016M40_BET_v1.bsp.lbl \
		"${DISTDIR}"/lcy_211016_330402-R-TCM1-P-TCM36-P_20211016P00_BET_v1.bsp \
		"${DISTDIR}"/lcy_211016_330402-R-TCM1-P-TCM36-P_20211016P00_BET_v1.bsp.lbl \
		"${DISTDIR}"/lcy_211016_330402-R-TCM1-P-TCM36-P_20211016P00_FMA_v1.bsp \
		"${DISTDIR}"/lcy_211016_330402-R-TCM1-P-TCM36-P_20211016P00_FMA_v1.bsp.lbl \
		"${DISTDIR}"/lcy_211016_330402_220131_od006-R-TCM02a-P-TCM36-P_v1.bsp \
		"${DISTDIR}"/lcy_211016_330402_220131_od006-R-TCM02a-P-TCM36-P_v1.bsp.lbl \
		"${DISTDIR}"/lcy_211016_330402_220328_OD010-R-DSM1-P-TCM36-P_v1.bsp \
		"${DISTDIR}"/lcy_211016_330402_220328_OD010-R-DSM1-P-TCM36-P_v1.bsp.lbl \
		"${DISTDIR}"/lcy_211016_330402_240718_OD070-R-TCM11-P-TCM37-P_v1.bsp \
		"${DISTDIR}"/lcy_211016_330402_240718_OD070-R-TCM11-P-TCM37-P_v1.bsp.lbl \
		"${DISTDIR}"/lcy_211016_330402_250610_OD092-R-MEF2-P-TCM37a-P_v1.bsp \
		"${DISTDIR}"/lcy_211016_330402_250610_OD092-R-MEF2-P-TCM37a-P_v1.bsp.lbl \
		"${DISTDIR}"/lcy_211016_330402_250610_OD092-R-MEF2-P-TCM37a-P_v2.bsp \
		"${DISTDIR}"/lcy_211016_330402_250610_OD092-R-MEF2-P-TCM37a-P_v2.bsp.lbl \
		"${DISTDIR}"/lcy_211016_330402_250610_OD092-R-MEF2-P-TCM37a-P_v3.bsp \
		"${DISTDIR}"/lcy_211016_330402_250610_OD092-R-MEF2-P-TCM37a-P_v3.bsp.lbl \
		"${DISTDIR}"/lcy_211016_330402_250730_OD093-R-MEF2-P-TCM37a-P_v1.bsp \
		"${DISTDIR}"/lcy_211016_330402_250730_OD093-R-MEF2-P-TCM37a-P_v1.bsp.lbl \
		"${DISTDIR}"/lcy_211016_330403_211021_od003-R-TCM3-P-TCM36-P_v1.bsp \
		"${DISTDIR}"/lcy_211016_330403_211021_od003-R-TCM3-P-TCM36-P_v1.bsp.lbl \
		"${DISTDIR}"/lcy_211016_330403_211021_od003-R-TCM3-P-TCM36-P_v2.bsp \
		"${DISTDIR}"/lcy_211016_330403_211021_od003-R-TCM3-P-TCM36-P_v2.bsp.lbl \
		"${DISTDIR}"/lcy_211016_330403_230131_OD032-R-TCM08a-P-TCM36-P_v1.bsp \
		"${DISTDIR}"/lcy_211016_330403_230131_OD032-R-TCM08a-P-TCM36-P_v1.bsp.lbl \
		"${DISTDIR}"/lcy_211016_330403_230131_OD032-R-TCM08a-P-TCM36-P_v2.bsp \
		"${DISTDIR}"/lcy_211016_330403_230131_OD032-R-TCM08a-P-TCM36-P_v2.bsp.lbl \
		"${DISTDIR}"/lcy_211016_330403_230131_OD032-R-TCM08a-P-TCM36-P_v3.bsp \
		"${DISTDIR}"/lcy_211016_330403_230131_OD032-R-TCM08a-P-TCM36-P_v3.bsp.lbl \
		"${DISTDIR}"/lcy_211017_330402-R-TCM1-P-TCM36-P_20211017P00_BET_v1.bsp \
		"${DISTDIR}"/lcy_211017_330402-R-TCM1-P-TCM36-P_20211017P00_BET_v1.bsp.lbl \
		"${DISTDIR}"/lcy_211017_330402-R-TCM1-P-TCM36-P_20211017P00_FMA_v1.bsp \
		"${DISTDIR}"/lcy_211017_330402-R-TCM1-P-TCM36-P_20211017P00_FMA_v1.bsp.lbl \
		"${DISTDIR}"/lcy_211017_330402-R-TCM1-P-TCM36-P_20211017P00_FMA_v2.bsp \
		"${DISTDIR}"/lcy_211017_330402-R-TCM1-P-TCM36-P_20211017P00_FMA_v2.bsp.lbl \
		"${DISTDIR}"/lcy_211018_330402-R-TCM1-P-TCM36-P_20211018P00_BET_v1.bsp \
		"${DISTDIR}"/lcy_211018_330402-R-TCM1-P-TCM36-P_20211018P00_BET_v1.bsp.lbl \
		"${DISTDIR}"/lcy_211018_330402-R-TCM1-P-TCM36-P_20211018P00_FMA_v1.bsp \
		"${DISTDIR}"/lcy_211018_330402-R-TCM1-P-TCM36-P_20211018P00_FMA_v1.bsp.lbl \
		"${DISTDIR}"/lcy_211018_330402-R-TCM1-P-TCM36-P_20211018P00_FMA_v2.bsp \
		"${DISTDIR}"/lcy_211018_330402-R-TCM1-P-TCM36-P_20211018P00_FMA_v2.bsp.lbl \
		"${DISTDIR}"/lcy_211019_330402-R-TCM1-P-TCM36-P_20211019P00_BET_v1.bsp \
		"${DISTDIR}"/lcy_211019_330402-R-TCM1-P-TCM36-P_20211019P00_BET_v1.bsp.lbl \
		"${DISTDIR}"/lcy_211019_330402-R-TCM1-P-TCM36-P_20211019P00_FMA_v1.bsp \
		"${DISTDIR}"/lcy_211019_330402-R-TCM1-P-TCM36-P_20211019P00_FMA_v1.bsp.lbl \
		"${DISTDIR}"/lcy_211019_330402-R-TCM1-P-TCM36-P_20211019P00_FMA_v2.bsp \
		"${DISTDIR}"/lcy_211019_330402-R-TCM1-P-TCM36-P_20211019P00_FMA_v2.bsp.lbl \
		"${DISTDIR}"/lcy_211020_330402-R-TCM1-P-TCM36-P_20211020P00_BET_v1.bsp \
		"${DISTDIR}"/lcy_211020_330402-R-TCM1-P-TCM36-P_20211020P00_BET_v1.bsp.lbl \
		"${DISTDIR}"/lcy_211020_330402-R-TCM1-P-TCM36-P_20211020P00_FMA_v1.bsp \
		"${DISTDIR}"/lcy_211020_330402-R-TCM1-P-TCM36-P_20211020P00_FMA_v1.bsp.lbl \
		"${DISTDIR}"/lcy_211020_330402-R-TCM1-P-TCM36-P_20211020P00_FMA_v2.bsp \
		"${DISTDIR}"/lcy_211020_330402-R-TCM1-P-TCM36-P_20211020P00_FMA_v2.bsp.lbl \
		"${DISTDIR}"/lcy_211021_330402-R-TCM1-P-TCM36-P_20211021P00_BET_v1.bsp \
		"${DISTDIR}"/lcy_211021_330402-R-TCM1-P-TCM36-P_20211021P00_BET_v1.bsp.lbl \
		"${DISTDIR}"/lcy_211021_330402-R-TCM1-P-TCM36-P_20211021P00_FMA_v1.bsp \
		"${DISTDIR}"/lcy_211021_330402-R-TCM1-P-TCM36-P_20211021P00_FMA_v1.bsp.lbl \
		"${DISTDIR}"/lcy_211021_330402-R-TCM1-P-TCM36-P_20211021P00_FMA_v2.bsp \
		"${DISTDIR}"/lcy_211021_330402-R-TCM1-P-TCM36-P_20211021P00_FMA_v2.bsp.lbl \
		"${DISTDIR}"/lcy_211022_330402-R-TCM1-P-TCM36-P_20211022P00_BET_v1.bsp \
		"${DISTDIR}"/lcy_211022_330402-R-TCM1-P-TCM36-P_20211022P00_BET_v1.bsp.lbl \
		"${DISTDIR}"/lcy_211022_330402-R-TCM1-P-TCM36-P_20211022P00_FMA_v1.bsp \
		"${DISTDIR}"/lcy_211022_330402-R-TCM1-P-TCM36-P_20211022P00_FMA_v1.bsp.lbl \
		"${DISTDIR}"/lcy_211022_330402-R-TCM1-P-TCM36-P_20211022P00_FMA_v2.bsp \
		"${DISTDIR}"/lcy_211022_330402-R-TCM1-P-TCM36-P_20211022P00_FMA_v2.bsp.lbl \
		"${DISTDIR}"/lcy_211023_330402-R-TCM1-P-TCM36-P_20211023P00_BET_v1.bsp \
		"${DISTDIR}"/lcy_211023_330402-R-TCM1-P-TCM36-P_20211023P00_BET_v1.bsp.lbl \
		"${DISTDIR}"/lcy_211023_330402-R-TCM1-P-TCM36-P_20211023P00_FMA_v1.bsp \
		"${DISTDIR}"/lcy_211023_330402-R-TCM1-P-TCM36-P_20211023P00_FMA_v1.bsp.lbl \
		"${DISTDIR}"/lcy_211023_330402-R-TCM1-P-TCM36-P_20211023P00_FMA_v2.bsp \
		"${DISTDIR}"/lcy_211023_330402-R-TCM1-P-TCM36-P_20211023P00_FMA_v2.bsp.lbl \
		"${DISTDIR}"/lcy_211024_330402-R-TCM1-P-TCM36-P_20211024P00_BET_v1.bsp \
		"${DISTDIR}"/lcy_211024_330402-R-TCM1-P-TCM36-P_20211024P00_BET_v1.bsp.lbl \
		"${DISTDIR}"/lcy_211024_330402-R-TCM1-P-TCM36-P_20211024P00_FMA_v1.bsp \
		"${DISTDIR}"/lcy_211024_330402-R-TCM1-P-TCM36-P_20211024P00_FMA_v1.bsp.lbl \
		"${DISTDIR}"/lcy_211024_330402-R-TCM1-P-TCM36-P_20211024P00_FMA_v2.bsp \
		"${DISTDIR}"/lcy_211024_330402-R-TCM1-P-TCM36-P_20211024P00_FMA_v2.bsp.lbl \
		"${DISTDIR}"/lcy_211025_330402-R-TCM1-P-TCM36-P_20211025P00_BET_v1.bsp \
		"${DISTDIR}"/lcy_211025_330402-R-TCM1-P-TCM36-P_20211025P00_BET_v1.bsp.lbl \
		"${DISTDIR}"/lcy_211025_330402-R-TCM1-P-TCM36-P_20211025P00_FMA_v1.bsp \
		"${DISTDIR}"/lcy_211025_330402-R-TCM1-P-TCM36-P_20211025P00_FMA_v1.bsp.lbl \
		"${DISTDIR}"/lcy_211025_330402-R-TCM1-P-TCM36-P_20211025P00_FMA_v2.bsp \
		"${DISTDIR}"/lcy_211025_330402-R-TCM1-P-TCM36-P_20211025P00_FMA_v2.bsp.lbl \
		"${DISTDIR}"/lcy_230401_231105_230511_od036-N_v1.bsp \
		"${DISTDIR}"/lcy_230401_231105_230511_od036-N_v1.bsp.lbl \
		"${DISTDIR}"/lcy_230401_231108_230530_od037-N-TCM08b-I_v1.bsp \
		"${DISTDIR}"/lcy_230401_231108_230530_od037-N-TCM08b-I_v1.bsp.lbl \
		"${DISTDIR}"/lcy_230430_231108_230316_od033-N-TCM08a-I_v2.bsp \
		"${DISTDIR}"/lcy_230430_231108_230316_od033-N-TCM08a-I_v2.bsp.lbl \
		"${DISTDIR}"/lcy_230509_231108_230421_od034-N-TCM08a-P_v1.bsp \
		"${DISTDIR}"/lcy_230509_231108_230421_od034-N-TCM08a-P_v1.bsp.lbl \
		"${DISTDIR}"/lcy_230509_231108_230426_od035-N-TCM08a-F_v1.bsp \
		"${DISTDIR}"/lcy_230509_231108_230426_od035-N-TCM08a-F_v1.bsp.lbl \
		"${DISTDIR}"/lcy_230815_240201_231107_od049-N_v1.bsp \
		"${DISTDIR}"/lcy_230815_240201_231107_od049-N_v1.bsp.lbl \
		"${DISTDIR}"/lcy_230901_231108_230914_od042-N-TCM08c-I_v1.bsp \
		"${DISTDIR}"/lcy_230901_231108_230914_od042-N-TCM08c-I_v1.bsp.lbl \
		"${DISTDIR}"/lcy_230901_231108_230920_od043-N-TCM08c-P_v1.bsp \
		"${DISTDIR}"/lcy_230901_231108_230920_od043-N-TCM08c-P_v1.bsp.lbl \
		"${DISTDIR}"/lcy_230901_231108_230925_od044-N-TCM08c-F_v1.bsp \
		"${DISTDIR}"/lcy_230901_231108_230925_od044-N-TCM08c-F_v1.bsp.lbl \
		"${DISTDIR}"/lcy_230901_231108_231005_od046-N-TCM08d-I_v1.bsp \
		"${DISTDIR}"/lcy_230901_231108_231005_od046-N-TCM08d-I_v1.bsp.lbl \
		"${DISTDIR}"/lcy_231201_241214_231129_od051-N-DSM2A-F-DSM2B-F_v1.bsp \
		"${DISTDIR}"/lcy_231201_241214_231129_od051-N-DSM2A-F-DSM2B-F_v1.bsp.lbl \
		"${DISTDIR}"/lcy_231201_241214_231129_od051-N-DSM2A-F-DSM2B-F_v2.bsp \
		"${DISTDIR}"/lcy_231201_241214_231129_od051-N-DSM2A-F-DSM2B-F_v2.bsp.lbl \
		"${DISTDIR}"/lcy_231201_241223_231107_od049-N-DSM2A-P-DSM2B-P_v1.bsp \
		"${DISTDIR}"/lcy_231201_241223_231107_od049-N-DSM2A-P-DSM2B-P_v1.bsp.lbl \
		"${DISTDIR}"/lcy_240130_241214_240122_od052-N-DSM2A-F-DSM2B-F_v3.bsp \
		"${DISTDIR}"/lcy_240130_241214_240122_od052-N-DSM2A-F-DSM2B-F_v3.bsp.lbl \
		"${DISTDIR}"/lcy_240204_241213_240423_od064-N_v1.bsp \
		"${DISTDIR}"/lcy_240204_241213_240423_od064-N_v1.bsp.lbl \
		"${DISTDIR}"/lcy_240204_241214_240207_od056-N-TCM10-I_v1.bsp \
		"${DISTDIR}"/lcy_240204_241214_240207_od056-N-TCM10-I_v1.bsp.lbl \
		"${DISTDIR}"/lcy_240204_241214_240211_od057-N-TCM10-P_v1.bsp \
		"${DISTDIR}"/lcy_240204_241214_240211_od057-N-TCM10-P_v1.bsp.lbl \
		"${DISTDIR}"/lcy_240204_241214_240214_od058-N-TCM10-F_v1.bsp \
		"${DISTDIR}"/lcy_240204_241214_240214_od058-N-TCM10-F_v1.bsp.lbl \
		"${DISTDIR}"/lcy_240206_241214_240204_od055-N-TCM10-I_v1.bsp \
		"${DISTDIR}"/lcy_240206_241214_240204_od055-N-TCM10-I_v1.bsp.lbl \
		"${DISTDIR}"/lcy_240207_241213_221214_od030-T-DSM02-F_v1.bsp \
		"${DISTDIR}"/lcy_240207_241213_221214_od030-T-DSM02-F_v1.bsp.lbl \
		"${DISTDIR}"/lcy_240225_241214_240226_od059-N-TCM10a-I_v1.bsp \
		"${DISTDIR}"/lcy_240225_241214_240226_od059-N-TCM10a-I_v1.bsp.lbl \
		"${DISTDIR}"/lcy_240225_241214_240310_od062-N-TCM10a-F_v1.bsp \
		"${DISTDIR}"/lcy_240225_241214_240310_od062-N-TCM10a-F_v1.bsp.lbl \
		"${DISTDIR}"/lcy_240306_241214_240304_od061-N-TCM10a-P_v1.bsp \
		"${DISTDIR}"/lcy_240306_241214_240304_od061-N-TCM10a-P_v1.bsp.lbl \
		"${DISTDIR}"/lcy_240320_241214_240502_od065-N-TCM10b-F_v1.bsp \
		"${DISTDIR}"/lcy_240320_241214_240502_od065-N-TCM10b-F_v1.bsp.lbl \
		"${DISTDIR}"/lcy_240423_241214_240423_od064-N-TCM10b-P_v1.bsp \
		"${DISTDIR}"/lcy_240423_241214_240423_od064-N-TCM10b-P_v1.bsp.lbl \
		"${DISTDIR}"/lcy_241221_250421_241204_od078b-N-TCM13-I_v1.bsp \
		"${DISTDIR}"/lcy_241221_250421_241204_od078b-N-TCM13-I_v1.bsp.lbl \
		"${DISTDIR}"/lcy_241221_250421_241209_od079-N-TCM13-P-MEF1-I_v1.bsp \
		"${DISTDIR}"/lcy_241221_250421_241209_od079-N-TCM13-P-MEF1-I_v1.bsp.lbl \
		"${DISTDIR}"/lcy_241221_250421_241216_od080-N-TCM13-F-MEF1-I_v1.bsp \
		"${DISTDIR}"/lcy_241221_250421_241216_od080-N-TCM13-F-MEF1-I_v1.bsp.lbl \
		"${DISTDIR}"/lcy_250122_250421_250106_od081-N-MEF1-F-TCM14-I_v1.bsp \
		"${DISTDIR}"/lcy_250122_250421_250106_od081-N-MEF1-F-TCM14-I_v1.bsp.lbl \
		"${DISTDIR}"/lcy_250122_250421_250106_od081-N-MEF1-P-TCM14-I_v1.bsp \
		"${DISTDIR}"/lcy_250122_250421_250106_od081-N-MEF1-P-TCM14-I_v1.bsp.lbl \
		"${DISTDIR}"/lcy_250125_250521_250415_od089-N_v1.bsp \
		"${DISTDIR}"/lcy_250125_250521_250415_od089-N_v1.bsp.lbl \
		"${DISTDIR}"/lcy_250125_250521_250422_od090-N_v1.bsp \
		"${DISTDIR}"/lcy_250125_250521_250422_od090-N_v1.bsp.lbl \
		"${DISTDIR}"/LUCY_SCLKSCET.00000.tsc \
		"${DISTDIR}"/LUCY_SCLKSCET.00001.tsc \
		"${DISTDIR}"/LUCY_SCLKSCET.00002.tsc \
		"${DISTDIR}"/LUCY_SCLKSCET.00003.tsc \
		"${DISTDIR}"/LUCY_SCLKSCET.00004.tsc \
		"${DISTDIR}"/LUCY_SCLKSCET.00005.tsc \
		"${DISTDIR}"/LUCY_SCLKSCET.00006.tsc \
		"${DISTDIR}"/LUCY_SCLKSCET.00007.tsc \
		"${DISTDIR}"/LUCY_SCLKSCET.00008.tsc \
		"${DISTDIR}"/LUCY_SCLKSCET.00009.tsc \
		"${DISTDIR}"/LUCY_SCLKSCET.00010.tsc \
		"${DISTDIR}"/LUCY_SCLKSCET.00011.tsc \
		"${DISTDIR}"/LUCY_SCLKSCET.00012.tsc \
		"${DISTDIR}"/LUCY_SCLKSCET.00013.tsc \
		"${DISTDIR}"/LUCY_SCLKSCET.00014.tsc \
		"${DISTDIR}"/LUCY_SCLKSCET.00015.tsc \
		"${DISTDIR}"/LUCY_SCLKSCET.00016.tsc \
		"${DISTDIR}"/LUCY_SCLKSCET.00017.tsc \
		"${DISTDIR}"/LUCY_SCLKSCET.00018.tsc \
		"${DISTDIR}"/LUCY_SCLKSCET.00019.tsc \
		"${DISTDIR}"/LUCY_SCLKSCET.00020.tsc \
		"${DISTDIR}"/LUCY_SCLKSCET.00021.tsc \
		"${DISTDIR}"/LUCY_SCLKSCET.00022.tsc \
		"${DISTDIR}"/LUCY_SCLKSCET.00023.tsc \
		"${DISTDIR}"/LUCY_SCLKSCET.00024.tsc \
		"${DISTDIR}"/LUCY_SCLKSCET.00025.tsc \
		"${DISTDIR}"/LUCY_SCLKSCET.00026.tsc \
		"${DISTDIR}"/LUCY_SCLKSCET.00027.tsc \
		"${DISTDIR}"/LUCY_SCLKSCET.00028.tsc \
		"${DISTDIR}"/LUCY_SCLKSCET.00029.tsc \
		"${DISTDIR}"/LUCY_SCLKSCET.00030.tsc \
		"${DISTDIR}"/LUCY_SCLKSCET.00031.tsc \
		"${DISTDIR}"/LUCY_SCLKSCET.00032.tsc \
		"${DISTDIR}"/LUCY_SCLKSCET.00033.tsc \
		"${DISTDIR}"/LUCY_SCLKSCET.00034.tsc \
		"${DISTDIR}"/LUCY_SCLKSCET.00035.tsc \
		"${DISTDIR}"/LUCY_SCLKSCET.00036.tsc \
		"${DISTDIR}"/LUCY_SCLKSCET.00037.tsc \
		"${DISTDIR}"/LUCY_SCLKSCET.00038.tsc \
		"${DISTDIR}"/LUCY_SCLKSCET.00039.tsc \
		"${DISTDIR}"/LUCY_SCLKSCET.00040.tsc \
		"${DISTDIR}"/dinkinesh_v10.tpc \
		"${DISTDIR}"/donaldjohanson_v10.tpc \
		"${DISTDIR}"/donaldjohanson_v11.tpc \
		"${DISTDIR}"/donaldjohanson_v12.tpc \
		"${DISTDIR}"/eurybates_v10.tpc \
		"${DISTDIR}"/eurybates_v11.tpc \
		"${DISTDIR}"/leucus_v10.tpc \
		"${DISTDIR}"/menoetius_v10.tpc \
		"${DISTDIR}"/orus_v10.tpc \
		"${DISTDIR}"/patroclus_v10.tpc \
		"${DISTDIR}"/polymele_v10.tpc \
		"${DISTDIR}"/polymele_v11.tpc \
		"${DISTDIR}"/queta_v10.tpc \
		"${DISTDIR}"/lcy_lorri_v00.ti \
		"${DISTDIR}"/lcy_lorri_v01.ti \
		"${DISTDIR}"/lcy_lorri_v02.ti \
		"${DISTDIR}"/lcy_lorri_v03.ti \
		"${DISTDIR}"/lcy_lorri_v04.ti \
		"${DISTDIR}"/lcy_ralph_v02.ti \
		"${DISTDIR}"/lcy_ralph_v03.ti \
		"${DISTDIR}"/lcy_ralph_v04.ti \
		"${DISTDIR}"/lcy_struct_v00.ti \
		"${DISTDIR}"/lcy_tes_v01.ti \
		"${DISTDIR}"/lcy_ttcam_v00.ti \
		"${DISTDIR}"/lcy_ttcam_v02.ti \
		"${DISTDIR}"/lcy_ttcam_v03.ti \
		"${DISTDIR}"/lcy_ttcam_v04.ti \
		"${DISTDIR}"/lcy_ttcam_v05.ti \
		"${DISTDIR}"/lucy_v02.tf \
		"${DISTDIR}"/lucy_v03.tf \
		"${DISTDIR}"/lucy_v07.tf \
		"${DISTDIR}"/lucy_v08.tf \
		"${DISTDIR}"/lucy_v09.tf \
		"${DISTDIR}"/lucy_v10.tf \
		"${DISTDIR}"/lucy_v11.tf \
		"${DISTDIR}"/lucy_v12.tf \
		"${DISTDIR}"/lucy_v13.tf \
		"${DISTDIR}"/lucy_v14.tf \
		"${DISTDIR}"/lcy_donj_k548_iso20m_v10.bds \
		"${DISTDIR}"/lcy_ipp_p_230831_231101_dnky_sm123_od032_v01.bc \
		"${DISTDIR}"/lcy_ipp_p_230831_231105_dnky_sm123tms_od032_v01.bc \
		"${DISTDIR}"/lcy_ipp_p_230831_231105_dnky_sm123tms_od032_v02.bc \
		"${DISTDIR}"/lcy_ipp_p_241113_241211_yb0042a_od070_v01.bc \
		"${DISTDIR}"/lcy_ipp_p_241206_241211_tcm12_od078_v01.bc \
		"${DISTDIR}"/lcy_ipp_p_241210_241214_ega2_od061_v01.bc \
		"${DISTDIR}"/lcy_ipp_p_241211_241214_ega2_od051_v01.bc \
		"${DISTDIR}"/lcy_ipp_p_241211_241214_ega2_od070_v01.bc \
		"${DISTDIR}"/lcy_ipp_p_241211_241214_ega2_tcm12b_od070_v01.bc \
		"${DISTDIR}"/lcy_ipp_p_241211_250108_ega2_od070_v01.bc \
		"${DISTDIR}"/lcy_ipp_p_241212_241212_tcm12a_od070_v01.bc \
		"${DISTDIR}"/lcy_ipp_p_241212_241212_tcm12b_od070_v01.bc \
		"${DISTDIR}"/lcy_ipp_p_250327_250416_yb0048b_sm3_od070_v01.bc \
		"${DISTDIR}"/lcy_ipp_p_250413_250413_tcm16_od086_v01.bc \
		"${DISTDIR}"/lcy_ipp_p_250413_250414_tcm16_od087_v01.bc \
		"${DISTDIR}"/lcy_ipp_p_250416_250424_tms_tef_dj_alt_od051_v01.bc \
		"${DISTDIR}"/lcy_ipp_p_250416_250424_tms_tef_dj_od051_v01.bc \
		"${DISTDIR}"/lcy_ipp_p_250416_250430_yb0049a_tms_tef_dj_od070_v01.bc \
		"${DISTDIR}"/lcy_ipp_r_211019_211021_v02.bc \
		"${DISTDIR}"/lcy_ipp_r_211019_211022_v01.bc \
		"${DISTDIR}"/lcy_ipp_r_211020_211022_v01.bc \
		"${DISTDIR}"/lcy_ipp_r_211020_211022_v02.bc \
		"${DISTDIR}"/lcy_ipp_r_211020_211023_v01.bc \
		"${DISTDIR}"/lcy_ipp_r_211021_211023_v01.bc \
		"${DISTDIR}"/lcy_ipp_r_211021_211023_v02.bc \
		"${DISTDIR}"/lcy_ipp_r_211021_211024_v01.bc \
		"${DISTDIR}"/lcy_ipp_r_211022_211024_v01.bc \
		"${DISTDIR}"/lcy_ipp_r_211022_211024_v02.bc \
		"${DISTDIR}"/lcy_ipp_r_211022_211025_v01.bc \
		"${DISTDIR}"/lcy_ipp_r_211023_211025_v01.bc \
		"${DISTDIR}"/lcy_ipp_r_211023_211026_v01.bc \
		"${DISTDIR}"/lcy_ipp_r_211024_211026_v01.bc \
		"${DISTDIR}"/lcy_ipp_r_211024_211026_v02.bc \
		"${DISTDIR}"/lcy_ipp_r_211024_211027_v01.bc \
		"${DISTDIR}"/lcy_ipp_r_211025_211027_v01.bc \
		"${DISTDIR}"/lcy_ipp_r_211025_211027_v02.bc \
		"${DISTDIR}"/lcy_ipp_r_211025_211028_v01.bc \
		"${DISTDIR}"/lcy_ipp_r_231024_231025_v01.bc \
		"${DISTDIR}"/lcy_ipp_r_231024_231025_v02.bc \
		"${DISTDIR}"/lcy_ipp_r_231024_231025_v03.bc \
		"${DISTDIR}"/lcy_ipp_r_231024_231025_v04.bc \
		"${DISTDIR}"/lcy_ipp_r_231024_231025_v05.bc \
		"${DISTDIR}"/lcy_ipp_r_231025_231026_v01.bc \
		"${DISTDIR}"/lcy_ipp_r_231026_231027_v01.bc \
		"${DISTDIR}"/lcy_ipp_r_231026_231027_v02.bc \
		"${DISTDIR}"/lcy_ipp_r_231027_231028_v01.bc \
		"${DISTDIR}"/lcy_ipp_r_231027_231028_v02.bc \
		"${DISTDIR}"/lcy_ipp_r_231027_231028_v03.bc \
		"${DISTDIR}"/lcy_ipp_r_231027_231028_v04.bc \
		"${DISTDIR}"/lcy_ipp_r_231027_231028_v05.bc \
		"${DISTDIR}"/lcy_ipp_r_231028_231029_v01.bc \
		"${DISTDIR}"/lcy_ipp_r_231028_231029_v02.bc \
		"${DISTDIR}"/lcy_ipp_r_231029_231030_v01.bc \
		"${DISTDIR}"/lcy_ipp_r_231030_231031_v01.bc \
		"${DISTDIR}"/lcy_ipp_r_231031_231101_v01.bc \
		"${DISTDIR}"/lcy_ipp_r_231101_231102_v01.bc \
		"${DISTDIR}"/lcy_ipp_r_231102_231103_v01.bc \
		"${DISTDIR}"/lcy_ipp_r_231103_231104_v01.bc \
		"${DISTDIR}"/lcy_ipp_r_231103_231104_v02.bc \
		"${DISTDIR}"/lcy_ipp_r_231104_231105_v01.bc \
		"${DISTDIR}"/lcy_ipp_r_231104_231105_v02.bc \
		"${DISTDIR}"/lcy_ipp_r_231105_231106_v01.bc \
		"${DISTDIR}"/lcy_ipp_r_231105_231106_v02.bc \
		"${DISTDIR}"/lcy_ipp_r_231105_231106_v03.bc \
		"${DISTDIR}"/lcy_ipp_r_231105_231106_v04.bc \
		"${DISTDIR}"/lcy_ipp_r_231106_231107_v01.bc \
		"${DISTDIR}"/lcy_ipp_r_231107_231108_v01.bc \
		"${DISTDIR}"/lcy_ipp_r_231108_231109_v01.bc \
		"${DISTDIR}"/lcy_ipp_r_231109_231110_v01.bc \
		"${DISTDIR}"/lcy_ipp_r_231110_231111_v01.bc \
		"${DISTDIR}"/lcy_ipp_r_241204_241205_v01.bc \
		"${DISTDIR}"/lcy_ipp_r_241204_241205_v02.bc \
		"${DISTDIR}"/lcy_ipp_r_241205_241206_v01.bc \
		"${DISTDIR}"/lcy_ipp_r_241205_241206_v02.bc \
		"${DISTDIR}"/lcy_ipp_r_241206_241207_v01.bc \
		"${DISTDIR}"/lcy_ipp_r_241206_241207_v02.bc \
		"${DISTDIR}"/lcy_ipp_r_241207_241208_v01.bc \
		"${DISTDIR}"/lcy_ipp_r_241207_241208_v02.bc \
		"${DISTDIR}"/lcy_ipp_r_241207_241208_v03.bc \
		"${DISTDIR}"/lcy_ipp_r_241207_241208_v04.bc \
		"${DISTDIR}"/lcy_ipp_r_241207_241208_v05.bc \
		"${DISTDIR}"/lcy_ipp_r_241208_241209_v01.bc \
		"${DISTDIR}"/lcy_ipp_r_241208_241209_v02.bc \
		"${DISTDIR}"/lcy_ipp_r_241208_241209_v03.bc \
		"${DISTDIR}"/lcy_ipp_r_241208_241209_v04.bc \
		"${DISTDIR}"/lcy_ipp_r_241208_241209_v05.bc \
		"${DISTDIR}"/lcy_ipp_r_241209_241210_v01.bc \
		"${DISTDIR}"/lcy_ipp_r_241209_241210_v02.bc \
		"${DISTDIR}"/lcy_ipp_r_241209_241210_v03.bc \
		"${DISTDIR}"/lcy_ipp_r_241209_241210_v04.bc \
		"${DISTDIR}"/lcy_ipp_r_241209_241210_v05.bc \
		"${DISTDIR}"/lcy_ipp_r_241210_241211_v01.bc \
		"${DISTDIR}"/lcy_ipp_r_241210_241211_v02.bc \
		"${DISTDIR}"/lcy_ipp_r_241210_241211_v03.bc \
		"${DISTDIR}"/lcy_ipp_r_241210_241211_v04.bc \
		"${DISTDIR}"/lcy_ipp_r_241210_241211_v05.bc \
		"${DISTDIR}"/lcy_ipp_r_241211_241212_v01.bc \
		"${DISTDIR}"/lcy_ipp_r_241211_241212_v02.bc \
		"${DISTDIR}"/lcy_ipp_r_241211_241212_v03.bc \
		"${DISTDIR}"/lcy_ipp_r_241211_241212_v04.bc \
		"${DISTDIR}"/lcy_ipp_r_241211_241212_v05.bc \
		"${DISTDIR}"/lcy_ipp_r_241212_241213_v01.bc \
		"${DISTDIR}"/lcy_ipp_r_241212_241213_v02.bc \
		"${DISTDIR}"/lcy_ipp_r_241212_241213_v03.bc \
		"${DISTDIR}"/lcy_ipp_r_241212_241213_v04.bc \
		"${DISTDIR}"/lcy_ipp_r_241212_241213_v05.bc \
		"${DISTDIR}"/lcy_ipp_r_241213_241214_v01.bc \
		"${DISTDIR}"/lcy_ipp_r_241213_241214_v02.bc \
		"${DISTDIR}"/lcy_ipp_r_241213_241214_v03.bc \
		"${DISTDIR}"/lcy_ipp_r_241213_241214_v04.bc \
		"${DISTDIR}"/lcy_ipp_r_241213_241214_v05.bc \
		"${DISTDIR}"/lcy_ipp_r_241214_241215_v01.bc \
		"${DISTDIR}"/lcy_ipp_r_241214_241215_v02.bc \
		"${DISTDIR}"/lcy_ipp_r_241214_241215_v03.bc \
		"${DISTDIR}"/lcy_ipp_r_241214_241215_v04.bc \
		"${DISTDIR}"/lcy_ipp_r_241214_241215_v05.bc \
		"${DISTDIR}"/lcy_ipp_r_241215_241216_v01.bc \
		"${DISTDIR}"/lcy_ipp_r_241215_241216_v02.bc \
		"${DISTDIR}"/lcy_ipp_r_241215_241216_v03.bc \
		"${DISTDIR}"/lcy_ipp_r_241215_241216_v04.bc \
		"${DISTDIR}"/lcy_ipp_r_241216_241217_v01.bc \
		"${DISTDIR}"/lcy_ipp_r_241217_241218_v01.bc \
		"${DISTDIR}"/lcy_ipp_r_241218_241219_v01.bc \
		"${DISTDIR}"/lcy_ipp_r_241219_241220_v01.bc \
		"${DISTDIR}"/lcy_ipp_r_241219_241220_v02.bc \
		"${DISTDIR}"/lcy_ipp_r_241220_241221_v01.bc \
		"${DISTDIR}"/lcy_ipp_r_241220_241221_v02.bc \
		"${DISTDIR}"/lcy_ipp_r_241220_241221_v03.bc \
		"${DISTDIR}"/lcy_ipp_r_250411_250412_v01.bc \
		"${DISTDIR}"/lcy_ipp_r_250412_250413_v01.bc \
		"${DISTDIR}"/lcy_ipp_r_250412_250413_v02.bc \
		"${DISTDIR}"/lcy_ipp_r_250412_250413_v03.bc \
		"${DISTDIR}"/lcy_ipp_r_250412_250413_v04.bc \
		"${DISTDIR}"/lcy_ipp_r_250412_250413_v05.bc \
		"${DISTDIR}"/lcy_ipp_r_250413_250414_v01.bc \
		"${DISTDIR}"/lcy_ipp_r_250413_250414_v02.bc \
		"${DISTDIR}"/lcy_ipp_r_250413_250414_v03.bc \
		"${DISTDIR}"/lcy_ipp_r_250413_250414_v04.bc \
		"${DISTDIR}"/lcy_ipp_r_250413_250414_v05.bc \
		"${DISTDIR}"/lcy_ipp_r_250414_250415_v01.bc \
		"${DISTDIR}"/lcy_ipp_r_250415_250416_v01.bc \
		"${DISTDIR}"/lcy_ipp_r_250415_250416_v02.bc \
		"${DISTDIR}"/lcy_ipp_r_250415_250416_v03.bc \
		"${DISTDIR}"/lcy_ipp_r_250415_250416_v04.bc \
		"${DISTDIR}"/lcy_ipp_r_250416_250417_v01.bc \
		"${DISTDIR}"/lcy_ipp_r_250416_250417_v02.bc \
		"${DISTDIR}"/lcy_ipp_r_250416_250417_v03.bc \
		"${DISTDIR}"/lcy_ipp_r_250416_250417_v04.bc \
		"${DISTDIR}"/lcy_ipp_r_250416_250417_v05.bc \
		"${DISTDIR}"/lcy_ipp_r_250417_250418_v01.bc \
		"${DISTDIR}"/lcy_ipp_r_250417_250418_v02.bc \
		"${DISTDIR}"/lcy_ipp_r_250417_250418_v03.bc \
		"${DISTDIR}"/lcy_ipp_r_250418_250419_v01.bc \
		"${DISTDIR}"/lcy_ipp_r_250418_250419_v02.bc \
		"${DISTDIR}"/lcy_ipp_r_250419_250420_v01.bc \
		"${DISTDIR}"/lcy_ipp_r_250419_250420_v02.bc \
		"${DISTDIR}"/lcy_ipp_r_250419_250420_v03.bc \
		"${DISTDIR}"/lcy_ipp_r_250419_250420_v04.bc \
		"${DISTDIR}"/lcy_ipp_r_250420_250421_v01.bc \
		"${DISTDIR}"/lcy_ipp_r_250420_250421_v02.bc \
		"${DISTDIR}"/lcy_ipp_r_250420_250421_v03.bc \
		"${DISTDIR}"/lcy_ipp_r_250420_250421_v04.bc \
		"${DISTDIR}"/lcy_ipp_r_250420_250421_v05.bc \
		"${DISTDIR}"/lcy_ipp_r_250421_250422_v01.bc \
		"${DISTDIR}"/lcy_ipp_r_250421_250422_v02.bc \
		"${DISTDIR}"/lcy_ipp_r_250422_250423_v01.bc \
		"${DISTDIR}"/lcy_ipp_r_250422_250423_v02.bc \
		"${DISTDIR}"/lcy_ipp_r_250422_250423_v03.bc \
		"${DISTDIR}"/lcy_ipp_r_250423_250424_v01.bc \
		"${DISTDIR}"/lcy_ipp_r_250423_250424_v02.bc \
		"${DISTDIR}"/lcy_ipp_r_250424_250425_v01.bc \
		"${DISTDIR}"/lcy_ipp_r_250424_250425_v02.bc \
		"${DISTDIR}"/lcy_ipp_r_250424_250425_v03.bc \
		"${DISTDIR}"/lcy_ipp_r_250424_250425_v04.bc \
		"${DISTDIR}"/lcy_ipp_r_250424_250425_v05.bc \
		"${DISTDIR}"/lcy_ipp_r_250425_250426_v01.bc \
		"${DISTDIR}"/lcy_ipp_r_250426_250427_v01.bc \
		"${DISTDIR}"/lcy_ipp_r_250427_250428_v01.bc \
		"${DISTDIR}"/lcy_ipp_r_250428_250429_v01.bc \
		"${DISTDIR}"/lcy_ipp_r_250428_250429_v02.bc \
		"${DISTDIR}"/lcy_ipp_r_250428_250429_v03.bc \
		"${DISTDIR}"/lcy_ipp_r_250428_250429_v04.bc \
		"${DISTDIR}"/lcy_ipp_r_250428_250429_v05.bc \
		"${DISTDIR}"/lcy_ipp_rel_211018_211025_v01.bc \
		"${DISTDIR}"/lcy_ipp_rel_211025_211101_v01.bc \
		"${DISTDIR}"/lcy_ipp_rel_231023_231030_v01.bc \
		"${DISTDIR}"/lcy_ipp_rel_231023_231030_v02.bc \
		"${DISTDIR}"/lcy_ipp_rel_231030_231106_v01.bc \
		"${DISTDIR}"/lcy_ipp_rel_231030_231106_v02.bc \
		"${DISTDIR}"/lcy_ipp_rel_231106_231113_v01.bc \
		"${DISTDIR}"/lcy_ipp_rel_231106_231113_v02.bc \
		"${DISTDIR}"/lcy_ipp_rel_241202_241209_v01.bc \
		"${DISTDIR}"/lcy_ipp_rel_241202_241209_v02.bc \
		"${DISTDIR}"/lcy_ipp_rel_241209_241216_v01.bc \
		"${DISTDIR}"/lcy_ipp_rel_241209_241216_v02.bc \
		"${DISTDIR}"/lcy_ipp_rel_241216_241223_v01.bc \
		"${DISTDIR}"/lcy_ipp_rel_241216_241223_v02.bc \
		"${DISTDIR}"/lcy_ipp_rel_250407_250414_v01.bc \
		"${DISTDIR}"/lcy_ipp_rel_250407_250414_v02.bc \
		"${DISTDIR}"/lcy_ipp_rel_250407_250414_v03.bc \
		"${DISTDIR}"/lcy_ipp_rel_250414_250421_v01.bc \
		"${DISTDIR}"/lcy_ipp_rel_250414_250421_v02.bc \
		"${DISTDIR}"/lcy_ipp_rel_250421_250428_v01.bc \
		"${DISTDIR}"/lcy_ipp_rel_250421_250428_v02.bc \
		"${DISTDIR}"/lcy_ipp_rel_250428_250505_v01.bc \
		"${DISTDIR}"/lcy_ipp_rel_250428_250505_v02.bc \
		"${DISTDIR}"/lcy_ralph_r_231026_231103_v01.bc \
		"${DISTDIR}"/lcy_ralph_r_250413_250423_v01.bc \
		"${DISTDIR}"/lcy_sc_p_230831_231101_dnky_sm123_od032_v01.bc \
		"${DISTDIR}"/lcy_sc_p_230831_231105_dnky_sm123tms_od032_v01.bc \
		"${DISTDIR}"/lcy_sc_p_230831_231105_dnky_sm123tms_od032_v02.bc \
		"${DISTDIR}"/lcy_sc_p_241113_241211_yb0042a_od070_v01.bc \
		"${DISTDIR}"/lcy_sc_p_241206_241211_tcm12_od078_v01.bc \
		"${DISTDIR}"/lcy_sc_p_241210_241214_ega2_od061_v01.bc \
		"${DISTDIR}"/lcy_sc_p_241211_241214_ega2_od051_v01.bc \
		"${DISTDIR}"/lcy_sc_p_241211_241214_ega2_od070_v01.bc \
		"${DISTDIR}"/lcy_sc_p_241211_241214_ega2_tcm12b_od070_v01.bc \
		"${DISTDIR}"/lcy_sc_p_241211_250108_ega2_od070_v01.bc \
		"${DISTDIR}"/lcy_sc_p_241212_241212_tcm12a_od070_v01.bc \
		"${DISTDIR}"/lcy_sc_p_241212_241212_tcm12b_od070_v01.bc \
		"${DISTDIR}"/lcy_sc_p_250327_250416_yb0048b_sm3_od070_v01.bc \
		"${DISTDIR}"/lcy_sc_p_250413_250413_tcm16_od086_v01.bc \
		"${DISTDIR}"/lcy_sc_p_250413_250414_tcm16_od087_v01.bc \
		"${DISTDIR}"/lcy_sc_p_250416_250424_tms_tef_dj_alt_od051_v01.bc \
		"${DISTDIR}"/lcy_sc_p_250416_250424_tms_tef_dj_od051_v01.bc \
		"${DISTDIR}"/lcy_sc_p_250416_250430_yb0049a_tms_tef_dj_od070_v01.bc \
		"${DISTDIR}"/lcy_sc_r_211016_211018_v01.bc \
		"${DISTDIR}"/lcy_sc_r_211016_211019_v01.bc \
		"${DISTDIR}"/lcy_sc_r_211018_211021_v01.bc \
		"${DISTDIR}"/lcy_sc_r_211019_211020_v01.bc \
		"${DISTDIR}"/lcy_sc_r_211019_211021_v01.bc \
		"${DISTDIR}"/lcy_sc_r_211019_211021_v02.bc \
		"${DISTDIR}"/lcy_sc_r_211019_211022_v01.bc \
		"${DISTDIR}"/lcy_sc_r_211020_211020_v01.bc \
		"${DISTDIR}"/lcy_sc_r_211020_211022_v01.bc \
		"${DISTDIR}"/lcy_sc_r_211020_211022_v02.bc \
		"${DISTDIR}"/lcy_sc_r_211020_211023_v01.bc \
		"${DISTDIR}"/lcy_sc_r_211021_211023_v01.bc \
		"${DISTDIR}"/lcy_sc_r_211021_211023_v02.bc \
		"${DISTDIR}"/lcy_sc_r_211021_211024_v01.bc \
		"${DISTDIR}"/lcy_sc_r_211022_211024_v01.bc \
		"${DISTDIR}"/lcy_sc_r_211022_211024_v02.bc \
		"${DISTDIR}"/lcy_sc_r_211022_211025_v01.bc \
		"${DISTDIR}"/lcy_sc_r_211023_211025_v01.bc \
		"${DISTDIR}"/lcy_sc_r_211023_211026_v01.bc \
		"${DISTDIR}"/lcy_sc_r_211024_211026_v01.bc \
		"${DISTDIR}"/lcy_sc_r_211024_211026_v02.bc \
		"${DISTDIR}"/lcy_sc_r_211024_211027_v01.bc \
		"${DISTDIR}"/lcy_sc_r_211025_211027_v01.bc \
		"${DISTDIR}"/lcy_sc_r_211025_211027_v02.bc \
		"${DISTDIR}"/lcy_sc_r_211025_211028_v01.bc \
		"${DISTDIR}"/lcy_sc_r_231024_231025_v01.bc \
		"${DISTDIR}"/lcy_sc_r_231024_231025_v02.bc \
		"${DISTDIR}"/lcy_sc_r_231024_231025_v03.bc \
		"${DISTDIR}"/lcy_sc_r_231024_231025_v04.bc \
		"${DISTDIR}"/lcy_sc_r_231024_231025_v05.bc \
		"${DISTDIR}"/lcy_sc_r_231025_231026_v01.bc \
		"${DISTDIR}"/lcy_sc_r_231026_231027_v01.bc \
		"${DISTDIR}"/lcy_sc_r_231026_231027_v02.bc \
		"${DISTDIR}"/lcy_sc_r_231027_231028_v01.bc \
		"${DISTDIR}"/lcy_sc_r_231027_231028_v02.bc \
		"${DISTDIR}"/lcy_sc_r_231027_231028_v03.bc \
		"${DISTDIR}"/lcy_sc_r_231027_231028_v04.bc \
		"${DISTDIR}"/lcy_sc_r_231027_231028_v05.bc \
		"${DISTDIR}"/lcy_sc_r_231028_231029_v01.bc \
		"${DISTDIR}"/lcy_sc_r_231028_231029_v02.bc \
		"${DISTDIR}"/lcy_sc_r_231029_231030_v01.bc \
		"${DISTDIR}"/lcy_sc_r_231030_231031_v01.bc \
		"${DISTDIR}"/lcy_sc_r_231031_231101_v01.bc \
		"${DISTDIR}"/lcy_sc_r_231101_231102_v01.bc \
		"${DISTDIR}"/lcy_sc_r_231102_231103_v01.bc \
		"${DISTDIR}"/lcy_sc_r_231103_231104_v01.bc \
		"${DISTDIR}"/lcy_sc_r_231103_231104_v02.bc \
		"${DISTDIR}"/lcy_sc_r_231104_231105_v01.bc \
		"${DISTDIR}"/lcy_sc_r_231104_231105_v02.bc \
		"${DISTDIR}"/lcy_sc_r_231105_231106_v01.bc \
		"${DISTDIR}"/lcy_sc_r_231105_231106_v02.bc \
		"${DISTDIR}"/lcy_sc_r_231105_231106_v03.bc \
		"${DISTDIR}"/lcy_sc_r_231105_231106_v04.bc \
		"${DISTDIR}"/lcy_sc_r_231106_231107_v01.bc \
		"${DISTDIR}"/lcy_sc_r_231107_231108_v01.bc \
		"${DISTDIR}"/lcy_sc_r_231108_231109_v01.bc \
		"${DISTDIR}"/lcy_sc_r_231109_231110_v01.bc \
		"${DISTDIR}"/lcy_sc_r_231110_231111_v01.bc \
		"${DISTDIR}"/lcy_sc_r_241204_241205_v01.bc \
		"${DISTDIR}"/lcy_sc_r_241204_241205_v02.bc \
		"${DISTDIR}"/lcy_sc_r_241205_241206_v01.bc \
		"${DISTDIR}"/lcy_sc_r_241205_241206_v02.bc \
		"${DISTDIR}"/lcy_sc_r_241206_241207_v01.bc \
		"${DISTDIR}"/lcy_sc_r_241206_241207_v02.bc \
		"${DISTDIR}"/lcy_sc_r_241207_241208_v01.bc \
		"${DISTDIR}"/lcy_sc_r_241207_241208_v02.bc \
		"${DISTDIR}"/lcy_sc_r_241207_241208_v03.bc \
		"${DISTDIR}"/lcy_sc_r_241207_241208_v04.bc \
		"${DISTDIR}"/lcy_sc_r_241207_241208_v05.bc \
		"${DISTDIR}"/lcy_sc_r_241208_241209_v01.bc \
		"${DISTDIR}"/lcy_sc_r_241208_241209_v02.bc \
		"${DISTDIR}"/lcy_sc_r_241208_241209_v03.bc \
		"${DISTDIR}"/lcy_sc_r_241208_241209_v04.bc \
		"${DISTDIR}"/lcy_sc_r_241208_241209_v05.bc \
		"${DISTDIR}"/lcy_sc_r_241209_241210_v01.bc \
		"${DISTDIR}"/lcy_sc_r_241209_241210_v02.bc \
		"${DISTDIR}"/lcy_sc_r_241209_241210_v03.bc \
		"${DISTDIR}"/lcy_sc_r_241209_241210_v04.bc \
		"${DISTDIR}"/lcy_sc_r_241209_241210_v05.bc \
		"${DISTDIR}"/lcy_sc_r_241210_241211_v01.bc \
		"${DISTDIR}"/lcy_sc_r_241210_241211_v02.bc \
		"${DISTDIR}"/lcy_sc_r_241210_241211_v03.bc \
		"${DISTDIR}"/lcy_sc_r_241210_241211_v04.bc \
		"${DISTDIR}"/lcy_sc_r_241210_241211_v05.bc \
		"${DISTDIR}"/lcy_sc_r_241211_241212_v01.bc \
		"${DISTDIR}"/lcy_sc_r_241211_241212_v02.bc \
		"${DISTDIR}"/lcy_sc_r_241211_241212_v03.bc \
		"${DISTDIR}"/lcy_sc_r_241211_241212_v04.bc \
		"${DISTDIR}"/lcy_sc_r_241211_241212_v05.bc \
		"${DISTDIR}"/lcy_sc_r_241212_241213_v01.bc \
		"${DISTDIR}"/lcy_sc_r_241212_241213_v02.bc \
		"${DISTDIR}"/lcy_sc_r_241212_241213_v03.bc \
		"${DISTDIR}"/lcy_sc_r_241212_241213_v04.bc \
		"${DISTDIR}"/lcy_sc_r_241212_241213_v05.bc \
		"${DISTDIR}"/lcy_sc_r_241213_241214_v01.bc \
		"${DISTDIR}"/lcy_sc_r_241213_241214_v02.bc \
		"${DISTDIR}"/lcy_sc_r_241213_241214_v03.bc \
		"${DISTDIR}"/lcy_sc_r_241213_241214_v04.bc \
		"${DISTDIR}"/lcy_sc_r_241213_241214_v05.bc \
		"${DISTDIR}"/lcy_sc_r_241214_241215_v01.bc \
		"${DISTDIR}"/lcy_sc_r_241214_241215_v02.bc \
		"${DISTDIR}"/lcy_sc_r_241214_241215_v03.bc \
		"${DISTDIR}"/lcy_sc_r_241214_241215_v04.bc \
		"${DISTDIR}"/lcy_sc_r_241214_241215_v05.bc \
		"${DISTDIR}"/lcy_sc_r_241215_241216_v01.bc \
		"${DISTDIR}"/lcy_sc_r_241215_241216_v02.bc \
		"${DISTDIR}"/lcy_sc_r_241215_241216_v03.bc \
		"${DISTDIR}"/lcy_sc_r_241215_241216_v04.bc \
		"${DISTDIR}"/lcy_sc_r_241216_241217_v01.bc \
		"${DISTDIR}"/lcy_sc_r_241217_241218_v01.bc \
		"${DISTDIR}"/lcy_sc_r_241218_241219_v01.bc \
		"${DISTDIR}"/lcy_sc_r_241219_241220_v01.bc \
		"${DISTDIR}"/lcy_sc_r_241219_241220_v02.bc \
		"${DISTDIR}"/lcy_sc_r_241220_241221_v01.bc \
		"${DISTDIR}"/lcy_sc_r_241220_241221_v02.bc \
		"${DISTDIR}"/lcy_sc_r_241220_241221_v03.bc \
		"${DISTDIR}"/lcy_sc_r_250411_250412_v01.bc \
		"${DISTDIR}"/lcy_sc_r_250412_250413_v01.bc \
		"${DISTDIR}"/lcy_sc_r_250412_250413_v02.bc \
		"${DISTDIR}"/lcy_sc_r_250412_250413_v03.bc \
		"${DISTDIR}"/lcy_sc_r_250412_250413_v04.bc \
		"${DISTDIR}"/lcy_sc_r_250412_250413_v05.bc \
		"${DISTDIR}"/lcy_sc_r_250413_250414_v01.bc \
		"${DISTDIR}"/lcy_sc_r_250413_250414_v02.bc \
		"${DISTDIR}"/lcy_sc_r_250413_250414_v03.bc \
		"${DISTDIR}"/lcy_sc_r_250413_250414_v04.bc \
		"${DISTDIR}"/lcy_sc_r_250413_250414_v05.bc \
		"${DISTDIR}"/lcy_sc_r_250414_250415_v01.bc \
		"${DISTDIR}"/lcy_sc_r_250415_250416_v01.bc \
		"${DISTDIR}"/lcy_sc_r_250415_250416_v02.bc \
		"${DISTDIR}"/lcy_sc_r_250415_250416_v03.bc \
		"${DISTDIR}"/lcy_sc_r_250415_250416_v04.bc \
		"${DISTDIR}"/lcy_sc_r_250416_250417_v01.bc \
		"${DISTDIR}"/lcy_sc_r_250416_250417_v02.bc \
		"${DISTDIR}"/lcy_sc_r_250416_250417_v03.bc \
		"${DISTDIR}"/lcy_sc_r_250416_250417_v04.bc \
		"${DISTDIR}"/lcy_sc_r_250416_250417_v05.bc \
		"${DISTDIR}"/lcy_sc_r_250417_250418_v01.bc \
		"${DISTDIR}"/lcy_sc_r_250417_250418_v02.bc \
		"${DISTDIR}"/lcy_sc_r_250417_250418_v03.bc \
		"${DISTDIR}"/lcy_sc_r_250418_250419_v01.bc \
		"${DISTDIR}"/lcy_sc_r_250418_250419_v02.bc \
		"${DISTDIR}"/lcy_sc_r_250419_250420_v01.bc \
		"${DISTDIR}"/lcy_sc_r_250419_250420_v02.bc \
		"${DISTDIR}"/lcy_sc_r_250419_250420_v03.bc \
		"${DISTDIR}"/lcy_sc_r_250419_250420_v04.bc \
		"${DISTDIR}"/lcy_sc_r_250420_250421_v01.bc \
		"${DISTDIR}"/lcy_sc_r_250420_250421_v02.bc \
		"${DISTDIR}"/lcy_sc_r_250420_250421_v03.bc \
		"${DISTDIR}"/lcy_sc_r_250420_250421_v04.bc \
		"${DISTDIR}"/lcy_sc_r_250420_250421_v05.bc \
		"${DISTDIR}"/lcy_sc_r_250421_250422_v01.bc \
		"${DISTDIR}"/lcy_sc_r_250421_250422_v02.bc \
		"${DISTDIR}"/lcy_sc_r_250422_250423_v01.bc \
		"${DISTDIR}"/lcy_sc_r_250422_250423_v02.bc \
		"${DISTDIR}"/lcy_sc_r_250422_250423_v03.bc \
		"${DISTDIR}"/lcy_sc_r_250423_250424_v01.bc \
		"${DISTDIR}"/lcy_sc_r_250423_250424_v02.bc \
		"${DISTDIR}"/lcy_sc_r_250424_250425_v01.bc \
		"${DISTDIR}"/lcy_sc_r_250424_250425_v02.bc \
		"${DISTDIR}"/lcy_sc_r_250424_250425_v03.bc \
		"${DISTDIR}"/lcy_sc_r_250424_250425_v04.bc \
		"${DISTDIR}"/lcy_sc_r_250424_250425_v05.bc \
		"${DISTDIR}"/lcy_sc_r_250425_250426_v01.bc \
		"${DISTDIR}"/lcy_sc_r_250426_250427_v01.bc \
		"${DISTDIR}"/lcy_sc_r_250427_250428_v01.bc \
		"${DISTDIR}"/lcy_sc_r_250428_250429_v01.bc \
		"${DISTDIR}"/lcy_sc_r_250428_250429_v02.bc \
		"${DISTDIR}"/lcy_sc_r_250428_250429_v03.bc \
		"${DISTDIR}"/lcy_sc_r_250428_250429_v04.bc \
		"${DISTDIR}"/lcy_sc_r_250428_250429_v05.bc \
		"${DISTDIR}"/lcy_sc_rel_211018_211025_v01.bc \
		"${DISTDIR}"/lcy_sc_rel_211025_211101_v01.bc \
		"${DISTDIR}"/lcy_sc_rel_231023_231030_v01.bc \
		"${DISTDIR}"/lcy_sc_rel_231023_231030_v02.bc \
		"${DISTDIR}"/lcy_sc_rel_231030_231106_v01.bc \
		"${DISTDIR}"/lcy_sc_rel_231030_231106_v02.bc \
		"${DISTDIR}"/lcy_sc_rel_231106_231113_v01.bc \
		"${DISTDIR}"/lcy_sc_rel_231106_231113_v02.bc \
		"${DISTDIR}"/lcy_sc_rel_241202_241209_v01.bc \
		"${DISTDIR}"/lcy_sc_rel_241202_241209_v02.bc \
		"${DISTDIR}"/lcy_sc_rel_241209_241216_v01.bc \
		"${DISTDIR}"/lcy_sc_rel_241209_241216_v02.bc \
		"${DISTDIR}"/lcy_sc_rel_241216_241223_v01.bc \
		"${DISTDIR}"/lcy_sc_rel_241216_241223_v02.bc \
		"${DISTDIR}"/lcy_sc_rel_250407_250414_v01.bc \
		"${DISTDIR}"/lcy_sc_rel_250407_250414_v02.bc \
		"${DISTDIR}"/lcy_sc_rel_250407_250414_v03.bc \
		"${DISTDIR}"/lcy_sc_rel_250414_250421_v01.bc \
		"${DISTDIR}"/lcy_sc_rel_250414_250421_v02.bc \
		"${DISTDIR}"/lcy_sc_rel_250421_250428_v01.bc \
		"${DISTDIR}"/lcy_sc_rel_250421_250428_v02.bc \
		"${DISTDIR}"/lcy_sc_rel_250428_250505_v01.bc \
		"${DISTDIR}"/lcy_sc_rel_250428_250505_v02.bc
}
