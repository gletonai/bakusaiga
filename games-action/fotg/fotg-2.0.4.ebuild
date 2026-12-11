# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit desktop unpacker

DESCRIPTION="Star Wars total conversion for the FreeSpace Open engine"
HOMEPAGE="https://www.fateofthegalaxy.net/"
_NEBULA_URI="https://dl.fsnebula.org/storage"
SRC_URI="
	${_NEBULA_URI}/e0/21/3ee0aa5818f53f4f39b91a1428ef135224d9c85e3ccdd96f51c8dbc61f3a -> ${P}-FG_Core.7z
	${_NEBULA_URI}/56/e4/1aeb14ae534a05bb91b336d5f86009ad1b6d439c86da05c213141c75cecf -> ${P}-FG_Effects.7z
	${_NEBULA_URI}/63/9c/6ad5ce068e91e60db87c7ebcfed33ebce60efc59fd30b1124f447092574f -> ${P}-FG_Maps1.7z
	${_NEBULA_URI}/22/a8/8737275d23a910389ba9a109d4595f2fa9c0e5a764892b8c8ef483341ce9 -> ${P}-FG_Maps2.7z
	${_NEBULA_URI}/98/18/d6766058e22b7345e2ab08823954f5956ad5597602a348930fbd4eefb80c -> ${P}-FG_Maps3.7z
	${_NEBULA_URI}/a2/fe/0a090fd743a8dc762f344e5a2061ab523f0c40489e483c8c584746f8c803 -> ${P}-FG_Maps4.7z
	${_NEBULA_URI}/aa/ce/97df11d9d17ba31729403e2bf2318e8c6d4c4f27314253cc0abacb8c7b82 -> ${P}-FG_Maps5.7z
	${_NEBULA_URI}/6b/bd/f1771fa4d1f6fa4e8589c529e10895136640cf861b49882ef3d55fe15443 -> ${P}-FG_Models.7z
	${_NEBULA_URI}/be/ee/f96d17a60c86411c37e80646e7ba5885ff9be33ac3b42193c65c94c78167 -> ${P}-FG_Music.7z
	${_NEBULA_URI}/a5/3f/46c32968afe72dfec727e1bd38a6653465dc7d2b50b63105e8f2cf2aaec7 -> ${P}-FG_SndVA.7z
	${_NEBULA_URI}/50/7e/25e0e6330aa39ea6a4e956ba2d95bfc126a535dae226a617f3f7d12862aa -> ${P}-FG_UI.7z
"

S="${WORKDIR}"

LICENSE="all-rights-reserved"
SLOT="0"
KEYWORDS="~amd64"
RESTRICT="mirror bindist"

BDEPEND="app-arch/7zip"
RDEPEND=">=games-engines/fs2_open-26.0.1"

src_install() {
	insinto /usr/share/fotg
	doins -r data || die

	dobin "${FILESDIR}/fotg"
	domenu "${FILESDIR}/fotg.desktop"
}
