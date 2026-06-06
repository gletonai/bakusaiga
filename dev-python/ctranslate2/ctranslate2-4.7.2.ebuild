# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

PYTHON_COMPAT=( python3_{11..14} )
PYTHON_REQ_USE="threads(+)"

inherit python-r1

DESCRIPTION="CTranslate2 - fast inference engine for Transformer models (prebuilt wheel)"
HOMEPAGE="https://github.com/OpenNMT/CTranslate2 https://pypi.org/project/ctranslate2/"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

RESTRICT="bindir mirror strip test"
QA_PREBUILT="*"

RDEPEND="
	dev-python/numpy[${PYTHON_USEDEP}]
	dev-python/pyyaml[${PYTHON_USEDEP}]
	${PYTHON_DEPS}
"

# Pre-built manylinux wheels from PyPI (~37MB each)
CT2_PYPI="https://files.pythonhosted.org/packages/py3"
SRC_URI="
	${CT2_PYPI}/c/ctranslate2/ctranslate2-4.7.2-cp311-cp311-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl
	${CT2_PYPI}/c/ctranslate2/ctranslate2-4.7.2-cp312-cp312-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl
	${CT2_PYPI}/c/ctranslate2/ctranslate2-4.7.2-cp313-cp313-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl
	${CT2_PYPI}/c/ctranslate2/ctranslate2-4.7.2-cp314-cp314-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl
"

S="${WORKDIR}"
src_unpack() { :; }
src_compile() { :; }

python_install() {
	local pyver="${EPYTHON#python}"
	pyver="${pyver/./}"
	local wheel_file="${DISTDIR}/ctranslate2-4.7.2-cp${pyver}-cp${pyver}-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl"
	[[ -f "${wheel_file}" ]] || die "wheel not found: ${wheel_file}"

	einfo "Installing ${wheel_file##*/} (~37MB pre-built wheel)"
	local sitepkg=$(python -c "import site; print(site.getsitepackages()[0])")
	mkdir -p "${D}/${sitepkg}" || die
	unzip -qo "${wheel_file}" -d "${D}/${sitepkg}" || die
}