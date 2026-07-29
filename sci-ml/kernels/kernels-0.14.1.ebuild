# Copyright 2024-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{12..14} )
DISTUTILS_SINGLE_IMPL=1
DISTUTILS_EXT=1
inherit distutils-r1 pypi

DESCRIPTION="Library of GPU kernels for LLMs"
HOMEPAGE="https://pypi.org/project/kernels/"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"
IUSE="cuda rocm hub"

RDEPEND="
	$(python_gen_cond_dep '
		dev-python/numpy[${PYTHON_USEDEP}]
	')
	sci-ml/kernels-data[${PYTHON_SINGLE_USEDEP}]
	sci-ml/pytorch[${PYTHON_SINGLE_USEDEP}]
"

DEPEND="
	cuda? ( dev-util/nvidia-cuda-toolkit )
	rocm? ( dev-util/hip )
"

PATCHES=(
	"${FILESDIR}/kernels-0.13.0-cpu-fallback.patch"
)

BDEPEND="
	$(python_gen_cond_dep '
		dev-python/pybind11[${PYTHON_USEDEP}]
	')
"

src_prepare() {
	# When the 'hub' USE flag is disabled, default local_files_only to True
	# so the package never reaches out to Hugging Face Hub automatically.
	if ! use hub; then
		sed -i \
			-e 's/local_files_only: bool = False/local_files_only: bool = True/g' \
			"${S}/src/kernels/utils.py" || die
	fi

	distutils-r1_src_prepare
}
