# Copyright 2024-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{11..13} )

inherit distutils-r1 pypi

DESCRIPTION="Rate limiting for Flask applications"
HOMEPAGE="https://github.com/alisaifee/flask-limiter https://pypi.org/project/Flask-Limiter/"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
IUSE="redis"

RDEPEND="
	>=dev-python/flask-2.0.0[${PYTHON_USEDEP}]
	>=dev-python/limits-3.13[${PYTHON_USEDEP}]
	>=dev-python/ordered-set-4.0.0[${PYTHON_USEDEP}]
	<dev-python/ordered-set-5[${PYTHON_USEDEP}]
	>=dev-python/typing-extensions-4.3[${PYTHON_USEDEP}]
	redis? ( dev-python/valkey[${PYTHON_USEDEP}] )
"
BDEPEND="
	dev-python/setuptools[${PYTHON_USEDEP}]
"
