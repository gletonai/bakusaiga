# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{10..13} )

inherit cmake distutils-r1 git-r3

DESCRIPTION="ONNX Optimizer - graph optimizations for ONNX models"
HOMEPAGE="https://github.com/onnx/optimizer"
EGIT_REPO_URI="https://github.com/onnx/optimizer.git"
EGIT_COMMIT="v${PV}"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

RDEPEND="
	sci-ml/onnx[protobuf,${PYTHON_USEDEP}]
"
DEPEND="
	${RDEPEND}
	dev-python/pybind11[${PYTHON_USEDEP}]
"
BDEPEND="
	dev-build/cmake
	dev-libs/protobuf
"

# Only fetch pybind11
EGIT_SUBMODULES=( 'third_party/pybind11' )

src_prepare() {
	# Remove bundled deps
	rm -rf third_party/onnx third_party/protobuf || die

	# Comment out includes of bundled deps
	sed -i 's|include(.*third_party/onnx/cmake/Utils.cmake)|# \0|' cmake/utils.cmake || die
	sed -i 's|include(.*Utils.cmake)|# \0|' cmake/utils.cmake || die

	# Patch main CMakeLists.txt
	sed -i \
		-e 's|set(ONNX_ROOT.*)|set(ONNX_ROOT /usr)|' \
		-e 's|add_subdirectory_if_no_target.*third_party/protobuf|# \0|' \
		-e 's|add_subdirectory_if_no_target.*ONNX_ROOT|# \0|' \
		-e 's|add_subdirectory.*third_party/pybind11|find_package(pybind11 REQUIRED) #|' \
		CMakeLists.txt || die

	cmake_src_prepare
	distutils-r1_src_prepare
}

python_configure_all() {
	export CMAKE_ARGS="-DONNX_USE_LITE_PROTO=OFF -DONNX_OPT_USE_SYSTEM_PROTOBUF=ON"
}
