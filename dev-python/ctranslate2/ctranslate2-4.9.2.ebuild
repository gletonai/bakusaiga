# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

PYTHON_COMPAT=( python3_{12..14} )
PYTHON_REQ_USE="threads(+)"

inherit python-r1

DESCRIPTION="CTranslate2 - fast inference engine for Transformer models (prebuilt wheel)"
HOMEPAGE="https://github.com/OpenNMT/CTranslate2 https://pypi.org/project/ctranslate2/"

# Pre-built manylinux wheels from PyPI (~37MB each)
SRC_URI="
	https://files.pythonhosted.org/packages/e8/e1/69ce0f5f51402ee9f2bb01f90b8b1975b6131c936c25441de137f5eff87b/${P}-cp311-cp311-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl
	https://files.pythonhosted.org/packages/f3/8c/7ad85332a24fb5c8a37f0cc308d5e663e6d49667069666c14bbe2a0844c3/${P}-cp312-cp312-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl
	https://files.pythonhosted.org/packages/3f/a0/f91d508a020560c90d403e1ef0255612d0dd33b86c7e538c121957c49088/${P}-cp313-cp313-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl
	https://files.pythonhosted.org/packages/ed/36/4f4b679dbf6fa8c14b805b77c097964b47399cafc017d5a2cc6ad2d26b29/${P}-cp314-cp314-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl
"

S="${WORKDIR}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

REQUIRED_USE="${PYTHON_REQUIRED_USE}"

RESTRICT="mirror strip test"
QA_PREBUILT="*"

RDEPEND="
	dev-python/numpy[${PYTHON_USEDEP}]
	dev-python/pyyaml[${PYTHON_USEDEP}]
	${PYTHON_DEPS}
"
src_unpack() { :; }
src_compile() { :; }

python_install() {
	local pyver="${EPYTHON#python}"
	pyver="${pyver/./}"
	local wheel_file="${DISTDIR}/${P}-cp${pyver}-cp${pyver}-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl"
	[[ -f "${wheel_file}" ]] || die "wheel not found: ${wheel_file}"

	einfo "Installing ${wheel_file##*/} (~37MB pre-built wheel)"
	local sitepkg=$(python -c "import site; print(site.getsitepackages()[0])")
	mkdir -p "${D}/${sitepkg}" || die
	unzip -qo "${wheel_file}" -d "${D}/${sitepkg}" || die
}
