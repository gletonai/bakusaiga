# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit desktop unpacker

DESCRIPTION="Star Wars total conversion for the FreeSpace Open engine"
HOMEPAGE="https://www.fateofthegalaxy.net/"
_NEBULA_URI="https://dl.fsnebula.org/storage"
SRC_URI="
	${_NEBULA_URI}/9b/7d/e6132113accc53182a7d6fe0d291920838c2211e91df6bc9430947cf356a -> ${P}-FG_Core.7z
	${_NEBULA_URI}/56/e4/1aeb14ae534a05bb91b336d5f86009ad1b6d439c86da05c213141c75cecf -> ${P}-FG_Effects.7z
	${_NEBULA_URI}/29/54/7bd33898e328dc176235afb21026cf08974468b21b54dd724ba313984769 -> ${P}-FG_Maps1.7z
	${_NEBULA_URI}/ac/a9/ce151d970ed14b270ee28ac3fd545365464205326e85812bef06ddd42308 -> ${P}-FG_Maps2.7z
	${_NEBULA_URI}/d9/88/68db12f5c2adb56a641e885f3729f3413e102e200ad1fab0793eff6e3c93 -> ${P}-FG_Maps3.7z
	${_NEBULA_URI}/01/11/5973d19fc060b4ffc47d19ce33f8a609a5773b2cd60d7e9172c3c43f5d4a -> ${P}-FG_Maps4.7z
	${_NEBULA_URI}/64/b4/49009e720dbccbe07cb2acbef1d517c702bc4171806bab5e1d0f5423e340 -> ${P}-FG_Maps5.7z
	${_NEBULA_URI}/4c/0c/8878818831ad42f0ee6f6571e2d53a49e146dcf4c2196b7852fc6b8d3a96 -> ${P}-FG_Models.7z
	${_NEBULA_URI}/be/ee/f96d17a60c86411c37e80646e7ba5885ff9be33ac3b42193c65c94c78167 -> ${P}-FG_Music.7z
	${_NEBULA_URI}/b1/ae/654bb2e3c88f44e5621dc0a003b716cd7da503325fcd10b04f7a24f6bde9 -> ${P}-FG_SndVA.7z
	${_NEBULA_URI}/7d/57/b42ec06158e31caacb08a365bd8315c435218df8844be95e900be8c774e5 -> ${P}-FG_UI.7z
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
