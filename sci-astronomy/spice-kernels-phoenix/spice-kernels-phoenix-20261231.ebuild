# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="JPL NAIF SPICE PHOENIX mission kernels"
HOMEPAGE="https://naif.jpl.nasa.gov/naif/data.html"
SRC_URI="
	https://naif.jpl.nasa.gov/pub/naif/PHOENIX/kernels/spk/de410s.bsp
	https://naif.jpl.nasa.gov/pub/naif/PHOENIX/kernels/spk/phx_cruise.bsp
	https://naif.jpl.nasa.gov/pub/naif/PHOENIX/kernels/spk/phx_edl_rec_traj.bsp
	https://naif.jpl.nasa.gov/pub/naif/PHOENIX/kernels/spk/phx_ls_b1_iau2000_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/PHOENIX/kernels/spk/phx_ls_dab1_iau2000_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/PHOENIX/kernels/spk/phx_ls_grnvlyllb_iau2000_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/PHOENIX/kernels/spk/phx_ls_ops080525_iau2000_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/PHOENIX/kernels/spk/phx_ls_ops080526_iau2000_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/PHOENIX/kernels/spk/phx_ls_to_lander_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/PHOENIX/kernels/spk/phx_spk-land_080525_090101_080526.bsp
	https://naif.jpl.nasa.gov/pub/naif/PHOENIX/kernels/spk/phx_spk-land_080525_090101_080526.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PHOENIX/kernels/spk/phx_spk-land_080525_090101_080526_eph.bsp
	https://naif.jpl.nasa.gov/pub/naif/PHOENIX/kernels/spk/phx_spk-land_080525_090101_080526_eph.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PHOENIX/kernels/spk/phx_spk-land_080525_090101_080528_eph.bsp
	https://naif.jpl.nasa.gov/pub/naif/PHOENIX/kernels/spk/phx_spk-land_080525_090101_080528_eph.bsp.lbl
	https://naif.jpl.nasa.gov/pub/naif/PHOENIX/kernels/spk/phx_struct_v10.bsp
	https://naif.jpl.nasa.gov/pub/naif/PHOENIX/kernels/spk/phx_surf_rac.bsp
	https://naif.jpl.nasa.gov/pub/naif/PHOENIX/kernels/spk/phx_surf_rag.bsp
	https://naif.jpl.nasa.gov/pub/naif/PHOENIX/kernels/spk/phx_surf_ssil.bsp
	https://naif.jpl.nasa.gov/pub/naif/PHOENIX/kernels/spk/phx_surf_ssir.bsp
	https://naif.jpl.nasa.gov/pub/naif/PHOENIX/kernels/sclk/PHX_SCLKSCET.00000.tsc
	https://naif.jpl.nasa.gov/pub/naif/PHOENIX/kernels/sclk/PHX_SCLKSCET.00001.tsc
	https://naif.jpl.nasa.gov/pub/naif/PHOENIX/kernels/sclk/PHX_SCLKSCET.00002.tsc
	https://naif.jpl.nasa.gov/pub/naif/PHOENIX/kernels/sclk/PHX_SCLKSCET.00003.tsc
	https://naif.jpl.nasa.gov/pub/naif/PHOENIX/kernels/sclk/PHX_SCLKSCET.00004.tsc
	https://naif.jpl.nasa.gov/pub/naif/PHOENIX/kernels/sclk/PHX_SCLKSCET.00005.tsc
	https://naif.jpl.nasa.gov/pub/naif/PHOENIX/kernels/sclk/PHX_SCLKSCET.00006.tsc
	https://naif.jpl.nasa.gov/pub/naif/PHOENIX/kernels/sclk/PHX_SCLKSCET.00007.tsc
	https://naif.jpl.nasa.gov/pub/naif/PHOENIX/kernels/sclk/PHX_SCLKSCET.00008.tsc
	https://naif.jpl.nasa.gov/pub/naif/PHOENIX/kernels/sclk/PHX_SCLKSCET.00010.tsc
	https://naif.jpl.nasa.gov/pub/naif/PHOENIX/kernels/sclk/phx.tsc
	https://naif.jpl.nasa.gov/pub/naif/PHOENIX/kernels/sclk/phx_lmst_b1_080526_v1.tsc
	https://naif.jpl.nasa.gov/pub/naif/PHOENIX/kernels/sclk/phx_lmst_b1_080605_v1.tsc
	https://naif.jpl.nasa.gov/pub/naif/PHOENIX/kernels/sclk/phx_lmst_b1_v2.tsc
	https://naif.jpl.nasa.gov/pub/naif/PHOENIX/kernels/sclk/phx_lmst_dab1_v1.tsc
	https://naif.jpl.nasa.gov/pub/naif/PHOENIX/kernels/sclk/phx_lmst_grnvlyllb_v1.tsc
	https://naif.jpl.nasa.gov/pub/naif/PHOENIX/kernels/sclk/phx_lmst_ops080525_v1.tsc
	https://naif.jpl.nasa.gov/pub/naif/PHOENIX/kernels/sclk/zzarchive/PHX_SCLKSCET.00009.tsc
	https://naif.jpl.nasa.gov/pub/naif/PHOENIX/kernels/ik/phx_rac_20080415.ti
	https://naif.jpl.nasa.gov/pub/naif/PHOENIX/kernels/ik/phx_ssi_left_20080415.ti
	https://naif.jpl.nasa.gov/pub/naif/PHOENIX/kernels/ik/phx_ssi_right_20080415.ti
	https://naif.jpl.nasa.gov/pub/naif/PHOENIX/kernels/fk/phx.tf
	https://naif.jpl.nasa.gov/pub/naif/PHOENIX/kernels/fk/phx_tp_b1_iau2000_v1.tf
	https://naif.jpl.nasa.gov/pub/naif/PHOENIX/kernels/fk/phx_tp_dab1_iau2000_v1.tf
	https://naif.jpl.nasa.gov/pub/naif/PHOENIX/kernels/fk/phx_tp_grnvlyllb_iau2000_v1.tf
	https://naif.jpl.nasa.gov/pub/naif/PHOENIX/kernels/fk/phx_tp_ops080525_iau2000_v1.tf
	https://naif.jpl.nasa.gov/pub/naif/PHOENIX/kernels/fk/phx_tp_ops080526_iau2000_v1.tf
	https://naif.jpl.nasa.gov/pub/naif/PHOENIX/kernels/fk/phx_v00.tf
	https://naif.jpl.nasa.gov/pub/naif/PHOENIX/kernels/fk/phx_v01.tf
	https://naif.jpl.nasa.gov/pub/naif/PHOENIX/kernels/fk/phx_v02.tf
	https://naif.jpl.nasa.gov/pub/naif/PHOENIX/kernels/fk/phx_v03.tf
	https://naif.jpl.nasa.gov/pub/naif/PHOENIX/kernels/fk/phx_v04.tf
	https://naif.jpl.nasa.gov/pub/naif/PHOENIX/kernels/fk/phx_v05.tf
	https://naif.jpl.nasa.gov/pub/naif/PHOENIX/kernels/fk/phx_v06.tf
	https://naif.jpl.nasa.gov/pub/naif/PHOENIX/kernels/ck/PHX_rmc_file_001.bc
	https://naif.jpl.nasa.gov/pub/naif/PHOENIX/kernels/ck/phx_cruise_sc.bc
	https://naif.jpl.nasa.gov/pub/naif/PHOENIX/kernels/ck/phx_edl_rec_att.bc
	https://naif.jpl.nasa.gov/pub/naif/PHOENIX/kernels/ck/phx_surf_frmp.bc
	https://naif.jpl.nasa.gov/pub/naif/PHOENIX/kernels/ck/phx_surf_ll2p.bc
	https://naif.jpl.nasa.gov/pub/naif/PHOENIX/kernels/ck/phx_surf_ra.bc
	https://naif.jpl.nasa.gov/pub/naif/PHOENIX/kernels/ck/phx_surf_rac.bc
	https://naif.jpl.nasa.gov/pub/naif/PHOENIX/kernels/ck/phx_surf_rag.bc
	https://naif.jpl.nasa.gov/pub/naif/PHOENIX/kernels/ck/phx_surf_ssil.bc
	https://naif.jpl.nasa.gov/pub/naif/PHOENIX/kernels/ck/phx_surf_ssir.bc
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
		"${DISTDIR}"/de410s.bsp \
		"${DISTDIR}"/phx_cruise.bsp \
		"${DISTDIR}"/phx_edl_rec_traj.bsp \
		"${DISTDIR}"/phx_ls_b1_iau2000_v1.bsp \
		"${DISTDIR}"/phx_ls_dab1_iau2000_v1.bsp \
		"${DISTDIR}"/phx_ls_grnvlyllb_iau2000_v1.bsp \
		"${DISTDIR}"/phx_ls_ops080525_iau2000_v1.bsp \
		"${DISTDIR}"/phx_ls_ops080526_iau2000_v1.bsp \
		"${DISTDIR}"/phx_ls_to_lander_v1.bsp \
		"${DISTDIR}"/phx_spk-land_080525_090101_080526.bsp \
		"${DISTDIR}"/phx_spk-land_080525_090101_080526.bsp.lbl \
		"${DISTDIR}"/phx_spk-land_080525_090101_080526_eph.bsp \
		"${DISTDIR}"/phx_spk-land_080525_090101_080526_eph.bsp.lbl \
		"${DISTDIR}"/phx_spk-land_080525_090101_080528_eph.bsp \
		"${DISTDIR}"/phx_spk-land_080525_090101_080528_eph.bsp.lbl \
		"${DISTDIR}"/phx_struct_v10.bsp \
		"${DISTDIR}"/phx_surf_rac.bsp \
		"${DISTDIR}"/phx_surf_rag.bsp \
		"${DISTDIR}"/phx_surf_ssil.bsp \
		"${DISTDIR}"/phx_surf_ssir.bsp \
		"${DISTDIR}"/PHX_SCLKSCET.00000.tsc \
		"${DISTDIR}"/PHX_SCLKSCET.00001.tsc \
		"${DISTDIR}"/PHX_SCLKSCET.00002.tsc \
		"${DISTDIR}"/PHX_SCLKSCET.00003.tsc \
		"${DISTDIR}"/PHX_SCLKSCET.00004.tsc \
		"${DISTDIR}"/PHX_SCLKSCET.00005.tsc \
		"${DISTDIR}"/PHX_SCLKSCET.00006.tsc \
		"${DISTDIR}"/PHX_SCLKSCET.00007.tsc \
		"${DISTDIR}"/PHX_SCLKSCET.00008.tsc \
		"${DISTDIR}"/PHX_SCLKSCET.00010.tsc \
		"${DISTDIR}"/phx.tsc \
		"${DISTDIR}"/phx_lmst_b1_080526_v1.tsc \
		"${DISTDIR}"/phx_lmst_b1_080605_v1.tsc \
		"${DISTDIR}"/phx_lmst_b1_v2.tsc \
		"${DISTDIR}"/phx_lmst_dab1_v1.tsc \
		"${DISTDIR}"/phx_lmst_grnvlyllb_v1.tsc \
		"${DISTDIR}"/phx_lmst_ops080525_v1.tsc \
		"${DISTDIR}"/PHX_SCLKSCET.00009.tsc \
		"${DISTDIR}"/phx_rac_20080415.ti \
		"${DISTDIR}"/phx_ssi_left_20080415.ti \
		"${DISTDIR}"/phx_ssi_right_20080415.ti \
		"${DISTDIR}"/phx.tf \
		"${DISTDIR}"/phx_tp_b1_iau2000_v1.tf \
		"${DISTDIR}"/phx_tp_dab1_iau2000_v1.tf \
		"${DISTDIR}"/phx_tp_grnvlyllb_iau2000_v1.tf \
		"${DISTDIR}"/phx_tp_ops080525_iau2000_v1.tf \
		"${DISTDIR}"/phx_tp_ops080526_iau2000_v1.tf \
		"${DISTDIR}"/phx_v00.tf \
		"${DISTDIR}"/phx_v01.tf \
		"${DISTDIR}"/phx_v02.tf \
		"${DISTDIR}"/phx_v03.tf \
		"${DISTDIR}"/phx_v04.tf \
		"${DISTDIR}"/phx_v05.tf \
		"${DISTDIR}"/phx_v06.tf \
		"${DISTDIR}"/PHX_rmc_file_001.bc \
		"${DISTDIR}"/phx_cruise_sc.bc \
		"${DISTDIR}"/phx_edl_rec_att.bc \
		"${DISTDIR}"/phx_surf_frmp.bc \
		"${DISTDIR}"/phx_surf_ll2p.bc \
		"${DISTDIR}"/phx_surf_ra.bc \
		"${DISTDIR}"/phx_surf_rac.bc \
		"${DISTDIR}"/phx_surf_rag.bc \
		"${DISTDIR}"/phx_surf_ssil.bc \
		"${DISTDIR}"/phx_surf_ssir.bc
}
