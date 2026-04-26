# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=hatchling
PYTHON_COMPAT=( python3_{11..14} )

inherit distutils-r1 pypi

DESCRIPTION="OS-independent wrapper for shlex and mslex"
HOMEPAGE="
	https://github.com/smoofra/oslex
	https://pypi.org/project/oslex/
"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

# oslex is a thin wrapper: uses mslex on Windows, stdlib shlex elsewhere.
# On Linux this effectively re-exports shlex functions.
RDEPEND="
	dev-python/mslex[${PYTHON_USEDEP}]
"
