# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit desktop unpacker

DESCRIPTION="Wing Commander Saga, a total conversion for the FreeSpace Open engine"
HOMEPAGE="https://www.wcsaga.com/"
_NEBULA_URI="https://dl.fsnebula.org/storage"
SRC_URI="
	${_NEBULA_URI}/3d/30/c26ed226af702b7d5054bcf99b3e2d0f55e6e88050b3e809182f9794af99 -> ${P}-hermes_cbanis.7z
	${_NEBULA_URI}/d5/8e/a7fb43cdce63f32699e6634799c90cdaea19f485014ada9ff53d75c2aa54 -> ${P}-hermes_core.7z
	${_NEBULA_URI}/83/d0/8ec55735656571482210a4cd20c7cc9b4cd407e0e181ae97dc8799480e7d -> ${P}-hermes_effects.7z
	${_NEBULA_URI}/43/36/a43b893c01c43569cc4d653849a4fddc1081e483dd52c0e440c48d98501e -> ${P}-hermes_interface.7z
	${_NEBULA_URI}/37/ce/f96b7f47e6a6fe0ebd69b107e51561d2a8b1be6c92c0c905c05171eeb7a3 -> ${P}-hermes_maps.7z
	${_NEBULA_URI}/ae/4f/db8957a6acf9474d9c22aae7bc79d8bbff81c8bf32205088b8b068049da6 -> ${P}-hermes_models.7z
	${_NEBULA_URI}/cf/4c/fc0667b49a8d7d4429183d4b0bcb94f55b0075cdf64c7aea440592978f23 -> ${P}-hermes_movies.7z
	${_NEBULA_URI}/89/86/91017a794cf34b4d287fcf40921a36989947714db914e50f7e2dce3fc09f -> ${P}-hermes_movies_prologue.7z
	${_NEBULA_URI}/38/5e/0e034886fdd4c975a34d75c02b96d37110f3f3014a4be709546544367d49 -> ${P}-hermes_sounds.7z
"

S="${WORKDIR}"

LICENSE="all-rights-reserved"
SLOT="0"
KEYWORDS="~amd64"
RESTRICT="mirror bindist"

BDEPEND="app-arch/7zip"
RDEPEND=">=games-engines/fs2_open-22.0.0"

src_install() {
	insinto /usr/share/wing-commander-saga
	doins -r data || die

	dobin "${FILESDIR}/wcs"
	domenu "${FILESDIR}/wcs.desktop"
}
