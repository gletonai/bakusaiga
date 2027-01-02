# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_SINGLE_IMPL=1
DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{13..14} )
inherit distutils-r1

DESCRIPTION="3D plotting and mesh analysis through VTK"
HOMEPAGE="https://pypi.org/project/pyvista/"
SRC_URI="https://files.pythonhosted.org/packages/b5/ad/d7cea2587fd542de811e675bb894cb19503277c976cc1a550df4526113ad/pyvista-0.49.3.tar.gz"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"
RESTRICT="test"
REQUIRED_USE="${PYTHON_REQUIRED_USE}"

RDEPEND="
	${PYTHON_DEPS}
	$(python_gen_cond_dep '

		>=dev-python/cyclopts-4.0.0[${PYTHON_USEDEP}]
		>=dev-python/matplotlib-3.0.1[${PYTHON_USEDEP}]
		>=dev-python/numpy-1.21.0[${PYTHON_USEDEP}]
		dev-python/pillow[${PYTHON_USEDEP}]
		dev-python/pooch[${PYTHON_USEDEP}]
		=dev-python/pyvista-validation-0.2.2[${PYTHON_USEDEP}]
		>=dev-python/scooby-0.5.1[${PYTHON_USEDEP}]
		dev-python/typing-extensions[${PYTHON_USEDEP}]
	')
	>=sci-libs/vtk-9.3.1[python,${PYTHON_SINGLE_USEDEP}]
	<sci-libs/vtk-9.8.0
	!=sci-libs/vtk-9.4.0
	!=sci-libs/vtk-9.4.1
"
DEPEND="${RDEPEND}"
