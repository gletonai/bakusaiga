# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=standalone
PYTHON_COMPAT=( python3_{12..14} )

inherit distutils-r1 pypi

DESCRIPTION="Python packaging operations, including PEP-517 support, for use by a setup.py script"
HOMEPAGE="https://github.com/ArtifexSoftware/pipcl"

LICENSE="AGPL-3"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	dev-python/packaging[${PYTHON_USEDEP}]
"

python_install() {
	# pipcl uses a custom build backend (itself). Install the pure Python
	# files manually to break the circular dependency.
	# src/pipcl.py -> pipcl/__init__.py
	# src/wdev.py  -> pipcl/wdev.py
	local site_packages=$(python_get_sitedir)
	insinto "${site_packages}/pipcl"
	newins "${S}/src/pipcl.py" __init__.py
	doins "${S}/src/wdev.py"
}
