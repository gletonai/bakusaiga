# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="Additional current JPL NAIF SPICE satellite ephemeris kernels"
HOMEPAGE="https://naif.jpl.nasa.gov/naif/data_generic.html"
SRC_URI="
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/jup347.bsp
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/jup348.bsp
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/jup349.bsp
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/jup365_2200_2600.bsp
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/mar099.bsp
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/nep097xl-801.bsp
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/nep097xl-899.bsp
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/nep098_part-1.bsp
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/nep098_part-2.bsp
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/nep101xl-802.bsp
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/nep101xl.bsp
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/nep104.bsp
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/sat393_daphnis.bsp
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/sat415.bsp
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/sat441xl_part-1.bsp
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/sat441xl_part-2.bsp
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/sat455.bsp
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/sat456.bsp
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/sat457.bsp
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/sat459.bsp
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/sat480.bsp
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/ura111xl-701.bsp
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/ura111xl-702.bsp
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/ura111xl-703.bsp
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/ura111xl-704.bsp
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/ura111xl-705.bsp
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/ura111xl-799.bsp
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/ura116xl.bsp
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/ura184_part-1.bsp
"

S="${WORKDIR}"

LICENSE="public-domain"
SLOT="0"
KEYWORDS="~amd64"
RESTRICT="mirror"

# The curated package ships the kernels common consumers need; this package
# adds the remaining current satellite kernels.  Install
# sci-astronomy/spice-kernels-satellites-all to get both.

src_unpack() {
	:;
}

src_install() {
	insinto /usr/share/spice/kernels
	doins "${DISTDIR}"/jup347.bsp \
		"${DISTDIR}"/jup348.bsp \
		"${DISTDIR}"/jup349.bsp \
		"${DISTDIR}"/jup365_2200_2600.bsp \
		"${DISTDIR}"/mar099.bsp \
		"${DISTDIR}"/nep097xl-801.bsp \
		"${DISTDIR}"/nep097xl-899.bsp \
		"${DISTDIR}"/nep098_part-1.bsp \
		"${DISTDIR}"/nep098_part-2.bsp \
		"${DISTDIR}"/nep101xl-802.bsp \
		"${DISTDIR}"/nep101xl.bsp \
		"${DISTDIR}"/nep104.bsp \
		"${DISTDIR}"/sat393_daphnis.bsp \
		"${DISTDIR}"/sat415.bsp \
		"${DISTDIR}"/sat441xl_part-1.bsp \
		"${DISTDIR}"/sat441xl_part-2.bsp \
		"${DISTDIR}"/sat455.bsp \
		"${DISTDIR}"/sat456.bsp \
		"${DISTDIR}"/sat457.bsp \
		"${DISTDIR}"/sat459.bsp \
		"${DISTDIR}"/sat480.bsp \
		"${DISTDIR}"/ura111xl-701.bsp \
		"${DISTDIR}"/ura111xl-702.bsp \
		"${DISTDIR}"/ura111xl-703.bsp \
		"${DISTDIR}"/ura111xl-704.bsp \
		"${DISTDIR}"/ura111xl-705.bsp \
		"${DISTDIR}"/ura111xl-799.bsp \
		"${DISTDIR}"/ura116xl.bsp \
		"${DISTDIR}"/ura184_part-1.bsp
}
