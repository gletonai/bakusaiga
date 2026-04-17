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
	sci-ml/onnx[${PYTHON_USEDEP}]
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
	# Remove bundled onnx
	rm -rf third_party/onnx || die

	# Use system pybind11
	sed -i \
		-e 's|add_subdirectory(${CMAKE_CURRENT_SOURCE_DIR}/third_party/pybind11)|find_package(pybind11 REQUIRED)|' \
		CMakeLists.txt || die

	# Use system ONNX and protobuf
	sed -i \
		-e 's|add_subdirectory(third_party/onnx)||' \
		-e 's|include_directories(${ONNX_ROOT})|find_package(ONNX REQUIRED)\ninclude_directories(${ONNX_INCLUDE_DIR})|' \
		-e 's|add_subdirectory_if_no_target(third_party/protobuf)||' \
		cmake/utils.cmake || die

	cmake_src_prepare
	distutils-r1_src_prepare
}

python_configure_all() {
	export CMAKE_ARGS="-DONNX_USE_LITE_PROTO=OFF -DONNX_OPT_USE_SYSTEM_PROTOBUF=ON"
}
