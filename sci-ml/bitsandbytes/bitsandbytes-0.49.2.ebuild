# Copyright 2024-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=standalone
PYTHON_COMPAT=( python3_{11..13} )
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

python_compile() {
	# Build native library via cmake when cuda or rocm is enabled
	if use cuda; then
		local build_capability="60;70;75;80;86;89;90"
		local cuda_version
		cuda_version=$(nvcc --version | grep "release" | sed -E 's/.*release ([0-9]+)\.([0-9]+).*/\1.\2/')

		# CUDA 12.8+: Add sm100 and sm120; remove < sm70
		if ver_test "${cuda_version}" -ge "12.8"; then
			build_capability="70;75;80;86;89;90;100;120"
		fi

		local mycmakeargs=(
			-DCOMPUTE_BACKEND=cuda
			-DCOMPUTE_CAPABILITY="${build_capability}"
			-DCMAKE_BUILD_TYPE=Release
		)
		cmake_src_configure
		cmake_src_compile
	elif use rocm; then
		local mycmakeargs=(
			-DCOMPUTE_BACKEND=hip
			-DCMAKE_BUILD_TYPE=Release
		)
		cmake_src_configure
		cmake_src_compile
	fi

	distutils-r1_python_compile
}

python_install() {
	# Install the built shared library into the python package directory
	if use cuda || use rocm; then
		local libdir="${S}/bitsandbytes"
		if [[ -d "${libdir}" ]]; then
			local libfile
			for libfile in "${libdir}"/*.so "${libdir}"/*.dylib "${libdir}"/*.dll; do
				[[ -f "${libfile}" ]] || continue
				python_domodule "${libfile}"
			done
		fi
	fi

	distutils-r1_python_install
}

distutils_enable_tests pytest
