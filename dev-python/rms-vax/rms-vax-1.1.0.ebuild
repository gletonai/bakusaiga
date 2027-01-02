# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{12..14} )
export SETUPTOOLS_SCM_PRETEND_VERSION=${PV}
inherit distutils-r1

DESCRIPTION="Routines for converting to and from VAX floating-point values"
HOMEPAGE="https://pypi.org/project/rms-vax/"
SRC_URI="https://files.pythonhosted.org/packages/5d/ab/c5707025c64a33db73b87a0f576fdd5a9d00b885e10e3b6c71c2c425c731/rms_vax-1.1.0.tar.gz"
S="rms_vax-1.1.0"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64"
RESTRICT="test"
RDEPEND="
	dev-python/numpy[${PYTHON_USEDEP}]
"
DEPEND="${RDEPEND}"
BDEPEND="
	dev-python/setuptools-scm[${PYTHON_USEDEP}]
"
