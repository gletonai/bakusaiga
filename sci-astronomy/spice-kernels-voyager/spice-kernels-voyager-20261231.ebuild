# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="Voyager mission kernels (complete current kernel tree)"
HOMEPAGE="https://naif.jpl.nasa.gov/naif/data.html"
SRC_URI="
	https://naif.jpl.nasa.gov/pub/naif/VOYAGER/kernels/ck/vg1_jup_qmw_na.bc
	https://naif.jpl.nasa.gov/pub/naif/VOYAGER/kernels/ck/vg1_jup_qmw_na.bc.cmt
	https://naif.jpl.nasa.gov/pub/naif/VOYAGER/kernels/ck/vg1_jup_qmw_wa.bc
	https://naif.jpl.nasa.gov/pub/naif/VOYAGER/kernels/ck/vg1_jup_qmw_wa.bc.cmt
	https://naif.jpl.nasa.gov/pub/naif/VOYAGER/kernels/ck/vg1_sat_qmw_na.bc
	https://naif.jpl.nasa.gov/pub/naif/VOYAGER/kernels/ck/vg1_sat_qmw_na.bc.cmt
	https://naif.jpl.nasa.gov/pub/naif/VOYAGER/kernels/ck/vg1_sat_qmw_wa.bc
	https://naif.jpl.nasa.gov/pub/naif/VOYAGER/kernels/ck/vg1_sat_qmw_wa.bc.cmt
	https://naif.jpl.nasa.gov/pub/naif/VOYAGER/kernels/ck/vg2_jup_qmw_na.bc
	https://naif.jpl.nasa.gov/pub/naif/VOYAGER/kernels/ck/vg2_jup_qmw_na.bc.cmt
	https://naif.jpl.nasa.gov/pub/naif/VOYAGER/kernels/ck/vg2_jup_qmw_wa.bc
	https://naif.jpl.nasa.gov/pub/naif/VOYAGER/kernels/ck/vg2_jup_qmw_wa.bc.cmt
	https://naif.jpl.nasa.gov/pub/naif/VOYAGER/kernels/ck/vg2_sat_qmw_na.bc
	https://naif.jpl.nasa.gov/pub/naif/VOYAGER/kernels/ck/vg2_sat_qmw_na.bc.cmt
	https://naif.jpl.nasa.gov/pub/naif/VOYAGER/kernels/ck/vg2_sat_qmw_wa.bc
	https://naif.jpl.nasa.gov/pub/naif/VOYAGER/kernels/ck/vg2_sat_qmw_wa.bc.cmt
	https://naif.jpl.nasa.gov/pub/naif/VOYAGER/kernels/ck/vgr1_super.bc
	https://naif.jpl.nasa.gov/pub/naif/VOYAGER/kernels/ck/vgr1_super.cmt
	https://naif.jpl.nasa.gov/pub/naif/VOYAGER/kernels/ck/vgr1_super_v2.bc
	https://naif.jpl.nasa.gov/pub/naif/VOYAGER/kernels/ck/vgr1_super_v2.cmt
	https://naif.jpl.nasa.gov/pub/naif/VOYAGER/kernels/ck/vgr2_super.bc
	https://naif.jpl.nasa.gov/pub/naif/VOYAGER/kernels/ck/vgr2_super.cmt
	https://naif.jpl.nasa.gov/pub/naif/VOYAGER/kernels/ck/vgr2_super_v2.bc
	https://naif.jpl.nasa.gov/pub/naif/VOYAGER/kernels/ck/vgr2_super_v2.cmt
	https://naif.jpl.nasa.gov/pub/naif/VOYAGER/kernels/fk/vg1_v02.tf
	https://naif.jpl.nasa.gov/pub/naif/VOYAGER/kernels/fk/vg2_v02.tf
	https://naif.jpl.nasa.gov/pub/naif/VOYAGER/kernels/ik/vg1_issna_v02.ti
	https://naif.jpl.nasa.gov/pub/naif/VOYAGER/kernels/ik/vg1_isswa_v01.ti
	https://naif.jpl.nasa.gov/pub/naif/VOYAGER/kernels/ik/vg2_issna_v02.ti
	https://naif.jpl.nasa.gov/pub/naif/VOYAGER/kernels/ik/vg2_isswa_v01.ti
	https://naif.jpl.nasa.gov/pub/naif/VOYAGER/kernels/sclk/vg100051.tsc
	https://naif.jpl.nasa.gov/pub/naif/VOYAGER/kernels/sclk/vg200051.tsc
	https://naif.jpl.nasa.gov/pub/naif/VOYAGER/kernels/spk/Voyager_1.a54206u_V0.2_merged.bsp
	https://naif.jpl.nasa.gov/pub/naif/VOYAGER/kernels/spk/Voyager_2.m05016u.merged.bsp
	https://naif.jpl.nasa.gov/pub/naif/VOYAGER/kernels/spk/sat337.bsp
	https://naif.jpl.nasa.gov/pub/naif/VOYAGER/kernels/spk/sat337.cmt
	https://naif.jpl.nasa.gov/pub/naif/VOYAGER/kernels/spk/vgr1.x2100.bsp
	https://naif.jpl.nasa.gov/pub/naif/VOYAGER/kernels/spk/vgr1_jup230.bsp
	https://naif.jpl.nasa.gov/pub/naif/VOYAGER/kernels/spk/vgr1_sat337.bsp
	https://naif.jpl.nasa.gov/pub/naif/VOYAGER/kernels/spk/vgr2.ura111.bsp
	https://naif.jpl.nasa.gov/pub/naif/VOYAGER/kernels/spk/vgr2.ura182.bsp
	https://naif.jpl.nasa.gov/pub/naif/VOYAGER/kernels/spk/vgr2.ura182.cmt
	https://naif.jpl.nasa.gov/pub/naif/VOYAGER/kernels/spk/vgr2.ura182.mrg
	https://naif.jpl.nasa.gov/pub/naif/VOYAGER/kernels/spk/vgr2.x2100.bsp
	https://naif.jpl.nasa.gov/pub/naif/VOYAGER/kernels/spk/vgr2_jup230.bsp
	https://naif.jpl.nasa.gov/pub/naif/VOYAGER/kernels/spk/vgr2_nep081.bsp
	https://naif.jpl.nasa.gov/pub/naif/VOYAGER/kernels/spk/vgr2_nep097.bsp
	https://naif.jpl.nasa.gov/pub/naif/VOYAGER/kernels/spk/vgr2_sat337.bsp
	https://naif.jpl.nasa.gov/pub/naif/VOYAGER/kernels/spk/vgr2_ura083.bsp
	https://naif.jpl.nasa.gov/pub/naif/VOYAGER/kernels/spk/voyager_1.ST+1991_a54418u.merged.bsp
	https://naif.jpl.nasa.gov/pub/naif/VOYAGER/kernels/spk/voyager_2.ST+1992_m05208u.merged.bsp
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
		"${DISTDIR}"/vg1_jup_qmw_na.bc \
		"${DISTDIR}"/vg1_jup_qmw_na.bc.cmt \
		"${DISTDIR}"/vg1_jup_qmw_wa.bc \
		"${DISTDIR}"/vg1_jup_qmw_wa.bc.cmt \
		"${DISTDIR}"/vg1_sat_qmw_na.bc \
		"${DISTDIR}"/vg1_sat_qmw_na.bc.cmt \
		"${DISTDIR}"/vg1_sat_qmw_wa.bc \
		"${DISTDIR}"/vg1_sat_qmw_wa.bc.cmt \
		"${DISTDIR}"/vg2_jup_qmw_na.bc \
		"${DISTDIR}"/vg2_jup_qmw_na.bc.cmt \
		"${DISTDIR}"/vg2_jup_qmw_wa.bc \
		"${DISTDIR}"/vg2_jup_qmw_wa.bc.cmt \
		"${DISTDIR}"/vg2_sat_qmw_na.bc \
		"${DISTDIR}"/vg2_sat_qmw_na.bc.cmt \
		"${DISTDIR}"/vg2_sat_qmw_wa.bc \
		"${DISTDIR}"/vg2_sat_qmw_wa.bc.cmt \
		"${DISTDIR}"/vgr1_super.bc \
		"${DISTDIR}"/vgr1_super.cmt \
		"${DISTDIR}"/vgr1_super_v2.bc \
		"${DISTDIR}"/vgr1_super_v2.cmt \
		"${DISTDIR}"/vgr2_super.bc \
		"${DISTDIR}"/vgr2_super.cmt \
		"${DISTDIR}"/vgr2_super_v2.bc \
		"${DISTDIR}"/vgr2_super_v2.cmt \
		"${DISTDIR}"/vg1_v02.tf \
		"${DISTDIR}"/vg2_v02.tf \
		"${DISTDIR}"/vg1_issna_v02.ti \
		"${DISTDIR}"/vg1_isswa_v01.ti \
		"${DISTDIR}"/vg2_issna_v02.ti \
		"${DISTDIR}"/vg2_isswa_v01.ti \
		"${DISTDIR}"/vg100051.tsc \
		"${DISTDIR}"/vg200051.tsc \
		"${DISTDIR}"/Voyager_1.a54206u_V0.2_merged.bsp \
		"${DISTDIR}"/Voyager_2.m05016u.merged.bsp \
		"${DISTDIR}"/sat337.bsp \
		"${DISTDIR}"/sat337.cmt \
		"${DISTDIR}"/vgr1.x2100.bsp \
		"${DISTDIR}"/vgr1_jup230.bsp \
		"${DISTDIR}"/vgr1_sat337.bsp \
		"${DISTDIR}"/vgr2.ura111.bsp \
		"${DISTDIR}"/vgr2.ura182.bsp \
		"${DISTDIR}"/vgr2.ura182.cmt \
		"${DISTDIR}"/vgr2.ura182.mrg \
		"${DISTDIR}"/vgr2.x2100.bsp \
		"${DISTDIR}"/vgr2_jup230.bsp \
		"${DISTDIR}"/vgr2_nep081.bsp \
		"${DISTDIR}"/vgr2_nep097.bsp \
		"${DISTDIR}"/vgr2_sat337.bsp \
		"${DISTDIR}"/vgr2_ura083.bsp \
		"${DISTDIR}"/voyager_1.ST+1991_a54418u.merged.bsp \
		"${DISTDIR}"/voyager_2.ST+1992_m05208u.merged.bsp
}
