# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{10..13} )

inherit cmake distutils-r1

DESCRIPTION="Simplify ONNX models by constant folding and eliminating redundancies"
HOMEPAGE="https://github.com/daquexian/onnx-simplifier https://pypi.org/project/onnx-simplifier/"
SRC_URI="https://github.com/daquexian/onnx-simplifier/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"
S="${WORKDIR}/onnx-simplifier-${PV}"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

RDEPEND="
	dev-python/onnx[${PYTHON_USEDEP}]
	dev-python/rich[${PYTHON_USEDEP}]
"
DEPEND="
	${RDEPEND}
"
BDEPEND="
	dev-util/cmake
	dev-python/pytest-runner[${PYTHON_USEDEP}]
"

src_prepare() {
	cmake_src_prepare
	distutils-r1_src_prepare
}

python_configure_all() {
	# Export CMAKE_ARGS for the build
	export CMAKE_ARGS="-DONNXSIM_PYTHON=ON -DONNX_BUILD_PYTHON=ON -DONNXSIM_BUILTIN_ORT=OFF"
}

python_compile() {
	distutils-r1_python_compile
}

python_install() {
	distutils-r1_python_install
}
