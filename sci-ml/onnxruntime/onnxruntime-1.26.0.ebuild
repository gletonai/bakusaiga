# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
DISTUTILS_SINGLE_IMPL=1
PYTHON_COMPAT=( python3_{12..14} )

inherit distutils-r1

DESCRIPTION="ONNX Runtime - cross-platform ML inference engine (prebuilt binary wheel)"
HOMEPAGE="https://onnxruntime.ai https://github.com/microsoft/onnxruntime"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

RESTRICT="bindist mirror strip test"
QA_PREBUILT="*"

RDEPEND="
	$(python_gen_cond_dep '
		dev-python/flatbuffers[${PYTHON_USEDEP}]
		dev-python/numpy[${PYTHON_USEDEP}]
		dev-python/packaging[${PYTHON_USEDEP}]
		dev-python/protobuf[${PYTHON_USEDEP}]
	')
"

# Pre-built manylinux wheels from PyPI (~18MB each)
ONNX_PYPI="https://files.pythonhosted.org/packages/py3"
SRC_URI="
	${ONNX_PYPI}/o/onnxruntime/onnxruntime-1.26.0-cp311-cp311-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl
	${ONNX_PYPI}/o/onnxruntime/onnxruntime-1.26.0-cp312-cp312-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl
	${ONNX_PYPI}/o/onnxruntime/onnxruntime-1.26.0-cp313-cp313-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl
	${ONNX_PYPI}/o/onnxruntime/onnxruntime-1.26.0-cp314-cp314-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl
"

S="${WORKDIR}"
src_unpack() { :; }
src_compile() { :; }

python_install() {
	local pyver="${EPYTHON#python}"
	pyver="${pyver/./}"
	local wheel_file="${DISTDIR}/onnxruntime-1.26.0-cp${pyver}-cp${pyver}-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl"
	[[ -f "${wheel_file}" ]] || die "wheel not found: ${wheel_file}"

	einfo "Installing ${wheel_file##*/} (~18MB pre-built wheel)"

	# A .whl is a zip — extract into site-packages directly
	local sitepkg=$(python -c "import site; print(site.getsitepackages()[0])")
	mkdir -p "${D}/${sitepkg}" || die
	unzip -qo "${wheel_file}" -d "${D}/${sitepkg}" || die
}
