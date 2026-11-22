# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit desktop unpacker

DESCRIPTION="Battlestar Galactica total conversion for the FreeSpace Open engine"
HOMEPAGE="https://diaspora.hard-light.net/"
_NEBULA_URI="https://dl.fsnebula.org/storage"
SRC_URI="
	${_NEBULA_URI}/e9/51/535a5cc363540e00c0bcd7a55796d8cae8d9d1d7017fe452f23fd0d2600e -> ${P}-R1_Movies.7z
	${_NEBULA_URI}/9e/40/82dd61710e4a31fa5692c3f89b8d3f61407b90b2a7f0a69e18bb96bddc18 -> ${P}-R1_Ships.7z
	${_NEBULA_URI}/ff/44/1224167719a9bee05e86de53d869a7aeb2105061331c6166eff3be5f909b -> ${P}-R1_Sound.7z
	${_NEBULA_URI}/b9/1c/755169c246bccdff7f748a02b58335a342788b91538d06640f9db0b5e0be -> ${P}-R1_Textures.7z
	${_NEBULA_URI}/37/b8/4e877289742db8e82ebcb9fdeca936237d9d33f315ae95ef32a2bec40fbc -> ${P}-Data.7z
	${_NEBULA_URI}/af/48/92fd88973335474cda25ecf32dabfab597439180e5380e3555e61d53d3a1 -> ${P}-R1_Core.7z
	${_NEBULA_URI}/e7/59/511ae338de08dc0d77aa106715ed1c16f0081d5440cd699e254aa0d346e4 -> ${P}-R1_Effects.7z
	${_NEBULA_URI}/bd/3c/ea339870fc9fc34e672ce3e6aa3fd5930860111ff81b12d35f5d05b5ad10 -> ${P}-R1_Interface.7z
"

S="${WORKDIR}"

LICENSE="all-rights-reserved"
SLOT="0"
KEYWORDS="~amd64"
RESTRICT="mirror bindist"

BDEPEND="app-arch/7zip"
RDEPEND=">=games-engines/fs2_open-22.0.0"

src_install() {
	insinto /usr/share/diaspora
	doins -r data R1_*.vp || die

	dobin "${FILESDIR}/diaspora"
	domenu "${FILESDIR}/diaspora.desktop"
}
