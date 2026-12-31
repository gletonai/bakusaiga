# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="JPL NAIF SPICE JUICE s011 tr03 scenario metakernel set v474_20261204_001"
HOMEPAGE="https://naif.jpl.nasa.gov/naif/data.html"
SRC_URI="
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/ck/juice_sc_crema_5_1_150lb_23_1_a3_default_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/ck/juice_sc_crema_5_1_150lb_23_1_a3_comms_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/ck/juice_sc_crema_5_1_150lb_23_1_a3_conjctn_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/ck/juice_sc_crema_5_1_150lb_23_1_a3_flybys_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/ck/juice_sc_crema_5_1_150lb_23_1_a3_baseline_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/ck/juice_sc_ptr_soc_s011_01_s10p00_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/ck/juice_lpbooms_f160326_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/ck/juice_magboom_f160326_v04.bc
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/ck/juice_majis_scan_zero_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/ck/juice_swi_scan_zero_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/ck/juice_sa_crema_5_1_150lb_23_1_a3_default_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/ck/juice_sa_crema_5_1_150lb_23_1_a3_baseline_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/ck/juice_sa_ptr_soc_s011_01_sxxpyy_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/ck/juice_mga_crema_5_1_150lb_23_1_a3_default_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/ck/juice_mga_crema_5_1_150lb_23_1_a3_baseline_v02.bc
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/ck/juice_mga_ptr_soc_s011_01_sxxpyy_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/fk/juice_v47.tf
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/fk/juice_sci_v21.tf
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/fk/juice_ops_v13.tf
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/fk/juice_dsk_surfaces_v11.tf
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/fk/juice_roi_v02.tf
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/fk/juice_events_crema_5_1_150lb_23_1_a3_v03.tf
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/fk/juice_rime_target_crema_5_1_150lb_23_1_a3_v01.tf
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/fk/juice_stations_topo_v02.tf
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/ik/juice_gala_v05.ti
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/ik/juice_janus_v08.ti
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/ik/juice_jmc_v05.ti
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/ik/juice_jmag_v02.ti
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/ik/juice_majis_v09.ti
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/ik/juice_navcam_v02.ti
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/ik/juice_pep_v16.ti
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/ik/juice_radem_v04.ti
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/ik/juice_rime_v05.ti
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/ik/juice_rpwi_v03.ti
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/ik/juice_str_v01.ti
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/ik/juice_swi_v07.ti
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/ik/juice_uvs_v08.ti
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/ik/juice_aux_v02.ti
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/pck/inpop19a_moon_pa_v01.bpc
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/pck/juice_jup015.tpc
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/pck/juice_roi_v01.tpc
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/sclk/juice_fict_160326_v02.tsc
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/spk/juice_sci_v04.bsp
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/spk/juice_struct_v22.bsp
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/spk/juice_struct_internal_v01.bsp
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/spk/juice_cog_v00.bsp
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/spk/juice_roi_v02.bsp
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/spk/mar085_20200101_20400101.bsp
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/spk/earthstns_fx_201023.bsp
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/spk/juice_earthstns_v02.bsp
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/spk/juice_cruise_minor_bodies_v03.bsp
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/spk/jup365_19900101_20500101.bsp
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/spk/jup347_19900101_20500101.bsp
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/spk/jup348_19900101_20500101.bsp
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/spk/jup349_19900101_20500101.bsp
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/spk/noe-5-2017-gal-a-reduced_20200101_20380902.bsp
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/spk/juice_crema_5_1_150lb_23_1_a3_v01.bsp
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/dsk/juice_europa_plasma_torus_v03.bds
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/dsk/juice_io_plasma_torus_v05.bds
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/dsk/juice_jup_ama_gos_ring_v02.bds
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/dsk/juice_jup_halo_ring_v04.bds
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/dsk/juice_jup_main_ring_v04.bds
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/dsk/juice_jup_the_ring_ext_v01.bds
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/dsk/juice_jup_the_gos_ring_v02.bds
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/dsk/juice_sc_fixed_v01.bds
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/dsk/juice_sc_bus_v07.bds
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/dsk/juice_sc_gala_v02.bds
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/dsk/juice_sc_janus_v02.bds
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/dsk/juice_sc_jmc1_v02.bds
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/dsk/juice_sc_jmc2_v02.bds
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/dsk/juice_sc_navcam1_v01.bds
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/dsk/juice_sc_navcam2_v01.bds
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/dsk/juice_sc_lpb1_v02.bds
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/dsk/juice_sc_lpb2_v02.bds
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/dsk/juice_sc_lpb3_v02.bds
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/dsk/juice_sc_lpb4_v02.bds
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/dsk/juice_sc_rwi_v04.bds
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/dsk/juice_sc_scm_v03.bds
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/dsk/juice_sc_mag_v06.bds
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/dsk/juice_sc_majis_v02.bds
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/dsk/juice_sc_mga_apm_v04.bds
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/dsk/juice_sc_mga_dish_v04.bds
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/dsk/juice_sc_pep_jdc_v02.bds
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/dsk/juice_sc_pep_jei_v02.bds
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/dsk/juice_sc_pep_jeni_v02.bds
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/dsk/juice_sc_pep_jna_v02.bds
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/dsk/juice_sc_pep_nim_v02.bds
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/dsk/juice_sc_rimemx_v03.bds
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/dsk/juice_sc_rimepx_v03.bds
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/dsk/juice_sc_sapy_v02.bds
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/dsk/juice_sc_samy_v02.bds
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/dsk/juice_sc_str1_v02.bds
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/dsk/juice_sc_str2_v02.bds
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/dsk/juice_sc_str3_v02.bds
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/dsk/juice_sc_swi_v03.bds
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/dsk/juice_sc_uvs_v01.bds
	https://naif.jpl.nasa.gov/pub/naif/JUICE/kernels/mk/juice_s011_tr03_v474_20261204_001.tm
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
		"${DISTDIR}"/juice_sc_crema_5_1_150lb_23_1_a3_default_v01.bc \
		"${DISTDIR}"/juice_sc_crema_5_1_150lb_23_1_a3_comms_v01.bc \
		"${DISTDIR}"/juice_sc_crema_5_1_150lb_23_1_a3_conjctn_v01.bc \
		"${DISTDIR}"/juice_sc_crema_5_1_150lb_23_1_a3_flybys_v01.bc \
		"${DISTDIR}"/juice_sc_crema_5_1_150lb_23_1_a3_baseline_v02.bc \
		"${DISTDIR}"/juice_sc_ptr_soc_s011_01_s10p00_v01.bc \
		"${DISTDIR}"/juice_lpbooms_f160326_v01.bc \
		"${DISTDIR}"/juice_magboom_f160326_v04.bc \
		"${DISTDIR}"/juice_majis_scan_zero_v02.bc \
		"${DISTDIR}"/juice_swi_scan_zero_v02.bc \
		"${DISTDIR}"/juice_sa_crema_5_1_150lb_23_1_a3_default_v01.bc \
		"${DISTDIR}"/juice_sa_crema_5_1_150lb_23_1_a3_baseline_v02.bc \
		"${DISTDIR}"/juice_sa_ptr_soc_s011_01_sxxpyy_v01.bc \
		"${DISTDIR}"/juice_mga_crema_5_1_150lb_23_1_a3_default_v01.bc \
		"${DISTDIR}"/juice_mga_crema_5_1_150lb_23_1_a3_baseline_v02.bc \
		"${DISTDIR}"/juice_mga_ptr_soc_s011_01_sxxpyy_v01.bc \
		"${DISTDIR}"/juice_v47.tf \
		"${DISTDIR}"/juice_sci_v21.tf \
		"${DISTDIR}"/juice_ops_v13.tf \
		"${DISTDIR}"/juice_dsk_surfaces_v11.tf \
		"${DISTDIR}"/juice_roi_v02.tf \
		"${DISTDIR}"/juice_events_crema_5_1_150lb_23_1_a3_v03.tf \
		"${DISTDIR}"/juice_rime_target_crema_5_1_150lb_23_1_a3_v01.tf \
		"${DISTDIR}"/juice_stations_topo_v02.tf \
		"${DISTDIR}"/juice_gala_v05.ti \
		"${DISTDIR}"/juice_janus_v08.ti \
		"${DISTDIR}"/juice_jmc_v05.ti \
		"${DISTDIR}"/juice_jmag_v02.ti \
		"${DISTDIR}"/juice_majis_v09.ti \
		"${DISTDIR}"/juice_navcam_v02.ti \
		"${DISTDIR}"/juice_pep_v16.ti \
		"${DISTDIR}"/juice_radem_v04.ti \
		"${DISTDIR}"/juice_rime_v05.ti \
		"${DISTDIR}"/juice_rpwi_v03.ti \
		"${DISTDIR}"/juice_str_v01.ti \
		"${DISTDIR}"/juice_swi_v07.ti \
		"${DISTDIR}"/juice_uvs_v08.ti \
		"${DISTDIR}"/juice_aux_v02.ti \
		"${DISTDIR}"/inpop19a_moon_pa_v01.bpc \
		"${DISTDIR}"/juice_jup015.tpc \
		"${DISTDIR}"/juice_roi_v01.tpc \
		"${DISTDIR}"/juice_fict_160326_v02.tsc \
		"${DISTDIR}"/juice_sci_v04.bsp \
		"${DISTDIR}"/juice_struct_v22.bsp \
		"${DISTDIR}"/juice_struct_internal_v01.bsp \
		"${DISTDIR}"/juice_cog_v00.bsp \
		"${DISTDIR}"/juice_roi_v02.bsp \
		"${DISTDIR}"/mar085_20200101_20400101.bsp \
		"${DISTDIR}"/earthstns_fx_201023.bsp \
		"${DISTDIR}"/juice_earthstns_v02.bsp \
		"${DISTDIR}"/juice_cruise_minor_bodies_v03.bsp \
		"${DISTDIR}"/jup365_19900101_20500101.bsp \
		"${DISTDIR}"/jup347_19900101_20500101.bsp \
		"${DISTDIR}"/jup348_19900101_20500101.bsp \
		"${DISTDIR}"/jup349_19900101_20500101.bsp \
		"${DISTDIR}"/noe-5-2017-gal-a-reduced_20200101_20380902.bsp \
		"${DISTDIR}"/juice_crema_5_1_150lb_23_1_a3_v01.bsp \
		"${DISTDIR}"/juice_europa_plasma_torus_v03.bds \
		"${DISTDIR}"/juice_io_plasma_torus_v05.bds \
		"${DISTDIR}"/juice_jup_ama_gos_ring_v02.bds \
		"${DISTDIR}"/juice_jup_halo_ring_v04.bds \
		"${DISTDIR}"/juice_jup_main_ring_v04.bds \
		"${DISTDIR}"/juice_jup_the_ring_ext_v01.bds \
		"${DISTDIR}"/juice_jup_the_gos_ring_v02.bds \
		"${DISTDIR}"/juice_sc_fixed_v01.bds \
		"${DISTDIR}"/juice_sc_bus_v07.bds \
		"${DISTDIR}"/juice_sc_gala_v02.bds \
		"${DISTDIR}"/juice_sc_janus_v02.bds \
		"${DISTDIR}"/juice_sc_jmc1_v02.bds \
		"${DISTDIR}"/juice_sc_jmc2_v02.bds \
		"${DISTDIR}"/juice_sc_navcam1_v01.bds \
		"${DISTDIR}"/juice_sc_navcam2_v01.bds \
		"${DISTDIR}"/juice_sc_lpb1_v02.bds \
		"${DISTDIR}"/juice_sc_lpb2_v02.bds \
		"${DISTDIR}"/juice_sc_lpb3_v02.bds \
		"${DISTDIR}"/juice_sc_lpb4_v02.bds \
		"${DISTDIR}"/juice_sc_rwi_v04.bds \
		"${DISTDIR}"/juice_sc_scm_v03.bds \
		"${DISTDIR}"/juice_sc_mag_v06.bds \
		"${DISTDIR}"/juice_sc_majis_v02.bds \
		"${DISTDIR}"/juice_sc_mga_apm_v04.bds \
		"${DISTDIR}"/juice_sc_mga_dish_v04.bds \
		"${DISTDIR}"/juice_sc_pep_jdc_v02.bds \
		"${DISTDIR}"/juice_sc_pep_jei_v02.bds \
		"${DISTDIR}"/juice_sc_pep_jeni_v02.bds \
		"${DISTDIR}"/juice_sc_pep_jna_v02.bds \
		"${DISTDIR}"/juice_sc_pep_nim_v02.bds \
		"${DISTDIR}"/juice_sc_rimemx_v03.bds \
		"${DISTDIR}"/juice_sc_rimepx_v03.bds \
		"${DISTDIR}"/juice_sc_sapy_v02.bds \
		"${DISTDIR}"/juice_sc_samy_v02.bds \
		"${DISTDIR}"/juice_sc_str1_v02.bds \
		"${DISTDIR}"/juice_sc_str2_v02.bds \
		"${DISTDIR}"/juice_sc_str3_v02.bds \
		"${DISTDIR}"/juice_sc_swi_v03.bds \
		"${DISTDIR}"/juice_sc_uvs_v01.bds \
		"${DISTDIR}"/juice_s011_tr03_v474_20261204_001.tm
}
