# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{12..14} )

inherit distutils-r1 pypi

DESCRIPTION="Grep through the AST of a source file to find matching lines with context"
HOMEPAGE="
	https://github.com/paul-gauthier/grep-ast
	https://pypi.org/project/grep-ast/
"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

RDEPEND="
	dev-python/pathspec[${PYTHON_USEDEP}]
	dev-python/tree-sitter-language-pack[${PYTHON_USEDEP}]
"
