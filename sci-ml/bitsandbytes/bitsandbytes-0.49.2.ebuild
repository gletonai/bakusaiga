# Copyright 2024-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=standalone
PYTHON_COMPAT=( python3_{12..13} )
DISTUTILS_SINGLE_IMPL=1
DISTUTILS_EXT=1
inherit cmake distutils-r1

DESCRIPTION="8-bit CUDA functions for PyTorch"
HOMEPAGE="https://github.com/bitsandbytes-foundation/bitsandbytes"
SRC_URI="https://github.com/bitsandbytes-foundation/${PN}/archive/refs/tags/${PV}.tar.gz
	-> ${P}.gh.tar.gz"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"
IUSE="cuda rocm"

RDEPEND="
	$(python_gen_cond_dep '
		dev-python/numpy[${PYTHON_USEDEP}]
	')
	sci-ml/pytorch[${PYTHON_SINGLE_USEDEP}]
"

DEPEND="
	$(python_gen_cond_dep '
		dev-python/pybind11[${PYTHON_USEDEP}]
	')
	cuda? ( dev-util/nvidia-cuda-toolkit )
	rocm? ( dev-util/hip )
"

BDEPEND="
	>=dev-build/cmake-3.22.1
"

src_prepare() {
	cmake_src_prepare
	distutils-r1_src_prepare
}

src_compile() {
	# Build native library via cmake.
	# When neither cuda nor rocm is enabled, build the CPU backend.
	local mycmakeargs=(
		-DCOMPUTE_BACKEND=cpu
		-DCMAKE_BUILD_TYPE=Release
	)

	if use cuda; then
		local build_capability="60;70;75;80;86;89;90"
		local cuda_version
		cuda_version=$(nvcc --version | grep "release" | sed -E 's/.*release ([0-9]+)\.([0-9]+).*/\1.\2/')

		# CUDA 12.8+: Add sm100 and sm120; remove < sm70
		if ver_test "${cuda_version}" -ge "12.8"; then
			build_capability="70;75;80;86;89;90;100;120"
		fi

		# CUDA 13+: nvcc dropped Volta (sm_70 / compute_70) offline compilation.
		if ver_test "${cuda_version}" -ge "13"; then
			build_capability="75;80;86;89;90;100;120"
		fi

		mycmakeargs=(
			-DCOMPUTE_BACKEND=cuda
			-DCOMPUTE_CAPABILITY="${build_capability}"
			-DCMAKE_BUILD_TYPE=Release
		)
	elif use rocm; then
		mycmakeargs=(
			-DCOMPUTE_BACKEND=hip
			-DCMAKE_BUILD_TYPE=Release
		)
	fi

	cmake_src_configure
	cmake_src_compile

	# Prevent setup.py from invoking cmake a second time.
	BNB_SKIP_CMAKE=1 distutils-r1_src_compile
}

python_install() {
	# Install the built shared library into the Python package directory.
	# CMake writes outputs to ${S}/bitsandbytes because of
	# LIBRARY_OUTPUT_DIRECTORY in the upstream CMakeLists.txt.
	local sitedir="$(python_get_sitedir)"
	local libfile
	for libfile in "${S}/bitsandbytes"/*.so "${S}/bitsandbytes"/*.dylib "${S}/bitsandbytes"/*.dll; do
		[[ -f "${libfile}" ]] || continue
		insinto "${sitedir}/bitsandbytes"
		doins "${libfile}"
	done

	distutils-r1_python_install
}

distutils_enable_tests pytest
