# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="JPL NAIF SPICE MCO mission kernels"
HOMEPAGE="https://naif.jpl.nasa.gov/naif/data.html"
SRC_URI="
	https://naif.jpl.nasa.gov/pub/naif/MCO/kernels/spk/mco_cruise.bsp
	https://naif.jpl.nasa.gov/pub/naif/MCO/kernels/spk/mco_insertion_sample.bsp
	https://naif.jpl.nasa.gov/pub/naif/MCO/kernels/spk/mco_mapping_sample.bsp
	https://naif.jpl.nasa.gov/pub/naif/MCO/kernels/sclk/MCO_SCLKSCET.00017.tsc
	https://naif.jpl.nasa.gov/pub/naif/MCO/kernels/ik/mco_marci.ti
	https://naif.jpl.nasa.gov/pub/naif/MCO/kernels/ik/mco_pmirr.ti
	https://naif.jpl.nasa.gov/pub/naif/MCO/kernels/fk/mco21.tf
	https://naif.jpl.nasa.gov/pub/naif/MCO/kernels/ck/mco_cruise.bc
	https://naif.jpl.nasa.gov/pub/naif/MCO/kernels/ck/mco_cruise_pmirr.bc
	https://naif.jpl.nasa.gov/pub/naif/MCO/kernels/ck/mco_mapping_sample.bc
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
		"${DISTDIR}"/mco_cruise.bsp \
		"${DISTDIR}"/mco_insertion_sample.bsp \
		"${DISTDIR}"/mco_mapping_sample.bsp \
		"${DISTDIR}"/MCO_SCLKSCET.00017.tsc \
		"${DISTDIR}"/mco_marci.ti \
		"${DISTDIR}"/mco_pmirr.ti \
		"${DISTDIR}"/mco21.tf \
		"${DISTDIR}"/mco_cruise.bc \
		"${DISTDIR}"/mco_cruise_pmirr.bc \
		"${DISTDIR}"/mco_mapping_sample.bc
}
