# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="Meta package for the complete current set of NAIF satellite kernels"
HOMEPAGE="https://naif.jpl.nasa.gov/naif/data_generic.html"

LICENSE="metapackage"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	sci-astronomy/spice-kernels-satellites
	sci-astronomy/spice-kernels-satellites-extra
"

S="${WORKDIR}"

src_install() {
	cat > "${T}/README" <<-EOF || die
	This meta package installs the complete current set of JPL NAIF
	satellite ephemeris kernels: the curated
	sci-astronomy/spice-kernels-satellites package plus the remaining
	files from sci-astronomy/spice-kernels-satellites-extra.

	Kernels are installed under /usr/share/spice/kernels.
	EOF
	dodoc "${T}/README"
}
