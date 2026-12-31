# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="JPL NAIF SPICE InSight Mars landing and end-of-mission windows"
HOMEPAGE="https://naif.jpl.nasa.gov/naif/data.html"
SRC_URI="
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/spk/insight_atls_2016e09o_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/spk/insight_atls_2016e09o_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/spk/insight_atls_ops181206_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/spk/insight_atls_ops181206_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/spk/insight_cru_ops_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/spk/insight_cru_ops_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/spk/insight_edl_rec_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/spk/insight_edl_rec_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/spk/insight_ls_2016e09o_iau2000_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/spk/insight_ls_2016e09o_iau2000_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/spk/insight_ls_ops181206_iau2000_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/spk/insight_ls_ops181206_iau2000_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/spk/insight_nom_2016e09o_cruise_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/spk/insight_nom_2016e09o_cruise_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/spk/insight_nom_2016e09o_edl_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/spk/insight_nom_2016e09o_edl_v1.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/spk/insight_struct_v01.bsp
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/spk/mar097s.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/sclk/NSYT_SCLKSCET.NOMNL.tsc
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/sclk/NSY_SCLKSCET.00001.tsc
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/sclk/NSY_SCLKSCET.00002.tsc
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/sclk/NSY_SCLKSCET.00003.tsc
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/sclk/NSY_SCLKSCET.00004.tsc
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/sclk/NSY_SCLKSCET.00005.tsc
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/sclk/NSY_SCLKSCET.00006.tsc
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/sclk/NSY_SCLKSCET.00007.tsc
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/sclk/NSY_SCLKSCET.00008.tsc
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/sclk/NSY_SCLKSCET.00009.tsc
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/sclk/NSY_SCLKSCET.00010.tsc
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/sclk/NSY_SCLKSCET.00011.tsc
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/sclk/NSY_SCLKSCET.00012.tsc
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/sclk/NSY_SCLKSCET.00013.tsc
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/sclk/NSY_SCLKSCET.00014.tsc
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/sclk/NSY_SCLKSCET.00015.tsc
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/sclk/NSY_SCLKSCET.00016.tsc
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/sclk/NSY_SCLKSCET.00017.tsc
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/sclk/NSY_SCLKSCET.00018.tsc
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/sclk/NSY_SCLKSCET.00019.tsc
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/sclk/NSY_SCLKSCET.00020.tsc
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/sclk/NSY_SCLKSCET.00021.tsc
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/sclk/NSY_SCLKSCET.00022.tsc
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/sclk/NSY_SCLKSCET.00023.tsc
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/sclk/NSY_SCLKSCET.00024.tsc
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/sclk/NSY_SCLKSCET.00025.tsc
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/sclk/insight.tsc
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/sclk/insight_lmst_2016e09o_v1.tsc
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/sclk/insight_lmst_ops181206_v1.tsc
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/sclk/marcoa_fake_v01.tsc
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/sclk/marcob_fake_v01.tsc
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/lsk/insight.tls
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/ik/insight_ant_v00.ti
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/ik/insight_hp3_rad_v04.ti
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/ik/insight_icc_20190114_c03.ti
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/ik/insight_idc_20190103_c03.ti
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/fk/insight_tp_2016e09o_iau2000_v1.tf
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/fk/insight_tp_ops181206_iau2000_v1.tf
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/fk/insight_v00.tf
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/fk/insight_v01.tf
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/fk/insight_v02.tf
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/fk/insight_v05.tf
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/fk/marcoa_v01.tf
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/fk/marcob_v01.tf
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/ck/insight_cru_rec_180505_181126_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/ck/insight_cru_rec_180505_181126_v01.bc.lbl
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/ck/insight_cruise2lander_v2.bc
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/ck/insight_cruise2lander_v2.bc.lbl
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/ck/insight_edl_rec_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/ck/insight_edl_rec_v1.bc.lbl
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/ck/insight_ida_enc_180505_181127_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/ck/insight_ida_enc_181127_190331_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/ck/insight_ida_enc_181127_190331_v2.bc
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/ck/insight_ida_enc_220522_221215_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/ck/insight_ida_pot_181127_190331_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/ck/insight_ida_pot_181127_190331_v2.bc
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/ck/insight_ida_pot_220522_221215_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/ck/insight_lander2cruise_v2.bc
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/ck/insight_lander2cruise_v2.bc.lbl
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/ck/insight_surf_nom_v2.bc
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/ck/insight_surf_nom_v2.bc.lbl
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/ck/insight_surf_ops_v1.bc
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/ck/insight_surf_ops_v1.bc.lbl
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/ck/marcoa_cru_rec_181125_181127_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/ck/marcoa_cru_rec_181125_181127_v01.bc.lbl
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/ck/marcob_cru_rec_181126_181127_v01.bc
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/ck/marcob_cru_rec_181126_181127_v01.bc.lbl
	https://naif.jpl.nasa.gov/pub/naif/INSIGHT/kernels/ck/zzarchive/SEND_TO_NAV_TCM1.bc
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
		"${DISTDIR}"/insight_atls_2016e09o_v1.bsp \
		"${DISTDIR}"/insight_atls_2016e09o_v1.bsp.lbl \
		"${DISTDIR}"/insight_atls_ops181206_v1.bsp \
		"${DISTDIR}"/insight_atls_ops181206_v1.bsp.lbl \
		"${DISTDIR}"/insight_cru_ops_v1.bsp \
		"${DISTDIR}"/insight_cru_ops_v1.bsp.lbl \
		"${DISTDIR}"/insight_edl_rec_v1.bsp \
		"${DISTDIR}"/insight_edl_rec_v1.bsp.lbl \
		"${DISTDIR}"/insight_ls_2016e09o_iau2000_v1.bsp \
		"${DISTDIR}"/insight_ls_2016e09o_iau2000_v1.bsp.lbl \
		"${DISTDIR}"/insight_ls_ops181206_iau2000_v1.bsp \
		"${DISTDIR}"/insight_ls_ops181206_iau2000_v1.bsp.lbl \
		"${DISTDIR}"/insight_nom_2016e09o_cruise_v1.bsp \
		"${DISTDIR}"/insight_nom_2016e09o_cruise_v1.bsp.lbl \
		"${DISTDIR}"/insight_nom_2016e09o_edl_v1.bsp \
		"${DISTDIR}"/insight_nom_2016e09o_edl_v1.bsp.lbl \
		"${DISTDIR}"/insight_struct_v01.bsp \
		"${DISTDIR}"/mar097s.bsp.lbl \
		"${DISTDIR}"/NSYT_SCLKSCET.NOMNL.tsc \
		"${DISTDIR}"/NSY_SCLKSCET.00001.tsc \
		"${DISTDIR}"/NSY_SCLKSCET.00002.tsc \
		"${DISTDIR}"/NSY_SCLKSCET.00003.tsc \
		"${DISTDIR}"/NSY_SCLKSCET.00004.tsc \
		"${DISTDIR}"/NSY_SCLKSCET.00005.tsc \
		"${DISTDIR}"/NSY_SCLKSCET.00006.tsc \
		"${DISTDIR}"/NSY_SCLKSCET.00007.tsc \
		"${DISTDIR}"/NSY_SCLKSCET.00008.tsc \
		"${DISTDIR}"/NSY_SCLKSCET.00009.tsc \
		"${DISTDIR}"/NSY_SCLKSCET.00010.tsc \
		"${DISTDIR}"/NSY_SCLKSCET.00011.tsc \
		"${DISTDIR}"/NSY_SCLKSCET.00012.tsc \
		"${DISTDIR}"/NSY_SCLKSCET.00013.tsc \
		"${DISTDIR}"/NSY_SCLKSCET.00014.tsc \
		"${DISTDIR}"/NSY_SCLKSCET.00015.tsc \
		"${DISTDIR}"/NSY_SCLKSCET.00016.tsc \
		"${DISTDIR}"/NSY_SCLKSCET.00017.tsc \
		"${DISTDIR}"/NSY_SCLKSCET.00018.tsc \
		"${DISTDIR}"/NSY_SCLKSCET.00019.tsc \
		"${DISTDIR}"/NSY_SCLKSCET.00020.tsc \
		"${DISTDIR}"/NSY_SCLKSCET.00021.tsc \
		"${DISTDIR}"/NSY_SCLKSCET.00022.tsc \
		"${DISTDIR}"/NSY_SCLKSCET.00023.tsc \
		"${DISTDIR}"/NSY_SCLKSCET.00024.tsc \
		"${DISTDIR}"/NSY_SCLKSCET.00025.tsc \
		"${DISTDIR}"/insight.tsc \
		"${DISTDIR}"/insight_lmst_2016e09o_v1.tsc \
		"${DISTDIR}"/insight_lmst_ops181206_v1.tsc \
		"${DISTDIR}"/marcoa_fake_v01.tsc \
		"${DISTDIR}"/marcob_fake_v01.tsc \
		"${DISTDIR}"/insight.tls \
		"${DISTDIR}"/insight_ant_v00.ti \
		"${DISTDIR}"/insight_hp3_rad_v04.ti \
		"${DISTDIR}"/insight_icc_20190114_c03.ti \
		"${DISTDIR}"/insight_idc_20190103_c03.ti \
		"${DISTDIR}"/insight_tp_2016e09o_iau2000_v1.tf \
		"${DISTDIR}"/insight_tp_ops181206_iau2000_v1.tf \
		"${DISTDIR}"/insight_v00.tf \
		"${DISTDIR}"/insight_v01.tf \
		"${DISTDIR}"/insight_v02.tf \
		"${DISTDIR}"/insight_v05.tf \
		"${DISTDIR}"/marcoa_v01.tf \
		"${DISTDIR}"/marcob_v01.tf \
		"${DISTDIR}"/insight_cru_rec_180505_181126_v01.bc \
		"${DISTDIR}"/insight_cru_rec_180505_181126_v01.bc.lbl \
		"${DISTDIR}"/insight_cruise2lander_v2.bc \
		"${DISTDIR}"/insight_cruise2lander_v2.bc.lbl \
		"${DISTDIR}"/insight_edl_rec_v1.bc \
		"${DISTDIR}"/insight_edl_rec_v1.bc.lbl \
		"${DISTDIR}"/insight_ida_enc_180505_181127_v1.bc \
		"${DISTDIR}"/insight_ida_enc_181127_190331_v1.bc \
		"${DISTDIR}"/insight_ida_enc_181127_190331_v2.bc \
		"${DISTDIR}"/insight_ida_enc_220522_221215_v1.bc \
		"${DISTDIR}"/insight_ida_pot_181127_190331_v1.bc \
		"${DISTDIR}"/insight_ida_pot_181127_190331_v2.bc \
		"${DISTDIR}"/insight_ida_pot_220522_221215_v1.bc \
		"${DISTDIR}"/insight_lander2cruise_v2.bc \
		"${DISTDIR}"/insight_lander2cruise_v2.bc.lbl \
		"${DISTDIR}"/insight_surf_nom_v2.bc \
		"${DISTDIR}"/insight_surf_nom_v2.bc.lbl \
		"${DISTDIR}"/insight_surf_ops_v1.bc \
		"${DISTDIR}"/insight_surf_ops_v1.bc.lbl \
		"${DISTDIR}"/marcoa_cru_rec_181125_181127_v01.bc \
		"${DISTDIR}"/marcoa_cru_rec_181125_181127_v01.bc.lbl \
		"${DISTDIR}"/marcob_cru_rec_181126_181127_v01.bc \
		"${DISTDIR}"/marcob_cru_rec_181126_181127_v01.bc.lbl \
		"${DISTDIR}"/SEND_TO_NAV_TCM1.bc
}
