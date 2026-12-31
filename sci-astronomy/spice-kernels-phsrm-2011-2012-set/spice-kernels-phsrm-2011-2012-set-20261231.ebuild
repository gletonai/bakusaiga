# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="JPL NAIF SPICE Phobos-Grunt launch/operations window; superseded former_versions excluded"
HOMEPAGE="https://naif.jpl.nasa.gov/naif/data.html"
SRC_URI="
	https://naif.jpl.nasa.gov/pub/naif/PHSRM/kernels/spk/mar085.bsp
	https://naif.jpl.nasa.gov/pub/naif/PHSRM/kernels/spk/phsrm_091111_091111_111111_nom4.bsp
	https://naif.jpl.nasa.gov/pub/naif/PHSRM/kernels/spk/phsrm_111109_111109_120910_nom3.bsp
	https://naif.jpl.nasa.gov/pub/naif/PHSRM/kernels/sclk/phsrm_201008031645.tsc
	https://naif.jpl.nasa.gov/pub/naif/PHSRM/kernels/ik/phsrm_aost_v00.ti
	https://naif.jpl.nasa.gov/pub/naif/PHSRM/kernels/ik/phsrm_tsns_v00.ti
	https://naif.jpl.nasa.gov/pub/naif/PHSRM/kernels/fk/earthstns_phsrm_topo_110118.tf
	https://naif.jpl.nasa.gov/pub/naif/PHSRM/kernels/fk/phsrm_v00.tf
	https://naif.jpl.nasa.gov/pub/naif/PHSRM/kernels/dsk/phobos_gaskell_512.bds
	https://naif.jpl.nasa.gov/pub/naif/PHSRM/kernels/ck/phsrm_sc_test2_111108_130214_v00.bc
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
		"${DISTDIR}"/mar085.bsp \
		"${DISTDIR}"/phsrm_091111_091111_111111_nom4.bsp \
		"${DISTDIR}"/phsrm_111109_111109_120910_nom3.bsp \
		"${DISTDIR}"/phsrm_201008031645.tsc \
		"${DISTDIR}"/phsrm_aost_v00.ti \
		"${DISTDIR}"/phsrm_tsns_v00.ti \
		"${DISTDIR}"/earthstns_phsrm_topo_110118.tf \
		"${DISTDIR}"/phsrm_v00.tf \
		"${DISTDIR}"/phobos_gaskell_512.bds \
		"${DISTDIR}"/phsrm_sc_test2_111108_130214_v00.bc
}
