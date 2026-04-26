# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{11..14} )

inherit distutils-r1 pypi

DESCRIPTION="Official Mixpanel library for Python — server-side event tracking"
HOMEPAGE="
	https://github.com/mixpanel/mixpanel-python
	https://pypi.org/project/mixpanel/
"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

RDEPEND="
	dev-python/asgiref[${PYTHON_USEDEP}]
	=dev-python/json-logic-0.7.0_alpha0[${PYTHON_USEDEP}]
	>=dev-python/httpx-0.27.0[${PYTHON_USEDEP}]
	>=dev-python/pydantic-2[${PYTHON_USEDEP}]
	>=dev-python/requests-2.4.2[${PYTHON_USEDEP}]
"
# Optional: async support uses httpx (already required above)
