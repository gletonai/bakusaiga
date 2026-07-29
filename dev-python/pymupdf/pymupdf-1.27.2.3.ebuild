# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=standalone
DISTUTILS_EXT=1
PYTHON_COMPAT=( python3_{12..14} )

inherit distutils-r1

DESCRIPTION="Python bindings for MuPDF — PDF, XPS, EPUB rendering and manipulation"
HOMEPAGE="https://github.com/pymupdf/PyMuPDF https://pypi.org/project/PyMuPDF/"

MY_PN="PyMuPDF"
MUPDF_PV="1.27.2"

SRC_URI="
	https://github.com/pymupdf/PyMuPDF/archive/refs/tags/${PV}.tar.gz -> ${P}.tar.gz
	https://mupdf.com/downloads/archive/mupdf-${MUPDF_PV}-source.tar.gz -> mupdf-${MUPDF_PV}-source.tar.gz
"

S="${WORKDIR}/${MY_PN}-${PV}"

LICENSE="AGPL-3"
SLOT="0"
KEYWORDS="~amd64"

IUSE="+fonts"

RDEPEND="
	fonts? ( dev-python/pymupdf-fonts[${PYTHON_USEDEP}] )
"
DEPEND="
	dev-lang/swig
	dev-python/clang[${PYTHON_USEDEP}]
"
BDEPEND="
	dev-python/packaging[${PYTHON_USEDEP}]
	dev-python/pipcl
"

src_unpack() {
	unpack "${P}.tar.gz"
	# Place mupdf source tarball where setup.py expects it.
	cp "${DISTDIR}/mupdf-${MUPDF_PV}-source.tar.gz" "${S}/mupdf.tgz" || die
}

python_compile() {
	export PYMUPDF_SETUP_FLAVOUR="pb"
	export PYMUPDF_SETUP_PY_LIMITED_API="0"
	export PYMUPDF_SETUP_MUPDF_REBUILD="1"

	python "${S}/setup.py" bdist_wheel --dist-dir "${BUILD_DIR}/dist" || die "build failed"
	local wheel=$(ls "${BUILD_DIR}/dist/"*.whl 2>/dev/null | head -1)
	[[ -f "${wheel}" ]] || die "wheel not found in ${BUILD_DIR}/dist/"
	distutils_wheel_install "${BUILD_DIR}/install" "${wheel}" || die "wheel install failed"
}

python_install() {
	distutils-r1_python_install
}
