# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=poetry
PYTHON_COMPAT=( python3_{11..14} )

inherit distutils-r1 pypi

DESCRIPTION="Serialize Python dataclasses to and from JSON"

src_prepare() {
	# Replace poetry_dynamic_versioning backend with plain poetry
	sed -i \
		-e 's/poetry_dynamic_versioning\.backend/poetry.core.masonry.api/' \
		pyproject.toml || die
	distutils-r1_src_prepare
}
HOMEPAGE="https://github.com/lidatong/dataclasses-json https://pypi.org/project/dataclasses-json/"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

RDEPEND="
	>=dev-python/marshmallow-3.18.0[${PYTHON_USEDEP}]
	dev-python/typing-inspect[${PYTHON_USEDEP}]
"

distutils_enable_tests pytest
