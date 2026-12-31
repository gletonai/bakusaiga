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
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/jup347.cmt
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/jup347.mrg
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/jup348.cmt
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/jup348.mrg
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/jup349.cmt
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/jup349.mrg
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/jup365_2200_2600.cmt
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/mar099.cmt
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/mar099.mrg
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/nep097xl-801.cmt
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/nep097xl-801.mrg
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/nep097xl-899.cmt
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/nep097xl-899.mrg
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/nep098_part-1.cmt
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/nep098_part-1.mrg
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/nep098_part-2.cmt
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/nep098_part-2.mrg
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/nep101xl-802.cmt
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/nep101xl.cmt
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/nep104.cmt
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/nep104.mrg
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/sat415.cmt
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/sat415.mrg
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/sat455.cmt
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/sat455.mrg
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/sat456.cmt
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/sat456.mrg
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/sat457.cmt
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/sat457.mrg
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/sat459.cmt
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/sat459.mrg
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/sat480.cmt
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/sat480.mrg
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/ura111xl-701.cmt
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/ura111xl-701.mrg
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/ura111xl-702.cmt
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/ura111xl-702.mrg
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/ura111xl-703.cmt
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/ura111xl-703.mrg
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/ura111xl-704.cmt
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/ura111xl-704.mrg
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/ura111xl-705.cmt
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/ura111xl-705.mrg
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/ura111xl-799.cmt
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/ura111xl-799.mrg
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/ura116xl.cmt
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/ura184_part-1.cmt
	https://naif.jpl.nasa.gov/pub/naif/generic_kernels/spk/satellites/ura184_part-1.mrg
"

S="${WORKDIR}"

LICENSE="public-domain"
SLOT="0"
KEYWORDS="~amd64"
RESTRICT="mirror"

# The curated package ships the kernels common consumers need; this package
# adds the remaining current satellite kernels.  Install
# sci-astronomy/spice-kernels-satellites-all to get both.

RDEPEND="sci-astronomy/spice-kernels sci-astronomy/spice-kernels-common"

src_unpack() {
	:;
}

src_install() {
	insinto /usr/share/spice/kernels
	doins \
		"${DISTDIR}"/jup347.bsp \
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
		"${DISTDIR}"/ura184_part-1.bsp \
		"${DISTDIR}"/jup347.cmt \
		"${DISTDIR}"/jup347.mrg \
		"${DISTDIR}"/jup348.cmt \
		"${DISTDIR}"/jup348.mrg \
		"${DISTDIR}"/jup349.cmt \
		"${DISTDIR}"/jup349.mrg \
		"${DISTDIR}"/jup365_2200_2600.cmt \
		"${DISTDIR}"/mar099.cmt \
		"${DISTDIR}"/mar099.mrg \
		"${DISTDIR}"/nep097xl-801.cmt \
		"${DISTDIR}"/nep097xl-801.mrg \
		"${DISTDIR}"/nep097xl-899.cmt \
		"${DISTDIR}"/nep097xl-899.mrg \
		"${DISTDIR}"/nep098_part-1.cmt \
		"${DISTDIR}"/nep098_part-1.mrg \
		"${DISTDIR}"/nep098_part-2.cmt \
		"${DISTDIR}"/nep098_part-2.mrg \
		"${DISTDIR}"/nep101xl-802.cmt \
		"${DISTDIR}"/nep101xl.cmt \
		"${DISTDIR}"/nep104.cmt \
		"${DISTDIR}"/nep104.mrg \
		"${DISTDIR}"/sat415.cmt \
		"${DISTDIR}"/sat415.mrg \
		"${DISTDIR}"/sat455.cmt \
		"${DISTDIR}"/sat455.mrg \
		"${DISTDIR}"/sat456.cmt \
		"${DISTDIR}"/sat456.mrg \
		"${DISTDIR}"/sat457.cmt \
		"${DISTDIR}"/sat457.mrg \
		"${DISTDIR}"/sat459.cmt \
		"${DISTDIR}"/sat459.mrg \
		"${DISTDIR}"/sat480.cmt \
		"${DISTDIR}"/sat480.mrg \
		"${DISTDIR}"/ura111xl-701.cmt \
		"${DISTDIR}"/ura111xl-701.mrg \
		"${DISTDIR}"/ura111xl-702.cmt \
		"${DISTDIR}"/ura111xl-702.mrg \
		"${DISTDIR}"/ura111xl-703.cmt \
		"${DISTDIR}"/ura111xl-703.mrg \
		"${DISTDIR}"/ura111xl-704.cmt \
		"${DISTDIR}"/ura111xl-704.mrg \
		"${DISTDIR}"/ura111xl-705.cmt \
		"${DISTDIR}"/ura111xl-705.mrg \
		"${DISTDIR}"/ura111xl-799.cmt \
		"${DISTDIR}"/ura111xl-799.mrg \
		"${DISTDIR}"/ura116xl.cmt \
		"${DISTDIR}"/ura184_part-1.cmt \
		"${DISTDIR}"/ura184_part-1.mrg
}
