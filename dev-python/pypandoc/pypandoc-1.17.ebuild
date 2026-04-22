# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=hatchling
PYTHON_COMPAT=( python3_{11..14} )

inherit distutils-r1 pypi

DESCRIPTION="Thin wrapper for pandoc — convert text formats via pandoc"
HOMEPAGE="
	https://github.com/JessicaTegner/pypandoc
	https://pypi.org/project/pypandoc/
"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

# Optional: TeX distribution for PDF output
# dev-texlive/texlive-latexextra
# Optional: tinytex manager (pypandoc extra: tinytex)
# dev-python/pytinytex[${PYTHON_USEDEP}]
RDEPEND="
	app-text/pandoc
"