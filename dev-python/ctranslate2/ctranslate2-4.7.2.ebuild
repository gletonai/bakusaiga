# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

PYTHON_COMPAT=( python3_{12..14} )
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
SRC_URI="
	https://files.pythonhosted.org/packages/e7/65/891ff8a6115f92a68edd280de0aa52f31308bfea08c356d4ba53a5b8d1ad/ctranslate2-4.7.2-cp311-cp311-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl
	https://files.pythonhosted.org/packages/39/9f/80cebd1ec68c102a846563deb1cae4be7be22db4a72410d8c1a958d482ad/ctranslate2-4.7.2-cp312-cp312-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl
	https://files.pythonhosted.org/packages/b9/e2/cd18090c3282bcbd2492ee129e721a25ffd3e12d2ece4a19a99091c1e87a/ctranslate2-4.7.2-cp313-cp313-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl
	https://files.pythonhosted.org/packages/50/95/39dd1f7eb4af9dd73c4b708c053a5cf170e3ff957d8950eb51f00a54184d/ctranslate2-4.7.2-cp314-cp314-manylinux_2_27_x86_64.manylinux_2_28_x86_64.whl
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
