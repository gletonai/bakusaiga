# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{10..13} )

inherit cmake distutils-r1 git-r3

DESCRIPTION="Simplify ONNX models by constant folding and eliminating redundancies"
HOMEPAGE="https://github.com/daquexian/onnx-simplifier https://pypi.org/project/onnx-simplifier/"
EGIT_REPO_URI="https://github.com/daquexian/onnx-simplifier.git"
EGIT_COMMIT="v${PV}"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

RDEPEND="
	sci-ml/onnx[${PYTHON_USEDEP}]
	dev-python/rich[${PYTHON_USEDEP}]
"
DEPEND="
	${RDEPEND}
"
BDEPEND="
	dev-build/cmake
"

# Fetch all submodules (onnx-optimizer, pybind11)
EGIT_SUBMODULES=( '*' )

src_prepare() {
	cmake_src_prepare
	distutils-r1_src_prepare
}

python_configure_all() {
	export CMAKE_ARGS="-DONNXSIM_PYTHON=ON -DONNX_BUILD_PYTHON=ON -DONNXSIM_BUILTIN_ORT=OFF"
}
