# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="JPL NAIF SPICE MSR mission kernels"
HOMEPAGE="https://naif.jpl.nasa.gov/naif/data.html"
SRC_URI="
	https://naif.jpl.nasa.gov/pub/naif/MSR/kernels/spk/de438_2015_2050.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSR/kernels/spk/mar097_2015_2050.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSR/kernels/spk/msr_srl_atls_gz4a_early_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSR/kernels/spk/msr_srl_atls_gz4a_late_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSR/kernels/spk/msr_srl_atls_gz4a_req_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSR/kernels/spk/msr_srl_cedl_280701_301011_gz4a_early_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSR/kernels/spk/msr_srl_cedl_280718_301103_gz4a_late_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSR/kernels/spk/msr_srl_cedl_280724_301111_gz4a_req_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSR/kernels/spk/msr_srl_ls_iau2000_gz4a_early_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSR/kernels/spk/msr_srl_ls_iau2000_gz4a_late_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSR/kernels/spk/msr_srl_ls_iau2000_gz4a_req_v1.bsp
	https://naif.jpl.nasa.gov/pub/naif/MSR/kernels/sclk/SRL_232_SCLKSCET.00001.tsc
	https://naif.jpl.nasa.gov/pub/naif/MSR/kernels/sclk/msr_srl_lmst_gz4a_early_v1.tsc
	https://naif.jpl.nasa.gov/pub/naif/MSR/kernels/sclk/msr_srl_lmst_gz4a_late_v1.tsc
	https://naif.jpl.nasa.gov/pub/naif/MSR/kernels/sclk/msr_srl_lmst_gz4a_req_v1.tsc
	https://naif.jpl.nasa.gov/pub/naif/MSR/kernels/fk/msr_srl_tp_iau2000_gz4a_early_v1.tf
	https://naif.jpl.nasa.gov/pub/naif/MSR/kernels/fk/msr_srl_tp_iau2000_gz4a_late_v1.tf
	https://naif.jpl.nasa.gov/pub/naif/MSR/kernels/fk/msr_srl_tp_iau2000_gz4a_req_v1.tf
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
		"${DISTDIR}"/de438_2015_2050.bsp \
		"${DISTDIR}"/mar097_2015_2050.bsp \
		"${DISTDIR}"/msr_srl_atls_gz4a_early_v1.bsp \
		"${DISTDIR}"/msr_srl_atls_gz4a_late_v1.bsp \
		"${DISTDIR}"/msr_srl_atls_gz4a_req_v1.bsp \
		"${DISTDIR}"/msr_srl_cedl_280701_301011_gz4a_early_v1.bsp \
		"${DISTDIR}"/msr_srl_cedl_280718_301103_gz4a_late_v1.bsp \
		"${DISTDIR}"/msr_srl_cedl_280724_301111_gz4a_req_v1.bsp \
		"${DISTDIR}"/msr_srl_ls_iau2000_gz4a_early_v1.bsp \
		"${DISTDIR}"/msr_srl_ls_iau2000_gz4a_late_v1.bsp \
		"${DISTDIR}"/msr_srl_ls_iau2000_gz4a_req_v1.bsp \
		"${DISTDIR}"/SRL_232_SCLKSCET.00001.tsc \
		"${DISTDIR}"/msr_srl_lmst_gz4a_early_v1.tsc \
		"${DISTDIR}"/msr_srl_lmst_gz4a_late_v1.tsc \
		"${DISTDIR}"/msr_srl_lmst_gz4a_req_v1.tsc \
		"${DISTDIR}"/msr_srl_tp_iau2000_gz4a_early_v1.tf \
		"${DISTDIR}"/msr_srl_tp_iau2000_gz4a_late_v1.tf \
		"${DISTDIR}"/msr_srl_tp_iau2000_gz4a_req_v1.tf
}
