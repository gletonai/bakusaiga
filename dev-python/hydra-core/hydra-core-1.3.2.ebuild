# Copyright 2024 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{10..13} )

inherit distutils-r1

DESCRIPTION="A framework for configuring complex applications"
HOMEPAGE="https://hydra.cc/ https://github.com/facebookresearch/hydra https://pypi.org/project/hydra-core/"
SRC_URI="https://files.pythonhosted.org/packages/6d/8e/07e42bc434a847154083b315779b0a81d567154504624e181caf2c71cd98/hydra-core-1.3.2.tar.gz"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~x86"

RDEPEND="
	>=dev-python/omegaconf-2.2[${PYTHON_USEDEP}]
	<dev-python/omegaconf-2.4[${PYTHON_USEDEP}]
	dev-python/antlr4-python3-runtime[${PYTHON_USEDEP}]
	dev-python/packaging[${PYTHON_USEDEP}]
"
BDEPEND="dev-python/setuptools[${PYTHON_USEDEP}]"
