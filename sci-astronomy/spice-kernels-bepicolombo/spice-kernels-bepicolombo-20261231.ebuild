# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="JPL/ESA NAIF SPICE BepiColombo operational mission kernels (v434_20261226_003)"
HOMEPAGE="https://naif.jpl.nasa.gov/naif/data.html"
SRC_URI="
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mmo_sc_cruise_v03.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_hga_fcp_00259_20181020_20270114_f20261220_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_hga_scm_20181020_20190101_s20201020_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_hga_scm_20190101_20200101_s20230309_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_hga_scm_20200101_20210101_s20230309_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_hga_scm_20210101_20220101_s20230309_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_hga_scm_20220101_20230101_s20221229_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_hga_scm_20230101_20240101_s20240104_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_hga_scm_20240101_20250101_s20241230_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_hga_scm_20250101_20260101_s20260128_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_hga_scm_20260101_20260131_s20260205_v03.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_hga_scm_20260201_20260228_s20260303_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_hga_scm_20260301_20260331_s20260325_v05.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_hga_scm_20260401_20260430_s20260503_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_hga_scm_20260501_20260531_s20260613_v05.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_hga_scm_20260601_20260630_s20260702_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_hga_scm_20260701_20260731_s20260803_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_hga_scm_20260801_20260831_s20260828_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_hga_scm_20260901_20260930_s20260930_v03.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_hga_scm_20261001_20261031_s20261028_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_hga_scm_20261101_20261130_s20261127_v04.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_hga_scm_20261201_20261226_s20261223_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_magboom_default_s20191107_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_mga_scm_20181020_20190101_s20240807_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_mga_scm_20190101_20200101_s20240807_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_mga_scm_20200101_20210101_s20240807_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_mga_scm_20210101_20220101_s20240807_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_mga_scm_20220101_20230101_s20240807_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_mga_scm_20230101_20240101_s20240807_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_mga_scm_20240101_20250101_s20241230_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_mga_scm_20250101_20260101_s20260128_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_mga_scm_20260101_20260131_s20260205_v03.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_mga_scm_20260201_20260228_s20260303_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_mga_scm_20260301_20260331_s20260325_v05.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_mga_scm_20260401_20260430_s20260503_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_mga_scm_20260501_20260531_s20260613_v05.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_mga_scm_20260601_20260630_s20260702_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_mga_scm_20260701_20260731_s20260803_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_mga_scm_20260801_20260831_s20260828_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_mga_scm_20260901_20260930_s20260930_v03.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_mga_scm_20261001_20261031_s20261028_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_mga_scm_20261101_20261130_s20261127_v04.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_mga_scm_20261201_20261226_s20261223_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_sa_scm_20181020_20190101_s20211202_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_sa_scm_20190101_20200101_s20230309_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_sa_scm_20200101_20210101_s20230309_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_sa_scm_20210101_20220101_s20230309_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_sa_scm_20220101_20230101_s20221229_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_sa_scm_20230101_20240101_s20240104_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_sa_scm_20240101_20250101_s20241230_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_sa_scm_20250101_20260101_s20260128_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_sa_scm_20260101_20260131_s20260205_v03.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_sa_scm_20260201_20260228_s20260303_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_sa_scm_20260301_20260331_s20260325_v05.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_sa_scm_20260401_20260430_s20260503_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_sa_scm_20260501_20260531_s20260613_v05.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_sa_scm_20260601_20260630_s20260702_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_sa_scm_20260701_20260731_s20260803_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_sa_scm_20260801_20260831_s20260828_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_sa_scm_20260901_20260930_s20260930_v03.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_sa_scm_20261001_20261031_s20261028_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_sa_scm_20261101_20261130_s20261127_v04.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_sa_scm_20261201_20261226_s20261223_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_sc_fcp_00259_20181020_20270114_f20181127_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_sc_prelaunch_f20181121_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_sc_scc_20181019_20190101_s20230309_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_sc_scc_20190101_20200101_s20230309_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_sc_scc_20200101_20210101_s20230309_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_sc_scc_20210101_20220101_s20230309_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_sc_scc_20220101_20230101_s20221229_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_sc_scc_20230101_20240101_s20240104_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_sc_scc_20240101_20250101_s20241230_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_sc_scc_20250101_20260101_s20260128_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_sc_scc_20260101_20260131_s20260205_v03.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_sc_scc_20260201_20260228_s20260303_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_sc_scc_20260301_20260331_s20260325_v05.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_sc_scc_20260401_20260430_s20260503_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_sc_scc_20260501_20260531_s20260613_v05.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_sc_scc_20260601_20260630_s20260702_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_sc_scc_20260701_20260731_s20260803_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_sc_scc_20260801_20260831_s20260828_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_sc_scc_20260901_20260930_s20260930_v03.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_sc_scc_20261001_20261031_s20261028_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_sc_scc_20261101_20261130_s20261127_v04.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_sc_scc_20261201_20261226_s20261223_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_sc_scm_20181020_20190101_s20240615_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_sc_scm_20190101_20200101_s20240615_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_sc_scm_20200101_20210101_s20240615_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_sc_scm_20210101_20220101_s20240615_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_sc_scm_20220101_20230101_s20240615_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_sc_scm_20230101_20240101_s20240104_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_sc_scm_20240101_20250101_s20241230_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_sc_scm_20250101_20260101_s20260128_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_sc_scm_20260101_20260131_s20260205_v03.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_sc_scm_20260201_20260228_s20260303_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_sc_scm_20260301_20260331_s20260325_v05.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_sc_scm_20260401_20260430_s20260503_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_sc_scm_20260501_20260531_s20260613_v05.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_sc_scm_20260601_20260630_s20260702_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_sc_scm_20260701_20260731_s20260803_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_sc_scm_20260801_20260831_s20260828_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_sc_scm_20260901_20260930_s20260930_v03.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_sc_scm_20261001_20261031_s20261028_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_sc_scm_20261101_20261130_s20261127_v04.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mpo_sc_scm_20261201_20261226_s20261223_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mtm_sa_scm_20181020_20190101_s20200109_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mtm_sa_scm_20190101_20200101_s20230309_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mtm_sa_scm_20200101_20210101_s20230309_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mtm_sa_scm_20210101_20220101_s20230309_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mtm_sa_scm_20220101_20230101_s20221229_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mtm_sa_scm_20230101_20240101_s20240104_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mtm_sa_scm_20240101_20250101_s20241230_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mtm_sa_scm_20250101_20260101_s20260128_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mtm_sa_scm_20260101_20260131_s20260205_v03.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mtm_sa_scm_20260201_20260228_s20260303_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mtm_sa_scm_20260301_20260331_s20260325_v05.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mtm_sa_scm_20260401_20260430_s20260503_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mtm_sa_scm_20260501_20260531_s20260613_v05.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mtm_sa_scm_20260601_20260630_s20260702_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mtm_sa_scm_20260701_20260731_s20260803_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mtm_sa_scm_20260801_20260831_s20260828_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mtm_sa_scm_20260901_20260903_s20260902_v05.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mtm_sa_scm_20261121_20261121_s20261122_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mtm_sa_scm_20261201_20261218_s20261207_v03.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mtm_sc_cruise_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ck/bc_mtm_sep_fcp_92004_20181118_20250714_f20181127_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/dsk/bc_mmo_sc_bus_v02.bds
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/dsk/bc_mpo_sc_bus_v03.bds
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/dsk/bc_mpo_sc_hga_v02.bds
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/dsk/bc_mpo_sc_mag_v01.bds
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/dsk/bc_mpo_sc_mga_v02.bds
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/dsk/bc_mpo_sc_mosif_v02.bds
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/dsk/bc_mpo_sc_sa_v02.bds
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/dsk/bc_mtm_sc_bus_v02.bds
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/dsk/bc_mtm_sc_samx_v02.bds
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/dsk/bc_mtm_sc_sapx_v02.bds
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/dsk/mercury_m002_mes_v02.bds
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/fk/bc_dsk_surfaces_v04.tf
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/fk/bc_mmo_v14.tf
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/fk/bc_mpo_v41.tf
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/fk/bc_mtm_v12.tf
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/fk/bc_ops_v02.tf
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/fk/bc_sci_v13.tf
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/fk/earthfixeditrf93.tf
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/fk/earthstns_jaxa_20230905.tf
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/fk/rssd0004.tf
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ik/bc_mmo_mppe_v04.ti
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ik/bc_mmo_msasi_v03.ti
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ik/bc_mmo_ssas_v01.ti
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ik/bc_mpo_aux_v01.ti
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ik/bc_mpo_bela_v09.ti
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ik/bc_mpo_berm_v00.ti
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ik/bc_mpo_mertis_v11.ti
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ik/bc_mpo_mgns_v04.ti
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ik/bc_mpo_mixs_v06.ti
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ik/bc_mpo_phebus_v06.ti
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ik/bc_mpo_serena_v10.ti
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ik/bc_mpo_simbio-sys_v11.ti
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ik/bc_mpo_sixs_v10.ti
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ik/bc_mpo_str_v02.ti
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/ik/bc_mtm_mcam_v05.ti
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/pck/de403_masses.tpc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/pck/earth_000101_270323_261225.bpc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/pck/pck00011_bc_v00.tpc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/sclk/bc_mmo_fict_20231129.tsc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/sclk/bc_mmo_step_20240103.tsc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/sclk/bc_mpo_fict_20181127.tsc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/sclk/bc_mpo_step_20261223.tsc
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/spk/bc_mmo_cruise_v03.bsp
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/spk/bc_mmo_struct_v01.bsp
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/spk/bc_mpo_cog_fcp_00259_20181020_20270113_v02.bsp
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/spk/bc_mpo_cog_v03.bsp
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/spk/bc_mpo_fcp_00259_20181020_20270712_v02.bsp
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/spk/bc_mpo_prelaunch_v01.bsp
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/spk/bc_mpo_schulte_vector_v01.bsp
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/spk/bc_mpo_struct_v13.bsp
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/spk/bc_mtm_cruise_v02.bsp
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/spk/bc_mtm_struct_v06.bsp
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/spk/bc_sci_v02.bsp
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/spk/earthstns_jaxa_20230905.bsp
	https://naif.jpl.nasa.gov/pub/naif/BEPICOLOMBO/kernels/mk/bc_ops_v434_20261226_003.tm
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
		"${DISTDIR}"/bc_mmo_sc_cruise_v03.bc \
		"${DISTDIR}"/bc_mpo_hga_fcp_00259_20181020_20270114_f20261220_v02.bc \
		"${DISTDIR}"/bc_mpo_hga_scm_20181020_20190101_s20201020_v02.bc \
		"${DISTDIR}"/bc_mpo_hga_scm_20190101_20200101_s20230309_v01.bc \
		"${DISTDIR}"/bc_mpo_hga_scm_20200101_20210101_s20230309_v01.bc \
		"${DISTDIR}"/bc_mpo_hga_scm_20210101_20220101_s20230309_v01.bc \
		"${DISTDIR}"/bc_mpo_hga_scm_20220101_20230101_s20221229_v01.bc \
		"${DISTDIR}"/bc_mpo_hga_scm_20230101_20240101_s20240104_v01.bc \
		"${DISTDIR}"/bc_mpo_hga_scm_20240101_20250101_s20241230_v01.bc \
		"${DISTDIR}"/bc_mpo_hga_scm_20250101_20260101_s20260128_v02.bc \
		"${DISTDIR}"/bc_mpo_hga_scm_20260101_20260131_s20260205_v03.bc \
		"${DISTDIR}"/bc_mpo_hga_scm_20260201_20260228_s20260303_v01.bc \
		"${DISTDIR}"/bc_mpo_hga_scm_20260301_20260331_s20260325_v05.bc \
		"${DISTDIR}"/bc_mpo_hga_scm_20260401_20260430_s20260503_v01.bc \
		"${DISTDIR}"/bc_mpo_hga_scm_20260501_20260531_s20260613_v05.bc \
		"${DISTDIR}"/bc_mpo_hga_scm_20260601_20260630_s20260702_v01.bc \
		"${DISTDIR}"/bc_mpo_hga_scm_20260701_20260731_s20260803_v01.bc \
		"${DISTDIR}"/bc_mpo_hga_scm_20260801_20260831_s20260828_v01.bc \
		"${DISTDIR}"/bc_mpo_hga_scm_20260901_20260930_s20260930_v03.bc \
		"${DISTDIR}"/bc_mpo_hga_scm_20261001_20261031_s20261028_v02.bc \
		"${DISTDIR}"/bc_mpo_hga_scm_20261101_20261130_s20261127_v04.bc \
		"${DISTDIR}"/bc_mpo_hga_scm_20261201_20261226_s20261223_v02.bc \
		"${DISTDIR}"/bc_mpo_magboom_default_s20191107_v01.bc \
		"${DISTDIR}"/bc_mpo_mga_scm_20181020_20190101_s20240807_v01.bc \
		"${DISTDIR}"/bc_mpo_mga_scm_20190101_20200101_s20240807_v01.bc \
		"${DISTDIR}"/bc_mpo_mga_scm_20200101_20210101_s20240807_v01.bc \
		"${DISTDIR}"/bc_mpo_mga_scm_20210101_20220101_s20240807_v01.bc \
		"${DISTDIR}"/bc_mpo_mga_scm_20220101_20230101_s20240807_v01.bc \
		"${DISTDIR}"/bc_mpo_mga_scm_20230101_20240101_s20240807_v01.bc \
		"${DISTDIR}"/bc_mpo_mga_scm_20240101_20250101_s20241230_v01.bc \
		"${DISTDIR}"/bc_mpo_mga_scm_20250101_20260101_s20260128_v02.bc \
		"${DISTDIR}"/bc_mpo_mga_scm_20260101_20260131_s20260205_v03.bc \
		"${DISTDIR}"/bc_mpo_mga_scm_20260201_20260228_s20260303_v01.bc \
		"${DISTDIR}"/bc_mpo_mga_scm_20260301_20260331_s20260325_v05.bc \
		"${DISTDIR}"/bc_mpo_mga_scm_20260401_20260430_s20260503_v01.bc \
		"${DISTDIR}"/bc_mpo_mga_scm_20260501_20260531_s20260613_v05.bc \
		"${DISTDIR}"/bc_mpo_mga_scm_20260601_20260630_s20260702_v01.bc \
		"${DISTDIR}"/bc_mpo_mga_scm_20260701_20260731_s20260803_v01.bc \
		"${DISTDIR}"/bc_mpo_mga_scm_20260801_20260831_s20260828_v01.bc \
		"${DISTDIR}"/bc_mpo_mga_scm_20260901_20260930_s20260930_v03.bc \
		"${DISTDIR}"/bc_mpo_mga_scm_20261001_20261031_s20261028_v02.bc \
		"${DISTDIR}"/bc_mpo_mga_scm_20261101_20261130_s20261127_v04.bc \
		"${DISTDIR}"/bc_mpo_mga_scm_20261201_20261226_s20261223_v02.bc \
		"${DISTDIR}"/bc_mpo_sa_scm_20181020_20190101_s20211202_v01.bc \
		"${DISTDIR}"/bc_mpo_sa_scm_20190101_20200101_s20230309_v01.bc \
		"${DISTDIR}"/bc_mpo_sa_scm_20200101_20210101_s20230309_v01.bc \
		"${DISTDIR}"/bc_mpo_sa_scm_20210101_20220101_s20230309_v01.bc \
		"${DISTDIR}"/bc_mpo_sa_scm_20220101_20230101_s20221229_v01.bc \
		"${DISTDIR}"/bc_mpo_sa_scm_20230101_20240101_s20240104_v01.bc \
		"${DISTDIR}"/bc_mpo_sa_scm_20240101_20250101_s20241230_v01.bc \
		"${DISTDIR}"/bc_mpo_sa_scm_20250101_20260101_s20260128_v02.bc \
		"${DISTDIR}"/bc_mpo_sa_scm_20260101_20260131_s20260205_v03.bc \
		"${DISTDIR}"/bc_mpo_sa_scm_20260201_20260228_s20260303_v01.bc \
		"${DISTDIR}"/bc_mpo_sa_scm_20260301_20260331_s20260325_v05.bc \
		"${DISTDIR}"/bc_mpo_sa_scm_20260401_20260430_s20260503_v01.bc \
		"${DISTDIR}"/bc_mpo_sa_scm_20260501_20260531_s20260613_v05.bc \
		"${DISTDIR}"/bc_mpo_sa_scm_20260601_20260630_s20260702_v01.bc \
		"${DISTDIR}"/bc_mpo_sa_scm_20260701_20260731_s20260803_v01.bc \
		"${DISTDIR}"/bc_mpo_sa_scm_20260801_20260831_s20260828_v01.bc \
		"${DISTDIR}"/bc_mpo_sa_scm_20260901_20260930_s20260930_v03.bc \
		"${DISTDIR}"/bc_mpo_sa_scm_20261001_20261031_s20261028_v02.bc \
		"${DISTDIR}"/bc_mpo_sa_scm_20261101_20261130_s20261127_v04.bc \
		"${DISTDIR}"/bc_mpo_sa_scm_20261201_20261226_s20261223_v02.bc \
		"${DISTDIR}"/bc_mpo_sc_fcp_00259_20181020_20270114_f20181127_v02.bc \
		"${DISTDIR}"/bc_mpo_sc_prelaunch_f20181121_v01.bc \
		"${DISTDIR}"/bc_mpo_sc_scc_20181019_20190101_s20230309_v01.bc \
		"${DISTDIR}"/bc_mpo_sc_scc_20190101_20200101_s20230309_v01.bc \
		"${DISTDIR}"/bc_mpo_sc_scc_20200101_20210101_s20230309_v01.bc \
		"${DISTDIR}"/bc_mpo_sc_scc_20210101_20220101_s20230309_v01.bc \
		"${DISTDIR}"/bc_mpo_sc_scc_20220101_20230101_s20221229_v01.bc \
		"${DISTDIR}"/bc_mpo_sc_scc_20230101_20240101_s20240104_v01.bc \
		"${DISTDIR}"/bc_mpo_sc_scc_20240101_20250101_s20241230_v01.bc \
		"${DISTDIR}"/bc_mpo_sc_scc_20250101_20260101_s20260128_v01.bc \
		"${DISTDIR}"/bc_mpo_sc_scc_20260101_20260131_s20260205_v03.bc \
		"${DISTDIR}"/bc_mpo_sc_scc_20260201_20260228_s20260303_v01.bc \
		"${DISTDIR}"/bc_mpo_sc_scc_20260301_20260331_s20260325_v05.bc \
		"${DISTDIR}"/bc_mpo_sc_scc_20260401_20260430_s20260503_v01.bc \
		"${DISTDIR}"/bc_mpo_sc_scc_20260501_20260531_s20260613_v05.bc \
		"${DISTDIR}"/bc_mpo_sc_scc_20260601_20260630_s20260702_v01.bc \
		"${DISTDIR}"/bc_mpo_sc_scc_20260701_20260731_s20260803_v01.bc \
		"${DISTDIR}"/bc_mpo_sc_scc_20260801_20260831_s20260828_v01.bc \
		"${DISTDIR}"/bc_mpo_sc_scc_20260901_20260930_s20260930_v03.bc \
		"${DISTDIR}"/bc_mpo_sc_scc_20261001_20261031_s20261028_v02.bc \
		"${DISTDIR}"/bc_mpo_sc_scc_20261101_20261130_s20261127_v04.bc \
		"${DISTDIR}"/bc_mpo_sc_scc_20261201_20261226_s20261223_v02.bc \
		"${DISTDIR}"/bc_mpo_sc_scm_20181020_20190101_s20240615_v01.bc \
		"${DISTDIR}"/bc_mpo_sc_scm_20190101_20200101_s20240615_v01.bc \
		"${DISTDIR}"/bc_mpo_sc_scm_20200101_20210101_s20240615_v01.bc \
		"${DISTDIR}"/bc_mpo_sc_scm_20210101_20220101_s20240615_v01.bc \
		"${DISTDIR}"/bc_mpo_sc_scm_20220101_20230101_s20240615_v01.bc \
		"${DISTDIR}"/bc_mpo_sc_scm_20230101_20240101_s20240104_v01.bc \
		"${DISTDIR}"/bc_mpo_sc_scm_20240101_20250101_s20241230_v01.bc \
		"${DISTDIR}"/bc_mpo_sc_scm_20250101_20260101_s20260128_v01.bc \
		"${DISTDIR}"/bc_mpo_sc_scm_20260101_20260131_s20260205_v03.bc \
		"${DISTDIR}"/bc_mpo_sc_scm_20260201_20260228_s20260303_v01.bc \
		"${DISTDIR}"/bc_mpo_sc_scm_20260301_20260331_s20260325_v05.bc \
		"${DISTDIR}"/bc_mpo_sc_scm_20260401_20260430_s20260503_v01.bc \
		"${DISTDIR}"/bc_mpo_sc_scm_20260501_20260531_s20260613_v05.bc \
		"${DISTDIR}"/bc_mpo_sc_scm_20260601_20260630_s20260702_v01.bc \
		"${DISTDIR}"/bc_mpo_sc_scm_20260701_20260731_s20260803_v01.bc \
		"${DISTDIR}"/bc_mpo_sc_scm_20260801_20260831_s20260828_v01.bc \
		"${DISTDIR}"/bc_mpo_sc_scm_20260901_20260930_s20260930_v03.bc \
		"${DISTDIR}"/bc_mpo_sc_scm_20261001_20261031_s20261028_v02.bc \
		"${DISTDIR}"/bc_mpo_sc_scm_20261101_20261130_s20261127_v04.bc \
		"${DISTDIR}"/bc_mpo_sc_scm_20261201_20261226_s20261223_v02.bc \
		"${DISTDIR}"/bc_mtm_sa_scm_20181020_20190101_s20200109_v02.bc \
		"${DISTDIR}"/bc_mtm_sa_scm_20190101_20200101_s20230309_v01.bc \
		"${DISTDIR}"/bc_mtm_sa_scm_20200101_20210101_s20230309_v01.bc \
		"${DISTDIR}"/bc_mtm_sa_scm_20210101_20220101_s20230309_v01.bc \
		"${DISTDIR}"/bc_mtm_sa_scm_20220101_20230101_s20221229_v01.bc \
		"${DISTDIR}"/bc_mtm_sa_scm_20230101_20240101_s20240104_v01.bc \
		"${DISTDIR}"/bc_mtm_sa_scm_20240101_20250101_s20241230_v01.bc \
		"${DISTDIR}"/bc_mtm_sa_scm_20250101_20260101_s20260128_v02.bc \
		"${DISTDIR}"/bc_mtm_sa_scm_20260101_20260131_s20260205_v03.bc \
		"${DISTDIR}"/bc_mtm_sa_scm_20260201_20260228_s20260303_v01.bc \
		"${DISTDIR}"/bc_mtm_sa_scm_20260301_20260331_s20260325_v05.bc \
		"${DISTDIR}"/bc_mtm_sa_scm_20260401_20260430_s20260503_v01.bc \
		"${DISTDIR}"/bc_mtm_sa_scm_20260501_20260531_s20260613_v05.bc \
		"${DISTDIR}"/bc_mtm_sa_scm_20260601_20260630_s20260702_v01.bc \
		"${DISTDIR}"/bc_mtm_sa_scm_20260701_20260731_s20260803_v01.bc \
		"${DISTDIR}"/bc_mtm_sa_scm_20260801_20260831_s20260828_v01.bc \
		"${DISTDIR}"/bc_mtm_sa_scm_20260901_20260903_s20260902_v05.bc \
		"${DISTDIR}"/bc_mtm_sa_scm_20261121_20261121_s20261122_v01.bc \
		"${DISTDIR}"/bc_mtm_sa_scm_20261201_20261218_s20261207_v03.bc \
		"${DISTDIR}"/bc_mtm_sc_cruise_v02.bc \
		"${DISTDIR}"/bc_mtm_sep_fcp_92004_20181118_20250714_f20181127_v01.bc \
		"${DISTDIR}"/bc_mmo_sc_bus_v02.bds \
		"${DISTDIR}"/bc_mpo_sc_bus_v03.bds \
		"${DISTDIR}"/bc_mpo_sc_hga_v02.bds \
		"${DISTDIR}"/bc_mpo_sc_mag_v01.bds \
		"${DISTDIR}"/bc_mpo_sc_mga_v02.bds \
		"${DISTDIR}"/bc_mpo_sc_mosif_v02.bds \
		"${DISTDIR}"/bc_mpo_sc_sa_v02.bds \
		"${DISTDIR}"/bc_mtm_sc_bus_v02.bds \
		"${DISTDIR}"/bc_mtm_sc_samx_v02.bds \
		"${DISTDIR}"/bc_mtm_sc_sapx_v02.bds \
		"${DISTDIR}"/mercury_m002_mes_v02.bds \
		"${DISTDIR}"/bc_dsk_surfaces_v04.tf \
		"${DISTDIR}"/bc_mmo_v14.tf \
		"${DISTDIR}"/bc_mpo_v41.tf \
		"${DISTDIR}"/bc_mtm_v12.tf \
		"${DISTDIR}"/bc_ops_v02.tf \
		"${DISTDIR}"/bc_sci_v13.tf \
		"${DISTDIR}"/earthfixeditrf93.tf \
		"${DISTDIR}"/earthstns_jaxa_20230905.tf \
		"${DISTDIR}"/rssd0004.tf \
		"${DISTDIR}"/bc_mmo_mppe_v04.ti \
		"${DISTDIR}"/bc_mmo_msasi_v03.ti \
		"${DISTDIR}"/bc_mmo_ssas_v01.ti \
		"${DISTDIR}"/bc_mpo_aux_v01.ti \
		"${DISTDIR}"/bc_mpo_bela_v09.ti \
		"${DISTDIR}"/bc_mpo_berm_v00.ti \
		"${DISTDIR}"/bc_mpo_mertis_v11.ti \
		"${DISTDIR}"/bc_mpo_mgns_v04.ti \
		"${DISTDIR}"/bc_mpo_mixs_v06.ti \
		"${DISTDIR}"/bc_mpo_phebus_v06.ti \
		"${DISTDIR}"/bc_mpo_serena_v10.ti \
		"${DISTDIR}"/bc_mpo_simbio-sys_v11.ti \
		"${DISTDIR}"/bc_mpo_sixs_v10.ti \
		"${DISTDIR}"/bc_mpo_str_v02.ti \
		"${DISTDIR}"/bc_mtm_mcam_v05.ti \
		"${DISTDIR}"/de403_masses.tpc \
		"${DISTDIR}"/earth_000101_270323_261225.bpc \
		"${DISTDIR}"/pck00011_bc_v00.tpc \
		"${DISTDIR}"/bc_mmo_fict_20231129.tsc \
		"${DISTDIR}"/bc_mmo_step_20240103.tsc \
		"${DISTDIR}"/bc_mpo_fict_20181127.tsc \
		"${DISTDIR}"/bc_mpo_step_20261223.tsc \
		"${DISTDIR}"/bc_mmo_cruise_v03.bsp \
		"${DISTDIR}"/bc_mmo_struct_v01.bsp \
		"${DISTDIR}"/bc_mpo_cog_fcp_00259_20181020_20270113_v02.bsp \
		"${DISTDIR}"/bc_mpo_cog_v03.bsp \
		"${DISTDIR}"/bc_mpo_fcp_00259_20181020_20270712_v02.bsp \
		"${DISTDIR}"/bc_mpo_prelaunch_v01.bsp \
		"${DISTDIR}"/bc_mpo_schulte_vector_v01.bsp \
		"${DISTDIR}"/bc_mpo_struct_v13.bsp \
		"${DISTDIR}"/bc_mtm_cruise_v02.bsp \
		"${DISTDIR}"/bc_mtm_struct_v06.bsp \
		"${DISTDIR}"/bc_sci_v02.bsp \
		"${DISTDIR}"/earthstns_jaxa_20230905.bsp \
		"${DISTDIR}"/bc_ops_v434_20261226_003.tm
}
