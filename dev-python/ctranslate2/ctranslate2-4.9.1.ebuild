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
	https://files.pythonhosted.org/packages/61/41/d3024b161357aeafb2e9dcd1f698ca61d30277733b3936151513909ee77c/${P}-cp311-cp311-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl
	https://files.pythonhosted.org/packages/2d/5c/62a25fc213679137a4ae8471c823f1c1643a7c79221d0d8f51a579e9ed34/${P}-cp312-cp312-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl
	https://files.pythonhosted.org/packages/da/e5/7297a7cbfa55cacb0499b916fd538bd62828fe2bda3b18d59874c4f1aca9/${P}-cp313-cp313-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl
	https://files.pythonhosted.org/packages/50/95/39dd1f7eb4af9dd73c4b708c053a5cf170e3ff957d8950eb51f00a54184d/${P}-cp314-cp314-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl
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
