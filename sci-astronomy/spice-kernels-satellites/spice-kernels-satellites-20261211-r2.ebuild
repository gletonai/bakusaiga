# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="JPL NAIF SPICE satellite ephemeris kernels for the outer planets and Mars"
HOMEPAGE="https://naif.jpl.nasa.gov/naif/data_generic.html"
SRC_URI="
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/sat441.bsp
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/ura184_part-2.bsp
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/ura184_part-3.bsp
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/nep097.bsp
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/nep105.bsp
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/nep098_part-3.bsp
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/mar099s.bsp
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/plu060.bsp
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/jup365.cmt
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/jup365.mrg
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/sat441.cmt
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/sat441.mrg
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/ura184_part-2.cmt
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/ura184_part-2.mrg
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/ura184_part-3.cmt
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/ura184_part-3.mrg
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/nep097.cmt
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/nep097.mrg
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/nep105.cmt
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/nep105.mrg
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/nep098_part-3.cmt
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/nep098_part-3.mrg
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/mar099s.cmt
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/mar099s.mrg
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/plu060.cmt
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/plu060.mrg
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
		"${DISTDIR}"/mar099s.bsp \
		"${DISTDIR}"/nep097.bsp \
		"${DISTDIR}"/nep098_part-3.bsp \
		"${DISTDIR}"/nep105.bsp \
		"${DISTDIR}"/plu060.bsp \
		"${DISTDIR}"/sat441.bsp \
		"${DISTDIR}"/ura184_part-2.bsp \
		"${DISTDIR}"/ura184_part-3.bsp \
		"${DISTDIR}"/jup365.cmt \
		"${DISTDIR}"/jup365.mrg \
		"${DISTDIR}"/sat441.cmt \
		"${DISTDIR}"/sat441.mrg \
		"${DISTDIR}"/ura184_part-2.cmt \
		"${DISTDIR}"/ura184_part-2.mrg \
		"${DISTDIR}"/ura184_part-3.cmt \
		"${DISTDIR}"/ura184_part-3.mrg \
		"${DISTDIR}"/nep097.cmt \
		"${DISTDIR}"/nep097.mrg \
		"${DISTDIR}"/nep105.cmt \
		"${DISTDIR}"/nep105.mrg \
		"${DISTDIR}"/nep098_part-3.cmt \
		"${DISTDIR}"/nep098_part-3.mrg \
		"${DISTDIR}"/mar099s.cmt \
		"${DISTDIR}"/mar099s.mrg \
		"${DISTDIR}"/plu060.cmt \
		"${DISTDIR}"/plu060.mrg
}
